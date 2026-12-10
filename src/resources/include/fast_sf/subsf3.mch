#once

#include "fast_sf/addsf3.mch"

// float __subsf3(float a, float b)
__subsf3:
    add r1, -2147483648
    jmp __addsf3
