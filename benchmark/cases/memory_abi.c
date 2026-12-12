/* Compile with -fno-builtin so the probes exercise the linked libc. */
#include <stdio.h>
#include <string.h>

static volatile int values[64];
static char a[65], b[65];
static const char text[] =
    "0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef";

__declspec(dllexport) int bench_int(void) {
    int total = 0;
    for (int i = 0; i < 64; i++) values[i] = i;
    for (int i = 0; i < 64; i++) total += values[i];
    return total;
}

__declspec(dllexport) int bench_copy(void) {
    memcpy(a, text, 65);
    memcpy(b, a, 65);
    return b[63];
}

__declspec(dllexport) int bench_string(void) {
    strcpy(a, text);
    return strlen(a) + strcmp(a, text);
}

__declspec(dllexport) int bench_format(void) {
    return snprintf(b, sizeof b, "%08x %d %s", 0x1afu, 123, "hello");
}
