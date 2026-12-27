cabi 2
#include "_ll_std"

// -- Begin function __adddf3
__adddf3:                               // @__adddf3
// %bb.0:
	mov	r5, r1
	div	r5, 1073741824
	div	r5, 2
	mul	r5, -2147483648
	mov	r4, r1
	sub	r4, r5
	mov	r7, r3
	div	r7, 1073741824
	div	r7, 2
	mul	r7, -2147483648
	mov	r5, r3
	mov	r6, r4
add	r6, 1048576
	inline execute store success score t0 vm_regs unless score r6 vm_regs matches 1048576..
	inline execute store success score r6 vm_regs if score r0 vm_regs matches 0
	inline execute if score r4 vm_regs matches 0 run scoreboard players operation t0 vm_regs = r6 vm_regs
	sub	r5, r7
	jnz	t0, .LBB0_2
// %bb.1:
	mov	r7, r5
add	r7, -2146435072
	inline execute store success score t0 vm_regs unless score r2 vm_regs matches 0
	mov	t1, r7
add	t1, -2147483648
	inline execute store success score t1 vm_regs unless score t1 vm_regs matches ..1048576
	inline execute if score r7 vm_regs matches -2146435072 run scoreboard players operation t1 vm_regs = t0 vm_regs
	jz	t1, .LBB0_2
.LBB0_14:
	mov	r6, r0
add	r6, -2147483648
	mov	r7, r2
add	r7, -2147483648
	inline execute store success score r7 vm_regs if score r7 vm_regs > r6 vm_regs
	mov	r6, r4
add	r6, -2147483648
	mov	t0, r5
add	t0, -2147483648
	inline execute store success score r6 vm_regs if score t0 vm_regs > r6 vm_regs
	inline execute if score r5 vm_regs = r4 vm_regs run scoreboard players operation r6 vm_regs = r7 vm_regs
	mov	r7, r0
	mov	t0, r1
	jnz	r6, .LBB0_16
// %bb.15:
	mov	r7, r2
	mov	t0, r3
.LBB0_16:
	rem	r6, 2
	mov	r4, r3
	jnz	r6, .LBB0_18
// %bb.17:
	mov	r2, r0
	mov	r4, r1
.LBB0_18:
	mov	r5, r4
	div	r5, 1048576
	rem	r5, 2048
	mov	t1, t0
	div	t1, 1048576
	rem	t1, 2048
	mov	r0, r4
	rem	r0, 1048576
	jz	r5, .LBB0_20
// %bb.19:
	mov	r6, r2
	rem	t0, 1048576
	jnz	t1, .LBB0_23
.LBB0_22:
	inline execute store success score r2 vm_regs if score r7 vm_regs matches 65536..
	mov	t1, r2
	mul	t1, 65535
add	t1, 1
	mov	t2, r7
	div	t2, t1
	inline execute store success score t1 vm_regs if score t2 vm_regs matches 256..
	mov	t3, t1
	mul	t3, 255
add	t3, 1
	div	t2, t3
	inline execute store success score t3 vm_regs if score t2 vm_regs matches 16..
	mov	t4, t3
	mul	t4, 15
add	t4, 1
	div	t2, t4
	inline execute store success score t4 vm_regs if score t2 vm_regs matches 4..
	mov	t5, t4
	mul	t5, 3
add	t5, 1
	div	t2, t5
	inline execute store success score t2 vm_regs if score t2 vm_regs matches 2..
	mul	t4, 2
	mul	t3, 4
	mul	t1, 8
	mul	r2, 16
	add	r2, t1
	add	r2, t3
	add	r2, t4
	add	r2, t2
	inline execute store success score t1 vm_regs unless score r7 vm_regs matches 0..
	inline execute store success score t3 vm_regs if score t0 vm_regs matches 65536..
	mul	t1, 31
	mov	t2, t3
	mul	t2, 65535
add	t2, 1
	mov	t4, t0
	div	t4, t2
	inline execute store success score t5 vm_regs if score t4 vm_regs matches 256..
	add	t1, r2
	mov	r2, t5
	mul	r2, 255
add	r2, 1
	div	t4, r2
	inline execute store success score r2 vm_regs if score t4 vm_regs matches 16..
	mov	t2, 63
	mov	t6, r2
	mul	t6, 15
