cabi 2
#include "_ll_std"

// -- Begin function __fixdfdi
__fixdfdi:                              // @__fixdfdi
// %bb.0:
	mov	t0, 0
	mov	r2, 1
	mov	r3, 0
	jg	r1, -1, .LBB0_2
// %bb.1:
	mov	r2, -1
	mov	r3, -1
.LBB0_2:
	mov	r4, r1
	div	r4, 1048576
	rem	r4, 2048
	mov	rax, 0
	jl	r4, 1023, .LBB0_11
// %bb.3:
	mov	r5, r4
add	r5, 2147482562
	jg	r5, 2147483584, .LBB0_7
// %bb.4:
	inline execute store success score r0 vm_regs unless score r1 vm_regs matches ..-1
	jz	r0, .LBB0_6
// %bb.5:
	mov	t0, 2147483647
	mov	rax, -1
	ret
.LBB0_7:
	rem	r1, 1048576
add	r1, 1048576
	jg	r4, 1074, .LBB0_9
// %bb.8:
	mov	r5, 1075
	sub	r5, r4
	mov	r4, r5
	div	r4, 4
	rem	r4, 2
	mul	r4, 15
add	r4, 1
	mov	r6, r5
	div	r6, 2
	rem	r6, 2
	mul	r6, 3
add	r6, 1
	mul	r6, r4
	mov	r4, r5
	div	r4, 8
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mul	r4, r6
	mov	r6, r5
	div	r6, 16
	rem	r6, 2
	mul	r6, 65535
add	r6, 1
	mul	r6, r4
	mov	r4, r1
	div	r4, r6
	mov	r7, r5
	rem	r7, 2
add	r7, 1
	div	r4, r7
	mov	t1, -2147483648
	div	t1, r6
	div	t1, r7
	mul	t1, -2
	mov	t2, r1
	div	t2, 1073741824
	div	t2, 2
	sub	rax, t2
	mul	rax, t1
	add	rax, r4
	sub	t0, rax
	div	r5, 32
	mul	t0, r5
	add	t0, rax
	mov	r4, r0
	div	r4, r6
	div	r4, r7
	div	r0, 1073741824
	div	r0, 2
	sub	r1, r0
	mul	r1, t1
	add	r1, r4
	sub	rax, r1
	mul	rax, r5
	add	rax, r1
	mov	r0, rax
	div	r0, 65536
	rem	r0, 65536
	mov	r1, r2
	rem	r1, 65536
	mov	r4, r0
	mul	r4, r1
	mov	r5, rax
	rem	r5, 65536
	mul	r1, r5
	div	r1, 65536
	rem	r1, 65536
	add	r1, r4
	mov	r4, r1
	div	r4, 65536
	rem	r4, 65536
	rem	r1, 65536
	mov	r6, r2
	div	r6, 65536
	rem	r6, 65536
	mul	r5, r6
	add	r5, r1
	div	r5, 65536
	rem	r5, 65536
	add	r5, r4
	mul	r6, r0
	add	r6, r5
	mul	r3, rax
	add	r3, r6
	jmp	.LBB0_10
.LBB0_6:
	mov	t0, -2147483648
	ret
.LBB0_9:
	mov	r5, r0
	div	r5, 2
add	r4, -1075
	mov	r6, r5
	div	r6, 1073741824
	mul	r6, -2147483648
	sub	r5, r6
	mov	r6, r4
	div	r6, 4
	rem	r6, 2
	mul	r6, 15
add	r6, 1
	mov	r7, r4
	div	r7, 2
	rem	r7, 2
	mul	r7, 3
add	r7, 1
	mul	r7, r6
	mov	r6, r4
	div	r6, 8
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mul	r6, r7
	mov	r7, r4
	div	r7, 16
	rem	r7, 2
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	mov	r6, 1073741824
	div	r6, r7
	div	r5, r6
	mov	t0, r4
	rem	t0, 2
	mov	r6, 2
	sub	r6, t0
	div	r5, r6
add	t0, 1
	mul	t0, r7
	mul	r1, t0
	add	r1, r5
	mul	t0, r0
	div	r4, 32
	sub	rax, t0
	mul	rax, r4
	add	rax, t0
	sub	t0, r1
	mul	t0, r4
	mov	r0, rax
	div	r0, 65536
	rem	r0, 65536
	mov	r4, r2
	rem	r4, 65536
	mov	r5, r0
	mul	r5, r4
	mov	r6, rax
	rem	r6, 65536
	mul	r4, r6
	div	r4, 65536
	rem	r4, 65536
	add	r4, r5
	add	t0, r1
	mov	r1, r4
	div	r1, 65536
	rem	r1, 65536
	rem	r4, 65536
	mov	r5, r2
	div	r5, 65536
	rem	r5, 65536
	mul	r6, r5
	add	r6, r4
	div	r6, 65536
	rem	r6, 65536
	add	r6, r1
	mul	r5, r0
	add	r5, r6
	mul	r3, rax
	add	r3, r5
.LBB0_10:
	mul	t0, r2
	add	t0, r3
	mul	rax, r2
.LBB0_11:
	ret
// -- End function
