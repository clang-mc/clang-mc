cabi 2
#include "_ll_std"

// -- Begin function __udivdi3
__udivdi3:                              // @__udivdi3
// %bb.0:
	inline execute store success score r6 vm_regs unless score r3 vm_regs matches 0
	inline execute store success score r7 vm_regs unless score r2 vm_regs matches 0
	add	r7, r6
	mov	r4, 64
	mov	r5, 64
	jz	r7, .LBB0_2
	jmp	.LBB0_1
.LBB0_1:
	inline execute store success score r5 vm_regs if score r2 vm_regs matches 65536..
	mov	r7, r5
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
	mul	r5, 16
	add	r5, r7
	add	r5, t1
	add	r5, t2
	add	r5, t0
	inline execute store success score r7 vm_regs unless score r2 vm_regs matches 0..
	inline execute store success score t0 vm_regs if score r3 vm_regs matches 65536..
	mul	r7, 31
	mov	t1, t0
	mul	t1, 65535
add	t1, 1
	mov	t2, r3
	div	t2, t1
	inline execute store success score t1 vm_regs if score t2 vm_regs matches 256..
	add	r7, r5
	mov	r5, t1
	mul	r5, 255
add	r5, 1
	div	t2, r5
	inline execute store success score r5 vm_regs if score t2 vm_regs matches 16..
	mov	t3, 63
	mov	t4, r5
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
	mul	r5, 4
	mul	t1, 8
	mul	t0, 16
	add	t0, t1
	add	t0, r5
	add	t0, t4
	add	t0, r7
	inline execute store success score r5 vm_regs unless score r3 vm_regs matches 0..
	mul	r5, 31
	add	r5, t0
	add	r5, t3
	mov	r7, 31
	sub	r7, r5
	mul	r6, r7
	add	r6, t3
	mov	r5, r6
.LBB0_2:
	inline execute store success score r7 vm_regs unless score r0 vm_regs matches 0
	inline execute store success score r6 vm_regs unless score r1 vm_regs matches 0
	add	r7, r6
	jz	r7, .LBB0_4
	jmp	.LBB0_3
.LBB0_3:
	inline execute store success score r4 vm_regs if score r0 vm_regs matches 65536..
	mov	r7, r4
	mul	r7, 65535
add	r7, 1
	mov	t0, r0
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
	mul	r4, 16
	add	r4, r7
	add	r4, t1
	add	r4, t2
	add	r4, t0
	inline execute store success score r7 vm_regs unless score r0 vm_regs matches 0..
	inline execute store success score t0 vm_regs if score r1 vm_regs matches 65536..
	mul	r7, 31
	mov	t1, t0
	mul	t1, 65535
add	t1, 1
	mov	t2, r1
	div	t2, t1
	inline execute store success score t1 vm_regs if score t2 vm_regs matches 256..
	add	r7, r4
	mov	r4, t1
	mul	r4, 255
add	r4, 1
	div	t2, r4
	inline execute store success score r4 vm_regs if score t2 vm_regs matches 16..
	mov	t3, 63
	mov	t4, r4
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
	mul	r4, 4
	mul	t1, 8
	mul	t0, 16
	add	t0, t1
	add	t0, r4
	add	t0, t4
	add	t0, r7
	inline execute store success score r4 vm_regs unless score r1 vm_regs matches 0..
	mul	r4, 31
	add	r4, t0
	add	r4, t3
	mov	r7, 31
	sub	r7, r4
	mul	r6, r7
	add	r6, t3
	mov	r4, r6
.LBB0_4:
	mov	t3, r5
	sub	t3, r4
	mov	rax, 0
	mov	r6, t3
add	r6, -2147483648
	mov	r7, -2147483585
	mov	t0, 0
	jg	r6, r7, .LBB0_11
	jmp	.LBB0_5
.LBB0_5:
	mov	t1, 63
	mov	rax, r0
	mov	t0, r1
	je	t3, t1, .LBB0_11
	jmp	.LBB0_6
.LBB0_6:
	mov	t0, t3
add	t0, 1
	mov	r7, r1
	div	r7, 1073741824
	div	r7, 2
	mov	r6, 0
	mov	t4, 0
	sub	t4, r7
	mov	r7, t0
	div	r7, 4
	rem	r7, 2
	mul	r7, 15