add	t6, 1
	div	t4, t6
	inline execute store success score t6 vm_regs if score t4 vm_regs matches 4..
	sub	t2, t1
	mov	t1, t6
	mul	t1, 3
add	t1, 1
	div	t4, t1
	inline execute store success score t1 vm_regs if score t4 vm_regs matches 2..
	mul	t6, 2
	mul	r2, 4
	mul	t5, 8
	mul	t3, 16
	add	t3, t5
	add	t3, r2
	add	t3, t6
	add	t3, t1
	inline execute store success score r2 vm_regs unless score t0 vm_regs matches 0..
	mul	r2, 31
	add	r2, t3
	mov	t1, 31
	sub	t1, r2
	inline execute unless score t0 vm_regs matches 0 run scoreboard players operation t2 vm_regs = t1 vm_regs
	mov	r2, t2
add	r2, -11
	mov	t1, 12
	sub	t1, t2
	mov	t2, r2
	div	t2, 4
	rem	t2, 2
	mul	t2, 15
add	t2, 1
	mov	t3, r2
	div	t3, 2
	rem	t3, 2
	mul	t3, 3
add	t3, 1
	mul	t3, t2
	mov	t2, r2
	div	t2, 8
	rem	t2, 2
	mul	t2, 255
add	t2, 1
	mul	t2, t3
	mov	t3, r2
	div	t3, 16
	rem	t3, 2
	mul	t3, 65535
add	t3, 1
	mul	t3, t2
	mov	t2, r2
	rem	t2, 2
	mov	t4, 2
	sub	t4, t2
add	t2, 1
	mul	t2, t3
	mul	t0, t2
	mov	t5, 1073741824
	mul	t2, r7
	div	r7, 2
	div	t5, t3
	mov	t3, r7
	div	t3, 1073741824
	mul	t3, -2147483648
	sub	r7, t3
	div	r7, t5
	div	r7, t4
	add	r7, t0
	mov	t0, t2
	sub	t0, r7
	div	r2, 32
	mul	t0, r2
	add	t0, r7
	mov	r7, 0
	sub	r7, t2
	mul	r7, r2
	add	r7, t2
.LBB0_23:
	div	r4, 1073741824
	div	r4, 2
	mov	r2, r3
	add	r2, r1
	mov	t4, r3
	mov	t5, r1
	call	__mcasm_and_255
	mov	r1, rax
	add	r1, r1
	mov	r3, r6
	div	r3, 536870912
	rem	r3, 8
	mul	r0, 8
	add	r0, r3
	sub	r2, r1
	mov	r1, r0
	div	r1, 8388608
	rem	r1, 2
	mul	r1, 8388608
	sub	r0, r1
	mov	r1, r7
	div	r1, 536870912
	rem	r1, 8
	mul	t0, 8
	add	t0, r1
	mul	r7, 8
	mov	r1, t0
	div	r1, 8388608
	rem	r1, 2
	mul	r1, 8388608
	sub	t0, r1
add	t0, 8388608
	je	r5, t1, .LBB0_27
// %bb.24:
	mov	r1, r5
	sub	r1, t1
	mov	r3, r1
add	r3, -2147483648
	jg	r3, -2147483585, .LBB0_25
// %bb.26:
	mov	r3, 64
	sub	r3, r1
	mov	t1, r3
	div	t1, 4
	rem	t1, 2
	mul	t1, 15
add	t1, 1
	mov	t2, r3
	div	t2, 2
	rem	t2, 2
	mul	t2, 3
add	t2, 1
	mul	t2, t1
	mov	t1, r3
	div	t1, 8
	rem	t1, 2
	mul	t1, 255
add	t1, 1
	mul	t1, t2
	mov	t2, r3
	div	t2, 16
	rem	t2, 2
	mul	t2, 65535
add	t2, 1
	mul	t2, t1
	mov	t1, r3
	rem	t1, 2
	mov	t3, 2
	sub	t3, t1
