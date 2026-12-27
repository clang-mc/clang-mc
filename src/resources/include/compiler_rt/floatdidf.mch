cabi 2
#include "_ll_std"

// -- Begin function __floatdidf
__floatdidf:                            // @__floatdidf
// %bb.0:
	inline execute store success score r2 vm_regs unless score r1 vm_regs matches 0
	inline execute store success score r5 vm_regs unless score r0 vm_regs matches 0
	add	r2, r5
	jz	r2, .LBB0_11
// %bb.1:
	mov	r2, r1
	div	r2, 1073741824
	div	r2, 2
	mov	r4, 0
	sub	r4, r0
	inline execute if score r1 vm_regs matches 0.. run scoreboard players operation r4 vm_regs = r0 vm_regs
	inline execute store success score r0 vm_regs if score r4 vm_regs matches 65536..
	add	r5, r1
	mov	r3, r0
	mul	r3, 65535
add	r3, 1
	mov	r6, r4
	div	r6, r3
	inline execute store success score r7 vm_regs if score r6 vm_regs matches 256..
	mov	r3, 0
	mov	t0, r7
	mul	t0, 255
add	t0, 1
	div	r6, t0
	inline execute store success score t0 vm_regs if score r6 vm_regs matches 16..
	sub	r3, r5
	mov	r5, t0
	mul	r5, 15
add	r5, 1
	div	r6, r5
	inline execute store success score r5 vm_regs if score r6 vm_regs matches 4..
	inline execute if score r1 vm_regs matches 0.. run scoreboard players operation r3 vm_regs = r1 vm_regs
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
	inline execute store success score r1 vm_regs unless score r4 vm_regs matches 0..
	inline execute store success score r6 vm_regs if score r3 vm_regs matches 65536..
	mul	r1, 31
	mov	r5, r6
	mul	r5, 65535
add	r5, 1
	mov	r7, r3
	div	r7, r5
	inline execute store success score t0 vm_regs if score r7 vm_regs matches 256..
	add	r1, r0
	mov	r0, t0
	mul	r0, 255
add	r0, 1
	div	r7, r0
	inline execute store success score r0 vm_regs if score r7 vm_regs matches 16..
	mov	r5, 63
	mov	t1, r0
	mul	t1, 15
add	t1, 1
	div	r7, t1
	inline execute store success score t1 vm_regs if score r7 vm_regs matches 4..
	sub	r5, r1
	mov	r1, t1
	mul	r1, 3
add	r1, 1
	div	r7, r1
	inline execute store success score r1 vm_regs if score r7 vm_regs matches 2..
	mul	t1, 2
	mul	r0, 4
	mul	t0, 8
	mul	r6, 16
	add	r6, t0
	add	r6, r0
	add	r6, t1
	add	r6, r1
	inline execute store success score r0 vm_regs unless score r3 vm_regs matches 0..
	mul	r0, 31
	add	r0, r6
	mov	r1, 31
	sub	r1, r0
	inline execute unless score r3 vm_regs matches 0 run scoreboard players operation r5 vm_regs = r1 vm_regs
	mov	r0, 0
	mov	r6, r5
	rem	r6, 64
	add	r6, r6
	mov	r1, r5
	sub	r1, r6
add	r1, 63
	jg	r5, 10, .LBB0_9
// %bb.2:
	je	r5, 9, .LBB0_6
// %bb.3:
	jne	r5, 10, .LBB0_5
// %bb.4:
	mov	r0, r4
	div	r0, 1073741824
	div	r0, 2
	mul	r3, 2
	sub	r3, r0
	mul	r4, 2
	jmp	.LBB0_6
.LBB0_11:
	mov	rax, 0
	mov	t0, 0
	ret
.LBB0_9:
	mov	r6, r4
	div	r6, 2
add	r5, -11
	mov	r7, r6
	div	r7, 1073741824
	mul	r7, -2147483648
	sub	r6, r7
	mov	r7, r5
	div	r7, 4
	rem	r7, 2
	mul	r7, 15
add	r7, 1
	mov	t0, r5
	div	t0, 2
	rem	t0, 2
	mul	t0, 3
add	t0, 1
	mul	t0, r7
	mov	r7, r5
	div	r7, 8
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mul	r7, t0
	mov	t0, r5
	div	t0, 16
	rem	t0, 2
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	mov	r7, 1073741824
	div	r7, t0
	div	r6, r7
	mov	r7, r5
	rem	r7, 2
	mov	t1, 2
	sub	t1, r7
	div	r6, t1
add	r7, 1
	mul	r7, t0
	mul	r3, r7
	add	r3, r6
	mul	r7, r4
	div	r5, 32
	sub	r0, r7
	mul	r0, r5
	add	r0, r7
	mov	t0, r7
	sub	t0, r3
	mul	t0, r5
	add	t0, r3
	jmp	.LBB0_10
