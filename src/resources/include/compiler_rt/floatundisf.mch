cabi 2
#include "_ll_std"

// -- Begin function __floatundisf
__floatundisf:                          // @__floatundisf
// %bb.0:
	inline execute store success score r2 vm_regs unless score r1 vm_regs matches 0
	inline execute store success score r3 vm_regs unless score r0 vm_regs matches 0
	add	r3, r2
	jz	r3, .LBB0_5
// %bb.1:
	inline execute store success score r2 vm_regs if score r0 vm_regs matches 65536..
	mov	r3, r2
	mul	r3, 65535
add	r3, 1
	mov	r4, r0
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
	mul	r2, 16
	add	r2, r3
	add	r2, r5
	add	r2, r6
	add	r2, r4
	inline execute store success score r3 vm_regs unless score r0 vm_regs matches 0..
	inline execute store success score r4 vm_regs if score r1 vm_regs matches 65536..
	mul	r3, 31
	mov	r5, r4
	mul	r5, 65535
add	r5, 1
	mov	r6, r1
	div	r6, r5
	inline execute store success score r5 vm_regs if score r6 vm_regs matches 256..
	add	r3, r2
	mov	r2, r5
	mul	r2, 255
add	r2, 1
	div	r6, r2
	inline execute store success score r7 vm_regs if score r6 vm_regs matches 16..
	mov	r2, 63
	mov	t0, r7
	mul	t0, 15
add	t0, 1
	div	r6, t0
	inline execute store success score t0 vm_regs if score r6 vm_regs matches 4..
	sub	r2, r3
	mov	r3, t0
	mul	r3, 3
add	r3, 1
	div	r6, r3
	inline execute store success score r3 vm_regs if score r6 vm_regs matches 2..
	mul	t0, 2
	mul	r7, 4
	mul	r5, 8
	mul	r4, 16
	add	r4, r5
	add	r4, r7
	add	r4, t0
	add	r4, r3
	inline execute store success score r3 vm_regs unless score r1 vm_regs matches 0..
	mul	r3, 31
	add	r3, r4
	mov	r4, 31
	sub	r4, r3
	inline execute unless score r1 vm_regs matches 0 run scoreboard players operation r2 vm_regs = r4 vm_regs
	mov	r4, r2
	rem	r4, 64
	add	r4, r4
	mov	r3, r2
	sub	r3, r4
add	r3, 63
	jg	r2, 39, .LBB0_6
// %bb.2:
	je	r2, 38, .LBB0_8
// %bb.3:
	jne	r2, 39, .LBB0_7
// %bb.4:
	mov	r4, r0
	div	r4, 1073741824
	div	r4, 2
	mul	r1, 2
	sub	r1, r4
	mul	r0, 2
	jmp	.LBB0_8
.LBB0_5:
	mov	rax, 0
	ret
.LBB0_6:
add	r2, -40
	mov	r1, r2
	div	r1, 4
	rem	r1, 2
	mul	r1, 15
add	r1, 1
	mov	r4, r2
	div	r4, 2
	rem	r4, 2
	mul	r4, 3
add	r4, 1
	mul	r4, r1
	mov	r1, r2
	div	r1, 8
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mul	r1, r4
	mov	r4, r2
	div	r4, 16
	rem	r4, 2
	mul	r4, 65535
add	r4, 1
	mul	r4, r1
	mov	r1, r2
	rem	r1, 2
add	r1, 1
	mul	r1, r4
	mul	r0, r1
	mov	r1, 0
	sub	r1, r0
	div	r2, 32
	mul	r2, r1
	add	r2, r0
	mov	rax, r2
	jmp	.LBB0_12
.LBB0_7:
	mov	r4, 38
	sub	r4, r2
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
	mov	t2, r1
	div	t2, r6
	mov	r7, r4
	rem	r7, 2
add	r7, 1
	div	t2, r7
	mov	t0, -2147483648
	div	t0, r6
	div	t0, r7
	mul	t0, -2
	mov	t1, r1
	div	t1, 1073741824
	div	t1, 2
	mov	r5, 0
	sub	r5, t1
	mul	r5, t0
	mov	t1, r2
add	t1, 26
	add	r5, t2
	mov	t4, r0
	mov	t3, r1
	mov	t2, r0
	mov	t5, t1
	div	t5, 4
	rem	t5, 2
	mul	t5, 15
add	t5, 1
	mov	t6, t1
	div	t6, 2
	rem	t6, 2
	mul	t6, 3
add	t6, 1
	mul	t6, t5
	mov	t5, t1
	div	t5, 8
	rem	t5, 2
	mul	t5, 255
add	t5, 1
	mul	t5, t6
	mov	t6, t1
	div	t6, 16
	rem	t6, 2
	mul	t6, 65535
add	t6, 1
	mul	t6, t5
	mov	t5, t1
	rem	t5, 2
	mov	t7, 2
	sub	t7, t5
add	t5, 1
	mul	t5, t6
	mul	r1, t5
	mul	t5, r0
	div	r0, r6
	div	r0, r7
	div	t4, 1073741824
	div	t4, 2
	sub	t3, t4
	mul	t3, t0
	add	t3, r0
	mov	r6, 0
	sub	r6, r5
	div	r4, 32
	mul	r6, r4
	add	r6, r5
	sub	r5, t3
	mul	r5, r4
	mov	r0, 0
	div	t2, 2
	add	r5, t3
	mov	r4, t2
	div	r4, 1073741824
	mul	r4, -2147483648
	sub	t2, r4
	mov	r4, 1073741824
	div	r4, t6
	div	t2, r4
	div	t2, t7
	add	r1, t2
	div	t1, 32
	sub	r0, t5
	mul	r0, t1
	add	r0, t5
	sub	t5, r1
	mul	t5, t1
	add	t5, r1
	inline execute store success score r1 vm_regs unless score t5 vm_regs matches 0
	inline execute store success score r0 vm_regs unless score r0 vm_regs matches 0
	add	r0, r1
	inline execute store success score r1 vm_regs unless score r0 vm_regs matches 0
	mov	r0, r5
	add	r0, r1
	rem	r5, 16
	mul	r5, 16
	rem	r1, 16
	add	r1, r5
	inline execute store result storage std:vm bitand.idx int 1 run scoreboard players get r1 vm_regs
	inline function std:_internal/bit_and_nibble with storage std:vm bitand
	mov	r1, rax
	sub	r0, r1
	mov	r1, r6
.LBB0_8:
	mov	r4, r0
	div	r4, 4
	rem	r4, 2
	mov	t4, r0
	mov	t5, r4
	call	__mcasm_and_255
	mov	r5, rax
	add	r4, r0
	sub	r4, r5
add	r4, 1
	inline execute store success score rax vm_regs if score r4 vm_regs matches 0
	mov	r0, r4
	div	r0, 67108864
	rem	r0, 2
	mul	r0, 67108864
	add	rax, r1
	jnz	r0, .LBB0_10
// %bb.9:
	div	r4, 4
	rem	r4, 1073741824
	mul	rax, 1073741824
	jmp	.LBB0_11
.LBB0_10:
	mov	r3, 64
	sub	r3, r2
	div	r4, 8
	rem	r4, 536870912
	mul	rax, 536870912
.LBB0_11:
	add	rax, r4
.LBB0_12:
	mul	r3, 8388608
	rem	rax, 8388608
	add	rax, r3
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