add	t1, 1
	mul	t1, t2
	mov	t4, t0
	mul	t4, t1
	mov	t5, 1073741824
	mov	t6, r7
	div	t6, 2
	div	t5, t2
	mov	t2, t6
	div	t2, 1073741824
	mul	t2, -2147483648
	sub	t6, t2
	div	t6, t5
	div	t6, t3
	add	t6, t4
	mul	t1, r7
	div	r3, 32
	mov	t2, 0
	sub	t2, t1
	mul	t2, r3
	add	t2, t1
	sub	t1, t6
	mul	t1, r3
	add	t1, t6
	mov	r3, 0
	inline execute store success score t3 vm_regs unless score t1 vm_regs matches 0
	inline execute store success score t1 vm_regs unless score t2 vm_regs matches 0
	add	t1, t3
	mov	t2, t0
	div	t2, 1073741824
	div	t2, 2
	mov	t3, 0
	sub	t3, t2
	mov	t2, r1
	div	t2, 4
	rem	t2, 2
	mul	t2, 15
add	t2, 1
	mov	t4, r1
	div	t4, 2
	rem	t4, 2
	mul	t4, 3
add	t4, 1
	mul	t4, t2
	mov	t2, r1
	div	t2, 8
	rem	t2, 2
	mul	t2, 255
add	t2, 1
	mul	t2, t4
	mov	t4, r1
	div	t4, 16
	rem	t4, 2
	mul	t4, 65535
add	t4, 1
	mul	t4, t2
	mov	t2, -2147483648
	div	t2, t4
	mov	t5, r1
	rem	t5, 2
add	t5, 1
	div	t2, t5
	mul	t2, -2
	mul	t3, t2
	mov	t6, t0
	div	t6, t4
	div	t6, t5
	add	t6, t3
	sub	r3, t6
	div	r1, 32
	mul	r3, r1
	add	r3, t6
	mov	t3, r7
	div	t3, 1073741824
	div	t3, 2
	sub	t0, t3
	mul	t0, t2
	div	r7, t4
	div	r7, t5
	add	r7, t0
	sub	t6, r7
	mul	t6, r1
	add	t6, r7
	inline execute store success score r1 vm_regs unless score t1 vm_regs matches 0
	mov	r7, t6
	add	r7, r1
	rem	r1, 16
	rem	t6, 16
	mul	t6, 16
	add	t6, r1
	inline execute store result storage std:vm bitand.idx int 1 run scoreboard players get t6 vm_regs
	inline function std:_internal/bit_and_nibble with storage std:vm bitand
	mov	r1, rax
	sub	r7, r1
	mov	t0, r3
.LBB0_27:
	mul	r4, -2147483648
	mul	r6, 8
add	r0, 8388608
	jle	r2, -1, .LBB0_28
.LBB0_38:
	add	r6, r7
	add	t0, r0
	mov	r0, r6
add	r0, -2147483648
	mov	r1, r7
add	r1, -2147483648
	inline execute store success score r0 vm_regs if score r0 vm_regs < r1 vm_regs
	add	r0, t0
	mov	r1, r0
	div	r1, 16777216
	rem	r1, 2
	mul	r1, 16777216
	jz	r1, .LBB0_40
// %bb.39:
	mov	r1, r0
	div	r1, 2
	mov	r2, r1
	div	r2, 1073741824
	mul	r2, -2147483648
	div	r6, 2
	sub	r1, r2
	mov	r2, r6
	div	r2, 1073741824
	mul	r2, -2147483648
	sub	r6, r2
	mul	r0, -2147483648
	add	r0, r6
	rem	r7, 2
	mov	r6, r0
	add	r6, r7
	rem	r0, 16
	mul	r0, 16
	rem	r7, 16
	add	r7, r0
	inline execute store result storage std:vm bitand.idx int 1 run scoreboard players get r7 vm_regs
	inline function std:_internal/bit_and_nibble with storage std:vm bitand
	mov	r0, rax
	sub	r6, r0
add	r5, 1
	mov	r0, r1
	jmp	.LBB0_40
.LBB0_2:
	inline execute store success score r7 vm_regs unless score r4 vm_regs matches 2146435072..
	inline execute if score r4 vm_regs matches 2146435072 run scoreboard players operation r7 vm_regs = r6 vm_regs
	jnz	r7, .LBB0_4
// %bb.3:
	mov	r2, r1
	div	r2, 524288
	rem	r2, 2
	mul	r2, 524288
	sub	r1, r2
add	r1, 524288
.LBB0_13:
	mov	r2, r0
	mov	r3, r1
.LBB0_50:
	mov	rax, r2
	mov	t0, r3
	ret
