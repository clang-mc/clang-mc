cabi 2
#include "_ll_std"

// -- Begin function __addsf3
__addsf3:                               // @__addsf3
// %bb.0:
sub	rsp, 4
	mov	[rsp+3], x0
	mov	[rsp+2], x1
	mov	[rsp+1], x2
	mov	[rsp], x3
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
	mov	r6, 8388609
	sub	r4, r2
	jl	r5, r6, .LBB0_2
	jmp	.LBB0_1
.LBB0_1:
	mov	r2, r4
add	r2, -2139095040
add	r2, -2147483648
	mov	r5, 8388608
	jg	r2, r5, .LBB0_13
	jmp	.LBB0_2
.LBB0_2:
	mov	r2, 2139095041
	jl	r3, r2, .LBB0_4
	jmp	.LBB0_3
.LBB0_3:
	mov	r1, r0
	div	r1, 4194304
	rem	r1, 2
	mul	r1, 4194304
	sub	r0, r1
add	r0, 4194304
	mov	rax, r0
	jmp	.LBB0_44
.LBB0_4:
	jl	r4, r2, .LBB0_6
	jmp	.LBB0_5
.LBB0_5:
	mov	r0, r1
	div	r0, 4194304
	rem	r0, 2
	mul	r0, 4194304
	sub	r1, r0
add	r1, 4194304
	mov	rax, r1
	jmp	.LBB0_44
.LBB0_6:
	mov	r2, 2139095040
	jne	r3, r2, .LBB0_8
	jmp	.LBB0_7
.LBB0_7:
	mov	t4, r1
	mov	t5, r0
	call	__mcasm_and_255
	mov	r2, rax
	add	r1, r0
	add	r2, r2
	sub	r1, r2
	inline execute store success score r1 vm_regs if score r1 vm_regs matches -2147483648
	mov	rax, 2143289344
	sub	rax, r0
	mul	rax, r1
	add	rax, r0
	jmp	.LBB0_44
.LBB0_8:
	mov	rax, r1
	je	r4, r2, .LBB0_44
	jmp	.LBB0_9
.LBB0_9:
	jnz	r3, .LBB0_12
	jmp	.LBB0_10
.LBB0_10:
	mov	rax, r1
	jnz	r4, .LBB0_44
	jmp	.LBB0_11
.LBB0_11:
	mov	t4, r1
	mov	t5, r0
	call	__mcasm_and_255
	mov	r0, rax
	mov	rax, r0
	jmp	.LBB0_44
.LBB0_12:
	mov	rax, r0
	jz	r4, .LBB0_44
	jmp	.LBB0_13
.LBB0_13:
	mov	r2, r0
	jg	r4, r3, .LBB0_15
	jmp	.LBB0_14
.LBB0_14:
	mov	r2, r1
.LBB0_15:
add	r3, -2147483648
add	r4, -2147483648
	mov	x0, r1
	jg	r4, r3, .LBB0_17
	jmp	.LBB0_16
.LBB0_16:
	mov	x0, r0
.LBB0_17:
	mov	x1, x0
	div	x1, 8388608
	rem	x1, 256
	mov	r3, r2
	div	r3, 8388608
	rem	r3, 256
	mov	x2, x0
	rem	x2, 8388608
	jnz	x1, .LBB0_19
	jmp	.LBB0_18
.LBB0_18:
	inline execute store success score r4 vm_regs if score x2 vm_regs matches 65536..
	mov	r5, r4
	mul	r5, 65535
add	r5, 1
	mov	r6, x2
	div	r6, r5
	inline execute store success score r5 vm_regs if score r6 vm_regs matches 256..
	mov	r7, r5
	mul	r7, 255
add	r7, 1
	div	r6, r7
	inline execute store success score r7 vm_regs if score r6 vm_regs matches 16..
	mov	t0, r7
	mul	t0, 15
add	t0, 1
	div	r6, t0
	inline execute store success score t0 vm_regs if score r6 vm_regs matches 4..
	mov	t1, t0
	mul	t1, 3
