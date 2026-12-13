cabi 2
#include "_ll_std"

// -- Begin function __divdf3
__divdf3:                               // @__divdf3
// %bb.0:
sub	rsp, 4
	mov	[rsp+3], x0
	mov	[rsp+2], x1
	mov	[rsp+1], x2
	mov	[rsp], x3
	mov	r6, r1
	div	r6, 1048576
	rem	r6, 2048
	mov	t0, r3
	div	t0, 1048576
	rem	t0, 2048
	mov	r4, r3
	add	r4, r1
	mov	t4, r3
	mov	t5, r1
	call	__mcasm_and_255
	mov	r5, rax
	add	r5, r5
	sub	r4, r5
	div	r4, 1073741824
	div	r4, 2
	mul	r4, -2147483648
	mov	r7, r1
	rem	r7, 1048576
	mov	r5, r3
	mov	t1, r6
add	t1, 2147481601
	mov	t2, 2147481602
	rem	r5, 1048576
	jl	t1, t2, .LBB0_2
	jmp	.LBB0_1
.LBB0_1:
	mov	t2, t0
add	t2, -2047
add	t2, -2147483648
	mov	t3, 2147481601
	mov	t1, 0
	jg	t2, t3, .LBB0_19
	jmp	.LBB0_2
.LBB0_2:
	mov	t1, r1
	div	t1, 1073741824
	div	t1, 2
	mul	t1, -2147483648
	mov	t2, r1
	sub	t2, t1
	inline execute store success score t1 vm_regs unless score t2 vm_regs matches 2146435072..
	inline execute store success score t3 vm_regs if score r0 vm_regs matches 0
	sub	t3, t1
	inline execute store success score t4 vm_regs if score t2 vm_regs matches 2146435072
	mul	t4, t3
	add	t4, t1
	jnz	t4, .LBB0_4
	jmp	.LBB0_3
.LBB0_3:
	mov	r2, r1
	div	r2, 524288
	rem	r2, 2
	mul	r2, 524288
	sub	r1, r2
add	r1, 524288
	jmp	.LBB0_32
.LBB0_4:
	mov	t1, r3
	div	t1, 1073741824
	div	t1, 2
	mul	t1, -2147483648
	mov	r1, r3
	sub	r1, t1
	inline execute store success score t1 vm_regs if score r2 vm_regs matches 0
	inline execute store success score t3 vm_regs unless score r1 vm_regs matches 2146435072..
	sub	t1, t3
	inline execute store success score t4 vm_regs if score r1 vm_regs matches 2146435072
	mul	t4, t1
	add	t4, t3
	jnz	t4, .LBB0_6
	jmp	.LBB0_5
.LBB0_5:
	mov	r0, r3
	div	r0, 524288
	rem	r0, 2
	mul	r0, 524288
	sub	r3, r0
add	r3, 524288
	mov	r0, r2
	mov	r1, r3
	jmp	.LBB0_32
.LBB0_6:
	inline execute store success score t1 vm_regs unless score r0 vm_regs matches 0
	inline execute store success score r3 vm_regs unless score t2 vm_regs matches 2146435072
	add	r3, t1
	jnz	r3, .LBB0_9
	jmp	.LBB0_7
.LBB0_7:
	inline execute store success score r0 vm_regs unless score r2 vm_regs matches 0
	inline execute store success score r2 vm_regs unless score r1 vm_regs matches 2146435072
	add	r2, r0
	mov	r1, 2146959360
	mov	r0, 0
	jz	r2, .LBB0_32
	jmp	.LBB0_8
.LBB0_8:
add	r4, 2146435072
	mov	r1, r4
	jmp	.LBB0_32
.LBB0_9:
	inline execute store success score r3 vm_regs unless score r2 vm_regs matches 0
	inline execute store success score t3 vm_regs unless score r1 vm_regs matches 2146435072
	add	t3, r3
	jnz	t3, .LBB0_11
	jmp	.LBB0_10
.LBB0_10:
	mov	r0, 0
	mov	r1, r4
	jmp	.LBB0_32
.LBB0_11:
	inline execute store success score t3 vm_regs unless score t2 vm_regs matches 0
	add	t1, t3
	jnz	t1, .LBB0_13
	jmp	.LBB0_12
