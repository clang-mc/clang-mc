cabi 2
#include "_ll_std"

#define __cmpsf2 __lesf2
#define __eqsf2 __lesf2
#define __ltsf2 __lesf2
#define __nesf2 __lesf2
#define __gtsf2 __gesf2
// -- Begin function __lesf2
__lesf2:                                // @__lesf2
// %bb.0:
	mov	r2, r0
	div	r2, 1073741824
	div	r2, 2
	mul	r2, -2147483648
	mov	r3, r0
	sub	r3, r2
	jg	r3, 2139095040, .LBB0_9
// %bb.1:
	mov	r2, r1
	div	r2, 1073741824
	div	r2, 2
	mov	r5, r2
	mul	r5, -2147483648
	mov	r4, r1
	sub	r4, r5
	jge	r4, 2139095041, .LBB0_9
// %bb.2:
	inline execute store success score r3 vm_regs unless score r3 vm_regs matches 0
	inline execute store success score r4 vm_regs unless score r4 vm_regs matches 0
	add	r4, r3
	jz	r4, .LBB0_3
// %bb.4:
	mov	r3, 0
	sub	r3, r2
	mov	rax, -1
	mul	r3, r0
	jl	r3, 0, .LBB0_6
// %bb.5:
	jl	r0, r1, .LBB0_8
.LBB0_7:
	inline execute store success score rax vm_regs unless score r0 vm_regs = r1 vm_regs
.LBB0_8:
	ret
.LBB0_9:
	mov	rax, 1
	ret
.LBB0_3:
	mov	rax, 0
	ret
.LBB0_6:
	jle	r0, r1, .LBB0_7
	jmp	.LBB0_8
// -- End function
// -- Begin function __gesf2
__gesf2:                                // @__gesf2
// %bb.0:
	mov	r2, r0
	div	r2, 1073741824
	div	r2, 2
	mul	r2, -2147483648
	mov	r3, r0
	sub	r3, r2
	jg	r3, 2139095040, .LBB1_9
// %bb.1:
	mov	r2, r1
	div	r2, 1073741824
	div	r2, 2
	mov	r5, r2
	mul	r5, -2147483648
	mov	r4, r1
	sub	r4, r5
	jge	r4, 2139095041, .LBB1_9
// %bb.2:
	inline execute store success score r3 vm_regs unless score r3 vm_regs matches 0
	inline execute store success score r4 vm_regs unless score r4 vm_regs matches 0
	add	r4, r3
	jz	r4, .LBB1_3
// %bb.4:
	mov	r3, 0
	sub	r3, r2
	mov	rax, -1
	mul	r3, r0
	jl	r3, 0, .LBB1_6
// %bb.5:
	jl	r0, r1, .LBB1_8
.LBB1_7:
	inline execute store success score rax vm_regs unless score r0 vm_regs = r1 vm_regs
.LBB1_8:
	ret
.LBB1_9:
	mov	rax, -1
	ret
.LBB1_3:
	mov	rax, 0
	ret
.LBB1_6:
	jle	r0, r1, .LBB1_7
	jmp	.LBB1_8
// -- End function
// -- Begin function __unordsf2
__unordsf2:                             // @__unordsf2
// %bb.0:
	mov	r2, r0
	div	r2, 1073741824
	div	r2, 2
	mul	r2, -2147483648
	sub	r0, r2
	mov	r2, r1
	div	r2, 1073741824
	div	r2, 2
	mul	r2, -2147483648
	sub	r1, r2
add	r1, -2147483648
	mov	rax, 1
	inline execute if score r0 vm_regs matches ..2139095040 if score r1 vm_regs matches ..-8388608 run scoreboard players set rax vm_regs 0
	ret
// -- End function
