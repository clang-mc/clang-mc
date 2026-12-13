/* The native build prints the expected result. The datapack returns it in rax. */
#include <stdint.h>
#include <string.h>
#ifdef HOST
#include <stdio.h>
#endif

static const unsigned char lengths[] = {
    0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16,
    17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 63, 64, 65
};
static const unsigned char values[] = {0, 1, 127, 128, 255};
static _Alignas(8) unsigned char source[80];
static _Alignas(8) unsigned char dest[80];

static __attribute__((noinline)) uint32_t exercise(unsigned n, int off, int value, uint32_t h) {
    /* Keep both guards and all bytes from previous rounds in the oracle. */
    memset(source + 4 + off, value, n);
    memcpy(dest + 4 + off, source + 4 + ((off + 1) % 4), n);
    memmove(dest + 5 + off, dest + 4 + off, n);
    memmove(source + 3 + off, source + 4 + off, n);
    for (unsigned i = 0; i < sizeof(dest); ++i)
        h = (h * 31u + dest[i]) * 31u + source[i];
    return h;
}

int main(void) {
    uint32_t seed = 0x718293a4u, h = 5381;
    for (unsigned i = 0; i < sizeof(source); ++i) {
        seed = seed * 1664525u + 1013904223u;
        source[i] = (unsigned char)(seed >> 24);
        dest[i] = (unsigned char)(seed >> 16);
    }
    for (unsigned i = 0; i < sizeof(lengths); ++i)
        for (unsigned j = 0; j < 4; ++j)
            h = exercise(lengths[i], j, values[(i+j) % 5], h);
#ifdef HOST
    printf("%d\n", (int32_t)h);
    return 0;
#else
    return (int32_t)h;
#endif
}
