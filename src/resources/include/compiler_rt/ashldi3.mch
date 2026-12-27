cabi 2
#include "_ll_std"

// -- Begin function __ashldi3
__ashldi3:                              // @__ashldi3
// %bb.0:
	mov	r3, r2
	div	r3, 32
	rem	r3, 2
	mul	r3, 32
	jnz	r3, .LBB0_1
// %bb.2:
	jz	r2, .LBB0_3
// %bb.4:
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
	rem	r2, 2
	mul	r4, r3
	mov	r3, r2
add	r3, 1
	mul	r3, r4
	mov	rax, r0
	div	r0, 2
	mul	rax, r3
	mov	r5, r0
	div	r5, 1073741824
	mul	r5, -2147483648
	sub	r0, r5
	mov	r5, 1073741824
	div	r5, r4
	div	r0, r5
	mov	r4, 2
	sub	r4, r2
	div	r0, r4
	mul	r1, r3
	add	r0, r1
	mov	t0, r0
	ret
.LBB0_1:
add	r2, -32
	mov	r1, r2
	div	r1, 4
	rem	r1, 2
	mul	r1, 15
add	r1, 1
	mov	r3, r2
	div	r3, 2
	rem	r3, 2
	mul	r3, 3
add	r3, 1
	mul	r3, r1
	mov	r1, r2
	div	r1, 8
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mul	r1, r3
	mov	r3, r2
	div	r3, 16
	rem	r3, 2
	mul	r3, 65535
add	r3, 1
	mul	r3, r1
	rem	r2, 2
add	r2, 1
	mul	r2, r3
	mul	r0, r2
	mov	rax, 0
	mov	t0, r0
	ret
.LBB0_3:
	mov	rax, r0
	mov	t0, r1
	ret
// -- End function
