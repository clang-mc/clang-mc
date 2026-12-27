cabi 2
#include "_ll_std"

// -- Begin function __divsf3
__divsf3:                               // @__divsf3
// %bb.0:
	mov	rax, r0
	mov	r4, r0
	div	r4, 8388608
	rem	r4, 256
	mov	r5, r1
	div	r5, 8388608
	rem	r5, 256
	mov	r7, r0
	div	r7, 1073741824
	div	r7, 2
	mov	t0, r1
	div	t0, 1073741824
	div	t0, 2
	mul	t0, -2147483648
	mul	r7, -2147483648
	mov	r0, t0
	add	r0, r7
	mov	r3, rax
	rem	r3, 8388608
	mov	r2, r1
	mov	r6, r4
add	r6, 2147483393
	rem	r2, 8388608
	jl	r6, 2147483394, .LBB0_2
// %bb.1:
	mov	t1, r5
add	t1, -255
add	t1, -2147483648
	mov	r6, 0
	jle	t1, 2147483393, .LBB0_2
.LBB0_18:
	mov	r1, r2
	div	r1, 8388608
	rem	r1, 2
	mul	r1, 8388608
	sub	r2, r1
add	r2, 8388608
	mov	r1, r2
	mul	r1, 256
	mov	t1, 1963258675
	sub	t1, r1
	mov	t2, t1
	div	t2, 65536
	rem	t2, 65536
	mov	r7, r1
	rem	r7, 65536
	mov	t0, t2
	mov	t3, t1
	rem	t3, 65536
	mul	t0, r7
	mov	t4, t3
	mul	t4, r7
	div	t4, 65536
	rem	t4, 65536
	add	t4, t0
	mov	t0, t4
	div	t0, 65536
	rem	t0, 65536
	rem	t4, 65536
	div	r1, 65536
	rem	r1, 65536
	mov	t5, t3
	mul	t5, r1
	add	t5, t4
	div	t5, 65536
	rem	t5, 65536
	add	t5, t0
	mov	t0, t2
	mul	t0, r1
	add	t0, t5
	mov	t4, 0
	sub	t4, t0
	mov	t0, t4
	div	t0, 65536
	rem	t0, 65536
	mov	t5, t0
	mul	t5, t3
	mov	t6, t4
	rem	t6, 65536
	mul	t3, t6
	div	t3, 65536
	rem	t3, 65536
	add	t3, t5
	mov	t5, t3
	div	t5, 65536
	rem	t5, 65536
	rem	t3, 65536
	mul	t6, t2
	add	t6, t3
	div	t6, 65536
	rem	t6, 65536
	add	t6, t5
	mul	t0, t2
	add	t0, t6
	mul	t4, t1
	mul	t0, 2
	div	t4, 1073741824
	div	t4, 2
	sub	t0, t4
	mov	t3, t0
	div	t3, 65536
	rem	t3, 65536
	mov	t1, t3
	mov	t4, t0
	rem	t4, 65536
	mul	t1, r7
	mov	t5, t4
	mul	t5, r7
	div	t5, 65536
	rem	t5, 65536
	add	t5, t1
	mov	t2, r3
	mov	t1, t5
	div	t1, 65536
	rem	t1, 65536
	rem	t5, 65536
	mov	t6, t4
	mul	t6, r1
	add	t6, t5
	div	t6, 65536
	rem	t6, 65536
	add	t6, t1
	mov	t5, t3
	mul	t5, r1
	add	t5, t6
	mov	t1, 0
	sub	t1, t5
	div	t2, 8388608
	mov	t5, t1
	rem	t5, 65536
	mov	t6, t3
	mul	t6, t5
	mul	t5, t4
	div	t5, 65536
	rem	t5, 65536
	add	t5, t6
	rem	t2, 2
	mov	t6, t5
	div	t6, 65536
	rem	t6, 65536
	rem	t5, 65536
	mul	t0, t1
	div	t1, 65536
	rem	t1, 65536
	mul	t4, t1
	add	t4, t5
	div	t4, 65536
	rem	t4, 65536
	add	t4, t6
	mul	t1, t3
	add	t1, t4
	mul	t1, 2
	div	t0, 1073741824
	div	t0, 2
	sub	t1, t0
	mul	t2, 8388608
	mov	t0, r3
	mov	t3, t1
	div	t3, 65536
	rem	t3, 65536
	sub	t0, t2
	mov	t2, t3
	mul	t2, r7
	mov	t4, t1
	rem	t4, 65536
	mul	r7, t4
	div	r7, 65536
	rem	r7, 65536
	add	r7, t2
	mov	t2, 0
	mov	t5, r7
	div	t5, 65536
	rem	t5, 65536
	rem	r7, 65536
	mov	t6, t4
	mul	t6, r1
	add	t6, r7
	div	t6, 65536
	rem	t6, 65536
	add	t6, t5
	mul	r1, t3
	add	r1, t6
	sub	t2, r1
