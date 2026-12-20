#once

// ============================================================================
// Minecraft Java Edition 26.3 `/compute` hardware-FPU accelerated <math.h> *f
// Requires `--mc-version 26.3` (predefines __CLANG_MC_MC263).
// All functions preserve callee-saved x0..x7 without stack frames or macros.
// ============================================================================

// float fabsf(float x) — pure scoreboard sign-bit clear (3 commands, 0 macros)
fabsf:
	inline scoreboard players operation rax vm_regs = r0 vm_regs
	inline execute if score rax vm_regs matches ..-1 run scoreboard players add rax vm_regs 2147483647
	inline execute if score rax vm_regs matches ..-1 run scoreboard players add rax vm_regs 1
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

// float sinf(float x)
sinf:
	inline execute if score r0 vm_regs matches 0 run scoreboard players set rax vm_regs 0
	inline execute if score r0 vm_regs matches 0 run return 1
	inline execute if score r0 vm_regs matches -2147483648 run scoreboard players set rax vm_regs -2147483648
	inline execute if score r0 vm_regs matches -2147483648 run return 1
	inline scoreboard players operation t0 vm_regs = r0 vm_regs
	inline function std:fpu_fn/unpack_a
	// ±Inf / NaN (exp == 255) -> NaN
	inline execute if score fpu_exp vm_regs matches 255 run scoreboard players set rax vm_regs 2143289344
	inline execute if score fpu_exp vm_regs matches 255 run return 1
	inline data modify storage std:vm fpu_r set compute default float std:fpu/sin
	inline function std:fpu_fn/pack_r
	ret

// float cosf(float x)
cosf:
	inline execute if score r0 vm_regs matches 0 run scoreboard players set rax vm_regs 1065353216
	inline execute if score r0 vm_regs matches 0 run return 1
	inline execute if score r0 vm_regs matches -2147483648 run scoreboard players set rax vm_regs 1065353216
	inline execute if score r0 vm_regs matches -2147483648 run return 1
	inline scoreboard players operation t0 vm_regs = r0 vm_regs
	inline function std:fpu_fn/unpack_a
	inline execute if score fpu_exp vm_regs matches 255 run scoreboard players set rax vm_regs 2143289344
	inline execute if score fpu_exp vm_regs matches 255 run return 1
	inline data modify storage std:vm fpu_r set compute default float std:fpu/cos
	inline function std:fpu_fn/pack_r
	ret

// float tanf(float x)
tanf:
	inline execute if score r0 vm_regs matches 0 run scoreboard players set rax vm_regs 0
	inline execute if score r0 vm_regs matches 0 run return 1
	inline execute if score r0 vm_regs matches -2147483648 run scoreboard players set rax vm_regs -2147483648
	inline execute if score r0 vm_regs matches -2147483648 run return 1
	inline scoreboard players operation t0 vm_regs = r0 vm_regs
	inline function std:fpu_fn/unpack_a
	inline execute if score fpu_exp vm_regs matches 255 run scoreboard players set rax vm_regs 2143289344
	inline execute if score fpu_exp vm_regs matches 255 run return 1
	inline execute store success score fpu_cmp vm_regs run data modify storage std:vm fpu_r set compute default float std:fpu/tan
	inline execute if score fpu_cmp vm_regs matches 0 run scoreboard players set rax vm_regs 2139095040
	inline execute if score fpu_cmp vm_regs matches 0 run return 1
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
	inline execute store success score fpu_cmp vm_regs run data modify storage std:vm fpu_r set compute default float std:fpu/exp
	inline execute if score fpu_cmp vm_regs matches 0 run scoreboard players set rax vm_regs 2139095040
	inline execute if score fpu_cmp vm_regs matches 0 run return 1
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
	// x == ±0.0: y > 0 -> 0.0f, y < 0 -> +Inf
	inline execute if score r0 vm_regs matches 0 if score r1 vm_regs matches 1.. run scoreboard players set rax vm_regs 0
	inline execute if score r0 vm_regs matches 0 if score r1 vm_regs matches 1.. run return 1
	inline execute if score r0 vm_regs matches 0 if score r1 vm_regs matches ..-1 run scoreboard players set rax vm_regs 2139095040
	inline execute if score r0 vm_regs matches 0 if score r1 vm_regs matches ..-1 run return 1
	inline scoreboard players operation t0 vm_regs = r0 vm_regs
	inline function std:fpu_fn/unpack_a
	inline scoreboard players operation t0 vm_regs = r1 vm_regs
	inline function std:fpu_fn/unpack_b
	inline execute store success score fpu_cmp vm_regs run data modify storage std:vm fpu_r set compute default float std:fpu/pow
	inline execute if score fpu_cmp vm_regs matches 0 run scoreboard players set rax vm_regs 2143289344
	inline execute if score fpu_cmp vm_regs matches 0 run return 1
	inline function std:fpu_fn/pack_r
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

