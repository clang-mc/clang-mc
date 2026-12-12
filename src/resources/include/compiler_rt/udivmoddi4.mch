cabi 2
#include "_ll_std"

// -- Begin function __udivmoddi4
__udivmoddi4:                           // @__udivmoddi4
// %bb.0:
sub	rsp, 4
	mov	[rsp+3], x0
	mov	[rsp+2], x1
	mov	[rsp+1], x2
	mov	[rsp], x3
	jnz	r1, .LBB0_7
	jmp	.LBB0_1
.LBB0_1:
	jnz	r3, .LBB0_5
	jmp	.LBB0_2
.LBB0_2:
	mov	r1, r0
	div	r1, 2
	mov	r3, r1
	div	r3, 1073741824
	mul	r3, -2147483648
	sub	r1, r3
	mov	r3, r2
	div	r3, 1073741824
	div	r3, 2
add	r3, 1
	mul	r3, r1
	div	r3, r2
	mul	r3, 2
	mov	r1, r3
	mul	r1, r2
	mov	r5, r0
	sub	r5, r1
add	r5, -2147483648
	mov	r1, r2
add	r1, -2147483648
	inline execute store success score r5 vm_regs if score r5 vm_regs >= r1 vm_regs
	add	r5, r3
	jz	r4, .LBB0_4
	jmp	.LBB0_3
.LBB0_3:
	mul	r2, r5
	sub	r0, r2
	mov	r1, r4
	div	r1, 4
	mov	[r1], r0
add	r4, 4
	div	r4, 4
	mov	[r4], 0
.LBB0_4:
	mov	t0, 0
	jmp	.LBB0_43
.LBB0_5:
	mov	r5, 0
	mov	t0, 0
	jz	r4, .LBB0_43
	jmp	.LBB0_6
.LBB0_6:
	mov	r2, r4
	div	r2, 4
	mov	[r2], r0
add	r4, 4
	div	r4, 4
	mov	[r4], r1
	jmp	.LBB0_43
.LBB0_7:
	jnz	r2, .LBB0_21
	jmp	.LBB0_8
.LBB0_8:
                                        // implicit-def: $r5
                                        // implicit-def: $t0
	jz	r3, .LBB0_43
	jmp	.LBB0_9
.LBB0_9:
	jnz	r0, .LBB0_13
	jmp	.LBB0_10
.LBB0_10:
	mov	r0, r1
	div	r0, 2
	mov	r2, r0
	div	r2, 1073741824
	mul	r2, -2147483648
	sub	r0, r2
	mov	r2, r3
	div	r2, 1073741824
	div	r2, 2
add	r2, 1
	mul	r2, r0
	div	r2, r3
	mul	r2, 2
	mov	r0, r2
	mul	r0, r3
	mov	r5, r1
	sub	r5, r0
add	r5, -2147483648
	mov	r0, r3
add	r0, -2147483648
	inline execute store success score r5 vm_regs if score r5 vm_regs >= r0 vm_regs
	add	r5, r2
	jz	r4, .LBB0_12
	jmp	.LBB0_11
.LBB0_11:
	mul	r3, r5
	sub	r1, r3
	mov	r0, r4
add	r0, 4
	div	r0, 4
	mov	[r0], r1
	div	r4, 4
	mov	[r4], 0
.LBB0_12:
	mov	t0, 0
	jmp	.LBB0_43
.LBB0_13:
	mov	r5, r3
add	r5, -1
	mov	t4, r3
	mov	t5, r5
	call	__mcasm_and_255
	mov	r6, rax
	jnz	r6, .LBB0_17
	jmp	.LBB0_14
.LBB0_14:
	jz	r4, .LBB0_16
	jmp	.LBB0_15
.LBB0_15:
	mov	t4, r5
	mov	t5, r1
	call	__mcasm_and_255
	mov	r2, rax
	mov	r5, r4
	div	r5, 4
	mov	[r5], r0
add	r4, 4
	div	r4, 4
	mov	[r4], r2
.LBB0_16:
	mov	r0, r3
	rem	r0, 65536
	inline execute store success score r0 vm_regs if score r0 vm_regs matches 0
	mov	r2, r0
	mul	r2, 65535
add	r2, 1
	div	r3, r2
	mov	r2, r3
	rem	r2, 256
	inline execute store success score r2 vm_regs if score r2 vm_regs matches 0
	mov	r4, r2
	mul	r4, 255
