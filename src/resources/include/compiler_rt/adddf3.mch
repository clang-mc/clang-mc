cabi 2
#include "_ll_std"

// -- Begin function __adddf3
__adddf3:                               // @__adddf3
// %bb.0:
sub	rsp, 4
	mov	[rsp+3], x0
	mov	[rsp+2], x1
	mov	[rsp+1], x2
	mov	[rsp], x3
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
	mov	r5, r4
add	r5, 1048576
	inline execute store success score r6 vm_regs if score r0 vm_regs matches 0
	inline execute store success score t0 vm_regs unless score r5 vm_regs matches 1048576..
	mov	r5, r6
	sub	r5, t0
	inline execute store success score t1 vm_regs if score r4 vm_regs matches 0
	mul	t1, r5
	mov	r5, r3
	add	t1, t0
	sub	r5, r7
	jnz	t1, .LBB0_2
	jmp	.LBB0_1
.LBB0_1:
	mov	r7, r5
add	r7, -2146435072
	inline execute store success score t0 vm_regs unless score r2 vm_regs matches 0
	inline execute store success score t1 vm_regs if score r7 vm_regs matches -2146435072
add	r7, -2147483648
	inline execute store success score r7 vm_regs unless score r7 vm_regs matches ..1048576
	sub	t0, r7
	mul	t0, t1
	add	t0, r7
	jnz	t0, .LBB0_13
	jmp	.LBB0_2
.LBB0_2:
	inline execute store success score r7 vm_regs unless score r4 vm_regs matches 2146435072..
	sub	r6, r7
	inline execute store success score t0 vm_regs if score r4 vm_regs matches 2146435072
	mul	t0, r6
	add	t0, r7
	jnz	t0, .LBB0_4
	jmp	.LBB0_3
.LBB0_3:
	mov	r2, r1
	div	r2, 524288
	rem	r2, 2
	mul	r2, 524288
	sub	r1, r2
add	r1, 524288
	mov	rax, r0
	mov	t0, r1
	jmp	.LBB0_44
.LBB0_4:
	inline execute store success score r6 vm_regs if score r2 vm_regs matches 0
	inline execute store success score r7 vm_regs unless score r5 vm_regs matches 2146435072..
	sub	r6, r7
	inline execute store success score t0 vm_regs if score r5 vm_regs matches 2146435072
	mul	t0, r6
	add	t0, r7
	jnz	t0, .LBB0_6
	jmp	.LBB0_5
.LBB0_5:
	mov	r0, r3
	div	r0, 524288
	rem	r0, 2
	mul	r0, 524288
	sub	r3, r0
add	r3, 524288
	mov	rax, r2
	mov	t0, r3
	jmp	.LBB0_44
.LBB0_6:
	inline execute store success score r7 vm_regs unless score r0 vm_regs matches 0
	inline execute store success score r6 vm_regs unless score r4 vm_regs matches 2146435072
	add	r6, r7
	jnz	r6, .LBB0_8
	jmp	.LBB0_7
.LBB0_7:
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
	inline execute store success score r2 vm_regs if score r2 vm_regs matches 0
	mov	t0, 2146959360
	sub	t0, r1
	mul	t0, r2
	add	t0, r1
	mov	rax, 0
	sub	rax, r0
	mul	rax, r2
	add	rax, r0
	jmp	.LBB0_44
.LBB0_8:
	inline execute store success score r6 vm_regs unless score r2 vm_regs matches 0
	inline execute store success score t1 vm_regs unless score r5 vm_regs matches 2146435072
	add	t1, r6
	mov	rax, r2
	mov	t0, r3
	jz	t1, .LBB0_44
	jmp	.LBB0_9
.LBB0_9:
	inline execute store success score t0 vm_regs unless score r4 vm_regs matches 0
	add	r7, t0
	jnz	r7, .LBB0_12
	jmp	.LBB0_10
.LBB0_10:
	inline execute store success score r4 vm_regs unless score r5 vm_regs matches 0
	add	r6, r4
	mov	rax, r2
	mov	t0, r3
	jnz	r6, .LBB0_44
	jmp	.LBB0_11
