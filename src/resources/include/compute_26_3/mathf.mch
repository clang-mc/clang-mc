#once

// ============================================================================
// Minecraft Java Edition 26.3 `/compute` hardware-FPU accelerated <math.h> *f
// Requires `--mc-version 26.3` (predefines __CLANG_MC_MC263).
// All functions preserve callee-saved x0..x15 (large angles call an ordinary C helper).
// ============================================================================

// float fabsf(float x) — pure scoreboard sign-bit clear (3 commands, 0 macros)
fabsf:
    inline scoreboard players operation rax vm_regs = r0 vm_regs
    inline execute if score r0 vm_regs matches ..-1 run scoreboard players add rax vm_regs 2147483647
    inline execute if score r0 vm_regs matches ..-1 run scoreboard players add rax vm_regs 1
    ret

// float sqrtf(float x)
sqrtf:
    // ±0.0 -> x
    inline execute if score r0 vm_regs matches 0 run scoreboard players set rax vm_regs 0
    inline execute if score r0 vm_regs matches 0 run return 1
    inline execute if score r0 vm_regs matches -2147483648 run scoreboard players set rax vm_regs -2147483648
    inline execute if score r0 vm_regs matches -2147483648 run return 1
    // x < 0 or NaN (> 0x7F800000) -> NaN (0x7FC00000 = 2143289344)
    inline execute if score r0 vm_regs matches ..-1 run scoreboard players set rax vm_regs 2143289344
    inline execute if score r0 vm_regs matches ..-1 run return 1
    inline execute if score r0 vm_regs matches 2139095041.. run scoreboard players set rax vm_regs 2143289344
    inline execute if score r0 vm_regs matches 2139095041.. run return 1
    // +Inf -> +Inf
    inline execute if score r0 vm_regs matches 2139095040 run scoreboard players set rax vm_regs 2139095040
    inline execute if score r0 vm_regs matches 2139095040 run return 1
    inline scoreboard players operation t0 vm_regs = r0 vm_regs
    inline function std:fpu_fn/unpack_a
    inline data modify storage std:vm fpu_r set compute default float std:fpu/sqrt
    inline function std:fpu_fn/pack_r
    ret

// Vanilla sin/cos use a 65536-entry lookup table. Reduce x to a quadrant
// and a remainder in [-pi/4,pi/4], then use binary32 polynomials.
// The native slot API still exposes the vanilla operations directly.
#include "compute_26_3/reduce.mch"

__mcfpu_sincos:
    inline scoreboard players operation t0 vm_regs = r0 vm_regs
    inline function std:fpu_fn/unpack_a
    inline scoreboard players operation t1 vm_regs = fpu_exp vm_regs
    jge t1, 136, .large
    inline execute store result score fpu_k vm_regs run compute default float std:fpu/quadrant
    inline data modify storage std:vm fpu_x set compute default float std:fpu/reduce
    jmp .eval
.large:
    call __mcfpu_reduce
    inline scoreboard players operation fpu_k vm_regs = t0 vm_regs
    inline scoreboard players add fpu_k vm_regs 536870912
    inline scoreboard players set t1 vm_regs 1073741824
    inline scoreboard players operation fpu_k vm_regs /= t1 vm_regs
    inline scoreboard players add t0 vm_regs 536870912
    inline scoreboard players operation t0 vm_regs %= t1 vm_regs
    inline scoreboard players remove t0 vm_regs 536870912
    inline data modify storage std:vm fpu_x set compute default float std:fpu/reduce_large
.eval:
    inline scoreboard players set t1 vm_regs 4
    inline scoreboard players operation fpu_k vm_regs %= t1 vm_regs
    inline data modify storage std:vm fpu_s set compute default float std:fpu/sin_poly
    inline data modify storage std:vm fpu_cx set compute default float std:fpu/cos_poly
    inline execute if score fpu_k vm_regs matches 2..3 run data modify storage std:vm fpu_cx set compute default float std:fpu/neg_cx
    inline execute if score fpu_k vm_regs matches 1..2 run data modify storage std:vm fpu_s set compute default float std:fpu/neg_s
    inline scoreboard players set t1 vm_regs 2
    inline scoreboard players operation fpu_k vm_regs %= t1 vm_regs
    ret