add	r4, 1
	div	r3, r4
	mov	r4, r3
	rem	r4, 16
	inline execute store success score r4 vm_regs if score r4 vm_regs matches 0
	mov	r5, r4
	mul	r5, 15
add	r5, 1
	div	r3, r5
	mov	r5, r3
	rem	r5, 4
	inline execute store success score r5 vm_regs if score r5 vm_regs matches 0
	mov	r6, r5
	mul	r6, 3
add	r6, 1
	div	r3, r6
	rem	r3, 2
	inline execute store success score r3 vm_regs if score r3 vm_regs matches 0
	mul	r5, 2
	mul	r4, 4
	mul	r2, 8
	mul	r0, 16
	add	r0, r2
	add	r0, r4
	add	r0, r5
	add	r0, r3
	mov	r2, r0
	div	r2, 4
	rem	r2, 2
	mul	r2, 15
add	r2, 1
	mov	r3, r0
	div	r3, 2
	rem	r3, 2
	mul	r3, 3
add	r3, 1
	mul	r3, r2
	mov	r2, r0
	div	r2, 8
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mul	r2, r3
	mov	r3, r0
	div	r3, 16
	rem	r3, 2
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	mov	r5, r1
	div	r5, r3
	rem	r0, 2
add	r0, 1
	div	r5, r0
	mov	r2, -2147483648
	div	r2, r3
	div	r2, r0
	div	r1, 1073741824
	div	r1, 2
	mov	t0, 0
	mov	r0, 0
	sub	r0, r1
	mul	r0, r2
	mul	r0, 2
	sub	r5, r0
	jmp	.LBB0_43
.LBB0_17:
	inline execute store success score r5 vm_regs if score r3 vm_regs matches 65536..
	mov	r6, r5
	mul	r6, 65535
add	r6, 1
	mov	r7, r3
	div	r7, r6
	inline execute store success score r6 vm_regs if score r7 vm_regs matches 256..
	mov	t0, r6
	mul	t0, 255
add	t0, 1
	div	r7, t0
	inline execute store success score t0 vm_regs if score r7 vm_regs matches 16..
	mov	t1, t0
	mul	t1, 15
add	t1, 1
	div	r7, t1
	inline execute store success score t1 vm_regs if score r7 vm_regs matches 4..
	mov	t2, t1
	mul	t2, 3
add	t2, 1
	div	r7, t2
	inline execute store success score r7 vm_regs if score r7 vm_regs matches 2..
	mul	t1, 2
	mul	t0, 4
	mul	r6, 8
	mul	r5, 16
	add	r5, r6
	add	r5, t0
	add	r5, t1
	inline execute store success score r6 vm_regs if score r1 vm_regs matches 65536..
	add	r5, r7
	mov	r7, r6
	mul	r7, 65535
add	r7, 1
	mov	t0, r1
	div	t0, r7
	inline execute store success score r7 vm_regs if score t0 vm_regs matches 256..
	inline execute store success score t1 vm_regs unless score r3 vm_regs matches 0..
	mov	t2, r7
	mul	t2, 255
add	t2, 1
	div	t0, t2
	inline execute store success score t2 vm_regs if score t0 vm_regs matches 16..
	mul	t1, 31
	mov	t3, t2
	mul	t3, 15
add	t3, 1
	div	t0, t3
	inline execute store success score t3 vm_regs if score t0 vm_regs matches 4..
	add	t1, r5
	mov	r5, t3
	mul	r5, 3
add	r5, 1
	div	t0, r5
	inline execute store success score r5 vm_regs if score t0 vm_regs matches 2..
	mul	t3, 2
	mul	t2, 4
	mul	r7, 8
	mul	r6, 16
	add	r6, r7
	add	r6, t2
	add	r6, t3
	add	r6, r5
	inline execute store success score r7 vm_regs unless score r1 vm_regs matches 0..
	mul	r7, 31
	add	r7, r6
	sub	r7, t1
	mov	r5, r7
add	r5, -2147483648
	mov	r6, -2147483617
	jl	r5, r6, .LBB0_20
	jmp	.LBB0_18
.LBB0_18:
	mov	r5, 0
	mov	t0, 0
	jz	r4, .LBB0_43
	jmp	.LBB0_19
