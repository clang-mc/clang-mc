#include <errno.h>
#include <math.h>

// High and low parts of pi. The low part compensates for rounding the
// quadrant offset to binary32 before adding a smaller angle.
#define PI_HI 3.14159265358979323846f
#define PI_LO (-8.742277657347586e-8f)
#define THREE_QUARTERS_HI 2.35619449019234492885f
#define THREE_QUARTERS_LO (-5.962440319251527e-9f)
#define INF_BITS 0x7f800000
#define UNIT 0x00800000

static float __mc_inv_quiet_nan(int bits)
{
    return __builtin_bit_cast(float, bits | 0x00400000);
}

// Both kernels approximate f(t) by t + t*z*P(z), z = t*t in [0, 1/4].
// Fit degree-four P by minimizing max |1 + z*P(z) - f(sqrt(z))/sqrt(z)|
// over z = k/16384, k = 1..4096, then round each coefficient to binary32.
static float __mc_asin_correction(float z)
{
    float p = 0.04221856967f;
    p = p * z + 0.02414759807f;
    p = p * z + 0.04547709972f;
    p = p * z + 0.07495241612f;
    p = p * z + 0.1666675359f;
    return p * z;
}

static float __mc_inverse_sine(float x, int cosine)
{
    int bits = __builtin_bit_cast(int, x);
    int mag = bits & 0x7fffffff;
    if (mag > INF_BITS)
        return __mc_inv_quiet_nan(bits);
    if (mag > 0x3f800000) {
        errno = EDOM;
        return NAN;
    }
    if (mag == 0x3f800000) {
        if (cosine)
            return bits < 0 ? PI_HI : 0.0f;
        return bits < 0 ? -0.5f * PI_HI : 0.5f * PI_HI;
    }

    if (mag == 0)
        return cosine ? 0.5f * PI_HI : x;
    if (mag <= 0x3f000000) {
        if (mag < 0x39800000) // |x| < 2^-12
            return cosine ? 0.5f * PI_HI - (x - 0.5f * PI_LO) : x;
        float tail = x * __mc_asin_correction(x * x);
        return cosine ? 0.5f * PI_HI - (x + (tail - 0.5f * PI_LO)) : x + tail;
    }

    // acos(|x|) = 2 asin(sqrt((1-|x|)/2)). Subtraction is exact here.
    // Keeping z avoids squaring a rounded root near either endpoint.
    float z = 0.5f * (1.0f - __builtin_bit_cast(float, mag));
    float twice = 2.0f * sqrtf(z);
    float tail = twice * __mc_asin_correction(z);
    if (cosine)
        return bits < 0 ? PI_HI - (twice + (tail - PI_LO)) : twice + tail;
    // Subtract from 1 first to keep the intermediate below 1, where
    // binary32 has finer spacing. This matters when asin(|x|) is near 1.
    float angle = (0.5f * PI_HI - 1.0f) + ((1.0f - twice) + (0.5f * PI_LO - tail));
    return bits < 0 ? -angle : angle;
}

float asinf(float x) { return __mc_inverse_sine(x, 0); }
float acosf(float x) { return __mc_inverse_sine(x, 1); }

// atan(t) - t for |t| <= 1/2.
static float __mc_atan_tail(float t)
{
    float z = t * t;
    float p = -0.05141407624f;
    p = p * z + 0.1016538218f;
    p = p * z - 0.1417613775f;
    p = p * z + 0.1999431998f;
    p = p * z - 0.3333323598f;
    return (t * z) * p;
}

float atan2f(float y, float x)
{
    int xb = __builtin_bit_cast(int, x), yb = __builtin_bit_cast(int, y);
    int ix = xb & 0x7fffffff, iy = yb & 0x7fffffff;
    if (iy > INF_BITS)
        return __mc_inv_quiet_nan(yb);
    if (ix > INF_BITS)
        return __mc_inv_quiet_nan(xb);

    float angle;
    // An exponent gap of n bounds the smaller/larger ratio by 2^(1-n).
    // Skip the polynomial when the offset cannot affect rounding.
    int gap = ix - iy;
    if (iy == 0 || (ix == INF_BITS && iy != INF_BITS) ||
        (xb < 0 && gap >= 26 * UNIT)) {
        angle = xb < 0 ? PI_HI : 0.0f;
    } else if (ix == iy) { // Also covers both arguments infinite.
        angle = xb < 0 ? THREE_QUARTERS_HI : 0.25f * PI_HI;
    } else if (ix == 0 || iy == INF_BITS || gap <= -27 * UNIT) {
        angle = 0.5f * PI_HI;
    } else if (xb >= 0 && gap >= 13 * UNIT) {
        return y / x;
    } else {
        float ax = __builtin_bit_cast(float, ix);
        float ay = __builtin_bit_cast(float, iy);
        // For normal values, adding one exponent unit doubles a positive
        // float. Normalize tiny pairs first so the octant tests stay exact.
        if (ix < 2 * UNIT && iy < 2 * UNIT) {
            ax *= 0x1p24f;
            ay *= 0x1p24f;
            ix = __builtin_bit_cast(int, ax);
            iy = __builtin_bit_cast(int, ay);
        }
        float t, hi, lo;
        if (ix - iy >= UNIT) {
            t = ay / ax;
            if (xb >= 0) {
                angle = t + __mc_atan_tail(t);
                return yb < 0 ? -angle : angle;
            }
            t = -t;
            hi = PI_HI;
            lo = PI_LO;
        } else if (iy - ix >= UNIT) {
            t = ax / ay;
            if (xb >= 0)
                t = -t;
            hi = 0.5f * PI_HI;
            lo = 0.5f * PI_LO;
        } else {
            // Center on the diagonal so |t| < 1/3. Scale before summing
            // when either input has the largest finite exponent.
            if (ix >= 0x7f000000 || iy >= 0x7f000000) {
                ax *= 0.5f;
                ay *= 0.5f;
            }
            t = (ay - ax) / (ay + ax);
            if (xb < 0)
                t = -t;
            hi = xb < 0 ? THREE_QUARTERS_HI : 0.25f * PI_HI;
            lo = xb < 0 ? THREE_QUARTERS_LO : 0.25f * PI_LO;
        }
        angle = hi + (t + (lo + __mc_atan_tail(t)));
    }
    return yb < 0 ? -angle : angle;
}