.LBB0_12:
	inline execute store success score r0 vm_regs unless score r1 vm_regs matches 0
	add	r3, r0
	inline execute store success score r0 vm_regs if score r3 vm_regs matches 0
	mov	r1, 2146959360
	sub	r1, r4
	mul	r1, r0
	add	r1, r4
	mov	r0, 0
	jmp	.LBB0_32
.LBB0_13:
	inline execute store success score t1 vm_regs unless score r1 vm_regs matches 0
	add	r3, t1
	jnz	r3, .LBB0_15
	jmp	.LBB0_14
.LBB0_14:
add	r4, 2146435072
	mov	r0, 0
	mov	r1, r4
	jmp	.LBB0_32
.LBB0_15:
	mov	r3, 1048575
	mov	t1, 0
	jg	t2, r3, .LBB0_17
	jmp	.LBB0_16
.LBB0_16:
	inline execute store success score t1 vm_regs if score r0 vm_regs matches 65536..
	mov	t2, t1
	mul	t2, 65535
add	t2, 1
	mov	t3, r0
	div	t3, t2
	inline execute store success score t2 vm_regs if score t3 vm_regs matches 256..
	mov	t4, t2
	mul	t4, 255
add	t4, 1
	div	t3, t4
	inline execute store success score t4 vm_regs if score t3 vm_regs matches 16..
	mov	t5, t4
	mul	t5, 15
add	t5, 1
	div	t3, t5
	inline execute store success score t5 vm_regs if score t3 vm_regs matches 4..
	mov	t6, t5
	mul	t6, 3
add	t6, 1
	div	t3, t6
	inline execute store success score t3 vm_regs if score t3 vm_regs matches 2..
	mul	t5, 2
	mul	t4, 4
	mul	t2, 8
	mul	t1, 16
	add	t1, t2
	add	t1, t4
	add	t1, t5
	add	t1, t3
	inline execute store success score t2 vm_regs unless score r0 vm_regs matches 0..
	inline execute store success score t3 vm_regs if score r7 vm_regs matches 65536..
	mul	t2, 31
	mov	t4, t3
	mul	t4, 65535
add	t4, 1
	mov	t5, r7
	div	t5, t4
	inline execute store success score t4 vm_regs if score t5 vm_regs matches 256..
	add	t2, t1
	mov	t1, t4
	mul	t1, 255
add	t1, 1
	div	t5, t1
	inline execute store success score t1 vm_regs if score t5 vm_regs matches 16..
	mov	t6, 63
	mov	t7, t1
	mul	t7, 15
add	t7, 1
	div	t5, t7
	inline execute store success score t7 vm_regs if score t5 vm_regs matches 4..
	sub	t6, t2
	mov	t2, t7
	mul	t2, 3
add	t2, 1
	div	t5, t2
	inline execute store success score t2 vm_regs if score t5 vm_regs matches 2..
	mul	t7, 2
	mul	t1, 4
	mul	t4, 8
	mul	t3, 16
	add	t3, t4
	add	t3, t1
	add	t3, t7
	add	t3, t2
	inline execute store success score t1 vm_regs unless score r7 vm_regs matches 0..
	mul	t1, 31
	add	t1, t3
	add	t1, t6
	mov	t2, 31
	sub	t2, t1
	inline execute store success score t3 vm_regs unless score r7 vm_regs matches 0
	mul	t3, t2
	add	t3, t6
	mov	t2, t3
add	t2, -11
	mov	t1, 12
	sub	t1, t3
	mov	t3, t2
	div	t3, 4
	rem	t3, 2
	mul	t3, 15
add	t3, 1
	mov	t4, t2
	div	t4, 2
	rem	t4, 2
	mul	t4, 3
add	t4, 1
	mul	t4, t3
	mov	t3, t2
	div	t3, 8
	rem	t3, 2
	mul	t3, 255
add	t3, 1
	mul	t3, t4
	mov	t4, t2
	div	t4, 16
	rem	t4, 2
	mul	t4, 65535
add	t4, 1
	mul	t4, t3
	mov	t3, t2
	rem	t3, 2
	mov	t5, 2
	sub	t5, t3
