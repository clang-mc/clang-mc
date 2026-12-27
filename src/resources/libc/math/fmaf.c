#include <math.h>
#include <stdint.h>

typedef uint32_t Word;
enum { WIDTH = 32, FRACTION = 23 };
#include "fma_impl.inc"

float fmaf(float x, float y, float z)
{
    Word bits = fused_bits(__builtin_bit_cast(Word, x), __builtin_bit_cast(Word, y),
                           __builtin_bit_cast(Word, z));
    return __builtin_bit_cast(float, bits);
}
