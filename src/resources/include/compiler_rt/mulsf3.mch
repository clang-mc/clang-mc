cabi 2
#include "_ll_std"

// -- Begin function __mulsf3
__mulsf3:                               // @__mulsf3
// %bb.0:
	mov	rax, r0
	mov	r3, r0
	div	r3, 8388608
	rem	r3, 256
	mov	r4, r1
	div	r4, 8388608
	rem	r4, 256
	mov	r7, r0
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
	rem	r5, 8388608
	jl	r6, 2147483394, .LBB0_4
// %bb.1:
	mov	t1, r4
add	t1, -255
add	t1, -2147483648
	mov	r6, 0
	jle	t1, 2147483393, .LBB0_4
.LBB0_2:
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
	jnz	r4, .LBB0_6
// %bb.3:
	mul	r2, 2
	mov	r4, r1
	div	r4, 1073741824
	div	r4, 2
	sub	r2, r4
	mul	r1, 2
	jl	r3, 255, .LBB0_7
	jmp	.LBB0_23
.LBB0_4:
	mov	t1, rax
	sub	t1, r7
	jl	t1, 2139095041, .LBB0_9
// %bb.5:
	mov	r0, rax
	div	r0, 4194304
	rem	r0, 2
	mul	r0, 4194304
	sub	rax, r0
add	rax, 4194304
	ret
.LBB0_6:
add	r3, 1
	jge	r3, 255, .LBB0_23
.LBB0_7:
	jle	r3, 0, .LBB0_14
// %bb.8:
	rem	r2, 8388608
	mul	r3, 8388608
	jmp	.LBB0_16
.LBB0_9:
	mov	r7, r1
	sub	r7, t0
	jl	r7, 2139095041, .LBB0_11
// %bb.10:
	mov	r0, r1
	div	r0, 4194304
	rem	r0, 2
	mul	r0, 4194304
	sub	r1, r0
add	r1, 4194304
	mov	rax, r1
	ret
.LBB0_11:
	jne	t1, 2139095040, .LBB0_21
// %bb.12:
	jz	r7, .LBB0_13
.LBB0_23:
add	r0, 2139095040
.LBB0_32:
	mov	rax, r0
	ret
.LBB0_14:
	mov	r4, 1
	sub	r4, r3
	jg	r4, 31, .LBB0_32
// %bb.15:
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
.LBB0_16:
	add	r2, r3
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
	add	rax, r3
	jl	r0, 1, .LBB0_18
// %bb.17:
add	rax, 1
	ret
.LBB0_18:
	jne	r1, -2147483648, .LBB0_20
// %bb.19:
	rem	r2, 2
	add	rax, r2
.LBB0_20:
	ret
.LBB0_21:
	jne	r7, 2139095040, .LBB0_25
// %bb.22:
	jnz	t1, .LBB0_23
.LBB0_13:
	mov	rax, 2143289344
	ret
.LBB0_25:
	jz	t1, .LBB0_32
// %bb.26:
	jz	r7, .LBB0_32
// %bb.27:
	mov	r6, 0
	jg	t1, 8388607, .LBB0_29
// %bb.28:
	inline execute store success score r1 vm_regs if score r2 vm_regs matches 65536..
	mov	r6, r1
	mul	r6, 65535
add	r6, 1
	mov	t0, r2
	div	t0, r6
	inline execute store success score r6 vm_regs if score t0 vm_regs matches 256..
	mov	t1, r6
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
	mul	r6, 8
	mul	r1, 16
	add	r1, r6
	add	r1, t1
	add	r1, t2
	add	r1, t0
	inline execute store success score r6 vm_regs unless score r2 vm_regs matches 0..
	mul	r6, 31
	add	r6, r1
	mov	r1, 23
	sub	r1, r6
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
add	r6, -22
.LBB0_29:
	jg	r7, 8388607, .LBB0_2
// %bb.30:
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
	jmp	.LBB0_2
// -- End function
