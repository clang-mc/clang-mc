cabi 2
#include "_ll_std"

// -- Begin function __truncdfsf2
__truncdfsf2:                           // @__truncdfsf2
// %bb.0:
	mov	r5, r1
	div	r5, 1048576
	rem	r5, 2048
	mov	r3, r1
	mov	r2, r5
add	r2, 2147482751
	mov	r4, -2147483395
	rem	r3, 1048576
	jg	r2, r4, .LBB0_10
	jmp	.LBB0_1
.LBB0_1:
	mov	r2, r0
	div	r2, 536870912
	rem	r2, 8
	rem	r0, 536870912
	mul	r3, 8
	mov	r4, r0
add	r4, -2147483648
	mov	r6, -1879048191
	add	r3, r2
	jl	r4, r6, .LBB0_3
	jmp	.LBB0_2
.LBB0_2:
add	r3, 1
	jmp	.LBB0_5
.LBB0_3:
	mov	r2, 268435456
	jne	r0, r2, .LBB0_5
	jmp	.LBB0_4
.LBB0_4:
	mov	r0, r3
	rem	r0, 2
	add	r3, r0
.LBB0_5:
	mov	r0, 8388607
	mov	r6, 0
	jg	r3, r0, .LBB0_7
	jmp	.LBB0_6
.LBB0_6:
	mov	r6, r3
.LBB0_7:
add	r3, -2147483648
	mov	r0, -2139095041
	mov	r2, -895
	jg	r3, r0, .LBB0_9
	jmp	.LBB0_8
.LBB0_8:
	mov	r2, -896
.LBB0_9:
	add	r2, r5
	jmp	.LBB0_28
.LBB0_10:
	inline execute store success score r2 vm_regs unless score r0 vm_regs matches 0
	inline execute store success score r4 vm_regs unless score r3 vm_regs matches 0
	add	r4, r2
	jz	r4, .LBB0_13
	jmp	.LBB0_11
.LBB0_11:
	mov	r2, 2047
	jne	r5, r2, .LBB0_13
	jmp	.LBB0_12
.LBB0_12:
	div	r0, 536870912
	rem	r0, 8
	mul	r3, 8
	add	r3, r0
	mov	r0, r3
	div	r0, 4194304
	rem	r0, 2
	mul	r0, 4194304
	sub	r3, r0
add	r3, 4194304
	mov	r2, 255
	mov	r6, r3
	jmp	.LBB0_28
.LBB0_13:
	mov	r2, 255
	mov	r4, 1150
	mov	r6, 0
	jg	r5, r4, .LBB0_28
	jmp	.LBB0_14
.LBB0_14:
	inline execute store success score r2 vm_regs if score r5 vm_regs matches 0
	mov	r7, 896
	jz	r5, .LBB0_16
	jmp	.LBB0_15
.LBB0_15:
	mov	r7, 897
.LBB0_16:
	rem	r2, 2
	jnz	r2, .LBB0_18
	jmp	.LBB0_17
.LBB0_17:
add	r3, 1048576
.LBB0_18:
	mov	r4, r7
	sub	r4, r5
	mov	t0, 52
	mov	r2, 0
	jg	r4, t0, .LBB0_28
	jmp	.LBB0_19
.LBB0_19:
	je	r7, r5, .LBB0_21
	jmp	.LBB0_20
.LBB0_20:
	mov	r5, 64
	sub	r5, r4
	mov	r6, r5
	div	r6, 4
	rem	r6, 2
	mul	r6, 15
add	r6, 1
	mov	r7, r5
	div	r7, 2
	rem	r7, 2
	mul	r7, 3
add	r7, 1
	mul	r7, r6
	mov	r6, r5
	div	r6, 8
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mul	r6, r7
	mov	r7, r5
	div	r7, 16
	rem	r7, 2
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	mov	r6, r5
	rem	r6, 2
	mov	t0, 2
	sub	t0, r6
