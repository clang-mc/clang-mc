cabi 2
#include "_ll_std"

// -- Begin function __divdi3
__divdi3:                               // @__divdi3
// %bb.0:
sub	rsp, 1
	mov	[rsp], x0                       // 4-byte Spill
	mov	r4, r1
	div	r4, 1073741824
	div	r4, 2
	mov	x0, r3
	div	x0, 1073741824
	div	x0, 2
	mov	r5, r4
	add	r5, r1
	mul	r1, r4
	add	r1, r1
	add	r1, r5
	mov	r5, r4
	mov	r6, x0
	add	r6, r3
	mul	r3, x0
	mov	r7, x0
	mov	t0, x0
	mov	t1, x0
	add	t1, r4
	mul	x0, r4
	add	r4, r0
	mul	r5, r0
	add	r5, r5
	add	r4, r5
	add	r0, r5
add	r4, -2147483648
	mov	r5, r0
add	r5, -2147483648
	inline execute store success score r4 vm_regs if score r5 vm_regs < r4 vm_regs
	add	r1, r4
	add	r3, r3
	add	r3, r6
	add	r7, r2
	mul	t0, r2
	add	t0, t0
	add	r7, t0
	add	r2, t0
add	r7, -2147483648
	mov	r4, r2
add	r4, -2147483648
	inline execute store success score r4 vm_regs if score r4 vm_regs < r7 vm_regs
	add	r3, r4
	add	x0, x0
	mov	r4, 0
	add	x0, t1
	call	__udivmoddi4
	mov	r0, rax
	add	r0, x0
	mov	r1, rax
	mul	r1, x0
	add	r1, r1
	add	r0, r1
	mov	r2, t0
	mul	r2, x0
	add	r2, r2
	add	t0, r2
add	r0, -2147483648
add	x0, -2147483648
	inline execute store success score r0 vm_regs if score r0 vm_regs < x0 vm_regs
	sub	t0, r0
	add	rax, r1
	mov	x0, [rsp]                       // 4-byte Reload
add	rsp, 1
	ret
// -- End function