sinf:
    inline execute if score r0 vm_regs matches 2139095040.. run scoreboard players set rax vm_regs 2143289344
    inline execute if score r0 vm_regs matches 2139095040.. run return 1
    inline execute if score r0 vm_regs matches -8388608..-1 run scoreboard players set rax vm_regs 2143289344
    inline execute if score r0 vm_regs matches -8388608..-1 run return 1
    inline execute if score r0 vm_regs matches 0 run scoreboard players set rax vm_regs 0
    inline execute if score r0 vm_regs matches 0 run return 1
    inline execute if score r0 vm_regs matches -2147483648 run scoreboard players set rax vm_regs -2147483648
    inline execute if score r0 vm_regs matches -2147483648 run return 1
    call __mcfpu_sincos
    inline execute if score fpu_k vm_regs matches 0 run data modify storage std:vm fpu_r set from storage std:vm fpu_s
    inline execute if score fpu_k vm_regs matches 1 run data modify storage std:vm fpu_r set from storage std:vm fpu_cx
    inline function std:fpu_fn/pack_r
    ret

cosf:
    inline execute if score r0 vm_regs matches 2139095040.. run scoreboard players set rax vm_regs 2143289344
    inline execute if score r0 vm_regs matches 2139095040.. run return 1
    inline execute if score r0 vm_regs matches -8388608..-1 run scoreboard players set rax vm_regs 2143289344
    inline execute if score r0 vm_regs matches -8388608..-1 run return 1
    inline execute if score r0 vm_regs matches 0 run scoreboard players set rax vm_regs 1065353216
    inline execute if score r0 vm_regs matches 0 run return 1
    inline execute if score r0 vm_regs matches -2147483648 run scoreboard players set rax vm_regs 1065353216
    inline execute if score r0 vm_regs matches -2147483648 run return 1
    call __mcfpu_sincos
    inline execute if score fpu_k vm_regs matches 0 run data modify storage std:vm fpu_r set from storage std:vm fpu_cx
    inline execute if score fpu_k vm_regs matches 1 run data modify storage std:vm fpu_r set from storage std:vm fpu_s
    inline function std:fpu_fn/pack_r
    ret

tanf:
    inline execute if score r0 vm_regs matches 2139095040.. run scoreboard players set rax vm_regs 2143289344
    inline execute if score r0 vm_regs matches 2139095040.. run return 1
    inline execute if score r0 vm_regs matches -8388608..-1 run scoreboard players set rax vm_regs 2143289344
    inline execute if score r0 vm_regs matches -8388608..-1 run return 1
    inline execute if score r0 vm_regs matches 0 run scoreboard players set rax vm_regs 0
    inline execute if score r0 vm_regs matches 0 run return 1
    inline execute if score r0 vm_regs matches -2147483648 run scoreboard players set rax vm_regs -2147483648
    inline execute if score r0 vm_regs matches -2147483648 run return 1
    call __mcfpu_sincos
    inline execute if score fpu_k vm_regs matches 0 run data modify storage std:vm fpu_r set compute default float std:fpu/tan_even
    inline execute if score fpu_k vm_regs matches 1 run data modify storage std:vm fpu_r set compute default float std:fpu/tan_odd
    inline function std:fpu_fn/pack_r
    ret