add	t1, 1
	div	r6, t1
	inline execute store success score r6 vm_regs if score r6 vm_regs matches 2..
	mul	t0, 2
	mul	r7, 4
	mul	r5, 8
	mul	r4, 16
	add	r4, r5
	add	r4, r7
	add	r4, t0
	add	r4, r6
	inline execute store success score x1 vm_regs unless score x2 vm_regs matches 0..
	mul	x1, 31
	add	x1, r4
	mov	r4, 23
	sub	r4, x1
	mov	r5, r4
	div	r5, 4
	rem	r5, 2
	mul	r5, 15
add	r5, 1
	mov	r6, r4
	div	r6, 2
	rem	r6, 2
	mul	r6, 3
add	r6, 1
	mul	r6, r5
	mov	r5, r4
	div	r5, 8
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mul	r5, r6
	mov	r6, r4
	div	r6, 16
	rem	r6, 2
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	rem	r4, 2
add	r4, 1
	mul	r4, r6
	mul	x2, r4
add	x1, -22
.LBB0_19:
	rem	r2, 8388608
	jnz	r3, .LBB0_21
	jmp	.LBB0_20
.LBB0_20:
	inline execute store success score r4 vm_regs if score r2 vm_regs matches 65536..
	mov	r3, r4
	mul	r3, 65535
add	r3, 1
	mov	r5, r2
	div	r5, r3
	inline execute store success score r3 vm_regs if score r5 vm_regs matches 256..
	mov	r6, r3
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
	mul	r3, 8
	mul	r4, 16
	add	r4, r3
	add	r4, r6
	add	r4, r7
	add	r4, r5
	inline execute store success score r3 vm_regs unless score r2 vm_regs matches 0..
	mul	r3, 31
	add	r3, r4
	mov	r4, 23
	sub	r4, r3
	mov	r5, r4
	div	r5, 4
	rem	r5, 2
	mul	r5, 15
add	r5, 1
	mov	r6, r4
	div	r6, 2
	rem	r6, 2
	mul	r6, 3
add	r6, 1
	mul	r6, r5
	mov	r5, r4
	div	r5, 8
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mul	r5, r6
	mov	r6, r4
	div	r6, 16
	rem	r6, 2
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	rem	r4, 2
add	r4, 1
	mul	r4, r6
	mul	r2, r4
add	r3, -22
.LBB0_21:
	div	x0, 1073741824
	div	x0, 2
	mov	r4, r1
	add	r4, r0
	mov	t4, r1
	mov	t5, r0
	call	__mcasm_and_255
	mov	r0, rax
	add	r0, r0
	mul	x2, 8
	sub	r4, r0
	mov	r0, x2
	div	r0, 67108864
	rem	r0, 2
	mul	r2, 8
	mul	r0, 67108864
	mov	r1, r2
	div	r1, 67108864
	rem	r1, 2
	mul	r1, 67108864
	sub	r2, r1
add	r2, 67108864
	sub	x2, r0
	mov	r1, r2
	je	x1, r3, .LBB0_24
	jmp	.LBB0_22
.LBB0_22:
	mov	r0, x1
	sub	r0, r3
	mov	r3, r0
add	r3, -2147483648
	mov	r5, -2147483617
	mov	r1, 1
	jg	r3, r5, .LBB0_24
	jmp	.LBB0_23
.LBB0_23:
	mov	r1, 32
	sub	r1, r0
	mov	r3, r1
	div	r3, 4
	rem	r3, 2
	mul	r3, 15
add	r3, 1
	mov	r5, r1
	div	r5, 2
	rem	r5, 2
	mul	r5, 3
add	r5, 1
	mul	r5, r3
	mov	r3, r1
	div	r3, 8
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mul	r3, r5
	mov	r5, r1
	div	r5, 16
	rem	r5, 2
	mul	r5, 65535
add	r5, 1
	mul	r5, r3
	rem	r1, 2