.LBB0_19:
	mov	r2, r4
	div	r2, 4
	mov	[r2], r0
add	r4, 4
	div	r4, 4
	mov	[r4], r1
	jmp	.LBB0_43
.LBB0_20:
	mov	t0, 31
	sub	t0, r7
add	r7, 1
	mov	r5, t0
	div	r5, 4
	rem	r5, 2
	mul	r5, 15
add	r5, 1
	mov	r6, t0
	div	r6, 2
	rem	r6, 2
	mul	r6, 3
add	r6, 1
	mul	r6, r5
	mov	r5, t0
	div	r5, 8
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mul	r5, r6
	mov	r6, t0
	div	r6, 16
	rem	r6, 2
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	rem	t0, 2
add	t0, 1
	mul	t0, r6
	mul	t0, r0
	mov	r6, r1
	div	r6, 1073741824
	div	r6, 2
	mov	r5, 0
	mov	t1, 0
	sub	t1, r6
	mov	r6, r7
	div	r6, 4
	rem	r6, 2
	mul	r6, 15
add	r6, 1
	mov	t2, r7
	div	t2, 2
	rem	t2, 2
	mul	t2, 3
add	t2, 1
	mul	t2, r6
	mov	r6, r7
	div	r6, 8
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mul	r6, t2
	mov	t2, r7
	div	t2, 16
	rem	t2, 2
	mul	t2, 65535
add	t2, 1
	mul	t2, r6
	mov	t3, -2147483648
	div	t3, t2
	mov	t4, r7
	rem	t4, 2
add	t4, 1
	div	t3, t4
	mul	t3, -2
	mul	t1, t3
	mov	r6, r1
	div	r6, t2
	div	r6, t4
	add	r6, t1
	mov	t1, r0
	div	t1, 1073741824
	div	t1, 2
	sub	r1, t1
	mul	r1, t3
	div	r0, t2
	div	r0, t4
	add	r1, r0
	mov	r0, t0
	jmp	.LBB0_36
.LBB0_21:
	jnz	r3, .LBB0_31
	jmp	.LBB0_22
.LBB0_22:
	mov	r5, r2
add	r5, -1
	mov	t4, r2
	mov	t5, r5
	call	__mcasm_and_255
	mov	r6, rax
	jnz	r6, .LBB0_27
	jmp	.LBB0_23
.LBB0_23:
	jz	r4, .LBB0_25
	jmp	.LBB0_24
.LBB0_24:
	mov	t4, r5
	mov	t5, r0
	call	__mcasm_and_255
	mov	r3, rax
	mov	r5, r4
	div	r5, 4
	mov	[r5], r3
add	r4, 4
	div	r4, 4
	mov	[r4], 0
.LBB0_25:
	mov	r3, 1
	mov	r5, r0
	mov	t0, r1
	je	r2, r3, .LBB0_43
	jmp	.LBB0_26
.LBB0_26:
	mov	r3, r2
	rem	r3, 65536
	inline execute store success score r3 vm_regs if score r3 vm_regs matches 0
	mov	r4, r3
	mul	r4, 65535
add	r4, 1
	div	r2, r4
	mov	r4, r2
	rem	r4, 256
	inline execute store success score r4 vm_regs if score r4 vm_regs matches 0
	mov	r5, r4
	mul	r5, 255
add	r5, 1
	div	r2, r5
	mov	r5, r2
	rem	r5, 16
	inline execute store success score r5 vm_regs if score r5 vm_regs matches 0
	mov	r6, r5
	mul	r6, 15
add	r6, 1
	div	r2, r6
	mov	r6, r2
	rem	r6, 4
	inline execute store success score r6 vm_regs if score r6 vm_regs matches 0
	mov	r7, r6
	mul	r7, 3
add	r7, 1
	div	r2, r7
	rem	r2, 2
	inline execute store success score r2 vm_regs if score r2 vm_regs matches 0
	mul	r6, 2
	mul	r5, 4
	mul	r4, 8
	mul	r3, 16
	add	r3, r4
	add	r3, r5
	add	r3, r6
	add	r3, r2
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
	rem	r3, 2
