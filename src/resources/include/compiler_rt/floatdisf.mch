cabi 2
#include "_ll_std"

// -- Begin function __floatdisf
__floatdisf:                            // @__floatdisf
// %bb.0:
	inline execute store success score r2 vm_regs unless score r1 vm_regs matches 0
	inline execute store success score r5 vm_regs unless score r0 vm_regs matches 0
	add	r2, r5
	jz	r2, .LBB0_5
// %bb.1:
	mov	r2, r1
	div	r2, 1073741824
	div	r2, 2
	mov	r3, 0
	sub	r3, r0
	inline execute if score r1 vm_regs matches 0.. run scoreboard players operation r3 vm_regs = r0 vm_regs
	inline execute store success score r0 vm_regs if score r3 vm_regs matches 65536..
	add	r5, r1
	mov	r4, r0
	mul	r4, 65535
add	r4, 1
	mov	r6, r3
	div	r6, r4
	inline execute store success score r7 vm_regs if score r6 vm_regs matches 256..
	mov	r4, 0
	mov	t0, r7
	mul	t0, 255
add	t0, 1
	div	r6, t0
	inline execute store success score t0 vm_regs if score r6 vm_regs matches 16..
	sub	r4, r5
	mov	r5, t0
	mul	r5, 15
add	r5, 1
	div	r6, r5
	inline execute store success score r5 vm_regs if score r6 vm_regs matches 4..
	inline execute if score r1 vm_regs matches 0.. run scoreboard players operation r4 vm_regs = r1 vm_regs
	mov	r1, r5
	mul	r1, 3
add	r1, 1
	div	r6, r1
	inline execute store success score r1 vm_regs if score r6 vm_regs matches 2..
	mul	r5, 2
	mul	t0, 4
	mul	r7, 8
	mul	r0, 16
	add	r0, r7
	add	r0, t0
	add	r0, r5
	add	r0, r1
	inline execute store success score r1 vm_regs unless score r3 vm_regs matches 0..
	inline execute store success score r5 vm_regs if score r4 vm_regs matches 65536..
	mul	r1, 31
	mov	r6, r5
	mul	r6, 65535
add	r6, 1
	mov	r7, r4
	div	r7, r6
	inline execute store success score r6 vm_regs if score r7 vm_regs matches 256..
	add	r1, r0
	mov	r0, r6
	mul	r0, 255
add	r0, 1
	div	r7, r0
	inline execute store success score t0 vm_regs if score r7 vm_regs matches 16..
	mov	r0, 63
	mov	t1, t0
	mul	t1, 15
add	t1, 1
	div	r7, t1
	inline execute store success score t1 vm_regs if score r7 vm_regs matches 4..
	sub	r0, r1
	mov	r1, t1
	mul	r1, 3
add	r1, 1
	div	r7, r1
	inline execute store success score r1 vm_regs if score r7 vm_regs matches 2..
	mul	t1, 2
	mul	t0, 4
	mul	r6, 8
	mul	r5, 16
	add	r5, r6
	add	r5, t0
	add	r5, t1
	add	r5, r1
	inline execute store success score r1 vm_regs unless score r4 vm_regs matches 0..
	mul	r1, 31
	add	r1, r5
	mov	r5, 31
	sub	r5, r1
	inline execute unless score r4 vm_regs matches 0 run scoreboard players operation r0 vm_regs = r5 vm_regs
	mov	r5, 0
	mov	r6, r0
	rem	r6, 64
	add	r6, r6
	mov	r1, r0
	sub	r1, r6
add	r1, 63
	jg	r0, 39, .LBB0_6
// %bb.2:
	je	r0, 38, .LBB0_8
// %bb.3:
	jne	r0, 39, .LBB0_7
// %bb.4:
	mov	r5, r3
	div	r5, 1073741824
	div	r5, 2
	mul	r4, 2
	sub	r4, r5
	mul	r3, 2
	jmp	.LBB0_8
.LBB0_5:
	mov	rax, 0
	ret
.LBB0_6:
add	r0, -40
	mov	r4, r0
	div	r4, 4
	rem	r4, 2
	mul	r4, 15
add	r4, 1
	mov	r6, r0
	div	r6, 2
	rem	r6, 2
	mul	r6, 3
add	r6, 1
	mul	r6, r4
	mov	r4, r0
	div	r4, 8
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mul	r4, r6
	mov	r6, r0
	div	r6, 16
	rem	r6, 2
	mul	r6, 65535
