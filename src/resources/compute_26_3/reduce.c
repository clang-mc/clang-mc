#include <stdint.h>

/* The small-angle provider subtracts split multiples of pi/2. For |x| >= 512
 * those multiples eventually lose their low bits. Instead multiply the exact
 * 24-bit significand by a 96-bit window of 2/pi. Only the quadrant and the
 * following 62 fractional bits can affect sin/cos. */
static const uint32_t __mcfpu_two_over_pi[] = {
    0, 0xa2f9836e, 0x4e441529, 0xfc2757d1, 0xf534ddc0,
    0xdb629599, 0x3c439041, 0xfe5163ab
};

static uint32_t window(unsigned end) {
    unsigned i = end >> 5;
    uint64_t pair = ((uint64_t)__mcfpu_two_over_pi[i] << 32) | __mcfpu_two_over_pi[i + 1];
    return (uint32_t)(pair >> (32 - (end & 31)));
}

uint64_t __mcfpu_reduce(uint32_t bits) {
    unsigned exp = (bits >> 23) & 255;
    unsigned end = exp - 127 + 62 - 23;
    uint64_t mantissa = (bits & 0x7fffff) + 0x800000;
    uint64_t upper = ((uint64_t)window(end - 32) << 32) | window(end);
    uint64_t phase = upper * mantissa + ((window(end + 32) * mantissa) >> 32);
    if (bits >> 31) phase = -phase;
    /* Return two signed words so the provider can read both as scores. */
    return phase + (((phase >> 31) & 1) << 32);
}
