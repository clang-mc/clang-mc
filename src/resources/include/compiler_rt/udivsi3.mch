cabi 2
#include "_ll_std"

// -- Begin function __udivsi3
__udivsi3:                              // @__udivsi3
// %bb.0:
	jz	r1, .LBB0_11
// %bb.1:
	mov	r2, r1
add	r2, -2147483648
	mov	r3, r0
add	r3, -2147483648
	mov	rax, 0
	jge	r3, r2, .LBB0_2
.LBB0_10:
	ret
.LBB0_11:
	mov	rax, 0
	ret
.LBB0_2:
	jne	r1, 1, .LBB0_4
// %bb.3:
	mov	rax, r0
	ret
.LBB0_4:
	mov	r3, 0
	jmp	.LBB0_5
.LBB0_6:                                //   in Loop: Header=BB0_5 Depth=1
	mov	r5, 1
	mov	r6, r1
	mov	r7, 0
.LBB0_9:                                //   in Loop: Header=BB0_5 Depth=1
	mov	r4, r6
add	r4, -2147483648
	mov	t0, r0
add	t0, -2147483648
	inline execute store success score r4 vm_regs if score t0 vm_regs < r4 vm_regs
	sub	r3, r7
	sub	r3, r4
	sub	r0, r6
	inline execute store success score r4 vm_regs unless score r3 vm_regs matches ..-1
	mov	r6, r0
add	r6, -2147483648
	inline execute store success score r6 vm_regs if score r6 vm_regs >= r2 vm_regs
	inline execute if score r3 vm_regs matches 0 run scoreboard players operation r4 vm_regs = r6 vm_regs
	add	rax, r5
	jz	r4, .LBB0_10
.LBB0_5:                                // =>This Loop Header: Depth=1
                                        //     Child Loop BB0_8 Depth 2
	mov	r4, r3
	div	r4, 2
	mov	r5, r4
	div	r5, 1073741824
	mul	r5, -2147483648
	mov	r6, r0
	div	r6, 2
	sub	r4, r5
	mov	r5, r6
	div	r5, 1073741824
	mul	r5, -2147483648
	sub	r6, r5
	mov	t0, r3
	mul	t0, -2147483648
	add	t0, r6
add	t0, -2147483648
	inline execute store success score r5 vm_regs if score t0 vm_regs < r2 vm_regs
	inline execute store success score r6 vm_regs unless score r4 vm_regs matches 0..
	inline execute if score r4 vm_regs matches 0 run scoreboard players operation r6 vm_regs = r5 vm_regs
	jnz	r6, .LBB0_6
// %bb.7:                               //   in Loop: Header=BB0_5 Depth=1
	mov	r7, 0
	mov	r5, 1
	mov	r6, r1
.LBB0_8:                                //   Parent Loop BB0_5 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	t1, r6
	div	t1, 1073741824
	div	t1, 2
	mul	r7, 2
	mul	r6, 2
	sub	r7, t1
	mov	t1, r6
add	t1, -2147483648
	inline execute store success score t1 vm_regs if score t1 vm_regs <= t0 vm_regs
	inline execute store success score t2 vm_regs if score r7 vm_regs <= r4 vm_regs
	inline execute if score r7 vm_regs = r4 vm_regs run scoreboard players operation t2 vm_regs = t1 vm_regs
	mul	r5, 2
	jnz	t2, .LBB0_8
	jmp	.LBB0_9
// -- End function
