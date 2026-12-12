cabi 2
#include "_ll_std"

// -- Begin function __mulsf3
__mulsf3:                               // @__mulsf3
// %bb.0:
	mov	rax, r0
	mov	r3, rax
	div	r3, 8388608
	rem	r3, 256
	mov	r4, r1
	div	r4, 8388608
	rem	r4, 256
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
	mov	r2, rax
	rem	r2, 8388608
	mov	r5, r1
	mov	r6, r3
add	r6, 2147483393
	mov	t1, 2147483394
	rem	r5, 8388608
	jl	r6, t1, .LBB0_2
	jmp	.LBB0_1
.LBB0_1:
	mov	t1, r4
add	t1, -255
add	t1, -2147483648
	mov	t2, 2147483393
	mov	r6, 0
	jg	t1, t2, .LBB0_20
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
	jmp	.LBB0_35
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
	jmp	.LBB0_35
.LBB0_6:
	mov	r1, 2139095040
	jne	t1, r1, .LBB0_9
	jmp	.LBB0_7
.LBB0_7:
	mov	rax, 2143289344
	jz	r7, .LBB0_35
	jmp	.LBB0_8
.LBB0_8:
add	r0, 2139095040
	mov	rax, r0
	jmp	.LBB0_35
.LBB0_9:
	jne	r7, r1, .LBB0_12
	jmp	.LBB0_10
.LBB0_10:
	mov	rax, 2143289344
	jz	t1, .LBB0_35
	jmp	.LBB0_11
.LBB0_11:
add	r0, 2139095040
	mov	rax, r0
	jmp	.LBB0_35
.LBB0_12:
	jnz	t1, .LBB0_14
	jmp	.LBB0_13
.LBB0_13:
	mov	rax, r0
	jmp	.LBB0_35
.LBB0_14:
	jnz	r7, .LBB0_16
	jmp	.LBB0_15
.LBB0_15:
	mov	rax, r0
	jmp	.LBB0_35
.LBB0_16:
	mov	r1, 8388607
	mov	r6, 0
	jg	t1, r1, .LBB0_18
	jmp	.LBB0_17
.LBB0_17:
	inline execute store success score t0 vm_regs if score r2 vm_regs matches 65536..
	mov	r6, t0
	mul	r6, 65535
add	r6, 1
	mov	t1, r2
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
	inline execute store success score r6 vm_regs unless score r2 vm_regs matches 0..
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
	mul	r2, t0
add	r6, -22
.LBB0_18:
	jg	r7, r1, .LBB0_20
	jmp	.LBB0_19
.LBB0_19:
	inline execute store success score r1 vm_regs if score r5 vm_regs matches 65536..
	mov	r7, r1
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
	mul	r1, 16
	add	r1, r7
	add	r1, t1
	add	r1, t2
	add	r1, t0
	inline execute store success score r7 vm_regs unless score r5 vm_regs matches 0..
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
	add	r7, r6
add	r7, -22
	mul	r5, r1
	mov	r6, r7
.LBB0_20:
	mov	r1, r2
	div	r1, 8388608
	rem	r1, 2
	mul	r1, 8388608
	sub	r2, r1
	mul	r5, 256
add	r2, 8388608
	mov	r1, r5
	div	r1, 1073741824
	div	r1, 2
	mul	r1, -2147483648
	sub	r5, r1
add	r5, -2147483648
	mov	r1, r5
	mov	r7, r2
	mov	t0, r5
	div	t0, 65536
	rem	t0, 65536
	rem	r7, 65536
	mov	t1, t0
	mul	t1, r7
	rem	r5, 65536
	mul	r7, r5
	div	r7, 65536
	rem	r7, 65536
	add	r7, t1
	mul	r1, r2
	mov	t1, r7
	div	t1, 65536
	rem	t1, 65536
	rem	r7, 65536
	div	r2, 65536
	rem	r2, 65536
	mul	r5, r2
	add	r5, r7
	div	r5, 65536
	rem	r5, 65536
	add	r5, t1
	mul	r2, t0
	add	r2, r5
	add	r3, r4
	add	r3, r6
	mov	r4, r2
	div	r4, 8388608
	rem	r4, 2
	mul	r4, 8388608
add	r3, -127
	jz	r4, .LBB0_22
	jmp	.LBB0_21
.LBB0_21:
add	r3, 1
	jmp	.LBB0_23
.LBB0_22:
	mul	r2, 2
	mov	r4, r1
	div	r4, 1073741824
	div	r4, 2
	sub	r2, r4
	mul	r1, 2
.LBB0_23:
	mov	r4, 255
	jl	r3, r4, .LBB0_25
	jmp	.LBB0_24
.LBB0_24:
add	r0, 2139095040
	mov	rax, r0
	jmp	.LBB0_35
.LBB0_25:
	mov	r4, 0
	jg	r3, r4, .LBB0_29
	jmp	.LBB0_26
.LBB0_26:
	mov	r4, 1
	sub	r4, r3
	mov	r5, 31
	jg	r4, r5, .LBB0_28
	jmp	.LBB0_27
.LBB0_27:
add	r3, 31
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
	rem	r3, 2
add	r3, 1
	mul	r3, r6
	mov	r5, r1
	mul	r5, r3
	inline execute store success score r5 vm_regs unless score r5 vm_regs matches 0
	mul	r3, r2
	mov	r6, r1
	div	r6, 1073741824
	div	r6, 2
	mov	r7, 0
	sub	r7, r6
	mov	r6, r4
	div	r6, 4
	rem	r6, 2
	mul	r6, 15
add	r6, 1
	mov	t0, r4
	div	t0, 2
	rem	t0, 2
	mul	t0, 3
add	t0, 1
	mul	t0, r6
	mov	r6, r4
	div	r6, 8
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mul	r6, t0
	mov	t0, r4
	div	t0, 16
	rem	t0, 2
	mul	t0, 65535
add	t0, 1
	mul	t0, r6
	mov	r6, -2147483648
	div	r6, t0
	rem	r4, 2
add	r4, 1
	div	r6, r4
	mul	r6, -2
	mul	r7, r6
	div	r1, t0
	div	r1, r4
	add	r1, r7
	add	r1, r3
	mov	r3, 0
	mov	r7, r1
	rem	r7, 2
	mul	r7, r5
	add	r1, r5
	sub	r1, r7
	mov	r5, r2
	div	r5, 1073741824
	div	r5, 2
	sub	r3, r5
	mul	r3, r6
	div	r2, t0
	div	r2, r4
	add	r2, r3
	jmp	.LBB0_30
.LBB0_28:
	mov	rax, r0
	jmp	.LBB0_35
.LBB0_29:
	rem	r2, 8388608
	mul	r3, 8388608
	add	r2, r3
.LBB0_30:
	mov	r3, r2
	add	r3, r0
	div	r0, 1073741824
	div	r0, 2
	mov	rax, r2
	div	rax, 1073741824
	div	rax, 2
	mul	rax, r0
	mul	rax, -2147483648
	mov	r0, r1
add	r0, -2147483648
	mov	r4, 1
	add	rax, r3
	jl	r0, r4, .LBB0_32
	jmp	.LBB0_31
.LBB0_31:
add	rax, 1
	jmp	.LBB0_34
.LBB0_32:
	mov	r0, -2147483648
	jne	r1, r0, .LBB0_34
	jmp	.LBB0_33
.LBB0_33:
	rem	r2, 2
	add	rax, r2
.LBB0_34:
.LBB0_35:
	ret
// -- End function
