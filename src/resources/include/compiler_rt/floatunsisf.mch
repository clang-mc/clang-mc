cabi 2
#include "_ll_std"

// -- Begin function __floatunsisf
__floatunsisf:                          // @__floatunsisf
// %bb.0:
	jl	r0, 0, .LBB0_2
// %bb.1:
	call	__floatsisf
	ret
.LBB0_2:
	mov	rax, r0
	div	rax, 256
	rem	rax, 16777216
	mov	r1, rax
	rem	r1, 8388608
	rem	r0, 256
	rem	rax, 2
	add	rax, r0
add	rax, 127
	div	rax, 256
	add	rax, r1
add	rax, 1325400064
	ret
// -- End function