.LBB0_4:
	inline execute store success score r6 vm_regs if score r2 vm_regs matches 0
	inline execute store success score r7 vm_regs unless score r5 vm_regs matches 2146435072..
	inline execute if score r5 vm_regs matches 2146435072 run scoreboard players operation r7 vm_regs = r6 vm_regs
	jnz	r7, .LBB0_6
// %bb.5:
	mov	r0, r3
	div	r0, 524288
	rem	r0, 2
	mul	r0, 524288
	sub	r3, r0
add	r3, 524288
	mov	rax, r2
	mov	t0, r3
	ret
.LBB0_20:
	inline execute store success score r5 vm_regs if score r2 vm_regs matches 65536..
	mov	r6, r5
	mul	r6, 65535
add	r6, 1
	mov	t2, r2
	div	t2, r6
	inline execute store success score r6 vm_regs if score t2 vm_regs matches 256..
	mov	t3, r6
	mul	t3, 255
add	t3, 1
	div	t2, t3
	inline execute store success score t3 vm_regs if score t2 vm_regs matches 16..
	mov	t4, t3
	mul	t4, 15
add	t4, 1
	div	t2, t4
	inline execute store success score t4 vm_regs if score t2 vm_regs matches 4..
	mov	t5, t4
	mul	t5, 3
add	t5, 1
	div	t2, t5
	inline execute store success score t2 vm_regs if score t2 vm_regs matches 2..
	mul	t4, 2
	mul	t3, 4
	mul	r6, 8
	mul	r5, 16
	add	r5, r6
	add	r5, t3
	add	r5, t4
	add	r5, t2
	inline execute store success score t2 vm_regs unless score r2 vm_regs matches 0..
	inline execute store success score t3 vm_regs if score r0 vm_regs matches 65536..
	mul	t2, 31
	mov	r6, t3
	mul	r6, 65535
add	r6, 1
	mov	t4, r0
	div	t4, r6
	inline execute store success score t5 vm_regs if score t4 vm_regs matches 256..
	add	t2, r5
	mov	r5, t5
	mul	r5, 255
add	r5, 1
	div	t4, r5
	inline execute store success score r5 vm_regs if score t4 vm_regs matches 16..
	mov	r6, 63
	mov	t6, r5
	mul	t6, 15
add	t6, 1
	div	t4, t6
	inline execute store success score t6 vm_regs if score t4 vm_regs matches 4..
	sub	r6, t2
	mov	t2, t6
	mul	t2, 3
add	t2, 1
	div	t4, t2
	inline execute store success score t2 vm_regs if score t4 vm_regs matches 2..
	mul	t6, 2
	mul	r5, 4
	mul	t5, 8
	mul	t3, 16
	add	t3, t5
	add	t3, r5
	add	t3, t6
	add	t3, t2
	inline execute store success score r5 vm_regs unless score r0 vm_regs matches 0..
	mul	r5, 31
	add	r5, t3
	mov	t2, 31
	sub	t2, r5
	inline execute unless score r0 vm_regs matches 0 run scoreboard players operation r6 vm_regs = t2 vm_regs
	mov	t2, r6
add	t2, -11
	mov	r5, 12
	sub	r5, r6
	mov	r6, t2
	div	r6, 4
	rem	r6, 2
	mul	r6, 15
add	r6, 1
	mov	t3, t2
	div	t3, 2
	rem	t3, 2
	mul	t3, 3
add	t3, 1
	mul	t3, r6
	mov	r6, t2
	div	r6, 8
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mul	r6, t3
	mov	t3, t2
	div	t3, 16
	rem	t3, 2
	mul	t3, 65535
add	t3, 1
	mul	t3, r6
	mov	r6, t2
	rem	r6, 2
	mov	t4, 2
	sub	t4, r6
	mov	t5, r6
add	t5, 1
	mul	t5, t3
	mul	r0, t5
	mov	r6, 1073741824
	mov	t6, r2
	div	t6, 2
	div	r6, t3
	mov	t3, t6
	div	t3, 1073741824
	mul	t3, -2147483648
	sub	t6, t3
	div	t6, r6
	div	t6, t4
	mul	t5, r2
	add	t6, r0
	mov	r0, t5
	sub	r0, t6
	div	t2, 32
	mul	r0, t2
	add	r0, t6
	mov	r6, 0
	sub	r6, t5
	mul	r6, t2
	add	r6, t5
	rem	t0, 1048576
	jnz	t1, .LBB0_23
	jmp	.LBB0_22