add	t3, 1
	mul	t3, t4
	mul	r7, t3
	mov	t6, 1073741824
	mul	t3, r0
	div	r0, 2
	div	t6, t4
	mov	t4, r0
	div	t4, 1073741824
	mul	t4, -2147483648
	sub	r0, t4
	div	r0, t6
	div	r0, t5
	add	r0, r7
	mov	r7, t3
	sub	r7, r0
	div	t2, 32
	mul	r7, t2
	add	r7, r0
	mov	r0, 0
	sub	r0, t3
	mul	r0, t2
	add	r0, t3
.LBB0_17:
	jg	r1, r3, .LBB0_19
	jmp	.LBB0_18
.LBB0_18:
	inline execute store success score r1 vm_regs if score r2 vm_regs matches 65536..
	mov	r3, r1
	mul	r3, 65535
add	r3, 1
	mov	t2, r2
	div	t2, r3
	inline execute store success score r3 vm_regs if score t2 vm_regs matches 256..
	mov	t3, r3
	mul	t3, 255
add	t3, 1
	div	t2, t3
	inline execute store success score t3 vm_regs if score t2 vm_regs matches 16..
	mov	t4, t3
	mul	t4, 15
add	t4, 1
	div	t2, t4
	inline execute store success score t4 vm_regs if score t2 vm_regs matches 4..
	mov	t5, t4
	mul	t5, 3
add	t5, 1
	div	t2, t5
	inline execute store success score t2 vm_regs if score t2 vm_regs matches 2..
	mul	t4, 2
	mul	t3, 4
	mul	r3, 8
	mul	r1, 16
	add	r1, r3
	add	r1, t3
	add	r1, t4
	add	r1, t2
	inline execute store success score r3 vm_regs unless score r2 vm_regs matches 0..
	inline execute store success score t2 vm_regs if score r5 vm_regs matches 65536..
	mul	r3, 31
	mov	t3, t2
	mul	t3, 65535
add	t3, 1
	mov	t4, r5
	div	t4, t3
	inline execute store success score t3 vm_regs if score t4 vm_regs matches 256..
	add	r3, r1
	mov	r1, t3
	mul	r1, 255
add	r1, 1
	div	t4, r1
	inline execute store success score r1 vm_regs if score t4 vm_regs matches 16..
	mov	t5, 63
	mov	t6, r1
	mul	t6, 15
add	t6, 1
	div	t4, t6
	inline execute store success score t6 vm_regs if score t4 vm_regs matches 4..
	sub	t5, r3
	mov	r3, t6
	mul	r3, 3
add	r3, 1
	div	t4, r3
	inline execute store success score r3 vm_regs if score t4 vm_regs matches 2..
	mul	t6, 2
	mul	r1, 4
	mul	t3, 8
	mul	t2, 16
	add	t2, t3
	add	t2, r1
	add	t2, t6
	add	t2, r3
	inline execute store success score r1 vm_regs unless score r5 vm_regs matches 0..
	mul	r1, 31
	add	r1, t2
	add	r1, t5
	mov	r3, 31
	sub	r3, r1
	inline execute store success score r1 vm_regs unless score r5 vm_regs matches 0
	mul	r1, r3
	add	r1, t5
	mov	r3, r1
add	r3, -11
	mov	t2, r3
	div	t2, 4
	rem	t2, 2
	mul	t2, 15
add	t2, 1
	mov	t3, r3
	div	t3, 2
	rem	t3, 2
	mul	t3, 3
add	t3, 1
	mul	t3, t2
	mov	t2, r3
	div	t2, 8
	rem	t2, 2
	mul	t2, 255
add	t2, 1
	mul	t2, t3
	mov	t3, r3
	div	t3, 16
	rem	t3, 2
	mul	t3, 65535
add	t3, 1
	mul	t3, t2
	mov	t2, r3
	rem	t2, 2
	mov	t4, 2
	sub	t4, t2
add	t2, 1
	mul	t2, t3
	mul	r5, t2
	mov	t5, 1073741824
	mul	t2, r2
	div	r2, 2
	div	t5, t3
	mov	t3, r2
	div	t3, 1073741824
	mul	t3, -2147483648
	sub	r2, t3
	div	r2, t5
	div	r2, t4
	add	r2, r5
	mov	r5, t2
	sub	r5, r2
	div	r3, 32
	mul	r5, r3
	add	r5, r2
	mov	r2, 0
	sub	r2, t2
	mul	r2, r3
	add	r1, t1
add	r1, -12
	add	r2, t2
	mov	t1, r1
