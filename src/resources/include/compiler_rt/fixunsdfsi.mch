cabi 2
#include "_ll_std"

// -- Begin function __fixunsdfsi
__fixunsdfsi:                           // @__fixunsdfsi
// %bb.0:
	jl	r1, 0, .LBB0_5
// %bb.1:
	mov	r2, r1
	div	r2, 1048576
	rem	r2, 2048
	jle	r2, 1022, .LBB0_5
// %bb.2:
	mov	r3, r2
add	r3, 2147482593
	mov	rax, -1
	jl	r3, 2147483616, .LBB0_4
// %bb.3:
	rem	r1, 1048576
	mov	rax, 1075
	sub	rax, r2
add	r1, 1048576
	mov	r2, rax
	div	r2, 4
	rem	r2, 2
	mul	r2, 15
add	r2, 1
	mov	r3, rax
	div	r3, 2
	rem	r3, 2
	mul	r3, 3
add	r3, 1
	mul	r3, r2
	mov	r2, rax
	div	r2, 8
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mul	r2, r3
	mov	r3, rax
	div	r3, 16
	rem	r3, 2
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	mov	r2, r0
	div	r2, r3
	mov	r4, rax
	rem	r4, 2
add	r4, 1
	div	r2, r4
	mov	r5, -2147483648
	div	r5, r3
	div	r5, r4
	mul	r5, -2
	div	r0, 1073741824
	div	r0, 2
	mov	r6, r1
	sub	r6, r0
	mul	r6, r5
	add	r6, r2
	mov	r0, r1
	div	r0, r3
	div	r0, r4
	div	r1, 1073741824
	div	r1, 2
	mov	r2, 0
	sub	r2, r1
	mul	r2, r5
	add	r2, r0
	sub	r2, r6
	div	rax, 32
	mul	rax, r2
	add	rax, r6
.LBB0_4:
	ret
.LBB0_5:
	mov	rax, 0
	ret
// -- End function