add	r1, 1
	mul	r1, r5
	mul	r1, r2
	mov	r3, r2
	div	r3, 1073741824
	div	r3, 2
	mov	r5, 0
	sub	r5, r3
	mov	r3, r0
	div	r3, 4
	rem	r3, 2
	mul	r3, 15
add	r3, 1
	mov	r6, r0
	div	r6, 2
	rem	r6, 2
	mul	r6, 3
add	r6, 1
	mul	r6, r3
	mov	r3, r0
	div	r3, 8
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mul	r3, r6
	mov	r6, r0
	div	r6, 16
	rem	r6, 2
	mul	r6, 65535
add	r6, 1
	mul	r6, r3
	mov	r3, -2147483648
	div	r3, r6
	rem	r0, 2
add	r0, 1
	div	r3, r0
	mul	r3, r5
	mul	r3, 2
	div	r2, r6
	div	r2, r0
	sub	r2, r3
	inline execute store success score r0 vm_regs unless score r1 vm_regs matches 0
	mov	r1, r2
	rem	r1, 2
	mul	r1, r0
	add	r2, r0
	sub	r2, r1
	mov	r1, r2
.LBB0_24:
	mul	x0, -2147483648
	mov	r0, -1
add	x2, 67108864
	jg	r4, r0, .LBB0_28
	jmp	.LBB0_25
.LBB0_25:
	mov	rax, 0
	je	x2, r1, .LBB0_44
	jmp	.LBB0_26
.LBB0_26:
	sub	x2, r1
	mov	r0, x2
add	r0, -2147483648
	mov	r1, -2080374785
	jg	r0, r1, .LBB0_30
	jmp	.LBB0_27
.LBB0_27:
	inline execute store success score r0 vm_regs if score x2 vm_regs matches 65536..
	mov	r1, r0
	mul	r1, 65535
add	r1, 1
	mov	r2, x2
	div	r2, r1
	inline execute store success score r1 vm_regs if score r2 vm_regs matches 256..
	mov	r3, r1
	mul	r3, 255
add	r3, 1
	div	r2, r3
	inline execute store success score r3 vm_regs if score r2 vm_regs matches 16..
	mov	r4, r3
	mul	r4, 15
add	r4, 1
	div	r2, r4
	inline execute store success score r4 vm_regs if score r2 vm_regs matches 4..
	mov	r5, r4
	mul	r5, 3
add	r5, 1
	div	r2, r5
	inline execute store success score r2 vm_regs if score r2 vm_regs matches 2..
	mul	r4, 2
	mul	r3, 4
	mul	r1, 8
	mul	r0, 16
	add	r0, r1
	add	r0, r3
	add	r0, r4
	add	r0, r2
	inline execute store success score r1 vm_regs unless score x2 vm_regs matches 0..
	mul	r1, 31
	add	r1, r0
	mov	r0, 26
	sub	r0, r1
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
	sub	x1, r0
	rem	r0, 2
add	r0, 1
	mul	r0, r2
	mul	x2, r0
	jmp	.LBB0_32
.LBB0_28:
	add	x2, r1
	mov	r0, x2
	div	r0, 134217728
	rem	r0, 2
	mul	r0, 134217728
	jz	r0, .LBB0_30
	jmp	.LBB0_29
.LBB0_29:
	div	x2, 2
	mov	r0, x2
	div	r0, 1073741824
	mul	r0, -2147483648
	sub	x2, r0
	rem	r1, 2
	mov	r0, x2
	rem	r0, 2
	mul	r0, r1
	add	r1, x2
	sub	r1, r0
add	x1, 1
	mov	x2, r1
.LBB0_30:
	mov	r0, 255
	jl	x1, r0, .LBB0_32
	jmp	.LBB0_31
.LBB0_31:
add	x0, 2139095040
	mov	rax, x0
	jmp	.LBB0_44
.LBB0_32:
	mov	r0, 0
	jg	x1, r0, .LBB0_34
	jmp	.LBB0_33
.LBB0_33:
	mov	r1, 1
	sub	r1, x1