.LBB0_11:
	mov	t4, r2
	mov	t5, r0
	call	__mcasm_and_255
	mov	r0, rax
	mov	t4, r3
	mov	t5, r1
	call	__mcasm_and_255
	mov	t0, rax
	mov	rax, r0
	jmp	.LBB0_44
.LBB0_12:
	inline execute store success score r7 vm_regs unless score r5 vm_regs matches 0
	add	r6, r7
	mov	rax, r0
	mov	t0, r1
	jz	r6, .LBB0_44
	jmp	.LBB0_13
.LBB0_13:
	mov	r6, r0
add	r6, -2147483648
	mov	r7, r2
add	r7, -2147483648
	inline execute store success score r6 vm_regs if score r7 vm_regs > r6 vm_regs
	inline execute store success score r7 vm_regs if score r5 vm_regs = r4 vm_regs
	inline execute store success score r4 vm_regs if score r5 vm_regs > r4 vm_regs
	sub	r6, r4
	mul	r6, r7
	add	r6, r4
	mov	r5, r0
	mov	r4, r1
	jnz	r6, .LBB0_15
	jmp	.LBB0_14
.LBB0_14:
	mov	r5, r2
	mov	r4, r3
.LBB0_15:
	mov	x0, r3
	jnz	r6, .LBB0_17
	jmp	.LBB0_16
.LBB0_16:
	mov	r2, r0
	mov	x0, r1
.LBB0_17:
	mov	x1, x0
	div	x1, 1048576
	rem	x1, 2048
	mov	r6, r4
	div	r6, 1048576
	rem	r6, 2048
	mov	r0, x0
	rem	r0, 1048576
	jnz	x1, .LBB0_19
	jmp	.LBB0_18
.LBB0_18:
	inline execute store success score r7 vm_regs if score r2 vm_regs matches 65536..
	mov	t0, r7
	mul	t0, 65535
add	t0, 1
	mov	t1, r2
	div	t1, t0
	inline execute store success score t0 vm_regs if score t1 vm_regs matches 256..
	mov	t2, t0
	mul	t2, 255
add	t2, 1
	div	t1, t2
	inline execute store success score t2 vm_regs if score t1 vm_regs matches 16..
	mov	t3, t2
	mul	t3, 15
add	t3, 1
	div	t1, t3
	inline execute store success score t3 vm_regs if score t1 vm_regs matches 4..
	mov	t4, t3
	mul	t4, 3
add	t4, 1
	div	t1, t4
	inline execute store success score t1 vm_regs if score t1 vm_regs matches 2..
	mul	t3, 2
	mul	t2, 4
	mul	t0, 8
	mul	r7, 16
	add	r7, t0
	add	r7, t2
	add	r7, t3
	add	r7, t1
	inline execute store success score t0 vm_regs unless score r2 vm_regs matches 0..
	inline execute store success score t1 vm_regs if score r0 vm_regs matches 65536..
	mul	t0, 31
	mov	t2, t1
	mul	t2, 65535
add	t2, 1
	mov	t3, r0
	div	t3, t2
	inline execute store success score t2 vm_regs if score t3 vm_regs matches 256..
	add	t0, r7
	mov	r7, t2
	mul	r7, 255
add	r7, 1
	div	t3, r7
	inline execute store success score r7 vm_regs if score t3 vm_regs matches 16..
	mov	t4, 63
	mov	t5, r7
	mul	t5, 15
add	t5, 1
	div	t3, t5
	inline execute store success score t5 vm_regs if score t3 vm_regs matches 4..
	sub	t4, t0
	mov	t0, t5
	mul	t0, 3
add	t0, 1
	div	t3, t0
	inline execute store success score t0 vm_regs if score t3 vm_regs matches 2..
	mul	t5, 2
	mul	r7, 4
	mul	t2, 8
	mul	t1, 16
	add	t1, t2
	add	t1, r7
	add	t1, t5
	add	t1, t0
	inline execute store success score r7 vm_regs unless score r0 vm_regs matches 0..
	mul	r7, 31
	add	r7, t1
	add	r7, t4
	mov	t1, 31
	sub	t1, r7
	inline execute store success score t0 vm_regs unless score r0 vm_regs matches 0
	mul	t0, t1
	add	t0, t4
	mov	r7, t0