// ---- <mcfpu.h> standard-ABI helpers (r0 -> slot / rax) ----
__mcfpu_isqrt:
	inline function std:fpu_fn/isqrt
	ret

__mcfpu_read_r_f32:
	inline function std:fpu_fn/pack_r
	ret

__mcfpu_hypotf:
	inline scoreboard players operation t0 vm_regs = r0 vm_regs
	inline function std:fpu_fn/unpack_a
	inline scoreboard players operation t0 vm_regs = r1 vm_regs
	inline function std:fpu_fn/unpack_b
	inline data modify storage std:vm fpu_r set compute default float std:fpu/hypot
	inline function std:fpu_fn/pack_r
	ret

__mcfpu_length3f:
	inline scoreboard players operation t0 vm_regs = r0 vm_regs
	inline function std:fpu_fn/unpack_a
	inline scoreboard players operation t0 vm_regs = r1 vm_regs
	inline function std:fpu_fn/unpack_b
	inline scoreboard players operation t0 vm_regs = r2 vm_regs
	inline function std:fpu_fn/unpack_c
	inline data modify storage std:vm fpu_r set compute default float std:fpu/length3
	inline function std:fpu_fn/pack_r
	ret

__mcfpu_load_a_int:
	inline data modify storage std:vm fpu_a set compute default float std:fpu/from_r0
	ret

__mcfpu_load_a_bits:
	inline scoreboard players operation t0 vm_regs = r0 vm_regs
	inline function std:fpu_fn/unpack_a
	ret

__mcfpu_load_b_int:
	inline data modify storage std:vm fpu_b set compute default float std:fpu/from_r0
	ret

__mcfpu_load_b_bits:
	inline scoreboard players operation t0 vm_regs = r0 vm_regs
	inline function std:fpu_fn/unpack_b
	ret

__mcfpu_load_c_int:
	inline data modify storage std:vm fpu_c set compute default float std:fpu/from_r0
	ret

__mcfpu_load_c_bits:
	inline scoreboard players operation t0 vm_regs = r0 vm_regs
	inline function std:fpu_fn/unpack_c
	ret

__mcfpu_load_a0_int:
	inline data modify storage std:vm fpu_a0 set compute default float std:fpu/from_r0
	ret

__mcfpu_load_a0_bits:
	inline scoreboard players operation t0 vm_regs = r0 vm_regs
	inline function std:fpu_fn/unpack_a0
	ret

__mcfpu_load_a1_int:
	inline data modify storage std:vm fpu_a1 set compute default float std:fpu/from_r0
	ret

__mcfpu_load_a1_bits:
	inline scoreboard players operation t0 vm_regs = r0 vm_regs
	inline function std:fpu_fn/unpack_a1
	ret

__mcfpu_load_a2_int:
	inline data modify storage std:vm fpu_a2 set compute default float std:fpu/from_r0
	ret

__mcfpu_load_a2_bits:
	inline scoreboard players operation t0 vm_regs = r0 vm_regs
	inline function std:fpu_fn/unpack_a2
	ret

__mcfpu_load_a3_int:
	inline data modify storage std:vm fpu_a3 set compute default float std:fpu/from_r0
	ret

