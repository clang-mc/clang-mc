cabi 2
#include "_ll_std"

// -- Begin function __umoddi3
__umoddi3:                              // @__umoddi3
// %bb.0:
	inline execute store success score r4 vm_regs unless score r3 vm_regs matches 0
	inline execute store success score r6 vm_regs unless score r2 vm_regs matches 0
	add	r6, r4
	mov	r4, 64
	mov	r5, 64
	jz	r6, .LBB0_2
// %bb.1:
	inline execute store success score r5 vm_regs if score r2 vm_regs matches 65536..
	mov	r6, r5
	mul	r6, 65535
add	r6, 1
	mov	r7, r2
	div	r7, r6
	inline execute store success score r6 vm_regs if score r7 vm_regs matches 256..
	mov	t0, r6
	mul	t0, 255
add	t0, 1
	div	r7, t0
	inline execute store success score t0 vm_regs if score r7 vm_regs matches 16..
	mov	t1, t0
	mul	t1, 15
add	t1, 1
	div	r7, t1
	inline execute store success score t1 vm_regs if score r7 vm_regs matches 4..
	mov	t2, t1
	mul	t2, 3
add	t2, 1
	div	r7, t2
	inline execute store success score r7 vm_regs if score r7 vm_regs matches 2..
	mul	t1, 2
	mul	t0, 4
	mul	r6, 8
	mul	r5, 16
	add	r5, r6
	add	r5, t0
	add	r5, t1
	add	r5, r7
	inline execute store success score r6 vm_regs unless score r2 vm_regs matches 0..
	inline execute store success score r7 vm_regs if score r3 vm_regs matches 65536..
	mul	r6, 31
	mov	t0, r7
	mul	t0, 65535
add	t0, 1
	mov	t1, r3
	div	t1, t0
	inline execute store success score t0 vm_regs if score t1 vm_regs matches 256..
	add	r6, r5
	mov	r5, t0
	mul	r5, 255
add	r5, 1
	div	t1, r5
	inline execute store success score t2 vm_regs if score t1 vm_regs matches 16..
	mov	r5, 63
	mov	t3, t2
	mul	t3, 15
add	t3, 1
	div	t1, t3
	inline execute store success score t3 vm_regs if score t1 vm_regs matches 4..
	sub	r5, r6
	mov	r6, t3
	mul	r6, 3
add	r6, 1
	div	t1, r6
	inline execute store success score r6 vm_regs if score t1 vm_regs matches 2..
	mul	t3, 2
	mul	t2, 4
	mul	t0, 8
	mul	r7, 16
	add	r7, t0
	add	r7, t2
	add	r7, t3
	add	r7, r6
	inline execute store success score r6 vm_regs unless score r3 vm_regs matches 0..
	mul	r6, 31
	add	r6, r7
	mov	r7, 31
	sub	r7, r6
	inline execute unless score r3 vm_regs matches 0 run scoreboard players operation r5 vm_regs = r7 vm_regs
.LBB0_2:
	inline execute store success score r6 vm_regs unless score r0 vm_regs matches 0
	inline execute store success score r7 vm_regs unless score r1 vm_regs matches 0
	add	r7, r6
	jz	r7, .LBB0_4
// %bb.3:
	inline execute store success score r4 vm_regs if score r0 vm_regs matches 65536..
	mov	r6, r4
	mul	r6, 65535
add	r6, 1
	mov	r7, r0
	div	r7, r6
	inline execute store success score r6 vm_regs if score r7 vm_regs matches 256..
	mov	t0, r6
	mul	t0, 255
add	t0, 1
	div	r7, t0
	inline execute store success score t0 vm_regs if score r7 vm_regs matches 16..
	mov	t1, t0
	mul	t1, 15
add	t1, 1
	div	r7, t1
	inline execute store success score t1 vm_regs if score r7 vm_regs matches 4..
	mov	t2, t1
	mul	t2, 3
add	t2, 1
	div	r7, t2
	inline execute store success score r7 vm_regs if score r7 vm_regs matches 2..
	mul	t1, 2
	mul	t0, 4
	mul	r6, 8
	mul	r4, 16
	add	r4, r6
	add	r4, t0
	add	r4, t1
	add	r4, r7
	inline execute store success score r6 vm_regs unless score r0 vm_regs matches 0..
	inline execute store success score r7 vm_regs if score r1 vm_regs matches 65536..
	mul	r6, 31
	mov	t0, r7
	mul	t0, 65535
add	t0, 1
	mov	t1, r1
	div	t1, t0
	inline execute store success score t0 vm_regs if score t1 vm_regs matches 256..
	add	r6, r4
	mov	r4, t0
	mul	r4, 255
add	r4, 1
	div	t1, r4
	inline execute store success score t2 vm_regs if score t1 vm_regs matches 16..
	mov	r4, 63
	mov	t3, t2
	mul	t3, 15
add	t3, 1
	div	t1, t3
	inline execute store success score t3 vm_regs if score t1 vm_regs matches 4..
	sub	r4, r6
	mov	r6, t3
	mul	r6, 3
