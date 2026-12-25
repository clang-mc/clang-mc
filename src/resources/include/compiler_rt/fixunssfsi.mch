cabi 2
#include "_ll_std"

// -- Begin function __fixunssfsi
__fixunssfsi:                           // @__fixunssfsi
// %bb.0:
	mov	rax, 0
	jl	r0, rax, .LBB0_6
	jmp	.LBB0_1
.LBB0_1:
	mov	r1, r0
	div	r1, 8388608
	rem	r1, 256
	mov	r2, 127
	jl	r1, r2, .LBB0_6
	jmp	.LBB0_2
.LBB0_2:
	mov	r2, r1
add	r2, 2147483489
	mov	r3, 2147483616
	mov	rax, -1
	jl	r2, r3, .LBB0_6
	jmp	.LBB0_3
.LBB0_3:
	rem	r0, 8388608
	mov	r2, 149
add	r0, 8388608
	jg	r1, r2, .LBB0_5
	jmp	.LBB0_4
.LBB0_4:
	mov	r2, 150
	sub	r2, r1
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
	mov	rax, r0
	div	rax, r3
	rem	r2, 2
add	r2, 1
	div	rax, r2
	mov	r1, -2147483648
	div	r1, r3
	div	r1, r2
	div	r0, 1073741824
	div	r0, 2
	mov	r2, 0
	sub	r2, r0
	mul	r2, r1
	mul	r2, 2
	sub	rax, r2
	jmp	.LBB0_6
.LBB0_5:
add	r1, -150
	mov	r2, r1
	div	r2, 4
	rem	r2, 2
	mul	r2, 15
add	r2, 1
	mov	r3, r1
	div	r3, 2
	rem	r3, 2
	mul	r3, 3
add	r3, 1
	mul	r3, r2
	mov	r2, r1
	div	r2, 8
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mul	r2, r3
	mov	r3, r1
	div	r3, 16
	rem	r3, 2
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	rem	r1, 2
add	r1, 1
	mul	r1, r3
	mul	r0, r1
	mov	rax, r0
.LBB0_6:
	ret
// -- End function
