cabi 2
#include "_ll_std"

// -- Begin function __addsf3
__addsf3:                               // @__addsf3
// %bb.0:
	mov	r2, r0
	div	r2, 1073741824
	div	r2, 2
	mul	r2, -2147483648
	mov	r3, r0
	sub	r3, r2
	mov	r2, r1
	div	r2, 1073741824
	div	r2, 2
	mul	r2, -2147483648
	mov	r4, r1
	mov	r5, r3
add	r5, 8388608
	sub	r4, r2
	jl	r5, 8388609, .LBB0_2
// %bb.1:
	mov	r2, r4
add	r2, -2139095040
add	r2, -2147483648
	jle	r2, 8388608, .LBB0_2
.LBB0_14:
	mov	r5, r1
	mov	r2, r0
	inline execute if score r4 vm_regs > r3 vm_regs run scoreboard players operation r2 vm_regs = r1 vm_regs
	inline execute if score r4 vm_regs > r3 vm_regs run scoreboard players operation r5 vm_regs = r0 vm_regs
	mov	r3, r2
	div	r3, 8388608
	rem	r3, 256
	mov	r6, r5
	div	r6, 8388608
	rem	r6, 256
	mov	r4, r2
	rem	r4, 8388608
	jz	r3, .LBB0_15
// %bb.16:
	rem	r5, 8388608
	jz	r6, .LBB0_17
.LBB0_18:
	div	r2, 1073741824
	div	r2, 2
	mov	r7, r1
	add	r7, r0
	mov	t4, r1
	mov	t5, r0
	call	__mcasm_and_255
	mov	r0, rax
	add	r0, r0
	mul	r4, 8
	sub	r7, r0
	mov	r0, r4
	div	r0, 67108864
	rem	r0, 2
	mul	r0, 67108864
	mul	r5, 8
	sub	r4, r0
	mov	r0, r5
	div	r0, 67108864
	rem	r0, 2
	mul	r0, 67108864
	sub	r5, r0
add	r5, 67108864
	je	r3, r6, .LBB0_21
// %bb.19:
	mov	r0, r3
	sub	r0, r6
	mov	r1, r0
add	r1, -2147483648
	mov	r6, 1
	jg	r1, -2147483617, .LBB0_22
// %bb.20:
	mov	r1, 32
	sub	r1, r0
	mov	r6, r1
	div	r6, 4
	rem	r6, 2
	mul	r6, 15
add	r6, 1
	mov	t0, r1
	div	t0, 2
	rem	t0, 2
	mul	t0, 3
add	t0, 1
	mul	t0, r6
	mov	r6, r1
	div	r6, 8
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mul	r6, t0
	mov	t0, r1
	div	t0, 16
	rem	t0, 2
	mul	t0, 65535
add	t0, 1
	mul	t0, r6
	rem	r1, 2
add	r1, 1
	mul	r1, t0
	mul	r1, r5
	mov	r6, r5
	div	r6, 1073741824
	div	r6, 2
	mov	t0, 0
	sub	t0, r6
	mov	r6, r0
	div	r6, 4
	rem	r6, 2
	mul	r6, 15
add	r6, 1
	mov	t1, r0
	div	t1, 2
	rem	t1, 2
	mul	t1, 3
add	t1, 1
	mul	t1, r6
	mov	r6, r0
	div	r6, 8
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mul	r6, t1
	mov	t1, r0
	div	t1, 16
	rem	t1, 2
	mul	t1, 65535
add	t1, 1
	mul	t1, r6
	mov	r6, -2147483648
	div	r6, t1
	rem	r0, 2
add	r0, 1
	div	r6, r0
	mul	r6, t0
	mul	r6, 2
	div	r5, t1
	div	r5, r0
	sub	r5, r6
	inline execute store success score r0 vm_regs unless score r1 vm_regs matches 0
	mov	r1, r5
	rem	r1, 2
	mul	r1, r0
	add	r5, r0
	sub	r5, r1
.LBB0_21:
	mov	r6, r5
.LBB0_22:
	mul	r2, -2147483648
