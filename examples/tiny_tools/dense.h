#pragma once

/* Input vectors are caller-owned, bounded integer scores, separate from vm_regs.
   They are written in full before a row can refer to them. No other function
   may interleave a projection on the same objective. The macro operands are
   integer values, except for the explicit output register of read_row. */
#ifdef PROVIDERS
static int vector_ready;
static void bind_vector(const int *x, int n) {
    if (!vector_ready) {
        __asm__ volatile("inline scoreboard objectives add tiny_vector dummy" ::: "memory");
        vector_ready = 1;
    }
    for (int i = 0; i < n; ++i)
        __asm__ volatile("inline $scoreboard players set #v%0 tiny_vector %1"
                         :
                         : "r"(i), "r"(x[i])
                         : "memory");
}

static inline int read_row(int row) {
    int v;
    __asm__ volatile(
        "inline $execute store result score %0 vm_regs run compute default integer tiny:row/%1"
        : "=r"(v)
        : "r"(row)
        : "memory");
    return v;
}

static __attribute__((noinline)) void project(int *out, const int *x, int size, int rows, int offset) {
    bind_vector(x, size);
    for (int i = 0; i < rows; ++i)
        out[i] = (read_row(offset + i) + 2048) >> 12;
}
#endif
