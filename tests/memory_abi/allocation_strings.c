/* Reference program shared by native Clang and Mcasm. Only initialized
 * payload bytes participate in the checksum. No pointer values do. */
#include <stdint.h>
#include <stdlib.h>
#include <string.h>
#ifdef HOST
#include <stdio.h>
#endif

static uint32_t seed = 0x63f284b7u;
static uint32_t next_u32(void) {
    seed = seed * 1664525u + 1013904223u;
    return seed >> 8;
}

static uint32_t exercise(void) {
    enum { COUNT = 6, MAX = 67 };
    unsigned char *blocks[COUNT] = {0};
    unsigned sizes[COUNT] = {0};
    unsigned char reference[COUNT][MAX];
    uint32_t h = 5381;
    for (unsigned round = 0; round < 72; ++round) {
        unsigned i = next_u32() % COUNT;
        unsigned n = 1 + next_u32() % MAX;
        unsigned keep = 0;
        if (blocks[i] && next_u32() % 3 == 0) {
            free(blocks[i]);
            blocks[i] = NULL;
            sizes[i] = 0;
        } else {
            if (blocks[i]) {
                keep = sizes[i] < n ? sizes[i] : n;
                unsigned char *p = realloc(blocks[i], n);
                if (!p || memcmp(p, reference[i], keep) != 0) return 1;
                blocks[i] = p;
            } else if (next_u32() % 2) {
                blocks[i] = calloc(n, 1);
                if (!blocks[i]) return 2;
                for (unsigned j = 0; j < n; ++j)
                    if (blocks[i][j]) return 3;
            } else {
                blocks[i] = malloc(n);
                if (!blocks[i]) return 4;
            }
            if ((uintptr_t)blocks[i] % 8 != 0) return 5;
            for (unsigned j = keep; j < n; ++j) {
                unsigned char v = (unsigned char)next_u32();
                reference[i][j] = v;
                blocks[i][j] = v;
            }
            sizes[i] = n;
        }

        /* Verify the other live allocations after every split or merge. */
        for (unsigned k = 0; k < COUNT; ++k) {
            if (!blocks[k]) continue;
            if (memcmp(blocks[k], reference[k], sizes[k]) != 0) return 6;
            h = h * 31u + blocks[k][sizes[k] - 1];
        }
    }
    for (unsigned i = 0; i < COUNT; ++i) free(blocks[i]);

    char a[MAX + 4], b[MAX + 4];
    for (int off = 0; off < 4; ++off) {
        for (unsigned n = 0; n < MAX; n += 3) {
            char *s = a + off, *t = b + 3 - off;
            for (unsigned j = 0; j < n; ++j) s[j] = (char)('a' + next_u32() % 26);
            s[n] = 0;
            if (strcpy(t, s) != t || strlen(t) != n || strcmp(t, s) != 0) return 7;
            if (n) {
                t[n - 1] = '!';
                if (strcmp(s, t) <= 0 || strncmp(s, t, n - 1) != 0) return 8;
            }
            h = h * 31u + (unsigned char)s[n / 2];
        }
    }
    return h;
}

int main(void) {
    uint32_t result = exercise();
#ifdef HOST
    if (result <= 8) return (int)result;
    printf("%d\n", (int32_t)result);
    return 0;
#else
    return (int32_t)result;
#endif
}
