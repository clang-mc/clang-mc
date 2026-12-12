cabi 2
#include "_ll_std"

// -- Begin function __fixdfsi
__fixdfsi:                              // @__fixdfsi
// %bb.0:
	mov	r3, r1
	div	r3, 1048576
	rem	r3, 2048
	mov	r2, 1023
	mov	rax, 0
	jl	r3, r2, .LBB0_6
	jmp	.LBB0_1
.LBB0_1:
	mov	r2, r3
add	r2, 2147482594
	mov	r4, 2147483616
	jg	r2, r4, .LBB0_4
	jmp	.LBB0_2
.LBB0_2:
	mov	r0, -1
	mov	rax, 2147483647
	jg	r1, r0, .LBB0_6
	jmp	.LBB0_3
.LBB0_3:
	mov	rax, -2147483648
	jmp	.LBB0_6
.LBB0_4:
	mov	r2, r1
	rem	r2, 1048576
	mov	rax, 1075
	sub	rax, r3
add	r2, 1048576
	mov	r3, rax
	div	r3, 4
	rem	r3, 2
	mul	r3, 15
add	r3, 1
	mov	r4, rax
	div	r4, 2
	rem	r4, 2
	mul	r4, 3
add	r4, 1
	mul	r4, r3
	mov	r3, rax
	div	r3, 8
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mul	r3, r4
	mov	r4, rax
	div	r4, 16
	rem	r4, 2
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	mov	r3, r0
	div	r3, r4
	mov	r5, rax
	rem	r5, 2
add	r5, 1
	div	r3, r5
	mov	r6, -2147483648
	div	r6, r4
	div	r6, r5
	mul	r6, -2
	div	r0, 1073741824
	div	r0, 2
	mov	r7, r2
	sub	r7, r0
	mul	r7, r6
	add	r7, r3
	mov	r3, r2
	div	r3, r4
	div	r3, r5
	div	r2, 1073741824
	div	r2, 2
	mov	r0, 0
	mov	r4, 0
	sub	r4, r2
	mul	r4, r6
	add	r4, r3
	sub	r4, r7
	div	rax, 32
	mul	rax, r4
	mov	r2, -1
	add	rax, r7
	jg	r1, r2, .LBB0_6
	jmp	.LBB0_5
.LBB0_5:
	sub	r0, rax
	mov	rax, r0
.LBB0_6:
	ret
// -- End function
