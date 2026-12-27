/* Textile Labs Loom Planck 300K. Gemma 3 decoder, one position per call. */
#include <stdlib.h>
#include "timer.h"
#include "loom_data.h"

_Static_assert(ATTN_FRAC_BITS == 10, "Loom attention scores use Q10");
enum { D = 64, HD = 32, FF = 96, LAYERS = 8, WINDOW = 512, MAX_POS = 2048, VOCAB = 1024 };
enum { IDLE, INPUT, OUTPUT, FINISHED, FEEDBACK };
enum { EOT = 0, NEWLINE = 216, TOOL = 14, TOOL_END = 15, RESULT = 16, LOOM = 5 };
struct History {
    int key[LAYERS][MAX_POS][HD];
    int value[LAYERS][MAX_POS][HD];
};
struct Cache {
    int score[MAX_POS];
    // Only the scalar backend keeps full KV tensors in the C heap.
    struct History past[];
};
static struct Cache *kv;
static int hidden[D], x[D], qkv[2 * D], temp[D], gate[2 * FF];
static int co[2][HD / 2], si[2][HD / 2];
static int pos, phase, last, used, output[48], reply[16], rd, count, pending;
static int from_weight(int v) {
    return 2 * v;
} /* Q12 * sqrt(64) -> Q10 */
#include "transformer.h"
#ifdef KV_TILE
#include "kv.h"
#endif
#ifdef PAIRED
static int tiled;
EXPORT int loom_backend(int mode) {
    if (phase != IDLE || (unsigned)mode > 1)
        return -2;
    return tiled = mode;
}
#elif defined(KV_TILE)
enum { tiled = 1 };
#else
enum { tiled = 0 };
#endif

/* Block scaling keeps the integer sum of squares in range. The shared
   divisor cancels in RMS normalization. Gamma already includes Gemma's +1. */
static int divisor(const int *v, int n, int limit) {
    int peak = 0;
    for (int j = 0; j < n; ++j) {
        int a = v[j] < 0 ? -v[j] : v[j];
        if (a > peak)
            peak = a;
    }
    int d = 1;
    while (peak > limit) {
        peak = (peak + 1) >> 1;
        d *= 2;
    }
    return d;
}

static void norm(int *dst, const int *v, const int *gamma, int n) {
    int div = divisor(v, n, 16383), ss = 0;
    for (int j = 0; j < n; ++j) {
        int a = v[j] / div;
        ss += (a * a + 8) >> 4;
    }
    int r = root((ss + n / 32) / (n / 16) + 1);
    for (int j = 0; j < n; ++j) {
        int num = (v[j] / div) * gamma[j];
        dst[j] = clip((num + (num < 0 ? -2 * r : 2 * r)) / (4 * r), 12288);
    }
}

static void angles(void) {
    for (int b = 0; b < 2; ++b) {
        int lo = (b * 96 + pos % 64) * 16, hi = (b * 96 + 64 + pos / 64) * 16;
        for (int j = 0; j < 16; ++j) {
            int a = ROC[lo + j], p = ROS[lo + j], c = ROC[hi + j], s = ROS[hi + j];
            co[b][j] = (a * c - p * s + 2048) >> 12;
            si[b][j] = (p * c + a * s + 2048) >> 12;
        }
    }
}

static void rotate(int *v, int b) {
    for (int j = 0; j < HD / 2; ++j) {
        int a = v[j], z = v[j + HD / 2], c = co[b][j], s = si[b][j];
        v[j] = clip((a * c - z * s + 2048) >> 12, 12288);
        v[j + HD / 2] = clip((a * s + z * c + 2048) >> 12, 12288);
    }
}

static int key_dot(const int *q, const int *k) {
    int sum = 0;
    for (int j = 0; j < HD; ++j)
        sum += (q[j] * k[j] + 4) >> 3;
    return sum;
}