add	r7, -11
	mov	x1, 12
	sub	x1, t0
	mov	t0, r7
	div	t0, 4
	rem	t0, 2
	mul	t0, 15
add	t0, 1
	mov	t1, r7
	div	t1, 2
	rem	t1, 2
	mul	t1, 3
add	t1, 1
	mul	t1, t0
	mov	t0, r7
	div	t0, 8
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mul	t0, t1
	mov	t1, r7
	div	t1, 16
	rem	t1, 2
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	mov	t0, r7
	rem	t0, 2
	mov	t2, 2
	sub	t2, t0
add	t0, 1
	mul	t0, t1
	mul	r0, t0
	mov	t3, 1073741824
	mul	t0, r2
	div	r2, 2
	div	t3, t1
	mov	t1, r2
	div	t1, 1073741824
	mul	t1, -2147483648
	sub	r2, t1
	div	r2, t3
	div	r2, t2
	add	r2, r0
	mov	r0, t0
	sub	r0, r2
	div	r7, 32
	mul	r0, r7
	add	r0, r2
	mov	r2, 0
	sub	r2, t0
	mul	r2, r7
	add	r2, t0
.LBB0_19:
	rem	r4, 1048576
	jnz	r6, .LBB0_21
	jmp	.LBB0_20
.LBB0_20:
	inline execute store success score r6 vm_regs if score r5 vm_regs matches 65536..
	mov	r7, r6
	mul	r7, 65535
add	r7, 1
	mov	t0, r5
	div	t0, r7
	inline execute store success score r7 vm_regs if score t0 vm_regs matches 256..
	mov	t1, r7
	mul	t1, 255
add	t1, 1
	div	t0, t1
	inline execute store success score t1 vm_regs if score t0 vm_regs matches 16..
	mov	t2, t1
	mul	t2, 15
add	t2, 1
	div	t0, t2
	inline execute store success score t2 vm_regs if score t0 vm_regs matches 4..
	mov	t3, t2
	mul	t3, 3
add	t3, 1
	div	t0, t3
	inline execute store success score t0 vm_regs if score t0 vm_regs matches 2..
	mul	t2, 2
	mul	t1, 4
	mul	r7, 8
	mul	r6, 16
	add	r6, r7
	add	r6, t1
	add	r6, t2
	add	r6, t0
	inline execute store success score r7 vm_regs unless score r5 vm_regs matches 0..
	inline execute store success score t0 vm_regs if score r4 vm_regs matches 65536..
	mul	r7, 31
	mov	t1, t0
	mul	t1, 65535
add	t1, 1
	mov	t2, r4
	div	t2, t1
	inline execute store success score t1 vm_regs if score t2 vm_regs matches 256..
	add	r7, r6
	mov	r6, t1
	mul	r6, 255
add	r6, 1
	div	t2, r6
	inline execute store success score r6 vm_regs if score t2 vm_regs matches 16..
	mov	t3, 63
	mov	t4, r6
	mul	t4, 15
add	t4, 1
	div	t2, t4
	inline execute store success score t4 vm_regs if score t2 vm_regs matches 4..
	sub	t3, r7
	mov	r7, t4
	mul	r7, 3
add	r7, 1
	div	t2, r7
	inline execute store success score r7 vm_regs if score t2 vm_regs matches 2..
	mul	t4, 2
	mul	r6, 4
	mul	t1, 8
	mul	t0, 16
	add	t0, t1
	add	t0, r6
	add	t0, t4
	add	t0, r7
	inline execute store success score r6 vm_regs unless score r4 vm_regs matches 0..
	mul	r6, 31
	add	r6, t0
	add	r6, t3
	mov	r7, 31
	sub	r7, r6
	inline execute store success score t0 vm_regs unless score r4 vm_regs matches 0
	mul	t0, r7
	add	t0, t3
	mov	r7, t0
add	r7, -11
	mov	r6, 12
	sub	r6, t0
	mov	t0, r7
	div	t0, 4
	rem	t0, 2
	mul	t0, 15
