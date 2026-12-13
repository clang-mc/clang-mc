cabi 2
#include "_ll_std"

// -- Begin function __muldi3
__muldi3:                               // @__muldi3
// %bb.0:
	mov	t0, r0
	mov	r4, r0
	mov	r5, r2
	rem	r5, 65536
	rem	r4, 65536
	mov	r6, r5
	mul	r6, r4
	mul	r3, r0
	mov	r0, r6
	div	r0, 65536
	rem	r0, 65536
	div	t0, 65536
	rem	t0, 65536
	mul	r5, t0
	add	r5, r0
	rem	r6, 65536
	mov	r0, r5
	div	r0, 65536
	rem	r5, 65536
	mul	r1, r2
	div	r2, 65536
	rem	r2, 65536
	mul	r4, r2
	add	r4, r5
	rem	r0, 65536
	mov	rax, r4
	mul	rax, 65536
	add	rax, r6
	div	r4, 65536
	rem	r4, 65536
	mul	t0, r2
	add	r3, r1
	add	t0, r3
	add	t0, r0
	add	t0, r4
	ret
// -- End function