add	r4, 67108864
	jle	r7, -1, .LBB0_23
// %bb.33:
	add	r4, r6
	mov	r0, r4
	div	r0, 134217728
	rem	r0, 2
	mul	r0, 134217728
	jz	r0, .LBB0_35
// %bb.34:
	div	r4, 2
	mov	r0, r4
	div	r0, 1073741824
	mul	r0, -2147483648
	sub	r4, r0
	rem	r6, 2
	mov	r0, r4
	rem	r0, 2
	mul	r0, r6
	add	r6, r4
	sub	r6, r0
add	r3, 1
	mov	r4, r6
	jmp	.LBB0_35
.LBB0_2:
	jl	r3, 2139095041, .LBB0_4
// %bb.3:
	mov	r1, r0
	div	r1, 4194304
	rem	r1, 2
	mul	r1, 4194304
	sub	r0, r1
add	r0, 4194304
	mov	rax, r0
	ret
.LBB0_4:
	jl	r4, 2139095041, .LBB0_6
// %bb.5:
	mov	r0, r1
	div	r0, 4194304
	rem	r0, 2
	mul	r0, 4194304
	sub	r1, r0
add	r1, 4194304
	mov	rax, r1
	ret
.LBB0_15:
	inline execute store success score r7 vm_regs if score r4 vm_regs matches 65536..
	mov	r3, r7
	mul	r3, 65535
add	r3, 1
	mov	t0, r4
	div	t0, r3
	inline execute store success score r3 vm_regs if score t0 vm_regs matches 256..
	mov	t1, r3
	mul	t1, 255
add	t1, 1
	div	t0, t1
	inline execute store success score t1 vm_regs if score t0 vm_regs matches 16..
	mov	t2, t1
	mul	t2, 15
add	t2, 1
	div	t0, t2
	inline execute store success score t2 vm_regs if score t0 vm_regs matches 4..
	mov	t3, t2
	mul	t3, 3
add	t3, 1
	div	t0, t3
	inline execute store success score t0 vm_regs if score t0 vm_regs matches 2..
	mul	t2, 2
	mul	t1, 4
	mul	r3, 8
	mul	r7, 16
	add	r7, r3
	add	r7, t1
	add	r7, t2
	add	r7, t0
	inline execute store success score r3 vm_regs unless score r4 vm_regs matches 0..
	mul	r3, 31
	add	r3, r7
	mov	r7, 23
	sub	r7, r3
	mov	t0, r7
	div	t0, 4
	rem	t0, 2
	mul	t0, 15
add	t0, 1
	mov	t1, r7
	div	t1, 2
	rem	t1, 2
	mul	t1, 3
add	t1, 1
	mul	t1, t0
	mov	t0, r7
	div	t0, 8
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mul	t0, t1
	mov	t1, r7
	div	t1, 16
	rem	t1, 2
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	rem	r7, 2
add	r7, 1
	mul	r7, t1
	mul	r4, r7
add	r3, -22
	rem	r5, 8388608
	jnz	r6, .LBB0_18
.LBB0_17:
	inline execute store success score r7 vm_regs if score r5 vm_regs matches 65536..
	mov	r6, r7
	mul	r6, 65535
add	r6, 1
	mov	t0, r5
	div	t0, r6
	inline execute store success score r6 vm_regs if score t0 vm_regs matches 256..
	mov	t1, r6
	mul	t1, 255
add	t1, 1
	div	t0, t1
	inline execute store success score t1 vm_regs if score t0 vm_regs matches 16..
	mov	t2, t1
	mul	t2, 15
add	t2, 1
	div	t0, t2
	inline execute store success score t2 vm_regs if score t0 vm_regs matches 4..
	mov	t3, t2
	mul	t3, 3
add	t3, 1
	div	t0, t3
	inline execute store success score t0 vm_regs if score t0 vm_regs matches 2..
	mul	t2, 2
	mul	t1, 4
	mul	r6, 8
	mul	r7, 16
	add	r7, r6
	add	r7, t1
	add	r7, t2
	add	r7, t0
	inline execute store success score r6 vm_regs unless score r5 vm_regs matches 0..
	mul	r6, 31
	add	r6, r7
	mov	r7, 23
	sub	r7, r6
	mov	t0, r7
	div	t0, 4
	rem	t0, 2
	mul	t0, 15