__mcfpu_load_a3_bits:
	inline scoreboard players operation t0 vm_regs = r0 vm_regs
	inline function std:fpu_fn/unpack_a3
	ret

__mcfpu_load_b0_int:
	inline data modify storage std:vm fpu_b0 set compute default float std:fpu/from_r0
	ret

__mcfpu_load_b0_bits:
	inline scoreboard players operation t0 vm_regs = r0 vm_regs
	inline function std:fpu_fn/unpack_b0
	ret

__mcfpu_load_b1_int:
	inline data modify storage std:vm fpu_b1 set compute default float std:fpu/from_r0
	ret

__mcfpu_load_b1_bits:
	inline scoreboard players operation t0 vm_regs = r0 vm_regs
	inline function std:fpu_fn/unpack_b1
	ret

__mcfpu_load_b2_int:
	inline data modify storage std:vm fpu_b2 set compute default float std:fpu/from_r0
	ret

__mcfpu_load_b2_bits:
	inline scoreboard players operation t0 vm_regs = r0 vm_regs
	inline function std:fpu_fn/unpack_b2
	ret

__mcfpu_load_b3_int:
	inline data modify storage std:vm fpu_b3 set compute default float std:fpu/from_r0
	ret

__mcfpu_load_b3_bits:
	inline scoreboard players operation t0 vm_regs = r0 vm_regs
	inline function std:fpu_fn/unpack_b3
	ret

// ---- MC 26.3 `/compute` dynamic shifts (available via <mcfpu.h> after bits.mch retirement) ----
__mcfpu_shl:
	inline execute if score r1 vm_regs matches 0..30 store result score t0 vm_regs run compute default integer std:bits/pow2_r1
	inline execute if score r1 vm_regs matches 0..30 run scoreboard players operation rax vm_regs = r0 vm_regs
	inline execute if score r1 vm_regs matches 0..30 run scoreboard players operation rax vm_regs *= t0 vm_regs
	inline execute if score r1 vm_regs matches 0..30 run return 1
	inline execute if score r1 vm_regs matches 31 run scoreboard players set t0 vm_regs -2147483648
	inline execute if score r1 vm_regs matches 31 run scoreboard players operation rax vm_regs = r0 vm_regs
	inline execute if score r1 vm_regs matches 31 run scoreboard players operation rax vm_regs *= t0 vm_regs
	inline execute if score r1 vm_regs matches 31 run return 1
	inline scoreboard players set rax vm_regs 0
	ret

__mcfpu_sar:
	inline execute if score r1 vm_regs matches 0..30 store result score rax vm_regs run compute default integer std:bits/sar_r0_r1
	inline execute if score r1 vm_regs matches 0..30 run return 1
	inline execute if score r1 vm_regs matches 31 if score r0 vm_regs matches ..-1 run scoreboard players set rax vm_regs -1
	inline execute if score r1 vm_regs matches 31 if score r0 vm_regs matches 0.. run scoreboard players set rax vm_regs 0
	inline execute if score r1 vm_regs matches 31 run return 1
	inline scoreboard players set rax vm_regs 0
	ret

__mcfpu_shr:
	inline execute if score r1 vm_regs matches 0 run scoreboard players operation rax vm_regs = r0 vm_regs
	inline execute if score r1 vm_regs matches 0 run return 1
	inline execute if score r1 vm_regs matches 1..30 if score r0 vm_regs matches 0.. store result score rax vm_regs run compute default integer std:bits/sar_r0_r1
	inline execute if score r1 vm_regs matches 1..30 if score r0 vm_regs matches ..-1 store result score rax vm_regs run compute default integer std:bits/shr_neg_r0_r1
	inline execute if score r1 vm_regs matches 1..30 run return 1
	inline execute if score r1 vm_regs matches 31 if score r0 vm_regs matches ..-1 run scoreboard players set rax vm_regs 1
	inline execute if score r1 vm_regs matches 31 if score r0 vm_regs matches 0.. run scoreboard players set rax vm_regs 0
	inline execute if score r1 vm_regs matches 31 run return 1
	inline scoreboard players set rax vm_regs 0
	ret


