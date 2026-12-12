cabi 2
#include "_ll_std"

// -- Begin function __floatsidf
__floatsidf:                            // @__floatsidf
// %bb.0:
	mov	r1, 0
	mov	t0, 0
	jz	r0, .LBB0_6
	jmp	.LBB0_1
.LBB0_1:
	mov	r1, -1
	mov	r3, r0
	jg	r0, r1, .LBB0_3
	jmp	.LBB0_2
.LBB0_2:
	mov	r3, 0
	sub	r3, r0
.LBB0_3:
	mov	r1, 0
	mov	r2, -2147483648
	jl	r0, r1, .LBB0_5
	jmp	.LBB0_4
.LBB0_4:
	mov	r2, 0
.LBB0_5:
	inline execute store success score r0 vm_regs if score r3 vm_regs matches 65536..
	mov	r4, r0
	mul	r4, 65535
add	r4, 1
	mov	r5, r3
	div	r5, r4
	inline execute store success score r4 vm_regs if score r5 vm_regs matches 256..
	mov	r6, r4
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
	mul	r4, 8
	mul	r0, 16
	add	r0, r4
	add	r0, r6
	add	r0, r7
	add	r0, r5
	inline execute store success score r4 vm_regs unless score r3 vm_regs matches 0..
	mul	r4, 31
	add	r4, r0
	mov	r0, 31
	sub	r0, r4
	mov	r4, r0
	rem	r4, 32
	add	r4, r4
	sub	r4, r0
add	r4, 21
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
	mov	r5, r4
	rem	r5, 2
	mov	r7, 2
	sub	r7, r5
add	r5, 1
	mul	r5, r6
	mul	r5, r3
	sub	r1, r5
	div	r4, 32
	mul	r1, r4
	add	r1, r5
	mov	t0, 1073741824
	div	r3, 2
	div	t0, r6
	mov	r6, r3
	div	r6, 1073741824
	mul	r6, -2147483648
	sub	r3, r6
	div	r3, t0
	div	r3, r7
	sub	r5, r3
	mul	r5, r4
	add	r5, r3
	mov	r3, r5
	div	r3, 1048576
	rem	r3, 2
	mul	r3, 1048576
	add	r3, r3
	sub	r5, r3
	mov	t0, 1054
	sub	t0, r0
	mul	t0, 1048576
	add	t0, r5
add	t0, 1048576
	mov	t4, t0
	mov	t5, r2
	call	__mcasm_and_255
	mov	r0, rax
	add	t0, r2
	sub	t0, r0
.LBB0_6:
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