add	t0, 8388608
	mov	r1, t2
	rem	r1, 65536
	mov	r7, t3
	mul	r7, r1
	mul	r1, t4
	div	r1, 65536
	rem	r1, 65536
	add	r1, r7
	sub	r4, r5
	mov	r5, r1
	div	r5, 65536
	rem	r5, 65536
	rem	r1, 65536
	mul	t1, t2
	div	t2, 65536
	rem	t2, 65536
	mul	t4, t2
	add	t4, r1
	div	t4, 65536
	rem	t4, 65536
	add	t4, r5
	mul	t2, t3
	add	t2, t4
	mul	t2, 2
	div	t1, 1073741824
	div	t1, 2
	sub	t2, t1
add	t2, -12
	mov	r1, t0
	mul	r1, 2
	mov	r5, t2
	div	r5, 65536
	rem	r5, 65536
	mov	t1, r1
	rem	t1, 65536
	mov	r7, r5
	mul	r7, t1
	rem	t2, 65536
	mul	t1, t2
	div	t1, 65536
	rem	t1, 65536
	add	t1, r7
	add	r4, r6
	mov	r6, t1
	div	r6, 65536
	rem	r6, 65536
	rem	t1, 65536
	mov	r7, r1
	div	r7, 65536
	rem	r7, 65536
	mul	t2, r7
	add	t2, t1
	div	t2, 65536
	rem	t2, 65536
	add	t2, r6
	mul	r7, r5
	add	r7, t2
	mov	r5, r4
	mov	r6, r7
add	r6, -2147483648
add	r5, 127
	jg	r6, -2130706433, .LBB0_22
// %bb.19:
	inline execute store success score r6 vm_regs unless score r7 vm_regs matches 8388608..
add	r6, 1
	mul	r6, r7
	jge	r7, 8388608, .LBB0_21
// %bb.20:
add	r4, 126
	mov	r5, r4
.LBB0_21:
	mul	r3, 16777216
	mov	r4, r6
	mul	r4, r2
	sub	r3, r4
add	r5, -1
	jge	r5, 255, .LBB0_8
	jmp	.LBB0_24
.LBB0_2:
	mov	t1, rax
	sub	t1, r7
	jl	t1, 2139095041, .LBB0_4
// %bb.3:
	mov	r0, rax
	div	r0, 4194304
	rem	r0, 2
	mul	r0, 4194304
	sub	rax, r0
add	rax, 4194304
	ret
.LBB0_22:
	div	r7, 2
	mov	r1, r7
	div	r1, 1073741824
	mul	r1, -2147483648
	sub	r7, r1
	mul	r3, 8388608
	mov	r1, r7
	mul	r1, r2
	sub	r3, r1
	mov	r6, r7
	mov	r1, t0
	jl	r5, 255, .LBB0_24
.LBB0_8:
add	r0, 2139095040
	mov	rax, r0
	ret
.LBB0_24:
	jl	r5, 1, .LBB0_26
// %bb.25:
	rem	r6, 8388608
	mul	r5, 8388608
	add	r5, r6
	mul	r3, 2
	jmp	.LBB0_29
.LBB0_4:
	mov	r7, r1
	sub	r7, t0
	jl	r7, 2139095041, .LBB0_6
// %bb.5:
	mov	r0, r1
	div	r0, 4194304
	rem	r0, 2
	mul	r0, 4194304
	sub	r1, r0
add	r1, 4194304
	mov	rax, r1
	ret
.LBB0_6:
	jne	t1, 2139095040, .LBB0_9
// %bb.7:
	mov	rax, 2143289344
	jne	r7, 2139095040, .LBB0_8
// %bb.30:
	ret
.LBB0_26:
	jg	r5, -24, .LBB0_28
// %bb.27:
	mov	rax, r0
	ret
.LBB0_9:
	jne	r7, 2139095040, .LBB0_11
// %bb.10:
	mov	rax, r0
	ret
.LBB0_28:
	mov	r3, 1
	sub	r3, r5
add	r5, 23
	mov	r4, r3
	div	r4, 4
	rem	r4, 2
	mul	r4, 15
add	r4, 1
	mov	r7, r3
	div	r7, 2
	rem	r7, 2
	mul	r7, 3
add	r7, 1
	mul	r7, r4
	mov	r4, r3
	div	r4, 8
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mul	r4, r7
	mov	r7, r3
	div	r7, 16
	rem	r7, 2
	mul	r7, 65535
add	r7, 1
	mul	r7, r4
	mov	r4, r6
	div	r4, r7
	rem	r3, 2
add	r3, 1
	div	r4, r3
	mov	t0, -2147483648
	div	t0, r7
	div	t0, r3
	div	r6, 1073741824
	div	r6, 2
	mov	r3, 0
	sub	r3, r6
	mul	r3, t0
	mul	r3, 2
	sub	r4, r3
	mov	r3, r5
	div	r3, 4
	rem	r3, 2
	mul	r3, 15
add	r3, 1
	mov	r6, r5
	div	r6, 2
	rem	r6, 2
	mul	r6, 3
