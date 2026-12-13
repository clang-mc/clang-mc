/* Volatile callees keep the library path separate even under full LTO.
 * Compare each byte against the intended result, including both guards. */
#include <string.h>

static void *(*volatile call_copy)(void *, const void *, size_t) = memcpy;
static void *(*volatile call_fill)(void *, int, size_t) = memset;
static const unsigned char values[] = {0, 1, 127, 128, 255};
static _Alignas(8) unsigned char inlined[80], library[80], input[80], guards[80];

/* Inline builtins require a constant length at every call site. */
#define LENGTHS(F) \
    F(0)  F(1)  F(2)  F(3)  F(4)  F(5)  F(6)  F(7)  \
    F(8)  F(9)  F(10) F(11) F(12) F(13) F(14) F(15) \
    F(16) F(17) F(18) F(19) F(20) F(21) F(22) F(23) \
    F(24) F(25) F(26) F(27) F(28) F(29) F(30) F(31) \
    F(32) F(33) F(63) F(64) F(65)

#define VALUE(n) n,
static const unsigned char lengths[] = { LENGTHS(VALUE) };
#undef VALUE

static __attribute__((noinline)) void apply(unsigned char *dst, unsigned n,
                                             const unsigned char *src, int value) {
#define DISPATCH(k) case k: \
    if (src) __builtin_memcpy_inline(dst, src, k); \
    else __builtin_memset_inline(dst, value, k); \
    break;
    switch (n) { LENGTHS(DISPATCH) }
#undef DISPATCH
}
#undef LENGTHS

static __attribute__((noinline)) int check(unsigned start, unsigned n,
                                            const unsigned char *src, int value) {
    /* Restore only bytes which were supposed to change. The two full
     * comparisons then catch any write outside that range, even for n=0. */
    for (unsigned i = 0; i < n; ++i) {
        unsigned char expected = src ? src[i] : (unsigned char)value;
        if (inlined[start + i] != expected) return 1;
        if (library[start + i] != expected) return 2;
        inlined[start + i] = library[start + i] = guards[start + i];
    }
    if (memcmp(inlined, guards, sizeof(guards))) return 1;
    if (memcmp(library, guards, sizeof(guards))) return 2;
    return 0;
}

int main(void) {
    for (unsigned i = 0; i < sizeof(inlined); ++i) {
        inlined[i] = library[i] = guards[i] = (unsigned char)(i * 71 + 5);
        input[i] = (unsigned char)(i * 37 + 149);
    }
    for (unsigned i = 0; i < sizeof(lengths); ++i) {
        unsigned n = lengths[i];
        for (unsigned lane = 0; lane < 4; ++lane) {
            int value = values[(i + lane) % 5];
            unsigned start = 4 + lane;
            const unsigned char *src = input + 4 + (lane + i + 1) % 4;
            apply(inlined + start, n, NULL, value);
            if (call_fill(library + start, value, n) != library + start) return 51;
            int error = check(start, n, NULL, value);
            /* The last three digits identify the length and destination lane. */
            if (error) return 1000 * (10 + error) + n * 10 + lane;
            apply(inlined + start, n, src, value);
            if (call_copy(library + start, src, n) != library + start) return 52;
            error = check(start, n, src, value);
            if (error) return 1000 * (20 + error) + n * 10 + lane;
        }
    }
    return 0;
}
