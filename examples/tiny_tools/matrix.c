/* B is transposed on input. All variants compute the same dense product. */
#ifdef INTEGER
typedef int Scalar;
#else
typedef float Scalar;
#endif

static __attribute__((noinline)) Scalar dot(const Scalar *a, const Scalar *b, unsigned n) {
    Scalar sum = 0;
    for (unsigned k = 0; k < n; ++k)
        sum += a[k] * b[k];
    return sum;
}

__declspec(dllexport) void KERNEL(const Scalar *a, const Scalar *bt, Scalar *out, unsigned n) {
    for (unsigned i = 0; i < n; ++i) {
        for (unsigned j = 0; j < n; ++j)
            out[i * n + j] = dot(a + i * n, bt + j * n, n);
    }
}