.LBB0_25:
	mov	t0, 0
	mov	r7, 1
	mul	r4, -2147483648
	mul	r6, 8
add	r0, 8388608
	jg	r2, -1, .LBB0_38
.LBB0_28:
	inline execute store success score r1 vm_regs unless score r6 vm_regs = r7 vm_regs
	inline execute store success score t1 vm_regs unless score r0 vm_regs = t0 vm_regs
	add	t1, r1
	mov	r2, 0
	mov	r3, 0
	jz	t1, .LBB0_50
// %bb.29:
	mov	r1, r7
add	r1, -2147483648
	mov	r2, r6
add	r2, -2147483648
	inline execute store success score r1 vm_regs if score r2 vm_regs < r1 vm_regs
	sub	r0, t0
	sub	r0, r1
	mov	r1, r0
add	r1, -2147483648
	sub	r6, r7
	jg	r1, -2139095041, .LBB0_40
// %bb.30:
	inline execute store success score r1 vm_regs if score r6 vm_regs matches 65536..
	mov	r2, r1
	mul	r2, 65535
add	r2, 1
	mov	r3, r6
	div	r3, r2
	inline execute store success score r2 vm_regs if score r3 vm_regs matches 256..
	mov	r7, r2
	mul	r7, 255
add	r7, 1
	div	r3, r7
	inline execute store success score r7 vm_regs if score r3 vm_regs matches 16..
	mov	t0, r7
	mul	t0, 15
add	t0, 1
	div	r3, t0
	inline execute store success score t0 vm_regs if score r3 vm_regs matches 4..
	mov	t1, t0
	mul	t1, 3
add	t1, 1
	div	r3, t1
	inline execute store success score r3 vm_regs if score r3 vm_regs matches 2..
	mul	t0, 2
	mul	r7, 4
	mul	r2, 8
	mul	r1, 16
	add	r1, r2
	add	r1, r7
	add	r1, t0
	add	r1, r3
	inline execute store success score r2 vm_regs unless score r6 vm_regs matches 0..
	inline execute store success score r3 vm_regs if score r0 vm_regs matches 65536..
	mul	r2, 31
	mov	r7, r3
	mul	r7, 65535
add	r7, 1
	mov	t0, r0
	div	t0, r7
	inline execute store success score r7 vm_regs if score t0 vm_regs matches 256..
	add	r2, r1
	mov	r1, r7
	mul	r1, 255
add	r1, 1
	div	t0, r1
	inline execute store success score t1 vm_regs if score t0 vm_regs matches 16..
	mov	r1, 63
	mov	t2, t1
	mul	t2, 15
add	t2, 1
	div	t0, t2
	inline execute store success score t2 vm_regs if score t0 vm_regs matches 4..
	sub	r1, r2
	mov	r2, t2
	mul	r2, 3
add	r2, 1
	div	t0, r2
	inline execute store success score r2 vm_regs if score t0 vm_regs matches 2..
	mul	t2, 2
	mul	t1, 4
	mul	r7, 8
	mul	r3, 16
	add	r3, r7
	add	r3, t1
	add	r3, t2
	add	r3, r2
	inline execute store success score r2 vm_regs unless score r0 vm_regs matches 0..
	mul	r2, 31
	add	r2, r3
	mov	r3, 31
	sub	r3, r2
	inline execute unless score r0 vm_regs matches 0 run scoreboard players operation r1 vm_regs = r3 vm_regs
add	r1, -8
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
	mov	r2, r1
	rem	r2, 2
	mov	r7, 2
	sub	r7, r2
add	r2, 1
	mul	r2, r3
	mul	r0, r2
	mov	t0, 1073741824
	mul	r2, r6
	div	r6, 2
	div	t0, r3
	mov	r3, r6
	div	r3, 1073741824
	mul	r3, -2147483648
	sub	r6, r3
	div	r6, t0
	div	r6, r7
	add	r6, r0
	mov	r0, r2
	sub	r0, r6
	sub	r5, r1
	div	r1, 32
	mul	r0, r1
	add	r0, r6
	mov	r6, 0
	sub	r6, r2
	mul	r6, r1
	add	r6, r2
	jmp	.LBB0_31
