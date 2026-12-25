#once

cabi 2
#include "_ll_std"

cinit
	mov	r0, mcasm_static_0ca18dc6c7407d464c08880073795a58
	mov	r1, mcasm_static_d701b5dce02c7b559e1a069c5600aa7e
	mul	r1, 4
	mov	[r0], r1
	mov	r1, mcasm_static_fe6102167b8dd44b057ce42fb8e4b15c
	mul	r1, 4
	mov	[r0+1], r1
	mov	r1, mcasm_static_fe6102167b8dd44b057ce42fb8e4b15c
	mul	r1, 4
	mov	[r0+2], r1
	mov	r1, mcasm_static_fe6102167b8dd44b057ce42fb8e4b15c
	mul	r1, 4
	mov	[r0+3], r1
	mov	r1, mcasm_static_fe6102167b8dd44b057ce42fb8e4b15c
	mul	r1, 4
	mov	[r0+4], r1
	mov	r1, mcasm_static_fe6102167b8dd44b057ce42fb8e4b15c
	mul	r1, 4
	mov	[r0+5], r1
	mov	r1, mcasm_static_fe6102167b8dd44b057ce42fb8e4b15c
	mul	r1, 4
	mov	[r0+6], r1
	mov	r1, mcasm_static_fe6102167b8dd44b057ce42fb8e4b15c
	mul	r1, 4
	mov	[r0+7], r1
	mov	r1, mcasm_static_fe6102167b8dd44b057ce42fb8e4b15c
	mul	r1, 4
	mov	[r0+8], r1
	mov	r1, mcasm_static_fe6102167b8dd44b057ce42fb8e4b15c
	mul	r1, 4
	mov	[r0+9], r1
	mov	r0, mcasm_static_e275a564673ff1f841ce9427a05616ee
	movd	r1, __mc_sqrtf_domain
	mov	[r0], r1
	movd	r1, two_way_long_needle
	mov	[r0+1], r1
	movd	r1, two_way_long_needle.66
	mov	[r0+2], r1
	ret

// -- Begin function cabs
cabs:                                   // @cabs
// %bb.0:
sub	rsp, 4
	mov	[rsp+3], x0
	mov	[rsp+2], x1
	mov	[rsp+1], x2
	mov	[rsp], x3
	mov	r1, r0
	div	r1, 4
	mov	x0, [r1]
	mov	r3, r0
add	r3, 4
	div	r3, 4
	mov	r1, r0
add	r1, 8
	div	r1, 4
	mov	r2, [r1]
add	r0, 12
	div	r0, 4
	mov	r1, [r0]
	mov	x1, [r3]
	mov	r0, r2
	mov	r3, r1
	call	__muldf3
	mov	x2, rax
	mov	x3, t0
	mov	r0, x0
	mov	r1, x1
	mov	r2, x0
	mov	r3, x1
	call	__muldf3
	mov	r1, t0
	mov	r0, rax
	mov	r2, x2
	mov	r3, x3
	call	__adddf3
	mov	r1, t0
	mov	r0, rax
	mov	x3, [rsp]
	mov	x2, [rsp+1]
	mov	x1, [rsp+2]
	mov	x0, [rsp+3]
add	rsp, 4
	jmp	sqrt
// -- End function
// -- Begin function creal
creal:                                  // @creal
// %bb.0:
	mov	r1, r0
	div	r1, 4
	mov	rax, [r1]
add	r0, 4
	div	r0, 4
	mov	t0, [r0]
	ret
// -- End function
// -- Begin function cimag
cimag:                                  // @cimag
// %bb.0:
	mov	r1, r0
add	r1, 8
	div	r1, 4
	mov	rax, [r1]
add	r0, 12
	div	r0, 4
	mov	t0, [r0]
	ret
// -- End function
// -- Begin function cabsf
cabsf:                                  // @cabsf
// %bb.0:
sub	rsp, 2
	mov	[rsp+1], x0
	mov	[rsp], x1
	mov	r1, r0
	div	r1, 4
add	r0, 4
	div	r0, 4
	mov	r0, [r0]
	mov	x0, [r1]
	mov	r1, r0
	call	__mulsf3
	mov	x1, rax
	mov	r0, x0
	mov	r1, x0
	call	__mulsf3
	mov	r0, rax
	mov	r1, x1
	call	__addsf3
	mov	r0, rax
	mov	x1, [rsp]
	mov	x0, [rsp+1]
add	rsp, 2
	jmp	sqrtf
// -- End function
// -- Begin function crealf
crealf:                                 // @crealf
// %bb.0:
	div	r0, 4
	mov	rax, [r0]
	ret
// -- End function
// -- Begin function cimagf
cimagf:                                 // @cimagf
// %bb.0:
add	r0, 4
	div	r0, 4
	mov	rax, [r0]
	ret
// -- End function
// -- Begin function cabsl
cabsl:                                  // @cabsl
// %bb.0:
sub	rsp, 4
	mov	[rsp+3], x0
	mov	[rsp+2], x1
	mov	[rsp+1], x2
	mov	[rsp], x3
	mov	r1, r0
	div	r1, 4
	mov	x0, [r1]
	mov	r3, r0
add	r3, 4
	div	r3, 4
	mov	r1, r0
add	r1, 8
	div	r1, 4
	mov	r2, [r1]
add	r0, 12
	div	r0, 4
	mov	r1, [r0]
	mov	x1, [r3]
	mov	r0, r2
	mov	r3, r1
	call	__muldf3
	mov	x2, rax
	mov	x3, t0
	mov	r0, x0
	mov	r1, x1
	mov	r2, x0
	mov	r3, x1
	call	__muldf3
	mov	r1, t0
	mov	r0, rax
	mov	r2, x2
	mov	r3, x3
	call	__adddf3
	mov	r1, t0
	mov	r0, rax
	mov	x3, [rsp]
	mov	x2, [rsp+1]
	mov	x1, [rsp+2]
	mov	x0, [rsp+3]
add	rsp, 4
	jmp	sqrt
// -- End function
// -- Begin function creall
creall:                                 // @creall
// %bb.0:
	mov	r1, r0
	div	r1, 4
	mov	rax, [r1]
add	r0, 4
	div	r0, 4
	mov	t0, [r0]
	ret
// -- End function
// -- Begin function cimagl
cimagl:                                 // @cimagl
// %bb.0:
	mov	r1, r0
add	r1, 8
	div	r1, 4
	mov	rax, [r1]
add	r0, 12
	div	r0, 4
	mov	t0, [r0]
	ret
// -- End function
// -- Begin function conj
conj:                                   // @conj
// %bb.0:
sub	rsp, 5
	mov	[rsp+4], x0
	mov	[rsp+3], x1
	mov	[rsp+2], x2
	mov	[rsp+1], x3
	mov	[rsp], x4
	mov	r2, r1
	div	r2, 4
	mov	x0, [r2]
	mov	r2, r1
add	r2, 4
	div	r2, 4
	mov	r3, r1
add	r3, 8
	div	r3, 4
	mov	x1, [r3]
add	r1, 12
	div	r1, 4
	mov	x2, [r1]
	mov	x3, [r2]
	mov	r2, 0
	mov	r3, -2147483648
	mov	x4, r0
	mov	r0, x1
	mov	r1, x2
	call	__muldf3
	mov	r3, t0
	mov	r0, x0
	mov	r1, x3
	mov	r2, rax
	call	__adddf3
add	x2, -2147483648
	mov	r0, x4
add	r0, 8
	mov	r1, x4
	div	r1, 4
	mov	[r1], rax
	mov	r1, x4
add	r1, 4
	div	r1, 4
	mov	[r1], t0
	div	r0, 4
	mov	[r0], x1
add	x4, 12
	div	x4, 4
	mov	[x4], x2
	mov	x4, [rsp]
	mov	x3, [rsp+1]
	mov	x2, [rsp+2]
	mov	x1, [rsp+3]
	mov	x0, [rsp+4]
add	rsp, 5
	ret
// -- End function
// -- Begin function conjf
conjf:                                  // @conjf
// %bb.0:
sub	rsp, 3
	mov	[rsp+2], x0
	mov	[rsp+1], x1
	mov	[rsp], x2
	mov	r2, r1
	div	r2, 4
add	r1, 4
	div	r1, 4
	mov	x0, [r1]
	mov	x1, [r2]
	mov	r1, -2147483648
	mov	x2, r0
	mov	r0, x0
	call	__mulsf3
	mov	r0, x1
	mov	r1, rax
	call	__addsf3
add	x0, -2147483648
	mov	r0, x2
add	r0, 4
	div	x2, 4
	mov	[x2], rax
	div	r0, 4
	mov	[r0], x0
	mov	x2, [rsp]
	mov	x1, [rsp+1]
	mov	x0, [rsp+2]
add	rsp, 3
	ret
// -- End function
// -- Begin function conjl
conjl:                                  // @conjl
// %bb.0:
sub	rsp, 5
	mov	[rsp+4], x0
	mov	[rsp+3], x1
	mov	[rsp+2], x2
	mov	[rsp+1], x3
	mov	[rsp], x4
	mov	r2, r1
	div	r2, 4
	mov	x0, [r2]
	mov	r2, r1
add	r2, 4
	div	r2, 4
	mov	r3, r1
add	r3, 8
	div	r3, 4
	mov	x1, [r3]
add	r1, 12
	div	r1, 4
	mov	x2, [r1]
	mov	x3, [r2]
	mov	r2, 0
	mov	r3, -2147483648
	mov	x4, r0
	mov	r0, x1
	mov	r1, x2
	call	__muldf3
	mov	r3, t0
	mov	r0, x0
	mov	r1, x3
	mov	r2, rax
	call	__adddf3
add	x2, -2147483648
	mov	r0, x4
add	r0, 8
	mov	r1, x4
	div	r1, 4
	mov	[r1], rax
	mov	r1, x4
add	r1, 4
	div	r1, 4
	mov	[r1], t0
	div	r0, 4
	mov	[r0], x1
add	x4, 12
	div	x4, 4
	mov	[x4], x2
	mov	x4, [rsp]
	mov	x3, [rsp+1]
	mov	x2, [rsp+2]
	mov	x1, [rsp+3]
	mov	x0, [rsp+4]
add	rsp, 5
	ret
// -- End function
// -- Begin function isupper
isupper:                                // @isupper
// %bb.0:
add	r0, 2147483583
	inline execute store success score rax vm_regs unless score r0 vm_regs matches -2147483622..
	ret
// -- End function
// -- Begin function islower
islower:                                // @islower
// %bb.0:
add	r0, 2147483551
	inline execute store success score rax vm_regs unless score r0 vm_regs matches -2147483622..
	ret
// -- End function
// -- Begin function isalpha
isalpha:                                // @isalpha
// %bb.0:
	mov	r1, r0
	rem	r1, 32
	div	r0, 64
	mul	r0, 64
	add	r0, r1
add	r0, 2147483583
	inline execute store success score rax vm_regs unless score r0 vm_regs matches -2147483622..
	ret
// -- End function
// -- Begin function isdigit
isdigit:                                // @isdigit
// %bb.0:
add	r0, 2147483600
	inline execute store success score rax vm_regs unless score r0 vm_regs matches -2147483638..
	ret
// -- End function
// -- Begin function isxdigit
isxdigit:                               // @isxdigit
// %bb.0:
	mov	r1, r0
add	r1, 2147483600
	inline execute store success score r1 vm_regs unless score r1 vm_regs matches -2147483638..
	mov	r2, r0
	rem	r2, 32
	div	r0, 64
	mul	r0, 64
	add	r0, r2
add	r0, 2147483583
	inline execute store success score r2 vm_regs unless score r0 vm_regs matches -2147483642..
	mov	r0, r1
	add	r0, r2
	rem	r2, 16
	rem	r1, 16
	mul	r1, 16
	add	r1, r2
	inline execute store result storage std:vm bitand.idx int 1 run scoreboard players get r1 vm_regs
	inline function std:_internal/bit_and_nibble with storage std:vm bitand
	mov	r1, rax
	sub	r0, r1
	mov	rax, r0
	ret
// -- End function
// -- Begin function isalnum
isalnum:                                // @isalnum
// %bb.0:
	mov	r1, r0
	rem	r1, 32
	mov	r2, r0
	div	r2, 64
	mul	r2, 64
	add	r2, r1
add	r2, 2147483583
add	r0, 2147483600
	inline execute store success score r1 vm_regs unless score r0 vm_regs matches -2147483638..
	inline execute store success score r2 vm_regs unless score r2 vm_regs matches -2147483622..
	mov	r0, r1
	add	r0, r2
	rem	r2, 16
	rem	r1, 16
	mul	r1, 16
	add	r1, r2
	inline execute store result storage std:vm bitand.idx int 1 run scoreboard players get r1 vm_regs
	inline function std:_internal/bit_and_nibble with storage std:vm bitand
	mov	r1, rax
	sub	r0, r1
	mov	rax, r0
	ret
// -- End function
// -- Begin function isspace
isspace:                                // @isspace
// %bb.0:
	mov	r2, r0
add	r2, 2147483639
	mov	r1, -2147483646
	mov	rax, 1
	jl	r2, r1, .LBB18_4
	jmp	.LBB18_1
.LBB18_1:
	mov	r2, r0
add	r2, 2147483636
	jl	r2, r1, .LBB18_4
	jmp	.LBB18_2
.LBB18_2:
	mov	r1, 32
	je	r0, r1, .LBB18_4
	jmp	.LBB18_3
.LBB18_3:
	inline execute store success score rax vm_regs if score r0 vm_regs matches 11
.LBB18_4:
	ret
// -- End function
// -- Begin function isblank
isblank:                                // @isblank
// %bb.0:
	inline execute store success score r1 vm_regs if score r0 vm_regs matches 32
	inline execute store success score r2 vm_regs if score r0 vm_regs matches 9
	mov	r0, r1
	add	r0, r2
	rem	r2, 16
	rem	r1, 16
	mul	r1, 16
	add	r1, r2
	inline execute store result storage std:vm bitand.idx int 1 run scoreboard players get r1 vm_regs
	inline function std:_internal/bit_and_nibble with storage std:vm bitand
	mov	r1, rax
	sub	r0, r1
	mov	rax, r0
	ret
// -- End function
// -- Begin function iscntrl
iscntrl:                                // @iscntrl
// %bb.0:
	inline execute store success score r1 vm_regs unless score r0 vm_regs matches 32..
	inline execute store success score r2 vm_regs if score r0 vm_regs matches 127
add	r0, -2147483648
	inline execute store success score r0 vm_regs unless score r0 vm_regs matches -2147483520..
	mov	r3, r1
	add	r3, r2
	rem	r2, 16
	rem	r1, 16
	mul	r1, 16
	add	r1, r2
	inline execute store result storage std:vm bitand.idx int 1 run scoreboard players get r1 vm_regs
	inline function std:_internal/bit_and_nibble with storage std:vm bitand
	mov	r1, rax
	sub	r3, r1
	rem	r3, 16
	rem	r0, 16
	mul	r0, 16
	add	r0, r3
	inline execute store result storage std:vm bitand.idx int 1 run scoreboard players get r0 vm_regs
	inline function std:_internal/bit_and_nibble with storage std:vm bitand
	mov	r0, rax
	mov	rax, r0
	ret
// -- End function
// -- Begin function isprint
isprint:                                // @isprint
// %bb.0:
add	r0, 2147483616
	inline execute store success score rax vm_regs unless score r0 vm_regs matches -2147483553..
	ret
// -- End function
// -- Begin function isgraph
isgraph:                                // @isgraph
// %bb.0:
add	r0, 2147483615
	inline execute store success score rax vm_regs unless score r0 vm_regs matches -2147483554..
	ret
// -- End function
// -- Begin function ispunct
ispunct:                                // @ispunct
// %bb.0:
	mov	r2, r0
add	r2, 2147483521
	mov	r3, 2147483554
	mov	r1, 0
	jl	r2, r3, .LBB23_2
	jmp	.LBB23_1
.LBB23_1:
	mov	r1, r0
	rem	r1, 32
	mov	r2, r0
	div	r2, 64
	rem	r2, 2
	mul	r2, 64
	add	r2, r1
add	r2, 2147483557
	inline execute store success score r1 vm_regs unless score r2 vm_regs matches 2147483622..
add	r0, 2147483590
	inline execute store success score r0 vm_regs unless score r0 vm_regs matches 2147483638..
	rem	r1, 16
	rem	r0, 16
	mul	r0, 16
	add	r0, r1
	inline execute store result storage std:vm bitand.idx int 1 run scoreboard players get r0 vm_regs
	inline function std:_internal/bit_and_nibble with storage std:vm bitand
	mov	r1, rax
.LBB23_2:
	mov	rax, r1
	ret
// -- End function
// -- Begin function tolower
tolower:                                // @tolower
// %bb.0:
	mov	rax, r0
add	r0, 2147483557
	mov	r1, 2147483622
	jl	r0, r1, .LBB24_2
	jmp	.LBB24_1
.LBB24_1:
add	rax, 32
.LBB24_2:
	ret
// -- End function
// -- Begin function toupper
toupper:                                // @toupper
// %bb.0:
	mov	rax, r0
add	r0, 2147483525
	mov	r1, 2147483622
	jl	r0, r1, .LBB25_2
	jmp	.LBB25_1
.LBB25_1:
add	rax, -32
.LBB25_2:
	ret
// -- End function
// -- Begin function imaxabs
imaxabs:                                // @imaxabs
// %bb.0:
	mov	r2, r0
	add	r2, r2
	mov	t0, 0
	mov	rax, 0
	sub	rax, r2
	inline execute store success score r2 vm_regs unless score r1 vm_regs matches 0..
	mul	rax, r2
	add	rax, r0
	inline execute store success score r0 vm_regs unless score r0 vm_regs matches 0
	add	r0, r1
	add	r0, r1
	sub	t0, r0
	mul	t0, r2
	add	t0, r1
	ret
// -- End function
// -- Begin function imaxdiv
imaxdiv:                                // @imaxdiv
// %bb.0:
sub	rsp, 5
	mov	[rsp+4], x0
	mov	[rsp+3], x1
	mov	[rsp+2], x2
	mov	[rsp+1], x3
	mov	[rsp], x4
	mov	x4, r4
	mov	x3, r3
	mov	x0, r2
	mov	x2, r1
	mov	x1, r0
	mov	r0, x2
	mov	r1, x0
	mov	r2, x3
	mov	r3, x4
	call	__divdi3
	mov	r0, x1
	div	r0, 4
	mov	[r0], rax
	mov	r0, x1
add	r0, 4
	div	r0, 4
	mov	r1, rax
	div	r1, 65536
	rem	r1, 65536
	mov	r2, x3
	rem	r2, 65536
	mov	r3, r1
	mul	r3, r2
	mov	r4, rax
	rem	r4, 65536
	mul	r2, r4
	div	r2, 65536
	rem	r2, 65536
	add	r2, r3
	mov	[r0], t0
	mov	r0, r2
	div	r0, 65536
	rem	r0, 65536
	rem	r2, 65536
	mov	r3, x3
	div	r3, 65536
	rem	r3, 65536
	mul	r4, r3
	add	r4, r2
	div	r4, 65536
	rem	r4, 65536
	add	r4, r0
	mul	r3, r1
	add	r3, r4
	mul	x4, rax
	add	x4, r3
	mul	t0, x3
	add	t0, x4
	mul	rax, x3
	sub	x0, t0
	mov	r0, x2
	sub	x2, rax
add	rax, -2147483648
add	r0, -2147483648
	inline execute store success score r0 vm_regs if score r0 vm_regs < rax vm_regs
	sub	x0, r0
	mov	r0, x1
add	r0, 8
	div	r0, 4
	mov	[r0], x2
add	x1, 12
	div	x1, 4
	mov	[x1], x0
	mov	x4, [rsp]
	mov	x3, [rsp+1]
	mov	x2, [rsp+2]
	mov	x1, [rsp+3]
	mov	x0, [rsp+4]
add	rsp, 5
	ret
// -- End function
// -- Begin function strtoimax
strtoimax:                              // @strtoimax
// %bb.0:
	jmp	strtoll
// -- End function
// -- Begin function strtoumax
strtoumax:                              // @strtoumax
// %bb.0:
	jmp	strtoull
// -- End function
// -- Begin function setlocale
setlocale:                              // @setlocale
// %bb.0:
add	r0, -2147483648
	mov	r2, -2147483643
	mov	rax, 0
	jg	r0, r2, .LBB30_25
	jmp	.LBB30_1
.LBB30_1:
	mov	rax, mcasm_static_09219e9c9168507a572d54a64861d1a1
	mul	rax, 4
	jz	r1, .LBB30_25
	jmp	.LBB30_2
.LBB30_2:
	mov	r3, r1
	rem	r3, 2
	mul	r3, 255
	mov	r2, r1
	rem	r2, 4
add	r3, 1
	mov	r5, r2
	div	r5, 2
	mov	r4, r1
	div	r4, 4
	mov	r0, [r4]
	mul	r5, 65535
add	r5, 1
	mul	r5, r3
	div	r0, r5
	rem	r0, 256
	jz	r0, .LBB30_25
	jmp	.LBB30_3
.LBB30_3:
	mov	r3, r0
	jnz	r2, .LBB30_6
	jmp	.LBB30_4
.LBB30_4:
	mov	r3, [r4]
	mov	rax, mcasm_static_09219e9c9168507a572d54a64861d1a1
	mov	r5, 67
	mul	rax, 4
	je	r3, r5, .LBB30_25
	jmp	.LBB30_5
.LBB30_5:
	mov	r5, r3
	rem	r5, 256
	jz	r5, .LBB30_13
	jmp	.LBB30_6
.LBB30_6:                               // %.preheader.i.preheader
	mov	r5, 0
	mov	r6, mcasm_static_9317c33de01f2f68f43aaacf2173602d
	mul	r6, 4
.LBB30_7:                               // %.preheader.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r7, r6
	add	r7, r5
	mov	t0, r7
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r7
	rem	t1, 4
	div	t1, 2
	div	r7, 4
	mov	r7, [r7]
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	div	r7, t1
	rem	r7, 256
	mov	t0, r3
	rem	t0, 256
	jne	t0, r7, .LBB30_10
	jmp	.LBB30_8
.LBB30_8:                               //   in Loop: Header=BB30_7 Depth=1
add	r5, 1
	mov	r3, r5
	add	r3, r1
	mov	r7, r3
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r3
	rem	t0, 4
	div	t0, 2
	div	r3, 4
	mov	r3, [r3]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	div	r3, t0
	rem	r3, 256
	jnz	r3, .LBB30_7
	jmp	.LBB30_9
.LBB30_9:                               // %strcmp.exitsplit
	mov	r6, mcasm_static_9317c33de01f2f68f43aaacf2173602d
	mul	r6, 4
	add	r6, r5
	mov	r3, 0
	jmp	.LBB30_11
.LBB30_10:                              // %.preheader.i.strcmp.exit_crit_edge
	mov	r6, mcasm_static_9317c33de01f2f68f43aaacf2173602d
	mul	r6, 4
	add	r6, r5
.LBB30_11:                              // %strcmp.exit
	mov	r5, r6
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r7, r6
	rem	r7, 4
	div	r7, 2
	div	r6, 4
	mov	r6, [r6]
	mul	r7, 65535
add	r7, 1
	mul	r7, r5
	div	r6, r7
	rem	r6, 256
	mov	rax, mcasm_static_09219e9c9168507a572d54a64861d1a1
	rem	r3, 256
	mul	rax, 4
	je	r3, r6, .LBB30_25
	jmp	.LBB30_12
.LBB30_12:
	mov	r3, mcasm_static_97a9cde00ca273e8f8850f5ff6772d85
	mul	r3, 4
	jnz	r2, .LBB30_18
	jmp	.LBB30_13
.LBB30_13:                              // %.thread24
	mov	r0, [r4]
	mov	r4, mcasm_static_97a9cde00ca273e8f8850f5ff6772d85
	mov	r3, mcasm_static_97a9cde00ca273e8f8850f5ff6772d85
	mov	r2, 1230196560
	mul	r3, 4
	jne	r0, r2, .LBB30_18
	jmp	.LBB30_14
.LBB30_14:                              // %.preheader5.i2.preheader
	mul	r4, 4
	mov	r3, r4
.LBB30_15:                              // %.preheader5.i2
                                        // =>This Inner Loop Header: Depth=1
	mov	r0, r2
	rem	r0, 256
	mov	r4, r2
	div	r4, 256
	rem	r4, 256
	mov	r5, r2
	div	r5, 65536
	rem	r5, 256
	div	r2, 16777216
	rem	r2, 256
	mul	r2, r0
	mul	r2, r4
	mul	r2, r5
	jz	r2, .LBB30_24
	jmp	.LBB30_16
.LBB30_16:                              //   in Loop: Header=BB30_15 Depth=1
add	r1, 4
add	r3, 4
	mov	r0, r1
	div	r0, 4
	mov	r2, [r0]
	mov	r0, r3
	div	r0, 4
	mov	r0, [r0]
	je	r2, r0, .LBB30_15
	jmp	.LBB30_17
.LBB30_17:
	mov	r0, r2
.LBB30_18:
	mov	r4, r0
	rem	r4, 256
	mov	rax, 0
	mov	r2, 0
	jz	r4, .LBB30_23
	jmp	.LBB30_19
.LBB30_19:                              // %.preheader.i1.preheader
add	r1, 1
.LBB30_20:                              // %.preheader.i1
                                        // =>This Inner Loop Header: Depth=1
	mov	r2, r3
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r4, r3
	rem	r4, 4
	div	r4, 2
	mov	r5, r3
	div	r5, 4
	mov	r5, [r5]
	mul	r4, 65535
add	r4, 1
	mul	r4, r2
	div	r5, r4
	rem	r5, 256
	mov	r4, r0
	rem	r4, 256
	mov	r2, r0
	jne	r4, r5, .LBB30_22
	jmp	.LBB30_21
.LBB30_21:                              //   in Loop: Header=BB30_20 Depth=1
	mov	r2, r1
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r4, r1
	rem	r4, 4
	div	r4, 2
	mul	r4, 65535
	mov	r0, r1
	div	r0, 4
	mov	r0, [r0]
add	r4, 1
	mul	r4, r2
add	r3, 1
	div	r0, r4
	rem	r0, 256
add	r1, 1
	mov	r2, 0
	jnz	r0, .LBB30_20
	jmp	.LBB30_22
.LBB30_22:
	rem	r2, 256
.LBB30_23:                              // %strcmp.exit3
	mov	r0, r3
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r1, r3
	rem	r1, 4
	div	r1, 2
	div	r3, 4
	mov	r3, [r3]
	mul	r1, 65535
add	r1, 1
	mul	r1, r0
	div	r3, r1
	rem	r3, 256
	jne	r2, r3, .LBB30_25
	jmp	.LBB30_24
.LBB30_24:                              // %strcmp.exit3.thread
	mov	rax, mcasm_static_09219e9c9168507a572d54a64861d1a1
	mul	rax, 4
.LBB30_25:                              // %strcmp.exit.thread
	ret
// -- End function
// -- Begin function localeconv
localeconv:                             // @localeconv
// %bb.0:
	mov	rax, mcasm_static_0ca18dc6c7407d464c08880073795a58
	mul	rax, 4
	ret
// -- End function
// -- Begin function __mc_sqrtf_domain
__mc_sqrtf_domain:                      // @__mc_sqrtf_domain
// %bb.0:
	mov	r0, mcasm_static_ae1ee433e898fbebe332713895a0ca5e
	mov	rax, 2143289344
	mov	[r0], 33
	ret
// -- End function
// -- Begin function fabs
fabs:                                   // @fabs
// %bb.0:
sub	rsp, 2
	mov	[rsp+1], x0
	mov	[rsp], x1
	mov	r2, 0
	mov	r3, 0
	mov	x0, r1
	mov	x1, r0
	call	__ltdf2
	inline execute store success score t0 vm_regs unless score rax vm_regs matches 0..
	mul	t0, -2147483648
	add	t0, x0
	mov	rax, x1
	mov	x1, [rsp]
	mov	x0, [rsp+1]
add	rsp, 2
	ret
// -- End function
#ifndef __CLANG_MC_MC263
// -- Begin function fabsf
fabsf:                                  // @fabsf
// %bb.0:
	mov	rax, r0
	div	r0, 1073741824
	div	r0, 2
	mul	r0, -2147483648
	sub	rax, r0
	ret
// -- End function
#endif
// -- Begin function fabsl
fabsl:                                  // @fabsl
// %bb.0:
sub	rsp, 2
	mov	[rsp+1], x0
	mov	[rsp], x1
	mov	r2, 0
	mov	r3, 0
	mov	x0, r1
	mov	x1, r0
	call	__ltdf2
	inline execute store success score t0 vm_regs unless score rax vm_regs matches 0..
	mul	t0, -2147483648
	add	t0, x0
	mov	rax, x1
	mov	x1, [rsp]
	mov	x0, [rsp+1]
add	rsp, 2
	ret
// -- End function
// -- Begin function trunc
trunc:                                  // @trunc
// %bb.0:
	call	__fixdfsi
	mov	r0, rax
	call	__floatsidf
	ret
// -- End function
#ifndef __CLANG_MC_MC263
// -- Begin function truncf
truncf:                                 // @truncf
// %bb.0:
	call	__fixsfsi
	mov	r0, rax
	call	__floatsisf
	ret
// -- End function
#endif
// -- Begin function truncl
truncl:                                 // @truncl
// %bb.0:
	call	__fixdfsi
	mov	r0, rax
	call	__floatsidf
	ret
// -- End function
// -- Begin function floor
floor:                                  // @floor
// %bb.0:
sub	rsp, 3
	mov	[rsp+2], x0
	mov	[rsp+1], x1
	mov	[rsp], x2
	mov	x0, r1
	mov	x1, r0
	call	__fixdfsi
	mov	x2, rax
	mov	r0, x2
	call	__floatsidf
	mov	r3, t0
	mov	r0, x1
	mov	r1, x0
	mov	r2, rax
	call	__ltdf2
	inline execute store success score r0 vm_regs unless score rax vm_regs matches 0..
	sub	x2, r0
	mov	r0, x2
	call	__floatsidf
	mov	x2, [rsp]
	mov	x1, [rsp+1]
	mov	x0, [rsp+2]
add	rsp, 3
	ret
// -- End function
#ifndef __CLANG_MC_MC263
// -- Begin function floorf
floorf:                                 // @floorf
// %bb.0:
sub	rsp, 3
	mov	[rsp+2], x0
	mov	[rsp+1], x1
	mov	[rsp], x2
	mov	x0, r0
	call	__extendsfdf2
	mov	x1, rax
	mov	x2, t0
	mov	r0, x0
	call	__fixsfsi
	mov	x0, rax
	mov	r0, x0
	call	__floatsidf
	mov	r3, t0
	mov	r0, x1
	mov	r1, x2
	mov	r2, rax
	call	__ltdf2
	inline execute store success score r0 vm_regs unless score rax vm_regs matches 0..
	sub	x0, r0
	mov	r0, x0
	call	__floatsisf
	mov	x2, [rsp]
	mov	x1, [rsp+1]
	mov	x0, [rsp+2]
add	rsp, 3
	ret
// -- End function
#endif
// -- Begin function floorl
floorl:                                 // @floorl
// %bb.0:
sub	rsp, 3
	mov	[rsp+2], x0
	mov	[rsp+1], x1
	mov	[rsp], x2
	mov	x0, r1
	mov	x1, r0
	call	__fixdfsi
	mov	x2, rax
	mov	r0, x2
	call	__floatsidf
	mov	r3, t0
	mov	r0, x1
	mov	r1, x0
	mov	r2, rax
	call	__ltdf2
	inline execute store success score r0 vm_regs unless score rax vm_regs matches 0..
	sub	x2, r0
	mov	r0, x2
	call	__floatsidf
	mov	x2, [rsp]
	mov	x1, [rsp+1]
	mov	x0, [rsp+2]
add	rsp, 3
	ret
// -- End function
// -- Begin function ceil
ceil:                                   // @ceil
// %bb.0:
sub	rsp, 3
	mov	[rsp+2], x0
	mov	[rsp+1], x1
	mov	[rsp], x2
	mov	x0, r1
	mov	x1, r0
	call	__fixdfsi
	mov	x2, rax
	mov	r0, x2
	call	__floatsidf
	mov	r3, t0
	mov	r0, x1
	mov	r1, x0
	mov	r2, rax
	call	__gtdf2
	inline execute store success score r0 vm_regs unless score rax vm_regs matches ..0
	add	r0, x2
	call	__floatsidf
	mov	x2, [rsp]
	mov	x1, [rsp+1]
	mov	x0, [rsp+2]
add	rsp, 3
	ret
// -- End function
#ifndef __CLANG_MC_MC263
// -- Begin function ceilf
ceilf:                                  // @ceilf
// %bb.0:
sub	rsp, 3
	mov	[rsp+2], x0
	mov	[rsp+1], x1
	mov	[rsp], x2
	mov	x0, r0
	call	__extendsfdf2
	mov	x1, rax
	mov	x2, t0
	mov	r0, x0
	call	__fixsfsi
	mov	x0, rax
	mov	r0, x0
	call	__floatsidf
	mov	r3, t0
	mov	r0, x1
	mov	r1, x2
	mov	r2, rax
	call	__gtdf2
	inline execute store success score r0 vm_regs unless score rax vm_regs matches ..0
	add	r0, x0
	call	__floatsisf
	mov	x2, [rsp]
	mov	x1, [rsp+1]
	mov	x0, [rsp+2]
add	rsp, 3
	ret
// -- End function
#endif
// -- Begin function ceill
ceill:                                  // @ceill
// %bb.0:
sub	rsp, 3
	mov	[rsp+2], x0
	mov	[rsp+1], x1
	mov	[rsp], x2
	mov	x0, r1
	mov	x1, r0
	call	__fixdfsi
	mov	x2, rax
	mov	r0, x2
	call	__floatsidf
	mov	r3, t0
	mov	r0, x1
	mov	r1, x0
	mov	r2, rax
	call	__gtdf2
	inline execute store success score r0 vm_regs unless score rax vm_regs matches ..0
	add	r0, x2
	call	__floatsidf
	mov	x2, [rsp]
	mov	x1, [rsp+1]
	mov	x0, [rsp+2]
add	rsp, 3
	ret
// -- End function
// -- Begin function round
round:                                  // @round
// %bb.0:
sub	rsp, 3
	mov	[rsp+2], x0
	mov	[rsp+1], x1
	mov	[rsp], x2
	mov	r2, 0
	mov	r3, 0
	mov	x0, r1
	mov	x1, r0
	call	__ltdf2
	mov	r0, -1
	jg	rax, r0, .LBB45_2
	jmp	.LBB45_1
.LBB45_1:
	mov	r2, 0
	mov	r3, -1075838976
	mov	r0, x1
	mov	r1, x0
	call	__adddf3
	mov	x0, rax
	mov	x1, t0
	mov	r0, x0
	mov	r1, x1
	call	__fixdfsi
	mov	x2, rax
	mov	r0, x2
	call	__floatsidf
	mov	r3, t0
	mov	r0, x0
	mov	r1, x1
	mov	r2, rax
	call	__gtdf2
	inline execute store success score r0 vm_regs unless score rax vm_regs matches ..0
	add	r0, x2
	jmp	.LBB45_3
.LBB45_2:
	mov	r2, 0
	mov	r3, 1071644672
	mov	r0, x1
	mov	r1, x0
	call	__adddf3
	mov	x0, rax
	mov	x1, t0
	mov	r0, x0
	mov	r1, x1
	call	__fixdfsi
	mov	x2, rax
	mov	r0, x2
	call	__floatsidf
	mov	r3, t0
	mov	r0, x0
	mov	r1, x1
	mov	r2, rax
	call	__ltdf2
	mov	r0, x2
	inline execute store success score r1 vm_regs unless score rax vm_regs matches 0..
	sub	r0, r1
.LBB45_3:
	call	__floatsidf
	mov	x2, [rsp]
	mov	x1, [rsp+1]
	mov	x0, [rsp+2]
add	rsp, 3
	ret
// -- End function
#ifndef __CLANG_MC_MC263
// -- Begin function roundf
roundf:                                 // @roundf
// %bb.0:
sub	rsp, 3
	mov	[rsp+2], x0
	mov	[rsp+1], x1
	mov	[rsp], x2
	mov	x2, r0
	call	__extendsfdf2
	mov	r1, 0
	mov	x1, rax
	mov	x0, t0
	mov	r0, x2
	call	__ltsf2
	mov	r0, -1
	jg	rax, r0, .LBB46_2
	jmp	.LBB46_1
.LBB46_1:
	mov	r2, 0
	mov	r3, -1075838976
	mov	r0, x1
	mov	r1, x0
	call	__adddf3
	mov	x0, rax
	mov	x1, t0
	mov	r0, x0
	mov	r1, x1
	call	__fixdfsi
	mov	x2, rax
	mov	r0, x2
	call	__floatsidf
	mov	r3, t0
	mov	r0, x0
	mov	r1, x1
	mov	r2, rax
	call	__gtdf2
	inline execute store success score r0 vm_regs unless score rax vm_regs matches ..0
	add	r0, x2
	jmp	.LBB46_3
.LBB46_2:
	mov	r2, 0
	mov	r3, 1071644672
	mov	r0, x1
	mov	r1, x0
	call	__adddf3
	mov	x0, rax
	mov	x1, t0
	mov	r0, x0
	mov	r1, x1
	call	__fixdfsi
	mov	x2, rax
	mov	r0, x2
	call	__floatsidf
	mov	r3, t0
	mov	r0, x0
	mov	r1, x1
	mov	r2, rax
	call	__ltdf2
	mov	r0, x2
	inline execute store success score r1 vm_regs unless score rax vm_regs matches 0..
	sub	r0, r1
.LBB46_3:
	call	__floatsisf
	mov	x2, [rsp]
	mov	x1, [rsp+1]
	mov	x0, [rsp+2]
add	rsp, 3
	ret
// -- End function
#endif
// -- Begin function roundl
roundl:                                 // @roundl
// %bb.0:
sub	rsp, 3
	mov	[rsp+2], x0
	mov	[rsp+1], x1
	mov	[rsp], x2
	mov	r2, 0
	mov	r3, 0
	mov	x0, r1
	mov	x1, r0
	call	__ltdf2
	mov	r0, -1
	jg	rax, r0, .LBB47_2
	jmp	.LBB47_1
.LBB47_1:
	mov	r2, 0
	mov	r3, -1075838976
	mov	r0, x1
	mov	r1, x0
	call	__adddf3
	mov	x0, rax
	mov	x1, t0
	mov	r0, x0
	mov	r1, x1
	call	__fixdfsi
	mov	x2, rax
	mov	r0, x2
	call	__floatsidf
	mov	r3, t0
	mov	r0, x0
	mov	r1, x1
	mov	r2, rax
	call	__gtdf2
	inline execute store success score r0 vm_regs unless score rax vm_regs matches ..0
	add	r0, x2
	jmp	.LBB47_3
.LBB47_2:
	mov	r2, 0
	mov	r3, 1071644672
	mov	r0, x1
	mov	r1, x0
	call	__adddf3
	mov	x0, rax
	mov	x1, t0
	mov	r0, x0
	mov	r1, x1
	call	__fixdfsi
	mov	x2, rax
	mov	r0, x2
	call	__floatsidf
	mov	r3, t0
	mov	r0, x0
	mov	r1, x1
	mov	r2, rax
	call	__ltdf2
	mov	r0, x2
	inline execute store success score r1 vm_regs unless score rax vm_regs matches 0..
	sub	r0, r1
.LBB47_3:
	call	__floatsidf
	mov	x2, [rsp]
	mov	x1, [rsp+1]
	mov	x0, [rsp+2]
add	rsp, 3
	ret
// -- End function
// -- Begin function sqrt
sqrt:                                   // @sqrt
// %bb.0:
sub	rsp, 4
	mov	[rsp+3], x0
	mov	[rsp+2], x1
	mov	[rsp+1], x2
	mov	[rsp], x3
	mov	r2, 0
	mov	r3, 0
	mov	x0, r1
	mov	x1, r0
	call	__ltdf2
	mov	r0, -1
	jg	rax, r0, .LBB48_2
	jmp	.LBB48_1
.LBB48_1:
	mov	r0, mcasm_static_ae1ee433e898fbebe332713895a0ca5e
	mov	[r0], 33
	mov	x0, 2146959360
	mov	x1, 0
	jmp	.LBB48_4
.LBB48_2:
	inline execute store success score r0 vm_regs unless score x1 vm_regs matches 0
	inline execute store success score r1 vm_regs unless score x0 vm_regs matches 2146435072
	add	r1, r0
	mov	r2, x0
	div	r2, 1073741824
	div	r2, 2
	mul	r2, -2147483648
	mov	r3, x0
	sub	r3, r2
	inline execute store success score r2 vm_regs unless score r3 vm_regs matches 0
	add	r2, r0
	inline execute store success score r2 vm_regs if score r2 vm_regs matches 0
	inline execute store success score r1 vm_regs if score r1 vm_regs matches 0
	mov	r4, r2
	add	r4, r1
	rem	r1, 16
	rem	r2, 16
	mul	r2, 16
	add	r2, r1
	inline execute store result storage std:vm bitand.idx int 1 run scoreboard players get r2 vm_regs
	inline function std:_internal/bit_and_nibble with storage std:vm bitand
	mov	r1, rax
	sub	r4, r1
	inline execute store success score r1 vm_regs unless score r3 vm_regs matches ..2146435072
	sub	r0, r1
	inline execute store success score r2 vm_regs if score r3 vm_regs matches 2146435072
	mul	r2, r0
	add	r2, r1
	mov	r0, r4
	add	r0, r2
	rem	r4, 16
	mul	r4, 16
	rem	r2, 16
	add	r2, r4
	inline execute store result storage std:vm bitand.idx int 1 run scoreboard players get r2 vm_regs
	inline function std:_internal/bit_and_nibble with storage std:vm bitand
	mov	r1, rax
	sub	r0, r1
	jnz	r0, .LBB48_4
	jmp	.LBB48_3
.LBB48_3:
	mov	r2, 0
	mov	r3, 1072693248
	mov	r0, x1
	mov	r1, x0
	call	__gtdf2
	inline execute store success score r0 vm_regs unless score rax vm_regs matches ..0
	mov	x2, x1
	mul	x2, r0
	mov	x3, x0
add	x3, -1072693248
	mul	x3, r0
add	x3, 1072693248
	mov	r0, x1
	mov	r1, x0
	mov	r2, x2
	mov	r3, x3
	call	__divdf3
	mov	r3, t0
	mov	r0, x2
	mov	r1, x3
	mov	r2, rax
	call	__adddf3
	mov	r2, 0
	mov	r3, 1071644672
	mov	r1, t0
	mov	r0, rax
	call	__muldf3
	mov	x2, rax
	mov	x3, t0
	mov	r0, x1
	mov	r1, x0
	mov	r2, x2
	mov	r3, x3
	call	__divdf3
	mov	r3, t0
	mov	r0, x2
	mov	r1, x3
	mov	r2, rax
	call	__adddf3
	mov	r2, 0
	mov	r3, 1071644672
	mov	r1, t0
	mov	r0, rax
	call	__muldf3
	mov	x2, rax
	mov	x3, t0
	mov	r0, x1
	mov	r1, x0
	mov	r2, x2
	mov	r3, x3
	call	__divdf3
	mov	r3, t0
	mov	r0, x2
	mov	r1, x3
	mov	r2, rax
	call	__adddf3
	mov	r2, 0
	mov	r3, 1071644672
	mov	r1, t0
	mov	r0, rax
	call	__muldf3
	mov	x2, rax
	mov	x3, t0
	mov	r0, x1
	mov	r1, x0
	mov	r2, x2
	mov	r3, x3
	call	__divdf3
	mov	r3, t0
	mov	r0, x2
	mov	r1, x3
	mov	r2, rax
	call	__adddf3
	mov	r2, 0
	mov	r3, 1071644672
	mov	r1, t0
	mov	r0, rax
	call	__muldf3
	mov	x2, rax
	mov	x3, t0
	mov	r0, x1
	mov	r1, x0
	mov	r2, x2
	mov	r3, x3
	call	__divdf3
	mov	r3, t0
	mov	r0, x2
	mov	r1, x3
	mov	r2, rax
	call	__adddf3
	mov	r2, 0
	mov	r3, 1071644672
	mov	r1, t0
	mov	r0, rax
	call	__muldf3
	mov	x2, rax
	mov	x3, t0
	mov	r0, x1
	mov	r1, x0
	mov	r2, x2
	mov	r3, x3
	call	__divdf3
	mov	r3, t0
	mov	r0, x2
	mov	r1, x3
	mov	r2, rax
	call	__adddf3
	mov	r2, 0
	mov	r3, 1071644672
	mov	r1, t0
	mov	r0, rax
	call	__muldf3
	mov	x2, rax
	mov	x3, t0
	mov	r0, x1
	mov	r1, x0
	mov	r2, x2
	mov	r3, x3
	call	__divdf3
	mov	r3, t0
	mov	r0, x2
	mov	r1, x3
	mov	r2, rax
	call	__adddf3
	mov	r2, 0
	mov	r3, 1071644672
	mov	r1, t0
	mov	r0, rax
	call	__muldf3
	mov	x2, rax
	mov	x3, t0
	mov	r0, x1
	mov	r1, x0
	mov	r2, x2
	mov	r3, x3
	call	__divdf3
	mov	r3, t0
	mov	r0, x2
	mov	r1, x3
	mov	r2, rax
	call	__adddf3
	mov	r2, 0
	mov	r3, 1071644672
	mov	r1, t0
	mov	r0, rax
	call	__muldf3
	mov	x2, rax
	mov	x3, t0
	mov	r0, x1
	mov	r1, x0
	mov	r2, x2
	mov	r3, x3
	call	__divdf3
	mov	r3, t0
	mov	r0, x2
	mov	r1, x3
	mov	r2, rax
	call	__adddf3
	mov	r2, 0
	mov	r3, 1071644672
	mov	r1, t0
	mov	r0, rax
	call	__muldf3
	mov	x2, rax
	mov	x3, t0
	mov	r0, x1
	mov	r1, x0
	mov	r2, x2
	mov	r3, x3
	call	__divdf3
	mov	r3, t0
	mov	r0, x2
	mov	r1, x3
	mov	r2, rax
	call	__adddf3
	mov	r2, 0
	mov	r3, 1071644672
	mov	r1, t0
	mov	r0, rax
	call	__muldf3
	mov	x2, rax
	mov	x3, t0
	mov	r0, x1
	mov	r1, x0
	mov	r2, x2
	mov	r3, x3
	call	__divdf3
	mov	r3, t0
	mov	r0, x2
	mov	r1, x3
	mov	r2, rax
	call	__adddf3
	mov	r2, 0
	mov	r3, 1071644672
	mov	r1, t0
	mov	r0, rax
	call	__muldf3
	mov	x2, rax
	mov	x3, t0
	mov	r0, x1
	mov	r1, x0
	mov	r2, x2
	mov	r3, x3
	call	__divdf3
	mov	r3, t0
	mov	r0, x2
	mov	r1, x3
	mov	r2, rax
	call	__adddf3
	mov	r2, 0
	mov	r3, 1071644672
	mov	r1, t0
	mov	r0, rax
	call	__muldf3
	mov	x2, rax
	mov	x3, t0
	mov	r0, x1
	mov	r1, x0
	mov	r2, x2
	mov	r3, x3
	call	__divdf3
	mov	r3, t0
	mov	r0, x2
	mov	r1, x3
	mov	r2, rax
	call	__adddf3
	mov	r2, 0
	mov	r3, 1071644672
	mov	r1, t0
	mov	r0, rax
	call	__muldf3
	mov	x2, rax
	mov	x3, t0
	mov	r0, x1
	mov	r1, x0
	mov	r2, x2
	mov	r3, x3
	call	__divdf3
	mov	r3, t0
	mov	r0, x2
	mov	r1, x3
	mov	r2, rax
	call	__adddf3
	mov	r2, 0
	mov	r3, 1071644672
	mov	r1, t0
	mov	r0, rax
	call	__muldf3
	mov	x2, rax
	mov	x3, t0
	mov	r0, x1
	mov	r1, x0
	mov	r2, x2
	mov	r3, x3
	call	__divdf3
	mov	r3, t0
	mov	r0, x2
	mov	r1, x3
	mov	r2, rax
	call	__adddf3
	mov	r2, 0
	mov	r3, 1071644672
	mov	r1, t0
	mov	r0, rax
	call	__muldf3
	mov	x2, rax
	mov	x3, t0
	mov	r0, x1
	mov	r1, x0
	mov	r2, x2
	mov	r3, x3
	call	__divdf3
	mov	r3, t0
	mov	r0, x2
	mov	r1, x3
	mov	r2, rax
	call	__adddf3
	mov	r2, 0
	mov	r3, 1071644672
	mov	r1, t0
	mov	r0, rax
	call	__muldf3
	mov	x2, rax
	mov	x3, t0
	mov	r0, x1
	mov	r1, x0
	mov	r2, x2
	mov	r3, x3
	call	__divdf3
	mov	r3, t0
	mov	r0, x2
	mov	r1, x3
	mov	r2, rax
	call	__adddf3
	mov	r2, 0
	mov	r3, 1071644672
	mov	r1, t0
	mov	r0, rax
	call	__muldf3
	mov	x2, rax
	mov	x3, t0
	mov	r0, x1
	mov	r1, x0
	mov	r2, x2
	mov	r3, x3
	call	__divdf3
	mov	r3, t0
	mov	r0, x2
	mov	r1, x3
	mov	r2, rax
	call	__adddf3
	mov	r2, 0
	mov	r3, 1071644672
	mov	r1, t0
	mov	r0, rax
	call	__muldf3
	mov	x2, rax
	mov	x3, t0
	mov	r0, x1
	mov	r1, x0
	mov	r2, x2
	mov	r3, x3
	call	__divdf3
	mov	r3, t0
	mov	r0, x2
	mov	r1, x3
	mov	r2, rax
	call	__adddf3
	mov	r2, 0
	mov	r3, 1071644672
	mov	r1, t0
	mov	r0, rax
	call	__muldf3
	mov	x2, rax
	mov	x3, t0
	mov	r0, x1
	mov	r1, x0
	mov	r2, x2
	mov	r3, x3
	call	__divdf3
	mov	r3, t0
	mov	r0, x2
	mov	r1, x3
	mov	r2, rax
	call	__adddf3
	mov	r2, 0
	mov	r3, 1071644672
	mov	r1, t0
	mov	r0, rax
	call	__muldf3
	mov	x2, rax
	mov	x3, t0
	mov	r0, x1
	mov	r1, x0
	mov	r2, x2
	mov	r3, x3
	call	__divdf3
	mov	r3, t0
	mov	r0, x2
	mov	r1, x3
	mov	r2, rax
	call	__adddf3
	mov	r2, 0
	mov	r3, 1071644672
	mov	r1, t0
	mov	r0, rax
	call	__muldf3
	mov	x2, rax
	mov	x3, t0
	mov	r0, x1
	mov	r1, x0
	mov	r2, x2
	mov	r3, x3
	call	__divdf3
	mov	r3, t0
	mov	r0, x2
	mov	r1, x3
	mov	r2, rax
	call	__adddf3
	mov	r2, 0
	mov	r3, 1071644672
	mov	r1, t0
	mov	r0, rax
	call	__muldf3
	mov	x2, rax
	mov	x3, t0
	mov	r0, x1
	mov	r1, x0
	mov	r2, x2
	mov	r3, x3
	call	__divdf3
	mov	r3, t0
	mov	r0, x2
	mov	r1, x3
	mov	r2, rax
	call	__adddf3
	mov	r2, 0
	mov	r3, 1071644672
	mov	r1, t0
	mov	r0, rax
	call	__muldf3
	mov	x2, rax
	mov	x3, t0
	mov	r0, x1
	mov	r1, x0
	mov	r2, x2
	mov	r3, x3
	call	__divdf3
	mov	r3, t0
	mov	r0, x2
	mov	r1, x3
	mov	r2, rax
	call	__adddf3
	mov	r2, 0
	mov	r3, 1071644672
	mov	r1, t0
	mov	r0, rax
	call	__muldf3
	mov	x2, rax
	mov	x3, t0
	mov	r0, x1
	mov	r1, x0
	mov	r2, x2
	mov	r3, x3
	call	__divdf3
	mov	r3, t0
	mov	r0, x2
	mov	r1, x3
	mov	r2, rax
	call	__adddf3
	mov	r2, 0
	mov	r3, 1071644672
	mov	r1, t0
	mov	r0, rax
	call	__muldf3
	mov	x2, rax
	mov	x3, t0
	mov	r0, x1
	mov	r1, x0
	mov	r2, x2
	mov	r3, x3
	call	__divdf3
	mov	r3, t0
	mov	r0, x2
	mov	r1, x3
	mov	r2, rax
	call	__adddf3
	mov	r2, 0
	mov	r3, 1071644672
	mov	r1, t0
	mov	r0, rax
	call	__muldf3
	mov	x2, rax
	mov	x3, t0
	mov	r0, x1
	mov	r1, x0
	mov	r2, x2
	mov	r3, x3
	call	__divdf3
	mov	r3, t0
	mov	r0, x2
	mov	r1, x3
	mov	r2, rax
	call	__adddf3
	mov	r2, 0
	mov	r3, 1071644672
	mov	r1, t0
	mov	r0, rax
	call	__muldf3
	mov	x2, rax
	mov	x3, t0
	mov	r0, x1
	mov	r1, x0
	mov	r2, x2
	mov	r3, x3
	call	__divdf3
	mov	r3, t0
	mov	r0, x2
	mov	r1, x3
	mov	r2, rax
	call	__adddf3
	mov	r2, 0
	mov	r3, 1071644672
	mov	r1, t0
	mov	r0, rax
	call	__muldf3
	mov	x2, rax
	mov	x3, t0
	mov	r0, x1
	mov	r1, x0
	mov	r2, x2
	mov	r3, x3
	call	__divdf3
	mov	r3, t0
	mov	r0, x2
	mov	r1, x3
	mov	r2, rax
	call	__adddf3
	mov	r2, 0
	mov	r3, 1071644672
	mov	r1, t0
	mov	r0, rax
	call	__muldf3
	mov	x2, rax
	mov	x3, t0
	mov	r0, x1
	mov	r1, x0
	mov	r2, x2
	mov	r3, x3
	call	__divdf3
	mov	r3, t0
	mov	r0, x2
	mov	r1, x3
	mov	r2, rax
	call	__adddf3
	mov	r2, 0
	mov	r3, 1071644672
	mov	r1, t0
	mov	r0, rax
	call	__muldf3
	mov	x2, rax
	mov	x3, t0
	mov	r0, x1
	mov	r1, x0
	mov	r2, x2
	mov	r3, x3
	call	__divdf3
	mov	r3, t0
	mov	r0, x2
	mov	r1, x3
	mov	r2, rax
	call	__adddf3
	mov	r2, 0
	mov	r3, 1071644672
	mov	r1, t0
	mov	r0, rax
	call	__muldf3
	mov	x2, rax
	mov	x3, t0
	mov	r0, x1
	mov	r1, x0
	mov	r2, x2
	mov	r3, x3
	call	__divdf3
	mov	r3, t0
	mov	r0, x2
	mov	r1, x3
	mov	r2, rax
	call	__adddf3
	mov	r2, 0
	mov	r3, 1071644672
	mov	r1, t0
	mov	r0, rax
	call	__muldf3
	mov	x1, rax
	mov	x0, t0
.LBB48_4:
	mov	rax, x1
	mov	t0, x0
	mov	x3, [rsp]
	mov	x2, [rsp+1]
	mov	x1, [rsp+2]
	mov	x0, [rsp+3]
add	rsp, 4
	ret
// -- End function
#ifndef __CLANG_MC_MC263
// -- Begin function sqrtf
sqrtf:                                  // @sqrtf
// %bb.0:
	mov	rax, r0
	mov	r1, rax
	div	r1, 1073741824
	div	r1, 2
	mul	r1, -2147483648
	sub	r0, r1
	mov	r1, 2139095041
	jl	r0, r1, .LBB49_2
	jmp	.LBB49_1
.LBB49_1:
	mov	r0, rax
	div	r0, 4194304
	rem	r0, 2
	mul	r0, 4194304
	sub	rax, r0
add	rax, 4194304
	jmp	.LBB49_101
.LBB49_2:
	mov	r1, 2139095040
	je	rax, r1, .LBB49_101
	jmp	.LBB49_3
.LBB49_3:
	jz	r0, .LBB49_101
	jmp	.LBB49_4
.LBB49_4:
	mov	r0, -1
	jg	rax, r0, .LBB49_6
	jmp	.LBB49_5
.LBB49_5:
	mov	r0, mcasm_static_ae1ee433e898fbebe332713895a0ca5e
	mov	[r0], 33
	mov	rax, 2143289344
	jmp	.LBB49_101
.LBB49_6:
	mov	r0, rax
	div	r0, 8388608
	rem	r0, 512
	rem	rax, 8388608
	jnz	r0, .LBB49_9
	jmp	.LBB49_7
.LBB49_7:                               // %.preheader.preheader
	mov	r0, 1
	mov	r1, 4194304
.LBB49_8:                               // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r2, rax
	mul	rax, 2
add	r0, -1
	jl	r2, r1, .LBB49_8
	jmp	.LBB49_10
.LBB49_9:
add	rax, 8388608
.LBB49_10:                              // %.loopexit
	mov	r4, r0
add	r4, -1
	rem	r4, 2
add	r4, 1
	mul	r4, rax
	mul	r4, 2
add	r4, -16777216
	mov	r5, 20971520
	mov	r3, 8388608
	jl	r4, r5, .LBB49_12
	jmp	.LBB49_11
.LBB49_11:
	mov	r3, 12582912
.LBB49_12:
	mov	r2, 0
	mov	r1, 0
	jl	r4, r5, .LBB49_14
	jmp	.LBB49_13
.LBB49_13:
	mov	r1, -20971520
.LBB49_14:
	add	r1, r4
	mul	r1, 2
	mov	r4, r3
	mul	r4, 2
add	r4, 2097152
	jl	r1, r4, .LBB49_16
	jmp	.LBB49_15
.LBB49_15:
	mov	r2, 2097152
.LBB49_16:
	add	r2, r3
	mov	r3, 0
	mov	r5, 0
	jl	r1, r4, .LBB49_18
	jmp	.LBB49_17
.LBB49_17:
	mov	r5, r4
.LBB49_18:
	sub	r1, r5
	mul	r1, 2
	mov	r4, r2
	mul	r4, 2
add	r4, 1048576
	jl	r1, r4, .LBB49_20
	jmp	.LBB49_19
.LBB49_19:
	mov	r3, 1048576
.LBB49_20:
	add	r3, r2
	mov	r2, 0
	mov	r5, 0
	jl	r1, r4, .LBB49_22
	jmp	.LBB49_21
.LBB49_21:
	mov	r5, r4
.LBB49_22:
	sub	r1, r5
	mul	r1, 2
	mov	r4, r3
	mul	r4, 2
add	r4, 524288
	jl	r1, r4, .LBB49_24
	jmp	.LBB49_23
.LBB49_23:
	mov	r2, 524288
.LBB49_24:
	add	r2, r3
	mov	r3, 0
	mov	r5, 0
	jl	r1, r4, .LBB49_26
	jmp	.LBB49_25
.LBB49_25:
	mov	r5, r4
.LBB49_26:
	sub	r1, r5
	mul	r1, 2
	mov	r4, r2
	mul	r4, 2
add	r4, 262144
	jl	r1, r4, .LBB49_28
	jmp	.LBB49_27
.LBB49_27:
	mov	r3, 262144
.LBB49_28:
	add	r3, r2
	mov	r2, 0
	mov	r5, 0
	jl	r1, r4, .LBB49_30
	jmp	.LBB49_29
.LBB49_29:
	mov	r5, r4
.LBB49_30:
	sub	r1, r5
	mul	r1, 2
	mov	r4, r3
	mul	r4, 2
add	r4, 131072
	jl	r1, r4, .LBB49_32
	jmp	.LBB49_31
.LBB49_31:
	mov	r2, 131072
.LBB49_32:
	add	r2, r3
	mov	r3, 0
	mov	r5, 0
	jl	r1, r4, .LBB49_34
	jmp	.LBB49_33
.LBB49_33:
	mov	r5, r4
.LBB49_34:
	sub	r1, r5
	mul	r1, 2
	mov	r4, r2
	mul	r4, 2
add	r4, 65536
	jl	r1, r4, .LBB49_36
	jmp	.LBB49_35
.LBB49_35:
	mov	r3, 65536
.LBB49_36:
	add	r3, r2
	mov	r2, 0
	mov	r5, 0
	jl	r1, r4, .LBB49_38
	jmp	.LBB49_37
.LBB49_37:
	mov	r5, r4
.LBB49_38:
	sub	r1, r5
	mul	r1, 2
	mov	r4, r3
	mul	r4, 2
add	r4, 32768
	jl	r1, r4, .LBB49_40
	jmp	.LBB49_39
.LBB49_39:
	mov	r2, 32768
.LBB49_40:
	add	r2, r3
	mov	r3, 0
	mov	r5, 0
	jl	r1, r4, .LBB49_42
	jmp	.LBB49_41
.LBB49_41:
	mov	r5, r4
.LBB49_42:
	sub	r1, r5
	mul	r1, 2
	mov	r4, r2
	mul	r4, 2
add	r4, 16384
	jl	r1, r4, .LBB49_44
	jmp	.LBB49_43
.LBB49_43:
	mov	r3, 16384
.LBB49_44:
	add	r3, r2
	mov	r2, 0
	mov	r5, 0
	jl	r1, r4, .LBB49_46
	jmp	.LBB49_45
.LBB49_45:
	mov	r5, r4
.LBB49_46:
	sub	r1, r5
	mul	r1, 2
	mov	r4, r3
	mul	r4, 2
add	r4, 8192
	jl	r1, r4, .LBB49_48
	jmp	.LBB49_47
.LBB49_47:
	mov	r2, 8192
.LBB49_48:
	add	r2, r3
	mov	r3, 0
	mov	r5, 0
	jl	r1, r4, .LBB49_50
	jmp	.LBB49_49
.LBB49_49:
	mov	r5, r4
.LBB49_50:
	sub	r1, r5
	mul	r1, 2
	mov	r4, r2
	mul	r4, 2
add	r4, 4096
	jl	r1, r4, .LBB49_52
	jmp	.LBB49_51
.LBB49_51:
	mov	r3, 4096
.LBB49_52:
	add	r3, r2
	mov	r2, 0
	mov	r5, 0
	jl	r1, r4, .LBB49_54
	jmp	.LBB49_53
.LBB49_53:
	mov	r5, r4
.LBB49_54:
	sub	r1, r5
	mul	r1, 2
	mov	r4, r3
	mul	r4, 2
add	r4, 2048
	jl	r1, r4, .LBB49_56
	jmp	.LBB49_55
.LBB49_55:
	mov	r2, 2048
.LBB49_56:
	add	r2, r3
	mov	r3, 0
	mov	r5, 0
	jl	r1, r4, .LBB49_58
	jmp	.LBB49_57
.LBB49_57:
	mov	r5, r4
.LBB49_58:
	sub	r1, r5
	mul	r1, 2
	mov	r4, r2
	mul	r4, 2
add	r4, 1024
	jl	r1, r4, .LBB49_60
	jmp	.LBB49_59
.LBB49_59:
	mov	r3, 1024
.LBB49_60:
	add	r3, r2
	mov	r2, 0
	mov	r5, 0
	jl	r1, r4, .LBB49_62
	jmp	.LBB49_61
.LBB49_61:
	mov	r5, r4
.LBB49_62:
	sub	r1, r5
	mul	r1, 2
	mov	r4, r3
	mul	r4, 2
add	r4, 512
	jl	r1, r4, .LBB49_64
	jmp	.LBB49_63
.LBB49_63:
	mov	r2, 512
.LBB49_64:
	add	r2, r3
	mov	r3, 0
	mov	r5, 0
	jl	r1, r4, .LBB49_66
	jmp	.LBB49_65
.LBB49_65:
	mov	r5, r4
.LBB49_66:
	sub	r1, r5
	mul	r1, 2
	mov	r4, r2
	mul	r4, 2
add	r4, 256
	jl	r1, r4, .LBB49_68
	jmp	.LBB49_67
.LBB49_67:
	mov	r3, 256
.LBB49_68:
	add	r3, r2
	mov	r2, 0
	mov	r5, 0
	jl	r1, r4, .LBB49_70
	jmp	.LBB49_69
.LBB49_69:
	mov	r5, r4
.LBB49_70:
	sub	r1, r5
	mul	r1, 2
	mov	r4, r3
	mul	r4, 2
add	r4, 128
	jl	r1, r4, .LBB49_72
	jmp	.LBB49_71
.LBB49_71:
	mov	r2, 128
.LBB49_72:
	add	r2, r3
	mov	r3, 0
	mov	r5, 0
	jl	r1, r4, .LBB49_74
	jmp	.LBB49_73
.LBB49_73:
	mov	r5, r4
.LBB49_74:
	sub	r1, r5
	mul	r1, 2
	mov	r4, r2
	mul	r4, 2
add	r4, 64
	jl	r1, r4, .LBB49_76
	jmp	.LBB49_75
.LBB49_75:
	mov	r3, 64
.LBB49_76:
	add	r3, r2
	mov	r2, 0
	mov	r5, 0
	jl	r1, r4, .LBB49_78
	jmp	.LBB49_77
.LBB49_77:
	mov	r5, r4
.LBB49_78:
	sub	r1, r5
	mul	r1, 2
	mov	r4, r3
	mul	r4, 2
add	r4, 32
	jl	r1, r4, .LBB49_80
	jmp	.LBB49_79
.LBB49_79:
	mov	r2, 32
.LBB49_80:
	add	r2, r3
	mov	r3, 0
	mov	r5, 0
	jl	r1, r4, .LBB49_82
	jmp	.LBB49_81
.LBB49_81:
	mov	r5, r4
.LBB49_82:
	sub	r1, r5
	mul	r1, 2
	mov	r5, r2
	mul	r5, 2
add	r5, 16
	jl	r1, r5, .LBB49_84
	jmp	.LBB49_83
.LBB49_83:
	mov	r3, 16
.LBB49_84:
	add	r3, r2
	mov	r4, 0
	mov	r2, 0
	jl	r1, r5, .LBB49_86
	jmp	.LBB49_85
.LBB49_85:
	mov	r2, r5
.LBB49_86:
	sub	r1, r2
	mul	r1, 2
	mov	r5, r3
	mul	r5, 2
add	r5, 8
	jl	r1, r5, .LBB49_88
	jmp	.LBB49_87
.LBB49_87:
	mov	r4, 8
.LBB49_88:
	add	r4, r3
	mov	r2, 0
	mov	r3, 0
	jl	r1, r5, .LBB49_90
	jmp	.LBB49_89
.LBB49_89:
	mov	r3, r5
.LBB49_90:
	sub	r1, r3
	mul	r1, 2
	mov	r3, r4
	mul	r3, 2
add	r3, 4
	jl	r1, r3, .LBB49_92
	jmp	.LBB49_91
.LBB49_91:
	mov	r2, 4
.LBB49_92:
	add	r2, r4
	mov	r4, 0
	jl	r1, r3, .LBB49_94
	jmp	.LBB49_93
.LBB49_93:
	mov	r4, r3
.LBB49_94:
	sub	r1, r4
	mul	r1, 2
	mov	r4, r2
	mul	r4, 2
	mov	r3, 2
	jg	r1, r4, .LBB49_96
	jmp	.LBB49_95
.LBB49_95:
	mov	r3, 0
.LBB49_96:
	mov	r5, r4
add	r5, 2
	add	r3, r2
	jg	r1, r4, .LBB49_98
	jmp	.LBB49_97
.LBB49_97:
	mov	r5, 0
.LBB49_98:
	sub	r1, r5
	mul	r1, 2
	mov	r5, r3
	mul	r5, 2
	mov	r4, -1
	sub	r4, r5
	inline execute store success score r2 vm_regs if score r1 vm_regs > r5 vm_regs
	add	r2, r3
	jg	r1, r5, .LBB49_100
	jmp	.LBB49_99
.LBB49_99:
	mov	r4, 0
.LBB49_100:
	add	r4, r1
add	r0, 127
	inline execute store success score r1 vm_regs if score r4 vm_regs > r2 vm_regs
	mov	r3, r0
	div	r3, 1073741824
	div	r3, 2
	sub	r0, r3
	div	r0, 2
	mul	r0, 8388608
	add	r0, r2
	add	r0, r1
add	r0, -8388608
	mov	rax, r0
.LBB49_101:
	ret
// -- End function
#endif
// -- Begin function sqrtl
sqrtl:                                  // @sqrtl
// %bb.0:
	jmp	sqrt
// -- End function
// -- Begin function sin
sin:                                    // @sin
// %bb.0:
sub	rsp, 8
	mov	[rsp+7], x0
	mov	[rsp+6], x1
	mov	[rsp+5], x2
	mov	[rsp+4], x3
	mov	[rsp+3], x4
	mov	[rsp+2], x5
	mov	[rsp+1], x6
	mov	[rsp], x7
	mov	x0, r1
	div	r1, 1073741824
	div	r1, 2
	mul	r1, -2147483648
	mov	r2, x0
	sub	r2, r1
	mov	r1, 2146435072
	mov	x1, r0
	jl	r2, r1, .LBB51_2
	jmp	.LBB51_1
.LBB51_1:
	mov	r0, mcasm_static_ae1ee433e898fbebe332713895a0ca5e
	mov	[r0], 33
	mov	t0, 2146959360
	mov	rax, 0
	jmp	.LBB51_9
.LBB51_2:
	mov	r2, 1413754136
	mov	r3, 1074340347
	mov	r0, x1
	mov	r1, x0
	call	__gtdf2
	mov	r0, 1
	jl	rax, r0, .LBB51_4
	jmp	.LBB51_3
.LBB51_3:                               // %.preheader5.preheader
	mov	x2, 0
	jmp	.LBB51_6
.LBB51_4:                               // %.loopexit6
	mov	r2, 1413754136
	mov	r3, -1073143301
	mov	r0, x1
	mov	r1, x0
	call	__ltdf2
	mov	r0, -1
	jg	rax, r0, .LBB51_8
	jmp	.LBB51_5
.LBB51_5:                               // %.preheader.preheader
	mov	x2, 0
	jmp	.LBB51_7
.LBB51_6:                               // %.preheader5
                                        // =>This Inner Loop Header: Depth=1
	mov	r2, 1413754136
	mov	r3, -1072094725
	mov	r0, x1
	mov	r1, x0
	call	__adddf3
	mov	r2, 1413754136
	mov	r3, 1074340347
	mov	x1, rax
	mov	x0, t0
	mov	r0, x1
	mov	r1, x0
	call	__gtdf2
	jg	rax, x2, .LBB51_6
	jmp	.LBB51_4
.LBB51_7:                               // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r2, 1413754136
	mov	r3, 1075388923
	mov	r0, x1
	mov	r1, x0
	call	__adddf3
	mov	r2, 1413754136
	mov	r3, -1073143301
	mov	x1, rax
	mov	x0, t0
	mov	r0, x1
	mov	r1, x0
	call	__ltdf2
	jl	rax, x2, .LBB51_7
	jmp	.LBB51_8
.LBB51_8:                               // %.loopexit
	mov	r0, x1
	mov	r1, x0
	mov	r2, x1
	mov	r3, x0
	call	__muldf3
	mov	r2, 0
	mov	r3, -1072168960
	mov	x2, rax
	mov	x3, t0
	mov	r0, x2
	mov	r1, x3
	call	__divdf3
	mov	r2, 0
	mov	r3, 1072693248
	mov	r1, t0
	mov	r0, rax
	call	__adddf3
	mov	x4, rax
	mov	x5, t0
	mov	r0, x2
	mov	r1, x3
	mov	r2, x2
	mov	r3, x3
	call	__muldf3
	mov	r2, 0
	mov	r3, 1079902208
	mov	x6, rax
	mov	x7, t0
	mov	r0, x6
	mov	r1, x7
	call	__divdf3
	mov	r3, t0
	mov	r0, x4
	mov	r1, x5
	mov	r2, rax
	call	__adddf3
	mov	x4, rax
	mov	x5, t0
	mov	r0, x2
	mov	r1, x3
	mov	r2, x6
	mov	r3, x7
	call	__muldf3
	mov	r2, 0
	mov	r3, -1061965824
	mov	x6, rax
	mov	x7, t0
	mov	r0, x6
	mov	r1, x7
	call	__divdf3
	mov	r3, t0
	mov	r0, x4
	mov	r1, x5
	mov	r2, rax
	call	__adddf3
	mov	x4, rax
	mov	x5, t0
	mov	r0, x2
	mov	r1, x3
	mov	r2, x6
	mov	r3, x7
	call	__muldf3
	mov	r2, 0
	mov	r3, 1091970560
	mov	r1, t0
	mov	r0, rax
	call	__divdf3
	mov	r3, t0
	mov	r0, x4
	mov	r1, x5
	mov	r2, rax
	call	__adddf3
	mov	r3, t0
	mov	r0, x1
	mov	r1, x0
	mov	r2, rax
	call	__muldf3
.LBB51_9:
	mov	x7, [rsp]
	mov	x6, [rsp+1]
	mov	x5, [rsp+2]
	mov	x4, [rsp+3]
	mov	x3, [rsp+4]
	mov	x2, [rsp+5]
	mov	x1, [rsp+6]
	mov	x0, [rsp+7]
add	rsp, 8
	ret
// -- End function
#ifndef __CLANG_MC_MC263
// -- Begin function sinf
sinf:                                   // @sinf
// %bb.0:
	call	__extendsfdf2
	mov	r1, t0
	mov	r0, rax
	call	sin
	mov	r1, t0
	mov	r0, rax
	call	__truncdfsf2
	ret
// -- End function
#endif
// -- Begin function sinl
sinl:                                   // @sinl
// %bb.0:
	jmp	sin
// -- End function
// -- Begin function cos
cos:                                    // @cos
// %bb.0:
sub	rsp, 6
	mov	[rsp+5], x0
	mov	[rsp+4], x1
	mov	[rsp+3], x2
	mov	[rsp+2], x3
	mov	[rsp+1], x4
	mov	[rsp], x5
	mov	x0, r1
	div	r1, 1073741824
	div	r1, 2
	mul	r1, -2147483648
	mov	r2, x0
	sub	r2, r1
	mov	r1, 2146435072
	mov	x1, r0
	jl	r2, r1, .LBB54_2
	jmp	.LBB54_1
.LBB54_1:
	mov	r0, mcasm_static_ae1ee433e898fbebe332713895a0ca5e
	mov	[r0], 33
	mov	t0, 2146959360
	mov	rax, 0
	jmp	.LBB54_9
.LBB54_2:
	mov	r2, 1413754136
	mov	r3, 1074340347
	mov	r0, x1
	mov	r1, x0
	call	__gtdf2
	mov	r0, 1
	jl	rax, r0, .LBB54_4
	jmp	.LBB54_3
.LBB54_3:                               // %.preheader5.preheader
	mov	x2, 0
	jmp	.LBB54_6
.LBB54_4:                               // %.loopexit6
	mov	r2, 1413754136
	mov	r3, -1073143301
	mov	r0, x1
	mov	r1, x0
	call	__ltdf2
	mov	r0, -1
	jg	rax, r0, .LBB54_8
	jmp	.LBB54_5
.LBB54_5:                               // %.preheader.preheader
	mov	x2, 0
	jmp	.LBB54_7
.LBB54_6:                               // %.preheader5
                                        // =>This Inner Loop Header: Depth=1
	mov	r2, 1413754136
	mov	r3, -1072094725
	mov	r0, x1
	mov	r1, x0
	call	__adddf3
	mov	r2, 1413754136
	mov	r3, 1074340347
	mov	x1, rax
	mov	x0, t0
	mov	r0, x1
	mov	r1, x0
	call	__gtdf2
	jg	rax, x2, .LBB54_6
	jmp	.LBB54_4
.LBB54_7:                               // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r2, 1413754136
	mov	r3, 1075388923
	mov	r0, x1
	mov	r1, x0
	call	__adddf3
	mov	r2, 1413754136
	mov	r3, -1073143301
	mov	x1, rax
	mov	x0, t0
	mov	r0, x1
	mov	r1, x0
	call	__ltdf2
	jl	rax, x2, .LBB54_7
	jmp	.LBB54_8
.LBB54_8:                               // %.loopexit
	mov	r0, x1
	mov	r1, x0
	mov	r2, x1
	mov	r3, x0
	call	__muldf3
	mov	r2, 0
	mov	r3, -1075838976
	mov	x0, rax
	mov	x1, t0
	mov	r0, x0
	mov	r1, x1
	call	__muldf3
	mov	r2, 0
	mov	r3, 1072693248
	mov	r1, t0
	mov	r0, rax
	call	__adddf3
	mov	x2, rax
	mov	x3, t0
	mov	r0, x0
	mov	r1, x1
	mov	r2, x0
	mov	r3, x1
	call	__muldf3
	mov	r2, 0
	mov	r3, 1077411840
	mov	x4, rax
	mov	x5, t0
	mov	r0, x4
	mov	r1, x5
	call	__divdf3
	mov	r3, t0
	mov	r0, x2
	mov	r1, x3
	mov	r2, rax
	call	__adddf3
	mov	x2, rax
	mov	x3, t0
	mov	r0, x0
	mov	r1, x1
	mov	r2, x4
	mov	r3, x5
	call	__muldf3
	mov	r2, 0
	mov	r3, -1064927232
	mov	x4, rax
	mov	x5, t0
	mov	r0, x4
	mov	r1, x5
	call	__divdf3
	mov	r3, t0
	mov	r0, x2
	mov	r1, x3
	mov	r2, rax
	call	__adddf3
	mov	x2, rax
	mov	x3, t0
	mov	r0, x0
	mov	r1, x1
	mov	r2, x4
	mov	r3, x5
	call	__muldf3
	mov	r2, 0
	mov	r3, 1088663552
	mov	r1, t0
	mov	r0, rax
	call	__divdf3
	mov	r3, t0
	mov	r0, x2
	mov	r1, x3
	mov	r2, rax
	call	__adddf3
.LBB54_9:
	mov	x5, [rsp]
	mov	x4, [rsp+1]
	mov	x3, [rsp+2]
	mov	x2, [rsp+3]
	mov	x1, [rsp+4]
	mov	x0, [rsp+5]
add	rsp, 6
	ret
// -- End function
#ifndef __CLANG_MC_MC263
// -- Begin function cosf
cosf:                                   // @cosf
// %bb.0:
	call	__extendsfdf2
	mov	r1, t0
	mov	r0, rax
	call	cos
	mov	r1, t0
	mov	r0, rax
	call	__truncdfsf2
	ret
// -- End function
#endif
// -- Begin function cosl
cosl:                                   // @cosl
// %bb.0:
	jmp	cos
// -- End function
// -- Begin function tan
tan:                                    // @tan
// %bb.0:
sub	rsp, 5
	mov	[rsp+4], x0
	mov	[rsp+3], x1
	mov	[rsp+2], x2
	mov	[rsp+1], x3
	mov	[rsp], x4
	mov	x1, r1
	mov	x2, r0
	call	cos
	mov	x3, rax
	mov	x4, t0
	mov	r2, 0
	mov	r3, 0
	mov	x0, 0
	mov	r0, x3
	mov	r1, x4
	call	__nedf2
	jnz	rax, .LBB57_2
	jmp	.LBB57_1
.LBB57_1:
	mov	r0, mcasm_static_ae1ee433e898fbebe332713895a0ca5e
	mov	r2, 0
	mov	r3, 0
	mov	[r0], 34
	mov	r0, x2
	mov	r1, x1
	call	__ltdf2
	inline execute store success score t0 vm_regs unless score rax vm_regs matches 0..
	mul	t0, -2147483648
add	t0, 2146435072
	jmp	.LBB57_3
.LBB57_2:
	mov	r0, x2
	mov	r1, x1
	call	sin
	mov	r1, t0
	mov	r0, rax
	mov	r2, x3
	mov	r3, x4
	call	__divdf3
	mov	x0, rax
.LBB57_3:
	mov	rax, x0
	mov	x4, [rsp]
	mov	x3, [rsp+1]
	mov	x2, [rsp+2]
	mov	x1, [rsp+3]
	mov	x0, [rsp+4]
add	rsp, 5
	ret
// -- End function
#ifndef __CLANG_MC_MC263
// -- Begin function tanf
tanf:                                   // @tanf
// %bb.0:
sub	rsp, 6
	mov	[rsp+5], x0
	mov	[rsp+4], x1
	mov	[rsp+3], x2
	mov	[rsp+2], x3
	mov	[rsp+1], x4
	mov	[rsp], x5
	mov	x1, r0
	call	__extendsfdf2
	mov	x4, rax
	mov	x5, t0
	mov	r0, x4
	mov	r1, x5
	call	cos
	mov	x2, rax
	mov	x3, t0
	mov	r2, 0
	mov	r3, 0
	mov	x0, 0
	mov	r0, x2
	mov	r1, x3
	call	__nedf2
	jnz	rax, .LBB58_2
	jmp	.LBB58_1
.LBB58_1:
	mov	r0, mcasm_static_ae1ee433e898fbebe332713895a0ca5e
	mov	r1, 0
	mov	[r0], 34
	mov	r0, x1
	call	__ltsf2
	inline execute store success score r1 vm_regs unless score rax vm_regs matches 0..
	mul	r1, -2147483648
add	r1, 2146435072
	jmp	.LBB58_3
.LBB58_2:
	mov	r0, x4
	mov	r1, x5
	call	sin
	mov	r1, t0
	mov	r0, rax
	mov	r2, x2
	mov	r3, x3
	call	__divdf3
	mov	x0, rax
	mov	r1, t0
.LBB58_3:
	mov	r0, x0
	call	__truncdfsf2
	mov	x5, [rsp]
	mov	x4, [rsp+1]
	mov	x3, [rsp+2]
	mov	x2, [rsp+3]
	mov	x1, [rsp+4]
	mov	x0, [rsp+5]
add	rsp, 6
	ret
// -- End function
#endif
// -- Begin function tanl
tanl:                                   // @tanl
// %bb.0:
sub	rsp, 5
	mov	[rsp+4], x0
	mov	[rsp+3], x1
	mov	[rsp+2], x2
	mov	[rsp+1], x3
	mov	[rsp], x4
	mov	x1, r1
	mov	x2, r0
	call	cos
	mov	x3, rax
	mov	x4, t0
	mov	r2, 0
	mov	r3, 0
	mov	x0, 0
	mov	r0, x3
	mov	r1, x4
	call	__nedf2
	jnz	rax, .LBB59_2
	jmp	.LBB59_1
.LBB59_1:
	mov	r0, mcasm_static_ae1ee433e898fbebe332713895a0ca5e
	mov	r2, 0
	mov	r3, 0
	mov	[r0], 34
	mov	r0, x2
	mov	r1, x1
	call	__ltdf2
	inline execute store success score t0 vm_regs unless score rax vm_regs matches 0..
	mul	t0, -2147483648
add	t0, 2146435072
	jmp	.LBB59_3
.LBB59_2:
	mov	r0, x2
	mov	r1, x1
	call	sin
	mov	r1, t0
	mov	r0, rax
	mov	r2, x3
	mov	r3, x4
	call	__divdf3
	mov	x0, rax
.LBB59_3:
	mov	rax, x0
	mov	x4, [rsp]
	mov	x3, [rsp+1]
	mov	x2, [rsp+2]
	mov	x1, [rsp+3]
	mov	x0, [rsp+4]
add	rsp, 5
	ret
// -- End function
// -- Begin function exp
exp:                                    // @exp
// %bb.0:
sub	rsp, 8
	mov	[rsp+7], x0
	mov	[rsp+6], x1
	mov	[rsp+5], x2
	mov	[rsp+4], x3
	mov	[rsp+3], x4
	mov	[rsp+2], x5
	mov	[rsp+1], x6
	mov	[rsp], x7
	mov	x0, r1
	mov	x1, r0
	mov	r2, 0
	mov	r3, 1082533888
	mov	x2, 0
	call	__gtdf2
	mov	r0, 1
	jl	rax, r0, .LBB60_2
	jmp	.LBB60_1
.LBB60_1:
	mov	r0, mcasm_static_ae1ee433e898fbebe332713895a0ca5e
	mov	[r0], 34
	mov	x2, 2146435072
	mov	x3, 0
	jmp	.LBB60_5
.LBB60_2:
	mov	r2, 0
	mov	r3, -1064876032
	mov	r0, x1
	mov	r1, x0
	call	__ltdf2
	mov	x3, 0
	jl	rax, x2, .LBB60_5
	jmp	.LBB60_3
.LBB60_3:                               // %.preheader.preheader
	mov	x2, 1072693248
	mov	x4, 1
	mov	x7, 40
	mov	x5, 0
	mov	x6, 1072693248
.LBB60_4:                               // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r0, x4
	call	__floatunsidf
	mov	r3, t0
	mov	r0, x1
	mov	r1, x0
	mov	r2, rax
	call	__divdf3
	mov	r3, t0
	mov	r0, x5
	mov	r1, x6
	mov	r2, rax
	call	__muldf3
	mov	x5, rax
	mov	x6, t0
	mov	r0, x3
	mov	r1, x2
	mov	r2, x5
	mov	r3, x6
	call	__adddf3
add	x4, 1
	mov	x3, rax
	mov	x2, t0
	jne	x4, x7, .LBB60_4
	jmp	.LBB60_5
.LBB60_5:                               // %.loopexit
	mov	rax, x3
	mov	t0, x2
	mov	x7, [rsp]
	mov	x6, [rsp+1]
	mov	x5, [rsp+2]
	mov	x4, [rsp+3]
	mov	x3, [rsp+4]
	mov	x2, [rsp+5]
	mov	x1, [rsp+6]
	mov	x0, [rsp+7]
add	rsp, 8
	ret
// -- End function
#ifndef __CLANG_MC_MC263
// -- Begin function expf
expf:                                   // @expf
// %bb.0:
sub	rsp, 8
	mov	[rsp+7], x0
	mov	[rsp+6], x1
	mov	[rsp+5], x2
	mov	[rsp+4], x3
	mov	[rsp+3], x4
	mov	[rsp+2], x5
	mov	[rsp+1], x6
	mov	[rsp], x7
	mov	x2, r0
	call	__extendsfdf2
	mov	r1, 1144078336
	mov	x0, rax
	mov	x1, t0
	mov	r0, x2
	call	__gtsf2
	mov	r0, 1
	jl	rax, r0, .LBB61_2
	jmp	.LBB61_1
.LBB61_1:
	mov	r0, mcasm_static_ae1ee433e898fbebe332713895a0ca5e
	mov	[r0], 34
	mov	rax, 2139095040
	jmp	.LBB61_6
.LBB61_2:
	mov	r1, -1002815488
	mov	r0, x2
	call	__ltsf2
	mov	r0, rax
	mov	rax, 0
	jl	r0, rax, .LBB61_6
	jmp	.LBB61_3
.LBB61_3:                               // %.preheader.preheader
	mov	x3, 1072693248
	mov	x4, 0
	mov	x2, 1
	mov	x7, 40
	mov	x5, 0
	mov	x6, 1072693248
.LBB61_4:                               // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r0, x2
	call	__floatunsidf
	mov	r3, t0
	mov	r0, x0
	mov	r1, x1
	mov	r2, rax
	call	__divdf3
	mov	r3, t0
	mov	r0, x5
	mov	r1, x6
	mov	r2, rax
	call	__muldf3
	mov	x5, rax
	mov	x6, t0
	mov	r0, x4
	mov	r1, x3
	mov	r2, x5
	mov	r3, x6
	call	__adddf3
add	x2, 1
	mov	x4, rax
	mov	x3, t0
	jne	x2, x7, .LBB61_4
	jmp	.LBB61_5
.LBB61_5:
	mov	r0, x4
	mov	r1, x3
	call	__truncdfsf2
.LBB61_6:
	mov	x7, [rsp]
	mov	x6, [rsp+1]
	mov	x5, [rsp+2]
	mov	x4, [rsp+3]
	mov	x3, [rsp+4]
	mov	x2, [rsp+5]
	mov	x1, [rsp+6]
	mov	x0, [rsp+7]
add	rsp, 8
	ret
// -- End function
#endif
// -- Begin function expl
expl:                                   // @expl
// %bb.0:
sub	rsp, 8
	mov	[rsp+7], x0
	mov	[rsp+6], x1
	mov	[rsp+5], x2
	mov	[rsp+4], x3
	mov	[rsp+3], x4
	mov	[rsp+2], x5
	mov	[rsp+1], x6
	mov	[rsp], x7
	mov	x0, r1
	mov	x1, r0
	mov	r2, 0
	mov	r3, 1082533888
	mov	x2, 0
	call	__gtdf2
	mov	r0, 1
	jl	rax, r0, .LBB62_2
	jmp	.LBB62_1
.LBB62_1:
	mov	r0, mcasm_static_ae1ee433e898fbebe332713895a0ca5e
	mov	[r0], 34
	mov	x2, 2146435072
	mov	x3, 0
	jmp	.LBB62_5
.LBB62_2:
	mov	r2, 0
	mov	r3, -1064876032
	mov	r0, x1
	mov	r1, x0
	call	__ltdf2
	mov	x3, 0
	jl	rax, x2, .LBB62_5
	jmp	.LBB62_3
.LBB62_3:                               // %.preheader.preheader
	mov	x2, 1072693248
	mov	x4, 1
	mov	x7, 40
	mov	x5, 0
	mov	x6, 1072693248
.LBB62_4:                               // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r0, x4
	call	__floatunsidf
	mov	r3, t0
	mov	r0, x1
	mov	r1, x0
	mov	r2, rax
	call	__divdf3
	mov	r3, t0
	mov	r0, x5
	mov	r1, x6
	mov	r2, rax
	call	__muldf3
	mov	x5, rax
	mov	x6, t0
	mov	r0, x3
	mov	r1, x2
	mov	r2, x5
	mov	r3, x6
	call	__adddf3
add	x4, 1
	mov	x3, rax
	mov	x2, t0
	jne	x4, x7, .LBB62_4
	jmp	.LBB62_5
.LBB62_5:                               // %.loopexit
	mov	rax, x3
	mov	t0, x2
	mov	x7, [rsp]
	mov	x6, [rsp+1]
	mov	x5, [rsp+2]
	mov	x4, [rsp+3]
	mov	x3, [rsp+4]
	mov	x2, [rsp+5]
	mov	x1, [rsp+6]
	mov	x0, [rsp+7]
add	rsp, 8
	ret
// -- End function
// -- Begin function log
log:                                    // @log
// %bb.0:
sub	rsp, 7
	mov	[rsp+6], x0
	mov	[rsp+5], x1
	mov	[rsp+4], x2
	mov	[rsp+3], x3
	mov	[rsp+2], x4
	mov	[rsp+1], x5
	mov	[rsp], x6
	mov	r2, 0
	mov	r3, 0
	mov	x1, r1
	mov	x2, r0
	call	__ltdf2
	mov	r0, -1
	jg	rax, r0, .LBB63_2
	jmp	.LBB63_1
.LBB63_1:
	mov	r0, mcasm_static_ae1ee433e898fbebe332713895a0ca5e
	mov	[r0], 33
	mov	x1, 2146959360
	mov	x2, 0
	jmp	.LBB63_12
.LBB63_2:
	mov	r2, 0
	mov	r3, 0
	mov	r0, x2
	mov	r1, x1
	call	__nedf2
	jnz	rax, .LBB63_4
	jmp	.LBB63_3
.LBB63_3:
	mov	r0, mcasm_static_ae1ee433e898fbebe332713895a0ca5e
	mov	[r0], 34
	mov	x1, -1048576
	mov	x2, 0
	jmp	.LBB63_12
.LBB63_4:
	mov	r0, x1
	div	r0, 1073741824
	div	r0, 2
	mul	r0, -2147483648
	mov	r1, x1
	sub	r1, r0
	mov	r0, 2146435071
	jg	r1, r0, .LBB63_12
	jmp	.LBB63_5
.LBB63_5:
	mov	r2, 0
	mov	r3, 1073741824
	mov	x0, 0
	mov	r0, x2
	mov	r1, x1
	call	__gtdf2
	mov	r0, 1
	jl	rax, r0, .LBB63_7
	jmp	.LBB63_6
.LBB63_6:                               // %.preheader4.preheader
	mov	x3, 0
	jmp	.LBB63_9
.LBB63_7:                               // %.loopexit5
	mov	r2, 0
	mov	r3, 1071644672
	mov	x3, 0
	mov	r0, x2
	mov	r1, x1
	call	__ltdf2
	mov	r0, -1
	jg	rax, r0, .LBB63_11
	jmp	.LBB63_8
.LBB63_8:                               // %.preheader.preheader
	jmp	.LBB63_10
.LBB63_9:                               // %.preheader4
                                        // =>This Inner Loop Header: Depth=1
	mov	r2, 0
	mov	r3, 1071644672
	mov	r0, x2
	mov	r1, x1
	call	__muldf3
	mov	x2, rax
	mov	x1, t0
	mov	r2, 0
	mov	r3, 1073741824
add	x0, 1
	mov	r0, x2
	mov	r1, x1
	call	__gtdf2
	jg	rax, x3, .LBB63_9
	jmp	.LBB63_7
.LBB63_10:                              // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r0, x2
	mov	r1, x1
	mov	r2, x2
	mov	r3, x1
	call	__adddf3
	mov	x2, rax
	mov	x1, t0
	mov	r2, 0
	mov	r3, 1071644672
add	x0, -1
	mov	r0, x2
	mov	r1, x1
	call	__ltdf2
	jl	rax, x3, .LBB63_10
	jmp	.LBB63_11
.LBB63_11:                              // %.loopexit
	mov	r2, 0
	mov	r3, -1074790400
	mov	r0, x2
	mov	r1, x1
	call	__adddf3
	mov	r2, 0
	mov	r3, 1072693248
	mov	x3, rax
	mov	x4, t0
	mov	r0, x2
	mov	r1, x1
	call	__adddf3
	mov	r3, t0
	mov	r0, x3
	mov	r1, x4
	mov	r2, rax
	call	__divdf3
	mov	x3, rax
	mov	x4, t0
	mov	r0, x3
	mov	r1, x4
	mov	r2, x3
	mov	r3, x4
	call	__muldf3
	mov	r2, 0
	mov	r3, 0
	mov	x1, rax
	mov	x2, t0
	mov	r0, x3
	mov	r1, x4
	call	__adddf3
	mov	x5, rax
	mov	x6, t0
	mov	r0, x3
	mov	r1, x4
	mov	r2, x1
	mov	r3, x2
	call	__muldf3
	mov	r2, 0
	mov	r3, 1074266112
	mov	x3, rax
	mov	x4, t0
	mov	r0, x3
	mov	r1, x4
	call	__divdf3
	mov	r3, t0
	mov	r0, x5
	mov	r1, x6
	mov	r2, rax
	call	__adddf3
	mov	x5, rax
	mov	x6, t0
	mov	r0, x1
	mov	r1, x2
	mov	r2, x3
	mov	r3, x4
	call	__muldf3
	mov	r2, 0
	mov	r3, 1075052544
	mov	x3, rax
	mov	x4, t0
	mov	r0, x3
	mov	r1, x4
	call	__divdf3
	mov	r3, t0
	mov	r0, x5
	mov	r1, x6
	mov	r2, rax
	call	__adddf3
	mov	x5, rax
	mov	x6, t0
	mov	r0, x1
	mov	r1, x2
	mov	r2, x3
	mov	r3, x4
	call	__muldf3
	mov	r2, 0
	mov	r3, 1075576832
	mov	x3, rax
	mov	x4, t0
	mov	r0, x3
	mov	r1, x4
	call	__divdf3
	mov	r3, t0
	mov	r0, x5
	mov	r1, x6
	mov	r2, rax
	call	__adddf3
	mov	x5, rax
	mov	x6, t0
	mov	r0, x1
	mov	r1, x2
	mov	r2, x3
	mov	r3, x4
	call	__muldf3
	mov	r2, 0
	mov	r3, 1075970048
	mov	x3, rax
	mov	x4, t0
	mov	r0, x3
	mov	r1, x4
	call	__divdf3
	mov	r3, t0
	mov	r0, x5
	mov	r1, x6
	mov	r2, rax
	call	__adddf3
	mov	x5, rax
	mov	x6, t0
	mov	r0, x1
	mov	r1, x2
	mov	r2, x3
	mov	r3, x4
	call	__muldf3
	mov	r2, 0
	mov	r3, 1076232192
	mov	x3, rax
	mov	x4, t0
	mov	r0, x3
	mov	r1, x4
	call	__divdf3
	mov	r3, t0
	mov	r0, x5
	mov	r1, x6
	mov	r2, rax
	call	__adddf3
	mov	x5, rax
	mov	x6, t0
	mov	r0, x1
	mov	r1, x2
	mov	r2, x3
	mov	r3, x4
	call	__muldf3
	mov	r2, 0
	mov	r3, 1076494336
	mov	x3, rax
	mov	x4, t0
	mov	r0, x3
	mov	r1, x4
	call	__divdf3
	mov	r3, t0
	mov	r0, x5
	mov	r1, x6
	mov	r2, rax
	call	__adddf3
	mov	x5, rax
	mov	x6, t0
	mov	r0, x1
	mov	r1, x2
	mov	r2, x3
	mov	r3, x4
	call	__muldf3
	mov	r2, 0
	mov	r3, 1076756480
	mov	x3, rax
	mov	x4, t0
	mov	r0, x3
	mov	r1, x4
	call	__divdf3
	mov	r3, t0
	mov	r0, x5
	mov	r1, x6
	mov	r2, rax
	call	__adddf3
	mov	x5, rax
	mov	x6, t0
	mov	r0, x1
	mov	r1, x2
	mov	r2, x3
	mov	r3, x4
	call	__muldf3
	mov	r2, 0
	mov	r3, 1076953088
	mov	x3, rax
	mov	x4, t0
	mov	r0, x3
	mov	r1, x4
	call	__divdf3
	mov	r3, t0
	mov	r0, x5
	mov	r1, x6
	mov	r2, rax
	call	__adddf3
	mov	x5, rax
	mov	x6, t0
	mov	r0, x1
	mov	r1, x2
	mov	r2, x3
	mov	r3, x4
	call	__muldf3
	mov	r2, 0
	mov	r3, 1077084160
	mov	x3, rax
	mov	x4, t0
	mov	r0, x3
	mov	r1, x4
	call	__divdf3
	mov	r3, t0
	mov	r0, x5
	mov	r1, x6
	mov	r2, rax
	call	__adddf3
	mov	x5, rax
	mov	x6, t0
	mov	r0, x1
	mov	r1, x2
	mov	r2, x3
	mov	r3, x4
	call	__muldf3
	mov	r2, 0
	mov	r3, 1077215232
	mov	x3, rax
	mov	x4, t0
	mov	r0, x3
	mov	r1, x4
	call	__divdf3
	mov	r3, t0
	mov	r0, x5
	mov	r1, x6
	mov	r2, rax
	call	__adddf3
	mov	x5, rax
	mov	x6, t0
	mov	r0, x1
	mov	r1, x2
	mov	r2, x3
	mov	r3, x4
	call	__muldf3
	mov	r2, 0
	mov	r3, 1077346304
	mov	x3, rax
	mov	x4, t0
	mov	r0, x3
	mov	r1, x4
	call	__divdf3
	mov	r3, t0
	mov	r0, x5
	mov	r1, x6
	mov	r2, rax
	call	__adddf3
	mov	x5, rax
	mov	x6, t0
	mov	r0, x1
	mov	r1, x2
	mov	r2, x3
	mov	r3, x4
	call	__muldf3
	mov	r2, 0
	mov	r3, 1077477376
	mov	x3, rax
	mov	x4, t0
	mov	r0, x3
	mov	r1, x4
	call	__divdf3
	mov	r3, t0
	mov	r0, x5
	mov	r1, x6
	mov	r2, rax
	call	__adddf3
	mov	x5, rax
	mov	x6, t0
	mov	r0, x1
	mov	r1, x2
	mov	r2, x3
	mov	r3, x4
	call	__muldf3
	mov	r2, 0
	mov	r3, 1077608448
	mov	x3, rax
	mov	x4, t0
	mov	r0, x3
	mov	r1, x4
	call	__divdf3
	mov	r3, t0
	mov	r0, x5
	mov	r1, x6
	mov	r2, rax
	call	__adddf3
	mov	x5, rax
	mov	x6, t0
	mov	r0, x1
	mov	r1, x2
	mov	r2, x3
	mov	r3, x4
	call	__muldf3
	mov	r2, 0
	mov	r3, 1077739520
	mov	x3, rax
	mov	x4, t0
	mov	r0, x3
	mov	r1, x4
	call	__divdf3
	mov	r3, t0
	mov	r0, x5
	mov	r1, x6
	mov	r2, rax
	call	__adddf3
	mov	x5, rax
	mov	x6, t0
	mov	r0, x1
	mov	r1, x2
	mov	r2, x3
	mov	r3, x4
	call	__muldf3
	mov	r2, 0
	mov	r3, 1077870592
	mov	x3, rax
	mov	x4, t0
	mov	r0, x3
	mov	r1, x4
	call	__divdf3
	mov	r3, t0
	mov	r0, x5
	mov	r1, x6
	mov	r2, rax
	call	__adddf3
	mov	x5, rax
	mov	x6, t0
	mov	r0, x1
	mov	r1, x2
	mov	r2, x3
	mov	r3, x4
	call	__muldf3
	mov	r2, 0
	mov	r3, 1077968896
	mov	x3, rax
	mov	x4, t0
	mov	r0, x3
	mov	r1, x4
	call	__divdf3
	mov	r3, t0
	mov	r0, x5
	mov	r1, x6
	mov	r2, rax
	call	__adddf3
	mov	x5, rax
	mov	x6, t0
	mov	r0, x1
	mov	r1, x2
	mov	r2, x3
	mov	r3, x4
	call	__muldf3
	mov	r2, 0
	mov	r3, 1078034432
	mov	x3, rax
	mov	x4, t0
	mov	r0, x3
	mov	r1, x4
	call	__divdf3
	mov	r3, t0
	mov	r0, x5
	mov	r1, x6
	mov	r2, rax
	call	__adddf3
	mov	x5, rax
	mov	x6, t0
	mov	r0, x1
	mov	r1, x2
	mov	r2, x3
	mov	r3, x4
	call	__muldf3
	mov	r2, 0
	mov	r3, 1078099968
	mov	x3, rax
	mov	x4, t0
	mov	r0, x3
	mov	r1, x4
	call	__divdf3
	mov	r3, t0
	mov	r0, x5
	mov	r1, x6
	mov	r2, rax
	call	__adddf3
	mov	x5, rax
	mov	x6, t0
	mov	r0, x1
	mov	r1, x2
	mov	r2, x3
	mov	r3, x4
	call	__muldf3
	mov	r2, 0
	mov	r3, 1078165504
	mov	x3, rax
	mov	x4, t0
	mov	r0, x3
	mov	r1, x4
	call	__divdf3
	mov	r3, t0
	mov	r0, x5
	mov	r1, x6
	mov	r2, rax
	call	__adddf3
	mov	x5, rax
	mov	x6, t0
	mov	r0, x1
	mov	r1, x2
	mov	r2, x3
	mov	r3, x4
	call	__muldf3
	mov	r2, 0
	mov	r3, 1078231040
	mov	x3, rax
	mov	x4, t0
	mov	r0, x3
	mov	r1, x4
	call	__divdf3
	mov	r3, t0
	mov	r0, x5
	mov	r1, x6
	mov	r2, rax
	call	__adddf3
	mov	x5, rax
	mov	x6, t0
	mov	r0, x1
	mov	r1, x2
	mov	r2, x3
	mov	r3, x4
	call	__muldf3
	mov	r2, 0
	mov	r3, 1078296576
	mov	x3, rax
	mov	x4, t0
	mov	r0, x3
	mov	r1, x4
	call	__divdf3
	mov	r3, t0
	mov	r0, x5
	mov	r1, x6
	mov	r2, rax
	call	__adddf3
	mov	x5, rax
	mov	x6, t0
	mov	r0, x1
	mov	r1, x2
	mov	r2, x3
	mov	r3, x4
	call	__muldf3
	mov	r2, 0
	mov	r3, 1078362112
	mov	x3, rax
	mov	x4, t0
	mov	r0, x3
	mov	r1, x4
	call	__divdf3
	mov	r3, t0
	mov	r0, x5
	mov	r1, x6
	mov	r2, rax
	call	__adddf3
	mov	x5, rax
	mov	x6, t0
	mov	r0, x1
	mov	r1, x2
	mov	r2, x3
	mov	r3, x4
	call	__muldf3
	mov	r2, 0
	mov	r3, 1078427648
	mov	x3, rax
	mov	x4, t0
	mov	r0, x3
	mov	r1, x4
	call	__divdf3
	mov	r3, t0
	mov	r0, x5
	mov	r1, x6
	mov	r2, rax
	call	__adddf3
	mov	x5, rax
	mov	x6, t0
	mov	r0, x1
	mov	r1, x2
	mov	r2, x3
	mov	r3, x4
	call	__muldf3
	mov	r2, 0
	mov	r3, 1078493184
	mov	r1, t0
	mov	r0, rax
	call	__divdf3
	mov	r3, t0
	mov	r0, x5
	mov	r1, x6
	mov	r2, rax
	call	__adddf3
	mov	x1, rax
	mov	x2, t0
	mov	r0, x0
	call	__floatsidf
	mov	r2, -17155601
	mov	r3, 1072049730
	mov	r1, t0
	mov	r0, rax
	call	__muldf3
	mov	x0, rax
	mov	x3, t0
	mov	r0, x1
	mov	r1, x2
	mov	r2, x1
	mov	r3, x2
	call	__adddf3
	mov	r1, t0
	mov	r0, rax
	mov	r2, x0
	mov	r3, x3
	call	__adddf3
	mov	x2, rax
	mov	x1, t0
.LBB63_12:
	mov	rax, x2
	mov	t0, x1
	mov	x6, [rsp]
	mov	x5, [rsp+1]
	mov	x4, [rsp+2]
	mov	x3, [rsp+3]
	mov	x2, [rsp+4]
	mov	x1, [rsp+5]
	mov	x0, [rsp+6]
add	rsp, 7
	ret
// -- End function
// -- Begin function logf
logf:                                   // @logf
// %bb.0:
	call	__extendsfdf2
	mov	r1, t0
	mov	r0, rax
	call	log
	mov	r1, t0
	mov	r0, rax
	call	__truncdfsf2
	ret
// -- End function
// -- Begin function logl
logl:                                   // @logl
// %bb.0:
	jmp	log
// -- End function
// -- Begin function pow
pow:                                    // @pow
// %bb.0:
sub	rsp, 8
	mov	[rsp+7], x0
	mov	[rsp+6], x1
	mov	[rsp+5], x2
	mov	[rsp+4], x3
	mov	[rsp+3], x4
	mov	[rsp+2], x5
	mov	[rsp+1], x6
	mov	[rsp], x7
	mov	x3, r3
	mov	x4, r2
	mov	x0, r1
	mov	x2, r0
	mov	r0, x4
	mov	r1, x3
	call	__fixdfsi
	mov	x1, rax
	mov	r0, x1
	call	__floatsidf
	mov	r3, t0
	mov	r0, x4
	mov	r1, x3
	mov	r2, rax
	call	__nedf2
	jnz	rax, .LBB66_7
	jmp	.LBB66_1
.LBB66_1:
	mov	x4, 1072693248
	mov	x3, 0
	jz	x1, .LBB66_6
	jmp	.LBB66_2
.LBB66_2:
	mov	r0, -1
	mov	x5, x1
	jg	x1, r0, .LBB66_4
	jmp	.LBB66_3
.LBB66_3:
	mov	x5, 0
	sub	x5, x1
.LBB66_4:
.LBB66_5:                               // =>This Inner Loop Header: Depth=1
	mov	r0, x5
	rem	r0, 2
	inline execute store success score x6 vm_regs if score r0 vm_regs matches 0
	mov	r0, x2
	mov	r1, x0
	mov	r2, x3
	mov	r3, x4
	call	__muldf3
	sub	x4, t0
	mul	x4, x6
	add	x4, t0
	sub	x3, rax
	mul	x3, x6
	add	x3, rax
	mov	r0, x2
	mov	r1, x0
	mov	r2, x2
	mov	r3, x0
	call	__muldf3
	div	x5, 2
	mov	r0, x5
	div	r0, 1073741824
	mul	r0, -2147483648
	sub	x5, r0
	mov	x2, rax
	mov	x0, t0
	jnz	x5, .LBB66_5
	jmp	.LBB66_6
.LBB66_6:                               // %.loopexit
	mov	r0, 0
	mov	r1, 1072693248
	inline execute store success score x1 vm_regs unless score x1 vm_regs matches 0..
	mov	r2, x3
	mov	r3, x4
	call	__divdf3
	mov	x5, rax
	mov	x0, t0
	sub	x0, x4
	mul	x0, x1
	add	x0, x4
	sub	x5, x3
	mul	x5, x1
	add	x5, x3
	jmp	.LBB66_14
.LBB66_7:
	mov	r2, 0
	mov	r3, 0
	mov	x5, 0
	mov	r0, x2
	mov	r1, x0
	call	__ledf2
	jg	rax, x5, .LBB66_9
	jmp	.LBB66_8
.LBB66_8:
	mov	r0, mcasm_static_ae1ee433e898fbebe332713895a0ca5e
	mov	[r0], 33
	mov	x0, 2146959360
	jmp	.LBB66_14
.LBB66_9:
	mov	r0, x2
	mov	r1, x0
	call	log
	mov	r3, t0
	mov	r0, x4
	mov	r1, x3
	mov	r2, rax
	call	__muldf3
	mov	x1, rax
	mov	x2, t0
	mov	r2, 0
	mov	r3, 1082533888
	mov	x0, 0
	mov	r0, x1
	mov	r1, x2
	call	__gtdf2
	mov	r0, 1
	jl	rax, r0, .LBB66_11
	jmp	.LBB66_10
.LBB66_10:
	mov	r0, mcasm_static_ae1ee433e898fbebe332713895a0ca5e
	mov	[r0], 34
	mov	x0, 2146435072
	jmp	.LBB66_14
.LBB66_11:
	mov	r2, 0
	mov	r3, -1064876032
	mov	r0, x1
	mov	r1, x2
	call	__ltdf2
	jl	rax, x0, .LBB66_14
	jmp	.LBB66_12
.LBB66_12:                              // %.preheader.preheader
	mov	x0, 1072693248
	mov	x3, 1
	mov	x7, 40
	mov	x4, 0
	mov	x6, 1072693248
.LBB66_13:                              // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r0, x3
	call	__floatunsidf
	mov	r3, t0
	mov	r0, x1
	mov	r1, x2
	mov	r2, rax
	call	__divdf3
	mov	r3, t0
	mov	r0, x4
	mov	r1, x6
	mov	r2, rax
	call	__muldf3
	mov	x4, rax
	mov	x6, t0
	mov	r0, x5
	mov	r1, x0
	mov	r2, x4
	mov	r3, x6
	call	__adddf3
add	x3, 1
	mov	x5, rax
	mov	x0, t0
	jne	x3, x7, .LBB66_13
	jmp	.LBB66_14
.LBB66_14:                              // %.loopexit4
	mov	rax, x5
	mov	t0, x0
	mov	x7, [rsp]
	mov	x6, [rsp+1]
	mov	x5, [rsp+2]
	mov	x4, [rsp+3]
	mov	x3, [rsp+4]
	mov	x2, [rsp+5]
	mov	x1, [rsp+6]
	mov	x0, [rsp+7]
add	rsp, 8
	ret
// -- End function
#ifndef __CLANG_MC_MC263
// -- Begin function powf
powf:                                   // @powf
// %bb.0:
sub	rsp, 3
	mov	[rsp+2], x0
	mov	[rsp+1], x1
	mov	[rsp], x2
	mov	x0, r1
	call	__extendsfdf2
	mov	x1, rax
	mov	x2, t0
	mov	r0, x0
	call	__extendsfdf2
	mov	r3, t0
	mov	r0, x1
	mov	r1, x2
	mov	r2, rax
	call	pow
	mov	r1, t0
	mov	r0, rax
	call	__truncdfsf2
	mov	x2, [rsp]
	mov	x1, [rsp+1]
	mov	x0, [rsp+2]
add	rsp, 3
	ret
// -- End function
#endif
// -- Begin function powl
powl:                                   // @powl
// %bb.0:
	jmp	pow
// -- End function
// -- Begin function fmod
fmod:                                   // @fmod
// %bb.0:
sub	rsp, 5
	mov	[rsp+4], x0
	mov	[rsp+3], x1
	mov	[rsp+2], x2
	mov	[rsp+1], x3
	mov	[rsp], x4
	mov	x2, r3
	mov	x3, r2
	mov	x0, r1
	mov	x1, r0
	mov	r2, 0
	mov	r3, 0
	mov	x4, 0
	mov	r0, x3
	mov	r1, x2
	call	__nedf2
	jnz	rax, .LBB69_2
	jmp	.LBB69_1
.LBB69_1:
	mov	r0, mcasm_static_ae1ee433e898fbebe332713895a0ca5e
	mov	[r0], 33
	mov	t0, 2146959360
	jmp	.LBB69_3
.LBB69_2:
	mov	r0, x1
	mov	r1, x0
	mov	r2, x3
	mov	r3, x2
	call	__divdf3
	mov	r1, t0
	mov	r0, rax
	call	__fixdfsi
	mov	r0, rax
	call	__floatsidf
	mov	r1, t0
	mov	r0, rax
	mov	r2, x3
	mov	r3, x2
	call	__muldf3
	mov	r3, t0
	mov	r0, x1
	mov	r1, x0
	mov	r2, rax
	call	__subdf3
	mov	x4, rax
.LBB69_3:
	mov	rax, x4
	mov	x4, [rsp]
	mov	x3, [rsp+1]
	mov	x2, [rsp+2]
	mov	x1, [rsp+3]
	mov	x0, [rsp+4]
add	rsp, 5
	ret
// -- End function
#ifndef __CLANG_MC_MC263
// -- Begin function fmodf
fmodf:                                  // @fmodf
// %bb.0:
sub	rsp, 4
	mov	[rsp+3], x0
	mov	[rsp+2], x1
	mov	[rsp+1], x2
	mov	[rsp], x3
	mov	x0, r1
	mov	r1, 0
	mov	x1, r0
	mov	r0, x0
	call	__nesf2
	jnz	rax, .LBB70_2
	jmp	.LBB70_1
.LBB70_1:
	mov	r0, mcasm_static_ae1ee433e898fbebe332713895a0ca5e
	mov	[r0], 33
	mov	rax, 2143289344
	jmp	.LBB70_3
.LBB70_2:
	mov	r0, x0
	call	__extendsfdf2
	mov	x0, rax
	mov	x2, t0
	mov	r0, x1
	call	__extendsfdf2
	mov	x1, rax
	mov	x3, t0
	mov	r0, x1
	mov	r1, x3
	mov	r2, x0
	mov	r3, x2
	call	__divdf3
	mov	r1, t0
	mov	r0, rax
	call	__fixdfsi
	mov	r0, rax
	call	__floatsidf
	mov	r1, t0
	mov	r0, rax
	mov	r2, x0
	mov	r3, x2
	call	__muldf3
	mov	r3, t0
	mov	r0, x1
	mov	r1, x3
	mov	r2, rax
	call	__subdf3
	mov	r1, t0
	mov	r0, rax
	call	__truncdfsf2
.LBB70_3:
	mov	x3, [rsp]
	mov	x2, [rsp+1]
	mov	x1, [rsp+2]
	mov	x0, [rsp+3]
add	rsp, 4
	ret
// -- End function
#endif
// -- Begin function fmodl
fmodl:                                  // @fmodl
// %bb.0:
sub	rsp, 5
	mov	[rsp+4], x0
	mov	[rsp+3], x1
	mov	[rsp+2], x2
	mov	[rsp+1], x3
	mov	[rsp], x4
	mov	x2, r3
	mov	x3, r2
	mov	x0, r1
	mov	x1, r0
	mov	r2, 0
	mov	r3, 0
	mov	x4, 0
	mov	r0, x3
	mov	r1, x2
	call	__nedf2
	jnz	rax, .LBB71_2
	jmp	.LBB71_1
.LBB71_1:
	mov	r0, mcasm_static_ae1ee433e898fbebe332713895a0ca5e
	mov	[r0], 33
	mov	t0, 2146959360
	jmp	.LBB71_3
.LBB71_2:
	mov	r0, x1
	mov	r1, x0
	mov	r2, x3
	mov	r3, x2
	call	__divdf3
	mov	r1, t0
	mov	r0, rax
	call	__fixdfsi
	mov	r0, rax
	call	__floatsidf
	mov	r1, t0
	mov	r0, rax
	mov	r2, x3
	mov	r3, x2
	call	__muldf3
	mov	r3, t0
	mov	r0, x1
	mov	r1, x0
	mov	r2, rax
	call	__subdf3
	mov	x4, rax
.LBB71_3:
	mov	rax, x4
	mov	x4, [rsp]
	mov	x3, [rsp+1]
	mov	x2, [rsp+2]
	mov	x1, [rsp+3]
	mov	x0, [rsp+4]
add	rsp, 5
	ret
// -- End function
// -- Begin function copysign
copysign:                               // @copysign
// %bb.0:
sub	rsp, 3
	mov	[rsp+2], x0
	mov	[rsp+1], x1
	mov	[rsp], x2
	mov	r4, r3
	mov	x0, r1
	mov	x1, r0
	mov	r2, 0
	mov	r3, 0
	inline execute store success score x2 vm_regs unless score r4 vm_regs matches 0..
	call	__ltdf2
	inline execute store success score r0 vm_regs unless score rax vm_regs matches 0..
	mov	t0, r0
	add	t0, x2
	rem	r0, 16
	mul	r0, 16
	rem	x2, 16
	add	x2, r0
	inline execute store result storage std:vm bitand.idx int 1 run scoreboard players get x2 vm_regs
	inline function std:_internal/bit_and_nibble with storage std:vm bitand
	mov	r0, rax
	add	r0, r0
	sub	t0, r0
	mul	t0, -2147483648
	add	t0, x0
	mov	rax, x1
	mov	x2, [rsp]
	mov	x1, [rsp+1]
	mov	x0, [rsp+2]
add	rsp, 3
	ret
// -- End function
// -- Begin function copysignf
copysignf:                              // @copysignf
// %bb.0:
sub	rsp, 1
	mov	[rsp], x0
	inline execute store success score x0 vm_regs unless score r1 vm_regs matches 0..
	call	fabsf
	mul	x0, -2147483648
	add	rax, x0
	mov	x0, [rsp]
add	rsp, 1
	ret
// -- End function
// -- Begin function copysignl
copysignl:                              // @copysignl
// %bb.0:
sub	rsp, 3
	mov	[rsp+2], x0
	mov	[rsp+1], x1
	mov	[rsp], x2
	mov	r4, r3
	mov	x0, r1
	mov	x1, r0
	mov	r2, 0
	mov	r3, 0
	inline execute store success score x2 vm_regs unless score r4 vm_regs matches 0..
	call	__ltdf2
	inline execute store success score r0 vm_regs unless score rax vm_regs matches 0..
	mov	t0, r0
	add	t0, x2
	rem	r0, 16
	mul	r0, 16
	rem	x2, 16
	add	x2, r0
	inline execute store result storage std:vm bitand.idx int 1 run scoreboard players get x2 vm_regs
	inline function std:_internal/bit_and_nibble with storage std:vm bitand
	mov	r0, rax
	add	r0, r0
	sub	t0, r0
	mul	t0, -2147483648
	add	t0, x0
	mov	rax, x1
	mov	x2, [rsp]
	mov	x1, [rsp+1]
	mov	x0, [rsp+2]
add	rsp, 3
	ret
// -- End function
// -- Begin function fmin
fmin:                                   // @fmin
// %bb.0:
sub	rsp, 4
	mov	[rsp+3], x0
	mov	[rsp+2], x1
	mov	[rsp+1], x2
	mov	[rsp], x3
	mov	x3, r3
	mov	x1, r2
	mov	x0, r1
	mov	x2, r0
	mov	r2, x2
	mov	r3, x0
	call	__unorddf2
	mov	r0, rax
	mov	rax, x1
	mov	t0, x3
	jnz	r0, .LBB75_3
	jmp	.LBB75_1
.LBB75_1:
	mov	r0, x1
	mov	r1, x3
	mov	r2, x1
	mov	r3, x3
	call	__unorddf2
	mov	r0, rax
	mov	rax, x2
	mov	t0, x0
	jnz	r0, .LBB75_3
	jmp	.LBB75_2
.LBB75_2:
	mov	r0, x2
	mov	r1, x0
	mov	r2, x1
	mov	r3, x3
	call	__ltdf2
	inline execute store success score r0 vm_regs unless score rax vm_regs matches 0..
	sub	x0, x3
	mul	x0, r0
	add	x0, x3
	sub	x2, x1
	mul	x2, r0
	add	x2, x1
	mov	rax, x2
	mov	t0, x0
.LBB75_3:
	mov	x3, [rsp]
	mov	x2, [rsp+1]
	mov	x1, [rsp+2]
	mov	x0, [rsp+3]
add	rsp, 4
	ret
// -- End function
// -- Begin function fminf
fminf:                                  // @fminf
// %bb.0:
sub	rsp, 2
	mov	[rsp+1], x0
	mov	[rsp], x1
	mov	x0, r1
	mov	x1, r0
	mov	r1, x1
	call	__unordsf2
	mov	r0, rax
	mov	rax, x0
	jnz	r0, .LBB76_3
	jmp	.LBB76_1
.LBB76_1:
	mov	r0, x0
	mov	r1, x0
	call	__unordsf2
	mov	r0, rax
	mov	rax, x1
	jnz	r0, .LBB76_3
	jmp	.LBB76_2
.LBB76_2:
	mov	r0, x1
	mov	r1, x0
	call	__ltsf2
	inline execute store success score r0 vm_regs unless score rax vm_regs matches 0..
	sub	x1, x0
	mul	x1, r0
	add	x1, x0
	mov	rax, x1
.LBB76_3:
	mov	x1, [rsp]
	mov	x0, [rsp+1]
add	rsp, 2
	ret
// -- End function
// -- Begin function fminl
fminl:                                  // @fminl
// %bb.0:
sub	rsp, 4
	mov	[rsp+3], x0
	mov	[rsp+2], x1
	mov	[rsp+1], x2
	mov	[rsp], x3
	mov	x3, r3
	mov	x1, r2
	mov	x0, r1
	mov	x2, r0
	mov	r2, x2
	mov	r3, x0
	call	__unorddf2
	mov	r0, rax
	mov	rax, x1
	mov	t0, x3
	jnz	r0, .LBB77_3
	jmp	.LBB77_1
.LBB77_1:
	mov	r0, x1
	mov	r1, x3
	mov	r2, x1
	mov	r3, x3
	call	__unorddf2
	mov	r0, rax
	mov	rax, x2
	mov	t0, x0
	jnz	r0, .LBB77_3
	jmp	.LBB77_2
.LBB77_2:
	mov	r0, x2
	mov	r1, x0
	mov	r2, x1
	mov	r3, x3
	call	__ltdf2
	inline execute store success score r0 vm_regs unless score rax vm_regs matches 0..
	sub	x0, x3
	mul	x0, r0
	add	x0, x3
	sub	x2, x1
	mul	x2, r0
	add	x2, x1
	mov	rax, x2
	mov	t0, x0
.LBB77_3:
	mov	x3, [rsp]
	mov	x2, [rsp+1]
	mov	x1, [rsp+2]
	mov	x0, [rsp+3]
add	rsp, 4
	ret
// -- End function
// -- Begin function fmax
fmax:                                   // @fmax
// %bb.0:
sub	rsp, 4
	mov	[rsp+3], x0
	mov	[rsp+2], x1
	mov	[rsp+1], x2
	mov	[rsp], x3
	mov	x3, r3
	mov	x1, r2
	mov	x0, r1
	mov	x2, r0
	mov	r2, x2
	mov	r3, x0
	call	__unorddf2
	mov	r0, rax
	mov	rax, x1
	mov	t0, x3
	jnz	r0, .LBB78_3
	jmp	.LBB78_1
.LBB78_1:
	mov	r0, x1
	mov	r1, x3
	mov	r2, x1
	mov	r3, x3
	call	__unorddf2
	mov	r0, rax
	mov	rax, x2
	mov	t0, x0
	jnz	r0, .LBB78_3
	jmp	.LBB78_2
.LBB78_2:
	mov	r0, x2
	mov	r1, x0
	mov	r2, x1
	mov	r3, x3
	call	__gtdf2
	inline execute store success score r0 vm_regs unless score rax vm_regs matches ..0
	sub	x0, x3
	mul	x0, r0
	add	x0, x3
	sub	x2, x1
	mul	x2, r0
	add	x2, x1
	mov	rax, x2
	mov	t0, x0
.LBB78_3:
	mov	x3, [rsp]
	mov	x2, [rsp+1]
	mov	x1, [rsp+2]
	mov	x0, [rsp+3]
add	rsp, 4
	ret
// -- End function
// -- Begin function fmaxf
fmaxf:                                  // @fmaxf
// %bb.0:
sub	rsp, 2
	mov	[rsp+1], x0
	mov	[rsp], x1
	mov	x0, r1
	mov	x1, r0
	mov	r1, x1
	call	__unordsf2
	mov	r0, rax
	mov	rax, x0
	jnz	r0, .LBB79_3
	jmp	.LBB79_1
.LBB79_1:
	mov	r0, x0
	mov	r1, x0
	call	__unordsf2
	mov	r0, rax
	mov	rax, x1
	jnz	r0, .LBB79_3
	jmp	.LBB79_2
.LBB79_2:
	mov	r0, x1
	mov	r1, x0
	call	__gtsf2
	inline execute store success score r0 vm_regs unless score rax vm_regs matches ..0
	sub	x1, x0
	mul	x1, r0
	add	x1, x0
	mov	rax, x1
.LBB79_3:
	mov	x1, [rsp]
	mov	x0, [rsp+1]
add	rsp, 2
	ret
// -- End function
// -- Begin function fmaxl
fmaxl:                                  // @fmaxl
// %bb.0:
sub	rsp, 4
	mov	[rsp+3], x0
	mov	[rsp+2], x1
	mov	[rsp+1], x2
	mov	[rsp], x3
	mov	x3, r3
	mov	x1, r2
	mov	x0, r1
	mov	x2, r0
	mov	r2, x2
	mov	r3, x0
	call	__unorddf2
	mov	r0, rax
	mov	rax, x1
	mov	t0, x3
	jnz	r0, .LBB80_3
	jmp	.LBB80_1
.LBB80_1:
	mov	r0, x1
	mov	r1, x3
	mov	r2, x1
	mov	r3, x3
	call	__unorddf2
	mov	r0, rax
	mov	rax, x2
	mov	t0, x0
	jnz	r0, .LBB80_3
	jmp	.LBB80_2
.LBB80_2:
	mov	r0, x2
	mov	r1, x0
	mov	r2, x1
	mov	r3, x3
	call	__gtdf2
	inline execute store success score r0 vm_regs unless score rax vm_regs matches ..0
	sub	x0, x3
	mul	x0, r0
	add	x0, x3
	sub	x2, x1
	mul	x2, r0
	add	x2, x1
	mov	rax, x2
	mov	t0, x0
.LBB80_3:
	mov	x3, [rsp]
	mov	x2, [rsp+1]
	mov	x1, [rsp+2]
	mov	x0, [rsp+3]
add	rsp, 4
	ret
// -- End function
// -- Begin function signal
signal:                                 // @signal
// %bb.0:
	mov	r2, r0
add	r2, 2147483641
	mov	r3, 2147483642
	mov	rax, -1
	jl	r2, r3, .LBB81_2
	jmp	.LBB81_1
.LBB81_1:
	mul	r0, 4
	mov	r2, mcasm_static_58ced05d1f787fe03c9cfb202d9610a0
	mul	r2, 4
	add	r2, r0
	div	r2, 4
	mov	rax, [r2]
	mov	[r2], r1
.LBB81_2:
	ret
// -- End function
// -- Begin function raise
raise:                                  // @raise
// %bb.0:
	mov	r1, r0
add	r1, 2147483641
	mov	r2, 2147483642
	mov	rax, -1
	jl	r1, r2, .LBB82_7
	jmp	.LBB82_1
.LBB82_1:
	mov	r1, r0
	mul	r1, 4
	mov	r2, mcasm_static_58ced05d1f787fe03c9cfb202d9610a0
	mul	r2, 4
	add	r2, r1
	div	r2, 4
	mov	r1, [r2]
	mov	r2, 1
	mov	rax, 0
	je	r1, r2, .LBB82_7
	jmp	.LBB82_2
.LBB82_2:
	jnz	r1, .LBB82_6
	jmp	.LBB82_3
.LBB82_3:
	mov	r1, 1
	jne	r0, r1, .LBB82_7
	jmp	.LBB82_4
.LBB82_4:
	inline tellraw @a "[DataPack] Aborted! Program has crashed, run /reload to reset."
.LBB82_5:                               // =>This Inner Loop Header: Depth=1
	jmp	.LBB82_5
.LBB82_6:
	calld	r1
	mov	rax, 0
.LBB82_7:
	ret
// -- End function
// -- Begin function __mc_str_begin_rt
__mc_str_begin_rt:                      // @__mc_str_begin_rt
// %bb.0:
	jnz	r0, .LBB83_2
	jmp	.LBB83_1
.LBB83_1:
	call	abort
.LBB83_2:
	mov	r2, r0
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r0
	rem	r3, 4
	div	r3, 2
	mov	r1, r0
	div	r1, 4
	mov	r1, [r1]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	div	r1, r3
	rem	r1, 256
	jnz	r1, .LBB83_4
	jmp	.LBB83_3
.LBB83_3:
	inline data modify storage std:vm s1 set value {str: "", next: ""}
	jmp	.LBB83_7
.LBB83_4:
	mov	r2, r0
add	r2, 1
	inline data modify storage std:vm ls0 set value {a: -1}
	inline execute store result storage std:vm ls0.a int 1 run scoreboard players get r1 vm_regs
	inline function _ll_shared:z/__mc_str_begin_rt_0 with storage std:vm ls0
	mov	r3, r2
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r2
	rem	r4, 4
	div	r4, 2
	div	r2, 4
	mov	r1, [r2]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	div	r1, r4
	rem	r1, 256
	jz	r1, .LBB83_7
	jmp	.LBB83_5
.LBB83_5:                               // %.preheader.preheader
add	r0, 2
.LBB83_6:                               // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	inline data modify storage std:vm ls0 set value {a: -1}
	inline execute store result storage std:vm ls0.a int 1 run scoreboard players get r1 vm_regs
	inline function _ll_shared:z/__mc_str_begin_rt_1 with storage std:vm ls0
	mov	r2, r0
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r0
	rem	r3, 4
	div	r3, 2
	mov	r1, r0
	div	r1, 4
	mov	r1, [r1]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	div	r1, r3
	rem	r1, 256
add	r0, 1
	jnz	r1, .LBB83_6
	jmp	.LBB83_7
.LBB83_7:                               // %.loopexit
	ret
// -- End function
// -- Begin function __mc_str_append_rt
__mc_str_append_rt:                     // @__mc_str_append_rt
// %bb.0:
	jnz	r0, .LBB84_2
	jmp	.LBB84_1
.LBB84_1:
	call	abort
.LBB84_2:
	mov	r2, r0
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r0
	rem	r3, 4
	div	r3, 2
	mov	r1, r0
	div	r1, 4
	mov	r1, [r1]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	div	r1, r3
	rem	r1, 256
	jz	r1, .LBB84_6
	jmp	.LBB84_3
.LBB84_3:
	mov	r2, r0
add	r2, 1
	inline data modify storage std:vm ls0 set value {a: -1}
	inline execute store result storage std:vm ls0.a int 1 run scoreboard players get r1 vm_regs
	inline function _ll_shared:z/__mc_str_begin_rt_1 with storage std:vm ls0
	mov	r3, r2
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r2
	rem	r4, 4
	div	r4, 2
	div	r2, 4
	mov	r1, [r2]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	div	r1, r4
	rem	r1, 256
	jz	r1, .LBB84_6
	jmp	.LBB84_4
.LBB84_4:                               // %.preheader.preheader
add	r0, 2
.LBB84_5:                               // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	inline data modify storage std:vm ls0 set value {a: -1}
	inline execute store result storage std:vm ls0.a int 1 run scoreboard players get r1 vm_regs
	inline function _ll_shared:z/__mc_str_begin_rt_1 with storage std:vm ls0
	mov	r2, r0
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r0
	rem	r3, 4
	div	r3, 2
	mov	r1, r0
	div	r1, 4
	mov	r1, [r1]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	div	r1, r3
	rem	r1, 256
add	r0, 1
	jnz	r1, .LBB84_5
	jmp	.LBB84_6
.LBB84_6:                               // %.loopexit
	ret
// -- End function
// -- Begin function __mc_string_begin
__mc_string_begin:                      // @__mc_string_begin
// %bb.0:
	call	__mc_str_begin_rt
	ret
// -- End function
// -- Begin function __mc_string_append
__mc_string_append:                     // @__mc_string_append
// %bb.0:
	call	__mc_str_append_rt
	ret
// -- End function
// -- Begin function printf
printf:                                 // @printf
// %bb.0:
sub	rsp, 8
	mov	[rsp+1], r1
	mov	[rsp+2], r2
	mov	[rsp+3], r3
	mov	[rsp+4], r4
	mov	[rsp+5], r5
	mov	[rsp+6], r6
	mov	[rsp+7], r7
	mov	r1, rsp
	mul	r1, 4
add	r1, 4
	mov	[rsp], r1
	mov	r1, [rsp]
	call	vprintf
add	rsp, 8
	ret
// -- End function
// -- Begin function putchar
putchar:                                // @putchar
// %bb.0:
	mov	rax, r0
	mov	r0, mcasm_static_237e432c3d18ae5fdfed1eb62c230ffd
	mov	r1, [r0]
	rem	rax, 256
	mov	r2, 10
	jne	rax, r2, .LBB88_2
	jmp	.LBB88_1
.LBB88_1:
	mov	r2, mcasm_static_e0fb6a589b73ab9938676f3dc01a3c8d
	mul	r2, 4
	add	r2, r1
	mov	r1, r2
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r3, r2
	rem	r3, 4
	div	r3, 2
	div	r2, 4
	mov	r4, [r2]
	mul	r3, 65535
add	r3, 1
	mul	r3, r1
	mov	r1, 0
	mov	r5, r4
	div	r5, r3
	rem	r5, 256
	sub	r1, r5
	mul	r1, r3
	add	r1, r4
	mov	[r2], r1
	inline data modify storage std:vm s1 set value {str: "", next: ""}
	inline tellraw @a {"storage": "std:vm", "nbt": "s1.str"}
	mov	[r0], 0
	jmp	.LBB88_5
.LBB88_2:
	mov	r0, r1
add	r0, -2147483648
	mov	r2, -2147482625
	jl	r0, r2, .LBB88_4
	jmp	.LBB88_3
.LBB88_3:
	mov	r0, mcasm_static_e0fb6a589b73ab9938676f3dc01a3c8d
	mul	r0, 4
	add	r0, r1
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, r0
	rem	r2, 4
	div	r0, 4
	mov	r3, [r0]
	div	r2, 2
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	mov	r1, r3
	div	r1, r2
	rem	r1, 256
	mov	r4, 0
	sub	r4, r1
	mul	r4, r2
	add	r4, r3
	mov	[r0], r4
	inline data modify storage std:vm s1 set value {str: "", next: ""}
	mov	r1, 0
	inline tellraw @a {"storage": "std:vm", "nbt": "s1.str"}
.LBB88_4:
	mov	r0, r1
add	r0, 1
	mov	r2, mcasm_static_237e432c3d18ae5fdfed1eb62c230ffd
	mov	r3, mcasm_static_e0fb6a589b73ab9938676f3dc01a3c8d
	mul	r3, 4
	add	r3, r1
	mov	[r2], r0
	mov	r0, r3
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r1, r3
	rem	r1, 4
	div	r3, 4
	mov	r2, [r3]
	div	r1, 2
	mul	r1, 65535
add	r1, 1
	mul	r1, r0
	mov	r0, r2
	div	r0, r1
	rem	r0, 256
	mov	r4, rax
	sub	r4, r0
	mul	r4, r1
	add	r4, r2
	mov	[r3], r4
.LBB88_5:                               // %__stdout_linebuf_putc.exit
	ret
// -- End function
// -- Begin function puts
puts:                                   // @puts
// %bb.0:
	jnz	r0, .LBB89_2
	jmp	.LBB89_1
.LBB89_1:
	call	abort
.LBB89_2:
	call	__mc_str_begin_rt
	mov	rax, 1
	inline tellraw @a {"storage": "std:vm", "nbt": "s1.str"}
	ret
// -- End function
// -- Begin function snprintf
snprintf:                               // @snprintf
// %bb.0:
sub	rsp, 6
	mov	[rsp+1], r3
	mov	[rsp+2], r4
	mov	[rsp+3], r5
	mov	[rsp+4], r6
	mov	[rsp+5], r7
	mov	r3, rsp
	mul	r3, 4
add	r3, 4
	mov	[rsp], r3
	mov	r3, [rsp]
	call	vsnprintf
add	rsp, 6
	ret
// -- End function
// -- Begin function sprintf
sprintf:                                // @sprintf
// %bb.0:
sub	rsp, 7
	mov	[rsp+1], r2
	mov	[rsp+2], r3
	mov	[rsp+3], r4
	mov	[rsp+4], r5
	mov	[rsp+5], r6
	mov	[rsp+6], r7
	mov	r2, rsp
	mul	r2, 4
add	r2, 4
	mov	[rsp], r2
	mov	r3, [rsp]
	mov	r2, r1
	mov	r1, -1
	call	vsnprintf
add	rsp, 7
	ret
// -- End function
// -- Begin function __stdout_linebuf_flush
__stdout_linebuf_flush:                 // @__stdout_linebuf_flush
// %bb.0:
	mov	r0, mcasm_static_237e432c3d18ae5fdfed1eb62c230ffd
	mov	r1, [r0]
	jz	r1, .LBB92_2
	jmp	.LBB92_1
.LBB92_1:
	mov	r2, mcasm_static_e0fb6a589b73ab9938676f3dc01a3c8d
	mul	r2, 4
	add	r2, r1
	mov	r1, r2
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r3, r2
	rem	r3, 4
	div	r3, 2
	div	r2, 4
	mov	r4, [r2]
	mul	r3, 65535
add	r3, 1
	mul	r3, r1
	mov	r1, 0
	mov	r5, r4
	div	r5, r3
	rem	r5, 256
	sub	r1, r5
	mul	r1, r3
	add	r1, r4
	mov	[r2], r1
	inline data modify storage std:vm s1 set value {str: "", next: ""}
	inline tellraw @a {"storage": "std:vm", "nbt": "s1.str"}
	mov	[r0], 0
.LBB92_2:
	mov	rax, 0
	ret
// -- End function
// -- Begin function __stdout_linebuf_putc
__stdout_linebuf_putc:                  // @__stdout_linebuf_putc
// %bb.0:
	mov	rax, r0
	mov	r0, mcasm_static_237e432c3d18ae5fdfed1eb62c230ffd
	mov	r1, [r0]
	rem	rax, 256
	mov	r2, 10
	jne	rax, r2, .LBB93_2
	jmp	.LBB93_1
.LBB93_1:
	mov	r2, mcasm_static_e0fb6a589b73ab9938676f3dc01a3c8d
	mul	r2, 4
	add	r2, r1
	mov	r1, r2
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r3, r2
	rem	r3, 4
	div	r3, 2
	div	r2, 4
	mov	r4, [r2]
	mul	r3, 65535
add	r3, 1
	mul	r3, r1
	mov	r1, 0
	mov	r5, r4
	div	r5, r3
	rem	r5, 256
	sub	r1, r5
	mul	r1, r3
	add	r1, r4
	mov	[r2], r1
	inline data modify storage std:vm s1 set value {str: "", next: ""}
	inline tellraw @a {"storage": "std:vm", "nbt": "s1.str"}
	mov	[r0], 0
	jmp	.LBB93_5
.LBB93_2:
	mov	r0, r1
add	r0, -2147483648
	mov	r2, -2147482625
	jl	r0, r2, .LBB93_4
	jmp	.LBB93_3
.LBB93_3:
	mov	r0, mcasm_static_e0fb6a589b73ab9938676f3dc01a3c8d
	mul	r0, 4
	add	r0, r1
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, r0
	rem	r2, 4
	div	r0, 4
	mov	r3, [r0]
	div	r2, 2
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	mov	r1, r3
	div	r1, r2
	rem	r1, 256
	mov	r4, 0
	sub	r4, r1
	mul	r4, r2
	add	r4, r3
	mov	[r0], r4
	inline data modify storage std:vm s1 set value {str: "", next: ""}
	mov	r1, 0
	inline tellraw @a {"storage": "std:vm", "nbt": "s1.str"}
.LBB93_4:
	mov	r0, r1
add	r0, 1
	mov	r2, mcasm_static_237e432c3d18ae5fdfed1eb62c230ffd
	mov	r3, mcasm_static_e0fb6a589b73ab9938676f3dc01a3c8d
	mul	r3, 4
	add	r3, r1
	mov	[r2], r0
	mov	r0, r3
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r1, r3
	rem	r1, 4
	div	r3, 4
	mov	r2, [r3]
	div	r1, 2
	mul	r1, 65535
add	r1, 1
	mul	r1, r0
	mov	r0, r2
	div	r0, r1
	rem	r0, 256
	mov	r4, rax
	sub	r4, r0
	mul	r4, r1
	add	r4, r2
	mov	[r3], r4
.LBB93_5:
	ret
// -- End function
// -- Begin function __stdout_linebuf_write
__stdout_linebuf_write:                 // @__stdout_linebuf_write
// %bb.0:
sub	rsp, 14
	mov	[rsp+13], x0
	mov	[rsp+12], x1
	mov	[rsp+11], x2
	mov	[rsp+10], x3
	mov	[rsp+9], x4
	mov	[rsp+8], x5
	mov	[rsp+7], x6
	mov	[rsp+6], x7
	mov	[rsp+5], x8
	mov	[rsp+4], x9
	mov	[rsp+3], x10
	mov	[rsp+2], x11
	mov	[rsp+1], x12
	mov	[rsp], x13
	jz	r1, .LBB94_42
	jmp	.LBB94_1
.LBB94_1:                               // %.preheader8.preheader
	mov	r2, -2147483644
	mov	r3, 10
	mov	r4, 168430090
	mov	r5, -2147483645
	mov	r6, mcasm_static_237e432c3d18ae5fdfed1eb62c230ffd
	mov	r7, mcasm_static_e0fb6a589b73ab9938676f3dc01a3c8d
	mul	r7, 4
	mov	t0, -2147482625
	mov	t1, -2147483632
	mov	t2, -2147483633
	mov	x0, 3
.LBB94_2:                               // %.preheader8
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB94_4 Depth 2
                                        //     Child Loop BB94_9 Depth 2
                                        //     Child Loop BB94_13 Depth 2
                                        //     Child Loop BB94_19 Depth 2
                                        //       Child Loop BB94_21 Depth 3
                                        //       Child Loop BB94_30 Depth 3
                                        //       Child Loop BB94_27 Depth 3
                                        //       Child Loop BB94_28 Depth 3
                                        //       Child Loop BB94_34 Depth 3
	mov	t3, r0
	rem	t3, 4
	mov	t4, r1
	mov	x1, r0
	jz	t3, .LBB94_7
	jmp	.LBB94_3
.LBB94_3:                               // %.preheader5.preheader
                                        //   in Loop: Header=BB94_2 Depth=1
	mov	t5, r0
add	t5, 1
	mov	x1, r0
	mov	t4, r1
.LBB94_4:                               // %.preheader5
                                        //   Parent Loop BB94_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	t3, 0
	jz	t4, .LBB94_15
	jmp	.LBB94_5
.LBB94_5:                               //   in Loop: Header=BB94_4 Depth=2
	mov	t3, x1
	rem	t3, 2
	mul	t3, 255
add	t3, 1
	mov	t6, x1
	rem	t6, 4
	div	t6, 2
	mov	t7, x1
	div	t7, 4
	mov	t7, [t7]
	mul	t6, 65535
add	t6, 1
	mul	t6, t3
	div	t7, t6
	rem	t7, 256
	mov	t3, x1
	je	t7, r3, .LBB94_15
	jmp	.LBB94_6
.LBB94_6:                               //   in Loop: Header=BB94_4 Depth=2
add	x1, 1
	mov	t3, t5
	rem	t3, 4
add	t5, 1
add	t4, -1
	jnz	t3, .LBB94_4
	jmp	.LBB94_7
.LBB94_7:                               // %.loopexit9.i
                                        //   in Loop: Header=BB94_2 Depth=1
	mov	t3, t4
add	t3, -2147483648
	jl	t3, r2, .LBB94_11
	jmp	.LBB94_8
.LBB94_8:                               // %.preheader.preheader
                                        //   in Loop: Header=BB94_2 Depth=1
	mov	x2, t4
.LBB94_9:                               // %.preheader
                                        //   Parent Loop BB94_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	t3, x1
	div	t3, 4
	mov	x3, [t3]
	mov	t4, x3
	mov	t5, r4
	call	__mcasm_and_85
	mov	x4, rax
	add	x4, x4
	sub	x3, x4
add	x3, 168430090
	mov	t3, x3
	rem	t3, 256
	mov	t4, x3
	div	t4, 256
	rem	t4, 256
	mov	t5, x3
	div	t5, 65536
	rem	t5, 256
	div	x3, 16777216
	rem	x3, 256
	mul	x3, t3
	mul	x3, t4
	mul	x3, t5
	jz	x3, .LBB94_12
	jmp	.LBB94_10
.LBB94_10:                              //   in Loop: Header=BB94_9 Depth=2
	mov	t4, x2
add	t4, -4
	mov	t3, x2
add	t3, 2147483644
add	x1, 4
	mov	x2, t4
	jg	t3, r5, .LBB94_9
	jmp	.LBB94_11
.LBB94_11:                              // %.loopexit6.i
                                        //   in Loop: Header=BB94_2 Depth=1
	mov	t3, 0
	mov	x2, t4
	jz	t4, .LBB94_15
	jmp	.LBB94_12
.LBB94_12:                              // %.loopexit5.i.preheader
                                        //   in Loop: Header=BB94_2 Depth=1
.LBB94_13:                              // %.loopexit5.i
                                        //   Parent Loop BB94_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	t3, x1
	rem	t3, 2
	mul	t3, 255
add	t3, 1
	mov	t4, x1
	rem	t4, 4
	div	t4, 2
	mov	t5, x1
	div	t5, 4
	mov	t5, [t5]
	mul	t4, 65535
add	t4, 1
	mul	t4, t3
	div	t5, t4
	rem	t5, 256
	mov	t3, x1
	je	t5, r3, .LBB94_15
	jmp	.LBB94_14
.LBB94_14:                              //   in Loop: Header=BB94_13 Depth=2
add	x2, -1
add	x1, 1
	mov	t3, 0
	jnz	x2, .LBB94_13
	jmp	.LBB94_15
.LBB94_15:                              // %memchr.exit
                                        //   in Loop: Header=BB94_2 Depth=1
	mov	t4, r1
	jz	t3, .LBB94_17
	jmp	.LBB94_16
.LBB94_16:                              //   in Loop: Header=BB94_2 Depth=1
	mov	t4, t3
	sub	t4, r0
.LBB94_17:                              //   in Loop: Header=BB94_2 Depth=1
	jz	t4, .LBB94_39
	jmp	.LBB94_18
.LBB94_18:                              //   in Loop: Header=BB94_2 Depth=1
	mov	rax, [r6]
.LBB94_19:                              //   Parent Loop BB94_2 Depth=1
                                        // =>  This Loop Header: Depth=2
                                        //       Child Loop BB94_21 Depth 3
                                        //       Child Loop BB94_30 Depth 3
                                        //       Child Loop BB94_27 Depth 3
                                        //       Child Loop BB94_28 Depth 3
                                        //       Child Loop BB94_34 Depth 3
	mov	t6, 1023
	sub	t6, rax
	mov	t7, t4
	sub	t7, t6
	mov	t5, -2147482625
	sub	t5, rax
	mov	x1, t4
add	x1, -2147483648
	inline execute store success score t5 vm_regs if score x1 vm_regs < t5 vm_regs
	mul	t5, t7
	add	t5, t6
	mov	t6, r7
	mov	x2, t5
add	x2, -2147483648
	add	t6, rax
	mov	x1, r0
	mov	t7, t5
	jl	x2, t1, .LBB94_32
	jmp	.LBB94_20
.LBB94_20:                              //   in Loop: Header=BB94_19 Depth=2
	mov	t7, t6
	rem	t7, 4
	mov	x1, 8
	sub	x1, t7
	mov	x3, 0
	mov	x4, 1
	mov	x6, r0
.LBB94_21:                              //   Parent Loop BB94_2 Depth=1
                                        //     Parent Loop BB94_19 Depth=2
                                        // =>    This Inner Loop Header: Depth=3
	mov	x2, x4
	mov	x5, t6
	mov	x7, r0
	add	x7, x3
	add	x5, x3
	mov	x8, x7
	rem	x8, 2
	mul	x8, 255
add	x8, 1
	mov	x9, x7
	rem	x9, 4
	div	x9, 2
	div	x7, 4
	mov	x7, [x7]
	mul	x9, 65535
add	x9, 1
	mul	x9, x8
	div	x7, x9
	rem	x7, 256
	mov	x8, x5
	rem	x8, 2
	mul	x8, 255
add	x8, 1
	mov	x9, x5
	rem	x9, 4
	div	x9, 2
	div	x5, 4
	mov	x10, [x5]
	mul	x9, 65535
add	x9, 1
	mul	x9, x8
	rem	x7, 256
	mov	x8, x10
	div	x8, x9
	rem	x8, 256
	sub	x7, x8
	mul	x7, x9
	add	x7, x10
	mov	[x5], x7
add	x3, 1
add	x6, 1
add	x4, 1
	jne	x1, x3, .LBB94_21
	jmp	.LBB94_22
.LBB94_22:                              //   in Loop: Header=BB94_19 Depth=2
	mov	x1, r0
	add	x1, x3
	add	t7, t5
	mov	x4, x1
	rem	x4, 4
add	t7, -8
	jnz	x4, .LBB94_29
	jmp	.LBB94_23
.LBB94_23:                              //   in Loop: Header=BB94_19 Depth=2
	mov	x2, t7
add	x2, -2147483648
	add	t6, x3
	jl	x2, t1, .LBB94_25
	jmp	.LBB94_24
.LBB94_24:                              // %.preheader.i.preheader
                                        //   in Loop: Header=BB94_19 Depth=2
	jmp	.LBB94_27
.LBB94_25:                              // %.preheader118
                                        //   in Loop: Header=BB94_19 Depth=2
	mov	x2, t7
	mov	x3, t6
	mov	x4, x1
	jmp	.LBB94_28
.LBB94_26:                              //   in Loop: Header=BB94_19 Depth=2
	jg	t7, x0, .LBB94_25
	jmp	.LBB94_32
.LBB94_27:                              // %.preheader.i
                                        //   Parent Loop BB94_2 Depth=1
                                        //     Parent Loop BB94_19 Depth=2
                                        // =>    This Inner Loop Header: Depth=3
	mov	x2, t7
	mov	x3, x1
	mov	x4, x1
	div	x4, 4
	mov	x4, [x4]
add	x3, 4
	mov	x5, t6
add	x5, 4
	mov	x6, t6
	div	x6, 4
	mov	[x6], x4
	mov	x4, x1
	div	x3, 4
	mov	x3, [x3]
add	x4, 8
	mov	x6, t6
add	x6, 8
	div	x5, 4
	mov	[x5], x3
	mov	x3, x1
	div	x4, 4
	mov	x4, [x4]
add	x3, 12
	mov	x5, t6
add	x5, 12
	div	x6, 4
	mov	[x6], x4
	div	x3, 4
	mov	x3, [x3]
add	x1, 16
add	t6, 16
	div	x5, 4
	mov	[x5], x3
add	x2, 2147483632
add	t7, -16
	jg	x2, t2, .LBB94_27
	jmp	.LBB94_26
.LBB94_28:                              //   Parent Loop BB94_2 Depth=1
                                        //     Parent Loop BB94_19 Depth=2
                                        // =>    This Inner Loop Header: Depth=3
add	x1, 4
	div	x4, 4
	mov	x4, [x4]
add	t6, 4
	div	x3, 4
add	t7, -4
	mov	x5, x2
add	x5, 2147483644
	mov	[x3], x4
	mov	x2, t7
	mov	x3, t6
	mov	x4, x1
	jg	x5, r5, .LBB94_28
	jmp	.LBB94_32
.LBB94_29:                              //   in Loop: Header=BB94_19 Depth=2
	mov	x5, 8
	sub	x5, x4
	rem	x6, 4
	mov	rax, r0
	sub	rax, x6
	add	x3, rax
	div	x3, 4
	mov	x6, [x3]
	mul	x4, 8
	mov	x3, rax
add	x3, 4
add	x5, -2147483648
.LBB94_30:                              //   Parent Loop BB94_2 Depth=1
                                        //     Parent Loop BB94_19 Depth=2
                                        // =>    This Inner Loop Header: Depth=3
	mov	x7, x3
	add	x7, x2
	div	x7, 4
	mov	x7, [x7]
	mov	x8, t7
	mov	x9, t6
	add	x9, x2
	mov	x10, x6
	div	x10, 1073741824
	div	x10, 2
	mov	x11, x7
	sub	x11, x10
	mov	x10, x4
	div	x10, 4
	rem	x10, 2
	mul	x10, 15
add	x10, 1
	mov	x12, x4
	div	x12, 2
	rem	x12, 2
	mul	x12, 3
add	x12, 1
	mul	x12, x10
	mov	x10, x4
	div	x10, 8
	rem	x10, 2
	mul	x10, 255
add	x10, 1
	mul	x10, x12
	mov	x12, x4
	div	x12, 16
	rem	x12, 2
	mul	x12, 65535
add	x12, 1
	mul	x12, x10
	mov	x10, -2147483648
	div	x10, x12
	mov	x13, x4
	rem	x13, 2
add	x13, 1
	div	x10, x13
	mul	x10, x11
	mul	x10, 2
	div	x6, x12
	div	x6, x13
	sub	x6, x10
	div	x9, 4
	mov	[x9], x6
add	t7, -4
add	x8, 2147483644
add	x2, 4
	mov	x6, x7
	jge	x8, x5, .LBB94_30
	jmp	.LBB94_31
.LBB94_31:                              //   in Loop: Header=BB94_19 Depth=2
	mov	x3, x1
	div	x3, 4
	mul	x3, 4
	sub	x1, x3
	add	x1, rax
	add	x1, x2
	add	t6, x2
	jmp	.LBB94_33
.LBB94_32:                              // %.loopexit8.i
                                        //   in Loop: Header=BB94_19 Depth=2
	jz	t7, .LBB94_36
	jmp	.LBB94_33
.LBB94_33:                              // %.preheader115
                                        //   in Loop: Header=BB94_19 Depth=2
	mov	rax, x1
	mov	x2, t6
.LBB94_34:                              //   Parent Loop BB94_2 Depth=1
                                        //     Parent Loop BB94_19 Depth=2
                                        // =>    This Inner Loop Header: Depth=3
add	t7, -1
add	rax, 1
	mov	x3, x1
	rem	x3, 2
	mul	x3, 255
add	x3, 1
	mov	x4, x1
	rem	x4, 4
	div	x4, 2
	div	x1, 4
	mov	x1, [x1]
	mul	x4, 65535
add	x4, 1
	mul	x4, x3
	div	x1, x4
	rem	x1, 256
add	x2, 1
	mov	x3, t6
	rem	x3, 2
	mul	x3, 255
add	x3, 1
	mov	x4, t6
	rem	x4, 4
	div	x4, 2
	div	t6, 4
	mov	x5, [t6]
	mul	x4, 65535
add	x4, 1
	mul	x4, x3
	rem	x1, 256
	mov	x3, x5
	div	x3, x4
	rem	x3, 256
	sub	x1, x3
	mul	x1, x4
	add	x1, x5
	mov	[t6], x1
	mov	t6, x2
	mov	x1, rax
	jnz	t7, .LBB94_34
	jmp	.LBB94_35
.LBB94_35:                              // %memcpy.exit.loopexit
                                        //   in Loop: Header=BB94_19 Depth=2
	mov	rax, [r6]
.LBB94_36:                              // %memcpy.exit
                                        //   in Loop: Header=BB94_19 Depth=2
	add	rax, t5
	mov	t6, rax
add	t6, -2147483648
	mov	[r6], rax
	jl	t6, t0, .LBB94_38
	jmp	.LBB94_37
.LBB94_37:                              //   in Loop: Header=BB94_19 Depth=2
	add	rax, r7
	mov	t6, rax
	rem	t6, 2
	mul	t6, 255
add	t6, 1
	mov	t7, rax
	rem	t7, 4
	div	rax, 4
	mov	x1, [rax]
	div	t7, 2
	mul	t7, 65535
add	t7, 1
	mul	t7, t6
	mov	t6, x1
	div	t6, t7
	rem	t6, 256
	mov	x2, 0
	sub	x2, t6
	mul	x2, t7
	add	x2, x1
	mov	[rax], x2
	inline data modify storage std:vm s1 set value {str: "", next: ""}
	inline tellraw @a {"storage": "std:vm", "nbt": "s1.str"}
	mov	[r6], 0
	mov	rax, 0
.LBB94_38:                              //   in Loop: Header=BB94_19 Depth=2
	add	r0, t5
	sub	t4, t5
	sub	r1, t5
	jnz	t4, .LBB94_19
	jmp	.LBB94_39
.LBB94_39:                              // %.loopexit
                                        //   in Loop: Header=BB94_2 Depth=1
	jz	t3, .LBB94_41
	jmp	.LBB94_40
.LBB94_40:                              //   in Loop: Header=BB94_2 Depth=1
	mov	t3, [r6]
	add	t3, r7
add	r0, 1
	mov	t4, t3
	rem	t4, 2
	mul	t4, 255
add	t4, 1
	mov	t5, t3
	rem	t5, 4
	div	t3, 4
	mov	t6, [t3]
	div	t5, 2
	mul	t5, 65535
add	t5, 1
	mul	t5, t4
	mov	t4, t6
	div	t4, t5
	rem	t4, 256
	mov	t7, 0
	sub	t7, t4
	mul	t7, t5
	add	t7, t6
	mov	[t3], t7
	inline data modify storage std:vm s1 set value {str: "", next: ""}
add	r1, -1
	inline tellraw @a {"storage": "std:vm", "nbt": "s1.str"}
	mov	[r6], 0
.LBB94_41:                              //   in Loop: Header=BB94_2 Depth=1
	jnz	r1, .LBB94_2
	jmp	.LBB94_42
.LBB94_42:                              // %.loopexit9
	mov	rax, 0
	mov	x13, [rsp]
	mov	x12, [rsp+1]
	mov	x11, [rsp+2]
	mov	x10, [rsp+3]
	mov	x9, [rsp+4]
	mov	x8, [rsp+5]
	mov	x7, [rsp+6]
	mov	x6, [rsp+7]
	mov	x5, [rsp+8]
	mov	x4, [rsp+9]
	mov	x3, [rsp+10]
	mov	x2, [rsp+11]
	mov	x1, [rsp+12]
	mov	x0, [rsp+13]
add	rsp, 14
	ret
// -- End function
// -- Begin function vprintf
vprintf:                                // @vprintf
// %bb.0:
sub	rsp, 133
	mov	[rsp+132], x0
	mov	[rsp+131], x1
	mov	[rsp+130], x2
	mov	[rsp+129], r1
	mov	r1, [rsp+129]
	mov	[rsp+128], r1
	mov	r3, [rsp+128]
	mov	r2, rsp
	mul	r2, 4
	mov	r1, 512
	mov	x0, r0
	mov	r0, r2
	mov	r2, x0
	call	vsnprintf
	mov	x1, rax
	mov	r0, 0
	mov	rax, -1
	jl	x1, r0, .LBB95_9
	jmp	.LBB95_1
.LBB95_1:
	mov	r0, 511
	jg	x1, r0, .LBB95_3
	jmp	.LBB95_2
.LBB95_2:                               // %.thread
	mov	r0, rsp
	mul	r0, 4
	mov	r1, x1
	call	__stdout_linebuf_write
	mov	rax, x1
	jmp	.LBB95_9
.LBB95_3:
add	x1, 1
	mov	r0, x1
	call	malloc
	mov	x2, rax
	jnz	x2, .LBB95_5
	jmp	.LBB95_4
.LBB95_4:
	mov	r0, mcasm_static_ae1ee433e898fbebe332713895a0ca5e
	mov	[r0], 12
	mov	rax, -1
	jmp	.LBB95_9
.LBB95_5:
	mov	r0, [rsp+129]
	mov	[rsp+128], r0
	mov	r3, [rsp+128]
	mov	r0, x2
	mov	r1, x1
	mov	r2, x0
	call	vsnprintf
	mov	r0, -1
	jg	rax, r0, .LBB95_7
	jmp	.LBB95_6
.LBB95_6:
	mov	r0, x2
	call	free
	mov	rax, -1
	jmp	.LBB95_9
.LBB95_7:
	mov	r0, x2
	mov	r1, rax
	mov	x0, rax
	call	__stdout_linebuf_write
	mov	rax, x0
	mov	r0, rsp
	mul	r0, 4
	je	x2, r0, .LBB95_9
	jmp	.LBB95_8
.LBB95_8:
	mov	r0, x2
	call	free
	mov	rax, x0
.LBB95_9:
	mov	x2, [rsp+130]
	mov	x1, [rsp+131]
	mov	x0, [rsp+132]
add	rsp, 133
	ret
// -- End function
// -- Begin function vsnprintf
vsnprintf:                              // @vsnprintf
// %bb.0:
sub	rsp, 146
	mov	[rsp+145], x0
	mov	[rsp+144], x1
	mov	[rsp+143], x2
	mov	[rsp+142], x3
	mov	[rsp+141], x4
	mov	[rsp+140], x5
	mov	[rsp+139], x6
	mov	[rsp+138], x7
	mov	[rsp+137], x8
	mov	[rsp+136], x9
	mov	[rsp+135], x10
	mov	[rsp+134], x11
	mov	[rsp+133], x12
	mov	[rsp+132], x13
	mov	[rsp+131], x14
	mov	[rsp+130], x15
	mov	[rsp+25], r3
	mov	[rsp+22], r0
	mov	[rsp+23], r1
	mov	[rsp+24], 0
	mov	r1, rsp
	mul	r1, 4
add	r1, 104
	rem	r1, 4
	mov	x0, r2
	mov	r0, r1
	rem	r0, 4
	add	r0, r0
	mov	[rsp+20], r1
	sub	r1, r0
	mov	x9, rsp
	mul	x9, 4
add	x9, 106
add	r1, 4
	mov	[rsp+13], r1
	mov	r0, rsp
	mul	r0, 4
add	r0, 105
	mov	[rsp+16], r0
	mov	x13, rsp
	mul	x13, 4
add	x13, 425
	mov	x14, rsp
	mul	x14, 4
add	x14, 359
	mov	r0, rsp
	mul	r0, 4
add	r0, 423
	mov	[rsp+9], r0
	mov	x15, 37
	mov	x3, 42
	mov	x4, 32
	mov	x5, 35
	mov	t1, 46
	mov	x6, -2147483638
	mov	r0, mcasm_static_4f50d417a2235afe2f73dae90f4d277f
	mul	r0, 4
	mov	[rsp+18], r0
	mov	r0, mcasm_static_5f339c1c547c65826c99b86c51aa66cc
	mul	r0, 4
	mov	r1, mcasm_static_c9fc1c90045f3677bbcb41e788f1be6d
	mul	r1, 4
	mov	[rsp+7], r0
	sub	r1, r0
	mov	[rsp+6], r1
	mov	r0, mcasm_static_a2e9d3ee7c5bfc30424be8b780b9f6c5
	mul	r0, 4
	mov	r1, mcasm_static_7027c027df22c4272771e72cb0834ecb
	mul	r1, 4
	mov	[rsp+15], r0
	sub	r1, r0
	mov	[rsp+14], r1
	mov	r0, mcasm_static_adf5165c6cc7f6256c6c2031663a1e3c
	mul	r0, 4
	mov	[rsp+8], r0
	mov	r0, mcasm_static_5ba6b95bc6c49106d0ddab21811f428e
	mul	r0, 4
	mov	[rsp+10], r0
	mov	x10, 1
	mov	t2, 43
	mov	t4, 41
	mov	t6, 45
	mov	[rsp+19], x13
	mov	[rsp+11], x14
.LBB96_1:                               // =>This Loop Header: Depth=1
                                        //     Child Loop BB96_44 Depth 2
                                        //       Child Loop BB96_40 Depth 3
                                        //         Child Loop BB96_36 Depth 4
                                        //           Child Loop BB96_16 Depth 5
                                        //             Child Loop BB96_24 Depth 6
                                        //             Child Loop BB96_8 Depth 6
                                        //     Child Loop BB96_58 Depth 2
                                        //     Child Loop BB96_64 Depth 2
                                        //     Child Loop BB96_449 Depth 2
                                        //     Child Loop BB96_451 Depth 2
                                        //     Child Loop BB96_453 Depth 2
                                        //     Child Loop BB96_462 Depth 2
                                        //     Child Loop BB96_471 Depth 2
                                        //     Child Loop BB96_481 Depth 2
                                        //     Child Loop BB96_180 Depth 2
                                        //     Child Loop BB96_164 Depth 2
                                        //     Child Loop BB96_505 Depth 2
                                        //     Child Loop BB96_518 Depth 2
                                        //     Child Loop BB96_211 Depth 2
                                        //     Child Loop BB96_215 Depth 2
                                        //     Child Loop BB96_223 Depth 2
                                        //     Child Loop BB96_225 Depth 2
                                        //     Child Loop BB96_230 Depth 2
                                        //     Child Loop BB96_204 Depth 2
                                        //     Child Loop BB96_206 Depth 2
                                        //     Child Loop BB96_208 Depth 2
                                        //     Child Loop BB96_314 Depth 2
                                        //     Child Loop BB96_317 Depth 2
                                        //     Child Loop BB96_320 Depth 2
                                        //     Child Loop BB96_326 Depth 2
                                        //     Child Loop BB96_329 Depth 2
                                        //     Child Loop BB96_332 Depth 2
                                        //     Child Loop BB96_338 Depth 2
                                        //     Child Loop BB96_340 Depth 2
                                        //     Child Loop BB96_342 Depth 2
                                        //     Child Loop BB96_352 Depth 2
                                        //     Child Loop BB96_355 Depth 2
                                        //     Child Loop BB96_358 Depth 2
                                        //     Child Loop BB96_368 Depth 2
                                        //     Child Loop BB96_370 Depth 2
                                        //     Child Loop BB96_372 Depth 2
                                        //     Child Loop BB96_377 Depth 2
                                        //     Child Loop BB96_380 Depth 2
                                        //     Child Loop BB96_387 Depth 2
                                        //     Child Loop BB96_394 Depth 2
                                        //     Child Loop BB96_396 Depth 2
                                        //     Child Loop BB96_398 Depth 2
                                        //     Child Loop BB96_303 Depth 2
                                        //     Child Loop BB96_305 Depth 2
                                        //     Child Loop BB96_307 Depth 2
                                        //     Child Loop BB96_255 Depth 2
                                        //     Child Loop BB96_257 Depth 2
                                        //     Child Loop BB96_258 Depth 2
                                        //     Child Loop BB96_264 Depth 2
                                        //     Child Loop BB96_268 Depth 2
                                        //     Child Loop BB96_274 Depth 2
                                        //     Child Loop BB96_280 Depth 2
                                        //     Child Loop BB96_283 Depth 2
                                        //     Child Loop BB96_289 Depth 2
                                        //     Child Loop BB96_243 Depth 2
                                        //     Child Loop BB96_245 Depth 2
                                        //     Child Loop BB96_247 Depth 2
                                        //     Child Loop BB96_406 Depth 2
                                        //     Child Loop BB96_421 Depth 2
                                        //     Child Loop BB96_430 Depth 2
                                        //     Child Loop BB96_440 Depth 2
	mov	r1, x0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, x0
	rem	r2, 4
	div	r2, 2
	mov	r0, x0
	div	r0, 4
	mov	r0, [r0]
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	div	r0, r2
	rem	r0, 256
	je	r0, x15, .LBB96_3
	jmp	.LBB96_2
.LBB96_2:                               //   in Loop: Header=BB96_1 Depth=1
	jz	r0, .LBB96_529
	jmp	.LBB96_4
.LBB96_3:                               // %.preheader165.preheader
                                        //   in Loop: Header=BB96_1 Depth=1
	mov	x7, 0
	mov	r1, 32
	mov	r2, x0
	mov	x2, 0
	mov	r0, 0
	mov	r4, 0
	mov	x1, 0
	jmp	.LBB96_44
.LBB96_4:                               //   in Loop: Header=BB96_1 Depth=1
	mov	r2, [rsp+24]
	mov	r3, [rsp+23]
	mov	r1, r2
add	r1, 1
	jz	r3, .LBB96_7
	jmp	.LBB96_5
.LBB96_5:                               //   in Loop: Header=BB96_1 Depth=1
add	r3, -2147483648
	mov	r4, r1
add	r4, -2147483648
	jge	r4, r3, .LBB96_7
	jmp	.LBB96_6
.LBB96_6:                               //   in Loop: Header=BB96_1 Depth=1
	mov	r1, [rsp+22]
	add	r1, r2
	mov	r2, r1
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r1
	rem	r3, 4
	div	r3, 2
	div	r1, 4
	mov	r4, [r1]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	rem	r0, 256
	mov	r2, r4
	div	r2, r3
	rem	r2, 256
	sub	r0, r2
	mul	r0, r3
	add	r0, r4
	mov	[r1], r0
	mov	r1, [rsp+24]
add	r1, 1
.LBB96_7:                               //   in Loop: Header=BB96_1 Depth=1
add	x0, 1
	mov	[rsp+24], r1
	jmp	.LBB96_1
.LBB96_8:                               // %.preheader
                                        //   Parent Loop BB96_1 Depth=1
                                        //     Parent Loop BB96_44 Depth=2
                                        //       Parent Loop BB96_40 Depth=3
                                        //         Parent Loop BB96_36 Depth=4
                                        //           Parent Loop BB96_16 Depth=5
                                        // =>          This Inner Loop Header: Depth=6
add	r2, 1
	mov	r3, r2
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r6, r2
	rem	r6, 4
	div	r6, 2
	mov	r5, r2
	div	r5, 4
	mov	r5, [r5]
	mul	r6, 65535
add	r6, 1
	mul	r6, r3
	div	r5, r6
	rem	r5, 256
	je	r5, t6, .LBB96_8
	jmp	.LBB96_9
.LBB96_9:                               // %.preheader
                                        //   in Loop: Header=BB96_16 Depth=5
	jg	r5, t4, .LBB96_12
	jmp	.LBB96_10
.LBB96_10:                              // %.preheader
                                        //   in Loop: Header=BB96_36 Depth=4
	je	r5, x4, .LBB96_33
	jmp	.LBB96_11
.LBB96_11:                              // %.preheader
                                        //   in Loop: Header=BB96_40 Depth=3
	je	r5, x5, .LBB96_37
	jmp	.LBB96_53
.LBB96_12:                              // %.preheader
                                        //   in Loop: Header=BB96_16 Depth=5
	je	r5, x3, .LBB96_45
	jmp	.LBB96_13
.LBB96_13:                              // %.preheader
                                        //   in Loop: Header=BB96_16 Depth=5
	mov	r3, 48
	je	r5, r3, .LBB96_41
	jmp	.LBB96_14
.LBB96_14:                              // %.preheader
                                        //   in Loop: Header=BB96_16 Depth=5
	jne	r5, t2, .LBB96_53
	jmp	.LBB96_15
.LBB96_15:                              // %.loopexit99.outer.loopexit
                                        //   in Loop: Header=BB96_16 Depth=5
	mov	r4, 1
	mov	x1, 1
.LBB96_16:                              // %.loopexit99.outer
                                        //   Parent Loop BB96_1 Depth=1
                                        //     Parent Loop BB96_44 Depth=2
                                        //       Parent Loop BB96_40 Depth=3
                                        //         Parent Loop BB96_36 Depth=4
                                        // =>        This Loop Header: Depth=5
                                        //             Child Loop BB96_24 Depth 6
                                        //             Child Loop BB96_8 Depth 6
	mov	r3, r2
add	r3, 1
	mov	r6, r3
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r3
	rem	r7, 4
	div	r7, 2
	mov	r5, r3
	div	r5, 4
	mov	r5, [r5]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	div	r5, r7
	rem	r5, 256
	jg	r5, x3, .LBB96_20
	jmp	.LBB96_17
.LBB96_17:                              // %.loopexit99.outer
                                        //   in Loop: Header=BB96_36 Depth=4
	je	r5, x4, .LBB96_35
	jmp	.LBB96_18
.LBB96_18:                              // %.loopexit99.outer
                                        //   in Loop: Header=BB96_40 Depth=3
	je	r5, x5, .LBB96_39
	jmp	.LBB96_19
.LBB96_19:                              // %.loopexit99.outer
                                        //   in Loop: Header=BB96_1 Depth=1
	je	r5, x3, .LBB96_47
	jmp	.LBB96_55
.LBB96_20:                              // %.loopexit99.outer
                                        //   in Loop: Header=BB96_16 Depth=5
	je	r5, t2, .LBB96_23
	jmp	.LBB96_21
.LBB96_21:                              // %.loopexit99.outer
                                        //   in Loop: Header=BB96_16 Depth=5
	je	r5, t6, .LBB96_32
	jmp	.LBB96_22
.LBB96_22:                              // %.loopexit99.outer
                                        //   in Loop: Header=BB96_44 Depth=2
	mov	r2, 48
	je	r5, r2, .LBB96_43
	jmp	.LBB96_55
.LBB96_23:                              // %.loopexit99.preheader
                                        //   in Loop: Header=BB96_16 Depth=5
.LBB96_24:                              // %.loopexit99
                                        //   Parent Loop BB96_1 Depth=1
                                        //     Parent Loop BB96_44 Depth=2
                                        //       Parent Loop BB96_40 Depth=3
                                        //         Parent Loop BB96_36 Depth=4
                                        //           Parent Loop BB96_16 Depth=5
                                        // =>          This Inner Loop Header: Depth=6
add	r3, 1
	mov	r2, r3
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r4, r3
	rem	r4, 4
	div	r4, 2
	mov	r5, r3
	div	r5, 4
	mov	r5, [r5]
	mul	r4, 65535
add	r4, 1
	mul	r4, r2
	div	r5, r4
	rem	r5, 256
	je	r5, t2, .LBB96_24
	jmp	.LBB96_25
.LBB96_25:                              // %.loopexit99
                                        //   in Loop: Header=BB96_16 Depth=5
	jg	r5, t4, .LBB96_28
	jmp	.LBB96_26
.LBB96_26:                              // %.loopexit99
                                        //   in Loop: Header=BB96_36 Depth=4
	je	r5, x4, .LBB96_34
	jmp	.LBB96_27
.LBB96_27:                              // %.loopexit99
                                        //   in Loop: Header=BB96_40 Depth=3
	je	r5, x5, .LBB96_38
	jmp	.LBB96_54
.LBB96_28:                              // %.loopexit99
                                        //   in Loop: Header=BB96_16 Depth=5
	je	r5, x3, .LBB96_46
	jmp	.LBB96_29
.LBB96_29:                              // %.loopexit99
                                        //   in Loop: Header=BB96_16 Depth=5
	mov	r2, 48
	je	r5, r2, .LBB96_42
	jmp	.LBB96_30
.LBB96_30:                              // %.loopexit99
                                        //   in Loop: Header=BB96_16 Depth=5
	jne	r5, t6, .LBB96_54
	jmp	.LBB96_31
.LBB96_31:                              // %.preheader.preheader.loopexit
                                        //   in Loop: Header=BB96_16 Depth=5
	mov	r4, 1
.LBB96_32:                              // %.preheader.preheader
                                        //   in Loop: Header=BB96_16 Depth=5
	mov	r2, r3
	jmp	.LBB96_8
.LBB96_33:                              // %.loopexit100.backedge.loopexit
                                        //   in Loop: Header=BB96_36 Depth=4
	mov	r0, 1
	mov	x1, 1
	jmp	.LBB96_36
.LBB96_34:                              // %.loopexit100.backedge.loopexit2
                                        //   in Loop: Header=BB96_36 Depth=4
	mov	r0, 1
	mov	r2, r3
	mov	r4, 1
	jmp	.LBB96_36
.LBB96_35:                              // %.loopexit100.backedge.loopexit7
                                        //   in Loop: Header=BB96_36 Depth=4
	mov	r0, 1
	mov	r2, r3
.LBB96_36:                              // %.loopexit100
                                        //   Parent Loop BB96_1 Depth=1
                                        //     Parent Loop BB96_44 Depth=2
                                        //       Parent Loop BB96_40 Depth=3
                                        // =>      This Loop Header: Depth=4
                                        //           Child Loop BB96_16 Depth 5
                                        //             Child Loop BB96_24 Depth 6
                                        //             Child Loop BB96_8 Depth 6
	jmp	.LBB96_16
.LBB96_37:                              // %.loopexit101.backedge.loopexit
                                        //   in Loop: Header=BB96_40 Depth=3
	mov	x2, 1
	mov	x1, 1
	jmp	.LBB96_40
.LBB96_38:                              // %.loopexit101.backedge.loopexit3
                                        //   in Loop: Header=BB96_40 Depth=3
	mov	x2, 1
	mov	r2, r3
	mov	r4, 1
	jmp	.LBB96_40
.LBB96_39:                              // %.loopexit101.backedge.loopexit8
                                        //   in Loop: Header=BB96_40 Depth=3
	mov	x2, 1
	mov	r2, r3
.LBB96_40:                              // %.loopexit101
                                        //   Parent Loop BB96_1 Depth=1
                                        //     Parent Loop BB96_44 Depth=2
                                        // =>    This Loop Header: Depth=3
                                        //         Child Loop BB96_36 Depth 4
                                        //           Child Loop BB96_16 Depth 5
                                        //             Child Loop BB96_24 Depth 6
                                        //             Child Loop BB96_8 Depth 6
	jmp	.LBB96_36
.LBB96_41:                              // %.preheader165.backedge.loopexit
                                        //   in Loop: Header=BB96_44 Depth=2
	mov	x7, 1
	mov	r1, r5
	mov	x1, 1
	jmp	.LBB96_44
.LBB96_42:                              // %.preheader165.backedge.loopexit4
                                        //   in Loop: Header=BB96_44 Depth=2
	mov	x7, 1
	mov	r2, r3
	mov	r1, r5
	mov	r4, 1
	jmp	.LBB96_44
.LBB96_43:                              // %.preheader165.backedge.loopexit9
                                        //   in Loop: Header=BB96_44 Depth=2
	mov	x7, 1
	mov	r2, r3
	mov	r1, r5
.LBB96_44:                              // %.preheader165
                                        //   Parent Loop BB96_1 Depth=1
                                        // =>  This Loop Header: Depth=2
                                        //       Child Loop BB96_40 Depth 3
                                        //         Child Loop BB96_36 Depth 4
                                        //           Child Loop BB96_16 Depth 5
                                        //             Child Loop BB96_24 Depth 6
                                        //             Child Loop BB96_8 Depth 6
	jmp	.LBB96_40
.LBB96_45:                              // %.loopexit103.loopexit
                                        //   in Loop: Header=BB96_1 Depth=1
add	r2, -1
	mov	x1, 1
	jmp	.LBB96_48
.LBB96_46:                              // %.loopexit103.loopexit5
                                        //   in Loop: Header=BB96_1 Depth=1
add	r3, -1
	mov	r4, 1
	mov	r2, r3
	jmp	.LBB96_48
.LBB96_47:                              // %.loopexit103.loopexit10
                                        //   in Loop: Header=BB96_1 Depth=1
.LBB96_48:                              // %.loopexit103
                                        //   in Loop: Header=BB96_1 Depth=1
	mov	r3, [rsp+25]
	mov	r5, r3
add	r5, 4
	mov	[rsp+25], r5
	div	r3, 4
	mov	r5, [r3]
	mov	x11, r5
	mov	r3, -1
	jg	r5, r3, .LBB96_50
	jmp	.LBB96_49
.LBB96_49:                              //   in Loop: Header=BB96_1 Depth=1
	mov	x11, 0
	sub	x11, r5
.LBB96_50:                              //   in Loop: Header=BB96_1 Depth=1
	mov	r3, 1
	mov	r6, 0
	jl	r5, r6, .LBB96_52
	jmp	.LBB96_51
.LBB96_51:                              //   in Loop: Header=BB96_1 Depth=1
	mov	r3, x1
.LBB96_52:                              //   in Loop: Header=BB96_1 Depth=1
add	r2, 2
	mov	r6, r2
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r2
	rem	r7, 4
	div	r7, 2
	mov	r5, r2
	div	r5, 4
	mov	r5, [r5]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	div	r5, r7
	rem	r5, 256
	mov	x1, r3
	jmp	.LBB96_59
.LBB96_53:                              // %.loopexit.loopexit
                                        //   in Loop: Header=BB96_1 Depth=1
	mov	x1, 1
	jmp	.LBB96_56
.LBB96_54:                              // %.loopexit.loopexit1
                                        //   in Loop: Header=BB96_1 Depth=1
	mov	r4, 1
	mov	r2, r3
	jmp	.LBB96_56
.LBB96_55:                              // %.loopexit.loopexit6
                                        //   in Loop: Header=BB96_1 Depth=1
	mov	r2, r3
.LBB96_56:                              // %.loopexit
                                        //   in Loop: Header=BB96_1 Depth=1
	mov	r3, r5
add	r3, -48
	rem	r3, 256
add	r3, -2147483648
	mov	x11, 0
	mov	r6, -2147483639
	jg	r3, r6, .LBB96_59
	jmp	.LBB96_57
.LBB96_57:                              // %.preheader163.preheader
                                        //   in Loop: Header=BB96_1 Depth=1
.LBB96_58:                              // %.preheader163
                                        //   Parent Loop BB96_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mul	x11, 10
add	r5, -48
	rem	r5, 256
add	r2, 1
	add	x11, r5
	mov	r3, r2
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r6, r2
	rem	r6, 4
	div	r6, 2
	mov	r5, r2
	div	r5, 4
	mov	r5, [r5]
	mul	r6, 65535
add	r6, 1
	mul	r6, r3
	div	r5, r6
	rem	r5, 256
	mov	r3, r5
add	r3, -48
	rem	r3, 256
add	r3, -2147483648
	jl	r3, x6, .LBB96_58
	jmp	.LBB96_59
.LBB96_59:                              // %.loopexit164
                                        //   in Loop: Header=BB96_1 Depth=1
	mov	r6, r5
	rem	r6, 256
	mov	r3, -1
	jne	r6, t1, .LBB96_65
	jmp	.LBB96_60
.LBB96_60:                              //   in Loop: Header=BB96_1 Depth=1
	mov	r6, r2
add	r6, 1
	mov	r3, r6
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r7, r6
	rem	r7, 4
	div	r7, 2
	mov	r5, r6
	div	r5, 4
	mov	r5, [r5]
	mul	r7, 65535
add	r7, 1
	mul	r7, r3
	div	r5, r7
	rem	r5, 256
	jne	r5, x3, .LBB96_62
	jmp	.LBB96_61
.LBB96_61:                              //   in Loop: Header=BB96_1 Depth=1
	mov	r3, [rsp+25]
	mov	r5, r3
add	r5, 4
	mov	[rsp+25], r5
	div	r3, 4
	mov	r3, [r3]
add	r2, 2
	inline execute store success score r5 vm_regs unless score r3 vm_regs matches ..-1
add	r3, 1
	mul	r3, r5
	mov	r6, r2
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r2
	rem	r7, 4
	div	r7, 2
	mul	r7, 65535
	mov	r5, r2
	div	r5, 4
	mov	r5, [r5]
add	r7, 1
	mul	r7, r6
add	r3, -1
	div	r5, r7
	rem	r5, 256
	jmp	.LBB96_65
.LBB96_62:                              //   in Loop: Header=BB96_1 Depth=1
	mov	r7, r5
add	r7, -48
	rem	r7, 256
add	r7, -2147483648
	mov	r3, 0
	mov	r2, r6
	mov	t0, -2147483639
	jg	r7, t0, .LBB96_65
	jmp	.LBB96_63
.LBB96_63:                              // %.preheader161.preheader
                                        //   in Loop: Header=BB96_1 Depth=1
	mov	r2, r6
.LBB96_64:                              // %.preheader161
                                        //   Parent Loop BB96_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mul	r3, 10
add	r5, -48
	rem	r5, 256
add	r2, 1
	add	r3, r5
	mov	r6, r2
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r2
	rem	r7, 4
	div	r7, 2
	mov	r5, r2
	div	r5, 4
	mov	r5, [r5]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	div	r5, r7
	rem	r5, 256
	mov	r6, r5
add	r6, -48
	rem	r6, 256
add	r6, -2147483648
	jl	r6, x6, .LBB96_64
	jmp	.LBB96_65
.LBB96_65:                              // %.loopexit162
                                        //   in Loop: Header=BB96_1 Depth=1
	rem	r5, 256
	mov	r6, 0
	mov	r7, 107
	jg	r5, r7, .LBB96_68
	jmp	.LBB96_66
.LBB96_66:                              // %.loopexit162
                                        //   in Loop: Header=BB96_1 Depth=1
	mov	r7, 76
	je	r5, r7, .LBB96_75
	jmp	.LBB96_67
.LBB96_67:                              // %.loopexit162
                                        //   in Loop: Header=BB96_1 Depth=1
	mov	r7, 104
	je	r5, r7, .LBB96_71
	jmp	.LBB96_78
.LBB96_68:                              // %.loopexit162
                                        //   in Loop: Header=BB96_1 Depth=1
	mov	r7, 108
	je	r5, r7, .LBB96_73
	jmp	.LBB96_69
.LBB96_69:                              // %.loopexit162
                                        //   in Loop: Header=BB96_1 Depth=1
	mov	r7, 116
	je	r5, r7, .LBB96_77
	jmp	.LBB96_70
.LBB96_70:                              // %.loopexit162
                                        //   in Loop: Header=BB96_1 Depth=1
	mov	r7, 122
	je	r5, r7, .LBB96_76
	jmp	.LBB96_78
.LBB96_71:                              //   in Loop: Header=BB96_1 Depth=1
	mov	x0, r2
add	x0, 1
	mov	r5, x0
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, x0
	rem	r6, 4
	div	r6, 2
	mov	r7, x0
	div	r7, 4
	mov	x8, [r7]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	x8, r6
	rem	x8, 256
	mov	r6, 2
	mov	r5, 104
	jne	x8, r5, .LBB96_79
	jmp	.LBB96_72
.LBB96_72:                              //   in Loop: Header=BB96_1 Depth=1
add	r2, 2
	mov	r6, 1
	jmp	.LBB96_78
.LBB96_73:                              //   in Loop: Header=BB96_1 Depth=1
	mov	x0, r2
add	x0, 1
	mov	r5, x0
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, x0
	rem	r6, 4
	div	r6, 2
	mov	r7, x0
	div	r7, 4
	mov	x8, [r7]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	x8, r6
	rem	x8, 256
	mov	r6, 3
	mov	r5, 108
	jne	x8, r5, .LBB96_79
	jmp	.LBB96_74
.LBB96_74:                              //   in Loop: Header=BB96_1 Depth=1
add	r2, 2
	mov	r6, 4
	jmp	.LBB96_78
.LBB96_75:                              //   in Loop: Header=BB96_1 Depth=1
add	r2, 1
	mov	r6, 5
	jmp	.LBB96_78
.LBB96_76:                              //   in Loop: Header=BB96_1 Depth=1
add	r2, 1
	mov	r6, 6
	jmp	.LBB96_78
.LBB96_77:                              //   in Loop: Header=BB96_1 Depth=1
add	r2, 1
	mov	r6, 7
.LBB96_78:                              //   in Loop: Header=BB96_1 Depth=1
	mov	r5, r2
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r7, r2
	rem	r7, 4
	div	r7, 2
	mov	t0, r2
	div	t0, 4
	mov	x8, [t0]
	mul	r7, 65535
add	r7, 1
	mul	r7, r5
	div	x8, r7
	rem	x8, 256
	mov	x0, r2
.LBB96_79:                              //   in Loop: Header=BB96_1 Depth=1
	mov	r5, x8
	rem	r5, 256
	jz	r5, .LBB96_529
	jmp	.LBB96_80
.LBB96_80:                              //   in Loop: Header=BB96_1 Depth=1
add	x0, 1
	mov	r2, 100
	jg	r5, r2, .LBB96_87
	jmp	.LBB96_81
.LBB96_81:                              //   in Loop: Header=BB96_1 Depth=1
	mov	r2, 87
	jg	r5, r2, .LBB96_84
	jmp	.LBB96_82
.LBB96_82:                              //   in Loop: Header=BB96_1 Depth=1
	mov	r2, r5
add	r2, 2147483579
	mov	r6, -2147483645
	jl	r2, r6, .LBB96_184
	jmp	.LBB96_83
.LBB96_83:                              //   in Loop: Header=BB96_1 Depth=1
	je	r5, x15, .LBB96_500
	jmp	.LBB96_522
.LBB96_84:                              //   in Loop: Header=BB96_1 Depth=1
	mov	r1, 88
	je	r5, r1, .LBB96_129
	jmp	.LBB96_85
.LBB96_85:                              //   in Loop: Header=BB96_1 Depth=1
	mov	r1, 99
	je	r5, r1, .LBB96_159
	jmp	.LBB96_86
.LBB96_86:                              //   in Loop: Header=BB96_1 Depth=1
	mov	r1, 100
	je	r5, r1, .LBB96_97
	jmp	.LBB96_522
.LBB96_87:                              //   in Loop: Header=BB96_1 Depth=1
	mov	r1, 110
	jg	r5, r1, .LBB96_91
	jmp	.LBB96_88
.LBB96_88:                              //   in Loop: Header=BB96_1 Depth=1
	mov	r1, r5
add	r1, 2147483547
	mov	r2, -2147483645
	jl	r1, r2, .LBB96_184
	jmp	.LBB96_89
.LBB96_89:                              //   in Loop: Header=BB96_1 Depth=1
	mov	r1, 105
	je	r5, r1, .LBB96_97
	jmp	.LBB96_90
.LBB96_90:                              //   in Loop: Header=BB96_1 Depth=1
	mov	r0, 110
	je	r5, r0, .LBB96_486
	jmp	.LBB96_522
.LBB96_91:                              //   in Loop: Header=BB96_1 Depth=1
	mov	r0, 114
	jg	r5, r0, .LBB96_94
	jmp	.LBB96_92
.LBB96_92:                              //   in Loop: Header=BB96_1 Depth=1
	mov	r0, 111
	je	r5, r0, .LBB96_144
	jmp	.LBB96_93
.LBB96_93:                              //   in Loop: Header=BB96_1 Depth=1
	mov	r0, 112
	je	r5, r0, .LBB96_485
	jmp	.LBB96_522
.LBB96_94:                              //   in Loop: Header=BB96_1 Depth=1
	mov	r0, 115
	je	r5, r0, .LBB96_445
	jmp	.LBB96_95
.LBB96_95:                              //   in Loop: Header=BB96_1 Depth=1
	mov	r0, 117
	je	r5, r0, .LBB96_114
	jmp	.LBB96_96
.LBB96_96:                              //   in Loop: Header=BB96_1 Depth=1
	mov	r0, 120
	je	r5, r0, .LBB96_129
	jmp	.LBB96_522
.LBB96_97:                              //   in Loop: Header=BB96_1 Depth=1
	mov	r1, 3
	jg	r6, r1, .LBB96_101
	jmp	.LBB96_98
.LBB96_98:                              //   in Loop: Header=BB96_1 Depth=1
	je	r6, x10, .LBB96_104
	jmp	.LBB96_99
.LBB96_99:                              //   in Loop: Header=BB96_1 Depth=1
	mov	r1, 2
	je	r6, r1, .LBB96_105
	jmp	.LBB96_100
.LBB96_100:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r1, 3
	je	r6, r1, .LBB96_106
	jmp	.LBB96_110
.LBB96_101:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r1, 4
	je	r6, r1, .LBB96_107
	jmp	.LBB96_102
.LBB96_102:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r1, 6
	je	r6, r1, .LBB96_108
	jmp	.LBB96_103
.LBB96_103:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r1, 7
	je	r6, r1, .LBB96_109
	jmp	.LBB96_110
.LBB96_104:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r1, [rsp+25]
	mov	r2, r1
add	r2, 4
	mov	[rsp+25], r2
	div	r1, 4
	mov	r1, [r1]
	rem	r1, 256
	mov	r2, r1
	div	r2, 128
	rem	r2, 2
	mul	r2, 128
	add	r2, r2
	sub	r1, r2
	mov	r2, r1
	div	r2, 1073741824
	div	r2, 2
	jmp	.LBB96_111
.LBB96_105:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r1, [rsp+25]
	mov	r2, r1
add	r2, 4
	mov	[rsp+25], r2
	div	r1, 4
	mov	r1, [r1]
	rem	r1, 65536
	mov	r2, r1
	div	r2, 32768
	rem	r2, 2
	mul	r2, 32768
	add	r2, r2
	sub	r1, r2
	mov	r2, r1
	div	r2, 1073741824
	div	r2, 2
	jmp	.LBB96_111
.LBB96_106:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r1, [rsp+25]
	mov	r2, r1
add	r2, 4
	mov	[rsp+25], r2
	div	r1, 4
	mov	r1, [r1]
	mov	r2, r1
	div	r2, 1073741824
	div	r2, 2
	jmp	.LBB96_111
.LBB96_107:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r1, [rsp+25]
	mov	r2, r1
add	r2, 4
	mov	[rsp+25], r2
	mov	r2, [rsp+25]
	div	r1, 4
	mov	r1, [r1]
	mov	r5, r2
add	r5, 4
	mov	[rsp+25], r5
	div	r2, 4
	mov	r2, [r2]
	jmp	.LBB96_111
.LBB96_108:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r1, [rsp+25]
	mov	r2, r1
add	r2, 4
	mov	[rsp+25], r2
	div	r1, 4
	mov	r1, [r1]
	mov	r2, r1
	div	r2, 1073741824
	div	r2, 2
	jmp	.LBB96_111
.LBB96_109:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r1, [rsp+25]
	mov	r2, r1
add	r2, 4
	mov	[rsp+25], r2
	div	r1, 4
	mov	r1, [r1]
	mov	r2, r1
	div	r2, 1073741824
	div	r2, 2
	jmp	.LBB96_111
.LBB96_110:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r1, [rsp+25]
	mov	r2, r1
add	r2, 4
	mov	[rsp+25], r2
	div	r1, 4
	mov	r1, [r1]
	mov	r2, r1
	div	r2, 1073741824
	div	r2, 2
.LBB96_111:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r5, -1
	jg	r2, r5, .LBB96_113
	jmp	.LBB96_112
.LBB96_112:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r7, 0
	sub	r7, r1
	inline execute store success score r1 vm_regs unless score r1 vm_regs matches 0
	add	r2, r1
	mov	t0, 0
	sub	t0, r2
	mov	r1, rsp
	mul	r1, 4
	mov	r2, r1
	div	r2, 4
	mov	[r2], r4
	mov	r2, r1
add	r2, 4
	div	r2, 4
	mov	[r2], r0
	mov	r0, r1
add	r0, 8
	div	r0, 4
	mov	[r0], x7
	mov	r0, r1
add	r0, 12
	div	r0, 4
	mov	[r0], x11
add	r1, 16
	div	r1, 4
	mov	[r1], r3
	mov	r0, rsp
	mul	r0, 4
add	r0, 88
	mov	r3, 1
	mov	r4, 10
	mov	r5, 0
	mov	r6, 0
	mov	r1, r7
	mov	r2, t0
	mov	r7, x1
	call	format_integer
	mov	t1, 46
	mov	t2, 43
	mov	t4, 41
	mov	t6, 45
	jmp	.LBB96_1
.LBB96_113:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r5, rsp
	mul	r5, 4
	mov	r6, r5
	div	r6, 4
	mov	[r6], r4
	mov	r4, r5
add	r4, 4
	div	r4, 4
	mov	[r4], r0
	mov	r0, r5
add	r0, 8
	div	r0, 4
	mov	[r0], x7
	mov	r0, r5
add	r0, 12
	div	r0, 4
	mov	[r0], x11
add	r5, 16
	div	r5, 4
	mov	[r5], r3
	mov	r0, rsp
	mul	r0, 4
add	r0, 88
	mov	r3, 0
	mov	r4, 10
	mov	r5, 0
	mov	r6, 0
	mov	r7, x1
	call	format_integer
	mov	t1, 46
	mov	t2, 43
	mov	t4, 41
	mov	t6, 45
	jmp	.LBB96_1
.LBB96_114:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r0, 3
	jg	r6, r0, .LBB96_118
	jmp	.LBB96_115
.LBB96_115:                             //   in Loop: Header=BB96_1 Depth=1
	je	r6, x10, .LBB96_121
	jmp	.LBB96_116
.LBB96_116:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r0, 2
	je	r6, r0, .LBB96_122
	jmp	.LBB96_117
.LBB96_117:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r0, 3
	je	r6, r0, .LBB96_123
	jmp	.LBB96_127
.LBB96_118:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r0, 4
	je	r6, r0, .LBB96_124
	jmp	.LBB96_119
.LBB96_119:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r0, 6
	je	r6, r0, .LBB96_125
	jmp	.LBB96_120
.LBB96_120:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r0, 7
	je	r6, r0, .LBB96_126
	jmp	.LBB96_127
.LBB96_121:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r0, [rsp+25]
	mov	r1, r0
add	r1, 4
	mov	[rsp+25], r1
	div	r0, 4
	mov	r1, [r0]
	rem	r1, 256
	mov	r2, 0
	jmp	.LBB96_128
.LBB96_122:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r0, [rsp+25]
	mov	r1, r0
add	r1, 4
	mov	[rsp+25], r1
	div	r0, 4
	mov	r1, [r0]
	rem	r1, 65536
	mov	r2, 0
	jmp	.LBB96_128
.LBB96_123:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r0, [rsp+25]
	mov	r1, r0
add	r1, 4
	mov	[rsp+25], r1
	div	r0, 4
	mov	r1, [r0]
	mov	r2, 0
	jmp	.LBB96_128
.LBB96_124:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r0, [rsp+25]
	mov	r1, r0
add	r1, 4
	mov	[rsp+25], r1
	mov	r2, [rsp+25]
	div	r0, 4
	mov	r1, [r0]
	mov	r0, r2
add	r0, 4
	mov	[rsp+25], r0
	div	r2, 4
	mov	r2, [r2]
	jmp	.LBB96_128
.LBB96_125:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r0, [rsp+25]
	mov	r1, r0
add	r1, 4
	mov	[rsp+25], r1
	div	r0, 4
	mov	r1, [r0]
	mov	r2, 0
	jmp	.LBB96_128
.LBB96_126:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r0, [rsp+25]
	mov	r1, r0
add	r1, 4
	mov	[rsp+25], r1
	div	r0, 4
	mov	r1, [r0]
	mov	r2, r1
	div	r2, 1073741824
	div	r2, 2
	jmp	.LBB96_128
.LBB96_127:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r0, [rsp+25]
	mov	r1, r0
add	r1, 4
	mov	[rsp+25], r1
	div	r0, 4
	mov	r1, [r0]
	mov	r2, 0
.LBB96_128:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r0, rsp
	mul	r0, 4
	mov	r4, r0
add	r4, 8
	div	r4, 4
	mov	[r4], x7
	mov	r4, r0
add	r4, 12
	div	r4, 4
	mov	[r4], x11
	mov	r4, r0
add	r4, 16
	div	r4, 4
	mov	[r4], r3
	mov	r3, r0
	div	r3, 4
	mov	[r3], 0
add	r0, 4
	div	r0, 4
	mov	[r0], 0
	mov	r0, rsp
	mul	r0, 4
add	r0, 88
	mov	r3, 0
	mov	r4, 10
	mov	r5, 0
	mov	r6, 0
	mov	r7, x1
	call	format_integer
	mov	t1, 46
	mov	t2, 43
	mov	t4, 41
	mov	t6, 45
	jmp	.LBB96_1
.LBB96_129:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r0, 3
	jg	r6, r0, .LBB96_133
	jmp	.LBB96_130
.LBB96_130:                             //   in Loop: Header=BB96_1 Depth=1
	je	r6, x10, .LBB96_136
	jmp	.LBB96_131
.LBB96_131:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r0, 2
	je	r6, r0, .LBB96_137
	jmp	.LBB96_132
.LBB96_132:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r0, 3
	je	r6, r0, .LBB96_138
	jmp	.LBB96_142
.LBB96_133:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r0, 4
	je	r6, r0, .LBB96_139
	jmp	.LBB96_134
.LBB96_134:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r0, 6
	je	r6, r0, .LBB96_140
	jmp	.LBB96_135
.LBB96_135:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r0, 7
	je	r6, r0, .LBB96_141
	jmp	.LBB96_142
.LBB96_136:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r0, [rsp+25]
	mov	r1, r0
add	r1, 4
	mov	[rsp+25], r1
	div	r0, 4
	mov	r1, [r0]
	rem	r1, 256
	mov	r2, 0
	jmp	.LBB96_143
.LBB96_137:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r0, [rsp+25]
	mov	r1, r0
add	r1, 4
	mov	[rsp+25], r1
	div	r0, 4
	mov	r1, [r0]
	rem	r1, 65536
	mov	r2, 0
	jmp	.LBB96_143
.LBB96_138:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r0, [rsp+25]
	mov	r1, r0
add	r1, 4
	mov	[rsp+25], r1
	div	r0, 4
	mov	r1, [r0]
	mov	r2, 0
	jmp	.LBB96_143
.LBB96_139:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r0, [rsp+25]
	mov	r1, r0
add	r1, 4
	mov	[rsp+25], r1
	mov	r2, [rsp+25]
	div	r0, 4
	mov	r1, [r0]
	mov	r0, r2
add	r0, 4
	mov	[rsp+25], r0
	div	r2, 4
	mov	r2, [r2]
	jmp	.LBB96_143
.LBB96_140:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r0, [rsp+25]
	mov	r1, r0
add	r1, 4
	mov	[rsp+25], r1
	div	r0, 4
	mov	r1, [r0]
	mov	r2, 0
	jmp	.LBB96_143
.LBB96_141:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r0, [rsp+25]
	mov	r1, r0
add	r1, 4
	mov	[rsp+25], r1
	div	r0, 4
	mov	r1, [r0]
	mov	r2, r1
	div	r2, 1073741824
	div	r2, 2
	jmp	.LBB96_143
.LBB96_142:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r0, [rsp+25]
	mov	r1, r0
add	r1, 4
	mov	[rsp+25], r1
	div	r0, 4
	mov	r1, [r0]
	mov	r2, 0
.LBB96_143:                             //   in Loop: Header=BB96_1 Depth=1
	inline execute store success score r5 vm_regs if score r5 vm_regs matches 88
	mov	r0, rsp
	mul	r0, 4
	mov	r4, r0
add	r4, 8
	div	r4, 4
	mov	[r4], x7
	mov	r4, r0
add	r4, 12
	div	r4, 4
	mov	[r4], x11
	mov	r4, r0
add	r4, 16
	div	r4, 4
	mov	[r4], r3
	mov	r3, r0
	div	r3, 4
	mov	[r3], 0
add	r0, 4
	div	r0, 4
	mov	[r0], 0
	mov	r0, rsp
	mul	r0, 4
add	r0, 88
	mov	r3, 0
	mov	r4, 16
	mov	r6, x2
	mov	r7, x1
	call	format_integer
	mov	t1, 46
	mov	t2, 43
	mov	t4, 41
	mov	t6, 45
	jmp	.LBB96_1
.LBB96_144:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r0, 3
	jg	r6, r0, .LBB96_148
	jmp	.LBB96_145
.LBB96_145:                             //   in Loop: Header=BB96_1 Depth=1
	je	r6, x10, .LBB96_151
	jmp	.LBB96_146
.LBB96_146:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r0, 2
	je	r6, r0, .LBB96_152
	jmp	.LBB96_147
.LBB96_147:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r0, 3
	je	r6, r0, .LBB96_153
	jmp	.LBB96_157
.LBB96_148:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r0, 4
	je	r6, r0, .LBB96_154
	jmp	.LBB96_149
.LBB96_149:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r0, 6
	je	r6, r0, .LBB96_155
	jmp	.LBB96_150
.LBB96_150:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r0, 7
	je	r6, r0, .LBB96_156
	jmp	.LBB96_157
.LBB96_151:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r0, [rsp+25]
	mov	r1, r0
add	r1, 4
	mov	[rsp+25], r1
	div	r0, 4
	mov	r1, [r0]
	rem	r1, 256
	mov	r2, 0
	jmp	.LBB96_158
.LBB96_152:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r0, [rsp+25]
	mov	r1, r0
add	r1, 4
	mov	[rsp+25], r1
	div	r0, 4
	mov	r1, [r0]
	rem	r1, 65536
	mov	r2, 0
	jmp	.LBB96_158
.LBB96_153:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r0, [rsp+25]
	mov	r1, r0
add	r1, 4
	mov	[rsp+25], r1
	div	r0, 4
	mov	r1, [r0]
	mov	r2, 0
	jmp	.LBB96_158
.LBB96_154:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r0, [rsp+25]
	mov	r1, r0
add	r1, 4
	mov	[rsp+25], r1
	mov	r2, [rsp+25]
	div	r0, 4
	mov	r1, [r0]
	mov	r0, r2
add	r0, 4
	mov	[rsp+25], r0
	div	r2, 4
	mov	r2, [r2]
	jmp	.LBB96_158
.LBB96_155:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r0, [rsp+25]
	mov	r1, r0
add	r1, 4
	mov	[rsp+25], r1
	div	r0, 4
	mov	r1, [r0]
	mov	r2, 0
	jmp	.LBB96_158
.LBB96_156:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r0, [rsp+25]
	mov	r1, r0
add	r1, 4
	mov	[rsp+25], r1
	div	r0, 4
	mov	r1, [r0]
	mov	r2, r1
	div	r2, 1073741824
	div	r2, 2
	jmp	.LBB96_158
.LBB96_157:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r0, [rsp+25]
	mov	r1, r0
add	r1, 4
	mov	[rsp+25], r1
	div	r0, 4
	mov	r1, [r0]
	mov	r2, 0
.LBB96_158:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r0, rsp
	mul	r0, 4
	mov	r4, r0
add	r4, 8
	div	r4, 4
	mov	[r4], x7
	mov	r4, r0
add	r4, 12
	div	r4, 4
	mov	[r4], x11
	mov	r4, r0
add	r4, 16
	div	r4, 4
	mov	[r4], r3
	mov	r3, r0
	div	r3, 4
	mov	[r3], 0
add	r0, 4
	div	r0, 4
	mov	[r0], 0
	mov	r0, rsp
	mul	r0, 4
add	r0, 88
	mov	r3, 0
	mov	r4, 8
	mov	r5, 0
	mov	r6, x2
	mov	r7, x1
	call	format_integer
	mov	t1, 46
	mov	t2, 43
	mov	t4, 41
	mov	t6, 45
	jmp	.LBB96_1
.LBB96_159:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r0, [rsp+25]
	mov	r1, r0
add	r1, 4
	mov	[rsp+25], r1
	div	r0, 4
	mov	r1, [r0]
	inline execute store success score r0 vm_regs unless score x11 vm_regs matches ..1
add	x11, -1
	jnz	x1, .LBB96_172
	jmp	.LBB96_160
.LBB96_160:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r3, [rsp+23]
	mov	r2, [rsp+24]
	mul	r0, x11
	jz	r0, .LBB96_168
	jmp	.LBB96_161
.LBB96_161:                             //   in Loop: Header=BB96_1 Depth=1
	jz	r3, .LBB96_163
	jmp	.LBB96_162
.LBB96_162:                             // %.preheader113.preheader
                                        //   in Loop: Header=BB96_1 Depth=1
add	r0, 1
	mov	r4, r2
	jmp	.LBB96_164
.LBB96_163:                             //   in Loop: Header=BB96_1 Depth=1
	add	r2, r0
	jmp	.LBB96_171
.LBB96_164:                             // %.preheader113
                                        //   Parent Loop BB96_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
add	r2, 1
	jz	r3, .LBB96_167
	jmp	.LBB96_165
.LBB96_165:                             // %.preheader113
                                        //   in Loop: Header=BB96_164 Depth=2
	mov	r5, r3
add	r5, -2147483648
	mov	r6, r2
add	r6, -2147483648
	jge	r6, r5, .LBB96_167
	jmp	.LBB96_166
.LBB96_166:                             //   in Loop: Header=BB96_164 Depth=2
	mov	r2, [rsp+22]
	add	r2, r4
	mov	r3, r2
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r2
	rem	r4, 4
	div	r2, 4
	mov	r5, [r2]
	div	r4, 2
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	mov	r3, r5
	div	r3, r4
	rem	r3, 256
	mov	r6, 32
	sub	r6, r3
	mul	r6, r4
	add	r6, r5
	mov	[r2], r6
	mov	r2, [rsp+24]
	mov	r3, [rsp+23]
add	r2, 1
.LBB96_167:                             //   in Loop: Header=BB96_164 Depth=2
add	r0, -1
	mov	[rsp+24], r2
	mov	r4, r2
	jg	r0, x10, .LBB96_164
	jmp	.LBB96_168
.LBB96_168:                             // %.loopexit114
                                        //   in Loop: Header=BB96_1 Depth=1
	jz	r3, .LBB96_171
	jmp	.LBB96_169
.LBB96_169:                             // %.loopexit114
                                        //   in Loop: Header=BB96_1 Depth=1
	mov	r0, r2
add	r0, 1
add	r3, -2147483648
add	r0, -2147483648
	jge	r0, r3, .LBB96_171
	jmp	.LBB96_170
.LBB96_170:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r0, [rsp+22]
	add	r0, r2
	mov	r2, r0
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r0
	rem	r3, 4
	div	r3, 2
	div	r0, 4
	mov	r4, [r0]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	rem	r1, 256
	mov	r2, r4
	div	r2, r3
	rem	r2, 256
	sub	r1, r2
	mul	r1, r3
	add	r1, r4
	mov	[r0], r1
	mov	r2, [rsp+24]
.LBB96_171:                             //   in Loop: Header=BB96_1 Depth=1
add	r2, 1
	mov	[rsp+24], r2
	jmp	.LBB96_1
.LBB96_172:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r3, [rsp+24]
	mov	r4, [rsp+23]
	mov	r2, r3
add	r2, 1
	jz	r4, .LBB96_175
	jmp	.LBB96_173
.LBB96_173:                             //   in Loop: Header=BB96_1 Depth=1
add	r4, -2147483648
	mov	r5, r2
add	r5, -2147483648
	jge	r5, r4, .LBB96_175
	jmp	.LBB96_174
.LBB96_174:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r2, [rsp+22]
	add	r2, r3
	mov	r3, r2
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r2
	rem	r4, 4
	div	r4, 2
	div	r2, 4
	mov	r5, [r2]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	rem	r1, 256
	mov	r3, r5
	div	r3, r4
	rem	r3, 256
	sub	r1, r3
	mul	r1, r4
	add	r1, r5
	mov	[r2], r1
	mov	r3, [rsp+24]
	mov	r2, r3
add	r2, 1
.LBB96_175:                             //   in Loop: Header=BB96_1 Depth=1
	mul	r0, x11
	mov	[rsp+24], r2
	jz	r0, .LBB96_1
	jmp	.LBB96_176
.LBB96_176:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r4, [rsp+23]
	jz	r4, .LBB96_178
	jmp	.LBB96_177
.LBB96_177:                             // %.preheader115.preheader
                                        //   in Loop: Header=BB96_1 Depth=1
	mov	r1, r2
	jmp	.LBB96_180
.LBB96_178:                             //   in Loop: Header=BB96_1 Depth=1
add	r0, 1
	add	r3, r0
	mov	[rsp+24], r3
	jmp	.LBB96_1
.LBB96_179:                             //   in Loop: Header=BB96_180 Depth=2
	mov	r4, [rsp+23]
add	r0, -1
	mov	r2, r1
.LBB96_180:                             // %.preheader115
                                        //   Parent Loop BB96_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
add	r1, 1
	jz	r4, .LBB96_183
	jmp	.LBB96_181
.LBB96_181:                             // %.preheader115
                                        //   in Loop: Header=BB96_180 Depth=2
add	r4, -2147483648
	mov	r3, r1
add	r3, -2147483648
	jge	r3, r4, .LBB96_183
	jmp	.LBB96_182
.LBB96_182:                             //   in Loop: Header=BB96_180 Depth=2
	mov	r1, [rsp+22]
	add	r1, r2
	mov	r2, r1
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r1
	rem	r3, 4
	div	r1, 4
	mov	r4, [r1]
	div	r3, 2
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	mov	r2, r4
	div	r2, r3
	rem	r2, 256
	mov	r5, 32
	sub	r5, r2
	mul	r5, r3
	add	r5, r4
	mov	[r1], r5
	mov	r1, [rsp+24]
add	r1, 1
.LBB96_183:                             //   in Loop: Header=BB96_180 Depth=2
	mov	[rsp+24], r1
	jg	r0, x10, .LBB96_179
	jmp	.LBB96_1
.LBB96_184:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r1, [rsp+25]
	mov	r2, r1
add	r2, 4
	mov	[rsp+25], r2
	mov	r2, [rsp+25]
	div	r1, 4
	mov	x4, [r1]
	mov	r1, r2
add	r1, 4
	mov	[rsp+25], r1
	mov	r1, r5
	div	r1, 128
	rem	r1, 2
	mul	r1, 128
	add	r1, r1
	mov	r6, r5
	sub	r6, r1
	mov	r1, r5
add	r1, 32
	mov	r7, 91
	jl	r6, r7, .LBB96_186
	jmp	.LBB96_185
.LBB96_185:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r1, r5
.LBB96_186:                             //   in Loop: Header=BB96_1 Depth=1
	div	r2, 4
	mov	x5, [r2]
	mov	r2, -1
	jg	x5, r2, .LBB96_188
	jmp	.LBB96_187
.LBB96_187:                             //   in Loop: Header=BB96_1 Depth=1
add	x5, -2147483648
	mov	r2, 45
	mov	t7, 0
	mov	x12, -1
	jmp	.LBB96_191
.LBB96_188:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r2, 43
	mov	t7, 0
	mov	x12, -1
	jnz	r4, .LBB96_191
	jmp	.LBB96_189
.LBB96_189:                             //   in Loop: Header=BB96_1 Depth=1
	mov	x12, 0
	mov	t7, 1
	mov	r2, 0
	jz	r0, .LBB96_191
	jmp	.LBB96_190
.LBB96_190:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r2, 32
	mov	t7, 0
	mov	x12, -1
.LBB96_191:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r0, 101
	mov	[rsp+21], r2
	je	r1, r0, .LBB96_233
	jmp	.LBB96_192
.LBB96_192:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r0, 103
	je	r1, r0, .LBB96_293
	jmp	.LBB96_193
.LBB96_193:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r0, 0
	mov	r2, [rsp+18]
	mov	r4, 102
	jne	r1, r4, .LBB96_400
	jmp	.LBB96_194
.LBB96_194:                             //   in Loop: Header=BB96_1 Depth=1
	mov	[rsp+17], x12
	mov	x12, t7
	mov	x13, 6
	jl	r3, r0, .LBB96_196
	jmp	.LBB96_195
.LBB96_195:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r0, r3
add	r0, -9
add	r3, -2147483648
	inline execute store success score x13 vm_regs unless score r3 vm_regs matches -2147483639..
	mul	x13, r0
add	x13, 9
.LBB96_196:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r0, x4
	mov	r1, x5
	mov	r2, x4
	mov	r3, x5
	call	__unorddf2
	jz	rax, .LBB96_198
	jmp	.LBB96_197
.LBB96_197:                             //   in Loop: Header=BB96_1 Depth=1
	rem	x8, 256
add	x8, -2147483648
	inline execute store success score r0 vm_regs unless score x8 vm_regs matches -2147483557..
	mov	r1, [rsp+6]
	mul	r0, r1
	mov	r1, [rsp+7]
	add	r0, r1
	jmp	.LBB96_200
.LBB96_198:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r2, -1
	mov	r3, 2146435071
	mov	r0, x4
	mov	r1, x5
	call	__gtdf2
	jl	rax, x10, .LBB96_210
	jmp	.LBB96_199
.LBB96_199:                             //   in Loop: Header=BB96_1 Depth=1
	rem	x8, 256
add	x8, -2147483648
	inline execute store success score r0 vm_regs unless score x8 vm_regs matches -2147483557..
	mov	r1, [rsp+14]
	mul	r0, r1
	mov	r1, [rsp+15]
	add	r0, r1
.LBB96_200:                             // %memcpy.exit
                                        //   in Loop: Header=BB96_1 Depth=1
	mov	r3, r0
add	r3, 1
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r4, r0
	rem	r4, 4
	div	r4, 2
	mov	r2, r0
	div	r2, 4
	mov	r2, [r2]
	mul	r4, 65535
add	r4, 1
	mul	r4, r1
	div	r2, r4
	mov	r1, rsp
	mul	r1, 4
add	r1, 104
	rem	r2, 256
	mov	r4, r1
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r1
	rem	r5, 4
	div	r5, 2
	mov	r6, r1
	div	r6, 4
	mov	r7, [r6]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	rem	r2, 256
	mov	r4, r7
	div	r4, r5
	rem	r4, 256
	mov	t0, r2
	sub	t0, r4
	mul	t0, r5
	add	t0, r7
	mov	[r6], t0
	mov	r4, r0
add	r4, 2
	mov	r5, r3
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r3
	rem	r6, 4
	div	r6, 2
	div	r3, 4
	mov	r3, [r3]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r3, r6
	mov	r5, rsp
	mul	r5, 4
add	r5, 105
	rem	r3, 256
	mov	r6, r5
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r5
	rem	r7, 4
	div	r7, 2
	div	r5, 4
	mov	t0, [r5]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	rem	r3, 256
	mov	r6, t0
	div	r6, r7
	rem	r6, 256
	sub	r3, r6
	mul	r3, r7
	add	r3, t0
	mov	[r5], r3
add	r0, 3
	mov	r3, r4
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r5, r4
	rem	r5, 4
	div	r5, 2
	div	r4, 4
	mov	r4, [r4]
	mul	r5, 65535
add	r5, 1
	mul	r5, r3
	div	r4, r5
	mov	r3, rsp
	mul	r3, 4
add	r3, 106
	rem	r4, 256
	mov	r5, r3
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r3
	rem	r6, 4
	div	r6, 2
	div	r3, 4
	mov	r7, [r3]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	rem	r4, 256
	mov	r5, r7
	div	r5, r6
	rem	r5, 256
	sub	r4, r5
	mul	r4, r6
	add	r4, r7
	mov	[r3], r4
	mov	r3, r0
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r0
	rem	r4, 4
	div	r4, 2
	div	r0, 4
	mov	r0, [r0]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	div	r0, r4
	mov	r3, rsp
	mul	r3, 4
add	r3, 107
	rem	r0, 256
	mov	r4, r3
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r3
	rem	r5, 4
	div	r5, 2
	div	r3, 4
	mov	r6, [r3]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	rem	r0, 256
	mov	r4, r6
	div	r4, r5
	rem	r4, 256
	sub	r0, r4
	mul	r0, r5
	add	r0, r6
	mov	[r3], r0
	mov	x13, [rsp+19]
	mov	t1, 46
	mov	t2, 43
	mov	t4, 41
	mov	t6, 45
	mov	t7, x12
	mov	r0, [rsp+20]
	mov	x12, [rsp+17]
	jz	r0, .LBB96_205
	jmp	.LBB96_201
.LBB96_201:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r0, rsp
	mul	r0, 4
add	r0, 104
	jz	r2, .LBB96_209
	jmp	.LBB96_202
.LBB96_202:                             // %.preheader1.i.preheader
                                        //   in Loop: Header=BB96_1 Depth=1
	mov	r0, rsp
	mul	r0, 4
add	r0, 104
	mov	r1, [rsp+16]
	jmp	.LBB96_204
.LBB96_203:                             //   in Loop: Header=BB96_204 Depth=2
	mov	r2, r1
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r1
	rem	r3, 4
	div	r3, 2
	mov	r4, r1
	div	r4, 4
	mov	r4, [r4]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	div	r4, r3
	rem	r4, 256
add	r1, 1
	jz	r4, .LBB96_209
	jmp	.LBB96_204
.LBB96_204:                             // %.preheader1.i
                                        //   Parent Loop BB96_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
add	r0, 1
	mov	r2, r0
	rem	r2, 4
	jnz	r2, .LBB96_203
	jmp	.LBB96_205
.LBB96_205:                             // %.loopexit.i.preheader
                                        //   in Loop: Header=BB96_1 Depth=1
	mov	r2, r1
add	r2, -4
add	r1, -1
.LBB96_206:                             // %.loopexit.i
                                        //   Parent Loop BB96_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
add	r2, 4
	mov	r0, r2
	div	r0, 4
	mov	r3, [r0]
	mov	r0, r1
	mov	r4, r3
	rem	r4, 256
	mov	r5, r3
	div	r5, 256
	rem	r5, 256
	mov	r6, r3
	div	r6, 65536
	rem	r6, 256
	div	r3, 16777216
	rem	r3, 256
	mul	r3, r4
	mul	r3, r5
	mul	r3, r6
add	r1, 4
	jnz	r3, .LBB96_206
	jmp	.LBB96_207
.LBB96_207:                             // %.preheader.i.preheader
                                        //   in Loop: Header=BB96_1 Depth=1
	mov	r1, 0
.LBB96_208:                             // %.preheader.i
                                        //   Parent Loop BB96_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r3, r2
	add	r3, r1
	mov	r4, r3
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r3
	rem	r5, 4
	div	r5, 2
	div	r3, 4
	mov	r3, [r3]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	r3, r5
	rem	r3, 256
add	r0, 1
add	r1, 1
	jnz	r3, .LBB96_208
	jmp	.LBB96_209
.LBB96_209:                             // %strlen.exit
                                        //   in Loop: Header=BB96_1 Depth=1
	mov	r1, rsp
	mul	r1, 4
add	r1, 104
	sub	r0, r1
	jmp	.LBB96_232
.LBB96_210:                             //   in Loop: Header=BB96_1 Depth=1
	mov	x15, x14
	mov	x14, x9
	mov	r0, x4
	mov	r1, x5
	call	__fixdfsi
	mov	x3, rax
	mov	r0, x3
	call	__floatsidf
	mov	r3, t0
	mov	r0, x4
	mov	r1, x5
	mov	r2, rax
	call	__ltdf2
	inline execute store success score r0 vm_regs unless score rax vm_regs matches 0..
	sub	x3, r0
	mov	r0, x3
	call	__floatsidf
	mov	r3, t0
	mov	r0, x4
	mov	r1, x5
	mov	r2, rax
	call	__subdf3
	mov	x4, rax
	mov	x5, t0
	mov	r2, 0
	mov	r3, 0
	mov	x8, 0
	mov	r0, x4
	mov	r1, x5
	call	__ltdf2
	inline execute store success score r2 vm_regs unless score rax vm_regs matches 0..
	mov	r1, 0
	sub	r1, x5
	mul	r1, r2
	add	r1, x5
	mov	r0, 0
	sub	r0, x4
	mul	r0, r2
	add	r0, x4
	mov	x9, x13
add	x9, 1
.LBB96_211:                             //   Parent Loop BB96_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r2, 0
	mov	r3, 1076101120
	call	__muldf3
	mov	x4, rax
	mov	x5, t0
	mov	r0, x4
	mov	r1, x5
	call	__fixdfsi
	inline execute store success score r0 vm_regs unless score rax vm_regs matches 9..
add	rax, -9
	mul	rax, r0
	mov	r0, rax
add	r0, 9
add	rax, 57
	mov	r1, rsp
	mul	r1, 4
add	r1, 360
	add	r1, x8
	rem	rax, 256
	mov	r2, r1
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r1
	rem	r3, 4
	div	r1, 4
	mov	r4, [r1]
	div	r3, 2
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	mov	r2, r4
	div	r2, r3
	rem	r2, 256
	sub	rax, r2
	mul	rax, r3
	add	rax, r4
	mov	[r1], rax
	call	__floatsidf
	mov	r3, t0
	mov	r0, x4
	mov	r1, x5
	mov	r2, rax
	call	__subdf3
	mov	r2, 0
	mov	r3, 0
	mov	x4, rax
	mov	x5, t0
	mov	r0, x4
	mov	r1, x5
	call	__ltdf2
	inline execute store success score r2 vm_regs unless score rax vm_regs matches 0..
	mov	r1, 0
	sub	r1, x5
	mul	r1, r2
	add	r1, x5
	mov	r0, 0
	sub	r0, x4
	mul	r0, r2
add	x8, 1
	add	r0, x4
	jne	x9, x8, .LBB96_211
	jmp	.LBB96_212
.LBB96_212:                             //   in Loop: Header=BB96_1 Depth=1
	jz	x13, .LBB96_219
	jmp	.LBB96_213
.LBB96_213:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r0, rsp
	mul	r0, 4
add	r0, 360
	add	r0, x13
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, r0
	rem	r2, 4
	div	r2, 2
	div	r0, 4
	mov	r0, [r0]
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	div	r0, r2
	rem	r0, 256
	mul	r0, 16777216
	div	r0, 16777216
	mov	x9, x14
	mov	x14, x15
	mov	x15, 37
	mov	t4, [rsp+8]
	mov	r1, 53
	mov	r6, 57
	mov	t6, 45
	mov	t7, x12
	mov	x12, [rsp+17]
	jl	r0, r1, .LBB96_220
	jmp	.LBB96_214
.LBB96_214:                             // %.preheader128.preheader
                                        //   in Loop: Header=BB96_1 Depth=1
	mov	r1, x13
.LBB96_215:                             // %.preheader128
                                        //   Parent Loop BB96_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r0, x14
	add	r0, r1
	mov	r4, r0
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r2, r0
	rem	r2, 4
	div	r2, 2
	div	r0, 4
	mov	r3, [r0]
	mul	r2, 65535
add	r2, 1
	mul	r2, r4
	div	r3, r2
	rem	r3, 256
	jne	r3, r6, .LBB96_217
	jmp	.LBB96_216
.LBB96_216:                             //   in Loop: Header=BB96_215 Depth=2
	mov	r3, [r0]
add	r1, -1
	mov	r4, r3
	div	r4, r2
	rem	r4, 256
	mov	r5, 48
	sub	r5, r4
	mul	r5, r2
	add	r5, r3
	mov	r2, r1
add	r2, 1
	mov	[r0], r5
	jg	r2, x10, .LBB96_215
	jmp	.LBB96_218
.LBB96_217:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r1, [r0]
add	r3, 1
	rem	r3, 256
	mov	r4, r1
	div	r4, r2
	rem	r4, 256
	sub	r3, r4
	mul	r3, r2
	add	r3, r1
	mov	[r0], r3
	jmp	.LBB96_220
.LBB96_218:                             //   in Loop: Header=BB96_1 Depth=1
add	x3, 1
	jmp	.LBB96_220
.LBB96_219:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r0, rsp
	mul	r0, 4
add	r0, 360
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, r0
	rem	r2, 4
	div	r2, 2
	div	r0, 4
	mov	r0, [r0]
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	div	r0, r2
	rem	r0, 256
	mul	r0, 16777216
	div	r0, 16777216
	inline execute store success score r0 vm_regs unless score r0 vm_regs matches ..52
	add	x3, r0
	mov	x9, x14
	mov	x14, x15
	mov	x15, 37
	mov	t4, [rsp+8]
	mov	t6, 45
	mov	t7, x12
	mov	x12, [rsp+17]
.LBB96_220:                             //   in Loop: Header=BB96_1 Depth=1
	jz	x3, .LBB96_222
	jmp	.LBB96_221
.LBB96_221:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r2, 0
	mov	r3, 0
	mov	r0, 0
	mov	r1, r3
	jmp	.LBB96_223
.LBB96_222:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r0, rsp
	mul	r0, 4
add	r0, 424
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, r0
	rem	r2, 4
	div	r0, 4
	mov	r3, [r0]
	div	r2, 2
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	mov	r1, r3
	div	r1, r2
	rem	r1, 256
	mov	r4, 48
	sub	r4, r1
	mul	r4, r2
	add	r4, r3
	mov	[r0], r4
	mov	r0, 1
	jmp	.LBB96_224
.LBB96_223:                             //   Parent Loop BB96_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	div	r1, 2
	mov	r5, r1
	div	r5, 1073741824
	mov	r6, x3
	div	r6, 2
	mul	r5, -2147483648
	mov	r4, r6
	div	r4, 1073741824
	mul	r4, -2147483648
	sub	r6, r4
	mov	r4, r3
	mul	r4, -2147483648
	add	r4, r6
	sub	r1, r5
	mov	r7, r4
	add	r7, r1
	mov	r6, r7
add	r6, -2147483648
	mov	r5, r4
add	r5, -2147483648
	inline execute store success score r6 vm_regs if score r6 vm_regs < r5 vm_regs
	add	r6, r7
	mov	r7, r6
	div	r7, 2
	mov	t0, r7
	div	t0, 1073741824
	mul	t0, -2147483648
	sub	r7, t0
	div	r7, 5
	mul	r7, 10
	sub	r6, r7
	mov	r7, r6
add	r7, -2147483648
	inline execute store success score r7 vm_regs if score r7 vm_regs matches -2147483643..
	mul	r7, 5
	sub	r6, r7
	sub	r4, r6
	mov	r7, r4
	div	r7, 65536
	rem	r7, 65536
	inline execute store success score t0 vm_regs unless score r3 vm_regs matches ..0
	mov	t1, r7
	mov	t2, r4
	rem	t2, 65536
	mul	t1, 52429
	mov	t3, t2
	mul	t3, 52429
	div	t3, 65536
	rem	t3, 65536
	add	t3, t1
	inline execute store success score t1 vm_regs if score r3 vm_regs matches 0
	mov	r3, t3
	rem	t3, 65536
	mul	t2, 52428
	add	t2, t3
	div	r3, 65536
	rem	r3, 65536
	div	t2, 65536
	rem	t2, 65536
	add	t2, r3
	mul	r7, 52428
	add	r7, t2
	mov	r3, r4
	mul	r3, -858993460
	add	r3, r7
add	r6, -2147483648
	inline execute store success score r5 vm_regs if score r5 vm_regs < r6 vm_regs
	sub	r1, r5
	mul	r1, -858993459
	add	r1, r3
	mov	r3, r4
	mul	r4, 2
	mov	r5, x3
	sub	r5, r4
	add	r5, t4
	mul	r3, -858993459
	mov	r4, r5
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r6, r5
	rem	r6, 4
	div	r6, 2
	div	r5, 4
	mov	r5, [r5]
	mul	r6, 65535
add	r6, 1
	mul	r6, r4
	div	r5, r6
	rem	r5, 256
add	r0, 1
	mov	r4, rsp
	mul	r4, 4
add	r4, 424
	add	r4, r2
	rem	r5, 256
	mov	r2, r4
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r6, r4
	rem	r6, 4
	div	r4, 4
	mov	r7, [r4]
	div	r6, 2
	mul	r6, 65535
add	r6, 1
	mul	r6, r2
	mov	r2, r7
	div	r2, r6
	rem	r2, 256
	sub	r5, r2
	mul	r5, r6
	add	r5, r7
add	x3, -2147483648
	inline execute store success score r2 vm_regs unless score x3 vm_regs matches ..-2147483639
	sub	r2, t0
	mul	t1, r2
	add	t1, t0
	mov	[r4], r5
	mov	r2, r0
	mov	x3, r3
	mov	r3, r1
	jnz	t1, .LBB96_223
	jmp	.LBB96_224
.LBB96_224:                             // %.loopexit127
                                        //   in Loop: Header=BB96_1 Depth=1
	mov	r1, 0
	mov	r2, [rsp+9]
.LBB96_225:                             //   Parent Loop BB96_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r3, r2
	add	r3, r0
	mov	r4, r1
	mov	r5, r3
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r3
	rem	r6, 4
	div	r6, 2
	div	r3, 4
	mov	r3, [r3]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r3, r6
	rem	r3, 256
	mov	r5, rsp
	mul	r5, 4
add	r5, 104
	add	r5, r4
add	r1, 1
	mov	r4, r5
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r6, r5
	rem	r6, 4
	div	r6, 2
	div	r5, 4
	mov	r7, [r5]
	mul	r6, 65535
add	r6, 1
	mul	r6, r4
	rem	r3, 256
	mov	r4, r7
	div	r4, r6
	rem	r4, 256
	sub	r3, r4
	mul	r3, r6
	add	r3, r7
	mov	[r5], r3
add	r2, -1
	jne	r0, r1, .LBB96_225
	jmp	.LBB96_226
.LBB96_226:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r2, x13
	add	r2, x2
	rem	x2, 2
	mov	r3, x13
	rem	r3, 2
	mul	r3, x2
	sub	r2, r3
	mov	x3, 42
	mov	t1, 46
	mov	t2, 43
	mov	t4, 41
	jz	r2, .LBB96_228
	jmp	.LBB96_227
.LBB96_227:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r2, rsp
	mul	r2, 4
add	r2, 104
	add	r2, r0
add	r1, 1
	mov	r0, r2
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r3, r2
	rem	r3, 4
	div	r2, 4
	mov	r4, [r2]
	div	r3, 2
	mul	r3, 65535
add	r3, 1
	mul	r3, r0
	mov	r0, r4
	div	r0, r3
	rem	r0, 256
	mov	r5, 46
	sub	r5, r0
	mul	r5, r3
	add	r5, r4
	mov	[r2], r5
	mov	r0, r1
.LBB96_228:                             //   in Loop: Header=BB96_1 Depth=1
	jz	x13, .LBB96_231
	jmp	.LBB96_229
.LBB96_229:                             // %.preheader125.preheader
                                        //   in Loop: Header=BB96_1 Depth=1
	mov	r1, rsp
	mul	r1, 4
add	r1, 360
	mov	r2, r0
.LBB96_230:                             // %.preheader125
                                        //   Parent Loop BB96_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r3, r1
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r1
	rem	r4, 4
	div	r4, 2
	mov	r5, r1
	div	r5, 4
	mov	r5, [r5]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	div	r5, r4
	rem	r5, 256
	mov	r3, rsp
	mul	r3, 4
add	r3, 104
	add	r3, r2
add	r0, 1
	mov	r2, r3
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r4, r3
	rem	r4, 4
	div	r4, 2
	div	r3, 4
	mov	r6, [r3]
	mul	r4, 65535
add	r4, 1
	mul	r4, r2
	rem	r5, 256
	mov	r2, r6
	div	r2, r4
	rem	r2, 256
	sub	r5, r2
	mul	r5, r4
	add	r5, r6
	mov	[r3], r5
add	x13, -1
add	r1, 1
	mov	r2, r0
	jnz	x13, .LBB96_230
	jmp	.LBB96_231
.LBB96_231:                             // %.loopexit126
                                        //   in Loop: Header=BB96_1 Depth=1
	mov	r1, rsp
	mul	r1, 4
add	r1, 104
	add	r1, r0
	mov	r2, r1
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r1
	rem	r3, 4
	div	r1, 4
	mov	r4, [r1]
	div	r3, 2
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	mov	r2, r4
	div	r2, r3
	rem	r2, 256
	mov	r5, 0
	sub	r5, r2
	mul	r5, r3
	add	r5, r4
	mov	[r1], r5
	mov	x13, [rsp+19]
.LBB96_232:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r2, rsp
	mul	r2, 4
add	r2, 104
	jmp	.LBB96_400
.LBB96_233:                             //   in Loop: Header=BB96_1 Depth=1
	mov	[rsp+12], t7
	mov	x14, 6
	mov	r0, 0
	jl	r3, r0, .LBB96_235
	jmp	.LBB96_234
.LBB96_234:                             //   in Loop: Header=BB96_1 Depth=1
	mov	x14, r3
.LBB96_235:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r0, x4
	mov	r1, x5
	mov	r2, x4
	mov	r3, x5
	call	__unorddf2
	jz	rax, .LBB96_237
	jmp	.LBB96_236
.LBB96_236:                             //   in Loop: Header=BB96_1 Depth=1
	rem	x8, 256
add	x8, -2147483648
	inline execute store success score r0 vm_regs unless score x8 vm_regs matches -2147483557..
	mov	r1, [rsp+6]
	mul	r0, r1
	mov	r1, [rsp+7]
	add	r0, r1
	jmp	.LBB96_239
.LBB96_237:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r2, -1
	mov	r3, 2146435071
	mov	r0, x4
	mov	r1, x5
	call	__gtdf2
	jl	rax, x10, .LBB96_249
	jmp	.LBB96_238
.LBB96_238:                             //   in Loop: Header=BB96_1 Depth=1
	rem	x8, 256
add	x8, -2147483648
	inline execute store success score r0 vm_regs unless score x8 vm_regs matches -2147483557..
	mov	r1, [rsp+14]
	mul	r0, r1
	mov	r1, [rsp+15]
	add	r0, r1
.LBB96_239:                             // %memcpy.exit57
                                        //   in Loop: Header=BB96_1 Depth=1
	mov	r3, r0
add	r3, 1
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r4, r0
	rem	r4, 4
	div	r4, 2
	mov	r2, r0
	div	r2, 4
	mov	r2, [r2]
	mul	r4, 65535
add	r4, 1
	mul	r4, r1
	div	r2, r4
	mov	r1, rsp
	mul	r1, 4
add	r1, 104
	rem	r2, 256
	mov	r4, r1
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r1
	rem	r5, 4
	div	r5, 2
	mov	r6, r1
	div	r6, 4
	mov	r7, [r6]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	rem	r2, 256
	mov	r4, r7
	div	r4, r5
	rem	r4, 256
	mov	t0, r2
	sub	t0, r4
	mul	t0, r5
	add	t0, r7
	mov	[r6], t0
	mov	r4, r0
add	r4, 2
	mov	r5, r3
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r3
	rem	r6, 4
	div	r6, 2
	div	r3, 4
	mov	r3, [r3]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r3, r6
	mov	r5, rsp
	mul	r5, 4
add	r5, 105
	rem	r3, 256
	mov	r6, r5
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r5
	rem	r7, 4
	div	r7, 2
	div	r5, 4
	mov	t0, [r5]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	rem	r3, 256
	mov	r6, t0
	div	r6, r7
	rem	r6, 256
	sub	r3, r6
	mul	r3, r7
	add	r3, t0
	mov	[r5], r3
add	r0, 3
	mov	r3, r4
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r5, r4
	rem	r5, 4
	div	r5, 2
	div	r4, 4
	mov	r4, [r4]
	mul	r5, 65535
add	r5, 1
	mul	r5, r3
	div	r4, r5
	mov	r3, rsp
	mul	r3, 4
add	r3, 106
	rem	r4, 256
	mov	r5, r3
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r3
	rem	r6, 4
	div	r6, 2
	div	r3, 4
	mov	r7, [r3]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	rem	r4, 256
	mov	r5, r7
	div	r5, r6
	rem	r5, 256
	sub	r4, r5
	mul	r4, r6
	add	r4, r7
	mov	[r3], r4
	mov	r3, r0
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r0
	rem	r4, 4
	div	r4, 2
	div	r0, 4
	mov	r0, [r0]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	div	r0, r4
	mov	r3, rsp
	mul	r3, 4
add	r3, 107
	rem	r0, 256
	mov	r4, r3
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r3
	rem	r5, 4
	div	r5, 2
	div	r3, 4
	mov	r6, [r3]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	rem	r0, 256
	mov	r4, r6
	div	r4, r5
	rem	r4, 256
	sub	r0, r4
	mul	r0, r5
	add	r0, r6
	mov	[r3], r0
	mov	x14, [rsp+11]
	mov	t1, 46
	mov	t2, 43
	mov	t4, 41
	mov	t6, 45
	mov	t7, [rsp+12]
	mov	r0, [rsp+20]
	jz	r0, .LBB96_244
	jmp	.LBB96_240
.LBB96_240:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r0, rsp
	mul	r0, 4
add	r0, 104
	jz	r2, .LBB96_248
	jmp	.LBB96_241
.LBB96_241:                             // %.preheader1.i58.preheader
                                        //   in Loop: Header=BB96_1 Depth=1
	mov	r0, rsp
	mul	r0, 4
add	r0, 104
	mov	r1, [rsp+16]
	jmp	.LBB96_243
.LBB96_242:                             //   in Loop: Header=BB96_243 Depth=2
	mov	r2, r1
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r1
	rem	r3, 4
	div	r3, 2
	mov	r4, r1
	div	r4, 4
	mov	r4, [r4]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	div	r4, r3
	rem	r4, 256
add	r1, 1
	jz	r4, .LBB96_248
	jmp	.LBB96_243
.LBB96_243:                             // %.preheader1.i58
                                        //   Parent Loop BB96_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
add	r0, 1
	mov	r2, r0
	rem	r2, 4
	jnz	r2, .LBB96_242
	jmp	.LBB96_244
.LBB96_244:                             // %.loopexit.i59.preheader
                                        //   in Loop: Header=BB96_1 Depth=1
	mov	r2, r1
add	r2, -4
add	r1, -1
.LBB96_245:                             // %.loopexit.i59
                                        //   Parent Loop BB96_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
add	r2, 4
	mov	r0, r2
	div	r0, 4
	mov	r3, [r0]
	mov	r0, r1
	mov	r4, r3
	rem	r4, 256
	mov	r5, r3
	div	r5, 256
	rem	r5, 256
	mov	r6, r3
	div	r6, 65536
	rem	r6, 256
	div	r3, 16777216
	rem	r3, 256
	mul	r3, r4
	mul	r3, r5
	mul	r3, r6
add	r1, 4
	jnz	r3, .LBB96_245
	jmp	.LBB96_246
.LBB96_246:                             // %.preheader.i60.preheader
                                        //   in Loop: Header=BB96_1 Depth=1
	mov	r1, 0
.LBB96_247:                             // %.preheader.i60
                                        //   Parent Loop BB96_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r3, r2
	add	r3, r1
	mov	r4, r3
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r3
	rem	r5, 4
	div	r5, 2
	div	r3, 4
	mov	r3, [r3]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	r3, r5
	rem	r3, 256
add	r0, 1
add	r1, 1
	jnz	r3, .LBB96_247
	jmp	.LBB96_248
.LBB96_248:                             // %strlen.exit61
                                        //   in Loop: Header=BB96_1 Depth=1
	mov	r1, rsp
	mul	r1, 4
add	r1, 104
	sub	r0, r1
	jmp	.LBB96_292
.LBB96_249:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r0, [rsp+13]
	mov	r2, 0
	mov	r3, 0
	mov	r0, x4
	mov	r1, x5
	call	__eqdf2
	jz	rax, .LBB96_252
	jmp	.LBB96_250
.LBB96_250:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r2, 0
	mov	r3, 1076101120
	mov	x15, 0
	mov	r0, x4
	mov	r1, x5
	call	__gedf2
	mov	x3, 0
	jl	rax, x15, .LBB96_253
	jmp	.LBB96_251
.LBB96_251:                             // %.preheader137.preheader
                                        //   in Loop: Header=BB96_1 Depth=1
	jmp	.LBB96_255
.LBB96_252:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r0, rsp
	mul	r0, 4
add	r0, 425
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, r0
	rem	r2, 4
	div	r2, 2
	div	r0, 4
	mov	r3, [r0]
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	mov	x15, 0
	mov	r1, r3
	div	r1, r2
	rem	r1, 256
	mov	r4, 0
	sub	r4, r1
	mul	r4, r2
	add	r4, r3
	mov	[r0], r4
	mov	r1, 48
	jmp	.LBB96_271
.LBB96_253:                             // %.loopexit138
                                        //   in Loop: Header=BB96_1 Depth=1
	mov	[rsp+17], x12
	mov	[rsp+5], x9
	mov	r0, [rsp+20]
	mov	r2, 0
	mov	r3, 1072693248
	mov	r0, x4
	mov	r1, x5
	call	__ltdf2
	mov	r0, -1
	jg	rax, r0, .LBB96_256
	jmp	.LBB96_254
.LBB96_254:                             // %.preheader135.preheader
                                        //   in Loop: Header=BB96_1 Depth=1
	jmp	.LBB96_257
.LBB96_255:                             // %.preheader137
                                        //   Parent Loop BB96_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r2, -1717986918
	mov	r3, 1069128089
	mov	r0, x4
	mov	r1, x5
	call	__muldf3
	mov	x4, rax
	mov	x5, t0
	mov	r2, 0
	mov	r3, 1076101120
add	x15, 1
	mov	r0, x4
	mov	r1, x5
	call	__ltdf2
	jl	rax, x3, .LBB96_253
	jmp	.LBB96_255
.LBB96_256:                             // %.loopexit136
                                        //   in Loop: Header=BB96_1 Depth=1
	mov	x9, x14
add	x9, 1
	mov	x13, x14
add	x13, 2
	mov	x12, 0
	jmp	.LBB96_258
.LBB96_257:                             // %.preheader135
                                        //   Parent Loop BB96_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r2, 0
	mov	r3, 1076101120
	mov	r0, x4
	mov	r1, x5
	call	__muldf3
	mov	x4, rax
	mov	x5, t0
	mov	r2, 0
	mov	r3, 1072693248
add	x15, -1
	mov	r0, x4
	mov	r1, x5
	call	__ltdf2
	jl	rax, x3, .LBB96_257
	jmp	.LBB96_256
.LBB96_258:                             //   Parent Loop BB96_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r0, x4
	mov	r1, x5
	call	__fixdfsi
	inline execute store success score r1 vm_regs unless score rax vm_regs matches ..0
	mul	r1, rax
	inline execute store success score r0 vm_regs unless score r1 vm_regs matches 9..
add	r1, -9
	mul	r1, r0
	mov	r0, r1
add	r0, 9
add	r1, 57
	mov	r2, rsp
	mul	r2, 4
add	r2, 424
	add	r2, x12
	rem	r1, 256
	mov	r3, r2
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r2
	rem	r4, 4
	div	r2, 4
	mov	r5, [r2]
	div	r4, 2
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	mov	r3, r5
	div	r3, r4
	rem	r3, 256
	sub	r1, r3
	mul	r1, r4
	add	r1, r5
	mov	[r2], r1
	call	__floatunsidf
	mov	r3, t0
	mov	r0, x4
	mov	r1, x5
	mov	r2, rax
	call	__subdf3
	mov	r2, 0
	mov	r3, 1076101120
	mov	r1, t0
	mov	r0, rax
	call	__muldf3
	mov	r2, 0
	mov	r3, 0
	mov	x3, rax
	mov	x4, t0
	mov	r0, x3
	mov	r1, x4
	call	__ltdf2
	inline execute store success score r0 vm_regs unless score rax vm_regs matches 0..
	mov	x5, 0
	sub	x5, x4
	mul	x5, r0
	add	x5, x4
	mov	x4, 0
	sub	x4, x3
	mul	x4, r0
add	x12, 1
	add	x4, x3
	jne	x13, x12, .LBB96_258
	jmp	.LBB96_259
.LBB96_259:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r0, rsp
	mul	r0, 4
add	r0, 424
	add	r0, x9
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, r0
	rem	r2, 4
	div	r2, 2
	div	r0, 4
	mov	r0, [r0]
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	div	r0, r2
	rem	r0, 256
	mul	r0, 16777216
	div	r0, 16777216
	mov	r1, [rsp+20]
	mov	x13, [rsp+19]
	mov	x3, 42
	mov	r1, 53
	mov	r6, 57
	mov	x12, [rsp+17]
	jg	r0, r1, .LBB96_263
	jmp	.LBB96_260
.LBB96_260:                             //   in Loop: Header=BB96_1 Depth=1
	jne	r0, r1, .LBB96_270
	jmp	.LBB96_261
.LBB96_261:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r2, -400107883
	mov	r3, 1041313291
	mov	r0, x4
	mov	r1, x5
	call	__gtdf2
	mov	r6, 57
	mov	r0, 0
	jg	rax, r0, .LBB96_263
	jmp	.LBB96_262
.LBB96_262:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r0, rsp
	mul	r0, 4
add	r0, 424
	add	r0, x14
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, r0
	rem	r2, 4
	div	r2, 2
	div	r0, 4
	mov	r0, [r0]
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	div	r0, r2
	rem	r0, 256
	rem	r0, 2
	jz	r0, .LBB96_270
	jmp	.LBB96_263
.LBB96_263:                             // %.preheader1036
                                        //   in Loop: Header=BB96_1 Depth=1
	mov	r0, x14
.LBB96_264:                             //   Parent Loop BB96_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r1, rsp
	mul	r1, 4
add	r1, 424
	add	r1, r0
	mov	r2, r1
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r1
	rem	r3, 4
	div	r3, 2
	div	r1, 4
	mov	r1, [r1]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	div	r1, r3
	rem	r1, 256
	jne	r1, r6, .LBB96_267
	jmp	.LBB96_265
.LBB96_265:                             //   in Loop: Header=BB96_264 Depth=2
	mov	r1, rsp
	mul	r1, 4
add	r1, 424
	add	r1, r0
	mov	r2, r1
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r1
	rem	r3, 4
	div	r1, 4
	mov	r4, [r1]
	div	r3, 2
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	mov	r2, r4
	div	r2, r3
	rem	r2, 256
	mov	r5, 48
	sub	r5, r2
	mul	r5, r3
	add	r5, r4
	mov	r2, r0
add	r0, -1
add	r2, 1
	mov	[r1], r5
	jg	r2, x10, .LBB96_264
	jmp	.LBB96_266
.LBB96_266:                             // %.preheader134.preheader
                                        //   in Loop: Header=BB96_1 Depth=1
	mov	r1, x14
	mov	r0, r1
	jmp	.LBB96_268
.LBB96_267:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r2, rsp
	mul	r2, 4
add	r2, 424
	add	r2, r0
add	r1, 1
	mov	r0, r2
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r3, r2
	rem	r3, 4
	div	r3, 2
	div	r2, 4
	mov	r4, [r2]
	mul	r3, 65535
add	r3, 1
	mul	r3, r0
	rem	r1, 256
	mov	r0, r4
	div	r0, r3
	rem	r0, 256
	sub	r1, r0
	mul	r1, r3
	add	r1, r4
	mov	[r2], r1
	jmp	.LBB96_270
.LBB96_268:                             // %.preheader134
                                        //   Parent Loop BB96_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r3, rsp
	mul	r3, 4
add	r3, 424
	add	r3, r1
	mov	r2, r3
add	r2, 1
	mov	r4, r3
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r3
	rem	r5, 4
	div	r5, 2
	div	r3, 4
	mov	r3, [r3]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	r3, r5
	rem	r3, 256
	mov	r4, r2
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r2
	rem	r5, 4
	div	r5, 2
	div	r2, 4
	mov	r6, [r2]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	rem	r3, 256
	mov	r4, r6
	div	r4, r5
	rem	r4, 256
	sub	r3, r4
	mul	r3, r5
	add	r3, r6
add	r0, -1
	mov	r4, r1
add	r4, 1
	mov	[r2], r3
	mov	r1, r0
	jg	r4, x10, .LBB96_268
	jmp	.LBB96_269
.LBB96_269:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r0, rsp
	mul	r0, 4
add	r0, 424
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, r0
	rem	r2, 4
	div	r0, 4
	mov	r3, [r0]
	div	r2, 2
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	mov	r1, r3
	div	r1, r2
	rem	r1, 256
	mov	r4, 49
	sub	r4, r1
	mul	r4, r2
	add	r4, r3
	mov	[r0], r4
add	x15, 1
.LBB96_270:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r0, rsp
	mul	r0, 4
add	r0, 424
	add	x9, r0
	mov	r1, x9
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, x9
	rem	r2, 4
	div	x9, 4
	mov	r3, [x9]
	div	r2, 2
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	mov	r1, r3
	div	r1, r2
	rem	r1, 256
	mov	r4, 0
	sub	r4, r1
	mul	r4, r2
	add	r4, r3
	mov	[x9], r4
	mov	r2, r0
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r0
	rem	r3, 4
	div	r3, 2
	div	r0, 4
	mov	r1, [r0]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	div	r1, r3
	rem	r1, 256
	mov	x9, [rsp+5]
.LBB96_271:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r0, rsp
	mul	r0, 4
add	r0, 104
	mov	r2, r0
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r0
	rem	r3, 4
	div	r3, 2
	div	r0, 4
	mov	r4, [r0]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	mov	r2, r1
	rem	r2, 256
	mov	r5, r4
	div	r5, r3
	rem	r5, 256
	sub	r2, r5
	mul	r2, r3
	add	r2, r4
	mov	[r0], r2
	mov	r2, x14
	add	r2, x2
	rem	x2, 2
	mov	r0, x14
	rem	r0, 2
	mul	r0, x2
	sub	r2, r0
	mov	r0, 1
	mov	t4, 9
	mov	t5, -2147483623
	mov	t6, 45
	mov	t7, [rsp+12]
	jz	r2, .LBB96_276
	jmp	.LBB96_272
.LBB96_272:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r0, rsp
	mul	r0, 4
add	r0, 105
	mov	r2, r0
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r0
	rem	r3, 4
	div	r0, 4
	mov	r4, [r0]
	div	r3, 2
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	mov	r2, r4
	div	r2, r3
	rem	r2, 256
	mov	r5, 46
	sub	r5, r2
	mul	r5, r3
	add	r5, r4
	mov	[r0], r5
	mov	r0, 2
	jz	x14, .LBB96_276
	jmp	.LBB96_273
.LBB96_273:                             // %.preheader132.preheader
                                        //   in Loop: Header=BB96_1 Depth=1
	mov	r0, 0
.LBB96_274:                             // %.preheader132
                                        //   Parent Loop BB96_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r2, x13
	add	r2, r0
	mov	r3, r2
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r2
	rem	r4, 4
	div	r4, 2
	div	r2, 4
	mov	r2, [r2]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	div	r2, r4
	mov	r3, x9
	add	r3, r0
	rem	r2, 256
	mov	r4, r3
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r3
	rem	r5, 4
	div	r5, 2
	div	r3, 4
	mov	r6, [r3]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	rem	r2, 256
	mov	r4, r6
	div	r4, r5
	rem	r4, 256
	sub	r2, r4
	mul	r2, r5
	add	r2, r6
add	r0, 1
	mov	[r3], r2
	jne	x14, r0, .LBB96_274
	jmp	.LBB96_275
.LBB96_275:                             // %.loopexit133.loopexit
                                        //   in Loop: Header=BB96_1 Depth=1
add	r0, 2
.LBB96_276:                             // %.loopexit133
                                        //   in Loop: Header=BB96_1 Depth=1
	rem	x8, 256
add	x8, -2147483648
	inline execute store success score r3 vm_regs unless score x8 vm_regs matches -2147483557..
	mul	r3, 32
	mov	r4, 101
	mov	r2, rsp
	mul	r2, 4
add	r2, 104
	add	r2, r0
	sub	r4, r3
	mov	r3, r2
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r5, r2
	rem	r5, 4
	div	r5, 2
	mov	r6, r2
	div	r6, 4
	mov	r7, [r6]
	mul	r5, 65535
add	r5, 1
	mul	r5, r3
	rem	r4, 256
	mov	r3, r7
	div	r3, r5
	rem	r3, 256
	sub	r4, r3
	mul	r4, r5
	add	r4, r7
	mov	[r6], r4
	mov	r3, x15
	mov	r4, -1
	jg	x15, r4, .LBB96_278
	jmp	.LBB96_277
.LBB96_277:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r3, 0
	sub	r3, x15
.LBB96_278:                             //   in Loop: Header=BB96_1 Depth=1
	inline execute store success score r4 vm_regs unless score x15 vm_regs matches 0..
	mul	r4, 2
	mov	r5, r2
add	r5, 1
add	r4, 43
	mov	r6, r5
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r5
	rem	r7, 4
	div	r7, 2
	div	r5, 4
	mov	t0, [r5]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	rem	r4, 256
	mov	r6, t0
	div	r6, r7
	rem	r6, 256
	sub	r4, r6
	mul	r4, r7
	add	r4, t0
	mov	[r5], r4
	mov	r4, r0
add	r4, 2
	mov	x14, [rsp+11]
	mov	r5, 100
	jl	r3, r5, .LBB96_284
	jmp	.LBB96_279
.LBB96_279:                             // %.preheader131.preheader
                                        //   in Loop: Header=BB96_1 Depth=1
	mov	r5, [rsp+16]
	add	r5, r0
	mov	r2, [rsp+13]
	mov	x15, 37
.LBB96_280:                             // %.preheader131
                                        //   Parent Loop BB96_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r6, r3
	mov	r2, r6
	div	r2, 2
	mov	r3, r2
	div	r3, 1073741824
	mul	r3, -2147483648
	sub	r2, r3
	div	r2, 10
	mov	r7, r2
	mul	r7, 2
	mul	r2, 20
	mov	r3, r6
	sub	r3, r2
add	r3, -2147483648
	inline execute store success score r3 vm_regs if score r3 vm_regs matches -2147483638..
	add	r3, r7
	mov	r7, r3
	mul	r7, 246
	add	r7, r6
	mov	r2, r5
	mov	t0, r7
	div	t0, 16
	rem	t0, 4
	mul	t0, 16
	sub	r7, t0
add	r7, 48
	mov	t0, rsp
	mul	t0, 4
add	t0, 104
	add	t0, r0
add	t0, 2
	rem	r7, 256
	mov	t1, t0
	rem	t1, 2
	mul	t1, 255
add	t1, 1
	mov	t2, t0
	rem	t2, 4
	div	t0, 4
	mov	t3, [t0]
	div	t2, 2
	mul	t2, 65535
add	t2, 1
	mul	t2, t1
	mov	t1, t3
	div	t1, t2
	rem	t1, 256
	sub	r7, t1
	mul	r7, t2
	add	r7, t3
	mov	[t0], r7
add	r0, 1
add	r5, 1
	jg	r6, t4, .LBB96_280
	jmp	.LBB96_281
.LBB96_281:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r3, r0
add	r3, 1
add	r0, 2
	jge	r4, r3, .LBB96_286
	jmp	.LBB96_282
.LBB96_282:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r5, rsp
	mul	r5, 4
add	r5, 104
	add	r5, r4
	mov	r1, r5
	mov	r3, r2
.LBB96_283:                             //   Parent Loop BB96_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r4, r2
add	r2, 1
	mov	r6, r5
	mov	r7, r5
	mov	t0, r5
	div	r5, 4
	mov	t1, [r5]
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	rem	r7, 4
	div	r7, 2
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	mov	r6, r2
	div	r6, 4
	mov	t2, [r6]
	mov	t3, r2
	rem	t3, 2
	mul	t3, 255
add	t3, 1
	rem	r2, 4
	div	r2, 2
	mul	r2, 65535
add	r2, 1
	mov	t4, [r5]
	mul	r2, t3
	div	t2, r2
	rem	t2, 256
	rem	t2, 256
	mov	t3, t4
	div	t3, r7
	rem	t3, 256
	sub	t2, t3
	mul	t2, r7
	add	t2, t4
	mov	[r5], t2
	mov	r5, [r6]
	div	t1, r7
	rem	t1, 256
add	r1, 1
	rem	t1, 256
	mov	r7, r5
	div	r7, r2
	rem	r7, 256
	sub	t1, r7
	mul	t1, r2
	add	t1, r5
add	r3, -1
add	r4, -2147483648
add	t0, -2147483647
	mov	[r6], t1
	mov	r2, r3
	mov	r5, r1
	jl	t0, r4, .LBB96_283
	jmp	.LBB96_285
.LBB96_284:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r5, r3
	mul	r5, 205
	div	r5, 2048
	rem	r5, 32
	mov	r6, r5
	div	r6, 16
	rem	r6, 4
	mul	r6, 16
	mov	r7, r5
	sub	r7, r6
	mov	r6, rsp
	mul	r6, 4
add	r6, 104
	add	r6, r4
add	r7, 48
	mov	r4, r6
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	t0, r6
	rem	t0, 4
	div	t0, 2
	div	r6, 4
	mov	t1, [r6]
	mul	t0, 65535
add	t0, 1
	mul	t0, r4
	rem	r7, 256
	mov	r4, t1
	div	r4, t0
	rem	r4, 256
	sub	r7, r4
	mul	r7, t0
	add	r7, t1
	mov	[r6], r7
	mul	r5, -10
	add	r5, r3
add	r5, 48
add	r2, 3
add	r0, 4
	mov	r3, r2
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r2
	rem	r4, 4
	div	r4, 2
	div	r2, 4
	mov	r6, [r2]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	rem	r5, 256
	mov	r3, r6
	div	r3, r4
	rem	r3, 256
	sub	r5, r3
	mul	r5, r4
	add	r5, r6
	mov	[r2], r5
	mov	r2, [rsp+13]
	mov	x15, 37
	jmp	.LBB96_286
.LBB96_285:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r1, rsp
	mul	r1, 4
add	r1, 104
	mov	r2, r1
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r1
	rem	r3, 4
	div	r3, 2
	div	r1, 4
	mov	r1, [r1]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	div	r1, r3
	rem	r1, 256
.LBB96_286:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r2, rsp
	mul	r2, 4
add	r2, 104
	add	r2, r0
	mov	r3, r2
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r2
	rem	r4, 4
	div	r2, 4
	mov	r5, [r2]
	div	r4, 2
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	mov	r3, r5
	div	r3, r4
	rem	r3, 256
	mov	r6, 0
	sub	r6, r3
	mul	r6, r4
	add	r6, r5
	mov	[r2], r6
	mov	t1, 46
	mov	r2, -2147483558
	mov	t2, 43
	mov	t4, 41
	jg	x8, r2, .LBB96_292
	jmp	.LBB96_287
.LBB96_287:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r2, r1
	rem	r2, 256
	jz	r2, .LBB96_292
	jmp	.LBB96_288
.LBB96_288:                             // %.preheader129.preheader
                                        //   in Loop: Header=BB96_1 Depth=1
	mov	r2, [rsp+16]
.LBB96_289:                             // %.preheader129
                                        //   Parent Loop BB96_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r3, r1
add	r3, -97
	rem	r3, 256
add	r3, -2147483648
	jg	r3, t5, .LBB96_291
	jmp	.LBB96_290
.LBB96_290:                             //   in Loop: Header=BB96_289 Depth=2
	mov	r3, r2
add	r3, -1
add	r1, -32
	mov	r4, r3
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r3
	rem	r5, 4
	div	r5, 2
	div	r3, 4
	mov	r6, [r3]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	rem	r1, 256
	mov	r4, r6
	div	r4, r5
	rem	r4, 256
	sub	r1, r4
	mul	r1, r5
	add	r1, r6
	mov	[r3], r1
.LBB96_291:                             //   in Loop: Header=BB96_289 Depth=2
	mov	r3, r2
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r2
	rem	r4, 4
	div	r4, 2
	mov	r1, r2
	div	r1, 4
	mov	r1, [r1]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	div	r1, r4
	rem	r1, 256
add	r2, 1
	jnz	r1, .LBB96_289
	jmp	.LBB96_292
.LBB96_292:                             // %.loopexit130
                                        //   in Loop: Header=BB96_1 Depth=1
	mov	r2, rsp
	mul	r2, 4
add	r2, 104
	jmp	.LBB96_400
.LBB96_293:                             //   in Loop: Header=BB96_1 Depth=1
	mov	x13, x9
	mov	x9, x14
	mov	x14, x12
	mov	x12, t7
	mov	x3, 6
	mov	r0, 0
	jl	r3, r0, .LBB96_295
	jmp	.LBB96_294
.LBB96_294:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r0, r3
add	r0, -1
add	r3, -2147483648
	inline execute store success score x3 vm_regs unless score r3 vm_regs matches ..-2147483647
	mul	x3, r0
add	x3, 1
.LBB96_295:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r0, x4
	mov	r1, x5
	mov	r2, x4
	mov	r3, x5
	call	__unorddf2
	jz	rax, .LBB96_297
	jmp	.LBB96_296
.LBB96_296:                             //   in Loop: Header=BB96_1 Depth=1
	rem	x8, 256
add	x8, -2147483648
	inline execute store success score r0 vm_regs unless score x8 vm_regs matches -2147483557..
	mov	r1, [rsp+6]
	mul	r0, r1
	mov	r1, [rsp+7]
	add	r0, r1
	mov	t1, 46
	jmp	.LBB96_299
.LBB96_297:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r2, -1
	mov	r3, 2146435071
	mov	r0, x4
	mov	r1, x5
	call	__gtdf2
	jl	rax, x10, .LBB96_309
	jmp	.LBB96_298
.LBB96_298:                             //   in Loop: Header=BB96_1 Depth=1
	rem	x8, 256
add	x8, -2147483648
	inline execute store success score r0 vm_regs unless score x8 vm_regs matches -2147483557..
	mov	r1, [rsp+14]
	mul	r0, r1
	mov	r1, [rsp+15]
	add	r0, r1
	mov	t1, 46
.LBB96_299:                             // %memcpy.exit63
                                        //   in Loop: Header=BB96_1 Depth=1
	mov	r3, r0
add	r3, 1
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r4, r0
	rem	r4, 4
	div	r4, 2
	mov	r2, r0
	div	r2, 4
	mov	r2, [r2]
	mul	r4, 65535
add	r4, 1
	mul	r4, r1
	div	r2, r4
	mov	r1, rsp
	mul	r1, 4
add	r1, 104
	rem	r2, 256
	mov	r4, r1
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r1
	rem	r5, 4
	div	r5, 2
	mov	r6, r1
	div	r6, 4
	mov	r7, [r6]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	rem	r2, 256
	mov	r4, r7
	div	r4, r5
	rem	r4, 256
	mov	t0, r2
	sub	t0, r4
	mul	t0, r5
	add	t0, r7
	mov	[r6], t0
	mov	r4, r0
add	r4, 2
	mov	r5, r3
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r3
	rem	r6, 4
	div	r6, 2
	div	r3, 4
	mov	r3, [r3]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r3, r6
	mov	r5, rsp
	mul	r5, 4
add	r5, 105
	rem	r3, 256
	mov	r6, r5
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r5
	rem	r7, 4
	div	r7, 2
	div	r5, 4
	mov	t0, [r5]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	rem	r3, 256
	mov	r6, t0
	div	r6, r7
	rem	r6, 256
	sub	r3, r6
	mul	r3, r7
	add	r3, t0
	mov	[r5], r3
add	r0, 3
	mov	r3, r4
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r5, r4
	rem	r5, 4
	div	r5, 2
	div	r4, 4
	mov	r4, [r4]
	mul	r5, 65535
add	r5, 1
	mul	r5, r3
	div	r4, r5
	mov	r3, rsp
	mul	r3, 4
add	r3, 106
	rem	r4, 256
	mov	r5, r3
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r3
	rem	r6, 4
	div	r6, 2
	div	r3, 4
	mov	r7, [r3]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	rem	r4, 256
	mov	r5, r7
	div	r5, r6
	rem	r5, 256
	sub	r4, r5
	mul	r4, r6
	add	r4, r7
	mov	[r3], r4
	mov	r3, r0
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r0
	rem	r4, 4
	div	r4, 2
	div	r0, 4
	mov	r0, [r0]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	div	r0, r4
	mov	r3, rsp
	mul	r3, 4
add	r3, 107
	rem	r0, 256
	mov	r4, r3
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r3
	rem	r5, 4
	div	r5, 2
	div	r3, 4
	mov	r6, [r3]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	rem	r0, 256
	mov	r4, r6
	div	r4, r5
	rem	r4, 256
	sub	r0, r4
	mul	r0, r5
	add	r0, r6
	mov	[r3], r0
	mov	x3, 42
	mov	t2, 43
	mov	t4, 41
	mov	t6, 45
	mov	t7, x12
	mov	r0, [rsp+20]
	mov	x12, x14
	mov	x14, x9
	mov	x9, x13
	mov	x13, [rsp+19]
	jz	r0, .LBB96_304
	jmp	.LBB96_300
.LBB96_300:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r0, rsp
	mul	r0, 4
add	r0, 104
	jz	r2, .LBB96_308
	jmp	.LBB96_301
.LBB96_301:                             // %.preheader1.i64.preheader
                                        //   in Loop: Header=BB96_1 Depth=1
	mov	r0, rsp
	mul	r0, 4
add	r0, 104
	mov	r1, [rsp+16]
	jmp	.LBB96_303
.LBB96_302:                             //   in Loop: Header=BB96_303 Depth=2
	mov	r2, r1
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r1
	rem	r3, 4
	div	r3, 2
	mov	r4, r1
	div	r4, 4
	mov	r4, [r4]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	div	r4, r3
	rem	r4, 256
add	r1, 1
	jz	r4, .LBB96_308
	jmp	.LBB96_303
.LBB96_303:                             // %.preheader1.i64
                                        //   Parent Loop BB96_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
add	r0, 1
	mov	r2, r0
	rem	r2, 4
	jnz	r2, .LBB96_302
	jmp	.LBB96_304
.LBB96_304:                             // %.loopexit.i65.preheader
                                        //   in Loop: Header=BB96_1 Depth=1
	mov	r2, r1
add	r2, -4
add	r1, -1
.LBB96_305:                             // %.loopexit.i65
                                        //   Parent Loop BB96_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
add	r2, 4
	mov	r0, r2
	div	r0, 4
	mov	r3, [r0]
	mov	r0, r1
	mov	r4, r3
	rem	r4, 256
	mov	r5, r3
	div	r5, 256
	rem	r5, 256
	mov	r6, r3
	div	r6, 65536
	rem	r6, 256
	div	r3, 16777216
	rem	r3, 256
	mul	r3, r4
	mul	r3, r5
	mul	r3, r6
add	r1, 4
	jnz	r3, .LBB96_305
	jmp	.LBB96_306
.LBB96_306:                             // %.preheader.i66.preheader
                                        //   in Loop: Header=BB96_1 Depth=1
	mov	r1, 0
.LBB96_307:                             // %.preheader.i66
                                        //   Parent Loop BB96_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r3, r2
	add	r3, r1
	mov	r4, r3
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r3
	rem	r5, 4
	div	r5, 2
	div	r3, 4
	mov	r3, [r3]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	r3, r5
	rem	r3, 256
add	r0, 1
add	r1, 1
	jnz	r3, .LBB96_307
	jmp	.LBB96_308
.LBB96_308:                             // %strlen.exit67
                                        //   in Loop: Header=BB96_1 Depth=1
	mov	r2, rsp
	mul	r2, 4
add	r2, 104
	sub	r0, r2
	jmp	.LBB96_400
.LBB96_309:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r3, rsp
	mul	r3, 4
add	r3, 104
	mov	r0, x4
	mov	r1, x5
	mov	r2, x3
	call	gcvt_fast
	mov	x3, 42
	mov	t1, 46
	mov	r6, 101
	mov	x4, -2147483623
	mov	r7, 1701143909
	mov	t0, 774778414
	mov	t2, 69
	mov	t4, 41
	mov	t6, 45
	mov	t7, x12
	jz	x2, .LBB96_384
	jmp	.LBB96_310
.LBB96_310:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r0, rsp
	mul	r0, 4
add	r0, 104
	mov	r1, [rsp+20]
	jz	r1, .LBB96_312
	jmp	.LBB96_311
.LBB96_311:                             // %.preheader152.preheader
                                        //   in Loop: Header=BB96_1 Depth=1
	mov	r0, rsp
	mul	r0, 4
add	r0, 104
	mov	r1, [rsp+13]
	jmp	.LBB96_314
.LBB96_312:                             // %.loopexit9.i
                                        //   in Loop: Header=BB96_1 Depth=1
	mov	r1, r0
	div	r1, 4
	mov	r1, [r1]
	mov	r2, r1
	rem	r2, 256
	mov	r3, r1
	div	r3, 256
	rem	r3, 256
	mov	r4, r1
	div	r4, 65536
	rem	r4, 256
	mov	r5, r1
	div	r5, 16777216
	rem	r5, 256
	mul	r5, r2
	mul	r5, r3
	mul	r5, r4
	jz	r5, .LBB96_319
	jmp	.LBB96_313
.LBB96_313:                             // %.preheader5.i.preheader
                                        //   in Loop: Header=BB96_1 Depth=1
	jmp	.LBB96_317
.LBB96_314:                             // %.preheader152
                                        //   Parent Loop BB96_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r3, r0
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r0
	rem	r4, 4
	div	r4, 2
	mov	r2, r0
	div	r2, 4
	mov	r2, [r2]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	div	r2, r4
	rem	r2, 256
	jz	r2, .LBB96_322
	jmp	.LBB96_315
.LBB96_315:                             // %.preheader152
                                        //   in Loop: Header=BB96_314 Depth=2
	je	r2, r6, .LBB96_347
	jmp	.LBB96_316
.LBB96_316:                             //   in Loop: Header=BB96_314 Depth=2
add	r1, -1
add	r0, 1
	jz	r1, .LBB96_312
	jmp	.LBB96_314
.LBB96_317:                             // %.preheader5.i
                                        //   Parent Loop BB96_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	t4, r1
	mov	t5, r7
	call	__mcasm_and_255
	mov	r2, rax
	add	r2, r2
	sub	r1, r2
add	r1, 1701143909
	mov	r2, r1
	rem	r2, 256
	mov	r3, r1
	div	r3, 256
	rem	r3, 256
	mov	r4, r1
	div	r4, 65536
	rem	r4, 256
	div	r1, 16777216
	rem	r1, 256
	mul	r1, r2
	mul	r1, r3
	mul	r1, r4
	jz	r1, .LBB96_319
	jmp	.LBB96_318
.LBB96_318:                             //   in Loop: Header=BB96_317 Depth=2
add	r0, 4
	mov	r1, r0
	div	r1, 4
	mov	r1, [r1]
	mov	r2, r1
	rem	r2, 256
	mov	r3, r1
	div	r3, 256
	rem	r3, 256
	mov	r4, r1
	div	r4, 65536
	rem	r4, 256
	mov	r5, r1
	div	r5, 16777216
	rem	r5, 256
	mul	r5, r2
	mul	r5, r3
	mul	r5, r4
	jnz	r5, .LBB96_317
	jmp	.LBB96_319
.LBB96_319:                             // %.loopexit6.i.preheader
                                        //   in Loop: Header=BB96_1 Depth=1
add	r0, -1
	mov	t4, 41
	mov	t6, 45
	mov	t7, x12
.LBB96_320:                             // %.loopexit6.i
                                        //   Parent Loop BB96_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
add	r0, 1
	mov	r2, r0
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r0
	rem	r3, 4
	div	r3, 2
	mov	r1, r0
	div	r1, 4
	mov	r1, [r1]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	div	r1, r3
	rem	r1, 256
	je	r1, r6, .LBB96_346
	jmp	.LBB96_321
.LBB96_321:                             // %.loopexit6.i
                                        //   in Loop: Header=BB96_320 Depth=2
	jnz	r1, .LBB96_320
	jmp	.LBB96_322
.LBB96_322:                             // %.loopexit150
                                        //   in Loop: Header=BB96_1 Depth=1
	mov	r0, rsp
	mul	r0, 4
add	r0, 104
	mov	r1, [rsp+20]
	jz	r1, .LBB96_324
	jmp	.LBB96_323
.LBB96_323:                             // %.preheader146.preheader
                                        //   in Loop: Header=BB96_1 Depth=1
	mov	r0, rsp
	mul	r0, 4
add	r0, 104
	mov	r1, [rsp+13]
	jmp	.LBB96_326
.LBB96_324:                             // %.loopexit9.i69
                                        //   in Loop: Header=BB96_1 Depth=1
	mov	r1, r0
	div	r1, 4
	mov	r1, [r1]
	mov	r2, r1
	rem	r2, 256
	mov	r3, r1
	div	r3, 256
	rem	r3, 256
	mov	r4, r1
	div	r4, 65536
	rem	r4, 256
	mov	r5, r1
	div	r5, 16777216
	rem	r5, 256
	mul	r5, r2
	mul	r5, r3
	mul	r5, r4
	jz	r5, .LBB96_331
	jmp	.LBB96_325
.LBB96_325:                             // %.preheader5.i70.preheader
                                        //   in Loop: Header=BB96_1 Depth=1
	jmp	.LBB96_329
.LBB96_326:                             // %.preheader146
                                        //   Parent Loop BB96_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r3, r0
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r0
	rem	r4, 4
	div	r4, 2
	mov	r2, r0
	div	r2, 4
	mov	r2, [r2]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	div	r2, r4
	rem	r2, 256
	jz	r2, .LBB96_334
	jmp	.LBB96_327
.LBB96_327:                             // %.preheader146
                                        //   in Loop: Header=BB96_326 Depth=2
	je	r2, t2, .LBB96_345
	jmp	.LBB96_328
.LBB96_328:                             //   in Loop: Header=BB96_326 Depth=2
add	r1, -1
add	r0, 1
	jz	r1, .LBB96_324
	jmp	.LBB96_326
.LBB96_329:                             // %.preheader5.i70
                                        //   Parent Loop BB96_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r2, 1162167621
	mov	t4, r1
	mov	t5, r2
	call	__mcasm_and_255
	mov	r2, rax
	add	r2, r2
	sub	r1, r2
add	r1, 1162167621
	mov	r2, r1
	rem	r2, 256
	mov	r3, r1
	div	r3, 256
	rem	r3, 256
	mov	r4, r1
	div	r4, 65536
	rem	r4, 256
	div	r1, 16777216
	rem	r1, 256
	mul	r1, r2
	mul	r1, r3
	mul	r1, r4
	jz	r1, .LBB96_331
	jmp	.LBB96_330
.LBB96_330:                             //   in Loop: Header=BB96_329 Depth=2
add	r0, 4
	mov	r1, r0
	div	r1, 4
	mov	r1, [r1]
	mov	r2, r1
	rem	r2, 256
	mov	r3, r1
	div	r3, 256
	rem	r3, 256
	mov	r4, r1
	div	r4, 65536
	rem	r4, 256
	mov	r5, r1
	div	r5, 16777216
	rem	r5, 256
	mul	r5, r2
	mul	r5, r3
	mul	r5, r4
	jnz	r5, .LBB96_329
	jmp	.LBB96_331
.LBB96_331:                             // %.loopexit6.i71.preheader
                                        //   in Loop: Header=BB96_1 Depth=1
add	r0, -1
	mov	t4, 41
	mov	t6, 45
	mov	t7, x12
.LBB96_332:                             // %.loopexit6.i71
                                        //   Parent Loop BB96_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
add	r0, 1
	mov	r2, r0
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r0
	rem	r3, 4
	div	r3, 2
	mov	r1, r0
	div	r1, 4
	mov	r1, [r1]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	div	r1, r3
	rem	r1, 256
	je	r1, t2, .LBB96_344
	jmp	.LBB96_333
.LBB96_333:                             // %.loopexit6.i71
                                        //   in Loop: Header=BB96_332 Depth=2
	jnz	r1, .LBB96_332
	jmp	.LBB96_334
.LBB96_334:                             // %.loopexit144
                                        //   in Loop: Header=BB96_1 Depth=1
	mov	r1, rsp
	mul	r1, 4
add	r1, 104
	mov	r0, [rsp+20]
	jz	r0, .LBB96_339
	jmp	.LBB96_335
.LBB96_335:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r0, rsp
	mul	r0, 4
add	r0, 104
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, r0
	rem	r2, 4
	div	r2, 2
	mov	r3, r0
	div	r3, 4
	mov	r3, [r3]
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	div	r3, r2
	rem	r3, 256
	jz	r3, .LBB96_343
	jmp	.LBB96_336
.LBB96_336:                             // %.preheader1.i74.preheader
                                        //   in Loop: Header=BB96_1 Depth=1
	mov	r0, rsp
	mul	r0, 4
add	r0, 104
	mov	r1, [rsp+16]
	jmp	.LBB96_338
.LBB96_337:                             //   in Loop: Header=BB96_338 Depth=2
	mov	r2, r1
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r1
	rem	r3, 4
	div	r3, 2
	mov	r4, r1
	div	r4, 4
	mov	r4, [r4]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	div	r4, r3
	rem	r4, 256
add	r1, 1
	jz	r4, .LBB96_343
	jmp	.LBB96_338
.LBB96_338:                             // %.preheader1.i74
                                        //   Parent Loop BB96_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
add	r0, 1
	mov	r2, r0
	rem	r2, 4
	jnz	r2, .LBB96_337
	jmp	.LBB96_339
.LBB96_339:                             // %.loopexit.i75.preheader
                                        //   in Loop: Header=BB96_1 Depth=1
	mov	r2, r1
add	r2, -4
add	r1, -1
.LBB96_340:                             // %.loopexit.i75
                                        //   Parent Loop BB96_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
add	r2, 4
	mov	r0, r2
	div	r0, 4
	mov	r3, [r0]
	mov	r0, r1
	mov	r4, r3
	rem	r4, 256
	mov	r5, r3
	div	r5, 256
	rem	r5, 256
	mov	r6, r3
	div	r6, 65536
	rem	r6, 256
	div	r3, 16777216
	rem	r3, 256
	mul	r3, r4
	mul	r3, r5
	mul	r3, r6
add	r1, 4
	jnz	r3, .LBB96_340
	jmp	.LBB96_341
.LBB96_341:                             // %.preheader.i76.preheader
                                        //   in Loop: Header=BB96_1 Depth=1
	mov	r1, 0
.LBB96_342:                             // %.preheader.i76
                                        //   Parent Loop BB96_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r3, r2
	add	r3, r1
	mov	r4, r3
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r3
	rem	r5, 4
	div	r5, 2
	div	r3, 4
	mov	r3, [r3]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	r3, r5
	rem	r3, 256
add	r0, 1
add	r1, 1
	jnz	r3, .LBB96_342
	jmp	.LBB96_343
.LBB96_343:                             // %strlen.exit77
                                        //   in Loop: Header=BB96_1 Depth=1
	jmp	.LBB96_348
.LBB96_344:                             // %strchr.exit.loopexit
                                        //   in Loop: Header=BB96_1 Depth=1
	jmp	.LBB96_348
.LBB96_345:                             // %strchr.exit.loopexit13
                                        //   in Loop: Header=BB96_1 Depth=1
	jmp	.LBB96_348
.LBB96_346:                             // %strchr.exit.loopexit14
                                        //   in Loop: Header=BB96_1 Depth=1
	jmp	.LBB96_348
.LBB96_347:                             // %strchr.exit.loopexit16
                                        //   in Loop: Header=BB96_1 Depth=1
.LBB96_348:                             // %strchr.exit
                                        //   in Loop: Header=BB96_1 Depth=1
	mov	r1, rsp
	mul	r1, 4
add	r1, 104
	mov	r2, [rsp+20]
	jz	r2, .LBB96_350
	jmp	.LBB96_349
.LBB96_349:                             // %.preheader143.preheader
                                        //   in Loop: Header=BB96_1 Depth=1
	mov	r1, rsp
	mul	r1, 4
add	r1, 104
	mov	r2, [rsp+13]
	jmp	.LBB96_352
.LBB96_350:                             // %.loopexit9.i78
                                        //   in Loop: Header=BB96_1 Depth=1
	mov	r2, r1
	div	r2, 4
	mov	r2, [r2]
	mov	r3, r2
	rem	r3, 256
	mov	r4, r2
	div	r4, 256
	rem	r4, 256
	mov	r5, r2
	div	r5, 65536
	rem	r5, 256
	mov	r6, r2
	div	r6, 16777216
	rem	r6, 256
	mul	r6, r3
	mul	r6, r4
	mul	r6, r5
	jz	r6, .LBB96_357
	jmp	.LBB96_351
.LBB96_351:                             // %.preheader5.i79.preheader
                                        //   in Loop: Header=BB96_1 Depth=1
	jmp	.LBB96_355
.LBB96_352:                             // %.preheader143
                                        //   Parent Loop BB96_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r4, r1
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r1
	rem	r5, 4
	div	r5, 2
	mov	r3, r1
	div	r3, 4
	mov	r3, [r3]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	r3, r5
	rem	r3, 256
	jz	r3, .LBB96_364
	jmp	.LBB96_353
.LBB96_353:                             // %.preheader143
                                        //   in Loop: Header=BB96_352 Depth=2
	je	r3, t1, .LBB96_361
	jmp	.LBB96_354
.LBB96_354:                             //   in Loop: Header=BB96_352 Depth=2
add	r2, -1
add	r1, 1
	jz	r2, .LBB96_350
	jmp	.LBB96_352
.LBB96_355:                             // %.preheader5.i79
                                        //   Parent Loop BB96_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	t4, r2
	mov	t5, t0
	call	__mcasm_and_255
	mov	r3, rax
	add	r3, r3
	sub	r2, r3
add	r2, 774778414
	mov	r3, r2
	rem	r3, 256
	mov	r4, r2
	div	r4, 256
	rem	r4, 256
	mov	r5, r2
	div	r5, 65536
	rem	r5, 256
	div	r2, 16777216
	rem	r2, 256
	mul	r2, r3
	mul	r2, r4
	mul	r2, r5
	jz	r2, .LBB96_357
	jmp	.LBB96_356
.LBB96_356:                             //   in Loop: Header=BB96_355 Depth=2
add	r1, 4
	mov	r2, r1
	div	r2, 4
	mov	r2, [r2]
	mov	r3, r2
	rem	r3, 256
	mov	r4, r2
	div	r4, 256
	rem	r4, 256
	mov	r5, r2
	div	r5, 65536
	rem	r5, 256
	mov	r6, r2
	div	r6, 16777216
	rem	r6, 256
	mul	r6, r3
	mul	r6, r4
	mul	r6, r5
	jnz	r6, .LBB96_355
	jmp	.LBB96_357
.LBB96_357:                             // %.loopexit6.i80.preheader
                                        //   in Loop: Header=BB96_1 Depth=1
add	r1, -1
.LBB96_358:                             // %.loopexit6.i80
                                        //   Parent Loop BB96_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
add	r1, 1
	mov	r3, r1
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r1
	rem	r4, 4
	div	r4, 2
	mov	r2, r1
	div	r2, 4
	mov	r2, [r2]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	div	r2, r4
	rem	r2, 256
	je	r2, t1, .LBB96_360
	jmp	.LBB96_359
.LBB96_359:                             // %.loopexit6.i80
                                        //   in Loop: Header=BB96_358 Depth=2
	jnz	r2, .LBB96_358
	jmp	.LBB96_360
.LBB96_360:                             //   in Loop: Header=BB96_1 Depth=1
	rem	r2, 256
	inline execute store success score r2 vm_regs if score r2 vm_regs matches 46
	mul	r1, r2
	mov	t4, 41
	mov	t6, 45
	mov	t7, x12
	jmp	.LBB96_362
.LBB96_361:                             // %strchr.exit82.loopexit
                                        //   in Loop: Header=BB96_1 Depth=1
.LBB96_362:                             // %strchr.exit82
                                        //   in Loop: Header=BB96_1 Depth=1
	jz	r1, .LBB96_364
	jmp	.LBB96_363
.LBB96_363:                             // %strchr.exit82
                                        //   in Loop: Header=BB96_1 Depth=1
	mov	r2, r0
add	r2, -2147483648
add	r1, -2147483648
	jl	r1, r2, .LBB96_384
	jmp	.LBB96_364
.LBB96_364:                             // %strchr.exit82.thread
                                        //   in Loop: Header=BB96_1 Depth=1
	mov	r4, r0
add	r4, 1
	mov	r1, r0
	rem	r1, 4
	mov	r3, r0
	rem	r3, 2
	mov	r2, r0
	div	r2, 4
	mov	r5, r0
	jz	r1, .LBB96_369
	jmp	.LBB96_365
.LBB96_365:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r5, r3
	mul	r5, 255
add	r5, 1
	mov	r6, r1
	div	r6, 2
	mov	r7, [r2]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r7, r6
	rem	r7, 256
	mov	r6, r0
	jz	r7, .LBB96_373
	jmp	.LBB96_366
.LBB96_366:                             // %.preheader1.i83.preheader
                                        //   in Loop: Header=BB96_1 Depth=1
	mov	r6, r0
	mov	r5, r4
	jmp	.LBB96_368
.LBB96_367:                             //   in Loop: Header=BB96_368 Depth=2
	mov	r7, r5
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r5
	rem	t0, 4
	div	t0, 2
	mov	t1, r5
	div	t1, 4
	mov	t1, [t1]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	div	t1, t0
	rem	t1, 256
add	r5, 1
	jz	t1, .LBB96_373
	jmp	.LBB96_368
.LBB96_368:                             // %.preheader1.i83
                                        //   Parent Loop BB96_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
add	r6, 1
	mov	r7, r6
	rem	r7, 4
	jnz	r7, .LBB96_367
	jmp	.LBB96_369
.LBB96_369:                             // %.loopexit.i84.preheader
                                        //   in Loop: Header=BB96_1 Depth=1
	mov	r7, r5
add	r7, -4
add	r5, -1
.LBB96_370:                             // %.loopexit.i84
                                        //   Parent Loop BB96_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
add	r7, 4
	mov	r6, r7
	div	r6, 4
	mov	t0, [r6]
	mov	r6, r5
	mov	t1, t0
	rem	t1, 256
	mov	t2, t0
	div	t2, 256
	rem	t2, 256
	mov	t3, t0
	div	t3, 65536
	rem	t3, 256
	div	t0, 16777216
	rem	t0, 256
	mul	t0, t1
	mul	t0, t2
	mul	t0, t3
add	r5, 4
	jnz	t0, .LBB96_370
	jmp	.LBB96_371
.LBB96_371:                             // %.preheader.i85.preheader
                                        //   in Loop: Header=BB96_1 Depth=1
	mov	r5, 0
.LBB96_372:                             // %.preheader.i85
                                        //   Parent Loop BB96_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	t0, r7
	add	t0, r5
	mov	t1, t0
	rem	t1, 2
	mul	t1, 255
add	t1, 1
	mov	t2, t0
	rem	t2, 4
	div	t2, 2
	div	t0, 4
	mov	t0, [t0]
	mul	t2, 65535
add	t2, 1
	mul	t2, t1
	div	t0, t2
	rem	t0, 256
add	r6, 1
add	r5, 1
	jnz	t0, .LBB96_372
	jmp	.LBB96_373
.LBB96_373:                             // %strlen.exit86
                                        //   in Loop: Header=BB96_1 Depth=1
	mov	r5, r6
	sub	r5, r0
add	r5, 1
	mov	r7, 2
	jl	r5, r7, .LBB96_381
	jmp	.LBB96_374
.LBB96_374:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r7, r6
add	r7, 1
	mov	t0, r5
add	t0, -2147483648
	add	r4, r5
	mov	t1, -2147483644
	jl	t0, t1, .LBB96_379
	jmp	.LBB96_375
.LBB96_375:                             //   in Loop: Header=BB96_1 Depth=1
	mov	t4, r7
	mov	t5, r4
	call	__mcasm_and_255
	mov	t0, rax
	mov	t7, x12
	mov	t6, 45
	mov	t4, 41
	mov	t1, r7
	add	t1, r4
	sub	t1, t0
	rem	t1, 4
	jnz	t1, .LBB96_379
	jmp	.LBB96_376
.LBB96_376:                             // %.preheader.i88.preheader
                                        //   in Loop: Header=BB96_1 Depth=1
	mov	r4, r0
	add	r4, r6
	mov	r7, 0
add	r6, 1
	sub	r7, r0
	mov	r5, r6
	mov	t1, -2147483645
.LBB96_377:                             // %.preheader.i88
                                        //   Parent Loop BB96_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r6, r4
	add	r6, r7
	mov	t0, r6
add	t0, -3
	div	t0, 4
	mov	t0, [t0]
add	r6, -2
	div	r6, 4
	mov	[r6], t0
add	r5, -4
	mov	r6, r7
	add	r6, r5
add	r6, -2147483648
add	r4, -4
	jg	r6, t1, .LBB96_377
	jmp	.LBB96_378
.LBB96_378:                             // %.loopexit9.i89
                                        //   in Loop: Header=BB96_1 Depth=1
	sub	r4, r0
	sub	r5, r0
	mov	r7, r4
add	r7, 1
add	r4, 2
	jz	r5, .LBB96_383
	jmp	.LBB96_379
.LBB96_379:                             // %.loopexit9.i89.thread.preheader
                                        //   in Loop: Header=BB96_1 Depth=1
add	r7, -1
add	r4, -1
.LBB96_380:                             // %.loopexit9.i89.thread
                                        //   Parent Loop BB96_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
add	r5, -1
	mov	r0, r7
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r6, r7
	rem	r6, 4
	div	r6, 2
	mov	t0, r7
	div	t0, 4
	mov	t0, [t0]
	mul	r6, 65535
add	r6, 1
	mul	r6, r0
	div	t0, r6
	rem	t0, 256
	mov	r0, r4
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r6, r4
	rem	r6, 4
	div	r6, 2
	mov	t1, r4
	div	t1, 4
	mov	t2, [t1]
	mul	r6, 65535
add	r6, 1
	mul	r6, r0
	rem	t0, 256
	mov	r0, t2
	div	r0, r6
	rem	r0, 256
	sub	t0, r0
	mul	t0, r6
	add	t0, t2
	mov	[t1], t0
add	r7, -1
add	r4, -1
	jz	r5, .LBB96_383
	jmp	.LBB96_380
.LBB96_381:                             // %.loopexit11.i
                                        //   in Loop: Header=BB96_1 Depth=1
	jz	r5, .LBB96_383
	jmp	.LBB96_382
.LBB96_382:                             // %memmove.exit.loopexit359
                                        //   in Loop: Header=BB96_1 Depth=1
	mov	r4, r3
	mul	r4, 255
add	r4, 1
	mov	r5, r1
	div	r5, 2
	mov	r6, [r2]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	r6, r5
add	r0, 1
	rem	r6, 256
	mov	r4, r0
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r0
	rem	r5, 4
	div	r5, 2
	div	r0, 4
	mov	r7, [r0]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	rem	r6, 256
	mov	r4, r7
	div	r4, r5
	rem	r4, 256
	sub	r6, r4
	mul	r6, r5
	add	r6, r7
	mov	[r0], r6
.LBB96_383:                             // %memmove.exit
                                        //   in Loop: Header=BB96_1 Depth=1
	mul	r3, 255
add	r3, 1
	mov	r0, [r2]
	div	r1, 2
	mul	r1, 65535
add	r1, 1
	mul	r1, r3
	mov	r3, r0
	div	r3, r1
	rem	r3, 256
	mov	r4, 46
	sub	r4, r3
	mul	r4, r1
	add	r4, r0
	mov	[r2], r4
	mov	t1, 46
.LBB96_384:                             //   in Loop: Header=BB96_1 Depth=1
	rem	x8, 256
add	x8, -2147483648
	mov	r0, rsp
	mul	r0, 4
add	r0, 104
	mov	r1, -2147483558
	mov	t2, 43
	mov	x12, x14
	mov	x14, x9
	mov	x9, x13
	mov	x13, [rsp+19]
	jg	x8, r1, .LBB96_390
	jmp	.LBB96_385
.LBB96_385:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r2, r0
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r0
	rem	r3, 4
	div	r3, 2
	div	r0, 4
	mov	r1, [r0]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	div	r1, r3
	rem	r1, 256
	mov	r0, r1
	rem	r0, 256
	jz	r0, .LBB96_390
	jmp	.LBB96_386
.LBB96_386:                             // %.preheader139.preheader
                                        //   in Loop: Header=BB96_1 Depth=1
	mov	r0, [rsp+16]
.LBB96_387:                             // %.preheader139
                                        //   Parent Loop BB96_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r2, r1
add	r2, -97
	rem	r2, 256
add	r2, -2147483648
	jg	r2, x4, .LBB96_389
	jmp	.LBB96_388
.LBB96_388:                             //   in Loop: Header=BB96_387 Depth=2
	mov	r2, r0
add	r2, -1
add	r1, -32
	mov	r3, r2
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r2
	rem	r4, 4
	div	r4, 2
	div	r2, 4
	mov	r5, [r2]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	rem	r1, 256
	mov	r3, r5
	div	r3, r4
	rem	r3, 256
	sub	r1, r3
	mul	r1, r4
	add	r1, r5
	mov	[r2], r1
.LBB96_389:                             //   in Loop: Header=BB96_387 Depth=2
	mov	r2, r0
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r0
	rem	r3, 4
	div	r3, 2
	mov	r1, r0
	div	r1, 4
	mov	r1, [r1]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	div	r1, r3
	rem	r1, 256
add	r0, 1
	jnz	r1, .LBB96_387
	jmp	.LBB96_390
.LBB96_390:                             // %.loopexit140
                                        //   in Loop: Header=BB96_1 Depth=1
	mov	r1, rsp
	mul	r1, 4
add	r1, 104
	mov	r0, [rsp+20]
	jz	r0, .LBB96_395
	jmp	.LBB96_391
.LBB96_391:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r0, rsp
	mul	r0, 4
add	r0, 104
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, r0
	rem	r2, 4
	div	r2, 2
	mov	r3, r0
	div	r3, 4
	mov	r3, [r3]
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	div	r3, r2
	rem	r3, 256
	jz	r3, .LBB96_399
	jmp	.LBB96_392
.LBB96_392:                             // %.preheader1.i90.preheader
                                        //   in Loop: Header=BB96_1 Depth=1
	mov	r0, rsp
	mul	r0, 4
add	r0, 104
	mov	r1, [rsp+16]
	jmp	.LBB96_394
.LBB96_393:                             //   in Loop: Header=BB96_394 Depth=2
	mov	r2, r1
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r1
	rem	r3, 4
	div	r3, 2
	mov	r4, r1
	div	r4, 4
	mov	r4, [r4]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	div	r4, r3
	rem	r4, 256
add	r1, 1
	jz	r4, .LBB96_399
	jmp	.LBB96_394
.LBB96_394:                             // %.preheader1.i90
                                        //   Parent Loop BB96_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
add	r0, 1
	mov	r2, r0
	rem	r2, 4
	jnz	r2, .LBB96_393
	jmp	.LBB96_395
.LBB96_395:                             // %.loopexit.i91.preheader
                                        //   in Loop: Header=BB96_1 Depth=1
	mov	r2, r1
add	r2, -4
add	r1, -1
.LBB96_396:                             // %.loopexit.i91
                                        //   Parent Loop BB96_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
add	r2, 4
	mov	r0, r2
	div	r0, 4
	mov	r3, [r0]
	mov	r0, r1
	mov	r4, r3
	rem	r4, 256
	mov	r5, r3
	div	r5, 256
	rem	r5, 256
	mov	r6, r3
	div	r6, 65536
	rem	r6, 256
	div	r3, 16777216
	rem	r3, 256
	mul	r3, r4
	mul	r3, r5
	mul	r3, r6
add	r1, 4
	jnz	r3, .LBB96_396
	jmp	.LBB96_397
.LBB96_397:                             // %.preheader.i92.preheader
                                        //   in Loop: Header=BB96_1 Depth=1
	mov	r1, 0
.LBB96_398:                             // %.preheader.i92
                                        //   Parent Loop BB96_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r3, r2
	add	r3, r1
	mov	r4, r3
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r3
	rem	r5, 4
	div	r5, 2
	div	r3, 4
	mov	r3, [r3]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	r3, r5
	rem	r3, 256
add	r0, 1
add	r1, 1
	jnz	r3, .LBB96_398
	jmp	.LBB96_399
.LBB96_399:                             // %strlen.exit93
                                        //   in Loop: Header=BB96_1 Depth=1
	mov	r2, rsp
	mul	r2, 4
add	r2, 104
	sub	r0, r2
.LBB96_400:                             //   in Loop: Header=BB96_1 Depth=1
	sub	x11, r0
	add	x11, x12
	inline execute store success score r1 vm_regs unless score x11 vm_regs matches ..0
	mov	r3, x1
	add	r3, x7
	mov	r4, x7
	rem	r4, 2
	mov	r5, x1
	rem	r5, 2
	mul	r5, r4
	sub	r3, r5
	mul	r1, x11
	mov	x4, 32
	mov	x5, 35
	jnz	r3, .LBB96_410
	jmp	.LBB96_401
.LBB96_401:                             //   in Loop: Header=BB96_1 Depth=1
	jl	x11, x10, .LBB96_410
	jmp	.LBB96_402
.LBB96_402:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r6, [rsp+23]
	mov	r5, [rsp+24]
	jz	r6, .LBB96_404
	jmp	.LBB96_403
.LBB96_403:                             // %.preheader123.preheader
                                        //   in Loop: Header=BB96_1 Depth=1
	mov	r3, r1
	mov	r4, r5
	jmp	.LBB96_406
.LBB96_404:                             //   in Loop: Header=BB96_1 Depth=1
	add	r5, r1
	mov	[rsp+24], r5
	jmp	.LBB96_410
.LBB96_405:                             //   in Loop: Header=BB96_406 Depth=2
	mov	r6, [rsp+23]
add	r3, -1
	mov	r5, r4
.LBB96_406:                             // %.preheader123
                                        //   Parent Loop BB96_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
add	r4, 1
	jz	r6, .LBB96_409
	jmp	.LBB96_407
.LBB96_407:                             // %.preheader123
                                        //   in Loop: Header=BB96_406 Depth=2
add	r6, -2147483648
	mov	r7, r4
add	r7, -2147483648
	jge	r7, r6, .LBB96_409
	jmp	.LBB96_408
.LBB96_408:                             //   in Loop: Header=BB96_406 Depth=2
	mov	r4, [rsp+22]
	add	r4, r5
	mov	r5, r4
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r4
	rem	r6, 4
	div	r4, 4
	mov	r7, [r4]
	div	r6, 2
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	mov	r5, r7
	div	r5, r6
	rem	r5, 256
	mov	t0, 32
	sub	t0, r5
	mul	t0, r6
	add	t0, r7
	mov	[r4], t0
	mov	r4, [rsp+24]
add	r4, 1
.LBB96_409:                             //   in Loop: Header=BB96_406 Depth=2
	mov	[rsp+24], r4
	jg	r3, x10, .LBB96_405
	jmp	.LBB96_410
.LBB96_410:                             // %.loopexit124
                                        //   in Loop: Header=BB96_1 Depth=1
	jnz	t7, .LBB96_415
	jmp	.LBB96_411
.LBB96_411:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r4, [rsp+24]
	mov	r5, [rsp+23]
	mov	r3, r4
add	r3, 1
	jz	r5, .LBB96_414
	jmp	.LBB96_412
.LBB96_412:                             //   in Loop: Header=BB96_1 Depth=1
add	r5, -2147483648
	mov	r6, r3
add	r6, -2147483648
	jge	r6, r5, .LBB96_414
	jmp	.LBB96_413
.LBB96_413:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r3, [rsp+22]
	add	r3, r4
	mov	r4, r3
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r3
	rem	r5, 4
	div	r5, 2
	div	r3, 4
	mov	r6, [r3]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	mov	r7, [rsp+21]
	rem	r7, 256
	mov	r4, r6
	div	r4, r5
	rem	r4, 256
	sub	r7, r4
	mul	r7, r5
	add	r7, r6
	mov	[r3], r7
	mov	r3, [rsp+24]
add	r3, 1
.LBB96_414:                             //   in Loop: Header=BB96_1 Depth=1
	mov	[rsp+24], r3
.LBB96_415:                             //   in Loop: Header=BB96_1 Depth=1
	inline execute store success score r3 vm_regs unless score x1 vm_regs matches 0
	mov	r4, -1
	sub	r4, x7
	rem	r4, 2
	rem	r3, 2
	mov	r5, r4
	mul	r5, r3
	add	r3, r4
	sub	r3, r5
	jnz	r3, .LBB96_425
	jmp	.LBB96_416
.LBB96_416:                             //   in Loop: Header=BB96_1 Depth=1
	jl	x11, x10, .LBB96_425
	jmp	.LBB96_417
.LBB96_417:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r6, [rsp+23]
	mov	r5, [rsp+24]
	jz	r6, .LBB96_419
	jmp	.LBB96_418
.LBB96_418:                             // %.preheader121.preheader
                                        //   in Loop: Header=BB96_1 Depth=1
	mov	r3, r1
	mov	r4, r5
	jmp	.LBB96_421
.LBB96_419:                             //   in Loop: Header=BB96_1 Depth=1
	add	r5, r1
	mov	[rsp+24], r5
	jmp	.LBB96_425
.LBB96_420:                             //   in Loop: Header=BB96_421 Depth=2
	mov	r6, [rsp+23]
add	r3, -1
	mov	r5, r4
.LBB96_421:                             // %.preheader121
                                        //   Parent Loop BB96_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
add	r4, 1
	jz	r6, .LBB96_424
	jmp	.LBB96_422
.LBB96_422:                             // %.preheader121
                                        //   in Loop: Header=BB96_421 Depth=2
add	r6, -2147483648
	mov	r7, r4
add	r7, -2147483648
	jge	r7, r6, .LBB96_424
	jmp	.LBB96_423
.LBB96_423:                             //   in Loop: Header=BB96_421 Depth=2
	mov	r4, [rsp+22]
	add	r4, r5
	mov	r5, r4
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r4
	rem	r6, 4
	div	r4, 4
	mov	r7, [r4]
	div	r6, 2
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	mov	r5, r7
	div	r5, r6
	rem	r5, 256
	mov	t0, 48
	sub	t0, r5
	mul	t0, r6
	add	t0, r7
	mov	[r4], t0
	mov	r4, [rsp+24]
add	r4, 1
.LBB96_424:                             //   in Loop: Header=BB96_421 Depth=2
	mov	[rsp+24], r4
	jg	r3, x10, .LBB96_420
	jmp	.LBB96_425
.LBB96_425:                             // %.loopexit122
                                        //   in Loop: Header=BB96_1 Depth=1
	jz	r0, .LBB96_434
	jmp	.LBB96_426
.LBB96_426:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r5, [rsp+23]
	mov	r3, [rsp+24]
	jz	r5, .LBB96_428
	jmp	.LBB96_427
.LBB96_427:                             // %.preheader119.preheader
                                        //   in Loop: Header=BB96_1 Depth=1
add	r0, -1
	mov	r4, r3
	jmp	.LBB96_430
.LBB96_428:                             //   in Loop: Header=BB96_1 Depth=1
	add	r3, r0
	mov	[rsp+24], r3
	jmp	.LBB96_434
.LBB96_429:                             //   in Loop: Header=BB96_430 Depth=2
	mov	r5, [rsp+23]
add	r2, 1
add	r0, -1
	mov	r3, r4
.LBB96_430:                             // %.preheader119
                                        //   Parent Loop BB96_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
add	r4, 1
	jz	r5, .LBB96_433
	jmp	.LBB96_431
.LBB96_431:                             // %.preheader119
                                        //   in Loop: Header=BB96_430 Depth=2
add	r5, -2147483648
	mov	r6, r4
add	r6, -2147483648
	jge	r6, r5, .LBB96_433
	jmp	.LBB96_432
.LBB96_432:                             //   in Loop: Header=BB96_430 Depth=2
	mov	r4, r2
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r2
	rem	r5, 4
	div	r5, 2
	mul	r5, 65535
	mov	r6, r2
	div	r6, 4
	mov	r6, [r6]
	mov	r7, [rsp+22]
add	r5, 1
	mul	r5, r4
	div	r6, r5
	add	r7, r3
	rem	r6, 256
	mov	r3, r7
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r7
	rem	r4, 4
	div	r4, 2
	div	r7, 4
	mov	r5, [r7]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	rem	r6, 256
	mov	r3, r5
	div	r3, r4
	rem	r3, 256
	sub	r6, r3
	mul	r6, r4
	add	r6, r5
	mov	[r7], r6
	mov	r4, [rsp+24]
add	r4, 1
.LBB96_433:                             //   in Loop: Header=BB96_430 Depth=2
	mov	[rsp+24], r4
	jnz	r0, .LBB96_429
	jmp	.LBB96_434
.LBB96_434:                             // %.loopexit120
                                        //   in Loop: Header=BB96_1 Depth=1
	jz	x1, .LBB96_444
	jmp	.LBB96_435
.LBB96_435:                             // %.loopexit120
                                        //   in Loop: Header=BB96_1 Depth=1
	jl	x11, x10, .LBB96_444
	jmp	.LBB96_436
.LBB96_436:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r3, [rsp+23]
	mov	r2, [rsp+24]
	jz	r3, .LBB96_438
	jmp	.LBB96_437
.LBB96_437:                             // %.preheader117.preheader
                                        //   in Loop: Header=BB96_1 Depth=1
	mov	r0, r2
	jmp	.LBB96_440
.LBB96_438:                             //   in Loop: Header=BB96_1 Depth=1
	add	r2, r1
	mov	[rsp+24], r2
	jmp	.LBB96_444
.LBB96_439:                             //   in Loop: Header=BB96_440 Depth=2
	mov	r3, [rsp+23]
add	r1, -1
	mov	r2, r0
.LBB96_440:                             // %.preheader117
                                        //   Parent Loop BB96_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
add	r0, 1
	jz	r3, .LBB96_443
	jmp	.LBB96_441
.LBB96_441:                             // %.preheader117
                                        //   in Loop: Header=BB96_440 Depth=2
add	r3, -2147483648
	mov	r4, r0
add	r4, -2147483648
	jge	r4, r3, .LBB96_443
	jmp	.LBB96_442
.LBB96_442:                             //   in Loop: Header=BB96_440 Depth=2
	mov	r0, [rsp+22]
	add	r0, r2
	mov	r2, r0
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r0
	rem	r3, 4
	div	r0, 4
	mov	r4, [r0]
	div	r3, 2
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	mov	r2, r4
	div	r2, r3
	rem	r2, 256
	mov	r5, 32
	sub	r5, r2
	mul	r5, r3
	add	r5, r4
	mov	[r0], r5
	mov	r0, [rsp+24]
add	r0, 1
.LBB96_443:                             //   in Loop: Header=BB96_440 Depth=2
	mov	[rsp+24], r0
	jg	r1, x10, .LBB96_439
	jmp	.LBB96_444
.LBB96_444:                             // %.loopexit118
                                        //   in Loop: Header=BB96_1 Depth=1
	jmp	.LBB96_1
.LBB96_445:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r0, [rsp+25]
	mov	r1, r0
add	r1, 4
	mov	[rsp+25], r1
	div	r0, 4
	mov	r1, [r0]
	inline execute store success score r2 vm_regs if score r1 vm_regs matches 0
	mov	r0, [rsp+10]
	sub	r0, r1
	mul	r0, r2
	add	r0, r1
	mov	r1, r0
	rem	r1, 4
	mov	r2, r0
	jz	r1, .LBB96_450
	jmp	.LBB96_446
.LBB96_446:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r2, r0
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	div	r1, 2
	mov	r4, r0
	div	r4, 4
	mov	r4, [r4]
	mul	r1, 65535
add	r1, 1
	mul	r1, r2
	div	r4, r1
	rem	r4, 256
	mov	r1, r0
	jz	r4, .LBB96_454
	jmp	.LBB96_447
.LBB96_447:                             // %.preheader1.i94.preheader
                                        //   in Loop: Header=BB96_1 Depth=1
	mov	r2, r0
add	r2, 1
	mov	r1, r0
	jmp	.LBB96_449
.LBB96_448:                             //   in Loop: Header=BB96_449 Depth=2
	mov	r4, r2
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r2
	rem	r5, 4
	div	r5, 2
	mov	r6, r2
	div	r6, 4
	mov	r6, [r6]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	r6, r5
	rem	r6, 256
add	r2, 1
	jz	r6, .LBB96_454
	jmp	.LBB96_449
.LBB96_449:                             // %.preheader1.i94
                                        //   Parent Loop BB96_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
add	r1, 1
	mov	r4, r1
	rem	r4, 4
	jnz	r4, .LBB96_448
	jmp	.LBB96_450
.LBB96_450:                             // %.loopexit.i95.preheader
                                        //   in Loop: Header=BB96_1 Depth=1
	mov	r4, r2
add	r4, -4
add	r2, -1
.LBB96_451:                             // %.loopexit.i95
                                        //   Parent Loop BB96_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
add	r4, 4
	mov	r1, r4
	div	r1, 4
	mov	r5, [r1]
	mov	r1, r2
	mov	r6, r5
	rem	r6, 256
	mov	r7, r5
	div	r7, 256
	rem	r7, 256
	mov	t0, r5
	div	t0, 65536
	rem	t0, 256
	div	r5, 16777216
	rem	r5, 256
	mul	r5, r6
	mul	r5, r7
	mul	r5, t0
add	r2, 4
	jnz	r5, .LBB96_451
	jmp	.LBB96_452
.LBB96_452:                             // %.preheader.i96.preheader
                                        //   in Loop: Header=BB96_1 Depth=1
	mov	r2, 0
.LBB96_453:                             // %.preheader.i96
                                        //   Parent Loop BB96_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r5, r4
	add	r5, r2
	mov	r6, r5
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r5
	rem	r7, 4
	div	r7, 2
	div	r5, 4
	mov	r5, [r5]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	div	r5, r7
	rem	r5, 256
add	r1, 1
add	r2, 1
	jnz	r5, .LBB96_453
	jmp	.LBB96_454
.LBB96_454:                             // %strlen.exit97
                                        //   in Loop: Header=BB96_1 Depth=1
	sub	r1, r0
	mov	r2, 0
	jl	r3, r2, .LBB96_456
	jmp	.LBB96_455
.LBB96_455:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r2, r3
	sub	r2, r1
	mov	r4, r1
add	r4, -2147483648
add	r3, -2147483648
	inline execute store success score r3 vm_regs if score r3 vm_regs < r4 vm_regs
	mul	r3, r2
	add	r1, r3
.LBB96_456:                             //   in Loop: Header=BB96_1 Depth=1
	jnz	x1, .LBB96_466
	jmp	.LBB96_457
.LBB96_457:                             //   in Loop: Header=BB96_1 Depth=1
	jle	x11, r1, .LBB96_466
	jmp	.LBB96_458
.LBB96_458:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r5, [rsp+23]
	mov	r4, [rsp+24]
	mov	r2, x11
	sub	r2, r1
	jz	r5, .LBB96_460
	jmp	.LBB96_459
.LBB96_459:                             // %.preheader159.preheader
                                        //   in Loop: Header=BB96_1 Depth=1
	mov	r3, r4
	jmp	.LBB96_462
.LBB96_460:                             //   in Loop: Header=BB96_1 Depth=1
	add	r4, r2
	mov	[rsp+24], r4
	jmp	.LBB96_466
.LBB96_461:                             //   in Loop: Header=BB96_462 Depth=2
	mov	r5, [rsp+23]
add	r2, -1
	mov	r4, r3
.LBB96_462:                             // %.preheader159
                                        //   Parent Loop BB96_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
add	r3, 1
	jz	r5, .LBB96_465
	jmp	.LBB96_463
.LBB96_463:                             // %.preheader159
                                        //   in Loop: Header=BB96_462 Depth=2
add	r5, -2147483648
	mov	r6, r3
add	r6, -2147483648
	jge	r6, r5, .LBB96_465
	jmp	.LBB96_464
.LBB96_464:                             //   in Loop: Header=BB96_462 Depth=2
	mov	r3, [rsp+22]
	add	r3, r4
	mov	r4, r3
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r3
	rem	r5, 4
	div	r3, 4
	mov	r6, [r3]
	div	r5, 2
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	mov	r4, r6
	div	r4, r5
	rem	r4, 256
	mov	r7, 32
	sub	r7, r4
	mul	r7, r5
	add	r7, r6
	mov	[r3], r7
	mov	r3, [rsp+24]
add	r3, 1
.LBB96_465:                             //   in Loop: Header=BB96_462 Depth=2
	mov	[rsp+24], r3
	jg	r2, x10, .LBB96_461
	jmp	.LBB96_466
.LBB96_466:                             // %.loopexit160
                                        //   in Loop: Header=BB96_1 Depth=1
	jz	r1, .LBB96_475
	jmp	.LBB96_467
.LBB96_467:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r5, [rsp+23]
	mov	r3, [rsp+24]
	jz	r5, .LBB96_469
	jmp	.LBB96_468
.LBB96_468:                             // %.preheader157.preheader
                                        //   in Loop: Header=BB96_1 Depth=1
	mov	r2, r1
add	r2, -1
	mov	r4, r3
	jmp	.LBB96_471
.LBB96_469:                             //   in Loop: Header=BB96_1 Depth=1
	add	r3, r1
	mov	[rsp+24], r3
	jmp	.LBB96_475
.LBB96_470:                             //   in Loop: Header=BB96_471 Depth=2
	mov	r5, [rsp+23]
add	r0, 1
add	r2, -1
	mov	r3, r4
.LBB96_471:                             // %.preheader157
                                        //   Parent Loop BB96_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
add	r4, 1
	jz	r5, .LBB96_474
	jmp	.LBB96_472
.LBB96_472:                             // %.preheader157
                                        //   in Loop: Header=BB96_471 Depth=2
add	r5, -2147483648
	mov	r6, r4
add	r6, -2147483648
	jge	r6, r5, .LBB96_474
	jmp	.LBB96_473
.LBB96_473:                             //   in Loop: Header=BB96_471 Depth=2
	mov	r4, r0
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r0
	rem	r5, 4
	div	r5, 2
	mul	r5, 65535
	mov	r6, r0
	div	r6, 4
	mov	r6, [r6]
	mov	r7, [rsp+22]
add	r5, 1
	mul	r5, r4
	div	r6, r5
	add	r7, r3
	rem	r6, 256
	mov	r3, r7
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r7
	rem	r4, 4
	div	r4, 2
	div	r7, 4
	mov	r5, [r7]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	rem	r6, 256
	mov	r3, r5
	div	r3, r4
	rem	r3, 256
	sub	r6, r3
	mul	r6, r4
	add	r6, r5
	mov	[r7], r6
	mov	r4, [rsp+24]
add	r4, 1
.LBB96_474:                             //   in Loop: Header=BB96_471 Depth=2
	mov	[rsp+24], r4
	jnz	r2, .LBB96_470
	jmp	.LBB96_475
.LBB96_475:                             // %.loopexit158
                                        //   in Loop: Header=BB96_1 Depth=1
	jz	x1, .LBB96_1
	jmp	.LBB96_476
.LBB96_476:                             // %.loopexit158
                                        //   in Loop: Header=BB96_1 Depth=1
	jle	x11, r1, .LBB96_1
	jmp	.LBB96_477
.LBB96_477:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r3, [rsp+23]
	mov	r2, [rsp+24]
	sub	x11, r1
	jz	r3, .LBB96_479
	jmp	.LBB96_478
.LBB96_478:                             // %.preheader155.preheader
                                        //   in Loop: Header=BB96_1 Depth=1
	mov	r0, r2
	jmp	.LBB96_481
.LBB96_479:                             //   in Loop: Header=BB96_1 Depth=1
	add	r2, x11
	mov	[rsp+24], r2
	jmp	.LBB96_1
.LBB96_480:                             //   in Loop: Header=BB96_481 Depth=2
	mov	r3, [rsp+23]
add	x11, -1
	mov	r2, r0
.LBB96_481:                             // %.preheader155
                                        //   Parent Loop BB96_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
add	r0, 1
	jz	r3, .LBB96_484
	jmp	.LBB96_482
.LBB96_482:                             // %.preheader155
                                        //   in Loop: Header=BB96_481 Depth=2
add	r3, -2147483648
	mov	r1, r0
add	r1, -2147483648
	jge	r1, r3, .LBB96_484
	jmp	.LBB96_483
.LBB96_483:                             //   in Loop: Header=BB96_481 Depth=2
	mov	r0, [rsp+22]
	add	r0, r2
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, r0
	rem	r2, 4
	div	r0, 4
	mov	r3, [r0]
	div	r2, 2
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	mov	r1, r3
	div	r1, r2
	rem	r1, 256
	mov	r4, 32
	sub	r4, r1
	mul	r4, r2
	add	r4, r3
	mov	[r0], r4
	mov	r0, [rsp+24]
add	r0, 1
.LBB96_484:                             //   in Loop: Header=BB96_481 Depth=2
	mov	[rsp+24], r0
	jg	x11, x10, .LBB96_480
	jmp	.LBB96_1
.LBB96_485:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r0, [rsp+25]
	mov	r1, r0
add	r1, 4
	mov	[rsp+25], r1
	div	r0, 4
	mov	r1, [r0]
	mov	r0, rsp
	mul	r0, 4
	mov	r2, r0
add	r2, 8
	div	r2, 4
	mov	[r2], x7
	mov	r2, r0
add	r2, 12
	div	r2, 4
	mov	[r2], x11
	mov	r2, r0
add	r2, 16
	div	r2, 4
	mov	[r2], r3
	mov	r2, r0
	div	r2, 4
	mov	[r2], 0
add	r0, 4
	div	r0, 4
	mov	[r0], 0
	mov	r0, rsp
	mul	r0, 4
add	r0, 88
	mov	r2, 0
	mov	r3, 0
	mov	r4, 16
	mov	r5, 0
	mov	r6, 1
	mov	r7, x1
	call	format_integer
	mov	t6, 45
	mov	t4, 41
	mov	t2, 43
	mov	t1, 46
	jmp	.LBB96_1
.LBB96_486:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r0, [rsp+24]
	mov	r1, 3
	jg	r6, r1, .LBB96_490
	jmp	.LBB96_487
.LBB96_487:                             //   in Loop: Header=BB96_1 Depth=1
	je	r6, x10, .LBB96_493
	jmp	.LBB96_488
.LBB96_488:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r1, 2
	je	r6, r1, .LBB96_494
	jmp	.LBB96_489
.LBB96_489:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r1, 3
	je	r6, r1, .LBB96_495
	jmp	.LBB96_499
.LBB96_490:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r1, 4
	je	r6, r1, .LBB96_496
	jmp	.LBB96_491
.LBB96_491:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r1, 6
	je	r6, r1, .LBB96_497
	jmp	.LBB96_492
.LBB96_492:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r1, 7
	je	r6, r1, .LBB96_498
	jmp	.LBB96_499
.LBB96_493:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r1, [rsp+25]
	mov	r2, r1
add	r2, 4
	mov	[rsp+25], r2
	div	r1, 4
	mov	r1, [r1]
	mov	r2, r1
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r1
	rem	r3, 4
	div	r3, 2
	div	r1, 4
	mov	r4, [r1]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	rem	r0, 256
	mov	r2, r4
	div	r2, r3
	rem	r2, 256
	sub	r0, r2
	mul	r0, r3
	add	r0, r4
	mov	[r1], r0
	jmp	.LBB96_1
.LBB96_494:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r1, [rsp+25]
	mov	r2, r1
add	r2, 4
	mov	[rsp+25], r2
	div	r1, 4
	mov	r1, [r1]
	rem	r0, 65536
	mov	r2, r1
	div	r2, 4
	mov	r3, [r2]
	rem	r1, 4
	div	r1, 2
	mul	r1, 65535
add	r1, 1
	mov	r4, r3
	div	r4, r1
	rem	r4, 65536
	sub	r0, r4
	mul	r0, r1
	add	r0, r3
	mov	[r2], r0
	jmp	.LBB96_1
.LBB96_495:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r1, [rsp+25]
	mov	r2, r1
add	r2, 4
	mov	[rsp+25], r2
	div	r1, 4
	mov	r1, [r1]
	div	r1, 4
	mov	[r1], r0
	jmp	.LBB96_1
.LBB96_496:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r1, [rsp+25]
	mov	r2, r1
add	r2, 4
	mov	[rsp+25], r2
	div	r1, 4
	mov	r1, [r1]
	mov	r2, r1
	div	r2, 4
	mov	[r2], r0
add	r1, 4
	div	r1, 4
	mov	[r1], 0
	jmp	.LBB96_1
.LBB96_497:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r1, [rsp+25]
	mov	r2, r1
add	r2, 4
	mov	[rsp+25], r2
	div	r1, 4
	mov	r1, [r1]
	div	r1, 4
	mov	[r1], r0
	jmp	.LBB96_1
.LBB96_498:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r1, [rsp+25]
	mov	r2, r1
add	r2, 4
	mov	[rsp+25], r2
	div	r1, 4
	mov	r1, [r1]
	div	r1, 4
	mov	[r1], r0
	jmp	.LBB96_1
.LBB96_499:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r1, [rsp+25]
	mov	r2, r1
add	r2, 4
	mov	[rsp+25], r2
	div	r1, 4
	mov	r1, [r1]
	div	r1, 4
	mov	[r1], r0
	jmp	.LBB96_1
.LBB96_500:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r3, [rsp+23]
	mov	r0, [rsp+24]
	jnz	x1, .LBB96_509
	jmp	.LBB96_501
.LBB96_501:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r2, 2
	jl	x11, r2, .LBB96_509
	jmp	.LBB96_502
.LBB96_502:                             //   in Loop: Header=BB96_1 Depth=1
	jz	r3, .LBB96_504
	jmp	.LBB96_503
.LBB96_503:                             // %.preheader111.preheader
                                        //   in Loop: Header=BB96_1 Depth=1
	mov	r2, x11
add	r2, 1
	rem	r1, 256
	mov	r4, r0
	jmp	.LBB96_505
.LBB96_504:                             //   in Loop: Header=BB96_1 Depth=1
	add	r0, x11
	mov	[rsp+24], r0
	jmp	.LBB96_1
.LBB96_505:                             // %.preheader111
                                        //   Parent Loop BB96_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
add	r0, 1
	jz	r3, .LBB96_508
	jmp	.LBB96_506
.LBB96_506:                             // %.preheader111
                                        //   in Loop: Header=BB96_505 Depth=2
	mov	r5, r3
add	r5, -2147483648
	mov	r6, r0
add	r6, -2147483648
	jge	r6, r5, .LBB96_508
	jmp	.LBB96_507
.LBB96_507:                             //   in Loop: Header=BB96_505 Depth=2
	mov	r0, [rsp+22]
	add	r0, r4
	mov	r3, r0
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r0
	rem	r4, 4
	div	r0, 4
	mov	r5, [r0]
	div	r4, 2
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	mov	r3, r5
	div	r3, r4
	rem	r3, 256
	mov	r6, r1
	sub	r6, r3
	mul	r6, r4
	add	r6, r5
	mov	[r0], r6
	mov	r0, [rsp+24]
	mov	r3, [rsp+23]
add	r0, 1
.LBB96_508:                             //   in Loop: Header=BB96_505 Depth=2
add	r2, -1
	mov	[rsp+24], r0
	mov	r4, r0
	mov	r5, 2
	jg	r2, r5, .LBB96_505
	jmp	.LBB96_509
.LBB96_509:                             // %.loopexit112
                                        //   in Loop: Header=BB96_1 Depth=1
	mov	r1, r0
add	r1, 1
	jz	r3, .LBB96_512
	jmp	.LBB96_510
.LBB96_510:                             // %.loopexit112
                                        //   in Loop: Header=BB96_1 Depth=1
add	r3, -2147483648
	mov	r2, r1
add	r2, -2147483648
	jge	r2, r3, .LBB96_512
	jmp	.LBB96_511
.LBB96_511:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r1, [rsp+22]
	add	r1, r0
	mov	r0, r1
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r2, r1
	rem	r2, 4
	div	r1, 4
	mov	r3, [r1]
	div	r2, 2
	mul	r2, 65535
add	r2, 1
	mul	r2, r0
	mov	r0, r3
	div	r0, r2
	rem	r0, 256
	mov	r4, 37
	sub	r4, r0
	mul	r4, r2
	add	r4, r3
	mov	[r1], r4
	mov	r0, [rsp+24]
	mov	r1, r0
add	r1, 1
.LBB96_512:                             //   in Loop: Header=BB96_1 Depth=1
	mov	[rsp+24], r1
	jz	x1, .LBB96_1
	jmp	.LBB96_513
.LBB96_513:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r2, 2
	jl	x11, r2, .LBB96_1
	jmp	.LBB96_514
.LBB96_514:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r2, [rsp+23]
	jz	r2, .LBB96_516
	jmp	.LBB96_515
.LBB96_515:                             // %.preheader109.preheader
                                        //   in Loop: Header=BB96_1 Depth=1
	mov	r0, r1
	jmp	.LBB96_518
.LBB96_516:                             //   in Loop: Header=BB96_1 Depth=1
	add	r0, x11
	mov	[rsp+24], r0
	jmp	.LBB96_1
.LBB96_517:                             //   in Loop: Header=BB96_518 Depth=2
	mov	r2, [rsp+23]
add	x11, -1
	mov	r1, r0
.LBB96_518:                             // %.preheader109
                                        //   Parent Loop BB96_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
add	r0, 1
	jz	r2, .LBB96_521
	jmp	.LBB96_519
.LBB96_519:                             // %.preheader109
                                        //   in Loop: Header=BB96_518 Depth=2
add	r2, -2147483648
	mov	r3, r0
add	r3, -2147483648
	jge	r3, r2, .LBB96_521
	jmp	.LBB96_520
.LBB96_520:                             //   in Loop: Header=BB96_518 Depth=2
	mov	r0, [rsp+22]
	add	r0, r1
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, r0
	rem	r2, 4
	div	r0, 4
	mov	r3, [r0]
	div	r2, 2
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	mov	r1, r3
	div	r1, r2
	rem	r1, 256
	mov	r4, 32
	sub	r4, r1
	mul	r4, r2
	add	r4, r3
	mov	[r0], r4
	mov	r0, [rsp+24]
add	r0, 1
.LBB96_521:                             //   in Loop: Header=BB96_518 Depth=2
	mov	[rsp+24], r0
	mov	r1, 2
	jg	x11, r1, .LBB96_517
	jmp	.LBB96_1
.LBB96_522:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r1, [rsp+24]
	mov	r2, [rsp+23]
	mov	r0, r1
add	r0, 1
	jz	r2, .LBB96_528
	jmp	.LBB96_523
.LBB96_523:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r3, r2
add	r3, -2147483648
	mov	r4, r0
add	r4, -2147483648
	jge	r4, r3, .LBB96_525
	jmp	.LBB96_524
.LBB96_524:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r0, [rsp+22]
	add	r0, r1
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, r0
	rem	r2, 4
	div	r0, 4
	mov	r3, [r0]
	div	r2, 2
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	mov	r1, r3
	div	r1, r2
	rem	r1, 256
	mov	r4, 37
	sub	r4, r1
	mul	r4, r2
	add	r4, r3
	mov	[r0], r4
	mov	r1, [rsp+24]
	mov	r2, [rsp+23]
	mov	r0, r1
add	r0, 1
.LBB96_525:                             //   in Loop: Header=BB96_1 Depth=1
	mov	[rsp+24], r0
	jz	r2, .LBB96_528
	jmp	.LBB96_526
.LBB96_526:                             //   in Loop: Header=BB96_1 Depth=1
add	r1, 2
add	r2, -2147483648
add	r1, -2147483648
	jge	r1, r2, .LBB96_528
	jmp	.LBB96_527
.LBB96_527:                             //   in Loop: Header=BB96_1 Depth=1
	mov	r1, [rsp+22]
	add	r1, r0
	mov	r0, r1
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r2, r1
	rem	r2, 4
	div	r1, 4
	mov	r3, [r1]
	div	r2, 2
	mul	r2, 65535
add	r2, 1
	mul	r2, r0
	mov	r0, r3
	div	r0, r2
	rem	r0, 256
	sub	r5, r0
	mul	r5, r2
	add	r5, r3
	mov	[r1], r5
	mov	r0, [rsp+24]
.LBB96_528:                             //   in Loop: Header=BB96_1 Depth=1
add	r0, 1
	mov	[rsp+24], r0
	jmp	.LBB96_1
.LBB96_529:
	mov	r0, [rsp+23]
	mov	rax, [rsp+24]
	jz	r0, .LBB96_531
	jmp	.LBB96_530
.LBB96_530:
	mov	r1, r0
add	r1, -1
	mov	r2, rax
	sub	r2, r1
add	r0, 2147483647
add	rax, -2147483648
	mov	r3, [rsp+22]
	inline execute store success score r0 vm_regs if score rax vm_regs < r0 vm_regs
	mul	r0, r2
	add	r0, r1
	add	r3, r0
	mov	r0, r3
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r1, r3
	rem	r1, 4
	div	r1, 2
	div	r3, 4
	mov	r2, [r3]
	mul	r1, 65535
add	r1, 1
	mul	r1, r0
	mov	r0, 0
	mov	r4, r2
	div	r4, r1
	rem	r4, 256
	sub	r0, r4
	mul	r0, r1
	add	r0, r2
	mov	[r3], r0
	mov	rax, [rsp+24]
.LBB96_531:
	inline execute store success score r0 vm_regs unless score rax vm_regs matches ..-1
add	rax, 1
	mul	rax, r0
add	rax, -1
	mov	x15, [rsp+130]
	mov	x14, [rsp+131]
	mov	x13, [rsp+132]
	mov	x12, [rsp+133]
	mov	x11, [rsp+134]
	mov	x10, [rsp+135]
	mov	x9, [rsp+136]
	mov	x8, [rsp+137]
	mov	x7, [rsp+138]
	mov	x6, [rsp+139]
	mov	x5, [rsp+140]
	mov	x4, [rsp+141]
	mov	x3, [rsp+142]
	mov	x2, [rsp+143]
	mov	x1, [rsp+144]
	mov	x0, [rsp+145]
add	rsp, 146
	ret
// -- End function
// -- Begin function format_integer
format_integer:                         // @format_integer
// %bb.0:
sub	rsp, 31
	mov	[rsp+30], x0
	mov	[rsp+29], x1
	mov	[rsp+28], x2
	mov	[rsp+27], x3
	mov	[rsp+26], x4
	mov	[rsp+25], x5
	mov	[rsp+24], x6
	mov	[rsp+23], x7
	mov	[rsp+22], x8
	mov	[rsp+21], x9
	mov	[rsp+20], x10
	mov	[rsp+19], x11
	mov	[rsp+18], x12
	mov	[rsp+17], x13
	mov	[rsp+16], x14
	mov	x4, r2
	mov	x5, r1
	mov	x11, [rsp+35]
	mov	t4, x5
	mov	t5, x4
	call	__mcasm_and_255
	mov	r2, rax
	add	r1, x4
	sub	r1, r2
	mov	x1, r7
	mov	x6, r6
	mov	x2, r5
	mov	x3, r4
	mov	x7, r3
	mov	x0, r0
	jnz	r1, .LBB97_2
	jmp	.LBB97_1
.LBB97_1:
	mov	x10, 0
	jz	x11, .LBB97_6
	jmp	.LBB97_2
.LBB97_2:
	inline execute store success score r0 vm_regs if score r1 vm_regs matches 0
	rem	r0, 2
	jnz	r0, .LBB97_4
	jmp	.LBB97_3
.LBB97_3:
	inline execute store success score r0 vm_regs if score x2 vm_regs matches 0
	mov	r1, mcasm_static_642c9e643c107493f458c9ad08d5542a
	mul	r1, 4
	mov	x12, mcasm_static_adf5165c6cc7f6256c6c2031663a1e3c
	mul	x12, 4
	sub	x12, r1
	mul	x12, r0
	add	x12, r1
	mov	x14, 0
	mov	x13, x3
add	x13, -2147483648
	mov	x8, x5
	mov	x9, x4
	mov	x10, 0
	jmp	.LBB97_5
.LBB97_4:
	mov	r0, rsp
	mul	r0, 4
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, r0
	rem	r2, 4
	div	r2, 2
	div	r0, 4
	mov	r3, [r0]
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	mov	r1, 48
	mov	r4, r3
	div	r4, r2
	rem	r4, 256
	sub	r1, r4
	mul	r1, r2
	add	r1, r3
	mov	[r0], r1
	mov	x10, 1
	jmp	.LBB97_6
.LBB97_5:                               // =>This Inner Loop Header: Depth=1
	mov	r3, 0
	mov	r0, x8
	mov	r1, x9
	mov	r2, x3
	call	__udivdi3
	inline execute store success score r0 vm_regs if score x9 vm_regs matches 0
	mov	r1, rax
	mul	r1, x3
	mov	r2, x8
	sub	r2, r1
	add	r2, x12
add	x8, -2147483648
	inline execute store success score r1 vm_regs if score x8 vm_regs >= x13 vm_regs
	mov	x8, rax
	mov	r3, r2
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r2
	rem	r4, 4
	div	r4, 2
	div	r2, 4
	mov	r2, [r2]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	div	r2, r4
	rem	r2, 256
add	x10, 1
	mov	r3, rsp
	mul	r3, 4
	add	r3, x14
	rem	r2, 256
	mov	r4, r3
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r3
	rem	r5, 4
	div	r3, 4
	mov	r6, [r3]
	div	r5, 2
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	mov	r4, r6
	div	r4, r5
	rem	r4, 256
	sub	r2, r4
	mul	r2, r5
	add	r2, r6
add	r1, -1
	mul	r0, r1
add	r0, 1
	mov	[r3], r2
	mov	x14, x10
	mov	x9, t0
	jnz	r0, .LBB97_5
	jmp	.LBB97_6
.LBB97_6:                               // %.loopexit22
	mov	t0, 45
	mov	r7, 0
	mov	t3, 0
	jnz	x7, .LBB97_9
	jmp	.LBB97_7
.LBB97_7:
	mov	r0, [rsp+31]
	mov	t0, 43
	jnz	r0, .LBB97_9
	jmp	.LBB97_8
.LBB97_8:
	mov	r0, [rsp+32]
	inline execute store success score t3 vm_regs if score r0 vm_regs matches 0
	mov	r0, t3
	mul	r0, 32
	mov	t0, 32
	sub	t0, r0
.LBB97_9:
	mov	t4, 0
	mov	t2, 0
	mov	r0, 0
	mov	r6, 0
	jz	x6, .LBB97_17
	jmp	.LBB97_10
.LBB97_10:
	mov	r0, 8
	jne	x3, r0, .LBB97_14
	jmp	.LBB97_11
.LBB97_11:
	jz	x10, .LBB97_13
	jmp	.LBB97_12
.LBB97_12:
	mov	r0, rsp
	mul	r0, 4
	add	r0, x10
add	r0, -1
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, r0
	rem	r2, 4
	div	r2, 2
	div	r0, 4
	mov	r3, [r0]
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	div	r3, r2
	rem	r3, 256
	mov	r1, 48
	mov	r0, 0
	je	r3, r1, .LBB97_17
	jmp	.LBB97_13
.LBB97_13:
	mov	r7, 48
	mov	t4, 1
	mov	r0, 1
	jmp	.LBB97_17
.LBB97_14:
	inline execute store success score r0 vm_regs unless score x5 vm_regs matches 0
	inline execute store success score r1 vm_regs unless score x4 vm_regs matches 0
	add	r1, r0
	mov	r0, 0
	jz	r1, .LBB97_17
	jmp	.LBB97_15
.LBB97_15:
	mov	r1, 16
	jne	x3, r1, .LBB97_17
	jmp	.LBB97_16
.LBB97_16:
	inline execute store success score r6 vm_regs if score x2 vm_regs matches 0
	mul	r6, 32
add	r6, 88
	mov	r7, 48
	mov	r0, 2
	mov	t4, 1
	mov	t2, 1
.LBB97_17:
	mov	r4, x11
	sub	r4, x10
	jg	x11, x10, .LBB97_19
	jmp	.LBB97_18
.LBB97_18:
	mov	r4, 0
.LBB97_19:
	mov	r2, -1
	mov	r5, r4
	jg	x11, r2, .LBB97_21
	jmp	.LBB97_20
.LBB97_20:
	mov	r5, 0
.LBB97_21:
	mov	r1, [rsp+34]
	mov	t1, 0
	jg	x11, r2, .LBB97_23
	jmp	.LBB97_22
.LBB97_22:
	mov	t1, [rsp+33]
.LBB97_23:
	mov	r2, r5
	add	r2, x10
	mov	t5, t3
add	t5, -1
	rem	t5, 2
	add	t5, r2
	add	t5, r0
	mov	r0, r1
	sub	r0, t5
	mov	r3, r0
	jg	r1, t5, .LBB97_25
	jmp	.LBB97_24
.LBB97_24:
	mov	r3, 0
.LBB97_25:
	mov	r1, x1
	rem	r1, 2
	mov	r2, t1
	rem	r2, 2
	mul	r2, r1
	mov	t5, t1
	add	t5, x1
	sub	t5, r2
	mov	r2, x0
add	r2, 4
	mov	r1, x0
add	r1, 8
	jnz	t5, .LBB97_35
	jmp	.LBB97_26
.LBB97_26:
	mov	t5, 1
	jl	r3, t5, .LBB97_35
	jmp	.LBB97_27
.LBB97_27:
	mov	t6, r2
	div	t6, 4
	mov	x4, [t6]
	mov	t5, r1
	div	t5, 4
	mov	x3, [t5]
	jz	x4, .LBB97_29
	jmp	.LBB97_28
.LBB97_28:                              // %.preheader20.preheader
	mov	t7, x0
	div	t7, 4
	mov	rax, 1
	mov	x2, r0
	mov	x5, x3
	jmp	.LBB97_31
.LBB97_29:
	add	x3, r3
	mov	[t5], x3
	jmp	.LBB97_35
.LBB97_30:                              //   in Loop: Header=BB97_31 Depth=1
	mov	x4, [t6]
add	x2, -1
	mov	x3, x5
.LBB97_31:                              // %.preheader20
                                        // =>This Inner Loop Header: Depth=1
add	x5, 1
	jz	x4, .LBB97_34
	jmp	.LBB97_32
.LBB97_32:                              // %.preheader20
                                        //   in Loop: Header=BB97_31 Depth=1
add	x4, -2147483648
	mov	x6, x5
add	x6, -2147483648
	jge	x6, x4, .LBB97_34
	jmp	.LBB97_33
.LBB97_33:                              //   in Loop: Header=BB97_31 Depth=1
	mov	x4, [t7]
	add	x4, x3
	mov	x3, x4
	rem	x3, 2
	mul	x3, 255
add	x3, 1
	mov	x5, x4
	rem	x5, 4
	div	x4, 4
	mov	x6, [x4]
	div	x5, 2
	mul	x5, 65535
add	x5, 1
	mul	x5, x3
	mov	x3, x6
	div	x3, x5
	rem	x3, 256
	mov	x7, 32
	sub	x7, x3
	mul	x7, x5
	add	x7, x6
	mov	[x4], x7
	mov	x5, [t5]
add	x5, 1
.LBB97_34:                              //   in Loop: Header=BB97_31 Depth=1
	mov	[t5], x5
	jg	x2, rax, .LBB97_30
	jmp	.LBB97_35
.LBB97_35:                              // %.loopexit21
	rem	t3, 2
	jnz	t3, .LBB97_40
	jmp	.LBB97_36
.LBB97_36:
	mov	t3, r2
	div	t3, 4
	mov	t5, [t3]
	jz	t5, .LBB97_39
	jmp	.LBB97_37
.LBB97_37:
	mov	t3, r1
	div	t3, 4
	mov	t3, [t3]
add	t5, -2147483648
	mov	t6, t3
add	t6, -2147483647
	jge	t6, t5, .LBB97_39
	jmp	.LBB97_38
.LBB97_38:
	mov	t5, x0
	div	t5, 4
	mov	t5, [t5]
	add	t5, t3
	mov	t3, t5
	rem	t3, 2
	mul	t3, 255
add	t3, 1
	mov	t6, t5
	rem	t6, 4
	div	t6, 2
	div	t5, 4
	mov	t7, [t5]
	mul	t6, 65535
add	t6, 1
	mul	t6, t3
	rem	t0, 256
	mov	t3, t7
	div	t3, t6
	rem	t3, 256
	sub	t0, t3
	mul	t0, t6
	add	t0, t7
	mov	[t5], t0
.LBB97_39:
	mov	t0, r1
	div	t0, 4
	mov	t3, [t0]
add	t3, 1
	mov	[t0], t3
.LBB97_40:
	jz	t4, .LBB97_45
	jmp	.LBB97_41
.LBB97_41:
	mov	t0, r2
	div	t0, 4
	mov	t3, [t0]
	jz	t3, .LBB97_44
	jmp	.LBB97_42
.LBB97_42:
	mov	t0, r1
	div	t0, 4
	mov	t0, [t0]
add	t3, -2147483648
	mov	t4, t0
add	t4, -2147483647
	jge	t4, t3, .LBB97_44
	jmp	.LBB97_43
.LBB97_43:
	mov	t3, x0
	div	t3, 4
	mov	t3, [t3]
	add	t3, t0
	mov	t0, t3
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t4, t3
	rem	t4, 4
	div	t4, 2
	div	t3, 4
	mov	t5, [t3]
	mul	t4, 65535
add	t4, 1
	mul	t4, t0
	rem	r7, 256
	mov	t0, t5
	div	t0, t4
	rem	t0, 256
	sub	r7, t0
	mul	r7, t4
	add	r7, t5
	mov	[t3], r7
.LBB97_44:
	mov	r7, r1
	div	r7, 4
	mov	t0, [r7]
add	t0, 1
	mov	[r7], t0
.LBB97_45:
	jz	t2, .LBB97_50
	jmp	.LBB97_46
.LBB97_46:
	mov	r7, r2
	div	r7, 4
	mov	t0, [r7]
	jz	t0, .LBB97_49
	jmp	.LBB97_47
.LBB97_47:
	mov	r7, r1
	div	r7, 4
	mov	r7, [r7]
add	t0, -2147483648
	mov	t2, r7
add	t2, -2147483647
	jge	t2, t0, .LBB97_49
	jmp	.LBB97_48
.LBB97_48:
	mov	t0, x0
	div	t0, 4
	mov	t0, [t0]
	add	t0, r7
	mov	r7, t0
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t2, t0
	rem	t2, 4
	div	t2, 2
	div	t0, 4
	mov	t3, [t0]
	mul	t2, 65535
add	t2, 1
	mul	t2, r7
	rem	r6, 256
	mov	r7, t3
	div	r7, t2
	rem	r7, 256
	sub	r6, r7
	mul	r6, t2
	add	r6, t3
	mov	[t0], r6
.LBB97_49:
	mov	r6, r1
	div	r6, 4
	mov	r7, [r6]
add	r7, 1
	mov	[r6], r7
.LBB97_50:
	jnz	x1, .LBB97_61
	jmp	.LBB97_51
.LBB97_51:
	jz	t1, .LBB97_61
	jmp	.LBB97_52
.LBB97_52:
	mov	r6, 1
	jl	r3, r6, .LBB97_61
	jmp	.LBB97_53
.LBB97_53:
	mov	r7, r2
	div	r7, 4
	mov	t4, [r7]
	mov	r6, r1
	div	r6, 4
	mov	t3, [r6]
	jz	t4, .LBB97_55
	jmp	.LBB97_54
.LBB97_54:                              // %.preheader18.preheader
	mov	t0, x0
	div	t0, 4
	mov	t1, 1
	mov	t2, r0
	mov	t5, t3
	jmp	.LBB97_57
.LBB97_55:
	add	t3, r3
	mov	[r6], t3
	jmp	.LBB97_61
.LBB97_56:                              //   in Loop: Header=BB97_57 Depth=1
	mov	t4, [r7]
add	t2, -1
	mov	t3, t5
.LBB97_57:                              // %.preheader18
                                        // =>This Inner Loop Header: Depth=1
add	t5, 1
	jz	t4, .LBB97_60
	jmp	.LBB97_58
.LBB97_58:                              // %.preheader18
                                        //   in Loop: Header=BB97_57 Depth=1
add	t4, -2147483648
	mov	t6, t5
add	t6, -2147483648
	jge	t6, t4, .LBB97_60
	jmp	.LBB97_59
.LBB97_59:                              //   in Loop: Header=BB97_57 Depth=1
	mov	t4, [t0]
	add	t4, t3
	mov	t3, t4
	rem	t3, 2
	mul	t3, 255
add	t3, 1
	mov	t5, t4
	rem	t5, 4
	div	t4, 4
	mov	t6, [t4]
	div	t5, 2
	mul	t5, 65535
add	t5, 1
	mul	t5, t3
	mov	t3, t6
	div	t3, t5
	rem	t3, 256
	mov	t7, 48
	sub	t7, t3
	mul	t7, t5
	add	t7, t6
	mov	[t4], t7
	mov	t5, [r6]
add	t5, 1
.LBB97_60:                              //   in Loop: Header=BB97_57 Depth=1
	mov	[r6], t5
	jg	t2, t1, .LBB97_56
	jmp	.LBB97_61
.LBB97_61:                              // %.loopexit19
	mov	r6, 1
	jl	r5, r6, .LBB97_70
	jmp	.LBB97_62
.LBB97_62:
	mov	t0, r2
	div	t0, 4
	mov	t4, [t0]
	mov	r7, r1
	div	r7, 4
	mov	t2, [r7]
	jz	t4, .LBB97_64
	jmp	.LBB97_63
.LBB97_63:                              // %.preheader16.preheader
	mov	r5, x0
	div	r5, 4
	mov	t1, 1
	mov	t3, t2
	jmp	.LBB97_66
.LBB97_64:
	add	t2, r5
	mov	[r7], t2
	jmp	.LBB97_70
.LBB97_65:                              //   in Loop: Header=BB97_66 Depth=1
	mov	t4, [t0]
add	r4, -1
	mov	t2, t3
.LBB97_66:                              // %.preheader16
                                        // =>This Inner Loop Header: Depth=1
add	t3, 1
	jz	t4, .LBB97_69
	jmp	.LBB97_67
.LBB97_67:                              // %.preheader16
                                        //   in Loop: Header=BB97_66 Depth=1
add	t4, -2147483648
	mov	t5, t3
add	t5, -2147483648
	jge	t5, t4, .LBB97_69
	jmp	.LBB97_68
.LBB97_68:                              //   in Loop: Header=BB97_66 Depth=1
	mov	t3, [r5]
	add	t3, t2
	mov	t2, t3
	rem	t2, 2
	mul	t2, 255
add	t2, 1
	mov	t4, t3
	rem	t4, 4
	div	t3, 4
	mov	t5, [t3]
	div	t4, 2
	mul	t4, 65535
add	t4, 1
	mul	t4, t2
	mov	t2, t5
	div	t2, t4
	rem	t2, 256
	mov	t6, 48
	sub	t6, t2
	mul	t6, t4
	add	t6, t5
	mov	[t3], t6
	mov	t3, [r7]
add	t3, 1
.LBB97_69:                              //   in Loop: Header=BB97_66 Depth=1
	mov	[r7], t3
	jg	r4, t1, .LBB97_65
	jmp	.LBB97_70
.LBB97_70:                              // %.loopexit17
	jl	x10, r6, .LBB97_79
	jmp	.LBB97_71
.LBB97_71:
	mov	r5, r2
	div	r5, 4
	mov	t3, [r5]
	mov	r4, r1
	div	r4, 4
	mov	t1, [r4]
	jz	t3, .LBB97_73
	jmp	.LBB97_72
.LBB97_72:                              // %.preheader14.preheader
	mov	r6, rsp
	mul	r6, 4
add	r6, -1
	mov	r7, x0
	div	r7, 4
	mov	t0, 1
	mov	t2, t1
	jmp	.LBB97_75
.LBB97_73:
	add	t1, x10
	mov	[r4], t1
	jmp	.LBB97_79
.LBB97_74:                              //   in Loop: Header=BB97_75 Depth=1
	mov	t3, [r5]
add	x10, -1
	mov	t1, t2
.LBB97_75:                              // %.preheader14
                                        // =>This Inner Loop Header: Depth=1
add	t2, 1
	jz	t3, .LBB97_78
	jmp	.LBB97_76
.LBB97_76:                              // %.preheader14
                                        //   in Loop: Header=BB97_75 Depth=1
add	t3, -2147483648
	mov	t4, t2
add	t4, -2147483648
	jge	t4, t3, .LBB97_78
	jmp	.LBB97_77
.LBB97_77:                              //   in Loop: Header=BB97_75 Depth=1
	mov	t2, r6
	add	t2, x10
	mov	t3, t2
	rem	t3, 2
	mul	t3, 255
add	t3, 1
	mov	t4, t2
	rem	t4, 4
	div	t4, 2
	mul	t4, 65535
	div	t2, 4
	mov	t2, [t2]
	mov	t5, [r7]
add	t4, 1
	mul	t4, t3
	div	t2, t4
	add	t5, t1
	rem	t2, 256
	mov	t1, t5
	rem	t1, 2
	mul	t1, 255
add	t1, 1
	mov	t3, t5
	rem	t3, 4
	div	t3, 2
	div	t5, 4
	mov	t4, [t5]
	mul	t3, 65535
add	t3, 1
	mul	t3, t1
	rem	t2, 256
	mov	t1, t4
	div	t1, t3
	rem	t1, 256
	sub	t2, t1
	mul	t2, t3
	add	t2, t4
	mov	[t5], t2
	mov	t2, [r4]
add	t2, 1
.LBB97_78:                              //   in Loop: Header=BB97_75 Depth=1
	mov	[r4], t2
	jg	x10, t0, .LBB97_74
	jmp	.LBB97_79
.LBB97_79:                              // %.loopexit15
	jz	x1, .LBB97_89
	jmp	.LBB97_80
.LBB97_80:                              // %.loopexit15
	mov	r4, 1
	jl	r3, r4, .LBB97_89
	jmp	.LBB97_81
.LBB97_81:
	div	r2, 4
	mov	r6, [r2]
	div	r1, 4
	mov	r4, [r1]
	jz	r6, .LBB97_83
	jmp	.LBB97_82
.LBB97_82:                              // %.preheader.preheader
	div	x0, 4
	mov	r3, 1
	mov	r5, r4
	jmp	.LBB97_85
.LBB97_83:
	add	r4, r3
	mov	[r1], r4
	jmp	.LBB97_89
.LBB97_84:                              //   in Loop: Header=BB97_85 Depth=1
	mov	r6, [r2]
add	r0, -1
	mov	r4, r5
.LBB97_85:                              // %.preheader
                                        // =>This Inner Loop Header: Depth=1
add	r5, 1
	jz	r6, .LBB97_88
	jmp	.LBB97_86
.LBB97_86:                              // %.preheader
                                        //   in Loop: Header=BB97_85 Depth=1
add	r6, -2147483648
	mov	r7, r5
add	r7, -2147483648
	jge	r7, r6, .LBB97_88
	jmp	.LBB97_87
.LBB97_87:                              //   in Loop: Header=BB97_85 Depth=1
	mov	r5, [x0]
	add	r5, r4
	mov	r4, r5
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r6, r5
	rem	r6, 4
	div	r5, 4
	mov	r7, [r5]
	div	r6, 2
	mul	r6, 65535
add	r6, 1
	mul	r6, r4
	mov	r4, r7
	div	r4, r6
	rem	r4, 256
	mov	t0, 32
	sub	t0, r4
	mul	t0, r6
	add	t0, r7
	mov	[r5], t0
	mov	r5, [r1]
add	r5, 1
.LBB97_88:                              //   in Loop: Header=BB97_85 Depth=1
	mov	[r1], r5
	jg	r0, r3, .LBB97_84
	jmp	.LBB97_89
.LBB97_89:                              // %.loopexit
	mov	x14, [rsp+16]
	mov	x13, [rsp+17]
	mov	x12, [rsp+18]
	mov	x11, [rsp+19]
	mov	x10, [rsp+20]
	mov	x9, [rsp+21]
	mov	x8, [rsp+22]
	mov	x7, [rsp+23]
	mov	x6, [rsp+24]
	mov	x5, [rsp+25]
	mov	x4, [rsp+26]
	mov	x3, [rsp+27]
	mov	x2, [rsp+28]
	mov	x1, [rsp+29]
	mov	x0, [rsp+30]
add	rsp, 31
	ret
// -- End function
// -- Begin function vsprintf
vsprintf:                               // @vsprintf
// %bb.0:
	mov	r3, r1
	mov	r1, -1
	mov	r4, r2
	mov	r2, r3
	mov	r3, r4
	jmp	vsnprintf
// -- End function
// -- Begin function abort
abort:                                  // @abort
// %bb.0:
	inline tellraw @a "[DataPack] Aborted! Program has crashed, run /reload to reset."
.LBB99_1:                               // =>This Inner Loop Header: Depth=1
	jmp	.LBB99_1
// -- End function
// -- Begin function atexit
atexit:                                 // @atexit
// %bb.0:
	mov	rax, 0
	ret
// -- End function
// -- Begin function abs
abs:                                    // @abs
// %bb.0:
	mov	r1, -1
	mov	rax, r0
	jg	rax, r1, .LBB101_2
	jmp	.LBB101_1
.LBB101_1:
	mov	r0, 0
	sub	r0, rax
	mov	rax, r0
.LBB101_2:
	ret
// -- End function
// -- Begin function atoi
atoi:                                   // @atoi
// %bb.0:
	mov	r1, 0
	mov	r2, 10
	jmp	strtol
// -- End function
// -- Begin function atol
atol:                                   // @atol
// %bb.0:
	mov	r1, 0
	mov	r2, 10
	jmp	strtol
// -- End function
// -- Begin function atoll
atoll:                                  // @atoll
// %bb.0:
	mov	r1, 0
	mov	r2, 10
	jmp	strtoll
// -- End function
// -- Begin function div
div:                                    // @div
// %bb.0:
	mov	r3, r1
	rem	r3, r2
	mov	r4, 0
	sub	r4, r3
	mov	r3, r1
	div	r3, r2
	div	r4, r2
	mov	r5, r3
	div	r5, 1073741824
	div	r5, 2
	mul	r5, r4
	add	r5, r3
	mov	r3, r0
	div	r3, 4
	mov	[r3], r5
	mul	r5, r2
	sub	r1, r5
add	r0, 4
	div	r0, 4
	mov	[r0], r1
	ret
// -- End function
// -- Begin function ldiv
ldiv:                                   // @ldiv
// %bb.0:
	mov	r3, r1
	rem	r3, r2
	mov	r4, 0
	sub	r4, r3
	mov	r3, r1
	div	r3, r2
	div	r4, r2
	mov	r5, r3
	div	r5, 1073741824
	div	r5, 2
	mul	r5, r4
	add	r5, r3
	mov	r3, r0
	div	r3, 4
	mov	[r3], r5
	mul	r5, r2
	sub	r1, r5
add	r0, 4
	div	r0, 4
	mov	[r0], r1
	ret
// -- End function
// -- Begin function lldiv
lldiv:                                  // @lldiv
// %bb.0:
sub	rsp, 5
	mov	[rsp+4], x0
	mov	[rsp+3], x1
	mov	[rsp+2], x2
	mov	[rsp+1], x3
	mov	[rsp], x4
	mov	x4, r4
	mov	x3, r3
	mov	x0, r2
	mov	x2, r1
	mov	x1, r0
	mov	r0, x2
	mov	r1, x0
	mov	r2, x3
	mov	r3, x4
	call	__divdi3
	mov	r0, x1
	div	r0, 4
	mov	[r0], rax
	mov	r0, x1
add	r0, 4
	div	r0, 4
	mov	r1, rax
	div	r1, 65536
	rem	r1, 65536
	mov	r2, x3
	rem	r2, 65536
	mov	r3, r1
	mul	r3, r2
	mov	r4, rax
	rem	r4, 65536
	mul	r2, r4
	div	r2, 65536
	rem	r2, 65536
	add	r2, r3
	mov	[r0], t0
	mov	r0, r2
	div	r0, 65536
	rem	r0, 65536
	rem	r2, 65536
	mov	r3, x3
	div	r3, 65536
	rem	r3, 65536
	mul	r4, r3
	add	r4, r2
	div	r4, 65536
	rem	r4, 65536
	add	r4, r0
	mul	r3, r1
	add	r3, r4
	mul	x4, rax
	add	x4, r3
	mul	t0, x3
	add	t0, x4
	mul	rax, x3
	sub	x0, t0
	mov	r0, x2
	sub	x2, rax
add	rax, -2147483648
add	r0, -2147483648
	inline execute store success score r0 vm_regs if score r0 vm_regs < rax vm_regs
	sub	x0, r0
	mov	r0, x1
add	r0, 8
	div	r0, 4
	mov	[r0], x2
add	x1, 12
	div	x1, 4
	mov	[x1], x0
	mov	x4, [rsp]
	mov	x3, [rsp+1]
	mov	x2, [rsp+2]
	mov	x1, [rsp+3]
	mov	x0, [rsp+4]
add	rsp, 5
	ret
// -- End function
// -- Begin function __errno_location
__errno_location:                       // @__errno_location
// %bb.0:
	mov	rax, mcasm_static_ae1ee433e898fbebe332713895a0ca5e
	mul	rax, 4
	ret
// -- End function
// -- Begin function gcvt
gcvt:                                   // @gcvt
// %bb.0:
sub	rsp, 265
	mov	[rsp+264], x0
	mov	[rsp+263], x1
	mov	[rsp+262], x2
	mov	[rsp+261], x3
	mov	[rsp+260], x4
	mov	[rsp+259], x5
	mov	[rsp+258], x6
	mov	[rsp+257], x7
	mov	x0, r3
	jz	x0, .LBB109_83
	jmp	.LBB109_1
.LBB109_1:
	mov	r3, 0
	jg	r2, r3, .LBB109_3
	jmp	.LBB109_2
.LBB109_2:
	mov	r0, x0
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r1, x0
	rem	r1, 4
	mov	r2, x0
	div	r2, 4
	mov	r4, [r2]
	div	r1, 2
	mul	r1, 65535
add	r1, 1
	mul	r1, r0
	mov	r0, r4
	div	r0, r1
	rem	r0, 256
	sub	r3, r0
	mul	r3, r1
	add	r3, r4
	mov	[r2], r3
	jmp	.LBB109_83
.LBB109_3:
	mov	r3, r2
add	r3, -112
	mov	x5, r2
add	x5, -2147483648
	inline execute store success score r4 vm_regs unless score x5 vm_regs matches ..-2147483536
	mul	r4, r3
	mov	r3, r4
add	r3, -1048064
add	r4, -2147483536
	inline execute store success score x6 vm_regs unless score r4 vm_regs matches -2146435472..
	mul	x6, r3
	mov	x2, x6
add	x2, 1048576
	mov	r3, 625
	mov	x1, rsp
	mul	x1, 4
add	x1, 4
	jl	r2, r3, .LBB109_6
	jmp	.LBB109_4
.LBB109_4:
	mov	x1, r0
	mov	r0, x2
	mov	x3, r2
	mov	x4, r1
	call	malloc
	mov	r0, x1
	mov	r1, x4
	mov	r2, x3
	mov	x1, rax
	jnz	x1, .LBB109_6
	jmp	.LBB109_5
.LBB109_5:
	mov	r3, x0
	call	gcvt_fast
	jmp	.LBB109_83
.LBB109_6:
	mov	x7, r2
add	r2, -1
add	x6, 1048176
	mov	x4, r0
	mov	x3, r1
	mov	r3, x1
	call	d2exp_buffered_n
	mov	r0, rax
add	r0, -2147483648
add	x2, -2147483648
add	x6, 399
	jl	r0, x2, .LBB109_8
	jmp	.LBB109_7
.LBB109_7:
	mov	rax, x6
.LBB109_8:
	add	rax, x1
	mov	r0, rax
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r1, rax
	rem	r1, 4
	div	r1, 2
	div	rax, 4
	mov	r2, [rax]
	mul	r1, 65535
add	r1, 1
	mul	r1, r0
	mov	r0, 0
	mov	r3, r2
	div	r3, r1
	rem	r3, 256
	sub	r0, r3
	mul	r0, r1
	add	r0, r2
	mov	r1, x1
	rem	r1, 4
	mov	[rax], r0
	jz	r1, .LBB109_10
	jmp	.LBB109_9
.LBB109_9:
	mov	r2, x1
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r1
	div	r3, 2
	mov	r0, x1
	div	r0, 4
	mov	r0, [r0]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	div	r0, r3
	rem	r0, 256
	jmp	.LBB109_11
.LBB109_10:
	mov	r0, x1
	div	r0, 4
	mov	r0, [r0]
	mov	r2, 5136718
	je	r0, r2, .LBB109_25
	jmp	.LBB109_11
.LBB109_11:
	mov	r6, mcasm_static_dd41dd3d516ac085a65f36d5d7992547
	mov	r2, mcasm_static_dd41dd3d516ac085a65f36d5d7992547
	mul	r2, 4
	mov	r3, r0
	rem	r3, 256
	mov	r5, 0
	jz	r3, .LBB109_16
	jmp	.LBB109_12
.LBB109_12:                             // %.preheader.i.preheader
	mul	r6, 4
	mov	r3, x1
add	r3, 1
	mov	r4, r0
	mov	r2, r6
.LBB109_13:                             // %.preheader.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r5, r2
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r2
	rem	r6, 4
	div	r6, 2
	mov	r7, r2
	div	r7, 4
	mov	r7, [r7]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r7, r6
	rem	r7, 256
	mov	r6, r4
	rem	r6, 256
	mov	r5, r4
	jne	r6, r7, .LBB109_15
	jmp	.LBB109_14
.LBB109_14:                             //   in Loop: Header=BB109_13 Depth=1
	mov	r5, r3
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r3
	rem	r6, 4
	div	r6, 2
	mul	r6, 65535
	mov	r4, r3
	div	r4, 4
	mov	r4, [r4]
add	r6, 1
	mul	r6, r5
add	r2, 1
	div	r4, r6
	rem	r4, 256
add	r3, 1
	mov	r5, 0
	jnz	r4, .LBB109_13
	jmp	.LBB109_15
.LBB109_15:
	rem	r5, 256
.LBB109_16:                             // %strcmp.exit
	mov	r3, r2
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r2
	rem	r4, 4
	div	r4, 2
	div	r2, 4
	mov	r2, [r2]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	div	r2, r4
	rem	r2, 256
	je	r5, r2, .LBB109_25
	jmp	.LBB109_17
.LBB109_17:
	jnz	r1, .LBB109_19
	jmp	.LBB109_18
.LBB109_18:
	mov	r0, x1
	div	r0, 4
	mov	r0, [r0]
	mov	r2, 7233902
	je	r0, r2, .LBB109_25
	jmp	.LBB109_19
.LBB109_19:
	mov	r6, mcasm_static_5f339c1c547c65826c99b86c51aa66cc
	mov	r2, mcasm_static_5f339c1c547c65826c99b86c51aa66cc
	mul	r2, 4
	mov	r3, r0
	rem	r3, 256
	mov	r5, 0
	jz	r3, .LBB109_24
	jmp	.LBB109_20
.LBB109_20:                             // %.preheader.i4.preheader
	mul	r6, 4
	mov	r3, x1
add	r3, 1
	mov	r4, r0
	mov	r2, r6
.LBB109_21:                             // %.preheader.i4
                                        // =>This Inner Loop Header: Depth=1
	mov	r5, r2
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r2
	rem	r6, 4
	div	r6, 2
	mov	r7, r2
	div	r7, 4
	mov	r7, [r7]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r7, r6
	rem	r7, 256
	mov	r6, r4
	rem	r6, 256
	mov	r5, r4
	jne	r6, r7, .LBB109_23
	jmp	.LBB109_22
.LBB109_22:                             //   in Loop: Header=BB109_21 Depth=1
	mov	r5, r3
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r3
	rem	r6, 4
	div	r6, 2
	mul	r6, 65535
	mov	r4, r3
	div	r4, 4
	mov	r4, [r4]
add	r6, 1
	mul	r6, r5
add	r2, 1
	div	r4, r6
	rem	r4, 256
add	r3, 1
	mov	r5, 0
	jnz	r4, .LBB109_21
	jmp	.LBB109_23
.LBB109_23:
	rem	r5, 256
.LBB109_24:                             // %strcmp.exit6
	mov	r3, r2
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r2
	rem	r4, 4
	div	r4, 2
	div	r2, 4
	mov	r2, [r2]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	div	r2, r4
	rem	r2, 256
	jne	r5, r2, .LBB109_27
	jmp	.LBB109_25
.LBB109_25:                             // %strcmp.exit.thread
	mov	r1, x0
add	r1, 1
	mov	r0, x0
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r2, x0
	rem	r2, 4
	div	r2, 2
	mov	r3, x0
	div	r3, 4
	mov	r4, [r3]
	mul	r2, 65535
add	r2, 1
	mul	r2, r0
	mov	r0, 110
	mov	r5, r4
	div	r5, r2
	rem	r5, 256
	mov	r6, 110
	sub	r6, r5
	mul	r6, r2
	add	r6, r4
	mov	[r3], r6
	mov	r2, x0
add	r2, 2
	mov	r3, r1
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r1
	rem	r4, 4
	div	r4, 2
	div	r1, 4
	mov	r5, [r1]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	mov	r3, 97
	mov	r6, r5
	div	r6, r4
	rem	r6, 256
	sub	r3, r6
	mul	r3, r4
	add	r3, r5
	mov	[r1], r3
	mov	r1, x0
add	r1, 3
	mov	r3, r2
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r2
	rem	r4, 4
	div	r2, 4
	mov	r5, [r2]
	div	r4, 2
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	mov	r3, r5
	div	r3, r4
	rem	r3, 256
	sub	r0, r3
	mul	r0, r4
	add	r0, r5
	mov	[r2], r0
	mov	r0, r1
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r2, r1
	rem	r2, 4
	div	r2, 2
	div	r1, 4
	mov	r3, [r1]
	mul	r2, 65535
add	r2, 1
	mul	r2, r0
	mov	r0, 0
	mov	r4, r3
	div	r4, r2
	rem	r4, 256
	sub	r0, r4
	mul	r0, r2
	add	r0, r3
	mov	r2, -2147483023
	mov	[r1], r0
	jl	x5, r2, .LBB109_83
	jmp	.LBB109_26
.LBB109_26:
	mov	r0, x1
	call	free
	jmp	.LBB109_83
.LBB109_27:
	mov	r2, mcasm_static_bce6b3ce2d159fec8b82a3c0c07d4682
	mul	r2, 4
	mov	r4, r0
	mov	r3, x1
	jnz	r1, .LBB109_33
	jmp	.LBB109_28
.LBB109_28:
	mov	r0, x1
	div	r0, 4
	mov	r0, [r0]
	mov	r5, 1768320585
	mov	r4, r0
	mov	r3, x1
	jne	r0, r5, .LBB109_33
	jmp	.LBB109_29
.LBB109_29:                             // %.preheader5.i8.preheader
	mov	r2, mcasm_static_bce6b3ce2d159fec8b82a3c0c07d4682
	mul	r2, 4
	mov	r3, x1
.LBB109_30:                             // %.preheader5.i8
                                        // =>This Inner Loop Header: Depth=1
	mov	r4, r5
	rem	r4, 256
	mov	r6, r5
	div	r6, 256
	rem	r6, 256
	mov	r7, r5
	div	r7, 65536
	rem	r7, 256
	div	r5, 16777216
	rem	r5, 256
	mul	r5, r4
	mul	r5, r6
	mul	r5, r7
	jz	r5, .LBB109_47
	jmp	.LBB109_31
.LBB109_31:                             //   in Loop: Header=BB109_30 Depth=1
add	r3, 4
add	r2, 4
	mov	r4, r3
	div	r4, 4
	mov	r5, [r4]
	mov	r4, r2
	div	r4, 4
	mov	r4, [r4]
	je	r5, r4, .LBB109_30
	jmp	.LBB109_32
.LBB109_32:
	mov	r4, r5
.LBB109_33:
	mov	r6, r4
	rem	r6, 256
	mov	r5, 0
	jz	r6, .LBB109_38
	jmp	.LBB109_34
.LBB109_34:                             // %.preheader.i7.preheader
add	r3, 1
.LBB109_35:                             // %.preheader.i7
                                        // =>This Inner Loop Header: Depth=1
	mov	r5, r2
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r2
	rem	r6, 4
	div	r6, 2
	mov	r7, r2
	div	r7, 4
	mov	r7, [r7]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r7, r6
	rem	r7, 256
	mov	r6, r4
	rem	r6, 256
	mov	r5, r4
	jne	r6, r7, .LBB109_37
	jmp	.LBB109_36
.LBB109_36:                             //   in Loop: Header=BB109_35 Depth=1
	mov	r5, r3
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r3
	rem	r6, 4
	div	r6, 2
	mul	r6, 65535
	mov	r4, r3
	div	r4, 4
	mov	r4, [r4]
add	r6, 1
	mul	r6, r5
add	r2, 1
	div	r4, r6
	rem	r4, 256
add	r3, 1
	mov	r5, 0
	jnz	r4, .LBB109_35
	jmp	.LBB109_37
.LBB109_37:
	rem	r5, 256
.LBB109_38:                             // %strcmp.exit9
	mov	r3, r2
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r2
	rem	r4, 4
	div	r4, 2
	div	r2, 4
	mov	r2, [r2]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	div	r2, r4
	rem	r2, 256
	je	r5, r2, .LBB109_47
	jmp	.LBB109_39
.LBB109_39:
	jnz	r1, .LBB109_41
	jmp	.LBB109_40
.LBB109_40:
	mov	r0, x1
	div	r0, 4
	mov	r0, [r0]
	mov	r2, 6712937
	je	r0, r2, .LBB109_47
	jmp	.LBB109_41
.LBB109_41:
	mov	r6, mcasm_static_a2e9d3ee7c5bfc30424be8b780b9f6c5
	mov	r2, mcasm_static_a2e9d3ee7c5bfc30424be8b780b9f6c5
	mul	r2, 4
	mov	r3, r0
	rem	r3, 256
	mov	r5, 0
	jz	r3, .LBB109_46
	jmp	.LBB109_42
.LBB109_42:                             // %.preheader.i10.preheader
	mul	r6, 4
	mov	r3, x1
add	r3, 1
	mov	r4, r0
	mov	r2, r6
.LBB109_43:                             // %.preheader.i10
                                        // =>This Inner Loop Header: Depth=1
	mov	r5, r2
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r2
	rem	r6, 4
	div	r6, 2
	mov	r7, r2
	div	r7, 4
	mov	r7, [r7]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r7, r6
	rem	r7, 256
	mov	r6, r4
	rem	r6, 256
	mov	r5, r4
	jne	r6, r7, .LBB109_45
	jmp	.LBB109_44
.LBB109_44:                             //   in Loop: Header=BB109_43 Depth=1
	mov	r5, r3
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r3
	rem	r6, 4
	div	r6, 2
	mul	r6, 65535
	mov	r4, r3
	div	r4, 4
	mov	r4, [r4]
add	r6, 1
	mul	r6, r5
add	r2, 1
	div	r4, r6
	rem	r4, 256
add	r3, 1
	mov	r5, 0
	jnz	r4, .LBB109_43
	jmp	.LBB109_45
.LBB109_45:
	rem	r5, 256
.LBB109_46:                             // %strcmp.exit12
	mov	r3, r2
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r2
	rem	r4, 4
	div	r4, 2
	div	r2, 4
	mov	r2, [r2]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	div	r2, r4
	rem	r2, 256
	jne	r5, r2, .LBB109_49
	jmp	.LBB109_47
.LBB109_47:                             // %strcmp.exit9.thread
	mov	r0, x0
add	r0, 1
	mov	r1, x0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, x0
	rem	r2, 4
	div	r2, 2
	mov	r3, x0
	div	r3, 4
	mov	r4, [r3]
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	mov	r1, 105
	mov	r5, r4
	div	r5, r2
	rem	r5, 256
	sub	r1, r5
	mul	r1, r2
	add	r1, r4
	mov	[r3], r1
	mov	r1, x0
add	r1, 2
	mov	r2, r0
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r0
	rem	r3, 4
	div	r3, 2
	div	r0, 4
	mov	r4, [r0]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	mov	r2, 110
	mov	r5, r4
	div	r5, r3
	rem	r5, 256
	sub	r2, r5
	mul	r2, r3
	add	r2, r4
	mov	[r0], r2
	mov	r0, x0
add	r0, 3
	mov	r2, r1
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r1
	rem	r3, 4
	div	r3, 2
	div	r1, 4
	mov	r4, [r1]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	mov	r2, 102
	mov	r5, r4
	div	r5, r3
	rem	r5, 256
	sub	r2, r5
	mul	r2, r3
	add	r2, r4
	mov	[r1], r2
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, r0
	rem	r2, 4
	div	r2, 2
	div	r0, 4
	mov	r3, [r0]
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	mov	r1, 0
	mov	r4, r3
	div	r4, r2
	rem	r4, 256
	sub	r1, r4
	mul	r1, r2
	add	r1, r3
	mov	r2, -2147483023
	mov	[r0], r1
	jl	x5, r2, .LBB109_83
	jmp	.LBB109_48
.LBB109_48:
	mov	r0, x1
	call	free
	jmp	.LBB109_83
.LBB109_49:
	mov	r2, mcasm_static_7601f0ef9bca0b9a86bb0880c4f62112
	mul	r2, 4
	mov	r4, r0
	mov	r3, x1
	jnz	r1, .LBB109_55
	jmp	.LBB109_50
.LBB109_50:
	mov	r0, x1
	div	r0, 4
	mov	r0, [r0]
	mov	r5, 1718503725
	mov	r4, r0
	mov	r3, x1
	jne	r0, r5, .LBB109_55
	jmp	.LBB109_51
.LBB109_51:                             // %.preheader5.i15.preheader
	mov	r2, mcasm_static_7601f0ef9bca0b9a86bb0880c4f62112
	mul	r2, 4
	mov	r3, x1
.LBB109_52:                             // %.preheader5.i15
                                        // =>This Inner Loop Header: Depth=1
	mov	r4, r5
	rem	r4, 256
	mov	r6, r5
	div	r6, 256
	rem	r6, 256
	mov	r7, r5
	div	r7, 65536
	rem	r7, 256
	div	r5, 16777216
	rem	r5, 256
	mul	r5, r4
	mul	r5, r6
	mul	r5, r7
	jz	r5, .LBB109_73
	jmp	.LBB109_53
.LBB109_53:                             //   in Loop: Header=BB109_52 Depth=1
add	r3, 4
add	r2, 4
	mov	r4, r3
	div	r4, 4
	mov	r5, [r4]
	mov	r4, r2
	div	r4, 4
	mov	r4, [r4]
	je	r5, r4, .LBB109_52
	jmp	.LBB109_54
.LBB109_54:
	mov	r4, r5
.LBB109_55:
	mov	r6, r4
	rem	r6, 256
	mov	r5, 0
	jz	r6, .LBB109_60
	jmp	.LBB109_56
.LBB109_56:                             // %.preheader.i14.preheader
add	r3, 1
.LBB109_57:                             // %.preheader.i14
                                        // =>This Inner Loop Header: Depth=1
	mov	r5, r2
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r2
	rem	r6, 4
	div	r6, 2
	mov	r7, r2
	div	r7, 4
	mov	r7, [r7]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r7, r6
	rem	r7, 256
	mov	r6, r4
	rem	r6, 256
	mov	r5, r4
	jne	r6, r7, .LBB109_59
	jmp	.LBB109_58
.LBB109_58:                             //   in Loop: Header=BB109_57 Depth=1
	mov	r5, r3
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r3
	rem	r6, 4
	div	r6, 2
	mul	r6, 65535
	mov	r4, r3
	div	r4, 4
	mov	r4, [r4]
add	r6, 1
	mul	r6, r5
add	r2, 1
	div	r4, r6
	rem	r4, 256
add	r3, 1
	mov	r5, 0
	jnz	r4, .LBB109_57
	jmp	.LBB109_59
.LBB109_59:
	rem	r5, 256
.LBB109_60:                             // %strcmp.exit16
	mov	r3, r2
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r2
	rem	r4, 4
	div	r4, 2
	div	r2, 4
	mov	r2, [r2]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	div	r2, r4
	rem	r2, 256
	je	r5, r2, .LBB109_73
	jmp	.LBB109_61
.LBB109_61:
	mov	r2, mcasm_static_27a62d0ba77357b7c49a10c587cb217e
	mul	r2, 4
	mov	r3, x1
	jnz	r1, .LBB109_67
	jmp	.LBB109_62
.LBB109_62:
	mov	r0, x1
	div	r0, 4
	mov	r0, [r0]
	mov	r1, 1718511917
	mov	r3, x1
	jne	r0, r1, .LBB109_67
	jmp	.LBB109_63
.LBB109_63:                             // %.preheader5.i18.preheader
	mov	r2, mcasm_static_27a62d0ba77357b7c49a10c587cb217e
	mul	r2, 4
	mov	r3, x1
.LBB109_64:                             // %.preheader5.i18
                                        // =>This Inner Loop Header: Depth=1
	mov	r0, r1
	rem	r0, 256
	mov	r4, r1
	div	r4, 256
	rem	r4, 256
	mov	r5, r1
	div	r5, 65536
	rem	r5, 256
	div	r1, 16777216
	rem	r1, 256
	mul	r1, r0
	mul	r1, r4
	mul	r1, r5
	jz	r1, .LBB109_73
	jmp	.LBB109_65
.LBB109_65:                             //   in Loop: Header=BB109_64 Depth=1
add	r3, 4
add	r2, 4
	mov	r0, r3
	div	r0, 4
	mov	r1, [r0]
	mov	r0, r2
	div	r0, 4
	mov	r0, [r0]
	je	r1, r0, .LBB109_64
	jmp	.LBB109_66
.LBB109_66:
	mov	r0, r1
.LBB109_67:
	mov	r4, r0
	rem	r4, 256
	mov	r1, 0
	jz	r4, .LBB109_72
	jmp	.LBB109_68
.LBB109_68:                             // %.preheader.i17.preheader
add	r3, 1
.LBB109_69:                             // %.preheader.i17
                                        // =>This Inner Loop Header: Depth=1
	mov	r1, r2
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r4, r2
	rem	r4, 4
	div	r4, 2
	mov	r5, r2
	div	r5, 4
	mov	r5, [r5]
	mul	r4, 65535
add	r4, 1
	mul	r4, r1
	div	r5, r4
	rem	r5, 256
	mov	r4, r0
	rem	r4, 256
	mov	r1, r0
	jne	r4, r5, .LBB109_71
	jmp	.LBB109_70
.LBB109_70:                             //   in Loop: Header=BB109_69 Depth=1
	mov	r1, r3
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r4, r3
	rem	r4, 4
	div	r4, 2
	mul	r4, 65535
	mov	r0, r3
	div	r0, 4
	mov	r0, [r0]
add	r4, 1
	mul	r4, r1
add	r2, 1
	div	r0, r4
	rem	r0, 256
add	r3, 1
	mov	r1, 0
	jnz	r0, .LBB109_69
	jmp	.LBB109_71
.LBB109_71:
	rem	r1, 256
.LBB109_72:                             // %strcmp.exit19
	mov	r0, r2
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r3, r2
	rem	r3, 4
	div	r3, 2
	div	r2, 4
	mov	r2, [r2]
	mul	r3, 65535
add	r3, 1
	mul	r3, r0
	div	r2, r3
	rem	r2, 256
	jne	r1, r2, .LBB109_75
	jmp	.LBB109_73
.LBB109_73:                             // %strcmp.exit16.thread
	mov	r0, x0
add	r0, 1
	mov	r1, x0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, x0
	rem	r2, 4
	div	r2, 2
	mov	r3, x0
	div	r3, 4
	mov	r4, [r3]
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	mov	r1, 45
	mov	r5, r4
	div	r5, r2
	rem	r5, 256
	sub	r1, r5
	mul	r1, r2
	add	r1, r4
	mov	[r3], r1
	mov	r1, x0
add	r1, 2
	mov	r2, r0
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r0
	rem	r3, 4
	div	r3, 2
	div	r0, 4
	mov	r4, [r0]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	mov	r2, 105
	mov	r5, r4
	div	r5, r3
	rem	r5, 256
	sub	r2, r5
	mul	r2, r3
	add	r2, r4
	mov	[r0], r2
	mov	r0, x0
add	r0, 3
	mov	r2, r1
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r1
	rem	r3, 4
	div	r3, 2
	div	r1, 4
	mov	r4, [r1]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	mov	r2, 110
	mov	r5, r4
	div	r5, r3
	rem	r5, 256
	sub	r2, r5
	mul	r2, r3
	add	r2, r4
	mov	[r1], r2
	mov	r1, x0
add	r1, 4
	mov	r2, r0
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r0
	rem	r3, 4
	div	r3, 2
	div	r0, 4
	mov	r4, [r0]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	mov	r2, 102
	mov	r5, r4
	div	r5, r3
	rem	r5, 256
	sub	r2, r5
	mul	r2, r3
	add	r2, r4
	mov	[r0], r2
	mov	r0, r1
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r2, r1
	rem	r2, 4
	div	r2, 2
	div	r1, 4
	mov	r3, [r1]
	mul	r2, 65535
add	r2, 1
	mul	r2, r0
	mov	r0, 0
	mov	r4, r3
	div	r4, r2
	rem	r4, 256
	sub	r0, r4
	mul	r0, r2
	add	r0, r3
	mov	r2, -2147483023
	mov	[r1], r0
	jl	x5, r2, .LBB109_83
	jmp	.LBB109_74
.LBB109_74:
	mov	r0, x1
	call	free
	jmp	.LBB109_83
.LBB109_75:
	mov	r1, rsp
	mul	r1, 4
	mov	r0, x1
	call	parse_exp10
	jnz	rax, .LBB109_81
	jmp	.LBB109_76
.LBB109_76:
	mov	r0, [rsp]
	mov	r1, -4
	jl	r0, r1, .LBB109_81
	jmp	.LBB109_77
.LBB109_77:
	jge	r0, x7, .LBB109_81
	jmp	.LBB109_78
.LBB109_78:
	sub	x7, r0
add	x7, -1
	inline execute store success score r2 vm_regs unless score x7 vm_regs matches ..0
	mul	r2, x7
	mov	r0, x4
	mov	r1, x3
	mov	r3, x1
	call	d2fixed_buffered_n
	mov	r0, rax
add	r0, -2147483648
	jl	r0, x2, .LBB109_80
	jmp	.LBB109_79
.LBB109_79:
	mov	rax, x6
.LBB109_80:
	add	rax, x1
	mov	r0, rax
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r1, rax
	rem	r1, 4
	div	r1, 2
	div	rax, 4
	mov	r2, [rax]
	mul	r1, 65535
add	r1, 1
	mul	r1, r0
	mov	r0, 0
	mov	r3, r2
	div	r3, r1
	rem	r3, 256
	sub	r0, r3
	mul	r0, r1
	add	r0, r2
	mov	[rax], r0
.LBB109_81:
	mov	r0, x1
	call	trim_trailing_zeros_g
	mov	r0, x1
	call	strlen
add	rax, 1
	mov	r0, x0
	mov	r1, x1
	mov	r2, rax
	call	memcpy
	mov	r0, -2147483023
	jl	x5, r0, .LBB109_83
	jmp	.LBB109_82
.LBB109_82:
	mov	r0, x1
	call	free
.LBB109_83:
	mov	rax, x0
	mov	x7, [rsp+257]
	mov	x6, [rsp+258]
	mov	x5, [rsp+259]
	mov	x4, [rsp+260]
	mov	x3, [rsp+261]
	mov	x2, [rsp+262]
	mov	x1, [rsp+263]
	mov	x0, [rsp+264]
add	rsp, 265
	ret
// -- End function
// -- Begin function parse_exp10
parse_exp10:                            // @parse_exp10
// %bb.0:
	mov	r2, r0
	rem	r2, 4
	mov	r3, r0
	jz	r2, .LBB110_2
	jmp	.LBB110_1
.LBB110_1:                              // %.preheader12.preheader
	mov	r4, r0
add	r4, 1
	mov	r5, 101
	mov	r3, r0
	jmp	.LBB110_4
.LBB110_2:                              // %.loopexit9.i
	mov	r4, r3
	div	r4, 4
	mov	r4, [r4]
	mov	r5, r4
	rem	r5, 256
	mov	r6, r4
	div	r6, 256
	rem	r6, 256
	mov	r7, r4
	div	r7, 65536
	rem	r7, 256
	mov	t0, r4
	div	t0, 16777216
	rem	t0, 256
	mul	t0, r5
	mul	t0, r6
	mul	t0, r7
	jz	t0, .LBB110_9
	jmp	.LBB110_3
.LBB110_3:                              // %.preheader5.i.preheader
	mov	r5, 1701143909
	jmp	.LBB110_7
.LBB110_4:                              // %.preheader12
                                        // =>This Inner Loop Header: Depth=1
	mov	r7, r3
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r3
	rem	t0, 4
	div	t0, 2
	mov	r6, r3
	div	r6, 4
	mov	r6, [r6]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	div	r6, t0
	rem	r6, 256
	jz	r6, .LBB110_12
	jmp	.LBB110_5
.LBB110_5:                              // %.preheader12
                                        //   in Loop: Header=BB110_4 Depth=1
	je	r6, r5, .LBB110_27
	jmp	.LBB110_6
.LBB110_6:                              //   in Loop: Header=BB110_4 Depth=1
add	r3, 1
	mov	r6, r4
	rem	r6, 4
add	r4, 1
	jz	r6, .LBB110_2
	jmp	.LBB110_4
.LBB110_7:                              // %.preheader5.i
                                        // =>This Inner Loop Header: Depth=1
	mov	t4, r4
	mov	t5, r5
	call	__mcasm_and_255
	mov	r6, rax
	add	r6, r6
	sub	r4, r6
add	r4, 1701143909
	mov	r6, r4
	rem	r6, 256
	mov	r7, r4
	div	r7, 256
	rem	r7, 256
	mov	t0, r4
	div	t0, 65536
	rem	t0, 256
	div	r4, 16777216
	rem	r4, 256
	mul	r4, r6
	mul	r4, r7
	mul	r4, t0
	jz	r4, .LBB110_9
	jmp	.LBB110_8
.LBB110_8:                              //   in Loop: Header=BB110_7 Depth=1
add	r3, 4
	mov	r4, r3
	div	r4, 4
	mov	r4, [r4]
	mov	r6, r4
	rem	r6, 256
	mov	r7, r4
	div	r7, 256
	rem	r7, 256
	mov	t0, r4
	div	t0, 65536
	rem	t0, 256
	mov	t1, r4
	div	t1, 16777216
	rem	t1, 256
	mul	t1, r6
	mul	t1, r7
	mul	t1, t0
	jnz	t1, .LBB110_7
	jmp	.LBB110_9
.LBB110_9:                              // %.loopexit6.i.preheader
add	r3, -1
	mov	r4, 101
.LBB110_10:                             // %.loopexit6.i
                                        // =>This Inner Loop Header: Depth=1
add	r3, 1
	mov	r6, r3
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r3
	rem	r7, 4
	div	r7, 2
	mov	r5, r3
	div	r5, 4
	mov	r5, [r5]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	div	r5, r7
	rem	r5, 256
	je	r5, r4, .LBB110_26
	jmp	.LBB110_11
.LBB110_11:                             // %.loopexit6.i
                                        //   in Loop: Header=BB110_10 Depth=1
	jnz	r5, .LBB110_10
	jmp	.LBB110_12
.LBB110_12:                             // %.loopexit
	jz	r2, .LBB110_14
	jmp	.LBB110_13
.LBB110_13:                             // %.preheader7.preheader
	mov	r2, r0
add	r2, 1
	mov	r3, 69
	jmp	.LBB110_16
.LBB110_14:                             // %.loopexit9.i2
	mov	r2, r0
	div	r2, 4
	mov	r2, [r2]
	mov	r3, r2
	rem	r3, 256
	mov	r4, r2
	div	r4, 256
	rem	r4, 256
	mov	r5, r2
	div	r5, 65536
	rem	r5, 256
	mov	r6, r2
	div	r6, 16777216
	rem	r6, 256
	mul	r6, r3
	mul	r6, r4
	mul	r6, r5
	jz	r6, .LBB110_21
	jmp	.LBB110_15
.LBB110_15:                             // %.preheader5.i3.preheader
	mov	r3, 1162167621
	jmp	.LBB110_19
.LBB110_16:                             // %.preheader7
                                        // =>This Inner Loop Header: Depth=1
	mov	r5, r0
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r0
	rem	r6, 4
	div	r6, 2
	mov	r4, r0
	div	r4, 4
	mov	r4, [r4]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r4, r6
	rem	r4, 256
	jz	r4, .LBB110_37
	jmp	.LBB110_17
.LBB110_17:                             // %.preheader7
                                        //   in Loop: Header=BB110_16 Depth=1
	je	r4, r3, .LBB110_25
	jmp	.LBB110_18
.LBB110_18:                             //   in Loop: Header=BB110_16 Depth=1
add	r0, 1
	mov	r4, r2
	rem	r4, 4
add	r2, 1
	jz	r4, .LBB110_14
	jmp	.LBB110_16
.LBB110_19:                             // %.preheader5.i3
                                        // =>This Inner Loop Header: Depth=1
	mov	t4, r2
	mov	t5, r3
	call	__mcasm_and_255
	mov	r4, rax
	add	r4, r4
	sub	r2, r4
add	r2, 1162167621
	mov	r4, r2
	rem	r4, 256
	mov	r5, r2
	div	r5, 256
	rem	r5, 256
	mov	r6, r2
	div	r6, 65536
	rem	r6, 256
	div	r2, 16777216
	rem	r2, 256
	mul	r2, r4
	mul	r2, r5
	mul	r2, r6
	jz	r2, .LBB110_21
	jmp	.LBB110_20
.LBB110_20:                             //   in Loop: Header=BB110_19 Depth=1
add	r0, 4
	mov	r2, r0
	div	r2, 4
	mov	r2, [r2]
	mov	r4, r2
	rem	r4, 256
	mov	r5, r2
	div	r5, 256
	rem	r5, 256
	mov	r6, r2
	div	r6, 65536
	rem	r6, 256
	mov	r7, r2
	div	r7, 16777216
	rem	r7, 256
	mul	r7, r4
	mul	r7, r5
	mul	r7, r6
	jnz	r7, .LBB110_19
	jmp	.LBB110_21
.LBB110_21:                             // %.loopexit6.i4.preheader
add	r0, -1
	mov	r2, 69
.LBB110_22:                             // %.loopexit6.i4
                                        // =>This Inner Loop Header: Depth=1
add	r0, 1
	mov	r4, r0
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r0
	rem	r5, 4
	div	r5, 2
	mov	r3, r0
	div	r3, 4
	mov	r3, [r3]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	r3, r5
	rem	r3, 256
	jz	r3, .LBB110_36
	jmp	.LBB110_23
.LBB110_23:                             // %.loopexit6.i4
                                        //   in Loop: Header=BB110_22 Depth=1
	jne	r3, r2, .LBB110_22
	jmp	.LBB110_24
.LBB110_24:                             // %strchr.exit.loopexit
	jmp	.LBB110_28
.LBB110_25:                             // %strchr.exit.loopexit2
	jmp	.LBB110_28
.LBB110_26:                             // %strchr.exit.loopexit3
	mov	r0, r3
	jmp	.LBB110_28
.LBB110_27:                             // %strchr.exit.loopexit5
	mov	r0, r3
.LBB110_28:                             // %strchr.exit
	mov	r2, r0
add	r2, 1
	mov	r3, r2
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r5, r2
	rem	r5, 4
	div	r5, 2
	mov	r4, r2
	div	r4, 4
	mov	r4, [r4]
	mul	r5, 65535
add	r5, 1
	mul	r5, r3
	div	r4, r5
	rem	r4, 256
	mov	r3, 45
	je	r4, r3, .LBB110_31
	jmp	.LBB110_29
.LBB110_29:                             // %strchr.exit
	mov	r5, 43
	mov	r3, 1
	jne	r4, r5, .LBB110_32
	jmp	.LBB110_30
.LBB110_30:
add	r0, 2
	mov	r2, r0
	jmp	.LBB110_32
.LBB110_31:
add	r0, 2
	mov	r3, -1
	mov	r2, r0
.LBB110_32:
	mov	r0, r2
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r5, r2
	rem	r5, 4
	div	r5, 2
	mov	r4, r2
	div	r4, 4
	mov	r4, [r4]
	mul	r5, 65535
add	r5, 1
	mul	r5, r0
	div	r4, r5
	rem	r4, 256
	mov	r0, r4
add	r0, -58
	rem	r0, 256
add	r0, -2147483648
	mov	r5, -2147483402
	mov	rax, -1
	jl	r0, r5, .LBB110_38
	jmp	.LBB110_33
.LBB110_33:                             // %.preheader.preheader
add	r2, 1
	mov	r0, 0
	mov	r5, -2147483638
.LBB110_34:                             // %.preheader
                                        // =>This Inner Loop Header: Depth=1
add	r4, -48
	rem	r4, 256
	mov	r6, r0
	mov	r0, r4
	mov	r7, r2
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r2
	rem	t0, 4
	div	t0, 2
	mov	r4, r2
	div	r4, 4
	mov	r4, [r4]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	div	r4, t0
	mul	r6, 10
	rem	r4, 256
	add	r0, r6
	mov	r6, r4
add	r6, -48
	rem	r6, 256
add	r6, -2147483648
add	r2, 1
	jl	r6, r5, .LBB110_34
	jmp	.LBB110_35
.LBB110_35:
	mul	r0, r3
	div	r1, 4
	mov	[r1], r0
	mov	rax, 0
	jmp	.LBB110_38
.LBB110_36:                             // %strchr.exit5.thread.loopexit
	mov	rax, -1
	jmp	.LBB110_38
.LBB110_37:                             // %strchr.exit5.thread.loopexit1
	mov	rax, -1
.LBB110_38:                             // %strchr.exit5.thread
	ret
// -- End function
// -- Begin function trim_trailing_zeros_g
trim_trailing_zeros_g:                  // @trim_trailing_zeros_g
// %bb.0:
	mov	r2, r0
	rem	r2, 4
	mov	r1, r0
	jz	r2, .LBB111_2
	jmp	.LBB111_1
.LBB111_1:                              // %.preheader31.preheader
	mov	r3, r0
add	r3, 1
	mov	r4, 101
	mov	r1, r0
	jmp	.LBB111_4
.LBB111_2:                              // %.loopexit9.i
	mov	r3, r1
	div	r3, 4
	mov	r3, [r3]
	mov	r4, r3
	rem	r4, 256
	mov	r5, r3
	div	r5, 256
	rem	r5, 256
	mov	r6, r3
	div	r6, 65536
	rem	r6, 256
	mov	r7, r3
	div	r7, 16777216
	rem	r7, 256
	mul	r7, r4
	mul	r7, r5
	mul	r7, r6
	jz	r7, .LBB111_9
	jmp	.LBB111_3
.LBB111_3:                              // %.preheader5.i.preheader
	mov	r4, 1701143909
	jmp	.LBB111_7
.LBB111_4:                              // %.preheader31
                                        // =>This Inner Loop Header: Depth=1
	mov	r6, r1
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r1
	rem	r7, 4
	div	r7, 2
	mov	r5, r1
	div	r5, 4
	mov	r5, [r5]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	div	r5, r7
	rem	r5, 256
	jz	r5, .LBB111_12
	jmp	.LBB111_5
.LBB111_5:                              // %.preheader31
                                        //   in Loop: Header=BB111_4 Depth=1
	je	r5, r4, .LBB111_37
	jmp	.LBB111_6
.LBB111_6:                              //   in Loop: Header=BB111_4 Depth=1
add	r1, 1
	mov	r5, r3
	rem	r5, 4
add	r3, 1
	jz	r5, .LBB111_2
	jmp	.LBB111_4
.LBB111_7:                              // %.preheader5.i
                                        // =>This Inner Loop Header: Depth=1
	mov	t4, r3
	mov	t5, r4
	call	__mcasm_and_255
	mov	r5, rax
	add	r5, r5
	sub	r3, r5
add	r3, 1701143909
	mov	r5, r3
	rem	r5, 256
	mov	r6, r3
	div	r6, 256
	rem	r6, 256
	mov	r7, r3
	div	r7, 65536
	rem	r7, 256
	div	r3, 16777216
	rem	r3, 256
	mul	r3, r5
	mul	r3, r6
	mul	r3, r7
	jz	r3, .LBB111_9
	jmp	.LBB111_8
.LBB111_8:                              //   in Loop: Header=BB111_7 Depth=1
add	r1, 4
	mov	r3, r1
	div	r3, 4
	mov	r3, [r3]
	mov	r5, r3
	rem	r5, 256
	mov	r6, r3
	div	r6, 256
	rem	r6, 256
	mov	r7, r3
	div	r7, 65536
	rem	r7, 256
	mov	t0, r3
	div	t0, 16777216
	rem	t0, 256
	mul	t0, r5
	mul	t0, r6
	mul	t0, r7
	jnz	t0, .LBB111_7
	jmp	.LBB111_9
.LBB111_9:                              // %.loopexit6.i.preheader
add	r1, -1
	mov	r3, 101
.LBB111_10:                             // %.loopexit6.i
                                        // =>This Inner Loop Header: Depth=1
add	r1, 1
	mov	r5, r1
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r1
	rem	r6, 4
	div	r6, 2
	mov	r4, r1
	div	r4, 4
	mov	r4, [r4]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r4, r6
	rem	r4, 256
	je	r4, r3, .LBB111_36
	jmp	.LBB111_11
.LBB111_11:                             // %.loopexit6.i
                                        //   in Loop: Header=BB111_10 Depth=1
	jnz	r4, .LBB111_10
	jmp	.LBB111_12
.LBB111_12:                             // %.loopexit29
	mov	r1, r0
	jz	r2, .LBB111_14
	jmp	.LBB111_13
.LBB111_13:                             // %.preheader25.preheader
	mov	r3, r0
add	r3, 1
	mov	r4, 69
	mov	r1, r0
	jmp	.LBB111_16
.LBB111_14:                             // %.loopexit9.i5
	mov	r3, r1
	div	r3, 4
	mov	r3, [r3]
	mov	r4, r3
	rem	r4, 256
	mov	r5, r3
	div	r5, 256
	rem	r5, 256
	mov	r6, r3
	div	r6, 65536
	rem	r6, 256
	mov	r7, r3
	div	r7, 16777216
	rem	r7, 256
	mul	r7, r4
	mul	r7, r5
	mul	r7, r6
	jz	r7, .LBB111_21
	jmp	.LBB111_15
.LBB111_15:                             // %.preheader5.i6.preheader
	mov	r4, 1162167621
	jmp	.LBB111_19
.LBB111_16:                             // %.preheader25
                                        // =>This Inner Loop Header: Depth=1
	mov	r6, r1
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r1
	rem	r7, 4
	div	r7, 2
	mov	r5, r1
	div	r5, 4
	mov	r5, [r5]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	div	r5, r7
	rem	r5, 256
	jz	r5, .LBB111_24
	jmp	.LBB111_17
.LBB111_17:                             // %.preheader25
                                        //   in Loop: Header=BB111_16 Depth=1
	je	r5, r4, .LBB111_35
	jmp	.LBB111_18
.LBB111_18:                             //   in Loop: Header=BB111_16 Depth=1
add	r1, 1
	mov	r5, r3
	rem	r5, 4
add	r3, 1
	jz	r5, .LBB111_14
	jmp	.LBB111_16
.LBB111_19:                             // %.preheader5.i6
                                        // =>This Inner Loop Header: Depth=1
	mov	t4, r3
	mov	t5, r4
	call	__mcasm_and_255
	mov	r5, rax
	add	r5, r5
	sub	r3, r5
add	r3, 1162167621
	mov	r5, r3
	rem	r5, 256
	mov	r6, r3
	div	r6, 256
	rem	r6, 256
	mov	r7, r3
	div	r7, 65536
	rem	r7, 256
	div	r3, 16777216
	rem	r3, 256
	mul	r3, r5
	mul	r3, r6
	mul	r3, r7
	jz	r3, .LBB111_21
	jmp	.LBB111_20
.LBB111_20:                             //   in Loop: Header=BB111_19 Depth=1
add	r1, 4
	mov	r3, r1
	div	r3, 4
	mov	r3, [r3]
	mov	r5, r3
	rem	r5, 256
	mov	r6, r3
	div	r6, 256
	rem	r6, 256
	mov	r7, r3
	div	r7, 65536
	rem	r7, 256
	mov	t0, r3
	div	t0, 16777216
	rem	t0, 256
	mul	t0, r5
	mul	t0, r6
	mul	t0, r7
	jnz	t0, .LBB111_19
	jmp	.LBB111_21
.LBB111_21:                             // %.loopexit6.i7.preheader
add	r1, -1
	mov	r3, 69
.LBB111_22:                             // %.loopexit6.i7
                                        // =>This Inner Loop Header: Depth=1
add	r1, 1
	mov	r5, r1
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r1
	rem	r6, 4
	div	r6, 2
	mov	r4, r1
	div	r4, 4
	mov	r4, [r4]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r4, r6
	rem	r4, 256
	je	r4, r3, .LBB111_34
	jmp	.LBB111_23
.LBB111_23:                             // %.loopexit6.i7
                                        //   in Loop: Header=BB111_22 Depth=1
	jnz	r4, .LBB111_22
	jmp	.LBB111_24
.LBB111_24:                             // %.loopexit
	mov	r3, r0
	jz	r2, .LBB111_29
	jmp	.LBB111_25
.LBB111_25:
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r3, r2
	div	r3, 2
	mov	r4, r0
	div	r4, 4
	mov	r4, [r4]
	mul	r3, 65535
add	r3, 1
	mul	r3, r1
	div	r4, r3
	rem	r4, 256
	mov	r1, r0
	jz	r4, .LBB111_33
	jmp	.LBB111_26
.LBB111_26:                             // %.preheader1.i.preheader
	mov	r3, r0
add	r3, 1
	mov	r1, r0
	jmp	.LBB111_28
.LBB111_27:                             //   in Loop: Header=BB111_28 Depth=1
	mov	r4, r3
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r3
	rem	r5, 4
	div	r5, 2
	mov	r6, r3
	div	r6, 4
	mov	r6, [r6]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	r6, r5
	rem	r6, 256
add	r3, 1
	jz	r6, .LBB111_33
	jmp	.LBB111_28
.LBB111_28:                             // %.preheader1.i
                                        // =>This Inner Loop Header: Depth=1
add	r1, 1
	mov	r4, r1
	rem	r4, 4
	jnz	r4, .LBB111_27
	jmp	.LBB111_29
.LBB111_29:                             // %.loopexit.i.preheader
	mov	r4, r3
add	r4, -1
.LBB111_30:                             // %.loopexit.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r1, r3
	div	r1, 4
	mov	r5, [r1]
	mov	r1, r4
	mov	r6, r5
	rem	r6, 256
	mov	r7, r5
	div	r7, 256
	rem	r7, 256
	mov	t0, r5
	div	t0, 65536
	rem	t0, 256
	div	r5, 16777216
	rem	r5, 256
	mul	r5, r6
	mul	r5, r7
	mul	r5, t0
add	r3, 4
add	r4, 4
	jnz	r5, .LBB111_30
	jmp	.LBB111_31
.LBB111_31:                             // %.preheader.i.preheader
	mov	r4, -4
.LBB111_32:                             // %.preheader.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r5, r3
	add	r5, r4
	mov	r6, r5
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r5
	rem	r7, 4
	div	r7, 2
	div	r5, 4
	mov	r5, [r5]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	div	r5, r7
	rem	r5, 256
add	r1, 1
add	r4, 1
	jnz	r5, .LBB111_32
	jmp	.LBB111_33
.LBB111_33:                             // %strlen.exit
	jmp	.LBB111_38
.LBB111_34:                             // %strchr.exit.loopexit
	jmp	.LBB111_38
.LBB111_35:                             // %strchr.exit.loopexit4
	jmp	.LBB111_38
.LBB111_36:                             // %strchr.exit.loopexit5
	jmp	.LBB111_38
.LBB111_37:                             // %strchr.exit.loopexit7
.LBB111_38:                             // %strchr.exit
	jz	r2, .LBB111_40
	jmp	.LBB111_39
.LBB111_39:                             // %.preheader.preheader
	mov	r2, r0
add	r2, 1
	mov	r3, 46
	jmp	.LBB111_42
.LBB111_40:                             // %.loopexit9.i9
	mov	r2, r0
	div	r2, 4
	mov	r2, [r2]
	mov	r3, r2
	rem	r3, 256
	mov	r4, r2
	div	r4, 256
	rem	r4, 256
	mov	r5, r2
	div	r5, 65536
	rem	r5, 256
	mov	r6, r2
	div	r6, 16777216
	rem	r6, 256
	mul	r6, r3
	mul	r6, r4
	mul	r6, r5
	jz	r6, .LBB111_47
	jmp	.LBB111_41
.LBB111_41:                             // %.preheader5.i10.preheader
	mov	r3, 774778414
	jmp	.LBB111_45
.LBB111_42:                             // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r5, r0
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r0
	rem	r6, 4
	div	r6, 2
	mov	r4, r0
	div	r4, 4
	mov	r4, [r4]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r4, r6
	rem	r4, 256
	jz	r4, .LBB111_87
	jmp	.LBB111_43
.LBB111_43:                             // %.preheader
                                        //   in Loop: Header=BB111_42 Depth=1
	je	r4, r3, .LBB111_51
	jmp	.LBB111_44
.LBB111_44:                             //   in Loop: Header=BB111_42 Depth=1
add	r0, 1
	mov	r4, r2
	rem	r4, 4
add	r2, 1
	jz	r4, .LBB111_40
	jmp	.LBB111_42
.LBB111_45:                             // %.preheader5.i10
                                        // =>This Inner Loop Header: Depth=1
	mov	t4, r2
	mov	t5, r3
	call	__mcasm_and_255
	mov	r4, rax
	add	r4, r4
	sub	r2, r4
add	r2, 774778414
	mov	r4, r2
	rem	r4, 256
	mov	r5, r2
	div	r5, 256
	rem	r5, 256
	mov	r6, r2
	div	r6, 65536
	rem	r6, 256
	div	r2, 16777216
	rem	r2, 256
	mul	r2, r4
	mul	r2, r5
	mul	r2, r6
	jz	r2, .LBB111_47
	jmp	.LBB111_46
.LBB111_46:                             //   in Loop: Header=BB111_45 Depth=1
add	r0, 4
	mov	r2, r0
	div	r2, 4
	mov	r2, [r2]
	mov	r4, r2
	rem	r4, 256
	mov	r5, r2
	div	r5, 256
	rem	r5, 256
	mov	r6, r2
	div	r6, 65536
	rem	r6, 256
	mov	r7, r2
	div	r7, 16777216
	rem	r7, 256
	mul	r7, r4
	mul	r7, r5
	mul	r7, r6
	jnz	r7, .LBB111_45
	jmp	.LBB111_47
.LBB111_47:                             // %.loopexit6.i11.preheader
add	r0, -1
	mov	r2, 46
.LBB111_48:                             // %.loopexit6.i11
                                        // =>This Inner Loop Header: Depth=1
add	r0, 1
	mov	r4, r0
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r0
	rem	r5, 4
	div	r5, 2
	mov	r3, r0
	div	r3, 4
	mov	r3, [r3]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	r3, r5
	rem	r3, 256
	je	r3, r2, .LBB111_50
	jmp	.LBB111_49
.LBB111_49:                             // %.loopexit6.i11
                                        //   in Loop: Header=BB111_48 Depth=1
	jnz	r3, .LBB111_48
	jmp	.LBB111_50
.LBB111_50:
	rem	r3, 256
	inline execute store success score r2 vm_regs if score r3 vm_regs matches 46
	mul	r0, r2
	jmp	.LBB111_52
.LBB111_51:                             // %strchr.exit13.loopexit
.LBB111_52:                             // %strchr.exit13
	jz	r0, .LBB111_87
	jmp	.LBB111_53
.LBB111_53:                             // %strchr.exit13
	mov	r7, r1
add	r7, -2147483648
	mov	r2, r0
add	r2, -2147483648
	jge	r2, r7, .LBB111_87
	jmp	.LBB111_54
.LBB111_54:
add	r0, 1
	mov	t2, 1
	mov	t3, 0
	mov	t4, -3
	mov	r3, r0
add	r3, -2147483648
	mov	t0, 48
	mov	t1, r1
.LBB111_55:                             // =>This Inner Loop Header: Depth=1
	mov	r2, t1
add	t1, -2147483648
	mov	r4, t2
	mov	r5, t4
	mov	r6, t3
	jle	t1, r3, .LBB111_57
	jmp	.LBB111_56
.LBB111_56:                             //   in Loop: Header=BB111_55 Depth=1
	mov	t1, r2
add	t1, -1
	mov	t2, t1
	rem	t2, 2
	mul	t2, 255
add	t2, 1
	mov	t3, t1
	rem	t3, 4
	div	t3, 2
	mov	t4, t1
	div	t4, 4
	mov	t5, [t4]
	mul	t3, 65535
add	t3, 1
	mul	t3, t2
	div	t5, t3
	rem	t5, 256
	mov	t2, r4
add	t2, -1
	mov	t4, r5
add	t4, -1
	mov	t3, r6
add	t3, -1
	je	t5, t0, .LBB111_55
	jmp	.LBB111_57
.LBB111_57:
	inline execute store success score r0 vm_regs if score r2 vm_regs = r0 vm_regs
	mov	r3, 0
	mov	t0, r1
	rem	t0, 4
	sub	r2, r0
	mov	t1, r1
	jz	t0, .LBB111_62
	jmp	.LBB111_58
.LBB111_58:
	mov	t1, r1
	rem	t1, 2
	mul	t1, 255
add	t1, 1
	div	t0, 2
	mov	t2, r1
	div	t2, 4
	mov	t2, [t2]
	mul	t0, 65535
add	t0, 1
	mul	t0, t1
	div	t2, t0
	rem	t2, 256
	mov	t0, r1
	jz	t2, .LBB111_66
	jmp	.LBB111_59
.LBB111_59:                             // %.preheader1.i14.preheader
	mov	t1, r1
add	t1, 1
	mov	t0, r1
	jmp	.LBB111_61
.LBB111_60:                             //   in Loop: Header=BB111_61 Depth=1
	mov	t2, t1
	rem	t2, 2
	mul	t2, 255
add	t2, 1
	mov	t3, t1
	rem	t3, 4
	div	t3, 2
	mov	t4, t1
	div	t4, 4
	mov	t4, [t4]
	mul	t3, 65535
add	t3, 1
	mul	t3, t2
	div	t4, t3
	rem	t4, 256
add	t1, 1
	jz	t4, .LBB111_66
	jmp	.LBB111_61
.LBB111_61:                             // %.preheader1.i14
                                        // =>This Inner Loop Header: Depth=1
add	t0, 1
	mov	t2, t0
	rem	t2, 4
	jnz	t2, .LBB111_60
	jmp	.LBB111_62
.LBB111_62:                             // %.loopexit.i15.preheader
	mov	t2, t1
add	t2, -1
.LBB111_63:                             // %.loopexit.i15
                                        // =>This Inner Loop Header: Depth=1
	mov	t0, t1
	div	t0, 4
	mov	t3, [t0]
	mov	t0, t2
	mov	t4, t3
	rem	t4, 256
	mov	t5, t3
	div	t5, 256
	rem	t5, 256
	mov	t6, t3
	div	t6, 65536
	rem	t6, 256
	div	t3, 16777216
	rem	t3, 256
	mul	t3, t4
	mul	t3, t5
	mul	t3, t6
add	t1, 4
add	t2, 4
	jnz	t3, .LBB111_63
	jmp	.LBB111_64
.LBB111_64:                             // %.preheader.i16.preheader
	mov	t2, -4
.LBB111_65:                             // %.preheader.i16
                                        // =>This Inner Loop Header: Depth=1
	mov	t3, t1
	add	t3, t2
	mov	t4, t3
	rem	t4, 2
	mul	t4, 255
add	t4, 1
	mov	t5, t3
	rem	t5, 4
	div	t5, 2
	div	t3, 4
	mov	t3, [t3]
	mul	t5, 65535
add	t5, 1
	mul	t5, t4
	div	t3, t5
	rem	t3, 256
add	t0, 1
add	t2, 1
	jnz	t3, .LBB111_65
	jmp	.LBB111_66
.LBB111_66:                             // %strlen.exit17
	sub	r3, r0
	mov	r0, t0
	sub	r0, r1
	mov	t1, r2
add	t1, -2147483648
add	r0, 1
	jge	r7, t1, .LBB111_76
	jmp	.LBB111_67
.LBB111_67:
	mov	r7, r1
	add	r7, r0
	mov	t2, r7
add	t2, -2147483648
	jge	t1, t2, .LBB111_76
	jmp	.LBB111_68
.LBB111_68:
	mov	r6, r0
add	r6, -2147483648
	mov	t1, -2147483644
	add	r2, r0
	jl	r6, t1, .LBB111_73
	jmp	.LBB111_69
.LBB111_69:
	mov	t4, r7
	mov	t5, r2
	call	__mcasm_and_255
	mov	r6, rax
	mov	t1, r7
	add	t1, r2
	sub	t1, r6
	rem	t1, 4
	jnz	t1, .LBB111_74
	jmp	.LBB111_70
.LBB111_70:                             // %.preheader.i19.preheader
	mov	r2, 0
	sub	r2, r1
	mov	r6, r1
	add	r6, t0
	add	r4, r3
	add	r5, r3
	mov	r3, -2147483645
.LBB111_71:                             // %.preheader.i19
                                        // =>This Inner Loop Header: Depth=1
	mov	r0, r6
	add	r0, r2
add	r0, -3
	div	r0, 4
	mov	r0, [r0]
	mov	r7, r5
	add	r7, t0
	div	r7, 4
	mov	[r7], r0
add	r2, -4
	mov	r0, t0
	add	r0, r2
add	r4, -4
	mov	r7, r0
add	r7, -2147483647
add	r5, -4
	jg	r7, r3, .LBB111_71
	jmp	.LBB111_72
.LBB111_72:                             // %.loopexit9.i20.loopexit
add	r0, 1
	add	r1, r0
	add	r4, t0
	mov	r2, r4
	mov	r7, r1
.LBB111_73:                             // %.loopexit9.i20
	jz	r0, .LBB111_87
	jmp	.LBB111_74
.LBB111_74:                             // %.preheader227
add	r7, -1
add	r2, -1
.LBB111_75:                             // =>This Inner Loop Header: Depth=1
add	r0, -1
	mov	r1, r7
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r3, r7
	rem	r3, 4
	div	r3, 2
	mov	r4, r7
	div	r4, 4
	mov	r4, [r4]
	mul	r3, 65535
add	r3, 1
	mul	r3, r1
	div	r4, r3
	rem	r4, 256
	mov	r1, r2
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r3, r2
	rem	r3, 4
	div	r3, 2
	mov	r5, r2
	div	r5, 4
	mov	r6, [r5]
	mul	r3, 65535
add	r3, 1
	mul	r3, r1
	rem	r4, 256
	mov	r1, r6
	div	r1, r3
	rem	r1, 256
	sub	r4, r1
	mul	r4, r3
	add	r4, r6
	mov	[r5], r4
add	r7, -1
add	r2, -1
	jz	r0, .LBB111_87
	jmp	.LBB111_75
.LBB111_76:
	mov	r4, r0
add	r4, -2147483648
	mov	r5, -2147483644
	jl	r4, r5, .LBB111_84
	jmp	.LBB111_77
.LBB111_77:
	mov	t4, r2
	mov	t5, r1
	call	__mcasm_and_255
	mov	r5, rax
	mov	r7, r2
	add	r7, r1
	sub	r7, r5
	rem	r7, 4
	jnz	r7, .LBB111_85
	jmp	.LBB111_78
.LBB111_78:
	mov	r5, -2147483632
	jl	r4, r5, .LBB111_80
	jmp	.LBB111_79
.LBB111_79:                             // %.preheader12.i.preheader
	add	r3, r6
	mov	r2, -2147483633
	mov	r4, r1
	jmp	.LBB111_82
.LBB111_80:                             // %.preheader237
	mov	r3, -2147483645
	mov	r6, r1
	mov	r4, r2
	mov	r5, r0
	jmp	.LBB111_83
.LBB111_81:
	add	r3, r1
	mov	r4, 3
	mov	r2, r3
	jg	r0, r4, .LBB111_80
	jmp	.LBB111_84
.LBB111_82:                             // %.preheader12.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r5, r4
	mov	r6, r4
	div	r6, 4
	mov	r6, [r6]
	add	r5, r3
	mov	r7, r4
add	r7, 4
	mov	t0, r5
	div	t0, 4
	mov	[t0], r6
	div	r7, 4
	mov	r6, [r7]
	mov	r7, r5
add	r7, 4
	div	r7, 4
	mov	[r7], r6
	mov	r6, r4
add	r6, 8
	div	r6, 4
	mov	r6, [r6]
	mov	r7, r0
	mov	t0, r5
add	t0, 8
	div	t0, 4
	mov	[t0], r6
add	r4, 12
	div	r4, 4
	mov	r4, [r4]
add	r5, 12
add	r1, 16
	div	r5, 4
	mov	[r5], r4
add	r7, 2147483632
add	r0, -16
	mov	r4, r1
	jg	r7, r2, .LBB111_82
	jmp	.LBB111_81
.LBB111_83:                             // =>This Inner Loop Header: Depth=1
add	r1, 4
	div	r6, 4
	mov	r6, [r6]
add	r2, 4
	div	r4, 4
add	r0, -4
	mov	r7, r5
add	r7, 2147483644
	mov	[r4], r6
	mov	r6, r1
	mov	r4, r2
	mov	r5, r0
	jg	r7, r3, .LBB111_83
	jmp	.LBB111_84
.LBB111_84:                             // %.loopexit11.i
	jz	r0, .LBB111_87
	jmp	.LBB111_85
.LBB111_85:                             // %.preheader232
	mov	r3, r1
	mov	r4, r2
.LBB111_86:                             // =>This Inner Loop Header: Depth=1
add	r0, -1
add	r3, 1
	mov	r5, r1
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r1
	rem	r6, 4
	div	r6, 2
	div	r1, 4
	mov	r1, [r1]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r1, r6
	rem	r1, 256
add	r4, 1
	mov	r5, r2
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r2
	rem	r6, 4
	div	r6, 2
	div	r2, 4
	mov	r7, [r2]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	rem	r1, 256
	mov	r5, r7
	div	r5, r6
	rem	r5, 256
	sub	r1, r5
	mul	r1, r6
	add	r1, r7
	mov	[r2], r1
	mov	r1, r3
	mov	r2, r4
	jnz	r0, .LBB111_86
	jmp	.LBB111_87
.LBB111_87:                             // %memmove.exit
	ret
// -- End function
// -- Begin function gcvt_fast
gcvt_fast:                              // @gcvt_fast
// %bb.0:
sub	rsp, 25
	mov	[rsp+24], x0
	mov	[rsp+23], x1
	mov	[rsp+22], x2
	mov	[rsp+21], x3
	mov	[rsp+20], x4
	mov	[rsp+19], x5
	mov	[rsp+18], x6
	mov	[rsp+17], x7
	mov	[rsp+16], x8
	mov	x0, r3
	mov	x1, r1
	mov	x2, r0
	jz	x0, .LBB112_102
	jmp	.LBB112_1
.LBB112_1:
	mov	r0, 0
	jg	r2, r0, .LBB112_3
	jmp	.LBB112_2
.LBB112_2:
	mov	r1, x0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, x0
	rem	r2, 4
	mov	r3, x0
	div	r3, 4
	mov	r4, [r3]
	div	r2, 2
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	mov	r1, r4
	div	r1, r2
	rem	r1, 256
	sub	r0, r1
	mul	r0, r2
	add	r0, r4
	mov	[r3], r0
	jmp	.LBB112_102
.LBB112_3:
	mov	x8, r2
	mov	r0, x2
	mov	r1, x1
	mov	r2, x2
	mov	r3, x1
	call	__unorddf2
	jz	rax, .LBB112_5
	jmp	.LBB112_4
.LBB112_4:
	mov	r0, x0
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r1, x0
	rem	r1, 4
	div	r1, 2
	mov	r2, x0
	div	r2, 4
	mov	r3, [r2]
	mul	r1, 65535
add	r1, 1
	mul	r1, r0
	mov	r0, 110
	mov	r4, r3
	div	r4, r1
	rem	r4, 256
	mov	r5, 110
	sub	r5, r4
	mul	r5, r1
	add	r5, r3
	mov	r1, x0
add	r1, 1
	mov	[r2], r5
	mov	r2, r1
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r1
	rem	r3, 4
	div	r3, 2
	div	r1, 4
	mov	r4, [r1]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	mov	r2, 97
	mov	r5, r4
	div	r5, r3
	rem	r5, 256
	sub	r2, r5
	mul	r2, r3
	add	r2, r4
	mov	r3, x0
add	r3, 2
	mov	[r1], r2
	mov	r1, r3
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, r3
	rem	r2, 4
	div	r3, 4
	mov	r4, [r3]
	div	r2, 2
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	mov	r1, r4
	div	r1, r2
	rem	r1, 256
	sub	r0, r1
	mul	r0, r2
	add	r0, r4
	mov	r1, x0
add	r1, 3
	mov	[r3], r0
	mov	r0, r1
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r2, r1
	rem	r2, 4
	div	r2, 2
	div	r1, 4
	mov	r3, [r1]
	mul	r2, 65535
add	r2, 1
	mul	r2, r0
	mov	r0, 0
	mov	r4, r3
	div	r4, r2
	rem	r4, 256
	sub	r0, r4
	mul	r0, r2
	add	r0, r3
	mov	[r1], r0
	jmp	.LBB112_102
.LBB112_5:
	mov	r0, x1
	div	r0, 1073741824
	div	r0, 2
	mul	r0, -2147483648
	mov	r1, x1
	sub	r1, r0
	mov	r2, -1
	mov	r3, 2146435071
	mov	x4, -1
	mov	r0, x2
	call	__gtdf2
	mov	r0, 1
	jl	rax, r0, .LBB112_9
	jmp	.LBB112_6
.LBB112_6:
	mov	r2, 0
	mov	r3, 0
	mov	x3, 0
	mov	r0, x2
	mov	r1, x1
	call	__ltdf2
	mov	r0, x0
	jg	rax, x4, .LBB112_8
	jmp	.LBB112_7
.LBB112_7:
	mov	r0, x0
add	r0, 1
	mov	r1, x0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, x0
	rem	r2, 4
	div	r2, 2
	mov	r3, x0
	div	r3, 4
	mov	r4, [r3]
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	mov	r1, 45
	mov	r5, r4
	div	r5, r2
	rem	r5, 256
	sub	r1, r5
	mul	r1, r2
	add	r1, r4
	mov	[r3], r1
.LBB112_8:
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, r0
	rem	r2, 4
	div	r2, 2
	mov	r3, r0
	div	r3, 4
	mov	r4, [r3]
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	mov	r1, 105
	mov	r5, r4
	div	r5, r2
	rem	r5, 256
	sub	r1, r5
	mul	r1, r2
	add	r1, r4
	mov	r2, r0
add	r2, 1
	mov	[r3], r1
	mov	r1, r2
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r3, r2
	rem	r3, 4
	div	r3, 2
	div	r2, 4
	mov	r4, [r2]
	mul	r3, 65535
add	r3, 1
	mul	r3, r1
	mov	r1, 110
	mov	r5, r4
	div	r5, r3
	rem	r5, 256
	sub	r1, r5
	mul	r1, r3
	add	r1, r4
	mov	r3, r0
add	r3, 2
	mov	[r2], r1
	mov	r1, r3
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, r3
	rem	r2, 4
	div	r2, 2
	div	r3, 4
	mov	r4, [r3]
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	mov	r1, 102
	mov	r5, r4
	div	r5, r2
	rem	r5, 256
	sub	r1, r5
	mul	r1, r2
	add	r1, r4
add	r0, 3
	mov	[r3], r1
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, r0
	rem	r2, 4
	div	r0, 4
	mov	r3, [r0]
	div	r2, 2
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	mov	r1, r3
	div	r1, r2
	rem	r1, 256
	sub	x3, r1
	mul	x3, r2
	add	x3, r3
	mov	[r0], x3
	jmp	.LBB112_102
.LBB112_9:
	mov	r2, 0
	mov	r3, 0
	mov	r0, x2
	mov	r1, x1
	call	__ltdf2
	mov	x6, x0
	jg	rax, x4, .LBB112_11
	jmp	.LBB112_10
.LBB112_10:
	mov	x6, x0
add	x6, 1
	mov	r0, x0
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r1, x0
	rem	r1, 4
	div	r1, 2
	mov	r2, x0
	div	r2, 4
	mov	r3, [r2]
	mul	r1, 65535
add	r1, 1
	mul	r1, r0
	mov	r0, 45
	mov	r4, r3
	div	r4, r1
	rem	r4, 256
	sub	r0, r4
	mul	r0, r1
	add	r0, r3
	mov	[r2], r0
add	x1, -2147483648
.LBB112_11:
	mov	r2, 0
	mov	r3, 0
	mov	x3, 0
	mov	r0, x2
	mov	r1, x1
	call	__nedf2
	jnz	rax, .LBB112_13
	jmp	.LBB112_12
.LBB112_12:
	mov	r0, x6
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r1, x6
	rem	r1, 4
	div	r1, 2
	mov	r2, x6
	div	r2, 4
	mov	r3, [r2]
	mul	r1, 65535
add	r1, 1
	mul	r1, r0
	mov	r0, 48
	mov	r4, r3
	div	r4, r1
	rem	r4, 256
	sub	r0, r4
	mul	r0, r1
	add	r0, r3
add	x6, 1
	mov	[r2], r0
	mov	r0, x6
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r1, x6
	rem	r1, 4
	div	x6, 4
	mov	r2, [x6]
	div	r1, 2
	mul	r1, 65535
add	r1, 1
	mul	r1, r0
	mov	r0, r2
	div	r0, r1
	rem	r0, 256
	sub	x3, r0
	mul	x3, r1
	add	x3, r2
	mov	[x6], x3
	jmp	.LBB112_102
.LBB112_13:
	mov	r0, x8
	mov	r1, r0
add	r1, -2147483648
add	r0, -63
	inline execute store success score x7 vm_regs unless score r1 vm_regs matches -2147483585..
	mul	x7, r0
	mov	r2, 0
	mov	r3, 0
add	x7, 63
	mov	r0, x2
	mov	r1, x1
	call	__ltdf2
	jl	rax, x3, .LBB112_43
	jmp	.LBB112_14
.LBB112_14:
	mov	r2, -4194304
	mov	r3, 1105199103
	mov	r0, x2
	mov	r1, x1
	call	__gtdf2
	mov	r0, 0
	jg	rax, r0, .LBB112_43
	jmp	.LBB112_15
.LBB112_15:
	mov	r0, x2
	mov	r1, x1
	call	__fixdfsi
	mov	x3, rax
	mov	r0, x3
	call	__floatsidf
	mov	r3, t0
	mov	r0, x2
	mov	r1, x1
	mov	r2, rax
	call	__nedf2
	jnz	rax, .LBB112_28
	jmp	.LBB112_16
.LBB112_16:
	mov	r0, x3
add	r0, -2147483648
	mov	r1, -2147483638
	jl	r0, r1, .LBB112_22
	jmp	.LBB112_17
.LBB112_17:                             // %.preheader38.preheader
	mov	r0, 0
	mov	r1, -2147483549
	mov	r2, x3
.LBB112_18:                             // %.preheader38
                                        // =>This Inner Loop Header: Depth=1
	mov	r3, r2
	div	r3, 2
	mov	r4, r3
	div	r4, 1073741824
	mul	r4, -2147483648
	sub	r3, r4
	div	r3, 10
	mov	r4, r2
	mov	r5, r2
	mov	r2, r3
	mul	r2, 2
	mul	r3, 20
	sub	r4, r3
add	r4, -2147483648
	inline execute store success score r3 vm_regs if score r4 vm_regs matches -2147483638..
	add	r3, r2
add	r5, -2147483648
add	r0, 1
	mov	r2, r3
	jg	r5, r1, .LBB112_18
	jmp	.LBB112_19
.LBB112_19:
	jge	r0, x7, .LBB112_43
	jmp	.LBB112_20
.LBB112_20:
.LBB112_21:                             // %.preheader183
	mov	r0, 0
	mov	r1, -2147483639
	jmp	.LBB112_24
.LBB112_22:
	jnz	x3, .LBB112_21
	jmp	.LBB112_23
.LBB112_23:
	mov	r1, x6
add	r1, 1
	mov	r0, x6
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r2, x6
	rem	r2, 4
	div	r2, 2
	div	x6, 4
	mov	r3, [x6]
	mul	r2, 65535
add	r2, 1
	mul	r2, r0
	mov	r0, 48
	mov	r4, r3
	div	r4, r2
	rem	r4, 256
	sub	r0, r4
	mul	r0, r2
	add	r0, r3
	mov	[x6], r0
	jmp	.LBB112_27
.LBB112_24:                             // =>This Inner Loop Header: Depth=1
	mov	r2, x3
	div	r2, 2
	mov	r3, r2
	div	r3, 1073741824
	mul	r3, -2147483648
	sub	r2, r3
	div	r2, 10
	mov	r3, r2
	mul	r3, 2
	mul	r2, 20
	mov	r4, x3
	sub	r4, r2
add	r4, -2147483648
	inline execute store success score r2 vm_regs if score r4 vm_regs matches -2147483638..
	add	r2, r3
	mov	r3, r2
	mul	r3, 246
	add	r3, x3
	mov	r4, r0
	mov	r5, r3
	div	r5, 16
	rem	r5, 4
	mul	r5, 16
	sub	r3, r5
add	r3, 48
add	r0, 1
	mov	r5, rsp
	mul	r5, 4
	add	r5, r4
	rem	r3, 256
	mov	r4, r5
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r6, r5
	rem	r6, 4
	div	r5, 4
	mov	r7, [r5]
	div	r6, 2
	mul	r6, 65535
add	r6, 1
	mul	r6, r4
	mov	r4, r7
	div	r4, r6
	rem	r4, 256
	sub	r3, r4
	mul	r3, r6
	add	r3, r7
	mov	r4, x3
add	r4, -2147483648
	mov	[r5], r3
	mov	x3, r2
	jg	r4, r1, .LBB112_24
	jmp	.LBB112_25
.LBB112_25:                             // %.preheader36.preheader
add	r0, -1
	mov	r2, 1
	mov	r1, x6
	mov	r3, r0
.LBB112_26:                             // %.preheader36
                                        // =>This Inner Loop Header: Depth=1
	mov	r4, rsp
	mul	r4, 4
	add	r4, r0
	mov	r5, r4
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r4
	rem	r6, 4
	div	r6, 2
	div	r4, 4
	mov	r4, [r4]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r4, r6
	rem	r4, 256
add	r1, 1
	rem	r4, 256
	mov	r5, x6
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, x6
	rem	r6, 4
	div	x6, 4
	mov	r7, [x6]
	div	r6, 2
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	mov	r5, r7
	div	r5, r6
	rem	r5, 256
	sub	r4, r5
	mul	r4, r6
	add	r4, r7
add	r3, -1
	mov	r5, r0
add	r5, 1
	mov	[x6], r4
	mov	r0, r3
	mov	x6, r1
	jg	r5, r2, .LBB112_26
	jmp	.LBB112_27
.LBB112_27:                             // %.loopexit37
	mov	r0, r1
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r2, r1
	rem	r2, 4
	div	r2, 2
	div	r1, 4
	mov	r3, [r1]
	mul	r2, 65535
add	r2, 1
	mul	r2, r0
	mov	r0, 0
	mov	r4, r3
	div	r4, r2
	rem	r4, 256
	sub	r0, r4
	mul	r0, r2
	add	r0, r3
	mov	[r1], r0
	jmp	.LBB112_102
.LBB112_28:
	mov	r0, 1
	je	x8, r0, .LBB112_43
	jmp	.LBB112_29
.LBB112_29:
	mov	r2, -8388608
	mov	r3, 1104150527
	mov	r0, x2
	mov	r1, x1
	call	__ledf2
	mov	r0, 0
	jg	rax, r0, .LBB112_43
	jmp	.LBB112_30
.LBB112_30:
	mov	r0, x2
	mov	r1, x1
	mov	r2, x2
	mov	r3, x1
	call	__adddf3
	mov	x4, rax
	mov	x5, t0
	mov	r0, x4
	mov	r1, x5
	call	__fixdfsi
	mov	x3, rax
	mov	r0, x3
	call	__floatsidf
	mov	r3, t0
	mov	r0, x4
	mov	r1, x5
	mov	r2, rax
	call	__nedf2
	jnz	rax, .LBB112_43
	jmp	.LBB112_31
.LBB112_31:
	mov	r0, x3
	rem	r0, 2
	jz	r0, .LBB112_43
	jmp	.LBB112_32
.LBB112_32:
	mov	r1, x3
	div	r1, 1073741824
	div	r1, 2
	mov	r0, x3
	sub	r0, r1
	div	r0, 2
	mov	r2, r0
add	r2, -2147483648
	mov	r3, -2147483638
	mov	r1, 1
	jl	r2, r3, .LBB112_35
	jmp	.LBB112_33
.LBB112_33:                             // %.preheader42.preheader
	mov	r2, -2147483549
	mov	r3, r0
.LBB112_34:                             // %.preheader42
                                        // =>This Inner Loop Header: Depth=1
	mov	r4, r3
	div	r4, 2
	mov	r5, r4
	div	r5, 1073741824
	mul	r5, -2147483648
	sub	r4, r5
	div	r4, 10
	mov	r5, r3
	mov	r6, r3
	mov	r3, r4
	mul	r3, 2
	mul	r4, 20
	sub	r5, r4
add	r5, -2147483648
	inline execute store success score r4 vm_regs if score r5 vm_regs matches -2147483638..
	add	r4, r3
add	r6, -2147483648
add	r1, 1
	mov	r3, r4
	jg	r6, r2, .LBB112_34
	jmp	.LBB112_35
.LBB112_35:                             // %.loopexit43
	jge	r1, x7, .LBB112_43
	jmp	.LBB112_36
.LBB112_36:
add	x3, -2147483647
	mov	r1, -2147483645
	jl	x3, r1, .LBB112_38
	jmp	.LBB112_37
.LBB112_37:                             // %.preheader41.preheader
	mov	r1, 0
	mov	r2, -2147483639
	jmp	.LBB112_39
.LBB112_38:
	mov	r0, x6
add	r0, 1
	mov	r1, x6
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, x6
	rem	r2, 4
	div	r2, 2
	div	x6, 4
	mov	r3, [x6]
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	mov	r1, 48
	mov	r4, r3
	div	r4, r2
	rem	r4, 256
	sub	r1, r4
	mul	r1, r2
	add	r1, r3
	mov	[x6], r1
	jmp	.LBB112_42
.LBB112_39:                             // %.preheader41
                                        // =>This Inner Loop Header: Depth=1
	mov	r3, r0
	div	r3, 2
	mov	r4, r3
	div	r4, 1073741824
	mul	r4, -2147483648
	sub	r3, r4
	div	r3, 10
	mov	r4, r3
	mul	r4, 2
	mul	r3, 20
	mov	r5, r0
	sub	r5, r3
add	r5, -2147483648
	inline execute store success score r3 vm_regs if score r5 vm_regs matches -2147483638..
	add	r3, r4
	mov	r4, r3
	mul	r4, 246
	add	r4, r0
	mov	r5, r1
	mov	r6, r4
	div	r6, 16
	rem	r6, 4
	mul	r6, 16
	sub	r4, r6
add	r4, 48
add	r1, 1
	mov	r6, rsp
	mul	r6, 4
	add	r6, r5
	rem	r4, 256
	mov	r5, r6
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r7, r6
	rem	r7, 4
	div	r6, 4
	mov	t0, [r6]
	div	r7, 2
	mul	r7, 65535
add	r7, 1
	mul	r7, r5
	mov	r5, t0
	div	r5, r7
	rem	r5, 256
	sub	r4, r5
	mul	r4, r7
	add	r4, t0
	mov	r5, r0
add	r5, -2147483648
	mov	[r6], r4
	mov	r0, r3
	jg	r5, r2, .LBB112_39
	jmp	.LBB112_40
.LBB112_40:                             // %.preheader39.preheader
add	r1, -1
	mov	r2, 1
	mov	r0, x6
	mov	r3, r1
.LBB112_41:                             // %.preheader39
                                        // =>This Inner Loop Header: Depth=1
	mov	r4, rsp
	mul	r4, 4
	add	r4, r1
	mov	r5, r4
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r4
	rem	r6, 4
	div	r6, 2
	div	r4, 4
	mov	r4, [r4]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r4, r6
	rem	r4, 256
add	r0, 1
	rem	r4, 256
	mov	r5, x6
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, x6
	rem	r6, 4
	div	x6, 4
	mov	r7, [x6]
	div	r6, 2
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	mov	r5, r7
	div	r5, r6
	rem	r5, 256
	sub	r4, r5
	mul	r4, r6
	add	r4, r7
add	r3, -1
	mov	r5, r1
add	r5, 1
	mov	[x6], r4
	mov	r1, r3
	mov	x6, r0
	jg	r5, r2, .LBB112_41
	jmp	.LBB112_42
.LBB112_42:                             // %.loopexit40
	mov	r1, r0
add	r1, 1
	mov	r2, r0
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r0
	rem	r3, 4
	div	r3, 2
	mov	r4, r0
	div	r4, 4
	mov	r5, [r4]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	mov	r2, 46
	mov	r6, r5
	div	r6, r3
	rem	r6, 256
	sub	r2, r6
	mul	r2, r3
	add	r2, r5
	mov	[r4], r2
add	r0, 2
	mov	r2, r1
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r1
	rem	r3, 4
	div	r3, 2
	div	r1, 4
	mov	r4, [r1]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	mov	r2, 53
	mov	r5, r4
	div	r5, r3
	rem	r5, 256
	sub	r2, r5
	mul	r2, r3
	add	r2, r4
	mov	[r1], r2
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, r0
	rem	r2, 4
	div	r2, 2
	div	r0, 4
	mov	r3, [r0]
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	mov	r1, 0
	mov	r4, r3
	div	r4, r2
	rem	r4, 256
	sub	r1, r4
	mul	r1, r2
	add	r1, r3
	mov	[r0], r1
	jmp	.LBB112_102
.LBB112_43:
	mov	r2, 0
	mov	r3, 1076101120
	mov	x3, 0
	mov	r0, x2
	mov	r1, x1
	call	__gedf2
	jl	rax, x3, .LBB112_45
	jmp	.LBB112_44
.LBB112_44:                             // %.preheader34.preheader
	mov	x4, 0
	jmp	.LBB112_47
.LBB112_45:                             // %.loopexit35
	mov	r2, 0
	mov	r3, 1072693248
	mov	x4, 0
	mov	r0, x2
	mov	r1, x1
	call	__ltdf2
	mov	r0, -1
	jg	rax, r0, .LBB112_48
	jmp	.LBB112_46
.LBB112_46:                             // %.preheader32.preheader
	mov	x5, 0
	jmp	.LBB112_49
.LBB112_47:                             // %.preheader34
                                        // =>This Inner Loop Header: Depth=1
	mov	r2, -1717986918
	mov	r3, 1069128089
	mov	r0, x2
	mov	r1, x1
	call	__muldf3
	mov	x2, rax
	mov	x1, t0
	mov	r2, 0
	mov	r3, 1076101120
add	x3, 1
	mov	r0, x2
	mov	r1, x1
	call	__ltdf2
	jl	rax, x4, .LBB112_45
	jmp	.LBB112_47
.LBB112_48:                             // %.loopexit33
	mov	x5, x7
add	x5, 1
	jmp	.LBB112_50
.LBB112_49:                             // %.preheader32
                                        // =>This Inner Loop Header: Depth=1
	mov	r2, 0
	mov	r3, 1076101120
	mov	r0, x2
	mov	r1, x1
	call	__muldf3
	mov	x2, rax
	mov	x1, t0
	mov	r2, 0
	mov	r3, 1072693248
add	x3, -1
	mov	r0, x2
	mov	r1, x1
	call	__ltdf2
	jl	rax, x5, .LBB112_49
	jmp	.LBB112_48
.LBB112_50:                             // =>This Inner Loop Header: Depth=1
	mov	r0, x2
	mov	r1, x1
	call	__fixdfsi
	mov	r0, rax
	mov	r1, rsp
	mul	r1, 4
	add	r1, x4
add	r0, 48
	mov	r2, r1
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r1
	rem	r3, 4
	div	r3, 2
	div	r1, 4
	mov	r4, [r1]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	rem	r0, 256
	mov	r2, r4
	div	r2, r3
	rem	r2, 256
	sub	r0, r2
	mul	r0, r3
	add	r0, r4
	mov	[r1], r0
	mov	r0, rax
	call	__floatsidf
	mov	r3, t0
	mov	r0, x2
	mov	r1, x1
	mov	r2, rax
	call	__subdf3
	mov	r2, 0
	mov	r3, 1076101120
	mov	r1, t0
	mov	r0, rax
	call	__muldf3
add	x4, 1
	mov	x2, rax
	mov	x1, t0
	jne	x5, x4, .LBB112_50
	jmp	.LBB112_51
.LBB112_51:
	mov	x4, rsp
	mul	x4, 4
	add	x4, x7
	mov	r1, x4
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, x4
	rem	r2, 4
	div	r2, 2
	mov	r0, x4
	div	r0, 4
	mov	r0, [r0]
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	div	r0, r2
	rem	r0, 256
	mul	r0, 16777216
	div	r0, 16777216
	mov	r2, 53
	mov	r1, x8
	jg	r0, r2, .LBB112_55
	jmp	.LBB112_52
.LBB112_52:
	jne	r0, r2, .LBB112_62
	jmp	.LBB112_53
.LBB112_53:
	mov	r2, -400107883
	mov	r3, 1041313291
	mov	r0, x2
	mov	r1, x1
	call	__gtdf2
	mov	r1, x8
	mov	r0, 0
	jg	rax, r0, .LBB112_55
	jmp	.LBB112_54
.LBB112_54:
add	x4, -1
	mov	r0, x4
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r2, x4
	rem	r2, 4
	div	r2, 2
	div	x4, 4
	mov	r3, [x4]
	mul	r2, 65535
add	r2, 1
	mul	r2, r0
	div	r3, r2
	rem	r3, 256
	rem	r3, 2
	jz	r3, .LBB112_62
	jmp	.LBB112_55
.LBB112_55:                             // %.preheader172
	mov	r0, x7
add	r0, -1
	mov	r2, 57
	mov	r3, 1
.LBB112_56:                             // =>This Inner Loop Header: Depth=1
	mov	r4, rsp
	mul	r4, 4
	add	r4, r0
	mov	r5, r4
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r4
	rem	r6, 4
	div	r6, 2
	div	r4, 4
	mov	r4, [r4]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r4, r6
	rem	r4, 256
	jne	r4, r2, .LBB112_59
	jmp	.LBB112_57
.LBB112_57:                             //   in Loop: Header=BB112_56 Depth=1
	mov	r4, rsp
	mul	r4, 4
	add	r4, r0
	mov	r5, r4
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r4
	rem	r6, 4
	div	r4, 4
	mov	r7, [r4]
	div	r6, 2
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	mov	r5, r7
	div	r5, r6
	rem	r5, 256
	mov	t0, 48
	sub	t0, r5
	mul	t0, r6
	add	t0, r7
	mov	r5, r0
add	r0, -1
add	r5, 1
	mov	[r4], t0
	jg	r5, r3, .LBB112_56
	jmp	.LBB112_58
.LBB112_58:                             // %.preheader31.preheader
	mov	r0, 1
	mov	r2, x7
	jmp	.LBB112_60
.LBB112_59:
	mov	r2, rsp
	mul	r2, 4
	add	r2, r0
add	r4, 1
	mov	r0, r2
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r3, r2
	rem	r3, 4
	div	r3, 2
	div	r2, 4
	mov	r5, [r2]
	mul	r3, 65535
add	r3, 1
	mul	r3, r0
	rem	r4, 256
	mov	r0, r5
	div	r0, r3
	rem	r0, 256
	sub	r4, r0
	mul	r4, r3
	add	r4, r5
	mov	[r2], r4
	jmp	.LBB112_62
.LBB112_60:                             // %.preheader31
                                        // =>This Inner Loop Header: Depth=1
	mov	r3, r2
	mov	r4, rsp
	mul	r4, 4
	add	r4, r3
	mov	r5, r4
add	r5, -1
	mov	r6, r5
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r5
	rem	r7, 4
	div	r7, 2
	div	r5, 4
	mov	r5, [r5]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	div	r5, r7
	rem	r5, 256
	mov	r6, r4
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r4
	rem	r7, 4
	div	r7, 2
	div	r4, 4
	mov	t0, [r4]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	rem	r5, 256
	mov	r6, t0
	div	r6, r7
	rem	r6, 256
	sub	r5, r6
	mul	r5, r7
	add	r5, t0
	mov	[r4], r5
add	r2, -1
	jg	r3, r0, .LBB112_60
	jmp	.LBB112_61
.LBB112_61:
	mov	r0, rsp
	mul	r0, 4
	mov	r2, r0
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r0
	rem	r3, 4
	div	r3, 2
	div	r0, 4
	mov	r4, [r0]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	mov	r2, 49
	mov	r5, r4
	div	r5, r3
	rem	r5, 256
	sub	r2, r5
	mul	r2, r3
	add	r2, r4
	mov	[r0], r2
add	x3, 1
.LBB112_62:
	mov	r2, 1
	mov	r0, x7
	je	r1, r2, .LBB112_68
	jmp	.LBB112_63
.LBB112_63:                             // %.preheader29.preheader
	mov	r1, x7
add	r1, -1
	mov	r2, 48
	mov	r3, 2
.LBB112_64:                             // %.preheader29
                                        // =>This Inner Loop Header: Depth=1
	mov	r0, rsp
	mul	r0, 4
	add	r0, r1
	mov	r4, r0
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r0
	rem	r5, 4
	div	r5, 2
	div	r0, 4
	mov	r0, [r0]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	r0, r5
	rem	r0, 256
	jne	r0, r2, .LBB112_66
	jmp	.LBB112_65
.LBB112_65:                             //   in Loop: Header=BB112_64 Depth=1
	mov	r4, r1
add	r1, -1
add	r4, 1
	mov	r0, 1
	jg	r4, r3, .LBB112_64
	jmp	.LBB112_68
.LBB112_66:
	mov	r0, r1
	mov	r2, -4
add	r0, 1
	jl	x3, r2, .LBB112_71
	jmp	.LBB112_67
.LBB112_67:
	jge	x3, x7, .LBB112_71
	jmp	.LBB112_85
.LBB112_68:                             // %.loopexit30
	mov	r1, -4
	jl	x3, r1, .LBB112_70
	jmp	.LBB112_69
.LBB112_69:                             // %.loopexit30
	jl	x3, x7, .LBB112_85
	jmp	.LBB112_70
.LBB112_70:
	mov	r0, rsp
	mul	r0, 4
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, r0
	rem	r2, 4
	div	r2, 2
	div	r0, 4
	mov	r0, [r0]
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	div	r0, r2
	rem	r0, 256
	mov	r1, x6
add	r1, 1
	mov	r2, x6
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, x6
	rem	r3, 4
	div	r3, 2
	div	x6, 4
	mov	r4, [x6]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	rem	r0, 256
	mov	r2, r4
	div	r2, r3
	rem	r2, 256
	sub	r0, r2
	mul	r0, r3
	add	r0, r4
	mov	[x6], r0
	mov	x6, r1
	jmp	.LBB112_75
.LBB112_71:
	mov	r2, rsp
	mul	r2, 4
	mov	r3, r2
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r2
	rem	r4, 4
	div	r4, 2
	div	r2, 4
	mov	r5, [r2]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	div	r5, r4
	rem	r5, 256
	mov	r2, x6
add	r2, 1
	mov	r3, x6
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, x6
	rem	r4, 4
	div	r4, 2
	mov	r6, x6
	div	r6, 4
	mov	r7, [r6]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	rem	r5, 256
	mov	r3, r7
	div	r3, r4
	rem	r3, 256
	sub	r5, r3
	mul	r5, r4
	add	r5, r7
	mov	[r6], r5
add	x6, 2
	mov	r3, r2
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r2
	rem	r4, 4
	div	r4, 2
	div	r2, 4
	mov	r5, [r2]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	mov	r3, 46
	mov	r6, r5
	div	r6, r4
	rem	r6, 256
	sub	r3, r6
	mul	r3, r4
	add	r3, r5
	mov	r4, 2
	mov	[r2], r3
	jl	r0, r4, .LBB112_75
	jmp	.LBB112_72
.LBB112_72:                             // %.preheader27.preheader
	mov	r0, 0
	mov	r2, rsp
	mul	r2, 4
add	r2, 1
.LBB112_73:                             // %.preheader27
                                        // =>This Inner Loop Header: Depth=1
	mov	r3, x6
	mov	r4, r2
	add	r4, r0
	add	r3, r0
	mov	r5, r4
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r4
	rem	r6, 4
	div	r6, 2
	div	r4, 4
	mov	r4, [r4]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r4, r6
	rem	r4, 256
	mov	r5, r3
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r3
	rem	r6, 4
	div	r6, 2
	div	r3, 4
	mov	r7, [r3]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	rem	r4, 256
	mov	r5, r7
	div	r5, r6
	rem	r5, 256
	sub	r4, r5
	mul	r4, r6
	add	r4, r7
add	r0, 1
	mov	[r3], r4
	jne	r1, r0, .LBB112_73
	jmp	.LBB112_74
.LBB112_74:                             // %.loopexit28.loopexit
	add	x6, r0
.LBB112_75:                             // %.loopexit28
	mov	r0, x6
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r1, x6
	rem	r1, 4
	div	r1, 2
	mov	r2, x6
	div	r2, 4
	mov	r3, [r2]
	mul	r1, 65535
add	r1, 1
	mul	r1, r0
	mov	r0, 101
	mov	r4, r3
	div	r4, r1
	rem	r4, 256
	sub	r0, r4
	mul	r0, r1
	add	r0, r3
	mov	[r2], r0
	inline execute store success score r0 vm_regs unless score x3 vm_regs matches 0..
	mul	r0, 2
	mov	r1, -1
add	r0, 43
	jg	x3, r1, .LBB112_77
	jmp	.LBB112_76
.LBB112_76:
	mov	r1, 0
	sub	r1, x3
	mov	x3, r1
.LBB112_77:
	mov	r1, x6
add	r1, 1
	mov	r2, r1
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r1
	rem	r3, 4
	div	r3, 2
	div	r1, 4
	mov	r4, [r1]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	rem	r0, 256
	mov	r2, r4
	div	r2, r3
	rem	r2, 256
	sub	r0, r2
	mul	r0, r3
	add	r0, r4
	mov	r2, 10
	mov	[r1], r0
	jl	x3, r2, .LBB112_79
	jmp	.LBB112_78
.LBB112_78:                             // %.preheader.preheader
	mov	r1, x6
add	r1, 2
	mov	r2, 0
	mov	r0, 99
	mov	r4, x3
	jmp	.LBB112_80
.LBB112_79:
	mov	r0, x6
add	x6, 2
add	r0, 3
	mov	r1, x6
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, x6
	rem	r2, 4
	div	r2, 2
	div	x6, 4
	mov	r3, [x6]
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	mov	r1, 48
	mov	r4, r3
	div	r4, r2
	rem	r4, 256
	sub	r1, r4
	mul	r1, r2
	add	r1, r3
	mov	[x6], r1
	jmp	.LBB112_84
.LBB112_80:                             // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r3, r4
	div	r4, 2
	mov	r5, r4
	div	r5, 1073741824
	mul	r5, -2147483648
	sub	r4, r5
	div	r4, 10
	mov	r5, x6
	mov	r6, r4
	mul	r6, 2
	mul	r4, 20
	mov	r7, r3
	sub	r7, r4
add	r7, -2147483648
	inline execute store success score r4 vm_regs if score r7 vm_regs matches -2147483638..
	add	r4, r6
	add	r5, r2
	mov	r6, r4
	rem	r6, 10
add	r5, 2
	mov	r7, r6
	div	r7, 16
	rem	r7, 4
	mul	r7, 16
	sub	r6, r7
add	r6, 48
	rem	r6, 256
	mov	r7, r5
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r5
	rem	t0, 4
	div	r5, 4
	mov	t1, [r5]
	div	t0, 2
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	mov	r7, t1
	div	r7, t0
	rem	r7, 256
	sub	r6, r7
	mul	r6, t0
	add	r6, t1
	mov	[r5], r6
add	r2, 1
	jg	r3, r0, .LBB112_80
	jmp	.LBB112_81
.LBB112_81:
	add	x6, r2
add	r2, 1
	mov	r0, x6
	mov	r3, 3
add	r0, 2
	jl	r2, r3, .LBB112_84
	jmp	.LBB112_82
.LBB112_82:
	mov	r2, r1
	mov	r3, x6
.LBB112_83:                             // =>This Inner Loop Header: Depth=1
	mov	r4, x6
add	x6, 1
	mov	r5, r1
	mov	r6, r1
	mov	r7, r1
	div	r1, 4
	mov	t0, [r1]
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	rem	r6, 4
	div	r6, 2
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	mov	r5, x6
	div	r5, 4
	mov	t1, [r5]
	mov	t2, x6
	rem	t2, 2
	mul	t2, 255
add	t2, 1
	rem	x6, 4
	div	x6, 2
	mul	x6, 65535
add	x6, 1
	mov	t3, [r1]
	mul	x6, t2
	div	t1, x6
	rem	t1, 256
	rem	t1, 256
	mov	t2, t3
	div	t2, r6
	rem	t2, 256
	sub	t1, t2
	mul	t1, r6
	add	t1, t3
	mov	[r1], t1
	mov	r1, [r5]
	div	t0, r6
	rem	t0, 256
add	r2, 1
	rem	t0, 256
	mov	r6, r1
	div	r6, x6
	rem	r6, 256
	sub	t0, r6
	mul	t0, x6
	add	t0, r1
add	r3, -1
add	r4, -2147483648
add	r7, -2147483647
	mov	[r5], t0
	mov	x6, r3
	mov	r1, r2
	jl	r7, r4, .LBB112_83
	jmp	.LBB112_84
.LBB112_84:                             // %.loopexit
	mov	r1, x3
	div	r1, 2
	mov	r2, r1
	div	r2, 1073741824
	mul	r2, -2147483648
	sub	r1, r2
	div	r1, 10
	mul	r1, 20
	sub	x3, r1
	mov	r1, x3
add	r1, -2147483648
	inline execute store success score r1 vm_regs if score r1 vm_regs matches -2147483638..
	mul	r1, 10
	sub	x3, r1
add	x3, 48
	mov	r1, r0
add	r1, 1
	rem	x3, 256
	mov	r2, r0
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r0
	rem	r3, 4
	div	r0, 4
	mov	r4, [r0]
	div	r3, 2
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	mov	r2, r4
	div	r2, r3
	rem	r2, 256
	sub	x3, r2
	mul	x3, r3
	add	x3, r4
	mov	[r0], x3
	jmp	.LBB112_101
.LBB112_85:
	mov	r3, 0
	jl	x3, r3, .LBB112_93
	jmp	.LBB112_86
.LBB112_86:                             // %.preheader136.preheader
.LBB112_87:                             // %.preheader136
                                        // =>This Inner Loop Header: Depth=1
	mov	r2, r3
	mov	r3, 48
	jge	r2, r0, .LBB112_89
	jmp	.LBB112_88
.LBB112_88:                             //   in Loop: Header=BB112_87 Depth=1
	mov	r1, rsp
	mul	r1, 4
	add	r1, r2
	mov	r4, r1
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r1
	rem	r5, 4
	div	r5, 2
	div	r1, 4
	mov	r3, [r1]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	r3, r5
	rem	r3, 256
.LBB112_89:                             //   in Loop: Header=BB112_87 Depth=1
	mov	r1, x6
add	r1, 1
	mov	r4, x6
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, x6
	rem	r5, 4
	div	r5, 2
	div	x6, 4
	mov	r6, [x6]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	rem	r3, 256
	mov	r4, r6
	div	r4, r5
	rem	r4, 256
	sub	r3, r4
	mul	r3, r5
	add	r3, r6
	mov	[x6], r3
	mov	r3, r2
add	r3, 1
	mov	x6, r1
	jne	r2, x3, .LBB112_87
	jmp	.LBB112_90
.LBB112_90:
	mov	r2, x3
add	r2, 1
	jle	r0, r2, .LBB112_101
	jmp	.LBB112_91
.LBB112_91:
	mov	r2, r1
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r1
	rem	r3, 4
	div	r3, 2
	mov	r4, r1
	div	r4, 4
	mov	r5, [r4]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	mov	r2, 46
	mov	r6, r5
	div	r6, r3
	rem	r6, 256
	sub	r2, r6
	mul	r2, r3
	add	r2, r5
	mov	[r4], r2
	sub	r0, x3
	mov	r2, rsp
	mul	r2, 4
	add	r2, x3
	mov	r3, 1
.LBB112_92:                             // =>This Inner Loop Header: Depth=1
	mov	r4, r1
	mov	r5, r2
	add	r5, r3
	add	r4, r3
	mov	r6, r5
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r5
	rem	r7, 4
	div	r7, 2
	div	r5, 4
	mov	r5, [r5]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	div	r5, r7
	rem	r5, 256
	mov	r6, r4
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r4
	rem	r7, 4
	div	r7, 2
	div	r4, 4
	mov	t0, [r4]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	rem	r5, 256
	mov	r6, t0
	div	r6, r7
	rem	r6, 256
	sub	r5, r6
	mul	r5, r7
	add	r5, t0
add	r3, 1
	mov	[r4], r5
	je	r0, r3, .LBB112_100
	jmp	.LBB112_92
.LBB112_93:
	mov	r2, x6
add	r2, 1
	mov	r1, x6
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r3, x6
	rem	r3, 4
	div	r3, 2
	mov	r4, x6
	div	r4, 4
	mov	r5, [r4]
	mul	r3, 65535
add	r3, 1
	mul	r3, r1
	mov	r1, 48
	mov	r6, r5
	div	r6, r3
	rem	r6, 256
	sub	r1, r6
	mul	r1, r3
	add	r1, r5
	mov	[r4], r1
	mov	r1, x6
add	r1, 2
	mov	r3, r2
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r2
	rem	r4, 4
	div	r4, 2
	div	r2, 4
	mov	r5, [r2]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	mov	r6, 46
	mov	r3, r5
	div	r3, r4
	rem	r3, 256
	sub	r6, r3
	mul	r6, r4
	add	r6, r5
	mov	r3, -1
	mov	[r2], r6
	je	x3, r3, .LBB112_96
	jmp	.LBB112_94
.LBB112_94:                             // %.preheader25.preheader
	mov	r1, 2
	jmp	.LBB112_98
.LBB112_95:                             // %.loopexit26.loopexit
	add	x6, r1
	mov	r1, x6
.LBB112_96:                             // %.loopexit26
	mov	r2, 1
	jl	r0, r2, .LBB112_101
	jmp	.LBB112_97
.LBB112_97:                             // %.preheader23.preheader
	mov	r2, rsp
	mul	r2, 4
	mov	r3, r1
	jmp	.LBB112_99
.LBB112_98:                             // %.preheader25
                                        // =>This Inner Loop Header: Depth=1
	mov	r2, x6
	add	r2, r1
	mov	r4, r2
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r2
	rem	r5, 4
	div	r2, 4
	mov	r6, [r2]
	div	r5, 2
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	mov	r4, r6
	div	r4, r5
	rem	r4, 256
	mov	r7, 48
	sub	r7, r4
	mul	r7, r5
	add	r7, r6
	mov	[r2], r7
	mov	r2, r1
add	r2, -1
	mov	t4, r2
	mov	t5, x3
	call	__mcasm_and_255
	mov	r4, rax
	add	r2, x3
	add	r4, r4
	sub	r2, r4
add	r1, 1
	je	r2, r3, .LBB112_95
	jmp	.LBB112_98
.LBB112_99:                             // %.preheader23
                                        // =>This Inner Loop Header: Depth=1
	mov	r4, r2
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r2
	rem	r5, 4
	div	r5, 2
	mov	r6, r2
	div	r6, 4
	mov	r6, [r6]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	r6, r5
	rem	r6, 256
add	r1, 1
	mov	r4, r3
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r3
	rem	r5, 4
	div	r5, 2
	div	r3, 4
	mov	r7, [r3]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	rem	r6, 256
	mov	r4, r7
	div	r4, r5
	rem	r4, 256
	sub	r6, r4
	mul	r6, r5
	add	r6, r7
	mov	[r3], r6
add	r0, -1
add	r2, 1
	mov	r3, r1
	jz	r0, .LBB112_101
	jmp	.LBB112_99
.LBB112_100:                            // %.loopexit22.loopexit
	add	r1, r3
.LBB112_101:                            // %.loopexit22
	mov	r0, r1
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r2, r1
	rem	r2, 4
	div	r2, 2
	div	r1, 4
	mov	r3, [r1]
	mul	r2, 65535
add	r2, 1
	mul	r2, r0
	mov	r0, 0
	mov	r4, r3
	div	r4, r2
	rem	r4, 256
	sub	r0, r4
	mul	r0, r2
	add	r0, r3
	mov	[r1], r0
.LBB112_102:
	mov	rax, x0
	mov	x8, [rsp+16]
	mov	x7, [rsp+17]
	mov	x6, [rsp+18]
	mov	x5, [rsp+19]
	mov	x4, [rsp+20]
	mov	x3, [rsp+21]
	mov	x2, [rsp+22]
	mov	x1, [rsp+23]
	mov	x0, [rsp+24]
add	rsp, 25
	ret
// -- End function
// -- Begin function itoa
itoa:                                   // @itoa
// %bb.0:
sub	rsp, 4
	mov	r3, r2
add	r3, 2147483611
	mov	r4, 2147483612
	mov	rax, r1
	jg	r3, r4, .LBB113_2
	jmp	.LBB113_1
.LBB113_1:
	mov	r0, rax
	mov	r1, rax
	rem	rax, 2
	mul	rax, 255
add	rax, 1
	rem	r0, 4
	div	r0, 2
	div	r1, 4
	mov	r2, [r1]
	mul	r0, 65535
add	r0, 1
	mul	r0, rax
	mov	rax, 0
	mov	r3, r2
	div	r3, r0
	rem	r3, 256
	mov	r4, 0
	sub	r4, r3
	mul	r4, r0
	add	r4, r2
	mov	[r1], r4
	jmp	.LBB113_20
.LBB113_2:
	mov	r1, -1
	jg	r0, r1, .LBB113_5
	jmp	.LBB113_3
.LBB113_3:
	mov	r1, 10
	jne	r2, r1, .LBB113_5
	jmp	.LBB113_4
.LBB113_4:
	mov	r1, rax
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, rax
	rem	r2, 4
	div	r2, 2
	mov	r3, rax
	div	r3, 4
	mov	r4, [r3]
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	mov	r1, 45
	mov	r5, r4
	div	r5, r2
	rem	r5, 256
	sub	r1, r5
	mul	r1, r2
	add	r1, r4
	mov	[r3], r1
	mov	r2, 0
	sub	r2, r0
	mov	r1, 1
	mov	r0, r2
	jmp	.LBB113_7
.LBB113_5:
	mov	r3, 10
	mov	r1, 0
	je	r2, r3, .LBB113_7
	jmp	.LBB113_6
.LBB113_6:                              // %.preheader8.preheader
	mov	r3, r2
	div	r3, 1073741824
	div	r3, 2
add	r3, 1
	mov	r4, r2
add	r4, -2147483648
	mov	r5, mcasm_static_adf5165c6cc7f6256c6c2031663a1e3c
	mul	r5, 4
	jmp	.LBB113_16
.LBB113_7:
	mov	r2, rsp
	mul	r2, 4
add	r2, 15
	mov	r3, r2
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r2
	rem	r4, 4
	div	r4, 2
	mov	r5, r2
	div	r5, 4
	mov	r6, [r5]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	mov	r3, 0
	mov	r7, r6
	div	r7, r4
	rem	r7, 256
	sub	r3, r7
	mul	r3, r4
	add	r3, r6
	mov	r4, r0
add	r4, -2147483648
	mov	r6, -2147483548
	mov	[r5], r3
	jl	r4, r6, .LBB113_10
	jmp	.LBB113_8
.LBB113_8:                              // %.preheader.preheader
	mov	r3, mcasm_static_50c48ff16e394687ffbdcdf7377a60f7
	mul	r3, 4
	mov	r4, -2147473649
	mov	r5, r0
.LBB113_9:                              // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r0, r5
	div	r0, 2
	mov	r6, r0
	div	r6, 1073741824
	mul	r6, -2147483648
	sub	r0, r6
	div	r0, 100
	mov	r6, r0
	mul	r6, 2
	mul	r0, 200
	mov	r7, r5
	sub	r7, r0
add	r7, -2147483648
	inline execute store success score r0 vm_regs if score r7 vm_regs matches -2147483548..
	add	r0, r6
	mov	r6, r0
	mul	r6, 2147483548
	add	r6, r5
	mul	r6, 2
	add	r6, r3
	mov	r7, r6
add	r7, 1
	mov	t0, r7
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r7
	rem	t1, 4
	div	t1, 2
	div	r7, 4
	mov	r7, [r7]
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	div	r7, t1
	rem	r7, 256
	mov	t0, r2
add	t0, -1
	rem	r7, 256
	mov	t1, t0
	rem	t1, 2
	mul	t1, 255
add	t1, 1
	mov	t2, t0
	rem	t2, 4
	div	t0, 4
	mov	t3, [t0]
	div	t2, 2
	mul	t2, 65535
add	t2, 1
	mul	t2, t1
	mov	t1, t3
	div	t1, t2
	rem	t1, 256
	sub	r7, t1
	mul	r7, t2
	add	r7, t3
	mov	[t0], r7
	mov	r7, r6
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r6
	rem	t0, 4
	div	t0, 2
	div	r6, 4
	mov	r6, [r6]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	div	r6, t0
	rem	r6, 256
add	r2, -2
	rem	r6, 256
	mov	r7, r2
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r2
	rem	t0, 4
	mov	t1, r2
	div	t1, 4
	mov	t2, [t1]
	div	t0, 2
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	mov	r7, t2
	div	r7, t0
	rem	r7, 256
	sub	r6, r7
	mul	r6, t0
	add	r6, t2
	mov	r7, r5
add	r7, -2147483648
	mov	[t1], r6
	mov	r5, r0
	jg	r7, r4, .LBB113_9
	jmp	.LBB113_10
.LBB113_10:                             // %.loopexit5
	mov	r3, 9
	add	r1, rax
	jg	r0, r3, .LBB113_12
	jmp	.LBB113_11
.LBB113_11:
	mov	r3, r0
	div	r3, 16
	rem	r3, 4
	mul	r3, 16
	sub	r0, r3
	mov	r3, r2
add	r3, -1
add	r0, 48
	mov	r4, r3
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r3
	rem	r5, 4
	div	r5, 2
	div	r3, 4
	mov	r6, [r3]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	mov	r4, r0
	rem	r4, 256
	mov	r7, r6
	div	r7, r5
	rem	r7, 256
	sub	r4, r7
	mul	r4, r5
	add	r4, r6
	mov	[r3], r4
	mov	r4, -1
	mov	r3, r0
	jmp	.LBB113_13
.LBB113_12:
	mov	r4, r0
	mul	r4, 2
	mov	r3, mcasm_static_50c48ff16e394687ffbdcdf7377a60f7
	mul	r3, 4
	add	r3, r4
	mov	r4, r2
	mov	r5, r3
add	r5, 1
add	r4, -1
	mov	r6, r5
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r5
	rem	r7, 4
	div	r7, 2
	div	r5, 4
	mov	r5, [r5]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	div	r5, r7
	rem	r5, 256
	rem	r5, 256
	mov	r6, r4
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r4
	rem	r7, 4
	div	r4, 4
	mov	t0, [r4]
	div	r7, 2
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	mov	r6, t0
	div	r6, r7
	rem	r6, 256
	sub	r5, r6
	mul	r5, r7
	add	r5, t0
	mov	[r4], r5
	mov	r4, r3
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r3
	rem	r5, 4
	div	r5, 2
	div	r3, 4
	mov	r3, [r3]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	r3, r5
	rem	r3, 256
	mov	r4, r2
add	r4, -2
	mov	r5, r3
	rem	r5, 256
	mov	r6, r4
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r4
	rem	r7, 4
	div	r4, 4
	mov	t0, [r4]
	div	r7, 2
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	mov	r6, t0
	div	r6, r7
	rem	r6, 256
	sub	r5, r6
	mul	r5, r7
	add	r5, t0
	mov	[r4], r5
	mov	r4, -2
	mov	r6, 100
	mov	r5, 0
	je	r0, r6, .LBB113_15
	jmp	.LBB113_13
.LBB113_13:
	add	r4, r2
add	r4, 1
	mov	r5, 0
.LBB113_14:                             // =>This Inner Loop Header: Depth=1
	mov	r0, r1
	add	r0, r5
	mov	r2, r0
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r6, r0
	rem	r6, 4
	div	r6, 2
	div	r0, 4
	mov	r7, [r0]
	mul	r6, 65535
add	r6, 1
	mul	r6, r2
	rem	r3, 256
	mov	r2, r7
	div	r2, r6
	rem	r2, 256
	sub	r3, r2
	mul	r3, r6
	add	r3, r7
	mov	r2, r4
	add	r2, r5
	mov	[r0], r3
	mov	r0, r2
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r6, r2
	rem	r6, 4
	div	r6, 2
	div	r2, 4
	mov	r3, [r2]
	mul	r6, 65535
add	r6, 1
	mul	r6, r0
	div	r3, r6
	rem	r3, 256
add	r5, 1
	jnz	r3, .LBB113_14
	jmp	.LBB113_15
.LBB113_15:                             // %.loopexit
	add	r1, r5
	mov	r0, r1
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r2, r1
	rem	r2, 4
	div	r2, 2
	div	r1, 4
	mov	r3, [r1]
	mul	r2, 65535
add	r2, 1
	mul	r2, r0
	mov	r0, 0
	mov	r4, r3
	div	r4, r2
	rem	r4, 256
	sub	r0, r4
	mul	r0, r2
	add	r0, r3
	mov	[r1], r0
	jmp	.LBB113_20
.LBB113_16:                             // %.preheader8
                                        // =>This Inner Loop Header: Depth=1
	mov	r6, r0
	div	r6, 2
	mov	r7, r6
	div	r7, 1073741824
	mul	r7, -2147483648
	sub	r6, r7
	mul	r6, r3
	div	r6, r2
	mul	r6, 2
	mov	r7, r0
	mov	t0, r6
	mul	t0, r2
	sub	r7, t0
add	r7, -2147483648
	inline execute store success score r7 vm_regs if score r7 vm_regs >= r4 vm_regs
	add	r7, r6
	mov	r6, r0
	mov	t0, r7
	mul	t0, r2
	sub	r6, t0
	add	r6, r5
	mov	t0, r0
	mov	r0, r7
	mov	r7, r6
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t1, r6
	rem	t1, 4
	div	t1, 2
	div	r6, 4
	mov	r6, [r6]
	mul	t1, 65535
add	t1, 1
	mul	t1, r7
	div	r6, t1
	rem	r6, 256
	mov	r7, rax
	add	r7, r1
add	r1, 1
	rem	r6, 256
	mov	t1, r7
	rem	t1, 2
	mul	t1, 255
add	t1, 1
	mov	t2, r7
	rem	t2, 4
	div	r7, 4
	mov	t3, [r7]
	div	t2, 2
	mul	t2, 65535
add	t2, 1
	mul	t2, t1
	mov	t1, t3
	div	t1, t2
	rem	t1, 256
	sub	r6, t1
	mul	r6, t2
	add	r6, t3
add	t0, -2147483648
	mov	[r7], r6
	jle	r4, t0, .LBB113_16
	jmp	.LBB113_17
.LBB113_17:
	mov	r2, rax
	add	r2, r1
	mov	r0, r2
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r3, r2
	rem	r3, 4
	div	r3, 2
	div	r2, 4
	mov	r4, [r2]
	mul	r3, 65535
add	r3, 1
	mul	r3, r0
	mov	r0, 0
	mov	r5, r4
	div	r5, r3
	rem	r5, 256
	mov	r6, 0
	sub	r6, r5
	mul	r6, r3
	add	r6, r4
	mov	r3, 1
	mov	[r2], r6
	je	r1, r3, .LBB113_20
	jmp	.LBB113_18
.LBB113_18:                             // %.preheader6.preheader
add	r1, -1
.LBB113_19:                             // %.preheader6
                                        // =>This Inner Loop Header: Depth=1
	mov	r3, rax
	add	r3, r0
	mov	r4, r3
	div	r4, 4
	mov	r2, [r4]
	mov	r5, r3
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	rem	r3, 4
	div	r3, 2
	mul	r3, 65535
add	r3, 1
	mov	r6, rax
	add	r6, r1
	mul	r3, r5
	mov	r5, r6
	div	r5, 4
	mov	r7, [r5]
	mov	t0, r6
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	rem	r6, 4
	div	r6, 2
	mul	r6, 65535
add	r6, 1
	mov	t1, [r4]
	mul	r6, t0
	div	r7, r6
	rem	r7, 256
	rem	r7, 256
	mov	t0, t1
	div	t0, r3
	rem	t0, 256
	sub	r7, t0
	mul	r7, r3
	add	r7, t1
	mov	[r4], r7
	mov	r4, [r5]
	div	r2, r3
	rem	r2, 256
	rem	r2, 256
	mov	r3, r4
	div	r3, r6
	rem	r3, 256
	sub	r2, r3
	mul	r2, r6
	add	r2, r4
add	r0, 1
add	r1, -1
	mov	[r5], r2
	jl	r0, r1, .LBB113_19
	jmp	.LBB113_20
.LBB113_20:                             // %.loopexit7
add	rsp, 4
	ret
// -- End function
// -- Begin function labs
labs:                                   // @labs
// %bb.0:
	mov	r1, -1
	mov	rax, r0
	jg	rax, r1, .LBB114_2
	jmp	.LBB114_1
.LBB114_1:
	mov	r0, 0
	sub	r0, rax
	mov	rax, r0
.LBB114_2:
	ret
// -- End function
// -- Begin function llabs
llabs:                                  // @llabs
// %bb.0:
	mov	r2, r0
	add	r2, r2
	mov	t0, 0
	mov	rax, 0
	sub	rax, r2
	inline execute store success score r2 vm_regs unless score r1 vm_regs matches 0..
	mul	rax, r2
	add	rax, r0
	inline execute store success score r0 vm_regs unless score r0 vm_regs matches 0
	add	r0, r1
	add	r0, r1
	sub	t0, r0
	mul	t0, r2
	add	t0, r1
	ret
// -- End function
// -- Begin function malloc
malloc:                                 // @malloc
// %bb.0:
	mov	r1, 131072
	mov	r2, [r1]
	mov	r3, 1296125004
	je	r2, r3, .LBB116_2
	jmp	.LBB116_1
.LBB116_1:
	mov	[r1], 1296125004
	mov	r1, 131073
	mov	[r1], 131075
	mov	r1, 131074
	mov	[r1], 0
.LBB116_2:
	mov	r1, r0
add	r1, -2147483648
	mov	r2, -2114453516
	mov	rax, 0
	jg	r1, r2, .LBB116_23
	jmp	.LBB116_3
.LBB116_3:
add	r0, 3
	div	r0, 4
	rem	r0, 1073741824
add	r0, 2
	div	r0, 2
	rem	r0, 16777216
	mul	r0, 2
	jz	r0, .LBB116_23
	jmp	.LBB116_4
.LBB116_4:
	mov	r1, 131074
	mov	r5, [r1]
	jz	r5, .LBB116_6
	jmp	.LBB116_5
.LBB116_5:                              // %.preheader.preheader
	mov	t0, 0
	mov	r7, r0
add	r7, -2147483648
	jmp	.LBB116_7
.LBB116_6:                              // %._crit_edge
	mov	r1, 131073
	mov	r5, [r1]
	jmp	.LBB116_20
.LBB116_7:                              // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r2, r5
	mov	r1, r2
	mul	r1, 4
	mov	r4, r1
	div	r4, 4
	mov	r6, [r4]
add	r1, 4
	mov	r3, r1
	div	r3, 4
	mov	r5, [r3]
	mov	t1, r6
add	t1, -2147483648
	mov	r3, t0
	jl	t1, r7, .LBB116_15
	jmp	.LBB116_8
.LBB116_8:
	mov	r7, r0
add	r7, -2147483646
	jge	t1, r7, .LBB116_12
	jmp	.LBB116_9
.LBB116_9:
	jnz	r3, .LBB116_11
	jmp	.LBB116_10
.LBB116_10:
	mov	r0, 131074
	mov	[r0], r5
	mov	rax, r1
	jmp	.LBB116_23
.LBB116_11:
	mul	r3, 4
add	r3, 4
	div	r3, 4
	mov	[r3], r5
	mov	rax, r1
	jmp	.LBB116_23
.LBB116_12:
	add	r2, r0
	mov	r7, r2
	mul	r7, 4
	sub	r6, r0
	mov	t0, r7
	div	t0, 4
	mov	[t0], r6
add	r7, 4
	div	r7, 4
	mov	[r7], r5
	mov	[r4], r0
	jnz	r3, .LBB116_14
	jmp	.LBB116_13
.LBB116_13:
	mov	r0, 131074
	mov	[r0], r2
	mov	rax, r1
	jmp	.LBB116_23
.LBB116_14:
	mul	r3, 4
add	r3, 4
	div	r3, 4
	mov	[r3], r2
	mov	rax, r1
	jmp	.LBB116_23
.LBB116_15:                             //   in Loop: Header=BB116_7 Depth=1
	mov	t0, r2
	jnz	r5, .LBB116_7
	jmp	.LBB116_16
.LBB116_16:
	mov	r5, 131073
	mov	r5, [r5]
	mov	r7, r6
	add	r7, r2
	jne	r5, r7, .LBB116_20
	jmp	.LBB116_17
.LBB116_17:
	mov	r7, r5
add	r7, 2139095039
	mov	t0, 2139226114
	mov	rax, 0
	jl	r7, t0, .LBB116_23
	jmp	.LBB116_18
.LBB116_18:
	mov	r7, r0
	sub	r7, r6
	mov	r6, 8388608
	sub	r6, r5
add	r6, -2147483648
add	r7, -2147483648
	jg	r7, r6, .LBB116_23
	jmp	.LBB116_19
.LBB116_19:
	inline execute store success score r5 vm_regs if score r3 vm_regs matches 0
	mul	r3, 4
	mov	r6, 524292
	sub	r6, r3
add	r3, 4
	mul	r6, r5
	add	r6, r3
	div	r6, 4
	mov	[r6], 0
	add	r2, r0
	mov	r3, 131073
	mov	[r3], r2
	mov	[r4], r0
	mov	rax, r1
	jmp	.LBB116_23
.LBB116_20:
	mov	r1, r5
add	r1, 2139095039
	mov	r2, 2139226114
	jl	r1, r2, .LBB116_23
	jmp	.LBB116_21
.LBB116_21:
	mov	r1, 8388608
	sub	r1, r5
	jg	r0, r1, .LBB116_23
	jmp	.LBB116_22
.LBB116_22:
	mov	r1, r5
	add	r1, r0
	mov	r2, 131073
	mul	r5, 4
	mov	[r2], r1
	mov	r1, r5
	div	r1, 4
add	r5, 4
	mov	[r1], r0
	mov	rax, r5
.LBB116_23:
	ret
// -- End function
// -- Begin function free
free:                                   // @free
// %bb.0:
	jz	r0, .LBB117_20
	jmp	.LBB117_1
.LBB117_1:
	mov	r1, 131072
	mov	r2, [r1]
	mov	r3, 1296125004
	jne	r2, r3, .LBB117_3
	jmp	.LBB117_2
.LBB117_2:
	mov	r1, 131074
	mov	r1, [r1]
	jmp	.LBB117_4
.LBB117_3:
	mov	[r1], 1296125004
	mov	r1, 131073
	mov	[r1], 131075
	mov	r1, 131074
	mov	[r1], 0
	mov	r1, 0
.LBB117_4:
	div	r0, 4
	mov	r3, r0
	rem	r3, 1073741824
add	r3, -1
	mov	r2, r3
	mul	r2, 4
	jz	r1, .LBB117_10
	jmp	.LBB117_5
.LBB117_5:
	jge	r1, r3, .LBB117_10
	jmp	.LBB117_6
.LBB117_6:                              // %.preheader.preheader
	mov	r4, r2
	div	r4, 4
	mov	r6, [r4]
.LBB117_7:                              // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r5, r1
	mov	r4, r5
	mul	r4, 4
	mov	r7, r4
add	r7, 4
	div	r7, 4
	mov	r1, [r7]
	jz	r1, .LBB117_9
	jmp	.LBB117_8
.LBB117_8:                              // %.preheader
                                        //   in Loop: Header=BB117_7 Depth=1
	jl	r1, r3, .LBB117_7
	jmp	.LBB117_9
.LBB117_9:
	je	r1, r3, .LBB117_12
	jmp	.LBB117_13
.LBB117_10:
	je	r1, r3, .LBB117_12
	jmp	.LBB117_11
.LBB117_11:
	mov	r4, 131074
	mov	[r4], r3
	mul	r0, 4
	div	r0, 4
	mov	[r0], r1
	mov	r4, r2
	jnz	r1, .LBB117_18
	jmp	.LBB117_20
.LBB117_12:
	call	abort
.LBB117_13:
	jz	r5, .LBB117_17
	jmp	.LBB117_14
.LBB117_14:
	mov	t0, r4
	div	t0, 4
	mov	t1, [t0]
	mov	t2, t1
	add	t2, r5
	jne	t2, r3, .LBB117_16
	jmp	.LBB117_15
.LBB117_15:
	add	t1, r6
	mov	[t0], t1
	mov	r2, r4
	mov	r3, r5
	jnz	r1, .LBB117_18
	jmp	.LBB117_20
.LBB117_16:
	mov	[r7], r3
	mul	r0, 4
	div	r0, 4
	mov	[r0], r1
	mov	r4, r2
	jnz	r1, .LBB117_18
	jmp	.LBB117_20
.LBB117_17:
	mov	r4, 131074
	mov	[r4], r3
	mul	r0, 4
	div	r0, 4
	mov	[r0], r1
	mov	r4, r2
	jz	r1, .LBB117_20
	jmp	.LBB117_18
.LBB117_18:
	div	r4, 4
	mov	r0, [r4]
	add	r3, r0
	jne	r3, r1, .LBB117_20
	jmp	.LBB117_19
.LBB117_19:
	mul	r1, 4
	mov	r3, r1
	div	r3, 4
	mov	r3, [r3]
	add	r3, r0
	mov	[r4], r3
add	r1, 4
	div	r1, 4
	mov	r0, [r1]
add	r2, 4
	div	r2, 4
	mov	[r2], r0
.LBB117_20:
	ret
// -- End function
// -- Begin function realloc
realloc:                                // @realloc
// %bb.0:
sub	rsp, 4
	mov	[rsp+3], x0
	mov	[rsp+2], x1
	mov	[rsp+1], x2
	mov	[rsp], x3
	jnz	r0, .LBB118_2
	jmp	.LBB118_1
.LBB118_1:
	mov	r0, r1
	call	malloc
	jmp	.LBB118_45
.LBB118_2:
	jnz	r1, .LBB118_4
	jmp	.LBB118_3
.LBB118_3:
	call	free
	mov	rax, 0
	jmp	.LBB118_45
.LBB118_4:
	mov	r2, 131072
	mov	r3, [r2]
	mov	r4, 1296125004
	je	r3, r4, .LBB118_6
	jmp	.LBB118_5
.LBB118_5:
	mov	[r2], 1296125004
	mov	r2, 131073
	mov	[r2], 131075
	mov	r2, 131074
	mov	[r2], 0
.LBB118_6:
	mov	x2, r1
add	x2, -2147483648
	mov	r2, -2114453516
	mov	rax, 0
	jg	x2, r2, .LBB118_45
	jmp	.LBB118_7
.LBB118_7:
	mov	r3, r1
add	r3, 3
	div	r3, 4
	rem	r3, 1073741824
add	r3, 2
	div	r3, 2
	rem	r3, 16777216
	mul	r3, 2
	jz	r3, .LBB118_45
	jmp	.LBB118_8
.LBB118_8:
	mov	r2, r0
	div	r2, 4
	rem	r2, 1073741824
	mov	r4, r2
add	r4, -1
	mov	r5, r4
	mul	r5, 4
	div	r5, 4
	mov	x1, [r5]
	mov	r6, r3
add	r6, -2147483648
	mov	r7, x1
add	r7, -2147483648
	jge	r7, r6, .LBB118_43
	jmp	.LBB118_9
.LBB118_9:
	mov	r2, 131073
	mov	r2, [r2]
	mov	r7, x1
	add	r7, r4
	mov	r6, r3
	sub	r6, x1
	je	r7, r2, .LBB118_13
	jmp	.LBB118_10
.LBB118_10:
	mov	r2, 131074
	mov	t0, [r2]
	mov	r2, 0
	jz	t0, .LBB118_18
	jmp	.LBB118_11
.LBB118_11:
	jge	t0, r7, .LBB118_18
	jmp	.LBB118_12
.LBB118_12:                             // %.preheader.preheader
	jmp	.LBB118_16
.LBB118_13:
	mov	r2, r7
add	r2, 2139095039
	mov	t0, 2139226114
	jl	r2, t0, .LBB118_25
	jmp	.LBB118_14
.LBB118_14:
	mov	r2, 8388608
	sub	r2, r7
	jg	r6, r2, .LBB118_25
	jmp	.LBB118_15
.LBB118_15:
	add	r4, r3
	mov	r1, 131073
	mov	[r1], r4
	mov	[r5], r3
	mov	rax, r0
	jmp	.LBB118_45
.LBB118_16:                             // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r2, t0
	mul	t0, 4
add	t0, 4
	div	t0, 4
	mov	t0, [t0]
	jz	t0, .LBB118_18
	jmp	.LBB118_17
.LBB118_17:                             // %.preheader
                                        //   in Loop: Header=BB118_16 Depth=1
	jl	t0, r7, .LBB118_16
	jmp	.LBB118_18
.LBB118_18:                             // %.loopexit
	jne	t0, r7, .LBB118_25
	jmp	.LBB118_19
.LBB118_19:
	mul	r7, 4
	mov	t0, r7
	div	t0, 4
	mov	t0, [t0]
	mov	t2, r6
add	t2, -2147483648
	mov	t1, t0
add	t1, -2147483648
	jl	t1, t2, .LBB118_25
	jmp	.LBB118_20
.LBB118_20:
add	r7, 4
	div	r7, 4
	mov	r1, [r7]
	mov	r7, r6
add	r7, -2147483646
	jge	t1, r7, .LBB118_24
	jmp	.LBB118_21
.LBB118_21:
	add	t0, x1
	mov	[r5], t0
	jnz	r2, .LBB118_23
	jmp	.LBB118_22
.LBB118_22:
	mov	r2, 131074
	mov	[r2], r1
	mov	rax, r0
	jmp	.LBB118_45
.LBB118_23:
	mul	r2, 4
add	r2, 4
	div	r2, 4
	mov	[r2], r1
	mov	rax, r0
	jmp	.LBB118_45
.LBB118_24:
	add	r4, r3
	mov	r7, r4
	mul	r7, 4
	sub	t0, r6
	mov	r6, r7
	div	r6, 4
	mov	[r6], t0
add	r7, 4
	div	r7, 4
	mov	[r7], r1
	inline execute store success score r1 vm_regs if score r2 vm_regs matches 0
	mul	r2, 4
	mov	r6, 524292
	sub	r6, r2
add	r2, 4
	mul	r6, r1
	add	r6, r2
	div	r6, 4
	mov	[r6], r4
	mov	[r5], r3
	mov	rax, r0
	jmp	.LBB118_45
.LBB118_25:
	mov	x0, r0
	mov	r0, r1
	mov	x3, r1
	call	malloc
	mov	r1, x3
	mov	r0, x0
	mov	x0, rax
	mov	rax, 0
	jz	x0, .LBB118_45
	jmp	.LBB118_26
.LBB118_26:
	mul	x1, 4
	mov	r2, x1
add	r2, 2147483644
	inline execute store success score r2 vm_regs if score r2 vm_regs < x2 vm_regs
	sub	x1, r1
add	x1, -4
	mul	x1, r2
	add	x1, r1
	mov	r2, 16
	mov	r1, r0
	mov	r3, x0
	jl	x1, r2, .LBB118_39
	jmp	.LBB118_27
.LBB118_27:
	mov	r3, x0
	rem	r3, 4
	mov	r2, 8
	sub	r2, r3
	mov	r1, 0
	mov	r6, r0
.LBB118_28:                             // =>This Inner Loop Header: Depth=1
	mov	r4, x0
	mov	r5, r0
	add	r5, r1
	add	r4, r1
	mov	r7, r5
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r5
	rem	t0, 4
	div	t0, 2
	div	r5, 4
	mov	r5, [r5]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	div	r5, t0
	rem	r5, 256
	mov	r7, r4
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r4
	rem	t0, 4
	div	t0, 2
	div	r4, 4
	mov	t1, [r4]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	rem	r5, 256
	mov	r7, t1
	div	r7, t0
	rem	r7, 256
	sub	r5, r7
	mul	r5, t0
	add	r5, t1
	mov	[r4], r5
add	r1, 1
add	r6, 1
	jne	r2, r1, .LBB118_28
	jmp	.LBB118_29
.LBB118_29:
	mov	r2, r0
	add	r2, r1
	add	x1, r3
	mov	r3, r2
	rem	r3, 4
add	x1, -8
	jnz	r3, .LBB118_36
	jmp	.LBB118_30
.LBB118_30:
	mov	r4, x0
	mov	r3, 16
	add	r4, r1
	jl	x1, r3, .LBB118_32
	jmp	.LBB118_31
.LBB118_31:                             // %.preheader.i.preheader
	mov	r4, x0
	add	r4, r1
	add	r1, r0
	mov	r2, 0
	mov	r3, -2147483633
	jmp	.LBB118_34
.LBB118_32:                             // %.preheader83
	mov	r5, -2147483645
	mov	r6, x1
	mov	r1, r2
	mov	r3, r4
	jmp	.LBB118_35
.LBB118_33:
	add	r4, r2
	add	r1, r2
	mov	r5, 3
	mov	r2, r1
	mov	r3, r4
	jg	x1, r5, .LBB118_32
	jmp	.LBB118_39
.LBB118_34:                             // %.preheader.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r5, r1
	add	r5, r2
	mov	r6, r4
	mov	r7, r5
	div	r7, 4
	mov	r7, [r7]
	add	r6, r2
	mov	t0, r6
	div	t0, 4
	mov	[t0], r7
	mov	r7, r5
add	r7, 4
	div	r7, 4
	mov	r7, [r7]
	mov	t0, r6
add	t0, 4
	div	t0, 4
	mov	[t0], r7
	mov	r7, r5
add	r7, 8
	div	r7, 4
	mov	r7, [r7]
	mov	t0, r6
add	t0, 8
	div	t0, 4
	mov	[t0], r7
add	r5, 12
	div	r5, 4
	mov	r5, [r5]
	mov	r7, x1
add	r6, 12
	div	r6, 4
	mov	[r6], r5
add	x1, -16
add	r7, 2147483632
add	r2, 16
	jg	r7, r3, .LBB118_34
	jmp	.LBB118_33
.LBB118_35:                             // =>This Inner Loop Header: Depth=1
add	r1, 4
	div	r2, 4
	mov	r2, [r2]
add	r3, 4
	div	r4, 4
add	x1, -4
	mov	r7, r6
add	r7, 2147483644
	mov	[r4], r2
	mov	r6, x1
	mov	r4, r3
	mov	r2, r1
	jg	r7, r5, .LBB118_35
	jmp	.LBB118_39
.LBB118_36:
	mov	r5, 8
	sub	r5, r3
	rem	r6, 4
	mov	r4, r0
	sub	r4, r6
	mul	r3, 8
	mov	r6, r4
	add	r6, r1
	div	r6, 4
	mov	t0, [r6]
	mov	r7, r4
add	r7, 4
	mov	r6, 0
	mov	t1, r3
	div	t1, 4
	rem	t1, 2
	mul	t1, 15
add	t1, 1
	mov	t2, r3
	div	t2, 2
	rem	t2, 2
	mul	t2, 3
add	t2, 1
	mul	t2, t1
	mov	t3, r3
	div	t3, 8
	rem	t3, 2
	mul	t3, 255
add	t3, 1
	mul	t3, t2
	mov	t1, r3
	div	t1, 16
	rem	t1, 2
	mul	t1, 65535
add	t1, 1
	mul	t1, t3
	mov	t2, -2147483648
	div	t2, t1
	rem	r3, 2
add	r3, 1
	div	t2, r3
add	r5, -2147483648
.LBB118_37:                             // =>This Inner Loop Header: Depth=1
	mov	t3, x1
	mov	t4, x0
	mov	t5, r1
	add	t5, r6
	add	t5, r7
	div	t5, 4
	mov	t5, [t5]
	add	t4, r6
	add	t4, r1
	mov	t6, t0
	div	t6, 1073741824
	div	t6, 2
	mov	t7, t5
	sub	t7, t6
	mul	t7, t2
	mul	t7, 2
	div	t0, t1
	div	t0, r3
	sub	t0, t7
	div	t4, 4
	mov	[t4], t0
add	x1, -4
add	t3, 2147483644
add	r6, 4
	mov	t0, t5
	jge	t3, r5, .LBB118_37
	jmp	.LBB118_38
.LBB118_38:
	mov	r3, r2
	div	r3, 4
	mul	r3, 4
	sub	r2, r3
	add	r2, r6
	add	r2, r4
	add	r2, r1
	mov	r3, x0
	add	r3, r1
	add	r3, r6
	mov	r1, r2
	jmp	.LBB118_40
.LBB118_39:                             // %.loopexit8.i
	jz	x1, .LBB118_42
	jmp	.LBB118_40
.LBB118_40:                             // %.preheader80
	mov	r2, r1
	mov	r4, r3
.LBB118_41:                             // =>This Inner Loop Header: Depth=1
add	x1, -1
add	r2, 1
	mov	r5, r1
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r1
	rem	r6, 4
	div	r6, 2
	div	r1, 4
	mov	r1, [r1]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r1, r6
	rem	r1, 256
add	r4, 1
	mov	r5, r3
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r3
	rem	r6, 4
	div	r6, 2
	div	r3, 4
	mov	r7, [r3]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	rem	r1, 256
	mov	r5, r7
	div	r5, r6
	rem	r5, 256
	sub	r1, r5
	mul	r1, r6
	add	r1, r7
	mov	[r3], r1
	mov	r3, r4
	mov	r1, r2
	jnz	x1, .LBB118_41
	jmp	.LBB118_42
.LBB118_42:                             // %memcpy.exit
	call	free
	mov	rax, x0
	jmp	.LBB118_45
.LBB118_43:
	sub	x1, r3
	mov	r1, x1
add	r1, -2147483648
	mov	r6, -2147483646
	mov	rax, r0
	jl	r1, r6, .LBB118_45
	jmp	.LBB118_44
.LBB118_44:
	add	r4, r3
	mov	[r5], r3
	mul	r4, 4
	div	r4, 4
	add	r2, r3
	mul	r2, 4
	mov	[r4], x1
	mov	x0, r0
	mov	r0, r2
	call	free
	mov	rax, x0
.LBB118_45:
	mov	x3, [rsp]
	mov	x2, [rsp+1]
	mov	x1, [rsp+2]
	mov	x0, [rsp+3]
add	rsp, 4
	ret
// -- End function
// -- Begin function calloc
calloc:                                 // @calloc
// %bb.0:
sub	rsp, 1
	mov	[rsp], x0
	mov	x0, r1
	jz	r0, .LBB119_2
	jmp	.LBB119_1
.LBB119_1:
	mov	r1, x0
	mov	r2, r0
	div	r2, 65536
	rem	r2, 65536
	rem	r1, 65536
	mov	r3, r2
	mul	r3, r1
	mov	r4, r0
	rem	r4, 65536
	mul	r1, r4
	div	r1, 65536
	rem	r1, 65536
	add	r1, r3
	mov	r3, r1
	div	r3, 65536
	rem	r3, 65536
	rem	r1, 65536
	mov	r5, x0
	div	r5, 65536
	rem	r5, 65536
	mul	r4, r5
	add	r4, r1
	div	r4, 65536
	rem	r4, 65536
	add	r4, r3
	mul	r5, r2
	add	r5, r4
	inline execute store success score r1 vm_regs unless score r5 vm_regs matches 0
	mov	rax, 0
	jnz	r1, .LBB119_18
	jmp	.LBB119_2
.LBB119_2:
	mul	x0, r0
	mov	r0, x0
	call	malloc
	mov	r0, rax
	mov	rax, 0
	jz	r0, .LBB119_18
	jmp	.LBB119_3
.LBB119_3:
	mov	r1, r0
	rem	r1, 4
	mov	rax, r0
	jz	r1, .LBB119_8
	jmp	.LBB119_4
.LBB119_4:                              // %.preheader2.preheader
	mov	r2, r0
add	r2, 1
	mov	r1, 0
.LBB119_5:                              // %.preheader2
                                        // =>This Inner Loop Header: Depth=1
	je	x0, r1, .LBB119_18
	jmp	.LBB119_6
.LBB119_6:                              //   in Loop: Header=BB119_5 Depth=1
	mov	r3, r0
	add	r3, r1
	mov	r4, r3
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r3
	rem	r5, 4
	div	r3, 4
	mov	r6, [r3]
	div	r5, 2
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	mov	r4, r6
	div	r4, r5
	rem	r4, 256
	mov	r7, 0
	sub	r7, r4
	mul	r7, r5
	add	r7, r6
	mov	[r3], r7
	mov	r3, r2
	add	r3, r1
	rem	r3, 4
add	r1, 1
	jnz	r3, .LBB119_5
	jmp	.LBB119_7
.LBB119_7:                              // %.loopexit7.i.loopexit
	add	r0, r1
	sub	x0, r1
.LBB119_8:                              // %.loopexit7.i
	mov	r1, x0
add	r1, -2147483648
	mov	r2, -2147483644
	jl	r1, r2, .LBB119_15
	jmp	.LBB119_9
.LBB119_9:
	mov	r2, -2147483632
	jl	r1, r2, .LBB119_11
	jmp	.LBB119_10
.LBB119_10:                             // %.preheader.i.preheader
	mov	r1, -2147483633
	jmp	.LBB119_13
.LBB119_11:                             // %.preheader33
	mov	r1, -2147483645
	mov	r2, r0
	mov	r3, x0
	jmp	.LBB119_14
.LBB119_12:
	mov	r1, 3
	jg	x0, r1, .LBB119_11
	jmp	.LBB119_15
.LBB119_13:                             // %.preheader.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r2, x0
	mov	r3, r0
add	r3, 4
	mov	r4, r0
	div	r4, 4
	mov	[r4], 0
	mov	r4, r0
add	r4, 8
	div	r3, 4
	mov	[r3], 0
	mov	r3, r0
add	r3, 12
	div	r4, 4
	mov	[r4], 0
add	r0, 16
	div	r3, 4
	mov	[r3], 0
add	r2, 2147483632
add	x0, -16
	jg	r2, r1, .LBB119_13
	jmp	.LBB119_12
.LBB119_14:                             // =>This Inner Loop Header: Depth=1
add	r0, 4
	div	r2, 4
add	x0, -4
	mov	r4, r3
add	r4, 2147483644
	mov	[r2], 0
	mov	r2, r0
	mov	r3, x0
	jg	r4, r1, .LBB119_14
	jmp	.LBB119_15
.LBB119_15:                             // %.loopexit5.i
	jz	x0, .LBB119_18
	jmp	.LBB119_16
.LBB119_16:                             // %.preheader.preheader
	mov	r1, r0
.LBB119_17:                             // %.preheader
                                        // =>This Inner Loop Header: Depth=1
add	x0, -1
add	r1, 1
	mov	r2, r0
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r0
	rem	r3, 4
	div	r0, 4
	mov	r4, [r0]
	div	r3, 2
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	mov	r2, r4
	div	r2, r3
	rem	r2, 256
	mov	r5, 0
	sub	r5, r2
	mul	r5, r3
	add	r5, r4
	mov	[r0], r5
	mov	r0, r1
	jnz	x0, .LBB119_17
	jmp	.LBB119_18
.LBB119_18:                             // %memset.exit
	mov	x0, [rsp]
add	rsp, 1
	ret
// -- End function
// -- Begin function __mcf_ftoa
__mcf_ftoa:                             // @__mcf_ftoa
// %bb.0:
	mov	r3, mcasm_static_ec368ae398e631dc85cc2dab5c582524
	mul	r3, 4
	mov	r2, 9
	jmp	gcvt_fast
// -- End function
// -- Begin function d2fixed_buffered_n
d2fixed_buffered_n:                     // @d2fixed_buffered_n
// %bb.0:                               // %memcpy.exit
sub	rsp, 31
	mov	[rsp], x15
	mov	x15, rsp
	mov	[rsp+1], x14
	mov	x14, rsp
add	x14, 3
	div	x14, 2
	mul	x14, 2
	mov	[x14+27], x0
	mov	[x14+26], x1
	mov	[x14+25], x2
	mov	[x14+24], x3
	mov	[x14+23], x4
	mov	[x14+22], x5
	mov	[x14+21], x6
	mov	[x14+20], x7
	mov	[x14+19], x8
	mov	[x14+18], x9
	mov	[x14+17], x10
	mov	[x14+16], x11
	mov	[x14+15], x12
	mov	[x14+14], x13
	mov	x1, r3
	mov	x0, r0
	mov	x4, r1
	rem	x4, 1048576
	mov	r0, r1
	div	r0, 1048576
	rem	r0, 2048
	mov	r4, 2047
	inline execute store success score r5 vm_regs unless score x0 vm_regs matches 0
	inline execute store success score r3 vm_regs unless score x4 vm_regs matches 0
	jne	r0, r4, .LBB121_6
	jmp	.LBB121_1
.LBB121_1:
	add	r5, r3
	jz	r5, .LBB121_3
	jmp	.LBB121_2
.LBB121_2:                              // %memcpy.exit38.loopexit175
	mov	r1, x1
add	r1, 1
	mov	r0, x1
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r2, x1
	rem	r2, 4
	div	r2, 2
	mov	r3, x1
	div	r3, 4
	mov	r4, [r3]
	mul	r2, 65535
add	r2, 1
	mul	r2, r0
	mov	r0, 110
	mov	r5, r4
	div	r5, r2
	rem	r5, 256
	mov	r6, 110
	sub	r6, r5
	mul	r6, r2
	add	r6, r4
	mov	[r3], r6
add	x1, 2
	mov	r2, r1
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r1
	rem	r3, 4
	div	r3, 2
	div	r1, 4
	mov	r4, [r1]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	mov	r2, 97
	mov	r5, r4
	div	r5, r3
	rem	r5, 256
	sub	r2, r5
	mul	r2, r3
	add	r2, r4
	mov	[r1], r2
	mov	r1, x1
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, x1
	rem	r2, 4
	div	x1, 4
	mov	r3, [x1]
	div	r2, 2
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	mov	r1, r3
	div	r1, r2
	rem	r1, 256
	sub	r0, r1
	mul	r0, r2
	add	r0, r3
	mov	[x1], r0
	mov	x3, 3
	jmp	.LBB121_183
.LBB121_3:
	mov	r0, -1
	mov	x3, 8
	jg	r1, r0, .LBB121_5
	jmp	.LBB121_4
.LBB121_4:
	mov	r0, x1
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r2, x1
	rem	r2, 4
	div	r2, 2
	mov	r3, x1
	div	r3, 4
	mov	r4, [r3]
	mul	r2, 65535
add	r2, 1
	mul	r2, r0
	mov	r0, 45
	mov	r5, r4
	div	r5, r2
	rem	r5, 256
	sub	r0, r5
	mul	r0, r2
	add	r0, r4
	mov	[r3], r0
	mov	x3, 9
.LBB121_5:                              // %memcpy.exit38.loopexit
	div	r1, 1073741824
	div	r1, 2
	sub	x1, r1
	mov	r1, x1
add	r1, 1
	mov	r0, x1
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r2, x1
	rem	r2, 4
	div	r2, 2
	mov	r3, x1
	div	r3, 4
	mov	r4, [r3]
	mul	r2, 65535
add	r2, 1
	mul	r2, r0
	mov	r0, 73
	mov	r5, r4
	div	r5, r2
	rem	r5, 256
	sub	r0, r5
	mul	r0, r2
	add	r0, r4
	mov	[r3], r0
	mov	r2, x1
add	r2, 2
	mov	r0, r1
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r3, r1
	rem	r3, 4
	div	r3, 2
	div	r1, 4
	mov	r4, [r1]
	mul	r3, 65535
add	r3, 1
	mul	r3, r0
	mov	r0, 110
	mov	r5, r4
	div	r5, r3
	rem	r5, 256
	mov	r6, 110
	sub	r6, r5
	mul	r6, r3
	add	r6, r4
	mov	[r1], r6
	mov	r3, x1
add	r3, 3
	mov	r1, r2
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r4, r2
	rem	r4, 4
	div	r4, 2
	div	r2, 4
	mov	r5, [r2]
	mul	r4, 65535
add	r4, 1
	mul	r4, r1
	mov	r1, 102
	mov	r6, r5
	div	r6, r4
	rem	r6, 256
	sub	r1, r6
	mul	r1, r4
	add	r1, r5
	mov	[r2], r1
	mov	r2, x1
add	r2, 4
	mov	r1, r3
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r4, r3
	rem	r4, 4
	div	r4, 2
	div	r3, 4
	mov	r5, [r3]
	mul	r4, 65535
add	r4, 1
	mul	r4, r1
	mov	r1, 105
	mov	r6, r5
	div	r6, r4
	rem	r6, 256
	mov	r7, 105
	sub	r7, r6
	mul	r7, r4
	add	r7, r5
	mov	[r3], r7
	mov	r3, x1
add	r3, 5
	mov	r4, r2
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r2
	rem	r5, 4
	div	r2, 4
	mov	r6, [r2]
	div	r5, 2
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	mov	r4, r6
	div	r4, r5
	rem	r4, 256
	sub	r0, r4
	mul	r0, r5
	add	r0, r6
	mov	[r2], r0
	mov	r0, x1
add	r0, 6
	mov	r2, r3
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r4, r3
	rem	r4, 4
	div	r3, 4
	mov	r5, [r3]
	div	r4, 2
	mul	r4, 65535
add	r4, 1
	mul	r4, r2
	mov	r2, r5
	div	r2, r4
	rem	r2, 256
	sub	r1, r2
	mul	r1, r4
	add	r1, r5
	mov	[r3], r1
add	x1, 7
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, r0
	rem	r2, 4
	div	r2, 2
	div	r0, 4
	mov	r3, [r0]
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	mov	r1, 116
	mov	r4, r3
	div	r4, r2
	rem	r4, 256
	sub	r1, r4
	mul	r1, r2
	add	r1, r3
	mov	[r0], r1
	mov	r0, x1
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r1, x1
	rem	r1, 4
	div	r1, 2
	div	x1, 4
	mov	r2, [x1]
	mul	r1, 65535
add	r1, 1
	mul	r1, r0
	mov	r0, 121
	mov	r3, r2
	div	r3, r1
	rem	r3, 256
	sub	r0, r3
	mul	r0, r1
	add	r0, r2
	mov	[x1], r0
	jmp	.LBB121_183
.LBB121_6:
	add	r5, r3
	jnz	r5, .LBB121_26
	jmp	.LBB121_7
.LBB121_7:
	jnz	r0, .LBB121_26
	jmp	.LBB121_8
.LBB121_8:
	mov	r3, -1
	mov	r0, 0
	jg	r1, r3, .LBB121_10
	jmp	.LBB121_9
.LBB121_9:
	mov	r0, x1
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r1, x1
	rem	r1, 4
	div	r1, 2
	mov	r5, x1
	div	r5, 4
	mov	r3, [r5]
	mul	r1, 65535
add	r1, 1
	mul	r1, r0
	mov	r0, 45
	mov	r4, r3
	div	r4, r1
	rem	r4, 256
	sub	r0, r4
	mul	r0, r1
	add	r0, r3
	mov	[r5], r0
	mov	r0, 1
.LBB121_10:
	mov	x3, r0
	mov	t0, x1
	add	t0, r0
add	x3, 1
	mov	r1, t0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r3, t0
	rem	r3, 4
	div	r3, 2
	mov	r4, t0
	div	r4, 4
	mov	r5, [r4]
	mul	r3, 65535
add	r3, 1
	mul	r3, r1
	mov	r1, 48
	mov	r6, r5
	div	r6, r3
	rem	r6, 256
	sub	r1, r6
	mul	r1, r3
	add	r1, r5
	mov	[r4], r1
	jz	r2, .LBB121_183
	jmp	.LBB121_11
.LBB121_11:
	add	x3, x1
add	r0, 2
	mov	r1, x3
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r3, x3
	rem	r3, 4
	div	r3, 2
	div	x3, 4
	mov	r4, [x3]
	mul	r3, 65535
add	r3, 1
	mul	r3, r1
	mov	r1, 46
	mov	r5, r4
	div	r5, r3
	rem	r5, 256
	sub	r1, r5
	mul	r1, r3
	add	x1, r0
	add	r1, r4
	mov	r3, x1
	rem	r3, 4
	mov	[x3], r1
	mov	r1, r2
	jz	r3, .LBB121_15
	jmp	.LBB121_12
.LBB121_12:                             // %.preheader78.preheader
add	t0, 3
	mov	r3, x1
	mov	r1, r2
.LBB121_13:                             // %.preheader78
                                        // =>This Inner Loop Header: Depth=1
	jz	r1, .LBB121_25
	jmp	.LBB121_14
.LBB121_14:                             //   in Loop: Header=BB121_13 Depth=1
add	r1, -1
	mov	x1, r3
add	x1, 1
	mov	r4, r3
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r3
	rem	r5, 4
	div	r3, 4
	mov	r6, [r3]
	div	r5, 2
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	mov	r4, r6
	div	r4, r5
	rem	r4, 256
	mov	r7, 48
	sub	r7, r4
	mul	r7, r5
	add	r7, r6
	mov	[r3], r7
	mov	r4, t0
	rem	r4, 4
add	t0, 1
	mov	r3, x1
	jnz	r4, .LBB121_13
	jmp	.LBB121_15
.LBB121_15:                             // %.loopexit7.i
	mov	r4, r1
add	r4, -2147483648
	mov	r3, -2147483644
	jl	r4, r3, .LBB121_22
	jmp	.LBB121_16
.LBB121_16:
	mov	r3, -2147483632
	jl	r4, r3, .LBB121_18
	jmp	.LBB121_17
.LBB121_17:                             // %.preheader.i.preheader
	mov	r6, -2147483633
	jmp	.LBB121_20
.LBB121_18:                             // %.preheader432
	mov	r6, -2147483645
	mov	r3, x1
	mov	r4, r1
	jmp	.LBB121_21
.LBB121_19:
	mov	r3, 3
	jg	r1, r3, .LBB121_18
	jmp	.LBB121_22
.LBB121_20:                             // %.preheader.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r3, r1
	mov	r4, x1
add	r4, 4
	mov	r5, x1
	div	r5, 4
	mov	[r5], 808464432
	mov	r5, x1
add	r5, 8
	div	r4, 4
	mov	[r4], 808464432
	mov	r4, x1
add	r4, 12
	div	r5, 4
	mov	[r5], 808464432
add	x1, 16
	div	r4, 4
	mov	[r4], 808464432
add	r3, 2147483632
add	r1, -16
	jg	r3, r6, .LBB121_20
	jmp	.LBB121_19
.LBB121_21:                             // =>This Inner Loop Header: Depth=1
add	x1, 4
	div	r3, 4
add	r1, -4
	mov	r5, r4
add	r5, 2147483644
	mov	[r3], 808464432
	mov	r3, x1
	mov	r4, r1
	jg	r5, r6, .LBB121_21
	jmp	.LBB121_22
.LBB121_22:                             // %.loopexit5.i
	jz	r1, .LBB121_25
	jmp	.LBB121_23
.LBB121_23:                             // %.preheader.preheader
	mov	r7, x1
.LBB121_24:                             // %.preheader
                                        // =>This Inner Loop Header: Depth=1
add	r1, -1
add	r7, 1
	mov	r3, x1
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, x1
	rem	r4, 4
	div	x1, 4
	mov	r5, [x1]
	div	r4, 2
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	mov	r3, r5
	div	r3, r4
	rem	r3, 256
	mov	r6, 48
	sub	r6, r3
	mul	r6, r4
	add	r6, r5
	mov	[x1], r6
	mov	x1, r7
	jnz	r1, .LBB121_24
	jmp	.LBB121_25
.LBB121_25:                             // %memset.exit
	add	r0, r2
	mov	x3, r0
	jmp	.LBB121_183
.LBB121_26:
	jz	r0, .LBB121_28
	jmp	.LBB121_27
.LBB121_27:
add	x4, 1048576
.LBB121_28:
	mov	r5, -1074
	jz	r0, .LBB121_30
	jmp	.LBB121_29
.LBB121_29:
add	r0, -1075
	mov	r5, r0
.LBB121_30:
	mov	[x14+3], r2
	mov	r0, -1
	mov	x3, 0
	jg	r1, r0, .LBB121_32
	jmp	.LBB121_31
.LBB121_31:
	mov	r0, x1
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r1, x1
	rem	r1, 4
	div	r1, 2
	mov	r2, x1
	div	r2, 4
	mov	r3, [r2]
	mul	r1, 65535
add	r1, 1
	mul	r1, r0
	mov	r0, 45
	mov	r4, r3
	div	r4, r1
	rem	r4, 256
	sub	r0, r4
	mul	r0, r1
	add	r0, r3
	mov	[r2], r0
	mov	x3, 1
.LBB121_32:
	mov	r0, -52
	mov	[x14+4], r5
	jl	r5, r0, .LBB121_76
	jmp	.LBB121_33
.LBB121_33:
	mov	r0, [x14+4]
	inline execute store success score x6 vm_regs unless score r0 vm_regs matches ..0
	mul	x6, r0
	mov	x11, x6
	mul	x11, 78913
	div	x11, 262144
	rem	x11, 16384
	mul	x11, 7282
add	x11, 182050
	div	x11, 65536
	mov	x7, x6
	sub	x7, r0
add	x7, 128
	mov	r0, x1
add	r0, -4
	mov	[x14+7], r0
	mov	x2, 0
	mov	x13, -2147483645
	mov	x5, mcasm_static_50602a1580ab8762fe6e0bf21206ef78
	mul	x5, 4
	mov	x10, 1
	mov	x12, 99999999
	mov	x8, x11
.LBB121_34:                             // =>This Loop Header: Depth=1
                                        //     Child Loop BB121_38 Depth 2
                                        //     Child Loop BB121_66 Depth 2
                                        //     Child Loop BB121_47 Depth 2
                                        //     Child Loop BB121_50 Depth 2
add	x8, -1
	mov	x9, x14
	mul	x9, 4
add	x9, 32
	mov	r0, x6
	mov	r1, x8
	mov	r2, x9
	call	ryu_fill_pow10_split_exp
	mov	r0, x0
	mov	r1, x4
	mov	r2, x9
	mov	r3, x7
	call	ryu_mul_shift_mod1e9_exact
	rem	x2, 2
	jnz	x2, .LBB121_39
	jmp	.LBB121_35
.LBB121_35:                             //   in Loop: Header=BB121_34 Depth=1
	jnz	rax, .LBB121_53
	jmp	.LBB121_36
.LBB121_36:                             //   in Loop: Header=BB121_34 Depth=1
	mov	r0, 2
	jl	x11, r0, .LBB121_76
	jmp	.LBB121_37
.LBB121_37:                             // %.preheader98.preheader
                                        //   in Loop: Header=BB121_34 Depth=1
.LBB121_38:                             // %.preheader98
                                        //   Parent Loop BB121_34 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	x8, x11
add	x8, -2
	mov	x9, x14
	mul	x9, 4
add	x9, 32
	mov	r0, x6
	mov	r1, x8
	mov	r2, x9
	call	ryu_fill_pow10_split_exp
	mov	r0, x0
	mov	r1, x4
	mov	r2, x9
	mov	r3, x7
	call	ryu_mul_shift_mod1e9_exact
	jz	rax, .LBB121_75
	jmp	.LBB121_52
.LBB121_39:                             //   in Loop: Header=BB121_34 Depth=1
	mov	r0, x1
	add	r0, x3
	mov	r1, r0
	rem	r1, 4
	jz	rax, .LBB121_41
	jmp	.LBB121_40
.LBB121_40:                             // %memcpy.exit40
                                        //   in Loop: Header=BB121_34 Depth=1
	mov	r2, rax
	div	r2, 2
	mov	r3, r2
	div	r3, 1073741824
	mul	r3, -2147483648
	sub	r2, r3
	mov	r3, r2
	div	r3, 10000
	mov	r4, r3
	mul	r4, 2
	mul	r3, 20000
	mov	r5, rax
	sub	r5, r3
add	r5, -2147483648
	inline execute store success score r3 vm_regs if score r5 vm_regs matches -2147473648..
	add	r3, r4
	mov	r5, r3
	mul	r5, -10000
	add	r5, rax
	mov	r4, r5
	div	r4, 2
	mov	r6, r4
	div	r6, 1073741824
	mul	r6, -2147483648
	sub	r4, r6
	div	r4, 100
	mov	r6, r4
	mul	r6, 2
	mul	r4, 200
	mov	r7, r5
	sub	r7, r4
add	r7, -2147483648
	inline execute store success score r4 vm_regs if score r7 vm_regs matches -2147483548..
	add	r4, r6
	mov	r7, r0
	mov	t0, r4
	mul	t0, -100
	add	t0, r5
	mul	t0, 2
	add	t0, x5
add	r7, 7
	mov	r6, t0
add	r6, 1
	mov	r5, t0
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	t1, t0
	rem	t1, 4
	div	t1, 2
	div	t0, 4
	mov	t0, [t0]
	mul	t1, 65535
add	t1, 1
	mul	t1, r5
	div	t0, t1
	rem	t0, 256
	mov	r5, r0
add	r5, 8
	rem	t0, 256
	mov	t1, r7
	rem	t1, 2
	mul	t1, 255
add	t1, 1
	mov	t2, r7
	rem	t2, 4
	div	r7, 4
	mov	t3, [r7]
	div	t2, 2
	mul	t2, 65535
add	t2, 1
	mul	t2, t1
	mov	t1, t3
	div	t1, t2
	rem	t1, 256
	sub	t0, t1
	mul	t0, t2
	add	t0, t3
	mov	[r7], t0
	mov	r7, r6
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r6
	rem	t0, 4
	div	t0, 2
	div	r6, 4
	mov	r6, [r6]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	div	r6, t0
	rem	r6, 256
	rem	r6, 256
	mov	r7, r5
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r5
	rem	t0, 4
	div	r5, 4
	mov	t1, [r5]
	div	t0, 2
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	mov	r7, t1
	div	r7, t0
	rem	r7, 256
	sub	r6, r7
	mul	r6, t0
	add	r6, t1
	mov	[r5], r6
	mov	r6, r0
	mul	r4, 2
	add	r4, x5
add	r6, 5
	mov	r5, r4
add	r5, 1
	mov	r7, r4
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r4
	rem	t0, 4
	div	t0, 2
	div	r4, 4
	mov	t1, [r4]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	div	t1, t0
	rem	t1, 256
	mov	r4, r0
add	r4, 6
	rem	t1, 256
	mov	r7, r6
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r6
	rem	t0, 4
	div	r6, 4
	mov	t2, [r6]
	div	t0, 2
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	mov	r7, t2
	div	r7, t0
	rem	r7, 256
	sub	t1, r7
	mul	t1, t0
	add	t1, t2
	mov	[r6], t1
	mov	r6, r5
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r5
	rem	r7, 4
	div	r7, 2
	div	r5, 4
	mov	r5, [r5]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	div	r5, r7
	rem	r5, 256
	rem	r5, 256
	mov	r6, r4
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r4
	rem	r7, 4
	div	r4, 4
	mov	t0, [r4]
	div	r7, 2
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	mov	r6, t0
	div	r2, 100000000
	div	r6, r7
	mov	t1, r2
	mul	t1, 2
	mul	r2, 200000000
	sub	rax, r2
add	rax, -2147483648
	inline execute store success score r2 vm_regs if score rax vm_regs matches -2047483648..
	add	r2, t1
	rem	r6, 256
	mov	t1, r2
	mul	t1, -10000
	add	t1, r3
	sub	r5, r6
	mov	r3, t1
	div	r3, 2
	mul	r5, r7
	mov	r6, r3
	div	r6, 1073741824
	mul	r6, -2147483648
	sub	r3, r6
	div	r3, 100
	add	r5, t0
	mov	r6, r3
	mul	r6, 2
	mul	r3, 200
	mov	r7, t1
	sub	r7, r3
add	r7, -2147483648
	inline execute store success score r3 vm_regs if score r7 vm_regs matches -2147483548..
	add	r3, r6
	mov	[r4], r5
	mov	r4, r3
	mul	r4, -100
	add	r4, t1
	mul	r4, 2
	mov	r6, r0
	add	r4, x5
add	r6, 3
	mov	r5, r4
add	r5, 1
	mov	r7, r4
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r4
	rem	t0, 4
	div	t0, 2
	div	r4, 4
	mov	t1, [r4]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	div	t1, t0
	rem	t1, 256
	mov	r4, r0
add	r4, 4
	rem	t1, 256
	mov	r7, r6
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r6
	rem	t0, 4
	div	r6, 4
	mov	t2, [r6]
	div	t0, 2
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	mov	r7, t2
	div	r7, t0
	rem	r7, 256
	sub	t1, r7
	mul	t1, t0
	add	t1, t2
	mov	[r6], t1
	mov	r6, r5
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r5
	rem	r7, 4
	div	r7, 2
	div	r5, 4
	mov	r5, [r5]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	div	r5, r7
	rem	r5, 256
	rem	r5, 256
	mov	r6, r4
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r4
	rem	r7, 4
	div	r4, 4
	mov	t0, [r4]
	div	r7, 2
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	mov	r6, t0
	div	r6, r7
	rem	r6, 256
	sub	r5, r6
	mul	r5, r7
	add	r5, t0
	mov	[r4], r5
	mul	r3, 2
	add	r3, x5
	mov	r5, r0
add	r5, 1
	mov	r4, r3
add	r4, 1
	mov	r6, r3
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r3
	rem	r7, 4
	div	r7, 2
	div	r3, 4
	mov	r3, [r3]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	div	r3, r7
	rem	r3, 256
	rem	r3, 256
	mov	r6, r5
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r5
	rem	r7, 4
	div	r5, 4
	mov	t0, [r5]
	div	r7, 2
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	mov	r6, t0
	div	r6, r7
	rem	r6, 256
	sub	r3, r6
	mul	r3, r7
	add	r3, t0
	mov	[r5], r3
	mov	r3, r0
add	r3, 2
	mov	r5, r4
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r4
	rem	r6, 4
	div	r6, 2
	div	r4, 4
	mov	r4, [r4]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r4, r6
	rem	r4, 256
	rem	r4, 256
	mov	r5, r3
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r3
	rem	r6, 4
	div	r3, 4
	mov	r7, [r3]
	div	r6, 2
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	mov	r5, r7
	div	r5, r6
	rem	r5, 256
	sub	r4, r5
	mul	r4, r6
	add	r4, r7
	mov	[r3], r4
add	r2, 48
	rem	r2, 256
	mov	r3, r0
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	div	r0, 4
	mov	r4, [r0]
	div	r1, 2
	mul	r1, 65535
add	r1, 1
	mul	r1, r3
	mov	r3, r4
	div	r3, r1
	rem	r3, 256
	sub	r2, r3
	mul	r2, r1
	add	r2, r4
	mov	[r0], r2
	jmp	.LBB121_51
.LBB121_41:                             //   in Loop: Header=BB121_34 Depth=1
	mov	r3, 9
	mov	r2, r0
	jz	r1, .LBB121_46
	jmp	.LBB121_42
.LBB121_42:                             // %.preheader95.preheader
                                        //   in Loop: Header=BB121_34 Depth=1
	mov	r2, r0
add	r2, 1
	mov	r3, r0
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r0
	div	r4, 4
	mov	r5, [r4]
	div	r1, 2
	mul	r1, 65535
add	r1, 1
	mul	r1, r3
	mov	r3, r5
	div	r3, r1
	rem	r3, 256
	mov	r6, 48
	sub	r6, r3
	mul	r6, r1
	add	r6, r5
	mov	[r4], r6
	mov	r1, r2
	rem	r1, 4
	mov	r3, 8
	jz	r1, .LBB121_46
	jmp	.LBB121_43
.LBB121_43:                             // %.preheader95.1
                                        //   in Loop: Header=BB121_34 Depth=1
	mov	r2, r0
	mov	r1, r0
add	r1, 1
add	r2, 2
	mov	r3, r1
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r1
	rem	r4, 4
	div	r1, 4
	mov	r5, [r1]
	div	r4, 2
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	mov	r3, r5
	div	r3, r4
	rem	r3, 256
	mov	r6, 48
	sub	r6, r3
	mul	r6, r4
	add	r6, r5
	mov	[r1], r6
	mov	r1, r2
	rem	r1, 4
	mov	r3, 7
	jz	r1, .LBB121_46
	jmp	.LBB121_44
.LBB121_44:                             // %.preheader95.2
                                        //   in Loop: Header=BB121_34 Depth=1
	mov	r2, r0
	mov	r1, r0
add	r1, 2
add	r2, 3
	mov	r3, r1
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r1
	rem	r4, 4
	div	r1, 4
	mov	r5, [r1]
	div	r4, 2
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	mov	r3, r5
	div	r3, r4
	rem	r3, 256
	mov	r6, 48
	sub	r6, r3
	mul	r6, r4
	add	r6, r5
	mov	[r1], r6
	mov	r1, r2
	rem	r1, 4
	mov	r3, 6
	jz	r1, .LBB121_46
	jmp	.LBB121_45
.LBB121_45:                             // %.preheader95.3
                                        //   in Loop: Header=BB121_34 Depth=1
	mov	r2, r0
add	r0, 3
add	r2, 4
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r3, r0
	rem	r3, 4
	div	r0, 4
	mov	r4, [r0]
	div	r3, 2
	mul	r3, 65535
add	r3, 1
	mul	r3, r1
	mov	r1, r4
	div	r1, r3
	rem	r1, 256
	mov	r5, 48
	sub	r5, r1
	mul	r5, r3
	add	r5, r4
	mov	[r0], r5
	mov	r3, 5
.LBB121_46:                             // %.thread.preheader
                                        //   in Loop: Header=BB121_34 Depth=1
.LBB121_47:                             // %.thread
                                        //   Parent Loop BB121_34 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r0, r3
	mov	r1, r2
add	r2, 4
	div	r1, 4
	mov	[r1], 808464432
add	r0, 2147483644
add	r3, -4
	jg	r0, x13, .LBB121_47
	jmp	.LBB121_48
.LBB121_48:                             // %.loopexit5.i45
                                        //   in Loop: Header=BB121_34 Depth=1
	jz	r3, .LBB121_51
	jmp	.LBB121_49
.LBB121_49:                             // %.preheader94.preheader
                                        //   in Loop: Header=BB121_34 Depth=1
	mov	r0, 0
.LBB121_50:                             // %.preheader94
                                        //   Parent Loop BB121_34 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r1, r2
	add	r1, r0
	mov	r4, r1
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r1
	rem	r5, 4
	div	r1, 4
	mov	r6, [r1]
	div	r5, 2
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	mov	r4, r6
	div	r4, r5
	rem	r4, 256
	mov	r7, 48
	sub	r7, r4
	mul	r7, r5
	add	r7, r6
add	r0, 1
	mov	[r1], r7
	jne	r3, r0, .LBB121_50
	jmp	.LBB121_51
.LBB121_51:                             // %memset.exit47
                                        //   in Loop: Header=BB121_34 Depth=1
add	x3, 9
	jmp	.LBB121_74
.LBB121_52:                             // %.loopexit99.loopexit
                                        //   in Loop: Header=BB121_34 Depth=1
add	x11, -1
.LBB121_53:                             // %.loopexit99
                                        //   in Loop: Header=BB121_34 Depth=1
	mov	r0, rax
add	r0, -2147483648
	mov	r1, -1147483648
	jl	r0, r1, .LBB121_55
	jmp	.LBB121_54
.LBB121_54:
	call	abort
.LBB121_55:                             //   in Loop: Header=BB121_34 Depth=1
	mov	r0, 9
	jg	rax, x12, .LBB121_65
	jmp	.LBB121_56
.LBB121_56:                             //   in Loop: Header=BB121_34 Depth=1
	mov	r0, 8
	mov	r1, 9999999
	jg	rax, r1, .LBB121_65
	jmp	.LBB121_57
.LBB121_57:                             //   in Loop: Header=BB121_34 Depth=1
	mov	r0, 7
	mov	r1, 999999
	jg	rax, r1, .LBB121_65
	jmp	.LBB121_58
.LBB121_58:                             //   in Loop: Header=BB121_34 Depth=1
	mov	r0, 6
	mov	r1, 99999
	jg	rax, r1, .LBB121_65
	jmp	.LBB121_59
.LBB121_59:                             //   in Loop: Header=BB121_34 Depth=1
	mov	r0, 5
	mov	r1, 9999
	jg	rax, r1, .LBB121_65
	jmp	.LBB121_60
.LBB121_60:                             //   in Loop: Header=BB121_34 Depth=1
	mov	r0, 4
	mov	r1, 999
	jg	rax, r1, .LBB121_64
	jmp	.LBB121_61
.LBB121_61:                             //   in Loop: Header=BB121_34 Depth=1
	mov	r0, 3
	mov	r1, 99
	jg	rax, r1, .LBB121_64
	jmp	.LBB121_62
.LBB121_62:                             //   in Loop: Header=BB121_34 Depth=1
	mov	r0, 2
	mov	r1, 9
	jg	rax, r1, .LBB121_64
	jmp	.LBB121_63
.LBB121_63:                             //   in Loop: Header=BB121_34 Depth=1
	mov	r0, 1
.LBB121_64:                             //   in Loop: Header=BB121_34 Depth=1
	mov	r3, 0
	jmp	.LBB121_68
.LBB121_65:                             //   in Loop: Header=BB121_34 Depth=1
	mov	r1, [x14+7]
	add	r1, x3
	add	r1, r0
	mov	r2, 0
.LBB121_66:                             // %memcpy.exit48
                                        //   Parent Loop BB121_34 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r3, rax
	mov	r4, r3
	div	r4, 2
	mov	r5, r4
	div	r5, 1073741824
	mul	r5, -2147483648
	sub	r4, r5
	div	r4, 10000
	mov	r5, r4
	mul	r5, 2
	mul	r4, 20000
	mov	r6, r3
	sub	r6, r4
add	r6, -2147483648
	inline execute store success score rax vm_regs if score r6 vm_regs matches -2147473648..
	add	rax, r5
	mov	r4, rax
	mul	r4, -10000
	add	r4, r3
	mov	r5, r4
	div	r5, 2
	mov	r6, r5
	div	r6, 1073741824
	mul	r6, -2147483648
	sub	r5, r6
	div	r5, 100
	mov	r6, r5
	mul	r6, 2
	mul	r5, 200
	mov	r7, r4
	sub	r7, r5
add	r7, -2147483648
	inline execute store success score r5 vm_regs if score r7 vm_regs matches -2147483548..
	add	r5, r6
	mov	r6, r5
	mul	r6, -100
	add	r6, r4
	mov	r4, r1
	add	r4, r2
	mul	r6, 2
	mov	t0, r4
	add	r6, x5
add	t0, 2
	mov	r7, r6
add	r7, 1
	mov	t1, r6
	rem	t1, 2
	mul	t1, 255
add	t1, 1
	mov	t2, r6
	rem	t2, 4
	div	t2, 2
	div	r6, 4
	mov	t3, [r6]
	mul	t2, 65535
add	t2, 1
	mul	t2, t1
	div	t3, t2
	rem	t3, 256
	mov	r6, r4
add	r6, 3
	rem	t3, 256
	mov	t1, t0
	rem	t1, 2
	mul	t1, 255
add	t1, 1
	mov	t2, t0
	rem	t2, 4
	div	t0, 4
	mov	t4, [t0]
	div	t2, 2
	mul	t2, 65535
add	t2, 1
	mul	t2, t1
	mov	t1, t4
	div	t1, t2
	rem	t1, 256
	sub	t3, t1
	mul	t3, t2
	add	t3, t4
	mov	[t0], t3
	mov	t0, r7
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r7
	rem	t1, 4
	div	t1, 2
	div	r7, 4
	mov	r7, [r7]
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	div	r7, t1
	rem	r7, 256
	rem	r7, 256
	mov	t0, r6
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r6
	rem	t1, 4
	div	r6, 4
	mov	t2, [r6]
	div	t1, 2
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	mov	t0, t2
	div	t0, t1
	rem	t0, 256
	sub	r7, t0
	mul	r7, t1
	add	r7, t2
	mul	r5, 2
	add	r5, x5
	mov	[r6], r7
	mov	r6, r5
add	r6, 1
	mov	r7, r5
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r5
	rem	t0, 4
	div	t0, 2
	div	r5, 4
	mov	t1, [r5]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	div	t1, t0
	rem	t1, 256
	mov	r5, r4
add	r5, 1
	rem	t1, 256
	mov	r7, r4
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r4
	rem	t0, 4
	div	r4, 4
	mov	t2, [r4]
	div	t0, 2
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	mov	r7, t2
	div	r7, t0
	rem	r7, 256
	sub	t1, r7
	mul	t1, t0
	add	t1, t2
	mov	[r4], t1
	mov	r4, r6
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r7, r6
	rem	r7, 4
	div	r7, 2
	div	r6, 4
	mov	r6, [r6]
	mul	r7, 65535
add	r7, 1
	mul	r7, r4
	div	r6, r7
	rem	r6, 256
	rem	r6, 256
	mov	r4, r5
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r7, r5
	rem	r7, 4
	div	r5, 4
	mov	t0, [r5]
	div	r7, 2
	mul	r7, 65535
add	r7, 1
	mul	r7, r4
	mov	r4, t0
	div	r4, r7
	rem	r4, 256
	sub	r6, r4
	mul	r6, r7
	add	r6, t0
	mov	[r5], r6
add	r2, -4
	jg	r3, x12, .LBB121_66
	jmp	.LBB121_67
.LBB121_67:                             // %.loopexit97.loopexit
                                        //   in Loop: Header=BB121_34 Depth=1
	mov	r3, 0
	sub	r3, r2
.LBB121_68:                             // %.loopexit97
                                        //   in Loop: Header=BB121_34 Depth=1
	mov	r1, x1
	add	r1, x3
	mov	r2, 100
	jl	rax, r2, .LBB121_70
	jmp	.LBB121_69
.LBB121_69:                             // %memcpy.exit50
                                        //   in Loop: Header=BB121_34 Depth=1
	mov	r2, rax
	div	r2, 4
	rem	r2, 16384
	mul	r2, 4
	div	r2, 4
	mul	r2, 5243
	div	r2, 131072
	mov	r7, r2
	mul	r7, -100
	add	r7, rax
	rem	r7, 65536
	mov	r4, r1
	add	r4, r0
	sub	r4, r3
	mul	r7, 2
	mov	r6, r4
	add	r7, x5
add	r6, -2
	mov	r5, r7
add	r5, 1
	mov	t0, r7
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r7
	rem	t1, 4
	div	t1, 2
	div	r7, 4
	mov	r7, [r7]
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	div	r7, t1
	rem	r7, 256
add	r4, -1
	mov	t0, r6
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r6
	rem	t1, 4
	div	t1, 2
	div	r6, 4
	mov	t2, [r6]
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	rem	r7, 256
	mov	t0, t2
	div	t0, t1
	rem	t0, 256
	sub	r7, t0
	mul	r7, t1
	add	r7, t2
	mov	[r6], r7
	mov	r6, r5
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r5
	rem	r7, 4
	div	r7, 2
	div	r5, 4
	mov	r5, [r5]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	div	r5, r7
	rem	r5, 256
	mov	r6, r4
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r4
	rem	r7, 4
	div	r7, 2
	div	r4, 4
	mov	t0, [r4]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	rem	r5, 256
	mov	r6, t0
	div	r6, r7
	rem	r6, 256
	sub	r5, r6
	mul	r5, r7
	add	r5, t0
	mov	[r4], r5
add	r3, 2
	mov	rax, r2
.LBB121_70:                             //   in Loop: Header=BB121_34 Depth=1
	mov	r2, 10
	jl	rax, r2, .LBB121_72
	jmp	.LBB121_71
.LBB121_71:                             // %memcpy.exit51.loopexit
                                        //   in Loop: Header=BB121_34 Depth=1
	add	r1, r0
	sub	r1, r3
	mul	rax, 2
	mov	r3, r1
	add	rax, x5
add	r3, -2
	mov	r2, rax
add	r2, 1
	mov	r4, rax
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, rax
	rem	r5, 4
	div	r5, 2
	div	rax, 4
	mov	r6, [rax]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	r6, r5
	rem	r6, 256
add	r1, -1
	mov	r4, r3
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r3
	rem	r5, 4
	div	r5, 2
	div	r3, 4
	mov	r7, [r3]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	rem	r6, 256
	mov	r4, r7
	div	r4, r5
	rem	r4, 256
	sub	r6, r4
	mul	r6, r5
	add	r6, r7
	mov	[r3], r6
	mov	r3, r2
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r2
	rem	r4, 4
	div	r4, 2
	div	r2, 4
	mov	r2, [r2]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	div	r2, r4
	rem	r2, 256
	mov	r3, r1
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r1
	rem	r4, 4
	div	r4, 2
	div	r1, 4
	mov	r5, [r1]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	rem	r2, 256
	mov	r3, r5
	div	r3, r4
	rem	r3, 256
	sub	r2, r3
	mul	r2, r4
	add	r2, r5
	mov	[r1], r2
	jmp	.LBB121_73
.LBB121_72:                             //   in Loop: Header=BB121_34 Depth=1
	mov	r2, rax
	div	r2, 16
	rem	r2, 4
	mul	r2, 16
	sub	rax, r2
add	rax, 48
	mov	r2, r1
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r1
	rem	r3, 4
	div	r3, 2
	div	r1, 4
	mov	r4, [r1]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	rem	rax, 256
	mov	r2, r4
	div	r2, r3
	rem	r2, 256
	sub	rax, r2
	mul	rax, r3
	add	rax, r4
	mov	[r1], rax
.LBB121_73:                             // %memcpy.exit51
                                        //   in Loop: Header=BB121_34 Depth=1
	add	x3, r0
.LBB121_74:                             //   in Loop: Header=BB121_34 Depth=1
	mov	x2, 1
	mov	r0, x11
	mov	x11, x8
	jg	r0, x2, .LBB121_34
	jmp	.LBB121_77
.LBB121_75:                             //   in Loop: Header=BB121_38 Depth=2
add	x11, -1
	jg	x11, x10, .LBB121_38
	jmp	.LBB121_76
.LBB121_76:                             // %.loopexit100
	mov	r0, x1
	add	r0, x3
add	x3, 1
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, r0
	rem	r2, 4
	div	r2, 2
	div	r0, 4
	mov	r3, [r0]
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	mov	r1, 48
	mov	r4, r3
	div	r4, r2
	rem	r4, 256
	sub	r1, r4
	mul	r1, r2
	add	r1, r3
	mov	[r0], r1
.LBB121_77:                             // %.loopexit102
	mov	r7, [x14+3]
	jz	r7, .LBB121_79
	jmp	.LBB121_78
.LBB121_78:
	mov	r0, x1
	add	r0, x3
add	x3, 1
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, r0
	rem	r2, 4
	div	r2, 2
	div	r0, 4
	mov	r3, [r0]
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	mov	r1, 46
	mov	r4, r3
	div	r4, r2
	rem	r4, 256
	sub	r1, r4
	mul	r1, r2
	add	r1, r3
	mov	[r0], r1
.LBB121_79:
	mov	r0, -1
	mov	x5, [x14+4]
	jg	x5, r0, .LBB121_168
	jmp	.LBB121_80
.LBB121_80:
	mov	r0, -52
	jl	x5, r0, .LBB121_82
	jmp	.LBB121_81
.LBB121_81:
	mov	r0, r7
	div	r0, 2
	mov	r1, r0
	div	r1, 1073741824
	mul	r1, -2147483648
	sub	r0, r1
	div	r0, 9
	mov	r1, r0
	mul	r1, 2
	mul	r0, 18
	mov	r2, r7
	sub	r2, r0
add	r2, -2147483648
	inline execute store success score x12 vm_regs if score r2 vm_regs matches -2147483639..
	add	x12, r1
	mov	x6, 0
	jmp	.LBB121_100
.LBB121_82:
	mov	r0, -1
	sub	r0, x5
	mul	r0, 78913
	div	r0, 262144
	rem	r0, 16384
add	r0, -15
	rem	r0, 65536
	mul	r0, 58255
	div	r0, 524288
	rem	r0, 8192
	mov	r1, r0
add	r1, -1
add	r0, -2147483648
	mov	r2, r7
	div	r2, 2
	inline execute store success score x2 vm_regs unless score r0 vm_regs matches ..-2147483647
	mov	r0, r2
	div	r0, 1073741824
	mul	r0, -2147483648
	sub	r2, r0
	div	r2, 9
	mul	x2, r1
	mov	r0, r2
	mul	r0, 2
	mul	r2, 18
	mov	r1, r7
	sub	r1, r2
add	r1, -2147483648
	inline execute store success score x12 vm_regs if score r1 vm_regs matches -2147483639..
	add	x12, r0
	jge	x12, x2, .LBB121_98
	jmp	.LBB121_83
.LBB121_83:
	mov	r0, x1
	add	r0, x3
	mov	r2, r0
	rem	r2, 4
	mov	r1, r7
	jz	r2, .LBB121_87
	jmp	.LBB121_84
.LBB121_84:                             // %.preheader81.preheader
	add	x1, x3
add	x1, 1
	mov	r2, r0
	mov	r1, r7
.LBB121_85:                             // %.preheader81
                                        // =>This Inner Loop Header: Depth=1
	jz	r1, .LBB121_97
	jmp	.LBB121_86
.LBB121_86:                             //   in Loop: Header=BB121_85 Depth=1
add	r1, -1
	mov	r0, r2
add	r0, 1
	mov	r3, r2
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r2
	rem	r4, 4
	div	r2, 4
	mov	r5, [r2]
	div	r4, 2
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	mov	r3, r5
	div	r3, r4
	rem	r3, 256
	mov	r6, 48
	sub	r6, r3
	mul	r6, r4
	add	r6, r5
	mov	[r2], r6
	mov	r3, x1
	rem	r3, 4
add	x1, 1
	mov	r2, r0
	jnz	r3, .LBB121_85
	jmp	.LBB121_87
.LBB121_87:                             // %.loopexit7.i52
	mov	r2, r1
add	r2, -2147483648
	mov	r3, -2147483644
	jl	r2, r3, .LBB121_94
	jmp	.LBB121_88
.LBB121_88:
	mov	r3, -2147483632
	jl	r2, r3, .LBB121_90
	jmp	.LBB121_89
.LBB121_89:                             // %.preheader.i54.preheader
	mov	r2, -2147483633
	jmp	.LBB121_92
.LBB121_90:                             // %.preheader440
	mov	r2, -2147483645
	mov	r3, r0
	mov	r4, r1
	jmp	.LBB121_93
.LBB121_91:
	mov	r2, 3
	jg	r1, r2, .LBB121_90
	jmp	.LBB121_94
.LBB121_92:                             // %.preheader.i54
                                        // =>This Inner Loop Header: Depth=1
	mov	r3, r1
	mov	r4, r0
add	r4, 4
	mov	r5, r0
	div	r5, 4
	mov	[r5], 808464432
	mov	r5, r0
add	r5, 8
	div	r4, 4
	mov	[r4], 808464432
	mov	r4, r0
add	r4, 12
	div	r5, 4
	mov	[r5], 808464432
add	r0, 16
	div	r4, 4
	mov	[r4], 808464432
add	r3, 2147483632
add	r1, -16
	jg	r3, r2, .LBB121_92
	jmp	.LBB121_91
.LBB121_93:                             // =>This Inner Loop Header: Depth=1
add	r0, 4
	div	r3, 4
add	r1, -4
	mov	r5, r4
add	r5, 2147483644
	mov	[r3], 808464432
	mov	r3, r0
	mov	r4, r1
	jg	r5, r2, .LBB121_93
	jmp	.LBB121_94
.LBB121_94:                             // %.loopexit5.i53
	jz	r1, .LBB121_97
	jmp	.LBB121_95
.LBB121_95:                             // %.preheader80.preheader
	mov	r2, r0
.LBB121_96:                             // %.preheader80
                                        // =>This Inner Loop Header: Depth=1
add	r1, -1
add	r2, 1
	mov	r3, r0
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r0
	rem	r4, 4
	div	r0, 4
	mov	r5, [r0]
	div	r4, 2
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	mov	r3, r5
	div	r3, r4
	rem	r3, 256
	mov	r6, 48
	sub	r6, r3
	mul	r6, r4
	add	r6, r5
	mov	[r0], r6
	mov	r0, r2
	jnz	r1, .LBB121_96
	jmp	.LBB121_97
.LBB121_97:                             // %memset.exit55
	add	x3, r7
	jmp	.LBB121_183
.LBB121_98:
	mov	x6, 0
	jz	x2, .LBB121_100
	jmp	.LBB121_99
.LBB121_99:
	mov	r0, x1
	add	r0, x3
	mov	x6, x2
	mul	x6, 9
	mov	r1, 48
	mov	r2, x6
	call	memset
	add	x3, x6
	mov	x6, x2
.LBB121_100:
	mov	[x14+7], x3
	mov	r0, 0
	sub	r0, x5
	jge	x6, x12, .LBB121_102
	jmp	.LBB121_101
.LBB121_101:
	mov	r1, x6
	mul	r1, 9
add	r1, 9
	jg	r1, r0, .LBB121_103
	jmp	.LBB121_102
.LBB121_102:
	mov	r2, x12
	mul	r2, 9
	mov	t0, [x14+7]
	mov	r1, [x14+3]
	add	t0, r1
	sub	t0, r2
	sub	r2, r1
add	r2, 9
	mov	[x14], r2
	add	t0, x1
add	t0, -1
	mov	x10, x4
	rem	x10, 65536
	mov	x13, x4
	div	x13, 65536
	rem	x13, 65536
	mov	x3, x0
	rem	x3, 65536
	mov	x2, x0
	div	x2, 65536
	rem	x2, 65536
	mov	x5, -2147483645
	mov	r1, mcasm_static_50602a1580ab8762fe6e0bf21206ef78
	mul	r1, 4
	mov	[x14+1], r1
	mov	[x14+2], r0
	jmp	.LBB121_118
.LBB121_103:                            // %.loopexit90
	mul	x6, -9
	mov	r0, x1
	mov	x3, [x14+7]
	add	r0, x3
	mov	r1, [x14+3]
	add	x6, r1
	mov	r2, r0
	rem	r2, 4
	mov	r1, x6
	jz	r2, .LBB121_107
	jmp	.LBB121_104
.LBB121_104:                            // %.preheader84.preheader
	add	x1, x3
add	x1, 1
	mov	r2, r0
	mov	r1, x6
.LBB121_105:                            // %.preheader84
                                        // =>This Inner Loop Header: Depth=1
	jz	r1, .LBB121_117
	jmp	.LBB121_106
.LBB121_106:                            //   in Loop: Header=BB121_105 Depth=1
add	r1, -1
	mov	r0, r2
add	r0, 1
	mov	r3, r2
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r2
	rem	r4, 4
	div	r2, 4
	mov	r5, [r2]
	div	r4, 2
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	mov	r3, r5
	div	r3, r4
	rem	r3, 256
	mov	r6, 48
	sub	r6, r3
	mul	r6, r4
	add	r6, r5
	mov	[r2], r6
	mov	r3, x1
	rem	r3, 4
add	x1, 1
	mov	r2, r0
	jnz	r3, .LBB121_105
	jmp	.LBB121_107
.LBB121_107:                            // %.loopexit7.i56
	mov	r2, r1
add	r2, -2147483648
	mov	r3, -2147483644
	jl	r2, r3, .LBB121_114
	jmp	.LBB121_108
.LBB121_108:
	mov	r3, -2147483632
	jl	r2, r3, .LBB121_110
	jmp	.LBB121_109
.LBB121_109:                            // %.preheader.i58.preheader
	mov	r2, -2147483633
	jmp	.LBB121_112
.LBB121_110:                            // %.preheader450
	mov	r2, -2147483645
	mov	r3, r0
	mov	r4, r1
	jmp	.LBB121_113
.LBB121_111:
	mov	r2, 3
	jg	r1, r2, .LBB121_110
	jmp	.LBB121_114
.LBB121_112:                            // %.preheader.i58
                                        // =>This Inner Loop Header: Depth=1
	mov	r3, r1
	mov	r4, r0
add	r4, 4
	mov	r5, r0
	div	r5, 4
	mov	[r5], 808464432
	mov	r5, r0
add	r5, 8
	div	r4, 4
	mov	[r4], 808464432
	mov	r4, r0
add	r4, 12
	div	r5, 4
	mov	[r5], 808464432
add	r0, 16
	div	r4, 4
	mov	[r4], 808464432
add	r3, 2147483632
add	r1, -16
	jg	r3, r2, .LBB121_112
	jmp	.LBB121_111
.LBB121_113:                            // =>This Inner Loop Header: Depth=1
add	r0, 4
	div	r3, 4
add	r1, -4
	mov	r5, r4
add	r5, 2147483644
	mov	[r3], 808464432
	mov	r3, r0
	mov	r4, r1
	jg	r5, r2, .LBB121_113
	jmp	.LBB121_114
.LBB121_114:                            // %.loopexit5.i57
	jz	r1, .LBB121_117
	jmp	.LBB121_115
.LBB121_115:                            // %.preheader83.preheader
	mov	r2, r0
.LBB121_116:                            // %.preheader83
                                        // =>This Inner Loop Header: Depth=1
add	r1, -1
add	r2, 1
	mov	r3, r0
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r0
	rem	r4, 4
	div	r0, 4
	mov	r5, [r0]
	div	r4, 2
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	mov	r3, r5
	div	r3, r4
	rem	r3, 256
	mov	r6, 48
	sub	r6, r3
	mul	r6, r4
	add	r6, r5
	mov	[r0], r6
	mov	r0, r2
	jnz	r1, .LBB121_116
	jmp	.LBB121_117
.LBB121_117:                            // %memset.exit59
	add	x3, x6
	jmp	.LBB121_183
.LBB121_118:                            // =>This Loop Header: Depth=1
                                        //     Child Loop BB121_127 Depth 2
                                        //     Child Loop BB121_130 Depth 2
	mov	[x14+5], t0
	mov	[x14+6], x6
add	x6, 1
	mov	r2, x14
	mul	r2, 4
add	r2, 32
	mov	r1, x6
	call	ryu_fill_pow10_split_2_exp
	mov	r2, [x14+8]
	mov	r0, r2
	div	r0, 65536
	rem	r0, 65536
	mov	r1, r0
	mov	r5, r2
	rem	r5, 65536
	mul	r1, x10
	mov	r3, r5
	mul	r3, x10
	div	r3, 65536
	rem	r3, 65536
	add	r3, r1
	mov	r4, [x14+9]
	mov	r1, r3
	div	r1, 65536
	rem	r1, 65536
	rem	r3, 65536
	mov	r6, r5
	mul	r6, x13
	add	r6, r3
	div	r6, 65536
	rem	r6, 65536
	add	r6, r1
	mov	r3, r0
	mul	r3, x13
	mov	r1, r0
	mul	r1, x3
	mov	r7, r5
	mul	r7, x3
	div	r7, 65536
	rem	r7, 65536
	add	r7, r1
	add	r3, r6
	mov	r1, r7
	div	r1, 65536
	rem	r1, 65536
	rem	r7, 65536
	mul	r5, x2
	add	r5, r7
	div	r5, 65536
	rem	r5, 65536
	add	r5, r1
	mul	r0, x2
	add	r0, r5
	mov	r7, r4
	mul	r7, x0
	mul	r2, x4
add	r2, -2147483648
	add	r0, r7
	mov	r5, r2
	add	r5, r0
	mov	r1, r4
	div	r1, 65536
	rem	r1, 65536
	inline execute store success score r5 vm_regs if score r5 vm_regs < r2 vm_regs
	mov	r2, r1
	mov	r6, r4
	rem	r6, 65536
	mul	r2, x3
	mov	t0, r6
	mul	t0, x3
	div	t0, 65536
	rem	t0, 65536
	add	t0, r2
	add	r5, r3
	mov	r2, t0
	div	r2, 65536
	rem	r2, 65536
	rem	t0, 65536
	mov	r3, r6
	mul	r3, x2
	add	r3, t0
	div	r3, 65536
	rem	r3, 65536
	add	r3, r2
	mov	r2, r1
	mul	r2, x2
	add	r2, r3
add	r0, -2147483648
add	r7, -2147483648
	inline execute store success score r0 vm_regs if score r0 vm_regs < r7 vm_regs
	add	r0, r2
	mul	r4, x4
	add	r5, r0
	mov	r2, r4
	add	r2, r5
add	r4, -2147483648
	mov	r3, r2
add	r3, -2147483648
	inline execute store success score r4 vm_regs if score r3 vm_regs < r4 vm_regs
add	r5, -2147483648
add	r0, -2147483648
	mov	r7, r1
	mul	r7, x10
	mov	t0, r6
	mul	t0, x10
	div	t0, 65536
	rem	t0, 65536
	add	t0, r7
	inline execute store success score r0 vm_regs if score r5 vm_regs < r0 vm_regs
	mov	r7, t0
	div	r7, 65536
	rem	r7, 65536
	rem	t0, 65536
	mul	r6, x13
	add	r6, t0
	div	r6, 65536
	rem	r6, 65536
	mov	r5, [x14+10]
	add	r6, r7
	mul	r1, x13
	add	r1, r6
	add	r1, r0
	mov	r6, r5
	div	r6, 65536
	rem	r6, 65536
	add	r1, r4
	mov	r0, r6
	mov	t0, r5
	rem	t0, 65536
	mul	r0, x3
	mov	r4, t0
	mul	r4, x3
	div	r4, 65536
	rem	r4, 65536
	add	r4, r0
	mov	x11, [x14+11]
	mov	r0, r4
	div	r0, 65536
	rem	r0, 65536
	rem	r4, 65536
	mov	r7, t0
	mul	r7, x2
	add	r7, r4
	div	r7, 65536
	rem	r7, 65536
	add	r7, r0
	mov	r4, r6
	mul	r4, x2
	add	r4, r7
	mov	r7, r5
	mov	r0, r6
	mul	r0, x10
	mov	t1, t0
	mul	t1, x10
	div	t1, 65536
	rem	t1, 65536
	add	t1, r0
	mul	r7, x0
	mov	r0, t1
	div	r0, 65536
	rem	r0, 65536
	rem	t1, 65536
	mul	t0, x13
	add	t0, t1
	div	t0, 65536
	rem	t0, 65536
	add	t0, r0
	mul	r6, x13
	mov	r0, x11
	div	r0, 65536
	rem	r0, 65536
	add	r6, t0
	mov	t1, r0
	mov	t0, x11
	rem	t0, 65536
	mul	t1, x3
	mov	t2, t0
	mul	t2, x3
	div	t2, 65536
	rem	t2, 65536
	add	t2, t1
	mul	r5, x4
	mov	t1, t2
	div	t1, 65536
	rem	t1, 65536
	rem	t2, 65536
	mov	t3, t0
	mul	t3, x2
	add	t3, t2
	div	t3, 65536
	rem	t3, 65536
	add	t3, t1
	mov	t1, r0
	mul	t1, x2
	add	t1, t3
	mov	t2, x11
	mov	t3, r0
	mul	t3, x10
	mov	t4, t0
	mul	t4, x10
	div	t4, 65536
	rem	t4, 65536
	add	t4, t3
	mul	t2, x0
	mov	t3, t4
	div	t3, 65536
	rem	t3, 65536
	rem	t4, 65536
	mul	t0, x13
	add	t0, t4
	div	t0, 65536
	rem	t0, 65536
	add	t0, t3
	mul	r0, x13
	add	r0, t0
	mul	x11, x4
	add	t2, r4
add	r4, -2147483648
	mov	t0, t2
add	t0, -2147483648
	inline execute store success score r4 vm_regs if score t0 vm_regs < r4 vm_regs
	add	r4, t1
	add	t2, r5
add	r7, -2147483648
	add	r2, r7
	inline execute store success score r7 vm_regs if score r2 vm_regs < r7 vm_regs
	add	r7, r1
	add	r7, t2
add	t2, -2147483648
	inline execute store success score r5 vm_regs if score t2 vm_regs < t0 vm_regs
	add	r5, r6
	inline execute store success score t0 vm_regs if score r7 vm_regs = r1 vm_regs
add	r1, -2147483648
add	r7, -2147483648
	mov	r6, [x14+12]
	inline execute store success score r7 vm_regs if score r7 vm_regs < r1 vm_regs
	inline execute store success score r1 vm_regs if score r2 vm_regs < r3 vm_regs
	sub	r1, r7
	mul	r1, t0
	mov	r2, r6
	div	r2, 65536
	rem	r2, 65536
	add	r1, r7
	mov	r3, r2
	mov	t2, r6
	rem	t2, 65536
	mul	r3, x3
	mov	r7, t2
	mul	r7, x3
	div	r7, 65536
	rem	r7, 65536
	add	r7, r3
	mov	r3, [x14+13]
	mov	t0, r7
	div	t0, 65536
	rem	t0, 65536
	rem	r7, 65536
	mov	t3, t2
	mul	t3, x2
	add	t3, r7
	div	t3, 65536
	rem	t3, 65536
	add	t3, t0
	mov	t1, r2
	mul	t1, x2
	add	t1, t3
	mov	t0, r6
	mov	r7, r2
	mul	r7, x10
	mov	t3, t2
	mul	t3, x10
	div	t3, 65536
	rem	t3, 65536
	add	t3, r7
	mul	t0, x0
	mov	r7, t3
	div	r7, 65536
	rem	r7, 65536
	rem	t3, 65536
	mul	t2, x13
	add	t2, t3
	div	t2, 65536
	rem	t2, 65536
	add	t2, r7
	mul	r2, x13
	mov	r7, r3
	div	r7, 65536
	rem	r7, 65536
	add	r2, t2
	mov	t2, r7
	mov	t3, r3
	rem	t3, 65536
	mul	t2, x3
	mov	t4, t3
	mul	t4, x3
	div	t4, 65536
	rem	t4, 65536
	add	t4, t2
	mul	r6, x4
	mov	t2, t4
	div	t2, 65536
	rem	t2, 65536
	rem	t4, 65536
	mov	t5, t3
	mul	t5, x2
	add	t5, t4
	div	t5, 65536
	rem	t5, 65536
	add	t5, t2
	mov	t4, r7
	mul	t4, x2
	add	t4, t5
	mov	t2, r3
	mov	t5, r7
	mul	t5, x10
	mov	t6, t3
	mul	t6, x10
	div	t6, 65536
	rem	t6, 65536
	add	t6, t5
	mul	t2, x0
	mov	t5, t6
	div	t5, 65536
	rem	t5, 65536
	rem	t6, 65536
	mul	t3, x13
	add	t3, t6
	div	t3, 65536
	rem	t3, 65536
	add	t3, t5
	mul	r7, x13
	add	r7, t3
	mul	r3, x4
	add	t2, t1
add	t1, -2147483648
	mov	t3, t2
add	t3, -2147483648
	inline execute store success score x7 vm_regs if score t3 vm_regs < t1 vm_regs
	add	x7, t4
	add	t2, r6
	add	x11, t0
add	t0, -2147483648
	mov	r6, x11
add	r6, -2147483648
	inline execute store success score t0 vm_regs if score r6 vm_regs < t0 vm_regs
	add	x11, r4
	add	t0, r0
	mov	r0, x11
add	r0, -2147483648
	inline execute store success score r4 vm_regs if score r0 vm_regs < r6 vm_regs
	add	x11, r5
	add	r4, t0
	mov	r5, x11
add	r5, -2147483648
	inline execute store success score x8 vm_regs if score r5 vm_regs < r0 vm_regs
	add	x8, r4
	add	x8, t2
add	t2, -2147483648
	inline execute store success score r0 vm_regs if score t2 vm_regs < t3 vm_regs
	add	r0, r2
	mov	r2, x7
	add	x7, r3
add	r2, -2147483648
	mov	r3, x7
add	r3, -2147483648
	inline execute store success score r2 vm_regs if score r3 vm_regs < r2 vm_regs
	add	x7, r0
	add	r2, r7
	mov	r0, x7
add	r0, -2147483648
	inline execute store success score r3 vm_regs if score r0 vm_regs < r3 vm_regs
	add	x7, r1
	add	r3, r2
	mov	r1, x7
add	r1, -2147483648
	inline execute store success score r1 vm_regs if score r1 vm_regs < r0 vm_regs
	add	r1, r3
	mov	x9, x7
	div	x9, 512
	mov	r2, 0
	mov	r3, 1000000000
	mul	x9, 512
	mov	r0, x7
	call	__umoddi3
	mov	r1, t0
	rem	r1, 1073741824
	mov	r2, 1000000000
	mov	r3, 0
	mov	r0, x9
	call	__udivdi3
	mul	rax, -1000000000
	add	x7, rax
	mov	x9, x11
	div	x9, 512
	mov	r2, 1000000000
	mov	r3, 0
	mul	x9, 512
	mov	r0, x8
	mov	r1, x7
	call	__udivdi3
	mul	rax, -1000000000
	add	x8, rax
	mov	r2, 1000000000
	mov	r3, 0
	mov	r0, x9
	mov	r1, x8
	call	__udivdi3
	mul	rax, -1000000000
	add	rax, x11
	mov	r0, [x14+6]
	je	r0, x12, .LBB121_131
	jmp	.LBB121_119
.LBB121_119:                            //   in Loop: Header=BB121_118 Depth=1
	mov	r0, x1
	mov	r1, [x14+7]
	add	r0, r1
	mov	r1, r0
	rem	r1, 4
	jz	rax, .LBB121_121
	jmp	.LBB121_120
.LBB121_120:                            // %memcpy.exit60
                                        //   in Loop: Header=BB121_118 Depth=1
	mov	r2, rax
	div	r2, 2
	mov	r3, r2
	div	r3, 1073741824
	mul	r3, -2147483648
	sub	r2, r3
	mov	r3, r2
	div	r3, 10000
	mov	r4, r3
	mul	r4, 2
	mul	r3, 20000
	mov	r5, rax
	sub	r5, r3
add	r5, -2147483648
	inline execute store success score r3 vm_regs if score r5 vm_regs matches -2147473648..
	add	r3, r4
	mov	r5, r3
	mul	r5, -10000
	add	r5, rax
	mov	r4, r5
	div	r4, 2
	mov	r6, r4
	div	r6, 1073741824
	mul	r6, -2147483648
	sub	r4, r6
	div	r4, 100
	mov	r6, r4
	mul	r6, 2
	mul	r4, 200
	mov	r7, r5
	sub	r7, r4
add	r7, -2147483648
	inline execute store success score r4 vm_regs if score r7 vm_regs matches -2147483548..
	add	r4, r6
	mov	r7, r0
	mov	t0, r4
	mul	t0, -100
	add	t0, r5
	mul	t0, 2
	mov	t4, [x14+1]
	add	t0, t4
add	r7, 7
	mov	r6, t0
add	r6, 1
	mov	r5, t0
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	t1, t0
	rem	t1, 4
	div	t1, 2
	div	t0, 4
	mov	t0, [t0]
	mul	t1, 65535
add	t1, 1
	mul	t1, r5
	div	t0, t1
	rem	t0, 256
	mov	r5, r0
add	r5, 8
	rem	t0, 256
	mov	t1, r7
	rem	t1, 2
	mul	t1, 255
add	t1, 1
	mov	t2, r7
	rem	t2, 4
	div	r7, 4
	mov	t3, [r7]
	div	t2, 2
	mul	t2, 65535
add	t2, 1
	mul	t2, t1
	mov	t1, t3
	div	t1, t2
	rem	t1, 256
	sub	t0, t1
	mul	t0, t2
	add	t0, t3
	mov	[r7], t0
	mov	r7, r6
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r6
	rem	t0, 4
	div	t0, 2
	div	r6, 4
	mov	r6, [r6]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	div	r6, t0
	rem	r6, 256
	rem	r6, 256
	mov	r7, r5
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r5
	rem	t0, 4
	div	r5, 4
	mov	t1, [r5]
	div	t0, 2
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	mov	r7, t1
	div	r7, t0
	rem	r7, 256
	sub	r6, r7
	mul	r6, t0
	add	r6, t1
	mov	[r5], r6
	mov	r6, r0
	mul	r4, 2
	add	r4, t4
add	r6, 5
	mov	r5, r4
add	r5, 1
	mov	r7, r4
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r4
	rem	t0, 4
	div	t0, 2
	div	r4, 4
	mov	t1, [r4]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	div	t1, t0
	rem	t1, 256
	mov	r4, r0
add	r4, 6
	rem	t1, 256
	mov	r7, r6
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r6
	rem	t0, 4
	div	r6, 4
	mov	t2, [r6]
	div	t0, 2
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	mov	r7, t2
	div	r7, t0
	rem	r7, 256
	sub	t1, r7
	mul	t1, t0
	add	t1, t2
	mov	[r6], t1
	mov	r6, r5
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r5
	rem	r7, 4
	div	r7, 2
	div	r5, 4
	mov	r5, [r5]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	div	r5, r7
	rem	r5, 256
	rem	r5, 256
	mov	r6, r4
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r4
	rem	r7, 4
	div	r4, 4
	mov	t0, [r4]
	div	r7, 2
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	mov	r6, t0
	div	r2, 100000000
	div	r6, r7
	mov	t1, r2
	mul	t1, 2
	mul	r2, 200000000
	sub	rax, r2
add	rax, -2147483648
	inline execute store success score r2 vm_regs if score rax vm_regs matches -2047483648..
	add	r2, t1
	rem	r6, 256
	mov	t1, r2
	mul	t1, -10000
	add	t1, r3
	sub	r5, r6
	mov	r3, t1
	div	r3, 2
	mul	r5, r7
	mov	r6, r3
	div	r6, 1073741824
	mul	r6, -2147483648
	sub	r3, r6
	div	r3, 100
	add	r5, t0
	mov	r6, r3
	mul	r6, 2
	mul	r3, 200
	mov	r7, t1
	sub	r7, r3
add	r7, -2147483648
	inline execute store success score r3 vm_regs if score r7 vm_regs matches -2147483548..
	add	r3, r6
	mov	[r4], r5
	mov	r4, r3
	mul	r4, -100
	add	r4, t1
	mul	r4, 2
	mov	r6, r0
	add	r4, t4
add	r6, 3
	mov	r5, r4
add	r5, 1
	mov	r7, r4
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r4
	rem	t0, 4
	div	t0, 2
	div	r4, 4
	mov	t1, [r4]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	div	t1, t0
	rem	t1, 256
	mov	r4, r0
add	r4, 4
	rem	t1, 256
	mov	r7, r6
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r6
	rem	t0, 4
	div	r6, 4
	mov	t2, [r6]
	div	t0, 2
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	mov	r7, t2
	div	r7, t0
	rem	r7, 256
	sub	t1, r7
	mul	t1, t0
	add	t1, t2
	mov	[r6], t1
	mov	r6, r5
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r5
	rem	r7, 4
	div	r7, 2
	div	r5, 4
	mov	r5, [r5]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	div	r5, r7
	rem	r5, 256
	rem	r5, 256
	mov	r6, r4
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r4
	rem	r7, 4
	div	r4, 4
	mov	t0, [r4]
	div	r7, 2
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	mov	r6, t0
	div	r6, r7
	rem	r6, 256
	sub	r5, r6
	mul	r5, r7
	add	r5, t0
	mov	[r4], r5
	mul	r3, 2
	add	r3, t4
	mov	r5, r0
add	r5, 1
	mov	r4, r3
add	r4, 1
	mov	r6, r3
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r3
	rem	r7, 4
	div	r7, 2
	div	r3, 4
	mov	r3, [r3]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	div	r3, r7
	rem	r3, 256
	rem	r3, 256
	mov	r6, r5
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r5
	rem	r7, 4
	div	r5, 4
	mov	t0, [r5]
	div	r7, 2
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	mov	r6, t0
	div	r6, r7
	rem	r6, 256
	sub	r3, r6
	mul	r3, r7
	add	r3, t0
	mov	[r5], r3
	mov	r3, r0
add	r3, 2
	mov	r5, r4
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r4
	rem	r6, 4
	div	r6, 2
	div	r4, 4
	mov	r4, [r4]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r4, r6
	rem	r4, 256
	rem	r4, 256
	mov	r5, r3
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r3
	rem	r6, 4
	div	r3, 4
	mov	r7, [r3]
	div	r6, 2
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	mov	r5, r7
	div	r5, r6
	rem	r5, 256
	sub	r4, r5
	mul	r4, r6
	add	r4, r7
	mov	[r3], r4
add	r2, 48
	rem	r2, 256
	mov	r3, r0
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	div	r0, 4
	mov	r4, [r0]
	div	r1, 2
	mul	r1, 65535
add	r1, 1
	mul	r1, r3
	mov	r3, r4
	div	r3, r1
	rem	r3, 256
	sub	r2, r3
	mul	r2, r1
	add	r2, r4
	mov	[r0], r2
	mov	t0, [x14+5]
	jmp	.LBB121_149
.LBB121_121:                            //   in Loop: Header=BB121_118 Depth=1
	mov	r3, 9
	mov	r2, r0
	jz	r1, .LBB121_126
	jmp	.LBB121_122
.LBB121_122:                            // %.preheader88.preheader
                                        //   in Loop: Header=BB121_118 Depth=1
	mov	r2, r0
add	r2, 1
	mov	r3, r0
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r0
	div	r4, 4
	mov	r5, [r4]
	div	r1, 2
	mul	r1, 65535
add	r1, 1
	mul	r1, r3
	mov	r3, r5
	div	r3, r1
	rem	r3, 256
	mov	r6, 48
	sub	r6, r3
	mul	r6, r1
	add	r6, r5
	mov	[r4], r6
	mov	r1, r2
	rem	r1, 4
	mov	r3, 8
	jz	r1, .LBB121_126
	jmp	.LBB121_123
.LBB121_123:                            // %.preheader88.1
                                        //   in Loop: Header=BB121_118 Depth=1
	mov	r2, r0
	mov	r1, r0
add	r1, 1
add	r2, 2
	mov	r3, r1
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r1
	rem	r4, 4
	div	r1, 4
	mov	r5, [r1]
	div	r4, 2
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	mov	r3, r5
	div	r3, r4
	rem	r3, 256
	mov	r6, 48
	sub	r6, r3
	mul	r6, r4
	add	r6, r5
	mov	[r1], r6
	mov	r1, r2
	rem	r1, 4
	mov	r3, 7
	jz	r1, .LBB121_126
	jmp	.LBB121_124
.LBB121_124:                            // %.preheader88.2
                                        //   in Loop: Header=BB121_118 Depth=1
	mov	r2, r0
	mov	r1, r0
add	r1, 2
add	r2, 3
	mov	r3, r1
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r1
	rem	r4, 4
	div	r1, 4
	mov	r5, [r1]
	div	r4, 2
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	mov	r3, r5
	div	r3, r4
	rem	r3, 256
	mov	r6, 48
	sub	r6, r3
	mul	r6, r4
	add	r6, r5
	mov	[r1], r6
	mov	r1, r2
	rem	r1, 4
	mov	r3, 6
	jz	r1, .LBB121_126
	jmp	.LBB121_125
.LBB121_125:                            // %.preheader88.3
                                        //   in Loop: Header=BB121_118 Depth=1
	mov	r2, r0
add	r0, 3
add	r2, 4
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r3, r0
	rem	r3, 4
	div	r0, 4
	mov	r4, [r0]
	div	r3, 2
	mul	r3, 65535
add	r3, 1
	mul	r3, r1
	mov	r1, r4
	div	r1, r3
	rem	r1, 256
	mov	r5, 48
	sub	r5, r1
	mul	r5, r3
	add	r5, r4
	mov	[r0], r5
	mov	r3, 5
.LBB121_126:                            // %.thread73.preheader
                                        //   in Loop: Header=BB121_118 Depth=1
	mov	t0, [x14+5]
.LBB121_127:                            // %.thread73
                                        //   Parent Loop BB121_118 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r0, r3
	mov	r1, r2
add	r2, 4
	div	r1, 4
	mov	[r1], 808464432
add	r0, 2147483644
add	r3, -4
	jg	r0, x5, .LBB121_127
	jmp	.LBB121_128
.LBB121_128:                            // %.loopexit5.i65
                                        //   in Loop: Header=BB121_118 Depth=1
	jz	r3, .LBB121_149
	jmp	.LBB121_129
.LBB121_129:                            // %.preheader87.preheader
                                        //   in Loop: Header=BB121_118 Depth=1
	mov	r0, 0
.LBB121_130:                            // %.preheader87
                                        //   Parent Loop BB121_118 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r1, r2
	add	r1, r0
	mov	r4, r1
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r1
	rem	r5, 4
	div	r1, 4
	mov	r6, [r1]
	div	r5, 2
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	mov	r4, r6
	div	r4, r5
	rem	r4, 256
	mov	r7, 48
	sub	r7, r4
	mul	r7, r5
	add	r7, r6
add	r0, 1
	mov	[r1], r7
	je	r3, r0, .LBB121_149
	jmp	.LBB121_130
.LBB121_131:
	mul	x12, -9
	mov	r5, [x14+3]
	add	x12, r5
	mov	r1, 9
	mov	r0, 0
	mov	x3, [x14+7]
	mov	x2, [x14+5]
	je	x12, r1, .LBB121_135
	jmp	.LBB121_132
.LBB121_132:
	mov	r0, [x14]
	mov	r1, r0
add	r1, -1
add	r0, -2147483648
	inline execute store success score r0 vm_regs unless score r0 vm_regs matches ..-2147483647
	mul	r0, r1
add	r0, 1
	jmp	.LBB121_134
.LBB121_133:
	mov	r0, rax
	mul	r0, -10
	add	r0, r1
	mov	r1, 5
	je	r0, r1, .LBB121_136
	jmp	.LBB121_135
.LBB121_134:                            // =>This Inner Loop Header: Depth=1
	mov	r1, rax
	mov	r2, r1
	div	r2, 2
	mov	r3, r2
	div	r3, 1073741824
	mul	r3, -2147483648
	sub	r2, r3
	div	r2, 10
	mov	r3, r2
	mul	r3, 2
	mul	r2, 20
	mov	r4, r1
	sub	r4, r2
add	r4, -2147483648
	inline execute store success score rax vm_regs if score r4 vm_regs matches -2147483638..
add	r0, -1
	add	rax, r3
	jz	r0, .LBB121_133
	jmp	.LBB121_134
.LBB121_135:
	inline execute store success score r0 vm_regs unless score r0 vm_regs matches ..5
	jmp	.LBB121_142
.LBB121_136:
	mov	r0, [x14+4]
	add	r5, r0
	mov	r1, -1
	sub	r1, r5
	mov	r2, 1
	mov	r0, 2
	jl	r1, r2, .LBB121_142
	jmp	.LBB121_137
.LBB121_137:
	mov	r2, 59
	mov	r0, 1
	jg	r1, r2, .LBB121_142
	jmp	.LBB121_138
.LBB121_138:
	mov	r2, rax
	inline execute store success score r0 vm_regs unless score x0 vm_regs matches 0
	inline execute store success score r3 vm_regs unless score x4 vm_regs matches 0
	add	r3, r0
	jnz	r3, .LBB121_140
	jmp	.LBB121_139
.LBB121_139:
	call	abort
.LBB121_140:
	mov	r0, r1
	rem	r0, 2
	mov	r3, 2
	sub	r3, r0
	mov	r4, r1
	div	r4, 4
	rem	r4, 2
	mul	r4, 15
add	r4, 1
	mov	r5, r1
	div	r5, 2
	rem	r5, 2
	mul	r5, 3
add	r5, 1
	mul	r5, r4
	mov	r4, r1
	div	r4, 8
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mul	r4, r5
	mov	r5, r1
	div	r5, 16
	rem	r5, 2
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	mov	r4, 1073741824
	div	r4, r5
	mov	r6, 2147483647
	div	r6, r4
	div	r6, r3
add	r0, 1
	mul	r0, r5
	sub	r6, r0
	mov	r3, 0
	sub	r3, r0
	sub	r3, r6
	div	r1, 32
	mul	r3, r1
	add	r3, r6
	mul	r1, r0
	mov	r4, -1
	sub	r4, r3
	sub	r0, r1
add	r0, -1
	mov	t4, x4
	mov	t5, r4
	call	__mcasm_and_255
	mov	r1, rax
	mov	t4, x0
	mov	t5, r0
	call	__mcasm_and_255
	mov	r0, rax
	inline execute store success score r1 vm_regs unless score r1 vm_regs matches 0
	inline execute store success score r3 vm_regs unless score r0 vm_regs matches 0
	add	r3, r1
	mov	r0, 2
	mov	rax, r2
	jz	r3, .LBB121_142
	jmp	.LBB121_141
.LBB121_141:
	mov	r0, 1
.LBB121_142:
	jz	x12, .LBB121_151
	jmp	.LBB121_143
.LBB121_143:
	mov	r2, x12
add	r2, -1
	mov	r1, 0
	jz	r2, .LBB121_146
	jmp	.LBB121_144
.LBB121_144:
	mov	r4, 0
	mov	r3, mcasm_static_50602a1580ab8762fe6e0bf21206ef78
	mul	r3, 4
add	r2, -2147483648
	mov	r5, rax
.LBB121_145:                            // %memcpy.exit68
                                        // =>This Inner Loop Header: Depth=1
	mov	r6, r5
	div	r6, 2
	mov	r7, r6
	div	r7, 1073741824
	mul	r7, -2147483648
	sub	r6, r7
	div	r6, 100
	mov	r7, r6
	mul	r7, 2
	mul	r6, 200
	mov	t0, r5
	sub	t0, r6
add	t0, -2147483648
	inline execute store success score rax vm_regs if score t0 vm_regs matches -2147483548..
	add	rax, r7
	mov	r7, rax
	mul	r7, -100
	add	r7, r5
	mul	r7, 2
	mov	r6, x2
	add	r7, r3
add	r6, -1
	mov	r5, r7
add	r5, 1
	mov	t0, r7
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r7
	rem	t1, 4
	div	t1, 2
	div	r7, 4
	mov	r7, [r7]
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	div	r7, t1
	rem	r7, 256
	rem	r7, 256
	mov	t0, r6
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r6
	rem	t1, 4
	div	r6, 4
	mov	t2, [r6]
	div	t1, 2
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	mov	t0, t2
	div	t0, t1
	rem	t0, 256
	sub	r7, t0
	mul	r7, t1
	add	r7, t2
	mov	[r6], r7
	mov	r6, r5
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r5
	rem	r7, 4
	div	r7, 2
	div	r5, 4
	mov	r5, [r5]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	div	r5, r7
	rem	r5, 256
	rem	r5, 256
	mov	r6, x2
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, x2
	rem	r7, 4
	mov	t0, x2
	div	t0, 4
	mov	t1, [t0]
	div	r7, 2
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	mov	r6, t1
	div	r6, r7
	rem	r6, 256
	sub	r5, r6
	mul	r5, r7
	add	r5, t1
	mov	[t0], r5
add	r1, 2
	mov	r6, r4
add	r6, -2147483646
add	x2, -2
	mov	r5, rax
	mov	r4, r1
	jl	r6, r2, .LBB121_145
	jmp	.LBB121_146
.LBB121_146:                            // %.loopexit
	mov	r2, x12
add	r2, -2147483648
	mov	r3, r1
add	r3, -2147483648
	jge	r3, r2, .LBB121_148
	jmp	.LBB121_147
.LBB121_147:
	mov	r3, rax
	div	r3, 2
	mov	r2, x1
	mov	r4, r3
	div	r4, 1073741824
	mul	r4, -2147483648
	sub	r3, r4
	div	r3, 10
	mul	r3, 20
	sub	rax, r3
	add	r2, x3
	mov	r3, rax
add	r3, -2147483648
	inline execute store success score r3 vm_regs if score r3 vm_regs matches -2147483638..
	mul	r3, 10
	sub	rax, r3
	add	r2, x12
	sub	r2, r1
add	r2, -1
add	rax, 48
	mov	r1, r2
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r3, r2
	rem	r3, 4
	div	r3, 2
	div	r2, 4
	mov	r4, [r2]
	mul	r3, 65535
add	r3, 1
	mul	r3, r1
	rem	rax, 256
	mov	r1, r4
	div	r1, r3
	rem	r1, 256
	sub	rax, r1
	mul	rax, r3
	add	rax, r4
	mov	[r2], rax
.LBB121_148:
	add	x3, x12
	jmp	.LBB121_151
.LBB121_149:                            // %memset.exit67
                                        //   in Loop: Header=BB121_118 Depth=1
	mov	r0, [x14+7]
add	r0, 9
	mov	[x14+7], r0
add	t0, 9
	mov	r0, [x14+2]
	jge	x6, x12, .LBB121_118
	jmp	.LBB121_150
.LBB121_150:                            // %memset.exit67
                                        //   in Loop: Header=BB121_118 Depth=1
	mov	r1, x6
	mul	r1, 9
add	r1, 9
	jg	r1, r0, .LBB121_103
	jmp	.LBB121_118
.LBB121_151:
	jz	r0, .LBB121_183
	jmp	.LBB121_152
.LBB121_152:
	jz	x3, .LBB121_154
	jmp	.LBB121_153
.LBB121_153:                            // %.preheader86.preheader
	mov	r2, x1
add	r2, -1
	mov	r1, 0
	mov	r3, 46
	mov	r5, 57
	mov	t0, x3
	mov	r6, t0
	jmp	.LBB121_155
.LBB121_154:
	mov	r0, x1
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r1, x1
	rem	r1, 4
	div	r1, 2
	mov	r2, x1
	div	r2, 4
	mov	r3, [r2]
	mul	r1, 65535
add	r1, 1
	mul	r1, r0
	mov	r0, 49
	mov	r4, r3
	div	r4, r1
	rem	r4, 256
	sub	r0, r4
	mul	r0, r1
	add	r0, r3
	mov	[r2], r0
	jmp	.LBB121_162
.LBB121_155:                            // %.preheader86
                                        // =>This Inner Loop Header: Depth=1
	mov	r4, r2
	add	r4, t0
	mov	t2, r4
	rem	t2, 2
	mul	t2, 255
add	t2, 1
	mov	r7, r4
	rem	r7, 4
	div	r7, 2
	div	r4, 4
	mov	t1, [r4]
	mul	r7, 65535
add	r7, 1
	mul	r7, t2
	div	t1, r7
	rem	t1, 256
add	r6, -1
	je	t1, r3, .LBB121_158
	jmp	.LBB121_156
.LBB121_156:                            // %.preheader86
                                        //   in Loop: Header=BB121_155 Depth=1
	je	t1, r5, .LBB121_163
	jmp	.LBB121_157
.LBB121_157:                            // %.preheader86
	mov	r2, 45
	je	t1, r2, .LBB121_159
	jmp	.LBB121_164
.LBB121_158:                            // %.preheader86._crit_edge27
                                        //   in Loop: Header=BB121_155 Depth=1
	mov	r1, r6
	jmp	.LBB121_167
.LBB121_159:                            // %.preheader86._crit_edge
	mov	r4, t0
.LBB121_160:
	add	r4, x1
	mov	r0, r4
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r2, r4
	rem	r2, 4
	div	r2, 2
	div	r4, 4
	mov	r3, [r4]
	mul	r2, 65535
add	r2, 1
	mul	r2, r0
	mov	r0, 49
	mov	r5, r3
	div	r5, r2
	rem	r5, 256
	sub	r0, r5
	mul	r0, r2
	add	r0, r3
	mov	r2, 1
	mov	[r4], r0
	jl	r1, r2, .LBB121_162
	jmp	.LBB121_161
.LBB121_161:
	add	r1, x1
	mov	r0, r1
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r2, r1
	rem	r2, 4
	div	r2, 2
	mov	r3, r1
	div	r3, 4
	mov	r4, [r3]
	mul	r2, 65535
add	r2, 1
	mul	r2, r0
	mov	r0, 48
	mov	r5, r4
	div	r5, r2
	rem	r5, 256
	sub	r0, r5
	mul	r0, r2
	add	r0, r4
add	r1, 1
	mov	[r3], r0
	mov	r0, r1
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r2, r1
	rem	r2, 4
	div	r2, 2
	div	r1, 4
	mov	r3, [r1]
	mul	r2, 65535
add	r2, 1
	mul	r2, r0
	mov	r0, 46
	mov	r4, r3
	div	r4, r2
	rem	r4, 256
	sub	r0, r4
	mul	r0, r2
	add	r0, r3
	mov	[r1], r0
.LBB121_162:
	add	x1, x3
add	x3, 1
	mov	r0, x1
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r1, x1
	rem	r1, 4
	div	r1, 2
	div	x1, 4
	mov	r2, [x1]
	mul	r1, 65535
add	r1, 1
	mul	r1, r0
	mov	r0, 48
	mov	r3, r2
	div	r3, r1
	rem	r3, 256
	sub	r0, r3
	mul	r0, r1
	add	r0, r2
	mov	[x1], r0
	jmp	.LBB121_183
.LBB121_163:                            //   in Loop: Header=BB121_155 Depth=1
	mov	r0, [r4]
	mov	t0, r0
	div	t0, r7
	rem	t0, 256
	mov	t1, 48
	sub	t1, t0
	mul	t1, r7
	add	t1, r0
	mov	[r4], t1
	mov	r0, 1
	jmp	.LBB121_167
.LBB121_164:
	mov	r1, 2
	jne	r0, r1, .LBB121_166
	jmp	.LBB121_165
.LBB121_165:
	mov	r0, t1
	rem	r0, 2
	rem	r0, 256
	jz	r0, .LBB121_183
	jmp	.LBB121_166
.LBB121_166:
	mov	r0, [r4]
add	t1, 1
	rem	t1, 256
	mov	r1, r0
	div	r1, r7
	rem	r1, 256
	sub	t1, r1
	mul	t1, r7
	add	t1, r0
	mov	[r4], t1
	jmp	.LBB121_183
.LBB121_167:                            //   in Loop: Header=BB121_155 Depth=1
	mov	r4, 0
	mov	t0, r6
	jz	r6, .LBB121_160
	jmp	.LBB121_155
.LBB121_168:
	mov	r0, x1
	add	r0, x3
	mov	r2, r0
	rem	r2, 4
	mov	r1, r7
	jz	r2, .LBB121_172
	jmp	.LBB121_169
.LBB121_169:                            // %.preheader92.preheader
	add	x1, x3
add	x1, 1
	mov	r2, r0
	mov	r1, r7
.LBB121_170:                            // %.preheader92
                                        // =>This Inner Loop Header: Depth=1
	jz	r1, .LBB121_182
	jmp	.LBB121_171
.LBB121_171:                            //   in Loop: Header=BB121_170 Depth=1
add	r1, -1
	mov	r0, r2
add	r0, 1
	mov	r3, r2
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r2
	rem	r4, 4
	div	r2, 4
	mov	r5, [r2]
	div	r4, 2
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	mov	r3, r5
	div	r3, r4
	rem	r3, 256
	mov	r6, 48
	sub	r6, r3
	mul	r6, r4
	add	r6, r5
	mov	[r2], r6
	mov	r3, x1
	rem	r3, 4
add	x1, 1
	mov	r2, r0
	jnz	r3, .LBB121_170
	jmp	.LBB121_172
.LBB121_172:                            // %.loopexit7.i69
	mov	r2, r1
add	r2, -2147483648
	mov	r3, -2147483644
	jl	r2, r3, .LBB121_179
	jmp	.LBB121_173
.LBB121_173:
	mov	r3, -2147483632
	jl	r2, r3, .LBB121_175
	jmp	.LBB121_174
.LBB121_174:                            // %.preheader.i71.preheader
	mov	r2, -2147483633
	jmp	.LBB121_177
.LBB121_175:                            // %.preheader481
	mov	r2, -2147483645
	mov	r3, r0
	mov	r4, r1
	jmp	.LBB121_178
.LBB121_176:
	mov	r2, 3
	jg	r1, r2, .LBB121_175
	jmp	.LBB121_179
.LBB121_177:                            // %.preheader.i71
                                        // =>This Inner Loop Header: Depth=1
	mov	r3, r1
	mov	r4, r0
add	r4, 4
	mov	r5, r0
	div	r5, 4
	mov	[r5], 808464432
	mov	r5, r0
add	r5, 8
	div	r4, 4
	mov	[r4], 808464432
	mov	r4, r0
add	r4, 12
	div	r5, 4
	mov	[r5], 808464432
add	r0, 16
	div	r4, 4
	mov	[r4], 808464432
add	r3, 2147483632
add	r1, -16
	jg	r3, r2, .LBB121_177
	jmp	.LBB121_176
.LBB121_178:                            // =>This Inner Loop Header: Depth=1
add	r0, 4
	div	r3, 4
add	r1, -4
	mov	r5, r4
add	r5, 2147483644
	mov	[r3], 808464432
	mov	r3, r0
	mov	r4, r1
	jg	r5, r2, .LBB121_178
	jmp	.LBB121_179
.LBB121_179:                            // %.loopexit5.i70
	jz	r1, .LBB121_182
	jmp	.LBB121_180
.LBB121_180:                            // %.preheader91.preheader
	mov	r2, r0
.LBB121_181:                            // %.preheader91
                                        // =>This Inner Loop Header: Depth=1
add	r1, -1
add	r2, 1
	mov	r3, r0
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r0
	rem	r4, 4
	div	r0, 4
	mov	r5, [r0]
	div	r4, 2
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	mov	r3, r5
	div	r3, r4
	rem	r3, 256
	mov	r6, 48
	sub	r6, r3
	mul	r6, r4
	add	r6, r5
	mov	[r0], r6
	mov	r0, r2
	jnz	r1, .LBB121_181
	jmp	.LBB121_182
.LBB121_182:                            // %memset.exit72
	add	x3, r7
.LBB121_183:                            // %memcpy.exit38
	mov	rax, x3
	mov	x13, [x14+14]
	mov	x12, [x14+15]
	mov	x11, [x14+16]
	mov	x10, [x14+17]
	mov	x9, [x14+18]
	mov	x8, [x14+19]
	mov	x7, [x14+20]
	mov	x6, [x14+21]
	mov	x5, [x14+22]
	mov	x4, [x14+23]
	mov	x3, [x14+24]
	mov	x2, [x14+25]
	mov	x1, [x14+26]
	mov	x0, [x14+27]
	mov	rsp, x15
	mov	x14, [rsp+1]
	mov	x15, [rsp]
add	rsp, 31
	ret
// -- End function
// -- Begin function ryu_fill_pow10_split_exp
ryu_fill_pow10_split_exp:               // @ryu_fill_pow10_split_exp
// %bb.0:
sub	rsp, 89
	mov	[rsp+88], x0
	mov	[rsp+87], x1
	mov	[rsp+86], x2
	mov	[rsp+85], x3
	mov	[rsp+84], x4
	mov	[rsp+83], x5
	mov	[rsp+82], x6
	mov	[rsp+81], x7
	mov	x1, r1
	mov	x2, x1
	mul	x2, -9
	add	x2, r0
add	x2, 128
	mov	r0, -1
	mov	x0, r2
	jg	x2, r0, .LBB122_2
	jmp	.LBB122_1
.LBB122_1:
	mov	r0, x0
	div	r0, 4
	mov	[r0], 1
	mov	r0, x0
add	r0, 4
	div	r0, 4
	mov	[r0], 0
	mov	r0, x0
add	r0, 8
	mov	r1, x0
add	r1, 12
	div	r1, 4
	mov	[r1], 0
	div	r0, 4
	mov	[r0], 0
	mov	r0, x0
add	r0, 16
add	x0, 20
	div	x0, 4
	mov	[x0], 0
	div	r0, 4
	mov	[r0], 0
	jmp	.LBB122_19
.LBB122_2:
	mov	[rsp+56], 0
	mov	[rsp+55], 0
	mov	[rsp+58], 0
	mov	[rsp+57], 0
	mov	[rsp+60], 0
	mov	[rsp+59], 0
	mov	[rsp+62], -2147483648
	mov	[rsp+61], 0
	mov	r0, -255
	jz	x1, .LBB122_9
	jmp	.LBB122_3
.LBB122_3:
	mov	[rsp+45], -255
	mov	[rsp+47], 0
	mov	[rsp+46], 0
	mov	[rsp+49], 0
	mov	[rsp+48], 0
	mov	[rsp+51], 0
	mov	[rsp+50], 0
	mov	[rsp+53], -2147483648
	mov	[rsp+52], 0
	mov	[rsp+72], -276
	mov	[rsp+74], -209245859
	mov	[rsp+73], 606470823
	mov	[rsp+76], -36215714
	mov	[rsp+75], 18528969
	mov	[rsp+78], 828902024
	mov	[rsp+77], -124440528
	mov	[rsp+80], -1989124287
	mov	[rsp+79], 917808535
.LBB122_4:                              // =>This Inner Loop Header: Depth=1
	mov	r0, x1
	rem	r0, 2
	jz	r0, .LBB122_6
	jmp	.LBB122_5
.LBB122_5:                              //   in Loop: Header=BB122_4 Depth=1
	mov	r0, [rsp+45]
	mov	[rsp+36], r0
	mov	r0, [rsp+46]
	mov	[rsp+37], r0
	mov	r0, [rsp+47]
	mov	[rsp+38], r0
	mov	r0, [rsp+48]
	mov	[rsp+39], r0
	mov	r0, [rsp+49]
	mov	[rsp+40], r0
	mov	r0, [rsp+50]
	mov	[rsp+41], r0
	mov	r0, [rsp+51]
	mov	[rsp+42], r0
	mov	r0, [rsp+52]
	mov	[rsp+43], r0
	mov	r0, [rsp+53]
	mov	[rsp+44], r0
	mov	r0, [rsp+80]
	mov	[rsp+35], r0
	mov	r0, [rsp+79]
	mov	[rsp+34], r0
	mov	r0, [rsp+78]
	mov	[rsp+33], r0
	mov	r0, [rsp+77]
	mov	[rsp+32], r0
	mov	r0, [rsp+76]
	mov	[rsp+31], r0
	mov	r0, [rsp+75]
	mov	[rsp+30], r0
	mov	r0, [rsp+74]
	mov	[rsp+29], r0
	mov	r0, [rsp+73]
	mov	[rsp+28], r0
	mov	r0, [rsp+72]
	mov	[rsp+27], r0
	mov	r0, rsp
	mul	r0, 4
add	r0, 252
	mov	r1, rsp
	mul	r1, 4
add	r1, 144
	mov	r2, rsp
	mul	r2, 4
add	r2, 108
	call	ryu_dyadic256_quick_mul
	mov	r0, [rsp+71]
	mov	[rsp+53], r0
	mov	r0, [rsp+70]
	mov	r1, [rsp+69]
	mov	r2, [rsp+68]
	mov	r3, [rsp+67]
	mov	[rsp+52], r0
	mov	[rsp+51], r1
	mov	[rsp+50], r2
	mov	[rsp+49], r3
	mov	r0, [rsp+66]
	mov	r1, [rsp+65]
	mov	r2, [rsp+64]
	mov	r3, [rsp+63]
	mov	[rsp+48], r0
	mov	[rsp+47], r1
	mov	[rsp+46], r2
	mov	[rsp+45], r3
.LBB122_6:                              //   in Loop: Header=BB122_4 Depth=1
	div	x1, 2
	mov	r0, x1
	div	r0, 1073741824
	mul	r0, -2147483648
	sub	x1, r0
	jz	x1, .LBB122_8
	jmp	.LBB122_7
.LBB122_7:                              //   in Loop: Header=BB122_4 Depth=1
	mov	r0, [rsp+72]
	mov	[rsp+18], r0
	mov	r0, [rsp+73]
	mov	[rsp+19], r0
	mov	r0, [rsp+74]
	mov	[rsp+20], r0
	mov	r0, [rsp+75]
	mov	[rsp+21], r0
	mov	r0, [rsp+76]
	mov	[rsp+22], r0
	mov	r0, [rsp+77]
	mov	[rsp+23], r0
	mov	r0, [rsp+78]
	mov	[rsp+24], r0
	mov	r0, [rsp+79]
	mov	[rsp+25], r0
	mov	r0, [rsp+80]
	mov	[rsp+26], r0
	mov	r0, [rsp+80]
	mov	[rsp+17], r0
	mov	r0, [rsp+79]
	mov	[rsp+16], r0
	mov	r0, [rsp+78]
	mov	[rsp+15], r0
	mov	r0, [rsp+77]
	mov	[rsp+14], r0
	mov	r0, [rsp+76]
	mov	[rsp+13], r0
	mov	r0, [rsp+75]
	mov	[rsp+12], r0
	mov	r0, [rsp+74]
	mov	[rsp+11], r0
	mov	r0, [rsp+73]
	mov	[rsp+10], r0
	mov	r0, [rsp+72]
	mov	[rsp+9], r0
	mov	r0, rsp
	mul	r0, 4
add	r0, 252
	mov	r1, rsp
	mul	r1, 4
add	r1, 72
	mov	r2, rsp
	mul	r2, 4
add	r2, 36
	call	ryu_dyadic256_quick_mul
	mov	r0, [rsp+71]
	mov	[rsp+80], r0
	mov	r0, [rsp+70]
	mov	r1, [rsp+69]
	mov	r2, [rsp+68]
	mov	r3, [rsp+67]
	mov	[rsp+79], r0
	mov	[rsp+78], r1
	mov	[rsp+77], r2
	mov	[rsp+76], r3
	mov	r0, [rsp+66]
	mov	r1, [rsp+65]
	mov	r2, [rsp+64]
	mov	r3, [rsp+63]
	mov	[rsp+75], r0
	mov	[rsp+74], r1
	mov	[rsp+73], r2
	mov	[rsp+72], r3
	jmp	.LBB122_4
.LBB122_8:
	mov	r0, [rsp+45]
	mov	r1, [rsp+46]
	mov	[rsp+54], r0
	mov	[rsp+55], r1
	mov	r0, [rsp+47]
	mov	r1, [rsp+48]
	mov	r2, [rsp+49]
	mov	r3, [rsp+50]
	mov	[rsp+56], r0
	mov	[rsp+57], r1
	mov	[rsp+58], r2
	mov	[rsp+59], r3
	mov	r1, [rsp+51]
	mov	r2, [rsp+52]
	mov	r3, [rsp+53]
	mov	r0, [rsp+54]
	mov	[rsp+60], r1
	mov	[rsp+61], r2
	mov	[rsp+62], r3
.LBB122_9:
	add	r0, x2
	mov	[rsp+54], r0
	mov	r1, [rsp+55]
	mov	[rsp+1], r1
	mov	r1, [rsp+56]
	mov	[rsp+2], r1
	mov	r1, [rsp+57]
	mov	[rsp+3], r1
	mov	r1, [rsp+58]
	mov	[rsp+4], r1
	mov	r1, [rsp+59]
	mov	[rsp+5], r1
	mov	r1, [rsp+60]
	mov	[rsp+6], r1
	mov	r1, [rsp+61]
	mov	[rsp+7], r1
	mov	r1, [rsp+62]
	mov	[rsp+8], r1
	mov	[rsp], r0
	mov	r0, rsp
	mul	r0, 4
add	r0, 288
	mov	r1, rsp
	mul	r1, 4
	call	ryu_dyadic256_as_mantissa_type
	mov	x4, [rsp+72]
	mov	r0, [rsp+73]
add	x4, 1
	inline execute store success score x3 vm_regs if score x4 vm_regs matches 0
	add	x3, r0
	inline execute store success score r0 vm_regs unless score x4 vm_regs matches 0
	mov	x6, [rsp+75]
	mov	x5, [rsp+74]
	inline execute store success score r2 vm_regs unless score x3 vm_regs matches 0
	mov	r1, r0
	add	r1, r2
	jnz	r1, .LBB122_13
	jmp	.LBB122_10
.LBB122_10:
add	x5, 1
	inline execute store success score r1 vm_regs if score x5 vm_regs matches 0
	add	x6, r1
	inline execute store success score r1 vm_regs unless score x6 vm_regs matches 0
	inline execute store success score r3 vm_regs unless score x5 vm_regs matches 0
	add	r3, r1
	jnz	r3, .LBB122_13
	jmp	.LBB122_11
.LBB122_11:
	mov	r1, [rsp+76]
	mov	r3, [rsp+77]
add	r1, 1
	inline execute store success score r4 vm_regs if score r1 vm_regs matches 0
	add	r4, r3
	inline execute store success score r3 vm_regs unless score r4 vm_regs matches 0
	inline execute store success score r5 vm_regs unless score r1 vm_regs matches 0
	add	r5, r3
	mov	[rsp+76], r1
	mov	[rsp+77], r4
	mov	x5, 0
	mov	x6, 0
	jnz	r5, .LBB122_13
	jmp	.LBB122_12
.LBB122_12:
	mov	r1, [rsp+78]
	mov	r3, [rsp+79]
add	r1, 1
	inline execute store success score r4 vm_regs if score r1 vm_regs matches 0
	add	r4, r3
	mov	[rsp+78], r1
	mov	[rsp+79], r4
.LBB122_13:
	mov	r1, [rsp+79]
	mov	x2, [rsp+78]
	mov	x1, [rsp+77]
	mov	x7, [rsp+76]
	inline execute store success score r3 vm_regs unless score r1 vm_regs matches 0
	inline execute store success score r4 vm_regs unless score x2 vm_regs matches 0
	add	r4, r3
	jnz	r4, .LBB122_17
	jmp	.LBB122_14
.LBB122_14:
	inline execute store success score r3 vm_regs unless score x7 vm_regs matches 1000000000
	inline execute store success score r4 vm_regs unless score x1 vm_regs matches 0
	add	r4, r3
	jnz	r4, .LBB122_16
	jmp	.LBB122_15
.LBB122_15:
	inline execute store success score r3 vm_regs unless score x6 vm_regs matches 0
	add	r3, r2
	inline execute store success score r2 vm_regs unless score x5 vm_regs matches 0
	add	r2, r0
	inline execute store success score r0 vm_regs unless score r2 vm_regs matches 0
	inline execute store success score r2 vm_regs unless score r3 vm_regs matches 0
	add	r2, r0
	mov	x1, 0
	mov	x7, 1000000000
	jz	r2, .LBB122_18
	jmp	.LBB122_17
.LBB122_16:
	mov	r0, x7
add	r0, -2147483648
	inline execute store success score r0 vm_regs unless score r0 vm_regs matches -1147483647..
	inline execute store success score r2 vm_regs if score x1 vm_regs matches 0
	mul	r2, r0
	jnz	r2, .LBB122_18
	jmp	.LBB122_17
.LBB122_17:
	mov	r2, 1000000000
	mov	r3, 0
	mov	r0, x2
	call	__udivdi3
	mul	rax, -1000000000
	add	x2, rax
	mov	r2, 1000000000
	mov	r3, 0
	mov	r0, x1
	mov	r1, x2
	call	__udivdi3
	mul	rax, -1000000000
	add	x1, rax
	mov	r0, x7
	div	r0, 512
	mul	r0, 512
	mov	r2, 1000000000
	mov	r3, 0
	mov	r1, x1
	call	__udivdi3
	mul	rax, -1000000000
	add	x7, rax
	mov	x1, 0
.LBB122_18:
	mov	r0, x0
	div	r0, 4
	mov	[r0], x4
	mov	r0, x0
add	r0, 4
	div	r0, 4
	mov	[r0], x3
	mov	r0, x0
add	r0, 8
	mov	r1, x0
add	r1, 12
	div	r1, 4
	mov	[r1], x6
	div	r0, 4
	mov	[r0], x5
	mov	r0, x0
add	r0, 16
add	x0, 20
	div	x0, 4
	mov	[x0], x1
	div	r0, 4
	mov	[r0], x7
.LBB122_19:
	mov	x7, [rsp+81]
	mov	x6, [rsp+82]
	mov	x5, [rsp+83]
	mov	x4, [rsp+84]
	mov	x3, [rsp+85]
	mov	x2, [rsp+86]
	mov	x1, [rsp+87]
	mov	x0, [rsp+88]
add	rsp, 89
	ret
// -- End function
// -- Begin function ryu_mul_shift_mod1e9_exact
ryu_mul_shift_mod1e9_exact:             // @ryu_mul_shift_mod1e9_exact
// %bb.0:
sub	rsp, 19
	mov	[rsp], x15
	mov	x15, rsp
	mov	[rsp+1], x14
	mov	x14, rsp
add	x14, 3
	div	x14, 2
	mul	x14, 2
	mov	[x14+15], x0
	mov	[x14+14], x1
	mov	[x14+13], x2
	mov	[x14+12], x3
	mov	[x14+11], x4
	mov	[x14+10], x5
	mov	[x14+9], x6
	mov	[x14+8], x7
	mov	r4, r2
	div	r4, 4
	mov	t0, [r4]
	mov	r4, r2
add	r4, 4
	div	r4, 4
	mov	t2, t0
	div	t2, 65536
	rem	t2, 65536
	mov	r5, r0
	rem	r5, 65536
	mov	r6, t2
	mov	t5, t0
	rem	t5, 65536
	mul	r6, r5
	mov	r7, t5
	mul	r7, r5
	div	r7, 65536
	rem	r7, 65536
	add	r7, r6
	mov	t3, [r4]
	mov	r6, r7
	div	r6, 65536
	rem	r6, 65536
	rem	r7, 65536
	mov	r4, r0
	div	r4, 65536
	rem	r4, 65536
	mov	t4, t5
	mul	t4, r4
	add	t4, r7
	div	t4, 65536
	rem	t4, 65536
	add	t4, r6
	mov	t1, t2
	mul	t1, r4
	add	t1, t4
	mov	x7, t0
	mov	r6, r1
	rem	r6, 65536
	mov	r7, t2
	mul	r7, r6
	mov	t4, t5
	mul	t4, r6
	div	t4, 65536
	rem	t4, 65536
	add	t4, r7
	mul	x7, r0
	mov	t6, t4
	div	t6, 65536
	rem	t6, 65536
	rem	t4, 65536
	mov	r7, r1
	div	r7, 65536
	rem	r7, 65536
	mul	t5, r7
	add	t5, t4
	div	t5, 65536
	rem	t5, 65536
	add	t5, t6
	mul	t2, r7
	mov	t4, t3
	div	t4, 65536
	rem	t4, 65536
	add	t2, t5
	mov	t6, t4
	mov	t5, t3
	rem	t5, 65536
	mul	t6, r5
	mov	t7, t5
	mul	t7, r5
	div	t7, 65536
	rem	t7, 65536
	add	t7, t6
	mul	t0, r1
	mov	t6, t7
	div	t6, 65536
	rem	t6, 65536
	rem	t7, 65536
	mov	rax, t5
	mul	rax, r4
	add	rax, t7
	div	rax, 65536
	rem	rax, 65536
	add	rax, t6
	mov	t6, t4
	mul	t6, r4
	add	t6, rax
	mov	x0, t3
	mov	t7, t4
	mul	t7, r6
	mov	rax, t5
	mul	rax, r6
	div	rax, 65536
	rem	rax, 65536
	add	rax, t7
	mul	x0, r0
	mov	t7, rax
	div	t7, 65536
	rem	t7, 65536
	rem	rax, 65536
	mul	t5, r7
	add	t5, rax
	div	t5, 65536
	rem	t5, 65536
	add	t5, t7
	mul	t4, r7
	add	t4, t5
	mul	t3, r1
	add	x0, t1
add	t1, -2147483648
	mov	t5, x0
add	t5, -2147483648
	inline execute store success score t1 vm_regs if score t5 vm_regs < t1 vm_regs
	add	x0, t0
	add	t1, t6
	mov	t0, x0
add	t0, -2147483648
	inline execute store success score t5 vm_regs if score t0 vm_regs < t5 vm_regs
	add	t5, t2
	mov	[x14], x7
	mov	[x14+1], x0
	mov	t6, t1
	add	t1, t3
add	t6, -2147483648
	mov	t2, t1
	mov	t0, r2
add	t0, 8
	div	t0, 4
	mov	t0, [t0]
add	t2, -2147483648
	inline execute store success score t3 vm_regs if score t2 vm_regs < t6 vm_regs
	add	t3, t4
	add	t1, t5
	mov	x1, t0
	mul	x1, r0
	add	x1, t1
add	t1, -2147483648
	inline execute store success score t5 vm_regs if score t1 vm_regs < t2 vm_regs
	add	t5, t3
	mov	t2, r2
add	t2, 12
	mov	t3, t0
	div	t3, 65536
	rem	t3, 65536
	div	t2, 4
	mov	t4, t3
	mov	t7, t0
	rem	t7, 65536
	mul	t4, r5
	mov	rax, t7
	mul	rax, r5
	div	rax, 65536
	rem	rax, 65536
	add	rax, t4
	mov	t6, [t2]
	mov	t2, rax
	div	t2, 65536
	rem	t2, 65536
	rem	rax, 65536
	mov	x2, t7
	mul	x2, r4
	add	x2, rax
	div	x2, 65536
	rem	x2, 65536
	add	x2, t2
	mov	t4, t3
	mul	t4, r4
	mov	t2, t3
	mul	t2, r6
	mov	rax, t7
	mul	rax, r6
	div	rax, 65536
	rem	rax, 65536
	add	rax, t2
	add	t4, x2
	mov	t2, rax
	div	t2, 65536
	rem	t2, 65536
	rem	rax, 65536
	mul	t7, r7
	add	t7, rax
	div	t7, 65536
	rem	t7, 65536
	add	t7, t2
	mul	t3, r7
	mov	t2, t6
	div	t2, 65536
	rem	t2, 65536
	add	t3, t7
	mov	t7, t2
	mov	rax, t6
	rem	rax, 65536
	mul	t7, r5
	mov	x2, rax
	mul	x2, r5
	div	x2, 65536
	rem	x2, 65536
	add	x2, t7
	mul	t0, r1
	mov	t7, x2
	div	t7, 65536
	rem	t7, 65536
	rem	x2, 65536
	mov	x3, rax
	mul	x3, r4
	add	x3, x2
	div	x3, 65536
	rem	x3, 65536
	add	x3, t7
	mov	t7, t2
	mul	t7, r4
	add	t7, x3
	mov	x3, t6
	mov	x2, t2
	mul	x2, r6
	mov	x4, rax
	mul	x4, r6
	div	x4, 65536
	rem	x4, 65536
	add	x4, x2
	mul	x3, r0
	mov	x2, x4
	div	x2, 65536
	rem	x2, 65536
	rem	x4, 65536
	mul	rax, r7
	add	rax, x4
	div	rax, 65536
	rem	rax, 65536
	add	rax, x2
	mul	t2, r7
	add	t2, rax
	mul	t6, r1
	add	x3, t4
add	t4, -2147483648
	mov	rax, x3
add	rax, -2147483648
	inline execute store success score t4 vm_regs if score rax vm_regs < t4 vm_regs
	add	t4, t7
	add	x3, t0
	mov	t0, x1
add	t0, -2147483648
	inline execute store success score t0 vm_regs if score t0 vm_regs < t1 vm_regs
	mov	x2, t5
	add	x2, t0
	add	x2, x3
add	x3, -2147483648
	inline execute store success score t1 vm_regs if score x3 vm_regs < rax vm_regs
	add	t1, t3
	mov	[x14+2], x1
	mov	[x14+3], x2
	inline execute store success score t7 vm_regs if score x2 vm_regs = t5 vm_regs
	mov	t3, x2
add	t3, -2147483648
add	t5, -2147483648
	inline execute store success score t5 vm_regs if score t3 vm_regs < t5 vm_regs
	sub	t0, t5
	mov	t3, r2
add	t3, 16
	div	t3, 4
	mov	t3, [t3]
	mul	t0, t7
	add	t0, t5
	mov	t5, t4
add	t5, -2147483648
	add	t4, t6
	mov	x3, t3
	mul	x3, r0
	add	x3, t4
	mov	t6, t4
add	t6, -2147483648
	inline execute store success score t5 vm_regs if score t6 vm_regs < t5 vm_regs
	add	t5, t2
add	r2, 20
	mov	t2, t3
	div	t2, 65536
	rem	t2, 65536
	div	r2, 4
	mov	t4, t2
	mov	rax, t3
	rem	rax, 65536
	mul	t4, r5
	mov	t7, rax
	mul	t7, r5
	div	t7, 65536
	rem	t7, 65536
	add	t7, t4
	mov	t4, [r2]
	mov	r2, t7
	div	r2, 65536
	rem	r2, 65536
	rem	t7, 65536
	mov	x4, rax
	mul	x4, r4
	add	x4, t7
	div	x4, 65536
	rem	x4, 65536
	add	x4, r2
	mov	r2, t2
	mul	r2, r4
	mov	t7, t2
	mul	t7, r6
	mov	x5, rax
	mul	x5, r6
	div	x5, 65536
	rem	x5, 65536
	add	x5, t7
	add	r2, x4
	mov	t7, x5
	div	t7, 65536
	rem	t7, 65536
	rem	x5, 65536
	mul	rax, r7
	add	rax, x5
	div	rax, 65536
	rem	rax, 65536
	add	rax, t7
	mul	t2, r7
	mov	t7, t4
	div	t7, 65536
	rem	t7, 65536
	add	t2, rax
	mov	rax, t7
	mul	rax, r5
	mov	x4, t4
	rem	x4, 65536
	mul	r5, x4
	div	r5, 65536
	rem	r5, 65536
	add	r5, rax
	mul	t3, r1
	mov	rax, r5
	div	rax, 65536
	rem	rax, 65536
	rem	r5, 65536
	mov	x5, x4
	mul	x5, r4
	add	x5, r5
	div	x5, 65536
	rem	x5, 65536
	add	x5, rax
	mul	r4, t7
	add	r4, x5
	mov	r5, t7
	mul	r5, r6
	mul	r6, x4
	div	r6, 65536
	rem	r6, 65536
	add	r6, r5
	mul	r0, t4
	mov	r5, r6
	div	r5, 65536
	rem	r5, 65536
	rem	r6, 65536
	mul	x4, r7
	add	x4, r6
	div	x4, 65536
	rem	x4, 65536
	add	x4, r5
	mul	t7, r7
	add	t7, x4
	mul	t4, r1
	add	r0, r2
add	r2, -2147483648
	mov	r1, r0
add	r1, -2147483648
	inline execute store success score r2 vm_regs if score r1 vm_regs < r2 vm_regs
	add	r2, r4
	add	r0, t3
	mov	r4, x3
add	r4, -2147483648
	inline execute store success score r5 vm_regs if score r4 vm_regs < t6 vm_regs
	add	x3, t1
	add	r5, t5
	mov	r6, x3
add	r6, -2147483648
	inline execute store success score x4 vm_regs if score r6 vm_regs < r4 vm_regs
	add	x4, r5
	add	x4, r0
add	r0, -2147483648
	inline execute store success score r0 vm_regs if score r0 vm_regs < r1 vm_regs
	add	r0, t2
	mov	[x14+4], x3
	mov	[x14+5], x4
	mov	r1, r2
	add	r2, t4
add	r1, -2147483648
	mov	r4, r2
add	r4, -2147483648
	inline execute store success score r1 vm_regs if score r4 vm_regs < r1 vm_regs
	add	r2, r0
	add	r1, t7
	mov	r0, r2
add	r0, -2147483648
	inline execute store success score r4 vm_regs if score r0 vm_regs < r4 vm_regs
	add	r2, t0
	add	r4, r1
	mov	r1, r2
add	r1, -2147483648
	inline execute store success score r0 vm_regs if score r1 vm_regs < r0 vm_regs
	add	r0, r4
	mov	[x14+6], r2
	mov	[x14+7], r0
	mov	x5, r2
	mov	r1, r0
	jz	r3, .LBB123_17
	jmp	.LBB123_1
.LBB123_1:
	mov	x5, 0
	mov	r4, r3
add	r4, -2147483648
	mov	r5, -2147483393
	mov	r1, 0
	mov	x3, 0
	mov	x4, 0
	mov	x1, 0
	mov	x2, 0
	mov	x7, 0
	mov	x0, 0
	jg	r4, r5, .LBB123_17
	jmp	.LBB123_2
.LBB123_2:
	mov	r4, r3
	div	r4, 64
	rem	r4, 67108864
	mov	r1, r4
	mul	r1, 8
	mov	t1, x14
	mul	t1, 4
	add	t1, r1
	mov	r1, t1
	div	r1, 4
	mov	x7, [r1]
	mov	r1, t1
add	r1, 4
	div	r1, 4
	mov	x0, [r1]
	mov	r5, r3
	rem	r5, 64
	jnz	r5, .LBB123_6
	jmp	.LBB123_3
.LBB123_3:
	mov	r0, 191
	mov	r1, 0
	jg	r3, r0, .LBB123_17
	jmp	.LBB123_4
.LBB123_4:
	mov	r0, t1
add	r0, 8
	mov	r1, t1
add	r1, 12
	div	r1, 4
	mov	x2, [r1]
	div	r0, 4
	mov	x1, [r0]
	mov	r0, 127
	mov	r1, 0
	jg	r3, r0, .LBB123_17
	jmp	.LBB123_5
.LBB123_5:
	mov	r0, t1
add	r0, 16
add	t1, 20
	div	t1, 4
	mov	x4, [t1]
	div	r0, 4
	mov	x3, [r0]
	jmp	.LBB123_17
.LBB123_6:
	mov	t0, 64
	sub	t0, r5
	mov	r1, x0
	div	r1, 1073741824
	div	r1, 2
	mov	t2, 0
	sub	t2, r1
	mov	r1, r5
	div	r1, 4
	rem	r1, 2
	mul	r1, 15
add	r1, 1
	mov	r6, r5
	div	r6, 2
	rem	r6, 2
	mul	r6, 3
add	r6, 1
	mul	r6, r1
	mov	r1, r5
	div	r1, 8
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mul	r1, r6
	mov	r6, r5
	div	r6, 16
	rem	r6, 2
	mul	r6, 65535
add	r6, 1
	mul	r6, r1
	mov	t3, -2147483648
	div	t3, r6
	mov	r7, r5
	rem	r7, 2
add	r7, 1
	div	t3, r7
	mul	t3, -2
	mul	t2, t3
	mov	t4, x0
	div	t4, r6
	div	t4, r7
	add	t4, t2
	mov	r1, 0
	sub	r1, t4
	div	r5, 32
	mul	r1, r5
	add	r1, t4
	mov	t2, x7
	div	t2, 1073741824
	div	t2, 2
	sub	x0, t2
	div	x7, r6
	div	x7, r7
	mul	x0, t3
	mov	t2, x7
	add	t2, x0
	sub	t4, t2
	mul	t4, r5
	mov	x7, t4
	mov	t3, 3
	add	x7, t2
	mov	x0, r1
	je	r4, t3, .LBB123_8
	jmp	.LBB123_7
.LBB123_7:
	mov	t2, t1
add	t2, 8
	div	t2, 4
	mov	t4, [t2]
	mov	t2, t1
add	t2, 12
	div	t2, 4
	mov	t2, [t2]
	mov	t3, t4
	div	t3, 2
	mov	t5, t0
	div	t5, 4
	rem	t5, 2
	mul	t5, 15
add	t5, 1
	mov	t6, t0
	div	t6, 2
	rem	t6, 2
	mul	t6, 3
add	t6, 1
	mul	t6, t5
	mov	t5, t0
	div	t5, 8
	rem	t5, 2
	mul	t5, 255
add	t5, 1
	mul	t5, t6
	mov	t6, t0
	div	t6, 16
	rem	t6, 2
	mul	t6, 65535
add	t6, 1
	mul	t6, t5
	mov	x0, t0
	rem	x0, 2
	mov	t5, 2
	sub	t5, x0
add	x0, 1
	mul	x0, t6
	mul	t2, x0
	mul	x0, t4
	mov	t4, t3
	div	t4, 1073741824
	mul	t4, -2147483648
	sub	t3, t4
	mov	t4, 1073741824
	div	t4, t6
	div	t3, t4
	div	t3, t5
	add	t2, t3
	mov	t3, t0
	div	t3, 32
	sub	x1, x0
	mul	x1, t3
	add	x1, x0
	sub	x0, t2
	mul	x0, t3
	add	x0, t2
	mov	t4, x0
	mov	t5, r1
	call	__mcasm_and_255
	mov	t2, rax
	add	x0, r1
	mov	t4, x1
	mov	t5, x7
	call	__mcasm_and_255
	mov	r1, rax
	add	x1, x7
	sub	x1, r1
	sub	x0, t2
	mov	x7, x1
.LBB123_8:
	mov	r1, 191
	mov	x1, 0
	jg	r3, r1, .LBB123_15
	jmp	.LBB123_9
.LBB123_9:
	mov	r1, r4
add	r1, 1
	mov	t3, r1
	mul	t3, 8
	mov	t2, x14
	mul	t2, 4
	add	t2, t3
	mov	t3, t2
add	t3, 4
	div	t3, 4
	mov	t3, [t3]
	mov	t4, t2
	div	t4, 4
	mov	t4, [t4]
	mov	t5, t3
	div	t5, r6
	div	t5, r7
	mov	t6, t3
	div	t6, 1073741824
	div	t6, 2
	sub	x1, t6
	mov	t6, -2147483648
	div	t6, r6
	div	t6, r7
	mul	t6, -2
	mul	x1, t6
	add	x1, t5
	sub	x2, x1
	mul	x2, r5
	add	x2, x1
	mov	t5, t4
	div	t5, r6
	div	t5, r7
	div	t4, 1073741824
	div	t4, 2
	sub	t3, t4
	mul	t3, t6
	add	t3, t5
	sub	x1, t3
	mul	x1, r5
	mov	t4, 3
	add	x1, t3
	je	r1, t4, .LBB123_11
	jmp	.LBB123_10
.LBB123_10:
	mov	r1, t2
add	r1, 8
	div	r1, 4
	mov	r1, [r1]
add	t2, 12
	div	t2, 4
	mov	t3, r1
	div	t3, 2
	mov	t2, [t2]
	mov	t4, t3
	div	t4, 1073741824
	mul	t4, -2147483648
	sub	t3, t4
	mov	t4, t0
	div	t4, 4
	rem	t4, 2
	mul	t4, 15
add	t4, 1
	mov	t5, t0
	div	t5, 2
	rem	t5, 2
	mul	t5, 3
add	t5, 1
	mul	t5, t4
	mov	t4, t0
	div	t4, 8
	rem	t4, 2
	mul	t4, 255
add	t4, 1
	mul	t4, t5
	mov	t5, t0
	div	t5, 16
	rem	t5, 2
	mul	t5, 65535
add	t5, 1
	mul	t5, t4
	mov	t4, 1073741824
	div	t4, t5
	div	t3, t4
	mov	t4, t0
	rem	t4, 2
	mov	t6, 2
	sub	t6, t4
	div	t3, t6
add	t4, 1
	mul	t4, t5
	mov	t5, t2
	mul	t5, t4
	add	t5, t3
	mul	t4, r1
	mov	t3, t0
	div	t3, 32
	sub	x3, t4
	mul	x3, t3
	add	x3, t4
	mov	x5, t4
	sub	x5, t5
	mul	x5, t3
	add	x5, t5
	mov	t4, x5
	mov	t5, x2
	call	__mcasm_and_255
	mov	x6, rax
	add	x2, x5
	sub	x2, x6
	mov	t4, x3
	mov	t5, x1
	call	__mcasm_and_255
	mov	x5, rax
	add	x1, x3
	sub	x1, x5
	mov	t3, 127
	mov	x3, 0
	jg	r3, t3, .LBB123_15
	jmp	.LBB123_13
.LBB123_11:
	mov	t2, 127
	mov	r1, 0
	jg	r3, t2, .LBB123_17
	jmp	.LBB123_12
.LBB123_12:
	mov	r1, t1
add	r1, 20
	div	r1, 4
	mov	r1, [r1]
	mov	r3, t1
add	r3, 16
	div	r3, 4
	mov	r3, [r3]
	mov	t2, r1
	div	t2, 1073741824
	div	t2, 2
	mov	t3, 0
	sub	t3, t2
	mov	t2, -2147483648
	div	t2, r6
	div	t2, r7
	mul	t2, -2
	mul	t3, t2
	mov	x3, r1
	div	x3, r6
	div	x3, r7
	add	x3, t3
	sub	x4, x3
	mul	x4, r5
	add	x4, x3
	mov	t3, r3
	div	t3, 1073741824
	div	t3, 2
	sub	r1, t3
	mul	r1, t2
	div	r3, r6
	div	r3, r7
	add	r3, r1
	sub	x3, r3
	mul	x3, r5
	add	x3, r3
	jmp	.LBB123_14
.LBB123_13:
	mov	r3, t2
	div	r3, 1073741824
	div	r3, 2
	mov	x5, 0
	mov	t3, 0
	sub	t3, r3
	mov	r3, -2147483648
	div	r3, r6
	div	r3, r7
	mul	r3, -2
	mul	t3, r3
	mov	x3, t2
	div	x3, r6
	div	x3, r7
	add	x3, t3
	sub	x4, x3
	mul	x4, r5
	add	x4, x3
	mov	t3, r1
	div	t3, 1073741824
	div	t3, 2
	sub	t2, t3
	mul	t2, r3
	div	r1, r6
	div	r1, r7
	add	r1, t2
	sub	x3, r1
	mul	x3, r5
	add	x3, r1
	mov	r3, 1
	mov	r1, 0
	je	r4, r3, .LBB123_17
	jmp	.LBB123_14
.LBB123_14:
	mov	r1, t1
add	r1, 24
	div	r1, 4
	mov	t2, [r1]
add	t1, 28
	div	t1, 4
	mov	r1, [t1]
	mov	r3, t2
	div	r3, 2
	mov	t1, t0
	div	t1, 4
	rem	t1, 2
	mul	t1, 15
add	t1, 1
	mov	t3, t0
	div	t3, 2
	rem	t3, 2
	mul	t3, 3
add	t3, 1
	mul	t3, t1
	mov	t1, t0
	div	t1, 8
	rem	t1, 2
	mul	t1, 255
add	t1, 1
	mul	t1, t3
	mov	t3, t0
	div	t3, 16
	rem	t3, 2
	mul	t3, 65535
add	t3, 1
	mul	t3, t1
	mov	t1, t0
	rem	t1, 2
	mov	t4, 2
	sub	t4, t1
add	t1, 1
	mul	t1, t3
	mul	r1, t1
	mul	t1, t2
	mov	t2, r3
	div	t2, 1073741824
	mul	t2, -2147483648
	sub	r3, t2
	mov	t2, 1073741824
	div	t2, t3
	div	r3, t2
	div	r3, t4
	add	r1, r3
	div	t0, 32
	mov	r3, 0
	sub	r3, t1
	mul	r3, t0
	add	r3, t1
	sub	t1, r1
	mul	t1, t0
	add	t1, r1
	mov	t4, t1
	mov	t5, x4
	call	__mcasm_and_255
	mov	r1, rax
	add	t1, x4
	sub	t1, r1
	mov	t4, r3
	mov	t5, x3
	call	__mcasm_and_255
	mov	r1, rax
	add	r3, x3
	sub	r3, r1
	mov	x3, r3
	mov	x4, t1
.LBB123_15:
	mov	r1, r0
	div	r1, 1073741824
	div	r1, 2
	mov	r3, 0
	sub	r3, r1
	mov	t0, -2147483648
	div	t0, r6
	div	t0, r7
	mul	t0, -2
	mul	r3, t0
	mov	x5, r0
	div	x5, r6
	div	x5, r7
	add	x5, r3
	mov	r1, 0
	sub	r1, x5
	mul	r1, r5
	add	r1, x5
	mov	r3, r2
	div	r3, 1073741824
	div	r3, 2
	sub	r0, r3
	mul	r0, t0
	div	r2, r6
	div	r2, r7
	add	r2, r0
	sub	x5, r2
	mul	x5, r5
	add	x5, r2
	jz	r4, .LBB123_17
	jmp	.LBB123_16
.LBB123_16:
	mov	x5, 0
	mov	r1, 0
.LBB123_17:
	mov	x6, x5
	div	x6, 512
	mov	r2, 0
	mov	r3, 1000000000
	mul	x6, 512
	mov	r0, x5
	call	__umoddi3
	mov	r1, t0
	rem	r1, 1073741824
	mov	r2, 1000000000
	mov	r3, 0
	mov	r0, x6
	call	__udivdi3
	mul	rax, -1000000000
	add	x5, rax
	mov	x6, x3
	div	x6, 512
	mov	r2, 1000000000
	mov	r3, 0
	mul	x6, 512
	mov	r0, x4
	mov	r1, x5
	call	__udivdi3
	mul	rax, -1000000000
	add	x4, rax
	mov	r2, 1000000000
	mov	r3, 0
	mov	r0, x6
	mov	r1, x4
	call	__udivdi3
	mul	rax, -1000000000
	add	x3, rax
	mov	x4, x1
	div	x4, 512
	mov	r2, 1000000000
	mov	r3, 0
	mul	x4, 512
	mov	r0, x2
	mov	r1, x3
	call	__udivdi3
	mul	rax, -1000000000
	add	x2, rax
	mov	r2, 1000000000
	mov	r3, 0
	mov	r0, x4
	mov	r1, x2
	call	__udivdi3
	mul	rax, -1000000000
	add	x1, rax
	mov	x2, x7
	div	x2, 512
	mov	r2, 1000000000
	mov	r3, 0
	mul	x2, 512
	mov	r0, x0
	mov	r1, x1
	call	__udivdi3
	mul	rax, -1000000000
	add	x0, rax
	mov	r2, 1000000000
	mov	r3, 0
	mov	r0, x2
	mov	r1, x0
	call	__udivdi3
	mul	rax, -1000000000
	add	rax, x7
	mov	x7, [x14+8]
	mov	x6, [x14+9]
	mov	x5, [x14+10]
	mov	x4, [x14+11]
	mov	x3, [x14+12]
	mov	x2, [x14+13]
	mov	x1, [x14+14]
	mov	x0, [x14+15]
	mov	rsp, x15
	mov	x14, [rsp+1]
	mov	x15, [rsp]
add	rsp, 19
	ret
// -- End function
// -- Begin function ryu_fill_pow10_split_2_exp
ryu_fill_pow10_split_2_exp:             // @ryu_fill_pow10_split_2_exp
// %bb.0:
sub	rsp, 89
	mov	[rsp+88], x0
	mov	[rsp+87], x1
	mov	[rsp+86], x2
	mov	[rsp+85], x3
	mov	[rsp+84], x4
	mov	[rsp+83], x5
	mov	[rsp+82], x6
	mov	[rsp+81], x7
	mov	x0, r2
	mov	x2, r1
	mov	x1, r0
	mov	[rsp+54], -255
	mov	[rsp+56], 0
	mov	[rsp+55], 0
	mov	[rsp+58], 0
	mov	[rsp+57], 0
	mov	[rsp+60], 0
	mov	[rsp+59], 0
	mov	[rsp+62], -2147483648
	mov	[rsp+61], 0
	mov	[rsp+45], -255
	mov	[rsp+47], 0
	mov	[rsp+46], 0
	mov	[rsp+49], 0
	mov	[rsp+48], 0
	mov	[rsp+51], 0
	mov	[rsp+50], 0
	mov	[rsp+53], -2147483648
	mov	[rsp+52], 0
	mov	[rsp+72], -226
	mov	[rsp+74], 0
	mov	[rsp+73], 0
	mov	[rsp+76], 0
	mov	[rsp+75], 0
	mov	[rsp+78], 0
	mov	[rsp+77], 0
	mov	[rsp+80], -294967296
	mov	[rsp+79], 0
.LBB124_1:                              // =>This Inner Loop Header: Depth=1
	mov	r0, x2
	rem	r0, 2
	jz	r0, .LBB124_3
	jmp	.LBB124_2
.LBB124_2:                              //   in Loop: Header=BB124_1 Depth=1
	mov	r0, [rsp+45]
	mov	[rsp+36], r0
	mov	r0, [rsp+46]
	mov	[rsp+37], r0
	mov	r0, [rsp+47]
	mov	[rsp+38], r0
	mov	r0, [rsp+48]
	mov	[rsp+39], r0
	mov	r0, [rsp+49]
	mov	[rsp+40], r0
	mov	r0, [rsp+50]
	mov	[rsp+41], r0
	mov	r0, [rsp+51]
	mov	[rsp+42], r0
	mov	r0, [rsp+52]
	mov	[rsp+43], r0
	mov	r0, [rsp+53]
	mov	[rsp+44], r0
	mov	r0, [rsp+80]
	mov	[rsp+35], r0
	mov	r0, [rsp+79]
	mov	[rsp+34], r0
	mov	r0, [rsp+78]
	mov	[rsp+33], r0
	mov	r0, [rsp+77]
	mov	[rsp+32], r0
	mov	r0, [rsp+76]
	mov	[rsp+31], r0
	mov	r0, [rsp+75]
	mov	[rsp+30], r0
	mov	r0, [rsp+74]
	mov	[rsp+29], r0
	mov	r0, [rsp+73]
	mov	[rsp+28], r0
	mov	r0, [rsp+72]
	mov	[rsp+27], r0
	mov	r0, rsp
	mul	r0, 4
add	r0, 252
	mov	r1, rsp
	mul	r1, 4
add	r1, 144
	mov	r2, rsp
	mul	r2, 4
add	r2, 108
	call	ryu_dyadic256_quick_mul
	mov	r0, [rsp+71]
	mov	[rsp+53], r0
	mov	r0, [rsp+70]
	mov	r1, [rsp+69]
	mov	r2, [rsp+68]
	mov	r3, [rsp+67]
	mov	[rsp+52], r0
	mov	[rsp+51], r1
	mov	[rsp+50], r2
	mov	[rsp+49], r3
	mov	r0, [rsp+66]
	mov	r1, [rsp+65]
	mov	r2, [rsp+64]
	mov	r3, [rsp+63]
	mov	[rsp+48], r0
	mov	[rsp+47], r1
	mov	[rsp+46], r2
	mov	[rsp+45], r3
.LBB124_3:                              //   in Loop: Header=BB124_1 Depth=1
	div	x2, 2
	mov	r0, x2
	div	r0, 1073741824
	mul	r0, -2147483648
	sub	x2, r0
	jz	x2, .LBB124_5
	jmp	.LBB124_4
.LBB124_4:                              //   in Loop: Header=BB124_1 Depth=1
	mov	r0, [rsp+72]
	mov	[rsp+18], r0
	mov	r0, [rsp+73]
	mov	[rsp+19], r0
	mov	r0, [rsp+74]
	mov	[rsp+20], r0
	mov	r0, [rsp+75]
	mov	[rsp+21], r0
	mov	r0, [rsp+76]
	mov	[rsp+22], r0
	mov	r0, [rsp+77]
	mov	[rsp+23], r0
	mov	r0, [rsp+78]
	mov	[rsp+24], r0
	mov	r0, [rsp+79]
	mov	[rsp+25], r0
	mov	r0, [rsp+80]
	mov	[rsp+26], r0
	mov	r0, [rsp+80]
	mov	[rsp+17], r0
	mov	r0, [rsp+79]
	mov	[rsp+16], r0
	mov	r0, [rsp+78]
	mov	[rsp+15], r0
	mov	r0, [rsp+77]
	mov	[rsp+14], r0
	mov	r0, [rsp+76]
	mov	[rsp+13], r0
	mov	r0, [rsp+75]
	mov	[rsp+12], r0
	mov	r0, [rsp+74]
	mov	[rsp+11], r0
	mov	r0, [rsp+73]
	mov	[rsp+10], r0
	mov	r0, [rsp+72]
	mov	[rsp+9], r0
	mov	r0, rsp
	mul	r0, 4
add	r0, 252
	mov	r1, rsp
	mul	r1, 4
add	r1, 72
	mov	r2, rsp
	mul	r2, 4
add	r2, 36
	call	ryu_dyadic256_quick_mul
	mov	r0, [rsp+71]
	mov	[rsp+80], r0
	mov	r0, [rsp+70]
	mov	r1, [rsp+69]
	mov	r2, [rsp+68]
	mov	r3, [rsp+67]
	mov	[rsp+79], r0
	mov	[rsp+78], r1
	mov	[rsp+77], r2
	mov	[rsp+76], r3
	mov	r0, [rsp+66]
	mov	r1, [rsp+65]
	mov	r2, [rsp+64]
	mov	r3, [rsp+63]
	mov	[rsp+75], r0
	mov	[rsp+74], r1
	mov	[rsp+73], r2
	mov	[rsp+72], r3
	jmp	.LBB124_1
.LBB124_5:
	mov	r0, [rsp+45]
	mov	r1, [rsp+46]
	mov	[rsp+54], r0
	mov	[rsp+55], r1
	mov	r0, [rsp+47]
	mov	r1, [rsp+48]
	mov	r2, [rsp+49]
	mov	r3, [rsp+50]
	mov	[rsp+56], r0
	mov	[rsp+57], r1
	mov	[rsp+58], r2
	mov	[rsp+59], r3
	mov	r0, [rsp+51]
	mov	r1, [rsp+52]
	mov	r2, [rsp+53]
	mov	r3, [rsp+54]
	mov	[rsp+60], r0
	mov	[rsp+61], r1
	mov	[rsp+62], r2
	sub	r3, x1
add	r3, 128
	mov	[rsp+54], r3
	mov	r0, [rsp+55]
	mov	[rsp+1], r0
	mov	r0, [rsp+56]
	mov	[rsp+2], r0
	mov	r0, [rsp+57]
	mov	[rsp+3], r0
	mov	r0, [rsp+58]
	mov	[rsp+4], r0
	mov	r0, [rsp+59]
	mov	[rsp+5], r0
	mov	r0, [rsp+60]
	mov	[rsp+6], r0
	mov	r0, [rsp+61]
	mov	[rsp+7], r0
	mov	r0, [rsp+62]
	mov	[rsp+8], r0
	mov	[rsp], r3
	mov	r0, rsp
	mul	r0, 4
add	r0, 288
	mov	r1, rsp
	mul	r1, 4
	call	ryu_dyadic256_as_mantissa_type
	mov	x5, [rsp+73]
	mov	x7, [rsp+72]
	mov	x4, [rsp+75]
	mov	x3, [rsp+74]
	mov	r1, [rsp+79]
	mov	x2, [rsp+78]
	mov	x1, [rsp+77]
	mov	x6, [rsp+76]
	inline execute store success score r0 vm_regs unless score r1 vm_regs matches 0
	inline execute store success score r2 vm_regs unless score x2 vm_regs matches 0
	add	r2, r0
	jnz	r2, .LBB124_9
	jmp	.LBB124_6
.LBB124_6:
	inline execute store success score r0 vm_regs unless score x6 vm_regs matches 1000000000
	inline execute store success score r2 vm_regs unless score x1 vm_regs matches 0
	add	r2, r0
	jnz	r2, .LBB124_8
	jmp	.LBB124_7
.LBB124_7:
	inline execute store success score r0 vm_regs unless score x5 vm_regs matches 0
	inline execute store success score r2 vm_regs unless score x4 vm_regs matches 0
	add	r2, r0
	inline execute store success score r0 vm_regs unless score x7 vm_regs matches 0
	inline execute store success score r3 vm_regs unless score x3 vm_regs matches 0
	add	r3, r0
	inline execute store success score r0 vm_regs unless score r3 vm_regs matches 0
	inline execute store success score r2 vm_regs unless score r2 vm_regs matches 0
	add	r2, r0
	mov	x1, 0
	mov	x6, 1000000000
	jz	r2, .LBB124_10
	jmp	.LBB124_9
.LBB124_8:
	mov	r0, x6
add	r0, -2147483648
	inline execute store success score r0 vm_regs unless score r0 vm_regs matches -1147483647..
	inline execute store success score r2 vm_regs if score x1 vm_regs matches 0
	mul	r2, r0
	jnz	r2, .LBB124_10
	jmp	.LBB124_9
.LBB124_9:
	mov	r2, 1000000000
	mov	r3, 0
	mov	r0, x2
	call	__udivdi3
	mul	rax, -1000000000
	add	x2, rax
	mov	r2, 1000000000
	mov	r3, 0
	mov	r0, x1
	mov	r1, x2
	call	__udivdi3
	mul	rax, -1000000000
	add	x1, rax
	mov	r0, x6
	div	r0, 512
	mul	r0, 512
	mov	r2, 1000000000
	mov	r3, 0
	mov	r1, x1
	call	__udivdi3
	mul	rax, -1000000000
	add	x6, rax
	mov	x1, 0
.LBB124_10:
	mov	r0, x0
	div	r0, 4
	mov	[r0], x7
	mov	r0, x0
add	r0, 4
	div	r0, 4
	mov	[r0], x5
	mov	r0, x0
add	r0, 8
	mov	r1, x0
add	r1, 12
	div	r1, 4
	mov	[r1], x4
	div	r0, 4
	mov	[r0], x3
	mov	r0, x0
add	r0, 16
add	x0, 20
	div	x0, 4
	mov	[x0], x1
	div	r0, 4
	mov	[r0], x6
	mov	x7, [rsp+81]
	mov	x6, [rsp+82]
	mov	x5, [rsp+83]
	mov	x4, [rsp+84]
	mov	x3, [rsp+85]
	mov	x2, [rsp+86]
	mov	x1, [rsp+87]
	mov	x0, [rsp+88]
add	rsp, 89
	ret
// -- End function
// -- Begin function ryu_dyadic256_quick_mul
ryu_dyadic256_quick_mul:                // @ryu_dyadic256_quick_mul
// %bb.0:
sub	rsp, 72
	mov	[rsp+71], x0
	mov	[rsp+70], x1
	mov	[rsp+69], x2
	mov	[rsp+68], x3
	mov	[rsp+67], x4
	mov	[rsp+66], x5
	mov	[rsp+65], x6
	mov	[rsp+64], x7
	mov	[rsp+63], x8
	mov	[rsp+62], x9
	mov	[rsp+61], x10
	mov	[rsp+60], x11
	mov	[rsp+59], x12
	mov	[rsp+58], x13
	mov	[rsp+57], x14
	mov	[rsp+56], x15
	mov	r3, r1
	div	r3, 4
	mov	r3, [r3]
	mov	r4, r2
	div	r4, 4
	mov	r4, [r4]
	add	r4, r3
	mov	[rsp+39], r0
	mov	[rsp+1], r4
add	r4, 256
	mov	r3, r0
	div	r3, 4
	mov	[rsp], r3
	mov	[r3], r4
	mov	r0, r1
add	r0, 4
	mov	[rsp+46], r2
	mov	rax, r2
	mov	[rsp+31], r2
	mov	[rsp+45], r2
	mov	[rsp+27], r2
	mov	r3, r2
add	r3, 24
	div	r3, 4
	mov	t3, [r3]
	mov	[rsp+51], t3
	mov	t7, r2
add	r2, 32
	div	r2, 4
	mov	t5, [r2]
	div	r0, 4
	mov	t2, [r0]
	mov	r0, r1
add	r0, 8
	div	r0, 4
	mov	t4, [r0]
	mov	r0, r1
add	r0, 12
	mov	r2, r1
add	r2, 16
	div	r2, 4
	mov	t0, [r2]
	div	r0, 4
	mov	t1, [r0]
	mov	r0, r1
add	r0, 20
	div	r0, 4
	mov	r3, t0
	div	r3, 65536
	rem	r3, 65536
	mov	r4, t3
	rem	r4, 65536
	mov	[rsp+55], r4
	mov	r2, r3
	mov	r5, r3
	mov	[rsp+42], r5
	mov	r7, t0
	rem	r7, 65536
	mul	r2, r4
	mov	r3, r7
	mov	r6, r7
	mov	[rsp+41], r6
	mul	r3, r4
	div	r3, 65536
	rem	r3, 65536
	add	r3, r2
	mov	r7, [r0]
	mov	r0, r3
	div	r0, 65536
	rem	r0, 65536
	rem	r3, 65536
	mov	r4, t3
	div	r4, 65536
	rem	r4, 65536
	mov	r2, r6
	mul	r2, r4
	mov	[rsp+43], r4
	add	r2, r3
	div	r2, 65536
	rem	r2, 65536
	add	r2, r0
	mov	r0, r5
	mul	r0, r4
	add	r0, r2
	mov	[rsp+38], r0
	mov	r2, t4
	mov	x14, r2
	div	x14, 65536
	rem	x14, 65536
	mov	r0, r2
	mov	x1, r2
	mul	r0, t5
	mov	[rsp+44], r0
	mov	x3, t2
	mov	x13, t2
	mov	[rsp+32], t2
	mul	t2, t5
	mov	[rsp+21], t2
	mov	r4, t5
	rem	r4, 65536
	mov	[rsp+53], r4
	mov	r2, x14
	mov	x11, x1
	rem	x11, 65536
	mul	r2, r4
	mov	r0, x11
	mul	r0, r4
	div	r0, 65536
	rem	r0, 65536
	add	r0, r2
	mov	[rsp+40], t1
	mov	[rsp+52], t1
	mov	x6, t1
	mov	[rsp+30], t1
	mov	x9, t1
	mul	t1, t5
	mov	[rsp+37], t1
	mov	[rsp+24], t0
	mov	[rsp+25], t0
	mov	x4, t0
	mul	t0, t5
	mov	[rsp+36], t0
	mov	[rsp+28], r7
	mov	[rsp+29], r7
	mov	[rsp+49], r7
	mov	[rsp+50], r7
	mov	[rsp+54], r7
	mov	x15, r7
	mov	t4, r7
	mul	r7, t5
	mov	[rsp+34], r7
add	rax, 8
	div	rax, 4
	mov	r3, [rax]
	mov	r2, r1
add	r2, 24
	div	r2, 4
	mov	r4, r1
add	r1, 32
	div	r1, 4
	mov	x10, [r1]
	mov	r2, [r2]
add	r4, 28
	div	r4, 4
	mov	r1, [r4]
	mov	r4, x10
	mul	r4, t5
	mov	[rsp+35], r4
	mov	[rsp+47], r2
	mov	[rsp+48], r2
	mov	t1, r2
	mov	t2, r2
	mov	t3, r2
	mov	x7, r2
	mov	t0, r2
	mul	r2, t5
	mov	[rsp+33], r2
	mov	r2, x10
	mul	r2, r3
	mov	[rsp+17], r2
	mov	rax, r3
	mov	[rsp+16], r3
	mul	r3, r1
	mov	[rsp+13], r3
	mov	[rsp+10], r1
	mov	[rsp+11], r1
	mov	r5, r1
	mov	x12, r1
	mov	r6, r1
	mov	x2, r1
	mov	t6, r1
	mov	x0, r1
	mul	r1, t5
	mov	[rsp+26], r1
	mov	r1, r0
	rem	r0, 65536
	div	t5, 65536
	rem	t5, 65536
	mov	r2, x11
	mul	r2, t5
	add	r2, r0
add	t7, 28
	div	t7, 4
	mov	t7, [t7]
	div	r1, 65536
	rem	r1, 65536
	div	r2, 65536
	rem	r2, 65536
	add	r2, r1
	mov	r7, x14
	mul	r7, t5
	add	r7, r2
	mov	x5, t7
	rem	x5, 65536
	mov	r1, x3
	div	r1, 65536
	rem	r1, 65536
	rem	x13, 65536
	mov	r0, r1
	mul	r0, x5
	mov	r4, x13
	mul	r4, x5
	div	r4, 65536
	rem	r4, 65536
	add	r4, r0
	mov	x8, [rsp+32]
	mul	x8, t7
	mov	r3, x1
	mul	r3, t7
	mul	x9, t7
	mov	[rsp+9], x9
	mul	x4, t7
	mov	[rsp+8], x4
	mul	t4, t7
	mov	[rsp+23], t4
	mul	t0, t7
	mov	[rsp+22], t0
	mul	x0, t7
	mov	[rsp+32], x0
	mov	r0, [rsp+46]
add	r0, 4
	div	r0, 4
	mov	t4, [r0]
	mov	r0, [rsp+31]
add	r0, 12
	div	r0, 4
	mov	x1, [r0]
	mov	r0, [rsp+45]
add	r0, 16
	mov	r2, [rsp+27]
add	r2, 20
	div	r2, 4
	mov	x4, [r2]
	div	r0, 4
	mov	x3, [r0]
	mov	r0, [rsp+51]
	mov	x0, [rsp+24]
	mul	x0, r0
	mul	x6, x4
	mov	x9, x6
	mov	t0, [rsp+25]
	mul	t0, x4
	mov	x6, [rsp+30]
	mul	x6, r0
	mul	t1, x3
	mov	[rsp+4], t1
	mov	r2, [rsp+49]
	mul	r2, x1
	mov	[rsp+49], r2
	mul	t2, x1
	mov	[rsp+3], t2
	mov	r2, [rsp+50]
	mul	r2, x3
	mov	[rsp+50], r2
	mul	r5, t4
	mov	[rsp+7], r5
	mov	r2, t4
	mov	t2, t4
	mov	t1, x10
	mul	t4, t1
	mov	r5, [rsp+54]
	mul	r5, x4
	mov	[rsp+54], r5
	mov	r5, [rsp+54]
	mul	x15, r0
	mov	[rsp+15], x15
	mul	t3, x4
	mov	[rsp+12], t3
	mul	x7, r0
	mov	[rsp+14], x7
	mul	x12, x1
	mov	[rsp+24], x12
	mul	r6, x3
	mov	[rsp+20], r6
	mov	t3, x1
	mov	[rsp+2], x1
	mul	x1, t1
	mov	[rsp+18], x1
	mov	x10, x3
	mov	[rsp+46], x3
	mul	x3, t1
	mov	[rsp+19], x3
	mul	x2, x4
	mov	[rsp+27], x2
	mul	t6, r0
	mov	[rsp+30], t6
	mov	x3, x4
	mov	r6, x4
	mul	x4, t1
	mov	[rsp+25], x4
	mul	r0, t1
	mov	[rsp+51], r0
	mov	[rsp+5], t1
	mov	x4, t1
	mul	t1, t7
	mov	[rsp+31], t1
	mov	r0, r4
	rem	r4, 65536
	div	t7, 65536
	rem	t7, 65536
	mov	t1, x13
	mul	t1, t7
	mov	[rsp+45], t7
	add	t1, r4
	div	r0, 65536
	rem	r0, 65536
	div	t1, 65536
	rem	t1, 65536
	add	t1, r0
	mov	r0, x14
	mul	r0, x5
	mov	r4, x11
	mul	r4, x5
	div	r4, 65536
	rem	r4, 65536
	add	r4, r0
	mov	r0, r1
	mul	r0, t7
	add	r0, t1
	mov	t1, r4
	rem	r4, 65536
	mul	x11, t7
	add	x11, r4
	div	t1, 65536
	rem	t1, 65536
	div	x11, 65536
	rem	x11, 65536
	add	x11, t1
	mul	x14, t7
	add	x14, x11
	add	r3, r0
add	r0, -2147483648
	mov	x12, [rsp+21]
	add	x12, r3
	mov	t1, r3
add	t1, -2147483648
	inline execute store success score r3 vm_regs if score t1 vm_regs < r0 vm_regs
	add	r3, x14
	mov	r0, r1
	mov	r4, [rsp+53]
	mul	r0, r4
	mov	x2, x13
	mul	x2, r4
	div	x2, 65536
	rem	x2, 65536
	add	x2, r0
	mov	r4, r3
	mov	r0, [rsp+44]
	add	r3, r0
	mov	r0, x2
	rem	x2, 65536
	mov	[rsp+6], t5
	mul	x13, t5
	add	x13, x2
	div	r0, 65536
	rem	r0, 65536
	div	x13, 65536
	rem	x13, 65536
	add	x13, r0
	mul	r1, t5
	add	r1, x13
	rem	x3, 65536
	mov	t6, [rsp+40]
	div	t6, 65536
	rem	t6, 65536
	mov	x14, [rsp+52]
	rem	x14, 65536
	mov	r0, t6
	mul	r0, x3
	mov	x2, x14
	mul	x2, x3
	div	x2, 65536
	rem	x2, 65536
	add	x2, r0
	mov	r5, x12
add	r5, -2147483648
	inline execute store success score t1 vm_regs if score r5 vm_regs < t1 vm_regs
	add	t1, r1
	mov	x7, x2
	rem	x2, 65536
	div	r6, 65536
	rem	r6, 65536
	mov	x13, x14
	mul	x13, r6
	mov	[rsp+40], r6
	add	x13, x2
	div	x7, 65536
	rem	x7, 65536
	div	x13, 65536
	rem	x13, 65536
	add	x13, x7
	mov	r0, [rsp+42]
	mov	x2, r0
	mul	x2, x3
	mov	x15, [rsp+41]
	mov	x7, x15
	mul	x7, x3
	div	x7, 65536
	rem	x7, 65536
	add	x7, x2
	mov	x2, t6
	mul	x2, r6
	add	x2, x13
	mov	x13, x7
	rem	x7, 65536
	mul	x15, r6
	add	x15, x7
	div	x13, 65536
	rem	x13, 65536
	div	x15, 65536
	rem	x15, 65536
	add	x15, x13
	mov	x7, r0
	mul	x7, r6
	add	x7, x15
	add	t0, x2
add	x2, -2147483648
	add	x6, t0
	mov	x15, t0
add	x15, -2147483648
	inline execute store success score x13 vm_regs if score x15 vm_regs < x2 vm_regs
	add	x13, x7
add	r4, -2147483648
	add	t1, r3
add	r3, -2147483648
	inline execute store success score x2 vm_regs if score r3 vm_regs < r4 vm_regs
	add	x2, r7
	mov	r1, x13
	add	x13, x0
	mov	r4, t6
	mov	r0, [rsp+55]
	mul	r4, r0
	mov	[rsp+52], x14
	mov	x7, x14
	mul	x7, r0
	div	x7, 65536
	rem	x7, 65536
	add	x7, r4
	mov	r4, x13
	add	x13, t1
	mov	r7, t1
add	r7, -2147483648
	inline execute store success score r3 vm_regs if score r7 vm_regs < r3 vm_regs
	add	r3, x2
	mov	t1, x7
	rem	x7, 65536
	mov	x2, x14
	mov	t0, [rsp+43]
	mul	x2, t0
	add	x2, x7
	div	t1, 65536
	rem	t1, 65536
	div	x2, 65536
	rem	x2, 65536
	add	x2, t1
	mov	r0, t6
	mul	r0, t0
	add	x9, x8
	mov	[rsp+44], x9
	add	r0, x2
add	x9, -2147483648
add	x8, -2147483648
	inline execute store success score t1 vm_regs if score x9 vm_regs < x8 vm_regs
	mov	x11, x12
	mov	x7, x11
	add	x7, t1
	add	x7, x6
add	x6, -2147483648
	inline execute store success score x2 vm_regs if score x6 vm_regs < x15 vm_regs
	add	x2, r0
add	r1, -2147483648
add	r4, -2147483648
	inline execute store success score r0 vm_regs if score r4 vm_regs < r1 vm_regs
	mov	r1, [rsp+38]
	add	r0, r1
	add	r0, r3
	mov	r1, x13
add	r1, -2147483648
	inline execute store success score r4 vm_regs if score r1 vm_regs < r4 vm_regs
	add	r4, r0
	add	x13, x2
	mov	r0, x7
add	r0, -2147483648
	inline execute store success score r0 vm_regs if score r0 vm_regs < r5 vm_regs
	inline execute store success score r5 vm_regs if score x7 vm_regs = x11 vm_regs
	sub	t1, r0
	mul	t1, r5
	add	t1, r0
	rem	t3, 65536
	mov	x0, [rsp+28]
	div	x0, 65536
	rem	x0, 65536
	mov	x9, [rsp+29]
	rem	x9, 65536
	mov	r0, x0
	mul	r0, t3
	mov	r5, x9
	mul	r5, t3
	div	r5, 65536
	rem	r5, 65536
	add	r5, r0
	add	t1, x13
	mov	r0, x13
add	r0, -2147483648
	inline execute store success score x11 vm_regs if score r0 vm_regs < r1 vm_regs
	add	x11, r4
	mov	r1, r5
	rem	r5, 65536
	mov	x1, [rsp+2]
	div	x1, 65536
	rem	x1, 65536
	mov	r4, x9
	mul	r4, x1
	add	r4, r5
	div	r1, 65536
	rem	r1, 65536
	div	r4, 65536
	rem	r4, 65536
	add	r4, r1
	mov	t5, [rsp+47]
	div	t5, 65536
	rem	t5, 65536
	mov	r6, [rsp+48]
	rem	r6, 65536
	mov	r1, t5
	mov	t7, t5
	mul	r1, t3
	mov	r5, r6
	mov	x8, r6
	mul	r5, t3
	div	r5, 65536
	rem	r5, 65536
	add	r5, r1
	mov	r1, x0
	mul	r1, x1
	add	r1, r4
	mov	r4, r5
	rem	r5, 65536
	mov	x2, x8
	mul	x2, x1
	add	x2, r5
	div	r4, 65536
	rem	r4, 65536
	div	x2, 65536
	rem	x2, 65536
	add	x2, r4
	mov	r4, t7
	mul	r4, x1
	add	r4, x2
	mov	r5, [rsp+3]
	add	r5, r1
add	r1, -2147483648
	mov	r6, [rsp+50]
	add	r6, r5
add	r5, -2147483648
	inline execute store success score t0 vm_regs if score r5 vm_regs < r1 vm_regs
	add	t0, r4
	rem	x10, 65536
	mov	r1, x0
	mul	r1, x10
	mov	r4, x9
	mul	r4, x10
	div	r4, 65536
	rem	r4, 65536
	add	r4, r1
	mov	t5, [rsp+46]
	div	t5, 65536
	rem	t5, 65536
	mov	r1, r4
	rem	r4, 65536
	mov	x2, x9
	mul	x2, t5
	mov	x6, t5
	add	x2, r4
	div	r1, 65536
	rem	r1, 65536
	div	x2, 65536
	rem	x2, 65536
	add	x2, r1
	mov	r1, x0
	mul	r1, x6
	add	r1, x2
	mov	x2, t0
	mov	r4, [rsp+4]
	add	t0, r4
	mov	x15, r6
	mov	t5, r6
add	x15, -2147483648
	inline execute store success score r4 vm_regs if score x15 vm_regs < r5 vm_regs
	add	r4, r1
	mov	r5, t0
	add	t0, r4
	inline execute store success score r1 vm_regs if score x11 vm_regs = r3 vm_regs
add	r3, -2147483648
	mov	x13, x11
add	x13, -2147483648
	inline execute store success score r3 vm_regs if score x13 vm_regs < r3 vm_regs
	inline execute store success score r6 vm_regs if score r0 vm_regs < r7 vm_regs
	sub	r6, r3
	mul	r6, r1
	mov	r4, t0
	add	t0, t1
add	t1, -2147483648
	inline execute store success score x14 vm_regs if score t1 vm_regs < r0 vm_regs
	add	x11, x14
	add	r6, r3
	mov	r1, x11
add	r1, -2147483648
	inline execute store success score r3 vm_regs if score r1 vm_regs < x13 vm_regs
	inline execute store success score r1 vm_regs if score t1 vm_regs >= r0 vm_regs
	sub	x14, r3
	mul	r1, x14
	add	r1, r3
	mov	[rsp+47], t7
	mov	r0, t7
	mul	r0, x10
	mov	[rsp+48], x8
	mov	r3, x8
	mul	r3, x10
	div	r3, 65536
	rem	r3, 65536
	add	r3, r0
	mov	t1, r1
	add	r1, r6
	mov	r0, r3
	rem	r3, 65536
	mov	r6, x8
	mov	[rsp+46], x6
	mul	r6, x6
	add	r6, r3
	div	r0, 65536
	rem	r0, 65536
	div	r6, 65536
	rem	r6, 65536
	add	r6, r0
	mov	r0, t7
	mul	r0, x6
	add	r0, r6
add	x2, -2147483648
add	r5, -2147483648
	inline execute store success score r6 vm_regs if score r5 vm_regs < x2 vm_regs
	mov	r3, [rsp+44]
	mov	r7, [rsp+49]
	add	r3, r7
	mov	[rsp+44], r3
	add	r6, r0
	mov	r0, r3
add	r0, -2147483648
add	r7, -2147483648
	inline execute store success score r0 vm_regs if score r0 vm_regs < r7 vm_regs
	mov	r7, t5
	add	x7, r7
add	r4, -2147483648
	inline execute store success score r3 vm_regs if score r4 vm_regs < r5 vm_regs
	add	x7, r0
	add	r3, r6
	mov	r5, x7
add	r5, -2147483648
	inline execute store success score r5 vm_regs if score r5 vm_regs < x15 vm_regs
	inline execute store success score r6 vm_regs if score x7 vm_regs = r7 vm_regs
	sub	r0, r5
	mul	r0, r6
	rem	r2, 65536
	mov	x6, [rsp+10]
	div	x6, 65536
	rem	x6, 65536
	mov	t5, [rsp+11]
	rem	t5, 65536
	mov	r6, x6
	mul	r6, r2
	mov	x2, t5
	mul	x2, r2
	div	x2, 65536
	rem	x2, 65536
	add	x2, r6
	add	r0, r5
	mov	r5, x2
	rem	x2, 65536
	div	t2, 65536
	rem	t2, 65536
	mov	r6, t5
	mul	r6, t2
	add	r6, x2
	div	r5, 65536
	rem	r5, 65536
	div	r6, 65536
	rem	r6, 65536
	add	r6, r5
	mov	t7, [rsp+5]
	div	t7, 65536
	rem	t7, 65536
	rem	x4, 65536
	mov	r5, t7
	mul	r5, r2
	mul	r2, x4
	div	r2, 65536
	rem	r2, 65536
	add	r2, r5
	mov	r5, x6
	mul	r5, t2
	add	r5, r6
	mov	r6, r2
	rem	r2, 65536
	mov	x2, x4
	mul	x2, t2
	add	x2, r2
	div	r6, 65536
	rem	r6, 65536
	div	x2, 65536
	rem	x2, 65536
	add	x2, r6
	mul	t2, t7
	add	t2, x2
	add	t4, r5
add	r5, -2147483648
	mov	x8, [rsp+13]
	add	x8, t4
add	t4, -2147483648
	inline execute store success score r5 vm_regs if score t4 vm_regs < r5 vm_regs
	add	r5, t2
	rem	rax, 65536
	mov	x15, t7
	mul	x15, rax
	mov	r6, x4
	mul	r6, rax
	mov	r2, x6
	mul	r2, rax
	mul	rax, t5
	div	rax, 65536
	rem	rax, 65536
	add	rax, r2
	mov	r7, [rsp+16]
	div	r7, 65536
	rem	r7, 65536
	mov	r2, rax
	rem	rax, 65536
	mov	t2, t5
	mul	t2, r7
	add	t2, rax
	div	r2, 65536
	rem	r2, 65536
	div	t2, 65536
	rem	t2, 65536
	add	t2, r2
	mov	x13, x4
	mul	x13, r7
	mov	x2, t7
	mul	x2, r7
	mul	r7, x6
	add	r7, t2
	mov	rax, r7
	mov	t2, r5
	mov	r2, [rsp+17]
	add	r5, r2
	mov	r2, -1
	sub	r2, x7
	mov	r7, x8
	inline execute store success score x12 vm_regs if score r7 vm_regs = r2 vm_regs
add	r7, -2147483648
	inline execute store success score t4 vm_regs if score r7 vm_regs < t4 vm_regs
	add	t4, rax
	mov	x8, r5
	add	r5, t4
	add	x11, r3
	add	r0, t0
add	t0, -2147483648
	inline execute store success score t4 vm_regs if score t0 vm_regs < r4 vm_regs
	add	x11, t4
	inline execute store success score r4 vm_regs if score x11 vm_regs = r3 vm_regs
add	r3, -2147483648
	mov	x14, x11
add	x14, -2147483648
	inline execute store success score r3 vm_regs if score x14 vm_regs < r3 vm_regs
	sub	t4, r3
	mul	t4, r4
	mov	r4, r5
	add	r5, r0
add	r0, -2147483648
	inline execute store success score r2 vm_regs if score r0 vm_regs < t0 vm_regs
	add	x11, r2
	add	t4, r3
	mov	r3, x11
add	r3, -2147483648
	inline execute store success score x14 vm_regs if score r3 vm_regs < x14 vm_regs
	inline execute store success score r3 vm_regs if score r0 vm_regs >= t0 vm_regs
	sub	r2, x14
	mul	r3, r2
	add	r3, x14
	div	r6, 65536
	rem	r6, 65536
	add	r6, x15
add	t1, -2147483648
	add	t4, r1
add	r1, -2147483648
	inline execute store success score r0 vm_regs if score r1 vm_regs < t1 vm_regs
	add	r3, t4
add	t4, -2147483648
	inline execute store success score r2 vm_regs if score t4 vm_regs < r1 vm_regs
	add	r2, r0
	mov	r0, r6
	rem	r6, 65536
	add	x13, r6
	div	r0, 65536
	rem	r0, 65536
	div	x13, 65536
	rem	x13, 65536
	add	x13, r0
	add	x2, x13
add	t2, -2147483648
add	x8, -2147483648
	inline execute store success score r0 vm_regs if score x8 vm_regs < t2 vm_regs
	add	r0, x2
add	r4, -2147483648
	inline execute store success score r6 vm_regs if score r4 vm_regs < x8 vm_regs
	add	r6, r0
	mov	r0, x7
	div	r0, 1073741824
	div	r0, 2
	mul	r0, -2147483648
	mov	r1, x7
	sub	r1, r0
	add	r1, r1
	sub	x7, r1
add	x7, 2147483647
	inline execute store success score r0 vm_regs if score r7 vm_regs > x7 vm_regs
	mov	t0, [rsp+44]
	mov	r1, t0
	div	r1, 1073741824
	div	r1, 2
	mul	r1, -2147483648
	mov	r7, t0
	sub	r7, r1
	add	r7, r7
	sub	t0, r7
add	t0, 2147483647
	mov	r1, [rsp+7]
add	r1, -2147483648
	inline execute store success score r1 vm_regs if score r1 vm_regs > t0 vm_regs
	sub	r1, r0
	mul	x12, r1
	add	x12, r0
	add	x11, r6
	add	x12, r5
add	r5, -2147483648
	inline execute store success score r1 vm_regs if score r5 vm_regs < r4 vm_regs
	add	x11, r1
	inline execute store success score r0 vm_regs if score x11 vm_regs = r6 vm_regs
add	r6, -2147483648
	mov	r7, x11
add	r7, -2147483648
	inline execute store success score r4 vm_regs if score r7 vm_regs < r6 vm_regs
	sub	r1, r4
	mul	r1, r0
	add	r1, r4
	add	r1, r3
add	r3, -2147483648
	inline execute store success score r4 vm_regs if score r3 vm_regs < t4 vm_regs
	mov	r0, x12
add	r0, -2147483648
	inline execute store success score r6 vm_regs if score r0 vm_regs < r5 vm_regs
	add	x11, r6
	add	r4, r2
	mov	r2, x11
add	r2, -2147483648
	inline execute store success score r2 vm_regs if score r2 vm_regs < r7 vm_regs
	inline execute store success score r5 vm_regs if score r0 vm_regs >= r5 vm_regs
	sub	r6, r2
	mul	r5, r6
	mov	r0, t6
	mul	r0, x5
	mov	r7, [rsp+52]
	mov	r6, r7
	mul	r6, x5
	div	r6, 65536
	rem	r6, 65536
	add	r6, r0
	add	r5, r2
	mov	r0, r6
	rem	r6, 65536
	mov	r2, r7
	mov	x14, [rsp+45]
	mul	r2, x14
	add	r2, r6
	div	r0, 65536
	rem	r0, 65536
	div	r2, 65536
	rem	r2, 65536
	add	r2, r0
	mov	r0, t6
	mov	x13, [rsp+53]
	mul	r0, x13
	mov	r6, r7
	mul	r6, x13
	div	r6, 65536
	rem	r6, 65536
	add	r6, r0
	mov	r0, t6
	mul	r0, x14
	add	r0, r2
	mov	r2, r6
	rem	r6, 65536
	mov	x15, [rsp+6]
	mul	r7, x15
	add	r7, r6
	div	r2, 65536
	rem	r2, 65536
	div	r7, 65536
	rem	r7, 65536
	add	r7, r2
	mov	t0, [rsp+42]
	mov	r2, t0
	mul	r2, x5
	mov	t1, [rsp+41]
	mov	r6, t1
	mul	r6, x5
	div	r6, 65536
	rem	r6, 65536
	add	r6, r2
	mul	t6, x15
	add	t6, r7
	mov	r2, r6
	rem	r6, 65536
	mov	r7, t1
	mov	t2, t1
	mul	r7, x14
	add	r7, r6
	div	r2, 65536
	rem	r2, 65536
	div	r7, 65536
	rem	r7, 65536
	add	r7, r2
	mov	r2, t0
	mov	t1, t0
	mul	r2, x14
	add	r2, r7
	mov	t0, [rsp+8]
	add	t0, r0
add	r0, -2147483648
	mov	r6, t0
add	r6, -2147483648
	inline execute store success score r0 vm_regs if score r6 vm_regs < r0 vm_regs
	add	r0, r2
	mov	r2, [rsp+37]
	add	t0, r2
	mov	r2, r0
	mov	r7, [rsp+36]
	add	r0, r7
	mov	r7, t0
	mov	t4, t0
add	r7, -2147483648
	inline execute store success score r6 vm_regs if score r7 vm_regs < r6 vm_regs
	add	r6, t6
	mov	t0, r0
	add	r0, r6
	add	r5, r1
add	r1, -2147483648
	inline execute store success score r3 vm_regs if score r1 vm_regs < r3 vm_regs
	add	r3, r4
	mov	r4, r0
	add	r0, r5
add	r5, -2147483648
	inline execute store success score x8 vm_regs if score r5 vm_regs < r1 vm_regs
	mov	r1, t1
	mul	r1, x13
	mov	r6, t2
	mov	r5, r6
	mul	r5, x13
	div	r5, 65536
	rem	r5, 65536
	add	r5, r1
	add	x8, r3
	mov	r1, r5
	rem	r5, 65536
	mul	r6, x15
	add	r6, r5
	div	r1, 65536
	rem	r1, 65536
	div	r6, 65536
	rem	r6, 65536
	mov	r3, [rsp+9]
	add	x12, r3
	add	r6, r1
	mov	r1, x12
add	r1, -2147483648
add	r3, -2147483648
	inline execute store success score r1 vm_regs if score r1 vm_regs < r3 vm_regs
	add	x11, t4
	mov	r3, t1
	mul	r3, x15
	add	x11, r1
	add	r3, r6
	mov	r6, r3
	mov	r3, x11
add	r3, -2147483648
	inline execute store success score r3 vm_regs if score r3 vm_regs < r7 vm_regs
	inline execute store success score r5 vm_regs if score x11 vm_regs = t4 vm_regs
	sub	r1, r3
	mul	r1, r5
	add	r1, r3
add	r2, -2147483648
add	t0, -2147483648
	inline execute store success score r2 vm_regs if score t0 vm_regs < r2 vm_regs
	add	r2, r6
add	r4, -2147483648
	inline execute store success score r6 vm_regs if score r4 vm_regs < t0 vm_regs
	add	r6, r2
	mov	r2, x0
	mul	r2, x3
	mov	t0, x9
	mul	t0, x3
	div	t0, 65536
	rem	t0, 65536
	add	t0, r2
	add	x8, r6
	mov	r3, r0
add	r3, -2147483648
	inline execute store success score x13 vm_regs if score r3 vm_regs < r4 vm_regs
	add	x8, x13
	inline execute store success score r2 vm_regs if score x8 vm_regs = r6 vm_regs
add	r6, -2147483648
	mov	r5, x8
add	r5, -2147483648
	inline execute store success score r6 vm_regs if score r5 vm_regs < r6 vm_regs
	sub	x13, r6
	mul	x13, r2
	mov	r2, t0
	rem	t0, 65536
	mov	r4, x9
	mov	rax, [rsp+40]
	mul	r4, rax
	add	r4, t0
	div	r2, 65536
	rem	r2, 65536
	div	r4, 65536
	rem	r4, 65536
	add	r4, r2
	mov	r2, x0
	mov	x7, [rsp+55]
	mul	r2, x7
	mov	t0, x9
	mul	t0, x7
	mov	x14, x7
	div	t0, 65536
	rem	t0, 65536
	add	t0, r2
	mov	r2, x0
	mul	r2, rax
	mov	t4, rax
	add	r2, r4
	mov	r4, t0
	rem	t0, 65536
	mov	t1, x9
	mov	x2, [rsp+43]
	mul	t1, x2
	add	t1, t0
	div	r4, 65536
	rem	r4, 65536
	div	t1, 65536
	rem	t1, 65536
	add	t1, r4
	mov	rax, [rsp+47]
	mov	r4, rax
	mul	r4, x3
	mov	r7, [rsp+48]
	mov	t0, r7
	mul	t0, x3
	div	t0, 65536
	rem	t0, 65536
	add	t0, r4
	mov	t2, x0
	mul	t2, x2
	add	t2, t1
	mov	r4, t0
	rem	t0, 65536
	mov	t1, r7
	mov	x7, r7
	mul	t1, t4
	add	t1, t0
	div	r4, 65536
	rem	r4, 65536
	div	t1, 65536
	rem	t1, 65536
	add	t1, r4
	mov	t0, rax
	mul	t0, t4
	add	t0, t1
	mov	t6, [rsp+12]
	add	t6, r2
add	r2, -2147483648
	mov	t1, t6
add	t1, -2147483648
	inline execute store success score r4 vm_regs if score t1 vm_regs < r2 vm_regs
	add	r4, t0
	mov	r2, [rsp+15]
	add	t6, r2
	mov	r2, r4
	mov	t0, [rsp+14]
	add	r4, t0
	mov	t4, t6
add	t4, -2147483648
	inline execute store success score t0 vm_regs if score t4 vm_regs < t1 vm_regs
	add	t0, t2
	mov	t1, r4
	add	r4, t0
	add	r0, r1
	mov	r1, r4
	add	r4, r0
add	r0, -2147483648
	inline execute store success score t2 vm_regs if score r0 vm_regs < r3 vm_regs
	add	x8, t2
	add	x13, r6
	mov	r6, x8
add	r6, -2147483648
	inline execute store success score r5 vm_regs if score r6 vm_regs < r5 vm_regs
	inline execute store success score t0 vm_regs if score r0 vm_regs >= r3 vm_regs
	sub	t2, r5
	mul	t0, t2
	mov	r0, rax
	mul	r0, x14
	mov	r3, x7
	mul	r3, x14
	div	r3, 65536
	rem	r3, 65536
	add	r3, r0
	add	t0, r5
	mov	r0, r3
	rem	r3, 65536
	mov	r5, x7
	mov	x14, x7
	mul	r5, x2
	add	r5, r3
	div	r0, 65536
	rem	r0, 65536
	div	r5, 65536
	rem	r5, 65536
	mov	r3, [rsp+54]
	add	x12, r3
	add	r5, r0
	mov	r0, x12
add	r0, -2147483648
add	r3, -2147483648
	inline execute store success score r3 vm_regs if score r0 vm_regs < r3 vm_regs
	add	x11, t6
	mov	r0, rax
	mul	r0, x2
	add	x11, r3
	add	r0, r5
	mov	r5, x11
add	r5, -2147483648
	inline execute store success score r5 vm_regs if score r5 vm_regs < t4 vm_regs
	inline execute store success score r6 vm_regs if score x11 vm_regs = t6 vm_regs
	sub	r3, r5
	mul	r3, r6
	add	r3, r5
add	r2, -2147483648
add	t1, -2147483648
	inline execute store success score r2 vm_regs if score t1 vm_regs < r2 vm_regs
	add	r2, r0
add	r1, -2147483648
	inline execute store success score t1 vm_regs if score r1 vm_regs < t1 vm_regs
	add	t1, r2
	mov	r0, x6
	mul	r0, t3
	mov	r2, t5
	mul	r2, t3
	div	r2, 65536
	rem	r2, 65536
	add	r2, r0
	add	x8, t1
	mov	r5, r4
add	r5, -2147483648
	inline execute store success score r7 vm_regs if score r5 vm_regs < r1 vm_regs
	add	x8, r7
	inline execute store success score r1 vm_regs if score x8 vm_regs = t1 vm_regs
add	t1, -2147483648
	mov	r6, x8
add	r6, -2147483648
	inline execute store success score t1 vm_regs if score r6 vm_regs < t1 vm_regs
	sub	r7, t1
	mul	r7, r1
	mov	r1, r2
	rem	r2, 65536
	mov	t2, t5
	mul	t2, x1
	add	t2, r2
	div	r1, 65536
	rem	r1, 65536
	div	t2, 65536
	rem	t2, 65536
	add	t2, r1
	mov	r1, x6
	mul	r1, x10
	mov	r2, t5
	mul	r2, x10
	div	r2, 65536
	rem	r2, 65536
	add	r2, r1
	mov	r1, x6
	mul	r1, x1
	add	r1, t2
	mov	t2, r2
	rem	r2, 65536
	mov	t4, t5
	mov	r0, [rsp+46]
	mul	t4, r0
	add	t4, r2
	div	t2, 65536
	rem	t2, 65536
	div	t4, 65536
	rem	t4, 65536
	add	t4, t2
	mov	r2, t7
	mul	r2, t3
	mul	t3, x4
	div	t3, 65536
	rem	t3, 65536
	add	t3, r2
	mov	r2, x6
	mul	r2, r0
	add	r2, t4
	mov	t2, t3
	rem	t3, 65536
	mov	t4, x4
	mul	t4, x1
	add	t4, t3
	div	t2, 65536
	rem	t2, 65536
	div	t4, 65536
	rem	t4, 65536
	add	t4, t2
	mul	x1, t7
	add	x1, t4
	mov	t6, [rsp+18]
	add	t6, r1
add	r1, -2147483648
	mov	t2, t6
add	t2, -2147483648
	inline execute store success score r1 vm_regs if score t2 vm_regs < r1 vm_regs
	add	r1, x1
	mov	t3, [rsp+20]
	add	t6, t3
	mov	t3, r1
	mov	t4, [rsp+19]
	add	r1, t4
	mov	t4, t6
add	t4, -2147483648
	inline execute store success score t2 vm_regs if score t4 vm_regs < t2 vm_regs
	add	t2, r2
	mov	r2, r1
	add	r1, t2
	add	r4, r3
	mov	r3, r1
	add	r1, r4
add	r4, -2147483648
	inline execute store success score t2 vm_regs if score r4 vm_regs < r5 vm_regs
	add	x8, t2
	add	r7, t1
	mov	t1, x8
add	t1, -2147483648
	inline execute store success score r6 vm_regs if score t1 vm_regs < r6 vm_regs
	inline execute store success score r4 vm_regs if score r4 vm_regs >= r5 vm_regs
	sub	t2, r6
	mul	r4, t2
	mov	r5, t7
	mul	r5, x10
	mul	x10, x4
	div	x10, 65536
	rem	x10, 65536
	add	x10, r5
	add	r4, r6
	mov	r5, x10
	rem	x10, 65536
	mov	r6, x4
	mul	r6, r0
	add	r6, x10
	div	r5, 65536
	rem	r5, 65536
	div	r6, 65536
	rem	r6, 65536
	mov	t1, [rsp+24]
	add	x12, t1
	add	r6, r5
	mov	r5, x12
add	r5, -2147483648
add	t1, -2147483648
	inline execute store success score r5 vm_regs if score r5 vm_regs < t1 vm_regs
	add	x11, t6
	mul	r0, t7
	add	x11, r5
	add	r0, r6
	mov	r6, x11
add	r6, -2147483648
	inline execute store success score r6 vm_regs if score r6 vm_regs < t4 vm_regs
	inline execute store success score t1 vm_regs if score x11 vm_regs = t6 vm_regs
	sub	r5, r6
	mul	r5, t1
	add	r5, r6
add	t3, -2147483648
add	r2, -2147483648
	inline execute store success score r6 vm_regs if score r2 vm_regs < t3 vm_regs
	add	r6, r0
add	r3, -2147483648
	inline execute store success score r2 vm_regs if score r3 vm_regs < r2 vm_regs
	add	r2, r6
	mov	r6, r1
	add	r1, r5
	add	x8, r2
add	r6, -2147483648
	inline execute store success score t3 vm_regs if score r6 vm_regs < r3 vm_regs
	add	x8, t3
	inline execute store success score r3 vm_regs if score x8 vm_regs = r2 vm_regs
add	r2, -2147483648
	mov	r5, x8
add	r5, -2147483648
	inline execute store success score r2 vm_regs if score r5 vm_regs < r2 vm_regs
	sub	t3, r2
	mul	t3, r3
	mov	r3, r1
add	r3, -2147483648
	inline execute store success score t1 vm_regs if score r3 vm_regs < r6 vm_regs
	add	x8, t1
	add	t3, r2
	mov	r2, x8
add	r2, -2147483648
	inline execute store success score r2 vm_regs if score r2 vm_regs < r5 vm_regs
	inline execute store success score t4 vm_regs if score r3 vm_regs >= r6 vm_regs
	sub	t1, r2
	mul	t4, t1
	mov	r3, x0
	mul	r3, x5
	mov	r5, x9
	mul	r5, x5
	div	r5, 65536
	rem	r5, 65536
	add	r5, r3
	add	t4, r2
	mov	r2, r5
	rem	r5, 65536
	mov	r3, x9
	mov	r0, [rsp+45]
	mul	r3, r0
	add	r3, r5
	div	r2, 65536
	rem	r2, 65536
	div	r3, 65536
	rem	r3, 65536
	add	r3, r2
	mov	r2, x0
	mov	x7, [rsp+53]
	mul	r2, x7
	mov	r5, x9
	mul	r5, x7
	div	r5, 65536
	rem	r5, 65536
	add	r5, r2
	mov	r2, x0
	mul	r2, r0
	add	r2, r3
	mov	r3, r5
	rem	r5, 65536
	mul	x9, x15
	add	x9, r5
	div	r3, 65536
	rem	r3, 65536
	div	x9, 65536
	rem	x9, 65536
	add	x9, r3
	mov	r3, rax
	mul	r3, x5
	mov	r5, x14
	mul	r5, x5
	div	r5, 65536
	rem	r5, 65536
	add	r5, r3
	mul	x0, x15
	add	x0, x9
	mov	r3, r5
	rem	r5, 65536
	mov	r6, x14
	mul	r6, r0
	add	r6, r5
	div	r3, 65536
	rem	r3, 65536
	div	r6, 65536
	rem	r6, 65536
	add	r6, r3
	mov	r3, rax
	mov	x10, rax
	mul	r3, r0
	add	r3, r6
	mov	r6, [rsp+22]
	add	r6, r2
add	r2, -2147483648
	mov	r5, r6
add	r5, -2147483648
	inline execute store success score t6 vm_regs if score r5 vm_regs < r2 vm_regs
	add	t6, r3
	mov	r3, [rsp+23]
	add	r1, r3
	mov	r2, [rsp+34]
	add	r6, r2
	mov	r2, r1
add	r2, -2147483648
add	r3, -2147483648
	inline execute store success score t1 vm_regs if score r2 vm_regs < r3 vm_regs
	add	x8, r6
	mov	r2, r6
add	r2, -2147483648
	inline execute store success score r5 vm_regs if score r2 vm_regs < r5 vm_regs
	add	x8, t1
	add	r5, x0
	mov	r3, x8
add	r3, -2147483648
	inline execute store success score r2 vm_regs if score r3 vm_regs < r2 vm_regs
	inline execute store success score r3 vm_regs if score x8 vm_regs = r6 vm_regs
	sub	t1, r2
	mul	t1, r3
	mov	r3, x6
	mul	r3, x3
	mov	r6, t5
	mul	r6, x3
	div	r6, 65536
	rem	r6, 65536
	add	r6, r3
	add	t1, r2
	mov	r2, r6
	rem	r6, 65536
	mov	r3, t5
	mov	rax, [rsp+40]
	mul	r3, rax
	add	r3, r6
	div	r2, 65536
	rem	r2, 65536
	div	r3, 65536
	rem	r3, 65536
	add	r3, r2
	mov	r2, x6
	mov	r0, [rsp+55]
	mul	r2, r0
	mov	r6, t5
	mul	r6, r0
	div	r6, 65536
	rem	r6, 65536
	add	r6, r2
	mov	r2, x6
	mul	r2, rax
	add	r2, r3
	mov	r3, r6
	rem	r6, 65536
	mov	t2, t5
	mov	x9, x2
	mul	t2, x9
	add	t2, r6
	div	r3, 65536
	rem	r3, 65536
	div	t2, 65536
	rem	t2, 65536
	add	t2, r3
	mov	r3, t7
	mul	r3, x3
	mul	x3, x4
	div	x3, 65536
	rem	x3, 65536
	add	x3, r3
	mov	r6, x6
	mul	r6, x9
	add	r6, t2
	mov	r3, x3
	rem	x3, 65536
	mov	t2, x4
	mul	t2, rax
	add	t2, x3
	mov	x3, [rsp+39]
	div	r3, 65536
	rem	r3, 65536
	div	t2, 65536
	rem	t2, 65536
	add	t2, r3
	mov	r3, rax
	mul	r3, t7
	add	r3, t2
	mov	t2, r3
	mov	rax, [rsp+25]
	add	rax, r2
add	r2, -2147483648
	mov	r3, rax
add	r3, -2147483648
	inline execute store success score x0 vm_regs if score r3 vm_regs < r2 vm_regs
	add	x0, t2
	mov	t2, [rsp+27]
	add	r1, t2
	mov	r2, [rsp+30]
	add	rax, r2
	mov	r2, r1
add	r2, -2147483648
add	t2, -2147483648
	inline execute store success score t2 vm_regs if score r2 vm_regs < t2 vm_regs
	add	x8, rax
	mov	r2, rax
add	r2, -2147483648
	inline execute store success score r3 vm_regs if score r2 vm_regs < r3 vm_regs
	add	x8, t2
	add	r3, r6
	mov	r6, x8
add	r6, -2147483648
	inline execute store success score r2 vm_regs if score r6 vm_regs < r2 vm_regs
	inline execute store success score r6 vm_regs if score x8 vm_regs = rax vm_regs
	sub	t2, r2
	mul	t2, r6
	mov	r6, t7
	mul	r6, x7
	mov	x1, x4
	mul	x1, x7
	div	x1, 65536
	rem	x1, 65536
	add	x1, r6
	add	t2, r2
	mov	r2, x1
	rem	x1, 65536
	mov	x2, x4
	mul	x2, x15
	add	x2, x1
	div	r2, 65536
	rem	r2, 65536
	div	x2, 65536
	rem	x2, 65536
	add	x2, r2
	mov	r2, x10
	mul	r2, x7
	mov	x1, x14
	mul	x1, x7
	div	x1, 65536
	rem	x1, 65536
	add	x1, r2
	mov	r6, t7
	mul	r6, x15
	add	r6, x2
	mov	r2, x1
	rem	x1, 65536
	mov	x2, x15
	mul	x14, x2
	add	x14, x1
	mov	x1, t0
	add	t0, x13
	div	r2, 65536
	rem	r2, 65536
	div	x14, 65536
	rem	x14, 65536
	add	x14, r2
	mov	r2, t0
	add	t0, r7
	mul	x10, x2
	add	x10, x14
	mov	r0, t0
	add	t0, r4
add	x1, -2147483648
add	r2, -2147483648
	inline execute store success score r4 vm_regs if score r2 vm_regs < x1 vm_regs
add	r0, -2147483648
	inline execute store success score r2 vm_regs if score r0 vm_regs < r2 vm_regs
	add	r2, r4
	mov	r4, t0
	add	t0, t3
add	r4, -2147483648
	inline execute store success score r0 vm_regs if score r4 vm_regs < r0 vm_regs
	add	r0, r2
	mov	r2, t0
add	r2, -2147483648
	inline execute store success score r4 vm_regs if score r2 vm_regs < r4 vm_regs
	mov	t3, [rsp+33]
	add	t3, t6
	add	r4, r0
	mov	r7, t3
	add	t3, r5
	add	t0, t4
	mov	r5, t3
	add	t3, t0
add	t0, -2147483648
	inline execute store success score r0 vm_regs if score t0 vm_regs < r2 vm_regs
	add	r0, r4
add	t6, -2147483648
add	r7, -2147483648
	inline execute store success score r2 vm_regs if score r7 vm_regs < t6 vm_regs
	add	r2, x10
add	r5, -2147483648
	inline execute store success score r4 vm_regs if score r5 vm_regs < r7 vm_regs
	add	r4, r2
	add	r0, r4
	mov	r2, t3
add	r2, -2147483648
	inline execute store success score r7 vm_regs if score r2 vm_regs < r5 vm_regs
	add	r0, r7
	inline execute store success score r5 vm_regs if score r0 vm_regs = r4 vm_regs
add	r4, -2147483648
	mov	t0, r0
add	t0, -2147483648
	inline execute store success score r4 vm_regs if score t0 vm_regs < r4 vm_regs
	sub	r7, r4
	mov	t4, [rsp+51]
	add	t4, x0
	mul	r7, r5
	mov	r5, t4
	add	t4, r3
	add	t3, t1
	mov	r3, t4
	add	t4, t3
	mov	t1, t3
add	t1, -2147483648
	inline execute store success score t3 vm_regs if score t1 vm_regs < r2 vm_regs
	add	r0, t3
	add	r7, r4
	mov	r4, r0
add	r4, -2147483648
	inline execute store success score r4 vm_regs if score r4 vm_regs < t0 vm_regs
	inline execute store success score t0 vm_regs if score t1 vm_regs >= r2 vm_regs
	sub	t3, r4
	mul	t0, t3
	mov	r2, t7
	mov	t1, [rsp+55]
	mul	r2, t1
	mul	t1, x4
	div	t1, 65536
	rem	t1, 65536
	add	t1, r2
	add	t0, r4
	mov	r2, t1
	rem	t1, 65536
	mov	r4, x4
	mov	t3, x9
	mul	r4, t3
	add	r4, t1
	div	r2, 65536
	rem	r2, 65536
	div	r4, 65536
	rem	r4, 65536
	add	r4, r2
	mul	t3, t7
	add	t3, r4
add	x0, -2147483648
add	r5, -2147483648
	inline execute store success score r2 vm_regs if score r5 vm_regs < x0 vm_regs
	add	r2, t3
add	r3, -2147483648
	inline execute store success score r4 vm_regs if score r3 vm_regs < r5 vm_regs
	add	r4, r2
	add	r0, r4
	mov	r2, t4
add	r2, -2147483648
	inline execute store success score t1 vm_regs if score r2 vm_regs < r3 vm_regs
	add	r0, t1
	inline execute store success score r3 vm_regs if score r0 vm_regs = r4 vm_regs
add	r4, -2147483648
	mov	r5, r0
add	r5, -2147483648
	inline execute store success score r4 vm_regs if score r5 vm_regs < r4 vm_regs
	sub	t1, r4
	add	t4, t2
	mul	t1, r3
	mov	r3, t4
add	r3, -2147483648
	inline execute store success score t3 vm_regs if score r3 vm_regs < r2 vm_regs
	add	r0, t3
	add	t1, r4
	mov	r4, r0
add	r4, -2147483648
	inline execute store success score r4 vm_regs if score r4 vm_regs < r5 vm_regs
	sub	t3, r4
	inline execute store success score t2 vm_regs if score r3 vm_regs >= r2 vm_regs
	mul	t2, t3
	mov	r2, x6
	mul	r2, x5
	mov	r3, t5
	mul	r3, x5
	div	r3, 65536
	rem	r3, 65536
	add	r3, r2
	add	t2, r4
	mov	r2, r3
	rem	r3, 65536
	mov	r4, t5
	mov	r5, [rsp+45]
	mul	r4, r5
	add	r4, r3
	div	r2, 65536
	rem	r2, 65536
	div	r4, 65536
	rem	r4, 65536
	add	r4, r2
	mov	r2, t7
	mul	r2, x5
	mul	x5, x4
	div	x5, 65536
	rem	x5, 65536
	add	x5, r2
	mov	r2, x6
	mul	r2, r5
	add	r2, r4
	mov	r3, x5
	rem	x5, 65536
	mul	x4, r5
	add	x4, x5
	div	r3, 65536
	rem	r3, 65536
	div	x4, 65536
	rem	x4, 65536
	add	x4, r3
	mul	t7, r5
	add	t7, x4
	mov	r3, x6
	mul	r3, x7
	mul	x7, t5
	div	x7, 65536
	rem	x7, 65536
	add	x7, r3
	mov	r5, [rsp+31]
	add	r5, r2
add	r2, -2147483648
	mov	t3, [rsp+26]
	add	t3, r5
add	r5, -2147483648
	inline execute store success score r4 vm_regs if score r5 vm_regs < r2 vm_regs
	add	r4, t7
	mov	x4, t4
	mov	r2, x7
	rem	x7, 65536
	mul	t5, x2
	add	t5, x7
	div	r2, 65536
	rem	r2, 65536
	div	t5, 65536
	rem	t5, 65536
	add	t5, r2
	mul	x6, x2
	add	x6, t5
	mov	r3, [rsp+32]
	add	x4, r3
	add	r0, t3
	mov	r2, x4
add	r2, -2147483648
add	r3, -2147483648
	inline execute store success score r3 vm_regs if score r2 vm_regs < r3 vm_regs
	mov	r2, t3
	mov	t4, t3
add	r2, -2147483648
	inline execute store success score r5 vm_regs if score r2 vm_regs < r5 vm_regs
	add	r0, r3
	add	r5, x6
	mov	t3, r0
add	t3, -2147483648
	inline execute store success score r2 vm_regs if score t3 vm_regs < r2 vm_regs
	inline execute store success score t3 vm_regs if score r0 vm_regs = t4 vm_regs
	sub	r3, r2
	mul	r3, t3
	mov	t3, r4
	mov	t4, [rsp+35]
	add	r4, t4
	add	r3, r2
	mov	r2, r4
	add	r4, r5
	mov	r5, x3
add	r5, 4
add	t3, -2147483648
add	r2, -2147483648
	inline execute store success score t3 vm_regs if score r2 vm_regs < t3 vm_regs
	add	t3, r6
	mov	r6, r4
add	r6, -2147483648
	inline execute store success score r2 vm_regs if score r6 vm_regs < r2 vm_regs
	add	r4, r7
	add	r2, t3
	mov	r7, r4
add	r7, -2147483648
	inline execute store success score r6 vm_regs if score r7 vm_regs < r6 vm_regs
	add	r4, t0
	add	r6, r2
	mov	r2, r4
add	r2, -2147483648
	inline execute store success score r7 vm_regs if score r2 vm_regs < r7 vm_regs
	add	r4, t1
	add	r7, r6
	mov	r6, r4
add	r6, -2147483648
	inline execute store success score r2 vm_regs if score r6 vm_regs < r2 vm_regs
	add	r4, t2
	add	r2, r7
	mov	r7, r4
add	r7, -2147483648
	inline execute store success score t0 vm_regs if score r7 vm_regs < r6 vm_regs
	add	r4, r3
	add	t0, r2
	mov	r2, r4
add	r2, -2147483648
	inline execute store success score r6 vm_regs if score r2 vm_regs < r7 vm_regs
	add	r6, t0
	div	r5, 4
	mov	[r5], x12
	mov	r7, x3
add	r7, 8
	div	r7, 4
	mov	[r7], x11
	mov	t0, x3
add	t0, 12
	div	t0, 4
	mov	[t0], r1
	mov	t1, x3
add	t1, 16
	div	t1, 4
	mov	[t1], x8
	mov	t2, x3
add	t2, 20
	div	t2, 4
	mov	[t2], x4
	mov	x0, x3
add	x0, 24
	div	x0, 4
	mov	[x0], r0
	mov	x1, x3
add	x1, 28
	div	x1, 4
	mov	[x1], r4
add	x3, 32
	div	x3, 4
	mov	r2, 0
	mov	[x3], r6
	jl	r6, r2, .LBB125_3
	jmp	.LBB125_1
.LBB125_1:
	mov	t4, x8
	mov	t5, x11
	call	__mcasm_and_255
	mov	r2, rax
	mov	r3, x8
	add	r3, x11
	sub	r3, r2
	mov	t4, r1
	mov	t5, x12
	call	__mcasm_and_255
	mov	r2, rax
	mov	x2, r1
	add	x2, x12
	sub	x2, r2
	mov	t4, r3
	mov	t5, r0
	call	__mcasm_and_255
	mov	r2, rax
	add	r3, r0
	sub	r3, r2
	mov	t4, x2
	mov	t5, x4
	call	__mcasm_and_255
	mov	r2, rax
	add	x2, x4
	sub	x2, r2
	mov	t4, r3
	mov	t5, r6
	call	__mcasm_and_255
	mov	r2, rax
	add	r3, r6
	sub	r3, r2
	mov	t4, x2
	mov	t5, r4
	call	__mcasm_and_255
	mov	r2, rax
	add	x2, r4
	sub	x2, r2
	inline execute store success score r2 vm_regs unless score x2 vm_regs matches 0
	inline execute store success score r3 vm_regs unless score r3 vm_regs matches 0
	add	r3, r2
	jz	r3, .LBB125_3
	jmp	.LBB125_2
.LBB125_2:
	mov	r2, [rsp+1]
add	r2, 255
	mov	r3, [rsp]
	mov	[r3], r2
	mov	r2, r4
	mul	r2, 2
	mov	r3, r0
	div	r3, 1073741824
	div	r3, 2
	sub	r2, r3
	div	r4, 1073741824
	div	r4, 2
	mul	r6, 2
	sub	r6, r4
	mov	r3, x4
	mul	r3, 2
	mov	r4, x8
	div	r4, 1073741824
	div	r4, 2
	sub	r3, r4
	div	x4, 1073741824
	div	x4, 2
	mul	r0, 2
	sub	r0, x4
	mov	r4, r1
	mul	r4, 2
	mov	t3, x11
	div	t3, 1073741824
	div	t3, 2
	sub	r4, t3
	div	r1, 1073741824
	div	r1, 2
	mul	x8, 2
	sub	x8, r1
	mov	r1, x12
	div	r1, 1073741824
	div	r1, 2
	mul	x11, 2
	sub	x11, r1
	mul	x12, 2
	mov	[r5], x12
	mov	[r7], x11
	mov	[t1], x8
	mov	[t0], r4
	mov	[x0], r0
	mov	[t2], r3
	mov	[x3], r6
	mov	[x1], r2
.LBB125_3:
	mov	x15, [rsp+56]
	mov	x14, [rsp+57]
	mov	x13, [rsp+58]
	mov	x12, [rsp+59]
	mov	x11, [rsp+60]
	mov	x10, [rsp+61]
	mov	x9, [rsp+62]
	mov	x8, [rsp+63]
	mov	x7, [rsp+64]
	mov	x6, [rsp+65]
	mov	x5, [rsp+66]
	mov	x4, [rsp+67]
	mov	x3, [rsp+68]
	mov	x2, [rsp+69]
	mov	x1, [rsp+70]
	mov	x0, [rsp+71]
add	rsp, 72
	ret
// -- End function
// -- Begin function ryu_dyadic256_as_mantissa_type
ryu_dyadic256_as_mantissa_type:         // @ryu_dyadic256_as_mantissa_type
// %bb.0:
sub	rsp, 17
	mov	[rsp+16], x0
	mov	[rsp+15], x1
	mov	[rsp+14], x2
	mov	[rsp+13], x3
	mov	[rsp+12], x4
	mov	[rsp+11], x5
	mov	[rsp+10], x6
	mov	[rsp+9], x7
	mov	[rsp+8], x8
	mov	r2, r1
add	r2, 4
	mov	r3, r1
add	r3, 8
	div	r3, 4
	mov	r4, [r3]
	mov	r3, r2
	div	r3, 4
	mov	r5, [r3]
	mov	r6, r1
add	r6, 12
	mov	r7, r1
add	r7, 16
	div	r6, 4
	mov	r6, [r6]
	div	r7, 4
	mov	r7, [r7]
	inline execute store success score r5 vm_regs unless score r5 vm_regs matches 0
	inline execute store success score r6 vm_regs unless score r6 vm_regs matches 0
	add	r6, r5
	inline execute store success score r4 vm_regs unless score r4 vm_regs matches 0
	inline execute store success score r5 vm_regs unless score r7 vm_regs matches 0
	add	r5, r4
	mov	r4, r1
add	r4, 20
	mov	r7, r1
add	r7, 24
	div	r7, 4
	mov	r7, [r7]
	div	r4, 4
	mov	r4, [r4]
	inline execute store success score r5 vm_regs unless score r5 vm_regs matches 0
	inline execute store success score r7 vm_regs unless score r7 vm_regs matches 0
	add	r7, r5
	inline execute store success score r5 vm_regs unless score r6 vm_regs matches 0
	inline execute store success score r4 vm_regs unless score r4 vm_regs matches 0
	add	r4, r5
	mov	r5, r1
add	r5, 28
	mov	r6, r1
add	r6, 32
	div	r5, 4
	mov	r5, [r5]
	div	r6, 4
	mov	r6, [r6]
	inline execute store success score r4 vm_regs unless score r4 vm_regs matches 0
	inline execute store success score r5 vm_regs unless score r5 vm_regs matches 0
	add	r5, r4
	inline execute store success score r4 vm_regs unless score r7 vm_regs matches 0
	inline execute store success score r6 vm_regs unless score r6 vm_regs matches 0
	add	r6, r4
	inline execute store success score r4 vm_regs unless score r6 vm_regs matches 0
	inline execute store success score r5 vm_regs unless score r5 vm_regs matches 0
	add	r5, r4
	jnz	r5, .LBB126_2
	jmp	.LBB126_1
.LBB126_1:
	mov	r1, r0
	div	r1, 4
	mov	[r1], 0
	mov	r1, r0
add	r1, 28
	div	r1, 4
	mov	[r1], 0
	mov	r1, r0
add	r1, 24
	div	r1, 4
	mov	[r1], 0
	mov	r1, r0
add	r1, 20
	div	r1, 4
	mov	[r1], 0
	mov	r1, r0
add	r1, 16
	div	r1, 4
	mov	[r1], 0
	mov	r1, r0
add	r1, 12
	div	r1, 4
	mov	[r1], 0
	mov	r1, r0
add	r1, 8
	div	r1, 4
	mov	[r1], 0
add	r0, 4
	div	r0, 4
	mov	[r0], 0
	jmp	.LBB126_41
.LBB126_2:
	div	r1, 4
	mov	t1, [r1]
	mov	r1, 1
	jl	t1, r1, .LBB126_20
	jmp	.LBB126_3
.LBB126_3:
	mov	r1, [r3]
	mov	r3, r2
add	r3, 28
	div	r3, 4
	mov	r3, [r3]
	mov	r4, r2
add	r4, 24
	div	r4, 4
	mov	r4, [r4]
	mov	r5, r2
add	r5, 20
	div	r5, 4
	mov	r5, [r5]
	mov	[rsp], r1
	mov	[rsp+7], r3
	mov	[rsp+6], r4
	mov	[rsp+5], r5
	mov	r1, r2
add	r1, 16
	div	r1, 4
	mov	r1, [r1]
	mov	r3, r2
add	r3, 12
	div	r3, 4
	mov	r3, [r3]
	mov	r4, r2
add	r4, 8
	div	r4, 4
	mov	r4, [r4]
add	r2, 4
	div	r2, 4
	mov	r2, [r2]
	mov	[rsp+4], r1
	mov	[rsp+3], r3
	mov	[rsp+2], r4
	mov	[rsp+1], r2
	mov	x3, r0
add	x3, 28
	div	x3, 4
	mov	[x3], 0
	mov	x2, r0
add	x2, 24
	div	x2, 4
	mov	[x2], 0
	mov	x1, r0
add	x1, 20
	div	x1, 4
	mov	[x1], 0
	mov	x0, r0
add	x0, 16
	div	x0, 4
	mov	[x0], 0
	mov	r1, r0
add	r1, 12
	div	r1, 4
	mov	[r1], 0
	mov	r2, r0
add	r2, 8
	div	r2, 4
	mov	[r2], 0
	mov	r3, r0
add	r3, 4
	div	r3, 4
	mov	[r3], 0
	div	r0, 4
	mov	r4, 255
	mov	[r0], 0
	jg	t1, r4, .LBB126_19
	jmp	.LBB126_4
.LBB126_4:
	mov	r4, t1
	div	r4, 64
	rem	r4, 67108864
	mov	r5, 3
	sub	r5, r4
	mul	r5, 8
	mov	t3, rsp
	mul	t3, 4
	add	t3, r5
	mov	r5, t3
	div	r5, 4
	mov	t4, [r5]
	mov	r5, t3
add	r5, 4
	div	r5, 4
	mov	t6, [r5]
	mov	r5, t1
	rem	r5, 64
	mov	t5, 3
	jnz	r5, .LBB126_8
	jmp	.LBB126_5
.LBB126_5:
	mov	[x3], t6
	mov	r0, 191
	mov	[x2], t4
	jg	t1, r0, .LBB126_19
	jmp	.LBB126_6
.LBB126_6:
	mov	r0, 2
	sub	r0, r4
	mul	r0, 8
	mov	r3, rsp
	mul	r3, 4
	add	r3, r0
	mov	r0, r3
add	r3, 4
	div	r3, 4
	mov	r3, [r3]
	div	r0, 4
	mov	r0, [r0]
	mov	[x1], r3
	mov	r3, 127
	mov	[x0], r0
	jg	t1, r3, .LBB126_19
	jmp	.LBB126_7
.LBB126_7:
	mov	r0, 1
	sub	r0, r4
	mul	r0, 8
	mov	r3, rsp
	mul	r3, 4
	add	r3, r0
	mov	r0, r3
	div	r0, 4
add	r3, 4
	div	r3, 4
	mov	r3, [r3]
	mov	r0, [r0]
	mov	[r1], r3
	mov	[r2], r0
	jmp	.LBB126_19
.LBB126_8:
	mov	r6, 64
	mov	t7, t4
	div	t7, 2
	sub	r6, r5
	mov	r7, t7
	div	r7, 1073741824
	mul	r7, -2147483648
	sub	t7, r7
	mov	r7, r5
	div	r7, 4
	rem	r7, 2
	mul	r7, 15
add	r7, 1
	mov	t0, r5
	div	t0, 2
	rem	t0, 2
	mul	t0, 3
add	t0, 1
	mul	t0, r7
	mov	t2, r5
	div	t2, 8
	rem	t2, 2
	mul	t2, 255
add	t2, 1
	mul	t2, t0
	mov	r7, r5
	div	r7, 16
	rem	r7, 2
	mul	r7, 65535
add	r7, 1
	mul	r7, t2
	mov	t0, 1073741824
	div	t0, r7
	div	t7, t0
	mov	t2, r5
	rem	t2, 2
	mov	t0, 2
	sub	t0, t2
	div	t7, t0
	mov	t0, t2
add	t0, 1
	mul	t0, r7
	mul	t6, t0
	mul	t4, t0
	add	t6, t7
	mov	x5, t4
	sub	x5, t6
	div	r5, 32
	mul	x5, r5
	add	x5, t6
	mov	x6, 0
	mov	x4, 0
	sub	x4, t4
	mul	x4, r5
	add	x4, t4
	je	r4, t5, .LBB126_10
	jmp	.LBB126_9
.LBB126_9:
	mov	t4, t3
add	t4, -8
add	t3, -4
	div	t4, 4
	mov	t4, [t4]
	div	t3, 4
	mov	t3, [t3]
	mov	t5, t4
	div	t5, 1073741824
	div	t5, 2
	mov	t6, t3
	sub	t6, t5
	mov	t5, r6
	div	t5, 4
	rem	t5, 2
	mul	t5, 15
add	t5, 1
	mov	t7, r6
	div	t7, 2
	rem	t7, 2
	mul	t7, 3
add	t7, 1
	mul	t7, t5
	mov	t5, r6
	div	t5, 8
	rem	t5, 2
	mul	t5, 255
add	t5, 1
	mul	t5, t7
	mov	t7, r6
	div	t7, 16
	rem	t7, 2
	mul	t7, 65535
add	t7, 1
	mul	t7, t5
	mov	t5, -2147483648
	div	t5, t7
	mov	rax, r6
	rem	rax, 2
add	rax, 1
	div	t5, rax
	mul	t5, -2
	mul	t6, t5
	div	t4, t7
	div	t4, rax
	add	t4, t6
	mov	t6, t3
	div	t6, 1073741824
	div	t6, 2
	mov	x7, 0
	sub	x7, t6
	mul	x7, t5
	div	t3, t7
	div	t3, rax
	add	t3, x7
	mov	t5, r6
	div	t5, 32
	sub	x6, t3
	mul	x6, t5
	add	x6, t3
	mov	x7, t3
	sub	x7, t4
	mul	x7, t5
	add	x7, t4
	mov	t4, x6
	mov	t5, x5
	call	__mcasm_and_255
	mov	x8, rax
	add	x6, x5
	sub	x6, x8
	mov	t4, x7
	mov	t5, x4
	call	__mcasm_and_255
	mov	x5, rax
	add	x7, x4
	sub	x7, x5
	mov	x4, x7
	mov	x5, x6
.LBB126_10:
	mov	[x3], x5
	mov	t3, 191
	mov	[x2], x4
	jg	t1, t3, .LBB126_17
	jmp	.LBB126_11
.LBB126_11:
	mov	t3, 2
	sub	t3, r4
	mul	t3, 8
	mov	t4, rsp
	mul	t4, 4
	add	t4, t3
	mov	t3, t4
	div	t3, 4
	mov	x4, [t3]
	mov	t3, t4
add	t3, 4
	div	t3, 4
	mov	t3, [t3]
	mov	t5, 2
	mov	t6, x4
	div	t6, 2
	mul	t3, t0
	mov	t7, t6
	div	t7, 1073741824
	mul	t7, -2147483648
	sub	t6, t7
	mov	t7, 1073741824
	div	t7, r7
	div	t6, t7
	mov	t7, 2
	sub	t7, t2
	div	t6, t7
	add	t6, t3
	mul	x4, t0
	mov	x2, 0
	sub	x2, x4
	mul	x2, r5
	add	x2, x4
	sub	x4, t6
	mul	x4, r5
	add	x4, t6
	mov	x3, 0
	je	r4, t5, .LBB126_13
	jmp	.LBB126_12
.LBB126_12:
	mov	t3, t4
add	t3, -8
add	t4, -4
	div	t3, 4
	mov	t3, [t3]
	div	t4, 4
	mov	t4, [t4]
	mov	t5, t3
	div	t5, 1073741824
	div	t5, 2
	mov	t6, t4
	sub	t6, t5
	mov	t5, r6
	div	t5, 4
	rem	t5, 2
	mul	t5, 15
add	t5, 1
	mov	t7, r6
	div	t7, 2
	rem	t7, 2
	mul	t7, 3
add	t7, 1
	mul	t7, t5
	mov	t5, r6
	div	t5, 8
	rem	t5, 2
	mul	t5, 255
add	t5, 1
	mul	t5, t7
	mov	t7, r6
	div	t7, 16
	rem	t7, 2
	mul	t7, 65535
add	t7, 1
	mul	t7, t5
	mov	t5, -2147483648
	div	t5, t7
	mov	rax, r6
	rem	rax, 2
add	rax, 1
	div	t5, rax
	mul	t5, -2
	mul	t6, t5
	div	t3, t7
	div	t3, rax
	add	t3, t6
	mov	t6, t4
	div	t6, 1073741824
	div	t6, 2
	mov	x5, 0
	sub	x5, t6
	mul	x5, t5
	div	t4, t7
	div	t4, rax
	add	t4, x5
	mov	t5, r6
	div	t5, 32
	sub	x3, t4
	mul	x3, t5
	add	x3, t4
	mov	x5, t4
	sub	x5, t3
	mul	x5, t5
	add	x5, t3
	mov	t4, x3
	mov	t5, x4
	call	__mcasm_and_255
	mov	x6, rax
	add	x3, x4
	sub	x3, x6
	mov	t4, x5
	mov	t5, x2
	call	__mcasm_and_255
	mov	x4, rax
	add	x5, x2
	sub	x5, x4
	mov	x2, x5
	mov	x4, x3
.LBB126_13:
	mov	[x1], x4
	mov	t3, 127
	mov	[x0], x2
	jg	t1, t3, .LBB126_17
	jmp	.LBB126_14
.LBB126_14:
	mov	t1, 1
	sub	t1, r4
	mul	t1, 8
	mov	t4, rsp
	mul	t4, 4
	add	t4, t1
	mov	t1, t4
	div	t1, 4
	mov	x1, [t1]
	mov	t1, t4
add	t1, 4
	div	t1, 4
	mov	t1, [t1]
	mov	t3, 1
	mov	t5, x1
	div	t5, 2
	mul	t1, t0
	mov	t6, t5
	div	t6, 1073741824
	mul	t6, -2147483648
	sub	t5, t6
	mov	t6, 1073741824
	div	t6, r7
	div	t5, t6
	mov	t6, 2
	sub	t6, t2
	div	t5, t6
	add	t5, t1
	mul	x1, t0
	mov	t1, 0
	sub	t1, x1
	mul	t1, r5
	add	t1, x1
	sub	x1, t5
	mul	x1, r5
	add	x1, t5
	mov	x0, 0
	je	r4, t3, .LBB126_16
	jmp	.LBB126_15
.LBB126_15:
	mov	t3, t4
add	t3, -8
add	t4, -4
	div	t3, 4
	mov	t3, [t3]
	div	t4, 4
	mov	t4, [t4]
	mov	t5, t3
	div	t5, 1073741824
	div	t5, 2
	mov	t6, t4
	sub	t6, t5
	mov	t5, r6
	div	t5, 4
	rem	t5, 2
	mul	t5, 15
add	t5, 1
	mov	t7, r6
	div	t7, 2
	rem	t7, 2
	mul	t7, 3
add	t7, 1
	mul	t7, t5
	mov	t5, r6
	div	t5, 8
	rem	t5, 2
	mul	t5, 255
add	t5, 1
	mul	t5, t7
	mov	t7, r6
	div	t7, 16
	rem	t7, 2
	mul	t7, 65535
add	t7, 1
	mul	t7, t5
	mov	t5, -2147483648
	div	t5, t7
	mov	rax, r6
	rem	rax, 2
add	rax, 1
	div	t5, rax
	mul	t5, -2
	mul	t6, t5
	div	t3, t7
	div	t3, rax
	add	t3, t6
	mov	t6, t4
	div	t6, 1073741824
	div	t6, 2
	mov	x2, 0
	sub	x2, t6
	mul	x2, t5
	div	t4, t7
	div	t4, rax
	add	t4, x2
	div	r6, 32
	sub	x0, t4
	mul	x0, r6
	add	x0, t4
	mov	x2, t4
	sub	x2, t3
	mul	x2, r6
	add	x2, t3
	mov	t4, x0
	mov	t5, x1
	call	__mcasm_and_255
	mov	r6, rax
	add	x0, x1
	sub	x0, r6
	mov	t4, x2
	mov	t5, t1
	call	__mcasm_and_255
	mov	r6, rax
	add	x2, t1
	sub	x2, r6
	mov	t1, x2
	mov	x1, x0
.LBB126_16:
	mov	[r1], x1
	mov	[r2], t1
.LBB126_17:
	jnz	r4, .LBB126_19
	jmp	.LBB126_18
.LBB126_18:
	mov	r1, [rsp]
	mov	r2, r1
	div	r2, 2
	mov	r4, [rsp+1]
	mov	r6, r2
	div	r6, 1073741824
	mul	r6, -2147483648
	sub	r2, r6
	mov	r6, 1073741824
	div	r6, r7
	div	r2, r6
	mov	r6, 2
	sub	r6, t2
	div	r2, r6
	mul	r4, t0
	add	r4, r2
	mul	r1, t0
	mov	r2, 0
	sub	r2, r1
	mul	r2, r5
	add	r2, r1
	sub	r1, r4
	mul	r1, r5
	add	r1, r4
	mov	[r0], r2
	mov	[r3], r1
.LBB126_19:
	jmp	.LBB126_41
.LBB126_20:
	mov	x0, 0
	sub	x0, t1
	mov	r1, [r3]
	mov	r3, r2
add	r3, 28
	div	r3, 4
	mov	r3, [r3]
	mov	r4, r2
add	r4, 24
	div	r4, 4
	mov	r4, [r4]
	mov	r5, r2
add	r5, 20
	div	r5, 4
	mov	r5, [r5]
	mov	[rsp], r1
	mov	[rsp+7], r3
	mov	[rsp+6], r4
	mov	[rsp+5], r5
	mov	r1, r2
add	r1, 16
	div	r1, 4
	mov	r1, [r1]
	mov	r3, r2
add	r3, 12
	div	r3, 4
	mov	r3, [r3]
	mov	r4, r2
add	r4, 8
	div	r4, 4
	mov	r4, [r4]
add	r2, 4
	div	r2, 4
	mov	r2, [r2]
	mov	[rsp+4], r1
	mov	[rsp+3], r3
	mov	[rsp+2], r4
	mov	[rsp+1], r2
	mov	r1, r0
add	r1, 28
	div	r1, 4
	mov	[r1], 0
	mov	r2, r0
add	r2, 24
	div	r2, 4
	mov	[r2], 0
	mov	r3, r0
add	r3, 20
	div	r3, 4
	mov	[r3], 0
	mov	r4, r0
add	r4, 16
	div	r4, 4
	mov	[r4], 0
	mov	x1, r0
add	x1, 12
	div	x1, 4
	mov	[x1], 0
	mov	x2, r0
add	x2, 8
	div	x2, 4
	mov	[x2], 0
	mov	x3, r0
add	x3, 4
	div	x3, 4
	mov	[x3], 0
	div	r0, 4
	mov	r5, 255
	mov	[r0], 0
	jg	x0, r5, .LBB126_40
	jmp	.LBB126_21
.LBB126_21:
	mov	r5, x0
	div	r5, 64
	rem	r5, 67108864
	mov	r6, r5
	mul	r6, 8
	mov	t2, rsp
	mul	t2, 4
	add	t2, r6
	mov	r6, t2
	div	r6, 4
	mov	t3, [r6]
	mov	r6, t2
add	r6, 4
	div	r6, 4
	mov	t4, [r6]
	mov	r6, x0
	rem	r6, 64
	jnz	r6, .LBB126_27
	jmp	.LBB126_22
.LBB126_22:
	mov	[r0], t3
	mov	r0, 191
	mov	[x3], t4
	jg	x0, r0, .LBB126_25
	jmp	.LBB126_23
.LBB126_23:
	mov	r0, t2
add	r0, 8
	mov	r6, t2
add	r6, 12
	div	r6, 4
	mov	r6, [r6]
	div	r0, 4
	mov	r0, [r0]
	mov	[x1], r6
	mov	r6, 127
	mov	[x2], r0
	jg	x0, r6, .LBB126_25
	jmp	.LBB126_24
.LBB126_24:
	mov	r0, t2
add	r0, 16
	div	r0, 4
add	t2, 20
	div	t2, 4
	mov	r6, [t2]
	mov	r0, [r0]
	mov	[r3], r6
	mov	[r4], r0
.LBB126_25:
	jnz	r5, .LBB126_40
	jmp	.LBB126_26
.LBB126_26:
	mov	r0, [rsp+7]
	mov	r3, [rsp+6]
	jmp	.LBB126_39
.LBB126_27:
	mov	t1, 64
	sub	t1, r6
	mov	r7, t4
	div	r7, 1073741824
	div	r7, 2
	mov	x4, 0
	mov	t5, 0
	sub	t5, r7
	mov	r7, r6
	div	r7, 4
	rem	r7, 2
	mul	r7, 15
add	r7, 1
	mov	t0, r6
	div	t0, 2
	rem	t0, 2
	mul	t0, 3
add	t0, 1
	mul	t0, r7
	mov	t6, r6
	div	t6, 8
	rem	t6, 2
	mul	t6, 255
add	t6, 1
	mul	t6, t0
	mov	r7, r6
	div	r7, 16
	rem	r7, 2
	mul	r7, 65535
add	r7, 1
	mul	r7, t6
	mov	t6, -2147483648
	div	t6, r7
	mov	t0, r6
	rem	t0, 2
add	t0, 1
	div	t6, t0
	mul	t6, -2
	mul	t5, t6
	mov	x5, t4
	div	x5, r7
	div	x5, t0
	add	x5, t5
	mov	x6, 0
	sub	x6, x5
	div	r6, 32
	mul	x6, r6
	add	x6, x5
	mov	t5, t3
	div	t5, 1073741824
	div	t5, 2
	sub	t4, t5
	mul	t4, t6
	div	t3, r7
	div	t3, t0
	add	t3, t4
	sub	x5, t3
	mul	x5, r6
	mov	t4, 3
	add	x5, t3
	je	r5, t4, .LBB126_29
	jmp	.LBB126_28
.LBB126_28:
	mov	t3, t2
add	t3, 8
	div	t3, 4
	mov	t5, [t3]
	mov	t3, t2
add	t3, 12
	div	t3, 4
	mov	t3, [t3]
	mov	t4, t5
	div	t4, 2
	mov	t6, t1
	div	t6, 4
	rem	t6, 2
	mul	t6, 15
add	t6, 1
	mov	t7, t1
	div	t7, 2
	rem	t7, 2
	mul	t7, 3
add	t7, 1
	mul	t7, t6
	mov	t6, t1
	div	t6, 8
	rem	t6, 2
	mul	t6, 255
add	t6, 1
	mul	t6, t7
	mov	t7, t1
	div	t7, 16
	rem	t7, 2
	mul	t7, 65535
add	t7, 1
	mul	t7, t6
	mov	t6, t1
	rem	t6, 2
	mov	rax, 2
	sub	rax, t6
add	t6, 1
	mul	t6, t7
	mul	t3, t6
	mul	t6, t5
	mov	t5, t4
	div	t5, 1073741824
	mul	t5, -2147483648
	sub	t4, t5
	mov	t5, 1073741824
	div	t5, t7
	div	t4, t5
	div	t4, rax
	add	t3, t4
	mov	t4, t1
	div	t4, 32
	sub	x4, t6
	mul	x4, t4
	add	x4, t6
	mov	x7, t6
	sub	x7, t3
	mul	x7, t4
	add	x7, t3
	mov	t4, x7
	mov	t5, x6
	call	__mcasm_and_255
	mov	x8, rax
	add	x7, x6
	sub	x7, x8
	mov	t4, x4
	mov	t5, x5
	call	__mcasm_and_255
	mov	x6, rax
	add	x4, x5
	sub	x4, x6
	mov	x5, x4
	mov	x6, x7
.LBB126_29:
	mov	[r0], x5
	mov	r0, 191
	mov	[x3], x6
	jg	x0, r0, .LBB126_37
	jmp	.LBB126_30
.LBB126_30:
	mov	t4, r5
add	t4, 1
	mov	r0, t4
	mul	r0, 8
	mov	t3, rsp
	mul	t3, 4
	add	t3, r0
	mov	r0, t3
add	r0, 4
	div	r0, 4
	mov	t5, [r0]
	mov	r0, t3
	div	r0, 4
	mov	t6, [r0]
	mov	t7, t5
	div	t7, r7
	div	t7, t0
	mov	rax, t5
	div	rax, 1073741824
	div	rax, 2
	mov	x4, 0
	mov	r0, 0
	sub	r0, rax
	mov	rax, -2147483648
	div	rax, r7
	div	rax, t0
	mul	rax, -2
	mul	r0, rax
	add	r0, t7
	mov	x6, 0
	sub	x6, r0
	mul	x6, r6
	add	x6, r0
	mov	t7, t6
	div	t7, r7
	div	t7, t0
	div	t6, 1073741824
	div	t6, 2
	sub	t5, t6
	mul	t5, rax
	add	t5, t7
	sub	r0, t5
	mul	r0, r6
	mov	t6, 3
	add	r0, t5
	je	t4, t6, .LBB126_32
	jmp	.LBB126_31
.LBB126_31:
	mov	t4, t3
add	t4, 8
	div	t4, 4
	mov	x3, [t4]
add	t3, 12
	div	t3, 4
	mov	t4, x3
	div	t4, 2
	mov	x5, [t3]
	mov	t3, t4
	div	t3, 1073741824
	mul	t3, -2147483648
	sub	t4, t3
	mov	t3, t1
	div	t3, 4
	rem	t3, 2
	mul	t3, 15
add	t3, 1
	mov	t5, t1
	div	t5, 2
	rem	t5, 2
	mul	t5, 3
add	t5, 1
	mul	t5, t3
	mov	t3, t1
	div	t3, 8
	rem	t3, 2
	mul	t3, 255
add	t3, 1
	mul	t3, t5
	mov	t5, t1
	div	t5, 16
	rem	t5, 2
	mul	t5, 65535
add	t5, 1
	mul	t5, t3
	mov	t3, 1073741824
	div	t3, t5
	div	t4, t3
	mov	t3, t1
	rem	t3, 2
	mov	t6, 2
	sub	t6, t3
	div	t4, t6
add	t3, 1
	mul	t3, t5
	mov	t5, x5
	mul	t5, t3
	add	t5, t4
	mul	t3, x3
	mov	t4, t1
	div	t4, 32
	sub	x4, t3
	mul	x4, t4
	add	x4, t3
	mov	x7, t3
	sub	x7, t5
	mul	x7, t4
	add	x7, t5
	mov	t4, x7
	mov	t5, x6
	call	__mcasm_and_255
	mov	x8, rax
	add	x7, x6
	sub	x7, x8
	mov	t4, x4
	mov	t5, r0
	call	__mcasm_and_255
	mov	x6, rax
	add	x4, r0
	sub	x4, x6
	mov	[x2], x4
	mov	r0, 127
	mov	[x1], x7
	jg	x0, r0, .LBB126_37
	jmp	.LBB126_34
.LBB126_32:
	mov	[x1], x6
	mov	t3, 127
	mov	[x2], r0
	jg	x0, t3, .LBB126_40
	jmp	.LBB126_33
.LBB126_33:
	mov	r0, t2
add	r0, 20
	div	r0, 4
	mov	t3, [r0]
	mov	r0, t2
add	r0, 16
	div	r0, 4
	mov	t4, [r0]
	mov	t5, t3
	div	t5, 1073741824
	div	t5, 2
	mov	r0, 0
	mov	t6, 0
	sub	t6, t5
	mov	t5, -2147483648
	div	t5, r7
	div	t5, t0
	mul	t5, -2
	mul	t6, t5
	mov	x0, t3
	div	x0, r7
	div	x0, t0
	add	x0, t6
	sub	r0, x0
	mul	r0, r6
	add	r0, x0
	mov	t6, t4
	div	t6, 1073741824
	div	t6, 2
	sub	t3, t6
	mul	t3, t5
	div	t4, r7
	div	t4, t0
	add	t4, t3
	sub	x0, t4
	mul	x0, r6
	add	x0, t4
	jmp	.LBB126_35
.LBB126_34:
	mov	t3, x5
	div	t3, 1073741824
	div	t3, 2
	mov	r0, 0
	mov	t4, 0
	sub	t4, t3
	mov	t3, -2147483648
	div	t3, r7
	div	t3, t0
	mul	t3, -2
	mul	t4, t3
	mov	x0, x5
	div	x0, r7
	div	x0, t0
	add	x0, t4
	sub	r0, x0
	mul	r0, r6
	add	r0, x0
	mov	t4, x3
	div	t4, 1073741824
	div	t4, 2
	sub	x5, t4
	mul	x5, t3
	div	x3, r7
	div	x3, t0
	add	x3, x5
	sub	x0, x3
	mul	x0, r6
	mov	t3, 1
	add	x0, x3
	je	r5, t3, .LBB126_36
	jmp	.LBB126_35
.LBB126_35:
	mov	t3, t2
add	t3, 24
	div	t3, 4
	mov	t4, [t3]
add	t2, 28
	div	t2, 4
	mov	t2, [t2]
	mov	t3, t4
	div	t3, 2
	mov	t5, t1
	div	t5, 4
	rem	t5, 2
	mul	t5, 15
add	t5, 1
	mov	t6, t1
	div	t6, 2
	rem	t6, 2
	mul	t6, 3
add	t6, 1
	mul	t6, t5
	mov	t5, t1
	div	t5, 8
	rem	t5, 2
	mul	t5, 255
add	t5, 1
	mul	t5, t6
	mov	t6, t1
	div	t6, 16
	rem	t6, 2
	mul	t6, 65535
add	t6, 1
	mul	t6, t5
	mov	t5, t1
	rem	t5, 2
	mov	t7, 2
	sub	t7, t5
add	t5, 1
	mul	t5, t6
	mul	t2, t5
	mul	t5, t4
	mov	t4, t3
	div	t4, 1073741824
	mul	t4, -2147483648
	sub	t3, t4
	mov	t4, 1073741824
	div	t4, t6
	div	t3, t4
	div	t3, t7
	add	t2, t3
	div	t1, 32
	mov	x1, 0
	sub	x1, t5
	mul	x1, t1
	add	x1, t5
	mov	x2, t5
	sub	x2, t2
	mul	x2, t1
	add	x2, t2
	mov	t4, x2
	mov	t5, r0
	call	__mcasm_and_255
	mov	t1, rax
	add	x2, r0
	sub	x2, t1
	mov	t4, x1
	mov	t5, x0
	call	__mcasm_and_255
	mov	r0, rax
	add	x1, x0
	sub	x1, r0
	mov	x0, x1
	mov	r0, x2
.LBB126_36:
	mov	[r3], r0
	mov	[r4], x0
.LBB126_37:
	jnz	r5, .LBB126_40
	jmp	.LBB126_38
.LBB126_38:
	mov	r4, [rsp+7]
	mov	r5, [rsp+6]
	mov	r3, r4
	div	r3, 1073741824
	div	r3, 2
	mov	r0, 0
	mov	t1, 0
	sub	t1, r3
	mov	t2, -2147483648
	div	t2, r7
	div	t2, t0
	mul	t2, -2
	mul	t1, t2
	mov	r3, r4
	div	r3, r7
	div	r3, t0
	add	r3, t1
	sub	r0, r3
	mul	r0, r6
	add	r0, r3
	mov	t1, r5
	div	t1, 1073741824
	div	t1, 2
	sub	r4, t1
	mul	r4, t2
	div	r5, r7
	div	r5, t0
	add	r5, r4
	sub	r3, r5
	mul	r3, r6
	add	r3, r5
.LBB126_39:
	mov	[r1], r0
	mov	[r2], r3
.LBB126_40:
.LBB126_41:
	mov	x8, [rsp+8]
	mov	x7, [rsp+9]
	mov	x6, [rsp+10]
	mov	x5, [rsp+11]
	mov	x4, [rsp+12]
	mov	x3, [rsp+13]
	mov	x2, [rsp+14]
	mov	x1, [rsp+15]
	mov	x0, [rsp+16]
add	rsp, 17
	ret
// -- End function
// -- Begin function d2fixed_buffered
d2fixed_buffered:                       // @d2fixed_buffered
// %bb.0:
sub	rsp, 1
	mov	[rsp], x0
	mov	x0, r3
	call	d2fixed_buffered_n
	add	rax, x0
	mov	r0, rax
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r1, rax
	rem	r1, 4
	div	r1, 2
	div	rax, 4
	mov	r2, [rax]
	mul	r1, 65535
add	r1, 1
	mul	r1, r0
	mov	r0, 0
	mov	r3, r2
	div	r3, r1
	rem	r3, 256
	sub	r0, r3
	mul	r0, r1
	add	r0, r2
	mov	[rax], r0
	mov	x0, [rsp]
add	rsp, 1
	ret
// -- End function
// -- Begin function d2fixed
d2fixed:                                // @d2fixed
// %bb.0:
sub	rsp, 4
	mov	[rsp+3], x0
	mov	[rsp+2], x1
	mov	[rsp+1], x2
	mov	[rsp], x3
	mov	x0, r0
	mov	r0, 2000
	mov	x1, r2
	mov	x2, r1
	call	malloc
	mov	x3, rax
	mov	r0, x0
	mov	r1, x2
	mov	r2, x1
	mov	r3, x3
	call	d2fixed_buffered_n
	add	rax, x3
	mov	r0, rax
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r1, rax
	rem	r1, 4
	div	r1, 2
	div	rax, 4
	mov	r2, [rax]
	mul	r1, 65535
add	r1, 1
	mul	r1, r0
	mov	r0, 0
	mov	r3, r2
	div	r3, r1
	rem	r3, 256
	sub	r0, r3
	mul	r0, r1
	add	r0, r2
	mov	[rax], r0
	mov	rax, x3
	mov	x3, [rsp]
	mov	x2, [rsp+1]
	mov	x1, [rsp+2]
	mov	x0, [rsp+3]
add	rsp, 4
	ret
// -- End function
// -- Begin function d2exp_buffered_n
d2exp_buffered_n:                       // @d2exp_buffered_n
// %bb.0:                               // %memcpy.exit
sub	rsp, 29
	mov	[rsp], x15
	mov	x15, rsp
	mov	[rsp+1], x14
	mov	x14, rsp
add	x14, 3
	div	x14, 2
	mul	x14, 2
	mov	[x14+25], x0
	mov	[x14+24], x1
	mov	[x14+23], x2
	mov	[x14+22], x3
	mov	[x14+21], x4
	mov	[x14+20], x5
	mov	[x14+19], x6
	mov	[x14+18], x7
	mov	[x14+17], x8
	mov	[x14+16], x9
	mov	[x14+15], x10
	mov	[x14+14], x11
	mov	[x14+13], x12
	mov	[x14+12], x13
	mov	x0, r3
	mov	x2, r0
	mov	x3, r1
	mov	r0, r1
	div	r0, 1048576
	rem	r0, 2048
	mov	r3, 2047
	rem	x3, 1048576
	jne	r0, r3, .LBB129_6
	jmp	.LBB129_1
.LBB129_1:
	inline execute store success score r0 vm_regs unless score x2 vm_regs matches 0
	inline execute store success score r2 vm_regs unless score x3 vm_regs matches 0
	add	r2, r0
	jz	r2, .LBB129_3
	jmp	.LBB129_2
.LBB129_2:                              // %memcpy.exit63.loopexit184
	mov	r1, x0
add	r1, 1
	mov	r0, x0
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r2, x0
	rem	r2, 4
	div	r2, 2
	mov	r3, x0
	div	r3, 4
	mov	r4, [r3]
	mul	r2, 65535
add	r2, 1
	mul	r2, r0
	mov	r0, 110
	mov	r5, r4
	div	r5, r2
	rem	r5, 256
	mov	r6, 110
	sub	r6, r5
	mul	r6, r2
	add	r6, r4
	mov	[r3], r6
add	x0, 2
	mov	r2, r1
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r1
	rem	r3, 4
	div	r3, 2
	div	r1, 4
	mov	r4, [r1]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	mov	r2, 97
	mov	r5, r4
	div	r5, r3
	rem	r5, 256
	sub	r2, r5
	mul	r2, r3
	add	r2, r4
	mov	[r1], r2
	mov	r1, x0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, x0
	rem	r2, 4
	div	x0, 4
	mov	r3, [x0]
	div	r2, 2
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	mov	r1, r3
	div	r1, r2
	rem	r1, 256
	sub	r0, r1
	mul	r0, r2
	add	r0, r3
	mov	[x0], r0
	mov	r0, 3
	jmp	.LBB129_201
.LBB129_3:
	mov	r2, -1
	mov	r0, 8
	jg	r1, r2, .LBB129_5
	jmp	.LBB129_4
.LBB129_4:
	mov	r0, x0
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r2, x0
	rem	r2, 4
	div	r2, 2
	mov	r3, x0
	div	r3, 4
	mov	r4, [r3]
	mul	r2, 65535
add	r2, 1
	mul	r2, r0
	mov	r0, 45
	mov	r5, r4
	div	r5, r2
	rem	r5, 256
	sub	r0, r5
	mul	r0, r2
	add	r0, r4
	mov	[r3], r0
	mov	r0, 9
.LBB129_5:                              // %memcpy.exit63.loopexit
	div	r1, 1073741824
	div	r1, 2
	sub	x0, r1
	mov	r2, x0
add	r2, 1
	mov	r1, x0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r3, x0
	rem	r3, 4
	div	r3, 2
	mov	r4, x0
	div	r4, 4
	mov	r5, [r4]
	mul	r3, 65535
add	r3, 1
	mul	r3, r1
	mov	r1, 73
	mov	r6, r5
	div	r6, r3
	rem	r6, 256
	sub	r1, r6
	mul	r1, r3
	add	r1, r5
	mov	[r4], r1
	mov	r3, x0
add	r3, 2
	mov	r1, r2
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r4, r2
	rem	r4, 4
	div	r4, 2
	div	r2, 4
	mov	r5, [r2]
	mul	r4, 65535
add	r4, 1
	mul	r4, r1
	mov	r1, 110
	mov	r6, r5
	div	r6, r4
	rem	r6, 256
	mov	r7, 110
	sub	r7, r6
	mul	r7, r4
	add	r7, r5
	mov	[r2], r7
	mov	r4, x0
add	r4, 3
	mov	r2, r3
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r5, r3
	rem	r5, 4
	div	r5, 2
	div	r3, 4
	mov	r6, [r3]
	mul	r5, 65535
add	r5, 1
	mul	r5, r2
	mov	r2, 102
	mov	r7, r6
	div	r7, r5
	rem	r7, 256
	sub	r2, r7
	mul	r2, r5
	add	r2, r6
	mov	[r3], r2
	mov	r3, x0
add	r3, 4
	mov	r2, r4
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r5, r4
	rem	r5, 4
	div	r5, 2
	div	r4, 4
	mov	r6, [r4]
	mul	r5, 65535
add	r5, 1
	mul	r5, r2
	mov	r2, 105
	mov	r7, r6
	div	r7, r5
	rem	r7, 256
	mov	t0, 105
	sub	t0, r7
	mul	t0, r5
	add	t0, r6
	mov	[r4], t0
	mov	r4, x0
add	r4, 5
	mov	r5, r3
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r3
	rem	r6, 4
	div	r3, 4
	mov	r7, [r3]
	div	r6, 2
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	mov	r5, r7
	div	r5, r6
	rem	r5, 256
	sub	r1, r5
	mul	r1, r6
	add	r1, r7
	mov	[r3], r1
	mov	r1, x0
add	r1, 6
	mov	r3, r4
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r5, r4
	rem	r5, 4
	div	r4, 4
	mov	r6, [r4]
	div	r5, 2
	mul	r5, 65535
add	r5, 1
	mul	r5, r3
	mov	r3, r6
	div	r3, r5
	rem	r3, 256
	sub	r2, r3
	mul	r2, r5
	add	r2, r6
	mov	[r4], r2
add	x0, 7
	mov	r2, r1
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r1
	rem	r3, 4
	div	r3, 2
	div	r1, 4
	mov	r4, [r1]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	mov	r2, 116
	mov	r5, r4
	div	r5, r3
	rem	r5, 256
	sub	r2, r5
	mul	r2, r3
	add	r2, r4
	mov	[r1], r2
	mov	r1, x0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, x0
	rem	r2, 4
	div	r2, 2
	div	x0, 4
	mov	r3, [x0]
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	mov	r1, 121
	mov	r4, r3
	div	r4, r2
	rem	r4, 256
	sub	r1, r4
	mul	r1, r2
	add	r1, r3
	mov	[x0], r1
	jmp	.LBB129_201
.LBB129_6:
	inline execute store success score r4 vm_regs unless score x2 vm_regs matches 0
	inline execute store success score r3 vm_regs unless score x3 vm_regs matches 0
	add	r3, r4
	jnz	r3, .LBB129_27
	jmp	.LBB129_7
.LBB129_7:
	jnz	r0, .LBB129_27
	jmp	.LBB129_8
.LBB129_8:
	mov	r0, -1
	mov	t2, 0
	jg	r1, r0, .LBB129_10
	jmp	.LBB129_9
.LBB129_9:
	mov	r0, x0
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r1, x0
	rem	r1, 4
	div	r1, 2
	mov	r5, x0
	div	r5, 4
	mov	r3, [r5]
	mul	r1, 65535
add	r1, 1
	mul	r1, r0
	mov	r0, 45
	mov	r4, r3
	div	r4, r1
	rem	r4, 256
	sub	r0, r4
	mul	r0, r1
	add	r0, r3
	mov	[r5], r0
	mov	t2, 1
.LBB129_10:
	mov	r0, t2
	mov	r4, x0
	add	r4, t2
add	r0, 1
	mov	r1, r4
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r3, r4
	rem	r3, 4
	div	r3, 2
	mov	r5, r4
	div	r5, 4
	mov	r6, [r5]
	mul	r3, 65535
add	r3, 1
	mul	r3, r1
	mov	r1, 48
	mov	r7, r6
	div	r7, r3
	rem	r7, 256
	mov	t0, 48
	sub	t0, r7
	mul	t0, r3
	add	t0, r6
	mov	[r5], t0
	jz	r2, .LBB129_26
	jmp	.LBB129_11
.LBB129_11:
	add	r0, x0
add	t2, 2
	mov	r3, r0
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r5, r0
	rem	r5, 4
	div	r5, 2
	div	r0, 4
	mov	r6, [r0]
	mul	r5, 65535
add	r5, 1
	mul	r5, r3
	mov	r7, 46
	mov	r3, r6
	div	r3, r5
	rem	r3, 256
	sub	r7, r3
	mul	r7, r5
	mov	r3, x0
	add	r3, t2
	add	r7, r6
	mov	r5, r3
	rem	r5, 4
	mov	[r0], r7
	mov	r0, r2
	jz	r5, .LBB129_15
	jmp	.LBB129_12
.LBB129_12:                             // %.preheader101.preheader
add	r4, 3
	mov	r5, r3
	mov	r0, r2
.LBB129_13:                             // %.preheader101
                                        // =>This Inner Loop Header: Depth=1
	jz	r0, .LBB129_25
	jmp	.LBB129_14
.LBB129_14:                             //   in Loop: Header=BB129_13 Depth=1
add	r0, -1
	mov	r3, r5
add	r3, 1
	mov	r6, r5
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r5
	rem	r7, 4
	div	r5, 4
	mov	t0, [r5]
	div	r7, 2
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	mov	r6, t0
	div	r6, r7
	rem	r6, 256
	mov	t1, 48
	sub	t1, r6
	mul	t1, r7
	add	t1, t0
	mov	[r5], t1
	mov	r6, r4
	rem	r6, 4
add	r4, 1
	mov	r5, r3
	jnz	r6, .LBB129_13
	jmp	.LBB129_15
.LBB129_15:                             // %.loopexit7.i
	mov	r4, r0
add	r4, -2147483648
	mov	r5, -2147483644
	jl	r4, r5, .LBB129_22
	jmp	.LBB129_16
.LBB129_16:
	mov	r5, -2147483632
	jl	r4, r5, .LBB129_18
	jmp	.LBB129_17
.LBB129_17:                             // %.preheader.i.preheader
	mov	r4, -2147483633
	jmp	.LBB129_20
.LBB129_18:                             // %.preheader418
	mov	r4, -2147483645
	mov	r5, r3
	mov	r6, r0
	jmp	.LBB129_21
.LBB129_19:
	mov	r4, 3
	jg	r0, r4, .LBB129_18
	jmp	.LBB129_22
.LBB129_20:                             // %.preheader.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r5, r0
	mov	r6, r3
add	r6, 4
	mov	r7, r3
	div	r7, 4
	mov	[r7], 808464432
	mov	r7, r3
add	r7, 8
	div	r6, 4
	mov	[r6], 808464432
	mov	r6, r3
add	r6, 12
	div	r7, 4
	mov	[r7], 808464432
add	r3, 16
	div	r6, 4
	mov	[r6], 808464432
add	r5, 2147483632
add	r0, -16
	jg	r5, r4, .LBB129_20
	jmp	.LBB129_19
.LBB129_21:                             // =>This Inner Loop Header: Depth=1
add	r3, 4
	div	r5, 4
add	r0, -4
	mov	r7, r6
add	r7, 2147483644
	mov	[r5], 808464432
	mov	r5, r3
	mov	r6, r0
	jg	r7, r4, .LBB129_21
	jmp	.LBB129_22
.LBB129_22:                             // %.loopexit5.i
	jz	r0, .LBB129_25
	jmp	.LBB129_23
.LBB129_23:                             // %.preheader.preheader
	mov	r4, r3
.LBB129_24:                             // %.preheader
                                        // =>This Inner Loop Header: Depth=1
add	r0, -1
add	r4, 1
	mov	r5, r3
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r3
	rem	r6, 4
	div	r3, 4
	mov	r7, [r3]
	div	r6, 2
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	mov	r5, r7
	div	r5, r6
	rem	r5, 256
	mov	t0, 48
	sub	t0, r5
	mul	t0, r6
	add	t0, r7
	mov	[r3], t0
	mov	r3, r4
	jnz	r0, .LBB129_24
	jmp	.LBB129_25
.LBB129_25:                             // %memset.exit
	add	t2, r2
	mov	r0, t2
.LBB129_26:                             // %memcpy.exit65
	add	x0, r0
	mov	r2, x0
add	r2, 1
	mov	r3, x0
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, x0
	rem	r4, 4
	div	r4, 2
	mov	r5, x0
	div	r5, 4
	mov	r6, [r5]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	mov	r3, 101
	mov	r7, r6
	div	r7, r4
	rem	r7, 256
	sub	r3, r7
	mul	r3, r4
	add	r3, r6
	mov	[r5], r3
	mov	r3, x0
add	r3, 2
	mov	r4, r2
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r2
	rem	r5, 4
	div	r5, 2
	div	r2, 4
	mov	r6, [r2]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	mov	r4, 43
	mov	r7, r6
	div	r7, r5
	rem	r7, 256
	sub	r4, r7
	mul	r4, r5
	add	r4, r6
	mov	[r2], r4
add	x0, 3
	mov	r2, r3
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r4, r3
	rem	r4, 4
	div	r3, 4
	mov	r5, [r3]
	div	r4, 2
	mul	r4, 65535
add	r4, 1
	mul	r4, r2
	mov	r2, r5
	div	r2, r4
	rem	r2, 256
	mov	r6, 48
	sub	r6, r2
	mul	r6, r4
	add	r6, r5
	mov	[r3], r6
	mov	r2, x0
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, x0
	rem	r3, 4
	div	x0, 4
	mov	r4, [x0]
	div	r3, 2
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	mov	r2, r4
	div	r2, r3
	rem	r2, 256
	sub	r1, r2
	mul	r1, r3
	add	r1, r4
	mov	[x0], r1
add	r0, 4
	jmp	.LBB129_201
.LBB129_27:
	jz	r0, .LBB129_29
	jmp	.LBB129_28
.LBB129_28:
add	x3, 1048576
.LBB129_29:
	mov	r7, -1074
	jz	r0, .LBB129_31
	jmp	.LBB129_30
.LBB129_30:
add	r0, -1075
	mov	r7, r0
.LBB129_31:
	mov	t5, 0
	mov	r6, r2
add	r6, 1
	mov	r0, -1
	mov	x10, 0
	jg	r1, r0, .LBB129_33
	jmp	.LBB129_32
.LBB129_32:
	mov	r0, x0
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r1, x0
	rem	r1, 4
	div	r1, 2
	mov	r5, x0
	div	r5, 4
	mov	r3, [r5]
	mul	r1, 65535
add	r1, 1
	mul	r1, r0
	mov	r0, 45
	mov	r4, r3
	div	r4, r1
	rem	r4, 256
	sub	r0, r4
	mul	r0, r1
	add	r0, r3
	mov	[r5], r0
	mov	x10, 1
.LBB129_33:
	mov	r0, -52
	mov	[x14+2], r6
	mov	x9, r6
add	x9, -2147483648
	mov	[x14+4], r2
	mov	[x14+1], r7
	jl	r7, r0, .LBB129_79
	jmp	.LBB129_34
.LBB129_34:
	inline execute store success score x5 vm_regs unless score r7 vm_regs matches ..0
	mul	x5, r7
	mov	x6, x5
	mul	x6, 78913
	div	x6, 262144
	rem	x6, 16384
	mul	x6, 7282
add	x6, 182050
	div	x6, 65536
	mov	x7, x5
	sub	x7, r7
add	x7, 128
	mov	r1, 0
	mov	x11, 99999999
	mov	x1, mcasm_static_50602a1580ab8762fe6e0bf21206ef78
	mul	x1, 4
	mov	x4, -2147483645
	mov	r0, 0
	mov	[x14+5], r0
.LBB129_35:                             // =>This Loop Header: Depth=1
                                        //     Child Loop BB129_45 Depth 2
                                        //     Child Loop BB129_48 Depth 2
                                        //     Child Loop BB129_66 Depth 2
	mov	x13, x6
add	x6, -1
	mov	x8, x14
	mul	x8, 4
add	x8, 24
	mov	x12, r1
	mov	r0, x5
	mov	r1, x6
	mov	r2, x8
	call	ryu_fill_pow10_split_exp
	mov	r0, x2
	mov	r1, x3
	mov	r2, x8
	mov	r3, x7
	call	ryu_mul_shift_mod1e9_exact
	jz	x12, .LBB129_50
	jmp	.LBB129_36
.LBB129_36:                             //   in Loop: Header=BB129_35 Depth=1
	mov	r0, x12
add	r0, -2147483639
	mov	r1, 9
	jg	r0, x9, .LBB129_76
	jmp	.LBB129_37
.LBB129_37:                             //   in Loop: Header=BB129_35 Depth=1
	mov	r0, x0
	add	r0, x10
	mov	r1, r0
	rem	r1, 4
	jz	rax, .LBB129_39
	jmp	.LBB129_38
.LBB129_38:                             // %memcpy.exit66
                                        //   in Loop: Header=BB129_35 Depth=1
	mov	r2, rax
	div	r2, 2
	mov	r3, r2
	div	r3, 1073741824
	mul	r3, -2147483648
	sub	r2, r3
	mov	r3, r2
	div	r3, 10000
	mov	r4, r3
	mul	r4, 2
	mul	r3, 20000
	mov	r5, rax
	sub	r5, r3
add	r5, -2147483648
	inline execute store success score r3 vm_regs if score r5 vm_regs matches -2147473648..
	add	r3, r4
	mov	r5, r3
	mul	r5, -10000
	add	r5, rax
	mov	r4, r5
	div	r4, 2
	mov	r6, r4
	div	r6, 1073741824
	mul	r6, -2147483648
	sub	r4, r6
	div	r4, 100
	mov	r6, r4
	mul	r6, 2
	mul	r4, 200
	mov	r7, r5
	sub	r7, r4
add	r7, -2147483648
	inline execute store success score r4 vm_regs if score r7 vm_regs matches -2147483548..
	add	r4, r6
	mov	r7, r0
	mov	t0, r4
	mul	t0, -100
	add	t0, r5
	mul	t0, 2
	add	t0, x1
add	r7, 7
	mov	r6, t0
add	r6, 1
	mov	r5, t0
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	t1, t0
	rem	t1, 4
	div	t1, 2
	div	t0, 4
	mov	t0, [t0]
	mul	t1, 65535
add	t1, 1
	mul	t1, r5
	div	t0, t1
	rem	t0, 256
	mov	r5, r0
add	r5, 8
	rem	t0, 256
	mov	t1, r7
	rem	t1, 2
	mul	t1, 255
add	t1, 1
	mov	t2, r7
	rem	t2, 4
	div	r7, 4
	mov	t3, [r7]
	div	t2, 2
	mul	t2, 65535
add	t2, 1
	mul	t2, t1
	mov	t1, t3
	div	t1, t2
	rem	t1, 256
	sub	t0, t1
	mul	t0, t2
	add	t0, t3
	mov	[r7], t0
	mov	r7, r6
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r6
	rem	t0, 4
	div	t0, 2
	div	r6, 4
	mov	r6, [r6]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	div	r6, t0
	rem	r6, 256
	rem	r6, 256
	mov	r7, r5
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r5
	rem	t0, 4
	div	r5, 4
	mov	t1, [r5]
	div	t0, 2
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	mov	r7, t1
	div	r7, t0
	rem	r7, 256
	sub	r6, r7
	mul	r6, t0
	add	r6, t1
	mov	[r5], r6
	mov	r6, r0
	mul	r4, 2
	add	r4, x1
add	r6, 5
	mov	r5, r4
add	r5, 1
	mov	r7, r4
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r4
	rem	t0, 4
	div	t0, 2
	div	r4, 4
	mov	t1, [r4]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	div	t1, t0
	rem	t1, 256
	mov	r4, r0
add	r4, 6
	rem	t1, 256
	mov	r7, r6
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r6
	rem	t0, 4
	div	r6, 4
	mov	t2, [r6]
	div	t0, 2
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	mov	r7, t2
	div	r7, t0
	rem	r7, 256
	sub	t1, r7
	mul	t1, t0
	add	t1, t2
	mov	[r6], t1
	mov	r6, r5
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r5
	rem	r7, 4
	div	r7, 2
	div	r5, 4
	mov	r5, [r5]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	div	r5, r7
	rem	r5, 256
	rem	r5, 256
	mov	r6, r4
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r4
	rem	r7, 4
	div	r4, 4
	mov	t0, [r4]
	div	r7, 2
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	mov	r6, t0
	div	r2, 100000000
	div	r6, r7
	mov	t1, r2
	mul	t1, 2
	mul	r2, 200000000
	sub	rax, r2
add	rax, -2147483648
	inline execute store success score r2 vm_regs if score rax vm_regs matches -2047483648..
	add	r2, t1
	rem	r6, 256
	mov	t1, r2
	mul	t1, -10000
	add	t1, r3
	sub	r5, r6
	mov	r3, t1
	div	r3, 2
	mul	r5, r7
	mov	r6, r3
	div	r6, 1073741824
	mul	r6, -2147483648
	sub	r3, r6
	div	r3, 100
	add	r5, t0
	mov	r6, r3
	mul	r6, 2
	mul	r3, 200
	mov	r7, t1
	sub	r7, r3
add	r7, -2147483648
	inline execute store success score r3 vm_regs if score r7 vm_regs matches -2147483548..
	add	r3, r6
	mov	[r4], r5
	mov	r4, r3
	mul	r4, -100
	add	r4, t1
	mul	r4, 2
	mov	r6, r0
	add	r4, x1
add	r6, 3
	mov	r5, r4
add	r5, 1
	mov	r7, r4
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r4
	rem	t0, 4
	div	t0, 2
	div	r4, 4
	mov	t1, [r4]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	div	t1, t0
	rem	t1, 256
	mov	r4, r0
add	r4, 4
	rem	t1, 256
	mov	r7, r6
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r6
	rem	t0, 4
	div	r6, 4
	mov	t2, [r6]
	div	t0, 2
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	mov	r7, t2
	div	r7, t0
	rem	r7, 256
	sub	t1, r7
	mul	t1, t0
	add	t1, t2
	mov	[r6], t1
	mov	r6, r5
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r5
	rem	r7, 4
	div	r7, 2
	div	r5, 4
	mov	r5, [r5]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	div	r5, r7
	rem	r5, 256
	rem	r5, 256
	mov	r6, r4
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r4
	rem	r7, 4
	div	r4, 4
	mov	t0, [r4]
	div	r7, 2
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	mov	r6, t0
	div	r6, r7
	rem	r6, 256
	sub	r5, r6
	mul	r5, r7
	add	r5, t0
	mov	[r4], r5
	mul	r3, 2
	add	r3, x1
	mov	r5, r0
add	r5, 1
	mov	r4, r3
add	r4, 1
	mov	r6, r3
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r3
	rem	r7, 4
	div	r7, 2
	div	r3, 4
	mov	r3, [r3]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	div	r3, r7
	rem	r3, 256
	rem	r3, 256
	mov	r6, r5
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r5
	rem	r7, 4
	div	r5, 4
	mov	t0, [r5]
	div	r7, 2
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	mov	r6, t0
	div	r6, r7
	rem	r6, 256
	sub	r3, r6
	mul	r3, r7
	add	r3, t0
	mov	[r5], r3
	mov	r3, r0
add	r3, 2
	mov	r5, r4
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r4
	rem	r6, 4
	div	r6, 2
	div	r4, 4
	mov	r4, [r4]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r4, r6
	rem	r4, 256
	rem	r4, 256
	mov	r5, r3
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r3
	rem	r6, 4
	div	r3, 4
	mov	r7, [r3]
	div	r6, 2
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	mov	r5, r7
	div	r5, r6
	rem	r5, 256
	sub	r4, r5
	mul	r4, r6
	add	r4, r7
	mov	[r3], r4
add	r2, 48
	rem	r2, 256
	mov	r3, r0
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	div	r0, 4
	mov	r4, [r0]
	div	r1, 2
	mul	r1, 65535
add	r1, 1
	mul	r1, r3
	mov	r3, r4
	div	r3, r1
	rem	r3, 256
	sub	r2, r3
	mul	r2, r1
	add	r2, r4
	mov	[r0], r2
	jmp	.LBB129_49
.LBB129_39:                             //   in Loop: Header=BB129_35 Depth=1
	mov	r3, 9
	mov	r2, r0
	jz	r1, .LBB129_44
	jmp	.LBB129_40
.LBB129_40:                             // %.preheader117.preheader
                                        //   in Loop: Header=BB129_35 Depth=1
	mov	r2, r0
add	r2, 1
	mov	r3, r0
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r0
	div	r4, 4
	mov	r5, [r4]
	div	r1, 2
	mul	r1, 65535
add	r1, 1
	mul	r1, r3
	mov	r3, r5
	div	r3, r1
	rem	r3, 256
	mov	r6, 48
	sub	r6, r3
	mul	r6, r1
	add	r6, r5
	mov	[r4], r6
	mov	r1, r2
	rem	r1, 4
	mov	r3, 8
	jz	r1, .LBB129_44
	jmp	.LBB129_41
.LBB129_41:                             // %.preheader117.1
                                        //   in Loop: Header=BB129_35 Depth=1
	mov	r2, r0
	mov	r1, r0
add	r1, 1
add	r2, 2
	mov	r3, r1
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r1
	rem	r4, 4
	div	r1, 4
	mov	r5, [r1]
	div	r4, 2
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	mov	r3, r5
	div	r3, r4
	rem	r3, 256
	mov	r6, 48
	sub	r6, r3
	mul	r6, r4
	add	r6, r5
	mov	[r1], r6
	mov	r1, r2
	rem	r1, 4
	mov	r3, 7
	jz	r1, .LBB129_44
	jmp	.LBB129_42
.LBB129_42:                             // %.preheader117.2
                                        //   in Loop: Header=BB129_35 Depth=1
	mov	r2, r0
	mov	r1, r0
add	r1, 2
add	r2, 3
	mov	r3, r1
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r1
	rem	r4, 4
	div	r1, 4
	mov	r5, [r1]
	div	r4, 2
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	mov	r3, r5
	div	r3, r4
	rem	r3, 256
	mov	r6, 48
	sub	r6, r3
	mul	r6, r4
	add	r6, r5
	mov	[r1], r6
	mov	r1, r2
	rem	r1, 4
	mov	r3, 6
	jz	r1, .LBB129_44
	jmp	.LBB129_43
.LBB129_43:                             // %.preheader117.3
                                        //   in Loop: Header=BB129_35 Depth=1
	mov	r2, r0
add	r0, 3
add	r2, 4
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r3, r0
	rem	r3, 4
	div	r0, 4
	mov	r4, [r0]
	div	r3, 2
	mul	r3, 65535
add	r3, 1
	mul	r3, r1
	mov	r1, r4
	div	r1, r3
	rem	r1, 256
	mov	r5, 48
	sub	r5, r1
	mul	r5, r3
	add	r5, r4
	mov	[r0], r5
	mov	r3, 5
.LBB129_44:                             // %.thread.preheader
                                        //   in Loop: Header=BB129_35 Depth=1
.LBB129_45:                             // %.thread
                                        //   Parent Loop BB129_35 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r0, r3
	mov	r1, r2
add	r2, 4
	div	r1, 4
	mov	[r1], 808464432
add	r0, 2147483644
add	r3, -4
	jg	r0, x4, .LBB129_45
	jmp	.LBB129_46
.LBB129_46:                             // %.loopexit5.i71
                                        //   in Loop: Header=BB129_35 Depth=1
	jz	r3, .LBB129_49
	jmp	.LBB129_47
.LBB129_47:                             // %.preheader116.preheader
                                        //   in Loop: Header=BB129_35 Depth=1
	mov	r0, 0
.LBB129_48:                             // %.preheader116
                                        //   Parent Loop BB129_35 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r1, r2
	add	r1, r0
	mov	r4, r1
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r1
	rem	r5, 4
	div	r1, 4
	mov	r6, [r1]
	div	r5, 2
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	mov	r4, r6
	div	r4, r5
	rem	r4, 256
	mov	r7, 48
	sub	r7, r4
	mul	r7, r5
	add	r7, r6
add	r0, 1
	mov	[r1], r7
	jne	r3, r0, .LBB129_48
	jmp	.LBB129_49
.LBB129_49:                             // %memset.exit73
                                        //   in Loop: Header=BB129_35 Depth=1
add	x12, 9
add	x10, 9
	mov	r1, x12
	jmp	.LBB129_77
.LBB129_50:                             //   in Loop: Header=BB129_35 Depth=1
	mov	r1, 0
	jz	rax, .LBB129_77
	jmp	.LBB129_51
.LBB129_51:                             //   in Loop: Header=BB129_35 Depth=1
	mov	r0, rax
add	r0, -2147483648
	mov	r1, -1147483648
	jl	r0, r1, .LBB129_53
	jmp	.LBB129_52
.LBB129_52:
	call	abort
.LBB129_53:                             //   in Loop: Header=BB129_35 Depth=1
	mov	r1, 9
	jg	rax, x11, .LBB129_62
	jmp	.LBB129_54
.LBB129_54:                             //   in Loop: Header=BB129_35 Depth=1
	mov	r1, 8
	mov	r0, 9999999
	jg	rax, r0, .LBB129_62
	jmp	.LBB129_55
.LBB129_55:                             //   in Loop: Header=BB129_35 Depth=1
	mov	r1, 7
	mov	r0, 999999
	jg	rax, r0, .LBB129_62
	jmp	.LBB129_56
.LBB129_56:                             //   in Loop: Header=BB129_35 Depth=1
	mov	r1, 6
	mov	r0, 99999
	jg	rax, r0, .LBB129_62
	jmp	.LBB129_57
.LBB129_57:                             //   in Loop: Header=BB129_35 Depth=1
	mov	r1, 5
	mov	r0, 9999
	jg	rax, r0, .LBB129_62
	jmp	.LBB129_58
.LBB129_58:                             //   in Loop: Header=BB129_35 Depth=1
	mov	r1, 4
	mov	r0, 999
	jg	rax, r0, .LBB129_62
	jmp	.LBB129_59
.LBB129_59:                             //   in Loop: Header=BB129_35 Depth=1
	mov	r1, 3
	mov	r0, 99
	jg	rax, r0, .LBB129_62
	jmp	.LBB129_60
.LBB129_60:                             //   in Loop: Header=BB129_35 Depth=1
	mov	r1, 2
	mov	r0, 9
	jg	rax, r0, .LBB129_62
	jmp	.LBB129_61
.LBB129_61:                             //   in Loop: Header=BB129_35 Depth=1
	mov	r1, 1
.LBB129_62:                             //   in Loop: Header=BB129_35 Depth=1
	mov	r2, x6
	mul	r2, 9
	add	r2, r1
	mov	r0, r1
add	r0, -2147483648
add	r2, -1
	mov	[x14+5], r2
	jg	r0, x9, .LBB129_76
	jmp	.LBB129_63
.LBB129_63:                             //   in Loop: Header=BB129_35 Depth=1
	mov	r0, [x14+4]
	jz	r0, .LBB129_74
	jmp	.LBB129_64
.LBB129_64:                             //   in Loop: Header=BB129_35 Depth=1
	mov	r0, x0
	add	r0, x10
	mov	r4, 0
	mov	r2, r0
	add	r2, r1
	mov	r3, 10000
	jl	rax, r3, .LBB129_68
	jmp	.LBB129_65
.LBB129_65:                             //   in Loop: Header=BB129_35 Depth=1
	mov	r3, 0
.LBB129_66:                             // %memcpy.exit74
                                        //   Parent Loop BB129_35 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r4, rax
	mov	r5, r4
	div	r5, 2
	mov	r6, r5
	div	r6, 1073741824
	mul	r6, -2147483648
	sub	r5, r6
	div	r5, 10000
	mov	r6, r5
	mul	r6, 2
	mul	r5, 20000
	mov	r7, r4
	sub	r7, r5
add	r7, -2147483648
	inline execute store success score rax vm_regs if score r7 vm_regs matches -2147473648..
	add	rax, r6
	mov	r5, rax
	mul	r5, -10000
	add	r5, r4
	mov	r6, r5
	div	r6, 2
	mov	r7, r6
	div	r7, 1073741824
	mul	r7, -2147483648
	sub	r6, r7
	div	r6, 100
	mov	r7, r6
	mul	r7, 2
	mul	r6, 200
	mov	t0, r5
	sub	t0, r6
add	t0, -2147483648
	inline execute store success score r6 vm_regs if score t0 vm_regs matches -2147483548..
	add	r6, r7
	mov	t1, r6
	mul	t1, -100
	add	t1, r5
	mov	r5, r2
	add	r5, r3
	mul	t1, 2
	mov	t0, r5
	add	t1, x1
add	t0, -1
	mov	r7, t1
add	r7, 1
	mov	t2, t1
	rem	t2, 2
	mul	t2, 255
add	t2, 1
	mov	t3, t1
	rem	t3, 4
	div	t3, 2
	div	t1, 4
	mov	t1, [t1]
	mul	t3, 65535
add	t3, 1
	mul	t3, t2
	div	t1, t3
	rem	t1, 256
	rem	t1, 256
	mov	t2, t0
	rem	t2, 2
	mul	t2, 255
add	t2, 1
	mov	t3, t0
	rem	t3, 4
	div	t0, 4
	mov	t4, [t0]
	div	t3, 2
	mul	t3, 65535
add	t3, 1
	mul	t3, t2
	mov	t2, t4
	div	t2, t3
	rem	t2, 256
	sub	t1, t2
	mul	t1, t3
	add	t1, t4
	mov	[t0], t1
	mov	t0, r7
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r7
	rem	t1, 4
	div	t1, 2
	div	r7, 4
	mov	r7, [r7]
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	div	r7, t1
	rem	r7, 256
	rem	r7, 256
	mov	t0, r5
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r5
	rem	t1, 4
	mov	t2, r5
	div	t2, 4
	mov	t3, [t2]
	div	t1, 2
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	mov	t0, t3
	div	t0, t1
	rem	t0, 256
	sub	r7, t0
	mul	r7, t1
	add	r7, t3
	mov	[t2], r7
	mul	r6, 2
	mov	t0, r5
	add	r6, x1
add	t0, -3
	mov	r7, r6
add	r7, 1
	mov	t1, r6
	rem	t1, 2
	mul	t1, 255
add	t1, 1
	mov	t2, r6
	rem	t2, 4
	div	t2, 2
	div	r6, 4
	mov	r6, [r6]
	mul	t2, 65535
add	t2, 1
	mul	t2, t1
	div	r6, t2
	rem	r6, 256
add	r5, -2
	rem	r6, 256
	mov	t1, t0
	rem	t1, 2
	mul	t1, 255
add	t1, 1
	mov	t2, t0
	rem	t2, 4
	div	t0, 4
	mov	t3, [t0]
	div	t2, 2
	mul	t2, 65535
add	t2, 1
	mul	t2, t1
	mov	t1, t3
	div	t1, t2
	rem	t1, 256
	sub	r6, t1
	mul	r6, t2
	add	r6, t3
	mov	[t0], r6
	mov	r6, r7
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	t0, r7
	rem	t0, 4
	div	t0, 2
	div	r7, 4
	mov	r7, [r7]
	mul	t0, 65535
add	t0, 1
	mul	t0, r6
	div	r7, t0
	rem	r7, 256
	rem	r7, 256
	mov	r6, r5
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	t0, r5
	rem	t0, 4
	div	r5, 4
	mov	t1, [r5]
	div	t0, 2
	mul	t0, 65535
add	t0, 1
	mul	t0, r6
	mov	r6, t1
	div	r6, t0
	rem	r6, 256
	sub	r7, r6
	mul	r7, t0
	add	r7, t1
	mov	[r5], r7
add	r3, -4
	jg	r4, x11, .LBB129_66
	jmp	.LBB129_67
.LBB129_67:                             // %.loopexit115.loopexit
                                        //   in Loop: Header=BB129_35 Depth=1
	mov	r4, 0
	sub	r4, r3
.LBB129_68:                             // %.loopexit115
                                        //   in Loop: Header=BB129_35 Depth=1
	mov	r3, 100
	jl	rax, r3, .LBB129_70
	jmp	.LBB129_69
.LBB129_69:                             // %memcpy.exit76.loopexit
                                        //   in Loop: Header=BB129_35 Depth=1
	mov	r3, rax
	div	r3, 4
	rem	r3, 16384
	mul	r3, 4
	div	r3, 4
	mul	r3, 5243
	div	r3, 131072
	mov	r6, r3
	mul	r6, -100
	add	r6, rax
	rem	r6, 65536
	sub	r2, r4
	mul	r6, 2
	mov	r5, r2
	add	r6, x1
add	r5, -1
	mov	r4, r6
add	r4, 1
	mov	r7, r6
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r6
	rem	t0, 4
	div	t0, 2
	div	r6, 4
	mov	r6, [r6]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	div	r6, t0
	rem	r6, 256
	mov	r7, r5
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r5
	rem	t0, 4
	div	t0, 2
	div	r5, 4
	mov	t1, [r5]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	rem	r6, 256
	mov	r7, t1
	div	r7, t0
	rem	r7, 256
	sub	r6, r7
	mul	r6, t0
	add	r6, t1
	mov	[r5], r6
	mov	r5, r4
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r4
	rem	r6, 4
	div	r6, 2
	div	r4, 4
	mov	r4, [r4]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r4, r6
	rem	r4, 256
	mov	r5, r2
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r2
	rem	r6, 4
	div	r6, 2
	div	r2, 4
	mov	r7, [r2]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	rem	r4, 256
	mov	r5, r7
	div	r5, r6
	rem	r5, 256
	sub	r4, r5
	mul	r4, r6
	add	r4, r7
	mov	[r2], r4
	mov	rax, r3
.LBB129_70:                             // %memcpy.exit76
                                        //   in Loop: Header=BB129_35 Depth=1
	mov	r2, r0
add	r2, 1
	mov	r3, 10
	jl	rax, r3, .LBB129_72
	jmp	.LBB129_71
.LBB129_71:                             //   in Loop: Header=BB129_35 Depth=1
	mul	rax, 2
	add	rax, x1
	mov	r3, rax
add	r3, 1
	mov	r4, r3
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r3
	rem	r5, 4
	div	r5, 2
	div	r3, 4
	mov	r3, [r3]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	r3, r5
	rem	r3, 256
	mov	r4, r0
add	r4, 2
	rem	r3, 256
	mov	r5, r4
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r4
	rem	r6, 4
	div	r4, 4
	mov	r7, [r4]
	div	r6, 2
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	mov	r5, r7
	div	r5, r6
	rem	r5, 256
	sub	r3, r5
	mul	r3, r6
	add	r3, r7
	mov	[r4], r3
	mov	r3, r2
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r2
	rem	r4, 4
	div	r2, 4
	mov	r5, [r2]
	div	r4, 2
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	mov	r3, r5
	div	r3, r4
	rem	r3, 256
	mov	r6, 46
	sub	r6, r3
	mul	r6, r4
	add	r6, r5
	mov	[r2], r6
	mov	r2, rax
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, rax
	rem	r3, 4
	div	r3, 2
	div	rax, 4
	mov	rax, [rax]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	div	rax, r3
	rem	rax, 256
	jmp	.LBB129_73
.LBB129_72:                             //   in Loop: Header=BB129_35 Depth=1
	mov	r3, r2
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r2
	rem	r4, 4
	div	r2, 4
	mov	r5, [r2]
	div	r4, 2
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	mov	r3, r5
	div	r3, r4
	rem	r3, 256
	mov	r6, 46
	sub	r6, r3
	mul	r6, r4
	add	r6, r5
	mov	[r2], r6
	mov	r2, rax
	div	r2, 16
	rem	r2, 4
	mul	r2, 16
	sub	rax, r2
add	rax, 48
.LBB129_73:                             //   in Loop: Header=BB129_35 Depth=1
	mov	r2, r0
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r0
	rem	r3, 4
	div	r3, 2
	div	r0, 4
	mov	r4, [r0]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	rem	rax, 256
	mov	r2, r4
	div	r2, r3
	rem	r2, 256
	sub	rax, r2
	mul	rax, r3
	add	rax, r4
	mov	[r0], rax
	mov	r0, r1
add	r0, 1
	jmp	.LBB129_75
.LBB129_74:                             //   in Loop: Header=BB129_35 Depth=1
	mov	r0, x0
	add	r0, x10
add	rax, 48
	mov	r2, r0
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r0
	rem	r3, 4
	div	r3, 2
	div	r0, 4
	mov	r4, [r0]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	rem	rax, 256
	mov	r2, r4
	div	r2, r3
	rem	r2, 256
	sub	rax, r2
	mul	rax, r3
	add	rax, r4
	mov	[r0], rax
	mov	r0, 1
.LBB129_75:                             //   in Loop: Header=BB129_35 Depth=1
	add	x10, r0
	jmp	.LBB129_77
.LBB129_76:
	jmp	.LBB129_130
.LBB129_77:                             //   in Loop: Header=BB129_35 Depth=1
	mov	r0, 1
	jg	x13, r0, .LBB129_35
	jmp	.LBB129_78
.LBB129_78:
	mov	x5, 0
	mov	r0, [x14+1]
	mov	t5, 0
	jl	r0, x5, .LBB129_80
	jmp	.LBB129_129
.LBB129_79:
	mov	r0, -1
	sub	r0, r7
	mul	r0, 78913
	div	r0, 262144
	rem	r0, 16384
add	r0, -15
	rem	r0, 65536
	mul	r0, 58255
	div	r0, 524288
	rem	r0, 8192
	mov	r1, r0
add	r1, -1
add	r0, -2147483648
	inline execute store success score x5 vm_regs unless score r0 vm_regs matches ..-2147483647
	mul	x5, r1
	mov	r0, 0
	mov	[x14+5], r0
	mov	r1, 0
.LBB129_80:
	mov	r0, [x14+1]
	sub	t5, r0
	mov	t6, 200
	mov	x1, -2147483645
	mov	r0, mcasm_static_50602a1580ab8762fe6e0bf21206ef78
	mul	r0, 4
	mov	[x14+3], r0
	mov	x12, r1
.LBB129_81:                             // =>This Loop Header: Depth=1
                                        //     Child Loop BB129_117 Depth 2
                                        //     Child Loop BB129_96 Depth 2
                                        //     Child Loop BB129_99 Depth 2
	mov	x4, x5
	mov	[x14+11], 0
	mov	[x14+10], 0
	mov	[x14+9], 0
	mov	[x14+8], 0
	mov	[x14+7], 0
	mov	[x14+6], 0
add	x5, 1
	jz	x4, .LBB129_83
	jmp	.LBB129_82
.LBB129_82:                             //   in Loop: Header=BB129_81 Depth=1
	mov	r0, x4
	mul	r0, 9
	jg	r0, t5, .LBB129_84
	jmp	.LBB129_83
.LBB129_83:                             //   in Loop: Header=BB129_81 Depth=1
	mov	x11, x9
	mov	x9, x0
	mov	x0, x10
	mov	r2, x14
	mul	r2, 4
add	r2, 24
	mov	x10, t5
	mov	r0, t5
	mov	r1, x5
	call	ryu_fill_pow10_split_2_exp
	mov	r6, [x14+6]
	mov	r0, x3
	mov	r4, r6
	div	r4, 65536
	rem	r4, 65536
	rem	r0, 65536
	mov	r1, r4
	mov	r5, r6
	rem	r5, 65536
	mul	r1, r0
	mov	r2, r5
	mul	r2, r0
	div	r2, 65536
	rem	r2, 65536
	add	r2, r1
	mov	t0, [x14+7]
	mov	r3, r2
	div	r3, 65536
	rem	r3, 65536
	rem	r2, 65536
	mov	r1, x3
	div	r1, 65536
	rem	r1, 65536
	mov	t1, r5
	mul	t1, r1
	add	t1, r2
	div	t1, 65536
	rem	t1, 65536
	add	t1, r3
	mov	r7, r4
	mul	r7, r1
	mov	r3, x2
	rem	r3, 65536
	mov	r2, r4
	mul	r2, r3
	mov	t2, r5
	mul	t2, r3
	div	t2, 65536
	rem	t2, 65536
	add	t2, r2
	add	r7, t1
	mov	t1, t2
	div	t1, 65536
	rem	t1, 65536
	rem	t2, 65536
	mov	r2, x2
	div	r2, 65536
	rem	r2, 65536
	mul	r5, r2
	add	r5, t2
	div	r5, 65536
	rem	r5, 65536
	add	r5, t1
	mul	r4, r2
	add	r4, r5
	mov	t3, t0
	mul	t3, x2
	mul	r6, x3
add	r6, -2147483648
	add	r4, t3
	mov	t1, r6
	add	t1, r4
	mov	r5, t0
	div	r5, 65536
	rem	r5, 65536
	inline execute store success score t1 vm_regs if score t1 vm_regs < r6 vm_regs
	mov	r6, r5
	mov	t2, t0
	rem	t2, 65536
	mul	r6, r3
	mov	t4, t2
	mul	t4, r3
	div	t4, 65536
	rem	t4, 65536
	add	t4, r6
	add	t1, r7
	mov	r6, t4
	div	r6, 65536
	rem	r6, 65536
	rem	t4, 65536
	mov	r7, t2
	mul	r7, r2
	add	r7, t4
	div	r7, 65536
	rem	r7, 65536
	add	r7, r6
	mov	r6, r5
	mul	r6, r2
	add	r6, r7
add	r4, -2147483648
add	t3, -2147483648
	inline execute store success score r4 vm_regs if score r4 vm_regs < t3 vm_regs
	add	r4, r6
	mul	t0, x3
	add	t1, r4
	mov	r6, t0
	add	r6, t1
add	t0, -2147483648
	mov	r7, r6
add	r7, -2147483648
	inline execute store success score t0 vm_regs if score r7 vm_regs < t0 vm_regs
add	t1, -2147483648
add	r4, -2147483648
	mov	t3, r5
	mul	t3, r0
	mov	t4, t2
	mul	t4, r0
	div	t4, 65536
	rem	t4, 65536
	add	t4, t3
	inline execute store success score r4 vm_regs if score t1 vm_regs < r4 vm_regs
	mov	t3, t4
	div	t3, 65536
	rem	t3, 65536
	rem	t4, 65536
	mul	t2, r1
	add	t2, t4
	div	t2, 65536
	rem	t2, 65536
	mov	t1, [x14+8]
	add	t2, t3
	mul	r5, r1
	add	r5, t2
	add	r5, r4
	mov	t2, t1
	div	t2, 65536
	rem	t2, 65536
	add	r5, t0
	mov	r4, t2
	mov	t4, t1
	rem	t4, 65536
	mul	r4, r3
	mov	t0, t4
	mul	t0, r3
	div	t0, 65536
	rem	t0, 65536
	add	t0, r4
	mov	x13, [x14+9]
	mov	r4, t0
	div	r4, 65536
	rem	r4, 65536
	rem	t0, 65536
	mov	t3, t4
	mul	t3, r2
	add	t3, t0
	div	t3, 65536
	rem	t3, 65536
	add	t3, r4
	mov	t0, t2
	mul	t0, r2
	add	t0, t3
	mov	t3, t1
	mov	r4, t2
	mul	r4, r0
	mov	t5, t4
	mul	t5, r0
	div	t5, 65536
	rem	t5, 65536
	add	t5, r4
	mul	t3, x2
	mov	r4, t5
	div	r4, 65536
	rem	r4, 65536
	rem	t5, 65536
	mul	t4, r1
	add	t4, t5
	div	t4, 65536
	rem	t4, 65536
	add	t4, r4
	mul	t2, r1
	mov	r4, x13
	div	r4, 65536
	rem	r4, 65536
	add	t2, t4
	mov	t5, r4
	mov	t4, x13
	rem	t4, 65536
	mul	t5, r3
	mov	t6, t4
	mul	t6, r3
	div	t6, 65536
	rem	t6, 65536
	add	t6, t5
	mul	t1, x3
	mov	t5, t6
	div	t5, 65536
	rem	t5, 65536
	rem	t6, 65536
	mov	t7, t4
	mul	t7, r2
	add	t7, t6
	div	t7, 65536
	rem	t7, 65536
	add	t7, t5
	mov	t5, r4
	mul	t5, r2
	add	t5, t7
	mov	t6, x13
	mov	t7, r4
	mul	t7, r0
	mov	rax, t4
	mul	rax, r0
	div	rax, 65536
	rem	rax, 65536
	add	rax, t7
	mul	t6, x2
	mov	t7, rax
	div	t7, 65536
	rem	t7, 65536
	rem	rax, 65536
	mul	t4, r1
	add	t4, rax
	div	t4, 65536
	rem	t4, 65536
	add	t4, t7
	mul	r4, r1
	add	r4, t4
	mul	x13, x3
	add	t6, t0
add	t0, -2147483648
	mov	t4, t6
add	t4, -2147483648
	inline execute store success score t0 vm_regs if score t4 vm_regs < t0 vm_regs
	add	t0, t5
	add	t6, t1
add	t3, -2147483648
	add	r6, t3
	inline execute store success score t3 vm_regs if score r6 vm_regs < t3 vm_regs
	add	t3, r5
	add	t3, t6
add	t6, -2147483648
	inline execute store success score t1 vm_regs if score t6 vm_regs < t4 vm_regs
	add	t1, t2
	inline execute store success score t4 vm_regs if score t3 vm_regs = r5 vm_regs
add	r5, -2147483648
add	t3, -2147483648
	mov	t2, [x14+10]
	inline execute store success score t3 vm_regs if score t3 vm_regs < r5 vm_regs
	inline execute store success score r5 vm_regs if score r6 vm_regs < r7 vm_regs
	sub	r5, t3
	mul	r5, t4
	mov	r6, t2
	div	r6, 65536
	rem	r6, 65536
	add	r5, t3
	mov	r7, r6
	mov	t6, t2
	rem	t6, 65536
	mul	r7, r3
	mov	t3, t6
	mul	t3, r3
	div	t3, 65536
	rem	t3, 65536
	add	t3, r7
	mov	r7, [x14+11]
	mov	t4, t3
	div	t4, 65536
	rem	t4, 65536
	rem	t3, 65536
	mov	t7, t6
	mul	t7, r2
	add	t7, t3
	div	t7, 65536
	rem	t7, 65536
	add	t7, t4
	mov	t5, r6
	mul	t5, r2
	add	t5, t7
	mov	t4, t2
	mov	t3, r6
	mul	t3, r0
	mov	t7, t6
	mul	t7, r0
	div	t7, 65536
	rem	t7, 65536
	add	t7, t3
	mul	t4, x2
	mov	t3, t7
	div	t3, 65536
	rem	t3, 65536
	rem	t7, 65536
	mul	t6, r1
	add	t6, t7
	div	t6, 65536
	rem	t6, 65536
	add	t6, t3
	mul	r6, r1
	mov	t3, r7
	div	t3, 65536
	rem	t3, 65536
	add	r6, t6
	mov	t7, t3
	mul	t7, r3
	mov	t6, r7
	rem	t6, 65536
	mul	r3, t6
	div	r3, 65536
	rem	r3, 65536
	add	r3, t7
	mul	t2, x3
	mov	t7, r3
	div	t7, 65536
	rem	t7, 65536
	rem	r3, 65536
	mov	rax, t6
	mul	rax, r2
	add	rax, r3
	div	rax, 65536
	rem	rax, 65536
	add	rax, t7
	mul	r2, t3
	add	r2, rax
	mov	r3, r7
	mov	t7, t3
	mul	t7, r0
	mul	r0, t6
	div	r0, 65536
	rem	r0, 65536
	add	r0, t7
	mul	r3, x2
	mov	t7, r0
	div	t7, 65536
	rem	t7, 65536
	rem	r0, 65536
	mul	t6, r1
	add	t6, r0
	div	t6, 65536
	rem	t6, 65536
	add	t6, t7
	mul	t3, r1
	add	t3, t6
	mul	r7, x3
	add	r3, t5
add	t5, -2147483648
	mov	r0, r3
add	r0, -2147483648
	inline execute store success score x6 vm_regs if score r0 vm_regs < t5 vm_regs
	add	x6, r2
	add	r3, t2
	add	x13, t4
add	t4, -2147483648
	mov	r1, x13
add	r1, -2147483648
	inline execute store success score r2 vm_regs if score r1 vm_regs < t4 vm_regs
	add	x13, t0
	add	r2, r4
	mov	r4, x13
add	r4, -2147483648
	inline execute store success score r1 vm_regs if score r4 vm_regs < r1 vm_regs
	add	x13, t1
	add	r1, r2
	mov	r2, x13
add	r2, -2147483648
	inline execute store success score x7 vm_regs if score r2 vm_regs < r4 vm_regs
	add	x7, r1
	add	x7, r3
add	r3, -2147483648
	inline execute store success score r0 vm_regs if score r3 vm_regs < r0 vm_regs
	add	r0, r6
	mov	r1, x6
	add	x6, r7
add	r1, -2147483648
	mov	r2, x6
add	r2, -2147483648
	inline execute store success score r1 vm_regs if score r2 vm_regs < r1 vm_regs
	add	x6, r0
	add	r1, t3
	mov	r0, x6
add	r0, -2147483648
	inline execute store success score r2 vm_regs if score r0 vm_regs < r2 vm_regs
	add	x6, r5
	add	r2, r1
	mov	r1, x6
add	r1, -2147483648
	inline execute store success score r1 vm_regs if score r1 vm_regs < r0 vm_regs
	add	r1, r2
	mov	x8, x6
	div	x8, 512
	mov	r2, 0
	mov	r3, 1000000000
	mul	x8, 512
	mov	r0, x6
	call	__umoddi3
	mov	r1, t0
	rem	r1, 1073741824
	mov	r2, 1000000000
	mov	r3, 0
	mov	r0, x8
	call	__udivdi3
	mul	rax, -1000000000
	add	x6, rax
	mov	x8, x13
	div	x8, 512
	mov	r2, 1000000000
	mov	r3, 0
	mul	x8, 512
	mov	r0, x7
	mov	r1, x6
	call	__udivdi3
	mul	rax, -1000000000
	add	x7, rax
	mov	r2, 1000000000
	mov	r3, 0
	mov	r0, x8
	mov	r1, x7
	call	__udivdi3
	mul	rax, -1000000000
	add	rax, x13
	jz	x12, .LBB129_101
	jmp	.LBB129_85
.LBB129_84:                             //   in Loop: Header=BB129_81 Depth=1
	mov	r1, 0
	jz	x12, .LBB129_128
	jmp	.LBB129_86
.LBB129_85:                             //   in Loop: Header=BB129_81 Depth=1
	mov	r0, x12
add	r0, -2147483639
	mov	r1, 9
	mov	t5, x10
	mov	x10, x0
	mov	x0, x9
	mov	x9, x11
	mov	t6, 200
	jg	r0, x9, .LBB129_127
	jmp	.LBB129_88
.LBB129_86:                             //   in Loop: Header=BB129_81 Depth=1
	mov	r1, 9
	mov	r0, x12
add	r0, -2147483639
	mov	rax, 0
	jg	r0, x9, .LBB129_127
	jmp	.LBB129_87
.LBB129_87:                             //   in Loop: Header=BB129_81 Depth=1
add	x12, 9
	mov	r0, x0
	add	r0, x10
	jmp	.LBB129_90
.LBB129_88:                             //   in Loop: Header=BB129_81 Depth=1
add	x12, 9
	mov	r0, x0
	add	r0, x10
	jz	rax, .LBB129_90
	jmp	.LBB129_89
.LBB129_89:                             // %memcpy.exit77
                                        //   in Loop: Header=BB129_81 Depth=1
	mov	r1, rax
	div	r1, 2
	mov	r2, r1
	div	r2, 1073741824
	mul	r2, -2147483648
	sub	r1, r2
	mov	r2, r1
	div	r2, 10000
	mov	r3, r2
	mul	r3, 2
	mul	r2, 20000
	mov	r4, rax
	sub	r4, r2
add	r4, -2147483648
	inline execute store success score r2 vm_regs if score r4 vm_regs matches -2147473648..
	add	r2, r3
	mov	r4, r2
	mul	r4, -10000
	add	r4, rax
	mov	r3, r4
	div	r3, 2
	mov	r5, r3
	div	r5, 1073741824
	mul	r5, -2147483648
	sub	r3, r5
	div	r3, 100
	mov	r5, r3
	mul	r5, 2
	mul	r3, 200
	mov	r6, r4
	sub	r6, r3
add	r6, -2147483648
	inline execute store success score r3 vm_regs if score r6 vm_regs matches -2147483548..
	add	r3, r5
	mov	r6, r0
	mov	r7, r3
	mul	r7, -100
	add	r7, r4
	mul	r7, 2
	mov	t3, [x14+3]
	add	r7, t3
add	r6, 7
	mov	r5, r7
add	r5, 1
	mov	r4, r7
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	t0, r7
	rem	t0, 4
	div	t0, 2
	div	r7, 4
	mov	r7, [r7]
	mul	t0, 65535
add	t0, 1
	mul	t0, r4
	div	r7, t0
	rem	r7, 256
	mov	r4, r0
add	r4, 8
	rem	r7, 256
	mov	t0, r6
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r6
	rem	t1, 4
	div	r6, 4
	mov	t2, [r6]
	div	t1, 2
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	mov	t0, t2
	div	t0, t1
	rem	t0, 256
	sub	r7, t0
	mul	r7, t1
	add	r7, t2
	mov	[r6], r7
	mov	r6, r5
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r5
	rem	r7, 4
	div	r7, 2
	div	r5, 4
	mov	r5, [r5]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	div	r5, r7
	rem	r5, 256
	rem	r5, 256
	mov	r6, r4
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r4
	rem	r7, 4
	div	r4, 4
	mov	t0, [r4]
	div	r7, 2
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	mov	r6, t0
	div	r6, r7
	rem	r6, 256
	sub	r5, r6
	mul	r5, r7
	add	r5, t0
	mov	[r4], r5
	mov	r5, r0
	mul	r3, 2
	add	r3, t3
add	r5, 5
	mov	r4, r3
add	r4, 1
	mov	r6, r3
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r3
	rem	r7, 4
	div	r7, 2
	div	r3, 4
	mov	t0, [r3]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	div	t0, r7
	rem	t0, 256
	mov	r3, r0
add	r3, 6
	rem	t0, 256
	mov	r6, r5
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r5
	rem	r7, 4
	div	r5, 4
	mov	t1, [r5]
	div	r7, 2
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	mov	r6, t1
	div	r6, r7
	rem	r6, 256
	sub	t0, r6
	mul	t0, r7
	add	t0, t1
	mov	[r5], t0
	mov	r5, r4
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r4
	rem	r6, 4
	div	r6, 2
	div	r4, 4
	mov	r4, [r4]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r4, r6
	rem	r4, 256
	rem	r4, 256
	mov	r5, r3
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r3
	rem	r6, 4
	div	r3, 4
	mov	r7, [r3]
	div	r6, 2
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	mov	r5, r7
	div	r1, 100000000
	div	r5, r6
	mov	t0, r1
	mul	t0, 2
	mul	r1, 200000000
	sub	rax, r1
add	rax, -2147483648
	inline execute store success score r1 vm_regs if score rax vm_regs matches -2047483648..
	add	r1, t0
	rem	r5, 256
	mov	t0, r1
	mul	t0, -10000
	add	t0, r2
	sub	r4, r5
	mov	r2, t0
	div	r2, 2
	mul	r4, r6
	mov	r5, r2
	div	r5, 1073741824
	mul	r5, -2147483648
	sub	r2, r5
	div	r2, 100
	add	r4, r7
	mov	r5, r2
	mul	r5, 2
	mul	r2, 200
	mov	r6, t0
	sub	r6, r2
add	r6, -2147483648
	inline execute store success score r2 vm_regs if score r6 vm_regs matches -2147483548..
	add	r2, r5
	mov	[r3], r4
	mov	r3, r2
	mul	r3, -100
	add	r3, t0
	mul	r3, 2
	mov	r5, r0
	add	r3, t3
add	r5, 3
	mov	r4, r3
add	r4, 1
	mov	r6, r3
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r3
	rem	r7, 4
	div	r7, 2
	div	r3, 4
	mov	t0, [r3]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	div	t0, r7
	rem	t0, 256
	mov	r3, r0
add	r3, 4
	rem	t0, 256
	mov	r6, r5
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r5
	rem	r7, 4
	div	r5, 4
	mov	t1, [r5]
	div	r7, 2
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	mov	r6, t1
	div	r6, r7
	rem	r6, 256
	sub	t0, r6
	mul	t0, r7
	add	t0, t1
	mov	[r5], t0
	mov	r5, r4
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r4
	rem	r6, 4
	div	r6, 2
	div	r4, 4
	mov	r4, [r4]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r4, r6
	rem	r4, 256
	rem	r4, 256
	mov	r5, r3
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r3
	rem	r6, 4
	div	r3, 4
	mov	r7, [r3]
	div	r6, 2
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	mov	r5, r7
	div	r5, r6
	rem	r5, 256
	sub	r4, r5
	mul	r4, r6
	add	r4, r7
	mov	[r3], r4
	mul	r2, 2
	add	r2, t3
	mov	r4, r0
add	r4, 1
	mov	r3, r2
add	r3, 1
	mov	r5, r2
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r2
	rem	r6, 4
	div	r6, 2
	div	r2, 4
	mov	r2, [r2]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r2, r6
	rem	r2, 256
	rem	r2, 256
	mov	r5, r4
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r4
	rem	r6, 4
	div	r4, 4
	mov	r7, [r4]
	div	r6, 2
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	mov	r5, r7
	div	r5, r6
	rem	r5, 256
	sub	r2, r5
	mul	r2, r6
	add	r2, r7
	mov	[r4], r2
	mov	r2, r0
add	r2, 2
	mov	r4, r3
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r3
	rem	r5, 4
	div	r5, 2
	div	r3, 4
	mov	r3, [r3]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	r3, r5
	rem	r3, 256
	rem	r3, 256
	mov	r4, r2
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r2
	rem	r5, 4
	div	r2, 4
	mov	r6, [r2]
	div	r5, 2
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	mov	r4, r6
	div	r4, r5
	rem	r4, 256
	sub	r3, r4
	mul	r3, r5
	add	r3, r6
	mov	[r2], r3
add	r1, 48
	rem	r1, 256
	mov	r2, r0
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r0
	rem	r3, 4
	div	r0, 4
	mov	r4, [r0]
	div	r3, 2
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	mov	r2, r4
	div	r2, r3
	rem	r2, 256
	sub	r1, r2
	mul	r1, r3
	add	r1, r4
	mov	[r0], r1
	jmp	.LBB129_100
.LBB129_90:                             //   in Loop: Header=BB129_81 Depth=1
	mov	r1, r0
	rem	r1, 4
	mov	r2, 9
	jz	r1, .LBB129_95
	jmp	.LBB129_91
.LBB129_91:                             // %.preheader111.preheader
                                        //   in Loop: Header=BB129_81 Depth=1
	mov	r1, x0
	add	r1, x10
	mov	r0, r1
add	r0, 1
	mov	r2, r1
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r1
	rem	r3, 4
	mov	r4, r1
	div	r4, 4
	mov	r5, [r4]
	div	r3, 2
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	mov	r2, r5
	div	r2, r3
	rem	r2, 256
	mov	r6, 48
	sub	r6, r2
	mul	r6, r3
	add	r6, r5
	mov	[r4], r6
	mov	r3, r0
	rem	r3, 4
	mov	r2, 8
	jz	r3, .LBB129_95
	jmp	.LBB129_92
.LBB129_92:                             // %.preheader111.1
                                        //   in Loop: Header=BB129_81 Depth=1
	mov	r0, r1
	mov	r2, r1
add	r2, 1
add	r0, 2
	mov	r3, r2
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r2
	rem	r4, 4
	div	r2, 4
	mov	r5, [r2]
	div	r4, 2
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	mov	r3, r5
	div	r3, r4
	rem	r3, 256
	mov	r6, 48
	sub	r6, r3
	mul	r6, r4
	add	r6, r5
	mov	[r2], r6
	mov	r3, r0
	rem	r3, 4
	mov	r2, 7
	jz	r3, .LBB129_95
	jmp	.LBB129_93
.LBB129_93:                             // %.preheader111.2
                                        //   in Loop: Header=BB129_81 Depth=1
	mov	r0, r1
	mov	r2, r1
add	r2, 2
add	r0, 3
	mov	r3, r2
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r2
	rem	r4, 4
	div	r2, 4
	mov	r5, [r2]
	div	r4, 2
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	mov	r3, r5
	div	r3, r4
	rem	r3, 256
	mov	r6, 48
	sub	r6, r3
	mul	r6, r4
	add	r6, r5
	mov	[r2], r6
	mov	r3, r0
	rem	r3, 4
	mov	r2, 6
	jz	r3, .LBB129_95
	jmp	.LBB129_94
.LBB129_94:                             // %.preheader111.3
                                        //   in Loop: Header=BB129_81 Depth=1
	mov	r0, r1
add	r1, 3
add	r0, 4
	mov	r2, r1
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r1
	rem	r3, 4
	div	r1, 4
	mov	r4, [r1]
	div	r3, 2
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	mov	r2, r4
	div	r2, r3
	rem	r2, 256
	mov	r5, 48
	sub	r5, r2
	mul	r5, r3
	add	r5, r4
	mov	[r1], r5
	mov	r2, 5
.LBB129_95:                             // %.thread98.preheader
                                        //   in Loop: Header=BB129_81 Depth=1
.LBB129_96:                             // %.thread98
                                        //   Parent Loop BB129_81 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r1, r2
	mov	r3, r0
add	r0, 4
	div	r3, 4
	mov	[r3], 808464432
add	r1, 2147483644
add	r2, -4
	jg	r1, x1, .LBB129_96
	jmp	.LBB129_97
.LBB129_97:                             // %.loopexit5.i82
                                        //   in Loop: Header=BB129_81 Depth=1
	jz	r2, .LBB129_100
	jmp	.LBB129_98
.LBB129_98:                             // %.preheader110.preheader
                                        //   in Loop: Header=BB129_81 Depth=1
	mov	r1, 0
.LBB129_99:                             // %.preheader110
                                        //   Parent Loop BB129_81 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r3, r0
	add	r3, r1
	mov	r4, r3
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r3
	rem	r5, 4
	div	r3, 4
	mov	r6, [r3]
	div	r5, 2
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	mov	r4, r6
	div	r4, r5
	rem	r4, 256
	mov	r7, 48
	sub	r7, r4
	mul	r7, r5
	add	r7, r6
add	r1, 1
	mov	[r3], r7
	jne	r2, r1, .LBB129_99
	jmp	.LBB129_100
.LBB129_100:                            // %memset.exit84
                                        //   in Loop: Header=BB129_81 Depth=1
add	x10, 9
	mov	r1, x12
	jmp	.LBB129_128
.LBB129_101:                            //   in Loop: Header=BB129_81 Depth=1
	mov	r1, 0
	mov	t5, x10
	mov	x10, x0
	mov	x0, x9
	mov	x9, x11
	mov	t6, 200
	jz	rax, .LBB129_128
	jmp	.LBB129_102
.LBB129_102:                            //   in Loop: Header=BB129_81 Depth=1
	mov	r0, rax
add	r0, -2147483648
	mov	r1, -1147483648
	jl	r0, r1, .LBB129_104
	jmp	.LBB129_103
.LBB129_103:
	call	abort
.LBB129_104:                            //   in Loop: Header=BB129_81 Depth=1
	mov	r1, 9
	mov	r0, 99999999
	jg	rax, r0, .LBB129_113
	jmp	.LBB129_105
.LBB129_105:                            //   in Loop: Header=BB129_81 Depth=1
	mov	r1, 8
	mov	r0, 9999999
	jg	rax, r0, .LBB129_113
	jmp	.LBB129_106
.LBB129_106:                            //   in Loop: Header=BB129_81 Depth=1
	mov	r1, 7
	mov	r0, 999999
	jg	rax, r0, .LBB129_113
	jmp	.LBB129_107
.LBB129_107:                            //   in Loop: Header=BB129_81 Depth=1
	mov	r1, 6
	mov	r0, 99999
	jg	rax, r0, .LBB129_113
	jmp	.LBB129_108
.LBB129_108:                            //   in Loop: Header=BB129_81 Depth=1
	mov	r1, 5
	mov	r0, 9999
	jg	rax, r0, .LBB129_113
	jmp	.LBB129_109
.LBB129_109:                            //   in Loop: Header=BB129_81 Depth=1
	mov	r1, 4
	mov	r0, 999
	jg	rax, r0, .LBB129_113
	jmp	.LBB129_110
.LBB129_110:                            //   in Loop: Header=BB129_81 Depth=1
	mov	r1, 3
	mov	r0, 99
	jg	rax, r0, .LBB129_113
	jmp	.LBB129_111
.LBB129_111:                            //   in Loop: Header=BB129_81 Depth=1
	mov	r1, 2
	mov	r0, 9
	jg	rax, r0, .LBB129_113
	jmp	.LBB129_112
.LBB129_112:                            //   in Loop: Header=BB129_81 Depth=1
	mov	r1, 1
.LBB129_113:                            //   in Loop: Header=BB129_81 Depth=1
	mov	r2, -1
	sub	r2, x4
	mul	r2, 9
	add	r2, r1
	mov	r0, r1
add	r0, -2147483648
add	r2, -1
	mov	[x14+5], r2
	jg	r0, x9, .LBB129_127
	jmp	.LBB129_114
.LBB129_114:                            //   in Loop: Header=BB129_81 Depth=1
	mov	r0, [x14+4]
	jz	r0, .LBB129_125
	jmp	.LBB129_115
.LBB129_115:                            //   in Loop: Header=BB129_81 Depth=1
	mov	r0, x0
	add	r0, x10
	mov	r4, 0
	mov	t7, 99999999
	mov	r2, 10000
	mov	x4, [x14+3]
	jl	rax, r2, .LBB129_119
	jmp	.LBB129_116
.LBB129_116:                            //   in Loop: Header=BB129_81 Depth=1
	mov	r3, r0
	add	r3, r1
	mov	r2, 0
.LBB129_117:                            // %memcpy.exit85
                                        //   Parent Loop BB129_81 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r4, rax
	mov	r5, r4
	div	r5, 2
	mov	r6, r5
	div	r6, 1073741824
	mul	r6, -2147483648
	sub	r5, r6
	div	r5, 10000
	mov	r6, r5
	mul	r6, 2
	mul	r5, 20000
	mov	r7, r4
	sub	r7, r5
add	r7, -2147483648
	inline execute store success score rax vm_regs if score r7 vm_regs matches -2147473648..
	add	rax, r6
	mov	r5, rax
	mul	r5, -10000
	add	r5, r4
	mov	r6, r5
	div	r6, 2
	mov	r7, r6
	div	r7, 1073741824
	mul	r7, -2147483648
	sub	r6, r7
	div	r6, 100
	mov	r7, r6
	mul	r7, 2
	mul	r6, 200
	mov	t0, r5
	sub	t0, r6
add	t0, -2147483648
	inline execute store success score r6 vm_regs if score t0 vm_regs matches -2147483548..
	add	r6, r7
	mov	t1, r6
	mul	t1, -100
	add	t1, r5
	mov	r5, r3
	add	r5, r2
	mul	t1, 2
	mov	t0, r5
	add	t1, x4
add	t0, -1
	mov	r7, t1
add	r7, 1
	mov	t2, t1
	rem	t2, 2
	mul	t2, 255
add	t2, 1
	mov	t3, t1
	rem	t3, 4
	div	t3, 2
	div	t1, 4
	mov	t1, [t1]
	mul	t3, 65535
add	t3, 1
	mul	t3, t2
	div	t1, t3
	rem	t1, 256
	rem	t1, 256
	mov	t2, t0
	rem	t2, 2
	mul	t2, 255
add	t2, 1
	mov	t3, t0
	rem	t3, 4
	div	t0, 4
	mov	t4, [t0]
	div	t3, 2
	mul	t3, 65535
add	t3, 1
	mul	t3, t2
	mov	t2, t4
	div	t2, t3
	rem	t2, 256
	sub	t1, t2
	mul	t1, t3
	add	t1, t4
	mov	[t0], t1
	mov	t0, r7
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r7
	rem	t1, 4
	div	t1, 2
	div	r7, 4
	mov	r7, [r7]
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	div	r7, t1
	rem	r7, 256
	rem	r7, 256
	mov	t0, r5
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r5
	rem	t1, 4
	mov	t2, r5
	div	t2, 4
	mov	t3, [t2]
	div	t1, 2
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	mov	t0, t3
	div	t0, t1
	rem	t0, 256
	sub	r7, t0
	mul	r7, t1
	add	r7, t3
	mov	[t2], r7
	mul	r6, 2
	mov	t0, r5
	add	r6, x4
add	t0, -3
	mov	r7, r6
add	r7, 1
	mov	t1, r6
	rem	t1, 2
	mul	t1, 255
add	t1, 1
	mov	t2, r6
	rem	t2, 4
	div	t2, 2
	div	r6, 4
	mov	r6, [r6]
	mul	t2, 65535
add	t2, 1
	mul	t2, t1
	div	r6, t2
	rem	r6, 256
add	r5, -2
	rem	r6, 256
	mov	t1, t0
	rem	t1, 2
	mul	t1, 255
add	t1, 1
	mov	t2, t0
	rem	t2, 4
	div	t0, 4
	mov	t3, [t0]
	div	t2, 2
	mul	t2, 65535
add	t2, 1
	mul	t2, t1
	mov	t1, t3
	div	t1, t2
	rem	t1, 256
	sub	r6, t1
	mul	r6, t2
	add	r6, t3
	mov	[t0], r6
	mov	r6, r7
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	t0, r7
	rem	t0, 4
	div	t0, 2
	div	r7, 4
	mov	r7, [r7]
	mul	t0, 65535
add	t0, 1
	mul	t0, r6
	div	r7, t0
	rem	r7, 256
	rem	r7, 256
	mov	r6, r5
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	t0, r5
	rem	t0, 4
	div	r5, 4
	mov	t1, [r5]
	div	t0, 2
	mul	t0, 65535
add	t0, 1
	mul	t0, r6
	mov	r6, t1
	div	r6, t0
	rem	r6, 256
	sub	r7, r6
	mul	r7, t0
	add	r7, t1
	mov	[r5], r7
add	r2, -4
	jg	r4, t7, .LBB129_117
	jmp	.LBB129_118
.LBB129_118:                            // %.loopexit113.loopexit
                                        //   in Loop: Header=BB129_81 Depth=1
	mov	r4, 0
	sub	r4, r2
.LBB129_119:                            // %.loopexit113
                                        //   in Loop: Header=BB129_81 Depth=1
	mov	r2, 100
	jl	rax, r2, .LBB129_121
	jmp	.LBB129_120
.LBB129_120:                            // %memcpy.exit87.loopexit
                                        //   in Loop: Header=BB129_81 Depth=1
	mov	r2, rax
	div	r2, 4
	rem	r2, 16384
	mul	r2, 4
	div	r2, 4
	mul	r2, 5243
	div	r2, 131072
	mov	r6, r2
	mul	r6, -100
	add	r6, rax
	rem	r6, 65536
	mov	r3, r0
	add	r3, r1
	sub	r3, r4
	mul	r6, 2
	mov	r5, r3
	add	r6, x4
add	r5, -1
	mov	r4, r6
add	r4, 1
	mov	r7, r6
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r6
	rem	t0, 4
	div	t0, 2
	div	r6, 4
	mov	r6, [r6]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	div	r6, t0
	rem	r6, 256
	mov	r7, r5
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r5
	rem	t0, 4
	div	t0, 2
	div	r5, 4
	mov	t1, [r5]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	rem	r6, 256
	mov	r7, t1
	div	r7, t0
	rem	r7, 256
	sub	r6, r7
	mul	r6, t0
	add	r6, t1
	mov	[r5], r6
	mov	r5, r4
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r4
	rem	r6, 4
	div	r6, 2
	div	r4, 4
	mov	r4, [r4]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r4, r6
	rem	r4, 256
	mov	r5, r3
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r3
	rem	r6, 4
	div	r6, 2
	div	r3, 4
	mov	r7, [r3]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	rem	r4, 256
	mov	r5, r7
	div	r5, r6
	rem	r5, 256
	sub	r4, r5
	mul	r4, r6
	add	r4, r7
	mov	[r3], r4
	mov	rax, r2
.LBB129_121:                            // %memcpy.exit87
                                        //   in Loop: Header=BB129_81 Depth=1
	mov	r2, 10
	jl	rax, r2, .LBB129_123
	jmp	.LBB129_122
.LBB129_122:                            //   in Loop: Header=BB129_81 Depth=1
	mul	rax, 2
	add	rax, x4
	mov	r2, rax
add	r2, 1
	mov	r3, r2
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r2
	rem	r4, 4
	div	r4, 2
	div	r2, 4
	mov	r2, [r2]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	div	r2, r4
	rem	r2, 256
	mov	r3, r0
add	r3, 2
	rem	r2, 256
	mov	r4, r3
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r3
	rem	r5, 4
	div	r3, 4
	mov	r6, [r3]
	div	r5, 2
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	mov	r4, r6
	div	r4, r5
	rem	r4, 256
	sub	r2, r4
	mul	r2, r5
	add	r2, r6
	mov	r4, r0
add	r4, 1
	mov	[r3], r2
	mov	r2, r4
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r4
	rem	r3, 4
	div	r4, 4
	mov	r5, [r4]
	div	r3, 2
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	mov	r2, r5
	div	r2, r3
	rem	r2, 256
	mov	r6, 46
	sub	r6, r2
	mul	r6, r3
	add	r6, r5
	mov	[r4], r6
	mov	r2, rax
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, rax
	rem	r3, 4
	div	r3, 2
	div	rax, 4
	mov	rax, [rax]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	div	rax, r3
	rem	rax, 256
	jmp	.LBB129_124
.LBB129_123:                            //   in Loop: Header=BB129_81 Depth=1
	mov	r2, r0
add	r2, 1
	mov	r3, r2
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r2
	rem	r4, 4
	div	r2, 4
	mov	r5, [r2]
	div	r4, 2
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	mov	r3, r5
	div	r3, r4
	rem	r3, 256
	mov	r6, 46
	sub	r6, r3
	mul	r6, r4
	add	r6, r5
	mov	[r2], r6
	mov	r2, rax
	div	r2, 16
	rem	r2, 4
	mul	r2, 16
	sub	rax, r2
add	rax, 48
.LBB129_124:                            //   in Loop: Header=BB129_81 Depth=1
	mov	r2, r0
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r0
	rem	r3, 4
	div	r3, 2
	div	r0, 4
	mov	r4, [r0]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	rem	rax, 256
	mov	r2, r4
	div	r2, r3
	rem	r2, 256
	sub	rax, r2
	mul	rax, r3
	add	rax, r4
	mov	[r0], rax
	mov	r0, r1
add	r0, 1
	jmp	.LBB129_126
.LBB129_125:                            //   in Loop: Header=BB129_81 Depth=1
	mov	r0, x0
	add	r0, x10
add	x13, 48
	mov	r2, r0
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r0
	rem	r3, 4
	div	r3, 2
	div	r0, 4
	mov	r4, [r0]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	rem	x13, 256
	mov	r2, r4
	div	r2, r3
	rem	r2, 256
	sub	x13, r2
	mul	x13, r3
	add	x13, r4
	mov	[r0], x13
	mov	r0, 1
.LBB129_126:                            //   in Loop: Header=BB129_81 Depth=1
	add	x10, r0
	jmp	.LBB129_128
.LBB129_127:
	jmp	.LBB129_130
.LBB129_128:                            //   in Loop: Header=BB129_81 Depth=1
	mov	x12, r1
	jne	x5, t6, .LBB129_81
	jmp	.LBB129_129
.LBB129_129:                            // %.loopexit114
	mov	r0, [x14+2]
	sub	r0, r1
	mov	r2, 0
	mov	x12, r1
	mov	rax, 0
	mov	x1, [x14+5]
	jmp	.LBB129_134
.LBB129_130:
	mov	t0, [x14+2]
	mov	r0, t0
	sub	r0, x12
	mov	r3, r0
add	r3, -2147483648
	mov	r4, r1
add	r4, -2147483648
	mov	r2, 0
	mov	x1, [x14+5]
	jle	r4, r3, .LBB129_134
	jmp	.LBB129_131
.LBB129_131:
	mov	r2, [x14+4]
	sub	r2, r1
add	r2, 1
.LBB129_132:                            // =>This Inner Loop Header: Depth=1
	mov	r1, rax
	mov	r3, r1
	div	r3, 2
	mov	r4, r3
	div	r4, 1073741824
	mul	r4, -2147483648
	sub	r3, r4
	div	r3, 10
	mov	r4, r3
	mul	r4, 2
	mul	r3, 20
	mov	r5, r1
	sub	r5, r3
add	r5, -2147483648
	inline execute store success score rax vm_regs if score r5 vm_regs matches -2147483638..
add	r2, 1
	add	rax, r4
	jne	x12, r2, .LBB129_132
	jmp	.LBB129_133
.LBB129_133:
	mov	r2, rax
	mul	r2, -10
	add	r2, r1
	mov	r1, 5
	je	r2, r1, .LBB129_135
	jmp	.LBB129_134
.LBB129_134:
	inline execute store success score r1 vm_regs unless score r2 vm_regs matches ..5
	jmp	.LBB129_149
.LBB129_135:
	sub	t0, x1
	mov	r1, [x14+1]
	add	r1, t0
	mov	r2, 0
	sub	r2, r1
	mov	r3, 1
	jl	r2, r3, .LBB129_140
	jmp	.LBB129_136
.LBB129_136:
	mov	r3, 59
	mov	r1, 1
	jg	r2, r3, .LBB129_149
	jmp	.LBB129_137
.LBB129_137:
	mov	r1, rax
	inline execute store success score r3 vm_regs unless score x2 vm_regs matches 0
	inline execute store success score r4 vm_regs unless score x3 vm_regs matches 0
	add	r4, r3
	jnz	r4, .LBB129_139
	jmp	.LBB129_138
.LBB129_138:
	call	abort
.LBB129_139:
	mov	r3, r2
	rem	r3, 2
	mov	r4, 2
	sub	r4, r3
	mov	r5, r2
	div	r5, 4
	rem	r5, 2
	mul	r5, 15
add	r5, 1
	mov	r6, r2
	div	r6, 2
	rem	r6, 2
	mul	r6, 3
add	r6, 1
	mul	r6, r5
	mov	r5, r2
	div	r5, 8
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mul	r5, r6
	mov	r6, r2
	div	r6, 16
	rem	r6, 2
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	mov	r5, 1073741824
	div	r5, r6
	mov	r7, 2147483647
	div	r7, r5
	div	r7, r4
add	r3, 1
	mul	r3, r6
	sub	r7, r3
	mov	r4, 0
	sub	r4, r3
	sub	r4, r7
	div	r2, 32
	mul	r4, r2
	add	r4, r7
	mul	r2, r3
	mov	r5, -1
	sub	r5, r4
	sub	r3, r2
add	r3, -1
	mov	t4, x3
	mov	t5, r5
	call	__mcasm_and_255
	mov	r2, rax
	mov	t4, x2
	mov	t5, r3
	call	__mcasm_and_255
	mov	r3, rax
	inline execute store success score r2 vm_regs unless score r2 vm_regs matches 0
	inline execute store success score r3 vm_regs unless score r3 vm_regs matches 0
	add	r3, r2
	inline execute store success score r3 vm_regs if score r3 vm_regs matches 0
	mov	rax, r1
.LBB129_140:
	mov	r1, -1
	jg	t0, r1, .LBB129_147
	jmp	.LBB129_141
.LBB129_141:
	mov	r1, r3
	rem	r1, 2
	jz	r1, .LBB129_147
	jmp	.LBB129_142
.LBB129_142:
	inline execute store success score r1 vm_regs unless score x2 vm_regs matches 0
	inline execute store success score r2 vm_regs unless score x3 vm_regs matches 0
	add	r2, r1
	jz	r2, .LBB129_144
	jmp	.LBB129_143
.LBB129_143:                            // %.preheader109.preheader
	mov	r2, 0
	sub	r2, t0
	mov	r3, -1
	jmp	.LBB129_145
.LBB129_144:
	call	abort
.LBB129_145:                            // %.preheader109
                                        // =>This Inner Loop Header: Depth=1
	mov	r1, x2
	div	r1, 65536
	rem	r1, 65536
	mov	r4, r1
	mov	r5, x2
	rem	r5, 65536
	mul	r4, 52429
	mov	r6, r5
	mul	r6, 52429
	div	r6, 65536
	rem	r6, 65536
	add	r6, r4
	mov	r4, r6
	div	r4, 65536
	rem	r4, 65536
	rem	r6, 65536
	mul	r5, 52428
	add	r5, r6
	div	r5, 65536
	rem	r5, 65536
	add	r5, r4
	mul	r1, 52428
	add	r1, r5
	mov	r4, x2
	mul	r4, -858993460
	add	r4, r1
	mul	x3, -858993459
	add	x3, r4
	mul	x2, -858993459
	mov	r1, x3
add	r1, -2147483648
	inline execute store success score r1 vm_regs unless score r1 vm_regs matches -1288490189..
	mov	r4, x2
add	r4, -2147483648
	inline execute store success score r4 vm_regs unless score r4 vm_regs matches -1288490188..
	sub	r4, r1
	inline execute store success score r5 vm_regs if score x3 vm_regs matches 858993459
	mul	r5, r4
	add	r5, r1
add	r3, 1
	jnz	r5, .LBB129_145
	jmp	.LBB129_146
.LBB129_146:
add	r2, -2147483648
add	r3, -2147483648
	mov	r1, 1
	jge	r3, r2, .LBB129_148
	jmp	.LBB129_149
.LBB129_147:
	inline execute store success score r2 vm_regs unless score t0 vm_regs matches ..-1
	rem	r3, 16
	rem	r2, 16
	mul	r2, 16
	add	r2, r3
	mov	r1, rax
	inline execute store result storage std:vm bitand.idx int 1 run scoreboard players get r2 vm_regs
	inline function std:_internal/bit_and_nibble with storage std:vm bitand
	mov	r2, rax
	mov	rax, r1
	mov	r1, 1
	jne	r2, r1, .LBB129_149
	jmp	.LBB129_148
.LBB129_148:
	mov	r1, 2
.LBB129_149:
	jz	x12, .LBB129_171
	jmp	.LBB129_150
.LBB129_150:
	mov	r2, x0
	add	r2, x10
	jnz	rax, .LBB129_166
	jmp	.LBB129_151
.LBB129_151:
	mov	r4, r2
	rem	r4, 4
	mov	r3, r0
	jz	r4, .LBB129_156
	jmp	.LBB129_152
.LBB129_152:                            // %.preheader106.preheader
	mov	r3, x0
	add	r3, x10
add	r3, 1
	mov	r4, 0
.LBB129_153:                            // %.preheader106
                                        // =>This Inner Loop Header: Depth=1
	je	r0, r4, .LBB129_183
	jmp	.LBB129_154
.LBB129_154:                            //   in Loop: Header=BB129_153 Depth=1
	mov	r5, r2
	add	r5, r4
	mov	r6, r5
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r5
	rem	r7, 4
	div	r5, 4
	mov	t0, [r5]
	div	r7, 2
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	mov	r6, t0
	div	r6, r7
	rem	r6, 256
	mov	t1, 48
	sub	t1, r6
	mul	t1, r7
	add	t1, t0
	mov	[r5], t1
	mov	r5, r3
	add	r5, r4
	rem	r5, 4
add	r4, 1
	jnz	r5, .LBB129_153
	jmp	.LBB129_155
.LBB129_155:                            // %.loopexit7.i88.loopexit
	add	r2, r4
	mov	r3, r0
	sub	r3, r4
.LBB129_156:                            // %.loopexit7.i88
	mov	r4, r3
add	r4, -2147483648
	mov	r5, -2147483644
	jl	r4, r5, .LBB129_163
	jmp	.LBB129_157
.LBB129_157:
	mov	r5, -2147483632
	jl	r4, r5, .LBB129_159
	jmp	.LBB129_158
.LBB129_158:                            // %.preheader.i90.preheader
	mov	r4, -2147483633
	jmp	.LBB129_161
.LBB129_159:                            // %.preheader435
	mov	r4, -2147483645
	mov	r5, r2
	mov	r6, r3
	jmp	.LBB129_162
.LBB129_160:
	mov	r4, 3
	jg	r3, r4, .LBB129_159
	jmp	.LBB129_163
.LBB129_161:                            // %.preheader.i90
                                        // =>This Inner Loop Header: Depth=1
	mov	r5, r3
	mov	r6, r2
add	r6, 4
	mov	r7, r2
	div	r7, 4
	mov	[r7], 808464432
	mov	r7, r2
add	r7, 8
	div	r6, 4
	mov	[r6], 808464432
	mov	r6, r2
add	r6, 12
	div	r7, 4
	mov	[r7], 808464432
add	r2, 16
	div	r6, 4
	mov	[r6], 808464432
add	r5, 2147483632
add	r3, -16
	jg	r5, r4, .LBB129_161
	jmp	.LBB129_160
.LBB129_162:                            // =>This Inner Loop Header: Depth=1
add	r2, 4
	div	r5, 4
add	r3, -4
	mov	r7, r6
add	r7, 2147483644
	mov	[r5], 808464432
	mov	r5, r2
	mov	r6, r3
	jg	r7, r4, .LBB129_162
	jmp	.LBB129_163
.LBB129_163:                            // %.loopexit5.i89
	jz	r3, .LBB129_183
	jmp	.LBB129_164
.LBB129_164:                            // %.preheader105.preheader
	mov	r4, r2
.LBB129_165:                            // %.preheader105
                                        // =>This Inner Loop Header: Depth=1
add	r3, -1
add	r4, 1
	mov	r5, r2
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r2
	rem	r6, 4
	div	r2, 4
	mov	r7, [r2]
	div	r6, 2
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	mov	r5, r7
	div	r5, r6
	rem	r5, 256
	mov	t0, 48
	sub	t0, r5
	mul	t0, r6
	add	t0, r7
	mov	[r2], t0
	mov	r2, r4
	jz	r3, .LBB129_183
	jmp	.LBB129_165
.LBB129_166:
	mov	r4, r0
add	r4, -1
	mov	r3, 0
	jz	r4, .LBB129_169
	jmp	.LBB129_167
.LBB129_167:
	mov	r5, x10
	add	r5, r0
	add	r5, x0
add	r5, -1
	mov	r7, 0
	mov	r6, mcasm_static_50602a1580ab8762fe6e0bf21206ef78
	mul	r6, 4
add	r4, -2147483648
	mov	t0, rax
.LBB129_168:                            // %memcpy.exit92
                                        // =>This Inner Loop Header: Depth=1
	mov	t1, t0
	div	t1, 2
	mov	t2, t1
	div	t2, 1073741824
	mul	t2, -2147483648
	sub	t1, t2
	div	t1, 100
	mov	t2, t1
	mul	t2, 2
	mul	t1, 200
	mov	t3, t0
	sub	t3, t1
add	t3, -2147483648
	inline execute store success score rax vm_regs if score t3 vm_regs matches -2147483548..
	add	rax, t2
	mov	t2, rax
	mul	t2, -100
	add	t2, t0
	mul	t2, 2
	mov	t1, r5
	add	t2, r6
add	t1, -1
	mov	t0, t2
add	t0, 1
	mov	t3, t2
	rem	t3, 2
	mul	t3, 255
add	t3, 1
	mov	t4, t2
	rem	t4, 4
	div	t4, 2
	div	t2, 4
	mov	t2, [t2]
	mul	t4, 65535
add	t4, 1
	mul	t4, t3
	div	t2, t4
	rem	t2, 256
	rem	t2, 256
	mov	t3, t1
	rem	t3, 2
	mul	t3, 255
add	t3, 1
	mov	t4, t1
	rem	t4, 4
	div	t1, 4
	mov	t5, [t1]
	div	t4, 2
	mul	t4, 65535
add	t4, 1
	mul	t4, t3
	mov	t3, t5
	div	t3, t4
	rem	t3, 256
	sub	t2, t3
	mul	t2, t4
	add	t2, t5
	mov	[t1], t2
	mov	t1, t0
	rem	t1, 2
	mul	t1, 255
add	t1, 1
	mov	t2, t0
	rem	t2, 4
	div	t2, 2
	div	t0, 4
	mov	t0, [t0]
	mul	t2, 65535
add	t2, 1
	mul	t2, t1
	div	t0, t2
	rem	t0, 256
	rem	t0, 256
	mov	t1, r5
	rem	t1, 2
	mul	t1, 255
add	t1, 1
	mov	t2, r5
	rem	t2, 4
	mov	t3, r5
	div	t3, 4
	mov	t4, [t3]
	div	t2, 2
	mul	t2, 65535
add	t2, 1
	mul	t2, t1
	mov	t1, t4
	div	t1, t2
	rem	t1, 256
	sub	t0, t1
	mul	t0, t2
	add	t0, t4
	mov	[t3], t0
add	r3, 2
	mov	t1, r7
add	t1, -2147483646
add	r5, -2
	mov	t0, rax
	mov	r7, r3
	jl	t1, r4, .LBB129_168
	jmp	.LBB129_169
.LBB129_169:                            // %.loopexit108
	mov	r4, r0
add	r4, -2147483648
	mov	r5, r3
add	r5, -2147483648
	jge	r5, r4, .LBB129_183
	jmp	.LBB129_170
.LBB129_170:
	mov	r4, rax
	div	r4, 2
	mov	r5, r4
	div	r5, 1073741824
	mul	r5, -2147483648
	sub	r4, r5
	div	r4, 10
	mul	r4, 20
	sub	rax, r4
	mov	r4, rax
add	r4, -2147483648
	inline execute store success score r4 vm_regs if score r4 vm_regs matches -2147483638..
	mul	r4, 10
	sub	rax, r4
	add	r2, r0
	sub	r2, r3
add	r2, -1
add	rax, 48
	mov	r3, r2
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r2
	rem	r4, 4
	div	r4, 2
	div	r2, 4
	mov	r5, [r2]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	rem	rax, 256
	mov	r3, r5
	div	r3, r4
	rem	r3, 256
	sub	rax, r3
	mul	rax, r4
	add	rax, r5
	mov	[r2], rax
	jmp	.LBB129_183
.LBB129_171:
	mov	r2, [x14+4]
	jz	r2, .LBB129_182
	jmp	.LBB129_172
.LBB129_172:
	mov	r2, x0
	add	r2, x10
	mov	r5, 0
	mov	r4, rax
add	r4, -2147483648
	mov	r6, -2147473648
	mov	r3, r2
	add	r3, r0
	jl	r4, r6, .LBB129_176
	jmp	.LBB129_173
.LBB129_173:
	mov	r4, 0
	mov	r5, mcasm_static_50602a1580ab8762fe6e0bf21206ef78
	mul	r5, 4
	mov	r6, -2047483649
.LBB129_174:                            // %memcpy.exit93
                                        // =>This Inner Loop Header: Depth=1
	mov	r7, rax
	mov	t0, r7
	div	t0, 2
	mov	t1, t0
	div	t1, 1073741824
	mul	t1, -2147483648
	sub	t0, t1
	div	t0, 10000
	mov	t1, t0
	mul	t1, 2
	mul	t0, 20000
	mov	t2, r7
	sub	t2, t0
add	t2, -2147483648
	inline execute store success score rax vm_regs if score t2 vm_regs matches -2147473648..
	add	rax, t1
	mov	t0, rax
	mul	t0, -10000
	add	t0, r7
	mov	t1, t0
	div	t1, 2
	mov	t2, t1
	div	t2, 1073741824
	mul	t2, -2147483648
	sub	t1, t2
	div	t1, 100
	mov	t2, t1
	mul	t2, 2
	mul	t1, 200
	mov	t3, t0
	sub	t3, t1
add	t3, -2147483648
	inline execute store success score t1 vm_regs if score t3 vm_regs matches -2147483548..
	add	t1, t2
	mov	t4, t1
	mul	t4, -100
	add	t4, t0
	mov	t0, r3
	add	t0, r4
	mul	t4, 2
	mov	t3, t0
	add	t4, r5
add	t3, -1
	mov	t2, t4
add	t2, 1
	mov	t5, t4
	rem	t5, 2
	mul	t5, 255
add	t5, 1
	mov	t6, t4
	rem	t6, 4
	div	t6, 2
	div	t4, 4
	mov	t4, [t4]
	mul	t6, 65535
add	t6, 1
	mul	t6, t5
	div	t4, t6
	rem	t4, 256
	rem	t4, 256
	mov	t5, t3
	rem	t5, 2
	mul	t5, 255
add	t5, 1
	mov	t6, t3
	rem	t6, 4
	div	t3, 4
	mov	t7, [t3]
	div	t6, 2
	mul	t6, 65535
add	t6, 1
	mul	t6, t5
	mov	t5, t7
	div	t5, t6
	rem	t5, 256
	sub	t4, t5
	mul	t4, t6
	add	t4, t7
	mov	[t3], t4
	mov	t3, t2
	rem	t3, 2
	mul	t3, 255
add	t3, 1
	mov	t4, t2
	rem	t4, 4
	div	t4, 2
	div	t2, 4
	mov	t2, [t2]
	mul	t4, 65535
add	t4, 1
	mul	t4, t3
	div	t2, t4
	rem	t2, 256
	rem	t2, 256
	mov	t3, t0
	rem	t3, 2
	mul	t3, 255
add	t3, 1
	mov	t4, t0
	rem	t4, 4
	mov	t5, t0
	div	t5, 4
	mov	t6, [t5]
	div	t4, 2
	mul	t4, 65535
add	t4, 1
	mul	t4, t3
	mov	t3, t6
	div	t3, t4
	rem	t3, 256
	sub	t2, t3
	mul	t2, t4
	add	t2, t6
	mov	[t5], t2
	mul	t1, 2
	mov	t3, t0
	add	t1, r5
add	t3, -3
	mov	t2, t1
add	t2, 1
	mov	t4, t1
	rem	t4, 2
	mul	t4, 255
add	t4, 1
	mov	t5, t1
	rem	t5, 4
	div	t5, 2
	div	t1, 4
	mov	t1, [t1]
	mul	t5, 65535
add	t5, 1
	mul	t5, t4
	div	t1, t5
	rem	t1, 256
add	t0, -2
	rem	t1, 256
	mov	t4, t3
	rem	t4, 2
	mul	t4, 255
add	t4, 1
	mov	t5, t3
	rem	t5, 4
	div	t3, 4
	mov	t6, [t3]
	div	t5, 2
	mul	t5, 65535
add	t5, 1
	mul	t5, t4
	mov	t4, t6
	div	t4, t5
	rem	t4, 256
	sub	t1, t4
	mul	t1, t5
	add	t1, t6
	mov	[t3], t1
	mov	t1, t2
	rem	t1, 2
	mul	t1, 255
add	t1, 1
	mov	t3, t2
	rem	t3, 4
	div	t3, 2
	div	t2, 4
	mov	t2, [t2]
	mul	t3, 65535
add	t3, 1
	mul	t3, t1
	div	t2, t3
	rem	t2, 256
	rem	t2, 256
	mov	t1, t0
	rem	t1, 2
	mul	t1, 255
add	t1, 1
	mov	t3, t0
	rem	t3, 4
	div	t0, 4
	mov	t4, [t0]
	div	t3, 2
	mul	t3, 65535
add	t3, 1
	mul	t3, t1
	mov	t1, t4
	div	t1, t3
	rem	t1, 256
	sub	t2, t1
	mul	t2, t3
	add	t2, t4
	mov	[t0], t2
add	r7, -2147483648
add	r4, -4
	jg	r7, r6, .LBB129_174
	jmp	.LBB129_175
.LBB129_175:                            // %.loopexit104.loopexit
	mov	r5, 0
	sub	r5, r4
.LBB129_176:                            // %.loopexit104
	mov	r4, 100
	jl	rax, r4, .LBB129_178
	jmp	.LBB129_177
.LBB129_177:                            // %memcpy.exit95.loopexit
	mov	r4, rax
	div	r4, 4
	rem	r4, 16384
	mul	r4, 4
	div	r4, 4
	mul	r4, 5243
	div	r4, 131072
	mov	r7, r4
	mul	r7, -100
	add	r7, rax
	rem	r7, 65536
	sub	r3, r5
	mul	r7, 2
	mov	r6, r3
	mov	t0, mcasm_static_50602a1580ab8762fe6e0bf21206ef78
	mul	t0, 4
	add	t0, r7
add	r6, -1
	mov	r5, t0
add	r5, 1
	mov	r7, t0
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t1, t0
	rem	t1, 4
	div	t1, 2
	div	t0, 4
	mov	t0, [t0]
	mul	t1, 65535
add	t1, 1
	mul	t1, r7
	div	t0, t1
	rem	t0, 256
	mov	r7, r6
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t1, r6
	rem	t1, 4
	div	t1, 2
	div	r6, 4
	mov	t2, [r6]
	mul	t1, 65535
add	t1, 1
	mul	t1, r7
	rem	t0, 256
	mov	r7, t2
	div	r7, t1
	rem	r7, 256
	sub	t0, r7
	mul	t0, t1
	add	t0, t2
	mov	[r6], t0
	mov	r6, r5
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r5
	rem	r7, 4
	div	r7, 2
	div	r5, 4
	mov	r5, [r5]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	div	r5, r7
	rem	r5, 256
	mov	r6, r3
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r3
	rem	r7, 4
	div	r7, 2
	div	r3, 4
	mov	t0, [r3]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	rem	r5, 256
	mov	r6, t0
	div	r6, r7
	rem	r6, 256
	sub	r5, r6
	mul	r5, r7
	add	r5, t0
	mov	[r3], r5
	mov	rax, r4
.LBB129_178:                            // %memcpy.exit95
	mov	r3, 10
	jl	rax, r3, .LBB129_180
	jmp	.LBB129_179
.LBB129_179:
	mul	rax, 2
	mov	r3, mcasm_static_50602a1580ab8762fe6e0bf21206ef78
	mul	r3, 4
	add	r3, rax
	mov	r4, r3
add	r4, 1
	mov	r5, r4
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r4
	rem	r6, 4
	div	r6, 2
	div	r4, 4
	mov	r4, [r4]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r4, r6
	rem	r4, 256
	mov	r5, r2
add	r5, 2
	rem	r4, 256
	mov	r6, r5
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r5
	rem	r7, 4
	div	r5, 4
	mov	t0, [r5]
	div	r7, 2
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	mov	r6, t0
	div	r6, r7
	rem	r6, 256
	sub	r4, r6
	mul	r4, r7
	add	r4, t0
	mov	r6, r2
add	r6, 1
	mov	[r5], r4
	mov	r4, r6
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r6
	rem	r5, 4
	div	r5, 2
	div	r6, 4
	mov	r7, [r6]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	mov	r4, 46
	mov	t0, r7
	div	t0, r5
	rem	t0, 256
	sub	r4, t0
	mul	r4, r5
	add	r4, r7
	mov	[r6], r4
	mov	r4, r3
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r3
	rem	r5, 4
	div	r5, 2
	div	r3, 4
	mov	rax, [r3]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	rax, r5
	rem	rax, 256
	jmp	.LBB129_181
.LBB129_180:
	mov	r3, r2
add	r3, 1
	mov	r4, r3
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r3
	rem	r5, 4
	div	r5, 2
	div	r3, 4
	mov	r6, [r3]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	mov	r4, 46
	mov	r7, r6
	div	r7, r5
	rem	r7, 256
	sub	r4, r7
	mul	r4, r5
	add	r4, r6
	mov	[r3], r4
	mov	r3, rax
	div	r3, 16
	rem	r3, 4
	mul	r3, 16
	sub	rax, r3
add	rax, 48
.LBB129_181:
	mov	r3, r2
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r2
	rem	r4, 4
	div	r4, 2
	div	r2, 4
	mov	r5, [r2]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	rem	rax, 256
	mov	r3, r5
	div	r3, r4
	rem	r3, 256
	sub	rax, r3
	mul	rax, r4
	add	rax, r5
	mov	[r2], rax
add	r0, 1
	jmp	.LBB129_183
.LBB129_182:
	mov	r0, x0
	add	r0, x10
add	rax, 48
	mov	r2, r0
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r0
	rem	r3, 4
	div	r3, 2
	div	r0, 4
	mov	r4, [r0]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	rem	rax, 256
	mov	r2, r4
	div	r2, r3
	rem	r2, 256
	sub	rax, r2
	mul	rax, r3
	add	rax, r4
	mov	[r0], rax
	mov	r0, 1
.LBB129_183:                            // %memset.exit91
	add	r0, x10
	jz	r1, .LBB129_196
	jmp	.LBB129_184
.LBB129_184:
	mov	r2, 0
	jz	r0, .LBB129_190
	jmp	.LBB129_185
.LBB129_185:                            // %.preheader103.preheader
	mov	r5, x0
add	r5, -1
	mov	r6, 46
	mov	t0, 57
	mov	r4, r0
.LBB129_186:                            // %.preheader103
                                        // =>This Inner Loop Header: Depth=1
	mov	r3, r5
	add	r3, r4
	mov	t2, r3
	rem	t2, 2
	mul	t2, 255
add	t2, 1
	mov	r7, r3
	rem	r7, 4
	div	r7, 2
	div	r3, 4
	mov	t1, [r3]
	mul	r7, 65535
add	r7, 1
	mul	r7, t2
	div	t1, r7
	rem	t1, 256
	je	t1, r6, .LBB129_195
	jmp	.LBB129_187
.LBB129_187:                            // %.preheader103
                                        //   in Loop: Header=BB129_186 Depth=1
	je	t1, t0, .LBB129_191
	jmp	.LBB129_188
.LBB129_188:                            // %.preheader103
	mov	r2, 45
	jne	t1, r2, .LBB129_192
	jmp	.LBB129_189
.LBB129_189:                            // %.preheader103..loopexit.loopexit_crit_edge
	mov	r2, r4
.LBB129_190:                            // %.loopexit
	add	r2, x0
	mov	r1, r2
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r3, r2
	rem	r3, 4
	div	r3, 2
	div	r2, 4
	mov	r4, [r2]
	mul	r3, 65535
add	r3, 1
	mul	r3, r1
	mov	r1, 49
	mov	r5, r4
	div	r5, r3
	rem	r5, 256
	sub	r1, r5
	mul	r1, r3
	add	r1, r4
	mov	[r2], r1
add	x1, 1
	jmp	.LBB129_196
.LBB129_191:                            //   in Loop: Header=BB129_186 Depth=1
	mov	r1, [r3]
	mov	t1, r1
	div	t1, r7
	rem	t1, 256
	mov	t2, 48
	sub	t2, t1
	mul	t2, r7
	add	t2, r1
	mov	[r3], t2
	mov	r1, 1
	jmp	.LBB129_195
.LBB129_192:
	mov	r2, 2
	jne	r1, r2, .LBB129_194
	jmp	.LBB129_193
.LBB129_193:
	mov	r1, t1
	rem	r1, 2
	rem	r1, 256
	jz	r1, .LBB129_196
	jmp	.LBB129_194
.LBB129_194:
	mov	r1, [r3]
add	t1, 1
	rem	t1, 256
	mov	r2, r1
	div	r2, r7
	rem	r2, 256
	sub	t1, r2
	mul	t1, r7
	add	t1, r1
	mov	[r3], t1
	jmp	.LBB129_196
.LBB129_195:                            //   in Loop: Header=BB129_186 Depth=1
add	r4, -1
	jz	r4, .LBB129_190
	jmp	.LBB129_186
.LBB129_196:
	mov	r1, x0
	add	r1, r0
	mov	r2, r1
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r1
	rem	r3, 4
	div	r3, 2
	mov	r4, r1
	div	r4, 4
	mov	r5, [r4]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	mov	r2, 101
	mov	r6, r5
	div	r6, r3
	rem	r6, 256
	sub	r2, r6
	mul	r2, r3
	add	r2, r5
	mov	[r4], r2
	inline execute store success score r2 vm_regs unless score x1 vm_regs matches 0..
	mul	r2, 2
	mov	r3, -1
add	r2, 43
	jg	x1, r3, .LBB129_198
	jmp	.LBB129_197
.LBB129_197:
	mov	r3, 0
	sub	r3, x1
	mov	x1, r3
.LBB129_198:
	mov	r3, r1
add	r3, 1
	mov	r4, r3
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r3
	rem	r5, 4
	div	r5, 2
	div	r3, 4
	mov	r6, [r3]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	rem	r2, 256
	mov	r4, r6
	div	r4, r5
	rem	r4, 256
	sub	r2, r4
	mul	r2, r5
	add	r2, r6
	mov	[r3], r2
	mov	r3, r0
	mov	r2, 100
add	r3, 2
	jl	x1, r2, .LBB129_200
	jmp	.LBB129_199
.LBB129_199:                            // %memcpy.exit96
	mov	r2, x1
	div	r2, 2
	mov	r4, r2
	div	r4, 1073741824
	mul	r4, -2147483648
	sub	r2, r4
	div	r2, 10
	mov	r4, r2
	mul	r4, 2
	mul	r2, 20
	mov	r5, x1
	sub	r5, r2
add	r5, -2147483648
	inline execute store success score r2 vm_regs if score r5 vm_regs matches -2147483638..
	add	r2, r4
	mov	r4, r2
	mul	r4, 2
	mov	r5, mcasm_static_50602a1580ab8762fe6e0bf21206ef78
	mul	r5, 4
	add	r5, r4
	add	x0, r3
	mov	r4, r5
add	r4, 1
	mov	r3, r5
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r6, r5
	rem	r6, 4
	div	r6, 2
	div	r5, 4
	mov	r5, [r5]
	mul	r6, 65535
add	r6, 1
	mul	r6, r3
	div	r5, r6
	rem	r5, 256
	mov	r3, x0
add	r3, 1
	rem	r5, 256
	mov	r6, x0
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, x0
	rem	r7, 4
	div	x0, 4
	mov	t0, [x0]
	div	r7, 2
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	mov	r6, t0
	div	r6, r7
	rem	r6, 256
	sub	r5, r6
	mul	r5, r7
	add	r5, t0
	mov	[x0], r5
	mov	r5, r4
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r4
	rem	r6, 4
	div	r6, 2
	div	r4, 4
	mov	r4, [r4]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r4, r6
	rem	r4, 256
	rem	r4, 256
	mov	r5, r3
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r3
	rem	r6, 4
	div	r3, 4
	mov	r7, [r3]
	div	r6, 2
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	mov	r5, r7
	div	r5, r6
	rem	r5, 256
	sub	r4, r5
	mul	r4, r6
	add	r4, r7
	mul	r2, 246
	add	r2, x1
	mov	[r3], r4
	mov	r3, r2
	div	r3, 16
	rem	r3, 4
	mul	r3, 16
	sub	r2, r3
add	r2, 48
add	r1, 4
	rem	r2, 256
	mov	r3, r1
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r1
	rem	r4, 4
	div	r1, 4
	mov	r5, [r1]
	div	r4, 2
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	mov	r3, r5
	div	r3, r4
	rem	r3, 256
	sub	r2, r3
	mul	r2, r4
	add	r2, r5
	mov	[r1], r2
add	r0, 5
	jmp	.LBB129_201
.LBB129_200:                            // %memcpy.exit97
	mul	x1, 2
	mov	r1, mcasm_static_50602a1580ab8762fe6e0bf21206ef78
	mul	r1, 4
	add	r1, x1
	add	x0, r3
	mov	r2, r1
add	r2, 1
	mov	r3, r1
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r1
	rem	r4, 4
	div	r4, 2
	div	r1, 4
	mov	r5, [r1]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	div	r5, r4
	rem	r5, 256
	mov	r1, x0
add	r1, 1
	mov	r3, x0
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, x0
	rem	r4, 4
	div	r4, 2
	div	x0, 4
	mov	r6, [x0]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	rem	r5, 256
	mov	r3, r6
	div	r3, r4
	rem	r3, 256
	sub	r5, r3
	mul	r5, r4
	add	r5, r6
	mov	[x0], r5
	mov	r3, r2
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r2
	rem	r4, 4
	div	r4, 2
	div	r2, 4
	mov	r2, [r2]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	div	r2, r4
	rem	r2, 256
	mov	r3, r1
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r1
	rem	r4, 4
	div	r4, 2
	div	r1, 4
	mov	r5, [r1]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	rem	r2, 256
	mov	r3, r5
	div	r3, r4
	rem	r3, 256
	sub	r2, r3
	mul	r2, r4
	add	r2, r5
	mov	[r1], r2
add	r0, 4
.LBB129_201:                            // %memcpy.exit63
	mov	rax, r0
	mov	x13, [x14+12]
	mov	x12, [x14+13]
	mov	x11, [x14+14]
	mov	x10, [x14+15]
	mov	x9, [x14+16]
	mov	x8, [x14+17]
	mov	x7, [x14+18]
	mov	x6, [x14+19]
	mov	x5, [x14+20]
	mov	x4, [x14+21]
	mov	x3, [x14+22]
	mov	x2, [x14+23]
	mov	x1, [x14+24]
	mov	x0, [x14+25]
	mov	rsp, x15
	mov	x14, [rsp+1]
	mov	x15, [rsp]
add	rsp, 29
	ret
// -- End function
// -- Begin function d2exp_buffered
d2exp_buffered:                         // @d2exp_buffered
// %bb.0:
sub	rsp, 1
	mov	[rsp], x0
	mov	x0, r3
	call	d2exp_buffered_n
	add	rax, x0
	mov	r0, rax
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r1, rax
	rem	r1, 4
	div	r1, 2
	div	rax, 4
	mov	r2, [rax]
	mul	r1, 65535
add	r1, 1
	mul	r1, r0
	mov	r0, 0
	mov	r3, r2
	div	r3, r1
	rem	r3, 256
	sub	r0, r3
	mul	r0, r1
	add	r0, r2
	mov	[rax], r0
	mov	x0, [rsp]
add	rsp, 1
	ret
// -- End function
// -- Begin function d2exp
d2exp:                                  // @d2exp
// %bb.0:
sub	rsp, 4
	mov	[rsp+3], x0
	mov	[rsp+2], x1
	mov	[rsp+1], x2
	mov	[rsp], x3
	mov	x0, r0
	mov	r0, 2000
	mov	x1, r2
	mov	x2, r1
	call	malloc
	mov	x3, rax
	mov	r0, x0
	mov	r1, x2
	mov	r2, x1
	mov	r3, x3
	call	d2exp_buffered_n
	add	rax, x3
	mov	r0, rax
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r1, rax
	rem	r1, 4
	div	r1, 2
	div	rax, 4
	mov	r2, [rax]
	mul	r1, 65535
add	r1, 1
	mul	r1, r0
	mov	r0, 0
	mov	r3, r2
	div	r3, r1
	rem	r3, 256
	sub	r0, r3
	mul	r0, r1
	add	r0, r2
	mov	[rax], r0
	mov	rax, x3
	mov	x3, [rsp]
	mov	x2, [rsp+1]
	mov	x1, [rsp+2]
	mov	x0, [rsp+3]
add	rsp, 4
	ret
// -- End function
// -- Begin function strtol
strtol:                                 // @strtol
// %bb.0:
	mov	r3, r2
add	r3, -2147483648
	mov	r4, -2147483612
	jg	r3, r4, .LBB132_3
	jmp	.LBB132_1
.LBB132_1:
	mov	r3, 1
	je	r2, r3, .LBB132_3
	jmp	.LBB132_2
.LBB132_2:                              // %.preheader6.preheader
	mov	r5, r0
add	r5, 1
	mov	r3, -2147483643
	mov	r4, 32
	jmp	.LBB132_5
.LBB132_3:
	mov	r2, mcasm_static_ae1ee433e898fbebe332713895a0ca5e
	mov	[r2], 22
	mov	rax, 0
	jz	r1, .LBB132_40
	jmp	.LBB132_4
.LBB132_4:
	div	r1, 4
	mov	[r1], r0
	jmp	.LBB132_40
.LBB132_5:                              // %.preheader6
                                        // =>This Inner Loop Header: Depth=1
	mov	r6, r5
add	r6, -1
	mov	r7, r6
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r6
	rem	t0, 4
	div	t0, 2
	div	r6, 4
	mov	r6, [r6]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	div	r6, t0
	rem	r6, 256
	mov	r7, r6
add	r7, 2147483639
	jl	r7, r3, .LBB132_9
	jmp	.LBB132_6
.LBB132_6:                              // %.preheader6
                                        //   in Loop: Header=BB132_5 Depth=1
	je	r6, r4, .LBB132_9
	jmp	.LBB132_7
.LBB132_7:                              // %.preheader6
	mov	r3, 43
	je	r6, r3, .LBB132_11
	jmp	.LBB132_8
.LBB132_8:                              // %.preheader6
	mov	r3, 45
	je	r6, r3, .LBB132_10
	jmp	.LBB132_13
.LBB132_9:                              // %.preheader6.backedge
                                        //   in Loop: Header=BB132_5 Depth=1
add	r5, 1
	jmp	.LBB132_5
.LBB132_10:                             // %.loopexit8.loopexit
	mov	r3, 1
	jmp	.LBB132_12
.LBB132_11:                             // %.loopexit8.loopexit1
	mov	r3, 0
.LBB132_12:                             // %.loopexit8
	mov	r4, r5
add	r4, 1
	mov	r7, r5
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r5
	rem	t0, 4
	div	t0, 2
	div	r5, 4
	mov	r6, [r5]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	div	r6, t0
	rem	r6, 256
	mov	r5, r4
	jmp	.LBB132_14
.LBB132_13:                             // %.loopexit7.loopexit
	mov	r3, 0
.LBB132_14:                             // %.loopexit7
	mov	r4, r6
	rem	r4, 256
	mov	r7, 48
	jne	r4, r7, .LBB132_20
	jmp	.LBB132_15
.LBB132_15:
	mov	r4, r2
	rem	r4, 16
	mov	r6, r2
	div	r6, 32
	rem	r6, 2
	mul	r6, 32
	add	r6, r4
	jnz	r6, .LBB132_18
	jmp	.LBB132_16
.LBB132_16:
	mov	r4, r5
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r6, r5
	rem	r6, 4
	div	r6, 2
	mov	r7, r5
	div	r7, 4
	mov	r7, [r7]
	mul	r6, 65535
add	r6, 1
	mul	r6, r4
	div	r7, r6
	rem	r7, 256
	mov	r4, r7
	rem	r4, 32
	div	r7, 64
	mul	r7, 64
	add	r7, r4
	rem	r7, 256
	mov	r4, 88
	jne	r7, r4, .LBB132_18
	jmp	.LBB132_17
.LBB132_17:
	mov	r0, r5
add	r0, 1
	mov	r2, r0
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r4, r0
	rem	r4, 4
	div	r4, 2
	div	r0, 4
	mov	r6, [r0]
	mul	r4, 65535
add	r4, 1
	mul	r4, r2
	div	r6, r4
	rem	r6, 256
	mov	t0, r5
add	t0, 2
	mov	r4, 16
	mov	r0, r5
	jmp	.LBB132_22
.LBB132_18:
	mov	r4, 8
	mov	r6, 48
	mov	t0, r5
	jz	r2, .LBB132_22
	jmp	.LBB132_19
.LBB132_19:
	mov	t0, r5
	mov	r4, r2
	jmp	.LBB132_22
.LBB132_20:
	mov	r4, 10
	mov	t0, r5
	jz	r2, .LBB132_22
	jmp	.LBB132_21
.LBB132_21:
	mov	t0, r5
	mov	r4, r2
.LBB132_22:
	rem	r6, 256
	mov	r5, r4
	mov	t1, r6
add	t1, -1
add	r5, -2147483648
	mov	r2, t1
	div	r2, 32
	rem	r2, 2
	mul	r2, 32
	sub	t1, r2
	mov	r2, r6
add	r2, -2147483648
	mov	r7, -2147483591
add	t1, -6
	jg	r2, r7, .LBB132_24
	jmp	.LBB132_23
.LBB132_23:
	mov	t1, r6
.LBB132_24:
	mov	r2, r3
add	r2, 2147483647
	mov	r6, t1
add	r6, 2147483600
	mov	rax, 0
	jge	r6, r5, .LBB132_34
	jmp	.LBB132_25
.LBB132_25:                             // %.preheader.preheader
	mov	r0, r2
	div	r0, 2
	mov	r6, r0
	div	r6, 1073741824
	mov	r7, r4
	div	r7, 1073741824
	mul	r6, -2147483648
	div	r7, 2
	sub	r0, r6
add	r7, 1
	mul	r7, r0
	div	r7, r4
	mul	r7, 2
	mov	r0, r7
	mul	r0, r4
	mov	r6, r2
	sub	r6, r0
add	r6, -2147483648
	inline execute store success score r6 vm_regs if score r6 vm_regs >= r5 vm_regs
	add	r6, r7
	mov	r0, r6
	mul	r0, r4
	mov	r7, r2
	sub	r7, r0
add	t1, -48
add	t0, -1
	mov	t2, r6
add	t2, -2147483648
	mov	t3, -2147483591
add	r7, -2147483648
	mov	r0, t0
.LBB132_26:                             // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	t0, rax
add	t0, -2147483648
	jg	t0, t2, .LBB132_29
	jmp	.LBB132_27
.LBB132_27:                             //   in Loop: Header=BB132_26 Depth=1
	mov	t0, t1
add	t0, -2147483648
	jle	t0, r7, .LBB132_30
	jmp	.LBB132_28
.LBB132_28:                             //   in Loop: Header=BB132_26 Depth=1
	jne	rax, r6, .LBB132_30
	jmp	.LBB132_29
.LBB132_29:                             //   in Loop: Header=BB132_26 Depth=1
	mov	t0, r3
	div	t0, 2
	rem	t0, 2
	mul	t0, 2
	sub	r3, t0
add	r3, 2
	jmp	.LBB132_31
.LBB132_30:                             //   in Loop: Header=BB132_26 Depth=1
	mul	rax, r4
	add	rax, t1
.LBB132_31:                             //   in Loop: Header=BB132_26 Depth=1
add	r0, 1
	mov	t0, r0
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t4, r0
	rem	t4, 4
	div	t4, 2
	mov	t1, r0
	div	t1, 4
	mov	t1, [t1]
	mul	t4, 65535
add	t4, 1
	mul	t4, t0
	div	t1, t4
	rem	t1, 256
	mov	t0, t1
add	t0, -1
	mov	t4, t0
	div	t4, 32
	rem	t4, 2
	mul	t4, 32
	sub	t0, t4
	mov	t4, t1
add	t4, -2147483648
add	t0, -6
	jg	t4, t3, .LBB132_33
	jmp	.LBB132_32
.LBB132_32:                             //   in Loop: Header=BB132_26 Depth=1
	mov	t0, t1
.LBB132_33:                             //   in Loop: Header=BB132_26 Depth=1
	mov	t1, t0
add	t0, 2147483600
add	t1, -48
	jl	t0, r5, .LBB132_26
	jmp	.LBB132_34
.LBB132_34:                             // %.loopexit
	jz	r1, .LBB132_36
	jmp	.LBB132_35
.LBB132_35:
	div	r1, 4
	mov	[r1], r0
.LBB132_36:
	mov	r0, r3
	rem	r3, 2
	rem	r0, 256
	jz	r3, .LBB132_38
	jmp	.LBB132_37
.LBB132_37:
	mov	r1, 0
	sub	r1, rax
	mov	rax, r1
.LBB132_38:
	div	r0, 2
	rem	r0, 2
	mul	r0, 2
	jz	r0, .LBB132_40
	jmp	.LBB132_39
.LBB132_39:
	mov	r0, mcasm_static_ae1ee433e898fbebe332713895a0ca5e
	mov	[r0], 34
	mov	rax, r2
.LBB132_40:
	ret
// -- End function
// -- Begin function strtoll
strtoll:                                // @strtoll
// %bb.0:
sub	rsp, 15
	mov	[rsp+14], x0
	mov	[rsp+13], x1
	mov	[rsp+12], x2
	mov	[rsp+11], x3
	mov	[rsp+10], x4
	mov	[rsp+9], x5
	mov	[rsp+8], x6
	mov	[rsp+7], x7
	mov	[rsp+6], x8
	mov	[rsp+5], x9
	mov	[rsp+4], x10
	mov	[rsp+3], x11
	mov	[rsp+2], x12
	mov	[rsp+1], x13
	mov	[rsp], x14
	mov	r3, r2
add	r3, -2147483648
	mov	r4, -2147483612
	mov	x0, r1
	mov	x1, r0
	jg	r3, r4, .LBB133_3
	jmp	.LBB133_1
.LBB133_1:
	mov	r0, 1
	je	r2, r0, .LBB133_3
	jmp	.LBB133_2
.LBB133_2:                              // %.preheader.preheader
	mov	r1, -2147483643
	mov	r3, 32
	mov	r0, x1
	jmp	.LBB133_5
.LBB133_3:
	mov	r0, mcasm_static_ae1ee433e898fbebe332713895a0ca5e
	mov	[r0], 22
	mov	x4, 0
	mov	x3, 0
	jz	x0, .LBB133_46
	jmp	.LBB133_4
.LBB133_4:
	div	x0, 4
	mov	[x0], x1
	jmp	.LBB133_46
.LBB133_5:                              // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r5, r0
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r0
	rem	r6, 4
	div	r6, 2
	mov	r4, r0
	div	r4, 4
	mov	r4, [r4]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r4, r6
	rem	r4, 256
	mov	r5, r4
add	r5, 2147483639
	jl	r5, r1, .LBB133_9
	jmp	.LBB133_6
.LBB133_6:                              // %.preheader
                                        //   in Loop: Header=BB133_5 Depth=1
	je	r4, r3, .LBB133_9
	jmp	.LBB133_7
.LBB133_7:                              // %.preheader
	mov	r1, 43
	je	r4, r1, .LBB133_10
	jmp	.LBB133_8
.LBB133_8:                              // %.preheader
	mov	r1, 45
	je	r4, r1, .LBB133_10
	jmp	.LBB133_11
.LBB133_9:                              // %isspace.exit
                                        //   in Loop: Header=BB133_5 Depth=1
add	r0, 1
	jmp	.LBB133_5
.LBB133_10:
add	r0, 1
	rem	r4, 256
	inline execute store success score x5 vm_regs unless score r4 vm_regs matches 45
	jmp	.LBB133_12
.LBB133_11:                             // %.loopexit51.loopexit
	mov	x5, 1
.LBB133_12:                             // %.loopexit51
	mov	r1, r2
	div	r1, 16
	rem	r1, 2
	mul	r1, 16
	mov	r3, r2
	sub	r3, r1
add	r3, 16
	mov	r1, 16
	mov	x2, r2
	je	r3, r1, .LBB133_13
	jmp	.LBB133_18
.LBB133_13:
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r3, r0
	rem	r3, 4
	div	r3, 2
	mov	r4, r0
	div	r4, 4
	mov	r4, [r4]
	mul	r3, 65535
add	r3, 1
	mul	r3, r1
	div	r4, r3
	rem	r4, 256
	mov	r1, 48
	mov	x2, 10
	jne	r4, r1, .LBB133_16
	jmp	.LBB133_14
.LBB133_14:
	mov	r1, r0
add	r1, 1
	mov	r3, r1
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r1
	rem	r4, 4
	div	r4, 2
	div	r1, 4
	mov	r1, [r1]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	div	r1, r4
	rem	r1, 256
	mov	r3, r1
	div	r3, 32
	rem	r3, 2
	mul	r3, 32
	sub	r1, r3
add	r1, 32
	mov	r3, 120
	mov	x2, 8
	je	r1, r3, .LBB133_15
	jmp	.LBB133_16
.LBB133_15:
add	r0, 2
	mov	x2, 16
	jmp	.LBB133_18
.LBB133_16:
	jz	r2, .LBB133_18
	jmp	.LBB133_17
.LBB133_17:
	mov	x2, r2
.LBB133_18:
	mov	x6, 2147483647
	rem	x5, 2
	mov	x7, -1
	jnz	x5, .LBB133_20
	jmp	.LBB133_19
.LBB133_19:
	mov	x6, -2147483648
	mov	x7, 0
.LBB133_20:
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r3, r0
	rem	r3, 4
	div	r3, 2
	mov	r2, r0
	div	r2, 4
	mov	r2, [r2]
	mul	r3, 65535
add	r3, 1
	mul	r3, r1
	div	r2, r3
	rem	r2, 256
	mov	r1, r2
	mov	r3, r2
add	r3, 2147483600
	mov	r4, -2147483638
add	r1, -48
	jl	r3, r4, .LBB133_25
	jmp	.LBB133_21
.LBB133_21:
	mov	r1, r2
add	r1, -65
	rem	r1, 256
add	r1, -2147483648
	mov	r3, -2147483622
	jl	r1, r3, .LBB133_24
	jmp	.LBB133_22
.LBB133_22:
	mov	r4, r2
add	r4, -97
	rem	r4, 256
add	r2, -87
add	r4, -2147483648
	mov	r1, r2
	jl	r4, r3, .LBB133_25
	jmp	.LBB133_23
.LBB133_23:
	mov	r1, 36
	jmp	.LBB133_25
.LBB133_24:
add	r2, -55
	mov	r1, r2
.LBB133_25:
	mov	x4, 0
	mov	x3, 0
	jge	r1, x2, .LBB133_42
	jmp	.LBB133_26
.LBB133_26:
add	r0, 1
	mov	x8, -2147483638
	mov	x9, x7
add	x9, -2147483648
	mov	x10, x2
	rem	x10, 65536
	mov	x11, x2
	div	x11, 65536
	rem	x11, 65536
	mov	x12, -2147483623
	mov	x13, -2147483622
	mov	x1, r0
	mov	x4, r1
.LBB133_27:                             // =>This Inner Loop Header: Depth=1
	mov	r1, x1
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, x1
	rem	r2, 4
	div	r2, 2
	mov	r0, x1
	div	r0, 4
	mov	r0, [r0]
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	div	r0, r2
	rem	r0, 256
	mov	x14, r0
	mov	r1, r0
add	r1, 2147483600
add	x14, -48
	jl	r1, x8, .LBB133_32
	jmp	.LBB133_28
.LBB133_28:                             //   in Loop: Header=BB133_27 Depth=1
	mov	r1, r0
add	r1, -65
	rem	r1, 256
add	r1, -2147483648
	jg	r1, x12, .LBB133_30
	jmp	.LBB133_29
.LBB133_29:                             //   in Loop: Header=BB133_27 Depth=1
add	r0, -55
	mov	x14, r0
	jmp	.LBB133_32
.LBB133_30:                             //   in Loop: Header=BB133_27 Depth=1
	mov	r1, r0
add	r1, -97
	rem	r1, 256
add	r0, -87
add	r1, -2147483648
	mov	x14, r0
	jl	r1, x13, .LBB133_32
	jmp	.LBB133_31
.LBB133_31:                             //   in Loop: Header=BB133_27 Depth=1
	mov	x14, 36
.LBB133_32:                             //   in Loop: Header=BB133_27 Depth=1
	jge	x14, x2, .LBB133_42
	jmp	.LBB133_33
.LBB133_33:                             //   in Loop: Header=BB133_27 Depth=1
	mov	r0, x7
	sub	r0, x14
	mov	r1, x14
add	r1, -2147483648
	inline execute store success score r2 vm_regs if score x9 vm_regs < r1 vm_regs
	mov	r1, x6
	sub	r1, r2
	mov	r3, 0
	mov	r2, x2
	call	__udivdi3
	inline execute store success score r0 vm_regs if score x3 vm_regs = t0 vm_regs
add	t0, -2147483648
	mov	r1, x3
add	r1, -2147483648
	inline execute store success score r1 vm_regs if score r1 vm_regs <= t0 vm_regs
add	rax, -2147483648
	mov	r2, x4
add	r2, -2147483648
	inline execute store success score r2 vm_regs if score r2 vm_regs <= rax vm_regs
	sub	r2, r1
	mul	r2, r0
	add	r2, r1
	jnz	r2, .LBB133_41
	jmp	.LBB133_34
.LBB133_34:
	mov	r0, mcasm_static_ae1ee433e898fbebe332713895a0ca5e
	mov	[r0], 34
	mov	r0, -2147483638
	mov	r1, -2147483623
	mov	r2, -2147483622
.LBB133_35:                             // =>This Inner Loop Header: Depth=1
add	x1, 1
	mov	r4, x1
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, x1
	rem	r5, 4
	div	r5, 2
	mov	r3, x1
	div	r3, 4
	mov	r3, [r3]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	r3, r5
	rem	r3, 256
	mov	r4, r3
	mov	r5, r3
add	r5, 2147483600
add	r4, -48
	jl	r5, r0, .LBB133_40
	jmp	.LBB133_36
.LBB133_36:                             //   in Loop: Header=BB133_35 Depth=1
	mov	r4, r3
add	r4, -65
	rem	r4, 256
add	r4, -2147483648
	jg	r4, r1, .LBB133_38
	jmp	.LBB133_37
.LBB133_37:                             //   in Loop: Header=BB133_35 Depth=1
add	r3, -55
	mov	r4, r3
	jmp	.LBB133_40
.LBB133_38:                             //   in Loop: Header=BB133_35 Depth=1
	mov	r5, r3
add	r5, -97
	rem	r5, 256
add	r3, -87
add	r5, -2147483648
	mov	r4, r3
	jl	r5, r2, .LBB133_40
	jmp	.LBB133_39
.LBB133_39:                             //   in Loop: Header=BB133_35 Depth=1
	mov	r4, 36
.LBB133_40:                             //   in Loop: Header=BB133_35 Depth=1
	mov	x4, x7
	mov	x3, x6
	jl	r4, x2, .LBB133_35
	jmp	.LBB133_42
.LBB133_41:                             //   in Loop: Header=BB133_27 Depth=1
	mov	r0, x4
	div	r0, 65536
	rem	r0, 65536
	mov	r1, r0
	mov	r2, x4
	rem	r2, 65536
	mul	r1, x10
	mov	r3, r2
	mul	r3, x10
	div	r3, 65536
	rem	r3, 65536
	add	r3, r1
	mov	r1, r3
	div	r1, 65536
	rem	r1, 65536
	rem	r3, 65536
	mul	r2, x11
	add	r2, r3
	div	r2, 65536
	rem	r2, 65536
	add	r2, r1
	mul	r0, x11
	add	r0, r2
	mul	x3, x2
	mul	x4, x2
	add	x3, r0
	mov	r0, x4
	add	x4, x14
add	r0, -2147483648
	mov	r1, x4
add	r1, -2147483648
	inline execute store success score r0 vm_regs if score r1 vm_regs < r0 vm_regs
	add	x3, r0
add	x1, 1
	jmp	.LBB133_27
.LBB133_42:                             // %.loopexit
	jz	x0, .LBB133_44
	jmp	.LBB133_43
.LBB133_43:
	div	x0, 4
	mov	[x0], x1
.LBB133_44:
	jnz	x5, .LBB133_46
	jmp	.LBB133_45
.LBB133_45:
	mov	r0, 0
	mov	r1, 0
	sub	r1, x4
	inline execute store success score r2 vm_regs unless score x4 vm_regs matches 0
	add	x3, r2
	sub	r0, x3
	mov	x4, r1
	mov	x3, r0
.LBB133_46:
	mov	rax, x4
	mov	t0, x3
	mov	x14, [rsp]
	mov	x13, [rsp+1]
	mov	x12, [rsp+2]
	mov	x11, [rsp+3]
	mov	x10, [rsp+4]
	mov	x9, [rsp+5]
	mov	x8, [rsp+6]
	mov	x7, [rsp+7]
	mov	x6, [rsp+8]
	mov	x5, [rsp+9]
	mov	x4, [rsp+10]
	mov	x3, [rsp+11]
	mov	x2, [rsp+12]
	mov	x1, [rsp+13]
	mov	x0, [rsp+14]
add	rsp, 15
	ret
// -- End function
// -- Begin function strtoul
strtoul:                                // @strtoul
// %bb.0:
	mov	r3, r2
add	r3, -2147483648
	mov	r4, -2147483612
	jg	r3, r4, .LBB134_3
	jmp	.LBB134_1
.LBB134_1:
	mov	r3, 1
	je	r2, r3, .LBB134_3
	jmp	.LBB134_2
.LBB134_2:                              // %.preheader6.preheader
	mov	r5, r0
add	r5, 1
	mov	r3, -2147483643
	mov	r4, 32
	jmp	.LBB134_5
.LBB134_3:
	mov	r2, mcasm_static_ae1ee433e898fbebe332713895a0ca5e
	mov	[r2], 22
	mov	rax, 0
	jz	r1, .LBB134_40
	jmp	.LBB134_4
.LBB134_4:
	div	r1, 4
	mov	[r1], r0
	jmp	.LBB134_40
.LBB134_5:                              // %.preheader6
                                        // =>This Inner Loop Header: Depth=1
	mov	r6, r5
add	r6, -1
	mov	r7, r6
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r6
	rem	t0, 4
	div	t0, 2
	div	r6, 4
	mov	r6, [r6]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	div	r6, t0
	rem	r6, 256
	mov	r7, r6
add	r7, 2147483639
	jl	r7, r3, .LBB134_9
	jmp	.LBB134_6
.LBB134_6:                              // %.preheader6
                                        //   in Loop: Header=BB134_5 Depth=1
	je	r6, r4, .LBB134_9
	jmp	.LBB134_7
.LBB134_7:                              // %.preheader6
	mov	r3, 43
	je	r6, r3, .LBB134_11
	jmp	.LBB134_8
.LBB134_8:                              // %.preheader6
	mov	r3, 45
	je	r6, r3, .LBB134_10
	jmp	.LBB134_13
.LBB134_9:                              // %.preheader6.backedge
                                        //   in Loop: Header=BB134_5 Depth=1
add	r5, 1
	jmp	.LBB134_5
.LBB134_10:                             // %.loopexit8.loopexit
	mov	r3, 1
	jmp	.LBB134_12
.LBB134_11:                             // %.loopexit8.loopexit1
	mov	r3, 0
.LBB134_12:                             // %.loopexit8
	mov	r4, r5
add	r4, 1
	mov	r7, r5
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r5
	rem	t0, 4
	div	t0, 2
	div	r5, 4
	mov	r6, [r5]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	div	r6, t0
	rem	r6, 256
	mov	r5, r4
	jmp	.LBB134_14
.LBB134_13:                             // %.loopexit7.loopexit
	mov	r3, 0
.LBB134_14:                             // %.loopexit7
	mov	r4, r6
	rem	r4, 256
	mov	r7, 48
	jne	r4, r7, .LBB134_20
	jmp	.LBB134_15
.LBB134_15:
	mov	r4, r2
	rem	r4, 16
	mov	r6, r2
	div	r6, 32
	rem	r6, 2
	mul	r6, 32
	add	r6, r4
	jnz	r6, .LBB134_18
	jmp	.LBB134_16
.LBB134_16:
	mov	r4, r5
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r6, r5
	rem	r6, 4
	div	r6, 2
	mov	r7, r5
	div	r7, 4
	mov	r7, [r7]
	mul	r6, 65535
add	r6, 1
	mul	r6, r4
	div	r7, r6
	rem	r7, 256
	mov	r4, r7
	rem	r4, 32
	div	r7, 64
	mul	r7, 64
	add	r7, r4
	rem	r7, 256
	mov	r4, 88
	jne	r7, r4, .LBB134_18
	jmp	.LBB134_17
.LBB134_17:
	mov	r0, r5
add	r0, 1
	mov	r2, r0
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r4, r0
	rem	r4, 4
	div	r4, 2
	div	r0, 4
	mov	r6, [r0]
	mul	r4, 65535
add	r4, 1
	mul	r4, r2
	div	r6, r4
	rem	r6, 256
	mov	t1, r5
add	t1, 2
	mov	r4, 16
	mov	r0, r5
	jmp	.LBB134_22
.LBB134_18:
	mov	r6, 48
	mov	r4, 8
	mov	t1, r5
	jz	r2, .LBB134_22
	jmp	.LBB134_19
.LBB134_19:
	mov	r4, r2
	mov	t1, r5
	jmp	.LBB134_22
.LBB134_20:
	mov	r4, 10
	mov	t1, r5
	jz	r2, .LBB134_22
	jmp	.LBB134_21
.LBB134_21:
	mov	r4, r2
	mov	t1, r5
.LBB134_22:
	rem	r6, 256
	mov	r2, r4
	mov	r7, r6
add	r7, -1
add	r2, -2147483648
	mov	r5, r7
	div	r5, 32
	rem	r5, 2
	mul	r5, 32
	sub	r7, r5
	mov	r5, r6
add	r5, -2147483648
	mov	t0, -2147483591
add	r7, -6
	jg	r5, t0, .LBB134_24
	jmp	.LBB134_23
.LBB134_23:
	mov	r7, r6
.LBB134_24:
	mov	r5, r7
add	r5, 2147483600
	mov	rax, 0
	jge	r5, r2, .LBB134_34
	jmp	.LBB134_25
.LBB134_25:                             // %.preheader.preheader
	mov	r0, r4
	div	r0, 1073741824
	div	r0, 2
	mul	r0, 2147483647
add	r0, 2147483647
	div	r0, r4
	mul	r0, 2
	mov	r5, r0
	mul	r5, r4
	mov	r6, r5
	div	r6, 2
	rem	r6, 1073741824
	mul	r6, 2
	add	r6, r6
	sub	r5, r6
add	r5, 2147483647
	inline execute store success score r5 vm_regs if score r5 vm_regs >= r2 vm_regs
	add	r5, r0
	mov	r0, r5
	mul	r0, r4
	mov	r6, -1
	sub	r6, r0
add	r7, -48
add	t1, -1
	mov	t0, r5
add	t0, -2147483648
	mov	t2, -2147483591
add	r6, -2147483648
	mov	r0, t1
.LBB134_26:                             // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	t1, rax
add	t1, -2147483648
	jg	t1, t0, .LBB134_29
	jmp	.LBB134_27
.LBB134_27:                             //   in Loop: Header=BB134_26 Depth=1
	mov	t1, r7
add	t1, -2147483648
	jle	t1, r6, .LBB134_30
	jmp	.LBB134_28
.LBB134_28:                             //   in Loop: Header=BB134_26 Depth=1
	jne	rax, r5, .LBB134_30
	jmp	.LBB134_29
.LBB134_29:                             //   in Loop: Header=BB134_26 Depth=1
	mov	r7, r3
	div	r7, 2
	rem	r7, 2
	mul	r7, 2
	sub	r3, r7
add	r3, 2
	jmp	.LBB134_31
.LBB134_30:                             //   in Loop: Header=BB134_26 Depth=1
	mul	rax, r4
	add	rax, r7
.LBB134_31:                             //   in Loop: Header=BB134_26 Depth=1
add	r0, 1
	mov	t1, r0
	rem	t1, 2
	mul	t1, 255
add	t1, 1
	mov	t3, r0
	rem	t3, 4
	div	t3, 2
	mov	r7, r0
	div	r7, 4
	mov	r7, [r7]
	mul	t3, 65535
add	t3, 1
	mul	t3, t1
	div	r7, t3
	rem	r7, 256
	mov	t1, r7
add	t1, -1
	mov	t3, t1
	div	t3, 32
	rem	t3, 2
	mul	t3, 32
	sub	t1, t3
	mov	t3, r7
add	t3, -2147483648
add	t1, -6
	jg	t3, t2, .LBB134_33
	jmp	.LBB134_32
.LBB134_32:                             //   in Loop: Header=BB134_26 Depth=1
	mov	t1, r7
.LBB134_33:                             //   in Loop: Header=BB134_26 Depth=1
	mov	r7, t1
add	t1, 2147483600
add	r7, -48
	jl	t1, r2, .LBB134_26
	jmp	.LBB134_34
.LBB134_34:                             // %.loopexit
	jz	r1, .LBB134_36
	jmp	.LBB134_35
.LBB134_35:
	div	r1, 4
	mov	[r1], r0
.LBB134_36:
	mov	r0, r3
	rem	r3, 2
	rem	r0, 256
	jz	r3, .LBB134_38
	jmp	.LBB134_37
.LBB134_37:
	mov	r1, 0
	sub	r1, rax
	mov	rax, r1
.LBB134_38:
	div	r0, 2
	rem	r0, 2
	mul	r0, 2
	jz	r0, .LBB134_40
	jmp	.LBB134_39
.LBB134_39:
	mov	r0, mcasm_static_ae1ee433e898fbebe332713895a0ca5e
	mov	[r0], 34
	mov	rax, -1
.LBB134_40:
	ret
// -- End function
// -- Begin function strtoull
strtoull:                               // @strtoull
// %bb.0:
sub	rsp, 12
	mov	[rsp+11], x0
	mov	[rsp+10], x1
	mov	[rsp+9], x2
	mov	[rsp+8], x3
	mov	[rsp+7], x4
	mov	[rsp+6], x5
	mov	[rsp+5], x6
	mov	[rsp+4], x7
	mov	[rsp+3], x8
	mov	[rsp+2], x9
	mov	[rsp+1], x10
	mov	[rsp], x11
	mov	r3, r2
add	r3, -2147483648
	mov	r4, -2147483612
	mov	x0, r1
	mov	x1, r0
	jg	r3, r4, .LBB135_3
	jmp	.LBB135_1
.LBB135_1:
	mov	r0, 1
	je	r2, r0, .LBB135_3
	jmp	.LBB135_2
.LBB135_2:                              // %.preheader.preheader
	mov	r1, -2147483643
	mov	r3, 32
	mov	r0, x1
	jmp	.LBB135_5
.LBB135_3:
	mov	r0, mcasm_static_ae1ee433e898fbebe332713895a0ca5e
	mov	[r0], 22
	mov	x4, 0
	mov	x3, 0
	jz	x0, .LBB135_44
	jmp	.LBB135_4
.LBB135_4:
	div	x0, 4
	mov	[x0], x1
	jmp	.LBB135_44
.LBB135_5:                              // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r5, r0
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r0
	rem	r6, 4
	div	r6, 2
	mov	r4, r0
	div	r4, 4
	mov	r4, [r4]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r4, r6
	rem	r4, 256
	mov	r5, r4
add	r5, 2147483639
	jl	r5, r1, .LBB135_9
	jmp	.LBB135_6
.LBB135_6:                              // %.preheader
                                        //   in Loop: Header=BB135_5 Depth=1
	je	r4, r3, .LBB135_9
	jmp	.LBB135_7
.LBB135_7:                              // %.preheader
	mov	r1, 43
	je	r4, r1, .LBB135_10
	jmp	.LBB135_8
.LBB135_8:                              // %.preheader
	mov	r1, 45
	je	r4, r1, .LBB135_10
	jmp	.LBB135_11
.LBB135_9:                              // %isspace.exit
                                        //   in Loop: Header=BB135_5 Depth=1
add	r0, 1
	jmp	.LBB135_5
.LBB135_10:
add	r0, 1
	rem	r4, 256
	inline execute store success score x5 vm_regs unless score r4 vm_regs matches 45
	jmp	.LBB135_12
.LBB135_11:                             // %.loopexit51.loopexit
	mov	x5, 1
.LBB135_12:                             // %.loopexit51
	mov	r1, r2
	div	r1, 16
	rem	r1, 2
	mul	r1, 16
	mov	r3, r2
	sub	r3, r1
add	r3, 16
	mov	r1, 16
	mov	x2, r2
	je	r3, r1, .LBB135_13
	jmp	.LBB135_18
.LBB135_13:
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r3, r0
	rem	r3, 4
	div	r3, 2
	mov	r4, r0
	div	r4, 4
	mov	r4, [r4]
	mul	r3, 65535
add	r3, 1
	mul	r3, r1
	div	r4, r3
	rem	r4, 256
	mov	r1, 48
	mov	x2, 10
	jne	r4, r1, .LBB135_16
	jmp	.LBB135_14
.LBB135_14:
	mov	r1, r0
add	r1, 1
	mov	r3, r1
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r1
	rem	r4, 4
	div	r4, 2
	div	r1, 4
	mov	r1, [r1]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	div	r1, r4
	rem	r1, 256
	mov	r3, r1
	div	r3, 32
	rem	r3, 2
	mul	r3, 32
	sub	r1, r3
add	r1, 32
	mov	r3, 120
	mov	x2, 8
	je	r1, r3, .LBB135_15
	jmp	.LBB135_16
.LBB135_15:
add	r0, 2
	mov	x2, 16
	jmp	.LBB135_18
.LBB135_16:
	jz	r2, .LBB135_18
	jmp	.LBB135_17
.LBB135_17:
	mov	x2, r2
.LBB135_18:
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r3, r0
	rem	r3, 4
	div	r3, 2
	mov	r2, r0
	div	r2, 4
	mov	r2, [r2]
	mul	r3, 65535
add	r3, 1
	mul	r3, r1
	div	r2, r3
	rem	r2, 256
	mov	r1, r2
	mov	r3, r2
add	r3, 2147483600
	mov	r4, -2147483638
add	r1, -48
	jl	r3, r4, .LBB135_23
	jmp	.LBB135_19
.LBB135_19:
	mov	r1, r2
add	r1, -65
	rem	r1, 256
add	r1, -2147483648
	mov	r3, -2147483622
	jl	r1, r3, .LBB135_22
	jmp	.LBB135_20
.LBB135_20:
	mov	r4, r2
add	r4, -97
	rem	r4, 256
add	r2, -87
add	r4, -2147483648
	mov	r1, r2
	jl	r4, r3, .LBB135_23
	jmp	.LBB135_21
.LBB135_21:
	mov	r1, 36
	jmp	.LBB135_23
.LBB135_22:
add	r2, -55
	mov	r1, r2
.LBB135_23:
	mov	x4, 0
	mov	x3, 0
	jge	r1, x2, .LBB135_40
	jmp	.LBB135_24
.LBB135_24:
add	r0, 1
	mov	x6, -2147483638
	mov	x7, x2
	rem	x7, 65536
	mov	x8, x2
	div	x8, 65536
	rem	x8, 65536
	mov	x9, -2147483623
	mov	x10, -2147483622
	mov	x1, r0
	mov	x4, r1
.LBB135_25:                             // =>This Inner Loop Header: Depth=1
	mov	r1, x1
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, x1
	rem	r2, 4
	div	r2, 2
	mov	r0, x1
	div	r0, 4
	mov	r0, [r0]
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	div	r0, r2
	rem	r0, 256
	mov	x11, r0
	mov	r1, r0
add	r1, 2147483600
add	x11, -48
	jl	r1, x6, .LBB135_30
	jmp	.LBB135_26
.LBB135_26:                             //   in Loop: Header=BB135_25 Depth=1
	mov	r1, r0
add	r1, -65
	rem	r1, 256
add	r1, -2147483648
	jg	r1, x9, .LBB135_28
	jmp	.LBB135_27
.LBB135_27:                             //   in Loop: Header=BB135_25 Depth=1
add	r0, -55
	mov	x11, r0
	jmp	.LBB135_30
.LBB135_28:                             //   in Loop: Header=BB135_25 Depth=1
	mov	r1, r0
add	r1, -97
	rem	r1, 256
add	r0, -87
add	r1, -2147483648
	mov	x11, r0
	jl	r1, x10, .LBB135_30
	jmp	.LBB135_29
.LBB135_29:                             //   in Loop: Header=BB135_25 Depth=1
	mov	x11, 36
.LBB135_30:                             //   in Loop: Header=BB135_25 Depth=1
	jge	x11, x2, .LBB135_40
	jmp	.LBB135_31
.LBB135_31:                             //   in Loop: Header=BB135_25 Depth=1
	mov	r0, -1
	sub	r0, x11
	mov	r1, -1
	mov	r3, 0
	mov	r2, x2
	call	__udivdi3
	inline execute store success score r0 vm_regs if score x3 vm_regs = t0 vm_regs
add	t0, -2147483648
	mov	r1, x3
add	r1, -2147483648
	inline execute store success score r1 vm_regs if score r1 vm_regs <= t0 vm_regs
add	rax, -2147483648
	mov	r2, x4
add	r2, -2147483648
	inline execute store success score r2 vm_regs if score r2 vm_regs <= rax vm_regs
	sub	r2, r1
	mul	r2, r0
	add	r2, r1
	jnz	r2, .LBB135_39
	jmp	.LBB135_32
.LBB135_32:
	mov	r0, mcasm_static_ae1ee433e898fbebe332713895a0ca5e
	mov	[r0], 34
	mov	r0, -2147483638
	mov	r1, -2147483623
	mov	r2, -2147483622
	mov	x4, -1
	mov	x3, -1
.LBB135_33:                             // =>This Inner Loop Header: Depth=1
add	x1, 1
	mov	r4, x1
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, x1
	rem	r5, 4
	div	r5, 2
	mov	r3, x1
	div	r3, 4
	mov	r3, [r3]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	r3, r5
	rem	r3, 256
	mov	r4, r3
	mov	r5, r3
add	r5, 2147483600
add	r4, -48
	jl	r5, r0, .LBB135_38
	jmp	.LBB135_34
.LBB135_34:                             //   in Loop: Header=BB135_33 Depth=1
	mov	r4, r3
add	r4, -65
	rem	r4, 256
add	r4, -2147483648
	jg	r4, r1, .LBB135_36
	jmp	.LBB135_35
.LBB135_35:                             //   in Loop: Header=BB135_33 Depth=1
add	r3, -55
	mov	r4, r3
	jmp	.LBB135_38
.LBB135_36:                             //   in Loop: Header=BB135_33 Depth=1
	mov	r5, r3
add	r5, -97
	rem	r5, 256
add	r3, -87
add	r5, -2147483648
	mov	r4, r3
	jl	r5, r2, .LBB135_38
	jmp	.LBB135_37
.LBB135_37:                             //   in Loop: Header=BB135_33 Depth=1
	mov	r4, 36
.LBB135_38:                             //   in Loop: Header=BB135_33 Depth=1
	jl	r4, x2, .LBB135_33
	jmp	.LBB135_40
.LBB135_39:                             //   in Loop: Header=BB135_25 Depth=1
	mov	r0, x4
	div	r0, 65536
	rem	r0, 65536
	mov	r1, r0
	mov	r2, x4
	rem	r2, 65536
	mul	r1, x7
	mov	r3, r2
	mul	r3, x7
	div	r3, 65536
	rem	r3, 65536
	add	r3, r1
	mov	r1, r3
	div	r1, 65536
	rem	r1, 65536
	rem	r3, 65536
	mul	r2, x8
	add	r2, r3
	div	r2, 65536
	rem	r2, 65536
	add	r2, r1
	mul	r0, x8
	add	r0, r2
	mul	x3, x2
	mul	x4, x2
	add	x3, r0
	mov	r0, x4
	add	x4, x11
add	r0, -2147483648
	mov	r1, x4
add	r1, -2147483648
	inline execute store success score r0 vm_regs if score r1 vm_regs < r0 vm_regs
	add	x3, r0
add	x1, 1
	jmp	.LBB135_25
.LBB135_40:                             // %.loopexit
	jz	x0, .LBB135_42
	jmp	.LBB135_41
.LBB135_41:
	div	x0, 4
	mov	[x0], x1
.LBB135_42:
	rem	x5, 2
	jnz	x5, .LBB135_44
	jmp	.LBB135_43
.LBB135_43:
	mov	r0, 0
	mov	r1, 0
	sub	r1, x4
	inline execute store success score r2 vm_regs unless score x4 vm_regs matches 0
	add	x3, r2
	sub	r0, x3
	mov	x4, r1
	mov	x3, r0
.LBB135_44:
	mov	rax, x4
	mov	t0, x3
	mov	x11, [rsp]
	mov	x10, [rsp+1]
	mov	x9, [rsp+2]
	mov	x8, [rsp+3]
	mov	x7, [rsp+4]
	mov	x6, [rsp+5]
	mov	x5, [rsp+6]
	mov	x4, [rsp+7]
	mov	x3, [rsp+8]
	mov	x2, [rsp+9]
	mov	x1, [rsp+10]
	mov	x0, [rsp+11]
add	rsp, 12
	ret
// -- End function
// -- Begin function bcmp
bcmp:                                   // @bcmp
// %bb.0:
	mov	r3, r2
add	r3, -2147483648
	mov	r5, -2147483644
	mov	r4, r2
	jl	r3, r5, .LBB136_5
	jmp	.LBB136_1
.LBB136_1:
	mov	t4, r1
	mov	t5, r0
	call	__mcasm_and_255
	mov	r3, rax
	mov	r4, r1
	add	r4, r0
	sub	r4, r3
	rem	r4, 4
	jnz	r4, .LBB136_6
	jmp	.LBB136_2
.LBB136_2:                              // %.preheader.i.preheader
	mov	r3, -2147483645
.LBB136_3:                              // %.preheader.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r4, r0
	div	r4, 4
	mov	r4, [r4]
	mov	r5, r1
	div	r5, 4
	mov	r5, [r5]
	jne	r4, r5, .LBB136_6
	jmp	.LBB136_4
.LBB136_4:                              //   in Loop: Header=BB136_3 Depth=1
add	r0, 4
	mov	r4, r2
add	r4, -4
	mov	r5, r2
add	r5, 2147483644
add	r1, 4
	mov	r2, r4
	jg	r5, r3, .LBB136_3
	jmp	.LBB136_5
.LBB136_5:                              // %.loopexit8.i
	mov	rax, 0
	mov	r2, r4
	jz	r4, .LBB136_10
	jmp	.LBB136_6
.LBB136_6:                              // %.loopexit7.i.preheader
.LBB136_7:                              // %.loopexit7.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r3, r0
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r0
	rem	r4, 4
	div	r4, 2
	mov	r5, r0
	div	r5, 4
	mov	rax, [r5]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	div	rax, r4
	mov	r4, r1
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r1
	rem	r5, 4
	div	r5, 2
	mul	r5, 65535
	mov	r3, r1
	div	r3, 4
	mov	r3, [r3]
add	r5, 1
	mul	r5, r4
	rem	rax, 256
	div	r3, r5
	rem	r3, 256
	je	rax, r3, .LBB136_9
	jmp	.LBB136_8
.LBB136_8:
	rem	r3, 256
	rem	rax, 256
	sub	rax, r3
	jmp	.LBB136_10
.LBB136_9:                              //   in Loop: Header=BB136_7 Depth=1
add	r2, -1
add	r0, 1
add	r1, 1
	mov	rax, 0
	jnz	r2, .LBB136_7
	jmp	.LBB136_10
.LBB136_10:                             // %memcmp.exit
	ret
// -- End function
// -- Begin function bcopy
bcopy:                                  // @bcopy
// %bb.0:
	mov	r4, r1
add	r4, -2147483648
	mov	r3, r0
add	r3, -2147483648
	jge	r3, r4, .LBB137_10
	jmp	.LBB137_1
.LBB137_1:
	mov	r3, r0
	add	r3, r2
	mov	r5, r3
add	r5, -2147483648
	jge	r4, r5, .LBB137_10
	jmp	.LBB137_2
.LBB137_2:
	mov	r4, r1
	mov	r5, r2
add	r5, -2147483648
	mov	r6, -2147483644
	add	r4, r2
	jl	r5, r6, .LBB137_7
	jmp	.LBB137_3
.LBB137_3:
	mov	t4, r3
	mov	t5, r4
	call	__mcasm_and_255
	mov	r5, rax
	mov	r6, r3
	add	r6, r4
	sub	r6, r5
	rem	r6, 4
	jnz	r6, .LBB137_8
	jmp	.LBB137_4
.LBB137_4:                              // %.preheader.i.preheader
	mov	r5, -2147483645
.LBB137_5:                              // %.preheader.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r6, r2
add	r2, -4
	mov	r3, r2
	add	r3, r0
	mov	r4, r3
	div	r4, 4
	mov	r7, [r4]
	mov	r4, r2
	add	r4, r1
	mov	t0, r4
	div	t0, 4
add	r6, 2147483644
	mov	[t0], r7
	jg	r6, r5, .LBB137_5
	jmp	.LBB137_6
.LBB137_6:                              // %.loopexit9.i.loopexit
.LBB137_7:                              // %.loopexit9.i
	jz	r2, .LBB137_21
	jmp	.LBB137_8
.LBB137_8:                              // %.preheader
add	r3, -1
add	r4, -1
.LBB137_9:                              // =>This Inner Loop Header: Depth=1
add	r2, -1
	mov	r0, r3
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r1, r3
	rem	r1, 4
	div	r1, 2
	mov	r5, r3
	div	r5, 4
	mov	r5, [r5]
	mul	r1, 65535
add	r1, 1
	mul	r1, r0
	div	r5, r1
	rem	r5, 256
	mov	r0, r4
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r1, r4
	rem	r1, 4
	div	r1, 2
	mov	r6, r4
	div	r6, 4
	mov	r7, [r6]
	mul	r1, 65535
add	r1, 1
	mul	r1, r0
	rem	r5, 256
	mov	r0, r7
	div	r0, r1
	rem	r0, 256
	sub	r5, r0
	mul	r5, r1
	add	r5, r7
	mov	[r6], r5
add	r3, -1
add	r4, -1
	jz	r2, .LBB137_21
	jmp	.LBB137_9
.LBB137_10:
	mov	r3, r2
add	r3, -2147483648
	mov	r4, -2147483644
	jl	r3, r4, .LBB137_18
	jmp	.LBB137_11
.LBB137_11:
	mov	t4, r1
	mov	t5, r0
	call	__mcasm_and_255
	mov	r4, rax
	mov	r5, r1
	add	r5, r0
	sub	r5, r4
	rem	r5, 4
	jnz	r5, .LBB137_19
	jmp	.LBB137_12
.LBB137_12:
	mov	r4, -2147483632
	jl	r3, r4, .LBB137_14
	jmp	.LBB137_13
.LBB137_13:                             // %.preheader12.i.preheader
	mov	r3, -2147483633
	jmp	.LBB137_16
.LBB137_14:                             // %.preheader54
	mov	r3, -2147483645
	mov	r6, r0
	mov	r4, r1
	mov	r5, r2
	jmp	.LBB137_17
.LBB137_15:
	mov	r3, 3
	jg	r2, r3, .LBB137_14
	jmp	.LBB137_18
.LBB137_16:                             // %.preheader12.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r4, r2
	mov	r5, r0
	mov	r6, r0
	div	r6, 4
	mov	r6, [r6]
add	r5, 4
	mov	r7, r1
add	r7, 4
	mov	t0, r1
	div	t0, 4
	mov	[t0], r6
	mov	r6, r0
	div	r5, 4
	mov	r5, [r5]
add	r6, 8
	mov	t0, r1
add	t0, 8
	div	r7, 4
	mov	[r7], r5
	mov	r5, r0
	div	r6, 4
	mov	r6, [r6]
add	r5, 12
	mov	r7, r1
add	r7, 12
	div	t0, 4
	mov	[t0], r6
	div	r5, 4
	mov	r5, [r5]
add	r0, 16
add	r1, 16
	div	r7, 4
	mov	[r7], r5
add	r4, 2147483632
add	r2, -16
	jg	r4, r3, .LBB137_16
	jmp	.LBB137_15
.LBB137_17:                             // =>This Inner Loop Header: Depth=1
add	r0, 4
	div	r6, 4
	mov	r6, [r6]
add	r1, 4
	div	r4, 4
add	r2, -4
	mov	r7, r5
add	r7, 2147483644
	mov	[r4], r6
	mov	r6, r0
	mov	r4, r1
	mov	r5, r2
	jg	r7, r3, .LBB137_17
	jmp	.LBB137_18
.LBB137_18:                             // %.loopexit11.i
	jz	r2, .LBB137_21
	jmp	.LBB137_19
.LBB137_19:                             // %.preheader49
	mov	r3, r0
	mov	r4, r1
.LBB137_20:                             // =>This Inner Loop Header: Depth=1
add	r2, -1
add	r3, 1
	mov	r5, r0
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r0
	rem	r6, 4
	div	r6, 2
	div	r0, 4
	mov	r0, [r0]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r0, r6
	rem	r0, 256
add	r4, 1
	mov	r5, r1
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r1
	rem	r6, 4
	div	r6, 2
	div	r1, 4
	mov	r7, [r1]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	rem	r0, 256
	mov	r5, r7
	div	r5, r6
	rem	r5, 256
	sub	r0, r5
	mul	r0, r6
	add	r0, r7
	mov	[r1], r0
	mov	r0, r3
	mov	r1, r4
	jnz	r2, .LBB137_20
	jmp	.LBB137_21
.LBB137_21:                             // %memmove.exit
	ret
// -- End function
// -- Begin function bzero
bzero:                                  // @bzero
// %bb.0:
	mov	r2, r0
	rem	r2, 4
	jz	r2, .LBB138_4
	jmp	.LBB138_1
.LBB138_1:                              // %.preheader1.preheader
	mov	r2, r0
add	r2, 1
	mov	r3, r0
.LBB138_2:                              // %.preheader1
                                        // =>This Inner Loop Header: Depth=1
	jz	r1, .LBB138_14
	jmp	.LBB138_3
.LBB138_3:                              //   in Loop: Header=BB138_2 Depth=1
add	r1, -1
	mov	r0, r3
add	r0, 1
	mov	r4, r3
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r3
	rem	r5, 4
	div	r3, 4
	mov	r6, [r3]
	div	r5, 2
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	mov	r4, r6
	div	r4, r5
	rem	r4, 256
	mov	r7, 0
	sub	r7, r4
	mul	r7, r5
	add	r7, r6
	mov	[r3], r7
	mov	r4, r2
	rem	r4, 4
add	r2, 1
	mov	r3, r0
	jnz	r4, .LBB138_2
	jmp	.LBB138_4
.LBB138_4:                              // %.loopexit7.i
	mov	r2, r1
add	r2, -2147483648
	mov	r3, -2147483644
	jl	r2, r3, .LBB138_11
	jmp	.LBB138_5
.LBB138_5:
	mov	r3, -2147483632
	jl	r2, r3, .LBB138_7
	jmp	.LBB138_6
.LBB138_6:                              // %.preheader.i.preheader
	mov	r2, -2147483633
	jmp	.LBB138_9
.LBB138_7:                              // %.preheader30
	mov	r2, -2147483645
	mov	r3, r0
	mov	r4, r1
	jmp	.LBB138_10
.LBB138_8:
	mov	r2, 3
	jg	r1, r2, .LBB138_7
	jmp	.LBB138_11
.LBB138_9:                              // %.preheader.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r3, r1
	mov	r4, r0
add	r4, 4
	mov	r5, r0
	div	r5, 4
	mov	[r5], 0
	mov	r5, r0
add	r5, 8
	div	r4, 4
	mov	[r4], 0
	mov	r4, r0
add	r4, 12
	div	r5, 4
	mov	[r5], 0
add	r0, 16
	div	r4, 4
	mov	[r4], 0
add	r3, 2147483632
add	r1, -16
	jg	r3, r2, .LBB138_9
	jmp	.LBB138_8
.LBB138_10:                             // =>This Inner Loop Header: Depth=1
add	r0, 4
	div	r3, 4
add	r1, -4
	mov	r5, r4
add	r5, 2147483644
	mov	[r3], 0
	mov	r3, r0
	mov	r4, r1
	jg	r5, r2, .LBB138_10
	jmp	.LBB138_11
.LBB138_11:                             // %.loopexit5.i
	jz	r1, .LBB138_14
	jmp	.LBB138_12
.LBB138_12:                             // %.preheader.preheader
	mov	r2, r0
.LBB138_13:                             // %.preheader
                                        // =>This Inner Loop Header: Depth=1
add	r1, -1
add	r2, 1
	mov	r3, r0
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r0
	rem	r4, 4
	div	r0, 4
	mov	r5, [r0]
	div	r4, 2
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	mov	r3, r5
	div	r3, r4
	rem	r3, 256
	mov	r6, 0
	sub	r6, r3
	mul	r6, r4
	add	r6, r5
	mov	[r0], r6
	mov	r0, r2
	jnz	r1, .LBB138_13
	jmp	.LBB138_14
.LBB138_14:                             // %memset.exit
	ret
// -- End function
// -- Begin function index
index:                                  // @index
// %bb.0:
	jmp	strchr
// -- End function
// -- Begin function memccpy
memccpy:                                // @memccpy
// %bb.0:
	mov	r4, r3
add	r4, -2147483648
	mov	r5, -2147483644
	rem	r2, 256
	jl	r4, r5, .LBB140_5
	jmp	.LBB140_1
.LBB140_1:
	mov	t4, r1
	mov	t5, r0
	call	__mcasm_and_255
	mov	r4, rax
	mov	r5, r1
	add	r5, r0
	sub	r5, r4
	rem	r5, 4
	jnz	r5, .LBB140_5
	jmp	.LBB140_2
.LBB140_2:
	mov	r4, r2
	mul	r4, 16843009
	mov	r5, -2147483645
.LBB140_3:                              // =>This Inner Loop Header: Depth=1
	mov	r6, r1
	div	r6, 4
	mov	r6, [r6]
	mov	r7, r6
	add	r7, r4
	mov	t4, r6
	mov	t5, r4
	call	__mcasm_and_255
	mov	t0, rax
	add	t0, t0
	sub	r7, t0
	mov	t0, r7
	rem	t0, 256
	mov	t1, r7
	div	t1, 256
	rem	t1, 256
	mov	t2, r7
	div	t2, 65536
	rem	t2, 256
	div	r7, 16777216
	rem	r7, 256
	mul	r7, t0
	mul	r7, t1
	mul	r7, t2
	jz	r7, .LBB140_5
	jmp	.LBB140_4
.LBB140_4:                              //   in Loop: Header=BB140_3 Depth=1
add	r1, 4
	mov	r7, r0
add	r7, 4
	div	r0, 4
	mov	t0, r3
add	r3, -4
add	t0, 2147483644
	mov	[r0], r6
	mov	r0, r7
	jg	t0, r5, .LBB140_3
	jmp	.LBB140_5
.LBB140_5:                              // %.loopexit
.LBB140_6:                              // =>This Inner Loop Header: Depth=1
	mov	rax, 0
	jz	r3, .LBB140_8
	jmp	.LBB140_7
.LBB140_7:                              //   in Loop: Header=BB140_6 Depth=1
add	r3, -1
	mov	r4, r1
add	r4, 1
	mov	r5, r1
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r1
	rem	r6, 4
	div	r6, 2
	div	r1, 4
	mov	r7, [r1]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r7, r6
	rem	r7, 256
	mov	rax, r0
add	rax, 1
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r5, r0
	rem	r5, 4
	div	r5, 2
	div	r0, 4
	mov	r6, [r0]
	mul	r5, 65535
add	r5, 1
	mul	r5, r1
	mov	r1, r7
	rem	r1, 256
	mov	t0, r6
	div	t0, r5
	rem	t0, 256
	sub	r1, t0
	mul	r1, r5
	add	r1, r6
	mov	[r0], r1
	mov	r0, rax
	mov	r1, r4
	jne	r7, r2, .LBB140_6
	jmp	.LBB140_8
.LBB140_8:
	ret
// -- End function
// -- Begin function memchr
memchr:                                 // @memchr
// %bb.0:
	mov	r3, r0
	rem	r3, 4
	rem	r1, 256
	jz	r3, .LBB141_5
	jmp	.LBB141_1
.LBB141_1:
	mov	r3, r0
add	r3, 1
.LBB141_2:                              // =>This Inner Loop Header: Depth=1
	mov	rax, 0
	jz	r2, .LBB141_13
	jmp	.LBB141_3
.LBB141_3:                              //   in Loop: Header=BB141_2 Depth=1
	mov	r4, r0
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r0
	rem	r5, 4
	div	r5, 2
	mov	r6, r0
	div	r6, 4
	mov	r6, [r6]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	r6, r5
	rem	r6, 256
	mov	rax, r0
	je	r6, r1, .LBB141_13
	jmp	.LBB141_4
.LBB141_4:                              //   in Loop: Header=BB141_2 Depth=1
add	r0, 1
	mov	r4, r3
	rem	r4, 4
add	r3, 1
add	r2, -1
	jnz	r4, .LBB141_2
	jmp	.LBB141_5
.LBB141_5:                              // %.loopexit9
	mov	r3, r2
add	r3, -2147483648
	mov	r4, -2147483644
	jl	r3, r4, .LBB141_9
	jmp	.LBB141_6
.LBB141_6:
	mov	r4, r1
	mul	r4, 16843009
	mov	r5, -2147483645
	mov	r3, r2
.LBB141_7:                              // =>This Inner Loop Header: Depth=1
	mov	r2, r0
	div	r2, 4
	mov	r2, [r2]
	mov	t4, r2
	mov	t5, r4
	call	__mcasm_and_255
	mov	r6, rax
	add	r2, r4
	add	r6, r6
	sub	r2, r6
	mov	r6, r2
	rem	r6, 256
	mov	r7, r2
	div	r7, 256
	rem	r7, 256
	mov	t0, r2
	div	t0, 65536
	rem	t0, 256
	div	r2, 16777216
	rem	r2, 256
	mul	r2, r6
	mul	r2, r7
	mul	r2, t0
	jz	r2, .LBB141_10
	jmp	.LBB141_8
.LBB141_8:                              //   in Loop: Header=BB141_7 Depth=1
	mov	r2, r3
add	r2, -4
	mov	r6, r3
add	r6, 2147483644
add	r0, 4
	mov	r3, r2
	jg	r6, r5, .LBB141_7
	jmp	.LBB141_9
.LBB141_9:                              // %.loopexit6
	mov	rax, 0
	mov	r3, r2
	jz	r2, .LBB141_13
	jmp	.LBB141_10
.LBB141_10:                             // %.loopexit5
.LBB141_11:                             // =>This Inner Loop Header: Depth=1
	mov	r2, r0
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r4, r0
	rem	r4, 4
	div	r4, 2
	mov	r5, r0
	div	r5, 4
	mov	r5, [r5]
	mul	r4, 65535
add	r4, 1
	mul	r4, r2
	div	r5, r4
	rem	r5, 256
	mov	rax, r0
	je	r5, r1, .LBB141_13
	jmp	.LBB141_12
.LBB141_12:                             //   in Loop: Header=BB141_11 Depth=1
add	r3, -1
add	r0, 1
	mov	rax, 0
	jnz	r3, .LBB141_11
	jmp	.LBB141_13
.LBB141_13:                             // %.loopexit
	ret
// -- End function
// -- Begin function memcmp
memcmp:                                 // @memcmp
// %bb.0:
	mov	r3, r2
add	r3, -2147483648
	mov	r5, -2147483644
	mov	r4, r2
	jl	r3, r5, .LBB142_5
	jmp	.LBB142_1
.LBB142_1:
	mov	t4, r1
	mov	t5, r0
	call	__mcasm_and_255
	mov	r3, rax
	mov	r4, r1
	add	r4, r0
	sub	r4, r3
	rem	r4, 4
	jnz	r4, .LBB142_6
	jmp	.LBB142_2
.LBB142_2:                              // %.preheader.preheader
	mov	r3, -2147483645
.LBB142_3:                              // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r4, r0
	div	r4, 4
	mov	r4, [r4]
	mov	r5, r1
	div	r5, 4
	mov	r5, [r5]
	jne	r4, r5, .LBB142_6
	jmp	.LBB142_4
.LBB142_4:                              //   in Loop: Header=BB142_3 Depth=1
add	r0, 4
	mov	r4, r2
add	r4, -4
	mov	r5, r2
add	r5, 2147483644
add	r1, 4
	mov	r2, r4
	jg	r5, r3, .LBB142_3
	jmp	.LBB142_5
.LBB142_5:                              // %.loopexit8
	mov	rax, 0
	mov	r2, r4
	jz	r4, .LBB142_10
	jmp	.LBB142_6
.LBB142_6:                              // %.loopexit7.preheader
.LBB142_7:                              // %.loopexit7
                                        // =>This Inner Loop Header: Depth=1
	mov	r3, r0
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r0
	rem	r4, 4
	div	r4, 2
	mov	r5, r0
	div	r5, 4
	mov	rax, [r5]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	div	rax, r4
	mov	r4, r1
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r1
	rem	r5, 4
	div	r5, 2
	mul	r5, 65535
	mov	r3, r1
	div	r3, 4
	mov	r3, [r3]
add	r5, 1
	mul	r5, r4
	rem	rax, 256
	div	r3, r5
	rem	r3, 256
	je	rax, r3, .LBB142_9
	jmp	.LBB142_8
.LBB142_8:
	rem	r3, 256
	rem	rax, 256
	sub	rax, r3
	jmp	.LBB142_10
.LBB142_9:                              //   in Loop: Header=BB142_7 Depth=1
add	r2, -1
add	r0, 1
add	r1, 1
	mov	rax, 0
	jnz	r2, .LBB142_7
	jmp	.LBB142_10
.LBB142_10:                             // %.loopexit
	ret
// -- End function
// -- Begin function memcpy
memcpy:                                 // @memcpy
// %bb.0:
	mov	r4, r2
add	r4, -2147483648
	mov	r5, -2147483632
	mov	rax, r0
	mov	r3, rax
	jl	r4, r5, .LBB143_13
	jmp	.LBB143_1
.LBB143_1:
	mov	r3, rax
	rem	r3, 4
	mov	r4, 8
	sub	r4, r3
	mov	r0, 0
	mov	r6, r1
.LBB143_2:                              // =>This Inner Loop Header: Depth=1
	mov	r5, r1
	add	r5, r0
	mov	r7, rax
	add	r7, r0
	mov	t0, r5
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r5
	rem	t1, 4
	div	t1, 2
	div	r5, 4
	mov	r5, [r5]
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	div	r5, t1
	rem	r5, 256
	mov	t0, r7
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r7
	rem	t1, 4
	div	t1, 2
	div	r7, 4
	mov	t2, [r7]
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	rem	r5, 256
	mov	t0, t2
	div	t0, t1
	rem	t0, 256
	sub	r5, t0
	mul	r5, t1
	add	r5, t2
	mov	[r7], r5
add	r0, 1
add	r6, 1
	jne	r4, r0, .LBB143_2
	jmp	.LBB143_3
.LBB143_3:
	mov	r4, r1
	add	r4, r0
	add	r2, r3
	mov	r3, r4
	rem	r3, 4
add	r2, -8
	jnz	r3, .LBB143_10
	jmp	.LBB143_4
.LBB143_4:
	mov	r3, rax
	mov	r5, r2
add	r5, -2147483648
	mov	r6, -2147483632
	add	r3, r0
	jl	r5, r6, .LBB143_7
	jmp	.LBB143_5
.LBB143_5:                              // %.preheader.preheader
	mov	r3, rax
	add	r3, r0
	add	r1, r0
	mov	r0, 0
	mov	r4, -2147483633
	jmp	.LBB143_8
.LBB143_6:
	add	r1, r0
	mov	r5, 4
	add	r3, r0
	mov	r4, r1
	jl	r2, r5, .LBB143_13
	jmp	.LBB143_7
.LBB143_7:                              // %.preheader59
	mov	r0, -2147483645
	mov	r5, r2
	mov	r6, r3
	mov	r1, r4
	jmp	.LBB143_9
.LBB143_8:                              // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r5, r1
	add	r5, r0
	mov	r6, r3
	add	r6, r0
	mov	r7, r5
	div	r7, 4
	mov	r7, [r7]
	mov	t0, r6
	div	t0, 4
	mov	t1, r5
add	t1, 4
	div	t1, 4
	mov	t1, [t1]
	mov	[t0], r7
	mov	r7, r2
	mov	t0, r6
add	t0, 4
	div	t0, 4
	mov	[t0], t1
	mov	t0, r5
add	t0, 8
	div	t0, 4
	mov	t0, [t0]
	mov	t1, r6
add	t1, 8
	div	t1, 4
add	r5, 12
	div	r5, 4
	mov	r5, [r5]
	mov	[t1], t0
add	r6, 12
	div	r6, 4
	mov	[r6], r5
add	r2, -16
add	r7, 2147483632
add	r0, 16
	jg	r7, r4, .LBB143_8
	jmp	.LBB143_6
.LBB143_9:                              // =>This Inner Loop Header: Depth=1
add	r1, 4
	div	r4, 4
	mov	r4, [r4]
add	r3, 4
	div	r6, 4
add	r2, -4
	mov	r7, r5
add	r7, 2147483644
	mov	[r6], r4
	mov	r5, r2
	mov	r6, r3
	mov	r4, r1
	jg	r7, r0, .LBB143_9
	jmp	.LBB143_13
.LBB143_10:
	mov	r5, 8
	sub	r5, r3
	rem	r6, 4
	sub	r1, r6
	mul	r3, 8
	mov	r6, r1
	add	r6, r0
	div	r6, 4
	mov	t0, [r6]
	mov	r7, r1
add	r7, 4
	mov	r6, 0
	mov	t1, r3
	div	t1, 4
	rem	t1, 2
	mul	t1, 15
add	t1, 1
	mov	t2, r3
	div	t2, 2
	rem	t2, 2
	mul	t2, 3
add	t2, 1
	mul	t2, t1
	mov	t3, r3
	div	t3, 8
	rem	t3, 2
	mul	t3, 255
add	t3, 1
	mul	t3, t2
	mov	t1, r3
	div	t1, 16
	rem	t1, 2
	mul	t1, 65535
add	t1, 1
	mul	t1, t3
	mov	t2, -2147483648
	div	t2, t1
	rem	r3, 2
add	r3, 1
	div	t2, r3
add	r5, -2147483648
.LBB143_11:                             // =>This Inner Loop Header: Depth=1
	mov	t3, r2
	mov	t4, rax
	mov	t5, r0
	add	t5, r6
	add	t5, r7
	div	t5, 4
	mov	t5, [t5]
	add	t4, r6
	add	t4, r0
	mov	t6, t0
	div	t6, 1073741824
	div	t6, 2
	mov	t7, t5
	sub	t7, t6
	mul	t7, t2
	mul	t7, 2
	div	t0, t1
	div	t0, r3
	sub	t0, t7
	div	t4, 4
	mov	[t4], t0
add	r2, -4
add	t3, 2147483644
add	r6, 4
	mov	t0, t5
	jge	t3, r5, .LBB143_11
	jmp	.LBB143_12
.LBB143_12:
	mov	r3, r4
	div	r3, 4
	mul	r3, 4
	sub	r4, r3
	add	r4, r6
	add	r4, r1
	add	r4, r0
	add	r0, rax
	add	r0, r6
	mov	r3, r0
	mov	r1, r4
	jmp	.LBB143_14
.LBB143_13:                             // %.loopexit8
	jz	r2, .LBB143_16
	jmp	.LBB143_14
.LBB143_14:                             // %.preheader56
	mov	r0, r1
	mov	r4, r3
.LBB143_15:                             // =>This Inner Loop Header: Depth=1
add	r2, -1
add	r0, 1
	mov	r5, r1
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r1
	rem	r6, 4
	div	r6, 2
	div	r1, 4
	mov	r1, [r1]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r1, r6
	rem	r1, 256
add	r4, 1
	mov	r5, r3
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r3
	rem	r6, 4
	div	r6, 2
	div	r3, 4
	mov	r7, [r3]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	rem	r1, 256
	mov	r5, r7
	div	r5, r6
	rem	r5, 256
	sub	r1, r5
	mul	r1, r6
	add	r1, r7
	mov	[r3], r1
	mov	r3, r4
	mov	r1, r0
	jnz	r2, .LBB143_15
	jmp	.LBB143_16
.LBB143_16:                             // %.loopexit
	ret
// -- End function
// -- Begin function two_way_long_needle
two_way_long_needle:                    // @two_way_long_needle
// %bb.0:
sub	rsp, 264
	mov	[rsp+263], x0
	mov	[rsp+262], x1
	mov	[rsp+261], x2
	mov	[rsp+260], x3
	mov	[rsp+259], x4
	mov	[rsp+258], x5
	mov	[rsp+257], x6
	mov	[rsp+256], x7
	mov	r6, 0
	mov	r4, 1
	mov	r7, r3
add	r7, -2147483648
	mov	t0, -2147483646
	mov	r5, 0
	jl	r7, t0, .LBB144_22
	jmp	.LBB144_1
.LBB144_1:                              // %.preheader30.preheader
	mov	r5, -1
	mov	t2, 0
	mov	t1, 1
	mov	t0, 1
.LBB144_2:                              // %.preheader30
                                        // =>This Inner Loop Header: Depth=1
	mov	t3, r2
	add	t3, t1
	mov	t4, t3
	rem	t4, 2
	mul	t4, 255
add	t4, 1
	mov	t5, t3
	rem	t5, 4
	div	t5, 2
	div	t3, 4
	mov	t3, [t3]
	mul	t5, 65535
add	t5, 1
	mul	t5, t4
	div	t3, t5
	mov	t4, r2
	add	t4, r5
	add	t4, t0
	rem	t3, 256
	mov	t5, t4
	rem	t5, 2
	mul	t5, 255
add	t5, 1
	mov	t6, t4
	rem	t6, 4
	div	t6, 2
	div	t4, 4
	mov	t4, [t4]
	mul	t6, 65535
add	t6, 1
	mul	t6, t5
	div	t4, t6
	rem	t4, 256
	mov	t5, t3
add	t5, -2147483648
	mov	t6, t4
add	t6, -2147483648
	jge	t5, t6, .LBB144_4
	jmp	.LBB144_3
.LBB144_3:                              //   in Loop: Header=BB144_2 Depth=1
	mov	r4, t1
	sub	r4, r5
	mov	t0, 1
	jmp	.LBB144_9
.LBB144_4:                              //   in Loop: Header=BB144_2 Depth=1
	rem	t4, 256
	rem	t3, 256
	jne	t3, t4, .LBB144_8
	jmp	.LBB144_5
.LBB144_5:                              //   in Loop: Header=BB144_2 Depth=1
	je	t0, r4, .LBB144_7
	jmp	.LBB144_6
.LBB144_6:                              //   in Loop: Header=BB144_2 Depth=1
add	t0, 1
	mov	t1, t2
	jmp	.LBB144_9
.LBB144_7:                              //   in Loop: Header=BB144_2 Depth=1
	add	t2, r4
	mov	t0, 1
	mov	t1, t2
	jmp	.LBB144_9
.LBB144_8:                              //   in Loop: Header=BB144_2 Depth=1
	mov	t1, t2
add	t1, 1
	mov	t0, 1
	mov	r5, t2
	mov	r4, 1
.LBB144_9:                              //   in Loop: Header=BB144_2 Depth=1
	mov	t2, t1
	mov	t1, t0
	add	t1, t2
	mov	t3, t1
add	t3, -2147483648
	jl	t3, r7, .LBB144_2
	jmp	.LBB144_10
.LBB144_10:                             // %.preheader29.preheader
	mov	t0, -1
	mov	t4, 0
	mov	t3, 1
	mov	t1, 1
	mov	t2, 1
.LBB144_11:                             // %.preheader29
                                        // =>This Inner Loop Header: Depth=1
	mov	t5, r2
	add	t5, t3
	mov	t6, t5
	rem	t6, 2
	mul	t6, 255
add	t6, 1
	mov	t7, t5
	rem	t7, 4
	div	t7, 2
	div	t5, 4
	mov	t5, [t5]
	mul	t7, 65535
add	t7, 1
	mul	t7, t6
	div	t5, t7
	mov	t6, r2
	add	t6, t0
	add	t6, t2
	rem	t5, 256
	mov	t7, t6
	rem	t7, 2
	mul	t7, 255
add	t7, 1
	mov	rax, t6
	rem	rax, 4
	div	rax, 2
	div	t6, 4
	mov	t6, [t6]
	mul	rax, 65535
add	rax, 1
	mul	rax, t7
	div	t6, rax
	rem	t6, 256
	mov	t7, t5
add	t7, -2147483648
	mov	rax, t6
add	rax, -2147483648
	jge	rax, t7, .LBB144_13
	jmp	.LBB144_12
.LBB144_12:                             //   in Loop: Header=BB144_11 Depth=1
	mov	t1, t3
	sub	t1, t0
	mov	t2, 1
	jmp	.LBB144_18
.LBB144_13:                             //   in Loop: Header=BB144_11 Depth=1
	rem	t6, 256
	rem	t5, 256
	jne	t5, t6, .LBB144_17
	jmp	.LBB144_14
.LBB144_14:                             //   in Loop: Header=BB144_11 Depth=1
	je	t2, t1, .LBB144_16
	jmp	.LBB144_15
.LBB144_15:                             //   in Loop: Header=BB144_11 Depth=1
add	t2, 1
	mov	t3, t4
	jmp	.LBB144_18
.LBB144_16:                             //   in Loop: Header=BB144_11 Depth=1
	add	t4, t1
	mov	t2, 1
	mov	t3, t4
	jmp	.LBB144_18
.LBB144_17:                             //   in Loop: Header=BB144_11 Depth=1
	mov	t3, t4
add	t3, 1
	mov	t2, 1
	mov	t0, t4
	mov	t1, 1
.LBB144_18:                             //   in Loop: Header=BB144_11 Depth=1
	mov	t4, t3
	mov	t3, t2
	add	t3, t4
	mov	t5, t3
add	t5, -2147483648
	jl	t5, r7, .LBB144_11
	jmp	.LBB144_19
.LBB144_19:
	mov	r7, r5
add	r7, 1
	mov	t2, t0
add	r5, -2147483647
add	t0, -2147483647
add	t2, 1
	jl	t0, r5, .LBB144_21
	jmp	.LBB144_20
.LBB144_20:
	mov	r4, t1
.LBB144_21:
	mov	t0, t2
	sub	t0, r7
	mov	r5, r7
add	r5, -2147483648
add	t2, -2147483648
	inline execute store success score r5 vm_regs if score t2 vm_regs > r5 vm_regs
	mul	r5, t0
	add	r5, r7
.LBB144_22:
	mov	r7, 1024
	jmp	.LBB144_25
.LBB144_23:
	jz	r3, .LBB144_27
	jmp	.LBB144_24
.LBB144_24:                             // %.preheader27.preheader
	mov	r6, r3
add	r6, -1
	mov	r7, -1
	mov	t0, r2
	jmp	.LBB144_26
.LBB144_25:                             // =>This Inner Loop Header: Depth=1
	mov	t0, rsp
	mul	t0, 4
	add	t0, r6
	div	t0, 4
add	r6, 4
	mov	[t0], r3
	je	r6, r7, .LBB144_23
	jmp	.LBB144_25
.LBB144_26:                             // %.preheader27
                                        // =>This Inner Loop Header: Depth=1
	mov	t1, t0
	rem	t1, 2
	mul	t1, 255
add	t1, 1
	mov	t2, t0
	rem	t2, 4
	div	t2, 2
	mov	t3, t0
	div	t3, 4
	mov	t3, [t3]
	mul	t2, 65535
add	t2, 1
	mul	t2, t1
	div	t3, t2
	rem	t3, 256
	mul	t3, 4
	mov	t1, rsp
	mul	t1, 4
	add	t1, t3
	div	t1, 4
	mov	[t1], r6
add	r6, -1
add	t0, 1
	jne	r6, r7, .LBB144_26
	jmp	.LBB144_27
.LBB144_27:                             // %.loopexit28
	mov	t0, r2
	mov	r6, r5
add	r6, -2147483648
	mov	t1, -2147483644
	add	t0, r4
	mov	t3, r5
	mov	r7, r2
	jl	r6, t1, .LBB144_33
	jmp	.LBB144_28
.LBB144_28:
	mov	t4, t0
	mov	t5, r2
	call	__mcasm_and_255
	mov	r7, rax
	mov	t2, t0
	add	t2, r2
	sub	t2, r7
	rem	t2, 4
	mov	t1, r5
	mov	r7, r2
	jnz	t2, .LBB144_35
	jmp	.LBB144_29
.LBB144_29:                             // %.preheader.i.preheader
	mov	t2, -2147483645
	mov	r7, r2
	mov	t1, r5
.LBB144_30:                             // %.preheader.i
                                        // =>This Inner Loop Header: Depth=1
	mov	t0, r7
	add	t0, r4
	mov	t3, r7
	div	t3, 4
	mov	t3, [t3]
	mov	t4, t0
	div	t4, 4
	mov	t4, [t4]
	jne	t3, t4, .LBB144_34
	jmp	.LBB144_31
.LBB144_31:                             //   in Loop: Header=BB144_30 Depth=1
	mov	t3, t1
add	t3, -4
	mov	t0, t1
add	t0, 2147483644
add	r7, 4
	mov	t1, t3
	jg	t0, t2, .LBB144_30
	jmp	.LBB144_32
.LBB144_32:                             // %.loopexit8.i.loopexit
	mov	t0, r7
	add	t0, r4
.LBB144_33:                             // %.loopexit8.i
	mov	t1, t3
	jz	t3, .LBB144_38
	jmp	.LBB144_35
.LBB144_34:                             // %.loopexit7.i.preheader.loopexit
.LBB144_35:                             // %.loopexit7.i.preheader
.LBB144_36:                             // %.loopexit7.i
                                        // =>This Inner Loop Header: Depth=1
	mov	t2, r7
	rem	t2, 2
	mul	t2, 255
add	t2, 1
	mov	t3, r7
	rem	t3, 4
	div	t3, 2
	mov	t4, r7
	div	t4, 4
	mov	t4, [t4]
	mul	t3, 65535
add	t3, 1
	mul	t3, t2
	div	t4, t3
	mov	t2, t0
	rem	t2, 2
	mul	t2, 255
add	t2, 1
	mov	t3, t0
	rem	t3, 4
	div	t3, 2
	mul	t3, 65535
	mov	t5, t0
	div	t5, 4
	mov	t5, [t5]
add	t3, 1
	mul	t3, t2
	rem	t4, 256
	div	t5, t3
	rem	t5, 256
	jne	t4, t5, .LBB144_53
	jmp	.LBB144_37
.LBB144_37:                             //   in Loop: Header=BB144_36 Depth=1
add	t1, -1
add	r7, 1
add	t0, 1
	jnz	t1, .LBB144_36
	jmp	.LBB144_38
.LBB144_38:                             // %memcmp.exit.thread
	sub	r1, r3
	mov	r7, r3
	sub	r7, r4
	mov	t0, r3
add	t0, -1
	mov	t1, 1
	sub	t1, r5
	mov	t2, r0
add	t2, -1
	mov	t3, r2
add	t3, -1
	mov	t6, 0
	mov	t4, t0
add	t4, -2147483648
add	r1, -2147483648
	mov	t5, 0
.LBB144_39:                             // =>This Loop Header: Depth=1
                                        //     Child Loop BB144_47 Depth 2
                                        //     Child Loop BB144_49 Depth 2
	mov	rax, r0
	add	rax, t5
	mov	t7, rax
	add	t7, r3
add	t7, -1
	mov	x0, t7
	rem	x0, 2
	mul	x0, 255
add	x0, 1
	mov	x1, t7
	rem	x1, 4
	div	x1, 2
	div	t7, 4
	mov	t7, [t7]
	mul	x1, 65535
add	x1, 1
	mul	x1, x0
	div	t7, x1
	rem	t7, 256
	mul	t7, 4
	mov	x0, rsp
	mul	x0, 4
	add	x0, t7
	div	x0, 4
	mov	x0, [x0]
	jz	x0, .LBB144_44
	jmp	.LBB144_40
.LBB144_40:                             //   in Loop: Header=BB144_39 Depth=1
	mov	x4, 0
	jz	t6, .LBB144_43
	jmp	.LBB144_41
.LBB144_41:                             //   in Loop: Header=BB144_39 Depth=1
	mov	t6, r4
add	t6, -2147483648
	mov	t7, x0
add	t7, -2147483648
	jge	t7, t6, .LBB144_43
	jmp	.LBB144_42
.LBB144_42:                             //   in Loop: Header=BB144_39 Depth=1
	mov	x0, r7
.LBB144_43:                             //   in Loop: Header=BB144_39 Depth=1
	add	t5, x0
	mov	t7, t5
add	t7, -2147483648
	mov	rax, 0
	mov	t6, x4
	jg	t7, r1, .LBB144_65
	jmp	.LBB144_39
.LBB144_44:                             //   in Loop: Header=BB144_39 Depth=1
	mov	x0, r5
	sub	x0, t6
	mov	t7, t6
add	t7, -2147483648
	inline execute store success score x1 vm_regs if score r6 vm_regs > t7 vm_regs
	mul	x1, x0
	add	x1, t6
	mov	x0, x1
add	x0, -2147483648
	jge	x0, t4, .LBB144_46
	jmp	.LBB144_45
.LBB144_45:                             // %.preheader.preheader
                                        //   in Loop: Header=BB144_39 Depth=1
	mov	x0, t1
	add	x0, x1
	mov	x2, t0
	sub	x2, x1
	mov	x3, r2
	add	x3, x1
	add	x1, t5
	add	x1, r0
	jmp	.LBB144_47
.LBB144_46:                             // %.loopexit
                                        //   in Loop: Header=BB144_39 Depth=1
	mov	x0, t6
	sub	x0, r5
	inline execute store success score x1 vm_regs if score t7 vm_regs < r6 vm_regs
	mul	x1, x0
	add	x1, r5
	mov	x0, t2
	add	x0, t5
	mov	x3, r5
	jmp	.LBB144_49
.LBB144_47:                             // %.preheader
                                        //   Parent Loop BB144_39 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	x4, x3
	rem	x4, 2
	mul	x4, 255
add	x4, 1
	mov	x5, x3
	rem	x5, 4
	div	x5, 2
	mov	x6, x3
	div	x6, 4
	mov	x6, [x6]
	mul	x5, 65535
add	x5, 1
	mul	x5, x4
	div	x6, x5
	mov	x4, x1
	rem	x4, 2
	mul	x4, 255
add	x4, 1
	mov	x5, x1
	rem	x5, 4
	div	x5, 2
	mul	x5, 65535
	mov	x7, x1
	div	x7, 4
	mov	x7, [x7]
add	x5, 1
	mul	x5, x4
	rem	x6, 256
	div	x7, x5
	rem	x7, 256
	mov	x4, 0
	jne	x6, x7, .LBB144_43
	jmp	.LBB144_48
.LBB144_48:                             //   in Loop: Header=BB144_47 Depth=2
add	x0, 1
add	x2, -1
add	x3, 1
add	x1, 1
	jz	x2, .LBB144_46
	jmp	.LBB144_47
.LBB144_49:                             //   Parent Loop BB144_39 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	x2, x3
add	x2, -2147483648
	jge	t7, x2, .LBB144_52
	jmp	.LBB144_50
.LBB144_50:                             //   in Loop: Header=BB144_49 Depth=2
	mov	x2, x3
	mov	x4, t3
	add	x4, x3
add	x2, -1
	mov	x5, x4
	rem	x5, 2
	mul	x5, 255
add	x5, 1
	mov	x6, x4
	rem	x6, 4
	div	x6, 2
	div	x4, 4
	mov	x4, [x4]
	mul	x6, 65535
add	x6, 1
	mul	x6, x5
	div	x4, x6
	add	x3, x0
	rem	x4, 256
	mov	x5, x3
	rem	x5, 2
	mul	x5, 255
add	x5, 1
	mov	x6, x3
	rem	x6, 4
	div	x6, 2
	div	x3, 4
	mov	x7, [x3]
	mul	x6, 65535
add	x6, 1
	mul	x6, x5
	div	x7, x6
	rem	x7, 256
	mov	x3, x2
	je	x4, x7, .LBB144_49
	jmp	.LBB144_51
.LBB144_51:                             // %._crit_edge
                                        //   in Loop: Header=BB144_39 Depth=1
add	x2, 1
	mov	x1, x2
.LBB144_52:                             //   in Loop: Header=BB144_39 Depth=1
add	t6, -2147483647
add	x1, -2147483648
	mov	x0, r4
	mov	x4, r7
	jl	x1, t6, .LBB144_65
	jmp	.LBB144_43
.LBB144_53:                             // %memcmp.exit
	mov	r7, r3
	sub	r7, r5
	mov	t0, r5
	sub	t0, r7
	mov	r4, r7
add	r4, -2147483648
	inline execute store success score r4 vm_regs if score r6 vm_regs > r4 vm_regs
	mul	r4, t0
	add	r4, r7
	mov	r7, r3
add	r7, -1
	sub	r1, r3
	mov	t0, r7
	sub	t0, r5
	mov	t1, r2
	add	t1, r5
	mov	t2, r0
	add	t2, r5
	mov	t3, r0
add	t3, -1
add	r2, -1
	mov	t4, 0
add	r7, -2147483648
add	r1, -2147483648
.LBB144_54:                             // =>This Loop Header: Depth=1
                                        //     Child Loop BB144_59 Depth 2
                                        //     Child Loop BB144_62 Depth 2
	mov	rax, r0
	add	rax, t4
	mov	t5, rax
	add	t5, r3
add	t5, -1
	mov	t6, t5
	rem	t6, 2
	mul	t6, 255
add	t6, 1
	mov	t7, t5
	rem	t7, 4
	div	t7, 2
	div	t5, 4
	mov	t5, [t5]
	mul	t7, 65535
add	t7, 1
	mul	t7, t6
	div	t5, t7
	rem	t5, 256
	mul	t5, 4
	mov	t6, rsp
	mul	t6, 4
	add	t6, t5
	div	t6, 4
	mov	t5, [t6]
	jnz	t5, .LBB144_57
	jmp	.LBB144_55
.LBB144_55:                             //   in Loop: Header=BB144_54 Depth=1
	jle	r7, r6, .LBB144_61
	jmp	.LBB144_56
.LBB144_56:                             // %.preheader24.preheader
                                        //   in Loop: Header=BB144_54 Depth=1
	mov	t6, t2
	add	t6, t4
	mov	t5, 0
	jmp	.LBB144_59
.LBB144_57:                             //   in Loop: Header=BB144_54 Depth=1
	add	t4, t5
.LBB144_58:                             //   in Loop: Header=BB144_54 Depth=1
	mov	t5, t4
add	t5, -2147483648
	mov	rax, 0
	jg	t5, r1, .LBB144_65
	jmp	.LBB144_54
.LBB144_59:                             // %.preheader24
                                        //   Parent Loop BB144_54 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	t7, t1
	add	t7, t5
	mov	x0, t7
	rem	x0, 2
	mul	x0, 255
add	x0, 1
	mov	x1, t7
	rem	x1, 4
	div	x1, 2
	div	t7, 4
	mov	t7, [t7]
	mul	x1, 65535
add	x1, 1
	mul	x1, x0
	div	t7, x1
	mov	x0, t6
	add	x0, t5
	rem	t7, 256
	mov	x1, x0
	rem	x1, 2
	mul	x1, 255
add	x1, 1
	mov	x2, x0
	rem	x2, 4
	div	x2, 2
	div	x0, 4
	mov	x0, [x0]
	mul	x2, 65535
add	x2, 1
	mul	x2, x1
	div	x0, x2
	rem	x0, 256
	jne	t7, x0, .LBB144_64
	jmp	.LBB144_60
.LBB144_60:                             //   in Loop: Header=BB144_59 Depth=2
add	t5, 1
	jne	t0, t5, .LBB144_59
	jmp	.LBB144_61
.LBB144_61:                             // %.loopexit25.preheader
                                        //   in Loop: Header=BB144_54 Depth=1
	mov	t6, t3
	add	t6, t4
	mov	t7, r5
.LBB144_62:                             // %.loopexit25
                                        //   Parent Loop BB144_54 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	jz	t7, .LBB144_65
	jmp	.LBB144_63
.LBB144_63:                             //   in Loop: Header=BB144_62 Depth=2
	mov	t5, t7
	mov	x0, r2
	add	x0, t7
add	t5, -1
	mov	x1, x0
	rem	x1, 2
	mul	x1, 255
add	x1, 1
	mov	x2, x0
	rem	x2, 4
	div	x2, 2
	div	x0, 4
	mov	x0, [x0]
	mul	x2, 65535
add	x2, 1
	mul	x2, x1
	div	x0, x2
	add	t7, t6
	rem	x0, 256
	mov	x1, t7
	rem	x1, 2
	mul	x1, 255
add	x1, 1
	mov	x2, t7
	rem	x2, 4
	div	x2, 2
	div	t7, 4
	mov	x3, [t7]
	mul	x2, 65535
add	x2, 1
	mul	x2, x1
	div	x3, x2
	rem	x3, 256
	mov	t7, t5
	mov	t5, r4
	je	x0, x3, .LBB144_62
	jmp	.LBB144_64
.LBB144_64:                             // %.loopexit23
                                        //   in Loop: Header=BB144_54 Depth=1
	add	t4, t5
add	t4, 1
	jmp	.LBB144_58
.LBB144_65:                             // %.loopexit21
	mov	x7, [rsp+256]
	mov	x6, [rsp+257]
	mov	x5, [rsp+258]
	mov	x4, [rsp+259]
	mov	x3, [rsp+260]
	mov	x2, [rsp+261]
	mov	x1, [rsp+262]
	mov	x0, [rsp+263]
add	rsp, 264
	ret
// -- End function
// -- Begin function memmem
memmem:                                 // @memmem
// %bb.0:
sub	rsp, 76
	mov	[rsp+75], x0
	mov	[rsp+74], x1
	mov	[rsp+73], x2
	mov	[rsp+72], x3
	mov	[rsp+71], x4
	mov	[rsp+70], x5
	mov	[rsp+69], x6
	mov	[rsp+68], x7
	mov	[rsp+67], x8
	mov	[rsp+66], x9
	mov	[rsp+65], x10
	mov	[rsp+64], x11
	mov	rax, r0
	jz	r3, .LBB145_78
	jmp	.LBB145_1
.LBB145_1:
	mov	r4, 1
	jne	r3, r4, .LBB145_15
	jmp	.LBB145_2
.LBB145_2:
	mov	r4, r2
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r2
	rem	r5, 4
	div	r5, 2
	div	r2, 4
	mov	r3, [r2]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	r3, r5
	rem	r3, 256
	mov	r4, r0
	rem	r4, 4
	mov	r2, r3
	rem	r2, 256
	jz	r4, .LBB145_7
	jmp	.LBB145_3
.LBB145_3:                              // %.preheader25.preheader
	mov	r4, r0
add	r4, 1
.LBB145_4:                              // %.preheader25
                                        // =>This Inner Loop Header: Depth=1
	mov	rax, 0
	jz	r1, .LBB145_78
	jmp	.LBB145_5
.LBB145_5:                              //   in Loop: Header=BB145_4 Depth=1
	mov	r5, r0
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r0
	rem	r6, 4
	div	r6, 2
	mov	r7, r0
	div	r7, 4
	mov	r7, [r7]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r7, r6
	rem	r7, 256
	mov	rax, r0
	je	r7, r2, .LBB145_78
	jmp	.LBB145_6
.LBB145_6:                              //   in Loop: Header=BB145_4 Depth=1
add	r0, 1
	mov	r5, r4
	rem	r5, 4
add	r4, 1
add	r1, -1
	jnz	r5, .LBB145_4
	jmp	.LBB145_7
.LBB145_7:                              // %.loopexit9.i
	mov	r4, r1
add	r4, -2147483648
	mov	r5, -2147483644
	jl	r4, r5, .LBB145_11
	jmp	.LBB145_8
.LBB145_8:
	mul	r3, 16843009
	mov	r5, -2147483645
	mov	r4, r1
.LBB145_9:                              // =>This Inner Loop Header: Depth=1
	mov	r1, r0
	div	r1, 4
	mov	r1, [r1]
	mov	t4, r1
	mov	t5, r3
	call	__mcasm_and_255
	mov	r6, rax
	add	r1, r3
	add	r6, r6
	sub	r1, r6
	mov	r6, r1
	rem	r6, 256
	mov	r7, r1
	div	r7, 256
	rem	r7, 256
	mov	t0, r1
	div	t0, 65536
	rem	t0, 256
	div	r1, 16777216
	rem	r1, 256
	mul	r1, r6
	mul	r1, r7
	mul	r1, t0
	jz	r1, .LBB145_12
	jmp	.LBB145_10
.LBB145_10:                             //   in Loop: Header=BB145_9 Depth=1
	mov	r1, r4
add	r1, -4
	mov	r6, r4
add	r6, 2147483644
add	r0, 4
	mov	r4, r1
	jg	r6, r5, .LBB145_9
	jmp	.LBB145_11
.LBB145_11:                             // %.loopexit6.i
	mov	rax, 0
	mov	r4, r1
	jz	r1, .LBB145_78
	jmp	.LBB145_12
.LBB145_12:                             // %.loopexit5.i.preheader
.LBB145_13:                             // %.loopexit5.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r3, r0
	rem	r3, 4
	div	r3, 2
	mov	r5, r0
	div	r5, 4
	mov	r5, [r5]
	mul	r3, 65535
add	r3, 1
	mul	r3, r1
	div	r5, r3
	rem	r5, 256
	mov	rax, r0
	je	r5, r2, .LBB145_78
	jmp	.LBB145_14
.LBB145_14:                             //   in Loop: Header=BB145_13 Depth=1
add	r4, -1
add	r0, 1
	mov	rax, 0
	jz	r4, .LBB145_78
	jmp	.LBB145_13
.LBB145_15:
	mov	r4, r3
add	r4, -2147483648
	mov	r5, r1
add	r5, -2147483648
	mov	rax, 0
	jl	r5, r4, .LBB145_78
	jmp	.LBB145_16
.LBB145_16:
	mov	r5, r1
	sub	r5, r3
	mov	x1, r0
	mov	r6, 2
	add	x1, r5
	jne	r3, r6, .LBB145_24
	jmp	.LBB145_17
.LBB145_17:
	mov	r1, r2
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r3, r2
	rem	r3, 4
	div	r3, 2
	mov	r4, r2
	div	r4, 4
	mov	r4, [r4]
	mul	r3, 65535
add	r3, 1
	mul	r3, r1
	div	r4, r3
	rem	r4, 256
add	r2, 1
	mul	r4, 65536
	mov	r3, r2
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r6, r2
	rem	r6, 4
	div	r6, 2
	div	r2, 4
	mov	r1, [r2]
	mul	r6, 65535
add	r6, 1
	mul	r6, r3
	div	r1, r6
	rem	r1, 256
	add	r1, r4
	mov	r2, r0
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r0
	rem	r3, 4
	div	r3, 2
	mov	r4, r0
	div	r4, 4
	mov	r4, [r4]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	div	r4, r3
	rem	r4, 256
	mov	r2, r0
add	r2, 1
	mul	r4, 65536
	mov	r3, r2
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r6, r2
	rem	r6, 4
	div	r6, 2
	div	r2, 4
	mov	r2, [r2]
	mul	r6, 65535
add	r6, 1
	mul	r6, r3
	div	r2, r6
	rem	r2, 256
	mov	r3, 1
	add	r2, r4
	jl	r5, r3, .LBB145_23
	jmp	.LBB145_18
.LBB145_18:
	je	r2, r1, .LBB145_23
	jmp	.LBB145_19
.LBB145_19:                             // %.preheader.preheader
add	r0, 2
add	x1, -2147483648
.LBB145_20:                             // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r3, r0
	mov	r4, r2
	mov	r5, r3
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r3
	rem	r6, 4
	div	r6, 2
	mul	r6, 65535
	mov	r2, r3
	div	r2, 4
	mov	r2, [r2]
add	r6, 1
	mul	r6, r5
	mul	r4, 65536
	div	r2, r6
	rem	r2, 256
	add	r2, r4
add	r3, -2147483648
add	r0, 1
	jg	r3, x1, .LBB145_22
	jmp	.LBB145_21
.LBB145_21:                             // %.preheader
                                        //   in Loop: Header=BB145_20 Depth=1
	jne	r2, r1, .LBB145_20
	jmp	.LBB145_22
.LBB145_22:                             // %.loopexit.loopexit
add	r0, -2
.LBB145_23:                             // %.loopexit
	inline execute store success score rax vm_regs if score r2 vm_regs = r1 vm_regs
	mul	rax, r0
	jmp	.LBB145_78
.LBB145_24:
	mov	r6, -2147483391
	jl	r4, r6, .LBB145_26
	jmp	.LBB145_25
.LBB145_25:
	call	two_way_long_needle
	jmp	.LBB145_78
.LBB145_26:
	mov	r1, rsp
	mul	r1, 4
	mov	r7, r1
	rem	r7, 4
	mov	r6, 256
	jz	r7, .LBB145_31
	jmp	.LBB145_27
.LBB145_27:                             // %.preheader22.preheader
	mov	r6, rsp
	mul	r6, 4
	mov	r1, -1
	sub	r1, r6
	rem	r1, 4
add	r1, 1
	mov	r7, 0
.LBB145_28:                             // =>This Inner Loop Header: Depth=1
	mov	r6, rsp
	mul	r6, 4
	add	r6, r7
	mov	t0, r6
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r6
	rem	t1, 4
	div	r6, 4
	mov	t2, [r6]
	div	t1, 2
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	mov	t0, t2
	div	t0, t1
	rem	t0, 256
	mov	t3, 0
	sub	t3, t0
	mul	t3, t1
	add	t3, t2
add	r7, 1
	mov	[r6], t3
	jne	r1, r7, .LBB145_28
	jmp	.LBB145_29
.LBB145_29:                             // %.loopexit7.i
	mov	r1, rsp
	mul	r1, 4
	add	r1, r7
	mov	r6, 256
	mov	t0, -2147483391
	sub	t0, r7
	mov	t1, -2147483643
	sub	r6, r7
	jl	t0, t1, .LBB145_36
	jmp	.LBB145_30
.LBB145_30:                             // %.loopexit7.i.thread
	mov	r7, r6
add	r7, -2147483648
	mov	t0, -2147483632
	jl	r7, t0, .LBB145_32
	jmp	.LBB145_31
.LBB145_31:                             // %.preheader.i.preheader
	mov	r7, -2147483633
	jmp	.LBB145_34
.LBB145_32:                             // %.preheader239
	mov	r7, -2147483645
	mov	t0, r1
	mov	t1, r6
	jmp	.LBB145_35
.LBB145_33:
	mov	r7, r6
add	r7, 16
	mov	t0, 19
	jg	r7, t0, .LBB145_32
	jmp	.LBB145_36
.LBB145_34:                             // %.preheader.i
                                        // =>This Inner Loop Header: Depth=1
	mov	t0, r6
	mov	t1, r1
add	t1, 4
	mov	t2, r1
	div	t2, 4
	mov	[t2], 0
	mov	t2, r1
add	t2, 8
	div	t1, 4
	mov	[t1], 0
	mov	t1, r1
add	t1, 12
	div	t2, 4
	mov	[t2], 0
add	r1, 16
	div	t1, 4
	mov	[t1], 0
add	t0, 2147483632
add	r6, -16
	jg	t0, r7, .LBB145_34
	jmp	.LBB145_33
.LBB145_35:                             // =>This Inner Loop Header: Depth=1
add	r1, 4
	div	t0, 4
add	r6, -4
	mov	t2, t1
add	t2, 2147483644
	mov	[t0], 0
	mov	t0, r1
	mov	t1, r6
	jg	t2, r7, .LBB145_35
	jmp	.LBB145_36
.LBB145_36:                             // %.loopexit5.i6
	jz	r6, .LBB145_39
	jmp	.LBB145_37
.LBB145_37:                             // %.preheader21.preheader
	mov	r7, r1
.LBB145_38:                             // %.preheader21
                                        // =>This Inner Loop Header: Depth=1
add	r6, -1
add	r7, 1
	mov	t0, r1
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r1
	rem	t1, 4
	div	r1, 4
	mov	t2, [r1]
	div	t1, 2
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	mov	t0, t2
	div	t0, t1
	rem	t0, 256
	mov	t3, 0
	sub	t3, t0
	mul	t3, t1
	add	t3, t2
	mov	[r1], t3
	mov	r1, r7
	jnz	r6, .LBB145_38
	jmp	.LBB145_39
.LBB145_39:                             // %memset.exit.preheader
	mov	x0, r3
add	x0, -1
	mov	r1, r3
add	r1, -2
	mov	r6, 0
.LBB145_40:                             // %memset.exit
                                        // =>This Inner Loop Header: Depth=1
	mov	r7, r2
	add	r7, r6
	mov	t0, r7
add	t0, 1
	mov	t1, t0
	rem	t1, 2
	mul	t1, 255
add	t1, 1
	mov	t2, t0
	rem	t2, 4
	div	t2, 2
	div	t0, 4
	mov	t0, [t0]
	mul	t2, 65535
add	t2, 1
	mul	t2, t1
	div	t0, t2
	rem	t0, 256
	mov	t1, r7
	rem	t1, 2
	mul	t1, 255
add	t1, 1
	mov	t2, r7
	rem	t2, 4
	div	t2, 2
	div	r7, 4
	mov	r7, [r7]
	mul	t2, 65535
add	t2, 1
	mul	t2, t1
	div	r7, t2
	rem	r7, 256
	mul	r7, 8
	sub	t0, r7
	rem	t0, 256
	mov	r7, rsp
	mul	r7, 4
	add	r7, t0
add	r6, 1
	mov	t0, r7
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r7
	rem	t1, 4
	div	t1, 2
	div	r7, 4
	mov	t2, [r7]
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	mov	t0, r6
	rem	t0, 256
	mov	t3, t2
	div	t3, t1
	rem	t3, 256
	sub	t0, t3
	mul	t0, t1
	add	t0, t2
	mov	[r7], t0
	jne	r1, r6, .LBB145_40
	jmp	.LBB145_41
.LBB145_41:
	mov	r1, r2
	add	r1, x0
	mov	r6, r1
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r1
	rem	r7, 4
	div	r7, 2
	mov	t0, r1
	div	t0, 4
	mov	t0, [t0]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	div	t0, r7
add	r1, -1
	rem	t0, 256
	mov	r6, r1
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r1
	rem	r7, 4
	div	r7, 2
	div	r1, 4
	mov	r1, [r1]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	div	r1, r7
	rem	r1, 256
	mul	r1, 8
	sub	t0, r1
	rem	t0, 256
	mov	r1, rsp
	mul	r1, 4
	add	r1, t0
	mov	r6, r1
	div	r6, 4
	mov	r7, [r6]
	mov	t0, r1
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	rem	r1, 4
	div	r1, 2
	mul	r1, 65535
add	r1, 1
	mul	r1, t0
	mov	t0, [r6]
	div	r7, r1
	rem	r7, 256
	mov	x2, x0
	sub	x2, r7
	mov	r7, x0
	rem	r7, 256
	mov	t1, t0
	div	t1, r1
	rem	t1, 256
	sub	r7, t1
	mul	r7, r1
	add	r7, t0
	mov	r1, 17
	mov	[r6], r7
	jl	r3, r1, .LBB145_43
	jmp	.LBB145_42
.LBB145_42:                             // %.preheader19.preheader
	mov	x3, 0
add	x1, -2147483648
	mov	x4, x0
add	x4, -2147483648
	mov	x5, -2147483645
	jmp	.LBB145_59
.LBB145_43:                             // %.preheader14
	mov	rax, 0
	jl	r5, rax, .LBB145_77
	jmp	.LBB145_44
.LBB145_44:                             // %.preheader13.lr.ph
add	x1, -2147483648
	mov	r1, x0
add	r1, -2147483648
	mov	r3, -2147483643
	mov	r5, -2147483645
.LBB145_45:                             // %.preheader13
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB145_52 Depth 2
                                        //     Child Loop BB145_56 Depth 2
	mov	rax, r0
	add	rax, x0
	mov	r0, rax
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r6, rax
	rem	r6, 4
	div	r6, 2
	mov	r7, rax
	div	r7, 4
	mov	r7, [r7]
	mul	r6, 65535
add	r6, 1
	mul	r6, r0
	div	r7, r6
	mov	r0, rax
add	r0, -1
	rem	r7, 256
	mov	r6, r0
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	t0, r0
	rem	t0, 4
	div	t0, 2
	div	r0, 4
	mov	r0, [r0]
	mul	t0, 65535
add	t0, 1
	mul	t0, r6
	div	r0, t0
	rem	r0, 256
	mul	r0, 8
	sub	r7, r0
	rem	r7, 256
	mov	r0, rsp
	mul	r0, 4
	add	r0, r7
	mov	r7, r0
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r0
	rem	t0, 4
	div	t0, 2
	div	r0, 4
	mov	r6, [r0]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	div	r6, t0
	rem	r6, 256
	mov	r0, rax
add	r0, -2147483648
	rem	r6, 256
	jg	r0, x1, .LBB145_47
	jmp	.LBB145_46
.LBB145_46:                             // %.preheader13
                                        //   in Loop: Header=BB145_45 Depth=1
	mov	r0, rax
	jz	r6, .LBB145_45
	jmp	.LBB145_47
.LBB145_47:                             //   in Loop: Header=BB145_45 Depth=1
	sub	rax, r6
add	r6, -2147483648
	jle	r1, r6, .LBB145_49
	jmp	.LBB145_48
.LBB145_48:                             //   in Loop: Header=BB145_45 Depth=1
	mov	r6, rax
add	r6, -2147483648
	mov	r0, rax
	mov	rax, 0
	jg	r6, x1, .LBB145_77
	jmp	.LBB145_45
.LBB145_49:                             //   in Loop: Header=BB145_45 Depth=1
	mov	t0, x0
	mov	r6, rax
	mov	r0, r2
	jl	r4, r3, .LBB145_54
	jmp	.LBB145_50
.LBB145_50:                             //   in Loop: Header=BB145_45 Depth=1
	mov	r0, rax
	mov	t4, r0
	mov	t5, r2
	call	__mcasm_and_255
	mov	r6, rax
	mov	rax, r0
	mov	t0, rax
	add	t0, r2
	sub	t0, r6
	rem	t0, 4
	mov	r7, x0
	mov	r0, r2
	mov	r6, rax
	jnz	t0, .LBB145_55
	jmp	.LBB145_51
.LBB145_51:                             // %.preheader.i8.preheader
                                        //   in Loop: Header=BB145_45 Depth=1
	mov	r0, r2
	mov	r6, rax
	mov	r7, x0
.LBB145_52:                             // %.preheader.i8
                                        //   Parent Loop BB145_45 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	t0, r6
	div	t0, 4
	mov	t0, [t0]
	mov	t1, r0
	div	t1, 4
	mov	t1, [t1]
	jne	t0, t1, .LBB145_55
	jmp	.LBB145_53
.LBB145_53:                             //   in Loop: Header=BB145_52 Depth=2
add	r6, 4
	mov	t0, r7
add	t0, -4
	mov	t1, r7
add	t1, 2147483644
add	r0, 4
	mov	r7, t0
	jg	t1, r5, .LBB145_52
	jmp	.LBB145_54
.LBB145_54:                             // %.loopexit8.i
                                        //   in Loop: Header=BB145_45 Depth=1
	mov	r7, t0
	jz	t0, .LBB145_77
	jmp	.LBB145_55
.LBB145_55:                             // %.loopexit7.i7.preheader
                                        //   in Loop: Header=BB145_45 Depth=1
.LBB145_56:                             // %.loopexit7.i7
                                        //   Parent Loop BB145_45 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	t0, r6
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r6
	rem	t1, 4
	div	t1, 2
	mov	t2, r6
	div	t2, 4
	mov	t2, [t2]
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	div	t2, t1
	mov	t0, r0
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r0
	rem	t1, 4
	div	t1, 2
	mul	t1, 65535
	mov	t3, r0
	div	t3, 4
	mov	t3, [t3]
add	t1, 1
	mul	t1, t0
	rem	t2, 256
	div	t3, t1
	rem	t3, 256
	jne	t2, t3, .LBB145_58
	jmp	.LBB145_57
.LBB145_57:                             //   in Loop: Header=BB145_56 Depth=2
add	r7, -1
add	r6, 1
add	r0, 1
	jz	r7, .LBB145_77
	jmp	.LBB145_56
.LBB145_58:                             // %memcmp.exit
                                        //   in Loop: Header=BB145_45 Depth=1
	add	rax, x2
	jmp	.LBB145_48
.LBB145_59:                             // %.preheader19
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB145_60 Depth 2
                                        //       Child Loop BB145_62 Depth 3
	mov	r4, r0
.LBB145_60:                             //   Parent Loop BB145_59 Depth=1
                                        // =>  This Loop Header: Depth=2
                                        //       Child Loop BB145_62 Depth 3
	mov	r0, r4
	mov	r1, r0
add	r1, -2147483648
	mov	rax, 0
	jg	r1, x1, .LBB145_77
	jmp	.LBB145_61
.LBB145_61:                             // %.preheader16.preheader
                                        //   in Loop: Header=BB145_60 Depth=2
	mov	r1, r0
	add	r1, r3
	mov	x6, 0
.LBB145_62:                             // %.preheader16
                                        //   Parent Loop BB145_59 Depth=1
                                        //     Parent Loop BB145_60 Depth=2
                                        // =>    This Inner Loop Header: Depth=3
	mov	r4, r1
	add	r4, x6
	mov	r5, r4
add	r5, -1
	mov	r6, r5
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r5
	rem	r7, 4
	div	r7, 2
	div	r5, 4
	mov	r5, [r5]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	div	r5, r7
	mov	r6, r4
add	r6, -2
	rem	r5, 256
	mov	r7, r6
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r6
	rem	t0, 4
	div	t0, 2
	div	r6, 4
	mov	r6, [r6]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	div	r6, t0
	rem	r6, 256
	mul	r6, 8
	sub	r5, r6
	rem	r5, 256
	mov	r6, rsp
	mul	r6, 4
	add	r6, r5
	mov	r5, r6
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r7, r6
	rem	r7, 4
	div	r7, 2
	div	r6, 4
	mov	x7, [r6]
	mul	r7, 65535
add	r7, 1
	mul	r7, r5
	div	x7, r7
	rem	x7, 256
	add	x6, x0
add	r4, 2147483647
	rem	x7, 256
	jg	r4, x1, .LBB145_64
	jmp	.LBB145_63
.LBB145_63:                             // %.preheader16
                                        //   in Loop: Header=BB145_62 Depth=3
	jz	x7, .LBB145_62
	jmp	.LBB145_64
.LBB145_64:                             //   in Loop: Header=BB145_60 Depth=2
	mov	r1, r0
	sub	r1, x7
	mov	r4, r1
	mov	r5, x7
add	r5, -2147483648
	add	r4, x6
	jg	x4, r5, .LBB145_60
	jmp	.LBB145_65
.LBB145_65:                             //   in Loop: Header=BB145_59 Depth=1
	mov	r5, x3
	add	r5, r0
	sub	r5, x7
	mov	r4, r2
	add	r4, x3
	add	r5, x6
	mov	t4, r5
	mov	t5, r4
	call	__mcasm_and_255
	mov	r6, rax
	mov	r7, r5
	add	r7, r4
	sub	r7, r6
	rem	r7, 4
	mov	r6, r4
	div	r6, 4
	jnz	r7, .LBB145_67
	jmp	.LBB145_66
.LBB145_66:                             // %.preheader.i10.preheader
                                        //   in Loop: Header=BB145_59 Depth=1
	mov	r7, r5
	div	r7, 4
	mov	r7, [r7]
	mov	t0, [r6]
	je	r7, t0, .LBB145_71
	jmp	.LBB145_67
.LBB145_67:                             // %.loopexit7.i9
                                        //   in Loop: Header=BB145_59 Depth=1
	mov	r7, r5
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r5
	rem	t0, 4
	div	t0, 2
	mov	t1, r5
	div	t1, 4
	mov	t1, [t1]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	div	t1, t0
	rem	t1, 256
	mov	r7, r4
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r4
	rem	t0, 4
	div	t0, 2
	mov	r6, [r6]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	div	r6, t0
	rem	r6, 256
	jne	t1, r6, .LBB145_75
	jmp	.LBB145_68
.LBB145_68:                             // %.loopexit7.i9.1
                                        //   in Loop: Header=BB145_59 Depth=1
	mov	r6, r5
add	r6, 1
	mov	r7, r4
add	r7, 1
	mov	t0, r6
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r6
	rem	t1, 4
	div	t1, 2
	div	r6, 4
	mov	r6, [r6]
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	div	r6, t1
	rem	r6, 256
	mov	t0, r7
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r7
	rem	t1, 4
	div	t1, 2
	div	r7, 4
	mov	r7, [r7]
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	div	r7, t1
	rem	r7, 256
	jne	r6, r7, .LBB145_75
	jmp	.LBB145_69
.LBB145_69:                             // %.loopexit7.i9.2
                                        //   in Loop: Header=BB145_59 Depth=1
	mov	r6, r5
add	r6, 2
	mov	r7, r4
add	r7, 2
	mov	t0, r6
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r6
	rem	t1, 4
	div	t1, 2
	div	r6, 4
	mov	r6, [r6]
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	div	r6, t1
	rem	r6, 256
	mov	t0, r7
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r7
	rem	t1, 4
	div	t1, 2
	div	r7, 4
	mov	r7, [r7]
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	div	r7, t1
	rem	r7, 256
	jne	r6, r7, .LBB145_75
	jmp	.LBB145_70
.LBB145_70:                             // %.loopexit7.i9.3
                                        //   in Loop: Header=BB145_59 Depth=1
add	r5, 3
add	r4, 3
	mov	r6, r5
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r5
	rem	r7, 4
	div	r7, 2
	div	r5, 4
	mov	r5, [r5]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	div	r5, r7
	rem	r5, 256
	mov	r6, r4
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r4
	rem	r7, 4
	div	r7, 2
	div	r4, 4
	mov	r4, [r4]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	div	r4, r7
	rem	r4, 256
	jne	r5, r4, .LBB145_75
	jmp	.LBB145_71
.LBB145_71:                             // %memcmp.exit12.thread
                                        //   in Loop: Header=BB145_59 Depth=1
	mov	x8, r3
	mov	x9, r0
	mov	r0, r1
	add	r0, x6
	mov	x11, r0
	mov	x10, r2
	mov	r1, r2
	mov	r2, x0
	call	memcmp
	jz	rax, .LBB145_76
	jmp	.LBB145_72
.LBB145_72:                             //   in Loop: Header=BB145_59 Depth=1
	mov	r0, x3
add	r0, -2147483648
	jg	r0, x5, .LBB145_74
	jmp	.LBB145_73
.LBB145_73:                             //   in Loop: Header=BB145_59 Depth=1
	mov	x3, x0
.LBB145_74:                             //   in Loop: Header=BB145_59 Depth=1
add	x3, -4
	mov	r0, x9
	mov	r2, x10
	mov	r3, x8
.LBB145_75:                             // %memcmp.exit12
                                        //   in Loop: Header=BB145_59 Depth=1
	add	r0, x2
	sub	r0, x7
	add	r0, x6
	jmp	.LBB145_59
.LBB145_76:                             // %memcmp.exit.thread.loopexit4
	mov	rax, x11
.LBB145_77:                             // %memcmp.exit.thread
.LBB145_78:                             // %memchr.exit
	mov	x11, [rsp+64]
	mov	x10, [rsp+65]
	mov	x9, [rsp+66]
	mov	x8, [rsp+67]
	mov	x7, [rsp+68]
	mov	x6, [rsp+69]
	mov	x5, [rsp+70]
	mov	x4, [rsp+71]
	mov	x3, [rsp+72]
	mov	x2, [rsp+73]
	mov	x1, [rsp+74]
	mov	x0, [rsp+75]
add	rsp, 76
	ret
// -- End function
// -- Begin function memmove
memmove:                                // @memmove
// %bb.0:
	mov	r4, r0
add	r4, -2147483648
	mov	r3, r1
add	r3, -2147483648
	jge	r3, r4, .LBB146_10
	jmp	.LBB146_1
.LBB146_1:
	mov	r3, r1
	add	r3, r2
	mov	r5, r3
add	r5, -2147483648
	jge	r4, r5, .LBB146_10
	jmp	.LBB146_2
.LBB146_2:
	mov	r4, r0
	mov	r5, r2
add	r5, -2147483648
	mov	r6, -2147483644
	add	r4, r2
	jl	r5, r6, .LBB146_7
	jmp	.LBB146_3
.LBB146_3:
	mov	t4, r3
	mov	t5, r4
	call	__mcasm_and_255
	mov	r5, rax
	mov	r6, r3
	add	r6, r4
	sub	r6, r5
	rem	r6, 4
	jnz	r6, .LBB146_8
	jmp	.LBB146_4
.LBB146_4:                              // %.preheader.preheader
	mov	r5, -2147483645
.LBB146_5:                              // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r6, r2
add	r2, -4
	mov	r3, r2
	add	r3, r1
	mov	r4, r3
	div	r4, 4
	mov	r7, [r4]
	mov	r4, r2
	add	r4, r0
	mov	t0, r4
	div	t0, 4
add	r6, 2147483644
	mov	[t0], r7
	jg	r6, r5, .LBB146_5
	jmp	.LBB146_6
.LBB146_6:                              // %.loopexit9.loopexit
.LBB146_7:                              // %.loopexit9
	jz	r2, .LBB146_21
	jmp	.LBB146_8
.LBB146_8:                              // %.preheader56
add	r3, -1
add	r4, -1
.LBB146_9:                              // =>This Inner Loop Header: Depth=1
add	r2, -1
	mov	r1, r3
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r5, r3
	rem	r5, 4
	div	r5, 2
	mov	r6, r3
	div	r6, 4
	mov	r6, [r6]
	mul	r5, 65535
add	r5, 1
	mul	r5, r1
	div	r6, r5
	rem	r6, 256
	mov	r1, r4
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r5, r4
	rem	r5, 4
	div	r5, 2
	mov	r7, r4
	div	r7, 4
	mov	t0, [r7]
	mul	r5, 65535
add	r5, 1
	mul	r5, r1
	rem	r6, 256
	mov	r1, t0
	div	r1, r5
	rem	r1, 256
	sub	r6, r1
	mul	r6, r5
	add	r6, t0
	mov	[r7], r6
add	r3, -1
add	r4, -1
	jz	r2, .LBB146_21
	jmp	.LBB146_9
.LBB146_10:
	mov	r4, r2
add	r4, -2147483648
	mov	r5, -2147483644
	mov	r3, r0
	jl	r4, r5, .LBB146_18
	jmp	.LBB146_11
.LBB146_11:
	mov	t4, r1
	mov	t5, r0
	call	__mcasm_and_255
	mov	r3, rax
	mov	r5, r1
	add	r5, r0
	sub	r5, r3
	rem	r5, 4
	mov	r3, r0
	jnz	r5, .LBB146_19
	jmp	.LBB146_12
.LBB146_12:
	mov	r5, -2147483632
	mov	r3, r0
	jl	r4, r5, .LBB146_15
	jmp	.LBB146_13
.LBB146_13:                             // %.preheader12.preheader
	mov	r4, -2147483633
	mov	r3, r0
	jmp	.LBB146_16
.LBB146_14:
	mov	r4, 4
	jl	r2, r4, .LBB146_18
	jmp	.LBB146_15
.LBB146_15:                             // %.preheader66
	mov	r4, -2147483645
	mov	r7, r1
	mov	r5, r3
	mov	r6, r2
	jmp	.LBB146_17
.LBB146_16:                             // %.preheader12
                                        // =>This Inner Loop Header: Depth=1
	mov	r5, r2
	mov	r6, r1
	mov	r7, r1
	div	r7, 4
	mov	r7, [r7]
add	r6, 4
	mov	t0, r3
add	t0, 4
	mov	t1, r3
	div	t1, 4
	mov	[t1], r7
	mov	r7, r1
	div	r6, 4
	mov	r6, [r6]
add	r7, 8
	mov	t1, r3
add	t1, 8
	div	t0, 4
	mov	[t0], r6
	mov	r6, r1
	div	r7, 4
	mov	r7, [r7]
add	r6, 12
	mov	t0, r3
add	t0, 12
	div	t1, 4
	mov	[t1], r7
	div	r6, 4
	mov	r6, [r6]
add	r1, 16
add	r3, 16
	div	t0, 4
	mov	[t0], r6
add	r5, 2147483632
add	r2, -16
	jg	r5, r4, .LBB146_16
	jmp	.LBB146_14
.LBB146_17:                             // =>This Inner Loop Header: Depth=1
add	r1, 4
	div	r7, 4
	mov	r7, [r7]
add	r3, 4
	div	r5, 4
add	r2, -4
	mov	t0, r6
add	t0, 2147483644
	mov	[r5], r7
	mov	r7, r1
	mov	r5, r3
	mov	r6, r2
	jg	t0, r4, .LBB146_17
	jmp	.LBB146_18
.LBB146_18:                             // %.loopexit11
	jz	r2, .LBB146_21
	jmp	.LBB146_19
.LBB146_19:                             // %.preheader61
	mov	r4, r1
	mov	r5, r3
.LBB146_20:                             // =>This Inner Loop Header: Depth=1
add	r2, -1
add	r4, 1
	mov	r6, r1
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r1
	rem	r7, 4
	div	r7, 2
	div	r1, 4
	mov	r1, [r1]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	div	r1, r7
	rem	r1, 256
add	r5, 1
	mov	r6, r3
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r3
	rem	r7, 4
	div	r7, 2
	div	r3, 4
	mov	t0, [r3]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	rem	r1, 256
	mov	r6, t0
	div	r6, r7
	rem	r6, 256
	sub	r1, r6
	mul	r1, r7
	add	r1, t0
	mov	[r3], r1
	mov	r1, r4
	mov	r3, r5
	jnz	r2, .LBB146_20
	jmp	.LBB146_21
.LBB146_21:                             // %.loopexit
	mov	rax, r0
	ret
// -- End function
// -- Begin function mempcpy
mempcpy:                                // @mempcpy
// %bb.0:
	mov	r3, r2
add	r3, -2147483648
	mov	r4, -2147483644
	jl	r3, r4, .LBB147_8
	jmp	.LBB147_1
.LBB147_1:
	mov	t4, r1
	mov	t5, r0
	call	__mcasm_and_255
	mov	r4, rax
	mov	r5, r1
	add	r5, r0
	sub	r5, r4
	rem	r5, 4
	jnz	r5, .LBB147_9
	jmp	.LBB147_2
.LBB147_2:
	mov	r4, -2147483632
	jl	r3, r4, .LBB147_5
	jmp	.LBB147_3
.LBB147_3:                              // %.preheader.preheader
	mov	r3, -2147483633
	jmp	.LBB147_6
.LBB147_4:
	mov	r3, 4
	jl	r2, r3, .LBB147_8
	jmp	.LBB147_5
.LBB147_5:                              // %.preheader35
	mov	r3, -2147483645
	mov	r6, r1
	mov	r4, r0
	mov	r5, r2
	jmp	.LBB147_7
.LBB147_6:                              // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r4, r2
	mov	r5, r1
	mov	r6, r1
	div	r6, 4
	mov	r6, [r6]
add	r5, 4
	mov	r7, r0
add	r7, 4
	mov	t0, r0
	div	t0, 4
	mov	[t0], r6
	mov	r6, r1
	div	r5, 4
	mov	r5, [r5]
add	r6, 8
	mov	t0, r0
add	t0, 8
	div	r7, 4
	mov	[r7], r5
	mov	r5, r1
	div	r6, 4
	mov	r6, [r6]
add	r5, 12
	mov	r7, r0
add	r7, 12
	div	t0, 4
	mov	[t0], r6
	div	r5, 4
	mov	r5, [r5]
add	r1, 16
add	r0, 16
	div	r7, 4
	mov	[r7], r5
add	r4, 2147483632
add	r2, -16
	jg	r4, r3, .LBB147_6
	jmp	.LBB147_4
.LBB147_7:                              // =>This Inner Loop Header: Depth=1
add	r1, 4
	div	r6, 4
	mov	r6, [r6]
add	r0, 4
	div	r4, 4
add	r2, -4
	mov	r7, r5
add	r7, 2147483644
	mov	[r4], r6
	mov	r6, r1
	mov	r4, r0
	mov	r5, r2
	jg	r7, r3, .LBB147_7
	jmp	.LBB147_8
.LBB147_8:                              // %.loopexit4
	jz	r2, .LBB147_11
	jmp	.LBB147_9
.LBB147_9:                              // %.preheader32
	mov	r4, r0
	mov	r3, r1
.LBB147_10:                             // =>This Inner Loop Header: Depth=1
add	r2, -1
add	r3, 1
	mov	r5, r1
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r1
	rem	r6, 4
	div	r6, 2
	div	r1, 4
	mov	r1, [r1]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r1, r6
	rem	r1, 256
add	r0, 1
	mov	r5, r4
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r4
	rem	r6, 4
	div	r6, 2
	div	r4, 4
	mov	r7, [r4]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	rem	r1, 256
	mov	r5, r7
	div	r5, r6
	rem	r5, 256
	sub	r1, r5
	mul	r1, r6
	add	r1, r7
	mov	[r4], r1
	mov	r1, r3
	mov	r4, r0
	jnz	r2, .LBB147_10
	jmp	.LBB147_11
.LBB147_11:                             // %.loopexit
	mov	rax, r0
	ret
// -- End function
// -- Begin function memrchr
memrchr:                                // @memrchr
// %bb.0:
	mov	r4, r2
	add	r4, r0
	rem	r4, 4
	mov	r3, r2
	sub	r3, r4
	mov	r5, 0
	rem	r1, 256
	mov	r6, r0
	mov	rax, 0
.LBB148_1:                              // =>This Inner Loop Header: Depth=1
	mov	r4, r0
	mov	r7, r2
	add	r7, r6
	rem	r7, 4
	add	r4, r2
	jz	r7, .LBB148_4
	jmp	.LBB148_2
.LBB148_2:                              //   in Loop: Header=BB148_1 Depth=1
	je	r2, r5, .LBB148_16
	jmp	.LBB148_3
.LBB148_3:                              //   in Loop: Header=BB148_1 Depth=1
add	r4, -1
	mov	r7, r4
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r4
	rem	t0, 4
	div	t0, 2
	div	r4, 4
	mov	r4, [r4]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	div	r4, t0
	rem	r4, 256
add	r5, 1
add	r0, -1
add	r6, -1
	je	r4, r1, .LBB148_15
	jmp	.LBB148_1
.LBB148_4:
	mov	r5, r4
	mov	r6, r3
add	r6, -2147483648
	mov	r7, -2147483644
add	r5, -1
	jl	r6, r7, .LBB148_11
	jmp	.LBB148_5
.LBB148_5:
	mov	r6, r1
	mul	r6, 16843009
	mov	r5, 0
	mov	r7, -2147483645
.LBB148_6:                              // =>This Inner Loop Header: Depth=1
	mov	t0, r2
	add	t0, r5
	add	t0, r0
add	t0, -4
	div	t0, 4
	mov	t0, [t0]
	mov	t4, t0
	mov	t5, r6
	call	__mcasm_and_255
	mov	t1, rax
	add	t0, r6
	add	t1, t1
	sub	t0, t1
	mov	t1, t0
	rem	t1, 256
	mov	t2, t0
	div	t2, 256
	rem	t2, 256
	mov	t3, t0
	div	t3, 65536
	rem	t3, 256
	div	t0, 16777216
	rem	t0, 256
	mul	t0, t1
	mul	t0, t2
	mul	t0, t3
	jz	t0, .LBB148_8
	jmp	.LBB148_7
.LBB148_7:                              //   in Loop: Header=BB148_6 Depth=1
add	r5, -4
	mov	t0, r3
	add	t0, r5
	mov	t1, t0
add	t1, -2147483648
	jg	t1, r7, .LBB148_6
	jmp	.LBB148_9
.LBB148_8:                              // %split
	add	r4, r5
	add	r3, r5
	mov	r5, r4
	jmp	.LBB148_10
.LBB148_9:                              // %._crit_edge
	add	r4, r5
	mov	r5, r4
	mov	r3, t0
.LBB148_10:
add	r5, -1
.LBB148_11:
	mov	rax, 0
	jz	r3, .LBB148_16
	jmp	.LBB148_12
.LBB148_12:                             // %.preheader.preheader
.LBB148_13:                             // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r0, r5
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r2, r5
	rem	r2, 4
	div	r2, 2
	mov	r4, r5
	div	r4, 4
	mov	r4, [r4]
	mul	r2, 65535
add	r2, 1
	mul	r2, r0
	div	r4, r2
	rem	r4, 256
	mov	rax, r5
	je	r4, r1, .LBB148_16
	jmp	.LBB148_14
.LBB148_14:                             //   in Loop: Header=BB148_13 Depth=1
add	r3, -1
add	r5, -1
	mov	rax, 0
	jz	r3, .LBB148_16
	jmp	.LBB148_13
.LBB148_15:                             // %..loopexit.loopexit1_crit_edge
	add	r0, r2
	mov	rax, r0
.LBB148_16:                             // %.loopexit
	ret
// -- End function
// -- Begin function memset
memset:                                 // @memset
// %bb.0:
	mov	rax, r0
	mov	r3, rax
	rem	r3, 4
	rem	r1, 256
	jz	r3, .LBB149_4
	jmp	.LBB149_1
.LBB149_1:
	mov	r3, rax
add	r3, 1
	mov	r4, rax
.LBB149_2:                              // =>This Inner Loop Header: Depth=1
	jz	r2, .LBB149_14
	jmp	.LBB149_3
.LBB149_3:                              //   in Loop: Header=BB149_2 Depth=1
add	r2, -1
	mov	r0, r4
add	r0, 1
	mov	r5, r4
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r4
	rem	r6, 4
	div	r4, 4
	mov	r7, [r4]
	div	r6, 2
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	mov	r5, r7
	div	r5, r6
	rem	r5, 256
	mov	t0, r1
	sub	t0, r5
	mul	t0, r6
	add	t0, r7
	mov	[r4], t0
	mov	r5, r3
	rem	r5, 4
add	r3, 1
	mov	r4, r0
	jnz	r5, .LBB149_2
	jmp	.LBB149_4
.LBB149_4:                              // %.loopexit7
	mov	r4, r2
add	r4, -2147483648
	mov	r3, -2147483644
	jl	r4, r3, .LBB149_11
	jmp	.LBB149_5
.LBB149_5:
	mov	r3, r1
	mov	r5, -2147483632
	mul	r3, 16843009
	jl	r4, r5, .LBB149_8
	jmp	.LBB149_6
.LBB149_6:                              // %.preheader.preheader
	mov	r4, -2147483633
	jmp	.LBB149_9
.LBB149_7:
	mov	r4, 4
	jl	r2, r4, .LBB149_11
	jmp	.LBB149_8
.LBB149_8:                              // %.preheader35
	mov	r4, -2147483645
	mov	r5, r0
	mov	r6, r2
	jmp	.LBB149_10
.LBB149_9:                              // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r5, r2
	mov	r6, r0
add	r6, 4
	mov	r7, r0
	div	r7, 4
	mov	[r7], r3
	mov	r7, r0
add	r7, 8
	div	r6, 4
	mov	[r6], r3
	mov	r6, r0
add	r6, 12
	div	r7, 4
	mov	[r7], r3
add	r0, 16
	div	r6, 4
	mov	[r6], r3
add	r5, 2147483632
add	r2, -16
	jg	r5, r4, .LBB149_9
	jmp	.LBB149_7
.LBB149_10:                             // =>This Inner Loop Header: Depth=1
add	r0, 4
	div	r5, 4
add	r2, -4
	mov	r7, r6
add	r7, 2147483644
	mov	[r5], r3
	mov	r5, r0
	mov	r6, r2
	jg	r7, r4, .LBB149_10
	jmp	.LBB149_11
.LBB149_11:                             // %.loopexit5
	jz	r2, .LBB149_14
	jmp	.LBB149_12
.LBB149_12:
	mov	r3, r0
.LBB149_13:                             // =>This Inner Loop Header: Depth=1
add	r2, -1
add	r3, 1
	mov	r4, r0
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r0
	rem	r5, 4
	div	r0, 4
	mov	r6, [r0]
	div	r5, 2
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	mov	r4, r6
	div	r4, r5
	rem	r4, 256
	mov	r7, r1
	sub	r7, r4
	mul	r7, r5
	add	r7, r6
	mov	[r0], r7
	mov	r0, r3
	jnz	r2, .LBB149_13
	jmp	.LBB149_14
.LBB149_14:                             // %.loopexit
	ret
// -- End function
// -- Begin function rawmemchr
rawmemchr:                              // @rawmemchr
// %bb.0:
	mov	r2, r0
	rem	r2, 4
	rem	r1, 256
	jz	r2, .LBB150_4
	jmp	.LBB150_1
.LBB150_1:
	mov	r2, r0
add	r2, 1
.LBB150_2:                              // =>This Inner Loop Header: Depth=1
	mov	r3, r0
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r0
	rem	r4, 4
	div	r4, 2
	mov	r5, r0
	div	r5, 4
	mov	r5, [r5]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	div	r5, r4
	rem	r5, 256
	je	r5, r1, .LBB150_8
	jmp	.LBB150_3
.LBB150_3:                              //   in Loop: Header=BB150_2 Depth=1
add	r0, 1
	mov	r3, r2
	rem	r3, 4
add	r2, 1
	jnz	r3, .LBB150_2
	jmp	.LBB150_4
.LBB150_4:                              // %.loopexit2
	mov	r2, r1
	mul	r2, 16843009
add	r0, -5
.LBB150_5:                              // =>This Inner Loop Header: Depth=1
	mov	r3, r0
add	r3, 5
	div	r3, 4
	mov	r3, [r3]
	mov	t4, r3
	mov	t5, r2
	call	__mcasm_and_255
	mov	r4, rax
	add	r3, r2
	add	r4, r4
	sub	r3, r4
	mov	r4, r3
	rem	r4, 256
	mov	r5, r3
	div	r5, 256
	rem	r5, 256
	mov	r6, r3
	div	r6, 65536
	rem	r6, 256
	div	r3, 16777216
	rem	r3, 256
	mul	r3, r4
	mul	r3, r5
	mul	r3, r6
add	r0, 4
	jnz	r3, .LBB150_5
	jmp	.LBB150_6
.LBB150_6:
.LBB150_7:                              // =>This Inner Loop Header: Depth=1
add	r0, 1
	mov	r2, r0
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r0
	rem	r3, 4
	div	r3, 2
	mov	r4, r0
	div	r4, 4
	mov	r4, [r4]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	div	r4, r3
	rem	r4, 256
	jne	r4, r1, .LBB150_7
	jmp	.LBB150_8
.LBB150_8:                              // %.loopexit
	mov	rax, r0
	ret
// -- End function
// -- Begin function rindex
rindex:                                 // @rindex
// %bb.0:
sub	rsp, 2
	mov	[rsp+1], x0
	mov	[rsp], x1
	mov	x1, r1
	rem	x1, 256
	mov	x0, r0
	jz	x1, .LBB151_3
	jmp	.LBB151_1
.LBB151_1:
	mov	r0, x1
	div	r0, 128
	rem	r0, 2
	mul	r0, 128
	add	r0, r0
	sub	x1, r0
	mov	rax, 0
	mov	r0, x0
.LBB151_2:                              // =>This Inner Loop Header: Depth=1
	mov	x0, rax
	mov	r1, x1
	call	strchr
	mov	r0, rax
add	r0, 1
	jz	rax, .LBB151_11
	jmp	.LBB151_2
.LBB151_3:
	mov	r0, x0
	rem	r0, 4
	jz	r0, .LBB151_7
	jmp	.LBB151_4
.LBB151_4:                              // %.preheader2.i.i.preheader
	mov	r0, x0
add	r0, 1
.LBB151_5:                              // %.preheader2.i.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r1, x0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, x0
	rem	r2, 4
	div	r2, 2
	mov	r3, x0
	div	r3, 4
	mov	r3, [r3]
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	div	r3, r2
	rem	r3, 256
	jz	r3, .LBB151_11
	jmp	.LBB151_6
.LBB151_6:                              //   in Loop: Header=BB151_5 Depth=1
add	x0, 1
	mov	r1, r0
	rem	r1, 4
add	r0, 1
	jnz	r1, .LBB151_5
	jmp	.LBB151_7
.LBB151_7:                              // %.loopexit4.i.i.preheader
add	x0, -5
.LBB151_8:                              // %.loopexit4.i.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r0, x0
add	r0, 5
	div	r0, 4
	mov	r0, [r0]
	mov	r1, r0
	rem	r1, 256
	mov	r2, r0
	div	r2, 256
	rem	r2, 256
	mov	r3, r0
	div	r3, 65536
	rem	r3, 256
	div	r0, 16777216
	rem	r0, 256
	mul	r0, r1
	mul	r0, r2
	mul	r0, r3
add	x0, 4
	jnz	r0, .LBB151_8
	jmp	.LBB151_9
.LBB151_9:                              // %.preheader.i.i.preheader
.LBB151_10:                             // %.preheader.i.i
                                        // =>This Inner Loop Header: Depth=1
add	x0, 1
	mov	r0, x0
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r1, x0
	rem	r1, 4
	div	r1, 2
	mov	r2, x0
	div	r2, 4
	mov	r2, [r2]
	mul	r1, 65535
add	r1, 1
	mul	r1, r0
	div	r2, r1
	rem	r2, 256
	jnz	r2, .LBB151_10
	jmp	.LBB151_11
.LBB151_11:                             // %strrchr.exit
	mov	rax, x0
	mov	x1, [rsp]
	mov	x0, [rsp+1]
add	rsp, 2
	ret
// -- End function
// -- Begin function stpcpy
stpcpy:                                 // @stpcpy
// %bb.0:
	mov	t4, r1
	mov	t5, r0
	call	__mcasm_and_255
	mov	r2, rax
	mov	r3, r1
	add	r3, r0
	sub	r3, r2
	rem	r3, 4
	jnz	r3, .LBB152_4
	jmp	.LBB152_1
.LBB152_1:
	mov	r2, r1
	div	r2, 4
	mov	r2, [r2]
	mov	r3, r2
	rem	r3, 256
	mov	r4, r2
	div	r4, 256
	rem	r4, 256
	mov	r5, r2
	div	r5, 65536
	rem	r5, 256
	mov	r6, r2
	div	r6, 16777216
	rem	r6, 256
	mul	r6, r3
	mul	r6, r4
	mul	r6, r5
	jz	r6, .LBB152_4
	jmp	.LBB152_2
.LBB152_2:                              // %.preheader.preheader
	mov	r3, r0
.LBB152_3:                              // %.preheader
                                        // =>This Inner Loop Header: Depth=1
add	r1, 4
	div	r3, 4
	mov	[r3], r2
	mov	r2, r1
	div	r2, 4
	mov	r2, [r2]
add	r0, 4
	mov	r3, r2
	rem	r3, 256
	mov	r4, r2
	div	r4, 256
	rem	r4, 256
	mov	r5, r2
	div	r5, 65536
	rem	r5, 256
	mov	r6, r2
	div	r6, 16777216
	rem	r6, 256
	mul	r6, r3
	mul	r6, r4
	mul	r6, r5
	mov	r3, r0
	jnz	r6, .LBB152_3
	jmp	.LBB152_4
.LBB152_4:                              // %.loopexit.preheader
add	r0, -1
	mov	r2, r1
.LBB152_5:                              // %.loopexit
                                        // =>This Inner Loop Header: Depth=1
add	r0, 1
add	r2, 1
	mov	r3, r1
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r1
	rem	r4, 4
	div	r4, 2
	div	r1, 4
	mov	r5, [r1]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	div	r5, r4
	rem	r5, 256
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r3, r0
	rem	r3, 4
	div	r3, 2
	mov	r4, r0
	div	r4, 4
	mov	r6, [r4]
	mul	r3, 65535
add	r3, 1
	mul	r3, r1
	mov	r1, r5
	rem	r1, 256
	mov	r7, r6
	div	r7, r3
	rem	r7, 256
	sub	r1, r7
	mul	r1, r3
	add	r1, r6
	mov	[r4], r1
	mov	r1, r2
	jnz	r5, .LBB152_5
	jmp	.LBB152_6
.LBB152_6:
	mov	rax, r0
	ret
// -- End function
// -- Begin function stpncpy
stpncpy:                                // @stpncpy
// %bb.0:
	mov	r3, r2
add	r3, -2147483648
	mov	r4, -2147483644
	jl	r3, r4, .LBB153_5
	jmp	.LBB153_1
.LBB153_1:
	mov	t4, r1
	mov	t5, r0
	call	__mcasm_and_255
	mov	r3, rax
	mov	r4, r1
	add	r4, r0
	sub	r4, r3
	rem	r4, 4
	jnz	r4, .LBB153_5
	jmp	.LBB153_2
.LBB153_2:                              // %.preheader5.preheader
	mov	r3, -2147483645
.LBB153_3:                              // %.preheader5
                                        // =>This Inner Loop Header: Depth=1
	mov	r4, r1
	div	r4, 4
	mov	r4, [r4]
	mov	r5, r4
	rem	r5, 256
	mov	r6, r4
	div	r6, 256
	rem	r6, 256
	mov	r7, r4
	div	r7, 65536
	rem	r7, 256
	mov	t0, r4
	div	t0, 16777216
	rem	t0, 256
	mul	t0, r5
	mul	t0, r6
	mul	t0, r7
	jz	t0, .LBB153_5
	jmp	.LBB153_4
.LBB153_4:                              //   in Loop: Header=BB153_3 Depth=1
	mov	r5, r2
add	r2, -4
add	r1, 4
	mov	r6, r0
add	r6, 4
	div	r0, 4
add	r5, 2147483644
	mov	[r0], r4
	mov	r0, r6
	jg	r5, r3, .LBB153_3
	jmp	.LBB153_5
.LBB153_5:                              // %.loopexit6.preheader
	mov	r3, 0
.LBB153_6:                              // %.loopexit6
                                        // =>This Inner Loop Header: Depth=1
	je	r2, r3, .LBB153_12
	jmp	.LBB153_7
.LBB153_7:                              //   in Loop: Header=BB153_6 Depth=1
	mov	r4, r1
	add	r4, r3
	mov	r5, r4
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r4
	rem	r6, 4
	div	r6, 2
	div	r4, 4
	mov	r4, [r4]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r4, r6
	mov	r5, r0
	add	r5, r3
	rem	r4, 256
	mov	r6, r5
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r5
	rem	r7, 4
	div	r7, 2
	div	r5, 4
	mov	t0, [r5]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	mov	r6, r4
	rem	r6, 256
	mov	t1, t0
	div	t1, r7
	rem	t1, 256
	sub	r6, t1
	mul	r6, r7
	add	r6, t0
	mov	[r5], r6
add	r3, 1
	jnz	r4, .LBB153_6
	jmp	.LBB153_8
.LBB153_8:
	mov	rax, r0
	add	rax, r3
	mov	r1, rax
add	r1, -1
	je	r2, r3, .LBB153_13
	jmp	.LBB153_9
.LBB153_9:                              // %.preheader.preheader
	sub	r2, r3
	mov	r4, 0
.LBB153_10:                             // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r5, r0
	add	r5, r4
	add	r5, r3
	mov	r6, r5
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r5
	rem	r7, 4
	div	r5, 4
	mov	t0, [r5]
	div	r7, 2
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	mov	r6, t0
	div	r6, r7
	rem	r6, 256
	mov	t1, 0
	sub	t1, r6
	mul	t1, r7
	add	t1, t0
add	r4, 1
	mov	[r5], t1
	jne	r2, r4, .LBB153_10
	jmp	.LBB153_11
.LBB153_11:                             // %.loopexit.loopexit
	add	r0, r3
	add	r0, r4
	mov	rax, r0
	jmp	.LBB153_13
.LBB153_12:                             // %.loopexit.loopexit1
	add	r0, r3
	mov	r1, 0
	mov	rax, r0
.LBB153_13:                             // %.loopexit
	inline execute store success score r0 vm_regs if score r1 vm_regs matches 0
	sub	rax, r1
	mul	rax, r0
	add	rax, r1
	ret
// -- End function
// -- Begin function strcat
strcat:                                 // @strcat
// %bb.0:
	mov	r3, r0
	rem	r3, 4
	mov	r2, r0
	jz	r3, .LBB154_4
	jmp	.LBB154_1
.LBB154_1:                              // %.preheader2.preheader
	mov	r3, r0
add	r3, 1
	mov	r2, r0
.LBB154_2:                              // %.preheader2
                                        // =>This Inner Loop Header: Depth=1
	mov	r4, r2
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r2
	rem	r5, 4
	div	r5, 2
	mov	r6, r2
	div	r6, 4
	mov	r6, [r6]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	r6, r5
	rem	r6, 256
	jz	r6, .LBB154_9
	jmp	.LBB154_3
.LBB154_3:                              //   in Loop: Header=BB154_2 Depth=1
add	r2, 1
	mov	r4, r3
	rem	r4, 4
add	r3, 1
	jnz	r4, .LBB154_2
	jmp	.LBB154_4
.LBB154_4:                              // %.loopexit4
	mov	r3, r2
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r2
	rem	r4, 4
	div	r4, 2
	mov	r5, r2
	div	r5, 4
	mov	r5, [r5]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	div	r5, r4
	rem	r5, 256
	jz	r5, .LBB154_9
	jmp	.LBB154_5
.LBB154_5:                              // %.preheader1.preheader
add	r2, -5
.LBB154_6:                              // %.preheader1
                                        // =>This Inner Loop Header: Depth=1
	mov	r3, r2
add	r3, 5
	div	r3, 4
	mov	r3, [r3]
	mov	r4, r3
	rem	r4, 256
	mov	r5, r3
	div	r5, 256
	rem	r5, 256
	mov	r6, r3
	div	r6, 65536
	rem	r6, 256
	div	r3, 16777216
	rem	r3, 256
	mul	r3, r4
	mul	r3, r5
	mul	r3, r6
add	r2, 4
	jnz	r3, .LBB154_6
	jmp	.LBB154_7
.LBB154_7:                              // %.preheader.preheader
.LBB154_8:                              // %.preheader
                                        // =>This Inner Loop Header: Depth=1
add	r2, 1
	mov	r3, r2
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r2
	rem	r4, 4
	div	r4, 2
	mov	r5, r2
	div	r5, 4
	mov	r5, [r5]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	div	r5, r4
	rem	r5, 256
	jnz	r5, .LBB154_8
	jmp	.LBB154_9
.LBB154_9:                              // %.loopexit
	mov	t4, r2
	mov	t5, r1
	call	__mcasm_and_255
	mov	r3, rax
	mov	r4, r2
	add	r4, r1
	sub	r4, r3
	rem	r4, 4
	jnz	r4, .LBB154_13
	jmp	.LBB154_10
.LBB154_10:
	mov	r3, r1
	div	r3, 4
	mov	r3, [r3]
	mov	r4, r3
	rem	r4, 256
	mov	r5, r3
	div	r5, 256
	rem	r5, 256
	mov	r6, r3
	div	r6, 65536
	rem	r6, 256
	mov	r7, r3
	div	r7, 16777216
	rem	r7, 256
	mul	r7, r4
	mul	r7, r5
	mul	r7, r6
	jz	r7, .LBB154_13
	jmp	.LBB154_11
.LBB154_11:                             // %.preheader.i.preheader
	mov	r4, r2
.LBB154_12:                             // %.preheader.i
                                        // =>This Inner Loop Header: Depth=1
add	r1, 4
	div	r4, 4
	mov	[r4], r3
	mov	r3, r1
	div	r3, 4
	mov	r3, [r3]
add	r2, 4
	mov	r4, r3
	rem	r4, 256
	mov	r5, r3
	div	r5, 256
	rem	r5, 256
	mov	r6, r3
	div	r6, 65536
	rem	r6, 256
	mov	r7, r3
	div	r7, 16777216
	rem	r7, 256
	mul	r7, r4
	mul	r7, r5
	mul	r7, r6
	mov	r4, r2
	jnz	r7, .LBB154_12
	jmp	.LBB154_13
.LBB154_13:                             // %.loopexit.i.preheader
	mov	r3, r1
	mov	r4, r2
.LBB154_14:                             // %.loopexit.i
                                        // =>This Inner Loop Header: Depth=1
add	r3, 1
	mov	r5, r1
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r1
	rem	r6, 4
	div	r6, 2
	div	r1, 4
	mov	r7, [r1]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r7, r6
	rem	r7, 256
add	r4, 1
	mov	r1, r2
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r5, r2
	rem	r5, 4
	div	r5, 2
	div	r2, 4
	mov	r6, [r2]
	mul	r5, 65535
add	r5, 1
	mul	r5, r1
	mov	r1, r7
	rem	r1, 256
	mov	t0, r6
	div	t0, r5
	rem	t0, 256
	sub	r1, t0
	mul	r1, r5
	add	r1, r6
	mov	[r2], r1
	mov	r2, r4
	mov	r1, r3
	jnz	r7, .LBB154_14
	jmp	.LBB154_15
.LBB154_15:                             // %strcpy.exit
	mov	rax, r0
	ret
// -- End function
// -- Begin function strchr
strchr:                                 // @strchr
// %bb.0:
	rem	r1, 256
	mov	r2, r0
	rem	r2, 4
	jz	r1, .LBB155_3
	jmp	.LBB155_1
.LBB155_1:
	jz	r2, .LBB155_11
	jmp	.LBB155_2
.LBB155_2:
	mov	r2, r0
add	r2, 1
	jmp	.LBB155_13
.LBB155_3:
	mov	rax, r0
	jz	r2, .LBB155_7
	jmp	.LBB155_4
.LBB155_4:                              // %.preheader2.preheader
	mov	r1, r0
add	r1, 1
	mov	rax, r0
.LBB155_5:                              // %.preheader2
                                        // =>This Inner Loop Header: Depth=1
	mov	r0, rax
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r2, rax
	rem	r2, 4
	div	r2, 2
	mov	r3, rax
	div	r3, 4
	mov	r3, [r3]
	mul	r2, 65535
add	r2, 1
	mul	r2, r0
	div	r3, r2
	rem	r3, 256
	jz	r3, .LBB155_22
	jmp	.LBB155_6
.LBB155_6:                              //   in Loop: Header=BB155_5 Depth=1
add	rax, 1
	mov	r0, r1
	rem	r0, 4
add	r1, 1
	jnz	r0, .LBB155_5
	jmp	.LBB155_7
.LBB155_7:                              // %.loopexit4.preheader
add	rax, -5
.LBB155_8:                              // %.loopexit4
                                        // =>This Inner Loop Header: Depth=1
	mov	r0, rax
add	r0, 5
	div	r0, 4
	mov	r0, [r0]
	mov	r1, r0
	rem	r1, 256
	mov	r2, r0
	div	r2, 256
	rem	r2, 256
	mov	r3, r0
	div	r3, 65536
	rem	r3, 256
	div	r0, 16777216
	rem	r0, 256
	mul	r0, r1
	mul	r0, r2
	mul	r0, r3
add	rax, 4
	jnz	r0, .LBB155_8
	jmp	.LBB155_9
.LBB155_9:                              // %.preheader.preheader
.LBB155_10:                             // %.preheader
                                        // =>This Inner Loop Header: Depth=1
add	rax, 1
	mov	r0, rax
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r1, rax
	rem	r1, 4
	div	r1, 2
	mov	r2, rax
	div	r2, 4
	mov	r2, [r2]
	mul	r1, 65535
add	r1, 1
	mul	r1, r0
	div	r2, r1
	rem	r2, 256
	jz	r2, .LBB155_22
	jmp	.LBB155_10
.LBB155_11:                             // %.loopexit9
	mov	r2, r0
	div	r2, 4
	mov	r2, [r2]
	mov	r3, r2
	rem	r3, 256
	mov	r4, r2
	div	r4, 256
	rem	r4, 256
	mov	r5, r2
	div	r5, 65536
	rem	r5, 256
	mov	r6, r2
	div	r6, 16777216
	rem	r6, 256
	mul	r6, r3
	mul	r6, r4
	mul	r6, r5
	jz	r6, .LBB155_18
	jmp	.LBB155_12
.LBB155_12:                             // %.preheader5.preheader
	mov	r3, r1
	mul	r3, 16843009
	jmp	.LBB155_16
.LBB155_13:                             // =>This Inner Loop Header: Depth=1
	mov	r4, r0
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r0
	rem	r5, 4
	div	r5, 2
	mov	r3, r0
	div	r3, 4
	mov	r3, [r3]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	r3, r5
	rem	r3, 256
	mov	rax, 0
	jz	r3, .LBB155_22
	jmp	.LBB155_14
.LBB155_14:                             //   in Loop: Header=BB155_13 Depth=1
	rem	r3, 256
	mov	rax, r0
	je	r3, r1, .LBB155_22
	jmp	.LBB155_15
.LBB155_15:                             //   in Loop: Header=BB155_13 Depth=1
add	r0, 1
	mov	r3, r2
	rem	r3, 4
add	r2, 1
	jz	r3, .LBB155_11
	jmp	.LBB155_13
.LBB155_16:                             // %.preheader5
                                        // =>This Inner Loop Header: Depth=1
	mov	t4, r2
	mov	t5, r3
	call	__mcasm_and_255
	mov	r4, rax
	add	r2, r3
	add	r4, r4
	sub	r2, r4
	mov	r4, r2
	rem	r4, 256
	mov	r5, r2
	div	r5, 256
	rem	r5, 256
	mov	r6, r2
	div	r6, 65536
	rem	r6, 256
	div	r2, 16777216
	rem	r2, 256
	mul	r2, r4
	mul	r2, r5
	mul	r2, r6
	jz	r2, .LBB155_18
	jmp	.LBB155_17
.LBB155_17:                             //   in Loop: Header=BB155_16 Depth=1
add	r0, 4
	mov	r2, r0
	div	r2, 4
	mov	r2, [r2]
	mov	r4, r2
	rem	r4, 256
	mov	r5, r2
	div	r5, 256
	rem	r5, 256
	mov	r6, r2
	div	r6, 65536
	rem	r6, 256
	mov	r7, r2
	div	r7, 16777216
	rem	r7, 256
	mul	r7, r4
	mul	r7, r5
	mul	r7, r6
	jnz	r7, .LBB155_16
	jmp	.LBB155_18
.LBB155_18:                             // %.loopexit6
add	r0, -1
.LBB155_19:                             // =>This Inner Loop Header: Depth=1
add	r0, 1
	mov	r2, r0
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r0
	rem	r3, 4
	div	r3, 2
	mov	r4, r0
	div	r4, 4
	mov	r4, [r4]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	div	r4, r3
	rem	r4, 256
	mov	r2, r4
	rem	r2, 256
	jz	r4, .LBB155_21
	jmp	.LBB155_20
.LBB155_20:                             //   in Loop: Header=BB155_19 Depth=1
	jne	r2, r1, .LBB155_19
	jmp	.LBB155_21
.LBB155_21:
	inline execute store success score rax vm_regs if score r2 vm_regs = r1 vm_regs
	mul	rax, r0
.LBB155_22:                             // %.loopexit
	ret
// -- End function
// -- Begin function strchrnul
strchrnul:                              // @strchrnul
// %bb.0:
sub	rsp, 1
	mov	[rsp], x0
	mov	x0, r0
	call	strchr
	jnz	rax, .LBB156_11
	jmp	.LBB156_1
.LBB156_1:
	mov	r0, x0
	rem	r0, 4
	jz	r0, .LBB156_6
	jmp	.LBB156_2
.LBB156_2:
	mov	r1, x0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	div	r0, 2
	mov	r2, x0
	div	r2, 4
	mov	r2, [r2]
	mul	r0, 65535
add	r0, 1
	mul	r0, r1
	div	r2, r0
	rem	r2, 256
	mov	rax, x0
	jz	r2, .LBB156_10
	jmp	.LBB156_3
.LBB156_3:                              // %.preheader1.i.preheader
	mov	r0, x0
add	r0, 1
	mov	rax, x0
	mov	x0, r0
	jmp	.LBB156_5
.LBB156_4:                              //   in Loop: Header=BB156_5 Depth=1
	mov	r0, x0
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r1, x0
	rem	r1, 4
	div	r1, 2
	mov	r2, x0
	div	r2, 4
	mov	r2, [r2]
	mul	r1, 65535
add	r1, 1
	mul	r1, r0
	div	r2, r1
	rem	r2, 256
add	x0, 1
	jz	r2, .LBB156_10
	jmp	.LBB156_5
.LBB156_5:                              // %.preheader1.i
                                        // =>This Inner Loop Header: Depth=1
add	rax, 1
	mov	r0, rax
	rem	r0, 4
	jnz	r0, .LBB156_4
	jmp	.LBB156_6
.LBB156_6:                              // %.loopexit.i.preheader
	mov	r0, x0
add	r0, -1
.LBB156_7:                              // %.loopexit.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r1, x0
	div	r1, 4
	mov	r1, [r1]
	mov	rax, r0
	mov	r2, r1
	rem	r2, 256
	mov	r3, r1
	div	r3, 256
	rem	r3, 256
	mov	r4, r1
	div	r4, 65536
	rem	r4, 256
	div	r1, 16777216
	rem	r1, 256
	mul	r1, r2
	mul	r1, r3
	mul	r1, r4
add	x0, 4
add	r0, 4
	jnz	r1, .LBB156_7
	jmp	.LBB156_8
.LBB156_8:                              // %.preheader.i.preheader
	mov	r0, -4
.LBB156_9:                              // %.preheader.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r1, x0
	add	r1, r0
	mov	r2, r1
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r1
	rem	r3, 4
	div	r3, 2
	div	r1, 4
	mov	r1, [r1]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	div	r1, r3
	rem	r1, 256
add	rax, 1
add	r0, 1
	jnz	r1, .LBB156_9
	jmp	.LBB156_10
.LBB156_10:                             // %strlen.exit
.LBB156_11:
	mov	x0, [rsp]
add	rsp, 1
	ret
// -- End function
// -- Begin function strcmp
strcmp:                                 // @strcmp
// %bb.0:
	mov	t4, r1
	mov	t5, r0
	call	__mcasm_and_255
	mov	r2, rax
	mov	r3, r1
	add	r3, r0
	sub	r3, r2
	rem	r3, 4
	jz	r3, .LBB157_2
	jmp	.LBB157_1
.LBB157_1:
	mov	r3, r0
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r0
	rem	r4, 4
	div	r4, 2
	mov	r2, r0
	div	r2, 4
	mov	r2, [r2]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	div	r2, r4
	rem	r2, 256
	jmp	.LBB157_7
.LBB157_2:
	mov	r2, r0
	div	r2, 4
	mov	r2, [r2]
	mov	r3, r1
	div	r3, 4
	mov	r3, [r3]
	jne	r2, r3, .LBB157_7
	jmp	.LBB157_3
.LBB157_3:                              // %.preheader5.preheader
	mov	rax, 0
.LBB157_4:                              // %.preheader5
                                        // =>This Inner Loop Header: Depth=1
	mov	r3, r2
	rem	r3, 256
	mov	r4, r2
	div	r4, 256
	rem	r4, 256
	mov	r5, r2
	div	r5, 65536
	rem	r5, 256
	div	r2, 16777216
	rem	r2, 256
	mul	r2, r3
	mul	r2, r4
	mul	r2, r5
	jz	r2, .LBB157_13
	jmp	.LBB157_5
.LBB157_5:                              //   in Loop: Header=BB157_4 Depth=1
add	r0, 4
add	r1, 4
	mov	r2, r0
	div	r2, 4
	mov	r2, [r2]
	mov	r3, r1
	div	r3, 4
	mov	r3, [r3]
	je	r2, r3, .LBB157_4
	jmp	.LBB157_6
.LBB157_6:
.LBB157_7:
	mov	r3, r2
	rem	r3, 256
	mov	rax, 0
	jz	r3, .LBB157_12
	jmp	.LBB157_8
.LBB157_8:                              // %.preheader.preheader
add	r0, 1
.LBB157_9:                              // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r3, r1
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r1
	rem	r4, 4
	div	r4, 2
	mov	r5, r1
	div	r5, 4
	mov	r5, [r5]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	div	r5, r4
	rem	r5, 256
	mov	r3, r2
	rem	r3, 256
	mov	rax, r2
	jne	r3, r5, .LBB157_11
	jmp	.LBB157_10
.LBB157_10:                             //   in Loop: Header=BB157_9 Depth=1
	mov	r3, r0
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r0
	rem	r4, 4
	div	r4, 2
	mul	r4, 65535
	mov	r2, r0
	div	r2, 4
	mov	r2, [r2]
add	r4, 1
	mul	r4, r3
add	r1, 1
	div	r2, r4
	rem	r2, 256
add	r0, 1
	mov	rax, 0
	jnz	r2, .LBB157_9
	jmp	.LBB157_11
.LBB157_11:
	rem	rax, 256
.LBB157_12:
	mov	r0, r1
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r2, r1
	rem	r2, 4
	div	r2, 2
	div	r1, 4
	mov	r1, [r1]
	mul	r2, 65535
add	r2, 1
	mul	r2, r0
	div	r1, r2
	rem	r1, 256
	sub	rax, r1
.LBB157_13:                             // %.loopexit
	ret
// -- End function
// -- Begin function strcpy
strcpy:                                 // @strcpy
// %bb.0:
	mov	t4, r1
	mov	t5, r0
	call	__mcasm_and_255
	mov	r2, rax
	mov	r3, r1
	add	r3, r0
	sub	r3, r2
	rem	r3, 4
	mov	r2, r0
	jnz	r3, .LBB158_4
	jmp	.LBB158_1
.LBB158_1:
	mov	r2, r1
	div	r2, 4
	mov	r3, [r2]
	mov	r2, r3
	rem	r2, 256
	mov	r4, r3
	div	r4, 256
	rem	r4, 256
	mov	r5, r3
	div	r5, 65536
	rem	r5, 256
	mov	r6, r3
	div	r6, 16777216
	rem	r6, 256
	mul	r6, r2
	mul	r6, r4
	mul	r6, r5
	mov	r2, r0
	jz	r6, .LBB158_4
	jmp	.LBB158_2
.LBB158_2:                              // %.preheader.preheader
	mov	r4, r0
	mov	r2, r4
.LBB158_3:                              // %.preheader
                                        // =>This Inner Loop Header: Depth=1
add	r1, 4
	div	r4, 4
	mov	[r4], r3
	mov	r3, r1
	div	r3, 4
	mov	r3, [r3]
add	r2, 4
	mov	r4, r3
	rem	r4, 256
	mov	r5, r3
	div	r5, 256
	rem	r5, 256
	mov	r6, r3
	div	r6, 65536
	rem	r6, 256
	mov	r7, r3
	div	r7, 16777216
	rem	r7, 256
	mul	r7, r4
	mul	r7, r5
	mul	r7, r6
	mov	r4, r2
	jnz	r7, .LBB158_3
	jmp	.LBB158_4
.LBB158_4:                              // %.loopexit.preheader
	mov	r3, r1
	mov	r4, r2
.LBB158_5:                              // %.loopexit
                                        // =>This Inner Loop Header: Depth=1
add	r3, 1
	mov	r5, r1
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r1
	rem	r6, 4
	div	r6, 2
	div	r1, 4
	mov	r7, [r1]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r7, r6
	rem	r7, 256
add	r4, 1
	mov	r1, r2
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r5, r2
	rem	r5, 4
	div	r5, 2
	div	r2, 4
	mov	r6, [r2]
	mul	r5, 65535
add	r5, 1
	mul	r5, r1
	mov	r1, r7
	rem	r1, 256
	mov	t0, r6
	div	t0, r5
	rem	t0, 256
	sub	r1, t0
	mul	r1, r5
	add	r1, r6
	mov	[r2], r1
	mov	r2, r4
	mov	r1, r3
	jnz	r7, .LBB158_5
	jmp	.LBB158_6
.LBB158_6:
	mov	rax, r0
	ret
// -- End function
// -- Begin function strcspn
strcspn:                                // @strcspn
// %bb.0:
	mov	r3, r0
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r0
	rem	r4, 4
	div	r4, 2
	mov	r2, r0
	div	r2, 4
	mov	r2, [r2]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	div	r2, r4
	rem	r2, 256
	mov	rax, r0
	jz	r2, .LBB159_9
	jmp	.LBB159_1
.LBB159_1:
	mov	r4, r1
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r1
	rem	r5, 4
	div	r5, 2
	mov	r3, r1
	div	r3, 4
	mov	r3, [r3]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	r3, r5
	rem	r3, 256
	jz	r3, .LBB159_3
	jmp	.LBB159_2
.LBB159_2:                              // %.preheader4.preheader
add	r1, 1
	mov	rax, r0
	jmp	.LBB159_5
.LBB159_3:                              // %.preheader.preheader
	mov	rax, r0
.LBB159_4:                              // %.preheader
                                        // =>This Inner Loop Header: Depth=1
add	rax, 1
	mov	r1, rax
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, rax
	rem	r2, 4
	div	r2, 2
	mov	r3, rax
	div	r3, 4
	mov	r3, [r3]
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	div	r3, r2
	rem	r3, 256
	jz	r3, .LBB159_9
	jmp	.LBB159_4
.LBB159_5:                              // %.preheader4
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB159_7 Depth 2
	rem	r2, 256
	mov	r4, r1
	mov	r5, r3
	jmp	.LBB159_7
.LBB159_6:                              //   in Loop: Header=BB159_7 Depth=2
	mov	r6, r4
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r4
	rem	r7, 4
	div	r7, 2
	mov	r5, r4
	div	r5, 4
	mov	r5, [r5]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	div	r5, r7
	rem	r5, 256
add	r4, 1
	jz	r5, .LBB159_8
	jmp	.LBB159_7
.LBB159_7:                              //   Parent Loop BB159_5 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	rem	r5, 256
	je	r2, r5, .LBB159_9
	jmp	.LBB159_6
.LBB159_8:                              //   in Loop: Header=BB159_5 Depth=1
add	rax, 1
	mov	r4, rax
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, rax
	rem	r5, 4
	div	r5, 2
	mov	r2, rax
	div	r2, 4
	mov	r2, [r2]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	r2, r5
	rem	r2, 256
	jnz	r2, .LBB159_5
	jmp	.LBB159_9
.LBB159_9:                              // %.loopexit
	sub	rax, r0
	ret
// -- End function
// -- Begin function strdup
strdup:                                 // @strdup
// %bb.0:
sub	rsp, 2
	mov	[rsp+1], x0
	mov	[rsp], x1
	mov	x1, r0
	mov	r1, x1
	rem	r1, 4
	jz	r1, .LBB160_5
	jmp	.LBB160_1
.LBB160_1:
	mov	r0, x1
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	div	r1, 2
	mov	r2, x1
	div	r2, 4
	mov	r2, [r2]
	mul	r1, 65535
add	r1, 1
	mul	r1, r0
	div	r2, r1
	rem	r2, 256
	mov	x0, x1
	jz	r2, .LBB160_9
	jmp	.LBB160_2
.LBB160_2:                              // %.preheader1.i.preheader
	mov	r0, x1
add	r0, 1
	mov	x0, x1
	jmp	.LBB160_4
.LBB160_3:                              //   in Loop: Header=BB160_4 Depth=1
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, r0
	rem	r2, 4
	div	r2, 2
	mov	r3, r0
	div	r3, 4
	mov	r3, [r3]
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	div	r3, r2
	rem	r3, 256
add	r0, 1
	jz	r3, .LBB160_9
	jmp	.LBB160_4
.LBB160_4:                              // %.preheader1.i
                                        // =>This Inner Loop Header: Depth=1
add	x0, 1
	mov	r1, x0
	rem	r1, 4
	jnz	r1, .LBB160_3
	jmp	.LBB160_5
.LBB160_5:                              // %.loopexit.i.preheader
	mov	r1, r0
add	r1, -1
.LBB160_6:                              // %.loopexit.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r2, r0
	div	r2, 4
	mov	r2, [r2]
	mov	x0, r1
	mov	r3, r2
	rem	r3, 256
	mov	r4, r2
	div	r4, 256
	rem	r4, 256
	mov	r5, r2
	div	r5, 65536
	rem	r5, 256
	div	r2, 16777216
	rem	r2, 256
	mul	r2, r3
	mul	r2, r4
	mul	r2, r5
add	r0, 4
add	r1, 4
	jnz	r2, .LBB160_6
	jmp	.LBB160_7
.LBB160_7:                              // %.preheader.i.preheader
	mov	r1, -4
.LBB160_8:                              // %.preheader.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r2, r0
	add	r2, r1
	mov	r3, r2
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r2
	rem	r4, 4
	div	r4, 2
	div	r2, 4
	mov	r2, [r2]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	div	r2, r4
	rem	r2, 256
add	x0, 1
add	r1, 1
	jnz	r2, .LBB160_8
	jmp	.LBB160_9
.LBB160_9:                              // %strlen.exit
	sub	x0, x1
add	x0, 1
	mov	r0, x0
	call	malloc
	jz	rax, .LBB160_26
	jmp	.LBB160_10
.LBB160_10:
	mov	r0, x0
add	r0, -2147483648
	mov	r1, -2147483632
	mov	r2, rax
	jl	r0, r1, .LBB160_23
	jmp	.LBB160_11
.LBB160_11:
	mov	r2, rax
	rem	r2, 4
	mov	r1, 8
	sub	r1, r2
	mov	r0, 0
	mov	r4, x1
.LBB160_12:                             // =>This Inner Loop Header: Depth=1
	mov	r3, rax
	mov	r5, x1
	add	r5, r0
	add	r3, r0
	mov	r6, r5
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r5
	rem	r7, 4
	div	r7, 2
	div	r5, 4
	mov	r5, [r5]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	div	r5, r7
	rem	r5, 256
	mov	r6, r3
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r3
	rem	r7, 4
	div	r7, 2
	div	r3, 4
	mov	t0, [r3]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	rem	r5, 256
	mov	r6, t0
	div	r6, r7
	rem	r6, 256
	sub	r5, r6
	mul	r5, r7
	add	r5, t0
	mov	[r3], r5
add	r0, 1
add	r4, 1
	jne	r1, r0, .LBB160_12
	jmp	.LBB160_13
.LBB160_13:
	mov	r1, x1
	add	r1, r0
	add	x0, r2
	mov	r2, r1
	rem	r2, 4
add	x0, -8
	jnz	r2, .LBB160_20
	jmp	.LBB160_14
.LBB160_14:
	mov	r3, rax
	mov	r2, x0
add	r2, -2147483648
	mov	r4, -2147483632
	add	r3, r0
	jl	r2, r4, .LBB160_16
	jmp	.LBB160_15
.LBB160_15:                             // %.preheader.i2.preheader
	mov	r3, rax
	add	r3, r0
	add	x1, r0
	mov	r0, 0
	mov	r1, -2147483633
	jmp	.LBB160_18
.LBB160_16:                             // %.preheader77
	mov	r0, -2147483645
	mov	r4, x0
	mov	x1, r1
	mov	r2, r3
	jmp	.LBB160_19
.LBB160_17:
	add	r3, r0
	add	x1, r0
	mov	r0, 3
	mov	r1, x1
	mov	r2, r3
	jg	x0, r0, .LBB160_16
	jmp	.LBB160_23
.LBB160_18:                             // %.preheader.i2
                                        // =>This Inner Loop Header: Depth=1
	mov	r2, x1
	add	r2, r0
	mov	r4, r3
	mov	r5, r2
	div	r5, 4
	mov	r5, [r5]
	add	r4, r0
	mov	r6, r4
	div	r6, 4
	mov	[r6], r5
	mov	r5, r2
add	r5, 4
	div	r5, 4
	mov	r5, [r5]
	mov	r6, r4
add	r6, 4
	div	r6, 4
	mov	[r6], r5
	mov	r5, r2
add	r5, 8
	div	r5, 4
	mov	r5, [r5]
	mov	r6, r4
add	r6, 8
	div	r6, 4
	mov	[r6], r5
add	r2, 12
	div	r2, 4
	mov	r2, [r2]
	mov	r5, x0
add	r4, 12
	div	r4, 4
	mov	[r4], r2
add	x0, -16
add	r5, 2147483632
add	r0, 16
	jg	r5, r1, .LBB160_18
	jmp	.LBB160_17
.LBB160_19:                             // =>This Inner Loop Header: Depth=1
add	x1, 4
	div	r1, 4
	mov	r1, [r1]
add	r2, 4
	div	r3, 4
add	x0, -4
	mov	r5, r4
add	r5, 2147483644
	mov	[r3], r1
	mov	r4, x0
	mov	r3, r2
	mov	r1, x1
	jg	r5, r0, .LBB160_19
	jmp	.LBB160_23
.LBB160_20:
	mov	r3, 8
	sub	r3, r2
	rem	r4, 4
	sub	x1, r4
	mul	r2, 8
	mov	r4, x1
	add	r4, r0
	div	r4, 4
	mov	r6, [r4]
	mov	r5, x1
add	r5, 4
	mov	r4, 0
	mov	r7, r2
	div	r7, 4
	rem	r7, 2
	mul	r7, 15
add	r7, 1
	mov	t0, r2
	div	t0, 2
	rem	t0, 2
	mul	t0, 3
add	t0, 1
	mul	t0, r7
	mov	t1, r2
	div	t1, 8
	rem	t1, 2
	mul	t1, 255
add	t1, 1
	mul	t1, t0
	mov	r7, r2
	div	r7, 16
	rem	r7, 2
	mul	r7, 65535
add	r7, 1
	mul	r7, t1
	mov	t0, -2147483648
	div	t0, r7
	rem	r2, 2
add	r2, 1
	div	t0, r2
add	r3, -2147483648
.LBB160_21:                             // =>This Inner Loop Header: Depth=1
	mov	t1, x0
	mov	t2, rax
	mov	t3, r0
	add	t3, r4
	add	t3, r5
	div	t3, 4
	mov	t3, [t3]
	add	t2, r4
	add	t2, r0
	mov	t4, r6
	div	t4, 1073741824
	div	t4, 2
	mov	t5, t3
	sub	t5, t4
	mul	t5, t0
	mul	t5, 2
	div	r6, r7
	div	r6, r2
	sub	r6, t5
	div	t2, 4
	mov	[t2], r6
add	x0, -4
add	t1, 2147483644
add	r4, 4
	mov	r6, t3
	jge	t1, r3, .LBB160_21
	jmp	.LBB160_22
.LBB160_22:
	mov	r2, r1
	div	r2, 4
	mul	r2, 4
	sub	r1, r2
	add	r1, r4
	add	r1, x1
	add	r1, r0
	mov	r2, rax
	add	r2, r0
	add	r2, r4
	mov	x1, r1
	jmp	.LBB160_24
.LBB160_23:                             // %.loopexit8.i
	jz	x0, .LBB160_26
	jmp	.LBB160_24
.LBB160_24:                             // %.preheader
	mov	r0, x1
	mov	r1, r2
.LBB160_25:                             // =>This Inner Loop Header: Depth=1
add	x0, -1
add	r0, 1
	mov	r3, x1
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, x1
	rem	r4, 4
	div	r4, 2
	div	x1, 4
	mov	r5, [x1]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	div	r5, r4
	rem	r5, 256
add	r1, 1
	mov	r3, r2
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r2
	rem	r4, 4
	div	r4, 2
	div	r2, 4
	mov	r6, [r2]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	rem	r5, 256
	mov	r3, r6
	div	r3, r4
	rem	r3, 256
	sub	r5, r3
	mul	r5, r4
	add	r5, r6
	mov	[r2], r5
	mov	r2, r1
	mov	x1, r0
	jnz	x0, .LBB160_25
	jmp	.LBB160_26
.LBB160_26:                             // %memcpy.exit
	mov	x1, [rsp]
	mov	x0, [rsp+1]
add	rsp, 2
	ret
// -- End function
// -- Begin function strlen
strlen:                                 // @strlen
// %bb.0:
	mov	r2, r0
	rem	r2, 4
	mov	r1, r0
	jz	r2, .LBB161_5
	jmp	.LBB161_1
.LBB161_1:
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	div	r2, 2
	mov	r3, r0
	div	r3, 4
	mov	r3, [r3]
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	div	r3, r2
	rem	r3, 256
	mov	rax, r0
	jz	r3, .LBB161_9
	jmp	.LBB161_2
.LBB161_2:                              // %.preheader1.preheader
	mov	r1, r0
add	r1, 1
	mov	rax, r0
	jmp	.LBB161_4
.LBB161_3:                              //   in Loop: Header=BB161_4 Depth=1
	mov	r2, r1
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r1
	rem	r3, 4
	div	r3, 2
	mov	r4, r1
	div	r4, 4
	mov	r4, [r4]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	div	r4, r3
	rem	r4, 256
add	r1, 1
	jz	r4, .LBB161_9
	jmp	.LBB161_4
.LBB161_4:                              // %.preheader1
                                        // =>This Inner Loop Header: Depth=1
add	rax, 1
	mov	r2, rax
	rem	r2, 4
	jnz	r2, .LBB161_3
	jmp	.LBB161_5
.LBB161_5:                              // %.loopexit.preheader
	mov	r2, r1
add	r2, -1
.LBB161_6:                              // %.loopexit
                                        // =>This Inner Loop Header: Depth=1
	mov	r3, r1
	div	r3, 4
	mov	r3, [r3]
	mov	rax, r2
	mov	r4, r3
	rem	r4, 256
	mov	r5, r3
	div	r5, 256
	rem	r5, 256
	mov	r6, r3
	div	r6, 65536
	rem	r6, 256
	div	r3, 16777216
	rem	r3, 256
	mul	r3, r4
	mul	r3, r5
	mul	r3, r6
add	r1, 4
add	r2, 4
	jnz	r3, .LBB161_6
	jmp	.LBB161_7
.LBB161_7:                              // %.preheader.preheader
	mov	r2, -4
.LBB161_8:                              // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r3, r1
	add	r3, r2
	mov	r4, r3
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r3
	rem	r5, 4
	div	r5, 2
	div	r3, 4
	mov	r3, [r3]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	r3, r5
	rem	r3, 256
add	rax, 1
add	r2, 1
	jnz	r3, .LBB161_8
	jmp	.LBB161_9
.LBB161_9:                              // %.loopexit2
	sub	rax, r0
	ret
// -- End function
// -- Begin function strncat
strncat:                                // @strncat
// %bb.0:
	mov	rax, r0
	mov	r3, rax
	rem	r3, 4
	jz	r3, .LBB162_4
	jmp	.LBB162_1
.LBB162_1:                              // %.preheader5.preheader
	mov	r3, rax
add	r3, 1
	mov	r0, rax
.LBB162_2:                              // %.preheader5
                                        // =>This Inner Loop Header: Depth=1
	mov	r4, r0
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r0
	rem	r5, 4
	div	r5, 2
	mov	r6, r0
	div	r6, 4
	mov	r6, [r6]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	r6, r5
	rem	r6, 256
	jz	r6, .LBB162_9
	jmp	.LBB162_3
.LBB162_3:                              //   in Loop: Header=BB162_2 Depth=1
add	r0, 1
	mov	r4, r3
	rem	r4, 4
add	r3, 1
	jnz	r4, .LBB162_2
	jmp	.LBB162_4
.LBB162_4:                              // %.loopexit7
	mov	r3, r0
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r0
	rem	r4, 4
	div	r4, 2
	mov	r5, r0
	div	r5, 4
	mov	r5, [r5]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	div	r5, r4
	rem	r5, 256
	jz	r5, .LBB162_9
	jmp	.LBB162_5
.LBB162_5:                              // %.preheader4.preheader
add	r0, -5
.LBB162_6:                              // %.preheader4
                                        // =>This Inner Loop Header: Depth=1
	mov	r3, r0
add	r3, 5
	div	r3, 4
	mov	r3, [r3]
	mov	r4, r3
	rem	r4, 256
	mov	r5, r3
	div	r5, 256
	rem	r5, 256
	mov	r6, r3
	div	r6, 65536
	rem	r6, 256
	div	r3, 16777216
	rem	r3, 256
	mul	r3, r4
	mul	r3, r5
	mul	r3, r6
add	r0, 4
	jnz	r3, .LBB162_6
	jmp	.LBB162_7
.LBB162_7:                              // %.preheader2.preheader
.LBB162_8:                              // %.preheader2
                                        // =>This Inner Loop Header: Depth=1
add	r0, 1
	mov	r3, r0
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r0
	rem	r4, 4
	div	r4, 2
	mov	r5, r0
	div	r5, 4
	mov	r5, [r5]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	div	r5, r4
	rem	r5, 256
	jnz	r5, .LBB162_8
	jmp	.LBB162_9
.LBB162_9:                              // %.loopexit3
	jz	r2, .LBB162_14
	jmp	.LBB162_10
.LBB162_10:                             // %.preheader.preheader
.LBB162_11:                             // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r3, r1
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r1
	rem	r4, 4
	div	r4, 2
	mov	r5, r1
	div	r5, 4
	mov	r5, [r5]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	div	r5, r4
	rem	r5, 256
	mov	r3, r0
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r0
	rem	r4, 4
	div	r4, 2
	mov	r6, r0
	div	r6, 4
	mov	r7, [r6]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	mov	r3, r5
	rem	r3, 256
	mov	t0, r7
	div	t0, r4
	rem	t0, 256
	sub	r3, t0
	mul	r3, r4
	add	r3, r7
	mov	[r6], r3
	jz	r5, .LBB162_14
	jmp	.LBB162_12
.LBB162_12:                             //   in Loop: Header=BB162_11 Depth=1
add	r0, 1
add	r2, -1
add	r1, 1
	jnz	r2, .LBB162_11
	jmp	.LBB162_13
.LBB162_13:
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, r0
	rem	r2, 4
	div	r2, 2
	div	r0, 4
	mov	r3, [r0]
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	mov	r1, 0
	mov	r4, r3
	div	r4, r2
	rem	r4, 256
	sub	r1, r4
	mul	r1, r2
	add	r1, r3
	mov	[r0], r1
.LBB162_14:                             // %.loopexit
	ret
// -- End function
// -- Begin function strncmp
strncmp:                                // @strncmp
// %bb.0:
	mov	r3, 0
	jz	r2, .LBB163_14
	jmp	.LBB163_1
.LBB163_1:
	mov	r4, r2
add	r4, -2147483648
	mov	r5, -2147483644
	jl	r4, r5, .LBB163_8
	jmp	.LBB163_2
.LBB163_2:
	mov	t4, r1
	mov	t5, r0
	call	__mcasm_and_255
	mov	r4, rax
	mov	r5, r1
	add	r5, r0
	sub	r5, r4
	rem	r5, 4
	jnz	r5, .LBB163_8
	jmp	.LBB163_3
.LBB163_3:                              // %.preheader10.preheader
	mov	r4, 4
	mov	r5, -2147483645
.LBB163_4:                              // %.preheader10
                                        // =>This Inner Loop Header: Depth=1
	mov	r6, r0
	div	r6, 4
	mov	r6, [r6]
	mov	r7, r1
	div	r7, 4
	mov	r7, [r7]
	jne	r6, r7, .LBB163_8
	jmp	.LBB163_5
.LBB163_5:                              //   in Loop: Header=BB163_4 Depth=1
	je	r2, r4, .LBB163_14
	jmp	.LBB163_6
.LBB163_6:                              //   in Loop: Header=BB163_4 Depth=1
	mov	r7, r6
	rem	r7, 256
	mov	t0, r6
	div	t0, 256
	rem	t0, 256
	mov	t1, r6
	div	t1, 65536
	rem	t1, 256
	div	r6, 16777216
	rem	r6, 256
	mul	r6, r7
	mul	r6, t0
	mul	r6, t1
	jz	r6, .LBB163_14
	jmp	.LBB163_7
.LBB163_7:                              //   in Loop: Header=BB163_4 Depth=1
add	r2, -4
add	r0, 4
	mov	r6, r2
add	r6, -2147483648
add	r1, 4
	jg	r6, r5, .LBB163_4
	jmp	.LBB163_8
.LBB163_8:                              // %.loopexit11
	mov	r5, r0
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r0
	rem	r6, 4
	div	r6, 2
	mov	r4, r0
	div	r4, 4
	mov	r4, [r4]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r4, r6
	mov	r6, r1
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r1
	rem	r7, 4
	div	r7, 2
	mul	r7, 65535
	mov	r5, r1
	div	r5, 4
	mov	r5, [r5]
add	r7, 1
	mul	r7, r6
	rem	r4, 256
	div	r5, r7
	rem	r5, 256
	jne	r4, r5, .LBB163_13
	jmp	.LBB163_9
.LBB163_9:                              // %.preheader.preheader
add	r2, -1
add	r1, 1
add	r0, 1
.LBB163_10:                             // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	rem	r4, 256
	jz	r4, .LBB163_14
	jmp	.LBB163_11
.LBB163_11:                             // %.preheader
                                        //   in Loop: Header=BB163_10 Depth=1
	jz	r2, .LBB163_14
	jmp	.LBB163_12
.LBB163_12:                             //   in Loop: Header=BB163_10 Depth=1
	mov	r5, r0
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r0
	rem	r6, 4
	div	r6, 2
	mov	r4, r0
	div	r4, 4
	mov	r4, [r4]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r4, r6
	mov	r6, r1
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r1
	rem	r7, 4
	div	r7, 2
	mul	r7, 65535
	mov	r5, r1
	div	r5, 4
	mov	r5, [r5]
add	r7, 1
	mul	r7, r6
	rem	r4, 256
	div	r5, r7
	rem	r5, 256
add	r2, -1
add	r1, 1
add	r0, 1
	je	r4, r5, .LBB163_10
	jmp	.LBB163_13
.LBB163_13:                             // %.loopexit9
	rem	r4, 256
	rem	r5, 256
	sub	r4, r5
	mov	r3, r4
.LBB163_14:                             // %.loopexit
	mov	rax, r3
	ret
// -- End function
// -- Begin function strncpy
strncpy:                                // @strncpy
// %bb.0:
	mov	r3, r2
add	r3, -2147483648
	mov	r4, -2147483644
	mov	r7, r0
	jl	r3, r4, .LBB164_5
	jmp	.LBB164_1
.LBB164_1:
	mov	t4, r1
	mov	t5, r0
	call	__mcasm_and_255
	mov	r3, rax
	mov	r4, r1
	add	r4, r0
	sub	r4, r3
	rem	r4, 4
	mov	r7, r0
	jnz	r4, .LBB164_5
	jmp	.LBB164_2
.LBB164_2:                              // %.preheader4.preheader
	mov	r5, -2147483645
	mov	r3, r0
	mov	r4, r2
.LBB164_3:                              // %.preheader4
                                        // =>This Inner Loop Header: Depth=1
	mov	r2, r1
	div	r2, 4
	mov	r6, [r2]
	mov	r2, r6
	rem	r2, 256
	mov	r7, r6
	div	r7, 256
	rem	r7, 256
	mov	t0, r6
	div	t0, 65536
	rem	t0, 256
	mov	t1, r6
	div	t1, 16777216
	rem	t1, 256
	mul	t1, r2
	mul	t1, r7
	mul	t1, t0
	jz	t1, .LBB164_6
	jmp	.LBB164_4
.LBB164_4:                              //   in Loop: Header=BB164_3 Depth=1
	mov	r2, r4
add	r2, -4
add	r1, 4
	mov	r7, r3
add	r7, 4
	div	r3, 4
	mov	t0, r4
add	t0, 2147483644
	mov	[r3], r6
	mov	r3, r7
	mov	r4, r2
	jg	t0, r5, .LBB164_3
	jmp	.LBB164_5
.LBB164_5:                              // %.loopexit6
	mov	r4, r2
	mov	r3, r7
	jz	r2, .LBB164_12
	jmp	.LBB164_6
.LBB164_6:                              // %.loopexit5.preheader
	mov	r2, 1
.LBB164_7:                              // %.loopexit5
                                        // =>This Inner Loop Header: Depth=1
	mov	r6, r3
	mov	r5, r4
add	r4, -1
	mov	r7, r1
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r1
	rem	t0, 4
	div	t0, 2
	mov	t1, r1
	div	t1, 4
	mov	t1, [t1]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	div	t1, t0
	rem	t1, 256
add	r3, 1
	mov	r7, r6
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r6
	rem	t0, 4
	div	t0, 2
	div	r6, 4
	mov	t2, [r6]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	mov	r7, t1
	rem	r7, 256
	mov	t3, t2
	div	t3, t0
	rem	t3, 256
	sub	r7, t3
	mul	r7, t0
	add	r7, t2
	mov	[r6], r7
	jz	t1, .LBB164_9
	jmp	.LBB164_8
.LBB164_8:                              // %.loopexit5
                                        //   in Loop: Header=BB164_7 Depth=1
add	r1, 1
	jne	r5, r2, .LBB164_7
	jmp	.LBB164_9
.LBB164_9:
	jz	r4, .LBB164_12
	jmp	.LBB164_10
.LBB164_10:                             // %.preheader.preheader
	mov	r1, 0
.LBB164_11:                             // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r2, r3
	add	r2, r1
	mov	r5, r2
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r2
	rem	r6, 4
	div	r2, 4
	mov	r7, [r2]
	div	r6, 2
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	mov	r5, r7
	div	r5, r6
	rem	r5, 256
	mov	t0, 0
	sub	t0, r5
	mul	t0, r6
	add	t0, r7
add	r1, 1
	mov	[r2], t0
	jne	r4, r1, .LBB164_11
	jmp	.LBB164_12
.LBB164_12:                             // %.loopexit
	mov	rax, r0
	ret
// -- End function
// -- Begin function strndup
strndup:                                // @strndup
// %bb.0:
sub	rsp, 2
	mov	[rsp+1], x0
	mov	[rsp], x1
	mov	x0, r0
	mov	x1, x0
	jz	r1, .LBB165_4
	jmp	.LBB165_1
.LBB165_1:
	mov	r0, x0
	add	r0, r1
	mov	r2, x0
.LBB165_2:                              // =>This Inner Loop Header: Depth=1
	mov	r3, r2
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r2
	rem	r4, 4
	div	r4, 2
	mov	r5, r2
	div	r5, 4
	mov	r5, [r5]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	div	r5, r4
	rem	r5, 256
	mov	x1, r2
	jz	r5, .LBB165_4
	jmp	.LBB165_3
.LBB165_3:                              //   in Loop: Header=BB165_2 Depth=1
add	r1, -1
add	r2, 1
	mov	x1, r0
	jnz	r1, .LBB165_2
	jmp	.LBB165_4
.LBB165_4:                              // %.loopexit
	sub	x1, x0
	mov	r0, x1
add	r0, 1
	call	malloc
	jz	rax, .LBB165_22
	jmp	.LBB165_5
.LBB165_5:
	mov	r2, x1
add	r2, -2147483648
	mov	r3, -2147483632
	mov	r1, rax
	mov	r0, x1
	jl	r2, r3, .LBB165_18
	jmp	.LBB165_6
.LBB165_6:
	mov	r0, rax
	rem	r0, 4
	mov	r2, 8
	sub	r2, r0
	mov	r1, 0
	mov	r5, x0
.LBB165_7:                              // =>This Inner Loop Header: Depth=1
	mov	r3, rax
	mov	r4, x0
	add	r4, r1
	add	r3, r1
	mov	r6, r4
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r4
	rem	r7, 4
	div	r7, 2
	div	r4, 4
	mov	r4, [r4]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	div	r4, r7
	rem	r4, 256
	mov	r6, r3
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r3
	rem	r7, 4
	div	r7, 2
	div	r3, 4
	mov	t0, [r3]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	rem	r4, 256
	mov	r6, t0
	div	r6, r7
	rem	r6, 256
	sub	r4, r6
	mul	r4, r7
	add	r4, t0
	mov	[r3], r4
add	r1, 1
add	r5, 1
	jne	r2, r1, .LBB165_7
	jmp	.LBB165_8
.LBB165_8:
	mov	r2, x0
	add	r2, r1
	add	r0, x1
	mov	r3, r2
	rem	r3, 4
add	r0, -8
	jnz	r3, .LBB165_15
	jmp	.LBB165_9
.LBB165_9:
	mov	r3, rax
	mov	r4, r0
add	r4, -2147483648
	mov	r5, -2147483632
	add	r3, r1
	jl	r4, r5, .LBB165_11
	jmp	.LBB165_10
.LBB165_10:                             // %.preheader.i.preheader
	mov	r3, rax
	add	r3, r1
	add	x0, r1
	mov	r1, 0
	mov	r2, -2147483633
	jmp	.LBB165_13
.LBB165_11:                             // %.preheader55
	mov	r4, -2147483645
	mov	r5, r0
	mov	x0, r2
	mov	r1, r3
	jmp	.LBB165_14
.LBB165_12:
	add	r3, r1
	add	x0, r1
	mov	r4, 3
	mov	r2, x0
	mov	r1, r3
	jg	r0, r4, .LBB165_11
	jmp	.LBB165_18
.LBB165_13:                             // %.preheader.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r4, x0
	add	r4, r1
	mov	r5, r3
	mov	r6, r4
	div	r6, 4
	mov	r6, [r6]
	add	r5, r1
	mov	r7, r5
	div	r7, 4
	mov	[r7], r6
	mov	r6, r4
add	r6, 4
	div	r6, 4
	mov	r6, [r6]
	mov	r7, r5
add	r7, 4
	div	r7, 4
	mov	[r7], r6
	mov	r6, r4
add	r6, 8
	div	r6, 4
	mov	r6, [r6]
	mov	r7, r5
add	r7, 8
	div	r7, 4
	mov	[r7], r6
add	r4, 12
	div	r4, 4
	mov	r4, [r4]
	mov	r6, r0
add	r5, 12
	div	r5, 4
	mov	[r5], r4
add	r0, -16
add	r6, 2147483632
add	r1, 16
	jg	r6, r2, .LBB165_13
	jmp	.LBB165_12
.LBB165_14:                             // =>This Inner Loop Header: Depth=1
add	x0, 4
	div	r2, 4
	mov	r2, [r2]
add	r1, 4
	div	r3, 4
add	r0, -4
	mov	r6, r5
add	r6, 2147483644
	mov	[r3], r2
	mov	r5, r0
	mov	r3, r1
	mov	r2, x0
	jg	r6, r4, .LBB165_14
	jmp	.LBB165_18
.LBB165_15:
	mov	r4, 8
	sub	r4, r3
	rem	r5, 4
	sub	x0, r5
	mul	r3, 8
	mov	r5, x0
	add	r5, r1
	div	r5, 4
	mov	r7, [r5]
	mov	r6, x0
add	r6, 4
	mov	r5, 0
	mov	t0, r3
	div	t0, 4
	rem	t0, 2
	mul	t0, 15
add	t0, 1
	mov	t1, r3
	div	t1, 2
	rem	t1, 2
	mul	t1, 3
add	t1, 1
	mul	t1, t0
	mov	t2, r3
	div	t2, 8
	rem	t2, 2
	mul	t2, 255
add	t2, 1
	mul	t2, t1
	mov	t0, r3
	div	t0, 16
	rem	t0, 2
	mul	t0, 65535
add	t0, 1
	mul	t0, t2
	mov	t1, -2147483648
	div	t1, t0
	rem	r3, 2
add	r3, 1
	div	t1, r3
add	r4, -2147483648
.LBB165_16:                             // =>This Inner Loop Header: Depth=1
	mov	t2, r0
	mov	t3, rax
	mov	t4, r1
	add	t4, r5
	add	t4, r6
	div	t4, 4
	mov	t4, [t4]
	add	t3, r5
	add	t3, r1
	mov	t5, r7
	div	t5, 1073741824
	div	t5, 2
	mov	t6, t4
	sub	t6, t5
	mul	t6, t1
	mul	t6, 2
	div	r7, t0
	div	r7, r3
	sub	r7, t6
	div	t3, 4
	mov	[t3], r7
add	r0, -4
add	t2, 2147483644
add	r5, 4
	mov	r7, t4
	jge	t2, r4, .LBB165_16
	jmp	.LBB165_17
.LBB165_17:
	mov	r3, r2
	div	r3, 4
	mul	r3, 4
	sub	r2, r3
	add	r2, r5
	add	r2, x0
	add	r2, r1
	add	r1, rax
	add	r1, r5
	mov	x0, r2
	jmp	.LBB165_19
.LBB165_18:                             // %.loopexit8.i
	jz	r0, .LBB165_21
	jmp	.LBB165_19
.LBB165_19:                             // %.preheader
	mov	r2, x0
	mov	r3, r1
.LBB165_20:                             // =>This Inner Loop Header: Depth=1
add	r0, -1
add	r2, 1
	mov	r4, x0
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, x0
	rem	r5, 4
	div	r5, 2
	div	x0, 4
	mov	r6, [x0]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	r6, r5
	rem	r6, 256
add	r3, 1
	mov	r4, r1
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r1
	rem	r5, 4
	div	r5, 2
	div	r1, 4
	mov	r7, [r1]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	rem	r6, 256
	mov	r4, r7
	div	r4, r5
	rem	r4, 256
	sub	r6, r4
	mul	r6, r5
	add	r6, r7
	mov	[r1], r6
	mov	r1, r3
	mov	x0, r2
	jnz	r0, .LBB165_20
	jmp	.LBB165_21
.LBB165_21:                             // %memcpy.exit
	mov	r0, rax
	add	r0, x1
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, r0
	rem	r2, 4
	div	r2, 2
	div	r0, 4
	mov	r3, [r0]
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	mov	r1, 0
	mov	r4, r3
	div	r4, r2
	rem	r4, 256
	sub	r1, r4
	mul	r1, r2
	add	r1, r3
	mov	[r0], r1
.LBB165_22:
	mov	x1, [rsp]
	mov	x0, [rsp+1]
add	rsp, 2
	ret
// -- End function
// -- Begin function strnlen
strnlen:                                // @strnlen
// %bb.0:
	mov	rax, r0
	jz	r1, .LBB166_4
	jmp	.LBB166_1
.LBB166_1:
	mov	r2, r0
	add	r2, r1
	mov	r3, r0
.LBB166_2:                              // =>This Inner Loop Header: Depth=1
	mov	r4, r3
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r3
	rem	r5, 4
	div	r5, 2
	mov	r6, r3
	div	r6, 4
	mov	r6, [r6]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	r6, r5
	rem	r6, 256
	mov	rax, r3
	jz	r6, .LBB166_4
	jmp	.LBB166_3
.LBB166_3:                              //   in Loop: Header=BB166_2 Depth=1
add	r1, -1
add	r3, 1
	mov	rax, r2
	jnz	r1, .LBB166_2
	jmp	.LBB166_4
.LBB166_4:                              // %.loopexit
	sub	rax, r0
	ret
// -- End function
// -- Begin function strnstr
strnstr:                                // @strnstr
// %bb.0:
sub	rsp, 1
	mov	[rsp], x0
	mov	r4, r1
	mov	x0, r0
	mov	r3, r4
	jz	r2, .LBB167_4
	jmp	.LBB167_1
.LBB167_1:
	mov	r0, r4
	add	r0, r2
	mov	r1, r2
	mov	r5, r4
.LBB167_2:                              // =>This Inner Loop Header: Depth=1
	mov	r3, r5
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r6, r5
	rem	r6, 4
	div	r6, 2
	mov	r7, r5
	div	r7, 4
	mov	r7, [r7]
	mul	r6, 65535
add	r6, 1
	mul	r6, r3
	div	r7, r6
	rem	r7, 256
	mov	r3, r5
	jz	r7, .LBB167_4
	jmp	.LBB167_3
.LBB167_3:                              //   in Loop: Header=BB167_2 Depth=1
add	r1, -1
add	r5, 1
	mov	r3, r0
	jnz	r1, .LBB167_2
	jmp	.LBB167_4
.LBB167_4:                              // %strnlen.exit
	sub	r3, r4
	mov	r0, r3
add	r0, -2147483648
	mov	r1, r2
add	r1, -2147483648
	jl	r0, r1, .LBB167_6
	jmp	.LBB167_5
.LBB167_5:
	mov	r0, r4
	add	r0, r3
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r5, r0
	rem	r5, 4
	div	r5, 2
	div	r0, 4
	mov	r6, [r0]
	mul	r5, 65535
add	r5, 1
	mul	r5, r1
	div	r6, r5
	rem	r6, 256
	mov	r0, 0
	jnz	r6, .LBB167_21
	jmp	.LBB167_6
.LBB167_6:
	mov	r0, x0
	mov	r1, r2
	mov	r2, r4
	call	memmem
	mov	r0, 0
	jz	rax, .LBB167_21
	jmp	.LBB167_7
.LBB167_7:
	mov	r2, rax
	mov	r0, x0
	rem	r0, 4
	sub	r2, x0
	jz	r0, .LBB167_13
	jmp	.LBB167_8
.LBB167_8:                              // %.preheader2.preheader
	mov	r1, x0
.LBB167_9:                              // %.preheader2
                                        // =>This Inner Loop Header: Depth=1
	mov	r0, rax
	je	rax, r1, .LBB167_21
	jmp	.LBB167_10
.LBB167_10:                             //   in Loop: Header=BB167_9 Depth=1
	mov	r0, x0
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r2, x0
	rem	r2, 4
	div	r2, 2
	mov	r3, x0
	div	r3, 4
	mov	r3, [r3]
	mul	r2, 65535
add	r2, 1
	mul	r2, r0
	div	r3, r2
	rem	r3, 256
	mov	r0, 0
	jz	r3, .LBB167_21
	jmp	.LBB167_11
.LBB167_11:                             //   in Loop: Header=BB167_9 Depth=1
add	r1, 1
	mov	r0, r1
	rem	r0, 4
add	x0, 1
	jnz	r0, .LBB167_9
	jmp	.LBB167_12
.LBB167_12:                             // %.loopexit9.i.loopexit
	mov	r2, rax
	sub	r2, r1
.LBB167_13:                             // %.loopexit9.i
	mov	r0, r2
add	r0, -2147483648
	mov	r1, -2147483644
	jl	r0, r1, .LBB167_17
	jmp	.LBB167_14
.LBB167_14:                             // %.preheader.preheader
	mov	r0, -2147483645
	mov	r1, r2
.LBB167_15:                             // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r2, x0
	div	r2, 4
	mov	r2, [r2]
	mov	r3, r2
	rem	r3, 256
	mov	r4, r2
	div	r4, 256
	rem	r4, 256
	mov	r5, r2
	div	r5, 65536
	rem	r5, 256
	div	r2, 16777216
	rem	r2, 256
	mul	r2, r3
	mul	r2, r4
	mul	r2, r5
	jz	r2, .LBB167_18
	jmp	.LBB167_16
.LBB167_16:                             //   in Loop: Header=BB167_15 Depth=1
	mov	r2, r1
add	r2, -4
	mov	r3, r1
add	r3, 2147483644
add	x0, 4
	mov	r1, r2
	jg	r3, r0, .LBB167_15
	jmp	.LBB167_17
.LBB167_17:                             // %.loopexit6.i
	mov	r1, r2
	mov	r0, rax
	jz	r2, .LBB167_21
	jmp	.LBB167_18
.LBB167_18:                             // %.loopexit5.i.preheader
.LBB167_19:                             // %.loopexit5.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r0, x0
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r2, x0
	rem	r2, 4
	div	r2, 2
	mov	r3, x0
	div	r3, 4
	mov	r3, [r3]
	mul	r2, 65535
add	r2, 1
	mul	r2, r0
	div	r3, r2
	rem	r3, 256
	mov	r0, 0
	jz	r3, .LBB167_21
	jmp	.LBB167_20
.LBB167_20:                             //   in Loop: Header=BB167_19 Depth=1
add	r1, -1
add	x0, 1
	mov	r0, rax
	jnz	r1, .LBB167_19
	jmp	.LBB167_21
.LBB167_21:                             // %memchr.exit
	mov	rax, r0
	mov	x0, [rsp]
add	rsp, 1
	ret
// -- End function
// -- Begin function strpbrk
strpbrk:                                // @strpbrk
// %bb.0:
	mov	r2, r0
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r4, r0
	rem	r4, 4
	div	r4, 2
	mov	r3, r0
	div	r3, 4
	mov	r3, [r3]
	mul	r4, 65535
add	r4, 1
	mul	r4, r2
	div	r3, r4
	rem	r3, 256
	mov	rax, 0
	jz	r3, .LBB168_7
	jmp	.LBB168_1
.LBB168_1:
	mov	r4, r1
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r1
	rem	r5, 4
	div	r5, 2
	mov	r2, r1
	div	r2, 4
	mov	r2, [r2]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	r2, r5
	rem	r2, 256
	jz	r2, .LBB168_7
	jmp	.LBB168_2
.LBB168_2:                              // %.preheader.preheader
add	r1, 1
.LBB168_3:                              // %.preheader
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB168_5 Depth 2
	mov	rax, r0
	rem	r3, 256
	mov	r0, r1
	mov	r4, r2
	jmp	.LBB168_5
.LBB168_4:                              //   in Loop: Header=BB168_5 Depth=2
	mov	r5, r0
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r0
	rem	r6, 4
	div	r6, 2
	mov	r4, r0
	div	r4, 4
	mov	r4, [r4]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r4, r6
	rem	r4, 256
add	r0, 1
	jz	r4, .LBB168_6
	jmp	.LBB168_5
.LBB168_5:                              //   Parent Loop BB168_3 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	rem	r4, 256
	je	r3, r4, .LBB168_7
	jmp	.LBB168_4
.LBB168_6:                              //   in Loop: Header=BB168_3 Depth=1
add	rax, 1
	mov	r4, rax
	mov	r3, rax
	mov	r0, rax
	rem	rax, 2
	mul	rax, 255
add	rax, 1
	rem	r4, 4
	div	r4, 2
	div	r3, 4
	mov	r3, [r3]
	mul	r4, 65535
add	r4, 1
	mul	r4, rax
	div	r3, r4
	rem	r3, 256
	mov	rax, 0
	jnz	r3, .LBB168_3
	jmp	.LBB168_7
.LBB168_7:                              // %.loopexit
	ret
// -- End function
// -- Begin function strrchr
strrchr:                                // @strrchr
// %bb.0:
sub	rsp, 2
	mov	[rsp+1], x0
	mov	[rsp], x1
	mov	x1, r1
	rem	x1, 256
	mov	x0, r0
	jz	x1, .LBB169_3
	jmp	.LBB169_1
.LBB169_1:
	mov	r0, x1
	div	r0, 128
	rem	r0, 2
	mul	r0, 128
	add	r0, r0
	sub	x1, r0
	mov	rax, 0
	mov	r0, x0
.LBB169_2:                              // =>This Inner Loop Header: Depth=1
	mov	x0, rax
	mov	r1, x1
	call	strchr
	mov	r0, rax
add	r0, 1
	jz	rax, .LBB169_11
	jmp	.LBB169_2
.LBB169_3:
	mov	r0, x0
	rem	r0, 4
	jz	r0, .LBB169_7
	jmp	.LBB169_4
.LBB169_4:                              // %.preheader2.i.preheader
	mov	r0, x0
add	r0, 1
.LBB169_5:                              // %.preheader2.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r1, x0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, x0
	rem	r2, 4
	div	r2, 2
	mov	r3, x0
	div	r3, 4
	mov	r3, [r3]
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	div	r3, r2
	rem	r3, 256
	jz	r3, .LBB169_11
	jmp	.LBB169_6
.LBB169_6:                              //   in Loop: Header=BB169_5 Depth=1
add	x0, 1
	mov	r1, r0
	rem	r1, 4
add	r0, 1
	jnz	r1, .LBB169_5
	jmp	.LBB169_7
.LBB169_7:                              // %.loopexit4.i.preheader
add	x0, -5
.LBB169_8:                              // %.loopexit4.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r0, x0
add	r0, 5
	div	r0, 4
	mov	r0, [r0]
	mov	r1, r0
	rem	r1, 256
	mov	r2, r0
	div	r2, 256
	rem	r2, 256
	mov	r3, r0
	div	r3, 65536
	rem	r3, 256
	div	r0, 16777216
	rem	r0, 256
	mul	r0, r1
	mul	r0, r2
	mul	r0, r3
add	x0, 4
	jnz	r0, .LBB169_8
	jmp	.LBB169_9
.LBB169_9:                              // %.preheader.i.preheader
.LBB169_10:                             // %.preheader.i
                                        // =>This Inner Loop Header: Depth=1
add	x0, 1
	mov	r0, x0
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r1, x0
	rem	r1, 4
	div	r1, 2
	mov	r2, x0
	div	r2, 4
	mov	r2, [r2]
	mul	r1, 65535
add	r1, 1
	mul	r1, r0
	div	r2, r1
	rem	r2, 256
	jnz	r2, .LBB169_10
	jmp	.LBB169_11
.LBB169_11:                             // %strchr.exit
	mov	rax, x0
	mov	x1, [rsp]
	mov	x0, [rsp+1]
add	rsp, 2
	ret
// -- End function
// -- Begin function strsep
strsep:                                 // @strsep
// %bb.0:
	div	r0, 4
	mov	r2, [r0]
	mov	rax, 0
	jz	r2, .LBB170_14
	jmp	.LBB170_1
.LBB170_1:
	mov	r3, r2
add	r3, 1
	mov	r7, r2
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	r4, r2
	rem	r4, 4
	div	r4, 2
	mov	r5, r2
	div	r5, 4
	mov	r6, [r5]
	mul	r4, 65535
add	r4, 1
	mul	r4, r7
	div	r6, r4
	rem	r6, 256
	rem	r6, 256
	mov	r7, r1
.LBB170_2:                              // =>This Inner Loop Header: Depth=1
	mov	t1, r7
	rem	t1, 2
	mul	t1, 255
add	t1, 1
	mov	t2, r7
	rem	t2, 4
	div	t2, 2
	mov	t0, r7
	div	t0, 4
	mov	t0, [t0]
	mul	t2, 65535
add	t2, 1
	mul	t2, t1
	div	t0, t2
	rem	t0, 256
	jz	t0, .LBB170_5
	jmp	.LBB170_3
.LBB170_3:                              //   in Loop: Header=BB170_2 Depth=1
	rem	t0, 256
add	r7, 1
	jne	r6, t0, .LBB170_2
	jmp	.LBB170_4
.LBB170_4:
	mov	[r0], r3
	mov	r0, [r5]
	mov	r1, 0
	mov	r3, r0
	div	r3, r4
	rem	r3, 256
	sub	r1, r3
	mul	r1, r4
	add	r1, r0
	mov	[r5], r1
	mov	rax, r2
	jmp	.LBB170_14
.LBB170_5:                              // %.loopexit.i
	jz	r6, .LBB170_7
	jmp	.LBB170_6
.LBB170_6:                              // %.preheader.i.preheader
	jmp	.LBB170_8
.LBB170_7:
	mov	[r0], 0
	jmp	.LBB170_14
.LBB170_8:                              // %.preheader.i
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB170_9 Depth 2
	mov	r4, r3
add	r3, 1
	mov	r7, r4
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	r5, r4
	rem	r5, 4
	div	r5, 2
	div	r4, 4
	mov	r6, [r4]
	mul	r5, 65535
add	r5, 1
	mul	r5, r7
	div	r6, r5
	rem	r6, 256
	rem	r6, 256
	mov	r7, r1
.LBB170_9:                              //   Parent Loop BB170_8 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	t1, r7
	rem	t1, 2
	mul	t1, 255
add	t1, 1
	mov	t2, r7
	rem	t2, 4
	div	t2, 2
	mov	t0, r7
	div	t0, 4
	mov	t0, [t0]
	mul	t2, 65535
add	t2, 1
	mul	t2, t1
	div	t0, t2
	rem	t0, 256
	jne	t0, r6, .LBB170_13
	jmp	.LBB170_10
.LBB170_10:
	mov	r1, 0
	jz	r6, .LBB170_12
	jmp	.LBB170_11
.LBB170_11:
	mov	r1, [r4]
	mov	r6, 0
	mov	r7, r1
	div	r7, r5
	rem	r7, 256
	sub	r6, r7
	mul	r6, r5
	add	r6, r1
	mov	[r4], r6
	mov	r1, r3
.LBB170_12:
	mov	[r0], r1
	mov	rax, r2
	jmp	.LBB170_14
.LBB170_13:                             //   in Loop: Header=BB170_9 Depth=2
	rem	t0, 256
add	r7, 1
	jz	t0, .LBB170_8
	jmp	.LBB170_9
.LBB170_14:                             // %__strtok_r.exit
	ret
// -- End function
// -- Begin function strspn
strspn:                                 // @strspn
// %bb.0:
	mov	r3, r0
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r0
	rem	r4, 4
	div	r4, 2
	mov	r2, r0
	div	r2, 4
	mov	r2, [r2]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	div	r2, r4
	rem	r2, 256
	mov	rax, r0
	jz	r2, .LBB171_7
	jmp	.LBB171_1
.LBB171_1:
	mov	r4, r1
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r1
	rem	r5, 4
	div	r5, 2
	mov	r3, r1
	div	r3, 4
	mov	r3, [r3]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	r3, r5
	rem	r3, 256
	mov	rax, r0
	jz	r3, .LBB171_7
	jmp	.LBB171_2
.LBB171_2:                              // %.preheader.preheader
add	r1, 1
	mov	rax, r0
.LBB171_3:                              // %.preheader
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB171_5 Depth 2
	rem	r2, 256
	mov	r4, r1
	mov	r5, r3
	jmp	.LBB171_5
.LBB171_4:                              //   in Loop: Header=BB171_5 Depth=2
	mov	r6, r4
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r4
	rem	r7, 4
	div	r7, 2
	mov	r5, r4
	div	r5, 4
	mov	r5, [r5]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	div	r5, r7
	rem	r5, 256
add	r4, 1
	jz	r5, .LBB171_7
	jmp	.LBB171_5
.LBB171_5:                              //   Parent Loop BB171_3 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	rem	r5, 256
	jne	r2, r5, .LBB171_4
	jmp	.LBB171_6
.LBB171_6:                              //   in Loop: Header=BB171_3 Depth=1
add	rax, 1
	mov	r4, rax
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, rax
	rem	r5, 4
	div	r5, 2
	mov	r2, rax
	div	r2, 4
	mov	r2, [r2]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	r2, r5
	rem	r2, 256
	jnz	r2, .LBB171_3
	jmp	.LBB171_7
.LBB171_7:                              // %.loopexit
	sub	rax, r0
	ret
// -- End function
// -- Begin function two_way_long_needle.66
two_way_long_needle.66:                 // @two_way_long_needle.66
// %bb.0:
sub	rsp, 265
	mov	[rsp+264], x0
	mov	[rsp+263], x1
	mov	[rsp+262], x2
	mov	[rsp+261], x3
	mov	[rsp+260], x4
	mov	[rsp+259], x5
	mov	[rsp+258], x6
	mov	[rsp+257], x7
	mov	[rsp+256], x8
	mov	r6, 0
	mov	r5, 1
	mov	r7, r3
add	r7, -2147483648
	mov	t0, -2147483646
	mov	r4, 0
	jl	r7, t0, .LBB172_22
	jmp	.LBB172_1
.LBB172_1:                              // %.preheader31.preheader
	mov	r4, -1
	mov	t2, 0
	mov	t1, 1
	mov	t0, 1
.LBB172_2:                              // %.preheader31
                                        // =>This Inner Loop Header: Depth=1
	mov	t3, r2
	add	t3, t1
	mov	t4, t3
	rem	t4, 2
	mul	t4, 255
add	t4, 1
	mov	t5, t3
	rem	t5, 4
	div	t5, 2
	div	t3, 4
	mov	t3, [t3]
	mul	t5, 65535
add	t5, 1
	mul	t5, t4
	div	t3, t5
	mov	t4, r2
	add	t4, r4
	add	t4, t0
	rem	t3, 256
	mov	t5, t4
	rem	t5, 2
	mul	t5, 255
add	t5, 1
	mov	t6, t4
	rem	t6, 4
	div	t6, 2
	div	t4, 4
	mov	t4, [t4]
	mul	t6, 65535
add	t6, 1
	mul	t6, t5
	div	t4, t6
	rem	t4, 256
	mov	t5, t3
add	t5, -2147483648
	mov	t6, t4
add	t6, -2147483648
	jge	t5, t6, .LBB172_4
	jmp	.LBB172_3
.LBB172_3:                              //   in Loop: Header=BB172_2 Depth=1
	mov	r5, t1
	sub	r5, r4
	mov	t0, 1
	jmp	.LBB172_9
.LBB172_4:                              //   in Loop: Header=BB172_2 Depth=1
	rem	t4, 256
	rem	t3, 256
	jne	t3, t4, .LBB172_8
	jmp	.LBB172_5
.LBB172_5:                              //   in Loop: Header=BB172_2 Depth=1
	je	t0, r5, .LBB172_7
	jmp	.LBB172_6
.LBB172_6:                              //   in Loop: Header=BB172_2 Depth=1
add	t0, 1
	mov	t1, t2
	jmp	.LBB172_9
.LBB172_7:                              //   in Loop: Header=BB172_2 Depth=1
	add	t2, r5
	mov	t0, 1
	mov	t1, t2
	jmp	.LBB172_9
.LBB172_8:                              //   in Loop: Header=BB172_2 Depth=1
	mov	t1, t2
add	t1, 1
	mov	t0, 1
	mov	r4, t2
	mov	r5, 1
.LBB172_9:                              //   in Loop: Header=BB172_2 Depth=1
	mov	t2, t1
	mov	t1, t0
	add	t1, t2
	mov	t3, t1
add	t3, -2147483648
	jl	t3, r7, .LBB172_2
	jmp	.LBB172_10
.LBB172_10:                             // %.preheader30.preheader
	mov	t0, -1
	mov	t4, 0
	mov	t3, 1
	mov	t1, 1
	mov	t2, 1
.LBB172_11:                             // %.preheader30
                                        // =>This Inner Loop Header: Depth=1
	mov	t5, r2
	add	t5, t3
	mov	t6, t5
	rem	t6, 2
	mul	t6, 255
add	t6, 1
	mov	t7, t5
	rem	t7, 4
	div	t7, 2
	div	t5, 4
	mov	t5, [t5]
	mul	t7, 65535
add	t7, 1
	mul	t7, t6
	div	t5, t7
	mov	t6, r2
	add	t6, t0
	add	t6, t2
	rem	t5, 256
	mov	t7, t6
	rem	t7, 2
	mul	t7, 255
add	t7, 1
	mov	rax, t6
	rem	rax, 4
	div	rax, 2
	div	t6, 4
	mov	t6, [t6]
	mul	rax, 65535
add	rax, 1
	mul	rax, t7
	div	t6, rax
	rem	t6, 256
	mov	t7, t5
add	t7, -2147483648
	mov	rax, t6
add	rax, -2147483648
	jge	rax, t7, .LBB172_13
	jmp	.LBB172_12
.LBB172_12:                             //   in Loop: Header=BB172_11 Depth=1
	mov	t1, t3
	sub	t1, t0
	mov	t2, 1
	jmp	.LBB172_18
.LBB172_13:                             //   in Loop: Header=BB172_11 Depth=1
	rem	t6, 256
	rem	t5, 256
	jne	t5, t6, .LBB172_17
	jmp	.LBB172_14
.LBB172_14:                             //   in Loop: Header=BB172_11 Depth=1
	je	t2, t1, .LBB172_16
	jmp	.LBB172_15
.LBB172_15:                             //   in Loop: Header=BB172_11 Depth=1
add	t2, 1
	mov	t3, t4
	jmp	.LBB172_18
.LBB172_16:                             //   in Loop: Header=BB172_11 Depth=1
	add	t4, t1
	mov	t2, 1
	mov	t3, t4
	jmp	.LBB172_18
.LBB172_17:                             //   in Loop: Header=BB172_11 Depth=1
	mov	t3, t4
add	t3, 1
	mov	t2, 1
	mov	t0, t4
	mov	t1, 1
.LBB172_18:                             //   in Loop: Header=BB172_11 Depth=1
	mov	t4, t3
	mov	t3, t2
	add	t3, t4
	mov	t5, t3
add	t5, -2147483648
	jl	t5, r7, .LBB172_11
	jmp	.LBB172_19
.LBB172_19:
	mov	r7, r4
add	r7, 1
	mov	t2, t0
add	r4, -2147483647
add	t0, -2147483647
add	t2, 1
	jl	t0, r4, .LBB172_21
	jmp	.LBB172_20
.LBB172_20:
	mov	r5, t1
.LBB172_21:
	mov	t0, t2
	sub	t0, r7
	mov	r4, r7
add	r4, -2147483648
add	t2, -2147483648
	inline execute store success score r4 vm_regs if score t2 vm_regs > r4 vm_regs
	mul	r4, t0
	add	r4, r7
.LBB172_22:
	mov	r7, 1024
	jmp	.LBB172_25
.LBB172_23:
	jz	r3, .LBB172_27
	jmp	.LBB172_24
.LBB172_24:                             // %.preheader28.preheader
	mov	r6, r3
add	r6, -1
	mov	r7, -1
	mov	t0, r2
	jmp	.LBB172_26
.LBB172_25:                             // =>This Inner Loop Header: Depth=1
	mov	t0, rsp
	mul	t0, 4
	add	t0, r6
	div	t0, 4
add	r6, 4
	mov	[t0], r3
	je	r6, r7, .LBB172_23
	jmp	.LBB172_25
.LBB172_26:                             // %.preheader28
                                        // =>This Inner Loop Header: Depth=1
	mov	t1, t0
	rem	t1, 2
	mul	t1, 255
add	t1, 1
	mov	t2, t0
	rem	t2, 4
	div	t2, 2
	mov	t3, t0
	div	t3, 4
	mov	t3, [t3]
	mul	t2, 65535
add	t2, 1
	mul	t2, t1
	div	t3, t2
	rem	t3, 256
	mul	t3, 4
	mov	t1, rsp
	mul	t1, 4
	add	t1, t3
	div	t1, 4
	mov	[t1], r6
add	r6, -1
add	t0, 1
	jne	r6, r7, .LBB172_26
	jmp	.LBB172_27
.LBB172_27:                             // %.loopexit29
	mov	t0, r2
	mov	r6, r4
add	r6, -2147483648
	mov	t1, -2147483644
	add	t0, r5
	mov	t3, r4
	mov	r7, r2
	jl	r6, t1, .LBB172_33
	jmp	.LBB172_28
.LBB172_28:
	mov	t4, t0
	mov	t5, r2
	call	__mcasm_and_255
	mov	r7, rax
	mov	t2, t0
	add	t2, r2
	sub	t2, r7
	rem	t2, 4
	mov	t1, r4
	mov	r7, r2
	jnz	t2, .LBB172_35
	jmp	.LBB172_29
.LBB172_29:                             // %.preheader.i.preheader
	mov	t2, -2147483645
	mov	r7, r2
	mov	t1, r4
.LBB172_30:                             // %.preheader.i
                                        // =>This Inner Loop Header: Depth=1
	mov	t0, r7
	add	t0, r5
	mov	t3, r7
	div	t3, 4
	mov	t3, [t3]
	mov	t4, t0
	div	t4, 4
	mov	t4, [t4]
	jne	t3, t4, .LBB172_34
	jmp	.LBB172_31
.LBB172_31:                             //   in Loop: Header=BB172_30 Depth=1
	mov	t3, t1
add	t3, -4
	mov	t0, t1
add	t0, 2147483644
add	r7, 4
	mov	t1, t3
	jg	t0, t2, .LBB172_30
	jmp	.LBB172_32
.LBB172_32:                             // %.loopexit8.i.loopexit
	mov	t0, r7
	add	t0, r5
.LBB172_33:                             // %.loopexit8.i
	mov	t1, t3
	jz	t3, .LBB172_38
	jmp	.LBB172_35
.LBB172_34:                             // %.loopexit7.i.preheader.loopexit
.LBB172_35:                             // %.loopexit7.i.preheader
.LBB172_36:                             // %.loopexit7.i
                                        // =>This Inner Loop Header: Depth=1
	mov	t2, r7
	rem	t2, 2
	mul	t2, 255
add	t2, 1
	mov	t3, r7
	rem	t3, 4
	div	t3, 2
	mov	t4, r7
	div	t4, 4
	mov	t4, [t4]
	mul	t3, 65535
add	t3, 1
	mul	t3, t2
	div	t4, t3
	mov	t2, t0
	rem	t2, 2
	mul	t2, 255
add	t2, 1
	mov	t3, t0
	rem	t3, 4
	div	t3, 2
	mul	t3, 65535
	mov	t5, t0
	div	t5, 4
	mov	t5, [t5]
add	t3, 1
	mul	t3, t2
	rem	t4, 256
	div	t5, t3
	rem	t5, 256
	jne	t4, t5, .LBB172_58
	jmp	.LBB172_37
.LBB172_37:                             //   in Loop: Header=BB172_36 Depth=1
add	t1, -1
add	r7, 1
add	t0, 1
	jnz	t1, .LBB172_36
	jmp	.LBB172_38
.LBB172_38:                             // %memcmp.exit.thread
	mov	t0, r3
	div	t0, 2048
	rem	t0, 2
	mul	t0, 2048
	mov	r7, r3
	sub	r7, t0
add	r7, 2048
	mov	t0, r3
	sub	t0, r5
	mov	t1, r3
add	t1, -1
	mov	t2, 1
	sub	t2, r4
	mov	t3, r0
add	t3, -1
	mov	t4, r2
add	t4, -1
	mov	t5, 0
	mov	t6, t1
add	t6, -2147483648
	mov	t7, 0
.LBB172_39:                             // =>This Loop Header: Depth=1
                                        //     Child Loop BB172_41 Depth 2
                                        //     Child Loop BB172_52 Depth 2
                                        //     Child Loop BB172_54 Depth 2
	mov	rax, r1
	sub	rax, r3
add	rax, -2147483648
	mov	x0, t5
add	x0, -2147483648
	jle	x0, rax, .LBB172_44
	jmp	.LBB172_40
.LBB172_40:                             //   in Loop: Header=BB172_39 Depth=1
	mov	rax, r0
	add	rax, r1
	mov	x1, rax
	add	x1, r7
	mov	x2, r7
	mov	x3, rax
.LBB172_41:                             //   Parent Loop BB172_39 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	x4, x3
	rem	x4, 2
	mul	x4, 255
add	x4, 1
	mov	x5, x3
	rem	x5, 4
	div	x5, 2
	mov	x6, x3
	div	x6, 4
	mov	x6, [x6]
	mul	x5, 65535
add	x5, 1
	mul	x5, x4
	div	x6, x5
	rem	x6, 256
	mov	x4, x3
	jz	x6, .LBB172_43
	jmp	.LBB172_42
.LBB172_42:                             //   in Loop: Header=BB172_41 Depth=2
add	x2, -1
add	x3, 1
	mov	x4, x1
	jnz	x2, .LBB172_41
	jmp	.LBB172_43
.LBB172_43:                             // %strnlen.exit
                                        //   in Loop: Header=BB172_39 Depth=1
	sub	x4, rax
	add	r1, x4
	mov	x1, r1
	sub	x1, r3
add	x1, -2147483648
	mov	rax, 0
	jg	x0, x1, .LBB172_74
	jmp	.LBB172_44
.LBB172_44:                             //   in Loop: Header=BB172_39 Depth=1
	mov	rax, r0
	add	rax, t5
	mov	x0, rax
	add	x0, r3
add	x0, -1
	mov	x1, x0
	rem	x1, 2
	mul	x1, 255
add	x1, 1
	mov	x2, x0
	rem	x2, 4
	div	x2, 2
	div	x0, 4
	mov	x0, [x0]
	mul	x2, 65535
add	x2, 1
	mul	x2, x1
	div	x0, x2
	rem	x0, 256
	mul	x0, 4
	mov	x1, rsp
	mul	x1, 4
	add	x1, x0
	div	x1, 4
	mov	x1, [x1]
	jz	x1, .LBB172_49
	jmp	.LBB172_45
.LBB172_45:                             //   in Loop: Header=BB172_39 Depth=1
	mov	x5, 0
	jz	t7, .LBB172_48
	jmp	.LBB172_46
.LBB172_46:                             //   in Loop: Header=BB172_39 Depth=1
	mov	t7, r5
add	t7, -2147483648
	mov	rax, x1
add	rax, -2147483648
	jge	rax, t7, .LBB172_48
	jmp	.LBB172_47
.LBB172_47:                             //   in Loop: Header=BB172_39 Depth=1
	mov	x1, t0
.LBB172_48:                             //   in Loop: Header=BB172_39 Depth=1
	add	t5, x1
	mov	t7, x5
	jmp	.LBB172_39
.LBB172_49:                             //   in Loop: Header=BB172_39 Depth=1
	mov	x1, r4
	sub	x1, t7
	mov	x0, t7
add	x0, -2147483648
	inline execute store success score x2 vm_regs if score r6 vm_regs > x0 vm_regs
	mul	x2, x1
	add	x2, t7
	mov	x1, x2
add	x1, -2147483648
	jge	x1, t6, .LBB172_51
	jmp	.LBB172_50
.LBB172_50:                             // %.preheader.preheader
                                        //   in Loop: Header=BB172_39 Depth=1
	mov	x1, t2
	add	x1, x2
	mov	x3, t1
	sub	x3, x2
	mov	x4, r2
	add	x4, x2
	add	x2, t5
	add	x2, r0
	jmp	.LBB172_52
.LBB172_51:                             // %.loopexit
                                        //   in Loop: Header=BB172_39 Depth=1
	mov	x1, t7
	sub	x1, r4
	inline execute store success score x2 vm_regs if score x0 vm_regs < r6 vm_regs
	mul	x2, x1
	add	x2, r4
	mov	x1, t3
	add	x1, t5
	mov	x4, r4
	jmp	.LBB172_54
.LBB172_52:                             // %.preheader
                                        //   Parent Loop BB172_39 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	x5, x4
	rem	x5, 2
	mul	x5, 255
add	x5, 1
	mov	x6, x4
	rem	x6, 4
	div	x6, 2
	mov	x7, x4
	div	x7, 4
	mov	x7, [x7]
	mul	x6, 65535
add	x6, 1
	mul	x6, x5
	div	x7, x6
	mov	x5, x2
	rem	x5, 2
	mul	x5, 255
add	x5, 1
	mov	x6, x2
	rem	x6, 4
	div	x6, 2
	mul	x6, 65535
	mov	x8, x2
	div	x8, 4
	mov	x8, [x8]
add	x6, 1
	mul	x6, x5
	rem	x7, 256
	div	x8, x6
	rem	x8, 256
	mov	x5, 0
	jne	x7, x8, .LBB172_48
	jmp	.LBB172_53
.LBB172_53:                             //   in Loop: Header=BB172_52 Depth=2
add	x1, 1
add	x3, -1
add	x4, 1
add	x2, 1
	jz	x3, .LBB172_51
	jmp	.LBB172_52
.LBB172_54:                             //   Parent Loop BB172_39 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	x3, x4
add	x3, -2147483648
	jge	x0, x3, .LBB172_57
	jmp	.LBB172_55
.LBB172_55:                             //   in Loop: Header=BB172_54 Depth=2
	mov	x3, x4
	mov	x5, t4
	add	x5, x4
add	x3, -1
	mov	x6, x5
	rem	x6, 2
	mul	x6, 255
add	x6, 1
	mov	x7, x5
	rem	x7, 4
	div	x7, 2
	div	x5, 4
	mov	x5, [x5]
	mul	x7, 65535
add	x7, 1
	mul	x7, x6
	div	x5, x7
	add	x4, x1
	rem	x5, 256
	mov	x6, x4
	rem	x6, 2
	mul	x6, 255
add	x6, 1
	mov	x7, x4
	rem	x7, 4
	div	x7, 2
	div	x4, 4
	mov	x8, [x4]
	mul	x7, 65535
add	x7, 1
	mul	x7, x6
	div	x8, x7
	rem	x8, 256
	mov	x4, x3
	je	x5, x8, .LBB172_54
	jmp	.LBB172_56
.LBB172_56:                             // %._crit_edge
                                        //   in Loop: Header=BB172_39 Depth=1
add	x3, 1
	mov	x2, x3
.LBB172_57:                             //   in Loop: Header=BB172_39 Depth=1
add	t7, -2147483647
add	x2, -2147483648
	mov	x1, r5
	mov	x5, t0
	jl	x2, t7, .LBB172_74
	jmp	.LBB172_48
.LBB172_58:                             // %memcmp.exit
	mov	r7, r3
	sub	r7, r4
	mov	t0, r4
	sub	t0, r7
	mov	r5, r7
add	r5, -2147483648
	inline execute store success score r5 vm_regs if score r6 vm_regs > r5 vm_regs
	mul	r5, t0
	add	r5, r7
	mov	t0, r3
	div	t0, 2048
	rem	t0, 2
	mul	t0, 2048
	mov	r7, r3
	sub	r7, t0
	mov	t0, r3
add	t0, -1
add	r7, 2048
	mov	t1, t0
	sub	t1, r4
	mov	t2, r2
	add	t2, r4
	mov	t3, r0
	add	t3, r4
	mov	t4, r0
add	t4, -1
add	r2, -1
	mov	t5, 0
add	t0, -2147483648
.LBB172_59:                             // =>This Loop Header: Depth=1
                                        //     Child Loop BB172_61 Depth 2
                                        //     Child Loop BB172_68 Depth 2
                                        //     Child Loop BB172_71 Depth 2
	mov	t7, r1
	sub	t7, r3
add	t7, -2147483648
	mov	t6, t5
add	t6, -2147483648
	jle	t6, t7, .LBB172_64
	jmp	.LBB172_60
.LBB172_60:                             //   in Loop: Header=BB172_59 Depth=1
	mov	t7, r0
	add	t7, r1
	mov	rax, t7
	add	rax, r7
	mov	x0, r7
	mov	x1, t7
.LBB172_61:                             //   Parent Loop BB172_59 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	x2, x1
	rem	x2, 2
	mul	x2, 255
add	x2, 1
	mov	x3, x1
	rem	x3, 4
	div	x3, 2
	mov	x4, x1
	div	x4, 4
	mov	x4, [x4]
	mul	x3, 65535
add	x3, 1
	mul	x3, x2
	div	x4, x3
	rem	x4, 256
	mov	x2, x1
	jz	x4, .LBB172_63
	jmp	.LBB172_62
.LBB172_62:                             //   in Loop: Header=BB172_61 Depth=2
add	x0, -1
add	x1, 1
	mov	x2, rax
	jnz	x0, .LBB172_61
	jmp	.LBB172_63
.LBB172_63:                             // %strnlen.exit21
                                        //   in Loop: Header=BB172_59 Depth=1
	sub	x2, t7
	add	r1, x2
	mov	t7, r1
	sub	t7, r3
add	t7, -2147483648
	mov	rax, 0
	jg	t6, t7, .LBB172_74
	jmp	.LBB172_64
.LBB172_64:                             //   in Loop: Header=BB172_59 Depth=1
	mov	rax, r0
	add	rax, t5
	mov	t6, rax
	add	t6, r3
add	t6, -1
	mov	t7, t6
	rem	t7, 2
	mul	t7, 255
add	t7, 1
	mov	x0, t6
	rem	x0, 4
	div	x0, 2
	div	t6, 4
	mov	t6, [t6]
	mul	x0, 65535
add	x0, 1
	mul	x0, t7
	div	t6, x0
	rem	t6, 256
	mul	t6, 4
	mov	t7, rsp
	mul	t7, 4
	add	t7, t6
	div	t7, 4
	mov	t6, [t7]
	jnz	t6, .LBB172_67
	jmp	.LBB172_65
.LBB172_65:                             //   in Loop: Header=BB172_59 Depth=1
	jle	t0, r6, .LBB172_70
	jmp	.LBB172_66
.LBB172_66:                             // %.preheader25.preheader
                                        //   in Loop: Header=BB172_59 Depth=1
	mov	t7, t3
	add	t7, t5
	mov	t6, 0
	jmp	.LBB172_68
.LBB172_67:                             //   in Loop: Header=BB172_59 Depth=1
	add	t5, t6
	jmp	.LBB172_59
.LBB172_68:                             // %.preheader25
                                        //   Parent Loop BB172_59 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	x0, t2
	add	x0, t6
	mov	x1, x0
	rem	x1, 2
	mul	x1, 255
add	x1, 1
	mov	x2, x0
	rem	x2, 4
	div	x2, 2
	div	x0, 4
	mov	x0, [x0]
	mul	x2, 65535
add	x2, 1
	mul	x2, x1
	div	x0, x2
	mov	x1, t7
	add	x1, t6
	rem	x0, 256
	mov	x2, x1
	rem	x2, 2
	mul	x2, 255
add	x2, 1
	mov	x3, x1
	rem	x3, 4
	div	x3, 2
	div	x1, 4
	mov	x1, [x1]
	mul	x3, 65535
add	x3, 1
	mul	x3, x2
	div	x1, x3
	rem	x1, 256
	jne	x0, x1, .LBB172_73
	jmp	.LBB172_69
.LBB172_69:                             //   in Loop: Header=BB172_68 Depth=2
add	t6, 1
	jne	t1, t6, .LBB172_68
	jmp	.LBB172_70
.LBB172_70:                             // %.loopexit26.preheader
                                        //   in Loop: Header=BB172_59 Depth=1
	mov	t7, t4
	add	t7, t5
	mov	x0, r4
.LBB172_71:                             // %.loopexit26
                                        //   Parent Loop BB172_59 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	jz	x0, .LBB172_74
	jmp	.LBB172_72
.LBB172_72:                             //   in Loop: Header=BB172_71 Depth=2
	mov	t6, x0
	mov	x1, r2
	add	x1, x0
add	t6, -1
	mov	x2, x1
	rem	x2, 2
	mul	x2, 255
add	x2, 1
	mov	x3, x1
	rem	x3, 4
	div	x3, 2
	div	x1, 4
	mov	x1, [x1]
	mul	x3, 65535
add	x3, 1
	mul	x3, x2
	div	x1, x3
	add	x0, t7
	rem	x1, 256
	mov	x2, x0
	rem	x2, 2
	mul	x2, 255
add	x2, 1
	mov	x3, x0
	rem	x3, 4
	div	x3, 2
	div	x0, 4
	mov	x4, [x0]
	mul	x3, 65535
add	x3, 1
	mul	x3, x2
	div	x4, x3
	rem	x4, 256
	mov	x0, t6
	mov	t6, r5
	je	x1, x4, .LBB172_71
	jmp	.LBB172_73
.LBB172_73:                             // %.loopexit24
                                        //   in Loop: Header=BB172_59 Depth=1
	add	t5, t6
add	t5, 1
	jmp	.LBB172_59
.LBB172_74:                             // %.loopexit22
	mov	x8, [rsp+256]
	mov	x7, [rsp+257]
	mov	x6, [rsp+258]
	mov	x5, [rsp+259]
	mov	x4, [rsp+260]
	mov	x3, [rsp+261]
	mov	x2, [rsp+262]
	mov	x1, [rsp+263]
	mov	x0, [rsp+264]
add	rsp, 265
	ret
// -- End function
// -- Begin function strstr
strstr:                                 // @strstr
// %bb.0:
sub	rsp, 16
	mov	r2, r1
	mov	r3, r2
	rem	r3, 2
	mul	r3, 255
	mov	r5, r2
	rem	r5, 4
add	r3, 1
	mov	r4, r5
	div	r4, 2
	div	r1, 4
	mov	r1, [r1]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	div	r1, r4
	rem	r1, 256
	mov	rax, r0
	jz	r1, .LBB173_79
	jmp	.LBB173_1
.LBB173_1:
	mov	r7, r2
add	r7, 1
	mov	r4, r7
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r6, r7
	rem	r6, 4
	div	r6, 2
	mov	r3, r7
	div	r3, 4
	mov	r3, [r3]
	mul	r6, 65535
add	r6, 1
	mul	r6, r4
	div	r3, r6
	rem	r3, 256
	jnz	r3, .LBB173_3
	jmp	.LBB173_2
.LBB173_2:
	rem	r1, 256
	mov	r2, r1
	div	r2, 128
	rem	r2, 2
	mul	r2, 128
	add	r2, r2
	sub	r1, r2
	call	strchr
	jmp	.LBB173_79
.LBB173_3:
	mov	r4, r2
add	r4, 2
	mov	r6, r4
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	t0, r4
	rem	t0, 4
	div	t0, 2
	div	r4, 4
	mov	r4, [r4]
	mul	t0, 65535
add	t0, 1
	mul	t0, r6
	div	r4, t0
	rem	r4, 256
	jnz	r4, .LBB173_9
	jmp	.LBB173_4
.LBB173_4:
	mov	r2, r0
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r5, r0
	rem	r5, 4
	div	r5, 2
	mov	r4, r0
	div	r4, 4
	mov	r4, [r4]
	mul	r5, 65535
add	r5, 1
	mul	r5, r2
	div	r4, r5
	rem	r4, 256
	mov	rax, 0
	jz	r4, .LBB173_79
	jmp	.LBB173_5
.LBB173_5:                              // %.preheader.preheader
	rem	r1, 256
	mul	r1, 65536
	rem	r3, 256
	add	r3, r1
add	r0, -2
	mov	r1, 0
	mov	r2, r0
.LBB173_6:                              // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	rem	r4, 256
	mul	r1, 65536
	add	r1, r4
add	r2, 1
	je	r3, r1, .LBB173_8
	jmp	.LBB173_7
.LBB173_7:                              // %.preheader
                                        //   in Loop: Header=BB173_6 Depth=1
add	r0, 3
	mov	r5, r0
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r0
	rem	r6, 4
	div	r6, 2
	div	r0, 4
	mov	r4, [r0]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r4, r6
	rem	r4, 256
	mov	r5, r4
	rem	r5, 256
	mov	r0, r2
	jnz	r5, .LBB173_6
	jmp	.LBB173_8
.LBB173_8:
	inline execute store success score rax vm_regs if score r3 vm_regs = r1 vm_regs
	mul	rax, r2
	jmp	.LBB173_79
.LBB173_9:
	mov	r6, r2
add	r6, 3
	mov	t0, r6
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r6
	rem	t1, 4
	div	t1, 2
	div	r6, 4
	mov	r6, [r6]
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	div	r6, t1
	rem	r6, 256
	jnz	r6, .LBB173_15
	jmp	.LBB173_10
.LBB173_10:
	mov	r5, r0
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r0
	rem	r6, 4
	div	r6, 2
	mov	r2, r0
	div	r2, 4
	mov	r2, [r2]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r2, r6
	rem	r2, 256
	mov	rax, 0
	jz	r2, .LBB173_79
	jmp	.LBB173_11
.LBB173_11:                             // %.preheader22.preheader
	mul	r1, 16777216
	rem	r3, 256
	mul	r3, 65536
	add	r3, r1
	rem	r4, 256
	mul	r4, 256
	add	r4, r3
add	r0, -3
	mov	r1, 0
	mov	r3, r0
.LBB173_12:                             // %.preheader22
                                        // =>This Inner Loop Header: Depth=1
	rem	r2, 256
	add	r1, r2
	mul	r1, 256
add	r3, 1
	je	r4, r1, .LBB173_14
	jmp	.LBB173_13
.LBB173_13:                             // %.preheader22
                                        //   in Loop: Header=BB173_12 Depth=1
add	r0, 4
	mov	r5, r0
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r0
	rem	r6, 4
	div	r6, 2
	div	r0, 4
	mov	r2, [r0]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r2, r6
	rem	r2, 256
	mov	r5, r2
	rem	r5, 256
	mov	r0, r3
	jnz	r5, .LBB173_12
	jmp	.LBB173_14
.LBB173_14:
	inline execute store success score rax vm_regs if score r4 vm_regs = r1 vm_regs
	mul	rax, r3
	jmp	.LBB173_79
.LBB173_15:
	mov	t0, r2
add	t0, 4
	mov	t1, t0
	rem	t1, 2
	mul	t1, 255
add	t1, 1
	mov	t2, t0
	rem	t2, 4
	div	t2, 2
	div	t0, 4
	mov	t0, [t0]
	mul	t2, 65535
add	t2, 1
	mul	t2, t1
	div	t0, t2
	rem	t0, 256
	jnz	t0, .LBB173_21
	jmp	.LBB173_16
.LBB173_16:
	mov	r5, r0
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r7, r0
	rem	r7, 4
	div	r7, 2
	mov	r2, r0
	div	r2, 4
	mov	r2, [r2]
	mul	r7, 65535
add	r7, 1
	mul	r7, r5
	div	r2, r7
	rem	r2, 256
	mov	rax, 0
	jz	r2, .LBB173_79
	jmp	.LBB173_17
.LBB173_17:                             // %.preheader23.preheader
	mul	r1, 16777216
	rem	r3, 256
	mul	r3, 65536
	add	r3, r1
	rem	r4, 256
	mul	r4, 256
	add	r4, r3
	rem	r6, 256
	add	r6, r4
add	r0, -4
	mov	r1, 0
.LBB173_18:                             // %.preheader23
                                        // =>This Inner Loop Header: Depth=1
	rem	r2, 256
	mul	r1, 256
	mov	r3, r0
add	r3, 5
	add	r1, r2
	mov	r4, r3
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r3
	rem	r5, 4
	div	r5, 2
	div	r3, 4
	mov	r2, [r3]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	r2, r5
	rem	r2, 256
add	r0, 1
	jz	r2, .LBB173_20
	jmp	.LBB173_19
.LBB173_19:                             // %.preheader23
                                        //   in Loop: Header=BB173_18 Depth=1
	jne	r6, r1, .LBB173_18
	jmp	.LBB173_20
.LBB173_20:
	inline execute store success score rax vm_regs if score r6 vm_regs = r1 vm_regs
	mul	rax, r0
	jmp	.LBB173_79
.LBB173_21:
	mov	r1, r2
	jz	r5, .LBB173_25
	jmp	.LBB173_22
.LBB173_22:                             // %.preheader1.i.preheader
	mov	r3, r2
	mov	r1, r7
	jmp	.LBB173_24
.LBB173_23:                             //   in Loop: Header=BB173_24 Depth=1
	mov	r4, r1
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r1
	rem	r5, 4
	div	r5, 2
	mov	r6, r1
	div	r6, 4
	mov	r6, [r6]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	r6, r5
	rem	r6, 256
add	r1, 1
	jz	r6, .LBB173_29
	jmp	.LBB173_24
.LBB173_24:                             // %.preheader1.i
                                        // =>This Inner Loop Header: Depth=1
add	r3, 1
	mov	r4, r3
	rem	r4, 4
	jnz	r4, .LBB173_23
	jmp	.LBB173_25
.LBB173_25:                             // %.loopexit.i.preheader
	mov	r4, r1
add	r4, -1
.LBB173_26:                             // %.loopexit.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r3, r1
	div	r3, 4
	mov	r5, [r3]
	mov	r3, r4
	mov	r6, r5
	rem	r6, 256
	mov	r7, r5
	div	r7, 256
	rem	r7, 256
	mov	t0, r5
	div	t0, 65536
	rem	t0, 256
	div	r5, 16777216
	rem	r5, 256
	mul	r5, r6
	mul	r5, r7
	mul	r5, t0
add	r1, 4
add	r4, 4
	jnz	r5, .LBB173_26
	jmp	.LBB173_27
.LBB173_27:                             // %.preheader.i.preheader
	mov	r4, -4
.LBB173_28:                             // %.preheader.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r5, r1
	add	r5, r4
	mov	r6, r5
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r5
	rem	r7, 4
	div	r7, 2
	div	r5, 4
	mov	r5, [r5]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	div	r5, r7
	rem	r5, 256
add	r3, 1
add	r4, 1
	jnz	r5, .LBB173_28
	jmp	.LBB173_29
.LBB173_29:                             // %strlen.exit
	sub	r3, r2
	mov	r1, r3
	div	r1, 512
	rem	r1, 2
	mul	r1, 512
	mov	r4, r3
	sub	r4, r1
add	r4, 512
	mov	r1, r0
	add	r1, r4
	mov	r5, 0
.LBB173_30:                             // =>This Inner Loop Header: Depth=1
	mov	r6, r0
	add	r6, r5
	mov	r7, r6
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r6
	rem	t0, 4
	div	t0, 2
	mov	t1, r6
	div	t1, 4
	mov	t1, [t1]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	div	t1, t0
	rem	t1, 256
	jz	t1, .LBB173_32
	jmp	.LBB173_31
.LBB173_31:                             //   in Loop: Header=BB173_30 Depth=1
add	r5, 1
	je	r4, r5, .LBB173_33
	jmp	.LBB173_30
.LBB173_32:                             // %.strnlen.exit_crit_edge
	mov	r1, r6
.LBB173_33:                             // %strnlen.exit
	sub	r1, r0
	mov	r5, r1
add	r5, -2147483648
	mov	r4, r3
add	r4, -2147483648
	mov	rax, 0
	jl	r5, r4, .LBB173_79
	jmp	.LBB173_34
.LBB173_34:
	mov	r5, -2147483394
	jg	r4, r5, .LBB173_78
	jmp	.LBB173_35
.LBB173_35:
	add	r1, r0
	mov	r7, r3
	mov	r6, rsp
	mul	r6, 4
add	r7, 1
	mov	t1, r6
	rem	t1, 4
	mov	t0, 64
	mov	r5, r7
	rem	r5, 256
	jz	t1, .LBB173_40
	jmp	.LBB173_36
.LBB173_36:
	mov	t0, rsp
	mul	t0, 4
	mov	t1, t0
	rem	t1, 4
	mov	r6, rsp
	mul	r6, 4
add	r6, 1
	mov	t2, t0
	rem	t2, 2
	mul	t2, 255
add	t2, 1
	mov	t3, t1
	div	t0, 4
	mov	t4, [t0]
	div	t3, 2
	mul	t3, 65535
add	t3, 1
	mul	t3, t2
	mov	t2, t4
	div	t2, t3
	rem	t2, 256
	mov	t5, r5
	sub	t5, t2
	mul	t5, t3
	add	t5, t4
	mov	[t0], t5
	mov	t2, 3
	mov	t0, 63
	je	t1, t2, .LBB173_40
	jmp	.LBB173_37
.LBB173_37:
	mov	r6, rsp
	mul	r6, 4
add	r6, 2
	mov	t0, rsp
	mul	t0, 4
add	t0, 1
	mov	t2, t0
	rem	t2, 2
	mul	t2, 255
add	t2, 1
	mov	t3, t0
	rem	t3, 4
	div	t0, 4
	mov	t4, [t0]
	div	t3, 2
	mul	t3, 65535
add	t3, 1
	mul	t3, t2
	mov	t2, t4
	div	t2, t3
	rem	t2, 256
	mov	t5, r5
	sub	t5, t2
	mul	t5, t3
	add	t5, t4
	mov	[t0], t5
	mov	t2, 2
	mov	t0, 62
	je	t1, t2, .LBB173_40
	jmp	.LBB173_38
.LBB173_38:
	mov	r6, rsp
	mul	r6, 4
add	r6, 3
	mov	t0, rsp
	mul	t0, 4
add	t0, 2
	mov	t2, t0
	rem	t2, 2
	mul	t2, 255
add	t2, 1
	mov	t3, t0
	rem	t3, 4
	div	t0, 4
	mov	t4, [t0]
	div	t3, 2
	mul	t3, 65535
add	t3, 1
	mul	t3, t2
	mov	t2, t4
	div	t2, t3
	rem	t2, 256
	mov	t5, r5
	sub	t5, t2
	mul	t5, t3
	add	t5, t4
	mov	[t0], t5
	mov	t2, 1
	mov	t0, 61
	je	t1, t2, .LBB173_40
	jmp	.LBB173_39
.LBB173_39:
	mov	r6, rsp
	mul	r6, 4
add	r6, 4
	mov	t0, rsp
	mul	t0, 4
add	t0, 3
	mov	t1, t0
	rem	t1, 2
	mul	t1, 255
add	t1, 1
	mov	t2, t0
	rem	t2, 4
	div	t0, 4
	mov	t3, [t0]
	div	t2, 2
	mul	t2, 65535
add	t2, 1
	mul	t2, t1
	mov	t1, t3
	div	t1, t2
	rem	t1, 256
	mov	t4, r5
	sub	t4, t1
	mul	t4, t2
	add	t4, t3
	mov	[t0], t4
	mov	t0, 60
.LBB173_40:                             // %.preheader.i16.preheader
	sub	r1, r3
	mul	r7, 16843009
	mov	t1, -2147483633
	jmp	.LBB173_43
.LBB173_41:
	mov	t1, t0
add	t1, 16
	mov	t2, 20
	jl	t1, t2, .LBB173_45
	jmp	.LBB173_42
.LBB173_42:                             // %.preheader175.preheader
	mov	t1, -2147483645
	mov	t2, r6
	mov	t3, t0
	jmp	.LBB173_44
.LBB173_43:                             // %.preheader.i16
                                        // =>This Inner Loop Header: Depth=1
	mov	t2, t0
	mov	t3, r6
add	t3, 4
	mov	t4, r6
	div	t4, 4
	mov	[t4], r7
	mov	t4, r6
add	t4, 8
	div	t3, 4
	mov	[t3], r7
	mov	t3, r6
add	t3, 12
	div	t4, 4
	mov	[t4], r7
add	r6, 16
	div	t3, 4
	mov	[t3], r7
add	t2, 2147483632
add	t0, -16
	jg	t2, t1, .LBB173_43
	jmp	.LBB173_41
.LBB173_44:                             // %.preheader175
                                        // =>This Inner Loop Header: Depth=1
add	r6, 4
	div	t2, 4
add	t0, -4
	mov	t4, t3
add	t4, 2147483644
	mov	[t2], r7
	mov	t2, r6
	mov	t3, t0
	jg	t4, t1, .LBB173_44
	jmp	.LBB173_45
.LBB173_45:                             // %.loopexit5.i
	jz	t0, .LBB173_48
	jmp	.LBB173_46
.LBB173_46:
	mov	r7, r6
.LBB173_47:                             // =>This Inner Loop Header: Depth=1
add	t0, -1
add	r7, 1
	mov	t1, r6
	rem	t1, 2
	mul	t1, 255
add	t1, 1
	mov	t2, r6
	rem	t2, 4
	div	r6, 4
	mov	t3, [r6]
	div	t2, 2
	mul	t2, 65535
add	t2, 1
	mul	t2, t1
	mov	t1, t3
	div	t1, t2
	rem	t1, 256
	mov	t4, r5
	sub	t4, t1
	mul	t4, t2
	add	t4, t3
	mov	[r6], t4
	mov	r6, r7
	jnz	t0, .LBB173_47
	jmp	.LBB173_48
.LBB173_48:                             // %memset.exit
	jz	r3, .LBB173_51
	jmp	.LBB173_49
.LBB173_49:                             // %.preheader27.preheader
	mov	r5, r2
	mov	r6, r3
.LBB173_50:                             // %.preheader27
                                        // =>This Inner Loop Header: Depth=1
	mov	r7, r5
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r5
	rem	t0, 4
	div	t0, 2
	mov	t1, r5
	div	t1, 4
	mov	t1, [t1]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	div	t1, t0
	rem	t1, 256
	rem	t1, 64
	mov	r7, rsp
	mul	r7, 4
	add	r7, t1
	mov	t0, r7
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r7
	rem	t1, 4
	div	t1, 2
	div	r7, 4
	mov	t2, [r7]
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	mov	t0, r6
	rem	t0, 256
	mov	t3, t2
	div	t3, t1
	rem	t3, 256
	sub	t0, t3
	mul	t0, t1
	add	t0, t2
	mov	[r7], t0
add	r6, -1
add	r5, 1
	jnz	r6, .LBB173_50
	jmp	.LBB173_51
.LBB173_51:                             // %.loopexit28
	mov	r5, 2047
	mov	r6, -2147483644
	mov	r7, -2147483645
.LBB173_52:                             // =>This Loop Header: Depth=1
                                        //     Child Loop BB173_61 Depth 2
                                        //       Child Loop BB173_63 Depth 3
                                        //       Child Loop BB173_68 Depth 3
                                        //     Child Loop BB173_57 Depth 2
                                        //       Child Loop BB173_58 Depth 3
                                        //     Child Loop BB173_74 Depth 2
add	r0, -1
	mov	t0, r0
	add	t0, r3
	mov	t1, t0
	rem	t1, 2
	mul	t1, 255
add	t1, 1
	mov	t2, t0
	rem	t2, 4
	div	t2, 2
	div	t0, 4
	mov	t0, [t0]
	mul	t2, 65535
add	t2, 1
	mul	t2, t1
	div	t0, t2
	rem	t0, 256
	rem	t0, 64
	mov	t1, rsp
	mul	t1, 4
	add	t1, t0
	mov	t0, t1
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t2, t1
	rem	t2, 4
	div	t2, 2
	div	t1, 4
	mov	rax, [t1]
	mul	t2, 65535
add	t2, 1
	mul	t2, t0
	div	rax, t2
	rem	rax, 256
	add	rax, r0
	mov	t0, rax
add	t0, -2147483648
	mov	r0, r1
add	r0, -2147483648
	jg	t0, r0, .LBB173_71
	jmp	.LBB173_53
.LBB173_53:                             // %.preheader24
                                        //   in Loop: Header=BB173_52 Depth=1
	jl	r4, r6, .LBB173_55
	jmp	.LBB173_54
.LBB173_54:                             // %.preheader24.split.preheader
                                        //   in Loop: Header=BB173_52 Depth=1
	jmp	.LBB173_61
.LBB173_55:                             // %.preheader24.split.us
                                        //   in Loop: Header=BB173_52 Depth=1
	jz	r3, .LBB173_77
	jmp	.LBB173_56
.LBB173_56:                             // %.loopexit8.i.us.preheader
                                        //   in Loop: Header=BB173_52 Depth=1
.LBB173_57:                             // %.loopexit8.i.us
                                        //   Parent Loop BB173_52 Depth=1
                                        // =>  This Loop Header: Depth=2
                                        //       Child Loop BB173_58 Depth 3
	mov	t0, 0
.LBB173_58:                             //   Parent Loop BB173_52 Depth=1
                                        //     Parent Loop BB173_57 Depth=2
                                        // =>    This Inner Loop Header: Depth=3
	mov	t1, r2
	mov	t2, rax
	add	t2, t0
	add	t1, t0
	mov	t3, t2
	rem	t3, 2
	mul	t3, 255
add	t3, 1
	mov	t4, t2
	rem	t4, 4
	div	t4, 2
	div	t2, 4
	mov	t2, [t2]
	mul	t4, 65535
add	t4, 1
	mul	t4, t3
	div	t2, t4
	rem	t2, 256
	mov	t3, t1
	rem	t3, 2
	mul	t3, 255
add	t3, 1
	mov	t4, t1
	rem	t4, 4
	div	t4, 2
	div	t1, 4
	mov	t1, [t1]
	mul	t4, 65535
add	t4, 1
	mul	t4, t3
	div	t1, t4
	rem	t1, 256
	je	t2, t1, .LBB173_60
	jmp	.LBB173_59
.LBB173_59:                             // %memcmp.exit.us
                                        //   in Loop: Header=BB173_57 Depth=2
	mov	t0, rax
	add	t0, r3
	mov	t1, t0
	rem	t1, 2
	mul	t1, 255
add	t1, 1
	mov	t2, t0
	rem	t2, 4
	div	t2, 2
	div	t0, 4
	mov	t0, [t0]
	mul	t2, 65535
add	t2, 1
	mul	t2, t1
	div	t0, t2
	rem	t0, 256
	rem	t0, 64
	mov	t1, rsp
	mul	t1, 4
	add	t1, t0
	mov	t0, t1
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t2, t1
	rem	t2, 4
	div	t2, 2
	div	t1, 4
	mov	t1, [t1]
	mul	t2, 65535
add	t2, 1
	mul	t2, t0
	div	t1, t2
	rem	t1, 256
	add	rax, t1
	mov	t0, rax
add	t0, -2147483648
	jg	t0, r0, .LBB173_71
	jmp	.LBB173_57
.LBB173_60:                             //   in Loop: Header=BB173_58 Depth=3
add	t0, 1
	je	r3, t0, .LBB173_77
	jmp	.LBB173_58
.LBB173_61:                             // %.preheader24.split
                                        //   Parent Loop BB173_52 Depth=1
                                        // =>  This Loop Header: Depth=2
                                        //       Child Loop BB173_63 Depth 3
                                        //       Child Loop BB173_68 Depth 3
	mov	t0, rax
	mov	t4, t0
	mov	t5, r2
	call	__mcasm_and_255
	mov	t1, rax
	mov	rax, t0
	mov	t3, rax
	add	t3, r2
	sub	t3, t1
	rem	t3, 4
	mov	t1, r3
	mov	t0, r2
	mov	t2, rax
	jnz	t3, .LBB173_67
	jmp	.LBB173_62
.LBB173_62:                             // %.preheader.i19.preheader
                                        //   in Loop: Header=BB173_61 Depth=2
	mov	t3, 0
	mov	t4, r3
.LBB173_63:                             // %.preheader.i19
                                        //   Parent Loop BB173_52 Depth=1
                                        //     Parent Loop BB173_61 Depth=2
                                        // =>    This Inner Loop Header: Depth=3
	mov	t0, r2
	mov	t2, rax
	add	t2, t3
	add	t0, t3
	mov	t1, t2
	div	t1, 4
	mov	t1, [t1]
	mov	t5, t0
	div	t5, 4
	mov	t5, [t5]
	jne	t1, t5, .LBB173_66
	jmp	.LBB173_64
.LBB173_64:                             //   in Loop: Header=BB173_63 Depth=3
	mov	t1, t4
add	t1, -4
	mov	t0, t4
add	t0, 2147483644
add	t3, 4
	mov	t4, t1
	jg	t0, r7, .LBB173_63
	jmp	.LBB173_65
.LBB173_65:                             // %.loopexit8.i.loopexit
                                        //   in Loop: Header=BB173_61 Depth=2
	mov	t0, r2
	add	t0, t3
	add	t3, rax
	mov	t2, t3
	jz	t1, .LBB173_77
	jmp	.LBB173_67
.LBB173_66:                             // %.loopexit7.i17.preheader.loopexit
                                        //   in Loop: Header=BB173_61 Depth=2
	mov	t1, t4
.LBB173_67:                             // %.loopexit7.i17.preheader
                                        //   in Loop: Header=BB173_61 Depth=2
.LBB173_68:                             // %.loopexit7.i17
                                        //   Parent Loop BB173_52 Depth=1
                                        //     Parent Loop BB173_61 Depth=2
                                        // =>    This Inner Loop Header: Depth=3
	mov	t3, t2
	rem	t3, 2
	mul	t3, 255
add	t3, 1
	mov	t4, t2
	rem	t4, 4
	div	t4, 2
	mov	t5, t2
	div	t5, 4
	mov	t5, [t5]
	mul	t4, 65535
add	t4, 1
	mul	t4, t3
	div	t5, t4
	mov	t3, t0
	rem	t3, 2
	mul	t3, 255
add	t3, 1
	mov	t4, t0
	rem	t4, 4
	div	t4, 2
	mul	t4, 65535
	mov	t6, t0
	div	t6, 4
	mov	t6, [t6]
add	t4, 1
	mul	t4, t3
	rem	t5, 256
	div	t6, t4
	rem	t6, 256
	jne	t5, t6, .LBB173_70
	jmp	.LBB173_69
.LBB173_69:                             //   in Loop: Header=BB173_68 Depth=3
add	t1, -1
add	t2, 1
add	t0, 1
	jz	t1, .LBB173_77
	jmp	.LBB173_68
.LBB173_70:                             // %memcmp.exit
                                        //   in Loop: Header=BB173_61 Depth=2
	mov	t0, rax
	add	t0, r3
	mov	t1, t0
	rem	t1, 2
	mul	t1, 255
add	t1, 1
	mov	t2, t0
	rem	t2, 4
	div	t2, 2
	div	t0, 4
	mov	t0, [t0]
	mul	t2, 65535
add	t2, 1
	mul	t2, t1
	div	t0, t2
	rem	t0, 256
	rem	t0, 64
	mov	t1, rsp
	mul	t1, 4
	add	t1, t0
	mov	t0, t1
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t2, t1
	rem	t2, 4
	div	t2, 2
	div	t1, 4
	mov	t1, [t1]
	mul	t2, 65535
add	t2, 1
	mul	t2, t0
	div	t1, t2
	rem	t1, 256
	add	rax, t1
	mov	t0, rax
add	t0, -2147483648
	jle	t0, r0, .LBB173_61
	jmp	.LBB173_71
.LBB173_71:                             // %.loopexit
                                        //   in Loop: Header=BB173_52 Depth=1
	mov	t0, r1
	add	t0, r3
	mov	r0, t0
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	t1, t0
	rem	t1, 4
	div	t1, 2
	mov	t2, t0
	div	t2, 4
	mov	t2, [t2]
	mul	t1, 65535
add	t1, 1
	mul	t1, r0
	mov	r0, rax
	div	t2, t1
	rem	t2, 256
	mov	rax, 0
	jz	t2, .LBB173_77
	jmp	.LBB173_72
.LBB173_72:                             //   in Loop: Header=BB173_52 Depth=1
	mov	t1, t0
add	t1, 2048
	mov	t2, 0
	jmp	.LBB173_74
.LBB173_73:                             // %thread-pre-split
                                        //   in Loop: Header=BB173_74 Depth=2
add	t2, 1
	mov	t3, t2
	add	t3, t0
	mov	t4, t3
	rem	t4, 2
	mul	t4, 255
add	t4, 1
	mov	t5, t3
	rem	t5, 4
	div	t5, 2
	mov	t6, t3
	div	t6, 4
	mov	t6, [t6]
	mul	t5, 65535
add	t5, 1
	mul	t5, t4
	div	t6, t5
	rem	t6, 256
	jz	t6, .LBB173_75
	jmp	.LBB173_74
.LBB173_74:                             //   Parent Loop BB173_52 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	je	t2, r5, .LBB173_76
	jmp	.LBB173_73
.LBB173_75:                             // %thread-pre-split.strnlen.exit21_crit_edge
                                        //   in Loop: Header=BB173_52 Depth=1
	mov	t1, t3
.LBB173_76:                             // %strnlen.exit21
                                        //   in Loop: Header=BB173_52 Depth=1
	sub	t1, t0
	add	r1, t1
	mov	t0, r1
add	t0, -2147483648
	mov	t1, r0
add	t1, -2147483648
	mov	rax, 0
	jle	t1, t0, .LBB173_52
	jmp	.LBB173_77
.LBB173_77:                             // %memcmp.exit.thread
	jmp	.LBB173_79
.LBB173_78:
	call	two_way_long_needle.66
.LBB173_79:
add	rsp, 16
	ret
// -- End function
// -- Begin function strtok
strtok:                                 // @strtok
// %bb.0:
	jnz	r0, .LBB174_2
	jmp	.LBB174_1
.LBB174_1:
	mov	r0, mcasm_static_9f7490340406cb593dc78d71194c1f96
	mov	r0, [r0]
	mov	rax, 0
	jz	r0, .LBB174_14
	jmp	.LBB174_2
.LBB174_2:                              // %.preheader7.i.preheader
.LBB174_3:                              // %.preheader7.i
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB174_4 Depth 2
	mov	r2, r0
	mov	r3, r2
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r5, r2
	rem	r5, 4
	div	r5, 2
	mul	r5, 65535
	mov	r4, r2
	div	r4, 4
	mov	r4, [r4]
add	r5, 1
	mul	r5, r3
add	r0, 1
	div	r4, r5
	rem	r4, 256
	rem	r4, 256
	mov	r3, r1
.LBB174_4:                              //   Parent Loop BB174_3 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r6, r3
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r3
	rem	r7, 4
	div	r7, 2
	mov	r5, r3
	div	r5, 4
	mov	r5, [r5]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	div	r5, r7
	rem	r5, 256
	jz	r5, .LBB174_6
	jmp	.LBB174_5
.LBB174_5:                              //   in Loop: Header=BB174_4 Depth=2
	rem	r5, 256
add	r3, 1
	je	r4, r5, .LBB174_3
	jmp	.LBB174_4
.LBB174_6:                              // %.loopexit.i
	mov	r3, 0
	mov	rax, 0
	jz	r4, .LBB174_13
	jmp	.LBB174_7
.LBB174_7:                              // %.preheader.i.preheader
.LBB174_8:                              // %.preheader.i
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB174_9 Depth 2
	mov	r4, r0
add	r0, 1
	mov	r7, r4
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	r5, r4
	rem	r5, 4
	div	r5, 2
	div	r4, 4
	mov	r6, [r4]
	mul	r5, 65535
add	r5, 1
	mul	r5, r7
	div	r6, r5
	rem	r6, 256
	rem	r6, 256
	mov	r7, r1
.LBB174_9:                              //   Parent Loop BB174_8 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	t1, r7
	rem	t1, 2
	mul	t1, 255
add	t1, 1
	mov	t2, r7
	rem	t2, 4
	div	t2, 2
	mov	t0, r7
	div	t0, 4
	mov	t0, [t0]
	mul	t2, 65535
add	t2, 1
	mul	t2, t1
	div	t0, t2
	rem	t0, 256
	jne	t0, r6, .LBB174_12
	jmp	.LBB174_10
.LBB174_10:
	mov	rax, r2
	jz	r6, .LBB174_13
	jmp	.LBB174_11
.LBB174_11:
	mov	r1, [r4]
	mov	r3, 0
	mov	r6, r1
	div	r6, r5
	rem	r6, 256
	sub	r3, r6
	mul	r3, r5
	add	r3, r1
	mov	[r4], r3
	mov	r3, r0
	mov	rax, r2
	jmp	.LBB174_13
.LBB174_12:                             //   in Loop: Header=BB174_9 Depth=2
	rem	t0, 256
add	r7, 1
	jz	t0, .LBB174_8
	jmp	.LBB174_9
.LBB174_13:                             // %__strtok_r.exit.sink.split
	mov	r0, mcasm_static_9f7490340406cb593dc78d71194c1f96
	mov	[r0], r3
.LBB174_14:                             // %__strtok_r.exit
	ret
// -- End function
// -- Begin function __strtok_r
__strtok_r:                             // @__strtok_r
// %bb.0:
	jnz	r0, .LBB175_2
	jmp	.LBB175_1
.LBB175_1:
	mov	r0, r2
	div	r0, 4
	mov	r0, [r0]
	mov	rax, 0
	jz	r0, .LBB175_20
	jmp	.LBB175_2
.LBB175_2:
	jz	r3, .LBB175_4
	jmp	.LBB175_3
.LBB175_3:                              // %.preheader7.preheader
	mov	r3, r0
	jmp	.LBB175_7
.LBB175_4:
	mov	r3, r0
	mov	r7, r0
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	r5, r0
	rem	r5, 4
	div	r5, 2
	mov	r6, r0
	div	r6, 4
	mov	r4, [r6]
	mul	r5, 65535
add	r5, 1
	mul	r5, r7
	div	r4, r5
	rem	r4, 256
add	r3, 1
	mov	r7, r4
	rem	r7, 256
	mov	t0, r1
.LBB175_5:                              // =>This Inner Loop Header: Depth=1
	mov	t2, t0
	rem	t2, 2
	mul	t2, 255
add	t2, 1
	mov	t3, t0
	rem	t3, 4
	div	t3, 2
	mov	t1, t0
	div	t1, 4
	mov	t1, [t1]
	mul	t3, 65535
add	t3, 1
	mul	t3, t2
	div	t1, t3
	rem	t1, 256
	jz	t1, .LBB175_11
	jmp	.LBB175_6
.LBB175_6:                              //   in Loop: Header=BB175_5 Depth=1
	rem	t1, 256
add	t0, 1
	je	r7, t1, .LBB175_10
	jmp	.LBB175_5
.LBB175_7:                              // %.preheader7
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB175_8 Depth 2
	mov	r0, r3
	mov	r5, r0
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r0
	rem	r6, 4
	div	r6, 2
	mov	r4, r0
	div	r4, 4
	mov	r4, [r4]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r4, r6
	rem	r4, 256
add	r3, 1
	mov	r5, r4
	rem	r5, 256
	mov	r6, r1
.LBB175_8:                              //   Parent Loop BB175_7 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	t0, r6
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r6
	rem	t1, 4
	div	t1, 2
	mov	r7, r6
	div	r7, 4
	mov	r7, [r7]
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	div	r7, t1
	rem	r7, 256
	jz	r7, .LBB175_11
	jmp	.LBB175_9
.LBB175_9:                              //   in Loop: Header=BB175_8 Depth=2
	rem	r7, 256
add	r6, 1
	je	r5, r7, .LBB175_7
	jmp	.LBB175_8
.LBB175_10:
	div	r2, 4
	mov	[r2], r3
	mov	r1, [r6]
	mov	r2, 0
	mov	r3, r1
	div	r3, r5
	rem	r3, 256
	sub	r2, r3
	mul	r2, r5
	add	r2, r1
	mov	[r6], r2
	mov	rax, r0
	jmp	.LBB175_20
.LBB175_11:                             // %.loopexit
	rem	r4, 256
	jz	r4, .LBB175_13
	jmp	.LBB175_12
.LBB175_12:                             // %.preheader.preheader
	jmp	.LBB175_14
.LBB175_13:
	div	r2, 4
	mov	[r2], 0
	mov	rax, 0
	jmp	.LBB175_20
.LBB175_14:                             // %.preheader
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB175_15 Depth 2
	mov	r4, r3
add	r3, 1
	mov	r7, r4
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	r5, r4
	rem	r5, 4
	div	r5, 2
	div	r4, 4
	mov	r6, [r4]
	mul	r5, 65535
add	r5, 1
	mul	r5, r7
	div	r6, r5
	rem	r6, 256
	rem	r6, 256
	mov	r7, r1
.LBB175_15:                             //   Parent Loop BB175_14 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	t1, r7
	rem	t1, 2
	mul	t1, 255
add	t1, 1
	mov	t2, r7
	rem	t2, 4
	div	t2, 2
	mov	t0, r7
	div	t0, 4
	mov	t0, [t0]
	mul	t2, 65535
add	t2, 1
	mul	t2, t1
	div	t0, t2
	rem	t0, 256
	jne	t0, r6, .LBB175_19
	jmp	.LBB175_16
.LBB175_16:
	mov	r1, 0
	jz	r6, .LBB175_18
	jmp	.LBB175_17
.LBB175_17:
	mov	r1, [r4]
	mov	r6, 0
	mov	r7, r1
	div	r7, r5
	rem	r7, 256
	sub	r6, r7
	mul	r6, r5
	add	r6, r1
	mov	[r4], r6
	mov	r1, r3
.LBB175_18:
	div	r2, 4
	mov	[r2], r1
	mov	rax, r0
	jmp	.LBB175_20
.LBB175_19:                             //   in Loop: Header=BB175_15 Depth=2
	rem	t0, 256
add	r7, 1
	jz	t0, .LBB175_14
	jmp	.LBB175_15
.LBB175_20:
	ret
// -- End function
// -- Begin function strtok_r
strtok_r:                               // @strtok_r
// %bb.0:
	div	r2, 4
	jnz	r0, .LBB176_2
	jmp	.LBB176_1
.LBB176_1:
	mov	r0, [r2]
	mov	rax, 0
	jz	r0, .LBB176_14
	jmp	.LBB176_2
.LBB176_2:                              // %.preheader31
.LBB176_3:                              // =>This Loop Header: Depth=1
                                        //     Child Loop BB176_4 Depth 2
	mov	r3, r0
	mov	r5, r3
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r3
	rem	r6, 4
	div	r6, 2
	mul	r6, 65535
	mov	r4, r3
	div	r4, 4
	mov	r4, [r4]
add	r6, 1
	mul	r6, r5
add	r0, 1
	div	r4, r6
	rem	r4, 256
	rem	r4, 256
	mov	r5, r1
.LBB176_4:                              //   Parent Loop BB176_3 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r7, r5
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r5
	rem	t0, 4
	div	t0, 2
	mov	r6, r5
	div	r6, 4
	mov	r6, [r6]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	div	r6, t0
	rem	r6, 256
	jz	r6, .LBB176_6
	jmp	.LBB176_5
.LBB176_5:                              //   in Loop: Header=BB176_4 Depth=2
	rem	r6, 256
add	r5, 1
	je	r4, r6, .LBB176_3
	jmp	.LBB176_4
.LBB176_6:
	mov	r5, 0
	mov	rax, 0
	jz	r4, .LBB176_13
	jmp	.LBB176_7
.LBB176_7:                              // %.preheader.preheader
.LBB176_8:                              // %.preheader
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB176_9 Depth 2
	mov	r4, r0
add	r0, 1
	mov	t0, r4
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	r6, r4
	rem	r6, 4
	div	r6, 2
	div	r4, 4
	mov	r7, [r4]
	mul	r6, 65535
add	r6, 1
	mul	r6, t0
	div	r7, r6
	rem	r7, 256
	rem	r7, 256
	mov	t0, r1
.LBB176_9:                              //   Parent Loop BB176_8 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	t2, t0
	rem	t2, 2
	mul	t2, 255
add	t2, 1
	mov	t3, t0
	rem	t3, 4
	div	t3, 2
	mov	t1, t0
	div	t1, 4
	mov	t1, [t1]
	mul	t3, 65535
add	t3, 1
	mul	t3, t2
	div	t1, t3
	rem	t1, 256
	jne	t1, r7, .LBB176_12
	jmp	.LBB176_10
.LBB176_10:
	mov	rax, r3
	jz	r7, .LBB176_13
	jmp	.LBB176_11
.LBB176_11:
	mov	r1, [r4]
	mov	r5, 0
	mov	r7, r1
	div	r7, r6
	rem	r7, 256
	sub	r5, r7
	mul	r5, r6
	add	r5, r1
	mov	[r4], r5
	mov	r5, r0
	mov	rax, r3
	jmp	.LBB176_13
.LBB176_12:                             //   in Loop: Header=BB176_9 Depth=2
	rem	t1, 256
add	t0, 1
	jz	t1, .LBB176_8
	jmp	.LBB176_9
.LBB176_13:
	mov	[r2], r5
.LBB176_14:
	ret
// -- End function
// -- Begin function mbrtoc16
mbrtoc16:                               // @mbrtoc16
// %bb.0:
	mov	rax, 0
                                        // implicit-def: $r3
	jz	r1, .LBB177_5
	jmp	.LBB177_1
.LBB177_1:
	mov	rax, -2
	jz	r2, .LBB177_7
	jmp	.LBB177_2
.LBB177_2:
	mov	r2, r1
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r4, r1
	rem	r4, 4
	div	r4, 2
	div	r1, 4
	mov	r3, [r1]
	mul	r4, 65535
add	r4, 1
	mul	r4, r2
	div	r3, r4
	rem	r3, 256
	mul	r3, 16777216
	div	r3, 16777216
	mov	rax, -1
	jg	r3, rax, .LBB177_4
	jmp	.LBB177_3
.LBB177_3:
	mov	r0, mcasm_static_ae1ee433e898fbebe332713895a0ca5e
	mov	[r0], 84
	jmp	.LBB177_7
.LBB177_4:
	inline execute store success score rax vm_regs unless score r3 vm_regs matches 0
.LBB177_5:                              // %mbrtowc.exit
	jz	r0, .LBB177_7
	jmp	.LBB177_6
.LBB177_6:
	rem	r3, 65536
	mov	r1, r0
	div	r1, 4
	mov	r2, [r1]
	rem	r0, 4
	div	r0, 2
	mul	r0, 65535
add	r0, 1
	mov	r4, r2
	div	r4, r0
	rem	r4, 65536
	sub	r3, r4
	mul	r3, r0
	add	r3, r2
	mov	[r1], r3
.LBB177_7:                              // %mbrtowc.exit.thread
	ret
// -- End function
// -- Begin function c16rtomb
c16rtomb:                               // @c16rtomb
// %bb.0:
	mov	rax, 1
	jz	r0, .LBB178_4
	jmp	.LBB178_1
.LBB178_1:
	mov	r2, r1
add	r2, -2147483648
	mov	r3, -2147483520
	jl	r2, r3, .LBB178_3
	jmp	.LBB178_2
.LBB178_2:
	mov	r0, mcasm_static_ae1ee433e898fbebe332713895a0ca5e
	mov	[r0], 84
	mov	rax, -1
	jmp	.LBB178_4
.LBB178_3:
	mov	r2, r0
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r0
	rem	r3, 4
	div	r3, 2
	div	r0, 4
	mov	r4, [r0]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	rem	r1, 256
	mov	r2, r4
	div	r2, r3
	rem	r2, 256
	sub	r1, r2
	mul	r1, r3
	add	r1, r4
	mov	[r0], r1
.LBB178_4:                              // %wcrtomb.exit
	ret
// -- End function
// -- Begin function mbrtoc32
mbrtoc32:                               // @mbrtoc32
// %bb.0:
	mov	rax, 0
                                        // implicit-def: $r3
	jz	r1, .LBB179_5
	jmp	.LBB179_1
.LBB179_1:
	mov	rax, -2
	jz	r2, .LBB179_7
	jmp	.LBB179_2
.LBB179_2:
	mov	r2, r1
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r4, r1
	rem	r4, 4
	div	r4, 2
	div	r1, 4
	mov	r3, [r1]
	mul	r4, 65535
add	r4, 1
	mul	r4, r2
	div	r3, r4
	rem	r3, 256
	mul	r3, 16777216
	div	r3, 16777216
	mov	rax, -1
	jg	r3, rax, .LBB179_4
	jmp	.LBB179_3
.LBB179_3:
	mov	r0, mcasm_static_ae1ee433e898fbebe332713895a0ca5e
	mov	[r0], 84
	jmp	.LBB179_7
.LBB179_4:
	inline execute store success score rax vm_regs unless score r3 vm_regs matches 0
.LBB179_5:                              // %mbrtowc.exit
	jz	r0, .LBB179_7
	jmp	.LBB179_6
.LBB179_6:
	div	r0, 4
	mov	[r0], r3
.LBB179_7:                              // %mbrtowc.exit.thread
	ret
// -- End function
// -- Begin function c32rtomb
c32rtomb:                               // @c32rtomb
// %bb.0:
	mov	rax, 1
	jz	r0, .LBB180_4
	jmp	.LBB180_1
.LBB180_1:
	mov	r2, r1
add	r2, -2147483648
	mov	r3, -2147483520
	jl	r2, r3, .LBB180_3
	jmp	.LBB180_2
.LBB180_2:
	mov	r0, mcasm_static_ae1ee433e898fbebe332713895a0ca5e
	mov	[r0], 84
	mov	rax, -1
	jmp	.LBB180_4
.LBB180_3:
	mov	r2, r0
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r0
	rem	r3, 4
	div	r3, 2
	div	r0, 4
	mov	r4, [r0]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	rem	r1, 256
	mov	r2, r4
	div	r2, r3
	rem	r2, 256
	sub	r1, r2
	mul	r1, r3
	add	r1, r4
	mov	[r0], r1
.LBB180_4:                              // %wcrtomb.exit
	ret
// -- End function
// -- Begin function btowc
btowc:                                  // @btowc
// %bb.0:
	mov	r1, r0
add	r1, -2147483648
	mov	r2, -2147483521
	mov	rax, -1
	jg	r1, r2, .LBB181_2
	jmp	.LBB181_1
.LBB181_1:
	mov	rax, r0
.LBB181_2:
	ret
// -- End function
// -- Begin function wctob
wctob:                                  // @wctob
// %bb.0:
	mov	r1, r0
add	r1, -2147483648
	mov	r2, -2147483521
	mov	rax, -1
	jg	r1, r2, .LBB182_2
	jmp	.LBB182_1
.LBB182_1:
	mov	rax, r0
.LBB182_2:
	ret
// -- End function
// -- Begin function mbsinit
mbsinit:                                // @mbsinit
// %bb.0:
	mov	rax, 1
	jz	r0, .LBB183_2
	jmp	.LBB183_1
.LBB183_1:
	div	r0, 4
	mov	r0, [r0]
	inline execute store success score rax vm_regs if score r0 vm_regs matches 0
.LBB183_2:
	ret
// -- End function
// -- Begin function mbrtowc
mbrtowc:                                // @mbrtowc
// %bb.0:
	mov	rax, 0
	jz	r1, .LBB184_7
	jmp	.LBB184_1
.LBB184_1:
	mov	rax, -2
	jz	r2, .LBB184_7
	jmp	.LBB184_2
.LBB184_2:
	mov	r2, r1
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r1
	rem	r3, 4
	div	r3, 2
	div	r1, 4
	mov	r1, [r1]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	div	r1, r3
	rem	r1, 256
	mov	r3, r1
	div	r3, 128
	rem	r3, 2
	mul	r3, 128
	add	r3, r3
	mov	r2, r1
	sub	r2, r3
	mov	rax, -1
	jg	r2, rax, .LBB184_4
	jmp	.LBB184_3
.LBB184_3:
	mov	r0, mcasm_static_ae1ee433e898fbebe332713895a0ca5e
	mov	[r0], 84
	jmp	.LBB184_7
.LBB184_4:
	jz	r0, .LBB184_6
	jmp	.LBB184_5
.LBB184_5:
	div	r0, 4
	mov	[r0], r1
.LBB184_6:
	rem	r2, 256
	inline execute store success score rax vm_regs unless score r2 vm_regs matches 0
.LBB184_7:
	ret
// -- End function
// -- Begin function mbrlen
mbrlen:                                 // @mbrlen
// %bb.0:
	mov	rax, 0
	jz	r0, .LBB185_5
	jmp	.LBB185_1
.LBB185_1:
	mov	rax, -2
	jz	r1, .LBB185_5
	jmp	.LBB185_2
.LBB185_2:
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, r0
	rem	r2, 4
	div	r2, 2
	div	r0, 4
	mov	r0, [r0]
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	div	r0, r2
	rem	r0, 256
	mul	r0, 16777216
	div	r0, 16777216
	mov	rax, -1
	jg	r0, rax, .LBB185_4
	jmp	.LBB185_3
.LBB185_3:
	mov	r0, mcasm_static_ae1ee433e898fbebe332713895a0ca5e
	mov	[r0], 84
	jmp	.LBB185_5
.LBB185_4:
	inline execute store success score rax vm_regs unless score r0 vm_regs matches 0
.LBB185_5:
	ret
// -- End function
// -- Begin function wcrtomb
wcrtomb:                                // @wcrtomb
// %bb.0:
	mov	rax, 1
	jz	r0, .LBB186_4
	jmp	.LBB186_1
.LBB186_1:
	mov	r2, r1
add	r2, -2147483648
	mov	r3, -2147483520
	jl	r2, r3, .LBB186_3
	jmp	.LBB186_2
.LBB186_2:
	mov	r0, mcasm_static_ae1ee433e898fbebe332713895a0ca5e
	mov	[r0], 84
	mov	rax, -1
	jmp	.LBB186_4
.LBB186_3:
	mov	r2, r0
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r0
	rem	r3, 4
	div	r3, 2
	div	r0, 4
	mov	r4, [r0]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	rem	r1, 256
	mov	r2, r4
	div	r2, r3
	rem	r2, 256
	sub	r1, r2
	mul	r1, r3
	add	r1, r4
	mov	[r0], r1
.LBB186_4:
	ret
// -- End function
// -- Begin function mbstowcs
mbstowcs:                               // @mbstowcs
// %bb.0:
	jz	r0, .LBB187_2
	jmp	.LBB187_1
.LBB187_1:                              // %.preheader9.preheader
	mov	r3, 0
	mov	r4, -1
	mov	r5, r2
add	r5, -2147483648
	mov	r6, r0
	jmp	.LBB187_6
.LBB187_2:
	mov	r3, r1
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r1
	rem	r4, 4
	div	r4, 2
	mov	r5, r1
	div	r5, 4
	mov	r5, [r5]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	div	r5, r4
	rem	r5, 256
	mov	rax, 0
	jz	r5, .LBB187_15
	jmp	.LBB187_3
.LBB187_3:                              // %.preheader.preheader
add	r1, 1
	mov	r4, 0
	mov	r3, 0
.LBB187_4:                              // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	rem	r5, 256
	mov	r6, r5
	div	r6, 128
	rem	r6, 2
	mul	r6, 128
	add	r6, r6
	sub	r5, r6
	jl	r5, r4, .LBB187_8
	jmp	.LBB187_5
.LBB187_5:                              //   in Loop: Header=BB187_4 Depth=1
	mov	r5, r1
	add	r5, r3
	mov	r6, r5
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r5
	rem	r7, 4
	div	r7, 2
	div	r5, 4
	mov	r5, [r5]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	div	r5, r7
	rem	r5, 256
add	r3, 1
	jz	r5, .LBB187_12
	jmp	.LBB187_4
.LBB187_6:                              // %.preheader9
                                        // =>This Inner Loop Header: Depth=1
	mov	r7, r1
	add	r7, r3
	mov	t0, r7
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r7
	rem	t1, 4
	div	t1, 2
	div	r7, 4
	mov	r7, [r7]
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	div	r7, t1
	rem	r7, 256
	mul	r7, 16777216
	div	r7, 16777216
	jz	r7, .LBB187_12
	jmp	.LBB187_7
.LBB187_7:                              //   in Loop: Header=BB187_6 Depth=1
	jg	r7, r4, .LBB187_9
	jmp	.LBB187_8
.LBB187_8:                              // %.loopexit
	mov	r0, mcasm_static_ae1ee433e898fbebe332713895a0ca5e
	mov	[r0], 84
	mov	rax, -1
	jmp	.LBB187_15
.LBB187_9:                              //   in Loop: Header=BB187_6 Depth=1
	mov	t0, r3
add	t0, -2147483648
	jge	t0, r5, .LBB187_11
	jmp	.LBB187_10
.LBB187_10:                             //   in Loop: Header=BB187_6 Depth=1
	rem	r7, 256
	mov	t0, r6
	div	t0, 4
	mov	[t0], r7
.LBB187_11:                             //   in Loop: Header=BB187_6 Depth=1
add	r3, 1
add	r6, 4
	mov	rax, r2
	je	r2, r3, .LBB187_15
	jmp	.LBB187_6
.LBB187_12:                             // %.loopexit8
	mov	rax, r3
	jz	r0, .LBB187_15
	jmp	.LBB187_13
.LBB187_13:                             // %.loopexit8
add	r2, -2147483648
	mov	r1, r3
add	r1, -2147483648
	mov	rax, r3
	jge	r1, r2, .LBB187_15
	jmp	.LBB187_14
.LBB187_14:
	mov	r1, r3
	mul	r1, 4
	add	r0, r1
	div	r0, 4
	mov	[r0], 0
	mov	rax, r3
.LBB187_15:                             // %.loopexit12
	ret
// -- End function
// -- Begin function wcstombs
wcstombs:                               // @wcstombs
// %bb.0:
	jz	r0, .LBB188_2
	jmp	.LBB188_1
.LBB188_1:                              // %.preheader9.preheader
	mov	r3, 0
	mov	r4, -2147483520
	mov	r5, r2
add	r5, -2147483648
	jmp	.LBB188_6
.LBB188_2:
	mov	r3, r1
	div	r3, 4
	mov	r4, [r3]
	mov	rax, 0
	jz	r4, .LBB188_15
	jmp	.LBB188_3
.LBB188_3:                              // %.preheader.preheader
add	r1, 4
	mov	r3, 0
	mov	r5, -2147483521
.LBB188_4:                              // %.preheader
                                        // =>This Inner Loop Header: Depth=1
add	r4, -2147483648
	jg	r4, r5, .LBB188_8
	jmp	.LBB188_5
.LBB188_5:                              //   in Loop: Header=BB188_4 Depth=1
	mov	r4, r1
	div	r4, 4
	mov	r4, [r4]
add	r3, 1
add	r1, 4
	jz	r4, .LBB188_12
	jmp	.LBB188_4
.LBB188_6:                              // %.preheader9
                                        // =>This Inner Loop Header: Depth=1
	mov	r6, r1
	div	r6, 4
	mov	r6, [r6]
	jz	r6, .LBB188_12
	jmp	.LBB188_7
.LBB188_7:                              //   in Loop: Header=BB188_6 Depth=1
	mov	r7, r6
add	r7, -2147483648
	jl	r7, r4, .LBB188_9
	jmp	.LBB188_8
.LBB188_8:                              // %.loopexit
	mov	r0, mcasm_static_ae1ee433e898fbebe332713895a0ca5e
	mov	[r0], 84
	mov	rax, -1
	jmp	.LBB188_15
.LBB188_9:                              //   in Loop: Header=BB188_6 Depth=1
	mov	r7, r3
add	r7, -2147483648
	jge	r7, r5, .LBB188_11
	jmp	.LBB188_10
.LBB188_10:                             //   in Loop: Header=BB188_6 Depth=1
	mov	r7, r0
	add	r7, r3
	mov	t0, r7
	rem	t0, 2
	mul	t0, 255
add	t0, 1
	mov	t1, r7
	rem	t1, 4
	div	t1, 2
	div	r7, 4
	mov	t2, [r7]
	mul	t1, 65535
add	t1, 1
	mul	t1, t0
	rem	r6, 256
	mov	t0, t2
	div	t0, t1
	rem	t0, 256
	sub	r6, t0
	mul	r6, t1
	add	r6, t2
	mov	[r7], r6
.LBB188_11:                             //   in Loop: Header=BB188_6 Depth=1
add	r3, 1
add	r1, 4
	mov	rax, r2
	je	r2, r3, .LBB188_15
	jmp	.LBB188_6
.LBB188_12:                             // %.loopexit8
	mov	rax, r3
	jz	r0, .LBB188_15
	jmp	.LBB188_13
.LBB188_13:                             // %.loopexit8
add	r2, -2147483648
	mov	r1, r3
add	r1, -2147483648
	mov	rax, r3
	jge	r1, r2, .LBB188_15
	jmp	.LBB188_14
.LBB188_14:
	add	r0, r3
	mov	r1, r0
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r2, r0
	rem	r2, 4
	div	r2, 2
	div	r0, 4
	mov	r4, [r0]
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	mov	r1, 0
	mov	r5, r4
	div	r5, r2
	rem	r5, 256
	sub	r1, r5
	mul	r1, r2
	add	r1, r4
	mov	[r0], r1
	mov	rax, r3
.LBB188_15:                             // %.loopexit12
	ret
// -- End function
// -- Begin function wcslen
wcslen:                                 // @wcslen
// %bb.0:
	mov	rax, -1
.LBB189_1:                              // =>This Inner Loop Header: Depth=1
	mov	r1, r0
	div	r1, 4
	mov	r1, [r1]
add	rax, 1
add	r0, 4
	jnz	r1, .LBB189_1
	jmp	.LBB189_2
.LBB189_2:
	ret
// -- End function
// -- Begin function wcscpy
wcscpy:                                 // @wcscpy
// %bb.0:
	mov	rax, r0
	mov	r0, 0
.LBB190_1:                              // =>This Inner Loop Header: Depth=1
	mov	r2, r1
	add	r2, r0
	div	r2, 4
	mov	r2, [r2]
	mov	r3, rax
	add	r3, r0
	div	r3, 4
	mov	[r3], r2
add	r0, 4
	jnz	r2, .LBB190_1
	jmp	.LBB190_2
.LBB190_2:
	ret
// -- End function
// -- Begin function wcsncpy
wcsncpy:                                // @wcsncpy
// %bb.0:
	mov	rax, r0
	mov	r0, 0
	jz	r2, .LBB191_4
	jmp	.LBB191_1
.LBB191_1:                              // %.preheader3.preheader
	mov	r3, rax
.LBB191_2:                              // %.preheader3
                                        // =>This Inner Loop Header: Depth=1
	mov	r4, r1
	div	r4, 4
	mov	r4, [r4]
	jz	r4, .LBB191_4
	jmp	.LBB191_3
.LBB191_3:                              //   in Loop: Header=BB191_2 Depth=1
	mov	r5, r3
	div	r5, 4
	mov	[r5], r4
add	r0, 1
add	r3, 4
add	r1, 4
	je	r2, r0, .LBB191_7
	jmp	.LBB191_2
.LBB191_4:                              // %.loopexit4
	mov	r1, r0
add	r1, -2147483648
	mov	r3, r2
add	r3, -2147483648
	jle	r3, r1, .LBB191_7
	jmp	.LBB191_5
.LBB191_5:                              // %.preheader.preheader
	sub	r2, r0
	mul	r0, 4
	add	r0, rax
.LBB191_6:                              // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r1, r0
	div	r1, 4
	mov	[r1], 0
add	r2, -1
add	r0, 4
	jnz	r2, .LBB191_6
	jmp	.LBB191_7
.LBB191_7:                              // %.loopexit
	ret
// -- End function
// -- Begin function wcscat
wcscat:                                 // @wcscat
// %bb.0:
	mov	rax, r0
	mov	r0, 0
.LBB192_1:                              // =>This Inner Loop Header: Depth=1
	mov	r2, rax
	add	r2, r0
	div	r2, 4
	mov	r2, [r2]
add	r0, 4
	jnz	r2, .LBB192_1
	jmp	.LBB192_2
.LBB192_2:
add	r0, -4
	mov	r2, r1
.LBB192_3:                              // =>This Inner Loop Header: Depth=1
	div	r1, 4
	mov	r3, [r1]
add	r2, 4
	mov	r1, rax
	add	r1, r0
	div	r1, 4
	mov	[r1], r3
add	r0, 4
	mov	r1, r2
	jnz	r3, .LBB192_3
	jmp	.LBB192_4
.LBB192_4:
	ret
// -- End function
// -- Begin function wcsncat
wcsncat:                                // @wcsncat
// %bb.0:
	mov	rax, r0
add	r0, -4
.LBB193_1:                              // =>This Inner Loop Header: Depth=1
add	r0, 4
	mov	r3, r0
	div	r3, 4
	mov	r3, [r3]
	jnz	r3, .LBB193_1
	jmp	.LBB193_2
.LBB193_2:
	mov	r5, 0
	jz	r2, .LBB193_6
	jmp	.LBB193_3
.LBB193_3:                              // %.preheader.preheader
	mov	r3, 0
	mov	r4, r0
.LBB193_4:                              // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r5, r1
	div	r5, 4
	mov	r6, [r5]
	mov	r5, r3
	jz	r6, .LBB193_6
	jmp	.LBB193_5
.LBB193_5:                              //   in Loop: Header=BB193_4 Depth=1
	mov	r5, r4
	div	r5, 4
	mov	[r5], r6
add	r3, 1
add	r4, 4
add	r1, 4
	mov	r5, r2
	jne	r2, r3, .LBB193_4
	jmp	.LBB193_6
.LBB193_6:                              // %.loopexit
	mul	r5, 4
	add	r0, r5
	div	r0, 4
	mov	[r0], 0
	ret
// -- End function
// -- Begin function wcscmp
wcscmp:                                 // @wcscmp
// %bb.0:
	mov	r2, r0
	div	r2, 4
	mov	r2, [r2]
	mov	r3, 0
	jz	r2, .LBB194_4
	jmp	.LBB194_1
.LBB194_1:                              // %.preheader.preheader
add	r0, 4
.LBB194_2:                              // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r3, r1
	div	r3, 4
	mov	r4, [r3]
	mov	r3, r2
	jne	r2, r4, .LBB194_4
	jmp	.LBB194_3
.LBB194_3:                              //   in Loop: Header=BB194_2 Depth=1
	mov	r2, r0
	div	r2, 4
	mov	r2, [r2]
add	r1, 4
add	r0, 4
	mov	r3, 0
	jnz	r2, .LBB194_2
	jmp	.LBB194_4
.LBB194_4:                              // %.loopexit
	div	r1, 4
	mov	r0, [r1]
	inline execute store success score r1 vm_regs if score r3 vm_regs < r0 vm_regs
	inline execute store success score rax vm_regs if score r3 vm_regs > r0 vm_regs
	sub	rax, r1
	ret
// -- End function
// -- Begin function wcsncmp
wcsncmp:                                // @wcsncmp
// %bb.0:
	mov	rax, 0
	jz	r2, .LBB195_6
	jmp	.LBB195_1
.LBB195_1:                              // %.preheader.preheader
	jmp	.LBB195_3
.LBB195_2:                              //   in Loop: Header=BB195_3 Depth=1
add	r2, -1
add	r1, 4
add	r0, 4
	jz	r2, .LBB195_6
	jmp	.LBB195_3
.LBB195_3:                              // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r3, r0
	div	r3, 4
	mov	r3, [r3]
	mov	r4, r1
	div	r4, 4
	mov	r4, [r4]
	jz	r3, .LBB195_5
	jmp	.LBB195_4
.LBB195_4:                              // %.preheader
                                        //   in Loop: Header=BB195_3 Depth=1
	je	r3, r4, .LBB195_2
	jmp	.LBB195_5
.LBB195_5:
	inline execute store success score r0 vm_regs if score r3 vm_regs < r4 vm_regs
	inline execute store success score rax vm_regs if score r3 vm_regs > r4 vm_regs
	sub	rax, r0
.LBB195_6:                              // %.loopexit
	ret
// -- End function
// -- Begin function wcschr
wcschr:                                 // @wcschr
// %bb.0:
.LBB196_1:                              // =>This Inner Loop Header: Depth=1
	mov	r2, r0
	div	r2, 4
	mov	r2, [r2]
	mov	rax, r0
	je	r2, r1, .LBB196_3
	jmp	.LBB196_2
.LBB196_2:                              //   in Loop: Header=BB196_1 Depth=1
add	r0, 4
	mov	rax, 0
	jnz	r2, .LBB196_1
	jmp	.LBB196_3
.LBB196_3:
	ret
// -- End function
// -- Begin function wcsrchr
wcsrchr:                                // @wcsrchr
// %bb.0:
	mov	rax, 0
.LBB197_1:                              // =>This Inner Loop Header: Depth=1
	mov	r2, r0
	div	r2, 4
	mov	r2, [r2]
	mov	r3, rax
	inline execute store success score r4 vm_regs if score r2 vm_regs = r1 vm_regs
	mov	rax, r0
	sub	rax, r3
	mul	rax, r4
	add	rax, r3
add	r0, 4
	jnz	r2, .LBB197_1
	jmp	.LBB197_2
.LBB197_2:
	ret
// -- End function
// -- Begin function wcsspn
wcsspn:                                 // @wcsspn
// %bb.0:
	mov	r2, r0
	div	r2, 4
	mov	r2, [r2]
	mov	rax, 0
	jz	r2, .LBB198_6
	jmp	.LBB198_1
.LBB198_1:                              // %.preheader.preheader
.LBB198_2:                              // %.preheader
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB198_3 Depth 2
	mov	r3, r1
.LBB198_3:                              //   Parent Loop BB198_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r4, r3
	div	r4, 4
	mov	r4, [r4]
	je	r4, r2, .LBB198_5
	jmp	.LBB198_4
.LBB198_4:                              //   in Loop: Header=BB198_3 Depth=2
add	r3, 4
	jz	r4, .LBB198_6
	jmp	.LBB198_3
.LBB198_5:                              //   in Loop: Header=BB198_2 Depth=1
add	rax, 1
	mov	r2, rax
	mul	r2, 4
	add	r2, r0
	div	r2, 4
	mov	r2, [r2]
	jnz	r2, .LBB198_2
	jmp	.LBB198_6
.LBB198_6:                              // %.loopexit
	ret
// -- End function
// -- Begin function wcscspn
wcscspn:                                // @wcscspn
// %bb.0:
	mov	r2, r0
	div	r2, 4
	mov	r2, [r2]
	mov	rax, 0
	jz	r2, .LBB199_6
	jmp	.LBB199_1
.LBB199_1:                              // %.preheader.preheader
.LBB199_2:                              // %.preheader
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB199_3 Depth 2
	mov	r3, r1
.LBB199_3:                              //   Parent Loop BB199_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r4, r3
	div	r4, 4
	mov	r4, [r4]
	je	r4, r2, .LBB199_6
	jmp	.LBB199_4
.LBB199_4:                              //   in Loop: Header=BB199_3 Depth=2
add	r3, 4
	jnz	r4, .LBB199_3
	jmp	.LBB199_5
.LBB199_5:                              //   in Loop: Header=BB199_2 Depth=1
add	rax, 1
	mov	r2, rax
	mul	r2, 4
	add	r2, r0
	div	r2, 4
	mov	r2, [r2]
	jnz	r2, .LBB199_2
	jmp	.LBB199_6
.LBB199_6:                              // %.loopexit
	ret
// -- End function
// -- Begin function wcspbrk
wcspbrk:                                // @wcspbrk
// %bb.0:
	mov	r2, r0
	div	r2, 4
	mov	r2, [r2]
	mov	rax, 0
	jz	r2, .LBB200_6
	jmp	.LBB200_1
.LBB200_1:                              // %.preheader.preheader
.LBB200_2:                              // %.preheader
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB200_3 Depth 2
	mov	rax, r0
	mov	r0, r1
.LBB200_3:                              //   Parent Loop BB200_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r3, r0
	div	r3, 4
	mov	r3, [r3]
	je	r3, r2, .LBB200_6
	jmp	.LBB200_4
.LBB200_4:                              //   in Loop: Header=BB200_3 Depth=2
add	r0, 4
	jnz	r3, .LBB200_3
	jmp	.LBB200_5
.LBB200_5:                              //   in Loop: Header=BB200_2 Depth=1
add	rax, 4
	mov	r0, rax
	div	r0, 4
	mov	r2, [r0]
	mov	r0, rax
	mov	rax, 0
	jnz	r2, .LBB200_2
	jmp	.LBB200_6
.LBB200_6:                              // %.loopexit
	ret
// -- End function
// -- Begin function wcsstr
wcsstr:                                 // @wcsstr
// %bb.0:
	mov	r2, -1
	mov	r3, r1
.LBB201_1:                              // =>This Inner Loop Header: Depth=1
	mov	r4, r3
	div	r4, 4
	mov	r4, [r4]
add	r2, 1
add	r3, 4
	jnz	r4, .LBB201_1
	jmp	.LBB201_2
.LBB201_2:
	mov	rax, r0
	jz	r2, .LBB201_11
	jmp	.LBB201_3
.LBB201_3:
	mov	r3, r0
	div	r3, 4
	mov	r3, [r3]
	mov	rax, 0
	jz	r3, .LBB201_11
	jmp	.LBB201_4
.LBB201_4:                              // %.preheader.preheader
.LBB201_5:                              // %.preheader
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB201_7 Depth 2
	mov	rax, r0
	mov	r0, 0
	mov	r3, r2
	jmp	.LBB201_7
.LBB201_6:                              //   in Loop: Header=BB201_7 Depth=2
add	r3, -1
add	r0, 4
	jz	r3, .LBB201_11
	jmp	.LBB201_7
.LBB201_7:                              //   Parent Loop BB201_5 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r4, rax
	add	r4, r0
	div	r4, 4
	mov	r4, [r4]
	mov	r5, r1
	add	r5, r0
	div	r5, 4
	mov	r5, [r5]
	jz	r4, .LBB201_9
	jmp	.LBB201_8
.LBB201_8:                              //   in Loop: Header=BB201_7 Depth=2
	je	r4, r5, .LBB201_6
	jmp	.LBB201_9
.LBB201_9:                              //   in Loop: Header=BB201_5 Depth=1
	je	r4, r5, .LBB201_11
	jmp	.LBB201_10
.LBB201_10:                             //   in Loop: Header=BB201_5 Depth=1
add	rax, 4
	mov	r0, rax
	div	r0, 4
	mov	r3, [r0]
	mov	r0, rax
	mov	rax, 0
	jnz	r3, .LBB201_5
	jmp	.LBB201_11
.LBB201_11:                             // %.loopexit
	ret
// -- End function
// -- Begin function iswalnum
iswalnum:                               // @iswalnum
// %bb.0:
	mov	r1, r0
add	r1, -2147483648
	mov	r2, -2147483521
	mov	rax, 0
	jg	r1, r2, .LBB202_2
	jmp	.LBB202_1
.LBB202_1:
	mov	r1, r0
	rem	r1, 32
	mov	r2, r0
	div	r2, 64
	rem	r2, 2
	mul	r2, 64
	add	r2, r1
add	r2, 2147483583
add	r0, 2147483600
	inline execute store success score r0 vm_regs unless score r0 vm_regs matches -2147483638..
	inline execute store success score r1 vm_regs unless score r2 vm_regs matches -2147483622..
	mov	r2, r0
	add	r2, r1
	rem	r1, 16
	rem	r0, 16
	mul	r0, 16
	add	r0, r1
	inline execute store result storage std:vm bitand.idx int 1 run scoreboard players get r0 vm_regs
	inline function std:_internal/bit_and_nibble with storage std:vm bitand
	mov	r0, rax
	mov	rax, r2
	sub	rax, r0
.LBB202_2:
	ret
// -- End function
// -- Begin function iswalpha
iswalpha:                               // @iswalpha
// %bb.0:
	mov	r1, r0
add	r1, -2147483648
	inline execute store success score r1 vm_regs unless score r1 vm_regs matches -2147483520..
	mov	r2, r0
	rem	r2, 32
	div	r0, 64
	mul	r0, 64
	add	r0, r2
add	r0, 2147483583
	inline execute store success score r0 vm_regs unless score r0 vm_regs matches -2147483622..
	rem	r0, 16
	rem	r1, 16
	mul	r1, 16
	add	r1, r0
	inline execute store result storage std:vm bitand.idx int 1 run scoreboard players get r1 vm_regs
	inline function std:_internal/bit_and_nibble with storage std:vm bitand
	mov	r0, rax
	mov	rax, r0
	ret
// -- End function
// -- Begin function iswblank
iswblank:                               // @iswblank
// %bb.0:
	inline execute store success score r1 vm_regs if score r0 vm_regs matches 32
	inline execute store success score r2 vm_regs if score r0 vm_regs matches 9
	mov	r0, r1
	add	r0, r2
	rem	r2, 16
	rem	r1, 16
	mul	r1, 16
	add	r1, r2
	inline execute store result storage std:vm bitand.idx int 1 run scoreboard players get r1 vm_regs
	inline function std:_internal/bit_and_nibble with storage std:vm bitand
	mov	r1, rax
	sub	r0, r1
	mov	rax, r0
	ret
// -- End function
// -- Begin function iswcntrl
iswcntrl:                               // @iswcntrl
// %bb.0:
	inline execute store success score r1 vm_regs if score r0 vm_regs matches 127
add	r0, -2147483648
	inline execute store success score r2 vm_regs unless score r0 vm_regs matches -2147483616..
	inline execute store success score r0 vm_regs unless score r0 vm_regs matches -2147483520..
	mov	r3, r2
	add	r3, r1
	rem	r1, 16
	rem	r2, 16
	mul	r2, 16
	add	r2, r1
	inline execute store result storage std:vm bitand.idx int 1 run scoreboard players get r2 vm_regs
	inline function std:_internal/bit_and_nibble with storage std:vm bitand
	mov	r1, rax
	sub	r3, r1
	rem	r3, 16
	rem	r0, 16
	mul	r0, 16
	add	r0, r3
	inline execute store result storage std:vm bitand.idx int 1 run scoreboard players get r0 vm_regs
	inline function std:_internal/bit_and_nibble with storage std:vm bitand
	mov	r0, rax
	mov	rax, r0
	ret
// -- End function
// -- Begin function iswdigit
iswdigit:                               // @iswdigit
// %bb.0:
add	r0, 2147483600
	inline execute store success score rax vm_regs unless score r0 vm_regs matches -2147483638..
	ret
// -- End function
// -- Begin function iswgraph
iswgraph:                               // @iswgraph
// %bb.0:
add	r0, 2147483615
	inline execute store success score rax vm_regs unless score r0 vm_regs matches -2147483554..
	ret
// -- End function
// -- Begin function iswlower
iswlower:                               // @iswlower
// %bb.0:
add	r0, 2147483551
	inline execute store success score rax vm_regs unless score r0 vm_regs matches -2147483622..
	ret
// -- End function
// -- Begin function iswprint
iswprint:                               // @iswprint
// %bb.0:
add	r0, 2147483616
	inline execute store success score rax vm_regs unless score r0 vm_regs matches -2147483553..
	ret
// -- End function
// -- Begin function iswpunct
iswpunct:                               // @iswpunct
// %bb.0:
	mov	r2, r0
add	r2, 2147483521
	mov	r3, 2147483554
	mov	r1, 0
	jl	r2, r3, .LBB210_2
	jmp	.LBB210_1
.LBB210_1:
	mov	r1, r0
	rem	r1, 32
	mov	r2, r0
	div	r2, 64
	rem	r2, 2
	mul	r2, 64
	add	r2, r1
add	r2, 2147483557
	inline execute store success score r1 vm_regs unless score r2 vm_regs matches 2147483622..
add	r0, 2147483590
	inline execute store success score r0 vm_regs unless score r0 vm_regs matches 2147483638..
	rem	r1, 16
	rem	r0, 16
	mul	r0, 16
	add	r0, r1
	inline execute store result storage std:vm bitand.idx int 1 run scoreboard players get r0 vm_regs
	inline function std:_internal/bit_and_nibble with storage std:vm bitand
	mov	r1, rax
.LBB210_2:                              // %ispunct.exit
	mov	rax, r1
	ret
// -- End function
// -- Begin function iswspace
iswspace:                               // @iswspace
// %bb.0:
	mov	r1, r0
add	r1, -2147483648
	mov	r2, -2147483521
	mov	rax, 0
	jg	r1, r2, .LBB211_5
	jmp	.LBB211_1
.LBB211_1:
	mov	r2, r0
add	r2, 2147483639
	mov	r1, -2147483646
	mov	rax, 1
	jl	r2, r1, .LBB211_5
	jmp	.LBB211_2
.LBB211_2:
	mov	r2, r0
add	r2, 2147483636
	jl	r2, r1, .LBB211_5
	jmp	.LBB211_3
.LBB211_3:
	mov	r1, 32
	je	r0, r1, .LBB211_5
	jmp	.LBB211_4
.LBB211_4:
	inline execute store success score rax vm_regs if score r0 vm_regs matches 11
.LBB211_5:                              // %isspace.exit
	ret
// -- End function
// -- Begin function iswupper
iswupper:                               // @iswupper
// %bb.0:
add	r0, 2147483583
	inline execute store success score rax vm_regs unless score r0 vm_regs matches -2147483622..
	ret
// -- End function
// -- Begin function iswxdigit
iswxdigit:                              // @iswxdigit
// %bb.0:
	mov	r1, r0
add	r1, -2147483648
	mov	r2, -2147483521
	mov	rax, 0
	jg	r1, r2, .LBB213_2
	jmp	.LBB213_1
.LBB213_1:
	mov	r1, r0
add	r1, 2147483600
	inline execute store success score r1 vm_regs unless score r1 vm_regs matches -2147483638..
	mov	r2, r0
	rem	r2, 32
	div	r0, 64
	rem	r0, 2
	mul	r0, 64
	add	r0, r2
add	r0, 2147483583
	inline execute store success score r0 vm_regs unless score r0 vm_regs matches -2147483642..
	mov	r2, r1
	add	r2, r0
	rem	r0, 16
	rem	r1, 16
	mul	r1, 16
	add	r1, r0
	inline execute store result storage std:vm bitand.idx int 1 run scoreboard players get r1 vm_regs
	inline function std:_internal/bit_and_nibble with storage std:vm bitand
	mov	r0, rax
	mov	rax, r2
	sub	rax, r0
.LBB213_2:
	ret
// -- End function
// -- Begin function towlower
towlower:                               // @towlower
// %bb.0:
	mov	rax, r0
add	r0, 2147483557
	mov	r1, 2147483622
	jl	r0, r1, .LBB214_2
	jmp	.LBB214_1
.LBB214_1:
add	rax, 32
.LBB214_2:
	ret
// -- End function
// -- Begin function towupper
towupper:                               // @towupper
// %bb.0:
	mov	rax, r0
add	r0, 2147483525
	mov	r1, 2147483622
	jl	r0, r1, .LBB215_2
	jmp	.LBB215_1
.LBB215_1:
add	rax, -32
.LBB215_2:
	ret
// -- End function
// -- Begin function wctype
wctype:                                 // @wctype
// %bb.0:
sub	rsp, 1
	mov	[rsp], x0
	mov	r3, r0
	rem	r3, 4
	mov	r2, r0
	div	r2, 4
	jz	r3, .LBB216_2
	jmp	.LBB216_1
.LBB216_1:
	mov	r4, r0
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r3
	div	r5, 2
	mov	r1, [r2]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	r1, r5
	rem	r1, 256
	mov	r4, mcasm_static_dcf1ab166c9443c19bcdc258c9015825
	mul	r4, 4
	mov	r6, r1
	mov	r5, r0
	jmp	.LBB216_7
.LBB216_2:
	mov	r1, [r2]
	mov	t0, mcasm_static_dcf1ab166c9443c19bcdc258c9015825
	mov	r4, mcasm_static_dcf1ab166c9443c19bcdc258c9015825
	mov	r7, 1970170977
	mul	r4, 4
	mov	r6, r1
	mov	r5, r0
	jne	r1, r7, .LBB216_7
	jmp	.LBB216_3
.LBB216_3:                              // %.preheader5.i.preheader
	mul	t0, 4
	mov	r4, t0
	mov	r5, r0
	mov	rax, 1
.LBB216_4:                              // %.preheader5.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r6, r7
	rem	r6, 256
	mov	t0, r7
	div	t0, 256
	rem	t0, 256
	mov	t1, r7
	div	t1, 65536
	rem	t1, 256
	div	r7, 16777216
	rem	r7, 256
	mul	r7, r6
	mul	r7, t0
	mul	r7, t1
	jz	r7, .LBB216_113
	jmp	.LBB216_5
.LBB216_5:                              //   in Loop: Header=BB216_4 Depth=1
add	r5, 4
add	r4, 4
	mov	r6, r5
	div	r6, 4
	mov	r7, [r6]
	mov	r6, r4
	div	r6, 4
	mov	r6, [r6]
	je	r7, r6, .LBB216_4
	jmp	.LBB216_6
.LBB216_6:
	mov	r6, r7
.LBB216_7:
	mov	t0, r6
	rem	t0, 256
	mov	r7, 0
	jz	t0, .LBB216_12
	jmp	.LBB216_8
.LBB216_8:                              // %.preheader.i.preheader
add	r5, 1
.LBB216_9:                              // %.preheader.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r7, r4
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r4
	rem	t0, 4
	div	t0, 2
	mov	t1, r4
	div	t1, 4
	mov	t1, [t1]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	div	t1, t0
	rem	t1, 256
	mov	t0, r6
	rem	t0, 256
	mov	r7, r6
	jne	t0, t1, .LBB216_11
	jmp	.LBB216_10
.LBB216_10:                             //   in Loop: Header=BB216_9 Depth=1
	mov	r7, r5
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r5
	rem	t0, 4
	div	t0, 2
	mul	t0, 65535
	mov	r6, r5
	div	r6, 4
	mov	r6, [r6]
add	t0, 1
	mul	t0, r7
add	r4, 1
	div	r6, t0
	rem	r6, 256
add	r5, 1
	mov	r7, 0
	jnz	r6, .LBB216_9
	jmp	.LBB216_11
.LBB216_11:
	rem	r7, 256
.LBB216_12:                             // %strcmp.exit
	mov	r5, r4
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r4
	rem	r6, 4
	div	r6, 2
	div	r4, 4
	mov	r4, [r4]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r4, r6
	rem	r4, 256
	mov	rax, 1
	je	r7, r4, .LBB216_113
	jmp	.LBB216_13
.LBB216_13:
	mov	r4, mcasm_static_52ede1d4149dba9ad63784afb2a4a286
	mul	r4, 4
	mov	r6, r1
	mov	r5, r0
	jnz	r3, .LBB216_19
	jmp	.LBB216_14
.LBB216_14:
	mov	r1, [r2]
	mov	r7, 1752198241
	mov	r6, r1
	mov	r5, r0
	jne	r1, r7, .LBB216_19
	jmp	.LBB216_15
.LBB216_15:                             // %.preheader5.i2.preheader
	mov	r4, mcasm_static_52ede1d4149dba9ad63784afb2a4a286
	mul	r4, 4
	mov	r5, r0
	mov	rax, 2
.LBB216_16:                             // %.preheader5.i2
                                        // =>This Inner Loop Header: Depth=1
	mov	r6, r7
	rem	r6, 256
	mov	t0, r7
	div	t0, 256
	rem	t0, 256
	mov	t1, r7
	div	t1, 65536
	rem	t1, 256
	div	r7, 16777216
	rem	r7, 256
	mul	r7, r6
	mul	r7, t0
	mul	r7, t1
	jz	r7, .LBB216_113
	jmp	.LBB216_17
.LBB216_17:                             //   in Loop: Header=BB216_16 Depth=1
add	r5, 4
add	r4, 4
	mov	r6, r5
	div	r6, 4
	mov	r7, [r6]
	mov	r6, r4
	div	r6, 4
	mov	r6, [r6]
	je	r7, r6, .LBB216_16
	jmp	.LBB216_18
.LBB216_18:
	mov	r6, r7
.LBB216_19:
	mov	t0, r6
	rem	t0, 256
	mov	r7, 0
	jz	t0, .LBB216_24
	jmp	.LBB216_20
.LBB216_20:                             // %.preheader.i1.preheader
add	r5, 1
.LBB216_21:                             // %.preheader.i1
                                        // =>This Inner Loop Header: Depth=1
	mov	r7, r4
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r4
	rem	t0, 4
	div	t0, 2
	mov	t1, r4
	div	t1, 4
	mov	t1, [t1]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	div	t1, t0
	rem	t1, 256
	mov	t0, r6
	rem	t0, 256
	mov	r7, r6
	jne	t0, t1, .LBB216_23
	jmp	.LBB216_22
.LBB216_22:                             //   in Loop: Header=BB216_21 Depth=1
	mov	r7, r5
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r5
	rem	t0, 4
	div	t0, 2
	mul	t0, 65535
	mov	r6, r5
	div	r6, 4
	mov	r6, [r6]
add	t0, 1
	mul	t0, r7
add	r4, 1
	div	r6, t0
	rem	r6, 256
add	r5, 1
	mov	r7, 0
	jnz	r6, .LBB216_21
	jmp	.LBB216_23
.LBB216_23:
	rem	r7, 256
.LBB216_24:                             // %strcmp.exit3
	mov	r5, r4
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r4
	rem	r6, 4
	div	r6, 2
	div	r4, 4
	mov	r4, [r4]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r4, r6
	rem	r4, 256
	mov	rax, 2
	je	r7, r4, .LBB216_113
	jmp	.LBB216_25
.LBB216_25:
	mov	r4, mcasm_static_f58ad99e640348c0f66eb316ce5bd088
	mul	r4, 4
	mov	r6, r1
	mov	r5, r0
	jnz	r3, .LBB216_31
	jmp	.LBB216_26
.LBB216_26:
	mov	r1, [r2]
	mov	r7, 1851878498
	mov	r6, r1
	mov	r5, r0
	jne	r1, r7, .LBB216_31
	jmp	.LBB216_27
.LBB216_27:                             // %.preheader5.i5.preheader
	mov	r4, mcasm_static_f58ad99e640348c0f66eb316ce5bd088
	mul	r4, 4
	mov	r5, r0
	mov	rax, 3
.LBB216_28:                             // %.preheader5.i5
                                        // =>This Inner Loop Header: Depth=1
	mov	r6, r7
	rem	r6, 256
	mov	t0, r7
	div	t0, 256
	rem	t0, 256
	mov	t1, r7
	div	t1, 65536
	rem	t1, 256
	div	r7, 16777216
	rem	r7, 256
	mul	r7, r6
	mul	r7, t0
	mul	r7, t1
	jz	r7, .LBB216_113
	jmp	.LBB216_29
.LBB216_29:                             //   in Loop: Header=BB216_28 Depth=1
add	r5, 4
add	r4, 4
	mov	r6, r5
	div	r6, 4
	mov	r7, [r6]
	mov	r6, r4
	div	r6, 4
	mov	r6, [r6]
	je	r7, r6, .LBB216_28
	jmp	.LBB216_30
.LBB216_30:
	mov	r6, r7
.LBB216_31:
	mov	t0, r6
	rem	t0, 256
	mov	r7, 0
	jz	t0, .LBB216_36
	jmp	.LBB216_32
.LBB216_32:                             // %.preheader.i4.preheader
add	r5, 1
.LBB216_33:                             // %.preheader.i4
                                        // =>This Inner Loop Header: Depth=1
	mov	r7, r4
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r4
	rem	t0, 4
	div	t0, 2
	mov	t1, r4
	div	t1, 4
	mov	t1, [t1]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	div	t1, t0
	rem	t1, 256
	mov	t0, r6
	rem	t0, 256
	mov	r7, r6
	jne	t0, t1, .LBB216_35
	jmp	.LBB216_34
.LBB216_34:                             //   in Loop: Header=BB216_33 Depth=1
	mov	r7, r5
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r5
	rem	t0, 4
	div	t0, 2
	mul	t0, 65535
	mov	r6, r5
	div	r6, 4
	mov	r6, [r6]
add	t0, 1
	mul	t0, r7
add	r4, 1
	div	r6, t0
	rem	r6, 256
add	r5, 1
	mov	r7, 0
	jnz	r6, .LBB216_33
	jmp	.LBB216_35
.LBB216_35:
	rem	r7, 256
.LBB216_36:                             // %strcmp.exit6
	mov	r5, r4
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r4
	rem	r6, 4
	div	r6, 2
	div	r4, 4
	mov	r4, [r4]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r4, r6
	rem	r4, 256
	mov	rax, 3
	je	r7, r4, .LBB216_113
	jmp	.LBB216_37
.LBB216_37:
	mov	r4, mcasm_static_57712ba19d4ca0cf912b05bf8cff263b
	mul	r4, 4
	mov	r6, r1
	mov	r5, r0
	jnz	r3, .LBB216_43
	jmp	.LBB216_38
.LBB216_38:
	mov	r1, [r2]
	mov	r7, 1920233059
	mov	r6, r1
	mov	r5, r0
	jne	r1, r7, .LBB216_43
	jmp	.LBB216_39
.LBB216_39:                             // %.preheader5.i8.preheader
	mov	r4, mcasm_static_57712ba19d4ca0cf912b05bf8cff263b
	mul	r4, 4
	mov	r5, r0
	mov	rax, 4
.LBB216_40:                             // %.preheader5.i8
                                        // =>This Inner Loop Header: Depth=1
	mov	r6, r7
	rem	r6, 256
	mov	t0, r7
	div	t0, 256
	rem	t0, 256
	mov	t1, r7
	div	t1, 65536
	rem	t1, 256
	div	r7, 16777216
	rem	r7, 256
	mul	r7, r6
	mul	r7, t0
	mul	r7, t1
	jz	r7, .LBB216_113
	jmp	.LBB216_41
.LBB216_41:                             //   in Loop: Header=BB216_40 Depth=1
add	r5, 4
add	r4, 4
	mov	r6, r5
	div	r6, 4
	mov	r7, [r6]
	mov	r6, r4
	div	r6, 4
	mov	r6, [r6]
	je	r7, r6, .LBB216_40
	jmp	.LBB216_42
.LBB216_42:
	mov	r6, r7
.LBB216_43:
	mov	t0, r6
	rem	t0, 256
	mov	r7, 0
	jz	t0, .LBB216_48
	jmp	.LBB216_44
.LBB216_44:                             // %.preheader.i7.preheader
add	r5, 1
.LBB216_45:                             // %.preheader.i7
                                        // =>This Inner Loop Header: Depth=1
	mov	r7, r4
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r4
	rem	t0, 4
	div	t0, 2
	mov	t1, r4
	div	t1, 4
	mov	t1, [t1]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	div	t1, t0
	rem	t1, 256
	mov	t0, r6
	rem	t0, 256
	mov	r7, r6
	jne	t0, t1, .LBB216_47
	jmp	.LBB216_46
.LBB216_46:                             //   in Loop: Header=BB216_45 Depth=1
	mov	r7, r5
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r5
	rem	t0, 4
	div	t0, 2
	mul	t0, 65535
	mov	r6, r5
	div	r6, 4
	mov	r6, [r6]
add	t0, 1
	mul	t0, r7
add	r4, 1
	div	r6, t0
	rem	r6, 256
add	r5, 1
	mov	r7, 0
	jnz	r6, .LBB216_45
	jmp	.LBB216_47
.LBB216_47:
	rem	r7, 256
.LBB216_48:                             // %strcmp.exit9
	mov	r5, r4
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r4
	rem	r6, 4
	div	r6, 2
	div	r4, 4
	mov	r4, [r4]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r4, r6
	rem	r4, 256
	mov	rax, 4
	je	r7, r4, .LBB216_113
	jmp	.LBB216_49
.LBB216_49:
	mov	r4, mcasm_static_783e4eef4f6403f3b803c0eaf6fe77ad
	mul	r4, 4
	mov	r6, r1
	mov	r5, r0
	jnz	r3, .LBB216_55
	jmp	.LBB216_50
.LBB216_50:
	mov	r1, [r2]
	mov	r7, 1768384868
	mov	r6, r1
	mov	r5, r0
	jne	r1, r7, .LBB216_55
	jmp	.LBB216_51
.LBB216_51:                             // %.preheader5.i11.preheader
	mov	r4, mcasm_static_783e4eef4f6403f3b803c0eaf6fe77ad
	mul	r4, 4
	mov	r5, r0
	mov	rax, 5
.LBB216_52:                             // %.preheader5.i11
                                        // =>This Inner Loop Header: Depth=1
	mov	r6, r7
	rem	r6, 256
	mov	t0, r7
	div	t0, 256
	rem	t0, 256
	mov	t1, r7
	div	t1, 65536
	rem	t1, 256
	div	r7, 16777216
	rem	r7, 256
	mul	r7, r6
	mul	r7, t0
	mul	r7, t1
	jz	r7, .LBB216_113
	jmp	.LBB216_53
.LBB216_53:                             //   in Loop: Header=BB216_52 Depth=1
add	r5, 4
add	r4, 4
	mov	r6, r5
	div	r6, 4
	mov	r7, [r6]
	mov	r6, r4
	div	r6, 4
	mov	r6, [r6]
	je	r7, r6, .LBB216_52
	jmp	.LBB216_54
.LBB216_54:
	mov	r6, r7
.LBB216_55:
	mov	t0, r6
	rem	t0, 256
	mov	r7, 0
	jz	t0, .LBB216_60
	jmp	.LBB216_56
.LBB216_56:                             // %.preheader.i10.preheader
add	r5, 1
.LBB216_57:                             // %.preheader.i10
                                        // =>This Inner Loop Header: Depth=1
	mov	r7, r4
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r4
	rem	t0, 4
	div	t0, 2
	mov	t1, r4
	div	t1, 4
	mov	t1, [t1]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	div	t1, t0
	rem	t1, 256
	mov	t0, r6
	rem	t0, 256
	mov	r7, r6
	jne	t0, t1, .LBB216_59
	jmp	.LBB216_58
.LBB216_58:                             //   in Loop: Header=BB216_57 Depth=1
	mov	r7, r5
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r5
	rem	t0, 4
	div	t0, 2
	mul	t0, 65535
	mov	r6, r5
	div	r6, 4
	mov	r6, [r6]
add	t0, 1
	mul	t0, r7
add	r4, 1
	div	r6, t0
	rem	r6, 256
add	r5, 1
	mov	r7, 0
	jnz	r6, .LBB216_57
	jmp	.LBB216_59
.LBB216_59:
	rem	r7, 256
.LBB216_60:                             // %strcmp.exit12
	mov	r5, r4
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r4
	rem	r6, 4
	div	r6, 2
	div	r4, 4
	mov	r4, [r4]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r4, r6
	rem	r4, 256
	mov	rax, 5
	je	r7, r4, .LBB216_113
	jmp	.LBB216_61
.LBB216_61:
	mov	r4, mcasm_static_3d99be769b80cc7be91bb8d6ce33dd56
	mul	r4, 4
	mov	r6, r1
	mov	r5, r0
	jnz	r3, .LBB216_67
	jmp	.LBB216_62
.LBB216_62:
	mov	r1, [r2]
	mov	r7, 1885434471
	mov	r6, r1
	mov	r5, r0
	jne	r1, r7, .LBB216_67
	jmp	.LBB216_63
.LBB216_63:                             // %.preheader5.i14.preheader
	mov	r4, mcasm_static_3d99be769b80cc7be91bb8d6ce33dd56
	mul	r4, 4
	mov	r5, r0
	mov	rax, 6
.LBB216_64:                             // %.preheader5.i14
                                        // =>This Inner Loop Header: Depth=1
	mov	r6, r7
	rem	r6, 256
	mov	t0, r7
	div	t0, 256
	rem	t0, 256
	mov	t1, r7
	div	t1, 65536
	rem	t1, 256
	div	r7, 16777216
	rem	r7, 256
	mul	r7, r6
	mul	r7, t0
	mul	r7, t1
	jz	r7, .LBB216_113
	jmp	.LBB216_65
.LBB216_65:                             //   in Loop: Header=BB216_64 Depth=1
add	r5, 4
add	r4, 4
	mov	r6, r5
	div	r6, 4
	mov	r7, [r6]
	mov	r6, r4
	div	r6, 4
	mov	r6, [r6]
	je	r7, r6, .LBB216_64
	jmp	.LBB216_66
.LBB216_66:
	mov	r6, r7
.LBB216_67:
	mov	t0, r6
	rem	t0, 256
	mov	r7, 0
	jz	t0, .LBB216_72
	jmp	.LBB216_68
.LBB216_68:                             // %.preheader.i13.preheader
add	r5, 1
.LBB216_69:                             // %.preheader.i13
                                        // =>This Inner Loop Header: Depth=1
	mov	r7, r4
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r4
	rem	t0, 4
	div	t0, 2
	mov	t1, r4
	div	t1, 4
	mov	t1, [t1]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	div	t1, t0
	rem	t1, 256
	mov	t0, r6
	rem	t0, 256
	mov	r7, r6
	jne	t0, t1, .LBB216_71
	jmp	.LBB216_70
.LBB216_70:                             //   in Loop: Header=BB216_69 Depth=1
	mov	r7, r5
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r5
	rem	t0, 4
	div	t0, 2
	mul	t0, 65535
	mov	r6, r5
	div	r6, 4
	mov	r6, [r6]
add	t0, 1
	mul	t0, r7
add	r4, 1
	div	r6, t0
	rem	r6, 256
add	r5, 1
	mov	r7, 0
	jnz	r6, .LBB216_69
	jmp	.LBB216_71
.LBB216_71:
	rem	r7, 256
.LBB216_72:                             // %strcmp.exit15
	mov	r5, r4
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r4
	rem	r6, 4
	div	r6, 2
	div	r4, 4
	mov	r4, [r4]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r4, r6
	rem	r4, 256
	mov	rax, 6
	je	r7, r4, .LBB216_113
	jmp	.LBB216_73
.LBB216_73:
	mov	r4, mcasm_static_2e999608b1d92d11259d5f4e9114e0fe
	mul	r4, 4
	mov	r6, r1
	mov	r5, r0
	jnz	r3, .LBB216_79
	jmp	.LBB216_74
.LBB216_74:
	mov	r1, [r2]
	mov	r7, 1702326124
	mov	r6, r1
	mov	r5, r0
	jne	r1, r7, .LBB216_79
	jmp	.LBB216_75
.LBB216_75:                             // %.preheader5.i17.preheader
	mov	r4, mcasm_static_2e999608b1d92d11259d5f4e9114e0fe
	mul	r4, 4
	mov	r5, r0
	mov	rax, 7
.LBB216_76:                             // %.preheader5.i17
                                        // =>This Inner Loop Header: Depth=1
	mov	r6, r7
	rem	r6, 256
	mov	t0, r7
	div	t0, 256
	rem	t0, 256
	mov	t1, r7
	div	t1, 65536
	rem	t1, 256
	div	r7, 16777216
	rem	r7, 256
	mul	r7, r6
	mul	r7, t0
	mul	r7, t1
	jz	r7, .LBB216_113
	jmp	.LBB216_77
.LBB216_77:                             //   in Loop: Header=BB216_76 Depth=1
add	r5, 4
add	r4, 4
	mov	r6, r5
	div	r6, 4
	mov	r7, [r6]
	mov	r6, r4
	div	r6, 4
	mov	r6, [r6]
	je	r7, r6, .LBB216_76
	jmp	.LBB216_78
.LBB216_78:
	mov	r6, r7
.LBB216_79:
	mov	t0, r6
	rem	t0, 256
	mov	r7, 0
	jz	t0, .LBB216_84
	jmp	.LBB216_80
.LBB216_80:                             // %.preheader.i16.preheader
add	r5, 1
.LBB216_81:                             // %.preheader.i16
                                        // =>This Inner Loop Header: Depth=1
	mov	r7, r4
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r4
	rem	t0, 4
	div	t0, 2
	mov	t1, r4
	div	t1, 4
	mov	t1, [t1]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	div	t1, t0
	rem	t1, 256
	mov	t0, r6
	rem	t0, 256
	mov	r7, r6
	jne	t0, t1, .LBB216_83
	jmp	.LBB216_82
.LBB216_82:                             //   in Loop: Header=BB216_81 Depth=1
	mov	r7, r5
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r5
	rem	t0, 4
	div	t0, 2
	mul	t0, 65535
	mov	r6, r5
	div	r6, 4
	mov	r6, [r6]
add	t0, 1
	mul	t0, r7
add	r4, 1
	div	r6, t0
	rem	r6, 256
add	r5, 1
	mov	r7, 0
	jnz	r6, .LBB216_81
	jmp	.LBB216_83
.LBB216_83:
	rem	r7, 256
.LBB216_84:                             // %strcmp.exit18
	mov	r5, r4
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r4
	rem	r6, 4
	div	r6, 2
	div	r4, 4
	mov	r4, [r4]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r4, r6
	rem	r4, 256
	mov	rax, 7
	je	r7, r4, .LBB216_113
	jmp	.LBB216_85
.LBB216_85:
	mov	r4, mcasm_static_a95565bd4be744d05454e6139c462892
	mul	r4, 4
	mov	r6, r1
	mov	r5, r0
	jnz	r3, .LBB216_91
	jmp	.LBB216_86
.LBB216_86:
	mov	r1, [r2]
	mov	r7, 1852404336
	mov	r6, r1
	mov	r5, r0
	jne	r1, r7, .LBB216_91
	jmp	.LBB216_87
.LBB216_87:                             // %.preheader5.i20.preheader
	mov	r4, mcasm_static_a95565bd4be744d05454e6139c462892
	mul	r4, 4
	mov	r5, r0
	mov	rax, 8
.LBB216_88:                             // %.preheader5.i20
                                        // =>This Inner Loop Header: Depth=1
	mov	r6, r7
	rem	r6, 256
	mov	t0, r7
	div	t0, 256
	rem	t0, 256
	mov	t1, r7
	div	t1, 65536
	rem	t1, 256
	div	r7, 16777216
	rem	r7, 256
	mul	r7, r6
	mul	r7, t0
	mul	r7, t1
	jz	r7, .LBB216_113
	jmp	.LBB216_89
.LBB216_89:                             //   in Loop: Header=BB216_88 Depth=1
add	r5, 4
add	r4, 4
	mov	r6, r5
	div	r6, 4
	mov	r7, [r6]
	mov	r6, r4
	div	r6, 4
	mov	r6, [r6]
	je	r7, r6, .LBB216_88
	jmp	.LBB216_90
.LBB216_90:
	mov	r6, r7
.LBB216_91:
	mov	t0, r6
	rem	t0, 256
	mov	r7, 0
	jz	t0, .LBB216_96
	jmp	.LBB216_92
.LBB216_92:                             // %.preheader.i19.preheader
add	r5, 1
.LBB216_93:                             // %.preheader.i19
                                        // =>This Inner Loop Header: Depth=1
	mov	r7, r4
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r4
	rem	t0, 4
	div	t0, 2
	mov	t1, r4
	div	t1, 4
	mov	t1, [t1]
	mul	t0, 65535
add	t0, 1
	mul	t0, r7
	div	t1, t0
	rem	t1, 256
	mov	t0, r6
	rem	t0, 256
	mov	r7, r6
	jne	t0, t1, .LBB216_95
	jmp	.LBB216_94
.LBB216_94:                             //   in Loop: Header=BB216_93 Depth=1
	mov	r7, r5
	rem	r7, 2
	mul	r7, 255
add	r7, 1
	mov	t0, r5
	rem	t0, 4
	div	t0, 2
	mul	t0, 65535
	mov	r6, r5
	div	r6, 4
	mov	r6, [r6]
add	t0, 1
	mul	t0, r7
add	r4, 1
	div	r6, t0
	rem	r6, 256
add	r5, 1
	mov	r7, 0
	jnz	r6, .LBB216_93
	jmp	.LBB216_95
.LBB216_95:
	rem	r7, 256
.LBB216_96:                             // %strcmp.exit21
	mov	r5, r4
	rem	r5, 2
	mul	r5, 255
add	r5, 1
	mov	r6, r4
	rem	r6, 4
	div	r6, 2
	div	r4, 4
	mov	r4, [r4]
	mul	r6, 65535
add	r6, 1
	mul	r6, r5
	div	r4, r6
	rem	r4, 256
	mov	rax, 8
	je	r7, r4, .LBB216_113
	jmp	.LBB216_97
.LBB216_97:
	mov	r4, mcasm_static_4f167916e05ede7cbf4ec525c3c53469
	mul	r4, 4
	mov	r5, r0
	jnz	r3, .LBB216_103
	jmp	.LBB216_98
.LBB216_98:
	mov	r1, [r2]
	mov	r2, 1668183408
	mov	r5, r0
	jne	r1, r2, .LBB216_103
	jmp	.LBB216_99
.LBB216_99:                             // %.preheader5.i23.preheader
	mov	r4, mcasm_static_4f167916e05ede7cbf4ec525c3c53469
	mul	r4, 4
	mov	r5, r0
	mov	rax, 9
.LBB216_100:                            // %.preheader5.i23
                                        // =>This Inner Loop Header: Depth=1
	mov	r1, r2
	rem	r1, 256
	mov	r3, r2
	div	r3, 256
	rem	r3, 256
	mov	r6, r2
	div	r6, 65536
	rem	r6, 256
	div	r2, 16777216
	rem	r2, 256
	mul	r2, r1
	mul	r2, r3
	mul	r2, r6
	jz	r2, .LBB216_113
	jmp	.LBB216_101
.LBB216_101:                            //   in Loop: Header=BB216_100 Depth=1
add	r5, 4
add	r4, 4
	mov	r1, r5
	div	r1, 4
	mov	r2, [r1]
	mov	r1, r4
	div	r1, 4
	mov	r1, [r1]
	je	r2, r1, .LBB216_100
	jmp	.LBB216_102
.LBB216_102:
	mov	r1, r2
.LBB216_103:
	mov	r3, r1
	rem	r3, 256
	mov	r2, 0
	jz	r3, .LBB216_108
	jmp	.LBB216_104
.LBB216_104:                            // %.preheader.i22.preheader
add	r5, 1
.LBB216_105:                            // %.preheader.i22
                                        // =>This Inner Loop Header: Depth=1
	mov	r2, r4
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r4
	rem	r3, 4
	div	r3, 2
	mov	r6, r4
	div	r6, 4
	mov	r6, [r6]
	mul	r3, 65535
add	r3, 1
	mul	r3, r2
	div	r6, r3
	rem	r6, 256
	mov	r3, r1
	rem	r3, 256
	mov	r2, r1
	jne	r3, r6, .LBB216_107
	jmp	.LBB216_106
.LBB216_106:                            //   in Loop: Header=BB216_105 Depth=1
	mov	r2, r5
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r3, r5
	rem	r3, 4
	div	r3, 2
	mul	r3, 65535
	mov	r1, r5
	div	r1, 4
	mov	r1, [r1]
add	r3, 1
	mul	r3, r2
add	r4, 1
	div	r1, r3
	rem	r1, 256
add	r5, 1
	mov	r2, 0
	jnz	r1, .LBB216_105
	jmp	.LBB216_107
.LBB216_107:
	rem	r2, 256
.LBB216_108:                            // %strcmp.exit24
	mov	r1, r4
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mov	r3, r4
	rem	r3, 4
	div	r3, 2
	div	r4, 4
	mov	r4, [r4]
	mul	r3, 65535
add	r3, 1
	mul	r3, r1
	div	r4, r3
	rem	r4, 256
	mov	rax, 9
	je	r2, r4, .LBB216_113
	jmp	.LBB216_109
.LBB216_109:
	mov	r1, mcasm_static_629521432810321c3d2bf4270d6e9cbc
	mul	r1, 4
	mov	x0, r0
	call	strcmp
	mov	r0, rax
	mov	rax, 10
	jz	r0, .LBB216_113
	jmp	.LBB216_110
.LBB216_110:
	mov	r1, mcasm_static_9f0bf92ecbdff5e1b643e5907e78f427
	mul	r1, 4
	mov	r0, x0
	call	strcmp
	mov	r1, rax
	mov	rax, 11
	jz	r1, .LBB216_113
	jmp	.LBB216_111
.LBB216_111:
	mov	r1, mcasm_static_d78cec1e5a80dd5065d71be40d796c10
	mul	r1, 4
	mov	r0, x0
	call	strcmp
	mov	r0, rax
	mov	rax, 12
	jz	r0, .LBB216_113
	jmp	.LBB216_112
.LBB216_112:
	mov	rax, 0
.LBB216_113:                            // %strcmp.exit.thread
	mov	x0, [rsp]
add	rsp, 1
	ret
// -- End function
// -- Begin function iswctype
iswctype:                               // @iswctype
// %bb.0:
	mov	r2, 6
	mov	rax, 0
	jg	r1, r2, .LBB217_8
	jmp	.LBB217_1
.LBB217_1:
	mov	r2, 3
	jg	r1, r2, .LBB217_5
	jmp	.LBB217_2
.LBB217_2:
	mov	r2, 1
	je	r1, r2, .LBB217_15
	jmp	.LBB217_3
.LBB217_3:
	mov	r2, 2
	je	r1, r2, .LBB217_17
	jmp	.LBB217_4
.LBB217_4:
	mov	r2, 3
	je	r1, r2, .LBB217_19
	jmp	.LBB217_40
.LBB217_5:
	mov	r2, 4
	je	r1, r2, .LBB217_21
	jmp	.LBB217_6
.LBB217_6:
	mov	r2, 5
	je	r1, r2, .LBB217_23
	jmp	.LBB217_7
.LBB217_7:
	mov	r2, 6
	je	r1, r2, .LBB217_25
	jmp	.LBB217_40
.LBB217_8:
	mov	r2, 9
	jg	r1, r2, .LBB217_12
	jmp	.LBB217_9
.LBB217_9:
	mov	r2, 7
	je	r1, r2, .LBB217_27
	jmp	.LBB217_10
.LBB217_10:
	mov	r2, 8
	je	r1, r2, .LBB217_29
	jmp	.LBB217_11
.LBB217_11:
	mov	r2, 9
	je	r1, r2, .LBB217_31
	jmp	.LBB217_40
.LBB217_12:
	mov	r2, 10
	je	r1, r2, .LBB217_33
	jmp	.LBB217_13
.LBB217_13:
	mov	r2, 11
	je	r1, r2, .LBB217_35
	jmp	.LBB217_14
.LBB217_14:
	mov	r2, 12
	je	r1, r2, .LBB217_37
	jmp	.LBB217_40
.LBB217_15:
	mov	r1, r0
add	r1, -2147483648
	mov	r2, -2147483521
	jg	r1, r2, .LBB217_40
	jmp	.LBB217_16
.LBB217_16:
	mov	r1, r0
	rem	r1, 32
	mov	r2, r0
	div	r2, 64
	rem	r2, 2
	mul	r2, 64
	add	r2, r1
add	r2, 2147483583
add	r0, 2147483600
	inline execute store success score r0 vm_regs unless score r0 vm_regs matches -2147483638..
	inline execute store success score r1 vm_regs unless score r2 vm_regs matches -2147483622..
	mov	r2, r0
	add	r2, r1
	rem	r1, 16
	rem	r0, 16
	mul	r0, 16
	add	r0, r1
	inline execute store result storage std:vm bitand.idx int 1 run scoreboard players get r0 vm_regs
	inline function std:_internal/bit_and_nibble with storage std:vm bitand
	mov	r0, rax
	mov	rax, r2
	sub	rax, r0
	jmp	.LBB217_40
.LBB217_17:
	mov	r1, r0
add	r1, -2147483648
	mov	r2, -2147483521
	jg	r1, r2, .LBB217_40
	jmp	.LBB217_18
.LBB217_18:
	mov	r1, r0
	rem	r1, 32
	div	r0, 64
	rem	r0, 2
	mul	r0, 64
	add	r0, r1
add	r0, 2147483583
	inline execute store success score rax vm_regs unless score r0 vm_regs matches -2147483622..
	jmp	.LBB217_40
.LBB217_19:
	mov	r1, r0
add	r1, -2147483648
	mov	r2, -2147483521
	jg	r1, r2, .LBB217_40
	jmp	.LBB217_20
.LBB217_20:
	inline execute store success score r1 vm_regs if score r0 vm_regs matches 32
	inline execute store success score r0 vm_regs if score r0 vm_regs matches 9
	mov	r2, r1
	add	r2, r0
	rem	r0, 16
	rem	r1, 16
	mul	r1, 16
	add	r1, r0
	inline execute store result storage std:vm bitand.idx int 1 run scoreboard players get r1 vm_regs
	inline function std:_internal/bit_and_nibble with storage std:vm bitand
	mov	r0, rax
	mov	rax, r2
	sub	rax, r0
	jmp	.LBB217_40
.LBB217_21:
	mov	r1, r0
add	r1, -2147483648
	mov	r2, -2147483521
	jg	r1, r2, .LBB217_40
	jmp	.LBB217_22
.LBB217_22:
	inline execute store success score r1 vm_regs unless score r0 vm_regs matches 32..
	inline execute store success score r0 vm_regs if score r0 vm_regs matches 127
	mov	r2, r1
	add	r2, r0
	rem	r0, 16
	rem	r1, 16
	mul	r1, 16
	add	r1, r0
	inline execute store result storage std:vm bitand.idx int 1 run scoreboard players get r1 vm_regs
	inline function std:_internal/bit_and_nibble with storage std:vm bitand
	mov	r0, rax
	mov	rax, r2
	sub	rax, r0
	jmp	.LBB217_40
.LBB217_23:
	mov	r1, r0
add	r1, -2147483648
	mov	r2, -2147483521
	jg	r1, r2, .LBB217_40
	jmp	.LBB217_24
.LBB217_24:
add	r0, 2147483600
	inline execute store success score rax vm_regs unless score r0 vm_regs matches -2147483638..
	jmp	.LBB217_40
.LBB217_25:
	mov	r1, r0
add	r1, -2147483648
	mov	r2, -2147483521
	jg	r1, r2, .LBB217_40
	jmp	.LBB217_26
.LBB217_26:
add	r0, 2147483615
	inline execute store success score rax vm_regs unless score r0 vm_regs matches -2147483554..
	jmp	.LBB217_40
.LBB217_27:
	mov	r1, r0
add	r1, -2147483648
	mov	r2, -2147483521
	jg	r1, r2, .LBB217_40
	jmp	.LBB217_28
.LBB217_28:
add	r0, 2147483551
	inline execute store success score rax vm_regs unless score r0 vm_regs matches -2147483622..
	jmp	.LBB217_40
.LBB217_29:
	mov	r1, r0
add	r1, -2147483648
	mov	r2, -2147483521
	jg	r1, r2, .LBB217_40
	jmp	.LBB217_30
.LBB217_30:
add	r0, 2147483616
	inline execute store success score rax vm_regs unless score r0 vm_regs matches -2147483553..
	jmp	.LBB217_40
.LBB217_31:
	mov	r1, r0
add	r1, 2147483521
	mov	r2, 2147483554
	jl	r1, r2, .LBB217_40
	jmp	.LBB217_32
.LBB217_32:
	mov	r1, r0
	rem	r1, 32
	mov	r2, r0
	div	r2, 64
	rem	r2, 2
	mul	r2, 64
	add	r2, r1
add	r2, 2147483557
	inline execute store success score r1 vm_regs unless score r2 vm_regs matches 2147483622..
add	r0, 2147483590
	inline execute store success score r0 vm_regs unless score r0 vm_regs matches 2147483638..
	rem	r1, 16
	rem	r0, 16
	mul	r0, 16
	add	r0, r1
	inline execute store result storage std:vm bitand.idx int 1 run scoreboard players get r0 vm_regs
	inline function std:_internal/bit_and_nibble with storage std:vm bitand
	mov	r0, rax
	mov	rax, r0
	jmp	.LBB217_40
.LBB217_33:
	mov	r1, r0
add	r1, -2147483648
	mov	r2, -2147483521
	jg	r1, r2, .LBB217_40
	jmp	.LBB217_34
.LBB217_34:
	mov	r1, r0
add	r1, 2147483639
	mov	r2, -2147483624
	jl	r1, r2, .LBB217_39
	jmp	.LBB217_40
.LBB217_35:
	mov	r1, r0
add	r1, -2147483648
	mov	r2, -2147483521
	jg	r1, r2, .LBB217_40
	jmp	.LBB217_36
.LBB217_36:
add	r0, 2147483583
	inline execute store success score rax vm_regs unless score r0 vm_regs matches -2147483622..
	jmp	.LBB217_40
.LBB217_37:
	mov	r1, r0
add	r1, -2147483648
	mov	r2, -2147483521
	jg	r1, r2, .LBB217_40
	jmp	.LBB217_38
.LBB217_38:
	mov	r1, r0
add	r1, 2147483600
	inline execute store success score r1 vm_regs unless score r1 vm_regs matches -2147483638..
	mov	r2, r0
	rem	r2, 32
	div	r0, 64
	rem	r0, 2
	mul	r0, 64
	add	r0, r2
add	r0, 2147483583
	inline execute store success score r0 vm_regs unless score r0 vm_regs matches -2147483642..
	mov	r2, r1
	add	r2, r0
	rem	r0, 16
	rem	r1, 16
	mul	r1, 16
	add	r1, r0
	inline execute store result storage std:vm bitand.idx int 1 run scoreboard players get r1 vm_regs
	inline function std:_internal/bit_and_nibble with storage std:vm bitand
	mov	r0, rax
	mov	rax, r2
	sub	rax, r0
	jmp	.LBB217_40
.LBB217_39:                             // %switch.lookup
add	r0, -9
	mov	r1, r0
	div	r1, 4
	rem	r1, 2
	mul	r1, 15
add	r1, 1
	mov	r2, r0
	div	r2, 2
	rem	r2, 2
	mul	r2, 3
add	r2, 1
	mul	r2, r1
	mov	r1, r0
	div	r1, 8
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mul	r1, r2
	mov	r2, r0
	div	r2, 16
	rem	r2, 2
	mul	r2, 65535
add	r2, 1
	mul	r2, r1
	mov	rax, 8388639
	div	rax, r2
	rem	r0, 2
add	r0, 1
	div	rax, r0
.LBB217_40:                             // %ispunct.exit
	rem	rax, 2
	ret
// -- End function
// -- Begin function wctrans
wctrans:                                // @wctrans
// %bb.0:
	mov	r2, r0
	rem	r2, 4
	jz	r2, .LBB218_2
	jmp	.LBB218_1
.LBB218_1:
	mov	r3, r0
	rem	r3, 2
	mul	r3, 255
add	r3, 1
	mov	r4, r2
	div	r4, 2
	mov	r1, r0
	div	r1, 4
	mov	r1, [r1]
	mul	r4, 65535
add	r4, 1
	mul	r4, r3
	div	r1, r4
	rem	r1, 256
	mov	r3, mcasm_static_2c7aba3cff1fb596b8626ffb2f7b47b5
	mul	r3, 4
	mov	r5, r1
	mov	r4, r0
	jmp	.LBB218_7
.LBB218_2:
	mov	r1, r0
	div	r1, 4
	mov	r1, [r1]
	mov	r7, mcasm_static_2c7aba3cff1fb596b8626ffb2f7b47b5
	mov	r3, mcasm_static_2c7aba3cff1fb596b8626ffb2f7b47b5
	mov	r6, 1869377396
	mul	r3, 4
	mov	r5, r1
	mov	r4, r0
	jne	r1, r6, .LBB218_7
	jmp	.LBB218_3
.LBB218_3:                              // %.preheader5.i.preheader
	mul	r7, 4
	mov	r3, r7
	mov	r4, r0
	mov	rax, 1
.LBB218_4:                              // %.preheader5.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r5, r6
	rem	r5, 256
	mov	r7, r6
	div	r7, 256
	rem	r7, 256
	mov	t0, r6
	div	t0, 65536
	rem	t0, 256
	div	r6, 16777216
	rem	r6, 256
	mul	r6, r5
	mul	r6, r7
	mul	r6, t0
	jz	r6, .LBB218_26
	jmp	.LBB218_5
.LBB218_5:                              //   in Loop: Header=BB218_4 Depth=1
add	r4, 4
add	r3, 4
	mov	r5, r4
	div	r5, 4
	mov	r6, [r5]
	mov	r5, r3
	div	r5, 4
	mov	r5, [r5]
	je	r6, r5, .LBB218_4
	jmp	.LBB218_6
.LBB218_6:
	mov	r5, r6
.LBB218_7:
	mov	r7, r5
	rem	r7, 256
	mov	r6, 0
	jz	r7, .LBB218_12
	jmp	.LBB218_8
.LBB218_8:                              // %.preheader.i.preheader
add	r4, 1
.LBB218_9:                              // %.preheader.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r6, r3
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r3
	rem	r7, 4
	div	r7, 2
	mov	t0, r3
	div	t0, 4
	mov	t0, [t0]
	mul	r7, 65535
add	r7, 1
	mul	r7, r6
	div	t0, r7
	rem	t0, 256
	mov	r7, r5
	rem	r7, 256
	mov	r6, r5
	jne	r7, t0, .LBB218_11
	jmp	.LBB218_10
.LBB218_10:                             //   in Loop: Header=BB218_9 Depth=1
	mov	r6, r4
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mov	r7, r4
	rem	r7, 4
	div	r7, 2
	mul	r7, 65535
	mov	r5, r4
	div	r5, 4
	mov	r5, [r5]
add	r7, 1
	mul	r7, r6
add	r3, 1
	div	r5, r7
	rem	r5, 256
add	r4, 1
	mov	r6, 0
	jnz	r5, .LBB218_9
	jmp	.LBB218_11
.LBB218_11:
	rem	r6, 256
.LBB218_12:                             // %strcmp.exit
	mov	r4, r3
	rem	r4, 2
	mul	r4, 255
add	r4, 1
	mov	r5, r3
	rem	r5, 4
	div	r5, 2
	div	r3, 4
	mov	r3, [r3]
	mul	r5, 65535
add	r5, 1
	mul	r5, r4
	div	r3, r5
	rem	r3, 256
	mov	rax, 1
	je	r6, r3, .LBB218_26
	jmp	.LBB218_13
.LBB218_13:
	mov	r3, mcasm_static_ed14ae5a7630cfabd2f4b00049ab2025
	mul	r3, 4
	jnz	r2, .LBB218_19
	jmp	.LBB218_14
.LBB218_14:
	mov	r1, r0
	div	r1, 4
	mov	r1, [r1]
	mov	r2, 1886744436
	jne	r1, r2, .LBB218_19
	jmp	.LBB218_15
.LBB218_15:                             // %.preheader5.i2.preheader
	mov	r3, mcasm_static_ed14ae5a7630cfabd2f4b00049ab2025
	mul	r3, 4
.LBB218_16:                             // %.preheader5.i2
                                        // =>This Inner Loop Header: Depth=1
	mov	r1, r2
	rem	r1, 256
	mov	r4, r2
	div	r4, 256
	rem	r4, 256
	mov	r5, r2
	div	r5, 65536
	rem	r5, 256
	div	r2, 16777216
	rem	r2, 256
	mul	r2, r1
	mul	r2, r4
	mul	r2, r5
	jz	r2, .LBB218_25
	jmp	.LBB218_17
.LBB218_17:                             //   in Loop: Header=BB218_16 Depth=1
add	r0, 4
add	r3, 4
	mov	r1, r0
	div	r1, 4
	mov	r2, [r1]
	mov	r1, r3
	div	r1, 4
	mov	r1, [r1]
	je	r2, r1, .LBB218_16
	jmp	.LBB218_18
.LBB218_18:
	mov	r1, r2
.LBB218_19:
	mov	r4, r1
	rem	r4, 256
	mov	rax, 0
	mov	r2, 0
	jz	r4, .LBB218_24
	jmp	.LBB218_20
.LBB218_20:                             // %.preheader.i1.preheader
add	r0, 1
.LBB218_21:                             // %.preheader.i1
                                        // =>This Inner Loop Header: Depth=1
	mov	r2, r3
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r4, r3
	rem	r4, 4
	div	r4, 2
	mov	r5, r3
	div	r5, 4
	mov	r5, [r5]
	mul	r4, 65535
add	r4, 1
	mul	r4, r2
	div	r5, r4
	rem	r5, 256
	mov	r4, r1
	rem	r4, 256
	mov	r2, r1
	jne	r4, r5, .LBB218_23
	jmp	.LBB218_22
.LBB218_22:                             //   in Loop: Header=BB218_21 Depth=1
	mov	r2, r0
	rem	r2, 2
	mul	r2, 255
add	r2, 1
	mov	r4, r0
	rem	r4, 4
	div	r4, 2
	mul	r4, 65535
	mov	r1, r0
	div	r1, 4
	mov	r1, [r1]
add	r4, 1
	mul	r4, r2
add	r3, 1
	div	r1, r4
	rem	r1, 256
add	r0, 1
	mov	r2, 0
	jnz	r1, .LBB218_21
	jmp	.LBB218_23
.LBB218_23:
	rem	r2, 256
.LBB218_24:                             // %strcmp.exit3
	mov	r0, r3
	rem	r0, 2
	mul	r0, 255
add	r0, 1
	mov	r1, r3
	rem	r1, 4
	div	r1, 2
	div	r3, 4
	mov	r3, [r3]
	mul	r1, 65535
add	r1, 1
	mul	r1, r0
	div	r3, r1
	rem	r3, 256
	jne	r2, r3, .LBB218_26
	jmp	.LBB218_25
.LBB218_25:                             // %strcmp.exit3.thread
	mov	rax, 2
.LBB218_26:                             // %strcmp.exit.thread
	ret
// -- End function
// -- Begin function towctrans
towctrans:                              // @towctrans
// %bb.0:
	mov	r2, 2
	mov	rax, r0
	je	r1, r2, .LBB219_5
	jmp	.LBB219_1
.LBB219_1:
	mov	r0, 1
	jne	r1, r0, .LBB219_8
	jmp	.LBB219_2
.LBB219_2:
	mov	r0, rax
add	r0, -2147483648
	mov	r1, -2147483521
	jg	r0, r1, .LBB219_8
	jmp	.LBB219_3
.LBB219_3:
	mov	r0, rax
add	r0, 2147483557
	mov	r1, 2147483622
	jl	r0, r1, .LBB219_8
	jmp	.LBB219_4
.LBB219_4:
add	rax, 32
	jmp	.LBB219_8
.LBB219_5:
	mov	r0, rax
add	r0, -2147483648
	mov	r1, -2147483521
	jg	r0, r1, .LBB219_8
	jmp	.LBB219_6
.LBB219_6:
	mov	r0, rax
add	r0, 2147483525
	mov	r1, 2147483622
	jl	r0, r1, .LBB219_8
	jmp	.LBB219_7
.LBB219_7:
add	rax, -32
.LBB219_8:
	ret
// -- End function
static mcasm_static_09219e9c9168507a572d54a64861d1a1 [67]
static mcasm_static_9317c33de01f2f68f43aaacf2173602d [67]
static mcasm_static_97a9cde00ca273e8f8850f5ff6772d85 [1230196560, 88]
static mcasm_static_0ca18dc6c7407d464c08880073795a58 [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2139062143, 2139062143]
static mcasm_static_d701b5dce02c7b559e1a069c5600aa7e [46]
static mcasm_static_fe6102167b8dd44b057ce42fb8e4b15c [0]
static mcasm_static_58ced05d1f787fe03c9cfb202d9610a0 [0, 0, 0, 0, 0, 0, 0]
static mcasm_static_05d4e15dd2ed070a8e93a59bfc035e21 [0]
static mcasm_static_237e432c3d18ae5fdfed1eb62c230ffd [0]
static mcasm_static_e0fb6a589b73ab9938676f3dc01a3c8d [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
static mcasm_static_5ba6b95bc6c49106d0ddab21811f428e [1819635240, 10604]
static mcasm_static_642c9e643c107493f458c9ad08d5542a [858927408, 926299444, 1111570744, 1178944579, 1246316615, 1313688651, 1381060687, 1448432723, 1515804759, 0]
static mcasm_static_4f50d417a2235afe2f73dae90f4d277f [0]
static mcasm_static_c9fc1c90045f3677bbcb41e788f1be6d [5128526]
static mcasm_static_7027c027df22c4272771e72cb0834ecb [4607561]
static mcasm_static_ae1ee433e898fbebe332713895a0ca5e [0]
static mcasm_static_dd41dd3d516ac085a65f36d5d7992547 [5136718]
static mcasm_static_5f339c1c547c65826c99b86c51aa66cc [7233902]
static mcasm_static_bce6b3ce2d159fec8b82a3c0c07d4682 [1768320585, 2037672302, 0]
static mcasm_static_a2e9d3ee7c5bfc30424be8b780b9f6c5 [6712937]
static mcasm_static_7601f0ef9bca0b9a86bb0880c4f62112 [1718503725, 1953066601, 121]
static mcasm_static_27a62d0ba77357b7c49a10c587cb217e [1718511917, 0]
static mcasm_static_50c48ff16e394687ffbdcdf7377a60f7 [825241648, 858796592, 892351536, 925906480, 959461424, 825307185, 858862129, 892417073, 925972017, 959526961, 825372722, 858927666, 892482610, 926037554, 959592498, 825438259, 858993203, 892548147, 926103091, 959658035, 825503796, 859058740, 892613684, 926168628, 959723572, 825569333, 859124277, 892679221, 926234165, 959789109, 825634870, 859189814, 892744758, 926299702, 959854646, 825700407, 859255351, 892810295, 926365239, 959920183, 825765944, 859320888, 892875832, 926430776, 959985720, 825831481, 859386425, 892941369, 926496313, 960051257, 0]
static mcasm_static_adf5165c6cc7f6256c6c2031663a1e3c [858927408, 926299444, 1650538808, 1717920867, 1785292903, 1852664939, 1920036975, 1987409011, 2054781047, 0]
static mcasm_static_ec368ae398e631dc85cc2dab5c582524 [0, 0, 0, 0, 0, 0, 0, 0]
static mcasm_static_50602a1580ab8762fe6e0bf21206ef78 [825241648, 858796592, 892351536, 925906480, 959461424, 825307185, 858862129, 892417073, 925972017, 959526961, 825372722, 858927666, 892482610, 926037554, 959592498, 825438259, 858993203, 892548147, 926103091, 959658035, 825503796, 859058740, 892613684, 926168628, 959723572, 825569333, 859124277, 892679221, 926234165, 959789109, 825634870, 859189814, 892744758, 926299702, 959854646, 825700407, 859255351, 892810295, 926365239, 959920183, 825765944, 859320888, 892875832, 926430776, 959985720, 825831481, 859386425, 892941369, 926496313, 960051257]
static mcasm_static_9f7490340406cb593dc78d71194c1f96 [0]
static mcasm_static_dcf1ab166c9443c19bcdc258c9015825 [1970170977, 109]
static mcasm_static_52ede1d4149dba9ad63784afb2a4a286 [1752198241, 97]
static mcasm_static_f58ad99e640348c0f66eb316ce5bd088 [1851878498, 107]
static mcasm_static_57712ba19d4ca0cf912b05bf8cff263b [1920233059, 108]
static mcasm_static_783e4eef4f6403f3b803c0eaf6fe77ad [1768384868, 116]
static mcasm_static_3d99be769b80cc7be91bb8d6ce33dd56 [1885434471, 104]
static mcasm_static_2e999608b1d92d11259d5f4e9114e0fe [1702326124, 114]
static mcasm_static_a95565bd4be744d05454e6139c462892 [1852404336, 116]
static mcasm_static_4f167916e05ede7cbf4ec525c3c53469 [1668183408, 116]
static mcasm_static_629521432810321c3d2bf4270d6e9cbc [1667330163, 101]
static mcasm_static_9f0bf92ecbdff5e1b643e5907e78f427 [1701867637, 114]
static mcasm_static_d78cec1e5a80dd5065d71be40d796c10 [1734960248, 29801]
static mcasm_static_2c7aba3cff1fb596b8626ffb2f7b47b5 [1869377396, 7497079]
static mcasm_static_ed14ae5a7630cfabd2f4b00049ab2025 [1886744436, 7497072]
static mcasm_static_e275a564673ff1f841ce9427a05616ee [0, 0, 0]

#ifndef __mcasm_and_85_defined
#define __mcasm_and_85_defined 1
__mcasm_and_85:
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
	div	t4, 256
	div	t5, 256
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
	div	t4, 256
	div	t5, 256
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
	div	t4, 256
	div	t5, 256
	mov	rax, t4
	rem	rax, t6
	mul	rax, t6
	mov	t3, t5
	rem	t3, t6
	add	rax, t3
	inline execute store result storage std:vm bitand.idx int 1 run scoreboard players get rax vm_regs
	inline function std:_internal/bit_and_nibble with storage std:vm bitand
	mul	rax, 16777216
	add	rax, t7
	ret
#endif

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

export _ll_shared:z/__mc_str_begin_rt_0:
    inline data modify storage std:vm s1 set value {str: "", next: ""}
    inline $data modify storage std:vm s1.str set from storage std:vm char2str_map."$(a)"
	ret

export _ll_shared:z/__mc_str_begin_rt_1:
    inline $data modify storage std:vm s1.next set from storage std:vm char2str_map."$(a)"
    inline function std:_internal/merge_string with storage std:vm s1
	ret

#ifdef __CLANG_MC_MC263
#include "compute_26_3/mathf.mch"
#endif