add	t0, 1
	mov	t1, r7
	div	t1, 2
	rem	t1, 2
	mul	t1, 3
add	t1, 1
	mul	t1, t0
	mov	t0, r7
	div	t0, 8
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mul	t0, t1
	mov	t1, r7
	div	t1, 16
	rem	t1, 2
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	mov	t0, r7
	rem	t0, 2
	mov	t2, 2
	sub	t2, t0
add	t0, 1
	mul	t0, t1
	mul	r4, t0
	mov	t3, 1073741824
	mul	t0, r5
	div	r5, 2
	div	t3, t1
	mov	t1, r5
	div	t1, 1073741824
	mul	t1, -2147483648
	sub	r5, t1
	div	r5, t3
	div	r5, t2
	add	r5, r4
	mov	r4, t0
	sub	r4, r5
	div	r7, 32
	mul	r4, r7
	add	r4, r5
	mov	r5, 0
	sub	r5, t0
	mul	r5, r7
	add	r5, t0
.LBB0_21:
	div	x0, 1073741824
	div	x0, 2
	mov	r7, r3
	add	r7, r1
	mov	t4, r3
	mov	t5, r1
	call	__mcasm_and_255
	mov	r1, rax
	add	r1, r1
	mov	r3, r2
	div	r3, 536870912
	rem	r3, 8
	mul	r0, 8
	add	r0, r3
	sub	r7, r1
	mov	r1, r0
	div	r1, 8388608
	rem	r1, 2
	mul	r1, 8388608
	mov	r3, r5
	div	r3, 536870912
	rem	r3, 8
	mul	r4, 8
	add	r4, r3
	mul	r5, 8
	mov	r3, r4
	div	r3, 8388608
	rem	r3, 2
	mul	r3, 8388608
	sub	r4, r3
add	r4, 8388608
	sub	r0, r1
	mov	t1, r5
	mov	r3, r4
	je	x1, r6, .LBB0_24
	jmp	.LBB0_22
.LBB0_22:
	mov	r1, x1
	sub	r1, r6
	mov	r3, 0
	mov	r6, r1
add	r6, -2147483648
	mov	t0, -2147483585
	mov	t1, 1
	jg	r6, t0, .LBB0_24
	jmp	.LBB0_23
.LBB0_23:
	mov	r3, 64
	sub	r3, r1
	mov	r6, r3
	div	r6, 4
	rem	r6, 2
	mul	r6, 15
add	r6, 1
	mov	t0, r3
	div	t0, 2
	rem	t0, 2
	mul	t0, 3
add	t0, 1
	mul	t0, r6
	mov	r6, r3
	div	r6, 8
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mul	r6, t0
	mov	t0, r3
	div	t0, 16
	rem	t0, 2
	mul	t0, 65535
add	t0, 1
	mul	t0, r6
	mov	r6, r3
	rem	r6, 2
	mov	t1, 2
	sub	t1, r6
add	r6, 1
	mul	r6, t0
	mov	t2, r4
	mul	t2, r6
	mov	t3, 1073741824
	mov	t4, r5
	div	t4, 2
	div	t3, t0
	mov	t0, t4
	div	t0, 1073741824
	mul	t0, -2147483648
	sub	t4, t0
	div	t4, t3
	div	t4, t1
	add	t4, t2
	mul	r6, r5
	div	r3, 32
	mov	t0, 0
	sub	t0, r6
	mul	t0, r3
	add	t0, r6
	sub	r6, t4
	mul	r6, r3
	add	r6, t4
	mov	r3, 0
	inline execute store success score t1 vm_regs unless score r6 vm_regs matches 0
	inline execute store success score r6 vm_regs unless score t0 vm_regs matches 0
	add	r6, t1
	mov	t0, r4
	div	t0, 1073741824
	div	t0, 2
	mov	t1, 0
	sub	t1, t0
	mov	t0, r1
	div	t0, 4
	rem	t0, 2
	mul	t0, 15
add	t0, 1
	mov	t2, r1
	div	t2, 2
	rem	t2, 2
	mul	t2, 3