add	r6, 1
	div	t1, r6
	inline execute store success score r6 vm_regs if score t1 vm_regs matches 2..
	mul	t3, 2
	mul	t2, 4
	mul	t0, 8
	mul	r7, 16
	add	r7, t0
	add	r7, t2
	add	r7, t3
	add	r7, r6
	inline execute store success score r6 vm_regs unless score r1 vm_regs matches 0..
	mul	r6, 31
	add	r6, r7
	mov	r7, 31
	sub	r7, r6
	inline execute unless score r1 vm_regs matches 0 run scoreboard players operation r4 vm_regs = r7 vm_regs
.LBB0_4:
	mov	t1, r5
	sub	t1, r4
	mov	r6, t1
add	r6, -2147483648
	jle	r6, -2147483585, .LBB0_6
// %bb.5:
	mov	rax, r0
	mov	t0, r1
	ret
.LBB0_6:
	mov	rax, 0
	mov	t0, 0
	jne	t1, 63, .LBB0_7
.LBB0_11:
	ret
.LBB0_7:
	mov	t2, t1
add	t2, 1
	mov	r7, r1
	div	r7, 1073741824
	div	r7, 2
	mov	r6, 0
	sub	t0, r7
	mov	r7, t2
	div	r7, 4
	rem	r7, 2
	mul	r7, 15
add	r7, 1
	mov	t3, t2
	div	t3, 2
	rem	t3, 2
	mul	t3, 3
add	t3, 1
	mul	t3, r7
	mov	r7, t2
	div	r7, 8
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mul	r7, t3
	mov	t3, t2
	div	t3, 16
	rem	t3, 2
	mul	t3, 65535
add	t3, 1
	mul	t3, r7
	mov	t4, -2147483648
	div	t4, t3
	mov	t5, t2
	rem	t5, 2
add	t5, 1
	div	t4, t5
	mul	t4, -2
	mul	t0, t4
	mov	r7, r1
	div	r7, t3
	div	r7, t5
	add	r7, t0
	mov	t0, 0
	sub	t0, r7
	div	t2, 32
	mul	t0, t2
	add	t0, r7
	mov	t6, r0
	div	t6, 1073741824
	div	t6, 2
	mov	t7, r1
	sub	t7, t6
	mul	t7, t4
	mov	t4, r0
	div	t4, t3
	div	t4, t5
	add	t4, t7
	sub	r7, t4
	mul	r7, t2
	mov	t2, 63
	sub	t2, t1
	add	r7, t4
	mov	t1, t2
	div	t1, 4
	rem	t1, 2
	mul	t1, 15
add	t1, 1
	mov	t3, t2
	div	t3, 2
	rem	t3, 2
	mul	t3, 3
add	t3, 1
	mul	t3, t1
	mov	t1, t2
	div	t1, 8
	rem	t1, 2
	mul	t1, 255
add	t1, 1
	mul	t1, t3
	mov	t3, t2
	div	t3, 16
	rem	t3, 2
	mul	t3, 65535
add	t3, 1
	mul	t3, t1
	mov	t1, t2
	rem	t1, 2
	mov	t4, 2
	sub	t4, t1
add	t1, 1
	mul	t1, t3
	mul	r1, t1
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
	mul	t1, r0
	div	t2, 32
	mov	r0, 0
	sub	r0, t1
	mul	r0, t2
	add	r0, t1
	mov	r1, t1
	sub	r1, t6
	mul	r1, t2
	add	r1, t6
	sub	r4, r5
add	r4, -1
	mov	r5, r2
add	r5, -2147483648
	mov	t1, 0
	mov	rax, r7
	jmp	.LBB0_8
.LBB0_10:                               //   in Loop: Header=BB0_8 Depth=1
	mov	t4, r0
	div	t4, 1073741824
	div	t4, 2
	mul	r1, 2
	sub	r1, t4
	mul	r0, 2
	add	r0, t1
	add	r1, r6
	div	t2, 1073741824
	div	t2, 2
	mov	t1, r6
	sub	t1, t2
	mov	t2, r7
add	t2, -2147483648
	mov	t4, rax
add	t4, -2147483648
	inline execute store success score t2 vm_regs if score t4 vm_regs < t2 vm_regs
	sub	t0, t3
	sub	rax, r7
add	r4, 1
	inline execute store success score t3 vm_regs if score r4 vm_regs matches 0
	sub	t0, t2
	mov	r7, rax
	je	t3, 1, .LBB0_11
.LBB0_8:                                // =>This Inner Loop Header: Depth=1
	mul	rax, 2
	mov	t2, r1
	div	t2, 1073741824
	div	t2, 2
	sub	rax, t2
	div	r7, 1073741824
	div	r7, 2
	mul	t0, 2
	sub	t0, r7
	mov	r7, r3
	sub	r7, t0
	mov	t2, r5
	sub	t2, rax
add	t2, -1
	inline execute store success score t2 vm_regs if score t2 vm_regs < r5 vm_regs
	add	t2, r7
add	t2, -1
	mov	r7, r2
	mov	t3, r3
	jl	t2, 0, .LBB0_10
// %bb.9:                               //   in Loop: Header=BB0_8 Depth=1
	mov	r7, 0
	mov	t3, 0
	jmp	.LBB0_10
// -- End function
