cabi 2
#include "_ll_std"

// -- Begin function __fixsfsi
__fixsfsi:                              // @__fixsfsi
// %bb.0:
	mov	r2, -1
	mov	r1, 1
	jg	r0, r2, .LBB0_2
	jmp	.LBB0_1
.LBB0_1:
	mov	r1, -1
.LBB0_2:
	mov	r2, r0
	div	r2, 8388608
	rem	r2, 256
	mov	r3, 127
	mov	rax, 0
	jl	r2, r3, .LBB0_9
	jmp	.LBB0_3
.LBB0_3:
	mov	r3, r2
add	r3, 2147483490
	mov	r4, 2147483616
	jg	r3, r4, .LBB0_6
	jmp	.LBB0_4
.LBB0_4:
	mov	r1, -1
	mov	rax, 2147483647
	jg	r0, r1, .LBB0_9
	jmp	.LBB0_5
.LBB0_5:
	mov	rax, -2147483648
	jmp	.LBB0_9
.LBB0_6:
	rem	r0, 8388608
	mov	r3, 149
add	r0, 8388608
	jg	r2, r3, .LBB0_8
	jmp	.LBB0_7
.LBB0_7:
	mov	r3, 150
	sub	r3, r2
	mov	r2, r3
	div	r2, 4
	rem	r2, 2
	mul	r2, 15
add	r2, 1
	mov	r4, r3
	div	r4, 2
	rem	r4, 2
	mul	r4, 3
add	r4, 1
	mul	r4, r2
	mov	r2, r3
	div	r2, 8
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mul	r2, r4
	mov	r4, r3
	div	r4, 16
	rem	r4, 2
	mul	r4, 65535
add	r4, 1
	mul	r4, r2
	mov	rax, r0
	div	rax, r4
	rem	r3, 2
add	r3, 1
	div	rax, r3
	mov	r2, -2147483648
	div	r2, r4
	div	r2, r3
	div	r0, 1073741824
	div	r0, 2
	mov	r3, 0
	sub	r3, r0
	mul	r3, r2
	mul	r3, 2
	sub	rax, r3
	mul	rax, r1
	jmp	.LBB0_9
.LBB0_8:
add	r2, -150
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
	rem	r2, 2
add	r2, 1
	mul	r2, r4
	mul	r0, r2
	mul	r0, r1
	mov	rax, r0
.LBB0_9:
	ret
// -- End function
