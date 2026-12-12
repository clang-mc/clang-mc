cabi 2
#include "_ll_std"

// -- Begin function __lshrdi3
__lshrdi3:                              // @__lshrdi3
// %bb.0:
	mov	r3, r2
	div	r3, 32
	rem	r3, 2
	mul	r3, 32
	mov	rax, r0
	jz	r3, .LBB0_2
	jmp	.LBB0_1
.LBB0_1:
add	r2, -32
	mov	r0, r1
	div	r0, 1073741824
	div	r0, 2
	mov	r3, 0
	sub	r3, r0
	mov	r0, r2
	div	r0, 4
	rem	r0, 2
	mul	r0, 15
add	r0, 1
	mov	r4, r2
	div	r4, 2
	rem	r4, 2
	mul	r4, 3
add	r4, 1
	mul	r4, r0
	mov	r0, r2
	div	r0, 8
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mul	r0, r4
	mov	r4, r2
	div	r4, 16
	rem	r4, 2
	mul	r4, 65535
add	r4, 1
	mul	r4, r0
	mov	r0, -2147483648
	div	r0, r4
	rem	r2, 2
add	r2, 1
	div	r0, r2
	mul	r0, r3
	div	r1, r4
	div	r1, r2
	mul	r0, 2
	mov	rax, r1
	sub	rax, r0
	mov	r1, 0
	jmp	.LBB0_4
.LBB0_2:
	jz	r2, .LBB0_5
	jmp	.LBB0_3
.LBB0_3:
	mov	r0, r1
	div	r0, 1073741824
	div	r0, 2
	mov	r3, 0
	sub	r3, r0
	mov	r0, r2
	div	r0, 4
	rem	r0, 2
	mul	r0, 15
add	r0, 1
	mov	r4, r2
	div	r4, 2
	rem	r4, 2
	mul	r4, 3
add	r4, 1
	mul	r4, r0
	mov	r0, r2
	div	r0, 8
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mul	r0, r4
	mov	r4, r2
	div	r4, 16
	rem	r4, 2
	mul	r4, 65535
add	r4, 1
	mul	r4, r0
	mov	r0, -2147483648
	div	r0, r4
	rem	r2, 2
add	r2, 1
	div	r0, r2
	mul	r0, -2
	mul	r3, r0
	mov	r5, r1
	div	r5, r4
	div	r5, r2
	add	r5, r3
	mov	r3, rax
	div	r3, 1073741824
	div	r3, 2
	sub	r1, r3
	mul	r1, r0
	div	rax, r4
	div	rax, r2
	add	rax, r1
	mov	r1, r5
.LBB0_4:
.LBB0_5:
	mov	t0, r1
	ret
// -- End function
