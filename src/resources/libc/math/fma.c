#include <math.h>
#include <stdint.h>

typedef uint64_t Word;
enum { WIDTH = 64, FRACTION = 52 };
#include "fma_impl.inc"

double fma(double x, double y, double z)
{
    Word bits = fused_bits(__builtin_bit_cast(Word, x), __builtin_bit_cast(Word, y),
                           __builtin_bit_cast(Word, z));
    return __builtin_bit_cast(double, bits);
}