.LBB0_19:
	mov	r1, r5
	div	r1, 1048576
	rem	r1, 2
	mul	r1, 1048576
	sub	r5, r1
add	r5, 1048576
	mov	r3, r5
	mul	r3, 2048
	mov	r1, r2
	div	r1, 2097152
	rem	r1, 2048
	add	r1, r3
	mov	t4, 1963258675
	sub	t4, r1
	mov	t5, t4
	mov	r3, r1
	div	r3, 65536
	rem	r3, 65536
	rem	t5, 65536
	mov	t3, r3
	mov	t2, r1
	rem	t2, 65536
	mul	t3, t5
	mov	t6, t2
	mul	t6, t5
	div	t6, 65536
	rem	t6, 65536
	add	t6, t3
	mov	t3, t6
	div	t3, 65536
	rem	t3, 65536
	rem	t6, 65536
	mov	t7, t4
	div	t7, 65536
	rem	t7, 65536
	mov	rax, t2
	mul	rax, t7
	add	rax, t6
	div	rax, 65536
	rem	rax, 65536
	add	rax, t3
	mov	t3, r3
	mul	t3, t7
	add	t3, rax
	mov	t6, 0
	sub	t6, t3
	mov	t3, t6
	div	t3, 65536
	rem	t3, 65536
	mov	rax, t3
	mul	rax, t5
	mov	x0, t6
	rem	x0, 65536
	mul	t5, x0
	div	t5, 65536
	rem	t5, 65536
	add	t5, rax
	mov	rax, t5
	div	rax, 65536
	rem	rax, 65536
	rem	t5, 65536
	mul	x0, t7
	add	x0, t5
	div	x0, 65536
	rem	x0, 65536
	add	x0, rax
	mul	t3, t7
	add	t3, x0
	mul	t6, t4
	mul	t3, 2
	div	t6, 1073741824
	div	t6, 2
	sub	t3, t6
	mov	t5, t3
	div	t5, 65536
	rem	t5, 65536
	mov	t4, t5
	mov	t6, t3
	rem	t6, 65536
	mul	t4, t2
	mov	t7, t6
	mul	t7, t2
	div	t7, 65536
	rem	t7, 65536
	add	t7, t4
	mov	t4, t7
	div	t4, 65536
	rem	t4, 65536
	rem	t7, 65536
	mov	rax, t6
	mul	rax, r3
	add	rax, t7
	div	rax, 65536
	rem	rax, 65536
	add	rax, t4
	mov	t7, t5
	mul	t7, r3
	add	t7, rax
	mov	t4, 0
	sub	t4, t7
	mov	t7, t4
	rem	t7, 65536
	mov	rax, t5
	mul	rax, t7
	mul	t7, t6
	div	t7, 65536
	rem	t7, 65536
	add	t7, rax
	mov	rax, t7
	div	rax, 65536
	rem	rax, 65536
	rem	t7, 65536
	mul	t3, t4
	div	t4, 65536
	rem	t4, 65536
	mul	t6, t4
	add	t6, t7
	div	t6, 65536
	rem	t6, 65536
	add	t6, rax
	mul	t4, t5
	add	t4, t6
	mul	t4, 2
	div	t3, 1073741824
	div	t3, 2
	sub	t4, t3
	mov	t7, r7
	mov	t5, t4
	div	t5, 65536
	rem	t5, 65536
	div	t7, 1048576
	mov	t3, t5
	mov	t6, t4
	rem	t6, 65536
	mul	t3, t2
	mov	rax, t6
	mul	rax, t2
	div	rax, 65536
	rem	rax, 65536
	add	rax, t3
	rem	t7, 2
	mov	t3, rax
	div	t3, 65536
	rem	t3, 65536
	rem	rax, 65536
	mov	x0, t6
	mul	x0, r3
	add	x0, rax
	div	x0, 65536
	rem	x0, 65536
	add	x0, t3
	mov	rax, t5
	mul	rax, r3
	add	rax, x0
	mov	t3, 0
	sub	t3, rax
	mul	t7, 1048576
	mov	rax, t3
	rem	rax, 65536
	mov	x0, t5
	mul	x0, rax
	mul	rax, t6
	div	rax, 65536
	rem	rax, 65536
	add	rax, x0
	sub	r7, t7
	mov	t7, rax
	div	t7, 65536
	rem	t7, 65536
	rem	rax, 65536
	mul	t4, t3
	div	t3, 65536
	rem	t3, 65536
	mul	t6, t3
	add	t6, rax
	div	t6, 65536
	rem	t6, 65536
	add	t6, t7
	mul	t3, t5
	add	t3, t6
	mul	t3, 2
	div	t4, 1073741824
	div	t4, 2
	sub	t3, t4
