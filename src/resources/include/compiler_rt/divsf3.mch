cabi 2
#include "_ll_std"

// -- Begin function __divsf3
__divsf3:                               // @__divsf3
// %bb.0:
	mov	rax, r0
	mov	r4, rax
	div	r4, 8388608
	rem	r4, 256
	mov	r5, r1
	div	r5, 8388608
	rem	r5, 256
	mov	r7, rax
	div	r7, 1073741824
	div	r7, 2
	mov	t0, r1
	div	t0, 1073741824
	div	t0, 2
	mul	t0, -2147483648
	mul	r7, -2147483648
	mov	r0, t0
	add	r0, r7
	mov	r3, rax
	rem	r3, 8388608
	mov	r2, r1
	mov	r6, r4
add	r6, 2147483393
	mov	t1, 2147483394
	rem	r2, 8388608
	jl	r6, t1, .LBB0_2
	jmp	.LBB0_1
.LBB0_1:
	mov	t1, r5
add	t1, -255
add	t1, -2147483648
	mov	t2, 2147483393
	mov	r6, 0
	jg	t1, t2, .LBB0_19
	jmp	.LBB0_2
.LBB0_2:
	mov	t1, rax
	sub	t1, r7
	mov	r6, 2139095041
	jl	t1, r6, .LBB0_4
	jmp	.LBB0_3
.LBB0_3:
	mov	r0, rax
	div	r0, 4194304
	rem	r0, 2
	mul	r0, 4194304
	sub	rax, r0
add	rax, 4194304
	jmp	.LBB0_32
.LBB0_4:
	mov	r7, r1
	sub	r7, t0
	jl	r7, r6, .LBB0_6
	jmp	.LBB0_5
.LBB0_5:
	mov	r0, r1
	div	r0, 4194304
	rem	r0, 2
	mul	r0, 4194304
	sub	r1, r0
add	r1, 4194304
	mov	rax, r1
	jmp	.LBB0_32
.LBB0_6:
	mov	r1, 2139095040
	jne	t1, r1, .LBB0_9
	jmp	.LBB0_7
.LBB0_7:
	mov	rax, 2143289344
	je	r7, r1, .LBB0_32
	jmp	.LBB0_8
.LBB0_8:
add	r0, 2139095040
	mov	rax, r0
	jmp	.LBB0_32
.LBB0_9:
	jne	r7, r1, .LBB0_11
	jmp	.LBB0_10
.LBB0_10:
	mov	rax, r0
	jmp	.LBB0_32
.LBB0_11:
	jnz	t1, .LBB0_13
	jmp	.LBB0_12
.LBB0_12:
	inline execute store success score r1 vm_regs if score r7 vm_regs matches 0
	mov	rax, 2143289344
	sub	rax, r0
	mul	rax, r1
	add	rax, r0
	jmp	.LBB0_32
.LBB0_13:
	jnz	r7, .LBB0_15
	jmp	.LBB0_14
.LBB0_14:
add	r0, 2139095040
	mov	rax, r0
	jmp	.LBB0_32
.LBB0_15:
	mov	r1, 8388607
	mov	r6, 0
	jg	t1, r1, .LBB0_17
	jmp	.LBB0_16
.LBB0_16:
	inline execute store success score t0 vm_regs if score r3 vm_regs matches 65536..
	mov	r6, t0
	mul	r6, 65535
add	r6, 1
	mov	t1, r3
	div	t1, r6
	inline execute store success score r6 vm_regs if score t1 vm_regs matches 256..
	mov	t2, r6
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
	mul	r6, 8
	mul	t0, 16
	add	t0, r6
	add	t0, t2
	add	t0, t3
	add	t0, t1
	inline execute store success score r6 vm_regs unless score r3 vm_regs matches 0..
	mul	r6, 31
	add	r6, t0
	mov	t0, 23
	sub	t0, r6
	mov	t1, t0
	div	t1, 4
	rem	t1, 2
	mul	t1, 15
add	t1, 1
	mov	t2, t0
	div	t2, 2
	rem	t2, 2
	mul	t2, 3
add	t2, 1
	mul	t2, t1
	mov	t1, t0
	div	t1, 8
	rem	t1, 2
	mul	t1, 255
add	t1, 1
	mul	t1, t2
	mov	t2, t0
	div	t2, 16
	rem	t2, 2
	mul	t2, 65535
add	t2, 1
	mul	t2, t1
	rem	t0, 2
add	t0, 1
	mul	t0, t2
	mul	r3, t0
add	r6, -22
.LBB0_17:
	jg	r7, r1, .LBB0_19
	jmp	.LBB0_18
.LBB0_18:
	inline execute store success score r1 vm_regs if score r2 vm_regs matches 65536..
	mov	r7, r1
	mul	r7, 65535
add	r7, 1
	mov	t0, r2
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
	mul	r1, 16
	add	r1, r7
	add	r1, t1
	add	r1, t2
	add	r1, t0
	inline execute store success score r7 vm_regs unless score r2 vm_regs matches 0..
	mul	r7, 31
	add	r7, r1
	mov	r1, 23
	sub	r1, r7
	mov	t0, r1
	div	t0, 4
	rem	t0, 2
	mul	t0, 15
