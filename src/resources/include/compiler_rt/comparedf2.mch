cabi 2
#include "_ll_std"

#define __cmpdf2 __ledf2
#define __eqdf2 __ledf2
#define __ltdf2 __ledf2
#define __nedf2 __ledf2
#define __gtdf2 __gedf2

// -- Begin function __ledf2
__ledf2:                                // @__ledf2
// %bb.0:
	mov	r4, r1
	div	r4, 1073741824
	div	r4, 2
	mul	r4, -2147483648
	mov	r5, r1
	sub	r5, r4
	inline execute store success score r4 vm_regs unless score r0 vm_regs matches 0
	inline execute store success score r6 vm_regs unless score r5 vm_regs matches ..2146435072
	mov	r7, r4
	sub	r7, r6
	inline execute store success score t0 vm_regs if score r5 vm_regs matches 2146435072
	mul	t0, r7
	add	t0, r6
	mov	rax, 1
	jnz	t0, .LBB0_8
	jmp	.LBB0_1
.LBB0_1:
	mov	r6, r3
	div	r6, 1073741824
	div	r6, 2
	mov	r7, r6
	mul	r7, -2147483648
	mov	t0, r3
	sub	t0, r7
	inline execute store success score r7 vm_regs unless score r2 vm_regs matches 0
	inline execute store success score t1 vm_regs unless score t0 vm_regs matches ..2146435072
	mov	t2, r7
	sub	t2, t1
	inline execute store success score t3 vm_regs if score t0 vm_regs matches 2146435072
	mul	t3, t2
	add	t3, t1
	jnz	t3, .LBB0_8
	jmp	.LBB0_2
.LBB0_2:
	inline execute store success score r5 vm_regs unless score r5 vm_regs matches 0
	inline execute store success score t0 vm_regs unless score t0 vm_regs matches 0
	add	t0, r5
	add	r7, r4
	inline execute store success score r4 vm_regs unless score r7 vm_regs matches 0
	inline execute store success score r5 vm_regs unless score t0 vm_regs matches 0
	add	r5, r4
	mov	rax, 0
	jz	r5, .LBB0_8
	jmp	.LBB0_3
.LBB0_3:
	mov	r4, 0
	mov	r5, 0
	sub	r5, r6
	mul	r5, r1
	jl	r5, r4, .LBB0_6
	jmp	.LBB0_4
.LBB0_4:
	inline execute store success score r4 vm_regs if score r1 vm_regs < r3 vm_regs
	mov	r5, r2
add	r5, -2147483648
	mov	r6, r0
add	r6, -2147483648
	inline execute store success score r5 vm_regs if score r6 vm_regs < r5 vm_regs
	sub	r5, r4
	inline execute store success score r6 vm_regs if score r1 vm_regs = r3 vm_regs
	mul	r6, r5
	add	r6, r4
	mov	rax, -1
	jnz	r6, .LBB0_8
	jmp	.LBB0_5
.LBB0_5:
	inline execute store success score r0 vm_regs unless score r0 vm_regs = r2 vm_regs
	inline execute store success score r1 vm_regs unless score r1 vm_regs = r3 vm_regs
	add	r1, r0
	inline execute store success score rax vm_regs unless score r1 vm_regs matches 0
	jmp	.LBB0_8
.LBB0_6:
	inline execute store success score r4 vm_regs if score r1 vm_regs > r3 vm_regs
	mov	r5, r2
add	r5, -2147483648
	mov	r6, r0
add	r6, -2147483648
	inline execute store success score r5 vm_regs if score r6 vm_regs > r5 vm_regs
	sub	r5, r4
	inline execute store success score r6 vm_regs if score r1 vm_regs = r3 vm_regs
	mul	r6, r5
	add	r6, r4
	mov	rax, -1
	jnz	r6, .LBB0_8
	jmp	.LBB0_7
.LBB0_7:
	inline execute store success score r0 vm_regs unless score r0 vm_regs = r2 vm_regs
	inline execute store success score r1 vm_regs unless score r1 vm_regs = r3 vm_regs
	add	r1, r0
	inline execute store success score rax vm_regs unless score r1 vm_regs matches 0
.LBB0_8:
	ret
// -- End function
// -- Begin function __gedf2
__gedf2:                                // @__gedf2
// %bb.0:
	mov	r4, r1
	div	r4, 1073741824
	div	r4, 2
	mul	r4, -2147483648
	mov	r5, r1
	sub	r5, r4
	inline execute store success score r4 vm_regs unless score r0 vm_regs matches 0
	inline execute store success score r6 vm_regs unless score r5 vm_regs matches ..2146435072
	mov	r7, r4
	sub	r7, r6
	inline execute store success score t0 vm_regs if score r5 vm_regs matches 2146435072
	mul	t0, r7
	add	t0, r6
	mov	rax, -1
	jnz	t0, .LBB1_8
	jmp	.LBB1_1
