cabi 2
#include "_ll_std"

// -- Begin function __umodsi3
__umodsi3:                              // @__umodsi3
// %bb.0:
	mov	r2, 32
	mov	r3, 32
	jz	r1, .LBB0_2
	jmp	.LBB0_1
.LBB0_1:
	inline execute store success score r3 vm_regs if score r1 vm_regs matches 65536..
	mov	r4, r3
	mul	r4, 65535
add	r4, 1
	mov	r5, r1
	div	r5, r4
	inline execute store success score r4 vm_regs if score r5 vm_regs matches 256..
	mov	r6, r4
	mul	r6, 255
add	r6, 1
	div	r5, r6
	inline execute store success score r6 vm_regs if score r5 vm_regs matches 16..
	mov	r7, r6
	mul	r7, 15
add	r7, 1
	div	r5, r7
	inline execute store success score r7 vm_regs if score r5 vm_regs matches 4..
	mov	t0, r7
	mul	t0, 3
add	t0, 1
	div	r5, t0
	inline execute store success score r5 vm_regs if score r5 vm_regs matches 2..
	mul	r7, 2
	mul	r6, 4
	mul	r4, 8
	mul	r3, 16
	add	r3, r4
	add	r3, r6
	add	r3, r7
	add	r3, r5
	inline execute store success score r4 vm_regs unless score r1 vm_regs matches 0..
	mul	r4, 31
	add	r4, r3
	mov	r3, 31
	sub	r3, r4
.LBB0_2:
	jz	r0, .LBB0_4
	jmp	.LBB0_3
.LBB0_3:
	inline execute store success score r2 vm_regs if score r0 vm_regs matches 65536..
	mov	r4, r2
	mul	r4, 65535
add	r4, 1
	mov	r5, r0
	div	r5, r4
	inline execute store success score r4 vm_regs if score r5 vm_regs matches 256..
	mov	r6, r4
	mul	r6, 255
add	r6, 1
	div	r5, r6
	inline execute store success score r6 vm_regs if score r5 vm_regs matches 16..
	mov	r7, r6
	mul	r7, 15
add	r7, 1
	div	r5, r7
	inline execute store success score r7 vm_regs if score r5 vm_regs matches 4..
	mov	t0, r7
	mul	t0, 3
add	t0, 1
	div	r5, t0
	inline execute store success score r5 vm_regs if score r5 vm_regs matches 2..
	mul	r7, 2
	mul	r6, 4
	mul	r4, 8
	mul	r2, 16
	add	r2, r4
	add	r2, r6
	add	r2, r7
	add	r2, r5
	inline execute store success score r4 vm_regs unless score r0 vm_regs matches 0..
	mul	r4, 31
	add	r4, r2
	mov	r2, 31
	sub	r2, r4
.LBB0_4:
	mov	r6, r3
	sub	r6, r2
	mov	r4, r6
add	r4, -2147483648
	mov	r5, -2147483617
	mov	rax, r0
	jg	r4, r5, .LBB0_10
	jmp	.LBB0_5
.LBB0_5:
	mov	r4, 31
	mov	rax, 0
	je	r6, r4, .LBB0_10
	jmp	.LBB0_6
.LBB0_6:
	mov	r7, r6
add	r7, 1
	mov	t0, r0
	div	t0, 1073741824
	div	t0, 2
	mov	r5, 0
	mov	t1, 0
	sub	t1, t0
	mov	t0, r7
	div	t0, 4
	rem	t0, 2
	mul	t0, 15
add	t0, 1
	mov	t2, r7
	div	t2, 2
	rem	t2, 2
	mul	t2, 3
add	t2, 1
	mul	t2, t0
	mov	t0, r7
	div	t0, 8
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mul	t0, t2
	mov	t2, r7
	div	t2, 16
	rem	t2, 2
	mul	t2, 65535
add	t2, 1
	mul	t2, t0
	mov	t0, -2147483648
	div	t0, t2
	rem	r7, 2
add	r7, 1
	div	t0, r7
	mul	t0, t1
	mul	t0, 2
	mov	rax, r0
	div	rax, t2
	div	rax, r7
	sub	r4, r6
	sub	rax, t0
	mov	r6, r4
	div	r6, 4
	rem	r6, 2
	mul	r6, 15
add	r6, 1
	mov	r7, r4
	div	r7, 2
	rem	r7, 2
	mul	r7, 3
add	r7, 1
	mul	r7, r6
	mov	r6, r4
	div	r6, 8
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mul	r6, r7
	mov	r7, r4
	div	r7, 16
	rem	r7, 2
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	rem	r4, 2
add	r4, 1
	mul	r4, r7
	mul	r4, r0
	sub	r2, r3
add	r2, -1
	mov	r0, 1
	mov	r3, 0
.LBB0_7:                                // =>This Inner Loop Header: Depth=1
	mul	rax, 2
	mov	r6, r4
	div	r6, 1073741824
	div	r6, 2
	sub	rax, r6
	mov	r7, r1
	sub	r7, rax
add	r7, -1
	mov	r6, r1
	jl	r7, r5, .LBB0_9
	jmp	.LBB0_8
.LBB0_8:                                //   in Loop: Header=BB0_7 Depth=1
	mov	r6, 0
.LBB0_9:                                //   in Loop: Header=BB0_7 Depth=1
	mul	r4, 2
	add	r4, r3
	div	r7, 1073741824
	div	r7, 2
	mov	r3, 0
	sub	r3, r7
add	r2, 1
	inline execute store success score r7 vm_regs if score r2 vm_regs matches 0
	sub	rax, r6
	jne	r7, r0, .LBB0_7
	jmp	.LBB0_10
.LBB0_10:
	ret
// -- End function
