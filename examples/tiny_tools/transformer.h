#pragma once
#include "dense.h"

/* Each model supplies D, VOCAB, x, hidden, from_weight and its generated tables. */
static int clip(int x, int bound) {
    return x > bound ? bound : x < -bound ? -bound : x;
}

#ifdef PROVIDERS
#define LAYER(matrix, l, rows, cols) ((matrix) + (l) * (rows))
static void embed(int token) {
    const int *pair = EMBED + token * (D / 2);
    for (int j = 0; j < D / 2; ++j) {
        int word = pair[j];
        hidden[2 * j] = from_weight((word & 65535) - 32768);
        hidden[2 * j + 1] = from_weight(word >> 16);
    }
}
static int logit(int id) {
    return read_row(TIED + id);
}
#else
#define LAYER(matrix, l, rows, cols) ((matrix) + (l) * (rows) * (cols))
static void embed(int token) {
    for (int j = 0; j < D; ++j)
        hidden[j] = from_weight(TIED[token * D + j]);
}
static int dot(const int *w, const int *v, int n) {
    int sum = 0;
    for (int i = 0; i < n; ++i)
        sum += w[i] * v[i];
    return sum;
}
static void project(int *out, const int *v, int n, int m, const int *w) {
    for (int i = 0; i < m; ++i)
        out[i] = (dot(w + i * n, v, n) + 2048) >> 12;
}
static int logit(int id) {
    return dot(TIED + id * D, x, D);
}
#endif

/* Round sqrt(n) to the nearest integer for 1 <= n <= 16384^2. */
static int root(int n) {
    int a = 16384;
    for (;;) {
        int b = (a + n / a) >> 1;
        if (b >= a)
            return a + (n - a * a > a);
        a = b;
    }
}

static void prepare_head(void) {
#ifdef PROVIDERS
    bind_vector(x, D);
#endif
}

static int argmax(void) {
    int id = 0, best = logit(0);
    for (int i = 1; i < VOCAB; ++i) {
        int v = logit(i);
        if (v > best) {
            best = v;
            id = i;
        }
    }
    return id;
}