static void attend(int l) {
    int full = l == 5;
    int start = !full && pos >= WINDOW ? pos - WINDOW + 1 : 0;
    int *key = tiled ? qkv + D : kv->past->key[l][pos];
    int *value = tiled ? qkv + D + HD : kv->past->value[l][pos];
    norm(key, qkv + D, NK + l * HD, HD);
    rotate(key, full);
    for (int j = 0; j < HD; ++j)
        value[j] = clip((qkv[D + HD + j] + 2) >> 2, 12288);
#ifdef KV_TILE
    if (tiled)
        append_kv(l, key, value);
#endif

    for (int h = 0; h < 2; ++h) {
        int *q = qkv + h * HD;
        norm(q, q, NQ + l * HD, HD);
        rotate(q, full);
        int peak = -2147483647;
#ifdef KV_TILE
        if (tiled)
            bind_vector(q, HD);
#endif
        for (int t = start; t <= pos; ++t) {
            int z;
#ifdef KV_TILE
            if (tiled)
                z = query_key(l, start, t);
            else
#endif
                z = key_dot(q, kv->past->key[l][t]);
            /* Q10 attention scores from Q10 inputs with scale 1/sqrt(32). */
            int score = (z + (z < 0 ? -362 : 362)) / 724;
            kv->score[t] = score;
            if (score > peak)
                peak = score;
        }
        int den = 0;
        for (int t = start; t <= pos; ++t) {
            int delta = peak - kv->score[t];
            int w = delta > (12 << ATTN_FRAC_BITS) ? 0 : EXP_LUT[delta];
            kv->score[t] = w;
            den += w;
        }
        for (int t = start; t <= pos; ++t)
            kv->score[t] = (kv->score[t] * 32768 + den / 2) / den;
#ifdef KV_TILE
        if (tiled) {
            weighted_values(l, start, x + h * HD);
            continue;
        }
#endif
        for (int j = 0; j < HD; ++j) {
            int sum = 0;
            for (int t = start; t <= pos; ++t)
                sum += kv->score[t] * kv->past->value[l][t][j];
            x[h * HD + j] = clip((sum + 16384) >> 15, 12288);
        }
    }
}

/* GeGLU can have a much larger range than the normalized input. Keep one
   scale per vector before the down projection and its post-layer norm. */
static void geglu(void) {
    for (int j = 0; j < FF; ++j) {
        int x0 = gate[j];
        if (x0 <= 4096)
            gate[j] = x0 < -4096 ? 0 : GELU_LUT[x0 + 4096];
    }
    int a = divisor(gate, FF, 32767), b = divisor(gate + FF, FF, 32767);
    for (int j = 0; j < FF; ++j)
        gate[j] = (gate[j] / a) * (gate[FF + j] / b);
    int d = divisor(gate, FF, 12288);
    for (int j = 0; j < FF; ++j)
        gate[j] /= d;
}

static void step(int token) {
    embed(token);
    angles();
    for (int l = 0; l < LAYERS; ++l) {
        norm(x, hidden, NI + l * D, D);
        project(qkv, x, D, 2 * D, LAYER(QKV, l, 2 * D, D));
        attend(l);
        project(temp, x, D, D, LAYER(PROJ, l, D, D));
        norm(x, temp, NA + l * D, D);
        for (int j = 0; j < D; ++j)
            hidden[j] += x[j];
        norm(x, hidden, NF + l * D, D);
        project(gate, x, D, 2 * FF, LAYER(GATE_UP, l, 2 * FF, D));
        geglu();
        project(temp, gate, FF, D, LAYER(DOWN, l, D, FF));
        norm(x, temp, NO + l * D, D);
        for (int j = 0; j < D; ++j)
            hidden[j] += x[j];
    }
    ++pos;
}

static int emit(int token) {
    step(token);
    norm(x, hidden, FINAL_NORM, D);
    prepare_head();
    last = argmax();
    if (used < 48)
        output[used] = last;
    ++used;
    phase = last == EOT ? FINISHED : OUTPUT;
    return last;
}

EXPORT int loom_start(void) {
    if (phase != IDLE)
        return -2;
    START();
    pos = used = count = rd = 0;
    pending = -1;
    kv = malloc(sizeof(*kv) + (tiled ? 0 : sizeof(struct History)));
    if (!kv)
        return -3;
#ifdef KV_TILE
    if (tiled)
        init_tiles();
#endif
    phase = INPUT;
    LAP(us);
    return 0;
}

EXPORT int loom_push(int token) {
    if (phase != INPUT || pos >= MAX_POS - 1 || token < 0 || token >= VOCAB)
        return -2;
    START();
    step(token);
    LAP(us);
    return pos;
}

EXPORT int loom_first(int token) {
    if (phase != INPUT || pos >= MAX_POS || token < 0 || token >= VOCAB)
        return -2;
    START();
    int id = emit(token);
    LAP(us);
    return id;
}

EXPORT int loom_next(void) {
    if (phase != OUTPUT || pos >= MAX_POS)
        return -2;
    START();
    int id = emit(last);
    LAP(us);
    return id;
}

static void discard_cache(void) {
#ifdef KV_TILE
    if (tiled)
        __asm__ volatile("inline data remove storage tiny:kv s" ::: "memory");
#endif
    free(kv);
    kv = 0;
    phase = IDLE;
}

EXPORT int loom_release(void) {
    discard_cache();
    pending = -1;
    pos = used = count = rd = 0;
    return 0;
}

#include "loom_tool.h"
#ifdef NATIVE_DEMO
#include "loom_demo.h"
#endif