add	r6, 1
	mul	r6, r4
	mov	r4, r0
	rem	r4, 2
add	r4, 1
	mul	r4, r6
	mul	r3, r4
	sub	r5, r3
	div	r0, 32
	mul	r0, r5
	add	r0, r3
	mov	rax, r0
	jmp	.LBB0_12
.LBB0_7:
	mov	r5, 38
	sub	r5, r0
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
	mov	t3, r4
	div	t3, r7
	mov	t0, r5
	rem	t0, 2
add	t0, 1
	div	t3, t0
	mov	t1, -2147483648
	div	t1, r7
	div	t1, t0
	mul	t1, -2
	mov	t2, r4
	div	t2, 1073741824
	div	t2, 2
	mov	r6, 0
	sub	r6, t2
	mul	r6, t1
	mov	t2, r0
add	t2, 26
	add	r6, t3
	mov	t5, r3
	mov	t4, r4
	mov	t3, r3
	mov	t6, t2
	div	t6, 4
	rem	t6, 2
	mul	t6, 15
add	t6, 1
	mov	t7, t2
	div	t7, 2
	rem	t7, 2
	mul	t7, 3
add	t7, 1
	mul	t7, t6
	mov	t6, t2
	div	t6, 8
	rem	t6, 2
	mul	t6, 255
add	t6, 1
	mul	t6, t7
	mov	t7, t2
	div	t7, 16
	rem	t7, 2
	mul	t7, 65535
add	t7, 1
	mul	t7, t6
	mov	t6, t2
	rem	t6, 2
	mov	rax, 2
	sub	rax, t6
add	t6, 1
	mul	t6, t7
	mul	r4, t6
	mul	t6, r3
	div	r3, r7
	div	r3, t0
	div	t5, 1073741824
	div	t5, 2
	sub	t4, t5
	mul	t4, t1
	add	t4, r3
	mov	r7, 0
	sub	r7, r6
	div	r5, 32
	mul	r7, r5
	add	r7, r6
	sub	r6, t4
	mul	r6, r5
	mov	r3, 0
	div	t3, 2
	add	r6, t4
	mov	r5, t3
	div	r5, 1073741824
	mul	r5, -2147483648
	sub	t3, r5
	mov	r5, 1073741824
	div	r5, t7
	div	t3, r5
	div	t3, rax
	add	r4, t3
	div	t2, 32
	sub	r3, t6
	mul	r3, t2
	add	r3, t6
	sub	t6, r4
	mul	t6, t2
	add	t6, r4
	inline execute store success score r4 vm_regs unless score t6 vm_regs matches 0
	inline execute store success score r3 vm_regs unless score r3 vm_regs matches 0
	add	r3, r4
	inline execute store success score r4 vm_regs unless score r3 vm_regs matches 0
	mov	r3, r6
	add	r3, r4
	rem	r6, 16
	mul	r6, 16
	rem	r4, 16
	add	r4, r6
	inline execute store result storage std:vm bitand.idx int 1 run scoreboard players get r4 vm_regs
	inline function std:_internal/bit_and_nibble with storage std:vm bitand
	mov	r4, rax
	sub	r3, r4
	mov	r4, r7
.LBB0_8:
	mov	r5, r3
	div	r5, 4
	rem	r5, 2
	mov	t4, r3
	mov	t5, r5
	call	__mcasm_and_255
	mov	r6, rax
	add	r5, r3
	sub	r5, r6
add	r5, 1
	inline execute store success score rax vm_regs if score r5 vm_regs matches 0
	mov	r3, r5
	div	r3, 67108864
	rem	r3, 2
	mul	r3, 67108864
	add	rax, r4
	jnz	r3, .LBB0_10
// %bb.9:
	div	r5, 4
	rem	r5, 1073741824
	mul	rax, 1073741824
	jmp	.LBB0_11
.LBB0_10:
	mov	r1, 64
	sub	r1, r0
	div	r5, 8
	rem	r5, 536870912
	mul	rax, 536870912
.LBB0_11:
	add	rax, r5
.LBB0_12:
	div	r2, 1073741824
	div	r2, 2
	mul	r2, -2147483648
	mul	r1, 8388608
	add	r1, r2
	rem	rax, 8388608
	add	rax, r1
add	rax, 1065353216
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
