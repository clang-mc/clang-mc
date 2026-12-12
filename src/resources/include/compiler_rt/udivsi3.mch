cabi 2
#include "_ll_std"

// -- Begin function __udivsi3
__udivsi3:                              // @__udivsi3
// %bb.0:
	mov	rax, 0
	jz	r1, .LBB0_8
	jmp	.LBB0_1
.LBB0_1:
	mov	r2, r1
add	r2, -2147483648
	mov	r3, r0
add	r3, -2147483648
	jl	r3, r2, .LBB0_8
	jmp	.LBB0_2
.LBB0_2:
	mov	r3, 1
	mov	rax, r0
	je	r1, r3, .LBB0_8
	jmp	.LBB0_3
.LBB0_3:
	mov	rax, 0
	mov	r3, 0
.LBB0_4:                                // =>This Loop Header: Depth=1
                                        //     Child Loop BB0_6 Depth 2
	mov	r5, r3
	div	r5, 2
	mov	r4, r5
	div	r4, 1073741824
	mul	r4, -2147483648
	mov	r7, r0
	div	r7, 2
	sub	r5, r4
	mov	r4, r7
	div	r4, 1073741824
	mul	r4, -2147483648
	sub	r7, r4
	mov	r6, r3
	mul	r6, -2147483648
	add	r6, r7
	mov	r4, 1
add	r6, -2147483648
	inline execute store success score r7 vm_regs if score r6 vm_regs < r2 vm_regs
	inline execute store success score t0 vm_regs unless score r5 vm_regs matches 0..
	sub	r7, t0
	inline execute store success score t1 vm_regs if score r5 vm_regs matches 0
	mul	t1, r7
	add	t1, t0
	mov	r7, r1
	mov	t0, 0
	jnz	t1, .LBB0_7
	jmp	.LBB0_5
.LBB0_5:                                //   in Loop: Header=BB0_4 Depth=1
	mov	r7, r1
.LBB0_6:                                //   Parent Loop BB0_4 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	t1, r7
	div	t1, 1073741824
	div	t1, 2
	mul	t0, 2
	mul	r7, 2
	sub	t0, t1
	mov	t1, r7
add	t1, -2147483648
	inline execute store success score t1 vm_regs if score t1 vm_regs <= r6 vm_regs
	inline execute store success score t2 vm_regs if score t0 vm_regs <= r5 vm_regs
	sub	t1, t2
	inline execute store success score t3 vm_regs if score t0 vm_regs = r5 vm_regs
	mul	t3, t1
	add	t3, t2
	mul	r4, 2
	jnz	t3, .LBB0_6
	jmp	.LBB0_7
.LBB0_7:                                //   in Loop: Header=BB0_4 Depth=1
	mov	r5, r7
add	r5, -2147483648
	mov	r6, r0
add	r6, -2147483648
	inline execute store success score r5 vm_regs if score r6 vm_regs < r5 vm_regs
	sub	r3, t0
	sub	r3, r5
	sub	r0, r7
	inline execute store success score r5 vm_regs unless score r3 vm_regs matches ..-1
	mov	r6, r0
add	r6, -2147483648
	inline execute store success score r6 vm_regs if score r6 vm_regs >= r2 vm_regs
	sub	r6, r5
	inline execute store success score r7 vm_regs if score r3 vm_regs matches 0
	mul	r7, r6
	add	r7, r5
	add	rax, r4
	jnz	r7, .LBB0_4
	jmp	.LBB0_8
.LBB0_8:
	ret
// -- End function
