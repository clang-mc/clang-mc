cabi 2
#include "_ll_std"

// -- Begin function __fixunsdfdi
__fixunsdfdi:                           // @__fixunsdfdi
// %bb.0:
	jl	r1, 0, .LBB0_7
// %bb.1:
	mov	r2, r1
	div	r2, 1048576
	rem	r2, 2048
	jle	r2, 1022, .LBB0_7
// %bb.2:
	mov	rax, -1
	mov	r3, r2
add	r3, 2147482561
	mov	t0, -1
	jl	r3, 2147483584, .LBB0_6
// %bb.3:
	rem	r1, 1048576
add	r1, 1048576
	jg	r2, 1074, .LBB0_5
// %bb.4:
	mov	r3, 1075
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
	mov	r2, r1
	div	r2, r4
	mov	r5, r3
	rem	r5, 2
add	r5, 1
	div	r2, r5
	mov	r6, -2147483648
	div	r6, r4
	div	r6, r5
	mul	r6, -2
	mov	r7, r1
	div	r7, 1073741824
	div	r7, 2
	mov	t0, 0
	mov	rax, 0
	sub	rax, r7
	mul	rax, r6
	add	rax, r2
	sub	t0, rax
	div	r3, 32
	mul	t0, r3
	add	t0, rax
	mov	r2, r0
	div	r2, r4
	div	r2, r5
	div	r0, 1073741824
	div	r0, 2
	sub	r1, r0
	mul	r1, r6
	add	r1, r2
	sub	rax, r1
	mul	rax, r3
	add	rax, r1
	ret
.LBB0_7:
	mov	rax, 0
	mov	t0, 0
	ret
.LBB0_5:
	mov	r3, r0
	div	r3, 2
add	r2, -1075
	mov	r4, r3
	div	r4, 1073741824
	mul	r4, -2147483648
	sub	r3, r4
	mov	r4, r2
	div	r4, 4
	rem	r4, 2
	mul	r4, 15
add	r4, 1
	mov	r5, r2
	div	r5, 2
	rem	r5, 2
	mul	r5, 3
add	r5, 1
	mul	r5, r4
	mov	r4, r2
	div	r4, 8
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mul	r4, r5
	mov	r5, r2
	div	r5, 16
	rem	r5, 2
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	mov	r4, 1073741824
	div	r4, r5
	div	r3, r4
	mov	t0, r2
	rem	t0, 2
	mov	r4, 2
	sub	r4, t0
	div	r3, r4
add	t0, 1
	mul	t0, r5
	mul	r1, t0
	add	r1, r3
	mul	t0, r0
	div	r2, 32
	mov	rax, 0
	sub	rax, t0
	mul	rax, r2
	add	rax, t0
	sub	t0, r1
	mul	t0, r2
	add	t0, r1
.LBB0_6:
	ret
// -- End function
