cabi 2
#include "_ll_std"

// -- Begin function __subdi3
__subdi3:                               // @__subdi3
// %bb.0:
	mov	rax, r0
	sub	rax, r2
	sub	r1, r3
add	r2, -2147483648
add	r0, -2147483648
	inline execute store success score r0 vm_regs if score r0 vm_regs < r2 vm_regs
	sub	r1, r0
	mov	t0, r1
	ret
// -- End function