add	r3, 1
	div	r2, r3
	mov	r5, -2147483648
	div	r5, r4
	div	r5, r3
	mul	r5, -2
	mov	r6, r1
	div	r6, 1073741824
	div	r6, 2
	mov	t0, 0
	sub	t0, r6
	mul	t0, r5
	mov	r6, r0
	div	r6, r4
	div	r6, r3
	div	r0, 1073741824
	div	r0, 2
	sub	r1, r0
	mul	r1, r5
	add	r1, r6
	add	t0, r2
	mov	r5, r1
	jmp	.LBB0_43
.LBB0_27:
	inline execute store success score r5 vm_regs if score r2 vm_regs matches 65536..
	mov	r6, r5
	mul	r6, 65535
add	r6, 1
	mov	r7, r2
	div	r7, r6
	inline execute store success score r6 vm_regs if score r7 vm_regs matches 256..
	mov	t0, r6
	mul	t0, 255
add	t0, 1
	div	r7, t0
	inline execute store success score t0 vm_regs if score r7 vm_regs matches 16..
	mov	t1, t0
	mul	t1, 15
add	t1, 1
	div	r7, t1
	inline execute store success score t1 vm_regs if score r7 vm_regs matches 4..
	mov	t2, t1
	mul	t2, 3
add	t2, 1
	div	r7, t2
	inline execute store success score r7 vm_regs if score r7 vm_regs matches 2..
	mul	t1, 2
	mul	t0, 4
	mul	r6, 8
	mul	r5, 16
	add	r5, r6
	add	r5, t0
	add	r5, t1
	inline execute store success score r6 vm_regs if score r1 vm_regs matches 65536..
	add	r5, r7
	mov	r7, r6
	mul	r7, 65535
add	r7, 1
	mov	t0, r1
	div	t0, r7
	inline execute store success score r7 vm_regs if score t0 vm_regs matches 256..
	inline execute store success score t1 vm_regs unless score r2 vm_regs matches 0..
	mov	t2, r7
	mul	t2, 255
add	t2, 1
	div	t0, t2
	inline execute store success score t2 vm_regs if score t0 vm_regs matches 16..
	mul	t1, 31
	mov	t3, t2
	mul	t3, 15
add	t3, 1
	div	t0, t3
	inline execute store success score t3 vm_regs if score t0 vm_regs matches 4..
	add	t1, r5
	mov	r5, t3
	mul	r5, 3
add	r5, 1
	div	t0, r5
	inline execute store success score r5 vm_regs if score t0 vm_regs matches 2..
	mul	t3, 2
	mul	t2, 4
	mul	r7, 8
	mul	r6, 16
	add	r6, r7
	add	r6, t2
	add	r6, t3
	add	r6, r5
	inline execute store success score t0 vm_regs unless score r1 vm_regs matches 0..
	mul	t0, 31
	add	t0, r6
	sub	t0, t1
add	t0, 33
	mov	r6, 0
	mov	r7, 32
	mov	r5, 0
	je	t0, r7, .LBB0_36
	jmp	.LBB0_28
.LBB0_28:
	mov	r5, 31
	jg	t0, r5, .LBB0_30
	jmp	.LBB0_29
.LBB0_29:
	mov	t1, 32
	sub	t1, t0
	mov	r5, t1
	div	r5, 4
	rem	r5, 2
	mul	r5, 15
add	r5, 1
	mov	r6, t1
	div	r6, 2
	rem	r6, 2
	mul	r6, 3
add	r6, 1
	mul	r6, r5
	mov	r5, t1
	div	r5, 8
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mul	r5, r6
	mov	r6, t1
	div	r6, 16
	rem	r6, 2
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	rem	t1, 2
add	t1, 1
	mul	t1, r6
	mul	t1, r0
	mov	r6, r1
	div	r6, 1073741824
	div	r6, 2
	mov	r5, 0
	mov	r7, 0
	sub	r7, r6
	mov	r6, t0
	div	r6, 4
	rem	r6, 2
	mul	r6, 15
add	r6, 1
	mov	t2, t0
	div	t2, 2
	rem	t2, 2
	mul	t2, 3
add	t2, 1
	mul	t2, r6
	mov	r6, t0
	div	r6, 8
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mul	r6, t2
	mov	t2, t0
	div	t2, 16
	rem	t2, 2
	mul	t2, 65535
add	t2, 1
	mul	t2, r6
	mov	t3, -2147483648
	div	t3, t2
	mov	t4, t0
	rem	t4, 2