add	r7, 1
	mov	t2, t0
	div	t2, 2
	rem	t2, 2
	mul	t2, 3
add	t2, 1
	mul	t2, r7
	mov	r7, t0
	div	r7, 8
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mul	r7, t2
	mov	t5, t0
	div	t5, 16
	rem	t5, 2
	mul	t5, 65535
add	t5, 1
	mul	t5, r7
	mov	t6, -2147483648
	div	t6, t5
	mov	t7, t0
	rem	t7, 2
add	t7, 1
	div	t6, t7
	mul	t6, -2
	mul	t4, t6
	mov	t2, r1
	div	t2, t5
	div	t2, t7
	add	t2, t4
	mov	r7, 0
	sub	r7, t2
	div	t0, 32
	mul	r7, t0
	add	r7, t2
	mov	t4, r0
	div	t4, 1073741824
	div	t4, 2
	mov	rax, r1
	sub	rax, t4
	mul	rax, t6
	mov	t4, r0
	div	t4, t5
	div	t4, t7
	add	t4, rax
	sub	t2, t4
	mul	t2, t0
	sub	t1, t3
	add	t2, t4
	mov	t0, t1
	div	t0, 4
	rem	t0, 2
	mul	t0, 15
add	t0, 1
	mov	t3, t1
	div	t3, 2
	rem	t3, 2
	mul	t3, 3
add	t3, 1
	mul	t3, t0
	mov	t0, t1
	div	t0, 8
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mul	t0, t3
	mov	t3, t1
	div	t3, 16
	rem	t3, 2
	mul	t3, 65535
add	t3, 1
	mul	t3, t0
	mov	t0, t1
	rem	t0, 2
	mov	t4, 2
	sub	t4, t0
add	t0, 1
	mul	t0, t3
	mul	r1, t0
	mov	t5, 1073741824
	mov	t6, r0
	div	t6, 2
	div	t5, t3
	mov	t3, t6
	div	t3, 1073741824
	mul	t3, -2147483648
	sub	t6, t3
	div	t6, t5
	div	t6, t4
	add	t6, r1
	mul	t0, r0
	div	t1, 32
	mov	r0, 0
	sub	r0, t0
	mul	r0, t1
	add	r0, t0
	sub	t0, t6
	mul	t0, t1
	add	t0, t6
	sub	r4, r5
add	r4, -1
	mov	r1, r2
add	r1, -2147483648
	mov	r5, 1
	mov	rax, 0
	mov	t1, t2
.LBB0_7:                                // =>This Inner Loop Header: Depth=1
	mul	t1, 2
	mov	t3, t0
	div	t3, 1073741824
	div	t3, 2
	sub	t1, t3
	div	t2, 1073741824
	div	t2, 2
	mul	r7, 2
	sub	r7, t2
	mov	t2, r3
	sub	t2, r7
	mov	t3, r1
	sub	t3, t1
add	t3, -1
	inline execute store success score t3 vm_regs if score t3 vm_regs < r1 vm_regs
	add	t3, t2
add	t3, -1
	mov	t2, r2
	mov	t4, r3
	jl	t3, r6, .LBB0_9
	jmp	.LBB0_8
.LBB0_8:                                //   in Loop: Header=BB0_7 Depth=1
	mov	t2, 0
	mov	t4, 0
.LBB0_9:                                //   in Loop: Header=BB0_7 Depth=1
	mov	t5, r0
	div	t5, 1073741824
	div	t5, 2
	mul	t0, 2
	sub	t0, t5
	mul	r0, 2
	add	r0, rax
	add	t0, r6
	div	t3, 1073741824
	div	t3, 2
	mov	rax, 0
	sub	rax, t3
	mov	t3, t2
add	t3, -2147483648
	mov	t5, t1
add	t5, -2147483648
	inline execute store success score t3 vm_regs if score t5 vm_regs < t3 vm_regs
	sub	r7, t4
	sub	t1, t2
add	r4, 1
	inline execute store success score t4 vm_regs if score r4 vm_regs matches 0
	sub	r7, t3
	mov	t2, t1
	jne	t4, r5, .LBB0_7
	jmp	.LBB0_10
.LBB0_10:
	mov	r1, r0
	div	r1, 1073741824
	div	r1, 2
	mul	t0, 2
	sub	t0, r1
	mul	r0, 2
	add	rax, r0
.LBB0_11:
	ret
// -- End function
