cabi 2
#include "_ll_std"

// -- Begin function __fixsfdi
__fixsfdi:                              // @__fixsfdi
// %bb.0:
	mov	r3, r0
	div	r3, 8388608
	rem	r3, 256
	jg	r3, 126, .LBB0_1
// %bb.10:
	mov	rax, 0
	mov	t0, 0
	ret
.LBB0_1:
	mov	r1, r3
add	r1, 2147483458
	jg	r1, 2147483584, .LBB0_5
// %bb.2:
	jle	r0, -1, .LBB0_4
// %bb.3:
	mov	t0, 2147483647
	mov	rax, -1
	ret
.LBB0_5:
	mov	r1, -1
	inline execute unless score r0 vm_regs matches ..-1 run scoreboard players set r1 vm_regs 1
	rem	r0, 8388608
add	r0, 8388608
	jg	r3, 149, .LBB0_7
// %bb.6:
	mov	r2, 150
	sub	r2, r3
	mov	t0, r1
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
	mov	rax, r0
	div	rax, r4
	rem	r2, 2
add	r2, 1
	div	rax, r2
	mov	r3, -2147483648
	div	r3, r4
	div	r3, r2
	div	r0, 1073741824
	div	r0, 2
	mov	r2, 0
	sub	r2, r0
	mul	r2, r3
	mul	r2, 2
	sub	rax, r2
	div	t0, 1073741824
	mov	r0, rax
	div	r0, 65536
	rem	r0, 65536
	mov	r2, r1
	rem	r2, 65536
	mov	r3, r0
	mul	r3, r2
	mov	r4, rax
	rem	r4, 65536
	mul	r2, r4
	div	r2, 65536
	rem	r2, 65536
	add	r2, r3
	div	t0, 2
	mov	r3, r2
	div	r3, 65536
	rem	r3, 65536
	rem	r2, 65536
	mov	r5, r1
	div	r5, 65536
	rem	r5, 65536
	mul	r4, r5
	add	r4, r2
	div	r4, 65536
	rem	r4, 65536
	add	r4, r3
	mul	r5, r0
	add	r5, r4
	mul	t0, rax
	add	t0, r5
	mul	rax, r1
	ret
.LBB0_7:
	mov	r2, r1
	div	r2, 1073741824
	div	r2, 2
	mov	r4, r0
	div	r4, 2
add	r3, -150
	mov	r5, r4
	div	r5, 1073741824
	mul	r5, -2147483648
	sub	r4, r5
	mov	r5, r3
	div	r5, 4
	rem	r5, 2
	mul	r5, 15
add	r5, 1
	mov	r6, r3
	div	r6, 2
	rem	r6, 2
	mul	r6, 3
add	r6, 1
	mul	r6, r5
	mov	r5, r3
	div	r5, 8
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mul	r5, r6
	mov	r6, r3
	div	r6, 16
	rem	r6, 2
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	mov	r5, 1073741824
	div	r5, r6
	div	r4, r5
	mov	t0, r3
	rem	t0, 2
	mov	r5, 2
	sub	r5, t0
	div	r4, r5
add	t0, 1
	mul	t0, r6
	mul	t0, r0
	div	r3, 32
	mov	rax, 0
	sub	rax, t0
	mul	rax, r3
	add	rax, t0
	sub	t0, r4
	mul	t0, r3
	mov	r0, rax
	div	r0, 65536
	rem	r0, 65536
	mov	r3, r1
	rem	r3, 65536
	mov	r5, r0
	mul	r5, r3
	mov	r6, rax
	rem	r6, 65536
	mul	r3, r6
	div	r3, 65536
	rem	r3, 65536
	add	r3, r5
	add	t0, r4
	mov	r4, r3
	div	r4, 65536
	rem	r4, 65536
	rem	r3, 65536
	mov	r5, r1
	div	r5, 65536
	rem	r5, 65536
	mul	r6, r5
	add	r6, r3
	div	r6, 65536
	rem	r6, 65536
	add	r6, r4
	mul	r5, r0
	add	r5, r6
	mul	r2, rax
	add	r2, r5
	mul	t0, r1
	add	t0, r2
	mul	rax, r1
	ret
.LBB0_4:
	mov	t0, -2147483648
	mov	rax, 0
	ret
// -- End function