.LBB0_5:
	mov	r6, 9
	sub	r6, r5
	mov	r0, r6
	div	r0, 4
	rem	r0, 2
	mul	r0, 15
add	r0, 1
	mov	t0, r6
	div	t0, 2
	rem	t0, 2
	mul	t0, 3
add	t0, 1
	mul	t0, r0
	mov	r7, r6
	div	r7, 8
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mul	r7, t0
	mov	t0, r3
	div	t0, r7
	rem	r6, 2
add	r6, 1
	div	t0, r6
	mov	t1, -2147483648
	div	t1, r7
	div	t1, r6
	mul	t1, -2
	mov	t2, r3
	div	t2, 1073741824
	div	t2, 2
	mov	r0, 0
	sub	r0, t2
	mul	r0, t1
	mov	t2, r5
add	t2, 55
	add	r0, t0
	mov	t4, r4
	mov	t0, r3
	mov	t3, r4
	mov	t5, t2
	div	t5, 4
	rem	t5, 2
	mul	t5, 15
add	t5, 1
	mov	t6, t2
	div	t6, 2
	rem	t6, 2
	mul	t6, 3
add	t6, 1
	mul	t6, t5
	mov	t5, t2
	div	t5, 8
	rem	t5, 2
	mul	t5, 255
add	t5, 1
	mul	t5, t6
	mov	t6, t2
	div	t6, 16
	rem	t6, 2
	mul	t6, 65535
add	t6, 1
	mul	t6, t5
	mov	t5, t2
	rem	t5, 2
	mov	t7, 2
	sub	t7, t5
add	t5, 1
	mul	t5, t6
	mul	r3, t5
	mul	t5, r4
	div	r4, r7
	div	r4, r6
	div	t4, 1073741824
	div	t4, 2
	sub	t0, t4
	mul	t0, t1
	mov	r6, 0
	div	t3, 2
	add	t0, r4
	mov	r4, t3
	div	r4, 1073741824
	mul	r4, -2147483648
	sub	t3, r4
	mov	r4, 1073741824
	div	r4, t6
	div	t3, r4
	div	t3, t7
	add	r3, t3
	div	t2, 32
	sub	r6, t5
	mul	r6, t2
	add	r6, t5
	sub	t5, r3
	mul	t5, t2
	add	t5, r3
	inline execute store success score r3 vm_regs unless score t5 vm_regs matches 0
	inline execute store success score r4 vm_regs unless score r6 vm_regs matches 0
	add	r4, r3
	inline execute store success score r3 vm_regs unless score r4 vm_regs matches 0
	mov	r4, t0
	add	r4, r3
	rem	t0, 16
	mul	t0, 16
	rem	r3, 16
	add	r3, t0
	inline execute store result storage std:vm bitand.idx int 1 run scoreboard players get r3 vm_regs
	inline function std:_internal/bit_and_nibble with storage std:vm bitand
	mov	r3, rax
	sub	r4, r3
	mov	r3, r0
.LBB0_6:
	mov	r6, r4
	div	r6, 4
	rem	r6, 2
	mov	t4, r4
	mov	t5, r6
	call	__mcasm_and_255
	mov	r0, rax
	add	r6, r4
	sub	r6, r0
add	r6, 1
	inline execute store success score t0 vm_regs if score r6 vm_regs matches 0
	add	t0, r3
	mov	r0, t0
	div	r0, 8388608
	rem	r0, 2
	mul	r0, 8388608
	jnz	r0, .LBB0_8
// %bb.7:
	div	r6, 4
	rem	r6, 1073741824
	mov	r0, t0
	mul	r0, 1073741824
	add	r0, r6
	div	t0, 4
	jmp	.LBB0_10
.LBB0_8:
	mov	r1, 64
	sub	r1, r5
	div	r6, 8
	rem	r6, 536870912
	mov	r0, t0
	mul	r0, 536870912
	add	r0, r6
	div	t0, 8
.LBB0_10:
	div	r2, 1073741824
	div	r2, 2
	mul	r1, 1048576
add	r1, 1072693248
	mul	r2, -2147483648
	mov	r3, r1
	add	r3, r2
	div	r1, 268435456
	rem	r1, 16
	mul	r1, 16
	div	r2, 268435456
	rem	r2, 16
	add	r2, r1
	inline execute store result storage std:vm bitand.idx int 1 run scoreboard players get r2 vm_regs
	inline function std:_internal/bit_and_nibble with storage std:vm bitand
	mov	r1, rax
	mul	r1, 268435456
	sub	r3, r1
	rem	t0, 1048576
	add	t0, r3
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
