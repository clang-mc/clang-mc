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
	mov	r4, 2139095040
	mov	rax, 1
	jg	r3, r4, .LBB0_8
	jmp	.LBB0_1
.LBB0_1:
	mov	r2, r1
	div	r2, 1073741824
	div	r2, 2
	mov	r6, r2
	mul	r6, -2147483648
	mov	r5, r1
	sub	r5, r6
	jg	r5, r4, .LBB0_8
	jmp	.LBB0_2
.LBB0_2:
	inline execute store success score r3 vm_regs unless score r3 vm_regs matches 0
	inline execute store success score r4 vm_regs unless score r5 vm_regs matches 0
	add	r4, r3
	mov	rax, 0
	jz	r4, .LBB0_8
	jmp	.LBB0_3
.LBB0_3:
	mov	r3, 0
	mov	r4, 0
	sub	r4, r2
	mul	r4, r0
	jl	r4, r3, .LBB0_6
	jmp	.LBB0_4
.LBB0_4:
	mov	rax, -1
	jl	r0, r1, .LBB0_8
	jmp	.LBB0_5
.LBB0_5:
	inline execute store success score rax vm_regs unless score r0 vm_regs = r1 vm_regs
	jmp	.LBB0_8
.LBB0_6:
	mov	rax, -1
	jg	r0, r1, .LBB0_8
	jmp	.LBB0_7
.LBB0_7:
	inline execute store success score rax vm_regs unless score r0 vm_regs = r1 vm_regs
.LBB0_8:
	ret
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
	mov	r4, 2139095040
	mov	rax, -1
	jg	r3, r4, .LBB1_8
	jmp	.LBB1_1
.LBB1_1:
	mov	r2, r1
	div	r2, 1073741824
	div	r2, 2
	mov	r6, r2
	mul	r6, -2147483648
	mov	r5, r1
	sub	r5, r6
	jg	r5, r4, .LBB1_8
	jmp	.LBB1_2
.LBB1_2:
	inline execute store success score r3 vm_regs unless score r3 vm_regs matches 0
	inline execute store success score r4 vm_regs unless score r5 vm_regs matches 0
	add	r4, r3
	mov	rax, 0
	jz	r4, .LBB1_8
	jmp	.LBB1_3
.LBB1_3:
	mov	r3, 0
	mov	r4, 0
	sub	r4, r2
	mul	r4, r0
	jl	r4, r3, .LBB1_6
	jmp	.LBB1_4
.LBB1_4:
	mov	rax, -1
	jl	r0, r1, .LBB1_8
	jmp	.LBB1_5
.LBB1_5:
	inline execute store success score rax vm_regs unless score r0 vm_regs = r1 vm_regs
	jmp	.LBB1_8
.LBB1_6:
	mov	rax, -1
	jg	r0, r1, .LBB1_8
	jmp	.LBB1_7
.LBB1_7:
	inline execute store success score rax vm_regs unless score r0 vm_regs = r1 vm_regs
.LBB1_8:
	ret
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
	inline execute store success score r2 vm_regs unless score r0 vm_regs matches ..2139095040
add	r1, -2147483648
	inline execute store success score r1 vm_regs unless score r1 vm_regs matches ..-8388608
	mov	r0, r2
	add	r0, r1
	rem	r1, 16
	rem	r2, 16
	mul	r2, 16
	add	r2, r1
	inline execute store result storage std:vm bitand.idx int 1 run scoreboard players get r2 vm_regs
	inline function std:_internal/bit_and_nibble with storage std:vm bitand
	mov	r1, rax
	sub	r0, r1
	mov	rax, r0
	ret
// -- End function