add	x1, 31
	mov	r2, x1
	div	r2, 4
	rem	r2, 2
	mul	r2, 15
add	r2, 1
	mov	r3, x1
	div	r3, 2
	rem	r3, 2
	mul	r3, 3
add	r3, 1
	mul	r3, r2
	mov	r2, x1
	div	r2, 8
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mul	r2, r3
	mov	r3, x1
	div	r3, 16
	rem	r3, 2
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	rem	x1, 2
add	x1, 1
	mul	x1, r3
	mul	x1, x2
	mov	r2, r1
	div	r2, 4
	rem	r2, 2
	mul	r2, 15
add	r2, 1
	mov	r3, r1
	div	r3, 2
	rem	r3, 2
	mul	r3, 3
add	r3, 1
	mul	r3, r2
	mov	r2, r1
	div	r2, 8
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mul	r2, r3
	mov	r3, r1
	div	r3, 16
	rem	r3, 2
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	mov	r2, x2
	div	r2, r3
	rem	r1, 2
add	r1, 1
	div	r2, r1
	mov	r4, -2147483648
	div	r4, r3
	div	r4, r1
	div	x2, 1073741824
	div	x2, 2
	sub	r0, x2
	mul	r0, r4
	mul	r0, 2
	sub	r2, r0
	inline execute store success score r0 vm_regs unless score x1 vm_regs matches 0
	mov	r1, r2
	rem	r1, 2
	mul	r1, r0
	add	r2, r0
	sub	r2, r1
	mov	x2, r2
	mov	x1, 0
.LBB0_34:
	mov	x3, x2
	div	x2, 8
	rem	x2, 536870912
	rem	x3, 8
	mov	r0, x2
	rem	r0, 8388608
	mul	x1, 8388608
	add	x1, r0
	add	x1, x0
	call	__fe_getround
	mov	r1, 2
	mov	r0, rax
	je	r0, r1, .LBB0_40
	jmp	.LBB0_35
.LBB0_35:
	mov	r1, 1
	je	r0, r1, .LBB0_39
	jmp	.LBB0_36
.LBB0_36:
	mov	rax, x1
	jnz	r0, .LBB0_41
	jmp	.LBB0_37
.LBB0_37:
	inline execute store success score rax vm_regs unless score x3 vm_regs matches ..4
	mov	r0, 4
	add	rax, x1
	jne	x3, r0, .LBB0_41
	jmp	.LBB0_38
.LBB0_38:
	rem	x2, 2
	add	x1, x2
	mov	rax, x1
	jmp	.LBB0_42
.LBB0_39:
	inline execute store success score r0 vm_regs unless score x0 vm_regs matches 0
	inline execute store success score r1 vm_regs unless score x3 vm_regs matches 0
	rem	r1, 16
	rem	r0, 16
	mul	r0, 16
	add	r0, r1
	inline execute store result storage std:vm bitand.idx int 1 run scoreboard players get r0 vm_regs
	inline function std:_internal/bit_and_nibble with storage std:vm bitand
	mov	r0, rax
	add	x1, r0
	mov	rax, x1
	jmp	.LBB0_41
.LBB0_40:
	inline execute store success score r0 vm_regs if score x0 vm_regs matches 0
	inline execute store success score r1 vm_regs unless score x3 vm_regs matches 0
	rem	r1, 16
	rem	r0, 16
	mul	r0, 16
	add	r0, r1
	inline execute store result storage std:vm bitand.idx int 1 run scoreboard players get r0 vm_regs
	inline function std:_internal/bit_and_nibble with storage std:vm bitand
	mov	r0, rax
	add	x1, r0
	mov	rax, x1
.LBB0_41:
	jz	x3, .LBB0_43
	jmp	.LBB0_42
.LBB0_42:
	mov	x0, rax
	call	__fe_raise_inexact
	mov	rax, x0
.LBB0_43:
.LBB0_44:
	mov	x3, [rsp]
	mov	x2, [rsp+1]
	mov	x1, [rsp+2]
	mov	x0, [rsp+3]
add	rsp, 4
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
