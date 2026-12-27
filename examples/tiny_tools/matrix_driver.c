#include "timer.h"

enum { LIMIT = 16, SIZE = LIMIT * LIMIT };
static float fa[SIZE], fb[SIZE], fc[SIZE];
static int ia[SIZE], ib[SIZE], ic[SIZE];

__declspec(dllimport) void native_mm(const float *, const float *, float *, unsigned);
__declspec(dllimport) void soft_mm(const float *, const float *, float *, unsigned);
__declspec(dllimport) void int_mm(const int *, const int *, int *, unsigned);

EXPORT int matrix_init(void) {
    for (int i = 0; i < SIZE; ++i) {
        ia[i] = (i * 13 + i / 7 + 3) % 23 - 11;
        ib[i] = (i * 17 + i / 3 + 5) % 29 - 14;
        fa[i] = ia[i] * 0.125f;
        fb[i] = ib[i] * 0.125f;
    }
    return SIZE;
}

static int bits(float x) {
    union {
        float f;
        int i;
    } u = {x};
    return u.i;
}

EXPORT int matrix_cell(unsigned i, int integer) {
    if (i >= SIZE)
        return 0;
    return integer ? ic[i] : bits(fc[i]);
}

#define RUNNER(tag, kernel, a, b, c, integer)                                                          \
    EXPORT unsigned matrix_##tag(unsigned n, unsigned reps) {                                          \
        if (n < 1 || n > LIMIT || reps < 1 || reps > 128)                                              \
            return 0;                                                                                  \
        START();                                                                                       \
        for (unsigned r = 0; r < reps; ++r)                                                            \
            kernel(a, b, c, n);                                                                        \
        LAP(us);                                                                                       \
        unsigned h = 17;                                                                               \
        for (unsigned i = 0; i < n * n; ++i)                                                           \
            h = h * 33u + (unsigned)(integer ? ic[i] : bits(fc[i]));                                   \
        return h;                                                                                      \
    }

RUNNER(fp, native_mm, fa, fb, fc, 0)
RUNNER(soft, soft_mm, fa, fb, fc, 0)
RUNNER(int, int_mm, ia, ib, ic, 1)
