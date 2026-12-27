#once

cabi 2
#include "_ll_std"

cinit
	mov	r0, mcasm_static_4db104dc6b6190efee40c2d37205e710
	mov	r1, mcasm_static_56c56803ae5a8159b19b50d7988acae7
	mul	r1, 4
	mov	[r0], r1
	mov	r1, mcasm_static_1644a7f3b2eb222fb2ffe108edae64ca
	mul	r1, 4
	mov	[r0+1], r1
	mov	r1, mcasm_static_1644a7f3b2eb222fb2ffe108edae64ca
	mul	r1, 4
	mov	[r0+2], r1
	mov	r1, mcasm_static_1644a7f3b2eb222fb2ffe108edae64ca
	mul	r1, 4
	mov	[r0+3], r1
	mov	r1, mcasm_static_1644a7f3b2eb222fb2ffe108edae64ca
	mul	r1, 4
	mov	[r0+4], r1
	mov	r1, mcasm_static_1644a7f3b2eb222fb2ffe108edae64ca
	mul	r1, 4
	mov	[r0+5], r1
	mov	r1, mcasm_static_1644a7f3b2eb222fb2ffe108edae64ca
	mul	r1, 4
	mov	[r0+6], r1
	mov	r1, mcasm_static_1644a7f3b2eb222fb2ffe108edae64ca
	mul	r1, 4
	mov	[r0+7], r1
	mov	r1, mcasm_static_1644a7f3b2eb222fb2ffe108edae64ca
	mul	r1, 4
	mov	[r0+8], r1
	mov	r1, mcasm_static_1644a7f3b2eb222fb2ffe108edae64ca
	mul	r1, 4
	mov	[r0+9], r1
	mov	r0, mcasm_static_d446f5aa9ba5536f3ca005c14c2ce07f
	movd	r1, __mc_sqrtf_domain
	mov	[r0], r1
	movd	r1, two_way_long_needle
	mov	[r0+1], r1
	movd	r1, two_way_long_needle.66
	mov	[r0+2], r1
	ret

// -- Begin function sqrt
sqrt:                                   // @sqrt
// %bb.0:
sub	rsp, 4
	mov	[rsp+3], x0                     // 4-byte Spill
	mov	[rsp+2], x1                     // 4-byte Spill
	mov	[rsp+1], x2                     // 4-byte Spill
	mov	[rsp], x3                       // 4-byte Spill
	mov	r2, 0
	mov	r3, 0
	mov	x0, 0
	mov	x1, r0
	mov	x2, r1
	call	__ltdf2
	jg	rax, -1, .LBB0_2
// %bb.1:
	mov	r0, mcasm_static_65f94e8333e398b8ab4c2eb8b4427db0
	mov	[r0], 33
	mov	t0, 2146959360
	jmp	.LBB0_5
.LBB0_2:
	mov	t0, x2
	mov	r0, x2
	div	r0, 1073741824
	div	r0, 2
	mul	r0, -2147483648
	mov	r1, x2
	sub	r1, r0
	inline execute store success score r0 vm_regs unless score r1 vm_regs matches ..2146435072
	inline execute store success score r2 vm_regs unless score x1 vm_regs matches 0
	inline execute if score r1 vm_regs matches 2146435072 run scoreboard players operation r0 vm_regs = r2 vm_regs
	mov	t4, x1
	mov	t5, r1
	call	__mcasm_and_255
	mov	r3, rax
	add	r1, x1
	sub	r1, r3
	inline execute store success score r3 vm_regs unless score x2 vm_regs matches 2146435072
	add	r3, r2
	mov	r2, 1
	inline execute unless score r1 vm_regs matches 0 unless score r3 vm_regs matches 0 run scoreboard players set r2 vm_regs 0
	mov	r1, r2
	add	r1, r0
	rem	r0, 16
	rem	r2, 16
	mul	r2, 16
	add	r2, r0
	inline execute store result storage std:vm bitand.idx int 1 run scoreboard players get r2 vm_regs
	inline function std:_internal/bit_and_nibble with storage std:vm bitand
	mov	r0, rax
	sub	r1, r0
	jz	r1, .LBB0_4
// %bb.3:
	mov	x0, x1
	jmp	.LBB0_5
.LBB0_4:
	mov	r2, 0
	mov	r3, 1072693248
	mov	r0, x1
	mov	x0, t0
	mov	r1, t0
	call	__gtdf2
	mov	x2, x1
	inline execute if score rax vm_regs matches ..0 run scoreboard players set x2 vm_regs 0
	mov	x3, x0
	inline execute if score rax vm_regs matches ..0 run scoreboard players set x3 vm_regs 1072693248
	mov	r0, x1
	mov	r1, x0
	mov	r2, x2
	mov	r3, x3
	call	__divdf3
	mov	r3, t0
	mov	r0, x2
	mov	r1, x3
	mov	r2, rax
	call	__adddf3
	mov	r2, 0
	mov	r3, 1071644672
	mov	r1, t0
	mov	r0, rax
	call	__muldf3
	mov	x2, rax
	mov	x3, t0
	mov	r0, x1
	mov	r1, x0
	mov	r2, rax
	mov	r3, t0
	call	__divdf3
	mov	r3, t0
	mov	r0, x2
	mov	r1, x3
	mov	r2, rax
	call	__adddf3
	mov	r2, 0
	mov	r3, 1071644672
	mov	r1, t0
	mov	r0, rax
	call	__muldf3
	mov	x2, rax
	mov	x3, t0
	mov	r0, x1
	mov	r1, x0
	mov	r2, rax
	mov	r3, t0
	call	__divdf3
	mov	r3, t0
	mov	r0, x2
	mov	r1, x3
	mov	r2, rax
	call	__adddf3
	mov	r2, 0
	mov	r3, 1071644672
	mov	r1, t0
	mov	r0, rax
	call	__muldf3
	mov	x2, rax
	mov	x3, t0
	mov	r0, x1
	mov	r1, x0
	mov	r2, rax
	mov	r3, t0
	call	__divdf3
	mov	r3, t0
	mov	r0, x2
	mov	r1, x3
	mov	r2, rax
	call	__adddf3
	mov	r2, 0
	mov	r3, 1071644672
	mov	r1, t0
	mov	r0, rax
	call	__muldf3
	mov	x2, rax
	mov	x3, t0
	mov	r0, x1
	mov	r1, x0
	mov	r2, rax
	mov	r3, t0
	call	__divdf3
	mov	r3, t0
	mov	r0, x2
	mov	r1, x3
	mov	r2, rax
	call	__adddf3
	mov	r2, 0
	mov	r3, 1071644672
	mov	r1, t0
	mov	r0, rax
	call	__muldf3
	mov	x2, rax
	mov	x3, t0
	mov	r0, x1
	mov	r1, x0
	mov	r2, rax
	mov	r3, t0
	call	__divdf3
	mov	r3, t0
	mov	r0, x2
	mov	r1, x3
	mov	r2, rax
	call	__adddf3
	mov	r2, 0
	mov	r3, 1071644672
	mov	r1, t0
	mov	r0, rax
	call	__muldf3
	mov	x2, rax
	mov	x3, t0
	mov	r0, x1
	mov	r1, x0
	mov	r2, rax
	mov	r3, t0
	call	__divdf3
	mov	r3, t0
	mov	r0, x2
	mov	r1, x3
	mov	r2, rax
	call	__adddf3
	mov	r2, 0
	mov	r3, 1071644672
	mov	r1, t0
	mov	r0, rax
	call	__muldf3
	mov	x2, rax
	mov	x3, t0
	mov	r0, x1
	mov	r1, x0
	mov	r2, rax
	mov	r3, t0
	call	__divdf3
	mov	r3, t0
	mov	r0, x2
	mov	r1, x3
	mov	r2, rax
	call	__adddf3
	mov	r2, 0
	mov	r3, 1071644672
	mov	r1, t0
	mov	r0, rax
	call	__muldf3
	mov	x2, rax
	mov	x3, t0
	mov	r0, x1
	mov	r1, x0
	mov	r2, rax
	mov	r3, t0
	call	__divdf3
	mov	r3, t0
	mov	r0, x2
	mov	r1, x3
	mov	r2, rax
	call	__adddf3
	mov	r2, 0
	mov	r3, 1071644672
	mov	r1, t0
	mov	r0, rax
	call	__muldf3
	mov	x2, rax
	mov	x3, t0
	mov	r0, x1
	mov	r1, x0
	mov	r2, rax
	mov	r3, t0
	call	__divdf3
	mov	r3, t0
	mov	r0, x2
	mov	r1, x3
	mov	r2, rax
	call	__adddf3
	mov	r2, 0
	mov	r3, 1071644672
	mov	r1, t0
	mov	r0, rax
	call	__muldf3
	mov	x2, rax
	mov	x3, t0
	mov	r0, x1
	mov	r1, x0
	mov	r2, rax
	mov	r3, t0
	call	__divdf3
	mov	r3, t0
	mov	r0, x2
	mov	r1, x3
	mov	r2, rax
	call	__adddf3
	mov	r2, 0
	mov	r3, 1071644672
	mov	r1, t0
	mov	r0, rax
	call	__muldf3
	mov	x2, rax
	mov	x3, t0
	mov	r0, x1
	mov	r1, x0
	mov	r2, rax
	mov	r3, t0
	call	__divdf3
	mov	r3, t0
	mov	r0, x2
	mov	r1, x3
	mov	r2, rax
	call	__adddf3
	mov	r2, 0
	mov	r3, 1071644672
	mov	r1, t0
	mov	r0, rax
	call	__muldf3
	mov	x2, rax
	mov	x3, t0
	mov	r0, x1
	mov	r1, x0
	mov	r2, rax
	mov	r3, t0
	call	__divdf3
	mov	r3, t0
	mov	r0, x2
	mov	r1, x3
	mov	r2, rax
	call	__adddf3
	mov	r2, 0
	mov	r3, 1071644672
	mov	r1, t0
	mov	r0, rax
	call	__muldf3
	mov	x2, rax
	mov	x3, t0
	mov	r0, x1
	mov	r1, x0
	mov	r2, rax
	mov	r3, t0
	call	__divdf3
	mov	r3, t0
	mov	r0, x2
	mov	r1, x3
	mov	r2, rax
	call	__adddf3
	mov	r2, 0
	mov	r3, 1071644672
	mov	r1, t0
	mov	r0, rax
	call	__muldf3
	mov	x2, rax
	mov	x3, t0
	mov	r0, x1
	mov	r1, x0
	mov	r2, rax
	mov	r3, t0
	call	__divdf3
	mov	r3, t0
	mov	r0, x2
	mov	r1, x3
	mov	r2, rax
	call	__adddf3
	mov	r2, 0
	mov	r3, 1071644672
	mov	r1, t0
	mov	r0, rax
	call	__muldf3
	mov	x2, rax
	mov	x3, t0
	mov	r0, x1
	mov	r1, x0
	mov	r2, rax
	mov	r3, t0
	call	__divdf3
	mov	r3, t0
	mov	r0, x2
	mov	r1, x3
	mov	r2, rax
	call	__adddf3
	mov	r2, 0
	mov	r3, 1071644672
	mov	r1, t0
	mov	r0, rax
	call	__muldf3
	mov	x2, rax
	mov	x3, t0
	mov	r0, x1
	mov	r1, x0
	mov	r2, rax
	mov	r3, t0
	call	__divdf3
	mov	r3, t0
	mov	r0, x2
	mov	r1, x3
	mov	r2, rax
	call	__adddf3
	mov	r2, 0
	mov	r3, 1071644672
	mov	r1, t0
	mov	r0, rax
	call	__muldf3
	mov	x2, rax
	mov	x3, t0
	mov	r0, x1
	mov	r1, x0
	mov	r2, rax
	mov	r3, t0
	call	__divdf3
	mov	r3, t0
	mov	r0, x2
	mov	r1, x3
	mov	r2, rax
	call	__adddf3
	mov	r2, 0
	mov	r3, 1071644672
	mov	r1, t0
	mov	r0, rax
	call	__muldf3
	mov	x2, rax
	mov	x3, t0
	mov	r0, x1
	mov	r1, x0
	mov	r2, rax
	mov	r3, t0
	call	__divdf3
	mov	r3, t0
	mov	r0, x2
	mov	r1, x3
	mov	r2, rax
	call	__adddf3
	mov	r2, 0
	mov	r3, 1071644672
	mov	r1, t0
	mov	r0, rax
	call	__muldf3
	mov	x2, rax
	mov	x3, t0
	mov	r0, x1
	mov	r1, x0
	mov	r2, rax
	mov	r3, t0
	call	__divdf3
	mov	r3, t0
	mov	r0, x2
	mov	r1, x3
	mov	r2, rax
	call	__adddf3
	mov	r2, 0
	mov	r3, 1071644672
	mov	r1, t0
	mov	r0, rax
	call	__muldf3
	mov	x2, rax
	mov	x3, t0
	mov	r0, x1
	mov	r1, x0
	mov	r2, rax
	mov	r3, t0
	call	__divdf3
	mov	r3, t0
	mov	r0, x2
	mov	r1, x3
	mov	r2, rax
	call	__adddf3
	mov	r2, 0
	mov	r3, 1071644672
	mov	r1, t0
	mov	r0, rax
	call	__muldf3
	mov	x2, rax
	mov	x3, t0
	mov	r0, x1
	mov	r1, x0
	mov	r2, rax
	mov	r3, t0
	call	__divdf3
	mov	r3, t0
	mov	r0, x2
	mov	r1, x3
	mov	r2, rax
	call	__adddf3
	mov	r2, 0
	mov	r3, 1071644672
	mov	r1, t0
	mov	r0, rax
	call	__muldf3
	mov	x2, rax
	mov	x3, t0
	mov	r0, x1
	mov	r1, x0
	mov	r2, rax
	mov	r3, t0
	call	__divdf3
	mov	r3, t0
	mov	r0, x2
	mov	r1, x3
	mov	r2, rax
	call	__adddf3
	mov	r2, 0
	mov	r3, 1071644672
	mov	r1, t0
	mov	r0, rax
	call	__muldf3
	mov	x2, rax
	mov	x3, t0
	mov	r0, x1
	mov	r1, x0
	mov	r2, rax
	mov	r3, t0
	call	__divdf3
	mov	r3, t0
	mov	r0, x2
	mov	r1, x3
	mov	r2, rax
	call	__adddf3
	mov	r2, 0
	mov	r3, 1071644672
	mov	r1, t0
	mov	r0, rax
	call	__muldf3
	mov	x2, rax
	mov	x3, t0
	mov	r0, x1
	mov	r1, x0
	mov	r2, rax
	mov	r3, t0
	call	__divdf3
	mov	r3, t0
	mov	r0, x2
	mov	r1, x3
	mov	r2, rax
	call	__adddf3
	mov	r2, 0
	mov	r3, 1071644672
	mov	r1, t0
	mov	r0, rax
	call	__muldf3
	mov	x2, rax
	mov	x3, t0
	mov	r0, x1
	mov	r1, x0
	mov	r2, rax
	mov	r3, t0
	call	__divdf3
	mov	r3, t0
	mov	r0, x2
	mov	r1, x3
	mov	r2, rax
	call	__adddf3
	mov	r2, 0
	mov	r3, 1071644672
	mov	r1, t0
	mov	r0, rax
	call	__muldf3
	mov	x2, rax
	mov	x3, t0
	mov	r0, x1
	mov	r1, x0
	mov	r2, rax
	mov	r3, t0
	call	__divdf3
	mov	r3, t0
	mov	r0, x2
	mov	r1, x3
	mov	r2, rax
	call	__adddf3
	mov	r2, 0
	mov	r3, 1071644672
	mov	r1, t0
	mov	r0, rax
	call	__muldf3
	mov	x2, rax
	mov	x3, t0
	mov	r0, x1
	mov	r1, x0
	mov	r2, rax
	mov	r3, t0
	call	__divdf3
	mov	r3, t0
	mov	r0, x2
	mov	r1, x3
	mov	r2, rax
	call	__adddf3
	mov	r2, 0
	mov	r3, 1071644672
	mov	r1, t0
	mov	r0, rax
	call	__muldf3
	mov	x2, rax
	mov	x3, t0
	mov	r0, x1
	mov	r1, x0
	mov	r2, rax
	mov	r3, t0
	call	__divdf3
	mov	r3, t0
	mov	r0, x2
	mov	r1, x3
	mov	r2, rax
	call	__adddf3
	mov	r2, 0
	mov	r3, 1071644672
	mov	r1, t0
	mov	r0, rax
	call	__muldf3
	mov	x2, rax
	mov	x3, t0
	mov	r0, x1
	mov	r1, x0
	mov	r2, rax
	mov	r3, t0
	call	__divdf3
	mov	r3, t0
	mov	r0, x2
	mov	r1, x3
	mov	r2, rax
	call	__adddf3
	mov	r2, 0
	mov	r3, 1071644672
	mov	r1, t0
	mov	r0, rax
	call	__muldf3
	mov	x2, rax
	mov	x3, t0
	mov	r0, x1
	mov	r1, x0
	mov	r2, rax
	mov	r3, t0
	call	__divdf3
	mov	r3, t0
	mov	r0, x2
	mov	r1, x3
	mov	r2, rax
	call	__adddf3
	mov	r2, 0
	mov	r3, 1071644672
	mov	r1, t0
	mov	r0, rax
	call	__muldf3
	mov	x2, rax
	mov	x3, t0
	mov	r0, x1
	mov	r1, x0
	mov	r2, rax
	mov	r3, t0
	call	__divdf3
	mov	r3, t0
	mov	r0, x2
	mov	r1, x3
	mov	r2, rax
	call	__adddf3
	mov	r2, 0
	mov	r3, 1071644672
	mov	r1, t0
	mov	r0, rax
	call	__muldf3
	mov	x0, rax
.LBB0_5:
	mov	rax, x0
	mov	x3, [rsp]                       // 4-byte Reload
	mov	x2, [rsp+1]                     // 4-byte Reload
	mov	x1, [rsp+2]                     // 4-byte Reload
	mov	x0, [rsp+3]                     // 4-byte Reload
add	rsp, 4
	ret
// -- End function
// -- Begin function cabs
cabs:                                   // @cabs
// %bb.0:
sub	rsp, 4
	mov	[rsp+3], x0                     // 4-byte Spill
	mov	[rsp+2], x1                     // 4-byte Spill
	mov	[rsp+1], x2                     // 4-byte Spill
	mov	[rsp], x3                       // 4-byte Spill
	mov	r1, r0
	div	r1, 4
	mov	x0, [r1]
	mov	r3, r0
add	r3, 4
	div	r3, 4
	mov	r1, r0
add	r1, 8
	div	r1, 4
	mov	r2, [r1]
add	r0, 12
	div	r0, 4
	mov	r1, [r0]
	mov	x1, [r3]
	mov	r0, r2
	mov	r3, r1
	call	__muldf3
	mov	x2, rax
	mov	x3, t0
	mov	r0, x0
	mov	r1, x1
	mov	r2, x0
	mov	r3, x1
	call	__muldf3
	mov	r1, t0
	mov	r0, rax
	mov	r2, x2
	mov	r3, x3
	call	__adddf3
	mov	r1, t0
	mov	r0, rax
	mov	x3, [rsp]                       // 4-byte Reload
	mov	x2, [rsp+1]                     // 4-byte Reload
	mov	x1, [rsp+2]                     // 4-byte Reload
	mov	x0, [rsp+3]                     // 4-byte Reload
add	rsp, 4
	jmp	sqrt
// -- End function
// -- Begin function creal
creal:                                  // @creal
// %bb.0:
	mov	r1, r0
	div	r1, 4
	mov	rax, [r1]
add	r0, 4
	div	r0, 4
	mov	t0, [r0]
	ret
// -- End function
// -- Begin function cimag
cimag:                                  // @cimag
// %bb.0:
	mov	r1, r0
add	r1, 8
	div	r1, 4
	mov	rax, [r1]
add	r0, 12
	div	r0, 4
	mov	t0, [r0]
	ret
// -- End function
#ifndef __CLANG_MC_MC263
// -- Begin function sqrtf
sqrtf:                                  // @sqrtf
// %bb.0:
	mov	rax, r0
	mov	r1, r0
	div	r1, 1073741824
	div	r1, 2
	mul	r1, -2147483648
	sub	r0, r1
	jl	r0, 2139095041, .LBB4_2
// %bb.1:
	mov	r0, rax
	div	r0, 4194304
	rem	r0, 2
	mul	r0, 4194304
	sub	rax, r0
add	rax, 4194304
	ret
.LBB4_2:
	je	rax, 2139095040, .LBB4_16
// %bb.3:
	jz	r0, .LBB4_16
// %bb.4:
	jle	rax, -1, .LBB4_5
// %bb.6:
	mov	r0, rax
	div	r0, 8388608
	rem	r0, 512
	rem	rax, 8388608
	jz	r0, .LBB4_7
// %bb.9:
add	rax, 8388608
	jmp	.LBB4_10
.LBB4_5:
	mov	r0, mcasm_static_65f94e8333e398b8ab4c2eb8b4427db0
	mov	[r0], 33
	mov	rax, 2143289344
	ret
.LBB4_7:                                // %.preheader.preheader
	mov	r0, 1
.LBB4_8:                                // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r1, rax
	mul	rax, 2
add	r0, -1
	jl	r1, 4194304, .LBB4_8
.LBB4_10:                               // %.loopexit
	mov	r2, r0
add	r2, -1
	rem	r2, 2
add	r2, 1
	mul	r2, rax
	mul	r2, 2
add	r2, -16777216
	mov	r3, 12582912
	inline execute unless score r2 vm_regs matches 20971520.. run scoreboard players set r3 vm_regs 8388608
	mov	r1, -20971520
	inline execute unless score r2 vm_regs matches 20971520.. run scoreboard players set r1 vm_regs 0
	add	r1, r2
	mul	r1, 2
	mov	r2, r3
	mul	r2, 2
add	r2, 2097152
	mov	r4, 2097152
	inline execute if score r1 vm_regs < r2 vm_regs run scoreboard players set r4 vm_regs 0
	add	r4, r3
	inline execute if score r1 vm_regs < r2 vm_regs run scoreboard players set r2 vm_regs 0
	sub	r1, r2
	mul	r1, 2
	mov	r2, r4
	mul	r2, 2
add	r2, 1048576
	mov	r3, 1048576
	inline execute if score r1 vm_regs < r2 vm_regs run scoreboard players set r3 vm_regs 0
	add	r3, r4
	inline execute if score r1 vm_regs < r2 vm_regs run scoreboard players set r2 vm_regs 0
	sub	r1, r2
	mul	r1, 2
	mov	r2, r3
	mul	r2, 2
add	r2, 524288
	mov	r4, 524288
	inline execute if score r1 vm_regs < r2 vm_regs run scoreboard players set r4 vm_regs 0
	add	r4, r3
	inline execute if score r1 vm_regs < r2 vm_regs run scoreboard players set r2 vm_regs 0
	sub	r1, r2
	mul	r1, 2
	mov	r2, r4
	mul	r2, 2
add	r2, 262144
	mov	r3, 262144
	inline execute if score r1 vm_regs < r2 vm_regs run scoreboard players set r3 vm_regs 0
	add	r3, r4
	inline execute if score r1 vm_regs < r2 vm_regs run scoreboard players set r2 vm_regs 0
	sub	r1, r2
	mul	r1, 2
	mov	r2, r3
	mul	r2, 2
add	r2, 131072
	mov	r4, 131072
	inline execute if score r1 vm_regs < r2 vm_regs run scoreboard players set r4 vm_regs 0
	add	r4, r3
	inline execute if score r1 vm_regs < r2 vm_regs run scoreboard players set r2 vm_regs 0
	sub	r1, r2
	mul	r1, 2
	mov	r2, r4
	mul	r2, 2
add	r2, 65536
	mov	r3, 65536
	inline execute if score r1 vm_regs < r2 vm_regs run scoreboard players set r3 vm_regs 0
	add	r3, r4
	inline execute if score r1 vm_regs < r2 vm_regs run scoreboard players set r2 vm_regs 0
	sub	r1, r2
	mul	r1, 2
	mov	r2, r3
	mul	r2, 2
add	r2, 32768
	mov	r4, 32768
	inline execute if score r1 vm_regs < r2 vm_regs run scoreboard players set r4 vm_regs 0
	add	r4, r3
	inline execute if score r1 vm_regs < r2 vm_regs run scoreboard players set r2 vm_regs 0
	sub	r1, r2
	mul	r1, 2
	mov	r2, r4
	mul	r2, 2
add	r2, 16384
	mov	r3, 16384
	inline execute if score r1 vm_regs < r2 vm_regs run scoreboard players set r3 vm_regs 0
	add	r3, r4
	inline execute if score r1 vm_regs < r2 vm_regs run scoreboard players set r2 vm_regs 0
	sub	r1, r2
	mul	r1, 2
	mov	r2, r3
	mul	r2, 2
add	r2, 8192
	mov	r4, 8192
	inline execute if score r1 vm_regs < r2 vm_regs run scoreboard players set r4 vm_regs 0
	add	r4, r3
	inline execute if score r1 vm_regs < r2 vm_regs run scoreboard players set r2 vm_regs 0
	sub	r1, r2
	mul	r1, 2
	mov	r2, r4
	mul	r2, 2
add	r2, 4096
	mov	r3, 4096
	inline execute if score r1 vm_regs < r2 vm_regs run scoreboard players set r3 vm_regs 0
	add	r3, r4
	inline execute if score r1 vm_regs < r2 vm_regs run scoreboard players set r2 vm_regs 0
	sub	r1, r2
	mul	r1, 2
	mov	r2, r3
	mul	r2, 2
add	r2, 2048
	mov	r4, 2048
	inline execute if score r1 vm_regs < r2 vm_regs run scoreboard players set r4 vm_regs 0
	add	r4, r3
	inline execute if score r1 vm_regs < r2 vm_regs run scoreboard players set r2 vm_regs 0
	sub	r1, r2
	mul	r1, 2
	mov	r2, r4
	mul	r2, 2
add	r2, 1024
	mov	r3, 1024
	inline execute if score r1 vm_regs < r2 vm_regs run scoreboard players set r3 vm_regs 0
	add	r3, r4
	inline execute if score r1 vm_regs < r2 vm_regs run scoreboard players set r2 vm_regs 0
	sub	r1, r2
	mul	r1, 2
	mov	r2, r3
	mul	r2, 2
add	r2, 512
	mov	r4, 512
	inline execute if score r1 vm_regs < r2 vm_regs run scoreboard players set r4 vm_regs 0
	add	r4, r3
	inline execute if score r1 vm_regs < r2 vm_regs run scoreboard players set r2 vm_regs 0
	sub	r1, r2
	mul	r1, 2
	mov	r2, r4
	mul	r2, 2
add	r2, 256
	mov	r3, 256
	inline execute if score r1 vm_regs < r2 vm_regs run scoreboard players set r3 vm_regs 0
	add	r3, r4
	inline execute if score r1 vm_regs < r2 vm_regs run scoreboard players set r2 vm_regs 0
	sub	r1, r2
	mul	r1, 2
	mov	r2, r3
	mul	r2, 2
add	r2, 128
	mov	r4, 128
	inline execute if score r1 vm_regs < r2 vm_regs run scoreboard players set r4 vm_regs 0
	add	r4, r3
	inline execute if score r1 vm_regs < r2 vm_regs run scoreboard players set r2 vm_regs 0
	sub	r1, r2
	mul	r1, 2
	mov	r2, r4
	mul	r2, 2
add	r2, 64
	mov	r3, 64
	inline execute if score r1 vm_regs < r2 vm_regs run scoreboard players set r3 vm_regs 0
	add	r3, r4
	inline execute if score r1 vm_regs < r2 vm_regs run scoreboard players set r2 vm_regs 0
	sub	r1, r2
	mul	r1, 2
	mov	r2, r3
	mul	r2, 2
add	r2, 32
	mov	r4, 32
	inline execute if score r1 vm_regs < r2 vm_regs run scoreboard players set r4 vm_regs 0
	add	r4, r3
	inline execute if score r1 vm_regs < r2 vm_regs run scoreboard players set r2 vm_regs 0
	sub	r1, r2
	mul	r1, 2
	mov	r2, r4
	mul	r2, 2
add	r2, 16
	mov	r3, 16
	inline execute if score r1 vm_regs < r2 vm_regs run scoreboard players set r3 vm_regs 0
	add	r3, r4
	inline execute if score r1 vm_regs < r2 vm_regs run scoreboard players set r2 vm_regs 0
	sub	r1, r2
	mul	r1, 2
	mov	r2, r3
	mul	r2, 2
add	r2, 8
	mov	r4, 8
	inline execute if score r1 vm_regs < r2 vm_regs run scoreboard players set r4 vm_regs 0
	add	r4, r3
	inline execute if score r1 vm_regs < r2 vm_regs run scoreboard players set r2 vm_regs 0
	sub	r1, r2
	mul	r1, 2
	mov	r2, r4
	mul	r2, 2
add	r2, 4
	mov	r5, 4
	inline execute if score r1 vm_regs < r2 vm_regs run scoreboard players set r5 vm_regs 0
	add	r5, r4
	inline execute if score r1 vm_regs < r2 vm_regs run scoreboard players set r2 vm_regs 0
	sub	r1, r2
	mul	r1, 2
	mov	r4, r5
	mul	r4, 2
	mov	r2, 0
	mov	r3, 0
	inline execute if score r1 vm_regs > r4 vm_regs run scoreboard players set r3 vm_regs 2
	add	r3, r5
	jle	r1, r4, .LBB4_12
// %bb.11:
add	r4, 2
	mov	r2, r4
.LBB4_12:
	sub	r1, r2
	mul	r1, 2
	mov	r4, r3
	mul	r4, 2
	inline execute store success score r2 vm_regs if score r1 vm_regs > r4 vm_regs
	add	r2, r3
	jle	r1, r4, .LBB4_14
// %bb.13:
	mov	r3, -1
	sub	r3, r4
	jmp	.LBB4_15
.LBB4_14:
	mov	r3, 0
.LBB4_15:
	add	r3, r1
add	r0, 127
	inline execute store success score r1 vm_regs if score r3 vm_regs > r2 vm_regs
	mov	r3, r0
	div	r3, 1073741824
	div	r3, 2
	sub	r0, r3
	div	r0, 2
	mul	r0, 8388608
	add	r0, r2
	add	r0, r1
add	r0, -8388608
	mov	rax, r0
.LBB4_16:
	ret
// -- End function
#endif
// -- Begin function cabsf
cabsf:                                  // @cabsf
// %bb.0:
sub	rsp, 2
	mov	[rsp+1], x0                     // 4-byte Spill
	mov	[rsp], x1                       // 4-byte Spill
	mov	r1, r0
	div	r1, 4
add	r0, 4
	div	r0, 4
	mov	r0, [r0]
	mov	x0, [r1]
	mov	r1, r0
	call	__mulsf3
	mov	x1, rax
	mov	r0, x0
	mov	r1, x0
	call	__mulsf3
	mov	r0, rax
	mov	r1, x1
	call	__addsf3
	mov	r0, rax
	mov	x1, [rsp]                       // 4-byte Reload
	mov	x0, [rsp+1]                     // 4-byte Reload
add	rsp, 2
	jmp	sqrtf
// -- End function
// -- Begin function crealf
crealf:                                 // @crealf
// %bb.0:
	div	r0, 4
	mov	rax, [r0]
	ret
// -- End function
// -- Begin function cimagf
cimagf:                                 // @cimagf
// %bb.0:
add	r0, 4
	div	r0, 4
	mov	rax, [r0]
	ret
// -- End function
// -- Begin function cabsl
cabsl:                                  // @cabsl
// %bb.0:
sub	rsp, 4
	mov	[rsp+3], x0                     // 4-byte Spill
	mov	[rsp+2], x1                     // 4-byte Spill
	mov	[rsp+1], x2                     // 4-byte Spill
	mov	[rsp], x3                       // 4-byte Spill
	mov	r1, r0
	div	r1, 4
	mov	x0, [r1]
	mov	r3, r0
add	r3, 4
	div	r3, 4
	mov	r1, r0
add	r1, 8
	div	r1, 4
	mov	r2, [r1]
add	r0, 12
	div	r0, 4
	mov	r1, [r0]
	mov	x1, [r3]
	mov	r0, r2
	mov	r3, r1
	call	__muldf3
	mov	x2, rax
	mov	x3, t0
	mov	r0, x0
	mov	r1, x1
	mov	r2, x0
	mov	r3, x1
	call	__muldf3
	mov	r1, t0
	mov	r0, rax
	mov	r2, x2
	mov	r3, x3
	call	__adddf3
	mov	r1, t0
	mov	r0, rax
	mov	x3, [rsp]                       // 4-byte Reload
	mov	x2, [rsp+1]                     // 4-byte Reload
	mov	x1, [rsp+2]                     // 4-byte Reload
	mov	x0, [rsp+3]                     // 4-byte Reload
add	rsp, 4
	jmp	sqrt
// -- End function
// -- Begin function creall
creall:                                 // @creall
// %bb.0:
	mov	r1, r0
	div	r1, 4
	mov	rax, [r1]
add	r0, 4
	div	r0, 4
	mov	t0, [r0]
	ret
// -- End function
// -- Begin function cimagl
cimagl:                                 // @cimagl
// %bb.0:
	mov	r1, r0
add	r1, 8
	div	r1, 4
	mov	rax, [r1]
add	r0, 12
	div	r0, 4
	mov	t0, [r0]
	ret
// -- End function
// -- Begin function conj
conj:                                   // @conj
// %bb.0:
sub	rsp, 5
	mov	[rsp+4], x0                     // 4-byte Spill
	mov	[rsp+3], x1                     // 4-byte Spill
	mov	[rsp+2], x2                     // 4-byte Spill
	mov	[rsp+1], x3                     // 4-byte Spill
	mov	[rsp], x4                       // 4-byte Spill
	mov	r2, r1
	div	r2, 4
	mov	x0, [r2]
	mov	r2, r1
add	r2, 4
	div	r2, 4
	mov	r3, r1
add	r3, 8
	div	r3, 4
	mov	x1, [r3]
add	r1, 12
	div	r1, 4
	mov	x2, [r1]
	mov	x3, [r2]
	mov	r2, 0
	mov	r3, -2147483648
	mov	x4, r0
	mov	r0, x1
	mov	r1, x2
	call	__muldf3
	mov	r3, t0
	mov	r0, x0
	mov	r1, x3
	mov	r2, rax
	call	__adddf3
add	x2, -2147483648
	mov	r0, x4
add	r0, 8
	mov	r1, x4
	div	r1, 4
	mov	[r1], rax
	mov	r1, x4
add	r1, 4
	div	r1, 4
	mov	[r1], t0
	div	r0, 4
	mov	[r0], x1
add	x4, 12
	div	x4, 4
	mov	[x4], x2
	mov	x4, [rsp]                       // 4-byte Reload
	mov	x3, [rsp+1]                     // 4-byte Reload
	mov	x2, [rsp+2]                     // 4-byte Reload
	mov	x1, [rsp+3]                     // 4-byte Reload
	mov	x0, [rsp+4]                     // 4-byte Reload
add	rsp, 5
	ret
// -- End function
// -- Begin function conjf
conjf:                                  // @conjf
// %bb.0:
sub	rsp, 3
	mov	[rsp+2], x0                     // 4-byte Spill
	mov	[rsp+1], x1                     // 4-byte Spill
	mov	[rsp], x2                       // 4-byte Spill
	mov	r2, r1
	div	r2, 4
add	r1, 4
	div	r1, 4
	mov	x0, [r1]
	mov	x1, [r2]
	mov	r1, -2147483648
	mov	x2, r0
	mov	r0, x0
	call	__mulsf3
	mov	r0, x1
	mov	r1, rax
	call	__addsf3
add	x0, -2147483648
	mov	r0, x2
add	r0, 4
	div	x2, 4
	mov	[x2], rax
	div	r0, 4
	mov	[r0], x0
	mov	x2, [rsp]                       // 4-byte Reload
	mov	x1, [rsp+1]                     // 4-byte Reload
	mov	x0, [rsp+2]                     // 4-byte Reload
add	rsp, 3
	ret
// -- End function
// -- Begin function conjl
conjl:                                  // @conjl
// %bb.0:
sub	rsp, 5
	mov	[rsp+4], x0                     // 4-byte Spill
	mov	[rsp+3], x1                     // 4-byte Spill
	mov	[rsp+2], x2                     // 4-byte Spill
	mov	[rsp+1], x3                     // 4-byte Spill
	mov	[rsp], x4                       // 4-byte Spill
	mov	r2, r1
	div	r2, 4
	mov	x0, [r2]
	mov	r2, r1
add	r2, 4
	div	r2, 4
	mov	r3, r1
add	r3, 8
	div	r3, 4
	mov	x1, [r3]
add	r1, 12
	div	r1, 4
	mov	x2, [r1]
	mov	x3, [r2]
	mov	r2, 0
	mov	r3, -2147483648
	mov	x4, r0
	mov	r0, x1
	mov	r1, x2
	call	__muldf3
	mov	r3, t0
	mov	r0, x0
	mov	r1, x3
	mov	r2, rax
	call	__adddf3
add	x2, -2147483648
	mov	r0, x4
add	r0, 8
	mov	r1, x4
	div	r1, 4
	mov	[r1], rax
	mov	r1, x4
add	r1, 4
	div	r1, 4
	mov	[r1], t0
	div	r0, 4
	mov	[r0], x1
add	x4, 12
	div	x4, 4
	mov	[x4], x2
	mov	x4, [rsp]                       // 4-byte Reload
	mov	x3, [rsp+1]                     // 4-byte Reload
	mov	x2, [rsp+2]                     // 4-byte Reload
	mov	x1, [rsp+3]                     // 4-byte Reload
	mov	x0, [rsp+4]                     // 4-byte Reload
add	rsp, 5
	ret
// -- End function
// -- Begin function isupper
isupper:                                // @isupper
// %bb.0:
add	r0, 2147483583
	inline execute store success score rax vm_regs unless score r0 vm_regs matches -2147483622..
	ret
// -- End function
// -- Begin function islower
islower:                                // @islower
// %bb.0:
add	r0, 2147483551
	inline execute store success score rax vm_regs unless score r0 vm_regs matches -2147483622..
	ret
// -- End function
// -- Begin function isalpha
isalpha:                                // @isalpha
// %bb.0:
	mov	r1, r0
	rem	r1, 32
	div	r0, 64
	mul	r0, 64
	add	r0, r1
add	r0, 2147483583
	inline execute store success score rax vm_regs unless score r0 vm_regs matches -2147483622..
	ret
// -- End function
// -- Begin function isdigit
isdigit:                                // @isdigit
// %bb.0:
add	r0, 2147483600
	inline execute store success score rax vm_regs unless score r0 vm_regs matches -2147483638..
	ret
// -- End function
// -- Begin function isxdigit
isxdigit:                               // @isxdigit
// %bb.0:
	mov	r1, r0
add	r1, 2147483600
	mov	r2, r0
	rem	r2, 32
	div	r0, 64
	mul	r0, 64
	add	r0, r2
add	r0, 2147483583
	mov	rax, 1
	inline execute if score r1 vm_regs matches -2147483638.. if score r0 vm_regs matches -2147483642.. run scoreboard players set rax vm_regs 0
	ret
// -- End function
// -- Begin function isalnum
isalnum:                                // @isalnum
// %bb.0:
	mov	r1, r0
	rem	r1, 32
	mov	r2, r0
	div	r2, 64
	mul	r2, 64
	add	r2, r1
add	r2, 2147483583
add	r0, 2147483600
	mov	rax, 1
	inline execute if score r0 vm_regs matches -2147483638.. if score r2 vm_regs matches -2147483622.. run scoreboard players set rax vm_regs 0
	ret
// -- End function
// -- Begin function isspace
isspace:                                // @isspace
// %bb.0:
	mov	r1, r0
add	r1, 2147483639
	mov	rax, 1
	jl	r1, -2147483646, .LBB20_4
// %bb.1:
	mov	r1, r0
add	r1, 2147483636
	jl	r1, -2147483646, .LBB20_4
// %bb.2:
	je	r0, 32, .LBB20_4
// %bb.3:
	inline execute store success score rax vm_regs if score r0 vm_regs matches 11
.LBB20_4:
	ret
// -- End function
// -- Begin function isblank
isblank:                                // @isblank
// %bb.0:
	mov	rax, 1
	inline execute unless score r0 vm_regs matches 32 unless score r0 vm_regs matches 9 run scoreboard players set rax vm_regs 0
	ret
// -- End function
// -- Begin function iscntrl
iscntrl:                                // @iscntrl
// %bb.0:
	mov	r1, 1
	inline execute if score r0 vm_regs matches 32.. unless score r0 vm_regs matches 127 run scoreboard players set r1 vm_regs 0
add	r0, -2147483648
	inline execute store success score r0 vm_regs unless score r0 vm_regs matches -2147483520..
	rem	r1, 16
	rem	r0, 16
	mul	r0, 16
	add	r0, r1
	inline execute store result storage std:vm bitand.idx int 1 run scoreboard players get r0 vm_regs
	inline function std:_internal/bit_and_nibble with storage std:vm bitand
	mov	r0, rax
	mov	rax, r0
	ret
// -- End function
// -- Begin function isprint
isprint:                                // @isprint
// %bb.0:
add	r0, 2147483616
	inline execute store success score rax vm_regs unless score r0 vm_regs matches -2147483553..
	ret
// -- End function
// -- Begin function isgraph
isgraph:                                // @isgraph
// %bb.0:
add	r0, 2147483615
	inline execute store success score rax vm_regs unless score r0 vm_regs matches -2147483554..
	ret
// -- End function
// -- Begin function ispunct
ispunct:                                // @ispunct
// %bb.0:
	mov	r1, r0
add	r1, 2147483521
	jg	r1, 2147483553, .LBB25_1
// %bb.2:                               // %._crit_edge
	mov	rax, 0
	ret
.LBB25_1:
	mov	r1, r0
	rem	r1, 32
	mov	r2, r0
	div	r2, 64
	rem	r2, 2
	mul	r2, 64
	add	r2, r1
add	r2, 2147483557
add	r0, 2147483590
	mov	rax, 0
	inline execute unless score r0 vm_regs matches 2147483638.. unless score r2 vm_regs matches 2147483622.. run scoreboard players set rax vm_regs 1
	ret
// -- End function
// -- Begin function tolower
tolower:                                // @tolower
// %bb.0:
	mov	rax, r0
add	r0, 2147483557
	jle	r0, 2147483621, .LBB26_2
// %bb.1:
add	rax, 32
.LBB26_2:                               // %._crit_edge
	ret
// -- End function
// -- Begin function toupper
toupper:                                // @toupper
// %bb.0:
	mov	rax, r0
add	r0, 2147483525
	jle	r0, 2147483621, .LBB27_2
// %bb.1:
add	rax, -32
.LBB27_2:                               // %._crit_edge
	ret
// -- End function
// -- Begin function imaxabs
imaxabs:                                // @imaxabs
// %bb.0:
	mov	t0, 0
	mov	rax, 0
	sub	rax, r0
	inline execute if score r1 vm_regs matches 0.. run scoreboard players operation rax vm_regs = r0 vm_regs
	inline execute store success score r0 vm_regs unless score r0 vm_regs matches 0
	add	r0, r1
	sub	t0, r0
	inline execute if score r1 vm_regs matches 0.. run scoreboard players operation t0 vm_regs = r1 vm_regs
	ret
// -- End function
// -- Begin function imaxdiv
imaxdiv:                                // @imaxdiv
// %bb.0:
sub	rsp, 5
	mov	[rsp+4], x0                     // 4-byte Spill
	mov	[rsp+3], x1                     // 4-byte Spill
	mov	[rsp+2], x2                     // 4-byte Spill
	mov	[rsp+1], x3                     // 4-byte Spill
	mov	[rsp], x4                       // 4-byte Spill
	mov	x4, r4
	mov	x3, r3
	mov	x0, r2
	mov	x2, r1
	mov	x1, r0
	mov	r0, r1
	mov	r1, r2
	mov	r2, r3
	mov	r3, r4
	call	__divdi3
	mov	r0, x1
	div	r0, 4
	mov	[r0], rax
	mov	r0, x1
add	r0, 4
	div	r0, 4
	mov	r1, rax
	div	r1, 65536
	rem	r1, 65536
	mov	r2, x3
	rem	r2, 65536
	mov	r3, r1
	mul	r3, r2
	mov	r4, rax
	rem	r4, 65536
	mul	r2, r4
	div	r2, 65536
	rem	r2, 65536
	add	r2, r3
	mov	[r0], t0
	mov	r0, r2
	div	r0, 65536
	rem	r0, 65536
	rem	r2, 65536
	mov	r3, x3
	div	r3, 65536
	rem	r3, 65536
	mul	r4, r3
	add	r4, r2
	div	r4, 65536
	rem	r4, 65536
	add	r4, r0
	mul	r3, r1
	add	r3, r4
	mul	x4, rax
	add	x4, r3
	mul	t0, x3
	add	t0, x4
	mul	rax, x3
	sub	x0, t0
	mov	r0, x2
	sub	x2, rax
add	rax, -2147483648
add	r0, -2147483648
	inline execute store success score r0 vm_regs if score r0 vm_regs < rax vm_regs
	sub	x0, r0
	mov	r0, x1
add	r0, 8
	div	r0, 4
	mov	[r0], x2
add	x1, 12
	div	x1, 4
	mov	[x1], x0
	mov	x4, [rsp]                       // 4-byte Reload
	mov	x3, [rsp+1]                     // 4-byte Reload
	mov	x2, [rsp+2]                     // 4-byte Reload
	mov	x1, [rsp+3]                     // 4-byte Reload
	mov	x0, [rsp+4]                     // 4-byte Reload
add	rsp, 5
	ret
// -- End function
// -- Begin function strtoll
strtoll:                                // @strtoll
// %bb.0:
sub	rsp, 12
	mov	[rsp+11], x0                    // 4-byte Spill
	mov	[rsp+10], x1                    // 4-byte Spill
	mov	[rsp+9], x2                     // 4-byte Spill
	mov	[rsp+8], x3                     // 4-byte Spill
	mov	[rsp+7], x4                     // 4-byte Spill
	mov	[rsp+6], x5                     // 4-byte Spill
	mov	[rsp+5], x6                     // 4-byte Spill
	mov	[rsp+4], x7                     // 4-byte Spill
	mov	[rsp+3], x8                     // 4-byte Spill
	mov	[rsp+2], x9                     // 4-byte Spill
	mov	[rsp+1], x10                    // 4-byte Spill
	mov	x2, r2
add	r2, -2147483648
	mov	x0, r1
	mov	x1, r0
	jg	r2, -2147483612, .LBB30_8
// %bb.1:
	je	x2, 1, .LBB30_8
// %bb.2:
	mov	r0, x1
	jmp	.LBB30_3
.LBB30_11:                              // %isspace.exit
                                        //   in Loop: Header=BB30_3 Depth=1
add	r0, 1
.LBB30_3:                               // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r2, r0
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r0
	rem	r3, 4
	div	r3, 2
	mov	r1, r0
	div	r1, 4
	mov	r1, [r1]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	div	r1, r3
	rem	r1, 256
	mov	r2, r1
add	r2, 2147483639
	jl	r2, -2147483643, .LBB30_11
// %bb.4:                               // %.preheader
                                        //   in Loop: Header=BB30_3 Depth=1
	je	r1, 32, .LBB30_11
// %bb.5:                               // %.preheader
	je	r1, 43, .LBB30_7
// %bb.6:                               // %.preheader
	jne	r1, 45, .LBB30_12
.LBB30_7:
add	r0, 1
	rem	r1, 256
	inline execute store success score r1 vm_regs unless score r1 vm_regs matches 45
	jmp	.LBB30_13
.LBB30_8:
	mov	r0, mcasm_static_65f94e8333e398b8ab4c2eb8b4427db0
	mov	[r0], 22
	jz	x0, .LBB30_9
// %bb.10:
	div	x0, 4
	mov	[x0], x1
.LBB30_9:
	mov	x4, 0
	mov	x3, 0
	jmp	.LBB30_53
.LBB30_12:                              // %.loopexit51.loopexit
	mov	r1, 1
.LBB30_13:                              // %.loopexit51
	mov	r2, x2
	div	r2, 16
	rem	r2, 2
	mul	r2, 16
	mov	r3, x2
	sub	r3, r2
add	r3, 16
	jne	r3, 16, .LBB30_18
// %bb.14:
	mov	r2, r0
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r0
	rem	r3, 4
	div	r3, 2
	mov	r4, r0
	div	r4, 4
	mov	r4, [r4]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	div	r4, r3
	rem	r4, 256
	mov	r2, 10
	jne	r4, 48, .LBB30_17
// %bb.15:
	mov	r2, r0
add	r2, 1
	mov	r3, r2
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r2
	rem	r4, 4
	div	r4, 2
	div	r2, 4
	mov	r2, [r2]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	div	r2, r4
	rem	r2, 256
	mov	r3, r2
	div	r3, 32
	rem	r3, 2
	mul	r3, 32
	sub	r2, r3
add	r2, 32
	jne	r2, 120, .LBB30_16
// %bb.54:
add	r0, 2
	mov	x2, 16
.LBB30_18:
	jz	r1, .LBB30_20
.LBB30_19:
	mov	x5, 2147483647
	mov	x6, -1
	jmp	.LBB30_21
.LBB30_16:
	mov	r2, 8
.LBB30_17:
	inline execute unless score x2 vm_regs matches 0 run scoreboard players operation r2 vm_regs = x2 vm_regs
	mov	x2, r2
	jnz	r1, .LBB30_19
.LBB30_20:
	mov	x5, -2147483648
	mov	x6, 0
.LBB30_21:
	mov	r3, r0
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r0
	rem	r4, 4
	div	r4, 2
	mov	r2, r0
	div	r2, 4
	mov	r2, [r2]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	div	r2, r4
	rem	r2, 256
	mov	r3, r2
add	r3, 2147483600
	mov	[rsp], r1                       // 4-byte Spill
	jge	r3, -2147483638, .LBB30_23
// %bb.22:
add	r2, -48
	mov	x4, 0
	mov	x3, 0
	jl	r2, x2, .LBB30_29
	jmp	.LBB30_49
.LBB30_23:
	mov	r3, r2
add	r3, -65
	rem	r3, 256
add	r3, -2147483648
	jge	r3, -2147483622, .LBB30_24
// %bb.27:
add	r2, -55
	mov	x4, 0
	mov	x3, 0
	jl	r2, x2, .LBB30_29
	jmp	.LBB30_49
.LBB30_24:
	mov	r3, r2
add	r3, -97
	rem	r3, 256
add	r3, -2147483648
	jge	r3, -2147483622, .LBB30_26
// %bb.25:
add	r2, -87
	mov	x4, 0
	mov	x3, 0
	jl	r2, x2, .LBB30_29
	jmp	.LBB30_49
.LBB30_26:
	mov	r2, 36
	mov	x4, 0
	mov	x3, 0
	jge	r2, x2, .LBB30_49
.LBB30_29:
add	r0, 1
	mov	x7, x6
add	x7, -2147483648
	mov	x8, x2
	rem	x8, 65536
	mov	x9, x2
	div	x9, 65536
	rem	x9, 65536
	mov	x1, r0
	mov	x4, r2
.LBB30_30:                              // =>This Inner Loop Header: Depth=1
	mov	r0, x1
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r1, x1
	rem	r1, 4
	div	r1, 2
	mov	r2, x1
	div	r2, 4
	mov	x10, [r2]
	mul	r1, 65535
add	r1, 1
	mul	r1, r0
	div	x10, r1
	rem	x10, 256
	mov	r0, x10
add	r0, 2147483600
	jge	r0, -2147483638, .LBB30_32
// %bb.31:                              //   in Loop: Header=BB30_30 Depth=1
add	x10, -48
	jmp	.LBB30_37
.LBB30_32:                              //   in Loop: Header=BB30_30 Depth=1
	mov	r0, x10
add	r0, -65
	rem	r0, 256
add	r0, -2147483648
	jg	r0, -2147483623, .LBB30_34
// %bb.33:                              //   in Loop: Header=BB30_30 Depth=1
add	x10, -55
	jmp	.LBB30_37
.LBB30_34:                              //   in Loop: Header=BB30_30 Depth=1
	mov	r0, x10
add	r0, -97
	rem	r0, 256
add	r0, -2147483648
	jge	r0, -2147483622, .LBB30_36
// %bb.35:                              //   in Loop: Header=BB30_30 Depth=1
add	x10, -87
	jmp	.LBB30_37
.LBB30_36:                              //   in Loop: Header=BB30_30 Depth=1
	mov	x10, 36
.LBB30_37:                              //   in Loop: Header=BB30_30 Depth=1
	jge	x10, x2, .LBB30_49
// %bb.38:                              //   in Loop: Header=BB30_30 Depth=1
	mov	r0, x6
	sub	r0, x10
	mov	r1, x10
add	r1, -2147483648
	inline execute store success score r2 vm_regs if score x7 vm_regs < r1 vm_regs
	mov	r1, x5
	sub	r1, r2
	mov	r3, 0
	mov	r2, x2
	call	__udivdi3
add	rax, -2147483648
	mov	r0, x4
add	r0, -2147483648
	inline execute store success score r0 vm_regs if score r0 vm_regs <= rax vm_regs
	mov	r1, t0
add	r1, -2147483648
	mov	r2, x3
add	r2, -2147483648
	inline execute store success score r1 vm_regs if score r2 vm_regs <= r1 vm_regs
	inline execute if score x3 vm_regs = t0 vm_regs run scoreboard players operation r1 vm_regs = r0 vm_regs
	jz	r1, .LBB30_39
// %bb.55:                              //   in Loop: Header=BB30_30 Depth=1
	mov	r0, x4
	div	r0, 65536
	rem	r0, 65536
	mov	r1, r0
	mov	r2, x4
	rem	r2, 65536
	mul	r1, x8
	mov	r3, r2
	mul	r3, x8
	div	r3, 65536
	rem	r3, 65536
	add	r3, r1
	mov	r1, r3
	div	r1, 65536
	rem	r1, 65536
	rem	r3, 65536
	mul	r2, x9
	add	r2, r3
	div	r2, 65536
	rem	r2, 65536
	add	r2, r1
	mul	r0, x9
	add	r0, r2
	mul	x3, x2
	mul	x4, x2
	add	x3, r0
	mov	r0, x4
	add	x4, x10
add	r0, -2147483648
	mov	r1, x4
add	r1, -2147483648
	inline execute store success score r0 vm_regs if score r1 vm_regs < r0 vm_regs
	add	x3, r0
add	x1, 1
	jmp	.LBB30_30
.LBB30_39:
	mov	r0, mcasm_static_65f94e8333e398b8ab4c2eb8b4427db0
	mov	[r0], 34
	jmp	.LBB30_40
.LBB30_41:                              //   in Loop: Header=BB30_40 Depth=1
add	r0, -48
.LBB30_47:                              //   in Loop: Header=BB30_40 Depth=1
	jge	r0, x2, .LBB30_48
.LBB30_40:                              // =>This Inner Loop Header: Depth=1
add	x1, 1
	mov	r1, x1
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, x1
	rem	r2, 4
	div	r2, 2
	mov	r0, x1
	div	r0, 4
	mov	r0, [r0]
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	div	r0, r2
	rem	r0, 256
	mov	r1, r0
add	r1, 2147483600
	jl	r1, -2147483638, .LBB30_41
// %bb.42:                              //   in Loop: Header=BB30_40 Depth=1
	mov	r1, r0
add	r1, -65
	rem	r1, 256
add	r1, -2147483648
	jg	r1, -2147483623, .LBB30_44
// %bb.43:                              //   in Loop: Header=BB30_40 Depth=1
add	r0, -55
	jmp	.LBB30_47
.LBB30_44:                              //   in Loop: Header=BB30_40 Depth=1
	mov	r1, r0
add	r1, -97
	rem	r1, 256
add	r1, -2147483648
	jge	r1, -2147483622, .LBB30_46
// %bb.45:                              //   in Loop: Header=BB30_40 Depth=1
add	r0, -87
	jmp	.LBB30_47
.LBB30_46:                              //   in Loop: Header=BB30_40 Depth=1
	mov	r0, 36
	jmp	.LBB30_47
.LBB30_48:
	mov	x4, x6
	mov	x3, x5
.LBB30_49:                              // %.loopexit
	jz	x0, .LBB30_51
// %bb.50:
	div	x0, 4
	mov	[x0], x1
.LBB30_51:
	mov	r0, [rsp]                       // 4-byte Reload
	jnz	r0, .LBB30_53
// %bb.52:
	mov	r0, 0
	mov	r1, 0
	sub	r1, x4
	inline execute store success score r2 vm_regs unless score x4 vm_regs matches 0
	add	x3, r2
	sub	r0, x3
	mov	x4, r1
	mov	x3, r0
.LBB30_53:
	mov	rax, x4
	mov	t0, x3
	mov	x10, [rsp+1]                    // 4-byte Reload
	mov	x9, [rsp+2]                     // 4-byte Reload
	mov	x8, [rsp+3]                     // 4-byte Reload
	mov	x7, [rsp+4]                     // 4-byte Reload
	mov	x6, [rsp+5]                     // 4-byte Reload
	mov	x5, [rsp+6]                     // 4-byte Reload
	mov	x4, [rsp+7]                     // 4-byte Reload
	mov	x3, [rsp+8]                     // 4-byte Reload
	mov	x2, [rsp+9]                     // 4-byte Reload
	mov	x1, [rsp+10]                    // 4-byte Reload
	mov	x0, [rsp+11]                    // 4-byte Reload
add	rsp, 12
	ret
// -- End function
// -- Begin function strtoimax
strtoimax:                              // @strtoimax
// %bb.0:
	jmp	strtoll
// -- End function
// -- Begin function strtoull
strtoull:                               // @strtoull
// %bb.0:
sub	rsp, 9
	mov	[rsp+8], x0                     // 4-byte Spill
	mov	[rsp+7], x1                     // 4-byte Spill
	mov	[rsp+6], x2                     // 4-byte Spill
	mov	[rsp+5], x3                     // 4-byte Spill
	mov	[rsp+4], x4                     // 4-byte Spill
	mov	[rsp+3], x5                     // 4-byte Spill
	mov	[rsp+2], x6                     // 4-byte Spill
	mov	[rsp+1], x7                     // 4-byte Spill
	mov	x2, r2
add	r2, -2147483648
	mov	x0, r1
	mov	x1, r0
	jg	r2, -2147483612, .LBB32_8
// %bb.1:
	je	x2, 1, .LBB32_8
// %bb.2:
	mov	r0, x1
	jmp	.LBB32_3
.LBB32_11:                              // %isspace.exit
                                        //   in Loop: Header=BB32_3 Depth=1
add	r0, 1
.LBB32_3:                               // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r2, r0
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r0
	rem	r3, 4
	div	r3, 2
	mov	r1, r0
	div	r1, 4
	mov	r1, [r1]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	div	r1, r3
	rem	r1, 256
	mov	r2, r1
add	r2, 2147483639
	jl	r2, -2147483643, .LBB32_11
// %bb.4:                               // %.preheader
                                        //   in Loop: Header=BB32_3 Depth=1
	je	r1, 32, .LBB32_11
// %bb.5:                               // %.preheader
	je	r1, 43, .LBB32_7
// %bb.6:                               // %.preheader
	jne	r1, 45, .LBB32_12
.LBB32_7:
add	r0, 1
	rem	r1, 256
	inline execute store success score r1 vm_regs unless score r1 vm_regs matches 45
	jmp	.LBB32_13
.LBB32_8:
	mov	r0, mcasm_static_65f94e8333e398b8ab4c2eb8b4427db0
	mov	[r0], 22
	jz	x0, .LBB32_9
// %bb.10:
	div	x0, 4
	mov	[x0], x1
.LBB32_9:
	mov	x4, 0
	mov	x3, 0
	jmp	.LBB32_50
.LBB32_12:                              // %.loopexit51.loopexit
	mov	r1, 1
.LBB32_13:                              // %.loopexit51
	mov	r2, x2
	div	r2, 16
	rem	r2, 2
	mul	r2, 16
	mov	r3, x2
	sub	r3, r2
add	r3, 16
	jne	r3, 16, .LBB32_18
// %bb.14:
	mov	r2, r0
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r0
	rem	r3, 4
	div	r3, 2
	mov	r4, r0
	div	r4, 4
	mov	r4, [r4]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	div	r4, r3
	rem	r4, 256
	mov	r2, 10
	jne	r4, 48, .LBB32_17
// %bb.15:
	mov	r2, r0
add	r2, 1
	mov	r3, r2
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r2
	rem	r4, 4
	div	r4, 2
	div	r2, 4
	mov	r2, [r2]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	div	r2, r4
	rem	r2, 256
	mov	r3, r2
	div	r3, 32
	rem	r3, 2
	mul	r3, 32
	sub	r2, r3
add	r2, 32
	jne	r2, 120, .LBB32_16
// %bb.51:
add	r0, 2
	mov	x2, 16
	jmp	.LBB32_18
.LBB32_16:
	mov	r2, 8
.LBB32_17:
	inline execute unless score x2 vm_regs matches 0 run scoreboard players operation r2 vm_regs = x2 vm_regs
	mov	x2, r2
.LBB32_18:
	mov	r3, r0
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r0
	rem	r4, 4
	div	r4, 2
	mov	r2, r0
	div	r2, 4
	mov	r2, [r2]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	div	r2, r4
	rem	r2, 256
	mov	r3, r2
add	r3, 2147483600
	mov	[rsp], r1                       // 4-byte Spill
	jge	r3, -2147483638, .LBB32_20
// %bb.19:
add	r2, -48
	mov	x4, 0
	mov	x3, 0
	jl	r2, x2, .LBB32_26
	jmp	.LBB32_46
.LBB32_20:
	mov	r3, r2
add	r3, -65
	rem	r3, 256
add	r3, -2147483648
	jge	r3, -2147483622, .LBB32_21
// %bb.24:
add	r2, -55
	mov	x4, 0
	mov	x3, 0
	jl	r2, x2, .LBB32_26
	jmp	.LBB32_46
.LBB32_21:
	mov	r3, r2
add	r3, -97
	rem	r3, 256
add	r3, -2147483648
	jge	r3, -2147483622, .LBB32_23
// %bb.22:
add	r2, -87
	mov	x4, 0
	mov	x3, 0
	jl	r2, x2, .LBB32_26
	jmp	.LBB32_46
.LBB32_23:
	mov	r2, 36
	mov	x4, 0
	mov	x3, 0
	jge	r2, x2, .LBB32_46
.LBB32_26:
add	r0, 1
	mov	x5, x2
	rem	x5, 65536
	mov	x6, x2
	div	x6, 65536
	rem	x6, 65536
	mov	x1, r0
	mov	x4, r2
.LBB32_27:                              // =>This Inner Loop Header: Depth=1
	mov	r0, x1
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r1, x1
	rem	r1, 4
	div	r1, 2
	mov	r2, x1
	div	r2, 4
	mov	x7, [r2]
	mul	r1, 65535
add	r1, 1
	mul	r1, r0
	div	x7, r1
	rem	x7, 256
	mov	r0, x7
add	r0, 2147483600
	jge	r0, -2147483638, .LBB32_29
// %bb.28:                              //   in Loop: Header=BB32_27 Depth=1
add	x7, -48
	jmp	.LBB32_34
.LBB32_29:                              //   in Loop: Header=BB32_27 Depth=1
	mov	r0, x7
add	r0, -65
	rem	r0, 256
add	r0, -2147483648
	jg	r0, -2147483623, .LBB32_31
// %bb.30:                              //   in Loop: Header=BB32_27 Depth=1
add	x7, -55
	jmp	.LBB32_34
.LBB32_31:                              //   in Loop: Header=BB32_27 Depth=1
	mov	r0, x7
add	r0, -97
	rem	r0, 256
add	r0, -2147483648
	jge	r0, -2147483622, .LBB32_33
// %bb.32:                              //   in Loop: Header=BB32_27 Depth=1
add	x7, -87
	jmp	.LBB32_34
.LBB32_33:                              //   in Loop: Header=BB32_27 Depth=1
	mov	x7, 36
.LBB32_34:                              //   in Loop: Header=BB32_27 Depth=1
	jge	x7, x2, .LBB32_46
// %bb.35:                              //   in Loop: Header=BB32_27 Depth=1
	mov	r0, -1
	sub	r0, x7
	mov	r1, -1
	mov	r3, 0
	mov	r2, x2
	call	__udivdi3
add	rax, -2147483648
	mov	r0, x4
add	r0, -2147483648
	inline execute store success score r0 vm_regs if score r0 vm_regs <= rax vm_regs
	mov	r1, t0
add	r1, -2147483648
	mov	r2, x3
add	r2, -2147483648
	inline execute store success score r1 vm_regs if score r2 vm_regs <= r1 vm_regs
	inline execute if score x3 vm_regs = t0 vm_regs run scoreboard players operation r1 vm_regs = r0 vm_regs
	jz	r1, .LBB32_36
// %bb.52:                              //   in Loop: Header=BB32_27 Depth=1
	mov	r0, x4
	div	r0, 65536
	rem	r0, 65536
	mov	r1, r0
	mov	r2, x4
	rem	r2, 65536
	mul	r1, x5
	mov	r3, r2
	mul	r3, x5
	div	r3, 65536
	rem	r3, 65536
	add	r3, r1
	mov	r1, r3
	div	r1, 65536
	rem	r1, 65536
	rem	r3, 65536
	mul	r2, x6
	add	r2, r3
	div	r2, 65536
	rem	r2, 65536
	add	r2, r1
	mul	r0, x6
	add	r0, r2
	mul	x3, x2
	mul	x4, x2
	add	x3, r0
	mov	r0, x4
	add	x4, x7
add	r0, -2147483648
	mov	r1, x4
add	r1, -2147483648
	inline execute store success score r0 vm_regs if score r1 vm_regs < r0 vm_regs
	add	x3, r0
add	x1, 1
	jmp	.LBB32_27
.LBB32_36:
	mov	r0, mcasm_static_65f94e8333e398b8ab4c2eb8b4427db0
	mov	[r0], 34
	jmp	.LBB32_37
.LBB32_38:                              //   in Loop: Header=BB32_37 Depth=1
add	r0, -48
.LBB32_44:                              //   in Loop: Header=BB32_37 Depth=1
	jge	r0, x2, .LBB32_45
.LBB32_37:                              // =>This Inner Loop Header: Depth=1
add	x1, 1
	mov	r1, x1
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, x1
	rem	r2, 4
	div	r2, 2
	mov	r0, x1
	div	r0, 4
	mov	r0, [r0]
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	div	r0, r2
	rem	r0, 256
	mov	r1, r0
add	r1, 2147483600
	jl	r1, -2147483638, .LBB32_38
// %bb.39:                              //   in Loop: Header=BB32_37 Depth=1
	mov	r1, r0
add	r1, -65
	rem	r1, 256
add	r1, -2147483648
	jg	r1, -2147483623, .LBB32_41
// %bb.40:                              //   in Loop: Header=BB32_37 Depth=1
add	r0, -55
	jmp	.LBB32_44
.LBB32_41:                              //   in Loop: Header=BB32_37 Depth=1
	mov	r1, r0
add	r1, -97
	rem	r1, 256
add	r1, -2147483648
	jge	r1, -2147483622, .LBB32_43
// %bb.42:                              //   in Loop: Header=BB32_37 Depth=1
add	r0, -87
	jmp	.LBB32_44
.LBB32_43:                              //   in Loop: Header=BB32_37 Depth=1
	mov	r0, 36
	jmp	.LBB32_44
.LBB32_45:
	mov	x4, -1
	mov	x3, -1
.LBB32_46:                              // %.loopexit
	jz	x0, .LBB32_48
// %bb.47:
	div	x0, 4
	mov	[x0], x1
.LBB32_48:
	mov	r0, [rsp]                       // 4-byte Reload
	jnz	r0, .LBB32_50
// %bb.49:
	mov	r0, 0
	mov	r1, 0
	sub	r1, x4
	inline execute store success score r2 vm_regs unless score x4 vm_regs matches 0
	add	x3, r2
	sub	r0, x3
	mov	x4, r1
	mov	x3, r0
.LBB32_50:
	mov	rax, x4
	mov	t0, x3
	mov	x7, [rsp+1]                     // 4-byte Reload
	mov	x6, [rsp+2]                     // 4-byte Reload
	mov	x5, [rsp+3]                     // 4-byte Reload
	mov	x4, [rsp+4]                     // 4-byte Reload
	mov	x3, [rsp+5]                     // 4-byte Reload
	mov	x2, [rsp+6]                     // 4-byte Reload
	mov	x1, [rsp+7]                     // 4-byte Reload
	mov	x0, [rsp+8]                     // 4-byte Reload
add	rsp, 9
	ret
// -- End function
// -- Begin function strtoumax
strtoumax:                              // @strtoumax
// %bb.0:
	jmp	strtoull
// -- End function
// -- Begin function setlocale
setlocale:                              // @setlocale
// %bb.0:
add	r0, -2147483648
	jl	r0, -2147483642, .LBB34_1
// %bb.28:                              // %.strcmp.exit.thread_crit_edge
	mov	rax, 0
	ret
.LBB34_1:
	mov	rax, mcasm_static_762aa978a012b13dfbcc22ee1e4e6b65
	mul	rax, 4
	jz	r1, .LBB34_27
// %bb.2:
	mov	r4, r1
	rem	r4, 2
	mul	r4, 255
	mov	r2, r1
	rem	r2, 4
add	r4, 1
	mov	r5, r2
	div	r5, 2
	mov	r3, r1
	div	r3, 4
	mov	r0, [r3]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	r0, r5
	rem	r0, 256
	jz	r0, .LBB34_27
// %bb.3:
	mov	r4, r0
	jz	r2, .LBB34_4
.LBB34_6:                               // %.preheader.i.preheader
	mov	r5, 0
	mov	r6, mcasm_static_d2f338327fb424ea79df43f33d0d5928
	mul	r6, 4
.LBB34_7:                               // %.preheader.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r7, r6
	add	r7, r5
	mov	t0, r7
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r7
	rem	t1, 4
	div	t1, 2
	div	r7, 4
	mov	r7, [r7]
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	div	r7, t1
	rem	r7, 256
	mov	t0, r4
	rem	t0, 256
	jne	t0, r7, .LBB34_10
// %bb.8:                               //   in Loop: Header=BB34_7 Depth=1
add	r5, 1
	mov	r4, r5
	add	r4, r1
	mov	r7, r4
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r4
	rem	t0, 4
	div	t0, 2
	div	r4, 4
	mov	r4, [r4]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	div	r4, t0
	rem	r4, 256
	jnz	r4, .LBB34_7
// %bb.9:                               // %strcmp.exitsplit
	mov	r6, mcasm_static_d2f338327fb424ea79df43f33d0d5928
	mul	r6, 4
	add	r6, r5
	mov	r4, 0
	jmp	.LBB34_11
.LBB34_10:                              // %.preheader.i.strcmp.exit_crit_edge
	mov	r6, mcasm_static_d2f338327fb424ea79df43f33d0d5928
	mul	r6, 4
	add	r6, r5
.LBB34_11:                              // %strcmp.exit
	mov	r5, r6
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r7, r6
	rem	r7, 4
	div	r7, 2
	div	r6, 4
	mov	r6, [r6]
	mul	r7, 65535
add	r7, 1
	mul	r7, r5
	div	r6, r7
	rem	r6, 256
	rem	r4, 256
	je	r4, r6, .LBB34_26
// %bb.12:
	jz	r2, .LBB34_14
// %bb.13:
	mov	r2, mcasm_static_1aa7d70775a82bcaaf0b2fe7c378336d
	mul	r2, 4
	jmp	.LBB34_18
.LBB34_4:
	mov	r4, [r3]
	je	r4, 67, .LBB34_26
// %bb.5:
	mov	r5, r4
	rem	r5, 256
	jnz	r5, .LBB34_6
.LBB34_14:                              // %.thread24
	mov	r0, [r3]
	mov	r2, mcasm_static_1aa7d70775a82bcaaf0b2fe7c378336d
	mul	r2, 4
	jne	r0, 1230196560, .LBB34_18
// %bb.15:                              // %.preheader5.i2.preheader
	mov	r0, 1230196560
.LBB34_16:                              // %.preheader5.i2
                                        // =>This Inner Loop Header: Depth=1
	mov	r3, r0
	rem	r3, 256
	mov	r4, r0
	div	r4, 256
	rem	r4, 256
	mov	r5, r0
	div	r5, 65536
	rem	r5, 256
	div	r0, 16777216
	rem	r0, 256
	mul	r0, r3
	mul	r0, r4
	mul	r0, r5
	jz	r0, .LBB34_26
// %bb.17:                              //   in Loop: Header=BB34_16 Depth=1
add	r1, 4
add	r2, 4
	mov	r0, r1
	div	r0, 4
	mov	r0, [r0]
	mov	r3, r2
	div	r3, 4
	mov	r3, [r3]
	je	r0, r3, .LBB34_16
.LBB34_18:
	mov	r3, r0
	rem	r3, 256
	mov	rax, 0
	jz	r3, .LBB34_19
// %bb.20:                              // %.preheader.i1.preheader
add	r1, 1
.LBB34_21:                              // %.preheader.i1
                                        // =>This Inner Loop Header: Depth=1
	mov	r3, r2
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r2
	rem	r4, 4
	div	r4, 2
	mov	r5, r2
	div	r5, 4
	mov	r5, [r5]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	div	r5, r4
	rem	r5, 256
	mov	r3, r0
	rem	r3, 256
	jne	r3, r5, .LBB34_24
// %bb.22:                              //   in Loop: Header=BB34_21 Depth=1
	mov	r3, r1
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r1
	rem	r4, 4
	div	r4, 2
	mul	r4, 65535
	mov	r0, r1
	div	r0, 4
	mov	r0, [r0]
add	r4, 1
	mul	r4, r3
add	r2, 1
	div	r0, r4
	rem	r0, 256
add	r1, 1
	jnz	r0, .LBB34_21
// %bb.23:
	mov	r0, 0
.LBB34_24:
	rem	r0, 256
	jmp	.LBB34_25
.LBB34_19:
	mov	r0, 0
.LBB34_25:                              // %strcmp.exit3
	mov	r1, r2
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r3, r2
	rem	r3, 4
	div	r3, 2
	div	r2, 4
	mov	r2, [r2]
	mul	r3, 65535
add	r3, 1
	mul	r3, r1
	div	r2, r3
	rem	r2, 256
	jne	r0, r2, .LBB34_27
.LBB34_26:                              // %strcmp.exit3.thread
	mov	rax, mcasm_static_762aa978a012b13dfbcc22ee1e4e6b65
	mul	rax, 4
.LBB34_27:                              // %strcmp.exit.thread
	ret
// -- End function
// -- Begin function localeconv
localeconv:                             // @localeconv
// %bb.0:
	mov	rax, mcasm_static_4db104dc6b6190efee40c2d37205e710
	mul	rax, 4
	ret
// -- End function
// -- Begin function fma
fma:                                    // @fma
// %bb.0:
	mov	r6, r1
	div	r6, 1073741824
	div	r6, 2
	mul	r6, -2147483648
	mov	r7, r1
	sub	r7, r6
	inline execute store success score r6 vm_regs unless score r7 vm_regs matches 2146435072..
	inline execute store success score t0 vm_regs if score r0 vm_regs matches 0
	inline execute if score r7 vm_regs matches 2146435072 run scoreboard players operation r6 vm_regs = t0 vm_regs
	jnz	r6, .LBB36_2
// %bb.1:
	mov	r2, r1
	div	r2, 524288
	rem	r2, 2
	mul	r2, 524288
	sub	r1, r2
add	r1, 524288
	mov	r4, r0
	mov	r5, r1
	mov	rax, r4
	mov	t0, r5
	ret
.LBB36_2:
	mov	r6, r3
	div	r6, 1073741824
	div	r6, 2
	mul	r6, -2147483648
	mov	t0, r3
	sub	t0, r6
	inline execute store success score r6 vm_regs if score r2 vm_regs matches 0
	inline execute store success score t1 vm_regs unless score t0 vm_regs matches 2146435072..
	inline execute if score t0 vm_regs matches 2146435072 run scoreboard players operation t1 vm_regs = r6 vm_regs
	jnz	t1, .LBB36_4
// %bb.3:
	mov	r0, r3
	div	r0, 524288
	rem	r0, 2
	mul	r0, 524288
	sub	r3, r0
add	r3, 524288
	mov	r4, r2
	mov	r5, r3
	mov	rax, r4
	mov	t0, r5
	ret
.LBB36_4:
	mov	r6, r5
	div	r6, 1073741824
	div	r6, 2
	mul	r6, -2147483648
	mov	t2, r5
	sub	t2, r6
	inline execute store success score t1 vm_regs if score r4 vm_regs matches 0
	inline execute store success score t3 vm_regs unless score t2 vm_regs matches 2146435072..
	inline execute if score t2 vm_regs matches 2146435072 run scoreboard players operation t3 vm_regs = t1 vm_regs
	jnz	t3, .LBB36_7
// %bb.5:
	mov	r0, r5
	div	r0, 524288
	rem	r0, 2
	mul	r0, 524288
	sub	r5, r0
add	r5, 524288
	mov	rax, r4
	mov	t0, r5
	ret
.LBB36_7:
sub	rsp, 10
	mov	[rsp+9], x0                     // 4-byte Spill
	mov	[rsp+8], x1                     // 4-byte Spill
	mov	[rsp+7], x2                     // 4-byte Spill
	mov	[rsp+6], x3                     // 4-byte Spill
	mov	[rsp+5], x4                     // 4-byte Spill
	mov	[rsp+4], x5                     // 4-byte Spill
	mov	[rsp+3], x6                     // 4-byte Spill
	mov	[rsp+2], x7                     // 4-byte Spill
	mov	[rsp+1], x8                     // 4-byte Spill
	mov	x0, r3
	add	x0, r1
	mov	t4, r3
	mov	t5, r1
	call	__mcasm_and_255
	mov	r3, rax
	mov	r1, r7
	add	r3, r3
	sub	x0, r3
	mov	r3, x0
	div	r3, 1073741824
	div	r3, 2
	mul	r3, -2147483648
	inline execute store success score t4 vm_regs unless score r0 vm_regs matches 0
	inline execute store success score r7 vm_regs unless score r7 vm_regs matches 2146435072
	add	r7, t4
	inline execute store success score t3 vm_regs unless score r2 vm_regs matches 0
	jz	r7, .LBB36_9
// %bb.8:
	inline execute store success score r7 vm_regs unless score t0 vm_regs matches 2146435072
	add	r7, t3
	jz	r7, .LBB36_9
// %bb.14:
	inline execute store success score r7 vm_regs unless score r4 vm_regs matches 0
	inline execute store success score t1 vm_regs unless score t2 vm_regs matches 2146435072
	add	t1, r7
	jz	t1, .LBB36_79
// %bb.15:
	inline execute store success score t1 vm_regs unless score r1 vm_regs matches 0
	add	t4, t1
	inline execute store success score t1 vm_regs unless score t2 vm_regs matches 0
	jz	t4, .LBB36_17
// %bb.16:
	inline execute store success score t4 vm_regs unless score t0 vm_regs matches 0
	add	t3, t4
	jz	t3, .LBB36_17
// %bb.21:
	mov	r5, r1
	div	r5, 1048576
	rem	r5, 4096
	rem	r1, 1048576
	jz	r5, .LBB36_22
// %bb.80:
add	r1, 1048576
	jmp	.LBB36_24
.LBB36_9:
	inline execute store success score r0 vm_regs unless score r1 vm_regs matches 0
	add	t4, r0
	jz	t4, .LBB36_13
// %bb.10:
	inline execute store success score r0 vm_regs unless score t0 vm_regs matches 0
	add	t3, r0
	jz	t3, .LBB36_13
// %bb.11:
	inline execute store success score r0 vm_regs unless score r4 vm_regs matches 0
	inline execute store success score r1 vm_regs unless score t2 vm_regs matches 2146435072
	add	r1, r0
	jnz	r1, .LBB36_78
// %bb.12:
	mov	r0, r3
	add	r0, r6
	mov	t4, r3
	mov	t5, r6
	call	__mcasm_and_255
	mov	r1, rax
	add	r1, r1
	sub	r0, r1
	jz	r0, .LBB36_78
.LBB36_13:
	mov	r0, mcasm_static_65f94e8333e398b8ab4c2eb8b4427db0
	mov	[r0], 33
	mov	r5, 2146959360
	mov	r4, 0
	jmp	.LBB36_79
.LBB36_78:
add	r3, 2146435072
	mov	r4, 0
	mov	r5, r3
	jmp	.LBB36_79
.LBB36_17:
	add	r7, t1
	jz	r7, .LBB36_18
// %bb.19:
	mov	r1, -1
	mov	x0, -1
	jmp	.LBB36_20
.LBB36_18:
	mov	r1, r2
	add	r1, r0
	mov	t4, r2
	mov	t5, r0
	call	__mcasm_and_255
	mov	r0, rax
	add	r0, r0
	sub	r1, r0
.LBB36_20:
	mov	t4, r1
	mov	t5, r4
	call	__mcasm_and_255
	mov	r4, rax
	mov	t4, x0
	mov	t5, r5
	call	__mcasm_and_255
	mov	r5, rax
	jmp	.LBB36_79
.LBB36_22:                              // %.preheader22.preheader
	mov	r5, 1
.LBB36_23:                              // %.preheader22
                                        // =>This Inner Loop Header: Depth=1
	mov	t3, r1
	mov	t4, r0
	div	t4, 1073741824
	div	t4, 2
	mul	r1, 2
	sub	r1, t4
	mul	r0, 2
add	r5, -1
	jl	t3, 524288, .LBB36_23
.LBB36_24:                              // %.loopexit23
	mov	t4, t0
	div	t4, 1048576
	rem	t4, 4096
	rem	t0, 1048576
	jz	t4, .LBB36_25
// %bb.81:
add	t0, 1048576
	jmp	.LBB36_27
.LBB36_25:                              // %.preheader20.preheader
	mov	t4, 1
.LBB36_26:                              // %.preheader20
                                        // =>This Inner Loop Header: Depth=1
	mov	t3, t0
	mov	t5, r2
	div	t5, 1073741824
	div	t5, 2
	mul	t0, 2
	sub	t0, t5
	mul	r2, 2
add	t4, -1
	jl	t3, 524288, .LBB36_26
.LBB36_27:                              // %.loopexit21
	mov	t3, r0
	rem	t3, 134217728
	div	r0, 134217728
	rem	r0, 32
	mov	t7, r1
	mul	t7, 32
	add	t7, r0
	div	r1, 134217728
	rem	r1, 32
	mov	t5, r2
	rem	t5, 134217728
	div	r2, 134217728
	rem	r2, 32
	mov	r0, t0
	mul	r0, 32
	add	r0, r2
	div	t0, 134217728
	mov	x4, t3
	mov	r2, t5
	div	r2, 65536
	rem	x4, 65536
	mov	t6, r2
	mov	rax, t5
	rem	rax, 65536
	mul	t6, x4
	mov	x0, rax
	mul	x0, x4
	div	x0, 65536
	rem	x0, 65536
	add	x0, t6
	rem	t0, 32
	mov	t6, x0
	div	t6, 65536
	rem	t6, 65536
	rem	x0, 65536
	mov	x3, t3
	div	x3, 65536
	mov	x1, rax
	mul	x1, x3
	add	x1, x0
	div	x1, 65536
	rem	x1, 65536
	add	x1, t6
	mov	x2, r2
	mul	x2, x3
	mov	x0, r0
	div	x0, 65536
	rem	x0, 65536
	add	x2, x1
	mov	t6, t0
	mov	t0, t5
	mov	x5, x0
	mul	x5, x4
	mov	x1, r0
	rem	x1, 65536
	mul	x4, x1
	div	x4, 65536
	rem	x4, 65536
	add	x4, x5
	mul	t0, t3
	mov	x5, x4
	div	x5, 65536
	rem	x5, 65536
	rem	x4, 65536
	mov	x6, x1
	mul	x6, x3
	add	x6, x4
	div	x6, 65536
	rem	x6, 65536
	add	x6, x5
	mul	x3, x0
	add	x3, x6
	mov	x5, t6
	mul	x5, t3
	mul	t3, r0
	mov	x4, t7
	mov	x6, t5
	mul	x6, r1
	mul	t5, t7
	mul	r1, r0
	mul	t6, t7
	mul	r0, t7
	rem	t7, 65536
	mov	x7, r2
	mul	x7, t7
	mov	x8, rax
	mul	x8, t7
	div	x8, 65536
	rem	x8, 65536
	add	x8, x7
	add	x5, x3
	mov	x3, x8
	div	x3, 65536
	rem	x3, 65536
	rem	x8, 65536
	div	x4, 65536
	rem	x4, 65536
	mul	rax, x4
	add	rax, x8
	div	rax, 65536
	rem	rax, 65536
	add	rax, x3
	mul	r2, x4
	add	r2, rax
	add	x6, r2
	add	x6, x5
	add	t5, t3
add	t3, -2147483648
	mul	x2, 32
	mov	r2, t0
	div	r2, 134217728
	rem	r2, 32
	add	r2, x2
	add	r2, t5
add	t5, -2147483648
	inline execute store success score t3 vm_regs if score t5 vm_regs < t3 vm_regs
	add	t3, x6
	mov	rax, r2
add	rax, -2147483648
	inline execute store success score t5 vm_regs if score rax vm_regs < t5 vm_regs
	mov	rax, x0
	mul	rax, t7
	mul	t7, x1
	div	t7, 65536
	rem	t7, 65536
	add	t7, rax
	add	t5, t3
	mov	t3, t7
	div	t3, 65536
	rem	t3, 65536
	rem	t7, 65536
	mul	x1, x4
	add	x1, t7
	div	x1, 65536
	rem	x1, 65536
	add	x1, t3
	mul	x4, x0
	add	x4, x1
	add	r1, x4
	add	t6, r1
	mov	r1, t5
	mul	r1, 32
	mov	t3, r2
	div	t3, 134217728
	rem	t3, 32
	add	t3, r1
	mov	r1, t5
	div	r1, 134217728
	rem	r1, 32
	add	r1, t6
	mov	t6, t3
	add	t3, r0
add	t6, -2147483648
	mov	r0, t3
add	r0, -2147483648
	inline execute store success score t7 vm_regs if score r0 vm_regs < t6 vm_regs
	add	t7, r1
	mov	r1, t0
	rem	r1, 134217728
	mov	t6, r2
	div	t6, 32
	rem	t6, 134217728
	mov	r0, r2
	mul	r0, 134217728
	add	r0, r1
	mov	rax, t7
	mul	rax, 2048
	mov	r1, t3
	div	r1, 2097152
	rem	r1, 2048
	add	r1, rax
	mul	t3, 2048
	div	r2, 65536
	rem	r2, 2048
	add	r2, t3
	mov	rax, t6
	mul	rax, 2097152
	mov	t3, r0
	div	t3, 2048
	rem	t3, 2097152
	add	t3, rax
	add	t4, r5
	jg	t7, 524287, .LBB36_28
// %bb.29:
	mul	t5, 134217728
	add	t5, t6
add	t4, -1023
	mov	r5, r2
	div	r5, 1073741824
	div	r5, 2
	mul	r1, 2
	sub	r1, r5
	mul	r2, 2
	div	t3, 1073741824
	div	t3, 2
	mov	r5, r0
	div	r5, 1024
	rem	r5, 4194304
	mul	t5, 4194304
	add	t5, r5
	mul	r0, 4194304
	sub	r2, t3
	mov	t0, r0
	mov	t3, t5
	jmp	.LBB36_30
.LBB36_28:
	mul	t0, 2097152
add	t4, -1022
.LBB36_30:
	add	r7, t1
	jz	r7, .LBB36_31
// %bb.32:
	mov	r7, t2
	div	r7, 1048576
	rem	r7, 4096
	rem	t2, 1048576
	jz	r7, .LBB36_33
// %bb.82:
add	t2, 1048576
	jmp	.LBB36_35
.LBB36_31:
	mov	r0, r3
	jmp	.LBB36_58
.LBB36_33:                              // %.preheader18.preheader
	mov	r7, 1
.LBB36_34:                              // %.preheader18
                                        // =>This Inner Loop Header: Depth=1
	mov	r0, t2
	mov	r5, r4
	div	r5, 1073741824
	div	r5, 2
	mul	t2, 2
	sub	t2, r5
	mul	r4, 2
add	r7, -1
	jl	r0, 524288, .LBB36_34
.LBB36_35:                              // %.loopexit19
	mov	r0, r4
	div	r0, 4194304
	rem	r0, 1024
	mul	t2, 1024
	add	t2, r0
	mul	r4, 1024
	jg	r7, t4, .LBB36_39
// %bb.36:
	jne	r7, t4, .LBB36_37
// %bb.38:
	mov	r0, r2
add	r0, -2147483648
	mov	r5, r4
add	r5, -2147483648
	inline execute store success score r0 vm_regs if score r5 vm_regs <= r0 vm_regs
	mov	r5, r1
add	r5, -2147483648
	mov	t1, t2
add	t1, -2147483648
	inline execute store success score r5 vm_regs if score t1 vm_regs <= r5 vm_regs
	inline execute if score t2 vm_regs = r1 vm_regs run scoreboard players operation r5 vm_regs = r0 vm_regs
	jnz	r5, .LBB36_37
.LBB36_39:
	mov	t1, 0
	mov	r5, r4
	mov	r0, 0
	mov	[rsp], r0                       // 4-byte Spill
	mov	t6, t4
	mov	r0, r6
	jmp	.LBB36_40
.LBB36_37:
	mov	r5, r2
	mov	r0, r1
	mov	t1, t0
	mov	[rsp], t3                       // 4-byte Spill
	mov	t6, r7
	mov	t0, 0
	mov	t3, 0
	mov	r2, r4
	mov	r1, t2
	mov	t2, r0
	mov	r7, t4
	mov	r0, r3
.LBB36_40:
	mov	t5, r7
	sub	t5, t6
	jl	t5, 128, .LBB36_42
// %bb.41:
	inline execute store success score r4 vm_regs unless score t3 vm_regs matches 0
	inline execute store success score r1 vm_regs unless score r1 vm_regs matches 0
	add	r1, r4
	inline execute store success score r4 vm_regs unless score t0 vm_regs matches 0
	inline execute store success score r2 vm_regs unless score r2 vm_regs matches 0
	add	r2, r4
	inline execute store success score r2 vm_regs unless score r2 vm_regs matches 0
	inline execute store success score r1 vm_regs unless score r1 vm_regs matches 0
	add	r1, r2
	inline execute store success score r2 vm_regs unless score r1 vm_regs matches 0
	mov	r1, 0
	mov	r4, 0
	mov	t0, 0
	jmp	.LBB36_48
.LBB36_42:
	mov	t4, 0
	jl	t5, 64, .LBB36_43
// %bb.44:
	inline execute store success score r4 vm_regs unless score t0 vm_regs matches 0
	inline execute store success score t0 vm_regs unless score t3 vm_regs matches 0
	add	t0, r4
	inline execute store success score t4 vm_regs unless score t0 vm_regs matches 0
add	t5, -64
	mov	r4, 0
	mov	t0, 0
	jmp	.LBB36_45
.LBB36_43:
	mov	r4, r2
	mov	r2, t0
	mov	t0, r1
	mov	r1, t3
.LBB36_45:
	jz	t5, .LBB36_47
// %bb.46:
	mov	t3, 64
	sub	t3, t5
	mov	t6, t3
	div	t6, 4
	rem	t6, 2
	mul	t6, 15
add	t6, 1
	mov	t7, t3
	div	t7, 2
	rem	t7, 2
	mul	t7, 3
add	t7, 1
	mul	t7, t6
	mov	t6, t3
	div	t6, 8
	rem	t6, 2
	mul	t6, 255
add	t6, 1
	mul	t6, t7
	mov	rax, t3
	div	rax, 16
	rem	rax, 2
	mul	rax, 65535
add	rax, 1
	mul	rax, t6
	mov	t7, t3
	rem	t7, 2
	mov	x0, 2
	sub	x0, t7
add	t7, 1
	mul	t7, rax
	mov	t6, r1
	mov	x1, r2
	div	x1, 2
	mul	t6, t7
	mov	x2, x1
	div	x2, 1073741824
	mul	x2, -2147483648
	sub	x1, x2
	mov	x3, 1073741824
	div	x3, rax
	div	x1, x3
	div	x1, x0
	add	x1, t6
	mov	t6, r2
	mul	t6, t7
	div	t3, 32
	mov	rax, 0
	sub	rax, t6
	mul	rax, t3
	add	rax, t6
	mov	x2, t6
	sub	x2, x1
	mul	x2, t3
	add	x2, x1
	mov	t6, 0
	inline execute store success score x1 vm_regs unless score x2 vm_regs matches 0
	inline execute store success score rax vm_regs unless score rax vm_regs matches 0
	add	rax, x1
	inline execute store success score rax vm_regs unless score rax vm_regs matches 0
	mov	x1, t4
	mul	x1, rax
	add	t4, rax
	sub	t4, x1
	mov	rax, r2
	div	rax, 1073741824
	div	rax, 2
	mov	x4, r1
	sub	x4, rax
	mov	rax, t5
	div	rax, 4
	rem	rax, 2
	mul	rax, 15
add	rax, 1
	mov	x1, t5
	div	x1, 2
	rem	x1, 2
	mul	x1, 3
add	x1, 1
	mul	x1, rax
	mov	x2, t5
	div	x2, 8
	rem	x2, 2
	mul	x2, 255
add	x2, 1
	mul	x2, x1
	mov	rax, t5
	div	rax, 16
	rem	rax, 2
	mul	rax, 65535
add	rax, 1
	mul	rax, x2
	mov	x1, -2147483648
	div	x1, rax
	mov	x2, t5
	rem	x2, 2
add	x2, 1
	div	x1, x2
	mul	x1, -2
	mul	x4, x1
	div	r2, rax
	div	r2, x2
	add	r2, x4
	mov	x4, r1
	div	x4, 1073741824
	div	x4, 2
	mov	x5, 0
	sub	x5, x4
	mul	x5, x1
	div	r1, rax
	div	r1, x2
	add	r1, x5
	div	t5, 32
	mov	x4, 0
	sub	x4, r1
	mul	x4, t5
	add	x4, r1
	sub	r1, r2
	mul	r1, t5
	add	r1, r2
	mov	r2, t0
	mov	x5, r4
	div	x5, 2
	mul	r2, t7
	mov	x6, x5
	div	x6, 1073741824
	mul	x6, -2147483648
	sub	x5, x6
	div	x5, x3
	div	x5, x0
	add	x5, r2
	mul	t7, r4
	mov	x0, 0
	sub	x0, t7
	mul	x0, t3
	add	x0, t7
	sub	t7, x5
	mul	t7, t3
	add	t7, x5
	add	r1, x0
	add	t7, x4
	mov	r2, r1
add	r1, -2147483648
add	x0, -2147483648
	inline execute store success score r1 vm_regs if score r1 vm_regs < x0 vm_regs
	add	r1, t7
	mov	t3, t0
	div	t3, 1073741824
	div	t3, 2
	mov	t7, 0
	sub	t7, t3
	mul	t7, x1
	mov	t3, t0
	div	t3, rax
	div	t3, x2
	add	t3, t7
	sub	t6, t3
	mul	t6, t5
	add	t6, t3
	mov	t7, r4
	div	t7, 1073741824
	div	t7, 2
	sub	t0, t7
	mul	t0, x1
	div	r4, rax
	div	r4, x2
	add	r4, t0
	sub	t3, r4
	mul	t3, t5
	add	r4, t3
	mov	t0, t6
.LBB36_47:
	mov	x0, t4
	mov	t5, r2
	call	__mcasm_and_255
	mov	x1, rax
	add	r2, x0
	sub	r2, x1
.LBB36_48:
	mov	x0, r3
	add	x0, r6
	mov	t4, r3
	mov	t5, r6
	call	__mcasm_and_255
	mov	r3, rax
	add	r3, r3
	sub	x0, r3
	jnz	x0, .LBB36_49
// %bb.54:
	add	t1, r2
	mov	t3, [rsp]                       // 4-byte Reload
	add	t3, r1
	mov	r3, t1
add	r3, -2147483648
add	r2, -2147483648
	inline execute store success score r2 vm_regs if score r3 vm_regs < r2 vm_regs
	add	t3, r2
	mov	r3, t3
add	r3, -2147483648
	mov	r6, r1
add	r6, -2147483648
	inline execute store success score r3 vm_regs if score r3 vm_regs < r6 vm_regs
	inline execute if score t3 vm_regs = r1 vm_regs run scoreboard players operation r3 vm_regs = r2 vm_regs
	add	t0, t2
	add	r5, r4
add	r4, -2147483648
	mov	r1, r5
add	r1, -2147483648
	inline execute store success score r4 vm_regs if score r1 vm_regs < r4 vm_regs
	mov	r2, r5
	add	r2, r3
	add	r4, t0
	mov	r3, r2
add	r3, -2147483648
	inline execute store success score r1 vm_regs if score r3 vm_regs < r1 vm_regs
	add	r1, r4
	jle	r1, -1, .LBB36_56
// %bb.55:
	mov	t0, t1
	jmp	.LBB36_57
.LBB36_49:
	mov	r3, r2
add	r3, -2147483648
	mov	r6, t1
add	r6, -2147483648
	inline execute store success score r3 vm_regs if score r6 vm_regs < r3 vm_regs
	mov	r6, r1
add	r6, -2147483648
	mov	t3, [rsp]                       // 4-byte Reload
	mov	t4, t3
add	t4, -2147483648
	inline execute store success score r6 vm_regs if score t4 vm_regs < r6 vm_regs
	inline execute if score t3 vm_regs = r1 vm_regs run scoreboard players operation r6 vm_regs = r3 vm_regs
	add	r6, r4
	mov	t4, r6
add	t4, -2147483648
add	r4, -2147483648
	inline execute store success score r4 vm_regs if score t4 vm_regs < r4 vm_regs
	add	t0, r4
	mov	t5, r5
	inline execute store success score r4 vm_regs unless score r5 vm_regs = r6 vm_regs
	inline execute store success score r5 vm_regs unless score t2 vm_regs = t0 vm_regs
	add	r5, r4
	jnz	r5, .LBB36_51
// %bb.50:
	mov	r4, 0
	inline execute store success score r5 vm_regs unless score t1 vm_regs = r2 vm_regs
	inline execute store success score t6 vm_regs unless score t3 vm_regs = r1 vm_regs
	add	t6, r5
	mov	r5, 0
	jz	t6, .LBB36_79
.LBB36_51:
	sub	t3, r1
	sub	t3, r3
	mov	r3, t5
	mov	r1, t5
add	r1, -2147483648
	sub	t2, t0
	inline execute store success score r4 vm_regs if score r1 vm_regs < t4 vm_regs
	mov	r1, t2
	sub	r1, r4
	sub	t1, r2
	mov	r2, r1
add	r2, -2147483648
	sub	r3, r6
	jg	r2, -1073741825, .LBB36_52
.LBB36_53:                              // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r2, r3
	div	r2, 1073741824
	div	r2, 2
	mul	r1, 2
	sub	r1, r2
	mul	r3, 2
	mov	r2, t3
	div	r2, 1073741824
	div	r2, 2
	sub	r3, r2
	mov	r2, t1
	div	r2, 1073741824
	div	r2, 2
	mul	t3, 2
	sub	t3, r2
	mul	t1, 2
add	r7, -1
	jl	r1, 1073741824, .LBB36_53
.LBB36_52:
	mov	r2, r3
	mov	t0, t1
	jmp	.LBB36_57
.LBB36_56:
	mov	r3, t3
	div	r3, 2
	mov	r4, r3
	div	r4, 1073741824
	mul	r4, -2147483648
	sub	r3, r4
	mov	r4, r2
	mul	r4, -2147483648
	mov	r5, t1
	div	r5, 2
	add	r4, r3
	mov	r3, r5
	div	r3, 1073741824
	mul	r3, -2147483648
	sub	r5, r3
	mul	t3, -2147483648
	mov	r3, r1
	div	r3, 2
	add	t3, r5
	mov	r5, r3
	div	r5, 1073741824
	mul	r5, -2147483648
	div	r2, 2
	sub	r3, r5
	mov	r5, r2
	div	r5, 1073741824
	mul	r5, -2147483648
	sub	r2, r5
	mul	r1, -2147483648
	add	r2, r1
	rem	t1, 2
	mov	t0, t3
	add	t0, t1
	rem	t3, 16
	mul	t3, 16
	rem	t1, 16
	add	t1, t3
	inline execute store result storage std:vm bitand.idx int 1 run scoreboard players get t1 vm_regs
	inline function std:_internal/bit_and_nibble with storage std:vm bitand
	mov	r1, rax
add	r7, 1
	sub	t0, r1
	mov	r1, r3
	mov	t3, r4
.LBB36_57:                              // %.loopexit
	mov	t4, r7
.LBB36_58:                              // %.loopexit
	jle	t4, 0, .LBB36_60
// %bb.59:
	mov	r7, t3
	mov	r5, t4
	jmp	.LBB36_72
.LBB36_60:
	mov	r7, 1
	sub	r7, t4
	mov	r5, 1
	jl	r7, 128, .LBB36_66
// %bb.61:
	inline execute store success score r3 vm_regs unless score t3 vm_regs matches 0
	inline execute store success score r1 vm_regs unless score r1 vm_regs matches 0
	add	r1, r3
	inline execute store success score r3 vm_regs unless score t0 vm_regs matches 0
	inline execute store success score r2 vm_regs unless score r2 vm_regs matches 0
	add	r2, r3
	inline execute store success score r2 vm_regs unless score r2 vm_regs matches 0
	inline execute store success score r1 vm_regs unless score r1 vm_regs matches 0
	add	r1, r2
	inline execute store success score r3 vm_regs unless score r1 vm_regs matches 0
	mov	r2, 0
	mov	r4, 0
	mov	r1, 0
	jmp	.LBB36_62
.LBB36_66:
	mov	r3, 0
	jl	r7, 64, .LBB36_67
// %bb.68:
	inline execute store success score r4 vm_regs unless score t0 vm_regs matches 0
	inline execute store success score r5 vm_regs unless score t3 vm_regs matches 0
	add	r5, r4
	inline execute store success score r4 vm_regs unless score r5 vm_regs matches 0
	mov	r6, 0
	je	t4, -63, .LBB36_71
// %bb.69:
	mov	r7, -63
	sub	r7, t4
	mov	t0, r2
	mov	t3, r1
	mov	r1, 0
	jmp	.LBB36_70
.LBB36_67:
	mov	r4, 0
	mov	r6, r2
.LBB36_70:
	mov	r5, 64
	sub	r5, r7
	mov	r2, r5
	div	r2, 4
	rem	r2, 2
	mul	r2, 15
add	r2, 1
	mov	t1, r5
	div	t1, 2
	rem	t1, 2
	mul	t1, 3
add	t1, 1
	mul	t1, r2
	mov	r2, r5
	div	r2, 8
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mul	r2, t1
	mov	t5, r5
	div	t5, 16
	rem	t5, 2
	mul	t5, 65535
add	t5, 1
	mul	t5, r2
	mov	t1, r5
	rem	t1, 2
	mov	t2, 2
	sub	t2, t1
add	t1, 1
	mul	t1, t5
	mov	r2, t3
	mov	t6, t0
	div	t6, 2
	mul	r2, t1
	mov	t4, t6
	div	t4, 1073741824
	mul	t4, -2147483648
	sub	t6, t4
	mov	t4, 1073741824
	div	t4, t5
	div	t6, t4
	div	t6, t2
	add	t6, r2
	mov	r2, t0
	mul	r2, t1
	div	r5, 32
	mov	t5, 0
	sub	t5, r2
	mul	t5, r5
	add	t5, r2
	sub	r2, t6
	mul	r2, r5
	add	r2, t6
	inline execute store success score r2 vm_regs unless score r2 vm_regs matches 0
	inline execute store success score t5 vm_regs unless score t5 vm_regs matches 0
	add	t5, r2
	inline execute store success score r2 vm_regs unless score t5 vm_regs matches 0
	mov	t5, r4
	mul	t5, r2
	add	r4, r2
	sub	r4, t5
	mov	t5, t0
	div	t5, 1073741824
	div	t5, 2
	mov	r2, t3
	sub	r2, t5
	mov	t5, r7
	div	t5, 4
	rem	t5, 2
	mul	t5, 15
add	t5, 1
	mov	t6, r7
	div	t6, 2
	rem	t6, 2
	mul	t6, 3
add	t6, 1
	mul	t6, t5
	mov	t7, r7
	div	t7, 8
	rem	t7, 2
	mul	t7, 255
add	t7, 1
	mul	t7, t6
	mov	t5, r7
	div	t5, 16
	rem	t5, 2
	mul	t5, 65535
add	t5, 1
	mul	t5, t7
	mov	t7, -2147483648
	div	t7, t5
	mov	t6, r7
	rem	t6, 2
add	t6, 1
	div	t7, t6
	mul	t7, -2
	mul	r2, t7
	div	t0, t5
	div	t0, t6
	mov	rax, t3
	div	rax, 1073741824
	div	rax, 2
	mov	x0, 0
	sub	x0, rax
	mul	x0, t7
	div	t3, t5
	div	t3, t6
	add	t3, x0
	add	t0, r2
	mov	r2, t3
	sub	r2, t0
	div	r7, 32
	mul	r2, r7
	add	r2, t0
	mov	t0, 0
	sub	t0, t3
	mul	t0, r7
	add	t0, t3
	mov	t3, r1
	mov	rax, r6
	div	rax, 2
	mul	t3, t1
	mov	x0, rax
	div	x0, 1073741824
	mul	x0, -2147483648
	sub	rax, x0
	div	rax, t4
	div	rax, t2
	add	rax, t3
	mul	t1, r6
	mov	t2, 0
	sub	t2, t1
	mul	t2, r5
	add	t2, t1
	sub	t1, rax
	mul	t1, r5
	add	t1, rax
	add	r2, t2
	add	t1, t0
	mov	r5, r2
add	r5, -2147483648
add	t2, -2147483648
	inline execute store success score r5 vm_regs if score r5 vm_regs < t2 vm_regs
	add	r5, t1
	mov	t0, r1
	div	t0, 1073741824
	div	t0, 2
	mov	t1, 0
	sub	t1, t0
	mul	t1, t7
	mov	t0, r1
	div	t0, t5
	div	t0, t6
	add	t0, t1
	sub	r3, t0
	mul	r3, r7
	add	r3, t0
	mov	t1, r6
	div	t1, 1073741824
	div	t1, 2
	sub	r1, t1
	mul	r1, t7
	div	r6, t5
	div	r6, t6
	add	r6, r1
	sub	t0, r6
	mul	t0, r7
	add	r6, t0
	mov	r1, r5
.LBB36_71:
	mov	t4, r2
	mov	t5, r4
	call	__mcasm_and_255
	mov	r5, rax
	add	r2, r4
	mov	t0, r2
	sub	t0, r5
	mov	r5, 1
	mov	r7, r1
	mov	r2, r6
	mov	r1, r3
.LBB36_72:
	mov	t1, r2
	div	t1, 1024
	mov	r3, t1
	rem	r3, 4194304
	mov	r4, r1
	mul	r4, 4194304
	add	r4, r3
	div	r1, 1024
	rem	r1, 4194304
	mov	r3, r2
	rem	r3, 512
	mov	t4, t0
	mov	t5, r3
	call	__mcasm_and_7
	mov	r6, rax
	add	r3, t0
	sub	r3, r6
	inline execute store success score r3 vm_regs unless score r3 vm_regs matches 0
	div	r2, 512
	rem	r2, 2
	mul	r2, 512
	inline execute store success score r6 vm_regs unless score r7 vm_regs matches 0
	jz	r2, .LBB36_74
// %bb.73:
	rem	t1, 2
	mul	t1, 1024
	inline execute store success score r7 vm_regs unless score t1 vm_regs matches 0
	add	r7, r3
	inline execute store success score r7 vm_regs unless score r7 vm_regs matches 0
	add	r7, r6
	inline execute store success score r7 vm_regs unless score r7 vm_regs matches 0
	add	r7, r4
	mov	t0, r7
add	t0, -2147483648
add	r4, -2147483648
	inline execute store success score r4 vm_regs if score t0 vm_regs < r4 vm_regs
	add	r1, r4
	mov	r4, r7
.LBB36_74:
	jg	r5, 2046, .LBB36_77
// %bb.75:
	add	r3, r6
	inline execute store success score r3 vm_regs unless score r3 vm_regs matches 0
	inline execute store success score r2 vm_regs unless score r2 vm_regs matches 0
	jne	r5, 2046, .LBB36_62
// %bb.76:
	inline execute store success score r6 vm_regs unless score r4 vm_regs matches 0
	inline execute store success score r7 vm_regs unless score r1 vm_regs matches 2097152
	add	r7, r6
	jnz	r7, .LBB36_62
.LBB36_77:
	mov	r1, mcasm_static_65f94e8333e398b8ab4c2eb8b4427db0
	mov	[r1], 34
	mov	r1, r0
	div	r1, 1048576
	rem	r1, 2048
	mul	r1, 1048576
	sub	r0, r1
add	r0, 2146435072
	mov	r4, 0
	mov	r5, r0
	jmp	.LBB36_79
.LBB36_62:
	jg	r1, 1048575, .LBB36_65
// %bb.63:
	mov	r6, r2
	add	r6, r3
	rem	r3, 16
	rem	r2, 16
	mul	r2, 16
	add	r2, r3
	inline execute store result storage std:vm bitand.idx int 1 run scoreboard players get r2 vm_regs
	inline function std:_internal/bit_and_nibble with storage std:vm bitand
	mov	r2, rax
	sub	r6, r2
	rem	r6, 2
	jz	r6, .LBB36_65
// %bb.64:
	mov	r2, mcasm_static_65f94e8333e398b8ab4c2eb8b4427db0
	mov	[r2], 34
.LBB36_65:
	mul	r5, 1048576
	add	r5, r1
add	r5, -1048576
	mov	t4, r5
	mov	t5, r0
	call	__mcasm_and_255
	mov	r1, rax
	add	r5, r0
	sub	r5, r1
.LBB36_79:
	mov	x8, [rsp+1]                     // 4-byte Reload
	mov	x7, [rsp+2]                     // 4-byte Reload
	mov	x6, [rsp+3]                     // 4-byte Reload
	mov	x5, [rsp+4]                     // 4-byte Reload
	mov	x4, [rsp+5]                     // 4-byte Reload
	mov	x3, [rsp+6]                     // 4-byte Reload
	mov	x2, [rsp+7]                     // 4-byte Reload
	mov	x1, [rsp+8]                     // 4-byte Reload
	mov	x0, [rsp+9]                     // 4-byte Reload
add	rsp, 10
	mov	rax, r4
	mov	t0, r5
	ret
// -- End function
// -- Begin function fmaf
fmaf:                                   // @fmaf
// %bb.0:
	mov	r3, r0
	div	r3, 1073741824
	div	r3, 2
	mul	r3, -2147483648
	mov	r5, r0
	sub	r5, r3
	jl	r5, 2139095041, .LBB37_2
// %bb.1:
	mov	r1, r0
	div	r1, 4194304
	rem	r1, 2
	mul	r1, 4194304
	sub	r0, r1
add	r0, 4194304
.LBB37_77:
	mov	r2, r0
.LBB37_78:
	mov	rax, r2
	ret
.LBB37_2:
	mov	r3, r1
	div	r3, 1073741824
	div	r3, 2
	mul	r3, -2147483648
	mov	r6, r1
	sub	r6, r3
	jl	r6, 2139095041, .LBB37_4
// %bb.3:
	mov	r0, r1
	div	r0, 4194304
	rem	r0, 2
	mul	r0, 4194304
	sub	r1, r0
add	r1, 4194304
	mov	rax, r1
	ret
.LBB37_4:
	mov	r3, r2
	div	r3, 1073741824
	div	r3, 2
	mul	r3, -2147483648
	mov	t1, r2
	sub	t1, r3
	jl	t1, 2139095041, .LBB37_6
// %bb.5:
	mov	r0, r2
	div	r0, 4194304
	rem	r0, 2
	mul	r0, 4194304
	sub	r2, r0
add	r2, 4194304
	mov	rax, r2
	ret
.LBB37_6:
	mov	r7, r1
	add	r7, r0
	mov	t4, r1
	mov	t5, r0
	call	__mcasm_and_255
	mov	r0, rax
	add	r0, r0
	sub	r7, r0
	div	r7, 1073741824
	div	r7, 2
	mov	r4, r7
	mul	r4, -2147483648
	je	r5, 2139095040, .LBB37_8
// %bb.7:
	je	r6, 2139095040, .LBB37_8
// %bb.14:
	je	t1, 2139095040, .LBB37_78
// %bb.15:
	jz	r5, .LBB37_17
// %bb.16:
	jz	r6, .LBB37_17
// %bb.19:
	mov	r0, r5
	div	r0, 8388608
	rem	r0, 512
	rem	r5, 8388608
	jz	r0, .LBB37_20
// %bb.79:
add	r5, 8388608
	jmp	.LBB37_22
.LBB37_8:
	jz	r5, .LBB37_12
// %bb.9:
	jz	r6, .LBB37_12
// %bb.10:
	jne	t1, 2139095040, .LBB37_13
// %bb.11:
	je	r4, r3, .LBB37_13
.LBB37_12:
	mov	r0, mcasm_static_65f94e8333e398b8ab4c2eb8b4427db0
	mov	[r0], 33
	mov	rax, 2143289344
	ret
.LBB37_13:
add	r4, 2139095040
	mov	rax, r4
	ret
.LBB37_17:
	jnz	t1, .LBB37_78
// %bb.18:
	div	r3, 1073741824
	div	r3, 2
	mul	r3, r7
	mul	r3, -2147483648
	mov	rax, r3
	ret
.LBB37_20:                              // %.preheader22.preheader
	mov	r0, 1
.LBB37_21:                              // %.preheader22
                                        // =>This Inner Loop Header: Depth=1
	mov	r1, r5
	mul	r5, 2
add	r0, -1
	jl	r1, 4194304, .LBB37_21
.LBB37_22:                              // %.loopexit23
	mov	t2, r6
	div	t2, 8388608
	rem	t2, 512
	rem	r6, 8388608
	jz	t2, .LBB37_23
// %bb.80:
add	r6, 8388608
	jmp	.LBB37_25
.LBB37_23:                              // %.preheader20.preheader
	mov	t2, 1
.LBB37_24:                              // %.preheader20
                                        // =>This Inner Loop Header: Depth=1
	mov	r1, r6
	mul	r6, 2
add	t2, -1
	jl	r1, 4194304, .LBB37_24
.LBB37_25:                              // %.loopexit21
	mov	r1, r5
	rem	r1, 4096
	div	r5, 4096
	rem	r5, 1048576
	mov	r2, r6
	rem	r2, 4096
	div	r6, 4096
	rem	r6, 1048576
	mov	r7, r2
	mul	r7, r1
	mul	r1, r6
	mul	r2, r5
	add	r2, r1
	mov	r1, r7
	div	r1, 4096
	add	r1, r2
	mul	r6, r5
	mov	r5, r1
	div	r5, 4096
	rem	r5, 1048576
	add	r5, r6
	rem	r7, 4096
	mov	r2, r1
	mul	r2, 4096
	add	r2, r7
	mov	r6, r5
	mul	r6, 128
	div	r1, 32
	rem	r1, 128
	add	r1, r6
	mov	r6, r2
	mul	r6, 32768
	add	t2, r0
	jg	r5, 8388607, .LBB37_26
// %bb.27:
add	t2, -127
	mul	r1, 2
	div	r6, 1073741824
	div	r6, 2
	mul	r2, 65536
	sub	r1, r6
	mov	r6, r2
	jmp	.LBB37_28
.LBB37_26:
add	t2, -126
.LBB37_28:
	jz	t1, .LBB37_29
// %bb.30:
	mov	r5, t1
	div	r5, 8388608
	rem	r5, 512
	rem	t1, 8388608
	jz	r5, .LBB37_31
// %bb.81:
add	t1, 8388608
	jmp	.LBB37_33
.LBB37_29:
	mov	r0, r4
	jmp	.LBB37_57
.LBB37_31:                              // %.preheader18.preheader
	mov	r5, 1
.LBB37_32:                              // %.preheader18
                                        // =>This Inner Loop Header: Depth=1
	mov	r0, t1
	mul	t1, 2
add	r5, -1
	jl	r0, 4194304, .LBB37_32
.LBB37_33:                              // %.loopexit19
	mul	t1, 128
	jg	r5, t2, .LBB37_37
// %bb.34:
	jne	r5, t2, .LBB37_35
// %bb.36:
	mov	r0, r1
add	r0, -2147483648
	mov	r2, t1
add	r2, -2147483648
	jle	r2, r0, .LBB37_35
.LBB37_37:
	mov	r7, 0
	mov	t0, t1
	mov	r2, t2
	mov	r0, r3
	jmp	.LBB37_38
.LBB37_35:
	mov	t0, r1
	mov	r7, r6
	mov	r2, r5
	mov	r6, 0
	mov	r1, t1
	mov	r5, t2
	mov	r0, r4
.LBB37_38:
	mov	t6, r5
	sub	t6, r2
	jl	t6, 64, .LBB37_40
// %bb.39:
	inline execute store success score r2 vm_regs unless score r6 vm_regs matches 0
	inline execute store success score r1 vm_regs unless score r1 vm_regs matches 0
	add	r1, r2
	inline execute store success score r1 vm_regs unless score r1 vm_regs matches 0
	mov	r6, 0
	jmp	.LBB37_47
.LBB37_40:
	mov	r2, 0
	jl	t6, 32, .LBB37_41
// %bb.42:
	inline execute store success score r2 vm_regs unless score r6 vm_regs matches 0
add	t6, -32
	mov	t1, 0
	jmp	.LBB37_43
.LBB37_41:
	mov	t1, r1
	mov	r1, r6
.LBB37_43:
sub	rsp, 1
	mov	[rsp], r0                       // 4-byte Spill
	mov	t5, t6
	div	t5, 4
	mov	t4, t6
	div	t4, 2
	mov	t3, t6
	div	t3, 8
	mov	r6, t6
	div	r6, 16
	mov	t2, t6
	rem	t2, 2
	jz	t6, .LBB37_44
// %bb.45:
	mov	r0, 32
	sub	r0, t6
	mov	t6, r0
	div	t6, 4
	rem	t6, 2
	mul	t6, 15
add	t6, 1
	mov	t7, r0
	div	t7, 2
	rem	t7, 2
	mul	t7, 3
add	t7, 1
	mul	t7, t6
	mov	t6, r0
	div	t6, 8
	rem	t6, 2
	mul	t6, 255
add	t6, 1
	mul	t6, t7
	mov	t7, r0
	div	t7, 16
	rem	t7, 2
	mul	t7, 65535
add	t7, 1
	mul	t7, t6
	rem	r0, 2
add	r0, 1
	mul	r0, t7
	mul	r0, r1
	inline execute store success score r0 vm_regs unless score r0 vm_regs matches 0
	mov	t6, r2
	mul	t6, r0
	add	r2, r0
	sub	r2, t6
	mov	r0, t1
	div	r0, 1073741824
	div	r0, 2
	mov	t6, 0
	sub	t6, r0
	mov	r0, t5
	rem	r0, 2
	mul	r0, 15
add	r0, 1
	mov	t7, t4
	rem	t7, 2
	mul	t7, 3
add	t7, 1
	mul	t7, r0
	mov	r0, t3
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mul	r0, t7
	mov	t7, r6
	rem	t7, 2
	mul	t7, 65535
add	t7, 1
	mul	t7, r0
	mov	r0, -2147483648
	div	r0, t7
	mov	rax, t2
add	rax, 1
	div	r0, rax
	mul	r0, t6
	mul	r0, 2
	mov	t6, t1
	div	t6, t7
	div	t6, rax
	sub	t6, r0
	mov	r0, t6
	jmp	.LBB37_46
.LBB37_44:
	mov	r0, t1
.LBB37_46:
	mov	t6, r1
	div	t6, 1073741824
	div	t6, 2
	sub	t1, t6
	rem	t5, 2
	mul	t5, 15
add	t5, 1
	rem	t4, 2
	mul	t4, 3
add	t4, 1
	mul	t4, t5
	rem	t3, 2
	mul	t3, 255
add	t3, 1
	mul	t3, t4
	rem	r6, 2
	mul	r6, 65535
add	r6, 1
	mul	r6, t3
	mov	t3, -2147483648
	div	t3, r6
add	t2, 1
	div	t3, t2
	mul	t3, t1
	mul	t3, 2
	div	r1, r6
	div	r1, t2
	sub	r1, t3
	mov	t4, r2
	mov	t5, r1
	call	__mcasm_and_255
	mov	r6, rax
	add	r1, r2
	sub	r1, r6
	mov	r6, r0
	mov	r0, [rsp]                       // 4-byte Reload
add	rsp, 1
.LBB37_47:
	jne	r4, r3, .LBB37_48
// %bb.53:
	add	r7, r1
	mov	r2, r7
add	r2, -2147483648
add	r1, -2147483648
	add	r6, t0
	inline execute store success score r2 vm_regs if score r2 vm_regs < r1 vm_regs
	mov	r1, r6
	add	r1, r2
	jle	r1, -1, .LBB37_55
// %bb.54:
	mov	r6, r7
	jmp	.LBB37_56
.LBB37_48:
	mov	r2, r1
add	r2, -2147483648
	mov	r3, r7
add	r3, -2147483648
	inline execute store success score r2 vm_regs if score r3 vm_regs < r2 vm_regs
	add	r6, r2
	jne	t0, r6, .LBB37_50
// %bb.49:
	mov	r2, 0
	je	r7, r1, .LBB37_78
.LBB37_50:
	sub	t0, r6
	mov	r2, t0
add	r2, -2147483648
	sub	r7, r1
	jg	r2, -1073741825, .LBB37_51
.LBB37_52:                              // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mul	t0, 2
	mov	r1, r7
	div	r1, 1073741824
	div	r1, 2
	sub	t0, r1
	mul	r7, 2
add	r5, -1
	jl	t0, 1073741824, .LBB37_52
.LBB37_51:
	mov	r1, t0
	mov	r6, r7
	jmp	.LBB37_56
.LBB37_55:
	mov	r2, r7
	div	r7, 2
	rem	r2, 2
	mov	r3, r7
	div	r3, 1073741824
	mul	r3, -2147483648
	sub	r7, r3
	mov	r6, r1
	mul	r6, -2147483648
	div	r1, 2
	add	r6, r7
	mov	r3, r1
	div	r3, 1073741824
	mul	r3, -2147483648
	sub	r1, r3
	mov	r3, r6
	rem	r3, 2
	mul	r3, r2
	add	r6, r2
add	r5, 1
	sub	r6, r3
.LBB37_56:                              // %.loopexit
	mov	t2, r5
.LBB37_57:                              // %.loopexit
	jle	t2, 0, .LBB37_59
// %bb.58:
	mov	r2, t2
	jmp	.LBB37_71
.LBB37_59:
	mov	r5, 1
	sub	r5, t2
	mov	r2, 1
	jl	r5, 64, .LBB37_65
// %bb.60:
	inline execute store success score r3 vm_regs unless score r6 vm_regs matches 0
	inline execute store success score r1 vm_regs unless score r1 vm_regs matches 0
	add	r1, r3
	inline execute store success score r4 vm_regs unless score r1 vm_regs matches 0
	mov	r1, 0
	mov	r3, 0
	jmp	.LBB37_61
.LBB37_65:
	mov	r2, 0
	jl	r5, 32, .LBB37_66
// %bb.67:
	inline execute store success score r3 vm_regs unless score r6 vm_regs matches 0
	mov	r4, 0
	je	t2, -31, .LBB37_70
// %bb.68:
	mov	r5, -31
	sub	r5, t2
	mov	r6, r1
	jmp	.LBB37_69
.LBB37_66:
	mov	r3, 0
	mov	r4, r1
.LBB37_69:
	mov	r1, 32
	sub	r1, r5
	mov	r7, r1
	div	r7, 4
	rem	r7, 2
	mul	r7, 15
add	r7, 1
	mov	t0, r1
	div	t0, 2
	rem	t0, 2
	mul	t0, 3
add	t0, 1
	mul	t0, r7
	mov	r7, r1
	div	r7, 8
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mul	r7, t0
	mov	t0, r1
	div	t0, 16
	rem	t0, 2
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	rem	r1, 2
add	r1, 1
	mul	r1, t0
	mul	r1, r6
	inline execute store success score r1 vm_regs unless score r1 vm_regs matches 0
	mov	r7, r3
	mul	r7, r1
	add	r3, r1
	sub	r3, r7
	mov	r1, r6
	div	r1, 1073741824
	div	r1, 2
	mov	r7, r4
	sub	r7, r1
	mov	r1, r5
	div	r1, 4
	rem	r1, 2
	mul	r1, 15
add	r1, 1
	mov	t0, r5
	div	t0, 2
	rem	t0, 2
	mul	t0, 3
add	t0, 1
	mul	t0, r1
	mov	r1, r5
	div	r1, 8
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mul	r1, t0
	mov	t0, r5
	div	t0, 16
	rem	t0, 2
	mul	t0, 65535
add	t0, 1
	mul	t0, r1
	mov	r1, -2147483648
	div	r1, t0
	rem	r5, 2
add	r5, 1
	div	r1, r5
	mul	r1, -2
	mul	r7, r1
	div	r6, t0
	div	r6, r5
	add	r6, r7
	mov	r7, r4
	div	r7, 1073741824
	div	r7, 2
	sub	r2, r7
	mul	r2, r1
	div	r4, t0
	div	r4, r5
	add	r4, r2
	mov	r1, r6
.LBB37_70:
	mov	t4, r3
	mov	t5, r1
	call	__mcasm_and_255
	mov	r2, rax
	add	r3, r1
	sub	r3, r2
	mov	r2, 1
	mov	r1, r4
	mov	r6, r3
.LBB37_71:
	mov	r5, r1
	div	r5, 128
	mov	r3, r5
	rem	r3, 33554432
	mov	r4, r1
	rem	r4, 64
	mov	t4, r6
	mov	t5, r4
	call	__mcasm_and_3
	mov	r7, rax
	add	r4, r6
	div	r1, 64
	rem	r1, 2
	mul	r1, 64
	sub	r4, r7
	jz	r1, .LBB37_73
// %bb.72:
	rem	r5, 2
	mul	r5, 128
	mov	r6, r4
	add	r6, r5
	div	r5, 128
	mov	r7, r4
	div	r7, 128
	rem	r7, 2
	mul	r7, r5
	mul	r7, 128
	sub	r6, r7
	inline execute store success score r5 vm_regs unless score r6 vm_regs matches 0
	add	r3, r5
.LBB37_73:
	jg	r2, 254, .LBB37_76
// %bb.74:
	inline execute store success score r4 vm_regs unless score r4 vm_regs matches 0
	inline execute store success score r1 vm_regs unless score r1 vm_regs matches 0
	jne	r2, 254, .LBB37_61
// %bb.75:
	jne	r3, 16777216, .LBB37_61
.LBB37_76:
	mov	r1, mcasm_static_65f94e8333e398b8ab4c2eb8b4427db0
	mov	r2, r0
	div	r2, 8388608
	rem	r2, 256
	mul	r2, 8388608
	sub	r0, r2
add	r0, 2139095040
	mov	[r1], 34
	jmp	.LBB37_77
.LBB37_61:
	jg	r3, 8388607, .LBB37_64
// %bb.62:
	mov	r5, r1
	add	r5, r4
	rem	r4, 16
	rem	r1, 16
	mul	r1, 16
	add	r1, r4
	inline execute store result storage std:vm bitand.idx int 1 run scoreboard players get r1 vm_regs
	inline function std:_internal/bit_and_nibble with storage std:vm bitand
	mov	r1, rax
	sub	r5, r1
	rem	r5, 2
	jz	r5, .LBB37_64
// %bb.63:
	mov	r1, mcasm_static_65f94e8333e398b8ab4c2eb8b4427db0
	mov	[r1], 34
.LBB37_64:
	mul	r2, 8388608
	add	r2, r3
add	r2, -8388608
	mov	t4, r2
	mov	t5, r0
	call	__mcasm_and_255
	mov	r1, rax
	add	r2, r0
	sub	r2, r1
	mov	rax, r2
	ret
// -- End function
// -- Begin function __mc_inverse_sine
__mc_inverse_sine:                      // @__mc_inverse_sine
// %bb.0:
	mov	rax, r0
	div	r0, 1073741824
	div	r0, 2
	mul	r0, -2147483648
	mov	r2, rax
	sub	r2, r0
	jl	r2, 2139095041, .LBB38_2
// %bb.1:
	mov	r0, rax
	div	r0, 4194304
	rem	r0, 2
	mul	r0, 4194304
	sub	rax, r0
add	rax, 4194304
	ret
.LBB38_2:
	jl	r2, 1065353217, .LBB38_4
// %bb.3:
	mov	r0, mcasm_static_65f94e8333e398b8ab4c2eb8b4427db0
	mov	[r0], 33
	mov	rax, 2143289344
	ret
.LBB38_4:
	jz	r2, .LBB38_8
// %bb.5:
	jne	r2, 1065353216, .LBB38_9
// %bb.6:
	jz	r1, .LBB38_21
// %bb.7:
	mov	r0, 0
	inline execute unless score rax vm_regs matches 0.. run scoreboard players set r0 vm_regs 1078530011
	mov	rax, r0
	ret
.LBB38_8:
	inline execute unless score r1 vm_regs matches 0 run scoreboard players set rax vm_regs 1070141403
	ret
.LBB38_9:
sub	rsp, 4
	mov	[rsp+3], x0                     // 4-byte Spill
	mov	[rsp+2], x1                     // 4-byte Spill
	mov	[rsp+1], x2                     // 4-byte Spill
	jg	r2, 1056964608, .LBB38_17
// %bb.10:
	jg	r2, 964689919, .LBB38_15
// %bb.11:
	jz	r1, .LBB38_25
// %bb.12:
	mov	r1, 859553070
	mov	r0, rax
	jmp	.LBB38_13
.LBB38_17:
	mov	[rsp], rax                      // 4-byte Spill
	mov	r0, 1065353216
	mov	x2, r1
	mov	r1, r2
	call	__subsf3
	mov	r1, 1056964608
	mov	r0, rax
	call	__mulsf3
	mov	x1, rax
	mov	r0, rax
	call	sqrtf
	mov	r0, rax
	mov	r1, rax
	call	__addsf3
	mov	r1, 1026354529
	mov	x0, rax
	mov	r0, x1
	call	__mulsf3
	mov	r1, 1019597103
	mov	r0, rax
	call	__addsf3
	mov	r0, rax
	mov	r1, x1
	call	__mulsf3
	mov	r1, 1027229234
	mov	r0, rax
	call	__addsf3
	mov	r0, rax
	mov	r1, x1
	call	__mulsf3
	mov	r1, 1033470119
	mov	r0, rax
	call	__addsf3
	mov	r0, rax
	mov	r1, x1
	call	__mulsf3
	mov	r1, 1042983653
	mov	r0, rax
	call	__addsf3
	mov	r0, x1
	mov	r1, rax
	call	__mulsf3
	mov	r0, rax
	mov	r1, x0
	call	__mulsf3
	jz	x2, .LBB38_20
// %bb.18:
	mov	r0, [rsp]                       // 4-byte Reload
	jg	r0, -1, .LBB38_24
// %bb.19:
	mov	r1, 867941678
	mov	r0, rax
	call	__addsf3
	mov	r0, x0
	mov	r1, rax
	call	__addsf3
	mov	r0, 1078530011
	jmp	.LBB38_14
.LBB38_21:
add	r0, 1070141403
	mov	rax, r0
	ret
.LBB38_15:
	mov	x1, rax
	mov	r0, rax
	mov	x2, r1
	mov	r1, rax
	call	__mulsf3
	mov	r1, 1026354529
	mov	x0, rax
	mov	r0, rax
	call	__mulsf3
	mov	r1, 1019597103
	mov	r0, rax
	call	__addsf3
	mov	r0, rax
	mov	r1, x0
	call	__mulsf3
	mov	r1, 1027229234
	mov	r0, rax
	call	__addsf3
	mov	r0, rax
	mov	r1, x0
	call	__mulsf3
	mov	r1, 1033470119
	mov	r0, rax
	call	__addsf3
	mov	r0, rax
	mov	r1, x0
	call	__mulsf3
	mov	r1, 1042983653
	mov	r0, rax
	call	__addsf3
	mov	r0, x0
	mov	r1, rax
	call	__mulsf3
	mov	x0, x1
	mov	r0, x1
	mov	r1, rax
	call	__mulsf3
	jz	x2, .LBB38_24
// %bb.16:
	mov	r1, 859553070
	mov	r0, rax
	call	__addsf3
	mov	r0, x0
	mov	r1, rax
.LBB38_13:
	call	__addsf3
	mov	r0, 1070141403
.LBB38_14:
	mov	r1, rax
	call	__subsf3
	jmp	.LBB38_25
.LBB38_24:
	mov	r0, x0
	mov	r1, rax
	call	__addsf3
	jmp	.LBB38_25
.LBB38_20:
	mov	r0, 1065353216
	mov	r1, x0
	mov	x0, rax
	call	__subsf3
	mov	r0, -1287930578
	mov	x1, rax
	mov	r1, x0
	call	__subsf3
	mov	r0, x1
	mov	r1, rax
	call	__addsf3
	mov	r1, 1058152374
	mov	r0, rax
	call	__addsf3
	mov	r1, rax
add	r1, -2147483648
	mov	r0, [rsp]                       // 4-byte Reload
	inline execute if score r0 vm_regs matches 0.. run scoreboard players operation r1 vm_regs = rax vm_regs
	mov	rax, r1
.LBB38_25:
	mov	x2, [rsp+1]                     // 4-byte Reload
	mov	x1, [rsp+2]                     // 4-byte Reload
	mov	x0, [rsp+3]                     // 4-byte Reload
add	rsp, 4
	ret
// -- End function
// -- Begin function asinf
asinf:                                  // @asinf
// %bb.0:
	mov	r1, 0
	call	__mc_inverse_sine
	ret
// -- End function
// -- Begin function acosf
acosf:                                  // @acosf
// %bb.0:
	mov	r1, 1
	call	__mc_inverse_sine
	ret
// -- End function
// -- Begin function __mc_atan_tail
__mc_atan_tail:                         // @__mc_atan_tail
// %bb.0:
sub	rsp, 3
	mov	[rsp+2], x0                     // 4-byte Spill
	mov	[rsp+1], x1                     // 4-byte Spill
	mov	[rsp], x2                       // 4-byte Spill
	mov	x0, r0
	mov	r1, r0
	call	__mulsf3
	mov	r1, -1118660719
	mov	x1, rax
	mov	r0, rax
	call	__mulsf3
	mov	r1, 1037053921
	mov	r0, rax
	call	__addsf3
	mov	r0, rax
	mov	r1, x1
	call	__mulsf3
	mov	r1, -1106171419
	mov	r0, rax
	call	__addsf3
	mov	r0, rax
	mov	r1, x1
	call	__mulsf3
	mov	r1, 1045216745
	mov	r0, rax
	call	__addsf3
	mov	r0, rax
	mov	r1, x1
	call	__mulsf3
	mov	r1, -1096111478
	mov	r0, rax
	call	__addsf3
	mov	x2, rax
	mov	r0, x0
	mov	r1, x1
	call	__mulsf3
	mov	r0, rax
	mov	r1, x2
	call	__mulsf3
	mov	x2, [rsp]                       // 4-byte Reload
	mov	x1, [rsp+1]                     // 4-byte Reload
	mov	x0, [rsp+2]                     // 4-byte Reload
add	rsp, 3
	ret
// -- End function
// -- Begin function atan2f
atan2f:                                 // @atan2f
// %bb.0:
sub	rsp, 5
	mov	[rsp+4], x0                     // 4-byte Spill
	mov	[rsp+3], x1                     // 4-byte Spill
	mov	[rsp+2], x2                     // 4-byte Spill
	mov	r3, r0
	div	r3, 1073741824
	div	r3, 2
	mul	r3, -2147483648
	mov	x0, r0
	sub	x0, r3
	jl	x0, 2139095041, .LBB42_2
// %bb.1:
	mov	r1, r0
	div	r1, 4194304
	rem	r1, 2
	mul	r1, 4194304
	sub	r0, r1
add	r0, 4194304
	mov	rax, r0
	jmp	.LBB42_31
.LBB42_2:
	mov	rax, r1
	div	r1, 1073741824
	div	r1, 2
	mul	r1, -2147483648
	mov	x1, rax
	sub	x1, r1
	jl	x1, 2139095041, .LBB42_4
// %bb.3:
	mov	r0, rax
	div	r0, 4194304
	rem	r0, 2
	mul	r0, 4194304
	sub	rax, r0
add	rax, 4194304
	jmp	.LBB42_31
.LBB42_4:
	jz	x0, .LBB42_9
// %bb.5:
	je	x0, 2139095040, .LBB42_7
// %bb.6:
	je	x1, 2139095040, .LBB42_9
.LBB42_7:
	mov	r4, x1
	sub	r4, x0
	jg	rax, -1, .LBB42_10
// %bb.8:
	jl	r4, 218103808, .LBB42_10
.LBB42_9:
	mov	r1, 0
	inline execute unless score rax vm_regs matches 0.. run scoreboard players set r1 vm_regs 1078530011
.LBB42_30:
	mov	rax, r1
add	rax, -2147483648
	inline execute if score r0 vm_regs matches 0.. run scoreboard players operation rax vm_regs = r1 vm_regs
.LBB42_31:
	mov	x2, [rsp+2]                     // 4-byte Reload
	mov	x1, [rsp+3]                     // 4-byte Reload
	mov	x0, [rsp+4]                     // 4-byte Reload
add	rsp, 5
	ret
.LBB42_10:
	jne	x1, x0, .LBB42_12
// %bb.11:
	mov	r1, 1061752795
	inline execute unless score rax vm_regs matches 0.. run scoreboard players set r1 vm_regs 1075235812
	jmp	.LBB42_30
.LBB42_12:
	mov	r1, 1070141403
	je	x0, 2139095040, .LBB42_30
// %bb.13:
	jz	x1, .LBB42_30
// %bb.14:
	jl	r4, -226492415, .LBB42_30
// %bb.15:
	jl	rax, 0, .LBB42_18
// %bb.16:
	jl	r4, 109051904, .LBB42_18
// %bb.17:
	mov	r1, rax
	call	__divsf3
	jmp	.LBB42_31
.LBB42_18:
	mov	[rsp], rax                      // 4-byte Spill
	mov	t4, x1
	mov	t5, x0
	call	__mcasm_and_255
	mov	r1, rax
	mov	r5, x1
	add	r5, x0
	sub	r5, r1
	mov	[rsp+1], r0                     // 4-byte Spill
	jg	r5, 16777215, .LBB42_20
// %bb.19:
	mov	r1, 1266679808
	mov	r0, x1
	call	__mulsf3
	mov	r1, 1266679808
	mov	x1, rax
	mov	r0, x0
	call	__mulsf3
	mov	x0, rax
	mov	r4, x1
	sub	r4, rax
.LBB42_20:
	jl	r4, 8388608, .LBB42_23
// %bb.21:
	mov	r0, x0
	mov	r1, x1
	call	__divsf3
	mov	x2, rax
	mov	r0, [rsp]                       // 4-byte Reload
	jle	r0, -1, .LBB42_22
// %bb.32:
	mov	r0, x2
	call	__mc_atan_tail
	mov	r0, x2
	mov	r1, rax
	call	__addsf3
	mov	r0, rax
add	rax, -2147483648
	mov	r1, [rsp+1]                     // 4-byte Reload
	inline execute if score r1 vm_regs matches 0.. run scoreboard players operation rax vm_regs = r0 vm_regs
	jmp	.LBB42_31
.LBB42_23:
	mov	r0, x0
	sub	r0, x1
	jl	r0, 8388608, .LBB42_25
// %bb.24:
	mov	r0, x1
	mov	r1, x0
	call	__divsf3
	mov	x2, rax
add	x2, -2147483648
	mov	r1, [rsp]                       // 4-byte Reload
	inline execute if score r1 vm_regs matches ..-1 run scoreboard players operation x2 vm_regs = rax vm_regs
	mov	x1, -1287930578
	mov	x0, 1070141403
	jmp	.LBB42_29
.LBB42_25:
	jg	x1, 2130706431, .LBB42_27
// %bb.26:
	jl	x0, 2130706432, .LBB42_28
.LBB42_27:
	mov	r1, 1056964608
	mov	r0, x1
	call	__mulsf3
	mov	r1, 1056964608
	mov	x1, rax
	mov	r0, x0
	call	__mulsf3
	mov	x0, rax
.LBB42_28:
	mov	r0, x0
	mov	r1, x1
	call	__subsf3
	mov	x2, rax
	mov	r0, x1
	mov	r1, x0
	call	__addsf3
	mov	r0, x2
	mov	r1, rax
	call	__divsf3
	mov	x2, rax
add	x2, -2147483648
	mov	x1, -1296319186
	mov	r1, [rsp]                       // 4-byte Reload
	inline execute unless score r1 vm_regs matches 0.. run scoreboard players set x1 vm_regs -1311973842
	mov	x0, 1061752795
	inline execute unless score r1 vm_regs matches 0.. run scoreboard players set x0 vm_regs 1075235812
	inline execute if score r1 vm_regs matches 0.. run scoreboard players operation x2 vm_regs = rax vm_regs
	jmp	.LBB42_29
.LBB42_22:
add	x2, -2147483648
	mov	x1, -1279541970
	mov	x0, 1078530011
.LBB42_29:
	mov	r0, x2
	call	__mc_atan_tail
	mov	r0, x1
	mov	r1, rax
	call	__addsf3
	mov	r0, x2
	mov	r1, rax
	call	__addsf3
	mov	r0, x0
	mov	r1, rax
	call	__addsf3
	mov	r1, rax
	mov	r0, [rsp+1]                     // 4-byte Reload
	jmp	.LBB42_30
// -- End function
// -- Begin function __mc_sqrtf_domain
__mc_sqrtf_domain:                      // @__mc_sqrtf_domain
// %bb.0:
	mov	r0, mcasm_static_65f94e8333e398b8ab4c2eb8b4427db0
	mov	rax, 2143289344
	mov	[r0], 33
	ret
// -- End function
// -- Begin function fabs
fabs:                                   // @fabs
// %bb.0:
sub	rsp, 2
	mov	[rsp+1], x0                     // 4-byte Spill
	mov	[rsp], x1                       // 4-byte Spill
	mov	r2, 0
	mov	r3, 0
	mov	x0, r1
	mov	x1, r0
	call	__ltdf2
	mov	t0, x0
add	t0, -2147483648
	inline execute if score rax vm_regs matches 0.. run scoreboard players operation t0 vm_regs = x0 vm_regs
	mov	rax, x1
	mov	x1, [rsp]                       // 4-byte Reload
	mov	x0, [rsp+1]                     // 4-byte Reload
add	rsp, 2
	ret
// -- End function
#ifndef __CLANG_MC_MC263
// -- Begin function fabsf
fabsf:                                  // @fabsf
// %bb.0:
	mov	rax, r0
	div	r0, 1073741824
	div	r0, 2
	mul	r0, -2147483648
	sub	rax, r0
	ret
// -- End function
#endif
// -- Begin function fabsl
fabsl:                                  // @fabsl
// %bb.0:
sub	rsp, 2
	mov	[rsp+1], x0                     // 4-byte Spill
	mov	[rsp], x1                       // 4-byte Spill
	mov	r2, 0
	mov	r3, 0
	mov	x0, r1
	mov	x1, r0
	call	__ltdf2
	mov	t0, x0
add	t0, -2147483648
	inline execute if score rax vm_regs matches 0.. run scoreboard players operation t0 vm_regs = x0 vm_regs
	mov	rax, x1
	mov	x1, [rsp]                       // 4-byte Reload
	mov	x0, [rsp+1]                     // 4-byte Reload
add	rsp, 2
	ret
// -- End function
// -- Begin function trunc
trunc:                                  // @trunc
// %bb.0:
	call	__fixdfsi
	mov	r0, rax
	call	__floatsidf
	ret
// -- End function
#ifndef __CLANG_MC_MC263
// -- Begin function truncf
truncf:                                 // @truncf
// %bb.0:
	call	__fixsfsi
	mov	r0, rax
	call	__floatsisf
	ret
// -- End function
#endif
// -- Begin function truncl
truncl:                                 // @truncl
// %bb.0:
	call	__fixdfsi
	mov	r0, rax
	call	__floatsidf
	ret
// -- End function
// -- Begin function floor
floor:                                  // @floor
// %bb.0:
sub	rsp, 3
	mov	[rsp+2], x0                     // 4-byte Spill
	mov	[rsp+1], x1                     // 4-byte Spill
	mov	[rsp], x2                       // 4-byte Spill
	mov	x0, r1
	mov	x1, r0
	call	__fixdfsi
	mov	x2, rax
	mov	r0, rax
	call	__floatsidf
	mov	r3, t0
	mov	r0, x1
	mov	r1, x0
	mov	r2, rax
	call	__ltdf2
	inline execute store success score r0 vm_regs unless score rax vm_regs matches 0..
	sub	x2, r0
	mov	r0, x2
	call	__floatsidf
	mov	x2, [rsp]                       // 4-byte Reload
	mov	x1, [rsp+1]                     // 4-byte Reload
	mov	x0, [rsp+2]                     // 4-byte Reload
add	rsp, 3
	ret
// -- End function
#ifndef __CLANG_MC_MC263
// -- Begin function floorf
floorf:                                 // @floorf
// %bb.0:
sub	rsp, 3
	mov	[rsp+2], x0                     // 4-byte Spill
	mov	[rsp+1], x1                     // 4-byte Spill
	mov	[rsp], x2                       // 4-byte Spill
	mov	x0, r0
	call	__extendsfdf2
	mov	x1, rax
	mov	x2, t0
	mov	r0, x0
	call	__fixsfsi
	mov	x0, rax
	mov	r0, rax
	call	__floatsidf
	mov	r3, t0
	mov	r0, x1
	mov	r1, x2
	mov	r2, rax
	call	__ltdf2
	inline execute store success score r0 vm_regs unless score rax vm_regs matches 0..
	sub	x0, r0
	mov	r0, x0
	call	__floatsisf
	mov	x2, [rsp]                       // 4-byte Reload
	mov	x1, [rsp+1]                     // 4-byte Reload
	mov	x0, [rsp+2]                     // 4-byte Reload
add	rsp, 3
	ret
// -- End function
#endif
// -- Begin function floorl
floorl:                                 // @floorl
// %bb.0:
sub	rsp, 3
	mov	[rsp+2], x0                     // 4-byte Spill
	mov	[rsp+1], x1                     // 4-byte Spill
	mov	[rsp], x2                       // 4-byte Spill
	mov	x0, r1
	mov	x1, r0
	call	__fixdfsi
	mov	x2, rax
	mov	r0, rax
	call	__floatsidf
	mov	r3, t0
	mov	r0, x1
	mov	r1, x0
	mov	r2, rax
	call	__ltdf2
	inline execute store success score r0 vm_regs unless score rax vm_regs matches 0..
	sub	x2, r0
	mov	r0, x2
	call	__floatsidf
	mov	x2, [rsp]                       // 4-byte Reload
	mov	x1, [rsp+1]                     // 4-byte Reload
	mov	x0, [rsp+2]                     // 4-byte Reload
add	rsp, 3
	ret
// -- End function
// -- Begin function ceil
ceil:                                   // @ceil
// %bb.0:
sub	rsp, 3
	mov	[rsp+2], x0                     // 4-byte Spill
	mov	[rsp+1], x1                     // 4-byte Spill
	mov	[rsp], x2                       // 4-byte Spill
	mov	x0, r1
	mov	x1, r0
	call	__fixdfsi
	mov	x2, rax
	mov	r0, rax
	call	__floatsidf
	mov	r3, t0
	mov	r0, x1
	mov	r1, x0
	mov	r2, rax
	call	__gtdf2
	inline execute store success score r0 vm_regs unless score rax vm_regs matches ..0
	add	r0, x2
	call	__floatsidf
	mov	x2, [rsp]                       // 4-byte Reload
	mov	x1, [rsp+1]                     // 4-byte Reload
	mov	x0, [rsp+2]                     // 4-byte Reload
add	rsp, 3
	ret
// -- End function
#ifndef __CLANG_MC_MC263
// -- Begin function ceilf
ceilf:                                  // @ceilf
// %bb.0:
sub	rsp, 3
	mov	[rsp+2], x0                     // 4-byte Spill
	mov	[rsp+1], x1                     // 4-byte Spill
	mov	[rsp], x2                       // 4-byte Spill
	mov	x0, r0
	call	__extendsfdf2
	mov	x1, rax
	mov	x2, t0
	mov	r0, x0
	call	__fixsfsi
	mov	x0, rax
	mov	r0, rax
	call	__floatsidf
	mov	r3, t0
	mov	r0, x1
	mov	r1, x2
	mov	r2, rax
	call	__gtdf2
	inline execute store success score r0 vm_regs unless score rax vm_regs matches ..0
	add	r0, x0
	call	__floatsisf
	mov	x2, [rsp]                       // 4-byte Reload
	mov	x1, [rsp+1]                     // 4-byte Reload
	mov	x0, [rsp+2]                     // 4-byte Reload
add	rsp, 3
	ret
// -- End function
#endif
// -- Begin function ceill
ceill:                                  // @ceill
// %bb.0:
sub	rsp, 3
	mov	[rsp+2], x0                     // 4-byte Spill
	mov	[rsp+1], x1                     // 4-byte Spill
	mov	[rsp], x2                       // 4-byte Spill
	mov	x0, r1
	mov	x1, r0
	call	__fixdfsi
	mov	x2, rax
	mov	r0, rax
	call	__floatsidf
	mov	r3, t0
	mov	r0, x1
	mov	r1, x0
	mov	r2, rax
	call	__gtdf2
	inline execute store success score r0 vm_regs unless score rax vm_regs matches ..0
	add	r0, x2
	call	__floatsidf
	mov	x2, [rsp]                       // 4-byte Reload
	mov	x1, [rsp+1]                     // 4-byte Reload
	mov	x0, [rsp+2]                     // 4-byte Reload
add	rsp, 3
	ret
// -- End function
// -- Begin function round
round:                                  // @round
// %bb.0:
sub	rsp, 3
	mov	[rsp+2], x0                     // 4-byte Spill
	mov	[rsp+1], x1                     // 4-byte Spill
	mov	[rsp], x2                       // 4-byte Spill
	mov	r2, 0
	mov	r3, 0
	mov	x0, r1
	mov	x1, r0
	call	__ltdf2
	mov	r2, 0
	jg	rax, -1, .LBB56_2
// %bb.1:
	mov	r3, -1075838976
	mov	r0, x1
	mov	r1, x0
	call	__adddf3
	mov	x0, rax
	mov	x1, t0
	mov	r0, rax
	mov	r1, t0
	call	__fixdfsi
	mov	x2, rax
	mov	r0, rax
	call	__floatsidf
	mov	r3, t0
	mov	r0, x0
	mov	r1, x1
	mov	r2, rax
	call	__gtdf2
	inline execute store success score r0 vm_regs unless score rax vm_regs matches ..0
	add	r0, x2
	jmp	.LBB56_3
.LBB56_2:
	mov	r3, 1071644672
	mov	r0, x1
	mov	r1, x0
	call	__adddf3
	mov	x0, rax
	mov	x1, t0
	mov	r0, rax
	mov	r1, t0
	call	__fixdfsi
	mov	x2, rax
	mov	r0, rax
	call	__floatsidf
	mov	r3, t0
	mov	r0, x0
	mov	r1, x1
	mov	r2, rax
	call	__ltdf2
	mov	r0, x2
	inline execute store success score r1 vm_regs unless score rax vm_regs matches 0..
	sub	r0, r1
.LBB56_3:
	call	__floatsidf
	mov	x2, [rsp]                       // 4-byte Reload
	mov	x1, [rsp+1]                     // 4-byte Reload
	mov	x0, [rsp+2]                     // 4-byte Reload
add	rsp, 3
	ret
// -- End function
#ifndef __CLANG_MC_MC263
// -- Begin function roundf
roundf:                                 // @roundf
// %bb.0:
sub	rsp, 3
	mov	[rsp+2], x0                     // 4-byte Spill
	mov	[rsp+1], x1                     // 4-byte Spill
	mov	[rsp], x2                       // 4-byte Spill
	mov	x2, r0
	call	__extendsfdf2
	mov	r1, 0
	mov	x1, rax
	mov	x0, t0
	mov	r0, x2
	call	__ltsf2
	mov	r2, 0
	jg	rax, -1, .LBB57_2
// %bb.1:
	mov	r3, -1075838976
	mov	r0, x1
	mov	r1, x0
	call	__adddf3
	mov	x0, rax
	mov	x1, t0
	mov	r0, rax
	mov	r1, t0
	call	__fixdfsi
	mov	x2, rax
	mov	r0, rax
	call	__floatsidf
	mov	r3, t0
	mov	r0, x0
	mov	r1, x1
	mov	r2, rax
	call	__gtdf2
	inline execute store success score r0 vm_regs unless score rax vm_regs matches ..0
	add	r0, x2
	jmp	.LBB57_3
.LBB57_2:
	mov	r3, 1071644672
	mov	r0, x1
	mov	r1, x0
	call	__adddf3
	mov	x0, rax
	mov	x1, t0
	mov	r0, rax
	mov	r1, t0
	call	__fixdfsi
	mov	x2, rax
	mov	r0, rax
	call	__floatsidf
	mov	r3, t0
	mov	r0, x0
	mov	r1, x1
	mov	r2, rax
	call	__ltdf2
	mov	r0, x2
	inline execute store success score r1 vm_regs unless score rax vm_regs matches 0..
	sub	r0, r1
.LBB57_3:
	call	__floatsisf
	mov	x2, [rsp]                       // 4-byte Reload
	mov	x1, [rsp+1]                     // 4-byte Reload
	mov	x0, [rsp+2]                     // 4-byte Reload
add	rsp, 3
	ret
// -- End function
#endif
// -- Begin function roundl
roundl:                                 // @roundl
// %bb.0:
sub	rsp, 3
	mov	[rsp+2], x0                     // 4-byte Spill
	mov	[rsp+1], x1                     // 4-byte Spill
	mov	[rsp], x2                       // 4-byte Spill
	mov	r2, 0
	mov	r3, 0
	mov	x0, r1
	mov	x1, r0
	call	__ltdf2
	mov	r2, 0
	jg	rax, -1, .LBB58_2
// %bb.1:
	mov	r3, -1075838976
	mov	r0, x1
	mov	r1, x0
	call	__adddf3
	mov	x0, rax
	mov	x1, t0
	mov	r0, rax
	mov	r1, t0
	call	__fixdfsi
	mov	x2, rax
	mov	r0, rax
	call	__floatsidf
	mov	r3, t0
	mov	r0, x0
	mov	r1, x1
	mov	r2, rax
	call	__gtdf2
	inline execute store success score r0 vm_regs unless score rax vm_regs matches ..0
	add	r0, x2
	jmp	.LBB58_3
.LBB58_2:
	mov	r3, 1071644672
	mov	r0, x1
	mov	r1, x0
	call	__adddf3
	mov	x0, rax
	mov	x1, t0
	mov	r0, rax
	mov	r1, t0
	call	__fixdfsi
	mov	x2, rax
	mov	r0, rax
	call	__floatsidf
	mov	r3, t0
	mov	r0, x0
	mov	r1, x1
	mov	r2, rax
	call	__ltdf2
	mov	r0, x2
	inline execute store success score r1 vm_regs unless score rax vm_regs matches 0..
	sub	r0, r1
.LBB58_3:
	call	__floatsidf
	mov	x2, [rsp]                       // 4-byte Reload
	mov	x1, [rsp+1]                     // 4-byte Reload
	mov	x0, [rsp+2]                     // 4-byte Reload
add	rsp, 3
	ret
// -- End function
// -- Begin function sqrtl
sqrtl:                                  // @sqrtl
// %bb.0:
	jmp	sqrt
// -- End function
// -- Begin function sin
sin:                                    // @sin
// %bb.0:
sub	rsp, 8
	mov	[rsp+7], x0                     // 4-byte Spill
	mov	[rsp+6], x1                     // 4-byte Spill
	mov	[rsp+5], x2                     // 4-byte Spill
	mov	[rsp+4], x3                     // 4-byte Spill
	mov	[rsp+3], x4                     // 4-byte Spill
	mov	[rsp+2], x5                     // 4-byte Spill
	mov	[rsp+1], x6                     // 4-byte Spill
	mov	[rsp], x7                       // 4-byte Spill
	mov	x0, r1
	div	r1, 1073741824
	div	r1, 2
	mul	r1, -2147483648
	mov	r2, x0
	sub	r2, r1
	jl	r2, 2146435072, .LBB60_2
// %bb.1:
	mov	r0, mcasm_static_65f94e8333e398b8ab4c2eb8b4427db0
	mov	[r0], 33
	mov	t0, 2146959360
	mov	rax, 0
	jmp	.LBB60_6
.LBB60_2:
	mov	x1, r0
	mov	r2, 1413754136
	mov	r3, 1074340347
	mov	r1, x0
	call	__gtdf2
	jl	rax, 1, .LBB60_3
.LBB60_7:                               // %.preheader5
                                        // =>This Inner Loop Header: Depth=1
	mov	r2, 1413754136
	mov	r3, -1072094725
	mov	r0, x1
	mov	r1, x0
	call	__adddf3
	mov	r2, 1413754136
	mov	r3, 1074340347
	mov	x1, rax
	mov	x0, t0
	mov	r0, rax
	mov	r1, t0
	call	__gtdf2
	jg	rax, 0, .LBB60_7
.LBB60_3:                               // %.loopexit6
	mov	r2, 1413754136
	mov	r3, -1073143301
	mov	r0, x1
	mov	r1, x0
	call	__ltdf2
	jg	rax, -1, .LBB60_5
.LBB60_4:                               // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r2, 1413754136
	mov	r3, 1075388923
	mov	r0, x1
	mov	r1, x0
	call	__adddf3
	mov	r2, 1413754136
	mov	r3, -1073143301
	mov	x1, rax
	mov	x0, t0
	mov	r0, rax
	mov	r1, t0
	call	__ltdf2
	jl	rax, 0, .LBB60_4
.LBB60_5:                               // %.loopexit
	mov	r0, x1
	mov	r1, x0
	mov	r2, x1
	mov	r3, x0
	call	__muldf3
	mov	r2, 0
	mov	r3, -1072168960
	mov	x2, rax
	mov	x3, t0
	mov	r0, rax
	mov	r1, t0
	call	__divdf3
	mov	r2, 0
	mov	r3, 1072693248
	mov	r1, t0
	mov	r0, rax
	call	__adddf3
	mov	x4, rax
	mov	x5, t0
	mov	r0, x2
	mov	r1, x3
	mov	r2, x2
	mov	r3, x3
	call	__muldf3
	mov	r2, 0
	mov	r3, 1079902208
	mov	x6, rax
	mov	x7, t0
	mov	r0, rax
	mov	r1, t0
	call	__divdf3
	mov	r3, t0
	mov	r0, x4
	mov	r1, x5
	mov	r2, rax
	call	__adddf3
	mov	x4, rax
	mov	x5, t0
	mov	r0, x2
	mov	r1, x3
	mov	r2, x6
	mov	r3, x7
	call	__muldf3
	mov	r2, 0
	mov	r3, -1061965824
	mov	x6, rax
	mov	x7, t0
	mov	r0, rax
	mov	r1, t0
	call	__divdf3
	mov	r3, t0
	mov	r0, x4
	mov	r1, x5
	mov	r2, rax
	call	__adddf3
	mov	x4, rax
	mov	x5, t0
	mov	r0, x2
	mov	r1, x3
	mov	r2, x6
	mov	r3, x7
	call	__muldf3
	mov	r2, 0
	mov	r3, 1091970560
	mov	r1, t0
	mov	r0, rax
	call	__divdf3
	mov	r3, t0
	mov	r0, x4
	mov	r1, x5
	mov	r2, rax
	call	__adddf3
	mov	r3, t0
	mov	r0, x1
	mov	r1, x0
	mov	r2, rax
	call	__muldf3
.LBB60_6:
	mov	x7, [rsp]                       // 4-byte Reload
	mov	x6, [rsp+1]                     // 4-byte Reload
	mov	x5, [rsp+2]                     // 4-byte Reload
	mov	x4, [rsp+3]                     // 4-byte Reload
	mov	x3, [rsp+4]                     // 4-byte Reload
	mov	x2, [rsp+5]                     // 4-byte Reload
	mov	x1, [rsp+6]                     // 4-byte Reload
	mov	x0, [rsp+7]                     // 4-byte Reload
add	rsp, 8
	ret
// -- End function
#ifndef __CLANG_MC_MC263
// -- Begin function sinf
sinf:                                   // @sinf
// %bb.0:
	call	__extendsfdf2
	mov	r1, t0
	mov	r0, rax
	call	sin
	mov	r1, t0
	mov	r0, rax
	call	__truncdfsf2
	ret
// -- End function
#endif
// -- Begin function sinl
sinl:                                   // @sinl
// %bb.0:
	jmp	sin
// -- End function
// -- Begin function cos
cos:                                    // @cos
// %bb.0:
sub	rsp, 6
	mov	[rsp+5], x0                     // 4-byte Spill
	mov	[rsp+4], x1                     // 4-byte Spill
	mov	[rsp+3], x2                     // 4-byte Spill
	mov	[rsp+2], x3                     // 4-byte Spill
	mov	[rsp+1], x4                     // 4-byte Spill
	mov	[rsp], x5                       // 4-byte Spill
	mov	x0, r1
	div	r1, 1073741824
	div	r1, 2
	mul	r1, -2147483648
	mov	r2, x0
	sub	r2, r1
	jl	r2, 2146435072, .LBB63_2
// %bb.1:
	mov	r0, mcasm_static_65f94e8333e398b8ab4c2eb8b4427db0
	mov	[r0], 33
	mov	t0, 2146959360
	mov	rax, 0
	jmp	.LBB63_6
.LBB63_2:
	mov	x1, r0
	mov	r2, 1413754136
	mov	r3, 1074340347
	mov	r1, x0
	call	__gtdf2
	jl	rax, 1, .LBB63_3
.LBB63_7:                               // %.preheader5
                                        // =>This Inner Loop Header: Depth=1
	mov	r2, 1413754136
	mov	r3, -1072094725
	mov	r0, x1
	mov	r1, x0
	call	__adddf3
	mov	r2, 1413754136
	mov	r3, 1074340347
	mov	x1, rax
	mov	x0, t0
	mov	r0, rax
	mov	r1, t0
	call	__gtdf2
	jg	rax, 0, .LBB63_7
.LBB63_3:                               // %.loopexit6
	mov	r2, 1413754136
	mov	r3, -1073143301
	mov	r0, x1
	mov	r1, x0
	call	__ltdf2
	jg	rax, -1, .LBB63_5
.LBB63_4:                               // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r2, 1413754136
	mov	r3, 1075388923
	mov	r0, x1
	mov	r1, x0
	call	__adddf3
	mov	r2, 1413754136
	mov	r3, -1073143301
	mov	x1, rax
	mov	x0, t0
	mov	r0, rax
	mov	r1, t0
	call	__ltdf2
	jl	rax, 0, .LBB63_4
.LBB63_5:                               // %.loopexit
	mov	r0, x1
	mov	r1, x0
	mov	r2, x1
	mov	r3, x0
	call	__muldf3
	mov	r2, 0
	mov	r3, -1075838976
	mov	x0, rax
	mov	x1, t0
	mov	r0, rax
	mov	r1, t0
	call	__muldf3
	mov	r2, 0
	mov	r3, 1072693248
	mov	r1, t0
	mov	r0, rax
	call	__adddf3
	mov	x2, rax
	mov	x3, t0
	mov	r0, x0
	mov	r1, x1
	mov	r2, x0
	mov	r3, x1
	call	__muldf3
	mov	r2, 0
	mov	r3, 1077411840
	mov	x4, rax
	mov	x5, t0
	mov	r0, rax
	mov	r1, t0
	call	__divdf3
	mov	r3, t0
	mov	r0, x2
	mov	r1, x3
	mov	r2, rax
	call	__adddf3
	mov	x2, rax
	mov	x3, t0
	mov	r0, x0
	mov	r1, x1
	mov	r2, x4
	mov	r3, x5
	call	__muldf3
	mov	r2, 0
	mov	r3, -1064927232
	mov	x4, rax
	mov	x5, t0
	mov	r0, rax
	mov	r1, t0
	call	__divdf3
	mov	r3, t0
	mov	r0, x2
	mov	r1, x3
	mov	r2, rax
	call	__adddf3
	mov	x2, rax
	mov	x3, t0
	mov	r0, x0
	mov	r1, x1
	mov	r2, x4
	mov	r3, x5
	call	__muldf3
	mov	r2, 0
	mov	r3, 1088663552
	mov	r1, t0
	mov	r0, rax
	call	__divdf3
	mov	r3, t0
	mov	r0, x2
	mov	r1, x3
	mov	r2, rax
	call	__adddf3
.LBB63_6:
	mov	x5, [rsp]                       // 4-byte Reload
	mov	x4, [rsp+1]                     // 4-byte Reload
	mov	x3, [rsp+2]                     // 4-byte Reload
	mov	x2, [rsp+3]                     // 4-byte Reload
	mov	x1, [rsp+4]                     // 4-byte Reload
	mov	x0, [rsp+5]                     // 4-byte Reload
add	rsp, 6
	ret
// -- End function
#ifndef __CLANG_MC_MC263
// -- Begin function cosf
cosf:                                   // @cosf
// %bb.0:
	call	__extendsfdf2
	mov	r1, t0
	mov	r0, rax
	call	cos
	mov	r1, t0
	mov	r0, rax
	call	__truncdfsf2
	ret
// -- End function
#endif
// -- Begin function cosl
cosl:                                   // @cosl
// %bb.0:
	jmp	cos
// -- End function
// -- Begin function tan
tan:                                    // @tan
// %bb.0:
sub	rsp, 4
	mov	[rsp+3], x0                     // 4-byte Spill
	mov	[rsp+2], x1                     // 4-byte Spill
	mov	[rsp+1], x2                     // 4-byte Spill
	mov	[rsp], x3                       // 4-byte Spill
	mov	x0, r1
	mov	x1, r0
	call	cos
	mov	x2, rax
	mov	x3, t0
	mov	r2, 0
	mov	r3, 0
	mov	r0, rax
	mov	r1, t0
	call	__nedf2
	jnz	rax, .LBB66_2
// %bb.1:
	mov	r0, mcasm_static_65f94e8333e398b8ab4c2eb8b4427db0
	mov	r2, 0
	mov	r3, 0
	mov	[r0], 34
	mov	r0, x1
	mov	r1, x0
	call	__ltdf2
	mov	t0, 2146435072
	inline execute unless score rax vm_regs matches 0.. run scoreboard players set t0 vm_regs -1048576
	mov	rax, 0
	jmp	.LBB66_3
.LBB66_2:
	mov	r0, x1
	mov	r1, x0
	call	sin
	mov	r1, t0
	mov	r0, rax
	mov	r2, x2
	mov	r3, x3
	call	__divdf3
.LBB66_3:
	mov	x3, [rsp]                       // 4-byte Reload
	mov	x2, [rsp+1]                     // 4-byte Reload
	mov	x1, [rsp+2]                     // 4-byte Reload
	mov	x0, [rsp+3]                     // 4-byte Reload
add	rsp, 4
	ret
// -- End function
#ifndef __CLANG_MC_MC263
// -- Begin function tanf
tanf:                                   // @tanf
// %bb.0:
sub	rsp, 5
	mov	[rsp+4], x0                     // 4-byte Spill
	mov	[rsp+3], x1                     // 4-byte Spill
	mov	[rsp+2], x2                     // 4-byte Spill
	mov	[rsp+1], x3                     // 4-byte Spill
	mov	[rsp], x4                       // 4-byte Spill
	mov	x0, r0
	call	__extendsfdf2
	mov	x3, rax
	mov	x4, t0
	mov	r0, rax
	mov	r1, t0
	call	cos
	mov	x1, rax
	mov	x2, t0
	mov	r2, 0
	mov	r3, 0
	mov	r0, rax
	mov	r1, t0
	call	__nedf2
	jnz	rax, .LBB67_2
// %bb.1:
	mov	r0, mcasm_static_65f94e8333e398b8ab4c2eb8b4427db0
	mov	r1, 0
	mov	[r0], 34
	mov	r0, x0
	call	__ltsf2
	mov	r1, 2146435072
	inline execute unless score rax vm_regs matches 0.. run scoreboard players set r1 vm_regs -1048576
	mov	r0, 0
	jmp	.LBB67_3
.LBB67_2:
	mov	r0, x3
	mov	r1, x4
	call	sin
	mov	r1, t0
	mov	r0, rax
	mov	r2, x1
	mov	r3, x2
	call	__divdf3
	mov	r0, rax
	mov	r1, t0
.LBB67_3:
	call	__truncdfsf2
	mov	x4, [rsp]                       // 4-byte Reload
	mov	x3, [rsp+1]                     // 4-byte Reload
	mov	x2, [rsp+2]                     // 4-byte Reload
	mov	x1, [rsp+3]                     // 4-byte Reload
	mov	x0, [rsp+4]                     // 4-byte Reload
add	rsp, 5
	ret
// -- End function
#endif
// -- Begin function tanl
tanl:                                   // @tanl
// %bb.0:
sub	rsp, 4
	mov	[rsp+3], x0                     // 4-byte Spill
	mov	[rsp+2], x1                     // 4-byte Spill
	mov	[rsp+1], x2                     // 4-byte Spill
	mov	[rsp], x3                       // 4-byte Spill
	mov	x0, r1
	mov	x1, r0
	call	cos
	mov	x2, rax
	mov	x3, t0
	mov	r2, 0
	mov	r3, 0
	mov	r0, rax
	mov	r1, t0
	call	__nedf2
	jnz	rax, .LBB68_2
// %bb.1:
	mov	r0, mcasm_static_65f94e8333e398b8ab4c2eb8b4427db0
	mov	r2, 0
	mov	r3, 0
	mov	[r0], 34
	mov	r0, x1
	mov	r1, x0
	call	__ltdf2
	mov	t0, 2146435072
	inline execute unless score rax vm_regs matches 0.. run scoreboard players set t0 vm_regs -1048576
	mov	rax, 0
	jmp	.LBB68_3
.LBB68_2:
	mov	r0, x1
	mov	r1, x0
	call	sin
	mov	r1, t0
	mov	r0, rax
	mov	r2, x2
	mov	r3, x3
	call	__divdf3
.LBB68_3:
	mov	x3, [rsp]                       // 4-byte Reload
	mov	x2, [rsp+1]                     // 4-byte Reload
	mov	x1, [rsp+2]                     // 4-byte Reload
	mov	x0, [rsp+3]                     // 4-byte Reload
add	rsp, 4
	ret
// -- End function
// -- Begin function exp
exp:                                    // @exp
// %bb.0:
sub	rsp, 7
	mov	[rsp+6], x0                     // 4-byte Spill
	mov	[rsp+5], x1                     // 4-byte Spill
	mov	[rsp+4], x2                     // 4-byte Spill
	mov	[rsp+3], x3                     // 4-byte Spill
	mov	[rsp+2], x4                     // 4-byte Spill
	mov	[rsp+1], x5                     // 4-byte Spill
	mov	[rsp], x6                       // 4-byte Spill
	mov	x0, r1
	mov	x1, r0
	mov	r2, 0
	mov	r3, 1082533888
	mov	x2, 0
	call	__gtdf2
	jl	rax, 1, .LBB69_2
// %bb.1:
	mov	r0, mcasm_static_65f94e8333e398b8ab4c2eb8b4427db0
	mov	[r0], 34
	mov	x2, 2146435072
	mov	x3, 0
	jmp	.LBB69_5
.LBB69_2:
	mov	r2, 0
	mov	r3, -1064876032
	mov	r0, x1
	mov	r1, x0
	call	__ltdf2
	mov	x3, 0
	jl	rax, 0, .LBB69_5
// %bb.3:                               // %.preheader.preheader
	mov	x2, 1072693248
	mov	x4, 1
	mov	x5, 0
	mov	x6, 1072693248
.LBB69_4:                               // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r0, x4
	call	__floatunsidf
	mov	r3, t0
	mov	r0, x1
	mov	r1, x0
	mov	r2, rax
	call	__divdf3
	mov	r3, t0
	mov	r0, x5
	mov	r1, x6
	mov	r2, rax
	call	__muldf3
	mov	x5, rax
	mov	x6, t0
	mov	r0, x3
	mov	r1, x2
	mov	r2, rax
	mov	r3, t0
	call	__adddf3
add	x4, 1
	mov	x3, rax
	mov	x2, t0
	jne	x4, 40, .LBB69_4
.LBB69_5:                               // %.loopexit
	mov	rax, x3
	mov	t0, x2
	mov	x6, [rsp]                       // 4-byte Reload
	mov	x5, [rsp+1]                     // 4-byte Reload
	mov	x4, [rsp+2]                     // 4-byte Reload
	mov	x3, [rsp+3]                     // 4-byte Reload
	mov	x2, [rsp+4]                     // 4-byte Reload
	mov	x1, [rsp+5]                     // 4-byte Reload
	mov	x0, [rsp+6]                     // 4-byte Reload
add	rsp, 7
	ret
// -- End function
#ifndef __CLANG_MC_MC263
// -- Begin function expf
expf:                                   // @expf
// %bb.0:
sub	rsp, 7
	mov	[rsp+6], x0                     // 4-byte Spill
	mov	[rsp+5], x1                     // 4-byte Spill
	mov	[rsp+4], x2                     // 4-byte Spill
	mov	[rsp+3], x3                     // 4-byte Spill
	mov	[rsp+2], x4                     // 4-byte Spill
	mov	[rsp+1], x5                     // 4-byte Spill
	mov	[rsp], x6                       // 4-byte Spill
	mov	x2, r0
	call	__extendsfdf2
	mov	r1, 1144078336
	mov	x0, rax
	mov	x1, t0
	mov	r0, x2
	call	__gtsf2
	jl	rax, 1, .LBB70_2
// %bb.1:
	mov	r0, mcasm_static_65f94e8333e398b8ab4c2eb8b4427db0
	mov	[r0], 34
	mov	rax, 2139095040
	jmp	.LBB70_6
.LBB70_2:
	mov	r1, -1002815488
	mov	r0, x2
	call	__ltsf2
	mov	r0, rax
	mov	rax, 0
	jl	r0, 0, .LBB70_6
// %bb.3:                               // %.preheader.preheader
	mov	x3, 1072693248
	mov	x4, 0
	mov	x2, 1
	mov	x5, 0
	mov	x6, 1072693248
.LBB70_4:                               // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r0, x2
	call	__floatunsidf
	mov	r3, t0
	mov	r0, x0
	mov	r1, x1
	mov	r2, rax
	call	__divdf3
	mov	r3, t0
	mov	r0, x5
	mov	r1, x6
	mov	r2, rax
	call	__muldf3
	mov	x5, rax
	mov	x6, t0
	mov	r0, x4
	mov	r1, x3
	mov	r2, rax
	mov	r3, t0
	call	__adddf3
add	x2, 1
	mov	x4, rax
	mov	x3, t0
	jne	x2, 40, .LBB70_4
// %bb.5:
	mov	r0, x4
	mov	r1, x3
	call	__truncdfsf2
.LBB70_6:
	mov	x6, [rsp]                       // 4-byte Reload
	mov	x5, [rsp+1]                     // 4-byte Reload
	mov	x4, [rsp+2]                     // 4-byte Reload
	mov	x3, [rsp+3]                     // 4-byte Reload
	mov	x2, [rsp+4]                     // 4-byte Reload
	mov	x1, [rsp+5]                     // 4-byte Reload
	mov	x0, [rsp+6]                     // 4-byte Reload
add	rsp, 7
	ret
// -- End function
#endif
// -- Begin function expl
expl:                                   // @expl
// %bb.0:
sub	rsp, 7
	mov	[rsp+6], x0                     // 4-byte Spill
	mov	[rsp+5], x1                     // 4-byte Spill
	mov	[rsp+4], x2                     // 4-byte Spill
	mov	[rsp+3], x3                     // 4-byte Spill
	mov	[rsp+2], x4                     // 4-byte Spill
	mov	[rsp+1], x5                     // 4-byte Spill
	mov	[rsp], x6                       // 4-byte Spill
	mov	x0, r1
	mov	x1, r0
	mov	r2, 0
	mov	r3, 1082533888
	mov	x2, 0
	call	__gtdf2
	jl	rax, 1, .LBB71_2
// %bb.1:
	mov	r0, mcasm_static_65f94e8333e398b8ab4c2eb8b4427db0
	mov	[r0], 34
	mov	x2, 2146435072
	mov	x3, 0
	jmp	.LBB71_5
.LBB71_2:
	mov	r2, 0
	mov	r3, -1064876032
	mov	r0, x1
	mov	r1, x0
	call	__ltdf2
	mov	x3, 0
	jl	rax, 0, .LBB71_5
// %bb.3:                               // %.preheader.preheader
	mov	x2, 1072693248
	mov	x4, 1
	mov	x5, 0
	mov	x6, 1072693248
.LBB71_4:                               // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r0, x4
	call	__floatunsidf
	mov	r3, t0
	mov	r0, x1
	mov	r1, x0
	mov	r2, rax
	call	__divdf3
	mov	r3, t0
	mov	r0, x5
	mov	r1, x6
	mov	r2, rax
	call	__muldf3
	mov	x5, rax
	mov	x6, t0
	mov	r0, x3
	mov	r1, x2
	mov	r2, rax
	mov	r3, t0
	call	__adddf3
add	x4, 1
	mov	x3, rax
	mov	x2, t0
	jne	x4, 40, .LBB71_4
.LBB71_5:                               // %.loopexit
	mov	rax, x3
	mov	t0, x2
	mov	x6, [rsp]                       // 4-byte Reload
	mov	x5, [rsp+1]                     // 4-byte Reload
	mov	x4, [rsp+2]                     // 4-byte Reload
	mov	x3, [rsp+3]                     // 4-byte Reload
	mov	x2, [rsp+4]                     // 4-byte Reload
	mov	x1, [rsp+5]                     // 4-byte Reload
	mov	x0, [rsp+6]                     // 4-byte Reload
add	rsp, 7
	ret
// -- End function
// -- Begin function log
log:                                    // @log
// %bb.0:
sub	rsp, 7
	mov	[rsp+6], x0                     // 4-byte Spill
	mov	[rsp+5], x1                     // 4-byte Spill
	mov	[rsp+4], x2                     // 4-byte Spill
	mov	[rsp+3], x3                     // 4-byte Spill
	mov	[rsp+2], x4                     // 4-byte Spill
	mov	[rsp+1], x5                     // 4-byte Spill
	mov	[rsp], x6                       // 4-byte Spill
	mov	x1, r1
	mov	x2, r0
	mov	r2, 0
	mov	r3, 0
	mov	x0, 0
	call	__ltdf2
	jg	rax, -1, .LBB72_2
// %bb.1:
	mov	r0, mcasm_static_65f94e8333e398b8ab4c2eb8b4427db0
	mov	[r0], 33
	mov	x1, 2146959360
	jmp	.LBB72_10
.LBB72_2:
	mov	r2, 0
	mov	r3, 0
	mov	r0, x2
	mov	r1, x1
	call	__nedf2
	jnz	rax, .LBB72_4
// %bb.3:
	mov	r0, mcasm_static_65f94e8333e398b8ab4c2eb8b4427db0
	mov	[r0], 34
	mov	x1, -1048576
	jmp	.LBB72_10
.LBB72_4:
	mov	r0, x1
	div	r0, 1073741824
	div	r0, 2
	mul	r0, -2147483648
	mov	r1, x1
	sub	r1, r0
	jle	r1, 2146435071, .LBB72_6
// %bb.5:
	mov	x0, x2
	jmp	.LBB72_10
.LBB72_6:
	mov	r2, 0
	mov	r3, 1073741824
	mov	r0, x2
	mov	r1, x1
	call	__gtdf2
	jl	rax, 1, .LBB72_7
.LBB72_11:                              // %.preheader4
                                        // =>This Inner Loop Header: Depth=1
	mov	r2, 0
	mov	r3, 1071644672
	mov	r0, x2
	mov	r1, x1
	call	__muldf3
	mov	x2, rax
	mov	x1, t0
	mov	r2, 0
	mov	r3, 1073741824
add	x0, 1
	mov	r0, rax
	mov	r1, t0
	call	__gtdf2
	jg	rax, 0, .LBB72_11
.LBB72_7:                               // %.loopexit5
	mov	r2, 0
	mov	r3, 1071644672
	mov	r0, x2
	mov	r1, x1
	call	__ltdf2
	jg	rax, -1, .LBB72_9
.LBB72_8:                               // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r0, x2
	mov	r1, x1
	mov	r2, x2
	mov	r3, x1
	call	__adddf3
	mov	x2, rax
	mov	x1, t0
	mov	r2, 0
	mov	r3, 1071644672
add	x0, -1
	mov	r0, rax
	mov	r1, t0
	call	__ltdf2
	jl	rax, 0, .LBB72_8
.LBB72_9:                               // %.loopexit
	mov	r2, 0
	mov	r3, -1074790400
	mov	r0, x2
	mov	r1, x1
	call	__adddf3
	mov	r2, 0
	mov	r3, 1072693248
	mov	x3, rax
	mov	x4, t0
	mov	r0, x2
	mov	r1, x1
	call	__adddf3
	mov	r3, t0
	mov	r0, x3
	mov	r1, x4
	mov	r2, rax
	call	__divdf3
	mov	x3, rax
	mov	x4, t0
	mov	r0, rax
	mov	r1, t0
	mov	r2, rax
	mov	r3, t0
	call	__muldf3
	mov	r2, 0
	mov	r3, 0
	mov	x1, rax
	mov	x2, t0
	mov	r0, x3
	mov	r1, x4
	call	__adddf3
	mov	x5, rax
	mov	x6, t0
	mov	r0, x3
	mov	r1, x4
	mov	r2, x1
	mov	r3, x2
	call	__muldf3
	mov	r2, 0
	mov	r3, 1074266112
	mov	x3, rax
	mov	x4, t0
	mov	r0, rax
	mov	r1, t0
	call	__divdf3
	mov	r3, t0
	mov	r0, x5
	mov	r1, x6
	mov	r2, rax
	call	__adddf3
	mov	x5, rax
	mov	x6, t0
	mov	r0, x1
	mov	r1, x2
	mov	r2, x3
	mov	r3, x4
	call	__muldf3
	mov	r2, 0
	mov	r3, 1075052544
	mov	x3, rax
	mov	x4, t0
	mov	r0, rax
	mov	r1, t0
	call	__divdf3
	mov	r3, t0
	mov	r0, x5
	mov	r1, x6
	mov	r2, rax
	call	__adddf3
	mov	x5, rax
	mov	x6, t0
	mov	r0, x1
	mov	r1, x2
	mov	r2, x3
	mov	r3, x4
	call	__muldf3
	mov	r2, 0
	mov	r3, 1075576832
	mov	x3, rax
	mov	x4, t0
	mov	r0, rax
	mov	r1, t0
	call	__divdf3
	mov	r3, t0
	mov	r0, x5
	mov	r1, x6
	mov	r2, rax
	call	__adddf3
	mov	x5, rax
	mov	x6, t0
	mov	r0, x1
	mov	r1, x2
	mov	r2, x3
	mov	r3, x4
	call	__muldf3
	mov	r2, 0
	mov	r3, 1075970048
	mov	x3, rax
	mov	x4, t0
	mov	r0, rax
	mov	r1, t0
	call	__divdf3
	mov	r3, t0
	mov	r0, x5
	mov	r1, x6
	mov	r2, rax
	call	__adddf3
	mov	x5, rax
	mov	x6, t0
	mov	r0, x1
	mov	r1, x2
	mov	r2, x3
	mov	r3, x4
	call	__muldf3
	mov	r2, 0
	mov	r3, 1076232192
	mov	x3, rax
	mov	x4, t0
	mov	r0, rax
	mov	r1, t0
	call	__divdf3
	mov	r3, t0
	mov	r0, x5
	mov	r1, x6
	mov	r2, rax
	call	__adddf3
	mov	x5, rax
	mov	x6, t0
	mov	r0, x1
	mov	r1, x2
	mov	r2, x3
	mov	r3, x4
	call	__muldf3
	mov	r2, 0
	mov	r3, 1076494336
	mov	x3, rax
	mov	x4, t0
	mov	r0, rax
	mov	r1, t0
	call	__divdf3
	mov	r3, t0
	mov	r0, x5
	mov	r1, x6
	mov	r2, rax
	call	__adddf3
	mov	x5, rax
	mov	x6, t0
	mov	r0, x1
	mov	r1, x2
	mov	r2, x3
	mov	r3, x4
	call	__muldf3
	mov	r2, 0
	mov	r3, 1076756480
	mov	x3, rax
	mov	x4, t0
	mov	r0, rax
	mov	r1, t0
	call	__divdf3
	mov	r3, t0
	mov	r0, x5
	mov	r1, x6
	mov	r2, rax
	call	__adddf3
	mov	x5, rax
	mov	x6, t0
	mov	r0, x1
	mov	r1, x2
	mov	r2, x3
	mov	r3, x4
	call	__muldf3
	mov	r2, 0
	mov	r3, 1076953088
	mov	x3, rax
	mov	x4, t0
	mov	r0, rax
	mov	r1, t0
	call	__divdf3
	mov	r3, t0
	mov	r0, x5
	mov	r1, x6
	mov	r2, rax
	call	__adddf3
	mov	x5, rax
	mov	x6, t0
	mov	r0, x1
	mov	r1, x2
	mov	r2, x3
	mov	r3, x4
	call	__muldf3
	mov	r2, 0
	mov	r3, 1077084160
	mov	x3, rax
	mov	x4, t0
	mov	r0, rax
	mov	r1, t0
	call	__divdf3
	mov	r3, t0
	mov	r0, x5
	mov	r1, x6
	mov	r2, rax
	call	__adddf3
	mov	x5, rax
	mov	x6, t0
	mov	r0, x1
	mov	r1, x2
	mov	r2, x3
	mov	r3, x4
	call	__muldf3
	mov	r2, 0
	mov	r3, 1077215232
	mov	x3, rax
	mov	x4, t0
	mov	r0, rax
	mov	r1, t0
	call	__divdf3
	mov	r3, t0
	mov	r0, x5
	mov	r1, x6
	mov	r2, rax
	call	__adddf3
	mov	x5, rax
	mov	x6, t0
	mov	r0, x1
	mov	r1, x2
	mov	r2, x3
	mov	r3, x4
	call	__muldf3
	mov	r2, 0
	mov	r3, 1077346304
	mov	x3, rax
	mov	x4, t0
	mov	r0, rax
	mov	r1, t0
	call	__divdf3
	mov	r3, t0
	mov	r0, x5
	mov	r1, x6
	mov	r2, rax
	call	__adddf3
	mov	x5, rax
	mov	x6, t0
	mov	r0, x1
	mov	r1, x2
	mov	r2, x3
	mov	r3, x4
	call	__muldf3
	mov	r2, 0
	mov	r3, 1077477376
	mov	x3, rax
	mov	x4, t0
	mov	r0, rax
	mov	r1, t0
	call	__divdf3
	mov	r3, t0
	mov	r0, x5
	mov	r1, x6
	mov	r2, rax
	call	__adddf3
	mov	x5, rax
	mov	x6, t0
	mov	r0, x1
	mov	r1, x2
	mov	r2, x3
	mov	r3, x4
	call	__muldf3
	mov	r2, 0
	mov	r3, 1077608448
	mov	x3, rax
	mov	x4, t0
	mov	r0, rax
	mov	r1, t0
	call	__divdf3
	mov	r3, t0
	mov	r0, x5
	mov	r1, x6
	mov	r2, rax
	call	__adddf3
	mov	x5, rax
	mov	x6, t0
	mov	r0, x1
	mov	r1, x2
	mov	r2, x3
	mov	r3, x4
	call	__muldf3
	mov	r2, 0
	mov	r3, 1077739520
	mov	x3, rax
	mov	x4, t0
	mov	r0, rax
	mov	r1, t0
	call	__divdf3
	mov	r3, t0
	mov	r0, x5
	mov	r1, x6
	mov	r2, rax
	call	__adddf3
	mov	x5, rax
	mov	x6, t0
	mov	r0, x1
	mov	r1, x2
	mov	r2, x3
	mov	r3, x4
	call	__muldf3
	mov	r2, 0
	mov	r3, 1077870592
	mov	x3, rax
	mov	x4, t0
	mov	r0, rax
	mov	r1, t0
	call	__divdf3
	mov	r3, t0
	mov	r0, x5
	mov	r1, x6
	mov	r2, rax
	call	__adddf3
	mov	x5, rax
	mov	x6, t0
	mov	r0, x1
	mov	r1, x2
	mov	r2, x3
	mov	r3, x4
	call	__muldf3
	mov	r2, 0
	mov	r3, 1077968896
	mov	x3, rax
	mov	x4, t0
	mov	r0, rax
	mov	r1, t0
	call	__divdf3
	mov	r3, t0
	mov	r0, x5
	mov	r1, x6
	mov	r2, rax
	call	__adddf3
	mov	x5, rax
	mov	x6, t0
	mov	r0, x1
	mov	r1, x2
	mov	r2, x3
	mov	r3, x4
	call	__muldf3
	mov	r2, 0
	mov	r3, 1078034432
	mov	x3, rax
	mov	x4, t0
	mov	r0, rax
	mov	r1, t0
	call	__divdf3
	mov	r3, t0
	mov	r0, x5
	mov	r1, x6
	mov	r2, rax
	call	__adddf3
	mov	x5, rax
	mov	x6, t0
	mov	r0, x1
	mov	r1, x2
	mov	r2, x3
	mov	r3, x4
	call	__muldf3
	mov	r2, 0
	mov	r3, 1078099968
	mov	x3, rax
	mov	x4, t0
	mov	r0, rax
	mov	r1, t0
	call	__divdf3
	mov	r3, t0
	mov	r0, x5
	mov	r1, x6
	mov	r2, rax
	call	__adddf3
	mov	x5, rax
	mov	x6, t0
	mov	r0, x1
	mov	r1, x2
	mov	r2, x3
	mov	r3, x4
	call	__muldf3
	mov	r2, 0
	mov	r3, 1078165504
	mov	x3, rax
	mov	x4, t0
	mov	r0, rax
	mov	r1, t0
	call	__divdf3
	mov	r3, t0
	mov	r0, x5
	mov	r1, x6
	mov	r2, rax
	call	__adddf3
	mov	x5, rax
	mov	x6, t0
	mov	r0, x1
	mov	r1, x2
	mov	r2, x3
	mov	r3, x4
	call	__muldf3
	mov	r2, 0
	mov	r3, 1078231040
	mov	x3, rax
	mov	x4, t0
	mov	r0, rax
	mov	r1, t0
	call	__divdf3
	mov	r3, t0
	mov	r0, x5
	mov	r1, x6
	mov	r2, rax
	call	__adddf3
	mov	x5, rax
	mov	x6, t0
	mov	r0, x1
	mov	r1, x2
	mov	r2, x3
	mov	r3, x4
	call	__muldf3
	mov	r2, 0
	mov	r3, 1078296576
	mov	x3, rax
	mov	x4, t0
	mov	r0, rax
	mov	r1, t0
	call	__divdf3
	mov	r3, t0
	mov	r0, x5
	mov	r1, x6
	mov	r2, rax
	call	__adddf3
	mov	x5, rax
	mov	x6, t0
	mov	r0, x1
	mov	r1, x2
	mov	r2, x3
	mov	r3, x4
	call	__muldf3
	mov	r2, 0
	mov	r3, 1078362112
	mov	x3, rax
	mov	x4, t0
	mov	r0, rax
	mov	r1, t0
	call	__divdf3
	mov	r3, t0
	mov	r0, x5
	mov	r1, x6
	mov	r2, rax
	call	__adddf3
	mov	x5, rax
	mov	x6, t0
	mov	r0, x1
	mov	r1, x2
	mov	r2, x3
	mov	r3, x4
	call	__muldf3
	mov	r2, 0
	mov	r3, 1078427648
	mov	x3, rax
	mov	x4, t0
	mov	r0, rax
	mov	r1, t0
	call	__divdf3
	mov	r3, t0
	mov	r0, x5
	mov	r1, x6
	mov	r2, rax
	call	__adddf3
	mov	x5, rax
	mov	x6, t0
	mov	r0, x1
	mov	r1, x2
	mov	r2, x3
	mov	r3, x4
	call	__muldf3
	mov	r2, 0
	mov	r3, 1078493184
	mov	r1, t0
	mov	r0, rax
	call	__divdf3
	mov	r3, t0
	mov	r0, x5
	mov	r1, x6
	mov	r2, rax
	call	__adddf3
	mov	x1, rax
	mov	x2, t0
	mov	r0, x0
	call	__floatsidf
	mov	r2, -17155601
	mov	r3, 1072049730
	mov	r1, t0
	mov	r0, rax
	call	__muldf3
	mov	x0, rax
	mov	x3, t0
	mov	r0, x1
	mov	r1, x2
	mov	r2, x1
	mov	r3, x2
	call	__adddf3
	mov	r1, t0
	mov	r0, rax
	mov	r2, x0
	mov	r3, x3
	call	__adddf3
	mov	x0, rax
	mov	x1, t0
.LBB72_10:
	mov	rax, x0
	mov	t0, x1
	mov	x6, [rsp]                       // 4-byte Reload
	mov	x5, [rsp+1]                     // 4-byte Reload
	mov	x4, [rsp+2]                     // 4-byte Reload
	mov	x3, [rsp+3]                     // 4-byte Reload
	mov	x2, [rsp+4]                     // 4-byte Reload
	mov	x1, [rsp+5]                     // 4-byte Reload
	mov	x0, [rsp+6]                     // 4-byte Reload
add	rsp, 7
	ret
// -- End function
// -- Begin function logf
logf:                                   // @logf
// %bb.0:
	call	__extendsfdf2
	mov	r1, t0
	mov	r0, rax
	call	log
	mov	r1, t0
	mov	r0, rax
	call	__truncdfsf2
	ret
// -- End function
// -- Begin function logl
logl:                                   // @logl
// %bb.0:
	jmp	log
// -- End function
// -- Begin function pow
pow:                                    // @pow
// %bb.0:
sub	rsp, 7
	mov	[rsp+6], x0                     // 4-byte Spill
	mov	[rsp+5], x1                     // 4-byte Spill
	mov	[rsp+4], x2                     // 4-byte Spill
	mov	[rsp+3], x3                     // 4-byte Spill
	mov	[rsp+2], x4                     // 4-byte Spill
	mov	[rsp+1], x5                     // 4-byte Spill
	mov	[rsp], x6                       // 4-byte Spill
	mov	x0, r3
	mov	x4, r2
	mov	x2, r1
	mov	x3, r0
	mov	r0, r2
	mov	r1, r3
	call	__fixdfsi
	mov	x1, rax
	mov	r0, rax
	call	__floatsidf
	mov	r3, t0
	mov	r0, x4
	mov	r1, x0
	mov	r2, rax
	call	__nedf2
	jnz	rax, .LBB75_11
// %bb.1:
	jz	x1, .LBB75_2
// %bb.3:
	mov	x5, x1
	jg	x1, -1, .LBB75_5
// %bb.4:
	mov	x5, 0
	sub	x5, x1
.LBB75_5:
	mov	x4, x1
	mov	x0, 1072693248
	mov	x1, 0
	jmp	.LBB75_6
.LBB75_8:                               //   in Loop: Header=BB75_6 Depth=1
	mov	r0, x3
	mov	r1, x2
	mov	r2, x3
	mov	r3, x2
	call	__muldf3
	div	x5, 2
	mov	r0, x5
	div	r0, 1073741824
	mul	r0, -2147483648
	sub	x5, r0
	mov	x3, rax
	mov	x2, t0
	jz	x5, .LBB75_9
.LBB75_6:                               // =>This Inner Loop Header: Depth=1
	mov	r0, x5
	rem	r0, 2
	jz	r0, .LBB75_8
// %bb.7:                               //   in Loop: Header=BB75_6 Depth=1
	mov	r0, x3
	mov	r1, x2
	mov	r2, x1
	mov	r3, x0
	call	__muldf3
	mov	x1, rax
	mov	x0, t0
	jmp	.LBB75_8
.LBB75_11:
	mov	r2, 0
	mov	r3, 0
	mov	x1, 0
	mov	r0, x3
	mov	r1, x2
	call	__ledf2
	jle	rax, 0, .LBB75_12
// %bb.13:
	mov	r0, x3
	mov	r1, x2
	call	log
	mov	r3, t0
	mov	r0, x4
	mov	r1, x0
	mov	r2, rax
	call	__muldf3
	mov	x2, rax
	mov	x3, t0
	mov	r2, 0
	mov	r3, 1082533888
	mov	x0, 0
	mov	r0, rax
	mov	r1, t0
	call	__gtdf2
	jl	rax, 1, .LBB75_15
// %bb.14:
	mov	r0, mcasm_static_65f94e8333e398b8ab4c2eb8b4427db0
	mov	[r0], 34
	mov	x0, 2146435072
	jmp	.LBB75_18
.LBB75_2:
	mov	x4, x1
	mov	x0, 1072693248
	mov	x1, 0
.LBB75_9:                               // %.loopexit
	jg	x4, -1, .LBB75_18
// %bb.10:
	mov	r0, 0
	mov	r1, 1072693248
	mov	r2, x1
	mov	r3, x0
	call	__divdf3
	mov	x1, rax
	mov	x0, t0
	jmp	.LBB75_18
.LBB75_12:
	mov	r0, mcasm_static_65f94e8333e398b8ab4c2eb8b4427db0
	mov	[r0], 33
	mov	x0, 2146959360
.LBB75_18:                              // %.loopexit4
	mov	rax, x1
	mov	t0, x0
	mov	x6, [rsp]                       // 4-byte Reload
	mov	x5, [rsp+1]                     // 4-byte Reload
	mov	x4, [rsp+2]                     // 4-byte Reload
	mov	x3, [rsp+3]                     // 4-byte Reload
	mov	x2, [rsp+4]                     // 4-byte Reload
	mov	x1, [rsp+5]                     // 4-byte Reload
	mov	x0, [rsp+6]                     // 4-byte Reload
add	rsp, 7
	ret
.LBB75_15:
	mov	r2, 0
	mov	r3, -1064876032
	mov	r0, x2
	mov	r1, x3
	call	__ltdf2
	jl	rax, 0, .LBB75_18
// %bb.16:                              // %.preheader.preheader
	mov	x0, 1072693248
	mov	x4, 1
	mov	x5, 0
	mov	x6, 1072693248
.LBB75_17:                              // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r0, x4
	call	__floatunsidf
	mov	r3, t0
	mov	r0, x2
	mov	r1, x3
	mov	r2, rax
	call	__divdf3
	mov	r3, t0
	mov	r0, x5
	mov	r1, x6
	mov	r2, rax
	call	__muldf3
	mov	x5, rax
	mov	x6, t0
	mov	r0, x1
	mov	r1, x0
	mov	r2, rax
	mov	r3, t0
	call	__adddf3
add	x4, 1
	mov	x1, rax
	mov	x0, t0
	jne	x4, 40, .LBB75_17
	jmp	.LBB75_18
// -- End function
#ifndef __CLANG_MC_MC263
// -- Begin function powf
powf:                                   // @powf
// %bb.0:
sub	rsp, 3
	mov	[rsp+2], x0                     // 4-byte Spill
	mov	[rsp+1], x1                     // 4-byte Spill
	mov	[rsp], x2                       // 4-byte Spill
	mov	x0, r1
	call	__extendsfdf2
	mov	x1, rax
	mov	x2, t0
	mov	r0, x0
	call	__extendsfdf2
	mov	r3, t0
	mov	r0, x1
	mov	r1, x2
	mov	r2, rax
	call	pow
	mov	r1, t0
	mov	r0, rax
	call	__truncdfsf2
	mov	x2, [rsp]                       // 4-byte Reload
	mov	x1, [rsp+1]                     // 4-byte Reload
	mov	x0, [rsp+2]                     // 4-byte Reload
add	rsp, 3
	ret
// -- End function
#endif
// -- Begin function powl
powl:                                   // @powl
// %bb.0:
	jmp	pow
// -- End function
// -- Begin function fmod
fmod:                                   // @fmod
// %bb.0:
sub	rsp, 4
	mov	[rsp+3], x0                     // 4-byte Spill
	mov	[rsp+2], x1                     // 4-byte Spill
	mov	[rsp+1], x2                     // 4-byte Spill
	mov	[rsp], x3                       // 4-byte Spill
	mov	x2, r3
	mov	x3, r2
	mov	x0, r1
	mov	x1, r0
	mov	r2, 0
	mov	r3, 0
	mov	r0, x3
	mov	r1, x2
	call	__nedf2
	jnz	rax, .LBB78_2
// %bb.1:
	mov	r0, mcasm_static_65f94e8333e398b8ab4c2eb8b4427db0
	mov	[r0], 33
	mov	t0, 2146959360
	mov	rax, 0
	jmp	.LBB78_3
.LBB78_2:
	mov	r0, x1
	mov	r1, x0
	mov	r2, x3
	mov	r3, x2
	call	__divdf3
	mov	r1, t0
	mov	r0, rax
	call	__fixdfsi
	mov	r0, rax
	call	__floatsidf
	mov	r1, t0
	mov	r0, rax
	mov	r2, x3
	mov	r3, x2
	call	__muldf3
	mov	r3, t0
	mov	r0, x1
	mov	r1, x0
	mov	r2, rax
	call	__subdf3
.LBB78_3:
	mov	x3, [rsp]                       // 4-byte Reload
	mov	x2, [rsp+1]                     // 4-byte Reload
	mov	x1, [rsp+2]                     // 4-byte Reload
	mov	x0, [rsp+3]                     // 4-byte Reload
add	rsp, 4
	ret
// -- End function
#ifndef __CLANG_MC_MC263
// -- Begin function fmodf
fmodf:                                  // @fmodf
// %bb.0:
sub	rsp, 4
	mov	[rsp+3], x0                     // 4-byte Spill
	mov	[rsp+2], x1                     // 4-byte Spill
	mov	[rsp+1], x2                     // 4-byte Spill
	mov	[rsp], x3                       // 4-byte Spill
	mov	x0, r1
	mov	r1, 0
	mov	x1, r0
	mov	r0, x0
	call	__nesf2
	jnz	rax, .LBB79_2
// %bb.1:
	mov	r0, mcasm_static_65f94e8333e398b8ab4c2eb8b4427db0
	mov	[r0], 33
	mov	rax, 2143289344
	jmp	.LBB79_3
.LBB79_2:
	mov	r0, x0
	call	__extendsfdf2
	mov	x0, rax
	mov	x2, t0
	mov	r0, x1
	call	__extendsfdf2
	mov	x1, rax
	mov	x3, t0
	mov	r0, rax
	mov	r1, t0
	mov	r2, x0
	mov	r3, x2
	call	__divdf3
	mov	r1, t0
	mov	r0, rax
	call	__fixdfsi
	mov	r0, rax
	call	__floatsidf
	mov	r1, t0
	mov	r0, rax
	mov	r2, x0
	mov	r3, x2
	call	__muldf3
	mov	r3, t0
	mov	r0, x1
	mov	r1, x3
	mov	r2, rax
	call	__subdf3
	mov	r1, t0
	mov	r0, rax
	call	__truncdfsf2
.LBB79_3:
	mov	x3, [rsp]                       // 4-byte Reload
	mov	x2, [rsp+1]                     // 4-byte Reload
	mov	x1, [rsp+2]                     // 4-byte Reload
	mov	x0, [rsp+3]                     // 4-byte Reload
add	rsp, 4
	ret
// -- End function
#endif
// -- Begin function fmodl
fmodl:                                  // @fmodl
// %bb.0:
sub	rsp, 4
	mov	[rsp+3], x0                     // 4-byte Spill
	mov	[rsp+2], x1                     // 4-byte Spill
	mov	[rsp+1], x2                     // 4-byte Spill
	mov	[rsp], x3                       // 4-byte Spill
	mov	x2, r3
	mov	x3, r2
	mov	x0, r1
	mov	x1, r0
	mov	r2, 0
	mov	r3, 0
	mov	r0, x3
	mov	r1, x2
	call	__nedf2
	jnz	rax, .LBB80_2
// %bb.1:
	mov	r0, mcasm_static_65f94e8333e398b8ab4c2eb8b4427db0
	mov	[r0], 33
	mov	t0, 2146959360
	mov	rax, 0
	jmp	.LBB80_3
.LBB80_2:
	mov	r0, x1
	mov	r1, x0
	mov	r2, x3
	mov	r3, x2
	call	__divdf3
	mov	r1, t0
	mov	r0, rax
	call	__fixdfsi
	mov	r0, rax
	call	__floatsidf
	mov	r1, t0
	mov	r0, rax
	mov	r2, x3
	mov	r3, x2
	call	__muldf3
	mov	r3, t0
	mov	r0, x1
	mov	r1, x0
	mov	r2, rax
	call	__subdf3
.LBB80_3:
	mov	x3, [rsp]                       // 4-byte Reload
	mov	x2, [rsp+1]                     // 4-byte Reload
	mov	x1, [rsp+2]                     // 4-byte Reload
	mov	x0, [rsp+3]                     // 4-byte Reload
add	rsp, 4
	ret
// -- End function
// -- Begin function copysign
copysign:                               // @copysign
// %bb.0:
sub	rsp, 3
	mov	[rsp+2], x0                     // 4-byte Spill
	mov	[rsp+1], x1                     // 4-byte Spill
	mov	[rsp], x2                       // 4-byte Spill
	mov	r4, r3
	mov	x0, r1
	mov	x1, r0
	mov	r2, 0
	mov	r3, 0
	inline execute store success score x2 vm_regs unless score r4 vm_regs matches 0..
	call	__ltdf2
	inline execute store success score r0 vm_regs unless score rax vm_regs matches 0..
	mov	t0, x0
add	t0, -2147483648
	mov	r1, r0
	add	r1, x2
	rem	r0, 16
	mul	r0, 16
	rem	x2, 16
	add	x2, r0
	inline execute store result storage std:vm bitand.idx int 1 run scoreboard players get x2 vm_regs
	inline function std:_internal/bit_and_nibble with storage std:vm bitand
	mov	r0, rax
	add	r0, r0
	sub	r1, r0
	inline execute if score r1 vm_regs matches 0 run scoreboard players operation t0 vm_regs = x0 vm_regs
	mov	rax, x1
	mov	x2, [rsp]                       // 4-byte Reload
	mov	x1, [rsp+1]                     // 4-byte Reload
	mov	x0, [rsp+2]                     // 4-byte Reload
add	rsp, 3
	ret
// -- End function
// -- Begin function copysignf
copysignf:                              // @copysignf
// %bb.0:
sub	rsp, 1
	mov	[rsp], x0                       // 4-byte Spill
	mov	x0, r1
	call	fabsf
	mov	r0, rax
add	r0, -2147483648
	inline execute if score x0 vm_regs matches 0.. run scoreboard players operation r0 vm_regs = rax vm_regs
	mov	rax, r0
	mov	x0, [rsp]                       // 4-byte Reload
add	rsp, 1
	ret
// -- End function
// -- Begin function copysignl
copysignl:                              // @copysignl
// %bb.0:
sub	rsp, 3
	mov	[rsp+2], x0                     // 4-byte Spill
	mov	[rsp+1], x1                     // 4-byte Spill
	mov	[rsp], x2                       // 4-byte Spill
	mov	r4, r3
	mov	x0, r1
	mov	x1, r0
	mov	r2, 0
	mov	r3, 0
	inline execute store success score x2 vm_regs unless score r4 vm_regs matches 0..
	call	__ltdf2
	inline execute store success score r0 vm_regs unless score rax vm_regs matches 0..
	mov	t0, x0
add	t0, -2147483648
	mov	r1, r0
	add	r1, x2
	rem	r0, 16
	mul	r0, 16
	rem	x2, 16
	add	x2, r0
	inline execute store result storage std:vm bitand.idx int 1 run scoreboard players get x2 vm_regs
	inline function std:_internal/bit_and_nibble with storage std:vm bitand
	mov	r0, rax
	add	r0, r0
	sub	r1, r0
	inline execute if score r1 vm_regs matches 0 run scoreboard players operation t0 vm_regs = x0 vm_regs
	mov	rax, x1
	mov	x2, [rsp]                       // 4-byte Reload
	mov	x1, [rsp+1]                     // 4-byte Reload
	mov	x0, [rsp+2]                     // 4-byte Reload
add	rsp, 3
	ret
// -- End function
// -- Begin function fmin
fmin:                                   // @fmin
// %bb.0:
sub	rsp, 4
	mov	[rsp+3], x0                     // 4-byte Spill
	mov	[rsp+2], x1                     // 4-byte Spill
	mov	[rsp+1], x2                     // 4-byte Spill
	mov	[rsp], x3                       // 4-byte Spill
	mov	x1, r3
	mov	x2, r2
	mov	x0, r0
	mov	r2, r0
	mov	x3, r1
	mov	r3, r1
	call	__unorddf2
	jnz	rax, .LBB84_1
// %bb.2:
	mov	r0, x2
	mov	r1, x1
	mov	r2, x2
	mov	r3, x1
	call	__unorddf2
	jnz	rax, .LBB84_3
// %bb.4:
	mov	r0, x0
	mov	r1, x3
	mov	r2, x2
	mov	r3, x1
	call	__ltdf2
	inline execute unless score rax vm_regs matches 0.. run scoreboard players operation x1 vm_regs = x3 vm_regs
	inline execute unless score rax vm_regs matches 0.. run scoreboard players operation x2 vm_regs = x0 vm_regs
	mov	x0, x2
	mov	t0, x1
.LBB84_5:
	mov	rax, x0
.LBB84_6:
	mov	x3, [rsp]                       // 4-byte Reload
	mov	x2, [rsp+1]                     // 4-byte Reload
	mov	x1, [rsp+2]                     // 4-byte Reload
	mov	x0, [rsp+3]                     // 4-byte Reload
add	rsp, 4
	ret
.LBB84_1:                               // %._crit_edge
	mov	rax, x2
	mov	t0, x1
	jmp	.LBB84_6
.LBB84_3:
	mov	t0, x3
	jmp	.LBB84_5
// -- End function
// -- Begin function fminf
fminf:                                  // @fminf
// %bb.0:
sub	rsp, 2
	mov	[rsp+1], x0                     // 4-byte Spill
	mov	[rsp], x1                       // 4-byte Spill
	mov	x1, r1
	mov	x0, r0
	mov	r1, r0
	call	__unordsf2
	jnz	rax, .LBB85_1
// %bb.3:
	mov	r0, x1
	mov	r1, x1
	call	__unordsf2
	jnz	rax, .LBB85_5
// %bb.4:
	mov	r0, x0
	mov	r1, x1
	call	__ltsf2
	inline execute unless score rax vm_regs matches 0.. run scoreboard players operation x1 vm_regs = x0 vm_regs
	mov	x0, x1
.LBB85_5:
	mov	rax, x0
	mov	x1, [rsp]                       // 4-byte Reload
	mov	x0, [rsp+1]                     // 4-byte Reload
add	rsp, 2
	ret
.LBB85_1:                               // %._crit_edge
	mov	rax, x1
	mov	x1, [rsp]                       // 4-byte Reload
	mov	x0, [rsp+1]                     // 4-byte Reload
add	rsp, 2
	ret
// -- End function
// -- Begin function fminl
fminl:                                  // @fminl
// %bb.0:
sub	rsp, 4
	mov	[rsp+3], x0                     // 4-byte Spill
	mov	[rsp+2], x1                     // 4-byte Spill
	mov	[rsp+1], x2                     // 4-byte Spill
	mov	[rsp], x3                       // 4-byte Spill
	mov	x1, r3
	mov	x2, r2
	mov	x0, r0
	mov	r2, r0
	mov	x3, r1
	mov	r3, r1
	call	__unorddf2
	jnz	rax, .LBB86_1
// %bb.2:
	mov	r0, x2
	mov	r1, x1
	mov	r2, x2
	mov	r3, x1
	call	__unorddf2
	jnz	rax, .LBB86_3
// %bb.4:
	mov	r0, x0
	mov	r1, x3
	mov	r2, x2
	mov	r3, x1
	call	__ltdf2
	inline execute unless score rax vm_regs matches 0.. run scoreboard players operation x1 vm_regs = x3 vm_regs
	inline execute unless score rax vm_regs matches 0.. run scoreboard players operation x2 vm_regs = x0 vm_regs
	mov	x0, x2
	mov	t0, x1
.LBB86_5:
	mov	rax, x0
.LBB86_6:
	mov	x3, [rsp]                       // 4-byte Reload
	mov	x2, [rsp+1]                     // 4-byte Reload
	mov	x1, [rsp+2]                     // 4-byte Reload
	mov	x0, [rsp+3]                     // 4-byte Reload
add	rsp, 4
	ret
.LBB86_1:                               // %._crit_edge
	mov	rax, x2
	mov	t0, x1
	jmp	.LBB86_6
.LBB86_3:
	mov	t0, x3
	jmp	.LBB86_5
// -- End function
// -- Begin function fmax
fmax:                                   // @fmax
// %bb.0:
sub	rsp, 4
	mov	[rsp+3], x0                     // 4-byte Spill
	mov	[rsp+2], x1                     // 4-byte Spill
	mov	[rsp+1], x2                     // 4-byte Spill
	mov	[rsp], x3                       // 4-byte Spill
	mov	x1, r3
	mov	x2, r2
	mov	x0, r0
	mov	r2, r0
	mov	x3, r1
	mov	r3, r1
	call	__unorddf2
	jnz	rax, .LBB87_1
// %bb.2:
	mov	r0, x2
	mov	r1, x1
	mov	r2, x2
	mov	r3, x1
	call	__unorddf2
	jnz	rax, .LBB87_3
// %bb.4:
	mov	r0, x0
	mov	r1, x3
	mov	r2, x2
	mov	r3, x1
	call	__gtdf2
	inline execute unless score rax vm_regs matches ..0 run scoreboard players operation x1 vm_regs = x3 vm_regs
	inline execute unless score rax vm_regs matches ..0 run scoreboard players operation x2 vm_regs = x0 vm_regs
	mov	x0, x2
	mov	t0, x1
.LBB87_5:
	mov	rax, x0
.LBB87_6:
	mov	x3, [rsp]                       // 4-byte Reload
	mov	x2, [rsp+1]                     // 4-byte Reload
	mov	x1, [rsp+2]                     // 4-byte Reload
	mov	x0, [rsp+3]                     // 4-byte Reload
add	rsp, 4
	ret
.LBB87_1:                               // %._crit_edge
	mov	rax, x2
	mov	t0, x1
	jmp	.LBB87_6
.LBB87_3:
	mov	t0, x3
	jmp	.LBB87_5
// -- End function
// -- Begin function fmaxf
fmaxf:                                  // @fmaxf
// %bb.0:
sub	rsp, 2
	mov	[rsp+1], x0                     // 4-byte Spill
	mov	[rsp], x1                       // 4-byte Spill
	mov	x1, r1
	mov	x0, r0
	mov	r1, r0
	call	__unordsf2
	jnz	rax, .LBB88_1
// %bb.3:
	mov	r0, x1
	mov	r1, x1
	call	__unordsf2
	jnz	rax, .LBB88_5
// %bb.4:
	mov	r0, x0
	mov	r1, x1
	call	__gtsf2
	inline execute unless score rax vm_regs matches ..0 run scoreboard players operation x1 vm_regs = x0 vm_regs
	mov	x0, x1
.LBB88_5:
	mov	rax, x0
	mov	x1, [rsp]                       // 4-byte Reload
	mov	x0, [rsp+1]                     // 4-byte Reload
add	rsp, 2
	ret
.LBB88_1:                               // %._crit_edge
	mov	rax, x1
	mov	x1, [rsp]                       // 4-byte Reload
	mov	x0, [rsp+1]                     // 4-byte Reload
add	rsp, 2
	ret
// -- End function
// -- Begin function fmaxl
fmaxl:                                  // @fmaxl
// %bb.0:
sub	rsp, 4
	mov	[rsp+3], x0                     // 4-byte Spill
	mov	[rsp+2], x1                     // 4-byte Spill
	mov	[rsp+1], x2                     // 4-byte Spill
	mov	[rsp], x3                       // 4-byte Spill
	mov	x1, r3
	mov	x2, r2
	mov	x0, r0
	mov	r2, r0
	mov	x3, r1
	mov	r3, r1
	call	__unorddf2
	jnz	rax, .LBB89_1
// %bb.2:
	mov	r0, x2
	mov	r1, x1
	mov	r2, x2
	mov	r3, x1
	call	__unorddf2
	jnz	rax, .LBB89_3
// %bb.4:
	mov	r0, x0
	mov	r1, x3
	mov	r2, x2
	mov	r3, x1
	call	__gtdf2
	inline execute unless score rax vm_regs matches ..0 run scoreboard players operation x1 vm_regs = x3 vm_regs
	inline execute unless score rax vm_regs matches ..0 run scoreboard players operation x2 vm_regs = x0 vm_regs
	mov	x0, x2
	mov	t0, x1
.LBB89_5:
	mov	rax, x0
.LBB89_6:
	mov	x3, [rsp]                       // 4-byte Reload
	mov	x2, [rsp+1]                     // 4-byte Reload
	mov	x1, [rsp+2]                     // 4-byte Reload
	mov	x0, [rsp+3]                     // 4-byte Reload
add	rsp, 4
	ret
.LBB89_1:                               // %._crit_edge
	mov	rax, x2
	mov	t0, x1
	jmp	.LBB89_6
.LBB89_3:
	mov	t0, x3
	jmp	.LBB89_5
// -- End function
// -- Begin function signal
signal:                                 // @signal
// %bb.0:
	mov	r2, r0
add	r2, 2147483641
	jg	r2, 2147483641, .LBB90_1
// %bb.2:                               // %._crit_edge
	mov	rax, -1
	ret
.LBB90_1:
	mul	r0, 4
	mov	r2, mcasm_static_8906f1f5766749ea54822361e2ec13f9
	mul	r2, 4
	add	r2, r0
	div	r2, 4
	mov	rax, [r2]
	mov	[r2], r1
	ret
// -- End function
// -- Begin function raise
raise:                                  // @raise
// %bb.0:
	mov	r1, r0
add	r1, 2147483641
	jg	r1, 2147483641, .LBB91_1
// %bb.8:                               // %._crit_edge
	mov	rax, -1
	ret
.LBB91_1:
	mov	r1, r0
	mul	r1, 4
	mov	r2, mcasm_static_8906f1f5766749ea54822361e2ec13f9
	mul	r2, 4
	add	r2, r1
	div	r2, 4
	mov	r1, [r2]
	je	r1, 1, .LBB91_7
// %bb.2:
	jnz	r1, .LBB91_6
// %bb.3:
	jne	r0, 1, .LBB91_7
// %bb.4:
	inline tellraw @a "[DataPack] Aborted! Program has crashed, run /reload to reset."
.LBB91_5:                               // =>This Inner Loop Header: Depth=1
	jmp	.LBB91_5
.LBB91_6:
	calld	r1
.LBB91_7:
	mov	rax, 0
	ret
// -- End function
// -- Begin function __mc_str_begin_rt
__mc_str_begin_rt:                      // @__mc_str_begin_rt
// %bb.0:
	jz	r0, .LBB92_7
// %bb.1:
	mov	r2, r0
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r0
	rem	r3, 4
	div	r3, 2
	mov	r1, r0
	div	r1, 4
	mov	r1, [r1]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	div	r1, r3
	rem	r1, 256
	jz	r1, .LBB92_2
// %bb.3:
	mov	r2, r0
add	r2, 1
	inline data modify storage std:vm ls0 set value {a: -1}
	inline execute store result storage std:vm ls0.a int 1 run scoreboard players get r1 vm_regs
	inline function _ll_shared:z/__mc_str_begin_rt_0 with storage std:vm ls0
	mov	r3, r2
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r2
	rem	r4, 4
	div	r4, 2
	div	r2, 4
	mov	r1, [r2]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	div	r1, r4
	rem	r1, 256
	jz	r1, .LBB92_6
// %bb.4:                               // %.preheader.preheader
add	r0, 2
.LBB92_5:                               // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	inline data modify storage std:vm ls0 set value {a: -1}
	inline execute store result storage std:vm ls0.a int 1 run scoreboard players get r1 vm_regs
	inline function _ll_shared:z/__mc_str_begin_rt_1 with storage std:vm ls0
	mov	r2, r0
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r0
	rem	r3, 4
	div	r3, 2
	mov	r1, r0
	div	r1, 4
	mov	r1, [r1]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	div	r1, r3
	rem	r1, 256
add	r0, 1
	jnz	r1, .LBB92_5
.LBB92_6:                               // %.loopexit
	ret
.LBB92_2:
	inline data modify storage std:vm s1 set value {str: "", next: ""}
	ret
.LBB92_7:
	call	abort
// -- End function
// -- Begin function __mc_str_append_rt
__mc_str_append_rt:                     // @__mc_str_append_rt
// %bb.0:
	jz	r0, .LBB93_6
// %bb.1:
	mov	r2, r0
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r0
	rem	r3, 4
	div	r3, 2
	mov	r1, r0
	div	r1, 4
	mov	r1, [r1]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	div	r1, r3
	rem	r1, 256
	jz	r1, .LBB93_5
// %bb.2:
	mov	r2, r0
add	r2, 1
	inline data modify storage std:vm ls0 set value {a: -1}
	inline execute store result storage std:vm ls0.a int 1 run scoreboard players get r1 vm_regs
	inline function _ll_shared:z/__mc_str_begin_rt_1 with storage std:vm ls0
	mov	r3, r2
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r2
	rem	r4, 4
	div	r4, 2
	div	r2, 4
	mov	r1, [r2]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	div	r1, r4
	rem	r1, 256
	jz	r1, .LBB93_5
// %bb.3:                               // %.preheader.preheader
add	r0, 2
.LBB93_4:                               // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	inline data modify storage std:vm ls0 set value {a: -1}
	inline execute store result storage std:vm ls0.a int 1 run scoreboard players get r1 vm_regs
	inline function _ll_shared:z/__mc_str_begin_rt_1 with storage std:vm ls0
	mov	r2, r0
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r0
	rem	r3, 4
	div	r3, 2
	mov	r1, r0
	div	r1, 4
	mov	r1, [r1]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	div	r1, r3
	rem	r1, 256
add	r0, 1
	jnz	r1, .LBB93_4
.LBB93_5:                               // %.loopexit
	ret
.LBB93_6:
	call	abort
// -- End function
// -- Begin function __mc_string_begin
__mc_string_begin:                      // @__mc_string_begin
// %bb.0:
	call	__mc_str_begin_rt
	ret
// -- End function
// -- Begin function __mc_string_append
__mc_string_append:                     // @__mc_string_append
// %bb.0:
	call	__mc_str_append_rt
	ret
// -- End function
// -- Begin function format_integer
format_integer:                         // @format_integer
// %bb.0:
sub	rsp, 31
	mov	[rsp+30], x0                    // 4-byte Spill
	mov	[rsp+29], x1                    // 4-byte Spill
	mov	[rsp+28], x2                    // 4-byte Spill
	mov	[rsp+27], x3                    // 4-byte Spill
	mov	[rsp+26], x4                    // 4-byte Spill
	mov	[rsp+25], x5                    // 4-byte Spill
	mov	[rsp+24], x6                    // 4-byte Spill
	mov	[rsp+23], x7                    // 4-byte Spill
	mov	[rsp+22], x8                    // 4-byte Spill
	mov	[rsp+21], x9                    // 4-byte Spill
	mov	[rsp+20], x10                   // 4-byte Spill
	mov	[rsp+19], x11                   // 4-byte Spill
	mov	[rsp+18], x12                   // 4-byte Spill
	mov	[rsp+17], x13                   // 4-byte Spill
	mov	[rsp+16], x14                   // 4-byte Spill
	mov	x2, r2
	mov	x4, r1
	mov	x11, [rsp+35]
	mov	t4, r1
	mov	t5, r2
	call	__mcasm_and_255
	mov	r2, rax
	add	r1, x2
	sub	r1, r2
	mov	x0, r7
	mov	x6, r6
	mov	x5, r5
	mov	x3, r4
	mov	x7, r3
	mov	x1, r0
	jnz	r1, .LBB96_2
// %bb.1:
	mov	x10, 0
	jz	x11, .LBB96_5
.LBB96_2:
	inline execute store success score r0 vm_regs if score r1 vm_regs matches 0
	jnz	r0, .LBB96_88
// %bb.3:
	mov	r0, mcasm_static_83861a7f336153e68942076874399e46
	mul	r0, 4
	mov	x12, mcasm_static_4e05a09d0734f038d5ef5e3a5c99a5d5
	mul	x12, 4
	inline execute if score x5 vm_regs matches 0 run scoreboard players operation x12 vm_regs = r0 vm_regs
	mov	x14, 0
	mov	x13, x3
add	x13, -2147483648
	mov	x8, x4
	mov	x9, x2
	mov	x10, 0
.LBB96_4:                               // =>This Inner Loop Header: Depth=1
	mov	r3, 0
	mov	r0, x8
	mov	r1, x9
	mov	r2, x3
	call	__udivdi3
	mov	r1, rax
	mul	r1, x3
	mov	r0, x8
	sub	r0, r1
	add	r0, x12
add	x8, -2147483648
	inline execute store success score r1 vm_regs if score x8 vm_regs >= x13 vm_regs
	inline execute unless score x9 vm_regs matches 0 run scoreboard players set r1 vm_regs 1
	mov	x8, rax
	mov	r2, r0
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r0
	rem	r3, 4
	div	r3, 2
	div	r0, 4
	mov	r0, [r0]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	div	r0, r3
	rem	r0, 256
add	x10, 1
	mov	r2, rsp
	mul	r2, 4
	add	r2, x14
	rem	r0, 256
	mov	r3, r2
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r2
	rem	r4, 4
	div	r2, 4
	mov	r5, [r2]
	div	r4, 2
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	mov	r3, r5
	div	r3, r4
	rem	r3, 256
	sub	r0, r3
	mul	r0, r4
	add	r0, r5
	mov	[r2], r0
	mov	x14, x10
	mov	x9, t0
	jnz	r1, .LBB96_4
.LBB96_5:                               // %.loopexit22
	mov	t1, 45
	mov	r7, 0
	mov	t3, 0
	jnz	x7, .LBB96_8
.LBB96_6:
	mov	r0, [rsp+31]
	mov	t1, 43
	jnz	r0, .LBB96_8
// %bb.7:
	mov	r0, [rsp+32]
	inline execute store success score t3 vm_regs if score r0 vm_regs matches 0
	mov	t1, 32
	inline execute if score r0 vm_regs matches 0 run scoreboard players set t1 vm_regs 0
	jmp	.LBB96_8
.LBB96_88:
	mov	r0, rsp
	mul	r0, 4
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, r0
	rem	r2, 4
	div	r2, 2
	div	r0, 4
	mov	r3, [r0]
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	mov	r1, 48
	mov	r4, r3
	div	r4, r2
	rem	r4, 256
	sub	r1, r4
	mul	r1, r2
	add	r1, r3
	mov	[r0], r1
	mov	x10, 1
	mov	t1, 45
	mov	r7, 0
	mov	t3, 0
	jz	x7, .LBB96_6
.LBB96_8:
	jz	x6, .LBB96_9
// %bb.10:
	jne	x3, 8, .LBB96_14
// %bb.11:
	jz	x10, .LBB96_13
// %bb.12:
	mov	r0, rsp
	mul	r0, 4
	add	r0, x10
add	r0, -1
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, r0
	rem	r2, 4
	div	r2, 2
	div	r0, 4
	mov	r0, [r0]
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	div	r0, r2
	rem	r0, 256
	jne	r0, 48, .LBB96_13
.LBB96_9:
	mov	t4, 0
.LBB96_15:
	mov	t2, 0
	mov	r0, 0
	mov	r6, 0
	jg	x11, x10, .LBB96_19
	jmp	.LBB96_20
.LBB96_14:
	inline execute store success score r0 vm_regs unless score x4 vm_regs matches 0
	inline execute store success score r1 vm_regs unless score x2 vm_regs matches 0
	add	r1, r0
	mov	t4, 0
	jz	r1, .LBB96_15
// %bb.16:
	mov	t2, 0
	mov	r0, 0
	mov	r6, 0
	jne	x3, 16, .LBB96_18
// %bb.17:
	mov	r6, 88
	inline execute if score x5 vm_regs matches 0 run scoreboard players set r6 vm_regs 120
	mov	r7, 48
	mov	r0, 2
	mov	t4, 1
	mov	t2, 1
.LBB96_18:
	jle	x11, x10, .LBB96_20
.LBB96_19:
	mov	r4, x11
	sub	r4, x10
	jmp	.LBB96_21
.LBB96_13:
	mov	t2, 0
	mov	r7, 48
	mov	t4, 1
	mov	r0, 1
	mov	r6, 0
	jg	x11, x10, .LBB96_19
.LBB96_20:
	mov	r4, 0
.LBB96_21:
	mov	r1, [rsp+34]
	mov	r5, r4
	inline execute if score x11 vm_regs matches ..-1 run scoreboard players set r5 vm_regs 0
	mov	t0, 0
	jg	x11, -1, .LBB96_23
// %bb.22:
	mov	t0, [rsp+33]
.LBB96_23:
	mov	r2, r5
	add	r2, x10
	mov	r3, t3
	rem	r3, 2
	add	r3, r3
	mov	t5, t3
	sub	t5, r3
	add	t5, r2
	add	t5, r0
add	t5, 1
	mov	r0, r1
	sub	r0, t5
	mov	r3, r0
	inline execute if score r1 vm_regs <= t5 vm_regs run scoreboard players set r3 vm_regs 0
	mov	r1, x0
	rem	r1, 2
	mov	r2, t0
	rem	r2, 2
	mul	r2, r1
	mov	t5, t0
	add	t5, x0
	sub	t5, r2
	mov	r2, x1
add	r2, 4
	mov	r1, x1
add	r1, 8
	jnz	t5, .LBB96_33
// %bb.24:
	jl	r3, 1, .LBB96_33
// %bb.25:
	mov	t6, r2
	div	t6, 4
	mov	x4, [t6]
	mov	t5, r1
	div	t5, 4
	mov	x3, [t5]
	jz	x4, .LBB96_27
// %bb.26:
	mov	t7, x1
	div	t7, 4
	mov	rax, r0
	mov	x2, x3
add	x2, 1
	jz	x4, .LBB96_32
.LBB96_30:                              // %.preheader20
add	x4, -2147483648
	mov	x5, x2
add	x5, -2147483648
	jge	x5, x4, .LBB96_32
// %bb.31:
	mov	x2, [t7]
	add	x2, x3
	mov	x3, x2
	rem	x3, 2
	mul	x3, 255
add	x3, 1
	mov	x4, x2
	rem	x4, 4
	div	x2, 4
	mov	x5, [x2]
	div	x4, 2
	mul	x4, 65535
add	x4, 1
	mul	x4, x3
	mov	x3, x5
	div	x3, x4
	rem	x3, 256
	mov	x6, 32
	sub	x6, x3
	mul	x6, x4
	add	x6, x5
	mov	[x2], x6
	mov	x2, [t5]
add	x2, 1
.LBB96_32:                              // =>This Inner Loop Header: Depth=1
	mov	[t5], x2
	jle	rax, 1, .LBB96_33
// %bb.28:                              //   in Loop: Header=BB96_32 Depth=1
	mov	x4, [t6]
add	rax, -1
	mov	x3, x2
add	x2, 1
	jnz	x4, .LBB96_30
	jmp	.LBB96_32
.LBB96_27:
	add	x3, r3
	mov	[t5], x3
.LBB96_33:                              // %.loopexit21
	jz	t3, .LBB96_34
// %bb.38:
	jnz	t4, .LBB96_39
.LBB96_43:
	jnz	t2, .LBB96_44
.LBB96_48:
	jz	x0, .LBB96_49
	jmp	.LBB96_59
.LBB96_34:
	mov	t3, r2
	div	t3, 4
	mov	t5, [t3]
	jz	t5, .LBB96_37
// %bb.35:
	mov	t3, r1
	div	t3, 4
	mov	t3, [t3]
add	t5, -2147483648
	mov	t6, t3
add	t6, -2147483647
	jge	t6, t5, .LBB96_37
// %bb.36:
	mov	t5, x1
	div	t5, 4
	mov	t5, [t5]
	add	t5, t3
	mov	t3, t5
	rem	t3, 2
	mul	t3, 255
add	t3, 1
	mov	t6, t5
	rem	t6, 4
	div	t6, 2
	div	t5, 4
	mov	t7, [t5]
	mul	t6, 65535
add	t6, 1
	mul	t6, t3
	rem	t1, 256
	mov	t3, t7
	div	t3, t6
	rem	t3, 256
	sub	t1, t3
	mul	t1, t6
	add	t1, t7
	mov	[t5], t1
.LBB96_37:
	mov	t1, r1
	div	t1, 4
	mov	t3, [t1]
add	t3, 1
	mov	[t1], t3
	jz	t4, .LBB96_43
.LBB96_39:
	mov	t1, r2
	div	t1, 4
	mov	t3, [t1]
	jz	t3, .LBB96_42
// %bb.40:
	mov	t1, r1
	div	t1, 4
	mov	t1, [t1]
add	t3, -2147483648
	mov	t4, t1
add	t4, -2147483647
	jge	t4, t3, .LBB96_42
// %bb.41:
	mov	t3, x1
	div	t3, 4
	mov	t3, [t3]
	add	t3, t1
	mov	t1, t3
	rem	t1, 2
	mul	t1, 255
add	t1, 1
	mov	t4, t3
	rem	t4, 4
	div	t4, 2
	div	t3, 4
	mov	t5, [t3]
	mul	t4, 65535
add	t4, 1
	mul	t4, t1
	rem	r7, 256
	mov	t1, t5
	div	t1, t4
	rem	t1, 256
	sub	r7, t1
	mul	r7, t4
	add	r7, t5
	mov	[t3], r7
.LBB96_42:
	mov	r7, r1
	div	r7, 4
	mov	t1, [r7]
add	t1, 1
	mov	[r7], t1
	jz	t2, .LBB96_48
.LBB96_44:
	mov	r7, r2
	div	r7, 4
	mov	t1, [r7]
	jz	t1, .LBB96_47
// %bb.45:
	mov	r7, r1
	div	r7, 4
	mov	r7, [r7]
add	t1, -2147483648
	mov	t2, r7
add	t2, -2147483647
	jge	t2, t1, .LBB96_47
// %bb.46:
	mov	t1, x1
	div	t1, 4
	mov	t1, [t1]
	add	t1, r7
	mov	r7, t1
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t2, t1
	rem	t2, 4
	div	t2, 2
	div	t1, 4
	mov	t3, [t1]
	mul	t2, 65535
add	t2, 1
	mul	t2, r7
	rem	r6, 256
	mov	r7, t3
	div	r7, t2
	rem	r7, 256
	sub	r6, r7
	mul	r6, t2
	add	r6, t3
	mov	[t1], r6
.LBB96_47:
	mov	r6, r1
	div	r6, 4
	mov	r7, [r6]
add	r7, 1
	mov	[r6], r7
	jnz	x0, .LBB96_59
.LBB96_49:
	jz	t0, .LBB96_59
// %bb.50:
	jl	r3, 1, .LBB96_59
// %bb.51:
	mov	r7, r2
	div	r7, 4
	mov	t4, [r7]
	mov	r6, r1
	div	r6, 4
	mov	t3, [r6]
	jz	t4, .LBB96_53
// %bb.52:
	mov	t0, x1
	div	t0, 4
	mov	t1, r0
	mov	t2, t3
add	t2, 1
	jz	t4, .LBB96_58
.LBB96_56:                              // %.preheader18
add	t4, -2147483648
	mov	t5, t2
add	t5, -2147483648
	jge	t5, t4, .LBB96_58
// %bb.57:
	mov	t2, [t0]
	add	t2, t3
	mov	t3, t2
	rem	t3, 2
	mul	t3, 255
add	t3, 1
	mov	t4, t2
	rem	t4, 4
	div	t2, 4
	mov	t5, [t2]
	div	t4, 2
	mul	t4, 65535
add	t4, 1
	mul	t4, t3
	mov	t3, t5
	div	t3, t4
	rem	t3, 256
	mov	t6, 48
	sub	t6, t3
	mul	t6, t4
	add	t6, t5
	mov	[t2], t6
	mov	t2, [r6]
add	t2, 1
.LBB96_58:                              // =>This Inner Loop Header: Depth=1
	mov	[r6], t2
	jle	t1, 1, .LBB96_59
// %bb.54:                              //   in Loop: Header=BB96_58 Depth=1
	mov	t4, [r7]
add	t1, -1
	mov	t3, t2
add	t2, 1
	jnz	t4, .LBB96_56
	jmp	.LBB96_58
.LBB96_53:
	add	t3, r3
	mov	[r6], t3
.LBB96_59:                              // %.loopexit19
	jl	r5, 1, .LBB96_68
// %bb.60:
	mov	r7, r2
	div	r7, 4
	mov	t2, [r7]
	mov	r6, r1
	div	r6, 4
	mov	t1, [r6]
	jz	t2, .LBB96_62
// %bb.61:
	mov	r5, x1
	div	r5, 4
	mov	t0, t1
add	t0, 1
	jz	t2, .LBB96_67
.LBB96_65:                              // %.preheader16
add	t2, -2147483648
	mov	t3, t0
add	t3, -2147483648
	jge	t3, t2, .LBB96_67
// %bb.66:
	mov	t0, [r5]
	add	t0, t1
	mov	t1, t0
	rem	t1, 2
	mul	t1, 255
add	t1, 1
	mov	t2, t0
	rem	t2, 4
	div	t0, 4
	mov	t3, [t0]
	div	t2, 2
	mul	t2, 65535
add	t2, 1
	mul	t2, t1
	mov	t1, t3
	div	t1, t2
	rem	t1, 256
	mov	t4, 48
	sub	t4, t1
	mul	t4, t2
	add	t4, t3
	mov	[t0], t4
	mov	t0, [r6]
add	t0, 1
.LBB96_67:                              // =>This Inner Loop Header: Depth=1
	mov	[r6], t0
	jle	r4, 1, .LBB96_68
// %bb.63:                              //   in Loop: Header=BB96_67 Depth=1
	mov	t2, [r7]
add	r4, -1
	mov	t1, t0
add	t0, 1
	jnz	t2, .LBB96_65
	jmp	.LBB96_67
.LBB96_62:
	add	t1, r5
	mov	[r6], t1
.LBB96_68:                              // %.loopexit17
	jl	x10, 1, .LBB96_77
// %bb.69:
	mov	r5, r2
	div	r5, 4
	mov	t2, [r5]
	mov	r4, r1
	div	r4, 4
	mov	t0, [r4]
	jz	t2, .LBB96_71
// %bb.70:                              // %.preheader14.preheader
	mov	r6, rsp
	mul	r6, 4
add	r6, -1
	mov	r7, x1
	div	r7, 4
	mov	t1, t0
add	t1, 1
	jz	t2, .LBB96_76
.LBB96_74:                              // %.preheader14
add	t2, -2147483648
	mov	t3, t1
add	t3, -2147483648
	jge	t3, t2, .LBB96_76
// %bb.75:
	mov	t1, r6
	add	t1, x10
	mov	t2, t1
	rem	t2, 2
	mul	t2, 255
add	t2, 1
	mov	t3, t1
	rem	t3, 4
	div	t3, 2
	mul	t3, 65535
	div	t1, 4
	mov	t1, [t1]
	mov	t4, [r7]
add	t3, 1
	mul	t3, t2
	div	t1, t3
	add	t4, t0
	rem	t1, 256
	mov	t0, t4
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t2, t4
	rem	t2, 4
	div	t2, 2
	div	t4, 4
	mov	t3, [t4]
	mul	t2, 65535
add	t2, 1
	mul	t2, t0
	rem	t1, 256
	mov	t0, t3
	div	t0, t2
	rem	t0, 256
	sub	t1, t0
	mul	t1, t2
	add	t1, t3
	mov	[t4], t1
	mov	t1, [r4]
add	t1, 1
.LBB96_76:                              // =>This Inner Loop Header: Depth=1
	mov	[r4], t1
	jle	x10, 1, .LBB96_77
// %bb.72:                              //   in Loop: Header=BB96_76 Depth=1
	mov	t2, [r5]
add	x10, -1
	mov	t0, t1
add	t1, 1
	jnz	t2, .LBB96_74
	jmp	.LBB96_76
.LBB96_71:
	add	t0, x10
	mov	[r4], t0
.LBB96_77:                              // %.loopexit15
	jz	x0, .LBB96_87
// %bb.78:                              // %.loopexit15
	jl	r3, 1, .LBB96_87
// %bb.79:
	div	r2, 4
	mov	r5, [r2]
	div	r1, 4
	mov	r4, [r1]
	jz	r5, .LBB96_81
// %bb.80:
	div	x1, 4
	mov	r3, r4
add	r3, 1
	jz	r5, .LBB96_86
.LBB96_84:                              // %.preheader
add	r5, -2147483648
	mov	r6, r3
add	r6, -2147483648
	jge	r6, r5, .LBB96_86
// %bb.85:
	mov	r3, [x1]
	add	r3, r4
	mov	r4, r3
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r3
	rem	r5, 4
	div	r3, 4
	mov	r6, [r3]
	div	r5, 2
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	mov	r4, r6
	div	r4, r5
	rem	r4, 256
	mov	r7, 32
	sub	r7, r4
	mul	r7, r5
	add	r7, r6
	mov	[r3], r7
	mov	r3, [r1]
add	r3, 1
.LBB96_86:                              // =>This Inner Loop Header: Depth=1
	mov	[r1], r3
	jle	r0, 1, .LBB96_87
// %bb.82:                              //   in Loop: Header=BB96_86 Depth=1
	mov	r5, [r2]
add	r0, -1
	mov	r4, r3
add	r3, 1
	jnz	r5, .LBB96_84
	jmp	.LBB96_86
.LBB96_81:
	add	r4, r3
	mov	[r1], r4
.LBB96_87:                              // %.loopexit
	mov	x14, [rsp+16]                   // 4-byte Reload
	mov	x13, [rsp+17]                   // 4-byte Reload
	mov	x12, [rsp+18]                   // 4-byte Reload
	mov	x11, [rsp+19]                   // 4-byte Reload
	mov	x10, [rsp+20]                   // 4-byte Reload
	mov	x9, [rsp+21]                    // 4-byte Reload
	mov	x8, [rsp+22]                    // 4-byte Reload
	mov	x7, [rsp+23]                    // 4-byte Reload
	mov	x6, [rsp+24]                    // 4-byte Reload
	mov	x5, [rsp+25]                    // 4-byte Reload
	mov	x4, [rsp+26]                    // 4-byte Reload
	mov	x3, [rsp+27]                    // 4-byte Reload
	mov	x2, [rsp+28]                    // 4-byte Reload
	mov	x1, [rsp+29]                    // 4-byte Reload
	mov	x0, [rsp+30]                    // 4-byte Reload
add	rsp, 31
	ret
// -- End function
// -- Begin function gcvt_fast
gcvt_fast:                              // @gcvt_fast
// %bb.0:
	jz	r3, .LBB97_9
// %bb.1:
	jle	r2, 0, .LBB97_8
// %bb.2:
sub	rsp, 25
	mov	[rsp+24], x0                    // 4-byte Spill
	mov	[rsp+23], x1                    // 4-byte Spill
	mov	[rsp+22], x2                    // 4-byte Spill
	mov	[rsp+21], x3                    // 4-byte Spill
	mov	[rsp+20], x4                    // 4-byte Spill
	mov	[rsp+19], x5                    // 4-byte Spill
	mov	[rsp+18], x6                    // 4-byte Spill
	mov	[rsp+17], x7                    // 4-byte Spill
	mov	[rsp+16], x8                    // 4-byte Spill
	mov	x0, r1
	mov	x1, r0
	mov	x5, r2
	mov	x4, r3
	mov	r2, r0
	mov	r3, r1
	call	__unorddf2
	jnz	rax, .LBB97_106
// %bb.3:
	mov	r0, x0
	div	r0, 1073741824
	div	r0, 2
	mul	r0, -2147483648
	mov	r1, x0
	sub	r1, r0
	mov	r2, -1
	mov	r3, 2146435071
	mov	r0, x1
	call	__gtdf2
	mov	r2, 0
	mov	r3, 0
	jge	rax, 1, .LBB97_10
// %bb.4:
	mov	r0, x1
	mov	r1, x0
	call	__ltdf2
	mov	x2, x4
	jg	rax, -1, .LBB97_6
// %bb.5:
	mov	r0, x4
	mov	x2, x4
add	x2, 1
	mov	r1, x4
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, x4
	rem	r2, 4
	div	r2, 2
	div	r0, 4
	mov	r3, [r0]
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	mov	r1, 45
	mov	r4, r3
	div	r4, r2
	rem	r4, 256
	sub	r1, r4
	mul	r1, r2
	add	r1, r3
	mov	[r0], r1
add	x0, -2147483648
.LBB97_6:
	mov	r2, 0
	mov	r3, 0
	mov	x3, 0
	mov	r0, x1
	mov	r1, x0
	call	__nedf2
	jnz	rax, .LBB97_13
// %bb.7:
	mov	r0, x2
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r1, x2
	rem	r1, 4
	div	r1, 2
	mov	r2, x2
	div	r2, 4
	mov	r3, [r2]
	mul	r1, 65535
add	r1, 1
	mul	r1, r0
	mov	r0, 48
	mov	r4, r3
	div	r4, r1
	rem	r4, 256
	sub	r0, r4
	mul	r0, r1
	add	r0, r3
add	x2, 1
	mov	[r2], r0
	mov	r0, x2
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r1, x2
	rem	r1, 4
	div	x2, 4
	mov	r2, [x2]
	div	r1, 2
	mul	r1, 65535
add	r1, 1
	mul	r1, r0
	mov	r0, r2
	div	r0, r1
	rem	r0, 256
	sub	x3, r0
	mul	x3, r1
	add	x3, r2
	mov	[x2], x3
	mov	r3, x4
	jmp	.LBB97_100
.LBB97_8:
	mov	r0, r3
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r1, r3
	rem	r1, 4
	div	r1, 2
	mov	r2, r3
	div	r2, 4
	mov	r4, [r2]
	mul	r1, 65535
add	r1, 1
	mul	r1, r0
	mov	r0, 0
	mov	r5, r4
	div	r5, r1
	rem	r5, 256
	sub	r0, r5
	mul	r0, r1
	add	r0, r4
	mov	[r2], r0
.LBB97_9:
	mov	rax, r3
	ret
.LBB97_10:
	mov	x2, 0
	mov	r0, x1
	mov	r1, x0
	call	__ltdf2
	mov	r3, x4
	mov	r0, x4
	jg	rax, -1, .LBB97_12
// %bb.11:
	mov	r0, r3
add	r0, 1
	mov	r1, r3
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, r3
	rem	r2, 4
	div	r2, 2
	mov	r4, r3
	div	r4, 4
	mov	r5, [r4]
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	mov	r1, 45
	mov	r6, r5
	div	r6, r2
	rem	r6, 256
	sub	r1, r6
	mul	r1, r2
	add	r1, r5
	mov	[r4], r1
.LBB97_12:
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, r0
	rem	r2, 4
	div	r2, 2
	mov	r4, r0
	div	r4, 4
	mov	r5, [r4]
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	mov	r1, 105
	mov	r6, r5
	div	r6, r2
	rem	r6, 256
	sub	r1, r6
	mul	r1, r2
	add	r1, r5
	mov	r2, r0
add	r2, 1
	mov	[r4], r1
	mov	r1, r2
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r4, r2
	rem	r4, 4
	div	r4, 2
	div	r2, 4
	mov	r5, [r2]
	mul	r4, 65535
add	r4, 1
	mul	r4, r1
	mov	r1, 110
	mov	r6, r5
	div	r6, r4
	rem	r6, 256
	sub	r1, r6
	mul	r1, r4
	add	r1, r5
	mov	r4, r0
add	r4, 2
	mov	[r2], r1
	mov	r1, r4
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, r4
	rem	r2, 4
	div	r2, 2
	div	r4, 4
	mov	r5, [r4]
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	mov	r1, 102
	mov	r6, r5
	div	r6, r2
	rem	r6, 256
	sub	r1, r6
	mul	r1, r2
	add	r1, r5
add	r0, 3
	mov	[r4], r1
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, r0
	rem	r2, 4
	div	r0, 4
	mov	r4, [r0]
	div	r2, 2
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	mov	r1, r4
	div	r1, r2
	rem	r1, 256
	sub	x2, r1
	mul	x2, r2
	add	x2, r4
	mov	[r0], x2
	jmp	.LBB97_100
.LBB97_13:
	mov	r1, x5
add	r1, -2147483648
	mov	x6, x5
	inline execute if score r1 vm_regs matches -2147483585.. run scoreboard players set x6 vm_regs 63
	mov	r2, 0
	mov	r3, 0
	mov	r0, x1
	mov	r1, x0
	call	__ltdf2
	jl	rax, 0, .LBB97_31
// %bb.14:
	mov	r2, -4194304
	mov	r3, 1105199103
	mov	r0, x1
	mov	r1, x0
	call	__gtdf2
	jg	rax, 0, .LBB97_31
// %bb.15:
	mov	r0, x1
	mov	r1, x0
	call	__fixdfsi
	mov	x7, rax
	mov	r0, rax
	call	__floatsidf
	mov	r3, t0
	mov	r0, x1
	mov	r1, x0
	mov	r2, rax
	call	__nedf2
	jnz	rax, .LBB97_21
// %bb.16:
	mov	r1, x7
	mov	r0, x7
add	r0, -2147483648
	jl	r0, -2147483638, .LBB97_80
// %bb.17:                              // %.preheader38.preheader
	mov	r0, 0
	mov	r2, r1
.LBB97_18:                              // %.preheader38
                                        // =>This Inner Loop Header: Depth=1
	mov	r3, r2
	div	r3, 2
	mov	r4, r3
	div	r4, 1073741824
	mul	r4, -2147483648
	sub	r3, r4
	div	r3, 10
	mov	r4, r2
	mov	r5, r2
	mov	r2, r3
	mul	r2, 2
	mul	r3, 20
	sub	r4, r3
add	r4, -2147483648
	inline execute store success score r3 vm_regs if score r4 vm_regs matches -2147483638..
	add	r3, r2
add	r5, -2147483648
add	r0, 1
	mov	r2, r3
	jg	r5, -2147483549, .LBB97_18
// %bb.19:
	jge	r0, x6, .LBB97_31
// %bb.20:
	mov	r3, x4
	jmp	.LBB97_81
.LBB97_21:
	je	x5, 1, .LBB97_31
// %bb.22:
	mov	r2, -8388608
	mov	r3, 1104150527
	mov	r0, x1
	mov	r1, x0
	call	__ledf2
	jg	rax, 0, .LBB97_31
// %bb.23:
	mov	r0, x1
	mov	r1, x0
	mov	r2, x1
	mov	r3, x0
	call	__adddf3
	mov	x8, x2
	mov	x2, rax
	mov	x3, t0
	mov	r0, rax
	mov	r1, t0
	call	__fixdfsi
	mov	x7, x6
	mov	x6, rax
	mov	r0, rax
	call	__floatsidf
	mov	r3, t0
	mov	r0, x2
	mov	x2, x8
	mov	r1, x3
	mov	x3, 0
	mov	r2, rax
	call	__nedf2
	mov	r1, x6
	mov	x6, x7
	jnz	rax, .LBB97_31
// %bb.24:
	mov	r0, r1
	rem	r0, 2
	jz	r0, .LBB97_31
// %bb.25:
	mov	r2, r1
	div	r2, 1073741824
	div	r2, 2
	mov	r0, r1
	sub	r0, r2
	div	r0, 2
	mov	r3, r0
add	r3, -2147483648
	mov	r2, 1
	jl	r3, -2147483638, .LBB97_28
// %bb.26:                              // %.preheader42.preheader
	mov	r3, r0
.LBB97_27:                              // %.preheader42
                                        // =>This Inner Loop Header: Depth=1
	mov	r4, r3
	div	r4, 2
	mov	r5, r4
	div	r5, 1073741824
	mul	r5, -2147483648
	sub	r4, r5
	div	r4, 10
	mov	r5, r3
	mov	r6, r3
	mov	r3, r4
	mul	r3, 2
	mul	r4, 20
	sub	r5, r4
add	r5, -2147483648
	inline execute store success score r4 vm_regs if score r5 vm_regs matches -2147483638..
	add	r4, r3
add	r6, -2147483648
add	r2, 1
	mov	r3, r4
	jg	r6, -2147483549, .LBB97_27
.LBB97_28:                              // %.loopexit43
	jge	r2, x6, .LBB97_31
// %bb.29:
add	r1, -2147483647
	jge	r1, -2147483645, .LBB97_101
// %bb.30:
	mov	r0, x2
add	r0, 1
	mov	r1, x2
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, x2
	rem	r2, 4
	div	r2, 2
	div	x2, 4
	mov	r3, [x2]
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	mov	r1, 48
	mov	r4, r3
	div	r4, r2
	rem	r4, 256
	sub	r1, r4
	mul	r1, r2
	add	r1, r3
	mov	[x2], r1
	mov	r3, x4
	jmp	.LBB97_105
.LBB97_31:
	mov	r2, 0
	mov	r3, 1076101120
	mov	r0, x1
	mov	r1, x0
	call	__gedf2
	jl	rax, 0, .LBB97_34
// %bb.32:                              // %.preheader34.preheader
	mov	x3, 0
.LBB97_33:                              // %.preheader34
                                        // =>This Inner Loop Header: Depth=1
	mov	r2, -1717986918
	mov	r3, 1069128089
	mov	r0, x1
	mov	r1, x0
	call	__muldf3
	mov	x1, rax
	mov	x0, t0
	mov	r2, 0
	mov	r3, 1076101120
add	x3, 1
	mov	r0, rax
	mov	r1, t0
	call	__ltdf2
	jge	rax, 0, .LBB97_33
.LBB97_34:                              // %.loopexit35
	mov	r2, 0
	mov	r3, 1072693248
	mov	x7, 0
	mov	r0, x1
	mov	r1, x0
	call	__ltdf2
	jg	rax, -1, .LBB97_36
.LBB97_35:                              // %.preheader32
                                        // =>This Inner Loop Header: Depth=1
	mov	r2, 0
	mov	r3, 1076101120
	mov	r0, x1
	mov	r1, x0
	call	__muldf3
	mov	x1, rax
	mov	x0, t0
	mov	r2, 0
	mov	r3, 1072693248
add	x3, -1
	mov	r0, rax
	mov	r1, t0
	call	__ltdf2
	jl	rax, 0, .LBB97_35
.LBB97_36:                              // %.loopexit33
	mov	x8, x6
add	x8, 1
.LBB97_37:                              // =>This Inner Loop Header: Depth=1
	mov	r0, x1
	mov	r1, x0
	call	__fixdfsi
	mov	r0, rax
	mov	r1, rsp
	mul	r1, 4
	add	r1, x7
add	r0, 48
	mov	r2, r1
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r1
	rem	r3, 4
	div	r3, 2
	div	r1, 4
	mov	r4, [r1]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	rem	r0, 256
	mov	r2, r4
	div	r2, r3
	rem	r2, 256
	sub	r0, r2
	mul	r0, r3
	add	r0, r4
	mov	[r1], r0
	mov	r0, rax
	call	__floatsidf
	mov	r3, t0
	mov	r0, x1
	mov	r1, x0
	mov	r2, rax
	call	__subdf3
	mov	r2, 0
	mov	r3, 1076101120
	mov	r1, t0
	mov	r0, rax
	call	__muldf3
add	x7, 1
	mov	x1, rax
	mov	x0, t0
	jne	x8, x7, .LBB97_37
// %bb.38:
	mov	x7, rsp
	mul	x7, 4
	add	x7, x6
	mov	r1, x7
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, x7
	rem	r2, 4
	div	r2, 2
	mov	r0, x7
	div	r0, 4
	mov	r0, [r0]
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	div	r0, r2
	rem	r0, 256
	mul	r0, 16777216
	div	r0, 16777216
	jle	r0, 53, .LBB97_45
.LBB97_39:                              // %.preheader172
	mov	r0, x6
add	r0, -1
	mov	r3, x4
.LBB97_40:                              // =>This Inner Loop Header: Depth=1
	mov	r1, rsp
	mul	r1, 4
	add	r1, r0
	mov	r2, r1
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r4, r1
	rem	r4, 4
	div	r4, 2
	div	r1, 4
	mov	r1, [r1]
	mul	r4, 65535
add	r4, 1
	mul	r4, r2
	div	r1, r4
	rem	r1, 256
	jne	r1, 57, .LBB97_49
// %bb.41:                              //   in Loop: Header=BB97_40 Depth=1
	mov	r1, rsp
	mul	r1, 4
	add	r1, r0
	mov	r2, r1
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r4, r1
	rem	r4, 4
	div	r1, 4
	mov	r5, [r1]
	div	r4, 2
	mul	r4, 65535
add	r4, 1
	mul	r4, r2
	mov	r2, r5
	div	r2, r4
	rem	r2, 256
	mov	r6, 48
	sub	r6, r2
	mul	r6, r4
	add	r6, r5
	mov	r2, r0
add	r0, -1
add	r2, 1
	mov	[r1], r6
	jg	r2, 1, .LBB97_40
// %bb.42:
	mov	r0, x6
.LBB97_43:                              // %.preheader31
                                        // =>This Inner Loop Header: Depth=1
	mov	r1, r0
	mov	r2, rsp
	mul	r2, 4
	add	r2, r0
	mov	r4, r2
add	r4, -1
	mov	r5, r4
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r4
	rem	r6, 4
	div	r6, 2
	div	r4, 4
	mov	r4, [r4]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r4, r6
	rem	r4, 256
	mov	r5, r2
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r2
	rem	r6, 4
	div	r6, 2
	div	r2, 4
	mov	r7, [r2]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	rem	r4, 256
	mov	r5, r7
	div	r5, r6
	rem	r5, 256
	sub	r4, r5
	mul	r4, r6
	add	r4, r7
	mov	[r2], r4
add	r0, -1
	jg	r1, 1, .LBB97_43
// %bb.44:
	mov	r0, rsp
	mul	r0, 4
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, r0
	rem	r2, 4
	div	r2, 2
	div	r0, 4
	mov	r4, [r0]
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	mov	r1, 49
	mov	r5, r4
	div	r5, r2
	rem	r5, 256
	sub	r1, r5
	mul	r1, r2
	add	r1, r4
	mov	[r0], r1
add	x3, 1
	jmp	.LBB97_51
.LBB97_45:
	jne	r0, 53, .LBB97_50
// %bb.46:
	mov	r2, -400107883
	mov	r3, 1041313291
	mov	r0, x1
	mov	r1, x0
	call	__gtdf2
	jg	rax, 0, .LBB97_39
// %bb.47:
add	x7, -1
	mov	r0, x7
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r1, x7
	rem	r1, 4
	div	r1, 2
	div	x7, 4
	mov	r2, [x7]
	mul	r1, 65535
add	r1, 1
	mul	r1, r0
	div	r2, r1
	rem	r2, 256
	rem	r2, 2
	jnz	r2, .LBB97_39
.LBB97_50:
	mov	r3, x4
	jmp	.LBB97_51
.LBB97_49:
	mov	r2, rsp
	mul	r2, 4
	add	r2, r0
add	r1, 1
	mov	r0, r2
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r4, r2
	rem	r4, 4
	div	r4, 2
	div	r2, 4
	mov	r5, [r2]
	mul	r4, 65535
add	r4, 1
	mul	r4, r0
	rem	r1, 256
	mov	r0, r5
	div	r0, r4
	rem	r0, 256
	sub	r1, r0
	mul	r1, r4
	add	r1, r5
	mov	[r2], r1
.LBB97_51:
	mov	r0, x6
	je	x5, 1, .LBB97_56
// %bb.52:                              // %.preheader29.preheader
	mov	r1, x6
add	r1, -1
.LBB97_53:                              // %.preheader29
                                        // =>This Inner Loop Header: Depth=1
	mov	r0, rsp
	mul	r0, 4
	add	r0, r1
	mov	r2, r0
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r4, r0
	rem	r4, 4
	div	r4, 2
	div	r0, 4
	mov	r0, [r0]
	mul	r4, 65535
add	r4, 1
	mul	r4, r2
	div	r0, r4
	rem	r0, 256
	jne	r0, 48, .LBB97_63
// %bb.54:                              //   in Loop: Header=BB97_53 Depth=1
	mov	r0, r1
add	r1, -1
add	r0, 1
	jg	r0, 2, .LBB97_53
// %bb.55:
	mov	r0, 1
.LBB97_56:                              // %.loopexit30
	jl	x3, -4, .LBB97_58
// %bb.57:                              // %.loopexit30
	jl	x3, x6, .LBB97_65
.LBB97_58:
	mov	r0, rsp
	mul	r0, 4
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, r0
	rem	r2, 4
	div	r2, 2
	div	r0, 4
	mov	r0, [r0]
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	div	r0, r2
	rem	r0, 256
	mov	r1, x2
add	r1, 1
	mov	r2, x2
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r4, x2
	rem	r4, 4
	div	r4, 2
	div	x2, 4
	mov	r5, [x2]
	mul	r4, 65535
add	r4, 1
	mul	r4, r2
	rem	r0, 256
	mov	r2, r5
	div	r2, r4
	rem	r2, 256
	sub	r0, r2
	mul	r0, r4
	add	r0, r5
	mov	[x2], r0
	mov	x2, r1
.LBB97_59:                              // %.loopexit28
	mov	r0, x2
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r1, x2
	rem	r1, 4
	div	r1, 2
	mov	r2, x2
	div	r2, 4
	mov	r4, [r2]
	mul	r1, 65535
add	r1, 1
	mul	r1, r0
	mov	r0, 101
	mov	r5, r4
	div	r5, r1
	rem	r5, 256
	sub	r0, r5
	mul	r0, r1
	add	r0, r4
	mov	[r2], r0
	mov	r0, 43
	inline execute unless score x3 vm_regs matches 0.. run scoreboard players set r0 vm_regs 45
	jg	x3, -1, .LBB97_61
// %bb.60:
	mov	r1, 0
	sub	r1, x3
	mov	x3, r1
.LBB97_61:
	mov	r1, x2
add	r1, 1
	mov	r2, r1
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r4, r1
	rem	r4, 4
	div	r4, 2
	div	r1, 4
	mov	r5, [r1]
	mul	r4, 65535
add	r4, 1
	mul	r4, r2
	rem	r0, 256
	mov	r2, r5
	div	r2, r4
	rem	r2, 256
	sub	r0, r2
	mul	r0, r4
	add	r0, r5
	mov	[r1], r0
	jge	x3, 10, .LBB97_74
// %bb.62:
	mov	r0, x2
add	x2, 2
add	r0, 3
	mov	r1, x2
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, x2
	rem	r2, 4
	div	r2, 2
	div	x2, 4
	mov	r4, [x2]
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	mov	r1, 48
	mov	r5, r4
	div	r5, r2
	rem	r5, 256
	sub	r1, r5
	mul	r1, r2
	add	r1, r4
	mov	[x2], r1
	jmp	.LBB97_79
.LBB97_63:
	mov	r0, r1
add	r0, 1
	jl	x3, -4, .LBB97_89
// %bb.64:
	jge	x3, x6, .LBB97_89
.LBB97_65:
	jl	x3, 0, .LBB97_85
// %bb.66:                              // %.preheader136.preheader
	mov	r4, 0
	jmp	.LBB97_68
.LBB97_67:                              //   in Loop: Header=BB97_68 Depth=1
	mov	r1, x2
add	r1, 1
	mov	r5, x2
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, x2
	rem	r6, 4
	div	r6, 2
	div	x2, 4
	mov	r7, [x2]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	rem	r4, 256
	mov	r5, r7
	div	r5, r6
	rem	r5, 256
	sub	r4, r5
	mul	r4, r6
	add	r4, r7
	mov	[x2], r4
	mov	r4, r2
add	r4, 1
	mov	x2, r1
	je	r2, x3, .LBB97_70
.LBB97_68:                              // %.preheader136
                                        // =>This Inner Loop Header: Depth=1
	mov	r2, r4
	mov	r4, 48
	jge	r2, r0, .LBB97_67
// %bb.69:                              //   in Loop: Header=BB97_68 Depth=1
	mov	r1, rsp
	mul	r1, 4
	add	r1, r2
	mov	r5, r1
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r1
	rem	r6, 4
	div	r6, 2
	div	r1, 4
	mov	r4, [r1]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r4, r6
	rem	r4, 256
	jmp	.LBB97_67
.LBB97_70:
	mov	r2, x3
add	r2, 1
	jle	r0, r2, .LBB97_99
// %bb.71:
	mov	r2, r1
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r4, r1
	rem	r4, 4
	div	r4, 2
	mov	r5, r1
	div	r5, 4
	mov	r6, [r5]
	mul	r4, 65535
add	r4, 1
	mul	r4, r2
	mov	r2, 46
	mov	r7, r6
	div	r7, r4
	rem	r7, 256
	sub	r2, r7
	mul	r2, r4
	add	r2, r6
	mov	[r5], r2
	sub	r0, x3
	mov	r2, rsp
	mul	r2, 4
	add	r2, x3
	mov	r4, 1
.LBB97_72:                              // =>This Inner Loop Header: Depth=1
	mov	r5, r1
	mov	r6, r2
	add	r6, r4
	add	r5, r4
	mov	r7, r6
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r6
	rem	t0, 4
	div	t0, 2
	div	r6, 4
	mov	r6, [r6]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	div	r6, t0
	rem	r6, 256
	mov	r7, r5
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r5
	rem	t0, 4
	div	t0, 2
	div	r5, 4
	mov	t1, [r5]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	rem	r6, 256
	mov	r7, t1
	div	r7, t0
	rem	r7, 256
	sub	r6, r7
	mul	r6, t0
	add	r6, t1
add	r4, 1
	mov	[r5], r6
	jne	r0, r4, .LBB97_72
// %bb.73:                              // %.loopexit22.loopexit
	add	r1, r4
	jmp	.LBB97_99
.LBB97_74:                              // %.preheader.preheader
	mov	r1, x2
add	r1, 2
	mov	r2, 0
	mov	r4, x3
.LBB97_75:                              // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r0, r4
	div	r4, 2
	mov	r5, r4
	div	r5, 1073741824
	mul	r5, -2147483648
	sub	r4, r5
	div	r4, 10
	mov	r5, x2
	mov	r6, r4
	mul	r6, 2
	mul	r4, 20
	mov	r7, r0
	sub	r7, r4
add	r7, -2147483648
	inline execute store success score r4 vm_regs if score r7 vm_regs matches -2147483638..
	add	r4, r6
	add	r5, r2
	mov	r6, r4
	rem	r6, 10
add	r5, 2
	mov	r7, r6
	div	r7, 16
	rem	r7, 4
	mul	r7, 16
	sub	r6, r7
add	r6, 48
	rem	r6, 256
	mov	r7, r5
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r5
	rem	t0, 4
	div	r5, 4
	mov	t1, [r5]
	div	t0, 2
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	mov	r7, t1
	div	r7, t0
	rem	r7, 256
	sub	r6, r7
	mul	r6, t0
	add	r6, t1
	mov	[r5], r6
add	r2, 1
	jg	r0, 99, .LBB97_75
// %bb.76:
	add	x2, r2
add	r2, 1
	mov	r0, x2
add	r0, 2
	jl	r2, 3, .LBB97_79
// %bb.77:
	mov	r2, r1
	mov	r4, x2
.LBB97_78:                              // =>This Inner Loop Header: Depth=1
	mov	r5, x2
	mov	r6, x2
add	r6, 1
	mov	r7, r1
	mov	t0, r1
	mov	t1, r1
	div	r1, 4
	mov	t2, [r1]
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	rem	t0, 4
	div	t0, 2
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	mov	r7, r6
	div	r7, 4
	mov	t3, [r7]
	mov	t4, r6
	rem	t4, 2
	mul	t4, 255
add	t4, 1
	rem	r6, 4
	div	r6, 2
	mul	r6, 65535
add	r6, 1
	mov	t5, [r1]
	mul	r6, t4
	div	t3, r6
	rem	t3, 256
	rem	t3, 256
	mov	t4, t5
	div	t4, t0
	rem	t4, 256
	sub	t3, t4
	mul	t3, t0
	add	t3, t5
	mov	[r1], t3
	mov	r1, [r7]
	div	t2, t0
	rem	t2, 256
add	r2, 1
	rem	t2, 256
	mov	t0, r1
	div	t0, r6
	rem	t0, 256
	sub	t2, t0
	mul	t2, r6
	add	t2, r1
add	r4, -1
add	r5, -2147483648
add	t1, -2147483647
	mov	[r7], t2
	mov	x2, r4
	mov	r1, r2
	jl	t1, r5, .LBB97_78
.LBB97_79:                              // %.loopexit
	mov	r1, x3
	div	r1, 2
	mov	r2, r1
	div	r2, 1073741824
	mul	r2, -2147483648
	sub	r1, r2
	div	r1, 10
	mul	r1, 20
	sub	x3, r1
	mov	r1, x3
add	r1, -2147483648
	inline execute store success score r1 vm_regs if score r1 vm_regs matches -2147483638..
	mul	r1, 10
	sub	x3, r1
add	x3, 48
	mov	r1, r0
add	r1, 1
	rem	x3, 256
	mov	r2, r0
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r4, r0
	rem	r4, 4
	div	r0, 4
	mov	r5, [r0]
	div	r4, 2
	mul	r4, 65535
add	r4, 1
	mul	r4, r2
	mov	r2, r5
	div	r2, r4
	rem	r2, 256
	sub	x3, r2
	mul	x3, r4
	add	x3, r5
	mov	[r0], x3
	jmp	.LBB97_99
.LBB97_80:
	mov	r3, x4
	jz	r1, .LBB97_93
.LBB97_81:                              // %.preheader183
	mov	r0, 0
.LBB97_82:                              // =>This Inner Loop Header: Depth=1
	mov	r2, r1
	div	r2, 2
	mov	r4, r2
	div	r4, 1073741824
	mul	r4, -2147483648
	sub	r2, r4
	div	r2, 10
	mov	r4, r2
	mul	r4, 2
	mul	r2, 20
	mov	r5, r1
	sub	r5, r2
add	r5, -2147483648
	inline execute store success score r2 vm_regs if score r5 vm_regs matches -2147483638..
	add	r2, r4
	mov	r4, r2
	mul	r4, 246
	add	r4, r1
	mov	r5, r0
	mov	r6, r4
	div	r6, 16
	rem	r6, 4
	mul	r6, 16
	sub	r4, r6
add	r4, 48
add	r0, 1
	mov	r6, rsp
	mul	r6, 4
	add	r6, r5
	rem	r4, 256
	mov	r5, r6
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r7, r6
	rem	r7, 4
	div	r6, 4
	mov	t0, [r6]
	div	r7, 2
	mul	r7, 65535
add	r7, 1
	mul	r7, r5
	mov	r5, t0
	div	r5, r7
	rem	r5, 256
	sub	r4, r5
	mul	r4, r7
	add	r4, t0
	mov	r5, r1
add	r5, -2147483648
	mov	[r6], r4
	mov	r1, r2
	jg	r5, -2147483639, .LBB97_82
// %bb.83:                              // %.preheader36.preheader
add	r0, -1
	mov	r1, x2
	mov	r2, r0
.LBB97_84:                              // %.preheader36
                                        // =>This Inner Loop Header: Depth=1
	mov	r4, rsp
	mul	r4, 4
	add	r4, r0
	mov	r5, r4
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r4
	rem	r6, 4
	div	r6, 2
	div	r4, 4
	mov	r4, [r4]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r4, r6
	rem	r4, 256
add	r1, 1
	rem	r4, 256
	mov	r5, x2
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, x2
	rem	r6, 4
	div	x2, 4
	mov	r7, [x2]
	div	r6, 2
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	mov	r5, r7
	div	r5, r6
	rem	r5, 256
	sub	r4, r5
	mul	r4, r6
	add	r4, r7
add	r2, -1
	mov	r5, r0
add	r5, 1
	mov	[x2], r4
	mov	r0, r2
	mov	x2, r1
	jg	r5, 1, .LBB97_84
	jmp	.LBB97_99
.LBB97_85:
	mov	r1, x2
add	r1, 1
	mov	r2, x2
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r4, x2
	rem	r4, 4
	div	r4, 2
	mov	r5, x2
	div	r5, 4
	mov	r6, [r5]
	mul	r4, 65535
add	r4, 1
	mul	r4, r2
	mov	r2, 48
	mov	r7, r6
	div	r7, r4
	rem	r7, 256
	sub	r2, r7
	mul	r2, r4
	add	r2, r6
	mov	[r5], r2
	mov	r2, r1
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r4, r1
	rem	r4, 4
	div	r4, 2
	div	r1, 4
	mov	r5, [r1]
	mul	r4, 65535
add	r4, 1
	mul	r4, r2
	mov	r2, 46
	mov	r6, r5
	div	r6, r4
	rem	r6, 256
	sub	r2, r6
	mul	r2, r4
	add	r2, r5
	mov	[r1], r2
	je	x3, -1, .LBB97_94
// %bb.86:                              // %.preheader25.preheader
	mov	r1, 2
.LBB97_87:                              // %.preheader25
                                        // =>This Inner Loop Header: Depth=1
	mov	r2, x2
	add	r2, r1
	mov	r4, r2
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r2
	rem	r5, 4
	div	r2, 4
	mov	r6, [r2]
	div	r5, 2
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	mov	r4, r6
	div	r4, r5
	rem	r4, 256
	mov	r7, 48
	sub	r7, r4
	mul	r7, r5
	add	r7, r6
	mov	[r2], r7
	mov	r2, r1
add	r2, -1
	mov	t4, r2
	mov	t5, x3
	call	__mcasm_and_255
	mov	r4, rax
	add	r2, x3
	add	r4, r4
	sub	r2, r4
add	r1, 1
	jne	r2, -1, .LBB97_87
// %bb.88:                              // %.loopexit26.loopexit
	add	x2, r1
	jmp	.LBB97_95
.LBB97_89:
	mov	r2, rsp
	mul	r2, 4
	mov	r4, r2
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r2
	rem	r5, 4
	div	r5, 2
	div	r2, 4
	mov	r6, [r2]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	r6, r5
	rem	r6, 256
	mov	r2, x2
add	r2, 1
	mov	r4, x2
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, x2
	rem	r5, 4
	div	r5, 2
	mov	r7, x2
	div	r7, 4
	mov	t0, [r7]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	rem	r6, 256
	mov	r4, t0
	div	r4, r5
	rem	r4, 256
	sub	r6, r4
	mul	r6, r5
	add	r6, t0
	mov	[r7], r6
add	x2, 2
	mov	r4, r2
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r2
	rem	r5, 4
	div	r5, 2
	div	r2, 4
	mov	r6, [r2]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	mov	r4, 46
	mov	r7, r6
	div	r7, r5
	rem	r7, 256
	sub	r4, r7
	mul	r4, r5
	add	r4, r6
	mov	[r2], r4
	jl	r0, 2, .LBB97_59
// %bb.90:                              // %.preheader27.preheader
	mov	r0, 0
	mov	r2, rsp
	mul	r2, 4
add	r2, 1
.LBB97_91:                              // %.preheader27
                                        // =>This Inner Loop Header: Depth=1
	mov	r4, x2
	mov	r5, r2
	add	r5, r0
	add	r4, r0
	mov	r6, r5
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r5
	rem	r7, 4
	div	r7, 2
	div	r5, 4
	mov	r5, [r5]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	div	r5, r7
	rem	r5, 256
	mov	r6, r4
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r4
	rem	r7, 4
	div	r7, 2
	div	r4, 4
	mov	t0, [r4]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	rem	r5, 256
	mov	r6, t0
	div	r6, r7
	rem	r6, 256
	sub	r5, r6
	mul	r5, r7
	add	r5, t0
add	r0, 1
	mov	[r4], r5
	jne	r1, r0, .LBB97_91
// %bb.92:                              // %.loopexit28.loopexit
	add	x2, r0
	jmp	.LBB97_59
.LBB97_93:
	mov	r1, x2
add	r1, 1
	mov	r0, x2
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r2, x2
	rem	r2, 4
	div	r2, 2
	div	x2, 4
	mov	r4, [x2]
	mul	r2, 65535
add	r2, 1
	mul	r2, r0
	mov	r0, 48
	mov	r5, r4
	div	r5, r2
	rem	r5, 256
	sub	r0, r5
	mul	r0, r2
	add	r0, r4
	mov	[x2], r0
	jmp	.LBB97_99
.LBB97_94:
add	x2, 2
.LBB97_95:                              // %.loopexit26
	jl	r0, 1, .LBB97_98
// %bb.96:                              // %.preheader23.preheader
	mov	r2, rsp
	mul	r2, 4
	mov	r1, x2
.LBB97_97:                              // %.preheader23
                                        // =>This Inner Loop Header: Depth=1
	mov	r4, r2
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r2
	rem	r5, 4
	div	r5, 2
	mov	r6, r2
	div	r6, 4
	mov	r6, [r6]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	r6, r5
	rem	r6, 256
add	r1, 1
	mov	r4, x2
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, x2
	rem	r5, 4
	div	r5, 2
	div	x2, 4
	mov	r7, [x2]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	rem	r6, 256
	mov	r4, r7
	div	r4, r5
	rem	r4, 256
	sub	r6, r4
	mul	r6, r5
	add	r6, r7
	mov	[x2], r6
add	r0, -1
add	r2, 1
	mov	x2, r1
	jnz	r0, .LBB97_97
	jmp	.LBB97_99
.LBB97_98:
	mov	r1, x2
.LBB97_99:                              // %.loopexit37
	mov	r0, r1
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r2, r1
	rem	r2, 4
	div	r2, 2
	div	r1, 4
	mov	r4, [r1]
	mul	r2, 65535
add	r2, 1
	mul	r2, r0
	mov	r0, 0
	mov	r5, r4
	div	r5, r2
	rem	r5, 256
	sub	r0, r5
	mul	r0, r2
	add	r0, r4
	mov	[r1], r0
.LBB97_100:
	mov	x8, [rsp+16]                    // 4-byte Reload
	mov	x7, [rsp+17]                    // 4-byte Reload
	mov	x6, [rsp+18]                    // 4-byte Reload
	mov	x5, [rsp+19]                    // 4-byte Reload
	mov	x4, [rsp+20]                    // 4-byte Reload
	mov	x3, [rsp+21]                    // 4-byte Reload
	mov	x2, [rsp+22]                    // 4-byte Reload
	mov	x1, [rsp+23]                    // 4-byte Reload
	mov	x0, [rsp+24]                    // 4-byte Reload
add	rsp, 25
	mov	rax, r3
	ret
.LBB97_101:                             // %.preheader41.preheader
	mov	r1, 0
	mov	r3, x4
.LBB97_102:                             // %.preheader41
                                        // =>This Inner Loop Header: Depth=1
	mov	r2, r0
	div	r2, 2
	mov	r4, r2
	div	r4, 1073741824
	mul	r4, -2147483648
	sub	r2, r4
	div	r2, 10
	mov	r4, r2
	mul	r4, 2
	mul	r2, 20
	mov	r5, r0
	sub	r5, r2
add	r5, -2147483648
	inline execute store success score r2 vm_regs if score r5 vm_regs matches -2147483638..
	add	r2, r4
	mov	r4, r2
	mul	r4, 246
	add	r4, r0
	mov	r5, r1
	mov	r6, r4
	div	r6, 16
	rem	r6, 4
	mul	r6, 16
	sub	r4, r6
add	r4, 48
add	r1, 1
	mov	r6, rsp
	mul	r6, 4
	add	r6, r5
	rem	r4, 256
	mov	r5, r6
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r7, r6
	rem	r7, 4
	div	r6, 4
	mov	t0, [r6]
	div	r7, 2
	mul	r7, 65535
add	r7, 1
	mul	r7, r5
	mov	r5, t0
	div	r5, r7
	rem	r5, 256
	sub	r4, r5
	mul	r4, r7
	add	r4, t0
	mov	r5, r0
add	r5, -2147483648
	mov	[r6], r4
	mov	r0, r2
	jg	r5, -2147483639, .LBB97_102
// %bb.103:                             // %.preheader39.preheader
add	r1, -1
	mov	r0, x2
	mov	r2, r1
.LBB97_104:                             // %.preheader39
                                        // =>This Inner Loop Header: Depth=1
	mov	r4, rsp
	mul	r4, 4
	add	r4, r1
	mov	r5, r4
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r4
	rem	r6, 4
	div	r6, 2
	div	r4, 4
	mov	r4, [r4]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r4, r6
	rem	r4, 256
add	r0, 1
	rem	r4, 256
	mov	r5, x2
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, x2
	rem	r6, 4
	div	x2, 4
	mov	r7, [x2]
	div	r6, 2
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	mov	r5, r7
	div	r5, r6
	rem	r5, 256
	sub	r4, r5
	mul	r4, r6
	add	r4, r7
add	r2, -1
	mov	r5, r1
add	r5, 1
	mov	[x2], r4
	mov	r1, r2
	mov	x2, r0
	jg	r5, 1, .LBB97_104
.LBB97_105:                             // %.loopexit40
	mov	r1, r0
add	r1, 1
	mov	r2, r0
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r4, r0
	rem	r4, 4
	div	r4, 2
	mov	r5, r0
	div	r5, 4
	mov	r6, [r5]
	mul	r4, 65535
add	r4, 1
	mul	r4, r2
	mov	r2, 46
	mov	r7, r6
	div	r7, r4
	rem	r7, 256
	sub	r2, r7
	mul	r2, r4
	add	r2, r6
	mov	[r5], r2
add	r0, 2
	mov	r2, r1
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r4, r1
	rem	r4, 4
	div	r4, 2
	div	r1, 4
	mov	r5, [r1]
	mul	r4, 65535
add	r4, 1
	mul	r4, r2
	mov	r2, 53
	mov	r6, r5
	div	r6, r4
	rem	r6, 256
	sub	r2, r6
	mul	r2, r4
	add	r2, r5
	mov	[r1], r2
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, r0
	rem	r2, 4
	div	r2, 2
	div	r0, 4
	mov	r4, [r0]
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	mov	r1, 0
	mov	r5, r4
	div	r5, r2
	rem	r5, 256
	sub	r1, r5
	mul	r1, r2
	add	r1, r4
	mov	[r0], r1
	jmp	.LBB97_100
.LBB97_106:
	mov	r3, x4
	mov	r0, x4
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r1, x4
	rem	r1, 4
	div	r1, 2
	mov	r2, x4
	div	r2, 4
	mov	r4, [r2]
	mul	r1, 65535
add	r1, 1
	mul	r1, r0
	mov	r0, 110
	mov	r5, r4
	div	r5, r1
	rem	r5, 256
	mov	r6, 110
	sub	r6, r5
	mul	r6, r1
	add	r6, r4
	mov	r1, x4
add	r1, 1
	mov	[r2], r6
	mov	r2, r1
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r4, r1
	rem	r4, 4
	div	r4, 2
	div	r1, 4
	mov	r5, [r1]
	mul	r4, 65535
add	r4, 1
	mul	r4, r2
	mov	r2, 97
	mov	r6, r5
	div	r6, r4
	rem	r6, 256
	sub	r2, r6
	mul	r2, r4
	add	r2, r5
	mov	r4, x4
add	r4, 2
	mov	[r1], r2
	mov	r1, r4
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, r4
	rem	r2, 4
	div	r4, 4
	mov	r5, [r4]
	div	r2, 2
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	mov	r1, r5
	div	r1, r2
	rem	r1, 256
	sub	r0, r1
	mul	r0, r2
	add	r0, r5
	mov	r1, x4
add	r1, 3
	mov	[r4], r0
	jmp	.LBB97_99
// -- End function
// -- Begin function vsnprintf
vsnprintf:                              // @vsnprintf
// %bb.0:
sub	rsp, 143
	mov	[rsp+142], x0                   // 4-byte Spill
	mov	[rsp+141], x1                   // 4-byte Spill
	mov	[rsp+140], x2                   // 4-byte Spill
	mov	[rsp+139], x3                   // 4-byte Spill
	mov	[rsp+138], x4                   // 4-byte Spill
	mov	[rsp+137], x5                   // 4-byte Spill
	mov	[rsp+136], x6                   // 4-byte Spill
	mov	[rsp+135], x7                   // 4-byte Spill
	mov	[rsp+134], x8                   // 4-byte Spill
	mov	[rsp+133], x9                   // 4-byte Spill
	mov	[rsp+132], x10                  // 4-byte Spill
	mov	[rsp+131], x11                  // 4-byte Spill
	mov	[rsp+130], x12                  // 4-byte Spill
	mov	[rsp+129], x13                  // 4-byte Spill
	mov	[rsp+128], x14                  // 4-byte Spill
	mov	[rsp+127], x15                  // 4-byte Spill
	mov	[rsp+22], r3
	mov	[rsp+19], r0
	mov	[rsp+20], r1
	mov	[rsp+21], 0
	mov	x13, rsp
	mul	x13, 4
add	x13, 92
	rem	x13, 4
	mov	x0, r2
	mov	r0, x13
	rem	r0, 4
	add	r0, r0
	mov	[rsp+18], x13                   // 4-byte Spill
	sub	x13, r0
	mov	x11, rsp
	mul	x11, 4
add	x11, 94
add	x13, 4
	mov	[rsp+9], x13                    // 4-byte Spill
	mov	x9, rsp
	mul	x9, 4
add	x9, 93
	mov	x10, rsp
	mul	x10, 4
add	x10, 413
	mov	x8, rsp
	mul	x8, 4
add	x8, 347
	mov	r0, rsp
	mul	r0, 4
add	r0, 411
	mov	[rsp+10], r0                    // 4-byte Spill
	mov	x6, mcasm_static_0dcc049183a013a3a367e1150f3a220a
	mul	x6, 4
	mov	r0, mcasm_static_9d79054c92c64f768b66561ba6433e24
	mul	r0, 4
	mov	[rsp+7], r0                     // 4-byte Spill
	mov	r0, mcasm_static_cb96c0247a102703db6cb1e7a28c82ab
	mul	r0, 4
	mov	[rsp+8], r0                     // 4-byte Spill
	mov	r0, mcasm_static_8f4e2859c3c5a4d670857e17757f77aa
	mul	r0, 4
	mov	[rsp+15], r0                    // 4-byte Spill
	mov	r0, mcasm_static_c6fec71a3f10f49e8558a2b04f20373f
	mul	r0, 4
	mov	[rsp+16], r0                    // 4-byte Spill
	mov	x14, mcasm_static_83861a7f336153e68942076874399e46
	mul	x14, 4
	mov	r0, mcasm_static_762a82b6850ec445e3ae47e8846e2ba2
	mul	r0, 4
	mov	[rsp+12], r0                    // 4-byte Spill
	mov	[rsp+11], x14                   // 4-byte Spill
	mov	[rsp+13], x6                    // 4-byte Spill
	jmp	.LBB98_2
.LBB98_1:                               //   in Loop: Header=BB98_2 Depth=1
add	x0, 1
	mov	[rsp+21], r1
.LBB98_2:                               // =>This Loop Header: Depth=1
                                        //     Child Loop BB98_8 Depth 2
                                        //       Child Loop BB98_21 Depth 3
                                        //       Child Loop BB98_15 Depth 3
                                        //     Child Loop BB98_52 Depth 2
                                        //     Child Loop BB98_67 Depth 2
                                        //     Child Loop BB98_133 Depth 2
                                        //     Child Loop BB98_165 Depth 2
                                        //     Child Loop BB98_167 Depth 2
                                        //     Child Loop BB98_176 Depth 2
                                        //     Child Loop BB98_322 Depth 2
                                        //     Child Loop BB98_331 Depth 2
                                        //     Child Loop BB98_150 Depth 2
                                        //     Child Loop BB98_273 Depth 2
                                        //     Child Loop BB98_123 Depth 2
                                        //     Child Loop BB98_313 Depth 2
                                        //     Child Loop BB98_225 Depth 2
                                        //     Child Loop BB98_229 Depth 2
                                        //     Child Loop BB98_301 Depth 2
                                        //     Child Loop BB98_357 Depth 2
                                        //     Child Loop BB98_362 Depth 2
                                        //     Child Loop BB98_222 Depth 2
                                        //     Child Loop BB98_262 Depth 2
                                        //     Child Loop BB98_264 Depth 2
                                        //     Child Loop BB98_190 Depth 2
                                        //     Child Loop BB98_194 Depth 2
                                        //     Child Loop BB98_197 Depth 2
                                        //     Child Loop BB98_201 Depth 2
                                        //     Child Loop BB98_205 Depth 2
                                        //     Child Loop BB98_208 Depth 2
                                        //     Child Loop BB98_213 Depth 2
                                        //     Child Loop BB98_393 Depth 2
                                        //     Child Loop BB98_395 Depth 2
                                        //     Child Loop BB98_398 Depth 2
                                        //     Child Loop BB98_402 Depth 2
                                        //     Child Loop BB98_405 Depth 2
                                        //     Child Loop BB98_413 Depth 2
                                        //     Child Loop BB98_417 Depth 2
                                        //     Child Loop BB98_419 Depth 2
                                        //     Child Loop BB98_424 Depth 2
                                        //     Child Loop BB98_428 Depth 2
                                        //     Child Loop BB98_436 Depth 2
                                        //     Child Loop BB98_441 Depth 2
                                        //     Child Loop BB98_444 Depth 2
                                        //     Child Loop BB98_446 Depth 2
                                        //     Child Loop BB98_185 Depth 2
                                        //     Child Loop BB98_254 Depth 2
                                        //     Child Loop BB98_256 Depth 2
                                        //     Child Loop BB98_286 Depth 2
                                        //     Child Loop BB98_288 Depth 2
                                        //     Child Loop BB98_290 Depth 2
                                        //     Child Loop BB98_293 Depth 2
                                        //     Child Loop BB98_296 Depth 2
                                        //     Child Loop BB98_370 Depth 2
                                        //     Child Loop BB98_378 Depth 2
                                        //     Child Loop BB98_381 Depth 2
                                        //     Child Loop BB98_388 Depth 2
                                        //     Child Loop BB98_239 Depth 2
                                        //     Child Loop BB98_258 Depth 2
                                        //     Child Loop BB98_260 Depth 2
                                        //     Child Loop BB98_454 Depth 2
                                        //     Child Loop BB98_468 Depth 2
                                        //     Child Loop BB98_476 Depth 2
                                        //     Child Loop BB98_485 Depth 2
	mov	r1, x0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, x0
	rem	r2, 4
	div	r2, 2
	mov	r0, x0
	div	r0, 4
	mov	r0, [r0]
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	div	r0, r2
	rem	r0, 256
	je	r0, 37, .LBB98_7
// %bb.3:                               //   in Loop: Header=BB98_2 Depth=1
	jz	r0, .LBB98_491
// %bb.4:                               //   in Loop: Header=BB98_2 Depth=1
	mov	r2, [rsp+21]
	mov	r3, [rsp+20]
	mov	r1, r2
add	r1, 1
	jz	r3, .LBB98_1
// %bb.5:                               //   in Loop: Header=BB98_2 Depth=1
add	r3, -2147483648
	mov	r4, r1
add	r4, -2147483648
	jge	r4, r3, .LBB98_1
// %bb.6:                               //   in Loop: Header=BB98_2 Depth=1
	mov	r1, [rsp+19]
	add	r1, r2
	mov	r2, r1
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r1
	rem	r3, 4
	div	r3, 2
	div	r1, 4
	mov	r4, [r1]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	rem	r0, 256
	mov	r2, r4
	div	r2, r3
	rem	r2, 256
	sub	r0, r2
	mul	r0, r3
	add	r0, r4
	mov	[r1], r0
	mov	r1, [rsp+21]
add	r1, 1
	jmp	.LBB98_1
.LBB98_7:                               // %.preheader165.preheader
                                        //   in Loop: Header=BB98_2 Depth=1
	mov	t1, 0
	mov	r1, 32
	mov	x3, 0
	mov	r0, 0
	mov	r3, 0
	mov	x1, 0
.LBB98_8:                               // %.loopexit99.outer
                                        //   Parent Loop BB98_2 Depth=1
                                        // =>  This Loop Header: Depth=2
                                        //       Child Loop BB98_21 Depth 3
                                        //       Child Loop BB98_15 Depth 3
	mov	r4, x0
add	r4, 1
	mov	r5, r4
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r4
	rem	r6, 4
	div	r6, 2
	mov	r2, r4
	div	r2, 4
	mov	r2, [r2]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r2, r6
	rem	r2, 256
	jg	r2, 42, .LBB98_12
// %bb.9:                               // %.loopexit99.outer
                                        //   in Loop: Header=BB98_8 Depth=2
	je	r2, 32, .LBB98_27
// %bb.10:                              // %.loopexit99.outer
                                        //   in Loop: Header=BB98_8 Depth=2
	jne	r2, 35, .LBB98_42
// %bb.11:                              // %.loopexit101.backedge.loopexit8
                                        //   in Loop: Header=BB98_8 Depth=2
	mov	x3, 1
	mov	x0, r4
	jmp	.LBB98_8
.LBB98_12:                              // %.loopexit99.outer
                                        //   in Loop: Header=BB98_8 Depth=2
	je	r2, 43, .LBB98_21
// %bb.13:                              // %.loopexit99.outer
                                        //   in Loop: Header=BB98_8 Depth=2
	jne	r2, 45, .LBB98_40
.LBB98_14:                              // %.preheader.preheader
                                        //   in Loop: Header=BB98_8 Depth=2
	mov	x0, r4
.LBB98_15:                              // %.preheader
                                        //   Parent Loop BB98_2 Depth=1
                                        //     Parent Loop BB98_8 Depth=2
                                        // =>    This Inner Loop Header: Depth=3
add	x0, 1
	mov	r4, x0
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, x0
	rem	r5, 4
	div	r5, 2
	mov	r2, x0
	div	r2, 4
	mov	r2, [r2]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	r2, r5
	rem	r2, 256
	je	r2, 45, .LBB98_15
// %bb.16:                              // %.preheader
                                        //   in Loop: Header=BB98_8 Depth=2
	jle	r2, 41, .LBB98_28
// %bb.17:                              // %.preheader
                                        //   in Loop: Header=BB98_8 Depth=2
	je	r2, 42, .LBB98_43
// %bb.18:                              // %.preheader
                                        //   in Loop: Header=BB98_8 Depth=2
	je	r2, 48, .LBB98_34
// %bb.19:                              // %.preheader
                                        //   in Loop: Header=BB98_8 Depth=2
	jne	r2, 43, .LBB98_44
// %bb.20:                              // %.loopexit99.outer.loopexit
                                        //   in Loop: Header=BB98_8 Depth=2
	mov	r3, 1
	jmp	.LBB98_36
.LBB98_21:                              // %.loopexit99
                                        //   Parent Loop BB98_2 Depth=1
                                        //     Parent Loop BB98_8 Depth=2
                                        // =>    This Inner Loop Header: Depth=3
add	r4, 1
	mov	r3, r4
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r5, r4
	rem	r5, 4
	div	r5, 2
	mov	r2, r4
	div	r2, 4
	mov	r2, [r2]
	mul	r5, 65535
add	r5, 1
	mul	r5, r3
	div	r2, r5
	rem	r2, 256
	je	r2, 43, .LBB98_21
// %bb.22:                              // %.loopexit99
                                        //   in Loop: Header=BB98_8 Depth=2
	jle	r2, 41, .LBB98_31
// %bb.23:                              // %.loopexit99
                                        //   in Loop: Header=BB98_8 Depth=2
	je	r2, 42, .LBB98_45
// %bb.24:                              // %.loopexit99
                                        //   in Loop: Header=BB98_8 Depth=2
	je	r2, 48, .LBB98_37
// %bb.25:                              // %.loopexit99
                                        //   in Loop: Header=BB98_8 Depth=2
	jne	r2, 45, .LBB98_49
// %bb.26:                              // %.preheader.preheader.loopexit
                                        //   in Loop: Header=BB98_8 Depth=2
	mov	r3, 1
	jmp	.LBB98_14
.LBB98_27:                              // %.loopexit100.backedge.loopexit7
                                        //   in Loop: Header=BB98_8 Depth=2
	mov	r0, 1
	mov	x0, r4
	jmp	.LBB98_8
.LBB98_28:                              // %.preheader
                                        //   in Loop: Header=BB98_8 Depth=2
	je	r2, 32, .LBB98_35
// %bb.29:                              // %.preheader
                                        //   in Loop: Header=BB98_8 Depth=2
	jne	r2, 35, .LBB98_44
// %bb.30:                              // %.loopexit101.backedge.loopexit
                                        //   in Loop: Header=BB98_8 Depth=2
	mov	x3, 1
	jmp	.LBB98_36
.LBB98_31:                              // %.loopexit99
                                        //   in Loop: Header=BB98_8 Depth=2
	je	r2, 32, .LBB98_38
// %bb.32:                              // %.loopexit99
                                        //   in Loop: Header=BB98_8 Depth=2
	jne	r2, 35, .LBB98_49
// %bb.33:                              // %.loopexit101.backedge.loopexit3
                                        //   in Loop: Header=BB98_8 Depth=2
	mov	x3, 1
	jmp	.LBB98_39
.LBB98_34:                              // %.preheader165.backedge.loopexit
                                        //   in Loop: Header=BB98_8 Depth=2
	mov	t1, 1
	mov	r1, r2
	jmp	.LBB98_36
.LBB98_35:                              // %.loopexit100.backedge.loopexit
                                        //   in Loop: Header=BB98_8 Depth=2
	mov	r0, 1
.LBB98_36:                              // %.loopexit99.outer
                                        //   in Loop: Header=BB98_8 Depth=2
	mov	x1, 1
	jmp	.LBB98_8
.LBB98_37:                              // %.preheader165.backedge.loopexit4
                                        //   in Loop: Header=BB98_8 Depth=2
	mov	t1, 1
	mov	r1, r2
	jmp	.LBB98_39
.LBB98_38:                              // %.loopexit100.backedge.loopexit2
                                        //   in Loop: Header=BB98_8 Depth=2
	mov	r0, 1
.LBB98_39:                              // %.loopexit99.outer
                                        //   in Loop: Header=BB98_8 Depth=2
	mov	x0, r4
	mov	r3, 1
	jmp	.LBB98_8
.LBB98_40:                              // %.loopexit99.outer
                                        //   in Loop: Header=BB98_8 Depth=2
	jne	r2, 48, .LBB98_50
// %bb.41:                              // %.preheader165.backedge.loopexit9
                                        //   in Loop: Header=BB98_8 Depth=2
	mov	t1, 1
	mov	r1, r2
	mov	x0, r4
	jmp	.LBB98_8
.LBB98_42:                              // %.loopexit99.outer
                                        //   in Loop: Header=BB98_2 Depth=1
	je	r2, 42, .LBB98_46
	jmp	.LBB98_50
.LBB98_43:                              // %.loopexit103.loopexit
                                        //   in Loop: Header=BB98_2 Depth=1
add	x0, -1
	mov	x1, 1
	jmp	.LBB98_46
.LBB98_44:                              // %.loopexit.loopexit
                                        //   in Loop: Header=BB98_2 Depth=1
	mov	x1, 1
	jmp	.LBB98_51
.LBB98_45:                              // %.loopexit103.loopexit5
                                        //   in Loop: Header=BB98_2 Depth=1
add	r4, -1
	mov	r3, 1
	mov	x0, r4
.LBB98_46:                              // %.loopexit103
                                        //   in Loop: Header=BB98_2 Depth=1
	mov	r2, [rsp+22]
	mov	r4, r2
add	r4, 4
	mov	[rsp+22], r4
	div	r2, 4
	mov	r2, [r2]
	mov	x15, r2
	jg	r2, -1, .LBB98_48
// %bb.47:                              //   in Loop: Header=BB98_2 Depth=1
	mov	x15, 0
	sub	x15, r2
.LBB98_48:                              //   in Loop: Header=BB98_2 Depth=1
add	x0, 2
	inline execute unless score r2 vm_regs matches 0.. run scoreboard players set x1 vm_regs 1
	mov	r4, x0
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, x0
	rem	r5, 4
	div	r5, 2
	mov	r2, x0
	div	r2, 4
	mov	r2, [r2]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	r2, r5
	rem	r2, 256
	jmp	.LBB98_53
.LBB98_49:                              // %.loopexit.loopexit1
                                        //   in Loop: Header=BB98_2 Depth=1
	mov	r3, 1
.LBB98_50:                              // %.loopexit.loopexit6
                                        //   in Loop: Header=BB98_2 Depth=1
	mov	x0, r4
.LBB98_51:                              // %.loopexit
                                        //   in Loop: Header=BB98_2 Depth=1
	mov	r4, r2
add	r4, -48
	rem	r4, 256
add	r4, -2147483648
	mov	x15, 0
	jg	r4, -2147483639, .LBB98_53
.LBB98_52:                              // %.preheader163
                                        //   Parent Loop BB98_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
add	r2, -48
	rem	r2, 256
add	x0, 1
	mov	r4, x15
	mov	x15, r2
	mov	r5, x0
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, x0
	rem	r6, 4
	div	r6, 2
	mov	r2, x0
	div	r2, 4
	mov	r2, [r2]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r2, r6
	rem	r2, 256
	mul	r4, 10
	mov	r5, r2
add	r5, -48
	rem	r5, 256
add	r5, -2147483648
	add	x15, r4
	jl	r5, -2147483638, .LBB98_52
.LBB98_53:                              // %.loopexit164
                                        //   in Loop: Header=BB98_2 Depth=1
	mov	r4, r2
	rem	r4, 256
	mov	x2, -1
	jne	r4, 46, .LBB98_56
// %bb.54:                              //   in Loop: Header=BB98_2 Depth=1
	mov	r4, x0
add	r4, 1
	mov	r5, r4
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r4
	rem	r6, 4
	div	r6, 2
	mov	r2, r4
	div	r2, 4
	mov	r2, [r2]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r2, r6
	rem	r2, 256
	jne	r2, 42, .LBB98_66
// %bb.55:                              //   in Loop: Header=BB98_2 Depth=1
	mov	r2, [rsp+22]
	mov	r4, r2
add	r4, 4
	mov	[rsp+22], r4
	div	r2, 4
add	x0, 2
	mov	x2, [r2]
	mov	r4, x0
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, x0
	rem	r5, 4
	div	r5, 2
	mul	r5, 65535
	mov	r2, x0
	div	r2, 4
	mov	r2, [r2]
add	r5, 1
	mul	r5, r4
	inline execute if score x2 vm_regs matches ..-1 run scoreboard players set x2 vm_regs -1
	div	r2, r5
	rem	r2, 256
.LBB98_56:                              //   in Loop: Header=BB98_2 Depth=1
	mov	r4, x0
.LBB98_57:                              // %.loopexit162
                                        //   in Loop: Header=BB98_2 Depth=1
	rem	r2, 256
	mov	r5, 0
	jle	r2, 107, .LBB98_62
// %bb.58:                              // %.loopexit162
                                        //   in Loop: Header=BB98_2 Depth=1
	je	r2, 108, .LBB98_68
// %bb.59:                              // %.loopexit162
                                        //   in Loop: Header=BB98_2 Depth=1
	je	r2, 116, .LBB98_70
// %bb.60:                              // %.loopexit162
                                        //   in Loop: Header=BB98_2 Depth=1
	jne	r2, 122, .LBB98_72
// %bb.61:                              //   in Loop: Header=BB98_2 Depth=1
add	r4, 1
	mov	r5, 6
	jmp	.LBB98_72
.LBB98_62:                              // %.loopexit162
                                        //   in Loop: Header=BB98_2 Depth=1
	je	r2, 76, .LBB98_71
// %bb.63:                              // %.loopexit162
                                        //   in Loop: Header=BB98_2 Depth=1
	jne	r2, 104, .LBB98_72
// %bb.64:                              //   in Loop: Header=BB98_2 Depth=1
	mov	x0, r4
add	x0, 1
	mov	r2, x0
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r5, x0
	rem	r5, 4
	div	r5, 2
	mov	r6, x0
	div	r6, 4
	mov	x7, [r6]
	mul	r5, 65535
add	r5, 1
	mul	r5, r2
	div	x7, r5
	rem	x7, 256
	mov	r5, 2
	jne	x7, 104, .LBB98_73
// %bb.65:                              //   in Loop: Header=BB98_2 Depth=1
add	r4, 2
	mov	r5, 1
	jmp	.LBB98_72
.LBB98_66:                              //   in Loop: Header=BB98_2 Depth=1
	mov	r5, r2
add	r5, -48
	rem	r5, 256
add	r5, -2147483648
	mov	x2, 0
	jg	r5, -2147483639, .LBB98_57
.LBB98_67:                              // %.preheader161
                                        //   Parent Loop BB98_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mul	x2, 10
add	r2, -48
	rem	r2, 256
add	r4, 1
	add	x2, r2
	mov	r5, r4
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r4
	rem	r6, 4
	div	r6, 2
	mov	r2, r4
	div	r2, 4
	mov	r2, [r2]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r2, r6
	rem	r2, 256
	mov	r5, r2
add	r5, -48
	rem	r5, 256
add	r5, -2147483648
	jl	r5, -2147483638, .LBB98_67
	jmp	.LBB98_57
.LBB98_68:                              //   in Loop: Header=BB98_2 Depth=1
	mov	x0, r4
add	x0, 1
	mov	r2, x0
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r5, x0
	rem	r5, 4
	div	r5, 2
	mov	r6, x0
	div	r6, 4
	mov	x7, [r6]
	mul	r5, 65535
add	r5, 1
	mul	r5, r2
	div	x7, r5
	rem	x7, 256
	mov	r5, 3
	jne	x7, 108, .LBB98_73
// %bb.69:                              //   in Loop: Header=BB98_2 Depth=1
add	r4, 2
	mov	r5, 4
	jmp	.LBB98_72
.LBB98_70:                              //   in Loop: Header=BB98_2 Depth=1
add	r4, 1
	mov	r5, 7
	jmp	.LBB98_72
.LBB98_71:                              //   in Loop: Header=BB98_2 Depth=1
add	r4, 1
	mov	r5, 5
.LBB98_72:                              //   in Loop: Header=BB98_2 Depth=1
	mov	r2, r4
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r6, r4
	rem	r6, 4
	div	r6, 2
	mov	r7, r4
	div	r7, 4
	mov	x7, [r7]
	mul	r6, 65535
add	r6, 1
	mul	r6, r2
	div	x7, r6
	rem	x7, 256
	mov	x0, r4
.LBB98_73:                              //   in Loop: Header=BB98_2 Depth=1
	mov	r4, x7
	rem	r4, 256
	jz	r4, .LBB98_491
// %bb.74:                              //   in Loop: Header=BB98_2 Depth=1
add	x0, 1
	jle	r4, 100, .LBB98_83
// %bb.75:                              //   in Loop: Header=BB98_2 Depth=1
	jg	r4, 110, .LBB98_90
// %bb.76:                              //   in Loop: Header=BB98_2 Depth=1
	mov	r1, r4
add	r1, 2147483547
	jl	r1, -2147483645, .LBB98_85
// %bb.77:                              //   in Loop: Header=BB98_2 Depth=1
	je	r4, 105, .LBB98_97
// %bb.78:                              //   in Loop: Header=BB98_2 Depth=1
	jne	r4, 110, .LBB98_156
// %bb.79:                              //   in Loop: Header=BB98_2 Depth=1
	mov	r0, [rsp+21]
	jg	r5, 3, .LBB98_251
// %bb.80:                              //   in Loop: Header=BB98_2 Depth=1
	je	r5, 1, .LBB98_345
// %bb.81:                              //   in Loop: Header=BB98_2 Depth=1
	jne	r5, 2, .LBB98_252
// %bb.82:                              //   in Loop: Header=BB98_2 Depth=1
	mov	r1, [rsp+22]
	mov	r2, r1
add	r2, 4
	mov	[rsp+22], r2
	div	r1, 4
	mov	r1, [r1]
	rem	r0, 65536
	mov	r2, r1
	div	r2, 4
	mov	r3, [r2]
	rem	r1, 4
	div	r1, 2
	mul	r1, 65535
add	r1, 1
	mov	r4, r3
	div	r4, r1
	rem	r4, 65536
	sub	r0, r4
	mul	r0, r1
	add	r0, r3
	mov	[r2], r0
	jmp	.LBB98_2
.LBB98_83:                              //   in Loop: Header=BB98_2 Depth=1
	jg	r4, 87, .LBB98_94
// %bb.84:                              //   in Loop: Header=BB98_2 Depth=1
	mov	r2, r4
add	r2, 2147483579
	jge	r2, -2147483645, .LBB98_117
.LBB98_85:                              //   in Loop: Header=BB98_2 Depth=1
	mov	r1, [rsp+22]
	mov	r2, r1
add	r2, 4
	mov	[rsp+22], r2
	div	r1, 4
	mov	x4, [r1]
	mov	r1, [rsp+22]
	mov	r2, r4
	div	r2, 128
	rem	r2, 2
	mul	r2, 128
	add	r2, r2
	mov	r5, r4
	sub	r5, r2
	mov	r2, r1
add	r2, 4
	mov	[rsp+22], r2
	jge	r5, 91, .LBB98_87
// %bb.86:                              //   in Loop: Header=BB98_2 Depth=1
add	r4, 32
.LBB98_87:                              //   in Loop: Header=BB98_2 Depth=1
	div	r1, 4
	mov	x5, [r1]
	jle	x5, -1, .LBB98_101
// %bb.88:                              //   in Loop: Header=BB98_2 Depth=1
	mov	x14, -1
	jz	r3, .LBB98_109
// %bb.89:                              //   in Loop: Header=BB98_2 Depth=1
	mov	x12, 43
	mov	x13, 0
	je	r4, 101, .LBB98_233
.LBB98_111:                             //   in Loop: Header=BB98_2 Depth=1
	je	r4, 103, .LBB98_115
// %bb.112:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r0, 0
	mov	r2, x6
	jne	r4, 102, .LBB98_448
// %bb.113:                             //   in Loop: Header=BB98_2 Depth=1
	mov	[rsp+17], x13                   // 4-byte Spill
	mov	x13, x12
	mov	x12, t1
	jl	x2, 0, .LBB98_215
// %bb.114:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r0, x2
add	r0, -2147483648
	inline execute if score r0 vm_regs matches -2147483639.. run scoreboard players set x2 vm_regs 9
	jmp	.LBB98_216
.LBB98_90:                              //   in Loop: Header=BB98_2 Depth=1
	jle	r4, 114, .LBB98_102
// %bb.91:                              //   in Loop: Header=BB98_2 Depth=1
	je	r4, 115, .LBB98_130
// %bb.92:                              //   in Loop: Header=BB98_2 Depth=1
	je	r4, 117, .LBB98_126
// %bb.93:                              //   in Loop: Header=BB98_2 Depth=1
	je	r4, 120, .LBB98_105
	jmp	.LBB98_156
.LBB98_94:                              //   in Loop: Header=BB98_2 Depth=1
	je	r4, 88, .LBB98_105
// %bb.95:                              //   in Loop: Header=BB98_2 Depth=1
	je	r4, 99, .LBB98_143
// %bb.96:                              //   in Loop: Header=BB98_2 Depth=1
	jne	r4, 100, .LBB98_156
.LBB98_97:                              //   in Loop: Header=BB98_2 Depth=1
	jg	r5, 3, .LBB98_154
// %bb.98:                              //   in Loop: Header=BB98_2 Depth=1
	je	r5, 1, .LBB98_279
// %bb.99:                              //   in Loop: Header=BB98_2 Depth=1
	jne	r5, 2, .LBB98_155
// %bb.100:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r1, [rsp+22]
	mov	r2, r1
add	r2, 4
	mov	[rsp+22], r2
	div	r1, 4
	mov	r1, [r1]
	rem	r1, 65536
	mov	r2, r1
	div	r2, 32768
	rem	r2, 2
	mul	r2, 32768
	jmp	.LBB98_280
.LBB98_101:                             //   in Loop: Header=BB98_2 Depth=1
add	x5, -2147483648
	mov	x12, 45
	mov	x13, 0
	mov	x14, -1
	jne	r4, 101, .LBB98_111
.LBB98_233:                             //   in Loop: Header=BB98_2 Depth=1
	mov	[rsp+14], t1                    // 4-byte Spill
	mov	r0, x4
	mov	r1, x5
	mov	r2, x4
	mov	r3, x5
	call	__unorddf2
	jnz	rax, .LBB98_490
// %bb.234:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r2, -1
	mov	r3, 2146435071
	mov	r0, x4
	mov	r1, x5
	call	__gtdf2
	jl	rax, 1, .LBB98_241
// %bb.235:                             //   in Loop: Header=BB98_2 Depth=1
	rem	x7, 256
add	x7, -2147483648
	mov	r0, [rsp+16]                    // 4-byte Reload
	mov	r1, [rsp+15]                    // 4-byte Reload
.LBB98_236:                             // %memcpy.exit57
                                        //   in Loop: Header=BB98_2 Depth=1
	inline execute unless score x7 vm_regs matches -2147483557.. run scoreboard players operation r0 vm_regs = r1 vm_regs
	mov	r3, r0
add	r3, 1
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r4, r0
	rem	r4, 4
	div	r4, 2
	mov	r2, r0
	div	r2, 4
	mov	r2, [r2]
	mul	r4, 65535
add	r4, 1
	mul	r4, r1
	div	r2, r4
	mov	r1, rsp
	mul	r1, 4
add	r1, 92
	rem	r2, 256
	mov	r4, r1
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r1
	rem	r5, 4
	div	r5, 2
	mov	r6, r1
	div	r6, 4
	mov	r7, [r6]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	rem	r2, 256
	mov	r4, r7
	div	r4, r5
	rem	r4, 256
	mov	t0, r2
	sub	t0, r4
	mul	t0, r5
	add	t0, r7
	mov	[r6], t0
	mov	r4, r0
add	r4, 2
	mov	r5, r3
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r3
	rem	r6, 4
	div	r6, 2
	div	r3, 4
	mov	r3, [r3]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r3, r6
	mov	r5, rsp
	mul	r5, 4
add	r5, 93
	rem	r3, 256
	mov	r6, r5
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r5
	rem	r7, 4
	div	r7, 2
	div	r5, 4
	mov	t0, [r5]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	rem	r3, 256
	mov	r6, t0
	div	r6, r7
	rem	r6, 256
	sub	r3, r6
	mul	r3, r7
	add	r3, t0
	mov	[r5], r3
add	r0, 3
	mov	r3, r4
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r5, r4
	rem	r5, 4
	div	r5, 2
	div	r4, 4
	mov	r4, [r4]
	mul	r5, 65535
add	r5, 1
	mul	r5, r3
	div	r4, r5
	mov	r3, rsp
	mul	r3, 4
add	r3, 94
	rem	r4, 256
	mov	r5, r3
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r3
	rem	r6, 4
	div	r6, 2
	div	r3, 4
	mov	r7, [r3]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	rem	r4, 256
	mov	r5, r7
	div	r5, r6
	rem	r5, 256
	sub	r4, r5
	mul	r4, r6
	add	r4, r7
	mov	[r3], r4
	mov	r3, r0
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r0
	rem	r4, 4
	div	r4, 2
	div	r0, 4
	mov	r0, [r0]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	div	r0, r4
	mov	r3, rsp
	mul	r3, 4
add	r3, 95
	rem	r0, 256
	mov	r4, r3
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r3
	rem	r5, 4
	div	r5, 2
	div	r3, 4
	mov	r6, [r3]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	rem	r0, 256
	mov	r4, r6
	div	r4, r5
	rem	r4, 256
	sub	r0, r4
	mul	r0, r5
	add	r0, r6
	mov	[r3], r0
	mov	r0, [rsp+18]                    // 4-byte Reload
	mov	t1, [rsp+14]                    // 4-byte Reload
	jz	r0, .LBB98_257
// %bb.237:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r0, rsp
	mul	r0, 4
add	r0, 92
	jz	r2, .LBB98_265
// %bb.238:                             // %.preheader1.i58.preheader
                                        //   in Loop: Header=BB98_2 Depth=1
	mov	r0, rsp
	mul	r0, 4
add	r0, 92
	mov	r1, x9
.LBB98_239:                             // %.preheader1.i58
                                        //   Parent Loop BB98_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
add	r0, 1
	mov	r2, r0
	rem	r2, 4
	jz	r2, .LBB98_257
// %bb.240:                             //   in Loop: Header=BB98_239 Depth=2
	mov	r2, r1
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r1
	rem	r3, 4
	div	r3, 2
	mov	r4, r1
	div	r4, 4
	mov	r4, [r4]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	div	r4, r3
	rem	r4, 256
add	r1, 1
	jnz	r4, .LBB98_239
	jmp	.LBB98_265
.LBB98_102:                             //   in Loop: Header=BB98_2 Depth=1
	je	r4, 111, .LBB98_135
// %bb.103:                             //   in Loop: Header=BB98_2 Depth=1
	jne	r4, 112, .LBB98_156
// %bb.104:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r0, [rsp+22]
	mov	r1, r0
add	r1, 4
	mov	[rsp+22], r1
	div	r0, 4
	mov	r1, [r0]
	mov	r0, rsp
	mul	r0, 4
	mov	r2, r0
add	r2, 8
	div	r2, 4
	mov	[r2], t1
	mov	r2, r0
add	r2, 12
	div	r2, 4
	mov	[r2], x15
	mov	r2, r0
add	r2, 16
	div	r2, 4
	mov	[r2], x2
	mov	r2, r0
	div	r2, 4
	mov	[r2], 0
add	r0, 4
	div	r0, 4
	mov	[r0], 0
	mov	r0, rsp
	mul	r0, 4
add	r0, 76
	mov	r2, 0
	mov	r3, 0
	mov	r4, 16
	mov	r5, 0
	mov	r6, 1
	jmp	.LBB98_344
.LBB98_105:                             //   in Loop: Header=BB98_2 Depth=1
	jg	r5, 3, .LBB98_139
// %bb.106:                             //   in Loop: Header=BB98_2 Depth=1
	je	r5, 1, .LBB98_276
// %bb.107:                             //   in Loop: Header=BB98_2 Depth=1
	jne	r5, 2, .LBB98_163
// %bb.108:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r0, [rsp+22]
	mov	r1, r0
add	r1, 4
	mov	[rsp+22], r1
	div	r0, 4
	mov	r1, [r0]
	rem	r1, 65536
	mov	r2, 0
	jmp	.LBB98_278
.LBB98_115:                             //   in Loop: Header=BB98_2 Depth=1
	mov	[rsp+14], x14                   // 4-byte Spill
	mov	x14, x11
	mov	x11, x10
	mov	x10, x6
	mov	x6, x8
	mov	x8, x9
	mov	x9, x13
	mov	x13, x12
	mov	x12, t1
	jl	x2, 0, .LBB98_178
// %bb.116:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r0, x2
add	r0, -2147483648
	inline execute if score r0 vm_regs matches ..-2147483647 run scoreboard players set x2 vm_regs 1
	jmp	.LBB98_179
.LBB98_109:                             //   in Loop: Header=BB98_2 Depth=1
	jz	r0, .LBB98_232
// %bb.110:                             //   in Loop: Header=BB98_2 Depth=1
	mov	x12, 32
	mov	x13, 0
	jne	r4, 101, .LBB98_111
	jmp	.LBB98_233
.LBB98_117:                             //   in Loop: Header=BB98_2 Depth=1
	jne	r4, 37, .LBB98_156
// %bb.118:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r3, [rsp+20]
	mov	r4, [rsp+21]
	jnz	x1, .LBB98_304
// %bb.119:                             //   in Loop: Header=BB98_2 Depth=1
	jl	x15, 2, .LBB98_302
// %bb.120:                             //   in Loop: Header=BB98_2 Depth=1
	jz	r3, .LBB98_334
// %bb.121:                             // %.preheader111.preheader
                                        //   in Loop: Header=BB98_2 Depth=1
	mov	r2, x15
add	r2, 1
	mov	r0, r4
	jmp	.LBB98_123
.LBB98_122:                             //   in Loop: Header=BB98_123 Depth=2
add	r2, -1
	mov	[rsp+21], r0
	mov	r4, r0
	jle	r2, 2, .LBB98_303
.LBB98_123:                             // %.preheader111
                                        //   Parent Loop BB98_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
add	r0, 1
	jz	r3, .LBB98_122
// %bb.124:                             // %.preheader111
                                        //   in Loop: Header=BB98_123 Depth=2
	mov	r5, r3
add	r5, -2147483648
	mov	r6, r0
add	r6, -2147483648
	jge	r6, r5, .LBB98_122
// %bb.125:                             //   in Loop: Header=BB98_123 Depth=2
	mov	r0, [rsp+19]
	add	r0, r4
	mov	r3, r0
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r0
	rem	r4, 4
	div	r4, 2
	div	r0, 4
	mov	r5, [r0]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	mov	r3, r1
	rem	r3, 256
	mov	r6, r5
	div	r6, r4
	rem	r6, 256
	sub	r3, r6
	mul	r3, r4
	add	r3, r5
	mov	[r0], r3
	mov	r0, [rsp+21]
	mov	r3, [rsp+20]
add	r0, 1
	jmp	.LBB98_122
.LBB98_126:                             //   in Loop: Header=BB98_2 Depth=1
	jg	r5, 3, .LBB98_243
// %bb.127:                             //   in Loop: Header=BB98_2 Depth=1
	je	r5, 1, .LBB98_336
// %bb.128:                             //   in Loop: Header=BB98_2 Depth=1
	jne	r5, 2, .LBB98_267
// %bb.129:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r0, [rsp+22]
	mov	r1, r0
add	r1, 4
	mov	[rsp+22], r1
	div	r0, 4
	mov	r1, [r0]
	rem	r1, 65536
	mov	r2, 0
	jmp	.LBB98_338
.LBB98_130:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r0, [rsp+22]
	mov	r1, r0
add	r1, 4
	mov	[rsp+22], r1
	div	r0, 4
	mov	r1, [r0]
	mov	r0, [rsp+12]                    // 4-byte Reload
	inline execute unless score r1 vm_regs matches 0 run scoreboard players operation r0 vm_regs = r1 vm_regs
	mov	r1, r0
	rem	r1, 4
	mov	r2, r0
	jz	r1, .LBB98_164
// %bb.131:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r2, r0
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	div	r1, 2
	mov	r3, r0
	div	r3, 4
	mov	r3, [r3]
	mul	r1, 65535
add	r1, 1
	mul	r1, r2
	div	r3, r1
	rem	r3, 256
	jz	r3, .LBB98_315
// %bb.132:                             // %.preheader1.i94.preheader
                                        //   in Loop: Header=BB98_2 Depth=1
	mov	r2, r0
add	r2, 1
	mov	r1, r0
.LBB98_133:                             // %.preheader1.i94
                                        //   Parent Loop BB98_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
add	r1, 1
	mov	r3, r1
	rem	r3, 4
	jz	r3, .LBB98_164
// %bb.134:                             //   in Loop: Header=BB98_133 Depth=2
	mov	r3, r2
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r2
	rem	r4, 4
	div	r4, 2
	mov	r5, r2
	div	r5, 4
	mov	r5, [r5]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	div	r5, r4
	rem	r5, 256
add	r2, 1
	jnz	r5, .LBB98_133
	jmp	.LBB98_168
.LBB98_135:                             //   in Loop: Header=BB98_2 Depth=1
	jg	r5, 3, .LBB98_247
// %bb.136:                             //   in Loop: Header=BB98_2 Depth=1
	je	r5, 1, .LBB98_340
// %bb.137:                             //   in Loop: Header=BB98_2 Depth=1
	jne	r5, 2, .LBB98_268
// %bb.138:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r0, [rsp+22]
	mov	r1, r0
add	r1, 4
	mov	[rsp+22], r1
	div	r0, 4
	mov	r1, [r0]
	rem	r1, 65536
	mov	r2, 0
	jmp	.LBB98_342
.LBB98_139:                             //   in Loop: Header=BB98_2 Depth=1
	je	r5, 4, .LBB98_277
// %bb.140:                             //   in Loop: Header=BB98_2 Depth=1
	je	r5, 6, .LBB98_163
// %bb.141:                             //   in Loop: Header=BB98_2 Depth=1
	jne	r5, 7, .LBB98_163
// %bb.142:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r0, [rsp+22]
	mov	r1, r0
add	r1, 4
	mov	[rsp+22], r1
	div	r0, 4
	mov	r1, [r0]
	mov	r2, r1
	div	r2, 1073741824
	div	r2, 2
	jmp	.LBB98_278
.LBB98_143:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r0, [rsp+22]
	mov	r1, r0
add	r1, 4
	mov	[rsp+22], r1
	div	r0, 4
	mov	r0, [r0]
	inline execute if score x15 vm_regs matches ..1 run scoreboard players set x15 vm_regs 1
	jz	x1, .LBB98_269
// %bb.144:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r2, [rsp+21]
	mov	r3, [rsp+20]
	mov	r1, r2
add	r1, 1
	jz	r3, .LBB98_147
// %bb.145:                             //   in Loop: Header=BB98_2 Depth=1
add	r3, -2147483648
	mov	r4, r1
add	r4, -2147483648
	jge	r4, r3, .LBB98_147
// %bb.146:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r1, [rsp+19]
	add	r1, r2
	mov	r2, r1
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r1
	rem	r3, 4
	div	r3, 2
	div	r1, 4
	mov	r4, [r1]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	rem	r0, 256
	mov	r2, r4
	div	r2, r3
	rem	r2, 256
	sub	r0, r2
	mul	r0, r3
	add	r0, r4
	mov	[r1], r0
	mov	r2, [rsp+21]
	mov	r1, r2
add	r1, 1
.LBB98_147:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r0, x15
add	r0, -1
	mov	[rsp+21], r1
	jz	r0, .LBB98_2
// %bb.148:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r3, [rsp+20]
	jnz	r3, .LBB98_150
	jmp	.LBB98_333
.LBB98_149:                             //   in Loop: Header=BB98_150 Depth=2
	mov	r3, [rsp+20]
add	r0, -1
	mov	r1, r2
.LBB98_150:                             // %.preheader115
                                        //   Parent Loop BB98_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r2, r1
add	r2, 1
	jz	r3, .LBB98_153
// %bb.151:                             // %.preheader115
                                        //   in Loop: Header=BB98_150 Depth=2
add	r3, -2147483648
	mov	r4, r2
add	r4, -2147483648
	jge	r4, r3, .LBB98_153
// %bb.152:                             //   in Loop: Header=BB98_150 Depth=2
	mov	r2, [rsp+19]
	add	r2, r1
	mov	r1, r2
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r3, r2
	rem	r3, 4
	div	r2, 4
	mov	r4, [r2]
	div	r3, 2
	mul	r3, 65535
add	r3, 1
	mul	r3, r1
	mov	r1, r4
	div	r1, r3
	rem	r1, 256
	mov	r5, 32
	sub	r5, r1
	mul	r5, r3
	add	r5, r4
	mov	[r2], r5
	mov	r2, [rsp+21]
add	r2, 1
.LBB98_153:                             //   in Loop: Header=BB98_150 Depth=2
	mov	[rsp+21], r2
	jg	r0, 1, .LBB98_149
	jmp	.LBB98_2
.LBB98_154:                             //   in Loop: Header=BB98_2 Depth=1
	je	r5, 4, .LBB98_283
.LBB98_155:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r1, [rsp+22]
	mov	r2, r1
add	r2, 4
	mov	[rsp+22], r2
	div	r1, 4
	mov	r1, [r1]
	mov	r2, r1
	div	r2, 1073741824
	div	r2, 2
	jle	r2, -1, .LBB98_284
.LBB98_282:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r4, rsp
	mul	r4, 4
	mov	r5, r4
	div	r5, 4
	mov	[r5], r3
	mov	r3, r4
add	r3, 4
	div	r3, 4
	mov	[r3], r0
	mov	r0, r4
add	r0, 8
	div	r0, 4
	mov	[r0], t1
	mov	r0, r4
add	r0, 12
	div	r0, 4
	mov	[r0], x15
add	r4, 16
	div	r4, 4
	mov	[r4], x2
	jmp	.LBB98_339
.LBB98_156:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r1, [rsp+21]
	mov	r2, [rsp+20]
	mov	r0, r1
add	r0, 1
	jz	r2, .LBB98_162
// %bb.157:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r3, r2
add	r3, -2147483648
	mov	r5, r0
add	r5, -2147483648
	jge	r5, r3, .LBB98_159
// %bb.158:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r0, [rsp+19]
	add	r0, r1
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, r0
	rem	r2, 4
	div	r0, 4
	mov	r3, [r0]
	div	r2, 2
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	mov	r1, r3
	div	r1, r2
	rem	r1, 256
	mov	r5, 37
	sub	r5, r1
	mul	r5, r2
	add	r5, r3
	mov	[r0], r5
	mov	r1, [rsp+21]
	mov	r2, [rsp+20]
	mov	r0, r1
add	r0, 1
.LBB98_159:                             //   in Loop: Header=BB98_2 Depth=1
	mov	[rsp+21], r0
	jz	r2, .LBB98_162
// %bb.160:                             //   in Loop: Header=BB98_2 Depth=1
add	r1, 2
add	r2, -2147483648
add	r1, -2147483648
	jge	r1, r2, .LBB98_162
// %bb.161:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r1, [rsp+19]
	add	r1, r0
	mov	r0, r1
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r2, r1
	rem	r2, 4
	div	r1, 4
	mov	r3, [r1]
	div	r2, 2
	mul	r2, 65535
add	r2, 1
	mul	r2, r0
	mov	r0, r3
	div	r0, r2
	rem	r0, 256
	sub	r4, r0
	mul	r4, r2
	add	r4, r3
	mov	[r1], r4
	mov	r0, [rsp+21]
.LBB98_162:                             //   in Loop: Header=BB98_2 Depth=1
add	r0, 1
	mov	[rsp+21], r0
	jmp	.LBB98_2
.LBB98_163:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r0, [rsp+22]
	mov	r1, r0
add	r1, 4
	mov	[rsp+22], r1
	div	r0, 4
	mov	r1, [r0]
	mov	r2, 0
	jmp	.LBB98_278
.LBB98_241:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r2, 0
	mov	r3, 0
	inline execute unless score x2 vm_regs matches 0.. run scoreboard players set x2 vm_regs 6
	mov	r0, x4
	mov	r1, x5
	call	__eqdf2
	jnz	rax, .LBB98_285
// %bb.242:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r0, rsp
	mul	r0, 4
add	r0, 413
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, r0
	rem	r2, 4
	div	r2, 2
	div	r0, 4
	mov	r3, [r0]
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	mov	x6, 0
	mov	r1, r3
	div	r1, r2
	rem	r1, 256
	mov	r4, 0
	sub	r4, r1
	mul	r4, r2
	add	r4, r3
	mov	[r0], r4
	mov	r1, 48
	jmp	.LBB98_367
.LBB98_164:                             // %.loopexit.i95.preheader
                                        //   in Loop: Header=BB98_2 Depth=1
	mov	r3, r2
add	r3, -4
add	r2, -1
.LBB98_165:                             // %.loopexit.i95
                                        //   Parent Loop BB98_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
add	r3, 4
	mov	r1, r3
	div	r1, 4
	mov	r4, [r1]
	mov	r1, r2
	mov	r5, r4
	rem	r5, 256
	mov	r6, r4
	div	r6, 256
	rem	r6, 256
	mov	r7, r4
	div	r7, 65536
	rem	r7, 256
	div	r4, 16777216
	rem	r4, 256
	mul	r4, r5
	mul	r4, r6
	mul	r4, r7
add	r2, 4
	jnz	r4, .LBB98_165
// %bb.166:                             // %.preheader.i96.preheader
                                        //   in Loop: Header=BB98_2 Depth=1
	mov	r2, 0
.LBB98_167:                             // %.preheader.i96
                                        //   Parent Loop BB98_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r4, r3
	add	r4, r2
	mov	r5, r4
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r4
	rem	r6, 4
	div	r6, 2
	div	r4, 4
	mov	r4, [r4]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r4, r6
	rem	r4, 256
add	r1, 1
add	r2, 1
	jnz	r4, .LBB98_167
.LBB98_168:                             // %strlen.exit97
                                        //   in Loop: Header=BB98_2 Depth=1
	sub	r1, r0
	jl	x2, 0, .LBB98_170
.LBB98_169:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r2, r1
add	r2, -2147483648
	mov	r3, x2
add	r3, -2147483648
	inline execute if score r3 vm_regs < r2 vm_regs run scoreboard players operation r1 vm_regs = x2 vm_regs
.LBB98_170:                             //   in Loop: Header=BB98_2 Depth=1
	jnz	x1, .LBB98_317
// %bb.171:                             //   in Loop: Header=BB98_2 Depth=1
	jle	x15, r1, .LBB98_317
// %bb.172:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r5, [rsp+20]
	mov	r4, [rsp+21]
	mov	r2, x15
	sub	r2, r1
	jz	r5, .LBB98_316
// %bb.173:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r3, r4
add	r3, 1
	jnz	r5, .LBB98_174
	jmp	.LBB98_176
.LBB98_177:                             //   in Loop: Header=BB98_176 Depth=2
	mov	r5, [rsp+20]
add	r2, -1
	mov	r4, r3
add	r3, 1
	jz	r5, .LBB98_176
.LBB98_174:                             // %.preheader159
                                        //   in Loop: Header=BB98_2 Depth=1
add	r5, -2147483648
	mov	r6, r3
add	r6, -2147483648
	jge	r6, r5, .LBB98_176
// %bb.175:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r3, [rsp+19]
	add	r3, r4
	mov	r4, r3
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r3
	rem	r5, 4
	div	r3, 4
	mov	r6, [r3]
	div	r5, 2
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	mov	r4, r6
	div	r4, r5
	rem	r4, 256
	mov	r7, 32
	sub	r7, r4
	mul	r7, r5
	add	r7, r6
	mov	[r3], r7
	mov	r3, [rsp+21]
add	r3, 1
.LBB98_176:                             //   Parent Loop BB98_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	[rsp+21], r3
	jg	r2, 1, .LBB98_177
.LBB98_317:                             // %.loopexit160
                                        //   in Loop: Header=BB98_2 Depth=1
	jz	r1, .LBB98_325
.LBB98_318:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r5, [rsp+20]
	mov	r3, [rsp+21]
	jz	r5, .LBB98_324
// %bb.319:                             // %.preheader157.preheader
                                        //   in Loop: Header=BB98_2 Depth=1
	mov	r2, r1
add	r2, -1
	mov	r4, r3
add	r4, 1
	jnz	r5, .LBB98_320
	jmp	.LBB98_322
.LBB98_323:                             //   in Loop: Header=BB98_322 Depth=2
	mov	r5, [rsp+20]
add	r0, 1
add	r2, -1
	mov	r3, r4
add	r4, 1
	jz	r5, .LBB98_322
.LBB98_320:                             // %.preheader157
                                        //   in Loop: Header=BB98_2 Depth=1
add	r5, -2147483648
	mov	r6, r4
add	r6, -2147483648
	jge	r6, r5, .LBB98_322
// %bb.321:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r4, r0
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r0
	rem	r5, 4
	div	r5, 2
	mul	r5, 65535
	mov	r6, r0
	div	r6, 4
	mov	r6, [r6]
	mov	r7, [rsp+19]
add	r5, 1
	mul	r5, r4
	div	r6, r5
	add	r7, r3
	rem	r6, 256
	mov	r3, r7
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r7
	rem	r4, 4
	div	r4, 2
	div	r7, 4
	mov	r5, [r7]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	rem	r6, 256
	mov	r3, r5
	div	r3, r4
	rem	r3, 256
	sub	r6, r3
	mul	r6, r4
	add	r6, r5
	mov	[r7], r6
	mov	r4, [rsp+21]
add	r4, 1
.LBB98_322:                             //   Parent Loop BB98_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	[rsp+21], r4
	jnz	r2, .LBB98_323
	jmp	.LBB98_325
.LBB98_178:                             //   in Loop: Header=BB98_2 Depth=1
	mov	x2, 6
.LBB98_179:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r0, x4
	mov	r1, x5
	mov	r2, x4
	mov	r3, x5
	call	__unorddf2
	jnz	rax, .LBB98_488
// %bb.180:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r2, -1
	mov	r3, 2146435071
	mov	r0, x4
	mov	r1, x5
	call	__gtdf2
	jl	rax, 1, .LBB98_187
// %bb.181:                             //   in Loop: Header=BB98_2 Depth=1
	rem	x7, 256
add	x7, -2147483648
	mov	r0, [rsp+16]                    // 4-byte Reload
	mov	r1, [rsp+15]                    // 4-byte Reload
.LBB98_182:                             // %memcpy.exit63
                                        //   in Loop: Header=BB98_2 Depth=1
	inline execute unless score x7 vm_regs matches -2147483557.. run scoreboard players operation r0 vm_regs = r1 vm_regs
	mov	r3, r0
add	r3, 1
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r4, r0
	rem	r4, 4
	div	r4, 2
	mov	r2, r0
	div	r2, 4
	mov	r2, [r2]
	mul	r4, 65535
add	r4, 1
	mul	r4, r1
	div	r2, r4
	mov	r1, rsp
	mul	r1, 4
add	r1, 92
	rem	r2, 256
	mov	r4, r1
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r1
	rem	r5, 4
	div	r5, 2
	mov	r6, r1
	div	r6, 4
	mov	r7, [r6]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	rem	r2, 256
	mov	r4, r7
	div	r4, r5
	rem	r4, 256
	mov	t0, r2
	sub	t0, r4
	mul	t0, r5
	add	t0, r7
	mov	[r6], t0
	mov	r4, r0
add	r4, 2
	mov	r5, r3
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r3
	rem	r6, 4
	div	r6, 2
	div	r3, 4
	mov	r3, [r3]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r3, r6
	mov	r5, rsp
	mul	r5, 4
add	r5, 93
	rem	r3, 256
	mov	r6, r5
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r5
	rem	r7, 4
	div	r7, 2
	div	r5, 4
	mov	t0, [r5]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	rem	r3, 256
	mov	r6, t0
	div	r6, r7
	rem	r6, 256
	sub	r3, r6
	mul	r3, r7
	add	r3, t0
	mov	[r5], r3
add	r0, 3
	mov	r3, r4
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r5, r4
	rem	r5, 4
	div	r5, 2
	div	r4, 4
	mov	r4, [r4]
	mul	r5, 65535
add	r5, 1
	mul	r5, r3
	div	r4, r5
	mov	r3, rsp
	mul	r3, 4
add	r3, 94
	rem	r4, 256
	mov	r5, r3
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r3
	rem	r6, 4
	div	r6, 2
	div	r3, 4
	mov	r7, [r3]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	rem	r4, 256
	mov	r5, r7
	div	r5, r6
	rem	r5, 256
	sub	r4, r5
	mul	r4, r6
	add	r4, r7
	mov	[r3], r4
	mov	r3, r0
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r0
	rem	r4, 4
	div	r4, 2
	div	r0, 4
	mov	r0, [r0]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	div	r0, r4
	mov	r3, rsp
	mul	r3, 4
add	r3, 95
	rem	r0, 256
	mov	r4, r3
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r3
	rem	r5, 4
	div	r5, 2
	div	r3, 4
	mov	r6, [r3]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	rem	r0, 256
	mov	r4, r6
	div	r4, r5
	rem	r4, 256
	sub	r0, r4
	mul	r0, r5
	add	r0, r6
	mov	[r3], r0
	mov	r0, [rsp+18]                    // 4-byte Reload
	mov	t1, x12
	mov	x12, x13
	mov	x13, x9
	mov	x9, x8
	mov	x8, x6
	mov	x6, x10
	mov	x10, x11
	mov	x11, x14
	mov	x14, [rsp+14]                   // 4-byte Reload
	jz	r0, .LBB98_253
// %bb.183:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r0, rsp
	mul	r0, 4
add	r0, 92
	jz	r2, .LBB98_447
// %bb.184:                             // %.preheader1.i64.preheader
                                        //   in Loop: Header=BB98_2 Depth=1
	mov	r0, rsp
	mul	r0, 4
add	r0, 92
	mov	r1, x9
.LBB98_185:                             // %.preheader1.i64
                                        //   Parent Loop BB98_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
add	r0, 1
	mov	r2, r0
	rem	r2, 4
	jz	r2, .LBB98_253
// %bb.186:                             //   in Loop: Header=BB98_185 Depth=2
	mov	r2, r1
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r1
	rem	r3, 4
	div	r3, 2
	mov	r4, r1
	div	r4, 4
	mov	r4, [r4]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	div	r4, r3
	rem	r4, 256
add	r1, 1
	jnz	r4, .LBB98_185
	jmp	.LBB98_447
.LBB98_187:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r3, rsp
	mul	r3, 4
add	r3, 92
	mov	r0, x4
	mov	r1, x5
	mov	r2, x2
	call	gcvt_fast
	mov	t1, x12
	mov	x12, x13
	mov	x13, x9
	mov	x9, x8
	mov	x8, x6
	mov	x6, x10
	mov	x10, x11
	mov	x11, x14
	mov	x14, [rsp+14]                   // 4-byte Reload
	jz	x3, .LBB98_432
// %bb.188:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r0, rsp
	mul	r0, 4
add	r0, 92
	mov	r1, [rsp+18]                    // 4-byte Reload
	jz	r1, .LBB98_194
// %bb.189:                             // %.preheader152.preheader
                                        //   in Loop: Header=BB98_2 Depth=1
	mov	r0, rsp
	mul	r0, 4
add	r0, 92
	mov	r1, [rsp+9]                     // 4-byte Reload
.LBB98_190:                             // %.preheader152
                                        //   Parent Loop BB98_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r3, r0
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r0
	rem	r4, 4
	div	r4, 2
	mov	r2, r0
	div	r2, 4
	mov	r2, [r2]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	div	r2, r4
	rem	r2, 256
	jz	r2, .LBB98_199
// %bb.191:                             // %.preheader152
                                        //   in Loop: Header=BB98_190 Depth=2
	je	r2, 101, .LBB98_396
// %bb.192:                             //   in Loop: Header=BB98_190 Depth=2
add	r1, -1
add	r0, 1
	jnz	r1, .LBB98_190
	jmp	.LBB98_194
.LBB98_193:                             //   in Loop: Header=BB98_194 Depth=2
add	r0, 4
.LBB98_194:                             // %.loopexit9.i
                                        //   Parent Loop BB98_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r1, r0
	div	r1, 4
	mov	r1, [r1]
	mov	r2, r1
	rem	r2, 256
	mov	r3, r1
	div	r3, 256
	rem	r3, 256
	mov	r4, r1
	div	r4, 65536
	rem	r4, 256
	mov	r5, r1
	div	r5, 16777216
	rem	r5, 256
	mul	r5, r2
	mul	r5, r3
	mul	r5, r4
	jz	r5, .LBB98_196
// %bb.195:                             // %.preheader5.i
                                        //   in Loop: Header=BB98_194 Depth=2
	mov	r2, 1701143909
	mov	t4, r1
	mov	t5, r2
	call	__mcasm_and_255
	mov	r2, rax
	add	r2, r2
	sub	r1, r2
add	r1, 1701143909
	mov	r2, r1
	rem	r2, 256
	mov	r3, r1
	div	r3, 256
	rem	r3, 256
	mov	r4, r1
	div	r4, 65536
	rem	r4, 256
	div	r1, 16777216
	rem	r1, 256
	mul	r1, r2
	mul	r1, r3
	mul	r1, r4
	jnz	r1, .LBB98_193
.LBB98_196:                             // %.loopexit6.i.preheader
                                        //   in Loop: Header=BB98_2 Depth=1
add	r0, -1
.LBB98_197:                             // %.loopexit6.i
                                        //   Parent Loop BB98_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
add	r0, 1
	mov	r2, r0
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r0
	rem	r3, 4
	div	r3, 2
	mov	r1, r0
	div	r1, 4
	mov	r1, [r1]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	div	r1, r3
	rem	r1, 256
	je	r1, 101, .LBB98_396
// %bb.198:                             // %.loopexit6.i
                                        //   in Loop: Header=BB98_197 Depth=2
	jnz	r1, .LBB98_197
.LBB98_199:                             // %.loopexit150
                                        //   in Loop: Header=BB98_2 Depth=1
	mov	r0, rsp
	mul	r0, 4
add	r0, 92
	mov	r1, [rsp+18]                    // 4-byte Reload
	jz	r1, .LBB98_205
// %bb.200:                             // %.preheader146.preheader
                                        //   in Loop: Header=BB98_2 Depth=1
	mov	r0, rsp
	mul	r0, 4
add	r0, 92
	mov	r1, [rsp+9]                     // 4-byte Reload
.LBB98_201:                             // %.preheader146
                                        //   Parent Loop BB98_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r3, r0
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r0
	rem	r4, 4
	div	r4, 2
	mov	r2, r0
	div	r2, 4
	mov	r2, [r2]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	div	r2, r4
	rem	r2, 256
	jz	r2, .LBB98_210
// %bb.202:                             // %.preheader146
                                        //   in Loop: Header=BB98_201 Depth=2
	je	r2, 69, .LBB98_396
// %bb.203:                             //   in Loop: Header=BB98_201 Depth=2
add	r1, -1
add	r0, 1
	jnz	r1, .LBB98_201
	jmp	.LBB98_205
.LBB98_204:                             //   in Loop: Header=BB98_205 Depth=2
add	r0, 4
.LBB98_205:                             // %.loopexit9.i69
                                        //   Parent Loop BB98_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r1, r0
	div	r1, 4
	mov	r1, [r1]
	mov	r2, r1
	rem	r2, 256
	mov	r3, r1
	div	r3, 256
	rem	r3, 256
	mov	r4, r1
	div	r4, 65536
	rem	r4, 256
	mov	r5, r1
	div	r5, 16777216
	rem	r5, 256
	mul	r5, r2
	mul	r5, r3
	mul	r5, r4
	jz	r5, .LBB98_207
// %bb.206:                             // %.preheader5.i70
                                        //   in Loop: Header=BB98_205 Depth=2
	mov	r2, 1162167621
	mov	t4, r1
	mov	t5, r2
	call	__mcasm_and_255
	mov	r2, rax
	add	r2, r2
	sub	r1, r2
add	r1, 1162167621
	mov	r2, r1
	rem	r2, 256
	mov	r3, r1
	div	r3, 256
	rem	r3, 256
	mov	r4, r1
	div	r4, 65536
	rem	r4, 256
	div	r1, 16777216
	rem	r1, 256
	mul	r1, r2
	mul	r1, r3
	mul	r1, r4
	jnz	r1, .LBB98_204
.LBB98_207:                             // %.loopexit6.i71.preheader
                                        //   in Loop: Header=BB98_2 Depth=1
add	r0, -1
.LBB98_208:                             // %.loopexit6.i71
                                        //   Parent Loop BB98_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
add	r0, 1
	mov	r2, r0
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r0
	rem	r3, 4
	div	r3, 2
	mov	r1, r0
	div	r1, 4
	mov	r1, [r1]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	div	r1, r3
	rem	r1, 256
	je	r1, 69, .LBB98_396
// %bb.209:                             // %.loopexit6.i71
                                        //   in Loop: Header=BB98_208 Depth=2
	jnz	r1, .LBB98_208
.LBB98_210:                             // %.loopexit144
                                        //   in Loop: Header=BB98_2 Depth=1
	mov	r1, rsp
	mul	r1, 4
add	r1, 92
	mov	r0, [rsp+18]                    // 4-byte Reload
	jz	r0, .LBB98_392
// %bb.211:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r0, rsp
	mul	r0, 4
add	r0, 92
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, r0
	rem	r2, 4
	div	r2, 2
	mov	r3, r0
	div	r3, 4
	mov	r3, [r3]
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	div	r3, r2
	rem	r3, 256
	jz	r3, .LBB98_396
// %bb.212:                             // %.preheader1.i74.preheader
                                        //   in Loop: Header=BB98_2 Depth=1
	mov	r0, rsp
	mul	r0, 4
add	r0, 92
	mov	r1, x9
.LBB98_213:                             // %.preheader1.i74
                                        //   Parent Loop BB98_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
add	r0, 1
	mov	r2, r0
	rem	r2, 4
	jz	r2, .LBB98_392
// %bb.214:                             //   in Loop: Header=BB98_213 Depth=2
	mov	r2, r1
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r1
	rem	r3, 4
	div	r3, 2
	mov	r4, r1
	div	r4, 4
	mov	r4, [r4]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	div	r4, r3
	rem	r4, 256
add	r1, 1
	jnz	r4, .LBB98_213
	jmp	.LBB98_396
.LBB98_215:                             //   in Loop: Header=BB98_2 Depth=1
	mov	x2, 6
.LBB98_216:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r0, x4
	mov	r1, x5
	mov	r2, x4
	mov	r3, x5
	call	__unorddf2
	jnz	rax, .LBB98_489
// %bb.217:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r2, -1
	mov	r3, 2146435071
	mov	r0, x4
	mov	r1, x5
	call	__gtdf2
	jl	rax, 1, .LBB98_224
// %bb.218:                             //   in Loop: Header=BB98_2 Depth=1
	rem	x7, 256
add	x7, -2147483648
	mov	r0, [rsp+16]                    // 4-byte Reload
	mov	r1, [rsp+15]                    // 4-byte Reload
.LBB98_219:                             // %memcpy.exit
                                        //   in Loop: Header=BB98_2 Depth=1
	inline execute unless score x7 vm_regs matches -2147483557.. run scoreboard players operation r0 vm_regs = r1 vm_regs
	mov	r3, r0
add	r3, 1
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r4, r0
	rem	r4, 4
	div	r4, 2
	mov	r2, r0
	div	r2, 4
	mov	r2, [r2]
	mul	r4, 65535
add	r4, 1
	mul	r4, r1
	div	r2, r4
	mov	r1, rsp
	mul	r1, 4
add	r1, 92
	rem	r2, 256
	mov	r4, r1
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r1
	rem	r5, 4
	div	r5, 2
	mov	r6, r1
	div	r6, 4
	mov	r7, [r6]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	rem	r2, 256
	mov	r4, r7
	div	r4, r5
	rem	r4, 256
	mov	t0, r2
	sub	t0, r4
	mul	t0, r5
	add	t0, r7
	mov	[r6], t0
	mov	r4, r0
add	r4, 2
	mov	r5, r3
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r3
	rem	r6, 4
	div	r6, 2
	div	r3, 4
	mov	r3, [r3]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r3, r6
	mov	r5, rsp
	mul	r5, 4
add	r5, 93
	rem	r3, 256
	mov	r6, r5
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r5
	rem	r7, 4
	div	r7, 2
	div	r5, 4
	mov	t0, [r5]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	rem	r3, 256
	mov	r6, t0
	div	r6, r7
	rem	r6, 256
	sub	r3, r6
	mul	r3, r7
	add	r3, t0
	mov	[r5], r3
add	r0, 3
	mov	r3, r4
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r5, r4
	rem	r5, 4
	div	r5, 2
	div	r4, 4
	mov	r4, [r4]
	mul	r5, 65535
add	r5, 1
	mul	r5, r3
	div	r4, r5
	mov	r3, rsp
	mul	r3, 4
add	r3, 94
	rem	r4, 256
	mov	r5, r3
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r3
	rem	r6, 4
	div	r6, 2
	div	r3, 4
	mov	r7, [r3]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	rem	r4, 256
	mov	r5, r7
	div	r5, r6
	rem	r5, 256
	sub	r4, r5
	mul	r4, r6
	add	r4, r7
	mov	[r3], r4
	mov	r3, r0
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r0
	rem	r4, 4
	div	r4, 2
	div	r0, 4
	mov	r0, [r0]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	div	r0, r4
	mov	r3, rsp
	mul	r3, 4
add	r3, 95
	rem	r0, 256
	mov	r4, r3
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r3
	rem	r5, 4
	div	r5, 2
	div	r3, 4
	mov	r6, [r3]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	rem	r0, 256
	mov	r4, r6
	div	r4, r5
	rem	r4, 256
	sub	r0, r4
	mul	r0, r5
	add	r0, r6
	mov	[r3], r0
	mov	r0, [rsp+18]                    // 4-byte Reload
	mov	t1, x12
	mov	x12, x13
	mov	x13, [rsp+17]                   // 4-byte Reload
	jz	r0, .LBB98_261
// %bb.220:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r0, rsp
	mul	r0, 4
add	r0, 92
	jz	r2, .LBB98_265
// %bb.221:                             // %.preheader1.i.preheader
                                        //   in Loop: Header=BB98_2 Depth=1
	mov	r0, rsp
	mul	r0, 4
add	r0, 92
	mov	r1, x9
.LBB98_222:                             // %.preheader1.i
                                        //   Parent Loop BB98_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
add	r0, 1
	mov	r2, r0
	rem	r2, 4
	jz	r2, .LBB98_261
// %bb.223:                             //   in Loop: Header=BB98_222 Depth=2
	mov	r2, r1
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r1
	rem	r3, 4
	div	r3, 2
	mov	r4, r1
	div	r4, 4
	mov	r4, [r4]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	div	r4, r3
	rem	r4, 256
add	r1, 1
	jnz	r4, .LBB98_222
	jmp	.LBB98_265
.LBB98_224:                             //   in Loop: Header=BB98_2 Depth=1
	mov	x7, x14
	mov	x14, x9
	mov	x9, x11
	mov	r0, x4
	mov	r1, x5
	call	__fixdfsi
	mov	x6, rax
	mov	r0, rax
	call	__floatsidf
	mov	r3, t0
	mov	r0, x4
	mov	r1, x5
	mov	r2, rax
	call	__ltdf2
	inline execute store success score r0 vm_regs unless score rax vm_regs matches 0..
	sub	x6, r0
	mov	[rsp+14], x6                    // 4-byte Spill
	mov	r0, x6
	call	__floatsidf
	mov	r3, t0
	mov	r0, x4
	mov	r1, x5
	mov	r2, rax
	call	__subdf3
	mov	x4, rax
	mov	x5, t0
	mov	r2, 0
	mov	r3, 0
	mov	x6, 0
	mov	r0, rax
	mov	r1, t0
	call	__ltdf2
	inline execute unless score rax vm_regs matches 0.. run scoreboard players set x5 vm_regs 0
	inline execute unless score rax vm_regs matches 0.. run scoreboard players set x4 vm_regs 0
	mov	x11, x2
add	x11, 1
.LBB98_225:                             //   Parent Loop BB98_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r2, 0
	mov	r3, 1076101120
	mov	r0, x4
	mov	r1, x5
	call	__muldf3
	mov	x4, rax
	mov	x5, t0
	mov	r0, rax
	mov	r1, t0
	call	__fixdfsi
	inline execute if score rax vm_regs matches 9.. run scoreboard players set rax vm_regs 9
	mov	r0, rax
add	r0, 48
	mov	r1, rsp
	mul	r1, 4
add	r1, 348
	add	r1, x6
	rem	r0, 256
	mov	r2, r1
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r1
	rem	r3, 4
	div	r1, 4
	mov	r4, [r1]
	div	r3, 2
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	mov	r2, r4
	div	r2, r3
	rem	r2, 256
	sub	r0, r2
	mul	r0, r3
	add	r0, r4
	mov	[r1], r0
	mov	r0, rax
	call	__floatsidf
	mov	r3, t0
	mov	r0, x4
	mov	r1, x5
	mov	r2, rax
	call	__subdf3
	mov	r2, 0
	mov	r3, 0
	mov	x4, rax
	mov	x5, t0
	mov	r0, rax
	mov	r1, t0
	call	__ltdf2
	inline execute unless score rax vm_regs matches 0.. run scoreboard players set x5 vm_regs 0
add	x6, 1
	inline execute unless score rax vm_regs matches 0.. run scoreboard players set x4 vm_regs 0
	jne	x11, x6, .LBB98_225
// %bb.226:                             //   in Loop: Header=BB98_2 Depth=1
	mov	x11, x9
	mov	x9, x14
	mov	x6, [rsp+13]                    // 4-byte Reload
	mov	x14, [rsp+11]                   // 4-byte Reload
	mov	r0, rsp
	mul	r0, 4
add	r0, 348
	jz	x2, .LBB98_298
// %bb.227:                             //   in Loop: Header=BB98_2 Depth=1
	add	r0, x2
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, r0
	rem	r2, 4
	div	r2, 2
	div	r0, 4
	mov	r3, [r0]
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	div	r3, r2
	rem	r3, 256
	mul	r3, 16777216
	div	r3, 16777216
	mov	r0, [rsp+14]                    // 4-byte Reload
	jl	r3, 53, .LBB98_299
// %bb.228:                             // %.preheader128.preheader
                                        //   in Loop: Header=BB98_2 Depth=1
	mov	r2, x2
.LBB98_229:                             // %.preheader128
                                        //   Parent Loop BB98_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r1, x8
	add	r1, r2
	mov	r5, r1
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r3, r1
	rem	r3, 4
	div	r3, 2
	div	r1, 4
	mov	r4, [r1]
	mul	r3, 65535
add	r3, 1
	mul	r3, r5
	div	r4, r3
	rem	r4, 256
	jne	r4, 57, .LBB98_354
// %bb.230:                             //   in Loop: Header=BB98_229 Depth=2
	mov	r4, [r1]
add	r2, -1
	mov	r5, r4
	div	r5, r3
	rem	r5, 256
	mov	r6, 48
	sub	r6, r5
	mul	r6, r3
	add	r6, r4
	mov	r3, r2
add	r3, 1
	mov	[r1], r6
	jg	r3, 1, .LBB98_229
// %bb.231:                             //   in Loop: Header=BB98_2 Depth=1
add	r0, 1
	jnz	r0, .LBB98_300
	jmp	.LBB98_355
.LBB98_232:                             //   in Loop: Header=BB98_2 Depth=1
	mov	x14, 0
	mov	x13, 1
	mov	x12, 0
	jne	r4, 101, .LBB98_111
	jmp	.LBB98_233
.LBB98_243:                             //   in Loop: Header=BB98_2 Depth=1
	je	r5, 4, .LBB98_337
// %bb.244:                             //   in Loop: Header=BB98_2 Depth=1
	je	r5, 6, .LBB98_267
// %bb.245:                             //   in Loop: Header=BB98_2 Depth=1
	jne	r5, 7, .LBB98_267
// %bb.246:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r0, [rsp+22]
	mov	r1, r0
add	r1, 4
	mov	[rsp+22], r1
	div	r0, 4
	mov	r1, [r0]
	mov	r2, r1
	div	r2, 1073741824
	div	r2, 2
	jmp	.LBB98_338
.LBB98_247:                             //   in Loop: Header=BB98_2 Depth=1
	je	r5, 4, .LBB98_341
// %bb.248:                             //   in Loop: Header=BB98_2 Depth=1
	je	r5, 6, .LBB98_268
// %bb.249:                             //   in Loop: Header=BB98_2 Depth=1
	jne	r5, 7, .LBB98_268
// %bb.250:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r0, [rsp+22]
	mov	r1, r0
add	r1, 4
	mov	[rsp+22], r1
	div	r0, 4
	mov	r1, [r0]
	mov	r2, r1
	div	r2, 1073741824
	div	r2, 2
	jmp	.LBB98_342
.LBB98_251:                             //   in Loop: Header=BB98_2 Depth=1
	je	r5, 4, .LBB98_346
.LBB98_252:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r1, [rsp+22]
	mov	r2, r1
add	r2, 4
	mov	[rsp+22], r2
	div	r1, 4
	mov	r1, [r1]
	div	r1, 4
	mov	[r1], r0
	jmp	.LBB98_2
.LBB98_253:                             // %.loopexit.i65.preheader
                                        //   in Loop: Header=BB98_2 Depth=1
	mov	r2, r1
add	r2, -4
add	r1, -1
.LBB98_254:                             // %.loopexit.i65
                                        //   Parent Loop BB98_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
add	r2, 4
	mov	r0, r2
	div	r0, 4
	mov	r3, [r0]
	mov	r0, r1
	mov	r4, r3
	rem	r4, 256
	mov	r5, r3
	div	r5, 256
	rem	r5, 256
	mov	r6, r3
	div	r6, 65536
	rem	r6, 256
	div	r3, 16777216
	rem	r3, 256
	mul	r3, r4
	mul	r3, r5
	mul	r3, r6
add	r1, 4
	jnz	r3, .LBB98_254
// %bb.255:                             // %.preheader.i66.preheader
                                        //   in Loop: Header=BB98_2 Depth=1
	mov	r1, 0
.LBB98_256:                             // %.preheader.i66
                                        //   Parent Loop BB98_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r3, r2
	add	r3, r1
	mov	r4, r3
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r3
	rem	r5, 4
	div	r5, 2
	div	r3, 4
	mov	r3, [r3]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	r3, r5
	rem	r3, 256
add	r0, 1
add	r1, 1
	jnz	r3, .LBB98_256
	jmp	.LBB98_447
.LBB98_257:                             // %.loopexit.i59.preheader
                                        //   in Loop: Header=BB98_2 Depth=1
	mov	r2, r1
add	r2, -4
add	r1, -1
.LBB98_258:                             // %.loopexit.i59
                                        //   Parent Loop BB98_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
add	r2, 4
	mov	r0, r2
	div	r0, 4
	mov	r3, [r0]
	mov	r0, r1
	mov	r4, r3
	rem	r4, 256
	mov	r5, r3
	div	r5, 256
	rem	r5, 256
	mov	r6, r3
	div	r6, 65536
	rem	r6, 256
	div	r3, 16777216
	rem	r3, 256
	mul	r3, r4
	mul	r3, r5
	mul	r3, r6
add	r1, 4
	jnz	r3, .LBB98_258
// %bb.259:                             // %.preheader.i60.preheader
                                        //   in Loop: Header=BB98_2 Depth=1
	mov	r1, 0
.LBB98_260:                             // %.preheader.i60
                                        //   Parent Loop BB98_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r3, r2
	add	r3, r1
	mov	r4, r3
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r3
	rem	r5, 4
	div	r5, 2
	div	r3, 4
	mov	r3, [r3]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	r3, r5
	rem	r3, 256
add	r0, 1
add	r1, 1
	jnz	r3, .LBB98_260
	jmp	.LBB98_265
.LBB98_261:                             // %.loopexit.i.preheader
                                        //   in Loop: Header=BB98_2 Depth=1
	mov	r2, r1
add	r2, -4
add	r1, -1
.LBB98_262:                             // %.loopexit.i
                                        //   Parent Loop BB98_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
add	r2, 4
	mov	r0, r2
	div	r0, 4
	mov	r3, [r0]
	mov	r0, r1
	mov	r4, r3
	rem	r4, 256
	mov	r5, r3
	div	r5, 256
	rem	r5, 256
	mov	r6, r3
	div	r6, 65536
	rem	r6, 256
	div	r3, 16777216
	rem	r3, 256
	mul	r3, r4
	mul	r3, r5
	mul	r3, r6
add	r1, 4
	jnz	r3, .LBB98_262
// %bb.263:                             // %.preheader.i.preheader
                                        //   in Loop: Header=BB98_2 Depth=1
	mov	r1, 0
.LBB98_264:                             // %.preheader.i
                                        //   Parent Loop BB98_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r3, r2
	add	r3, r1
	mov	r4, r3
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r3
	rem	r5, 4
	div	r5, 2
	div	r3, 4
	mov	r3, [r3]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	r3, r5
	rem	r3, 256
add	r0, 1
add	r1, 1
	jnz	r3, .LBB98_264
.LBB98_265:                             // %strlen.exit
                                        //   in Loop: Header=BB98_2 Depth=1
	mov	r1, rsp
	mul	r1, 4
add	r1, 92
	sub	r0, r1
.LBB98_266:                             // %.loopexit130
                                        //   in Loop: Header=BB98_2 Depth=1
	mov	r2, rsp
	mul	r2, 4
add	r2, 92
	jmp	.LBB98_448
.LBB98_267:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r0, [rsp+22]
	mov	r1, r0
add	r1, 4
	mov	[rsp+22], r1
	div	r0, 4
	mov	r1, [r0]
	mov	r2, 0
	jmp	.LBB98_338
.LBB98_268:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r0, [rsp+22]
	mov	r1, r0
add	r1, 4
	mov	[rsp+22], r1
	div	r0, 4
	mov	r1, [r0]
	mov	r2, 0
	jmp	.LBB98_342
.LBB98_269:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r2, [rsp+20]
	mov	r3, [rsp+21]
	mov	r1, x15
add	r1, -1
	jz	r1, .LBB98_347
// %bb.270:                             //   in Loop: Header=BB98_2 Depth=1
	jz	r2, .LBB98_390
// %bb.271:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r1, r3
	jmp	.LBB98_273
.LBB98_272:                             //   in Loop: Header=BB98_273 Depth=2
add	x15, -1
	mov	[rsp+21], r1
	mov	r3, r1
	jle	x15, 1, .LBB98_348
.LBB98_273:                             // %.preheader113
                                        //   Parent Loop BB98_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
add	r1, 1
	jz	r2, .LBB98_272
// %bb.274:                             // %.preheader113
                                        //   in Loop: Header=BB98_273 Depth=2
	mov	r4, r2
add	r4, -2147483648
	mov	r5, r1
add	r5, -2147483648
	jge	r5, r4, .LBB98_272
// %bb.275:                             //   in Loop: Header=BB98_273 Depth=2
	mov	r1, [rsp+19]
	add	r1, r3
	mov	r2, r1
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r1
	rem	r3, 4
	div	r1, 4
	mov	r4, [r1]
	div	r3, 2
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	mov	r2, r4
	div	r2, r3
	rem	r2, 256
	mov	r5, 32
	sub	r5, r2
	mul	r5, r3
	add	r5, r4
	mov	[r1], r5
	mov	r1, [rsp+21]
	mov	r2, [rsp+20]
add	r1, 1
	jmp	.LBB98_272
.LBB98_276:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r0, [rsp+22]
	mov	r1, r0
add	r1, 4
	mov	[rsp+22], r1
	div	r0, 4
	mov	r1, [r0]
	rem	r1, 256
	mov	r2, 0
	jmp	.LBB98_278
.LBB98_277:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r0, [rsp+22]
	mov	r1, r0
add	r1, 4
	mov	[rsp+22], r1
	mov	r2, [rsp+22]
	div	r0, 4
	mov	r1, [r0]
	mov	r0, r2
add	r0, 4
	mov	[rsp+22], r0
	div	r2, 4
	mov	r2, [r2]
.LBB98_278:                             //   in Loop: Header=BB98_2 Depth=1
	inline execute store success score r5 vm_regs if score r4 vm_regs matches 88
	mov	r0, rsp
	mul	r0, 4
	mov	r3, r0
add	r3, 8
	div	r3, 4
	mov	[r3], t1
	mov	r3, r0
add	r3, 12
	div	r3, 4
	mov	[r3], x15
	mov	r3, r0
add	r3, 16
	div	r3, 4
	mov	[r3], x2
	mov	r3, r0
	div	r3, 4
	mov	[r3], 0
add	r0, 4
	div	r0, 4
	mov	[r0], 0
	mov	r0, rsp
	mul	r0, 4
add	r0, 76
	mov	r3, 0
	mov	r4, 16
	jmp	.LBB98_343
.LBB98_279:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r1, [rsp+22]
	mov	r2, r1
add	r2, 4
	mov	[rsp+22], r2
	div	r1, 4
	mov	r1, [r1]
	rem	r1, 256
	mov	r2, r1
	div	r2, 128
	rem	r2, 2
	mul	r2, 128
.LBB98_280:                             //   in Loop: Header=BB98_2 Depth=1
	add	r2, r2
	sub	r1, r2
	mov	r2, r1
	div	r2, 1073741824
	div	r2, 2
	jg	r2, -1, .LBB98_282
.LBB98_284:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r7, 0
	sub	r7, r1
	inline execute store success score r1 vm_regs unless score r1 vm_regs matches 0
	add	r2, r1
	mov	t0, 0
	sub	t0, r2
	mov	r1, rsp
	mul	r1, 4
	mov	r2, r1
	div	r2, 4
	mov	[r2], r3
	mov	r2, r1
add	r2, 4
	div	r2, 4
	mov	[r2], r0
	mov	r0, r1
add	r0, 8
	div	r0, 4
	mov	[r0], t1
	mov	r0, r1
add	r0, 12
	div	r0, 4
	mov	[r0], x15
add	r1, 16
	div	r1, 4
	mov	[r1], x2
	mov	r0, rsp
	mul	r0, 4
add	r0, 76
	mov	r3, 1
	mov	r4, 10
	mov	r5, 0
	mov	r6, 0
	mov	r1, r7
	mov	r2, t0
	jmp	.LBB98_344
.LBB98_283:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r1, [rsp+22]
	mov	r2, r1
add	r2, 4
	mov	[rsp+22], r2
	mov	r2, [rsp+22]
	div	r1, 4
	mov	r1, [r1]
	mov	r4, r2
add	r4, 4
	mov	[rsp+22], r4
	div	r2, 4
	mov	r2, [r2]
	jg	r2, -1, .LBB98_282
	jmp	.LBB98_284
.LBB98_285:                             //   in Loop: Header=BB98_2 Depth=1
	mov	[rsp+5], x12                    // 4-byte Spill
	mov	r2, 0
	mov	r3, 1076101120
	mov	x6, 0
	mov	r0, x4
	mov	r1, x5
	call	__gedf2
	mov	[rsp+17], x13                   // 4-byte Spill
	mov	x12, x11
	jl	rax, 0, .LBB98_287
.LBB98_286:                             // %.preheader137
                                        //   Parent Loop BB98_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r2, -1717986918
	mov	r3, 1069128089
	mov	r0, x4
	mov	r1, x5
	call	__muldf3
	mov	x4, rax
	mov	x5, t0
	mov	r2, 0
	mov	r3, 1076101120
add	x6, 1
	mov	r0, rax
	mov	r1, t0
	call	__ltdf2
	jge	rax, 0, .LBB98_286
.LBB98_287:                             // %.loopexit138
                                        //   in Loop: Header=BB98_2 Depth=1
	mov	[rsp+6], x8                     // 4-byte Spill
	mov	x13, x10
	mov	x11, x9
	mov	r2, 0
	mov	r3, 1072693248
	mov	r0, x4
	mov	r1, x5
	call	__ltdf2
	jg	rax, -1, .LBB98_289
.LBB98_288:                             // %.preheader135
                                        //   Parent Loop BB98_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r2, 0
	mov	r3, 1076101120
	mov	r0, x4
	mov	r1, x5
	call	__muldf3
	mov	x4, rax
	mov	x5, t0
	mov	r2, 0
	mov	r3, 1072693248
add	x6, -1
	mov	r0, rax
	mov	r1, t0
	call	__ltdf2
	jl	rax, 0, .LBB98_288
.LBB98_289:                             // %.loopexit136
                                        //   in Loop: Header=BB98_2 Depth=1
	mov	x8, x2
add	x8, 1
	mov	x9, x2
add	x9, 2
	mov	x10, 0
.LBB98_290:                             //   Parent Loop BB98_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r0, x4
	mov	r1, x5
	call	__fixdfsi
	inline execute if score rax vm_regs matches ..0 run scoreboard players set rax vm_regs 0
	inline execute if score rax vm_regs matches 9.. run scoreboard players set rax vm_regs 9
	mov	r0, rax
	mov	r1, rsp
	mul	r1, 4
add	r1, 412
	add	r1, x10
add	r0, 48
	mov	r2, r1
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r1
	rem	r3, 4
	div	r3, 2
	div	r1, 4
	mov	r4, [r1]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	rem	r0, 256
	mov	r2, r4
	div	r2, r3
	rem	r2, 256
	sub	r0, r2
	mul	r0, r3
	add	r0, r4
	mov	[r1], r0
	mov	r0, rax
	call	__floatunsidf
	mov	r3, t0
	mov	r0, x4
	mov	r1, x5
	mov	r2, rax
	call	__subdf3
	mov	r2, 0
	mov	r3, 1076101120
	mov	r1, t0
	mov	r0, rax
	call	__muldf3
	mov	r2, 0
	mov	r3, 0
	mov	x4, rax
	mov	x5, t0
	mov	r0, rax
	mov	r1, t0
	call	__ltdf2
	inline execute unless score rax vm_regs matches 0.. run scoreboard players set x5 vm_regs 0
add	x10, 1
	inline execute unless score rax vm_regs matches 0.. run scoreboard players set x4 vm_regs 0
	jne	x9, x10, .LBB98_290
// %bb.291:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r0, rsp
	mul	r0, 4
add	r0, 412
	add	r0, x8
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, r0
	rem	r2, 4
	div	r2, 2
	div	r0, 4
	mov	r0, [r0]
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	div	r0, r2
	rem	r0, 256
	mul	r0, 16777216
	div	r0, 16777216
	mov	x9, x11
	mov	x11, x12
	mov	x10, x13
	mov	x12, [rsp+5]                    // 4-byte Reload
	mov	x13, [rsp+17]                   // 4-byte Reload
	jle	r0, 53, .LBB98_351
.LBB98_292:                             // %.preheader1036
                                        //   in Loop: Header=BB98_2 Depth=1
	mov	r0, x2
.LBB98_293:                             //   Parent Loop BB98_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r1, rsp
	mul	r1, 4
add	r1, 412
	add	r1, r0
	mov	r2, r1
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r1
	rem	r3, 4
	div	r3, 2
	div	r1, 4
	mov	r1, [r1]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	div	r1, r3
	rem	r1, 256
	jne	r1, 57, .LBB98_365
// %bb.294:                             //   in Loop: Header=BB98_293 Depth=2
	mov	r1, rsp
	mul	r1, 4
add	r1, 412
	add	r1, r0
	mov	r2, r1
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r1
	rem	r3, 4
	div	r1, 4
	mov	r4, [r1]
	div	r3, 2
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	mov	r2, r4
	div	r2, r3
	rem	r2, 256
	mov	r5, 48
	sub	r5, r2
	mul	r5, r3
	add	r5, r4
	mov	r2, r0
add	r0, -1
add	r2, 1
	mov	[r1], r5
	jg	r2, 1, .LBB98_293
// %bb.295:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r1, x2
	mov	r0, x2
.LBB98_296:                             // %.preheader134
                                        //   Parent Loop BB98_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r3, rsp
	mul	r3, 4
add	r3, 412
	add	r3, r1
	mov	r2, r3
add	r2, 1
	mov	r4, r3
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r3
	rem	r5, 4
	div	r5, 2
	div	r3, 4
	mov	r3, [r3]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	r3, r5
	rem	r3, 256
	mov	r4, r2
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r2
	rem	r5, 4
	div	r5, 2
	div	r2, 4
	mov	r6, [r2]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	rem	r3, 256
	mov	r4, r6
	div	r4, r5
	rem	r4, 256
	sub	r3, r4
	mul	r3, r5
	add	r3, r6
add	r0, -1
	mov	r4, r1
add	r4, 1
	mov	[r2], r3
	mov	r1, r0
	jg	r4, 1, .LBB98_296
// %bb.297:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r0, rsp
	mul	r0, 4
add	r0, 412
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, r0
	rem	r2, 4
	div	r0, 4
	mov	r3, [r0]
	div	r2, 2
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	mov	r1, r3
	div	r1, r2
	rem	r1, 256
	mov	r4, 49
	sub	r4, r1
	mul	r4, r2
	add	r4, r3
	mov	[r0], r4
add	x6, 1
	jmp	.LBB98_366
.LBB98_298:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, r0
	rem	r2, 4
	div	r2, 2
	div	r0, 4
	mov	r0, [r0]
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	div	r0, r2
	rem	r0, 256
	mul	r0, 16777216
	div	r0, 16777216
	inline execute store success score r1 vm_regs unless score r0 vm_regs matches ..52
	mov	r0, [rsp+14]                    // 4-byte Reload
	add	r0, r1
.LBB98_299:                             //   in Loop: Header=BB98_2 Depth=1
	jz	r0, .LBB98_355
.LBB98_300:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r3, 0
	mov	r4, 0
	mov	r1, 0
	mov	r2, r4
.LBB98_301:                             //   Parent Loop BB98_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	div	r2, 2
	mov	r6, r2
	div	r6, 1073741824
	mov	r7, r0
	div	r7, 2
	mul	r6, -2147483648
	mov	r5, r7
	div	r5, 1073741824
	mul	r5, -2147483648
	sub	r7, r5
	mov	r5, r4
	mul	r5, -2147483648
	add	r5, r7
	sub	r2, r6
	mov	t0, r5
	add	t0, r2
	mov	r7, t0
add	r7, -2147483648
	mov	r6, r5
add	r6, -2147483648
	inline execute store success score r7 vm_regs if score r7 vm_regs < r6 vm_regs
	add	r7, t0
	mov	t0, r7
	div	t0, 2
	mov	t1, t0
	div	t1, 1073741824
	mul	t1, -2147483648
	sub	t0, t1
	div	t0, 5
	mul	t0, 10
	sub	r7, t0
	mov	t0, r7
add	t0, -2147483648
	inline execute store success score t0 vm_regs if score t0 vm_regs matches -2147483643..
	mul	t0, 5
	sub	r7, t0
	sub	r5, r7
	mov	t0, r5
	div	t0, 65536
	rem	t0, 65536
	inline execute store success score t1 vm_regs unless score r4 vm_regs matches ..0
	mov	t2, t0
	mov	t3, r5
	rem	t3, 65536
	mul	t2, 52429
	mov	t4, t3
	mul	t4, 52429
	div	t4, 65536
	rem	t4, 65536
	add	t4, t2
	mov	t2, r0
add	r0, -2147483648
	inline execute store success score r0 vm_regs unless score r0 vm_regs matches ..-2147483639
	inline execute if score r4 vm_regs matches 0 run scoreboard players operation t1 vm_regs = r0 vm_regs
	mov	r0, t4
	div	r0, 65536
	rem	r0, 65536
	rem	t4, 65536
	mul	t3, 52428
	add	t3, t4
	div	t3, 65536
	rem	t3, 65536
	add	t3, r0
	mul	t0, 52428
	add	t0, t3
	mov	r0, r5
	mul	r0, -858993460
	add	r0, t0
add	r7, -2147483648
	inline execute store success score r4 vm_regs if score r6 vm_regs < r7 vm_regs
	sub	r2, r4
	mul	r2, -858993459
	add	r2, r0
	mov	r0, r5
	mul	r5, 2
	sub	t2, r5
	add	t2, x14
	mul	r0, -858993459
	mov	r4, t2
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, t2
	rem	r5, 4
	div	r5, 2
	div	t2, 4
	mov	r6, [t2]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	r6, r5
	rem	r6, 256
add	r1, 1
	mov	r4, rsp
	mul	r4, 4
add	r4, 412
	add	r4, r3
	rem	r6, 256
	mov	r3, r4
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r5, r4
	rem	r5, 4
	div	r4, 4
	mov	r7, [r4]
	div	r5, 2
	mul	r5, 65535
add	r5, 1
	mul	r5, r3
	mov	r3, r7
	div	r3, r5
	rem	r3, 256
	sub	r6, r3
	mul	r6, r5
	add	r6, r7
	mov	[r4], r6
	mov	r3, r1
	mov	r4, r2
	jnz	t1, .LBB98_301
	jmp	.LBB98_356
.LBB98_302:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r0, r4
.LBB98_303:                             // %.loopexit112
                                        //   in Loop: Header=BB98_2 Depth=1
	mov	r1, r0
add	r1, 1
	jnz	r3, .LBB98_305
	jmp	.LBB98_307
.LBB98_304:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r0, r4
	mov	r1, r0
add	r1, 1
	jz	r3, .LBB98_307
.LBB98_305:                             // %.loopexit112
                                        //   in Loop: Header=BB98_2 Depth=1
add	r3, -2147483648
	mov	r2, r1
add	r2, -2147483648
	jge	r2, r3, .LBB98_307
// %bb.306:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r1, [rsp+19]
	add	r1, r0
	mov	r0, r1
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r2, r1
	rem	r2, 4
	div	r1, 4
	mov	r3, [r1]
	div	r2, 2
	mul	r2, 65535
add	r2, 1
	mul	r2, r0
	mov	r0, r3
	div	r0, r2
	rem	r0, 256
	mov	r4, 37
	sub	r4, r0
	mul	r4, r2
	add	r4, r3
	mov	[r1], r4
	mov	r0, [rsp+21]
	mov	r1, r0
add	r1, 1
.LBB98_307:                             //   in Loop: Header=BB98_2 Depth=1
	mov	[rsp+21], r1
	jz	x1, .LBB98_2
// %bb.308:                             //   in Loop: Header=BB98_2 Depth=1
	jl	x15, 2, .LBB98_2
// %bb.309:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r2, [rsp+20]
	jz	r2, .LBB98_335
// %bb.310:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r0, r1
add	r0, 1
	jnz	r2, .LBB98_311
	jmp	.LBB98_313
.LBB98_314:                             //   in Loop: Header=BB98_313 Depth=2
	mov	r2, [rsp+20]
add	x15, -1
	mov	r1, r0
add	r0, 1
	jz	r2, .LBB98_313
.LBB98_311:                             // %.preheader109
                                        //   in Loop: Header=BB98_2 Depth=1
add	r2, -2147483648
	mov	r3, r0
add	r3, -2147483648
	jge	r3, r2, .LBB98_313
// %bb.312:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r0, [rsp+19]
	add	r0, r1
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, r0
	rem	r2, 4
	div	r0, 4
	mov	r3, [r0]
	div	r2, 2
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	mov	r1, r3
	div	r1, r2
	rem	r1, 256
	mov	r4, 32
	sub	r4, r1
	mul	r4, r2
	add	r4, r3
	mov	[r0], r4
	mov	r0, [rsp+21]
add	r0, 1
.LBB98_313:                             //   Parent Loop BB98_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	[rsp+21], r0
	jg	x15, 2, .LBB98_314
	jmp	.LBB98_2
.LBB98_315:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r1, r0
	sub	r1, r0
	jge	x2, 0, .LBB98_169
	jmp	.LBB98_170
.LBB98_324:                             //   in Loop: Header=BB98_2 Depth=1
	add	r3, r1
	mov	[rsp+21], r3
	jmp	.LBB98_325
.LBB98_316:                             //   in Loop: Header=BB98_2 Depth=1
	add	r4, r2
	mov	[rsp+21], r4
	jnz	r1, .LBB98_318
.LBB98_325:                             // %.loopexit158
                                        //   in Loop: Header=BB98_2 Depth=1
	jz	x1, .LBB98_2
// %bb.326:                             // %.loopexit158
                                        //   in Loop: Header=BB98_2 Depth=1
	jle	x15, r1, .LBB98_2
// %bb.327:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r3, [rsp+20]
	mov	r2, [rsp+21]
	sub	x15, r1
	jz	r3, .LBB98_333
// %bb.328:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r0, r2
add	r0, 1
	jnz	r3, .LBB98_329
	jmp	.LBB98_331
.LBB98_332:                             //   in Loop: Header=BB98_331 Depth=2
	mov	r3, [rsp+20]
add	x15, -1
	mov	r2, r0
add	r0, 1
	jz	r3, .LBB98_331
.LBB98_329:                             // %.preheader155
                                        //   in Loop: Header=BB98_2 Depth=1
add	r3, -2147483648
	mov	r1, r0
add	r1, -2147483648
	jge	r1, r3, .LBB98_331
// %bb.330:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r0, [rsp+19]
	add	r0, r2
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, r0
	rem	r2, 4
	div	r0, 4
	mov	r3, [r0]
	div	r2, 2
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	mov	r1, r3
	div	r1, r2
	rem	r1, 256
	mov	r4, 32
	sub	r4, r1
	mul	r4, r2
	add	r4, r3
	mov	[r0], r4
	mov	r0, [rsp+21]
add	r0, 1
.LBB98_331:                             //   Parent Loop BB98_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	[rsp+21], r0
	jg	x15, 1, .LBB98_332
	jmp	.LBB98_2
.LBB98_333:                             //   in Loop: Header=BB98_2 Depth=1
	add	r2, x15
	mov	[rsp+21], r2
	jmp	.LBB98_2
.LBB98_334:                             //   in Loop: Header=BB98_2 Depth=1
	add	r4, x15
	mov	[rsp+21], r4
	jmp	.LBB98_2
.LBB98_335:                             //   in Loop: Header=BB98_2 Depth=1
	add	r0, x15
	mov	[rsp+21], r0
	jmp	.LBB98_2
.LBB98_336:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r0, [rsp+22]
	mov	r1, r0
add	r1, 4
	mov	[rsp+22], r1
	div	r0, 4
	mov	r1, [r0]
	rem	r1, 256
	mov	r2, 0
	jmp	.LBB98_338
.LBB98_337:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r0, [rsp+22]
	mov	r1, r0
add	r1, 4
	mov	[rsp+22], r1
	mov	r2, [rsp+22]
	div	r0, 4
	mov	r1, [r0]
	mov	r0, r2
add	r0, 4
	mov	[rsp+22], r0
	div	r2, 4
	mov	r2, [r2]
.LBB98_338:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r0, rsp
	mul	r0, 4
	mov	r3, r0
add	r3, 8
	div	r3, 4
	mov	[r3], t1
	mov	r3, r0
add	r3, 12
	div	r3, 4
	mov	[r3], x15
	mov	r3, r0
add	r3, 16
	div	r3, 4
	mov	[r3], x2
	mov	r3, r0
	div	r3, 4
	mov	[r3], 0
add	r0, 4
	div	r0, 4
	mov	[r0], 0
.LBB98_339:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r0, rsp
	mul	r0, 4
add	r0, 76
	mov	r3, 0
	mov	r4, 10
	mov	r5, 0
	mov	r6, 0
	jmp	.LBB98_344
.LBB98_340:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r0, [rsp+22]
	mov	r1, r0
add	r1, 4
	mov	[rsp+22], r1
	div	r0, 4
	mov	r1, [r0]
	rem	r1, 256
	mov	r2, 0
	jmp	.LBB98_342
.LBB98_341:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r0, [rsp+22]
	mov	r1, r0
add	r1, 4
	mov	[rsp+22], r1
	mov	r2, [rsp+22]
	div	r0, 4
	mov	r1, [r0]
	mov	r0, r2
add	r0, 4
	mov	[rsp+22], r0
	div	r2, 4
	mov	r2, [r2]
.LBB98_342:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r0, rsp
	mul	r0, 4
	mov	r3, r0
add	r3, 8
	div	r3, 4
	mov	[r3], t1
	mov	r3, r0
add	r3, 12
	div	r3, 4
	mov	[r3], x15
	mov	r3, r0
add	r3, 16
	div	r3, 4
	mov	[r3], x2
	mov	r3, r0
	div	r3, 4
	mov	[r3], 0
add	r0, 4
	div	r0, 4
	mov	[r0], 0
	mov	r0, rsp
	mul	r0, 4
add	r0, 76
	mov	r3, 0
	mov	r4, 8
	mov	r5, 0
.LBB98_343:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r6, x3
.LBB98_344:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r7, x1
	call	format_integer
	jmp	.LBB98_2
.LBB98_345:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r1, [rsp+22]
	mov	r2, r1
add	r2, 4
	mov	[rsp+22], r2
	div	r1, 4
	mov	r1, [r1]
	mov	r2, r1
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r1
	rem	r3, 4
	div	r3, 2
	div	r1, 4
	mov	r4, [r1]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	rem	r0, 256
	mov	r2, r4
	div	r2, r3
	rem	r2, 256
	sub	r0, r2
	mul	r0, r3
	add	r0, r4
	mov	[r1], r0
	jmp	.LBB98_2
.LBB98_346:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r1, [rsp+22]
	mov	r2, r1
add	r2, 4
	mov	[rsp+22], r2
	div	r1, 4
	mov	r1, [r1]
	mov	r2, r1
	div	r2, 4
	mov	[r2], r0
add	r1, 4
	div	r1, 4
	mov	[r1], 0
	jmp	.LBB98_2
.LBB98_347:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r1, r3
.LBB98_348:                             // %.loopexit114
                                        //   in Loop: Header=BB98_2 Depth=1
	jz	r2, .LBB98_391
// %bb.349:                             // %.loopexit114
                                        //   in Loop: Header=BB98_2 Depth=1
	mov	r3, r1
add	r3, 1
add	r2, -2147483648
add	r3, -2147483648
	jge	r3, r2, .LBB98_391
// %bb.350:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r2, [rsp+19]
	add	r2, r1
	mov	r1, r2
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r3, r2
	rem	r3, 4
	div	r3, 2
	div	r2, 4
	mov	r4, [r2]
	mul	r3, 65535
add	r3, 1
	mul	r3, r1
	rem	r0, 256
	mov	r1, r4
	div	r1, r3
	rem	r1, 256
	sub	r0, r1
	mul	r0, r3
	add	r0, r4
	mov	[r2], r0
	mov	r1, [rsp+21]
	jmp	.LBB98_391
.LBB98_351:                             //   in Loop: Header=BB98_2 Depth=1
	jne	r0, 53, .LBB98_366
// %bb.352:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r2, -400107883
	mov	r3, 1041313291
	mov	r0, x4
	mov	r1, x5
	call	__gtdf2
	jg	rax, 0, .LBB98_292
// %bb.353:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r0, rsp
	mul	r0, 4
add	r0, 412
	add	r0, x2
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, r0
	rem	r2, 4
	div	r2, 2
	div	r0, 4
	mov	r0, [r0]
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	div	r0, r2
	rem	r0, 256
	rem	r0, 2
	jnz	r0, .LBB98_292
	jmp	.LBB98_366
.LBB98_354:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r2, [r1]
add	r4, 1
	rem	r4, 256
	mov	r5, r2
	div	r5, r3
	rem	r5, 256
	sub	r4, r5
	mul	r4, r3
	add	r4, r2
	mov	[r1], r4
	jnz	r0, .LBB98_300
.LBB98_355:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r0, rsp
	mul	r0, 4
add	r0, 412
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, r0
	rem	r2, 4
	div	r0, 4
	mov	r3, [r0]
	div	r2, 2
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	mov	r1, r3
	div	r1, r2
	rem	r1, 256
	mov	r4, 48
	sub	r4, r1
	mul	r4, r2
	add	r4, r3
	mov	[r0], r4
	mov	r1, 1
.LBB98_356:                             // %.loopexit127
                                        //   in Loop: Header=BB98_2 Depth=1
	mov	r0, 0
	mov	r2, [rsp+10]                    // 4-byte Reload
.LBB98_357:                             //   Parent Loop BB98_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r3, r2
	add	r3, r1
	mov	r5, r3
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r3
	rem	r6, 4
	div	r6, 2
	div	r3, 4
	mov	r3, [r3]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r3, r6
	rem	r3, 256
	mov	r5, rsp
	mul	r5, 4
add	r5, 92
	add	r5, r0
add	r0, 1
	mov	r4, r5
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r6, r5
	rem	r6, 4
	div	r6, 2
	div	r5, 4
	mov	r7, [r5]
	mul	r6, 65535
add	r6, 1
	mul	r6, r4
	rem	r3, 256
	mov	r4, r7
	div	r4, r6
	rem	r4, 256
	sub	r3, r4
	mul	r3, r6
	add	r3, r7
	mov	[r5], r3
add	r2, -1
	jne	r1, r0, .LBB98_357
// %bb.358:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r2, x2
	add	r2, x3
	rem	x3, 2
	mov	r3, x2
	rem	r3, 2
	mul	r3, x3
	sub	r2, r3
	mov	t1, x12
	jz	r2, .LBB98_360
// %bb.359:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r2, rsp
	mul	r2, 4
add	r2, 92
	add	r2, r1
add	r0, 1
	mov	r1, r2
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r3, r2
	rem	r3, 4
	div	r2, 4
	mov	r4, [r2]
	div	r3, 2
	mul	r3, 65535
add	r3, 1
	mul	r3, r1
	mov	r1, r4
	div	r1, r3
	rem	r1, 256
	mov	r5, 46
	sub	r5, r1
	mul	r5, r3
	add	r5, r4
	mov	[r2], r5
	mov	r1, r0
.LBB98_360:                             //   in Loop: Header=BB98_2 Depth=1
	mov	x12, x13
	mov	x13, [rsp+17]                   // 4-byte Reload
	jz	x2, .LBB98_363
// %bb.361:                             // %.preheader125.preheader
                                        //   in Loop: Header=BB98_2 Depth=1
	mov	r2, rsp
	mul	r2, 4
add	r2, 348
	mov	r0, r1
.LBB98_362:                             // %.preheader125
                                        //   Parent Loop BB98_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r3, r2
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r2
	rem	r4, 4
	div	r4, 2
	mov	r5, r2
	div	r5, 4
	mov	r5, [r5]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	div	r5, r4
	rem	r5, 256
	mov	r3, rsp
	mul	r3, 4
add	r3, 92
	add	r3, r1
add	r0, 1
	mov	r1, r3
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r4, r3
	rem	r4, 4
	div	r4, 2
	div	r3, 4
	mov	r6, [r3]
	mul	r4, 65535
add	r4, 1
	mul	r4, r1
	rem	r5, 256
	mov	r1, r6
	div	r1, r4
	rem	r1, 256
	sub	r5, r1
	mul	r5, r4
	add	r5, r6
	mov	[r3], r5
add	x2, -1
add	r2, 1
	mov	r1, r0
	jnz	x2, .LBB98_362
	jmp	.LBB98_364
.LBB98_363:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r0, r1
.LBB98_364:                             // %.loopexit126
                                        //   in Loop: Header=BB98_2 Depth=1
	mov	r1, rsp
	mul	r1, 4
add	r1, 92
	add	r1, r0
	mov	r2, r1
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r1
	rem	r3, 4
	div	r1, 4
	mov	r4, [r1]
	div	r3, 2
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	mov	r2, r4
	div	r2, r3
	rem	r2, 256
	mov	r5, 0
	sub	r5, r2
	mul	r5, r3
	add	r5, r4
	mov	[r1], r5
	mov	r2, rsp
	mul	r2, 4
add	r2, 92
	mov	x14, x7
	jmp	.LBB98_448
.LBB98_365:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r2, rsp
	mul	r2, 4
add	r2, 412
	add	r2, r0
add	r1, 1
	mov	r0, r2
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r3, r2
	rem	r3, 4
	div	r3, 2
	div	r2, 4
	mov	r4, [r2]
	mul	r3, 65535
add	r3, 1
	mul	r3, r0
	rem	r1, 256
	mov	r0, r4
	div	r0, r3
	rem	r0, 256
	sub	r1, r0
	mul	r1, r3
	add	r1, r4
	mov	[r2], r1
.LBB98_366:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r0, rsp
	mul	r0, 4
add	r0, 412
	add	x8, r0
	mov	r1, x8
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, x8
	rem	r2, 4
	div	x8, 4
	mov	r3, [x8]
	div	r2, 2
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	mov	r1, r3
	div	r1, r2
	rem	r1, 256
	mov	r4, 0
	sub	r4, r1
	mul	r4, r2
	add	r4, r3
	mov	[x8], r4
	mov	r2, r0
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r0
	rem	r3, 4
	div	r3, 2
	div	r0, 4
	mov	r1, [r0]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	div	r1, r3
	rem	r1, 256
	mov	x8, [rsp+6]                     // 4-byte Reload
.LBB98_367:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r0, rsp
	mul	r0, 4
add	r0, 92
	mov	r2, r0
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r0
	rem	r3, 4
	div	r3, 2
	div	r0, 4
	mov	r4, [r0]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	mov	r2, r1
	rem	r2, 256
	mov	r5, r4
	div	r5, r3
	rem	r5, 256
	sub	r2, r5
	mul	r2, r3
	add	r2, r4
	mov	r3, x2
	add	r3, x3
	rem	x3, 2
	mov	r4, x2
	rem	r4, 2
	mul	r4, x3
	sub	r3, r4
	mov	[r0], r2
	jz	r3, .LBB98_372
// %bb.368:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r0, rsp
	mul	r0, 4
add	r0, 93
	mov	r2, r0
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r0
	rem	r3, 4
	div	r0, 4
	mov	r4, [r0]
	div	r3, 2
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	mov	r2, r4
	div	r2, r3
	rem	r2, 256
	mov	r5, 46
	sub	r5, r2
	mul	r5, r3
	add	r5, r4
	mov	[r0], r5
	jz	x2, .LBB98_373
// %bb.369:                             // %.preheader132.preheader
                                        //   in Loop: Header=BB98_2 Depth=1
	mov	r0, 0
.LBB98_370:                             // %.preheader132
                                        //   Parent Loop BB98_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r2, x10
	add	r2, r0
	mov	r3, r2
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r2
	rem	r4, 4
	div	r4, 2
	div	r2, 4
	mov	r2, [r2]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	div	r2, r4
	mov	r3, x11
	add	r3, r0
	rem	r2, 256
	mov	r4, r3
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r3
	rem	r5, 4
	div	r5, 2
	div	r3, 4
	mov	r6, [r3]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	rem	r2, 256
	mov	r4, r6
	div	r4, r5
	rem	r4, 256
	sub	r2, r4
	mul	r2, r5
	add	r2, r6
add	r0, 1
	mov	[r3], r2
	jne	x2, r0, .LBB98_370
// %bb.371:                             // %.loopexit133.loopexit
                                        //   in Loop: Header=BB98_2 Depth=1
add	r0, 2
	jmp	.LBB98_374
.LBB98_372:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r0, 1
	jmp	.LBB98_374
.LBB98_373:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r0, 2
.LBB98_374:                             // %.loopexit133
                                        //   in Loop: Header=BB98_2 Depth=1
	rem	x7, 256
add	x7, -2147483648
	mov	r3, 101
	mov	r2, rsp
	mul	r2, 4
add	r2, 92
	add	r2, r0
	inline execute unless score x7 vm_regs matches -2147483557.. run scoreboard players set r3 vm_regs 69
	mov	r4, r2
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r2
	rem	r5, 4
	div	r5, 2
	mov	r6, r2
	div	r6, 4
	mov	r7, [r6]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	rem	r3, 256
	mov	r4, r7
	div	r4, r5
	rem	r4, 256
	sub	r3, r4
	mul	r3, r5
	add	r3, r7
	mov	[r6], r3
	mov	r3, x6
	jg	x6, -1, .LBB98_376
// %bb.375:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r3, 0
	sub	r3, x6
.LBB98_376:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r4, 43
	mov	r5, r2
add	r5, 1
	inline execute unless score x6 vm_regs matches 0.. run scoreboard players set r4 vm_regs 45
	mov	r6, r5
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r5
	rem	r7, 4
	div	r7, 2
	div	r5, 4
	mov	t0, [r5]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	rem	r4, 256
	mov	r6, t0
	div	r6, r7
	rem	r6, 256
	sub	r4, r6
	mul	r4, r7
	add	r4, t0
	mov	[r5], r4
	mov	r4, r0
add	r4, 2
	jl	r3, 100, .LBB98_383
// %bb.377:                             // %.preheader131.preheader
                                        //   in Loop: Header=BB98_2 Depth=1
	mov	r5, x9
	add	r5, r0
.LBB98_378:                             // %.preheader131
                                        //   Parent Loop BB98_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r6, r3
	mov	r2, r3
	div	r2, 2
	mov	r3, r2
	div	r3, 1073741824
	mul	r3, -2147483648
	sub	r2, r3
	div	r2, 10
	mov	r7, r2
	mul	r7, 2
	mul	r2, 20
	mov	r3, r6
	sub	r3, r2
add	r3, -2147483648
	inline execute store success score r3 vm_regs if score r3 vm_regs matches -2147483638..
	add	r3, r7
	mov	r7, r3
	mul	r7, 246
	add	r7, r6
	mov	r2, r5
	mov	t0, r7
	div	t0, 16
	rem	t0, 4
	mul	t0, 16
	sub	r7, t0
add	r7, 48
	mov	t0, rsp
	mul	t0, 4
add	t0, 92
	add	t0, r0
add	t0, 2
	rem	r7, 256
	mov	t1, t0
	rem	t1, 2
	mul	t1, 255
add	t1, 1
	mov	t2, t0
	rem	t2, 4
	div	t0, 4
	mov	t3, [t0]
	div	t2, 2
	mul	t2, 65535
add	t2, 1
	mul	t2, t1
	mov	t1, t3
	div	t1, t2
	rem	t1, 256
	sub	r7, t1
	mul	r7, t2
	add	r7, t3
	mov	[t0], r7
add	r0, 1
add	r5, 1
	jg	r6, 9, .LBB98_378
// %bb.379:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r3, r0
add	r3, 1
add	r0, 2
	mov	x6, [rsp+13]                    // 4-byte Reload
	jge	r4, r3, .LBB98_384
// %bb.380:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r5, rsp
	mul	r5, 4
add	r5, 92
	add	r5, r4
	mov	r1, r5
	mov	r3, r2
.LBB98_381:                             //   Parent Loop BB98_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r4, r2
add	r2, 1
	mov	r6, r5
	mov	r7, r5
	mov	t0, r5
	div	r5, 4
	mov	t1, [r5]
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	rem	r7, 4
	div	r7, 2
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	mov	r6, r2
	div	r6, 4
	mov	t2, [r6]
	mov	t3, r2
	rem	t3, 2
	mul	t3, 255
add	t3, 1
	rem	r2, 4
	div	r2, 2
	mul	r2, 65535
add	r2, 1
	mov	t4, [r5]
	mul	r2, t3
	div	t2, r2
	rem	t2, 256
	rem	t2, 256
	mov	t3, t4
	div	t3, r7
	rem	t3, 256
	sub	t2, t3
	mul	t2, r7
	add	t2, t4
	mov	[r5], t2
	mov	r5, [r6]
	div	t1, r7
	rem	t1, 256
add	r1, 1
	rem	t1, 256
	mov	r7, r5
	div	r7, r2
	rem	r7, 256
	sub	t1, r7
	mul	t1, r2
	add	t1, r5
add	r3, -1
add	r4, -2147483648
add	t0, -2147483647
	mov	[r6], t1
	mov	r2, r3
	mov	r5, r1
	jl	t0, r4, .LBB98_381
// %bb.382:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r1, rsp
	mul	r1, 4
add	r1, 92
	mov	r2, r1
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r1
	rem	r3, 4
	div	r3, 2
	div	r1, 4
	mov	r1, [r1]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	div	r1, r3
	rem	r1, 256
	jmp	.LBB98_384
.LBB98_383:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r5, r3
	mul	r5, 205
	div	r5, 2048
	rem	r5, 32
	mov	r6, r5
	div	r6, 16
	rem	r6, 4
	mul	r6, 16
	mov	r7, r5
	sub	r7, r6
	mov	r6, rsp
	mul	r6, 4
add	r6, 92
	add	r6, r4
add	r7, 48
	mov	r4, r6
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	t0, r6
	rem	t0, 4
	div	t0, 2
	div	r6, 4
	mov	t1, [r6]
	mul	t0, 65535
add	t0, 1
	mul	t0, r4
	rem	r7, 256
	mov	r4, t1
	div	r4, t0
	rem	r4, 256
	sub	r7, r4
	mul	r7, t0
	add	r7, t1
	mov	[r6], r7
	mul	r5, -10
	add	r5, r3
add	r5, 48
add	r2, 3
add	r0, 4
	mov	r3, r2
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r2
	rem	r4, 4
	div	r4, 2
	div	r2, 4
	mov	r6, [r2]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	rem	r5, 256
	mov	r3, r6
	div	r3, r4
	rem	r3, 256
	sub	r5, r3
	mul	r5, r4
	add	r5, r6
	mov	[r2], r5
	mov	x6, [rsp+13]                    // 4-byte Reload
.LBB98_384:                             //   in Loop: Header=BB98_2 Depth=1
	mov	t1, [rsp+14]                    // 4-byte Reload
	mov	r2, rsp
	mul	r2, 4
add	r2, 92
	add	r2, r0
	mov	r3, r2
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r2
	rem	r4, 4
	div	r2, 4
	mov	r5, [r2]
	div	r4, 2
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	mov	r3, r5
	div	r3, r4
	rem	r3, 256
	mov	r6, 0
	sub	r6, r3
	mul	r6, r4
	add	r6, r5
	mov	[r2], r6
	jg	x7, -2147483558, .LBB98_266
// %bb.385:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r2, r1
	rem	r2, 256
	jz	r2, .LBB98_266
// %bb.386:                             // %.preheader129.preheader
                                        //   in Loop: Header=BB98_2 Depth=1
	mov	r2, x9
	jmp	.LBB98_388
.LBB98_387:                             //   in Loop: Header=BB98_388 Depth=2
	mov	r3, r2
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r2
	rem	r4, 4
	div	r4, 2
	mov	r1, r2
	div	r1, 4
	mov	r1, [r1]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	div	r1, r4
	rem	r1, 256
add	r2, 1
	jz	r1, .LBB98_266
.LBB98_388:                             // %.preheader129
                                        //   Parent Loop BB98_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r3, r1
add	r3, -97
	rem	r3, 256
add	r3, -2147483648
	jg	r3, -2147483623, .LBB98_387
// %bb.389:                             //   in Loop: Header=BB98_388 Depth=2
	mov	r3, r2
add	r3, -1
add	r1, -32
	mov	r4, r3
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r3
	rem	r5, 4
	div	r5, 2
	div	r3, 4
	mov	r6, [r3]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	rem	r1, 256
	mov	r4, r6
	div	r4, r5
	rem	r4, 256
	sub	r1, r4
	mul	r1, r5
	add	r1, r6
	mov	[r3], r1
	jmp	.LBB98_387
.LBB98_390:                             //   in Loop: Header=BB98_2 Depth=1
	add	r3, r1
	mov	r1, r3
.LBB98_391:                             //   in Loop: Header=BB98_2 Depth=1
add	r1, 1
	mov	[rsp+21], r1
	jmp	.LBB98_2
.LBB98_392:                             // %.loopexit.i75.preheader
                                        //   in Loop: Header=BB98_2 Depth=1
	mov	r2, r1
add	r2, -4
add	r1, -1
.LBB98_393:                             // %.loopexit.i75
                                        //   Parent Loop BB98_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
add	r2, 4
	mov	r0, r2
	div	r0, 4
	mov	r3, [r0]
	mov	r0, r1
	mov	r4, r3
	rem	r4, 256
	mov	r5, r3
	div	r5, 256
	rem	r5, 256
	mov	r6, r3
	div	r6, 65536
	rem	r6, 256
	div	r3, 16777216
	rem	r3, 256
	mul	r3, r4
	mul	r3, r5
	mul	r3, r6
add	r1, 4
	jnz	r3, .LBB98_393
// %bb.394:                             // %.preheader.i76.preheader
                                        //   in Loop: Header=BB98_2 Depth=1
	mov	r1, 0
.LBB98_395:                             // %.preheader.i76
                                        //   Parent Loop BB98_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r3, r2
	add	r3, r1
	mov	r4, r3
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r3
	rem	r5, 4
	div	r5, 2
	div	r3, 4
	mov	r3, [r3]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	r3, r5
	rem	r3, 256
add	r0, 1
add	r1, 1
	jnz	r3, .LBB98_395
.LBB98_396:                             // %strchr.exit
                                        //   in Loop: Header=BB98_2 Depth=1
	mov	r1, rsp
	mul	r1, 4
add	r1, 92
	mov	r2, [rsp+18]                    // 4-byte Reload
	jz	r2, .LBB98_402
// %bb.397:                             // %.preheader143.preheader
                                        //   in Loop: Header=BB98_2 Depth=1
	mov	r1, rsp
	mul	r1, 4
add	r1, 92
	mov	r2, [rsp+9]                     // 4-byte Reload
.LBB98_398:                             // %.preheader143
                                        //   Parent Loop BB98_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r4, r1
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r1
	rem	r5, 4
	div	r5, 2
	mov	r3, r1
	div	r3, 4
	mov	r3, [r3]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	r3, r5
	rem	r3, 256
	jz	r3, .LBB98_410
// %bb.399:                             // %.preheader143
                                        //   in Loop: Header=BB98_398 Depth=2
	je	r3, 46, .LBB98_408
// %bb.400:                             //   in Loop: Header=BB98_398 Depth=2
add	r2, -1
add	r1, 1
	jnz	r2, .LBB98_398
	jmp	.LBB98_402
.LBB98_401:                             //   in Loop: Header=BB98_402 Depth=2
add	r1, 4
.LBB98_402:                             // %.loopexit9.i78
                                        //   Parent Loop BB98_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r2, r1
	div	r2, 4
	mov	r2, [r2]
	mov	r3, r2
	rem	r3, 256
	mov	r4, r2
	div	r4, 256
	rem	r4, 256
	mov	r5, r2
	div	r5, 65536
	rem	r5, 256
	mov	r6, r2
	div	r6, 16777216
	rem	r6, 256
	mul	r6, r3
	mul	r6, r4
	mul	r6, r5
	jz	r6, .LBB98_404
// %bb.403:                             // %.preheader5.i79
                                        //   in Loop: Header=BB98_402 Depth=2
	mov	r3, 774778414
	mov	t4, r2
	mov	t5, r3
	call	__mcasm_and_255
	mov	r3, rax
	add	r3, r3
	sub	r2, r3
add	r2, 774778414
	mov	r3, r2
	rem	r3, 256
	mov	r4, r2
	div	r4, 256
	rem	r4, 256
	mov	r5, r2
	div	r5, 65536
	rem	r5, 256
	div	r2, 16777216
	rem	r2, 256
	mul	r2, r3
	mul	r2, r4
	mul	r2, r5
	jnz	r2, .LBB98_401
.LBB98_404:                             // %.loopexit6.i80.preheader
                                        //   in Loop: Header=BB98_2 Depth=1
add	r1, -1
.LBB98_405:                             // %.loopexit6.i80
                                        //   Parent Loop BB98_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
add	r1, 1
	mov	r3, r1
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r1
	rem	r4, 4
	div	r4, 2
	mov	r2, r1
	div	r2, 4
	mov	r2, [r2]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	div	r2, r4
	rem	r2, 256
	je	r2, 46, .LBB98_407
// %bb.406:                             // %.loopexit6.i80
                                        //   in Loop: Header=BB98_405 Depth=2
	jnz	r2, .LBB98_405
.LBB98_407:                             //   in Loop: Header=BB98_2 Depth=1
	rem	r2, 256
	inline execute unless score r2 vm_regs matches 46 run scoreboard players set r1 vm_regs 0
.LBB98_408:                             // %strchr.exit82
                                        //   in Loop: Header=BB98_2 Depth=1
	jz	r1, .LBB98_410
// %bb.409:                             // %strchr.exit82
                                        //   in Loop: Header=BB98_2 Depth=1
	mov	r2, r0
add	r2, -2147483648
add	r1, -2147483648
	jl	r1, r2, .LBB98_432
.LBB98_410:                             // %strchr.exit82.thread
                                        //   in Loop: Header=BB98_2 Depth=1
	mov	r4, r0
add	r4, 1
	mov	r1, r0
	rem	r1, 4
	mov	r3, r0
	rem	r3, 2
	mov	r2, r0
	div	r2, 4
	mov	r5, r0
	jz	r1, .LBB98_416
// %bb.411:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r5, r3
	mul	r5, 255
add	r5, 1
	mov	r6, r1
	div	r6, 2
	mov	r7, [r2]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r7, r6
	mov	x2, t1
	mov	r6, r0
	rem	r7, 256
	jz	r7, .LBB98_420
// %bb.412:                             // %.preheader1.i83.preheader
                                        //   in Loop: Header=BB98_2 Depth=1
	mov	r5, r4
.LBB98_413:                             // %.preheader1.i83
                                        //   Parent Loop BB98_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
add	r6, 1
	mov	r7, r6
	rem	r7, 4
	jz	r7, .LBB98_415
// %bb.414:                             //   in Loop: Header=BB98_413 Depth=2
	mov	r7, r5
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r5
	rem	t0, 4
	div	t0, 2
	mov	t1, r5
	div	t1, 4
	mov	t1, [t1]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	div	t1, t0
	rem	t1, 256
add	r5, 1
	jnz	t1, .LBB98_413
	jmp	.LBB98_420
.LBB98_415:                             //   in Loop: Header=BB98_2 Depth=1
	mov	t1, x2
.LBB98_416:                             // %.loopexit.i84.preheader
                                        //   in Loop: Header=BB98_2 Depth=1
	mov	x2, t1
	mov	r7, r5
add	r7, -4
add	r5, -1
.LBB98_417:                             // %.loopexit.i84
                                        //   Parent Loop BB98_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
add	r7, 4
	mov	r6, r7
	div	r6, 4
	mov	t0, [r6]
	mov	r6, r5
	mov	t1, t0
	rem	t1, 256
	mov	t2, t0
	div	t2, 256
	rem	t2, 256
	mov	t3, t0
	div	t3, 65536
	rem	t3, 256
	div	t0, 16777216
	rem	t0, 256
	mul	t0, t1
	mul	t0, t2
	mul	t0, t3
add	r5, 4
	jnz	t0, .LBB98_417
// %bb.418:                             // %.preheader.i85.preheader
                                        //   in Loop: Header=BB98_2 Depth=1
	mov	r5, 0
.LBB98_419:                             // %.preheader.i85
                                        //   Parent Loop BB98_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	t0, r7
	add	t0, r5
	mov	t1, t0
	rem	t1, 2
	mul	t1, 255
add	t1, 1
	mov	t2, t0
	rem	t2, 4
	div	t2, 2
	div	t0, 4
	mov	t0, [t0]
	mul	t2, 65535
add	t2, 1
	mul	t2, t1
	div	t0, t2
	rem	t0, 256
add	r6, 1
add	r5, 1
	jnz	t0, .LBB98_419
.LBB98_420:                             // %strlen.exit86
                                        //   in Loop: Header=BB98_2 Depth=1
	mov	r5, r6
	sub	r5, r0
add	r5, 1
	jl	r5, 2, .LBB98_429
// %bb.421:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r7, r6
add	r7, 1
	mov	t0, r5
add	t0, -2147483648
	add	r4, r5
	jl	t0, -2147483644, .LBB98_427
// %bb.422:                             //   in Loop: Header=BB98_2 Depth=1
	mov	t4, r7
	mov	t5, r4
	call	__mcasm_and_255
	mov	t0, rax
	mov	t1, r7
	add	t1, r4
	sub	t1, t0
	rem	t1, 4
	jnz	t1, .LBB98_427
// %bb.423:                             // %.preheader.i88.preheader
                                        //   in Loop: Header=BB98_2 Depth=1
	mov	r4, r0
	add	r4, r6
	mov	r7, 0
add	r6, 1
	sub	r7, r0
	mov	r5, r6
.LBB98_424:                             // %.preheader.i88
                                        //   Parent Loop BB98_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r6, r4
	add	r6, r7
	mov	t0, r6
add	t0, -3
	div	t0, 4
	mov	t0, [t0]
add	r6, -2
	div	r6, 4
	mov	[r6], t0
add	r5, -4
	mov	r6, r7
	add	r6, r5
add	r6, -2147483648
add	r4, -4
	jg	r6, -2147483645, .LBB98_424
// %bb.425:                             // %.loopexit9.i89
                                        //   in Loop: Header=BB98_2 Depth=1
	sub	r5, r0
	jz	r5, .LBB98_431
// %bb.426:                             //   in Loop: Header=BB98_2 Depth=1
	sub	r4, r0
	mov	r7, r4
add	r7, 1
add	r4, 2
.LBB98_427:                             // %.loopexit9.i89.thread.preheader
                                        //   in Loop: Header=BB98_2 Depth=1
add	r7, -1
add	r4, -1
.LBB98_428:                             // %.loopexit9.i89.thread
                                        //   Parent Loop BB98_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
add	r5, -1
	mov	r0, r7
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r6, r7
	rem	r6, 4
	div	r6, 2
	mov	t0, r7
	div	t0, 4
	mov	t0, [t0]
	mul	r6, 65535
add	r6, 1
	mul	r6, r0
	div	t0, r6
	rem	t0, 256
	mov	r0, r4
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r6, r4
	rem	r6, 4
	div	r6, 2
	mov	t1, r4
	div	t1, 4
	mov	t2, [t1]
	mul	r6, 65535
add	r6, 1
	mul	r6, r0
	rem	t0, 256
	mov	r0, t2
	div	r0, r6
	rem	r0, 256
	sub	t0, r0
	mul	t0, r6
	add	t0, t2
	mov	[t1], t0
add	r7, -1
add	r4, -1
	jnz	r5, .LBB98_428
	jmp	.LBB98_431
.LBB98_429:                             // %.loopexit11.i
                                        //   in Loop: Header=BB98_2 Depth=1
	jz	r5, .LBB98_431
// %bb.430:                             // %memmove.exit.loopexit359
                                        //   in Loop: Header=BB98_2 Depth=1
	mov	r4, r3
	mul	r4, 255
add	r4, 1
	mov	r5, r1
	div	r5, 2
	mov	r6, [r2]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	r6, r5
add	r0, 1
	rem	r6, 256
	mov	r4, r0
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r0
	rem	r5, 4
	div	r5, 2
	div	r0, 4
	mov	r7, [r0]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	rem	r6, 256
	mov	r4, r7
	div	r4, r5
	rem	r4, 256
	sub	r6, r4
	mul	r6, r5
	add	r6, r7
	mov	[r0], r6
.LBB98_431:                             // %memmove.exit
                                        //   in Loop: Header=BB98_2 Depth=1
	mul	r3, 255
add	r3, 1
	mov	r0, [r2]
	div	r1, 2
	mul	r1, 65535
add	r1, 1
	mul	r1, r3
	mov	r3, r0
	div	r3, r1
	rem	r3, 256
	mov	r4, 46
	sub	r4, r3
	mul	r4, r1
	add	r4, r0
	mov	[r2], r4
	mov	t1, x2
.LBB98_432:                             //   in Loop: Header=BB98_2 Depth=1
	rem	x7, 256
add	x7, -2147483648
	mov	r0, rsp
	mul	r0, 4
add	r0, 92
	jg	x7, -2147483558, .LBB98_438
// %bb.433:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r2, r0
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r0
	rem	r3, 4
	div	r3, 2
	div	r0, 4
	mov	r1, [r0]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	div	r1, r3
	rem	r1, 256
	mov	r0, r1
	rem	r0, 256
	jz	r0, .LBB98_438
// %bb.434:                             // %.preheader139.preheader
                                        //   in Loop: Header=BB98_2 Depth=1
	mov	r0, x9
	jmp	.LBB98_436
.LBB98_435:                             //   in Loop: Header=BB98_436 Depth=2
	mov	r2, r0
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r0
	rem	r3, 4
	div	r3, 2
	mov	r1, r0
	div	r1, 4
	mov	r1, [r1]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	div	r1, r3
	rem	r1, 256
add	r0, 1
	jz	r1, .LBB98_438
.LBB98_436:                             // %.preheader139
                                        //   Parent Loop BB98_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r2, r1
add	r2, -97
	rem	r2, 256
add	r2, -2147483648
	jg	r2, -2147483623, .LBB98_435
// %bb.437:                             //   in Loop: Header=BB98_436 Depth=2
	mov	r2, r0
add	r2, -1
add	r1, -32
	mov	r3, r2
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r2
	rem	r4, 4
	div	r4, 2
	div	r2, 4
	mov	r5, [r2]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	rem	r1, 256
	mov	r3, r5
	div	r3, r4
	rem	r3, 256
	sub	r1, r3
	mul	r1, r4
	add	r1, r5
	mov	[r2], r1
	jmp	.LBB98_435
.LBB98_438:                             // %.loopexit140
                                        //   in Loop: Header=BB98_2 Depth=1
	mov	r1, rsp
	mul	r1, 4
add	r1, 92
	mov	r0, [rsp+18]                    // 4-byte Reload
	jz	r0, .LBB98_443
// %bb.439:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r0, rsp
	mul	r0, 4
add	r0, 92
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, r0
	rem	r2, 4
	div	r2, 2
	mov	r3, r0
	div	r3, 4
	mov	r3, [r3]
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	div	r3, r2
	rem	r3, 256
	jz	r3, .LBB98_447
// %bb.440:                             // %.preheader1.i90.preheader
                                        //   in Loop: Header=BB98_2 Depth=1
	mov	r0, rsp
	mul	r0, 4
add	r0, 92
	mov	r1, x9
.LBB98_441:                             // %.preheader1.i90
                                        //   Parent Loop BB98_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
add	r0, 1
	mov	r2, r0
	rem	r2, 4
	jz	r2, .LBB98_443
// %bb.442:                             //   in Loop: Header=BB98_441 Depth=2
	mov	r2, r1
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r1
	rem	r3, 4
	div	r3, 2
	mov	r4, r1
	div	r4, 4
	mov	r4, [r4]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	div	r4, r3
	rem	r4, 256
add	r1, 1
	jnz	r4, .LBB98_441
	jmp	.LBB98_447
.LBB98_443:                             // %.loopexit.i91.preheader
                                        //   in Loop: Header=BB98_2 Depth=1
	mov	r2, r1
add	r2, -4
add	r1, -1
.LBB98_444:                             // %.loopexit.i91
                                        //   Parent Loop BB98_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
add	r2, 4
	mov	r0, r2
	div	r0, 4
	mov	r3, [r0]
	mov	r0, r1
	mov	r4, r3
	rem	r4, 256
	mov	r5, r3
	div	r5, 256
	rem	r5, 256
	mov	r6, r3
	div	r6, 65536
	rem	r6, 256
	div	r3, 16777216
	rem	r3, 256
	mul	r3, r4
	mul	r3, r5
	mul	r3, r6
add	r1, 4
	jnz	r3, .LBB98_444
// %bb.445:                             // %.preheader.i92.preheader
                                        //   in Loop: Header=BB98_2 Depth=1
	mov	r1, 0
.LBB98_446:                             // %.preheader.i92
                                        //   Parent Loop BB98_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r3, r2
	add	r3, r1
	mov	r4, r3
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r3
	rem	r5, 4
	div	r5, 2
	div	r3, 4
	mov	r3, [r3]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	r3, r5
	rem	r3, 256
add	r0, 1
add	r1, 1
	jnz	r3, .LBB98_446
.LBB98_447:                             // %strlen.exit93
                                        //   in Loop: Header=BB98_2 Depth=1
	mov	r2, rsp
	mul	r2, 4
add	r2, 92
	sub	r0, r2
.LBB98_448:                             //   in Loop: Header=BB98_2 Depth=1
	sub	x15, r0
	add	x15, x14
	mov	r1, x15
	mov	r3, x1
	add	r3, t1
	mov	r4, t1
	rem	r4, 2
	mov	r5, x1
	rem	r5, 2
	mul	r5, r4
	sub	r3, r5
	inline execute if score x15 vm_regs matches ..0 run scoreboard players set r1 vm_regs 0
	jnz	r3, .LBB98_457
// %bb.449:                             //   in Loop: Header=BB98_2 Depth=1
	jl	x15, 1, .LBB98_457
// %bb.450:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r6, [rsp+20]
	mov	r5, [rsp+21]
	jz	r6, .LBB98_456
// %bb.451:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r3, r1
	mov	r4, r5
add	r4, 1
	jnz	r6, .LBB98_452
	jmp	.LBB98_454
.LBB98_455:                             //   in Loop: Header=BB98_454 Depth=2
	mov	r6, [rsp+20]
add	r3, -1
	mov	r5, r4
add	r4, 1
	jz	r6, .LBB98_454
.LBB98_452:                             // %.preheader123
                                        //   in Loop: Header=BB98_2 Depth=1
add	r6, -2147483648
	mov	r7, r4
add	r7, -2147483648
	jge	r7, r6, .LBB98_454
// %bb.453:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r4, [rsp+19]
	add	r4, r5
	mov	r5, r4
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r4
	rem	r6, 4
	div	r4, 4
	mov	r7, [r4]
	div	r6, 2
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	mov	r5, r7
	div	r5, r6
	rem	r5, 256
	mov	t0, 32
	sub	t0, r5
	mul	t0, r6
	add	t0, r7
	mov	[r4], t0
	mov	r4, [rsp+21]
add	r4, 1
.LBB98_454:                             //   Parent Loop BB98_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	[rsp+21], r4
	jg	r3, 1, .LBB98_455
.LBB98_457:                             // %.loopexit124
                                        //   in Loop: Header=BB98_2 Depth=1
	jnz	x13, .LBB98_462
.LBB98_458:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r4, [rsp+21]
	mov	r5, [rsp+20]
	mov	r3, r4
add	r3, 1
	jz	r5, .LBB98_461
// %bb.459:                             //   in Loop: Header=BB98_2 Depth=1
add	r5, -2147483648
	mov	r6, r3
add	r6, -2147483648
	jge	r6, r5, .LBB98_461
// %bb.460:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r3, [rsp+19]
	add	r3, r4
	mov	r4, r3
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r3
	rem	r5, 4
	div	r5, 2
	div	r3, 4
	mov	r6, [r3]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	rem	x12, 256
	mov	r4, r6
	div	r4, r5
	rem	r4, 256
	sub	x12, r4
	mul	x12, r5
	add	x12, r6
	mov	[r3], x12
	mov	r3, [rsp+21]
add	r3, 1
.LBB98_461:                             //   in Loop: Header=BB98_2 Depth=1
	mov	[rsp+21], r3
.LBB98_462:                             //   in Loop: Header=BB98_2 Depth=1
	inline execute store success score r3 vm_regs unless score x1 vm_regs matches 0
	mov	r4, -1
	sub	r4, t1
	rem	r4, 2
	rem	r3, 2
	mov	r5, r4
	mul	r5, r3
	add	r3, r4
	sub	r3, r5
	jnz	r3, .LBB98_471
// %bb.463:                             //   in Loop: Header=BB98_2 Depth=1
	jl	x15, 1, .LBB98_471
// %bb.464:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r6, [rsp+20]
	mov	r5, [rsp+21]
	jz	r6, .LBB98_470
// %bb.465:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r3, r1
	mov	r4, r5
add	r4, 1
	jnz	r6, .LBB98_466
	jmp	.LBB98_468
.LBB98_469:                             //   in Loop: Header=BB98_468 Depth=2
	mov	r6, [rsp+20]
add	r3, -1
	mov	r5, r4
add	r4, 1
	jz	r6, .LBB98_468
.LBB98_466:                             // %.preheader121
                                        //   in Loop: Header=BB98_2 Depth=1
add	r6, -2147483648
	mov	r7, r4
add	r7, -2147483648
	jge	r7, r6, .LBB98_468
// %bb.467:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r4, [rsp+19]
	add	r4, r5
	mov	r5, r4
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r4
	rem	r6, 4
	div	r4, 4
	mov	r7, [r4]
	div	r6, 2
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	mov	r5, r7
	div	r5, r6
	rem	r5, 256
	mov	t0, 48
	sub	t0, r5
	mul	t0, r6
	add	t0, r7
	mov	[r4], t0
	mov	r4, [rsp+21]
add	r4, 1
.LBB98_468:                             //   Parent Loop BB98_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	[rsp+21], r4
	jg	r3, 1, .LBB98_469
.LBB98_471:                             // %.loopexit122
                                        //   in Loop: Header=BB98_2 Depth=1
	jz	r0, .LBB98_479
.LBB98_472:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r5, [rsp+20]
	mov	r3, [rsp+21]
	jz	r5, .LBB98_478
// %bb.473:                             // %.preheader119.preheader
                                        //   in Loop: Header=BB98_2 Depth=1
add	r0, -1
	mov	r4, r3
add	r4, 1
	jnz	r5, .LBB98_474
	jmp	.LBB98_476
.LBB98_477:                             //   in Loop: Header=BB98_476 Depth=2
	mov	r5, [rsp+20]
add	r2, 1
add	r0, -1
	mov	r3, r4
add	r4, 1
	jz	r5, .LBB98_476
.LBB98_474:                             // %.preheader119
                                        //   in Loop: Header=BB98_2 Depth=1
add	r5, -2147483648
	mov	r6, r4
add	r6, -2147483648
	jge	r6, r5, .LBB98_476
// %bb.475:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r4, r2
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r2
	rem	r5, 4
	div	r5, 2
	mul	r5, 65535
	mov	r6, r2
	div	r6, 4
	mov	r6, [r6]
	mov	r7, [rsp+19]
add	r5, 1
	mul	r5, r4
	div	r6, r5
	add	r7, r3
	rem	r6, 256
	mov	r3, r7
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r7
	rem	r4, 4
	div	r4, 2
	div	r7, 4
	mov	r5, [r7]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	rem	r6, 256
	mov	r3, r5
	div	r3, r4
	rem	r3, 256
	sub	r6, r3
	mul	r6, r4
	add	r6, r5
	mov	[r7], r6
	mov	r4, [rsp+21]
add	r4, 1
.LBB98_476:                             //   Parent Loop BB98_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	[rsp+21], r4
	jnz	r0, .LBB98_477
	jmp	.LBB98_479
.LBB98_478:                             //   in Loop: Header=BB98_2 Depth=1
	add	r3, r0
	mov	[rsp+21], r3
	jmp	.LBB98_479
.LBB98_456:                             //   in Loop: Header=BB98_2 Depth=1
	add	r5, r1
	mov	[rsp+21], r5
	jnz	x13, .LBB98_462
	jmp	.LBB98_458
.LBB98_470:                             //   in Loop: Header=BB98_2 Depth=1
	add	r5, r1
	mov	[rsp+21], r5
	jnz	r0, .LBB98_472
.LBB98_479:                             // %.loopexit120
                                        //   in Loop: Header=BB98_2 Depth=1
	jz	x1, .LBB98_2
// %bb.480:                             // %.loopexit120
                                        //   in Loop: Header=BB98_2 Depth=1
	jl	x15, 1, .LBB98_2
// %bb.481:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r3, [rsp+20]
	mov	r2, [rsp+21]
	jz	r3, .LBB98_487
// %bb.482:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r0, r2
add	r0, 1
	jnz	r3, .LBB98_483
	jmp	.LBB98_485
.LBB98_486:                             //   in Loop: Header=BB98_485 Depth=2
	mov	r3, [rsp+20]
add	r1, -1
	mov	r2, r0
add	r0, 1
	jz	r3, .LBB98_485
.LBB98_483:                             // %.preheader117
                                        //   in Loop: Header=BB98_2 Depth=1
add	r3, -2147483648
	mov	r4, r0
add	r4, -2147483648
	jge	r4, r3, .LBB98_485
// %bb.484:                             //   in Loop: Header=BB98_2 Depth=1
	mov	r0, [rsp+19]
	add	r0, r2
	mov	r2, r0
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r0
	rem	r3, 4
	div	r0, 4
	mov	r4, [r0]
	div	r3, 2
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	mov	r2, r4
	div	r2, r3
	rem	r2, 256
	mov	r5, 32
	sub	r5, r2
	mul	r5, r3
	add	r5, r4
	mov	[r0], r5
	mov	r0, [rsp+21]
add	r0, 1
.LBB98_485:                             //   Parent Loop BB98_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	[rsp+21], r0
	jg	r1, 1, .LBB98_486
	jmp	.LBB98_2
.LBB98_487:                             //   in Loop: Header=BB98_2 Depth=1
	add	r2, r1
	mov	[rsp+21], r2
	jmp	.LBB98_2
.LBB98_490:                             //   in Loop: Header=BB98_2 Depth=1
	rem	x7, 256
add	x7, -2147483648
	mov	r0, [rsp+8]                     // 4-byte Reload
	mov	r1, [rsp+7]                     // 4-byte Reload
	jmp	.LBB98_236
.LBB98_488:                             //   in Loop: Header=BB98_2 Depth=1
	rem	x7, 256
add	x7, -2147483648
	mov	r0, [rsp+8]                     // 4-byte Reload
	mov	r1, [rsp+7]                     // 4-byte Reload
	jmp	.LBB98_182
.LBB98_489:                             //   in Loop: Header=BB98_2 Depth=1
	rem	x7, 256
add	x7, -2147483648
	mov	r0, [rsp+8]                     // 4-byte Reload
	mov	r1, [rsp+7]                     // 4-byte Reload
	jmp	.LBB98_219
.LBB98_491:
	mov	r0, [rsp+20]
	mov	rax, [rsp+21]
	jz	r0, .LBB98_493
// %bb.492:
	mov	r1, r0
add	r1, -1
	mov	r2, [rsp+19]
add	r0, 2147483647
	mov	r3, rax
add	r3, -2147483648
	inline execute if score r3 vm_regs < r0 vm_regs run scoreboard players operation r1 vm_regs = rax vm_regs
	add	r2, r1
	mov	r0, r2
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r1, r2
	rem	r1, 4
	div	r1, 2
	div	r2, 4
	mov	r3, [r2]
	mul	r1, 65535
add	r1, 1
	mul	r1, r0
	mov	r0, 0
	mov	r4, r3
	div	r4, r1
	rem	r4, 256
	sub	r0, r4
	mul	r0, r1
	add	r0, r3
	mov	[r2], r0
	mov	rax, [rsp+21]
.LBB98_493:
	inline execute if score rax vm_regs matches ..-1 run scoreboard players set rax vm_regs -1
	mov	x15, [rsp+127]                  // 4-byte Reload
	mov	x14, [rsp+128]                  // 4-byte Reload
	mov	x13, [rsp+129]                  // 4-byte Reload
	mov	x12, [rsp+130]                  // 4-byte Reload
	mov	x11, [rsp+131]                  // 4-byte Reload
	mov	x10, [rsp+132]                  // 4-byte Reload
	mov	x9, [rsp+133]                   // 4-byte Reload
	mov	x8, [rsp+134]                   // 4-byte Reload
	mov	x7, [rsp+135]                   // 4-byte Reload
	mov	x6, [rsp+136]                   // 4-byte Reload
	mov	x5, [rsp+137]                   // 4-byte Reload
	mov	x4, [rsp+138]                   // 4-byte Reload
	mov	x3, [rsp+139]                   // 4-byte Reload
	mov	x2, [rsp+140]                   // 4-byte Reload
	mov	x1, [rsp+141]                   // 4-byte Reload
	mov	x0, [rsp+142]                   // 4-byte Reload
add	rsp, 143
	ret
// -- End function
// -- Begin function __stdout_linebuf_write
__stdout_linebuf_write:                 // @__stdout_linebuf_write
// %bb.0:
	jz	r1, .LBB99_43
// %bb.1:                               // %.preheader8.preheader
sub	rsp, 7
	mov	[rsp+6], x0                     // 4-byte Spill
	mov	[rsp+5], x1                     // 4-byte Spill
	mov	[rsp+4], x2                     // 4-byte Spill
	mov	[rsp+3], x3                     // 4-byte Spill
	mov	[rsp+2], x4                     // 4-byte Spill
	mov	[rsp+1], x5                     // 4-byte Spill
	mov	[rsp], x6                       // 4-byte Spill
	mov	r2, 168430090
	mov	r3, mcasm_static_d838d526f4fcfb49ba380475cd114fb6
	mov	r4, mcasm_static_f02b92e3809c26e2af940db2cc0f8b5d
	mul	r4, 4
	jmp	.LBB99_2
.LBB99_41:                              //   in Loop: Header=BB99_2 Depth=1
	jz	r1, .LBB99_42
.LBB99_2:                               // %.preheader8
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB99_4 Depth 2
                                        //     Child Loop BB99_9 Depth 2
                                        //     Child Loop BB99_12 Depth 2
                                        //     Child Loop BB99_19 Depth 2
                                        //       Child Loop BB99_22 Depth 3
                                        //       Child Loop BB99_31 Depth 3
                                        //       Child Loop BB99_27 Depth 3
                                        //       Child Loop BB99_26 Depth 3
                                        //       Child Loop BB99_34 Depth 3
	mov	r7, r0
	rem	r7, 4
	mov	r6, r1
	mov	r5, r0
	jz	r7, .LBB99_7
// %bb.3:                               // %.preheader5.preheader
                                        //   in Loop: Header=BB99_2 Depth=1
	mov	r7, r0
add	r7, 1
	mov	r5, r0
	mov	r6, r1
.LBB99_4:                               // %.preheader5
                                        //   Parent Loop BB99_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	jz	r6, .LBB99_14
// %bb.5:                               //   in Loop: Header=BB99_4 Depth=2
	mov	t0, r5
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r5
	rem	t1, 4
	div	t1, 2
	mov	t2, r5
	div	t2, 4
	mov	t2, [t2]
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	div	t2, t1
	rem	t2, 256
	je	t2, 10, .LBB99_15
// %bb.6:                               //   in Loop: Header=BB99_4 Depth=2
add	r5, 1
	mov	t0, r7
	rem	t0, 4
add	r7, 1
add	r6, -1
	jnz	t0, .LBB99_4
.LBB99_7:                               // %.loopexit9.i
                                        //   in Loop: Header=BB99_2 Depth=1
	mov	r7, r6
add	r7, -2147483648
	jge	r7, -2147483644, .LBB99_9
// %bb.8:                               //   in Loop: Header=BB99_2 Depth=1
	mov	r7, r6
	jmp	.LBB99_11
.LBB99_9:                               // %.preheader
                                        //   Parent Loop BB99_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r7, r5
	div	r7, 4
	mov	r7, [r7]
	mov	t4, r7
	mov	t5, r2
	call	__mcasm_and_85
	mov	t0, rax
	add	t0, t0
	sub	r7, t0
add	r7, 168430090
	mov	t0, r7
	rem	t0, 256
	mov	t1, r7
	div	t1, 256
	rem	t1, 256
	mov	t2, r7
	div	t2, 65536
	rem	t2, 256
	div	r7, 16777216
	rem	r7, 256
	mul	r7, t0
	mul	r7, t1
	mul	r7, t2
	jz	r7, .LBB99_12
// %bb.10:                              //   in Loop: Header=BB99_9 Depth=2
	mov	r7, r6
add	r7, -4
	mov	t0, r6
add	t0, 2147483644
add	r5, 4
	mov	r6, r7
	jg	t0, -2147483645, .LBB99_9
.LBB99_11:                              // %.loopexit6.i
                                        //   in Loop: Header=BB99_2 Depth=1
	mov	r6, r7
	jz	r7, .LBB99_14
.LBB99_12:                              // %.loopexit5.i
                                        //   Parent Loop BB99_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r7, r5
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r5
	rem	t0, 4
	div	t0, 2
	mov	t1, r5
	div	t1, 4
	mov	t1, [t1]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	div	t1, t0
	rem	t1, 256
	je	t1, 10, .LBB99_15
// %bb.13:                              //   in Loop: Header=BB99_12 Depth=2
add	r6, -1
add	r5, 1
	jnz	r6, .LBB99_12
.LBB99_14:                              //   in Loop: Header=BB99_2 Depth=1
	mov	r5, 0
.LBB99_15:                              // %memchr.exit
                                        //   in Loop: Header=BB99_2 Depth=1
	mov	r6, r1
	jz	r5, .LBB99_17
// %bb.16:                              //   in Loop: Header=BB99_2 Depth=1
	mov	r6, r5
	sub	r6, r0
.LBB99_17:                              //   in Loop: Header=BB99_2 Depth=1
	jz	r6, .LBB99_39
// %bb.18:                              //   in Loop: Header=BB99_2 Depth=1
	mov	t2, [r3]
	jmp	.LBB99_19
.LBB99_38:                              //   in Loop: Header=BB99_19 Depth=2
	add	r0, r7
	sub	r6, r7
	sub	r1, r7
	jz	r6, .LBB99_39
.LBB99_19:                              //   Parent Loop BB99_2 Depth=1
                                        // =>  This Loop Header: Depth=2
                                        //       Child Loop BB99_22 Depth 3
                                        //       Child Loop BB99_31 Depth 3
                                        //       Child Loop BB99_27 Depth 3
                                        //       Child Loop BB99_26 Depth 3
                                        //       Child Loop BB99_34 Depth 3
	mov	r7, 1023
	sub	r7, t2
	mov	t0, -2147482625
	sub	t0, t2
	mov	t1, r6
add	t1, -2147483648
	inline execute if score t1 vm_regs < t0 vm_regs run scoreboard players operation r7 vm_regs = r6 vm_regs
	mov	t0, r4
	mov	t1, r7
add	t1, -2147483648
	add	t0, t2
	jge	t1, -2147483632, .LBB99_21
// %bb.20:                              //   in Loop: Header=BB99_19 Depth=2
	mov	t3, r0
	mov	t1, r7
	jnz	r7, .LBB99_33
	jmp	.LBB99_36
.LBB99_21:                              //   in Loop: Header=BB99_19 Depth=2
	mov	t1, t0
	rem	t1, 4
	mov	t3, 8
	sub	t3, t1
	mov	t5, 0
	mov	t6, 1
	mov	rax, r0
.LBB99_22:                              //   Parent Loop BB99_2 Depth=1
                                        //     Parent Loop BB99_19 Depth=2
                                        // =>    This Inner Loop Header: Depth=3
	mov	t4, t6
	mov	t7, t0
	mov	x0, r0
	add	x0, t5
	add	t7, t5
	mov	x1, x0
	rem	x1, 2
	mul	x1, 255
add	x1, 1
	mov	x2, x0
	rem	x2, 4
	div	x2, 2
	div	x0, 4
	mov	x0, [x0]
	mul	x2, 65535
add	x2, 1
	mul	x2, x1
	div	x0, x2
	rem	x0, 256
	mov	x1, t7
	rem	x1, 2
	mul	x1, 255
add	x1, 1
	mov	x2, t7
	rem	x2, 4
	div	x2, 2
	div	t7, 4
	mov	x3, [t7]
	mul	x2, 65535
add	x2, 1
	mul	x2, x1
	rem	x0, 256
	mov	x1, x3
	div	x1, x2
	rem	x1, 256
	sub	x0, x1
	mul	x0, x2
	add	x0, x3
	mov	[t7], x0
add	t5, 1
add	rax, 1
add	t6, 1
	jne	t3, t5, .LBB99_22
// %bb.23:                              //   in Loop: Header=BB99_19 Depth=2
	mov	t3, r0
	add	t3, t5
	add	t1, r7
	mov	t6, t3
	rem	t6, 4
add	t1, -8
	jz	t6, .LBB99_24
// %bb.30:                              //   in Loop: Header=BB99_19 Depth=2
	mov	t7, 8
	sub	t7, t6
	rem	rax, 4
	mov	t2, r0
	sub	t2, rax
	add	t5, t2
	div	t5, 4
	mov	rax, [t5]
	mul	t6, 8
	mov	t5, t2
add	t5, 4
add	t7, -2147483648
.LBB99_31:                              //   Parent Loop BB99_2 Depth=1
                                        //     Parent Loop BB99_19 Depth=2
                                        // =>    This Inner Loop Header: Depth=3
	mov	x0, t5
	add	x0, t4
	div	x0, 4
	mov	x0, [x0]
	mov	x1, t1
	mov	x2, t0
	add	x2, t4
	mov	x3, rax
	div	x3, 1073741824
	div	x3, 2
	mov	x4, x0
	sub	x4, x3
	mov	x3, t6
	div	x3, 4
	rem	x3, 2
	mul	x3, 15
add	x3, 1
	mov	x5, t6
	div	x5, 2
	rem	x5, 2
	mul	x5, 3
add	x5, 1
	mul	x5, x3
	mov	x3, t6
	div	x3, 8
	rem	x3, 2
	mul	x3, 255
add	x3, 1
	mul	x3, x5
	mov	x5, t6
	div	x5, 16
	rem	x5, 2
	mul	x5, 65535
add	x5, 1
	mul	x5, x3
	mov	x3, -2147483648
	div	x3, x5
	mov	x6, t6
	rem	x6, 2
add	x6, 1
	div	x3, x6
	mul	x3, x4
	mul	x3, 2
	div	rax, x5
	div	rax, x6
	sub	rax, x3
	div	x2, 4
	mov	[x2], rax
add	t1, -4
add	x1, 2147483644
add	t4, 4
	mov	rax, x0
	jge	x1, t7, .LBB99_31
// %bb.32:                              //   in Loop: Header=BB99_19 Depth=2
	mov	t5, t3
	div	t5, 4
	mul	t5, 4
	sub	t3, t5
	add	t3, t2
	add	t3, t4
	add	t0, t4
	jmp	.LBB99_33
.LBB99_24:                              //   in Loop: Header=BB99_19 Depth=2
	mov	t4, t1
add	t4, -2147483648
	add	t0, t5
	jl	t4, -2147483632, .LBB99_25
.LBB99_27:                              // %.preheader.i
                                        //   Parent Loop BB99_2 Depth=1
                                        //     Parent Loop BB99_19 Depth=2
                                        // =>    This Inner Loop Header: Depth=3
	mov	t4, t1
	mov	t5, t3
	mov	t6, t3
	div	t6, 4
	mov	t6, [t6]
add	t5, 4
	mov	t7, t0
add	t7, 4
	mov	rax, t0
	div	rax, 4
	mov	[rax], t6
	mov	t6, t3
	div	t5, 4
	mov	t5, [t5]
add	t6, 8
	mov	rax, t0
add	rax, 8
	div	t7, 4
	mov	[t7], t5
	mov	t5, t3
	div	t6, 4
	mov	t6, [t6]
add	t5, 12
	mov	t7, t0
add	t7, 12
	div	rax, 4
	mov	[rax], t6
	div	t5, 4
	mov	t5, [t5]
add	t3, 16
add	t0, 16
	div	t7, 4
	mov	[t7], t5
add	t4, 2147483632
add	t1, -16
	jg	t4, -2147483633, .LBB99_27
// %bb.28:                              //   in Loop: Header=BB99_19 Depth=2
	jle	t1, 3, .LBB99_29
.LBB99_25:                              // %.preheader118
                                        //   in Loop: Header=BB99_19 Depth=2
	mov	t4, t1
	mov	t5, t0
	mov	t6, t3
.LBB99_26:                              //   Parent Loop BB99_2 Depth=1
                                        //     Parent Loop BB99_19 Depth=2
                                        // =>    This Inner Loop Header: Depth=3
add	t3, 4
	div	t6, 4
	mov	t6, [t6]
add	t0, 4
	div	t5, 4
add	t1, -4
	mov	t7, t4
add	t7, 2147483644
	mov	[t5], t6
	mov	t4, t1
	mov	t5, t0
	mov	t6, t3
	jg	t7, -2147483645, .LBB99_26
.LBB99_29:                              // %.loopexit8.i
                                        //   in Loop: Header=BB99_19 Depth=2
	jz	t1, .LBB99_36
.LBB99_33:                              // %.preheader115
                                        //   in Loop: Header=BB99_19 Depth=2
	mov	t2, t3
	mov	t4, t0
.LBB99_34:                              //   Parent Loop BB99_2 Depth=1
                                        //     Parent Loop BB99_19 Depth=2
                                        // =>    This Inner Loop Header: Depth=3
add	t1, -1
add	t2, 1
	mov	t5, t3
	rem	t5, 2
	mul	t5, 255
add	t5, 1
	mov	t6, t3
	rem	t6, 4
	div	t6, 2
	div	t3, 4
	mov	t3, [t3]
	mul	t6, 65535
add	t6, 1
	mul	t6, t5
	div	t3, t6
	rem	t3, 256
add	t4, 1
	mov	t5, t0
	rem	t5, 2
	mul	t5, 255
add	t5, 1
	mov	t6, t0
	rem	t6, 4
	div	t6, 2
	div	t0, 4
	mov	t7, [t0]
	mul	t6, 65535
add	t6, 1
	mul	t6, t5
	rem	t3, 256
	mov	t5, t7
	div	t5, t6
	rem	t5, 256
	sub	t3, t5
	mul	t3, t6
	add	t3, t7
	mov	[t0], t3
	mov	t0, t4
	mov	t3, t2
	jnz	t1, .LBB99_34
// %bb.35:                              // %memcpy.exit.loopexit
                                        //   in Loop: Header=BB99_19 Depth=2
	mov	t2, [r3]
.LBB99_36:                              // %memcpy.exit
                                        //   in Loop: Header=BB99_19 Depth=2
	add	t2, r7
	mov	t0, t2
add	t0, -2147483648
	mov	[r3], t2
	jl	t0, -2147482625, .LBB99_38
// %bb.37:                              //   in Loop: Header=BB99_19 Depth=2
	add	t2, r4
	mov	t0, t2
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, t2
	rem	t1, 4
	div	t2, 4
	mov	t3, [t2]
	div	t1, 2
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	mov	t0, t3
	div	t0, t1
	rem	t0, 256
	mov	t4, 0
	sub	t4, t0
	mul	t4, t1
	add	t4, t3
	mov	[t2], t4
	inline data modify storage std:vm s1 set value {str: "", next: ""}
	inline tellraw @a {"storage": "std:vm", "nbt": "s1.str"}
	mov	[r3], 0
	mov	t2, 0
	jmp	.LBB99_38
.LBB99_39:                              // %.loopexit
                                        //   in Loop: Header=BB99_2 Depth=1
	jz	r5, .LBB99_41
// %bb.40:                              //   in Loop: Header=BB99_2 Depth=1
	mov	r5, [r3]
	add	r5, r4
add	r0, 1
	mov	r6, r5
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r5
	rem	r7, 4
	div	r5, 4
	mov	t0, [r5]
	div	r7, 2
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	mov	r6, t0
	div	r6, r7
	rem	r6, 256
	mov	t1, 0
	sub	t1, r6
	mul	t1, r7
	add	t1, t0
	mov	[r5], t1
	inline data modify storage std:vm s1 set value {str: "", next: ""}
add	r1, -1
	inline tellraw @a {"storage": "std:vm", "nbt": "s1.str"}
	mov	[r3], 0
	jmp	.LBB99_41
.LBB99_42:
	mov	x6, [rsp]                       // 4-byte Reload
	mov	x5, [rsp+1]                     // 4-byte Reload
	mov	x4, [rsp+2]                     // 4-byte Reload
	mov	x3, [rsp+3]                     // 4-byte Reload
	mov	x2, [rsp+4]                     // 4-byte Reload
	mov	x1, [rsp+5]                     // 4-byte Reload
	mov	x0, [rsp+6]                     // 4-byte Reload
add	rsp, 7
.LBB99_43:                              // %.loopexit9
	mov	rax, 0
	ret
// -- End function
// -- Begin function malloc
malloc:                                 // @malloc
// %bb.0:
	mov	r1, 131072
	mov	r2, [r1]
	je	r2, 1296125004, .LBB100_2
// %bb.1:
	mov	[r1], 1296125004
	mov	r1, 131073
	mov	[r1], 131075
	mov	r1, 131074
	mov	[r1], 0
.LBB100_2:
	mov	r1, r0
add	r1, -2147483648
	mov	rax, 0
	jg	r1, -2114453516, .LBB100_23
// %bb.3:
add	r0, 3
	div	r0, 4
	rem	r0, 1073741824
add	r0, 2
	div	r0, 2
	rem	r0, 16777216
	mul	r0, 2
	jz	r0, .LBB100_23
// %bb.4:
	mov	r1, 131074
	mov	r5, [r1]
	jz	r5, .LBB100_19
// %bb.5:                               // %.preheader.preheader
	mov	t0, 0
	mov	r7, r0
add	r7, -2147483648
.LBB100_6:                              // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r2, r5
	mov	r1, r5
	mul	r1, 4
	mov	r4, r1
	div	r4, 4
	mov	r6, [r4]
add	r1, 4
	mov	r3, r1
	div	r3, 4
	mov	r5, [r3]
	mov	t1, r6
add	t1, -2147483648
	mov	r3, t0
	jge	t1, r7, .LBB100_7
// %bb.14:                              //   in Loop: Header=BB100_6 Depth=1
	mov	t0, r2
	jnz	r5, .LBB100_6
// %bb.15:
	mov	r5, 131073
	mov	r5, [r5]
	mov	r7, r6
	add	r7, r2
	jne	r5, r7, .LBB100_20
// %bb.16:
	mov	r7, r5
add	r7, 2139095039
	mov	rax, 0
	jl	r7, 2139226114, .LBB100_23
// %bb.17:
	mov	r7, r0
	sub	r7, r6
	mov	r6, 8388608
	sub	r6, r5
add	r6, -2147483648
add	r7, -2147483648
	jg	r7, r6, .LBB100_23
// %bb.18:
	mov	r5, r3
	mul	r5, 4
add	r5, 4
	inline execute if score r3 vm_regs matches 0 run scoreboard players set r5 vm_regs 524296
	div	r5, 4
	mov	[r5], 0
	add	r2, r0
	mov	r3, 131073
	mov	[r3], r2
	mov	[r4], r0
	mov	rax, r1
	ret
.LBB100_19:                             // %._crit_edge
	mov	r1, 131073
	mov	r5, [r1]
.LBB100_20:
	mov	r1, r5
add	r1, 2139095039
	jl	r1, 2139226114, .LBB100_23
// %bb.21:
	mov	r1, 8388608
	sub	r1, r5
	jg	r0, r1, .LBB100_23
// %bb.22:
	mov	r1, r5
	add	r1, r0
	mov	r2, 131073
	mul	r5, 4
	mov	[r2], r1
	mov	r1, r5
	div	r1, 4
add	r5, 4
	mov	[r1], r0
	mov	rax, r5
.LBB100_23:
	ret
.LBB100_7:
	mov	r7, r0
add	r7, -2147483646
	jge	t1, r7, .LBB100_11
// %bb.8:
	jz	r3, .LBB100_9
// %bb.10:
	mul	r3, 4
add	r3, 4
	div	r3, 4
	mov	[r3], r5
	mov	rax, r1
	ret
.LBB100_11:
	add	r2, r0
	mov	r7, r2
	mul	r7, 4
	sub	r6, r0
	mov	t0, r7
	div	t0, 4
	mov	[t0], r6
add	r7, 4
	div	r7, 4
	mov	[r7], r5
	mov	[r4], r0
	jz	r3, .LBB100_12
// %bb.13:
	mul	r3, 4
add	r3, 4
	div	r3, 4
	mov	[r3], r2
	mov	rax, r1
	ret
.LBB100_9:
	mov	r0, 131074
	mov	[r0], r5
	mov	rax, r1
	ret
.LBB100_12:
	mov	r0, 131074
	mov	[r0], r2
	mov	rax, r1
	ret
// -- End function
// -- Begin function free
free:                                   // @free
// %bb.0:
	jz	r0, .LBB101_21
// %bb.1:
	mov	r1, 131072
	mov	r2, [r1]
	jne	r2, 1296125004, .LBB101_3
// %bb.2:
	mov	r1, 131074
	mov	r1, [r1]
	jmp	.LBB101_4
.LBB101_3:
	mov	[r1], 1296125004
	mov	r1, 131073
	mov	[r1], 131075
	mov	r1, 131074
	mov	[r1], 0
	mov	r1, 0
.LBB101_4:
	div	r0, 4
	mov	r3, r0
	rem	r3, 1073741824
add	r3, -1
	mov	r2, r3
	mul	r2, 4
	jz	r1, .LBB101_11
// %bb.5:
	jge	r1, r3, .LBB101_11
// %bb.6:                               // %.preheader.preheader
	mov	r4, r2
	div	r4, 4
	mov	r6, [r4]
.LBB101_7:                              // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r5, r1
	mov	r4, r1
	mul	r4, 4
	mov	r7, r4
add	r7, 4
	div	r7, 4
	mov	r1, [r7]
	jz	r1, .LBB101_9
// %bb.8:                               // %.preheader
                                        //   in Loop: Header=BB101_7 Depth=1
	jl	r1, r3, .LBB101_7
.LBB101_9:
	je	r1, r3, .LBB101_10
// %bb.13:
	jz	r5, .LBB101_12
// %bb.14:
	mov	t0, r4
	div	t0, 4
	mov	t1, [t0]
	mov	t2, t1
	add	t2, r5
	jne	t2, r3, .LBB101_16
// %bb.15:
	add	t1, r6
	mov	[t0], t1
	mov	r2, r4
	jz	r1, .LBB101_21
// %bb.19:
	div	r2, 4
	mov	r0, [r2]
	add	r5, r0
	je	r5, r1, .LBB101_20
.LBB101_21:
	ret
.LBB101_11:
	je	r1, r3, .LBB101_10
.LBB101_12:
	mov	r4, 131074
	mov	[r4], r3
	mul	r0, 4
	div	r0, 4
	mov	[r0], r1
	jz	r1, .LBB101_21
.LBB101_18:
	mov	r4, r2
	mov	r5, r3
	div	r2, 4
	mov	r0, [r2]
	add	r5, r0
	jne	r5, r1, .LBB101_21
.LBB101_20:
	mul	r1, 4
	mov	r3, r1
	div	r3, 4
	mov	r3, [r3]
	add	r3, r0
	mov	[r2], r3
add	r1, 4
	div	r1, 4
	mov	r0, [r1]
add	r4, 4
	div	r4, 4
	mov	[r4], r0
	ret
.LBB101_16:
	mov	[r7], r3
	mul	r0, 4
	div	r0, 4
	mov	[r0], r1
	jnz	r1, .LBB101_18
	jmp	.LBB101_21
.LBB101_10:
	call	abort
// -- End function
// -- Begin function vprintf
vprintf:                                // @vprintf
// %bb.0:
sub	rsp, 133
	mov	[rsp+132], x0                   // 4-byte Spill
	mov	[rsp+131], r1
	mov	r1, [rsp+131]
	mov	[rsp+130], r1
	mov	r3, [rsp+130]
	mov	r2, rsp
	mul	r2, 4
add	r2, 8
	mov	r1, 512
	mov	x0, r0
	mov	r0, r2
	mov	r2, x0
	call	vsnprintf
	jl	rax, 0, .LBB102_1
// %bb.2:
	jle	rax, 511, .LBB102_3
// %bb.4:
add	rax, 1
	mov	[rsp+1], rax                    // 4-byte Spill
	mov	r0, rax
	call	malloc
	jz	rax, .LBB102_5
// %bb.6:
	mov	r0, [rsp+131]
	mov	[rsp+130], r0
	mov	r3, [rsp+130]
	mov	[rsp], rax                      // 4-byte Spill
	mov	r0, rax
	mov	r1, [rsp+1]                     // 4-byte Reload
	mov	r2, x0
	call	vsnprintf
	jle	rax, -1, .LBB102_7
// %bb.8:
	mov	x0, [rsp]                       // 4-byte Reload
	mov	r0, x0
	mov	[rsp+1], rax                    // 4-byte Spill
	mov	r1, rax
	call	__stdout_linebuf_write
	mov	r1, rsp
	mul	r1, 4
add	r1, 8
	je	x0, r1, .LBB102_10
// %bb.9:
	mov	r0, x0
	call	free
.LBB102_10:
	mov	rax, [rsp+1]                    // 4-byte Reload
	mov	x0, [rsp+132]                   // 4-byte Reload
add	rsp, 133
	ret
.LBB102_1:
	mov	rax, -1
	mov	x0, [rsp+132]                   // 4-byte Reload
add	rsp, 133
	ret
.LBB102_3:                              // %.thread
	mov	r0, rsp
	mul	r0, 4
add	r0, 8
	mov	r1, rax
	mov	x0, rax
	call	__stdout_linebuf_write
	mov	rax, x0
	mov	x0, [rsp+132]                   // 4-byte Reload
add	rsp, 133
	ret
.LBB102_5:
	mov	r0, mcasm_static_65f94e8333e398b8ab4c2eb8b4427db0
	mov	[r0], 12
	mov	rax, -1
	mov	x0, [rsp+132]                   // 4-byte Reload
add	rsp, 133
	ret
.LBB102_7:
	mov	r0, [rsp]                       // 4-byte Reload
	call	free
	mov	rax, -1
	mov	x0, [rsp+132]                   // 4-byte Reload
add	rsp, 133
	ret
// -- End function
// -- Begin function printf
printf:                                 // @printf
// %bb.0:
sub	rsp, 8
	mov	[rsp+1], r1
	mov	[rsp+2], r2
	mov	[rsp+3], r3
	mov	[rsp+4], r4
	mov	[rsp+5], r5
	mov	[rsp+6], r6
	mov	[rsp+7], r7
	mov	r1, rsp
	mul	r1, 4
add	r1, 4
	mov	[rsp], r1
	mov	r1, [rsp]
	call	vprintf
add	rsp, 8
	ret
// -- End function
// -- Begin function putchar
putchar:                                // @putchar
// %bb.0:
	mov	r1, mcasm_static_d838d526f4fcfb49ba380475cd114fb6
	mov	r2, [r1]
	mov	rax, r0
	rem	rax, 256
	jne	rax, 10, .LBB104_2
// %bb.1:
	mov	r0, mcasm_static_f02b92e3809c26e2af940db2cc0f8b5d
	mul	r0, 4
	add	r0, r2
	mov	r2, r0
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r0
	rem	r3, 4
	div	r3, 2
	div	r0, 4
	mov	r4, [r0]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	mov	r2, 0
	mov	r5, r4
	div	r5, r3
	rem	r5, 256
	sub	r2, r5
	mul	r2, r3
	add	r2, r4
	mov	[r0], r2
	inline data modify storage std:vm s1 set value {str: "", next: ""}
	inline tellraw @a {"storage": "std:vm", "nbt": "s1.str"}
	mov	[r1], 0
	ret
.LBB104_2:
	mov	r0, r2
add	r0, -2147483648
	jl	r0, -2147482625, .LBB104_4
// %bb.3:
	mov	r0, mcasm_static_f02b92e3809c26e2af940db2cc0f8b5d
	mul	r0, 4
	add	r0, r2
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, r0
	rem	r2, 4
	div	r0, 4
	mov	r3, [r0]
	div	r2, 2
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	mov	r1, r3
	div	r1, r2
	rem	r1, 256
	mov	r4, 0
	sub	r4, r1
	mul	r4, r2
	add	r4, r3
	mov	[r0], r4
	inline data modify storage std:vm s1 set value {str: "", next: ""}
	mov	r2, 0
	inline tellraw @a {"storage": "std:vm", "nbt": "s1.str"}
.LBB104_4:
	mov	r0, r2
add	r0, 1
	mov	r1, mcasm_static_d838d526f4fcfb49ba380475cd114fb6
	mov	r3, mcasm_static_f02b92e3809c26e2af940db2cc0f8b5d
	mul	r3, 4
	add	r3, r2
	mov	[r1], r0
	mov	r0, r3
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r1, r3
	rem	r1, 4
	div	r3, 4
	mov	r2, [r3]
	div	r1, 2
	mul	r1, 65535
add	r1, 1
	mul	r1, r0
	mov	r0, r2
	div	r0, r1
	rem	r0, 256
	mov	r4, rax
	sub	r4, r0
	mul	r4, r1
	add	r4, r2
	mov	[r3], r4
	ret
// -- End function
// -- Begin function puts
puts:                                   // @puts
// %bb.0:
	jz	r0, .LBB105_2
// %bb.1:
	call	__mc_str_begin_rt
	mov	rax, 1
	inline tellraw @a {"storage": "std:vm", "nbt": "s1.str"}
	ret
.LBB105_2:
	call	abort
// -- End function
// -- Begin function snprintf
snprintf:                               // @snprintf
// %bb.0:
sub	rsp, 6
	mov	[rsp+1], r3
	mov	[rsp+2], r4
	mov	[rsp+3], r5
	mov	[rsp+4], r6
	mov	[rsp+5], r7
	mov	r3, rsp
	mul	r3, 4
add	r3, 4
	mov	[rsp], r3
	mov	r3, [rsp]
	call	vsnprintf
add	rsp, 6
	ret
// -- End function
// -- Begin function sprintf
sprintf:                                // @sprintf
// %bb.0:
sub	rsp, 7
	mov	[rsp+1], r2
	mov	[rsp+2], r3
	mov	[rsp+3], r4
	mov	[rsp+4], r5
	mov	[rsp+5], r6
	mov	[rsp+6], r7
	mov	r2, rsp
	mul	r2, 4
add	r2, 4
	mov	[rsp], r2
	mov	r3, [rsp]
	mov	r2, r1
	mov	r1, -1
	call	vsnprintf
add	rsp, 7
	ret
// -- End function
// -- Begin function __stdout_linebuf_flush
__stdout_linebuf_flush:                 // @__stdout_linebuf_flush
// %bb.0:
	mov	r0, mcasm_static_d838d526f4fcfb49ba380475cd114fb6
	mov	r1, [r0]
	jz	r1, .LBB108_2
// %bb.1:
	mov	r2, mcasm_static_f02b92e3809c26e2af940db2cc0f8b5d
	mul	r2, 4
	add	r2, r1
	mov	r1, r2
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r3, r2
	rem	r3, 4
	div	r3, 2
	div	r2, 4
	mov	r4, [r2]
	mul	r3, 65535
add	r3, 1
	mul	r3, r1
	mov	r1, 0
	mov	r5, r4
	div	r5, r3
	rem	r5, 256
	sub	r1, r5
	mul	r1, r3
	add	r1, r4
	mov	[r2], r1
	inline data modify storage std:vm s1 set value {str: "", next: ""}
	inline tellraw @a {"storage": "std:vm", "nbt": "s1.str"}
	mov	[r0], 0
.LBB108_2:
	mov	rax, 0
	ret
// -- End function
// -- Begin function __stdout_linebuf_putc
__stdout_linebuf_putc:                  // @__stdout_linebuf_putc
// %bb.0:
	mov	r1, mcasm_static_d838d526f4fcfb49ba380475cd114fb6
	mov	r2, [r1]
	mov	rax, r0
	rem	rax, 256
	jne	rax, 10, .LBB109_2
// %bb.1:
	mov	r0, mcasm_static_f02b92e3809c26e2af940db2cc0f8b5d
	mul	r0, 4
	add	r0, r2
	mov	r2, r0
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r0
	rem	r3, 4
	div	r3, 2
	div	r0, 4
	mov	r4, [r0]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	mov	r2, 0
	mov	r5, r4
	div	r5, r3
	rem	r5, 256
	sub	r2, r5
	mul	r2, r3
	add	r2, r4
	mov	[r0], r2
	inline data modify storage std:vm s1 set value {str: "", next: ""}
	inline tellraw @a {"storage": "std:vm", "nbt": "s1.str"}
	mov	[r1], 0
	ret
.LBB109_2:
	mov	r0, r2
add	r0, -2147483648
	jl	r0, -2147482625, .LBB109_4
// %bb.3:
	mov	r0, mcasm_static_f02b92e3809c26e2af940db2cc0f8b5d
	mul	r0, 4
	add	r0, r2
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, r0
	rem	r2, 4
	div	r0, 4
	mov	r3, [r0]
	div	r2, 2
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	mov	r1, r3
	div	r1, r2
	rem	r1, 256
	mov	r4, 0
	sub	r4, r1
	mul	r4, r2
	add	r4, r3
	mov	[r0], r4
	inline data modify storage std:vm s1 set value {str: "", next: ""}
	mov	r2, 0
	inline tellraw @a {"storage": "std:vm", "nbt": "s1.str"}
.LBB109_4:
	mov	r0, r2
add	r0, 1
	mov	r1, mcasm_static_d838d526f4fcfb49ba380475cd114fb6
	mov	r3, mcasm_static_f02b92e3809c26e2af940db2cc0f8b5d
	mul	r3, 4
	add	r3, r2
	mov	[r1], r0
	mov	r0, r3
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r1, r3
	rem	r1, 4
	div	r3, 4
	mov	r2, [r3]
	div	r1, 2
	mul	r1, 65535
add	r1, 1
	mul	r1, r0
	mov	r0, r2
	div	r0, r1
	rem	r0, 256
	mov	r4, rax
	sub	r4, r0
	mul	r4, r1
	add	r4, r2
	mov	[r3], r4
	ret
// -- End function
// -- Begin function vsprintf
vsprintf:                               // @vsprintf
// %bb.0:
	mov	r3, r1
	mov	r1, -1
	mov	r4, r2
	mov	r2, r3
	mov	r3, r4
	jmp	vsnprintf
// -- End function
// -- Begin function abort
abort:                                  // @abort
// %bb.0:
	inline tellraw @a "[DataPack] Aborted! Program has crashed, run /reload to reset."
.LBB111_1:                              // =>This Inner Loop Header: Depth=1
	jmp	.LBB111_1
// -- End function
// -- Begin function atexit
atexit:                                 // @atexit
// %bb.0:
	mov	rax, 0
	ret
// -- End function
// -- Begin function abs
abs:                                    // @abs
// %bb.0:
	jl	r0, 0, .LBB113_1
// %bb.2:                               // %._crit_edge
	mov	rax, r0
	ret
.LBB113_1:
	mov	rax, 0
	sub	rax, r0
	ret
// -- End function
// -- Begin function strtol
strtol:                                 // @strtol
// %bb.0:
	mov	r3, r2
add	r3, -2147483648
	jg	r3, -2147483612, .LBB114_8
// %bb.1:
	je	r2, 1, .LBB114_8
// %bb.2:                               // %.preheader6.preheader
	mov	r4, r0
.LBB114_3:                              // %.preheader6
                                        // =>This Inner Loop Header: Depth=1
add	r4, 1
	mov	r3, r4
add	r3, -1
	mov	r6, r3
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r3
	rem	r7, 4
	div	r7, 2
	div	r3, 4
	mov	r5, [r3]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	div	r5, r7
	rem	r5, 256
	mov	r3, r5
add	r3, 2147483639
	jl	r3, -2147483643, .LBB114_3
// %bb.4:                               // %.preheader6
                                        //   in Loop: Header=BB114_3 Depth=1
	je	r5, 32, .LBB114_3
// %bb.5:                               // %.preheader6
	je	r5, 43, .LBB114_10
// %bb.6:                               // %.preheader6
	jne	r5, 45, .LBB114_12
// %bb.7:                               // %.loopexit8.loopexit
	mov	r3, 1
	jmp	.LBB114_11
.LBB114_8:
	mov	r2, mcasm_static_65f94e8333e398b8ab4c2eb8b4427db0
	mov	[r2], 22
	mov	rax, 0
	jz	r1, .LBB114_38
// %bb.9:
	div	r1, 4
	mov	[r1], r0
	ret
.LBB114_10:                             // %.loopexit8.loopexit1
	mov	r3, 0
.LBB114_11:                             // %.loopexit8
	mov	r6, r4
add	r6, 1
	mov	r7, r4
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r4
	rem	t0, 4
	div	t0, 2
	div	r4, 4
	mov	r5, [r4]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	div	r5, t0
	rem	r5, 256
	mov	r4, r6
	mov	r6, r5
	rem	r6, 256
	jne	r6, 48, .LBB114_18
.LBB114_14:
	mov	r5, r2
	rem	r5, 16
	mov	r6, r2
	div	r6, 32
	rem	r6, 2
	mul	r6, 32
	add	r6, r5
	jnz	r6, .LBB114_17
// %bb.15:
	mov	r5, r4
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r4
	rem	r6, 4
	div	r6, 2
	mov	r7, r4
	div	r7, 4
	mov	r7, [r7]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r7, r6
	rem	r7, 256
	mov	r5, r7
	rem	r5, 32
	div	r7, 64
	mul	r7, 64
	add	r7, r5
	rem	r7, 256
	jne	r7, 88, .LBB114_17
// %bb.16:
	mov	r0, r4
add	r0, 1
	mov	r2, r0
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r6, r0
	rem	r6, 4
	div	r6, 2
	div	r0, 4
	mov	r5, [r0]
	mul	r6, 65535
add	r6, 1
	mul	r6, r2
	div	r5, r6
	rem	r5, 256
	mov	t2, r4
add	t2, 2
	mov	r2, 16
	mov	r0, r4
	jmp	.LBB114_20
.LBB114_12:                             // %.loopexit7.loopexit
	mov	r3, 0
	mov	r6, r5
	rem	r6, 256
	je	r6, 48, .LBB114_14
.LBB114_18:
	inline execute if score r2 vm_regs matches 0 run scoreboard players set r2 vm_regs 10
	jmp	.LBB114_19
.LBB114_17:
	inline execute if score r2 vm_regs matches 0 run scoreboard players set r2 vm_regs 8
	mov	r5, 48
.LBB114_19:
	mov	t2, r4
.LBB114_20:
	rem	r5, 256
	mov	r6, r2
	mov	r4, r5
add	r4, -2147483648
add	r6, -2147483648
	jle	r4, -2147483591, .LBB114_22
// %bb.21:
add	r5, -1
	mov	r4, r5
	div	r4, 32
	rem	r4, 2
	mul	r4, 32
	sub	r5, r4
add	r5, -6
.LBB114_22:
	mov	r4, r3
add	r4, 2147483647
	mov	r7, r5
add	r7, 2147483600
	mov	rax, 0
	jge	r7, r6, .LBB114_32
// %bb.23:                              // %.preheader.preheader
	mov	r0, r4
	div	r0, 2
	mov	r7, r0
	div	r7, 1073741824
	mov	t0, r2
	div	t0, 1073741824
	mul	r7, -2147483648
	div	t0, 2
	sub	r0, r7
add	t0, 1
	mul	t0, r0
	div	t0, r2
	mul	t0, 2
	mov	r0, t0
	mul	r0, r2
	mov	r7, r4
	sub	r7, r0
add	r7, -2147483648
	inline execute store success score r7 vm_regs if score r7 vm_regs >= r6 vm_regs
	add	r7, t0
	mov	r0, r7
	mul	r0, r2
	mov	t0, r4
	sub	t0, r0
add	r5, -48
add	t2, -1
	mov	t1, r7
add	t1, -2147483648
add	t0, -2147483648
	mov	r0, t2
	jmp	.LBB114_24
.LBB114_31:                             //   in Loop: Header=BB114_24 Depth=1
	mov	r5, t2
add	t2, 2147483600
add	r5, -48
	jge	t2, r6, .LBB114_32
.LBB114_24:                             // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	t2, rax
add	t2, -2147483648
	jg	t2, t1, .LBB114_27
// %bb.25:                              //   in Loop: Header=BB114_24 Depth=1
	mov	t2, r5
add	t2, -2147483648
	jle	t2, t0, .LBB114_28
// %bb.26:                              //   in Loop: Header=BB114_24 Depth=1
	jne	rax, r7, .LBB114_28
.LBB114_27:                             //   in Loop: Header=BB114_24 Depth=1
	mov	r5, r3
	div	r5, 2
	rem	r5, 2
	mul	r5, 2
	sub	r3, r5
add	r3, 2
	jmp	.LBB114_29
.LBB114_28:                             //   in Loop: Header=BB114_24 Depth=1
	mul	rax, r2
	add	rax, r5
.LBB114_29:                             //   in Loop: Header=BB114_24 Depth=1
add	r0, 1
	mov	r5, r0
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	t3, r0
	rem	t3, 4
	div	t3, 2
	mov	t2, r0
	div	t2, 4
	mov	t2, [t2]
	mul	t3, 65535
add	t3, 1
	mul	t3, r5
	div	t2, t3
	rem	t2, 256
	mov	r5, t2
add	r5, -2147483648
	jle	r5, -2147483591, .LBB114_31
// %bb.30:                              //   in Loop: Header=BB114_24 Depth=1
add	t2, -1
	mov	r5, t2
	div	r5, 32
	rem	r5, 2
	mul	r5, 32
	sub	t2, r5
add	t2, -6
	jmp	.LBB114_31
.LBB114_32:                             // %.loopexit
	jz	r1, .LBB114_34
// %bb.33:
	div	r1, 4
	mov	[r1], r0
.LBB114_34:
	mov	r0, r3
	rem	r3, 2
	rem	r0, 256
	jz	r3, .LBB114_36
// %bb.35:
	mov	r1, 0
	sub	r1, rax
	mov	rax, r1
.LBB114_36:
	div	r0, 2
	rem	r0, 2
	mul	r0, 2
	jz	r0, .LBB114_38
// %bb.37:
	mov	r0, mcasm_static_65f94e8333e398b8ab4c2eb8b4427db0
	mov	[r0], 34
	mov	rax, r4
.LBB114_38:
	ret
// -- End function
// -- Begin function atoi
atoi:                                   // @atoi
// %bb.0:
	mov	r1, 0
	mov	r2, 10
	jmp	strtol
// -- End function
// -- Begin function atol
atol:                                   // @atol
// %bb.0:
	mov	r1, 0
	mov	r2, 10
	jmp	strtol
// -- End function
// -- Begin function atoll
atoll:                                  // @atoll
// %bb.0:
	mov	r1, 0
	mov	r2, 10
	jmp	strtoll
// -- End function
// -- Begin function div
div:                                    // @div
// %bb.0:
	mov	r3, r1
	rem	r3, r2
	mov	r4, 0
	sub	r4, r3
	mov	r3, r1
	div	r3, r2
	div	r4, r2
	mov	r5, r3
	div	r5, 1073741824
	div	r5, 2
	mul	r5, r4
	add	r5, r3
	mov	r3, r0
	div	r3, 4
	mov	[r3], r5
	mul	r5, r2
	sub	r1, r5
add	r0, 4
	div	r0, 4
	mov	[r0], r1
	ret
// -- End function
// -- Begin function ldiv
ldiv:                                   // @ldiv
// %bb.0:
	mov	r3, r1
	rem	r3, r2
	mov	r4, 0
	sub	r4, r3
	mov	r3, r1
	div	r3, r2
	div	r4, r2
	mov	r5, r3
	div	r5, 1073741824
	div	r5, 2
	mul	r5, r4
	add	r5, r3
	mov	r3, r0
	div	r3, 4
	mov	[r3], r5
	mul	r5, r2
	sub	r1, r5
add	r0, 4
	div	r0, 4
	mov	[r0], r1
	ret
// -- End function
// -- Begin function lldiv
lldiv:                                  // @lldiv
// %bb.0:
sub	rsp, 5
	mov	[rsp+4], x0                     // 4-byte Spill
	mov	[rsp+3], x1                     // 4-byte Spill
	mov	[rsp+2], x2                     // 4-byte Spill
	mov	[rsp+1], x3                     // 4-byte Spill
	mov	[rsp], x4                       // 4-byte Spill
	mov	x4, r4
	mov	x3, r3
	mov	x0, r2
	mov	x2, r1
	mov	x1, r0
	mov	r0, r1
	mov	r1, r2
	mov	r2, r3
	mov	r3, r4
	call	__divdi3
	mov	r0, x1
	div	r0, 4
	mov	[r0], rax
	mov	r0, x1
add	r0, 4
	div	r0, 4
	mov	r1, rax
	div	r1, 65536
	rem	r1, 65536
	mov	r2, x3
	rem	r2, 65536
	mov	r3, r1
	mul	r3, r2
	mov	r4, rax
	rem	r4, 65536
	mul	r2, r4
	div	r2, 65536
	rem	r2, 65536
	add	r2, r3
	mov	[r0], t0
	mov	r0, r2
	div	r0, 65536
	rem	r0, 65536
	rem	r2, 65536
	mov	r3, x3
	div	r3, 65536
	rem	r3, 65536
	mul	r4, r3
	add	r4, r2
	div	r4, 65536
	rem	r4, 65536
	add	r4, r0
	mul	r3, r1
	add	r3, r4
	mul	x4, rax
	add	x4, r3
	mul	t0, x3
	add	t0, x4
	mul	rax, x3
	sub	x0, t0
	mov	r0, x2
	sub	x2, rax
add	rax, -2147483648
add	r0, -2147483648
	inline execute store success score r0 vm_regs if score r0 vm_regs < rax vm_regs
	sub	x0, r0
	mov	r0, x1
add	r0, 8
	div	r0, 4
	mov	[r0], x2
add	x1, 12
	div	x1, 4
	mov	[x1], x0
	mov	x4, [rsp]                       // 4-byte Reload
	mov	x3, [rsp+1]                     // 4-byte Reload
	mov	x2, [rsp+2]                     // 4-byte Reload
	mov	x1, [rsp+3]                     // 4-byte Reload
	mov	x0, [rsp+4]                     // 4-byte Reload
add	rsp, 5
	ret
// -- End function
// -- Begin function __errno_location
__errno_location:                       // @__errno_location
// %bb.0:
	mov	rax, mcasm_static_65f94e8333e398b8ab4c2eb8b4427db0
	mul	rax, 4
	ret
// -- End function
// -- Begin function ryu_dyadic256_quick_mul
ryu_dyadic256_quick_mul:                // @ryu_dyadic256_quick_mul
// %bb.0:
sub	rsp, 43
	mov	[rsp+42], x0                    // 4-byte Spill
	mov	[rsp+41], x1                    // 4-byte Spill
	mov	[rsp+40], x2                    // 4-byte Spill
	mov	[rsp+39], x3                    // 4-byte Spill
	mov	[rsp+38], x4                    // 4-byte Spill
	mov	[rsp+37], x5                    // 4-byte Spill
	mov	[rsp+36], x6                    // 4-byte Spill
	mov	[rsp+35], x7                    // 4-byte Spill
	mov	[rsp+34], x8                    // 4-byte Spill
	mov	[rsp+33], x9                    // 4-byte Spill
	mov	[rsp+32], x10                   // 4-byte Spill
	mov	[rsp+31], x11                   // 4-byte Spill
	mov	[rsp+30], x12                   // 4-byte Spill
	mov	[rsp+29], x13                   // 4-byte Spill
	mov	[rsp+28], x14                   // 4-byte Spill
	mov	[rsp+27], x15                   // 4-byte Spill
	mov	[rsp+11], r2                    // 4-byte Spill
	mov	r3, r1
add	r3, 4
	mov	t1, r2
	mov	x13, r2
	mov	rax, r2
	mov	r7, r2
	mov	r4, r2
add	r4, 20
	div	r4, 4
	mov	x5, [r4]
	mov	r4, r2
add	r4, 24
	div	r4, 4
	mov	x4, [r4]
	mov	r4, r2
add	r4, 28
	div	r4, 4
	mov	x1, [r4]
add	r2, 32
	div	r2, 4
	mov	t3, [r2]
	mov	r2, r1
add	r2, 16
	div	r2, 4
	mov	t0, [r2]
	div	r3, 4
	mov	r2, [r3]
	mov	r3, r1
add	r3, 8
	div	r3, 4
	mov	r5, t0
	div	r5, 65536
	rem	r5, 65536
	mov	r6, x4
	rem	r6, 65536
	mov	r4, r5
	mov	x10, r5
	mov	t2, t0
	mov	x9, t0
	rem	t2, 65536
	mul	r4, r6
	mov	r5, t2
	mov	x11, t2
	mul	r5, r6
	mov	x8, r6
	div	r5, 65536
	rem	r5, 65536
	add	r5, r4
	mov	r6, [r3]
	mov	r3, r5
	div	r3, 65536
	rem	r3, 65536
	rem	r5, 65536
	mov	r4, x4
	div	r4, 65536
	rem	r4, 65536
	mov	t4, t2
	mul	t4, r4
	mov	x7, r4
	add	t4, r5
	div	t4, 65536
	rem	t4, 65536
	add	t4, r3
	mov	r5, x10
	mul	r5, r4
	mov	t0, r6
	div	t0, 65536
	rem	t0, 65536
	mov	x0, t3
	mov	t6, r6
	mul	t6, t3
	mov	t2, r2
	mov	t5, r2
	mov	r4, r2
	mov	[rsp+17], t3                    // 4-byte Spill
	mul	r2, t3
	mov	x2, t3
	rem	x2, 65536
	mov	t3, t0
	mov	r3, r6
	rem	r3, 65536
	mul	t3, x2
	mov	t7, r3
	mul	t7, x2
	mov	x6, x2
	div	t7, 65536
	rem	t7, 65536
	add	t7, t3
	add	r5, t4
	mov	t3, t7
	div	t3, 65536
	rem	t3, 65536
	rem	t7, 65536
	div	x0, 65536
	rem	x0, 65536
	mov	t4, r3
	mul	t4, x0
	mov	x2, x0
	add	t4, t7
	div	t4, 65536
	rem	t4, 65536
	mov	x3, x1
	mul	r6, x1
	mov	x12, x1
	mov	[rsp+15], x1                    // 4-byte Spill
	div	t2, 65536
	rem	t2, 65536
	rem	x1, 65536
	mov	t7, t2
	rem	t5, 65536
	mul	t7, x1
	mov	x0, t5
	mul	x0, x1
	mov	[rsp+26], x1                    // 4-byte Spill
	div	x0, 65536
	rem	x0, 65536
	add	x0, t7
	add	t4, t3
	mov	t3, x0
	div	t3, 65536
	rem	t3, 65536
	rem	x0, 65536
	div	x3, 65536
	rem	x3, 65536
	mov	t7, t5
	mul	t7, x3
	add	t7, x0
	div	t7, 65536
	rem	t7, 65536
	add	t7, t3
	mov	t3, t0
	mul	t3, x1
	mov	x0, r3
	mul	x0, x1
	div	x0, 65536
	rem	x0, 65536
	add	x0, t3
	mov	x1, t2
	mul	x1, x3
	add	x1, t7
	mov	t3, x0
	rem	x0, 65536
	mul	r3, x3
	mov	[rsp+25], x3                    // 4-byte Spill
	add	r3, x0
	mov	t7, r1
add	t7, 12
	div	t7, 4
	mov	x0, [t7]
	div	t3, 65536
	rem	t3, 65536
	div	r3, 65536
	rem	r3, 65536
	add	r3, t3
	mov	t3, t0
	mul	t3, x2
	mul	t0, x3
	add	t0, r3
	add	r6, x1
add	x1, -2147483648
	add	r2, r6
	mov	r3, r6
add	r3, -2147483648
	inline execute store success score t7 vm_regs if score r3 vm_regs < x1 vm_regs
	add	t7, t0
	add	t3, t4
	mov	t4, t7
	mov	r6, t2
	mov	[rsp+20], x6                    // 4-byte Spill
	mul	r6, x6
	mov	t0, t5
	mul	t0, x6
	div	t0, 65536
	rem	t0, 65536
	add	t0, r6
	add	t7, t6
	mov	r6, t0
	div	r6, 65536
	rem	r6, 65536
	rem	t0, 65536
	mov	[rsp+19], x2                    // 4-byte Spill
	mul	t5, x2
	add	t5, t0
	div	t5, 65536
	rem	t5, 65536
	add	t5, r6
	mul	t2, x2
	add	t2, t5
	mov	r6, r2
add	r6, -2147483648
	inline execute store success score r3 vm_regs if score r6 vm_regs < r3 vm_regs
	add	r3, t2
	mov	t5, x5
	mov	x14, x0
	div	x14, 65536
	rem	x14, 65536
	rem	t5, 65536
	mov	t0, x14
	mov	x6, x0
	mov	x2, x0
	rem	x6, 65536
	mul	t0, t5
	mov	t6, x6
	mul	t6, t5
	div	t6, 65536
	rem	t6, 65536
	add	t6, t0
add	t4, -2147483648
	add	r3, t7
	mov	t0, t7
add	t0, -2147483648
	inline execute store success score t2 vm_regs if score t0 vm_regs < t4 vm_regs
	add	t2, t3
	mov	t3, t6
	rem	t6, 65536
	mov	t7, x5
	div	t7, 65536
	rem	t7, 65536
	mov	t4, x6
	mul	t4, t7
	mov	x1, t7
	mov	[rsp+22], t7                    // 4-byte Spill
	add	t4, t6
	div	t3, 65536
	rem	t3, 65536
	div	t4, 65536
	rem	t4, 65536
	add	t4, t3
	mov	x0, x10
	mov	[rsp+7], x10                    // 4-byte Spill
	mov	t3, x10
	mov	[rsp+12], t5                    // 4-byte Spill
	mul	t3, t5
	mov	t7, x11
	mov	[rsp+8], x11                    // 4-byte Spill
	mov	t6, x11
	mul	t6, t5
	div	t6, 65536
	rem	t6, 65536
	add	t6, t3
	mov	t3, x14
	mul	t3, x1
	add	t3, t4
	mov	t4, t6
	rem	t6, 65536
	mul	t7, x1
	add	t7, t6
	div	t4, 65536
	rem	t4, 65536
	div	t7, 65536
	rem	t7, 65536
	add	t7, t4
	mul	x0, x1
	add	x0, t7
	mov	[rsp+6], x9                     // 4-byte Spill
	mov	t6, x9
	mul	t6, x5
	mov	[rsp+16], x5                    // 4-byte Spill
	add	t6, t3
add	t3, -2147483648
	mov	x3, x2
	mov	[rsp+4], x2                     // 4-byte Spill
	mov	t4, x2
	mov	[rsp+21], x4                    // 4-byte Spill
	mul	t4, x4
	add	t4, t6
add	t6, -2147483648
	inline execute store success score t3 vm_regs if score t6 vm_regs < t3 vm_regs
	add	t3, x0
	mov	x0, x9
	mul	x0, x4
	mov	t7, t3
	add	t3, x0
	mov	x0, x14
	mov	[rsp+18], x8                    // 4-byte Spill
	mul	x0, x8
	mov	x2, x6
	mul	x2, x8
	div	x2, 65536
	rem	x2, 65536
	add	x2, x0
	mov	x1, t3
	add	t3, r3
	mov	x0, r3
add	x0, -2147483648
	inline execute store success score t0 vm_regs if score x0 vm_regs < t0 vm_regs
	add	t0, t2
	mov	r3, x2
	rem	x2, 65536
	mov	t2, x6
	mov	[rsp+23], x7                    // 4-byte Spill
	mul	t2, x7
	add	t2, x2
	div	r3, 65536
	rem	r3, 65536
	div	t2, 65536
	rem	t2, 65536
	add	t2, r3
	mul	r4, x12
	mul	x3, x5
	mov	r3, x14
	mul	r3, x7
	add	x3, r4
	add	r3, t2
	mov	t2, x3
add	t2, -2147483648
add	r4, -2147483648
	inline execute store success score r4 vm_regs if score t2 vm_regs < r4 vm_regs
	mov	x5, r2
	add	x5, r4
	add	x5, t4
add	t4, -2147483648
	inline execute store success score t2 vm_regs if score t4 vm_regs < t6 vm_regs
	add	t2, r3
add	t7, -2147483648
add	x1, -2147483648
	inline execute store success score r3 vm_regs if score x1 vm_regs < t7 vm_regs
	add	r3, r5
	mov	r5, t3
	add	t3, t2
	add	r3, t0
add	r5, -2147483648
	inline execute store success score t2 vm_regs if score r5 vm_regs < x1 vm_regs
	add	t2, r3
	mov	r3, t3
add	r3, -2147483648
	inline execute store success score x7 vm_regs if score r3 vm_regs < r5 vm_regs
	add	x7, t2
	mov	r5, t0
add	r5, -2147483648
	mov	t2, x7
add	t2, -2147483648
	inline execute store success score t4 vm_regs if score t2 vm_regs < r5 vm_regs
	inline execute store success score r5 vm_regs if score r3 vm_regs < x0 vm_regs
	inline execute if score x7 vm_regs = t0 vm_regs run scoreboard players operation t4 vm_regs = r5 vm_regs
	mov	[rsp+5], t4                     // 4-byte Spill
	mov	r5, x5
add	r5, -2147483648
	inline execute store success score x4 vm_regs if score r5 vm_regs < r6 vm_regs
	inline execute if score x5 vm_regs = r2 vm_regs run scoreboard players operation x4 vm_regs = r4 vm_regs
	add	x4, t3
add	rax, 12
	div	rax, 4
	mov	t3, [rax]
	mov	r2, r1
add	r2, 20
	div	r2, 4
	mov	t0, [r2]
	mov	r4, x4
add	r4, -2147483648
	inline execute store success score r5 vm_regs if score r4 vm_regs < r3 vm_regs
	add	x7, r5
	mov	r2, x7
add	r2, -2147483648
	inline execute store success score t6 vm_regs if score r2 vm_regs < t2 vm_regs
	mov	r6, t3
	rem	r6, 65536
	mov	t5, t0
	div	t5, 65536
	rem	t5, 65536
	mov	x10, t0
	mov	t4, t0
	rem	x10, 65536
	mov	t0, t5
	mul	t0, r6
	mov	t2, x10
	mul	t2, r6
	div	t2, 65536
	rem	t2, 65536
	add	t2, t0
	inline execute if score r4 vm_regs >= r3 vm_regs run scoreboard players operation t6 vm_regs = r5 vm_regs
	mov	[rsp+2], t6                     // 4-byte Spill
	mov	r4, t2
	rem	t2, 65536
	mov	t6, t3
	div	t6, 65536
	rem	t6, 65536
	mov	r3, x10
	mul	r3, t6
	add	r3, t2
	div	r4, 65536
	rem	r4, 65536
	div	r3, 65536
	rem	r3, 65536
	add	r3, r4
	mov	x8, t5
	mul	x8, t6
	mov	r4, t4
	mov	r5, t4
	mov	[rsp+3], t4                     // 4-byte Spill
	mul	r4, t3
	mov	[rsp+9], t3                     // 4-byte Spill
	add	x3, r4
	add	x8, r3
	mov	r3, x3
add	r3, -2147483648
add	r4, -2147483648
	inline execute store success score r3 vm_regs if score r3 vm_regs < r4 vm_regs
add	t1, 4
	div	t1, 4
	mov	x1, [t1]
add	r7, 16
	div	r7, 4
	mov	r4, r1
add	r4, 24
	div	r4, 4
	mov	t4, [r4]
	mov	x0, [r7]
	mov	r4, r1
add	r4, 28
	div	r4, 4
	mov	t0, [r4]
	mov	t1, t4
	mul	t1, t3
	add	t1, x8
	mul	r5, x0
	add	r5, t1
	add	x5, r5
	add	x5, r3
	mov	r7, r5
add	r7, -2147483648
	mov	r4, x5
add	r4, -2147483648
	inline execute store success score r4 vm_regs if score r4 vm_regs < r7 vm_regs
	inline execute if score x5 vm_regs = r5 vm_regs run scoreboard players operation r4 vm_regs = r3 vm_regs
	mov	r5, x1
	rem	r5, 65536
	mov	r3, t0
	div	t0, 65536
	rem	t0, 65536
	mov	t2, r3
	mov	x12, r3
	rem	t2, 65536
	mov	r3, t0
	mov	r2, t0
	mul	r3, r5
	mov	t3, t2
	mov	t7, t2
	mov	[rsp+24], t2                    // 4-byte Spill
	mul	t3, r5
	div	t3, 65536
	rem	t3, 65536
	add	t3, r3
	mov	t2, t4
	div	t2, 65536
	rem	t2, 65536
	mov	x2, t4
	rem	x2, 65536
	mov	r3, t2
	mul	r3, r6
	mov	x11, x2
	mul	x11, r6
	div	x11, 65536
	rem	x11, 65536
	add	x11, r3
	mov	r3, t3
	rem	t3, 65536
	mov	t0, x1
	div	t0, 65536
	rem	t0, 65536
	mul	t7, t0
	add	t7, t3
	div	r3, 65536
	rem	r3, 65536
	div	t7, 65536
	rem	t7, 65536
	add	t7, r3
	mov	rax, r2
	mul	rax, t0
	add	rax, t7
	mov	r3, x5
	div	r3, 1073741824
	div	r3, 2
	mul	r3, -2147483648
	mov	t3, x5
	sub	t3, r3
	mov	x9, -1
	sub	x9, x5
	add	t3, t3
	sub	x5, t3
add	x13, 8
	div	x13, 4
	mov	t3, [x13]
	mov	[rsp+10], r1                    // 4-byte Spill
add	r1, 32
	div	r1, 4
	mov	x13, [r1]
	mov	x15, x7
	mov	r3, x3
	div	r3, 1073741824
	div	r3, 2
	mul	r3, -2147483648
	mov	t7, x3
	sub	t7, r3
	add	t7, t7
	sub	x3, t7
	mov	t7, x13
	mov	r3, x13
	mul	r3, t3
	mov	x13, x12
	mov	[rsp+14], x12                   // 4-byte Spill
	mov	x7, x12
	mul	x7, x1
	mul	x1, t7
	mov	r1, t7
	add	x1, rax
	mov	t7, t3
	mov	x12, t3
	mul	t3, x13
	add	t3, x1
add	x3, 2147483647
add	x7, -2147483648
	inline execute store success score x7 vm_regs if score x7 vm_regs > x3 vm_regs
	mov	x13, t3
add	x13, -2147483648
add	x5, 2147483647
	inline execute store success score x3 vm_regs if score x13 vm_regs > x5 vm_regs
	inline execute if score t3 vm_regs = x9 vm_regs run scoreboard players operation x3 vm_regs = x7 vm_regs
	mov	t3, x11
	rem	x11, 65536
	mov	x5, x2
	mul	x5, t6
	add	x5, x11
	div	t3, 65536
	rem	t3, 65536
	div	x5, 65536
	rem	x5, 65536
	add	x5, t3
	mov	t3, t2
	mul	t3, t6
	add	t3, x5
add	x8, -2147483648
	mov	x5, t1
add	x5, -2147483648
	inline execute store success score x8 vm_regs if score x5 vm_regs < x8 vm_regs
	add	x8, t3
	mov	x7, x0
	rem	x7, 65536
	mov	t1, t5
	mul	t1, x7
	mov	t3, x10
	mul	t3, x7
	div	t3, 65536
	rem	t3, 65536
	add	t3, t1
	mov	t1, x0
	mov	[rsp+1], x0                     // 4-byte Spill
	div	t1, 65536
	rem	t1, 65536
	mov	x9, t3
	rem	t3, 65536
	mov	x11, x10
	mul	x11, t1
	add	x11, t3
	div	x9, 65536
	rem	x9, 65536
	div	x11, 65536
	rem	x11, 65536
	add	x11, x9
	mov	t3, t5
	mul	t3, t1
	add	t3, x11
	inline execute store success score r7 vm_regs if score r7 vm_regs < x5 vm_regs
	mov	x5, t4
	mul	x5, x0
	mov	x9, x8
	add	x8, x5
	add	r7, t3
	mov	t3, x8
	add	x8, r7
	mov	r7, t2
	mul	r7, x7
	mov	x5, x2
	mul	x5, x7
	div	x5, 65536
	rem	x5, 65536
	add	x5, r7
	mov	r7, x8
	add	x8, x4
	mov	x4, x5
	rem	x5, 65536
	mov	x11, x2
	mul	x11, t1
	add	x11, x5
	div	x4, 65536
	rem	x4, 65536
	div	x11, 65536
	rem	x11, 65536
	add	x11, x4
	mov	x4, t2
	mul	x4, t1
	add	x4, x11
add	x9, -2147483648
add	t3, -2147483648
	inline execute store success score x5 vm_regs if score t3 vm_regs < x9 vm_regs
	add	x5, x4
add	r7, -2147483648
	inline execute store success score t3 vm_regs if score r7 vm_regs < t3 vm_regs
	add	t3, x5
	add	x15, t3
	mov	x9, x8
add	x9, -2147483648
	inline execute store success score x4 vm_regs if score x9 vm_regs < r7 vm_regs
	add	x15, x4
	mov	r7, t3
add	r7, -2147483648
	mov	x11, x15
add	x11, -2147483648
	inline execute store success score r7 vm_regs if score x11 vm_regs < r7 vm_regs
	inline execute if score x15 vm_regs = t3 vm_regs run scoreboard players operation r7 vm_regs = x4 vm_regs
	mov	x0, r1
	mov	[rsp+13], r1                    // 4-byte Spill
	mov	x4, r1
	div	x4, 65536
	rem	x4, 65536
	rem	t7, 65536
	rem	x0, 65536
	mov	t3, x4
	mul	t3, t7
	mov	x5, x0
	mul	x5, t7
	div	x5, 65536
	rem	x5, 65536
	add	x5, t3
	add	r4, x8
	mov	t3, x5
	rem	x5, 65536
	div	x12, 65536
	rem	x12, 65536
	mov	x8, x0
	mul	x8, x12
	add	x8, x5
	div	t3, 65536
	rem	t3, 65536
	div	x8, 65536
	rem	x8, 65536
	add	x8, t3
	mov	t3, x4
	mul	t3, r5
	mul	r5, x0
	div	r5, 65536
	rem	r5, 65536
	add	r5, t3
	mov	t3, x4
	mul	t3, x12
	add	t3, x8
	mov	x5, r5
	rem	r5, 65536
	mov	x8, x0
	mul	x8, t0
	add	x8, r5
	div	x5, 65536
	rem	x5, 65536
	div	x8, 65536
	rem	x8, 65536
	add	x8, x5
	mul	t0, x4
	add	t0, x8
	mov	[rsp], r2                       // 4-byte Spill
	mov	r5, r2
	mul	r5, t7
	mov	r1, [rsp+24]                    // 4-byte Reload
	mul	t7, r1
	div	t7, 65536
	rem	t7, 65536
	add	t7, r5
add	rax, -2147483648
add	x1, -2147483648
	inline execute store success score r5 vm_regs if score x1 vm_regs < rax vm_regs
	add	r5, t0
	mov	t0, t7
	rem	t7, 65536
	mov	rax, r1
	mul	rax, x12
	add	rax, t7
	div	t0, 65536
	rem	t0, 65536
	div	rax, 65536
	rem	rax, 65536
	add	rax, t0
	mul	x12, r2
	add	x12, rax
	inline execute store success score t0 vm_regs if score x13 vm_regs < x1 vm_regs
	mov	t7, r5
	add	r5, r3
	add	t0, x12
	mov	r3, r5
	add	r5, t0
add	t7, -2147483648
add	r3, -2147483648
	inline execute store success score t0 vm_regs if score r3 vm_regs < t7 vm_regs
	add	t0, t3
	mov	t3, r5
	add	r5, r4
	mov	t7, r4
add	t7, -2147483648
	inline execute store success score rax vm_regs if score t7 vm_regs < x9 vm_regs
	mov	r2, x15
	add	r2, rax
add	t3, -2147483648
	inline execute store success score r3 vm_regs if score t3 vm_regs < r3 vm_regs
	add	r3, t0
	mov	t0, r2
	add	r2, r3
	mov	x1, r5
add	x1, -2147483648
	inline execute store success score t3 vm_regs if score x1 vm_regs < t3 vm_regs
	add	r2, t3
	mov	r4, r3
add	r4, -2147483648
	mov	x5, r2
add	x5, -2147483648
	inline execute store success score r4 vm_regs if score x5 vm_regs < r4 vm_regs
	inline execute if score r2 vm_regs = r3 vm_regs run scoreboard players operation r4 vm_regs = t3 vm_regs
	add	x3, r5
add	t0, -2147483648
	inline execute store success score r5 vm_regs if score t0 vm_regs < x11 vm_regs
	mov	r3, x3
add	r3, -2147483648
	inline execute store success score t3 vm_regs if score r3 vm_regs < x1 vm_regs
	add	r2, t3
	inline execute if score t7 vm_regs >= x9 vm_regs run scoreboard players operation r5 vm_regs = rax vm_regs
	mov	t0, r2
add	t0, -2147483648
	inline execute store success score t0 vm_regs if score t0 vm_regs < x5 vm_regs
	mov	t7, x14
	mov	x11, [rsp+26]                   // 4-byte Reload
	mul	t7, x11
	mov	rax, x6
	mul	rax, x11
	div	rax, 65536
	rem	rax, 65536
	add	rax, t7
	inline execute if score r3 vm_regs >= x1 vm_regs run scoreboard players operation t0 vm_regs = t3 vm_regs
	mov	r3, rax
	rem	rax, 65536
	mov	t3, x6
	mov	r1, [rsp+25]                    // 4-byte Reload
	mul	t3, r1
	add	t3, rax
	div	r3, 65536
	rem	r3, 65536
	div	t3, 65536
	rem	t3, 65536
	add	t3, r3
	mov	rax, x14
	mul	rax, r1
	add	rax, t3
	mov	t7, [rsp+4]                     // 4-byte Reload
	mov	r3, t7
	mov	t3, [rsp+15]                    // 4-byte Reload
	mul	r3, t3
	mov	x9, [rsp+17]                    // 4-byte Reload
	mul	t7, x9
	mov	x1, t7
	mov	r1, [rsp+6]                     // 4-byte Reload
	mov	t7, r1
	mul	t7, t3
	add	t7, rax
	add	x3, r3
	mov	t3, t7
	add	t7, x1
	mov	x1, x3
add	x1, -2147483648
add	r3, -2147483648
	inline execute store success score x1 vm_regs if score x1 vm_regs < r3 vm_regs
	add	r2, t7
	add	r2, x1
	mov	x5, t7
add	x5, -2147483648
	mov	r3, r2
add	r3, -2147483648
	inline execute store success score r3 vm_regs if score r3 vm_regs < x5 vm_regs
	inline execute if score r2 vm_regs = t7 vm_regs run scoreboard players operation r3 vm_regs = x1 vm_regs
	mov	t7, [rsp+5]                     // 4-byte Reload
	mov	x1, [rsp+2]                     // 4-byte Reload
	add	t7, x1
add	x1, -2147483648
	add	r7, t7
add	t7, -2147483648
	inline execute store success score x1 vm_regs if score t7 vm_regs < x1 vm_regs
	add	r5, r7
add	r7, -2147483648
	inline execute store success score t7 vm_regs if score r7 vm_regs < t7 vm_regs
	add	t7, x1
	mov	x1, x14
	mov	x15, [rsp+20]                   // 4-byte Reload
	mul	x1, x15
	mov	x8, x6
	mul	x8, x15
	div	x8, 65536
	rem	x8, 65536
	add	x8, x1
	add	r4, r5
	mov	x1, r5
add	x1, -2147483648
	inline execute store success score r7 vm_regs if score x1 vm_regs < r7 vm_regs
	add	r7, t7
	mov	r5, x8
	rem	x8, 65536
	mov	x13, [rsp+19]                   // 4-byte Reload
	mul	x6, x13
	add	x6, x8
	div	r5, 65536
	rem	r5, 65536
	div	x6, 65536
	rem	x6, 65536
	add	x6, r5
	mov	x12, [rsp+7]                    // 4-byte Reload
	mov	r5, x12
	mul	r5, x11
	mov	x8, [rsp+8]                     // 4-byte Reload
	mov	t7, x8
	mul	t7, x11
	div	t7, 65536
	rem	t7, 65536
	add	t7, r5
	mul	x14, x13
	add	x14, x6
	mov	r5, t7
	rem	t7, 65536
	mov	x6, x8
	mov	x11, x8
	mov	x8, [rsp+25]                    // 4-byte Reload
	mul	x6, x8
	add	x6, t7
	div	r5, 65536
	rem	r5, 65536
	div	x6, 65536
	rem	x6, 65536
	add	x6, r5
	mov	t7, x12
	mul	t7, x8
	add	t7, x6
add	rax, -2147483648
add	t3, -2147483648
	inline execute store success score r5 vm_regs if score t3 vm_regs < rax vm_regs
	add	r5, t7
	inline execute store success score t3 vm_regs if score x5 vm_regs < t3 vm_regs
	mul	r1, x9
	mov	t7, r5
	add	r5, r1
	add	t3, x14
	mov	rax, r5
	add	r5, t3
	add	t0, r4
add	r4, -2147483648
	inline execute store success score t3 vm_regs if score r4 vm_regs < x1 vm_regs
	add	t3, r7
	mov	r7, r5
	add	r5, t0
add	t0, -2147483648
	inline execute store success score x14 vm_regs if score t0 vm_regs < r4 vm_regs
	mov	r4, x12
	mul	r4, x15
	mov	x1, x11
	mov	t0, x11
	mul	t0, x15
	div	t0, 65536
	rem	t0, 65536
	add	t0, r4
	add	x14, t3
	mov	r4, t0
	rem	t0, 65536
	mul	x1, x13
	add	x1, t0
	div	r4, 65536
	rem	r4, 65536
	div	x1, 65536
	rem	x1, 65536
	add	x1, r4
	mov	r4, x12
	mul	r4, x13
	add	r4, x1
	mov	t0, r4
add	t7, -2147483648
add	rax, -2147483648
	inline execute store success score r4 vm_regs if score rax vm_regs < t7 vm_regs
	add	r4, t0
add	r7, -2147483648
	inline execute store success score t0 vm_regs if score r7 vm_regs < rax vm_regs
	add	t0, r4
	mov	t3, r5
	add	r5, r3
	add	x14, t0
add	t3, -2147483648
	inline execute store success score r3 vm_regs if score t3 vm_regs < r7 vm_regs
	add	x14, r3
	mov	r4, t0
add	r4, -2147483648
	mov	r7, x14
add	r7, -2147483648
	inline execute store success score r4 vm_regs if score r7 vm_regs < r4 vm_regs
	inline execute if score x14 vm_regs = t0 vm_regs run scoreboard players operation r4 vm_regs = r3 vm_regs
	mov	r3, r5
add	r3, -2147483648
	inline execute store success score t0 vm_regs if score r3 vm_regs < t3 vm_regs
	add	x14, t0
	mov	x13, r0
	mov	t7, x14
add	t7, -2147483648
	inline execute store success score r0 vm_regs if score t7 vm_regs < r7 vm_regs
	mov	r7, t5
	mov	x5, [rsp+12]                    // 4-byte Reload
	mul	r7, x5
	mov	t7, x10
	mul	t7, x5
	div	t7, 65536
	rem	t7, 65536
	add	t7, r7
	inline execute if score r3 vm_regs >= t3 vm_regs run scoreboard players operation r0 vm_regs = t0 vm_regs
	mov	[rsp+8], r0                     // 4-byte Spill
	mov	r3, t7
	rem	t7, 65536
	mov	r7, x10
	mov	x8, [rsp+22]                    // 4-byte Reload
	mul	r7, x8
	add	r7, t7
	div	r3, 65536
	rem	r3, 65536
	div	r7, 65536
	rem	r7, 65536
	add	r7, r3
	mov	r3, t5
	mul	r3, x8
	add	r3, r7
	mov	t0, t5
	mov	x11, [rsp+18]                   // 4-byte Reload
	mul	t0, x11
	mov	r7, x10
	mul	r7, x11
	div	r7, 65536
	rem	r7, 65536
	add	r7, t0
	mov	x6, [rsp+3]                     // 4-byte Reload
	mov	t0, x6
	mov	r0, [rsp+16]                    // 4-byte Reload
	mul	t0, r0
	mov	t3, x6
	mov	r1, [rsp+21]                    // 4-byte Reload
	mul	t3, r1
	mov	t7, t4
	mul	t7, r0
	add	t7, r3
	add	x3, t0
	mov	rax, t7
	add	t7, t3
	mov	t3, x3
add	t3, -2147483648
add	t0, -2147483648
	inline execute store success score t3 vm_regs if score t3 vm_regs < t0 vm_regs
	add	r2, t7
	add	r2, t3
	mov	x1, t7
add	x1, -2147483648
	mov	t0, r2
add	t0, -2147483648
	inline execute store success score t0 vm_regs if score t0 vm_regs < x1 vm_regs
	inline execute if score r2 vm_regs = t7 vm_regs run scoreboard players operation t0 vm_regs = t3 vm_regs
	mov	x15, r2
	mov	t3, r7
	rem	r7, 65536
	mov	t7, x10
	mov	x12, [rsp+23]                   // 4-byte Reload
	mul	t7, x12
	add	t7, r7
	div	t3, 65536
	rem	t3, 65536
	div	t7, 65536
	rem	t7, 65536
	add	t7, t3
	mov	r7, t2
	mul	r7, x5
	mov	t3, x2
	mul	t3, x5
	div	t3, 65536
	rem	t3, 65536
	add	t3, r7
	mov	x5, t5
	mul	x5, x12
	add	x5, t7
	mov	r7, t3
	rem	t3, 65536
	mov	t7, x2
	mul	t7, x8
	add	t7, t3
	div	r7, 65536
	rem	r7, 65536
	div	t7, 65536
	rem	t7, 65536
	add	t7, r7
	mov	t3, t2
	mul	t3, x8
	add	t3, t7
add	r3, -2147483648
add	rax, -2147483648
	inline execute store success score r7 vm_regs if score rax vm_regs < r3 vm_regs
	add	r7, t3
	inline execute store success score r3 vm_regs if score x1 vm_regs < rax vm_regs
	mov	t3, t4
	mul	t3, r1
	mov	t7, r7
	add	r7, t3
	add	r3, x5
	mov	t3, r7
	add	r7, r3
	mov	r3, t2
	mul	r3, x11
	mov	rax, x2
	mul	rax, x11
	div	rax, 65536
	rem	rax, 65536
	add	rax, r3
	mov	r3, r7
	add	r7, r5
	mov	r5, rax
	rem	rax, 65536
	mov	x1, x2
	mul	x1, x12
	add	x1, rax
	div	r5, 65536
	rem	r5, 65536
	div	x1, 65536
	rem	x1, 65536
	add	x1, r5
	mov	r5, t2
	mul	r5, x12
	add	r5, x1
add	t7, -2147483648
add	t3, -2147483648
	inline execute store success score t7 vm_regs if score t3 vm_regs < t7 vm_regs
	add	t7, r5
add	r3, -2147483648
	inline execute store success score t3 vm_regs if score r3 vm_regs < t3 vm_regs
	add	t3, t7
	mov	x12, [rsp]                      // 4-byte Reload
	mov	r5, x12
	mul	r5, r6
	mov	x11, [rsp+24]                   // 4-byte Reload
	mov	t7, x11
	mul	t7, r6
	div	t7, 65536
	rem	t7, 65536
	add	t7, r5
	add	x14, t3
	mov	rax, r7
add	rax, -2147483648
	inline execute store success score r3 vm_regs if score rax vm_regs < r3 vm_regs
	add	x14, r3
	mov	r5, t3
add	r5, -2147483648
	mov	x1, x14
add	x1, -2147483648
	inline execute store success score r5 vm_regs if score x1 vm_regs < r5 vm_regs
	inline execute if score x14 vm_regs = t3 vm_regs run scoreboard players operation r5 vm_regs = r3 vm_regs
	mov	r3, t7
	rem	t7, 65536
	mov	t3, x11
	mul	t3, t6
	add	t3, t7
	div	r3, 65536
	rem	r3, 65536
	div	t3, 65536
	rem	t3, 65536
	add	t3, r3
	mov	r3, x12
	mul	r3, t6
	add	r3, t3
	mov	t7, [rsp+14]                    // 4-byte Reload
	mov	t3, t7
	mov	x5, [rsp+9]                     // 4-byte Reload
	mul	t3, x5
	mov	r0, [rsp+1]                     // 4-byte Reload
	mul	t7, r0
	mov	r1, [rsp+13]                    // 4-byte Reload
	mul	x5, r1
	add	x5, r3
	add	x3, t3
	mov	[rsp+9], x3                     // 4-byte Spill
	mov	x8, x5
	add	x5, t7
	mov	x9, x5
add	x3, -2147483648
add	t3, -2147483648
	inline execute store success score x5 vm_regs if score x3 vm_regs < t3 vm_regs
	add	x15, x9
	add	x15, x5
	mov	t7, x9
add	t7, -2147483648
	mov	t3, x15
add	t3, -2147483648
	inline execute store success score t3 vm_regs if score t3 vm_regs < t7 vm_regs
	inline execute if score x15 vm_regs = x9 vm_regs run scoreboard players operation t3 vm_regs = x5 vm_regs
	mov	x5, x12
	mul	x5, x7
	mov	x9, x11
	mul	x9, x7
	div	x9, 65536
	rem	x9, 65536
	add	x9, x5
	add	r7, t0
	mov	t0, x9
	rem	x9, 65536
	mov	x5, x11
	mul	x5, t1
	add	x5, x9
	div	t0, 65536
	rem	t0, 65536
	div	x5, 65536
	rem	x5, 65536
	add	x5, t0
	mov	t0, x4
	mul	t0, r6
	mul	r6, x0
	div	r6, 65536
	rem	r6, 65536
	add	r6, t0
	mov	t0, x12
	mul	t0, t1
	add	t0, x5
	mov	x5, r6
	rem	r6, 65536
	mov	x9, x0
	mul	x9, t6
	add	x9, r6
	div	x5, 65536
	rem	x5, 65536
	div	x9, 65536
	rem	x9, 65536
	add	x9, x5
	mov	r2, x4
	mul	r2, x7
	mul	x7, x0
	div	x7, 65536
	rem	x7, 65536
	add	x7, r2
	mul	t6, x4
	add	t6, x9
	mov	r2, x7
	rem	x7, 65536
	mov	x5, x0
	mul	x5, t1
	add	x5, x7
	div	r2, 65536
	rem	r2, 65536
	div	x5, 65536
	rem	x5, 65536
	add	x5, r2
	mul	t1, x4
	add	t1, x5
add	r3, -2147483648
add	x8, -2147483648
	inline execute store success score r2 vm_regs if score x8 vm_regs < r3 vm_regs
	add	r2, t6
	inline execute store success score r3 vm_regs if score t7 vm_regs < x8 vm_regs
	mul	r0, r1
	mov	t6, r2
	add	r2, r0
	add	r3, t0
	mov	t0, r2
	add	r2, r3
add	t6, -2147483648
add	t0, -2147483648
	inline execute store success score r3 vm_regs if score t0 vm_regs < t6 vm_regs
	add	r3, t1
	mov	t1, r2
	add	r2, r7
add	r7, -2147483648
	inline execute store success score t6 vm_regs if score r7 vm_regs < rax vm_regs
	add	x14, t6
add	t1, -2147483648
	inline execute store success score t0 vm_regs if score t1 vm_regs < t0 vm_regs
	add	t0, r3
	mov	r3, x14
	add	x14, t0
	mov	t7, r2
add	t7, -2147483648
	inline execute store success score x5 vm_regs if score t7 vm_regs < t1 vm_regs
	add	x14, x5
	mov	t1, t0
add	t1, -2147483648
	mov	x8, x14
add	x8, -2147483648
	inline execute store success score t1 vm_regs if score x8 vm_regs < t1 vm_regs
	inline execute if score x14 vm_regs = t0 vm_regs run scoreboard players operation t1 vm_regs = x5 vm_regs
	add	r2, t3
add	r3, -2147483648
	inline execute store success score x7 vm_regs if score r3 vm_regs < x1 vm_regs
	mov	t0, r2
add	t0, -2147483648
	inline execute store success score t3 vm_regs if score t0 vm_regs < t7 vm_regs
	add	x14, t3
	inline execute if score r7 vm_regs >= rax vm_regs run scoreboard players operation x7 vm_regs = t6 vm_regs
	mov	r3, x14
add	r3, -2147483648
	inline execute store success score r3 vm_regs if score r3 vm_regs < x8 vm_regs
	mov	r7, t5
	mov	x3, [rsp+26]                    // 4-byte Reload
	mul	r7, x3
	mov	t6, x10
	mul	t6, x3
	div	t6, 65536
	rem	t6, 65536
	add	t6, r7
	inline execute if score t0 vm_regs >= t7 vm_regs run scoreboard players operation r3 vm_regs = t3 vm_regs
	mov	r7, t6
	rem	t6, 65536
	mov	t0, x10
	mov	r0, [rsp+25]                    // 4-byte Reload
	mul	t0, r0
	add	t0, t6
	div	r7, 65536
	rem	r7, 65536
	div	t0, 65536
	rem	t0, 65536
	add	t0, r7
	mov	r7, t5
	mul	r7, r0
	add	r7, t0
	mov	t3, t5
	mov	x9, [rsp+20]                    // 4-byte Reload
	mul	t3, x9
	mov	t0, x10
	mul	t0, x9
	div	t0, 65536
	rem	t0, 65536
	add	t0, t3
	mov	t3, x6
	mov	x5, [rsp+15]                    // 4-byte Reload
	mul	t3, x5
	mov	r1, [rsp+17]                    // 4-byte Reload
	mul	x6, r1
	mov	t6, t4
	mul	t6, x5
	add	t6, r7
	add	r2, t3
	mov	t7, t6
	add	t6, x6
	mov	rax, r2
add	rax, -2147483648
add	t3, -2147483648
	inline execute store success score t3 vm_regs if score rax vm_regs < t3 vm_regs
	add	x14, t6
	add	x14, t3
	mov	rax, t6
add	rax, -2147483648
	mov	x1, x14
add	x1, -2147483648
	inline execute store success score x8 vm_regs if score x1 vm_regs < rax vm_regs
	inline execute if score x14 vm_regs = t6 vm_regs run scoreboard players operation x8 vm_regs = t3 vm_regs
	mov	t3, t0
	rem	t0, 65536
	mov	x11, [rsp+19]                   // 4-byte Reload
	mul	x10, x11
	add	x10, t0
	div	t3, 65536
	rem	t3, 65536
	div	x10, 65536
	rem	x10, 65536
	add	x10, t3
	mov	t0, t2
	mul	t0, x3
	mov	t3, x2
	mul	t3, x3
	div	t3, 65536
	rem	t3, 65536
	add	t3, t0
	mul	t5, x11
	add	t5, x10
	mov	t0, t3
	rem	t3, 65536
	mov	t6, x2
	mov	x10, r0
	mul	t6, r0
	add	t6, t3
	div	t0, 65536
	rem	t0, 65536
	div	t6, 65536
	rem	t6, 65536
	add	t6, t0
	mov	t0, t2
	mul	t0, r0
	add	t0, t6
add	r7, -2147483648
add	t7, -2147483648
	inline execute store success score r7 vm_regs if score t7 vm_regs < r7 vm_regs
	add	r7, t0
	inline execute store success score t0 vm_regs if score rax vm_regs < t7 vm_regs
	add	t0, t5
	mov	r6, t2
	mul	r6, x9
	mov	t6, x2
	mul	t6, x9
	div	t6, 65536
	rem	t6, 65536
	add	t6, r6
	mov	r6, x12
	mov	t5, [rsp+12]                    // 4-byte Reload
	mul	r6, t5
	mov	t7, [rsp+24]                    // 4-byte Reload
	mov	t3, t7
	mul	t3, t5
	div	t3, 65536
	rem	t3, 65536
	add	t3, r6
	mov	r6, t6
	rem	t6, 65536
	mul	x2, x11
	add	x2, t6
	div	r6, 65536
	rem	r6, 65536
	div	x2, 65536
	rem	x2, 65536
	mov	r0, [rsp+8]                     // 4-byte Reload
	add	r4, r0
	add	x2, r6
	mov	r6, r4
	add	r4, r5
	mul	t2, x11
	add	t2, x2
	mov	r5, r4
	add	r4, x7
add	r0, -2147483648
add	r6, -2147483648
	inline execute store success score t6 vm_regs if score r6 vm_regs < r0 vm_regs
add	r5, -2147483648
	inline execute store success score r6 vm_regs if score r5 vm_regs < r6 vm_regs
	add	r6, t6
	mov	t6, r4
add	t6, -2147483648
	inline execute store success score r5 vm_regs if score t6 vm_regs < r5 vm_regs
	add	r5, r6
	add	r4, t1
	mul	t4, r1
	mov	x3, r1
	mov	r6, r4
add	r6, -2147483648
	inline execute store success score t1 vm_regs if score r6 vm_regs < t6 vm_regs
	add	t4, r7
	add	t1, r5
	mov	r5, t4
	add	t4, t0
	add	r4, r3
	mov	t0, t4
	add	t4, r4
add	r4, -2147483648
	inline execute store success score r3 vm_regs if score r4 vm_regs < r6 vm_regs
	add	r3, t1
add	r7, -2147483648
add	r5, -2147483648
	inline execute store success score r4 vm_regs if score r5 vm_regs < r7 vm_regs
	add	r4, t2
add	t0, -2147483648
	inline execute store success score r7 vm_regs if score t0 vm_regs < r5 vm_regs
	add	r7, r4
	add	r3, r7
	mov	r6, t4
add	r6, -2147483648
	inline execute store success score t0 vm_regs if score r6 vm_regs < t0 vm_regs
	add	r3, t0
	mov	r4, r7
add	r4, -2147483648
	mov	r5, r3
add	r5, -2147483648
	inline execute store success score r4 vm_regs if score r5 vm_regs < r4 vm_regs
	inline execute if score r3 vm_regs = r7 vm_regs run scoreboard players operation r4 vm_regs = t0 vm_regs
	mov	r7, t3
	rem	t3, 65536
	mov	r1, t7
	mov	t0, t7
	mov	t6, [rsp+22]                    // 4-byte Reload
	mul	t0, t6
	add	t0, t3
	div	r7, 65536
	rem	r7, 65536
	div	t0, 65536
	rem	t0, 65536
	add	t0, r7
	mov	x2, x12
	mov	r7, x12
	mov	x12, [rsp+18]                   // 4-byte Reload
	mul	r7, x12
	mov	t1, t7
	mul	t1, x12
	div	t1, 65536
	rem	t1, 65536
	add	t1, r7
	mov	t2, x2
	mul	t2, t6
	add	t2, t0
	mov	r7, t1
	rem	t1, 65536
	mov	t0, t7
	mov	r0, [rsp+23]                    // 4-byte Reload
	mul	t0, r0
	add	t0, t1
	div	r7, 65536
	rem	r7, 65536
	div	t0, 65536
	rem	t0, 65536
	add	t0, r7
	mov	r7, x4
	mov	t1, t5
	mul	r7, t5
	mul	t1, x0
	div	t1, 65536
	rem	t1, 65536
	add	t1, r7
	mov	t3, x2
	mul	t3, r0
	add	t3, t0
	mov	r7, t1
	rem	t1, 65536
	mov	t5, t1
	mov	t0, x0
	mov	t1, t6
	mul	t0, t6
	add	t0, t5
	div	r7, 65536
	rem	r7, 65536
	div	t0, 65536
	rem	t0, 65536
	add	t0, r7
	mul	t1, x4
	add	t1, t0
	mov	t5, t1
	mov	x6, [rsp+14]                    // 4-byte Reload
	mov	r7, x6
	mov	t6, [rsp+16]                    // 4-byte Reload
	mul	r7, t6
	mov	x7, [rsp+13]                    // 4-byte Reload
	mul	t6, x7
	add	t6, t2
add	t2, -2147483648
	mov	t0, t6
add	t0, -2147483648
	inline execute store success score t1 vm_regs if score t0 vm_regs < t2 vm_regs
	add	t1, t5
	mov	t2, x6
	mov	t5, [rsp+21]                    // 4-byte Reload
	mul	t2, t5
	add	t6, t2
	add	t4, x8
	mov	x8, t5
	mov	t5, t6
	mov	x1, t6
add	t5, -2147483648
	inline execute store success score t0 vm_regs if score t5 vm_regs < t0 vm_regs
	mov	t2, t4
add	t2, -2147483648
	inline execute store success score t7 vm_regs if score t2 vm_regs < r6 vm_regs
	add	r3, t7
	add	t0, t3
	mov	t3, r3
add	t3, -2147483648
	mul	x8, x7
	add	x8, t1
	inline execute store success score r5 vm_regs if score t3 vm_regs < r5 vm_regs
	mov	t6, x8
	add	x8, t0
	inline execute if score t2 vm_regs >= r6 vm_regs run scoreboard players operation r5 vm_regs = t7 vm_regs
	mov	t7, x8
	add	x8, t4
	mov	rax, x6
	mov	r6, x5
	mul	rax, x5
	mov	x5, x7
	mov	t0, x7
	mul	x5, r6
	mul	t0, x3
	mul	x6, x3
	mov	r6, [rsp+10]                    // 4-byte Reload
	div	r6, 4
	mov	t2, [r6]
	mov	r6, [rsp+11]                    // 4-byte Reload
	div	r6, 4
	add	r2, r7
	mov	r6, [r6]
	mov	t3, r2
add	t3, -2147483648
add	r7, -2147483648
	inline execute store success score r7 vm_regs if score t3 vm_regs < r7 vm_regs
	add	x14, x1
	add	x14, r7
	add	r6, t2
	mov	t2, x14
add	t2, -2147483648
	inline execute store success score t2 vm_regs if score t2 vm_regs < t5 vm_regs
	mov	t3, x4
	mov	t4, x12
	mul	t3, x12
	mul	t4, x0
	div	t4, 65536
	rem	t4, 65536
	add	t4, t3
	inline execute if score x14 vm_regs = x1 vm_regs run scoreboard players operation t2 vm_regs = r7 vm_regs
	mov	r7, t4
	rem	t4, 65536
	mov	t3, x0
	mul	t3, r0
	add	t3, t4
	div	r7, 65536
	rem	r7, 65536
	div	t3, 65536
	rem	t3, 65536
	add	t3, r7
	mov	t4, r6
add	t4, 256
	mul	r0, x4
	add	r0, t3
	mov	r7, x13
	div	r7, 4
add	t1, -2147483648
add	t6, -2147483648
	inline execute store success score t1 vm_regs if score t6 vm_regs < t1 vm_regs
	add	t1, r0
add	t7, -2147483648
	inline execute store success score t3 vm_regs if score t7 vm_regs < t6 vm_regs
	add	t3, t1
	add	r3, t3
	mov	t1, x8
add	t1, -2147483648
	inline execute store success score t5 vm_regs if score t1 vm_regs < t7 vm_regs
	add	r3, t5
	mov	t6, t3
add	t6, -2147483648
	add	x8, t2
	mov	t7, r3
add	t7, -2147483648
	inline execute store success score t2 vm_regs if score t7 vm_regs < t6 vm_regs
	inline execute if score r3 vm_regs = t3 vm_regs run scoreboard players operation t2 vm_regs = t5 vm_regs
	mov	t5, x8
add	t5, -2147483648
	inline execute store success score t6 vm_regs if score t5 vm_regs < t1 vm_regs
	add	r3, t6
	mov	[r7], t4
	mov	t3, r3
add	t3, -2147483648
	inline execute store success score t3 vm_regs if score t3 vm_regs < t7 vm_regs
	mov	t4, x4
	inline execute if score t5 vm_regs >= t1 vm_regs run scoreboard players operation t3 vm_regs = t6 vm_regs
	mov	t1, x2
	mov	x7, [rsp+26]                    // 4-byte Reload
	mul	t1, x7
	mov	t5, r1
	mul	t5, x7
	div	t5, 65536
	rem	t5, 65536
	add	t5, t1
	mul	t4, x9
	mov	t1, t5
	rem	t5, 65536
	mov	t6, r1
	mul	t6, x10
	add	t6, t5
	mov	t7, x0
	mul	t7, x9
	div	t7, 65536
	rem	t7, 65536
	div	t1, 65536
	rem	t1, 65536
	div	t6, 65536
	rem	t6, 65536
	add	t6, t1
	mov	t1, x2
	mul	t1, x10
	add	t1, t6
	add	x5, t1
	mov	t5, x6
	add	t5, x5
	add	t7, t4
	mov	t4, t5
	mov	x1, t5
	add	x8, rax
	add	r3, t5
	mov	t5, x8
add	t5, -2147483648
add	rax, -2147483648
	inline execute store success score t6 vm_regs if score t5 vm_regs < rax vm_regs
	add	r3, t6
add	t4, -2147483648
	mov	t5, r3
add	t5, -2147483648
	inline execute store success score t5 vm_regs if score t5 vm_regs < t4 vm_regs
	inline execute if score r3 vm_regs = x1 vm_regs run scoreboard players operation t5 vm_regs = t6 vm_regs
	mov	t6, t7
	rem	t7, 65536
	mov	rax, x0
	mul	rax, x11
	add	rax, t7
	div	t6, 65536
	rem	t6, 65536
	div	rax, 65536
	rem	rax, 65536
	add	rax, t6
	mov	t6, x4
	mov	x1, x7
	mul	t6, x7
	mul	x1, x0
	div	x1, 65536
	rem	x1, 65536
	add	x1, t6
	mov	t6, x4
	mul	t6, x11
	add	t6, rax
	mov	t7, x1
	rem	x1, 65536
	mul	x0, x10
	add	x0, x1
	div	t7, 65536
	rem	t7, 65536
	div	x0, 65536
	rem	x0, 65536
	add	x0, t7
	mul	x4, x10
	add	x4, x0
	mov	t7, x2
	mov	x1, x9
	mul	t7, x9
	mul	x1, r1
	div	x1, 65536
	rem	x1, 65536
	add	x1, t7
add	t1, -2147483648
	mov	t7, x5
add	t7, -2147483648
	inline execute store success score t1 vm_regs if score t7 vm_regs < t1 vm_regs
	add	t1, x4
	mov	rax, x1
	rem	x1, 65536
	mul	r1, x11
	add	r1, x1
	div	rax, 65536
	rem	rax, 65536
	div	r1, 65536
	rem	r1, 65536
	add	r1, rax
	mov	rax, x2
	mul	rax, x11
	mov	x3, [rsp+9]                     // 4-byte Reload
	add	rax, r1
	inline execute store success score t4 vm_regs if score t4 vm_regs < t7 vm_regs
	mov	t7, t1
	add	t1, t0
	add	t4, rax
	mov	t0, t1
	add	t1, t4
add	t7, -2147483648
add	t0, -2147483648
	inline execute store success score t4 vm_regs if score t0 vm_regs < t7 vm_regs
	add	t4, t6
	mov	t6, t1
	add	t1, r4
	mov	r4, x13
add	r4, 4
add	t6, -2147483648
	inline execute store success score t0 vm_regs if score t6 vm_regs < t0 vm_regs
	add	t0, t4
	mov	t4, t1
add	t4, -2147483648
	inline execute store success score t6 vm_regs if score t4 vm_regs < t6 vm_regs
	add	t1, r5
	add	t6, t0
	mov	r5, t1
add	r5, -2147483648
	inline execute store success score t0 vm_regs if score r5 vm_regs < t4 vm_regs
	add	t1, t2
	add	t0, t6
	mov	t2, t1
add	t2, -2147483648
	inline execute store success score r5 vm_regs if score t2 vm_regs < r5 vm_regs
	add	t1, t3
	add	r5, t0
	mov	t0, t1
add	t0, -2147483648
	inline execute store success score t2 vm_regs if score t0 vm_regs < t2 vm_regs
	add	t1, t5
	add	t2, r5
	mov	r5, t1
add	r5, -2147483648
	inline execute store success score r5 vm_regs if score r5 vm_regs < t0 vm_regs
	add	r5, t2
	div	r4, 4
	mov	[r4], x3
	mov	t0, x13
add	t0, 8
	div	t0, 4
	mov	[t0], x15
	mov	t2, x13
add	t2, 12
	div	t2, 4
	mov	[t2], r2
	mov	x0, x13
add	x0, 16
	div	x0, 4
	mov	[x0], x14
	mov	x1, x13
add	x1, 20
	div	x1, 4
	mov	[x1], x8
	mov	x2, x13
add	x2, 24
	div	x2, 4
	mov	[x2], r3
	mov	x4, x13
add	x4, 28
	div	x4, 4
	mov	[x4], t1
add	x13, 32
	div	x13, 4
	mov	[x13], r5
	jl	r5, 0, .LBB122_3
// %bb.1:
	mov	r0, x15
	mov	t4, x14
	mov	t5, r0
	call	__mcasm_and_255
	mov	x5, rax
	mov	x6, x14
	add	x6, r0
	sub	x6, x5
	mov	t4, r2
	mov	t5, x3
	call	__mcasm_and_255
	mov	x5, rax
	mov	x7, r2
	add	x7, x3
	sub	x7, x5
	mov	t4, x6
	mov	t5, r3
	call	__mcasm_and_255
	mov	x5, rax
	add	x6, r3
	sub	x6, x5
	mov	t4, x7
	mov	t5, x8
	call	__mcasm_and_255
	mov	x5, rax
	add	x7, x8
	sub	x7, x5
	mov	t4, x6
	mov	t5, r5
	call	__mcasm_and_255
	mov	x5, rax
	add	x6, r5
	sub	x6, x5
	mov	t4, x7
	mov	t5, t1
	call	__mcasm_and_255
	mov	x5, rax
	add	x7, t1
	sub	x7, x5
	inline execute store success score t3 vm_regs unless score x7 vm_regs matches 0
	inline execute store success score t4 vm_regs unless score x6 vm_regs matches 0
	add	t4, t3
	jz	t4, .LBB122_3
// %bb.2:
add	r6, 255
	mov	[r7], r6
	mov	r6, t1
	mul	r6, 2
	mov	r7, r3
	div	r7, 1073741824
	div	r7, 2
	sub	r6, r7
	div	t1, 1073741824
	div	t1, 2
	mul	r5, 2
	sub	r5, t1
	mov	r7, x8
	mul	r7, 2
	mov	t1, x14
	div	t1, 1073741824
	div	t1, 2
	sub	r7, t1
	div	x8, 1073741824
	div	x8, 2
	mul	r3, 2
	sub	r3, x8
	mov	t1, r2
	mul	t1, 2
	mov	t3, r0
	div	t3, 1073741824
	div	t3, 2
	sub	t1, t3
	div	r2, 1073741824
	div	r2, 2
	mul	x14, 2
	sub	x14, r2
	mov	r2, x3
	div	r2, 1073741824
	div	r2, 2
	mul	r0, 2
	sub	r0, r2
	mul	x3, 2
	mov	[r4], x3
	mov	[t0], r0
	mov	[x0], x14
	mov	[t2], t1
	mov	[x2], r3
	mov	[x1], r7
	mov	[x13], r5
	mov	[x4], r6
.LBB122_3:
	mov	x15, [rsp+27]                   // 4-byte Reload
	mov	x14, [rsp+28]                   // 4-byte Reload
	mov	x13, [rsp+29]                   // 4-byte Reload
	mov	x12, [rsp+30]                   // 4-byte Reload
	mov	x11, [rsp+31]                   // 4-byte Reload
	mov	x10, [rsp+32]                   // 4-byte Reload
	mov	x9, [rsp+33]                    // 4-byte Reload
	mov	x8, [rsp+34]                    // 4-byte Reload
	mov	x7, [rsp+35]                    // 4-byte Reload
	mov	x6, [rsp+36]                    // 4-byte Reload
	mov	x5, [rsp+37]                    // 4-byte Reload
	mov	x4, [rsp+38]                    // 4-byte Reload
	mov	x3, [rsp+39]                    // 4-byte Reload
	mov	x2, [rsp+40]                    // 4-byte Reload
	mov	x1, [rsp+41]                    // 4-byte Reload
	mov	x0, [rsp+42]                    // 4-byte Reload
add	rsp, 43
	ret
// -- End function
// -- Begin function ryu_dyadic256_as_mantissa_type
ryu_dyadic256_as_mantissa_type:         // @ryu_dyadic256_as_mantissa_type
// %bb.0:
sub	rsp, 19
	mov	[rsp+18], x0                    // 4-byte Spill
	mov	[rsp+17], x1                    // 4-byte Spill
	mov	[rsp+16], x2                    // 4-byte Spill
	mov	[rsp+15], x3                    // 4-byte Spill
	mov	[rsp+14], x4                    // 4-byte Spill
	mov	[rsp+13], x5                    // 4-byte Spill
	mov	[rsp+12], x6                    // 4-byte Spill
	mov	r2, r1
add	r2, 4
	mov	r3, r1
add	r3, 8
	div	r3, 4
	mov	r4, [r3]
	mov	r3, r2
	div	r3, 4
	mov	r5, [r3]
	mov	r6, r1
add	r6, 12
	mov	r7, r1
add	r7, 16
	div	r6, 4
	mov	r6, [r6]
	div	r7, 4
	mov	r7, [r7]
	inline execute store success score r5 vm_regs unless score r5 vm_regs matches 0
	inline execute store success score r6 vm_regs unless score r6 vm_regs matches 0
	add	r6, r5
	inline execute store success score r4 vm_regs unless score r4 vm_regs matches 0
	inline execute store success score r5 vm_regs unless score r7 vm_regs matches 0
	add	r5, r4
	mov	r4, r1
add	r4, 20
	mov	r7, r1
add	r7, 24
	div	r7, 4
	mov	r7, [r7]
	div	r4, 4
	mov	r4, [r4]
	inline execute store success score r5 vm_regs unless score r5 vm_regs matches 0
	inline execute store success score r7 vm_regs unless score r7 vm_regs matches 0
	add	r7, r5
	inline execute store success score r5 vm_regs unless score r6 vm_regs matches 0
	inline execute store success score r4 vm_regs unless score r4 vm_regs matches 0
	add	r4, r5
	mov	r5, r1
add	r5, 28
	mov	r6, r1
add	r6, 32
	div	r5, 4
	mov	r5, [r5]
	div	r6, 4
	mov	r6, [r6]
	inline execute store success score r4 vm_regs unless score r4 vm_regs matches 0
	inline execute store success score r5 vm_regs unless score r5 vm_regs matches 0
	add	r5, r4
	inline execute store success score r4 vm_regs unless score r7 vm_regs matches 0
	inline execute store success score r6 vm_regs unless score r6 vm_regs matches 0
	add	r6, r4
	inline execute store success score r4 vm_regs unless score r6 vm_regs matches 0
	inline execute store success score r5 vm_regs unless score r5 vm_regs matches 0
	add	r5, r4
	jz	r5, .LBB123_1
// %bb.2:
	div	r1, 4
	mov	t2, [r1]
	jl	t2, 1, .LBB123_19
// %bb.3:
	mov	r1, [r3]
	mov	r3, r2
add	r3, 28
	div	r3, 4
	mov	r3, [r3]
	mov	r4, r2
add	r4, 24
	div	r4, 4
	mov	r4, [r4]
	mov	r5, r2
add	r5, 20
	div	r5, 4
	mov	r5, [r5]
	mov	[rsp+4], r1
	mov	[rsp+11], r3
	mov	[rsp+10], r4
	mov	[rsp+9], r5
	mov	r1, r2
add	r1, 16
	div	r1, 4
	mov	r1, [r1]
	mov	r3, r2
add	r3, 12
	div	r3, 4
	mov	r3, [r3]
	mov	r4, r2
add	r4, 8
	div	r4, 4
	mov	r4, [r4]
add	r2, 4
	div	r2, 4
	mov	r2, [r2]
	mov	[rsp+8], r1
	mov	[rsp+7], r3
	mov	[rsp+6], r4
	mov	[rsp+5], r2
	mov	t3, r0
add	t3, 28
	div	t3, 4
	mov	[t3], 0
	mov	t4, r0
add	t4, 24
	div	t4, 4
	mov	[t4], 0
	mov	r6, r0
add	r6, 20
	div	r6, 4
	mov	[r6], 0
	mov	r7, r0
add	r7, 16
	div	r7, 4
	mov	[r7], 0
	mov	r1, r0
add	r1, 12
	div	r1, 4
	mov	[r1], 0
	mov	r2, r0
add	r2, 8
	div	r2, 4
	mov	[r2], 0
	mov	r3, r0
add	r3, 4
	div	r3, 4
	mov	[r3], 0
	div	r0, 4
	mov	[r0], 0
	jg	t2, 255, .LBB123_39
// %bb.4:
	mov	r4, t2
	div	r4, 64
	rem	r4, 67108864
	mov	r5, 3
	sub	r5, r4
	mul	r5, 8
	mov	t5, rsp
	mul	t5, 4
add	t5, 16
	add	t5, r5
	mov	r5, t5
	div	r5, 4
	mov	t6, [r5]
	mov	r5, t5
add	r5, 4
	div	r5, 4
	mov	t7, [r5]
	mov	r5, t2
	rem	r5, 64
	jz	r5, .LBB123_5
// %bb.8:
	mov	[rsp+3], r7                     // 4-byte Spill
	mov	[rsp+2], r6                     // 4-byte Spill
	mov	r6, 64
	mov	rax, t6
	div	rax, 2
	sub	r6, r5
	mov	r7, rax
	div	r7, 1073741824
	mul	r7, -2147483648
	sub	rax, r7
	mov	r7, r5
	div	r7, 4
	rem	r7, 2
	mul	r7, 15
add	r7, 1
	mov	t0, r5
	div	t0, 2
	rem	t0, 2
	mul	t0, 3
add	t0, 1
	mul	t0, r7
	mov	t1, r5
	div	t1, 8
	rem	t1, 2
	mul	t1, 255
add	t1, 1
	mul	t1, t0
	mov	r7, r5
	div	r7, 16
	rem	r7, 2
	mul	r7, 65535
add	r7, 1
	mul	r7, t1
	mov	t0, 1073741824
	div	t0, r7
	div	rax, t0
	mov	t1, r5
	rem	t1, 2
	mov	t0, 2
	sub	t0, t1
	div	rax, t0
	mov	t0, t1
add	t0, 1
	mul	t0, r7
	mul	t7, t0
	mul	t6, t0
	add	t7, rax
	mov	x0, t6
	sub	x0, t7
	div	r5, 32
	mul	x0, r5
	add	x0, t7
	mov	x2, 0
	mov	x1, 0
	sub	x1, t6
	mul	x1, r5
	add	x1, t6
	je	r4, 3, .LBB123_10
// %bb.9:
	mov	t6, t5
add	t6, -8
add	t5, -4
	div	t6, 4
	mov	t6, [t6]
	div	t5, 4
	mov	t5, [t5]
	mov	t7, t6
	div	t7, 1073741824
	div	t7, 2
	mov	rax, t5
	sub	rax, t7
	mov	t7, r6
	div	t7, 4
	rem	t7, 2
	mul	t7, 15
add	t7, 1
	mov	x3, r6
	div	x3, 2
	rem	x3, 2
	mul	x3, 3
add	x3, 1
	mul	x3, t7
	mov	t7, r6
	div	t7, 8
	rem	t7, 2
	mul	t7, 255
add	t7, 1
	mul	t7, x3
	mov	x3, r6
	div	x3, 16
	rem	x3, 2
	mul	x3, 65535
add	x3, 1
	mul	x3, t7
	mov	t7, -2147483648
	div	t7, x3
	mov	x4, r6
	rem	x4, 2
add	x4, 1
	div	t7, x4
	mul	t7, -2
	mul	rax, t7
	div	t6, x3
	div	t6, x4
	add	t6, rax
	mov	rax, t5
	div	rax, 1073741824
	div	rax, 2
	mov	x5, 0
	sub	x5, rax
	mul	x5, t7
	div	t5, x3
	div	t5, x4
	add	t5, x5
	mov	t7, r6
	div	t7, 32
	sub	x2, t5
	mul	x2, t7
	add	x2, t5
	mov	x3, t5
	sub	x3, t6
	mul	x3, t7
	add	x3, t6
	mov	[rsp+1], r1                     // 4-byte Spill
	mov	[rsp], r7                       // 4-byte Spill
	mov	r7, r4
	mov	r4, t0
	mov	t0, r6
	mov	r6, t1
	mov	t1, t3
	mov	r1, t4
	mov	t4, x2
	mov	t5, x0
	call	__mcasm_and_255
	mov	x4, rax
	add	x2, x0
	sub	x2, x4
	mov	t4, x3
	mov	t5, x1
	call	__mcasm_and_255
	mov	x0, rax
	mov	t4, r1
	mov	t3, t1
	mov	t1, r6
	mov	r6, t0
	mov	t0, r4
	mov	r4, r7
	mov	r7, [rsp]                       // 4-byte Reload
	mov	r1, [rsp+1]                     // 4-byte Reload
	add	x3, x1
	sub	x3, x0
	mov	x1, x3
	mov	x0, x2
.LBB123_10:
	mov	[t3], x0
	mov	[t4], x1
	jg	t2, 191, .LBB123_17
// %bb.11:
	mov	t3, 2
	sub	t3, r4
	mul	t3, 8
	mov	t4, rsp
	mul	t4, 4
add	t4, 16
	add	t4, t3
	mov	t3, t4
	div	t3, 4
	mov	x1, [t3]
	mov	t3, t4
add	t3, 4
	div	t3, 4
	mov	t3, [t3]
	mov	t5, 2
	mov	t6, x1
	div	t6, 2
	mul	t3, t0
	mov	t7, t6
	div	t7, 1073741824
	mul	t7, -2147483648
	sub	t6, t7
	mov	t7, 1073741824
	div	t7, r7
	div	t6, t7
	sub	t5, t1
	div	t6, t5
	add	t6, t3
	mul	x1, t0
	mov	x0, 0
	sub	x0, x1
	mul	x0, r5
	add	x0, x1
	sub	x1, t6
	mul	x1, r5
	add	x1, t6
	mov	x2, 0
	je	r4, 2, .LBB123_13
// %bb.12:
	mov	t3, t4
add	t3, -8
add	t4, -4
	div	t3, 4
	mov	t3, [t3]
	div	t4, 4
	mov	t4, [t4]
	mov	t5, t3
	div	t5, 1073741824
	div	t5, 2
	mov	t6, t4
	sub	t6, t5
	mov	t5, r6
	div	t5, 4
	rem	t5, 2
	mul	t5, 15
add	t5, 1
	mov	t7, r6
	div	t7, 2
	rem	t7, 2
	mul	t7, 3
add	t7, 1
	mul	t7, t5
	mov	t5, r6
	div	t5, 8
	rem	t5, 2
	mul	t5, 255
add	t5, 1
	mul	t5, t7
	mov	t7, r6
	div	t7, 16
	rem	t7, 2
	mul	t7, 65535
add	t7, 1
	mul	t7, t5
	mov	t5, -2147483648
	div	t5, t7
	mov	rax, r6
	rem	rax, 2
add	rax, 1
	div	t5, rax
	mul	t5, -2
	mul	t6, t5
	div	t3, t7
	div	t3, rax
	add	t3, t6
	mov	t6, t4
	div	t6, 1073741824
	div	t6, 2
	mov	x3, 0
	sub	x3, t6
	mul	x3, t5
	div	t4, t7
	div	t4, rax
	add	t4, x3
	mov	t5, r6
	div	t5, 32
	sub	x2, t4
	mul	x2, t5
	add	x2, t4
	mov	x3, t4
	sub	x3, t3
	mul	x3, t5
	add	x3, t3
	mov	t4, x2
	mov	t5, x1
	call	__mcasm_and_255
	mov	x4, rax
	add	x2, x1
	sub	x2, x4
	mov	t4, x3
	mov	t5, x0
	call	__mcasm_and_255
	mov	x1, rax
	add	x3, x0
	sub	x3, x1
	mov	x0, x3
	mov	x1, x2
.LBB123_13:
	mov	t3, [rsp+2]                     // 4-byte Reload
	mov	[t3], x1
	mov	t3, [rsp+3]                     // 4-byte Reload
	mov	[t3], x0
	jg	t2, 127, .LBB123_17
// %bb.14:
	mov	t2, 1
	sub	t2, r4
	mul	t2, 8
	mov	t4, rsp
	mul	t4, 4
add	t4, 16
	add	t4, t2
	mov	t2, t4
	div	t2, 4
	mov	x0, [t2]
	mov	t2, t4
add	t2, 4
	div	t2, 4
	mov	t2, [t2]
	mov	t3, x0
	div	t3, 2
	mul	t2, t0
	mov	t5, t3
	div	t5, 1073741824
	mul	t5, -2147483648
	sub	t3, t5
	mov	t5, 1073741824
	div	t5, r7
	div	t3, t5
	mov	t5, 2
	sub	t5, t1
	div	t3, t5
	add	t3, t2
	mul	x0, t0
	mov	t2, 0
	sub	t2, x0
	mul	t2, r5
	add	t2, x0
	sub	x0, t3
	mul	x0, r5
	add	x0, t3
	mov	x1, 0
	je	r4, 1, .LBB123_16
// %bb.15:
	mov	t3, t4
add	t3, -8
add	t4, -4
	div	t3, 4
	mov	t3, [t3]
	div	t4, 4
	mov	t4, [t4]
	mov	t5, t3
	div	t5, 1073741824
	div	t5, 2
	mov	t6, t4
	sub	t6, t5
	mov	t5, r6
	div	t5, 4
	rem	t5, 2
	mul	t5, 15
add	t5, 1
	mov	t7, r6
	div	t7, 2
	rem	t7, 2
	mul	t7, 3
add	t7, 1
	mul	t7, t5
	mov	t5, r6
	div	t5, 8
	rem	t5, 2
	mul	t5, 255
add	t5, 1
	mul	t5, t7
	mov	t7, r6
	div	t7, 16
	rem	t7, 2
	mul	t7, 65535
add	t7, 1
	mul	t7, t5
	mov	t5, -2147483648
	div	t5, t7
	mov	rax, r6
	rem	rax, 2
add	rax, 1
	div	t5, rax
	mul	t5, -2
	mul	t6, t5
	div	t3, t7
	div	t3, rax
	add	t3, t6
	mov	t6, t4
	div	t6, 1073741824
	div	t6, 2
	mov	x2, 0
	sub	x2, t6
	mul	x2, t5
	div	t4, t7
	div	t4, rax
	add	t4, x2
	div	r6, 32
	sub	x1, t4
	mul	x1, r6
	add	x1, t4
	mov	x2, t4
	sub	x2, t3
	mul	x2, r6
	add	x2, t3
	mov	t4, x1
	mov	t5, x0
	call	__mcasm_and_255
	mov	r6, rax
	add	x1, x0
	sub	x1, r6
	mov	t4, x2
	mov	t5, t2
	call	__mcasm_and_255
	mov	r6, rax
	add	x2, t2
	sub	x2, r6
	mov	t2, x2
	mov	x0, x1
.LBB123_16:
	mov	[r1], x0
	mov	[r2], t2
.LBB123_17:
	jnz	r4, .LBB123_39
// %bb.18:
	mov	r1, [rsp+4]
	mov	r2, r1
	div	r2, 2
	mov	r4, [rsp+5]
	mov	r6, r2
	div	r6, 1073741824
	mul	r6, -2147483648
	sub	r2, r6
	mov	r6, 1073741824
	div	r6, r7
	div	r2, r6
	mov	r6, 2
	sub	r6, t1
	div	r2, r6
	mul	r4, t0
	add	r4, r2
	mul	r1, t0
	mov	r2, 0
	sub	r2, r1
	mul	r2, r5
	add	r2, r1
	sub	r1, r4
	mul	r1, r5
	add	r1, r4
	mov	[r0], r2
	mov	[r3], r1
	jmp	.LBB123_39
.LBB123_1:
	mov	r1, r0
	div	r1, 4
	mov	[r1], 0
	mov	r1, r0
add	r1, 28
	div	r1, 4
	mov	[r1], 0
	mov	r1, r0
add	r1, 24
	div	r1, 4
	mov	[r1], 0
	mov	r1, r0
add	r1, 20
	div	r1, 4
	mov	[r1], 0
	mov	r1, r0
add	r1, 16
	div	r1, 4
	mov	[r1], 0
	mov	r1, r0
add	r1, 12
	div	r1, 4
	mov	[r1], 0
	mov	r1, r0
add	r1, 8
	div	r1, 4
	mov	[r1], 0
add	r0, 4
	div	r0, 4
	mov	[r0], 0
	jmp	.LBB123_39
.LBB123_19:
	mov	t3, 0
	sub	t3, t2
	mov	r1, [r3]
	mov	r3, r2
add	r3, 28
	div	r3, 4
	mov	r3, [r3]
	mov	r4, r2
add	r4, 24
	div	r4, 4
	mov	r4, [r4]
	mov	r5, r2
add	r5, 20
	div	r5, 4
	mov	r5, [r5]
	mov	[rsp+4], r1
	mov	[rsp+11], r3
	mov	[rsp+10], r4
	mov	[rsp+9], r5
	mov	r1, r2
add	r1, 16
	div	r1, 4
	mov	r1, [r1]
	mov	r3, r2
add	r3, 12
	div	r3, 4
	mov	r3, [r3]
	mov	r4, r2
add	r4, 8
	div	r4, 4
	mov	r4, [r4]
add	r2, 4
	div	r2, 4
	mov	r2, [r2]
	mov	[rsp+8], r1
	mov	[rsp+7], r3
	mov	[rsp+6], r4
	mov	[rsp+5], r2
	mov	r1, r0
add	r1, 28
	div	r1, 4
	mov	[r1], 0
	mov	r2, r0
add	r2, 24
	div	r2, 4
	mov	[r2], 0
	mov	r3, r0
add	r3, 20
	div	r3, 4
	mov	[r3], 0
	mov	r4, r0
add	r4, 16
	div	r4, 4
	mov	[r4], 0
	mov	r7, r0
add	r7, 12
	div	r7, 4
	mov	[r7], 0
	mov	t0, r0
add	t0, 8
	div	t0, 4
	mov	[t0], 0
	mov	t4, r0
add	t4, 4
	div	t4, 4
	mov	[t4], 0
	div	r0, 4
	mov	[r0], 0
	jg	t3, 255, .LBB123_39
// %bb.20:
	mov	r5, t3
	div	r5, 64
	rem	r5, 67108864
	mov	r6, r5
	mul	r6, 8
	mov	t2, rsp
	mul	t2, 4
add	t2, 16
	add	t2, r6
	mov	r6, t2
	div	r6, 4
	mov	t7, [r6]
	mov	r6, t2
add	r6, 4
	div	r6, 4
	mov	rax, [r6]
	mov	r6, t3
	rem	r6, 64
	jz	r6, .LBB123_21
// %bb.26:
	mov	[rsp+3], t0                     // 4-byte Spill
	mov	[rsp+2], r7                     // 4-byte Spill
	mov	t1, 64
	sub	t1, r6
	mov	r7, rax
	div	r7, 1073741824
	div	r7, 2
	mov	t5, 0
	mov	x0, 0
	sub	x0, r7
	mov	r7, r6
	div	r7, 4
	rem	r7, 2
	mul	r7, 15
add	r7, 1
	mov	t0, r6
	div	t0, 2
	rem	t0, 2
	mul	t0, 3
add	t0, 1
	mul	t0, r7
	mov	t6, r6
	div	t6, 8
	rem	t6, 2
	mul	t6, 255
add	t6, 1
	mul	t6, t0
	mov	r7, r6
	div	r7, 16
	rem	r7, 2
	mul	r7, 65535
add	r7, 1
	mul	r7, t6
	mov	x1, -2147483648
	div	x1, r7
	mov	t0, r6
	rem	t0, 2
add	t0, 1
	div	x1, t0
	mul	x1, -2
	mul	x0, x1
	mov	t6, rax
	div	t6, r7
	div	t6, t0
	add	t6, x0
	mov	x0, 0
	sub	x0, t6
	div	r6, 32
	mul	x0, r6
	add	x0, t6
	mov	x2, t7
	div	x2, 1073741824
	div	x2, 2
	sub	rax, x2
	mul	rax, x1
	div	t7, r7
	div	t7, t0
	add	t7, rax
	sub	t6, t7
	mul	t6, r6
	add	t6, t7
	je	r5, 3, .LBB123_28
// %bb.27:
	mov	t7, t2
add	t7, 8
	div	t7, 4
	mov	x1, [t7]
	mov	t7, t2
add	t7, 12
	div	t7, 4
	mov	t7, [t7]
	mov	rax, x1
	div	rax, 2
	mov	x2, t1
	div	x2, 4
	rem	x2, 2
	mul	x2, 15
add	x2, 1
	mov	x3, t1
	div	x3, 2
	rem	x3, 2
	mul	x3, 3
add	x3, 1
	mul	x3, x2
	mov	x2, t1
	div	x2, 8
	rem	x2, 2
	mul	x2, 255
add	x2, 1
	mul	x2, x3
	mov	x3, t1
	div	x3, 16
	rem	x3, 2
	mul	x3, 65535
add	x3, 1
	mul	x3, x2
	mov	x2, t1
	rem	x2, 2
	mov	x4, 2
	sub	x4, x2
add	x2, 1
	mul	x2, x3
	mul	t7, x2
	mul	x2, x1
	mov	x1, rax
	div	x1, 1073741824
	mul	x1, -2147483648
	sub	rax, x1
	mov	x1, 1073741824
	div	x1, x3
	div	rax, x1
	div	rax, x4
	add	t7, rax
	mov	rax, t1
	div	rax, 32
	sub	t5, x2
	mul	t5, rax
	add	t5, x2
	mov	x3, x2
	sub	x3, t7
	mul	x3, rax
	add	x3, t7
	mov	x1, t3
	mov	x2, t4
	mov	x5, t5
	mov	x6, t6
	mov	t4, x3
	mov	t5, x0
	call	__mcasm_and_255
	mov	x4, rax
	add	x3, x0
	sub	x3, x4
	mov	t4, x5
	mov	t5, x6
	call	__mcasm_and_255
	mov	x0, rax
	mov	t4, x2
	mov	t3, x1
	add	x5, x6
	sub	x5, x0
	mov	t6, x5
	mov	x0, x3
.LBB123_28:
	mov	[r0], t6
	mov	[t4], x0
	jg	t3, 191, .LBB123_36
// %bb.29:
	mov	t7, r5
add	t7, 1
	mov	r0, t7
	mul	r0, 8
	mov	t6, rsp
	mul	t6, 4
add	t6, 16
	add	t6, r0
	mov	r0, t6
add	r0, 4
	div	r0, 4
	mov	rax, [r0]
	mov	r0, t6
	div	r0, 4
	mov	x0, [r0]
	mov	t5, rax
	div	t5, r7
	div	t5, t0
	mov	x1, rax
	div	x1, 1073741824
	div	x1, 2
	mov	r0, 0
	mov	t4, 0
	sub	t4, x1
	mov	x1, -2147483648
	div	x1, r7
	div	x1, t0
	mul	x1, -2
	mul	t4, x1
	add	t4, t5
	mov	t5, 0
	sub	t5, t4
	mul	t5, r6
	add	t5, t4
	mov	x2, x0
	div	x2, r7
	div	x2, t0
	div	x0, 1073741824
	div	x0, 2
	sub	rax, x0
	mul	rax, x1
	add	rax, x2
	sub	t4, rax
	mul	t4, r6
	add	t4, rax
	jne	t7, 3, .LBB123_30
// %bb.32:
	mov	r0, [rsp+2]                     // 4-byte Reload
	mov	[r0], t5
	mov	r0, [rsp+3]                     // 4-byte Reload
	mov	[r0], t4
	jg	t3, 127, .LBB123_39
// %bb.33:
	mov	r0, t2
add	r0, 20
	div	r0, 4
	mov	t4, [r0]
	mov	r0, t2
add	r0, 16
	div	r0, 4
	mov	t5, [r0]
	mov	t3, t4
	div	t3, 1073741824
	div	t3, 2
	mov	r0, 0
	mov	t6, 0
	sub	t6, t3
	mov	t7, -2147483648
	div	t7, r7
	div	t7, t0
	mul	t7, -2
	mul	t6, t7
	mov	t3, t4
	div	t3, r7
	div	t3, t0
	add	t3, t6
	sub	r0, t3
	mul	r0, r6
	add	r0, t3
	mov	t6, t5
	div	t6, 1073741824
	div	t6, 2
	sub	t4, t6
	mul	t4, t7
	div	t5, r7
	div	t5, t0
	add	t5, t4
	sub	t3, t5
	mul	t3, r6
	add	t3, t5
	jmp	.LBB123_34
.LBB123_5:
	mov	[t3], t7
	mov	[t4], t6
	jg	t2, 191, .LBB123_39
// %bb.6:
	mov	r0, 2
	sub	r0, r4
	mul	r0, 8
	mov	r3, rsp
	mul	r3, 4
add	r3, 16
	add	r3, r0
	mov	r0, r3
	div	r0, 4
add	r3, 4
	div	r3, 4
	mov	r3, [r3]
	mov	r0, [r0]
	mov	[r6], r3
	mov	[r7], r0
	jg	t2, 127, .LBB123_39
// %bb.7:
	mov	r0, 1
	sub	r0, r4
	mul	r0, 8
	mov	r3, rsp
	mul	r3, 4
add	r3, 16
	add	r3, r0
	mov	r0, r3
	div	r0, 4
add	r3, 4
	div	r3, 4
	mov	r3, [r3]
	mov	r0, [r0]
	mov	[r1], r3
	mov	[r2], r0
	jmp	.LBB123_39
.LBB123_21:
	mov	[r0], t7
	mov	[t4], rax
	jg	t3, 191, .LBB123_24
// %bb.22:
	mov	r0, t2
add	r0, 8
	div	r0, 4
	mov	r6, t2
add	r6, 12
	div	r6, 4
	mov	r6, [r6]
	mov	r0, [r0]
	mov	[r7], r6
	mov	[t0], r0
	jg	t3, 127, .LBB123_24
// %bb.23:
	mov	r0, t2
add	r0, 16
	div	r0, 4
add	t2, 20
	div	t2, 4
	mov	r6, [t2]
	mov	r0, [r0]
	mov	[r3], r6
	mov	[r4], r0
.LBB123_24:
	jnz	r5, .LBB123_39
// %bb.25:
	mov	r0, [rsp+11]
	mov	r3, [rsp+10]
	jmp	.LBB123_38
.LBB123_30:
	mov	t7, t6
add	t7, 8
	div	t7, 4
	mov	x0, [t7]
add	t6, 12
	div	t6, 4
	mov	t7, x0
	div	t7, 2
	mov	x1, [t6]
	mov	t6, t7
	div	t6, 1073741824
	mul	t6, -2147483648
	sub	t7, t6
	mov	t6, t1
	div	t6, 4
	rem	t6, 2
	mul	t6, 15
add	t6, 1
	mov	rax, t1
	div	rax, 2
	rem	rax, 2
	mul	rax, 3
add	rax, 1
	mul	rax, t6
	mov	t6, t1
	div	t6, 8
	rem	t6, 2
	mul	t6, 255
add	t6, 1
	mul	t6, rax
	mov	rax, t1
	div	rax, 16
	rem	rax, 2
	mul	rax, 65535
add	rax, 1
	mul	rax, t6
	mov	t6, 1073741824
	div	t6, rax
	div	t7, t6
	mov	t6, t1
	rem	t6, 2
	mov	x2, 2
	sub	x2, t6
	div	t7, x2
add	t6, 1
	mul	t6, rax
	mov	rax, x1
	mul	rax, t6
	add	rax, t7
	mul	t6, x0
	mov	t7, t1
	div	t7, 32
	sub	r0, t6
	mul	r0, t7
	add	r0, t6
	mov	x2, t6
	sub	x2, rax
	mul	x2, t7
	add	x2, rax
	mov	x3, t3
	mov	x4, t4
	mov	x6, t5
	mov	t4, x2
	call	__mcasm_and_255
	mov	x5, rax
	add	x2, x6
	sub	x2, x5
	mov	t4, r0
	mov	t5, x4
	call	__mcasm_and_255
	mov	x5, rax
	add	r0, x4
	sub	r0, x5
	mov	t3, [rsp+3]                     // 4-byte Reload
	mov	[t3], r0
	mov	r0, [rsp+2]                     // 4-byte Reload
	mov	[r0], x2
	jg	x3, 127, .LBB123_36
// %bb.31:
	mov	t3, x1
	div	t3, 1073741824
	div	t3, 2
	mov	r0, 0
	mov	t4, 0
	sub	t4, t3
	mov	t5, -2147483648
	div	t5, r7
	div	t5, t0
	mul	t5, -2
	mul	t4, t5
	mov	t3, x1
	div	t3, r7
	div	t3, t0
	add	t3, t4
	sub	r0, t3
	mul	r0, r6
	add	r0, t3
	mov	t4, x0
	div	t4, 1073741824
	div	t4, 2
	sub	x1, t4
	mul	x1, t5
	div	x0, r7
	div	x0, t0
	add	x0, x1
	sub	t3, x0
	mul	t3, r6
	add	t3, x0
	je	r5, 1, .LBB123_35
.LBB123_34:
	mov	t4, t2
add	t4, 24
	div	t4, 4
	mov	t5, [t4]
add	t2, 28
	div	t2, 4
	mov	t2, [t2]
	mov	t4, t5
	div	t4, 2
	mov	t6, t1
	div	t6, 4
	rem	t6, 2
	mul	t6, 15
add	t6, 1
	mov	t7, t1
	div	t7, 2
	rem	t7, 2
	mul	t7, 3
add	t7, 1
	mul	t7, t6
	mov	t6, t1
	div	t6, 8
	rem	t6, 2
	mul	t6, 255
add	t6, 1
	mul	t6, t7
	mov	t7, t1
	div	t7, 16
	rem	t7, 2
	mul	t7, 65535
add	t7, 1
	mul	t7, t6
	mov	t6, t1
	rem	t6, 2
	mov	rax, 2
	sub	rax, t6
add	t6, 1
	mul	t6, t7
	mul	t2, t6
	mul	t6, t5
	mov	t5, t4
	div	t5, 1073741824
	mul	t5, -2147483648
	sub	t4, t5
	mov	t5, 1073741824
	div	t5, t7
	div	t4, t5
	div	t4, rax
	add	t2, t4
	div	t1, 32
	mov	x0, 0
	sub	x0, t6
	mul	x0, t1
	add	x0, t6
	mov	x1, t6
	sub	x1, t2
	mul	x1, t1
	add	x1, t2
	mov	t1, t3
	mov	t4, x1
	mov	t5, r0
	call	__mcasm_and_255
	mov	t2, rax
	add	x1, r0
	sub	x1, t2
	mov	t4, x0
	mov	t5, t1
	call	__mcasm_and_255
	mov	r0, rax
	add	x0, t1
	sub	x0, r0
	mov	t3, x0
	mov	r0, x1
.LBB123_35:
	mov	[r3], r0
	mov	[r4], t3
.LBB123_36:
	jnz	r5, .LBB123_39
// %bb.37:
	mov	r4, [rsp+11]
	mov	r5, [rsp+10]
	mov	r3, r4
	div	r3, 1073741824
	div	r3, 2
	mov	r0, 0
	mov	t1, 0
	sub	t1, r3
	mov	t2, -2147483648
	div	t2, r7
	div	t2, t0
	mul	t2, -2
	mul	t1, t2
	mov	r3, r4
	div	r3, r7
	div	r3, t0
	add	r3, t1
	sub	r0, r3
	mul	r0, r6
	add	r0, r3
	mov	t1, r5
	div	t1, 1073741824
	div	t1, 2
	sub	r4, t1
	mul	r4, t2
	div	r5, r7
	div	r5, t0
	add	r5, r4
	sub	r3, r5
	mul	r3, r6
	add	r3, r5
.LBB123_38:
	mov	[r1], r0
	mov	[r2], r3
.LBB123_39:
	mov	x6, [rsp+12]                    // 4-byte Reload
	mov	x5, [rsp+13]                    // 4-byte Reload
	mov	x4, [rsp+14]                    // 4-byte Reload
	mov	x3, [rsp+15]                    // 4-byte Reload
	mov	x2, [rsp+16]                    // 4-byte Reload
	mov	x1, [rsp+17]                    // 4-byte Reload
	mov	x0, [rsp+18]                    // 4-byte Reload
add	rsp, 19
	ret
// -- End function
// -- Begin function ryu_fill_pow10_split_exp
ryu_fill_pow10_split_exp:               // @ryu_fill_pow10_split_exp
// %bb.0:
sub	rsp, 89
	mov	[rsp+88], x0                    // 4-byte Spill
	mov	[rsp+87], x1                    // 4-byte Spill
	mov	x1, r1
	mul	x1, -9
	add	x1, r0
add	x1, 128
	jle	x1, -1, .LBB124_1
// %bb.2:
	mov	x0, r1
	mov	[rsp+5], r2                     // 4-byte Spill
	mov	[rsp+62], 0
	mov	[rsp+61], 0
	mov	[rsp+64], 0
	mov	[rsp+63], 0
	mov	[rsp+66], 0
	mov	[rsp+65], 0
	mov	[rsp+68], -2147483648
	mov	[rsp+67], 0
	jz	r1, .LBB124_3
// %bb.4:
	mov	[rsp+51], -255
	mov	[rsp+53], 0
	mov	[rsp+52], 0
	mov	[rsp+55], 0
	mov	[rsp+54], 0
	mov	[rsp+57], 0
	mov	[rsp+56], 0
	mov	[rsp+59], -2147483648
	mov	[rsp+58], 0
	mov	[rsp+78], -276
	mov	[rsp+80], -209245859
	mov	[rsp+79], 606470823
	mov	[rsp+82], -36215714
	mov	[rsp+81], 18528969
	mov	[rsp+84], 828902024
	mov	[rsp+83], -124440528
	mov	[rsp+86], -1989124287
	mov	[rsp+85], 917808535
	mov	r0, x0
	rem	r0, 2
	jz	r0, .LBB124_7
.LBB124_6:
	mov	r0, [rsp+51]
	mov	[rsp+42], r0
	mov	r0, [rsp+52]
	mov	[rsp+43], r0
	mov	r0, [rsp+53]
	mov	[rsp+44], r0
	mov	r0, [rsp+54]
	mov	[rsp+45], r0
	mov	r0, [rsp+55]
	mov	[rsp+46], r0
	mov	r0, [rsp+56]
	mov	[rsp+47], r0
	mov	r0, [rsp+57]
	mov	[rsp+48], r0
	mov	r0, [rsp+58]
	mov	[rsp+49], r0
	mov	r0, [rsp+59]
	mov	[rsp+50], r0
	mov	r0, [rsp+86]
	mov	[rsp+41], r0
	mov	r0, [rsp+85]
	mov	[rsp+40], r0
	mov	r0, [rsp+84]
	mov	[rsp+39], r0
	mov	r0, [rsp+83]
	mov	[rsp+38], r0
	mov	r0, [rsp+82]
	mov	[rsp+37], r0
	mov	r0, [rsp+81]
	mov	[rsp+36], r0
	mov	r0, [rsp+80]
	mov	[rsp+35], r0
	mov	r0, [rsp+79]
	mov	[rsp+34], r0
	mov	r0, [rsp+78]
	mov	[rsp+33], r0
	mov	r0, rsp
	mul	r0, 4
add	r0, 276
	mov	r1, rsp
	mul	r1, 4
add	r1, 168
	mov	r2, rsp
	mul	r2, 4
add	r2, 132
	call	ryu_dyadic256_quick_mul
	mov	r0, [rsp+77]
	mov	[rsp+59], r0
	mov	r0, [rsp+76]
	mov	r1, [rsp+75]
	mov	r2, [rsp+74]
	mov	r3, [rsp+73]
	mov	[rsp+58], r0
	mov	[rsp+57], r1
	mov	[rsp+56], r2
	mov	[rsp+55], r3
	mov	r0, [rsp+72]
	mov	r1, [rsp+71]
	mov	r2, [rsp+70]
	mov	r3, [rsp+69]
	mov	[rsp+54], r0
	mov	[rsp+53], r1
	mov	[rsp+52], r2
	mov	[rsp+51], r3
.LBB124_7:                              // =>This Inner Loop Header: Depth=1
	div	x0, 2
	mov	r0, x0
	div	r0, 1073741824
	mul	r0, -2147483648
	sub	x0, r0
	jz	x0, .LBB124_9
// %bb.8:                               //   in Loop: Header=BB124_7 Depth=1
	mov	r0, [rsp+78]
	mov	[rsp+24], r0
	mov	r0, [rsp+79]
	mov	[rsp+25], r0
	mov	r0, [rsp+80]
	mov	[rsp+26], r0
	mov	r0, [rsp+81]
	mov	[rsp+27], r0
	mov	r0, [rsp+82]
	mov	[rsp+28], r0
	mov	r0, [rsp+83]
	mov	[rsp+29], r0
	mov	r0, [rsp+84]
	mov	[rsp+30], r0
	mov	r0, [rsp+85]
	mov	[rsp+31], r0
	mov	r0, [rsp+86]
	mov	[rsp+32], r0
	mov	r0, [rsp+86]
	mov	[rsp+23], r0
	mov	r0, [rsp+85]
	mov	[rsp+22], r0
	mov	r0, [rsp+84]
	mov	[rsp+21], r0
	mov	r0, [rsp+83]
	mov	[rsp+20], r0
	mov	r0, [rsp+82]
	mov	[rsp+19], r0
	mov	r0, [rsp+81]
	mov	[rsp+18], r0
	mov	r0, [rsp+80]
	mov	[rsp+17], r0
	mov	r0, [rsp+79]
	mov	[rsp+16], r0
	mov	r0, [rsp+78]
	mov	[rsp+15], r0
	mov	r0, rsp
	mul	r0, 4
add	r0, 276
	mov	r1, rsp
	mul	r1, 4
add	r1, 96
	mov	r2, rsp
	mul	r2, 4
add	r2, 60
	call	ryu_dyadic256_quick_mul
	mov	r0, [rsp+77]
	mov	[rsp+86], r0
	mov	r0, [rsp+76]
	mov	r1, [rsp+75]
	mov	r2, [rsp+74]
	mov	r3, [rsp+73]
	mov	[rsp+85], r0
	mov	[rsp+84], r1
	mov	[rsp+83], r2
	mov	[rsp+82], r3
	mov	r0, [rsp+72]
	mov	r1, [rsp+71]
	mov	r2, [rsp+70]
	mov	r3, [rsp+69]
	mov	[rsp+81], r0
	mov	[rsp+80], r1
	mov	[rsp+79], r2
	mov	[rsp+78], r3
	mov	r0, x0
	rem	r0, 2
	jnz	r0, .LBB124_6
	jmp	.LBB124_7
.LBB124_9:
	mov	r0, [rsp+51]
	mov	r1, [rsp+52]
	mov	[rsp+60], r0
	mov	[rsp+61], r1
	mov	r0, [rsp+53]
	mov	r1, [rsp+54]
	mov	r2, [rsp+55]
	mov	r3, [rsp+56]
	mov	[rsp+62], r0
	mov	[rsp+63], r1
	mov	[rsp+64], r2
	mov	[rsp+65], r3
	mov	r1, [rsp+57]
	mov	r2, [rsp+58]
	mov	r3, [rsp+59]
	mov	r0, [rsp+60]
	mov	[rsp+66], r1
	mov	[rsp+67], r2
	mov	[rsp+68], r3
	jmp	.LBB124_10
.LBB124_1:
	mov	r0, r2
	div	r0, 4
	mov	[r0], 1
	mov	r0, r2
add	r0, 4
	div	r0, 4
	mov	[r0], 0
	mov	r0, r2
add	r0, 8
	mov	r1, r2
add	r1, 12
	div	r1, 4
	mov	[r1], 0
	div	r0, 4
	mov	[r0], 0
	mov	r0, r2
add	r0, 16
add	r2, 20
	div	r2, 4
	mov	[r2], 0
	div	r0, 4
	mov	[r0], 0
	mov	x1, [rsp+87]                    // 4-byte Reload
	mov	x0, [rsp+88]                    // 4-byte Reload
add	rsp, 89
	ret
.LBB124_3:
	mov	r0, -255
.LBB124_10:
	add	r0, x1
	mov	[rsp+60], r0
	mov	r1, [rsp+61]
	mov	[rsp+7], r1
	mov	r1, [rsp+62]
	mov	[rsp+8], r1
	mov	r1, [rsp+63]
	mov	[rsp+9], r1
	mov	r1, [rsp+64]
	mov	[rsp+10], r1
	mov	r1, [rsp+65]
	mov	[rsp+11], r1
	mov	r1, [rsp+66]
	mov	[rsp+12], r1
	mov	r1, [rsp+67]
	mov	[rsp+13], r1
	mov	r1, [rsp+68]
	mov	[rsp+14], r1
	mov	[rsp+6], r0
	mov	r0, rsp
	mul	r0, 4
add	r0, 312
	mov	r1, rsp
	mul	r1, 4
add	r1, 24
	call	ryu_dyadic256_as_mantissa_type
	mov	r4, [rsp+78]
	mov	r1, [rsp+79]
add	r4, 1
	inline execute store success score r0 vm_regs if score r4 vm_regs matches 0
	add	r0, r1
	inline execute store success score r6 vm_regs unless score r4 vm_regs matches 0
	mov	r3, [rsp+81]
	mov	r5, [rsp+80]
	inline execute store success score r7 vm_regs unless score r0 vm_regs matches 0
	mov	r1, r6
	add	r1, r7
	jnz	r1, .LBB124_11
// %bb.12:
add	r5, 1
	inline execute store success score r1 vm_regs if score r5 vm_regs matches 0
	add	r3, r1
	inline execute store success score r1 vm_regs unless score r3 vm_regs matches 0
	inline execute store success score t0 vm_regs unless score r5 vm_regs matches 0
	add	t0, r1
	mov	r2, [rsp+5]                     // 4-byte Reload
	jnz	t0, .LBB124_15
// %bb.13:
	mov	r1, [rsp+82]
	mov	r3, [rsp+83]
add	r1, 1
	inline execute store success score r5 vm_regs if score r1 vm_regs matches 0
	add	r5, r3
	inline execute store success score r3 vm_regs unless score r5 vm_regs matches 0
	inline execute store success score t0 vm_regs unless score r1 vm_regs matches 0
	add	t0, r3
	mov	[rsp+82], r1
	mov	[rsp+83], r5
	mov	r5, 0
	mov	r3, 0
	jnz	t0, .LBB124_15
// %bb.14:
	mov	r1, [rsp+84]
	mov	r3, [rsp+85]
add	r1, 1
	inline execute store success score r5 vm_regs if score r1 vm_regs matches 0
	add	r5, r3
	mov	[rsp+84], r1
	mov	[rsp+85], r5
	mov	r5, 0
	mov	r3, 0
	jmp	.LBB124_15
.LBB124_11:
	mov	r2, [rsp+5]                     // 4-byte Reload
.LBB124_15:
	mov	r1, [rsp+85]
	mov	t0, [rsp+84]
	mov	x0, [rsp+83]
	mov	x1, [rsp+82]
	inline execute store success score t1 vm_regs unless score r1 vm_regs matches 0
	inline execute store success score t2 vm_regs unless score t0 vm_regs matches 0
	add	t2, t1
	jz	t2, .LBB124_16
.LBB124_19:
	mov	[rsp], x1                       // 4-byte Spill
	mov	[rsp+4], r3                     // 4-byte Spill
	mov	r2, 1000000000
	mov	r3, 0
	mov	x1, t0
	mov	[rsp+3], r0                     // 4-byte Spill
	mov	[rsp+2], r4                     // 4-byte Spill
	mov	[rsp+1], r5                     // 4-byte Spill
	mov	r0, t0
	call	__udivdi3
	mul	rax, -1000000000
	add	x1, rax
	mov	r2, 1000000000
	mov	r3, 0
	mov	r0, x0
	mov	r1, x1
	mov	x1, [rsp]                       // 4-byte Reload
	call	__udivdi3
	mul	rax, -1000000000
	add	x0, rax
	mov	r0, x1
	div	r0, 512
	mul	r0, 512
	mov	r2, 1000000000
	mov	r3, 0
	mov	r1, x0
	call	__udivdi3
	mov	r3, [rsp+4]                     // 4-byte Reload
	mov	r5, [rsp+1]                     // 4-byte Reload
	mov	r4, [rsp+2]                     // 4-byte Reload
	mov	r0, [rsp+3]                     // 4-byte Reload
	mov	r2, [rsp+5]                     // 4-byte Reload
	mul	rax, -1000000000
	add	x1, rax
	mov	x0, 0
.LBB124_20:
	mov	r1, r2
	div	r1, 4
	mov	[r1], r4
	mov	r1, r2
add	r1, 4
	div	r1, 4
	mov	[r1], r0
	mov	r0, r2
add	r0, 8
	mov	r1, r2
add	r1, 12
	div	r1, 4
	mov	[r1], r3
	div	r0, 4
	mov	[r0], r5
	mov	r0, r2
add	r0, 16
add	r2, 20
	div	r2, 4
	mov	[r2], x0
	div	r0, 4
	mov	[r0], x1
	mov	x1, [rsp+87]                    // 4-byte Reload
	mov	x0, [rsp+88]                    // 4-byte Reload
add	rsp, 89
	ret
.LBB124_16:
	inline execute store success score t1 vm_regs unless score x1 vm_regs matches 1000000000
	inline execute store success score t2 vm_regs unless score x0 vm_regs matches 0
	add	t2, t1
	jnz	t2, .LBB124_18
// %bb.17:
	inline execute store success score t1 vm_regs unless score r3 vm_regs matches 0
	add	t1, r7
	inline execute store success score r7 vm_regs unless score r5 vm_regs matches 0
	add	r7, r6
	inline execute store success score r6 vm_regs unless score r7 vm_regs matches 0
	inline execute store success score r7 vm_regs unless score t1 vm_regs matches 0
	add	r7, r6
	mov	x0, 0
	mov	x1, 1000000000
	jnz	r7, .LBB124_19
	jmp	.LBB124_20
.LBB124_18:
	mov	r6, x1
add	r6, -2147483648
	inline execute store success score r6 vm_regs unless score r6 vm_regs matches -1147483647..
	inline execute unless score x0 vm_regs matches 0 run scoreboard players set r6 vm_regs 0
	jz	r6, .LBB124_19
	jmp	.LBB124_20
// -- End function
// -- Begin function ryu_mul_shift_mod1e9_exact
ryu_mul_shift_mod1e9_exact:             // @ryu_mul_shift_mod1e9_exact
// %bb.0:
sub	rsp, 19
	mov	[rsp], x15
	mov	x15, rsp
	mov	[rsp+1], x14
	mov	x14, rsp
add	x14, 3
	div	x14, 2
	mul	x14, 2
	mov	[x14+15], x0                    // 4-byte Spill
	mov	[x14+14], x1                    // 4-byte Spill
	mov	[x14+13], x2                    // 4-byte Spill
	mov	[x14+12], x3                    // 4-byte Spill
	mov	[x14+11], x4                    // 4-byte Spill
	mov	[x14+10], x5                    // 4-byte Spill
	mov	[x14+9], x6                     // 4-byte Spill
	mov	[x14+8], x7                     // 4-byte Spill
	mov	r4, r2
	div	r4, 4
	mov	t0, [r4]
	mov	r4, r2
add	r4, 4
	div	r4, 4
	mov	t2, t0
	div	t2, 65536
	rem	t2, 65536
	mov	r5, r0
	rem	r5, 65536
	mov	r6, t2
	mov	t5, t0
	rem	t5, 65536
	mul	r6, r5
	mov	r7, t5
	mul	r7, r5
	div	r7, 65536
	rem	r7, 65536
	add	r7, r6
	mov	t3, [r4]
	mov	r6, r7
	div	r6, 65536
	rem	r6, 65536
	rem	r7, 65536
	mov	r4, r0
	div	r4, 65536
	rem	r4, 65536
	mov	t4, t5
	mul	t4, r4
	add	t4, r7
	div	t4, 65536
	rem	t4, 65536
	add	t4, r6
	mov	t1, t2
	mul	t1, r4
	add	t1, t4
	mov	x7, t0
	mov	r6, r1
	rem	r6, 65536
	mov	r7, t2
	mul	r7, r6
	mov	t4, t5
	mul	t4, r6
	div	t4, 65536
	rem	t4, 65536
	add	t4, r7
	mul	x7, r0
	mov	t6, t4
	div	t6, 65536
	rem	t6, 65536
	rem	t4, 65536
	mov	r7, r1
	div	r7, 65536
	rem	r7, 65536
	mul	t5, r7
	add	t5, t4
	div	t5, 65536
	rem	t5, 65536
	add	t5, t6
	mul	t2, r7
	mov	t4, t3
	div	t4, 65536
	rem	t4, 65536
	add	t2, t5
	mov	t6, t4
	mov	t5, t3
	rem	t5, 65536
	mul	t6, r5
	mov	t7, t5
	mul	t7, r5
	div	t7, 65536
	rem	t7, 65536
	add	t7, t6
	mul	t0, r1
	mov	t6, t7
	div	t6, 65536
	rem	t6, 65536
	rem	t7, 65536
	mov	rax, t5
	mul	rax, r4
	add	rax, t7
	div	rax, 65536
	rem	rax, 65536
	add	rax, t6
	mov	t6, t4
	mul	t6, r4
	add	t6, rax
	mov	x0, t3
	mov	t7, t4
	mul	t7, r6
	mov	rax, t5
	mul	rax, r6
	div	rax, 65536
	rem	rax, 65536
	add	rax, t7
	mul	x0, r0
	mov	t7, rax
	div	t7, 65536
	rem	t7, 65536
	rem	rax, 65536
	mul	t5, r7
	add	t5, rax
	div	t5, 65536
	rem	t5, 65536
	add	t5, t7
	mul	t4, r7
	add	t4, t5
	mul	t3, r1
	add	x0, t1
add	t1, -2147483648
	mov	t5, x0
add	t5, -2147483648
	inline execute store success score t1 vm_regs if score t5 vm_regs < t1 vm_regs
	add	x0, t0
	add	t1, t6
	mov	t0, x0
add	t0, -2147483648
	inline execute store success score t5 vm_regs if score t0 vm_regs < t5 vm_regs
	add	t5, t2
	mov	[x14], x7
	mov	[x14+1], x0
	mov	t6, t1
	add	t1, t3
add	t6, -2147483648
	mov	t2, t1
	mov	t0, r2
add	t0, 8
	div	t0, 4
	mov	t0, [t0]
add	t2, -2147483648
	inline execute store success score t3 vm_regs if score t2 vm_regs < t6 vm_regs
	add	t3, t4
	add	t1, t5
	mov	x1, t0
	mul	x1, r0
	add	x1, t1
add	t1, -2147483648
	inline execute store success score t5 vm_regs if score t1 vm_regs < t2 vm_regs
	add	t5, t3
	mov	t3, r2
add	t3, 12
	mov	t2, t0
	div	t2, 65536
	rem	t2, 65536
	div	t3, 4
	mov	t4, t2
	mov	t7, t0
	rem	t7, 65536
	mul	t4, r5
	mov	rax, t7
	mul	rax, r5
	div	rax, 65536
	rem	rax, 65536
	add	rax, t4
	mov	t6, [t3]
	mov	t3, rax
	div	t3, 65536
	rem	t3, 65536
	rem	rax, 65536
	mov	x2, t7
	mul	x2, r4
	add	x2, rax
	div	x2, 65536
	rem	x2, 65536
	add	x2, t3
	mov	t4, t2
	mul	t4, r4
	mov	t3, t2
	mul	t3, r6
	mov	rax, t7
	mul	rax, r6
	div	rax, 65536
	rem	rax, 65536
	add	rax, t3
	add	t4, x2
	mov	t3, rax
	div	t3, 65536
	rem	t3, 65536
	rem	rax, 65536
	mul	t7, r7
	add	t7, rax
	div	t7, 65536
	rem	t7, 65536
	add	t7, t3
	mul	t2, r7
	mov	t3, t6
	div	t3, 65536
	rem	t3, 65536
	add	t2, t7
	mov	t7, t3
	mov	rax, t6
	rem	rax, 65536
	mul	t7, r5
	mov	x2, rax
	mul	x2, r5
	div	x2, 65536
	rem	x2, 65536
	add	x2, t7
	mul	t0, r1
	mov	t7, x2
	div	t7, 65536
	rem	t7, 65536
	rem	x2, 65536
	mov	x3, rax
	mul	x3, r4
	add	x3, x2
	div	x3, 65536
	rem	x3, 65536
	add	x3, t7
	mov	t7, t3
	mul	t7, r4
	add	t7, x3
	mov	x3, t6
	mov	x2, t3
	mul	x2, r6
	mov	x4, rax
	mul	x4, r6
	div	x4, 65536
	rem	x4, 65536
	add	x4, x2
	mul	x3, r0
	mov	x2, x4
	div	x2, 65536
	rem	x2, 65536
	rem	x4, 65536
	mul	rax, r7
	add	rax, x4
	div	rax, 65536
	rem	rax, 65536
	add	rax, x2
	mul	t3, r7
	add	t3, rax
	mul	t6, r1
	add	x3, t4
add	t4, -2147483648
	mov	rax, x3
add	rax, -2147483648
	inline execute store success score t4 vm_regs if score rax vm_regs < t4 vm_regs
	add	t4, t7
	add	x3, t0
	mov	t0, x1
add	t0, -2147483648
	inline execute store success score t7 vm_regs if score t0 vm_regs < t1 vm_regs
	mov	x2, t5
	add	x2, t7
	add	x2, x3
add	x3, -2147483648
	inline execute store success score t1 vm_regs if score x3 vm_regs < rax vm_regs
	add	t1, t2
	mov	[x14+2], x1
	mov	[x14+3], x2
	mov	t0, x2
add	t0, -2147483648
	mov	rax, t5
add	rax, -2147483648
	mov	t2, r2
add	t2, 16
	div	t2, 4
	mov	t2, [t2]
	inline execute store success score t0 vm_regs if score t0 vm_regs < rax vm_regs
	inline execute if score x2 vm_regs = t5 vm_regs run scoreboard players operation t0 vm_regs = t7 vm_regs
	mov	t5, t4
add	t5, -2147483648
	add	t4, t6
	mov	x5, t2
	mul	x5, r0
	add	x5, t4
	mov	t6, t4
add	t6, -2147483648
	inline execute store success score t5 vm_regs if score t6 vm_regs < t5 vm_regs
	add	t5, t3
add	r2, 20
	mov	t3, t2
	div	t3, 65536
	rem	t3, 65536
	div	r2, 4
	mov	t4, t3
	mov	rax, t2
	rem	rax, 65536
	mul	t4, r5
	mov	t7, rax
	mul	t7, r5
	div	t7, 65536
	rem	t7, 65536
	add	t7, t4
	mov	t4, [r2]
	mov	r2, t7
	div	r2, 65536
	rem	r2, 65536
	rem	t7, 65536
	mov	x3, rax
	mul	x3, r4
	add	x3, t7
	div	x3, 65536
	rem	x3, 65536
	add	x3, r2
	mov	r2, t3
	mul	r2, r4
	mov	t7, t3
	mul	t7, r6
	mov	x4, rax
	mul	x4, r6
	div	x4, 65536
	rem	x4, 65536
	add	x4, t7
	add	r2, x3
	mov	t7, x4
	div	t7, 65536
	rem	t7, 65536
	rem	x4, 65536
	mul	rax, r7
	add	rax, x4
	div	rax, 65536
	rem	rax, 65536
	add	rax, t7
	mul	t3, r7
	mov	t7, t4
	div	t7, 65536
	rem	t7, 65536
	add	t3, rax
	mov	rax, t7
	mul	rax, r5
	mov	x3, t4
	rem	x3, 65536
	mul	r5, x3
	div	r5, 65536
	rem	r5, 65536
	add	r5, rax
	mul	t2, r1
	mov	rax, r5
	div	rax, 65536
	rem	rax, 65536
	rem	r5, 65536
	mov	x4, x3
	mul	x4, r4
	add	x4, r5
	div	x4, 65536
	rem	x4, 65536
	add	x4, rax
	mul	r4, t7
	add	r4, x4
	mov	r5, t7
	mul	r5, r6
	mul	r6, x3
	div	r6, 65536
	rem	r6, 65536
	add	r6, r5
	mul	r0, t4
	mov	r5, r6
	div	r5, 65536
	rem	r5, 65536
	rem	r6, 65536
	mul	x3, r7
	add	x3, r6
	div	x3, 65536
	rem	x3, 65536
	add	x3, r5
	mul	t7, r7
	add	t7, x3
	mul	t4, r1
	add	r0, r2
add	r2, -2147483648
	mov	r1, r0
add	r1, -2147483648
	inline execute store success score r2 vm_regs if score r1 vm_regs < r2 vm_regs
	add	r2, r4
	add	r0, t2
	mov	r4, x5
add	r4, -2147483648
	inline execute store success score r5 vm_regs if score r4 vm_regs < t6 vm_regs
	add	x5, t1
	add	r5, t5
	mov	r6, x5
add	r6, -2147483648
	inline execute store success score x6 vm_regs if score r6 vm_regs < r4 vm_regs
	add	x6, r5
	add	x6, r0
add	r0, -2147483648
	inline execute store success score r0 vm_regs if score r0 vm_regs < r1 vm_regs
	add	r0, t3
	mov	[x14+4], x5
	mov	[x14+5], x6
	mov	r1, r2
	add	r2, t4
add	r1, -2147483648
	mov	r4, r2
add	r4, -2147483648
	inline execute store success score r1 vm_regs if score r4 vm_regs < r1 vm_regs
	add	r2, r0
	add	r1, t7
	mov	r0, r2
add	r0, -2147483648
	inline execute store success score r4 vm_regs if score r0 vm_regs < r4 vm_regs
	add	r2, t0
	add	r4, r1
	mov	r1, r2
add	r1, -2147483648
	inline execute store success score r0 vm_regs if score r1 vm_regs < r0 vm_regs
	add	r0, r4
	mov	[x14+6], r2
	mov	[x14+7], r0
	jz	r3, .LBB125_5
// %bb.1:
	mov	x4, 0
	mov	r4, r3
add	r4, -2147483648
	mov	r1, 0
	mov	x5, 0
	mov	x6, 0
	mov	x1, 0
	mov	x2, 0
	mov	x7, 0
	mov	x0, 0
	jg	r4, -2147483393, .LBB125_24
// %bb.2:
	mov	r5, r3
	div	r5, 64
	rem	r5, 67108864
	mov	r1, r5
	mul	r1, 8
	mov	t0, x14
	mul	t0, 4
	add	t0, r1
	mov	r1, t0
	div	r1, 4
	mov	x7, [r1]
	mov	r1, t0
add	r1, 4
	div	r1, 4
	mov	x0, [r1]
	mov	r4, r3
	rem	r4, 64
	jz	r4, .LBB125_6
// %bb.3:
	mov	r1, 64
	sub	r1, r4
	mov	r6, x0
	div	r6, 1073741824
	div	r6, 2
	mov	t1, 0
	sub	t1, r6
	mov	r6, r4
	div	r6, 4
	rem	r6, 2
	mul	r6, 15
add	r6, 1
	mov	r7, r4
	div	r7, 2
	rem	r7, 2
	mul	r7, 3
add	r7, 1
	mul	r7, r6
	mov	t2, r4
	div	t2, 8
	rem	t2, 2
	mul	t2, 255
add	t2, 1
	mul	t2, r7
	mov	r6, r4
	div	r6, 16
	rem	r6, 2
	mul	r6, 65535
add	r6, 1
	mul	r6, t2
	mov	t2, -2147483648
	div	t2, r6
	mov	r7, r4
	rem	r7, 2
add	r7, 1
	div	t2, r7
	mul	t2, -2
	mul	t1, t2
	mov	t3, x0
	div	t3, r6
	div	t3, r7
	add	t3, t1
	mov	t1, 0
	sub	t1, t3
	div	r4, 32
	mul	t1, r4
	add	t1, t3
	mov	t4, x7
	div	t4, 1073741824
	div	t4, 2
	sub	x0, t4
	div	x7, r6
	div	x7, r7
	mul	x0, t2
	mov	t2, x7
	add	t2, x0
	sub	t3, t2
	mul	t3, r4
	mov	x7, t3
	add	x7, t2
	jne	r5, 3, .LBB125_8
// %bb.4:
	mov	x0, t1
	mov	x1, 0
	jle	r3, 191, .LBB125_9
	jmp	.LBB125_21
.LBB125_5:
	mov	x4, r2
	mov	r1, r0
	jmp	.LBB125_24
.LBB125_6:
	jg	r3, 191, .LBB125_7
// %bb.12:
	mov	r0, t0
add	r0, 8
	mov	r1, t0
add	r1, 12
	div	r1, 4
	mov	x2, [r1]
	div	r0, 4
	mov	x1, [r0]
	jg	r3, 127, .LBB125_7
// %bb.16:
	mov	r0, t0
add	r0, 16
add	t0, 20
	div	t0, 4
	mov	x6, [t0]
	div	r0, 4
	mov	x5, [r0]
	mov	r1, 0
	jmp	.LBB125_24
.LBB125_8:
	mov	t2, t0
add	t2, 8
	div	t2, 4
	mov	t4, [t2]
	mov	t2, t0
add	t2, 12
	div	t2, 4
	mov	t2, [t2]
	mov	t3, t4
	div	t3, 2
	mov	t5, r1
	div	t5, 4
	rem	t5, 2
	mul	t5, 15
add	t5, 1
	mov	t6, r1
	div	t6, 2
	rem	t6, 2
	mul	t6, 3
add	t6, 1
	mul	t6, t5
	mov	t5, r1
	div	t5, 8
	rem	t5, 2
	mul	t5, 255
add	t5, 1
	mul	t5, t6
	mov	t6, r1
	div	t6, 16
	rem	t6, 2
	mul	t6, 65535
add	t6, 1
	mul	t6, t5
	mov	x0, r1
	rem	x0, 2
	mov	t7, 2
	sub	t7, x0
add	x0, 1
	mul	x0, t6
	mul	t2, x0
	mul	x0, t4
	mov	t4, t3
	div	t4, 1073741824
	mul	t4, -2147483648
	sub	t3, t4
	mov	t4, 1073741824
	div	t4, t6
	div	t3, t4
	div	t3, t7
	add	t2, t3
	mov	t3, r1
	div	t3, 32
	sub	x1, x0
	mul	x1, t3
	add	x1, x0
	sub	x0, t2
	mul	x0, t3
	add	x0, t2
	mov	t4, x0
	mov	t5, t1
	call	__mcasm_and_255
	mov	t2, rax
	add	x0, t1
	mov	t4, x1
	mov	t5, x7
	call	__mcasm_and_255
	mov	t1, rax
	add	x1, x7
	sub	x1, t1
	sub	x0, t2
	mov	x7, x1
	mov	x1, 0
	jg	r3, 191, .LBB125_21
.LBB125_9:
	mov	t1, r5
add	t1, 1
	mov	t3, t1
	mul	t3, 8
	mov	t2, x14
	mul	t2, 4
	add	t2, t3
	mov	t3, t2
add	t3, 4
	div	t3, 4
	mov	t3, [t3]
	mov	t4, t2
	div	t4, 4
	mov	t4, [t4]
	mov	t5, t3
	div	t5, r6
	div	t5, r7
	mov	t6, t3
	div	t6, 1073741824
	div	t6, 2
	sub	x1, t6
	mov	t6, -2147483648
	div	t6, r6
	div	t6, r7
	mul	t6, -2
	mul	x1, t6
	add	x1, t5
	sub	x2, x1
	mul	x2, r4
	add	x2, x1
	mov	t5, t4
	div	t5, r6
	div	t5, r7
	div	t4, 1073741824
	div	t4, 2
	sub	t3, t4
	mul	t3, t6
	add	t3, t5
	sub	x1, t3
	mul	x1, r4
	add	x1, t3
	jne	t1, 3, .LBB125_14
// %bb.10:
	jg	r3, 127, .LBB125_7
// %bb.17:
	mov	r3, t0
add	r3, 20
	div	r3, 4
	mov	r3, [r3]
	mov	t1, t0
add	t1, 16
	div	t1, 4
	mov	t1, [t1]
	mov	t2, r3
	div	t2, 1073741824
	div	t2, 2
	mov	t3, 0
	sub	t3, t2
	mov	t2, -2147483648
	div	t2, r6
	div	t2, r7
	mul	t2, -2
	mul	t3, t2
	mov	x5, r3
	div	x5, r6
	div	x5, r7
	add	x5, t3
	sub	x6, x5
	mul	x6, r4
	add	x6, x5
	mov	t3, t1
	div	t3, 1073741824
	div	t3, 2
	sub	r3, t3
	mul	r3, t2
	div	t1, r6
	div	t1, r7
	add	t1, r3
	sub	x5, t1
	mul	x5, r4
	add	x5, t1
	jmp	.LBB125_20
.LBB125_14:
	mov	t1, t2
add	t1, 8
	div	t1, 4
	mov	t1, [t1]
add	t2, 12
	div	t2, 4
	mov	t3, t1
	div	t3, 2
	mov	t2, [t2]
	mov	t4, t3
	div	t4, 1073741824
	mul	t4, -2147483648
	sub	t3, t4
	mov	t4, r1
	div	t4, 4
	rem	t4, 2
	mul	t4, 15
add	t4, 1
	mov	t5, r1
	div	t5, 2
	rem	t5, 2
	mul	t5, 3
add	t5, 1
	mul	t5, t4
	mov	t4, r1
	div	t4, 8
	rem	t4, 2
	mul	t4, 255
add	t4, 1
	mul	t4, t5
	mov	t5, r1
	div	t5, 16
	rem	t5, 2
	mul	t5, 65535
add	t5, 1
	mul	t5, t4
	mov	t4, 1073741824
	div	t4, t5
	div	t3, t4
	mov	t4, r1
	rem	t4, 2
	mov	t6, 2
	sub	t6, t4
	div	t3, t6
add	t4, 1
	mul	t4, t5
	mov	t5, t2
	mul	t5, t4
	add	t5, t3
	mul	t4, t1
	mov	t3, r1
	div	t3, 32
	mov	x3, 0
	sub	x3, t4
	mul	x3, t3
	add	x3, t4
	mov	x4, t4
	sub	x4, t5
	mul	x4, t3
	add	x4, t5
	mov	t4, x4
	mov	t5, x2
	call	__mcasm_and_255
	mov	x6, rax
	add	x2, x4
	sub	x2, x6
	mov	t4, x3
	mov	t5, x1
	call	__mcasm_and_255
	mov	x4, rax
	add	x1, x3
	sub	x1, x4
	jle	r3, 127, .LBB125_18
// %bb.15:
	mov	x6, 0
	jmp	.LBB125_21
.LBB125_18:
	mov	r3, t2
	div	r3, 1073741824
	div	r3, 2
	mov	x4, 0
	mov	t3, 0
	sub	t3, r3
	mov	r3, -2147483648
	div	r3, r6
	div	r3, r7
	mul	r3, -2
	mul	t3, r3
	mov	x5, t2
	div	x5, r6
	div	x5, r7
	add	x5, t3
	mov	x6, 0
	sub	x6, x5
	mul	x6, r4
	add	x6, x5
	mov	t3, t1
	div	t3, 1073741824
	div	t3, 2
	sub	t2, t3
	mul	t2, r3
	div	t1, r6
	div	t1, r7
	add	t1, t2
	sub	x5, t1
	mul	x5, r4
	add	x5, t1
	jne	r5, 1, .LBB125_20
.LBB125_7:
	mov	r1, 0
	jmp	.LBB125_24
.LBB125_20:
	mov	r3, t0
add	r3, 24
	div	r3, 4
	mov	t1, [r3]
add	t0, 28
	div	t0, 4
	mov	r3, [t0]
	mov	t0, t1
	div	t0, 2
	mov	t2, r1
	div	t2, 4
	rem	t2, 2
	mul	t2, 15
add	t2, 1
	mov	t3, r1
	div	t3, 2
	rem	t3, 2
	mul	t3, 3
add	t3, 1
	mul	t3, t2
	mov	t2, r1
	div	t2, 8
	rem	t2, 2
	mul	t2, 255
add	t2, 1
	mul	t2, t3
	mov	t3, r1
	div	t3, 16
	rem	t3, 2
	mul	t3, 65535
add	t3, 1
	mul	t3, t2
	mov	t2, r1
	rem	t2, 2
	mov	t4, 2
	sub	t4, t2
add	t2, 1
	mul	t2, t3
	mul	r3, t2
	mul	t2, t1
	mov	t1, t0
	div	t1, 1073741824
	mul	t1, -2147483648
	sub	t0, t1
	mov	t1, 1073741824
	div	t1, t3
	div	t0, t1
	div	t0, t4
	add	r3, t0
	div	r1, 32
	mov	t0, 0
	sub	t0, t2
	mul	t0, r1
	add	t0, t2
	sub	t2, r3
	mul	t2, r1
	add	t2, r3
	mov	t4, t2
	mov	t5, x6
	call	__mcasm_and_255
	mov	r1, rax
	add	t2, x6
	sub	t2, r1
	mov	t4, t0
	mov	t5, x5
	call	__mcasm_and_255
	mov	r1, rax
	add	t0, x5
	sub	t0, r1
	mov	x5, t0
	mov	x6, t2
.LBB125_21:
	mov	r1, 0
	jz	r5, .LBB125_23
// %bb.22:
	mov	x4, 0
	jmp	.LBB125_24
.LBB125_23:
	mov	r3, r0
	div	r3, 1073741824
	div	r3, 2
	mov	r5, 0
	sub	r5, r3
	mov	r3, -2147483648
	div	r3, r6
	div	r3, r7
	mul	r3, -2
	mul	r5, r3
	mov	x4, r0
	div	x4, r6
	div	x4, r7
	add	x4, r5
	sub	r1, x4
	mul	r1, r4
	add	r1, x4
	mov	r5, r2
	div	r5, 1073741824
	div	r5, 2
	sub	r0, r5
	mul	r0, r3
	div	r2, r6
	div	r2, r7
	add	r2, r0
	sub	x4, r2
	mul	x4, r4
	add	x4, r2
.LBB125_24:
	mov	x3, x4
	div	x3, 512
	mov	r2, 0
	mov	r3, 1000000000
	mul	x3, 512
	mov	r0, x4
	call	__umoddi3
	mov	r1, t0
	rem	r1, 1073741824
	mov	r2, 1000000000
	mov	r3, 0
	mov	r0, x3
	call	__udivdi3
	mul	rax, -1000000000
	add	x4, rax
	mov	x3, x5
	div	x3, 512
	mov	r2, 1000000000
	mov	r3, 0
	mul	x3, 512
	mov	r0, x6
	mov	r1, x4
	call	__udivdi3
	mul	rax, -1000000000
	add	x6, rax
	mov	r2, 1000000000
	mov	r3, 0
	mov	r0, x3
	mov	r1, x6
	call	__udivdi3
	mul	rax, -1000000000
	add	x5, rax
	mov	x3, x1
	div	x3, 512
	mov	r2, 1000000000
	mov	r3, 0
	mul	x3, 512
	mov	r0, x2
	mov	r1, x5
	call	__udivdi3
	mul	rax, -1000000000
	add	x2, rax
	mov	r2, 1000000000
	mov	r3, 0
	mov	r0, x3
	mov	r1, x2
	call	__udivdi3
	mul	rax, -1000000000
	add	x1, rax
	mov	x2, x7
	div	x2, 512
	mov	r2, 1000000000
	mov	r3, 0
	mul	x2, 512
	mov	r0, x0
	mov	r1, x1
	call	__udivdi3
	mul	rax, -1000000000
	add	x0, rax
	mov	r2, 1000000000
	mov	r3, 0
	mov	r0, x2
	mov	r1, x0
	call	__udivdi3
	mul	rax, -1000000000
	add	rax, x7
	mov	x7, [x14+8]                     // 4-byte Reload
	mov	x6, [x14+9]                     // 4-byte Reload
	mov	x5, [x14+10]                    // 4-byte Reload
	mov	x4, [x14+11]                    // 4-byte Reload
	mov	x3, [x14+12]                    // 4-byte Reload
	mov	x2, [x14+13]                    // 4-byte Reload
	mov	x1, [x14+14]                    // 4-byte Reload
	mov	x0, [x14+15]                    // 4-byte Reload
	mov	rsp, x15
	mov	x14, [rsp+1]
	mov	x15, [rsp]
add	rsp, 19
	ret
// -- End function
// -- Begin function ryu_fill_pow10_split_2_exp
ryu_fill_pow10_split_2_exp:             // @ryu_fill_pow10_split_2_exp
// %bb.0:
sub	rsp, 89
	mov	[rsp+88], x0                    // 4-byte Spill
	mov	[rsp+87], x1                    // 4-byte Spill
	mov	[rsp+86], x2                    // 4-byte Spill
	mov	[rsp+85], x3                    // 4-byte Spill
	mov	x0, r2
	mov	x2, r1
	mov	x1, r0
	mov	[rsp+58], -255
	mov	[rsp+60], 0
	mov	[rsp+59], 0
	mov	[rsp+62], 0
	mov	[rsp+61], 0
	mov	[rsp+64], 0
	mov	[rsp+63], 0
	mov	[rsp+66], -2147483648
	mov	[rsp+65], 0
	mov	[rsp+49], -255
	mov	[rsp+51], 0
	mov	[rsp+50], 0
	mov	[rsp+53], 0
	mov	[rsp+52], 0
	mov	[rsp+55], 0
	mov	[rsp+54], 0
	mov	[rsp+57], -2147483648
	mov	[rsp+56], 0
	mov	[rsp+76], -226
	mov	[rsp+78], 0
	mov	[rsp+77], 0
	mov	[rsp+80], 0
	mov	[rsp+79], 0
	mov	[rsp+82], 0
	mov	[rsp+81], 0
	mov	[rsp+84], -294967296
	mov	[rsp+83], 0
	mov	r0, x2
	rem	r0, 2
	jz	r0, .LBB126_3
.LBB126_2:
	mov	r0, [rsp+49]
	mov	[rsp+40], r0
	mov	r0, [rsp+50]
	mov	[rsp+41], r0
	mov	r0, [rsp+51]
	mov	[rsp+42], r0
	mov	r0, [rsp+52]
	mov	[rsp+43], r0
	mov	r0, [rsp+53]
	mov	[rsp+44], r0
	mov	r0, [rsp+54]
	mov	[rsp+45], r0
	mov	r0, [rsp+55]
	mov	[rsp+46], r0
	mov	r0, [rsp+56]
	mov	[rsp+47], r0
	mov	r0, [rsp+57]
	mov	[rsp+48], r0
	mov	r0, [rsp+84]
	mov	[rsp+39], r0
	mov	r0, [rsp+83]
	mov	[rsp+38], r0
	mov	r0, [rsp+82]
	mov	[rsp+37], r0
	mov	r0, [rsp+81]
	mov	[rsp+36], r0
	mov	r0, [rsp+80]
	mov	[rsp+35], r0
	mov	r0, [rsp+79]
	mov	[rsp+34], r0
	mov	r0, [rsp+78]
	mov	[rsp+33], r0
	mov	r0, [rsp+77]
	mov	[rsp+32], r0
	mov	r0, [rsp+76]
	mov	[rsp+31], r0
	mov	r0, rsp
	mul	r0, 4
add	r0, 268
	mov	r1, rsp
	mul	r1, 4
add	r1, 160
	mov	r2, rsp
	mul	r2, 4
add	r2, 124
	call	ryu_dyadic256_quick_mul
	mov	r0, [rsp+75]
	mov	[rsp+57], r0
	mov	r0, [rsp+74]
	mov	r1, [rsp+73]
	mov	r2, [rsp+72]
	mov	r3, [rsp+71]
	mov	[rsp+56], r0
	mov	[rsp+55], r1
	mov	[rsp+54], r2
	mov	[rsp+53], r3
	mov	r0, [rsp+70]
	mov	r1, [rsp+69]
	mov	r2, [rsp+68]
	mov	r3, [rsp+67]
	mov	[rsp+52], r0
	mov	[rsp+51], r1
	mov	[rsp+50], r2
	mov	[rsp+49], r3
.LBB126_3:                              // =>This Inner Loop Header: Depth=1
	div	x2, 2
	mov	r0, x2
	div	r0, 1073741824
	mul	r0, -2147483648
	sub	x2, r0
	jz	x2, .LBB126_5
// %bb.4:                               //   in Loop: Header=BB126_3 Depth=1
	mov	r0, [rsp+76]
	mov	[rsp+22], r0
	mov	r0, [rsp+77]
	mov	[rsp+23], r0
	mov	r0, [rsp+78]
	mov	[rsp+24], r0
	mov	r0, [rsp+79]
	mov	[rsp+25], r0
	mov	r0, [rsp+80]
	mov	[rsp+26], r0
	mov	r0, [rsp+81]
	mov	[rsp+27], r0
	mov	r0, [rsp+82]
	mov	[rsp+28], r0
	mov	r0, [rsp+83]
	mov	[rsp+29], r0
	mov	r0, [rsp+84]
	mov	[rsp+30], r0
	mov	r0, [rsp+84]
	mov	[rsp+21], r0
	mov	r0, [rsp+83]
	mov	[rsp+20], r0
	mov	r0, [rsp+82]
	mov	[rsp+19], r0
	mov	r0, [rsp+81]
	mov	[rsp+18], r0
	mov	r0, [rsp+80]
	mov	[rsp+17], r0
	mov	r0, [rsp+79]
	mov	[rsp+16], r0
	mov	r0, [rsp+78]
	mov	[rsp+15], r0
	mov	r0, [rsp+77]
	mov	[rsp+14], r0
	mov	r0, [rsp+76]
	mov	[rsp+13], r0
	mov	r0, rsp
	mul	r0, 4
add	r0, 268
	mov	r1, rsp
	mul	r1, 4
add	r1, 88
	mov	r2, rsp
	mul	r2, 4
add	r2, 52
	call	ryu_dyadic256_quick_mul
	mov	r0, [rsp+75]
	mov	[rsp+84], r0
	mov	r0, [rsp+74]
	mov	r1, [rsp+73]
	mov	r2, [rsp+72]
	mov	r3, [rsp+71]
	mov	[rsp+83], r0
	mov	[rsp+82], r1
	mov	[rsp+81], r2
	mov	[rsp+80], r3
	mov	r0, [rsp+70]
	mov	r1, [rsp+69]
	mov	r2, [rsp+68]
	mov	r3, [rsp+67]
	mov	[rsp+79], r0
	mov	[rsp+78], r1
	mov	[rsp+77], r2
	mov	[rsp+76], r3
	mov	r0, x2
	rem	r0, 2
	jnz	r0, .LBB126_2
	jmp	.LBB126_3
.LBB126_5:
	mov	r0, [rsp+49]
	mov	r1, [rsp+50]
	mov	[rsp+58], r0
	mov	[rsp+59], r1
	mov	r0, [rsp+51]
	mov	r1, [rsp+52]
	mov	r2, [rsp+53]
	mov	r3, [rsp+54]
	mov	[rsp+60], r0
	mov	[rsp+61], r1
	mov	[rsp+62], r2
	mov	[rsp+63], r3
	mov	r0, [rsp+55]
	mov	r1, [rsp+56]
	mov	r2, [rsp+57]
	mov	r3, [rsp+58]
	mov	[rsp+64], r0
	mov	[rsp+65], r1
	mov	[rsp+66], r2
	sub	r3, x1
add	r3, 128
	mov	[rsp+58], r3
	mov	r0, [rsp+59]
	mov	[rsp+5], r0
	mov	r0, [rsp+60]
	mov	[rsp+6], r0
	mov	r0, [rsp+61]
	mov	[rsp+7], r0
	mov	r0, [rsp+62]
	mov	[rsp+8], r0
	mov	r0, [rsp+63]
	mov	[rsp+9], r0
	mov	r0, [rsp+64]
	mov	[rsp+10], r0
	mov	r0, [rsp+65]
	mov	[rsp+11], r0
	mov	r0, [rsp+66]
	mov	[rsp+12], r0
	mov	[rsp+4], r3
	mov	r0, rsp
	mul	r0, 4
add	r0, 304
	mov	r1, rsp
	mul	r1, 4
add	r1, 16
	call	ryu_dyadic256_as_mantissa_type
	mov	r5, [rsp+77]
	mov	r6, [rsp+76]
	mov	r4, [rsp+79]
	mov	r0, [rsp+78]
	mov	r1, [rsp+83]
	mov	x2, [rsp+82]
	mov	x1, [rsp+81]
	mov	x3, [rsp+80]
	inline execute store success score r2 vm_regs unless score r1 vm_regs matches 0
	inline execute store success score r3 vm_regs unless score x2 vm_regs matches 0
	add	r3, r2
	jz	r3, .LBB126_6
.LBB126_9:
	mov	r2, 1000000000
	mov	r3, 0
	mov	[rsp+3], x0                     // 4-byte Spill
	mov	[rsp+2], r0                     // 4-byte Spill
	mov	[rsp+1], r4                     // 4-byte Spill
	mov	[rsp], r5                       // 4-byte Spill
	mov	x0, r6
	mov	r0, x2
	call	__udivdi3
	mul	rax, -1000000000
	add	x2, rax
	mov	r2, 1000000000
	mov	r3, 0
	mov	r0, x1
	mov	r1, x2
	call	__udivdi3
	mul	rax, -1000000000
	add	x1, rax
	mov	r0, x3
	div	r0, 512
	mul	r0, 512
	mov	r2, 1000000000
	mov	r3, 0
	mov	r1, x1
	call	__udivdi3
	mov	r6, x0
	mov	r5, [rsp]                       // 4-byte Reload
	mov	r4, [rsp+1]                     // 4-byte Reload
	mov	r0, [rsp+2]                     // 4-byte Reload
	mov	x0, [rsp+3]                     // 4-byte Reload
	mul	rax, -1000000000
	add	x3, rax
	mov	x1, 0
.LBB126_10:
	mov	r1, x0
	div	r1, 4
	mov	[r1], r6
	mov	r1, x0
add	r1, 4
	div	r1, 4
	mov	[r1], r5
	mov	r1, x0
add	r1, 8
	mov	r2, x0
add	r2, 12
	div	r2, 4
	mov	[r2], r4
	div	r1, 4
	mov	[r1], r0
	mov	r0, x0
add	r0, 16
add	x0, 20
	div	x0, 4
	mov	[x0], x1
	div	r0, 4
	mov	[r0], x3
	mov	x3, [rsp+85]                    // 4-byte Reload
	mov	x2, [rsp+86]                    // 4-byte Reload
	mov	x1, [rsp+87]                    // 4-byte Reload
	mov	x0, [rsp+88]                    // 4-byte Reload
add	rsp, 89
	ret
.LBB126_6:
	inline execute store success score r2 vm_regs unless score x3 vm_regs matches 1000000000
	inline execute store success score r3 vm_regs unless score x1 vm_regs matches 0
	add	r3, r2
	jnz	r3, .LBB126_8
// %bb.7:
	inline execute store success score r2 vm_regs unless score r5 vm_regs matches 0
	inline execute store success score r3 vm_regs unless score r4 vm_regs matches 0
	add	r3, r2
	inline execute store success score r2 vm_regs unless score r6 vm_regs matches 0
	inline execute store success score r7 vm_regs unless score r0 vm_regs matches 0
	add	r7, r2
	inline execute store success score r2 vm_regs unless score r7 vm_regs matches 0
	inline execute store success score r3 vm_regs unless score r3 vm_regs matches 0
	add	r3, r2
	mov	x1, 0
	mov	x3, 1000000000
	jnz	r3, .LBB126_9
	jmp	.LBB126_10
.LBB126_8:
	mov	r2, x3
add	r2, -2147483648
	inline execute store success score r2 vm_regs unless score r2 vm_regs matches -1147483647..
	inline execute unless score x1 vm_regs matches 0 run scoreboard players set r2 vm_regs 0
	jz	r2, .LBB126_9
	jmp	.LBB126_10
// -- End function
// -- Begin function d2exp_buffered_n
d2exp_buffered_n:                       // @d2exp_buffered_n
// %bb.0:                               // %memcpy.exit
sub	rsp, 27
	mov	[rsp], x15
	mov	x15, rsp
	mov	[rsp+1], x14
	mov	x14, rsp
add	x14, 3
	div	x14, 2
	mul	x14, 2
	mov	[x14+23], x0                    // 4-byte Spill
	mov	[x14+22], x1                    // 4-byte Spill
	mov	[x14+21], x2                    // 4-byte Spill
	mov	[x14+20], x3                    // 4-byte Spill
	mov	[x14+19], x4                    // 4-byte Spill
	mov	[x14+18], x5                    // 4-byte Spill
	mov	[x14+17], x6                    // 4-byte Spill
	mov	[x14+16], x7                    // 4-byte Spill
	mov	[x14+15], x8                    // 4-byte Spill
	mov	[x14+14], x9                    // 4-byte Spill
	mov	[x14+13], x10                   // 4-byte Spill
	mov	[x14+12], x11                   // 4-byte Spill
	mov	[x14+11], x12                   // 4-byte Spill
	mov	[x14+10], x13                   // 4-byte Spill
	mov	x0, r3
	mov	x2, r0
	mov	x3, r1
	mov	r3, r1
	div	r3, 1048576
	rem	r3, 2048
	rem	x3, 1048576
	jne	r3, 2047, .LBB127_3
// %bb.1:
	inline execute store success score r0 vm_regs unless score x2 vm_regs matches 0
	inline execute store success score r2 vm_regs unless score x3 vm_regs matches 0
	add	r2, r0
	jz	r2, .LBB127_17
// %bb.2:                               // %memcpy.exit63.loopexit184
	mov	r1, x0
add	r1, 1
	mov	r0, x0
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r2, x0
	rem	r2, 4
	div	r2, 2
	mov	r3, x0
	div	r3, 4
	mov	r4, [r3]
	mul	r2, 65535
add	r2, 1
	mul	r2, r0
	mov	r0, 110
	mov	r5, r4
	div	r5, r2
	rem	r5, 256
	mov	r6, 110
	sub	r6, r5
	mul	r6, r2
	add	r6, r4
	mov	[r3], r6
add	x0, 2
	mov	r2, r1
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r1
	rem	r3, 4
	div	r3, 2
	div	r1, 4
	mov	r4, [r1]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	mov	r2, 97
	mov	r5, r4
	div	r5, r3
	rem	r5, 256
	sub	r2, r5
	mul	r2, r3
	add	r2, r4
	mov	[r1], r2
	mov	r1, x0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, x0
	rem	r2, 4
	div	x0, 4
	mov	r3, [x0]
	div	r2, 2
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	mov	r1, r3
	div	r1, r2
	rem	r1, 256
	sub	r0, r1
	mul	r0, r2
	add	r0, r3
	mov	[x0], r0
	mov	r0, 3
	jmp	.LBB127_203
.LBB127_3:
	inline execute store success score r0 vm_regs unless score x2 vm_regs matches 0
	inline execute store success score r4 vm_regs unless score x3 vm_regs matches 0
	add	r4, r0
	jnz	r4, .LBB127_13
// %bb.4:
	jnz	r3, .LBB127_13
// %bb.5:
	mov	r3, 0
	jg	r1, -1, .LBB127_7
// %bb.6:
	mov	r0, x0
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r1, x0
	rem	r1, 4
	div	r1, 2
	mov	r3, x0
	div	r3, 4
	mov	r4, [r3]
	mul	r1, 65535
add	r1, 1
	mul	r1, r0
	mov	r0, 45
	mov	r5, r4
	div	r5, r1
	rem	r5, 256
	sub	r0, r5
	mul	r0, r1
	add	r0, r4
	mov	[r3], r0
	mov	r3, 1
.LBB127_7:
	mov	r0, r3
	mov	r5, x0
	add	r5, r3
add	r0, 1
	mov	r1, r5
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r4, r5
	rem	r4, 4
	div	r4, 2
	mov	r6, r5
	div	r6, 4
	mov	r7, [r6]
	mul	r4, 65535
add	r4, 1
	mul	r4, r1
	mov	r1, 48
	mov	t0, r7
	div	t0, r4
	rem	t0, 256
	mov	t1, 48
	sub	t1, t0
	mul	t1, r4
	add	t1, r7
	mov	[r6], t1
	jz	r2, .LBB127_136
// %bb.8:
	add	r0, x0
add	r3, 2
	mov	r4, r0
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r6, r0
	rem	r6, 4
	div	r6, 2
	div	r0, 4
	mov	r7, [r0]
	mul	r6, 65535
add	r6, 1
	mul	r6, r4
	mov	r4, 46
	mov	t0, r7
	div	t0, r6
	rem	t0, 256
	sub	r4, t0
	mul	r4, r6
	mov	r6, x0
	add	r6, r3
	add	r4, r7
	mov	r7, r6
	rem	r7, 4
	mov	[r0], r4
	jz	r7, .LBB127_126
// %bb.9:                               // %.preheader101.preheader
add	r5, 3
	mov	r0, r2
.LBB127_10:                             // %.preheader101
                                        // =>This Inner Loop Header: Depth=1
	jz	r0, .LBB127_135
// %bb.11:                              //   in Loop: Header=BB127_10 Depth=1
add	r0, -1
	mov	r4, r6
add	r4, 1
	mov	r7, r6
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r6
	rem	t0, 4
	div	r6, 4
	mov	t1, [r6]
	div	t0, 2
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	mov	r7, t1
	div	r7, t0
	rem	r7, 256
	mov	t2, 48
	sub	t2, r7
	mul	t2, t0
	add	t2, t1
	mov	[r6], t2
	mov	r7, r5
	rem	r7, 4
add	r5, 1
	mov	r6, r4
	jnz	r7, .LBB127_10
// %bb.12:                              // %.loopexit7.i
	mov	r5, r0
add	r5, -2147483648
	jge	r5, -2147483644, .LBB127_127
	jmp	.LBB127_132
.LBB127_13:
	jz	r3, .LBB127_15
// %bb.14:
add	x3, 1048576
.LBB127_15:
	jz	r3, .LBB127_20
// %bb.16:
add	r3, -1075
	jmp	.LBB127_21
.LBB127_17:
	mov	r0, 8
	jg	r1, -1, .LBB127_19
// %bb.18:
	mov	r0, x0
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r2, x0
	rem	r2, 4
	div	r2, 2
	mov	r3, x0
	div	r3, 4
	mov	r4, [r3]
	mul	r2, 65535
add	r2, 1
	mul	r2, r0
	mov	r0, 45
	mov	r5, r4
	div	r5, r2
	rem	r5, 256
	sub	r0, r5
	mul	r0, r2
	add	r0, r4
	mov	[r3], r0
	mov	r0, 9
.LBB127_19:                             // %memcpy.exit63.loopexit
	div	r1, 1073741824
	div	r1, 2
	sub	x0, r1
	mov	r2, x0
add	r2, 1
	mov	r1, x0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r3, x0
	rem	r3, 4
	div	r3, 2
	mov	r4, x0
	div	r4, 4
	mov	r5, [r4]
	mul	r3, 65535
add	r3, 1
	mul	r3, r1
	mov	r1, 73
	mov	r6, r5
	div	r6, r3
	rem	r6, 256
	sub	r1, r6
	mul	r1, r3
	add	r1, r5
	mov	[r4], r1
	mov	r3, x0
add	r3, 2
	mov	r1, r2
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r4, r2
	rem	r4, 4
	div	r4, 2
	div	r2, 4
	mov	r5, [r2]
	mul	r4, 65535
add	r4, 1
	mul	r4, r1
	mov	r1, 110
	mov	r6, r5
	div	r6, r4
	rem	r6, 256
	mov	r7, 110
	sub	r7, r6
	mul	r7, r4
	add	r7, r5
	mov	[r2], r7
	mov	r4, x0
add	r4, 3
	mov	r2, r3
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r5, r3
	rem	r5, 4
	div	r5, 2
	div	r3, 4
	mov	r6, [r3]
	mul	r5, 65535
add	r5, 1
	mul	r5, r2
	mov	r2, 102
	mov	r7, r6
	div	r7, r5
	rem	r7, 256
	sub	r2, r7
	mul	r2, r5
	add	r2, r6
	mov	[r3], r2
	mov	r3, x0
add	r3, 4
	mov	r2, r4
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r5, r4
	rem	r5, 4
	div	r5, 2
	div	r4, 4
	mov	r6, [r4]
	mul	r5, 65535
add	r5, 1
	mul	r5, r2
	mov	r2, 105
	mov	r7, r6
	div	r7, r5
	rem	r7, 256
	mov	t0, 105
	sub	t0, r7
	mul	t0, r5
	add	t0, r6
	mov	[r4], t0
	mov	r4, x0
add	r4, 5
	mov	r5, r3
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r3
	rem	r6, 4
	div	r3, 4
	mov	r7, [r3]
	div	r6, 2
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	mov	r5, r7
	div	r5, r6
	rem	r5, 256
	sub	r1, r5
	mul	r1, r6
	add	r1, r7
	mov	[r3], r1
	mov	r1, x0
add	r1, 6
	mov	r3, r4
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r5, r4
	rem	r5, 4
	div	r4, 4
	mov	r6, [r4]
	div	r5, 2
	mul	r5, 65535
add	r5, 1
	mul	r5, r3
	mov	r3, r6
	div	r3, r5
	rem	r3, 256
	sub	r2, r3
	mul	r2, r5
	add	r2, r6
	mov	[r4], r2
add	x0, 7
	mov	r2, r1
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r1
	rem	r3, 4
	div	r3, 2
	div	r1, 4
	mov	r4, [r1]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	mov	r2, 116
	mov	r5, r4
	div	r5, r3
	rem	r5, 256
	sub	r2, r5
	mul	r2, r3
	add	r2, r4
	mov	[r1], r2
	mov	r1, x0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, x0
	rem	r2, 4
	div	r2, 2
	div	x0, 4
	mov	r3, [x0]
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	mov	r1, 121
	mov	r4, r3
	div	r4, r2
	rem	r4, 256
	sub	r1, r4
	mul	r1, r2
	add	r1, r3
	mov	[x0], r1
	jmp	.LBB127_203
.LBB127_20:
	mov	r3, -1074
.LBB127_21:
	mov	x4, 0
	mov	[x14+2], r2                     // 4-byte Spill
	mov	r0, r2
add	r0, 1
	mov	x9, 0
	jg	r1, -1, .LBB127_23
// %bb.22:
	mov	r1, x0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, x0
	rem	r2, 4
	div	r2, 2
	mov	r4, x0
	div	r4, 4
	mov	r5, [r4]
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	mov	r1, 45
	mov	r6, r5
	div	r6, r2
	rem	r6, 256
	sub	r1, r6
	mul	r1, r2
	add	r1, r5
	mov	[r4], r1
	mov	x9, 1
.LBB127_23:
	mov	[x14], r0                       // 4-byte Spill
	mov	x10, r0
add	x10, -2147483648
	mov	[x14+1], r3                     // 4-byte Spill
	jl	r3, -52, .LBB127_70
// %bb.24:
	mov	x5, r3
	inline execute if score r3 vm_regs matches ..0 run scoreboard players set x5 vm_regs 0
	mov	x6, x5
	mul	x6, 78913
	div	x6, 262144
	rem	x6, 16384
	mul	x6, 7282
add	x6, 182050
	div	x6, 65536
	mov	x7, x5
	sub	x7, r3
add	x7, 128
	mov	x11, 0
	mov	r0, mcasm_static_a30110c89fa4a7c072b32693b6050d1a
	mul	r0, 4
	mov	[x14+3], r0                     // 4-byte Spill
	mov	x1, 0
	jmp	.LBB127_28
.LBB127_25:                             // %memcpy.exit66
                                        //   in Loop: Header=BB127_28 Depth=1
	mov	r3, rax
	div	r3, 2
	mov	r2, r3
	div	r2, 1073741824
	mul	r2, -2147483648
	sub	r3, r2
	mov	r2, r3
	div	r2, 10000
	mov	r5, r2
	mul	r5, 2
	mul	r2, 20000
	mov	r4, rax
	sub	r4, r2
add	r4, -2147483648
	inline execute store success score r4 vm_regs if score r4 vm_regs matches -2147473648..
	add	r4, r5
	mov	r2, r4
	mul	r2, -10000
	add	r2, rax
	mov	r5, r2
	div	r5, 2
	mov	r6, r5
	div	r6, 1073741824
	mul	r6, -2147483648
	sub	r5, r6
	div	r5, 100
	mov	r6, r5
	mul	r6, 2
	mul	r5, 200
	mov	r7, r2
	sub	r7, r5
add	r7, -2147483648
	inline execute store success score r5 vm_regs if score r7 vm_regs matches -2147483548..
	add	r5, r6
	mov	t0, r0
	mov	r6, r5
	mul	r6, -100
	add	r6, r2
	mul	r6, 2
	mov	r2, [x14+3]                     // 4-byte Reload
	add	r6, r2
add	t0, 7
	mov	r7, r6
add	r7, 1
	mov	t1, r6
	rem	t1, 2
	mul	t1, 255
add	t1, 1
	mov	t2, r6
	rem	t2, 4
	div	t2, 2
	div	r6, 4
	mov	t3, [r6]
	mul	t2, 65535
add	t2, 1
	mul	t2, t1
	div	t3, t2
	rem	t3, 256
	mov	r6, r0
add	r6, 8
	rem	t3, 256
	mov	t1, t0
	rem	t1, 2
	mul	t1, 255
add	t1, 1
	mov	t2, t0
	rem	t2, 4
	div	t0, 4
	mov	t4, [t0]
	div	t2, 2
	mul	t2, 65535
add	t2, 1
	mul	t2, t1
	mov	t1, t4
	div	t1, t2
	rem	t1, 256
	sub	t3, t1
	mul	t3, t2
	add	t3, t4
	mov	[t0], t3
	mov	t0, r7
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r7
	rem	t1, 4
	div	t1, 2
	div	r7, 4
	mov	r7, [r7]
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	div	r7, t1
	rem	r7, 256
	rem	r7, 256
	mov	t0, r6
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r6
	rem	t1, 4
	div	r6, 4
	mov	t2, [r6]
	div	t1, 2
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	mov	t0, t2
	div	t0, t1
	rem	t0, 256
	sub	r7, t0
	mul	r7, t1
	add	r7, t2
	mov	[r6], r7
	mov	r7, r0
	mul	r5, 2
	add	r5, r2
add	r7, 5
	mov	r6, r5
add	r6, 1
	mov	t0, r5
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r5
	rem	t1, 4
	div	t1, 2
	div	r5, 4
	mov	t2, [r5]
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	div	t2, t1
	rem	t2, 256
	mov	r5, r0
add	r5, 6
	rem	t2, 256
	mov	t0, r7
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r7
	rem	t1, 4
	div	r7, 4
	mov	t3, [r7]
	div	t1, 2
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	mov	t0, t3
	div	t0, t1
	rem	t0, 256
	sub	t2, t0
	mul	t2, t1
	add	t2, t3
	mov	[r7], t2
	mov	r7, r6
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r6
	rem	t0, 4
	div	t0, 2
	div	r6, 4
	mov	r6, [r6]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	div	r6, t0
	rem	r6, 256
	rem	r6, 256
	mov	r7, r5
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r5
	rem	t0, 4
	div	r5, 4
	mov	t1, [r5]
	div	t0, 2
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	mov	r7, t1
	div	r3, 100000000
	div	r7, t0
	mov	t2, r3
	mul	t2, 2
	mul	r3, 200000000
	sub	rax, r3
add	rax, -2147483648
	inline execute store success score r3 vm_regs if score rax vm_regs matches -2047483648..
	add	r3, t2
	rem	r7, 256
	mov	t2, r3
	mul	t2, -10000
	add	t2, r4
	sub	r6, r7
	mov	r4, t2
	div	r4, 2
	mul	r6, t0
	mov	r7, r4
	div	r7, 1073741824
	mul	r7, -2147483648
	sub	r4, r7
	div	r4, 100
	add	r6, t1
	mov	r7, r4
	mul	r7, 2
	mul	r4, 200
	mov	t0, t2
	sub	t0, r4
add	t0, -2147483648
	inline execute store success score r4 vm_regs if score t0 vm_regs matches -2147483548..
	add	r4, r7
	mov	[r5], r6
	mov	r5, r4
	mul	r5, -100
	add	r5, t2
	mul	r5, 2
	mov	r7, r0
	add	r5, r2
add	r7, 3
	mov	r6, r5
add	r6, 1
	mov	t0, r5
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r5
	rem	t1, 4
	div	t1, 2
	div	r5, 4
	mov	t2, [r5]
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	div	t2, t1
	rem	t2, 256
	mov	r5, r0
add	r5, 4
	rem	t2, 256
	mov	t0, r7
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r7
	rem	t1, 4
	div	r7, 4
	mov	t3, [r7]
	div	t1, 2
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	mov	t0, t3
	div	t0, t1
	rem	t0, 256
	sub	t2, t0
	mul	t2, t1
	add	t2, t3
	mov	[r7], t2
	mov	r7, r6
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r6
	rem	t0, 4
	div	t0, 2
	div	r6, 4
	mov	r6, [r6]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	div	r6, t0
	rem	r6, 256
	rem	r6, 256
	mov	r7, r5
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r5
	rem	t0, 4
	div	r5, 4
	mov	t1, [r5]
	div	t0, 2
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	mov	r7, t1
	div	r7, t0
	rem	r7, 256
	sub	r6, r7
	mul	r6, t0
	add	r6, t1
	mov	[r5], r6
	mul	r4, 2
	add	r4, r2
	mov	r5, r0
add	r5, 1
	mov	r2, r4
add	r2, 1
	mov	r6, r4
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r4
	rem	r7, 4
	div	r7, 2
	div	r4, 4
	mov	r4, [r4]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	div	r4, r7
	rem	r4, 256
	rem	r4, 256
	mov	r6, r5
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r5
	rem	r7, 4
	div	r5, 4
	mov	t0, [r5]
	div	r7, 2
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	mov	r6, t0
	div	r6, r7
	rem	r6, 256
	sub	r4, r6
	mul	r4, r7
	add	r4, t0
	mov	[r5], r4
	mov	r4, r0
add	r4, 2
	mov	r5, r2
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r2
	rem	r6, 4
	div	r6, 2
	div	r2, 4
	mov	r2, [r2]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r2, r6
	rem	r2, 256
	rem	r2, 256
	mov	r5, r4
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r4
	rem	r6, 4
	div	r4, 4
	mov	r7, [r4]
	div	r6, 2
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	mov	r5, r7
	div	r5, r6
	rem	r5, 256
	sub	r2, r5
	mul	r2, r6
	add	r2, r7
	mov	[r4], r2
add	r3, 48
	rem	r3, 256
	mov	r2, r0
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	div	r0, 4
	mov	r4, [r0]
	div	r1, 2
	mul	r1, 65535
add	r1, 1
	mul	r1, r2
	mov	r2, r4
	div	r2, r1
	rem	r2, 256
	sub	r3, r2
	mul	r3, r1
	add	r3, r4
	mov	[r0], r3
.LBB127_26:                             // %memset.exit73
                                        //   in Loop: Header=BB127_28 Depth=1
add	x11, 9
add	x9, 9
.LBB127_27:                             //   in Loop: Header=BB127_28 Depth=1
	jle	x12, 1, .LBB127_123
.LBB127_28:                             // =>This Loop Header: Depth=1
                                        //     Child Loop BB127_66 Depth 2
                                        //     Child Loop BB127_69 Depth 2
                                        //     Child Loop BB127_50 Depth 2
	mov	x12, x6
add	x6, -1
	mov	x8, x14
	mul	x8, 4
add	x8, 16
	mov	r0, x5
	mov	r1, x6
	mov	r2, x8
	call	ryu_fill_pow10_split_exp
	mov	r0, x2
	mov	r1, x3
	mov	r2, x8
	mov	r3, x7
	call	ryu_mul_shift_mod1e9_exact
	jz	x11, .LBB127_36
// %bb.29:                              //   in Loop: Header=BB127_28 Depth=1
	mov	r0, x11
add	r0, -2147483639
	jg	r0, x10, .LBB127_122
// %bb.30:                              //   in Loop: Header=BB127_28 Depth=1
	mov	r0, x0
	add	r0, x9
	mov	r1, r0
	rem	r1, 4
	jnz	rax, .LBB127_25
// %bb.31:                              //   in Loop: Header=BB127_28 Depth=1
	jz	r1, .LBB127_53
// %bb.32:                              // %.preheader117.preheader
                                        //   in Loop: Header=BB127_28 Depth=1
	mov	r2, r0
add	r2, 1
	mov	r3, r0
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r0
	div	r4, 4
	mov	r5, [r4]
	div	r1, 2
	mul	r1, 65535
add	r1, 1
	mul	r1, r3
	mov	r3, r5
	div	r3, r1
	rem	r3, 256
	mov	r6, 48
	sub	r6, r3
	mul	r6, r1
	add	r6, r5
	mov	r1, r2
	rem	r1, 4
	mov	[r4], r6
	jz	r1, .LBB127_62
// %bb.33:                              // %.preheader117.1
                                        //   in Loop: Header=BB127_28 Depth=1
	mov	r2, r0
	mov	r1, r0
add	r1, 1
add	r2, 2
	mov	r3, r1
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r1
	rem	r4, 4
	div	r1, 4
	mov	r5, [r1]
	div	r4, 2
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	mov	r3, r5
	div	r3, r4
	rem	r3, 256
	mov	r6, 48
	sub	r6, r3
	mul	r6, r4
	add	r6, r5
	mov	r3, r2
	rem	r3, 4
	mov	[r1], r6
	jz	r3, .LBB127_63
// %bb.34:                              // %.preheader117.2
                                        //   in Loop: Header=BB127_28 Depth=1
	mov	r2, r0
	mov	r1, r0
add	r1, 2
add	r2, 3
	mov	r3, r1
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r1
	rem	r4, 4
	div	r1, 4
	mov	r5, [r1]
	div	r4, 2
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	mov	r3, r5
	div	r3, r4
	rem	r3, 256
	mov	r6, 48
	sub	r6, r3
	mul	r6, r4
	add	r6, r5
	mov	r3, r2
	rem	r3, 4
	mov	[r1], r6
	jz	r3, .LBB127_64
// %bb.35:                              // %.preheader117.3
                                        //   in Loop: Header=BB127_28 Depth=1
	mov	r2, r0
add	r0, 3
add	r2, 4
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r3, r0
	rem	r3, 4
	div	r0, 4
	mov	r4, [r0]
	div	r3, 2
	mul	r3, 65535
add	r3, 1
	mul	r3, r1
	mov	r1, r4
	div	r1, r3
	rem	r1, 256
	mov	r5, 48
	sub	r5, r1
	mul	r5, r3
	add	r5, r4
	mov	[r0], r5
	mov	r1, 5
	jmp	.LBB127_65
.LBB127_36:                             //   in Loop: Header=BB127_28 Depth=1
	jz	rax, .LBB127_52
// %bb.37:                              //   in Loop: Header=BB127_28 Depth=1
	mov	r0, rax
add	r0, -2147483648
	jge	r0, -1147483648, .LBB127_213
// %bb.38:                              //   in Loop: Header=BB127_28 Depth=1
	mov	r2, 9
	jg	rax, 99999999, .LBB127_46
// %bb.39:                              //   in Loop: Header=BB127_28 Depth=1
	mov	r2, 8
	jg	rax, 9999999, .LBB127_46
// %bb.40:                              //   in Loop: Header=BB127_28 Depth=1
	mov	r2, 7
	jg	rax, 999999, .LBB127_46
// %bb.41:                              //   in Loop: Header=BB127_28 Depth=1
	mov	r2, 6
	jg	rax, 99999, .LBB127_46
// %bb.42:                              //   in Loop: Header=BB127_28 Depth=1
	mov	r2, 5
	jg	rax, 9999, .LBB127_46
// %bb.43:                              //   in Loop: Header=BB127_28 Depth=1
	mov	r2, 4
	jg	rax, 999, .LBB127_46
// %bb.44:                              //   in Loop: Header=BB127_28 Depth=1
	mov	r2, 3
	jg	rax, 99, .LBB127_46
// %bb.45:                              //   in Loop: Header=BB127_28 Depth=1
	mov	r2, 1
	inline execute unless score rax vm_regs matches ..9 run scoreboard players set r2 vm_regs 2
.LBB127_46:                             //   in Loop: Header=BB127_28 Depth=1
	mov	x1, x6
	mul	x1, 9
	add	x1, r2
	mov	r1, r2
add	r1, -2147483648
add	x1, -1
	jg	r1, x10, .LBB127_138
// %bb.47:                              //   in Loop: Header=BB127_28 Depth=1
	mov	r0, [x14+2]                     // 4-byte Reload
	jz	r0, .LBB127_54
// %bb.48:                              //   in Loop: Header=BB127_28 Depth=1
	mov	r0, x0
	add	r0, x9
	mov	r5, 0
	mov	r3, r0
	add	r3, r2
	jl	rax, 10000, .LBB127_55
// %bb.49:                              //   in Loop: Header=BB127_28 Depth=1
	mov	r4, 0
	mov	r1, [x14+3]                     // 4-byte Reload
.LBB127_50:                             // %memcpy.exit74
                                        //   Parent Loop BB127_28 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r5, rax
	mov	r6, rax
	div	r6, 2
	mov	r7, r6
	div	r7, 1073741824
	mul	r7, -2147483648
	sub	r6, r7
	div	r6, 10000
	mov	r7, r6
	mul	r7, 2
	mul	r6, 20000
	mov	t0, rax
	sub	t0, r6
add	t0, -2147483648
	inline execute store success score rax vm_regs if score t0 vm_regs matches -2147473648..
	add	rax, r7
	mov	r6, rax
	mul	r6, -10000
	add	r6, r5
	mov	r7, r6
	div	r7, 2
	mov	t0, r7
	div	t0, 1073741824
	mul	t0, -2147483648
	sub	r7, t0
	div	r7, 100
	mov	t0, r7
	mul	t0, 2
	mul	r7, 200
	mov	t1, r6
	sub	t1, r7
add	t1, -2147483648
	inline execute store success score r7 vm_regs if score t1 vm_regs matches -2147483548..
	add	r7, t0
	mov	t2, r7
	mul	t2, -100
	add	t2, r6
	mov	r6, r3
	add	r6, r4
	mul	t2, 2
	mov	t1, r6
	add	t2, r1
add	t1, -1
	mov	t0, t2
add	t0, 1
	mov	t3, t2
	rem	t3, 2
	mul	t3, 255
add	t3, 1
	mov	t4, t2
	rem	t4, 4
	div	t4, 2
	div	t2, 4
	mov	t2, [t2]
	mul	t4, 65535
add	t4, 1
	mul	t4, t3
	div	t2, t4
	rem	t2, 256
	rem	t2, 256
	mov	t3, t1
	rem	t3, 2
	mul	t3, 255
add	t3, 1
	mov	t4, t1
	rem	t4, 4
	div	t1, 4
	mov	t5, [t1]
	div	t4, 2
	mul	t4, 65535
add	t4, 1
	mul	t4, t3
	mov	t3, t5
	div	t3, t4
	rem	t3, 256
	sub	t2, t3
	mul	t2, t4
	add	t2, t5
	mov	[t1], t2
	mov	t1, t0
	rem	t1, 2
	mul	t1, 255
add	t1, 1
	mov	t2, t0
	rem	t2, 4
	div	t2, 2
	div	t0, 4
	mov	t0, [t0]
	mul	t2, 65535
add	t2, 1
	mul	t2, t1
	div	t0, t2
	rem	t0, 256
	rem	t0, 256
	mov	t1, r6
	rem	t1, 2
	mul	t1, 255
add	t1, 1
	mov	t2, r6
	rem	t2, 4
	mov	t3, r6
	div	t3, 4
	mov	t4, [t3]
	div	t2, 2
	mul	t2, 65535
add	t2, 1
	mul	t2, t1
	mov	t1, t4
	div	t1, t2
	rem	t1, 256
	sub	t0, t1
	mul	t0, t2
	add	t0, t4
	mov	[t3], t0
	mul	r7, 2
	mov	t1, r6
	add	r7, r1
add	t1, -3
	mov	t0, r7
add	t0, 1
	mov	t2, r7
	rem	t2, 2
	mul	t2, 255
add	t2, 1
	mov	t3, r7
	rem	t3, 4
	div	t3, 2
	div	r7, 4
	mov	r7, [r7]
	mul	t3, 65535
add	t3, 1
	mul	t3, t2
	div	r7, t3
	rem	r7, 256
add	r6, -2
	rem	r7, 256
	mov	t2, t1
	rem	t2, 2
	mul	t2, 255
add	t2, 1
	mov	t3, t1
	rem	t3, 4
	div	t1, 4
	mov	t4, [t1]
	div	t3, 2
	mul	t3, 65535
add	t3, 1
	mul	t3, t2
	mov	t2, t4
	div	t2, t3
	rem	t2, 256
	sub	r7, t2
	mul	r7, t3
	add	r7, t4
	mov	[t1], r7
	mov	r7, t0
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t1, t0
	rem	t1, 4
	div	t1, 2
	div	t0, 4
	mov	t0, [t0]
	mul	t1, 65535
add	t1, 1
	mul	t1, r7
	div	t0, t1
	rem	t0, 256
	rem	t0, 256
	mov	r7, r6
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t1, r6
	rem	t1, 4
	div	r6, 4
	mov	t2, [r6]
	div	t1, 2
	mul	t1, 65535
add	t1, 1
	mul	t1, r7
	mov	r7, t2
	div	r7, t1
	rem	r7, 256
	sub	t0, r7
	mul	t0, t1
	add	t0, t2
	mov	[r6], t0
add	r4, -4
	jg	r5, 99999999, .LBB127_50
// %bb.51:                              // %.loopexit115.loopexit
                                        //   in Loop: Header=BB127_28 Depth=1
	mov	r5, 0
	sub	r5, r4
	jge	rax, 100, .LBB127_56
	jmp	.LBB127_57
.LBB127_52:                             //   in Loop: Header=BB127_28 Depth=1
	mov	x11, 0
	jmp	.LBB127_27
.LBB127_53:                             //   in Loop: Header=BB127_28 Depth=1
	mov	r1, 9
	jmp	.LBB127_66
.LBB127_54:                             //   in Loop: Header=BB127_28 Depth=1
	mov	r0, x0
	add	r0, x9
add	rax, 48
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r3, r0
	rem	r3, 4
	div	r3, 2
	div	r0, 4
	mov	r4, [r0]
	mul	r3, 65535
add	r3, 1
	mul	r3, r1
	rem	rax, 256
	mov	r1, r4
	div	r1, r3
	rem	r1, 256
	sub	rax, r1
	mul	rax, r3
	add	rax, r4
	mov	[r0], rax
	mov	r0, 1
	jmp	.LBB127_61
.LBB127_55:                             //   in Loop: Header=BB127_28 Depth=1
	mov	r1, [x14+3]                     // 4-byte Reload
	jl	rax, 100, .LBB127_57
.LBB127_56:                             // %memcpy.exit76.loopexit
                                        //   in Loop: Header=BB127_28 Depth=1
	mov	r4, rax
	div	r4, 4
	rem	r4, 16384
	mul	r4, 4
	div	r4, 4
	mul	r4, 5243
	div	r4, 131072
	mov	r7, r4
	mul	r7, -100
	add	r7, rax
	rem	r7, 65536
	sub	r3, r5
	mul	r7, 2
	mov	r6, r3
	add	r7, r1
add	r6, -1
	mov	r5, r7
add	r5, 1
	mov	t0, r7
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r7
	rem	t1, 4
	div	t1, 2
	div	r7, 4
	mov	r7, [r7]
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	div	r7, t1
	rem	r7, 256
	mov	t0, r6
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r6
	rem	t1, 4
	div	t1, 2
	div	r6, 4
	mov	t2, [r6]
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	rem	r7, 256
	mov	t0, t2
	div	t0, t1
	rem	t0, 256
	sub	r7, t0
	mul	r7, t1
	add	r7, t2
	mov	[r6], r7
	mov	r6, r5
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r5
	rem	r7, 4
	div	r7, 2
	div	r5, 4
	mov	r5, [r5]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	div	r5, r7
	rem	r5, 256
	mov	r6, r3
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r3
	rem	r7, 4
	div	r7, 2
	div	r3, 4
	mov	t0, [r3]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	rem	r5, 256
	mov	r6, t0
	div	r6, r7
	rem	r6, 256
	sub	r5, r6
	mul	r5, r7
	add	r5, t0
	mov	[r3], r5
	mov	rax, r4
.LBB127_57:                             // %memcpy.exit76
                                        //   in Loop: Header=BB127_28 Depth=1
	mov	r3, r0
add	r3, 1
	jl	rax, 10, .LBB127_59
// %bb.58:                              //   in Loop: Header=BB127_28 Depth=1
	mul	rax, 2
	add	rax, r1
	mov	r1, rax
add	r1, 1
	mov	r4, r1
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r1
	rem	r5, 4
	div	r5, 2
	div	r1, 4
	mov	r1, [r1]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	r1, r5
	rem	r1, 256
	mov	r4, r0
add	r4, 2
	rem	r1, 256
	mov	r5, r4
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r4
	rem	r6, 4
	div	r4, 4
	mov	r7, [r4]
	div	r6, 2
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	mov	r5, r7
	div	r5, r6
	rem	r5, 256
	sub	r1, r5
	mul	r1, r6
	add	r1, r7
	mov	[r4], r1
	mov	r1, r3
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r4, r3
	rem	r4, 4
	div	r3, 4
	mov	r5, [r3]
	div	r4, 2
	mul	r4, 65535
add	r4, 1
	mul	r4, r1
	mov	r1, r5
	div	r1, r4
	rem	r1, 256
	mov	r6, 46
	sub	r6, r1
	mul	r6, r4
	add	r6, r5
	mov	[r3], r6
	mov	r1, rax
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r3, rax
	rem	r3, 4
	div	r3, 2
	div	rax, 4
	mov	rax, [rax]
	mul	r3, 65535
add	r3, 1
	mul	r3, r1
	div	rax, r3
	rem	rax, 256
	jmp	.LBB127_60
.LBB127_59:                             //   in Loop: Header=BB127_28 Depth=1
	mov	r1, r3
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r4, r3
	rem	r4, 4
	div	r3, 4
	mov	r5, [r3]
	div	r4, 2
	mul	r4, 65535
add	r4, 1
	mul	r4, r1
	mov	r1, r5
	div	r1, r4
	rem	r1, 256
	mov	r6, 46
	sub	r6, r1
	mul	r6, r4
	add	r6, r5
	mov	[r3], r6
	mov	r1, rax
	div	r1, 16
	rem	r1, 4
	mul	r1, 16
	sub	rax, r1
add	rax, 48
.LBB127_60:                             //   in Loop: Header=BB127_28 Depth=1
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r3, r0
	rem	r3, 4
	div	r3, 2
	div	r0, 4
	mov	r4, [r0]
	mul	r3, 65535
add	r3, 1
	mul	r3, r1
	rem	rax, 256
	mov	r1, r4
	div	r1, r3
	rem	r1, 256
	sub	rax, r1
	mul	rax, r3
	add	rax, r4
	mov	[r0], rax
	mov	r0, r2
add	r0, 1
.LBB127_61:                             //   in Loop: Header=BB127_28 Depth=1
	add	x9, r0
	mov	x11, r2
	jmp	.LBB127_27
.LBB127_62:                             //   in Loop: Header=BB127_28 Depth=1
	mov	r1, 8
	jmp	.LBB127_65
.LBB127_63:                             //   in Loop: Header=BB127_28 Depth=1
	mov	r1, 7
	jmp	.LBB127_65
.LBB127_64:                             //   in Loop: Header=BB127_28 Depth=1
	mov	r1, 6
.LBB127_65:                             // %.thread.preheader
                                        //   in Loop: Header=BB127_28 Depth=1
	mov	r0, r2
.LBB127_66:                             // %.thread
                                        //   Parent Loop BB127_28 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r2, r1
	mov	r3, r0
add	r0, 4
	div	r3, 4
	mov	[r3], 808464432
add	r2, 2147483644
add	r1, -4
	jg	r2, -2147483645, .LBB127_66
// %bb.67:                              // %.loopexit5.i71
                                        //   in Loop: Header=BB127_28 Depth=1
	jz	r1, .LBB127_26
// %bb.68:                              // %.preheader116.preheader
                                        //   in Loop: Header=BB127_28 Depth=1
	mov	r2, 0
.LBB127_69:                             // %.preheader116
                                        //   Parent Loop BB127_28 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r3, r0
	add	r3, r2
	mov	r4, r3
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r3
	rem	r5, 4
	div	r3, 4
	mov	r6, [r3]
	div	r5, 2
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	mov	r4, r6
	div	r4, r5
	rem	r4, 256
	mov	r7, 48
	sub	r7, r4
	mul	r7, r5
	add	r7, r6
add	r2, 1
	mov	[r3], r7
	jne	r1, r2, .LBB127_69
	jmp	.LBB127_26
.LBB127_70:
	mov	x5, -1
	sub	x5, r3
	mul	x5, 78913
	div	x5, 262144
	rem	x5, 16384
add	x5, -15
	rem	x5, 65536
	mul	x5, 58255
	div	x5, 524288
	rem	x5, 8192
	mov	r0, x5
add	r0, -2147483648
	inline execute if score r0 vm_regs matches ..-2147483647 run scoreboard players set x5 vm_regs 1
add	x5, -1
	mov	x1, 0
	mov	x11, 0
.LBB127_71:
	mov	r0, [x14+1]                     // 4-byte Reload
	sub	x4, r0
	mov	r0, mcasm_static_a30110c89fa4a7c072b32693b6050d1a
	mul	r0, 4
	mov	[x14+3], r0                     // 4-byte Spill
	jmp	.LBB127_75
.LBB127_72:                             // %memcpy.exit77
                                        //   in Loop: Header=BB127_75 Depth=1
	mov	r2, rax
	div	r2, 2
	mov	r1, r2
	div	r1, 1073741824
	mul	r1, -2147483648
	sub	r2, r1
	mov	r1, r2
	div	r1, 10000
	mov	r4, r1
	mul	r4, 2
	mul	r1, 20000
	mov	r3, rax
	sub	r3, r1
add	r3, -2147483648
	inline execute store success score r3 vm_regs if score r3 vm_regs matches -2147473648..
	add	r3, r4
	mov	r1, r3
	mul	r1, -10000
	add	r1, rax
	mov	r4, r1
	div	r4, 2
	mov	r5, r4
	div	r5, 1073741824
	mul	r5, -2147483648
	sub	r4, r5
	div	r4, 100
	mov	r5, r4
	mul	r5, 2
	mul	r4, 200
	mov	r6, r1
	sub	r6, r4
add	r6, -2147483648
	inline execute store success score r4 vm_regs if score r6 vm_regs matches -2147483548..
	add	r4, r5
	mov	r7, r0
	mov	r5, r4
	mul	r5, -100
	add	r5, r1
	mul	r5, 2
	mov	r1, [x14+3]                     // 4-byte Reload
	add	r5, r1
add	r7, 7
	mov	r6, r5
add	r6, 1
	mov	t0, r5
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r5
	rem	t1, 4
	div	t1, 2
	div	r5, 4
	mov	t2, [r5]
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	div	t2, t1
	rem	t2, 256
	mov	r5, r0
add	r5, 8
	rem	t2, 256
	mov	t0, r7
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r7
	rem	t1, 4
	div	r7, 4
	mov	t3, [r7]
	div	t1, 2
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	mov	t0, t3
	div	t0, t1
	rem	t0, 256
	sub	t2, t0
	mul	t2, t1
	add	t2, t3
	mov	[r7], t2
	mov	r7, r6
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r6
	rem	t0, 4
	div	t0, 2
	div	r6, 4
	mov	r6, [r6]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	div	r6, t0
	rem	r6, 256
	rem	r6, 256
	mov	r7, r5
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r5
	rem	t0, 4
	div	r5, 4
	mov	t1, [r5]
	div	t0, 2
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	mov	r7, t1
	div	r7, t0
	rem	r7, 256
	sub	r6, r7
	mul	r6, t0
	add	r6, t1
	mov	[r5], r6
	mov	r6, r0
	mul	r4, 2
	add	r4, r1
add	r6, 5
	mov	r5, r4
add	r5, 1
	mov	r7, r4
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r4
	rem	t0, 4
	div	t0, 2
	div	r4, 4
	mov	t1, [r4]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	div	t1, t0
	rem	t1, 256
	mov	r4, r0
add	r4, 6
	rem	t1, 256
	mov	r7, r6
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r6
	rem	t0, 4
	div	r6, 4
	mov	t2, [r6]
	div	t0, 2
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	mov	r7, t2
	div	r7, t0
	rem	r7, 256
	sub	t1, r7
	mul	t1, t0
	add	t1, t2
	mov	[r6], t1
	mov	r6, r5
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r5
	rem	r7, 4
	div	r7, 2
	div	r5, 4
	mov	r5, [r5]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	div	r5, r7
	rem	r5, 256
	rem	r5, 256
	mov	r6, r4
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r4
	rem	r7, 4
	div	r4, 4
	mov	t0, [r4]
	div	r7, 2
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	mov	r6, t0
	div	r2, 100000000
	div	r6, r7
	mov	t1, r2
	mul	t1, 2
	mul	r2, 200000000
	sub	rax, r2
add	rax, -2147483648
	inline execute store success score r2 vm_regs if score rax vm_regs matches -2047483648..
	add	r2, t1
	rem	r6, 256
	mov	t1, r2
	mul	t1, -10000
	add	t1, r3
	sub	r5, r6
	mov	r3, t1
	div	r3, 2
	mul	r5, r7
	mov	r6, r3
	div	r6, 1073741824
	mul	r6, -2147483648
	sub	r3, r6
	div	r3, 100
	add	r5, t0
	mov	r6, r3
	mul	r6, 2
	mul	r3, 200
	mov	r7, t1
	sub	r7, r3
add	r7, -2147483648
	inline execute store success score r3 vm_regs if score r7 vm_regs matches -2147483548..
	add	r3, r6
	mov	[r4], r5
	mov	r4, r3
	mul	r4, -100
	add	r4, t1
	mul	r4, 2
	mov	r6, r0
	add	r4, r1
add	r6, 3
	mov	r5, r4
add	r5, 1
	mov	r7, r4
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r4
	rem	t0, 4
	div	t0, 2
	div	r4, 4
	mov	t1, [r4]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	div	t1, t0
	rem	t1, 256
	mov	r4, r0
add	r4, 4
	rem	t1, 256
	mov	r7, r6
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r6
	rem	t0, 4
	div	r6, 4
	mov	t2, [r6]
	div	t0, 2
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	mov	r7, t2
	div	r7, t0
	rem	r7, 256
	sub	t1, r7
	mul	t1, t0
	add	t1, t2
	mov	[r6], t1
	mov	r6, r5
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r5
	rem	r7, 4
	div	r7, 2
	div	r5, 4
	mov	r5, [r5]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	div	r5, r7
	rem	r5, 256
	rem	r5, 256
	mov	r6, r4
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r4
	rem	r7, 4
	div	r4, 4
	mov	t0, [r4]
	div	r7, 2
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	mov	r6, t0
	div	r6, r7
	rem	r6, 256
	sub	r5, r6
	mul	r5, r7
	add	r5, t0
	mov	[r4], r5
	mul	r3, 2
	add	r3, r1
	mov	r4, r0
add	r4, 1
	mov	r1, r3
add	r1, 1
	mov	r5, r3
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r3
	rem	r6, 4
	div	r6, 2
	div	r3, 4
	mov	r3, [r3]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r3, r6
	rem	r3, 256
	rem	r3, 256
	mov	r5, r4
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r4
	rem	r6, 4
	div	r4, 4
	mov	r7, [r4]
	div	r6, 2
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	mov	r5, r7
	div	r5, r6
	rem	r5, 256
	sub	r3, r5
	mul	r3, r6
	add	r3, r7
	mov	[r4], r3
	mov	r3, r0
add	r3, 2
	mov	r4, r1
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r1
	rem	r5, 4
	div	r5, 2
	div	r1, 4
	mov	r1, [r1]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	r1, r5
	rem	r1, 256
	rem	r1, 256
	mov	r4, r3
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r3
	rem	r5, 4
	div	r3, 4
	mov	r6, [r3]
	div	r5, 2
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	mov	r4, r6
	div	r4, r5
	rem	r4, 256
	sub	r1, r4
	mul	r1, r5
	add	r1, r6
	mov	[r3], r1
add	r2, 48
	rem	r2, 256
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r3, r0
	rem	r3, 4
	div	r0, 4
	mov	r4, [r0]
	div	r3, 2
	mul	r3, 65535
add	r3, 1
	mul	r3, r1
	mov	r1, r4
	div	r1, r3
	rem	r1, 256
	sub	r2, r1
	mul	r2, r3
	add	r2, r4
	mov	[r0], r2
.LBB127_73:                             // %memset.exit84
                                        //   in Loop: Header=BB127_75 Depth=1
add	x9, 9
	mov	r2, x11
.LBB127_74:                             //   in Loop: Header=BB127_75 Depth=1
	mov	x11, r2
	je	x5, 200, .LBB127_125
.LBB127_75:                             // =>This Loop Header: Depth=1
                                        //     Child Loop BB127_102 Depth 2
                                        //     Child Loop BB127_111 Depth 2
                                        //     Child Loop BB127_114 Depth 2
	mov	x12, x5
	mov	[x14+9], 0
	mov	[x14+8], 0
	mov	[x14+7], 0
	mov	[x14+6], 0
	mov	[x14+5], 0
	mov	[x14+4], 0
add	x5, 1
	jz	x12, .LBB127_80
// %bb.76:                              //   in Loop: Header=BB127_75 Depth=1
	mov	r0, x12
	mul	r0, 9
	jle	r0, x4, .LBB127_80
// %bb.77:                              //   in Loop: Header=BB127_75 Depth=1
	jz	x11, .LBB127_104
// %bb.78:                              //   in Loop: Header=BB127_75 Depth=1
	mov	r0, x11
add	r0, -2147483639
	jg	r0, x10, .LBB127_137
// %bb.79:                              //   in Loop: Header=BB127_75 Depth=1
add	x11, 9
	mov	r0, x0
	add	r0, x9
	jmp	.LBB127_83
.LBB127_80:                             //   in Loop: Header=BB127_75 Depth=1
	mov	r2, x14
	mul	r2, 4
add	r2, 16
	mov	r0, x4
	mov	r1, x5
	call	ryu_fill_pow10_split_2_exp
	mov	r6, [x14+4]
	mov	r0, x3
	mov	r5, r6
	div	r5, 65536
	rem	r5, 65536
	rem	r0, 65536
	mov	r1, r5
	mov	r4, r6
	rem	r4, 65536
	mul	r1, r0
	mov	r2, r4
	mul	r2, r0
	div	r2, 65536
	rem	r2, 65536
	add	r2, r1
	mov	t0, [x14+5]
	mov	r3, r2
	div	r3, 65536
	rem	r3, 65536
	rem	r2, 65536
	mov	r1, x3
	div	r1, 65536
	rem	r1, 65536
	mov	t1, r4
	mul	t1, r1
	add	t1, r2
	div	t1, 65536
	rem	t1, 65536
	add	t1, r3
	mov	r7, r5
	mul	r7, r1
	mov	r3, x2
	rem	r3, 65536
	mov	r2, r5
	mul	r2, r3
	mov	t2, r4
	mul	t2, r3
	div	t2, 65536
	rem	t2, 65536
	add	t2, r2
	add	r7, t1
	mov	t1, t2
	div	t1, 65536
	rem	t1, 65536
	rem	t2, 65536
	mov	r2, x2
	div	r2, 65536
	rem	r2, 65536
	mul	r4, r2
	add	r4, t2
	div	r4, 65536
	rem	r4, 65536
	add	r4, t1
	mul	r5, r2
	add	r5, r4
	mov	t3, t0
	mul	t3, x2
	mul	r6, x3
add	r6, -2147483648
	add	r5, t3
	mov	t1, r6
	add	t1, r5
	mov	r4, t0
	div	r4, 65536
	rem	r4, 65536
	inline execute store success score t2 vm_regs if score t1 vm_regs < r6 vm_regs
	mov	r6, r4
	mov	t1, t0
	rem	t1, 65536
	mul	r6, r3
	mov	t4, t1
	mul	t4, r3
	div	t4, 65536
	rem	t4, 65536
	add	t4, r6
	add	t2, r7
	mov	r6, t4
	div	r6, 65536
	rem	r6, 65536
	rem	t4, 65536
	mov	r7, t1
	mul	r7, r2
	add	r7, t4
	div	r7, 65536
	rem	r7, 65536
	add	r7, r6
	mov	r6, r4
	mul	r6, r2
	add	r6, r7
add	r5, -2147483648
add	t3, -2147483648
	inline execute store success score r5 vm_regs if score r5 vm_regs < t3 vm_regs
	add	r5, r6
	mul	t0, x3
	add	t2, r5
	mov	r6, t0
	add	r6, t2
add	t0, -2147483648
	mov	r7, r6
add	r7, -2147483648
	inline execute store success score t3 vm_regs if score r7 vm_regs < t0 vm_regs
add	t2, -2147483648
add	r5, -2147483648
	mov	t0, r4
	mul	t0, r0
	mov	t4, t1
	mul	t4, r0
	div	t4, 65536
	rem	t4, 65536
	add	t4, t0
	inline execute store success score r5 vm_regs if score t2 vm_regs < r5 vm_regs
	mov	t0, t4
	div	t0, 65536
	rem	t0, 65536
	rem	t4, 65536
	mul	t1, r1
	add	t1, t4
	div	t1, 65536
	rem	t1, 65536
	mov	t2, [x14+6]
	add	t1, t0
	mul	r4, r1
	add	r4, t1
	add	r4, r5
	mov	t0, t2
	div	t0, 65536
	rem	t0, 65536
	add	r4, t3
	mov	r5, t0
	mov	t4, t2
	rem	t4, 65536
	mul	r5, r3
	mov	t1, t4
	mul	t1, r3
	div	t1, 65536
	rem	t1, 65536
	add	t1, r5
	mov	x13, [x14+7]
	mov	r5, t1
	div	r5, 65536
	rem	r5, 65536
	rem	t1, 65536
	mov	t3, t4
	mul	t3, r2
	add	t3, t1
	div	t3, 65536
	rem	t3, 65536
	add	t3, r5
	mov	t1, t0
	mul	t1, r2
	add	t1, t3
	mov	t3, t2
	mov	r5, t0
	mul	r5, r0
	mov	t5, t4
	mul	t5, r0
	div	t5, 65536
	rem	t5, 65536
	add	t5, r5
	mul	t3, x2
	mov	r5, t5
	div	r5, 65536
	rem	r5, 65536
	rem	t5, 65536
	mul	t4, r1
	add	t4, t5
	div	t4, 65536
	rem	t4, 65536
	add	t4, r5
	mul	t0, r1
	mov	r5, x13
	div	r5, 65536
	rem	r5, 65536
	add	t0, t4
	mov	t5, r5
	mov	t4, x13
	rem	t4, 65536
	mul	t5, r3
	mov	t6, t4
	mul	t6, r3
	div	t6, 65536
	rem	t6, 65536
	add	t6, t5
	mul	t2, x3
	mov	t5, t6
	div	t5, 65536
	rem	t5, 65536
	rem	t6, 65536
	mov	t7, t4
	mul	t7, r2
	add	t7, t6
	div	t7, 65536
	rem	t7, 65536
	add	t7, t5
	mov	t5, r5
	mul	t5, r2
	add	t5, t7
	mov	t6, x13
	mov	t7, r5
	mul	t7, r0
	mov	rax, t4
	mul	rax, r0
	div	rax, 65536
	rem	rax, 65536
	add	rax, t7
	mul	t6, x2
	mov	t7, rax
	div	t7, 65536
	rem	t7, 65536
	rem	rax, 65536
	mul	t4, r1
	add	t4, rax
	div	t4, 65536
	rem	t4, 65536
	add	t4, t7
	mul	r5, r1
	add	r5, t4
	mul	x13, x3
	add	t6, t1
add	t1, -2147483648
	mov	t4, t6
add	t4, -2147483648
	inline execute store success score t1 vm_regs if score t4 vm_regs < t1 vm_regs
	add	t1, t5
	add	t6, t2
add	t3, -2147483648
	add	r6, t3
	inline execute store success score t5 vm_regs if score r6 vm_regs < t3 vm_regs
	add	t5, r4
	add	t5, t6
add	t6, -2147483648
	inline execute store success score t2 vm_regs if score t6 vm_regs < t4 vm_regs
	add	t2, t0
	mov	t0, r4
	mov	t3, [x14+8]
add	t0, -2147483648
	mov	t4, t5
add	t4, -2147483648
	inline execute store success score t0 vm_regs if score t4 vm_regs < t0 vm_regs
	inline execute store success score r7 vm_regs if score r6 vm_regs < r7 vm_regs
	mov	r6, t3
	div	r6, 65536
	rem	r6, 65536
	inline execute if score t5 vm_regs = r4 vm_regs run scoreboard players operation t0 vm_regs = r7 vm_regs
	mov	r4, r6
	mov	t6, t3
	rem	t6, 65536
	mul	r4, r3
	mov	r7, t6
	mul	r7, r3
	div	r7, 65536
	rem	r7, 65536
	add	r7, r4
	mov	r4, [x14+9]
	mov	t4, r7
	div	t4, 65536
	rem	t4, 65536
	rem	r7, 65536
	mov	t7, t6
	mul	t7, r2
	add	t7, r7
	div	t7, 65536
	rem	t7, 65536
	add	t7, t4
	mov	t5, r6
	mul	t5, r2
	add	t5, t7
	mov	t4, t3
	mov	r7, r6
	mul	r7, r0
	mov	t7, t6
	mul	t7, r0
	div	t7, 65536
	rem	t7, 65536
	add	t7, r7
	mul	t4, x2
	mov	r7, t7
	div	r7, 65536
	rem	r7, 65536
	rem	t7, 65536
	mul	t6, r1
	add	t6, t7
	div	t6, 65536
	rem	t6, 65536
	add	t6, r7
	mul	r6, r1
	mov	r7, r4
	div	r7, 65536
	rem	r7, 65536
	add	r6, t6
	mov	t7, r7
	mul	t7, r3
	mov	t6, r4
	rem	t6, 65536
	mul	r3, t6
	div	r3, 65536
	rem	r3, 65536
	add	r3, t7
	mul	t3, x3
	mov	t7, r3
	div	t7, 65536
	rem	t7, 65536
	rem	r3, 65536
	mov	rax, t6
	mul	rax, r2
	add	rax, r3
	div	rax, 65536
	rem	rax, 65536
	add	rax, t7
	mul	r2, r7
	add	r2, rax
	mov	r3, r4
	mov	t7, r7
	mul	t7, r0
	mul	r0, t6
	div	r0, 65536
	rem	r0, 65536
	add	r0, t7
	mul	r3, x2
	mov	t7, r0
	div	t7, 65536
	rem	t7, 65536
	rem	r0, 65536
	mul	t6, r1
	add	t6, r0
	div	t6, 65536
	rem	t6, 65536
	add	t6, t7
	mul	r7, r1
	add	r7, t6
	mul	r4, x3
	add	r3, t5
add	t5, -2147483648
	mov	r0, r3
add	r0, -2147483648
	inline execute store success score x6 vm_regs if score r0 vm_regs < t5 vm_regs
	add	x6, r2
	add	r3, t3
	add	x13, t4
add	t4, -2147483648
	mov	r1, x13
add	r1, -2147483648
	inline execute store success score r2 vm_regs if score r1 vm_regs < t4 vm_regs
	add	x13, t1
	add	r2, r5
	mov	r5, x13
add	r5, -2147483648
	inline execute store success score r1 vm_regs if score r5 vm_regs < r1 vm_regs
	add	x13, t2
	add	r1, r2
	mov	r2, x13
add	r2, -2147483648
	inline execute store success score x7 vm_regs if score r2 vm_regs < r5 vm_regs
	add	x7, r1
	add	x7, r3
add	r3, -2147483648
	inline execute store success score r0 vm_regs if score r3 vm_regs < r0 vm_regs
	add	r0, r6
	mov	r1, x6
	add	x6, r4
add	r1, -2147483648
	mov	r2, x6
add	r2, -2147483648
	inline execute store success score r1 vm_regs if score r2 vm_regs < r1 vm_regs
	add	x6, r0
	add	r1, r7
	mov	r0, x6
add	r0, -2147483648
	inline execute store success score r2 vm_regs if score r0 vm_regs < r2 vm_regs
	add	x6, t0
	add	r2, r1
	mov	r1, x6
add	r1, -2147483648
	inline execute store success score r1 vm_regs if score r1 vm_regs < r0 vm_regs
	add	r1, r2
	mov	x8, x6
	div	x8, 512
	mov	r2, 0
	mov	r3, 1000000000
	mul	x8, 512
	mov	r0, x6
	call	__umoddi3
	mov	r1, t0
	rem	r1, 1073741824
	mov	r2, 1000000000
	mov	r3, 0
	mov	r0, x8
	call	__udivdi3
	mul	rax, -1000000000
	add	x6, rax
	mov	x8, x13
	div	x8, 512
	mov	r2, 1000000000
	mov	r3, 0
	mul	x8, 512
	mov	r0, x7
	mov	r1, x6
	call	__udivdi3
	mul	rax, -1000000000
	add	x7, rax
	mov	r2, 1000000000
	mov	r3, 0
	mov	r0, x8
	mov	r1, x7
	call	__udivdi3
	mul	rax, -1000000000
	add	rax, x13
	jz	x11, .LBB127_88
// %bb.81:                              //   in Loop: Header=BB127_75 Depth=1
	mov	r0, x11
add	r0, -2147483639
	jg	r0, x10, .LBB127_122
// %bb.82:                              //   in Loop: Header=BB127_75 Depth=1
add	x11, 9
	mov	r0, x0
	add	r0, x9
	jnz	rax, .LBB127_72
.LBB127_83:                             //   in Loop: Header=BB127_75 Depth=1
	mov	r1, r0
	rem	r1, 4
	jz	r1, .LBB127_105
// %bb.84:                              // %.preheader111.preheader
                                        //   in Loop: Header=BB127_75 Depth=1
	mov	r1, x0
	add	r1, x9
	mov	r0, r1
add	r0, 1
	mov	r2, r1
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r1
	rem	r3, 4
	mov	r4, r1
	div	r4, 4
	mov	r5, [r4]
	div	r3, 2
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	mov	r2, r5
	div	r2, r3
	rem	r2, 256
	mov	r6, 48
	sub	r6, r2
	mul	r6, r3
	add	r6, r5
	mov	r2, r0
	rem	r2, 4
	mov	[r4], r6
	jz	r2, .LBB127_106
// %bb.85:                              // %.preheader111.1
                                        //   in Loop: Header=BB127_75 Depth=1
	mov	r0, r1
	mov	r2, r1
add	r2, 1
add	r0, 2
	mov	r3, r2
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r2
	rem	r4, 4
	div	r2, 4
	mov	r5, [r2]
	div	r4, 2
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	mov	r3, r5
	div	r3, r4
	rem	r3, 256
	mov	r6, 48
	sub	r6, r3
	mul	r6, r4
	add	r6, r5
	mov	r3, r0
	rem	r3, 4
	mov	[r2], r6
	jz	r3, .LBB127_108
// %bb.86:                              // %.preheader111.2
                                        //   in Loop: Header=BB127_75 Depth=1
	mov	r0, r1
	mov	r2, r1
add	r2, 2
add	r0, 3
	mov	r3, r2
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r2
	rem	r4, 4
	div	r2, 4
	mov	r5, [r2]
	div	r4, 2
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	mov	r3, r5
	div	r3, r4
	rem	r3, 256
	mov	r6, 48
	sub	r6, r3
	mul	r6, r4
	add	r6, r5
	mov	r3, r0
	rem	r3, 4
	mov	[r2], r6
	jz	r3, .LBB127_110
// %bb.87:                              // %.preheader111.3
                                        //   in Loop: Header=BB127_75 Depth=1
	mov	r0, r1
add	r1, 3
add	r0, 4
	mov	r2, r1
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r1
	rem	r3, 4
	div	r1, 4
	mov	r4, [r1]
	div	r3, 2
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	mov	r2, r4
	div	r2, r3
	rem	r2, 256
	mov	r5, 48
	sub	r5, r2
	mul	r5, r3
	add	r5, r4
	mov	[r1], r5
	mov	r1, 5
	jmp	.LBB127_111
.LBB127_88:                             //   in Loop: Header=BB127_75 Depth=1
	jz	rax, .LBB127_104
// %bb.89:                              //   in Loop: Header=BB127_75 Depth=1
	mov	r0, rax
add	r0, -2147483648
	jge	r0, -1147483648, .LBB127_213
// %bb.90:                              //   in Loop: Header=BB127_75 Depth=1
	mov	r2, 9
	jg	rax, 99999999, .LBB127_98
// %bb.91:                              //   in Loop: Header=BB127_75 Depth=1
	mov	r2, 8
	jg	rax, 9999999, .LBB127_98
// %bb.92:                              //   in Loop: Header=BB127_75 Depth=1
	mov	r2, 7
	jg	rax, 999999, .LBB127_98
// %bb.93:                              //   in Loop: Header=BB127_75 Depth=1
	mov	r2, 6
	jg	rax, 99999, .LBB127_98
// %bb.94:                              //   in Loop: Header=BB127_75 Depth=1
	mov	r2, 5
	jg	rax, 9999, .LBB127_98
// %bb.95:                              //   in Loop: Header=BB127_75 Depth=1
	mov	r2, 4
	jg	rax, 999, .LBB127_98
// %bb.96:                              //   in Loop: Header=BB127_75 Depth=1
	mov	r2, 3
	jg	rax, 99, .LBB127_98
// %bb.97:                              //   in Loop: Header=BB127_75 Depth=1
	mov	r2, 1
	inline execute unless score rax vm_regs matches ..9 run scoreboard players set r2 vm_regs 2
.LBB127_98:                             //   in Loop: Header=BB127_75 Depth=1
	mov	x1, -1
	sub	x1, x12
	mul	x1, 9
	add	x1, r2
	mov	r0, r2
add	r0, -2147483648
add	x1, -1
	jg	r0, x10, .LBB127_138
// %bb.99:                              //   in Loop: Header=BB127_75 Depth=1
	mov	r0, [x14+2]                     // 4-byte Reload
	jz	r0, .LBB127_109
// %bb.100:                             //   in Loop: Header=BB127_75 Depth=1
	mov	r0, x0
	add	r0, x9
	mov	r5, 0
	jl	rax, 10000, .LBB127_115
// %bb.101:                             //   in Loop: Header=BB127_75 Depth=1
	mov	r4, r0
	add	r4, r2
	mov	r3, 0
	mov	r1, [x14+3]                     // 4-byte Reload
.LBB127_102:                            // %memcpy.exit85
                                        //   Parent Loop BB127_75 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r5, rax
	mov	r6, rax
	div	r6, 2
	mov	r7, r6
	div	r7, 1073741824
	mul	r7, -2147483648
	sub	r6, r7
	div	r6, 10000
	mov	r7, r6
	mul	r7, 2
	mul	r6, 20000
	mov	t0, rax
	sub	t0, r6
add	t0, -2147483648
	inline execute store success score rax vm_regs if score t0 vm_regs matches -2147473648..
	add	rax, r7
	mov	r6, rax
	mul	r6, -10000
	add	r6, r5
	mov	r7, r6
	div	r7, 2
	mov	t0, r7
	div	t0, 1073741824
	mul	t0, -2147483648
	sub	r7, t0
	div	r7, 100
	mov	t0, r7
	mul	t0, 2
	mul	r7, 200
	mov	t1, r6
	sub	t1, r7
add	t1, -2147483648
	inline execute store success score r7 vm_regs if score t1 vm_regs matches -2147483548..
	add	r7, t0
	mov	t2, r7
	mul	t2, -100
	add	t2, r6
	mov	r6, r4
	add	r6, r3
	mul	t2, 2
	mov	t1, r6
	add	t2, r1
add	t1, -1
	mov	t0, t2
add	t0, 1
	mov	t3, t2
	rem	t3, 2
	mul	t3, 255
add	t3, 1
	mov	t4, t2
	rem	t4, 4
	div	t4, 2
	div	t2, 4
	mov	t2, [t2]
	mul	t4, 65535
add	t4, 1
	mul	t4, t3
	div	t2, t4
	rem	t2, 256
	rem	t2, 256
	mov	t3, t1
	rem	t3, 2
	mul	t3, 255
add	t3, 1
	mov	t4, t1
	rem	t4, 4
	div	t1, 4
	mov	t5, [t1]
	div	t4, 2
	mul	t4, 65535
add	t4, 1
	mul	t4, t3
	mov	t3, t5
	div	t3, t4
	rem	t3, 256
	sub	t2, t3
	mul	t2, t4
	add	t2, t5
	mov	[t1], t2
	mov	t1, t0
	rem	t1, 2
	mul	t1, 255
add	t1, 1
	mov	t2, t0
	rem	t2, 4
	div	t2, 2
	div	t0, 4
	mov	t0, [t0]
	mul	t2, 65535
add	t2, 1
	mul	t2, t1
	div	t0, t2
	rem	t0, 256
	rem	t0, 256
	mov	t1, r6
	rem	t1, 2
	mul	t1, 255
add	t1, 1
	mov	t2, r6
	rem	t2, 4
	mov	t3, r6
	div	t3, 4
	mov	t4, [t3]
	div	t2, 2
	mul	t2, 65535
add	t2, 1
	mul	t2, t1
	mov	t1, t4
	div	t1, t2
	rem	t1, 256
	sub	t0, t1
	mul	t0, t2
	add	t0, t4
	mov	[t3], t0
	mul	r7, 2
	mov	t1, r6
	add	r7, r1
add	t1, -3
	mov	t0, r7
add	t0, 1
	mov	t2, r7
	rem	t2, 2
	mul	t2, 255
add	t2, 1
	mov	t3, r7
	rem	t3, 4
	div	t3, 2
	div	r7, 4
	mov	r7, [r7]
	mul	t3, 65535
add	t3, 1
	mul	t3, t2
	div	r7, t3
	rem	r7, 256
add	r6, -2
	rem	r7, 256
	mov	t2, t1
	rem	t2, 2
	mul	t2, 255
add	t2, 1
	mov	t3, t1
	rem	t3, 4
	div	t1, 4
	mov	t4, [t1]
	div	t3, 2
	mul	t3, 65535
add	t3, 1
	mul	t3, t2
	mov	t2, t4
	div	t2, t3
	rem	t2, 256
	sub	r7, t2
	mul	r7, t3
	add	r7, t4
	mov	[t1], r7
	mov	r7, t0
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t1, t0
	rem	t1, 4
	div	t1, 2
	div	t0, 4
	mov	t0, [t0]
	mul	t1, 65535
add	t1, 1
	mul	t1, r7
	div	t0, t1
	rem	t0, 256
	rem	t0, 256
	mov	r7, r6
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t1, r6
	rem	t1, 4
	div	r6, 4
	mov	t2, [r6]
	div	t1, 2
	mul	t1, 65535
add	t1, 1
	mul	t1, r7
	mov	r7, t2
	div	r7, t1
	rem	r7, 256
	sub	t0, r7
	mul	t0, t1
	add	t0, t2
	mov	[r6], t0
add	r3, -4
	jg	r5, 99999999, .LBB127_102
// %bb.103:                             // %.loopexit113.loopexit
                                        //   in Loop: Header=BB127_75 Depth=1
	mov	r5, 0
	sub	r5, r3
	jge	rax, 100, .LBB127_116
	jmp	.LBB127_117
.LBB127_104:                            //   in Loop: Header=BB127_75 Depth=1
	mov	r2, 0
	jmp	.LBB127_74
.LBB127_105:                            //   in Loop: Header=BB127_75 Depth=1
	mov	r1, 9
	jmp	.LBB127_111
.LBB127_106:                            //   in Loop: Header=BB127_75 Depth=1
	mov	r1, 8
	jmp	.LBB127_111
.LBB127_108:                            //   in Loop: Header=BB127_75 Depth=1
	mov	r1, 7
	jmp	.LBB127_111
.LBB127_109:                            //   in Loop: Header=BB127_75 Depth=1
	mov	r0, x0
	add	r0, x9
add	x13, 48
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r3, r0
	rem	r3, 4
	div	r3, 2
	div	r0, 4
	mov	r4, [r0]
	mul	r3, 65535
add	r3, 1
	mul	r3, r1
	rem	x13, 256
	mov	r1, r4
	div	r1, r3
	rem	r1, 256
	sub	x13, r1
	mul	x13, r3
	add	x13, r4
	mov	[r0], x13
	mov	r0, 1
	jmp	.LBB127_121
.LBB127_110:                            //   in Loop: Header=BB127_75 Depth=1
	mov	r1, 6
.LBB127_111:                            // %.thread98
                                        //   Parent Loop BB127_75 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r2, r1
	mov	r3, r0
add	r0, 4
	div	r3, 4
	mov	[r3], 808464432
add	r2, 2147483644
add	r1, -4
	jg	r2, -2147483645, .LBB127_111
// %bb.112:                             // %.loopexit5.i82
                                        //   in Loop: Header=BB127_75 Depth=1
	jz	r1, .LBB127_73
// %bb.113:                             // %.preheader110.preheader
                                        //   in Loop: Header=BB127_75 Depth=1
	mov	r2, 0
.LBB127_114:                            // %.preheader110
                                        //   Parent Loop BB127_75 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r3, r0
	add	r3, r2
	mov	r4, r3
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r3
	rem	r5, 4
	div	r3, 4
	mov	r6, [r3]
	div	r5, 2
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	mov	r4, r6
	div	r4, r5
	rem	r4, 256
	mov	r7, 48
	sub	r7, r4
	mul	r7, r5
	add	r7, r6
add	r2, 1
	mov	[r3], r7
	jne	r1, r2, .LBB127_114
	jmp	.LBB127_73
.LBB127_115:                            //   in Loop: Header=BB127_75 Depth=1
	mov	r1, [x14+3]                     // 4-byte Reload
	jl	rax, 100, .LBB127_117
.LBB127_116:                            // %memcpy.exit87.loopexit
                                        //   in Loop: Header=BB127_75 Depth=1
	mov	r3, rax
	div	r3, 4
	rem	r3, 16384
	mul	r3, 4
	div	r3, 4
	mul	r3, 5243
	div	r3, 131072
	mov	r7, r3
	mul	r7, -100
	add	r7, rax
	rem	r7, 65536
	mov	r4, r0
	add	r4, r2
	sub	r4, r5
	mul	r7, 2
	mov	r6, r4
	add	r7, r1
add	r6, -1
	mov	r5, r7
add	r5, 1
	mov	t0, r7
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r7
	rem	t1, 4
	div	t1, 2
	div	r7, 4
	mov	r7, [r7]
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	div	r7, t1
	rem	r7, 256
	mov	t0, r6
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r6
	rem	t1, 4
	div	t1, 2
	div	r6, 4
	mov	t2, [r6]
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	rem	r7, 256
	mov	t0, t2
	div	t0, t1
	rem	t0, 256
	sub	r7, t0
	mul	r7, t1
	add	r7, t2
	mov	[r6], r7
	mov	r6, r5
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r5
	rem	r7, 4
	div	r7, 2
	div	r5, 4
	mov	r5, [r5]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	div	r5, r7
	rem	r5, 256
	mov	r6, r4
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r4
	rem	r7, 4
	div	r7, 2
	div	r4, 4
	mov	t0, [r4]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	rem	r5, 256
	mov	r6, t0
	div	r6, r7
	rem	r6, 256
	sub	r5, r6
	mul	r5, r7
	add	r5, t0
	mov	[r4], r5
	mov	rax, r3
.LBB127_117:                            // %memcpy.exit87
                                        //   in Loop: Header=BB127_75 Depth=1
	jl	rax, 10, .LBB127_119
// %bb.118:                             //   in Loop: Header=BB127_75 Depth=1
	mul	rax, 2
	add	rax, r1
	mov	r1, rax
add	r1, 1
	mov	r3, r1
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r1
	rem	r4, 4
	div	r4, 2
	div	r1, 4
	mov	r1, [r1]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	div	r1, r4
	rem	r1, 256
	mov	r3, r0
add	r3, 2
	rem	r1, 256
	mov	r4, r3
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r3
	rem	r5, 4
	div	r3, 4
	mov	r6, [r3]
	div	r5, 2
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	mov	r4, r6
	div	r4, r5
	rem	r4, 256
	sub	r1, r4
	mul	r1, r5
	add	r1, r6
	mov	r4, r0
add	r4, 1
	mov	[r3], r1
	mov	r1, r4
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r3, r4
	rem	r3, 4
	div	r4, 4
	mov	r5, [r4]
	div	r3, 2
	mul	r3, 65535
add	r3, 1
	mul	r3, r1
	mov	r1, r5
	div	r1, r3
	rem	r1, 256
	mov	r6, 46
	sub	r6, r1
	mul	r6, r3
	add	r6, r5
	mov	[r4], r6
	mov	r1, rax
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r3, rax
	rem	r3, 4
	div	r3, 2
	div	rax, 4
	mov	rax, [rax]
	mul	r3, 65535
add	r3, 1
	mul	r3, r1
	div	rax, r3
	rem	rax, 256
	jmp	.LBB127_120
.LBB127_119:                            //   in Loop: Header=BB127_75 Depth=1
	mov	r1, r0
add	r1, 1
	mov	r3, r1
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r1
	rem	r4, 4
	div	r1, 4
	mov	r5, [r1]
	div	r4, 2
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	mov	r3, r5
	div	r3, r4
	rem	r3, 256
	mov	r6, 46
	sub	r6, r3
	mul	r6, r4
	add	r6, r5
	mov	[r1], r6
	mov	r1, rax
	div	r1, 16
	rem	r1, 4
	mul	r1, 16
	sub	rax, r1
add	rax, 48
.LBB127_120:                            //   in Loop: Header=BB127_75 Depth=1
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r3, r0
	rem	r3, 4
	div	r3, 2
	div	r0, 4
	mov	r4, [r0]
	mul	r3, 65535
add	r3, 1
	mul	r3, r1
	rem	rax, 256
	mov	r1, r4
	div	r1, r3
	rem	r1, 256
	sub	rax, r1
	mul	rax, r3
	add	rax, r4
	mov	[r0], rax
	mov	r0, r2
add	r0, 1
.LBB127_121:                            //   in Loop: Header=BB127_75 Depth=1
	add	x9, r0
	jmp	.LBB127_74
.LBB127_122:
	mov	r2, 9
	jmp	.LBB127_138
.LBB127_123:
	mov	r0, [x14+1]                     // 4-byte Reload
	jl	r0, 0, .LBB127_172
// %bb.124:
	mov	r2, x11
.LBB127_125:                            // %.loopexit114
	mov	r0, [x14]                       // 4-byte Reload
	sub	r0, r2
	mov	r3, 0
	mov	x11, r2
	mov	rax, 0
	jmp	.LBB127_146
.LBB127_126:
	mov	r0, r2
	mov	r4, r6
	mov	r5, r0
add	r5, -2147483648
	jl	r5, -2147483644, .LBB127_132
.LBB127_127:
	jl	r5, -2147483632, .LBB127_130
.LBB127_128:                            // %.preheader.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r5, r0
	mov	r6, r4
add	r6, 4
	mov	r7, r4
	div	r7, 4
	mov	[r7], 808464432
	mov	r7, r4
add	r7, 8
	div	r6, 4
	mov	[r6], 808464432
	mov	r6, r4
add	r6, 12
	div	r7, 4
	mov	[r7], 808464432
add	r4, 16
	div	r6, 4
	mov	[r6], 808464432
add	r5, 2147483632
add	r0, -16
	jg	r5, -2147483633, .LBB127_128
// %bb.129:
	jle	r0, 3, .LBB127_132
.LBB127_130:                            // %.preheader418
	mov	r5, r4
	mov	r6, r0
.LBB127_131:                            // =>This Inner Loop Header: Depth=1
add	r4, 4
	div	r5, 4
add	r0, -4
	mov	r7, r6
add	r7, 2147483644
	mov	[r5], 808464432
	mov	r5, r4
	mov	r6, r0
	jg	r7, -2147483645, .LBB127_131
.LBB127_132:                            // %.loopexit5.i
	jz	r0, .LBB127_135
// %bb.133:                             // %.preheader.preheader
	mov	r5, r4
.LBB127_134:                            // %.preheader
                                        // =>This Inner Loop Header: Depth=1
add	r0, -1
add	r5, 1
	mov	r6, r4
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r4
	rem	r7, 4
	div	r4, 4
	mov	t0, [r4]
	div	r7, 2
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	mov	r6, t0
	div	r6, r7
	rem	r6, 256
	mov	t1, 48
	sub	t1, r6
	mul	t1, r7
	add	t1, t0
	mov	[r4], t1
	mov	r4, r5
	jnz	r0, .LBB127_134
.LBB127_135:                            // %memset.exit
	add	r3, r2
	mov	r0, r3
.LBB127_136:                            // %memcpy.exit65
	add	x0, r0
	mov	r2, x0
add	r2, 1
	mov	r3, x0
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, x0
	rem	r4, 4
	div	r4, 2
	mov	r5, x0
	div	r5, 4
	mov	r6, [r5]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	mov	r3, 101
	mov	r7, r6
	div	r7, r4
	rem	r7, 256
	sub	r3, r7
	mul	r3, r4
	add	r3, r6
	mov	[r5], r3
	mov	r3, x0
add	r3, 2
	mov	r4, r2
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r2
	rem	r5, 4
	div	r5, 2
	div	r2, 4
	mov	r6, [r2]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	mov	r4, 43
	mov	r7, r6
	div	r7, r5
	rem	r7, 256
	sub	r4, r7
	mul	r4, r5
	add	r4, r6
	mov	[r2], r4
add	x0, 3
	mov	r2, r3
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r4, r3
	rem	r4, 4
	div	r3, 4
	mov	r5, [r3]
	div	r4, 2
	mul	r4, 65535
add	r4, 1
	mul	r4, r2
	mov	r2, r5
	div	r2, r4
	rem	r2, 256
	mov	r6, 48
	sub	r6, r2
	mul	r6, r4
	add	r6, r5
	mov	[r3], r6
	mov	r2, x0
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, x0
	rem	r3, 4
	div	x0, 4
	mov	r4, [x0]
	div	r3, 2
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	mov	r2, r4
	div	r2, r3
	rem	r2, 256
	sub	r1, r2
	mul	r1, r3
	add	r1, r4
	mov	[x0], r1
	jmp	.LBB127_202
.LBB127_137:
	mov	r2, 9
	mov	rax, 0
.LBB127_138:
	mov	r1, [x14]                       // 4-byte Reload
	mov	r4, [x14+1]                     // 4-byte Reload
	mov	r0, r1
	sub	r0, x11
	mov	r5, r0
add	r5, -2147483648
	mov	r6, r2
add	r6, -2147483648
	mov	r3, 0
	jle	r6, r5, .LBB127_146
// %bb.139:
	mov	r3, [x14+2]                     // 4-byte Reload
	sub	r3, r2
add	r3, 1
.LBB127_140:                            // =>This Inner Loop Header: Depth=1
	mov	r2, rax
	mov	r5, rax
	div	r5, 2
	mov	r6, r5
	div	r6, 1073741824
	mul	r6, -2147483648
	sub	r5, r6
	div	r5, 10
	mov	r6, r5
	mul	r6, 2
	mul	r5, 20
	mov	r7, rax
	sub	r7, r5
add	r7, -2147483648
	inline execute store success score rax vm_regs if score r7 vm_regs matches -2147483638..
add	r3, 1
	add	rax, r6
	jne	x11, r3, .LBB127_140
// %bb.141:
	mov	r3, rax
	mul	r3, -10
	add	r3, r2
	jne	r3, 5, .LBB127_146
// %bb.142:
	sub	r1, x1
	add	r4, r1
	mov	r3, 0
	sub	r3, r4
	jl	r3, 1, .LBB127_204
// %bb.143:
	mov	r2, 1
	jg	r3, 59, .LBB127_147
// %bb.144:
	inline execute store success score r4 vm_regs unless score x2 vm_regs matches 0
	inline execute store success score r5 vm_regs unless score x3 vm_regs matches 0
	add	r5, r4
	jz	r5, .LBB127_213
// %bb.145:
	mov	r2, rax
	mov	r4, r3
	rem	r4, 2
	mov	r5, 2
	sub	r5, r4
	mov	r6, r3
	div	r6, 4
	rem	r6, 2
	mul	r6, 15
add	r6, 1
	mov	r7, r3
	div	r7, 2
	rem	r7, 2
	mul	r7, 3
add	r7, 1
	mul	r7, r6
	mov	r6, r3
	div	r6, 8
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mul	r6, r7
	mov	r7, r3
	div	r7, 16
	rem	r7, 2
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	mov	r6, 1073741824
	div	r6, r7
	mov	t0, 2147483647
	div	t0, r6
	div	t0, r5
add	r4, 1
	mul	r4, r7
	sub	t0, r4
	mov	r5, 0
	sub	r5, r4
	sub	r5, t0
	div	r3, 32
	mul	r5, r3
	add	r5, t0
	mul	r3, r4
	mov	r6, -1
	sub	r6, r5
	sub	r4, r3
add	r4, -1
	mov	t4, x3
	mov	t5, r6
	call	__mcasm_and_255
	mov	r3, rax
	mov	t4, x2
	mov	t5, r4
	call	__mcasm_and_255
	mov	r4, rax
	inline execute store success score r3 vm_regs unless score r3 vm_regs matches 0
	inline execute store success score r4 vm_regs unless score r4 vm_regs matches 0
	add	r4, r3
	inline execute store success score r3 vm_regs if score r4 vm_regs matches 0
	mov	rax, r2
	jmp	.LBB127_205
.LBB127_146:
	inline execute store success score r2 vm_regs unless score r3 vm_regs matches ..5
.LBB127_147:
	jz	x11, .LBB127_152
// %bb.148:
	mov	r1, x0
	add	r1, x9
	jz	rax, .LBB127_157
// %bb.149:
	mov	r4, r0
add	r4, -1
	jz	r4, .LBB127_162
// %bb.150:
	mov	r5, x9
	add	r5, r0
	add	r5, x0
add	r5, -1
	mov	r7, 0
	mov	r6, mcasm_static_a30110c89fa4a7c072b32693b6050d1a
	mul	r6, 4
add	r4, -2147483648
	mov	t0, rax
	mov	r3, 0
.LBB127_151:                            // %memcpy.exit92
                                        // =>This Inner Loop Header: Depth=1
	mov	t1, t0
	div	t1, 2
	mov	t2, t1
	div	t2, 1073741824
	mul	t2, -2147483648
	sub	t1, t2
	div	t1, 100
	mov	t2, t1
	mul	t2, 2
	mul	t1, 200
	mov	t3, t0
	sub	t3, t1
add	t3, -2147483648
	inline execute store success score rax vm_regs if score t3 vm_regs matches -2147483548..
	add	rax, t2
	mov	t2, rax
	mul	t2, -100
	add	t2, t0
	mul	t2, 2
	mov	t1, r5
	add	t2, r6
add	t1, -1
	mov	t0, t2
add	t0, 1
	mov	t3, t2
	rem	t3, 2
	mul	t3, 255
add	t3, 1
	mov	t4, t2
	rem	t4, 4
	div	t4, 2
	div	t2, 4
	mov	t2, [t2]
	mul	t4, 65535
add	t4, 1
	mul	t4, t3
	div	t2, t4
	rem	t2, 256
	rem	t2, 256
	mov	t3, t1
	rem	t3, 2
	mul	t3, 255
add	t3, 1
	mov	t4, t1
	rem	t4, 4
	div	t1, 4
	mov	t5, [t1]
	div	t4, 2
	mul	t4, 65535
add	t4, 1
	mul	t4, t3
	mov	t3, t5
	div	t3, t4
	rem	t3, 256
	sub	t2, t3
	mul	t2, t4
	add	t2, t5
	mov	[t1], t2
	mov	t1, t0
	rem	t1, 2
	mul	t1, 255
add	t1, 1
	mov	t2, t0
	rem	t2, 4
	div	t2, 2
	div	t0, 4
	mov	t0, [t0]
	mul	t2, 65535
add	t2, 1
	mul	t2, t1
	div	t0, t2
	rem	t0, 256
	rem	t0, 256
	mov	t1, r5
	rem	t1, 2
	mul	t1, 255
add	t1, 1
	mov	t2, r5
	rem	t2, 4
	mov	t3, r5
	div	t3, 4
	mov	t4, [t3]
	div	t2, 2
	mul	t2, 65535
add	t2, 1
	mul	t2, t1
	mov	t1, t4
	div	t1, t2
	rem	t1, 256
	sub	t0, t1
	mul	t0, t2
	add	t0, t4
	mov	[t3], t0
add	r3, 2
	mov	t1, r7
add	t1, -2147483646
add	r5, -2
	mov	t0, rax
	mov	r7, r3
	jl	t1, r4, .LBB127_151
	jmp	.LBB127_163
.LBB127_152:
	mov	r1, [x14+2]                     // 4-byte Reload
	jz	r1, .LBB127_165
// %bb.153:
	mov	r1, x0
	add	r1, x9
	mov	r5, 0
	mov	r4, rax
add	r4, -2147483648
	mov	r3, r1
	add	r3, r0
	jl	r4, -2147473648, .LBB127_154
// %bb.166:
	mov	r4, 0
	mov	r5, mcasm_static_a30110c89fa4a7c072b32693b6050d1a
	mul	r5, 4
.LBB127_167:                            // %memcpy.exit93
                                        // =>This Inner Loop Header: Depth=1
	mov	r6, rax
	mov	r7, rax
	div	r7, 2
	mov	t0, r7
	div	t0, 1073741824
	mul	t0, -2147483648
	sub	r7, t0
	div	r7, 10000
	mov	t0, r7
	mul	t0, 2
	mul	r7, 20000
	mov	t1, rax
	sub	t1, r7
add	t1, -2147483648
	inline execute store success score rax vm_regs if score t1 vm_regs matches -2147473648..
	add	rax, t0
	mov	r7, rax
	mul	r7, -10000
	add	r7, r6
	mov	t0, r7
	div	t0, 2
	mov	t1, t0
	div	t1, 1073741824
	mul	t1, -2147483648
	sub	t0, t1
	div	t0, 100
	mov	t1, t0
	mul	t1, 2
	mul	t0, 200
	mov	t2, r7
	sub	t2, t0
add	t2, -2147483648
	inline execute store success score t0 vm_regs if score t2 vm_regs matches -2147483548..
	add	t0, t1
	mov	t3, t0
	mul	t3, -100
	add	t3, r7
	mov	r7, r3
	add	r7, r4
	mul	t3, 2
	mov	t2, r7
	add	t3, r5
add	t2, -1
	mov	t1, t3
add	t1, 1
	mov	t4, t3
	rem	t4, 2
	mul	t4, 255
add	t4, 1
	mov	t5, t3
	rem	t5, 4
	div	t5, 2
	div	t3, 4
	mov	t3, [t3]
	mul	t5, 65535
add	t5, 1
	mul	t5, t4
	div	t3, t5
	rem	t3, 256
	rem	t3, 256
	mov	t4, t2
	rem	t4, 2
	mul	t4, 255
add	t4, 1
	mov	t5, t2
	rem	t5, 4
	div	t2, 4
	mov	t6, [t2]
	div	t5, 2
	mul	t5, 65535
add	t5, 1
	mul	t5, t4
	mov	t4, t6
	div	t4, t5
	rem	t4, 256
	sub	t3, t4
	mul	t3, t5
	add	t3, t6
	mov	[t2], t3
	mov	t2, t1
	rem	t2, 2
	mul	t2, 255
add	t2, 1
	mov	t3, t1
	rem	t3, 4
	div	t3, 2
	div	t1, 4
	mov	t1, [t1]
	mul	t3, 65535
add	t3, 1
	mul	t3, t2
	div	t1, t3
	rem	t1, 256
	rem	t1, 256
	mov	t2, r7
	rem	t2, 2
	mul	t2, 255
add	t2, 1
	mov	t3, r7
	rem	t3, 4
	mov	t4, r7
	div	t4, 4
	mov	t5, [t4]
	div	t3, 2
	mul	t3, 65535
add	t3, 1
	mul	t3, t2
	mov	t2, t5
	div	t2, t3
	rem	t2, 256
	sub	t1, t2
	mul	t1, t3
	add	t1, t5
	mov	[t4], t1
	mul	t0, 2
	mov	t2, r7
	add	t0, r5
add	t2, -3
	mov	t1, t0
add	t1, 1
	mov	t3, t0
	rem	t3, 2
	mul	t3, 255
add	t3, 1
	mov	t4, t0
	rem	t4, 4
	div	t4, 2
	div	t0, 4
	mov	t0, [t0]
	mul	t4, 65535
add	t4, 1
	mul	t4, t3
	div	t0, t4
	rem	t0, 256
add	r7, -2
	rem	t0, 256
	mov	t3, t2
	rem	t3, 2
	mul	t3, 255
add	t3, 1
	mov	t4, t2
	rem	t4, 4
	div	t2, 4
	mov	t5, [t2]
	div	t4, 2
	mul	t4, 65535
add	t4, 1
	mul	t4, t3
	mov	t3, t5
	div	t3, t4
	rem	t3, 256
	sub	t0, t3
	mul	t0, t4
	add	t0, t5
	mov	[t2], t0
	mov	t0, t1
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t2, t1
	rem	t2, 4
	div	t2, 2
	div	t1, 4
	mov	t1, [t1]
	mul	t2, 65535
add	t2, 1
	mul	t2, t0
	div	t1, t2
	rem	t1, 256
	rem	t1, 256
	mov	t0, r7
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t2, r7
	rem	t2, 4
	div	r7, 4
	mov	t3, [r7]
	div	t2, 2
	mul	t2, 65535
add	t2, 1
	mul	t2, t0
	mov	t0, t3
	div	t0, t2
	rem	t0, 256
	sub	t1, t0
	mul	t1, t2
	add	t1, t3
	mov	[r7], t1
add	r6, -2147483648
add	r4, -4
	jg	r6, -2047483649, .LBB127_167
// %bb.168:                             // %.loopexit104.loopexit
	mov	r5, 0
	sub	r5, r4
	jge	rax, 100, .LBB127_169
.LBB127_155:                            // %memcpy.exit95
	jl	rax, 10, .LBB127_170
.LBB127_156:
	mul	rax, 2
	mov	r3, mcasm_static_a30110c89fa4a7c072b32693b6050d1a
	mul	r3, 4
	add	r3, rax
	mov	r4, r3
add	r4, 1
	mov	r5, r4
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r4
	rem	r6, 4
	div	r6, 2
	div	r4, 4
	mov	r4, [r4]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r4, r6
	rem	r4, 256
	mov	r5, r1
add	r5, 2
	rem	r4, 256
	mov	r6, r5
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r5
	rem	r7, 4
	div	r5, 4
	mov	t0, [r5]
	div	r7, 2
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	mov	r6, t0
	div	r6, r7
	rem	r6, 256
	sub	r4, r6
	mul	r4, r7
	add	r4, t0
	mov	r6, r1
add	r6, 1
	mov	[r5], r4
	mov	r4, r6
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r6
	rem	r5, 4
	div	r5, 2
	div	r6, 4
	mov	r7, [r6]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	mov	r4, 46
	mov	t0, r7
	div	t0, r5
	rem	t0, 256
	sub	r4, t0
	mul	r4, r5
	add	r4, r7
	mov	[r6], r4
	mov	r4, r3
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r3
	rem	r5, 4
	div	r5, 2
	div	r3, 4
	mov	rax, [r3]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	rax, r5
	rem	rax, 256
	jmp	.LBB127_171
.LBB127_157:
	mov	r3, r1
	rem	r3, 4
	jz	r3, .LBB127_173
// %bb.158:                             // %.preheader106.preheader
	mov	r3, x0
	add	r3, x9
add	r3, 1
	mov	r4, 0
.LBB127_159:                            // %.preheader106
                                        // =>This Inner Loop Header: Depth=1
	je	r0, r4, .LBB127_183
// %bb.160:                             //   in Loop: Header=BB127_159 Depth=1
	mov	r5, r1
	add	r5, r4
	mov	r6, r5
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r5
	rem	r7, 4
	div	r5, 4
	mov	t0, [r5]
	div	r7, 2
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	mov	r6, t0
	div	r6, r7
	rem	r6, 256
	mov	t1, 48
	sub	t1, r6
	mul	t1, r7
	add	t1, t0
	mov	[r5], t1
	mov	r5, r3
	add	r5, r4
	rem	r5, 4
add	r4, 1
	jnz	r5, .LBB127_159
// %bb.161:                             // %.loopexit7.i88.loopexit
	add	r1, r4
	mov	r3, r0
	sub	r3, r4
	jmp	.LBB127_174
.LBB127_154:                            // %.loopexit104
	jl	rax, 100, .LBB127_155
.LBB127_169:                            // %memcpy.exit95.loopexit
	mov	r4, rax
	div	r4, 4
	rem	r4, 16384
	mul	r4, 4
	div	r4, 4
	mul	r4, 5243
	div	r4, 131072
	mov	r7, r4
	mul	r7, -100
	add	r7, rax
	rem	r7, 65536
	sub	r3, r5
	mul	r7, 2
	mov	r6, r3
	mov	t0, mcasm_static_a30110c89fa4a7c072b32693b6050d1a
	mul	t0, 4
	add	t0, r7
add	r6, -1
	mov	r5, t0
add	r5, 1
	mov	r7, t0
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t1, t0
	rem	t1, 4
	div	t1, 2
	div	t0, 4
	mov	t0, [t0]
	mul	t1, 65535
add	t1, 1
	mul	t1, r7
	div	t0, t1
	rem	t0, 256
	mov	r7, r6
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t1, r6
	rem	t1, 4
	div	t1, 2
	div	r6, 4
	mov	t2, [r6]
	mul	t1, 65535
add	t1, 1
	mul	t1, r7
	rem	t0, 256
	mov	r7, t2
	div	r7, t1
	rem	r7, 256
	sub	t0, r7
	mul	t0, t1
	add	t0, t2
	mov	[r6], t0
	mov	r6, r5
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r5
	rem	r7, 4
	div	r7, 2
	div	r5, 4
	mov	r5, [r5]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	div	r5, r7
	rem	r5, 256
	mov	r6, r3
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r3
	rem	r7, 4
	div	r7, 2
	div	r3, 4
	mov	t0, [r3]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	rem	r5, 256
	mov	r6, t0
	div	r6, r7
	rem	r6, 256
	sub	r5, r6
	mul	r5, r7
	add	r5, t0
	mov	[r3], r5
	mov	rax, r4
	jge	rax, 10, .LBB127_156
.LBB127_170:
	mov	r3, r1
add	r3, 1
	mov	r4, r3
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r3
	rem	r5, 4
	div	r5, 2
	div	r3, 4
	mov	r6, [r3]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	mov	r4, 46
	mov	r7, r6
	div	r7, r5
	rem	r7, 256
	sub	r4, r7
	mul	r4, r5
	add	r4, r6
	mov	[r3], r4
	mov	r3, rax
	div	r3, 16
	rem	r3, 4
	mul	r3, 16
	sub	rax, r3
add	rax, 48
.LBB127_171:
	mov	r3, r1
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r1
	rem	r4, 4
	div	r4, 2
	div	r1, 4
	mov	r5, [r1]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	rem	rax, 256
	mov	r3, r5
	div	r3, r4
	rem	r3, 256
	sub	rax, r3
	mul	rax, r4
	add	rax, r5
	mov	[r1], rax
add	r0, 1
	jmp	.LBB127_183
.LBB127_162:
	mov	r3, 0
.LBB127_163:                            // %.loopexit108
	mov	r4, r0
add	r4, -2147483648
	mov	r5, r3
add	r5, -2147483648
	jge	r5, r4, .LBB127_183
// %bb.164:
	mov	r4, rax
	div	r4, 2
	mov	r5, r4
	div	r5, 1073741824
	mul	r5, -2147483648
	sub	r4, r5
	div	r4, 10
	mul	r4, 20
	sub	rax, r4
	mov	r4, rax
add	r4, -2147483648
	inline execute store success score r4 vm_regs if score r4 vm_regs matches -2147483638..
	mul	r4, 10
	sub	rax, r4
	add	r1, r0
	sub	r1, r3
add	r1, -1
add	rax, 48
	mov	r3, r1
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r1
	rem	r4, 4
	div	r4, 2
	div	r1, 4
	mov	r5, [r1]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	rem	rax, 256
	mov	r3, r5
	div	r3, r4
	rem	r3, 256
	sub	rax, r3
	mul	rax, r4
	add	rax, r5
	mov	[r1], rax
	jmp	.LBB127_183
.LBB127_165:
	mov	r0, x0
	add	r0, x9
add	rax, 48
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r3, r0
	rem	r3, 4
	div	r3, 2
	div	r0, 4
	mov	r4, [r0]
	mul	r3, 65535
add	r3, 1
	mul	r3, r1
	rem	rax, 256
	mov	r1, r4
	div	r1, r3
	rem	r1, 256
	sub	rax, r1
	mul	rax, r3
	add	rax, r4
	mov	[r0], rax
	mov	r0, 1
	jmp	.LBB127_183
.LBB127_172:
	mov	x5, 0
	jmp	.LBB127_71
.LBB127_173:
	mov	r3, r0
.LBB127_174:                            // %.loopexit7.i88
	mov	r4, r3
add	r4, -2147483648
	jl	r4, -2147483644, .LBB127_180
// %bb.175:
	jl	r4, -2147483632, .LBB127_178
.LBB127_176:                            // %.preheader.i90
                                        // =>This Inner Loop Header: Depth=1
	mov	r4, r3
	mov	r5, r1
add	r5, 4
	mov	r6, r1
	div	r6, 4
	mov	[r6], 808464432
	mov	r6, r1
add	r6, 8
	div	r5, 4
	mov	[r5], 808464432
	mov	r5, r1
add	r5, 12
	div	r6, 4
	mov	[r6], 808464432
add	r1, 16
	div	r5, 4
	mov	[r5], 808464432
add	r4, 2147483632
add	r3, -16
	jg	r4, -2147483633, .LBB127_176
// %bb.177:
	jle	r3, 3, .LBB127_180
.LBB127_178:                            // %.preheader435
	mov	r4, r1
	mov	r5, r3
.LBB127_179:                            // =>This Inner Loop Header: Depth=1
add	r1, 4
	div	r4, 4
add	r3, -4
	mov	r6, r5
add	r6, 2147483644
	mov	[r4], 808464432
	mov	r4, r1
	mov	r5, r3
	jg	r6, -2147483645, .LBB127_179
.LBB127_180:                            // %.loopexit5.i89
	jz	r3, .LBB127_183
// %bb.181:                             // %.preheader105.preheader
	mov	r4, r1
.LBB127_182:                            // %.preheader105
                                        // =>This Inner Loop Header: Depth=1
add	r3, -1
add	r4, 1
	mov	r5, r1
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r1
	rem	r6, 4
	div	r1, 4
	mov	r7, [r1]
	div	r6, 2
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	mov	r5, r7
	div	r5, r6
	rem	r5, 256
	mov	t0, 48
	sub	t0, r5
	mul	t0, r6
	add	t0, r7
	mov	[r1], t0
	mov	r1, r4
	jnz	r3, .LBB127_182
.LBB127_183:                            // %memset.exit91
	add	r0, x9
	jz	r2, .LBB127_197
// %bb.184:
	jz	r0, .LBB127_195
// %bb.185:                             // %.preheader103.preheader
	mov	r4, x0
add	r4, -1
	mov	r1, r0
	jmp	.LBB127_187
.LBB127_186:                            //   in Loop: Header=BB127_187 Depth=1
add	r1, -1
	jz	r1, .LBB127_195
.LBB127_187:                            // %.preheader103
                                        // =>This Inner Loop Header: Depth=1
	mov	r3, r4
	add	r3, r1
	mov	r7, r3
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	r5, r3
	rem	r5, 4
	div	r5, 2
	div	r3, 4
	mov	r6, [r3]
	mul	r5, 65535
add	r5, 1
	mul	r5, r7
	div	r6, r5
	rem	r6, 256
	je	r6, 46, .LBB127_186
// %bb.188:                             // %.preheader103
                                        //   in Loop: Header=BB127_187 Depth=1
	jne	r6, 57, .LBB127_191
// %bb.189:                             //   in Loop: Header=BB127_187 Depth=1
	mov	r2, [r3]
	mov	r6, r2
	div	r6, r5
	rem	r6, 256
	mov	r7, 48
	sub	r7, r6
	mul	r7, r5
	add	r7, r2
	mov	[r3], r7
	mov	r2, 1
	jmp	.LBB127_186
.LBB127_195:
	mov	r1, 0
.LBB127_196:                            // %.loopexit
	add	r1, x0
	mov	r2, r1
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r1
	rem	r3, 4
	div	r3, 2
	div	r1, 4
	mov	r4, [r1]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	mov	r2, 49
	mov	r5, r4
	div	r5, r3
	rem	r5, 256
	sub	r2, r5
	mul	r2, r3
	add	r2, r4
	mov	[r1], r2
add	x1, 1
.LBB127_197:
	mov	r1, x0
	add	r1, r0
	mov	r2, r1
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r1
	rem	r3, 4
	div	r3, 2
	mov	r4, r1
	div	r4, 4
	mov	r5, [r4]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	mov	r2, 101
	mov	r6, r5
	div	r6, r3
	rem	r6, 256
	sub	r2, r6
	mul	r2, r3
	add	r2, r5
	mov	[r4], r2
	mov	r2, 43
	inline execute unless score x1 vm_regs matches 0.. run scoreboard players set r2 vm_regs 45
	jg	x1, -1, .LBB127_199
// %bb.198:
	mov	r3, 0
	sub	r3, x1
	mov	x1, r3
.LBB127_199:
	mov	r3, r1
add	r3, 1
	mov	r4, r3
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r3
	rem	r5, 4
	div	r5, 2
	div	r3, 4
	mov	r6, [r3]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	rem	r2, 256
	mov	r4, r6
	div	r4, r5
	rem	r4, 256
	sub	r2, r4
	mul	r2, r5
	add	r2, r6
	mov	[r3], r2
	mov	r3, r0
add	r3, 2
	jl	x1, 100, .LBB127_201
// %bb.200:                             // %memcpy.exit96
	mov	r2, x1
	div	r2, 2
	mov	r4, r2
	div	r4, 1073741824
	mul	r4, -2147483648
	sub	r2, r4
	div	r2, 10
	mov	r4, r2
	mul	r4, 2
	mul	r2, 20
	mov	r5, x1
	sub	r5, r2
add	r5, -2147483648
	inline execute store success score r2 vm_regs if score r5 vm_regs matches -2147483638..
	add	r2, r4
	mov	r4, r2
	mul	r4, 2
	mov	r5, mcasm_static_a30110c89fa4a7c072b32693b6050d1a
	mul	r5, 4
	add	r5, r4
	add	x0, r3
	mov	r4, r5
add	r4, 1
	mov	r3, r5
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r6, r5
	rem	r6, 4
	div	r6, 2
	div	r5, 4
	mov	r5, [r5]
	mul	r6, 65535
add	r6, 1
	mul	r6, r3
	div	r5, r6
	rem	r5, 256
	mov	r3, x0
add	r3, 1
	rem	r5, 256
	mov	r6, x0
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, x0
	rem	r7, 4
	div	x0, 4
	mov	t0, [x0]
	div	r7, 2
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	mov	r6, t0
	div	r6, r7
	rem	r6, 256
	sub	r5, r6
	mul	r5, r7
	add	r5, t0
	mov	[x0], r5
	mov	r5, r4
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r4
	rem	r6, 4
	div	r6, 2
	div	r4, 4
	mov	r4, [r4]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r4, r6
	rem	r4, 256
	rem	r4, 256
	mov	r5, r3
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r3
	rem	r6, 4
	div	r3, 4
	mov	r7, [r3]
	div	r6, 2
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	mov	r5, r7
	div	r5, r6
	rem	r5, 256
	sub	r4, r5
	mul	r4, r6
	add	r4, r7
	mul	r2, 246
	add	r2, x1
	mov	[r3], r4
	mov	r3, r2
	div	r3, 16
	rem	r3, 4
	mul	r3, 16
	sub	r2, r3
add	r2, 48
add	r1, 4
	rem	r2, 256
	mov	r3, r1
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r1
	rem	r4, 4
	div	r1, 4
	mov	r5, [r1]
	div	r4, 2
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	mov	r3, r5
	div	r3, r4
	rem	r3, 256
	sub	r2, r3
	mul	r2, r4
	add	r2, r5
	mov	[r1], r2
add	r0, 5
	jmp	.LBB127_203
.LBB127_201:                            // %memcpy.exit97
	mul	x1, 2
	mov	r1, mcasm_static_a30110c89fa4a7c072b32693b6050d1a
	mul	r1, 4
	add	r1, x1
	add	x0, r3
	mov	r2, r1
add	r2, 1
	mov	r3, r1
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r1
	rem	r4, 4
	div	r4, 2
	div	r1, 4
	mov	r5, [r1]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	div	r5, r4
	rem	r5, 256
	mov	r1, x0
add	r1, 1
	mov	r3, x0
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, x0
	rem	r4, 4
	div	r4, 2
	div	x0, 4
	mov	r6, [x0]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	rem	r5, 256
	mov	r3, r6
	div	r3, r4
	rem	r3, 256
	sub	r5, r3
	mul	r5, r4
	add	r5, r6
	mov	[x0], r5
	mov	r3, r2
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r2
	rem	r4, 4
	div	r4, 2
	div	r2, 4
	mov	r2, [r2]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	div	r2, r4
	rem	r2, 256
	mov	r3, r1
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r1
	rem	r4, 4
	div	r4, 2
	div	r1, 4
	mov	r5, [r1]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	rem	r2, 256
	mov	r3, r5
	div	r3, r4
	rem	r3, 256
	sub	r2, r3
	mul	r2, r4
	add	r2, r5
	mov	[r1], r2
.LBB127_202:                            // %memcpy.exit63
add	r0, 4
.LBB127_203:                            // %memcpy.exit63
	mov	rax, r0
	mov	x13, [x14+10]                   // 4-byte Reload
	mov	x12, [x14+11]                   // 4-byte Reload
	mov	x11, [x14+12]                   // 4-byte Reload
	mov	x10, [x14+13]                   // 4-byte Reload
	mov	x9, [x14+14]                    // 4-byte Reload
	mov	x8, [x14+15]                    // 4-byte Reload
	mov	x7, [x14+16]                    // 4-byte Reload
	mov	x6, [x14+17]                    // 4-byte Reload
	mov	x5, [x14+18]                    // 4-byte Reload
	mov	x4, [x14+19]                    // 4-byte Reload
	mov	x3, [x14+20]                    // 4-byte Reload
	mov	x2, [x14+21]                    // 4-byte Reload
	mov	x1, [x14+22]                    // 4-byte Reload
	mov	x0, [x14+23]                    // 4-byte Reload
	mov	rsp, x15
	mov	x14, [rsp+1]
	mov	x15, [rsp]
add	rsp, 27
	ret
.LBB127_191:                            // %.preheader103
	je	r6, 45, .LBB127_196
// %bb.192:
	jne	r2, 2, .LBB127_194
// %bb.193:
	mov	r1, r6
	rem	r1, 2
	rem	r1, 256
	jz	r1, .LBB127_197
.LBB127_194:
	mov	r1, [r3]
add	r6, 1
	rem	r6, 256
	mov	r2, r1
	div	r2, r5
	rem	r2, 256
	sub	r6, r2
	mul	r6, r5
	add	r6, r1
	mov	[r3], r6
	jmp	.LBB127_197
.LBB127_204:
	mov	r3, 1
.LBB127_205:
	jg	r1, -1, .LBB127_211
// %bb.206:
	jz	r3, .LBB127_211
// %bb.207:
	inline execute store success score r2 vm_regs unless score x2 vm_regs matches 0
	inline execute store success score r3 vm_regs unless score x3 vm_regs matches 0
	add	r3, r2
	jz	r3, .LBB127_213
// %bb.208:                             // %.preheader109.preheader
	mov	r3, 0
	sub	r3, r1
	mov	r1, -1
.LBB127_209:                            // %.preheader109
                                        // =>This Inner Loop Header: Depth=1
	mov	r2, x2
	div	r2, 65536
	rem	r2, 65536
	mov	r4, r2
	mov	r5, x2
	rem	r5, 65536
	mul	r4, 52429
	mov	r6, r5
	mul	r6, 52429
	div	r6, 65536
	rem	r6, 65536
	add	r6, r4
	mov	r4, r6
	div	r4, 65536
	rem	r4, 65536
	rem	r6, 65536
	mul	r5, 52428
	add	r5, r6
	div	r5, 65536
	rem	r5, 65536
	add	r5, r4
	mul	r2, 52428
	add	r2, r5
	mov	r4, x2
	mul	r4, -858993460
	add	r4, r2
	mul	x3, -858993459
	add	x3, r4
	mul	x2, -858993459
	mov	r2, x3
add	r2, -2147483648
	inline execute store success score r2 vm_regs unless score r2 vm_regs matches -1288490189..
	mov	r4, x2
add	r4, -2147483648
	inline execute store success score r4 vm_regs unless score r4 vm_regs matches -1288490188..
	inline execute if score x3 vm_regs matches 858993459 run scoreboard players operation r2 vm_regs = r4 vm_regs
add	r1, 1
	jnz	r2, .LBB127_209
// %bb.210:
add	r3, -2147483648
add	r1, -2147483648
	mov	r2, 1
	jl	r1, r3, .LBB127_147
	jmp	.LBB127_212
.LBB127_211:
	inline execute store success score r2 vm_regs unless score r1 vm_regs matches ..-1
	rem	r3, 16
	rem	r2, 16
	mul	r2, 16
	add	r2, r3
	mov	r1, rax
	inline execute store result storage std:vm bitand.idx int 1 run scoreboard players get r2 vm_regs
	inline function std:_internal/bit_and_nibble with storage std:vm bitand
	mov	r3, rax
	mov	rax, r1
	mov	r2, 1
	jne	r3, 1, .LBB127_147
.LBB127_212:
	mov	r2, 2
	jmp	.LBB127_147
.LBB127_213:
	call	abort
// -- End function
// -- Begin function parse_exp10
parse_exp10:                            // @parse_exp10
// %bb.0:
	mov	r3, r0
	rem	r3, 4
	mov	r2, r0
	jz	r3, .LBB128_5
// %bb.1:                               // %.preheader12.preheader
	mov	r4, r0
add	r4, 1
	mov	r2, r0
.LBB128_2:                              // %.preheader12
                                        // =>This Inner Loop Header: Depth=1
	mov	r6, r2
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r2
	rem	r7, 4
	div	r7, 2
	mov	r5, r2
	div	r5, 4
	mov	r5, [r5]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	div	r5, r7
	rem	r5, 256
	jz	r5, .LBB128_3
// %bb.12:                              // %.preheader12
                                        //   in Loop: Header=BB128_2 Depth=1
	je	r5, 101, .LBB128_25
// %bb.13:                              //   in Loop: Header=BB128_2 Depth=1
add	r2, 1
	mov	r5, r4
	rem	r5, 4
add	r4, 1
	jnz	r5, .LBB128_2
.LBB128_5:                              // %.loopexit9.i
	mov	r4, r2
	div	r4, 4
	mov	r4, [r4]
	mov	r5, r4
	rem	r5, 256
	mov	r6, r4
	div	r6, 256
	rem	r6, 256
	mov	r7, r4
	div	r7, 65536
	rem	r7, 256
	mov	t0, r4
	div	t0, 16777216
	rem	t0, 256
	mul	t0, r5
	mul	t0, r6
	mul	t0, r7
	jz	t0, .LBB128_9
// %bb.6:
	mov	r5, 1701143909
.LBB128_7:                              // %.preheader5.i
                                        // =>This Inner Loop Header: Depth=1
	mov	t4, r4
	mov	t5, r5
	call	__mcasm_and_255
	mov	r6, rax
	add	r6, r6
	sub	r4, r6
add	r4, 1701143909
	mov	r6, r4
	rem	r6, 256
	mov	r7, r4
	div	r7, 256
	rem	r7, 256
	mov	t0, r4
	div	t0, 65536
	rem	t0, 256
	div	r4, 16777216
	rem	r4, 256
	mul	r4, r6
	mul	r4, r7
	mul	r4, t0
	jz	r4, .LBB128_9
// %bb.8:                               //   in Loop: Header=BB128_7 Depth=1
add	r2, 4
	mov	r4, r2
	div	r4, 4
	mov	r4, [r4]
	mov	r6, r4
	rem	r6, 256
	mov	r7, r4
	div	r7, 256
	rem	r7, 256
	mov	t0, r4
	div	t0, 65536
	rem	t0, 256
	mov	t1, r4
	div	t1, 16777216
	rem	t1, 256
	mul	t1, r6
	mul	t1, r7
	mul	t1, t0
	jnz	t1, .LBB128_7
.LBB128_9:                              // %.loopexit6.i.preheader
add	r2, -1
.LBB128_10:                             // %.loopexit6.i
                                        // =>This Inner Loop Header: Depth=1
add	r2, 1
	mov	r5, r2
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r2
	rem	r6, 4
	div	r6, 2
	mov	r4, r2
	div	r4, 4
	mov	r4, [r4]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r4, r6
	rem	r4, 256
	je	r4, 101, .LBB128_25
// %bb.11:                              // %.loopexit6.i
                                        //   in Loop: Header=BB128_10 Depth=1
	jnz	r4, .LBB128_10
.LBB128_3:                              // %.loopexit
	jz	r3, .LBB128_14
// %bb.4:                               // %.preheader7.preheader
	mov	r2, r0
add	r2, 1
.LBB128_22:                             // %.preheader7
                                        // =>This Inner Loop Header: Depth=1
	mov	r4, r0
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r0
	rem	r5, 4
	div	r5, 2
	mov	r3, r0
	div	r3, 4
	mov	r3, [r3]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	r3, r5
	rem	r3, 256
	jz	r3, .LBB128_34
// %bb.23:                              // %.preheader7
                                        //   in Loop: Header=BB128_22 Depth=1
	je	r3, 69, .LBB128_24
// %bb.21:                              //   in Loop: Header=BB128_22 Depth=1
add	r0, 1
	mov	r3, r2
	rem	r3, 4
add	r2, 1
	jnz	r3, .LBB128_22
.LBB128_14:                             // %.loopexit9.i2
	mov	r2, r0
	div	r2, 4
	mov	r2, [r2]
	mov	r3, r2
	rem	r3, 256
	mov	r4, r2
	div	r4, 256
	rem	r4, 256
	mov	r5, r2
	div	r5, 65536
	rem	r5, 256
	mov	r6, r2
	div	r6, 16777216
	rem	r6, 256
	mul	r6, r3
	mul	r6, r4
	mul	r6, r5
	jz	r6, .LBB128_18
// %bb.15:
	mov	r3, 1162167621
.LBB128_16:                             // %.preheader5.i3
                                        // =>This Inner Loop Header: Depth=1
	mov	t4, r2
	mov	t5, r3
	call	__mcasm_and_255
	mov	r4, rax
	add	r4, r4
	sub	r2, r4
add	r2, 1162167621
	mov	r4, r2
	rem	r4, 256
	mov	r5, r2
	div	r5, 256
	rem	r5, 256
	mov	r6, r2
	div	r6, 65536
	rem	r6, 256
	div	r2, 16777216
	rem	r2, 256
	mul	r2, r4
	mul	r2, r5
	mul	r2, r6
	jz	r2, .LBB128_18
// %bb.17:                              //   in Loop: Header=BB128_16 Depth=1
add	r0, 4
	mov	r2, r0
	div	r2, 4
	mov	r2, [r2]
	mov	r4, r2
	rem	r4, 256
	mov	r5, r2
	div	r5, 256
	rem	r5, 256
	mov	r6, r2
	div	r6, 65536
	rem	r6, 256
	mov	r7, r2
	div	r7, 16777216
	rem	r7, 256
	mul	r7, r4
	mul	r7, r5
	mul	r7, r6
	jnz	r7, .LBB128_16
.LBB128_18:                             // %.loopexit6.i4.preheader
add	r0, -1
	mov	r2, r0
.LBB128_19:                             // %.loopexit6.i4
                                        // =>This Inner Loop Header: Depth=1
add	r2, 1
	mov	r3, r2
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r2
	rem	r4, 4
	div	r4, 2
	mov	r0, r2
	div	r0, 4
	mov	r0, [r0]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	div	r0, r4
	rem	r0, 256
	jz	r0, .LBB128_34
// %bb.20:                              // %.loopexit6.i4
                                        //   in Loop: Header=BB128_19 Depth=1
	jne	r0, 69, .LBB128_19
	jmp	.LBB128_25
.LBB128_34:                             // %strchr.exit5.thread.loopexit1
	mov	rax, -1
	ret
.LBB128_24:
	mov	r2, r0
.LBB128_25:                             // %strchr.exit
	mov	r0, r2
add	r0, 1
	mov	r3, r0
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r5, r0
	rem	r5, 4
	div	r5, 2
	mov	r4, r0
	div	r4, 4
	mov	r4, [r4]
	mul	r5, 65535
add	r5, 1
	mul	r5, r3
	div	r4, r5
	rem	r4, 256
	je	r4, 45, .LBB128_28
// %bb.26:                              // %strchr.exit
	mov	r3, 1
	jne	r4, 43, .LBB128_30
// %bb.27:
add	r2, 2
	jmp	.LBB128_29
.LBB128_28:
add	r2, 2
	mov	r3, -1
.LBB128_29:
	mov	r0, r2
.LBB128_30:
	mov	r2, r0
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r5, r0
	rem	r5, 4
	div	r5, 2
	mov	r4, r0
	div	r4, 4
	mov	r4, [r4]
	mul	r5, 65535
add	r5, 1
	mul	r5, r2
	div	r4, r5
	rem	r4, 256
	mov	r2, r4
add	r2, -58
	rem	r2, 256
add	r2, -2147483648
	mov	rax, -1
	jge	r2, -2147483402, .LBB128_31
// %bb.35:                              // %strchr.exit5.thread
	ret
.LBB128_31:                             // %.preheader.preheader
add	r0, 1
	mov	r2, 0
.LBB128_32:                             // %.preheader
                                        // =>This Inner Loop Header: Depth=1
add	r4, -48
	rem	r4, 256
	mov	r5, r2
	mov	r2, r4
	mov	r6, r0
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r0
	rem	r7, 4
	div	r7, 2
	mov	r4, r0
	div	r4, 4
	mov	r4, [r4]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	div	r4, r7
	mul	r5, 10
	rem	r4, 256
	add	r2, r5
	mov	r5, r4
add	r5, -48
	rem	r5, 256
add	r5, -2147483648
add	r0, 1
	jl	r5, -2147483638, .LBB128_32
// %bb.33:
	mul	r2, r3
	div	r1, 4
	mov	[r1], r2
	mov	rax, 0
	ret
// -- End function
// -- Begin function memset
memset:                                 // @memset
// %bb.0:
	mov	rax, r0
	rem	r0, 4
	rem	r1, 256
	jz	r0, .LBB129_1
// %bb.2:
	mov	r3, rax
add	r3, 1
	mov	r4, rax
.LBB129_3:                              // =>This Inner Loop Header: Depth=1
	jz	r2, .LBB129_14
// %bb.4:                               //   in Loop: Header=BB129_3 Depth=1
add	r2, -1
	mov	r0, r4
add	r0, 1
	mov	r5, r4
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r4
	rem	r6, 4
	div	r4, 4
	mov	r7, [r4]
	div	r6, 2
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	mov	r5, r7
	div	r5, r6
	rem	r5, 256
	mov	t0, r1
	sub	t0, r5
	mul	t0, r6
	add	t0, r7
	mov	[r4], t0
	mov	r5, r3
	rem	r5, 4
add	r3, 1
	mov	r4, r0
	jnz	r5, .LBB129_3
// %bb.5:                               // %.loopexit7
	mov	r4, r2
add	r4, -2147483648
	jge	r4, -2147483644, .LBB129_6
	jmp	.LBB129_11
.LBB129_1:
	mov	r0, rax
	mov	r4, r2
add	r4, -2147483648
	jl	r4, -2147483644, .LBB129_11
.LBB129_6:
	mov	r3, r1
	mul	r3, 16843009
	jl	r4, -2147483632, .LBB129_9
.LBB129_7:                              // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r4, r2
	mov	r5, r0
add	r5, 4
	mov	r6, r0
	div	r6, 4
	mov	[r6], r3
	mov	r6, r0
add	r6, 8
	div	r5, 4
	mov	[r5], r3
	mov	r5, r0
add	r5, 12
	div	r6, 4
	mov	[r6], r3
add	r0, 16
	div	r5, 4
	mov	[r5], r3
add	r4, 2147483632
add	r2, -16
	jg	r4, -2147483633, .LBB129_7
// %bb.8:
	jl	r2, 4, .LBB129_11
.LBB129_9:                              // %.preheader35
	mov	r4, r0
	mov	r5, r2
.LBB129_10:                             // =>This Inner Loop Header: Depth=1
add	r0, 4
	div	r4, 4
add	r2, -4
	mov	r6, r5
add	r6, 2147483644
	mov	[r4], r3
	mov	r4, r0
	mov	r5, r2
	jg	r6, -2147483645, .LBB129_10
.LBB129_11:                             // %.loopexit5
	jz	r2, .LBB129_14
// %bb.12:
	mov	r3, r0
.LBB129_13:                             // =>This Inner Loop Header: Depth=1
add	r2, -1
add	r3, 1
	mov	r4, r0
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r0
	rem	r5, 4
	div	r0, 4
	mov	r6, [r0]
	div	r5, 2
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	mov	r4, r6
	div	r4, r5
	rem	r4, 256
	mov	r7, r1
	sub	r7, r4
	mul	r7, r5
	add	r7, r6
	mov	[r0], r7
	mov	r0, r3
	jnz	r2, .LBB129_13
.LBB129_14:                             // %.loopexit
	ret
// -- End function
// -- Begin function d2fixed_buffered_n
d2fixed_buffered_n:                     // @d2fixed_buffered_n
// %bb.0:                               // %memcpy.exit
sub	rsp, 31
	mov	[rsp], x15
	mov	x15, rsp
	mov	[rsp+1], x14
	mov	x14, rsp
add	x14, 3
	div	x14, 2
	mul	x14, 2
	mov	[x14+27], x0                    // 4-byte Spill
	mov	[x14+26], x1                    // 4-byte Spill
	mov	[x14+25], x2                    // 4-byte Spill
	mov	[x14+24], x3                    // 4-byte Spill
	mov	[x14+23], x4                    // 4-byte Spill
	mov	[x14+22], x5                    // 4-byte Spill
	mov	[x14+21], x6                    // 4-byte Spill
	mov	[x14+20], x7                    // 4-byte Spill
	mov	[x14+19], x8                    // 4-byte Spill
	mov	[x14+18], x9                    // 4-byte Spill
	mov	[x14+17], x10                   // 4-byte Spill
	mov	[x14+16], x11                   // 4-byte Spill
	mov	[x14+15], x12                   // 4-byte Spill
	mov	[x14+14], x13                   // 4-byte Spill
	mov	x1, r3
	mov	x2, r2
	mov	x3, r0
	mov	x4, r1
	rem	x4, 1048576
	mov	r0, r1
	div	r0, 1048576
	rem	r0, 2048
	inline execute store success score r2 vm_regs unless score x3 vm_regs matches 0
	inline execute store success score r3 vm_regs unless score x4 vm_regs matches 0
	add	r2, r3
	jne	r0, 2047, .LBB130_3
// %bb.1:
	jz	r2, .LBB130_18
// %bb.2:                               // %memcpy.exit38.loopexit175
	mov	r1, x1
add	r1, 1
	mov	r0, x1
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r2, x1
	rem	r2, 4
	div	r2, 2
	mov	r3, x1
	div	r3, 4
	mov	r4, [r3]
	mul	r2, 65535
add	r2, 1
	mul	r2, r0
	mov	r0, 110
	mov	r5, r4
	div	r5, r2
	rem	r5, 256
	mov	r6, 110
	sub	r6, r5
	mul	r6, r2
	add	r6, r4
	mov	[r3], r6
add	x1, 2
	mov	r2, r1
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r1
	rem	r3, 4
	div	r3, 2
	div	r1, 4
	mov	r4, [r1]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	mov	r2, 97
	mov	r5, r4
	div	r5, r3
	rem	r5, 256
	sub	r2, r5
	mul	r2, r3
	add	r2, r4
	mov	[r1], r2
	mov	r1, x1
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, x1
	rem	r2, 4
	div	x1, 4
	mov	r3, [x1]
	div	r2, 2
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	mov	r1, r3
	div	r1, r2
	rem	r1, 256
	sub	r0, r1
	mul	r0, r2
	add	r0, r3
	mov	[x1], r0
	mov	x0, 3
	jmp	.LBB130_152
.LBB130_3:
	jnz	r2, .LBB130_13
// %bb.4:
	jnz	r0, .LBB130_13
// %bb.5:
	mov	r0, 0
	jg	r1, -1, .LBB130_7
// %bb.6:
	mov	r0, x1
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r1, x1
	rem	r1, 4
	div	r1, 2
	mov	r2, x1
	div	r2, 4
	mov	r3, [r2]
	mul	r1, 65535
add	r1, 1
	mul	r1, r0
	mov	r0, 45
	mov	r4, r3
	div	r4, r1
	rem	r4, 256
	sub	r0, r4
	mul	r0, r1
	add	r0, r3
	mov	[r2], r0
	mov	r0, 1
.LBB130_7:
	mov	x0, r0
	mov	r3, x1
	add	r3, r0
add	x0, 1
	mov	r1, r3
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, r3
	rem	r2, 4
	div	r2, 2
	mov	r4, r3
	div	r4, 4
	mov	r5, [r4]
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	mov	r1, 48
	mov	r6, r5
	div	r6, r2
	rem	r6, 256
	sub	r1, r6
	mul	r1, r2
	add	r1, r5
	mov	[r4], r1
	jz	x2, .LBB130_152
// %bb.8:
	add	x0, x1
add	r0, 2
	mov	r1, x0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, x0
	rem	r2, 4
	div	r2, 2
	div	x0, 4
	mov	r4, [x0]
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	mov	r1, 46
	mov	r5, r4
	div	r5, r2
	rem	r5, 256
	sub	r1, r5
	mul	r1, r2
	add	x1, r0
	add	r1, r4
	mov	r2, x1
	rem	r2, 4
	mov	[x0], r1
	jz	r2, .LBB130_81
// %bb.9:                               // %.preheader78.preheader
add	r3, 3
	mov	r1, x2
.LBB130_10:                             // %.preheader78
                                        // =>This Inner Loop Header: Depth=1
	jz	r1, .LBB130_90
// %bb.11:                              //   in Loop: Header=BB130_10 Depth=1
add	r1, -1
	mov	r2, x1
add	r2, 1
	mov	r4, x1
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, x1
	rem	r5, 4
	div	x1, 4
	mov	r6, [x1]
	div	r5, 2
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	mov	r4, r6
	div	r4, r5
	rem	r4, 256
	mov	r7, 48
	sub	r7, r4
	mul	r7, r5
	add	r7, r6
	mov	[x1], r7
	mov	r4, r3
	rem	r4, 4
add	r3, 1
	mov	x1, r2
	jnz	r4, .LBB130_10
// %bb.12:                              // %.loopexit7.i
	mov	r3, r1
add	r3, -2147483648
	jge	r3, -2147483644, .LBB130_82
	jmp	.LBB130_87
.LBB130_13:
	jz	r0, .LBB130_15
// %bb.14:
add	x4, 1048576
.LBB130_15:
	jz	r0, .LBB130_22
// %bb.16:
add	r0, -1075
	mov	x0, 0
	jle	r1, -1, .LBB130_23
.LBB130_17:
	mov	[x14+2], r0                     // 4-byte Spill
	jge	r0, -52, .LBB130_24
	jmp	.LBB130_66
.LBB130_18:
	mov	x0, 8
	jg	r1, -1, .LBB130_20
// %bb.19:
	mov	r0, x1
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r2, x1
	rem	r2, 4
	div	r2, 2
	mov	r3, x1
	div	r3, 4
	mov	r4, [r3]
	mul	r2, 65535
add	r2, 1
	mul	r2, r0
	mov	r0, 45
	mov	r5, r4
	div	r5, r2
	rem	r5, 256
	sub	r0, r5
	mul	r0, r2
	add	r0, r4
	mov	[r3], r0
	mov	x0, 9
.LBB130_20:                             // %memcpy.exit38.loopexit
	div	r1, 1073741824
	div	r1, 2
	sub	x1, r1
	mov	r1, x1
add	r1, 1
	mov	r0, x1
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r2, x1
	rem	r2, 4
	div	r2, 2
	mov	r3, x1
	div	r3, 4
	mov	r4, [r3]
	mul	r2, 65535
add	r2, 1
	mul	r2, r0
	mov	r0, 73
	mov	r5, r4
	div	r5, r2
	rem	r5, 256
	sub	r0, r5
	mul	r0, r2
	add	r0, r4
	mov	[r3], r0
	mov	r2, x1
add	r2, 2
	mov	r0, r1
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r3, r1
	rem	r3, 4
	div	r3, 2
	div	r1, 4
	mov	r4, [r1]
	mul	r3, 65535
add	r3, 1
	mul	r3, r0
	mov	r0, 110
	mov	r5, r4
	div	r5, r3
	rem	r5, 256
	mov	r6, 110
	sub	r6, r5
	mul	r6, r3
	add	r6, r4
	mov	[r1], r6
	mov	r3, x1
add	r3, 3
	mov	r1, r2
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r4, r2
	rem	r4, 4
	div	r4, 2
	div	r2, 4
	mov	r5, [r2]
	mul	r4, 65535
add	r4, 1
	mul	r4, r1
	mov	r1, 102
	mov	r6, r5
	div	r6, r4
	rem	r6, 256
	sub	r1, r6
	mul	r1, r4
	add	r1, r5
	mov	[r2], r1
	mov	r2, x1
add	r2, 4
	mov	r1, r3
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r4, r3
	rem	r4, 4
	div	r4, 2
	div	r3, 4
	mov	r5, [r3]
	mul	r4, 65535
add	r4, 1
	mul	r4, r1
	mov	r1, 105
	mov	r6, r5
	div	r6, r4
	rem	r6, 256
	mov	r7, 105
	sub	r7, r6
	mul	r7, r4
	add	r7, r5
	mov	[r3], r7
	mov	r3, x1
add	r3, 5
	mov	r4, r2
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r2
	rem	r5, 4
	div	r2, 4
	mov	r6, [r2]
	div	r5, 2
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	mov	r4, r6
	div	r4, r5
	rem	r4, 256
	sub	r0, r4
	mul	r0, r5
	add	r0, r6
	mov	[r2], r0
	mov	r0, x1
add	r0, 6
	mov	r2, r3
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r4, r3
	rem	r4, 4
	div	r3, 4
	mov	r5, [r3]
	div	r4, 2
	mul	r4, 65535
add	r4, 1
	mul	r4, r2
	mov	r2, r5
	div	r2, r4
	rem	r2, 256
	sub	r1, r2
	mul	r1, r4
	add	r1, r5
	mov	[r3], r1
add	x1, 7
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, r0
	rem	r2, 4
	div	r2, 2
	div	r0, 4
	mov	r3, [r0]
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	mov	r1, 116
	mov	r4, r3
	div	r4, r2
	rem	r4, 256
	sub	r1, r4
	mul	r1, r2
	add	r1, r3
	mov	[r0], r1
	mov	r0, x1
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r1, x1
	rem	r1, 4
	div	r1, 2
	div	x1, 4
	mov	r2, [x1]
	mul	r1, 65535
add	r1, 1
	mul	r1, r0
	mov	r0, 121
.LBB130_21:                             // %memcpy.exit38
	mov	r3, r2
	div	r3, r1
	rem	r3, 256
	sub	r0, r3
	mul	r0, r1
	add	r0, r2
	mov	[x1], r0
	jmp	.LBB130_152
.LBB130_22:
	mov	r0, -1074
	mov	x0, 0
	jg	r1, -1, .LBB130_17
.LBB130_23:
	mov	r1, x1
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, x1
	rem	r2, 4
	div	r2, 2
	mov	r3, x1
	div	r3, 4
	mov	r4, [r3]
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	mov	r1, 45
	mov	r5, r4
	div	r5, r2
	rem	r5, 256
	sub	r1, r5
	mul	r1, r2
	add	r1, r4
	mov	[r3], r1
	mov	x0, 1
	mov	[x14+2], r0                     // 4-byte Spill
	jl	r0, -52, .LBB130_66
.LBB130_24:
	mov	x6, r0
	inline execute if score r0 vm_regs matches ..0 run scoreboard players set x6 vm_regs 0
	mov	x10, x6
	mul	x10, 78913
	div	x10, 262144
	rem	x10, 16384
	mul	x10, 7282
add	x10, 182050
	div	x10, 65536
	mov	x7, x6
	sub	x7, r0
add	x7, 128
	mov	x5, x1
add	x5, -4
	mov	x12, 0
	mov	r0, mcasm_static_a30110c89fa4a7c072b32693b6050d1a
	mul	r0, 4
	mov	x8, x10
	jmp	.LBB130_28
.LBB130_25:                             //   in Loop: Header=BB130_28 Depth=1
	mov	r4, rax
	div	r4, 16
	rem	r4, 4
	mul	r4, 16
	sub	rax, r4
add	rax, 48
	mov	r4, r3
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r3
	rem	r5, 4
	div	r5, 2
	div	r3, 4
	mov	r6, [r3]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	rem	rax, 256
	mov	r4, r6
	div	r4, r5
	rem	r4, 256
	sub	rax, r4
	mul	rax, r5
	add	rax, r6
	mov	[r3], rax
.LBB130_26:                             // %memcpy.exit51
                                        //   in Loop: Header=BB130_28 Depth=1
	add	x0, r2
.LBB130_27:                             //   in Loop: Header=BB130_28 Depth=1
	mov	r2, x10
	mov	x12, 1
	mov	x10, x8
	jle	r2, 1, .LBB130_67
.LBB130_28:                             // =>This Loop Header: Depth=1
                                        //     Child Loop BB130_50 Depth 2
                                        //     Child Loop BB130_39 Depth 2
                                        //     Child Loop BB130_57 Depth 2
                                        //     Child Loop BB130_60 Depth 2
	mov	x11, r0
add	x8, -1
	mov	x9, x14
	mul	x9, 4
add	x9, 32
	mov	r0, x6
	mov	r1, x8
	mov	r2, x9
	call	ryu_fill_pow10_split_exp
	mov	r0, x3
	mov	r1, x4
	mov	r2, x9
	mov	r3, x7
	call	ryu_mul_shift_mod1e9_exact
	rem	x12, 2
	jz	x12, .LBB130_31
// %bb.29:                              //   in Loop: Header=BB130_28 Depth=1
	mov	r2, x1
	add	r2, x0
	mov	r3, r2
	rem	r3, 4
	jz	rax, .LBB130_44
// %bb.30:                              // %memcpy.exit40
                                        //   in Loop: Header=BB130_28 Depth=1
	mov	r1, rax
	div	r1, 2
	mov	r0, r1
	div	r0, 1073741824
	mul	r0, -2147483648
	sub	r1, r0
	mov	r0, r1
	div	r0, 10000
	mov	r5, r0
	mul	r5, 2
	mul	r0, 20000
	mov	r4, rax
	sub	r4, r0
add	r4, -2147483648
	inline execute store success score r4 vm_regs if score r4 vm_regs matches -2147473648..
	add	r4, r5
	mov	r0, r4
	mul	r0, -10000
	add	r0, rax
	mov	r5, r0
	div	r5, 2
	mov	r6, r5
	div	r6, 1073741824
	mul	r6, -2147483648
	sub	r5, r6
	div	r5, 100
	mov	r6, r5
	mul	r6, 2
	mul	r5, 200
	mov	r7, r0
	sub	r7, r5
add	r7, -2147483648
	inline execute store success score r5 vm_regs if score r7 vm_regs matches -2147483548..
	add	r5, r6
	mov	t0, r2
	mov	r6, r5
	mul	r6, -100
	add	r6, r0
	mul	r6, 2
	mov	r0, x11
	add	r6, x11
add	t0, 7
	mov	r7, r6
add	r7, 1
	mov	t1, r6
	rem	t1, 2
	mul	t1, 255
add	t1, 1
	mov	t2, r6
	rem	t2, 4
	div	t2, 2
	div	r6, 4
	mov	t3, [r6]
	mul	t2, 65535
add	t2, 1
	mul	t2, t1
	div	t3, t2
	rem	t3, 256
	mov	r6, r2
add	r6, 8
	rem	t3, 256
	mov	t1, t0
	rem	t1, 2
	mul	t1, 255
add	t1, 1
	mov	t2, t0
	rem	t2, 4
	div	t0, 4
	mov	t4, [t0]
	div	t2, 2
	mul	t2, 65535
add	t2, 1
	mul	t2, t1
	mov	t1, t4
	div	t1, t2
	rem	t1, 256
	sub	t3, t1
	mul	t3, t2
	add	t3, t4
	mov	[t0], t3
	mov	t0, r7
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r7
	rem	t1, 4
	div	t1, 2
	div	r7, 4
	mov	r7, [r7]
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	div	r7, t1
	rem	r7, 256
	rem	r7, 256
	mov	t0, r6
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r6
	rem	t1, 4
	div	r6, 4
	mov	t2, [r6]
	div	t1, 2
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	mov	t0, t2
	div	t0, t1
	rem	t0, 256
	sub	r7, t0
	mul	r7, t1
	add	r7, t2
	mov	[r6], r7
	mov	r7, r2
	mul	r5, 2
	add	r5, x11
add	r7, 5
	mov	r6, r5
add	r6, 1
	mov	t0, r5
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r5
	rem	t1, 4
	div	t1, 2
	div	r5, 4
	mov	t2, [r5]
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	div	t2, t1
	rem	t2, 256
	mov	r5, r2
add	r5, 6
	rem	t2, 256
	mov	t0, r7
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r7
	rem	t1, 4
	div	r7, 4
	mov	t3, [r7]
	div	t1, 2
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	mov	t0, t3
	div	t0, t1
	rem	t0, 256
	sub	t2, t0
	mul	t2, t1
	add	t2, t3
	mov	[r7], t2
	mov	r7, r6
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r6
	rem	t0, 4
	div	t0, 2
	div	r6, 4
	mov	r6, [r6]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	div	r6, t0
	rem	r6, 256
	rem	r6, 256
	mov	r7, r5
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r5
	rem	t0, 4
	div	r5, 4
	mov	t1, [r5]
	div	t0, 2
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	mov	r7, t1
	div	r1, 100000000
	div	r7, t0
	mov	t2, r1
	mul	t2, 2
	mul	r1, 200000000
	sub	rax, r1
add	rax, -2147483648
	inline execute store success score r1 vm_regs if score rax vm_regs matches -2047483648..
	add	r1, t2
	rem	r7, 256
	mov	t2, r1
	mul	t2, -10000
	add	t2, r4
	sub	r6, r7
	mov	r4, t2
	div	r4, 2
	mul	r6, t0
	mov	r7, r4
	div	r7, 1073741824
	mul	r7, -2147483648
	sub	r4, r7
	div	r4, 100
	add	r6, t1
	mov	r7, r4
	mul	r7, 2
	mul	r4, 200
	mov	t0, t2
	sub	t0, r4
add	t0, -2147483648
	inline execute store success score r4 vm_regs if score t0 vm_regs matches -2147483548..
	add	r4, r7
	mov	[r5], r6
	mov	r5, r4
	mul	r5, -100
	add	r5, t2
	mul	r5, 2
	mov	r7, r2
	add	r5, x11
add	r7, 3
	mov	r6, r5
add	r6, 1
	mov	t0, r5
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r5
	rem	t1, 4
	div	t1, 2
	div	r5, 4
	mov	t2, [r5]
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	div	t2, t1
	rem	t2, 256
	mov	r5, r2
add	r5, 4
	rem	t2, 256
	mov	t0, r7
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r7
	rem	t1, 4
	div	r7, 4
	mov	t3, [r7]
	div	t1, 2
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	mov	t0, t3
	div	t0, t1
	rem	t0, 256
	sub	t2, t0
	mul	t2, t1
	add	t2, t3
	mov	[r7], t2
	mov	r7, r6
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r6
	rem	t0, 4
	div	t0, 2
	div	r6, 4
	mov	r6, [r6]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	div	r6, t0
	rem	r6, 256
	rem	r6, 256
	mov	r7, r5
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r5
	rem	t0, 4
	div	r5, 4
	mov	t1, [r5]
	div	t0, 2
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	mov	r7, t1
	div	r7, t0
	rem	r7, 256
	sub	r6, r7
	mul	r6, t0
	add	r6, t1
	mov	[r5], r6
	mul	r4, 2
	add	r4, x11
	mov	r6, r2
add	r6, 1
	mov	r5, r4
add	r5, 1
	mov	r7, r4
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r4
	rem	t0, 4
	div	t0, 2
	div	r4, 4
	mov	r4, [r4]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	div	r4, t0
	rem	r4, 256
	rem	r4, 256
	mov	r7, r6
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r6
	rem	t0, 4
	div	r6, 4
	mov	t1, [r6]
	div	t0, 2
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	mov	r7, t1
	div	r7, t0
	rem	r7, 256
	sub	r4, r7
	mul	r4, t0
	add	r4, t1
	mov	[r6], r4
	mov	r4, r2
add	r4, 2
	mov	r6, r5
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r5
	rem	r7, 4
	div	r7, 2
	div	r5, 4
	mov	r5, [r5]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	div	r5, r7
	rem	r5, 256
	rem	r5, 256
	mov	r6, r4
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r4
	rem	r7, 4
	div	r4, 4
	mov	t0, [r4]
	div	r7, 2
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	mov	r6, t0
	div	r6, r7
	rem	r6, 256
	sub	r5, r6
	mul	r5, r7
	add	r5, t0
	mov	[r4], r5
add	r1, 48
	rem	r1, 256
	mov	r4, r2
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	div	r2, 4
	mov	r5, [r2]
	div	r3, 2
	mul	r3, 65535
add	r3, 1
	mul	r3, r4
	mov	r4, r5
	div	r4, r3
	rem	r4, 256
	sub	r1, r4
	mul	r1, r3
	add	r1, r5
	mov	[r2], r1
add	x0, 9
	jmp	.LBB130_27
.LBB130_31:                             //   in Loop: Header=BB130_28 Depth=1
	jz	rax, .LBB130_49
.LBB130_32:                             // %.loopexit99
                                        //   in Loop: Header=BB130_28 Depth=1
	mov	r0, x11
	mov	r2, rax
add	r2, -2147483648
	jge	r2, -1147483648, .LBB130_188
// %bb.33:                              //   in Loop: Header=BB130_28 Depth=1
	mov	r2, 9
	jg	rax, 99999999, .LBB130_38
// %bb.34:                              //   in Loop: Header=BB130_28 Depth=1
	mov	r2, 8
	jg	rax, 9999999, .LBB130_38
// %bb.35:                              //   in Loop: Header=BB130_28 Depth=1
	mov	r2, 7
	jg	rax, 999999, .LBB130_38
// %bb.36:                              //   in Loop: Header=BB130_28 Depth=1
	mov	r2, 6
	jg	rax, 99999, .LBB130_38
// %bb.37:                              //   in Loop: Header=BB130_28 Depth=1
	mov	r2, 5
	jle	rax, 9999, .LBB130_62
.LBB130_38:                             //   in Loop: Header=BB130_28 Depth=1
	mov	r3, x5
	add	r3, x0
	add	r3, r2
	mov	r4, 0
.LBB130_39:                             // %memcpy.exit48
                                        //   Parent Loop BB130_28 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r5, rax
	mov	r6, rax
	div	r6, 2
	mov	r7, r6
	div	r7, 1073741824
	mul	r7, -2147483648
	sub	r6, r7
	div	r6, 10000
	mov	r7, r6
	mul	r7, 2
	mul	r6, 20000
	mov	t0, rax
	sub	t0, r6
add	t0, -2147483648
	inline execute store success score rax vm_regs if score t0 vm_regs matches -2147473648..
	add	rax, r7
	mov	r6, rax
	mul	r6, -10000
	add	r6, r5
	mov	r7, r6
	div	r7, 2
	mov	t0, r7
	div	t0, 1073741824
	mul	t0, -2147483648
	sub	r7, t0
	div	r7, 100
	mov	t0, r7
	mul	t0, 2
	mul	r7, 200
	mov	t1, r6
	sub	t1, r7
add	t1, -2147483648
	inline execute store success score r7 vm_regs if score t1 vm_regs matches -2147483548..
	add	r7, t0
	mov	t0, r7
	mul	t0, -100
	add	t0, r6
	mov	r6, r3
	add	r6, r4
	mul	t0, 2
	mov	t2, r6
	add	t0, r0
add	t2, 2
	mov	t1, t0
add	t1, 1
	mov	t3, t0
	rem	t3, 2
	mul	t3, 255
add	t3, 1
	mov	t4, t0
	rem	t4, 4
	div	t4, 2
	div	t0, 4
	mov	t5, [t0]
	mul	t4, 65535
add	t4, 1
	mul	t4, t3
	div	t5, t4
	rem	t5, 256
	mov	t0, r6
add	t0, 3
	rem	t5, 256
	mov	t3, t2
	rem	t3, 2
	mul	t3, 255
add	t3, 1
	mov	t4, t2
	rem	t4, 4
	div	t2, 4
	mov	t6, [t2]
	div	t4, 2
	mul	t4, 65535
add	t4, 1
	mul	t4, t3
	mov	t3, t6
	div	t3, t4
	rem	t3, 256
	sub	t5, t3
	mul	t5, t4
	add	t5, t6
	mov	[t2], t5
	mov	t2, t1
	rem	t2, 2
	mul	t2, 255
add	t2, 1
	mov	t3, t1
	rem	t3, 4
	div	t3, 2
	div	t1, 4
	mov	t1, [t1]
	mul	t3, 65535
add	t3, 1
	mul	t3, t2
	div	t1, t3
	rem	t1, 256
	rem	t1, 256
	mov	t2, t0
	rem	t2, 2
	mul	t2, 255
add	t2, 1
	mov	t3, t0
	rem	t3, 4
	div	t0, 4
	mov	t4, [t0]
	div	t3, 2
	mul	t3, 65535
add	t3, 1
	mul	t3, t2
	mov	t2, t4
	div	t2, t3
	rem	t2, 256
	sub	t1, t2
	mul	t1, t3
	add	t1, t4
	mul	r7, 2
	add	r7, r0
	mov	[t0], t1
	mov	t0, r7
add	t0, 1
	mov	t1, r7
	rem	t1, 2
	mul	t1, 255
add	t1, 1
	mov	t2, r7
	rem	t2, 4
	div	t2, 2
	div	r7, 4
	mov	t3, [r7]
	mul	t2, 65535
add	t2, 1
	mul	t2, t1
	div	t3, t2
	rem	t3, 256
	mov	r7, r6
add	r7, 1
	rem	t3, 256
	mov	t1, r6
	rem	t1, 2
	mul	t1, 255
add	t1, 1
	mov	t2, r6
	rem	t2, 4
	div	r6, 4
	mov	t4, [r6]
	div	t2, 2
	mul	t2, 65535
add	t2, 1
	mul	t2, t1
	mov	t1, t4
	div	t1, t2
	rem	t1, 256
	sub	t3, t1
	mul	t3, t2
	add	t3, t4
	mov	[r6], t3
	mov	r6, t0
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	t1, t0
	rem	t1, 4
	div	t1, 2
	div	t0, 4
	mov	t0, [t0]
	mul	t1, 65535
add	t1, 1
	mul	t1, r6
	div	t0, t1
	rem	t0, 256
	rem	t0, 256
	mov	r6, r7
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	t1, r7
	rem	t1, 4
	div	r7, 4
	mov	t2, [r7]
	div	t1, 2
	mul	t1, 65535
add	t1, 1
	mul	t1, r6
	mov	r6, t2
	div	r6, t1
	rem	r6, 256
	sub	t0, r6
	mul	t0, t1
	add	t0, t2
	mov	[r7], t0
add	r4, -4
	jg	r5, 99999999, .LBB130_39
// %bb.40:                              // %.loopexit97.loopexit
                                        //   in Loop: Header=BB130_28 Depth=1
	mov	r5, 0
	sub	r5, r4
	mov	r3, x1
	add	r3, x0
	jl	rax, 100, .LBB130_42
.LBB130_41:                             // %memcpy.exit50
                                        //   in Loop: Header=BB130_28 Depth=1
	mov	r4, rax
	div	r4, 4
	rem	r4, 16384
	mul	r4, 4
	div	r4, 4
	mul	r4, 5243
	div	r4, 131072
	mov	t1, r4
	mul	t1, -100
	add	t1, rax
	rem	t1, 65536
	mov	r6, r3
	add	r6, r2
	sub	r6, r5
	mul	t1, 2
	mov	t0, r6
	add	t1, r0
add	t0, -2
	mov	r7, t1
add	r7, 1
	mov	t2, t1
	rem	t2, 2
	mul	t2, 255
add	t2, 1
	mov	t3, t1
	rem	t3, 4
	div	t3, 2
	div	t1, 4
	mov	t1, [t1]
	mul	t3, 65535
add	t3, 1
	mul	t3, t2
	div	t1, t3
	rem	t1, 256
add	r6, -1
	mov	t2, t0
	rem	t2, 2
	mul	t2, 255
add	t2, 1
	mov	t3, t0
	rem	t3, 4
	div	t3, 2
	div	t0, 4
	mov	t4, [t0]
	mul	t3, 65535
add	t3, 1
	mul	t3, t2
	rem	t1, 256
	mov	t2, t4
	div	t2, t3
	rem	t2, 256
	sub	t1, t2
	mul	t1, t3
	add	t1, t4
	mov	[t0], t1
	mov	t0, r7
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r7
	rem	t1, 4
	div	t1, 2
	div	r7, 4
	mov	r7, [r7]
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	div	r7, t1
	rem	r7, 256
	mov	t0, r6
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r6
	rem	t1, 4
	div	t1, 2
	div	r6, 4
	mov	t2, [r6]
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	rem	r7, 256
	mov	t0, t2
	div	t0, t1
	rem	t0, 256
	sub	r7, t0
	mul	r7, t1
	add	r7, t2
	mov	[r6], r7
add	r5, 2
	mov	rax, r4
.LBB130_42:                             //   in Loop: Header=BB130_28 Depth=1
	jl	rax, 10, .LBB130_25
// %bb.43:                              // %memcpy.exit51.loopexit
                                        //   in Loop: Header=BB130_28 Depth=1
	add	r3, r2
	sub	r3, r5
	mul	rax, 2
	mov	r5, r3
	add	rax, r0
add	r5, -2
	mov	r4, rax
add	r4, 1
	mov	r6, rax
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, rax
	rem	r7, 4
	div	r7, 2
	div	rax, 4
	mov	t0, [rax]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	div	t0, r7
	rem	t0, 256
add	r3, -1
	mov	r6, r5
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r5
	rem	r7, 4
	div	r7, 2
	div	r5, 4
	mov	t1, [r5]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	rem	t0, 256
	mov	r6, t1
	div	r6, r7
	rem	r6, 256
	sub	t0, r6
	mul	t0, r7
	add	t0, t1
	mov	[r5], t0
	mov	r5, r4
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r4
	rem	r6, 4
	div	r6, 2
	div	r4, 4
	mov	r4, [r4]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r4, r6
	rem	r4, 256
	mov	r5, r3
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r3
	rem	r6, 4
	div	r6, 2
	div	r3, 4
	mov	r7, [r3]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	rem	r4, 256
	mov	r5, r7
	div	r5, r6
	rem	r5, 256
	sub	r4, r5
	mul	r4, r6
	add	r4, r7
	mov	[r3], r4
	jmp	.LBB130_26
.LBB130_44:                             //   in Loop: Header=BB130_28 Depth=1
	mov	r0, x11
	jz	r3, .LBB130_52
// %bb.45:                              // %.preheader95.preheader
                                        //   in Loop: Header=BB130_28 Depth=1
	mov	r4, r2
add	r4, 1
	mov	r5, r2
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r2
	div	r6, 4
	mov	r7, [r6]
	div	r3, 2
	mul	r3, 65535
add	r3, 1
	mul	r3, r5
	mov	r5, r7
	div	r5, r3
	rem	r5, 256
	mov	t0, 48
	sub	t0, r5
	mul	t0, r3
	add	t0, r7
	mov	r3, r4
	rem	r3, 4
	mov	[r6], t0
	jz	r3, .LBB130_53
// %bb.46:                              // %.preheader95.1
                                        //   in Loop: Header=BB130_28 Depth=1
	mov	r4, r2
	mov	r3, r2
add	r3, 1
add	r4, 2
	mov	r5, r3
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r3
	rem	r6, 4
	div	r3, 4
	mov	r7, [r3]
	div	r6, 2
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	mov	r5, r7
	div	r5, r6
	rem	r5, 256
	mov	t0, 48
	sub	t0, r5
	mul	t0, r6
	add	t0, r7
	mov	r5, r4
	rem	r5, 4
	mov	[r3], t0
	jz	r5, .LBB130_54
// %bb.47:                              // %.preheader95.2
                                        //   in Loop: Header=BB130_28 Depth=1
	mov	r4, r2
	mov	r3, r2
add	r3, 2
add	r4, 3
	mov	r5, r3
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r3
	rem	r6, 4
	div	r3, 4
	mov	r7, [r3]
	div	r6, 2
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	mov	r5, r7
	div	r5, r6
	rem	r5, 256
	mov	t0, 48
	sub	t0, r5
	mul	t0, r6
	add	t0, r7
	mov	r5, r4
	rem	r5, 4
	mov	[r3], t0
	jz	r5, .LBB130_55
// %bb.48:                              // %.preheader95.3
                                        //   in Loop: Header=BB130_28 Depth=1
	mov	r4, r2
add	r2, 3
add	r4, 4
	mov	r3, r2
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r5, r2
	rem	r5, 4
	div	r2, 4
	mov	r6, [r2]
	div	r5, 2
	mul	r5, 65535
add	r5, 1
	mul	r5, r3
	mov	r3, r6
	div	r3, r5
	rem	r3, 256
	mov	r7, 48
	sub	r7, r3
	mul	r7, r5
	add	r7, r6
	mov	[r2], r7
	mov	r3, 5
	jmp	.LBB130_56
.LBB130_49:                             //   in Loop: Header=BB130_28 Depth=1
	jl	x10, 2, .LBB130_66
.LBB130_50:                             // %.preheader98
                                        //   Parent Loop BB130_28 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	x8, x10
add	x8, -2
	mov	x9, x14
	mul	x9, 4
add	x9, 32
	mov	r0, x6
	mov	r1, x8
	mov	r2, x9
	call	ryu_fill_pow10_split_exp
	mov	r0, x3
	mov	r1, x4
	mov	r2, x9
	mov	r3, x7
	call	ryu_mul_shift_mod1e9_exact
add	x10, -1
	jnz	rax, .LBB130_32
// %bb.51:                              //   in Loop: Header=BB130_50 Depth=2
	jg	x10, 1, .LBB130_50
	jmp	.LBB130_66
.LBB130_52:                             //   in Loop: Header=BB130_28 Depth=1
	mov	r3, 9
	jmp	.LBB130_57
.LBB130_53:                             //   in Loop: Header=BB130_28 Depth=1
	mov	r3, 8
	jmp	.LBB130_56
.LBB130_54:                             //   in Loop: Header=BB130_28 Depth=1
	mov	r3, 7
	jmp	.LBB130_56
.LBB130_55:                             //   in Loop: Header=BB130_28 Depth=1
	mov	r3, 6
.LBB130_56:                             // %.thread.preheader
                                        //   in Loop: Header=BB130_28 Depth=1
	mov	r2, r4
.LBB130_57:                             // %.thread
                                        //   Parent Loop BB130_28 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r4, r3
	mov	r5, r2
add	r2, 4
	div	r5, 4
	mov	[r5], 808464432
add	r4, 2147483644
add	r3, -4
	jg	r4, -2147483645, .LBB130_57
// %bb.58:                              // %.loopexit5.i45
                                        //   in Loop: Header=BB130_28 Depth=1
	jz	r3, .LBB130_61
// %bb.59:                              // %.preheader94.preheader
                                        //   in Loop: Header=BB130_28 Depth=1
	mov	r4, 0
.LBB130_60:                             // %.preheader94
                                        //   Parent Loop BB130_28 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r5, r2
	add	r5, r4
	mov	r6, r5
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r5
	rem	r7, 4
	div	r5, 4
	mov	t0, [r5]
	div	r7, 2
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	mov	r6, t0
	div	r6, r7
	rem	r6, 256
	mov	t1, 48
	sub	t1, r6
	mul	t1, r7
	add	t1, t0
add	r4, 1
	mov	[r5], t1
	jne	r3, r4, .LBB130_60
.LBB130_61:                             // %memset.exit47
                                        //   in Loop: Header=BB130_28 Depth=1
add	x0, 9
	jmp	.LBB130_27
.LBB130_62:                             //   in Loop: Header=BB130_28 Depth=1
	mov	r2, 4
	jg	rax, 999, .LBB130_65
// %bb.63:                              //   in Loop: Header=BB130_28 Depth=1
	mov	r2, 3
	jg	rax, 99, .LBB130_65
// %bb.64:                              //   in Loop: Header=BB130_28 Depth=1
	mov	r2, 1
	inline execute unless score rax vm_regs matches ..9 run scoreboard players set r2 vm_regs 2
.LBB130_65:                             //   in Loop: Header=BB130_28 Depth=1
	mov	r5, 0
	mov	r3, x1
	add	r3, x0
	jge	rax, 100, .LBB130_41
	jmp	.LBB130_42
.LBB130_66:                             // %.loopexit100
	mov	r0, x1
	add	r0, x0
add	x0, 1
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, r0
	rem	r2, 4
	div	r2, 2
	div	r0, 4
	mov	r3, [r0]
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	mov	r1, 48
	mov	r4, r3
	div	r4, r2
	rem	r4, 256
	sub	r1, r4
	mul	r1, r2
	add	r1, r3
	mov	[r0], r1
.LBB130_67:                             // %.loopexit102
	jz	x2, .LBB130_69
// %bb.68:
	mov	r0, x1
	add	r0, x0
add	x0, 1
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, r0
	rem	r2, 4
	div	r2, 2
	div	r0, 4
	mov	r3, [r0]
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	mov	r1, 46
	mov	r4, r3
	div	r4, r2
	rem	r4, 256
	sub	r1, r4
	mul	r1, r2
	add	r1, r3
	mov	[r0], r1
.LBB130_69:
	mov	x5, [x14+2]                     // 4-byte Reload
	mov	r0, 0
	jle	x5, -1, .LBB130_75
// %bb.70:
	mov	r2, x1
	add	r2, x0
	mov	r0, r2
	rem	r0, 4
	jz	r0, .LBB130_91
// %bb.71:                              // %.preheader92.preheader
	add	x1, x0
add	x1, 1
	mov	r0, x2
.LBB130_72:                             // %.preheader92
                                        // =>This Inner Loop Header: Depth=1
	jz	r0, .LBB130_100
// %bb.73:                              //   in Loop: Header=BB130_72 Depth=1
add	r0, -1
	mov	r1, r2
add	r1, 1
	mov	r3, r2
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r2
	rem	r4, 4
	div	r2, 4
	mov	r5, [r2]
	div	r4, 2
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	mov	r3, r5
	div	r3, r4
	rem	r3, 256
	mov	r6, 48
	sub	r6, r3
	mul	r6, r4
	add	r6, r5
	mov	[r2], r6
	mov	r3, x1
	rem	r3, 4
add	x1, 1
	mov	r2, r1
	jnz	r3, .LBB130_72
// %bb.74:                              // %.loopexit7.i69
	mov	r2, r0
add	r2, -2147483648
	jge	r2, -2147483644, .LBB130_92
	jmp	.LBB130_97
.LBB130_75:
	jge	x5, -52, .LBB130_101
// %bb.76:
	mov	r1, -1
	sub	r1, x5
	mul	r1, 78913
	div	r1, 262144
	rem	r1, 16384
add	r1, -15
	rem	r1, 65536
	mul	r1, 58255
	div	r1, 524288
	rem	r1, 8192
	mov	r2, r1
add	r2, -2147483648
	mov	r3, x2
	div	r3, 2
	inline execute if score r2 vm_regs matches ..-2147483647 run scoreboard players set r1 vm_regs 1
	mov	r2, r3
	div	r2, 1073741824
	mul	r2, -2147483648
	sub	r3, r2
	div	r3, 9
add	r1, -1
	mov	r2, r3
	mul	r2, 2
	mul	r3, 18
	mov	r4, x2
	sub	r4, r3
add	r4, -2147483648
	inline execute store success score x11 vm_regs if score r4 vm_regs matches -2147483639..
	add	x11, r2
	jge	x11, r1, .LBB130_102
// %bb.77:
	mov	r2, x1
	add	r2, x0
	mov	r0, r2
	rem	r0, 4
	jz	r0, .LBB130_104
// %bb.78:                              // %.preheader81.preheader
	add	x1, x0
add	x1, 1
	mov	r0, x2
.LBB130_79:                             // %.preheader81
                                        // =>This Inner Loop Header: Depth=1
	jz	r0, .LBB130_100
// %bb.80:                              //   in Loop: Header=BB130_79 Depth=1
add	r0, -1
	mov	r1, r2
add	r1, 1
	mov	r3, r2
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r2
	rem	r4, 4
	div	r2, 4
	mov	r5, [r2]
	div	r4, 2
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	mov	r3, r5
	div	r3, r4
	rem	r3, 256
	mov	r6, 48
	sub	r6, r3
	mul	r6, r4
	add	r6, r5
	mov	[r2], r6
	mov	r3, x1
	rem	r3, 4
add	x1, 1
	mov	r2, r1
	jnz	r3, .LBB130_79
	jmp	.LBB130_105
.LBB130_81:
	mov	r1, x2
	mov	r2, x1
	mov	r3, r1
add	r3, -2147483648
	jl	r3, -2147483644, .LBB130_87
.LBB130_82:
	jl	r3, -2147483632, .LBB130_85
.LBB130_83:                             // %.preheader.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r3, r1
	mov	r4, r2
add	r4, 4
	mov	r5, r2
	div	r5, 4
	mov	[r5], 808464432
	mov	r5, r2
add	r5, 8
	div	r4, 4
	mov	[r4], 808464432
	mov	r4, r2
add	r4, 12
	div	r5, 4
	mov	[r5], 808464432
add	r2, 16
	div	r4, 4
	mov	[r4], 808464432
add	r3, 2147483632
add	r1, -16
	jg	r3, -2147483633, .LBB130_83
// %bb.84:
	jle	r1, 3, .LBB130_87
.LBB130_85:                             // %.preheader432
	mov	r3, r2
	mov	r4, r1
.LBB130_86:                             // =>This Inner Loop Header: Depth=1
add	r2, 4
	div	r3, 4
add	r1, -4
	mov	r5, r4
add	r5, 2147483644
	mov	[r3], 808464432
	mov	r3, r2
	mov	r4, r1
	jg	r5, -2147483645, .LBB130_86
.LBB130_87:                             // %.loopexit5.i
	jz	r1, .LBB130_90
// %bb.88:                              // %.preheader.preheader
	mov	r3, r2
.LBB130_89:                             // %.preheader
                                        // =>This Inner Loop Header: Depth=1
add	r1, -1
add	r3, 1
	mov	r4, r2
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r2
	rem	r5, 4
	div	r2, 4
	mov	r6, [r2]
	div	r5, 2
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	mov	r4, r6
	div	r4, r5
	rem	r4, 256
	mov	r7, 48
	sub	r7, r4
	mul	r7, r5
	add	r7, r6
	mov	[r2], r7
	mov	r2, r3
	jnz	r1, .LBB130_89
.LBB130_90:                             // %memset.exit
	add	r0, x2
	mov	x0, r0
	jmp	.LBB130_152
.LBB130_91:
	mov	r0, x2
	mov	r1, r2
	mov	r2, r0
add	r2, -2147483648
	jl	r2, -2147483644, .LBB130_97
.LBB130_92:
	jl	r2, -2147483632, .LBB130_95
.LBB130_93:                             // %.preheader.i71
                                        // =>This Inner Loop Header: Depth=1
	mov	r2, r0
	mov	r3, r1
add	r3, 4
	mov	r4, r1
	div	r4, 4
	mov	[r4], 808464432
	mov	r4, r1
add	r4, 8
	div	r3, 4
	mov	[r3], 808464432
	mov	r3, r1
add	r3, 12
	div	r4, 4
	mov	[r4], 808464432
add	r1, 16
	div	r3, 4
	mov	[r3], 808464432
add	r2, 2147483632
add	r0, -16
	jg	r2, -2147483633, .LBB130_93
// %bb.94:
	jle	r0, 3, .LBB130_97
.LBB130_95:                             // %.preheader481
	mov	r2, r1
	mov	r3, r0
.LBB130_96:                             // =>This Inner Loop Header: Depth=1
add	r1, 4
	div	r2, 4
add	r0, -4
	mov	r4, r3
add	r4, 2147483644
	mov	[r2], 808464432
	mov	r2, r1
	mov	r3, r0
	jg	r4, -2147483645, .LBB130_96
.LBB130_97:                             // %.loopexit5.i70
	jz	r0, .LBB130_100
// %bb.98:                              // %.preheader91.preheader
	mov	r2, r1
.LBB130_99:                             // %.preheader91
                                        // =>This Inner Loop Header: Depth=1
add	r0, -1
add	r2, 1
	mov	r3, r1
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r1
	rem	r4, 4
	div	r1, 4
	mov	r5, [r1]
	div	r4, 2
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	mov	r3, r5
	div	r3, r4
	rem	r3, 256
	mov	r6, 48
	sub	r6, r3
	mul	r6, r4
	add	r6, r5
	mov	[r1], r6
	mov	r1, r2
	jnz	r0, .LBB130_99
.LBB130_100:                            // %memset.exit72
	add	x0, x2
	jmp	.LBB130_152
.LBB130_101:
	mov	r1, x2
	div	r1, 2
	mov	r2, r1
	div	r2, 1073741824
	mul	r2, -2147483648
	sub	r1, r2
	div	r1, 9
	mov	r2, r1
	mul	r2, 2
	mul	r1, 18
	mov	r3, x2
	sub	r3, r1
add	r3, -2147483648
	inline execute store success score x11 vm_regs if score r3 vm_regs matches -2147483639..
	add	x11, r2
.LBB130_114:
	mov	r3, 0
	sub	r0, x5
	jl	r3, x11, .LBB130_116
	jmp	.LBB130_117
.LBB130_102:
	jz	r1, .LBB130_114
// %bb.103:
	mov	r0, x1
	add	r0, x0
	mov	x6, r1
	mul	x6, 9
	mov	x8, r1
	mov	r1, 48
	mov	r2, x6
	call	memset
	mov	r0, 0
	mov	r3, x8
	add	x0, x6
	sub	r0, x5
	jge	r3, x11, .LBB130_117
.LBB130_116:
	mov	r1, r3
	mul	r1, 9
add	r1, 9
	jg	r1, r0, .LBB130_137
.LBB130_117:
	mov	r1, x11
	mul	r1, 9
	mov	r4, x0
	add	r4, x2
	sub	r4, r1
	sub	r1, x2
add	r1, 9
	mov	[x14+1], r1                     // 4-byte Spill
	add	r4, x1
add	r4, -1
	mov	x8, x4
	rem	x8, 65536
	mov	x6, x4
	div	x6, 65536
	rem	x6, 65536
	mov	x9, x3
	rem	x9, 65536
	mov	x10, x3
	div	x10, 65536
	rem	x10, 65536
	mov	r1, mcasm_static_a30110c89fa4a7c072b32693b6050d1a
	mul	r1, 4
	mov	[x14+4], x2                     // 4-byte Spill
	mov	[x14+3], r0                     // 4-byte Spill
.LBB130_118:                            // =>This Loop Header: Depth=1
                                        //     Child Loop BB130_131 Depth 2
                                        //     Child Loop BB130_134 Depth 2
	mov	[x14+7], x0                     // 4-byte Spill
	mov	[x14+6], r4                     // 4-byte Spill
	mov	x0, r1
	mov	x13, r3
add	r3, 1
	mov	r2, x14
	mul	r2, 4
add	r2, 32
	mov	[x14+5], r3                     // 4-byte Spill
	mov	r1, r3
	call	ryu_fill_pow10_split_2_exp
	mov	r2, [x14+8]
	mov	r1, r2
	div	r1, 65536
	rem	r1, 65536
	mov	r0, r1
	mov	r5, r2
	rem	r5, 65536
	mul	r0, x8
	mov	r3, r5
	mul	r3, x8
	div	r3, 65536
	rem	r3, 65536
	add	r3, r0
	mov	r4, [x14+9]
	mov	r0, r3
	div	r0, 65536
	rem	r0, 65536
	rem	r3, 65536
	mov	r6, r5
	mul	r6, x6
	add	r6, r3
	div	r6, 65536
	rem	r6, 65536
	add	r6, r0
	mov	r3, r1
	mul	r3, x6
	mov	r0, r1
	mul	r0, x9
	mov	r7, r5
	mul	r7, x9
	div	r7, 65536
	rem	r7, 65536
	add	r7, r0
	add	r3, r6
	mov	r0, r7
	div	r0, 65536
	rem	r0, 65536
	rem	r7, 65536
	mul	r5, x10
	add	r5, r7
	div	r5, 65536
	rem	r5, 65536
	add	r5, r0
	mul	r1, x10
	add	r1, r5
	mov	r7, r4
	mul	r7, x3
	mul	r2, x4
add	r2, -2147483648
	add	r1, r7
	mov	r5, r2
	add	r5, r1
	mov	r0, r4
	div	r0, 65536
	rem	r0, 65536
	inline execute store success score r6 vm_regs if score r5 vm_regs < r2 vm_regs
	mov	r2, r0
	mov	r5, r4
	rem	r5, 65536
	mul	r2, x9
	mov	t0, r5
	mul	t0, x9
	div	t0, 65536
	rem	t0, 65536
	add	t0, r2
	add	r6, r3
	mov	r2, t0
	div	r2, 65536
	rem	r2, 65536
	rem	t0, 65536
	mov	r3, r5
	mul	r3, x10
	add	r3, t0
	div	r3, 65536
	rem	r3, 65536
	add	r3, r2
	mov	r2, r0
	mul	r2, x10
	add	r2, r3
add	r1, -2147483648
add	r7, -2147483648
	inline execute store success score r1 vm_regs if score r1 vm_regs < r7 vm_regs
	add	r1, r2
	mul	r4, x4
	add	r6, r1
	mov	r2, r4
	add	r2, r6
add	r4, -2147483648
	mov	r3, r2
add	r3, -2147483648
	inline execute store success score r7 vm_regs if score r3 vm_regs < r4 vm_regs
add	r6, -2147483648
add	r1, -2147483648
	mov	r4, r0
	mul	r4, x8
	mov	t0, r5
	mul	t0, x8
	div	t0, 65536
	rem	t0, 65536
	add	t0, r4
	inline execute store success score r1 vm_regs if score r6 vm_regs < r1 vm_regs
	mov	r4, t0
	div	r4, 65536
	rem	r4, 65536
	rem	t0, 65536
	mul	r5, x6
	add	r5, t0
	div	r5, 65536
	rem	r5, 65536
	mov	r6, [x14+10]
	add	r5, r4
	mul	r0, x6
	add	r0, r5
	add	r0, r1
	mov	r4, r6
	div	r4, 65536
	rem	r4, 65536
	add	r0, r7
	mov	r1, r4
	mov	t0, r6
	rem	t0, 65536
	mul	r1, x9
	mov	r5, t0
	mul	r5, x9
	div	r5, 65536
	rem	r5, 65536
	add	r5, r1
	mov	x12, [x14+11]
	mov	r1, r5
	div	r1, 65536
	rem	r1, 65536
	rem	r5, 65536
	mov	r7, t0
	mul	r7, x10
	add	r7, r5
	div	r7, 65536
	rem	r7, 65536
	add	r7, r1
	mov	r5, r4
	mul	r5, x10
	add	r5, r7
	mov	r7, r6
	mov	r1, r4
	mul	r1, x8
	mov	t1, t0
	mul	t1, x8
	div	t1, 65536
	rem	t1, 65536
	add	t1, r1
	mul	r7, x3
	mov	r1, t1
	div	r1, 65536
	rem	r1, 65536
	rem	t1, 65536
	mul	t0, x6
	add	t0, t1
	div	t0, 65536
	rem	t0, 65536
	add	t0, r1
	mul	r4, x6
	mov	r1, x12
	div	r1, 65536
	rem	r1, 65536
	add	r4, t0
	mov	t1, r1
	mov	t0, x12
	rem	t0, 65536
	mul	t1, x9
	mov	t2, t0
	mul	t2, x9
	div	t2, 65536
	rem	t2, 65536
	add	t2, t1
	mul	r6, x4
	mov	t1, t2
	div	t1, 65536
	rem	t1, 65536
	rem	t2, 65536
	mov	t3, t0
	mul	t3, x10
	add	t3, t2
	div	t3, 65536
	rem	t3, 65536
	add	t3, t1
	mov	t1, r1
	mul	t1, x10
	add	t1, t3
	mov	t2, x12
	mov	t3, r1
	mul	t3, x8
	mov	t4, t0
	mul	t4, x8
	div	t4, 65536
	rem	t4, 65536
	add	t4, t3
	mul	t2, x3
	mov	t3, t4
	div	t3, 65536
	rem	t3, 65536
	rem	t4, 65536
	mul	t0, x6
	add	t0, t4
	div	t0, 65536
	rem	t0, 65536
	add	t0, t3
	mul	r1, x6
	add	r1, t0
	mul	x12, x4
	add	t2, r5
add	r5, -2147483648
	mov	t0, t2
add	t0, -2147483648
	inline execute store success score r5 vm_regs if score t0 vm_regs < r5 vm_regs
	add	r5, t1
	add	t2, r6
add	r7, -2147483648
	add	r2, r7
	inline execute store success score t1 vm_regs if score r2 vm_regs < r7 vm_regs
	add	t1, r0
	add	t1, t2
add	t2, -2147483648
	inline execute store success score r6 vm_regs if score t2 vm_regs < t0 vm_regs
	add	r6, r4
	mov	r4, r0
	mov	r7, [x14+12]
add	r4, -2147483648
	mov	t0, t1
add	t0, -2147483648
	inline execute store success score r4 vm_regs if score t0 vm_regs < r4 vm_regs
	inline execute store success score r3 vm_regs if score r2 vm_regs < r3 vm_regs
	mov	r2, r7
	div	r2, 65536
	rem	r2, 65536
	inline execute if score t1 vm_regs = r0 vm_regs run scoreboard players operation r4 vm_regs = r3 vm_regs
	mov	r3, r2
	mov	r0, r7
	rem	r0, 65536
	mul	r3, x9
	mov	t0, r0
	mul	t0, x9
	div	t0, 65536
	rem	t0, 65536
	add	t0, r3
	mov	r3, [x14+13]
	mov	t1, t0
	div	t1, 65536
	rem	t1, 65536
	rem	t0, 65536
	mov	t3, r0
	mul	t3, x10
	add	t3, t0
	div	t3, 65536
	rem	t3, 65536
	add	t3, t1
	mov	t2, r2
	mul	t2, x10
	add	t2, t3
	mov	t1, r7
	mov	t0, r2
	mul	t0, x8
	mov	t3, r0
	mul	t3, x8
	div	t3, 65536
	rem	t3, 65536
	add	t3, t0
	mul	t1, x3
	mov	t0, t3
	div	t0, 65536
	rem	t0, 65536
	rem	t3, 65536
	mul	r0, x6
	add	r0, t3
	div	r0, 65536
	rem	r0, 65536
	add	r0, t0
	mul	r2, x6
	mov	t0, r3
	div	t0, 65536
	rem	t0, 65536
	add	r2, r0
	mov	t4, t0
	mov	t3, r3
	rem	t3, 65536
	mul	t4, x9
	mov	t5, t3
	mul	t5, x9
	div	t5, 65536
	rem	t5, 65536
	add	t5, t4
	mul	r7, x4
	mov	r0, t5
	div	r0, 65536
	rem	r0, 65536
	rem	t5, 65536
	mov	t4, t3
	mul	t4, x10
	add	t4, t5
	div	t4, 65536
	rem	t4, 65536
	add	t4, r0
	mov	t5, t0
	mov	x2, x10
	mul	t5, x10
	add	t5, t4
	mov	r0, r3
	mov	t4, t0
	mul	t4, x8
	mov	t6, t3
	mov	x10, x8
	mul	t6, x8
	div	t6, 65536
	rem	t6, 65536
	add	t6, t4
	mul	r0, x3
	mov	t4, t6
	div	t4, 65536
	rem	t4, 65536
	rem	t6, 65536
	mul	t3, x6
	add	t3, t6
	div	t3, 65536
	rem	t3, 65536
	add	t3, t4
	mov	x5, x6
	mul	t0, x6
	add	t0, t3
	mul	r3, x4
	add	r0, t2
add	t2, -2147483648
	mov	t3, r0
add	t3, -2147483648
	inline execute store success score x6 vm_regs if score t3 vm_regs < t2 vm_regs
	add	x6, t5
	add	r0, r7
	add	x12, t1
add	t1, -2147483648
	mov	r7, x12
add	r7, -2147483648
	inline execute store success score t1 vm_regs if score r7 vm_regs < t1 vm_regs
	add	x12, r5
	add	t1, r1
	mov	r1, x12
add	r1, -2147483648
	inline execute store success score r5 vm_regs if score r1 vm_regs < r7 vm_regs
	add	x12, r6
	add	r5, t1
	mov	r6, x12
add	r6, -2147483648
	inline execute store success score x7 vm_regs if score r6 vm_regs < r1 vm_regs
	add	x7, r5
	add	x7, r0
add	r0, -2147483648
	inline execute store success score r0 vm_regs if score r0 vm_regs < t3 vm_regs
	add	r0, r2
	mov	r1, x6
	add	x6, r3
add	r1, -2147483648
	mov	r2, x6
add	r2, -2147483648
	inline execute store success score r1 vm_regs if score r2 vm_regs < r1 vm_regs
	add	x6, r0
	add	r1, t0
	mov	r0, x6
add	r0, -2147483648
	inline execute store success score r2 vm_regs if score r0 vm_regs < r2 vm_regs
	add	x6, r4
	add	r2, r1
	mov	r1, x6
add	r1, -2147483648
	inline execute store success score r1 vm_regs if score r1 vm_regs < r0 vm_regs
	add	r1, r2
	mov	x8, x6
	div	x8, 512
	mov	r2, 0
	mov	r3, 1000000000
	mul	x8, 512
	mov	r0, x6
	call	__umoddi3
	mov	r1, t0
	rem	r1, 1073741824
	mov	r2, 1000000000
	mov	r3, 0
	mov	r0, x8
	call	__udivdi3
	mul	rax, -1000000000
	add	x6, rax
	mov	x8, x12
	div	x8, 512
	mov	r2, 1000000000
	mov	r3, 0
	mul	x8, 512
	mov	r0, x7
	mov	r1, x6
	call	__udivdi3
	mul	rax, -1000000000
	add	x7, rax
	mov	r2, 1000000000
	mov	r3, 0
	mov	r0, x8
	mov	r1, x7
	call	__udivdi3
	mul	rax, -1000000000
	add	rax, x12
	je	x13, x11, .LBB130_153
// %bb.119:                             //   in Loop: Header=BB130_118 Depth=1
	mov	r0, x1
	mov	r1, [x14+7]                     // 4-byte Reload
	add	r0, r1
	mov	r2, r0
	rem	r2, 4
	jz	rax, .LBB130_121
// %bb.120:                             // %memcpy.exit60
                                        //   in Loop: Header=BB130_118 Depth=1
	mov	r3, rax
	div	r3, 2
	mov	r1, r3
	div	r1, 1073741824
	mul	r1, -2147483648
	sub	r3, r1
	mov	r1, r3
	div	r1, 10000
	mov	r5, r1
	mul	r5, 2
	mul	r1, 20000
	mov	r4, rax
	sub	r4, r1
add	r4, -2147483648
	inline execute store success score r4 vm_regs if score r4 vm_regs matches -2147473648..
	add	r4, r5
	mov	r1, r4
	mul	r1, -10000
	add	r1, rax
	mov	r5, r1
	div	r5, 2
	mov	r6, r5
	div	r6, 1073741824
	mul	r6, -2147483648
	sub	r5, r6
	div	r5, 100
	mov	r6, r5
	mul	r6, 2
	mul	r5, 200
	mov	r7, r1
	sub	r7, r5
add	r7, -2147483648
	inline execute store success score r5 vm_regs if score r7 vm_regs matches -2147483548..
	add	r5, r6
	mov	t0, r0
	mov	r6, r5
	mul	r6, -100
	add	r6, r1
	mul	r6, 2
	mov	r1, x0
	add	r6, x0
add	t0, 7
	mov	r7, r6
add	r7, 1
	mov	t1, r6
	rem	t1, 2
	mul	t1, 255
add	t1, 1
	mov	t2, r6
	rem	t2, 4
	div	t2, 2
	div	r6, 4
	mov	t3, [r6]
	mul	t2, 65535
add	t2, 1
	mul	t2, t1
	div	t3, t2
	rem	t3, 256
	mov	r6, r0
add	r6, 8
	rem	t3, 256
	mov	t1, t0
	rem	t1, 2
	mul	t1, 255
add	t1, 1
	mov	t2, t0
	rem	t2, 4
	div	t0, 4
	mov	t4, [t0]
	div	t2, 2
	mul	t2, 65535
add	t2, 1
	mul	t2, t1
	mov	t1, t4
	div	t1, t2
	rem	t1, 256
	sub	t3, t1
	mul	t3, t2
	add	t3, t4
	mov	[t0], t3
	mov	t0, r7
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r7
	rem	t1, 4
	div	t1, 2
	div	r7, 4
	mov	r7, [r7]
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	div	r7, t1
	rem	r7, 256
	rem	r7, 256
	mov	t0, r6
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r6
	rem	t1, 4
	div	r6, 4
	mov	t2, [r6]
	div	t1, 2
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	mov	t0, t2
	div	t0, t1
	rem	t0, 256
	sub	r7, t0
	mul	r7, t1
	add	r7, t2
	mov	[r6], r7
	mov	r7, r0
	mul	r5, 2
	add	r5, x0
add	r7, 5
	mov	r6, r5
add	r6, 1
	mov	t0, r5
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r5
	rem	t1, 4
	div	t1, 2
	div	r5, 4
	mov	t2, [r5]
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	div	t2, t1
	rem	t2, 256
	mov	r5, r0
add	r5, 6
	rem	t2, 256
	mov	t0, r7
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r7
	rem	t1, 4
	div	r7, 4
	mov	t3, [r7]
	div	t1, 2
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	mov	t0, t3
	div	t0, t1
	rem	t0, 256
	sub	t2, t0
	mul	t2, t1
	add	t2, t3
	mov	[r7], t2
	mov	r7, r6
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r6
	rem	t0, 4
	div	t0, 2
	div	r6, 4
	mov	r6, [r6]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	div	r6, t0
	rem	r6, 256
	rem	r6, 256
	mov	r7, r5
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r5
	rem	t0, 4
	div	r5, 4
	mov	t1, [r5]
	div	t0, 2
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	mov	r7, t1
	div	r3, 100000000
	div	r7, t0
	mov	t2, r3
	mul	t2, 2
	mul	r3, 200000000
	sub	rax, r3
add	rax, -2147483648
	inline execute store success score r3 vm_regs if score rax vm_regs matches -2047483648..
	add	r3, t2
	rem	r7, 256
	mov	t2, r3
	mul	t2, -10000
	add	t2, r4
	sub	r6, r7
	mov	r4, t2
	div	r4, 2
	mul	r6, t0
	mov	r7, r4
	div	r7, 1073741824
	mul	r7, -2147483648
	sub	r4, r7
	div	r4, 100
	add	r6, t1
	mov	r7, r4
	mul	r7, 2
	mul	r4, 200
	mov	t0, t2
	sub	t0, r4
add	t0, -2147483648
	inline execute store success score r4 vm_regs if score t0 vm_regs matches -2147483548..
	add	r4, r7
	mov	[r5], r6
	mov	r5, r4
	mul	r5, -100
	add	r5, t2
	mul	r5, 2
	mov	r7, r0
	add	r5, x0
add	r7, 3
	mov	r6, r5
add	r6, 1
	mov	t0, r5
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r5
	rem	t1, 4
	div	t1, 2
	div	r5, 4
	mov	t2, [r5]
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	div	t2, t1
	rem	t2, 256
	mov	r5, r0
add	r5, 4
	rem	t2, 256
	mov	t0, r7
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r7
	rem	t1, 4
	div	r7, 4
	mov	t3, [r7]
	div	t1, 2
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	mov	t0, t3
	div	t0, t1
	rem	t0, 256
	sub	t2, t0
	mul	t2, t1
	add	t2, t3
	mov	[r7], t2
	mov	r7, r6
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r6
	rem	t0, 4
	div	t0, 2
	div	r6, 4
	mov	r6, [r6]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	div	r6, t0
	rem	r6, 256
	rem	r6, 256
	mov	r7, r5
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r5
	rem	t0, 4
	div	r5, 4
	mov	t1, [r5]
	div	t0, 2
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	mov	r7, t1
	div	r7, t0
	rem	r7, 256
	sub	r6, r7
	mul	r6, t0
	add	r6, t1
	mov	[r5], r6
	mul	r4, 2
	add	r4, x0
	mov	r6, r0
add	r6, 1
	mov	r5, r4
add	r5, 1
	mov	r7, r4
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r4
	rem	t0, 4
	div	t0, 2
	div	r4, 4
	mov	r4, [r4]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	div	r4, t0
	rem	r4, 256
	rem	r4, 256
	mov	r7, r6
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r6
	rem	t0, 4
	div	r6, 4
	mov	t1, [r6]
	div	t0, 2
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	mov	r7, t1
	div	r7, t0
	rem	r7, 256
	sub	r4, r7
	mul	r4, t0
	add	r4, t1
	mov	[r6], r4
	mov	r4, r0
add	r4, 2
	mov	r6, r5
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r5
	rem	r7, 4
	div	r7, 2
	div	r5, 4
	mov	r5, [r5]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	div	r5, r7
	rem	r5, 256
	rem	r5, 256
	mov	r6, r4
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r4
	rem	r7, 4
	div	r4, 4
	mov	t0, [r4]
	div	r7, 2
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	mov	r6, t0
	div	r6, r7
	rem	r6, 256
	sub	r5, r6
	mul	r5, r7
	add	r5, t0
	mov	[r4], r5
add	r3, 48
	rem	r3, 256
	mov	r4, r0
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	div	r0, 4
	mov	r5, [r0]
	div	r2, 2
	mul	r2, 65535
add	r2, 1
	mul	r2, r4
	mov	r4, r5
	div	r4, r2
	rem	r4, 256
	sub	r3, r4
	mul	r3, r2
	add	r3, r5
	mov	[r0], r3
	mov	r3, [x14+5]                     // 4-byte Reload
	mov	r4, [x14+6]                     // 4-byte Reload
	mov	x8, x10
	mov	x6, x5
	mov	x10, x2
	mov	r2, [x14+3]                     // 4-byte Reload
	mov	x2, [x14+4]                     // 4-byte Reload
	mov	x0, [x14+7]                     // 4-byte Reload
	jmp	.LBB130_135
.LBB130_121:                            //   in Loop: Header=BB130_118 Depth=1
	mov	r3, [x14+5]                     // 4-byte Reload
	mov	r4, [x14+6]                     // 4-byte Reload
	mov	x8, x10
	mov	x6, x5
	mov	x10, x2
	mov	r1, x0
	jz	r2, .LBB130_126
// %bb.122:                             // %.preheader88.preheader
                                        //   in Loop: Header=BB130_118 Depth=1
	mov	r6, r0
add	r6, 1
	mov	r5, r0
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r7, r0
	div	r7, 4
	mov	t0, [r7]
	div	r2, 2
	mul	r2, 65535
add	r2, 1
	mul	r2, r5
	mov	r5, t0
	div	r5, r2
	rem	r5, 256
	mov	t1, 48
	sub	t1, r5
	mul	t1, r2
	add	t1, t0
	mov	r5, r6
	rem	r5, 4
	mov	[r7], t1
	mov	r2, [x14+3]                     // 4-byte Reload
	mov	x0, [x14+7]                     // 4-byte Reload
	jz	r5, .LBB130_127
// %bb.123:                             // %.preheader88.1
                                        //   in Loop: Header=BB130_118 Depth=1
	mov	r6, r0
	mov	r5, r0
add	r5, 1
add	r6, 2
	mov	r7, r5
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r5
	rem	t0, 4
	div	r5, 4
	mov	t1, [r5]
	div	t0, 2
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	mov	r7, t1
	div	r7, t0
	rem	r7, 256
	mov	t2, 48
	sub	t2, r7
	mul	t2, t0
	add	t2, t1
	mov	r7, r6
	rem	r7, 4
	mov	[r5], t2
	mov	x2, [x14+4]                     // 4-byte Reload
	jz	r7, .LBB130_128
// %bb.124:                             // %.preheader88.2
                                        //   in Loop: Header=BB130_118 Depth=1
	mov	r6, r0
	mov	r5, r0
add	r5, 2
add	r6, 3
	mov	r7, r5
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r5
	rem	t0, 4
	div	r5, 4
	mov	t1, [r5]
	div	t0, 2
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	mov	r7, t1
	div	r7, t0
	rem	r7, 256
	mov	t2, 48
	sub	t2, r7
	mul	t2, t0
	add	t2, t1
	mov	r7, r6
	rem	r7, 4
	mov	[r5], t2
	jz	r7, .LBB130_129
// %bb.125:                             // %.preheader88.3
                                        //   in Loop: Header=BB130_118 Depth=1
	mov	r6, r0
add	r0, 3
add	r6, 4
	mov	r5, r0
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r7, r0
	rem	r7, 4
	div	r0, 4
	mov	t0, [r0]
	div	r7, 2
	mul	r7, 65535
add	r7, 1
	mul	r7, r5
	mov	r5, t0
	div	r5, r7
	rem	r5, 256
	mov	t1, 48
	sub	t1, r5
	mul	t1, r7
	add	t1, t0
	mov	[r0], t1
	mov	r5, 5
	jmp	.LBB130_130
.LBB130_126:                            //   in Loop: Header=BB130_118 Depth=1
	mov	r5, 9
	mov	r2, [x14+3]                     // 4-byte Reload
	mov	x2, [x14+4]                     // 4-byte Reload
	mov	x0, [x14+7]                     // 4-byte Reload
	jmp	.LBB130_131
.LBB130_127:                            //   in Loop: Header=BB130_118 Depth=1
	mov	r5, 8
	mov	r0, r6
	mov	x2, [x14+4]                     // 4-byte Reload
	jmp	.LBB130_131
.LBB130_128:                            //   in Loop: Header=BB130_118 Depth=1
	mov	r5, 7
	jmp	.LBB130_130
.LBB130_129:                            //   in Loop: Header=BB130_118 Depth=1
	mov	r5, 6
.LBB130_130:                            // %.thread73.preheader
                                        //   in Loop: Header=BB130_118 Depth=1
	mov	r0, r6
.LBB130_131:                            // %.thread73
                                        //   Parent Loop BB130_118 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r6, r5
	mov	r7, r0
add	r0, 4
	div	r7, 4
	mov	[r7], 808464432
add	r6, 2147483644
add	r5, -4
	jg	r6, -2147483645, .LBB130_131
// %bb.132:                             // %.loopexit5.i65
                                        //   in Loop: Header=BB130_118 Depth=1
	jz	r5, .LBB130_135
// %bb.133:                             // %.preheader87.preheader
                                        //   in Loop: Header=BB130_118 Depth=1
	mov	r6, 0
.LBB130_134:                            // %.preheader87
                                        //   Parent Loop BB130_118 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r7, r0
	add	r7, r6
	mov	t0, r7
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r7
	rem	t1, 4
	div	r7, 4
	mov	t2, [r7]
	div	t1, 2
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	mov	t0, t2
	div	t0, t1
	rem	t0, 256
	mov	t3, 48
	sub	t3, t0
	mul	t3, t1
	add	t3, t2
add	r6, 1
	mov	[r7], t3
	jne	r5, r6, .LBB130_134
.LBB130_135:                            // %memset.exit67
                                        //   in Loop: Header=BB130_118 Depth=1
add	x0, 9
add	r4, 9
	mov	r0, r2
	jge	r3, x11, .LBB130_118
// %bb.136:                             // %memset.exit67
                                        //   in Loop: Header=BB130_118 Depth=1
	mov	r2, r3
	mul	r2, 9
add	r2, 9
	jle	r2, r0, .LBB130_118
.LBB130_137:                            // %.loopexit90
	mov	r2, x1
	add	r2, x0
	mul	r3, -9
	mov	r0, r2
	rem	r0, 4
	add	r3, x2
	jz	r0, .LBB130_141
// %bb.138:                             // %.preheader84.preheader
	add	x1, x0
add	x1, 1
	mov	r0, r3
.LBB130_139:                            // %.preheader84
                                        // =>This Inner Loop Header: Depth=1
	jz	r0, .LBB130_151
// %bb.140:                             //   in Loop: Header=BB130_139 Depth=1
add	r0, -1
	mov	r1, r2
add	r1, 1
	mov	r4, r2
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r2
	rem	r5, 4
	div	r2, 4
	mov	r6, [r2]
	div	r5, 2
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	mov	r4, r6
	div	r4, r5
	rem	r4, 256
	mov	r7, 48
	sub	r7, r4
	mul	r7, r5
	add	r7, r6
	mov	[r2], r7
	mov	r4, x1
	rem	r4, 4
add	x1, 1
	mov	r2, r1
	jnz	r4, .LBB130_139
	jmp	.LBB130_142
.LBB130_141:
	mov	r0, r3
	mov	r1, r2
.LBB130_142:                            // %.loopexit7.i56
	mov	r2, r0
add	r2, -2147483648
	jl	r2, -2147483644, .LBB130_148
// %bb.143:
	jl	r2, -2147483632, .LBB130_146
.LBB130_144:                            // %.preheader.i58
                                        // =>This Inner Loop Header: Depth=1
	mov	r2, r0
	mov	r4, r1
add	r4, 4
	mov	r5, r1
	div	r5, 4
	mov	[r5], 808464432
	mov	r5, r1
add	r5, 8
	div	r4, 4
	mov	[r4], 808464432
	mov	r4, r1
add	r4, 12
	div	r5, 4
	mov	[r5], 808464432
add	r1, 16
	div	r4, 4
	mov	[r4], 808464432
add	r2, 2147483632
add	r0, -16
	jg	r2, -2147483633, .LBB130_144
// %bb.145:
	jle	r0, 3, .LBB130_148
.LBB130_146:                            // %.preheader450
	mov	r2, r1
	mov	r4, r0
.LBB130_147:                            // =>This Inner Loop Header: Depth=1
add	r1, 4
	div	r2, 4
add	r0, -4
	mov	r5, r4
add	r5, 2147483644
	mov	[r2], 808464432
	mov	r2, r1
	mov	r4, r0
	jg	r5, -2147483645, .LBB130_147
.LBB130_148:                            // %.loopexit5.i57
	jz	r0, .LBB130_151
// %bb.149:                             // %.preheader83.preheader
	mov	r2, r1
.LBB130_150:                            // %.preheader83
                                        // =>This Inner Loop Header: Depth=1
add	r0, -1
add	r2, 1
	mov	r4, r1
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r1
	rem	r5, 4
	div	r1, 4
	mov	r6, [r1]
	div	r5, 2
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	mov	r4, r6
	div	r4, r5
	rem	r4, 256
	mov	r7, 48
	sub	r7, r4
	mul	r7, r5
	add	r7, r6
	mov	[r1], r7
	mov	r1, r2
	jnz	r0, .LBB130_150
.LBB130_151:                            // %memset.exit59
	add	x0, r3
.LBB130_152:                            // %memcpy.exit38
	mov	rax, x0
	mov	x13, [x14+14]                   // 4-byte Reload
	mov	x12, [x14+15]                   // 4-byte Reload
	mov	x11, [x14+16]                   // 4-byte Reload
	mov	x10, [x14+17]                   // 4-byte Reload
	mov	x9, [x14+18]                    // 4-byte Reload
	mov	x8, [x14+19]                    // 4-byte Reload
	mov	x7, [x14+20]                    // 4-byte Reload
	mov	x6, [x14+21]                    // 4-byte Reload
	mov	x5, [x14+22]                    // 4-byte Reload
	mov	x4, [x14+23]                    // 4-byte Reload
	mov	x3, [x14+24]                    // 4-byte Reload
	mov	x2, [x14+25]                    // 4-byte Reload
	mov	x1, [x14+26]                    // 4-byte Reload
	mov	x0, [x14+27]                    // 4-byte Reload
	mov	rsp, x15
	mov	x14, [rsp+1]
	mov	x15, [rsp]
add	rsp, 31
	ret
.LBB130_153:
	mul	x11, -9
	mov	r0, [x14+4]                     // 4-byte Reload
	add	x11, r0
	mov	r2, 0
	jne	x11, 9, .LBB130_155
// %bb.154:
	mov	r1, [x14+6]                     // 4-byte Reload
	mov	x0, [x14+7]                     // 4-byte Reload
	jmp	.LBB130_162
.LBB130_155:
	mov	r2, [x14+1]                     // 4-byte Reload
	mov	r1, r2
add	r1, -2147483648
	inline execute if score r1 vm_regs matches ..-2147483647 run scoreboard players set r2 vm_regs 1
	mov	r1, [x14+6]                     // 4-byte Reload
	mov	x0, [x14+7]                     // 4-byte Reload
.LBB130_156:                            // =>This Inner Loop Header: Depth=1
	mov	r3, rax
	mov	r4, rax
	div	r4, 2
	mov	r5, r4
	div	r5, 1073741824
	mul	r5, -2147483648
	sub	r4, r5
	div	r4, 10
	mov	r5, r4
	mul	r5, 2
	mul	r4, 20
	mov	r6, rax
	sub	r6, r4
add	r6, -2147483648
	inline execute store success score rax vm_regs if score r6 vm_regs matches -2147483638..
add	r2, -1
	add	rax, r5
	jnz	r2, .LBB130_156
// %bb.157:
	mov	r2, rax
	mul	r2, -10
	add	r2, r3
	mov	r3, [x14+2]                     // 4-byte Reload
	jne	r2, 5, .LBB130_162
// %bb.158:
	add	r0, r3
	mov	r3, -1
	sub	r3, r0
	jl	r3, 1, .LBB130_187
// %bb.159:
	mov	r0, 1
	jg	r3, 59, .LBB130_163
// %bb.160:
	inline execute store success score r0 vm_regs unless score x3 vm_regs matches 0
	inline execute store success score r4 vm_regs unless score x4 vm_regs matches 0
	add	r4, r0
	jz	r4, .LBB130_188
// %bb.161:
	mov	r2, rax
	mov	r0, r3
	rem	r0, 2
	mov	r4, 2
	sub	r4, r0
	mov	r5, r3
	div	r5, 4
	rem	r5, 2
	mul	r5, 15
add	r5, 1
	mov	r6, r3
	div	r6, 2
	rem	r6, 2
	mul	r6, 3
add	r6, 1
	mul	r6, r5
	mov	r5, r3
	div	r5, 8
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mul	r5, r6
	mov	r6, r3
	div	r6, 16
	rem	r6, 2
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	mov	r5, 1073741824
	div	r5, r6
	mov	r7, 2147483647
	div	r7, r5
	div	r7, r4
add	r0, 1
	mul	r0, r6
	sub	r7, r0
	mov	r4, 0
	sub	r4, r0
	sub	r4, r7
	div	r3, 32
	mul	r4, r3
	add	r4, r7
	mul	r3, r0
	mov	r5, -1
	sub	r5, r4
	sub	r0, r3
add	r0, -1
	mov	t4, x4
	mov	t5, r5
	call	__mcasm_and_255
	mov	r3, rax
	mov	t4, x3
	mov	t5, r0
	call	__mcasm_and_255
	mov	r0, rax
	inline execute store success score r3 vm_regs unless score r3 vm_regs matches 0
	inline execute store success score r4 vm_regs unless score r0 vm_regs matches 0
	add	r4, r3
	mov	r0, 1
	inline execute if score r4 vm_regs matches 0 run scoreboard players set r0 vm_regs 2
	mov	rax, r2
	jnz	x11, .LBB130_164
	jmp	.LBB130_171
.LBB130_162:
	inline execute store success score r0 vm_regs unless score r2 vm_regs matches ..5
.LBB130_163:
	jz	x11, .LBB130_171
.LBB130_164:
	mov	r3, x11
add	r3, -1
	jz	r3, .LBB130_167
// %bb.165:
	mov	r5, 0
	mov	r4, mcasm_static_a30110c89fa4a7c072b32693b6050d1a
	mul	r4, 4
add	r3, -2147483648
	mov	r6, rax
	mov	r2, 0
.LBB130_166:                            // %memcpy.exit68
                                        // =>This Inner Loop Header: Depth=1
	mov	r7, r6
	div	r7, 2
	mov	t0, r7
	div	t0, 1073741824
	mul	t0, -2147483648
	sub	r7, t0
	div	r7, 100
	mov	t0, r7
	mul	t0, 2
	mul	r7, 200
	mov	t1, r6
	sub	t1, r7
add	t1, -2147483648
	inline execute store success score rax vm_regs if score t1 vm_regs matches -2147483548..
	add	rax, t0
	mov	t0, rax
	mul	t0, -100
	add	t0, r6
	mul	t0, 2
	mov	r7, r1
	add	t0, r4
add	r7, -1
	mov	r6, t0
add	r6, 1
	mov	t1, t0
	rem	t1, 2
	mul	t1, 255
add	t1, 1
	mov	t2, t0
	rem	t2, 4
	div	t2, 2
	div	t0, 4
	mov	t0, [t0]
	mul	t2, 65535
add	t2, 1
	mul	t2, t1
	div	t0, t2
	rem	t0, 256
	rem	t0, 256
	mov	t1, r7
	rem	t1, 2
	mul	t1, 255
add	t1, 1
	mov	t2, r7
	rem	t2, 4
	div	r7, 4
	mov	t3, [r7]
	div	t2, 2
	mul	t2, 65535
add	t2, 1
	mul	t2, t1
	mov	t1, t3
	div	t1, t2
	rem	t1, 256
	sub	t0, t1
	mul	t0, t2
	add	t0, t3
	mov	[r7], t0
	mov	r7, r6
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r6
	rem	t0, 4
	div	t0, 2
	div	r6, 4
	mov	r6, [r6]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	div	r6, t0
	rem	r6, 256
	rem	r6, 256
	mov	r7, r1
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r1
	rem	t0, 4
	mov	t1, r1
	div	t1, 4
	mov	t2, [t1]
	div	t0, 2
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	mov	r7, t2
	div	r7, t0
	rem	r7, 256
	sub	r6, r7
	mul	r6, t0
	add	r6, t2
	mov	[t1], r6
add	r2, 2
	mov	r7, r5
add	r7, -2147483646
add	r1, -2
	mov	r6, rax
	mov	r5, r2
	jl	r7, r3, .LBB130_166
	jmp	.LBB130_168
.LBB130_104:
	mov	r0, x2
	mov	r1, r2
.LBB130_105:                            // %.loopexit7.i52
	mov	r2, r0
add	r2, -2147483648
	jl	r2, -2147483644, .LBB130_111
// %bb.106:
	jl	r2, -2147483632, .LBB130_109
.LBB130_107:                            // %.preheader.i54
                                        // =>This Inner Loop Header: Depth=1
	mov	r2, r0
	mov	r3, r1
add	r3, 4
	mov	r4, r1
	div	r4, 4
	mov	[r4], 808464432
	mov	r4, r1
add	r4, 8
	div	r3, 4
	mov	[r3], 808464432
	mov	r3, r1
add	r3, 12
	div	r4, 4
	mov	[r4], 808464432
add	r1, 16
	div	r3, 4
	mov	[r3], 808464432
add	r2, 2147483632
add	r0, -16
	jg	r2, -2147483633, .LBB130_107
// %bb.108:
	jle	r0, 3, .LBB130_111
.LBB130_109:                            // %.preheader440
	mov	r2, r1
	mov	r3, r0
.LBB130_110:                            // =>This Inner Loop Header: Depth=1
add	r1, 4
	div	r2, 4
add	r0, -4
	mov	r4, r3
add	r4, 2147483644
	mov	[r2], 808464432
	mov	r2, r1
	mov	r3, r0
	jg	r4, -2147483645, .LBB130_110
.LBB130_111:                            // %.loopexit5.i53
	jz	r0, .LBB130_100
// %bb.112:                             // %.preheader80.preheader
	mov	r2, r1
.LBB130_113:                            // %.preheader80
                                        // =>This Inner Loop Header: Depth=1
add	r0, -1
add	r2, 1
	mov	r3, r1
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r1
	rem	r4, 4
	div	r1, 4
	mov	r5, [r1]
	div	r4, 2
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	mov	r3, r5
	div	r3, r4
	rem	r3, 256
	mov	r6, 48
	sub	r6, r3
	mul	r6, r4
	add	r6, r5
	mov	[r1], r6
	mov	r1, r2
	jnz	r0, .LBB130_113
	jmp	.LBB130_100
.LBB130_167:
	mov	r2, 0
.LBB130_168:                            // %.loopexit
	mov	r1, x11
add	r1, -2147483648
	mov	r3, r2
add	r3, -2147483648
	jge	r3, r1, .LBB130_170
// %bb.169:
	mov	r3, rax
	div	r3, 2
	mov	r1, x1
	mov	r4, r3
	div	r4, 1073741824
	mul	r4, -2147483648
	sub	r3, r4
	div	r3, 10
	mul	r3, 20
	sub	rax, r3
	add	r1, x0
	mov	r3, rax
add	r3, -2147483648
	inline execute store success score r3 vm_regs if score r3 vm_regs matches -2147483638..
	mul	r3, 10
	sub	rax, r3
	add	r1, x11
	sub	r1, r2
add	r1, -1
add	rax, 48
	mov	r2, r1
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r1
	rem	r3, 4
	div	r3, 2
	div	r1, 4
	mov	r4, [r1]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	rem	rax, 256
	mov	r2, r4
	div	r2, r3
	rem	r2, 256
	sub	rax, r2
	mul	rax, r3
	add	rax, r4
	mov	[r1], rax
.LBB130_170:
	add	x0, x11
.LBB130_171:
	jz	r0, .LBB130_152
// %bb.172:
	jz	x0, .LBB130_179
// %bb.173:                             // %.preheader86.preheader
	mov	r3, x1
add	r3, -1
	mov	r1, 0
	mov	r2, x0
	mov	r5, x0
	jmp	.LBB130_175
.LBB130_174:                            //   in Loop: Header=BB130_175 Depth=1
	mov	r1, r5
	mov	r2, r5
	jz	r5, .LBB130_178
.LBB130_175:                            // %.preheader86
                                        // =>This Inner Loop Header: Depth=1
	mov	r4, r3
	add	r4, r2
	mov	t0, r4
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	r6, r4
	rem	r6, 4
	div	r6, 2
	div	r4, 4
	mov	r7, [r4]
	mul	r6, 65535
add	r6, 1
	mul	r6, t0
	div	r7, r6
	rem	r7, 256
add	r5, -1
	je	r7, 46, .LBB130_174
// %bb.176:                             // %.preheader86
                                        //   in Loop: Header=BB130_175 Depth=1
	jne	r7, 57, .LBB130_180
// %bb.177:                             //   in Loop: Header=BB130_175 Depth=1
	mov	r0, [r4]
	mov	r2, r0
	div	r2, r6
	rem	r2, 256
	mov	r7, 48
	sub	r7, r2
	mul	r7, r6
	add	r7, r0
	mov	[r4], r7
	mov	r0, 1
	mov	r2, r5
	jnz	r5, .LBB130_175
.LBB130_178:
	mov	r2, 0
	jmp	.LBB130_181
.LBB130_179:
	mov	r0, x1
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r1, x1
	rem	r1, 4
	div	r1, 2
	mov	r2, x1
	div	r2, 4
	mov	r3, [r2]
	mul	r1, 65535
add	r1, 1
	mul	r1, r0
	mov	r0, 49
	mov	r4, r3
	div	r4, r1
	rem	r4, 256
	sub	r0, r4
	mul	r0, r1
	add	r0, r3
	mov	[r2], r0
	jmp	.LBB130_183
.LBB130_180:                            // %.preheader86
	jne	r7, 45, .LBB130_184
.LBB130_181:
	add	r2, x1
	mov	r0, r2
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r3, r2
	rem	r3, 4
	div	r3, 2
	div	r2, 4
	mov	r4, [r2]
	mul	r3, 65535
add	r3, 1
	mul	r3, r0
	mov	r0, 49
	mov	r5, r4
	div	r5, r3
	rem	r5, 256
	sub	r0, r5
	mul	r0, r3
	add	r0, r4
	mov	[r2], r0
	jl	r1, 1, .LBB130_183
// %bb.182:
	add	r1, x1
	mov	r0, r1
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r2, r1
	rem	r2, 4
	div	r2, 2
	mov	r3, r1
	div	r3, 4
	mov	r4, [r3]
	mul	r2, 65535
add	r2, 1
	mul	r2, r0
	mov	r0, 48
	mov	r5, r4
	div	r5, r2
	rem	r5, 256
	sub	r0, r5
	mul	r0, r2
	add	r0, r4
add	r1, 1
	mov	[r3], r0
	mov	r0, r1
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r2, r1
	rem	r2, 4
	div	r2, 2
	div	r1, 4
	mov	r3, [r1]
	mul	r2, 65535
add	r2, 1
	mul	r2, r0
	mov	r0, 46
	mov	r4, r3
	div	r4, r2
	rem	r4, 256
	sub	r0, r4
	mul	r0, r2
	add	r0, r3
	mov	[r1], r0
.LBB130_183:
	add	x1, x0
add	x0, 1
	mov	r0, x1
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r1, x1
	rem	r1, 4
	div	r1, 2
	div	x1, 4
	mov	r2, [x1]
	mul	r1, 65535
add	r1, 1
	mul	r1, r0
	mov	r0, 48
	jmp	.LBB130_21
.LBB130_184:
	jne	r0, 2, .LBB130_186
// %bb.185:
	mov	r0, r7
	rem	r0, 2
	rem	r0, 256
	jz	r0, .LBB130_152
.LBB130_186:
	mov	r0, [r4]
add	r7, 1
	rem	r7, 256
	mov	r1, r0
	div	r1, r6
	rem	r1, 256
	sub	r7, r1
	mul	r7, r6
	add	r7, r0
	mov	[r4], r7
	jmp	.LBB130_152
.LBB130_187:
	mov	r0, 2
	jnz	x11, .LBB130_164
	jmp	.LBB130_171
.LBB130_188:
	call	abort
// -- End function
// -- Begin function trim_trailing_zeros_g
trim_trailing_zeros_g:                  // @trim_trailing_zeros_g
// %bb.0:
	mov	r2, r0
	rem	r2, 4
	mov	r1, r0
	jz	r2, .LBB131_18
// %bb.1:                               // %.preheader31.preheader
	mov	r3, r0
add	r3, 1
	mov	r1, r0
.LBB131_2:                              // %.preheader31
                                        // =>This Inner Loop Header: Depth=1
	mov	r5, r1
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r1
	rem	r6, 4
	div	r6, 2
	mov	r4, r1
	div	r4, 4
	mov	r4, [r4]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r4, r6
	rem	r4, 256
	jz	r4, .LBB131_3
// %bb.25:                              // %.preheader31
                                        //   in Loop: Header=BB131_2 Depth=1
	je	r4, 101, .LBB131_34
// %bb.26:                              //   in Loop: Header=BB131_2 Depth=1
add	r1, 1
	mov	r4, r3
	rem	r4, 4
add	r3, 1
	jnz	r4, .LBB131_2
.LBB131_18:                             // %.loopexit9.i
	mov	r3, r1
	div	r3, 4
	mov	r3, [r3]
	mov	r4, r3
	rem	r4, 256
	mov	r5, r3
	div	r5, 256
	rem	r5, 256
	mov	r6, r3
	div	r6, 65536
	rem	r6, 256
	mov	r7, r3
	div	r7, 16777216
	rem	r7, 256
	mul	r7, r4
	mul	r7, r5
	mul	r7, r6
	jz	r7, .LBB131_22
// %bb.19:
	mov	r4, 1701143909
.LBB131_20:                             // %.preheader5.i
                                        // =>This Inner Loop Header: Depth=1
	mov	t4, r3
	mov	t5, r4
	call	__mcasm_and_255
	mov	r5, rax
	add	r5, r5
	sub	r3, r5
add	r3, 1701143909
	mov	r5, r3
	rem	r5, 256
	mov	r6, r3
	div	r6, 256
	rem	r6, 256
	mov	r7, r3
	div	r7, 65536
	rem	r7, 256
	div	r3, 16777216
	rem	r3, 256
	mul	r3, r5
	mul	r3, r6
	mul	r3, r7
	jz	r3, .LBB131_22
// %bb.21:                              //   in Loop: Header=BB131_20 Depth=1
add	r1, 4
	mov	r3, r1
	div	r3, 4
	mov	r3, [r3]
	mov	r5, r3
	rem	r5, 256
	mov	r6, r3
	div	r6, 256
	rem	r6, 256
	mov	r7, r3
	div	r7, 65536
	rem	r7, 256
	mov	t0, r3
	div	t0, 16777216
	rem	t0, 256
	mul	t0, r5
	mul	t0, r6
	mul	t0, r7
	jnz	t0, .LBB131_20
.LBB131_22:                             // %.loopexit6.i.preheader
add	r1, -1
.LBB131_23:                             // %.loopexit6.i
                                        // =>This Inner Loop Header: Depth=1
add	r1, 1
	mov	r4, r1
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r1
	rem	r5, 4
	div	r5, 2
	mov	r3, r1
	div	r3, 4
	mov	r3, [r3]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	r3, r5
	rem	r3, 256
	je	r3, 101, .LBB131_34
// %bb.24:                              // %.loopexit6.i
                                        //   in Loop: Header=BB131_23 Depth=1
	jnz	r3, .LBB131_23
.LBB131_3:                              // %.loopexit29
	mov	r1, r0
	jz	r2, .LBB131_8
// %bb.4:                               // %.preheader25.preheader
	mov	r3, r0
add	r3, 1
	mov	r1, r0
.LBB131_5:                              // %.preheader25
                                        // =>This Inner Loop Header: Depth=1
	mov	r5, r1
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r1
	rem	r6, 4
	div	r6, 2
	mov	r4, r1
	div	r4, 4
	mov	r4, [r4]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r4, r6
	rem	r4, 256
	jz	r4, .LBB131_15
// %bb.6:                               // %.preheader25
                                        //   in Loop: Header=BB131_5 Depth=1
	je	r4, 69, .LBB131_34
// %bb.7:                               //   in Loop: Header=BB131_5 Depth=1
add	r1, 1
	mov	r4, r3
	rem	r4, 4
add	r3, 1
	jnz	r4, .LBB131_5
.LBB131_8:                              // %.loopexit9.i5
	mov	r3, r1
	div	r3, 4
	mov	r3, [r3]
	mov	r4, r3
	rem	r4, 256
	mov	r5, r3
	div	r5, 256
	rem	r5, 256
	mov	r6, r3
	div	r6, 65536
	rem	r6, 256
	mov	r7, r3
	div	r7, 16777216
	rem	r7, 256
	mul	r7, r4
	mul	r7, r5
	mul	r7, r6
	jz	r7, .LBB131_12
// %bb.9:
	mov	r4, 1162167621
.LBB131_10:                             // %.preheader5.i6
                                        // =>This Inner Loop Header: Depth=1
	mov	t4, r3
	mov	t5, r4
	call	__mcasm_and_255
	mov	r5, rax
	add	r5, r5
	sub	r3, r5
add	r3, 1162167621
	mov	r5, r3
	rem	r5, 256
	mov	r6, r3
	div	r6, 256
	rem	r6, 256
	mov	r7, r3
	div	r7, 65536
	rem	r7, 256
	div	r3, 16777216
	rem	r3, 256
	mul	r3, r5
	mul	r3, r6
	mul	r3, r7
	jz	r3, .LBB131_12
// %bb.11:                              //   in Loop: Header=BB131_10 Depth=1
add	r1, 4
	mov	r3, r1
	div	r3, 4
	mov	r3, [r3]
	mov	r5, r3
	rem	r5, 256
	mov	r6, r3
	div	r6, 256
	rem	r6, 256
	mov	r7, r3
	div	r7, 65536
	rem	r7, 256
	mov	t0, r3
	div	t0, 16777216
	rem	t0, 256
	mul	t0, r5
	mul	t0, r6
	mul	t0, r7
	jnz	t0, .LBB131_10
.LBB131_12:                             // %.loopexit6.i7.preheader
add	r1, -1
.LBB131_13:                             // %.loopexit6.i7
                                        // =>This Inner Loop Header: Depth=1
add	r1, 1
	mov	r4, r1
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r1
	rem	r5, 4
	div	r5, 2
	mov	r3, r1
	div	r3, 4
	mov	r3, [r3]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	r3, r5
	rem	r3, 256
	je	r3, 69, .LBB131_34
// %bb.14:                              // %.loopexit6.i7
                                        //   in Loop: Header=BB131_13 Depth=1
	jnz	r3, .LBB131_13
.LBB131_15:                             // %.loopexit
	mov	r3, r0
	jz	r2, .LBB131_30
// %bb.16:
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r3, r2
	div	r3, 2
	mov	r4, r0
	div	r4, 4
	mov	r4, [r4]
	mul	r3, 65535
add	r3, 1
	mul	r3, r1
	div	r4, r3
	rem	r4, 256
	jz	r4, .LBB131_17
// %bb.27:                              // %.preheader1.i.preheader
	mov	r3, r0
add	r3, 1
	mov	r1, r0
.LBB131_29:                             // %.preheader1.i
                                        // =>This Inner Loop Header: Depth=1
add	r1, 1
	mov	r4, r1
	rem	r4, 4
	jz	r4, .LBB131_30
// %bb.28:                              //   in Loop: Header=BB131_29 Depth=1
	mov	r4, r3
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r3
	rem	r5, 4
	div	r5, 2
	mov	r6, r3
	div	r6, 4
	mov	r6, [r6]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	r6, r5
	rem	r6, 256
add	r3, 1
	jnz	r6, .LBB131_29
	jmp	.LBB131_34
.LBB131_30:                             // %.loopexit.i.preheader
	mov	r4, r3
add	r4, -1
.LBB131_31:                             // %.loopexit.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r1, r3
	div	r1, 4
	mov	r5, [r1]
	mov	r1, r4
	mov	r6, r5
	rem	r6, 256
	mov	r7, r5
	div	r7, 256
	rem	r7, 256
	mov	t0, r5
	div	t0, 65536
	rem	t0, 256
	div	r5, 16777216
	rem	r5, 256
	mul	r5, r6
	mul	r5, r7
	mul	r5, t0
add	r3, 4
add	r4, 4
	jnz	r5, .LBB131_31
// %bb.32:                              // %.preheader.i.preheader
	mov	r4, -4
.LBB131_33:                             // %.preheader.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r5, r3
	add	r5, r4
	mov	r6, r5
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r5
	rem	r7, 4
	div	r7, 2
	div	r5, 4
	mov	r5, [r5]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	div	r5, r7
	rem	r5, 256
add	r1, 1
add	r4, 1
	jnz	r5, .LBB131_33
.LBB131_34:                             // %strchr.exit
	jz	r2, .LBB131_38
.LBB131_35:                             // %.preheader.preheader
	mov	r2, r0
add	r2, 1
.LBB131_36:                             // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r4, r0
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r0
	rem	r5, 4
	div	r5, 2
	mov	r3, r0
	div	r3, 4
	mov	r3, [r3]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	r3, r5
	rem	r3, 256
	jz	r3, .LBB131_37
// %bb.54:                              // %.preheader
                                        //   in Loop: Header=BB131_36 Depth=1
	je	r3, 46, .LBB131_46
// %bb.55:                              //   in Loop: Header=BB131_36 Depth=1
add	r0, 1
	mov	r3, r2
	rem	r3, 4
add	r2, 1
	jnz	r3, .LBB131_36
.LBB131_38:                             // %.loopexit9.i9
	mov	r2, r0
	div	r2, 4
	mov	r2, [r2]
	mov	r3, r2
	rem	r3, 256
	mov	r4, r2
	div	r4, 256
	rem	r4, 256
	mov	r5, r2
	div	r5, 65536
	rem	r5, 256
	mov	r6, r2
	div	r6, 16777216
	rem	r6, 256
	mul	r6, r3
	mul	r6, r4
	mul	r6, r5
	jz	r6, .LBB131_42
// %bb.39:
	mov	r3, 774778414
.LBB131_40:                             // %.preheader5.i10
                                        // =>This Inner Loop Header: Depth=1
	mov	t4, r2
	mov	t5, r3
	call	__mcasm_and_255
	mov	r4, rax
	add	r4, r4
	sub	r2, r4
add	r2, 774778414
	mov	r4, r2
	rem	r4, 256
	mov	r5, r2
	div	r5, 256
	rem	r5, 256
	mov	r6, r2
	div	r6, 65536
	rem	r6, 256
	div	r2, 16777216
	rem	r2, 256
	mul	r2, r4
	mul	r2, r5
	mul	r2, r6
	jz	r2, .LBB131_42
// %bb.41:                              //   in Loop: Header=BB131_40 Depth=1
add	r0, 4
	mov	r2, r0
	div	r2, 4
	mov	r2, [r2]
	mov	r4, r2
	rem	r4, 256
	mov	r5, r2
	div	r5, 256
	rem	r5, 256
	mov	r6, r2
	div	r6, 65536
	rem	r6, 256
	mov	r7, r2
	div	r7, 16777216
	rem	r7, 256
	mul	r7, r4
	mul	r7, r5
	mul	r7, r6
	jnz	r7, .LBB131_40
.LBB131_42:                             // %.loopexit6.i11.preheader
add	r0, -1
.LBB131_43:                             // %.loopexit6.i11
                                        // =>This Inner Loop Header: Depth=1
add	r0, 1
	mov	r3, r0
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r0
	rem	r4, 4
	div	r4, 2
	mov	r2, r0
	div	r2, 4
	mov	r2, [r2]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	div	r2, r4
	rem	r2, 256
	je	r2, 46, .LBB131_45
// %bb.44:                              // %.loopexit6.i11
                                        //   in Loop: Header=BB131_43 Depth=1
	jnz	r2, .LBB131_43
.LBB131_45:
	rem	r2, 256
	inline execute unless score r2 vm_regs matches 46 run scoreboard players set r0 vm_regs 0
.LBB131_46:                             // %strchr.exit13
	jz	r0, .LBB131_37
// %bb.47:                              // %strchr.exit13
	mov	r6, r1
add	r6, -2147483648
	mov	r2, r0
add	r2, -2147483648
	jge	r2, r6, .LBB131_37
// %bb.48:
add	r0, 1
	mov	t1, 1
	mov	t2, 0
	mov	t3, -3
	mov	r4, r0
add	r4, -2147483648
	mov	t0, r1
.LBB131_49:                             // =>This Inner Loop Header: Depth=1
	mov	r2, t0
add	t0, -2147483648
	mov	r3, t1
	mov	r5, t3
	mov	r7, t2
	jle	t0, r4, .LBB131_51
// %bb.50:                              //   in Loop: Header=BB131_49 Depth=1
	mov	t0, r2
add	t0, -1
	mov	t1, t0
	rem	t1, 2
	mul	t1, 255
add	t1, 1
	mov	t2, t0
	rem	t2, 4
	div	t2, 2
	mov	t3, t0
	div	t3, 4
	mov	t4, [t3]
	mul	t2, 65535
add	t2, 1
	mul	t2, t1
	div	t4, t2
	rem	t4, 256
	mov	t1, r3
add	t1, -1
	mov	t3, r5
add	t3, -1
	mov	t2, r7
add	t2, -1
	je	t4, 48, .LBB131_49
.LBB131_51:
	mov	r4, 0
	inline execute if score r2 vm_regs = r0 vm_regs run scoreboard players set r4 vm_regs -1
	mov	t0, r1
	rem	t0, 4
	add	r2, r4
	mov	r0, r1
	jz	t0, .LBB131_59
// %bb.52:
	mov	r0, r1
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	div	t0, 2
	mov	t1, r1
	div	t1, 4
	mov	t1, [t1]
	mul	t0, 65535
add	t0, 1
	mul	t0, r0
	div	t1, t0
	rem	t1, 256
	jz	t1, .LBB131_53
// %bb.56:                              // %.preheader1.i14.preheader
	mov	r0, r1
add	r0, 1
	mov	t0, r1
.LBB131_58:                             // %.preheader1.i14
                                        // =>This Inner Loop Header: Depth=1
add	t0, 1
	mov	t1, t0
	rem	t1, 4
	jz	t1, .LBB131_59
// %bb.57:                              //   in Loop: Header=BB131_58 Depth=1
	mov	t1, r0
	rem	t1, 2
	mul	t1, 255
add	t1, 1
	mov	t2, r0
	rem	t2, 4
	div	t2, 2
	mov	t3, r0
	div	t3, 4
	mov	t3, [t3]
	mul	t2, 65535
add	t2, 1
	mul	t2, t1
	div	t3, t2
	rem	t3, 256
add	r0, 1
	jnz	t3, .LBB131_58
	jmp	.LBB131_63
.LBB131_59:                             // %.loopexit.i15.preheader
	mov	t1, r0
add	t1, -1
.LBB131_60:                             // %.loopexit.i15
                                        // =>This Inner Loop Header: Depth=1
	mov	t0, r0
	div	t0, 4
	mov	t2, [t0]
	mov	t0, t1
	mov	t3, t2
	rem	t3, 256
	mov	t4, t2
	div	t4, 256
	rem	t4, 256
	mov	t5, t2
	div	t5, 65536
	rem	t5, 256
	div	t2, 16777216
	rem	t2, 256
	mul	t2, t3
	mul	t2, t4
	mul	t2, t5
add	r0, 4
add	t1, 4
	jnz	t2, .LBB131_60
// %bb.61:                              // %.preheader.i16.preheader
	mov	t1, -4
.LBB131_62:                             // %.preheader.i16
                                        // =>This Inner Loop Header: Depth=1
	mov	t2, r0
	add	t2, t1
	mov	t3, t2
	rem	t3, 2
	mul	t3, 255
add	t3, 1
	mov	t4, t2
	rem	t4, 4
	div	t4, 2
	div	t2, 4
	mov	t2, [t2]
	mul	t4, 65535
add	t4, 1
	mul	t4, t3
	div	t2, t4
	rem	t2, 256
add	t0, 1
add	t1, 1
	jnz	t2, .LBB131_62
	jmp	.LBB131_63
.LBB131_53:
	mov	t0, r1
.LBB131_63:                             // %strlen.exit17
	mov	r0, t0
	sub	r0, r1
	mov	t1, r2
add	t1, -2147483648
add	r0, 1
	jge	r6, t1, .LBB131_73
// %bb.64:
	mov	r6, r1
	add	r6, r0
	mov	t2, r6
add	t2, -2147483648
	jge	t1, t2, .LBB131_73
// %bb.65:
	mov	r7, r0
add	r7, -2147483648
	add	r2, r0
	jl	r7, -2147483644, .LBB131_70
// %bb.66:
	mov	t4, r6
	mov	t5, r2
	call	__mcasm_and_255
	mov	r7, rax
	mov	t1, r6
	add	t1, r2
	sub	t1, r7
	rem	t1, 4
	jnz	t1, .LBB131_71
// %bb.67:                              // %.preheader.i19.preheader
	mov	r2, 0
	sub	r2, r1
	mov	r6, r1
	add	r6, t0
	add	r3, r4
	add	r5, r4
.LBB131_68:                             // %.preheader.i19
                                        // =>This Inner Loop Header: Depth=1
	mov	r0, r6
	add	r0, r2
add	r0, -3
	div	r0, 4
	mov	r0, [r0]
	mov	r4, r5
	add	r4, t0
	div	r4, 4
	mov	[r4], r0
add	r2, -4
	mov	r0, t0
	add	r0, r2
add	r3, -4
	mov	r4, r0
add	r4, -2147483647
add	r5, -4
	jg	r4, -2147483645, .LBB131_68
// %bb.69:                              // %.loopexit9.i20.loopexit
add	r0, 1
	add	r1, r0
	add	r3, t0
	mov	r2, r3
	mov	r6, r1
.LBB131_70:                             // %.loopexit9.i20
	jz	r0, .LBB131_37
.LBB131_71:                             // %.preheader227
add	r6, -1
add	r2, -1
.LBB131_72:                             // =>This Inner Loop Header: Depth=1
add	r0, -1
	mov	r1, r6
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r3, r6
	rem	r3, 4
	div	r3, 2
	mov	r4, r6
	div	r4, 4
	mov	r4, [r4]
	mul	r3, 65535
add	r3, 1
	mul	r3, r1
	div	r4, r3
	rem	r4, 256
	mov	r1, r2
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r3, r2
	rem	r3, 4
	div	r3, 2
	mov	r5, r2
	div	r5, 4
	mov	r7, [r5]
	mul	r3, 65535
add	r3, 1
	mul	r3, r1
	rem	r4, 256
	mov	r1, r7
	div	r1, r3
	rem	r1, 256
	sub	r4, r1
	mul	r4, r3
	add	r4, r7
	mov	[r5], r4
add	r6, -1
add	r2, -1
	jnz	r0, .LBB131_72
	jmp	.LBB131_37
.LBB131_73:
	mov	r3, r0
add	r3, -2147483648
	jge	r3, -2147483644, .LBB131_75
// %bb.74:
	mov	r3, r1
	jmp	.LBB131_83
.LBB131_75:
	mov	t4, r2
	mov	t5, r1
	call	__mcasm_and_255
	mov	r5, rax
	mov	r6, r2
	add	r6, r1
	sub	r6, r5
	rem	r6, 4
	jnz	r6, .LBB131_84
// %bb.76:
	jl	r3, -2147483632, .LBB131_77
// %bb.80:                              // %.preheader12.i.preheader
	add	r4, r7
	mov	r3, r1
.LBB131_81:                             // %.preheader12.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r2, r1
	mov	r5, r1
	div	r5, 4
	mov	r5, [r5]
	add	r2, r4
	mov	r6, r1
add	r6, 4
	mov	r7, r2
	div	r7, 4
	mov	[r7], r5
	div	r6, 4
	mov	r5, [r6]
	mov	r6, r2
add	r6, 4
	div	r6, 4
	mov	[r6], r5
	mov	r5, r1
add	r5, 8
	div	r5, 4
	mov	r5, [r5]
	mov	r6, r0
	mov	r7, r2
add	r7, 8
	div	r7, 4
	mov	[r7], r5
add	r1, 12
	div	r1, 4
	mov	r1, [r1]
add	r2, 12
add	r3, 16
	div	r2, 4
	mov	[r2], r1
add	r6, 2147483632
add	r0, -16
	mov	r1, r3
	jg	r6, -2147483633, .LBB131_81
// %bb.82:
	add	r4, r3
	mov	r2, r4
	jg	r0, 3, .LBB131_78
	jmp	.LBB131_83
.LBB131_17:
	mov	r1, r0
	jnz	r2, .LBB131_35
	jmp	.LBB131_38
.LBB131_77:
	mov	r3, r1
.LBB131_78:                             // %.preheader237
	mov	r5, r3
	mov	r1, r2
	mov	r4, r0
.LBB131_79:                             // =>This Inner Loop Header: Depth=1
add	r3, 4
	div	r5, 4
	mov	r5, [r5]
add	r2, 4
	div	r1, 4
add	r0, -4
	mov	r6, r4
add	r6, 2147483644
	mov	[r1], r5
	mov	r5, r3
	mov	r1, r2
	mov	r4, r0
	jg	r6, -2147483645, .LBB131_79
.LBB131_83:                             // %.loopexit11.i
	mov	r1, r3
	jz	r0, .LBB131_37
.LBB131_84:                             // %.preheader232
	mov	r3, r1
	mov	r4, r2
.LBB131_85:                             // =>This Inner Loop Header: Depth=1
add	r0, -1
add	r3, 1
	mov	r5, r1
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r1
	rem	r6, 4
	div	r6, 2
	div	r1, 4
	mov	r1, [r1]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r1, r6
	rem	r1, 256
add	r4, 1
	mov	r5, r2
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r2
	rem	r6, 4
	div	r6, 2
	div	r2, 4
	mov	r7, [r2]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	rem	r1, 256
	mov	r5, r7
	div	r5, r6
	rem	r5, 256
	sub	r1, r5
	mul	r1, r6
	add	r1, r7
	mov	[r2], r1
	mov	r1, r3
	mov	r2, r4
	jnz	r0, .LBB131_85
.LBB131_37:                             // %memmove.exit
	ret
// -- End function
// -- Begin function strlen
strlen:                                 // @strlen
// %bb.0:
	mov	r2, r0
	rem	r2, 4
	mov	r1, r0
	jz	r2, .LBB132_6
// %bb.1:
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	div	r2, 2
	mov	r3, r0
	div	r3, 4
	mov	r3, [r3]
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	div	r3, r2
	rem	r3, 256
	jz	r3, .LBB132_2
// %bb.3:                               // %.preheader1.preheader
	mov	r1, r0
add	r1, 1
	mov	rax, r0
.LBB132_5:                              // %.preheader1
                                        // =>This Inner Loop Header: Depth=1
add	rax, 1
	mov	r2, rax
	rem	r2, 4
	jz	r2, .LBB132_6
// %bb.4:                               //   in Loop: Header=BB132_5 Depth=1
	mov	r2, r1
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r1
	rem	r3, 4
	div	r3, 2
	mov	r4, r1
	div	r4, 4
	mov	r4, [r4]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	div	r4, r3
	rem	r4, 256
add	r1, 1
	jnz	r4, .LBB132_5
	jmp	.LBB132_10
.LBB132_6:                              // %.loopexit.preheader
	mov	r2, r1
add	r2, -1
.LBB132_7:                              // %.loopexit
                                        // =>This Inner Loop Header: Depth=1
	mov	r3, r1
	div	r3, 4
	mov	r3, [r3]
	mov	rax, r2
	mov	r4, r3
	rem	r4, 256
	mov	r5, r3
	div	r5, 256
	rem	r5, 256
	mov	r6, r3
	div	r6, 65536
	rem	r6, 256
	div	r3, 16777216
	rem	r3, 256
	mul	r3, r4
	mul	r3, r5
	mul	r3, r6
add	r1, 4
add	r2, 4
	jnz	r3, .LBB132_7
// %bb.8:                               // %.preheader.preheader
	mov	r2, -4
.LBB132_9:                              // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r3, r1
	add	r3, r2
	mov	r4, r3
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r3
	rem	r5, 4
	div	r5, 2
	div	r3, 4
	mov	r3, [r3]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	r3, r5
	rem	r3, 256
add	rax, 1
add	r2, 1
	jnz	r3, .LBB132_9
.LBB132_10:                             // %.loopexit2
	sub	rax, r0
	ret
.LBB132_2:
	mov	rax, r0
	sub	rax, r0
	ret
// -- End function
// -- Begin function memcpy
memcpy:                                 // @memcpy
// %bb.0:
	mov	r3, r2
add	r3, -2147483648
	mov	rax, r0
	jge	r3, -2147483632, .LBB133_2
// %bb.1:
	mov	r0, rax
	jnz	r2, .LBB133_18
	jmp	.LBB133_20
.LBB133_2:
	mov	r4, rax
	rem	r4, 4
	mov	r3, 8
	sub	r3, r4
	mov	r0, 0
	mov	r6, r1
.LBB133_3:                              // =>This Inner Loop Header: Depth=1
	mov	r5, r1
	add	r5, r0
	mov	r7, rax
	add	r7, r0
	mov	t0, r5
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r5
	rem	t1, 4
	div	t1, 2
	div	r5, 4
	mov	r5, [r5]
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	div	r5, t1
	rem	r5, 256
	mov	t0, r7
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r7
	rem	t1, 4
	div	t1, 2
	div	r7, 4
	mov	t2, [r7]
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	rem	r5, 256
	mov	t0, t2
	div	t0, t1
	rem	t0, 256
	sub	r5, t0
	mul	r5, t1
	add	r5, t2
	mov	[r7], r5
add	r0, 1
add	r6, 1
	jne	r3, r0, .LBB133_3
// %bb.4:
	mov	r3, r1
	add	r3, r0
	add	r2, r4
	mov	r4, r3
	rem	r4, 4
add	r2, -8
	jz	r4, .LBB133_5
// %bb.13:
	mov	r5, 8
	sub	r5, r4
	rem	r6, 4
	sub	r1, r6
	mul	r4, 8
	mov	r6, r1
	add	r6, r0
	div	r6, 4
	mov	t0, [r6]
	mov	r7, r1
add	r7, 4
	mov	r6, 0
	mov	t1, r4
	div	t1, 4
	rem	t1, 2
	mul	t1, 15
add	t1, 1
	mov	t2, r4
	div	t2, 2
	rem	t2, 2
	mul	t2, 3
add	t2, 1
	mul	t2, t1
	mov	t3, r4
	div	t3, 8
	rem	t3, 2
	mul	t3, 255
add	t3, 1
	mul	t3, t2
	mov	t1, r4
	div	t1, 16
	rem	t1, 2
	mul	t1, 65535
add	t1, 1
	mul	t1, t3
	mov	t2, -2147483648
	div	t2, t1
	rem	r4, 2
add	r4, 1
	div	t2, r4
add	r5, -2147483648
.LBB133_14:                             // =>This Inner Loop Header: Depth=1
	mov	t3, r2
	mov	t4, rax
	mov	t5, r0
	add	t5, r6
	add	t5, r7
	div	t5, 4
	mov	t5, [t5]
	add	t4, r6
	add	t4, r0
	mov	t6, t0
	div	t6, 1073741824
	div	t6, 2
	mov	t7, t5
	sub	t7, t6
	mul	t7, t2
	mul	t7, 2
	div	t0, t1
	div	t0, r4
	sub	t0, t7
	div	t4, 4
	mov	[t4], t0
add	r2, -4
add	t3, 2147483644
add	r6, 4
	mov	t0, t5
	jge	t3, r5, .LBB133_14
// %bb.15:
	mov	r4, r3
	div	r4, 4
	mul	r4, 4
	sub	r3, r4
	add	r3, r6
	add	r3, r1
	add	r3, r0
	add	r0, rax
	add	r0, r6
	mov	r1, r3
	jmp	.LBB133_18
.LBB133_5:
	mov	r4, r2
add	r4, -2147483648
	jl	r4, -2147483632, .LBB133_6
// %bb.11:                              // %.preheader.preheader
	mov	r4, rax
	add	r4, r0
	add	r1, r0
	mov	r0, 0
.LBB133_12:                             // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r3, r1
	add	r3, r0
	mov	r5, r4
	add	r5, r0
	mov	r6, r3
	div	r6, 4
	mov	r6, [r6]
	mov	r7, r5
	div	r7, 4
	mov	t0, r3
add	t0, 4
	div	t0, 4
	mov	t0, [t0]
	mov	[r7], r6
	mov	r6, r2
	mov	r7, r5
add	r7, 4
	div	r7, 4
	mov	[r7], t0
	mov	r7, r3
add	r7, 8
	div	r7, 4
	mov	r7, [r7]
	mov	t0, r5
add	t0, 8
	div	t0, 4
add	r3, 12
	div	r3, 4
	mov	r3, [r3]
	mov	[t0], r7
add	r5, 12
	div	r5, 4
	mov	[r5], r3
add	r2, -16
add	r6, 2147483632
add	r0, 16
	jg	r6, -2147483633, .LBB133_12
// %bb.7:
	add	r4, r0
	add	r1, r0
	jl	r2, 4, .LBB133_16
// %bb.8:
	mov	r3, r1
	mov	r0, r4
	jmp	.LBB133_9
.LBB133_6:
	add	r0, rax
	mov	r4, r0
	mov	r1, r3
.LBB133_9:                              // %.preheader59
	mov	r5, r2
.LBB133_10:                             // =>This Inner Loop Header: Depth=1
add	r1, 4
	div	r3, 4
	mov	r3, [r3]
add	r0, 4
	div	r4, 4
add	r2, -4
	mov	r6, r5
add	r6, 2147483644
	mov	[r4], r3
	mov	r5, r2
	mov	r4, r0
	mov	r3, r1
	jg	r6, -2147483645, .LBB133_10
// %bb.17:                              // %.loopexit8
	jz	r2, .LBB133_20
.LBB133_18:                             // %.preheader56
	mov	r3, r1
	mov	r4, r0
.LBB133_19:                             // =>This Inner Loop Header: Depth=1
add	r2, -1
add	r3, 1
	mov	r5, r1
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r1
	rem	r6, 4
	div	r6, 2
	div	r1, 4
	mov	r1, [r1]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r1, r6
	rem	r1, 256
add	r4, 1
	mov	r5, r0
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r0
	rem	r6, 4
	div	r6, 2
	div	r0, 4
	mov	r7, [r0]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	rem	r1, 256
	mov	r5, r7
	div	r5, r6
	rem	r5, 256
	sub	r1, r5
	mul	r1, r6
	add	r1, r7
	mov	[r0], r1
	mov	r0, r4
	mov	r1, r3
	jnz	r2, .LBB133_19
.LBB133_20:                             // %.loopexit
	ret
.LBB133_16:
	mov	r0, r4
	jnz	r2, .LBB133_18
	jmp	.LBB133_20
// -- End function
// -- Begin function gcvt
gcvt:                                   // @gcvt
// %bb.0:
	mov	rax, r3
	jz	r3, .LBB134_3
// %bb.1:
	jle	r2, 0, .LBB134_2
// %bb.4:
sub	rsp, 266
	mov	[rsp+265], x0                   // 4-byte Spill
	mov	[rsp+264], x1                   // 4-byte Spill
	mov	[rsp+6], rax                    // 4-byte Spill
	mov	x1, r2
add	x1, -2147483648
	mov	r4, r2
	inline execute if score x1 vm_regs matches ..-2147483536 run scoreboard players set r4 vm_regs 112
	mov	r3, r4
add	r3, -2147483648
	inline execute if score r3 vm_regs matches -2146435472.. run scoreboard players set r4 vm_regs 1048176
	mov	[rsp+5], r4                     // 4-byte Spill
add	r4, 400
	mov	r3, rsp
	mul	r3, 4
add	r3, 32
	mov	[rsp+2], r0                     // 4-byte Spill
	mov	[rsp+3], r2                     // 4-byte Spill
	jl	r2, 625, .LBB134_7
// %bb.5:
	mov	[rsp+1], x1                     // 4-byte Spill
	mov	r0, r4
	mov	x0, r1
	mov	x1, r4
	call	malloc
	mov	r4, x1
	mov	r0, [rsp+2]                     // 4-byte Reload
	mov	x1, [rsp+1]                     // 4-byte Reload
	mov	r1, x0
	mov	r2, [rsp+3]                     // 4-byte Reload
	mov	r3, rax
	jz	rax, .LBB134_6
.LBB134_7:
	mov	[rsp+4], r3                     // 4-byte Spill
add	r2, -1
	mov	[rsp], r1                       // 4-byte Spill
	mov	x0, r4
	call	d2exp_buffered_n
	mov	r1, x0
	mov	r0, [rsp+4]                     // 4-byte Reload
	mov	r3, rax
add	r3, -2147483648
	mov	r2, [rsp+5]                     // 4-byte Reload
add	r2, 399
add	r1, -2147483648
	mov	r5, r2
	inline execute if score r3 vm_regs < r1 vm_regs run scoreboard players operation r5 vm_regs = rax vm_regs
	add	r5, r0
	mov	r3, r5
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r5
	rem	r4, 4
	div	r4, 2
	div	r5, 4
	mov	r6, [r5]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	mov	r3, 0
	mov	r7, r6
	div	r7, r4
	rem	r7, 256
	sub	r3, r7
	mul	r3, r4
	add	r3, r6
	mov	r4, r0
	rem	r4, 4
	mov	[r5], r3
	jz	r4, .LBB134_9
// %bb.8:
	mov	r5, r0
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r4
	div	r6, 2
	mov	r3, r0
	div	r3, 4
	mov	r3, [r3]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r3, r6
	rem	r3, 256
	mov	rax, [rsp+6]                    // 4-byte Reload
	jmp	.LBB134_10
.LBB134_2:
	mov	r0, rax
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r1, rax
	rem	r1, 4
	div	r1, 2
	mov	r2, rax
	div	r2, 4
	mov	r3, [r2]
	mul	r1, 65535
add	r1, 1
	mul	r1, r0
	mov	r0, 0
	mov	r4, r3
	div	r4, r1
	rem	r4, 256
	sub	r0, r4
	mul	r0, r1
	add	r0, r3
	mov	[r2], r0
.LBB134_3:
	ret
.LBB134_9:
	mov	r3, r0
	div	r3, 4
	mov	r3, [r3]
	mov	rax, [rsp+6]                    // 4-byte Reload
	je	r3, 5136718, .LBB134_28
.LBB134_10:
	mov	r6, r3
	rem	r6, 256
	mov	r5, mcasm_static_93deae9538f4e99f19e285056f4d8f3d
	mul	r5, 4
	jz	r6, .LBB134_11
// %bb.12:                              // %.preheader.i.preheader
	mov	r7, r0
add	r7, 1
	mov	r6, r3
.LBB134_13:                             // %.preheader.i
                                        // =>This Inner Loop Header: Depth=1
	mov	t0, r5
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r5
	rem	t1, 4
	div	t1, 2
	mov	t2, r5
	div	t2, 4
	mov	t2, [t2]
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	div	t2, t1
	rem	t2, 256
	mov	t0, r6
	rem	t0, 256
	jne	t0, t2, .LBB134_16
// %bb.14:                              //   in Loop: Header=BB134_13 Depth=1
	mov	t0, r7
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r7
	rem	t1, 4
	div	t1, 2
	mul	t1, 65535
	mov	r6, r7
	div	r6, 4
	mov	r6, [r6]
add	t1, 1
	mul	t1, t0
add	r5, 1
	div	r6, t1
	rem	r6, 256
add	r7, 1
	jnz	r6, .LBB134_13
// %bb.15:
	mov	r6, 0
.LBB134_16:
	rem	r6, 256
	jmp	.LBB134_17
.LBB134_11:
	mov	r6, 0
.LBB134_17:                             // %strcmp.exit
	mov	r7, r5
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r5
	rem	t0, 4
	div	t0, 2
	div	r5, 4
	mov	r5, [r5]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	div	r5, t0
	rem	r5, 256
	je	r6, r5, .LBB134_28
// %bb.18:
	jnz	r4, .LBB134_20
// %bb.19:
	mov	r3, r0
	div	r3, 4
	mov	r3, [r3]
	je	r3, 7233902, .LBB134_28
.LBB134_20:
	mov	r6, r3
	rem	r6, 256
	mov	r5, mcasm_static_cb96c0247a102703db6cb1e7a28c82ab
	mul	r5, 4
	jz	r6, .LBB134_21
// %bb.22:                              // %.preheader.i4.preheader
	mov	r7, r0
add	r7, 1
	mov	r6, r3
.LBB134_23:                             // %.preheader.i4
                                        // =>This Inner Loop Header: Depth=1
	mov	t0, r5
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r5
	rem	t1, 4
	div	t1, 2
	mov	t2, r5
	div	t2, 4
	mov	t2, [t2]
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	div	t2, t1
	rem	t2, 256
	mov	t0, r6
	rem	t0, 256
	jne	t0, t2, .LBB134_26
// %bb.24:                              //   in Loop: Header=BB134_23 Depth=1
	mov	t0, r7
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r7
	rem	t1, 4
	div	t1, 2
	mul	t1, 65535
	mov	r6, r7
	div	r6, 4
	mov	r6, [r6]
add	t1, 1
	mul	t1, t0
add	r5, 1
	div	r6, t1
	rem	r6, 256
add	r7, 1
	jnz	r6, .LBB134_23
// %bb.25:
	mov	r6, 0
.LBB134_26:
	rem	r6, 256
	jmp	.LBB134_27
.LBB134_6:
	mov	x0, [rsp+6]                     // 4-byte Reload
	mov	r3, x0
	call	gcvt_fast
	mov	rax, x0
.LBB134_90:
	mov	x1, [rsp+264]                   // 4-byte Reload
	mov	x0, [rsp+265]                   // 4-byte Reload
add	rsp, 266
	ret
.LBB134_21:
	mov	r6, 0
.LBB134_27:                             // %strcmp.exit6
	mov	r7, r5
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r5
	rem	t0, 4
	div	t0, 2
	div	r5, 4
	mov	r5, [r5]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	div	r5, t0
	rem	r5, 256
	jne	r6, r5, .LBB134_31
.LBB134_28:                             // %strcmp.exit.thread
	mov	r2, rax
add	r2, 1
	mov	r1, rax
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r3, rax
	rem	r3, 4
	div	r3, 2
	mov	r4, rax
	div	r4, 4
	mov	r5, [r4]
	mul	r3, 65535
add	r3, 1
	mul	r3, r1
	mov	r1, 110
	mov	r6, r5
	div	r6, r3
	rem	r6, 256
	mov	r7, 110
	sub	r7, r6
	mul	r7, r3
	add	r7, r5
	mov	[r4], r7
	mov	r3, rax
add	r3, 2
	mov	r4, r2
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r2
	rem	r5, 4
	div	r5, 2
	div	r2, 4
	mov	r6, [r2]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	mov	r4, 97
	mov	r7, r6
	div	r7, r5
	rem	r7, 256
	sub	r4, r7
	mul	r4, r5
	add	r4, r6
	mov	[r2], r4
	mov	r2, rax
add	r2, 3
	mov	r4, r3
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r3
	rem	r5, 4
	div	r3, 4
	mov	r6, [r3]
	div	r5, 2
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	mov	r4, r6
	div	r4, r5
	rem	r4, 256
	sub	r1, r4
	mul	r1, r5
	add	r1, r6
	mov	[r3], r1
.LBB134_29:                             // %strcmp.exit.thread
	mov	r1, r2
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r3, r2
	rem	r3, 4
	div	r3, 2
	div	r2, 4
	mov	r4, [r2]
	mul	r3, 65535
add	r3, 1
	mul	r3, r1
	mov	r1, 0
	mov	r5, r4
	div	r5, r3
	rem	r5, 256
	sub	r1, r5
	mul	r1, r3
	add	r1, r4
	mov	[r2], r1
	jl	x1, -2147483023, .LBB134_90
.LBB134_30:
	call	free
	mov	rax, [rsp+6]                    // 4-byte Reload
	mov	x1, [rsp+264]                   // 4-byte Reload
	mov	x0, [rsp+265]                   // 4-byte Reload
add	rsp, 266
	ret
.LBB134_31:
	mov	r5, mcasm_static_0e83ea6e7463f7354131626eccf9b7c4
	mul	r5, 4
	jz	r4, .LBB134_33
// %bb.32:
	mov	r6, r3
	mov	r7, r0
	jmp	.LBB134_37
.LBB134_33:
	mov	r3, r0
	div	r3, 4
	mov	r3, [r3]
	mov	r6, r3
	mov	r7, r0
	jne	r3, 1768320585, .LBB134_37
// %bb.34:                              // %.preheader5.i8.preheader
	mov	r5, mcasm_static_0e83ea6e7463f7354131626eccf9b7c4
	mul	r5, 4
	mov	r6, 1768320585
	mov	r7, r0
.LBB134_35:                             // %.preheader5.i8
                                        // =>This Inner Loop Header: Depth=1
	mov	t0, r6
	rem	t0, 256
	mov	t1, r6
	div	t1, 256
	rem	t1, 256
	mov	t2, r6
	div	t2, 65536
	rem	t2, 256
	div	r6, 16777216
	rem	r6, 256
	mul	r6, t0
	mul	r6, t1
	mul	r6, t2
	jz	r6, .LBB134_55
// %bb.36:                              //   in Loop: Header=BB134_35 Depth=1
add	r7, 4
add	r5, 4
	mov	r6, r7
	div	r6, 4
	mov	r6, [r6]
	mov	t0, r5
	div	t0, 4
	mov	t0, [t0]
	je	r6, t0, .LBB134_35
.LBB134_37:
	mov	t0, r6
	rem	t0, 256
	jz	t0, .LBB134_38
// %bb.39:                              // %.preheader.i7.preheader
add	r7, 1
.LBB134_40:                             // %.preheader.i7
                                        // =>This Inner Loop Header: Depth=1
	mov	t0, r5
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r5
	rem	t1, 4
	div	t1, 2
	mov	t2, r5
	div	t2, 4
	mov	t2, [t2]
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	div	t2, t1
	rem	t2, 256
	mov	t0, r6
	rem	t0, 256
	jne	t0, t2, .LBB134_43
// %bb.41:                              //   in Loop: Header=BB134_40 Depth=1
	mov	t0, r7
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r7
	rem	t1, 4
	div	t1, 2
	mul	t1, 65535
	mov	r6, r7
	div	r6, 4
	mov	r6, [r6]
add	t1, 1
	mul	t1, t0
add	r5, 1
	div	r6, t1
	rem	r6, 256
add	r7, 1
	jnz	r6, .LBB134_40
// %bb.42:
	mov	r6, 0
.LBB134_43:
	rem	r6, 256
	jmp	.LBB134_44
.LBB134_38:
	mov	r6, 0
.LBB134_44:                             // %strcmp.exit9
	mov	r7, r5
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r5
	rem	t0, 4
	div	t0, 2
	div	r5, 4
	mov	r5, [r5]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	div	r5, t0
	rem	r5, 256
	je	r6, r5, .LBB134_55
// %bb.45:
	jnz	r4, .LBB134_47
// %bb.46:
	mov	r3, r0
	div	r3, 4
	mov	r3, [r3]
	je	r3, 6712937, .LBB134_55
.LBB134_47:
	mov	r6, r3
	rem	r6, 256
	mov	r5, mcasm_static_c6fec71a3f10f49e8558a2b04f20373f
	mul	r5, 4
	jz	r6, .LBB134_48
// %bb.49:                              // %.preheader.i10.preheader
	mov	r7, r0
add	r7, 1
	mov	r6, r3
.LBB134_50:                             // %.preheader.i10
                                        // =>This Inner Loop Header: Depth=1
	mov	t0, r5
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r5
	rem	t1, 4
	div	t1, 2
	mov	t2, r5
	div	t2, 4
	mov	t2, [t2]
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	div	t2, t1
	rem	t2, 256
	mov	t0, r6
	rem	t0, 256
	jne	t0, t2, .LBB134_53
// %bb.51:                              //   in Loop: Header=BB134_50 Depth=1
	mov	t0, r7
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r7
	rem	t1, 4
	div	t1, 2
	mul	t1, 65535
	mov	r6, r7
	div	r6, 4
	mov	r6, [r6]
add	t1, 1
	mul	t1, t0
add	r5, 1
	div	r6, t1
	rem	r6, 256
add	r7, 1
	jnz	r6, .LBB134_50
// %bb.52:
	mov	r6, 0
.LBB134_53:
	rem	r6, 256
	jmp	.LBB134_54
.LBB134_48:
	mov	r6, 0
.LBB134_54:                             // %strcmp.exit12
	mov	r7, r5
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r5
	rem	t0, 4
	div	t0, 2
	div	r5, 4
	mov	r5, [r5]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	div	r5, t0
	rem	r5, 256
	jne	r6, r5, .LBB134_56
.LBB134_55:                             // %strcmp.exit9.thread
	mov	r1, rax
add	r1, 1
	mov	r2, rax
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, rax
	rem	r3, 4
	div	r3, 2
	mov	r4, rax
	div	r4, 4
	mov	r5, [r4]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	mov	r2, 105
	mov	r6, r5
	div	r6, r3
	rem	r6, 256
	sub	r2, r6
	mul	r2, r3
	add	r2, r5
	mov	[r4], r2
	mov	r2, rax
add	r2, 2
	mov	r3, r1
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r1
	rem	r4, 4
	div	r4, 2
	div	r1, 4
	mov	r5, [r1]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	mov	r3, 110
	mov	r6, r5
	div	r6, r4
	rem	r6, 256
	sub	r3, r6
	mul	r3, r4
	add	r3, r5
	mov	[r1], r3
	mov	r1, rax
add	r1, 3
	mov	r3, r2
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r2
	rem	r4, 4
	div	r4, 2
	div	r2, 4
	mov	r5, [r2]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	mov	r3, 102
	mov	r6, r5
	div	r6, r4
	rem	r6, 256
	sub	r3, r6
	mul	r3, r4
	add	r3, r5
	mov	[r2], r3
	mov	r2, r1
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r1
	rem	r3, 4
	div	r3, 2
	div	r1, 4
	mov	r4, [r1]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	mov	r2, 0
	mov	r5, r4
	div	r5, r3
	rem	r5, 256
	sub	r2, r5
	mul	r2, r3
	add	r2, r4
	mov	[r1], r2
	jl	x1, -2147483023, .LBB134_90
	jmp	.LBB134_30
.LBB134_56:
	mov	r5, mcasm_static_025a8d3a0764d59154b3a66b1c88eec5
	mul	r5, 4
	jz	r4, .LBB134_58
// %bb.57:
	mov	r6, r3
	mov	r7, r0
	jmp	.LBB134_62
.LBB134_58:
	mov	r3, r0
	div	r3, 4
	mov	r3, [r3]
	mov	r6, r3
	mov	r7, r0
	jne	r3, 1718503725, .LBB134_62
// %bb.59:                              // %.preheader5.i15.preheader
	mov	r5, mcasm_static_025a8d3a0764d59154b3a66b1c88eec5
	mul	r5, 4
	mov	r6, 1718503725
	mov	r7, r0
.LBB134_60:                             // %.preheader5.i15
                                        // =>This Inner Loop Header: Depth=1
	mov	t0, r6
	rem	t0, 256
	mov	t1, r6
	div	t1, 256
	rem	t1, 256
	mov	t2, r6
	div	t2, 65536
	rem	t2, 256
	div	r6, 16777216
	rem	r6, 256
	mul	r6, t0
	mul	r6, t1
	mul	r6, t2
	jz	r6, .LBB134_84
// %bb.61:                              //   in Loop: Header=BB134_60 Depth=1
add	r7, 4
add	r5, 4
	mov	r6, r7
	div	r6, 4
	mov	r6, [r6]
	mov	t0, r5
	div	t0, 4
	mov	t0, [t0]
	je	r6, t0, .LBB134_60
.LBB134_62:
	mov	t0, r6
	rem	t0, 256
	jz	t0, .LBB134_63
// %bb.64:                              // %.preheader.i14.preheader
add	r7, 1
.LBB134_65:                             // %.preheader.i14
                                        // =>This Inner Loop Header: Depth=1
	mov	t0, r5
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r5
	rem	t1, 4
	div	t1, 2
	mov	t2, r5
	div	t2, 4
	mov	t2, [t2]
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	div	t2, t1
	rem	t2, 256
	mov	t0, r6
	rem	t0, 256
	jne	t0, t2, .LBB134_68
// %bb.66:                              //   in Loop: Header=BB134_65 Depth=1
	mov	t0, r7
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r7
	rem	t1, 4
	div	t1, 2
	mul	t1, 65535
	mov	r6, r7
	div	r6, 4
	mov	r6, [r6]
add	t1, 1
	mul	t1, t0
add	r5, 1
	div	r6, t1
	rem	r6, 256
add	r7, 1
	jnz	r6, .LBB134_65
// %bb.67:
	mov	r6, 0
.LBB134_68:
	rem	r6, 256
	jmp	.LBB134_69
.LBB134_63:
	mov	r6, 0
.LBB134_69:                             // %strcmp.exit16
	mov	r7, r5
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r5
	rem	t0, 4
	div	t0, 2
	div	r5, 4
	mov	r5, [r5]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	div	r5, t0
	rem	r5, 256
	je	r6, r5, .LBB134_84
// %bb.70:
	mov	r5, mcasm_static_22d0eced4927232e3a4749c1268db5d6
	mul	r5, 4
	jz	r4, .LBB134_72
// %bb.71:
	mov	r4, r0
	jmp	.LBB134_76
.LBB134_72:
	mov	r3, r0
	div	r3, 4
	mov	r3, [r3]
	mov	r4, r0
	jne	r3, 1718511917, .LBB134_76
// %bb.73:                              // %.preheader5.i18.preheader
	mov	r5, mcasm_static_22d0eced4927232e3a4749c1268db5d6
	mul	r5, 4
	mov	r3, 1718511917
	mov	r4, r0
.LBB134_74:                             // %.preheader5.i18
                                        // =>This Inner Loop Header: Depth=1
	mov	r6, r3
	rem	r6, 256
	mov	r7, r3
	div	r7, 256
	rem	r7, 256
	mov	t0, r3
	div	t0, 65536
	rem	t0, 256
	div	r3, 16777216
	rem	r3, 256
	mul	r3, r6
	mul	r3, r7
	mul	r3, t0
	jz	r3, .LBB134_84
// %bb.75:                              //   in Loop: Header=BB134_74 Depth=1
add	r4, 4
add	r5, 4
	mov	r3, r4
	div	r3, 4
	mov	r3, [r3]
	mov	r6, r5
	div	r6, 4
	mov	r6, [r6]
	je	r3, r6, .LBB134_74
.LBB134_76:
	mov	r6, r3
	rem	r6, 256
	jz	r6, .LBB134_77
// %bb.78:                              // %.preheader.i17.preheader
add	r4, 1
.LBB134_79:                             // %.preheader.i17
                                        // =>This Inner Loop Header: Depth=1
	mov	r6, r5
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r5
	rem	r7, 4
	div	r7, 2
	mov	t0, r5
	div	t0, 4
	mov	t0, [t0]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	div	t0, r7
	rem	t0, 256
	mov	r6, r3
	rem	r6, 256
	jne	r6, t0, .LBB134_82
// %bb.80:                              //   in Loop: Header=BB134_79 Depth=1
	mov	r6, r4
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r4
	rem	r7, 4
	div	r7, 2
	mul	r7, 65535
	mov	r3, r4
	div	r3, 4
	mov	r3, [r3]
add	r7, 1
	mul	r7, r6
add	r5, 1
	div	r3, r7
	rem	r3, 256
add	r4, 1
	jnz	r3, .LBB134_79
// %bb.81:
	mov	r3, 0
.LBB134_82:
	rem	r3, 256
	jmp	.LBB134_83
.LBB134_77:
	mov	r3, 0
.LBB134_83:                             // %strcmp.exit19
	mov	r4, r5
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r6, r5
	rem	r6, 4
	div	r6, 2
	div	r5, 4
	mov	r5, [r5]
	mul	r6, 65535
add	r6, 1
	mul	r6, r4
	div	r5, r6
	rem	r5, 256
	jne	r3, r5, .LBB134_85
.LBB134_84:                             // %strcmp.exit16.thread
	mov	r1, rax
add	r1, 1
	mov	r2, rax
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, rax
	rem	r3, 4
	div	r3, 2
	mov	r4, rax
	div	r4, 4
	mov	r5, [r4]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	mov	r2, 45
	mov	r6, r5
	div	r6, r3
	rem	r6, 256
	sub	r2, r6
	mul	r2, r3
	add	r2, r5
	mov	[r4], r2
	mov	r2, rax
add	r2, 2
	mov	r3, r1
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r1
	rem	r4, 4
	div	r4, 2
	div	r1, 4
	mov	r5, [r1]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	mov	r3, 105
	mov	r6, r5
	div	r6, r4
	rem	r6, 256
	sub	r3, r6
	mul	r3, r4
	add	r3, r5
	mov	[r1], r3
	mov	r1, rax
add	r1, 3
	mov	r3, r2
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r2
	rem	r4, 4
	div	r4, 2
	div	r2, 4
	mov	r5, [r2]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	mov	r3, 110
	mov	r6, r5
	div	r6, r4
	rem	r6, 256
	sub	r3, r6
	mul	r3, r4
	add	r3, r5
	mov	[r2], r3
	mov	r2, rax
add	r2, 4
	mov	r3, r1
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r1
	rem	r4, 4
	div	r4, 2
	div	r1, 4
	mov	r5, [r1]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	mov	r3, 102
	mov	r6, r5
	div	r6, r4
	rem	r6, 256
	sub	r3, r6
	mul	r3, r4
	add	r3, r5
	mov	[r1], r3
	jmp	.LBB134_29
.LBB134_85:
	mov	x0, r1
	mov	[rsp+5], r2                     // 4-byte Spill
	mov	[rsp+1], x1                     // 4-byte Spill
	mov	r1, rsp
	mul	r1, 4
add	r1, 28
	mov	t2, r0
	call	parse_exp10
	mov	r2, [rsp+3]                     // 4-byte Reload
	jnz	rax, .LBB134_89
// %bb.86:
	mov	r0, [rsp+7]
	jl	r0, -4, .LBB134_89
// %bb.87:
	jge	r0, r2, .LBB134_89
// %bb.88:
	sub	r2, r0
add	r2, -1
	inline execute if score r2 vm_regs matches ..0 run scoreboard players set r2 vm_regs 0
	mov	r0, [rsp+2]                     // 4-byte Reload
	mov	r1, [rsp]                       // 4-byte Reload
	mov	r3, t2
	call	d2fixed_buffered_n
	mov	r0, [rsp+4]                     // 4-byte Reload
	mov	r1, rax
add	r1, -2147483648
	mov	r2, [rsp+5]                     // 4-byte Reload
	inline execute if score r1 vm_regs < x0 vm_regs run scoreboard players operation r2 vm_regs = rax vm_regs
	mov	t2, r0
	add	r2, r0
	mov	r0, r2
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r1, r2
	rem	r1, 4
	div	r1, 2
	div	r2, 4
	mov	r3, [r2]
	mul	r1, 65535
add	r1, 1
	mul	r1, r0
	mov	r0, 0
	mov	r4, r3
	div	r4, r1
	rem	r4, 256
	sub	r0, r4
	mul	r0, r1
	add	r0, r3
	mov	[r2], r0
.LBB134_89:
	mov	r0, t2
	call	trim_trailing_zeros_g
	mov	r0, [rsp+4]                     // 4-byte Reload
	call	strlen
add	rax, 1
	mov	x1, [rsp+6]                     // 4-byte Reload
	mov	r0, x1
	mov	r1, [rsp+4]                     // 4-byte Reload
	mov	r2, rax
	call	memcpy
	mov	r0, [rsp+4]                     // 4-byte Reload
	mov	rax, x1
	mov	r1, [rsp+1]                     // 4-byte Reload
	jl	r1, -2147483023, .LBB134_90
	jmp	.LBB134_30
// -- End function
// -- Begin function itoa
itoa:                                   // @itoa
// %bb.0:
	mov	r3, r2
add	r3, 2147483611
	mov	rax, r1
	jg	r3, 2147483612, .LBB135_2
// %bb.1:
	mov	r0, rax
	mov	r1, rax
	rem	rax, 2
	mul	rax, 255
add	rax, 1
	rem	r0, 4
	div	r0, 2
	div	r1, 4
	mov	r2, [r1]
	mul	r0, 65535
add	r0, 1
	mul	r0, rax
	mov	rax, 0
	mov	r3, r2
	div	r3, r0
	rem	r3, 256
	mov	r4, 0
	sub	r4, r3
	mul	r4, r0
	add	r4, r2
	mov	[r1], r4
	ret
.LBB135_2:
	jg	r0, -1, .LBB135_7
// %bb.3:
	jne	r2, 10, .LBB135_7
// %bb.4:
	mov	r1, rax
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, rax
	rem	r2, 4
	div	r2, 2
	mov	r3, rax
	div	r3, 4
	mov	r4, [r3]
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	mov	r1, 45
	mov	r5, r4
	div	r5, r2
	rem	r5, 256
	sub	r1, r5
	mul	r1, r2
	add	r1, r4
	mov	[r3], r1
	mov	r2, 0
	sub	r2, r0
	mov	r1, 1
	mov	r0, r2
	jmp	.LBB135_5
.LBB135_7:
	mov	r1, 0
	jne	r2, 10, .LBB135_8
.LBB135_5:
sub	rsp, 4
	mov	r2, rsp
	mul	r2, 4
add	r2, 15
	mov	r3, r2
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r2
	rem	r4, 4
	div	r4, 2
	mov	r5, r2
	div	r5, 4
	mov	r6, [r5]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	mov	r3, 0
	mov	r7, r6
	div	r7, r4
	rem	r7, 256
	sub	r3, r7
	mul	r3, r4
	add	r3, r6
	mov	r4, r0
add	r4, -2147483648
	mov	[r5], r3
	jl	r4, -2147483548, .LBB135_6
// %bb.13:                              // %.preheader.preheader
	mov	r4, mcasm_static_b12181e14d6b3546c8145d9a0ac6b1bb
	mul	r4, 4
.LBB135_14:                             // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r3, r0
	div	r3, 2
	mov	r5, r3
	div	r5, 1073741824
	mul	r5, -2147483648
	sub	r3, r5
	div	r3, 100
	mov	r5, r3
	mul	r5, 2
	mul	r3, 200
	mov	r6, r0
	sub	r6, r3
add	r6, -2147483648
	inline execute store success score r3 vm_regs if score r6 vm_regs matches -2147483548..
	add	r3, r5
	mov	r5, r3
	mul	r5, 2147483548
	add	r5, r0
	mul	r5, 2
	add	r5, r4
	mov	r6, r5
add	r6, 1
	mov	r7, r6
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r6
	rem	t0, 4
	div	t0, 2
	div	r6, 4
	mov	r6, [r6]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	div	r6, t0
	rem	r6, 256
	mov	r7, r2
add	r7, -1
	rem	r6, 256
	mov	t0, r7
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r7
	rem	t1, 4
	div	r7, 4
	mov	t2, [r7]
	div	t1, 2
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	mov	t0, t2
	div	t0, t1
	rem	t0, 256
	sub	r6, t0
	mul	r6, t1
	add	r6, t2
	mov	[r7], r6
	mov	r6, r5
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r5
	rem	r7, 4
	div	r7, 2
	div	r5, 4
	mov	r5, [r5]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	div	r5, r7
	rem	r5, 256
add	r2, -2
	rem	r5, 256
	mov	r6, r2
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r2
	rem	r7, 4
	mov	t0, r2
	div	t0, 4
	mov	t1, [t0]
	div	r7, 2
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	mov	r6, t1
	div	r6, r7
	rem	r6, 256
	sub	r5, r6
	mul	r5, r7
	add	r5, t1
	mov	r6, r0
add	r6, -2147483648
	mov	[t0], r5
	mov	r0, r3
	jg	r6, -2147473649, .LBB135_14
// %bb.15:                              // %.loopexit5
	add	r1, rax
	jg	r3, 9, .LBB135_17
.LBB135_16:
	mov	r0, r3
	div	r0, 16
	rem	r0, 4
	mul	r0, 16
	sub	r3, r0
	mov	r0, r2
add	r0, -1
add	r3, 48
	mov	r4, r0
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r0
	rem	r5, 4
	div	r5, 2
	div	r0, 4
	mov	r6, [r0]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	mov	r4, r3
	rem	r4, 256
	mov	r7, r6
	div	r7, r5
	rem	r7, 256
	sub	r4, r7
	mul	r4, r5
	add	r4, r6
	mov	[r0], r4
	mov	r4, -1
	mov	r0, r3
	jmp	.LBB135_18
.LBB135_6:
	mov	r3, r0
	add	r1, rax
	jle	r3, 9, .LBB135_16
.LBB135_17:
	mov	r4, r3
	mul	r4, 2
	mov	r0, mcasm_static_b12181e14d6b3546c8145d9a0ac6b1bb
	mul	r0, 4
	add	r0, r4
	mov	r4, r2
	mov	r5, r0
add	r5, 1
add	r4, -1
	mov	r6, r5
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r5
	rem	r7, 4
	div	r7, 2
	div	r5, 4
	mov	r5, [r5]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	div	r5, r7
	rem	r5, 256
	rem	r5, 256
	mov	r6, r4
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r4
	rem	r7, 4
	div	r4, 4
	mov	t0, [r4]
	div	r7, 2
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	mov	r6, t0
	div	r6, r7
	rem	r6, 256
	sub	r5, r6
	mul	r5, r7
	add	r5, t0
	mov	[r4], r5
	mov	r4, r0
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r0
	rem	r5, 4
	div	r5, 2
	div	r0, 4
	mov	r0, [r0]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	r0, r5
	rem	r0, 256
	mov	r4, r2
add	r4, -2
	mov	r5, r0
	rem	r5, 256
	mov	r6, r4
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r4
	rem	r7, 4
	div	r4, 4
	mov	t0, [r4]
	div	r7, 2
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	mov	r6, t0
	div	r6, r7
	rem	r6, 256
	sub	r5, r6
	mul	r5, r7
	add	r5, t0
	mov	[r4], r5
	mov	r4, -2
	mov	r5, 0
	je	r3, 100, .LBB135_20
.LBB135_18:
	add	r4, r2
add	r4, 1
	mov	r5, 0
.LBB135_19:                             // =>This Inner Loop Header: Depth=1
	mov	r2, r1
	add	r2, r5
	mov	r3, r2
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r6, r2
	rem	r6, 4
	div	r6, 2
	div	r2, 4
	mov	r7, [r2]
	mul	r6, 65535
add	r6, 1
	mul	r6, r3
	rem	r0, 256
	mov	r3, r7
	div	r3, r6
	rem	r3, 256
	sub	r0, r3
	mul	r0, r6
	add	r0, r7
	mov	r3, r4
	add	r3, r5
	mov	[r2], r0
	mov	r2, r3
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r6, r3
	rem	r6, 4
	div	r6, 2
	div	r3, 4
	mov	r0, [r3]
	mul	r6, 65535
add	r6, 1
	mul	r6, r2
	div	r0, r6
	rem	r0, 256
add	r5, 1
	jnz	r0, .LBB135_19
.LBB135_20:                             // %.loopexit
	add	r1, r5
	mov	r0, r1
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r2, r1
	rem	r2, 4
	div	r2, 2
	div	r1, 4
	mov	r3, [r1]
	mul	r2, 65535
add	r2, 1
	mul	r2, r0
	mov	r0, 0
	mov	r4, r3
	div	r4, r2
	rem	r4, 256
	sub	r0, r4
	mul	r0, r2
	add	r0, r3
	mov	[r1], r0
add	rsp, 4
.LBB135_21:                             // %.loopexit7
	ret
.LBB135_8:                              // %.preheader8.preheader
	mov	r3, r2
	div	r3, 1073741824
	div	r3, 2
add	r3, 1
	mov	r4, r2
add	r4, -2147483648
	mov	r5, mcasm_static_83861a7f336153e68942076874399e46
	mul	r5, 4
.LBB135_9:                              // %.preheader8
                                        // =>This Inner Loop Header: Depth=1
	mov	r6, r0
	div	r6, 2
	mov	r7, r6
	div	r7, 1073741824
	mul	r7, -2147483648
	sub	r6, r7
	mul	r6, r3
	div	r6, r2
	mul	r6, 2
	mov	r7, r0
	mov	t0, r6
	mul	t0, r2
	sub	r7, t0
add	r7, -2147483648
	inline execute store success score r7 vm_regs if score r7 vm_regs >= r4 vm_regs
	add	r7, r6
	mov	r6, r0
	mov	t0, r7
	mul	t0, r2
	sub	r6, t0
	add	r6, r5
	mov	t0, r0
	mov	r0, r7
	mov	r7, r6
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t1, r6
	rem	t1, 4
	div	t1, 2
	div	r6, 4
	mov	r6, [r6]
	mul	t1, 65535
add	t1, 1
	mul	t1, r7
	div	r6, t1
	rem	r6, 256
	mov	r7, rax
	add	r7, r1
add	r1, 1
	rem	r6, 256
	mov	t1, r7
	rem	t1, 2
	mul	t1, 255
add	t1, 1
	mov	t2, r7
	rem	t2, 4
	div	r7, 4
	mov	t3, [r7]
	div	t2, 2
	mul	t2, 65535
add	t2, 1
	mul	t2, t1
	mov	t1, t3
	div	t1, t2
	rem	t1, 256
	sub	r6, t1
	mul	r6, t2
	add	r6, t3
add	t0, -2147483648
	mov	[r7], r6
	jle	r4, t0, .LBB135_9
// %bb.10:
	mov	r2, rax
	add	r2, r1
	mov	r0, r2
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r3, r2
	rem	r3, 4
	div	r3, 2
	div	r2, 4
	mov	r4, [r2]
	mul	r3, 65535
add	r3, 1
	mul	r3, r0
	mov	r0, 0
	mov	r5, r4
	div	r5, r3
	rem	r5, 256
	mov	r6, 0
	sub	r6, r5
	mul	r6, r3
	add	r6, r4
	mov	[r2], r6
	je	r1, 1, .LBB135_21
// %bb.11:                              // %.preheader6.preheader
add	r1, -1
.LBB135_12:                             // %.preheader6
                                        // =>This Inner Loop Header: Depth=1
	mov	r3, rax
	add	r3, r0
	mov	r4, r3
	div	r4, 4
	mov	r2, [r4]
	mov	r5, r3
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	rem	r3, 4
	div	r3, 2
	mul	r3, 65535
add	r3, 1
	mov	r6, rax
	add	r6, r1
	mul	r3, r5
	mov	r5, r6
	div	r5, 4
	mov	r7, [r5]
	mov	t0, r6
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	rem	r6, 4
	div	r6, 2
	mul	r6, 65535
add	r6, 1
	mov	t1, [r4]
	mul	r6, t0
	div	r7, r6
	rem	r7, 256
	rem	r7, 256
	mov	t0, t1
	div	t0, r3
	rem	t0, 256
	sub	r7, t0
	mul	r7, r3
	add	r7, t1
	mov	[r4], r7
	mov	r4, [r5]
	div	r2, r3
	rem	r2, 256
	rem	r2, 256
	mov	r3, r4
	div	r3, r6
	rem	r3, 256
	sub	r2, r3
	mul	r2, r6
	add	r2, r4
add	r0, 1
add	r1, -1
	mov	[r5], r2
	jl	r0, r1, .LBB135_12
	jmp	.LBB135_21
// -- End function
// -- Begin function labs
labs:                                   // @labs
// %bb.0:
	jl	r0, 0, .LBB136_1
// %bb.2:                               // %._crit_edge
	mov	rax, r0
	ret
.LBB136_1:
	mov	rax, 0
	sub	rax, r0
	ret
// -- End function
// -- Begin function llabs
llabs:                                  // @llabs
// %bb.0:
	mov	t0, 0
	mov	rax, 0
	sub	rax, r0
	inline execute if score r1 vm_regs matches 0.. run scoreboard players operation rax vm_regs = r0 vm_regs
	inline execute store success score r0 vm_regs unless score r0 vm_regs matches 0
	add	r0, r1
	sub	t0, r0
	inline execute if score r1 vm_regs matches 0.. run scoreboard players operation t0 vm_regs = r1 vm_regs
	ret
// -- End function
// -- Begin function realloc
realloc:                                // @realloc
// %bb.0:
	jz	r0, .LBB138_13
// %bb.1:
	jz	r1, .LBB138_14
// %bb.2:
sub	rsp, 6
	mov	[rsp+5], x0                     // 4-byte Spill
	mov	r2, 131072
	mov	r3, [r2]
	je	r3, 1296125004, .LBB138_4
// %bb.3:
	mov	[r2], 1296125004
	mov	r2, 131073
	mov	[r2], 131075
	mov	r2, 131074
	mov	[r2], 0
.LBB138_4:
	mov	r6, r1
add	r6, -2147483648
	mov	r2, 0
	jg	r6, -2114453516, .LBB138_12
// %bb.5:
	mov	r3, r1
add	r3, 3
	div	r3, 4
	rem	r3, 1073741824
add	r3, 2
	div	r3, 2
	rem	r3, 16777216
	mul	r3, 2
	jz	r3, .LBB138_12
// %bb.6:
	mov	r2, r0
	div	r2, 4
	rem	r2, 1073741824
	mov	r4, r2
add	r4, -1
	mov	r5, r4
	mul	r5, 4
	div	r5, 4
	mov	r7, [r5]
	mov	t0, r3
add	t0, -2147483648
	mov	t1, r7
add	t1, -2147483648
	jge	t1, t0, .LBB138_15
// %bb.7:
	mov	r2, 131073
	mov	r2, [r2]
	mov	t1, r7
	add	t1, r4
	mov	t0, r3
	sub	t0, r7
	jne	t1, r2, .LBB138_17
// %bb.8:
	mov	r2, t1
add	r2, 2139095039
	jl	r2, 2139226114, .LBB138_23
// %bb.9:
	mov	r2, 8388608
	sub	r2, t1
	jg	t0, r2, .LBB138_23
// %bb.10:
	add	r4, r3
	mov	r1, 131073
.LBB138_11:
	mov	[r1], r4
	mov	[r5], r3
	mov	r2, r0
	jmp	.LBB138_12
.LBB138_13:
	mov	r0, r1
	call	malloc
	ret
.LBB138_14:
	call	free
	mov	rax, 0
	ret
.LBB138_15:
	sub	r7, r3
	mov	r1, r7
add	r1, -2147483648
	jl	r1, -2147483646, .LBB138_26
// %bb.16:
	add	r4, r3
	mov	[r5], r3
	mul	r4, 4
	div	r4, 4
	add	r2, r3
	mul	r2, 4
	mov	[r4], r7
	mov	x0, r0
	mov	r0, r2
	call	free
	mov	r2, x0
	mov	x0, [rsp+5]                     // 4-byte Reload
add	rsp, 6
	mov	rax, r2
	ret
.LBB138_17:
	mov	r2, 131074
	mov	t2, [r2]
	mov	r2, 0
	jz	t2, .LBB138_21
// %bb.18:
	jge	t2, t1, .LBB138_21
.LBB138_19:                             // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r2, t2
	mul	t2, 4
add	t2, 4
	div	t2, 4
	mov	t2, [t2]
	jz	t2, .LBB138_21
// %bb.20:                              // %.preheader
                                        //   in Loop: Header=BB138_19 Depth=1
	jl	t2, t1, .LBB138_19
.LBB138_21:                             // %.loopexit
	jne	t2, t1, .LBB138_23
// %bb.22:
	mul	t1, 4
	mov	t2, t1
	div	t2, 4
	mov	t2, [t2]
	mov	t4, t0
add	t4, -2147483648
	mov	t3, t2
add	t3, -2147483648
	jge	t3, t4, .LBB138_33
.LBB138_23:
	mov	[rsp+3], r6                     // 4-byte Spill
	mov	[rsp+1], r7                     // 4-byte Spill
	mov	[rsp+4], r0                     // 4-byte Spill
	mov	[rsp+2], r1                     // 4-byte Spill
	mov	r0, r1
	call	malloc
	mov	r2, 0
	jz	rax, .LBB138_12
// %bb.24:
	mov	r2, [rsp+1]                     // 4-byte Reload
	mul	r2, 4
	mov	r3, r2
add	r3, -4
add	r2, 2147483644
	mov	r1, [rsp+2]                     // 4-byte Reload
	mov	r0, [rsp+3]                     // 4-byte Reload
	inline execute if score r2 vm_regs < r0 vm_regs run scoreboard players operation r1 vm_regs = r3 vm_regs
	mov	[rsp], rax                      // 4-byte Spill
	jge	r1, 16, .LBB138_27
// %bb.25:
	mov	r0, [rsp+4]                     // 4-byte Reload
	mov	r2, r0
	mov	r4, rax
	jmp	.LBB138_48
.LBB138_12:
	mov	x0, [rsp+5]                     // 4-byte Reload
add	rsp, 6
	mov	rax, r2
	ret
.LBB138_27:
	mov	r4, rax
	rem	r4, 4
	mov	r3, 8
	sub	r3, r4
	mov	r2, 0
	mov	r0, [rsp+4]                     // 4-byte Reload
	mov	r7, r0
.LBB138_28:                             // =>This Inner Loop Header: Depth=1
	mov	r5, rax
	mov	r6, r0
	add	r6, r2
	add	r5, r2
	mov	t0, r6
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r6
	rem	t1, 4
	div	t1, 2
	div	r6, 4
	mov	r6, [r6]
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	div	r6, t1
	rem	r6, 256
	mov	t0, r5
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r5
	rem	t1, 4
	div	t1, 2
	div	r5, 4
	mov	t2, [r5]
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	rem	r6, 256
	mov	t0, t2
	div	t0, t1
	rem	t0, 256
	sub	r6, t0
	mul	r6, t1
	add	r6, t2
	mov	[r5], r6
add	r2, 1
add	r7, 1
	jne	r3, r2, .LBB138_28
// %bb.29:
	mov	r3, r0
	add	r3, r2
	add	r1, r4
	mov	r4, r3
	rem	r4, 4
add	r1, -8
	jz	r4, .LBB138_36
// %bb.30:
	mov	r6, 8
	sub	r6, r4
	rem	r7, 4
	mov	r5, r0
	sub	r5, r7
	mul	r4, 8
	mov	r7, r5
	add	r7, r2
	div	r7, 4
	mov	t1, [r7]
	mov	t0, r5
add	t0, 4
	mov	r7, 0
	mov	t2, r4
	div	t2, 4
	rem	t2, 2
	mul	t2, 15
add	t2, 1
	mov	t3, r4
	div	t3, 2
	rem	t3, 2
	mul	t3, 3
add	t3, 1
	mul	t3, t2
	mov	t4, r4
	div	t4, 8
	rem	t4, 2
	mul	t4, 255
add	t4, 1
	mul	t4, t3
	mov	t2, r4
	div	t2, 16
	rem	t2, 2
	mul	t2, 65535
add	t2, 1
	mul	t2, t4
	mov	t3, -2147483648
	div	t3, t2
	rem	r4, 2
add	r4, 1
	div	t3, r4
add	r6, -2147483648
.LBB138_31:                             // =>This Inner Loop Header: Depth=1
	mov	t4, r1
	mov	t5, rax
	mov	t6, r2
	add	t6, r7
	add	t6, t0
	div	t6, 4
	mov	t6, [t6]
	add	t5, r7
	add	t5, r2
	mov	t7, t1
	div	t7, 1073741824
	div	t7, 2
	mov	x0, t6
	sub	x0, t7
	mul	x0, t3
	mul	x0, 2
	div	t1, t2
	div	t1, r4
	sub	t1, x0
	div	t5, 4
	mov	[t5], t1
add	r1, -4
add	t4, 2147483644
add	r7, 4
	mov	t1, t6
	jge	t4, r6, .LBB138_31
// %bb.32:
	mov	r4, r3
	div	r4, 4
	mul	r4, 4
	sub	r3, r4
	add	r3, r7
	add	r3, r5
	add	r3, r2
	mov	r4, rax
	add	r4, r2
	add	r4, r7
	mov	r2, r3
	jmp	.LBB138_49
.LBB138_33:
add	t1, 4
	div	t1, 4
	mov	r1, [t1]
	mov	r6, t0
add	r6, -2147483646
	jge	t3, r6, .LBB138_41
// %bb.34:
	add	t2, r7
	mov	[r5], t2
	jz	r2, .LBB138_45
// %bb.35:
	mul	r2, 4
add	r2, 4
	div	r2, 4
	jmp	.LBB138_46
.LBB138_36:
	mov	r5, rax
	jl	r1, 16, .LBB138_42
// %bb.37:                              // %.preheader.i.preheader
	add	r5, r2
	add	r2, r0
	mov	r3, 0
.LBB138_38:                             // %.preheader.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r4, r2
	add	r4, r3
	mov	r6, r5
	mov	r7, r4
	div	r7, 4
	mov	r7, [r7]
	add	r6, r3
	mov	t0, r6
	div	t0, 4
	mov	[t0], r7
	mov	r7, r4
add	r7, 4
	div	r7, 4
	mov	r7, [r7]
	mov	t0, r6
add	t0, 4
	div	t0, 4
	mov	[t0], r7
	mov	r7, r4
add	r7, 8
	div	r7, 4
	mov	r7, [r7]
	mov	t0, r6
add	t0, 8
	div	t0, 4
	mov	[t0], r7
add	r4, 12
	div	r4, 4
	mov	r4, [r4]
	mov	r7, r1
add	r6, 12
	div	r6, 4
	mov	[r6], r4
add	r1, -16
add	r7, 2147483632
add	r3, 16
	jg	r7, -2147483633, .LBB138_38
// %bb.39:
	add	r5, r3
	add	r2, r3
	jle	r1, 3, .LBB138_47
// %bb.40:
	mov	r3, r2
	jmp	.LBB138_43
.LBB138_41:
	add	r4, r3
	mov	r6, r4
	mul	r6, 4
	sub	t2, t0
	mov	r7, r6
	div	r7, 4
	mov	[r7], t2
add	r6, 4
	div	r6, 4
	mov	[r6], r1
	mov	r1, r2
	mul	r1, 4
add	r1, 4
	inline execute if score r2 vm_regs matches 0 run scoreboard players set r1 vm_regs 524296
	div	r1, 4
	jmp	.LBB138_11
.LBB138_42:
	add	r5, r2
	mov	r2, r3
.LBB138_43:                             // %.preheader83
	mov	r6, r1
	mov	r4, r5
.LBB138_44:                             // =>This Inner Loop Header: Depth=1
add	r2, 4
	div	r3, 4
	mov	r3, [r3]
add	r4, 4
	div	r5, 4
add	r1, -4
	mov	r7, r6
add	r7, 2147483644
	mov	[r5], r3
	mov	r6, r1
	mov	r5, r4
	mov	r3, r2
	jg	r7, -2147483645, .LBB138_44
	jmp	.LBB138_48
.LBB138_45:
	mov	r2, 131074
.LBB138_46:
	mov	[r2], r1
.LBB138_26:
	mov	r2, r0
	mov	x0, [rsp+5]                     // 4-byte Reload
add	rsp, 6
	mov	rax, r2
	ret
.LBB138_47:
	mov	r4, r5
.LBB138_48:                             // %.loopexit8.i
	jz	r1, .LBB138_51
.LBB138_49:                             // %.preheader80
	mov	r3, r2
	mov	r5, r4
.LBB138_50:                             // =>This Inner Loop Header: Depth=1
add	r1, -1
add	r3, 1
	mov	r6, r2
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r2
	rem	r7, 4
	div	r7, 2
	div	r2, 4
	mov	r2, [r2]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	div	r2, r7
	rem	r2, 256
add	r5, 1
	mov	r6, r4
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r4
	rem	r7, 4
	div	r7, 2
	div	r4, 4
	mov	t0, [r4]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	rem	r2, 256
	mov	r6, t0
	div	r6, r7
	rem	r6, 256
	sub	r2, r6
	mul	r2, r7
	add	r2, t0
	mov	[r4], r2
	mov	r4, r5
	mov	r2, r3
	jnz	r1, .LBB138_50
.LBB138_51:                             // %memcpy.exit
	call	free
	mov	r2, [rsp]                       // 4-byte Reload
	mov	x0, [rsp+5]                     // 4-byte Reload
add	rsp, 6
	mov	rax, r2
	ret
// -- End function
// -- Begin function calloc
calloc:                                 // @calloc
// %bb.0:
	jz	r0, .LBB139_2
// %bb.1:
	mov	r2, r1
	mov	r3, r0
	div	r3, 65536
	rem	r3, 65536
	rem	r2, 65536
	mov	r4, r3
	mul	r4, r2
	mov	r5, r0
	rem	r5, 65536
	mul	r2, r5
	div	r2, 65536
	rem	r2, 65536
	add	r2, r4
	mov	r4, r2
	div	r4, 65536
	rem	r4, 65536
	rem	r2, 65536
	mov	r6, r1
	div	r6, 65536
	rem	r6, 65536
	mul	r5, r6
	add	r5, r2
	div	r5, 65536
	rem	r5, 65536
	add	r5, r4
	mul	r6, r3
	add	r6, r5
	inline execute store success score r2 vm_regs unless score r6 vm_regs matches 0
	mov	rax, 0
	jnz	r2, .LBB139_20
.LBB139_2:
sub	rsp, 1
	mul	r1, r0
	mov	[rsp], r1                       // 4-byte Spill
	mov	r0, r1
	call	malloc
	jz	rax, .LBB139_3
// %bb.4:
	mov	r0, rax
	mov	r1, rax
	rem	r0, 4
	jz	r0, .LBB139_5
// %bb.6:                               // %.preheader2.preheader
add	r1, 1
	mov	r2, 0
	mov	r0, [rsp]                       // 4-byte Reload
.LBB139_7:                              // %.preheader2
                                        // =>This Inner Loop Header: Depth=1
	je	r0, r2, .LBB139_19
// %bb.8:                               //   in Loop: Header=BB139_7 Depth=1
	mov	r3, rax
	add	r3, r2
	mov	r4, r3
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r3
	rem	r5, 4
	div	r3, 4
	mov	r6, [r3]
	div	r5, 2
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	mov	r4, r6
	div	r4, r5
	rem	r4, 256
	mov	r7, 0
	sub	r7, r4
	mul	r7, r5
	add	r7, r6
	mov	[r3], r7
	mov	r3, r1
	add	r3, r2
	rem	r3, 4
add	r2, 1
	jnz	r3, .LBB139_7
// %bb.9:                               // %.loopexit7.i.loopexit
	mov	r1, rax
	add	r1, r2
	sub	r0, r2
	mov	r2, r0
add	r2, -2147483648
	jge	r2, -2147483644, .LBB139_11
	jmp	.LBB139_16
.LBB139_3:
	mov	rax, 0
	jmp	.LBB139_19
.LBB139_5:
	mov	r0, [rsp]                       // 4-byte Reload
	mov	r2, r0
add	r2, -2147483648
	jl	r2, -2147483644, .LBB139_16
.LBB139_11:
	jl	r2, -2147483632, .LBB139_12
.LBB139_14:                             // %.preheader.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r2, r0
	mov	r3, r1
add	r3, 4
	mov	r4, r1
	div	r4, 4
	mov	[r4], 0
	mov	r4, r1
add	r4, 8
	div	r3, 4
	mov	[r3], 0
	mov	r3, r1
add	r3, 12
	div	r4, 4
	mov	[r4], 0
add	r1, 16
	div	r3, 4
	mov	[r3], 0
add	r2, 2147483632
add	r0, -16
	jg	r2, -2147483633, .LBB139_14
// %bb.15:
	jle	r0, 3, .LBB139_16
.LBB139_12:                             // %.preheader33
	mov	r2, r1
	mov	r3, r0
.LBB139_13:                             // =>This Inner Loop Header: Depth=1
add	r1, 4
	div	r2, 4
add	r0, -4
	mov	r4, r3
add	r4, 2147483644
	mov	[r2], 0
	mov	r2, r1
	mov	r3, r0
	jg	r4, -2147483645, .LBB139_13
.LBB139_16:                             // %.loopexit5.i
	jz	r0, .LBB139_19
// %bb.17:                              // %.preheader.preheader
	mov	r2, r1
.LBB139_18:                             // %.preheader
                                        // =>This Inner Loop Header: Depth=1
add	r0, -1
add	r2, 1
	mov	r3, r1
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r1
	rem	r4, 4
	div	r1, 4
	mov	r5, [r1]
	div	r4, 2
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	mov	r3, r5
	div	r3, r4
	rem	r3, 256
	mov	r6, 0
	sub	r6, r3
	mul	r6, r4
	add	r6, r5
	mov	[r1], r6
	mov	r1, r2
	jnz	r0, .LBB139_18
.LBB139_19:
add	rsp, 1
.LBB139_20:                             // %memset.exit
	ret
// -- End function
// -- Begin function __mcf_ftoa
__mcf_ftoa:                             // @__mcf_ftoa
// %bb.0:
	mov	r3, mcasm_static_eee8aaef53f995c8b502ff98256b4589
	mul	r3, 4
	mov	r2, 9
	jmp	gcvt_fast
// -- End function
// -- Begin function d2fixed_buffered
d2fixed_buffered:                       // @d2fixed_buffered
// %bb.0:
sub	rsp, 1
	mov	[rsp], x0                       // 4-byte Spill
	mov	x0, r3
	call	d2fixed_buffered_n
	add	rax, x0
	mov	r0, rax
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r1, rax
	rem	r1, 4
	div	r1, 2
	div	rax, 4
	mov	r2, [rax]
	mul	r1, 65535
add	r1, 1
	mul	r1, r0
	mov	r0, 0
	mov	r3, r2
	div	r3, r1
	rem	r3, 256
	sub	r0, r3
	mul	r0, r1
	add	r0, r2
	mov	[rax], r0
	mov	x0, [rsp]                       // 4-byte Reload
add	rsp, 1
	ret
// -- End function
// -- Begin function d2fixed
d2fixed:                                // @d2fixed
// %bb.0:
sub	rsp, 4
	mov	[rsp+3], x0                     // 4-byte Spill
	mov	[rsp+2], x1                     // 4-byte Spill
	mov	[rsp+1], x2                     // 4-byte Spill
	mov	[rsp], x3                       // 4-byte Spill
	mov	x0, r0
	mov	r0, 2000
	mov	x1, r2
	mov	x2, r1
	call	malloc
	mov	x3, rax
	mov	r0, x0
	mov	r1, x2
	mov	r2, x1
	mov	r3, rax
	call	d2fixed_buffered_n
	add	rax, x3
	mov	r0, rax
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r1, rax
	rem	r1, 4
	div	r1, 2
	div	rax, 4
	mov	r2, [rax]
	mul	r1, 65535
add	r1, 1
	mul	r1, r0
	mov	r0, 0
	mov	r3, r2
	div	r3, r1
	rem	r3, 256
	sub	r0, r3
	mul	r0, r1
	add	r0, r2
	mov	[rax], r0
	mov	rax, x3
	mov	x3, [rsp]                       // 4-byte Reload
	mov	x2, [rsp+1]                     // 4-byte Reload
	mov	x1, [rsp+2]                     // 4-byte Reload
	mov	x0, [rsp+3]                     // 4-byte Reload
add	rsp, 4
	ret
// -- End function
// -- Begin function d2exp_buffered
d2exp_buffered:                         // @d2exp_buffered
// %bb.0:
sub	rsp, 1
	mov	[rsp], x0                       // 4-byte Spill
	mov	x0, r3
	call	d2exp_buffered_n
	add	rax, x0
	mov	r0, rax
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r1, rax
	rem	r1, 4
	div	r1, 2
	div	rax, 4
	mov	r2, [rax]
	mul	r1, 65535
add	r1, 1
	mul	r1, r0
	mov	r0, 0
	mov	r3, r2
	div	r3, r1
	rem	r3, 256
	sub	r0, r3
	mul	r0, r1
	add	r0, r2
	mov	[rax], r0
	mov	x0, [rsp]                       // 4-byte Reload
add	rsp, 1
	ret
// -- End function
// -- Begin function d2exp
d2exp:                                  // @d2exp
// %bb.0:
sub	rsp, 4
	mov	[rsp+3], x0                     // 4-byte Spill
	mov	[rsp+2], x1                     // 4-byte Spill
	mov	[rsp+1], x2                     // 4-byte Spill
	mov	[rsp], x3                       // 4-byte Spill
	mov	x0, r0
	mov	r0, 2000
	mov	x1, r2
	mov	x2, r1
	call	malloc
	mov	x3, rax
	mov	r0, x0
	mov	r1, x2
	mov	r2, x1
	mov	r3, rax
	call	d2exp_buffered_n
	add	rax, x3
	mov	r0, rax
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r1, rax
	rem	r1, 4
	div	r1, 2
	div	rax, 4
	mov	r2, [rax]
	mul	r1, 65535
add	r1, 1
	mul	r1, r0
	mov	r0, 0
	mov	r3, r2
	div	r3, r1
	rem	r3, 256
	sub	r0, r3
	mul	r0, r1
	add	r0, r2
	mov	[rax], r0
	mov	rax, x3
	mov	x3, [rsp]                       // 4-byte Reload
	mov	x2, [rsp+1]                     // 4-byte Reload
	mov	x1, [rsp+2]                     // 4-byte Reload
	mov	x0, [rsp+3]                     // 4-byte Reload
add	rsp, 4
	ret
// -- End function
// -- Begin function strtoul
strtoul:                                // @strtoul
// %bb.0:
	mov	r3, r2
add	r3, -2147483648
	jg	r3, -2147483612, .LBB145_8
// %bb.1:
	je	r2, 1, .LBB145_8
// %bb.2:                               // %.preheader6.preheader
	mov	r5, r0
.LBB145_3:                              // %.preheader6
                                        // =>This Inner Loop Header: Depth=1
add	r5, 1
	mov	r3, r5
add	r3, -1
	mov	r6, r3
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r3
	rem	r7, 4
	div	r7, 2
	div	r3, 4
	mov	r4, [r3]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	div	r4, r7
	rem	r4, 256
	mov	r3, r4
add	r3, 2147483639
	jl	r3, -2147483643, .LBB145_3
// %bb.4:                               // %.preheader6
                                        //   in Loop: Header=BB145_3 Depth=1
	je	r4, 32, .LBB145_3
// %bb.5:                               // %.preheader6
	je	r4, 43, .LBB145_10
// %bb.6:                               // %.preheader6
	jne	r4, 45, .LBB145_12
// %bb.7:                               // %.loopexit8.loopexit
	mov	r3, 1
	jmp	.LBB145_11
.LBB145_8:
	mov	r2, mcasm_static_65f94e8333e398b8ab4c2eb8b4427db0
	mov	[r2], 22
	mov	rax, 0
	jz	r1, .LBB145_38
// %bb.9:
	div	r1, 4
	mov	[r1], r0
	ret
.LBB145_10:                             // %.loopexit8.loopexit1
	mov	r3, 0
.LBB145_11:                             // %.loopexit8
	mov	r6, r5
add	r6, 1
	mov	r7, r5
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r5
	rem	t0, 4
	div	t0, 2
	div	r5, 4
	mov	r4, [r5]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	div	r4, t0
	rem	r4, 256
	mov	r5, r6
	mov	r6, r4
	rem	r6, 256
	jne	r6, 48, .LBB145_18
.LBB145_14:
	mov	r4, r2
	rem	r4, 16
	mov	r6, r2
	div	r6, 32
	rem	r6, 2
	mul	r6, 32
	add	r6, r4
	jnz	r6, .LBB145_17
// %bb.15:
	mov	r4, r5
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r6, r5
	rem	r6, 4
	div	r6, 2
	mov	r7, r5
	div	r7, 4
	mov	r7, [r7]
	mul	r6, 65535
add	r6, 1
	mul	r6, r4
	div	r7, r6
	rem	r7, 256
	mov	r4, r7
	rem	r4, 32
	div	r7, 64
	mul	r7, 64
	add	r7, r4
	rem	r7, 256
	jne	r7, 88, .LBB145_17
// %bb.16:
	mov	r0, r5
add	r0, 1
	mov	r2, r0
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r6, r0
	rem	r6, 4
	div	r6, 2
	div	r0, 4
	mov	r4, [r0]
	mul	r6, 65535
add	r6, 1
	mul	r6, r2
	div	r4, r6
	rem	r4, 256
	mov	t1, r5
add	t1, 2
	mov	r2, 16
	mov	r0, r5
	jmp	.LBB145_20
.LBB145_12:                             // %.loopexit7.loopexit
	mov	r3, 0
	mov	r6, r4
	rem	r6, 256
	je	r6, 48, .LBB145_14
.LBB145_18:
	inline execute if score r2 vm_regs matches 0 run scoreboard players set r2 vm_regs 10
	jmp	.LBB145_19
.LBB145_17:
	inline execute if score r2 vm_regs matches 0 run scoreboard players set r2 vm_regs 8
	mov	r4, 48
.LBB145_19:
	mov	t1, r5
.LBB145_20:
	rem	r4, 256
	mov	r5, r2
	mov	r6, r4
add	r6, -2147483648
add	r5, -2147483648
	jle	r6, -2147483591, .LBB145_22
// %bb.21:
add	r4, -1
	mov	r6, r4
	div	r6, 32
	rem	r6, 2
	mul	r6, 32
	sub	r4, r6
add	r4, -6
.LBB145_22:
	mov	r6, r4
add	r6, 2147483600
	mov	rax, 0
	jge	r6, r5, .LBB145_32
// %bb.23:                              // %.preheader.preheader
	mov	r0, r2
	div	r0, 1073741824
	div	r0, 2
	mul	r0, 2147483647
add	r0, 2147483647
	div	r0, r2
	mul	r0, 2
	mov	r6, r0
	mul	r6, r2
	mov	r7, r6
	div	r7, 2
	rem	r7, 1073741824
	mul	r7, 2
	add	r7, r7
	sub	r6, r7
add	r6, 2147483647
	inline execute store success score r6 vm_regs if score r6 vm_regs >= r5 vm_regs
	add	r6, r0
	mov	r0, r6
	mul	r0, r2
	mov	r7, -1
	sub	r7, r0
add	r4, -48
add	t1, -1
	mov	t0, r6
add	t0, -2147483648
add	r7, -2147483648
	mov	r0, t1
	jmp	.LBB145_24
.LBB145_31:                             //   in Loop: Header=BB145_24 Depth=1
	mov	r4, t1
add	t1, 2147483600
add	r4, -48
	jge	t1, r5, .LBB145_32
.LBB145_24:                             // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	t1, rax
add	t1, -2147483648
	jg	t1, t0, .LBB145_27
// %bb.25:                              //   in Loop: Header=BB145_24 Depth=1
	mov	t1, r4
add	t1, -2147483648
	jle	t1, r7, .LBB145_28
// %bb.26:                              //   in Loop: Header=BB145_24 Depth=1
	jne	rax, r6, .LBB145_28
.LBB145_27:                             //   in Loop: Header=BB145_24 Depth=1
	mov	r4, r3
	div	r4, 2
	rem	r4, 2
	mul	r4, 2
	sub	r3, r4
add	r3, 2
	jmp	.LBB145_29
.LBB145_28:                             //   in Loop: Header=BB145_24 Depth=1
	mul	rax, r2
	add	rax, r4
.LBB145_29:                             //   in Loop: Header=BB145_24 Depth=1
add	r0, 1
	mov	r4, r0
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	t2, r0
	rem	t2, 4
	div	t2, 2
	mov	t1, r0
	div	t1, 4
	mov	t1, [t1]
	mul	t2, 65535
add	t2, 1
	mul	t2, r4
	div	t1, t2
	rem	t1, 256
	mov	r4, t1
add	r4, -2147483648
	jle	r4, -2147483591, .LBB145_31
// %bb.30:                              //   in Loop: Header=BB145_24 Depth=1
add	t1, -1
	mov	r4, t1
	div	r4, 32
	rem	r4, 2
	mul	r4, 32
	sub	t1, r4
add	t1, -6
	jmp	.LBB145_31
.LBB145_32:                             // %.loopexit
	jz	r1, .LBB145_34
// %bb.33:
	div	r1, 4
	mov	[r1], r0
.LBB145_34:
	mov	r0, r3
	rem	r3, 2
	rem	r0, 256
	jz	r3, .LBB145_36
// %bb.35:
	mov	r1, 0
	sub	r1, rax
	mov	rax, r1
.LBB145_36:
	div	r0, 2
	rem	r0, 2
	mul	r0, 2
	jz	r0, .LBB145_38
// %bb.37:
	mov	r0, mcasm_static_65f94e8333e398b8ab4c2eb8b4427db0
	mov	[r0], 34
	mov	rax, -1
.LBB145_38:
	ret
// -- End function
// -- Begin function bcmp
bcmp:                                   // @bcmp
// %bb.0:
	mov	r3, r2
add	r3, -2147483648
	jge	r3, -2147483644, .LBB146_2
// %bb.1:
	mov	r3, r2
.LBB146_5:                              // %.loopexit8.i
	mov	r2, r3
	jnz	r3, .LBB146_6
	jmp	.LBB146_9
.LBB146_2:
	mov	t4, r1
	mov	t5, r0
	call	__mcasm_and_255
	mov	r3, rax
	mov	r4, r1
	add	r4, r0
	sub	r4, r3
	rem	r4, 4
	jnz	r4, .LBB146_6
	jmp	.LBB146_3
.LBB146_4:                              //   in Loop: Header=BB146_3 Depth=1
add	r0, 4
	mov	r3, r2
add	r3, -4
	mov	r4, r2
add	r4, 2147483644
add	r1, 4
	mov	r2, r3
	jle	r4, -2147483645, .LBB146_5
.LBB146_3:                              // %.preheader.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r3, r0
	div	r3, 4
	mov	r3, [r3]
	mov	r4, r1
	div	r4, 4
	mov	r4, [r4]
	je	r3, r4, .LBB146_4
.LBB146_6:                              // %.loopexit7.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r3, r0
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r0
	rem	r4, 4
	div	r4, 2
	mov	r5, r0
	div	r5, 4
	mov	rax, [r5]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	div	rax, r4
	mov	r4, r1
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r1
	rem	r5, 4
	div	r5, 2
	mul	r5, 65535
	mov	r3, r1
	div	r3, 4
	mov	r3, [r3]
add	r5, 1
	mul	r5, r4
	rem	rax, 256
	div	r3, r5
	rem	r3, 256
	jne	rax, r3, .LBB146_7
// %bb.8:                               //   in Loop: Header=BB146_6 Depth=1
add	r2, -1
add	r0, 1
add	r1, 1
	jnz	r2, .LBB146_6
.LBB146_9:
	mov	rax, 0
	ret
.LBB146_7:
	rem	r3, 256
	rem	rax, 256
	sub	rax, r3
	ret
// -- End function
// -- Begin function bcopy
bcopy:                                  // @bcopy
// %bb.0:
	mov	r4, r1
add	r4, -2147483648
	mov	r3, r0
add	r3, -2147483648
	jge	r3, r4, .LBB147_8
// %bb.1:
	mov	r3, r0
	add	r3, r2
	mov	r5, r3
add	r5, -2147483648
	jge	r4, r5, .LBB147_8
// %bb.2:
	mov	r4, r1
	mov	r5, r2
add	r5, -2147483648
	add	r4, r2
	jl	r5, -2147483644, .LBB147_5
// %bb.3:
	mov	t4, r3
	mov	t5, r4
	call	__mcasm_and_255
	mov	r5, rax
	mov	r6, r3
	add	r6, r4
	sub	r6, r5
	rem	r6, 4
	jnz	r6, .LBB147_6
.LBB147_4:                              // %.preheader.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r5, r2
add	r2, -4
	mov	r3, r2
	add	r3, r0
	mov	r4, r3
	div	r4, 4
	mov	r6, [r4]
	mov	r4, r2
	add	r4, r1
	mov	r7, r4
	div	r7, 4
add	r5, 2147483644
	mov	[r7], r6
	jg	r5, -2147483645, .LBB147_4
.LBB147_5:                              // %.loopexit9.i
	jz	r2, .LBB147_18
.LBB147_6:                              // %.preheader
add	r3, -1
add	r4, -1
.LBB147_7:                              // =>This Inner Loop Header: Depth=1
add	r2, -1
	mov	r0, r3
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r1, r3
	rem	r1, 4
	div	r1, 2
	mov	r5, r3
	div	r5, 4
	mov	r5, [r5]
	mul	r1, 65535
add	r1, 1
	mul	r1, r0
	div	r5, r1
	rem	r5, 256
	mov	r0, r4
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r1, r4
	rem	r1, 4
	div	r1, 2
	mov	r6, r4
	div	r6, 4
	mov	r7, [r6]
	mul	r1, 65535
add	r1, 1
	mul	r1, r0
	rem	r5, 256
	mov	r0, r7
	div	r0, r1
	rem	r0, 256
	sub	r5, r0
	mul	r5, r1
	add	r5, r7
	mov	[r6], r5
add	r3, -1
add	r4, -1
	jnz	r2, .LBB147_7
	jmp	.LBB147_18
.LBB147_8:
	mov	r3, r2
add	r3, -2147483648
	jl	r3, -2147483644, .LBB147_15
// %bb.9:
	mov	t4, r1
	mov	t5, r0
	call	__mcasm_and_255
	mov	r4, rax
	mov	r5, r1
	add	r5, r0
	sub	r5, r4
	rem	r5, 4
	jnz	r5, .LBB147_16
// %bb.10:
	jl	r3, -2147483632, .LBB147_11
.LBB147_13:                             // %.preheader12.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r3, r2
	mov	r4, r0
	mov	r5, r0
	div	r5, 4
	mov	r5, [r5]
add	r4, 4
	mov	r6, r1
add	r6, 4
	mov	r7, r1
	div	r7, 4
	mov	[r7], r5
	mov	r5, r0
	div	r4, 4
	mov	r4, [r4]
add	r5, 8
	mov	r7, r1
add	r7, 8
	div	r6, 4
	mov	[r6], r4
	mov	r4, r0
	div	r5, 4
	mov	r5, [r5]
add	r4, 12
	mov	r6, r1
add	r6, 12
	div	r7, 4
	mov	[r7], r5
	div	r4, 4
	mov	r4, [r4]
add	r0, 16
add	r1, 16
	div	r6, 4
	mov	[r6], r4
add	r3, 2147483632
add	r2, -16
	jg	r3, -2147483633, .LBB147_13
// %bb.14:
	jle	r2, 3, .LBB147_15
.LBB147_11:                             // %.preheader54
	mov	r5, r0
	mov	r3, r1
	mov	r4, r2
.LBB147_12:                             // =>This Inner Loop Header: Depth=1
add	r0, 4
	div	r5, 4
	mov	r5, [r5]
add	r1, 4
	div	r3, 4
add	r2, -4
	mov	r6, r4
add	r6, 2147483644
	mov	[r3], r5
	mov	r5, r0
	mov	r3, r1
	mov	r4, r2
	jg	r6, -2147483645, .LBB147_12
.LBB147_15:                             // %.loopexit11.i
	jz	r2, .LBB147_18
.LBB147_16:                             // %.preheader49
	mov	r3, r0
	mov	r4, r1
.LBB147_17:                             // =>This Inner Loop Header: Depth=1
add	r2, -1
add	r3, 1
	mov	r5, r0
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r0
	rem	r6, 4
	div	r6, 2
	div	r0, 4
	mov	r0, [r0]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r0, r6
	rem	r0, 256
add	r4, 1
	mov	r5, r1
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r1
	rem	r6, 4
	div	r6, 2
	div	r1, 4
	mov	r7, [r1]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	rem	r0, 256
	mov	r5, r7
	div	r5, r6
	rem	r5, 256
	sub	r0, r5
	mul	r0, r6
	add	r0, r7
	mov	[r1], r0
	mov	r0, r3
	mov	r1, r4
	jnz	r2, .LBB147_17
.LBB147_18:                             // %memmove.exit
	ret
// -- End function
// -- Begin function bzero
bzero:                                  // @bzero
// %bb.0:
	mov	r2, r0
	rem	r2, 4
	jz	r2, .LBB148_1
// %bb.2:                               // %.preheader1.preheader
	mov	r3, r0
add	r3, 1
.LBB148_3:                              // %.preheader1
                                        // =>This Inner Loop Header: Depth=1
	jz	r1, .LBB148_14
// %bb.4:                               //   in Loop: Header=BB148_3 Depth=1
add	r1, -1
	mov	r2, r0
add	r2, 1
	mov	r4, r0
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r0
	rem	r5, 4
	div	r0, 4
	mov	r6, [r0]
	div	r5, 2
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	mov	r4, r6
	div	r4, r5
	rem	r4, 256
	mov	r7, 0
	sub	r7, r4
	mul	r7, r5
	add	r7, r6
	mov	[r0], r7
	mov	r4, r3
	rem	r4, 4
add	r3, 1
	mov	r0, r2
	jnz	r4, .LBB148_3
// %bb.5:                               // %.loopexit7.i
	mov	r0, r1
add	r0, -2147483648
	jge	r0, -2147483644, .LBB148_6
	jmp	.LBB148_11
.LBB148_1:
	mov	r2, r0
	mov	r0, r1
add	r0, -2147483648
	jl	r0, -2147483644, .LBB148_11
.LBB148_6:
	jl	r0, -2147483632, .LBB148_7
.LBB148_9:                              // %.preheader.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r0, r1
	mov	r3, r2
add	r3, 4
	mov	r4, r2
	div	r4, 4
	mov	[r4], 0
	mov	r4, r2
add	r4, 8
	div	r3, 4
	mov	[r3], 0
	mov	r3, r2
add	r3, 12
	div	r4, 4
	mov	[r4], 0
add	r2, 16
	div	r3, 4
	mov	[r3], 0
add	r0, 2147483632
add	r1, -16
	jg	r0, -2147483633, .LBB148_9
// %bb.10:
	jle	r1, 3, .LBB148_11
.LBB148_7:                              // %.preheader30
	mov	r0, r2
	mov	r3, r1
.LBB148_8:                              // =>This Inner Loop Header: Depth=1
add	r2, 4
	div	r0, 4
add	r1, -4
	mov	r4, r3
add	r4, 2147483644
	mov	[r0], 0
	mov	r0, r2
	mov	r3, r1
	jg	r4, -2147483645, .LBB148_8
.LBB148_11:                             // %.loopexit5.i
	jz	r1, .LBB148_14
// %bb.12:                              // %.preheader.preheader
	mov	r0, r2
.LBB148_13:                             // %.preheader
                                        // =>This Inner Loop Header: Depth=1
add	r1, -1
add	r0, 1
	mov	r3, r2
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r2
	rem	r4, 4
	div	r2, 4
	mov	r5, [r2]
	div	r4, 2
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	mov	r3, r5
	div	r3, r4
	rem	r3, 256
	mov	r6, 0
	sub	r6, r3
	mul	r6, r4
	add	r6, r5
	mov	[r2], r6
	mov	r2, r0
	jnz	r1, .LBB148_13
.LBB148_14:                             // %memset.exit
	ret
// -- End function
// -- Begin function strchr
strchr:                                 // @strchr
// %bb.0:
	rem	r1, 256
	mov	r2, r0
	rem	r2, 4
	jz	r1, .LBB149_5
// %bb.1:
	jz	r2, .LBB149_12
// %bb.2:
	mov	r2, r0
add	r2, 1
.LBB149_3:                              // =>This Inner Loop Header: Depth=1
	mov	r4, r0
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r0
	rem	r5, 4
	div	r5, 2
	mov	r3, r0
	div	r3, 4
	mov	r3, [r3]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	r3, r5
	rem	r3, 256
	jz	r3, .LBB149_4
// %bb.21:                              //   in Loop: Header=BB149_3 Depth=1
	rem	r3, 256
	je	r3, r1, .LBB149_20
// %bb.22:                              //   in Loop: Header=BB149_3 Depth=1
add	r0, 1
	mov	r3, r2
	rem	r3, 4
add	r2, 1
	jnz	r3, .LBB149_3
.LBB149_12:                             // %.loopexit9
	mov	r2, r0
	div	r2, 4
	mov	r2, [r2]
	mov	r3, r2
	rem	r3, 256
	mov	r4, r2
	div	r4, 256
	rem	r4, 256
	mov	r5, r2
	div	r5, 65536
	rem	r5, 256
	mov	r6, r2
	div	r6, 16777216
	rem	r6, 256
	mul	r6, r3
	mul	r6, r4
	mul	r6, r5
	jz	r6, .LBB149_16
// %bb.13:
	mov	r3, r1
	mul	r3, 16843009
.LBB149_14:                             // %.preheader5
                                        // =>This Inner Loop Header: Depth=1
	mov	t4, r2
	mov	t5, r3
	call	__mcasm_and_255
	mov	r4, rax
	add	r2, r3
	add	r4, r4
	sub	r2, r4
	mov	r4, r2
	rem	r4, 256
	mov	r5, r2
	div	r5, 256
	rem	r5, 256
	mov	r6, r2
	div	r6, 65536
	rem	r6, 256
	div	r2, 16777216
	rem	r2, 256
	mul	r2, r4
	mul	r2, r5
	mul	r2, r6
	jz	r2, .LBB149_16
// %bb.15:                              //   in Loop: Header=BB149_14 Depth=1
add	r0, 4
	mov	r2, r0
	div	r2, 4
	mov	r2, [r2]
	mov	r4, r2
	rem	r4, 256
	mov	r5, r2
	div	r5, 256
	rem	r5, 256
	mov	r6, r2
	div	r6, 65536
	rem	r6, 256
	mov	r7, r2
	div	r7, 16777216
	rem	r7, 256
	mul	r7, r4
	mul	r7, r5
	mul	r7, r6
	jnz	r7, .LBB149_14
.LBB149_16:                             // %.loopexit6
add	r0, -1
.LBB149_17:                             // =>This Inner Loop Header: Depth=1
add	r0, 1
	mov	r2, r0
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r0
	rem	r3, 4
	div	r3, 2
	mov	r4, r0
	div	r4, 4
	mov	r4, [r4]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	div	r4, r3
	rem	r4, 256
	mov	r2, r4
	rem	r2, 256
	jz	r4, .LBB149_19
// %bb.18:                              //   in Loop: Header=BB149_17 Depth=1
	jne	r2, r1, .LBB149_17
.LBB149_19:
	inline execute unless score r2 vm_regs = r1 vm_regs run scoreboard players set r0 vm_regs 0
	mov	rax, r0
	ret
.LBB149_5:
	jz	r2, .LBB149_9
// %bb.6:                               // %.preheader2.preheader
	mov	r1, r0
add	r1, 1
.LBB149_7:                              // %.preheader2
                                        // =>This Inner Loop Header: Depth=1
	mov	r2, r0
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r0
	rem	r3, 4
	div	r3, 2
	mov	r4, r0
	div	r4, 4
	mov	r4, [r4]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	div	r4, r3
	rem	r4, 256
	jz	r4, .LBB149_20
// %bb.8:                               //   in Loop: Header=BB149_7 Depth=1
add	r0, 1
	mov	r2, r1
	rem	r2, 4
add	r1, 1
	jnz	r2, .LBB149_7
.LBB149_9:                              // %.loopexit4.preheader
add	r0, -5
.LBB149_10:                             // %.loopexit4
                                        // =>This Inner Loop Header: Depth=1
	mov	r1, r0
add	r1, 5
	div	r1, 4
	mov	r1, [r1]
	mov	r2, r1
	rem	r2, 256
	mov	r3, r1
	div	r3, 256
	rem	r3, 256
	mov	r4, r1
	div	r4, 65536
	rem	r4, 256
	div	r1, 16777216
	rem	r1, 256
	mul	r1, r2
	mul	r1, r3
	mul	r1, r4
add	r0, 4
	jnz	r1, .LBB149_10
.LBB149_11:                             // %.preheader
                                        // =>This Inner Loop Header: Depth=1
add	r0, 1
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, r0
	rem	r2, 4
	div	r2, 2
	mov	r3, r0
	div	r3, 4
	mov	r3, [r3]
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	div	r3, r2
	rem	r3, 256
	jnz	r3, .LBB149_11
.LBB149_20:                             // %.loopexit
	mov	rax, r0
	ret
.LBB149_4:
	mov	rax, 0
	ret
// -- End function
// -- Begin function index
index:                                  // @index
// %bb.0:
	jmp	strchr
// -- End function
// -- Begin function memccpy
memccpy:                                // @memccpy
// %bb.0:
	mov	r4, r3
add	r4, -2147483648
	rem	r2, 256
	jl	r4, -2147483644, .LBB151_1
// %bb.2:
	mov	t4, r1
	mov	t5, r0
	call	__mcasm_and_255
	mov	r4, rax
	mov	r5, r1
	add	r5, r0
	sub	r5, r4
	rem	r5, 4
	jz	r5, .LBB151_3
.LBB151_1:
	mov	r4, r0
	mov	r5, r3
.LBB151_6:                              // =>This Inner Loop Header: Depth=1
	jz	r5, .LBB151_7
// %bb.8:                               //   in Loop: Header=BB151_6 Depth=1
add	r5, -1
	mov	r0, r1
add	r0, 1
	mov	r3, r1
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r6, r1
	rem	r6, 4
	div	r6, 2
	div	r1, 4
	mov	r7, [r1]
	mul	r6, 65535
add	r6, 1
	mul	r6, r3
	div	r7, r6
	rem	r7, 256
	mov	rax, r4
add	rax, 1
	mov	r1, r4
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r3, r4
	rem	r3, 4
	div	r3, 2
	div	r4, 4
	mov	r6, [r4]
	mul	r3, 65535
add	r3, 1
	mul	r3, r1
	mov	r1, r7
	rem	r1, 256
	mov	t0, r6
	div	t0, r3
	rem	t0, 256
	sub	r1, t0
	mul	r1, r3
	add	r1, r6
	mov	[r4], r1
	mov	r4, rax
	mov	r1, r0
	jne	r7, r2, .LBB151_6
// %bb.9:
	ret
.LBB151_7:
	mov	rax, 0
	ret
.LBB151_3:
	mov	r6, r2
	mul	r6, 16843009
.LBB151_4:                              // =>This Inner Loop Header: Depth=1
	mov	r4, r1
	div	r4, 4
	mov	r7, [r4]
	mov	r4, r7
	add	r4, r6
	mov	t4, r7
	mov	t5, r6
	call	__mcasm_and_255
	mov	r5, rax
	add	r5, r5
	sub	r4, r5
	mov	r5, r4
	rem	r5, 256
	mov	t0, r4
	div	t0, 256
	rem	t0, 256
	mov	t1, r4
	div	t1, 65536
	rem	t1, 256
	div	r4, 16777216
	rem	r4, 256
	mul	r4, r5
	mul	r4, t0
	mul	r4, t1
	jz	r4, .LBB151_1
// %bb.5:                               //   in Loop: Header=BB151_4 Depth=1
add	r1, 4
	mov	r4, r0
add	r4, 4
	div	r0, 4
	mov	r5, r3
add	r5, -4
	mov	t0, r3
add	t0, 2147483644
	mov	[r0], r7
	mov	r3, r5
	mov	r0, r4
	jg	t0, -2147483645, .LBB151_4
	jmp	.LBB151_6
// -- End function
// -- Begin function memchr
memchr:                                 // @memchr
// %bb.0:
	mov	r3, r0
	rem	r3, 4
	rem	r1, 256
	jz	r3, .LBB152_5
// %bb.1:
	mov	r3, r0
add	r3, 1
.LBB152_2:                              // =>This Inner Loop Header: Depth=1
	jz	r2, .LBB152_13
// %bb.3:                               //   in Loop: Header=BB152_2 Depth=1
	mov	r4, r0
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r0
	rem	r5, 4
	div	r5, 2
	mov	r6, r0
	div	r6, 4
	mov	r6, [r6]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	r6, r5
	rem	r6, 256
	je	r6, r1, .LBB152_14
// %bb.4:                               //   in Loop: Header=BB152_2 Depth=1
add	r0, 1
	mov	r4, r3
	rem	r4, 4
add	r3, 1
add	r2, -1
	jnz	r4, .LBB152_2
.LBB152_5:                              // %.loopexit9
	mov	r3, r2
add	r3, -2147483648
	jge	r3, -2147483644, .LBB152_7
// %bb.6:
	mov	r4, r2
	jmp	.LBB152_10
.LBB152_7:
	mov	r3, r1
	mul	r3, 16843009
.LBB152_8:                              // =>This Inner Loop Header: Depth=1
	mov	r4, r0
	div	r4, 4
	mov	r4, [r4]
	mov	t4, r4
	mov	t5, r3
	call	__mcasm_and_255
	mov	r5, rax
	add	r4, r3
	add	r5, r5
	sub	r4, r5
	mov	r5, r4
	rem	r5, 256
	mov	r6, r4
	div	r6, 256
	rem	r6, 256
	mov	r7, r4
	div	r7, 65536
	rem	r7, 256
	div	r4, 16777216
	rem	r4, 256
	mul	r4, r5
	mul	r4, r6
	mul	r4, r7
	jz	r4, .LBB152_11
// %bb.9:                               //   in Loop: Header=BB152_8 Depth=1
	mov	r4, r2
add	r4, -4
	mov	r5, r2
add	r5, 2147483644
add	r0, 4
	mov	r2, r4
	jg	r5, -2147483645, .LBB152_8
.LBB152_10:                             // %.loopexit6
	mov	r2, r4
	jz	r4, .LBB152_13
.LBB152_11:                             // =>This Inner Loop Header: Depth=1
	mov	r3, r0
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r0
	rem	r4, 4
	div	r4, 2
	mov	r5, r0
	div	r5, 4
	mov	r5, [r5]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	div	r5, r4
	rem	r5, 256
	je	r5, r1, .LBB152_14
// %bb.12:                              //   in Loop: Header=BB152_11 Depth=1
add	r2, -1
add	r0, 1
	jnz	r2, .LBB152_11
.LBB152_13:
	mov	r0, 0
.LBB152_14:                             // %.loopexit
	mov	rax, r0
	ret
// -- End function
// -- Begin function memcmp
memcmp:                                 // @memcmp
// %bb.0:
	mov	r3, r2
add	r3, -2147483648
	jge	r3, -2147483644, .LBB153_2
// %bb.1:
	mov	r3, r2
.LBB153_5:                              // %.loopexit8
	mov	r2, r3
	jnz	r3, .LBB153_6
	jmp	.LBB153_9
.LBB153_2:
	mov	t4, r1
	mov	t5, r0
	call	__mcasm_and_255
	mov	r3, rax
	mov	r4, r1
	add	r4, r0
	sub	r4, r3
	rem	r4, 4
	jnz	r4, .LBB153_6
	jmp	.LBB153_3
.LBB153_4:                              //   in Loop: Header=BB153_3 Depth=1
add	r0, 4
	mov	r3, r2
add	r3, -4
	mov	r4, r2
add	r4, 2147483644
add	r1, 4
	mov	r2, r3
	jle	r4, -2147483645, .LBB153_5
.LBB153_3:                              // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r3, r0
	div	r3, 4
	mov	r3, [r3]
	mov	r4, r1
	div	r4, 4
	mov	r4, [r4]
	je	r3, r4, .LBB153_4
.LBB153_6:                              // %.loopexit7
                                        // =>This Inner Loop Header: Depth=1
	mov	r3, r0
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r0
	rem	r4, 4
	div	r4, 2
	mov	r5, r0
	div	r5, 4
	mov	rax, [r5]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	div	rax, r4
	mov	r4, r1
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r1
	rem	r5, 4
	div	r5, 2
	mul	r5, 65535
	mov	r3, r1
	div	r3, 4
	mov	r3, [r3]
add	r5, 1
	mul	r5, r4
	rem	rax, 256
	div	r3, r5
	rem	r3, 256
	jne	rax, r3, .LBB153_7
// %bb.8:                               //   in Loop: Header=BB153_6 Depth=1
add	r2, -1
add	r0, 1
add	r1, 1
	jnz	r2, .LBB153_6
.LBB153_9:
	mov	rax, 0
	ret
.LBB153_7:
	rem	r3, 256
	rem	rax, 256
	sub	rax, r3
	ret
// -- End function
// -- Begin function two_way_long_needle
two_way_long_needle:                    // @two_way_long_needle
// %bb.0:
	mov	r5, 0
	mov	r6, 1
	mov	t0, r3
add	t0, -2147483648
	mov	r4, 0
	jl	t0, -2147483646, .LBB154_20
// %bb.1:                               // %.preheader30.preheader
	mov	r7, -1
	mov	t2, 0
	mov	t1, 1
	mov	r4, 1
	jmp	.LBB154_2
.LBB154_3:                              //   in Loop: Header=BB154_2 Depth=1
	mov	t1, r6
	sub	t1, r7
	mov	r4, 1
.LBB154_9:                              //   in Loop: Header=BB154_2 Depth=1
	mov	t2, r6
	mov	r6, r4
	add	r6, t2
	mov	t3, r6
add	t3, -2147483648
	jge	t3, t0, .LBB154_10
.LBB154_2:                              // %.preheader30
                                        // =>This Inner Loop Header: Depth=1
	mov	t3, r2
	add	t3, r6
	mov	t4, t3
	rem	t4, 2
	mul	t4, 255
add	t4, 1
	mov	t5, t3
	rem	t5, 4
	div	t5, 2
	div	t3, 4
	mov	t3, [t3]
	mul	t5, 65535
add	t5, 1
	mul	t5, t4
	div	t3, t5
	mov	t4, r2
	add	t4, r7
	add	t4, r4
	rem	t3, 256
	mov	t5, t4
	rem	t5, 2
	mul	t5, 255
add	t5, 1
	mov	t6, t4
	rem	t6, 4
	div	t6, 2
	div	t4, 4
	mov	t4, [t4]
	mul	t6, 65535
add	t6, 1
	mul	t6, t5
	div	t4, t6
	rem	t4, 256
	mov	t5, t3
add	t5, -2147483648
	mov	t6, t4
add	t6, -2147483648
	jl	t5, t6, .LBB154_3
// %bb.4:                               //   in Loop: Header=BB154_2 Depth=1
	rem	t4, 256
	rem	t3, 256
	jne	t3, t4, .LBB154_8
// %bb.5:                               //   in Loop: Header=BB154_2 Depth=1
	jne	r4, t1, .LBB154_6
// %bb.7:                               //   in Loop: Header=BB154_2 Depth=1
	add	t2, t1
	mov	r4, 1
	mov	r6, t2
	jmp	.LBB154_9
.LBB154_8:                              //   in Loop: Header=BB154_2 Depth=1
	mov	r6, t2
add	r6, 1
	mov	r4, 1
	mov	r7, t2
	mov	t1, 1
	jmp	.LBB154_9
.LBB154_6:                              //   in Loop: Header=BB154_2 Depth=1
add	r4, 1
	mov	r6, t2
	jmp	.LBB154_9
.LBB154_10:                             // %.preheader29.preheader
	mov	t2, -1
	mov	t4, 0
	mov	t3, 1
	mov	r6, 1
	mov	r4, 1
	jmp	.LBB154_11
.LBB154_12:                             //   in Loop: Header=BB154_11 Depth=1
	mov	r6, t3
	sub	r6, t2
	mov	r4, 1
.LBB154_18:                             //   in Loop: Header=BB154_11 Depth=1
	mov	t4, t3
	mov	t3, r4
	add	t3, t4
	mov	t5, t3
add	t5, -2147483648
	jge	t5, t0, .LBB154_19
.LBB154_11:                             // %.preheader29
                                        // =>This Inner Loop Header: Depth=1
	mov	t5, r2
	add	t5, t3
	mov	t6, t5
	rem	t6, 2
	mul	t6, 255
add	t6, 1
	mov	t7, t5
	rem	t7, 4
	div	t7, 2
	div	t5, 4
	mov	t5, [t5]
	mul	t7, 65535
add	t7, 1
	mul	t7, t6
	div	t5, t7
	mov	t6, r2
	add	t6, t2
	add	t6, r4
	rem	t5, 256
	mov	t7, t6
	rem	t7, 2
	mul	t7, 255
add	t7, 1
	mov	rax, t6
	rem	rax, 4
	div	rax, 2
	div	t6, 4
	mov	t6, [t6]
	mul	rax, 65535
add	rax, 1
	mul	rax, t7
	div	t6, rax
	rem	t6, 256
	mov	t7, t5
add	t7, -2147483648
	mov	rax, t6
add	rax, -2147483648
	jl	rax, t7, .LBB154_12
// %bb.13:                              //   in Loop: Header=BB154_11 Depth=1
	rem	t6, 256
	rem	t5, 256
	jne	t5, t6, .LBB154_17
// %bb.14:                              //   in Loop: Header=BB154_11 Depth=1
	jne	r4, r6, .LBB154_15
// %bb.16:                              //   in Loop: Header=BB154_11 Depth=1
	add	t4, r6
	mov	r4, 1
	mov	t3, t4
	jmp	.LBB154_18
.LBB154_17:                             //   in Loop: Header=BB154_11 Depth=1
	mov	t3, t4
add	t3, 1
	mov	r4, 1
	mov	t2, t4
	mov	r6, 1
	jmp	.LBB154_18
.LBB154_15:                             //   in Loop: Header=BB154_11 Depth=1
add	r4, 1
	mov	t3, t4
	jmp	.LBB154_18
.LBB154_19:
	mov	r4, r7
add	r4, 1
	mov	t0, t2
add	t0, 1
add	r7, -2147483647
add	t2, -2147483647
	inline execute if score t2 vm_regs < r7 vm_regs run scoreboard players operation r6 vm_regs = t1 vm_regs
	inline execute if score t2 vm_regs > r7 vm_regs run scoreboard players operation r4 vm_regs = t0 vm_regs
.LBB154_20:
sub	rsp, 264
	mov	[rsp+263], x0                   // 4-byte Spill
	mov	[rsp+262], x1                   // 4-byte Spill
	mov	[rsp+261], x2                   // 4-byte Spill
	mov	[rsp+260], x3                   // 4-byte Spill
	mov	[rsp+259], x4                   // 4-byte Spill
	mov	[rsp+258], x5                   // 4-byte Spill
	mov	[rsp+257], x6                   // 4-byte Spill
	mov	[rsp+256], x7                   // 4-byte Spill
.LBB154_21:                             // =>This Inner Loop Header: Depth=1
	mov	r7, rsp
	mul	r7, 4
	add	r7, r5
	div	r7, 4
add	r5, 4
	mov	[r7], r3
	jne	r5, 1024, .LBB154_21
// %bb.22:
	jz	r3, .LBB154_25
// %bb.23:                              // %.preheader27.preheader
	mov	r5, r3
add	r5, -1
	mov	r7, r2
.LBB154_24:                             // %.preheader27
                                        // =>This Inner Loop Header: Depth=1
	mov	t0, r7
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r7
	rem	t1, 4
	div	t1, 2
	mov	t2, r7
	div	t2, 4
	mov	t2, [t2]
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	div	t2, t1
	rem	t2, 256
	mul	t2, 4
	mov	t0, rsp
	mul	t0, 4
	add	t0, t2
	div	t0, 4
	mov	[t0], r5
add	r5, -1
add	r7, 1
	jne	r5, -1, .LBB154_24
.LBB154_25:                             // %.loopexit28
	mov	t0, r2
	mov	r5, r4
add	r5, -2147483648
	add	t0, r6
	jge	r5, -2147483644, .LBB154_27
// %bb.26:
	mov	t2, r4
	mov	r7, r2
	mov	t1, t2
	jnz	t2, .LBB154_33
	jmp	.LBB154_35
.LBB154_27:
	mov	t4, t0
	mov	t5, r2
	call	__mcasm_and_255
	mov	r7, rax
	mov	t2, t0
	add	t2, r2
	sub	t2, r7
	rem	t2, 4
	mov	t1, r4
	mov	r7, r2
	jz	t2, .LBB154_28
.LBB154_33:                             // %.loopexit7.i
                                        // =>This Inner Loop Header: Depth=1
	mov	t2, r7
	rem	t2, 2
	mul	t2, 255
add	t2, 1
	mov	t3, r7
	rem	t3, 4
	div	t3, 2
	mov	t4, r7
	div	t4, 4
	mov	t4, [t4]
	mul	t3, 65535
add	t3, 1
	mul	t3, t2
	div	t4, t3
	mov	t2, t0
	rem	t2, 2
	mul	t2, 255
add	t2, 1
	mov	t3, t0
	rem	t3, 4
	div	t3, 2
	mul	t3, 65535
	mov	t5, t0
	div	t5, 4
	mov	t5, [t5]
add	t3, 1
	mul	t3, t2
	rem	t4, 256
	div	t5, t3
	rem	t5, 256
	jne	t4, t5, .LBB154_49
// %bb.34:                              //   in Loop: Header=BB154_33 Depth=1
add	t1, -1
add	r7, 1
add	t0, 1
	jnz	t1, .LBB154_33
.LBB154_35:                             // %memcmp.exit.thread
	sub	r1, r3
	mov	r7, r3
	sub	r7, r6
	mov	t0, r3
add	t0, -1
	mov	t1, 1
	sub	t1, r4
	mov	t2, r0
add	t2, -1
	mov	t3, r2
add	t3, -1
	mov	t6, 0
	mov	t4, t0
add	t4, -2147483648
add	r1, -2147483648
	mov	t5, 0
	jmp	.LBB154_36
.LBB154_47:                             // %._crit_edge
                                        //   in Loop: Header=BB154_36 Depth=1
add	x2, 1
	mov	x1, x2
.LBB154_48:                             //   in Loop: Header=BB154_36 Depth=1
	mov	t7, t6
add	t7, -2147483647
add	x1, -2147483648
	mov	x0, r6
	mov	t6, r7
	jl	x1, t7, .LBB154_63
.LBB154_39:                             //   in Loop: Header=BB154_36 Depth=1
	add	t5, x0
	mov	t7, t5
add	t7, -2147483648
	jg	t7, r1, .LBB154_62
.LBB154_36:                             // =>This Loop Header: Depth=1
                                        //     Child Loop BB154_42 Depth 2
                                        //     Child Loop BB154_45 Depth 2
	mov	rax, r0
	add	rax, t5
	mov	t7, rax
	add	t7, r3
add	t7, -1
	mov	x0, t7
	rem	x0, 2
	mul	x0, 255
add	x0, 1
	mov	x1, t7
	rem	x1, 4
	div	x1, 2
	div	t7, 4
	mov	t7, [t7]
	mul	x1, 65535
add	x1, 1
	mul	x1, x0
	div	t7, x1
	rem	t7, 256
	mul	t7, 4
	mov	x0, rsp
	mul	x0, 4
	add	x0, t7
	div	x0, 4
	mov	x0, [x0]
	jz	x0, .LBB154_40
// %bb.37:                              //   in Loop: Header=BB154_36 Depth=1
	mov	t7, r6
add	t7, -2147483648
	mov	rax, x0
add	rax, -2147483648
	inline execute unless score t6 vm_regs matches 0 if score rax vm_regs < t7 vm_regs run scoreboard players operation x0 vm_regs = r7 vm_regs
.LBB154_38:                             //   in Loop: Header=BB154_36 Depth=1
	mov	t6, 0
	jmp	.LBB154_39
.LBB154_40:                             //   in Loop: Header=BB154_36 Depth=1
	mov	t7, t6
add	t7, -2147483648
	mov	x1, t6
	inline execute if score r5 vm_regs > t7 vm_regs run scoreboard players operation x1 vm_regs = r4 vm_regs
	mov	x0, x1
add	x0, -2147483648
	jge	x0, t4, .LBB154_44
// %bb.41:                              // %.preheader.preheader
                                        //   in Loop: Header=BB154_36 Depth=1
	mov	x0, t1
	add	x0, x1
	mov	x2, t0
	sub	x2, x1
	mov	x3, r2
	add	x3, x1
	add	x1, t5
	add	x1, r0
.LBB154_42:                             // %.preheader
                                        //   Parent Loop BB154_36 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	x4, x3
	rem	x4, 2
	mul	x4, 255
add	x4, 1
	mov	x5, x3
	rem	x5, 4
	div	x5, 2
	mov	x6, x3
	div	x6, 4
	mov	x6, [x6]
	mul	x5, 65535
add	x5, 1
	mul	x5, x4
	div	x6, x5
	mov	x4, x1
	rem	x4, 2
	mul	x4, 255
add	x4, 1
	mov	x5, x1
	rem	x5, 4
	div	x5, 2
	mul	x5, 65535
	mov	x7, x1
	div	x7, 4
	mov	x7, [x7]
add	x5, 1
	mul	x5, x4
	rem	x6, 256
	div	x7, x5
	rem	x7, 256
	jne	x6, x7, .LBB154_38
// %bb.43:                              //   in Loop: Header=BB154_42 Depth=2
add	x0, 1
add	x2, -1
add	x3, 1
add	x1, 1
	jnz	x2, .LBB154_42
.LBB154_44:                             // %.loopexit
                                        //   in Loop: Header=BB154_36 Depth=1
	mov	x1, r4
	inline execute if score t7 vm_regs < r5 vm_regs run scoreboard players operation x1 vm_regs = t6 vm_regs
	mov	x0, t2
	add	x0, t5
	mov	x3, r4
.LBB154_45:                             //   Parent Loop BB154_36 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	x2, x3
add	x2, -2147483648
	jge	t7, x2, .LBB154_48
// %bb.46:                              //   in Loop: Header=BB154_45 Depth=2
	mov	x2, x3
	mov	x4, t3
	add	x4, x3
add	x2, -1
	mov	x5, x4
	rem	x5, 2
	mul	x5, 255
add	x5, 1
	mov	x6, x4
	rem	x6, 4
	div	x6, 2
	div	x4, 4
	mov	x4, [x4]
	mul	x6, 65535
add	x6, 1
	mul	x6, x5
	div	x4, x6
	add	x3, x0
	rem	x4, 256
	mov	x5, x3
	rem	x5, 2
	mul	x5, 255
add	x5, 1
	mov	x6, x3
	rem	x6, 4
	div	x6, 2
	div	x3, 4
	mov	x7, [x3]
	mul	x6, 65535
add	x6, 1
	mul	x6, x5
	div	x7, x6
	rem	x7, 256
	mov	x3, x2
	je	x4, x7, .LBB154_45
	jmp	.LBB154_47
.LBB154_49:                             // %memcmp.exit
	mov	r6, r3
	sub	r6, r4
	mov	r7, r6
add	r7, -2147483648
	inline execute if score r5 vm_regs > r7 vm_regs run scoreboard players operation r6 vm_regs = r4 vm_regs
	mov	r7, r3
add	r7, -1
	sub	r1, r3
	mov	t0, r7
	sub	t0, r4
	mov	t1, r2
	add	t1, r4
	mov	t2, r0
	add	t2, r4
	mov	t3, r0
add	t3, -1
add	r2, -1
	mov	t4, 0
add	r7, -2147483648
add	r1, -2147483648
	jmp	.LBB154_50
.LBB154_60:                             //   in Loop: Header=BB154_50 Depth=1
	add	t4, t5
	mov	t5, t4
add	t5, -2147483648
	jg	t5, r1, .LBB154_62
.LBB154_50:                             // =>This Loop Header: Depth=1
                                        //     Child Loop BB154_53 Depth 2
                                        //     Child Loop BB154_56 Depth 2
	mov	rax, r0
	add	rax, t4
	mov	t5, rax
	add	t5, r3
add	t5, -1
	mov	t6, t5
	rem	t6, 2
	mul	t6, 255
add	t6, 1
	mov	t7, t5
	rem	t7, 4
	div	t7, 2
	div	t5, 4
	mov	t5, [t5]
	mul	t7, 65535
add	t7, 1
	mul	t7, t6
	div	t5, t7
	rem	t5, 256
	mul	t5, 4
	mov	t6, rsp
	mul	t6, 4
	add	t6, t5
	div	t6, 4
	mov	t5, [t6]
	jnz	t5, .LBB154_60
// %bb.51:                              //   in Loop: Header=BB154_50 Depth=1
	jle	r7, r5, .LBB154_55
// %bb.52:                              // %.preheader24.preheader
                                        //   in Loop: Header=BB154_50 Depth=1
	mov	t6, t2
	add	t6, t4
	mov	t5, 0
.LBB154_53:                             // %.preheader24
                                        //   Parent Loop BB154_50 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	t7, t1
	add	t7, t5
	mov	x0, t7
	rem	x0, 2
	mul	x0, 255
add	x0, 1
	mov	x1, t7
	rem	x1, 4
	div	x1, 2
	div	t7, 4
	mov	t7, [t7]
	mul	x1, 65535
add	x1, 1
	mul	x1, x0
	div	t7, x1
	mov	x0, t6
	add	x0, t5
	rem	t7, 256
	mov	x1, x0
	rem	x1, 2
	mul	x1, 255
add	x1, 1
	mov	x2, x0
	rem	x2, 4
	div	x2, 2
	div	x0, 4
	mov	x0, [x0]
	mul	x2, 65535
add	x2, 1
	mul	x2, x1
	div	x0, x2
	rem	x0, 256
	jne	t7, x0, .LBB154_59
// %bb.54:                              //   in Loop: Header=BB154_53 Depth=2
add	t5, 1
	jne	t0, t5, .LBB154_53
.LBB154_55:                             // %.loopexit25.preheader
                                        //   in Loop: Header=BB154_50 Depth=1
	mov	t5, t3
	add	t5, t4
	mov	t6, r4
.LBB154_56:                             // %.loopexit25
                                        //   Parent Loop BB154_50 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	jz	t6, .LBB154_63
// %bb.57:                              //   in Loop: Header=BB154_56 Depth=2
	mov	t7, t6
	mov	x0, r2
	add	x0, t6
add	t7, -1
	mov	x1, x0
	rem	x1, 2
	mul	x1, 255
add	x1, 1
	mov	x2, x0
	rem	x2, 4
	div	x2, 2
	div	x0, 4
	mov	x0, [x0]
	mul	x2, 65535
add	x2, 1
	mul	x2, x1
	div	x0, x2
	add	t6, t5
	rem	x0, 256
	mov	x1, t6
	rem	x1, 2
	mul	x1, 255
add	x1, 1
	mov	x2, t6
	rem	x2, 4
	div	x2, 2
	div	t6, 4
	mov	x3, [t6]
	mul	x2, 65535
add	x2, 1
	mul	x2, x1
	div	x3, x2
	rem	x3, 256
	mov	t6, t7
	je	x0, x3, .LBB154_56
// %bb.58:                              //   in Loop: Header=BB154_50 Depth=1
	mov	t5, r6
.LBB154_59:                             // %.loopexit23
                                        //   in Loop: Header=BB154_50 Depth=1
	add	t4, t5
add	t4, 1
	mov	t5, t4
add	t5, -2147483648
	jle	t5, r1, .LBB154_50
.LBB154_62:
	mov	rax, 0
.LBB154_63:                             // %.loopexit21
	mov	x7, [rsp+256]                   // 4-byte Reload
	mov	x6, [rsp+257]                   // 4-byte Reload
	mov	x5, [rsp+258]                   // 4-byte Reload
	mov	x4, [rsp+259]                   // 4-byte Reload
	mov	x3, [rsp+260]                   // 4-byte Reload
	mov	x2, [rsp+261]                   // 4-byte Reload
	mov	x1, [rsp+262]                   // 4-byte Reload
	mov	x0, [rsp+263]                   // 4-byte Reload
add	rsp, 264
	ret
.LBB154_28:                             // %.preheader.i.preheader
	mov	r7, r2
	mov	t1, r4
.LBB154_29:                             // %.preheader.i
                                        // =>This Inner Loop Header: Depth=1
	mov	t0, r7
	add	t0, r6
	mov	t2, r7
	div	t2, 4
	mov	t2, [t2]
	mov	t3, t0
	div	t3, 4
	mov	t3, [t3]
	jne	t2, t3, .LBB154_33
// %bb.30:                              //   in Loop: Header=BB154_29 Depth=1
	mov	t2, t1
add	t2, -4
	mov	t0, t1
add	t0, 2147483644
add	r7, 4
	mov	t1, t2
	jg	t0, -2147483645, .LBB154_29
// %bb.31:                              // %.loopexit8.i.loopexit
	mov	t0, r7
	add	t0, r6
	mov	t1, t2
	jnz	t2, .LBB154_33
	jmp	.LBB154_35
// -- End function
// -- Begin function memmem
memmem:                                 // @memmem
// %bb.0:
	jz	r3, .LBB155_9
// %bb.1:
	jne	r3, 1, .LBB155_10
// %bb.2:
	mov	r4, r2
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r2
	rem	r5, 4
	div	r5, 2
	div	r2, 4
	mov	r3, [r2]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	r3, r5
	rem	r3, 256
	mov	r4, r0
	rem	r4, 4
	mov	r2, r3
	rem	r2, 256
	jz	r4, .LBB155_7
// %bb.3:                               // %.preheader25.preheader
	mov	r4, r0
add	r4, 1
.LBB155_4:                              // %.preheader25
                                        // =>This Inner Loop Header: Depth=1
	jz	r1, .LBB155_33
// %bb.5:                               //   in Loop: Header=BB155_4 Depth=1
	mov	r5, r0
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r0
	rem	r6, 4
	div	r6, 2
	mov	r7, r0
	div	r7, 4
	mov	r7, [r7]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r7, r6
	rem	r7, 256
	je	r7, r2, .LBB155_9
// %bb.6:                               //   in Loop: Header=BB155_4 Depth=1
add	r0, 1
	mov	r5, r4
	rem	r5, 4
add	r4, 1
add	r1, -1
	jnz	r5, .LBB155_4
.LBB155_7:                              // %.loopexit9.i
	mov	r4, r1
add	r4, -2147483648
	jge	r4, -2147483644, .LBB155_19
// %bb.8:
	mov	r4, r1
	jmp	.LBB155_22
.LBB155_9:
	mov	rax, r0
	ret
.LBB155_10:
	mov	r6, r3
add	r6, -2147483648
	mov	r4, r1
add	r4, -2147483648
	mov	rax, 0
	jl	r4, r6, .LBB155_81
// %bb.11:
	mov	t0, r1
	sub	t0, r3
	mov	r5, r0
	add	r5, t0
	jne	r3, 2, .LBB155_27
// %bb.12:
	mov	r1, r2
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r3, r2
	rem	r3, 4
	div	r3, 2
	mov	r4, r2
	div	r4, 4
	mov	r4, [r4]
	mul	r3, 65535
add	r3, 1
	mul	r3, r1
	div	r4, r3
	rem	r4, 256
add	r2, 1
	mul	r4, 65536
	mov	r3, r2
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r6, r2
	rem	r6, 4
	div	r6, 2
	div	r2, 4
	mov	r1, [r2]
	mul	r6, 65535
add	r6, 1
	mul	r6, r3
	div	r1, r6
	rem	r1, 256
	add	r1, r4
	mov	r2, r0
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r0
	rem	r3, 4
	div	r3, 2
	mov	r4, r0
	div	r4, 4
	mov	r4, [r4]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	div	r4, r3
	rem	r4, 256
	mov	r2, r0
add	r2, 1
	mul	r4, 65536
	mov	r3, r2
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r6, r2
	rem	r6, 4
	div	r6, 2
	div	r2, 4
	mov	r2, [r2]
	mul	r6, 65535
add	r6, 1
	mul	r6, r3
	div	r2, r6
	rem	r2, 256
	add	r2, r4
	jl	t0, 1, .LBB155_18
// %bb.13:
	je	r2, r1, .LBB155_18
// %bb.14:                              // %.preheader.preheader
add	r0, 2
add	r5, -2147483648
.LBB155_15:                             // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r3, r0
	mov	r4, r2
	mov	r6, r0
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r0
	rem	r7, 4
	div	r7, 2
	mul	r7, 65535
	mov	r2, r0
	div	r2, 4
	mov	r2, [r2]
add	r7, 1
	mul	r7, r6
	mul	r4, 65536
	div	r2, r7
	rem	r2, 256
	add	r2, r4
add	r3, -2147483648
add	r0, 1
	jg	r3, r5, .LBB155_17
// %bb.16:                              // %.preheader
                                        //   in Loop: Header=BB155_15 Depth=1
	jne	r2, r1, .LBB155_15
.LBB155_17:                             // %.loopexit.loopexit
add	r0, -2
.LBB155_18:                             // %.loopexit
	inline execute unless score r2 vm_regs = r1 vm_regs run scoreboard players set r0 vm_regs 0
	mov	rax, r0
	ret
.LBB155_19:
	mul	r3, 16843009
.LBB155_20:                             // =>This Inner Loop Header: Depth=1
	mov	r4, r0
	div	r4, 4
	mov	r4, [r4]
	mov	t4, r4
	mov	t5, r3
	call	__mcasm_and_255
	mov	r5, rax
	add	r4, r3
	add	r5, r5
	sub	r4, r5
	mov	r5, r4
	rem	r5, 256
	mov	r6, r4
	div	r6, 256
	rem	r6, 256
	mov	r7, r4
	div	r7, 65536
	rem	r7, 256
	div	r4, 16777216
	rem	r4, 256
	mul	r4, r5
	mul	r4, r6
	mul	r4, r7
	jz	r4, .LBB155_23
// %bb.21:                              //   in Loop: Header=BB155_20 Depth=1
	mov	r4, r1
add	r4, -4
	mov	r5, r1
add	r5, 2147483644
add	r0, 4
	mov	r1, r4
	jg	r5, -2147483645, .LBB155_20
.LBB155_22:                             // %.loopexit6.i
	mov	r1, r4
	jz	r4, .LBB155_33
.LBB155_23:                             // %.loopexit5.i.preheader
	mov	rax, r0
.LBB155_24:                             // %.loopexit5.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r0, rax
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r3, rax
	rem	r3, 4
	div	r3, 2
	mov	r4, rax
	div	r4, 4
	mov	r4, [r4]
	mul	r3, 65535
add	r3, 1
	mul	r3, r0
	div	r4, r3
	rem	r4, 256
	je	r4, r2, .LBB155_81
// %bb.25:                              //   in Loop: Header=BB155_24 Depth=1
add	r1, -1
add	rax, 1
	jnz	r1, .LBB155_24
.LBB155_33:
	mov	rax, 0
	ret
.LBB155_27:
	jge	r6, -2147483391, .LBB155_84
// %bb.28:
sub	rsp, 76
	mov	[rsp+75], x0                    // 4-byte Spill
	mov	[rsp+74], x1                    // 4-byte Spill
	mov	[rsp+73], x2                    // 4-byte Spill
	mov	r1, rsp
	mul	r1, 4
add	r1, 36
	mov	r4, r1
	rem	r4, 4
	jz	r4, .LBB155_36
// %bb.29:                              // %.preheader22.preheader
	mov	r4, rsp
	mul	r4, 4
add	r4, 36
	mov	r1, -1
	sub	r1, r4
	rem	r1, 4
add	r1, 1
	mov	r7, 0
.LBB155_30:                             // =>This Inner Loop Header: Depth=1
	mov	r4, rsp
	mul	r4, 4
add	r4, 36
	add	r4, r7
	mov	t1, r4
	rem	t1, 2
	mul	t1, 255
add	t1, 1
	mov	t2, r4
	rem	t2, 4
	div	r4, 4
	mov	t3, [r4]
	div	t2, 2
	mul	t2, 65535
add	t2, 1
	mul	t2, t1
	mov	t1, t3
	div	t1, t2
	rem	t1, 256
	mov	t4, 0
	sub	t4, t1
	mul	t4, t2
	add	t4, t3
add	r7, 1
	mov	[r4], t4
	jne	r1, r7, .LBB155_30
// %bb.31:                              // %.loopexit7.i
	mov	r1, rsp
	mul	r1, 4
add	r1, 36
	add	r1, r7
	mov	r4, 256
	mov	t1, -2147483391
	sub	t1, r7
	sub	r4, r7
	jl	t1, -2147483643, .LBB155_41
// %bb.32:                              // %.loopexit7.i.thread
	mov	r7, r4
add	r7, -2147483648
	jge	r7, -2147483632, .LBB155_37
	jmp	.LBB155_39
.LBB155_36:
	mov	r4, 256
.LBB155_37:                             // %.preheader.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r7, r4
	mov	t1, r1
add	t1, 4
	mov	t2, r1
	div	t2, 4
	mov	[t2], 0
	mov	t2, r1
add	t2, 8
	div	t1, 4
	mov	[t1], 0
	mov	t1, r1
add	t1, 12
	div	t2, 4
	mov	[t2], 0
add	r1, 16
	div	t1, 4
	mov	[t1], 0
add	r7, 2147483632
add	r4, -16
	jg	r7, -2147483633, .LBB155_37
// %bb.38:
	mov	r7, r4
add	r7, 16
	jle	r7, 19, .LBB155_41
.LBB155_39:                             // %.preheader239
	mov	r7, r1
	mov	t1, r4
.LBB155_40:                             // =>This Inner Loop Header: Depth=1
add	r1, 4
	div	r7, 4
add	r4, -4
	mov	t2, t1
add	t2, 2147483644
	mov	[r7], 0
	mov	r7, r1
	mov	t1, r4
	jg	t2, -2147483645, .LBB155_40
.LBB155_41:                             // %.loopexit5.i6
	jz	r4, .LBB155_44
// %bb.42:                              // %.preheader21.preheader
	mov	r7, r1
.LBB155_43:                             // %.preheader21
                                        // =>This Inner Loop Header: Depth=1
add	r4, -1
add	r7, 1
	mov	t1, r1
	rem	t1, 2
	mul	t1, 255
add	t1, 1
	mov	t2, r1
	rem	t2, 4
	div	r1, 4
	mov	t3, [r1]
	div	t2, 2
	mul	t2, 65535
add	t2, 1
	mul	t2, t1
	mov	t1, t3
	div	t1, t2
	rem	t1, 256
	mov	t4, 0
	sub	t4, t1
	mul	t4, t2
	add	t4, t3
	mov	[r1], t4
	mov	r1, r7
	jnz	r4, .LBB155_43
.LBB155_44:                             // %memset.exit.preheader
	mov	r4, r3
add	r4, -1
	mov	r1, r3
add	r1, -2
	mov	r7, 0
.LBB155_45:                             // %memset.exit
                                        // =>This Inner Loop Header: Depth=1
	mov	t1, r2
	add	t1, r7
	mov	t2, t1
add	t2, 1
	mov	t3, t2
	rem	t3, 2
	mul	t3, 255
add	t3, 1
	mov	t4, t2
	rem	t4, 4
	div	t4, 2
	div	t2, 4
	mov	t2, [t2]
	mul	t4, 65535
add	t4, 1
	mul	t4, t3
	div	t2, t4
	rem	t2, 256
	mov	t3, t1
	rem	t3, 2
	mul	t3, 255
add	t3, 1
	mov	t4, t1
	rem	t4, 4
	div	t4, 2
	div	t1, 4
	mov	t1, [t1]
	mul	t4, 65535
add	t4, 1
	mul	t4, t3
	div	t1, t4
	rem	t1, 256
	mul	t1, 8
	sub	t2, t1
	rem	t2, 256
	mov	t1, rsp
	mul	t1, 4
add	t1, 36
	add	t1, t2
add	r7, 1
	mov	t2, t1
	rem	t2, 2
	mul	t2, 255
add	t2, 1
	mov	t3, t1
	rem	t3, 4
	div	t3, 2
	div	t1, 4
	mov	t4, [t1]
	mul	t3, 65535
add	t3, 1
	mul	t3, t2
	mov	t2, r7
	rem	t2, 256
	mov	t5, t4
	div	t5, t3
	rem	t5, 256
	sub	t2, t5
	mul	t2, t3
	add	t2, t4
	mov	[t1], t2
	jne	r1, r7, .LBB155_45
// %bb.46:
	mov	r1, r2
	add	r1, r4
	mov	r7, r1
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t1, r1
	rem	t1, 4
	div	t1, 2
	mov	t2, r1
	div	t2, 4
	mov	t2, [t2]
	mul	t1, 65535
add	t1, 1
	mul	t1, r7
	div	t2, t1
add	r1, -1
	rem	t2, 256
	mov	r7, r1
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t1, r1
	rem	t1, 4
	div	t1, 2
	div	r1, 4
	mov	r1, [r1]
	mul	t1, 65535
add	t1, 1
	mul	t1, r7
	div	r1, t1
	rem	r1, 256
	mul	r1, 8
	sub	t2, r1
	rem	t2, 256
	mov	r1, rsp
	mul	r1, 4
add	r1, 36
	add	r1, t2
	mov	t1, r1
	div	t1, 4
	mov	t2, [t1]
	mov	r7, r1
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	rem	r1, 4
	div	r1, 2
	mul	r1, 65535
add	r1, 1
	mul	r1, r7
	mov	t3, [t1]
	div	t2, r1
	rem	t2, 256
	mov	r7, r4
	sub	r7, t2
	mov	t2, r4
	rem	t2, 256
	mov	t4, t3
	div	t4, r1
	rem	t4, 256
	sub	t2, t4
	mul	t2, r1
	add	t2, t3
	mov	[t1], t2
	jge	r3, 17, .LBB155_49
// %bb.47:                              // %.preheader14
	mov	rax, 0
	jl	t0, 0, .LBB155_80
// %bb.48:                              // %.preheader13.lr.ph
add	r5, -2147483648
	mov	r1, r4
add	r1, -2147483648
	jmp	.LBB155_68
.LBB155_49:                             // %.preheader19.preheader
	mov	t0, 0
add	r5, -2147483648
	mov	r6, r4
add	r6, -2147483648
.LBB155_50:                             // %.preheader19
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB155_52 Depth 2
                                        //       Child Loop BB155_54 Depth 3
	mov	t3, r0
	jmp	.LBB155_52
.LBB155_51:                             //   in Loop: Header=BB155_52 Depth=2
	mov	r1, r0
	sub	r1, t2
	mov	t3, r1
	mov	t4, t2
add	t4, -2147483648
	add	t3, t1
	jle	r6, t4, .LBB155_56
.LBB155_52:                             //   Parent Loop BB155_50 Depth=1
                                        // =>  This Loop Header: Depth=2
                                        //       Child Loop BB155_54 Depth 3
	mov	r1, t3
add	r1, -2147483648
	jg	r1, r5, .LBB155_65
// %bb.53:                              // %.preheader16.preheader
                                        //   in Loop: Header=BB155_52 Depth=2
	mov	r0, t3
	mov	r1, t3
	add	r1, r3
	mov	t1, 0
.LBB155_54:                             // %.preheader16
                                        //   Parent Loop BB155_50 Depth=1
                                        //     Parent Loop BB155_52 Depth=2
                                        // =>    This Inner Loop Header: Depth=3
	mov	t3, r1
	add	t3, t1
	mov	t2, t3
add	t2, -1
	mov	t4, t2
	rem	t4, 2
	mul	t4, 255
add	t4, 1
	mov	t5, t2
	rem	t5, 4
	div	t5, 2
	div	t2, 4
	mov	t2, [t2]
	mul	t5, 65535
add	t5, 1
	mul	t5, t4
	div	t2, t5
	mov	t4, t3
add	t4, -2
	rem	t2, 256
	mov	t5, t4
	rem	t5, 2
	mul	t5, 255
add	t5, 1
	mov	t6, t4
	rem	t6, 4
	div	t6, 2
	div	t4, 4
	mov	t4, [t4]
	mul	t6, 65535
add	t6, 1
	mul	t6, t5
	div	t4, t6
	rem	t4, 256
	mul	t4, 8
	sub	t2, t4
	rem	t2, 256
	mov	t4, rsp
	mul	t4, 4
add	t4, 36
	add	t4, t2
	mov	t5, t4
	rem	t5, 2
	mul	t5, 255
add	t5, 1
	mov	t6, t4
	rem	t6, 4
	div	t6, 2
	div	t4, 4
	mov	t2, [t4]
	mul	t6, 65535
add	t6, 1
	mul	t6, t5
	div	t2, t6
	rem	t2, 256
	add	t1, r4
add	t3, 2147483647
	rem	t2, 256
	jg	t3, r5, .LBB155_51
// %bb.55:                              // %.preheader16
                                        //   in Loop: Header=BB155_54 Depth=3
	jz	t2, .LBB155_54
	jmp	.LBB155_51
.LBB155_56:                             //   in Loop: Header=BB155_50 Depth=1
	mov	x1, t0
	add	x1, r0
	sub	x1, t2
	mov	x0, r2
	add	x0, t0
	add	x1, t1
	mov	t4, x1
	mov	t5, x0
	call	__mcasm_and_255
	mov	x2, rax
	mov	t4, x1
	add	t4, x0
	sub	t4, x2
	rem	t4, 4
	mov	t3, x0
	div	t3, 4
	jnz	t4, .LBB155_58
// %bb.57:                              // %.preheader.i10.preheader
                                        //   in Loop: Header=BB155_50 Depth=1
	mov	t4, x1
	div	t4, 4
	mov	t4, [t4]
	mov	t5, [t3]
	je	t4, t5, .LBB155_62
.LBB155_58:                             // %.loopexit7.i9
                                        //   in Loop: Header=BB155_50 Depth=1
	mov	t4, x1
	rem	t4, 2
	mul	t4, 255
add	t4, 1
	mov	t5, x1
	rem	t5, 4
	div	t5, 2
	mov	t6, x1
	div	t6, 4
	mov	t6, [t6]
	mul	t5, 65535
add	t5, 1
	mul	t5, t4
	div	t6, t5
	rem	t6, 256
	mov	t4, x0
	rem	t4, 2
	mul	t4, 255
add	t4, 1
	mov	t5, x0
	rem	t5, 4
	div	t5, 2
	mov	t3, [t3]
	mul	t5, 65535
add	t5, 1
	mul	t5, t4
	div	t3, t5
	rem	t3, 256
	jne	t6, t3, .LBB155_64
// %bb.59:                              // %.loopexit7.i9.1
                                        //   in Loop: Header=BB155_50 Depth=1
	mov	t3, x1
add	t3, 1
	mov	t4, x0
add	t4, 1
	mov	t5, t3
	rem	t5, 2
	mul	t5, 255
add	t5, 1
	mov	t6, t3
	rem	t6, 4
	div	t6, 2
	div	t3, 4
	mov	t3, [t3]
	mul	t6, 65535
add	t6, 1
	mul	t6, t5
	div	t3, t6
	rem	t3, 256
	mov	t5, t4
	rem	t5, 2
	mul	t5, 255
add	t5, 1
	mov	t6, t4
	rem	t6, 4
	div	t6, 2
	div	t4, 4
	mov	t4, [t4]
	mul	t6, 65535
add	t6, 1
	mul	t6, t5
	div	t4, t6
	rem	t4, 256
	jne	t3, t4, .LBB155_64
// %bb.60:                              // %.loopexit7.i9.2
                                        //   in Loop: Header=BB155_50 Depth=1
	mov	t3, x1
add	t3, 2
	mov	t4, x0
add	t4, 2
	mov	t5, t3
	rem	t5, 2
	mul	t5, 255
add	t5, 1
	mov	t6, t3
	rem	t6, 4
	div	t6, 2
	div	t3, 4
	mov	t3, [t3]
	mul	t6, 65535
add	t6, 1
	mul	t6, t5
	div	t3, t6
	rem	t3, 256
	mov	t5, t4
	rem	t5, 2
	mul	t5, 255
add	t5, 1
	mov	t6, t4
	rem	t6, 4
	div	t6, 2
	div	t4, 4
	mov	t4, [t4]
	mul	t6, 65535
add	t6, 1
	mul	t6, t5
	div	t4, t6
	rem	t4, 256
	jne	t3, t4, .LBB155_64
// %bb.61:                              // %.loopexit7.i9.3
                                        //   in Loop: Header=BB155_50 Depth=1
add	x1, 3
add	x0, 3
	mov	t3, x1
	rem	t3, 2
	mul	t3, 255
add	t3, 1
	mov	t4, x1
	rem	t4, 4
	div	t4, 2
	div	x1, 4
	mov	t5, [x1]
	mul	t4, 65535
add	t4, 1
	mul	t4, t3
	div	t5, t4
	rem	t5, 256
	mov	t3, x0
	rem	t3, 2
	mul	t3, 255
add	t3, 1
	mov	t4, x0
	rem	t4, 4
	div	t4, 2
	div	x0, 4
	mov	t6, [x0]
	mul	t4, 65535
add	t4, 1
	mul	t4, t3
	div	t6, t4
	rem	t6, 256
	jne	t5, t6, .LBB155_64
.LBB155_62:                             // %memcmp.exit12.thread
                                        //   in Loop: Header=BB155_50 Depth=1
	mov	[rsp+8], t2                     // 4-byte Spill
	mov	[rsp+7], r6                     // 4-byte Spill
	mov	x1, t0
	mov	[rsp+6], r7                     // 4-byte Spill
	mov	[rsp+5], r5                     // 4-byte Spill
	mov	[rsp+4], r3                     // 4-byte Spill
	mov	[rsp+3], r0                     // 4-byte Spill
	mov	[rsp+2], t1                     // 4-byte Spill
	add	r1, t1
	mov	[rsp], r1                       // 4-byte Spill
	mov	r0, r1
	mov	[rsp+1], r2                     // 4-byte Spill
	mov	r1, r2
	mov	x0, r4
	mov	r2, r4
	call	memcmp
	jz	rax, .LBB155_83
// %bb.63:                              //   in Loop: Header=BB155_50 Depth=1
	mov	r0, x1
add	r0, -2147483648
	mov	r4, x0
	mov	r1, x0
	inline execute unless score r0 vm_regs matches ..-2147483645 run scoreboard players operation r1 vm_regs = x1 vm_regs
add	r1, -4
	mov	t0, r1
	mov	r0, [rsp+3]                     // 4-byte Reload
	mov	r2, [rsp+1]                     // 4-byte Reload
	mov	r3, [rsp+4]                     // 4-byte Reload
	mov	r5, [rsp+5]                     // 4-byte Reload
	mov	r7, [rsp+6]                     // 4-byte Reload
	mov	r6, [rsp+7]                     // 4-byte Reload
	mov	t1, [rsp+2]                     // 4-byte Reload
	mov	t2, [rsp+8]                     // 4-byte Reload
.LBB155_64:                             // %memcmp.exit12
                                        //   in Loop: Header=BB155_50 Depth=1
	add	r0, r7
	sub	r0, t2
	add	r0, t1
	jmp	.LBB155_50
.LBB155_65:
	mov	rax, 0
	jmp	.LBB155_80
.LBB155_66:                             // %memcmp.exit
                                        //   in Loop: Header=BB155_68 Depth=1
	add	r0, r7
.LBB155_67:                             //   in Loop: Header=BB155_68 Depth=1
	mov	r3, r0
add	r3, -2147483648
	jg	r3, r5, .LBB155_80
.LBB155_68:                             // %.preheader13
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB155_77 Depth 2
                                        //     Child Loop BB155_74 Depth 2
	add	r0, r4
	mov	r3, r0
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	t0, r0
	rem	t0, 4
	div	t0, 2
	mov	t1, r0
	div	t1, 4
	mov	t1, [t1]
	mul	t0, 65535
add	t0, 1
	mul	t0, r3
	div	t1, t0
	mov	r3, r0
add	r3, -1
	rem	t1, 256
	mov	t0, r3
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t2, r3
	rem	t2, 4
	div	t2, 2
	div	r3, 4
	mov	r3, [r3]
	mul	t2, 65535
add	t2, 1
	mul	t2, t0
	div	r3, t2
	rem	r3, 256
	mul	r3, 8
	sub	t1, r3
	rem	t1, 256
	mov	r3, rsp
	mul	r3, 4
add	r3, 36
	add	r3, t1
	mov	t0, r3
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r3
	rem	t1, 4
	div	t1, 2
	div	r3, 4
	mov	r3, [r3]
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	div	r3, t1
	rem	r3, 256
	mov	t0, r0
add	t0, -2147483648
	rem	r3, 256
	jg	t0, r5, .LBB155_70
// %bb.69:                              // %.preheader13
                                        //   in Loop: Header=BB155_68 Depth=1
	jz	r3, .LBB155_68
.LBB155_70:                             //   in Loop: Header=BB155_68 Depth=1
	sub	r0, r3
add	r3, -2147483648
	jg	r1, r3, .LBB155_67
// %bb.71:                              //   in Loop: Header=BB155_68 Depth=1
	mov	t2, r4
	mov	t0, r0
	mov	r3, r2
	jge	r6, -2147483643, .LBB155_73
.LBB155_72:                             // %.loopexit8.i
                                        //   in Loop: Header=BB155_68 Depth=1
	mov	t1, t2
	jnz	t2, .LBB155_74
	jmp	.LBB155_79
.LBB155_73:                             //   in Loop: Header=BB155_68 Depth=1
	mov	t4, r0
	mov	t5, r2
	call	__mcasm_and_255
	mov	r3, rax
	mov	rax, 0
	mov	t2, r0
	add	t2, r2
	sub	t2, r3
	rem	t2, 4
	mov	t1, r4
	mov	r3, r2
	mov	t0, r0
	jz	t2, .LBB155_76
.LBB155_74:                             // %.loopexit7.i7
                                        //   Parent Loop BB155_68 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	t2, t0
	rem	t2, 2
	mul	t2, 255
add	t2, 1
	mov	t3, t0
	rem	t3, 4
	div	t3, 2
	mov	t4, t0
	div	t4, 4
	mov	t4, [t4]
	mul	t3, 65535
add	t3, 1
	mul	t3, t2
	div	t4, t3
	mov	t2, r3
	rem	t2, 2
	mul	t2, 255
add	t2, 1
	mov	t3, r3
	rem	t3, 4
	div	t3, 2
	mul	t3, 65535
	mov	t5, r3
	div	t5, 4
	mov	t5, [t5]
add	t3, 1
	mul	t3, t2
	rem	t4, 256
	div	t5, t3
	rem	t5, 256
	jne	t4, t5, .LBB155_66
// %bb.75:                              //   in Loop: Header=BB155_74 Depth=2
add	t1, -1
add	t0, 1
add	r3, 1
	jnz	t1, .LBB155_74
	jmp	.LBB155_79
.LBB155_76:                             // %.preheader.i8.preheader
                                        //   in Loop: Header=BB155_68 Depth=1
	mov	r3, r2
	mov	t0, r0
	mov	t1, r4
.LBB155_77:                             // %.preheader.i8
                                        //   Parent Loop BB155_68 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	t2, t0
	div	t2, 4
	mov	t2, [t2]
	mov	t3, r3
	div	t3, 4
	mov	t3, [t3]
	jne	t2, t3, .LBB155_74
// %bb.78:                              //   in Loop: Header=BB155_77 Depth=2
add	t0, 4
	mov	t2, t1
add	t2, -4
	mov	t3, t1
add	t3, 2147483644
add	r3, 4
	mov	t1, t2
	jg	t3, -2147483645, .LBB155_77
	jmp	.LBB155_72
.LBB155_79:
	mov	rax, r0
.LBB155_80:                             // %memcmp.exit.thread
	mov	x2, [rsp+73]                    // 4-byte Reload
	mov	x1, [rsp+74]                    // 4-byte Reload
	mov	x0, [rsp+75]                    // 4-byte Reload
add	rsp, 76
.LBB155_81:                             // %memchr.exit
	ret
.LBB155_83:                             // %memcmp.exit.thread.loopexit4
	mov	rax, [rsp]                      // 4-byte Reload
	jmp	.LBB155_80
.LBB155_84:
	call	two_way_long_needle
	ret
// -- End function
// -- Begin function memmove
memmove:                                // @memmove
// %bb.0:
	mov	r4, r0
add	r4, -2147483648
	mov	r3, r1
add	r3, -2147483648
	jge	r3, r4, .LBB156_8
// %bb.1:
	mov	r3, r1
	add	r3, r2
	mov	r5, r3
add	r5, -2147483648
	jge	r4, r5, .LBB156_8
// %bb.2:
	mov	r4, r0
	mov	r5, r2
add	r5, -2147483648
	add	r4, r2
	jl	r5, -2147483644, .LBB156_5
// %bb.3:
	mov	t4, r3
	mov	t5, r4
	call	__mcasm_and_255
	mov	r5, rax
	mov	r6, r3
	add	r6, r4
	sub	r6, r5
	rem	r6, 4
	jnz	r6, .LBB156_6
.LBB156_4:                              // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r5, r2
add	r2, -4
	mov	r3, r2
	add	r3, r1
	mov	r4, r3
	div	r4, 4
	mov	r6, [r4]
	mov	r4, r2
	add	r4, r0
	mov	r7, r4
	div	r7, 4
add	r5, 2147483644
	mov	[r7], r6
	jg	r5, -2147483645, .LBB156_4
.LBB156_5:                              // %.loopexit9
	jz	r2, .LBB156_20
.LBB156_6:                              // %.preheader56
add	r3, -1
add	r4, -1
.LBB156_7:                              // =>This Inner Loop Header: Depth=1
add	r2, -1
	mov	r1, r3
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r5, r3
	rem	r5, 4
	div	r5, 2
	mov	r6, r3
	div	r6, 4
	mov	r6, [r6]
	mul	r5, 65535
add	r5, 1
	mul	r5, r1
	div	r6, r5
	rem	r6, 256
	mov	r1, r4
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r5, r4
	rem	r5, 4
	div	r5, 2
	mov	r7, r4
	div	r7, 4
	mov	t0, [r7]
	mul	r5, 65535
add	r5, 1
	mul	r5, r1
	rem	r6, 256
	mov	r1, t0
	div	r1, r5
	rem	r1, 256
	sub	r6, r1
	mul	r6, r5
	add	r6, t0
	mov	[r7], r6
add	r3, -1
add	r4, -1
	jnz	r2, .LBB156_7
	jmp	.LBB156_20
.LBB156_8:
	mov	r3, r2
add	r3, -2147483648
	jge	r3, -2147483644, .LBB156_10
// %bb.9:
	mov	r3, r0
	jmp	.LBB156_17
.LBB156_10:
	mov	t4, r1
	mov	t5, r0
	call	__mcasm_and_255
	mov	r4, rax
	mov	r5, r1
	add	r5, r0
	sub	r5, r4
	rem	r5, 4
	jz	r5, .LBB156_12
// %bb.11:
	mov	r3, r0
	jmp	.LBB156_18
.LBB156_12:
	jl	r3, -2147483632, .LBB156_13
// %bb.21:
	mov	r3, r0
.LBB156_22:                             // %.preheader12
                                        // =>This Inner Loop Header: Depth=1
	mov	r4, r2
	mov	r5, r1
	mov	r6, r1
	div	r6, 4
	mov	r6, [r6]
add	r5, 4
	mov	r7, r3
add	r7, 4
	mov	t0, r3
	div	t0, 4
	mov	[t0], r6
	mov	r6, r1
	div	r5, 4
	mov	r5, [r5]
add	r6, 8
	mov	t0, r3
add	t0, 8
	div	r7, 4
	mov	[r7], r5
	mov	r5, r1
	div	r6, 4
	mov	r6, [r6]
add	r5, 12
	mov	r7, r3
add	r7, 12
	div	t0, 4
	mov	[t0], r6
	div	r5, 4
	mov	r5, [r5]
add	r1, 16
add	r3, 16
	div	r7, 4
	mov	[r7], r5
add	r4, 2147483632
add	r2, -16
	jg	r4, -2147483633, .LBB156_22
// %bb.14:
	jge	r2, 4, .LBB156_15
	jmp	.LBB156_17
.LBB156_13:
	mov	r3, r0
.LBB156_15:                             // %.preheader66
	mov	r6, r1
	mov	r4, r3
	mov	r5, r2
.LBB156_16:                             // =>This Inner Loop Header: Depth=1
add	r1, 4
	div	r6, 4
	mov	r6, [r6]
add	r3, 4
	div	r4, 4
add	r2, -4
	mov	r7, r5
add	r7, 2147483644
	mov	[r4], r6
	mov	r6, r1
	mov	r4, r3
	mov	r5, r2
	jg	r7, -2147483645, .LBB156_16
.LBB156_17:                             // %.loopexit11
	jz	r2, .LBB156_20
.LBB156_18:                             // %.preheader61
	mov	r4, r1
	mov	r5, r3
.LBB156_19:                             // =>This Inner Loop Header: Depth=1
add	r2, -1
add	r4, 1
	mov	r6, r1
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r1
	rem	r7, 4
	div	r7, 2
	div	r1, 4
	mov	r1, [r1]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	div	r1, r7
	rem	r1, 256
add	r5, 1
	mov	r6, r3
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r3
	rem	r7, 4
	div	r7, 2
	div	r3, 4
	mov	t0, [r3]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	rem	r1, 256
	mov	r6, t0
	div	r6, r7
	rem	r6, 256
	sub	r1, r6
	mul	r1, r7
	add	r1, t0
	mov	[r3], r1
	mov	r1, r4
	mov	r3, r5
	jnz	r2, .LBB156_19
.LBB156_20:                             // %.loopexit
	mov	rax, r0
	ret
// -- End function
// -- Begin function mempcpy
mempcpy:                                // @mempcpy
// %bb.0:
	mov	r3, r2
add	r3, -2147483648
	jl	r3, -2147483644, .LBB157_7
// %bb.1:
	mov	t4, r1
	mov	t5, r0
	call	__mcasm_and_255
	mov	r4, rax
	mov	r5, r1
	add	r5, r0
	sub	r5, r4
	rem	r5, 4
	jnz	r5, .LBB157_8
// %bb.2:
	jl	r3, -2147483632, .LBB157_5
.LBB157_3:                              // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r3, r2
	mov	r4, r1
	mov	r5, r1
	div	r5, 4
	mov	r5, [r5]
add	r4, 4
	mov	r6, r0
add	r6, 4
	mov	r7, r0
	div	r7, 4
	mov	[r7], r5
	mov	r5, r1
	div	r4, 4
	mov	r4, [r4]
add	r5, 8
	mov	r7, r0
add	r7, 8
	div	r6, 4
	mov	[r6], r4
	mov	r4, r1
	div	r5, 4
	mov	r5, [r5]
add	r4, 12
	mov	r6, r0
add	r6, 12
	div	r7, 4
	mov	[r7], r5
	div	r4, 4
	mov	r4, [r4]
add	r1, 16
add	r0, 16
	div	r6, 4
	mov	[r6], r4
add	r3, 2147483632
add	r2, -16
	jg	r3, -2147483633, .LBB157_3
// %bb.4:
	jl	r2, 4, .LBB157_7
.LBB157_5:                              // %.preheader35
	mov	r5, r1
	mov	r3, r0
	mov	r4, r2
.LBB157_6:                              // =>This Inner Loop Header: Depth=1
add	r1, 4
	div	r5, 4
	mov	r5, [r5]
add	r0, 4
	div	r3, 4
add	r2, -4
	mov	r6, r4
add	r6, 2147483644
	mov	[r3], r5
	mov	r5, r1
	mov	r3, r0
	mov	r4, r2
	jg	r6, -2147483645, .LBB157_6
.LBB157_7:                              // %.loopexit4
	jz	r2, .LBB157_10
.LBB157_8:                              // %.preheader32
	mov	r4, r0
	mov	r3, r1
.LBB157_9:                              // =>This Inner Loop Header: Depth=1
add	r2, -1
add	r3, 1
	mov	r5, r1
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r1
	rem	r6, 4
	div	r6, 2
	div	r1, 4
	mov	r1, [r1]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r1, r6
	rem	r1, 256
add	r0, 1
	mov	r5, r4
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r4
	rem	r6, 4
	div	r6, 2
	div	r4, 4
	mov	r7, [r4]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	rem	r1, 256
	mov	r5, r7
	div	r5, r6
	rem	r5, 256
	sub	r1, r5
	mul	r1, r6
	add	r1, r7
	mov	[r4], r1
	mov	r1, r3
	mov	r4, r0
	jnz	r2, .LBB157_9
.LBB157_10:                             // %.loopexit
	mov	rax, r0
	ret
// -- End function
// -- Begin function memrchr
memrchr:                                // @memrchr
// %bb.0:
	mov	r4, r2
	add	r4, r0
	rem	r4, 4
	mov	r3, r2
	sub	r3, r4
	mov	r5, 0
	rem	r1, 256
	mov	r6, r0
.LBB158_1:                              // =>This Inner Loop Header: Depth=1
	mov	r4, r0
	mov	r7, r2
	add	r7, r6
	rem	r7, 4
	add	r4, r2
	jz	r7, .LBB158_4
// %bb.2:                               //   in Loop: Header=BB158_1 Depth=1
	je	r2, r5, .LBB158_3
// %bb.13:                              //   in Loop: Header=BB158_1 Depth=1
add	r4, -1
	mov	r7, r4
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r4
	rem	t0, 4
	div	t0, 2
	div	r4, 4
	mov	r4, [r4]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	div	r4, t0
	rem	r4, 256
add	r5, 1
add	r0, -1
add	r6, -1
	jne	r4, r1, .LBB158_1
// %bb.14:                              // %..loopexit.loopexit1_crit_edge
	add	r0, r2
	mov	rax, r0
	ret
.LBB158_4:
	mov	r5, r3
add	r5, -2147483648
	jl	r5, -2147483644, .LBB158_9
// %bb.5:
	mov	r6, r1
	mul	r6, 16843009
	mov	r5, 0
.LBB158_6:                              // =>This Inner Loop Header: Depth=1
	mov	r7, r2
	add	r7, r5
	add	r7, r0
add	r7, -4
	div	r7, 4
	mov	r7, [r7]
	mov	t4, r7
	mov	t5, r6
	call	__mcasm_and_255
	mov	t0, rax
	add	r7, r6
	add	t0, t0
	sub	r7, t0
	mov	t0, r7
	rem	t0, 256
	mov	t1, r7
	div	t1, 256
	rem	t1, 256
	mov	t2, r7
	div	t2, 65536
	rem	t2, 256
	div	r7, 16777216
	rem	r7, 256
	mul	r7, t0
	mul	r7, t1
	mul	r7, t2
	jz	r7, .LBB158_16
// %bb.7:                               //   in Loop: Header=BB158_6 Depth=1
add	r5, -4
	mov	r7, r3
	add	r7, r5
	mov	t0, r7
add	t0, -2147483648
	jg	t0, -2147483645, .LBB158_6
// %bb.8:                               // %._crit_edge
	add	r4, r5
	mov	r3, r7
.LBB158_9:
add	r4, -1
	mov	r0, 0
	jz	r3, .LBB158_15
.LBB158_10:                             // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r2, r4
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r5, r4
	rem	r5, 4
	div	r5, 2
	mov	r6, r4
	div	r6, 4
	mov	r6, [r6]
	mul	r5, 65535
add	r5, 1
	mul	r5, r2
	div	r6, r5
	rem	r6, 256
	je	r6, r1, .LBB158_11
// %bb.12:                              //   in Loop: Header=BB158_10 Depth=1
add	r3, -1
add	r4, -1
	jnz	r3, .LBB158_10
.LBB158_15:                             // %.loopexit
	mov	rax, r0
	ret
.LBB158_3:
	mov	rax, 0
	ret
.LBB158_11:
	mov	rax, r4
	ret
.LBB158_16:                             // %split
	add	r4, r5
	add	r3, r5
add	r4, -1
	mov	r0, 0
	jnz	r3, .LBB158_10
	jmp	.LBB158_15
// -- End function
// -- Begin function rawmemchr
rawmemchr:                              // @rawmemchr
// %bb.0:
	mov	r2, r0
	rem	r2, 4
	rem	r1, 256
	jz	r2, .LBB159_4
// %bb.1:
	mov	r2, r0
add	r2, 1
.LBB159_2:                              // =>This Inner Loop Header: Depth=1
	mov	r3, r0
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r0
	rem	r4, 4
	div	r4, 2
	mov	r5, r0
	div	r5, 4
	mov	r5, [r5]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	div	r5, r4
	rem	r5, 256
	je	r5, r1, .LBB159_7
// %bb.3:                               //   in Loop: Header=BB159_2 Depth=1
add	r0, 1
	mov	r3, r2
	rem	r3, 4
add	r2, 1
	jnz	r3, .LBB159_2
.LBB159_4:                              // %.loopexit2
	mov	r2, r1
	mul	r2, 16843009
add	r0, -5
.LBB159_5:                              // =>This Inner Loop Header: Depth=1
	mov	r3, r0
add	r3, 5
	div	r3, 4
	mov	r3, [r3]
	mov	t4, r3
	mov	t5, r2
	call	__mcasm_and_255
	mov	r4, rax
	add	r3, r2
	add	r4, r4
	sub	r3, r4
	mov	r4, r3
	rem	r4, 256
	mov	r5, r3
	div	r5, 256
	rem	r5, 256
	mov	r6, r3
	div	r6, 65536
	rem	r6, 256
	div	r3, 16777216
	rem	r3, 256
	mul	r3, r4
	mul	r3, r5
	mul	r3, r6
add	r0, 4
	jnz	r3, .LBB159_5
.LBB159_6:                              // =>This Inner Loop Header: Depth=1
add	r0, 1
	mov	r2, r0
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r0
	rem	r3, 4
	div	r3, 2
	mov	r4, r0
	div	r4, 4
	mov	r4, [r4]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	div	r4, r3
	rem	r4, 256
	jne	r4, r1, .LBB159_6
.LBB159_7:                              // %.loopexit
	mov	rax, r0
	ret
// -- End function
// -- Begin function rindex
rindex:                                 // @rindex
// %bb.0:
sub	rsp, 2
	mov	[rsp+1], x0                     // 4-byte Spill
	mov	[rsp], x1                       // 4-byte Spill
	mov	x1, r1
	rem	x1, 256
	jz	x1, .LBB160_3
// %bb.1:
	mov	r1, x1
	div	r1, 128
	rem	r1, 2
	mul	r1, 128
	add	r1, r1
	sub	x1, r1
	mov	rax, 0
.LBB160_2:                              // =>This Inner Loop Header: Depth=1
	mov	x0, rax
	mov	r1, x1
	call	strchr
	mov	r0, rax
add	r0, 1
	jnz	rax, .LBB160_2
	jmp	.LBB160_11
.LBB160_3:
	mov	r1, r0
	rem	r1, 4
	jz	r1, .LBB160_8
// %bb.4:                               // %.preheader2.i.i.preheader
	mov	r1, r0
add	r1, 1
.LBB160_5:                              // %.preheader2.i.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r2, r0
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r0
	rem	r3, 4
	div	r3, 2
	mov	r4, r0
	div	r4, 4
	mov	r4, [r4]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	div	r4, r3
	rem	r4, 256
	jz	r4, .LBB160_6
// %bb.7:                               //   in Loop: Header=BB160_5 Depth=1
add	r0, 1
	mov	r2, r1
	rem	r2, 4
add	r1, 1
	jnz	r2, .LBB160_5
.LBB160_8:                              // %.loopexit4.i.i.preheader
add	r0, -5
	mov	x0, r0
.LBB160_9:                              // %.loopexit4.i.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r0, x0
add	r0, 5
	div	r0, 4
	mov	r0, [r0]
	mov	r1, r0
	rem	r1, 256
	mov	r2, r0
	div	r2, 256
	rem	r2, 256
	mov	r3, r0
	div	r3, 65536
	rem	r3, 256
	div	r0, 16777216
	rem	r0, 256
	mul	r0, r1
	mul	r0, r2
	mul	r0, r3
add	x0, 4
	jnz	r0, .LBB160_9
.LBB160_10:                             // %.preheader.i.i
                                        // =>This Inner Loop Header: Depth=1
add	x0, 1
	mov	r0, x0
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r1, x0
	rem	r1, 4
	div	r1, 2
	mov	r2, x0
	div	r2, 4
	mov	r2, [r2]
	mul	r1, 65535
add	r1, 1
	mul	r1, r0
	div	r2, r1
	rem	r2, 256
	jnz	r2, .LBB160_10
	jmp	.LBB160_11
.LBB160_6:
	mov	x0, r0
.LBB160_11:                             // %strrchr.exit
	mov	rax, x0
	mov	x1, [rsp]                       // 4-byte Reload
	mov	x0, [rsp+1]                     // 4-byte Reload
add	rsp, 2
	ret
// -- End function
// -- Begin function stpcpy
stpcpy:                                 // @stpcpy
// %bb.0:
	mov	t4, r1
	mov	t5, r0
	call	__mcasm_and_255
	mov	r2, rax
	mov	r3, r1
	add	r3, r0
	sub	r3, r2
	rem	r3, 4
	jz	r3, .LBB161_2
.LBB161_5:
	mov	rax, r0
	jmp	.LBB161_6
.LBB161_2:
	mov	r2, r1
	div	r2, 4
	mov	r2, [r2]
	mov	r3, r2
	rem	r3, 256
	mov	r4, r2
	div	r4, 256
	rem	r4, 256
	mov	r5, r2
	div	r5, 65536
	rem	r5, 256
	mov	r6, r2
	div	r6, 16777216
	rem	r6, 256
	mul	r6, r3
	mul	r6, r4
	mul	r6, r5
	jz	r6, .LBB161_5
// %bb.3:                               // %.preheader.preheader
	mov	rax, r0
.LBB161_4:                              // %.preheader
                                        // =>This Inner Loop Header: Depth=1
add	r1, 4
	div	r0, 4
	mov	[r0], r2
	mov	r0, r1
	div	r0, 4
	mov	r2, [r0]
add	rax, 4
	mov	r0, r2
	rem	r0, 256
	mov	r3, r2
	div	r3, 256
	rem	r3, 256
	mov	r4, r2
	div	r4, 65536
	rem	r4, 256
	mov	r5, r2
	div	r5, 16777216
	rem	r5, 256
	mul	r5, r0
	mul	r5, r3
	mul	r5, r4
	mov	r0, rax
	jnz	r5, .LBB161_4
.LBB161_6:                              // %.loopexit.preheader
add	rax, -1
	mov	r0, r1
.LBB161_7:                              // %.loopexit
                                        // =>This Inner Loop Header: Depth=1
add	rax, 1
add	r0, 1
	mov	r2, r1
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r1
	rem	r3, 4
	div	r3, 2
	div	r1, 4
	mov	r4, [r1]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	div	r4, r3
	rem	r4, 256
	mov	r1, rax
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, rax
	rem	r2, 4
	div	r2, 2
	mov	r3, rax
	div	r3, 4
	mov	r5, [r3]
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	mov	r1, r4
	rem	r1, 256
	mov	r6, r5
	div	r6, r2
	rem	r6, 256
	sub	r1, r6
	mul	r1, r2
	add	r1, r5
	mov	[r3], r1
	mov	r1, r0
	jnz	r4, .LBB161_7
// %bb.8:
	ret
// -- End function
// -- Begin function stpncpy
stpncpy:                                // @stpncpy
// %bb.0:
	mov	r3, r2
add	r3, -2147483648
	jl	r3, -2147483644, .LBB162_1
// %bb.2:
	mov	t4, r1
	mov	t5, r0
	call	__mcasm_and_255
	mov	r3, rax
	mov	r4, r1
	add	r4, r0
	sub	r4, r3
	rem	r4, 4
	jnz	r4, .LBB162_1
.LBB162_3:                              // %.preheader5
                                        // =>This Inner Loop Header: Depth=1
	mov	r3, r1
	div	r3, 4
	mov	r5, [r3]
	mov	r3, r5
	rem	r3, 256
	mov	r4, r5
	div	r4, 256
	rem	r4, 256
	mov	r6, r5
	div	r6, 65536
	rem	r6, 256
	mov	r7, r5
	div	r7, 16777216
	rem	r7, 256
	mul	r7, r3
	mul	r7, r4
	mul	r7, r6
	jz	r7, .LBB162_1
// %bb.4:                               //   in Loop: Header=BB162_3 Depth=1
	mov	r4, r2
add	r4, -4
add	r1, 4
	mov	r3, r0
add	r3, 4
	div	r0, 4
	mov	r6, r2
add	r6, 2147483644
	mov	[r0], r5
	mov	r0, r3
	mov	r2, r4
	jg	r6, -2147483645, .LBB162_3
	jmp	.LBB162_5
.LBB162_1:
	mov	r3, r0
	mov	r4, r2
.LBB162_5:                              // %.loopexit6.preheader
	mov	r0, 0
.LBB162_6:                              // %.loopexit6
                                        // =>This Inner Loop Header: Depth=1
	je	r4, r0, .LBB162_12
// %bb.7:                               //   in Loop: Header=BB162_6 Depth=1
	mov	r2, r1
	add	r2, r0
	mov	r5, r2
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r2
	rem	r6, 4
	div	r6, 2
	div	r2, 4
	mov	r2, [r2]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r2, r6
	mov	r5, r3
	add	r5, r0
	rem	r2, 256
	mov	r6, r5
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r5
	rem	r7, 4
	div	r7, 2
	div	r5, 4
	mov	t0, [r5]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	mov	r6, r2
	rem	r6, 256
	mov	t1, t0
	div	t1, r7
	rem	t1, 256
	sub	r6, t1
	mul	r6, r7
	add	r6, t0
	mov	[r5], r6
add	r0, 1
	jnz	r2, .LBB162_6
// %bb.8:
	mov	rax, r3
	add	rax, r0
	mov	r1, rax
add	r1, -1
	je	r4, r0, .LBB162_14
// %bb.9:                               // %.preheader.preheader
	sub	r4, r0
	mov	r2, 0
.LBB162_10:                             // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r5, r3
	add	r5, r2
	add	r5, r0
	mov	r6, r5
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r5
	rem	r7, 4
	div	r5, 4
	mov	t0, [r5]
	div	r7, 2
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	mov	r6, t0
	div	r6, r7
	rem	r6, 256
	mov	t1, 0
	sub	t1, r6
	mul	t1, r7
	add	t1, t0
add	r2, 1
	mov	[r5], t1
	jne	r4, r2, .LBB162_10
// %bb.11:                              // %.loopexit.loopexit
	add	r3, r0
	add	r3, r2
	jmp	.LBB162_13
.LBB162_12:                             // %.loopexit.loopexit1
	add	r3, r0
	mov	r1, 0
.LBB162_13:                             // %.loopexit
	mov	rax, r3
.LBB162_14:                             // %.loopexit
	inline execute unless score r1 vm_regs matches 0 run scoreboard players operation rax vm_regs = r1 vm_regs
	ret
// -- End function
// -- Begin function strcat
strcat:                                 // @strcat
// %bb.0:
	mov	r3, r0
	rem	r3, 4
	mov	r2, r0
	jz	r3, .LBB163_4
// %bb.1:                               // %.preheader2.preheader
	mov	r3, r0
add	r3, 1
	mov	r2, r0
.LBB163_2:                              // %.preheader2
                                        // =>This Inner Loop Header: Depth=1
	mov	r4, r2
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r2
	rem	r5, 4
	div	r5, 2
	mov	r6, r2
	div	r6, 4
	mov	r6, [r6]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	r6, r5
	rem	r6, 256
	jz	r6, .LBB163_8
// %bb.3:                               //   in Loop: Header=BB163_2 Depth=1
add	r2, 1
	mov	r4, r3
	rem	r4, 4
add	r3, 1
	jnz	r4, .LBB163_2
.LBB163_4:                              // %.loopexit4
	mov	r3, r2
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r2
	rem	r4, 4
	div	r4, 2
	mov	r5, r2
	div	r5, 4
	mov	r5, [r5]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	div	r5, r4
	rem	r5, 256
	jz	r5, .LBB163_8
// %bb.5:                               // %.preheader1.preheader
add	r2, -5
.LBB163_6:                              // %.preheader1
                                        // =>This Inner Loop Header: Depth=1
	mov	r3, r2
add	r3, 5
	div	r3, 4
	mov	r3, [r3]
	mov	r4, r3
	rem	r4, 256
	mov	r5, r3
	div	r5, 256
	rem	r5, 256
	mov	r6, r3
	div	r6, 65536
	rem	r6, 256
	div	r3, 16777216
	rem	r3, 256
	mul	r3, r4
	mul	r3, r5
	mul	r3, r6
add	r2, 4
	jnz	r3, .LBB163_6
.LBB163_7:                              // %.preheader
                                        // =>This Inner Loop Header: Depth=1
add	r2, 1
	mov	r3, r2
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r2
	rem	r4, 4
	div	r4, 2
	mov	r5, r2
	div	r5, 4
	mov	r5, [r5]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	div	r5, r4
	rem	r5, 256
	jnz	r5, .LBB163_7
.LBB163_8:                              // %.loopexit
	mov	t4, r2
	mov	t5, r1
	call	__mcasm_and_255
	mov	r3, rax
	mov	r4, r2
	add	r4, r1
	sub	r4, r3
	rem	r4, 4
	jz	r4, .LBB163_10
.LBB163_13:
	mov	r3, r2
	jmp	.LBB163_14
.LBB163_10:
	mov	r3, r1
	div	r3, 4
	mov	r4, [r3]
	mov	r3, r4
	rem	r3, 256
	mov	r5, r4
	div	r5, 256
	rem	r5, 256
	mov	r6, r4
	div	r6, 65536
	rem	r6, 256
	mov	r7, r4
	div	r7, 16777216
	rem	r7, 256
	mul	r7, r3
	mul	r7, r5
	mul	r7, r6
	jz	r7, .LBB163_13
// %bb.11:                              // %.preheader.i.preheader
	mov	r3, r2
.LBB163_12:                             // %.preheader.i
                                        // =>This Inner Loop Header: Depth=1
add	r1, 4
	div	r2, 4
	mov	[r2], r4
	mov	r2, r1
	div	r2, 4
	mov	r4, [r2]
add	r3, 4
	mov	r2, r4
	rem	r2, 256
	mov	r5, r4
	div	r5, 256
	rem	r5, 256
	mov	r6, r4
	div	r6, 65536
	rem	r6, 256
	mov	r7, r4
	div	r7, 16777216
	rem	r7, 256
	mul	r7, r2
	mul	r7, r5
	mul	r7, r6
	mov	r2, r3
	jnz	r7, .LBB163_12
.LBB163_14:                             // %.loopexit.i.preheader
	mov	r2, r1
	mov	r4, r3
.LBB163_15:                             // %.loopexit.i
                                        // =>This Inner Loop Header: Depth=1
add	r2, 1
	mov	r5, r1
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r1
	rem	r6, 4
	div	r6, 2
	div	r1, 4
	mov	r7, [r1]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r7, r6
	rem	r7, 256
add	r4, 1
	mov	r1, r3
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r5, r3
	rem	r5, 4
	div	r5, 2
	div	r3, 4
	mov	r6, [r3]
	mul	r5, 65535
add	r5, 1
	mul	r5, r1
	mov	r1, r7
	rem	r1, 256
	mov	t0, r6
	div	t0, r5
	rem	t0, 256
	sub	r1, t0
	mul	r1, r5
	add	r1, r6
	mov	[r3], r1
	mov	r3, r4
	mov	r1, r2
	jnz	r7, .LBB163_15
// %bb.16:                              // %strcpy.exit
	mov	rax, r0
	ret
// -- End function
// -- Begin function strchrnul
strchrnul:                              // @strchrnul
// %bb.0:
sub	rsp, 1
	mov	[rsp], r0                       // 4-byte Spill
	call	strchr
	jnz	rax, .LBB164_11
// %bb.1:
	mov	r0, [rsp]                       // 4-byte Reload
	mov	r1, r0
	rem	r1, 4
	jz	r1, .LBB164_7
// %bb.2:
	mov	r2, r0
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	div	r1, 2
	mov	r3, r0
	div	r3, 4
	mov	r3, [r3]
	mul	r1, 65535
add	r1, 1
	mul	r1, r2
	div	r3, r1
	rem	r3, 256
	jz	r3, .LBB164_3
// %bb.4:                               // %.preheader1.i.preheader
	mov	r1, r0
add	r1, 1
	mov	rax, r0
	mov	r0, r1
.LBB164_6:                              // %.preheader1.i
                                        // =>This Inner Loop Header: Depth=1
add	rax, 1
	mov	r1, rax
	rem	r1, 4
	jz	r1, .LBB164_7
// %bb.5:                               //   in Loop: Header=BB164_6 Depth=1
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, r0
	rem	r2, 4
	div	r2, 2
	mov	r3, r0
	div	r3, 4
	mov	r3, [r3]
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	div	r3, r2
	rem	r3, 256
add	r0, 1
	jnz	r3, .LBB164_6
	jmp	.LBB164_11
.LBB164_7:                              // %.loopexit.i.preheader
	mov	r1, r0
add	r1, -1
.LBB164_8:                              // %.loopexit.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r2, r0
	div	r2, 4
	mov	r2, [r2]
	mov	rax, r1
	mov	r3, r2
	rem	r3, 256
	mov	r4, r2
	div	r4, 256
	rem	r4, 256
	mov	r5, r2
	div	r5, 65536
	rem	r5, 256
	div	r2, 16777216
	rem	r2, 256
	mul	r2, r3
	mul	r2, r4
	mul	r2, r5
add	r0, 4
add	r1, 4
	jnz	r2, .LBB164_8
// %bb.9:                               // %.preheader.i.preheader
	mov	r1, -4
.LBB164_10:                             // %.preheader.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r2, r0
	add	r2, r1
	mov	r3, r2
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r2
	rem	r4, 4
	div	r4, 2
	div	r2, 4
	mov	r2, [r2]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	div	r2, r4
	rem	r2, 256
add	rax, 1
add	r1, 1
	jnz	r2, .LBB164_10
.LBB164_11:                             // %._crit_edge
add	rsp, 1
	ret
.LBB164_3:
	mov	rax, r0
add	rsp, 1
	ret
// -- End function
// -- Begin function strcmp
strcmp:                                 // @strcmp
// %bb.0:
	mov	t4, r1
	mov	t5, r0
	call	__mcasm_and_255
	mov	r2, rax
	mov	r3, r1
	add	r3, r0
	sub	r3, r2
	mov	r2, r0
	rem	r3, 4
	jz	r3, .LBB165_5
// %bb.1:
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r0
	rem	r3, 4
	div	r3, 2
	mov	r4, r0
	div	r4, 4
	mov	rax, [r4]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	div	rax, r3
	rem	rax, 256
	jmp	.LBB165_2
.LBB165_6:                              // %.preheader5
                                        //   in Loop: Header=BB165_5 Depth=1
	mov	r2, rax
	rem	r2, 256
	mov	r3, rax
	div	r3, 256
	rem	r3, 256
	mov	r4, rax
	div	r4, 65536
	rem	r4, 256
	div	rax, 16777216
	rem	rax, 256
	mul	rax, r2
	mul	rax, r3
	mul	rax, r4
	jz	rax, .LBB165_7
// %bb.4:                               //   in Loop: Header=BB165_5 Depth=1
add	r0, 4
add	r1, 4
	mov	r2, r0
.LBB165_5:                              // =>This Inner Loop Header: Depth=1
	div	r2, 4
	mov	rax, [r2]
	mov	r2, r1
	div	r2, 4
	mov	r2, [r2]
	je	rax, r2, .LBB165_6
.LBB165_2:
	mov	r2, rax
	rem	r2, 256
	jz	r2, .LBB165_3
// %bb.8:                               // %.preheader.preheader
add	r0, 1
.LBB165_9:                              // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r2, r1
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r1
	rem	r3, 4
	div	r3, 2
	mov	r4, r1
	div	r4, 4
	mov	r4, [r4]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	div	r4, r3
	rem	r4, 256
	mov	r2, rax
	rem	r2, 256
	jne	r2, r4, .LBB165_12
// %bb.10:                              //   in Loop: Header=BB165_9 Depth=1
	mov	r2, r0
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r0
	rem	r3, 4
	div	r3, 2
	mul	r3, 65535
	mov	r4, r0
	div	r4, 4
	mov	rax, [r4]
add	r3, 1
	mul	r3, r2
add	r1, 1
	div	rax, r3
	rem	rax, 256
add	r0, 1
	jnz	rax, .LBB165_9
// %bb.11:
	mov	rax, 0
.LBB165_12:
	rem	rax, 256
	jmp	.LBB165_13
.LBB165_3:
	mov	rax, 0
.LBB165_13:
	mov	r0, r1
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r2, r1
	rem	r2, 4
	div	r2, 2
	div	r1, 4
	mov	r1, [r1]
	mul	r2, 65535
add	r2, 1
	mul	r2, r0
	div	r1, r2
	rem	r1, 256
	sub	rax, r1
	ret
.LBB165_7:
	mov	rax, 0
	ret
// -- End function
// -- Begin function strcpy
strcpy:                                 // @strcpy
// %bb.0:
	mov	t4, r1
	mov	t5, r0
	call	__mcasm_and_255
	mov	r2, rax
	mov	r3, r1
	add	r3, r0
	sub	r3, r2
	rem	r3, 4
	jz	r3, .LBB166_2
.LBB166_5:
	mov	r2, r0
	jmp	.LBB166_6
.LBB166_2:
	mov	r2, r1
	div	r2, 4
	mov	r3, [r2]
	mov	r2, r3
	rem	r2, 256
	mov	r4, r3
	div	r4, 256
	rem	r4, 256
	mov	r5, r3
	div	r5, 65536
	rem	r5, 256
	mov	r6, r3
	div	r6, 16777216
	rem	r6, 256
	mul	r6, r2
	mul	r6, r4
	mul	r6, r5
	jz	r6, .LBB166_5
// %bb.3:                               // %.preheader.preheader
	mov	r4, r0
	mov	r2, r0
.LBB166_4:                              // %.preheader
                                        // =>This Inner Loop Header: Depth=1
add	r1, 4
	div	r4, 4
	mov	[r4], r3
	mov	r3, r1
	div	r3, 4
	mov	r3, [r3]
add	r2, 4
	mov	r4, r3
	rem	r4, 256
	mov	r5, r3
	div	r5, 256
	rem	r5, 256
	mov	r6, r3
	div	r6, 65536
	rem	r6, 256
	mov	r7, r3
	div	r7, 16777216
	rem	r7, 256
	mul	r7, r4
	mul	r7, r5
	mul	r7, r6
	mov	r4, r2
	jnz	r7, .LBB166_4
.LBB166_6:                              // %.loopexit.preheader
	mov	r3, r1
	mov	r4, r2
.LBB166_7:                              // %.loopexit
                                        // =>This Inner Loop Header: Depth=1
add	r3, 1
	mov	r5, r1
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r1
	rem	r6, 4
	div	r6, 2
	div	r1, 4
	mov	r7, [r1]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r7, r6
	rem	r7, 256
add	r4, 1
	mov	r1, r2
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r5, r2
	rem	r5, 4
	div	r5, 2
	div	r2, 4
	mov	r6, [r2]
	mul	r5, 65535
add	r5, 1
	mul	r5, r1
	mov	r1, r7
	rem	r1, 256
	mov	t0, r6
	div	t0, r5
	rem	t0, 256
	sub	r1, t0
	mul	r1, r5
	add	r1, r6
	mov	[r2], r1
	mov	r2, r4
	mov	r1, r3
	jnz	r7, .LBB166_7
// %bb.8:
	mov	rax, r0
	ret
// -- End function
// -- Begin function strcspn
strcspn:                                // @strcspn
// %bb.0:
	mov	r3, r0
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r0
	rem	r4, 4
	div	r4, 2
	mov	r2, r0
	div	r2, 4
	mov	r2, [r2]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	div	r2, r4
	rem	r2, 256
	mov	rax, r0
	jz	r2, .LBB167_9
// %bb.1:
	mov	r4, r1
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r1
	rem	r5, 4
	div	r5, 2
	mov	r3, r1
	div	r3, 4
	mov	r3, [r3]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	r3, r5
	rem	r3, 256
	jz	r3, .LBB167_4
// %bb.2:                               // %.preheader4.preheader
add	r1, 1
	mov	rax, r0
.LBB167_3:                              // %.preheader4
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB167_7 Depth 2
	rem	r2, 256
	mov	r4, r1
	mov	r5, r3
.LBB167_7:                              //   Parent Loop BB167_3 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	rem	r5, 256
	je	r2, r5, .LBB167_9
// %bb.6:                               //   in Loop: Header=BB167_7 Depth=2
	mov	r6, r4
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r4
	rem	r7, 4
	div	r7, 2
	mov	r5, r4
	div	r5, 4
	mov	r5, [r5]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	div	r5, r7
	rem	r5, 256
add	r4, 1
	jnz	r5, .LBB167_7
// %bb.8:                               //   in Loop: Header=BB167_3 Depth=1
add	rax, 1
	mov	r4, rax
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, rax
	rem	r5, 4
	div	r5, 2
	mov	r2, rax
	div	r2, 4
	mov	r2, [r2]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	r2, r5
	rem	r2, 256
	jnz	r2, .LBB167_3
	jmp	.LBB167_9
.LBB167_4:                              // %.preheader.preheader
	mov	rax, r0
.LBB167_5:                              // %.preheader
                                        // =>This Inner Loop Header: Depth=1
add	rax, 1
	mov	r1, rax
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, rax
	rem	r2, 4
	div	r2, 2
	mov	r3, rax
	div	r3, 4
	mov	r3, [r3]
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	div	r3, r2
	rem	r3, 256
	jnz	r3, .LBB167_5
.LBB167_9:                              // %.loopexit
	sub	rax, r0
	ret
// -- End function
// -- Begin function strdup
strdup:                                 // @strdup
// %bb.0:
sub	rsp, 2
	mov	[rsp+1], x0                     // 4-byte Spill
	mov	r2, r0
	rem	r2, 4
	mov	r1, r0
	jz	r2, .LBB168_6
// %bb.1:
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	div	r2, 2
	mov	r3, r0
	div	r3, 4
	mov	r3, [r3]
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	div	r3, r2
	rem	r3, 256
	jz	r3, .LBB168_2
// %bb.3:                               // %.preheader1.i.preheader
	mov	r1, r0
add	r1, 1
	mov	x0, r0
.LBB168_5:                              // %.preheader1.i
                                        // =>This Inner Loop Header: Depth=1
add	x0, 1
	mov	r2, x0
	rem	r2, 4
	jz	r2, .LBB168_6
// %bb.4:                               //   in Loop: Header=BB168_5 Depth=1
	mov	r2, r1
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r1
	rem	r3, 4
	div	r3, 2
	mov	r4, r1
	div	r4, 4
	mov	r4, [r4]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	div	r4, r3
	rem	r4, 256
add	r1, 1
	jnz	r4, .LBB168_5
	jmp	.LBB168_10
.LBB168_6:                              // %.loopexit.i.preheader
	mov	r2, r1
add	r2, -1
.LBB168_7:                              // %.loopexit.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r3, r1
	div	r3, 4
	mov	r3, [r3]
	mov	x0, r2
	mov	r4, r3
	rem	r4, 256
	mov	r5, r3
	div	r5, 256
	rem	r5, 256
	mov	r6, r3
	div	r6, 65536
	rem	r6, 256
	div	r3, 16777216
	rem	r3, 256
	mul	r3, r4
	mul	r3, r5
	mul	r3, r6
add	r1, 4
add	r2, 4
	jnz	r3, .LBB168_7
// %bb.8:                               // %.preheader.i.preheader
	mov	r2, -4
.LBB168_9:                              // %.preheader.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r3, r1
	add	r3, r2
	mov	r4, r3
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r3
	rem	r5, 4
	div	r5, 2
	div	r3, 4
	mov	r3, [r3]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	r3, r5
	rem	r3, 256
add	x0, 1
add	r2, 1
	jnz	r3, .LBB168_9
	jmp	.LBB168_10
.LBB168_2:
	mov	x0, r0
.LBB168_10:                             // %strlen.exit
	sub	x0, r0
add	x0, 1
	mov	[rsp], r0                       // 4-byte Spill
	mov	r0, x0
	call	malloc
	mov	r0, [rsp]                       // 4-byte Reload
	jz	rax, .LBB168_30
// %bb.11:
	mov	r1, x0
	mov	r3, rax
add	r1, -2147483648
	jl	r1, -2147483632, .LBB168_27
// %bb.12:
	rem	r3, 4
	mov	r2, 8
	sub	r2, r3
	mov	r1, 0
	mov	r5, r0
.LBB168_13:                             // =>This Inner Loop Header: Depth=1
	mov	r4, rax
	mov	r6, r0
	add	r6, r1
	add	r4, r1
	mov	r7, r6
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r6
	rem	t0, 4
	div	t0, 2
	div	r6, 4
	mov	r6, [r6]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	div	r6, t0
	rem	r6, 256
	mov	r7, r4
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r4
	rem	t0, 4
	div	t0, 2
	div	r4, 4
	mov	t1, [r4]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	rem	r6, 256
	mov	r7, t1
	div	r7, t0
	rem	r7, 256
	sub	r6, r7
	mul	r6, t0
	add	r6, t1
	mov	[r4], r6
add	r1, 1
add	r5, 1
	jne	r2, r1, .LBB168_13
// %bb.14:
	mov	r2, r0
	add	r2, r1
	add	x0, r3
	mov	r3, r2
	rem	r3, 4
add	x0, -8
	jz	r3, .LBB168_15
// %bb.23:
	mov	r4, 8
	sub	r4, r3
	rem	r5, 4
	sub	r0, r5
	mul	r3, 8
	mov	r5, r0
	add	r5, r1
	div	r5, 4
	mov	r7, [r5]
	mov	r6, r0
add	r6, 4
	mov	r5, 0
	mov	t0, r3
	div	t0, 4
	rem	t0, 2
	mul	t0, 15
add	t0, 1
	mov	t1, r3
	div	t1, 2
	rem	t1, 2
	mul	t1, 3
add	t1, 1
	mul	t1, t0
	mov	t2, r3
	div	t2, 8
	rem	t2, 2
	mul	t2, 255
add	t2, 1
	mul	t2, t1
	mov	t0, r3
	div	t0, 16
	rem	t0, 2
	mul	t0, 65535
add	t0, 1
	mul	t0, t2
	mov	t1, -2147483648
	div	t1, t0
	rem	r3, 2
add	r3, 1
	div	t1, r3
add	r4, -2147483648
.LBB168_24:                             // =>This Inner Loop Header: Depth=1
	mov	t2, x0
	mov	t3, rax
	mov	t4, r1
	add	t4, r5
	add	t4, r6
	div	t4, 4
	mov	t4, [t4]
	add	t3, r5
	add	t3, r1
	mov	t5, r7
	div	t5, 1073741824
	div	t5, 2
	mov	t6, t4
	sub	t6, t5
	mul	t6, t1
	mul	t6, 2
	div	r7, t0
	div	r7, r3
	sub	r7, t6
	div	t3, 4
	mov	[t3], r7
add	x0, -4
add	t2, 2147483644
add	r5, 4
	mov	r7, t4
	jge	t2, r4, .LBB168_24
// %bb.25:
	mov	r3, r2
	div	r3, 4
	mul	r3, 4
	sub	r2, r3
	add	r2, r5
	add	r2, r0
	add	r2, r1
	mov	r3, rax
	add	r3, r1
	add	r3, r5
	mov	r0, r2
	jmp	.LBB168_28
.LBB168_15:
	mov	r3, x0
	mov	r4, rax
add	r3, -2147483648
	jl	r3, -2147483632, .LBB168_16
// %bb.21:                              // %.preheader.i2.preheader
	add	r4, r1
	add	r0, r1
	mov	r1, 0
.LBB168_22:                             // %.preheader.i2
                                        // =>This Inner Loop Header: Depth=1
	mov	r2, r0
	add	r2, r1
	mov	r3, r4
	mov	r5, r2
	div	r5, 4
	mov	r5, [r5]
	add	r3, r1
	mov	r6, r3
	div	r6, 4
	mov	[r6], r5
	mov	r5, r2
add	r5, 4
	div	r5, 4
	mov	r5, [r5]
	mov	r6, r3
add	r6, 4
	div	r6, 4
	mov	[r6], r5
	mov	r5, r2
add	r5, 8
	div	r5, 4
	mov	r5, [r5]
	mov	r6, r3
add	r6, 8
	div	r6, 4
	mov	[r6], r5
add	r2, 12
	div	r2, 4
	mov	r2, [r2]
	mov	r5, x0
add	r3, 12
	div	r3, 4
	mov	[r3], r2
add	x0, -16
add	r5, 2147483632
add	r1, 16
	jg	r5, -2147483633, .LBB168_22
// %bb.19:
	add	r4, r1
	add	r0, r1
	jle	x0, 3, .LBB168_26
// %bb.20:
	mov	r2, r0
	jmp	.LBB168_17
.LBB168_16:
	add	r4, r1
	mov	r0, r2
.LBB168_17:                             // %.preheader77
	mov	r1, x0
	mov	r3, r4
.LBB168_18:                             // =>This Inner Loop Header: Depth=1
add	r0, 4
	div	r2, 4
	mov	r2, [r2]
add	r3, 4
	div	r4, 4
add	x0, -4
	mov	r5, r1
add	r5, 2147483644
	mov	[r4], r2
	mov	r1, x0
	mov	r4, r3
	mov	r2, r0
	jg	r5, -2147483645, .LBB168_18
.LBB168_27:                             // %.loopexit8.i
	jz	x0, .LBB168_30
.LBB168_28:                             // %.preheader
	mov	r1, r0
	mov	r2, r3
.LBB168_29:                             // =>This Inner Loop Header: Depth=1
add	x0, -1
add	r1, 1
	mov	r4, r0
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r0
	rem	r5, 4
	div	r5, 2
	div	r0, 4
	mov	r0, [r0]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	r0, r5
	rem	r0, 256
add	r2, 1
	mov	r4, r3
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r3
	rem	r5, 4
	div	r5, 2
	div	r3, 4
	mov	r6, [r3]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	rem	r0, 256
	mov	r4, r6
	div	r4, r5
	rem	r4, 256
	sub	r0, r4
	mul	r0, r5
	add	r0, r6
	mov	[r3], r0
	mov	r3, r2
	mov	r0, r1
	jnz	x0, .LBB168_29
.LBB168_30:                             // %memcpy.exit
	mov	x0, [rsp+1]                     // 4-byte Reload
add	rsp, 2
	ret
.LBB168_26:
	mov	r3, r4
	jnz	x0, .LBB168_28
	jmp	.LBB168_30
// -- End function
// -- Begin function strncat
strncat:                                // @strncat
// %bb.0:
	mov	rax, r0
	mov	r3, r0
	rem	r3, 4
	jz	r3, .LBB169_4
// %bb.1:                               // %.preheader5.preheader
	mov	r3, rax
add	r3, 1
	mov	r0, rax
.LBB169_2:                              // %.preheader5
                                        // =>This Inner Loop Header: Depth=1
	mov	r4, r0
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r0
	rem	r5, 4
	div	r5, 2
	mov	r6, r0
	div	r6, 4
	mov	r6, [r6]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	r6, r5
	rem	r6, 256
	jz	r6, .LBB169_8
// %bb.3:                               //   in Loop: Header=BB169_2 Depth=1
add	r0, 1
	mov	r4, r3
	rem	r4, 4
add	r3, 1
	jnz	r4, .LBB169_2
.LBB169_4:                              // %.loopexit7
	mov	r3, r0
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r0
	rem	r4, 4
	div	r4, 2
	mov	r5, r0
	div	r5, 4
	mov	r5, [r5]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	div	r5, r4
	rem	r5, 256
	jz	r5, .LBB169_8
// %bb.5:                               // %.preheader4.preheader
add	r0, -5
.LBB169_6:                              // %.preheader4
                                        // =>This Inner Loop Header: Depth=1
	mov	r3, r0
add	r3, 5
	div	r3, 4
	mov	r3, [r3]
	mov	r4, r3
	rem	r4, 256
	mov	r5, r3
	div	r5, 256
	rem	r5, 256
	mov	r6, r3
	div	r6, 65536
	rem	r6, 256
	div	r3, 16777216
	rem	r3, 256
	mul	r3, r4
	mul	r3, r5
	mul	r3, r6
add	r0, 4
	jnz	r3, .LBB169_6
.LBB169_7:                              // %.preheader2
                                        // =>This Inner Loop Header: Depth=1
add	r0, 1
	mov	r3, r0
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r0
	rem	r4, 4
	div	r4, 2
	mov	r5, r0
	div	r5, 4
	mov	r5, [r5]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	div	r5, r4
	rem	r5, 256
	jnz	r5, .LBB169_7
.LBB169_8:                              // %.loopexit3
	jz	r2, .LBB169_12
.LBB169_9:                              // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r3, r1
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r1
	rem	r4, 4
	div	r4, 2
	mov	r5, r1
	div	r5, 4
	mov	r5, [r5]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	div	r5, r4
	rem	r5, 256
	mov	r3, r0
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r0
	rem	r4, 4
	div	r4, 2
	mov	r6, r0
	div	r6, 4
	mov	r7, [r6]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	mov	r3, r5
	rem	r3, 256
	mov	t0, r7
	div	t0, r4
	rem	t0, 256
	sub	r3, t0
	mul	r3, r4
	add	r3, r7
	mov	[r6], r3
	jz	r5, .LBB169_12
// %bb.10:                              //   in Loop: Header=BB169_9 Depth=1
add	r0, 1
add	r2, -1
add	r1, 1
	jnz	r2, .LBB169_9
// %bb.11:
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, r0
	rem	r2, 4
	div	r2, 2
	div	r0, 4
	mov	r3, [r0]
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	mov	r1, 0
	mov	r4, r3
	div	r4, r2
	rem	r4, 256
	sub	r1, r4
	mul	r1, r2
	add	r1, r3
	mov	[r0], r1
.LBB169_12:                             // %.loopexit
	ret
// -- End function
// -- Begin function strncmp
strncmp:                                // @strncmp
// %bb.0:
	jz	r2, .LBB170_15
// %bb.1:
	mov	r3, r2
add	r3, -2147483648
	jl	r3, -2147483644, .LBB170_8
// %bb.2:
	mov	t4, r1
	mov	t5, r0
	call	__mcasm_and_255
	mov	r3, rax
	mov	r4, r1
	add	r4, r0
	sub	r4, r3
	rem	r4, 4
	jnz	r4, .LBB170_8
// %bb.3:                               // %.preheader10.preheader
	mov	rax, 0
.LBB170_4:                              // %.preheader10
                                        // =>This Inner Loop Header: Depth=1
	mov	r3, r0
	div	r3, 4
	mov	r3, [r3]
	mov	r4, r1
	div	r4, 4
	mov	r4, [r4]
	jne	r3, r4, .LBB170_8
// %bb.5:                               //   in Loop: Header=BB170_4 Depth=1
	je	r2, 4, .LBB170_14
// %bb.6:                               //   in Loop: Header=BB170_4 Depth=1
	mov	r4, r3
	rem	r4, 256
	mov	r5, r3
	div	r5, 256
	rem	r5, 256
	mov	r6, r3
	div	r6, 65536
	rem	r6, 256
	div	r3, 16777216
	rem	r3, 256
	mul	r3, r4
	mul	r3, r5
	mul	r3, r6
	jz	r3, .LBB170_14
// %bb.7:                               //   in Loop: Header=BB170_4 Depth=1
add	r2, -4
add	r0, 4
	mov	r3, r2
add	r3, -2147483648
add	r1, 4
	jg	r3, -2147483645, .LBB170_4
.LBB170_8:                              // %.loopexit11
	mov	r4, r0
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r0
	rem	r5, 4
	div	r5, 2
	mov	r3, r0
	div	r3, 4
	mov	r3, [r3]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	r3, r5
	mov	r5, r1
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r1
	rem	r6, 4
	div	r6, 2
	mul	r6, 65535
	mov	r4, r1
	div	r4, 4
	mov	r4, [r4]
add	r6, 1
	mul	r6, r5
	rem	r3, 256
	div	r4, r6
	rem	r4, 256
	jne	r3, r4, .LBB170_13
// %bb.9:                               // %.preheader.preheader
add	r2, -1
add	r1, 1
add	r0, 1
	mov	rax, 0
.LBB170_10:                             // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	rem	r3, 256
	jz	r3, .LBB170_14
// %bb.11:                              // %.preheader
                                        //   in Loop: Header=BB170_10 Depth=1
	jz	r2, .LBB170_14
// %bb.12:                              //   in Loop: Header=BB170_10 Depth=1
	mov	r4, r0
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r0
	rem	r5, 4
	div	r5, 2
	mov	r3, r0
	div	r3, 4
	mov	r3, [r3]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	r3, r5
	mov	r5, r1
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r1
	rem	r6, 4
	div	r6, 2
	mul	r6, 65535
	mov	r4, r1
	div	r4, 4
	mov	r4, [r4]
add	r6, 1
	mul	r6, r5
	rem	r3, 256
	div	r4, r6
	rem	r4, 256
add	r2, -1
add	r1, 1
add	r0, 1
	je	r3, r4, .LBB170_10
.LBB170_13:                             // %.loopexit9
	rem	r3, 256
	rem	r4, 256
	sub	r3, r4
	mov	rax, r3
.LBB170_14:                             // %.loopexit
	ret
.LBB170_15:                             // %..loopexit_crit_edge
	mov	rax, 0
	ret
// -- End function
// -- Begin function strncpy
strncpy:                                // @strncpy
// %bb.0:
	mov	r3, r2
add	r3, -2147483648
	jl	r3, -2147483644, .LBB171_1
// %bb.2:
	mov	t4, r1
	mov	t5, r0
	call	__mcasm_and_255
	mov	r3, rax
	mov	r4, r1
	add	r4, r0
	sub	r4, r3
	rem	r4, 4
	jnz	r4, .LBB171_1
// %bb.3:                               // %.preheader4.preheader
	mov	r3, r0
.LBB171_4:                              // %.preheader4
                                        // =>This Inner Loop Header: Depth=1
	mov	r4, r1
	div	r4, 4
	mov	r5, [r4]
	mov	r4, r5
	rem	r4, 256
	mov	r6, r5
	div	r6, 256
	rem	r6, 256
	mov	r7, r5
	div	r7, 65536
	rem	r7, 256
	mov	t0, r5
	div	t0, 16777216
	rem	t0, 256
	mul	t0, r4
	mul	t0, r6
	mul	t0, r7
	jz	t0, .LBB171_7
// %bb.5:                               //   in Loop: Header=BB171_4 Depth=1
	mov	r4, r2
add	r4, -4
add	r1, 4
	mov	r6, r3
add	r6, 4
	div	r3, 4
	mov	r7, r2
add	r7, 2147483644
	mov	[r3], r5
	mov	r3, r6
	mov	r2, r4
	jg	r7, -2147483645, .LBB171_4
// %bb.6:                               // %.loopexit6
	mov	r2, r4
	mov	r3, r6
	jnz	r4, .LBB171_7
	jmp	.LBB171_12
.LBB171_1:
	mov	r4, r2
	mov	r6, r0
	mov	r2, r4
	mov	r3, r6
	jz	r4, .LBB171_12
.LBB171_7:                              // %.loopexit5
                                        // =>This Inner Loop Header: Depth=1
	mov	r5, r3
	mov	r4, r2
add	r2, -1
	mov	r6, r1
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r1
	rem	r7, 4
	div	r7, 2
	mov	t0, r1
	div	t0, 4
	mov	t0, [t0]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	div	t0, r7
	rem	t0, 256
add	r3, 1
	mov	r6, r5
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r5
	rem	r7, 4
	div	r7, 2
	div	r5, 4
	mov	t1, [r5]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	mov	r6, t0
	rem	r6, 256
	mov	t2, t1
	div	t2, r7
	rem	t2, 256
	sub	r6, t2
	mul	r6, r7
	add	r6, t1
	mov	[r5], r6
	jz	t0, .LBB171_9
// %bb.8:                               // %.loopexit5
                                        //   in Loop: Header=BB171_7 Depth=1
add	r1, 1
	jne	r4, 1, .LBB171_7
.LBB171_9:
	jz	r2, .LBB171_12
// %bb.10:                              // %.preheader.preheader
	mov	r1, 0
.LBB171_11:                             // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r4, r3
	add	r4, r1
	mov	r5, r4
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r4
	rem	r6, 4
	div	r4, 4
	mov	r7, [r4]
	div	r6, 2
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	mov	r5, r7
	div	r5, r6
	rem	r5, 256
	mov	t0, 0
	sub	t0, r5
	mul	t0, r6
	add	t0, r7
add	r1, 1
	mov	[r4], t0
	jne	r2, r1, .LBB171_11
.LBB171_12:                             // %.loopexit
	mov	rax, r0
	ret
// -- End function
// -- Begin function strndup
strndup:                                // @strndup
// %bb.0:
	mov	r2, r0
	jz	r1, .LBB172_5
// %bb.1:
	mov	r3, r0
	add	r3, r1
	mov	r2, r0
.LBB172_2:                              // =>This Inner Loop Header: Depth=1
	mov	r4, r2
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r2
	rem	r5, 4
	div	r5, 2
	mov	r6, r2
	div	r6, 4
	mov	r6, [r6]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	r6, r5
	rem	r6, 256
	jz	r6, .LBB172_5
// %bb.3:                               //   in Loop: Header=BB172_2 Depth=1
add	r1, -1
add	r2, 1
	jnz	r1, .LBB172_2
// %bb.4:
	mov	r2, r3
.LBB172_5:                              // %.loopexit
sub	rsp, 3
	mov	[rsp+2], x0                     // 4-byte Spill
	mov	[rsp+1], r0                     // 4-byte Spill
	sub	r2, r0
	mov	[rsp], r2                       // 4-byte Spill
	mov	r0, r2
add	r0, 1
	call	malloc
	jz	rax, .LBB172_27
// %bb.6:
	mov	r0, [rsp]                       // 4-byte Reload
	mov	r1, r0
add	r1, -2147483648
	jge	r1, -2147483632, .LBB172_8
// %bb.7:
	mov	r3, rax
	mov	r1, r0
	mov	r2, [rsp+1]                     // 4-byte Reload
	jnz	r1, .LBB172_24
	jmp	.LBB172_26
.LBB172_8:
	mov	r1, rax
	rem	r1, 4
	mov	r4, 8
	sub	r4, r1
	mov	r3, 0
	mov	r2, [rsp+1]                     // 4-byte Reload
	mov	r7, r2
.LBB172_9:                              // =>This Inner Loop Header: Depth=1
	mov	r5, rax
	mov	r6, r2
	add	r6, r3
	add	r5, r3
	mov	t0, r6
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r6
	rem	t1, 4
	div	t1, 2
	div	r6, 4
	mov	r6, [r6]
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	div	r6, t1
	rem	r6, 256
	mov	t0, r5
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r5
	rem	t1, 4
	div	t1, 2
	div	r5, 4
	mov	t2, [r5]
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	rem	r6, 256
	mov	t0, t2
	div	t0, t1
	rem	t0, 256
	sub	r6, t0
	mul	r6, t1
	add	r6, t2
	mov	[r5], r6
add	r3, 1
add	r7, 1
	jne	r4, r3, .LBB172_9
// %bb.10:
	mov	r4, r2
	add	r4, r3
	add	r1, r0
	mov	r5, r4
	rem	r5, 4
add	r1, -8
	jz	r5, .LBB172_11
// %bb.19:
	mov	r6, 8
	sub	r6, r5
	rem	r7, 4
	sub	r2, r7
	mul	r5, 8
	mov	r7, r2
	add	r7, r3
	div	r7, 4
	mov	t1, [r7]
	mov	t0, r2
add	t0, 4
	mov	r7, 0
	mov	t2, r5
	div	t2, 4
	rem	t2, 2
	mul	t2, 15
add	t2, 1
	mov	t3, r5
	div	t3, 2
	rem	t3, 2
	mul	t3, 3
add	t3, 1
	mul	t3, t2
	mov	t4, r5
	div	t4, 8
	rem	t4, 2
	mul	t4, 255
add	t4, 1
	mul	t4, t3
	mov	t2, r5
	div	t2, 16
	rem	t2, 2
	mul	t2, 65535
add	t2, 1
	mul	t2, t4
	mov	t3, -2147483648
	div	t3, t2
	rem	r5, 2
add	r5, 1
	div	t3, r5
add	r6, -2147483648
.LBB172_20:                             // =>This Inner Loop Header: Depth=1
	mov	t4, r1
	mov	t5, rax
	mov	t6, r3
	add	t6, r7
	add	t6, t0
	div	t6, 4
	mov	t6, [t6]
	add	t5, r7
	add	t5, r3
	mov	t7, t1
	div	t7, 1073741824
	div	t7, 2
	mov	x0, t6
	sub	x0, t7
	mul	x0, t3
	mul	x0, 2
	div	t1, t2
	div	t1, r5
	sub	t1, x0
	div	t5, 4
	mov	[t5], t1
add	r1, -4
add	t4, 2147483644
add	r7, 4
	mov	t1, t6
	jge	t4, r6, .LBB172_20
// %bb.21:
	mov	r5, r4
	div	r5, 4
	mul	r5, 4
	sub	r4, r5
	add	r4, r7
	add	r4, r2
	add	r4, r3
	add	r3, rax
	add	r3, r7
	mov	r2, r4
	jmp	.LBB172_24
.LBB172_11:
	mov	r5, r1
add	r5, -2147483648
	jl	r5, -2147483632, .LBB172_12
// %bb.17:                              // %.preheader.i.preheader
	mov	r5, rax
	add	r5, r3
	add	r2, r3
	mov	r3, 0
.LBB172_18:                             // %.preheader.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r4, r2
	add	r4, r3
	mov	r6, r5
	mov	r7, r4
	div	r7, 4
	mov	r7, [r7]
	add	r6, r3
	mov	t0, r6
	div	t0, 4
	mov	[t0], r7
	mov	r7, r4
add	r7, 4
	div	r7, 4
	mov	r7, [r7]
	mov	t0, r6
add	t0, 4
	div	t0, 4
	mov	[t0], r7
	mov	r7, r4
add	r7, 8
	div	r7, 4
	mov	r7, [r7]
	mov	t0, r6
add	t0, 8
	div	t0, 4
	mov	[t0], r7
add	r4, 12
	div	r4, 4
	mov	r4, [r4]
	mov	r7, r1
add	r6, 12
	div	r6, 4
	mov	[r6], r4
add	r1, -16
add	r7, 2147483632
add	r3, 16
	jg	r7, -2147483633, .LBB172_18
// %bb.15:
	add	r5, r3
	add	r2, r3
	jle	r1, 3, .LBB172_22
// %bb.16:
	mov	r4, r2
	mov	r3, r5
	jmp	.LBB172_13
.LBB172_12:
	add	r3, rax
	mov	r5, r3
	mov	r2, r4
.LBB172_13:                             // %.preheader55
	mov	r6, r1
.LBB172_14:                             // =>This Inner Loop Header: Depth=1
add	r2, 4
	div	r4, 4
	mov	r4, [r4]
add	r3, 4
	div	r5, 4
add	r1, -4
	mov	r7, r6
add	r7, 2147483644
	mov	[r5], r4
	mov	r6, r1
	mov	r5, r3
	mov	r4, r2
	jg	r7, -2147483645, .LBB172_14
// %bb.23:                              // %.loopexit8.i
	jz	r1, .LBB172_26
.LBB172_24:                             // %.preheader
	mov	r4, r2
	mov	r5, r3
.LBB172_25:                             // =>This Inner Loop Header: Depth=1
add	r1, -1
add	r4, 1
	mov	r6, r2
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r2
	rem	r7, 4
	div	r7, 2
	div	r2, 4
	mov	r2, [r2]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	div	r2, r7
	rem	r2, 256
add	r5, 1
	mov	r6, r3
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r3
	rem	r7, 4
	div	r7, 2
	div	r3, 4
	mov	t0, [r3]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	rem	r2, 256
	mov	r6, t0
	div	r6, r7
	rem	r6, 256
	sub	r2, r6
	mul	r2, r7
	add	r2, t0
	mov	[r3], r2
	mov	r3, r5
	mov	r2, r4
	jnz	r1, .LBB172_25
.LBB172_26:                             // %memcpy.exit
	mov	r1, rax
	add	r1, r0
	mov	r0, r1
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r2, r1
	rem	r2, 4
	div	r2, 2
	div	r1, 4
	mov	r3, [r1]
	mul	r2, 65535
add	r2, 1
	mul	r2, r0
	mov	r0, 0
	mov	r4, r3
	div	r4, r2
	rem	r4, 256
	sub	r0, r4
	mul	r0, r2
	add	r0, r3
	mov	[r1], r0
.LBB172_27:
	mov	x0, [rsp+2]                     // 4-byte Reload
add	rsp, 3
	ret
.LBB172_22:
	mov	r3, r5
	jnz	r1, .LBB172_24
	jmp	.LBB172_26
// -- End function
// -- Begin function strnlen
strnlen:                                // @strnlen
// %bb.0:
	mov	rax, r0
	jz	r1, .LBB173_5
// %bb.1:
	mov	r2, r0
	add	r2, r1
	mov	rax, r0
.LBB173_2:                              // =>This Inner Loop Header: Depth=1
	mov	r3, rax
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, rax
	rem	r4, 4
	div	r4, 2
	mov	r5, rax
	div	r5, 4
	mov	r5, [r5]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	div	r5, r4
	rem	r5, 256
	jz	r5, .LBB173_5
// %bb.3:                               //   in Loop: Header=BB173_2 Depth=1
add	r1, -1
add	rax, 1
	jnz	r1, .LBB173_2
// %bb.4:
	mov	rax, r2
.LBB173_5:                              // %.loopexit
	sub	rax, r0
	ret
// -- End function
// -- Begin function strnstr
strnstr:                                // @strnstr
// %bb.0:
	mov	r4, r1
	mov	r3, r1
	jz	r2, .LBB174_5
// %bb.1:
	mov	r1, r4
	add	r1, r2
	mov	r5, r2
	mov	r3, r4
.LBB174_2:                              // =>This Inner Loop Header: Depth=1
	mov	r6, r3
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r3
	rem	r7, 4
	div	r7, 2
	mov	t0, r3
	div	t0, 4
	mov	t0, [t0]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	div	t0, r7
	rem	t0, 256
	jz	t0, .LBB174_5
// %bb.3:                               //   in Loop: Header=BB174_2 Depth=1
add	r5, -1
add	r3, 1
	jnz	r5, .LBB174_2
// %bb.4:
	mov	r3, r1
.LBB174_5:                              // %strnlen.exit
	sub	r3, r4
	mov	r1, r3
add	r1, -2147483648
	mov	r5, r2
add	r5, -2147483648
	jl	r1, r5, .LBB174_7
// %bb.6:
	mov	r1, r4
	add	r1, r3
	mov	r5, r1
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r1
	rem	r6, 4
	div	r6, 2
	div	r1, 4
	mov	r1, [r1]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r1, r6
	rem	r1, 256
	mov	rax, 0
	jz	r1, .LBB174_7
// %bb.24:                              // %memchr.exit
	ret
.LBB174_7:
sub	rsp, 1
	mov	[rsp], r0                       // 4-byte Spill
	mov	r1, r2
	mov	r2, r4
	call	memmem
	mov	r0, rax
	mov	rax, 0
	jz	r0, .LBB174_23
// %bb.8:
	mov	r1, [rsp]                       // 4-byte Reload
	mov	r2, r1
	rem	r2, 4
	jz	r2, .LBB174_9
// %bb.10:                              // %.preheader2.preheader
	mov	r3, r1
.LBB174_11:                             // %.preheader2
                                        // =>This Inner Loop Header: Depth=1
	je	r0, r3, .LBB174_22
// %bb.12:                              //   in Loop: Header=BB174_11 Depth=1
	mov	r2, r1
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r4, r1
	rem	r4, 4
	div	r4, 2
	mov	r5, r1
	div	r5, 4
	mov	r5, [r5]
	mul	r4, 65535
add	r4, 1
	mul	r4, r2
	div	r5, r4
	rem	r5, 256
	jz	r5, .LBB174_23
// %bb.13:                              //   in Loop: Header=BB174_11 Depth=1
add	r3, 1
	mov	r2, r3
	rem	r2, 4
add	r1, 1
	jnz	r2, .LBB174_11
// %bb.14:                              // %.loopexit9.i.loopexit
	mov	r2, r0
	sub	r2, r3
	mov	r3, r2
add	r3, -2147483648
	jl	r3, -2147483644, .LBB174_16
.LBB174_17:                             // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r3, r1
	div	r3, 4
	mov	r3, [r3]
	mov	r4, r3
	rem	r4, 256
	mov	r5, r3
	div	r5, 256
	rem	r5, 256
	mov	r6, r3
	div	r6, 65536
	rem	r6, 256
	div	r3, 16777216
	rem	r3, 256
	mul	r3, r4
	mul	r3, r5
	mul	r3, r6
	jz	r3, .LBB174_20
// %bb.18:                              //   in Loop: Header=BB174_17 Depth=1
	mov	r3, r2
add	r3, -4
	mov	r4, r2
add	r4, 2147483644
add	r1, 4
	mov	r2, r3
	jg	r4, -2147483645, .LBB174_17
// %bb.19:                              // %.loopexit6.i
	mov	r2, r3
	jz	r3, .LBB174_22
.LBB174_20:                             // %.loopexit5.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r3, r1
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r1
	rem	r4, 4
	div	r4, 2
	mov	r5, r1
	div	r5, 4
	mov	r5, [r5]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	div	r5, r4
	rem	r5, 256
	jz	r5, .LBB174_23
// %bb.21:                              //   in Loop: Header=BB174_20 Depth=1
add	r2, -1
add	r1, 1
	jnz	r2, .LBB174_20
.LBB174_22:
	mov	rax, r0
.LBB174_23:
add	rsp, 1
	ret
.LBB174_9:
	mov	r2, r0
	sub	r2, r1
	mov	r3, r2
add	r3, -2147483648
	jge	r3, -2147483644, .LBB174_17
.LBB174_16:
	mov	r3, r2
	mov	r2, r3
	jnz	r3, .LBB174_20
	jmp	.LBB174_22
// -- End function
// -- Begin function strpbrk
strpbrk:                                // @strpbrk
// %bb.0:
	mov	r3, r0
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r0
	rem	r4, 4
	div	r4, 2
	mov	r2, r0
	div	r2, 4
	mov	r2, [r2]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	div	r2, r4
	rem	r2, 256
	jz	r2, .LBB175_9
// %bb.1:
	mov	r4, r1
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r1
	rem	r5, 4
	div	r5, 2
	mov	r3, r1
	div	r3, 4
	mov	r3, [r3]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	r3, r5
	rem	r3, 256
	mov	rax, 0
	jz	r3, .LBB175_8
// %bb.2:                               // %.preheader.preheader
add	r1, 1
.LBB175_3:                              // %.preheader
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB175_5 Depth 2
	rem	r2, 256
	mov	r4, r1
	mov	r5, r3
.LBB175_5:                              //   Parent Loop BB175_3 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	rem	r5, 256
	je	r2, r5, .LBB175_6
// %bb.4:                               //   in Loop: Header=BB175_5 Depth=2
	mov	r6, r4
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r4
	rem	r7, 4
	div	r7, 2
	mov	r5, r4
	div	r5, 4
	mov	r5, [r5]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	div	r5, r7
	rem	r5, 256
add	r4, 1
	jnz	r5, .LBB175_5
// %bb.7:                               //   in Loop: Header=BB175_3 Depth=1
add	r0, 1
	mov	r4, r0
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r0
	rem	r5, 4
	div	r5, 2
	mov	r2, r0
	div	r2, 4
	mov	r2, [r2]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	r2, r5
	rem	r2, 256
	jnz	r2, .LBB175_3
.LBB175_8:                              // %.loopexit
	ret
.LBB175_6:
	mov	rax, r0
	ret
.LBB175_9:                              // %..loopexit_crit_edge
	mov	rax, 0
	ret
// -- End function
// -- Begin function strrchr
strrchr:                                // @strrchr
// %bb.0:
sub	rsp, 2
	mov	[rsp+1], x0                     // 4-byte Spill
	mov	[rsp], x1                       // 4-byte Spill
	mov	x1, r1
	rem	x1, 256
	jz	x1, .LBB176_3
// %bb.1:
	mov	r1, x1
	div	r1, 128
	rem	r1, 2
	mul	r1, 128
	add	r1, r1
	sub	x1, r1
	mov	rax, 0
.LBB176_2:                              // =>This Inner Loop Header: Depth=1
	mov	x0, rax
	mov	r1, x1
	call	strchr
	mov	r0, rax
add	r0, 1
	jnz	rax, .LBB176_2
	jmp	.LBB176_11
.LBB176_3:
	mov	r1, r0
	rem	r1, 4
	jz	r1, .LBB176_8
// %bb.4:                               // %.preheader2.i.preheader
	mov	r1, r0
add	r1, 1
.LBB176_5:                              // %.preheader2.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r2, r0
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r0
	rem	r3, 4
	div	r3, 2
	mov	r4, r0
	div	r4, 4
	mov	r4, [r4]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	div	r4, r3
	rem	r4, 256
	jz	r4, .LBB176_6
// %bb.7:                               //   in Loop: Header=BB176_5 Depth=1
add	r0, 1
	mov	r2, r1
	rem	r2, 4
add	r1, 1
	jnz	r2, .LBB176_5
.LBB176_8:                              // %.loopexit4.i.preheader
add	r0, -5
	mov	x0, r0
.LBB176_9:                              // %.loopexit4.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r0, x0
add	r0, 5
	div	r0, 4
	mov	r0, [r0]
	mov	r1, r0
	rem	r1, 256
	mov	r2, r0
	div	r2, 256
	rem	r2, 256
	mov	r3, r0
	div	r3, 65536
	rem	r3, 256
	div	r0, 16777216
	rem	r0, 256
	mul	r0, r1
	mul	r0, r2
	mul	r0, r3
add	x0, 4
	jnz	r0, .LBB176_9
.LBB176_10:                             // %.preheader.i
                                        // =>This Inner Loop Header: Depth=1
add	x0, 1
	mov	r0, x0
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r1, x0
	rem	r1, 4
	div	r1, 2
	mov	r2, x0
	div	r2, 4
	mov	r2, [r2]
	mul	r1, 65535
add	r1, 1
	mul	r1, r0
	div	r2, r1
	rem	r2, 256
	jnz	r2, .LBB176_10
	jmp	.LBB176_11
.LBB176_6:
	mov	x0, r0
.LBB176_11:                             // %strchr.exit
	mov	rax, x0
	mov	x1, [rsp]                       // 4-byte Reload
	mov	x0, [rsp+1]                     // 4-byte Reload
add	rsp, 2
	ret
// -- End function
// -- Begin function strsep
strsep:                                 // @strsep
// %bb.0:
	div	r0, 4
	mov	rax, [r0]
	jz	rax, .LBB177_15
// %bb.1:
	mov	r2, rax
add	r2, 1
	mov	r6, rax
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r3, rax
	rem	r3, 4
	div	r3, 2
	mov	r4, rax
	div	r4, 4
	mov	r5, [r4]
	mul	r3, 65535
add	r3, 1
	mul	r3, r6
	div	r5, r3
	rem	r5, 256
	rem	r5, 256
	mov	r6, r1
.LBB177_2:                              // =>This Inner Loop Header: Depth=1
	mov	t0, r6
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r6
	rem	t1, 4
	div	t1, 2
	mov	r7, r6
	div	r7, 4
	mov	r7, [r7]
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	div	r7, t1
	rem	r7, 256
	jz	r7, .LBB177_6
// %bb.3:                               //   in Loop: Header=BB177_2 Depth=1
	rem	r7, 256
add	r6, 1
	jne	r5, r7, .LBB177_2
// %bb.4:
	mov	[r0], r2
	mov	r0, [r4]
	mov	r1, 0
	mov	r2, r0
	div	r2, r3
	rem	r2, 256
	sub	r1, r2
	mul	r1, r3
	add	r1, r0
	mov	[r4], r1
	ret
.LBB177_15:                             // %.__strtok_r.exit_crit_edge
	mov	rax, 0
	ret
.LBB177_6:                              // %.loopexit.i
	jz	r5, .LBB177_7
.LBB177_9:                              // %.preheader.i
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB177_10 Depth 2
	mov	r3, r2
add	r2, 1
	mov	r6, r3
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r4, r3
	rem	r4, 4
	div	r4, 2
	div	r3, 4
	mov	r5, [r3]
	mul	r4, 65535
add	r4, 1
	mul	r4, r6
	div	r5, r4
	rem	r5, 256
	rem	r5, 256
	mov	r6, r1
.LBB177_10:                             //   Parent Loop BB177_9 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	t0, r6
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r6
	rem	t1, 4
	div	t1, 2
	mov	r7, r6
	div	r7, 4
	mov	r7, [r7]
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	div	r7, t1
	rem	r7, 256
	je	r7, r5, .LBB177_11
// %bb.8:                               //   in Loop: Header=BB177_10 Depth=2
	rem	r7, 256
add	r6, 1
	jnz	r7, .LBB177_10
	jmp	.LBB177_9
.LBB177_11:
	jz	r5, .LBB177_12
// %bb.13:
	mov	r1, [r3]
	mov	r5, 0
	mov	r6, r1
	div	r6, r4
	rem	r6, 256
	sub	r5, r6
	mul	r5, r4
	add	r5, r1
	mov	[r3], r5
	mov	[r0], r2
	ret
.LBB177_7:
	mov	[r0], 0
	mov	rax, 0
	ret
.LBB177_12:
	mov	r2, 0
	mov	[r0], r2
	ret
// -- End function
// -- Begin function strspn
strspn:                                 // @strspn
// %bb.0:
	mov	r3, r0
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r0
	rem	r4, 4
	div	r4, 2
	mov	r2, r0
	div	r2, 4
	mov	r2, [r2]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	div	r2, r4
	rem	r2, 256
	mov	rax, r0
	jz	r2, .LBB178_7
// %bb.1:
	mov	r4, r1
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r1
	rem	r5, 4
	div	r5, 2
	mov	r3, r1
	div	r3, 4
	mov	r3, [r3]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	r3, r5
	rem	r3, 256
	mov	rax, r0
	jz	r3, .LBB178_7
// %bb.2:                               // %.preheader.preheader
add	r1, 1
	mov	rax, r0
.LBB178_3:                              // %.preheader
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB178_5 Depth 2
	rem	r2, 256
	mov	r4, r1
	mov	r5, r3
.LBB178_5:                              //   Parent Loop BB178_3 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	rem	r5, 256
	je	r2, r5, .LBB178_6
// %bb.4:                               //   in Loop: Header=BB178_5 Depth=2
	mov	r6, r4
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r4
	rem	r7, 4
	div	r7, 2
	mov	r5, r4
	div	r5, 4
	mov	r5, [r5]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	div	r5, r7
	rem	r5, 256
add	r4, 1
	jnz	r5, .LBB178_5
	jmp	.LBB178_7
.LBB178_6:                              //   in Loop: Header=BB178_3 Depth=1
add	rax, 1
	mov	r4, rax
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, rax
	rem	r5, 4
	div	r5, 2
	mov	r2, rax
	div	r2, 4
	mov	r2, [r2]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	r2, r5
	rem	r2, 256
	jnz	r2, .LBB178_3
.LBB178_7:                              // %.loopexit
	sub	rax, r0
	ret
// -- End function
// -- Begin function two_way_long_needle.66
two_way_long_needle.66:                 // @two_way_long_needle.66
// %bb.0:
	mov	r5, 0
	mov	r6, 1
	mov	t0, r3
add	t0, -2147483648
	mov	r4, 0
	jl	t0, -2147483646, .LBB179_20
// %bb.1:                               // %.preheader31.preheader
	mov	r7, -1
	mov	t2, 0
	mov	t1, 1
	mov	r4, 1
	jmp	.LBB179_4
.LBB179_2:                              //   in Loop: Header=BB179_4 Depth=1
	mov	t1, r6
	sub	t1, r7
	mov	r4, 1
.LBB179_3:                              //   in Loop: Header=BB179_4 Depth=1
	mov	t2, r6
	mov	r6, r4
	add	r6, t2
	mov	t3, r6
add	t3, -2147483648
	jge	t3, t0, .LBB179_10
.LBB179_4:                              // %.preheader31
                                        // =>This Inner Loop Header: Depth=1
	mov	t3, r2
	add	t3, r6
	mov	t4, t3
	rem	t4, 2
	mul	t4, 255
add	t4, 1
	mov	t5, t3
	rem	t5, 4
	div	t5, 2
	div	t3, 4
	mov	t3, [t3]
	mul	t5, 65535
add	t5, 1
	mul	t5, t4
	div	t3, t5
	mov	t4, r2
	add	t4, r7
	add	t4, r4
	rem	t3, 256
	mov	t5, t4
	rem	t5, 2
	mul	t5, 255
add	t5, 1
	mov	t6, t4
	rem	t6, 4
	div	t6, 2
	div	t4, 4
	mov	t4, [t4]
	mul	t6, 65535
add	t6, 1
	mul	t6, t5
	div	t4, t6
	rem	t4, 256
	mov	t5, t3
add	t5, -2147483648
	mov	t6, t4
add	t6, -2147483648
	jl	t5, t6, .LBB179_2
// %bb.5:                               //   in Loop: Header=BB179_4 Depth=1
	rem	t4, 256
	rem	t3, 256
	jne	t3, t4, .LBB179_8
// %bb.6:                               //   in Loop: Header=BB179_4 Depth=1
	jne	r4, t1, .LBB179_9
// %bb.7:                               //   in Loop: Header=BB179_4 Depth=1
	add	t2, t1
	mov	r4, 1
	mov	r6, t2
	jmp	.LBB179_3
.LBB179_8:                              //   in Loop: Header=BB179_4 Depth=1
	mov	r6, t2
add	r6, 1
	mov	r4, 1
	mov	r7, t2
	mov	t1, 1
	jmp	.LBB179_3
.LBB179_9:                              //   in Loop: Header=BB179_4 Depth=1
add	r4, 1
	mov	r6, t2
	jmp	.LBB179_3
.LBB179_10:                             // %.preheader30.preheader
	mov	t2, -1
	mov	t4, 0
	mov	t3, 1
	mov	r6, 1
	mov	r4, 1
	jmp	.LBB179_13
.LBB179_11:                             //   in Loop: Header=BB179_13 Depth=1
	mov	r6, t3
	sub	r6, t2
	mov	r4, 1
.LBB179_12:                             //   in Loop: Header=BB179_13 Depth=1
	mov	t4, t3
	mov	t3, r4
	add	t3, t4
	mov	t5, t3
add	t5, -2147483648
	jge	t5, t0, .LBB179_19
.LBB179_13:                             // %.preheader30
                                        // =>This Inner Loop Header: Depth=1
	mov	t5, r2
	add	t5, t3
	mov	t6, t5
	rem	t6, 2
	mul	t6, 255
add	t6, 1
	mov	t7, t5
	rem	t7, 4
	div	t7, 2
	div	t5, 4
	mov	t5, [t5]
	mul	t7, 65535
add	t7, 1
	mul	t7, t6
	div	t5, t7
	mov	t6, r2
	add	t6, t2
	add	t6, r4
	rem	t5, 256
	mov	t7, t6
	rem	t7, 2
	mul	t7, 255
add	t7, 1
	mov	rax, t6
	rem	rax, 4
	div	rax, 2
	div	t6, 4
	mov	t6, [t6]
	mul	rax, 65535
add	rax, 1
	mul	rax, t7
	div	t6, rax
	rem	t6, 256
	mov	t7, t5
add	t7, -2147483648
	mov	rax, t6
add	rax, -2147483648
	jl	rax, t7, .LBB179_11
// %bb.14:                              //   in Loop: Header=BB179_13 Depth=1
	rem	t6, 256
	rem	t5, 256
	jne	t5, t6, .LBB179_17
// %bb.15:                              //   in Loop: Header=BB179_13 Depth=1
	jne	r4, r6, .LBB179_18
// %bb.16:                              //   in Loop: Header=BB179_13 Depth=1
	add	t4, r6
	mov	r4, 1
	mov	t3, t4
	jmp	.LBB179_12
.LBB179_17:                             //   in Loop: Header=BB179_13 Depth=1
	mov	t3, t4
add	t3, 1
	mov	r4, 1
	mov	t2, t4
	mov	r6, 1
	jmp	.LBB179_12
.LBB179_18:                             //   in Loop: Header=BB179_13 Depth=1
add	r4, 1
	mov	t3, t4
	jmp	.LBB179_12
.LBB179_19:
	mov	r4, r7
add	r4, 1
	mov	t0, t2
add	t0, 1
add	r7, -2147483647
add	t2, -2147483647
	inline execute if score t2 vm_regs < r7 vm_regs run scoreboard players operation r6 vm_regs = t1 vm_regs
	inline execute if score t2 vm_regs > r7 vm_regs run scoreboard players operation r4 vm_regs = t0 vm_regs
.LBB179_20:
sub	rsp, 265
	mov	[rsp+264], x0                   // 4-byte Spill
	mov	[rsp+263], x1                   // 4-byte Spill
	mov	[rsp+262], x2                   // 4-byte Spill
	mov	[rsp+261], x3                   // 4-byte Spill
	mov	[rsp+260], x4                   // 4-byte Spill
	mov	[rsp+259], x5                   // 4-byte Spill
	mov	[rsp+258], x6                   // 4-byte Spill
	mov	[rsp+257], x7                   // 4-byte Spill
	mov	[rsp+256], x8                   // 4-byte Spill
.LBB179_21:                             // =>This Inner Loop Header: Depth=1
	mov	r7, rsp
	mul	r7, 4
	add	r7, r5
	div	r7, 4
add	r5, 4
	mov	[r7], r3
	jne	r5, 1024, .LBB179_21
// %bb.22:
	jz	r3, .LBB179_25
// %bb.23:                              // %.preheader28.preheader
	mov	r5, r3
add	r5, -1
	mov	r7, r2
.LBB179_24:                             // %.preheader28
                                        // =>This Inner Loop Header: Depth=1
	mov	t0, r7
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r7
	rem	t1, 4
	div	t1, 2
	mov	t2, r7
	div	t2, 4
	mov	t2, [t2]
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	div	t2, t1
	rem	t2, 256
	mul	t2, 4
	mov	t0, rsp
	mul	t0, 4
	add	t0, t2
	div	t0, 4
	mov	[t0], r5
add	r5, -1
add	r7, 1
	jne	r5, -1, .LBB179_24
.LBB179_25:                             // %.loopexit29
	mov	t0, r2
	mov	r5, r4
add	r5, -2147483648
	add	t0, r6
	jge	r5, -2147483644, .LBB179_27
// %bb.26:
	mov	t2, r4
	mov	r7, r2
	mov	t1, t2
	jnz	t2, .LBB179_28
	jmp	.LBB179_30
.LBB179_27:
	mov	t4, t0
	mov	t5, r2
	call	__mcasm_and_255
	mov	r7, rax
	mov	t2, t0
	add	t2, r2
	sub	t2, r7
	rem	t2, 4
	mov	t1, r4
	mov	r7, r2
	jz	t2, .LBB179_70
.LBB179_28:                             // %.loopexit7.i
                                        // =>This Inner Loop Header: Depth=1
	mov	t2, r7
	rem	t2, 2
	mul	t2, 255
add	t2, 1
	mov	t3, r7
	rem	t3, 4
	div	t3, 2
	mov	t4, r7
	div	t4, 4
	mov	t4, [t4]
	mul	t3, 65535
add	t3, 1
	mul	t3, t2
	div	t4, t3
	mov	t2, t0
	rem	t2, 2
	mul	t2, 255
add	t2, 1
	mov	t3, t0
	rem	t3, 4
	div	t3, 2
	mul	t3, 65535
	mov	t5, t0
	div	t5, 4
	mov	t5, [t5]
add	t3, 1
	mul	t3, t2
	rem	t4, 256
	div	t5, t3
	rem	t5, 256
	jne	t4, t5, .LBB179_50
// %bb.29:                              //   in Loop: Header=BB179_28 Depth=1
add	t1, -1
add	r7, 1
add	t0, 1
	jnz	t1, .LBB179_28
.LBB179_30:                             // %memcmp.exit.thread
	mov	t0, r3
	div	t0, 2048
	rem	t0, 2
	mul	t0, 2048
	mov	r7, r3
	sub	r7, t0
add	r7, 2048
	mov	t0, r3
	sub	t0, r6
	mov	t1, r3
add	t1, -1
	mov	t2, 1
	sub	t2, r4
	mov	t3, r0
add	t3, -1
	mov	t4, r2
add	t4, -1
	mov	t5, 0
	mov	t6, t1
add	t6, -2147483648
	mov	t7, 0
	jmp	.LBB179_34
.LBB179_31:                             // %._crit_edge
                                        //   in Loop: Header=BB179_34 Depth=1
add	x3, 1
	mov	x2, x3
.LBB179_32:                             //   in Loop: Header=BB179_34 Depth=1
	mov	x0, t7
add	x0, -2147483647
add	x2, -2147483648
	mov	x1, r6
	mov	t7, t0
	jl	x2, x0, .LBB179_69
.LBB179_33:                             //   in Loop: Header=BB179_34 Depth=1
	add	t5, x1
.LBB179_34:                             // =>This Loop Header: Depth=1
                                        //     Child Loop BB179_36 Depth 2
                                        //     Child Loop BB179_45 Depth 2
                                        //     Child Loop BB179_48 Depth 2
	mov	x0, r1
	sub	x0, r3
add	x0, -2147483648
	mov	rax, t5
add	rax, -2147483648
	jle	rax, x0, .LBB179_40
// %bb.35:                              //   in Loop: Header=BB179_34 Depth=1
	mov	x0, r0
	add	x0, r1
	mov	x2, x0
	add	x2, r7
	mov	x3, r7
	mov	x1, x0
.LBB179_36:                             //   Parent Loop BB179_34 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	x4, x1
	rem	x4, 2
	mul	x4, 255
add	x4, 1
	mov	x5, x1
	rem	x5, 4
	div	x5, 2
	mov	x6, x1
	div	x6, 4
	mov	x6, [x6]
	mul	x5, 65535
add	x5, 1
	mul	x5, x4
	div	x6, x5
	rem	x6, 256
	jz	x6, .LBB179_39
// %bb.37:                              //   in Loop: Header=BB179_36 Depth=2
add	x3, -1
add	x1, 1
	jnz	x3, .LBB179_36
// %bb.38:                              //   in Loop: Header=BB179_34 Depth=1
	mov	x1, x2
.LBB179_39:                             // %strnlen.exit
                                        //   in Loop: Header=BB179_34 Depth=1
	sub	x1, x0
	add	r1, x1
	mov	x0, r1
	sub	x0, r3
add	x0, -2147483648
	jg	rax, x0, .LBB179_68
.LBB179_40:                             //   in Loop: Header=BB179_34 Depth=1
	mov	rax, r0
	add	rax, t5
	mov	x0, rax
	add	x0, r3
add	x0, -1
	mov	x1, x0
	rem	x1, 2
	mul	x1, 255
add	x1, 1
	mov	x2, x0
	rem	x2, 4
	div	x2, 2
	div	x0, 4
	mov	x0, [x0]
	mul	x2, 65535
add	x2, 1
	mul	x2, x1
	div	x0, x2
	rem	x0, 256
	mul	x0, 4
	mov	x1, rsp
	mul	x1, 4
	add	x1, x0
	div	x1, 4
	mov	x1, [x1]
	jz	x1, .LBB179_43
// %bb.41:                              //   in Loop: Header=BB179_34 Depth=1
	mov	rax, r6
add	rax, -2147483648
	mov	x0, x1
add	x0, -2147483648
	inline execute unless score t7 vm_regs matches 0 if score x0 vm_regs < rax vm_regs run scoreboard players operation x1 vm_regs = t0 vm_regs
.LBB179_42:                             //   in Loop: Header=BB179_34 Depth=1
	mov	t7, 0
	jmp	.LBB179_33
.LBB179_43:                             //   in Loop: Header=BB179_34 Depth=1
	mov	x0, t7
add	x0, -2147483648
	mov	x2, t7
	inline execute if score r5 vm_regs > x0 vm_regs run scoreboard players operation x2 vm_regs = r4 vm_regs
	mov	x1, x2
add	x1, -2147483648
	jge	x1, t6, .LBB179_47
// %bb.44:                              // %.preheader.preheader
                                        //   in Loop: Header=BB179_34 Depth=1
	mov	x1, t2
	add	x1, x2
	mov	x3, t1
	sub	x3, x2
	mov	x4, r2
	add	x4, x2
	add	x2, t5
	add	x2, r0
.LBB179_45:                             // %.preheader
                                        //   Parent Loop BB179_34 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	x5, x4
	rem	x5, 2
	mul	x5, 255
add	x5, 1
	mov	x6, x4
	rem	x6, 4
	div	x6, 2
	mov	x7, x4
	div	x7, 4
	mov	x7, [x7]
	mul	x6, 65535
add	x6, 1
	mul	x6, x5
	div	x7, x6
	mov	x5, x2
	rem	x5, 2
	mul	x5, 255
add	x5, 1
	mov	x6, x2
	rem	x6, 4
	div	x6, 2
	mul	x6, 65535
	mov	x8, x2
	div	x8, 4
	mov	x8, [x8]
add	x6, 1
	mul	x6, x5
	rem	x7, 256
	div	x8, x6
	rem	x8, 256
	jne	x7, x8, .LBB179_42
// %bb.46:                              //   in Loop: Header=BB179_45 Depth=2
add	x1, 1
add	x3, -1
add	x4, 1
add	x2, 1
	jnz	x3, .LBB179_45
.LBB179_47:                             // %.loopexit
                                        //   in Loop: Header=BB179_34 Depth=1
	mov	x2, r4
	inline execute if score x0 vm_regs < r5 vm_regs run scoreboard players operation x2 vm_regs = t7 vm_regs
	mov	x1, t3
	add	x1, t5
	mov	x4, r4
.LBB179_48:                             //   Parent Loop BB179_34 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	x3, x4
add	x3, -2147483648
	jge	x0, x3, .LBB179_32
// %bb.49:                              //   in Loop: Header=BB179_48 Depth=2
	mov	x3, x4
	mov	x5, t4
	add	x5, x4
add	x3, -1
	mov	x6, x5
	rem	x6, 2
	mul	x6, 255
add	x6, 1
	mov	x7, x5
	rem	x7, 4
	div	x7, 2
	div	x5, 4
	mov	x5, [x5]
	mul	x7, 65535
add	x7, 1
	mul	x7, x6
	div	x5, x7
	add	x4, x1
	rem	x5, 256
	mov	x6, x4
	rem	x6, 2
	mul	x6, 255
add	x6, 1
	mov	x7, x4
	rem	x7, 4
	div	x7, 2
	div	x4, 4
	mov	x8, [x4]
	mul	x7, 65535
add	x7, 1
	mul	x7, x6
	div	x8, x7
	rem	x8, 256
	mov	x4, x3
	je	x5, x8, .LBB179_48
	jmp	.LBB179_31
.LBB179_50:                             // %memcmp.exit
	mov	r6, r3
	sub	r6, r4
	mov	r7, r6
add	r7, -2147483648
	inline execute if score r5 vm_regs > r7 vm_regs run scoreboard players operation r6 vm_regs = r4 vm_regs
	mov	t0, r3
	div	t0, 2048
	rem	t0, 2
	mul	t0, 2048
	mov	r7, r3
	sub	r7, t0
	mov	t0, r3
add	t0, -1
add	r7, 2048
	mov	t1, t0
	sub	t1, r4
	mov	t2, r2
	add	t2, r4
	mov	t3, r0
	add	t3, r4
	mov	t4, r0
add	t4, -1
add	r2, -1
	mov	t5, 0
add	t0, -2147483648
	jmp	.LBB179_55
.LBB179_51:                             //   in Loop: Header=BB179_55 Depth=1
	mov	rax, x0
.LBB179_52:                             // %strnlen.exit21
                                        //   in Loop: Header=BB179_55 Depth=1
	sub	rax, t7
	add	r1, rax
	mov	t7, r1
	sub	t7, r3
add	t7, -2147483648
	jg	t6, t7, .LBB179_68
.LBB179_53:                             //   in Loop: Header=BB179_55 Depth=1
	mov	rax, r0
	add	rax, t5
	mov	t6, rax
	add	t6, r3
add	t6, -1
	mov	t7, t6
	rem	t7, 2
	mul	t7, 255
add	t7, 1
	mov	x0, t6
	rem	x0, 4
	div	x0, 2
	div	t6, 4
	mov	t6, [t6]
	mul	x0, 65535
add	x0, 1
	mul	x0, t7
	div	t6, x0
	rem	t6, 256
	mul	t6, 4
	mov	t7, rsp
	mul	t7, 4
	add	t7, t6
	div	t7, 4
	mov	t6, [t7]
	jz	t6, .LBB179_59
// %bb.54:                              //   in Loop: Header=BB179_55 Depth=1
	add	t5, t6
.LBB179_55:                             // =>This Loop Header: Depth=1
                                        //     Child Loop BB179_57 Depth 2
                                        //     Child Loop BB179_61 Depth 2
                                        //     Child Loop BB179_64 Depth 2
	mov	t7, r1
	sub	t7, r3
add	t7, -2147483648
	mov	t6, t5
add	t6, -2147483648
	jle	t6, t7, .LBB179_53
// %bb.56:                              //   in Loop: Header=BB179_55 Depth=1
	mov	t7, r0
	add	t7, r1
	mov	x0, t7
	add	x0, r7
	mov	x1, r7
	mov	rax, t7
.LBB179_57:                             //   Parent Loop BB179_55 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	x2, rax
	rem	x2, 2
	mul	x2, 255
add	x2, 1
	mov	x3, rax
	rem	x3, 4
	div	x3, 2
	mov	x4, rax
	div	x4, 4
	mov	x4, [x4]
	mul	x3, 65535
add	x3, 1
	mul	x3, x2
	div	x4, x3
	rem	x4, 256
	jz	x4, .LBB179_52
// %bb.58:                              //   in Loop: Header=BB179_57 Depth=2
add	x1, -1
add	rax, 1
	jnz	x1, .LBB179_57
	jmp	.LBB179_51
.LBB179_59:                             //   in Loop: Header=BB179_55 Depth=1
	jle	t0, r5, .LBB179_63
// %bb.60:                              // %.preheader25.preheader
                                        //   in Loop: Header=BB179_55 Depth=1
	mov	t7, t3
	add	t7, t5
	mov	t6, 0
.LBB179_61:                             // %.preheader25
                                        //   Parent Loop BB179_55 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	x0, t2
	add	x0, t6
	mov	x1, x0
	rem	x1, 2
	mul	x1, 255
add	x1, 1
	mov	x2, x0
	rem	x2, 4
	div	x2, 2
	div	x0, 4
	mov	x0, [x0]
	mul	x2, 65535
add	x2, 1
	mul	x2, x1
	div	x0, x2
	mov	x1, t7
	add	x1, t6
	rem	x0, 256
	mov	x2, x1
	rem	x2, 2
	mul	x2, 255
add	x2, 1
	mov	x3, x1
	rem	x3, 4
	div	x3, 2
	div	x1, 4
	mov	x1, [x1]
	mul	x3, 65535
add	x3, 1
	mul	x3, x2
	div	x1, x3
	rem	x1, 256
	jne	x0, x1, .LBB179_67
// %bb.62:                              //   in Loop: Header=BB179_61 Depth=2
add	t6, 1
	jne	t1, t6, .LBB179_61
.LBB179_63:                             // %.loopexit26.preheader
                                        //   in Loop: Header=BB179_55 Depth=1
	mov	t6, t4
	add	t6, t5
	mov	t7, r4
.LBB179_64:                             // %.loopexit26
                                        //   Parent Loop BB179_55 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	jz	t7, .LBB179_69
// %bb.65:                              //   in Loop: Header=BB179_64 Depth=2
	mov	x0, t7
	mov	x1, r2
	add	x1, t7
add	x0, -1
	mov	x2, x1
	rem	x2, 2
	mul	x2, 255
add	x2, 1
	mov	x3, x1
	rem	x3, 4
	div	x3, 2
	div	x1, 4
	mov	x1, [x1]
	mul	x3, 65535
add	x3, 1
	mul	x3, x2
	div	x1, x3
	add	t7, t6
	rem	x1, 256
	mov	x2, t7
	rem	x2, 2
	mul	x2, 255
add	x2, 1
	mov	x3, t7
	rem	x3, 4
	div	x3, 2
	div	t7, 4
	mov	x4, [t7]
	mul	x3, 65535
add	x3, 1
	mul	x3, x2
	div	x4, x3
	rem	x4, 256
	mov	t7, x0
	je	x1, x4, .LBB179_64
// %bb.66:                              //   in Loop: Header=BB179_55 Depth=1
	mov	t6, r6
.LBB179_67:                             // %.loopexit24
                                        //   in Loop: Header=BB179_55 Depth=1
	add	t5, t6
add	t5, 1
	jmp	.LBB179_55
.LBB179_68:
	mov	rax, 0
.LBB179_69:                             // %.loopexit22
	mov	x8, [rsp+256]                   // 4-byte Reload
	mov	x7, [rsp+257]                   // 4-byte Reload
	mov	x6, [rsp+258]                   // 4-byte Reload
	mov	x5, [rsp+259]                   // 4-byte Reload
	mov	x4, [rsp+260]                   // 4-byte Reload
	mov	x3, [rsp+261]                   // 4-byte Reload
	mov	x2, [rsp+262]                   // 4-byte Reload
	mov	x1, [rsp+263]                   // 4-byte Reload
	mov	x0, [rsp+264]                   // 4-byte Reload
add	rsp, 265
	ret
.LBB179_70:                             // %.preheader.i.preheader
	mov	r7, r2
	mov	t1, r4
.LBB179_71:                             // %.preheader.i
                                        // =>This Inner Loop Header: Depth=1
	mov	t0, r7
	add	t0, r6
	mov	t2, r7
	div	t2, 4
	mov	t2, [t2]
	mov	t3, t0
	div	t3, 4
	mov	t3, [t3]
	jne	t2, t3, .LBB179_28
// %bb.72:                              //   in Loop: Header=BB179_71 Depth=1
	mov	t2, t1
add	t2, -4
	mov	t0, t1
add	t0, 2147483644
add	r7, 4
	mov	t1, t2
	jg	t0, -2147483645, .LBB179_71
// %bb.73:                              // %.loopexit8.i.loopexit
	mov	t0, r7
	add	t0, r6
	mov	t1, t2
	jnz	t2, .LBB179_28
	jmp	.LBB179_30
// -- End function
// -- Begin function strstr
strstr:                                 // @strstr
// %bb.0:
	mov	r2, r1
	mov	r3, r1
	rem	r3, 2
	mul	r3, 255
	mov	r6, r1
	rem	r6, 4
add	r3, 1
	mov	r4, r6
	div	r4, 2
	div	r1, 4
	mov	r1, [r1]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	div	r1, r4
	rem	r1, 256
	jz	r1, .LBB180_9
// %bb.1:
	mov	r5, r2
add	r5, 1
	mov	r4, r5
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r7, r5
	rem	r7, 4
	div	r7, 2
	mov	r3, r5
	div	r3, 4
	mov	r3, [r3]
	mul	r7, 65535
add	r7, 1
	mul	r7, r4
	div	r3, r7
	rem	r3, 256
	jz	r3, .LBB180_10
// %bb.2:
	mov	r4, r2
add	r4, 2
	mov	r7, r4
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r4
	rem	t0, 4
	div	t0, 2
	div	r4, 4
	mov	r4, [r4]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	div	r4, t0
	rem	r4, 256
	jz	r4, .LBB180_11
// %bb.3:
	mov	r7, r2
add	r7, 3
	mov	t0, r7
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r7
	rem	t1, 4
	div	t1, 2
	div	r7, 4
	mov	r7, [r7]
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	div	r7, t1
	rem	r7, 256
	jz	r7, .LBB180_16
// %bb.4:
	mov	t0, r2
add	t0, 4
	mov	t1, t0
	rem	t1, 2
	mul	t1, 255
add	t1, 1
	mov	t2, t0
	rem	t2, 4
	div	t2, 2
	div	t0, 4
	mov	t0, [t0]
	mul	t2, 65535
add	t2, 1
	mul	t2, t1
	div	t0, t2
	rem	t0, 256
	jz	t0, .LBB180_21
// %bb.5:
	mov	r1, r2
	jz	r6, .LBB180_27
// %bb.6:                               // %.preheader1.i.preheader
	mov	r3, r2
.LBB180_7:                              // %.preheader1.i
                                        // =>This Inner Loop Header: Depth=1
add	r3, 1
	mov	r1, r3
	rem	r1, 4
	jz	r1, .LBB180_26
// %bb.8:                               //   in Loop: Header=BB180_7 Depth=1
	mov	r1, r5
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r4, r5
	rem	r4, 4
	div	r4, 2
	mov	r6, r5
	div	r6, 4
	mov	r6, [r6]
	mul	r4, 65535
add	r4, 1
	mul	r4, r1
	div	r6, r4
	rem	r6, 256
add	r5, 1
	jnz	r6, .LBB180_7
	jmp	.LBB180_31
.LBB180_9:                              // %._crit_edge
	mov	rax, r0
	ret
.LBB180_10:
	rem	r1, 256
	mov	r2, r1
	div	r2, 128
	rem	r2, 2
	mul	r2, 128
	add	r2, r2
	sub	r1, r2
	call	strchr
	ret
.LBB180_11:
	mov	r4, r0
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r0
	rem	r5, 4
	div	r5, 2
	mov	r2, r0
	div	r2, 4
	mov	r2, [r2]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	r2, r5
	rem	r2, 256
	jz	r2, .LBB180_42
// %bb.12:                              // %.preheader.preheader
	rem	r1, 256
	mul	r1, 65536
	rem	r3, 256
	add	r3, r1
add	r0, -2
	mov	r1, 0
	mov	rax, r0
.LBB180_13:                             // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	rem	r2, 256
	mul	r1, 65536
	add	r1, r2
add	rax, 1
	je	r3, r1, .LBB180_15
// %bb.14:                              // %.preheader
                                        //   in Loop: Header=BB180_13 Depth=1
add	r0, 3
	mov	r4, r0
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r0
	rem	r5, 4
	div	r5, 2
	div	r0, 4
	mov	r2, [r0]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	r2, r5
	rem	r2, 256
	mov	r4, r2
	rem	r4, 256
	mov	r0, rax
	jnz	r4, .LBB180_13
.LBB180_15:
	inline execute unless score r3 vm_regs = r1 vm_regs run scoreboard players set rax vm_regs 0
	ret
.LBB180_16:
	mov	r5, r0
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r0
	rem	r6, 4
	div	r6, 2
	mov	r2, r0
	div	r2, 4
	mov	r2, [r2]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r2, r6
	rem	r2, 256
	jz	r2, .LBB180_42
// %bb.17:                              // %.preheader22.preheader
	mul	r1, 16777216
	rem	r3, 256
	mul	r3, 65536
	add	r3, r1
	rem	r4, 256
	mul	r4, 256
	add	r4, r3
add	r0, -3
	mov	r1, 0
	mov	rax, r0
.LBB180_18:                             // %.preheader22
                                        // =>This Inner Loop Header: Depth=1
	rem	r2, 256
	add	r1, r2
	mul	r1, 256
add	rax, 1
	je	r4, r1, .LBB180_20
// %bb.19:                              // %.preheader22
                                        //   in Loop: Header=BB180_18 Depth=1
add	r0, 4
	mov	r3, r0
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r5, r0
	rem	r5, 4
	div	r5, 2
	div	r0, 4
	mov	r2, [r0]
	mul	r5, 65535
add	r5, 1
	mul	r5, r3
	div	r2, r5
	rem	r2, 256
	mov	r3, r2
	rem	r3, 256
	mov	r0, rax
	jnz	r3, .LBB180_18
.LBB180_20:
	inline execute unless score r4 vm_regs = r1 vm_regs run scoreboard players set rax vm_regs 0
	ret
.LBB180_21:
	mov	r5, r0
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r0
	rem	r6, 4
	div	r6, 2
	mov	r2, r0
	div	r2, 4
	mov	r2, [r2]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r2, r6
	rem	r2, 256
	jz	r2, .LBB180_42
// %bb.22:                              // %.preheader23.preheader
	mul	r1, 16777216
	rem	r3, 256
	mul	r3, 65536
	add	r3, r1
	rem	r4, 256
	mul	r4, 256
	add	r4, r3
	rem	r7, 256
	add	r7, r4
add	r0, -4
	mov	r1, 0
	mov	rax, r0
.LBB180_23:                             // %.preheader23
                                        // =>This Inner Loop Header: Depth=1
	rem	r2, 256
	mul	r1, 256
	mov	r0, rax
add	r0, 5
	add	r1, r2
	mov	r3, r0
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r0
	rem	r4, 4
	div	r4, 2
	div	r0, 4
	mov	r2, [r0]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	div	r2, r4
	rem	r2, 256
add	rax, 1
	jz	r2, .LBB180_25
// %bb.24:                              // %.preheader23
                                        //   in Loop: Header=BB180_23 Depth=1
	jne	r7, r1, .LBB180_23
.LBB180_25:
	inline execute unless score r7 vm_regs = r1 vm_regs run scoreboard players set rax vm_regs 0
	ret
.LBB180_42:
	mov	rax, 0
	ret
.LBB180_26:
	mov	r1, r5
.LBB180_27:                             // %.loopexit.i.preheader
	mov	r4, r1
add	r4, -1
.LBB180_28:                             // %.loopexit.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r3, r1
	div	r3, 4
	mov	r5, [r3]
	mov	r3, r4
	mov	r6, r5
	rem	r6, 256
	mov	r7, r5
	div	r7, 256
	rem	r7, 256
	mov	t0, r5
	div	t0, 65536
	rem	t0, 256
	div	r5, 16777216
	rem	r5, 256
	mul	r5, r6
	mul	r5, r7
	mul	r5, t0
add	r1, 4
add	r4, 4
	jnz	r5, .LBB180_28
// %bb.29:                              // %.preheader.i.preheader
	mov	r4, -4
.LBB180_30:                             // %.preheader.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r5, r1
	add	r5, r4
	mov	r6, r5
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r5
	rem	r7, 4
	div	r7, 2
	div	r5, 4
	mov	r5, [r5]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	div	r5, r7
	rem	r5, 256
add	r3, 1
add	r4, 1
	jnz	r5, .LBB180_30
.LBB180_31:                             // %strlen.exit
	sub	r3, r2
	mov	r1, r3
	div	r1, 512
	rem	r1, 2
	mul	r1, 512
	mov	r4, r3
	sub	r4, r1
add	r4, 512
	mov	r5, r0
	add	r5, r4
	mov	r6, 0
.LBB180_32:                             // =>This Inner Loop Header: Depth=1
	mov	r1, r0
	add	r1, r6
	mov	r7, r1
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r1
	rem	t0, 4
	div	t0, 2
	mov	t1, r1
	div	t1, 4
	mov	t1, [t1]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	div	t1, t0
	rem	t1, 256
	jz	t1, .LBB180_35
// %bb.33:                              //   in Loop: Header=BB180_32 Depth=1
add	r6, 1
	jne	r4, r6, .LBB180_32
// %bb.34:
	mov	r1, r5
.LBB180_35:                             // %strnlen.exit
	sub	r1, r0
	mov	r5, r1
add	r5, -2147483648
	mov	r4, r3
add	r4, -2147483648
	mov	rax, 0
	jge	r5, r4, .LBB180_36
// %bb.82:
	ret
.LBB180_36:
	jg	r4, -2147483394, .LBB180_81
// %bb.37:
sub	rsp, 16
	add	r1, r0
	mov	r6, r3
	mov	r7, rsp
	mul	r7, 4
add	r6, 1
	mov	t0, r7
	rem	t0, 4
	mov	r5, r6
	rem	r5, 256
	jz	t0, .LBB180_43
// %bb.38:
	mov	t1, rsp
	mul	t1, 4
	mov	t0, t1
	rem	t0, 4
	mov	r7, rsp
	mul	r7, 4
add	r7, 1
	mov	t2, t1
	rem	t2, 2
	mul	t2, 255
add	t2, 1
	mov	t3, t0
	div	t1, 4
	mov	t4, [t1]
	div	t3, 2
	mul	t3, 65535
add	t3, 1
	mul	t3, t2
	mov	t2, t4
	div	t2, t3
	rem	t2, 256
	mov	t5, r5
	sub	t5, t2
	mul	t5, t3
	add	t5, t4
	mov	[t1], t5
	mov	t1, 63
	je	t0, 3, .LBB180_44
// %bb.39:
	mov	r7, rsp
	mul	r7, 4
add	r7, 2
	mov	t1, rsp
	mul	t1, 4
add	t1, 1
	mov	t2, t1
	rem	t2, 2
	mul	t2, 255
add	t2, 1
	mov	t3, t1
	rem	t3, 4
	div	t1, 4
	mov	t4, [t1]
	div	t3, 2
	mul	t3, 65535
add	t3, 1
	mul	t3, t2
	mov	t2, t4
	div	t2, t3
	rem	t2, 256
	mov	t5, r5
	sub	t5, t2
	mul	t5, t3
	add	t5, t4
	mov	[t1], t5
	mov	t1, 62
	je	t0, 2, .LBB180_44
// %bb.40:
	mov	r7, rsp
	mul	r7, 4
add	r7, 3
	mov	t1, rsp
	mul	t1, 4
add	t1, 2
	mov	t2, t1
	rem	t2, 2
	mul	t2, 255
add	t2, 1
	mov	t3, t1
	rem	t3, 4
	div	t1, 4
	mov	t4, [t1]
	div	t3, 2
	mul	t3, 65535
add	t3, 1
	mul	t3, t2
	mov	t2, t4
	div	t2, t3
	rem	t2, 256
	mov	t5, r5
	sub	t5, t2
	mul	t5, t3
	add	t5, t4
	mov	[t1], t5
	mov	t1, 61
	je	t0, 1, .LBB180_44
// %bb.41:
	mov	r7, rsp
	mul	r7, 4
add	r7, 4
	mov	t0, rsp
	mul	t0, 4
add	t0, 3
	mov	t1, t0
	rem	t1, 2
	mul	t1, 255
add	t1, 1
	mov	t2, t0
	rem	t2, 4
	div	t0, 4
	mov	t3, [t0]
	div	t2, 2
	mul	t2, 65535
add	t2, 1
	mul	t2, t1
	mov	t1, t3
	div	t1, t2
	rem	t1, 256
	mov	t4, r5
	sub	t4, t1
	mul	t4, t2
	add	t4, t3
	mov	[t0], t4
	mov	t1, 60
	jmp	.LBB180_44
.LBB180_43:
	mov	t1, 64
.LBB180_44:                             // %.preheader.i16.preheader
	sub	r1, r3
	mul	r6, 16843009
.LBB180_45:                             // %.preheader.i16
                                        // =>This Inner Loop Header: Depth=1
	mov	t0, t1
	mov	t2, r7
add	t2, 4
	mov	t3, r7
	div	t3, 4
	mov	[t3], r6
	mov	t3, r7
add	t3, 8
	div	t2, 4
	mov	[t2], r6
	mov	t2, r7
add	t2, 12
	div	t3, 4
	mov	[t3], r6
add	r7, 16
	div	t2, 4
	mov	[t2], r6
add	t0, 2147483632
add	t1, -16
	jg	t0, -2147483633, .LBB180_45
// %bb.46:
	mov	t0, t1
add	t0, 16
	jl	t0, 20, .LBB180_49
// %bb.47:
	mov	t2, r7
	mov	t0, t1
.LBB180_48:                             // %.preheader175
                                        // =>This Inner Loop Header: Depth=1
add	t2, 4
	div	r7, 4
add	t0, -4
	mov	t3, t1
add	t3, 2147483644
	mov	[r7], r6
	mov	r7, t2
	mov	t1, t0
	jg	t3, -2147483645, .LBB180_48
	jmp	.LBB180_50
.LBB180_49:
	mov	t0, t1
	mov	t2, r7
.LBB180_50:                             // %.loopexit5.i
	jz	t0, .LBB180_53
// %bb.51:
	mov	r6, t2
.LBB180_52:                             // =>This Inner Loop Header: Depth=1
add	t0, -1
add	r6, 1
	mov	r7, t2
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t1, t2
	rem	t1, 4
	div	t2, 4
	mov	t3, [t2]
	div	t1, 2
	mul	t1, 65535
add	t1, 1
	mul	t1, r7
	mov	r7, t3
	div	r7, t1
	rem	r7, 256
	mov	t4, r5
	sub	t4, r7
	mul	t4, t1
	add	t4, t3
	mov	[t2], t4
	mov	t2, r6
	jnz	t0, .LBB180_52
.LBB180_53:                             // %memset.exit
	jz	r3, .LBB180_58
// %bb.54:                              // %.preheader27.preheader
	mov	r5, r2
	mov	r6, r3
.LBB180_55:                             // %.preheader27
                                        // =>This Inner Loop Header: Depth=1
	mov	r7, r5
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r5
	rem	t0, 4
	div	t0, 2
	mov	t1, r5
	div	t1, 4
	mov	t1, [t1]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	div	t1, t0
	rem	t1, 256
	rem	t1, 64
	mov	r7, rsp
	mul	r7, 4
	add	r7, t1
	mov	t0, r7
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r7
	rem	t1, 4
	div	t1, 2
	div	r7, 4
	mov	t2, [r7]
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	mov	t0, r6
	rem	t0, 256
	mov	t3, t2
	div	t3, t1
	rem	t3, 256
	sub	t0, t3
	mul	t0, t1
	add	t0, t2
	mov	[r7], t0
add	r6, -1
add	r5, 1
	jnz	r6, .LBB180_55
	jmp	.LBB180_58
.LBB180_56:                             //   in Loop: Header=BB180_58 Depth=1
	mov	t0, r6
.LBB180_57:                             // %strnlen.exit21
                                        //   in Loop: Header=BB180_58 Depth=1
	sub	t0, r5
	add	r1, t0
	mov	r5, r1
add	r5, -2147483648
	mov	r6, r0
add	r6, -2147483648
	jg	r6, r5, .LBB180_79
.LBB180_58:                             // =>This Loop Header: Depth=1
                                        //     Child Loop BB180_70 Depth 2
                                        //       Child Loop BB180_72 Depth 3
                                        //       Child Loop BB180_77 Depth 3
                                        //     Child Loop BB180_65 Depth 2
                                        //       Child Loop BB180_66 Depth 3
                                        //     Child Loop BB180_61 Depth 2
	mov	r5, r0
add	r5, -1
	mov	r0, r5
	add	r0, r3
	mov	r6, r0
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r0
	rem	r7, 4
	div	r7, 2
	div	r0, 4
	mov	r0, [r0]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	div	r0, r7
	rem	r0, 256
	rem	r0, 64
	mov	r6, rsp
	mul	r6, 4
	add	r6, r0
	mov	r7, r6
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r6
	rem	t0, 4
	div	t0, 2
	div	r6, 4
	mov	r0, [r6]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	div	r0, t0
	rem	r0, 256
	add	r0, r5
	mov	r6, r0
add	r6, -2147483648
	mov	r5, r1
add	r5, -2147483648
	jle	r6, r5, .LBB180_63
.LBB180_59:                             // %.loopexit
                                        //   in Loop: Header=BB180_58 Depth=1
	mov	r5, r1
	add	r5, r3
	mov	r6, r5
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r5
	rem	r7, 4
	div	r7, 2
	mov	t0, r5
	div	t0, 4
	mov	t0, [t0]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	div	t0, r7
	rem	t0, 256
	jz	t0, .LBB180_79
// %bb.60:                              //   in Loop: Header=BB180_58 Depth=1
	mov	r6, r5
add	r6, 2048
	mov	r7, 0
.LBB180_61:                             //   Parent Loop BB180_58 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	je	r7, 2047, .LBB180_56
// %bb.62:                              // %thread-pre-split
                                        //   in Loop: Header=BB180_61 Depth=2
add	r7, 1
	mov	t0, r7
	add	t0, r5
	mov	t1, t0
	rem	t1, 2
	mul	t1, 255
add	t1, 1
	mov	t2, t0
	rem	t2, 4
	div	t2, 2
	mov	t3, t0
	div	t3, 4
	mov	t3, [t3]
	mul	t2, 65535
add	t2, 1
	mul	t2, t1
	div	t3, t2
	rem	t3, 256
	jnz	t3, .LBB180_61
	jmp	.LBB180_57
.LBB180_63:                             // %.preheader24
                                        //   in Loop: Header=BB180_58 Depth=1
	jge	r4, -2147483644, .LBB180_70
// %bb.64:                              // %.preheader24.split.us
                                        //   in Loop: Header=BB180_58 Depth=1
	jz	r3, .LBB180_80
.LBB180_65:                             // %.loopexit8.i.us
                                        //   Parent Loop BB180_58 Depth=1
                                        // =>  This Loop Header: Depth=2
                                        //       Child Loop BB180_66 Depth 3
	mov	r6, 0
.LBB180_66:                             //   Parent Loop BB180_58 Depth=1
                                        //     Parent Loop BB180_65 Depth=2
                                        // =>    This Inner Loop Header: Depth=3
	mov	r7, r2
	mov	t0, r0
	add	t0, r6
	add	r7, r6
	mov	t1, t0
	rem	t1, 2
	mul	t1, 255
add	t1, 1
	mov	t2, t0
	rem	t2, 4
	div	t2, 2
	div	t0, 4
	mov	t0, [t0]
	mul	t2, 65535
add	t2, 1
	mul	t2, t1
	div	t0, t2
	rem	t0, 256
	mov	t1, r7
	rem	t1, 2
	mul	t1, 255
add	t1, 1
	mov	t2, r7
	rem	t2, 4
	div	t2, 2
	div	r7, 4
	mov	r7, [r7]
	mul	t2, 65535
add	t2, 1
	mul	t2, t1
	div	r7, t2
	rem	r7, 256
	jne	t0, r7, .LBB180_68
// %bb.67:                              //   in Loop: Header=BB180_66 Depth=3
add	r6, 1
	jne	r3, r6, .LBB180_66
	jmp	.LBB180_80
.LBB180_68:                             // %memcmp.exit.us
                                        //   in Loop: Header=BB180_65 Depth=2
	mov	r6, r0
	add	r6, r3
	mov	r7, r6
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r6
	rem	t0, 4
	div	t0, 2
	div	r6, 4
	mov	r6, [r6]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	div	r6, t0
	rem	r6, 256
	rem	r6, 64
	mov	r7, rsp
	mul	r7, 4
	add	r7, r6
	mov	r6, r7
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	t0, r7
	rem	t0, 4
	div	t0, 2
	div	r7, 4
	mov	r7, [r7]
	mul	t0, 65535
add	t0, 1
	mul	t0, r6
	div	r7, t0
	rem	r7, 256
	add	r0, r7
	mov	r6, r0
add	r6, -2147483648
	jle	r6, r5, .LBB180_65
	jmp	.LBB180_59
.LBB180_70:                             // %.preheader24.split
                                        //   Parent Loop BB180_58 Depth=1
                                        // =>  This Loop Header: Depth=2
                                        //       Child Loop BB180_72 Depth 3
                                        //       Child Loop BB180_77 Depth 3
	mov	t4, r0
	mov	t5, r2
	call	__mcasm_and_255
	mov	r6, rax
	mov	t1, r0
	add	t1, r2
	sub	t1, r6
	rem	t1, 4
	mov	r6, r3
	mov	r7, r2
	mov	t0, r0
	jnz	t1, .LBB180_77
// %bb.71:                              // %.preheader.i19.preheader
                                        //   in Loop: Header=BB180_70 Depth=2
	mov	t1, 0
	mov	t2, r3
.LBB180_72:                             // %.preheader.i19
                                        //   Parent Loop BB180_58 Depth=1
                                        //     Parent Loop BB180_70 Depth=2
                                        // =>    This Inner Loop Header: Depth=3
	mov	r7, r2
	mov	t0, r0
	add	t0, t1
	add	r7, t1
	mov	r6, t0
	div	r6, 4
	mov	r6, [r6]
	mov	t3, r7
	div	t3, 4
	mov	t3, [t3]
	jne	r6, t3, .LBB180_76
// %bb.73:                              //   in Loop: Header=BB180_72 Depth=3
	mov	r6, t2
add	r6, -4
	mov	r7, t2
add	r7, 2147483644
add	t1, 4
	mov	t2, r6
	jg	r7, -2147483645, .LBB180_72
// %bb.74:                              // %.loopexit8.i.loopexit
                                        //   in Loop: Header=BB180_70 Depth=2
	jz	r6, .LBB180_80
// %bb.75:                              //   in Loop: Header=BB180_70 Depth=2
	mov	r7, r2
	add	r7, t1
	add	t1, r0
	mov	t0, t1
	jmp	.LBB180_77
.LBB180_76:                             // %.loopexit7.i17.preheader.loopexit
                                        //   in Loop: Header=BB180_70 Depth=2
	mov	r6, t2
.LBB180_77:                             // %.loopexit7.i17
                                        //   Parent Loop BB180_58 Depth=1
                                        //     Parent Loop BB180_70 Depth=2
                                        // =>    This Inner Loop Header: Depth=3
	mov	t1, t0
	rem	t1, 2
	mul	t1, 255
add	t1, 1
	mov	t2, t0
	rem	t2, 4
	div	t2, 2
	mov	t3, t0
	div	t3, 4
	mov	t3, [t3]
	mul	t2, 65535
add	t2, 1
	mul	t2, t1
	div	t3, t2
	mov	t1, r7
	rem	t1, 2
	mul	t1, 255
add	t1, 1
	mov	t2, r7
	rem	t2, 4
	div	t2, 2
	mul	t2, 65535
	mov	t4, r7
	div	t4, 4
	mov	t4, [t4]
add	t2, 1
	mul	t2, t1
	rem	t3, 256
	div	t4, t2
	rem	t4, 256
	jne	t3, t4, .LBB180_69
// %bb.78:                              //   in Loop: Header=BB180_77 Depth=3
add	r6, -1
add	t0, 1
add	r7, 1
	jnz	r6, .LBB180_77
	jmp	.LBB180_80
.LBB180_69:                             // %memcmp.exit
                                        //   in Loop: Header=BB180_70 Depth=2
	mov	r6, r0
	add	r6, r3
	mov	r7, r6
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r6
	rem	t0, 4
	div	t0, 2
	div	r6, 4
	mov	r6, [r6]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	div	r6, t0
	rem	r6, 256
	rem	r6, 64
	mov	r7, rsp
	mul	r7, 4
	add	r7, r6
	mov	r6, r7
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	t0, r7
	rem	t0, 4
	div	t0, 2
	div	r7, 4
	mov	r7, [r7]
	mul	t0, 65535
add	t0, 1
	mul	t0, r6
	div	r7, t0
	rem	r7, 256
	add	r0, r7
	mov	r6, r0
add	r6, -2147483648
	jle	r6, r5, .LBB180_70
	jmp	.LBB180_59
.LBB180_79:
	mov	r0, 0
.LBB180_80:                             // %memcmp.exit.thread
	mov	rax, r0
add	rsp, 16
	ret
.LBB180_81:
	call	two_way_long_needle.66
	ret
// -- End function
// -- Begin function strtok
strtok:                                 // @strtok
// %bb.0:
	mov	rax, r0
	jnz	r0, .LBB181_3
// %bb.1:
	mov	r0, mcasm_static_8cf77b0b921ae0b6753c14c7201d7e81
	mov	rax, [r0]
	jz	rax, .LBB181_2
.LBB181_3:                              // %.preheader7.i.preheader
	mov	r0, rax
.LBB181_4:                              // %.preheader7.i
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB181_5 Depth 2
	mov	r3, rax
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, rax
	rem	r4, 4
	div	r4, 2
	mul	r4, 65535
	mov	r2, rax
	div	r2, 4
	mov	r2, [r2]
add	r4, 1
	mul	r4, r3
add	r0, 1
	div	r2, r4
	rem	r2, 256
	rem	r2, 256
	mov	r3, r1
.LBB181_5:                              //   Parent Loop BB181_4 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r5, r3
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r3
	rem	r6, 4
	div	r6, 2
	mov	r4, r3
	div	r4, 4
	mov	r4, [r4]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r4, r6
	rem	r4, 256
	jz	r4, .LBB181_8
// %bb.6:                               //   in Loop: Header=BB181_5 Depth=2
	rem	r4, 256
add	r3, 1
	jne	r2, r4, .LBB181_5
// %bb.7:                               //   in Loop: Header=BB181_4 Depth=1
	mov	rax, r0
	jmp	.LBB181_4
.LBB181_8:                              // %.loopexit.i
	jz	r2, .LBB181_9
.LBB181_11:                             // %.preheader.i
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB181_12 Depth 2
	mov	r2, r0
add	r0, 1
	mov	r5, r2
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r3, r2
	rem	r3, 4
	div	r3, 2
	div	r2, 4
	mov	r4, [r2]
	mul	r3, 65535
add	r3, 1
	mul	r3, r5
	div	r4, r3
	rem	r4, 256
	rem	r4, 256
	mov	r5, r1
.LBB181_12:                             //   Parent Loop BB181_11 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r7, r5
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r5
	rem	t0, 4
	div	t0, 2
	mov	r6, r5
	div	r6, 4
	mov	r6, [r6]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	div	r6, t0
	rem	r6, 256
	je	r6, r4, .LBB181_13
// %bb.10:                              //   in Loop: Header=BB181_12 Depth=2
	rem	r6, 256
add	r5, 1
	jnz	r6, .LBB181_12
	jmp	.LBB181_11
.LBB181_13:
	jz	r4, .LBB181_14
// %bb.15:
	mov	r1, [r2]
	mov	r4, 0
	mov	r5, r1
	div	r5, r3
	rem	r5, 256
	sub	r4, r5
	mul	r4, r3
	add	r4, r1
	mov	[r2], r4
	mov	r1, mcasm_static_8cf77b0b921ae0b6753c14c7201d7e81
	mov	[r1], r0
	ret
.LBB181_9:
	mov	r0, 0
	mov	rax, 0
	mov	r1, mcasm_static_8cf77b0b921ae0b6753c14c7201d7e81
	mov	[r1], r0
	ret
.LBB181_14:
	mov	r0, 0
	mov	r1, mcasm_static_8cf77b0b921ae0b6753c14c7201d7e81
	mov	[r1], r0
	ret
.LBB181_2:
	mov	rax, 0
	ret
// -- End function
// -- Begin function __strtok_r
__strtok_r:                             // @__strtok_r
// %bb.0:
	mov	rax, r0
	jnz	r0, .LBB182_4
// %bb.1:
	mov	r0, r2
	div	r0, 4
	mov	rax, [r0]
	jz	rax, .LBB182_2
.LBB182_4:
	mov	r0, rax
	jz	r3, .LBB182_9
.LBB182_5:                              // %.preheader7
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB182_6 Depth 2
	mov	r4, rax
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, rax
	rem	r5, 4
	div	r5, 2
	mov	r3, rax
	div	r3, 4
	mov	r3, [r3]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	r3, r5
	rem	r3, 256
add	r0, 1
	mov	r4, r3
	rem	r4, 256
	mov	r5, r1
.LBB182_6:                              //   Parent Loop BB182_5 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r7, r5
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r5
	rem	t0, 4
	div	t0, 2
	mov	r6, r5
	div	r6, 4
	mov	r6, [r6]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	div	r6, t0
	rem	r6, 256
	jz	r6, .LBB182_13
// %bb.7:                               //   in Loop: Header=BB182_6 Depth=2
	rem	r6, 256
add	r5, 1
	jne	r4, r6, .LBB182_6
// %bb.8:                               //   in Loop: Header=BB182_5 Depth=1
	mov	rax, r0
	jmp	.LBB182_5
.LBB182_9:
	mov	r6, rax
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r4, rax
	rem	r4, 4
	div	r4, 2
	mov	r5, rax
	div	r5, 4
	mov	r3, [r5]
	mul	r4, 65535
add	r4, 1
	mul	r4, r6
	div	r3, r4
	rem	r3, 256
add	r0, 1
	mov	r6, r3
	rem	r6, 256
	mov	r7, r1
.LBB182_10:                             // =>This Inner Loop Header: Depth=1
	mov	t1, r7
	rem	t1, 2
	mul	t1, 255
add	t1, 1
	mov	t2, r7
	rem	t2, 4
	div	t2, 2
	mov	t0, r7
	div	t0, 4
	mov	t0, [t0]
	mul	t2, 65535
add	t2, 1
	mul	t2, t1
	div	t0, t2
	rem	t0, 256
	jz	t0, .LBB182_13
// %bb.11:                              //   in Loop: Header=BB182_10 Depth=1
	rem	t0, 256
add	r7, 1
	jne	r6, t0, .LBB182_10
// %bb.12:
	div	r2, 4
	mov	[r2], r0
	mov	r0, [r5]
	mov	r1, 0
	mov	r2, r0
	div	r2, r4
	rem	r2, 256
	sub	r1, r2
	mul	r1, r4
	add	r1, r0
	mov	[r5], r1
	ret
.LBB182_13:                             // %.loopexit
	rem	r3, 256
	jz	r3, .LBB182_14
.LBB182_16:                             // %.preheader
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB182_17 Depth 2
	mov	r3, r0
add	r0, 1
	mov	r6, r3
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r4, r3
	rem	r4, 4
	div	r4, 2
	div	r3, 4
	mov	r5, [r3]
	mul	r4, 65535
add	r4, 1
	mul	r4, r6
	div	r5, r4
	rem	r5, 256
	rem	r5, 256
	mov	r6, r1
.LBB182_17:                             //   Parent Loop BB182_16 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	t0, r6
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r6
	rem	t1, 4
	div	t1, 2
	mov	r7, r6
	div	r7, 4
	mov	r7, [r7]
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	div	r7, t1
	rem	r7, 256
	je	r7, r5, .LBB182_18
// %bb.15:                              //   in Loop: Header=BB182_17 Depth=2
	rem	r7, 256
add	r6, 1
	jnz	r7, .LBB182_17
	jmp	.LBB182_16
.LBB182_18:
	jz	r5, .LBB182_19
// %bb.20:
	mov	r1, [r3]
	mov	r5, 0
	mov	r6, r1
	div	r6, r4
	rem	r6, 256
	sub	r5, r6
	mul	r5, r4
	add	r5, r1
	mov	[r3], r5
	div	r2, 4
	mov	[r2], r0
	ret
.LBB182_14:
	div	r2, 4
	mov	[r2], 0
	mov	rax, 0
	ret
.LBB182_19:
	mov	r0, 0
	div	r2, 4
	mov	[r2], r0
	ret
.LBB182_2:
	mov	rax, 0
	ret
// -- End function
// -- Begin function strtok_r
strtok_r:                               // @strtok_r
// %bb.0:
	mov	rax, r0
	div	r2, 4
	jnz	r0, .LBB183_3
// %bb.1:
	mov	rax, [r2]
	jz	rax, .LBB183_2
.LBB183_3:                              // %.preheader31
	mov	r0, rax
.LBB183_4:                              // =>This Loop Header: Depth=1
                                        //     Child Loop BB183_5 Depth 2
	mov	r4, rax
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, rax
	rem	r5, 4
	div	r5, 2
	mul	r5, 65535
	mov	r3, rax
	div	r3, 4
	mov	r3, [r3]
add	r5, 1
	mul	r5, r4
add	r0, 1
	div	r3, r5
	rem	r3, 256
	rem	r3, 256
	mov	r4, r1
.LBB183_5:                              //   Parent Loop BB183_4 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r6, r4
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r4
	rem	r7, 4
	div	r7, 2
	mov	r5, r4
	div	r5, 4
	mov	r5, [r5]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	div	r5, r7
	rem	r5, 256
	jz	r5, .LBB183_8
// %bb.6:                               //   in Loop: Header=BB183_5 Depth=2
	rem	r5, 256
add	r4, 1
	jne	r3, r5, .LBB183_5
// %bb.7:                               //   in Loop: Header=BB183_4 Depth=1
	mov	rax, r0
	jmp	.LBB183_4
.LBB183_8:
	jz	r3, .LBB183_9
.LBB183_11:                             // %.preheader
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB183_12 Depth 2
	mov	r3, r0
add	r0, 1
	mov	r6, r3
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r4, r3
	rem	r4, 4
	div	r4, 2
	div	r3, 4
	mov	r5, [r3]
	mul	r4, 65535
add	r4, 1
	mul	r4, r6
	div	r5, r4
	rem	r5, 256
	rem	r5, 256
	mov	r6, r1
.LBB183_12:                             //   Parent Loop BB183_11 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	t0, r6
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r6
	rem	t1, 4
	div	t1, 2
	mov	r7, r6
	div	r7, 4
	mov	r7, [r7]
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	div	r7, t1
	rem	r7, 256
	je	r7, r5, .LBB183_13
// %bb.10:                              //   in Loop: Header=BB183_12 Depth=2
	rem	r7, 256
add	r6, 1
	jnz	r7, .LBB183_12
	jmp	.LBB183_11
.LBB183_13:
	jz	r5, .LBB183_14
// %bb.15:
	mov	r1, [r3]
	mov	r5, 0
	mov	r6, r1
	div	r6, r4
	rem	r6, 256
	sub	r5, r6
	mul	r5, r4
	add	r5, r1
	mov	[r3], r5
	mov	[r2], r0
	ret
.LBB183_9:
	mov	r0, 0
	mov	rax, 0
	mov	[r2], r0
	ret
.LBB183_14:
	mov	r0, 0
	mov	[r2], r0
	ret
.LBB183_2:
	mov	rax, 0
	ret
// -- End function
// -- Begin function mbrtoc16
mbrtoc16:                               // @mbrtoc16
// %bb.0:
	jz	r1, .LBB184_1
// %bb.2:
	jz	r2, .LBB184_3
// %bb.4:
	mov	r2, r1
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r1
	rem	r3, 4
	div	r3, 2
	div	r1, 4
	mov	r1, [r1]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	div	r1, r3
	rem	r1, 256
	mul	r1, 16777216
	div	r1, 16777216
	jle	r1, -1, .LBB184_5
// %bb.6:
	inline execute store success score rax vm_regs unless score r1 vm_regs matches 0
	jnz	r0, .LBB184_8
	jmp	.LBB184_9
.LBB184_1:
	mov	rax, 0
                                        // implicit-def: $r1
	jz	r0, .LBB184_9
.LBB184_8:
	rem	r1, 65536
	mov	r2, r0
	div	r2, 4
	mov	r3, [r2]
	rem	r0, 4
	div	r0, 2
	mul	r0, 65535
add	r0, 1
	mov	r4, r3
	div	r4, r0
	rem	r4, 65536
	sub	r1, r4
	mul	r1, r0
	add	r1, r3
	mov	[r2], r1
.LBB184_9:                              // %mbrtowc.exit.thread
	ret
.LBB184_3:
	mov	rax, -2
	ret
.LBB184_5:
	mov	r0, mcasm_static_65f94e8333e398b8ab4c2eb8b4427db0
	mov	[r0], 84
	mov	rax, -1
	ret
// -- End function
// -- Begin function c16rtomb
c16rtomb:                               // @c16rtomb
// %bb.0:
	jz	r0, .LBB185_5
// %bb.1:
	mov	r2, r1
add	r2, -2147483648
	jl	r2, -2147483520, .LBB185_3
// %bb.2:
	mov	r0, mcasm_static_65f94e8333e398b8ab4c2eb8b4427db0
	mov	[r0], 84
	mov	rax, -1
	ret
.LBB185_5:                              // %.wcrtomb.exit_crit_edge
	mov	rax, 1
	ret
.LBB185_3:
	mov	r2, r0
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r0
	rem	r3, 4
	div	r3, 2
	div	r0, 4
	mov	r4, [r0]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	rem	r1, 256
	mov	r2, r4
	div	r2, r3
	rem	r2, 256
	sub	r1, r2
	mul	r1, r3
	add	r1, r4
	mov	[r0], r1
	mov	rax, 1
	ret
// -- End function
// -- Begin function mbrtoc32
mbrtoc32:                               // @mbrtoc32
// %bb.0:
	jz	r1, .LBB186_1
// %bb.2:
	jz	r2, .LBB186_3
// %bb.4:
	mov	r2, r1
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r1
	rem	r3, 4
	div	r3, 2
	div	r1, 4
	mov	r1, [r1]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	div	r1, r3
	rem	r1, 256
	mul	r1, 16777216
	div	r1, 16777216
	jle	r1, -1, .LBB186_5
// %bb.6:
	inline execute store success score rax vm_regs unless score r1 vm_regs matches 0
	jnz	r0, .LBB186_8
	jmp	.LBB186_9
.LBB186_1:
	mov	rax, 0
                                        // implicit-def: $r1
	jz	r0, .LBB186_9
.LBB186_8:
	div	r0, 4
	mov	[r0], r1
.LBB186_9:                              // %mbrtowc.exit.thread
	ret
.LBB186_3:
	mov	rax, -2
	ret
.LBB186_5:
	mov	r0, mcasm_static_65f94e8333e398b8ab4c2eb8b4427db0
	mov	[r0], 84
	mov	rax, -1
	ret
// -- End function
// -- Begin function c32rtomb
c32rtomb:                               // @c32rtomb
// %bb.0:
	jz	r0, .LBB187_5
// %bb.1:
	mov	r2, r1
add	r2, -2147483648
	jl	r2, -2147483520, .LBB187_3
// %bb.2:
	mov	r0, mcasm_static_65f94e8333e398b8ab4c2eb8b4427db0
	mov	[r0], 84
	mov	rax, -1
	ret
.LBB187_5:                              // %.wcrtomb.exit_crit_edge
	mov	rax, 1
	ret
.LBB187_3:
	mov	r2, r0
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r0
	rem	r3, 4
	div	r3, 2
	div	r0, 4
	mov	r4, [r0]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	rem	r1, 256
	mov	r2, r4
	div	r2, r3
	rem	r2, 256
	sub	r1, r2
	mul	r1, r3
	add	r1, r4
	mov	[r0], r1
	mov	rax, 1
	ret
// -- End function
// -- Begin function btowc
btowc:                                  // @btowc
// %bb.0:
	mov	rax, r0
add	r0, -2147483648
	inline execute unless score r0 vm_regs matches ..-2147483521 run scoreboard players set rax vm_regs -1
	ret
// -- End function
// -- Begin function wctob
wctob:                                  // @wctob
// %bb.0:
	mov	rax, r0
add	r0, -2147483648
	inline execute unless score r0 vm_regs matches ..-2147483521 run scoreboard players set rax vm_regs -1
	ret
// -- End function
// -- Begin function mbsinit
mbsinit:                                // @mbsinit
// %bb.0:
	jz	r0, .LBB190_2
// %bb.1:
	div	r0, 4
	mov	r0, [r0]
	inline execute store success score rax vm_regs if score r0 vm_regs matches 0
	ret
.LBB190_2:                              // %._crit_edge
	mov	rax, 1
	ret
// -- End function
// -- Begin function mbrtowc
mbrtowc:                                // @mbrtowc
// %bb.0:
	jz	r1, .LBB191_9
// %bb.1:
	jz	r2, .LBB191_2
// %bb.3:
	mov	r2, r1
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r1
	rem	r3, 4
	div	r3, 2
	div	r1, 4
	mov	r1, [r1]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	div	r1, r3
	rem	r1, 256
	mov	r3, r1
	div	r3, 128
	rem	r3, 2
	mul	r3, 128
	add	r3, r3
	mov	r2, r1
	sub	r2, r3
	jle	r2, -1, .LBB191_4
// %bb.5:
	jz	r0, .LBB191_7
// %bb.6:
	div	r0, 4
	mov	[r0], r1
.LBB191_7:
	rem	r2, 256
	inline execute store success score rax vm_regs unless score r2 vm_regs matches 0
	ret
.LBB191_9:                              // %._crit_edge
	mov	rax, 0
	ret
.LBB191_2:
	mov	rax, -2
	ret
.LBB191_4:
	mov	r0, mcasm_static_65f94e8333e398b8ab4c2eb8b4427db0
	mov	[r0], 84
	mov	rax, -1
	ret
// -- End function
// -- Begin function mbrlen
mbrlen:                                 // @mbrlen
// %bb.0:
	jz	r0, .LBB192_7
// %bb.1:
	jz	r1, .LBB192_2
// %bb.3:
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, r0
	rem	r2, 4
	div	r2, 2
	div	r0, 4
	mov	r0, [r0]
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	div	r0, r2
	rem	r0, 256
	mul	r0, 16777216
	div	r0, 16777216
	jle	r0, -1, .LBB192_4
// %bb.5:
	inline execute store success score rax vm_regs unless score r0 vm_regs matches 0
	ret
.LBB192_7:                              // %._crit_edge
	mov	rax, 0
	ret
.LBB192_2:
	mov	rax, -2
	ret
.LBB192_4:
	mov	r0, mcasm_static_65f94e8333e398b8ab4c2eb8b4427db0
	mov	[r0], 84
	mov	rax, -1
	ret
// -- End function
// -- Begin function wcrtomb
wcrtomb:                                // @wcrtomb
// %bb.0:
	jz	r0, .LBB193_5
// %bb.1:
	mov	r2, r1
add	r2, -2147483648
	jl	r2, -2147483520, .LBB193_3
// %bb.2:
	mov	r0, mcasm_static_65f94e8333e398b8ab4c2eb8b4427db0
	mov	[r0], 84
	mov	rax, -1
	ret
.LBB193_5:                              // %._crit_edge
	mov	rax, 1
	ret
.LBB193_3:
	mov	r2, r0
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r0
	rem	r3, 4
	div	r3, 2
	div	r0, 4
	mov	r4, [r0]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	rem	r1, 256
	mov	r2, r4
	div	r2, r3
	rem	r2, 256
	sub	r1, r2
	mul	r1, r3
	add	r1, r4
	mov	[r0], r1
	mov	rax, 1
	ret
// -- End function
// -- Begin function mbstowcs
mbstowcs:                               // @mbstowcs
// %bb.0:
	jz	r0, .LBB194_5
// %bb.1:                               // %.preheader9.preheader
	mov	rax, 0
	mov	r3, r2
add	r3, -2147483648
	mov	r4, r0
	jmp	.LBB194_2
.LBB194_15:                             //   in Loop: Header=BB194_2 Depth=1
add	rax, 1
add	r4, 4
	je	r2, rax, .LBB194_16
.LBB194_2:                              // %.preheader9
                                        // =>This Inner Loop Header: Depth=1
	mov	r5, r1
	add	r5, rax
	mov	r6, r5
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r5
	rem	r7, 4
	div	r7, 2
	div	r5, 4
	mov	r5, [r5]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	div	r5, r7
	rem	r5, 256
	mul	r5, 16777216
	div	r5, 16777216
	jz	r5, .LBB194_10
// %bb.3:                               //   in Loop: Header=BB194_2 Depth=1
	jle	r5, -1, .LBB194_4
// %bb.13:                              //   in Loop: Header=BB194_2 Depth=1
	mov	r6, rax
add	r6, -2147483648
	jge	r6, r3, .LBB194_15
// %bb.14:                              //   in Loop: Header=BB194_2 Depth=1
	rem	r5, 256
	mov	r6, r4
	div	r6, 4
	mov	[r6], r5
	jmp	.LBB194_15
.LBB194_5:
	mov	r4, r1
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r1
	rem	r5, 4
	div	r5, 2
	mov	r3, r1
	div	r3, 4
	mov	r3, [r3]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	r3, r5
	rem	r3, 256
	jz	r3, .LBB194_6
// %bb.7:                               // %.preheader.preheader
add	r1, 1
	mov	rax, 0
.LBB194_8:                              // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	rem	r3, 256
	mov	r4, r3
	div	r4, 128
	rem	r4, 2
	mul	r4, 128
	add	r4, r4
	sub	r3, r4
	jl	r3, 0, .LBB194_4
// %bb.9:                               //   in Loop: Header=BB194_8 Depth=1
	mov	r3, r1
	add	r3, rax
	mov	r4, r3
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r3
	rem	r5, 4
	div	r5, 2
	div	r3, 4
	mov	r3, [r3]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	r3, r5
	rem	r3, 256
add	rax, 1
	jnz	r3, .LBB194_8
.LBB194_10:                             // %.loopexit8
	jz	r0, .LBB194_17
// %bb.11:                              // %.loopexit8
add	r2, -2147483648
	mov	r1, rax
add	r1, -2147483648
	jge	r1, r2, .LBB194_17
// %bb.12:
	mov	r1, rax
	mul	r1, 4
	add	r0, r1
	div	r0, 4
	mov	[r0], 0
	ret
.LBB194_4:                              // %.loopexit
	mov	r0, mcasm_static_65f94e8333e398b8ab4c2eb8b4427db0
	mov	[r0], 84
	mov	rax, -1
	ret
.LBB194_16:
	mov	rax, r2
.LBB194_17:                             // %.loopexit12
	ret
.LBB194_6:
	mov	rax, 0
	ret
// -- End function
// -- Begin function wcstombs
wcstombs:                               // @wcstombs
// %bb.0:
	jz	r0, .LBB195_5
// %bb.1:                               // %.preheader9.preheader
	mov	rax, 0
	div	r1, 4
	mov	r3, r2
add	r3, -2147483648
	jmp	.LBB195_2
.LBB195_15:                             //   in Loop: Header=BB195_2 Depth=1
add	rax, 1
add	r1, 1
	je	r2, rax, .LBB195_16
.LBB195_2:                              // %.preheader9
                                        // =>This Inner Loop Header: Depth=1
	mov	r4, [r1]
	jz	r4, .LBB195_10
// %bb.3:                               //   in Loop: Header=BB195_2 Depth=1
	mov	r5, r4
add	r5, -2147483648
	jge	r5, -2147483520, .LBB195_4
// %bb.13:                              //   in Loop: Header=BB195_2 Depth=1
	mov	r5, rax
add	r5, -2147483648
	jge	r5, r3, .LBB195_15
// %bb.14:                              //   in Loop: Header=BB195_2 Depth=1
	mov	r5, r0
	add	r5, rax
	mov	r6, r5
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r5
	rem	r7, 4
	div	r7, 2
	div	r5, 4
	mov	t0, [r5]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	rem	r4, 256
	mov	r6, t0
	div	r6, r7
	rem	r6, 256
	sub	r4, r6
	mul	r4, r7
	add	r4, t0
	mov	[r5], r4
	jmp	.LBB195_15
.LBB195_5:
	mov	r3, r1
	div	r3, 4
	mov	r3, [r3]
	jz	r3, .LBB195_6
// %bb.7:                               // %.preheader.preheader
add	r1, 4
	mov	rax, 0
.LBB195_8:                              // %.preheader
                                        // =>This Inner Loop Header: Depth=1
add	r3, -2147483648
	jg	r3, -2147483521, .LBB195_4
// %bb.9:                               //   in Loop: Header=BB195_8 Depth=1
	mov	r3, r1
	div	r3, 4
	mov	r3, [r3]
add	rax, 1
add	r1, 4
	jnz	r3, .LBB195_8
.LBB195_10:                             // %.loopexit8
	jz	r0, .LBB195_17
// %bb.11:                              // %.loopexit8
add	r2, -2147483648
	mov	r1, rax
add	r1, -2147483648
	jge	r1, r2, .LBB195_17
// %bb.12:
	add	r0, rax
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, r0
	rem	r2, 4
	div	r2, 2
	div	r0, 4
	mov	r3, [r0]
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	mov	r1, 0
	mov	r4, r3
	div	r4, r2
	rem	r4, 256
	sub	r1, r4
	mul	r1, r2
	add	r1, r3
	mov	[r0], r1
	ret
.LBB195_4:                              // %.loopexit
	mov	r0, mcasm_static_65f94e8333e398b8ab4c2eb8b4427db0
	mov	[r0], 84
	mov	rax, -1
	ret
.LBB195_16:
	mov	rax, r2
.LBB195_17:                             // %.loopexit12
	ret
.LBB195_6:
	mov	rax, 0
	ret
// -- End function
// -- Begin function wcslen
wcslen:                                 // @wcslen
// %bb.0:
	mov	rax, -1
	div	r0, 4
.LBB196_1:                              // =>This Inner Loop Header: Depth=1
	mov	r1, [r0]
add	rax, 1
add	r0, 1
	jnz	r1, .LBB196_1
// %bb.2:
	ret
// -- End function
// -- Begin function wcscpy
wcscpy:                                 // @wcscpy
// %bb.0:
	mov	rax, r0
	mov	r0, 0
.LBB197_1:                              // =>This Inner Loop Header: Depth=1
	mov	r2, r1
	add	r2, r0
	div	r2, 4
	mov	r2, [r2]
	mov	r3, rax
	add	r3, r0
	div	r3, 4
	mov	[r3], r2
add	r0, 4
	jnz	r2, .LBB197_1
// %bb.2:
	ret
// -- End function
// -- Begin function wcsncpy
wcsncpy:                                // @wcsncpy
// %bb.0:
	mov	rax, r0
	mov	r0, 0
	jz	r2, .LBB198_1
// %bb.4:                               // %.preheader3.preheader
	div	r1, 4
	mov	r3, rax
.LBB198_5:                              // %.preheader3
                                        // =>This Inner Loop Header: Depth=1
	mov	r4, [r1]
	jz	r4, .LBB198_1
// %bb.6:                               //   in Loop: Header=BB198_5 Depth=1
	mov	r5, r3
	div	r5, 4
	mov	[r5], r4
add	r0, 1
add	r3, 4
add	r1, 1
	jne	r2, r0, .LBB198_5
	jmp	.LBB198_7
.LBB198_1:                              // %.loopexit4
	mov	r1, r0
add	r1, -2147483648
	mov	r3, r2
add	r3, -2147483648
	jle	r3, r1, .LBB198_7
// %bb.2:                               // %.preheader.preheader
	sub	r2, r0
	mul	r0, 4
	add	r0, rax
	div	r0, 4
.LBB198_3:                              // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	[r0], 0
add	r2, -1
add	r0, 1
	jnz	r2, .LBB198_3
.LBB198_7:                              // %.loopexit
	ret
// -- End function
// -- Begin function wcscat
wcscat:                                 // @wcscat
// %bb.0:
	mov	rax, r0
	mov	r0, 0
.LBB199_1:                              // =>This Inner Loop Header: Depth=1
	mov	r2, rax
	add	r2, r0
	div	r2, 4
	mov	r2, [r2]
add	r0, 4
	jnz	r2, .LBB199_1
// %bb.2:
add	r0, -4
	div	r1, 4
.LBB199_3:                              // =>This Inner Loop Header: Depth=1
	mov	r2, rax
	mov	r3, [r1]
	add	r2, r0
add	r1, 1
	div	r2, 4
	mov	[r2], r3
add	r0, 4
	jnz	r3, .LBB199_3
// %bb.4:
	ret
// -- End function
// -- Begin function wcsncat
wcsncat:                                // @wcsncat
// %bb.0:
	mov	rax, r0
add	r0, -4
.LBB200_1:                              // =>This Inner Loop Header: Depth=1
add	r0, 4
	mov	r3, r0
	div	r3, 4
	mov	r3, [r3]
	jnz	r3, .LBB200_1
// %bb.2:
	mov	r3, 0
	jz	r2, .LBB200_7
// %bb.3:                               // %.preheader.preheader
	div	r1, 4
	mov	r4, r0
.LBB200_4:                              // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r5, [r1]
	jz	r5, .LBB200_7
// %bb.5:                               //   in Loop: Header=BB200_4 Depth=1
	mov	r6, r4
	div	r6, 4
	mov	[r6], r5
add	r3, 1
add	r4, 4
add	r1, 1
	jne	r2, r3, .LBB200_4
// %bb.6:
	mov	r3, r2
.LBB200_7:                              // %.loopexit
	mul	r3, 4
	add	r0, r3
	div	r0, 4
	mov	[r0], 0
	ret
// -- End function
// -- Begin function wcscmp
wcscmp:                                 // @wcscmp
// %bb.0:
	mov	r2, r0
	div	r2, 4
	mov	r3, [r2]
	mov	r2, 0
	jz	r3, .LBB201_5
// %bb.1:                               // %.preheader.preheader
add	r0, 4
.LBB201_2:                              // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r4, r1
	div	r4, 4
	mov	r4, [r4]
	jne	r3, r4, .LBB201_3
// %bb.4:                               //   in Loop: Header=BB201_2 Depth=1
	mov	r3, r0
	div	r3, 4
	mov	r3, [r3]
add	r1, 4
add	r0, 4
	jnz	r3, .LBB201_2
	jmp	.LBB201_5
.LBB201_3:
	mov	r2, r3
.LBB201_5:                              // %.loopexit
	div	r1, 4
	mov	r0, [r1]
	inline execute store success score r1 vm_regs if score r2 vm_regs < r0 vm_regs
	inline execute store success score rax vm_regs if score r2 vm_regs > r0 vm_regs
	sub	rax, r1
	ret
// -- End function
// -- Begin function wcsncmp
wcsncmp:                                // @wcsncmp
// %bb.0:
	jz	r2, .LBB202_6
// %bb.1:                               // %.preheader.preheader
	div	r0, 4
	div	r1, 4
.LBB202_2:                              // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r3, [r0]
	mov	r4, [r1]
	jz	r3, .LBB202_7
// %bb.3:                               // %.preheader
                                        //   in Loop: Header=BB202_2 Depth=1
	jne	r3, r4, .LBB202_7
// %bb.4:                               //   in Loop: Header=BB202_2 Depth=1
add	r2, -1
add	r1, 1
add	r0, 1
	jnz	r2, .LBB202_2
.LBB202_6:                              // %..loopexit_crit_edge
	mov	rax, 0
	ret
.LBB202_7:
	inline execute store success score r0 vm_regs if score r3 vm_regs < r4 vm_regs
	inline execute store success score rax vm_regs if score r3 vm_regs > r4 vm_regs
	sub	rax, r0
	ret
// -- End function
// -- Begin function wcschr
wcschr:                                 // @wcschr
// %bb.0:
	mov	rax, r0
.LBB203_1:                              // =>This Inner Loop Header: Depth=1
	mov	r0, rax
	div	r0, 4
	mov	r0, [r0]
	je	r0, r1, .LBB203_4
// %bb.2:                               //   in Loop: Header=BB203_1 Depth=1
add	rax, 4
	jnz	r0, .LBB203_1
// %bb.3:
	mov	rax, 0
.LBB203_4:
	ret
// -- End function
// -- Begin function wcsrchr
wcsrchr:                                // @wcsrchr
// %bb.0:
	mov	rax, 0
.LBB204_1:                              // =>This Inner Loop Header: Depth=1
	mov	r2, r0
	div	r2, 4
	mov	r2, [r2]
	inline execute if score r2 vm_regs = r1 vm_regs run scoreboard players operation rax vm_regs = r0 vm_regs
add	r0, 4
	jnz	r2, .LBB204_1
// %bb.2:
	ret
// -- End function
// -- Begin function wcsspn
wcsspn:                                 // @wcsspn
// %bb.0:
	mov	r2, r0
	div	r2, 4
	mov	r2, [r2]
	jz	r2, .LBB205_7
// %bb.1:                               // %.preheader.preheader
	mov	rax, 0
	div	r1, 4
.LBB205_2:                              // %.preheader
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB205_3 Depth 2
	mov	r3, r1
.LBB205_3:                              //   Parent Loop BB205_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r4, [r3]
	je	r4, r2, .LBB205_5
// %bb.4:                               //   in Loop: Header=BB205_3 Depth=2
add	r3, 1
	jnz	r4, .LBB205_3
	jmp	.LBB205_6
.LBB205_5:                              //   in Loop: Header=BB205_2 Depth=1
add	rax, 1
	mov	r2, rax
	mul	r2, 4
	add	r2, r0
	div	r2, 4
	mov	r2, [r2]
	jnz	r2, .LBB205_2
.LBB205_6:                              // %.loopexit
	ret
.LBB205_7:                              // %..loopexit_crit_edge
	mov	rax, 0
	ret
// -- End function
// -- Begin function wcscspn
wcscspn:                                // @wcscspn
// %bb.0:
	mov	r2, r0
	div	r2, 4
	mov	r2, [r2]
	jz	r2, .LBB206_7
// %bb.1:                               // %.preheader.preheader
	mov	rax, 0
	div	r1, 4
.LBB206_2:                              // %.preheader
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB206_3 Depth 2
	mov	r3, r1
.LBB206_3:                              //   Parent Loop BB206_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r4, [r3]
	je	r4, r2, .LBB206_6
// %bb.4:                               //   in Loop: Header=BB206_3 Depth=2
add	r3, 1
	jnz	r4, .LBB206_3
// %bb.5:                               //   in Loop: Header=BB206_2 Depth=1
add	rax, 1
	mov	r2, rax
	mul	r2, 4
	add	r2, r0
	div	r2, 4
	mov	r2, [r2]
	jnz	r2, .LBB206_2
.LBB206_6:                              // %.loopexit
	ret
.LBB206_7:                              // %..loopexit_crit_edge
	mov	rax, 0
	ret
// -- End function
// -- Begin function wcspbrk
wcspbrk:                                // @wcspbrk
// %bb.0:
	mov	r2, r0
	div	r2, 4
	mov	r2, [r2]
	jz	r2, .LBB207_8
// %bb.1:                               // %.preheader.preheader
	div	r1, 4
.LBB207_2:                              // %.preheader
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB207_3 Depth 2
	mov	r3, r1
.LBB207_3:                              //   Parent Loop BB207_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r4, [r3]
	je	r4, r2, .LBB207_7
// %bb.4:                               //   in Loop: Header=BB207_3 Depth=2
add	r3, 1
	jnz	r4, .LBB207_3
// %bb.5:                               //   in Loop: Header=BB207_2 Depth=1
add	r0, 4
	mov	r2, r0
	div	r2, 4
	mov	r2, [r2]
	jnz	r2, .LBB207_2
// %bb.6:
	mov	r0, 0
.LBB207_7:                              // %.loopexit
	mov	rax, r0
	ret
.LBB207_8:                              // %..loopexit_crit_edge
	mov	rax, 0
	ret
// -- End function
// -- Begin function wcsstr
wcsstr:                                 // @wcsstr
// %bb.0:
	mov	r2, -1
	mov	r3, r1
	div	r3, 4
.LBB208_1:                              // =>This Inner Loop Header: Depth=1
	mov	r4, [r3]
add	r2, 1
add	r3, 1
	jnz	r4, .LBB208_1
// %bb.2:
	jz	r2, .LBB208_12
// %bb.3:
	mov	r3, r0
	div	r3, 4
	mov	r3, [r3]
	jz	r3, .LBB208_14
// %bb.4:                               // %.preheader.preheader
	mov	rax, 0
.LBB208_5:                              // %.preheader
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB208_6 Depth 2
	mov	r3, 0
	mov	r4, r2
.LBB208_6:                              //   Parent Loop BB208_5 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r5, r0
	add	r5, r3
	div	r5, 4
	mov	r5, [r5]
	mov	r6, r1
	add	r6, r3
	div	r6, 4
	mov	r6, [r6]
	jz	r5, .LBB208_9
// %bb.7:                               //   in Loop: Header=BB208_6 Depth=2
	jne	r5, r6, .LBB208_9
// %bb.8:                               //   in Loop: Header=BB208_6 Depth=2
add	r4, -1
add	r3, 4
	jnz	r4, .LBB208_6
	jmp	.LBB208_12
.LBB208_9:                              //   in Loop: Header=BB208_5 Depth=1
	je	r5, r6, .LBB208_12
// %bb.10:                              //   in Loop: Header=BB208_5 Depth=1
add	r0, 4
	mov	r3, r0
	div	r3, 4
	mov	r3, [r3]
	jnz	r3, .LBB208_5
// %bb.11:                              // %.loopexit
	ret
.LBB208_12:
	mov	rax, r0
	ret
.LBB208_14:
	mov	rax, 0
	ret
// -- End function
// -- Begin function iswalnum
iswalnum:                               // @iswalnum
// %bb.0:
	mov	r1, r0
add	r1, -2147483648
	jl	r1, -2147483520, .LBB209_1
// %bb.2:                               // %._crit_edge
	mov	rax, 0
	ret
.LBB209_1:
	mov	r1, r0
	rem	r1, 32
	mov	r2, r0
	div	r2, 64
	rem	r2, 2
	mul	r2, 64
	add	r2, r1
add	r2, 2147483583
add	r0, 2147483600
	mov	rax, 1
	inline execute if score r0 vm_regs matches -2147483638.. if score r2 vm_regs matches -2147483622.. run scoreboard players set rax vm_regs 0
	ret
// -- End function
// -- Begin function iswalpha
iswalpha:                               // @iswalpha
// %bb.0:
	mov	r1, r0
add	r1, -2147483648
	mov	r2, r0
	rem	r2, 32
	div	r0, 64
	mul	r0, 64
	add	r0, r2
add	r0, 2147483583
	mov	rax, 0
	inline execute unless score r1 vm_regs matches -2147483520.. unless score r0 vm_regs matches -2147483622.. run scoreboard players set rax vm_regs 1
	ret
// -- End function
// -- Begin function iswblank
iswblank:                               // @iswblank
// %bb.0:
	mov	rax, 1
	inline execute unless score r0 vm_regs matches 32 unless score r0 vm_regs matches 9 run scoreboard players set rax vm_regs 0
	ret
// -- End function
// -- Begin function iswcntrl
iswcntrl:                               // @iswcntrl
// %bb.0:
	mov	r1, r0
add	r1, -2147483648
	inline execute store success score r2 vm_regs unless score r1 vm_regs matches -2147483520..
	mov	r3, 1
	inline execute if score r1 vm_regs matches -2147483616.. unless score r0 vm_regs matches 127 run scoreboard players set r3 vm_regs 0
	rem	r3, 16
	rem	r2, 16
	mul	r2, 16
	add	r2, r3
	inline execute store result storage std:vm bitand.idx int 1 run scoreboard players get r2 vm_regs
	inline function std:_internal/bit_and_nibble with storage std:vm bitand
	mov	r0, rax
	mov	rax, r0
	ret
// -- End function
// -- Begin function iswdigit
iswdigit:                               // @iswdigit
// %bb.0:
add	r0, 2147483600
	inline execute store success score rax vm_regs unless score r0 vm_regs matches -2147483638..
	ret
// -- End function
// -- Begin function iswgraph
iswgraph:                               // @iswgraph
// %bb.0:
add	r0, 2147483615
	inline execute store success score rax vm_regs unless score r0 vm_regs matches -2147483554..
	ret
// -- End function
// -- Begin function iswlower
iswlower:                               // @iswlower
// %bb.0:
add	r0, 2147483551
	inline execute store success score rax vm_regs unless score r0 vm_regs matches -2147483622..
	ret
// -- End function
// -- Begin function iswprint
iswprint:                               // @iswprint
// %bb.0:
add	r0, 2147483616
	inline execute store success score rax vm_regs unless score r0 vm_regs matches -2147483553..
	ret
// -- End function
// -- Begin function iswpunct
iswpunct:                               // @iswpunct
// %bb.0:
	mov	r1, r0
add	r1, 2147483521
	jg	r1, 2147483553, .LBB217_1
// %bb.2:                               // %.ispunct.exit_crit_edge
	mov	rax, 0
	ret
.LBB217_1:
	mov	r1, r0
	rem	r1, 32
	mov	r2, r0
	div	r2, 64
	rem	r2, 2
	mul	r2, 64
	add	r2, r1
add	r2, 2147483557
add	r0, 2147483590
	mov	rax, 0
	inline execute unless score r0 vm_regs matches 2147483638.. unless score r2 vm_regs matches 2147483622.. run scoreboard players set rax vm_regs 1
	ret
// -- End function
// -- Begin function iswspace
iswspace:                               // @iswspace
// %bb.0:
	mov	r1, r0
add	r1, -2147483648
	jl	r1, -2147483520, .LBB218_1
// %bb.6:                               // %.isspace.exit_crit_edge
	mov	rax, 0
	ret
.LBB218_1:
	mov	r1, r0
add	r1, 2147483639
	mov	rax, 1
	jl	r1, -2147483646, .LBB218_5
// %bb.2:
	mov	r1, r0
add	r1, 2147483636
	jl	r1, -2147483646, .LBB218_5
// %bb.3:
	je	r0, 32, .LBB218_5
// %bb.4:
	inline execute store success score rax vm_regs if score r0 vm_regs matches 11
.LBB218_5:                              // %isspace.exit
	ret
// -- End function
// -- Begin function iswupper
iswupper:                               // @iswupper
// %bb.0:
add	r0, 2147483583
	inline execute store success score rax vm_regs unless score r0 vm_regs matches -2147483622..
	ret
// -- End function
// -- Begin function iswxdigit
iswxdigit:                              // @iswxdigit
// %bb.0:
	mov	r1, r0
add	r1, -2147483648
	jl	r1, -2147483520, .LBB220_1
// %bb.2:                               // %._crit_edge
	mov	rax, 0
	ret
.LBB220_1:
	mov	r1, r0
add	r1, 2147483600
	mov	r2, r0
	rem	r2, 32
	div	r0, 64
	rem	r0, 2
	mul	r0, 64
	add	r0, r2
add	r0, 2147483583
	mov	rax, 1
	inline execute if score r1 vm_regs matches -2147483638.. if score r0 vm_regs matches -2147483642.. run scoreboard players set rax vm_regs 0
	ret
// -- End function
// -- Begin function towlower
towlower:                               // @towlower
// %bb.0:
	mov	rax, r0
add	r0, 2147483557
	jle	r0, 2147483621, .LBB221_2
// %bb.1:
add	rax, 32
.LBB221_2:                              // %._crit_edge
	ret
// -- End function
// -- Begin function towupper
towupper:                               // @towupper
// %bb.0:
	mov	rax, r0
add	r0, 2147483525
	jle	r0, 2147483621, .LBB222_2
// %bb.1:
add	rax, -32
.LBB222_2:                              // %._crit_edge
	ret
// -- End function
// -- Begin function wctype
wctype:                                 // @wctype
// %bb.0:
	mov	r2, r0
	rem	r2, 4
	mov	r3, r0
	div	r3, 4
	jz	r2, .LBB223_2
// %bb.1:
	mov	r4, r0
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r2
	div	r5, 2
	mov	r1, [r3]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	r1, r5
	rem	r1, 256
	mov	r4, mcasm_static_771c177579009c871e4630b4fbb924ea
	jmp	.LBB223_3
.LBB223_2:
	mov	r1, [r3]
	mov	r4, mcasm_static_771c177579009c871e4630b4fbb924ea
	jne	r1, 1970170977, .LBB223_3
// %bb.4:                               // %.preheader5.i.preheader
	mul	r4, 4
	mov	r5, 1970170977
	mov	r6, r0
.LBB223_5:                              // %.preheader5.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r7, r5
	rem	r7, 256
	mov	t0, r5
	div	t0, 256
	rem	t0, 256
	mov	t1, r5
	div	t1, 65536
	rem	t1, 256
	div	r5, 16777216
	rem	r5, 256
	mul	r5, r7
	mul	r5, t0
	mul	r5, t1
	jz	r5, .LBB223_6
// %bb.8:                               //   in Loop: Header=BB223_5 Depth=1
add	r6, 4
add	r4, 4
	mov	r5, r6
	div	r5, 4
	mov	r5, [r5]
	mov	r7, r4
	div	r7, 4
	mov	r7, [r7]
	je	r5, r7, .LBB223_5
// %bb.9:
	mov	r7, r5
	rem	r7, 256
	jz	r7, .LBB223_10
.LBB223_11:                             // %.preheader.i.preheader
add	r6, 1
.LBB223_12:                             // %.preheader.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r7, r4
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r4
	rem	t0, 4
	div	t0, 2
	mov	t1, r4
	div	t1, 4
	mov	t1, [t1]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	div	t1, t0
	rem	t1, 256
	mov	r7, r5
	rem	r7, 256
	jne	r7, t1, .LBB223_15
// %bb.13:                              //   in Loop: Header=BB223_12 Depth=1
	mov	r7, r6
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r6
	rem	t0, 4
	div	t0, 2
	mul	t0, 65535
	mov	r5, r6
	div	r5, 4
	mov	r5, [r5]
add	t0, 1
	mul	t0, r7
add	r4, 1
	div	r5, t0
	rem	r5, 256
add	r6, 1
	jnz	r5, .LBB223_12
// %bb.14:
	mov	r5, 0
.LBB223_15:
	rem	r5, 256
	jmp	.LBB223_16
.LBB223_3:
	mul	r4, 4
	mov	r5, r1
	mov	r6, r0
	mov	r7, r5
	rem	r7, 256
	jnz	r7, .LBB223_11
.LBB223_10:
	mov	r5, 0
.LBB223_16:                             // %strcmp.exit
	mov	r6, r4
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r4
	rem	r7, 4
	div	r7, 2
	div	r4, 4
	mov	r4, [r4]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	div	r4, r7
	rem	r4, 256
	mov	rax, 1
	je	r5, r4, .LBB223_7
// %bb.17:
	mov	r4, mcasm_static_e62e7296d35681eb4fdc9618aa49b73b
	mul	r4, 4
	jz	r2, .LBB223_19
// %bb.18:
	mov	r5, r1
	mov	r6, r0
	jmp	.LBB223_24
.LBB223_19:
	mov	r1, [r3]
	mov	r5, r1
	mov	r6, r0
	jne	r1, 1752198241, .LBB223_24
// %bb.20:                              // %.preheader5.i2.preheader
	mov	r4, mcasm_static_e62e7296d35681eb4fdc9618aa49b73b
	mul	r4, 4
	mov	r5, 1752198241
	mov	r6, r0
.LBB223_21:                             // %.preheader5.i2
                                        // =>This Inner Loop Header: Depth=1
	mov	r7, r5
	rem	r7, 256
	mov	t0, r5
	div	t0, 256
	rem	t0, 256
	mov	t1, r5
	div	t1, 65536
	rem	t1, 256
	div	r5, 16777216
	rem	r5, 256
	mul	r5, r7
	mul	r5, t0
	mul	r5, t1
	jz	r5, .LBB223_22
// %bb.23:                              //   in Loop: Header=BB223_21 Depth=1
add	r6, 4
add	r4, 4
	mov	r5, r6
	div	r5, 4
	mov	r5, [r5]
	mov	r7, r4
	div	r7, 4
	mov	r7, [r7]
	je	r5, r7, .LBB223_21
.LBB223_24:
	mov	r7, r5
	rem	r7, 256
	jz	r7, .LBB223_25
// %bb.26:                              // %.preheader.i1.preheader
add	r6, 1
.LBB223_27:                             // %.preheader.i1
                                        // =>This Inner Loop Header: Depth=1
	mov	r7, r4
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r4
	rem	t0, 4
	div	t0, 2
	mov	t1, r4
	div	t1, 4
	mov	t1, [t1]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	div	t1, t0
	rem	t1, 256
	mov	r7, r5
	rem	r7, 256
	jne	r7, t1, .LBB223_30
// %bb.28:                              //   in Loop: Header=BB223_27 Depth=1
	mov	r7, r6
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r6
	rem	t0, 4
	div	t0, 2
	mul	t0, 65535
	mov	r5, r6
	div	r5, 4
	mov	r5, [r5]
add	t0, 1
	mul	t0, r7
add	r4, 1
	div	r5, t0
	rem	r5, 256
add	r6, 1
	jnz	r5, .LBB223_27
// %bb.29:
	mov	r5, 0
.LBB223_30:
	rem	r5, 256
	jmp	.LBB223_31
.LBB223_25:
	mov	r5, 0
.LBB223_31:                             // %strcmp.exit3
	mov	r6, r4
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r4
	rem	r7, 4
	div	r7, 2
	div	r4, 4
	mov	r4, [r4]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	div	r4, r7
	rem	r4, 256
	mov	rax, 2
	je	r5, r4, .LBB223_7
// %bb.32:
	mov	r4, mcasm_static_e7fcbf48a97f4b92752ed697552e6102
	mul	r4, 4
	jz	r2, .LBB223_34
// %bb.33:
	mov	r5, r1
	mov	r6, r0
	jmp	.LBB223_39
.LBB223_6:
	mov	rax, 1
	ret
.LBB223_34:
	mov	r1, [r3]
	mov	r5, r1
	mov	r6, r0
	jne	r1, 1851878498, .LBB223_39
// %bb.35:                              // %.preheader5.i5.preheader
	mov	r4, mcasm_static_e7fcbf48a97f4b92752ed697552e6102
	mul	r4, 4
	mov	r5, 1851878498
	mov	r6, r0
.LBB223_36:                             // %.preheader5.i5
                                        // =>This Inner Loop Header: Depth=1
	mov	r7, r5
	rem	r7, 256
	mov	t0, r5
	div	t0, 256
	rem	t0, 256
	mov	t1, r5
	div	t1, 65536
	rem	t1, 256
	div	r5, 16777216
	rem	r5, 256
	mul	r5, r7
	mul	r5, t0
	mul	r5, t1
	jz	r5, .LBB223_37
// %bb.38:                              //   in Loop: Header=BB223_36 Depth=1
add	r6, 4
add	r4, 4
	mov	r5, r6
	div	r5, 4
	mov	r5, [r5]
	mov	r7, r4
	div	r7, 4
	mov	r7, [r7]
	je	r5, r7, .LBB223_36
.LBB223_39:
	mov	r7, r5
	rem	r7, 256
	jz	r7, .LBB223_40
// %bb.41:                              // %.preheader.i4.preheader
add	r6, 1
.LBB223_42:                             // %.preheader.i4
                                        // =>This Inner Loop Header: Depth=1
	mov	r7, r4
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r4
	rem	t0, 4
	div	t0, 2
	mov	t1, r4
	div	t1, 4
	mov	t1, [t1]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	div	t1, t0
	rem	t1, 256
	mov	r7, r5
	rem	r7, 256
	jne	r7, t1, .LBB223_45
// %bb.43:                              //   in Loop: Header=BB223_42 Depth=1
	mov	r7, r6
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r6
	rem	t0, 4
	div	t0, 2
	mul	t0, 65535
	mov	r5, r6
	div	r5, 4
	mov	r5, [r5]
add	t0, 1
	mul	t0, r7
add	r4, 1
	div	r5, t0
	rem	r5, 256
add	r6, 1
	jnz	r5, .LBB223_42
// %bb.44:
	mov	r5, 0
.LBB223_45:
	rem	r5, 256
	jmp	.LBB223_46
.LBB223_40:
	mov	r5, 0
.LBB223_46:                             // %strcmp.exit6
	mov	r6, r4
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r4
	rem	r7, 4
	div	r7, 2
	div	r4, 4
	mov	r4, [r4]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	div	r4, r7
	rem	r4, 256
	mov	rax, 3
	je	r5, r4, .LBB223_7
// %bb.47:
	mov	r4, mcasm_static_33a79b9a1abc6c4305dd6f560df748be
	mul	r4, 4
	jz	r2, .LBB223_49
// %bb.48:
	mov	r5, r1
	mov	r6, r0
	jmp	.LBB223_54
.LBB223_22:
	mov	rax, 2
	ret
.LBB223_49:
	mov	r1, [r3]
	mov	r5, r1
	mov	r6, r0
	jne	r1, 1920233059, .LBB223_54
// %bb.50:                              // %.preheader5.i8.preheader
	mov	r4, mcasm_static_33a79b9a1abc6c4305dd6f560df748be
	mul	r4, 4
	mov	r5, 1920233059
	mov	r6, r0
.LBB223_51:                             // %.preheader5.i8
                                        // =>This Inner Loop Header: Depth=1
	mov	r7, r5
	rem	r7, 256
	mov	t0, r5
	div	t0, 256
	rem	t0, 256
	mov	t1, r5
	div	t1, 65536
	rem	t1, 256
	div	r5, 16777216
	rem	r5, 256
	mul	r5, r7
	mul	r5, t0
	mul	r5, t1
	jz	r5, .LBB223_52
// %bb.53:                              //   in Loop: Header=BB223_51 Depth=1
add	r6, 4
add	r4, 4
	mov	r5, r6
	div	r5, 4
	mov	r5, [r5]
	mov	r7, r4
	div	r7, 4
	mov	r7, [r7]
	je	r5, r7, .LBB223_51
.LBB223_54:
	mov	r7, r5
	rem	r7, 256
	jz	r7, .LBB223_55
// %bb.56:                              // %.preheader.i7.preheader
add	r6, 1
.LBB223_57:                             // %.preheader.i7
                                        // =>This Inner Loop Header: Depth=1
	mov	r7, r4
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r4
	rem	t0, 4
	div	t0, 2
	mov	t1, r4
	div	t1, 4
	mov	t1, [t1]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	div	t1, t0
	rem	t1, 256
	mov	r7, r5
	rem	r7, 256
	jne	r7, t1, .LBB223_60
// %bb.58:                              //   in Loop: Header=BB223_57 Depth=1
	mov	r7, r6
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r6
	rem	t0, 4
	div	t0, 2
	mul	t0, 65535
	mov	r5, r6
	div	r5, 4
	mov	r5, [r5]
add	t0, 1
	mul	t0, r7
add	r4, 1
	div	r5, t0
	rem	r5, 256
add	r6, 1
	jnz	r5, .LBB223_57
// %bb.59:
	mov	r5, 0
.LBB223_60:
	rem	r5, 256
	jmp	.LBB223_61
.LBB223_55:
	mov	r5, 0
.LBB223_61:                             // %strcmp.exit9
	mov	r6, r4
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r4
	rem	r7, 4
	div	r7, 2
	div	r4, 4
	mov	r4, [r4]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	div	r4, r7
	rem	r4, 256
	mov	rax, 4
	je	r5, r4, .LBB223_7
// %bb.62:
	mov	r4, mcasm_static_59502b03275def8e5d2924d9707fd7b7
	mul	r4, 4
	jz	r2, .LBB223_64
// %bb.63:
	mov	r5, r1
	mov	r6, r0
	jmp	.LBB223_69
.LBB223_37:
	mov	rax, 3
	ret
.LBB223_64:
	mov	r1, [r3]
	mov	r5, r1
	mov	r6, r0
	jne	r1, 1768384868, .LBB223_69
// %bb.65:                              // %.preheader5.i11.preheader
	mov	r4, mcasm_static_59502b03275def8e5d2924d9707fd7b7
	mul	r4, 4
	mov	r5, 1768384868
	mov	r6, r0
.LBB223_66:                             // %.preheader5.i11
                                        // =>This Inner Loop Header: Depth=1
	mov	r7, r5
	rem	r7, 256
	mov	t0, r5
	div	t0, 256
	rem	t0, 256
	mov	t1, r5
	div	t1, 65536
	rem	t1, 256
	div	r5, 16777216
	rem	r5, 256
	mul	r5, r7
	mul	r5, t0
	mul	r5, t1
	jz	r5, .LBB223_67
// %bb.68:                              //   in Loop: Header=BB223_66 Depth=1
add	r6, 4
add	r4, 4
	mov	r5, r6
	div	r5, 4
	mov	r5, [r5]
	mov	r7, r4
	div	r7, 4
	mov	r7, [r7]
	je	r5, r7, .LBB223_66
.LBB223_69:
	mov	r7, r5
	rem	r7, 256
	jz	r7, .LBB223_70
// %bb.71:                              // %.preheader.i10.preheader
add	r6, 1
.LBB223_72:                             // %.preheader.i10
                                        // =>This Inner Loop Header: Depth=1
	mov	r7, r4
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r4
	rem	t0, 4
	div	t0, 2
	mov	t1, r4
	div	t1, 4
	mov	t1, [t1]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	div	t1, t0
	rem	t1, 256
	mov	r7, r5
	rem	r7, 256
	jne	r7, t1, .LBB223_75
// %bb.73:                              //   in Loop: Header=BB223_72 Depth=1
	mov	r7, r6
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r6
	rem	t0, 4
	div	t0, 2
	mul	t0, 65535
	mov	r5, r6
	div	r5, 4
	mov	r5, [r5]
add	t0, 1
	mul	t0, r7
add	r4, 1
	div	r5, t0
	rem	r5, 256
add	r6, 1
	jnz	r5, .LBB223_72
// %bb.74:
	mov	r5, 0
.LBB223_75:
	rem	r5, 256
	jmp	.LBB223_76
.LBB223_70:
	mov	r5, 0
.LBB223_76:                             // %strcmp.exit12
	mov	r6, r4
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r4
	rem	r7, 4
	div	r7, 2
	div	r4, 4
	mov	r4, [r4]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	div	r4, r7
	rem	r4, 256
	mov	rax, 5
	je	r5, r4, .LBB223_7
// %bb.77:
	mov	r4, mcasm_static_a21ea3a217287747f55690bc3dd034b5
	mul	r4, 4
	jz	r2, .LBB223_79
// %bb.78:
	mov	r5, r1
	mov	r6, r0
	jmp	.LBB223_84
.LBB223_52:
	mov	rax, 4
	ret
.LBB223_79:
	mov	r1, [r3]
	mov	r5, r1
	mov	r6, r0
	jne	r1, 1885434471, .LBB223_84
// %bb.80:                              // %.preheader5.i14.preheader
	mov	r4, mcasm_static_a21ea3a217287747f55690bc3dd034b5
	mul	r4, 4
	mov	r5, 1885434471
	mov	r6, r0
.LBB223_81:                             // %.preheader5.i14
                                        // =>This Inner Loop Header: Depth=1
	mov	r7, r5
	rem	r7, 256
	mov	t0, r5
	div	t0, 256
	rem	t0, 256
	mov	t1, r5
	div	t1, 65536
	rem	t1, 256
	div	r5, 16777216
	rem	r5, 256
	mul	r5, r7
	mul	r5, t0
	mul	r5, t1
	jz	r5, .LBB223_82
// %bb.83:                              //   in Loop: Header=BB223_81 Depth=1
add	r6, 4
add	r4, 4
	mov	r5, r6
	div	r5, 4
	mov	r5, [r5]
	mov	r7, r4
	div	r7, 4
	mov	r7, [r7]
	je	r5, r7, .LBB223_81
.LBB223_84:
	mov	r7, r5
	rem	r7, 256
	jz	r7, .LBB223_85
// %bb.86:                              // %.preheader.i13.preheader
add	r6, 1
.LBB223_87:                             // %.preheader.i13
                                        // =>This Inner Loop Header: Depth=1
	mov	r7, r4
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r4
	rem	t0, 4
	div	t0, 2
	mov	t1, r4
	div	t1, 4
	mov	t1, [t1]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	div	t1, t0
	rem	t1, 256
	mov	r7, r5
	rem	r7, 256
	jne	r7, t1, .LBB223_90
// %bb.88:                              //   in Loop: Header=BB223_87 Depth=1
	mov	r7, r6
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r6
	rem	t0, 4
	div	t0, 2
	mul	t0, 65535
	mov	r5, r6
	div	r5, 4
	mov	r5, [r5]
add	t0, 1
	mul	t0, r7
add	r4, 1
	div	r5, t0
	rem	r5, 256
add	r6, 1
	jnz	r5, .LBB223_87
// %bb.89:
	mov	r5, 0
.LBB223_90:
	rem	r5, 256
	jmp	.LBB223_91
.LBB223_85:
	mov	r5, 0
.LBB223_91:                             // %strcmp.exit15
	mov	r6, r4
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r4
	rem	r7, 4
	div	r7, 2
	div	r4, 4
	mov	r4, [r4]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	div	r4, r7
	rem	r4, 256
	mov	rax, 6
	je	r5, r4, .LBB223_7
// %bb.92:
	mov	r4, mcasm_static_e6b9234cbdd3dfcb04aa534136178d5d
	mul	r4, 4
	jz	r2, .LBB223_94
// %bb.93:
	mov	r5, r1
	mov	r6, r0
	jmp	.LBB223_99
.LBB223_67:
	mov	rax, 5
	ret
.LBB223_94:
	mov	r1, [r3]
	mov	r5, r1
	mov	r6, r0
	jne	r1, 1702326124, .LBB223_99
// %bb.95:                              // %.preheader5.i17.preheader
	mov	r4, mcasm_static_e6b9234cbdd3dfcb04aa534136178d5d
	mul	r4, 4
	mov	r5, 1702326124
	mov	r6, r0
.LBB223_96:                             // %.preheader5.i17
                                        // =>This Inner Loop Header: Depth=1
	mov	r7, r5
	rem	r7, 256
	mov	t0, r5
	div	t0, 256
	rem	t0, 256
	mov	t1, r5
	div	t1, 65536
	rem	t1, 256
	div	r5, 16777216
	rem	r5, 256
	mul	r5, r7
	mul	r5, t0
	mul	r5, t1
	jz	r5, .LBB223_97
// %bb.98:                              //   in Loop: Header=BB223_96 Depth=1
add	r6, 4
add	r4, 4
	mov	r5, r6
	div	r5, 4
	mov	r5, [r5]
	mov	r7, r4
	div	r7, 4
	mov	r7, [r7]
	je	r5, r7, .LBB223_96
.LBB223_99:
	mov	r7, r5
	rem	r7, 256
	jz	r7, .LBB223_100
// %bb.101:                             // %.preheader.i16.preheader
add	r6, 1
.LBB223_102:                            // %.preheader.i16
                                        // =>This Inner Loop Header: Depth=1
	mov	r7, r4
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r4
	rem	t0, 4
	div	t0, 2
	mov	t1, r4
	div	t1, 4
	mov	t1, [t1]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	div	t1, t0
	rem	t1, 256
	mov	r7, r5
	rem	r7, 256
	jne	r7, t1, .LBB223_105
// %bb.103:                             //   in Loop: Header=BB223_102 Depth=1
	mov	r7, r6
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r6
	rem	t0, 4
	div	t0, 2
	mul	t0, 65535
	mov	r5, r6
	div	r5, 4
	mov	r5, [r5]
add	t0, 1
	mul	t0, r7
add	r4, 1
	div	r5, t0
	rem	r5, 256
add	r6, 1
	jnz	r5, .LBB223_102
// %bb.104:
	mov	r5, 0
.LBB223_105:
	rem	r5, 256
	jmp	.LBB223_106
.LBB223_100:
	mov	r5, 0
.LBB223_106:                            // %strcmp.exit18
	mov	r6, r4
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r4
	rem	r7, 4
	div	r7, 2
	div	r4, 4
	mov	r4, [r4]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	div	r4, r7
	rem	r4, 256
	mov	rax, 7
	je	r5, r4, .LBB223_7
// %bb.107:
	mov	r4, mcasm_static_99e89d5328fdd51d2512a642e3482054
	mul	r4, 4
	jz	r2, .LBB223_109
// %bb.108:
	mov	r5, r1
	mov	r6, r0
	jmp	.LBB223_114
.LBB223_82:
	mov	rax, 6
	ret
.LBB223_109:
	mov	r1, [r3]
	mov	r5, r1
	mov	r6, r0
	jne	r1, 1852404336, .LBB223_114
// %bb.110:                             // %.preheader5.i20.preheader
	mov	r4, mcasm_static_99e89d5328fdd51d2512a642e3482054
	mul	r4, 4
	mov	r5, 1852404336
	mov	r6, r0
.LBB223_111:                            // %.preheader5.i20
                                        // =>This Inner Loop Header: Depth=1
	mov	r7, r5
	rem	r7, 256
	mov	t0, r5
	div	t0, 256
	rem	t0, 256
	mov	t1, r5
	div	t1, 65536
	rem	t1, 256
	div	r5, 16777216
	rem	r5, 256
	mul	r5, r7
	mul	r5, t0
	mul	r5, t1
	jz	r5, .LBB223_112
// %bb.113:                             //   in Loop: Header=BB223_111 Depth=1
add	r6, 4
add	r4, 4
	mov	r5, r6
	div	r5, 4
	mov	r5, [r5]
	mov	r7, r4
	div	r7, 4
	mov	r7, [r7]
	je	r5, r7, .LBB223_111
.LBB223_114:
	mov	r7, r5
	rem	r7, 256
	jz	r7, .LBB223_115
// %bb.116:                             // %.preheader.i19.preheader
add	r6, 1
.LBB223_117:                            // %.preheader.i19
                                        // =>This Inner Loop Header: Depth=1
	mov	r7, r4
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r4
	rem	t0, 4
	div	t0, 2
	mov	t1, r4
	div	t1, 4
	mov	t1, [t1]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	div	t1, t0
	rem	t1, 256
	mov	r7, r5
	rem	r7, 256
	jne	r7, t1, .LBB223_120
// %bb.118:                             //   in Loop: Header=BB223_117 Depth=1
	mov	r7, r6
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r6
	rem	t0, 4
	div	t0, 2
	mul	t0, 65535
	mov	r5, r6
	div	r5, 4
	mov	r5, [r5]
add	t0, 1
	mul	t0, r7
add	r4, 1
	div	r5, t0
	rem	r5, 256
add	r6, 1
	jnz	r5, .LBB223_117
// %bb.119:
	mov	r5, 0
.LBB223_120:
	rem	r5, 256
	jmp	.LBB223_121
.LBB223_115:
	mov	r5, 0
.LBB223_121:                            // %strcmp.exit21
	mov	r6, r4
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r4
	rem	r7, 4
	div	r7, 2
	div	r4, 4
	mov	r4, [r4]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	div	r4, r7
	rem	r4, 256
	mov	rax, 8
	je	r5, r4, .LBB223_7
// %bb.122:
	mov	r4, mcasm_static_678ce6f5a6521d822eb2b104d2ca2986
	mul	r4, 4
	jz	r2, .LBB223_124
// %bb.123:
	mov	r2, r0
	jmp	.LBB223_129
.LBB223_97:
	mov	rax, 7
	ret
.LBB223_124:
	mov	r1, [r3]
	mov	r2, r0
	jne	r1, 1668183408, .LBB223_129
// %bb.125:                             // %.preheader5.i23.preheader
	mov	r4, mcasm_static_678ce6f5a6521d822eb2b104d2ca2986
	mul	r4, 4
	mov	r1, 1668183408
	mov	r2, r0
.LBB223_126:                            // %.preheader5.i23
                                        // =>This Inner Loop Header: Depth=1
	mov	r3, r1
	rem	r3, 256
	mov	r5, r1
	div	r5, 256
	rem	r5, 256
	mov	r6, r1
	div	r6, 65536
	rem	r6, 256
	div	r1, 16777216
	rem	r1, 256
	mul	r1, r3
	mul	r1, r5
	mul	r1, r6
	jz	r1, .LBB223_127
// %bb.128:                             //   in Loop: Header=BB223_126 Depth=1
add	r2, 4
add	r4, 4
	mov	r1, r2
	div	r1, 4
	mov	r1, [r1]
	mov	r3, r4
	div	r3, 4
	mov	r3, [r3]
	je	r1, r3, .LBB223_126
.LBB223_129:
	mov	r3, r1
	rem	r3, 256
	jz	r3, .LBB223_130
// %bb.131:                             // %.preheader.i22.preheader
add	r2, 1
.LBB223_132:                            // %.preheader.i22
                                        // =>This Inner Loop Header: Depth=1
	mov	r3, r4
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r5, r4
	rem	r5, 4
	div	r5, 2
	mov	r6, r4
	div	r6, 4
	mov	r6, [r6]
	mul	r5, 65535
add	r5, 1
	mul	r5, r3
	div	r6, r5
	rem	r6, 256
	mov	r3, r1
	rem	r3, 256
	jne	r3, r6, .LBB223_135
// %bb.133:                             //   in Loop: Header=BB223_132 Depth=1
	mov	r3, r2
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r5, r2
	rem	r5, 4
	div	r5, 2
	mul	r5, 65535
	mov	r1, r2
	div	r1, 4
	mov	r1, [r1]
add	r5, 1
	mul	r5, r3
add	r4, 1
	div	r1, r5
	rem	r1, 256
add	r2, 1
	jnz	r1, .LBB223_132
// %bb.134:
	mov	r1, 0
.LBB223_135:
	rem	r1, 256
	jmp	.LBB223_136
.LBB223_130:
	mov	r1, 0
.LBB223_136:                            // %strcmp.exit24
	mov	r2, r4
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r4
	rem	r3, 4
	div	r3, 2
	div	r4, 4
	mov	r4, [r4]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	div	r4, r3
	rem	r4, 256
	mov	rax, 9
	jne	r1, r4, .LBB223_137
.LBB223_7:                              // %strcmp.exit.thread
	ret
.LBB223_137:
sub	rsp, 1
	mov	r1, mcasm_static_8b3ce9c97cd8163110e36288939a72fb
	mul	r1, 4
	mov	[rsp], r0                       // 4-byte Spill
	call	strcmp
	jz	rax, .LBB223_138
// %bb.139:
	mov	r1, mcasm_static_168995f36dd885d72fc5a53b7268fe82
	mul	r1, 4
	mov	r0, [rsp]                       // 4-byte Reload
	call	strcmp
	jz	rax, .LBB223_140
// %bb.141:
	mov	r1, mcasm_static_573793bf65dfa24f7d8c1bc02f6c5670
	mul	r1, 4
	mov	r0, [rsp]                       // 4-byte Reload
	call	strcmp
	mov	r0, rax
	mov	rax, 0
	inline execute if score r0 vm_regs matches 0 run scoreboard players set rax vm_regs 12
add	rsp, 1
	ret
.LBB223_112:
	mov	rax, 8
	ret
.LBB223_138:
	mov	rax, 10
add	rsp, 1
	ret
.LBB223_140:
	mov	rax, 11
add	rsp, 1
	ret
.LBB223_127:
	mov	rax, 9
	ret
// -- End function
// -- Begin function iswctype
iswctype:                               // @iswctype
// %bb.0:
	mov	rax, 0
	jg	r1, 6, .LBB224_12
// %bb.1:
	jg	r1, 3, .LBB224_7
// %bb.2:
	je	r1, 1, .LBB224_23
// %bb.3:
	je	r1, 2, .LBB224_25
// %bb.4:
	jne	r1, 3, .LBB224_41
// %bb.5:
	mov	r1, r0
add	r1, -2147483648
	jg	r1, -2147483521, .LBB224_41
// %bb.6:
	mov	rax, 1
	inline execute unless score r0 vm_regs matches 32 unless score r0 vm_regs matches 9 run scoreboard players set rax vm_regs 0
	rem	rax, 2
	ret
.LBB224_12:
	jg	r1, 9, .LBB224_18
// %bb.13:
	je	r1, 7, .LBB224_31
// %bb.14:
	je	r1, 8, .LBB224_33
// %bb.15:
	jne	r1, 9, .LBB224_41
// %bb.16:
	mov	r1, r0
add	r1, 2147483521
	jl	r1, 2147483554, .LBB224_41
// %bb.17:
	mov	r1, r0
	rem	r1, 32
	mov	r2, r0
	div	r2, 64
	rem	r2, 2
	mul	r2, 64
	add	r2, r1
add	r2, 2147483557
add	r0, 2147483590
	inline execute unless score r0 vm_regs matches 2147483638.. unless score r2 vm_regs matches 2147483622.. run scoreboard players set rax vm_regs 1
	rem	rax, 2
	ret
.LBB224_7:
	je	r1, 4, .LBB224_27
// %bb.8:
	je	r1, 5, .LBB224_29
// %bb.9:
	jne	r1, 6, .LBB224_41
// %bb.10:
	mov	r1, r0
add	r1, -2147483648
	jg	r1, -2147483521, .LBB224_41
// %bb.11:
add	r0, 2147483615
	inline execute store success score rax vm_regs unless score r0 vm_regs matches -2147483554..
	rem	rax, 2
	ret
.LBB224_18:
	je	r1, 10, .LBB224_35
// %bb.19:
	je	r1, 11, .LBB224_38
// %bb.20:
	jne	r1, 12, .LBB224_41
// %bb.21:
	mov	r1, r0
add	r1, -2147483648
	jg	r1, -2147483521, .LBB224_41
// %bb.22:
	mov	r1, r0
add	r1, 2147483600
	mov	r2, r0
	rem	r2, 32
	div	r0, 64
	rem	r0, 2
	mul	r0, 64
	add	r0, r2
add	r0, 2147483583
	mov	rax, 1
	inline execute if score r1 vm_regs matches -2147483638.. if score r0 vm_regs matches -2147483642.. run scoreboard players set rax vm_regs 0
	rem	rax, 2
	ret
.LBB224_23:
	mov	r1, r0
add	r1, -2147483648
	jg	r1, -2147483521, .LBB224_41
// %bb.24:
	mov	r1, r0
	rem	r1, 32
	mov	r2, r0
	div	r2, 64
	rem	r2, 2
	mul	r2, 64
	add	r2, r1
add	r2, 2147483583
add	r0, 2147483600
	mov	rax, 1
	inline execute if score r0 vm_regs matches -2147483638.. if score r2 vm_regs matches -2147483622.. run scoreboard players set rax vm_regs 0
	rem	rax, 2
	ret
.LBB224_31:
	mov	r1, r0
add	r1, -2147483648
	jg	r1, -2147483521, .LBB224_41
// %bb.32:
add	r0, 2147483551
	jmp	.LBB224_40
.LBB224_27:
	mov	r1, r0
add	r1, -2147483648
	jg	r1, -2147483521, .LBB224_41
// %bb.28:
	mov	rax, 1
	inline execute if score r0 vm_regs matches 32.. unless score r0 vm_regs matches 127 run scoreboard players set rax vm_regs 0
	rem	rax, 2
	ret
.LBB224_35:
	mov	r1, r0
add	r1, -2147483648
	jg	r1, -2147483521, .LBB224_41
// %bb.36:
	mov	r1, r0
add	r1, 2147483639
	jge	r1, -2147483624, .LBB224_41
// %bb.37:                              // %switch.lookup
add	r0, -9
	mov	r1, r0
	div	r1, 4
	rem	r1, 2
	mul	r1, 15
add	r1, 1
	mov	r2, r0
	div	r2, 2
	rem	r2, 2
	mul	r2, 3
add	r2, 1
	mul	r2, r1
	mov	r1, r0
	div	r1, 8
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mul	r1, r2
	mov	r2, r0
	div	r2, 16
	rem	r2, 2
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	mov	rax, 8388639
	div	rax, r2
	rem	r0, 2
add	r0, 1
	div	rax, r0
	rem	rax, 2
	ret
.LBB224_25:
	mov	r1, r0
add	r1, -2147483648
	jg	r1, -2147483521, .LBB224_41
// %bb.26:
	mov	r1, r0
	rem	r1, 32
	div	r0, 64
	rem	r0, 2
	mul	r0, 64
	add	r0, r1
	jmp	.LBB224_39
.LBB224_33:
	mov	r1, r0
add	r1, -2147483648
	jg	r1, -2147483521, .LBB224_41
// %bb.34:
add	r0, 2147483616
	inline execute store success score rax vm_regs unless score r0 vm_regs matches -2147483553..
	rem	rax, 2
	ret
.LBB224_29:
	mov	r1, r0
add	r1, -2147483648
	jg	r1, -2147483521, .LBB224_41
// %bb.30:
add	r0, 2147483600
	inline execute store success score rax vm_regs unless score r0 vm_regs matches -2147483638..
	rem	rax, 2
	ret
.LBB224_38:
	mov	r1, r0
add	r1, -2147483648
	jg	r1, -2147483521, .LBB224_41
.LBB224_39:
add	r0, 2147483583
.LBB224_40:                             // %ispunct.exit
	inline execute store success score rax vm_regs unless score r0 vm_regs matches -2147483622..
.LBB224_41:                             // %ispunct.exit
	rem	rax, 2
	ret
// -- End function
// -- Begin function wctrans
wctrans:                                // @wctrans
// %bb.0:
	mov	r2, r0
	rem	r2, 4
	jz	r2, .LBB225_2
// %bb.1:
	mov	r3, r0
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r2
	div	r4, 2
	mov	r1, r0
	div	r1, 4
	mov	r1, [r1]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	div	r1, r4
	rem	r1, 256
	mov	r3, mcasm_static_5b5a84619c0200ab056cf3ad295889e9
	jmp	.LBB225_3
.LBB225_2:
	mov	r1, r0
	div	r1, 4
	mov	r1, [r1]
	mov	r3, mcasm_static_5b5a84619c0200ab056cf3ad295889e9
	jne	r1, 1869377396, .LBB225_3
// %bb.4:                               // %.preheader5.i.preheader
	mul	r3, 4
	mov	r4, 1869377396
	mov	r5, r0
.LBB225_5:                              // %.preheader5.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r6, r4
	rem	r6, 256
	mov	r7, r4
	div	r7, 256
	rem	r7, 256
	mov	t0, r4
	div	t0, 65536
	rem	t0, 256
	div	r4, 16777216
	rem	r4, 256
	mul	r4, r6
	mul	r4, r7
	mul	r4, t0
	jz	r4, .LBB225_6
// %bb.7:                               //   in Loop: Header=BB225_5 Depth=1
add	r5, 4
add	r3, 4
	mov	r4, r5
	div	r4, 4
	mov	r4, [r4]
	mov	r6, r3
	div	r6, 4
	mov	r6, [r6]
	je	r4, r6, .LBB225_5
// %bb.8:
	mov	r6, r4
	rem	r6, 256
	jz	r6, .LBB225_9
.LBB225_10:                             // %.preheader.i.preheader
add	r5, 1
.LBB225_11:                             // %.preheader.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r6, r3
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r3
	rem	r7, 4
	div	r7, 2
	mov	t0, r3
	div	t0, 4
	mov	t0, [t0]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	div	t0, r7
	rem	t0, 256
	mov	r6, r4
	rem	r6, 256
	jne	r6, t0, .LBB225_14
// %bb.12:                              //   in Loop: Header=BB225_11 Depth=1
	mov	r6, r5
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r5
	rem	r7, 4
	div	r7, 2
	mul	r7, 65535
	mov	r4, r5
	div	r4, 4
	mov	r4, [r4]
add	r7, 1
	mul	r7, r6
add	r3, 1
	div	r4, r7
	rem	r4, 256
add	r5, 1
	jnz	r4, .LBB225_11
// %bb.13:
	mov	r4, 0
.LBB225_14:
	rem	r4, 256
	jmp	.LBB225_15
.LBB225_3:
	mul	r3, 4
	mov	r4, r1
	mov	r5, r0
	mov	r6, r4
	rem	r6, 256
	jnz	r6, .LBB225_10
.LBB225_9:
	mov	r4, 0
.LBB225_15:                             // %strcmp.exit
	mov	r5, r3
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r3
	rem	r6, 4
	div	r6, 2
	div	r3, 4
	mov	r3, [r3]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r3, r6
	rem	r3, 256
	mov	rax, 1
	je	r4, r3, .LBB225_30
// %bb.16:
	mov	r3, mcasm_static_436bd067c87dec00f0a51350310ee44a
	mul	r3, 4
	jnz	r2, .LBB225_21
// %bb.17:
	mov	r1, r0
	div	r1, 4
	mov	r1, [r1]
	jne	r1, 1886744436, .LBB225_21
// %bb.18:                              // %.preheader5.i2.preheader
	mov	r3, mcasm_static_436bd067c87dec00f0a51350310ee44a
	mul	r3, 4
	mov	r1, 1886744436
.LBB225_19:                             // %.preheader5.i2
                                        // =>This Inner Loop Header: Depth=1
	mov	r2, r1
	rem	r2, 256
	mov	r4, r1
	div	r4, 256
	rem	r4, 256
	mov	r5, r1
	div	r5, 65536
	rem	r5, 256
	div	r1, 16777216
	rem	r1, 256
	mul	r1, r2
	mul	r1, r4
	mul	r1, r5
	jz	r1, .LBB225_29
// %bb.20:                              //   in Loop: Header=BB225_19 Depth=1
add	r0, 4
add	r3, 4
	mov	r1, r0
	div	r1, 4
	mov	r1, [r1]
	mov	r2, r3
	div	r2, 4
	mov	r2, [r2]
	je	r1, r2, .LBB225_19
.LBB225_21:
	mov	r2, r1
	rem	r2, 256
	mov	rax, 0
	jz	r2, .LBB225_22
// %bb.23:                              // %.preheader.i1.preheader
add	r0, 1
.LBB225_24:                             // %.preheader.i1
                                        // =>This Inner Loop Header: Depth=1
	mov	r2, r3
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r4, r3
	rem	r4, 4
	div	r4, 2
	mov	r5, r3
	div	r5, 4
	mov	r5, [r5]
	mul	r4, 65535
add	r4, 1
	mul	r4, r2
	div	r5, r4
	rem	r5, 256
	mov	r2, r1
	rem	r2, 256
	jne	r2, r5, .LBB225_27
// %bb.25:                              //   in Loop: Header=BB225_24 Depth=1
	mov	r2, r0
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r4, r0
	rem	r4, 4
	div	r4, 2
	mul	r4, 65535
	mov	r1, r0
	div	r1, 4
	mov	r1, [r1]
add	r4, 1
	mul	r4, r2
add	r3, 1
	div	r1, r4
	rem	r1, 256
add	r0, 1
	jnz	r1, .LBB225_24
// %bb.26:
	mov	r1, 0
.LBB225_27:
	rem	r1, 256
	jmp	.LBB225_28
.LBB225_22:
	mov	r1, 0
.LBB225_28:                             // %strcmp.exit3
	mov	r0, r3
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r2, r3
	rem	r2, 4
	div	r2, 2
	div	r3, 4
	mov	r3, [r3]
	mul	r2, 65535
add	r2, 1
	mul	r2, r0
	div	r3, r2
	rem	r3, 256
	jne	r1, r3, .LBB225_30
.LBB225_29:                             // %strcmp.exit3.thread
	mov	rax, 2
.LBB225_30:                             // %strcmp.exit.thread
	ret
.LBB225_6:
	mov	rax, 1
	ret
// -- End function
// -- Begin function towctrans
towctrans:                              // @towctrans
// %bb.0:
	mov	rax, r0
	je	r1, 2, .LBB226_5
// %bb.1:
	jne	r1, 1, .LBB226_8
// %bb.2:
	mov	r0, rax
add	r0, -2147483648
	jg	r0, -2147483521, .LBB226_8
// %bb.3:
	mov	r0, rax
add	r0, 2147483557
	jl	r0, 2147483622, .LBB226_8
// %bb.4:
add	rax, 32
	ret
.LBB226_5:
	mov	r0, rax
add	r0, -2147483648
	jg	r0, -2147483521, .LBB226_8
// %bb.6:
	mov	r0, rax
add	r0, 2147483525
	jl	r0, 2147483622, .LBB226_8
// %bb.7:
add	rax, -32
.LBB226_8:
	ret
// -- End function
static mcasm_static_762aa978a012b13dfbcc22ee1e4e6b65 [67]
static mcasm_static_d2f338327fb424ea79df43f33d0d5928 [67]
static mcasm_static_1aa7d70775a82bcaaf0b2fe7c378336d [1230196560, 88]
static mcasm_static_4db104dc6b6190efee40c2d37205e710 [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2139062143, 2139062143]
static mcasm_static_56c56803ae5a8159b19b50d7988acae7 [46]
static mcasm_static_1644a7f3b2eb222fb2ffe108edae64ca [0]
static mcasm_static_8906f1f5766749ea54822361e2ec13f9 [0, 0, 0, 0, 0, 0, 0]
static mcasm_static_7275172143fb1660655bb9c4ffe4082c [0]
static mcasm_static_d838d526f4fcfb49ba380475cd114fb6 [0]
static mcasm_static_f02b92e3809c26e2af940db2cc0f8b5d [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
static mcasm_static_762a82b6850ec445e3ae47e8846e2ba2 [1819635240, 10604]
static mcasm_static_4e05a09d0734f038d5ef5e3a5c99a5d5 [858927408, 926299444, 1111570744, 1178944579, 1246316615, 1313688651, 1381060687, 1448432723, 1515804759, 0]
static mcasm_static_0dcc049183a013a3a367e1150f3a220a [0]
static mcasm_static_9d79054c92c64f768b66561ba6433e24 [5128526]
static mcasm_static_8f4e2859c3c5a4d670857e17757f77aa [4607561]
static mcasm_static_65f94e8333e398b8ab4c2eb8b4427db0 [0]
static mcasm_static_93deae9538f4e99f19e285056f4d8f3d [5136718]
static mcasm_static_cb96c0247a102703db6cb1e7a28c82ab [7233902]
static mcasm_static_0e83ea6e7463f7354131626eccf9b7c4 [1768320585, 2037672302, 0]
static mcasm_static_c6fec71a3f10f49e8558a2b04f20373f [6712937]
static mcasm_static_025a8d3a0764d59154b3a66b1c88eec5 [1718503725, 1953066601, 121]
static mcasm_static_22d0eced4927232e3a4749c1268db5d6 [1718511917, 0]
static mcasm_static_b12181e14d6b3546c8145d9a0ac6b1bb [825241648, 858796592, 892351536, 925906480, 959461424, 825307185, 858862129, 892417073, 925972017, 959526961, 825372722, 858927666, 892482610, 926037554, 959592498, 825438259, 858993203, 892548147, 926103091, 959658035, 825503796, 859058740, 892613684, 926168628, 959723572, 825569333, 859124277, 892679221, 926234165, 959789109, 825634870, 859189814, 892744758, 926299702, 959854646, 825700407, 859255351, 892810295, 926365239, 959920183, 825765944, 859320888, 892875832, 926430776, 959985720, 825831481, 859386425, 892941369, 926496313, 960051257, 0]
static mcasm_static_83861a7f336153e68942076874399e46 [858927408, 926299444, 1650538808, 1717920867, 1785292903, 1852664939, 1920036975, 1987409011, 2054781047, 0]
static mcasm_static_eee8aaef53f995c8b502ff98256b4589 [0, 0, 0, 0, 0, 0, 0, 0]
static mcasm_static_a30110c89fa4a7c072b32693b6050d1a [825241648, 858796592, 892351536, 925906480, 959461424, 825307185, 858862129, 892417073, 925972017, 959526961, 825372722, 858927666, 892482610, 926037554, 959592498, 825438259, 858993203, 892548147, 926103091, 959658035, 825503796, 859058740, 892613684, 926168628, 959723572, 825569333, 859124277, 892679221, 926234165, 959789109, 825634870, 859189814, 892744758, 926299702, 959854646, 825700407, 859255351, 892810295, 926365239, 959920183, 825765944, 859320888, 892875832, 926430776, 959985720, 825831481, 859386425, 892941369, 926496313, 960051257]
static mcasm_static_8cf77b0b921ae0b6753c14c7201d7e81 [0]
static mcasm_static_771c177579009c871e4630b4fbb924ea [1970170977, 109]
static mcasm_static_e62e7296d35681eb4fdc9618aa49b73b [1752198241, 97]
static mcasm_static_e7fcbf48a97f4b92752ed697552e6102 [1851878498, 107]
static mcasm_static_33a79b9a1abc6c4305dd6f560df748be [1920233059, 108]
static mcasm_static_59502b03275def8e5d2924d9707fd7b7 [1768384868, 116]
static mcasm_static_a21ea3a217287747f55690bc3dd034b5 [1885434471, 104]
static mcasm_static_e6b9234cbdd3dfcb04aa534136178d5d [1702326124, 114]
static mcasm_static_99e89d5328fdd51d2512a642e3482054 [1852404336, 116]
static mcasm_static_678ce6f5a6521d822eb2b104d2ca2986 [1668183408, 116]
static mcasm_static_8b3ce9c97cd8163110e36288939a72fb [1667330163, 101]
static mcasm_static_168995f36dd885d72fc5a53b7268fe82 [1701867637, 114]
static mcasm_static_573793bf65dfa24f7d8c1bc02f6c5670 [1734960248, 29801]
static mcasm_static_5b5a84619c0200ab056cf3ad295889e9 [1869377396, 7497079]
static mcasm_static_436bd067c87dec00f0a51350310ee44a [1886744436, 7497072]
static mcasm_static_d446f5aa9ba5536f3ca005c14c2ce07f [0, 0, 0]

#ifndef __mcasm_and_255_defined
#define __mcasm_and_255_defined 1
__mcasm_and_255:
	mov	t6, 16
	mov	rax, t4
	rem	rax, t6
	mul	rax, t6
	mov	t3, t5
	rem	t3, t6
	add	rax, t3
	inline execute store result storage std:vm bitand.idx int 1 run scoreboard players get rax vm_regs
	inline function std:_internal/bit_and_nibble with storage std:vm bitand
	mov	t7, rax
	div	t4, t6
	div	t5, t6
	mov	rax, t4
	rem	rax, t6
	mul	rax, t6
	mov	t3, t5
	rem	t3, t6
	add	rax, t3
	inline execute store result storage std:vm bitand.idx int 1 run scoreboard players get rax vm_regs
	inline function std:_internal/bit_and_nibble with storage std:vm bitand
	mul	rax, 16
	add	t7, rax
	div	t4, t6
	div	t5, t6
	mov	rax, t4
	rem	rax, t6
	mul	rax, t6
	mov	t3, t5
	rem	t3, t6
	add	rax, t3
	inline execute store result storage std:vm bitand.idx int 1 run scoreboard players get rax vm_regs
	inline function std:_internal/bit_and_nibble with storage std:vm bitand
	mul	rax, 256
	add	t7, rax
	div	t4, t6
	div	t5, t6
	mov	rax, t4
	rem	rax, t6
	mul	rax, t6
	mov	t3, t5
	rem	t3, t6
	add	rax, t3
	inline execute store result storage std:vm bitand.idx int 1 run scoreboard players get rax vm_regs
	inline function std:_internal/bit_and_nibble with storage std:vm bitand
	mul	rax, 4096
	add	t7, rax
	div	t4, t6
	div	t5, t6
	mov	rax, t4
	rem	rax, t6
	mul	rax, t6
	mov	t3, t5
	rem	t3, t6
	add	rax, t3
	inline execute store result storage std:vm bitand.idx int 1 run scoreboard players get rax vm_regs
	inline function std:_internal/bit_and_nibble with storage std:vm bitand
	mul	rax, 65536
	add	t7, rax
	div	t4, t6
	div	t5, t6
	mov	rax, t4
	rem	rax, t6
	mul	rax, t6
	mov	t3, t5
	rem	t3, t6
	add	rax, t3
	inline execute store result storage std:vm bitand.idx int 1 run scoreboard players get rax vm_regs
	inline function std:_internal/bit_and_nibble with storage std:vm bitand
	mul	rax, 1048576
	add	t7, rax
	div	t4, t6
	div	t5, t6
	mov	rax, t4
	rem	rax, t6
	mul	rax, t6
	mov	t3, t5
	rem	t3, t6
	add	rax, t3
	inline execute store result storage std:vm bitand.idx int 1 run scoreboard players get rax vm_regs
	inline function std:_internal/bit_and_nibble with storage std:vm bitand
	mul	rax, 16777216
	add	t7, rax
	div	t4, t6
	div	t5, t6
	mov	rax, t4
	rem	rax, t6
	mul	rax, t6
	mov	t3, t5
	rem	t3, t6
	add	rax, t3
	inline execute store result storage std:vm bitand.idx int 1 run scoreboard players get rax vm_regs
	inline function std:_internal/bit_and_nibble with storage std:vm bitand
	mul	rax, 268435456
	add	rax, t7
	ret
#endif

#ifndef __mcasm_and_7_defined
#define __mcasm_and_7_defined 1
__mcasm_and_7:
	mov	t6, 16
	mov	rax, t4
	rem	rax, t6
	mul	rax, t6
	mov	t3, t5
	rem	t3, t6
	add	rax, t3
	inline execute store result storage std:vm bitand.idx int 1 run scoreboard players get rax vm_regs
	inline function std:_internal/bit_and_nibble with storage std:vm bitand
	mov	t7, rax
	div	t4, t6
	div	t5, t6
	mov	rax, t4
	rem	rax, t6
	mul	rax, t6
	mov	t3, t5
	rem	t3, t6
	add	rax, t3
	inline execute store result storage std:vm bitand.idx int 1 run scoreboard players get rax vm_regs
	inline function std:_internal/bit_and_nibble with storage std:vm bitand
	mul	rax, 16
	add	t7, rax
	div	t4, t6
	div	t5, t6
	mov	rax, t4
	rem	rax, t6
	mul	rax, t6
	mov	t3, t5
	rem	t3, t6
	add	rax, t3
	inline execute store result storage std:vm bitand.idx int 1 run scoreboard players get rax vm_regs
	inline function std:_internal/bit_and_nibble with storage std:vm bitand
	mul	rax, 256
	add	rax, t7
	ret
#endif

#ifndef __mcasm_and_3_defined
#define __mcasm_and_3_defined 1
__mcasm_and_3:
	mov	t6, 16
	mov	rax, t4
	rem	rax, t6
	mul	rax, t6
	mov	t3, t5
	rem	t3, t6
	add	rax, t3
	inline execute store result storage std:vm bitand.idx int 1 run scoreboard players get rax vm_regs
	inline function std:_internal/bit_and_nibble with storage std:vm bitand
	mov	t7, rax
	div	t4, t6
	div	t5, t6
	mov	rax, t4
	rem	rax, t6
	mul	rax, t6
	mov	t3, t5
	rem	t3, t6
	add	rax, t3
	inline execute store result storage std:vm bitand.idx int 1 run scoreboard players get rax vm_regs
	inline function std:_internal/bit_and_nibble with storage std:vm bitand
	mul	rax, 16
	add	rax, t7
	ret
#endif

#ifndef __mcasm_and_85_defined
#define __mcasm_and_85_defined 1
__mcasm_and_85:
	mov	t6, 16
	mov	rax, t4
	rem	rax, t6
	mul	rax, t6
	mov	t3, t5
	rem	t3, t6
	add	rax, t3
	inline execute store result storage std:vm bitand.idx int 1 run scoreboard players get rax vm_regs
	inline function std:_internal/bit_and_nibble with storage std:vm bitand
	mov	t7, rax
	div	t4, 256
	div	t5, 256
	mov	rax, t4
	rem	rax, t6
	mul	rax, t6
	mov	t3, t5
	rem	t3, t6
	add	rax, t3
	inline execute store result storage std:vm bitand.idx int 1 run scoreboard players get rax vm_regs
	inline function std:_internal/bit_and_nibble with storage std:vm bitand
	mul	rax, 256
	add	t7, rax
	div	t4, 256
	div	t5, 256
	mov	rax, t4
	rem	rax, t6
	mul	rax, t6
	mov	t3, t5
	rem	t3, t6
	add	rax, t3
	inline execute store result storage std:vm bitand.idx int 1 run scoreboard players get rax vm_regs
	inline function std:_internal/bit_and_nibble with storage std:vm bitand
	mul	rax, 65536
	add	t7, rax
	div	t4, 256
	div	t5, 256
	mov	rax, t4
	rem	rax, t6
	mul	rax, t6
	mov	t3, t5
	rem	t3, t6
	add	rax, t3
	inline execute store result storage std:vm bitand.idx int 1 run scoreboard players get rax vm_regs
	inline function std:_internal/bit_and_nibble with storage std:vm bitand
	mul	rax, 16777216
	add	rax, t7
	ret
#endif

export _ll_shared:z/__mc_str_begin_rt_0:
    inline data modify storage std:vm s1 set value {str: "", next: ""}
    inline $data modify storage std:vm s1.str set from storage std:vm char2str_map."$(a)"
	ret

export _ll_shared:z/__mc_str_begin_rt_1:
    inline $data modify storage std:vm s1.next set from storage std:vm char2str_map."$(a)"
    inline function std:_internal/merge_string with storage std:vm s1
	ret

#ifdef __CLANG_MC_MC263
#include "compute_26_3/mathf.mch"
#endif
