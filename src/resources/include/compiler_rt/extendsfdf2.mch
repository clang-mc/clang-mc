cabi 2
#include "_ll_std"

// -- Begin function __extendsfdf2
__extendsfdf2:                          // @__extendsfdf2
// %bb.0:
	mov	r3, r0
	div	r3, 8388608
	rem	r3, 512
	mov	r2, r0
	rem	r3, 256
	rem	r2, 8388608
	jz	r3, .LBB0_4
	jmp	.LBB0_1
.LBB0_1:
	mov	r1, 255
	je	r3, r1, .LBB0_3
	jmp	.LBB0_2
.LBB0_2:
add	r3, 896
	mov	r1, r2
	div	r2, 8
	rem	r2, 536870912
	mul	r1, 536870912
	mov	r6, r2
	jmp	.LBB0_6
.LBB0_3:
	mov	r1, r2
	mul	r1, 536870912
	div	r2, 8
	rem	r2, 536870912
	mov	r3, 2047
	mov	r6, r2
	jmp	.LBB0_6
.LBB0_4:
	mov	r1, 0
	mov	r6, 0
	mov	r3, 0
	jz	r2, .LBB0_6
	jmp	.LBB0_5
.LBB0_5:
	inline execute store success score r1 vm_regs if score r2 vm_regs matches 65536..
	mov	r3, r1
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
	mul	r1, 16
	add	r1, r3
	add	r1, r5
	add	r1, r6
	add	r1, r4
	inline execute store success score r3 vm_regs unless score r2 vm_regs matches 0..
	mul	r3, 31
	add	r3, r1
	mov	r4, 31
	sub	r4, r3
	mov	r5, 52
	sub	r5, r3
	mov	r3, 905
	mov	r1, r5
	div	r1, 4
	rem	r1, 2
	mul	r1, 15
add	r1, 1
	mov	r6, r5
	div	r6, 2
	rem	r6, 2
	mul	r6, 3
add	r6, 1
	mul	r6, r1
	mov	r1, r5
	div	r1, 8
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mul	r1, r6
	mov	r7, r5
	div	r7, 16
	rem	r7, 2
	mul	r7, 65535
add	r7, 1
	mul	r7, r1
	mov	r6, r5
	rem	r6, 2
	mov	t0, 2
	sub	t0, r6
add	r6, 1
	mul	r6, r7
	mul	r6, r2
	mov	t1, 1073741824
	div	r2, 2
	div	t1, r7
	mov	r1, r2
	div	r1, 1073741824
	mul	r1, -2147483648
	sub	r2, r1
	mov	r1, 0
	sub	r1, r6
	div	r5, 32
	mul	r1, r5
	add	r1, r6
	div	r2, t1
	div	r2, t0
	sub	r6, r2
	mul	r6, r5
	add	r6, r2
	sub	r3, r4
	mov	r2, r6
	div	r2, 1048576
	rem	r2, 2
	mul	r2, 1048576
	add	r2, r2
	sub	r6, r2
add	r6, 1048576
.LBB0_6:
	div	r0, 1073741824
	div	r0, 2
	mul	r3, 1048576
	mul	r0, -2147483648
	mov	t0, r3
	add	t0, r0
	div	r3, 268435456
	rem	r3, 16
	mul	r3, 16
	div	r0, 268435456
	rem	r0, 16
	add	r0, r3
	inline execute store result storage std:vm bitand.idx int 1 run scoreboard players get r0 vm_regs
	inline function std:_internal/bit_and_nibble with storage std:vm bitand
	mov	r0, rax
	mul	r0, 268435456
	sub	t0, r0
	mov	t4, t0
	mov	t5, r6
	call	__mcasm_and_224
	mov	r0, rax
	add	t0, r6
	sub	t0, r0
	mov	rax, r1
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
