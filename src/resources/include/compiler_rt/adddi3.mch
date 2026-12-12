cabi 2
#include "_ll_std"

// -- Begin function __adddi3
__adddi3:                               // @__adddi3
// %bb.0:
	mov	rax, r0
	add	rax, r2
	mov	r0, rax
add	r0, -2147483648
add	r2, -2147483648
	inline execute store success score t0 vm_regs if score r0 vm_regs < r2 vm_regs
	add	r1, r3
	add	t0, r1
	ret
// -- End function
