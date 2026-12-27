cabi 2
#include "_ll_std"

// -- Begin function __umodsi3
__umodsi3:                              // @__umodsi3
// %bb.0:
	mov	r2, 32
	mov	r3, 32
	jz	r1, .LBB0_2
// %bb.1:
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
// %bb.3:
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
	jle	r4, -2147483617, .LBB0_6
// %bb.5:
	mov	rax, r0
	ret
.LBB0_6:
	mov	rax, 0
	je	r6, 31, .LBB0_9
// %bb.7:
	mov	r5, r6
add	r5, 1
	mov	r7, r0
	div	r7, 1073741824
	div	r7, 2
	mov	r4, 0
	mov	t0, 0
	sub	t0, r7
	mov	r7, r5
	div	r7, 4
	rem	r7, 2
	mul	r7, 15
add	r7, 1
	mov	t1, r5
	div	t1, 2
	rem	t1, 2
	mul	t1, 3
add	t1, 1
	mul	t1, r7
	mov	r7, r5
	div	r7, 8
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mul	r7, t1
	mov	t1, r5
	div	t1, 16
	rem	t1, 2
	mul	t1, 65535
add	t1, 1
	mul	t1, r7
	mov	r7, -2147483648
	div	r7, t1
	rem	r5, 2
add	r5, 1
	div	r7, r5
	mul	r7, t0
	mul	r7, 2
	mov	rax, r0
	div	rax, t1
	div	rax, r5
	mov	r5, 31
	sub	r5, r6
	sub	rax, r7
	mov	r6, r5
	div	r6, 4
	rem	r6, 2
	mul	r6, 15
add	r6, 1
	mov	r7, r5
	div	r7, 2
	rem	r7, 2
	mul	r7, 3
add	r7, 1
	mul	r7, r6
	mov	r6, r5
	div	r6, 8
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mul	r6, r7
	mov	r7, r5
	div	r7, 16
	rem	r7, 2
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	rem	r5, 2
add	r5, 1
	mul	r5, r7
	mul	r5, r0
	sub	r2, r3
add	r2, -1
.LBB0_8:                                // =>This Inner Loop Header: Depth=1
	mul	rax, 2
	mov	r0, r5
	div	r0, 1073741824
	div	r0, 2
	sub	rax, r0
	mul	r5, 2
	add	r5, r4
	mov	r0, r1
	sub	r0, rax
add	r0, -1
	mov	r3, r1
	inline execute if score r0 vm_regs matches 0.. run scoreboard players set r3 vm_regs 0
	div	r0, 1073741824
	div	r0, 2
	mov	r4, 0
	sub	r4, r0
add	r2, 1
	inline execute store success score r0 vm_regs if score r2 vm_regs matches 0
	sub	rax, r3
	jne	r0, 1, .LBB0_8
.LBB0_9:
	ret
// -- End function