add	t2, 1
	mul	t2, t0
	mov	t0, r1
	div	t0, 8
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mul	t0, t2
	mov	t2, r1
	div	t2, 16
	rem	t2, 2
	mul	t2, 65535
add	t2, 1
	mul	t2, t0
	mov	t0, -2147483648
	div	t0, t2
	mov	t3, r1
	rem	t3, 2
add	t3, 1
	div	t0, t3
	mul	t0, -2
	mul	t1, t0
	mov	t4, r4
	div	t4, t2
	div	t4, t3
	add	t4, t1
	sub	r3, t4
	div	r1, 32
	mul	r3, r1
	add	r3, t4
	mov	t1, r5
	div	t1, 1073741824
	div	t1, 2
	sub	r4, t1
	mul	r4, t0
	div	r5, t2
	div	r5, t3
	add	r5, r4
	sub	t4, r5
	mul	t4, r1
	add	t4, r5
	inline execute store success score r1 vm_regs unless score r6 vm_regs matches 0
	mov	t1, t4
	add	t1, r1
	rem	r1, 16
	rem	t4, 16
	mul	t4, 16
	add	t4, r1
	inline execute store result storage std:vm bitand.idx int 1 run scoreboard players get t4 vm_regs
	inline function std:_internal/bit_and_nibble with storage std:vm bitand
	mov	r1, rax
	sub	t1, r1
.LBB0_24:
	mul	x0, -2147483648
	mul	r2, 8
	mov	r1, -1
add	r0, 8388608
	jg	r7, r1, .LBB0_28
	jmp	.LBB0_25
.LBB0_25:
	inline execute store success score r1 vm_regs unless score r2 vm_regs = t1 vm_regs
	inline execute store success score r4 vm_regs unless score r0 vm_regs = r3 vm_regs
	add	r4, r1
	mov	rax, 0
	mov	t0, 0
	jz	r4, .LBB0_44
	jmp	.LBB0_26
.LBB0_26:
	mov	r1, t1
add	r1, -2147483648
	mov	r4, r2
add	r4, -2147483648
	inline execute store success score r1 vm_regs if score r4 vm_regs < r1 vm_regs
	sub	r0, r3
	sub	r0, r1
	mov	r1, r0
add	r1, -2147483648
	mov	r3, -2139095041
	sub	r2, t1
	jg	r1, r3, .LBB0_30
	jmp	.LBB0_27
.LBB0_27:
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
	inline execute store success score r4 vm_regs if score r0 vm_regs matches 65536..
	mul	r3, 31
	mov	r5, r4
	mul	r5, 65535
add	r5, 1
	mov	r6, r0
	div	r6, r5
	inline execute store success score r5 vm_regs if score r6 vm_regs matches 256..
	add	r3, r1
	mov	r1, r5
	mul	r1, 255
add	r1, 1
	div	r6, r1
	inline execute store success score r1 vm_regs if score r6 vm_regs matches 16..
	mov	r7, 63
	mov	t0, r1
	mul	t0, 15
add	t0, 1
	div	r6, t0
	inline execute store success score t0 vm_regs if score r6 vm_regs matches 4..
	sub	r7, r3
	mov	r3, t0
	mul	r3, 3
add	r3, 1
	div	r6, r3
	inline execute store success score r3 vm_regs if score r6 vm_regs matches 2..
	mul	t0, 2
	mul	r1, 4
	mul	r5, 8
	mul	r4, 16
	add	r4, r5
	add	r4, r1
	add	r4, t0
	add	r4, r3
	inline execute store success score r1 vm_regs unless score r0 vm_regs matches 0..
	mul	r1, 31
	add	r1, r4
	add	r1, r7
	mov	r3, 31
	sub	r3, r1
	inline execute store success score r1 vm_regs unless score r0 vm_regs matches 0
	mul	r1, r3
	add	r1, r7
add	r1, -8
	mov	r3, r1
	div	r3, 4
	rem	r3, 2
	mul	r3, 15
add	r3, 1
	mov	r4, r1
	div	r4, 2
	rem	r4, 2
	mul	r4, 3
add	r4, 1
	mul	r4, r3
	mov	r3, r1
	div	r3, 8
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mul	r3, r4
	mov	r4, r1
	div	r4, 16
	rem	r4, 2
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	mov	r3, r1
	rem	r3, 2
	mov	r5, 2
	sub	r5, r3