add	t4, 1
	div	t3, t4
	mul	t3, -2
	mul	r7, t3
	mov	r6, r1
	div	r6, t2
	div	r6, t4
	add	r6, r7
	mov	r7, r0
	div	r7, 1073741824
	div	r7, 2
	sub	r1, r7
	mul	r1, t3
	div	r0, t2
	div	r0, t4
	add	r1, r0
	mov	r7, t0
	mov	r0, t1
	jmp	.LBB0_36
.LBB0_30:
	mov	r5, 64
	sub	r5, t0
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
	rem	r5, 2
add	r5, 1
	mul	r5, r7
	mul	r5, r0
	mov	r7, t0
add	r7, -32
	mov	r6, r0
	div	r6, 1073741824
	div	r6, 2
	mov	t1, r1
	sub	t1, r6
	mov	r6, r7
	div	r6, 4
	rem	r6, 2
	mul	r6, 15
add	r6, 1
	mov	t2, r7
	div	t2, 2
	rem	t2, 2
	mul	t2, 3
add	t2, 1
	mul	t2, r6
	mov	r6, r7
	div	r6, 8
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mul	r6, t2
	mov	t2, r7
	div	t2, 16
	rem	t2, 2
	mul	t2, 65535
add	t2, 1
	mul	t2, r6
	mov	t3, -2147483648
	div	t3, t2
	rem	r7, 2
add	r7, 1
	div	t3, r7
	mul	t3, -2
	mul	t1, t3
	div	r0, t2
	div	r0, r7
	add	r0, t1
	mov	t1, r1
	div	t1, 1073741824
	div	t1, 2
	mov	r6, 0
	mov	t4, 0
	sub	t4, t1
	mul	t4, t3
	div	r1, t2
	div	r1, r7
	add	r1, t4
	mov	r7, t0
	jmp	.LBB0_36
.LBB0_31:
	inline execute store success score r5 vm_regs if score r3 vm_regs matches 65536..
	mov	r6, r5
	mul	r6, 65535
add	r6, 1
	mov	r7, r3
	div	r7, r6
	inline execute store success score r6 vm_regs if score r7 vm_regs matches 256..
	mov	t0, r6
	mul	t0, 255
add	t0, 1
	div	r7, t0
	inline execute store success score t0 vm_regs if score r7 vm_regs matches 16..
	mov	t1, t0
	mul	t1, 15
add	t1, 1
	div	r7, t1
	inline execute store success score t1 vm_regs if score r7 vm_regs matches 4..
	mov	t2, t1
	mul	t2, 3
add	t2, 1
	div	r7, t2
	inline execute store success score r7 vm_regs if score r7 vm_regs matches 2..
	mul	t1, 2
	mul	t0, 4
	mul	r6, 8
	mul	r5, 16
	add	r5, r6
	add	r5, t0
	add	r5, t1
	inline execute store success score r6 vm_regs if score r1 vm_regs matches 65536..
	add	r5, r7
	mov	r7, r6
	mul	r7, 65535
add	r7, 1
	mov	t0, r1
	div	t0, r7
	inline execute store success score r7 vm_regs if score t0 vm_regs matches 256..
	inline execute store success score t2 vm_regs unless score r3 vm_regs matches 0..
	mov	t1, r7
	mul	t1, 255
add	t1, 1
	div	t0, t1
	inline execute store success score t1 vm_regs if score t0 vm_regs matches 16..
	mul	t2, 31
	mov	t3, t1
	mul	t3, 15
add	t3, 1
	div	t0, t3
	inline execute store success score t3 vm_regs if score t0 vm_regs matches 4..
	add	t2, r5
	mov	r5, t3
	mul	r5, 3
add	r5, 1
	div	t0, r5
	inline execute store success score r5 vm_regs if score t0 vm_regs matches 2..
	mul	t3, 2
	mul	t1, 4
	mul	r7, 8
	mul	r6, 16
	add	r6, r7
	add	r6, t1
	add	r6, t3
	add	r6, r5
	inline execute store success score t1 vm_regs unless score r1 vm_regs matches 0..
	mul	t1, 31
	add	t1, r6
	sub	t1, t2
	mov	r5, t1
add	r5, -2147483648
	mov	r6, -2147483616
	jl	r5, r6, .LBB0_34
	jmp	.LBB0_32