add	t0, 1
	mov	t1, r1
	div	t1, 2
	rem	t1, 2
	mul	t1, 3
add	t1, 1
	mul	t1, t0
	mov	t0, r1
	div	t0, 8
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mul	t0, t1
	mov	t1, r1
	div	t1, 16
	rem	t1, 2
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	rem	r1, 2
add	r1, 1
	mul	r1, t1
	mul	r2, r1
	sub	r6, r7
add	r6, 22
.LBB0_19:
	mov	r1, r2
	div	r1, 8388608
	rem	r1, 2
	mul	r1, 8388608
	sub	r2, r1
add	r2, 8388608
	mov	r1, r2
	mul	r1, 256
	mov	t1, 1963258675
	sub	t1, r1
	mov	t2, t1
	div	t2, 65536
	rem	t2, 65536
	mov	r7, r1
	rem	r7, 65536
	mov	t0, t2
	mov	t3, t1
	rem	t3, 65536
	mul	t0, r7
	mov	t4, t3
	mul	t4, r7
	div	t4, 65536
	rem	t4, 65536
	add	t4, t0
	mov	t0, t4
	div	t0, 65536
	rem	t0, 65536
	rem	t4, 65536
	div	r1, 65536
	rem	r1, 65536
	mov	t5, t3
	mul	t5, r1
	add	t5, t4
	div	t5, 65536
	rem	t5, 65536
	add	t5, t0
	mov	t0, t2
	mul	t0, r1
	add	t0, t5
	mov	t4, 0
	sub	t4, t0
	mov	t0, t4
	div	t0, 65536
	rem	t0, 65536
	mov	t5, t0
	mul	t5, t3
	mov	t6, t4
	rem	t6, 65536
	mul	t3, t6
	div	t3, 65536
	rem	t3, 65536
	add	t3, t5
	mov	t5, t3
	div	t5, 65536
	rem	t5, 65536
	rem	t3, 65536
	mul	t6, t2
	add	t6, t3
	div	t6, 65536
	rem	t6, 65536
	add	t6, t5
	mul	t0, t2
	add	t0, t6
	mul	t4, t1
	mul	t0, 2
	div	t4, 1073741824
	div	t4, 2
	sub	t0, t4
	mov	t3, t0
	div	t3, 65536
	rem	t3, 65536
	mov	t1, t3
	mov	t4, t0
	rem	t4, 65536
	mul	t1, r7
	mov	t5, t4
	mul	t5, r7
	div	t5, 65536
	rem	t5, 65536
	add	t5, t1
	mov	t2, r3
	mov	t1, t5
	div	t1, 65536
	rem	t1, 65536
	rem	t5, 65536
	mov	t6, t4
	mul	t6, r1
	add	t6, t5
	div	t6, 65536
	rem	t6, 65536
	add	t6, t1
	mov	t5, t3
	mul	t5, r1
	add	t5, t6
	mov	t1, 0
	sub	t1, t5
	div	t2, 8388608
	mov	t5, t1
	rem	t5, 65536
	mov	t6, t3
	mul	t6, t5
	mul	t5, t4
	div	t5, 65536
	rem	t5, 65536
	add	t5, t6
	rem	t2, 2
	mov	t6, t5
	div	t6, 65536
	rem	t6, 65536
	rem	t5, 65536
	mul	t0, t1
	div	t1, 65536
	rem	t1, 65536
	mul	t4, t1
	add	t4, t5
	div	t4, 65536
	rem	t4, 65536
	add	t4, t6
	mul	t1, t3
	add	t1, t4
	mul	t1, 2
	div	t0, 1073741824
	div	t0, 2
	sub	t1, t0
	mul	t2, 8388608
	mov	t0, r3
	mov	t3, t1
	div	t3, 65536
	rem	t3, 65536
	sub	t0, t2
	mov	t2, t3
	mul	t2, r7
	mov	t4, t1
	rem	t4, 65536
	mul	r7, t4
	div	r7, 65536
	rem	r7, 65536
	add	r7, t2
	mov	t2, 0
	mov	t5, r7
	div	t5, 65536
	rem	t5, 65536
	rem	r7, 65536
	mov	t6, t4
	mul	t6, r1
	add	t6, r7
	div	t6, 65536
	rem	t6, 65536
	add	t6, t5
	mul	r1, t3
	add	r1, t6
	sub	t2, r1
add	t0, 8388608
	mov	r1, t2
	rem	r1, 65536
	mov	r7, t3
	mul	r7, r1
	mul	r1, t4
	div	r1, 65536
	rem	r1, 65536
	add	r1, r7
	sub	r4, r5
	mov	r5, r1
	div	r5, 65536
	rem	r5, 65536
	rem	r1, 65536
	mul	t1, t2
	div	t2, 65536
	rem	t2, 65536
	mul	t4, t2
	add	t4, r1
	div	t4, 65536
	rem	t4, 65536
	add	t4, r5
	mul	t2, t3
	add	t2, t4
	mul	t2, 2
	div	t1, 1073741824
	div	t1, 2
	sub	t2, t1