add	r6, 1
	mul	r6, r3
	mov	r3, r5
	div	r3, 8
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mul	r3, r6
	mov	r6, r5
	div	r6, 16
	rem	r6, 2
	mul	r6, 65535
add	r6, 1
	mul	r6, r3
	rem	r5, 2
add	r5, 1
	mul	r5, r6
	mul	r1, r5
	mov	r3, r2
	mul	r3, r4
	mul	r3, 2
	sub	r1, r3
	mov	r3, r1
	mov	r5, r4
.LBB0_29:
	mov	r1, r5
	rem	r1, 2
	add	r1, r3
add	r1, -2147483648
add	r2, -2147483648
	inline execute store success score r1 vm_regs if score r1 vm_regs > r2 vm_regs
	add	r1, r5
	mov	r2, r0
	div	r2, 1073741824
	div	r2, 2
	mov	rax, r1
	div	rax, 1073741824
	div	rax, 2
	mul	rax, r2
	add	r1, r0
	mul	rax, -2147483648
	add	rax, r1
	ret
.LBB0_11:
	jz	t1, .LBB0_12
// %bb.13:
	jz	r7, .LBB0_8
// %bb.14:
	mov	r6, 0
	jg	t1, 8388607, .LBB0_16
// %bb.15:
	inline execute store success score r1 vm_regs if score r3 vm_regs matches 65536..
	mov	r6, r1
	mul	r6, 65535
add	r6, 1
	mov	t0, r3
	div	t0, r6
	inline execute store success score r6 vm_regs if score t0 vm_regs matches 256..
	mov	t1, r6
	mul	t1, 255
add	t1, 1
	div	t0, t1
	inline execute store success score t1 vm_regs if score t0 vm_regs matches 16..
	mov	t2, t1
	mul	t2, 15
add	t2, 1
	div	t0, t2
	inline execute store success score t2 vm_regs if score t0 vm_regs matches 4..
	mov	t3, t2
	mul	t3, 3
add	t3, 1
	div	t0, t3
	inline execute store success score t0 vm_regs if score t0 vm_regs matches 2..
	mul	t2, 2
	mul	t1, 4
	mul	r6, 8
	mul	r1, 16
	add	r1, r6
	add	r1, t1
	add	r1, t2
	add	r1, t0
	inline execute store success score r6 vm_regs unless score r3 vm_regs matches 0..
	mul	r6, 31
	add	r6, r1
	mov	r1, 23
	sub	r1, r6
	mov	t0, r1
	div	t0, 4
	rem	t0, 2
	mul	t0, 15
add	t0, 1
	mov	t1, r1
	div	t1, 2
	rem	t1, 2
	mul	t1, 3
add	t1, 1
	mul	t1, t0
	mov	t0, r1
	div	t0, 8
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mul	t0, t1
	mov	t1, r1
	div	t1, 16
	rem	t1, 2
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	rem	r1, 2
add	r1, 1
	mul	r1, t1
	mul	r3, r1
add	r6, -22
.LBB0_16:
	jg	r7, 8388607, .LBB0_18
// %bb.17:
	inline execute store success score r1 vm_regs if score r2 vm_regs matches 65536..
	mov	r7, r1
	mul	r7, 65535
add	r7, 1
	mov	t0, r2
	div	t0, r7
	inline execute store success score r7 vm_regs if score t0 vm_regs matches 256..
	mov	t1, r7
	mul	t1, 255
add	t1, 1
	div	t0, t1
	inline execute store success score t1 vm_regs if score t0 vm_regs matches 16..
	mov	t2, t1
	mul	t2, 15
add	t2, 1
	div	t0, t2
	inline execute store success score t2 vm_regs if score t0 vm_regs matches 4..
	mov	t3, t2
	mul	t3, 3
add	t3, 1
	div	t0, t3
	inline execute store success score t0 vm_regs if score t0 vm_regs matches 2..
	mul	t2, 2
	mul	t1, 4
	mul	r7, 8
	mul	r1, 16
	add	r1, r7
	add	r1, t1
	add	r1, t2
	add	r1, t0
	inline execute store success score r7 vm_regs unless score r2 vm_regs matches 0..
	mul	r7, 31
	add	r7, r1
	mov	r1, 23
	sub	r1, r7
	mov	t0, r1
	div	t0, 4
	rem	t0, 2
	mul	t0, 15
add	t0, 1
	mov	t1, r1
	div	t1, 2
	rem	t1, 2
	mul	t1, 3
add	t1, 1
	mul	t1, t0
	mov	t0, r1
	div	t0, 8
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mul	t0, t1
	mov	t1, r1
	div	t1, 16
	rem	t1, 2
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	rem	r1, 2
add	r1, 1
	mul	r1, t1
	mul	r2, r1
	sub	r6, r7
add	r6, 22
	jmp	.LBB0_18
.LBB0_12:
	inline execute if score r7 vm_regs matches 0 run scoreboard players set r0 vm_regs 2143289344
	mov	rax, r0
	ret
// -- End function