.LBB0_32:
	mov	r5, 0
	mov	t0, 0
	jz	r4, .LBB0_43
	jmp	.LBB0_33
.LBB0_33:
	mov	r2, r4
	div	r2, 4
	mov	[r2], r0
add	r4, 4
	div	r4, 4
	mov	[r4], r1
	jmp	.LBB0_43
.LBB0_34:
	mov	t0, t1
add	t0, 1
	mov	r6, 0
	mov	r7, 32
	mov	r5, 0
	je	t0, r7, .LBB0_36
	jmp	.LBB0_35
.LBB0_35:
	mov	r7, 31
	sub	r7, t1
	mov	r5, r7
	div	r5, 4
	rem	r5, 2
	mul	r5, 15
add	r5, 1
	mov	r6, r7
	div	r6, 2
	rem	r6, 2
	mul	r6, 3
add	r6, 1
	mul	r6, r5
	mov	r5, r7
	div	r5, 8
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mul	r5, r6
	mov	r6, r7
	div	r6, 16
	rem	r6, 2
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	rem	r7, 2
add	r7, 1
	mul	r7, r6
	mov	t1, r0
	mul	t1, r7
	mov	r6, r1
	mul	r7, r1
	div	r1, 1073741824
	div	r1, 2
	mov	r5, 0
	mov	t2, 0
	sub	t2, r1
	mov	r1, t0
	div	r1, 4
	rem	r1, 2
	mul	r1, 15
add	r1, 1
	mov	t3, t0
	div	t3, 2
	rem	t3, 2
	mul	t3, 3
add	t3, 1
	mul	t3, r1
	mov	r1, t0
	div	r1, 8
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mul	r1, t3
	mov	t3, t0
	div	t3, 16
	rem	t3, 2
	mul	t3, 65535
add	t3, 1
	mul	t3, r1
	mov	r1, -2147483648
	div	r1, t3
	mov	t4, t0
	rem	t4, 2
add	t4, 1
	div	r1, t4
	mul	r1, -2
	mul	t2, r1
	div	r6, t3
	div	r6, t4
	mov	t5, r0
	div	t5, 1073741824
	div	t5, 2
	mov	t6, 0
	sub	t6, t5
	mul	t6, r1
	div	r0, t3
	div	r0, t4
	add	r0, t6
	mov	t4, r7
	mov	t5, r0
	call	__mcasm_and_255
	mov	r1, rax
	add	r0, r7
	sub	r0, r1
	add	r6, t2
	mov	r7, t0
	mov	r1, r0
	mov	r0, t1
.LBB0_36:
	mov	t1, 0
	mov	t2, r2
add	t2, -2147483648
	mov	t0, 0
.LBB0_37:                               // =>This Inner Loop Header: Depth=1
	mul	r6, 2
	mov	t3, r1
	div	t3, 1073741824
	div	t3, 2
	sub	r6, t3
	mul	r1, 2
	mov	t3, r0
	div	t3, 1073741824
	div	t3, 2
	sub	r1, t3
	mov	t3, r3
	sub	t3, r6
	mov	t4, t2
	sub	t4, r1
add	t4, -1
	inline execute store success score x1 vm_regs if score t4 vm_regs < t2 vm_regs
	add	x1, t3
add	x1, -1
	mov	x0, r2
	mov	x2, r3
	jl	x1, t1, .LBB0_39
	jmp	.LBB0_38
.LBB0_38:                               //   in Loop: Header=BB0_37 Depth=1
	mov	x0, 0
	mov	x2, 0
.LBB0_39:                               //   in Loop: Header=BB0_37 Depth=1
	mul	r0, 2
	mov	t3, r5
	div	t3, 1073741824
	div	t3, 2
	sub	r0, t3
	mul	r5, 2
	mov	t4, t0
	mov	t5, r5
	call	__mcasm_and_255
	mov	x3, rax
	add	r5, t0
	sub	r5, x3
	div	x1, 1073741824
	div	x1, 2
	mov	t0, 0
	sub	t0, x1
	mov	t3, x0
add	t3, -2147483648
	mov	t4, r1
add	t4, -2147483648
	inline execute store success score t3 vm_regs if score t4 vm_regs < t3 vm_regs
	sub	r6, x2
	sub	r6, t3
add	r7, -1
	sub	r1, x0
	jnz	r7, .LBB0_37
	jmp	.LBB0_40
