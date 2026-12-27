cabi 2
#include "_ll_std"

// -- Begin function __floatunsidf
__floatunsidf:                          // @__floatunsidf
// %bb.0:
	jz	r0, .LBB0_2
// %bb.1:
	inline execute store success score r1 vm_regs if score r0 vm_regs matches 65536..
	mov	r2, r1
	mul	r2, 65535
add	r2, 1
	mov	r3, r0
	div	r3, r2
	inline execute store success score r2 vm_regs if score r3 vm_regs matches 256..
	mov	r4, r2
	mul	r4, 255
add	r4, 1
	div	r3, r4
	inline execute store success score r4 vm_regs if score r3 vm_regs matches 16..
	mov	r5, r4
	mul	r5, 15
add	r5, 1
	div	r3, r5
	inline execute store success score r5 vm_regs if score r3 vm_regs matches 4..
	mov	r6, r5
	mul	r6, 3
add	r6, 1
	div	r3, r6
	inline execute store success score r3 vm_regs if score r3 vm_regs matches 2..
	mul	r5, 2
	mul	r4, 4
	mul	r2, 8
	mul	r1, 16
	add	r1, r2
	add	r1, r4
	add	r1, r5
	add	r1, r3
	inline execute store success score r2 vm_regs unless score r0 vm_regs matches 0..
	mul	r2, 31
	add	r2, r1
	mov	r1, 31
	sub	r1, r2
	mov	r2, r1
	rem	r2, 32
	add	r2, r2
	sub	r2, r1
add	r2, 21
	mov	r3, r2
	div	r3, 4
	rem	r3, 2
	mul	r3, 15
add	r3, 1
	mov	r4, r2
	div	r4, 2
	rem	r4, 2
	mul	r4, 3
add	r4, 1
	mul	r4, r3
	mov	r3, r2
	div	r3, 8
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mul	r3, r4
	mov	r4, r2
	div	r4, 16
	rem	r4, 2
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	mov	r3, r2
	rem	r3, 2
	mov	r5, 2
	sub	r5, r3
add	r3, 1
	mul	r3, r4
	mul	r3, r0
	mov	rax, 0
	sub	rax, r3
	div	r2, 32
	mul	rax, r2
	add	rax, r3
	mov	r6, 1073741824
	div	r0, 2
	div	r6, r4
	mov	r4, r0
	div	r4, 1073741824
	mul	r4, -2147483648
	sub	r0, r4
	div	r0, r6
	div	r0, r5
	sub	r3, r0
	mul	r3, r2
	add	r3, r0
	mov	r0, r3
	div	r0, 1048576
	rem	r0, 2
	mul	r0, 1048576
	add	r0, r0
	sub	r3, r0
	mov	t0, 1054
	sub	t0, r1
	mul	t0, 1048576
	add	t0, r3
add	t0, 1048576
	ret
.LBB0_2:
	mov	rax, 0
	mov	t0, 0
	ret
// -- End function
