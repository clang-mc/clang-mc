/* Ordinary C expressions. Every exported function uses the normal word ABI. */
#define API __declspec(dllexport) __attribute__((noinline))

API void fp_empty(void) {}
API int fp_stack(int x) {
    if (!x) return 0;
    volatile int slot = x;
    return slot + 1;
}
static __attribute__((noinline)) int leaf(int x) { return x * 7 + 1; }
API int fp_caller(int x, int keep) { return leaf(x) + keep; }

API float fp_add(float a, float b) { return a + b; }
API float fp_sub(float a, float b) { return a - b; }
API float fp_mul(float a, float b) { return a * b; }
API float fp_div(float a, float b) { return a / b; }
API float fp_reverse_sub(const float *a, unsigned n) {
    float sum = 0.0f;
    for (unsigned i = 0; i < n; ++i)
        sum = a[i] - sum;
    return sum;
}

API float fp_madd(float a, float b, float c) { return a * b + c; }
API float fp_submul(float a, float b, float c) { return (a - b) * c; }
API float fp_poly(float a, float b, float c) { return ((a * b + c) * a + b) * a + c; }
API float fp_bypass(unsigned n, float a, float b, float c) {
    return n ? a * b + c : 0.0f;
}

API float fp_from_i(int x) { return (float)x; }
API float fp_from_u(unsigned x) { return (float)x; }
API int fp_to_i(float x) { return (int)x; }
API unsigned fp_to_u(float x) { return (unsigned)x; }
API unsigned fp_cmp(float x, float y) {
    return (x == y) | ((x != y) << 1) | ((x < y) << 2) | ((x <= y) << 3)
           | ((x > y) << 4) | ((x >= y) << 5);
}

static float buffer[16];
API float *fp_buffer(void) { return buffer; }

API float fp_dot(const float *a, const float *b, unsigned n) {
    float sum = 0.0f;
    for (unsigned i = 0; i < n; ++i)
        sum += a[i] * b[i];
    return sum;
}

API float fp_sum2(const float *a, unsigned n) {
    float sum = 0.0f;
    for (unsigned i = 0; i < n; ++i)
        sum += a[i] * a[i];
    return sum;
}

API float fp_dist2(const float *a, const float *b, unsigned n) {
    float sum = 0.0f;
    for (unsigned i = 0; i < n; ++i) {
        float delta = a[i] - b[i];
        sum += delta * delta;
    }
    return sum;
}
