cabi 2
#include "_ll_std"

// -- Begin function __floatundidf
__floatundidf:                          // @__floatundidf
// %bb.0:
	inline execute store success score r2 vm_regs unless score r1 vm_regs matches 0
	inline execute store success score r3 vm_regs unless score r0 vm_regs matches 0
	add	r3, r2
	jz	r3, .LBB0_11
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
	inline execute store success score r4 vm_regs unless score r0 vm_regs matches 0..
	inline execute store success score r5 vm_regs if score r1 vm_regs matches 65536..
	mul	r4, 31
	mov	r3, r5
	mul	r3, 65535
add	r3, 1
	mov	r6, r1
	div	r6, r3
	inline execute store success score r7 vm_regs if score r6 vm_regs matches 256..
	add	r4, r2
	mov	r2, r7
	mul	r2, 255
add	r2, 1
	div	r6, r2
	inline execute store success score r2 vm_regs if score r6 vm_regs matches 16..
	mov	r3, 63
	mov	t0, r2
	mul	t0, 15
add	t0, 1
	div	r6, t0
	inline execute store success score t0 vm_regs if score r6 vm_regs matches 4..
	sub	r3, r4
	mov	r4, t0
	mul	r4, 3
add	r4, 1
	div	r6, r4
	inline execute store success score r4 vm_regs if score r6 vm_regs matches 2..
	mul	t0, 2
	mul	r2, 4
	mul	r7, 8
	mul	r5, 16
	add	r5, r7
	add	r5, r2
	add	r5, t0
	add	r5, r4
	inline execute store success score r2 vm_regs unless score r1 vm_regs matches 0..
	mul	r2, 31
	add	r2, r5
	mov	r4, 31
	sub	r4, r2
	inline execute unless score r1 vm_regs matches 0 run scoreboard players operation r3 vm_regs = r4 vm_regs
	mov	r4, r3
	rem	r4, 64
	add	r4, r4
	mov	r2, r3
	sub	r2, r4
add	r2, 63
	jg	r3, 10, .LBB0_9
// %bb.2:
	je	r3, 9, .LBB0_6
// %bb.3:
	jne	r3, 10, .LBB0_5
// %bb.4:
	mov	r4, r0
	div	r4, 1073741824
	div	r4, 2
	mul	r1, 2
	sub	r1, r4
	mul	r0, 2
	jmp	.LBB0_6
.LBB0_11:
	mov	rax, 0
	mov	t0, 0
	ret
.LBB0_9:
	mov	r4, r0
	div	r4, 2
add	r3, -11
	mov	r5, r4
	div	r5, 1073741824
	mul	r5, -2147483648
	sub	r4, r5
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
	div	r4, r5
	mov	t0, r3
	rem	t0, 2
	mov	r5, 2
	sub	r5, t0
	div	r4, r5
add	t0, 1
	mul	t0, r6
	mul	r1, t0
	add	r1, r4
	mul	t0, r0
	div	r3, 32
	mov	rax, 0
	sub	rax, t0
	mul	rax, r3
	add	rax, t0
	sub	t0, r1
	mul	t0, r3
	add	t0, r1
	jmp	.LBB0_10
.LBB0_5:
	mov	r5, 9
	sub	r5, r3
	mov	r4, r5
	div	r4, 4
	rem	r4, 2
	mul	r4, 15
add	r4, 1
	mov	r7, r5
	div	r7, 2
	rem	r7, 2
	mul	r7, 3
add	r7, 1
	mul	r7, r4
	mov	r6, r5
	div	r6, 8
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mul	r6, r7
	mov	r7, r1
	div	r7, r6
	rem	r5, 2
add	r5, 1
	div	r7, r5
	mov	t0, -2147483648
	div	t0, r6
	div	t0, r5
	mul	t0, -2
	mov	t1, r1
	div	t1, 1073741824
	div	t1, 2
	mov	r4, 0
	sub	r4, t1
	mul	r4, t0
	mov	t1, r3
add	t1, 55
	add	r4, r7
	mov	t3, r0
	mov	r7, r1
	mov	t2, r0
	mov	t4, t1
	div	t4, 4
	rem	t4, 2
	mul	t4, 15
add	t4, 1
	mov	t5, t1
	div	t5, 2
	rem	t5, 2
	mul	t5, 3
add	t5, 1
	mul	t5, t4
	mov	t4, t1
	div	t4, 8
	rem	t4, 2
	mul	t4, 255
add	t4, 1
	mul	t4, t5
	mov	t5, t1
	div	t5, 16
	rem	t5, 2
	mul	t5, 65535
add	t5, 1
	mul	t5, t4
	mov	t4, t1
	rem	t4, 2
	mov	t6, 2
	sub	t6, t4
add	t4, 1
	mul	t4, t5
	mul	r1, t4
	mul	t4, r0
	div	r0, r6
	div	r0, r5
	div	t3, 1073741824
	div	t3, 2
	sub	r7, t3
	mul	r7, t0
	mov	r5, 0
	div	t2, 2
	add	r7, r0
	mov	r0, t2
	div	r0, 1073741824
	mul	r0, -2147483648
	sub	t2, r0
	mov	r0, 1073741824
	div	r0, t5
	div	t2, r0
	div	t2, t6
	add	r1, t2
	div	t1, 32
	sub	r5, t4
	mul	r5, t1
	add	r5, t4
	sub	t4, r1
	mul	t4, t1
	add	t4, r1
	inline execute store success score r0 vm_regs unless score t4 vm_regs matches 0
	inline execute store success score r1 vm_regs unless score r5 vm_regs matches 0
	add	r1, r0
	inline execute store success score r1 vm_regs unless score r1 vm_regs matches 0
	mov	r0, r7
	add	r0, r1
	rem	r7, 16
	mul	r7, 16
	rem	r1, 16
	add	r1, r7
	inline execute store result storage std:vm bitand.idx int 1 run scoreboard players get r1 vm_regs
	inline function std:_internal/bit_and_nibble with storage std:vm bitand
	mov	r1, rax
	sub	r0, r1
	mov	r1, r4
.LBB0_6:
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
	inline execute store success score t0 vm_regs if score r4 vm_regs matches 0
	add	t0, r1
	mov	r0, t0
	div	r0, 8388608
	rem	r0, 2
	mul	r0, 8388608
	jnz	r0, .LBB0_8
// %bb.7:
	div	r4, 4
	rem	r4, 1073741824
	mov	rax, t0
	mul	rax, 1073741824
	add	rax, r4
	div	t0, 4
	rem	t0, 1073741824
	jmp	.LBB0_10
.LBB0_8:
	mov	r2, 64
	sub	r2, r3
	div	r4, 8
	rem	r4, 536870912
	mov	rax, t0
	mul	rax, 536870912
	add	rax, r4
	div	t0, 8
	rem	t0, 536870912
.LBB0_10:
	mul	r2, 1048576
	rem	t0, 1048576
	add	t0, r2
add	t0, 1072693248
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