.LBB0_40:
	mov	r2, r5
	div	r2, 1073741824
	div	r2, 2
	mul	r5, 2
	mul	r0, 2
	sub	r0, r2
	jz	r4, .LBB0_42
	jmp	.LBB0_41
.LBB0_41:
	mov	r2, r4
	div	r2, 4
	mov	[r2], r1
add	r4, 4
	div	r4, 4
	mov	[r4], r6
.LBB0_42:
	div	r5, 2
	mul	r5, 2
	mov	t4, t0
	mov	t5, r5
	call	__mcasm_and_255
	mov	r1, rax
	add	r5, t0
	sub	r5, r1
	mov	t0, r0
.LBB0_43:
	mov	rax, r5
	mov	x3, [rsp]
	mov	x2, [rsp+1]
	mov	x1, [rsp+2]
	mov	x0, [rsp+3]
add	rsp, 4
	ret
// -- End function

#ifndef __mcasm_and_255_defined
#define __mcasm_and_255_defined 1
__mcasm_and_255:
	mov	t6, 16
	mov	rax, t4
	rem	rax, t6
	mul	rax, t6
	mov	t3, t5
	rem	t3, t6
	add	rax, t3
	inline execute store result storage std:vm bitand.idx int 1 run scoreboard players get rax vm_regs
	inline function std:_internal/bit_and_nibble with storage std:vm bitand
	mov	t7, rax
	div	t4, t6
	div	t5, t6
	mov	rax, t4
	rem	rax, t6
	mul	rax, t6
	mov	t3, t5
	rem	t3, t6
	add	rax, t3
	inline execute store result storage std:vm bitand.idx int 1 run scoreboard players get rax vm_regs
	inline function std:_internal/bit_and_nibble with storage std:vm bitand
	mul	rax, 16
	add	t7, rax
	div	t4, t6
	div	t5, t6
	mov	rax, t4
	rem	rax, t6
	mul	rax, t6
	mov	t3, t5
	rem	t3, t6
	add	rax, t3
	inline execute store result storage std:vm bitand.idx int 1 run scoreboard players get rax vm_regs
	inline function std:_internal/bit_and_nibble with storage std:vm bitand
	mul	rax, 256
	add	t7, rax
	div	t4, t6
	div	t5, t6
	mov	rax, t4
	rem	rax, t6
	mul	rax, t6
	mov	t3, t5
	rem	t3, t6
	add	rax, t3
	inline execute store result storage std:vm bitand.idx int 1 run scoreboard players get rax vm_regs
	inline function std:_internal/bit_and_nibble with storage std:vm bitand
	mul	rax, 4096
	add	t7, rax
	div	t4, t6
	div	t5, t6
	mov	rax, t4
	rem	rax, t6
	mul	rax, t6
	mov	t3, t5
	rem	t3, t6
	add	rax, t3
	inline execute store result storage std:vm bitand.idx int 1 run scoreboard players get rax vm_regs
	inline function std:_internal/bit_and_nibble with storage std:vm bitand
	mul	rax, 65536
	add	t7, rax
	div	t4, t6
	div	t5, t6
	mov	rax, t4
	rem	rax, t6
	mul	rax, t6
	mov	t3, t5
	rem	t3, t6
	add	rax, t3
	inline execute store result storage std:vm bitand.idx int 1 run scoreboard players get rax vm_regs
	inline function std:_internal/bit_and_nibble with storage std:vm bitand
	mul	rax, 1048576
	add	t7, rax
	div	t4, t6
	div	t5, t6
	mov	rax, t4
	rem	rax, t6
	mul	rax, t6
	mov	t3, t5
	rem	t3, t6
	add	rax, t3
	inline execute store result storage std:vm bitand.idx int 1 run scoreboard players get rax vm_regs
	inline function std:_internal/bit_and_nibble with storage std:vm bitand
	mul	rax, 16777216
	add	t7, rax
	div	t4, t6
	div	t5, t6
	mov	rax, t4
	rem	rax, t6
	mul	rax, t6
	mov	t3, t5
	rem	t3, t6
	add	rax, t3
	inline execute store result storage std:vm bitand.idx int 1 run scoreboard players get rax vm_regs
	inline function std:_internal/bit_and_nibble with storage std:vm bitand
	mul	rax, 268435456
	add	rax, t7
	ret
#endif
