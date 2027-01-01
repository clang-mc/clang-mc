/* 80,974 pretrained parameters. See weights.py for provenance and fixed-point scales. */
#include "timer.h"
#include "gru_data.h"
#include "dense.h"

enum { D = 32, H = 96, S = 1024, MAX_WORDS = 12 };
static int pending, value_q10;
static int states[2 * H], gi[3 * H], gh[3 * H];

static int sigmoid(int x) {
    if (x <= -8 * S)
        return 0;
    if (x >= 8 * S)
        return S;
    return sig_lut[1024 + ((x + 4) >> 3)];
}

/* Keep the historical paired test's scalar baseline out of line. */
#ifdef PAIRED
__attribute__((noinline))
#endif
static int dot(const int *restrict w, const int *restrict x, int n) {
    int v = 0;
    for (int j = 0; j < n; j++)
        v += w[j] * x[j];
    return (v + 2048) >> 12;
}

#ifdef PAIRED
static int fast;
EXPORT int lamp_backend(int use_providers) {
    fast = use_providers != 0;
    return fast;
}
#elif defined(PROVIDERS)
#define fast 1
#else
#define fast 0
#endif

static void scan(const int *tokens, int len, int reverse, int *h, const int *bi, const int *bh) {
#if !defined(PROVIDERS) || defined(PAIRED)
    const int *wi = reverse ? GRU_W_IH_REV : GRU_W_IH;
    const int *wh = reverse ? GRU_W_HH_REV : GRU_W_HH;
#endif
    for (int i = 0; i < H; i++)
        h[i] = 0;
    for (int t = 0; t < len; t++) {
        int id = tokens[reverse ? len - 1 - t : t];
        const int *x = EMBED_W + D * id;
#ifdef PROVIDERS
        if (fast) {
            project(gi, x, D, 3 * H, reverse ? ROW_GRU_W_IH_REV : ROW_GRU_W_IH);
            if (t)
                project(gh, h, H, 3 * H, reverse ? ROW_GRU_W_HH_REV : ROW_GRU_W_HH);
            for (int g = 0; g < 3 * H; g++) {
                gi[g] += bi[g];
                gh[g] = (t ? gh[g] : 0) + bh[g];
            }
        }
#endif
#if !defined(PROVIDERS) || defined(PAIRED)
        if (!fast) {
            for (int g = 0; g < 3 * H; g++) {
                gi[g] = dot(wi + g * D, x, D) + bi[g];
                // A zero initial state makes the first recurrent product zero.
                gh[g] = (t ? dot(wh + g * H, h, H) : 0) + bh[g];
            }
        }
#endif
        for (int j = 0; j < H; j++) {
            int r = sigmoid(gi[j] + gh[j]);
            int z = sigmoid(gi[H + j] + gh[H + j]);
            int pre = gi[2 * H + j] + ((r * gh[2 * H + j] + 512) >> 10);
            int candidate = 2 * sigmoid(2 * pre) - S;
            h[j] = ((S - z) * candidate + z * h[j] + 512) >> 10;
        }
    }
}

static int choose(const int *w, const int *bias, int n) {
    int best = -2147483647, id = 0;
    for (int i = 0; i < n; i++) {
        int logit = dot(w + 2 * H * i, states, 2 * H) + bias[i];
        if (logit > best) {
            best = logit;
            id = i;
        }
    }
    return id;
}

static int infer(const int *ids, int len, int number) {
    scan(ids, len, 0, states, GRU_B_IH, GRU_B_HH);
    scan(ids, len, 1, states + H, GRU_B_IH_REV, GRU_B_HH_REV);
    int a = choose(ACTION_W, ACTION_B, 6), t = choose(TARGET_W, TARGET_B, 5);
    int num = number < 0 ? 0 : (number * S + 90) / 180;
    int side = num * VALUE_W[2 * H] + (number >= 0 ? S * VALUE_W[2 * H + 1] : 0);
    value_q10 = sigmoid(VALUE_B[0] + dot(VALUE_W, states, 2 * H) + ((side + 2048) >> 12));
    return 10 * (a + 1) + t + 1;
}

/* Four 7-bit vocabulary IDs per score, zero padded. Only preview here. */
EXPORT int lamp_plan(unsigned a, unsigned b, unsigned c, int number) {
    pending = value_q10 = 0;
    if ((a | b | c) >> 28 || number < -1 || number > 180)
        return -1;
    int ids[MAX_WORDS], n = 0;
    while (a || b || c) {
        unsigned token = a & 127;
        if (token < 2 || token >= 118 || n >= MAX_WORDS)
            return -1;
        ids[n++] = token;
        a >>= 7;
        if ((n & 3) == 0) {
            a = b;
            b = c;
            c = 0;
        }
    }
    if (n == 0)
        return -1;
    START();
    pending = infer(ids, n, number);
    LAP(us);
    return pending;
}

EXPORT int lamp_value(void) {
    return value_q10;
}

#ifndef HOST
/* A one-use confirmation. Only change the air/redstone cell of this marked lamp. */
#define FIXTURE "if block ~ ~ ~ minecraft:redstone_lamp if block ~ ~-2 ~ minecraft:gold_block "
#define SWITCH(old, next)                                                                              \
    __asm__ volatile("inline scoreboard players set %0 vm_regs 0\n"                                    \
                     "inline execute " FIXTURE "if block ~ ~-1 ~ minecraft:" old                       \
                     " store success score %0 vm_regs "                                                \
                     "run setblock ~ ~-1 ~ minecraft:" next                                            \
                     : "=r"(changed)                                                                   \
                     :                                                                                 \
                     : "memory")

EXPORT int lamp_apply(int expected) {
    int code = pending, changed = 0;
    pending = 0;
    if (!code || expected != code)
        return -1;
    START();
    if (code == 11) {
        SWITCH("air", "redstone_block");
    } else if (code == 21) {
        SWITCH("redstone_block", "air");
    } else {
        return -2;
    }
    LAP(action);
    return changed;
}
#ifdef NATIVE_DEMO
#include "lamp_demo.h"
#endif
#endif