add	r3, 1
	mul	r3, r4
	mul	r0, r3
	mov	r6, 1073741824
	mul	r3, r2
	div	r2, 2
	div	r6, r4
	mov	r4, r2
	div	r4, 1073741824
	mul	r4, -2147483648
	sub	r2, r4
	div	r2, r6
	div	r2, r5
	add	r2, r0
	mov	r0, r3
	sub	r0, r2
	sub	x1, r1
	div	r1, 32
	mul	r0, r1
	add	r0, r2
	mov	r2, 0
	sub	r2, r3
	mul	r2, r1
	add	r2, r3
	jmp	.LBB0_32
.LBB0_28:
	add	r2, t1
	add	r3, r0
	mov	r0, r2
add	r0, -2147483648
	mov	r1, t1
add	r1, -2147483648
	inline execute store success score r0 vm_regs if score r0 vm_regs < r1 vm_regs
	add	r0, r3
	mov	r1, r0
	div	r1, 16777216
	rem	r1, 2
	mul	r1, 16777216
	jz	r1, .LBB0_30
	jmp	.LBB0_29
.LBB0_29:
	mov	r1, r0
	div	r1, 2
	mov	r3, r1
	div	r3, 1073741824
	mul	r3, -2147483648
	div	r2, 2
	sub	r1, r3
	mov	r3, r2
	div	r3, 1073741824
	mul	r3, -2147483648
	sub	r2, r3
	mul	r0, -2147483648
	add	r0, r2
	rem	t1, 2
	mov	r2, r0
	add	r2, t1
	rem	r0, 16
	mul	r0, 16
	rem	t1, 16
	add	t1, r0
	inline execute store result storage std:vm bitand.idx int 1 run scoreboard players get t1 vm_regs
	inline function std:_internal/bit_and_nibble with storage std:vm bitand
	mov	r0, rax
	sub	r2, r0
add	x1, 1
	mov	r0, r1
.LBB0_30:
	mov	r1, 2047
	jl	x1, r1, .LBB0_32
	jmp	.LBB0_31
.LBB0_31:
add	x0, 2146435072
	mov	rax, 0
	mov	t0, x0
	jmp	.LBB0_44
.LBB0_32:
	mov	r1, 0
	jg	x1, r1, .LBB0_34
	jmp	.LBB0_33
.LBB0_33:
	mov	r3, 1
	sub	r3, x1
	mov	r4, r2
	div	r4, 2
add	x1, 63
	mov	r5, r4
	div	r5, 1073741824
	mul	r5, -2147483648
	sub	r4, r5
	mov	r5, x1
	div	r5, 4
	rem	r5, 2
	mul	r5, 15
add	r5, 1
	mov	r6, x1
	div	r6, 2
	rem	r6, 2
	mul	r6, 3
add	r6, 1
	mul	r6, r5
	mov	r5, x1
	div	r5, 8
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mul	r5, r6
	mov	r6, x1
	div	r6, 16
	rem	r6, 2
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	mov	r5, 1073741824
	div	r5, r6
	div	r4, r5
	mov	r5, x1
	rem	r5, 2
	mov	r7, 2
	sub	r7, r5
	div	r4, r7
add	r5, 1
	mul	r5, r6
	mov	r6, r0
	mul	r6, r5
	add	r6, r4
	mul	r5, r2
	div	x1, 32
	mov	r4, 0
	sub	r4, r5
	mul	r4, x1
	add	r4, r5
	sub	r5, r6
	mul	r5, x1
	add	r5, r6
	inline execute store success score r5 vm_regs unless score r5 vm_regs matches 0
	inline execute store success score r4 vm_regs unless score r4 vm_regs matches 0
	add	r4, r5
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
	mov	r5, r0
	div	r5, r6
	mov	r7, r3
	rem	r7, 2
