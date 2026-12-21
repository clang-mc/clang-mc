// Mcasm unsigned integer to binary32 conversion, round-to-nearest, ties-to-even.

#define SINGLE_PRECISION
#include "fp_lib.h"

COMPILER_RT_ABI fp_t __floatsisf(si_int a);

COMPILER_RT_ABI fp_t __floatunsisf(su_int a) {
  // Use the selected signed helper (including fast_sf) explicitly. A cast
  // of a known nonnegative value can lower back to __floatunsisf.
  if (a < signBit)
    return __floatsisf((si_int)a);

  // In [2^31, 2^32) the leading bit is implicit and the spacing is 256.
  const int exponent = typeWidth - 1;
  const int shift = exponent - significandBits;
  const rep_t fraction = (a - signBit) >> shift;
  const rep_t remainder = a & ((REP_C(1) << shift) - 1);
  const rep_t half = REP_C(1) << (shift - 1);

  // A tie rounds up only for an odd fraction. Adding the carry to the
  // representation also handles the final interval rounding up to 2^32.
  const rep_t carry = (remainder + half - 1 + (fraction & 1)) >> shift;
  return fromRep(((rep_t)(exponent + exponentBias) << significandBits) +
                 fraction + carry);
}