add	t0, 1
	mov	t1, r7
	div	t1, 2
	rem	t1, 2
	mul	t1, 3
add	t1, 1
	mul	t1, t0
	mov	t0, r7
	div	t0, 8
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mul	t0, t1
	mov	t1, r7
	div	t1, 16
	rem	t1, 2
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	rem	r7, 2
add	r7, 1
	mul	r7, t1
	mul	r5, r7
add	r6, -22
	jmp	.LBB0_18
.LBB0_23:
	mov	r1, 0
	je	r4, r6, .LBB0_45
// %bb.24:
	sub	r4, r6
	mov	r0, r4
add	r0, -2147483648
	jg	r0, -2080374785, .LBB0_35
// %bb.25:
	inline execute store success score r0 vm_regs if score r4 vm_regs matches 65536..
	mov	r1, r0
	mul	r1, 65535
add	r1, 1
	mov	r5, r4
	div	r5, r1
	inline execute store success score r1 vm_regs if score r5 vm_regs matches 256..
	mov	r6, r1
	mul	r6, 255
add	r6, 1
	div	r5, r6
	inline execute store success score r6 vm_regs if score r5 vm_regs matches 16..
	mov	r7, r6
	mul	r7, 15
add	r7, 1
	div	r5, r7
	inline execute store success score r7 vm_regs if score r5 vm_regs matches 4..
	mov	t0, r7
	mul	t0, 3
add	t0, 1
	div	r5, t0
	inline execute store success score r5 vm_regs if score r5 vm_regs matches 2..
	mul	r7, 2
	mul	r6, 4
	mul	r1, 8
	mul	r0, 16
	add	r0, r1
	add	r0, r6
	add	r0, r7
	add	r0, r5
	inline execute store success score r1 vm_regs unless score r4 vm_regs matches 0..
	mul	r1, 31
	add	r1, r0
	mov	r0, 26
	sub	r0, r1
	mov	r1, r0
	div	r1, 4
	rem	r1, 2
	mul	r1, 15
add	r1, 1
	mov	r5, r0
	div	r5, 2
	rem	r5, 2
	mul	r5, 3
add	r5, 1
	mul	r5, r1
	mov	r1, r0
	div	r1, 8
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mul	r1, r5
	mov	r5, r0
	div	r5, 16
	rem	r5, 2
	mul	r5, 65535
add	r5, 1
	mul	r5, r1
	sub	r3, r0
	rem	r0, 2
add	r0, 1
	mul	r0, r5
	mul	r4, r0
	jmp	.LBB0_26
.LBB0_35:
	jl	r3, 255, .LBB0_26
// %bb.36:
add	r2, 2139095040
	mov	rax, r2
	ret
.LBB0_26:
	jg	r3, 0, .LBB0_28
// %bb.27:
	mov	r0, 1
	sub	r0, r3
add	r3, 31
	mov	r1, r3
	div	r1, 4
	rem	r1, 2
	mul	r1, 15
add	r1, 1
	mov	r5, r3
	div	r5, 2
	rem	r5, 2
	mul	r5, 3
add	r5, 1
	mul	r5, r1
	mov	r1, r3
	div	r1, 8
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mul	r1, r5
	mov	r5, r3
	div	r5, 16
	rem	r5, 2
	mul	r5, 65535
add	r5, 1
	mul	r5, r1
	rem	r3, 2
add	r3, 1
	mul	r3, r5
	mul	r3, r4
	mov	r1, r0
	div	r1, 4
	rem	r1, 2
	mul	r1, 15
add	r1, 1
	mov	r5, r0
	div	r5, 2
	rem	r5, 2
	mul	r5, 3
add	r5, 1
	mul	r5, r1
	mov	r1, r0
	div	r1, 8
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mul	r1, r5
	mov	r5, r0
	div	r5, 16
	rem	r5, 2
	mul	r5, 65535