add	r7, 1
	div	r5, r7
	mov	t0, -2147483648
	div	t0, r6
	div	t0, r7
	mul	t0, -2
	mov	t1, r0
	div	t1, 1073741824
	div	t1, 2
	mov	t2, 0
	sub	t2, t1
	mul	t2, t0
	add	t2, r5
	sub	r1, t2
	div	r3, 32
	mul	r1, r3
	add	r1, t2
	mov	r5, r2
	div	r5, r6
	div	r5, r7
	div	r2, 1073741824
	div	r2, 2
	sub	r0, r2
	mul	r0, t0
	add	r0, r5
	sub	t2, r0
	mul	t2, r3
	add	t2, r0
	inline execute store success score r0 vm_regs unless score r4 vm_regs matches 0
	mov	r2, t2
	add	r2, r0
	rem	t2, 16
	mul	t2, 16
	rem	r0, 16
	add	r0, t2
	inline execute store result storage std:vm bitand.idx int 1 run scoreboard players get r0 vm_regs
	inline function std:_internal/bit_and_nibble with storage std:vm bitand
	mov	r0, rax
	sub	r2, r0
	mov	r0, r1
	mov	x1, 0
.LBB0_34:
	mov	x2, r2
	rem	x2, 8
	div	r2, 8
	rem	r2, 536870912
	mov	x3, r0
	mul	x3, 536870912
	add	x3, r2
	div	r0, 8
	rem	r0, 536870912
	rem	r0, 1048576
	mul	x1, 1048576
	add	x1, r0
	mov	t4, x1
	mov	t5, x0
	call	__mcasm_and_255
	mov	r0, rax
	add	x1, x0
	sub	x1, r0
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
	mov	rax, x3
	mov	t0, x1
	jnz	r0, .LBB0_41
	jmp	.LBB0_37
.LBB0_37:
	inline execute store success score rax vm_regs unless score x2 vm_regs matches ..4
	add	rax, x3
	mov	r1, rax
add	r1, -2147483648
	mov	r0, x3
add	r0, -2147483648
	inline execute store success score t0 vm_regs if score r1 vm_regs < r0 vm_regs
	mov	r1, 4
	add	t0, x1
	jne	x2, r1, .LBB0_41
	jmp	.LBB0_38
.LBB0_38:
	mov	rax, x3
	rem	rax, 2
	add	rax, x3
	mov	r1, rax
add	r1, -2147483648
	inline execute store success score r0 vm_regs if score r1 vm_regs < r0 vm_regs
	add	x1, r0
	mov	t0, x1
	jmp	.LBB0_42
.LBB0_39:
	inline execute store success score r0 vm_regs unless score x0 vm_regs matches 0
	inline execute store success score r1 vm_regs unless score x2 vm_regs matches 0
	rem	r1, 16
	rem	r0, 16
	mul	r0, 16
	add	r0, r1
	inline execute store result storage std:vm bitand.idx int 1 run scoreboard players get r0 vm_regs
	inline function std:_internal/bit_and_nibble with storage std:vm bitand
	mov	r0, rax
	mov	rax, r0
	add	rax, x3
	mov	r0, rax
add	r0, -2147483648
add	x3, -2147483648
	inline execute store success score r0 vm_regs if score r0 vm_regs < x3 vm_regs
	add	x1, r0
	mov	t0, x1
	jmp	.LBB0_41
.LBB0_40:
	inline execute store success score r0 vm_regs if score x0 vm_regs matches 0
	inline execute store success score r1 vm_regs unless score x2 vm_regs matches 0
	rem	r1, 16
	rem	r0, 16
	mul	r0, 16
	add	r0, r1
	inline execute store result storage std:vm bitand.idx int 1 run scoreboard players get r0 vm_regs
	inline function std:_internal/bit_and_nibble with storage std:vm bitand
	mov	r0, rax
	mov	rax, r0
	add	rax, x3
	mov	r0, rax
add	r0, -2147483648
add	x3, -2147483648
	inline execute store success score r0 vm_regs if score r0 vm_regs < x3 vm_regs
	add	x1, r0
	mov	t0, x1
.LBB0_41:
	jz	x2, .LBB0_43
	jmp	.LBB0_42
.LBB0_42:
	mov	x0, rax
	mov	x1, t0
	call	__fe_raise_inexact
	mov	t0, x1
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