.LBB0_40:
	jl	r5, 2047, .LBB0_31
// %bb.41:
add	r4, 2146435072
	mov	r2, 0
	mov	r3, r4
	mov	rax, r2
	mov	t0, r3
	ret
.LBB0_31:
	jg	r5, 0, .LBB0_33
// %bb.32:
	mov	r1, 1
	sub	r1, r5
	mov	r2, r6
	div	r2, 2
add	r5, 63
	mov	r3, r2
	div	r3, 1073741824
	mul	r3, -2147483648
	sub	r2, r3
	mov	r3, r5
	div	r3, 4
	rem	r3, 2
	mul	r3, 15
add	r3, 1
	mov	r7, r5
	div	r7, 2
	rem	r7, 2
	mul	r7, 3
add	r7, 1
	mul	r7, r3
	mov	r3, r5
	div	r3, 8
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mul	r3, r7
	mov	r7, r5
	div	r7, 16
	rem	r7, 2
	mul	r7, 65535
add	r7, 1
	mul	r7, r3
	mov	r3, 1073741824
	div	r3, r7
	div	r2, r3
	mov	r3, r5
	rem	r3, 2
	mov	t0, 2
	sub	t0, r3
	div	r2, t0
add	r3, 1
	mul	r3, r7
	mov	r7, r0
	mul	r7, r3
	add	r7, r2
	mul	r3, r6
	div	r5, 32
	mov	r2, 0
	sub	r2, r3
	mul	r2, r5
	add	r2, r3
	sub	r3, r7
	mul	r3, r5
	add	r3, r7
	inline execute store success score r3 vm_regs unless score r3 vm_regs matches 0
	inline execute store success score r2 vm_regs unless score r2 vm_regs matches 0
	add	r2, r3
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
	mov	r3, r0
	div	r3, r5
	mov	r7, r1
	rem	r7, 2
add	r7, 1
	div	r3, r7
	mov	t0, -2147483648
	div	t0, r5
	div	t0, r7
	mul	t0, -2
	mov	t1, r0
	div	t1, 1073741824
	div	t1, 2
	mov	t2, 0
	sub	t2, t1
	mul	t2, t0
	add	t2, r3
	mov	r3, 0
	sub	r3, t2
	div	r1, 32
	mul	r3, r1
	add	r3, t2
	mov	t1, r6
	div	t1, r5
	div	t1, r7
	div	r6, 1073741824
	div	r6, 2
	sub	r0, r6
	mul	r0, t0
	add	r0, t1
	sub	t2, r0
	mul	t2, r1
	add	t2, r0
	inline execute store success score r0 vm_regs unless score r2 vm_regs matches 0
	mov	r6, t2
	add	r6, r0
	rem	t2, 16
	mul	t2, 16
	rem	r0, 16
	add	r0, t2
	inline execute store result storage std:vm bitand.idx int 1 run scoreboard players get r0 vm_regs
	inline function std:_internal/bit_and_nibble with storage std:vm bitand
	mov	r0, rax
	sub	r6, r0
	mov	r0, r3
	mov	r5, 0
.LBB0_33:
sub	rsp, 4
	mov	r1, r6
	rem	r1, 8
	mov	[rsp+1], r1                     // 4-byte Spill
	div	r6, 8
	rem	r6, 536870912
	mov	r1, r0
	mul	r1, 536870912
	add	r1, r6
	mov	[rsp+3], r1                     // 4-byte Spill
	div	r0, 8
	rem	r0, 536870912
	rem	r0, 1048576
	mul	r5, 1048576
	add	r5, r0
	mov	t4, r5
	mov	t5, r4
	call	__mcasm_and_255
	mov	r0, rax
	mov	[rsp], r4                       // 4-byte Spill
	add	r5, r4
	sub	r5, r0
	mov	[rsp+2], r5                     // 4-byte Spill
	call	__fe_getround
	je	rax, 2, .LBB0_44
// %bb.34:
	je	rax, 1, .LBB0_43
// %bb.35:
	mov	r2, [rsp+3]                     // 4-byte Reload
	mov	r3, [rsp+2]                     // 4-byte Reload
	mov	r0, [rsp+1]                     // 4-byte Reload
	jnz	rax, .LBB0_47