add	r5, 1
	mul	r5, r1
	mov	r1, r4
	div	r1, r5
	rem	r0, 2
add	r0, 1
	div	r1, r0
	mov	r6, -2147483648
	div	r6, r5
	div	r6, r0
	div	r4, 1073741824
	div	r4, 2
	mov	r0, 0
	sub	r0, r4
	mul	r0, r6
	mul	r0, 2
	sub	r1, r0
	inline execute store success score r0 vm_regs unless score r3 vm_regs matches 0
	mov	r3, r1
	rem	r3, 2
	mul	r3, r0
	add	r1, r0
	sub	r1, r3
	mov	r3, 0
	mov	r4, r1
.LBB0_28:
sub	rsp, 4
	mov	r0, r4
	div	r4, 8
	rem	r4, 536870912
	rem	r0, 8
	mov	[rsp+2], r0                     // 4-byte Spill
	mov	[rsp], r4                       // 4-byte Spill
	mov	r0, r4
	rem	r0, 8388608
	mul	r3, 8388608
	add	r3, r0
	mov	[rsp+1], r2                     // 4-byte Spill
	add	r3, r2
	mov	[rsp+3], r3                     // 4-byte Spill
	call	__fe_getround
	je	rax, 2, .LBB0_39
// %bb.29:
	je	rax, 1, .LBB0_38
// %bb.30:
	mov	r1, [rsp+3]                     // 4-byte Reload
	mov	r0, [rsp+2]                     // 4-byte Reload
	jnz	rax, .LBB0_42
// %bb.31:
	jne	r0, 4, .LBB0_32
// %bb.37:
	mov	r0, [rsp]                       // 4-byte Reload
	rem	r0, 2
	add	r1, r0
	jmp	.LBB0_43
.LBB0_6:
	jne	r3, 2139095040, .LBB0_8
// %bb.7:
	mov	t4, r1
	mov	t5, r0
	call	__mcasm_and_255
	mov	r2, rax
	add	r1, r0
	add	r2, r2
	sub	r1, r2
	inline execute if score r1 vm_regs matches -2147483648 run scoreboard players set r0 vm_regs 2143289344
	mov	rax, r0
	ret
.LBB0_8:
	je	r4, 2139095040, .LBB0_45
// %bb.9:
	jz	r3, .LBB0_10
// %bb.12:
	jnz	r4, .LBB0_14
// %bb.13:
	mov	rax, r0
	ret
.LBB0_38:
	mov	r2, 0
	mov	r0, [rsp+2]                     // 4-byte Reload
	mov	r1, [rsp+1]                     // 4-byte Reload
	inline execute unless score r1 vm_regs matches 0 unless score r0 vm_regs matches 0 run scoreboard players set r2 vm_regs 1
	jmp	.LBB0_40
.LBB0_39:
	mov	r2, 0
	mov	r0, [rsp+2]                     // 4-byte Reload
	mov	r1, [rsp+1]                     // 4-byte Reload
	inline execute if score r1 vm_regs matches 0 unless score r0 vm_regs matches 0 run scoreboard players set r2 vm_regs 1
.LBB0_40:
	mov	r1, [rsp+3]                     // 4-byte Reload
.LBB0_41:
	add	r1, r2
.LBB0_42:
	jz	r0, .LBB0_44
.LBB0_43:
	mov	[rsp+3], r1                     // 4-byte Spill
	call	__fe_raise_inexact
	mov	r1, [rsp+3]                     // 4-byte Reload
.LBB0_44:
add	rsp, 4
.LBB0_45:
	mov	rax, r1
	ret
.LBB0_32:
	inline execute store success score r2 vm_regs unless score r0 vm_regs matches ..4
	jmp	.LBB0_41
.LBB0_10:
	jnz	r4, .LBB0_45
// %bb.11:
	mov	t4, r1
	mov	t5, r0
	call	__mcasm_and_255
	mov	r1, rax
	mov	rax, r1
	ret
// -- End function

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
