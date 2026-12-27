cabi 2
#include "_ll_std"

// -- Begin function __fixsfsi
__fixsfsi:                              // @__fixsfsi
// %bb.0:
	mov	r2, r0
	div	r2, 8388608
	rem	r2, 256
	jg	r2, 126, .LBB0_1
// %bb.7:
	mov	rax, 0
	ret
.LBB0_1:
	mov	r1, r2
add	r1, 2147483490
	jg	r1, 2147483616, .LBB0_3
// %bb.2:
	mov	rax, -2147483648
	inline execute unless score r0 vm_regs matches ..-1 run scoreboard players set rax vm_regs 2147483647
	ret
.LBB0_3:
	mov	r1, -1
	inline execute unless score r0 vm_regs matches ..-1 run scoreboard players set r1 vm_regs 1
	rem	r0, 8388608
add	r0, 8388608
	jg	r2, 149, .LBB0_5
// %bb.4:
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
	ret
.LBB0_5:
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
	ret
// -- End function
