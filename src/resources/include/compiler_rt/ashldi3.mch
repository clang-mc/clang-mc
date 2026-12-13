cabi 2
#include "_ll_std"

// -- Begin function __ashldi3
__ashldi3:                              // @__ashldi3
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
	mov	r0, r2
	div	r0, 4
	rem	r0, 2
	mul	r0, 15
add	r0, 1
	mov	r1, r2
	div	r1, 2
	rem	r1, 2
	mul	r1, 3
add	r1, 1
	mul	r1, r0
	mov	r0, r2
	div	r0, 8
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mul	r0, r1
	mov	r1, r2
	div	r1, 16
	rem	r1, 2
	mul	r1, 65535
add	r1, 1
	mul	r1, r0
	rem	r2, 2
add	r2, 1
	mul	r2, r1
	mul	rax, r2
	mov	r1, rax
	mov	rax, 0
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
	rem	r2, 2
	mul	r3, r0
	mov	r0, r2
add	r0, 1
	mul	r0, r3
	mov	r4, rax
	div	rax, 2
	mul	r4, r0
	mov	r5, rax
	div	r5, 1073741824
	mul	r5, -2147483648
	sub	rax, r5
	mov	r5, 1073741824
	div	r5, r3
	div	rax, r5
	mov	r3, 2
	sub	r3, r2
	div	rax, r3
	mul	r1, r0
	add	r1, rax
	mov	rax, r4
.LBB0_4:
.LBB0_5:
	mov	t0, r1
	ret
// -- End function
