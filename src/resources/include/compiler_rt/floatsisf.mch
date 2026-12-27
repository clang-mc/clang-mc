cabi 2
#include "_ll_std"

// -- Begin function __floatsisf
__floatsisf:                            // @__floatsisf
// %bb.0:
	jz	r0, .LBB0_9
// %bb.1:
	mov	r1, r0
	jg	r0, -1, .LBB0_3
// %bb.2:
	mov	r1, 0
	sub	r1, r0
.LBB0_3:
	inline execute store success score r2 vm_regs if score r1 vm_regs matches 65536..
	mov	r3, r2
	mul	r3, 65535
add	r3, 1
	mov	r4, r1
	div	r4, r3
	inline execute store success score r3 vm_regs if score r4 vm_regs matches 256..
	mov	r5, r3
	mul	r5, 255
add	r5, 1
	div	r4, r5
	inline execute store success score r5 vm_regs if score r4 vm_regs matches 16..
	mov	r6, r5
	mul	r6, 15
add	r6, 1
	div	r4, r6
	inline execute store success score r6 vm_regs if score r4 vm_regs matches 4..
	div	r0, 1073741824
	mov	r7, r6
	mul	r7, 3
add	r7, 1
	div	r4, r7
	inline execute store success score r4 vm_regs if score r4 vm_regs matches 2..
	mul	r6, 2
	mul	r5, 4
	mul	r3, 8
	mul	r2, 16
	add	r2, r3
	add	r2, r5
	add	r2, r6
	add	r2, r4
	inline execute store success score r3 vm_regs unless score r1 vm_regs matches 0..
	mul	r3, 31
	add	r3, r2
	mov	r2, 31
	sub	r2, r3
	div	r0, 2
	mov	r4, r2
	rem	r4, 32
	add	r4, r4
	mov	r3, r2
	sub	r3, r4
add	r3, 31
	mul	r0, -2147483648
	jg	r3, 23, .LBB0_5
// %bb.4:
	mov	r4, 23
	sub	r4, r3
	mov	r3, r4
	div	r3, 4
	rem	r3, 2
	mul	r3, 15
add	r3, 1
	mov	r5, r4
	div	r5, 2
	rem	r5, 2
	mul	r5, 3
add	r5, 1
	mul	r5, r3
	mov	r3, r4
	div	r3, 8
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mul	r3, r5
	mov	r5, r4
	div	r5, 16
	rem	r5, 2
	mul	r5, 65535
add	r5, 1
	mul	r5, r3
	rem	r4, 2
add	r4, 1
	mul	r4, r5
	mul	r1, r4
	mov	r3, r1
	div	r3, 8388608
	rem	r3, 2
	mul	r3, 8388608
	add	r3, r3
	sub	r1, r3
add	r1, 8388608
	mov	r3, r1
	jmp	.LBB0_8
.LBB0_9:
	mov	rax, 0
	ret
.LBB0_5:
	mov	r3, 8
	sub	r3, r2
	mov	r4, r3
	div	r4, 4
	rem	r4, 2
	mul	r4, 15
add	r4, 1
	mov	r5, r3
	div	r5, 2
	rem	r5, 2
	mul	r5, 3
add	r5, 1
	mul	r5, r4
	mov	r4, r3
	div	r4, 8
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mul	r4, r5
	mov	r5, r3
	div	r5, 16
	rem	r5, 2
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	mov	r4, r1
	div	r4, r5
	rem	r3, 2
add	r3, 1
	div	r4, r3
	mov	r6, -2147483648
	div	r6, r5
	div	r6, r3
	mov	r5, r1
	div	r5, 1073741824
	div	r5, 2
	mov	r3, 0
	mov	r7, 0
	sub	r7, r5
	mul	r7, r6
	mul	r7, 2
	mov	r5, r2
add	r5, 24
	sub	r4, r7
	mov	r6, r5
	div	r6, 4
	rem	r6, 2
	mul	r6, 15
add	r6, 1
	mov	r7, r5
	div	r7, 2
	rem	r7, 2
	mul	r7, 3
add	r7, 1
	mul	r7, r6
	mov	r6, r5
	div	r6, 8
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mul	r6, r7
	mov	r7, r5
	div	r7, 16
	rem	r7, 2
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	mov	r6, r4
	div	r6, 8388608
	rem	r6, 2
	mul	r6, 8388608
	add	r6, r6
	rem	r5, 2
add	r5, 1
	mul	r5, r7
	mul	r5, r1
	sub	r4, r6
	mov	r1, r5
add	r1, -2147483648
	inline execute store success score r1 vm_regs unless score r1 vm_regs matches ..0
	add	r1, r4
add	r1, 8388608
	jne	r5, -2147483648, .LBB0_7
// %bb.6:
	mov	r3, r1
	rem	r3, 2
.LBB0_7:
	add	r3, r1
.LBB0_8:
	mul	r2, 8388608
	sub	r3, r2
add	r3, 1325400064
	mov	r1, r0
	div	r1, 1073741824
	div	r1, 2
	mov	rax, r3
	div	rax, 1073741824
	div	rax, 2
	mul	rax, r1
	add	r3, r0
	mul	rax, -2147483648
	add	rax, r3
	ret
// -- End function
