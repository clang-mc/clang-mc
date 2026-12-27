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
	mov	r6, r1
	sub	r6, r4
	inline execute store success score r4 vm_regs unless score r6 vm_regs matches ..2146435072
	inline execute store success score r5 vm_regs unless score r0 vm_regs matches 0
	inline execute if score r6 vm_regs matches 2146435072 run scoreboard players operation r4 vm_regs = r5 vm_regs
	jnz	r4, .LBB0_10
// %bb.1:
	mov	r4, r3
	div	r4, 1073741824
	div	r4, 2
	mov	t0, r4
	mul	t0, -2147483648
	mov	r7, r3
	sub	r7, t0
	inline execute store success score t0 vm_regs if score r2 vm_regs matches 0
	inline execute store success score t1 vm_regs unless score r7 vm_regs matches 2146435072..
	inline execute if score r7 vm_regs matches 2146435072 run scoreboard players operation t1 vm_regs = t0 vm_regs
	jz	t1, .LBB0_10
// %bb.2:
	inline execute store success score r6 vm_regs unless score r6 vm_regs matches 0
	inline execute store success score r7 vm_regs unless score r7 vm_regs matches 0
	add	r7, r6
	inline execute store success score r6 vm_regs unless score r2 vm_regs matches 0
	add	r6, r5
	inline execute store success score r5 vm_regs unless score r6 vm_regs matches 0
	inline execute store success score r6 vm_regs unless score r7 vm_regs matches 0
	add	r6, r5
	jz	r6, .LBB0_3
// %bb.4:
	mov	r5, 0
	sub	r5, r4
	mov	r4, r2
add	r4, -2147483648
	mul	r5, r1
	jl	r5, 0, .LBB0_6
// %bb.5:
	mov	r5, r0
add	r5, -2147483648
	inline execute store success score r4 vm_regs if score r5 vm_regs < r4 vm_regs
	inline execute store success score r5 vm_regs if score r1 vm_regs < r3 vm_regs
	inline execute if score r1 vm_regs = r3 vm_regs run scoreboard players operation r5 vm_regs = r4 vm_regs
	mov	rax, -1
	jnz	r5, .LBB0_9
.LBB0_8:
	inline execute store success score r0 vm_regs unless score r0 vm_regs = r2 vm_regs
	inline execute store success score r1 vm_regs unless score r1 vm_regs = r3 vm_regs
	add	r1, r0
	inline execute store success score rax vm_regs unless score r1 vm_regs matches 0
.LBB0_9:
	ret
.LBB0_10:
	mov	rax, 1
	ret
.LBB0_3:
	mov	rax, 0
	ret
.LBB0_6:
	mov	r5, r0
add	r5, -2147483648
	inline execute store success score r4 vm_regs if score r5 vm_regs > r4 vm_regs
	inline execute store success score r5 vm_regs if score r1 vm_regs > r3 vm_regs
	inline execute if score r1 vm_regs = r3 vm_regs run scoreboard players operation r5 vm_regs = r4 vm_regs
	mov	rax, -1
	jz	r5, .LBB0_8
	jmp	.LBB0_9
// -- End function
// -- Begin function __gedf2
__gedf2:                                // @__gedf2
// %bb.0:
	mov	r4, r1
	div	r4, 1073741824
	div	r4, 2
	mul	r4, -2147483648
	mov	r6, r1
	sub	r6, r4
	inline execute store success score r4 vm_regs unless score r6 vm_regs matches ..2146435072
	inline execute store success score r5 vm_regs unless score r0 vm_regs matches 0
	inline execute if score r6 vm_regs matches 2146435072 run scoreboard players operation r4 vm_regs = r5 vm_regs
	jnz	r4, .LBB1_10
// %bb.1:
	mov	r4, r3
	div	r4, 1073741824
	div	r4, 2
	mov	t0, r4
	mul	t0, -2147483648
	mov	r7, r3
	sub	r7, t0
	inline execute store success score t0 vm_regs if score r2 vm_regs matches 0
	inline execute store success score t1 vm_regs unless score r7 vm_regs matches 2146435072..
	inline execute if score r7 vm_regs matches 2146435072 run scoreboard players operation t1 vm_regs = t0 vm_regs
	jz	t1, .LBB1_10
// %bb.2:
	inline execute store success score r6 vm_regs unless score r6 vm_regs matches 0
	inline execute store success score r7 vm_regs unless score r7 vm_regs matches 0
	add	r7, r6
	inline execute store success score r6 vm_regs unless score r2 vm_regs matches 0
	add	r6, r5
	inline execute store success score r5 vm_regs unless score r6 vm_regs matches 0
	inline execute store success score r6 vm_regs unless score r7 vm_regs matches 0
	add	r6, r5
	jz	r6, .LBB1_3
// %bb.4:
	mov	r5, 0
	sub	r5, r4
	mov	r4, r2
add	r4, -2147483648
	mul	r5, r1
	jl	r5, 0, .LBB1_6
// %bb.5:
	mov	r5, r0
add	r5, -2147483648
	inline execute store success score r4 vm_regs if score r5 vm_regs < r4 vm_regs
	inline execute store success score r5 vm_regs if score r1 vm_regs < r3 vm_regs
	inline execute if score r1 vm_regs = r3 vm_regs run scoreboard players operation r5 vm_regs = r4 vm_regs
	mov	rax, -1
	jnz	r5, .LBB1_9
.LBB1_8:
	inline execute store success score r0 vm_regs unless score r0 vm_regs = r2 vm_regs
	inline execute store success score r1 vm_regs unless score r1 vm_regs = r3 vm_regs
	add	r1, r0
	inline execute store success score rax vm_regs unless score r1 vm_regs matches 0
.LBB1_9:
	ret
.LBB1_10:
	mov	rax, -1
	ret
.LBB1_3:
	mov	rax, 0
	ret
.LBB1_6:
	mov	r5, r0
add	r5, -2147483648
	inline execute store success score r4 vm_regs if score r5 vm_regs > r4 vm_regs
	inline execute store success score r5 vm_regs if score r1 vm_regs > r3 vm_regs
	inline execute if score r1 vm_regs = r3 vm_regs run scoreboard players operation r5 vm_regs = r4 vm_regs
	mov	rax, -1
	jz	r5, .LBB1_8
	jmp	.LBB1_9
// -- End function
// -- Begin function __unorddf2
__unorddf2:                             // @__unorddf2
// %bb.0:
	mov	r4, r1
	div	r4, 1073741824
	div	r4, 2
	mul	r4, -2147483648
	sub	r1, r4
	inline execute store success score r4 vm_regs unless score r1 vm_regs matches ..2146435072
	inline execute store success score r0 vm_regs unless score r0 vm_regs matches 0
	inline execute if score r1 vm_regs matches 2146435072 run scoreboard players operation r4 vm_regs = r0 vm_regs
	mov	rax, 1
	jnz	r4, .LBB2_2
// %bb.1:
	mov	r0, r3
	div	r0, 1073741824
	div	r0, 2
	mul	r0, -2147483648
	sub	r3, r0
	mov	r0, r3
add	r0, -2147483648
	inline execute store success score rax vm_regs unless score r0 vm_regs matches ..-1048576
	inline execute store success score r0 vm_regs unless score r2 vm_regs matches 0
	inline execute if score r3 vm_regs matches 2146435072 run scoreboard players operation rax vm_regs = r0 vm_regs
.LBB2_2:
	rem	rax, 2
	ret
// -- End function