add	t3, -1
	sub	r6, t0
	mov	t5, r2
	mov	t0, t3
	rem	t0, 65536
	mov	t4, r3
	mul	t4, t0
	mov	t6, t2
	mul	t6, t0
	div	t6, 65536
	rem	t6, 65536
	add	t6, t4
	mul	t5, 2048
	mov	t7, t6
	div	t7, 65536
	rem	t7, 65536
	rem	t6, 65536
	mov	t4, t3
	div	t4, 65536
	rem	t4, 65536
	mul	t2, t4
	add	t2, t6
	div	t2, 65536
	rem	t2, 65536
	add	t2, t7
	mul	r3, t4
	mov	t6, t5
	div	t6, 65536
	rem	t6, 65536
	add	r3, t2
	mov	t2, t6
	rem	t5, 65536
	mul	t2, t0
	mov	t7, t5
	mul	t7, t0
	div	t7, 65536
	rem	t7, 65536
	add	t7, t2
	mul	r1, t3
	mov	t2, t7
	div	t2, 65536
	rem	t2, 65536
	rem	t7, 65536
	mul	t5, t4
	add	t5, t7
	div	t5, 65536
	rem	t5, 65536
	add	t5, t2
	mul	t6, t4
	add	t6, t5
	add	t6, r1
	mov	t2, 1
	sub	t2, t6
add	t6, -2147483648
add	r1, -2147483648
	inline execute store success score r1 vm_regs if score t6 vm_regs < r1 vm_regs
	add	r1, r3
	inline execute store success score r3 vm_regs unless score t6 vm_regs matches ..-2147483647
	add	r3, r1
	mov	r1, 0
	sub	r1, r3
	add	r6, t1
	mov	t1, r1
	rem	t1, 65536
	mov	r3, t4
	mul	r3, t1
	mul	t1, t0
	div	t1, 65536
	rem	t1, 65536
	add	t1, r3
add	r7, 1048576
	mov	r3, r6
	mov	t6, t1
	div	t6, 65536
	rem	t6, 65536
	rem	t1, 65536
	mov	t5, t2
	mov	t7, t2
	mul	t2, t3
	mul	t3, r1
	div	r1, 65536
	rem	r1, 65536
	mov	rax, t0
	mul	rax, r1
	add	rax, t1
	div	rax, 65536
	rem	rax, 65536
	add	rax, t6
	mul	r1, t4
	add	r1, rax
	mul	r1, 2
	mov	t1, t3
	div	t1, 1073741824
	div	t5, 65536
	rem	t5, 65536
	div	t1, 2
	mov	t6, t5
	mul	t6, t0
	rem	t7, 65536
	mul	t0, t7
	div	t0, 65536
	rem	t0, 65536
	add	t0, t6
	sub	r1, t1
	mov	t1, t0
	div	t1, 65536
	rem	t1, 65536
	rem	t0, 65536
	mul	t7, t4
	add	t7, t0
	div	t7, 65536
	rem	t7, 65536
	add	t7, t1
	mul	t5, t4
	add	t5, t7
	mul	t3, 2
	mov	t1, t5
	mul	t1, 2
	div	t2, 1073741824
	div	t2, 2
	sub	t1, t2
	div	t5, 1073741824
	div	t5, 2
	sub	r1, t5
	add	t1, t3
add	t3, -2147483648
	mov	t0, t1
add	t0, -2147483648
	inline execute store success score t2 vm_regs if score t0 vm_regs < t3 vm_regs
	add	t2, r1
	mov	r1, t1
add	r1, 2147483423
	inline execute store success score t4 vm_regs if score r1 vm_regs < t0 vm_regs
	add	t4, t2
