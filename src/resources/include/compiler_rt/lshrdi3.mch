cabi 2
#include "_ll_std"

// -- Begin function __lshrdi3
__lshrdi3:                              // @__lshrdi3
// %bb.0:
	mov	r3, r2
	div	r3, 32
	rem	r3, 2
	mul	r3, 32
	mov	rax, r1
	jnz	r3, .LBB0_1
// %bb.2:
	jz	r2, .LBB0_3
// %bb.4:
	mov	r1, rax
	div	r1, 1073741824
	div	r1, 2
	mov	r3, 0
	sub	r3, r1
	mov	r1, r2
	div	r1, 4
	rem	r1, 2
	mul	r1, 15
add	r1, 1
	mov	r4, r2
	div	r4, 2
	rem	r4, 2
	mul	r4, 3
add	r4, 1
	mul	r4, r1
	mov	r1, r2
	div	r1, 8
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mul	r1, r4
	mov	r4, r2
	div	r4, 16
	rem	r4, 2
	mul	r4, 65535
add	r4, 1
	mul	r4, r1
	mov	r1, -2147483648
	div	r1, r4
	rem	r2, 2
add	r2, 1
	div	r1, r2
	mul	r1, -2
	mul	r3, r1
	mov	t0, rax
	div	t0, r4
	div	t0, r2
	add	t0, r3
	mov	r3, r0
	div	r3, 1073741824
	div	r3, 2
	sub	rax, r3
	mul	rax, r1
	div	r0, r4
	div	r0, r2
	add	rax, r0
	ret
.LBB0_1:
add	r2, -32
	mov	r0, rax
	div	r0, 1073741824
	div	r0, 2
	mov	t0, 0
	mov	r1, 0
	sub	r1, r0
	mov	r0, r2
	div	r0, 4
	rem	r0, 2
	mul	r0, 15
add	r0, 1
	mov	r3, r2
	div	r3, 2
	rem	r3, 2
	mul	r3, 3
add	r3, 1
	mul	r3, r0
	mov	r0, r2
	div	r0, 8
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mul	r0, r3
	mov	r3, r2
	div	r3, 16
	rem	r3, 2
	mul	r3, 65535
add	r3, 1
	mul	r3, r0
	mov	r0, -2147483648
	div	r0, r3
	rem	r2, 2
add	r2, 1
	div	r0, r2
	mul	r0, r1
	mul	r0, 2
	div	rax, r3
	div	rax, r2
	sub	rax, r0
	ret
.LBB0_3:
	mov	t0, rax
	mov	rax, r0
	ret
// -- End function