// float expf(float x)
expf:
    // ±0.0 -> 1.0f
    inline execute if score r0 vm_regs matches 0 run scoreboard players set rax vm_regs 1065353216
    inline execute if score r0 vm_regs matches 0 run return 1
    inline execute if score r0 vm_regs matches -2147483648 run scoreboard players set rax vm_regs 1065353216
    inline execute if score r0 vm_regs matches -2147483648 run return 1
    // NaN (exp == 255, man != 0) or +Inf / overflow (x >= 88.72284f = 0x42B17218 = 1118925336)
    inline execute if score r0 vm_regs matches 2139095041.. run scoreboard players set rax vm_regs 2143289344
    inline execute if score r0 vm_regs matches 2139095041.. run return 1
    inline execute if score r0 vm_regs matches 1118925336..2139095040 run scoreboard players set rax vm_regs 2139095040
    inline execute if score r0 vm_regs matches 1118925336..2139095040 run return 1
    // Negative NaN (-Inf is 0xFF800000 = -8388608; negative NaN is -8388607..-1)
    inline execute if score r0 vm_regs matches -8388607..-1 run scoreboard players set rax vm_regs 2143289344
    inline execute if score r0 vm_regs matches -8388607..-1 run return 1
    // Underflow to 0.0f for x <= -104.0f (0xC2D00000 = -1026555904; more negative has larger unsigned mag -> closer to -8388608)
    inline execute if score r0 vm_regs matches -1026555904..-8388608 run scoreboard players set rax vm_regs 0
    inline execute if score r0 vm_regs matches -1026555904..-8388608 run return 1
    inline scoreboard players operation t0 vm_regs = r0 vm_regs
    inline function std:fpu_fn/unpack_a
    // set compute stores 0 for non-finite results. Validate the provider
    // directly, independent of whether the previous NBT value changed.
    inline execute store success score fpu_cmp vm_regs run compute default float std:fpu/exp 0
    inline execute if score fpu_cmp vm_regs matches 0 run scoreboard players set rax vm_regs 2139095040
    inline execute if score fpu_cmp vm_regs matches 0 run return 1
    inline data modify storage std:vm fpu_r set compute default float std:fpu/exp
    inline function std:fpu_fn/pack_r
    ret

// float powf(float x, float y)
powf:
    // y == ±0.0 -> 1.0f
    inline execute if score r1 vm_regs matches 0 run scoreboard players set rax vm_regs 1065353216
    inline execute if score r1 vm_regs matches 0 run return 1
    inline execute if score r1 vm_regs matches -2147483648 run scoreboard players set rax vm_regs 1065353216
    inline execute if score r1 vm_regs matches -2147483648 run return 1
    // x == 1.0f -> 1.0f
    inline execute if score r0 vm_regs matches 1065353216 run scoreboard players set rax vm_regs 1065353216
    inline execute if score r0 vm_regs matches 1065353216 run return 1
    // NaN checks on x or y
    inline execute if score r0 vm_regs matches 2139095041.. run scoreboard players set rax vm_regs 2143289344
    inline execute if score r0 vm_regs matches 2139095041.. run return 1
    inline execute if score r0 vm_regs matches -8388607..-1 run scoreboard players set rax vm_regs 2143289344
    inline execute if score r0 vm_regs matches -8388607..-1 run return 1
    inline execute if score r1 vm_regs matches 2139095041.. run scoreboard players set rax vm_regs 2143289344
    inline execute if score r1 vm_regs matches 2139095041.. run return 1
    inline execute if score r1 vm_regs matches -8388607..-1 run scoreboard players set rax vm_regs 2143289344
    inline execute if score r1 vm_regs matches -8388607..-1 run return 1
    // Compare magnitudes using the positive binary32 encoding.
    mov r2, r0
    jge r2, 0, .abs_y
    add r2, -2147483648
.abs_y:
    mov r3, r1
    jge r3, 0, .special
    add r3, -2147483648
.special:
    je r3, 2139095040, .infinite_y
    inline scoreboard players operation t0 vm_regs = r1 vm_regs
    inline function std:fpu_fn/unpack_b
    // The sign of a zero, finite or infinite result depends on whether
    // the exponent is an odd integer. Nonintegral powers of finite,
    // strictly negative bases are domain errors.
    mov r4, 0
    jge r0, 0, .magnitude
    inline execute store result score r4 vm_regs run compute default float std:fpu/y_odd
