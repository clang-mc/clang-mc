cabi 2
#include "_ll_std"

// -- Begin function __fixunssfdi
__fixunssfdi:                           // @__fixunssfdi
// %bb.0:
	jl	r0, 0, .LBB0_7
// %bb.1:
	mov	r1, r0
	div	r1, 8388608
	rem	r1, 256
	jle	r1, 126, .LBB0_7
// %bb.2:
	mov	rax, -1
	mov	r2, r1
add	r2, 2147483457
	mov	t0, -1
	jl	r2, 2147483584, .LBB0_6
// %bb.3:
	rem	r0, 8388608
add	r0, 8388608
	jg	r1, 149, .LBB0_5
// %bb.4:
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
	mov	t0, 0
	mov	r2, 0
	sub	r2, r0
	mul	r2, r1
	mul	r2, 2
	sub	rax, r2
	ret
.LBB0_7:
	mov	rax, 0
	mov	t0, 0
	ret
.LBB0_5:
	mov	r2, r0
	div	r2, 2
add	r1, -150
	mov	r3, r2
	div	r3, 1073741824
	mul	r3, -2147483648
	sub	r2, r3
	mov	r3, r1
	div	r3, 4
	rem	r3, 2
	mul	r3, 15
add	r3, 1
	mov	r4, r1
	div	r4, 2
	rem	r4, 2
	mul	r4, 3
add	r4, 1
	mul	r4, r3
	mov	r3, r1
	div	r3, 8
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mul	r3, r4
	mov	r4, r1
	div	r4, 16
	rem	r4, 2
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	mov	r3, 1073741824
	div	r3, r4
	div	r2, r3
	mov	t0, r1
	rem	t0, 2
	mov	r3, 2
	sub	r3, t0
	div	r2, r3
add	t0, 1
	mul	t0, r4
	mul	t0, r0
	div	r1, 32
	mov	rax, 0
	sub	rax, t0
	mul	rax, r1
	add	rax, t0
	sub	t0, r2
	mul	t0, r1
	add	t0, r2
.LBB0_6:
	ret
// -- End function