add	t4, -1
add	t1, -225
	mov	r1, r7
	mul	r1, 2
	mov	t3, r0
	div	t3, 1073741824
	div	t3, 2
	mov	t0, r0
	mul	t0, 2
	mov	t2, t1
	div	t2, 65536
	rem	t2, 65536
	mov	t6, t0
	rem	t6, 65536
	mov	t5, t2
	mov	x1, t1
	rem	x1, 65536
	mul	t5, t6
	mov	t7, x1
	mul	t7, t6
	div	t7, 65536
	rem	t7, 65536
	add	t7, t5
	sub	r1, t3
	mov	t5, t7
	div	t5, 65536
	rem	t5, 65536
	rem	t7, 65536
	mov	t3, t0
	div	t3, 65536
	rem	t3, 65536
	mov	x0, x1
	mul	x0, t3
	add	x0, t7
	div	x0, 65536
	rem	x0, 65536
	add	x0, t5
	mov	t5, t2
	mul	t5, t3
	mov	rax, r1
	rem	rax, 65536
	mov	t7, t2
	mul	t7, rax
	mov	x2, x1
	mul	x2, rax
	div	x2, 65536
	rem	x2, 65536
	add	x2, t7
	add	t5, x0
	mov	t7, x2
	div	t7, 65536
	rem	t7, 65536
	rem	x2, 65536
	mov	x0, r1
	div	x0, 65536
	rem	x0, 65536
	mul	x1, x0
	add	x1, x2
	div	x1, 65536
	rem	x1, 65536
	add	x1, t7
	mul	t2, x0
	mov	t7, t4
	div	t7, 65536
	rem	t7, 65536
	add	t2, x1
	mov	x1, t7
	mul	x1, t6
	mov	x2, t4
	rem	x2, 65536
	mul	t6, x2
	div	t6, 65536
	rem	t6, 65536
	add	t6, x1
	mul	t1, r1
	mov	x1, t6
	div	x1, 65536
	rem	x1, 65536
	rem	t6, 65536
	mov	x3, x2
	mul	x3, t3
	add	x3, t6
	div	x3, 65536
	rem	x3, 65536
	add	x3, x1
	mul	t3, t7
	add	t3, x3
	mov	t6, t4
	mov	x1, t7
	mul	x1, rax
	mul	rax, x2
	div	rax, 65536
	rem	rax, 65536
	add	rax, x1
	mul	t6, t0
	mov	x1, rax
	div	x1, 65536
	rem	x1, 65536
	rem	rax, 65536
	mul	x2, x0
	add	x2, rax
	div	x2, 65536
	rem	x2, 65536
	add	x2, x1
	mul	t7, x0
	add	t7, x2
	mul	t4, r1
	add	t1, t5
add	t5, -2147483648
add	t1, -2147483648
	inline execute store success score t5 vm_regs if score t1 vm_regs < t5 vm_regs
	add	t6, t1
	inline execute store success score t1 vm_regs if score t6 vm_regs < t1 vm_regs
	add	t1, t5
	add	t4, t3
add	t3, -2147483648
	mov	t5, t4
add	t5, -2147483648
	inline execute store success score t3 vm_regs if score t5 vm_regs < t3 vm_regs
	add	t4, t2
	add	t3, t7
	mov	t2, t4
add	t2, -2147483648
	inline execute store success score t6 vm_regs if score t2 vm_regs < t5 vm_regs
	add	t4, t1
	add	t6, t3
	mov	t1, t4
add	t1, -2147483648
	inline execute store success score t5 vm_regs if score t1 vm_regs < t2 vm_regs
	add	t5, t6
add	r3, 1023
	mov	t2, t5
add	t2, -2147483648
	mov	t3, -2145386497
	mov	t1, 0
	jg	t2, t3, .LBB0_23
	jmp	.LBB0_20
.LBB0_20:
	inline execute store success score t3 vm_regs unless score t2 vm_regs matches -2146435072..
add	r6, 1022
	rem	t3, 2
	mov	r7, 2
	mov	t1, t4
	div	t1, 2
	sub	r7, t3
	mov	t2, t1
	div	t2, 1073741824
	mul	t2, -2147483648
	sub	t1, t2
	div	t1, 1073741824
	div	t1, r7
add	t3, 1
	mov	t2, t5
	mul	t2, t3
	add	t2, t1
	mov	r7, 1048576
	mul	t3, t4
	jl	t5, r7, .LBB0_22
	jmp	.LBB0_21
.LBB0_21:
	mov	r6, r3