.magnitude:
    je r2, 0, .zero
    je r2, 2139095040, .infinite_x
    jge r0, 0, .evaluate
    inline execute store result score t1 vm_regs run compute default float std:fpu/y_fractional
    jne t1, 0, .domain
.evaluate:
    inline scoreboard players operation t0 vm_regs = r2 vm_regs
    inline function std:fpu_fn/unpack_a
    inline execute store success score fpu_cmp vm_regs run compute default float std:fpu/pow 0
    inline scoreboard players operation t1 vm_regs = fpu_cmp vm_regs
    je t1, 0, .overflow
    inline data modify storage std:vm fpu_r set compute default float std:fpu/pow
    inline function std:fpu_fn/pack_r
.sign:
    je r4, 0, .done
    add rax, -2147483648
.done:
    ret
.domain:
    mov rax, 2143289344
    ret
.zero:
    jl r1, 0, .overflow
    mov rax, 0
    jmp .sign
.infinite_x:
    jg r1, 0, .overflow
    mov rax, 0
    jmp .sign
.overflow:
    mov rax, 2139095040
    jmp .sign
.infinite_y:
    mov rax, 1065353216
    je r2, 1065353216, .done
    mov rax, 0
    jl r2, 1065353216, .small
    jl r1, 0, .done
    mov rax, 2139095040
    ret
.small:
    jg r1, 0, .done
    mov rax, 2139095040
    ret

// float fmodf(float x, float y)
fmodf:
    // y == ±0.0 -> NaN
    inline execute if score r1 vm_regs matches 0 run scoreboard players set rax vm_regs 2143289344
    inline execute if score r1 vm_regs matches 0 run return 1
    inline execute if score r1 vm_regs matches -2147483648 run scoreboard players set rax vm_regs 2143289344
    inline execute if score r1 vm_regs matches -2147483648 run return 1
    // x == ±Inf or NaN, or y == NaN -> NaN
    inline execute if score r0 vm_regs matches 2139095040.. run scoreboard players set rax vm_regs 2143289344
    inline execute if score r0 vm_regs matches 2139095040.. run return 1
    inline execute if score r0 vm_regs matches -8388608..-1 run scoreboard players set rax vm_regs 2143289344
    inline execute if score r0 vm_regs matches -8388608..-1 run return 1
    inline execute if score r1 vm_regs matches 2139095041.. run scoreboard players set rax vm_regs 2143289344
    inline execute if score r1 vm_regs matches 2139095041.. run return 1
    inline execute if score r1 vm_regs matches -8388607..-1 run scoreboard players set rax vm_regs 2143289344
    inline execute if score r1 vm_regs matches -8388607..-1 run return 1
    // x == ±0.0 or y == ±Inf -> x
    inline execute if score r0 vm_regs matches 0 run scoreboard players set rax vm_regs 0
    inline execute if score r0 vm_regs matches 0 run return 1
    inline execute if score r0 vm_regs matches -2147483648 run scoreboard players set rax vm_regs -2147483648
    inline execute if score r0 vm_regs matches -2147483648 run return 1
    inline execute if score r1 vm_regs matches 2139095040 run scoreboard players operation rax vm_regs = r0 vm_regs
    inline execute if score r1 vm_regs matches 2139095040 run return 1
    inline execute if score r1 vm_regs matches -8388608 run scoreboard players operation rax vm_regs = r0 vm_regs
    inline execute if score r1 vm_regs matches -8388608 run return 1
    inline scoreboard players operation t0 vm_regs = r0 vm_regs
    inline function std:fpu_fn/unpack_a
    inline scoreboard players operation t0 vm_regs = r1 vm_regs
    inline function std:fpu_fn/unpack_b
    inline data modify storage std:vm fpu_r set compute default float std:fpu/mod
    inline function std:fpu_fn/pack_r
    // Preserve sign of -0.0 when x < 0 and remainder == 0
    inline execute if score rax vm_regs matches 0 if score r0 vm_regs matches ..-1 run scoreboard players set rax vm_regs -2147483648
    ret

