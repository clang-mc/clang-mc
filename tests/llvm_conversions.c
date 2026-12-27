// Keep the inputs opaque until the interpreter calls each C ABI entry point.
#include <math.h>
#include <stdint.h>

#define EXPORT __declspec(dllexport)

EXPORT float cv_i64_f32(int64_t x) { return (float)x; }
EXPORT double cv_i64_f64(int64_t x) { return (double)x; }
EXPORT float cv_u64_f32(uint64_t x) { return (float)x; }
EXPORT double cv_u64_f64(uint64_t x) { return (double)x; }

EXPORT int64_t cv_f32_i64(float x) { return (int64_t)x; }
EXPORT int64_t cv_f64_i64(double x) { return (int64_t)x; }
EXPORT uint64_t cv_f32_u64(float x) { return (uint64_t)x; }
EXPORT uint64_t cv_f64_u64(double x) { return (uint64_t)x; }
EXPORT uint32_t cv_f32_u32(float x) { return (uint32_t)x; }
EXPORT uint32_t cv_f64_u32(double x) { return (uint32_t)x; }

// The first result must survive a second reduction to a 32-bit word.
EXPORT uint64_t cv_pack(double high, double low) {
    return ((uint64_t)(uint32_t)high << 32) | (uint32_t)low;
}

EXPORT float cv_fminf(float x, float y) { return fminf(x, y); }
EXPORT float cv_fmaxf(float x, float y) { return fmaxf(x, y); }
EXPORT double cv_fmin(double x, double y) { return fmin(x, y); }
EXPORT double cv_fmax(double x, double y) { return fmax(x, y); }
EXPORT float cv_asinf(float x) { return asinf(x); }
EXPORT float cv_acosf(float x) { return acosf(x); }
EXPORT float cv_atan2f(float y, float x) { return atan2f(y, x); }

// Keep a genuine C library call in addition to the intrinsic path.
EXPORT __attribute__((no_builtin("fmaf")))
float cv_fmaf(float x, float y, float z) { return fmaf(x, y, z); }
EXPORT __attribute__((no_builtin("fma")))
double cv_fma(double x, double y, double z) { return fma(x, y, z); }
EXPORT float cv_builtin_fmaf(float x, float y, float z) { return __builtin_fmaf(x, y, z); }
EXPORT double cv_builtin_fma(double x, double y, double z) { return __builtin_fma(x, y, z); }