.LBB0_22:
	mov	r3, r2
	mov	r7, t3
	div	r7, 65536
	rem	r7, 65536
	rem	r3, 65536
	mov	t1, r7
	mul	t1, r3
	mov	t4, t3
	rem	t4, 65536
	mul	r3, t4
	div	r3, 65536
	rem	r3, 65536
	add	r3, t1
	mul	r0, 2097152
	mov	t1, r3
	div	t1, 65536
	rem	t1, 65536
	rem	r3, 65536
	mov	t5, r2
	div	t5, 65536
	rem	t5, 65536
	mul	t4, t5
	add	t4, r3
	div	t4, 65536
	rem	t4, 65536
	add	t4, t1
	mul	t5, r7
	add	t5, t4
	mov	r3, t3
	mul	r3, r5
	add	r3, t5
	mov	r7, t2
	mul	r7, r2
	add	r7, r3
	mov	r3, t3
	mul	r3, r2
	sub	r0, r7
	inline execute store success score r7 vm_regs unless score r3 vm_regs matches 0
	sub	r0, r7
	mov	t1, 0
add	r6, -1
	sub	t1, r3
	mov	r3, r6
	jmp	.LBB0_24
.LBB0_23:
	mov	t2, t5
	div	t2, 2
	mov	r1, t2
	div	r1, 1073741824
	div	t4, 2
	mul	r1, -2147483648
	mov	r6, t4
	div	r6, 1073741824
	mul	r6, -2147483648
	sub	t4, r6
	mul	t5, -2147483648
	add	t5, t4
	sub	t2, r1
	mov	t0, r0
	mov	r1, t5
	div	r1, 65536
	rem	r1, 65536
	mov	r6, r2
	rem	r6, 65536
	mov	t3, r1
	mul	t3, r6
	mov	t4, t5
	rem	t4, 65536
	mul	r6, t4
	div	r6, 65536
	rem	r6, 65536
	add	r6, t3
	mul	r0, 1048576
	mov	t3, r6
	div	t3, 65536
	rem	t3, 65536
	rem	r6, 65536
	mov	t6, r2
	div	t6, 65536
	rem	t6, 65536
	mul	t4, t6
	add	t4, r6
	div	t4, 65536
	rem	t4, 65536
	add	t4, t3
	mul	t6, r1
	add	t6, t4
	mov	r1, t5
	mul	r1, r5
	add	r1, t6
	mov	r6, t2
	mul	r6, r2
	add	r6, r1
	mov	r1, t5
	mul	r1, r2
	sub	r0, r6
	inline execute store success score r6 vm_regs unless score r1 vm_regs matches 0
	sub	r0, r6
	sub	t1, r1
	mov	t3, t5
	mov	r1, r7
.LBB0_24:
	mov	r6, 2047
	jl	r3, r6, .LBB0_26
	jmp	.LBB0_25
.LBB0_25:
add	r4, 2146435072
	mov	r0, 0
	mov	r1, r4
	jmp	.LBB0_32
.LBB0_26:
	mov	r6, 1
	jl	r3, r6, .LBB0_28
	jmp	.LBB0_27
.LBB0_27:
	rem	t2, 1048576
	mul	r3, 1048576
	add	r3, t2
	mov	r1, t1
	div	r1, 1073741824
	div	r1, 2
	mul	r0, 2
	sub	r0, r1
	mul	t1, 2
	jmp	.LBB0_31
.LBB0_28:
	mov	r0, -53
	jg	r3, r0, .LBB0_30
	jmp	.LBB0_29
.LBB0_29:
	mov	r0, 0
	mov	r1, r4
	jmp	.LBB0_32
.LBB0_30:
	mov	r0, 1
	sub	r0, r3
add	r3, 52
	mov	r6, r0
	div	r6, 4
	rem	r6, 2
	mul	r6, 15
add	r6, 1
	mov	r7, r0
	div	r7, 2
	rem	r7, 2
	mul	r7, 3
add	r7, 1
	mul	r7, r6
	mov	r6, r0
	div	r6, 8
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mul	r6, r7
	mov	t4, r0
	div	t4, 16
	rem	t4, 2
	mul	t4, 65535
add	t4, 1
	mul	t4, r6
	mov	r6, t2
	div	r6, t4
	mov	t5, r0
	rem	t5, 2
