cabi 2
#include "_ll_std"

// -- Begin function __extendsfdf2
__extendsfdf2:                          // @__extendsfdf2
// %bb.0:
	mov	r4, r0
	div	r4, 8388608
	rem	r4, 512
	mov	r2, r0
	rem	r4, 256
	rem	r2, 8388608
	jz	r4, .LBB0_4
// %bb.1:
	jne	r4, 255, .LBB0_2
// %bb.3:
	mov	r1, r2
	mul	r1, 536870912
	div	r2, 8
	rem	r2, 536870912
	mov	r4, 2047
	jmp	.LBB0_7
.LBB0_4:
	jz	r2, .LBB0_5
// %bb.6:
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
	inline execute store success score r5 vm_regs unless score r2 vm_regs matches 0..
	mul	r5, 31
	add	r5, r1
	mov	r3, 31
	mov	r4, 52
	sub	r4, r5
	sub	r3, r5
	mov	r1, r4
	div	r1, 4
	rem	r1, 2
	mul	r1, 15
add	r1, 1
	mov	r5, r4
	div	r5, 2
	rem	r5, 2
	mul	r5, 3
add	r5, 1
	mul	r5, r1
	mov	r1, r4
	div	r1, 8
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mul	r1, r5
	mov	r5, r4
	div	r5, 16
	rem	r5, 2
	mul	r5, 65535
add	r5, 1
	mul	r5, r1
	mov	r1, r4
	rem	r1, 2
	mov	r6, 2
	sub	r6, r1
	mov	r7, r1
add	r7, 1
	mul	r7, r5
	mul	r7, r2
	mov	r1, 0
	sub	r1, r7
	div	r4, 32
	mul	r1, r4
	add	r1, r7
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
	mov	r4, 905
	mov	r2, r7
	div	r2, 1048576
	rem	r2, 2
	mul	r2, 1048576
	add	r2, r2
	sub	r7, r2
add	r7, 1048576
	sub	r4, r3
	mov	r2, r7
	jmp	.LBB0_7
.LBB0_2:
add	r4, 896
	mov	r1, r2
	mul	r1, 536870912
	div	r2, 8
	rem	r2, 536870912
	jmp	.LBB0_7
.LBB0_5:
	mov	r1, 0
	mov	r2, 0
	mov	r4, 0
.LBB0_7:
	div	r0, 1073741824
	div	r0, 2
	mul	r4, 1048576
	mul	r0, -2147483648
	mov	t0, r4
	add	t0, r0
	div	r4, 268435456
	rem	r4, 16
	mul	r4, 16
	div	r0, 268435456
	rem	r0, 16
	add	r0, r4
	inline execute store result storage std:vm bitand.idx int 1 run scoreboard players get r0 vm_regs
	inline function std:_internal/bit_and_nibble with storage std:vm bitand
	mov	r0, rax
	mul	r0, 268435456
	sub	t0, r0
	mov	t4, t0
	mov	t5, r2
	call	__mcasm_and_224
	mov	r0, rax
	add	t0, r2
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
