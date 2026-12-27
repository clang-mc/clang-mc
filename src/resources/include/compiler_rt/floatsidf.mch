cabi 2
#include "_ll_std"

// -- Begin function __floatsidf
__floatsidf:                            // @__floatsidf
// %bb.0:
	jz	r0, .LBB0_7
// %bb.1:
	mov	r2, r0
	jle	r0, -1, .LBB0_2
// %bb.3:
	jl	r0, 0, .LBB0_4
.LBB0_5:
	mov	r1, 0
	jmp	.LBB0_6
.LBB0_7:
	mov	rax, 0
	mov	t0, 0
	ret
.LBB0_2:
	mov	r2, 0
	sub	r2, r0
	jge	r0, 0, .LBB0_5
.LBB0_4:
	mov	r1, -2147483648
.LBB0_6:
	inline execute store success score r0 vm_regs if score r2 vm_regs matches 65536..
	mov	r3, r0
	mul	r3, 65535
add	r3, 1
	mov	r4, r2
	div	r4, r3
	inline execute store success score r3 vm_regs if score r4 vm_regs matches 256..
	mov	r5, r3
	mul	r5, 255
add	r5, 1
	div	r4, r5
	inline execute store success score r5 vm_regs if score r4 vm_regs matches 16..
	mov	r6, r5
	mul	r6, 15
add	r6, 1
	div	r4, r6
	inline execute store success score r6 vm_regs if score r4 vm_regs matches 4..
	mov	r7, r6
	mul	r7, 3
add	r7, 1
	div	r4, r7
	inline execute store success score r4 vm_regs if score r4 vm_regs matches 2..
	mul	r6, 2
	mul	r5, 4
	mul	r3, 8
	mul	r0, 16
	add	r0, r3
	add	r0, r5
	add	r0, r6
	add	r0, r4
	inline execute store success score r4 vm_regs unless score r2 vm_regs matches 0..
	mul	r4, 31
	add	r4, r0
	mov	r3, 31
	sub	r3, r4
	mov	r4, r3
	rem	r4, 32
	add	r4, r4
	sub	r4, r3
add	r4, 21
	mov	r0, r4
	div	r0, 4
	rem	r0, 2
	mul	r0, 15
add	r0, 1
	mov	r5, r4
	div	r5, 2
	rem	r5, 2
	mul	r5, 3
add	r5, 1
	mul	r5, r0
	mov	r0, r4
	div	r0, 8
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mul	r0, r5
	mov	r5, r4
	div	r5, 16
	rem	r5, 2
	mul	r5, 65535
add	r5, 1
	mul	r5, r0
	mov	r0, r4
	rem	r0, 2
	mov	r6, 2
	sub	r6, r0
	mov	r7, r0
add	r7, 1
	mul	r7, r5
	mul	r7, r2
	mov	r0, 0
	sub	r0, r7
	div	r4, 32
	mul	r0, r4
	add	r0, r7
	mov	t0, 1073741824
	div	r2, 2
	div	t0, r5
	mov	r5, r2
	div	r5, 1073741824
	mul	r5, -2147483648
	sub	r2, r5
	div	r2, t0
	div	r2, r6
	sub	r7, r2
	mul	r7, r4
	add	r7, r2
	mov	r2, r7
	div	r2, 1048576
	rem	r2, 2
	mul	r2, 1048576
	add	r2, r2
	sub	r7, r2
	mov	t0, 1054
	sub	t0, r3
	mul	t0, 1048576
	add	t0, r7
add	t0, 1048576
	mov	t4, t0
	mov	t5, r1
	call	__mcasm_and_255
	mov	r2, rax
	add	t0, r1
	sub	t0, r2
	mov	rax, r0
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