// float floorf(float x)
floorf:
    inline execute if score r0 vm_regs matches 0 run scoreboard players set rax vm_regs 0
    inline execute if score r0 vm_regs matches 0 run return 1
    inline execute if score r0 vm_regs matches -2147483648 run scoreboard players set rax vm_regs -2147483648
    inline execute if score r0 vm_regs matches -2147483648 run return 1
    inline scoreboard players operation t0 vm_regs = r0 vm_regs
    inline function std:fpu_fn/unpack_a
    // |x| >= 2^23 (exp >= 150, including ±Inf/NaN): already integral
    inline execute if score fpu_exp vm_regs matches 150.. run scoreboard players operation rax vm_regs = r0 vm_regs
    inline execute if score fpu_exp vm_regs matches 150.. run return 1
    inline data modify storage std:vm fpu_r set compute default float std:fpu/floor
    inline function std:fpu_fn/pack_r
    ret

// float ceilf(float x)
ceilf:
    inline execute if score r0 vm_regs matches 0 run scoreboard players set rax vm_regs 0
    inline execute if score r0 vm_regs matches 0 run return 1
    inline execute if score r0 vm_regs matches -2147483648 run scoreboard players set rax vm_regs -2147483648
    inline execute if score r0 vm_regs matches -2147483648 run return 1
    inline scoreboard players operation t0 vm_regs = r0 vm_regs
    inline function std:fpu_fn/unpack_a
    inline execute if score fpu_exp vm_regs matches 150.. run scoreboard players operation rax vm_regs = r0 vm_regs
    inline execute if score fpu_exp vm_regs matches 150.. run return 1
    inline data modify storage std:vm fpu_r set compute default float std:fpu/ceil
    inline function std:fpu_fn/pack_r
    inline execute if score rax vm_regs matches 0 if score r0 vm_regs matches ..-1 run scoreboard players set rax vm_regs -2147483648
    ret

// float truncf(float x)
truncf:
    inline execute if score r0 vm_regs matches 0 run scoreboard players set rax vm_regs 0
    inline execute if score r0 vm_regs matches 0 run return 1
    inline execute if score r0 vm_regs matches -2147483648 run scoreboard players set rax vm_regs -2147483648
    inline execute if score r0 vm_regs matches -2147483648 run return 1
    inline scoreboard players operation t0 vm_regs = r0 vm_regs
    inline function std:fpu_fn/unpack_a
    inline execute if score fpu_exp vm_regs matches 150.. run scoreboard players operation rax vm_regs = r0 vm_regs
    inline execute if score fpu_exp vm_regs matches 150.. run return 1
    inline data modify storage std:vm fpu_r set compute default float std:fpu/truncate
    inline function std:fpu_fn/pack_r
    inline execute if score rax vm_regs matches 0 if score r0 vm_regs matches ..-1 run scoreboard players set rax vm_regs -2147483648
    ret

// float roundf(float x) — C99 ties-away-from-zero via round(abs(x)) + input sign
roundf:
    inline execute if score r0 vm_regs matches 0 run scoreboard players set rax vm_regs 0
    inline execute if score r0 vm_regs matches 0 run return 1
    inline execute if score r0 vm_regs matches -2147483648 run scoreboard players set rax vm_regs -2147483648
    inline execute if score r0 vm_regs matches -2147483648 run return 1
    inline scoreboard players operation t0 vm_regs = r0 vm_regs
    inline function std:fpu_fn/unpack_a
    inline execute if score fpu_exp vm_regs matches 150.. run scoreboard players operation rax vm_regs = r0 vm_regs
    inline execute if score fpu_exp vm_regs matches 150.. run return 1
    inline data modify storage std:vm fpu_r set compute default float std:fpu/round_abs
    inline function std:fpu_fn/pack_r
    inline scoreboard players set t2 vm_regs -2147483648
    inline execute if score r0 vm_regs matches ..-1 run scoreboard players operation rax vm_regs += t2 vm_regs
    ret