add	t5, 1
	div	r6, t5
	mov	t6, -2147483648
	div	t6, t4
	div	t6, t5
	mul	t6, -2
	mov	t7, t2
	div	t7, 1073741824
	div	t7, 2
	mov	t1, 0
	mov	r7, 0
	sub	r7, t7
	mul	r7, t6
	add	r7, r6
	mov	r6, 0
	sub	r6, r7
	div	r0, 32
	mul	r6, r0
	add	r6, r7
	mov	t7, t3
	div	t7, t4
	div	t7, t5
	div	t3, 1073741824
	div	t3, 2
	sub	t2, t3
	mul	t2, t6
	add	t2, t7
	sub	r7, t2
	mul	r7, r0
	mov	r0, t0
	div	r0, 2
	add	r7, t2
	mov	t2, r0
	div	t2, 1073741824
	mul	t2, -2147483648
	sub	r0, t2
	mov	t2, r3
	div	t2, 4
	rem	t2, 2
	mul	t2, 15
add	t2, 1
	mov	t3, r3
	div	t3, 2
	rem	t3, 2
	mul	t3, 3
add	t3, 1
	mul	t3, t2
	mov	t2, r3
	div	t2, 8
	rem	t2, 2
	mul	t2, 255
add	t2, 1
	mul	t2, t3
	mov	t3, r3
	div	t3, 16
	rem	t3, 2
	mul	t3, 65535
add	t3, 1
	mul	t3, t2
	mov	t2, 1073741824
	div	t2, t3
	div	r0, t2
	mov	t2, r3
	rem	t2, 2
	mov	t4, 2
	sub	t4, t2
	div	r0, t4
add	t2, 1
	mul	t2, t3
	mul	r1, t2
	add	r1, r0
	mul	t2, t0
	div	r3, 32
	sub	t1, t2
	mul	t1, r3
	add	t1, t2
	mov	t0, t2
	sub	t0, r1
	mul	t0, r3
	mov	r3, r7
	mov	t2, r5
	mul	t2, r7
	mov	r0, r2
	mul	r0, r7
	mov	t3, r7
	mov	t4, r2
	div	t4, 65536
	rem	t4, 65536
	rem	r7, 65536
	mov	t5, t4
	mul	t5, r7
	mov	t6, r2
	rem	t6, 65536
	mul	r7, t6
	div	r7, 65536
	rem	r7, 65536
	add	r7, t5
	add	t0, r1
	mov	r1, r7
	div	r1, 65536
	rem	r1, 65536
	rem	r7, 65536
	div	r3, 65536
	rem	r3, 65536
	mul	t6, r3
	add	t6, r7
	div	t6, 65536
	rem	t6, 65536
	add	t6, r1
	mul	r3, t4
	add	r3, t6
	mov	r1, r2
	mul	r1, r6
	add	r1, r3
	add	t2, r1
	mul	t2, 2
	mov	r1, r0
	mul	r1, 2
	div	r0, 1073741824
	div	r0, 2
	sub	r0, t2
	add	r0, t0
	mov	r3, t1
	sub	t1, r1
add	r1, -2147483648
add	r3, -2147483648
	inline execute store success score r1 vm_regs if score r3 vm_regs < r1 vm_regs
	sub	r0, r1
	mov	r3, r6
.LBB0_31:
	mov	r1, t3
	rem	r1, 2
add	r1, -2147483648
	add	t1, r1
	inline execute store success score r1 vm_regs if score t1 vm_regs < r1 vm_regs
	add	r1, r0
add	r2, -2147483648
	inline execute store success score r0 vm_regs if score t1 vm_regs > r2 vm_regs
	inline execute store success score r2 vm_regs if score r1 vm_regs = r5 vm_regs
add	r1, -2147483648
add	r5, -2147483648
	inline execute store success score r1 vm_regs if score r1 vm_regs > r5 vm_regs
	sub	r0, r1
	mul	r0, r2
	add	r0, r1
	add	r0, t3
	mov	r1, r0
add	r1, -2147483648
add	t3, -2147483648
	inline execute store success score r1 vm_regs if score r1 vm_regs < t3 vm_regs
	add	r1, r3
	mov	t4, r1
	mov	t5, r4
	call	__mcasm_and_255
	mov	r2, rax
	add	r1, r4
	sub	r1, r2
.LBB0_32:
	mov	rax, r0
	mov	t0, r1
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