// %bb.36:
	mov	r1, r2
add	r1, -2147483648
	jne	r0, 4, .LBB0_37
// %bb.42:
	mov	r0, r2
	rem	r0, 2
	add	r2, r0
	mov	r0, r2
add	r0, -2147483648
	inline execute store success score r0 vm_regs if score r0 vm_regs < r1 vm_regs
	add	r3, r0
	jmp	.LBB0_48
.LBB0_6:
	inline execute store success score r7 vm_regs unless score r0 vm_regs matches 0
	inline execute store success score r6 vm_regs unless score r4 vm_regs matches 2146435072
	add	r6, r7
	jnz	r6, .LBB0_8
// %bb.7:
	mov	t4, r3
	mov	t5, r1
	call	__mcasm_and_255
	mov	r4, rax
	add	r3, r1
	add	r4, r4
	sub	r3, r4
	inline execute store success score r3 vm_regs unless score r3 vm_regs matches -2147483648
	inline execute store success score r2 vm_regs unless score r2 vm_regs = r0 vm_regs
	add	r2, r3
	inline execute if score r2 vm_regs matches 0 run scoreboard players set r1 vm_regs 2146959360
	inline execute if score r2 vm_regs matches 0 run scoreboard players set r0 vm_regs 0
	jmp	.LBB0_13
.LBB0_8:
	inline execute store success score r6 vm_regs unless score r2 vm_regs matches 0
	inline execute store success score t0 vm_regs unless score r5 vm_regs matches 2146435072
	add	t0, r6
	jz	t0, .LBB0_50
// %bb.9:
	inline execute store success score t0 vm_regs unless score r4 vm_regs matches 0
	add	r7, t0
	jz	r7, .LBB0_10
// %bb.12:
	inline execute store success score r7 vm_regs unless score r5 vm_regs matches 0
	add	r6, r7
	jnz	r6, .LBB0_14
	jmp	.LBB0_13
.LBB0_43:
	mov	r2, 0
	mov	r0, [rsp+1]                     // 4-byte Reload
	mov	r1, [rsp]                       // 4-byte Reload
	inline execute unless score r1 vm_regs matches 0 unless score r0 vm_regs matches 0 run scoreboard players set r2 vm_regs 1
	jmp	.LBB0_45
.LBB0_44:
	mov	r2, 0
	mov	r0, [rsp+1]                     // 4-byte Reload
	mov	r1, [rsp]                       // 4-byte Reload
	inline execute if score r1 vm_regs matches 0 unless score r0 vm_regs matches 0 run scoreboard players set r2 vm_regs 1
.LBB0_45:
	mov	r1, [rsp+3]                     // 4-byte Reload
	add	r2, r1
	mov	r3, r2
add	r3, -2147483648
add	r1, -2147483648
	inline execute store success score r1 vm_regs if score r3 vm_regs < r1 vm_regs
	mov	r3, [rsp+2]                     // 4-byte Reload
.LBB0_46:
	add	r3, r1
.LBB0_47:
	jz	r0, .LBB0_49
.LBB0_48:
	mov	[rsp+2], r3                     // 4-byte Spill
	mov	[rsp+3], r2                     // 4-byte Spill
	call	__fe_raise_inexact
	mov	r3, [rsp+2]                     // 4-byte Reload
	mov	r2, [rsp+3]                     // 4-byte Reload
.LBB0_49:
add	rsp, 4
	mov	rax, r2
	mov	t0, r3
	ret
.LBB0_37:
	inline execute store success score r4 vm_regs unless score r0 vm_regs matches ..4
	add	r2, r4
	mov	r4, r2
add	r4, -2147483648
	inline execute store success score r1 vm_regs if score r4 vm_regs < r1 vm_regs
	jmp	.LBB0_46
.LBB0_10:
	inline execute store success score r4 vm_regs unless score r5 vm_regs matches 0
	add	r6, r4
	jnz	r6, .LBB0_50
// %bb.11:
	mov	t4, r2
	mov	t5, r0
	call	__mcasm_and_255
	mov	r2, rax
	mov	t4, r3
	mov	t5, r1
	call	__mcasm_and_255
	mov	r3, rax
	mov	rax, r2
	mov	t0, r3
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
