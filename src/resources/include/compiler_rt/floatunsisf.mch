cabi 2
#include "_ll_std"

// -- Begin function __floatunsisf
__floatunsisf:                          // @__floatunsisf
// %bb.0:
	mov	r1, 0
	jl	r0, r1, .LBB0_2
	jmp	.LBB0_1
.LBB0_1:
	call	__floatsisf
	jmp	.LBB0_3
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
.LBB0_3:
	ret
// -- End function
