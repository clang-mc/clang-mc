// Adapted from the integer algorithm in LLVM libc,
// libc/src/__support/FPUtil/generic/FMA.h (Apache-2.0 WITH LLVM-exception).
// This C version uses two native words and fixed round-to-nearest, ties-to-even.
// See https://llvm.org/LICENSE.txt for license information.
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

// The including translation unit defines Word, WIDTH and FRACTION. A pair
// of words is sufficient for either precision. All arithmetic below is
// integer, so neither contraction nor an FMA libcall can recurse into us.
#include <errno.h>

typedef struct {
    Word hi;
    Word lo;
} Wide;

#define BIT(n) ((Word)1 << (n))
#define SIGN BIT(WIDTH - 1)
#define TOP BIT(WIDTH - 2)
#define UNIT BIT(FRACTION)
#define QUIET BIT(FRACTION - 1)
#define INF_BITS ((Word)MAX_EXP << FRACTION)

enum {
    MAX_EXP = (1 << (WIDTH - FRACTION - 1)) - 1,
    BIAS = MAX_EXP / 2,
    CUT = WIDTH - 2 - FRACTION
};

// Keep Wide values scalar. An out-of-line aggregate return on Mcasm
// otherwise introduces a hidden pointer and stack traffic at each step.
#define FMA_INLINE static inline __attribute__((always_inline))

// A nonzero finite input becomes a (FRACTION + 1)-bit integer with a
// signed biased exponent. Subnormals do not have an implicit leading one.
FMA_INLINE Word unpack(Word magnitude, int *exponent)
{
    int e = (int)(magnitude >> FRACTION);
    Word m = magnitude & (UNIT - 1);
    if (e) {
        m += UNIT;
    } else {
        e = 1;
        while (m < UNIT) {
            m <<= 1;
            --e;
        }
    }
    *exponent = e;
    return m;
}

// Multiply two 24- or 53-bit significands exactly using four half products.
// The middle sum fits in 2*HALF+1 bits. Place the leading product bit at
// TOP or one position below it, leaving space for an addition carry.
FMA_INLINE Wide product(Word x, Word y)
{
    enum { HALF = (FRACTION + 2) / 2, SHIFT = 2 * WIDTH - 3 - 2 * FRACTION };
    const Word mask = BIT(HALF) - 1;
    Word xl = x & mask, xh = x >> HALF;
    Word yl = y & mask, yh = y >> HALF;
    Word low = xl * yl;
    Word mid = xl * yh + xh * yl + (low >> HALF);
    Word high = xh * yh + (mid >> HALF);
    low = (low & mask) + ((mid & mask) << HALF);
    Wide r = {(high << (2 * HALF + SHIFT - WIDTH)) + (low >> (WIDTH - SHIFT)),
              low << SHIFT};
    return r;
}

FMA_INLINE Wide twice(Wide x)
{
    Wide r = {(x.hi << 1) + (x.lo >> (WIDTH - 1)), x.lo << 1};
    return r;
}

// Discarded bits are represented by an odd low word. For cancellation
// with an exponent difference of 0 or 1 both inputs still fit exactly.
// With a larger gap subtraction can need at most one left shift, keeping
// this bit strictly below the guard bit even after normalization.
FMA_INLINE Wide shift_right_jam(Wide x, int shift)
{
    int sticky = 0;
    if (shift >= 2 * WIDTH) {
        Wide r = {0, x.hi != 0 || x.lo != 0};
        return r;
    }
    if (shift >= WIDTH) {
        sticky = x.lo != 0;
        x.lo = x.hi;
        x.hi = 0;
        shift -= WIDTH;
    }
    if (shift) {
        sticky |= (x.lo << (WIDTH - shift)) != 0;
        x.lo = (x.lo >> shift) + (x.hi << (WIDTH - shift));
        x.hi >>= shift;
    }
    x.lo |= sticky;
    return x;
}

FMA_INLINE Word fused_bits(Word x, Word y, Word z)
{
    Word ax = x & (SIGN - 1), ay = y & (SIGN - 1), az = z & (SIGN - 1);
    Word sign = (x ^ y) & SIGN;
    Word zsign = z & SIGN;
    if (ax > INF_BITS)
        return x | QUIET;
    if (ay > INF_BITS)
        return y | QUIET;
    if (az > INF_BITS)
        return z | QUIET;
    if (ax == INF_BITS || ay == INF_BITS) {
        if (!ax || !ay || (az == INF_BITS && sign != zsign)) {
            errno = EDOM;
            return INF_BITS | QUIET;
        }
        return sign | INF_BITS;
    }
    if (az == INF_BITS)
        return z;
    if (!ax || !ay)
        return az ? z : (sign & zsign);

    int ex, ey;
    Word mx = unpack(ax, &ex);
    Word my = unpack(ay, &ey);
    Wide a = product(mx, my);
    int e = ex + ey - BIAS + 1;
    if (a.hi < TOP) {
        a = twice(a);
        --e;
    }

    if (az) {
        int ez;
        Word mz = unpack(az, &ez);
        Wide b = {mz << CUT, 0};
        int subtract = sign != zsign;
        // b.lo is zero, so comparing high words breaks every relevant tie.
        if (ez > e || (ez == e && b.hi > a.hi)) {
            Wide t = a;
            a = b;
            b = t;
            int te = e;
            e = ez;
            ez = te;
            sign = zsign;
        }
        b = shift_right_jam(b, e - ez);
        if (subtract) {
            a.hi -= b.hi + (a.lo < b.lo);
            a.lo -= b.lo;
            if (a.hi == 0 && a.lo == 0)
                return 0;
            while (a.hi < TOP) {
                a = twice(a);
                --e;
            }
        } else {
            Word low = a.lo + b.lo;
            a.hi += b.hi + (low < a.lo);
            a.lo = low;
            if (a.hi & SIGN) {
                a = shift_right_jam(a, 1);
                ++e;
            }
        }
    }

    // Align to the subnormal lattice before rounding, including the
    // midpoint between zero and the smallest subnormal.
    if (e < 1) {
        a = shift_right_jam(a, 1 - e);
        e = 1;
    }
    Word m = a.hi >> CUT;
    int guard = (a.hi >> (CUT - 1)) & 1;
    int sticky = a.lo != 0 || (a.hi & (BIT(CUT - 1) - 1)) != 0;
    if (guard && (sticky || (m & 1)))
        ++m;
    // Include the hidden bit in the addition to propagate a rounding
    // carry across either the normal or the infinity boundary.
    if (e >= MAX_EXP || (e == MAX_EXP - 1 && m == 2 * UNIT)) {
        errno = ERANGE;
        return sign | INF_BITS;
    }
    if (m < UNIT && (guard || sticky))
        errno = ERANGE;
    return sign | (((Word)(e - 1) << FRACTION) + m);
}