.LBB1_1:
	mov	r6, r3
	div	r6, 1073741824
	div	r6, 2
	mov	r7, r6
	mul	r7, -2147483648
	mov	t0, r3
	sub	t0, r7
	inline execute store success score r7 vm_regs unless score r2 vm_regs matches 0
	inline execute store success score t1 vm_regs unless score t0 vm_regs matches ..2146435072
	mov	t2, r7
	sub	t2, t1
	inline execute store success score t3 vm_regs if score t0 vm_regs matches 2146435072
	mul	t3, t2
	add	t3, t1
	jnz	t3, .LBB1_8
	jmp	.LBB1_2
.LBB1_2:
	inline execute store success score r5 vm_regs unless score r5 vm_regs matches 0
	inline execute store success score t0 vm_regs unless score t0 vm_regs matches 0
	add	t0, r5
	add	r7, r4
	inline execute store success score r4 vm_regs unless score r7 vm_regs matches 0
	inline execute store success score r5 vm_regs unless score t0 vm_regs matches 0
	add	r5, r4
	mov	rax, 0
	jz	r5, .LBB1_8
	jmp	.LBB1_3
.LBB1_3:
	mov	r4, 0
	mov	r5, 0
	sub	r5, r6
	mul	r5, r1
	jl	r5, r4, .LBB1_6
	jmp	.LBB1_4
.LBB1_4:
	inline execute store success score r4 vm_regs if score r1 vm_regs < r3 vm_regs
	mov	r5, r2
add	r5, -2147483648
	mov	r6, r0
add	r6, -2147483648
	inline execute store success score r5 vm_regs if score r6 vm_regs < r5 vm_regs
	sub	r5, r4
	inline execute store success score r6 vm_regs if score r1 vm_regs = r3 vm_regs
	mul	r6, r5
	add	r6, r4
	mov	rax, -1
	jnz	r6, .LBB1_8
	jmp	.LBB1_5
.LBB1_5:
	inline execute store success score r0 vm_regs unless score r0 vm_regs = r2 vm_regs
	inline execute store success score r1 vm_regs unless score r1 vm_regs = r3 vm_regs
	add	r1, r0
	inline execute store success score rax vm_regs unless score r1 vm_regs matches 0
	jmp	.LBB1_8
.LBB1_6:
	inline execute store success score r4 vm_regs if score r1 vm_regs > r3 vm_regs
	mov	r5, r2
add	r5, -2147483648
	mov	r6, r0
add	r6, -2147483648
	inline execute store success score r5 vm_regs if score r6 vm_regs > r5 vm_regs
	sub	r5, r4
	inline execute store success score r6 vm_regs if score r1 vm_regs = r3 vm_regs
	mul	r6, r5
	add	r6, r4
	mov	rax, -1
	jnz	r6, .LBB1_8
	jmp	.LBB1_7
.LBB1_7:
	inline execute store success score r0 vm_regs unless score r0 vm_regs = r2 vm_regs
	inline execute store success score r1 vm_regs unless score r1 vm_regs = r3 vm_regs
	add	r1, r0
	inline execute store success score rax vm_regs unless score r1 vm_regs matches 0
.LBB1_8:
	ret
// -- End function
// -- Begin function __unorddf2
__unorddf2:                             // @__unorddf2
// %bb.0:
	mov	r4, r1
	div	r4, 1073741824
	div	r4, 2
	mul	r4, -2147483648
	sub	r1, r4
	mov	r4, r3
	div	r4, 1073741824
	div	r4, 2
	mul	r4, -2147483648
	sub	r3, r4
	inline execute store success score r4 vm_regs if score r1 vm_regs matches 2146435072
add	r1, -2147483648
	inline execute store success score r1 vm_regs unless score r1 vm_regs matches ..-1048576
	inline execute store success score r5 vm_regs unless score r0 vm_regs matches 0
	sub	r5, r1
	mul	r5, r4
	add	r5, r1
	inline execute store success score r0 vm_regs if score r3 vm_regs matches 2146435072
add	r3, -2147483648
	inline execute store success score r1 vm_regs unless score r3 vm_regs matches ..-1048576
	inline execute store success score r2 vm_regs unless score r2 vm_regs matches 0
	sub	r2, r1
	mul	r2, r0
	add	r2, r1
	mov	r0, r5
	add	r0, r2
	rem	r2, 16
	rem	r5, 16
	mul	r5, 16
	add	r5, r2
	inline execute store result storage std:vm bitand.idx int 1 run scoreboard players get r5 vm_regs
	inline function std:_internal/bit_and_nibble with storage std:vm bitand
	mov	r1, rax
	sub	r0, r1
	mov	rax, r0
	ret
// -- End function