add	r6, 1
	mul	r6, r7
	mov	t1, r3
	mul	t1, r6
	mov	t2, 1073741824
	mov	t3, r0
	div	t3, 2
	div	t2, r7
	mov	r7, t3
	div	r7, 1073741824
	mul	r7, -2147483648
	sub	t3, r7
	div	t3, t2
	div	t3, t0
	add	t3, t1
	mul	r6, r0
	div	r5, 32
	mov	r7, 0
	sub	r7, r6
	mul	r7, r5
	add	r7, r6
	sub	r6, t3
	mul	r6, r5
	add	r6, t3
	inline execute store success score r5 vm_regs unless score r6 vm_regs matches 0
	inline execute store success score r6 vm_regs unless score r7 vm_regs matches 0
	add	r6, r5
	inline execute store success score r6 vm_regs unless score r6 vm_regs matches 0
.LBB0_21:
	mov	r7, r0
	div	r7, 1073741824
	div	r7, 2
	mov	r5, r3
	sub	r5, r7
	mov	r7, r4
	div	r7, 4
	rem	r7, 2
	mul	r7, 15
add	r7, 1
	mov	t0, r4
	div	t0, 2
	rem	t0, 2
	mul	t0, 3
add	t0, 1
	mul	t0, r7
	mov	r7, r4
	div	r7, 8
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mul	r7, t0
	mov	t0, r4
	div	t0, 16
	rem	t0, 2
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	mov	r7, -2147483648
	div	r7, t0
	mov	t1, r3
	div	t1, 1073741824
	div	t1, 2
	mov	t2, 0
	sub	t2, t1
	mov	t1, r4
	rem	t1, 2
add	t1, 1
	div	r7, t1
	mul	r7, -2
	mul	r5, r7
	div	r0, t0
	div	r0, t1
	mul	t2, r7
	div	r3, t0
	div	r3, t1
	add	r3, t2
	add	r0, r5
	mov	r5, r3
	sub	r5, r0
	div	r4, 32
	mul	r5, r4
	add	r5, r0
	sub	r2, r3
	mul	r2, r4
	add	r2, r3
	rem	r6, 2
	mul	r2, 8
	mov	r0, r5
	rem	r5, 536870912
	div	r0, 536870912
	mov	r3, r5
	add	r3, r6
	rem	r5, 16
	mul	r5, 16
	rem	r6, 16
	add	r6, r5
	inline execute store result storage std:vm bitand.idx int 1 run scoreboard players get r6 vm_regs
	inline function std:_internal/bit_and_nibble with storage std:vm bitand
	mov	r4, rax
	sub	r3, r4
	rem	r0, 8
	mov	r4, r3
add	r4, -2147483648
	mov	r5, -1879048191
	add	r0, r2
	jl	r4, r5, .LBB0_23
	jmp	.LBB0_22
.LBB0_22:
add	r0, 1
	jmp	.LBB0_25
.LBB0_23:
	mov	r2, 268435456
	jne	r3, r2, .LBB0_25
	jmp	.LBB0_24
.LBB0_24:
	mov	r2, r0
	rem	r2, 2
	add	r0, r2
.LBB0_25:
	mov	r2, r0
	div	r2, 8388608
	rem	r2, 2
	mul	r2, 8388608
	add	r2, r2
	mov	r6, r0
	sub	r6, r2
	mov	r2, 8388607
add	r6, 8388608
	jg	r0, r2, .LBB0_27
	jmp	.LBB0_26
.LBB0_26:
	mov	r6, r0
.LBB0_27:
add	r0, -2147483648
	inline execute store success score r2 vm_regs unless score r0 vm_regs matches ..-2139095041
.LBB0_28:
	div	r1, 1073741824
	div	r1, 2
	mul	r1, -2147483648
	mul	r2, 8388608
	add	r2, r1
	mov	t4, r2
	mov	t5, r6
	call	__mcasm_and_224
	mov	r0, rax
	add	r2, r6
	sub	r2, r0
	mov	rax, r2
	ret
// -- End function

#ifndef __mcasm_and_224_defined
#define __mcasm_and_224_defined 1
__mcasm_and_224:
	mov	t6, 16
	div	t4, 1048576
	div	t5, 1048576
	mov	rax, t4
	rem	rax, t6
	mul	rax, t6
	mov	t3, t5
	rem	t3, t6
	add	rax, t3
	inline execute store result storage std:vm bitand.idx int 1 run scoreboard players get rax vm_regs
	inline function std:_internal/bit_and_nibble with storage std:vm bitand
	mul	rax, 1048576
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