add	t2, -12
	mov	r1, t0
	mul	r1, 2
	mov	r5, t2
	div	r5, 65536
	rem	r5, 65536
	mov	t1, r1
	rem	t1, 65536
	mov	r7, r5
	mul	r7, t1
	rem	t2, 65536
	mul	t1, t2
	div	t1, 65536
	rem	t1, 65536
	add	t1, r7
	add	r4, r6
	mov	r6, t1
	div	r6, 65536
	rem	r6, 65536
	rem	t1, 65536
	mov	r7, r1
	div	r7, 65536
	rem	r7, 65536
	mul	t2, r7
	add	t2, t1
	div	t2, 65536
	rem	t2, 65536
	add	t2, r6
	mul	r7, r5
	add	r7, t2
	mov	r5, r4
	mov	r6, r7
add	r6, -2147483648
	mov	t1, -2130706433
add	r5, 127
	jg	r6, t1, .LBB0_23
	jmp	.LBB0_20
.LBB0_20:
	inline execute store success score r6 vm_regs unless score r7 vm_regs matches 8388608..
add	r4, 126
add	r6, 1
	mov	t0, 8388608
	mul	r6, r7
	jl	r7, t0, .LBB0_22
	jmp	.LBB0_21
.LBB0_21:
	mov	r4, r5
.LBB0_22:
	mul	r3, 16777216
	mov	r5, r6
	mul	r5, r2
add	r4, -1
	sub	r3, r5
	mov	r5, r4
	jmp	.LBB0_24
.LBB0_23:
	div	r7, 2
	mov	r1, r7
	div	r1, 1073741824
	mul	r1, -2147483648
	sub	r7, r1
	mul	r3, 8388608
	mov	r1, r7
	mul	r1, r2
	sub	r3, r1
	mov	r6, r7
	mov	r1, t0
.LBB0_24:
	mov	r4, 255
	jl	r5, r4, .LBB0_26
	jmp	.LBB0_25
.LBB0_25:
add	r0, 2139095040
	mov	rax, r0
	jmp	.LBB0_32
.LBB0_26:
	mov	r4, 1
	jl	r5, r4, .LBB0_28
	jmp	.LBB0_27
.LBB0_27:
	rem	r6, 8388608
	mul	r5, 8388608
	add	r5, r6
	mul	r3, 2
	jmp	.LBB0_31
.LBB0_28:
	mov	r3, -24
	jg	r5, r3, .LBB0_30
	jmp	.LBB0_29
.LBB0_29:
	mov	rax, r0
	jmp	.LBB0_32
.LBB0_30:
	mov	r3, 1
	sub	r3, r5
add	r5, 23
	mov	r4, r3
	div	r4, 4
	rem	r4, 2
	mul	r4, 15
add	r4, 1
	mov	r7, r3
	div	r7, 2
	rem	r7, 2
	mul	r7, 3
add	r7, 1
	mul	r7, r4
	mov	r4, r3
	div	r4, 8
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mul	r4, r7
	mov	r7, r3
	div	r7, 16
	rem	r7, 2
	mul	r7, 65535
add	r7, 1
	mul	r7, r4
	mov	r4, r6
	div	r4, r7
	rem	r3, 2
add	r3, 1
	div	r4, r3
	mov	t0, -2147483648
	div	t0, r7
	div	t0, r3
	div	r6, 1073741824
	div	r6, 2
	mov	r3, 0
	sub	r3, r6
	mul	r3, t0
	mul	r3, 2
	sub	r4, r3
	mov	r3, r5
	div	r3, 4
	rem	r3, 2
	mul	r3, 15
add	r3, 1
	mov	r6, r5
	div	r6, 2
	rem	r6, 2
	mul	r6, 3
add	r6, 1
	mul	r6, r3
	mov	r3, r5
	div	r3, 8
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mul	r3, r6
	mov	r6, r5
	div	r6, 16
	rem	r6, 2
	mul	r6, 65535
add	r6, 1
	mul	r6, r3
	rem	r5, 2
add	r5, 1
	mul	r5, r6
	mul	r1, r5
	mov	r3, r2
	mul	r3, r4
	mul	r3, 2
	sub	r1, r3
	mov	r3, r1
	mov	r5, r4
.LBB0_31:
	mov	r1, r5
	rem	r1, 2
	add	r1, r3
add	r1, -2147483648
add	r2, -2147483648
	inline execute store success score r1 vm_regs if score r1 vm_regs > r2 vm_regs
	add	r1, r5
	mov	r2, r0
	div	r2, 1073741824
	div	r2, 2
	mov	rax, r1
	div	rax, 1073741824
	div	rax, 2
	mul	rax, r2
	add	r1, r0
	mul	rax, -2147483648
	add	rax, r1
.LBB0_32:
	ret
// -- End function
