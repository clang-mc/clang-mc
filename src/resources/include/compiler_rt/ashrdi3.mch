cabi 2
#include "_ll_std"

// -- Begin function __ashrdi3
__ashrdi3:                              // @__ashrdi3
// %bb.0:
	mov	r3, r2
	div	r3, 32
	rem	r3, 2
	mul	r3, 32
	mov	rax, r0
	jz	r3, .LBB0_2
	jmp	.LBB0_1
.LBB0_1:
	mov	r0, r1
	div	r0, 1073741824
add	r2, -32
	div	r0, 2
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
	div	r1, r4
	rem	r2, 2
add	r2, 1
	mov	rax, r1
	div	rax, r2
	mov	r1, r0
	jmp	.LBB0_4
.LBB0_2:
	jz	r2, .LBB0_5
	jmp	.LBB0_3
.LBB0_3:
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
	mov	r0, r1
	div	r0, r3
	rem	r2, 2
add	r2, 1
	div	r0, r2
	mov	r4, rax
	div	r4, 1073741824
	div	r4, 2
	sub	r1, r4
	mov	r4, -2147483648
	div	r4, r3
	div	r4, r2
	mul	r4, r1
	mul	r4, 2
	div	rax, r3
	div	rax, r2
	sub	rax, r4
	mov	r1, r0
.LBB0_4:
.LBB0_5:
	mov	t0, r1
	ret
// -- End function
