/* Incremental inference for Safeeq/FCtiny. One token per exported call.
   All learned matrices, KV state, attention, normalization and argmax run in
   the datapack. The client handles only byte-level BPE and display. */
#include <stdlib.h>
#include "timer.h"
#include "fc_data.h"

_Static_assert(ATTN_FRAC_BITS == 7, "FCtiny attention scores use Q7");
enum { D = 80, HEADS = 4, HD = 20, FF = 320, MAX_POS = 80, VOCAB = 2048, S = 2048, END = 3 };
struct Cache {
    int k[4][MAX_POS][D], v[4][MAX_POS][D];
};
static struct Cache *kv;
static int hidden[D], x[D], qkv[3 * D], tmp[D], wide[FF];
static int pos, stage, last;
static const int prefix[6] = {274, 66, 271, 95, 277, 32};

static int from_weight(int v) {
    return (v + 1) >> 1;
}
#include "transformer.h"

static void normalize(const int *gamma, int limit) {
    int ss = 0;
    for (int j = 0; j < D; ++j) {
        int a = hidden[j];
        ss += (a * a + 8) >> 4;
    }
    int norm = root((ss + 2) / 5 + 4);
    for (int j = 0; j < D; ++j) {
        int v = hidden[j] * gamma[j];
        int u = (v + (v < 0 ? -norm : norm)) / (2 * norm);
        x[j] = clip(u, limit * S);
    }
}

static void attention(int layer) {
    int scores[MAX_POS];
    for (int head = 0; head < HEADS; ++head) {
        int off = head * HD;
        for (int j = 0; j < HD; j += 2) {
            int i = off + j, idx = pos * (HD / 2) + j / 2;
            int c = ROC[idx], s = ROS[idx], u = qkv[i], v = qkv[i + 1];
            qkv[i] = clip((u * c - v * s + 2048) >> 12, 8 * S);
            qkv[i + 1] = clip((u * s + v * c + 2048) >> 12, 8 * S);
            u = qkv[D + i];
            v = qkv[D + i + 1];
            kv->k[layer][pos][i] = clip((u * c - v * s + 2048) >> 12, 8 * S);
            kv->k[layer][pos][i + 1] = clip((u * s + v * c + 2048) >> 12, 8 * S);
        }
        for (int j = 0; j < HD; ++j)
            kv->v[layer][pos][off + j] = clip(qkv[2 * D + off + j], 8 * S);

        int max = -2147483647;
        for (int t = 0; t <= pos; ++t) {
            int sum = 0;
            for (int j = 0; j < HD; ++j)
                sum += (qkv[off + j] * kv->k[layer][t][off + j] + 4) >> 3;
            /* Q7 dot / sqrt(20). Round(2048^2 * sqrt(20) / (8*128)) = 18318. */
            int score = (sum + (sum < 0 ? -9159 : 9159)) / 18318;
            scores[t] = score;
            if (score > max)
                max = score;
        }
        int mass = 0;
        for (int t = 0; t <= pos; ++t) {
            int delta = max - scores[t];
            scores[t] = delta > (12 << ATTN_FRAC_BITS) ? 0 : EXP_LUT[delta];
            mass += scores[t];
        }
        int den = (mass + 8) >> 4;
        for (int j = 0; j < HD; ++j) {
            int z = 0;
            for (int t = 0; t <= pos; ++t)
                z += (scores[t] * kv->v[layer][t][off + j] + 8) >> 4;
            x[off + j] = clip(z / den, 8 * S);
        }
    }
}

static void residual(void) {
    for (int i = 0; i < D; ++i)
        hidden[i] = clip(hidden[i] + tmp[i], 8 * S);
}

static void step(int token) {
    embed(token);
    for (int l = 0; l < 4; ++l) {
        normalize(N1 + l * D, 8);
        project(qkv, x, D, 3 * D, LAYER(QKV, l, 3 * D, D));
        attention(l);
        project(tmp, x, D, D, LAYER(PROJ, l, D, D));
        residual();
        normalize(N2 + l * D, 8);
        project(wide, x, D, FF, LAYER(UP, l, FF, D));
        for (int j = 0; j < FF; ++j) {
            int v = wide[j], index = (v + 4) >> 3;
            wide[j] = index < -1024 ? 0 : index > 1024 ? clip(v, 8 * S) : GELU_LUT[index + 1024];
        }
        project(tmp, wide, FF, D, LAYER(DOWN, l, D, FF));
        residual();
    }
    ++pos;
}

static void prepare_logits(void) {
    normalize(FINAL_NORM, 11);
    prepare_head();
}

static int greedy(void) {
    prepare_logits();
    return argmax();
}

/* Resetting pos makes all previous KV entries unreachable. */
EXPORT int fc_start(void) {
    if (kv)
        return -2;
    START();
    pos = 0;
    stage = -1;
    last = -1;
    kv = malloc(sizeof(*kv));
    if (!kv)
        return -3;
    step(1);
    LAP(us);
    return pos;
}

EXPORT int fc_release(void) {
    free(kv);
    kv = 0;
    pos = 0;
    stage = -1;
    last = -1;
    return 0;
}

EXPORT int fc_prompt(int id) {
    if (pos <= 0 || stage != -1 || id < 4 || id >= VOCAB || pos >= MAX_POS - 7)
        return -2;
    START();
    step(id);
    LAP(us);
    return pos;
}

EXPORT int fc_route(void) {
    if (pos <= 1 || stage != -1 || pos > MAX_POS - 7)
        return -2;
    START();
    step(2);
    prepare_logits();
    /* Same 0.6 margin as the model's published router. */
    int none = logit(328) >> 8, web = logit(prefix[0]) >> 8;
    int use = none <= web + 19661;
    stage = use ? 0 : 7;
    LAP(us);
    return use;
}

/* -1 acknowledges one forced prefix token. -2 means invalid phase or context
   exhausted. After the sixth prefix token the model chooses its first ID. */
EXPORT int fc_next(void) {
    if (pos >= MAX_POS || stage < 0 || stage > 6 || pos < 2)
        return -2;
    START();
    if (stage < 6) {
        step(prefix[stage]);
        ++stage;
    } else {
        step(last);
    }
    last = stage < 6 ? -1 : greedy();
    if (last == END)
        stage = 7;
    LAP(us);
    return last;
}
