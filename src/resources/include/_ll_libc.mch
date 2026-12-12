#once

#include "_ll_std"

// -- Begin function cabs
cabs:                                   // @cabs
// %bb.0:
sub	rsp, 16
	mov	[rsp+12], x0
	mov	[rsp+8], x1
	mov	[rsp+4], x2
	mov	[rsp], x3
	mov	x0, [r0]
	mov	r3, r0
add	r3, 4
	mov	r1, r0
add	r1, 8
	mov	r2, [r1]
add	r0, 12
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
	mov	x2, [rsp+4]
	mov	x1, [rsp+8]
	mov	x0, [rsp+12]
add	rsp, 16
	jmp	sqrt
// -- End function
// -- Begin function creal
creal:                                  // @creal
// %bb.0:
	mov	rax, [r0]
add	r0, 4
	mov	t0, [r0]
	ret
// -- End function
// -- Begin function cimag
cimag:                                  // @cimag
// %bb.0:
	mov	r1, r0
add	r1, 8
	mov	rax, [r1]
add	r0, 12
	mov	t0, [r0]
	ret
// -- End function
// -- Begin function cabsf
cabsf:                                  // @cabsf
// %bb.0:
sub	rsp, 8
	mov	[rsp+4], x0
	mov	[rsp], x1
	mov	x0, [r0]
add	r0, 4
	mov	r0, [r0]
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
	call	__extendsfdf2
	mov	r1, t0
	mov	r0, rax
	call	sqrt
	mov	r1, t0
	mov	r0, rax
	call	__truncdfsf2
	mov	x1, [rsp]
	mov	x0, [rsp+4]
add	rsp, 8
	ret
// -- End function
// -- Begin function crealf
crealf:                                 // @crealf
// %bb.0:
	mov	rax, [r0]
	ret
// -- End function
// -- Begin function cimagf
cimagf:                                 // @cimagf
// %bb.0:
add	r0, 4
	mov	rax, [r0]
	ret
// -- End function
// -- Begin function cabsl
cabsl:                                  // @cabsl
// %bb.0:
sub	rsp, 16
	mov	[rsp+12], x0
	mov	[rsp+8], x1
	mov	[rsp+4], x2
	mov	[rsp], x3
	mov	x0, [r0]
	mov	r3, r0
add	r3, 4
	mov	r1, r0
add	r1, 8
	mov	r2, [r1]
add	r0, 12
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
	mov	x2, [rsp+4]
	mov	x1, [rsp+8]
	mov	x0, [rsp+12]
add	rsp, 16
	jmp	sqrt
// -- End function
// -- Begin function creall
creall:                                 // @creall
// %bb.0:
	mov	rax, [r0]
add	r0, 4
	mov	t0, [r0]
	ret
// -- End function
// -- Begin function cimagl
cimagl:                                 // @cimagl
// %bb.0:
	mov	r1, r0
add	r1, 8
	mov	rax, [r1]
add	r0, 12
	mov	t0, [r0]
	ret
// -- End function
// -- Begin function conj
conj:                                   // @conj
// %bb.0:
sub	rsp, 20
	mov	[rsp+16], x0
	mov	[rsp+12], x1
	mov	[rsp+8], x2
	mov	[rsp+4], x3
	mov	[rsp], x4
	mov	x0, [r1]
	mov	r2, r1
add	r2, 4
	mov	r3, r1
add	r3, 8
	mov	x1, [r3]
add	r1, 12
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
	mov	[x4], rax
	mov	r1, x4
add	r1, 4
	mov	[r1], t0
	mov	[r0], x1
add	x4, 12
	mov	[x4], x2
	mov	x4, [rsp]
	mov	x3, [rsp+4]
	mov	x2, [rsp+8]
	mov	x1, [rsp+12]
	mov	x0, [rsp+16]
add	rsp, 20
	ret
// -- End function
// -- Begin function conjf
conjf:                                  // @conjf
// %bb.0:
sub	rsp, 12
	mov	[rsp+8], x0
	mov	[rsp+4], x1
	mov	[rsp], x2
	mov	x0, [r1]
add	r1, 4
	mov	x1, [r1]
	mov	r1, -2147483648
	mov	x2, r0
	mov	r0, x1
	call	__mulsf3
	mov	r0, x0
	mov	r1, rax
	call	__addsf3
add	x1, -2147483648
	mov	[x2], rax
add	x2, 4
	mov	[x2], x1
	mov	x2, [rsp]
	mov	x1, [rsp+4]
	mov	x0, [rsp+8]
add	rsp, 12
	ret
// -- End function
// -- Begin function conjl
conjl:                                  // @conjl
// %bb.0:
sub	rsp, 20
	mov	[rsp+16], x0
	mov	[rsp+12], x1
	mov	[rsp+8], x2
	mov	[rsp+4], x3
	mov	[rsp], x4
	mov	x0, [r1]
	mov	r2, r1
add	r2, 4
	mov	r3, r1
add	r3, 8
	mov	x1, [r3]
add	r1, 12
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
	mov	[x4], rax
	mov	r1, x4
add	r1, 4
	mov	[r1], t0
	mov	[r0], x1
add	x4, 12
	mov	[x4], x2
	mov	x4, [rsp]
	mov	x3, [rsp+4]
	mov	x2, [rsp+8]
	mov	x1, [rsp+12]
	mov	x0, [rsp+16]
add	rsp, 20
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
sub	rsp, 20
	mov	[rsp+16], x0
	mov	[rsp+12], x1
	mov	[rsp+8], x2
	mov	[rsp+4], x3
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
add	r0, 4
	mov	[r0], t0
	mov	r0, rax
	div	r0, 65536
	rem	r0, 65536
	mov	r1, x3
	rem	r1, 65536
	mov	r2, r0
	mul	r2, r1
	mov	r3, rax
	rem	r3, 65536
	mul	r1, r3
	div	r1, 65536
	rem	r1, 65536
	add	r1, r2
	mov	[x1], rax
	mov	r2, r1
	div	r2, 65536
	rem	r2, 65536
	rem	r1, 65536
	mov	r4, x3
	div	r4, 65536
	rem	r4, 65536
	mul	r3, r4
	add	r3, r1
	div	r3, 65536
	rem	r3, 65536
	add	r3, r2
	mul	r4, r0
	add	r4, r3
	mul	x4, rax
	add	x4, r4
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
	mov	[r0], x2
add	x1, 12
	mov	[x1], x0
	mov	x4, [rsp]
	mov	x3, [rsp+4]
	mov	x2, [rsp+8]
	mov	x1, [rsp+12]
	mov	x0, [rsp+16]
add	rsp, 20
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
	mov	rax, mcasm_static_e4b29910a820d721b23732f7918cbcda
	jz	r1, .LBB30_25
	jmp	.LBB30_2
.LBB30_2:
	mov	r0, [r1]
	rem	r0, 256
	jz	r0, .LBB30_25
	jmp	.LBB30_3
.LBB30_3:
	mov	r3, r1
	rem	r3, 4
	mov	r2, r0
	jnz	r3, .LBB30_6
	jmp	.LBB30_4
.LBB30_4:
	mov	r2, [r1]
	mov	r4, 67
	je	r2, r4, .LBB30_25
	jmp	.LBB30_5
.LBB30_5:
	mov	r4, r2
	rem	r4, 256
	jz	r4, .LBB30_13
	jmp	.LBB30_6
.LBB30_6:                               // %.preheader.i.preheader
	mov	r4, 0
.LBB30_7:                               // %.preheader.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r5, mcasm_static_e83f1b99bc63463317f5508201b13cc0
	add	r5, r4
	mov	r5, [r5]
	rem	r5, 256
	mov	r6, r2
	rem	r6, 256
	jne	r6, r5, .LBB30_10
	jmp	.LBB30_8
.LBB30_8:                               //   in Loop: Header=BB30_7 Depth=1
	mov	r2, r1
	add	r2, r4
add	r2, 1
	mov	r2, [r2]
	rem	r2, 256
add	r4, 1
	jnz	r2, .LBB30_7
	jmp	.LBB30_9
.LBB30_9:                               // %strcmp.exitsplit
	mov	r5, mcasm_static_e83f1b99bc63463317f5508201b13cc0
	add	r5, r4
	mov	r2, 0
	jmp	.LBB30_11
.LBB30_10:                              // %.preheader.i.strcmp.exit_crit_edge
	mov	r5, mcasm_static_e83f1b99bc63463317f5508201b13cc0
	add	r5, r4
.LBB30_11:                              // %strcmp.exit
	mov	r4, [r5]
	rem	r4, 256
	rem	r2, 256
	mov	rax, mcasm_static_e4b29910a820d721b23732f7918cbcda
	je	r2, r4, .LBB30_25
	jmp	.LBB30_12
.LBB30_12:
	mov	r2, mcasm_static_96ffff71a98baf5014a44348cb3f4b87
	jnz	r3, .LBB30_18
	jmp	.LBB30_13
.LBB30_13:                              // %.thread24
	mov	r0, [r1]
	mov	r3, 1230196560
	mov	r2, mcasm_static_96ffff71a98baf5014a44348cb3f4b87
	jne	r0, r3, .LBB30_18
	jmp	.LBB30_14
.LBB30_14:                              // %.preheader5.i2.preheader
	mov	r0, -2139062144
.LBB30_15:                              // %.preheader5.i2
                                        // =>This Inner Loop Header: Depth=1
	mov	r4, 16843008
	sub	r4, r3
	mov	t4, r4
	mov	t5, r3
	call	__mcasm_and_255
	mov	r3, rax
	mov	r4, 16843008
	sub	r4, r3
	mov	r3, r4
	div	r3, 32768
	rem	r3, 2
	mul	r3, 32768
	mov	r5, r4
	div	r5, 128
	rem	r5, 2
	mul	r5, 128
	add	r5, r3
	mov	r3, r4
	div	r3, 8388608
	rem	r3, 2
	mul	r3, 8388608
	add	r3, r5
	div	r4, 1073741824
	div	r4, 2
	mul	r4, -2147483648
	add	r4, r3
	jne	r4, r0, .LBB30_24
	jmp	.LBB30_16
.LBB30_16:                              //   in Loop: Header=BB30_15 Depth=1
add	r1, 4
add	r2, 4
	mov	r3, [r1]
	mov	r4, [r2]
	je	r3, r4, .LBB30_15
	jmp	.LBB30_17
.LBB30_17:
	mov	r0, r3
.LBB30_18:
	mov	r4, r0
	rem	r4, 256
	mov	rax, 0
	mov	r3, 0
	jz	r4, .LBB30_23
	jmp	.LBB30_19
.LBB30_19:                              // %.preheader.i1.preheader
add	r1, 1
.LBB30_20:                              // %.preheader.i1
                                        // =>This Inner Loop Header: Depth=1
	mov	r4, [r2]
	rem	r4, 256
	mov	r5, r0
	rem	r5, 256
	mov	r3, r0
	jne	r5, r4, .LBB30_22
	jmp	.LBB30_21
.LBB30_21:                              //   in Loop: Header=BB30_20 Depth=1
	mov	r0, [r1]
add	r2, 1
	rem	r0, 256
add	r1, 1
	mov	r3, 0
	jnz	r0, .LBB30_20
	jmp	.LBB30_22
.LBB30_22:
	rem	r3, 256
.LBB30_23:                              // %strcmp.exit3
	mov	r0, [r2]
	rem	r0, 256
	jne	r3, r0, .LBB30_25
	jmp	.LBB30_24
.LBB30_24:                              // %strcmp.exit3.thread
	mov	rax, mcasm_static_e4b29910a820d721b23732f7918cbcda
.LBB30_25:                              // %strcmp.exit.thread
	ret
// -- End function
// -- Begin function localeconv
localeconv:                             // @localeconv
// %bb.0:
	mov	rax, mcasm_static_12f96fd4cacea9e4dda7106f695635f4
	ret
// -- End function
// -- Begin function fabs
fabs:                                   // @fabs
// %bb.0:
sub	rsp, 8
	mov	[rsp+4], x0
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
	mov	x0, [rsp+4]
add	rsp, 8
	ret
// -- End function
// -- Begin function fabsf
fabsf:                                  // @fabsf
// %bb.0:
sub	rsp, 4
	mov	[rsp], x0
	mov	r1, 0
	mov	x0, r0
	call	__ltsf2
	inline execute store success score rax vm_regs unless score rax vm_regs matches 0..
	mul	rax, -2147483648
	add	rax, x0
	mov	x0, [rsp]
add	rsp, 4
	ret
// -- End function
// -- Begin function fabsl
fabsl:                                  // @fabsl
// %bb.0:
sub	rsp, 8
	mov	[rsp+4], x0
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
	mov	x0, [rsp+4]
add	rsp, 8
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
// -- Begin function truncf
truncf:                                 // @truncf
// %bb.0:
	call	__fixsfsi
	mov	r0, rax
	call	__floatsisf
	ret
// -- End function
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
sub	rsp, 12
	mov	[rsp+8], x0
	mov	[rsp+4], x1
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
	mov	x1, [rsp+4]
	mov	x0, [rsp+8]
add	rsp, 12
	ret
// -- End function
// -- Begin function floorf
floorf:                                 // @floorf
// %bb.0:
sub	rsp, 12
	mov	[rsp+8], x0
	mov	[rsp+4], x1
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
	mov	x1, [rsp+4]
	mov	x0, [rsp+8]
add	rsp, 12
	ret
// -- End function
// -- Begin function floorl
floorl:                                 // @floorl
// %bb.0:
sub	rsp, 12
	mov	[rsp+8], x0
	mov	[rsp+4], x1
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
	mov	x1, [rsp+4]
	mov	x0, [rsp+8]
add	rsp, 12
	ret
// -- End function
// -- Begin function ceil
ceil:                                   // @ceil
// %bb.0:
sub	rsp, 12
	mov	[rsp+8], x0
	mov	[rsp+4], x1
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
	mov	x1, [rsp+4]
	mov	x0, [rsp+8]
add	rsp, 12
	ret
// -- End function
// -- Begin function ceilf
ceilf:                                  // @ceilf
// %bb.0:
sub	rsp, 12
	mov	[rsp+8], x0
	mov	[rsp+4], x1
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
	mov	x1, [rsp+4]
	mov	x0, [rsp+8]
add	rsp, 12
	ret
// -- End function
// -- Begin function ceill
ceill:                                  // @ceill
// %bb.0:
sub	rsp, 12
	mov	[rsp+8], x0
	mov	[rsp+4], x1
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
	mov	x1, [rsp+4]
	mov	x0, [rsp+8]
add	rsp, 12
	ret
// -- End function
// -- Begin function round
round:                                  // @round
// %bb.0:
sub	rsp, 12
	mov	[rsp+8], x0
	mov	[rsp+4], x1
	mov	[rsp], x2
	mov	r2, 0
	mov	r3, 0
	mov	x0, r1
	mov	x1, r0
	call	__ltdf2
	mov	r0, -1
	jg	rax, r0, .LBB44_2
	jmp	.LBB44_1
.LBB44_1:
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
	jmp	.LBB44_3
.LBB44_2:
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
.LBB44_3:
	call	__floatsidf
	mov	x2, [rsp]
	mov	x1, [rsp+4]
	mov	x0, [rsp+8]
add	rsp, 12
	ret
// -- End function
// -- Begin function roundf
roundf:                                 // @roundf
// %bb.0:
sub	rsp, 12
	mov	[rsp+8], x0
	mov	[rsp+4], x1
	mov	[rsp], x2
	mov	x2, r0
	call	__extendsfdf2
	mov	r1, 0
	mov	x1, rax
	mov	x0, t0
	mov	r0, x2
	call	__ltsf2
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
	call	__floatsisf
	mov	x2, [rsp]
	mov	x1, [rsp+4]
	mov	x0, [rsp+8]
add	rsp, 12
	ret
// -- End function
// -- Begin function roundl
roundl:                                 // @roundl
// %bb.0:
sub	rsp, 12
	mov	[rsp+8], x0
	mov	[rsp+4], x1
	mov	[rsp], x2
	mov	r2, 0
	mov	r3, 0
	mov	x0, r1
	mov	x1, r0
	call	__ltdf2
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
	call	__floatsidf
	mov	x2, [rsp]
	mov	x1, [rsp+4]
	mov	x0, [rsp+8]
add	rsp, 12
	ret
// -- End function
// -- Begin function sqrt
sqrt:                                   // @sqrt
// %bb.0:
sub	rsp, 16
	mov	[rsp+12], x0
	mov	[rsp+8], x1
	mov	[rsp+4], x2
	mov	[rsp], x3
	mov	r2, 0
	mov	r3, 0
	mov	x0, r1
	mov	x1, r0
	call	__ltdf2
	mov	r0, -1
	jg	rax, r0, .LBB47_2
	jmp	.LBB47_1
.LBB47_1:
	mov	r0, mcasm_static_c36e2a1e9dbe54145ed78edb6b5912ff
	mov	[r0], 33
	mov	x0, 2146959360
	mov	x1, 0
	jmp	.LBB47_4
.LBB47_2:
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
	jnz	r0, .LBB47_4
	jmp	.LBB47_3
.LBB47_3:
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
.LBB47_4:
	mov	rax, x1
	mov	t0, x0
	mov	x3, [rsp]
	mov	x2, [rsp+4]
	mov	x1, [rsp+8]
	mov	x0, [rsp+12]
add	rsp, 16
	ret
// -- End function
// -- Begin function sqrtf
sqrtf:                                  // @sqrtf
// %bb.0:
	call	__extendsfdf2
	mov	r1, t0
	mov	r0, rax
	call	sqrt
	mov	r1, t0
	mov	r0, rax
	call	__truncdfsf2
	ret
// -- End function
// -- Begin function sqrtl
sqrtl:                                  // @sqrtl
// %bb.0:
	jmp	sqrt
// -- End function
// -- Begin function sin
sin:                                    // @sin
// %bb.0:
sub	rsp, 32
	mov	[rsp+28], x0
	mov	[rsp+24], x1
	mov	[rsp+20], x2
	mov	[rsp+16], x3
	mov	[rsp+12], x4
	mov	[rsp+8], x5
	mov	[rsp+4], x6
	mov	[rsp], x7
	mov	x0, r1
	div	r1, 1073741824
	div	r1, 2
	mul	r1, -2147483648
	mov	r2, x0
	sub	r2, r1
	mov	r1, 2146435072
	mov	x1, r0
	jl	r2, r1, .LBB50_2
	jmp	.LBB50_1
.LBB50_1:
	mov	r0, mcasm_static_c36e2a1e9dbe54145ed78edb6b5912ff
	mov	[r0], 33
	mov	t0, 2146959360
	mov	rax, 0
	jmp	.LBB50_9
.LBB50_2:
	mov	r2, 1413754136
	mov	r3, 1074340347
	mov	r0, x1
	mov	r1, x0
	call	__gtdf2
	mov	r0, 1
	jl	rax, r0, .LBB50_4
	jmp	.LBB50_3
.LBB50_3:                               // %.preheader5.preheader
	mov	x2, 0
	jmp	.LBB50_6
.LBB50_4:                               // %.loopexit6
	mov	r2, 1413754136
	mov	r3, -1073143301
	mov	r0, x1
	mov	r1, x0
	call	__ltdf2
	mov	r0, -1
	jg	rax, r0, .LBB50_8
	jmp	.LBB50_5
.LBB50_5:                               // %.preheader.preheader
	mov	x2, 0
	jmp	.LBB50_7
.LBB50_6:                               // %.preheader5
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
	jg	rax, x2, .LBB50_6
	jmp	.LBB50_4
.LBB50_7:                               // %.preheader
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
	jl	rax, x2, .LBB50_7
	jmp	.LBB50_8
.LBB50_8:                               // %.loopexit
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
.LBB50_9:
	mov	x7, [rsp]
	mov	x6, [rsp+4]
	mov	x5, [rsp+8]
	mov	x4, [rsp+12]
	mov	x3, [rsp+16]
	mov	x2, [rsp+20]
	mov	x1, [rsp+24]
	mov	x0, [rsp+28]
add	rsp, 32
	ret
// -- End function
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
// -- Begin function sinl
sinl:                                   // @sinl
// %bb.0:
	jmp	sin
// -- End function
// -- Begin function cos
cos:                                    // @cos
// %bb.0:
sub	rsp, 24
	mov	[rsp+20], x0
	mov	[rsp+16], x1
	mov	[rsp+12], x2
	mov	[rsp+8], x3
	mov	[rsp+4], x4
	mov	[rsp], x5
	mov	x0, r1
	div	r1, 1073741824
	div	r1, 2
	mul	r1, -2147483648
	mov	r2, x0
	sub	r2, r1
	mov	r1, 2146435072
	mov	x1, r0
	jl	r2, r1, .LBB53_2
	jmp	.LBB53_1
.LBB53_1:
	mov	r0, mcasm_static_c36e2a1e9dbe54145ed78edb6b5912ff
	mov	[r0], 33
	mov	t0, 2146959360
	mov	rax, 0
	jmp	.LBB53_9
.LBB53_2:
	mov	r2, 1413754136
	mov	r3, 1074340347
	mov	r0, x1
	mov	r1, x0
	call	__gtdf2
	mov	r0, 1
	jl	rax, r0, .LBB53_4
	jmp	.LBB53_3
.LBB53_3:                               // %.preheader5.preheader
	mov	x2, 0
	jmp	.LBB53_6
.LBB53_4:                               // %.loopexit6
	mov	r2, 1413754136
	mov	r3, -1073143301
	mov	r0, x1
	mov	r1, x0
	call	__ltdf2
	mov	r0, -1
	jg	rax, r0, .LBB53_8
	jmp	.LBB53_5
.LBB53_5:                               // %.preheader.preheader
	mov	x2, 0
	jmp	.LBB53_7
.LBB53_6:                               // %.preheader5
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
	jg	rax, x2, .LBB53_6
	jmp	.LBB53_4
.LBB53_7:                               // %.preheader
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
	jl	rax, x2, .LBB53_7
	jmp	.LBB53_8
.LBB53_8:                               // %.loopexit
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
.LBB53_9:
	mov	x5, [rsp]
	mov	x4, [rsp+4]
	mov	x3, [rsp+8]
	mov	x2, [rsp+12]
	mov	x1, [rsp+16]
	mov	x0, [rsp+20]
add	rsp, 24
	ret
// -- End function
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
// -- Begin function cosl
cosl:                                   // @cosl
// %bb.0:
	jmp	cos
// -- End function
// -- Begin function tan
tan:                                    // @tan
// %bb.0:
sub	rsp, 20
	mov	[rsp+16], x0
	mov	[rsp+12], x1
	mov	[rsp+8], x2
	mov	[rsp+4], x3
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
	jnz	rax, .LBB56_2
	jmp	.LBB56_1
.LBB56_1:
	mov	r0, mcasm_static_c36e2a1e9dbe54145ed78edb6b5912ff
	mov	r2, 0
	mov	r3, 0
	mov	[r0], 34
	mov	r0, x2
	mov	r1, x1
	call	__ltdf2
	inline execute store success score t0 vm_regs unless score rax vm_regs matches 0..
	mul	t0, -2147483648
add	t0, 2146435072
	jmp	.LBB56_3
.LBB56_2:
	mov	r0, x2
	mov	r1, x1
	call	sin
	mov	r1, t0
	mov	r0, rax
	mov	r2, x3
	mov	r3, x4
	call	__divdf3
	mov	x0, rax
.LBB56_3:
	mov	rax, x0
	mov	x4, [rsp]
	mov	x3, [rsp+4]
	mov	x2, [rsp+8]
	mov	x1, [rsp+12]
	mov	x0, [rsp+16]
add	rsp, 20
	ret
// -- End function
// -- Begin function tanf
tanf:                                   // @tanf
// %bb.0:
sub	rsp, 24
	mov	[rsp+20], x0
	mov	[rsp+16], x1
	mov	[rsp+12], x2
	mov	[rsp+8], x3
	mov	[rsp+4], x4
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
	jnz	rax, .LBB57_2
	jmp	.LBB57_1
.LBB57_1:
	mov	r0, mcasm_static_c36e2a1e9dbe54145ed78edb6b5912ff
	mov	r1, 0
	mov	[r0], 34
	mov	r0, x1
	call	__ltsf2
	inline execute store success score r1 vm_regs unless score rax vm_regs matches 0..
	mul	r1, -2147483648
add	r1, 2146435072
	jmp	.LBB57_3
.LBB57_2:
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
.LBB57_3:
	mov	r0, x0
	call	__truncdfsf2
	mov	x5, [rsp]
	mov	x4, [rsp+4]
	mov	x3, [rsp+8]
	mov	x2, [rsp+12]
	mov	x1, [rsp+16]
	mov	x0, [rsp+20]
add	rsp, 24
	ret
// -- End function
// -- Begin function tanl
tanl:                                   // @tanl
// %bb.0:
sub	rsp, 20
	mov	[rsp+16], x0
	mov	[rsp+12], x1
	mov	[rsp+8], x2
	mov	[rsp+4], x3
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
	jnz	rax, .LBB58_2
	jmp	.LBB58_1
.LBB58_1:
	mov	r0, mcasm_static_c36e2a1e9dbe54145ed78edb6b5912ff
	mov	r2, 0
	mov	r3, 0
	mov	[r0], 34
	mov	r0, x2
	mov	r1, x1
	call	__ltdf2
	inline execute store success score t0 vm_regs unless score rax vm_regs matches 0..
	mul	t0, -2147483648
add	t0, 2146435072
	jmp	.LBB58_3
.LBB58_2:
	mov	r0, x2
	mov	r1, x1
	call	sin
	mov	r1, t0
	mov	r0, rax
	mov	r2, x3
	mov	r3, x4
	call	__divdf3
	mov	x0, rax
.LBB58_3:
	mov	rax, x0
	mov	x4, [rsp]
	mov	x3, [rsp+4]
	mov	x2, [rsp+8]
	mov	x1, [rsp+12]
	mov	x0, [rsp+16]
add	rsp, 20
	ret
// -- End function
// -- Begin function exp
exp:                                    // @exp
// %bb.0:
sub	rsp, 32
	mov	[rsp+28], x0
	mov	[rsp+24], x1
	mov	[rsp+20], x2
	mov	[rsp+16], x3
	mov	[rsp+12], x4
	mov	[rsp+8], x5
	mov	[rsp+4], x6
	mov	[rsp], x7
	mov	x0, r1
	mov	x1, r0
	mov	r2, 0
	mov	r3, 1082533888
	mov	x2, 0
	call	__gtdf2
	mov	r0, 1
	jl	rax, r0, .LBB59_2
	jmp	.LBB59_1
.LBB59_1:
	mov	r0, mcasm_static_c36e2a1e9dbe54145ed78edb6b5912ff
	mov	[r0], 34
	mov	x2, 2146435072
	mov	x3, 0
	jmp	.LBB59_5
.LBB59_2:
	mov	r2, 0
	mov	r3, -1064876032
	mov	r0, x1
	mov	r1, x0
	call	__ltdf2
	mov	x3, 0
	jl	rax, x2, .LBB59_5
	jmp	.LBB59_3
.LBB59_3:                               // %.preheader.preheader
	mov	x2, 1072693248
	mov	x4, 1
	mov	x7, 40
	mov	x5, 0
	mov	x6, 1072693248
.LBB59_4:                               // %.preheader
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
	jne	x4, x7, .LBB59_4
	jmp	.LBB59_5
.LBB59_5:                               // %.loopexit
	mov	rax, x3
	mov	t0, x2
	mov	x7, [rsp]
	mov	x6, [rsp+4]
	mov	x5, [rsp+8]
	mov	x4, [rsp+12]
	mov	x3, [rsp+16]
	mov	x2, [rsp+20]
	mov	x1, [rsp+24]
	mov	x0, [rsp+28]
add	rsp, 32
	ret
// -- End function
// -- Begin function expf
expf:                                   // @expf
// %bb.0:
sub	rsp, 32
	mov	[rsp+28], x0
	mov	[rsp+24], x1
	mov	[rsp+20], x2
	mov	[rsp+16], x3
	mov	[rsp+12], x4
	mov	[rsp+8], x5
	mov	[rsp+4], x6
	mov	[rsp], x7
	mov	x2, r0
	call	__extendsfdf2
	mov	r1, 1144078336
	mov	x0, rax
	mov	x1, t0
	mov	r0, x2
	call	__gtsf2
	mov	r0, 1
	jl	rax, r0, .LBB60_2
	jmp	.LBB60_1
.LBB60_1:
	mov	r0, mcasm_static_c36e2a1e9dbe54145ed78edb6b5912ff
	mov	[r0], 34
	mov	rax, 2139095040
	jmp	.LBB60_6
.LBB60_2:
	mov	r1, -1002815488
	mov	r0, x2
	call	__ltsf2
	mov	r0, rax
	mov	rax, 0
	jl	r0, rax, .LBB60_6
	jmp	.LBB60_3
.LBB60_3:                               // %.preheader.preheader
	mov	x3, 1072693248
	mov	x4, 0
	mov	x2, 1
	mov	x7, 40
	mov	x5, 0
	mov	x6, 1072693248
.LBB60_4:                               // %.preheader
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
	jne	x2, x7, .LBB60_4
	jmp	.LBB60_5
.LBB60_5:
	mov	r0, x4
	mov	r1, x3
	call	__truncdfsf2
.LBB60_6:
	mov	x7, [rsp]
	mov	x6, [rsp+4]
	mov	x5, [rsp+8]
	mov	x4, [rsp+12]
	mov	x3, [rsp+16]
	mov	x2, [rsp+20]
	mov	x1, [rsp+24]
	mov	x0, [rsp+28]
add	rsp, 32
	ret
// -- End function
// -- Begin function expl
expl:                                   // @expl
// %bb.0:
sub	rsp, 32
	mov	[rsp+28], x0
	mov	[rsp+24], x1
	mov	[rsp+20], x2
	mov	[rsp+16], x3
	mov	[rsp+12], x4
	mov	[rsp+8], x5
	mov	[rsp+4], x6
	mov	[rsp], x7
	mov	x0, r1
	mov	x1, r0
	mov	r2, 0
	mov	r3, 1082533888
	mov	x2, 0
	call	__gtdf2
	mov	r0, 1
	jl	rax, r0, .LBB61_2
	jmp	.LBB61_1
.LBB61_1:
	mov	r0, mcasm_static_c36e2a1e9dbe54145ed78edb6b5912ff
	mov	[r0], 34
	mov	x2, 2146435072
	mov	x3, 0
	jmp	.LBB61_5
.LBB61_2:
	mov	r2, 0
	mov	r3, -1064876032
	mov	r0, x1
	mov	r1, x0
	call	__ltdf2
	mov	x3, 0
	jl	rax, x2, .LBB61_5
	jmp	.LBB61_3
.LBB61_3:                               // %.preheader.preheader
	mov	x2, 1072693248
	mov	x4, 1
	mov	x7, 40
	mov	x5, 0
	mov	x6, 1072693248
.LBB61_4:                               // %.preheader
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
	jne	x4, x7, .LBB61_4
	jmp	.LBB61_5
.LBB61_5:                               // %.loopexit
	mov	rax, x3
	mov	t0, x2
	mov	x7, [rsp]
	mov	x6, [rsp+4]
	mov	x5, [rsp+8]
	mov	x4, [rsp+12]
	mov	x3, [rsp+16]
	mov	x2, [rsp+20]
	mov	x1, [rsp+24]
	mov	x0, [rsp+28]
add	rsp, 32
	ret
// -- End function
// -- Begin function log
log:                                    // @log
// %bb.0:
sub	rsp, 28
	mov	[rsp+24], x0
	mov	[rsp+20], x1
	mov	[rsp+16], x2
	mov	[rsp+12], x3
	mov	[rsp+8], x4
	mov	[rsp+4], x5
	mov	[rsp], x6
	mov	r2, 0
	mov	r3, 0
	mov	x1, r1
	mov	x2, r0
	call	__ltdf2
	mov	r0, -1
	jg	rax, r0, .LBB62_2
	jmp	.LBB62_1
.LBB62_1:
	mov	r0, mcasm_static_c36e2a1e9dbe54145ed78edb6b5912ff
	mov	[r0], 33
	mov	x1, 2146959360
	mov	x2, 0
	jmp	.LBB62_12
.LBB62_2:
	mov	r2, 0
	mov	r3, 0
	mov	r0, x2
	mov	r1, x1
	call	__nedf2
	jnz	rax, .LBB62_4
	jmp	.LBB62_3
.LBB62_3:
	mov	r0, mcasm_static_c36e2a1e9dbe54145ed78edb6b5912ff
	mov	[r0], 34
	mov	x1, -1048576
	mov	x2, 0
	jmp	.LBB62_12
.LBB62_4:
	mov	r0, x1
	div	r0, 1073741824
	div	r0, 2
	mul	r0, -2147483648
	mov	r1, x1
	sub	r1, r0
	mov	r0, 2146435071
	jg	r1, r0, .LBB62_12
	jmp	.LBB62_5
.LBB62_5:
	mov	r2, 0
	mov	r3, 1073741824
	mov	x0, 0
	mov	r0, x2
	mov	r1, x1
	call	__gtdf2
	mov	r0, 1
	jl	rax, r0, .LBB62_7
	jmp	.LBB62_6
.LBB62_6:                               // %.preheader4.preheader
	mov	x3, 0
	jmp	.LBB62_9
.LBB62_7:                               // %.loopexit5
	mov	r2, 0
	mov	r3, 1071644672
	mov	x3, 0
	mov	r0, x2
	mov	r1, x1
	call	__ltdf2
	mov	r0, -1
	jg	rax, r0, .LBB62_11
	jmp	.LBB62_8
.LBB62_8:                               // %.preheader.preheader
	jmp	.LBB62_10
.LBB62_9:                               // %.preheader4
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
	jg	rax, x3, .LBB62_9
	jmp	.LBB62_7
.LBB62_10:                              // %.preheader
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
	jl	rax, x3, .LBB62_10
	jmp	.LBB62_11
.LBB62_11:                              // %.loopexit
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
.LBB62_12:
	mov	rax, x2
	mov	t0, x1
	mov	x6, [rsp]
	mov	x5, [rsp+4]
	mov	x4, [rsp+8]
	mov	x3, [rsp+12]
	mov	x2, [rsp+16]
	mov	x1, [rsp+20]
	mov	x0, [rsp+24]
add	rsp, 28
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
sub	rsp, 32
	mov	[rsp+28], x0
	mov	[rsp+24], x1
	mov	[rsp+20], x2
	mov	[rsp+16], x3
	mov	[rsp+12], x4
	mov	[rsp+8], x5
	mov	[rsp+4], x6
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
	jnz	rax, .LBB65_7
	jmp	.LBB65_1
.LBB65_1:
	mov	x4, 1072693248
	mov	x3, 0
	jz	x1, .LBB65_6
	jmp	.LBB65_2
.LBB65_2:
	mov	r0, -1
	mov	x5, x1
	jg	x1, r0, .LBB65_4
	jmp	.LBB65_3
.LBB65_3:
	mov	x5, 0
	sub	x5, x1
.LBB65_4:
.LBB65_5:                               // =>This Inner Loop Header: Depth=1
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
	jnz	x5, .LBB65_5
	jmp	.LBB65_6
.LBB65_6:                               // %.loopexit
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
	jmp	.LBB65_14
.LBB65_7:
	mov	r2, 0
	mov	r3, 0
	mov	x5, 0
	mov	r0, x2
	mov	r1, x0
	call	__ledf2
	jg	rax, x5, .LBB65_9
	jmp	.LBB65_8
.LBB65_8:
	mov	r0, mcasm_static_c36e2a1e9dbe54145ed78edb6b5912ff
	mov	[r0], 33
	mov	x0, 2146959360
	jmp	.LBB65_14
.LBB65_9:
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
	jl	rax, r0, .LBB65_11
	jmp	.LBB65_10
.LBB65_10:
	mov	r0, mcasm_static_c36e2a1e9dbe54145ed78edb6b5912ff
	mov	[r0], 34
	mov	x0, 2146435072
	jmp	.LBB65_14
.LBB65_11:
	mov	r2, 0
	mov	r3, -1064876032
	mov	r0, x1
	mov	r1, x2
	call	__ltdf2
	jl	rax, x0, .LBB65_14
	jmp	.LBB65_12
.LBB65_12:                              // %.preheader.preheader
	mov	x0, 1072693248
	mov	x3, 1
	mov	x7, 40
	mov	x4, 0
	mov	x6, 1072693248
.LBB65_13:                              // %.preheader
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
	jne	x3, x7, .LBB65_13
	jmp	.LBB65_14
.LBB65_14:                              // %.loopexit4
	mov	rax, x5
	mov	t0, x0
	mov	x7, [rsp]
	mov	x6, [rsp+4]
	mov	x5, [rsp+8]
	mov	x4, [rsp+12]
	mov	x3, [rsp+16]
	mov	x2, [rsp+20]
	mov	x1, [rsp+24]
	mov	x0, [rsp+28]
add	rsp, 32
	ret
// -- End function
// -- Begin function powf
powf:                                   // @powf
// %bb.0:
sub	rsp, 12
	mov	[rsp+8], x0
	mov	[rsp+4], x1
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
	mov	x1, [rsp+4]
	mov	x0, [rsp+8]
add	rsp, 12
	ret
// -- End function
// -- Begin function powl
powl:                                   // @powl
// %bb.0:
	jmp	pow
// -- End function
// -- Begin function fmod
fmod:                                   // @fmod
// %bb.0:
sub	rsp, 20
	mov	[rsp+16], x0
	mov	[rsp+12], x1
	mov	[rsp+8], x2
	mov	[rsp+4], x3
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
	jnz	rax, .LBB68_2
	jmp	.LBB68_1
.LBB68_1:
	mov	r0, mcasm_static_c36e2a1e9dbe54145ed78edb6b5912ff
	mov	[r0], 33
	mov	t0, 2146959360
	jmp	.LBB68_3
.LBB68_2:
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
.LBB68_3:
	mov	rax, x4
	mov	x4, [rsp]
	mov	x3, [rsp+4]
	mov	x2, [rsp+8]
	mov	x1, [rsp+12]
	mov	x0, [rsp+16]
add	rsp, 20
	ret
// -- End function
// -- Begin function fmodf
fmodf:                                  // @fmodf
// %bb.0:
sub	rsp, 16
	mov	[rsp+12], x0
	mov	[rsp+8], x1
	mov	[rsp+4], x2
	mov	[rsp], x3
	mov	x0, r1
	mov	r1, 0
	mov	x1, r0
	mov	r0, x0
	call	__nesf2
	jnz	rax, .LBB69_2
	jmp	.LBB69_1
.LBB69_1:
	mov	r0, mcasm_static_c36e2a1e9dbe54145ed78edb6b5912ff
	mov	[r0], 33
	mov	rax, 2143289344
	jmp	.LBB69_3
.LBB69_2:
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
.LBB69_3:
	mov	x3, [rsp]
	mov	x2, [rsp+4]
	mov	x1, [rsp+8]
	mov	x0, [rsp+12]
add	rsp, 16
	ret
// -- End function
// -- Begin function fmodl
fmodl:                                  // @fmodl
// %bb.0:
sub	rsp, 20
	mov	[rsp+16], x0
	mov	[rsp+12], x1
	mov	[rsp+8], x2
	mov	[rsp+4], x3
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
	jnz	rax, .LBB70_2
	jmp	.LBB70_1
.LBB70_1:
	mov	r0, mcasm_static_c36e2a1e9dbe54145ed78edb6b5912ff
	mov	[r0], 33
	mov	t0, 2146959360
	jmp	.LBB70_3
.LBB70_2:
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
.LBB70_3:
	mov	rax, x4
	mov	x4, [rsp]
	mov	x3, [rsp+4]
	mov	x2, [rsp+8]
	mov	x1, [rsp+12]
	mov	x0, [rsp+16]
add	rsp, 20
	ret
// -- End function
// -- Begin function copysign
copysign:                               // @copysign
// %bb.0:
sub	rsp, 12
	mov	[rsp+8], x0
	mov	[rsp+4], x1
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
	mov	x1, [rsp+4]
	mov	x0, [rsp+8]
add	rsp, 12
	ret
// -- End function
// -- Begin function copysignf
copysignf:                              // @copysignf
// %bb.0:
sub	rsp, 8
	mov	[rsp+4], x0
	mov	[rsp], x1
	mov	r2, r1
	mov	x0, r0
	mov	r1, 0
	inline execute store success score x1 vm_regs unless score r2 vm_regs matches 0..
	call	__ltsf2
	inline execute store success score r1 vm_regs unless score rax vm_regs matches 0..
	mov	r0, r1
	add	r0, x1
	rem	r1, 16
	mul	r1, 16
	rem	x1, 16
	add	x1, r1
	inline execute store result storage std:vm bitand.idx int 1 run scoreboard players get x1 vm_regs
	inline function std:_internal/bit_and_nibble with storage std:vm bitand
	mov	r1, rax
	add	r1, r1
	sub	r0, r1
	mul	r0, -2147483648
	add	r0, x0
	mov	rax, r0
	mov	x1, [rsp]
	mov	x0, [rsp+4]
add	rsp, 8
	ret
// -- End function
// -- Begin function copysignl
copysignl:                              // @copysignl
// %bb.0:
sub	rsp, 12
	mov	[rsp+8], x0
	mov	[rsp+4], x1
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
	mov	x1, [rsp+4]
	mov	x0, [rsp+8]
add	rsp, 12
	ret
// -- End function
// -- Begin function fmin
fmin:                                   // @fmin
// %bb.0:
sub	rsp, 16
	mov	[rsp+12], x0
	mov	[rsp+8], x1
	mov	[rsp+4], x2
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
	jnz	r0, .LBB74_3
	jmp	.LBB74_1
.LBB74_1:
	mov	r0, x1
	mov	r1, x3
	mov	r2, x1
	mov	r3, x3
	call	__unorddf2
	mov	r0, rax
	mov	rax, x2
	mov	t0, x0
	jnz	r0, .LBB74_3
	jmp	.LBB74_2
.LBB74_2:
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
.LBB74_3:
	mov	x3, [rsp]
	mov	x2, [rsp+4]
	mov	x1, [rsp+8]
	mov	x0, [rsp+12]
add	rsp, 16
	ret
// -- End function
// -- Begin function fminf
fminf:                                  // @fminf
// %bb.0:
sub	rsp, 8
	mov	[rsp+4], x0
	mov	[rsp], x1
	mov	x0, r1
	mov	x1, r0
	mov	r1, x1
	call	__unordsf2
	mov	r0, rax
	mov	rax, x0
	jnz	r0, .LBB75_3
	jmp	.LBB75_1
.LBB75_1:
	mov	r0, x0
	mov	r1, x0
	call	__unordsf2
	mov	r0, rax
	mov	rax, x1
	jnz	r0, .LBB75_3
	jmp	.LBB75_2
.LBB75_2:
	mov	r0, x1
	mov	r1, x0
	call	__ltsf2
	inline execute store success score r0 vm_regs unless score rax vm_regs matches 0..
	sub	x1, x0
	mul	x1, r0
	add	x1, x0
	mov	rax, x1
.LBB75_3:
	mov	x1, [rsp]
	mov	x0, [rsp+4]
add	rsp, 8
	ret
// -- End function
// -- Begin function fminl
fminl:                                  // @fminl
// %bb.0:
sub	rsp, 16
	mov	[rsp+12], x0
	mov	[rsp+8], x1
	mov	[rsp+4], x2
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
	jnz	r0, .LBB76_3
	jmp	.LBB76_1
.LBB76_1:
	mov	r0, x1
	mov	r1, x3
	mov	r2, x1
	mov	r3, x3
	call	__unorddf2
	mov	r0, rax
	mov	rax, x2
	mov	t0, x0
	jnz	r0, .LBB76_3
	jmp	.LBB76_2
.LBB76_2:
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
.LBB76_3:
	mov	x3, [rsp]
	mov	x2, [rsp+4]
	mov	x1, [rsp+8]
	mov	x0, [rsp+12]
add	rsp, 16
	ret
// -- End function
// -- Begin function fmax
fmax:                                   // @fmax
// %bb.0:
sub	rsp, 16
	mov	[rsp+12], x0
	mov	[rsp+8], x1
	mov	[rsp+4], x2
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
.LBB77_3:
	mov	x3, [rsp]
	mov	x2, [rsp+4]
	mov	x1, [rsp+8]
	mov	x0, [rsp+12]
add	rsp, 16
	ret
// -- End function
// -- Begin function fmaxf
fmaxf:                                  // @fmaxf
// %bb.0:
sub	rsp, 8
	mov	[rsp+4], x0
	mov	[rsp], x1
	mov	x0, r1
	mov	x1, r0
	mov	r1, x1
	call	__unordsf2
	mov	r0, rax
	mov	rax, x0
	jnz	r0, .LBB78_3
	jmp	.LBB78_1
.LBB78_1:
	mov	r0, x0
	mov	r1, x0
	call	__unordsf2
	mov	r0, rax
	mov	rax, x1
	jnz	r0, .LBB78_3
	jmp	.LBB78_2
.LBB78_2:
	mov	r0, x1
	mov	r1, x0
	call	__gtsf2
	inline execute store success score r0 vm_regs unless score rax vm_regs matches ..0
	sub	x1, x0
	mul	x1, r0
	add	x1, x0
	mov	rax, x1
.LBB78_3:
	mov	x1, [rsp]
	mov	x0, [rsp+4]
add	rsp, 8
	ret
// -- End function
// -- Begin function fmaxl
fmaxl:                                  // @fmaxl
// %bb.0:
sub	rsp, 16
	mov	[rsp+12], x0
	mov	[rsp+8], x1
	mov	[rsp+4], x2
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
	jnz	r0, .LBB79_3
	jmp	.LBB79_1
.LBB79_1:
	mov	r0, x1
	mov	r1, x3
	mov	r2, x1
	mov	r3, x3
	call	__unorddf2
	mov	r0, rax
	mov	rax, x2
	mov	t0, x0
	jnz	r0, .LBB79_3
	jmp	.LBB79_2
.LBB79_2:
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
.LBB79_3:
	mov	x3, [rsp]
	mov	x2, [rsp+4]
	mov	x1, [rsp+8]
	mov	x0, [rsp+12]
add	rsp, 16
	ret
// -- End function
// -- Begin function signal
signal:                                 // @signal
// %bb.0:
	mov	r2, r0
add	r2, 2147483641
	mov	r3, 2147483642
	mov	rax, -1
	jl	r2, r3, .LBB80_2
	jmp	.LBB80_1
.LBB80_1:
	mul	r0, 4
	mov	r2, mcasm_static_ede937f9687b8a44f2b0d0e006cbbc1a
	add	r2, r0
	mov	rax, [r2]
	mov	[r2], r1
.LBB80_2:
	ret
// -- End function
// -- Begin function raise
raise:                                  // @raise
// %bb.0:
	mov	r1, r0
add	r1, 2147483641
	mov	r2, 2147483642
	mov	rax, -1
	jl	r1, r2, .LBB81_7
	jmp	.LBB81_1
.LBB81_1:
	mov	r1, r0
	mul	r1, 4
	mov	r2, mcasm_static_ede937f9687b8a44f2b0d0e006cbbc1a
	add	r2, r1
	mov	r1, [r2]
	mov	r2, 1
	mov	rax, 0
	je	r1, r2, .LBB81_7
	jmp	.LBB81_2
.LBB81_2:
	jnz	r1, .LBB81_6
	jmp	.LBB81_3
.LBB81_3:
	mov	r1, 1
	jne	r0, r1, .LBB81_7
	jmp	.LBB81_4
.LBB81_4:
	inline tellraw @a "[DataPack] Aborted! Program has crashed, run /reload to reset."
.LBB81_5:                               // =>This Inner Loop Header: Depth=1
	jmp	.LBB81_5
.LBB81_6:
	calld	r1
	mov	rax, 0
.LBB81_7:
	ret
// -- End function
// -- Begin function __mc_str_begin_rt
__mc_str_begin_rt:                      // @__mc_str_begin_rt
// %bb.0:
	jnz	r0, .LBB82_2
	jmp	.LBB82_1
.LBB82_1:
	call	abort
.LBB82_2:
	mov	r1, [r0]
	rem	r1, 256
	jnz	r1, .LBB82_4
	jmp	.LBB82_3
.LBB82_3:
	inline data modify storage std:vm s1 set value {str: "", next: ""}
	jmp	.LBB82_7
.LBB82_4:
	inline data modify storage std:vm ls0 set value {a: -1}
	inline execute store result storage std:vm ls0.a int 1 run scoreboard players get r1 vm_regs
	inline function _ll_shared:z/__mc_str_begin_rt_0 with storage std:vm ls0
	mov	r1, r0
add	r1, 1
	mov	r1, [r1]
	rem	r1, 256
	jz	r1, .LBB82_7
	jmp	.LBB82_5
.LBB82_5:                               // %.preheader.preheader
add	r0, 2
.LBB82_6:                               // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	inline data modify storage std:vm ls0 set value {a: -1}
	inline execute store result storage std:vm ls0.a int 1 run scoreboard players get r1 vm_regs
	inline function _ll_shared:z/__mc_str_begin_rt_1 with storage std:vm ls0
	mov	r1, [r0]
	rem	r1, 256
add	r0, 1
	jnz	r1, .LBB82_6
	jmp	.LBB82_7
.LBB82_7:                               // %.loopexit
	ret
// -- End function
// -- Begin function __mc_str_append_rt
__mc_str_append_rt:                     // @__mc_str_append_rt
// %bb.0:
	jnz	r0, .LBB83_2
	jmp	.LBB83_1
.LBB83_1:
	call	abort
.LBB83_2:
	mov	r1, [r0]
	rem	r1, 256
	jz	r1, .LBB83_6
	jmp	.LBB83_3
.LBB83_3:
	inline data modify storage std:vm ls0 set value {a: -1}
	inline execute store result storage std:vm ls0.a int 1 run scoreboard players get r1 vm_regs
	inline function _ll_shared:z/__mc_str_begin_rt_1 with storage std:vm ls0
	mov	r1, r0
add	r1, 1
	mov	r1, [r1]
	rem	r1, 256
	jz	r1, .LBB83_6
	jmp	.LBB83_4
.LBB83_4:                               // %.preheader.preheader
add	r0, 2
.LBB83_5:                               // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	inline data modify storage std:vm ls0 set value {a: -1}
	inline execute store result storage std:vm ls0.a int 1 run scoreboard players get r1 vm_regs
	inline function _ll_shared:z/__mc_str_begin_rt_1 with storage std:vm ls0
	mov	r1, [r0]
	rem	r1, 256
add	r0, 1
	jnz	r1, .LBB83_5
	jmp	.LBB83_6
.LBB83_6:                               // %.loopexit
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
sub	rsp, 32
	mov	t0, rsp
add	t0, 8
	mov	[t0], r2
	mov	r2, rsp
add	r2, 12
	mov	[r2], r3
	mov	r2, rsp
add	r2, 16
	mov	[r2], r4
	mov	r2, rsp
add	r2, 20
	mov	[r2], r5
	mov	r2, rsp
add	r2, 24
	mov	[r2], r6
	mov	r2, rsp
add	r2, 28
	mov	[r2], r7
	mov	[rsp+4], r1
	mov	r1, rsp
add	r1, 4
	mov	[rsp+28], r1
	call	vprintf
add	rsp, 32
	ret
// -- End function
// -- Begin function putchar
putchar:                                // @putchar
// %bb.0:
	mov	rax, r0
	mov	r1, mcasm_static_894236415b05ec49b9b24d78bd23f0ef
	mov	r0, [r1]
	rem	rax, 256
	mov	r2, 10
	jne	rax, r2, .LBB87_2
	jmp	.LBB87_1
.LBB87_1:
	mov	r2, mcasm_static_645f5811ad2cee0fb5713eba523b226d
	add	r2, r0
	mov	r0, [r2]
	div	r0, 256
	mul	r0, 256
	mov	[r2], r0
	inline data modify storage std:vm s1 set value {str: "", next: ""}
	inline tellraw @a {"storage": "std:vm", "nbt": "s1.str"}
	mov	[r1], 0
	jmp	.LBB87_5
.LBB87_2:
	mov	r1, r0
add	r1, -2147483648
	mov	r2, -2147482625
	jl	r1, r2, .LBB87_4
	jmp	.LBB87_3
.LBB87_3:
	mov	r1, mcasm_static_645f5811ad2cee0fb5713eba523b226d
	add	r1, r0
	mov	r0, [r1]
	div	r0, 256
	mul	r0, 256
	mov	[r1], r0
	inline data modify storage std:vm s1 set value {str: "", next: ""}
	inline tellraw @a {"storage": "std:vm", "nbt": "s1.str"}
	mov	r0, 0
.LBB87_4:
	mov	r1, r0
	mov	r2, mcasm_static_645f5811ad2cee0fb5713eba523b226d
	add	r2, r0
	mov	r0, [r2]
add	r1, 1
	mov	r3, mcasm_static_894236415b05ec49b9b24d78bd23f0ef
	mov	[r3], r1
	div	r0, 256
	mul	r0, 256
	add	r0, rax
	mov	[r2], r0
.LBB87_5:                               // %__stdout_linebuf_putc.exit
	ret
// -- End function
// -- Begin function puts
puts:                                   // @puts
// %bb.0:
	jnz	r0, .LBB88_2
	jmp	.LBB88_1
.LBB88_1:
	call	abort
.LBB88_2:
	call	__mc_str_begin_rt
	mov	rax, 1
	inline tellraw @a {"storage": "std:vm", "nbt": "s1.str"}
	ret
// -- End function
// -- Begin function snprintf
snprintf:                               // @snprintf
// %bb.0:
sub	rsp, 24
	mov	t0, rsp
add	t0, 8
	mov	[t0], r4
	mov	r4, rsp
add	r4, 12
	mov	[r4], r5
	mov	r4, rsp
add	r4, 16
	mov	[r4], r6
	mov	r4, rsp
add	r4, 20
	mov	[r4], r7
	mov	[rsp+4], r3
	mov	r3, rsp
add	r3, 4
	mov	[rsp+20], r3
	call	vsnprintf
add	rsp, 24
	ret
// -- End function
// -- Begin function sprintf
sprintf:                                // @sprintf
// %bb.0:
sub	rsp, 28
	mov	t0, r1
	mov	r1, rsp
add	r1, 8
	mov	[r1], r3
	mov	r1, rsp
add	r1, 12
	mov	[r1], r4
	mov	r1, rsp
add	r1, 16
	mov	[r1], r5
	mov	r1, rsp
add	r1, 20
	mov	[r1], r6
	mov	r1, rsp
add	r1, 24
	mov	[r1], r7
	mov	[rsp+4], r2
	mov	r3, rsp
add	r3, 4
	mov	r1, -1
	mov	[rsp+24], r3
	mov	r2, t0
	call	vsnprintf
add	rsp, 28
	ret
// -- End function
// -- Begin function __stdout_linebuf_flush
__stdout_linebuf_flush:                 // @__stdout_linebuf_flush
// %bb.0:
	mov	r0, mcasm_static_894236415b05ec49b9b24d78bd23f0ef
	mov	r1, [r0]
	jz	r1, .LBB91_2
	jmp	.LBB91_1
.LBB91_1:
	mov	r2, mcasm_static_645f5811ad2cee0fb5713eba523b226d
	add	r2, r1
	mov	r1, [r2]
	div	r1, 256
	mul	r1, 256
	mov	[r2], r1
	inline data modify storage std:vm s1 set value {str: "", next: ""}
	inline tellraw @a {"storage": "std:vm", "nbt": "s1.str"}
	mov	[r0], 0
.LBB91_2:
	mov	rax, 0
	ret
// -- End function
// -- Begin function __stdout_linebuf_putc
__stdout_linebuf_putc:                  // @__stdout_linebuf_putc
// %bb.0:
	mov	rax, r0
	mov	r1, mcasm_static_894236415b05ec49b9b24d78bd23f0ef
	mov	r0, [r1]
	rem	rax, 256
	mov	r2, 10
	jne	rax, r2, .LBB92_2
	jmp	.LBB92_1
.LBB92_1:
	mov	r2, mcasm_static_645f5811ad2cee0fb5713eba523b226d
	add	r2, r0
	mov	r0, [r2]
	div	r0, 256
	mul	r0, 256
	mov	[r2], r0
	inline data modify storage std:vm s1 set value {str: "", next: ""}
	inline tellraw @a {"storage": "std:vm", "nbt": "s1.str"}
	mov	[r1], 0
	jmp	.LBB92_5
.LBB92_2:
	mov	r1, r0
add	r1, -2147483648
	mov	r2, -2147482625
	jl	r1, r2, .LBB92_4
	jmp	.LBB92_3
.LBB92_3:
	mov	r1, mcasm_static_645f5811ad2cee0fb5713eba523b226d
	add	r1, r0
	mov	r0, [r1]
	div	r0, 256
	mul	r0, 256
	mov	[r1], r0
	inline data modify storage std:vm s1 set value {str: "", next: ""}
	inline tellraw @a {"storage": "std:vm", "nbt": "s1.str"}
	mov	r0, 0
.LBB92_4:
	mov	r1, r0
	mov	r2, mcasm_static_645f5811ad2cee0fb5713eba523b226d
	add	r2, r0
	mov	r0, [r2]
add	r1, 1
	mov	r3, mcasm_static_894236415b05ec49b9b24d78bd23f0ef
	mov	[r3], r1
	div	r0, 256
	mul	r0, 256
	add	r0, rax
	mov	[r2], r0
.LBB92_5:
	ret
// -- End function
// -- Begin function __stdout_linebuf_write
__stdout_linebuf_write:                 // @__stdout_linebuf_write
// %bb.0:
sub	rsp, 60
	mov	[rsp+56], x0
	mov	[rsp+52], x1
	mov	[rsp+48], x2
	mov	[rsp+44], x3
	mov	[rsp+40], x4
	mov	[rsp+36], x5
	mov	[rsp+32], x6
	mov	[rsp+28], x7
	mov	[rsp+24], x8
	mov	[rsp+20], x9
	mov	[rsp+16], x10
	mov	[rsp+12], x11
	mov	[rsp+8], x12
	mov	[rsp+4], x13
	mov	[rsp], x14
	jz	r1, .LBB93_42
	jmp	.LBB93_1
.LBB93_1:                               // %.preheader8.preheader
	mov	r2, -2147483644
	mov	r3, 10
	mov	r4, 168430090
	mov	r5, -2139062144
	mov	r6, -2147483645
	mov	r7, mcasm_static_894236415b05ec49b9b24d78bd23f0ef
	mov	t0, mcasm_static_645f5811ad2cee0fb5713eba523b226d
	mov	t1, -2147482625
	mov	t2, -2147483632
	mov	x0, -2147483633
	mov	x1, 3
.LBB93_2:                               // %.preheader8
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB93_4 Depth 2
                                        //     Child Loop BB93_9 Depth 2
                                        //     Child Loop BB93_13 Depth 2
                                        //     Child Loop BB93_19 Depth 2
                                        //       Child Loop BB93_21 Depth 3
                                        //       Child Loop BB93_30 Depth 3
                                        //       Child Loop BB93_27 Depth 3
                                        //       Child Loop BB93_28 Depth 3
                                        //       Child Loop BB93_34 Depth 3
	mov	t3, r0
	rem	t3, 4
	mov	t4, r1
	mov	x2, r0
	jz	t3, .LBB93_7
	jmp	.LBB93_3
.LBB93_3:                               // %.preheader5.preheader
                                        //   in Loop: Header=BB93_2 Depth=1
	mov	t5, r0
add	t5, 1
	mov	x2, r0
	mov	t4, r1
.LBB93_4:                               // %.preheader5
                                        //   Parent Loop BB93_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	t3, 0
	jz	t4, .LBB93_15
	jmp	.LBB93_5
.LBB93_5:                               //   in Loop: Header=BB93_4 Depth=2
	mov	t6, [x2]
	rem	t6, 256
	mov	t3, x2
	je	t6, r3, .LBB93_15
	jmp	.LBB93_6
.LBB93_6:                               //   in Loop: Header=BB93_4 Depth=2
add	x2, 1
	mov	t3, t5
	rem	t3, 4
add	t5, 1
add	t4, -1
	jnz	t3, .LBB93_4
	jmp	.LBB93_7
.LBB93_7:                               // %.loopexit9.i
                                        //   in Loop: Header=BB93_2 Depth=1
	mov	t3, t4
add	t3, -2147483648
	jl	t3, r2, .LBB93_11
	jmp	.LBB93_8
.LBB93_8:                               // %.preheader.preheader
                                        //   in Loop: Header=BB93_2 Depth=1
	mov	x3, t4
.LBB93_9:                               // %.preheader
                                        //   Parent Loop BB93_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	x4, [x2]
	mov	t4, x4
	mov	t5, r4
	call	__mcasm_and_85
	mov	x5, rax
	add	x5, x5
	sub	x5, x4
add	x5, -151587082
	mov	t4, x5
	mov	t5, x4
	call	__mcasm_and_255
	mov	x6, rax
	add	x5, x4
	sub	x5, x6
	mov	t3, x5
	div	t3, 32768
	rem	t3, 2
	mul	t3, 32768
	mov	t4, x5
	div	t4, 128
	rem	t4, 2
	mul	t4, 128
	add	t4, t3
	mov	t3, x5
	div	t3, 8388608
	rem	t3, 2
	mul	t3, 8388608
	add	t3, t4
	div	x5, 1073741824
	div	x5, 2
	mul	x5, -2147483648
	add	x5, t3
	jne	x5, r5, .LBB93_12
	jmp	.LBB93_10
.LBB93_10:                              //   in Loop: Header=BB93_9 Depth=2
	mov	t4, x3
add	t4, -4
	mov	t3, x3
add	t3, 2147483644
add	x2, 4
	mov	x3, t4
	jg	t3, r6, .LBB93_9
	jmp	.LBB93_11
.LBB93_11:                              // %.loopexit6.i
                                        //   in Loop: Header=BB93_2 Depth=1
	mov	t3, 0
	mov	x3, t4
	jz	t4, .LBB93_15
	jmp	.LBB93_12
.LBB93_12:                              // %.loopexit5.i.preheader
                                        //   in Loop: Header=BB93_2 Depth=1
.LBB93_13:                              // %.loopexit5.i
                                        //   Parent Loop BB93_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	t4, [x2]
	rem	t4, 256
	mov	t3, x2
	je	t4, r3, .LBB93_15
	jmp	.LBB93_14
.LBB93_14:                              //   in Loop: Header=BB93_13 Depth=2
add	x3, -1
add	x2, 1
	mov	t3, 0
	jnz	x3, .LBB93_13
	jmp	.LBB93_15
.LBB93_15:                              // %memchr.exit
                                        //   in Loop: Header=BB93_2 Depth=1
	mov	t4, r1
	jz	t3, .LBB93_17
	jmp	.LBB93_16
.LBB93_16:                              //   in Loop: Header=BB93_2 Depth=1
	mov	t4, t3
	sub	t4, r0
.LBB93_17:                              //   in Loop: Header=BB93_2 Depth=1
	jz	t4, .LBB93_39
	jmp	.LBB93_18
.LBB93_18:                              //   in Loop: Header=BB93_2 Depth=1
	mov	x2, [r7]
.LBB93_19:                              //   Parent Loop BB93_2 Depth=1
                                        // =>  This Loop Header: Depth=2
                                        //       Child Loop BB93_21 Depth 3
                                        //       Child Loop BB93_30 Depth 3
                                        //       Child Loop BB93_27 Depth 3
                                        //       Child Loop BB93_28 Depth 3
                                        //       Child Loop BB93_34 Depth 3
	mov	t6, 1023
	sub	t6, x2
	mov	t7, t4
	sub	t7, t6
	mov	t5, -2147482625
	sub	t5, x2
	mov	rax, t4
add	rax, -2147483648
	inline execute store success score t5 vm_regs if score rax vm_regs < t5 vm_regs
	mul	t5, t7
	add	t5, t6
	mov	t6, mcasm_static_645f5811ad2cee0fb5713eba523b226d
	mov	x3, t5
add	x3, -2147483648
	add	t6, x2
	mov	rax, r0
	mov	t7, t5
	jl	x3, t2, .LBB93_32
	jmp	.LBB93_20
.LBB93_20:                              //   in Loop: Header=BB93_19 Depth=2
	mov	t7, t6
	rem	t7, 4
	mov	rax, 8
	sub	rax, t7
	mov	x6, 0
	mov	x4, 1
	mov	x7, r0
.LBB93_21:                              //   Parent Loop BB93_2 Depth=1
                                        //     Parent Loop BB93_19 Depth=2
                                        // =>    This Inner Loop Header: Depth=3
	mov	x5, t6
	add	x5, x6
	mov	x3, r0
	add	x3, x6
	mov	x8, [x3]
	mov	x9, [x5]
	mov	x3, x4
	rem	x8, 256
	div	x9, 256
	mul	x9, 256
	add	x9, x8
	mov	[x5], x9
add	x6, 1
add	x7, 1
add	x4, 1
	jne	rax, x6, .LBB93_21
	jmp	.LBB93_22
.LBB93_22:                              //   in Loop: Header=BB93_19 Depth=2
	mov	rax, r0
	add	rax, x6
	add	t7, t5
	mov	x4, rax
	rem	x4, 4
add	t7, -8
	jnz	x4, .LBB93_29
	jmp	.LBB93_23
.LBB93_23:                              //   in Loop: Header=BB93_19 Depth=2
	mov	x3, t7
add	x3, -2147483648
	add	t6, x6
	jl	x3, t2, .LBB93_25
	jmp	.LBB93_24
.LBB93_24:                              // %.preheader.i.preheader
                                        //   in Loop: Header=BB93_19 Depth=2
	jmp	.LBB93_27
.LBB93_25:                              // %.preheader118
                                        //   in Loop: Header=BB93_19 Depth=2
	mov	x3, t7
	jmp	.LBB93_28
.LBB93_26:                              //   in Loop: Header=BB93_19 Depth=2
	jg	t7, x1, .LBB93_25
	jmp	.LBB93_32
.LBB93_27:                              // %.preheader.i
                                        //   Parent Loop BB93_2 Depth=1
                                        //     Parent Loop BB93_19 Depth=2
                                        // =>    This Inner Loop Header: Depth=3
	mov	x3, [rax]
	mov	x4, rax
add	x4, 4
	mov	[t6], x3
	mov	x3, [x4]
	mov	x4, t6
add	x4, 4
	mov	x5, rax
add	x5, 8
	mov	[x4], x3
	mov	x3, [x5]
	mov	x4, t7
	mov	x5, t6
add	x5, 8
	mov	x6, rax
add	x6, 12
	mov	x7, t6
	mov	[x5], x3
	mov	x3, [x6]
add	x7, 12
add	rax, 16
add	t6, 16
	mov	[x7], x3
add	x4, 2147483632
add	t7, -16
	jg	x4, x0, .LBB93_27
	jmp	.LBB93_26
.LBB93_28:                              //   Parent Loop BB93_2 Depth=1
                                        //     Parent Loop BB93_19 Depth=2
                                        // =>    This Inner Loop Header: Depth=3
	mov	x4, [rax]
add	rax, 4
	mov	[t6], x4
add	t7, -4
	mov	x4, x3
add	x4, 2147483644
add	t6, 4
	mov	x3, t7
	jg	x4, r6, .LBB93_28
	jmp	.LBB93_32
.LBB93_29:                              //   in Loop: Header=BB93_19 Depth=2
	mov	x5, 8
	sub	x5, x4
	rem	x7, 4
	mov	x2, r0
	sub	x2, x7
	add	x6, x2
	mov	x7, [x6]
	mul	x4, 8
	mov	x6, x2
add	x6, 4
add	x5, -2147483648
.LBB93_30:                              //   Parent Loop BB93_2 Depth=1
                                        //     Parent Loop BB93_19 Depth=2
                                        // =>    This Inner Loop Header: Depth=3
	mov	x8, x6
	add	x8, x3
	mov	x8, [x8]
	mov	x9, t7
	mov	x10, t6
	add	x10, x3
	mov	x11, x7
	div	x11, 1073741824
	div	x11, 2
	mov	x12, x8
	sub	x12, x11
	mov	x11, x4
	div	x11, 4
	rem	x11, 2
	mul	x11, 15
add	x11, 1
	mov	x13, x4
	div	x13, 2
	rem	x13, 2
	mul	x13, 3
add	x13, 1
	mul	x13, x11
	mov	x11, x4
	div	x11, 8
	rem	x11, 2
	mul	x11, 255
add	x11, 1
	mul	x11, x13
	mov	x13, x4
	div	x13, 16
	rem	x13, 2
	mul	x13, 65535
add	x13, 1
	mul	x13, x11
	mov	x11, -2147483648
	div	x11, x13
	mov	x14, x4
	rem	x14, 2
add	x14, 1
	div	x11, x14
	mul	x11, x12
	mul	x11, 2
	div	x7, x13
	div	x7, x14
	sub	x7, x11
	mov	[x10], x7
add	t7, -4
add	x9, 2147483644
add	x3, 4
	mov	x7, x8
	jge	x9, x5, .LBB93_30
	jmp	.LBB93_31
.LBB93_31:                              //   in Loop: Header=BB93_19 Depth=2
	mov	x4, rax
	div	x4, 4
	mul	x4, 4
	sub	rax, x4
	add	rax, x2
	add	rax, x3
	add	t6, x3
	jmp	.LBB93_33
.LBB93_32:                              // %.loopexit8.i
                                        //   in Loop: Header=BB93_19 Depth=2
	jz	t7, .LBB93_36
	jmp	.LBB93_33
.LBB93_33:                              // %.preheader115
                                        //   in Loop: Header=BB93_19 Depth=2
	mov	x2, t6
.LBB93_34:                              //   Parent Loop BB93_2 Depth=1
                                        //     Parent Loop BB93_19 Depth=2
                                        // =>    This Inner Loop Header: Depth=3
	mov	x3, [rax]
add	t7, -1
	mov	x4, [t6]
add	rax, 1
	rem	x3, 256
add	x2, 1
	div	x4, 256
	mul	x4, 256
	add	x4, x3
	mov	[t6], x4
	mov	t6, x2
	jnz	t7, .LBB93_34
	jmp	.LBB93_35
.LBB93_35:                              // %memcpy.exit.loopexit
                                        //   in Loop: Header=BB93_19 Depth=2
	mov	x2, [r7]
.LBB93_36:                              // %memcpy.exit
                                        //   in Loop: Header=BB93_19 Depth=2
	add	x2, t5
	mov	t6, x2
add	t6, -2147483648
	mov	[r7], x2
	jl	t6, t1, .LBB93_38
	jmp	.LBB93_37
.LBB93_37:                              //   in Loop: Header=BB93_19 Depth=2
	add	x2, t0
	mov	t6, [x2]
	div	t6, 256
	mul	t6, 256
	mov	[x2], t6
	inline data modify storage std:vm s1 set value {str: "", next: ""}
	inline tellraw @a {"storage": "std:vm", "nbt": "s1.str"}
	mov	[r7], 0
	mov	x2, 0
.LBB93_38:                              //   in Loop: Header=BB93_19 Depth=2
	add	r0, t5
	sub	t4, t5
	sub	r1, t5
	jnz	t4, .LBB93_19
	jmp	.LBB93_39
.LBB93_39:                              // %.loopexit
                                        //   in Loop: Header=BB93_2 Depth=1
	jz	t3, .LBB93_41
	jmp	.LBB93_40
.LBB93_40:                              //   in Loop: Header=BB93_2 Depth=1
	mov	t3, mcasm_static_645f5811ad2cee0fb5713eba523b226d
	add	t3, [r7]
	mov	t4, [t3]
add	r0, 1
	div	t4, 256
	mul	t4, 256
	mov	[t3], t4
	inline data modify storage std:vm s1 set value {str: "", next: ""}
add	r1, -1
	inline tellraw @a {"storage": "std:vm", "nbt": "s1.str"}
	mov	[r7], 0
.LBB93_41:                              //   in Loop: Header=BB93_2 Depth=1
	jnz	r1, .LBB93_2
	jmp	.LBB93_42
.LBB93_42:                              // %.loopexit9
	mov	rax, 0
	mov	x14, [rsp]
	mov	x13, [rsp+4]
	mov	x12, [rsp+8]
	mov	x11, [rsp+12]
	mov	x10, [rsp+16]
	mov	x9, [rsp+20]
	mov	x8, [rsp+24]
	mov	x7, [rsp+28]
	mov	x6, [rsp+32]
	mov	x5, [rsp+36]
	mov	x4, [rsp+40]
	mov	x3, [rsp+44]
	mov	x2, [rsp+48]
	mov	x1, [rsp+52]
	mov	x0, [rsp+56]
add	rsp, 60
	ret
// -- End function
// -- Begin function vprintf
vprintf:                                // @vprintf
// %bb.0:
sub	rsp, 532
	mov	[rsp+528], x0
	mov	[rsp+524], x1
	mov	[rsp+520], x2
	mov	r3, r1
	mov	[rsp+516], r3
	mov	[rsp+512], r3
	mov	r2, rsp
	mov	r1, 512
	mov	x1, r0
	mov	r0, r2
	mov	r2, x1
	call	vsnprintf
	mov	x2, rax
	mov	r0, 0
	mov	rax, -1
	jl	x2, r0, .LBB94_41
	jmp	.LBB94_1
.LBB94_1:
	mov	r0, 511
	jg	x2, r0, .LBB94_3
	jmp	.LBB94_2
.LBB94_2:                               // %.thread
	mov	r0, rsp
	mov	r1, x2
	call	__stdout_linebuf_write
	mov	rax, x2
	jmp	.LBB94_41
.LBB94_3:
add	x2, 1
	mov	r0, x2
	call	malloc
	mov	x0, rax
	jnz	x0, .LBB94_5
	jmp	.LBB94_4
.LBB94_4:
	mov	r0, mcasm_static_c36e2a1e9dbe54145ed78edb6b5912ff
	mov	[r0], 12
	mov	rax, -1
	jmp	.LBB94_41
.LBB94_5:
	mov	r3, [rsp+516]
	mov	[rsp+512], r3
	mov	r0, x0
	mov	r1, x2
	mov	r2, x1
	call	vsnprintf
	mov	r0, -1
	jg	rax, r0, .LBB94_23
	jmp	.LBB94_6
.LBB94_6:
	mov	r0, 131072
	mov	r1, [r0]
	mov	r2, 1296125004
	je	r1, r2, .LBB94_8
	jmp	.LBB94_7
.LBB94_7:
	mov	[r0], 1296125004
	mov	r0, 131073
	mov	[r0], 131075
	mov	r0, 131074
	mov	[r0], 0
	mov	r0, x0
add	r0, -1
	mov	r3, [r0]
	mov	r4, 0
	mov	r1, 0
	mov	r2, 0
	jmp	.LBB94_13
.LBB94_8:
	mov	r0, 131074
	mov	r1, [r0]
	mov	r0, x0
add	r0, -1
	mov	r3, [r0]
	inline execute store success score r2 vm_regs unless score r1 vm_regs matches 0
	mov	r4, 0
	jz	r1, .LBB94_13
	jmp	.LBB94_9
.LBB94_9:
	jge	r1, r0, .LBB94_13
	jmp	.LBB94_10
.LBB94_10:                              // %.preheader.i.preheader
.LBB94_11:                              // %.preheader.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r4, r1
add	r1, 1
	mov	r1, [r1]
	inline execute store success score r2 vm_regs unless score r1 vm_regs matches 0
	jz	r1, .LBB94_13
	jmp	.LBB94_12
.LBB94_12:                              // %.preheader.i
                                        //   in Loop: Header=BB94_11 Depth=1
	jl	r1, r0, .LBB94_11
	jmp	.LBB94_13
.LBB94_13:                              // %.loopexit.i
	jne	r1, r0, .LBB94_15
	jmp	.LBB94_14
.LBB94_14:
	call	abort
.LBB94_15:
	mov	r5, 131074
	jz	r4, .LBB94_19
	jmp	.LBB94_16
.LBB94_16:
	mov	r5, [r4]
	mov	r6, r5
	add	r6, r4
	jne	r6, r0, .LBB94_18
	jmp	.LBB94_17
.LBB94_17:
	add	r5, r3
	mov	[r4], r5
	mov	r0, r4
	jmp	.LBB94_20
.LBB94_18:
add	r4, 1
	mov	r5, r4
.LBB94_19:
	mov	[r5], r0
	mov	[x0], r1
.LBB94_20:
	rem	r2, 2
	mov	rax, -1
	jz	r2, .LBB94_41
	jmp	.LBB94_21
.LBB94_21:
	mov	r2, [r0]
	mov	r3, r2
	add	r3, r0
	jne	r3, r1, .LBB94_41
	jmp	.LBB94_22
.LBB94_22:
	add	r2, [r1]
	mov	[r0], r2
add	r1, 1
	mov	r1, [r1]
add	r0, 1
	mov	[r0], r1
	jmp	.LBB94_41
.LBB94_23:
	mov	r0, x0
	mov	r1, rax
	mov	x1, rax
	call	__stdout_linebuf_write
	mov	rax, x1
	mov	r0, rsp
	je	x0, r0, .LBB94_41
	jmp	.LBB94_24
.LBB94_24:
	mov	r0, 131072
	mov	r1, [r0]
	mov	r2, 1296125004
	je	r1, r2, .LBB94_26
	jmp	.LBB94_25
.LBB94_25:
	mov	[r0], 1296125004
	mov	r0, 131073
	mov	[r0], 131075
	mov	r0, 131074
	mov	[r0], 0
	mov	r0, x0
add	r0, -1
	mov	r3, [r0]
	mov	r4, 0
	mov	r1, 0
	mov	r2, 0
	jmp	.LBB94_31
.LBB94_26:
	mov	r0, 131074
	mov	r1, [r0]
	mov	r0, x0
add	r0, -1
	mov	r3, [r0]
	inline execute store success score r2 vm_regs unless score r1 vm_regs matches 0
	mov	r4, 0
	jz	r1, .LBB94_31
	jmp	.LBB94_27
.LBB94_27:
	jge	r1, r0, .LBB94_31
	jmp	.LBB94_28
.LBB94_28:                              // %.preheader.i5.preheader
.LBB94_29:                              // %.preheader.i5
                                        // =>This Inner Loop Header: Depth=1
	mov	r4, r1
add	r1, 1
	mov	r1, [r1]
	inline execute store success score r2 vm_regs unless score r1 vm_regs matches 0
	jz	r1, .LBB94_31
	jmp	.LBB94_30
.LBB94_30:                              // %.preheader.i5
                                        //   in Loop: Header=BB94_29 Depth=1
	jl	r1, r0, .LBB94_29
	jmp	.LBB94_31
.LBB94_31:                              // %.loopexit.i4
	jne	r1, r0, .LBB94_33
	jmp	.LBB94_32
.LBB94_32:
	call	abort
.LBB94_33:
	mov	r5, 131074
	jz	r4, .LBB94_37
	jmp	.LBB94_34
.LBB94_34:
	mov	r5, [r4]
	mov	r6, r5
	add	r6, r4
	jne	r6, r0, .LBB94_36
	jmp	.LBB94_35
.LBB94_35:
	add	r5, r3
	mov	[r4], r5
	mov	r0, r4
	jmp	.LBB94_38
.LBB94_36:
add	r4, 1
	mov	r5, r4
.LBB94_37:
	mov	[r5], r0
	mov	[x0], r1
.LBB94_38:
	rem	r2, 2
	jz	r2, .LBB94_41
	jmp	.LBB94_39
.LBB94_39:
	mov	r2, [r0]
	mov	r3, r2
	add	r3, r0
	jne	r3, r1, .LBB94_41
	jmp	.LBB94_40
.LBB94_40:
	add	r2, [r1]
	mov	[r0], r2
add	r1, 1
	mov	r1, [r1]
add	r0, 1
	mov	[r0], r1
.LBB94_41:                              // %free.exit
	mov	x2, [rsp+520]
	mov	x1, [rsp+524]
	mov	x0, [rsp+528]
add	rsp, 532
	ret
// -- End function
// -- Begin function vsnprintf
vsnprintf:                              // @vsnprintf
// %bb.0:
sub	rsp, 564
	mov	[rsp+560], x0
	mov	[rsp+556], x1
	mov	[rsp+552], x2
	mov	[rsp+548], x3
	mov	[rsp+544], x4
	mov	[rsp+540], x5
	mov	[rsp+536], x6
	mov	[rsp+532], x7
	mov	[rsp+528], x8
	mov	[rsp+524], x9
	mov	[rsp+520], x10
	mov	[rsp+516], x11
	mov	[rsp+512], x12
	mov	[rsp+508], x13
	mov	[rsp+504], x14
	mov	[rsp+500], x15
	mov	[rsp+80], r3
	mov	[rsp+68], r0
	mov	r0, rsp
add	r0, 72
	mov	[r0], r1
	mov	r0, rsp
add	r0, 76
	mov	[r0], 0
	mov	x9, rsp
add	x9, 84
	rem	x9, 4
	mov	x0, r2
	mov	r0, x9
	rem	r0, 4
	add	r0, r0
	mov	r1, x9
	sub	r1, r0
	mov	x13, rsp
add	x13, 86
add	r1, 4
	mov	[rsp+32], r1
	mov	x14, rsp
add	x14, 85
	mov	x3, rsp
add	x3, 405
	mov	x10, rsp
add	x10, 339
	mov	r0, rsp
add	r0, 403
	mov	[rsp+44], r0
	mov	x4, 37
	mov	x5, 42
	mov	t0, 32
	mov	t1, 35
	mov	t2, 46
	mov	x6, -2147483638
	mov	x8, 1
	mov	r0, mcasm_static_c2740cbaedfbdf30c447207c9753d286
	mov	r1, mcasm_static_703dc987fde950a9a1a77e622af50a64
	sub	r1, r0
	mov	[rsp+24], r1
	mov	r0, mcasm_static_7bdf16df9bdb1c554a0569b0524e9b41
	mov	r1, mcasm_static_0d981468e49a729f8303055d0c902ab3
	sub	r1, r0
	mov	[rsp+48], r1
	mov	t4, 43
	mov	t5, 45
	mov	[rsp+40], x13
	mov	[rsp+52], x3
	mov	[rsp+36], x10
.LBB95_1:                               // =>This Loop Header: Depth=1
                                        //     Child Loop BB95_44 Depth 2
                                        //       Child Loop BB95_40 Depth 3
                                        //         Child Loop BB95_36 Depth 4
                                        //           Child Loop BB95_16 Depth 5
                                        //             Child Loop BB95_24 Depth 6
                                        //             Child Loop BB95_8 Depth 6
                                        //     Child Loop BB95_58 Depth 2
                                        //     Child Loop BB95_64 Depth 2
                                        //     Child Loop BB95_449 Depth 2
                                        //     Child Loop BB95_451 Depth 2
                                        //     Child Loop BB95_453 Depth 2
                                        //     Child Loop BB95_462 Depth 2
                                        //     Child Loop BB95_471 Depth 2
                                        //     Child Loop BB95_481 Depth 2
                                        //     Child Loop BB95_180 Depth 2
                                        //     Child Loop BB95_164 Depth 2
                                        //     Child Loop BB95_505 Depth 2
                                        //     Child Loop BB95_518 Depth 2
                                        //     Child Loop BB95_211 Depth 2
                                        //     Child Loop BB95_215 Depth 2
                                        //     Child Loop BB95_223 Depth 2
                                        //     Child Loop BB95_225 Depth 2
                                        //     Child Loop BB95_230 Depth 2
                                        //     Child Loop BB95_204 Depth 2
                                        //     Child Loop BB95_206 Depth 2
                                        //     Child Loop BB95_208 Depth 2
                                        //     Child Loop BB95_314 Depth 2
                                        //     Child Loop BB95_317 Depth 2
                                        //     Child Loop BB95_320 Depth 2
                                        //     Child Loop BB95_326 Depth 2
                                        //     Child Loop BB95_329 Depth 2
                                        //     Child Loop BB95_332 Depth 2
                                        //     Child Loop BB95_338 Depth 2
                                        //     Child Loop BB95_340 Depth 2
                                        //     Child Loop BB95_342 Depth 2
                                        //     Child Loop BB95_352 Depth 2
                                        //     Child Loop BB95_355 Depth 2
                                        //     Child Loop BB95_358 Depth 2
                                        //     Child Loop BB95_368 Depth 2
                                        //     Child Loop BB95_370 Depth 2
                                        //     Child Loop BB95_372 Depth 2
                                        //     Child Loop BB95_377 Depth 2
                                        //     Child Loop BB95_380 Depth 2
                                        //     Child Loop BB95_387 Depth 2
                                        //     Child Loop BB95_394 Depth 2
                                        //     Child Loop BB95_396 Depth 2
                                        //     Child Loop BB95_398 Depth 2
                                        //     Child Loop BB95_303 Depth 2
                                        //     Child Loop BB95_305 Depth 2
                                        //     Child Loop BB95_307 Depth 2
                                        //     Child Loop BB95_255 Depth 2
                                        //     Child Loop BB95_257 Depth 2
                                        //     Child Loop BB95_258 Depth 2
                                        //     Child Loop BB95_264 Depth 2
                                        //     Child Loop BB95_268 Depth 2
                                        //     Child Loop BB95_274 Depth 2
                                        //     Child Loop BB95_280 Depth 2
                                        //     Child Loop BB95_283 Depth 2
                                        //     Child Loop BB95_289 Depth 2
                                        //     Child Loop BB95_243 Depth 2
                                        //     Child Loop BB95_245 Depth 2
                                        //     Child Loop BB95_247 Depth 2
                                        //     Child Loop BB95_406 Depth 2
                                        //     Child Loop BB95_421 Depth 2
                                        //     Child Loop BB95_430 Depth 2
                                        //     Child Loop BB95_440 Depth 2
	mov	r0, [x0]
	rem	r0, 256
	je	r0, x4, .LBB95_3
	jmp	.LBB95_2
.LBB95_2:                               //   in Loop: Header=BB95_1 Depth=1
	jz	r0, .LBB95_529
	jmp	.LBB95_4
.LBB95_3:                               // %.preheader165.preheader
                                        //   in Loop: Header=BB95_1 Depth=1
	mov	x7, 0
	mov	r1, 32
	mov	r2, x0
	mov	x2, 0
	mov	r0, 0
	mov	r4, 0
	mov	x1, 0
	jmp	.LBB95_44
.LBB95_4:                               //   in Loop: Header=BB95_1 Depth=1
	mov	r1, rsp
add	r1, 72
	mov	r3, [r1]
	mov	r1, rsp
add	r1, 76
	mov	r1, [r1]
	mov	r2, r1
add	r2, 1
	jz	r3, .LBB95_7
	jmp	.LBB95_5
.LBB95_5:                               //   in Loop: Header=BB95_1 Depth=1
add	r3, -2147483648
	mov	r4, r2
add	r4, -2147483648
	jge	r4, r3, .LBB95_7
	jmp	.LBB95_6
.LBB95_6:                               //   in Loop: Header=BB95_1 Depth=1
	add	r1, [rsp+68]
	mov	r2, [r1]
	rem	r0, 256
	div	r2, 256
	mul	r2, 256
	add	r2, r0
	mov	[r1], r2
	mov	r0, rsp
add	r0, 76
	mov	r2, 1
	add	r2, [r0]
.LBB95_7:                               //   in Loop: Header=BB95_1 Depth=1
add	x0, 1
	mov	r0, rsp
add	r0, 76
	mov	[r0], r2
	jmp	.LBB95_1
.LBB95_8:                               // %.preheader
                                        //   Parent Loop BB95_1 Depth=1
                                        //     Parent Loop BB95_44 Depth=2
                                        //       Parent Loop BB95_40 Depth=3
                                        //         Parent Loop BB95_36 Depth=4
                                        //           Parent Loop BB95_16 Depth=5
                                        // =>          This Inner Loop Header: Depth=6
add	r2, 1
	mov	r5, [r2]
	rem	r5, 256
	je	r5, t5, .LBB95_8
	jmp	.LBB95_9
.LBB95_9:                               // %.preheader
                                        //   in Loop: Header=BB95_16 Depth=5
	mov	r3, 41
	jg	r5, r3, .LBB95_12
	jmp	.LBB95_10
.LBB95_10:                              // %.preheader
                                        //   in Loop: Header=BB95_36 Depth=4
	je	r5, t0, .LBB95_33
	jmp	.LBB95_11
.LBB95_11:                              // %.preheader
                                        //   in Loop: Header=BB95_40 Depth=3
	je	r5, t1, .LBB95_37
	jmp	.LBB95_53
.LBB95_12:                              // %.preheader
                                        //   in Loop: Header=BB95_16 Depth=5
	je	r5, x5, .LBB95_45
	jmp	.LBB95_13
.LBB95_13:                              // %.preheader
                                        //   in Loop: Header=BB95_16 Depth=5
	mov	r3, 48
	je	r5, r3, .LBB95_41
	jmp	.LBB95_14
.LBB95_14:                              // %.preheader
                                        //   in Loop: Header=BB95_16 Depth=5
	jne	r5, t4, .LBB95_53
	jmp	.LBB95_15
.LBB95_15:                              // %.loopexit99.outer.loopexit
                                        //   in Loop: Header=BB95_16 Depth=5
	mov	r4, 1
	mov	x1, 1
.LBB95_16:                              // %.loopexit99.outer
                                        //   Parent Loop BB95_1 Depth=1
                                        //     Parent Loop BB95_44 Depth=2
                                        //       Parent Loop BB95_40 Depth=3
                                        //         Parent Loop BB95_36 Depth=4
                                        // =>        This Loop Header: Depth=5
                                        //             Child Loop BB95_24 Depth 6
                                        //             Child Loop BB95_8 Depth 6
	mov	r3, r2
add	r3, 1
	mov	r5, [r3]
	rem	r5, 256
	jg	r5, x5, .LBB95_20
	jmp	.LBB95_17
.LBB95_17:                              // %.loopexit99.outer
                                        //   in Loop: Header=BB95_36 Depth=4
	je	r5, t0, .LBB95_35
	jmp	.LBB95_18
.LBB95_18:                              // %.loopexit99.outer
                                        //   in Loop: Header=BB95_40 Depth=3
	je	r5, t1, .LBB95_39
	jmp	.LBB95_19
.LBB95_19:                              // %.loopexit99.outer
                                        //   in Loop: Header=BB95_1 Depth=1
	je	r5, x5, .LBB95_47
	jmp	.LBB95_55
.LBB95_20:                              // %.loopexit99.outer
                                        //   in Loop: Header=BB95_16 Depth=5
	je	r5, t4, .LBB95_23
	jmp	.LBB95_21
.LBB95_21:                              // %.loopexit99.outer
                                        //   in Loop: Header=BB95_16 Depth=5
	je	r5, t5, .LBB95_32
	jmp	.LBB95_22
.LBB95_22:                              // %.loopexit99.outer
                                        //   in Loop: Header=BB95_44 Depth=2
	mov	r2, 48
	je	r5, r2, .LBB95_43
	jmp	.LBB95_55
.LBB95_23:                              // %.loopexit99.preheader
                                        //   in Loop: Header=BB95_16 Depth=5
.LBB95_24:                              // %.loopexit99
                                        //   Parent Loop BB95_1 Depth=1
                                        //     Parent Loop BB95_44 Depth=2
                                        //       Parent Loop BB95_40 Depth=3
                                        //         Parent Loop BB95_36 Depth=4
                                        //           Parent Loop BB95_16 Depth=5
                                        // =>          This Inner Loop Header: Depth=6
add	r3, 1
	mov	r5, [r3]
	rem	r5, 256
	je	r5, t4, .LBB95_24
	jmp	.LBB95_25
.LBB95_25:                              // %.loopexit99
                                        //   in Loop: Header=BB95_16 Depth=5
	mov	r2, 41
	jg	r5, r2, .LBB95_28
	jmp	.LBB95_26
.LBB95_26:                              // %.loopexit99
                                        //   in Loop: Header=BB95_36 Depth=4
	je	r5, t0, .LBB95_34
	jmp	.LBB95_27
.LBB95_27:                              // %.loopexit99
                                        //   in Loop: Header=BB95_40 Depth=3
	je	r5, t1, .LBB95_38
	jmp	.LBB95_54
.LBB95_28:                              // %.loopexit99
                                        //   in Loop: Header=BB95_16 Depth=5
	je	r5, x5, .LBB95_46
	jmp	.LBB95_29
.LBB95_29:                              // %.loopexit99
                                        //   in Loop: Header=BB95_16 Depth=5
	mov	r2, 48
	je	r5, r2, .LBB95_42
	jmp	.LBB95_30
.LBB95_30:                              // %.loopexit99
                                        //   in Loop: Header=BB95_16 Depth=5
	jne	r5, t5, .LBB95_54
	jmp	.LBB95_31
.LBB95_31:                              // %.preheader.preheader.loopexit
                                        //   in Loop: Header=BB95_16 Depth=5
	mov	r4, 1
.LBB95_32:                              // %.preheader.preheader
                                        //   in Loop: Header=BB95_16 Depth=5
	mov	r2, r3
	jmp	.LBB95_8
.LBB95_33:                              // %.loopexit100.backedge.loopexit
                                        //   in Loop: Header=BB95_36 Depth=4
	mov	r0, 1
	mov	x1, 1
	jmp	.LBB95_36
.LBB95_34:                              // %.loopexit100.backedge.loopexit2
                                        //   in Loop: Header=BB95_36 Depth=4
	mov	r0, 1
	mov	r2, r3
	mov	r4, 1
	jmp	.LBB95_36
.LBB95_35:                              // %.loopexit100.backedge.loopexit7
                                        //   in Loop: Header=BB95_36 Depth=4
	mov	r0, 1
	mov	r2, r3
.LBB95_36:                              // %.loopexit100
                                        //   Parent Loop BB95_1 Depth=1
                                        //     Parent Loop BB95_44 Depth=2
                                        //       Parent Loop BB95_40 Depth=3
                                        // =>      This Loop Header: Depth=4
                                        //           Child Loop BB95_16 Depth 5
                                        //             Child Loop BB95_24 Depth 6
                                        //             Child Loop BB95_8 Depth 6
	jmp	.LBB95_16
.LBB95_37:                              // %.loopexit101.backedge.loopexit
                                        //   in Loop: Header=BB95_40 Depth=3
	mov	x2, 1
	mov	x1, 1
	jmp	.LBB95_40
.LBB95_38:                              // %.loopexit101.backedge.loopexit3
                                        //   in Loop: Header=BB95_40 Depth=3
	mov	x2, 1
	mov	r2, r3
	mov	r4, 1
	jmp	.LBB95_40
.LBB95_39:                              // %.loopexit101.backedge.loopexit8
                                        //   in Loop: Header=BB95_40 Depth=3
	mov	x2, 1
	mov	r2, r3
.LBB95_40:                              // %.loopexit101
                                        //   Parent Loop BB95_1 Depth=1
                                        //     Parent Loop BB95_44 Depth=2
                                        // =>    This Loop Header: Depth=3
                                        //         Child Loop BB95_36 Depth 4
                                        //           Child Loop BB95_16 Depth 5
                                        //             Child Loop BB95_24 Depth 6
                                        //             Child Loop BB95_8 Depth 6
	jmp	.LBB95_36
.LBB95_41:                              // %.preheader165.backedge.loopexit
                                        //   in Loop: Header=BB95_44 Depth=2
	mov	x7, 1
	mov	r1, r5
	mov	x1, 1
	jmp	.LBB95_44
.LBB95_42:                              // %.preheader165.backedge.loopexit4
                                        //   in Loop: Header=BB95_44 Depth=2
	mov	x7, 1
	mov	r2, r3
	mov	r1, r5
	mov	r4, 1
	jmp	.LBB95_44
.LBB95_43:                              // %.preheader165.backedge.loopexit9
                                        //   in Loop: Header=BB95_44 Depth=2
	mov	x7, 1
	mov	r2, r3
	mov	r1, r5
.LBB95_44:                              // %.preheader165
                                        //   Parent Loop BB95_1 Depth=1
                                        // =>  This Loop Header: Depth=2
                                        //       Child Loop BB95_40 Depth 3
                                        //         Child Loop BB95_36 Depth 4
                                        //           Child Loop BB95_16 Depth 5
                                        //             Child Loop BB95_24 Depth 6
                                        //             Child Loop BB95_8 Depth 6
	jmp	.LBB95_40
.LBB95_45:                              // %.loopexit103.loopexit
                                        //   in Loop: Header=BB95_1 Depth=1
add	r2, -1
	mov	x1, 1
	jmp	.LBB95_48
.LBB95_46:                              // %.loopexit103.loopexit5
                                        //   in Loop: Header=BB95_1 Depth=1
add	r3, -1
	mov	r4, 1
	mov	r2, r3
	jmp	.LBB95_48
.LBB95_47:                              // %.loopexit103.loopexit10
                                        //   in Loop: Header=BB95_1 Depth=1
.LBB95_48:                              // %.loopexit103
                                        //   in Loop: Header=BB95_1 Depth=1
	mov	r3, [rsp+80]
	mov	r5, r3
add	r5, 4
	mov	[rsp+80], r5
	mov	r5, [r3]
	mov	x11, r5
	mov	r3, -1
	jg	r5, r3, .LBB95_50
	jmp	.LBB95_49
.LBB95_49:                              //   in Loop: Header=BB95_1 Depth=1
	mov	x11, 0
	sub	x11, r5
.LBB95_50:                              //   in Loop: Header=BB95_1 Depth=1
	mov	r3, 1
	mov	r6, 0
	jl	r5, r6, .LBB95_52
	jmp	.LBB95_51
.LBB95_51:                              //   in Loop: Header=BB95_1 Depth=1
	mov	r3, x1
.LBB95_52:                              //   in Loop: Header=BB95_1 Depth=1
add	r2, 2
	mov	r5, [r2]
	rem	r5, 256
	mov	x1, r3
	jmp	.LBB95_59
.LBB95_53:                              // %.loopexit.loopexit
                                        //   in Loop: Header=BB95_1 Depth=1
	mov	x1, 1
	jmp	.LBB95_56
.LBB95_54:                              // %.loopexit.loopexit1
                                        //   in Loop: Header=BB95_1 Depth=1
	mov	r4, 1
	mov	r2, r3
	jmp	.LBB95_56
.LBB95_55:                              // %.loopexit.loopexit6
                                        //   in Loop: Header=BB95_1 Depth=1
	mov	r2, r3
.LBB95_56:                              // %.loopexit
                                        //   in Loop: Header=BB95_1 Depth=1
	mov	r3, r5
add	r3, -48
	rem	r3, 256
add	r3, -2147483648
	mov	x11, 0
	mov	r6, -2147483639
	jg	r3, r6, .LBB95_59
	jmp	.LBB95_57
.LBB95_57:                              // %.preheader163.preheader
                                        //   in Loop: Header=BB95_1 Depth=1
.LBB95_58:                              // %.preheader163
                                        //   Parent Loop BB95_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mul	x11, 10
add	r5, -48
	rem	r5, 256
	add	x11, r5
add	r2, 1
	mov	r5, [r2]
	rem	r5, 256
	mov	r3, r5
add	r3, -48
	rem	r3, 256
add	r3, -2147483648
	jl	r3, x6, .LBB95_58
	jmp	.LBB95_59
.LBB95_59:                              // %.loopexit164
                                        //   in Loop: Header=BB95_1 Depth=1
	mov	r6, r5
	rem	r6, 256
	mov	r3, -1
	jne	r6, t2, .LBB95_65
	jmp	.LBB95_60
.LBB95_60:                              //   in Loop: Header=BB95_1 Depth=1
	mov	r6, r2
add	r6, 1
	mov	r5, [r6]
	rem	r5, 256
	jne	r5, x5, .LBB95_62
	jmp	.LBB95_61
.LBB95_61:                              //   in Loop: Header=BB95_1 Depth=1
	mov	r3, [rsp+80]
	mov	r5, r3
add	r5, 4
	mov	[rsp+80], r5
	mov	r3, [r3]
add	r2, 2
	inline execute store success score r6 vm_regs unless score r3 vm_regs matches ..-1
	mov	r5, [r2]
add	r3, 1
	mul	r3, r6
add	r3, -1
	rem	r5, 256
	jmp	.LBB95_65
.LBB95_62:                              //   in Loop: Header=BB95_1 Depth=1
	mov	r7, r5
add	r7, -48
	rem	r7, 256
add	r7, -2147483648
	mov	r3, 0
	mov	r2, r6
	mov	t3, -2147483639
	jg	r7, t3, .LBB95_65
	jmp	.LBB95_63
.LBB95_63:                              // %.preheader161.preheader
                                        //   in Loop: Header=BB95_1 Depth=1
	mov	r2, r6
.LBB95_64:                              // %.preheader161
                                        //   Parent Loop BB95_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mul	r3, 10
add	r5, -48
	rem	r5, 256
	add	r3, r5
add	r2, 1
	mov	r5, [r2]
	rem	r5, 256
	mov	r6, r5
add	r6, -48
	rem	r6, 256
add	r6, -2147483648
	jl	r6, x6, .LBB95_64
	jmp	.LBB95_65
.LBB95_65:                              // %.loopexit162
                                        //   in Loop: Header=BB95_1 Depth=1
	rem	r5, 256
	mov	r6, 0
	mov	r7, 107
	jg	r5, r7, .LBB95_68
	jmp	.LBB95_66
.LBB95_66:                              // %.loopexit162
                                        //   in Loop: Header=BB95_1 Depth=1
	mov	r7, 76
	je	r5, r7, .LBB95_75
	jmp	.LBB95_67
.LBB95_67:                              // %.loopexit162
                                        //   in Loop: Header=BB95_1 Depth=1
	mov	r7, 104
	je	r5, r7, .LBB95_71
	jmp	.LBB95_78
.LBB95_68:                              // %.loopexit162
                                        //   in Loop: Header=BB95_1 Depth=1
	mov	r7, 108
	je	r5, r7, .LBB95_73
	jmp	.LBB95_69
.LBB95_69:                              // %.loopexit162
                                        //   in Loop: Header=BB95_1 Depth=1
	mov	r7, 116
	je	r5, r7, .LBB95_77
	jmp	.LBB95_70
.LBB95_70:                              // %.loopexit162
                                        //   in Loop: Header=BB95_1 Depth=1
	mov	r7, 122
	je	r5, r7, .LBB95_76
	jmp	.LBB95_78
.LBB95_71:                              //   in Loop: Header=BB95_1 Depth=1
	mov	x0, r2
add	x0, 1
	mov	x15, [x0]
	rem	x15, 256
	mov	r6, 2
	mov	r5, 104
	jne	x15, r5, .LBB95_79
	jmp	.LBB95_72
.LBB95_72:                              //   in Loop: Header=BB95_1 Depth=1
add	r2, 2
	mov	r6, 1
	jmp	.LBB95_78
.LBB95_73:                              //   in Loop: Header=BB95_1 Depth=1
	mov	x0, r2
add	x0, 1
	mov	x15, [x0]
	rem	x15, 256
	mov	r6, 3
	mov	r5, 108
	jne	x15, r5, .LBB95_79
	jmp	.LBB95_74
.LBB95_74:                              //   in Loop: Header=BB95_1 Depth=1
add	r2, 2
	mov	r6, 4
	jmp	.LBB95_78
.LBB95_75:                              //   in Loop: Header=BB95_1 Depth=1
add	r2, 1
	mov	r6, 5
	jmp	.LBB95_78
.LBB95_76:                              //   in Loop: Header=BB95_1 Depth=1
add	r2, 1
	mov	r6, 6
	jmp	.LBB95_78
.LBB95_77:                              //   in Loop: Header=BB95_1 Depth=1
add	r2, 1
	mov	r6, 7
.LBB95_78:                              //   in Loop: Header=BB95_1 Depth=1
	mov	x15, [r2]
	rem	x15, 256
	mov	x0, r2
.LBB95_79:                              //   in Loop: Header=BB95_1 Depth=1
	mov	r5, x15
	rem	r5, 256
	jz	r5, .LBB95_529
	jmp	.LBB95_80
.LBB95_80:                              //   in Loop: Header=BB95_1 Depth=1
add	x0, 1
	mov	r2, 100
	jg	r5, r2, .LBB95_87
	jmp	.LBB95_81
.LBB95_81:                              //   in Loop: Header=BB95_1 Depth=1
	mov	r2, 87
	jg	r5, r2, .LBB95_84
	jmp	.LBB95_82
.LBB95_82:                              //   in Loop: Header=BB95_1 Depth=1
	mov	r2, r5
add	r2, 2147483579
	mov	r6, -2147483645
	jl	r2, r6, .LBB95_184
	jmp	.LBB95_83
.LBB95_83:                              //   in Loop: Header=BB95_1 Depth=1
	je	r5, x4, .LBB95_500
	jmp	.LBB95_522
.LBB95_84:                              //   in Loop: Header=BB95_1 Depth=1
	mov	r1, 88
	je	r5, r1, .LBB95_129
	jmp	.LBB95_85
.LBB95_85:                              //   in Loop: Header=BB95_1 Depth=1
	mov	r1, 99
	je	r5, r1, .LBB95_159
	jmp	.LBB95_86
.LBB95_86:                              //   in Loop: Header=BB95_1 Depth=1
	mov	r1, 100
	je	r5, r1, .LBB95_97
	jmp	.LBB95_522
.LBB95_87:                              //   in Loop: Header=BB95_1 Depth=1
	mov	r1, 110
	jg	r5, r1, .LBB95_91
	jmp	.LBB95_88
.LBB95_88:                              //   in Loop: Header=BB95_1 Depth=1
	mov	r1, r5
add	r1, 2147483547
	mov	r2, -2147483645
	jl	r1, r2, .LBB95_184
	jmp	.LBB95_89
.LBB95_89:                              //   in Loop: Header=BB95_1 Depth=1
	mov	r1, 105
	je	r5, r1, .LBB95_97
	jmp	.LBB95_90
.LBB95_90:                              //   in Loop: Header=BB95_1 Depth=1
	mov	r0, 110
	je	r5, r0, .LBB95_486
	jmp	.LBB95_522
.LBB95_91:                              //   in Loop: Header=BB95_1 Depth=1
	mov	r0, 114
	jg	r5, r0, .LBB95_94
	jmp	.LBB95_92
.LBB95_92:                              //   in Loop: Header=BB95_1 Depth=1
	mov	r0, 111
	je	r5, r0, .LBB95_144
	jmp	.LBB95_93
.LBB95_93:                              //   in Loop: Header=BB95_1 Depth=1
	mov	r0, 112
	je	r5, r0, .LBB95_485
	jmp	.LBB95_522
.LBB95_94:                              //   in Loop: Header=BB95_1 Depth=1
	mov	r0, 115
	je	r5, r0, .LBB95_445
	jmp	.LBB95_95
.LBB95_95:                              //   in Loop: Header=BB95_1 Depth=1
	mov	r0, 117
	je	r5, r0, .LBB95_114
	jmp	.LBB95_96
.LBB95_96:                              //   in Loop: Header=BB95_1 Depth=1
	mov	r0, 120
	je	r5, r0, .LBB95_129
	jmp	.LBB95_522
.LBB95_97:                              //   in Loop: Header=BB95_1 Depth=1
	mov	r1, 3
	jg	r6, r1, .LBB95_101
	jmp	.LBB95_98
.LBB95_98:                              //   in Loop: Header=BB95_1 Depth=1
	je	r6, x8, .LBB95_104
	jmp	.LBB95_99
.LBB95_99:                              //   in Loop: Header=BB95_1 Depth=1
	mov	r1, 2
	je	r6, r1, .LBB95_105
	jmp	.LBB95_100
.LBB95_100:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r1, 3
	je	r6, r1, .LBB95_106
	jmp	.LBB95_110
.LBB95_101:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r1, 4
	je	r6, r1, .LBB95_107
	jmp	.LBB95_102
.LBB95_102:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r1, 6
	je	r6, r1, .LBB95_108
	jmp	.LBB95_103
.LBB95_103:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r1, 7
	je	r6, r1, .LBB95_109
	jmp	.LBB95_110
.LBB95_104:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r1, [rsp+80]
	mov	r2, r1
add	r2, 4
	mov	[rsp+80], r2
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
	jmp	.LBB95_111
.LBB95_105:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r1, [rsp+80]
	mov	r2, r1
add	r2, 4
	mov	[rsp+80], r2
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
	jmp	.LBB95_111
.LBB95_106:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r1, [rsp+80]
	mov	r2, r1
add	r2, 4
	mov	[rsp+80], r2
	mov	r1, [r1]
	mov	r2, r1
	div	r2, 1073741824
	div	r2, 2
	jmp	.LBB95_111
.LBB95_107:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r2, [rsp+80]
	mov	r5, r2
add	r5, 4
	mov	[rsp+80], r5
	mov	r1, [r2]
add	r2, 8
	mov	[rsp+80], r2
	mov	r2, [r5]
	jmp	.LBB95_111
.LBB95_108:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r1, [rsp+80]
	mov	r2, r1
add	r2, 4
	mov	[rsp+80], r2
	mov	r1, [r1]
	mov	r2, r1
	div	r2, 1073741824
	div	r2, 2
	jmp	.LBB95_111
.LBB95_109:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r1, [rsp+80]
	mov	r2, r1
add	r2, 4
	mov	[rsp+80], r2
	mov	r1, [r1]
	mov	r2, r1
	div	r2, 1073741824
	div	r2, 2
	jmp	.LBB95_111
.LBB95_110:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r1, [rsp+80]
	mov	r2, r1
add	r2, 4
	mov	[rsp+80], r2
	mov	r1, [r1]
	mov	r2, r1
	div	r2, 1073741824
	div	r2, 2
.LBB95_111:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r5, -1
	jg	r2, r5, .LBB95_113
	jmp	.LBB95_112
.LBB95_112:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r7, 0
	sub	r7, r1
	inline execute store success score r1 vm_regs unless score r1 vm_regs matches 0
	add	r2, r1
	mov	t0, 0
	sub	t0, r2
	mov	r1, rsp
	mov	r2, rsp
	mov	r5, rsp
	mov	r6, rsp
add	r1, 16
	mov	[r1], r3
add	r2, 12
	mov	[r2], x11
add	r5, 8
	mov	[r5], x7
add	r6, 4
	mov	[r6], r0
	mov	[rsp], r4
	mov	r0, rsp
add	r0, 68
	mov	r3, 1
	mov	r4, 10
	mov	r5, 0
	mov	r6, 0
	mov	r1, r7
	mov	r2, t0
	mov	r7, x1
	call	format_integer
	mov	t0, 32
	mov	t1, 35
	mov	t2, 46
	mov	t4, 43
	mov	t5, 45
	jmp	.LBB95_1
.LBB95_113:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r5, rsp
	mov	r6, rsp
	mov	r7, rsp
	mov	t0, rsp
add	r5, 16
	mov	[r5], r3
add	r6, 12
	mov	[r6], x11
add	r7, 8
	mov	[r7], x7
add	t0, 4
	mov	[t0], r0
	mov	[rsp], r4
	mov	r0, rsp
add	r0, 68
	mov	r3, 0
	mov	r4, 10
	mov	r5, 0
	mov	r6, 0
	mov	r7, x1
	call	format_integer
	mov	t0, 32
	mov	t1, 35
	mov	t2, 46
	mov	t4, 43
	mov	t5, 45
	jmp	.LBB95_1
.LBB95_114:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r0, 3
	jg	r6, r0, .LBB95_118
	jmp	.LBB95_115
.LBB95_115:                             //   in Loop: Header=BB95_1 Depth=1
	je	r6, x8, .LBB95_121
	jmp	.LBB95_116
.LBB95_116:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r0, 2
	je	r6, r0, .LBB95_122
	jmp	.LBB95_117
.LBB95_117:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r0, 3
	je	r6, r0, .LBB95_123
	jmp	.LBB95_127
.LBB95_118:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r0, 4
	je	r6, r0, .LBB95_124
	jmp	.LBB95_119
.LBB95_119:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r0, 6
	je	r6, r0, .LBB95_125
	jmp	.LBB95_120
.LBB95_120:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r0, 7
	je	r6, r0, .LBB95_126
	jmp	.LBB95_127
.LBB95_121:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r0, [rsp+80]
	mov	r1, r0
add	r1, 4
	mov	[rsp+80], r1
	mov	r1, [r0]
	rem	r1, 256
	mov	r2, 0
	jmp	.LBB95_128
.LBB95_122:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r0, [rsp+80]
	mov	r1, r0
add	r1, 4
	mov	[rsp+80], r1
	mov	r1, [r0]
	rem	r1, 65536
	mov	r2, 0
	jmp	.LBB95_128
.LBB95_123:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r0, [rsp+80]
	mov	r1, r0
add	r1, 4
	mov	[rsp+80], r1
	mov	r1, [r0]
	mov	r2, 0
	jmp	.LBB95_128
.LBB95_124:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r0, [rsp+80]
	mov	r2, r0
add	r2, 4
	mov	[rsp+80], r2
	mov	r1, [r0]
add	r0, 8
	mov	[rsp+80], r0
	mov	r2, [r2]
	jmp	.LBB95_128
.LBB95_125:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r0, [rsp+80]
	mov	r1, r0
add	r1, 4
	mov	[rsp+80], r1
	mov	r1, [r0]
	mov	r2, 0
	jmp	.LBB95_128
.LBB95_126:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r0, [rsp+80]
	mov	r1, r0
add	r1, 4
	mov	[rsp+80], r1
	mov	r1, [r0]
	mov	r2, r1
	div	r2, 1073741824
	div	r2, 2
	jmp	.LBB95_128
.LBB95_127:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r0, [rsp+80]
	mov	r1, r0
add	r1, 4
	mov	[rsp+80], r1
	mov	r1, [r0]
	mov	r2, 0
.LBB95_128:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r0, rsp
	mov	r4, rsp
	mov	r5, rsp
	mov	r6, rsp
add	r0, 16
	mov	[r0], r3
add	r4, 12
	mov	[r4], x11
add	r5, 8
	mov	[r5], x7
add	r6, 4
	mov	[r6], 0
	mov	[rsp], 0
	mov	r0, rsp
add	r0, 68
	mov	r3, 0
	mov	r4, 10
	mov	r5, 0
	mov	r6, 0
	mov	r7, x1
	call	format_integer
	mov	t0, 32
	mov	t1, 35
	mov	t2, 46
	mov	t4, 43
	mov	t5, 45
	jmp	.LBB95_1
.LBB95_129:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r0, 3
	jg	r6, r0, .LBB95_133
	jmp	.LBB95_130
.LBB95_130:                             //   in Loop: Header=BB95_1 Depth=1
	je	r6, x8, .LBB95_136
	jmp	.LBB95_131
.LBB95_131:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r0, 2
	je	r6, r0, .LBB95_137
	jmp	.LBB95_132
.LBB95_132:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r0, 3
	je	r6, r0, .LBB95_138
	jmp	.LBB95_142
.LBB95_133:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r0, 4
	je	r6, r0, .LBB95_139
	jmp	.LBB95_134
.LBB95_134:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r0, 6
	je	r6, r0, .LBB95_140
	jmp	.LBB95_135
.LBB95_135:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r0, 7
	je	r6, r0, .LBB95_141
	jmp	.LBB95_142
.LBB95_136:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r0, [rsp+80]
	mov	r1, r0
add	r1, 4
	mov	[rsp+80], r1
	mov	r1, [r0]
	rem	r1, 256
	mov	r2, 0
	jmp	.LBB95_143
.LBB95_137:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r0, [rsp+80]
	mov	r1, r0
add	r1, 4
	mov	[rsp+80], r1
	mov	r1, [r0]
	rem	r1, 65536
	mov	r2, 0
	jmp	.LBB95_143
.LBB95_138:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r0, [rsp+80]
	mov	r1, r0
add	r1, 4
	mov	[rsp+80], r1
	mov	r1, [r0]
	mov	r2, 0
	jmp	.LBB95_143
.LBB95_139:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r0, [rsp+80]
	mov	r2, r0
add	r2, 4
	mov	[rsp+80], r2
	mov	r1, [r0]
add	r0, 8
	mov	[rsp+80], r0
	mov	r2, [r2]
	jmp	.LBB95_143
.LBB95_140:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r0, [rsp+80]
	mov	r1, r0
add	r1, 4
	mov	[rsp+80], r1
	mov	r1, [r0]
	mov	r2, 0
	jmp	.LBB95_143
.LBB95_141:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r0, [rsp+80]
	mov	r1, r0
add	r1, 4
	mov	[rsp+80], r1
	mov	r1, [r0]
	mov	r2, r1
	div	r2, 1073741824
	div	r2, 2
	jmp	.LBB95_143
.LBB95_142:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r0, [rsp+80]
	mov	r1, r0
add	r1, 4
	mov	[rsp+80], r1
	mov	r1, [r0]
	mov	r2, 0
.LBB95_143:                             //   in Loop: Header=BB95_1 Depth=1
	inline execute store success score r5 vm_regs if score r5 vm_regs matches 88
	mov	r0, rsp
	mov	r4, rsp
	mov	r6, rsp
	mov	r7, rsp
add	r0, 16
	mov	[r0], r3
add	r4, 12
	mov	[r4], x11
add	r6, 8
	mov	[r6], x7
add	r7, 4
	mov	[r7], 0
	mov	[rsp], 0
	mov	r0, rsp
add	r0, 68
	mov	r3, 0
	mov	r4, 16
	mov	r6, x2
	mov	r7, x1
	call	format_integer
	mov	t0, 32
	mov	t1, 35
	mov	t2, 46
	mov	t4, 43
	mov	t5, 45
	jmp	.LBB95_1
.LBB95_144:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r0, 3
	jg	r6, r0, .LBB95_148
	jmp	.LBB95_145
.LBB95_145:                             //   in Loop: Header=BB95_1 Depth=1
	je	r6, x8, .LBB95_151
	jmp	.LBB95_146
.LBB95_146:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r0, 2
	je	r6, r0, .LBB95_152
	jmp	.LBB95_147
.LBB95_147:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r0, 3
	je	r6, r0, .LBB95_153
	jmp	.LBB95_157
.LBB95_148:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r0, 4
	je	r6, r0, .LBB95_154
	jmp	.LBB95_149
.LBB95_149:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r0, 6
	je	r6, r0, .LBB95_155
	jmp	.LBB95_150
.LBB95_150:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r0, 7
	je	r6, r0, .LBB95_156
	jmp	.LBB95_157
.LBB95_151:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r0, [rsp+80]
	mov	r1, r0
add	r1, 4
	mov	[rsp+80], r1
	mov	r1, [r0]
	rem	r1, 256
	mov	r2, 0
	jmp	.LBB95_158
.LBB95_152:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r0, [rsp+80]
	mov	r1, r0
add	r1, 4
	mov	[rsp+80], r1
	mov	r1, [r0]
	rem	r1, 65536
	mov	r2, 0
	jmp	.LBB95_158
.LBB95_153:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r0, [rsp+80]
	mov	r1, r0
add	r1, 4
	mov	[rsp+80], r1
	mov	r1, [r0]
	mov	r2, 0
	jmp	.LBB95_158
.LBB95_154:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r0, [rsp+80]
	mov	r2, r0
add	r2, 4
	mov	[rsp+80], r2
	mov	r1, [r0]
add	r0, 8
	mov	[rsp+80], r0
	mov	r2, [r2]
	jmp	.LBB95_158
.LBB95_155:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r0, [rsp+80]
	mov	r1, r0
add	r1, 4
	mov	[rsp+80], r1
	mov	r1, [r0]
	mov	r2, 0
	jmp	.LBB95_158
.LBB95_156:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r0, [rsp+80]
	mov	r1, r0
add	r1, 4
	mov	[rsp+80], r1
	mov	r1, [r0]
	mov	r2, r1
	div	r2, 1073741824
	div	r2, 2
	jmp	.LBB95_158
.LBB95_157:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r0, [rsp+80]
	mov	r1, r0
add	r1, 4
	mov	[rsp+80], r1
	mov	r1, [r0]
	mov	r2, 0
.LBB95_158:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r0, rsp
	mov	r4, rsp
	mov	r5, rsp
	mov	r6, rsp
add	r0, 16
	mov	[r0], r3
add	r4, 12
	mov	[r4], x11
add	r5, 8
	mov	[r5], x7
add	r6, 4
	mov	[r6], 0
	mov	[rsp], 0
	mov	r0, rsp
add	r0, 68
	mov	r3, 0
	mov	r4, 8
	mov	r5, 0
	mov	r6, x2
	mov	r7, x1
	call	format_integer
	mov	t0, 32
	mov	t1, 35
	mov	t2, 46
	mov	t4, 43
	mov	t5, 45
	jmp	.LBB95_1
.LBB95_159:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r0, [rsp+80]
	mov	r1, r0
add	r1, 4
	mov	[rsp+80], r1
	mov	r1, [r0]
	inline execute store success score r0 vm_regs unless score x11 vm_regs matches ..1
add	x11, -1
	jnz	x1, .LBB95_172
	jmp	.LBB95_160
.LBB95_160:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r2, rsp
add	r2, 72
	mov	r3, [r2]
	mov	r2, rsp
add	r2, 76
	mov	r2, [r2]
	mul	r0, x11
	jz	r0, .LBB95_168
	jmp	.LBB95_161
.LBB95_161:                             //   in Loop: Header=BB95_1 Depth=1
	jz	r3, .LBB95_163
	jmp	.LBB95_162
.LBB95_162:                             // %.preheader113.preheader
                                        //   in Loop: Header=BB95_1 Depth=1
add	r0, 1
	mov	r4, r2
	jmp	.LBB95_164
.LBB95_163:                             //   in Loop: Header=BB95_1 Depth=1
	add	r2, r0
	jmp	.LBB95_171
.LBB95_164:                             // %.preheader113
                                        //   Parent Loop BB95_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
add	r2, 1
	jz	r3, .LBB95_167
	jmp	.LBB95_165
.LBB95_165:                             // %.preheader113
                                        //   in Loop: Header=BB95_164 Depth=2
	mov	r5, r3
add	r5, -2147483648
	mov	r6, r2
add	r6, -2147483648
	jge	r6, r5, .LBB95_167
	jmp	.LBB95_166
.LBB95_166:                             //   in Loop: Header=BB95_164 Depth=2
	add	r4, [rsp+68]
	mov	r2, [r4]
	div	r2, 256
	mul	r2, 256
add	r2, 32
	mov	[r4], r2
	mov	r3, rsp
add	r3, 76
	mov	r2, 1
	add	r2, [r3]
	mov	r3, rsp
add	r3, 72
	mov	r3, [r3]
.LBB95_167:                             //   in Loop: Header=BB95_164 Depth=2
	mov	r4, rsp
add	r4, 76
add	r0, -1
	mov	[r4], r2
	mov	r4, r2
	jg	r0, x8, .LBB95_164
	jmp	.LBB95_168
.LBB95_168:                             // %.loopexit114
                                        //   in Loop: Header=BB95_1 Depth=1
	jz	r3, .LBB95_171
	jmp	.LBB95_169
.LBB95_169:                             // %.loopexit114
                                        //   in Loop: Header=BB95_1 Depth=1
	mov	r0, r2
add	r0, 1
add	r3, -2147483648
add	r0, -2147483648
	jge	r0, r3, .LBB95_171
	jmp	.LBB95_170
.LBB95_170:                             //   in Loop: Header=BB95_1 Depth=1
	add	r2, [rsp+68]
	mov	r0, [r2]
	rem	r1, 256
	div	r0, 256
	mul	r0, 256
	add	r0, r1
	mov	[r2], r0
	mov	r0, rsp
add	r0, 76
	mov	r2, [r0]
.LBB95_171:                             //   in Loop: Header=BB95_1 Depth=1
add	r2, 1
	mov	r0, rsp
add	r0, 76
	mov	[r0], r2
	jmp	.LBB95_1
.LBB95_172:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r2, rsp
add	r2, 72
	mov	r4, [r2]
	mov	r2, rsp
add	r2, 76
	mov	r3, [r2]
	mov	r2, r3
add	r2, 1
	jz	r4, .LBB95_175
	jmp	.LBB95_173
.LBB95_173:                             //   in Loop: Header=BB95_1 Depth=1
add	r4, -2147483648
	mov	r5, r2
add	r5, -2147483648
	jge	r5, r4, .LBB95_175
	jmp	.LBB95_174
.LBB95_174:                             //   in Loop: Header=BB95_1 Depth=1
	add	r3, [rsp+68]
	mov	r2, [r3]
	rem	r1, 256
	div	r2, 256
	mul	r2, 256
	add	r2, r1
	mov	[r3], r2
	mov	r1, rsp
add	r1, 76
	mov	r3, [r1]
	mov	r2, r3
add	r2, 1
.LBB95_175:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r1, rsp
add	r1, 76
	mul	r0, x11
	mov	[r1], r2
	jz	r0, .LBB95_1
	jmp	.LBB95_176
.LBB95_176:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r1, rsp
add	r1, 72
	mov	r4, [r1]
	jz	r4, .LBB95_178
	jmp	.LBB95_177
.LBB95_177:                             // %.preheader115.preheader
                                        //   in Loop: Header=BB95_1 Depth=1
	mov	r1, r2
	jmp	.LBB95_180
.LBB95_178:                             //   in Loop: Header=BB95_1 Depth=1
add	r0, 1
	add	r3, r0
	mov	r0, rsp
add	r0, 76
	mov	[r0], r3
	jmp	.LBB95_1
.LBB95_179:                             //   in Loop: Header=BB95_180 Depth=2
	mov	r2, rsp
add	r2, 72
	mov	r4, [r2]
add	r0, -1
	mov	r2, r1
.LBB95_180:                             // %.preheader115
                                        //   Parent Loop BB95_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
add	r1, 1
	jz	r4, .LBB95_183
	jmp	.LBB95_181
.LBB95_181:                             // %.preheader115
                                        //   in Loop: Header=BB95_180 Depth=2
add	r4, -2147483648
	mov	r3, r1
add	r3, -2147483648
	jge	r3, r4, .LBB95_183
	jmp	.LBB95_182
.LBB95_182:                             //   in Loop: Header=BB95_180 Depth=2
	add	r2, [rsp+68]
	mov	r1, [r2]
	div	r1, 256
	mul	r1, 256
add	r1, 32
	mov	[r2], r1
	mov	r2, rsp
add	r2, 76
	mov	r1, 1
	add	r1, [r2]
.LBB95_183:                             //   in Loop: Header=BB95_180 Depth=2
	mov	r2, rsp
add	r2, 76
	mov	[r2], r1
	jg	r0, x8, .LBB95_179
	jmp	.LBB95_1
.LBB95_184:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r1, [rsp+80]
	mov	r2, r1
add	r2, 4
	mov	[rsp+80], r2
	mov	x4, [r1]
add	r1, 8
	mov	[rsp+80], r1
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
	jl	r6, r7, .LBB95_186
	jmp	.LBB95_185
.LBB95_185:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r1, r5
.LBB95_186:                             //   in Loop: Header=BB95_1 Depth=1
	mov	x5, [r2]
	mov	r2, -1
	jg	x5, r2, .LBB95_188
	jmp	.LBB95_187
.LBB95_187:                             //   in Loop: Header=BB95_1 Depth=1
add	x5, -2147483648
	mov	r2, 45
	mov	r5, 0
	mov	r7, -1
	jmp	.LBB95_191
.LBB95_188:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r2, 43
	mov	r5, 0
	mov	r7, -1
	jnz	r4, .LBB95_191
	jmp	.LBB95_189
.LBB95_189:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r7, 0
	mov	r5, 1
	mov	r2, 0
	jz	r0, .LBB95_191
	jmp	.LBB95_190
.LBB95_190:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r2, 32
	mov	r5, 0
	mov	r7, -1
.LBB95_191:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r0, 101
	mov	[rsp+60], r2
	mov	[rsp+64], r5
	je	r1, r0, .LBB95_233
	jmp	.LBB95_192
.LBB95_192:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r0, 103
	je	r1, r0, .LBB95_293
	jmp	.LBB95_193
.LBB95_193:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r0, 0
	mov	r2, mcasm_static_0961d829c75c9173f94a4eee25b45fd8
	mov	r4, 102
	jne	r1, r4, .LBB95_400
	jmp	.LBB95_194
.LBB95_194:                             //   in Loop: Header=BB95_1 Depth=1
	mov	[rsp+56], r7
	mov	x13, 6
	jl	r3, r0, .LBB95_196
	jmp	.LBB95_195
.LBB95_195:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r0, r3
add	r0, -9
add	r3, -2147483648
	inline execute store success score x13 vm_regs unless score r3 vm_regs matches -2147483639..
	mul	x13, r0
add	x13, 9
.LBB95_196:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r0, x4
	mov	r1, x5
	mov	r2, x4
	mov	r3, x5
	call	__unorddf2
	jz	rax, .LBB95_198
	jmp	.LBB95_197
.LBB95_197:                             //   in Loop: Header=BB95_1 Depth=1
	rem	x15, 256
add	x15, -2147483648
	inline execute store success score r0 vm_regs unless score x15 vm_regs matches -2147483557..
	mov	r1, [rsp+24]
	mul	r0, r1
	mov	r1, mcasm_static_c2740cbaedfbdf30c447207c9753d286
	add	r0, r1
	jmp	.LBB95_200
.LBB95_198:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r2, -1
	mov	r3, 2146435071
	mov	r0, x4
	mov	r1, x5
	call	__gtdf2
	jl	rax, x8, .LBB95_210
	jmp	.LBB95_199
.LBB95_199:                             //   in Loop: Header=BB95_1 Depth=1
	rem	x15, 256
add	x15, -2147483648
	inline execute store success score r0 vm_regs unless score x15 vm_regs matches -2147483557..
	mov	r1, [rsp+48]
	mul	r0, r1
	mov	r1, mcasm_static_7bdf16df9bdb1c554a0569b0524e9b41
	add	r0, r1
.LBB95_200:                             // %memcpy.exit
                                        //   in Loop: Header=BB95_1 Depth=1
	mov	r2, [r0]
	mov	r1, [rsp+84]
	mov	r3, r0
add	r3, 1
	rem	r2, 256
	div	r1, 256
	mul	r1, 256
	add	r1, r2
	mov	[rsp+84], r1
	mov	r1, [r3]
	mov	r3, rsp
add	r3, 85
	mov	r4, [r3]
	mov	r5, r0
add	r5, 2
	rem	r1, 256
	div	r4, 256
	mul	r4, 256
	add	r4, r1
	mov	[r3], r4
	mov	r1, [r5]
	mov	r3, rsp
add	r3, 86
	mov	r4, [r3]
add	r0, 3
	rem	r1, 256
	div	r4, 256
	mul	r4, 256
	add	r4, r1
	mov	[r3], r4
	mov	r0, [r0]
	mov	r1, rsp
add	r1, 87
	mov	r3, [r1]
	rem	r0, 256
	div	r3, 256
	mul	r3, 256
	add	r3, r0
	mov	[r1], r3
	mov	r1, rsp
add	r1, 84
	mov	x13, [rsp+40]
	mov	t0, 32
	mov	t1, 35
	mov	t2, 46
	mov	r6, -2139062144
	mov	t4, 43
	mov	t5, 45
	mov	r7, [rsp+56]
	jz	x9, .LBB95_205
	jmp	.LBB95_201
.LBB95_201:                             //   in Loop: Header=BB95_1 Depth=1
	rem	r2, 256
	mov	r0, rsp
add	r0, 84
	jz	r2, .LBB95_209
	jmp	.LBB95_202
.LBB95_202:                             // %.preheader1.i.preheader
                                        //   in Loop: Header=BB95_1 Depth=1
	mov	r0, rsp
add	r0, 84
	mov	r1, x14
	jmp	.LBB95_204
.LBB95_203:                             //   in Loop: Header=BB95_204 Depth=2
	mov	r2, [r1]
	rem	r2, 256
add	r1, 1
	jz	r2, .LBB95_209
	jmp	.LBB95_204
.LBB95_204:                             // %.preheader1.i
                                        //   Parent Loop BB95_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
add	r0, 1
	mov	r2, r0
	rem	r2, 4
	jnz	r2, .LBB95_203
	jmp	.LBB95_205
.LBB95_205:                             // %.loopexit.i.preheader
                                        //   in Loop: Header=BB95_1 Depth=1
	mov	r2, r1
add	r2, -4
add	r1, -1
.LBB95_206:                             // %.loopexit.i
                                        //   Parent Loop BB95_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
add	r2, 4
	mov	r0, [r2]
	mov	r3, 16843008
	sub	r3, r0
	mov	t4, r3
	mov	t5, r0
	call	__mcasm_and_255
	mov	r0, rax
	mov	r3, 16843008
	sub	r3, r0
	mov	r0, r1
	mov	r4, r3
	div	r4, 32768
	rem	r4, 2
	mul	r4, 32768
	mov	r5, r3
	div	r5, 128
	rem	r5, 2
	mul	r5, 128
	add	r5, r4
	mov	r4, r3
	div	r4, 8388608
	rem	r4, 2
	mul	r4, 8388608
	add	r4, r5
	div	r3, 1073741824
	div	r3, 2
	mul	r3, -2147483648
	add	r3, r4
add	r1, 4
	je	r3, r6, .LBB95_206
	jmp	.LBB95_207
.LBB95_207:                             // %.preheader.i.preheader
                                        //   in Loop: Header=BB95_1 Depth=1
	mov	r1, 0
	mov	t4, 43
	mov	t5, 45
.LBB95_208:                             // %.preheader.i
                                        //   Parent Loop BB95_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r3, r2
	add	r3, r1
	mov	r3, [r3]
	rem	r3, 256
add	r0, 1
add	r1, 1
	jnz	r3, .LBB95_208
	jmp	.LBB95_209
.LBB95_209:                             // %strlen.exit
                                        //   in Loop: Header=BB95_1 Depth=1
	mov	r1, rsp
add	r1, 84
	sub	r0, r1
	jmp	.LBB95_232
.LBB95_210:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r0, [rsp+44]
	mov	x12, x10
	mov	x15, x14
	mov	x10, x9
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
	mov	x14, 0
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
.LBB95_211:                             //   Parent Loop BB95_1 Depth=1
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
	mov	r1, rsp
add	r1, 340
	add	r1, x14
	mov	r2, [r1]
add	r0, 9
add	rax, 57
	rem	rax, 256
	div	r2, 256
	mul	r2, 256
	add	r2, rax
	mov	[r1], r2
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
add	x14, 1
	add	r0, x4
	jne	x9, x14, .LBB95_211
	jmp	.LBB95_212
.LBB95_212:                             //   in Loop: Header=BB95_1 Depth=1
	jz	x13, .LBB95_219
	jmp	.LBB95_213
.LBB95_213:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r0, rsp
add	r0, 340
	add	r0, x13
	mov	r0, [r0]
	rem	r0, 256
	mul	r0, 16777216
	div	r0, 16777216
	mov	x9, x10
	mov	x14, x15
	mov	x10, x12
	mov	r1, [rsp+44]
	mov	r1, 53
	mov	r4, 57
	mov	t4, mcasm_static_4fffc39905d4019b822770c7f556f4fa
	mov	t5, 45
	jl	r0, r1, .LBB95_220
	jmp	.LBB95_214
.LBB95_214:                             // %.preheader128.preheader
                                        //   in Loop: Header=BB95_1 Depth=1
	mov	r1, x13
.LBB95_215:                             // %.preheader128
                                        //   Parent Loop BB95_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r0, x10
	add	r0, r1
	mov	r2, [r0]
	rem	r2, 256
	jne	r2, r4, .LBB95_217
	jmp	.LBB95_216
.LBB95_216:                             //   in Loop: Header=BB95_215 Depth=2
	mov	r2, [r0]
add	r1, -1
	div	r2, 256
	mul	r2, 256
add	r2, 48
	mov	r3, r1
add	r3, 1
	mov	[r0], r2
	jg	r3, x8, .LBB95_215
	jmp	.LBB95_218
.LBB95_217:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r1, [r0]
add	r2, 1
	rem	r2, 256
	div	r1, 256
	mul	r1, 256
	add	r1, r2
	mov	[r0], r1
	jmp	.LBB95_220
.LBB95_218:                             //   in Loop: Header=BB95_1 Depth=1
add	x3, 1
	jmp	.LBB95_220
.LBB95_219:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r0, [rsp+340]
	rem	r0, 256
	mul	r0, 16777216
	div	r0, 16777216
	inline execute store success score r0 vm_regs unless score r0 vm_regs matches ..52
	add	x3, r0
	mov	x9, x10
	mov	x14, x15
	mov	x10, x12
	mov	r0, [rsp+44]
	mov	t4, mcasm_static_4fffc39905d4019b822770c7f556f4fa
	mov	t5, 45
.LBB95_220:                             //   in Loop: Header=BB95_1 Depth=1
	jz	x3, .LBB95_222
	jmp	.LBB95_221
.LBB95_221:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r2, 0
	mov	r3, 0
	mov	r0, 0
	mov	r1, r3
	jmp	.LBB95_223
.LBB95_222:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r0, [rsp+404]
	div	r0, 256
	mul	r0, 256
add	r0, 48
	mov	[rsp+404], r0
	mov	r0, 1
	jmp	.LBB95_224
.LBB95_223:                             //   Parent Loop BB95_1 Depth=1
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
	mov	r4, [r5]
	mov	r5, rsp
add	r5, 404
	add	r5, r2
	mov	r2, [r5]
	mul	r3, -858993459
	rem	r4, 256
add	r0, 1
	div	r2, 256
	mul	r2, 256
	add	r2, r4
add	x3, -2147483648
	inline execute store success score r4 vm_regs unless score x3 vm_regs matches ..-2147483639
	sub	r4, t0
	mul	t1, r4
	add	t1, t0
	mov	[r5], r2
	mov	r2, r0
	mov	x3, r3
	mov	r3, r1
	jnz	t1, .LBB95_223
	jmp	.LBB95_224
.LBB95_224:                             // %.loopexit127
                                        //   in Loop: Header=BB95_1 Depth=1
	mov	r1, 0
	mov	r2, [rsp+44]
.LBB95_225:                             //   Parent Loop BB95_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r3, r1
	mov	r4, r2
	add	r4, r0
	mov	r4, [r4]
	mov	r5, rsp
add	r5, 84
	add	r5, r3
	mov	r3, [r5]
	rem	r4, 256
add	r1, 1
	div	r3, 256
	mul	r3, 256
	add	r3, r4
	mov	[r5], r3
add	r2, -1
	jne	r0, r1, .LBB95_225
	jmp	.LBB95_226
.LBB95_226:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r2, x13
	add	r2, x2
	rem	x2, 2
	mov	r3, x13
	rem	r3, 2
	mul	r3, x2
	sub	r2, r3
	mov	x3, [rsp+52]
	mov	t0, 32
	mov	t1, 35
	mov	t2, 46
	mov	t4, 43
	mov	r7, [rsp+56]
	jz	r2, .LBB95_228
	jmp	.LBB95_227
.LBB95_227:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r2, rsp
add	r2, 84
	add	r2, r0
	mov	r0, [r2]
add	r1, 1
	div	r0, 256
	mul	r0, 256
add	r0, 46
	mov	[r2], r0
	mov	r0, r1
.LBB95_228:                             //   in Loop: Header=BB95_1 Depth=1
	jz	x13, .LBB95_231
	jmp	.LBB95_229
.LBB95_229:                             // %.preheader125.preheader
                                        //   in Loop: Header=BB95_1 Depth=1
	mov	r1, rsp
add	r1, 340
	mov	r2, r0
.LBB95_230:                             // %.preheader125
                                        //   Parent Loop BB95_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r3, [r1]
	mov	r4, rsp
add	r4, 84
	add	r4, r2
	mov	r2, [r4]
	rem	r3, 256
add	r0, 1
	div	r2, 256
	mul	r2, 256
	add	r2, r3
	mov	[r4], r2
add	x13, -1
add	r1, 1
	mov	r2, r0
	jnz	x13, .LBB95_230
	jmp	.LBB95_231
.LBB95_231:                             // %.loopexit126
                                        //   in Loop: Header=BB95_1 Depth=1
	mov	r1, rsp
add	r1, 84
	add	r1, r0
	mov	r2, [r1]
	div	r2, 256
	mul	r2, 256
	mov	[r1], r2
	mov	x13, [rsp+40]
.LBB95_232:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r2, rsp
add	r2, 84
	jmp	.LBB95_400
.LBB95_233:                             //   in Loop: Header=BB95_1 Depth=1
	mov	[rsp+56], r7
	mov	x10, 6
	mov	r0, 0
	jl	r3, r0, .LBB95_235
	jmp	.LBB95_234
.LBB95_234:                             //   in Loop: Header=BB95_1 Depth=1
	mov	x10, r3
.LBB95_235:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r0, x4
	mov	r1, x5
	mov	r2, x4
	mov	r3, x5
	call	__unorddf2
	jz	rax, .LBB95_237
	jmp	.LBB95_236
.LBB95_236:                             //   in Loop: Header=BB95_1 Depth=1
	rem	x15, 256
add	x15, -2147483648
	inline execute store success score r0 vm_regs unless score x15 vm_regs matches -2147483557..
	mov	r1, [rsp+24]
	mul	r0, r1
	mov	r1, mcasm_static_c2740cbaedfbdf30c447207c9753d286
	add	r0, r1
	jmp	.LBB95_239
.LBB95_237:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r2, -1
	mov	r3, 2146435071
	mov	r0, x4
	mov	r1, x5
	call	__gtdf2
	jl	rax, x8, .LBB95_249
	jmp	.LBB95_238
.LBB95_238:                             //   in Loop: Header=BB95_1 Depth=1
	rem	x15, 256
add	x15, -2147483648
	inline execute store success score r0 vm_regs unless score x15 vm_regs matches -2147483557..
	mov	r1, [rsp+48]
	mul	r0, r1
	mov	r1, mcasm_static_7bdf16df9bdb1c554a0569b0524e9b41
	add	r0, r1
.LBB95_239:                             // %memcpy.exit57
                                        //   in Loop: Header=BB95_1 Depth=1
	mov	r2, [r0]
	mov	r1, [rsp+84]
	mov	r3, r0
add	r3, 1
	rem	r2, 256
	div	r1, 256
	mul	r1, 256
	add	r1, r2
	mov	[rsp+84], r1
	mov	r1, [r3]
	mov	r3, rsp
add	r3, 85
	mov	r4, [r3]
	mov	r5, r0
add	r5, 2
	rem	r1, 256
	div	r4, 256
	mul	r4, 256
	add	r4, r1
	mov	[r3], r4
	mov	r1, [r5]
	mov	r3, rsp
add	r3, 86
	mov	r4, [r3]
add	r0, 3
	rem	r1, 256
	div	r4, 256
	mul	r4, 256
	add	r4, r1
	mov	[r3], r4
	mov	r0, [r0]
	mov	r1, rsp
add	r1, 87
	mov	r3, [r1]
	rem	r0, 256
	div	r3, 256
	mul	r3, 256
	add	r3, r0
	mov	[r1], r3
	mov	r1, rsp
add	r1, 84
	mov	x10, [rsp+36]
	mov	t0, 32
	mov	t1, 35
	mov	t2, 46
	mov	r6, -2139062144
	mov	t5, 45
	mov	r7, [rsp+56]
	jz	x9, .LBB95_244
	jmp	.LBB95_240
.LBB95_240:                             //   in Loop: Header=BB95_1 Depth=1
	rem	r2, 256
	mov	r0, rsp
add	r0, 84
	jz	r2, .LBB95_248
	jmp	.LBB95_241
.LBB95_241:                             // %.preheader1.i58.preheader
                                        //   in Loop: Header=BB95_1 Depth=1
	mov	r0, rsp
add	r0, 84
	mov	r1, x14
	jmp	.LBB95_243
.LBB95_242:                             //   in Loop: Header=BB95_243 Depth=2
	mov	r2, [r1]
	rem	r2, 256
add	r1, 1
	jz	r2, .LBB95_248
	jmp	.LBB95_243
.LBB95_243:                             // %.preheader1.i58
                                        //   Parent Loop BB95_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
add	r0, 1
	mov	r2, r0
	rem	r2, 4
	jnz	r2, .LBB95_242
	jmp	.LBB95_244
.LBB95_244:                             // %.loopexit.i59.preheader
                                        //   in Loop: Header=BB95_1 Depth=1
	mov	r2, r1
add	r2, -4
add	r1, -1
.LBB95_245:                             // %.loopexit.i59
                                        //   Parent Loop BB95_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
add	r2, 4
	mov	r0, [r2]
	mov	r3, 16843008
	sub	r3, r0
	mov	t4, r3
	mov	t5, r0
	call	__mcasm_and_255
	mov	r0, rax
	mov	r3, 16843008
	sub	r3, r0
	mov	r0, r1
	mov	r4, r3
	div	r4, 32768
	rem	r4, 2
	mul	r4, 32768
	mov	r5, r3
	div	r5, 128
	rem	r5, 2
	mul	r5, 128
	add	r5, r4
	mov	r4, r3
	div	r4, 8388608
	rem	r4, 2
	mul	r4, 8388608
	add	r4, r5
	div	r3, 1073741824
	div	r3, 2
	mul	r3, -2147483648
	add	r3, r4
add	r1, 4
	je	r3, r6, .LBB95_245
	jmp	.LBB95_246
.LBB95_246:                             // %.preheader.i60.preheader
                                        //   in Loop: Header=BB95_1 Depth=1
	mov	r1, 0
	mov	t5, 45
.LBB95_247:                             // %.preheader.i60
                                        //   Parent Loop BB95_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r3, r2
	add	r3, r1
	mov	r3, [r3]
	rem	r3, 256
add	r0, 1
add	r1, 1
	jnz	r3, .LBB95_247
	jmp	.LBB95_248
.LBB95_248:                             // %strlen.exit61
                                        //   in Loop: Header=BB95_1 Depth=1
	mov	r1, rsp
add	r1, 84
	sub	r0, r1
	jmp	.LBB95_292
.LBB95_249:                             //   in Loop: Header=BB95_1 Depth=1
	mov	[rsp+28], x14
	mov	r2, 0
	mov	r3, 0
	mov	r0, x4
	mov	r1, x5
	call	__eqdf2
	jz	rax, .LBB95_252
	jmp	.LBB95_250
.LBB95_250:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r2, 0
	mov	r3, 1076101120
	mov	x14, 0
	mov	r0, x4
	mov	r1, x5
	call	__gedf2
	mov	x3, 0
	jl	rax, x14, .LBB95_253
	jmp	.LBB95_251
.LBB95_251:                             // %.preheader137.preheader
                                        //   in Loop: Header=BB95_1 Depth=1
	jmp	.LBB95_255
.LBB95_252:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r0, rsp
add	r0, 405
	mov	r1, [r0]
	div	r1, 256
	mul	r1, 256
	mov	[r0], r1
	mov	x14, 0
	mov	r1, 48
	mov	t2, 46
	jmp	.LBB95_271
.LBB95_253:                             // %.loopexit138
                                        //   in Loop: Header=BB95_1 Depth=1
	mov	[rsp+20], x9
	mov	r2, 0
	mov	r3, 1072693248
	mov	r0, x4
	mov	r1, x5
	call	__ltdf2
	mov	r0, -1
	jg	rax, r0, .LBB95_256
	jmp	.LBB95_254
.LBB95_254:                             // %.preheader135.preheader
                                        //   in Loop: Header=BB95_1 Depth=1
	jmp	.LBB95_257
.LBB95_255:                             // %.preheader137
                                        //   Parent Loop BB95_1 Depth=1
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
add	x14, 1
	mov	r0, x4
	mov	r1, x5
	call	__ltdf2
	jl	rax, x3, .LBB95_253
	jmp	.LBB95_255
.LBB95_256:                             // %.loopexit136
                                        //   in Loop: Header=BB95_1 Depth=1
	mov	x12, x10
add	x12, 1
	mov	x13, x10
add	x13, 2
	mov	x9, 0
	jmp	.LBB95_258
.LBB95_257:                             // %.preheader135
                                        //   Parent Loop BB95_1 Depth=1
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
add	x14, -1
	mov	r0, x4
	mov	r1, x5
	call	__ltdf2
	jl	rax, x3, .LBB95_257
	jmp	.LBB95_256
.LBB95_258:                             //   Parent Loop BB95_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r0, x4
	mov	r1, x5
	call	__fixdfsi
	inline execute store success score r0 vm_regs unless score rax vm_regs matches ..0
	mul	r0, rax
	inline execute store success score r1 vm_regs unless score r0 vm_regs matches 9..
	mov	r2, rsp
add	r2, 404
	add	r2, x9
	mov	r3, [r2]
add	r0, -9
	mul	r0, r1
add	r0, 9
	div	r3, 256
	mul	r3, 256
	add	r3, r0
add	r3, 48
	mov	[r2], r3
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
add	x9, 1
	add	x4, x3
	jne	x13, x9, .LBB95_258
	jmp	.LBB95_259
.LBB95_259:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r0, rsp
add	r0, 404
	mov	r5, x12
	add	r0, r5
	mov	r0, [r0]
	rem	r0, 256
	mul	r0, 16777216
	div	r0, 16777216
	mov	x9, [rsp+20]
	mov	x13, [rsp+40]
	mov	x3, [rsp+52]
	mov	t2, 46
	mov	r1, 53
	mov	r4, 57
	jg	r0, r1, .LBB95_263
	jmp	.LBB95_260
.LBB95_260:                             //   in Loop: Header=BB95_1 Depth=1
	jne	r0, r1, .LBB95_270
	jmp	.LBB95_261
.LBB95_261:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r2, -400107883
	mov	r3, 1041313291
	mov	r0, x4
	mov	r1, x5
	call	__gtdf2
	mov	r5, x12
	mov	r4, 57
	mov	t2, 46
	mov	r0, 0
	jg	rax, r0, .LBB95_263
	jmp	.LBB95_262
.LBB95_262:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r0, rsp
add	r0, 404
	add	r0, x10
	mov	r0, [r0]
	rem	r0, 256
	rem	r0, 2
	jz	r0, .LBB95_270
	jmp	.LBB95_263
.LBB95_263:                             // %.preheader1036
                                        //   in Loop: Header=BB95_1 Depth=1
	mov	r0, x10
.LBB95_264:                             //   Parent Loop BB95_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r1, rsp
add	r1, 404
	add	r1, r0
	mov	r1, [r1]
	rem	r1, 256
	jne	r1, r4, .LBB95_267
	jmp	.LBB95_265
.LBB95_265:                             //   in Loop: Header=BB95_264 Depth=2
	mov	r1, rsp
add	r1, 404
	add	r1, r0
	mov	r2, [r1]
	div	r2, 256
	mul	r2, 256
add	r2, 48
	mov	r3, r0
add	r0, -1
add	r3, 1
	mov	[r1], r2
	jg	r3, x8, .LBB95_264
	jmp	.LBB95_266
.LBB95_266:                             // %.preheader134.preheader
                                        //   in Loop: Header=BB95_1 Depth=1
	mov	r1, x10
	mov	r0, r1
	jmp	.LBB95_268
.LBB95_267:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r2, rsp
add	r2, 404
	add	r2, r0
	mov	r0, [r2]
add	r1, 1
	rem	r1, 256
	div	r0, 256
	mul	r0, 256
	add	r0, r1
	mov	[r2], r0
	jmp	.LBB95_270
.LBB95_268:                             // %.preheader134
                                        //   Parent Loop BB95_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r2, rsp
add	r2, 404
	add	r2, r1
	mov	r3, [r2]
add	r2, 1
	mov	r4, [r2]
	rem	r3, 256
	div	r4, 256
	mul	r4, 256
	add	r4, r3
add	r0, -1
	mov	r3, r1
add	r3, 1
	mov	[r2], r4
	mov	r1, r0
	jg	r3, x8, .LBB95_268
	jmp	.LBB95_269
.LBB95_269:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r0, [rsp+404]
	div	r0, 256
	mul	r0, 256
add	r0, 49
	mov	[rsp+404], r0
add	x14, 1
.LBB95_270:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r0, rsp
add	r0, 404
	add	r0, r5
	mov	r1, [r0]
	div	r1, 256
	mul	r1, 256
	mov	[r0], r1
	mov	r1, [rsp+404]
	rem	r1, 256
.LBB95_271:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r0, [rsp+84]
	mov	r2, r1
	rem	r2, 256
	div	r0, 256
	mul	r0, 256
	add	r0, r2
	mov	[rsp+84], r0
	mov	r2, x10
	add	r2, x2
	rem	x2, 2
	mov	r0, x10
	rem	r0, 2
	mul	r0, x2
	sub	r2, r0
	mov	r0, 1
	mov	t3, 9
	mov	t4, -2147483623
	mov	t5, 45
	jz	r2, .LBB95_276
	jmp	.LBB95_272
.LBB95_272:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r0, rsp
add	r0, 85
	mov	r2, [r0]
	div	r2, 256
	mul	r2, 256
add	r2, 46
	mov	[r0], r2
	mov	r0, 2
	jz	x10, .LBB95_276
	jmp	.LBB95_273
.LBB95_273:                             // %.preheader132.preheader
                                        //   in Loop: Header=BB95_1 Depth=1
	mov	r0, 0
.LBB95_274:                             // %.preheader132
                                        //   Parent Loop BB95_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r2, x3
	add	r2, r0
	mov	r2, [r2]
	mov	r3, x13
	add	r3, r0
	mov	r4, [r3]
	rem	r2, 256
	div	r4, 256
	mul	r4, 256
	add	r4, r2
add	r0, 1
	mov	[r3], r4
	jne	x10, r0, .LBB95_274
	jmp	.LBB95_275
.LBB95_275:                             // %.loopexit133.loopexit
                                        //   in Loop: Header=BB95_1 Depth=1
add	r0, 2
.LBB95_276:                             // %.loopexit133
                                        //   in Loop: Header=BB95_1 Depth=1
	rem	x15, 256
	mov	r4, rsp
add	r4, 84
	add	r4, r0
	mov	r2, [r4]
add	x15, -2147483648
	inline execute store success score r3 vm_regs unless score x15 vm_regs matches -2147483557..
	mul	r3, 32
	div	r2, 256
	mul	r2, 256
	sub	r2, r3
add	r2, 101
	mov	[r4], r2
	mov	r2, x14
	mov	r3, -1
	jg	x14, r3, .LBB95_278
	jmp	.LBB95_277
.LBB95_277:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r2, 0
	sub	r2, x14
.LBB95_278:                             //   in Loop: Header=BB95_1 Depth=1
	inline execute store success score r3 vm_regs unless score x14 vm_regs matches 0..
	mov	r5, r4
add	r5, 1
	mov	r6, [r5]
	mul	r3, 2
add	r3, 43
	rem	r3, 256
	div	r6, 256
	mul	r6, 256
	add	r6, r3
	mov	[r5], r6
	mov	r3, r0
add	r3, 2
	mov	x10, [rsp+36]
	mov	r5, 100
	jl	r2, r5, .LBB95_284
	jmp	.LBB95_279
.LBB95_279:                             // %.preheader131.preheader
                                        //   in Loop: Header=BB95_1 Depth=1
	mov	x14, [rsp+28]
	mov	r5, x14
	add	r5, r0
.LBB95_280:                             // %.preheader131
                                        //   Parent Loop BB95_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r6, r2
	div	r2, 2
	mov	r4, r2
	div	r4, 1073741824
	mul	r4, -2147483648
	sub	r2, r4
	div	r2, 10
	mov	r4, r2
	mul	r4, 2
	mul	r2, 20
	mov	r7, r6
	sub	r7, r2
add	r7, -2147483648
	inline execute store success score r2 vm_regs if score r7 vm_regs matches -2147483638..
	add	r2, r4
	mov	r7, r2
	mul	r7, 246
	add	r7, r6
	mov	r4, r7
	div	r4, 16
	rem	r4, 4
	mul	r4, 16
	mov	t0, rsp
add	t0, 84
	add	t0, r0
add	t0, 2
	mov	t1, [t0]
	sub	r7, r4
	mov	r4, r5
add	r7, 48
	rem	r7, 256
	div	t1, 256
	mul	t1, 256
	add	t1, r7
	mov	[t0], t1
add	r0, 1
add	r5, 1
	jg	r6, t3, .LBB95_280
	jmp	.LBB95_281
.LBB95_281:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r2, r0
add	r2, 1
add	r0, 2
	mov	t1, 35
	jge	r3, r2, .LBB95_286
	jmp	.LBB95_282
.LBB95_282:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r1, rsp
add	r1, 84
	add	r1, r3
	mov	r2, r1
	mov	r3, r4
.LBB95_283:                             //   Parent Loop BB95_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r5, r4
add	r5, 1
	mov	r6, [r1]
	mov	r7, [r5]
	mov	t0, r6
	rem	r7, 256
	div	r6, 256
	mul	r6, 256
	add	r6, r7
	mov	[r1], r6
	mov	r6, [r5]
	mov	r7, r4
	rem	t0, 256
add	r2, 1
	div	r6, 256
	mul	r6, 256
	add	r6, t0
add	r3, -1
add	r7, -2147483648
	mov	t0, r1
add	t0, -2147483647
	mov	[r5], r6
	mov	r4, r3
	mov	r1, r2
	jl	t0, r7, .LBB95_283
	jmp	.LBB95_285
.LBB95_284:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r5, r2
	mul	r5, 205
	div	r5, 2048
	rem	r5, 32
	mov	r6, r5
	div	r6, 16
	mov	r7, rsp
add	r7, 84
	add	r7, r3
	mov	r3, [r7]
	rem	r6, 4
	mul	r6, 16
	mov	t0, r5
	sub	t0, r6
	div	r3, 256
	mul	r3, 256
	add	r3, t0
add	r3, 48
	mov	[r7], r3
	mul	r5, -10
	add	r5, r2
add	r4, 3
	mov	r2, [r4]
add	r5, 48
add	r0, 4
	rem	r5, 256
	div	r2, 256
	mul	r2, 256
	add	r2, r5
	mov	[r4], r2
	mov	x14, [rsp+28]
	mov	t1, 35
	jmp	.LBB95_286
.LBB95_285:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r1, [rsp+84]
	rem	r1, 256
.LBB95_286:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r2, rsp
add	r2, 84
	add	r2, r0
	mov	r3, [r2]
	div	r3, 256
	mul	r3, 256
	mov	[r2], r3
	mov	t0, 32
	mov	r2, -2147483558
	mov	r7, [rsp+56]
	jg	x15, r2, .LBB95_292
	jmp	.LBB95_287
.LBB95_287:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r2, r1
	rem	r2, 256
	jz	r2, .LBB95_292
	jmp	.LBB95_288
.LBB95_288:                             // %.preheader129.preheader
                                        //   in Loop: Header=BB95_1 Depth=1
	mov	r2, x14
.LBB95_289:                             // %.preheader129
                                        //   Parent Loop BB95_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r3, r1
add	r3, -97
	rem	r3, 256
add	r3, -2147483648
	jg	r3, t4, .LBB95_291
	jmp	.LBB95_290
.LBB95_290:                             //   in Loop: Header=BB95_289 Depth=2
	mov	r3, r2
add	r3, -1
	mov	r4, [r3]
add	r1, -32
	rem	r1, 256
	div	r4, 256
	mul	r4, 256
	add	r4, r1
	mov	[r3], r4
.LBB95_291:                             //   in Loop: Header=BB95_289 Depth=2
	mov	r1, [r2]
	rem	r1, 256
add	r2, 1
	jnz	r1, .LBB95_289
	jmp	.LBB95_292
.LBB95_292:                             // %.loopexit130
                                        //   in Loop: Header=BB95_1 Depth=1
	mov	r2, rsp
add	r2, 84
	mov	t4, 43
	jmp	.LBB95_400
.LBB95_293:                             //   in Loop: Header=BB95_1 Depth=1
	mov	x12, r7
	mov	x3, 6
	mov	r0, 0
	jl	r3, r0, .LBB95_295
	jmp	.LBB95_294
.LBB95_294:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r0, r3
add	r0, -1
add	r3, -2147483648
	inline execute store success score x3 vm_regs unless score r3 vm_regs matches ..-2147483647
	mul	x3, r0
add	x3, 1
.LBB95_295:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r0, x4
	mov	r1, x5
	mov	r2, x4
	mov	r3, x5
	call	__unorddf2
	jz	rax, .LBB95_297
	jmp	.LBB95_296
.LBB95_296:                             //   in Loop: Header=BB95_1 Depth=1
	rem	x15, 256
add	x15, -2147483648
	inline execute store success score r0 vm_regs unless score x15 vm_regs matches -2147483557..
	mov	r1, [rsp+24]
	mul	r0, r1
	mov	r1, mcasm_static_c2740cbaedfbdf30c447207c9753d286
	add	r0, r1
	mov	t2, 46
	jmp	.LBB95_299
.LBB95_297:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r2, -1
	mov	r3, 2146435071
	mov	r0, x4
	mov	r1, x5
	call	__gtdf2
	jl	rax, x8, .LBB95_309
	jmp	.LBB95_298
.LBB95_298:                             //   in Loop: Header=BB95_1 Depth=1
	rem	x15, 256
add	x15, -2147483648
	inline execute store success score r0 vm_regs unless score x15 vm_regs matches -2147483557..
	mov	r1, [rsp+48]
	mul	r0, r1
	mov	r1, mcasm_static_7bdf16df9bdb1c554a0569b0524e9b41
	add	r0, r1
	mov	t2, 46
.LBB95_299:                             // %memcpy.exit63
                                        //   in Loop: Header=BB95_1 Depth=1
	mov	r2, [r0]
	mov	r1, [rsp+84]
	mov	r3, r0
add	r3, 1
	rem	r2, 256
	div	r1, 256
	mul	r1, 256
	add	r1, r2
	mov	[rsp+84], r1
	mov	r1, [r3]
	mov	r3, rsp
add	r3, 85
	mov	r4, [r3]
	mov	r5, r0
add	r5, 2
	rem	r1, 256
	div	r4, 256
	mul	r4, 256
	add	r4, r1
	mov	[r3], r4
	mov	r1, [r5]
	mov	r3, rsp
add	r3, 86
	mov	r4, [r3]
add	r0, 3
	rem	r1, 256
	div	r4, 256
	mul	r4, 256
	add	r4, r1
	mov	[r3], r4
	mov	r0, [r0]
	mov	r1, rsp
add	r1, 87
	mov	r3, [r1]
	rem	r0, 256
	div	r3, 256
	mul	r3, 256
	add	r3, r0
	mov	[r1], r3
	mov	r1, rsp
add	r1, 84
	mov	x3, [rsp+52]
	mov	t0, 32
	mov	t1, 35
	mov	r6, -2139062144
	mov	t4, 43
	mov	t5, 45
	mov	r7, x12
	jz	x9, .LBB95_304
	jmp	.LBB95_300
.LBB95_300:                             //   in Loop: Header=BB95_1 Depth=1
	rem	r2, 256
	mov	r0, rsp
add	r0, 84
	jz	r2, .LBB95_308
	jmp	.LBB95_301
.LBB95_301:                             // %.preheader1.i64.preheader
                                        //   in Loop: Header=BB95_1 Depth=1
	mov	r0, rsp
add	r0, 84
	mov	r1, x14
	jmp	.LBB95_303
.LBB95_302:                             //   in Loop: Header=BB95_303 Depth=2
	mov	r2, [r1]
	rem	r2, 256
add	r1, 1
	jz	r2, .LBB95_308
	jmp	.LBB95_303
.LBB95_303:                             // %.preheader1.i64
                                        //   Parent Loop BB95_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
add	r0, 1
	mov	r2, r0
	rem	r2, 4
	jnz	r2, .LBB95_302
	jmp	.LBB95_304
.LBB95_304:                             // %.loopexit.i65.preheader
                                        //   in Loop: Header=BB95_1 Depth=1
	mov	r2, r1
add	r2, -4
add	r1, -1
.LBB95_305:                             // %.loopexit.i65
                                        //   Parent Loop BB95_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
add	r2, 4
	mov	r0, [r2]
	mov	r3, 16843008
	sub	r3, r0
	mov	t4, r3
	mov	t5, r0
	call	__mcasm_and_255
	mov	r0, rax
	mov	r3, 16843008
	sub	r3, r0
	mov	r0, r1
	mov	r4, r3
	div	r4, 32768
	rem	r4, 2
	mul	r4, 32768
	mov	r5, r3
	div	r5, 128
	rem	r5, 2
	mul	r5, 128
	add	r5, r4
	mov	r4, r3
	div	r4, 8388608
	rem	r4, 2
	mul	r4, 8388608
	add	r4, r5
	div	r3, 1073741824
	div	r3, 2
	mul	r3, -2147483648
	add	r3, r4
add	r1, 4
	je	r3, r6, .LBB95_305
	jmp	.LBB95_306
.LBB95_306:                             // %.preheader.i66.preheader
                                        //   in Loop: Header=BB95_1 Depth=1
	mov	r1, 0
	mov	t4, 43
	mov	t5, 45
.LBB95_307:                             // %.preheader.i66
                                        //   Parent Loop BB95_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r3, r2
	add	r3, r1
	mov	r3, [r3]
	rem	r3, 256
add	r0, 1
add	r1, 1
	jnz	r3, .LBB95_307
	jmp	.LBB95_308
.LBB95_308:                             // %strlen.exit67
                                        //   in Loop: Header=BB95_1 Depth=1
	mov	r2, rsp
add	r2, 84
	sub	r0, r2
	jmp	.LBB95_400
.LBB95_309:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r3, rsp
add	r3, 84
	mov	r0, x4
	mov	r1, x5
	mov	r2, x3
	call	gcvt_fast
	mov	x3, [rsp+52]
	mov	t0, 32
	mov	t1, 35
	mov	t2, 46
	mov	x4, -2147483645
	mov	r5, 101
	mov	x5, -2139062144
	mov	t4, 43
	mov	t5, 45
	mov	r7, x12
	jz	x2, .LBB95_384
	jmp	.LBB95_310
.LBB95_310:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r0, rsp
add	r0, 84
	mov	r3, 69
	jz	x9, .LBB95_312
	jmp	.LBB95_311
.LBB95_311:                             // %.preheader152.preheader
                                        //   in Loop: Header=BB95_1 Depth=1
	mov	r0, rsp
add	r0, 84
	mov	r1, [rsp+32]
	jmp	.LBB95_314
.LBB95_312:                             // %.loopexit9.i
                                        //   in Loop: Header=BB95_1 Depth=1
	mov	r1, [r0]
	mov	r2, 16843008
	sub	r2, r1
	mov	t4, r2
	mov	t5, r1
	call	__mcasm_and_255
	mov	r2, rax
	mov	r3, 16843008
	sub	r3, r2
	mov	r2, r3
	div	r2, 32768
	rem	r2, 2
	mul	r2, 32768
	mov	r4, r3
	div	r4, 128
	rem	r4, 2
	mul	r4, 128
	add	r4, r2
	mov	r2, r3
	div	r2, 8388608
	rem	r2, 2
	mul	r2, 8388608
	add	r2, r4
	div	r3, 1073741824
	div	r3, 2
	mul	r3, -2147483648
	add	r3, r2
	jne	r3, x5, .LBB95_319
	jmp	.LBB95_313
.LBB95_313:                             // %.preheader5.i.preheader
                                        //   in Loop: Header=BB95_1 Depth=1
	jmp	.LBB95_317
.LBB95_314:                             // %.preheader152
                                        //   Parent Loop BB95_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r2, [r0]
	rem	r2, 256
	jz	r2, .LBB95_322
	jmp	.LBB95_315
.LBB95_315:                             // %.preheader152
                                        //   in Loop: Header=BB95_314 Depth=2
	je	r2, r5, .LBB95_347
	jmp	.LBB95_316
.LBB95_316:                             //   in Loop: Header=BB95_314 Depth=2
add	r1, -1
add	r0, 1
	jz	r1, .LBB95_312
	jmp	.LBB95_314
.LBB95_317:                             // %.preheader5.i
                                        //   Parent Loop BB95_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r2, 1701143909
	mov	t4, r1
	mov	t5, r2
	call	__mcasm_and_255
	mov	r2, rax
	add	r2, r2
	sub	r2, r1
add	r2, -1684300901
	mov	t4, r2
	mov	t5, r1
	call	__mcasm_and_255
	mov	r3, rax
	add	r2, r1
	sub	r2, r3
	mov	r1, r2
	div	r1, 32768
	rem	r1, 2
	mul	r1, 32768
	mov	r3, r2
	div	r3, 128
	rem	r3, 2
	mul	r3, 128
	add	r3, r1
	mov	r1, r2
	div	r1, 8388608
	rem	r1, 2
	mul	r1, 8388608
	add	r1, r3
	div	r2, 1073741824
	div	r2, 2
	mul	r2, -2147483648
	add	r2, r1
	jne	r2, x5, .LBB95_319
	jmp	.LBB95_318
.LBB95_318:                             //   in Loop: Header=BB95_317 Depth=2
add	r0, 4
	mov	r1, [r0]
	mov	r2, 16843008
	sub	r2, r1
	mov	t4, r2
	mov	t5, r1
	call	__mcasm_and_255
	mov	r2, rax
	mov	r3, 16843008
	sub	r3, r2
	mov	r2, r3
	div	r2, 32768
	rem	r2, 2
	mul	r2, 32768
	mov	r4, r3
	div	r4, 128
	rem	r4, 2
	mul	r4, 128
	add	r4, r2
	mov	r2, r3
	div	r2, 8388608
	rem	r2, 2
	mul	r2, 8388608
	add	r2, r4
	div	r3, 1073741824
	div	r3, 2
	mul	r3, -2147483648
	add	r3, r2
	je	r3, x5, .LBB95_317
	jmp	.LBB95_319
.LBB95_319:                             // %.loopexit6.i.preheader
                                        //   in Loop: Header=BB95_1 Depth=1
add	r0, -1
	mov	r3, 69
	mov	t4, 43
	mov	t5, 45
.LBB95_320:                             // %.loopexit6.i
                                        //   Parent Loop BB95_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
add	r0, 1
	mov	r1, [r0]
	rem	r1, 256
	je	r1, r5, .LBB95_346
	jmp	.LBB95_321
.LBB95_321:                             // %.loopexit6.i
                                        //   in Loop: Header=BB95_320 Depth=2
	jnz	r1, .LBB95_320
	jmp	.LBB95_322
.LBB95_322:                             // %.loopexit150
                                        //   in Loop: Header=BB95_1 Depth=1
	mov	r0, rsp
add	r0, 84
	jz	x9, .LBB95_324
	jmp	.LBB95_323
.LBB95_323:                             // %.preheader146.preheader
                                        //   in Loop: Header=BB95_1 Depth=1
	mov	r0, rsp
add	r0, 84
	mov	r1, [rsp+32]
	jmp	.LBB95_326
.LBB95_324:                             // %.loopexit9.i69
                                        //   in Loop: Header=BB95_1 Depth=1
	mov	r1, [r0]
	mov	r2, 16843008
	sub	r2, r1
	mov	t4, r2
	mov	t5, r1
	call	__mcasm_and_255
	mov	r2, rax
	mov	r3, 16843008
	sub	r3, r2
	mov	r2, r3
	div	r2, 32768
	rem	r2, 2
	mul	r2, 32768
	mov	r4, r3
	div	r4, 128
	rem	r4, 2
	mul	r4, 128
	add	r4, r2
	mov	r2, r3
	div	r2, 8388608
	rem	r2, 2
	mul	r2, 8388608
	add	r2, r4
	div	r3, 1073741824
	div	r3, 2
	mul	r3, -2147483648
	add	r3, r2
	jne	r3, x5, .LBB95_331
	jmp	.LBB95_325
.LBB95_325:                             // %.preheader5.i72.preheader
                                        //   in Loop: Header=BB95_1 Depth=1
	jmp	.LBB95_329
.LBB95_326:                             // %.preheader146
                                        //   Parent Loop BB95_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r2, [r0]
	rem	r2, 256
	jz	r2, .LBB95_334
	jmp	.LBB95_327
.LBB95_327:                             // %.preheader146
                                        //   in Loop: Header=BB95_326 Depth=2
	je	r2, r3, .LBB95_345
	jmp	.LBB95_328
.LBB95_328:                             //   in Loop: Header=BB95_326 Depth=2
add	r1, -1
add	r0, 1
	jz	r1, .LBB95_324
	jmp	.LBB95_326
.LBB95_329:                             // %.preheader5.i72
                                        //   Parent Loop BB95_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r2, 1162167621
	mov	t4, r1
	mov	t5, r2
	call	__mcasm_and_255
	mov	r2, rax
	add	r2, r2
	sub	r2, r1
add	r2, -1145324613
	mov	t4, r2
	mov	t5, r1
	call	__mcasm_and_255
	mov	r3, rax
	add	r2, r1
	sub	r2, r3
	mov	r1, r2
	div	r1, 32768
	rem	r1, 2
	mul	r1, 32768
	mov	r3, r2
	div	r3, 128
	rem	r3, 2
	mul	r3, 128
	add	r3, r1
	mov	r1, r2
	div	r1, 8388608
	rem	r1, 2
	mul	r1, 8388608
	add	r1, r3
	div	r2, 1073741824
	div	r2, 2
	mul	r2, -2147483648
	add	r2, r1
	jne	r2, x5, .LBB95_331
	jmp	.LBB95_330
.LBB95_330:                             //   in Loop: Header=BB95_329 Depth=2
add	r0, 4
	mov	r1, [r0]
	mov	r2, 16843008
	sub	r2, r1
	mov	t4, r2
	mov	t5, r1
	call	__mcasm_and_255
	mov	r2, rax
	mov	r3, 16843008
	sub	r3, r2
	mov	r2, r3
	div	r2, 32768
	rem	r2, 2
	mul	r2, 32768
	mov	r4, r3
	div	r4, 128
	rem	r4, 2
	mul	r4, 128
	add	r4, r2
	mov	r2, r3
	div	r2, 8388608
	rem	r2, 2
	mul	r2, 8388608
	add	r2, r4
	div	r3, 1073741824
	div	r3, 2
	mul	r3, -2147483648
	add	r3, r2
	je	r3, x5, .LBB95_329
	jmp	.LBB95_331
.LBB95_331:                             // %.loopexit6.i70.preheader
                                        //   in Loop: Header=BB95_1 Depth=1
add	r0, -1
	mov	r2, 69
	mov	t4, 43
	mov	t5, 45
.LBB95_332:                             // %.loopexit6.i70
                                        //   Parent Loop BB95_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
add	r0, 1
	mov	r1, [r0]
	rem	r1, 256
	je	r1, r2, .LBB95_344
	jmp	.LBB95_333
.LBB95_333:                             // %.loopexit6.i70
                                        //   in Loop: Header=BB95_332 Depth=2
	jnz	r1, .LBB95_332
	jmp	.LBB95_334
.LBB95_334:                             // %.loopexit144
                                        //   in Loop: Header=BB95_1 Depth=1
	mov	r1, rsp
add	r1, 84
	jz	x9, .LBB95_339
	jmp	.LBB95_335
.LBB95_335:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r0, rsp
add	r0, 84
	mov	r1, [rsp+84]
	rem	r1, 256
	jz	r1, .LBB95_343
	jmp	.LBB95_336
.LBB95_336:                             // %.preheader1.i74.preheader
                                        //   in Loop: Header=BB95_1 Depth=1
	mov	r0, rsp
add	r0, 84
	mov	r1, x14
	jmp	.LBB95_338
.LBB95_337:                             //   in Loop: Header=BB95_338 Depth=2
	mov	r2, [r1]
	rem	r2, 256
add	r1, 1
	jz	r2, .LBB95_343
	jmp	.LBB95_338
.LBB95_338:                             // %.preheader1.i74
                                        //   Parent Loop BB95_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
add	r0, 1
	mov	r2, r0
	rem	r2, 4
	jnz	r2, .LBB95_337
	jmp	.LBB95_339
.LBB95_339:                             // %.loopexit.i75.preheader
                                        //   in Loop: Header=BB95_1 Depth=1
	mov	r2, r1
add	r2, -4
add	r1, -1
.LBB95_340:                             // %.loopexit.i75
                                        //   Parent Loop BB95_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
add	r2, 4
	mov	r0, [r2]
	mov	r3, 16843008
	sub	r3, r0
	mov	t4, r3
	mov	t5, r0
	call	__mcasm_and_255
	mov	r0, rax
	mov	r3, 16843008
	sub	r3, r0
	mov	r0, r1
	mov	r4, r3
	div	r4, 32768
	rem	r4, 2
	mul	r4, 32768
	mov	r5, r3
	div	r5, 128
	rem	r5, 2
	mul	r5, 128
	add	r5, r4
	mov	r4, r3
	div	r4, 8388608
	rem	r4, 2
	mul	r4, 8388608
	add	r4, r5
	div	r3, 1073741824
	div	r3, 2
	mul	r3, -2147483648
	add	r3, r4
add	r1, 4
	je	r3, x5, .LBB95_340
	jmp	.LBB95_341
.LBB95_341:                             // %.preheader.i76.preheader
                                        //   in Loop: Header=BB95_1 Depth=1
	mov	r1, 0
	mov	t4, 43
	mov	t5, 45
.LBB95_342:                             // %.preheader.i76
                                        //   Parent Loop BB95_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r3, r2
	add	r3, r1
	mov	r3, [r3]
	rem	r3, 256
add	r0, 1
add	r1, 1
	jnz	r3, .LBB95_342
	jmp	.LBB95_343
.LBB95_343:                             // %strlen.exit77
                                        //   in Loop: Header=BB95_1 Depth=1
	jmp	.LBB95_348
.LBB95_344:                             // %strchr.exit.loopexit
                                        //   in Loop: Header=BB95_1 Depth=1
	jmp	.LBB95_348
.LBB95_345:                             // %strchr.exit.loopexit13
                                        //   in Loop: Header=BB95_1 Depth=1
	jmp	.LBB95_348
.LBB95_346:                             // %strchr.exit.loopexit14
                                        //   in Loop: Header=BB95_1 Depth=1
	jmp	.LBB95_348
.LBB95_347:                             // %strchr.exit.loopexit16
                                        //   in Loop: Header=BB95_1 Depth=1
.LBB95_348:                             // %strchr.exit
                                        //   in Loop: Header=BB95_1 Depth=1
	mov	r1, rsp
add	r1, 84
	jz	x9, .LBB95_350
	jmp	.LBB95_349
.LBB95_349:                             // %.preheader143.preheader
                                        //   in Loop: Header=BB95_1 Depth=1
	mov	r1, rsp
add	r1, 84
	mov	r2, [rsp+32]
	jmp	.LBB95_352
.LBB95_350:                             // %.loopexit9.i78
                                        //   in Loop: Header=BB95_1 Depth=1
	mov	r2, [r1]
	mov	r3, 16843008
	sub	r3, r2
	mov	t4, r3
	mov	t5, r2
	call	__mcasm_and_255
	mov	r3, rax
	mov	r4, 16843008
	sub	r4, r3
	mov	r3, r4
	div	r3, 32768
	rem	r3, 2
	mul	r3, 32768
	mov	r5, r4
	div	r5, 128
	rem	r5, 2
	mul	r5, 128
	add	r5, r3
	mov	r3, r4
	div	r3, 8388608
	rem	r3, 2
	mul	r3, 8388608
	add	r3, r5
	div	r4, 1073741824
	div	r4, 2
	mul	r4, -2147483648
	add	r4, r3
	jne	r4, x5, .LBB95_357
	jmp	.LBB95_351
.LBB95_351:                             // %.preheader5.i81.preheader
                                        //   in Loop: Header=BB95_1 Depth=1
	jmp	.LBB95_355
.LBB95_352:                             // %.preheader143
                                        //   Parent Loop BB95_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r3, [r1]
	rem	r3, 256
	jz	r3, .LBB95_364
	jmp	.LBB95_353
.LBB95_353:                             // %.preheader143
                                        //   in Loop: Header=BB95_352 Depth=2
	je	r3, t2, .LBB95_361
	jmp	.LBB95_354
.LBB95_354:                             //   in Loop: Header=BB95_352 Depth=2
add	r2, -1
add	r1, 1
	jz	r2, .LBB95_350
	jmp	.LBB95_352
.LBB95_355:                             // %.preheader5.i81
                                        //   Parent Loop BB95_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r3, 774778414
	mov	t4, r2
	mov	t5, r3
	call	__mcasm_and_255
	mov	r3, rax
	add	r3, r3
	sub	r3, r2
add	r3, -757935406
	mov	t4, r3
	mov	t5, r2
	call	__mcasm_and_255
	mov	r4, rax
	add	r3, r2
	sub	r3, r4
	mov	r2, r3
	div	r2, 32768
	rem	r2, 2
	mul	r2, 32768
	mov	r4, r3
	div	r4, 128
	rem	r4, 2
	mul	r4, 128
	add	r4, r2
	mov	r2, r3
	div	r2, 8388608
	rem	r2, 2
	mul	r2, 8388608
	add	r2, r4
	div	r3, 1073741824
	div	r3, 2
	mul	r3, -2147483648
	add	r3, r2
	jne	r3, x5, .LBB95_357
	jmp	.LBB95_356
.LBB95_356:                             //   in Loop: Header=BB95_355 Depth=2
add	r1, 4
	mov	r2, [r1]
	mov	r3, 16843008
	sub	r3, r2
	mov	t4, r3
	mov	t5, r2
	call	__mcasm_and_255
	mov	r3, rax
	mov	r4, 16843008
	sub	r4, r3
	mov	r3, r4
	div	r3, 32768
	rem	r3, 2
	mul	r3, 32768
	mov	r5, r4
	div	r5, 128
	rem	r5, 2
	mul	r5, 128
	add	r5, r3
	mov	r3, r4
	div	r3, 8388608
	rem	r3, 2
	mul	r3, 8388608
	add	r3, r5
	div	r4, 1073741824
	div	r4, 2
	mul	r4, -2147483648
	add	r4, r3
	je	r4, x5, .LBB95_355
	jmp	.LBB95_357
.LBB95_357:                             // %.loopexit6.i79.preheader
                                        //   in Loop: Header=BB95_1 Depth=1
add	r1, -1
.LBB95_358:                             // %.loopexit6.i79
                                        //   Parent Loop BB95_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
add	r1, 1
	mov	r2, [r1]
	rem	r2, 256
	je	r2, t2, .LBB95_360
	jmp	.LBB95_359
.LBB95_359:                             // %.loopexit6.i79
                                        //   in Loop: Header=BB95_358 Depth=2
	jnz	r2, .LBB95_358
	jmp	.LBB95_360
.LBB95_360:                             //   in Loop: Header=BB95_1 Depth=1
	rem	r2, 256
	inline execute store success score r2 vm_regs if score r2 vm_regs matches 46
	mul	r1, r2
	mov	t4, 43
	mov	t5, 45
	jmp	.LBB95_362
.LBB95_361:                             // %strchr.exit82.loopexit
                                        //   in Loop: Header=BB95_1 Depth=1
.LBB95_362:                             // %strchr.exit82
                                        //   in Loop: Header=BB95_1 Depth=1
	jz	r1, .LBB95_364
	jmp	.LBB95_363
.LBB95_363:                             // %strchr.exit82
                                        //   in Loop: Header=BB95_1 Depth=1
	mov	r2, r0
add	r2, -2147483648
add	r1, -2147483648
	jl	r1, r2, .LBB95_384
	jmp	.LBB95_364
.LBB95_364:                             // %strchr.exit82.thread
                                        //   in Loop: Header=BB95_1 Depth=1
	mov	r1, r0
	mov	r2, r0
	rem	r2, 4
add	r1, 1
	mov	r3, r0
	jz	r2, .LBB95_369
	jmp	.LBB95_365
.LBB95_365:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r3, [r0]
	rem	r3, 256
	mov	r2, r0
	jz	r3, .LBB95_373
	jmp	.LBB95_366
.LBB95_366:                             // %.preheader1.i83.preheader
                                        //   in Loop: Header=BB95_1 Depth=1
	mov	r2, r0
	mov	r3, r1
	jmp	.LBB95_368
.LBB95_367:                             //   in Loop: Header=BB95_368 Depth=2
	mov	r4, [r3]
	rem	r4, 256
add	r3, 1
	jz	r4, .LBB95_373
	jmp	.LBB95_368
.LBB95_368:                             // %.preheader1.i83
                                        //   Parent Loop BB95_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
add	r2, 1
	mov	r4, r2
	rem	r4, 4
	jnz	r4, .LBB95_367
	jmp	.LBB95_369
.LBB95_369:                             // %.loopexit.i84.preheader
                                        //   in Loop: Header=BB95_1 Depth=1
	mov	r4, r3
add	r4, -4
add	r3, -1
.LBB95_370:                             // %.loopexit.i84
                                        //   Parent Loop BB95_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
add	r4, 4
	mov	r2, [r4]
	mov	r5, 16843008
	sub	r5, r2
	mov	t4, r5
	mov	t5, r2
	call	__mcasm_and_255
	mov	r2, rax
	mov	r5, 16843008
	sub	r5, r2
	mov	r2, r3
	mov	r6, r5
	div	r6, 32768
	rem	r6, 2
	mul	r6, 32768
	mov	r7, r5
	div	r7, 128
	rem	r7, 2
	mul	r7, 128
	add	r7, r6
	mov	r6, r5
	div	r6, 8388608
	rem	r6, 2
	mul	r6, 8388608
	add	r6, r7
	div	r5, 1073741824
	div	r5, 2
	mul	r5, -2147483648
	add	r5, r6
add	r3, 4
	je	r5, x5, .LBB95_370
	jmp	.LBB95_371
.LBB95_371:                             // %.preheader.i85.preheader
                                        //   in Loop: Header=BB95_1 Depth=1
	mov	r3, 0
	mov	t4, 43
	mov	t5, 45
	mov	r7, x12
.LBB95_372:                             // %.preheader.i85
                                        //   Parent Loop BB95_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r5, r4
	add	r5, r3
	mov	r5, [r5]
	rem	r5, 256
add	r2, 1
add	r3, 1
	jnz	r5, .LBB95_372
	jmp	.LBB95_373
.LBB95_373:                             // %strlen.exit86
                                        //   in Loop: Header=BB95_1 Depth=1
	mov	r3, r2
	sub	r3, r0
add	r3, 1
	mov	r4, 2
	jl	r3, r4, .LBB95_381
	jmp	.LBB95_374
.LBB95_374:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r4, r2
add	r4, 1
	mov	r5, r3
add	r5, -2147483648
	add	r1, r3
	mov	r6, -2147483644
	jl	r5, r6, .LBB95_379
	jmp	.LBB95_375
.LBB95_375:                             //   in Loop: Header=BB95_1 Depth=1
	mov	t4, r4
	mov	t5, r1
	call	__mcasm_and_255
	mov	r5, rax
	mov	t5, 45
	mov	t4, 43
	mov	r6, r4
	add	r6, r1
	sub	r6, r5
	rem	r6, 4
	jnz	r6, .LBB95_379
	jmp	.LBB95_376
.LBB95_376:                             // %.preheader.i88.preheader
                                        //   in Loop: Header=BB95_1 Depth=1
	mov	r1, r0
	add	r1, r2
	mov	r4, 0
add	r2, 1
	sub	r4, r0
	mov	r3, r2
.LBB95_377:                             // %.preheader.i88
                                        //   Parent Loop BB95_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r2, r1
	add	r2, r4
	mov	r5, r2
add	r5, -3
	mov	r5, [r5]
add	r2, -2
	mov	[r2], r5
add	r3, -4
	mov	r2, r4
	add	r2, r3
add	r2, -2147483648
add	r1, -4
	jg	r2, x4, .LBB95_377
	jmp	.LBB95_378
.LBB95_378:                             // %.loopexit9.i89
                                        //   in Loop: Header=BB95_1 Depth=1
	sub	r1, r0
	sub	r3, r0
	mov	r4, r1
add	r4, 1
add	r1, 2
	jz	r3, .LBB95_383
	jmp	.LBB95_379
.LBB95_379:                             // %.loopexit9.i89.thread.preheader
                                        //   in Loop: Header=BB95_1 Depth=1
add	r4, -1
add	r1, -1
.LBB95_380:                             // %.loopexit9.i89.thread
                                        //   Parent Loop BB95_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r2, [r4]
	mov	r5, [r1]
add	r3, -1
	rem	r2, 256
	div	r5, 256
	mul	r5, 256
	add	r5, r2
	mov	[r1], r5
add	r4, -1
add	r1, -1
	jz	r3, .LBB95_383
	jmp	.LBB95_380
.LBB95_381:                             // %.loopexit11.i
                                        //   in Loop: Header=BB95_1 Depth=1
	jz	r3, .LBB95_383
	jmp	.LBB95_382
.LBB95_382:                             // %memmove.exit.loopexit359
                                        //   in Loop: Header=BB95_1 Depth=1
	mov	r1, [r0]
	mov	r2, r0
add	r2, 1
	mov	r3, [r2]
	rem	r1, 256
	div	r3, 256
	mul	r3, 256
	add	r3, r1
	mov	[r2], r3
.LBB95_383:                             // %memmove.exit
                                        //   in Loop: Header=BB95_1 Depth=1
	mov	r1, [r0]
	div	r1, 256
	mul	r1, 256
add	r1, 46
	mov	[r0], r1
.LBB95_384:                             //   in Loop: Header=BB95_1 Depth=1
	rem	x15, 256
add	x15, -2147483648
	mov	r0, -2147483558
	mov	r4, -2147483623
	jg	x15, r0, .LBB95_390
	jmp	.LBB95_385
.LBB95_385:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r0, [rsp+84]
	rem	r0, 256
	mov	r1, r0
	rem	r1, 256
	jz	r1, .LBB95_390
	jmp	.LBB95_386
.LBB95_386:                             // %.preheader139.preheader
                                        //   in Loop: Header=BB95_1 Depth=1
	mov	r1, x14
.LBB95_387:                             // %.preheader139
                                        //   Parent Loop BB95_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r2, r0
add	r2, -97
	rem	r2, 256
add	r2, -2147483648
	jg	r2, r4, .LBB95_389
	jmp	.LBB95_388
.LBB95_388:                             //   in Loop: Header=BB95_387 Depth=2
	mov	r2, r1
add	r2, -1
	mov	r3, [r2]
add	r0, -32
	rem	r0, 256
	div	r3, 256
	mul	r3, 256
	add	r3, r0
	mov	[r2], r3
.LBB95_389:                             //   in Loop: Header=BB95_387 Depth=2
	mov	r0, [r1]
	rem	r0, 256
add	r1, 1
	jnz	r0, .LBB95_387
	jmp	.LBB95_390
.LBB95_390:                             // %.loopexit140
                                        //   in Loop: Header=BB95_1 Depth=1
	mov	r1, rsp
add	r1, 84
	jz	x9, .LBB95_395
	jmp	.LBB95_391
.LBB95_391:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r0, rsp
add	r0, 84
	mov	r1, [rsp+84]
	rem	r1, 256
	jz	r1, .LBB95_399
	jmp	.LBB95_392
.LBB95_392:                             // %.preheader1.i90.preheader
                                        //   in Loop: Header=BB95_1 Depth=1
	mov	r0, rsp
add	r0, 84
	mov	r1, x14
	jmp	.LBB95_394
.LBB95_393:                             //   in Loop: Header=BB95_394 Depth=2
	mov	r2, [r1]
	rem	r2, 256
add	r1, 1
	jz	r2, .LBB95_399
	jmp	.LBB95_394
.LBB95_394:                             // %.preheader1.i90
                                        //   Parent Loop BB95_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
add	r0, 1
	mov	r2, r0
	rem	r2, 4
	jnz	r2, .LBB95_393
	jmp	.LBB95_395
.LBB95_395:                             // %.loopexit.i91.preheader
                                        //   in Loop: Header=BB95_1 Depth=1
	mov	r2, r1
add	r2, -4
add	r1, -1
.LBB95_396:                             // %.loopexit.i91
                                        //   Parent Loop BB95_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
add	r2, 4
	mov	r0, [r2]
	mov	r3, 16843008
	sub	r3, r0
	mov	t4, r3
	mov	t5, r0
	call	__mcasm_and_255
	mov	r0, rax
	mov	r3, 16843008
	sub	r3, r0
	mov	r0, r1
	mov	r4, r3
	div	r4, 32768
	rem	r4, 2
	mul	r4, 32768
	mov	r5, r3
	div	r5, 128
	rem	r5, 2
	mul	r5, 128
	add	r5, r4
	mov	r4, r3
	div	r4, 8388608
	rem	r4, 2
	mul	r4, 8388608
	add	r4, r5
	div	r3, 1073741824
	div	r3, 2
	mul	r3, -2147483648
	add	r3, r4
add	r1, 4
	je	r3, x5, .LBB95_396
	jmp	.LBB95_397
.LBB95_397:                             // %.preheader.i92.preheader
                                        //   in Loop: Header=BB95_1 Depth=1
	mov	r1, 0
	mov	t4, 43
	mov	t5, 45
.LBB95_398:                             // %.preheader.i92
                                        //   Parent Loop BB95_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r3, r2
	add	r3, r1
	mov	r3, [r3]
	rem	r3, 256
add	r0, 1
add	r1, 1
	jnz	r3, .LBB95_398
	jmp	.LBB95_399
.LBB95_399:                             // %strlen.exit93
                                        //   in Loop: Header=BB95_1 Depth=1
	mov	r2, rsp
add	r2, 84
	sub	r0, r2
.LBB95_400:                             //   in Loop: Header=BB95_1 Depth=1
	sub	x11, r0
	add	x11, r7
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
	mov	x4, 37
	mov	x5, 42
	jnz	r3, .LBB95_410
	jmp	.LBB95_401
.LBB95_401:                             //   in Loop: Header=BB95_1 Depth=1
	jl	x11, x8, .LBB95_410
	jmp	.LBB95_402
.LBB95_402:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r3, rsp
add	r3, 72
	mov	r6, [r3]
	mov	r3, rsp
add	r3, 76
	mov	r4, [r3]
	jz	r6, .LBB95_404
	jmp	.LBB95_403
.LBB95_403:                             // %.preheader123.preheader
                                        //   in Loop: Header=BB95_1 Depth=1
	mov	r3, r1
	mov	r5, r4
	jmp	.LBB95_406
.LBB95_404:                             //   in Loop: Header=BB95_1 Depth=1
	add	r4, r1
	mov	r3, rsp
add	r3, 76
	mov	[r3], r4
	jmp	.LBB95_410
.LBB95_405:                             //   in Loop: Header=BB95_406 Depth=2
	mov	r4, rsp
add	r4, 72
	mov	r6, [r4]
add	r3, -1
	mov	r4, r5
.LBB95_406:                             // %.preheader123
                                        //   Parent Loop BB95_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
add	r5, 1
	jz	r6, .LBB95_409
	jmp	.LBB95_407
.LBB95_407:                             // %.preheader123
                                        //   in Loop: Header=BB95_406 Depth=2
add	r6, -2147483648
	mov	r7, r5
add	r7, -2147483648
	jge	r7, r6, .LBB95_409
	jmp	.LBB95_408
.LBB95_408:                             //   in Loop: Header=BB95_406 Depth=2
	add	r4, [rsp+68]
	mov	r5, [r4]
	div	r5, 256
	mul	r5, 256
add	r5, 32
	mov	[r4], r5
	mov	r4, rsp
add	r4, 76
	mov	r5, 1
	add	r5, [r4]
.LBB95_409:                             //   in Loop: Header=BB95_406 Depth=2
	mov	r4, rsp
add	r4, 76
	mov	[r4], r5
	jg	r3, x8, .LBB95_405
	jmp	.LBB95_410
.LBB95_410:                             // %.loopexit124
                                        //   in Loop: Header=BB95_1 Depth=1
	mov	r3, [rsp+64]
	jnz	r3, .LBB95_415
	jmp	.LBB95_411
.LBB95_411:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r3, rsp
add	r3, 72
	mov	r5, [r3]
	mov	r3, rsp
add	r3, 76
	mov	r3, [r3]
	mov	r4, r3
add	r4, 1
	jz	r5, .LBB95_414
	jmp	.LBB95_412
.LBB95_412:                             //   in Loop: Header=BB95_1 Depth=1
add	r5, -2147483648
	mov	r6, r4
add	r6, -2147483648
	jge	r6, r5, .LBB95_414
	jmp	.LBB95_413
.LBB95_413:                             //   in Loop: Header=BB95_1 Depth=1
	add	r3, [rsp+68]
	mov	r4, [r3]
	div	r4, 256
	mul	r4, 256
	mov	r5, [rsp+60]
	add	r4, r5
	mov	[r3], r4
	mov	r3, rsp
add	r3, 76
	mov	r4, 1
	add	r4, [r3]
.LBB95_414:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r3, rsp
add	r3, 76
	mov	[r3], r4
.LBB95_415:                             //   in Loop: Header=BB95_1 Depth=1
	inline execute store success score r3 vm_regs unless score x1 vm_regs matches 0
	mov	r4, -1
	sub	r4, x7
	rem	r4, 2
	rem	r3, 2
	mov	r5, r4
	mul	r5, r3
	add	r3, r4
	sub	r3, r5
	jnz	r3, .LBB95_425
	jmp	.LBB95_416
.LBB95_416:                             //   in Loop: Header=BB95_1 Depth=1
	jl	x11, x8, .LBB95_425
	jmp	.LBB95_417
.LBB95_417:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r3, rsp
add	r3, 72
	mov	r6, [r3]
	mov	r3, rsp
add	r3, 76
	mov	r4, [r3]
	jz	r6, .LBB95_419
	jmp	.LBB95_418
.LBB95_418:                             // %.preheader121.preheader
                                        //   in Loop: Header=BB95_1 Depth=1
	mov	r3, r1
	mov	r5, r4
	jmp	.LBB95_421
.LBB95_419:                             //   in Loop: Header=BB95_1 Depth=1
	add	r4, r1
	mov	r3, rsp
add	r3, 76
	mov	[r3], r4
	jmp	.LBB95_425
.LBB95_420:                             //   in Loop: Header=BB95_421 Depth=2
	mov	r4, rsp
add	r4, 72
	mov	r6, [r4]
add	r3, -1
	mov	r4, r5
.LBB95_421:                             // %.preheader121
                                        //   Parent Loop BB95_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
add	r5, 1
	jz	r6, .LBB95_424
	jmp	.LBB95_422
.LBB95_422:                             // %.preheader121
                                        //   in Loop: Header=BB95_421 Depth=2
add	r6, -2147483648
	mov	r7, r5
add	r7, -2147483648
	jge	r7, r6, .LBB95_424
	jmp	.LBB95_423
.LBB95_423:                             //   in Loop: Header=BB95_421 Depth=2
	add	r4, [rsp+68]
	mov	r5, [r4]
	div	r5, 256
	mul	r5, 256
add	r5, 48
	mov	[r4], r5
	mov	r4, rsp
add	r4, 76
	mov	r5, 1
	add	r5, [r4]
.LBB95_424:                             //   in Loop: Header=BB95_421 Depth=2
	mov	r4, rsp
add	r4, 76
	mov	[r4], r5
	jg	r3, x8, .LBB95_420
	jmp	.LBB95_425
.LBB95_425:                             // %.loopexit122
                                        //   in Loop: Header=BB95_1 Depth=1
	jz	r0, .LBB95_434
	jmp	.LBB95_426
.LBB95_426:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r3, rsp
add	r3, 72
	mov	r5, [r3]
	mov	r3, rsp
add	r3, 76
	mov	r3, [r3]
	jz	r5, .LBB95_428
	jmp	.LBB95_427
.LBB95_427:                             // %.preheader119.preheader
                                        //   in Loop: Header=BB95_1 Depth=1
add	r0, -1
	mov	r4, r3
	jmp	.LBB95_430
.LBB95_428:                             //   in Loop: Header=BB95_1 Depth=1
	add	r3, r0
	mov	r0, rsp
add	r0, 76
	mov	[r0], r3
	jmp	.LBB95_434
.LBB95_429:                             //   in Loop: Header=BB95_430 Depth=2
	mov	r3, rsp
add	r3, 72
	mov	r5, [r3]
add	r2, 1
add	r0, -1
	mov	r3, r4
.LBB95_430:                             // %.preheader119
                                        //   Parent Loop BB95_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
add	r4, 1
	jz	r5, .LBB95_433
	jmp	.LBB95_431
.LBB95_431:                             // %.preheader119
                                        //   in Loop: Header=BB95_430 Depth=2
add	r5, -2147483648
	mov	r6, r4
add	r6, -2147483648
	jge	r6, r5, .LBB95_433
	jmp	.LBB95_432
.LBB95_432:                             //   in Loop: Header=BB95_430 Depth=2
	add	r3, [rsp+68]
	mov	r4, [r2]
	mov	r5, [r3]
	rem	r4, 256
	div	r5, 256
	mul	r5, 256
	add	r5, r4
	mov	[r3], r5
	mov	r3, rsp
add	r3, 76
	mov	r4, 1
	add	r4, [r3]
.LBB95_433:                             //   in Loop: Header=BB95_430 Depth=2
	mov	r3, rsp
add	r3, 76
	mov	[r3], r4
	jnz	r0, .LBB95_429
	jmp	.LBB95_434
.LBB95_434:                             // %.loopexit120
                                        //   in Loop: Header=BB95_1 Depth=1
	jz	x1, .LBB95_444
	jmp	.LBB95_435
.LBB95_435:                             // %.loopexit120
                                        //   in Loop: Header=BB95_1 Depth=1
	jl	x11, x8, .LBB95_444
	jmp	.LBB95_436
.LBB95_436:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r0, rsp
add	r0, 72
	mov	r3, [r0]
	mov	r0, rsp
add	r0, 76
	mov	r0, [r0]
	jz	r3, .LBB95_438
	jmp	.LBB95_437
.LBB95_437:                             // %.preheader117.preheader
                                        //   in Loop: Header=BB95_1 Depth=1
	mov	r2, r0
	jmp	.LBB95_440
.LBB95_438:                             //   in Loop: Header=BB95_1 Depth=1
	add	r0, r1
	mov	r1, rsp
add	r1, 76
	mov	[r1], r0
	jmp	.LBB95_444
.LBB95_439:                             //   in Loop: Header=BB95_440 Depth=2
	mov	r0, rsp
add	r0, 72
	mov	r3, [r0]
add	r1, -1
	mov	r0, r2
.LBB95_440:                             // %.preheader117
                                        //   Parent Loop BB95_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
add	r2, 1
	jz	r3, .LBB95_443
	jmp	.LBB95_441
.LBB95_441:                             // %.preheader117
                                        //   in Loop: Header=BB95_440 Depth=2
add	r3, -2147483648
	mov	r4, r2
add	r4, -2147483648
	jge	r4, r3, .LBB95_443
	jmp	.LBB95_442
.LBB95_442:                             //   in Loop: Header=BB95_440 Depth=2
	add	r0, [rsp+68]
	mov	r2, [r0]
	div	r2, 256
	mul	r2, 256
add	r2, 32
	mov	[r0], r2
	mov	r0, rsp
add	r0, 76
	mov	r2, 1
	add	r2, [r0]
.LBB95_443:                             //   in Loop: Header=BB95_440 Depth=2
	mov	r0, rsp
add	r0, 76
	mov	[r0], r2
	jg	r1, x8, .LBB95_439
	jmp	.LBB95_444
.LBB95_444:                             // %.loopexit118
                                        //   in Loop: Header=BB95_1 Depth=1
	jmp	.LBB95_1
.LBB95_445:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r0, [rsp+80]
	mov	r1, r0
add	r1, 4
	mov	[rsp+80], r1
	mov	r1, [r0]
	inline execute store success score r2 vm_regs if score r1 vm_regs matches 0
	mov	r0, mcasm_static_28babadaec4a536d2213510cbdb9eed2
	sub	r0, r1
	mul	r0, r2
	add	r0, r1
	mov	r1, r0
	rem	r1, 4
	mov	r2, r0
	jz	r1, .LBB95_450
	jmp	.LBB95_446
.LBB95_446:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r2, [r0]
	rem	r2, 256
	mov	r1, r0
	jz	r2, .LBB95_454
	jmp	.LBB95_447
.LBB95_447:                             // %.preheader1.i94.preheader
                                        //   in Loop: Header=BB95_1 Depth=1
	mov	r2, r0
add	r2, 1
	mov	r1, r0
	jmp	.LBB95_449
.LBB95_448:                             //   in Loop: Header=BB95_449 Depth=2
	mov	r4, [r2]
	rem	r4, 256
add	r2, 1
	jz	r4, .LBB95_454
	jmp	.LBB95_449
.LBB95_449:                             // %.preheader1.i94
                                        //   Parent Loop BB95_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
add	r1, 1
	mov	r4, r1
	rem	r4, 4
	jnz	r4, .LBB95_448
	jmp	.LBB95_450
.LBB95_450:                             // %.loopexit.i95.preheader
                                        //   in Loop: Header=BB95_1 Depth=1
	mov	r4, r2
add	r4, -4
add	r2, -1
	mov	x2, -2139062144
.LBB95_451:                             // %.loopexit.i95
                                        //   Parent Loop BB95_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
add	r4, 4
	mov	r1, [r4]
	mov	r5, 16843008
	sub	r5, r1
	mov	t4, r5
	mov	t5, r1
	call	__mcasm_and_255
	mov	r1, rax
	mov	r5, 16843008
	sub	r5, r1
	mov	r1, r2
	mov	r6, r5
	div	r6, 32768
	rem	r6, 2
	mul	r6, 32768
	mov	r7, r5
	div	r7, 128
	rem	r7, 2
	mul	r7, 128
	add	r7, r6
	mov	r6, r5
	div	r6, 8388608
	rem	r6, 2
	mul	r6, 8388608
	add	r6, r7
	div	r5, 1073741824
	div	r5, 2
	mul	r5, -2147483648
	add	r5, r6
add	r2, 4
	je	r5, x2, .LBB95_451
	jmp	.LBB95_452
.LBB95_452:                             // %.preheader.i96.preheader
                                        //   in Loop: Header=BB95_1 Depth=1
	mov	r2, 0
	mov	t4, 43
	mov	t5, 45
.LBB95_453:                             // %.preheader.i96
                                        //   Parent Loop BB95_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r5, r4
	add	r5, r2
	mov	r5, [r5]
	rem	r5, 256
add	r1, 1
add	r2, 1
	jnz	r5, .LBB95_453
	jmp	.LBB95_454
.LBB95_454:                             // %strlen.exit97
                                        //   in Loop: Header=BB95_1 Depth=1
	sub	r1, r0
	mov	r2, 0
	jl	r3, r2, .LBB95_456
	jmp	.LBB95_455
.LBB95_455:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r2, r3
	sub	r2, r1
	mov	r4, r1
add	r4, -2147483648
add	r3, -2147483648
	inline execute store success score r3 vm_regs if score r3 vm_regs < r4 vm_regs
	mul	r3, r2
	add	r1, r3
.LBB95_456:                             //   in Loop: Header=BB95_1 Depth=1
	jnz	x1, .LBB95_466
	jmp	.LBB95_457
.LBB95_457:                             //   in Loop: Header=BB95_1 Depth=1
	jle	x11, r1, .LBB95_466
	jmp	.LBB95_458
.LBB95_458:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r2, rsp
add	r2, 72
	mov	r5, [r2]
	mov	r2, rsp
add	r2, 76
	mov	r3, [r2]
	mov	r2, x11
	sub	r2, r1
	jz	r5, .LBB95_460
	jmp	.LBB95_459
.LBB95_459:                             // %.preheader159.preheader
                                        //   in Loop: Header=BB95_1 Depth=1
	mov	r4, r3
	jmp	.LBB95_462
.LBB95_460:                             //   in Loop: Header=BB95_1 Depth=1
	add	r3, r2
	mov	r2, rsp
add	r2, 76
	mov	[r2], r3
	jmp	.LBB95_466
.LBB95_461:                             //   in Loop: Header=BB95_462 Depth=2
	mov	r3, rsp
add	r3, 72
	mov	r5, [r3]
add	r2, -1
	mov	r3, r4
.LBB95_462:                             // %.preheader159
                                        //   Parent Loop BB95_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
add	r4, 1
	jz	r5, .LBB95_465
	jmp	.LBB95_463
.LBB95_463:                             // %.preheader159
                                        //   in Loop: Header=BB95_462 Depth=2
add	r5, -2147483648
	mov	r6, r4
add	r6, -2147483648
	jge	r6, r5, .LBB95_465
	jmp	.LBB95_464
.LBB95_464:                             //   in Loop: Header=BB95_462 Depth=2
	add	r3, [rsp+68]
	mov	r4, [r3]
	div	r4, 256
	mul	r4, 256
add	r4, 32
	mov	[r3], r4
	mov	r3, rsp
add	r3, 76
	mov	r4, 1
	add	r4, [r3]
.LBB95_465:                             //   in Loop: Header=BB95_462 Depth=2
	mov	r3, rsp
add	r3, 76
	mov	[r3], r4
	jg	r2, x8, .LBB95_461
	jmp	.LBB95_466
.LBB95_466:                             // %.loopexit160
                                        //   in Loop: Header=BB95_1 Depth=1
	jz	r1, .LBB95_475
	jmp	.LBB95_467
.LBB95_467:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r2, rsp
add	r2, 72
	mov	r5, [r2]
	mov	r2, rsp
add	r2, 76
	mov	r3, [r2]
	jz	r5, .LBB95_469
	jmp	.LBB95_468
.LBB95_468:                             // %.preheader157.preheader
                                        //   in Loop: Header=BB95_1 Depth=1
	mov	r2, r1
add	r2, -1
	mov	r4, r3
	jmp	.LBB95_471
.LBB95_469:                             //   in Loop: Header=BB95_1 Depth=1
	add	r3, r1
	mov	r0, rsp
add	r0, 76
	mov	[r0], r3
	jmp	.LBB95_475
.LBB95_470:                             //   in Loop: Header=BB95_471 Depth=2
	mov	r3, rsp
add	r3, 72
	mov	r5, [r3]
add	r0, 1
add	r2, -1
	mov	r3, r4
.LBB95_471:                             // %.preheader157
                                        //   Parent Loop BB95_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
add	r4, 1
	jz	r5, .LBB95_474
	jmp	.LBB95_472
.LBB95_472:                             // %.preheader157
                                        //   in Loop: Header=BB95_471 Depth=2
add	r5, -2147483648
	mov	r6, r4
add	r6, -2147483648
	jge	r6, r5, .LBB95_474
	jmp	.LBB95_473
.LBB95_473:                             //   in Loop: Header=BB95_471 Depth=2
	add	r3, [rsp+68]
	mov	r4, [r0]
	mov	r5, [r3]
	rem	r4, 256
	div	r5, 256
	mul	r5, 256
	add	r5, r4
	mov	[r3], r5
	mov	r3, rsp
add	r3, 76
	mov	r4, 1
	add	r4, [r3]
.LBB95_474:                             //   in Loop: Header=BB95_471 Depth=2
	mov	r3, rsp
add	r3, 76
	mov	[r3], r4
	jnz	r2, .LBB95_470
	jmp	.LBB95_475
.LBB95_475:                             // %.loopexit158
                                        //   in Loop: Header=BB95_1 Depth=1
	jz	x1, .LBB95_1
	jmp	.LBB95_476
.LBB95_476:                             // %.loopexit158
                                        //   in Loop: Header=BB95_1 Depth=1
	jle	x11, r1, .LBB95_1
	jmp	.LBB95_477
.LBB95_477:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r0, rsp
add	r0, 72
	mov	r2, [r0]
	mov	r0, rsp
add	r0, 76
	mov	r0, [r0]
	sub	x11, r1
	jz	r2, .LBB95_479
	jmp	.LBB95_478
.LBB95_478:                             // %.preheader155.preheader
                                        //   in Loop: Header=BB95_1 Depth=1
	mov	r1, r0
	jmp	.LBB95_481
.LBB95_479:                             //   in Loop: Header=BB95_1 Depth=1
	add	r0, x11
	mov	r1, rsp
add	r1, 76
	mov	[r1], r0
	jmp	.LBB95_1
.LBB95_480:                             //   in Loop: Header=BB95_481 Depth=2
	mov	r0, rsp
add	r0, 72
	mov	r2, [r0]
add	x11, -1
	mov	r0, r1
.LBB95_481:                             // %.preheader155
                                        //   Parent Loop BB95_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
add	r1, 1
	jz	r2, .LBB95_484
	jmp	.LBB95_482
.LBB95_482:                             // %.preheader155
                                        //   in Loop: Header=BB95_481 Depth=2
add	r2, -2147483648
	mov	r3, r1
add	r3, -2147483648
	jge	r3, r2, .LBB95_484
	jmp	.LBB95_483
.LBB95_483:                             //   in Loop: Header=BB95_481 Depth=2
	add	r0, [rsp+68]
	mov	r1, [r0]
	div	r1, 256
	mul	r1, 256
add	r1, 32
	mov	[r0], r1
	mov	r0, rsp
add	r0, 76
	mov	r1, 1
	add	r1, [r0]
.LBB95_484:                             //   in Loop: Header=BB95_481 Depth=2
	mov	r0, rsp
add	r0, 76
	mov	[r0], r1
	jg	x11, x8, .LBB95_480
	jmp	.LBB95_1
.LBB95_485:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r0, [rsp+80]
	mov	r1, r0
add	r1, 4
	mov	[rsp+80], r1
	mov	r1, [r0]
	mov	r0, rsp
	mov	r2, rsp
	mov	r4, rsp
	mov	r5, rsp
add	r0, 16
	mov	[r0], r3
add	r2, 12
	mov	[r2], x11
add	r4, 8
	mov	[r4], x7
add	r5, 4
	mov	[r5], 0
	mov	[rsp], 0
	mov	r0, rsp
add	r0, 68
	mov	r2, 0
	mov	r3, 0
	mov	r4, 16
	mov	r5, 0
	mov	r6, 1
	mov	r7, x1
	call	format_integer
	mov	t5, 45
	mov	t4, 43
	mov	t2, 46
	mov	t1, 35
	mov	t0, 32
	jmp	.LBB95_1
.LBB95_486:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r0, rsp
add	r0, 76
	mov	r0, [r0]
	mov	r1, 3
	jg	r6, r1, .LBB95_490
	jmp	.LBB95_487
.LBB95_487:                             //   in Loop: Header=BB95_1 Depth=1
	je	r6, x8, .LBB95_493
	jmp	.LBB95_488
.LBB95_488:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r1, 2
	je	r6, r1, .LBB95_494
	jmp	.LBB95_489
.LBB95_489:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r1, 3
	je	r6, r1, .LBB95_495
	jmp	.LBB95_499
.LBB95_490:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r1, 4
	je	r6, r1, .LBB95_496
	jmp	.LBB95_491
.LBB95_491:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r1, 6
	je	r6, r1, .LBB95_497
	jmp	.LBB95_492
.LBB95_492:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r1, 7
	je	r6, r1, .LBB95_498
	jmp	.LBB95_499
.LBB95_493:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r1, [rsp+80]
	mov	r2, r1
add	r2, 4
	mov	[rsp+80], r2
	mov	r1, [r1]
	mov	r2, [r1]
	rem	r0, 256
	div	r2, 256
	mul	r2, 256
	add	r2, r0
	mov	[r1], r2
	jmp	.LBB95_1
.LBB95_494:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r1, [rsp+80]
	mov	r2, r1
add	r2, 4
	mov	[rsp+80], r2
	mov	r1, [r1]
	mov	r2, [r1]
	rem	r0, 65536
	div	r2, 65536
	mul	r2, 65536
	add	r2, r0
	mov	[r1], r2
	jmp	.LBB95_1
.LBB95_495:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r1, [rsp+80]
	mov	r2, r1
add	r2, 4
	mov	[rsp+80], r2
	mov	r1, [r1]
	mov	[r1], r0
	jmp	.LBB95_1
.LBB95_496:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r1, [rsp+80]
	mov	r2, r1
add	r2, 4
	mov	[rsp+80], r2
	mov	r1, [r1]
	mov	[r1], r0
add	r1, 4
	mov	[r1], 0
	jmp	.LBB95_1
.LBB95_497:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r1, [rsp+80]
	mov	r2, r1
add	r2, 4
	mov	[rsp+80], r2
	mov	r1, [r1]
	mov	[r1], r0
	jmp	.LBB95_1
.LBB95_498:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r1, [rsp+80]
	mov	r2, r1
add	r2, 4
	mov	[rsp+80], r2
	mov	r1, [r1]
	mov	[r1], r0
	jmp	.LBB95_1
.LBB95_499:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r1, [rsp+80]
	mov	r2, r1
add	r2, 4
	mov	[rsp+80], r2
	mov	r1, [r1]
	mov	[r1], r0
	jmp	.LBB95_1
.LBB95_500:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r0, rsp
add	r0, 72
	mov	r2, [r0]
	mov	r0, rsp
add	r0, 76
	mov	r0, [r0]
	jnz	x1, .LBB95_509
	jmp	.LBB95_501
.LBB95_501:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r3, 2
	jl	x11, r3, .LBB95_509
	jmp	.LBB95_502
.LBB95_502:                             //   in Loop: Header=BB95_1 Depth=1
	jz	r2, .LBB95_504
	jmp	.LBB95_503
.LBB95_503:                             // %.preheader111.preheader
                                        //   in Loop: Header=BB95_1 Depth=1
	mov	r3, x11
add	r3, 1
	rem	r1, 256
	mov	r4, r0
	jmp	.LBB95_505
.LBB95_504:                             //   in Loop: Header=BB95_1 Depth=1
	add	r0, x11
	mov	r1, rsp
add	r1, 76
	mov	[r1], r0
	jmp	.LBB95_1
.LBB95_505:                             // %.preheader111
                                        //   Parent Loop BB95_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
add	r0, 1
	jz	r2, .LBB95_508
	jmp	.LBB95_506
.LBB95_506:                             // %.preheader111
                                        //   in Loop: Header=BB95_505 Depth=2
	mov	r5, r2
add	r5, -2147483648
	mov	r6, r0
add	r6, -2147483648
	jge	r6, r5, .LBB95_508
	jmp	.LBB95_507
.LBB95_507:                             //   in Loop: Header=BB95_505 Depth=2
	add	r4, [rsp+68]
	mov	r0, [r4]
	div	r0, 256
	mul	r0, 256
	add	r0, r1
	mov	[r4], r0
	mov	r2, rsp
add	r2, 76
	mov	r0, 1
	add	r0, [r2]
	mov	r2, rsp
add	r2, 72
	mov	r2, [r2]
.LBB95_508:                             //   in Loop: Header=BB95_505 Depth=2
	mov	r4, rsp
add	r4, 76
add	r3, -1
	mov	[r4], r0
	mov	r4, r0
	mov	r5, 2
	jg	r3, r5, .LBB95_505
	jmp	.LBB95_509
.LBB95_509:                             // %.loopexit112
                                        //   in Loop: Header=BB95_1 Depth=1
	mov	r1, r0
add	r1, 1
	jz	r2, .LBB95_512
	jmp	.LBB95_510
.LBB95_510:                             // %.loopexit112
                                        //   in Loop: Header=BB95_1 Depth=1
add	r2, -2147483648
	mov	r3, r1
add	r3, -2147483648
	jge	r3, r2, .LBB95_512
	jmp	.LBB95_511
.LBB95_511:                             //   in Loop: Header=BB95_1 Depth=1
	add	r0, [rsp+68]
	mov	r1, [r0]
	div	r1, 256
	mul	r1, 256
add	r1, 37
	mov	[r0], r1
	mov	r0, rsp
add	r0, 76
	mov	r0, [r0]
	mov	r1, r0
add	r1, 1
.LBB95_512:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r2, rsp
add	r2, 76
	mov	[r2], r1
	jz	x1, .LBB95_1
	jmp	.LBB95_513
.LBB95_513:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r2, 2
	jl	x11, r2, .LBB95_1
	jmp	.LBB95_514
.LBB95_514:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r2, rsp
add	r2, 72
	mov	r2, [r2]
	jz	r2, .LBB95_516
	jmp	.LBB95_515
.LBB95_515:                             // %.preheader109.preheader
                                        //   in Loop: Header=BB95_1 Depth=1
	mov	r0, r1
	jmp	.LBB95_518
.LBB95_516:                             //   in Loop: Header=BB95_1 Depth=1
	add	r0, x11
	mov	r1, rsp
add	r1, 76
	mov	[r1], r0
	jmp	.LBB95_1
.LBB95_517:                             //   in Loop: Header=BB95_518 Depth=2
	mov	r1, rsp
add	r1, 72
	mov	r2, [r1]
add	x11, -1
	mov	r1, r0
.LBB95_518:                             // %.preheader109
                                        //   Parent Loop BB95_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
add	r0, 1
	jz	r2, .LBB95_521
	jmp	.LBB95_519
.LBB95_519:                             // %.preheader109
                                        //   in Loop: Header=BB95_518 Depth=2
add	r2, -2147483648
	mov	r3, r0
add	r3, -2147483648
	jge	r3, r2, .LBB95_521
	jmp	.LBB95_520
.LBB95_520:                             //   in Loop: Header=BB95_518 Depth=2
	add	r1, [rsp+68]
	mov	r0, [r1]
	div	r0, 256
	mul	r0, 256
add	r0, 32
	mov	[r1], r0
	mov	r1, rsp
add	r1, 76
	mov	r0, 1
	add	r0, [r1]
.LBB95_521:                             //   in Loop: Header=BB95_518 Depth=2
	mov	r1, rsp
add	r1, 76
	mov	[r1], r0
	mov	r1, 2
	jg	x11, r1, .LBB95_517
	jmp	.LBB95_1
.LBB95_522:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r0, rsp
add	r0, 72
	mov	r2, [r0]
	mov	r0, rsp
add	r0, 76
	mov	r1, [r0]
	mov	r0, r1
add	r0, 1
	jz	r2, .LBB95_528
	jmp	.LBB95_523
.LBB95_523:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r3, r2
add	r3, -2147483648
	mov	r4, r0
add	r4, -2147483648
	jge	r4, r3, .LBB95_525
	jmp	.LBB95_524
.LBB95_524:                             //   in Loop: Header=BB95_1 Depth=1
	add	r1, [rsp+68]
	mov	r0, [r1]
	div	r0, 256
	mul	r0, 256
add	r0, 37
	mov	[r1], r0
	mov	r0, rsp
add	r0, 72
	mov	r2, [r0]
	mov	r0, rsp
add	r0, 76
	mov	r1, [r0]
	mov	r0, r1
add	r0, 1
.LBB95_525:                             //   in Loop: Header=BB95_1 Depth=1
	mov	r3, rsp
add	r3, 76
	mov	[r3], r0
	jz	r2, .LBB95_528
	jmp	.LBB95_526
.LBB95_526:                             //   in Loop: Header=BB95_1 Depth=1
add	r1, 2
add	r2, -2147483648
add	r1, -2147483648
	jge	r1, r2, .LBB95_528
	jmp	.LBB95_527
.LBB95_527:                             //   in Loop: Header=BB95_1 Depth=1
	add	r0, [rsp+68]
	mov	r1, [r0]
	div	r1, 256
	mul	r1, 256
	add	r1, r5
	mov	[r0], r1
	mov	r0, rsp
add	r0, 76
	mov	r0, [r0]
.LBB95_528:                             //   in Loop: Header=BB95_1 Depth=1
add	r0, 1
	mov	r1, rsp
add	r1, 76
	mov	[r1], r0
	jmp	.LBB95_1
.LBB95_529:
	mov	r0, rsp
add	r0, 72
	mov	r0, [r0]
	mov	r1, rsp
add	r1, 76
	mov	rax, [r1]
	jz	r0, .LBB95_531
	jmp	.LBB95_530
.LBB95_530:
	mov	r1, r0
add	r1, -1
	mov	r2, rax
	sub	r2, r1
add	r0, 2147483647
add	rax, -2147483648
	inline execute store success score r0 vm_regs if score rax vm_regs < r0 vm_regs
	mul	r0, r2
	add	r0, r1
	add	r0, [rsp+68]
	mov	r1, [r0]
	div	r1, 256
	mul	r1, 256
	mov	[r0], r1
	mov	r0, rsp
add	r0, 76
	mov	rax, [r0]
.LBB95_531:
	inline execute store success score r0 vm_regs unless score rax vm_regs matches ..-1
add	rax, 1
	mul	rax, r0
add	rax, -1
	mov	x15, [rsp+500]
	mov	x14, [rsp+504]
	mov	x13, [rsp+508]
	mov	x12, [rsp+512]
	mov	x11, [rsp+516]
	mov	x10, [rsp+520]
	mov	x9, [rsp+524]
	mov	x8, [rsp+528]
	mov	x7, [rsp+532]
	mov	x6, [rsp+536]
	mov	x5, [rsp+540]
	mov	x4, [rsp+544]
	mov	x3, [rsp+548]
	mov	x2, [rsp+552]
	mov	x1, [rsp+556]
	mov	x0, [rsp+560]
add	rsp, 564
	ret
// -- End function
// -- Begin function format_integer
format_integer:                         // @format_integer
// %bb.0:
sub	rsp, 124
	mov	[rsp+120], x0
	mov	[rsp+116], x1
	mov	[rsp+112], x2
	mov	[rsp+108], x3
	mov	[rsp+104], x4
	mov	[rsp+100], x5
	mov	[rsp+96], x6
	mov	[rsp+92], x7
	mov	[rsp+88], x8
	mov	[rsp+84], x9
	mov	[rsp+80], x10
	mov	[rsp+76], x11
	mov	[rsp+72], x12
	mov	[rsp+68], x13
	mov	[rsp+64], x14
	mov	x4, r2
	mov	x5, r1
	mov	x11, [rsp+140]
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
	jnz	r1, .LBB96_2
	jmp	.LBB96_1
.LBB96_1:
	mov	x10, 0
	jz	x11, .LBB96_6
	jmp	.LBB96_2
.LBB96_2:
	inline execute store success score r0 vm_regs if score r1 vm_regs matches 0
	rem	r0, 2
	jnz	r0, .LBB96_4
	jmp	.LBB96_3
.LBB96_3:
	inline execute store success score r0 vm_regs if score x2 vm_regs matches 0
	mov	r1, mcasm_static_432ac954ac162ee5eef20b46baf37591
	mov	x12, mcasm_static_4fffc39905d4019b822770c7f556f4fa
	sub	x12, r1
	mul	x12, r0
	add	x12, r1
	mov	x14, 0
	mov	x13, x3
add	x13, -2147483648
	mov	x8, x5
	mov	x9, x4
	mov	x10, 0
	jmp	.LBB96_5
.LBB96_4:
	mov	r0, [rsp]
	div	r0, 256
	mul	r0, 256
add	r0, 48
	mov	[rsp], r0
	mov	x10, 1
	jmp	.LBB96_6
.LBB96_5:                               // =>This Inner Loop Header: Depth=1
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
	mov	r1, [r2]
	mov	r2, rsp
	add	r2, x14
	mov	r3, [r2]
add	x8, -2147483648
	inline execute store success score r4 vm_regs if score x8 vm_regs >= x13 vm_regs
	mov	x8, rax
	rem	r1, 256
add	x10, 1
	div	r3, 256
	mul	r3, 256
	add	r3, r1
add	r4, -1
	mul	r0, r4
add	r0, 1
	mov	[r2], r3
	mov	x14, x10
	mov	x9, t0
	jnz	r0, .LBB96_5
	jmp	.LBB96_6
.LBB96_6:                               // %.loopexit22
	mov	r6, 45
	mov	r7, 0
	mov	t1, 0
	jnz	x7, .LBB96_9
	jmp	.LBB96_7
.LBB96_7:
	mov	r0, [rsp+124]
	mov	r6, 43
	jnz	r0, .LBB96_9
	jmp	.LBB96_8
.LBB96_8:
	mov	r0, [rsp+128]
	inline execute store success score t1 vm_regs if score r0 vm_regs matches 0
	mov	r0, t1
	mul	r0, 32
	mov	r6, 32
	sub	r6, r0
.LBB96_9:
	mov	t3, 0
	mov	t2, 0
	mov	r0, 0
	mov	t0, 0
	jz	x6, .LBB96_17
	jmp	.LBB96_10
.LBB96_10:
	mov	r0, 8
	jne	x3, r0, .LBB96_14
	jmp	.LBB96_11
.LBB96_11:
	jz	x10, .LBB96_13
	jmp	.LBB96_12
.LBB96_12:
	mov	r0, rsp
	add	r0, x10
add	r0, -1
	mov	r1, [r0]
	rem	r1, 256
	mov	r2, 48
	mov	r0, 0
	je	r1, r2, .LBB96_17
	jmp	.LBB96_13
.LBB96_13:
	mov	r7, 48
	mov	t3, 1
	mov	r0, 1
	jmp	.LBB96_17
.LBB96_14:
	inline execute store success score r0 vm_regs unless score x5 vm_regs matches 0
	inline execute store success score r1 vm_regs unless score x4 vm_regs matches 0
	add	r1, r0
	mov	r0, 0
	jz	r1, .LBB96_17
	jmp	.LBB96_15
.LBB96_15:
	mov	r1, 16
	jne	x3, r1, .LBB96_17
	jmp	.LBB96_16
.LBB96_16:
	inline execute store success score t0 vm_regs if score x2 vm_regs matches 0
	mul	t0, 32
add	t0, 88
	mov	r7, 48
	mov	r0, 2
	mov	t3, 1
	mov	t2, 1
.LBB96_17:
	mov	r4, x11
	sub	r4, x10
	jg	x11, x10, .LBB96_19
	jmp	.LBB96_18
.LBB96_18:
	mov	r4, 0
.LBB96_19:
	mov	r2, -1
	mov	r5, r4
	jg	x11, r2, .LBB96_21
	jmp	.LBB96_20
.LBB96_20:
	mov	r5, 0
.LBB96_21:
	mov	r1, [rsp+136]
	mov	t4, 0
	jg	x11, r2, .LBB96_23
	jmp	.LBB96_22
.LBB96_22:
	mov	t4, [rsp+132]
.LBB96_23:
	mov	r2, r5
	add	r2, x10
	mov	t5, t1
add	t5, -1
	rem	t5, 2
	add	t5, r2
	add	t5, r0
	mov	r0, r1
	sub	r0, t5
	mov	r3, r0
	jg	r1, t5, .LBB96_25
	jmp	.LBB96_24
.LBB96_24:
	mov	r3, 0
.LBB96_25:
	mov	r1, x1
	rem	r1, 2
	mov	r2, t4
	rem	r2, 2
	mul	r2, r1
	mov	t5, t4
	add	t5, x1
	sub	t5, r2
	mov	r2, x0
add	r2, 4
	mov	r1, x0
add	r1, 8
	jnz	t5, .LBB96_35
	jmp	.LBB96_26
.LBB96_26:
	mov	t5, 1
	jl	r3, t5, .LBB96_35
	jmp	.LBB96_27
.LBB96_27:
	mov	x2, [r2]
	mov	t7, [r1]
	jz	x2, .LBB96_29
	jmp	.LBB96_28
.LBB96_28:                              // %.preheader20.preheader
	mov	t6, r0
	mov	rax, t7
	jmp	.LBB96_31
.LBB96_29:
	add	t7, r3
	mov	[r1], t7
	jmp	.LBB96_35
.LBB96_30:                              //   in Loop: Header=BB96_31 Depth=1
	mov	x2, [r2]
add	t6, -1
	mov	t7, rax
.LBB96_31:                              // %.preheader20
                                        // =>This Inner Loop Header: Depth=1
add	rax, 1
	jz	x2, .LBB96_34
	jmp	.LBB96_32
.LBB96_32:                              // %.preheader20
                                        //   in Loop: Header=BB96_31 Depth=1
add	x2, -2147483648
	mov	x3, rax
add	x3, -2147483648
	jge	x3, x2, .LBB96_34
	jmp	.LBB96_33
.LBB96_33:                              //   in Loop: Header=BB96_31 Depth=1
	add	t7, [x0]
	mov	rax, [t7]
	div	rax, 256
	mul	rax, 256
add	rax, 32
	mov	[t7], rax
	mov	rax, 1
	add	rax, [r1]
.LBB96_34:                              //   in Loop: Header=BB96_31 Depth=1
	mov	[r1], rax
	jg	t6, t5, .LBB96_30
	jmp	.LBB96_35
.LBB96_35:                              // %.loopexit21
	rem	t1, 2
	jnz	t1, .LBB96_40
	jmp	.LBB96_36
.LBB96_36:
	mov	t5, [r2]
	jz	t5, .LBB96_39
	jmp	.LBB96_37
.LBB96_37:
	mov	t1, [r1]
add	t5, -2147483648
	mov	t6, t1
add	t6, -2147483647
	jge	t6, t5, .LBB96_39
	jmp	.LBB96_38
.LBB96_38:
	add	t1, [x0]
	mov	t5, [t1]
	rem	r6, 256
	div	t5, 256
	mul	t5, 256
	add	t5, r6
	mov	[t1], t5
.LBB96_39:
	add	[r1], 1
.LBB96_40:
	jz	t3, .LBB96_45
	jmp	.LBB96_41
.LBB96_41:
	mov	t1, [r2]
	jz	t1, .LBB96_44
	jmp	.LBB96_42
.LBB96_42:
	mov	r6, [r1]
add	t1, -2147483648
	mov	t3, r6
add	t3, -2147483647
	jge	t3, t1, .LBB96_44
	jmp	.LBB96_43
.LBB96_43:
	add	r6, [x0]
	mov	t1, [r6]
	div	t1, 256
	mul	t1, 256
	add	t1, r7
	mov	[r6], t1
.LBB96_44:
	add	[r1], 1
.LBB96_45:
	jz	t2, .LBB96_50
	jmp	.LBB96_46
.LBB96_46:
	mov	r7, [r2]
	jz	r7, .LBB96_49
	jmp	.LBB96_47
.LBB96_47:
	mov	r6, [r1]
add	r7, -2147483648
	mov	t1, r6
add	t1, -2147483647
	jge	t1, r7, .LBB96_49
	jmp	.LBB96_48
.LBB96_48:
	add	r6, [x0]
	mov	r7, [r6]
	rem	t0, 256
	div	r7, 256
	mul	r7, 256
	add	r7, t0
	mov	[r6], r7
.LBB96_49:
	add	[r1], 1
.LBB96_50:
	jnz	x1, .LBB96_61
	jmp	.LBB96_51
.LBB96_51:
	jz	t4, .LBB96_61
	jmp	.LBB96_52
.LBB96_52:
	mov	r6, 1
	jl	r3, r6, .LBB96_61
	jmp	.LBB96_53
.LBB96_53:
	mov	t2, [r2]
	mov	t0, [r1]
	jz	t2, .LBB96_55
	jmp	.LBB96_54
.LBB96_54:                              // %.preheader18.preheader
	mov	r7, r0
	mov	t1, t0
	jmp	.LBB96_57
.LBB96_55:
	add	t0, r3
	mov	[r1], t0
	jmp	.LBB96_61
.LBB96_56:                              //   in Loop: Header=BB96_57 Depth=1
	mov	t2, [r2]
add	r7, -1
	mov	t0, t1
.LBB96_57:                              // %.preheader18
                                        // =>This Inner Loop Header: Depth=1
add	t1, 1
	jz	t2, .LBB96_60
	jmp	.LBB96_58
.LBB96_58:                              // %.preheader18
                                        //   in Loop: Header=BB96_57 Depth=1
add	t2, -2147483648
	mov	t3, t1
add	t3, -2147483648
	jge	t3, t2, .LBB96_60
	jmp	.LBB96_59
.LBB96_59:                              //   in Loop: Header=BB96_57 Depth=1
	add	t0, [x0]
	mov	t1, [t0]
	div	t1, 256
	mul	t1, 256
add	t1, 48
	mov	[t0], t1
	mov	t1, 1
	add	t1, [r1]
.LBB96_60:                              //   in Loop: Header=BB96_57 Depth=1
	mov	[r1], t1
	jg	r7, r6, .LBB96_56
	jmp	.LBB96_61
.LBB96_61:                              // %.loopexit19
	mov	r6, 1
	jl	r5, r6, .LBB96_70
	jmp	.LBB96_62
.LBB96_62:
	mov	t1, [r2]
	mov	r7, [r1]
	jz	t1, .LBB96_64
	jmp	.LBB96_63
.LBB96_63:                              // %.preheader16.preheader
	mov	r5, 1
	mov	t0, r7
	jmp	.LBB96_66
.LBB96_64:
	add	r7, r5
	mov	[r1], r7
	jmp	.LBB96_70
.LBB96_65:                              //   in Loop: Header=BB96_66 Depth=1
	mov	t1, [r2]
add	r4, -1
	mov	r7, t0
.LBB96_66:                              // %.preheader16
                                        // =>This Inner Loop Header: Depth=1
add	t0, 1
	jz	t1, .LBB96_69
	jmp	.LBB96_67
.LBB96_67:                              // %.preheader16
                                        //   in Loop: Header=BB96_66 Depth=1
add	t1, -2147483648
	mov	t2, t0
add	t2, -2147483648
	jge	t2, t1, .LBB96_69
	jmp	.LBB96_68
.LBB96_68:                              //   in Loop: Header=BB96_66 Depth=1
	add	r7, [x0]
	mov	t0, [r7]
	div	t0, 256
	mul	t0, 256
add	t0, 48
	mov	[r7], t0
	mov	t0, 1
	add	t0, [r1]
.LBB96_69:                              //   in Loop: Header=BB96_66 Depth=1
	mov	[r1], t0
	jg	r4, r5, .LBB96_65
	jmp	.LBB96_70
.LBB96_70:                              // %.loopexit17
	jl	x10, r6, .LBB96_79
	jmp	.LBB96_71
.LBB96_71:
	mov	t0, [r2]
	mov	r6, [r1]
	jz	t0, .LBB96_73
	jmp	.LBB96_72
.LBB96_72:                              // %.preheader14.preheader
	mov	r4, rsp
add	r4, -1
	mov	r5, 1
	mov	r7, r6
	jmp	.LBB96_75
.LBB96_73:
	add	r6, x10
	mov	[r1], r6
	jmp	.LBB96_79
.LBB96_74:                              //   in Loop: Header=BB96_75 Depth=1
	mov	t0, [r2]
add	x10, -1
	mov	r6, r7
.LBB96_75:                              // %.preheader14
                                        // =>This Inner Loop Header: Depth=1
add	r7, 1
	jz	t0, .LBB96_78
	jmp	.LBB96_76
.LBB96_76:                              // %.preheader14
                                        //   in Loop: Header=BB96_75 Depth=1
add	t0, -2147483648
	mov	t1, r7
add	t1, -2147483648
	jge	t1, t0, .LBB96_78
	jmp	.LBB96_77
.LBB96_77:                              //   in Loop: Header=BB96_75 Depth=1
	add	r6, [x0]
	mov	r7, r4
	add	r7, x10
	mov	r7, [r7]
	mov	t0, [r6]
	rem	r7, 256
	div	t0, 256
	mul	t0, 256
	add	t0, r7
	mov	[r6], t0
	mov	r7, 1
	add	r7, [r1]
.LBB96_78:                              //   in Loop: Header=BB96_75 Depth=1
	mov	[r1], r7
	jg	x10, r5, .LBB96_74
	jmp	.LBB96_79
.LBB96_79:                              // %.loopexit15
	jz	x1, .LBB96_89
	jmp	.LBB96_80
.LBB96_80:                              // %.loopexit15
	mov	r4, 1
	jl	r3, r4, .LBB96_89
	jmp	.LBB96_81
.LBB96_81:
	mov	r6, [r2]
	mov	r4, [r1]
	jz	r6, .LBB96_83
	jmp	.LBB96_82
.LBB96_82:                              // %.preheader.preheader
	mov	r3, 1
	mov	r5, r4
	jmp	.LBB96_85
.LBB96_83:
	add	r4, r3
	mov	[r1], r4
	jmp	.LBB96_89
.LBB96_84:                              //   in Loop: Header=BB96_85 Depth=1
	mov	r6, [r2]
add	r0, -1
	mov	r4, r5
.LBB96_85:                              // %.preheader
                                        // =>This Inner Loop Header: Depth=1
add	r5, 1
	jz	r6, .LBB96_88
	jmp	.LBB96_86
.LBB96_86:                              // %.preheader
                                        //   in Loop: Header=BB96_85 Depth=1
add	r6, -2147483648
	mov	r7, r5
add	r7, -2147483648
	jge	r7, r6, .LBB96_88
	jmp	.LBB96_87
.LBB96_87:                              //   in Loop: Header=BB96_85 Depth=1
	add	r4, [x0]
	mov	r5, [r4]
	div	r5, 256
	mul	r5, 256
add	r5, 32
	mov	[r4], r5
	mov	r5, 1
	add	r5, [r1]
.LBB96_88:                              //   in Loop: Header=BB96_85 Depth=1
	mov	[r1], r5
	jg	r0, r3, .LBB96_84
	jmp	.LBB96_89
.LBB96_89:                              // %.loopexit
	mov	x14, [rsp+64]
	mov	x13, [rsp+68]
	mov	x12, [rsp+72]
	mov	x11, [rsp+76]
	mov	x10, [rsp+80]
	mov	x9, [rsp+84]
	mov	x8, [rsp+88]
	mov	x7, [rsp+92]
	mov	x6, [rsp+96]
	mov	x5, [rsp+100]
	mov	x4, [rsp+104]
	mov	x3, [rsp+108]
	mov	x2, [rsp+112]
	mov	x1, [rsp+116]
	mov	x0, [rsp+120]
add	rsp, 124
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
.LBB98_1:                               // =>This Inner Loop Header: Depth=1
	jmp	.LBB98_1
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
	jg	rax, r1, .LBB100_2
	jmp	.LBB100_1
.LBB100_1:
	mov	r0, 0
	sub	r0, rax
	mov	rax, r0
.LBB100_2:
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
	mov	[r0], r5
	mul	r5, r2
	sub	r1, r5
add	r0, 4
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
	mov	[r0], r5
	mul	r5, r2
	sub	r1, r5
add	r0, 4
	mov	[r0], r1
	ret
// -- End function
// -- Begin function lldiv
lldiv:                                  // @lldiv
// %bb.0:
sub	rsp, 20
	mov	[rsp+16], x0
	mov	[rsp+12], x1
	mov	[rsp+8], x2
	mov	[rsp+4], x3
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
add	r0, 4
	mov	[r0], t0
	mov	r0, rax
	div	r0, 65536
	rem	r0, 65536
	mov	r1, x3
	rem	r1, 65536
	mov	r2, r0
	mul	r2, r1
	mov	r3, rax
	rem	r3, 65536
	mul	r1, r3
	div	r1, 65536
	rem	r1, 65536
	add	r1, r2
	mov	[x1], rax
	mov	r2, r1
	div	r2, 65536
	rem	r2, 65536
	rem	r1, 65536
	mov	r4, x3
	div	r4, 65536
	rem	r4, 65536
	mul	r3, r4
	add	r3, r1
	div	r3, 65536
	rem	r3, 65536
	add	r3, r2
	mul	r4, r0
	add	r4, r3
	mul	x4, rax
	add	x4, r4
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
	mov	[r0], x2
add	x1, 12
	mov	[x1], x0
	mov	x4, [rsp]
	mov	x3, [rsp+4]
	mov	x2, [rsp+8]
	mov	x1, [rsp+12]
	mov	x0, [rsp+16]
add	rsp, 20
	ret
// -- End function
// -- Begin function gcvt
gcvt:                                   // @gcvt
// %bb.0:
sub	rsp, 1060
	mov	[rsp+1056], x0
	mov	[rsp+1052], x1
	mov	[rsp+1048], x2
	mov	[rsp+1044], x3
	mov	[rsp+1040], x4
	mov	[rsp+1036], x5
	mov	[rsp+1032], x6
	mov	[rsp+1028], x7
	mov	x0, r3
	jz	x0, .LBB107_115
	jmp	.LBB107_1
.LBB107_1:
	mov	r3, 0
	jg	r2, r3, .LBB107_3
	jmp	.LBB107_2
.LBB107_2:
	mov	r0, [x0]
	div	r0, 256
	mul	r0, 256
	mov	[x0], r0
	jmp	.LBB107_115
.LBB107_3:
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
add	x1, 4
	jl	r2, r3, .LBB107_6
	jmp	.LBB107_4
.LBB107_4:
	mov	x1, r0
	mov	r0, x2
	mov	x3, r2
	mov	x4, r1
	call	malloc
	mov	r0, x1
	mov	r1, x4
	mov	r2, x3
	mov	x1, rax
	jnz	x1, .LBB107_6
	jmp	.LBB107_5
.LBB107_5:
	mov	r3, x0
	call	gcvt_fast
	jmp	.LBB107_115
.LBB107_6:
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
	jl	r0, x2, .LBB107_8
	jmp	.LBB107_7
.LBB107_7:
	mov	rax, x6
.LBB107_8:
	add	rax, x1
	mov	r0, [rax]
	div	r0, 256
	mul	r0, 256
	mov	r1, x1
	rem	r1, 4
	mov	[rax], r0
	jz	r1, .LBB107_10
	jmp	.LBB107_9
.LBB107_9:
	mov	r0, [x1]
	rem	r0, 256
	jmp	.LBB107_11
.LBB107_10:
	mov	r0, [x1]
	mov	r2, 5136718
	je	r0, r2, .LBB107_25
	jmp	.LBB107_11
.LBB107_11:
	mov	r3, r0
	rem	r3, 256
	mov	r4, 0
	mov	r2, mcasm_static_65c55511637fec06741d4398d1844614
	jz	r3, .LBB107_16
	jmp	.LBB107_12
.LBB107_12:                             // %.preheader.i.preheader
	mov	r3, x1
add	r3, 1
	mov	r5, r0
.LBB107_13:                             // %.preheader.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r6, [r2]
	rem	r6, 256
	mov	r7, r5
	rem	r7, 256
	mov	r4, r5
	jne	r7, r6, .LBB107_15
	jmp	.LBB107_14
.LBB107_14:                             //   in Loop: Header=BB107_13 Depth=1
	mov	r5, [r3]
add	r2, 1
	rem	r5, 256
add	r3, 1
	mov	r4, 0
	jnz	r5, .LBB107_13
	jmp	.LBB107_15
.LBB107_15:
	rem	r4, 256
.LBB107_16:                             // %strcmp.exit
	mov	r2, [r2]
	rem	r2, 256
	je	r4, r2, .LBB107_25
	jmp	.LBB107_17
.LBB107_17:
	jnz	r1, .LBB107_19
	jmp	.LBB107_18
.LBB107_18:
	mov	r0, [x1]
	mov	r2, 7233902
	je	r0, r2, .LBB107_25
	jmp	.LBB107_19
.LBB107_19:
	mov	r3, r0
	rem	r3, 256
	mov	r4, 0
	mov	r2, mcasm_static_c2740cbaedfbdf30c447207c9753d286
	jz	r3, .LBB107_24
	jmp	.LBB107_20
.LBB107_20:                             // %.preheader.i4.preheader
	mov	r3, x1
add	r3, 1
	mov	r5, r0
.LBB107_21:                             // %.preheader.i4
                                        // =>This Inner Loop Header: Depth=1
	mov	r6, [r2]
	rem	r6, 256
	mov	r7, r5
	rem	r7, 256
	mov	r4, r5
	jne	r7, r6, .LBB107_23
	jmp	.LBB107_22
.LBB107_22:                             //   in Loop: Header=BB107_21 Depth=1
	mov	r5, [r3]
add	r2, 1
	rem	r5, 256
add	r3, 1
	mov	r4, 0
	jnz	r5, .LBB107_21
	jmp	.LBB107_23
.LBB107_23:
	rem	r4, 256
.LBB107_24:                             // %strcmp.exit6
	mov	r2, [r2]
	rem	r2, 256
	jne	r4, r2, .LBB107_43
	jmp	.LBB107_25
.LBB107_25:                             // %strcmp.exit.thread
	mov	r0, [x0]
	mov	r1, x0
add	r1, 1
	div	r0, 256
	mul	r0, 256
add	r0, 110
	mov	[x0], r0
	mov	r0, [r1]
	mov	r2, x0
add	r2, 2
	div	r0, 256
	mul	r0, 256
add	r0, 97
	mov	[r1], r0
	mov	r0, [r2]
	mov	r1, x0
add	r1, 3
	div	r0, 256
	mul	r0, 256
add	r0, 110
	mov	[r2], r0
	mov	r0, [r1]
	div	r0, 256
	mul	r0, 256
	mov	r2, -2147483023
	mov	[r1], r0
	jl	x5, r2, .LBB107_115
	jmp	.LBB107_26
.LBB107_26:
	mov	r0, 131072
	mov	r1, [r0]
	mov	r2, 1296125004
	je	r1, r2, .LBB107_28
	jmp	.LBB107_27
.LBB107_27:
	mov	[r0], 1296125004
	mov	r0, 131073
	mov	[r0], 131075
	mov	r0, 131074
	mov	[r0], 0
	mov	r0, x1
add	r0, -1
	mov	r3, [r0]
	mov	r4, 0
	mov	r1, 0
	mov	r2, 0
	jmp	.LBB107_33
.LBB107_28:
	mov	r0, 131074
	mov	r1, [r0]
	mov	r0, x1
add	r0, -1
	mov	r3, [r0]
	inline execute store success score r2 vm_regs unless score r1 vm_regs matches 0
	mov	r4, 0
	jz	r1, .LBB107_33
	jmp	.LBB107_29
.LBB107_29:
	jge	r1, r0, .LBB107_33
	jmp	.LBB107_30
.LBB107_30:                             // %.preheader.i7.preheader
.LBB107_31:                             // %.preheader.i7
                                        // =>This Inner Loop Header: Depth=1
	mov	r4, r1
add	r1, 1
	mov	r1, [r1]
	inline execute store success score r2 vm_regs unless score r1 vm_regs matches 0
	jz	r1, .LBB107_33
	jmp	.LBB107_32
.LBB107_32:                             // %.preheader.i7
                                        //   in Loop: Header=BB107_31 Depth=1
	jl	r1, r0, .LBB107_31
	jmp	.LBB107_33
.LBB107_33:                             // %.loopexit.i
	jne	r1, r0, .LBB107_35
	jmp	.LBB107_34
.LBB107_34:
	call	abort
.LBB107_35:
	mov	r5, 131074
	jz	r4, .LBB107_39
	jmp	.LBB107_36
.LBB107_36:
	mov	r5, [r4]
	mov	r6, r5
	add	r6, r4
	jne	r6, r0, .LBB107_38
	jmp	.LBB107_37
.LBB107_37:
	add	r5, r3
	mov	[r4], r5
	mov	r0, r4
	jmp	.LBB107_40
.LBB107_38:
add	r4, 1
	mov	r5, r4
.LBB107_39:
	mov	[r5], r0
	mov	[x1], r1
.LBB107_40:
	rem	r2, 2
	jz	r2, .LBB107_115
	jmp	.LBB107_41
.LBB107_41:
	mov	r2, [r0]
	mov	r3, r2
	add	r3, r0
	jne	r3, r1, .LBB107_115
	jmp	.LBB107_42
.LBB107_42:
	add	r2, [r1]
	mov	[r0], r2
add	r1, 1
	mov	r1, [r1]
add	r0, 1
	mov	[r0], r1
	jmp	.LBB107_115
.LBB107_43:
	mov	r2, mcasm_static_97d51ba1c831c9260ec9dc911cb3a7ef
	mov	r4, r0
	mov	r3, x1
	jnz	r1, .LBB107_49
	jmp	.LBB107_44
.LBB107_44:
	mov	r0, [x1]
	mov	r5, 1768320585
	mov	r4, r0
	mov	r3, x1
	jne	r0, r5, .LBB107_49
	jmp	.LBB107_45
.LBB107_45:                             // %.preheader5.i10.preheader
	mov	r4, -2139062144
	mov	r3, x1
.LBB107_46:                             // %.preheader5.i10
                                        // =>This Inner Loop Header: Depth=1
	mov	r6, 16843008
	sub	r6, r5
	mov	t4, r6
	mov	t5, r5
	call	__mcasm_and_255
	mov	r5, rax
	mov	r6, 16843008
	sub	r6, r5
	mov	r5, r6
	div	r5, 32768
	rem	r5, 2
	mul	r5, 32768
	mov	r7, r6
	div	r7, 128
	rem	r7, 2
	mul	r7, 128
	add	r7, r5
	mov	r5, r6
	div	r5, 8388608
	rem	r5, 2
	mul	r5, 8388608
	add	r5, r7
	div	r6, 1073741824
	div	r6, 2
	mul	r6, -2147483648
	add	r6, r5
	jne	r6, r4, .LBB107_63
	jmp	.LBB107_47
.LBB107_47:                             //   in Loop: Header=BB107_46 Depth=1
add	r3, 4
add	r2, 4
	mov	r5, [r3]
	mov	r6, [r2]
	je	r5, r6, .LBB107_46
	jmp	.LBB107_48
.LBB107_48:
	mov	r4, r5
.LBB107_49:
	mov	r6, r4
	rem	r6, 256
	mov	r5, 0
	jz	r6, .LBB107_54
	jmp	.LBB107_50
.LBB107_50:                             // %.preheader.i8.preheader
add	r3, 1
.LBB107_51:                             // %.preheader.i8
                                        // =>This Inner Loop Header: Depth=1
	mov	r6, [r2]
	rem	r6, 256
	mov	r7, r4
	rem	r7, 256
	mov	r5, r4
	jne	r7, r6, .LBB107_53
	jmp	.LBB107_52
.LBB107_52:                             //   in Loop: Header=BB107_51 Depth=1
	mov	r4, [r3]
add	r2, 1
	rem	r4, 256
add	r3, 1
	mov	r5, 0
	jnz	r4, .LBB107_51
	jmp	.LBB107_53
.LBB107_53:
	rem	r5, 256
.LBB107_54:                             // %strcmp.exit11
	mov	r2, [r2]
	rem	r2, 256
	je	r5, r2, .LBB107_63
	jmp	.LBB107_55
.LBB107_55:
	jnz	r1, .LBB107_57
	jmp	.LBB107_56
.LBB107_56:
	mov	r0, [x1]
	mov	r2, 6712937
	je	r0, r2, .LBB107_63
	jmp	.LBB107_57
.LBB107_57:
	mov	r3, r0
	rem	r3, 256
	mov	r4, 0
	mov	r2, mcasm_static_7bdf16df9bdb1c554a0569b0524e9b41
	jz	r3, .LBB107_62
	jmp	.LBB107_58
.LBB107_58:                             // %.preheader.i12.preheader
	mov	r3, x1
add	r3, 1
	mov	r5, r0
.LBB107_59:                             // %.preheader.i12
                                        // =>This Inner Loop Header: Depth=1
	mov	r6, [r2]
	rem	r6, 256
	mov	r7, r5
	rem	r7, 256
	mov	r4, r5
	jne	r7, r6, .LBB107_61
	jmp	.LBB107_60
.LBB107_60:                             //   in Loop: Header=BB107_59 Depth=1
	mov	r5, [r3]
add	r2, 1
	rem	r5, 256
add	r3, 1
	mov	r4, 0
	jnz	r5, .LBB107_59
	jmp	.LBB107_61
.LBB107_61:
	rem	r4, 256
.LBB107_62:                             // %strcmp.exit15
	mov	r2, [r2]
	rem	r2, 256
	jne	r4, r2, .LBB107_81
	jmp	.LBB107_63
.LBB107_63:                             // %strcmp.exit11.thread
	mov	r0, [x0]
	mov	r1, x0
add	r1, 1
	div	r0, 256
	mul	r0, 256
add	r0, 105
	mov	[x0], r0
	mov	r0, [r1]
	mov	r2, x0
add	r2, 2
	div	r0, 256
	mul	r0, 256
add	r0, 110
	mov	[r1], r0
	mov	r0, [r2]
	mov	r1, x0
add	r1, 3
	div	r0, 256
	mul	r0, 256
add	r0, 102
	mov	[r2], r0
	mov	r0, [r1]
	div	r0, 256
	mul	r0, 256
	mov	r2, -2147483023
	mov	[r1], r0
	jl	x5, r2, .LBB107_115
	jmp	.LBB107_64
.LBB107_64:
	mov	r0, 131072
	mov	r1, [r0]
	mov	r2, 1296125004
	je	r1, r2, .LBB107_66
	jmp	.LBB107_65
.LBB107_65:
	mov	[r0], 1296125004
	mov	r0, 131073
	mov	[r0], 131075
	mov	r0, 131074
	mov	[r0], 0
	mov	r0, x1
add	r0, -1
	mov	r3, [r0]
	mov	r4, 0
	mov	r1, 0
	mov	r2, 0
	jmp	.LBB107_71
.LBB107_66:
	mov	r0, 131074
	mov	r1, [r0]
	mov	r0, x1
add	r0, -1
	mov	r3, [r0]
	inline execute store success score r2 vm_regs unless score r1 vm_regs matches 0
	mov	r4, 0
	jz	r1, .LBB107_71
	jmp	.LBB107_67
.LBB107_67:
	jge	r1, r0, .LBB107_71
	jmp	.LBB107_68
.LBB107_68:                             // %.preheader.i19.preheader
.LBB107_69:                             // %.preheader.i19
                                        // =>This Inner Loop Header: Depth=1
	mov	r4, r1
add	r1, 1
	mov	r1, [r1]
	inline execute store success score r2 vm_regs unless score r1 vm_regs matches 0
	jz	r1, .LBB107_71
	jmp	.LBB107_70
.LBB107_70:                             // %.preheader.i19
                                        //   in Loop: Header=BB107_69 Depth=1
	jl	r1, r0, .LBB107_69
	jmp	.LBB107_71
.LBB107_71:                             // %.loopexit.i18
	jne	r1, r0, .LBB107_73
	jmp	.LBB107_72
.LBB107_72:
	call	abort
.LBB107_73:
	mov	r5, 131074
	jz	r4, .LBB107_77
	jmp	.LBB107_74
.LBB107_74:
	mov	r5, [r4]
	mov	r6, r5
	add	r6, r4
	jne	r6, r0, .LBB107_76
	jmp	.LBB107_75
.LBB107_75:
	add	r5, r3
	mov	[r4], r5
	mov	r0, r4
	jmp	.LBB107_78
.LBB107_76:
add	r4, 1
	mov	r5, r4
.LBB107_77:
	mov	[r5], r0
	mov	[x1], r1
.LBB107_78:
	rem	r2, 2
	jz	r2, .LBB107_115
	jmp	.LBB107_79
.LBB107_79:
	mov	r2, [r0]
	mov	r3, r2
	add	r3, r0
	jne	r3, r1, .LBB107_115
	jmp	.LBB107_80
.LBB107_80:
	add	r2, [r1]
	mov	[r0], r2
add	r1, 1
	mov	r1, [r1]
add	r0, 1
	mov	[r0], r1
	jmp	.LBB107_115
.LBB107_81:
	mov	r2, mcasm_static_6afd673aae47e31789a593f15218de6e
	mov	r4, r0
	mov	r3, x1
	jnz	r1, .LBB107_87
	jmp	.LBB107_82
.LBB107_82:
	mov	r0, [x1]
	mov	r5, 1718503725
	mov	r4, r0
	mov	r3, x1
	jne	r0, r5, .LBB107_87
	jmp	.LBB107_83
.LBB107_83:                             // %.preheader5.i23.preheader
	mov	r4, -2139062144
	mov	r3, x1
.LBB107_84:                             // %.preheader5.i23
                                        // =>This Inner Loop Header: Depth=1
	mov	r6, 16843008
	sub	r6, r5
	mov	t4, r6
	mov	t5, r5
	call	__mcasm_and_255
	mov	r5, rax
	mov	r6, 16843008
	sub	r6, r5
	mov	r5, r6
	div	r5, 32768
	rem	r5, 2
	mul	r5, 32768
	mov	r7, r6
	div	r7, 128
	rem	r7, 2
	mul	r7, 128
	add	r7, r5
	mov	r5, r6
	div	r5, 8388608
	rem	r5, 2
	mul	r5, 8388608
	add	r5, r7
	div	r6, 1073741824
	div	r6, 2
	mul	r6, -2147483648
	add	r6, r5
	jne	r6, r4, .LBB107_105
	jmp	.LBB107_85
.LBB107_85:                             //   in Loop: Header=BB107_84 Depth=1
add	r3, 4
add	r2, 4
	mov	r5, [r3]
	mov	r6, [r2]
	je	r5, r6, .LBB107_84
	jmp	.LBB107_86
.LBB107_86:
	mov	r4, r5
.LBB107_87:
	mov	r6, r4
	rem	r6, 256
	mov	r5, 0
	jz	r6, .LBB107_92
	jmp	.LBB107_88
.LBB107_88:                             // %.preheader.i21.preheader
add	r3, 1
.LBB107_89:                             // %.preheader.i21
                                        // =>This Inner Loop Header: Depth=1
	mov	r6, [r2]
	rem	r6, 256
	mov	r7, r4
	rem	r7, 256
	mov	r5, r4
	jne	r7, r6, .LBB107_91
	jmp	.LBB107_90
.LBB107_90:                             //   in Loop: Header=BB107_89 Depth=1
	mov	r4, [r3]
add	r2, 1
	rem	r4, 256
add	r3, 1
	mov	r5, 0
	jnz	r4, .LBB107_89
	jmp	.LBB107_91
.LBB107_91:
	rem	r5, 256
.LBB107_92:                             // %strcmp.exit24
	mov	r2, [r2]
	rem	r2, 256
	je	r5, r2, .LBB107_105
	jmp	.LBB107_93
.LBB107_93:
	mov	r2, mcasm_static_e049f6f243dce597b2093e5bd47e8dd5
	mov	r3, x1
	jnz	r1, .LBB107_99
	jmp	.LBB107_94
.LBB107_94:
	mov	r0, [x1]
	mov	r1, 1718511917
	mov	r3, x1
	jne	r0, r1, .LBB107_99
	jmp	.LBB107_95
.LBB107_95:                             // %.preheader5.i27.preheader
	mov	r0, -2139062144
	mov	r3, x1
.LBB107_96:                             // %.preheader5.i27
                                        // =>This Inner Loop Header: Depth=1
	mov	r4, 16843008
	sub	r4, r1
	mov	t4, r4
	mov	t5, r1
	call	__mcasm_and_255
	mov	r1, rax
	mov	r4, 16843008
	sub	r4, r1
	mov	r1, r4
	div	r1, 32768
	rem	r1, 2
	mul	r1, 32768
	mov	r5, r4
	div	r5, 128
	rem	r5, 2
	mul	r5, 128
	add	r5, r1
	mov	r1, r4
	div	r1, 8388608
	rem	r1, 2
	mul	r1, 8388608
	add	r1, r5
	div	r4, 1073741824
	div	r4, 2
	mul	r4, -2147483648
	add	r4, r1
	jne	r4, r0, .LBB107_105
	jmp	.LBB107_97
.LBB107_97:                             //   in Loop: Header=BB107_96 Depth=1
add	r3, 4
add	r2, 4
	mov	r1, [r3]
	mov	r4, [r2]
	je	r1, r4, .LBB107_96
	jmp	.LBB107_98
.LBB107_98:
	mov	r0, r1
.LBB107_99:
	mov	r4, r0
	rem	r4, 256
	mov	r1, 0
	jz	r4, .LBB107_104
	jmp	.LBB107_100
.LBB107_100:                            // %.preheader.i25.preheader
add	r3, 1
.LBB107_101:                            // %.preheader.i25
                                        // =>This Inner Loop Header: Depth=1
	mov	r4, [r2]
	rem	r4, 256
	mov	r5, r0
	rem	r5, 256
	mov	r1, r0
	jne	r5, r4, .LBB107_103
	jmp	.LBB107_102
.LBB107_102:                            //   in Loop: Header=BB107_101 Depth=1
	mov	r0, [r3]
add	r2, 1
	rem	r0, 256
add	r3, 1
	mov	r1, 0
	jnz	r0, .LBB107_101
	jmp	.LBB107_103
.LBB107_103:
	rem	r1, 256
.LBB107_104:                            // %strcmp.exit28
	mov	r0, [r2]
	rem	r0, 256
	jne	r1, r0, .LBB107_107
	jmp	.LBB107_105
.LBB107_105:                            // %strcmp.exit24.thread
	mov	[x0], 1718511917
	mov	r0, x0
add	r0, 4
	mov	r1, [r0]
	div	r1, 256
	mul	r1, 256
	mov	r2, -2147483023
	mov	[r0], r1
	jl	x5, r2, .LBB107_115
	jmp	.LBB107_106
.LBB107_106:
	mov	r0, x1
	call	free
	jmp	.LBB107_115
.LBB107_107:
	mov	r1, rsp
	mov	r0, x1
	call	parse_exp10
	jnz	rax, .LBB107_113
	jmp	.LBB107_108
.LBB107_108:
	mov	r0, [rsp]
	mov	r1, -4
	jl	r0, r1, .LBB107_113
	jmp	.LBB107_109
.LBB107_109:
	jge	r0, x7, .LBB107_113
	jmp	.LBB107_110
.LBB107_110:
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
	jl	r0, x2, .LBB107_112
	jmp	.LBB107_111
.LBB107_111:
	mov	rax, x6
.LBB107_112:
	add	rax, x1
	mov	r0, [rax]
	div	r0, 256
	mul	r0, 256
	mov	[rax], r0
.LBB107_113:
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
	jl	x5, r0, .LBB107_115
	jmp	.LBB107_114
.LBB107_114:
	mov	r0, x1
	call	free
.LBB107_115:                            // %free.exit
	mov	rax, x0
	mov	x7, [rsp+1028]
	mov	x6, [rsp+1032]
	mov	x5, [rsp+1036]
	mov	x4, [rsp+1040]
	mov	x3, [rsp+1044]
	mov	x2, [rsp+1048]
	mov	x1, [rsp+1052]
	mov	x0, [rsp+1056]
add	rsp, 1060
	ret
// -- End function
// -- Begin function parse_exp10
parse_exp10:                            // @parse_exp10
// %bb.0:
	mov	r2, r0
	rem	r2, 4
	mov	r3, r0
	jz	r2, .LBB108_2
	jmp	.LBB108_1
.LBB108_1:                              // %.preheader12.preheader
	mov	r4, r0
add	r4, 1
	mov	r5, 101
	mov	r3, r0
	jmp	.LBB108_4
.LBB108_2:                              // %.loopexit9.i
	mov	r5, [r3]
	mov	r6, 16843008
	mov	r4, 16843008
	sub	r4, r5
	mov	t4, r4
	mov	t5, r5
	call	__mcasm_and_255
	mov	r4, rax
	sub	r6, r4
	mov	r4, r6
	div	r4, 32768
	rem	r4, 2
	mul	r4, 32768
	mov	r7, r6
	div	r7, 128
	rem	r7, 2
	mul	r7, 128
	add	r7, r4
	mov	r4, r6
	div	r4, 8388608
	rem	r4, 2
	mul	r4, 8388608
	add	r4, r7
	div	r6, 1073741824
	div	r6, 2
	mul	r6, -2147483648
	add	r6, r4
	mov	r4, -2139062144
	jne	r6, r4, .LBB108_9
	jmp	.LBB108_3
.LBB108_3:                              // %.preheader5.i.preheader
	mov	r6, 1701143909
	jmp	.LBB108_7
.LBB108_4:                              // %.preheader12
                                        // =>This Inner Loop Header: Depth=1
	mov	r6, [r3]
	rem	r6, 256
	jz	r6, .LBB108_12
	jmp	.LBB108_5
.LBB108_5:                              // %.preheader12
                                        //   in Loop: Header=BB108_4 Depth=1
	je	r6, r5, .LBB108_27
	jmp	.LBB108_6
.LBB108_6:                              //   in Loop: Header=BB108_4 Depth=1
add	r3, 1
	mov	r6, r4
	rem	r6, 4
add	r4, 1
	jz	r6, .LBB108_2
	jmp	.LBB108_4
.LBB108_7:                              // %.preheader5.i
                                        // =>This Inner Loop Header: Depth=1
	mov	t4, r5
	mov	t5, r6
	call	__mcasm_and_255
	mov	r7, rax
	add	r7, r7
	sub	r7, r5
add	r7, -1684300901
	mov	t4, r7
	mov	t5, r5
	call	__mcasm_and_255
	mov	t0, rax
	add	r7, r5
	sub	r7, t0
	mov	r5, r7
	div	r5, 32768
	rem	r5, 2
	mul	r5, 32768
	mov	t0, r7
	div	t0, 128
	rem	t0, 2
	mul	t0, 128
	add	t0, r5
	mov	r5, r7
	div	r5, 8388608
	rem	r5, 2
	mul	r5, 8388608
	add	r5, t0
	div	r7, 1073741824
	div	r7, 2
	mul	r7, -2147483648
	add	r7, r5
	jne	r7, r4, .LBB108_9
	jmp	.LBB108_8
.LBB108_8:                              //   in Loop: Header=BB108_7 Depth=1
add	r3, 4
	mov	r5, [r3]
	mov	r7, 16843008
	sub	r7, r5
	mov	t4, r7
	mov	t5, r5
	call	__mcasm_and_255
	mov	r7, rax
	mov	t0, 16843008
	sub	t0, r7
	mov	r7, t0
	div	r7, 32768
	rem	r7, 2
	mul	r7, 32768
	mov	t1, t0
	div	t1, 128
	rem	t1, 2
	mul	t1, 128
	add	t1, r7
	mov	r7, t0
	div	r7, 8388608
	rem	r7, 2
	mul	r7, 8388608
	add	r7, t1
	div	t0, 1073741824
	div	t0, 2
	mul	t0, -2147483648
	add	t0, r7
	je	t0, r4, .LBB108_7
	jmp	.LBB108_9
.LBB108_9:                              // %.loopexit6.i.preheader
add	r3, -1
	mov	r4, 101
.LBB108_10:                             // %.loopexit6.i
                                        // =>This Inner Loop Header: Depth=1
add	r3, 1
	mov	r5, [r3]
	rem	r5, 256
	je	r5, r4, .LBB108_26
	jmp	.LBB108_11
.LBB108_11:                             // %.loopexit6.i
                                        //   in Loop: Header=BB108_10 Depth=1
	jnz	r5, .LBB108_10
	jmp	.LBB108_12
.LBB108_12:                             // %.loopexit
	jz	r2, .LBB108_14
	jmp	.LBB108_13
.LBB108_13:                             // %.preheader7.preheader
	mov	r2, r0
add	r2, 1
	mov	r3, 69
	jmp	.LBB108_16
.LBB108_14:                             // %.loopexit9.i2
	mov	r3, [r0]
	mov	r4, 16843008
	mov	r2, 16843008
	sub	r2, r3
	mov	t4, r2
	mov	t5, r3
	call	__mcasm_and_255
	mov	r2, rax
	sub	r4, r2
	mov	r2, r4
	div	r2, 32768
	rem	r2, 2
	mul	r2, 32768
	mov	r5, r4
	div	r5, 128
	rem	r5, 2
	mul	r5, 128
	add	r5, r2
	mov	r2, r4
	div	r2, 8388608
	rem	r2, 2
	mul	r2, 8388608
	add	r2, r5
	div	r4, 1073741824
	div	r4, 2
	mul	r4, -2147483648
	add	r4, r2
	mov	r2, -2139062144
	jne	r4, r2, .LBB108_21
	jmp	.LBB108_15
.LBB108_15:                             // %.preheader5.i4.preheader
	mov	r4, 1162167621
	jmp	.LBB108_19
.LBB108_16:                             // %.preheader7
                                        // =>This Inner Loop Header: Depth=1
	mov	r4, [r0]
	rem	r4, 256
	jz	r4, .LBB108_37
	jmp	.LBB108_17
.LBB108_17:                             // %.preheader7
                                        //   in Loop: Header=BB108_16 Depth=1
	je	r4, r3, .LBB108_25
	jmp	.LBB108_18
.LBB108_18:                             //   in Loop: Header=BB108_16 Depth=1
add	r0, 1
	mov	r4, r2
	rem	r4, 4
add	r2, 1
	jz	r4, .LBB108_14
	jmp	.LBB108_16
.LBB108_19:                             // %.preheader5.i4
                                        // =>This Inner Loop Header: Depth=1
	mov	t4, r3
	mov	t5, r4
	call	__mcasm_and_255
	mov	r5, rax
	add	r5, r5
	sub	r5, r3
add	r5, -1145324613
	mov	t4, r5
	mov	t5, r3
	call	__mcasm_and_255
	mov	r6, rax
	add	r5, r3
	sub	r5, r6
	mov	r3, r5
	div	r3, 32768
	rem	r3, 2
	mul	r3, 32768
	mov	r6, r5
	div	r6, 128
	rem	r6, 2
	mul	r6, 128
	add	r6, r3
	mov	r3, r5
	div	r3, 8388608
	rem	r3, 2
	mul	r3, 8388608
	add	r3, r6
	div	r5, 1073741824
	div	r5, 2
	mul	r5, -2147483648
	add	r5, r3
	jne	r5, r2, .LBB108_21
	jmp	.LBB108_20
.LBB108_20:                             //   in Loop: Header=BB108_19 Depth=1
add	r0, 4
	mov	r3, [r0]
	mov	r5, 16843008
	sub	r5, r3
	mov	t4, r5
	mov	t5, r3
	call	__mcasm_and_255
	mov	r5, rax
	mov	r6, 16843008
	sub	r6, r5
	mov	r5, r6
	div	r5, 32768
	rem	r5, 2
	mul	r5, 32768
	mov	r7, r6
	div	r7, 128
	rem	r7, 2
	mul	r7, 128
	add	r7, r5
	mov	r5, r6
	div	r5, 8388608
	rem	r5, 2
	mul	r5, 8388608
	add	r5, r7
	div	r6, 1073741824
	div	r6, 2
	mul	r6, -2147483648
	add	r6, r5
	je	r6, r2, .LBB108_19
	jmp	.LBB108_21
.LBB108_21:                             // %.loopexit6.i3.preheader
add	r0, -1
	mov	r2, 69
.LBB108_22:                             // %.loopexit6.i3
                                        // =>This Inner Loop Header: Depth=1
add	r0, 1
	mov	r3, [r0]
	rem	r3, 256
	jz	r3, .LBB108_36
	jmp	.LBB108_23
.LBB108_23:                             // %.loopexit6.i3
                                        //   in Loop: Header=BB108_22 Depth=1
	jne	r3, r2, .LBB108_22
	jmp	.LBB108_24
.LBB108_24:                             // %strchr.exit.loopexit
	jmp	.LBB108_28
.LBB108_25:                             // %strchr.exit.loopexit2
	jmp	.LBB108_28
.LBB108_26:                             // %strchr.exit.loopexit3
	mov	r0, r3
	jmp	.LBB108_28
.LBB108_27:                             // %strchr.exit.loopexit5
	mov	r0, r3
.LBB108_28:                             // %strchr.exit
	mov	r2, r0
add	r2, 1
	mov	r4, [r2]
	rem	r4, 256
	mov	r3, 45
	je	r4, r3, .LBB108_31
	jmp	.LBB108_29
.LBB108_29:                             // %strchr.exit
	mov	r5, 43
	mov	r3, 1
	jne	r4, r5, .LBB108_32
	jmp	.LBB108_30
.LBB108_30:
add	r0, 2
	mov	r2, r0
	jmp	.LBB108_32
.LBB108_31:
add	r0, 2
	mov	r3, -1
	mov	r2, r0
.LBB108_32:
	mov	r0, [r2]
	rem	r0, 256
	mov	r4, r0
add	r4, -58
	rem	r4, 256
add	r4, -2147483648
	mov	r5, -2147483402
	mov	rax, -1
	jl	r4, r5, .LBB108_38
	jmp	.LBB108_33
.LBB108_33:                             // %.preheader.preheader
add	r2, 1
	mov	r4, 0
	mov	r5, -2147483638
.LBB108_34:                             // %.preheader
                                        // =>This Inner Loop Header: Depth=1
add	r0, -48
	rem	r0, 256
	mov	r6, r4
	mov	r4, r0
	mov	r0, [r2]
	mul	r6, 10
	rem	r0, 256
	add	r4, r6
	mov	r6, r0
add	r6, -48
	rem	r6, 256
add	r6, -2147483648
add	r2, 1
	jl	r6, r5, .LBB108_34
	jmp	.LBB108_35
.LBB108_35:
	mul	r4, r3
	mov	[r1], r4
	mov	rax, 0
	jmp	.LBB108_38
.LBB108_36:                             // %strchr.exit5.thread.loopexit
	mov	rax, -1
	jmp	.LBB108_38
.LBB108_37:                             // %strchr.exit5.thread.loopexit1
	mov	rax, -1
.LBB108_38:                             // %strchr.exit5.thread
	ret
// -- End function
// -- Begin function trim_trailing_zeros_g
trim_trailing_zeros_g:                  // @trim_trailing_zeros_g
// %bb.0:
sub	rsp, 4
	mov	[rsp], x0
	mov	r2, r0
	rem	r2, 4
	mov	r1, r0
	jz	r2, .LBB109_2
	jmp	.LBB109_1
.LBB109_1:                              // %.preheader31.preheader
	mov	r3, r0
add	r3, 1
	mov	r4, 101
	mov	r1, r0
	jmp	.LBB109_4
.LBB109_2:                              // %.loopexit9.i
	mov	r4, [r1]
	mov	r5, 16843008
	mov	r3, 16843008
	sub	r3, r4
	mov	t4, r3
	mov	t5, r4
	call	__mcasm_and_255
	mov	r3, rax
	sub	r5, r3
	mov	r3, r5
	div	r3, 32768
	rem	r3, 2
	mul	r3, 32768
	mov	r6, r5
	div	r6, 128
	rem	r6, 2
	mul	r6, 128
	add	r6, r3
	mov	r3, r5
	div	r3, 8388608
	rem	r3, 2
	mul	r3, 8388608
	add	r3, r6
	div	r5, 1073741824
	div	r5, 2
	mul	r5, -2147483648
	add	r5, r3
	mov	r3, -2139062144
	jne	r5, r3, .LBB109_9
	jmp	.LBB109_3
.LBB109_3:                              // %.preheader5.i.preheader
	mov	r5, 1701143909
	jmp	.LBB109_7
.LBB109_4:                              // %.preheader31
                                        // =>This Inner Loop Header: Depth=1
	mov	r5, [r1]
	rem	r5, 256
	jz	r5, .LBB109_12
	jmp	.LBB109_5
.LBB109_5:                              // %.preheader31
                                        //   in Loop: Header=BB109_4 Depth=1
	je	r5, r4, .LBB109_37
	jmp	.LBB109_6
.LBB109_6:                              //   in Loop: Header=BB109_4 Depth=1
add	r1, 1
	mov	r5, r3
	rem	r5, 4
add	r3, 1
	jz	r5, .LBB109_2
	jmp	.LBB109_4
.LBB109_7:                              // %.preheader5.i
                                        // =>This Inner Loop Header: Depth=1
	mov	t4, r4
	mov	t5, r5
	call	__mcasm_and_255
	mov	r6, rax
	add	r6, r6
	sub	r6, r4
add	r6, -1684300901
	mov	t4, r6
	mov	t5, r4
	call	__mcasm_and_255
	mov	r7, rax
	add	r6, r4
	sub	r6, r7
	mov	r4, r6
	div	r4, 32768
	rem	r4, 2
	mul	r4, 32768
	mov	r7, r6
	div	r7, 128
	rem	r7, 2
	mul	r7, 128
	add	r7, r4
	mov	r4, r6
	div	r4, 8388608
	rem	r4, 2
	mul	r4, 8388608
	add	r4, r7
	div	r6, 1073741824
	div	r6, 2
	mul	r6, -2147483648
	add	r6, r4
	jne	r6, r3, .LBB109_9
	jmp	.LBB109_8
.LBB109_8:                              //   in Loop: Header=BB109_7 Depth=1
add	r1, 4
	mov	r4, [r1]
	mov	r6, 16843008
	sub	r6, r4
	mov	t4, r6
	mov	t5, r4
	call	__mcasm_and_255
	mov	r6, rax
	mov	r7, 16843008
	sub	r7, r6
	mov	r6, r7
	div	r6, 32768
	rem	r6, 2
	mul	r6, 32768
	mov	t0, r7
	div	t0, 128
	rem	t0, 2
	mul	t0, 128
	add	t0, r6
	mov	r6, r7
	div	r6, 8388608
	rem	r6, 2
	mul	r6, 8388608
	add	r6, t0
	div	r7, 1073741824
	div	r7, 2
	mul	r7, -2147483648
	add	r7, r6
	je	r7, r3, .LBB109_7
	jmp	.LBB109_9
.LBB109_9:                              // %.loopexit6.i.preheader
add	r1, -1
	mov	r3, 101
.LBB109_10:                             // %.loopexit6.i
                                        // =>This Inner Loop Header: Depth=1
add	r1, 1
	mov	r4, [r1]
	rem	r4, 256
	je	r4, r3, .LBB109_36
	jmp	.LBB109_11
.LBB109_11:                             // %.loopexit6.i
                                        //   in Loop: Header=BB109_10 Depth=1
	jnz	r4, .LBB109_10
	jmp	.LBB109_12
.LBB109_12:                             // %.loopexit29
	mov	r1, r0
	jz	r2, .LBB109_14
	jmp	.LBB109_13
.LBB109_13:                             // %.preheader25.preheader
	mov	r3, r0
add	r3, 1
	mov	r4, 69
	mov	r1, r0
	jmp	.LBB109_16
.LBB109_14:                             // %.loopexit9.i5
	mov	r4, [r1]
	mov	r5, 16843008
	mov	r3, 16843008
	sub	r3, r4
	mov	t4, r3
	mov	t5, r4
	call	__mcasm_and_255
	mov	r3, rax
	sub	r5, r3
	mov	r3, r5
	div	r3, 32768
	rem	r3, 2
	mul	r3, 32768
	mov	r6, r5
	div	r6, 128
	rem	r6, 2
	mul	r6, 128
	add	r6, r3
	mov	r3, r5
	div	r3, 8388608
	rem	r3, 2
	mul	r3, 8388608
	add	r3, r6
	div	r5, 1073741824
	div	r5, 2
	mul	r5, -2147483648
	add	r5, r3
	mov	r3, -2139062144
	jne	r5, r3, .LBB109_21
	jmp	.LBB109_15
.LBB109_15:                             // %.preheader5.i7.preheader
	mov	r5, 1162167621
	jmp	.LBB109_19
.LBB109_16:                             // %.preheader25
                                        // =>This Inner Loop Header: Depth=1
	mov	r5, [r1]
	rem	r5, 256
	jz	r5, .LBB109_24
	jmp	.LBB109_17
.LBB109_17:                             // %.preheader25
                                        //   in Loop: Header=BB109_16 Depth=1
	je	r5, r4, .LBB109_35
	jmp	.LBB109_18
.LBB109_18:                             //   in Loop: Header=BB109_16 Depth=1
add	r1, 1
	mov	r5, r3
	rem	r5, 4
add	r3, 1
	jz	r5, .LBB109_14
	jmp	.LBB109_16
.LBB109_19:                             // %.preheader5.i7
                                        // =>This Inner Loop Header: Depth=1
	mov	t4, r4
	mov	t5, r5
	call	__mcasm_and_255
	mov	r6, rax
	add	r6, r6
	sub	r6, r4
add	r6, -1145324613
	mov	t4, r6
	mov	t5, r4
	call	__mcasm_and_255
	mov	r7, rax
	add	r6, r4
	sub	r6, r7
	mov	r4, r6
	div	r4, 32768
	rem	r4, 2
	mul	r4, 32768
	mov	r7, r6
	div	r7, 128
	rem	r7, 2
	mul	r7, 128
	add	r7, r4
	mov	r4, r6
	div	r4, 8388608
	rem	r4, 2
	mul	r4, 8388608
	add	r4, r7
	div	r6, 1073741824
	div	r6, 2
	mul	r6, -2147483648
	add	r6, r4
	jne	r6, r3, .LBB109_21
	jmp	.LBB109_20
.LBB109_20:                             //   in Loop: Header=BB109_19 Depth=1
add	r1, 4
	mov	r4, [r1]
	mov	r6, 16843008
	sub	r6, r4
	mov	t4, r6
	mov	t5, r4
	call	__mcasm_and_255
	mov	r6, rax
	mov	r7, 16843008
	sub	r7, r6
	mov	r6, r7
	div	r6, 32768
	rem	r6, 2
	mul	r6, 32768
	mov	t0, r7
	div	t0, 128
	rem	t0, 2
	mul	t0, 128
	add	t0, r6
	mov	r6, r7
	div	r6, 8388608
	rem	r6, 2
	mul	r6, 8388608
	add	r6, t0
	div	r7, 1073741824
	div	r7, 2
	mul	r7, -2147483648
	add	r7, r6
	je	r7, r3, .LBB109_19
	jmp	.LBB109_21
.LBB109_21:                             // %.loopexit6.i6.preheader
add	r1, -1
	mov	r3, 69
.LBB109_22:                             // %.loopexit6.i6
                                        // =>This Inner Loop Header: Depth=1
add	r1, 1
	mov	r4, [r1]
	rem	r4, 256
	je	r4, r3, .LBB109_34
	jmp	.LBB109_23
.LBB109_23:                             // %.loopexit6.i6
                                        //   in Loop: Header=BB109_22 Depth=1
	jnz	r4, .LBB109_22
	jmp	.LBB109_24
.LBB109_24:                             // %.loopexit
	mov	r3, r0
	jz	r2, .LBB109_29
	jmp	.LBB109_25
.LBB109_25:
	mov	r3, [r0]
	rem	r3, 256
	mov	r1, r0
	jz	r3, .LBB109_33
	jmp	.LBB109_26
.LBB109_26:                             // %.preheader1.i.preheader
	mov	r3, r0
add	r3, 1
	mov	r1, r0
	jmp	.LBB109_28
.LBB109_27:                             //   in Loop: Header=BB109_28 Depth=1
	mov	r4, [r3]
	rem	r4, 256
add	r3, 1
	jz	r4, .LBB109_33
	jmp	.LBB109_28
.LBB109_28:                             // %.preheader1.i
                                        // =>This Inner Loop Header: Depth=1
add	r1, 1
	mov	r4, r1
	rem	r4, 4
	jnz	r4, .LBB109_27
	jmp	.LBB109_29
.LBB109_29:                             // %.loopexit.i.preheader
	mov	r4, r3
add	r4, -1
	mov	r5, -2139062144
.LBB109_30:                             // %.loopexit.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r1, [r3]
	mov	r6, 16843008
	sub	r6, r1
	mov	t4, r6
	mov	t5, r1
	call	__mcasm_and_255
	mov	r1, rax
	mov	r6, 16843008
	sub	r6, r1
	mov	r1, r4
	mov	r7, r6
	div	r7, 32768
	rem	r7, 2
	mul	r7, 32768
	mov	t0, r6
	div	t0, 128
	rem	t0, 2
	mul	t0, 128
	add	t0, r7
	mov	r7, r6
	div	r7, 8388608
	rem	r7, 2
	mul	r7, 8388608
	add	r7, t0
	div	r6, 1073741824
	div	r6, 2
	mul	r6, -2147483648
	add	r6, r7
add	r3, 4
add	r4, 4
	je	r6, r5, .LBB109_30
	jmp	.LBB109_31
.LBB109_31:                             // %.preheader.i.preheader
	mov	r4, -4
.LBB109_32:                             // %.preheader.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r5, r3
	add	r5, r4
	mov	r5, [r5]
	rem	r5, 256
add	r1, 1
add	r4, 1
	jnz	r5, .LBB109_32
	jmp	.LBB109_33
.LBB109_33:                             // %strlen.exit
	jmp	.LBB109_38
.LBB109_34:                             // %strchr.exit.loopexit
	jmp	.LBB109_38
.LBB109_35:                             // %strchr.exit.loopexit4
	jmp	.LBB109_38
.LBB109_36:                             // %strchr.exit.loopexit5
	jmp	.LBB109_38
.LBB109_37:                             // %strchr.exit.loopexit7
.LBB109_38:                             // %strchr.exit
	jz	r2, .LBB109_40
	jmp	.LBB109_39
.LBB109_39:                             // %.preheader.preheader
	mov	r2, r0
add	r2, 1
	mov	r3, 46
	jmp	.LBB109_42
.LBB109_40:                             // %.loopexit9.i9
	mov	r3, [r0]
	mov	r4, 16843008
	mov	r2, 16843008
	sub	r2, r3
	mov	t4, r2
	mov	t5, r3
	call	__mcasm_and_255
	mov	r2, rax
	sub	r4, r2
	mov	r2, r4
	div	r2, 32768
	rem	r2, 2
	mul	r2, 32768
	mov	r5, r4
	div	r5, 128
	rem	r5, 2
	mul	r5, 128
	add	r5, r2
	mov	r2, r4
	div	r2, 8388608
	rem	r2, 2
	mul	r2, 8388608
	add	r2, r5
	div	r4, 1073741824
	div	r4, 2
	mul	r4, -2147483648
	add	r4, r2
	mov	r2, -2139062144
	jne	r4, r2, .LBB109_47
	jmp	.LBB109_41
.LBB109_41:                             // %.preheader5.i12.preheader
	mov	r4, 774778414
	jmp	.LBB109_45
.LBB109_42:                             // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r4, [r0]
	rem	r4, 256
	jz	r4, .LBB109_87
	jmp	.LBB109_43
.LBB109_43:                             // %.preheader
                                        //   in Loop: Header=BB109_42 Depth=1
	je	r4, r3, .LBB109_51
	jmp	.LBB109_44
.LBB109_44:                             //   in Loop: Header=BB109_42 Depth=1
add	r0, 1
	mov	r4, r2
	rem	r4, 4
add	r2, 1
	jz	r4, .LBB109_40
	jmp	.LBB109_42
.LBB109_45:                             // %.preheader5.i12
                                        // =>This Inner Loop Header: Depth=1
	mov	t4, r3
	mov	t5, r4
	call	__mcasm_and_255
	mov	r5, rax
	add	r5, r5
	sub	r5, r3
add	r5, -757935406
	mov	t4, r5
	mov	t5, r3
	call	__mcasm_and_255
	mov	r6, rax
	add	r5, r3
	sub	r5, r6
	mov	r3, r5
	div	r3, 32768
	rem	r3, 2
	mul	r3, 32768
	mov	r6, r5
	div	r6, 128
	rem	r6, 2
	mul	r6, 128
	add	r6, r3
	mov	r3, r5
	div	r3, 8388608
	rem	r3, 2
	mul	r3, 8388608
	add	r3, r6
	div	r5, 1073741824
	div	r5, 2
	mul	r5, -2147483648
	add	r5, r3
	jne	r5, r2, .LBB109_47
	jmp	.LBB109_46
.LBB109_46:                             //   in Loop: Header=BB109_45 Depth=1
add	r0, 4
	mov	r3, [r0]
	mov	r5, 16843008
	sub	r5, r3
	mov	t4, r5
	mov	t5, r3
	call	__mcasm_and_255
	mov	r5, rax
	mov	r6, 16843008
	sub	r6, r5
	mov	r5, r6
	div	r5, 32768
	rem	r5, 2
	mul	r5, 32768
	mov	r7, r6
	div	r7, 128
	rem	r7, 2
	mul	r7, 128
	add	r7, r5
	mov	r5, r6
	div	r5, 8388608
	rem	r5, 2
	mul	r5, 8388608
	add	r5, r7
	div	r6, 1073741824
	div	r6, 2
	mul	r6, -2147483648
	add	r6, r5
	je	r6, r2, .LBB109_45
	jmp	.LBB109_47
.LBB109_47:                             // %.loopexit6.i10.preheader
add	r0, -1
	mov	r2, 46
.LBB109_48:                             // %.loopexit6.i10
                                        // =>This Inner Loop Header: Depth=1
add	r0, 1
	mov	r3, [r0]
	rem	r3, 256
	je	r3, r2, .LBB109_50
	jmp	.LBB109_49
.LBB109_49:                             // %.loopexit6.i10
                                        //   in Loop: Header=BB109_48 Depth=1
	jnz	r3, .LBB109_48
	jmp	.LBB109_50
.LBB109_50:
	rem	r3, 256
	inline execute store success score r2 vm_regs if score r3 vm_regs matches 46
	mul	r0, r2
	jmp	.LBB109_52
.LBB109_51:                             // %strchr.exit13.loopexit
.LBB109_52:                             // %strchr.exit13
	jz	r0, .LBB109_87
	jmp	.LBB109_53
.LBB109_53:                             // %strchr.exit13
	mov	r7, r1
add	r7, -2147483648
	mov	r2, r0
add	r2, -2147483648
	jge	r2, r7, .LBB109_87
	jmp	.LBB109_54
.LBB109_54:
add	r0, 1
	mov	t1, 1
	mov	t2, 0
	mov	t3, -3
	mov	r3, r0
add	r3, -2147483648
	mov	t0, 48
	mov	t4, r1
.LBB109_55:                             // =>This Inner Loop Header: Depth=1
	mov	r2, t4
add	t4, -2147483648
	mov	r4, t1
	mov	r5, t3
	mov	r6, t2
	jle	t4, r3, .LBB109_57
	jmp	.LBB109_56
.LBB109_56:                             //   in Loop: Header=BB109_55 Depth=1
	mov	t4, r2
add	t4, -1
	mov	t5, [t4]
	rem	t5, 256
	mov	t1, r4
add	t1, -1
	mov	t3, r5
add	t3, -1
	mov	t2, r6
add	t2, -1
	je	t5, t0, .LBB109_55
	jmp	.LBB109_57
.LBB109_57:
	inline execute store success score r0 vm_regs if score r2 vm_regs = r0 vm_regs
	mov	r3, 0
	mov	t0, r1
	rem	t0, 4
	sub	r2, r0
	mov	t1, r1
	jz	t0, .LBB109_62
	jmp	.LBB109_58
.LBB109_58:
	mov	t1, [r1]
	rem	t1, 256
	mov	t0, r1
	jz	t1, .LBB109_66
	jmp	.LBB109_59
.LBB109_59:                             // %.preheader1.i14.preheader
	mov	t1, r1
add	t1, 1
	mov	t0, r1
	jmp	.LBB109_61
.LBB109_60:                             //   in Loop: Header=BB109_61 Depth=1
	mov	t2, [t1]
	rem	t2, 256
add	t1, 1
	jz	t2, .LBB109_66
	jmp	.LBB109_61
.LBB109_61:                             // %.preheader1.i14
                                        // =>This Inner Loop Header: Depth=1
add	t0, 1
	mov	t2, t0
	rem	t2, 4
	jnz	t2, .LBB109_60
	jmp	.LBB109_62
.LBB109_62:                             // %.loopexit.i15.preheader
	mov	t2, t1
add	t2, -1
	mov	x0, -2139062144
.LBB109_63:                             // %.loopexit.i15
                                        // =>This Inner Loop Header: Depth=1
	mov	t0, [t1]
	mov	t3, 16843008
	sub	t3, t0
	mov	t4, t3
	mov	t5, t0
	call	__mcasm_and_255
	mov	t0, rax
	mov	t3, 16843008
	sub	t3, t0
	mov	t0, t2
	mov	t4, t3
	div	t4, 32768
	rem	t4, 2
	mul	t4, 32768
	mov	t5, t3
	div	t5, 128
	rem	t5, 2
	mul	t5, 128
	add	t5, t4
	mov	t4, t3
	div	t4, 8388608
	rem	t4, 2
	mul	t4, 8388608
	add	t4, t5
	div	t3, 1073741824
	div	t3, 2
	mul	t3, -2147483648
	add	t3, t4
add	t1, 4
add	t2, 4
	je	t3, x0, .LBB109_63
	jmp	.LBB109_64
.LBB109_64:                             // %.preheader.i16.preheader
	mov	t2, -4
.LBB109_65:                             // %.preheader.i16
                                        // =>This Inner Loop Header: Depth=1
	mov	t3, t1
	add	t3, t2
	mov	t3, [t3]
	rem	t3, 256
add	t0, 1
add	t2, 1
	jnz	t3, .LBB109_65
	jmp	.LBB109_66
.LBB109_66:                             // %strlen.exit17
	sub	r3, r0
	mov	r0, t0
	sub	r0, r1
	mov	t1, r2
add	t1, -2147483648
add	r0, 1
	jge	r7, t1, .LBB109_76
	jmp	.LBB109_67
.LBB109_67:
	mov	r7, r1
	add	r7, r0
	mov	t2, r7
add	t2, -2147483648
	jge	t1, t2, .LBB109_76
	jmp	.LBB109_68
.LBB109_68:
	mov	r6, r0
add	r6, -2147483648
	mov	t1, -2147483644
	add	r2, r0
	jl	r6, t1, .LBB109_73
	jmp	.LBB109_69
.LBB109_69:
	mov	t4, r7
	mov	t5, r2
	call	__mcasm_and_255
	mov	r6, rax
	mov	t1, r7
	add	t1, r2
	sub	t1, r6
	rem	t1, 4
	jnz	t1, .LBB109_74
	jmp	.LBB109_70
.LBB109_70:                             // %.preheader.i19.preheader
	mov	r2, 0
	sub	r2, r1
	mov	r6, r1
	add	r6, t0
	add	r4, r3
	add	r5, r3
	mov	r3, -2147483645
.LBB109_71:                             // %.preheader.i19
                                        // =>This Inner Loop Header: Depth=1
	mov	r0, r6
	add	r0, r2
add	r0, -3
	mov	r0, [r0]
	mov	r7, r5
	add	r7, t0
	mov	[r7], r0
add	r2, -4
	mov	r0, t0
	add	r0, r2
add	r4, -4
	mov	r7, r0
add	r7, -2147483647
add	r5, -4
	jg	r7, r3, .LBB109_71
	jmp	.LBB109_72
.LBB109_72:                             // %.loopexit9.i20.loopexit
add	r0, 1
	add	r1, r0
	add	r4, t0
	mov	r2, r4
	mov	r7, r1
.LBB109_73:                             // %.loopexit9.i20
	jz	r0, .LBB109_87
	jmp	.LBB109_74
.LBB109_74:                             // %.preheader227
add	r7, -1
add	r2, -1
.LBB109_75:                             // =>This Inner Loop Header: Depth=1
	mov	r1, [r7]
	mov	r3, [r2]
add	r0, -1
	rem	r1, 256
	div	r3, 256
	mul	r3, 256
	add	r3, r1
	mov	[r2], r3
add	r7, -1
add	r2, -1
	jz	r0, .LBB109_87
	jmp	.LBB109_75
.LBB109_76:
	mov	r4, r0
add	r4, -2147483648
	mov	r5, -2147483644
	jl	r4, r5, .LBB109_84
	jmp	.LBB109_77
.LBB109_77:
	mov	t4, r2
	mov	t5, r1
	call	__mcasm_and_255
	mov	r5, rax
	mov	r7, r2
	add	r7, r1
	sub	r7, r5
	rem	r7, 4
	jnz	r7, .LBB109_85
	jmp	.LBB109_78
.LBB109_78:
	mov	r5, -2147483632
	jl	r4, r5, .LBB109_80
	jmp	.LBB109_79
.LBB109_79:                             // %.preheader12.i.preheader
	add	r3, r6
	mov	r2, -2147483633
	mov	r4, r1
	jmp	.LBB109_82
.LBB109_80:                             // %.preheader237
	mov	r3, -2147483645
	mov	r4, r0
	jmp	.LBB109_83
.LBB109_81:
	add	r3, r1
	mov	r4, 3
	mov	r2, r3
	jg	r0, r4, .LBB109_80
	jmp	.LBB109_84
.LBB109_82:                             // %.preheader12.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r5, [r4]
	mov	r6, r4
	add	r6, r3
	mov	r7, r4
add	r7, 4
	mov	[r6], r5
	mov	r5, [r7]
	mov	r7, r6
add	r7, 4
	mov	[r7], r5
	mov	r5, r4
add	r5, 8
	mov	r5, [r5]
	mov	r7, r6
add	r7, 8
	mov	[r7], r5
add	r4, 12
	mov	r4, [r4]
	mov	r5, r0
add	r6, 12
add	r1, 16
	mov	[r6], r4
add	r5, 2147483632
add	r0, -16
	mov	r4, r1
	jg	r5, r2, .LBB109_82
	jmp	.LBB109_81
.LBB109_83:                             // =>This Inner Loop Header: Depth=1
	mov	r5, [r1]
add	r1, 4
	mov	[r2], r5
add	r0, -4
	mov	r5, r4
add	r5, 2147483644
add	r2, 4
	mov	r4, r0
	jg	r5, r3, .LBB109_83
	jmp	.LBB109_84
.LBB109_84:                             // %.loopexit11.i
	jz	r0, .LBB109_87
	jmp	.LBB109_85
.LBB109_85:                             // %.preheader232
	mov	r3, r2
.LBB109_86:                             // =>This Inner Loop Header: Depth=1
	mov	r4, [r1]
add	r0, -1
	mov	r5, [r2]
add	r1, 1
	rem	r4, 256
add	r3, 1
	div	r5, 256
	mul	r5, 256
	add	r5, r4
	mov	[r2], r5
	mov	r2, r3
	jnz	r0, .LBB109_86
	jmp	.LBB109_87
.LBB109_87:                             // %memmove.exit
	mov	x0, [rsp]
add	rsp, 4
	ret
// -- End function
// -- Begin function gcvt_fast
gcvt_fast:                              // @gcvt_fast
// %bb.0:
sub	rsp, 100
	mov	[rsp+96], x0
	mov	[rsp+92], x1
	mov	[rsp+88], x2
	mov	[rsp+84], x3
	mov	[rsp+80], x4
	mov	[rsp+76], x5
	mov	[rsp+72], x6
	mov	[rsp+68], x7
	mov	[rsp+64], x8
	mov	x0, r3
	mov	x1, r1
	mov	x2, r0
	jz	x0, .LBB110_102
	jmp	.LBB110_1
.LBB110_1:
	mov	r0, 0
	jg	r2, r0, .LBB110_3
	jmp	.LBB110_2
.LBB110_2:
	mov	r0, [x0]
	div	r0, 256
	mul	r0, 256
	mov	[x0], r0
	jmp	.LBB110_102
.LBB110_3:
	mov	x8, r2
	mov	r0, x2
	mov	r1, x1
	mov	r2, x2
	mov	r3, x1
	call	__unorddf2
	jz	rax, .LBB110_5
	jmp	.LBB110_4
.LBB110_4:
	mov	r0, [x0]
	div	r0, 256
	mul	r0, 256
add	r0, 110
	mov	[x0], r0
	mov	r0, x0
add	r0, 1
	mov	r1, [r0]
	div	r1, 256
	mul	r1, 256
add	r1, 97
	mov	[r0], r1
	mov	r0, x0
add	r0, 2
	mov	r1, [r0]
	div	r1, 256
	mul	r1, 256
add	r1, 110
	mov	[r0], r1
	mov	r0, x0
add	r0, 3
	mov	r1, [r0]
	div	r1, 256
	mul	r1, 256
	mov	[r0], r1
	jmp	.LBB110_102
.LBB110_5:
	mov	r0, x1
	div	r0, 1073741824
	div	r0, 2
	mul	r0, -2147483648
	mov	r1, x1
	sub	r1, r0
	mov	r2, -1
	mov	r3, 2146435071
	mov	x3, -1
	mov	r0, x2
	call	__gtdf2
	mov	r0, 1
	jl	rax, r0, .LBB110_9
	jmp	.LBB110_6
.LBB110_6:
	mov	r2, 0
	mov	r3, 0
	mov	r0, x2
	mov	r1, x1
	call	__ltdf2
	mov	r0, x0
	jg	rax, x3, .LBB110_8
	jmp	.LBB110_7
.LBB110_7:
	mov	r1, [x0]
	mov	r0, x0
add	r0, 1
	div	r1, 256
	mul	r1, 256
add	r1, 45
	mov	[x0], r1
.LBB110_8:
	mov	r1, [r0]
	div	r1, 256
	mul	r1, 256
add	r1, 105
	mov	[r0], r1
	mov	r1, r0
add	r1, 1
	mov	r2, [r1]
	div	r2, 256
	mul	r2, 256
add	r2, 110
	mov	[r1], r2
	mov	r1, r0
add	r1, 2
	mov	r2, [r1]
	div	r2, 256
	mul	r2, 256
add	r2, 102
	mov	[r1], r2
add	r0, 3
	mov	r1, [r0]
	div	r1, 256
	mul	r1, 256
	mov	[r0], r1
	jmp	.LBB110_102
.LBB110_9:
	mov	r2, 0
	mov	r3, 0
	mov	r0, x2
	mov	r1, x1
	call	__ltdf2
	mov	x6, x0
	jg	rax, x3, .LBB110_11
	jmp	.LBB110_10
.LBB110_10:
	mov	r0, [x0]
	mov	x6, x0
add	x6, 1
	div	r0, 256
	mul	r0, 256
add	r0, 45
	mov	[x0], r0
add	x1, -2147483648
.LBB110_11:
	mov	r2, 0
	mov	r3, 0
	mov	x3, 0
	mov	r0, x2
	mov	r1, x1
	call	__nedf2
	jnz	rax, .LBB110_13
	jmp	.LBB110_12
.LBB110_12:
	mov	r0, [x6]
	div	r0, 256
	mul	r0, 256
add	r0, 48
	mov	[x6], r0
add	x6, 1
	mov	r0, [x6]
	div	r0, 256
	mul	r0, 256
	mov	[x6], r0
	jmp	.LBB110_102
.LBB110_13:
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
	jl	rax, x3, .LBB110_43
	jmp	.LBB110_14
.LBB110_14:
	mov	r2, -4194304
	mov	r3, 1105199103
	mov	r0, x2
	mov	r1, x1
	call	__gtdf2
	mov	r0, 0
	jg	rax, r0, .LBB110_43
	jmp	.LBB110_15
.LBB110_15:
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
	jnz	rax, .LBB110_28
	jmp	.LBB110_16
.LBB110_16:
	mov	r0, x3
add	r0, -2147483648
	mov	r1, -2147483638
	jl	r0, r1, .LBB110_22
	jmp	.LBB110_17
.LBB110_17:                             // %.preheader38.preheader
	mov	r0, 0
	mov	r1, -2147483549
	mov	r2, x3
.LBB110_18:                             // %.preheader38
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
	jg	r5, r1, .LBB110_18
	jmp	.LBB110_19
.LBB110_19:
	jge	r0, x7, .LBB110_43
	jmp	.LBB110_20
.LBB110_20:
.LBB110_21:                             // %.preheader183
	mov	r0, 0
	mov	r1, -2147483639
	jmp	.LBB110_24
.LBB110_22:
	jnz	x3, .LBB110_21
	jmp	.LBB110_23
.LBB110_23:
	mov	r0, [x6]
	mov	r1, x6
add	r1, 1
	div	r0, 256
	mul	r0, 256
add	r0, 48
	mov	[x6], r0
	jmp	.LBB110_27
.LBB110_24:                             // =>This Inner Loop Header: Depth=1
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
	mov	r5, rsp
	add	r5, r4
	mov	r4, [r5]
add	r3, 48
add	r0, 1
	rem	r3, 256
	div	r4, 256
	mul	r4, 256
	add	r4, r3
	mov	r3, x3
add	r3, -2147483648
	mov	[r5], r4
	mov	x3, r2
	jg	r3, r1, .LBB110_24
	jmp	.LBB110_25
.LBB110_25:                             // %.preheader36.preheader
add	r0, -1
	mov	r2, 1
	mov	r1, x6
	mov	r3, r0
.LBB110_26:                             // %.preheader36
                                        // =>This Inner Loop Header: Depth=1
	mov	r4, rsp
	add	r4, r0
	mov	r4, [r4]
	mov	r5, [x6]
	rem	r4, 256
add	r1, 1
	div	r5, 256
	mul	r5, 256
	add	r5, r4
add	r3, -1
	mov	r4, r0
add	r4, 1
	mov	[x6], r5
	mov	r0, r3
	mov	x6, r1
	jg	r4, r2, .LBB110_26
	jmp	.LBB110_27
.LBB110_27:                             // %.loopexit37
	mov	r0, [r1]
	div	r0, 256
	mul	r0, 256
	mov	[r1], r0
	jmp	.LBB110_102
.LBB110_28:
	mov	r0, 1
	je	x8, r0, .LBB110_43
	jmp	.LBB110_29
.LBB110_29:
	mov	r2, -8388608
	mov	r3, 1104150527
	mov	r0, x2
	mov	r1, x1
	call	__ledf2
	mov	r0, 0
	jg	rax, r0, .LBB110_43
	jmp	.LBB110_30
.LBB110_30:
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
	jnz	rax, .LBB110_43
	jmp	.LBB110_31
.LBB110_31:
	mov	r0, x3
	rem	r0, 2
	jz	r0, .LBB110_43
	jmp	.LBB110_32
.LBB110_32:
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
	jl	r2, r3, .LBB110_35
	jmp	.LBB110_33
.LBB110_33:                             // %.preheader42.preheader
	mov	r2, -2147483549
	mov	r3, r0
.LBB110_34:                             // %.preheader42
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
	jg	r6, r2, .LBB110_34
	jmp	.LBB110_35
.LBB110_35:                             // %.loopexit43
	jge	r1, x7, .LBB110_43
	jmp	.LBB110_36
.LBB110_36:
add	x3, -2147483647
	mov	r1, -2147483645
	jl	x3, r1, .LBB110_38
	jmp	.LBB110_37
.LBB110_37:                             // %.preheader41.preheader
	mov	r1, 0
	mov	r2, -2147483639
	jmp	.LBB110_39
.LBB110_38:
	mov	r1, [x6]
	mov	r0, x6
add	r0, 1
	div	r1, 256
	mul	r1, 256
add	r1, 48
	mov	[x6], r1
	jmp	.LBB110_42
.LBB110_39:                             // %.preheader41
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
	mov	r6, rsp
	add	r6, r5
	mov	r5, [r6]
add	r4, 48
add	r1, 1
	rem	r4, 256
	div	r5, 256
	mul	r5, 256
	add	r5, r4
	mov	r4, r0
add	r4, -2147483648
	mov	[r6], r5
	mov	r0, r3
	jg	r4, r2, .LBB110_39
	jmp	.LBB110_40
.LBB110_40:                             // %.preheader39.preheader
add	r1, -1
	mov	r2, 1
	mov	r0, x6
	mov	r3, r1
.LBB110_41:                             // %.preheader39
                                        // =>This Inner Loop Header: Depth=1
	mov	r4, rsp
	add	r4, r1
	mov	r4, [r4]
	mov	r5, [x6]
	rem	r4, 256
add	r0, 1
	div	r5, 256
	mul	r5, 256
	add	r5, r4
add	r3, -1
	mov	r4, r1
add	r4, 1
	mov	[x6], r5
	mov	r1, r3
	mov	x6, r0
	jg	r4, r2, .LBB110_41
	jmp	.LBB110_42
.LBB110_42:                             // %.loopexit40
	mov	r1, [r0]
	mov	r2, r0
add	r2, 1
	div	r1, 256
	mul	r1, 256
add	r1, 46
	mov	[r0], r1
	mov	r1, [r2]
add	r0, 2
	div	r1, 256
	mul	r1, 256
add	r1, 53
	mov	[r2], r1
	mov	r1, [r0]
	div	r1, 256
	mul	r1, 256
	mov	[r0], r1
	jmp	.LBB110_102
.LBB110_43:
	mov	r2, 0
	mov	r3, 1076101120
	mov	x3, 0
	mov	r0, x2
	mov	r1, x1
	call	__gedf2
	jl	rax, x3, .LBB110_45
	jmp	.LBB110_44
.LBB110_44:                             // %.preheader34.preheader
	mov	x4, 0
	jmp	.LBB110_47
.LBB110_45:                             // %.loopexit35
	mov	r2, 0
	mov	r3, 1072693248
	mov	x4, 0
	mov	r0, x2
	mov	r1, x1
	call	__ltdf2
	mov	r0, -1
	jg	rax, r0, .LBB110_48
	jmp	.LBB110_46
.LBB110_46:                             // %.preheader32.preheader
	mov	x5, 0
	jmp	.LBB110_49
.LBB110_47:                             // %.preheader34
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
	jl	rax, x4, .LBB110_45
	jmp	.LBB110_47
.LBB110_48:                             // %.loopexit33
	mov	x5, x7
add	x5, 1
	jmp	.LBB110_50
.LBB110_49:                             // %.preheader32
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
	jl	rax, x5, .LBB110_49
	jmp	.LBB110_48
.LBB110_50:                             // =>This Inner Loop Header: Depth=1
	mov	r0, x2
	mov	r1, x1
	call	__fixdfsi
	mov	r0, rsp
	add	r0, x4
	mov	r1, [r0]
	mov	r2, rax
add	r2, 48
	rem	r2, 256
	div	r1, 256
	mul	r1, 256
	add	r1, r2
	mov	[r0], r1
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
	jne	x5, x4, .LBB110_50
	jmp	.LBB110_51
.LBB110_51:
	mov	x4, rsp
	add	x4, x7
	mov	r0, [x4]
	rem	r0, 256
	mul	r0, 16777216
	div	r0, 16777216
	mov	r2, 53
	mov	r1, x8
	jg	r0, r2, .LBB110_55
	jmp	.LBB110_52
.LBB110_52:
	jne	r0, r2, .LBB110_62
	jmp	.LBB110_53
.LBB110_53:
	mov	r2, -400107883
	mov	r3, 1041313291
	mov	r0, x2
	mov	r1, x1
	call	__gtdf2
	mov	r1, x8
	mov	r0, 0
	jg	rax, r0, .LBB110_55
	jmp	.LBB110_54
.LBB110_54:
add	x4, -1
	mov	r0, [x4]
	rem	r0, 256
	rem	r0, 2
	jz	r0, .LBB110_62
	jmp	.LBB110_55
.LBB110_55:                             // %.preheader172
	mov	r0, x7
add	r0, -1
	mov	r2, 57
	mov	r3, 1
.LBB110_56:                             // =>This Inner Loop Header: Depth=1
	mov	r4, rsp
	add	r4, r0
	mov	r4, [r4]
	rem	r4, 256
	jne	r4, r2, .LBB110_59
	jmp	.LBB110_57
.LBB110_57:                             //   in Loop: Header=BB110_56 Depth=1
	mov	r4, rsp
	add	r4, r0
	mov	r5, [r4]
	div	r5, 256
	mul	r5, 256
add	r5, 48
	mov	r6, r0
add	r0, -1
add	r6, 1
	mov	[r4], r5
	jg	r6, r3, .LBB110_56
	jmp	.LBB110_58
.LBB110_58:                             // %.preheader31.preheader
	mov	r0, 1
	mov	r2, x7
	jmp	.LBB110_60
.LBB110_59:
	mov	r2, rsp
	add	r2, r0
	mov	r0, [r2]
add	r4, 1
	rem	r4, 256
	div	r0, 256
	mul	r0, 256
	add	r0, r4
	mov	[r2], r0
	jmp	.LBB110_62
.LBB110_60:                             // %.preheader31
                                        // =>This Inner Loop Header: Depth=1
	mov	r3, r2
	mov	r4, rsp
	add	r4, r3
	mov	r5, r4
add	r5, -1
	mov	r5, [r5]
	mov	r6, [r4]
	rem	r5, 256
	div	r6, 256
	mul	r6, 256
	add	r6, r5
	mov	[r4], r6
add	r2, -1
	jg	r3, r0, .LBB110_60
	jmp	.LBB110_61
.LBB110_61:
	mov	r0, [rsp]
	div	r0, 256
	mul	r0, 256
add	r0, 49
	mov	[rsp], r0
add	x3, 1
.LBB110_62:
	mov	r2, 1
	mov	r0, x7
	je	r1, r2, .LBB110_68
	jmp	.LBB110_63
.LBB110_63:                             // %.preheader29.preheader
	mov	r1, x7
add	r1, -1
	mov	r2, 48
	mov	r3, 2
.LBB110_64:                             // %.preheader29
                                        // =>This Inner Loop Header: Depth=1
	mov	r0, rsp
	add	r0, r1
	mov	r0, [r0]
	rem	r0, 256
	jne	r0, r2, .LBB110_66
	jmp	.LBB110_65
.LBB110_65:                             //   in Loop: Header=BB110_64 Depth=1
	mov	r4, r1
add	r1, -1
add	r4, 1
	mov	r0, 1
	jg	r4, r3, .LBB110_64
	jmp	.LBB110_68
.LBB110_66:
	mov	r0, r1
	mov	r2, -4
add	r0, 1
	jl	x3, r2, .LBB110_71
	jmp	.LBB110_67
.LBB110_67:
	jge	x3, x7, .LBB110_71
	jmp	.LBB110_85
.LBB110_68:                             // %.loopexit30
	mov	r1, -4
	jl	x3, r1, .LBB110_70
	jmp	.LBB110_69
.LBB110_69:                             // %.loopexit30
	jl	x3, x7, .LBB110_85
	jmp	.LBB110_70
.LBB110_70:
	mov	r0, [rsp]
	mov	r1, [x6]
	rem	r0, 256
	mov	r2, x6
add	r2, 1
	div	r1, 256
	mul	r1, 256
	add	r1, r0
	mov	[x6], r1
	mov	x6, r2
	jmp	.LBB110_75
.LBB110_71:
	mov	r2, [rsp]
	mov	r3, [x6]
	rem	r2, 256
	mov	r4, x6
add	r4, 1
	div	r3, 256
	mul	r3, 256
	add	r3, r2
	mov	[x6], r3
	mov	r2, [r4]
add	x6, 2
	div	r2, 256
	mul	r2, 256
add	r2, 46
	mov	r3, 2
	mov	[r4], r2
	jl	r0, r3, .LBB110_75
	jmp	.LBB110_72
.LBB110_72:                             // %.preheader27.preheader
	mov	r0, 0
	mov	r2, rsp
add	r2, 1
.LBB110_73:                             // %.preheader27
                                        // =>This Inner Loop Header: Depth=1
	mov	r3, x6
	add	r3, r0
	mov	r4, r2
	add	r4, r0
	mov	r4, [r4]
	mov	r5, [r3]
	rem	r4, 256
	div	r5, 256
	mul	r5, 256
	add	r5, r4
add	r0, 1
	mov	[r3], r5
	jne	r1, r0, .LBB110_73
	jmp	.LBB110_74
.LBB110_74:                             // %.loopexit28.loopexit
	add	x6, r0
.LBB110_75:                             // %.loopexit28
	mov	r0, [x6]
	div	r0, 256
	mul	r0, 256
add	r0, 101
	mov	[x6], r0
	inline execute store success score r0 vm_regs unless score x3 vm_regs matches 0..
	mul	r0, 2
	mov	r1, -1
add	r0, 43
	jg	x3, r1, .LBB110_77
	jmp	.LBB110_76
.LBB110_76:
	mov	r1, 0
	sub	r1, x3
	mov	x3, r1
.LBB110_77:
	mov	r1, x6
add	r1, 1
	mov	r2, [r1]
	rem	r0, 256
	div	r2, 256
	mul	r2, 256
	add	r2, r0
	mov	r0, 10
	mov	[r1], r2
	jl	x3, r0, .LBB110_79
	jmp	.LBB110_78
.LBB110_78:                             // %.preheader.preheader
	mov	r0, x6
add	r0, 2
	mov	r2, 0
	mov	r1, 99
	mov	r3, x3
	jmp	.LBB110_80
.LBB110_79:
	mov	r1, x6
add	x6, 2
	mov	r0, [x6]
add	r1, 3
	div	r0, 256
	mul	r0, 256
add	r0, 48
	mov	[x6], r0
	jmp	.LBB110_84
.LBB110_80:                             // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r4, r3
	div	r3, 2
	mov	r5, r3
	div	r5, 1073741824
	mul	r5, -2147483648
	sub	r3, r5
	div	r3, 10
	mov	r5, x6
	mov	r6, r3
	mul	r6, 2
	mul	r3, 20
	mov	r7, r4
	sub	r7, r3
add	r7, -2147483648
	inline execute store success score r3 vm_regs if score r7 vm_regs matches -2147483638..
	add	r3, r6
	add	r5, r2
	mov	r6, r3
	rem	r6, 10
add	r5, 2
	mov	r7, r6
	div	r7, 16
	rem	r7, 4
	mul	r7, 16
	mov	t0, [r5]
	sub	r6, r7
add	r6, 48
	rem	r6, 256
	div	t0, 256
	mul	t0, 256
	add	t0, r6
	mov	[r5], t0
add	r2, 1
	jg	r4, r1, .LBB110_80
	jmp	.LBB110_81
.LBB110_81:
	add	x6, r2
add	r2, 1
	mov	r1, x6
	mov	r3, 3
add	r1, 2
	jl	r2, r3, .LBB110_84
	jmp	.LBB110_82
.LBB110_82:
	mov	r2, r0
	mov	r3, x6
.LBB110_83:                             // =>This Inner Loop Header: Depth=1
	mov	r4, x6
add	r4, 1
	mov	r5, [r0]
	mov	r6, [r4]
	mov	r7, r5
	rem	r6, 256
	div	r5, 256
	mul	r5, 256
	add	r5, r6
	mov	[r0], r5
	mov	r5, [r4]
	mov	r6, x6
	rem	r7, 256
add	r2, 1
	div	r5, 256
	mul	r5, 256
	add	r5, r7
add	r3, -1
add	r6, -2147483648
	mov	r7, r0
add	r7, -2147483647
	mov	[r4], r5
	mov	x6, r3
	mov	r0, r2
	jl	r7, r6, .LBB110_83
	jmp	.LBB110_84
.LBB110_84:                             // %.loopexit
	mov	r0, x3
	div	r0, 2
	mov	r2, r0
	div	r2, 1073741824
	mul	r2, -2147483648
	sub	r0, r2
	div	r0, 10
	mul	r0, 20
	sub	x3, r0
	mov	r0, x3
add	r0, -2147483648
	mov	r2, [r1]
	inline execute store success score r0 vm_regs if score r0 vm_regs matches -2147483638..
	mul	r0, 10
	sub	x3, r0
	div	r2, 256
	mul	r2, 256
	add	r2, x3
add	r2, 48
	mov	[r1], r2
add	r1, 1
	jmp	.LBB110_101
.LBB110_85:
	mov	r3, 0
	jl	x3, r3, .LBB110_93
	jmp	.LBB110_86
.LBB110_86:                             // %.preheader136.preheader
.LBB110_87:                             // %.preheader136
                                        // =>This Inner Loop Header: Depth=1
	mov	r2, r3
	mov	r3, 48
	jge	r2, r0, .LBB110_89
	jmp	.LBB110_88
.LBB110_88:                             //   in Loop: Header=BB110_87 Depth=1
	mov	r1, rsp
	add	r1, r2
	mov	r3, [r1]
	rem	r3, 256
.LBB110_89:                             //   in Loop: Header=BB110_87 Depth=1
	mov	r4, [x6]
	mov	r1, x6
add	r1, 1
	rem	r3, 256
	div	r4, 256
	mul	r4, 256
	add	r4, r3
	mov	[x6], r4
	mov	r3, r2
add	r3, 1
	mov	x6, r1
	jne	r2, x3, .LBB110_87
	jmp	.LBB110_90
.LBB110_90:
	mov	r2, x3
add	r2, 1
	jle	r0, r2, .LBB110_101
	jmp	.LBB110_91
.LBB110_91:
	mov	r2, [r1]
	div	r2, 256
	mul	r2, 256
add	r2, 46
	mov	[r1], r2
	sub	r0, x3
	mov	r2, rsp
	add	r2, x3
	mov	r3, 1
.LBB110_92:                             // =>This Inner Loop Header: Depth=1
	mov	r4, r1
	add	r4, r3
	mov	r5, r2
	add	r5, r3
	mov	r5, [r5]
	mov	r6, [r4]
	rem	r5, 256
	div	r6, 256
	mul	r6, 256
	add	r6, r5
add	r3, 1
	mov	[r4], r6
	je	r0, r3, .LBB110_100
	jmp	.LBB110_92
.LBB110_93:
	mov	r1, [x6]
	mov	r3, x6
add	r3, 1
	div	r1, 256
	mul	r1, 256
add	r1, 48
	mov	[x6], r1
	mov	r4, [r3]
	mov	r1, x6
add	r1, 2
	div	r4, 256
	mul	r4, 256
add	r4, 46
	mov	r2, -1
	mov	[r3], r4
	je	x3, r2, .LBB110_96
	jmp	.LBB110_94
.LBB110_94:                             // %.preheader25.preheader
	mov	r1, 2
	jmp	.LBB110_98
.LBB110_95:                             // %.loopexit26.loopexit
	add	x6, r1
	mov	r1, x6
.LBB110_96:                             // %.loopexit26
	mov	r2, 1
	jl	r0, r2, .LBB110_101
	jmp	.LBB110_97
.LBB110_97:                             // %.preheader23.preheader
	mov	r2, rsp
	mov	r3, r1
	jmp	.LBB110_99
.LBB110_98:                             // %.preheader25
                                        // =>This Inner Loop Header: Depth=1
	mov	r3, x6
	add	r3, r1
	mov	r4, [r3]
	div	r4, 256
	mul	r4, 256
add	r4, 48
	mov	[r3], r4
	mov	r3, r1
add	r3, -1
	mov	t4, r3
	mov	t5, x3
	call	__mcasm_and_255
	mov	r4, rax
	add	r3, x3
	add	r4, r4
	sub	r3, r4
add	r1, 1
	je	r3, r2, .LBB110_95
	jmp	.LBB110_98
.LBB110_99:                             // %.preheader23
                                        // =>This Inner Loop Header: Depth=1
	mov	r4, [r2]
	mov	r5, [r3]
	rem	r4, 256
add	r1, 1
	div	r5, 256
	mul	r5, 256
	add	r5, r4
	mov	[r3], r5
add	r0, -1
add	r2, 1
	mov	r3, r1
	jz	r0, .LBB110_101
	jmp	.LBB110_99
.LBB110_100:                            // %.loopexit22.loopexit
	add	r1, r3
.LBB110_101:                            // %.loopexit22
	mov	r0, [r1]
	div	r0, 256
	mul	r0, 256
	mov	[r1], r0
.LBB110_102:
	mov	rax, x0
	mov	x8, [rsp+64]
	mov	x7, [rsp+68]
	mov	x6, [rsp+72]
	mov	x5, [rsp+76]
	mov	x4, [rsp+80]
	mov	x3, [rsp+84]
	mov	x2, [rsp+88]
	mov	x1, [rsp+92]
	mov	x0, [rsp+96]
add	rsp, 100
	ret
// -- End function
// -- Begin function itoa
itoa:                                   // @itoa
// %bb.0:
sub	rsp, 16
	mov	r3, r2
add	r3, 2147483611
	mov	r4, 2147483612
	mov	rax, r1
	jg	r3, r4, .LBB111_2
	jmp	.LBB111_1
.LBB111_1:
	mov	r0, [rax]
	div	r0, 256
	mul	r0, 256
	mov	[rax], r0
	mov	rax, 0
	jmp	.LBB111_20
.LBB111_2:
	mov	r1, -1
	jg	r0, r1, .LBB111_5
	jmp	.LBB111_3
.LBB111_3:
	mov	r1, 10
	jne	r2, r1, .LBB111_5
	jmp	.LBB111_4
.LBB111_4:
	mov	r1, [rax]
	div	r1, 256
	mul	r1, 256
add	r1, 45
	mov	[rax], r1
	mov	r2, 0
	sub	r2, r0
	mov	r1, 1
	mov	r0, r2
	jmp	.LBB111_7
.LBB111_5:
	mov	r3, 10
	mov	r1, 0
	je	r2, r3, .LBB111_7
	jmp	.LBB111_6
.LBB111_6:                              // %.preheader8.preheader
	mov	r3, r2
	div	r3, 1073741824
	div	r3, 2
add	r3, 1
	mov	r4, r2
add	r4, -2147483648
	mov	r5, mcasm_static_4fffc39905d4019b822770c7f556f4fa
	jmp	.LBB111_16
.LBB111_7:
	mov	r2, rsp
add	r2, 15
	mov	r3, [r2]
	div	r3, 256
	mul	r3, 256
	mov	r4, r0
add	r4, -2147483648
	mov	r5, -2147483548
	mov	[r2], r3
	jl	r4, r5, .LBB111_10
	jmp	.LBB111_8
.LBB111_8:                              // %.preheader.preheader
	mov	r3, mcasm_static_76a14052bf9006dda5ae652fea85a995
	mov	r4, -2147473649
	mov	r5, r0
.LBB111_9:                              // %.preheader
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
	mov	r7, [r7]
	mov	t0, r2
add	t0, -1
	mov	t1, [t0]
	mov	r6, [r6]
	rem	r7, 256
	div	t1, 256
	mul	t1, 256
	add	t1, r7
	mov	[t0], t1
add	r2, -2
	mov	r7, [r2]
	rem	r6, 256
	div	r7, 256
	mul	r7, 256
	add	r7, r6
	mov	r6, r5
add	r6, -2147483648
	mov	[r2], r7
	mov	r5, r0
	jg	r6, r4, .LBB111_9
	jmp	.LBB111_10
.LBB111_10:                             // %.loopexit5
	mov	r3, 9
	add	r1, rax
	jg	r0, r3, .LBB111_12
	jmp	.LBB111_11
.LBB111_11:
	mov	r3, r0
	div	r3, 16
	rem	r3, 4
	mul	r3, 16
	sub	r0, r3
	mov	r3, r2
add	r3, -1
	mov	r4, [r3]
add	r0, 48
	mov	r5, r0
	rem	r5, 256
	div	r4, 256
	mul	r4, 256
	add	r4, r5
	mov	[r3], r4
	mov	r4, -1
	mov	r3, r0
	jmp	.LBB111_13
.LBB111_12:
	mov	r4, r2
	mov	r3, r0
	mul	r3, 2
	mov	r5, mcasm_static_76a14052bf9006dda5ae652fea85a995
	add	r5, r3
add	r4, -1
	mov	r3, r5
add	r3, 1
	mov	r6, [r3]
	mov	r7, [r4]
	mov	r3, [r5]
	rem	r6, 256
	div	r7, 256
	mul	r7, 256
	add	r7, r6
	mov	[r4], r7
	mov	r4, r2
add	r4, -2
	mov	r5, [r4]
	rem	r3, 256
	div	r5, 256
	mul	r5, 256
	add	r5, r3
	mov	[r4], r5
	mov	r4, -2
	mov	r6, 100
	mov	r5, 0
	je	r0, r6, .LBB111_15
	jmp	.LBB111_13
.LBB111_13:
	add	r4, r2
add	r4, 1
	mov	r5, 0
.LBB111_14:                             // =>This Inner Loop Header: Depth=1
	mov	r0, r1
	add	r0, r5
	mov	r2, [r0]
	rem	r3, 256
	div	r2, 256
	mul	r2, 256
	add	r2, r3
	mov	[r0], r2
	mov	r0, r4
	add	r0, r5
	mov	r3, [r0]
	rem	r3, 256
add	r5, 1
	jnz	r3, .LBB111_14
	jmp	.LBB111_15
.LBB111_15:                             // %.loopexit
	add	r1, r5
	mov	r0, [r1]
	div	r0, 256
	mul	r0, 256
	mov	[r1], r0
	jmp	.LBB111_20
.LBB111_16:                             // %.preheader8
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
	mov	r6, [r6]
	mov	t0, rax
	add	t0, r1
	mov	t1, [t0]
	mov	t2, r0
	mov	r0, r7
	rem	r6, 256
add	r1, 1
	div	t1, 256
	mul	t1, 256
	add	t1, r6
add	t2, -2147483648
	mov	[t0], t1
	jle	r4, t2, .LBB111_16
	jmp	.LBB111_17
.LBB111_17:
	mov	r0, rax
	add	r0, r1
	mov	r2, [r0]
	div	r2, 256
	mul	r2, 256
	mov	r3, 1
	mov	[r0], r2
	je	r1, r3, .LBB111_20
	jmp	.LBB111_18
.LBB111_18:                             // %.preheader6.preheader
add	r1, -1
	mov	r0, 0
.LBB111_19:                             // %.preheader6
                                        // =>This Inner Loop Header: Depth=1
	mov	r2, rax
	add	r2, r0
	mov	r3, [r2]
	mov	r4, rax
	add	r4, r1
	mov	r5, [r4]
	mov	r6, r3
	rem	r5, 256
	div	r3, 256
	mul	r3, 256
	add	r3, r5
	mov	[r2], r3
	mov	r2, [r4]
	rem	r6, 256
	div	r2, 256
	mul	r2, 256
	add	r2, r6
add	r0, 1
add	r1, -1
	mov	[r4], r2
	jl	r0, r1, .LBB111_19
	jmp	.LBB111_20
.LBB111_20:                             // %.loopexit7
add	rsp, 16
	ret
// -- End function
// -- Begin function labs
labs:                                   // @labs
// %bb.0:
	mov	r1, -1
	mov	rax, r0
	jg	rax, r1, .LBB112_2
	jmp	.LBB112_1
.LBB112_1:
	mov	r0, 0
	sub	r0, rax
	mov	rax, r0
.LBB112_2:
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
	je	r2, r3, .LBB114_2
	jmp	.LBB114_1
.LBB114_1:
	mov	[r1], 1296125004
	mov	r1, 131073
	mov	[r1], 131075
	mov	r1, 131074
	mov	[r1], 0
	mov	r1, r0
add	r1, -1
add	r0, -2147483647
	inline execute store success score r0 vm_regs unless score r0 vm_regs matches ..-2147483646
	mul	r0, r1
add	r0, 2
	jmp	.LBB114_17
.LBB114_2:
	mov	r1, 131074
	mov	r4, [r1]
	mov	r1, r0
add	r1, -1
add	r0, -2147483647
	inline execute store success score r0 vm_regs unless score r0 vm_regs matches ..-2147483646
	mul	r0, r1
add	r0, 2
	jz	r4, .LBB114_17
	jmp	.LBB114_3
.LBB114_3:                              // %.preheader.preheader
	mov	r7, 0
	mov	r6, r0
add	r6, -2147483648
.LBB114_4:                              // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r3, r4
	mov	r5, [r3]
	mov	r1, r3
add	r1, 1
	mov	r4, [r1]
	mov	t0, r5
add	t0, -2147483648
	mov	r2, r7
	jl	t0, r6, .LBB114_12
	jmp	.LBB114_5
.LBB114_5:
	mov	r6, r0
add	r6, -2147483646
	jge	t0, r6, .LBB114_9
	jmp	.LBB114_6
.LBB114_6:
	jnz	r2, .LBB114_8
	jmp	.LBB114_7
.LBB114_7:
	mov	r0, 131074
	mov	[r0], r4
	mov	rax, r1
	jmp	.LBB114_20
.LBB114_8:
add	r2, 1
	mov	[r2], r4
	mov	rax, r1
	jmp	.LBB114_20
.LBB114_9:
	mov	r6, r3
	add	r6, r0
	sub	r5, r0
	mov	[r6], r5
	mov	r5, r6
add	r5, 1
	mov	[r5], r4
	mov	[r3], r0
	jnz	r2, .LBB114_11
	jmp	.LBB114_10
.LBB114_10:
	mov	r0, 131074
	mov	[r0], r6
	mov	rax, r1
	jmp	.LBB114_20
.LBB114_11:
add	r2, 1
	mov	[r2], r6
	mov	rax, r1
	jmp	.LBB114_20
.LBB114_12:                             //   in Loop: Header=BB114_4 Depth=1
	mov	r7, r3
	jnz	r4, .LBB114_4
	jmp	.LBB114_13
.LBB114_13:
	mov	r4, 131073
	mov	r4, [r4]
	mov	r6, r5
	add	r6, r3
	jne	r4, r6, .LBB114_17
	jmp	.LBB114_14
.LBB114_14:
	mov	r6, r4
add	r6, 2139095039
	mov	r7, 2139226114
	mov	rax, 0
	jl	r6, r7, .LBB114_20
	jmp	.LBB114_15
.LBB114_15:
	mov	r6, r0
	sub	r6, r5
	mov	r5, 8388608
	sub	r5, r4
add	r5, -2147483648
add	r6, -2147483648
	jg	r6, r5, .LBB114_20
	jmp	.LBB114_16
.LBB114_16:
	inline execute store success score r4 vm_regs if score r2 vm_regs matches 0
	mov	r5, 131073
	mov	r6, 131073
	sub	r6, r2
add	r2, 1
	mul	r6, r4
	add	r6, r2
	mov	[r6], 0
	mov	r2, r3
	add	r2, r0
	mov	[r5], r2
	mov	[r3], r0
	mov	rax, r1
	jmp	.LBB114_20
.LBB114_17:
	mov	r1, 131073
	mov	r1, [r1]
	mov	r2, r1
add	r2, 2139095039
	mov	r3, 2139226114
	mov	rax, 0
	jl	r2, r3, .LBB114_20
	jmp	.LBB114_18
.LBB114_18:
	mov	r2, 8388608
	sub	r2, r1
add	r2, -2147483648
	mov	r3, r0
add	r3, -2147483648
	jg	r3, r2, .LBB114_20
	jmp	.LBB114_19
.LBB114_19:
	mov	r2, r1
	add	r2, r0
	mov	r3, 131073
	mov	[r3], r2
	mov	[r1], r0
add	r1, 1
	mov	rax, r1
.LBB114_20:
	ret
// -- End function
// -- Begin function free
free:                                   // @free
// %bb.0:
	jz	r0, .LBB115_18
	jmp	.LBB115_1
.LBB115_1:
	mov	r1, 131072
	mov	r2, [r1]
	mov	r3, 1296125004
	je	r2, r3, .LBB115_3
	jmp	.LBB115_2
.LBB115_2:
	mov	[r1], 1296125004
	mov	r1, 131073
	mov	[r1], 131075
	mov	r1, 131074
	mov	[r1], 0
	mov	r1, r0
add	r1, -1
	mov	r4, [r1]
	mov	r5, 0
	mov	r2, 0
	mov	r3, 0
	jmp	.LBB115_8
.LBB115_3:
	mov	r1, 131074
	mov	r2, [r1]
	mov	r1, r0
add	r1, -1
	mov	r4, [r1]
	inline execute store success score r3 vm_regs unless score r2 vm_regs matches 0
	mov	r5, 0
	jz	r2, .LBB115_8
	jmp	.LBB115_4
.LBB115_4:
	jge	r2, r1, .LBB115_8
	jmp	.LBB115_5
.LBB115_5:                              // %.preheader.preheader
.LBB115_6:                              // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r5, r2
add	r2, 1
	mov	r2, [r2]
	inline execute store success score r3 vm_regs unless score r2 vm_regs matches 0
	jz	r2, .LBB115_8
	jmp	.LBB115_7
.LBB115_7:                              // %.preheader
                                        //   in Loop: Header=BB115_6 Depth=1
	jl	r2, r1, .LBB115_6
	jmp	.LBB115_8
.LBB115_8:                              // %.loopexit
	jne	r2, r1, .LBB115_10
	jmp	.LBB115_9
.LBB115_9:
	call	abort
.LBB115_10:
	mov	r6, 131074
	jz	r5, .LBB115_14
	jmp	.LBB115_11
.LBB115_11:
	mov	r6, [r5]
	mov	r7, r6
	add	r7, r5
	jne	r7, r1, .LBB115_13
	jmp	.LBB115_12
.LBB115_12:
	add	r6, r4
	mov	[r5], r6
	mov	r1, r5
	jmp	.LBB115_15
.LBB115_13:
add	r5, 1
	mov	r6, r5
.LBB115_14:
	mov	[r6], r1
	mov	[r0], r2
.LBB115_15:
	rem	r3, 2
	jz	r3, .LBB115_18
	jmp	.LBB115_16
.LBB115_16:
	mov	r0, [r1]
	mov	r3, r0
	add	r3, r1
	jne	r3, r2, .LBB115_18
	jmp	.LBB115_17
.LBB115_17:
	add	r0, [r2]
	mov	[r1], r0
add	r2, 1
	mov	r0, [r2]
add	r1, 1
	mov	[r1], r0
.LBB115_18:
	ret
// -- End function
// -- Begin function realloc
realloc:                                // @realloc
// %bb.0:
sub	rsp, 16
	mov	[rsp+12], x0
	mov	[rsp+8], x1
	mov	[rsp+4], x2
	mov	[rsp], x3
	jnz	r0, .LBB116_2
	jmp	.LBB116_1
.LBB116_1:
	mov	r0, r1
	call	malloc
	jmp	.LBB116_92
.LBB116_2:
	mov	r2, 131072
	mov	r2, [r2]
	jnz	r1, .LBB116_20
	jmp	.LBB116_3
.LBB116_3:
	mov	r1, 1296125004
	je	r2, r1, .LBB116_5
	jmp	.LBB116_4
.LBB116_4:
	mov	r1, 131072
	mov	[r1], 1296125004
	mov	r1, 131073
	mov	[r1], 131075
	mov	r1, 131074
	mov	[r1], 0
	mov	r1, r0
add	r1, -1
	mov	r4, [r1]
	mov	r5, 0
	mov	r2, 0
	mov	r3, 0
	jmp	.LBB116_10
.LBB116_5:
	mov	r1, 131074
	mov	r2, [r1]
	mov	r1, r0
add	r1, -1
	mov	r4, [r1]
	inline execute store success score r3 vm_regs unless score r2 vm_regs matches 0
	mov	r5, 0
	jz	r2, .LBB116_10
	jmp	.LBB116_6
.LBB116_6:
	jge	r2, r1, .LBB116_10
	jmp	.LBB116_7
.LBB116_7:                              // %.preheader.preheader
.LBB116_8:                              // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r5, r2
add	r2, 1
	mov	r2, [r2]
	inline execute store success score r3 vm_regs unless score r2 vm_regs matches 0
	jz	r2, .LBB116_10
	jmp	.LBB116_9
.LBB116_9:                              // %.preheader
                                        //   in Loop: Header=BB116_8 Depth=1
	jl	r2, r1, .LBB116_8
	jmp	.LBB116_10
.LBB116_10:                             // %.loopexit
	jne	r2, r1, .LBB116_12
	jmp	.LBB116_11
.LBB116_11:
	call	abort
.LBB116_12:
	mov	r6, 131074
	jz	r5, .LBB116_16
	jmp	.LBB116_13
.LBB116_13:
	mov	r6, [r5]
	mov	r7, r6
	add	r7, r5
	jne	r7, r1, .LBB116_15
	jmp	.LBB116_14
.LBB116_14:
	add	r6, r4
	mov	[r5], r6
	mov	r1, r5
	jmp	.LBB116_17
.LBB116_15:
add	r5, 1
	mov	r6, r5
.LBB116_16:
	mov	[r6], r1
	mov	[r0], r2
.LBB116_17:
	rem	r3, 2
	mov	rax, 0
	jz	r3, .LBB116_92
	jmp	.LBB116_18
.LBB116_18:
	mov	r0, [r1]
	mov	r3, r0
	add	r3, r1
	jne	r3, r2, .LBB116_92
	jmp	.LBB116_19
.LBB116_19:
	add	r0, [r2]
	mov	[r1], r0
add	r2, 1
	mov	r0, [r2]
add	r1, 1
	mov	[r1], r0
	jmp	.LBB116_92
.LBB116_20:
	mov	r3, 1296125004
	je	r2, r3, .LBB116_22
	jmp	.LBB116_21
.LBB116_21:
	mov	r2, 131072
	mov	[r2], 1296125004
	mov	r2, 131073
	mov	[r2], 131075
	mov	r2, 131074
	mov	[r2], 0
.LBB116_22:
	mov	x0, r0
add	x0, -1
	mov	x1, [x0]
	mov	r2, r1
add	r2, -1
	mov	r3, r1
add	r3, -2147483647
	inline execute store success score r3 vm_regs unless score r3 vm_regs matches ..-2147483646
	mul	r3, r2
	mov	r2, r3
add	r3, -2147483646
	mov	r4, x1
add	r4, -2147483648
add	r2, 2
	jge	r4, r3, .LBB116_73
	jmp	.LBB116_23
.LBB116_23:
	mov	r3, 131073
	mov	r4, [r3]
	mov	r5, x1
	add	r5, x0
	mov	r3, r2
	sub	r3, x1
	je	r5, r4, .LBB116_27
	jmp	.LBB116_24
.LBB116_24:
	mov	r4, 131074
	mov	r6, [r4]
	mov	r4, 0
	jz	r6, .LBB116_32
	jmp	.LBB116_25
.LBB116_25:
	jge	r6, r5, .LBB116_32
	jmp	.LBB116_26
.LBB116_26:                             // %.preheader28.preheader
	jmp	.LBB116_30
.LBB116_27:
	mov	r4, r5
add	r4, 2139095039
	mov	r6, 2139226114
	jl	r4, r6, .LBB116_39
	jmp	.LBB116_28
.LBB116_28:
	mov	r4, 8388608
	sub	r4, r5
add	r4, -2147483648
add	r3, -2147483648
	jg	r3, r4, .LBB116_39
	jmp	.LBB116_29
.LBB116_29:
	mov	r1, r2
	add	r1, x0
	mov	r3, 131073
	mov	[r3], r1
	mov	[x0], r2
	mov	rax, r0
	jmp	.LBB116_92
.LBB116_30:                             // %.preheader28
                                        // =>This Inner Loop Header: Depth=1
	mov	r4, r6
add	r6, 1
	mov	r6, [r6]
	jz	r6, .LBB116_32
	jmp	.LBB116_31
.LBB116_31:                             // %.preheader28
                                        //   in Loop: Header=BB116_30 Depth=1
	jl	r6, r5, .LBB116_30
	jmp	.LBB116_32
.LBB116_32:                             // %.loopexit29
	jne	r6, r5, .LBB116_39
	jmp	.LBB116_33
.LBB116_33:
	mov	r5, [r5]
	mov	r7, r3
add	r7, -2147483648
	mov	r6, r5
add	r6, -2147483648
	jl	r6, r7, .LBB116_39
	jmp	.LBB116_34
.LBB116_34:
	mov	r1, x1
	add	r1, r0
	mov	r1, [r1]
	mov	r7, r3
add	r7, -2147483646
	jge	r6, r7, .LBB116_38
	jmp	.LBB116_35
.LBB116_35:
	add	r5, x1
	mov	[x0], r5
	jnz	r4, .LBB116_37
	jmp	.LBB116_36
.LBB116_36:
	mov	r2, 131074
	mov	[r2], r1
	mov	rax, r0
	jmp	.LBB116_92
.LBB116_37:
add	r4, 1
	mov	[r4], r1
	mov	rax, r0
	jmp	.LBB116_92
.LBB116_38:
	mov	r6, r2
	add	r6, x0
	sub	r5, r3
	mov	[r6], r5
	mov	r3, r2
	add	r3, r0
	mov	[r3], r1
	inline execute store success score r1 vm_regs if score r4 vm_regs matches 0
	mov	r3, 131073
	sub	r3, r4
add	r4, 1
	mul	r3, r1
	add	r3, r4
	mov	[r3], r6
	mov	[x0], r2
	mov	rax, r0
	jmp	.LBB116_92
.LBB116_39:
	mov	x3, r0
	mov	x2, r1
	mov	r0, r1
	call	malloc
	mov	r1, x3
	mov	r0, rax
	mov	rax, 0
	jz	r0, .LBB116_92
	jmp	.LBB116_40
.LBB116_40:
	mov	r2, x2
add	r2, -2147483648
	mov	r3, x1
add	r3, 2147483647
	inline execute store success score r2 vm_regs if score r3 vm_regs < r2 vm_regs
	sub	x1, x2
add	x1, -1
	mul	x1, r2
	add	x1, x2
	mov	r2, x1
add	r2, -2147483648
	mov	r5, -2147483632
	mov	rax, r0
	mov	r3, r1
	mov	r4, rax
	jl	r2, r5, .LBB116_53
	jmp	.LBB116_41
.LBB116_41:
	mov	r4, r0
	rem	r4, 4
	mov	r3, 8
	sub	r3, r4
	mov	r2, 0
	mov	r6, r1
.LBB116_42:                             // =>This Inner Loop Header: Depth=1
	mov	r5, r0
	add	r5, r2
	mov	r7, r1
	add	r7, r2
	mov	r7, [r7]
	mov	t0, [r5]
	rem	r7, 256
	div	t0, 256
	mul	t0, 256
	add	t0, r7
	mov	[r5], t0
add	r2, 1
add	r6, 1
	jne	r3, r2, .LBB116_42
	jmp	.LBB116_43
.LBB116_43:
	mov	r3, r1
	add	r3, r2
	add	x1, r4
	mov	r4, r3
	rem	r4, 4
add	x1, -8
	jnz	r4, .LBB116_50
	jmp	.LBB116_44
.LBB116_44:
	mov	r4, r0
	mov	r5, x1
add	r5, -2147483648
	mov	r6, -2147483632
	add	r4, r2
	jl	r5, r6, .LBB116_46
	jmp	.LBB116_45
.LBB116_45:                             // %.preheader.i.preheader
	add	r0, r2
	add	r2, r1
	mov	r3, 0
	mov	r4, -2147483633
	jmp	.LBB116_48
.LBB116_46:                             // %.preheader161
	mov	r0, -2147483645
	mov	r2, x1
	jmp	.LBB116_49
.LBB116_47:
	add	r0, r3
	add	r2, r3
	mov	r5, 3
	mov	r4, r0
	mov	r3, r2
	jg	x1, r5, .LBB116_46
	jmp	.LBB116_53
.LBB116_48:                             // %.preheader.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r5, r2
	add	r5, r3
	mov	r6, [r5]
	mov	r7, r0
	add	r7, r3
	mov	[r7], r6
	mov	r6, r5
add	r6, 4
	mov	r6, [r6]
	mov	t0, r7
add	t0, 4
	mov	[t0], r6
	mov	r6, r5
add	r6, 8
	mov	r6, [r6]
	mov	t0, r7
add	t0, 8
	mov	[t0], r6
add	r5, 12
	mov	r5, [r5]
	mov	r6, x1
add	r7, 12
	mov	[r7], r5
add	x1, -16
add	r6, 2147483632
add	r3, 16
	jg	r6, r4, .LBB116_48
	jmp	.LBB116_47
.LBB116_49:                             // =>This Inner Loop Header: Depth=1
	mov	r5, [r3]
add	r3, 4
	mov	[r4], r5
add	x1, -4
	mov	r5, r2
add	r5, 2147483644
add	r4, 4
	mov	r2, x1
	jg	r5, r0, .LBB116_49
	jmp	.LBB116_53
.LBB116_50:
	mov	r7, 8
	sub	r7, r4
	rem	r6, 4
	mov	r5, r1
	sub	r5, r6
	mul	r4, 8
	mov	r6, r5
	add	r6, r2
	mov	t1, [r6]
	mov	t0, r5
add	t0, 4
	mov	r6, 0
	mov	t2, r4
	div	t2, 4
	rem	t2, 2
	mul	t2, 15
add	t2, 1
	mov	t3, r4
	div	t3, 2
	rem	t3, 2
	mul	t3, 3
add	t3, 1
	mul	t3, t2
	mov	t4, r4
	div	t4, 8
	rem	t4, 2
	mul	t4, 255
add	t4, 1
	mul	t4, t3
	mov	t2, r4
	div	t2, 16
	rem	t2, 2
	mul	t2, 65535
add	t2, 1
	mul	t2, t4
	mov	t3, -2147483648
	div	t3, t2
	rem	r4, 2
add	r4, 1
	div	t3, r4
add	r7, -2147483648
.LBB116_51:                             // =>This Inner Loop Header: Depth=1
	mov	t4, x1
	mov	t5, r0
	mov	t6, r2
	add	t6, r6
	add	t6, t0
	mov	t6, [t6]
	add	t5, r6
	add	t5, r2
	mov	t7, t1
	div	t7, 1073741824
	div	t7, 2
	mov	x2, t6
	sub	x2, t7
	mul	x2, t3
	mul	x2, 2
	div	t1, t2
	div	t1, r4
	sub	t1, x2
	mov	[t5], t1
add	x1, -4
add	t4, 2147483644
add	r6, 4
	mov	t1, t6
	jge	t4, r7, .LBB116_51
	jmp	.LBB116_52
.LBB116_52:
	mov	r4, r3
	div	r4, 4
	mul	r4, 4
	sub	r3, r4
	add	r3, r6
	add	r3, r5
	add	r0, r2
	add	r0, r6
	add	r3, r2
	mov	r4, r0
	jmp	.LBB116_54
.LBB116_53:                             // %.loopexit8.i
	jz	x1, .LBB116_56
	jmp	.LBB116_54
.LBB116_54:                             // %.preheader158
	mov	r0, r4
.LBB116_55:                             // =>This Inner Loop Header: Depth=1
	mov	r2, [r3]
add	x1, -1
	mov	r5, [r4]
add	r3, 1
	rem	r2, 256
add	r0, 1
	div	r5, 256
	mul	r5, 256
	add	r5, r2
	mov	[r4], r5
	mov	r4, r0
	jnz	x1, .LBB116_55
	jmp	.LBB116_56
.LBB116_56:                             // %memcpy.exit
	mov	r0, 131072
	mov	r2, [r0]
	mov	r3, 1296125004
	je	r2, r3, .LBB116_58
	jmp	.LBB116_57
.LBB116_57:
	mov	[r0], 1296125004
	mov	r0, 131073
	mov	[r0], 131075
	mov	r0, 131074
	mov	[r0], 0
	mov	r3, [x0]
	mov	r4, 0
	mov	r0, 0
	mov	r2, 0
	jmp	.LBB116_63
.LBB116_58:
	mov	r0, 131074
	mov	r0, [r0]
	mov	r3, [x0]
	inline execute store success score r2 vm_regs unless score r0 vm_regs matches 0
	mov	r4, 0
	jz	r0, .LBB116_63
	jmp	.LBB116_59
.LBB116_59:
	jge	r0, x0, .LBB116_63
	jmp	.LBB116_60
.LBB116_60:                             // %.preheader26.preheader
.LBB116_61:                             // %.preheader26
                                        // =>This Inner Loop Header: Depth=1
	mov	r4, r0
add	r0, 1
	mov	r0, [r0]
	inline execute store success score r2 vm_regs unless score r0 vm_regs matches 0
	jz	r0, .LBB116_63
	jmp	.LBB116_62
.LBB116_62:                             // %.preheader26
                                        //   in Loop: Header=BB116_61 Depth=1
	jl	r0, x0, .LBB116_61
	jmp	.LBB116_63
.LBB116_63:                             // %.loopexit27
	jne	r0, x0, .LBB116_65
	jmp	.LBB116_64
.LBB116_64:
	call	abort
.LBB116_65:
	mov	r5, 131074
	jz	r4, .LBB116_69
	jmp	.LBB116_66
.LBB116_66:
	mov	r5, [r4]
	mov	r6, r5
	add	r6, r4
	jne	r6, x0, .LBB116_68
	jmp	.LBB116_67
.LBB116_67:
	add	r5, r3
	mov	[r4], r5
	mov	x0, r4
	jmp	.LBB116_70
.LBB116_68:
add	r4, 1
	mov	r5, r4
.LBB116_69:
	mov	[r5], x0
	mov	[r1], r0
.LBB116_70:
	rem	r2, 2
	jz	r2, .LBB116_92
	jmp	.LBB116_71
.LBB116_71:
	mov	r1, [x0]
	mov	r2, r1
	add	r2, x0
	jne	r2, r0, .LBB116_92
	jmp	.LBB116_72
.LBB116_72:
	add	r1, [r0]
	mov	[x0], r1
add	r0, 1
	mov	r0, [r0]
add	x0, 1
	mov	[x0], r0
	jmp	.LBB116_92
.LBB116_73:
	sub	x1, r2
	mov	r1, x1
add	r1, -2147483648
	mov	r3, -2147483646
	mov	rax, r0
	jl	r1, r3, .LBB116_92
	jmp	.LBB116_74
.LBB116_74:
	mov	r1, r2
	add	r1, x0
	mov	[x0], r2
	add	r2, r0
	mov	[r1], x1
	mov	rax, r0
	jz	r2, .LBB116_92
	jmp	.LBB116_75
.LBB116_75:
	mov	r1, 131072
	mov	r3, [r1]
	mov	r4, 1296125004
	je	r3, r4, .LBB116_77
	jmp	.LBB116_76
.LBB116_76:
	mov	[r1], 1296125004
	mov	r1, 131073
	mov	[r1], 131075
	mov	r1, 131074
	mov	[r1], 0
	mov	r1, r2
add	r1, -1
	mov	r5, [r1]
	mov	r6, 0
	mov	r3, 0
	mov	r4, 0
	jmp	.LBB116_82
.LBB116_77:
	mov	r1, 131074
	mov	r3, [r1]
	mov	r1, r2
add	r1, -1
	mov	r5, [r1]
	inline execute store success score r4 vm_regs unless score r3 vm_regs matches 0
	mov	r6, 0
	jz	r3, .LBB116_82
	jmp	.LBB116_78
.LBB116_78:
	jge	r3, r1, .LBB116_82
	jmp	.LBB116_79
.LBB116_79:                             // %.preheader30.preheader
.LBB116_80:                             // %.preheader30
                                        // =>This Inner Loop Header: Depth=1
	mov	r6, r3
add	r3, 1
	mov	r3, [r3]
	inline execute store success score r4 vm_regs unless score r3 vm_regs matches 0
	jz	r3, .LBB116_82
	jmp	.LBB116_81
.LBB116_81:                             // %.preheader30
                                        //   in Loop: Header=BB116_80 Depth=1
	jl	r3, r1, .LBB116_80
	jmp	.LBB116_82
.LBB116_82:                             // %.loopexit31
	jne	r3, r1, .LBB116_84
	jmp	.LBB116_83
.LBB116_83:
	call	abort
.LBB116_84:
	mov	r7, 131074
	jz	r6, .LBB116_88
	jmp	.LBB116_85
.LBB116_85:
	mov	r7, [r6]
	mov	t0, r7
	add	t0, r6
	jne	t0, r1, .LBB116_87
	jmp	.LBB116_86
.LBB116_86:
	add	r7, r5
	mov	[r6], r7
	mov	r1, r6
	jmp	.LBB116_89
.LBB116_87:
add	r6, 1
	mov	r7, r6
.LBB116_88:
	mov	[r7], r1
	mov	[r2], r3
.LBB116_89:
	rem	r4, 2
	mov	rax, r0
	jz	r4, .LBB116_92
	jmp	.LBB116_90
.LBB116_90:
	mov	r2, [r1]
	mov	r4, r2
	add	r4, r1
	mov	rax, r0
	jne	r4, r3, .LBB116_92
	jmp	.LBB116_91
.LBB116_91:
	add	r2, [r3]
	mov	[r1], r2
add	r3, 1
	mov	r2, [r3]
add	r1, 1
	mov	[r1], r2
	mov	rax, r0
.LBB116_92:
	mov	x3, [rsp]
	mov	x2, [rsp+4]
	mov	x1, [rsp+8]
	mov	x0, [rsp+12]
add	rsp, 16
	ret
// -- End function
// -- Begin function calloc
calloc:                                 // @calloc
// %bb.0:
sub	rsp, 4
	mov	[rsp], x0
	mov	x0, r1
	jz	r0, .LBB117_2
	jmp	.LBB117_1
.LBB117_1:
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
	jnz	r1, .LBB117_18
	jmp	.LBB117_2
.LBB117_2:
	mul	x0, r0
	mov	r0, x0
	call	malloc
	mov	r0, rax
	mov	rax, 0
	jz	r0, .LBB117_18
	jmp	.LBB117_3
.LBB117_3:
	mov	r1, r0
	rem	r1, 4
	mov	rax, r0
	jz	r1, .LBB117_8
	jmp	.LBB117_4
.LBB117_4:                              // %.preheader2.preheader
	mov	r2, r0
add	r2, 1
	mov	r1, 0
.LBB117_5:                              // %.preheader2
                                        // =>This Inner Loop Header: Depth=1
	je	x0, r1, .LBB117_18
	jmp	.LBB117_6
.LBB117_6:                              //   in Loop: Header=BB117_5 Depth=1
	mov	r3, r0
	add	r3, r1
	mov	r4, [r3]
	div	r4, 256
	mul	r4, 256
	mov	[r3], r4
	mov	r3, r2
	add	r3, r1
	rem	r3, 4
add	r1, 1
	jnz	r3, .LBB117_5
	jmp	.LBB117_7
.LBB117_7:                              // %.loopexit7.i.loopexit
	add	r0, r1
	sub	x0, r1
.LBB117_8:                              // %.loopexit7.i
	mov	r1, x0
add	r1, -2147483648
	mov	r2, -2147483644
	jl	r1, r2, .LBB117_15
	jmp	.LBB117_9
.LBB117_9:
	mov	r2, -2147483632
	jl	r1, r2, .LBB117_11
	jmp	.LBB117_10
.LBB117_10:                             // %.preheader.i.preheader
	mov	r1, -2147483633
	jmp	.LBB117_13
.LBB117_11:                             // %.preheader33
	mov	r1, -2147483645
	mov	r2, x0
	jmp	.LBB117_14
.LBB117_12:
	mov	r1, 3
	jg	x0, r1, .LBB117_11
	jmp	.LBB117_15
.LBB117_13:                             // %.preheader.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r2, x0
	mov	r3, r0
add	r3, 4
	mov	[r0], 0
	mov	r4, r0
add	r4, 8
	mov	[r3], 0
	mov	r3, r0
add	r3, 12
	mov	[r4], 0
add	r0, 16
	mov	[r3], 0
add	r2, 2147483632
add	x0, -16
	jg	r2, r1, .LBB117_13
	jmp	.LBB117_12
.LBB117_14:                             // =>This Inner Loop Header: Depth=1
	mov	[r0], 0
add	x0, -4
	mov	r3, r2
add	r3, 2147483644
add	r0, 4
	mov	r2, x0
	jg	r3, r1, .LBB117_14
	jmp	.LBB117_15
.LBB117_15:                             // %.loopexit5.i
	jz	x0, .LBB117_18
	jmp	.LBB117_16
.LBB117_16:                             // %.preheader.preheader
	mov	r1, r0
.LBB117_17:                             // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r2, [r0]
add	x0, -1
add	r1, 1
	div	r2, 256
	mul	r2, 256
	mov	[r0], r2
	mov	r0, r1
	jnz	x0, .LBB117_17
	jmp	.LBB117_18
.LBB117_18:                             // %memset.exit
	mov	x0, [rsp]
add	rsp, 4
	ret
// -- End function
// -- Begin function __mcf_ftoa
__mcf_ftoa:                             // @__mcf_ftoa
// %bb.0:
	mov	r2, 9
	mov	r3, mcasm_static_3ebe3c00c70225f056b134b06f771cfc
	jmp	gcvt_fast
// -- End function
// -- Begin function d2fixed_buffered_n
d2fixed_buffered_n:                     // @d2fixed_buffered_n
// %bb.0:                               // %memcpy.exit
sub	rsp, 112
	mov	[rsp+108], x0
	mov	[rsp+104], x1
	mov	[rsp+100], x2
	mov	[rsp+96], x3
	mov	[rsp+92], x4
	mov	[rsp+88], x5
	mov	[rsp+84], x6
	mov	[rsp+80], x7
	mov	[rsp+76], x8
	mov	[rsp+72], x9
	mov	[rsp+68], x10
	mov	[rsp+64], x11
	mov	[rsp+60], x12
	mov	[rsp+56], x13
	mov	[rsp+52], x14
	mov	[rsp+48], x15
	mov	x1, r3
	mov	x5, r0
	mov	x4, r1
	rem	x4, 1048576
	mov	r0, r1
	div	r0, 1048576
	rem	r0, 2048
	mov	r4, 2047
	inline execute store success score r5 vm_regs unless score x5 vm_regs matches 0
	inline execute store success score r3 vm_regs unless score x4 vm_regs matches 0
	jne	r0, r4, .LBB119_6
	jmp	.LBB119_1
.LBB119_1:
	add	r5, r3
	jz	r5, .LBB119_3
	jmp	.LBB119_2
.LBB119_2:                              // %memcpy.exit38.loopexit175
	mov	r0, [x1]
	mov	r1, x1
add	r1, 1
	div	r0, 256
	mul	r0, 256
add	r0, 110
	mov	[x1], r0
	mov	r0, [r1]
add	x1, 2
	div	r0, 256
	mul	r0, 256
add	r0, 97
	mov	[r1], r0
	mov	r0, [x1]
	div	r0, 256
	mul	r0, 256
add	r0, 110
	mov	[x1], r0
	mov	x0, 3
	jmp	.LBB119_183
.LBB119_3:
	mov	r0, -1
	mov	x0, 8
	jg	r1, r0, .LBB119_5
	jmp	.LBB119_4
.LBB119_4:
	mov	r0, [x1]
	div	r0, 256
	mul	r0, 256
add	r0, 45
	mov	[x1], r0
	mov	x0, 9
.LBB119_5:                              // %memcpy.exit38.loopexit
	div	r1, 1073741824
	div	r1, 2
	sub	x1, r1
	mov	[x1], 1768320585
add	x1, 4
	mov	[x1], 2037672302
	jmp	.LBB119_183
.LBB119_6:
	add	r5, r3
	jnz	r5, .LBB119_26
	jmp	.LBB119_7
.LBB119_7:
	jnz	r0, .LBB119_26
	jmp	.LBB119_8
.LBB119_8:
	mov	r3, -1
	mov	r0, 0
	jg	r1, r3, .LBB119_10
	jmp	.LBB119_9
.LBB119_9:
	mov	r0, [x1]
	div	r0, 256
	mul	r0, 256
add	r0, 45
	mov	[x1], r0
	mov	r0, 1
.LBB119_10:
	mov	r5, x1
	add	r5, r0
	mov	r1, [r5]
	mov	x0, r0
add	x0, 1
	div	r1, 256
	mul	r1, 256
add	r1, 48
	mov	[r5], r1
	jz	r2, .LBB119_183
	jmp	.LBB119_11
.LBB119_11:
	add	x0, x1
	mov	r1, [x0]
add	r0, 2
	div	r1, 256
	mul	r1, 256
	add	x1, r0
add	r1, 46
	mov	r3, x1
	rem	r3, 4
	mov	[x0], r1
	mov	r1, r2
	jz	r3, .LBB119_15
	jmp	.LBB119_12
.LBB119_12:                             // %.preheader78.preheader
add	r5, 3
	mov	r3, x1
	mov	r1, r2
.LBB119_13:                             // %.preheader78
                                        // =>This Inner Loop Header: Depth=1
	jz	r1, .LBB119_25
	jmp	.LBB119_14
.LBB119_14:                             //   in Loop: Header=BB119_13 Depth=1
	mov	r4, [r3]
add	r1, -1
	mov	x1, r3
add	x1, 1
	div	r4, 256
	mul	r4, 256
add	r4, 48
	mov	[r3], r4
	mov	r4, r5
	rem	r4, 4
add	r5, 1
	mov	r3, x1
	jnz	r4, .LBB119_13
	jmp	.LBB119_15
.LBB119_15:                             // %.loopexit7.i
	mov	r4, r1
add	r4, -2147483648
	mov	r3, -2147483644
	jl	r4, r3, .LBB119_22
	jmp	.LBB119_16
.LBB119_16:
	mov	r3, -2147483632
	jl	r4, r3, .LBB119_18
	jmp	.LBB119_17
.LBB119_17:                             // %.preheader.i.preheader
	mov	r6, -2147483633
	jmp	.LBB119_20
.LBB119_18:                             // %.preheader432
	mov	r5, -2147483645
	mov	r3, r1
	jmp	.LBB119_21
.LBB119_19:
	mov	r3, 3
	jg	r1, r3, .LBB119_18
	jmp	.LBB119_22
.LBB119_20:                             // %.preheader.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r3, r1
	mov	r4, x1
add	r4, 4
	mov	[x1], 808464432
	mov	r5, x1
add	r5, 8
	mov	[r4], 808464432
	mov	r4, x1
add	r4, 12
	mov	[r5], 808464432
add	x1, 16
	mov	[r4], 808464432
add	r3, 2147483632
add	r1, -16
	jg	r3, r6, .LBB119_20
	jmp	.LBB119_19
.LBB119_21:                             // =>This Inner Loop Header: Depth=1
	mov	[x1], 808464432
add	r1, -4
	mov	r4, r3
add	r4, 2147483644
add	x1, 4
	mov	r3, r1
	jg	r4, r5, .LBB119_21
	jmp	.LBB119_22
.LBB119_22:                             // %.loopexit5.i
	jz	r1, .LBB119_25
	jmp	.LBB119_23
.LBB119_23:                             // %.preheader.preheader
	mov	r4, x1
.LBB119_24:                             // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r3, [x1]
add	r1, -1
add	r4, 1
	div	r3, 256
	mul	r3, 256
add	r3, 48
	mov	[x1], r3
	mov	x1, r4
	jnz	r1, .LBB119_24
	jmp	.LBB119_25
.LBB119_25:                             // %memset.exit
	add	r0, r2
	mov	x0, r0
	jmp	.LBB119_183
.LBB119_26:
	jz	r0, .LBB119_28
	jmp	.LBB119_27
.LBB119_27:
add	x4, 1048576
.LBB119_28:
	mov	r3, -1074
	jz	r0, .LBB119_30
	jmp	.LBB119_29
.LBB119_29:
add	r0, -1075
	mov	r3, r0
.LBB119_30:
	mov	[rsp+12], r2
	mov	r0, -1
	mov	x0, 0
	jg	r1, r0, .LBB119_32
	jmp	.LBB119_31
.LBB119_31:
	mov	r0, [x1]
	div	r0, 256
	mul	r0, 256
add	r0, 45
	mov	[x1], r0
	mov	x0, 1
.LBB119_32:
	mov	r0, -52
	mov	[rsp+16], r3
	jl	r3, r0, .LBB119_76
	jmp	.LBB119_33
.LBB119_33:
	mov	r0, [rsp+16]
	inline execute store success score x6 vm_regs unless score r0 vm_regs matches ..0
	mul	x6, r0
	mov	x3, x6
	mul	x3, 78913
	div	x3, 262144
	rem	x3, 16384
	mul	x3, 7282
add	x3, 182050
	div	x3, 65536
	mov	x7, x6
	sub	x7, r0
add	x7, 128
	mov	x10, x1
add	x10, -4
	mov	x2, 0
	mov	x11, -2147483645
	mov	x12, mcasm_static_0c775f4563b99fb562a4db1e554ad98a
	mov	x14, 1
	mov	x13, 99999999
	mov	x15, 10
	mov	x8, x3
.LBB119_34:                             // =>This Loop Header: Depth=1
                                        //     Child Loop BB119_38 Depth 2
                                        //     Child Loop BB119_66 Depth 2
                                        //     Child Loop BB119_47 Depth 2
                                        //     Child Loop BB119_50 Depth 2
add	x8, -1
	mov	x9, rsp
add	x9, 24
	mov	r0, x6
	mov	r1, x8
	mov	r2, x9
	call	ryu_fill_pow10_split_exp
	mov	r0, x5
	mov	r1, x4
	mov	r2, x9
	mov	r3, x7
	call	ryu_mul_shift_mod1e9_exact
	rem	x2, 2
	jnz	x2, .LBB119_39
	jmp	.LBB119_35
.LBB119_35:                             //   in Loop: Header=BB119_34 Depth=1
	jnz	rax, .LBB119_53
	jmp	.LBB119_36
.LBB119_36:                             //   in Loop: Header=BB119_34 Depth=1
	mov	r0, 2
	jl	x3, r0, .LBB119_76
	jmp	.LBB119_37
.LBB119_37:                             // %.preheader98.preheader
                                        //   in Loop: Header=BB119_34 Depth=1
.LBB119_38:                             // %.preheader98
                                        //   Parent Loop BB119_34 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	x8, x3
add	x8, -2
	mov	x9, rsp
add	x9, 24
	mov	r0, x6
	mov	r1, x8
	mov	r2, x9
	call	ryu_fill_pow10_split_exp
	mov	r0, x5
	mov	r1, x4
	mov	r2, x9
	mov	r3, x7
	call	ryu_mul_shift_mod1e9_exact
	jz	rax, .LBB119_75
	jmp	.LBB119_52
.LBB119_39:                             //   in Loop: Header=BB119_34 Depth=1
	mov	r0, x1
	add	r0, x0
	jz	rax, .LBB119_41
	jmp	.LBB119_40
.LBB119_40:                             // %memcpy.exit40
                                        //   in Loop: Header=BB119_34 Depth=1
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
	mov	r5, r0
	mov	r6, r3
	mul	r6, -100
	add	r6, r4
	mul	r6, 2
	add	r6, x12
	mov	r4, [r6]
add	r5, 7
	mov	r7, [r5]
add	r6, 1
	rem	r4, 256
	mov	t0, r0
add	t0, 8
	div	r7, 256
	mul	r7, 256
	add	r7, r4
	mov	[r5], r7
	mov	r4, [r6]
	mov	r5, [t0]
	rem	r4, 256
	div	r5, 256
	mul	r5, 256
	add	r5, r4
	mov	[t0], r5
	mov	r4, r0
	mul	r3, 2
	add	r3, x12
	mov	r5, [r3]
add	r4, 5
	mov	r6, [r4]
add	r3, 1
	rem	r5, 256
	mov	r7, r0
add	r7, 6
	div	r6, 256
	mul	r6, 256
	add	r6, r5
	mov	[r4], r6
	mov	r3, [r3]
	div	r1, 100000000
	mov	r4, [r7]
	mov	r5, r1
	mul	r5, 2
	mul	r1, 200000000
	sub	rax, r1
add	rax, -2147483648
	inline execute store success score r1 vm_regs if score rax vm_regs matches -2047483648..
	add	r1, r5
	rem	r3, 256
	mov	r5, r1
	mul	r5, -10000
	add	r5, r2
	div	r4, 256
	mov	r2, r5
	div	r2, 2
	mul	r4, 256
	mov	r6, r2
	div	r6, 1073741824
	mul	r6, -2147483648
	sub	r2, r6
	div	r2, 100
	add	r4, r3
	mov	r3, r2
	mul	r3, 2
	mul	r2, 200
	mov	r6, r5
	sub	r6, r2
add	r6, -2147483648
	inline execute store success score r2 vm_regs if score r6 vm_regs matches -2147483548..
	add	r2, r3
	mov	[r7], r4
	mov	r3, r2
	mul	r3, -100
	add	r3, r5
	mul	r3, 2
	mov	r4, r0
	add	r3, x12
	mov	r5, [r3]
add	r4, 3
	mov	r6, [r4]
add	r3, 1
	rem	r5, 256
	mov	r7, r0
add	r7, 4
	div	r6, 256
	mul	r6, 256
	add	r6, r5
	mov	[r4], r6
	mov	r3, [r3]
	mov	r4, [r7]
	rem	r3, 256
	div	r4, 256
	mul	r4, 256
	add	r4, r3
	mov	[r7], r4
	mul	r2, 2
	add	r2, x12
	mov	r3, r0
add	r3, 1
	mov	r4, [r2]
	mov	r5, [r3]
add	r2, 1
	rem	r4, 256
	div	r5, 256
	mul	r5, 256
	add	r5, r4
	mov	[r3], r5
	mov	r3, r0
add	r3, 2
	mov	r2, [r2]
	mov	r4, [r3]
	rem	r2, 256
	div	r4, 256
	mul	r4, 256
	add	r4, r2
	mov	[r3], r4
	mov	r2, [r0]
	div	r2, 256
	mul	r2, 256
	add	r2, r1
add	r2, 48
	mov	[r0], r2
	jmp	.LBB119_51
.LBB119_41:                             //   in Loop: Header=BB119_34 Depth=1
	mov	r3, r0
	rem	r3, 4
	mov	r2, 9
	mov	r1, r0
	jz	r3, .LBB119_46
	jmp	.LBB119_42
.LBB119_42:                             // %.preheader95.preheader
                                        //   in Loop: Header=BB119_34 Depth=1
	mov	r2, [r0]
	mov	r1, r0
add	r1, 1
	div	r2, 256
	mul	r2, 256
add	r2, 48
	mov	[r0], r2
	mov	r3, r1
	rem	r3, 4
	mov	r2, 8
	jz	r3, .LBB119_46
	jmp	.LBB119_43
.LBB119_43:                             // %.preheader95.1
                                        //   in Loop: Header=BB119_34 Depth=1
	mov	r2, r0
add	r2, 1
	mov	r3, [r2]
	mov	r1, r0
add	r1, 2
	div	r3, 256
	mul	r3, 256
add	r3, 48
	mov	[r2], r3
	mov	r3, r1
	rem	r3, 4
	mov	r2, 7
	jz	r3, .LBB119_46
	jmp	.LBB119_44
.LBB119_44:                             // %.preheader95.2
                                        //   in Loop: Header=BB119_34 Depth=1
	mov	r2, r0
add	r2, 2
	mov	r3, [r2]
	mov	r1, r0
add	r1, 3
	div	r3, 256
	mul	r3, 256
add	r3, 48
	mov	[r2], r3
	mov	r3, r1
	rem	r3, 4
	mov	r2, 6
	jz	r3, .LBB119_46
	jmp	.LBB119_45
.LBB119_45:                             // %.preheader95.3
                                        //   in Loop: Header=BB119_34 Depth=1
	mov	r1, r0
add	r0, 3
	mov	r2, [r0]
add	r1, 4
	div	r2, 256
	mul	r2, 256
add	r2, 48
	mov	[r0], r2
	mov	r2, 5
.LBB119_46:                             // %.thread.preheader
                                        //   in Loop: Header=BB119_34 Depth=1
.LBB119_47:                             // %.thread
                                        //   Parent Loop BB119_34 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r0, r2
	mov	[r1], 808464432
add	r1, 4
add	r0, 2147483644
add	r2, -4
	jg	r0, x11, .LBB119_47
	jmp	.LBB119_48
.LBB119_48:                             // %.loopexit5.i45
                                        //   in Loop: Header=BB119_34 Depth=1
	jz	r2, .LBB119_51
	jmp	.LBB119_49
.LBB119_49:                             // %.preheader94.preheader
                                        //   in Loop: Header=BB119_34 Depth=1
	mov	r0, 0
.LBB119_50:                             // %.preheader94
                                        //   Parent Loop BB119_34 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r3, r1
	add	r3, r0
	mov	r4, [r3]
	div	r4, 256
	mul	r4, 256
add	r4, 48
add	r0, 1
	mov	[r3], r4
	jne	r2, r0, .LBB119_50
	jmp	.LBB119_51
.LBB119_51:                             // %memset.exit47
                                        //   in Loop: Header=BB119_34 Depth=1
add	x0, 9
	jmp	.LBB119_74
.LBB119_52:                             // %.loopexit99.loopexit
                                        //   in Loop: Header=BB119_34 Depth=1
add	x3, -1
.LBB119_53:                             // %.loopexit99
                                        //   in Loop: Header=BB119_34 Depth=1
	mov	r0, rax
add	r0, -2147483648
	mov	r1, -1147483648
	jl	r0, r1, .LBB119_55
	jmp	.LBB119_54
.LBB119_54:
	call	abort
.LBB119_55:                             //   in Loop: Header=BB119_34 Depth=1
	mov	r0, 9
	jg	rax, x13, .LBB119_65
	jmp	.LBB119_56
.LBB119_56:                             //   in Loop: Header=BB119_34 Depth=1
	mov	r0, 8
	mov	r1, 9999999
	jg	rax, r1, .LBB119_65
	jmp	.LBB119_57
.LBB119_57:                             //   in Loop: Header=BB119_34 Depth=1
	mov	r0, 7
	mov	r1, 999999
	jg	rax, r1, .LBB119_65
	jmp	.LBB119_58
.LBB119_58:                             //   in Loop: Header=BB119_34 Depth=1
	mov	r0, 6
	mov	r1, 99999
	jg	rax, r1, .LBB119_65
	jmp	.LBB119_59
.LBB119_59:                             //   in Loop: Header=BB119_34 Depth=1
	mov	r0, 5
	mov	r1, 9999
	jg	rax, r1, .LBB119_65
	jmp	.LBB119_60
.LBB119_60:                             //   in Loop: Header=BB119_34 Depth=1
	mov	r0, 4
	mov	r1, 999
	jg	rax, r1, .LBB119_64
	jmp	.LBB119_61
.LBB119_61:                             //   in Loop: Header=BB119_34 Depth=1
	mov	r0, 3
	mov	r1, 99
	jg	rax, r1, .LBB119_64
	jmp	.LBB119_62
.LBB119_62:                             //   in Loop: Header=BB119_34 Depth=1
	mov	r0, 2
	mov	r1, 9
	jg	rax, r1, .LBB119_64
	jmp	.LBB119_63
.LBB119_63:                             //   in Loop: Header=BB119_34 Depth=1
	mov	r0, 1
.LBB119_64:                             //   in Loop: Header=BB119_34 Depth=1
	mov	r3, 0
	jmp	.LBB119_68
.LBB119_65:                             //   in Loop: Header=BB119_34 Depth=1
	mov	r1, x10
	add	r1, x0
	add	r1, r0
	mov	r2, 0
.LBB119_66:                             // %memcpy.exit48
                                        //   Parent Loop BB119_34 Depth=1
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
	mov	r5, rax
	mul	r5, -10000
	add	r5, r3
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
	mov	r6, r4
	mul	r6, -100
	add	r6, r5
	mov	r5, r1
	add	r5, r2
	mul	r6, 2
	mov	r7, r5
	add	r6, x12
	mov	t0, [r6]
add	r7, 2
	mov	t1, [r7]
add	r6, 1
	rem	t0, 256
	mov	t2, r5
add	t2, 3
	div	t1, 256
	mul	t1, 256
	add	t1, t0
	mov	[r7], t1
	mov	r6, [r6]
	mov	r7, [t2]
	rem	r6, 256
	div	r7, 256
	mul	r7, 256
	add	r7, r6
	mov	[t2], r7
	mul	r4, 2
	add	r4, x12
	mov	r6, [r4]
	mov	r7, [r5]
add	r4, 1
	rem	r6, 256
	div	r7, 256
	mul	r7, 256
	add	r7, r6
	mov	[r5], r7
add	r5, 1
	mov	r4, [r4]
	mov	r6, [r5]
	rem	r4, 256
	div	r6, 256
	mul	r6, 256
	add	r6, r4
	mov	[r5], r6
add	r2, -4
	jg	r3, x13, .LBB119_66
	jmp	.LBB119_67
.LBB119_67:                             // %.loopexit97.loopexit
                                        //   in Loop: Header=BB119_34 Depth=1
	mov	r3, 0
	sub	r3, r2
.LBB119_68:                             // %.loopexit97
                                        //   in Loop: Header=BB119_34 Depth=1
	mov	r1, x1
	add	r1, x0
	mov	r2, 100
	jl	rax, r2, .LBB119_70
	jmp	.LBB119_69
.LBB119_69:                             // %memcpy.exit50
                                        //   in Loop: Header=BB119_34 Depth=1
	mov	r2, rax
	div	r2, 4
	rem	r2, 16384
	mul	r2, 4
	div	r2, 4
	mul	r2, 5243
	div	r2, 131072
	mov	r4, r2
	mul	r4, -100
	add	r4, rax
	rem	r4, 65536
	mov	r5, r1
	add	r5, r0
	sub	r5, r3
	mul	r4, 2
	mov	r6, r5
	add	r4, x12
	mov	r7, [r4]
add	r6, -2
	mov	t0, [r6]
add	r4, 1
	rem	r7, 256
add	r5, -1
	div	t0, 256
	mul	t0, 256
	add	t0, r7
	mov	[r6], t0
	mov	r4, [r4]
	mov	r6, [r5]
	rem	r4, 256
	div	r6, 256
	mul	r6, 256
	add	r6, r4
	mov	[r5], r6
add	r3, 2
	mov	rax, r2
.LBB119_70:                             //   in Loop: Header=BB119_34 Depth=1
	jl	rax, x15, .LBB119_72
	jmp	.LBB119_71
.LBB119_71:                             // %memcpy.exit51.loopexit
                                        //   in Loop: Header=BB119_34 Depth=1
	add	r1, r0
	sub	r1, r3
	mul	rax, 2
	mov	r2, r1
	add	rax, x12
	mov	r3, [rax]
add	r2, -2
	mov	r4, [r2]
add	rax, 1
	rem	r3, 256
add	r1, -1
	div	r4, 256
	mul	r4, 256
	add	r4, r3
	mov	[r2], r4
	mov	r2, [rax]
	mov	r3, [r1]
	rem	r2, 256
	div	r3, 256
	mul	r3, 256
	add	r3, r2
	mov	[r1], r3
	jmp	.LBB119_73
.LBB119_72:                             //   in Loop: Header=BB119_34 Depth=1
	mov	r2, rax
	div	r2, 16
	rem	r2, 4
	mul	r2, 16
	mov	r3, [r1]
	sub	rax, r2
add	rax, 48
	rem	rax, 256
	div	r3, 256
	mul	r3, 256
	add	r3, rax
	mov	[r1], r3
.LBB119_73:                             // %memcpy.exit51
                                        //   in Loop: Header=BB119_34 Depth=1
	add	x0, r0
.LBB119_74:                             //   in Loop: Header=BB119_34 Depth=1
	mov	x2, 1
	mov	r0, x3
	mov	x3, x8
	jg	r0, x2, .LBB119_34
	jmp	.LBB119_77
.LBB119_75:                             //   in Loop: Header=BB119_38 Depth=2
add	x3, -1
	jg	x3, x14, .LBB119_38
	jmp	.LBB119_76
.LBB119_76:                             // %.loopexit100
	mov	r0, x1
	add	r0, x0
	mov	r1, [r0]
add	x0, 1
	div	r1, 256
	mul	r1, 256
add	r1, 48
	mov	[r0], r1
.LBB119_77:                             // %.loopexit102
	mov	r6, [rsp+12]
	jz	r6, .LBB119_79
	jmp	.LBB119_78
.LBB119_78:
	mov	r0, x1
	add	r0, x0
	mov	r1, [r0]
add	x0, 1
	div	r1, 256
	mul	r1, 256
add	r1, 46
	mov	[r0], r1
.LBB119_79:
	mov	r0, -1
	mov	x3, [rsp+16]
	jg	x3, r0, .LBB119_168
	jmp	.LBB119_80
.LBB119_80:
	mov	r0, -52
	jl	x3, r0, .LBB119_82
	jmp	.LBB119_81
.LBB119_81:
	mov	r0, r6
	div	r0, 2
	mov	r1, r0
	div	r1, 1073741824
	mul	r1, -2147483648
	sub	r0, r1
	div	r0, 9
	mov	r1, r0
	mul	r1, 2
	mul	r0, 18
	mov	r2, r6
	sub	r2, r0
add	r2, -2147483648
	inline execute store success score x7 vm_regs if score r2 vm_regs matches -2147483639..
	add	x7, r1
	mov	x6, 0
	jmp	.LBB119_100
.LBB119_82:
	mov	r0, -1
	sub	r0, x3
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
	mov	r2, r6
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
	mov	r1, r6
	sub	r1, r2
add	r1, -2147483648
	inline execute store success score x7 vm_regs if score r1 vm_regs matches -2147483639..
	add	x7, r0
	jge	x7, x2, .LBB119_98
	jmp	.LBB119_83
.LBB119_83:
	mov	r1, x1
	add	r1, x0
	mov	r2, r1
	rem	r2, 4
	mov	r0, r6
	jz	r2, .LBB119_87
	jmp	.LBB119_84
.LBB119_84:                             // %.preheader81.preheader
	add	x1, x0
add	x1, 1
	mov	r2, r1
	mov	r0, r6
.LBB119_85:                             // %.preheader81
                                        // =>This Inner Loop Header: Depth=1
	jz	r0, .LBB119_97
	jmp	.LBB119_86
.LBB119_86:                             //   in Loop: Header=BB119_85 Depth=1
	mov	r3, [r2]
add	r0, -1
	mov	r1, r2
add	r1, 1
	div	r3, 256
	mul	r3, 256
add	r3, 48
	mov	[r2], r3
	mov	r3, x1
	rem	r3, 4
add	x1, 1
	mov	r2, r1
	jnz	r3, .LBB119_85
	jmp	.LBB119_87
.LBB119_87:                             // %.loopexit7.i52
	mov	r2, r0
add	r2, -2147483648
	mov	r3, -2147483644
	jl	r2, r3, .LBB119_94
	jmp	.LBB119_88
.LBB119_88:
	mov	r3, -2147483632
	jl	r2, r3, .LBB119_90
	jmp	.LBB119_89
.LBB119_89:                             // %.preheader.i54.preheader
	mov	r2, -2147483633
	jmp	.LBB119_92
.LBB119_90:                             // %.preheader440
	mov	r2, -2147483645
	mov	r3, r0
	jmp	.LBB119_93
.LBB119_91:
	mov	r2, 3
	jg	r0, r2, .LBB119_90
	jmp	.LBB119_94
.LBB119_92:                             // %.preheader.i54
                                        // =>This Inner Loop Header: Depth=1
	mov	r3, r0
	mov	r4, r1
add	r4, 4
	mov	[r1], 808464432
	mov	r5, r1
add	r5, 8
	mov	[r4], 808464432
	mov	r4, r1
add	r4, 12
	mov	[r5], 808464432
add	r1, 16
	mov	[r4], 808464432
add	r3, 2147483632
add	r0, -16
	jg	r3, r2, .LBB119_92
	jmp	.LBB119_91
.LBB119_93:                             // =>This Inner Loop Header: Depth=1
	mov	[r1], 808464432
add	r0, -4
	mov	r4, r3
add	r4, 2147483644
add	r1, 4
	mov	r3, r0
	jg	r4, r2, .LBB119_93
	jmp	.LBB119_94
.LBB119_94:                             // %.loopexit5.i53
	jz	r0, .LBB119_97
	jmp	.LBB119_95
.LBB119_95:                             // %.preheader80.preheader
	mov	r2, r1
.LBB119_96:                             // %.preheader80
                                        // =>This Inner Loop Header: Depth=1
	mov	r3, [r1]
add	r0, -1
add	r2, 1
	div	r3, 256
	mul	r3, 256
add	r3, 48
	mov	[r1], r3
	mov	r1, r2
	jnz	r0, .LBB119_96
	jmp	.LBB119_97
.LBB119_97:                             // %memset.exit55
	add	x0, r6
	jmp	.LBB119_183
.LBB119_98:
	mov	x6, 0
	jz	x2, .LBB119_100
	jmp	.LBB119_99
.LBB119_99:
	mov	r0, x1
	add	r0, x0
	mov	x6, x2
	mul	x6, 9
	mov	r1, 48
	mov	r2, x6
	call	memset
	add	x0, x6
	mov	x6, x2
.LBB119_100:
	mov	r0, 0
	sub	r0, x3
	jge	x6, x7, .LBB119_102
	jmp	.LBB119_101
.LBB119_101:
	mov	r1, x6
	mul	r1, 9
add	r1, 9
	jg	r1, r0, .LBB119_103
	jmp	.LBB119_102
.LBB119_102:
	mov	r2, x7
	mul	r2, 9
	mov	x12, x0
	mov	r1, [rsp+12]
	add	x12, r1
	sub	x12, r2
	sub	r2, r1
add	r2, 9
	mov	[rsp+4], r2
	add	x12, x1
add	x12, -1
	mov	x14, x4
	rem	x14, 65536
	mov	x15, x4
	div	x15, 65536
	rem	x15, 65536
	mov	x3, x5
	rem	x3, 65536
	mov	x13, x5
	div	x13, 65536
	rem	x13, 65536
	mov	x10, -2147483645
	mov	[rsp+8], r0
	jmp	.LBB119_118
.LBB119_103:                            // %.loopexit90
	mul	x6, -9
	mov	r1, x1
	add	r1, x0
	mov	r0, [rsp+12]
	add	x6, r0
	mov	r2, r1
	rem	r2, 4
	mov	r0, x6
	jz	r2, .LBB119_107
	jmp	.LBB119_104
.LBB119_104:                            // %.preheader84.preheader
	add	x1, x0
add	x1, 1
	mov	r2, r1
	mov	r0, x6
.LBB119_105:                            // %.preheader84
                                        // =>This Inner Loop Header: Depth=1
	jz	r0, .LBB119_117
	jmp	.LBB119_106
.LBB119_106:                            //   in Loop: Header=BB119_105 Depth=1
	mov	r3, [r2]
add	r0, -1
	mov	r1, r2
add	r1, 1
	div	r3, 256
	mul	r3, 256
add	r3, 48
	mov	[r2], r3
	mov	r3, x1
	rem	r3, 4
add	x1, 1
	mov	r2, r1
	jnz	r3, .LBB119_105
	jmp	.LBB119_107
.LBB119_107:                            // %.loopexit7.i56
	mov	r2, r0
add	r2, -2147483648
	mov	r3, -2147483644
	jl	r2, r3, .LBB119_114
	jmp	.LBB119_108
.LBB119_108:
	mov	r3, -2147483632
	jl	r2, r3, .LBB119_110
	jmp	.LBB119_109
.LBB119_109:                            // %.preheader.i58.preheader
	mov	r2, -2147483633
	jmp	.LBB119_112
.LBB119_110:                            // %.preheader450
	mov	r2, -2147483645
	mov	r3, r0
	jmp	.LBB119_113
.LBB119_111:
	mov	r2, 3
	jg	r0, r2, .LBB119_110
	jmp	.LBB119_114
.LBB119_112:                            // %.preheader.i58
                                        // =>This Inner Loop Header: Depth=1
	mov	r3, r0
	mov	r4, r1
add	r4, 4
	mov	[r1], 808464432
	mov	r5, r1
add	r5, 8
	mov	[r4], 808464432
	mov	r4, r1
add	r4, 12
	mov	[r5], 808464432
add	r1, 16
	mov	[r4], 808464432
add	r3, 2147483632
add	r0, -16
	jg	r3, r2, .LBB119_112
	jmp	.LBB119_111
.LBB119_113:                            // =>This Inner Loop Header: Depth=1
	mov	[r1], 808464432
add	r0, -4
	mov	r4, r3
add	r4, 2147483644
add	r1, 4
	mov	r3, r0
	jg	r4, r2, .LBB119_113
	jmp	.LBB119_114
.LBB119_114:                            // %.loopexit5.i57
	jz	r0, .LBB119_117
	jmp	.LBB119_115
.LBB119_115:                            // %.preheader83.preheader
	mov	r2, r1
.LBB119_116:                            // %.preheader83
                                        // =>This Inner Loop Header: Depth=1
	mov	r3, [r1]
add	r0, -1
add	r2, 1
	div	r3, 256
	mul	r3, 256
add	r3, 48
	mov	[r1], r3
	mov	r1, r2
	jnz	r0, .LBB119_116
	jmp	.LBB119_117
.LBB119_117:                            // %memset.exit59
	add	x0, x6
	jmp	.LBB119_183
.LBB119_118:                            // =>This Loop Header: Depth=1
                                        //     Child Loop BB119_127 Depth 2
                                        //     Child Loop BB119_130 Depth 2
	mov	[rsp+20], x6
add	x6, 1
	mov	r2, rsp
add	r2, 24
	mov	r1, x6
	call	ryu_fill_pow10_split_2_exp
	mov	r1, rsp
add	r1, 28
	mov	r2, [rsp+24]
	mov	r0, r2
	div	r0, 65536
	rem	r0, 65536
	mov	r3, r0
	mov	r5, r2
	rem	r5, 65536
	mul	r3, x14
	mov	r6, r5
	mul	r6, x14
	div	r6, 65536
	rem	r6, 65536
	add	r6, r3
	mov	r4, [r1]
	mov	r1, r6
	div	r1, 65536
	rem	r1, 65536
	rem	r6, 65536
	mov	r7, r5
	mul	r7, x15
	add	r7, r6
	div	r7, 65536
	rem	r7, 65536
	add	r7, r1
	mov	r3, r0
	mul	r3, x15
	mov	r1, r0
	mul	r1, x3
	mov	r6, r5
	mul	r6, x3
	div	r6, 65536
	rem	r6, 65536
	add	r6, r1
	add	r3, r7
	mov	r1, r6
	div	r1, 65536
	rem	r1, 65536
	rem	r6, 65536
	mul	r5, x13
	add	r5, r6
	div	r5, 65536
	rem	r5, 65536
	add	r5, r1
	mul	r0, x13
	add	r0, r5
	mov	r7, r4
	mul	r7, x5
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
	mul	r3, x13
	add	r3, t0
	div	r3, 65536
	rem	r3, 65536
	add	r3, r2
	mov	r2, r1
	mul	r2, x13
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
	mul	r7, x14
	mov	t0, r6
	mul	t0, x14
	div	t0, 65536
	rem	t0, 65536
	add	t0, r7
	inline execute store success score r0 vm_regs if score r5 vm_regs < r0 vm_regs
	mov	r7, t0
	div	r7, 65536
	rem	r7, 65536
	rem	t0, 65536
	mul	r6, x15
	add	r6, t0
	div	r6, 65536
	rem	r6, 65536
	mov	r5, rsp
add	r5, 32
	mov	t1, rsp
add	t1, 36
	mov	r5, [r5]
	add	r6, r7
	mul	r1, x15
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
	mov	x11, [t1]
	mov	r0, r4
	div	r0, 65536
	rem	r0, 65536
	rem	r4, 65536
	mov	r7, t0
	mul	r7, x13
	add	r7, r4
	div	r7, 65536
	rem	r7, 65536
	add	r7, r0
	mov	r4, r6
	mul	r4, x13
	add	r4, r7
	mov	r7, r5
	mov	r0, r6
	mul	r0, x14
	mov	t1, t0
	mul	t1, x14
	div	t1, 65536
	rem	t1, 65536
	add	t1, r0
	mul	r7, x5
	mov	r0, t1
	div	r0, 65536
	rem	r0, 65536
	rem	t1, 65536
	mul	t0, x15
	add	t0, t1
	div	t0, 65536
	rem	t0, 65536
	add	t0, r0
	mul	r6, x15
	mov	r0, x11
	div	r0, 65536
	rem	r0, 65536
	add	r6, t0
	mov	t0, r0
	mov	t1, x11
	rem	t1, 65536
	mul	t0, x3
	mov	t2, t1
	mul	t2, x3
	div	t2, 65536
	rem	t2, 65536
	add	t2, t0
	mul	r5, x4
	mov	t0, t2
	div	t0, 65536
	rem	t0, 65536
	rem	t2, 65536
	mov	t3, t1
	mul	t3, x13
	add	t3, t2
	div	t3, 65536
	rem	t3, 65536
	add	t3, t0
	mov	t0, r0
	mul	t0, x13
	add	t0, t3
	mov	t2, x11
	mov	t3, r0
	mul	t3, x14
	mov	t4, t1
	mul	t4, x14
	div	t4, 65536
	rem	t4, 65536
	add	t4, t3
	mul	t2, x5
	mov	t3, t4
	div	t3, 65536
	rem	t3, 65536
	rem	t4, 65536
	mul	t1, x15
	add	t1, t4
	div	t1, 65536
	rem	t1, 65536
	add	t1, t3
	mul	r0, x15
	add	r0, t1
	mul	x11, x4
	add	t2, r4
add	r4, -2147483648
	mov	t1, t2
add	t1, -2147483648
	inline execute store success score r4 vm_regs if score t1 vm_regs < r4 vm_regs
	add	r4, t0
	add	t2, r5
add	r7, -2147483648
	add	r2, r7
	inline execute store success score r7 vm_regs if score r2 vm_regs < r7 vm_regs
	add	r7, r1
	add	r7, t2
add	t2, -2147483648
	inline execute store success score r5 vm_regs if score t2 vm_regs < t1 vm_regs
	add	r5, r6
	inline execute store success score t0 vm_regs if score r7 vm_regs = r1 vm_regs
add	r1, -2147483648
add	r7, -2147483648
	mov	r6, rsp
add	r6, 40
	mov	t1, rsp
add	t1, 44
	mov	r6, [r6]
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
	mov	r3, [t1]
	mov	t0, r7
	div	t0, 65536
	rem	t0, 65536
	rem	r7, 65536
	mov	t3, t2
	mul	t3, x13
	add	t3, r7
	div	t3, 65536
	rem	t3, 65536
	add	t3, t0
	mov	t1, r2
	mul	t1, x13
	add	t1, t3
	mov	t0, r6
	mov	r7, r2
	mul	r7, x14
	mov	t3, t2
	mul	t3, x14
	div	t3, 65536
	rem	t3, 65536
	add	t3, r7
	mul	t0, x5
	mov	r7, t3
	div	r7, 65536
	rem	r7, 65536
	rem	t3, 65536
	mul	t2, x15
	add	t2, t3
	div	t2, 65536
	rem	t2, 65536
	add	t2, r7
	mul	r2, x15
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
	mul	t5, x13
	add	t5, t4
	div	t5, 65536
	rem	t5, 65536
	add	t5, t2
	mov	t4, r7
	mul	t4, x13
	add	t4, t5
	mov	t2, r3
	mov	t5, r7
	mul	t5, x14
	mov	t6, t3
	mul	t6, x14
	div	t6, 65536
	rem	t6, 65536
	add	t6, t5
	mul	t2, x5
	mov	t5, t6
	div	t5, 65536
	rem	t5, 65536
	rem	t6, 65536
	mul	t3, x15
	add	t3, t6
	div	t3, 65536
	rem	t3, 65536
	add	t3, t5
	mul	r7, x15
	add	r7, t3
	mul	r3, x4
	add	t2, t1
add	t1, -2147483648
	mov	t3, t2
add	t3, -2147483648
	mov	x2, x7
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
	mov	x7, x2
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
	mov	r0, [rsp+20]
	je	r0, x7, .LBB119_131
	jmp	.LBB119_119
.LBB119_119:                            //   in Loop: Header=BB119_118 Depth=1
	mov	r0, x1
	add	r0, x0
	jz	rax, .LBB119_121
	jmp	.LBB119_120
.LBB119_120:                            // %memcpy.exit60
                                        //   in Loop: Header=BB119_118 Depth=1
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
	mov	r5, r0
	mov	r6, r3
	mul	r6, -100
	add	r6, r4
	mul	r6, 2
	mov	t1, mcasm_static_0c775f4563b99fb562a4db1e554ad98a
	add	r6, t1
	mov	r4, [r6]
add	r5, 7
	mov	r7, [r5]
add	r6, 1
	rem	r4, 256
	mov	t0, r0
add	t0, 8
	div	r7, 256
	mul	r7, 256
	add	r7, r4
	mov	[r5], r7
	mov	r4, [r6]
	mov	r5, [t0]
	rem	r4, 256
	div	r5, 256
	mul	r5, 256
	add	r5, r4
	mov	[t0], r5
	mov	r4, r0
	mul	r3, 2
	add	r3, t1
	mov	r5, [r3]
add	r4, 5
	mov	r6, [r4]
add	r3, 1
	rem	r5, 256
	mov	r7, r0
add	r7, 6
	div	r6, 256
	mul	r6, 256
	add	r6, r5
	mov	[r4], r6
	mov	r3, [r3]
	div	r1, 100000000
	mov	r4, [r7]
	mov	r5, r1
	mul	r5, 2
	mul	r1, 200000000
	sub	rax, r1
add	rax, -2147483648
	inline execute store success score r1 vm_regs if score rax vm_regs matches -2047483648..
	add	r1, r5
	rem	r3, 256
	mov	r5, r1
	mul	r5, -10000
	add	r5, r2
	div	r4, 256
	mov	r2, r5
	div	r2, 2
	mul	r4, 256
	mov	r6, r2
	div	r6, 1073741824
	mul	r6, -2147483648
	sub	r2, r6
	div	r2, 100
	add	r4, r3
	mov	r3, r2
	mul	r3, 2
	mul	r2, 200
	mov	r6, r5
	sub	r6, r2
add	r6, -2147483648
	inline execute store success score r2 vm_regs if score r6 vm_regs matches -2147483548..
	add	r2, r3
	mov	[r7], r4
	mov	r3, r2
	mul	r3, -100
	add	r3, r5
	mul	r3, 2
	mov	r4, r0
	add	r3, t1
	mov	r5, [r3]
add	r4, 3
	mov	r6, [r4]
add	r3, 1
	rem	r5, 256
	mov	r7, r0
add	r7, 4
	div	r6, 256
	mul	r6, 256
	add	r6, r5
	mov	[r4], r6
	mov	r3, [r3]
	mov	r4, [r7]
	rem	r3, 256
	div	r4, 256
	mul	r4, 256
	add	r4, r3
	mov	[r7], r4
	mul	r2, 2
	add	r2, t1
	mov	r3, r0
add	r3, 1
	mov	r4, [r2]
	mov	r5, [r3]
add	r2, 1
	rem	r4, 256
	div	r5, 256
	mul	r5, 256
	add	r5, r4
	mov	[r3], r5
	mov	r3, r0
add	r3, 2
	mov	r2, [r2]
	mov	r4, [r3]
	rem	r2, 256
	div	r4, 256
	mul	r4, 256
	add	r4, r2
	mov	[r3], r4
	mov	r2, [r0]
	div	r2, 256
	mul	r2, 256
	add	r2, r1
add	r2, 48
	mov	[r0], r2
	mov	r0, [rsp+8]
	jmp	.LBB119_149
.LBB119_121:                            //   in Loop: Header=BB119_118 Depth=1
	mov	r3, r0
	rem	r3, 4
	mov	r2, 9
	mov	r1, r0
	jz	r3, .LBB119_126
	jmp	.LBB119_122
.LBB119_122:                            // %.preheader88.preheader
                                        //   in Loop: Header=BB119_118 Depth=1
	mov	r2, [r0]
	mov	r1, r0
add	r1, 1
	div	r2, 256
	mul	r2, 256
add	r2, 48
	mov	[r0], r2
	mov	r3, r1
	rem	r3, 4
	mov	r2, 8
	jz	r3, .LBB119_126
	jmp	.LBB119_123
.LBB119_123:                            // %.preheader88.1
                                        //   in Loop: Header=BB119_118 Depth=1
	mov	r2, r0
add	r2, 1
	mov	r3, [r2]
	mov	r1, r0
add	r1, 2
	div	r3, 256
	mul	r3, 256
add	r3, 48
	mov	[r2], r3
	mov	r3, r1
	rem	r3, 4
	mov	r2, 7
	jz	r3, .LBB119_126
	jmp	.LBB119_124
.LBB119_124:                            // %.preheader88.2
                                        //   in Loop: Header=BB119_118 Depth=1
	mov	r2, r0
add	r2, 2
	mov	r3, [r2]
	mov	r1, r0
add	r1, 3
	div	r3, 256
	mul	r3, 256
add	r3, 48
	mov	[r2], r3
	mov	r3, r1
	rem	r3, 4
	mov	r2, 6
	jz	r3, .LBB119_126
	jmp	.LBB119_125
.LBB119_125:                            // %.preheader88.3
                                        //   in Loop: Header=BB119_118 Depth=1
	mov	r1, r0
add	r0, 3
	mov	r2, [r0]
add	r1, 4
	div	r2, 256
	mul	r2, 256
add	r2, 48
	mov	[r0], r2
	mov	r2, 5
.LBB119_126:                            // %.thread73.preheader
                                        //   in Loop: Header=BB119_118 Depth=1
	mov	r0, [rsp+8]
.LBB119_127:                            // %.thread73
                                        //   Parent Loop BB119_118 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r3, r2
	mov	[r1], 808464432
add	r1, 4
add	r3, 2147483644
add	r2, -4
	jg	r3, x10, .LBB119_127
	jmp	.LBB119_128
.LBB119_128:                            // %.loopexit5.i65
                                        //   in Loop: Header=BB119_118 Depth=1
	jz	r2, .LBB119_149
	jmp	.LBB119_129
.LBB119_129:                            // %.preheader87.preheader
                                        //   in Loop: Header=BB119_118 Depth=1
	mov	r5, 0
.LBB119_130:                            // %.preheader87
                                        //   Parent Loop BB119_118 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r3, r1
	add	r3, r5
	mov	r4, [r3]
	div	r4, 256
	mul	r4, 256
add	r4, 48
add	r5, 1
	mov	[r3], r4
	je	r2, r5, .LBB119_149
	jmp	.LBB119_130
.LBB119_131:
	mul	x7, -9
	mov	r5, [rsp+12]
	add	x7, r5
	mov	r1, 9
	mov	r0, 0
	je	x7, r1, .LBB119_135
	jmp	.LBB119_132
.LBB119_132:
	mov	r0, [rsp+4]
	mov	r1, r0
add	r1, -1
add	r0, -2147483648
	inline execute store success score r0 vm_regs unless score r0 vm_regs matches ..-2147483647
	mul	r0, r1
add	r0, 1
	jmp	.LBB119_134
.LBB119_133:
	mov	r0, rax
	mul	r0, -10
	add	r0, r1
	mov	r1, 5
	je	r0, r1, .LBB119_136
	jmp	.LBB119_135
.LBB119_134:                            // =>This Inner Loop Header: Depth=1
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
	jz	r0, .LBB119_133
	jmp	.LBB119_134
.LBB119_135:
	inline execute store success score r0 vm_regs unless score r0 vm_regs matches ..5
	jmp	.LBB119_142
.LBB119_136:
	mov	r0, [rsp+16]
	add	r5, r0
	mov	r1, -1
	sub	r1, r5
	mov	r2, 1
	mov	r0, 2
	jl	r1, r2, .LBB119_142
	jmp	.LBB119_137
.LBB119_137:
	mov	r2, 59
	mov	r0, 1
	jg	r1, r2, .LBB119_142
	jmp	.LBB119_138
.LBB119_138:
	mov	r2, rax
	inline execute store success score r0 vm_regs unless score x5 vm_regs matches 0
	inline execute store success score r3 vm_regs unless score x4 vm_regs matches 0
	add	r3, r0
	jnz	r3, .LBB119_140
	jmp	.LBB119_139
.LBB119_139:
	call	abort
.LBB119_140:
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
	mov	t4, x5
	mov	t5, r0
	call	__mcasm_and_255
	mov	r0, rax
	inline execute store success score r1 vm_regs unless score r1 vm_regs matches 0
	inline execute store success score r3 vm_regs unless score r0 vm_regs matches 0
	add	r3, r1
	mov	r0, 2
	mov	rax, r2
	jz	r3, .LBB119_142
	jmp	.LBB119_141
.LBB119_141:
	mov	r0, 1
.LBB119_142:
	jz	x7, .LBB119_151
	jmp	.LBB119_143
.LBB119_143:
	mov	r2, x7
add	r2, -1
	mov	r1, 0
	jz	r2, .LBB119_146
	jmp	.LBB119_144
.LBB119_144:
	mov	r4, 0
	mov	r3, mcasm_static_0c775f4563b99fb562a4db1e554ad98a
add	r2, -2147483648
	mov	r5, rax
.LBB119_145:                            // %memcpy.exit68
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
	mov	r6, rax
	mul	r6, -100
	add	r6, r5
	mul	r6, 2
	mov	r5, x12
add	r5, -1
	add	r6, r3
	mov	r7, [r6]
	mov	t0, [r5]
add	r6, 1
	rem	r7, 256
	div	t0, 256
	mul	t0, 256
	add	t0, r7
	mov	[r5], t0
	mov	r5, [r6]
	mov	r6, [x12]
	rem	r5, 256
	div	r6, 256
	mul	r6, 256
	add	r6, r5
	mov	[x12], r6
add	r1, 2
	mov	r6, r4
add	r6, -2147483646
add	x12, -2
	mov	r5, rax
	mov	r4, r1
	jl	r6, r2, .LBB119_145
	jmp	.LBB119_146
.LBB119_146:                            // %.loopexit
	mov	r2, x7
add	r2, -2147483648
	mov	r3, r1
add	r3, -2147483648
	jge	r3, r2, .LBB119_148
	jmp	.LBB119_147
.LBB119_147:
	mov	r2, rax
	div	r2, 2
	mov	r3, x1
	mov	r4, r2
	div	r4, 1073741824
	mul	r4, -2147483648
	sub	r2, r4
	div	r2, 10
	mul	r2, 20
	sub	rax, r2
	add	r3, x0
	mov	r2, rax
add	r2, -2147483648
	add	r3, x7
	sub	r3, r1
add	r3, -1
	mov	r1, [r3]
	inline execute store success score r2 vm_regs if score r2 vm_regs matches -2147483638..
	mul	r2, 10
	sub	rax, r2
	div	r1, 256
	mul	r1, 256
	add	r1, rax
add	r1, 48
	mov	[r3], r1
.LBB119_148:
	add	x0, x7
	jmp	.LBB119_151
.LBB119_149:                            // %memset.exit67
                                        //   in Loop: Header=BB119_118 Depth=1
add	x0, 9
add	x12, 9
	jge	x6, x7, .LBB119_118
	jmp	.LBB119_150
.LBB119_150:                            // %memset.exit67
                                        //   in Loop: Header=BB119_118 Depth=1
	mov	r1, x6
	mul	r1, 9
add	r1, 9
	jg	r1, r0, .LBB119_103
	jmp	.LBB119_118
.LBB119_151:
	jz	r0, .LBB119_183
	jmp	.LBB119_152
.LBB119_152:
	jz	x0, .LBB119_154
	jmp	.LBB119_153
.LBB119_153:                            // %.preheader86.preheader
	mov	r2, x1
add	r2, -1
	mov	r1, 0
	mov	r3, 46
	mov	r4, 57
	mov	t0, x0
	mov	r5, t0
	jmp	.LBB119_155
.LBB119_154:
	mov	r0, [x1]
	div	r0, 256
	mul	r0, 256
add	r0, 49
	mov	[x1], r0
	jmp	.LBB119_162
.LBB119_155:                            // %.preheader86
                                        // =>This Inner Loop Header: Depth=1
	mov	r6, r2
	add	r6, t0
	mov	r7, [r6]
	rem	r7, 256
add	r5, -1
	je	r7, r3, .LBB119_158
	jmp	.LBB119_156
.LBB119_156:                            // %.preheader86
                                        //   in Loop: Header=BB119_155 Depth=1
	je	r7, r4, .LBB119_163
	jmp	.LBB119_157
.LBB119_157:                            // %.preheader86
	mov	r2, 45
	je	r7, r2, .LBB119_159
	jmp	.LBB119_164
.LBB119_158:                            // %.preheader86._crit_edge27
                                        //   in Loop: Header=BB119_155 Depth=1
	mov	r1, r5
	jmp	.LBB119_167
.LBB119_159:                            // %.preheader86._crit_edge
	mov	r6, t0
.LBB119_160:
	add	r6, x1
	mov	r0, [r6]
	div	r0, 256
	mul	r0, 256
add	r0, 49
	mov	r2, 1
	mov	[r6], r0
	jl	r1, r2, .LBB119_162
	jmp	.LBB119_161
.LBB119_161:
	add	r1, x1
	mov	r0, [r1]
	div	r0, 256
	mul	r0, 256
add	r0, 48
	mov	[r1], r0
add	r1, 1
	mov	r0, [r1]
	div	r0, 256
	mul	r0, 256
add	r0, 46
	mov	[r1], r0
.LBB119_162:
	add	x1, x0
	mov	r0, [x1]
add	x0, 1
	div	r0, 256
	mul	r0, 256
add	r0, 48
	mov	[x1], r0
	jmp	.LBB119_183
.LBB119_163:                            //   in Loop: Header=BB119_155 Depth=1
	mov	r0, [r6]
	div	r0, 256
	mul	r0, 256
add	r0, 48
	mov	[r6], r0
	mov	r0, 1
	jmp	.LBB119_167
.LBB119_164:
	mov	r1, 2
	jne	r0, r1, .LBB119_166
	jmp	.LBB119_165
.LBB119_165:
	mov	r0, r7
	rem	r0, 2
	rem	r0, 256
	jz	r0, .LBB119_183
	jmp	.LBB119_166
.LBB119_166:
	mov	r0, [r6]
add	r7, 1
	rem	r7, 256
	div	r0, 256
	mul	r0, 256
	add	r0, r7
	mov	[r6], r0
	jmp	.LBB119_183
.LBB119_167:                            //   in Loop: Header=BB119_155 Depth=1
	mov	r6, 0
	mov	t0, r5
	jz	r5, .LBB119_160
	jmp	.LBB119_155
.LBB119_168:
	mov	r1, x1
	add	r1, x0
	mov	r2, r1
	rem	r2, 4
	mov	r0, r6
	jz	r2, .LBB119_172
	jmp	.LBB119_169
.LBB119_169:                            // %.preheader92.preheader
	add	x1, x0
add	x1, 1
	mov	r2, r1
	mov	r0, r6
.LBB119_170:                            // %.preheader92
                                        // =>This Inner Loop Header: Depth=1
	jz	r0, .LBB119_182
	jmp	.LBB119_171
.LBB119_171:                            //   in Loop: Header=BB119_170 Depth=1
	mov	r3, [r2]
add	r0, -1
	mov	r1, r2
add	r1, 1
	div	r3, 256
	mul	r3, 256
add	r3, 48
	mov	[r2], r3
	mov	r3, x1
	rem	r3, 4
add	x1, 1
	mov	r2, r1
	jnz	r3, .LBB119_170
	jmp	.LBB119_172
.LBB119_172:                            // %.loopexit7.i69
	mov	r2, r0
add	r2, -2147483648
	mov	r3, -2147483644
	jl	r2, r3, .LBB119_179
	jmp	.LBB119_173
.LBB119_173:
	mov	r3, -2147483632
	jl	r2, r3, .LBB119_175
	jmp	.LBB119_174
.LBB119_174:                            // %.preheader.i71.preheader
	mov	r2, -2147483633
	jmp	.LBB119_177
.LBB119_175:                            // %.preheader481
	mov	r2, -2147483645
	mov	r3, r0
	jmp	.LBB119_178
.LBB119_176:
	mov	r2, 3
	jg	r0, r2, .LBB119_175
	jmp	.LBB119_179
.LBB119_177:                            // %.preheader.i71
                                        // =>This Inner Loop Header: Depth=1
	mov	r3, r0
	mov	r4, r1
add	r4, 4
	mov	[r1], 808464432
	mov	r5, r1
add	r5, 8
	mov	[r4], 808464432
	mov	r4, r1
add	r4, 12
	mov	[r5], 808464432
add	r1, 16
	mov	[r4], 808464432
add	r3, 2147483632
add	r0, -16
	jg	r3, r2, .LBB119_177
	jmp	.LBB119_176
.LBB119_178:                            // =>This Inner Loop Header: Depth=1
	mov	[r1], 808464432
add	r0, -4
	mov	r4, r3
add	r4, 2147483644
add	r1, 4
	mov	r3, r0
	jg	r4, r2, .LBB119_178
	jmp	.LBB119_179
.LBB119_179:                            // %.loopexit5.i70
	jz	r0, .LBB119_182
	jmp	.LBB119_180
.LBB119_180:                            // %.preheader91.preheader
	mov	r2, r1
.LBB119_181:                            // %.preheader91
                                        // =>This Inner Loop Header: Depth=1
	mov	r3, [r1]
add	r0, -1
add	r2, 1
	div	r3, 256
	mul	r3, 256
add	r3, 48
	mov	[r1], r3
	mov	r1, r2
	jnz	r0, .LBB119_181
	jmp	.LBB119_182
.LBB119_182:                            // %memset.exit72
	add	x0, r6
.LBB119_183:                            // %memcpy.exit38
	mov	rax, x0
	mov	x15, [rsp+48]
	mov	x14, [rsp+52]
	mov	x13, [rsp+56]
	mov	x12, [rsp+60]
	mov	x11, [rsp+64]
	mov	x10, [rsp+68]
	mov	x9, [rsp+72]
	mov	x8, [rsp+76]
	mov	x7, [rsp+80]
	mov	x6, [rsp+84]
	mov	x5, [rsp+88]
	mov	x4, [rsp+92]
	mov	x3, [rsp+96]
	mov	x2, [rsp+100]
	mov	x1, [rsp+104]
	mov	x0, [rsp+108]
add	rsp, 112
	ret
// -- End function
// -- Begin function ryu_fill_pow10_split_exp
ryu_fill_pow10_split_exp:               // @ryu_fill_pow10_split_exp
// %bb.0:
sub	rsp, 176
	mov	[rsp+172], x0
	mov	[rsp+168], x1
	mov	[rsp+164], x2
	mov	[rsp+160], x3
	mov	[rsp+156], x4
	mov	[rsp+152], x5
	mov	[rsp+148], x6
	mov	[rsp+144], x7
	mov	x1, r1
	mov	x2, x1
	mul	x2, -9
	add	x2, r0
add	x2, 128
	mov	r0, -1
	mov	x0, r2
	jg	x2, r0, .LBB120_2
	jmp	.LBB120_1
.LBB120_1:
	mov	[x0], 1
	mov	r0, x0
add	r0, 4
	mov	[r0], 0
	mov	r0, x0
add	r0, 8
	mov	r1, x0
add	r1, 12
	mov	[r1], 0
	mov	[r0], 0
	mov	r0, x0
add	r0, 16
add	x0, 20
	mov	[x0], 0
	mov	[r0], 0
	jmp	.LBB120_19
.LBB120_2:
	mov	r0, rsp
add	r0, 40
	mov	r1, rsp
add	r1, 44
	mov	[r1], 0
	mov	[r0], 0
	mov	r0, rsp
add	r0, 48
	mov	r1, rsp
add	r1, 52
	mov	[r1], 0
	mov	[r0], 0
	mov	r0, rsp
add	r0, 56
	mov	r1, rsp
add	r1, 60
	mov	[r1], 0
	mov	[r0], 0
	mov	r0, rsp
add	r0, 64
	mov	r1, rsp
add	r1, 68
	mov	[r1], -2147483648
	mov	[r0], 0
	mov	r0, -255
	jz	x1, .LBB120_9
	jmp	.LBB120_3
.LBB120_3:
	mov	[rsp], -255
	mov	r0, rsp
add	r0, 4
	mov	r1, rsp
add	r1, 8
	mov	[r1], 0
	mov	[r0], 0
	mov	r0, rsp
add	r0, 12
	mov	r1, rsp
add	r1, 16
	mov	[r1], 0
	mov	[r0], 0
	mov	r0, rsp
add	r0, 20
	mov	r1, rsp
add	r1, 24
	mov	[r1], 0
	mov	[r0], 0
	mov	r0, rsp
add	r0, 28
	mov	r1, rsp
add	r1, 32
	mov	[r1], -2147483648
	mov	[r0], 0
	mov	[rsp+108], -276
	mov	r0, rsp
add	r0, 112
	mov	r1, rsp
add	r1, 116
	mov	[r1], -209245859
	mov	[r0], 606470823
	mov	r0, rsp
add	r0, 120
	mov	r1, rsp
add	r1, 124
	mov	[r1], -36215714
	mov	[r0], 18528969
	mov	r0, rsp
add	r0, 128
	mov	r1, rsp
add	r1, 132
	mov	[r1], 828902024
	mov	[r0], -124440528
	mov	r0, rsp
add	r0, 136
	mov	r1, rsp
add	r1, 140
	mov	[r1], -1989124287
	mov	[r0], 917808535
.LBB120_4:                              // =>This Inner Loop Header: Depth=1
	mov	r0, x1
	rem	r0, 2
	jz	r0, .LBB120_6
	jmp	.LBB120_5
.LBB120_5:                              //   in Loop: Header=BB120_4 Depth=1
	mov	r0, rsp
add	r0, 72
	mov	r1, rsp
	mov	r2, rsp
add	r2, 108
	call	ryu_dyadic256_quick_mul
	mov	r0, rsp
add	r0, 104
	mov	r0, [r0]
	mov	r1, rsp
add	r1, 32
	mov	[r1], r0
	mov	r0, rsp
add	r0, 100
	mov	r0, [r0]
	mov	r1, rsp
add	r1, 28
	mov	[r1], r0
	mov	r0, rsp
add	r0, 96
	mov	r0, [r0]
	mov	r1, rsp
add	r1, 24
	mov	[r1], r0
	mov	r0, rsp
add	r0, 92
	mov	r0, [r0]
	mov	r1, rsp
add	r1, 20
	mov	[r1], r0
	mov	r0, rsp
add	r0, 88
	mov	r0, [r0]
	mov	r1, rsp
add	r1, 16
	mov	[r1], r0
	mov	r0, rsp
add	r0, 84
	mov	r0, [r0]
	mov	r1, rsp
add	r1, 12
	mov	[r1], r0
	mov	r0, rsp
add	r0, 80
	mov	r0, [r0]
	mov	r1, rsp
add	r1, 8
	mov	[r1], r0
	mov	r0, rsp
add	r0, 76
	mov	r0, [r0]
	mov	r1, rsp
add	r1, 4
	mov	r2, [rsp+72]
	mov	[r1], r0
	mov	[rsp], r2
.LBB120_6:                              //   in Loop: Header=BB120_4 Depth=1
	div	x1, 2
	mov	r0, x1
	div	r0, 1073741824
	mul	r0, -2147483648
	sub	x1, r0
	jz	x1, .LBB120_8
	jmp	.LBB120_7
.LBB120_7:                              //   in Loop: Header=BB120_4 Depth=1
	mov	r0, rsp
add	r0, 72
	mov	r1, rsp
add	r1, 108
	mov	r2, r1
	call	ryu_dyadic256_quick_mul
	mov	r0, rsp
add	r0, 104
	mov	r0, [r0]
	mov	r1, rsp
add	r1, 140
	mov	[r1], r0
	mov	r0, rsp
add	r0, 100
	mov	r0, [r0]
	mov	r1, rsp
add	r1, 136
	mov	[r1], r0
	mov	r0, rsp
add	r0, 96
	mov	r0, [r0]
	mov	r1, rsp
add	r1, 132
	mov	[r1], r0
	mov	r0, rsp
add	r0, 92
	mov	r0, [r0]
	mov	r1, rsp
add	r1, 128
	mov	[r1], r0
	mov	r0, rsp
add	r0, 88
	mov	r0, [r0]
	mov	r1, rsp
add	r1, 124
	mov	[r1], r0
	mov	r0, rsp
add	r0, 84
	mov	r0, [r0]
	mov	r1, rsp
add	r1, 120
	mov	[r1], r0
	mov	r0, rsp
add	r0, 80
	mov	r0, [r0]
	mov	r1, rsp
add	r1, 116
	mov	[r1], r0
	mov	r0, rsp
add	r0, 76
	mov	r0, [r0]
	mov	r1, rsp
add	r1, 112
	mov	r2, [rsp+72]
	mov	[r1], r0
	mov	[rsp+108], r2
	jmp	.LBB120_4
.LBB120_8:
	mov	r0, rsp
add	r0, 4
	mov	r0, [r0]
	mov	r1, rsp
add	r1, 40
	mov	[r1], r0
	mov	r0, rsp
add	r0, 8
	mov	r0, [r0]
	mov	r1, rsp
add	r1, 44
	mov	[r1], r0
	mov	r0, rsp
add	r0, 12
	mov	r0, [r0]
	mov	r1, rsp
add	r1, 48
	mov	[r1], r0
	mov	r0, rsp
add	r0, 16
	mov	r0, [r0]
	mov	r1, rsp
add	r1, 52
	mov	[r1], r0
	mov	r0, rsp
add	r0, 20
	mov	r0, [r0]
	mov	r1, rsp
add	r1, 56
	mov	[r1], r0
	mov	r0, rsp
add	r0, 24
	mov	r0, [r0]
	mov	r1, rsp
add	r1, 60
	mov	[r1], r0
	mov	r0, rsp
add	r0, 28
	mov	r0, [r0]
	mov	r1, rsp
add	r1, 64
	mov	[r1], r0
	mov	r0, rsp
add	r0, 32
	mov	r1, [r0]
	mov	r2, rsp
add	r2, 68
	mov	r0, [rsp]
	mov	[rsp+36], r0
	mov	r0, [rsp+36]
	mov	[r2], r1
.LBB120_9:
	add	r0, x2
	mov	[rsp+36], r0
	mov	r0, rsp
add	r0, 108
	mov	r1, rsp
add	r1, 36
	call	ryu_dyadic256_as_mantissa_type
	mov	r0, rsp
add	r0, 112
	mov	x3, 1
	add	x3, [rsp+108]
	inline execute store success score x4 vm_regs if score x3 vm_regs matches 0
	add	x4, [r0]
	inline execute store success score r0 vm_regs unless score x3 vm_regs matches 0
	mov	r1, rsp
add	r1, 116
	mov	r2, rsp
add	r2, 120
	mov	x6, [r2]
	mov	x5, [r1]
	inline execute store success score r2 vm_regs unless score x4 vm_regs matches 0
	mov	r1, r0
	add	r1, r2
	jnz	r1, .LBB120_13
	jmp	.LBB120_10
.LBB120_10:
add	x5, 1
	inline execute store success score r1 vm_regs if score x5 vm_regs matches 0
	add	x6, r1
	inline execute store success score r1 vm_regs unless score x6 vm_regs matches 0
	inline execute store success score r3 vm_regs unless score x5 vm_regs matches 0
	add	r3, r1
	jnz	r3, .LBB120_13
	jmp	.LBB120_11
.LBB120_11:
	mov	r3, rsp
add	r3, 124
	mov	r4, rsp
add	r4, 128
	mov	r5, 1
	add	r5, [r3]
	inline execute store success score r6 vm_regs if score r5 vm_regs matches 0
	add	r6, [r4]
	mov	r1, 1
	inline execute store success score r7 vm_regs unless score r5 vm_regs matches 0
	inline execute store success score t0 vm_regs unless score r6 vm_regs matches 0
	add	t0, r7
	mov	[r3], r5
	mov	[r4], r6
	mov	x5, 0
	mov	x6, 0
	jnz	t0, .LBB120_13
	jmp	.LBB120_12
.LBB120_12:
	mov	r3, rsp
add	r3, 132
	mov	r4, rsp
add	r4, 136
	add	r1, [r3]
	inline execute store success score r5 vm_regs if score r1 vm_regs matches 0
	add	[r4], r5
	mov	[r3], r1
.LBB120_13:
	mov	r1, rsp
add	r1, 124
	mov	r3, rsp
add	r3, 128
	mov	x1, [r3]
	mov	x7, [r1]
	mov	r1, rsp
add	r1, 132
	mov	x2, [r1]
	mov	r1, rsp
add	r1, 136
	mov	r1, [r1]
	inline execute store success score r3 vm_regs unless score r1 vm_regs matches 0
	inline execute store success score r4 vm_regs unless score x2 vm_regs matches 0
	add	r4, r3
	jnz	r4, .LBB120_17
	jmp	.LBB120_14
.LBB120_14:
	inline execute store success score r3 vm_regs unless score x7 vm_regs matches 1000000000
	inline execute store success score r4 vm_regs unless score x1 vm_regs matches 0
	add	r4, r3
	jnz	r4, .LBB120_16
	jmp	.LBB120_15
.LBB120_15:
	inline execute store success score r3 vm_regs unless score x6 vm_regs matches 0
	add	r3, r2
	inline execute store success score r2 vm_regs unless score x5 vm_regs matches 0
	add	r2, r0
	inline execute store success score r0 vm_regs unless score r2 vm_regs matches 0
	inline execute store success score r2 vm_regs unless score r3 vm_regs matches 0
	add	r2, r0
	mov	x1, 0
	mov	x7, 1000000000
	jz	r2, .LBB120_18
	jmp	.LBB120_17
.LBB120_16:
	mov	r0, x7
add	r0, -2147483648
	inline execute store success score r0 vm_regs unless score r0 vm_regs matches -1147483647..
	inline execute store success score r2 vm_regs if score x1 vm_regs matches 0
	mul	r2, r0
	jnz	r2, .LBB120_18
	jmp	.LBB120_17
.LBB120_17:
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
.LBB120_18:
	mov	[x0], x3
	mov	r0, x0
add	r0, 4
	mov	[r0], x4
	mov	r0, x0
add	r0, 8
	mov	r1, x0
add	r1, 12
	mov	[r1], x6
	mov	[r0], x5
	mov	r0, x0
add	r0, 16
add	x0, 20
	mov	[x0], x1
	mov	[r0], x7
.LBB120_19:
	mov	x7, [rsp+144]
	mov	x6, [rsp+148]
	mov	x5, [rsp+152]
	mov	x4, [rsp+156]
	mov	x3, [rsp+160]
	mov	x2, [rsp+164]
	mov	x1, [rsp+168]
	mov	x0, [rsp+172]
add	rsp, 176
	ret
// -- End function
// -- Begin function ryu_mul_shift_mod1e9_exact
ryu_mul_shift_mod1e9_exact:             // @ryu_mul_shift_mod1e9_exact
// %bb.0:
sub	rsp, 72
	mov	[rsp+68], x0
	mov	[rsp+64], x1
	mov	[rsp+60], x2
	mov	[rsp+56], x3
	mov	[rsp+52], x4
	mov	[rsp+48], x5
	mov	[rsp+44], x6
	mov	[rsp+40], x7
	mov	[rsp+36], x8
	mov	r4, rsp
add	r4, 24
	mov	r5, rsp
add	r5, 16
	mov	t2, rsp
add	t2, 8
	mov	t5, [r2]
	mov	r6, r2
add	r6, 4
	mov	t3, t5
	div	t3, 65536
	rem	t3, 65536
	mov	r7, r0
	rem	r7, 65536
	mov	t0, t3
	mov	rax, t5
	rem	rax, 65536
	mul	t0, r7
	mov	t1, rax
	mul	t1, r7
	div	t1, 65536
	rem	t1, 65536
	add	t1, t0
	mov	t6, [r6]
	mov	t0, t1
	div	t0, 65536
	rem	t0, 65536
	rem	t1, 65536
	mov	r6, r0
	div	r6, 65536
	rem	r6, 65536
	mov	t7, rax
	mul	t7, r6
	add	t7, t1
	div	t7, 65536
	rem	t7, 65536
	add	t7, t0
	mov	t4, t3
	mul	t4, r6
	add	t4, t7
	mov	x7, t5
	mov	t0, r1
	rem	t0, 65536
	mov	t1, t3
	mul	t1, t0
	mov	t7, rax
	mul	t7, t0
	div	t7, 65536
	rem	t7, 65536
	add	t7, t1
	mul	x7, r0
	mov	x0, t7
	div	x0, 65536
	rem	x0, 65536
	rem	t7, 65536
	mov	t1, r1
	div	t1, 65536
	rem	t1, 65536
	mul	rax, t1
	add	rax, t7
	div	rax, 65536
	rem	rax, 65536
	add	rax, x0
	mul	t3, t1
	mov	t7, t6
	div	t7, 65536
	rem	t7, 65536
	add	t3, rax
	mov	rax, t7
	mov	x1, t6
	rem	x1, 65536
	mul	rax, r7
	mov	x0, x1
	mul	x0, r7
	div	x0, 65536
	rem	x0, 65536
	add	x0, rax
	mul	t5, r1
	mov	rax, x0
	div	rax, 65536
	rem	rax, 65536
	rem	x0, 65536
	mov	x2, x1
	mul	x2, r6
	add	x2, x0
	div	x2, 65536
	rem	x2, 65536
	add	x2, rax
	mov	rax, t7
	mul	rax, r6
	add	rax, x2
	mov	x0, t6
	mov	x2, t7
	mul	x2, t0
	mov	x3, x1
	mul	x3, t0
	div	x3, 65536
	rem	x3, 65536
	add	x3, x2
	mul	x0, r0
	mov	x2, x3
	div	x2, 65536
	rem	x2, 65536
	rem	x3, 65536
	mul	x1, t1
	add	x1, x3
	div	x1, 65536
	rem	x1, 65536
	add	x1, x2
	mul	t7, t1
	add	t7, x1
	mul	t6, r1
	add	x0, t4
add	t4, -2147483648
	mov	x1, x0
add	x1, -2147483648
	inline execute store success score t4 vm_regs if score x1 vm_regs < t4 vm_regs
	add	x0, t5
	add	t4, rax
	mov	t5, x0
add	t5, -2147483648
	inline execute store success score rax vm_regs if score t5 vm_regs < x1 vm_regs
	add	rax, t3
	mov	t3, rsp
add	t3, 4
	mov	[t3], x0
	mov	[rsp], x7
	mov	x1, t4
	add	t4, t6
add	x1, -2147483648
	mov	t5, t4
	mov	t3, r2
add	t3, 8
	mov	t3, [t3]
add	t5, -2147483648
	inline execute store success score t6 vm_regs if score t5 vm_regs < x1 vm_regs
	add	t6, t7
	add	t4, rax
	mov	x1, t3
	mul	x1, r0
	add	x1, t4
add	t4, -2147483648
	inline execute store success score t7 vm_regs if score t4 vm_regs < t5 vm_regs
	add	t7, t6
	mov	t5, r2
	mov	x3, t3
	div	x3, 65536
	rem	x3, 65536
add	t5, 12
	mov	t6, x3
	mov	x2, t3
	rem	x2, 65536
	mul	t6, r7
	mov	x4, x2
	mul	x4, r7
	div	x4, 65536
	rem	x4, 65536
	add	x4, t6
	mov	rax, [t5]
	mov	t5, x4
	div	t5, 65536
	rem	t5, 65536
	rem	x4, 65536
	mov	x5, x2
	mul	x5, r6
	add	x5, x4
	div	x5, 65536
	rem	x5, 65536
	add	x5, t5
	mov	t6, x3
	mul	t6, r6
	mov	t5, x3
	mul	t5, t0
	mov	x4, x2
	mul	x4, t0
	div	x4, 65536
	rem	x4, 65536
	add	x4, t5
	add	t6, x5
	mov	t5, x4
	div	t5, 65536
	rem	t5, 65536
	rem	x4, 65536
	mul	x2, t1
	add	x2, x4
	div	x2, 65536
	rem	x2, 65536
	add	x2, t5
	mul	x3, t1
	mov	t5, rax
	div	t5, 65536
	rem	t5, 65536
	add	x3, x2
	mov	x2, t5
	mov	x4, rax
	rem	x4, 65536
	mul	x2, r7
	mov	x5, x4
	mul	x5, r7
	div	x5, 65536
	rem	x5, 65536
	add	x5, x2
	mul	t3, r1
	mov	x2, x5
	div	x2, 65536
	rem	x2, 65536
	rem	x5, 65536
	mov	x6, x4
	mul	x6, r6
	add	x6, x5
	div	x6, 65536
	rem	x6, 65536
	add	x6, x2
	mov	x2, t5
	mul	x2, r6
	add	x2, x6
	mov	x5, rax
	mov	x6, t5
	mul	x6, t0
	mov	x8, x4
	mul	x8, t0
	div	x8, 65536
	rem	x8, 65536
	add	x8, x6
	mul	x5, r0
	mov	x6, x8
	div	x6, 65536
	rem	x6, 65536
	rem	x8, 65536
	mul	x4, t1
	add	x4, x8
	div	x4, 65536
	rem	x4, 65536
	add	x4, x6
	mul	t5, t1
	add	t5, x4
	mul	rax, r1
	add	x5, t6
add	t6, -2147483648
	mov	x4, x5
add	x4, -2147483648
	inline execute store success score t6 vm_regs if score x4 vm_regs < t6 vm_regs
	add	t6, x2
	add	x5, t3
	mov	t3, x1
add	t3, -2147483648
	inline execute store success score t3 vm_regs if score t3 vm_regs < t4 vm_regs
	mov	x2, t7
	add	x2, t3
	add	x2, x5
add	x5, -2147483648
	inline execute store success score t4 vm_regs if score x5 vm_regs < x4 vm_regs
	add	t4, x3
	mov	[t2], x1
	mov	t2, rsp
add	t2, 12
	mov	[t2], x2
	inline execute store success score x3 vm_regs if score x2 vm_regs = t7 vm_regs
	mov	t2, x2
add	t2, -2147483648
add	t7, -2147483648
	inline execute store success score t7 vm_regs if score t2 vm_regs < t7 vm_regs
	sub	t3, t7
	mov	t2, r2
add	t2, 16
	mov	t2, [t2]
	mul	t3, x3
	add	t3, t7
	mov	t7, t6
add	t7, -2147483648
	add	t6, rax
	mov	x3, t2
	mul	x3, r0
	add	x3, t6
	mov	rax, t6
add	rax, -2147483648
	inline execute store success score t7 vm_regs if score rax vm_regs < t7 vm_regs
	add	t7, t5
	mov	t5, t2
	div	t5, 65536
	rem	t5, 65536
add	r2, 20
	mov	t6, t5
	mov	x4, t2
	rem	x4, 65536
	mul	t6, r7
	mov	x5, x4
	mul	x5, r7
	div	x5, 65536
	rem	x5, 65536
	add	x5, t6
	mov	t6, [r2]
	mov	r2, x5
	div	r2, 65536
	rem	r2, 65536
	rem	x5, 65536
	mov	x6, x4
	mul	x6, r6
	add	x6, x5
	div	x6, 65536
	rem	x6, 65536
	add	x6, r2
	mov	r2, t5
	mul	r2, r6
	mov	x5, t5
	mul	x5, t0
	mov	x8, x4
	mul	x8, t0
	div	x8, 65536
	rem	x8, 65536
	add	x8, x5
	add	r2, x6
	mov	x5, x8
	div	x5, 65536
	rem	x5, 65536
	rem	x8, 65536
	mul	x4, t1
	add	x4, x8
	div	x4, 65536
	rem	x4, 65536
	add	x4, x5
	mul	t5, t1
	mov	x5, t6
	div	x5, 65536
	rem	x5, 65536
	add	t5, x4
	mov	x4, x5
	mul	x4, r7
	mov	x6, t6
	rem	x6, 65536
	mul	r7, x6
	div	r7, 65536
	rem	r7, 65536
	add	r7, x4
	mul	t2, r1
	mov	x4, r7
	div	x4, 65536
	rem	x4, 65536
	rem	r7, 65536
	mov	x8, x6
	mul	x8, r6
	add	x8, r7
	div	x8, 65536
	rem	x8, 65536
	add	x8, x4
	mul	r6, x5
	add	r6, x8
	mov	r7, x5
	mul	r7, t0
	mul	t0, x6
	div	t0, 65536
	rem	t0, 65536
	add	t0, r7
	mul	r0, t6
	mov	r7, t0
	div	r7, 65536
	rem	r7, 65536
	rem	t0, 65536
	mul	x6, t1
	add	x6, t0
	div	x6, 65536
	rem	x6, 65536
	add	x6, r7
	mul	x5, t1
	add	x5, x6
	mul	t6, r1
	add	r0, r2
add	r2, -2147483648
	mov	r1, r0
add	r1, -2147483648
	inline execute store success score r2 vm_regs if score r1 vm_regs < r2 vm_regs
	add	r2, r6
	add	r0, t2
	mov	r6, x3
add	r6, -2147483648
	inline execute store success score r7 vm_regs if score r6 vm_regs < rax vm_regs
	add	x3, t4
	add	r7, t7
	mov	t0, x3
add	t0, -2147483648
	inline execute store success score x4 vm_regs if score t0 vm_regs < r6 vm_regs
	add	x4, r7
	add	x4, r0
add	r0, -2147483648
	inline execute store success score r0 vm_regs if score r0 vm_regs < r1 vm_regs
	add	r0, t5
	mov	[r5], x3
	mov	r1, rsp
add	r1, 20
	mov	[r1], x4
	mov	r1, r2
	add	r2, t6
add	r1, -2147483648
	mov	r5, r2
add	r5, -2147483648
	inline execute store success score r1 vm_regs if score r5 vm_regs < r1 vm_regs
	add	r2, r0
	add	r1, x5
	mov	r0, r2
add	r0, -2147483648
	inline execute store success score r5 vm_regs if score r0 vm_regs < r5 vm_regs
	add	r2, t3
	add	r5, r1
	mov	r1, r2
add	r1, -2147483648
	inline execute store success score r0 vm_regs if score r1 vm_regs < r0 vm_regs
	add	r0, r5
	mov	[r4], r2
	mov	r1, rsp
add	r1, 28
	mov	[r1], r0
	mov	x5, r2
	mov	r1, r0
	jz	r3, .LBB121_17
	jmp	.LBB121_1
.LBB121_1:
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
	jg	r4, r5, .LBB121_17
	jmp	.LBB121_2
.LBB121_2:
	mov	r4, r3
	div	r4, 64
	rem	r4, 67108864
	mov	r1, r4
	mul	r1, 8
	mov	r6, rsp
	add	r6, r1
	mov	x7, [r6]
	mov	r1, r6
add	r1, 4
	mov	x0, [r1]
	mov	r5, r3
	rem	r5, 64
	jnz	r5, .LBB121_6
	jmp	.LBB121_3
.LBB121_3:
	mov	r0, 191
	mov	r1, 0
	jg	r3, r0, .LBB121_17
	jmp	.LBB121_4
.LBB121_4:
	mov	r0, r6
add	r0, 8
	mov	r1, r6
add	r1, 12
	mov	x2, [r1]
	mov	x1, [r0]
	mov	r0, 127
	mov	r1, 0
	jg	r3, r0, .LBB121_17
	jmp	.LBB121_5
.LBB121_5:
	mov	r0, r6
add	r0, 16
add	r6, 20
	mov	x4, [r6]
	mov	x3, [r0]
	jmp	.LBB121_17
.LBB121_6:
	mov	t1, 64
	sub	t1, r5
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
	mov	r7, r5
	div	r7, 2
	rem	r7, 2
	mul	r7, 3
add	r7, 1
	mul	r7, r1
	mov	r1, r5
	div	r1, 8
	rem	r1, 2
	mul	r1, 255
add	r1, 1
	mul	r1, r7
	mov	r7, r5
	div	r7, 16
	rem	r7, 2
	mul	r7, 65535
add	r7, 1
	mul	r7, r1
	mov	t3, -2147483648
	div	t3, r7
	mov	t0, r5
	rem	t0, 2
add	t0, 1
	div	t3, t0
	mul	t3, -2
	mul	t2, t3
	mov	t4, x0
	div	t4, r7
	div	t4, t0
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
	div	x7, r7
	div	x7, t0
	mul	x0, t3
	mov	t2, x7
	add	t2, x0
	sub	t4, t2
	mul	t4, r5
	mov	x7, t4
	mov	t3, 3
	add	x7, t2
	mov	x0, r1
	je	r4, t3, .LBB121_8
	jmp	.LBB121_7
.LBB121_7:
	mov	t2, r6
add	t2, 8
	mov	x0, [t2]
	mov	t3, r6
	mov	t2, x0
	div	t2, 2
add	t3, 12
	mov	t4, t2
	div	t4, 1073741824
	mul	t4, -2147483648
	sub	t2, t4
	mov	t4, t1
	div	t4, 4
	rem	t4, 2
	mul	t4, 15
add	t4, 1
	mov	t5, t1
	div	t5, 2
	rem	t5, 2
	mul	t5, 3
add	t5, 1
	mul	t5, t4
	mov	t4, t1
	div	t4, 8
	rem	t4, 2
	mul	t4, 255
add	t4, 1
	mul	t4, t5
	mov	t5, t1
	div	t5, 16
	rem	t5, 2
	mul	t5, 65535
add	t5, 1
	mul	t5, t4
	mov	t4, 1073741824
	mov	t6, t1
	rem	t6, 2
	mov	t7, 2
	sub	t7, t6
add	t6, 1
	mul	t6, t5
	mul	x0, t6
	mul	t6, [t3]
	div	t4, t5
	div	t2, t4
	div	t2, t7
	add	t6, t2
	mov	t2, t1
	div	t2, 32
	sub	x1, x0
	mul	x1, t2
	add	x1, x0
	sub	x0, t6
	mul	x0, t2
	add	x0, t6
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
.LBB121_8:
	mov	r1, 191
	mov	x1, 0
	jg	r3, r1, .LBB121_15
	jmp	.LBB121_9
.LBB121_9:
	mov	r1, r4
add	r1, 1
	mov	t3, r1
	mul	t3, 8
	mov	t2, rsp
	add	t2, t3
	mov	t3, t2
add	t3, 4
	mov	t3, [t3]
	mov	t4, [t2]
	mov	t5, t3
	div	t5, r7
	div	t5, t0
	mov	t6, t3
	div	t6, 1073741824
	div	t6, 2
	sub	x1, t6
	mov	t6, -2147483648
	div	t6, r7
	div	t6, t0
	mul	t6, -2
	mul	x1, t6
	add	x1, t5
	sub	x2, x1
	mul	x2, r5
	add	x2, x1
	mov	t5, t4
	div	t5, r7
	div	t5, t0
	div	t4, 1073741824
	div	t4, 2
	sub	t3, t4
	mul	t3, t6
	add	t3, t5
	sub	x1, t3
	mul	x1, r5
	mov	t4, 3
	add	x1, t3
	je	r1, t4, .LBB121_11
	jmp	.LBB121_10
.LBB121_10:
	mov	r1, t2
add	r1, 8
	mov	r1, [r1]
add	t2, 12
	mov	t3, r1
	div	t3, 2
	mov	t2, [t2]
	mov	t4, t3
	div	t4, 1073741824
	mul	t4, -2147483648
	sub	t3, t4
	mov	t4, t1
	div	t4, 4
	rem	t4, 2
	mul	t4, 15
add	t4, 1
	mov	t5, t1
	div	t5, 2
	rem	t5, 2
	mul	t5, 3
add	t5, 1
	mul	t5, t4
	mov	t4, t1
	div	t4, 8
	rem	t4, 2
	mul	t4, 255
add	t4, 1
	mul	t4, t5
	mov	t5, t1
	div	t5, 16
	rem	t5, 2
	mul	t5, 65535
add	t5, 1
	mul	t5, t4
	mov	t4, 1073741824
	div	t4, t5
	div	t3, t4
	mov	t4, t1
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
	mov	t3, t1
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
	jg	r3, t3, .LBB121_15
	jmp	.LBB121_13
.LBB121_11:
	mov	t2, 127
	mov	r1, 0
	jg	r3, t2, .LBB121_17
	jmp	.LBB121_12
.LBB121_12:
	mov	r1, r6
add	r1, 20
	mov	r1, [r1]
	mov	r3, r6
add	r3, 16
	mov	r3, [r3]
	mov	t2, r1
	div	t2, 1073741824
	div	t2, 2
	mov	t3, 0
	sub	t3, t2
	mov	t2, -2147483648
	div	t2, r7
	div	t2, t0
	mul	t2, -2
	mul	t3, t2
	mov	x3, r1
	div	x3, r7
	div	x3, t0
	add	x3, t3
	sub	x4, x3
	mul	x4, r5
	add	x4, x3
	mov	t3, r3
	div	t3, 1073741824
	div	t3, 2
	sub	r1, t3
	mul	r1, t2
	div	r3, r7
	div	r3, t0
	add	r3, r1
	sub	x3, r3
	mul	x3, r5
	add	x3, r3
	jmp	.LBB121_14
.LBB121_13:
	mov	r3, t2
	div	r3, 1073741824
	div	r3, 2
	mov	x5, 0
	mov	t3, 0
	sub	t3, r3
	mov	r3, -2147483648
	div	r3, r7
	div	r3, t0
	mul	r3, -2
	mul	t3, r3
	mov	x3, t2
	div	x3, r7
	div	x3, t0
	add	x3, t3
	sub	x4, x3
	mul	x4, r5
	add	x4, x3
	mov	t3, r1
	div	t3, 1073741824
	div	t3, 2
	sub	t2, t3
	mul	t2, r3
	div	r1, r7
	div	r1, t0
	add	r1, t2
	sub	x3, r1
	mul	x3, r5
	add	x3, r1
	mov	r3, 1
	mov	r1, 0
	je	r4, r3, .LBB121_17
	jmp	.LBB121_14
.LBB121_14:
	mov	r1, r6
add	r1, 24
	mov	r1, [r1]
	mov	r3, r1
	div	r3, 2
add	r6, 28
	mov	t2, r3
	div	t2, 1073741824
	mul	t2, -2147483648
	sub	r3, t2
	mov	t2, t1
	div	t2, 4
	rem	t2, 2
	mul	t2, 15
add	t2, 1
	mov	t3, t1
	div	t3, 2
	rem	t3, 2
	mul	t3, 3
add	t3, 1
	mul	t3, t2
	mov	t2, t1
	div	t2, 8
	rem	t2, 2
	mul	t2, 255
add	t2, 1
	mul	t2, t3
	mov	t3, t1
	div	t3, 16
	rem	t3, 2
	mul	t3, 65535
add	t3, 1
	mul	t3, t2
	mov	t2, 1073741824
	mov	t4, t1
	rem	t4, 2
	mov	t5, 2
	sub	t5, t4
add	t4, 1
	mul	t4, t3
	mul	r1, t4
	mul	t4, [r6]
	div	t2, t3
	div	r3, t2
	div	r3, t5
	add	t4, r3
	div	t1, 32
	mov	r3, 0
	sub	r3, r1
	mul	r3, t1
	add	r3, r1
	sub	r1, t4
	mul	r1, t1
	add	r1, t4
	mov	t4, r1
	mov	t5, x4
	call	__mcasm_and_255
	mov	r6, rax
	add	r1, x4
	sub	r1, r6
	mov	t4, r3
	mov	t5, x3
	call	__mcasm_and_255
	mov	r6, rax
	add	r3, x3
	sub	r3, r6
	mov	x3, r3
	mov	x4, r1
.LBB121_15:
	mov	r1, r0
	div	r1, 1073741824
	div	r1, 2
	mov	r3, 0
	sub	r3, r1
	mov	r6, -2147483648
	div	r6, r7
	div	r6, t0
	mul	r6, -2
	mul	r3, r6
	mov	x5, r0
	div	x5, r7
	div	x5, t0
	add	x5, r3
	mov	r1, 0
	sub	r1, x5
	mul	r1, r5
	add	r1, x5
	mov	r3, r2
	div	r3, 1073741824
	div	r3, 2
	sub	r0, r3
	mul	r0, r6
	div	r2, r7
	div	r2, t0
	add	r2, r0
	sub	x5, r2
	mul	x5, r5
	add	x5, r2
	jz	r4, .LBB121_17
	jmp	.LBB121_16
.LBB121_16:
	mov	x5, 0
	mov	r1, 0
.LBB121_17:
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
	mov	x8, [rsp+36]
	mov	x7, [rsp+40]
	mov	x6, [rsp+44]
	mov	x5, [rsp+48]
	mov	x4, [rsp+52]
	mov	x3, [rsp+56]
	mov	x2, [rsp+60]
	mov	x1, [rsp+64]
	mov	x0, [rsp+68]
add	rsp, 72
	ret
// -- End function
// -- Begin function ryu_fill_pow10_split_2_exp
ryu_fill_pow10_split_2_exp:             // @ryu_fill_pow10_split_2_exp
// %bb.0:
sub	rsp, 176
	mov	[rsp+172], x0
	mov	[rsp+168], x1
	mov	[rsp+164], x2
	mov	[rsp+160], x3
	mov	[rsp+156], x4
	mov	[rsp+152], x5
	mov	[rsp+148], x6
	mov	[rsp+144], x7
	mov	x0, r2
	mov	x2, r1
	mov	x1, r0
	mov	[rsp+36], -255
	mov	r0, rsp
add	r0, 40
	mov	r1, rsp
add	r1, 44
	mov	[r1], 0
	mov	[r0], 0
	mov	r0, rsp
add	r0, 48
	mov	r1, rsp
add	r1, 52
	mov	[r1], 0
	mov	[r0], 0
	mov	r0, rsp
add	r0, 56
	mov	r1, rsp
add	r1, 60
	mov	[r1], 0
	mov	[r0], 0
	mov	r0, rsp
add	r0, 64
	mov	r1, rsp
add	r1, 68
	mov	[r1], -2147483648
	mov	[r0], 0
	mov	[rsp], -255
	mov	r0, rsp
add	r0, 4
	mov	r1, rsp
add	r1, 8
	mov	[r1], 0
	mov	[r0], 0
	mov	r0, rsp
add	r0, 12
	mov	r1, rsp
add	r1, 16
	mov	[r1], 0
	mov	[r0], 0
	mov	r0, rsp
add	r0, 20
	mov	r1, rsp
add	r1, 24
	mov	[r1], 0
	mov	[r0], 0
	mov	r0, rsp
add	r0, 28
	mov	r1, rsp
add	r1, 32
	mov	[r1], -2147483648
	mov	[r0], 0
	mov	[rsp+108], -226
	mov	r0, rsp
add	r0, 112
	mov	r1, rsp
add	r1, 116
	mov	[r1], 0
	mov	[r0], 0
	mov	r0, rsp
add	r0, 120
	mov	r1, rsp
add	r1, 124
	mov	[r1], 0
	mov	[r0], 0
	mov	r0, rsp
add	r0, 128
	mov	r1, rsp
add	r1, 132
	mov	[r1], 0
	mov	[r0], 0
	mov	r0, rsp
add	r0, 136
	mov	r1, rsp
add	r1, 140
	mov	[r1], -294967296
	mov	[r0], 0
.LBB122_1:                              // =>This Inner Loop Header: Depth=1
	mov	r0, x2
	rem	r0, 2
	jz	r0, .LBB122_3
	jmp	.LBB122_2
.LBB122_2:                              //   in Loop: Header=BB122_1 Depth=1
	mov	r0, rsp
add	r0, 72
	mov	r1, rsp
	mov	r2, rsp
add	r2, 108
	call	ryu_dyadic256_quick_mul
	mov	r0, rsp
add	r0, 104
	mov	r0, [r0]
	mov	r1, rsp
add	r1, 32
	mov	[r1], r0
	mov	r0, rsp
add	r0, 100
	mov	r0, [r0]
	mov	r1, rsp
add	r1, 28
	mov	[r1], r0
	mov	r0, rsp
add	r0, 96
	mov	r0, [r0]
	mov	r1, rsp
add	r1, 24
	mov	[r1], r0
	mov	r0, rsp
add	r0, 92
	mov	r0, [r0]
	mov	r1, rsp
add	r1, 20
	mov	[r1], r0
	mov	r0, rsp
add	r0, 88
	mov	r0, [r0]
	mov	r1, rsp
add	r1, 16
	mov	[r1], r0
	mov	r0, rsp
add	r0, 84
	mov	r0, [r0]
	mov	r1, rsp
add	r1, 12
	mov	[r1], r0
	mov	r0, rsp
add	r0, 80
	mov	r0, [r0]
	mov	r1, rsp
add	r1, 8
	mov	[r1], r0
	mov	r0, rsp
add	r0, 76
	mov	r0, [r0]
	mov	r1, rsp
add	r1, 4
	mov	r2, [rsp+72]
	mov	[r1], r0
	mov	[rsp], r2
.LBB122_3:                              //   in Loop: Header=BB122_1 Depth=1
	div	x2, 2
	mov	r0, x2
	div	r0, 1073741824
	mul	r0, -2147483648
	sub	x2, r0
	jz	x2, .LBB122_5
	jmp	.LBB122_4
.LBB122_4:                              //   in Loop: Header=BB122_1 Depth=1
	mov	r0, rsp
add	r0, 72
	mov	r1, rsp
add	r1, 108
	mov	r2, r1
	call	ryu_dyadic256_quick_mul
	mov	r0, rsp
add	r0, 104
	mov	r0, [r0]
	mov	r1, rsp
add	r1, 140
	mov	[r1], r0
	mov	r0, rsp
add	r0, 100
	mov	r0, [r0]
	mov	r1, rsp
add	r1, 136
	mov	[r1], r0
	mov	r0, rsp
add	r0, 96
	mov	r0, [r0]
	mov	r1, rsp
add	r1, 132
	mov	[r1], r0
	mov	r0, rsp
add	r0, 92
	mov	r0, [r0]
	mov	r1, rsp
add	r1, 128
	mov	[r1], r0
	mov	r0, rsp
add	r0, 88
	mov	r0, [r0]
	mov	r1, rsp
add	r1, 124
	mov	[r1], r0
	mov	r0, rsp
add	r0, 84
	mov	r0, [r0]
	mov	r1, rsp
add	r1, 120
	mov	[r1], r0
	mov	r0, rsp
add	r0, 80
	mov	r0, [r0]
	mov	r1, rsp
add	r1, 116
	mov	[r1], r0
	mov	r0, rsp
add	r0, 76
	mov	r0, [r0]
	mov	r1, rsp
add	r1, 112
	mov	r2, [rsp+72]
	mov	[r1], r0
	mov	[rsp+108], r2
	jmp	.LBB122_1
.LBB122_5:
	mov	r0, rsp
add	r0, 4
	mov	r0, [r0]
	mov	r1, rsp
add	r1, 40
	mov	[r1], r0
	mov	r0, rsp
add	r0, 8
	mov	r0, [r0]
	mov	r1, rsp
add	r1, 44
	mov	[r1], r0
	mov	r0, rsp
add	r0, 12
	mov	r0, [r0]
	mov	r1, rsp
add	r1, 48
	mov	[r1], r0
	mov	r0, rsp
add	r0, 16
	mov	r0, [r0]
	mov	r1, rsp
add	r1, 52
	mov	[r1], r0
	mov	r0, rsp
add	r0, 20
	mov	r0, [r0]
	mov	r1, rsp
add	r1, 56
	mov	[r1], r0
	mov	r0, rsp
add	r0, 24
	mov	r0, [r0]
	mov	r1, rsp
add	r1, 60
	mov	[r1], r0
	mov	r0, rsp
add	r0, 28
	mov	r0, [r0]
	mov	r1, rsp
add	r1, 64
	mov	[r1], r0
	mov	r0, rsp
add	r0, 32
	mov	r0, [r0]
	mov	r1, rsp
add	r1, 68
	mov	r2, [rsp]
	mov	[rsp+36], r2
	mov	r2, [rsp+36]
	mov	[r1], r0
	sub	r2, x1
add	r2, 128
	mov	[rsp+36], r2
	mov	r0, rsp
add	r0, 108
	mov	r1, rsp
add	r1, 36
	call	ryu_dyadic256_as_mantissa_type
	mov	r0, rsp
add	r0, 112
	mov	x5, [r0]
	mov	x6, [rsp+108]
	mov	r0, rsp
add	r0, 116
	mov	r1, rsp
add	r1, 120
	mov	x4, [r1]
	mov	x3, [r0]
	mov	r0, rsp
add	r0, 124
	mov	r1, rsp
add	r1, 128
	mov	x1, [r1]
	mov	x7, [r0]
	mov	r0, rsp
add	r0, 132
	mov	x2, [r0]
	mov	r0, rsp
add	r0, 136
	mov	r1, [r0]
	inline execute store success score r0 vm_regs unless score r1 vm_regs matches 0
	inline execute store success score r2 vm_regs unless score x2 vm_regs matches 0
	add	r2, r0
	jnz	r2, .LBB122_9
	jmp	.LBB122_6
.LBB122_6:
	inline execute store success score r0 vm_regs unless score x7 vm_regs matches 1000000000
	inline execute store success score r2 vm_regs unless score x1 vm_regs matches 0
	add	r2, r0
	jnz	r2, .LBB122_8
	jmp	.LBB122_7
.LBB122_7:
	inline execute store success score r0 vm_regs unless score x5 vm_regs matches 0
	inline execute store success score r2 vm_regs unless score x4 vm_regs matches 0
	add	r2, r0
	inline execute store success score r0 vm_regs unless score x6 vm_regs matches 0
	inline execute store success score r3 vm_regs unless score x3 vm_regs matches 0
	add	r3, r0
	inline execute store success score r0 vm_regs unless score r3 vm_regs matches 0
	inline execute store success score r2 vm_regs unless score r2 vm_regs matches 0
	add	r2, r0
	mov	x1, 0
	mov	x7, 1000000000
	jz	r2, .LBB122_10
	jmp	.LBB122_9
.LBB122_8:
	mov	r0, x7
add	r0, -2147483648
	inline execute store success score r0 vm_regs unless score r0 vm_regs matches -1147483647..
	inline execute store success score r2 vm_regs if score x1 vm_regs matches 0
	mul	r2, r0
	jnz	r2, .LBB122_10
	jmp	.LBB122_9
.LBB122_9:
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
.LBB122_10:
	mov	[x0], x6
	mov	r0, x0
add	r0, 4
	mov	[r0], x5
	mov	r0, x0
add	r0, 8
	mov	r1, x0
add	r1, 12
	mov	[r1], x4
	mov	[r0], x3
	mov	r0, x0
add	r0, 16
add	x0, 20
	mov	[x0], x1
	mov	[r0], x7
	mov	x7, [rsp+144]
	mov	x6, [rsp+148]
	mov	x5, [rsp+152]
	mov	x4, [rsp+156]
	mov	x3, [rsp+160]
	mov	x2, [rsp+164]
	mov	x1, [rsp+168]
	mov	x0, [rsp+172]
add	rsp, 176
	ret
// -- End function
// -- Begin function ryu_dyadic256_quick_mul
ryu_dyadic256_quick_mul:                // @ryu_dyadic256_quick_mul
// %bb.0:
sub	rsp, 296
	mov	[rsp+292], x0
	mov	[rsp+288], x1
	mov	[rsp+284], x2
	mov	[rsp+280], x3
	mov	[rsp+276], x4
	mov	[rsp+272], x5
	mov	[rsp+268], x6
	mov	[rsp+264], x7
	mov	[rsp+260], x8
	mov	[rsp+256], x9
	mov	[rsp+252], x10
	mov	[rsp+248], x11
	mov	[rsp+244], x12
	mov	[rsp+240], x13
	mov	[rsp+236], x14
	mov	[rsp+232], x15
	mov	r3, [r2]
	add	r3, [r1]
	mov	[rsp+180], r0
	mov	[rsp], r3
add	r3, 256
	mov	[r0], r3
	mov	r0, r1
add	r0, 4
	mov	[rsp+128], r2
	mov	t2, r2
	mov	[rsp+184], r2
	mov	[rsp+120], r2
	mov	[rsp+108], r2
	mov	r3, r2
add	r3, 24
	mov	rax, [r3]
	mov	t4, r2
add	r2, 32
	mov	x11, [r2]
	mov	r7, [r0]
	mov	r0, r1
add	r0, 8
	mov	r2, r1
add	r2, 16
	mov	t0, [r2]
	mov	t5, [r0]
	mov	r0, r1
add	r0, 12
	mov	t1, [r0]
	mov	r0, r1
add	r0, 20
	mov	r3, t0
	div	r3, 65536
	rem	r3, 65536
	mov	r4, rax
	rem	r4, 65536
	mov	[rsp+220], r4
	mov	r2, r3
	mov	r6, r3
	mov	[rsp+172], r6
	mov	r5, t0
	rem	r5, 65536
	mul	r2, r4
	mov	r3, r5
	mov	t3, r5
	mov	[rsp+168], t3
	mul	r3, r4
	div	r3, 65536
	rem	r3, 65536
	add	r3, r2
	mov	r5, [r0]
	mov	r0, r3
	div	r0, 65536
	rem	r0, 65536
	rem	r3, 65536
	mov	r4, rax
	div	r4, 65536
	rem	r4, 65536
	mov	r2, t3
	mul	r2, r4
	mov	[rsp+216], r4
	add	r2, r3
	div	r2, 65536
	rem	r2, 65536
	add	r2, r0
	mov	r0, r6
	mul	r0, r4
	add	r0, r2
	mov	[rsp+152], r0
	mov	r2, t5
	mov	r6, r2
	div	r6, 65536
	rem	r6, 65536
	mov	r0, r2
	mov	x1, r2
	mul	r0, x11
	mov	[rsp+164], r0
	mov	r3, r7
	mov	x8, r7
	mov	[rsp+160], r7
	mul	r7, x11
	mov	[rsp+88], r7
	mov	r2, x11
	rem	r2, 65536
	mov	[rsp+176], r2
	mov	r0, r6
	mov	x7, x1
	rem	x7, 65536
	mul	r0, r2
	mov	r7, x7
	mul	r7, r2
	div	r7, 65536
	rem	r7, 65536
	add	r7, r0
	mov	[rsp+148], t1
	mov	[rsp+212], t1
	mov	[rsp+208], t1
	mov	[rsp+104], t1
	mov	x9, t1
	mul	t1, x11
	mov	[rsp+144], t1
	mov	x10, t0
	mov	[rsp+92], t0
	mov	x3, t0
	mul	t0, x11
	mov	[rsp+140], t0
	mov	[rsp+204], r5
	mov	[rsp+228], r5
	mov	[rsp+200], r5
	mov	[rsp+196], r5
	mov	[rsp+224], r5
	mov	x14, r5
	mov	x15, r5
	mul	r5, x11
	mov	[rsp+132], r5
add	t2, 8
	mov	r0, r1
add	r0, 24
	mov	r2, r1
add	r1, 32
	mov	x13, [r1]
	mov	r1, [r0]
	mov	r5, [t2]
add	r2, 28
	mov	r0, [r2]
	mov	r2, x13
	mul	r2, x11
	mov	[rsp+136], r2
	mov	[rsp+188], r1
	mov	[rsp+192], r1
	mov	x0, r1
	mov	x4, r1
	mov	x6, r1
	mov	x5, r1
	mov	r4, r1
	mul	r1, x11
	mov	[rsp+124], r1
	mov	r1, x13
	mul	r1, r5
	mov	[rsp+68], r1
	mov	[rsp+28], r5
	mov	[rsp+64], r5
	mul	r5, r0
	mov	[rsp+48], r5
	mov	[rsp+40], r0
	mov	[rsp+44], r0
	mov	t0, r0
	mov	t7, r0
	mov	t3, r0
	mov	x2, r0
	mov	x12, r0
	mov	t6, r0
	mul	r0, x11
	mov	[rsp+116], r0
	mov	r0, r7
	rem	r7, 65536
	div	x11, 65536
	rem	x11, 65536
	mov	r1, x7
	mul	r1, x11
	add	r1, r7
add	t4, 28
	mov	t4, [t4]
	div	r0, 65536
	rem	r0, 65536
	div	r1, 65536
	rem	r1, 65536
	add	r1, r0
	mov	t1, r6
	mul	t1, x11
	add	t1, r1
	mov	t2, t4
	rem	t2, 65536
	mov	r0, r3
	div	r0, 65536
	rem	r0, 65536
	mov	r5, x8
	rem	r5, 65536
	mov	r1, r0
	mul	r1, t2
	mov	r3, r5
	mul	r3, t2
	div	r3, 65536
	rem	r3, 65536
	add	r3, r1
	mov	x8, [rsp+160]
	mul	x8, t4
	mov	r2, x1
	mul	r2, t4
	mul	x9, t4
	mov	[rsp+36], x9
	mul	x3, t4
	mov	[rsp+32], x3
	mul	x15, t4
	mov	[rsp+100], x15
	mul	r4, t4
	mov	[rsp+96], r4
	mul	t6, t4
	mov	[rsp+112], t6
	mov	r1, [rsp+128]
add	r1, 4
	mov	t6, [r1]
	mov	r1, [rsp+184]
add	r1, 12
	mov	x1, [r1]
	mov	r1, [rsp+108]
add	r1, 20
	mov	x15, [r1]
	mov	r1, [rsp+120]
add	r1, 16
	mov	x9, [r1]
	mov	r1, rax
	mov	rax, x10
	mul	rax, r1
	mov	x3, [rsp+208]
	mul	x3, x15
	mov	x10, [rsp+92]
	mul	x10, x15
	mov	t5, [rsp+104]
	mul	t5, r1
	mul	x0, x9
	mov	[rsp+208], x0
	mov	r4, [rsp+200]
	mul	r4, x1
	mov	[rsp+200], r4
	mul	x4, x1
	mov	[rsp+8], x4
	mov	r4, [rsp+196]
	mul	r4, x9
	mov	[rsp+196], r4
	mul	t0, t6
	mov	[rsp+24], t0
	mov	r7, t6
	mov	r4, t6
	mov	t0, x13
	mul	t6, t0
	mov	x0, [rsp+224]
	mul	x0, x15
	mov	[rsp+224], x0
	mov	x0, [rsp+224]
	mul	x14, r1
	mov	[rsp+60], x14
	mul	x6, x15
	mov	[rsp+52], x6
	mul	x5, r1
	mov	[rsp+56], x5
	mul	t7, x1
	mov	[rsp+92], t7
	mul	t3, x9
	mov	[rsp+80], t3
	mov	x0, x1
	mov	[rsp+4], x1
	mul	x1, t0
	mov	[rsp+72], x1
	mov	x14, x9
	mov	[rsp+184], x9
	mul	x9, t0
	mov	[rsp+76], x9
	mul	x2, x15
	mov	[rsp+108], x2
	mul	x12, r1
	mov	[rsp+120], x12
	mov	x1, x15
	mov	x13, x15
	mul	x15, t0
	mov	[rsp+104], x15
	mul	r1, t0
	mov	[rsp+84], r1
	mov	[rsp+12], t0
	mov	x15, t0
	mul	t0, t4
	mov	[rsp+128], t0
	mov	t0, r3
	rem	r3, 65536
	div	t4, 65536
	rem	t4, 65536
	mov	t7, r5
	mul	t7, t4
	add	t7, r3
	div	t0, 65536
	rem	t0, 65536
	div	t7, 65536
	rem	t7, 65536
	add	t7, t0
	mov	r3, r6
	mov	[rsp+156], t2
	mul	r3, t2
	mov	t0, x7
	mul	t0, t2
	div	t0, 65536
	rem	t0, 65536
	add	t0, r3
	mov	r3, r0
	mov	[rsp+20], t4
	mul	r3, t4
	add	r3, t7
	mov	t7, t0
	rem	t0, 65536
	mul	x7, t4
	add	x7, t0
	div	t7, 65536
	rem	t7, 65536
	div	x7, 65536
	rem	x7, 65536
	add	x7, t7
	mul	r6, t4
	add	r6, x7
	add	r2, r3
add	r3, -2147483648
	mov	t4, [rsp+88]
	add	t4, r2
	mov	t7, r2
add	t7, -2147483648
	inline execute store success score r3 vm_regs if score t7 vm_regs < r3 vm_regs
	add	r3, r6
	mov	t0, r0
	mov	r1, [rsp+176]
	mul	t0, r1
	mov	x2, r5
	mul	x2, r1
	div	x2, 65536
	rem	x2, 65536
	add	x2, t0
	mov	t0, r3
	mov	r1, [rsp+164]
	add	r3, r1
	mov	x6, x2
	rem	x2, 65536
	mov	[rsp+16], x11
	mul	r5, x11
	add	r5, x2
	div	x6, 65536
	rem	x6, 65536
	div	r5, 65536
	rem	r5, 65536
	add	r5, x6
	mul	r0, x11
	add	r0, r5
	mov	r1, x1
	rem	r1, 65536
	mov	x1, [rsp+148]
	div	x1, 65536
	rem	x1, 65536
	mov	x4, [rsp+212]
	rem	x4, 65536
	mov	x2, x1
	mul	x2, r1
	mov	x7, x4
	mul	x7, r1
	mov	r2, r1
	div	x7, 65536
	rem	x7, 65536
	add	x7, x2
	mov	x6, t4
add	x6, -2147483648
	inline execute store success score t7 vm_regs if score x6 vm_regs < t7 vm_regs
	add	t7, r0
	mov	x2, x7
	rem	x7, 65536
	div	x13, 65536
	rem	x13, 65536
	mov	x12, x4
	mul	x12, x13
	mov	r0, x13
	mov	[rsp+164], r0
	add	x12, x7
	div	x2, 65536
	rem	x2, 65536
	div	x12, 65536
	rem	x12, 65536
	add	x12, x2
	mov	r1, [rsp+172]
	mov	x2, r1
	mov	[rsp+160], r2
	mul	x2, r2
	mov	x13, [rsp+168]
	mov	x7, x13
	mul	x7, r2
	div	x7, 65536
	rem	x7, 65536
	add	x7, x2
	mov	x2, x1
	mul	x2, r0
	add	x2, x12
	mov	x12, x7
	rem	x7, 65536
	mul	x13, r0
	add	x13, x7
	div	x12, 65536
	rem	x12, 65536
	div	x13, 65536
	rem	x13, 65536
	add	x13, x12
	mov	x7, r1
	mul	x7, r0
	add	x7, x13
	add	x10, x2
add	x2, -2147483648
	add	t5, x10
add	x10, -2147483648
	inline execute store success score x12 vm_regs if score x10 vm_regs < x2 vm_regs
	add	x12, x7
add	t0, -2147483648
	add	t7, r3
add	r3, -2147483648
	inline execute store success score t0 vm_regs if score r3 vm_regs < t0 vm_regs
	add	t0, t1
	mov	x2, x12
	add	x12, rax
	mov	r0, x1
	mov	r1, [rsp+220]
	mul	r0, r1
	mov	[rsp+212], x4
	mov	x7, x4
	mul	x7, r1
	div	x7, 65536
	rem	x7, 65536
	add	x7, r0
	mov	r1, x12
	add	x12, t7
add	t7, -2147483648
	inline execute store success score r3 vm_regs if score t7 vm_regs < r3 vm_regs
	add	r3, t0
	mov	t0, x7
	rem	x7, 65536
	mov	r0, x4
	mov	r5, [rsp+216]
	mul	r0, r5
	add	r0, x7
	div	t0, 65536
	rem	t0, 65536
	div	r0, 65536
	rem	r0, 65536
	add	r0, t0
	mov	t0, x1
	mul	t0, r5
	add	x3, x8
	add	t0, r0
	mov	r0, x3
	mov	x5, x3
add	r0, -2147483648
add	x8, -2147483648
	inline execute store success score r0 vm_regs if score r0 vm_regs < x8 vm_regs
	mov	x7, t4
	add	x7, r0
	add	x7, t5
add	t5, -2147483648
	inline execute store success score t3 vm_regs if score t5 vm_regs < x10 vm_regs
	add	t3, t0
add	x2, -2147483648
add	r1, -2147483648
	inline execute store success score t0 vm_regs if score r1 vm_regs < x2 vm_regs
	mov	x2, [rsp+152]
	add	t0, x2
	add	t0, r3
	mov	x2, x12
add	x2, -2147483648
	inline execute store success score r1 vm_regs if score x2 vm_regs < r1 vm_regs
	add	r1, t0
	add	x12, t3
	mov	t0, x7
add	t0, -2147483648
	inline execute store success score t0 vm_regs if score t0 vm_regs < x6 vm_regs
	inline execute store success score t3 vm_regs if score x7 vm_regs = t4 vm_regs
	sub	r0, t0
	mul	r0, t3
	add	r0, t0
	rem	x0, 65536
	mov	t4, [rsp+204]
	div	t4, 65536
	rem	t4, 65536
	mov	r5, [rsp+228]
	rem	r5, 65536
	mov	t0, t4
	mul	t0, x0
	mov	t3, r5
	mov	t1, r5
	mul	t3, x0
	div	t3, 65536
	rem	t3, 65536
	add	t3, t0
	add	r0, x12
	mov	x6, x12
add	x6, -2147483648
	inline execute store success score x4 vm_regs if score x6 vm_regs < x2 vm_regs
	add	x4, r1
	mov	r1, t3
	rem	t3, 65536
	mov	x9, [rsp+4]
	div	x9, 65536
	rem	x9, 65536
	mov	t0, t1
	mul	t0, x9
	add	t0, t3
	div	r1, 65536
	rem	r1, 65536
	div	t0, 65536
	rem	t0, 65536
	add	t0, r1
	mov	rax, [rsp+188]
	div	rax, 65536
	rem	rax, 65536
	mov	r2, [rsp+192]
	rem	r2, 65536
	mov	r1, rax
	mov	t2, rax
	mul	r1, x0
	mov	t3, r2
	mov	x3, r2
	mul	t3, x0
	div	t3, 65536
	rem	t3, 65536
	add	t3, r1
	mov	r1, t4
	mul	r1, x9
	add	r1, t0
	mov	t0, t3
	rem	t3, 65536
	mov	x2, x3
	mul	x2, x9
	add	x2, t3
	div	t0, 65536
	rem	t0, 65536
	div	x2, 65536
	rem	x2, 65536
	add	x2, t0
	mov	t0, t2
	mul	t0, x9
	add	t0, x2
	mov	t3, [rsp+8]
	add	t3, r1
add	r1, -2147483648
	mov	r2, [rsp+196]
	add	r2, t3
add	t3, -2147483648
	inline execute store success score r5 vm_regs if score t3 vm_regs < r1 vm_regs
	add	r5, t0
	rem	x14, 65536
	mov	r1, t4
	mov	[rsp+204], t4
	mul	r1, x14
	mov	x2, t1
	mov	[rsp+228], x2
	mov	t0, x2
	mul	t0, x14
	div	t0, 65536
	rem	t0, 65536
	add	t0, r1
	mov	rax, [rsp+184]
	div	rax, 65536
	rem	rax, 65536
	mov	r1, t0
	rem	t0, 65536
	mul	x2, rax
	mov	t1, rax
	add	x2, t0
	div	r1, 65536
	rem	r1, 65536
	div	x2, 65536
	rem	x2, 65536
	add	x2, r1
	mov	r1, t4
	mul	r1, t1
	add	r1, x2
	mov	x2, r5
	mov	r6, [rsp+208]
	add	r5, r6
	mov	t0, r2
	mov	rax, r2
add	t0, -2147483648
	inline execute store success score t3 vm_regs if score t0 vm_regs < t3 vm_regs
	add	t3, r1
	mov	r1, r5
	add	r5, t3
	inline execute store success score t3 vm_regs if score x4 vm_regs = r3 vm_regs
add	r3, -2147483648
	mov	x13, x4
add	x13, -2147483648
	inline execute store success score x12 vm_regs if score x13 vm_regs < r3 vm_regs
	inline execute store success score t7 vm_regs if score x6 vm_regs < t7 vm_regs
	sub	t7, x12
	mul	t7, t3
	mov	r3, r5
	add	r5, r0
add	r0, -2147483648
	inline execute store success score t3 vm_regs if score r0 vm_regs < x6 vm_regs
	add	x4, t3
	add	t7, x12
	mov	x12, x4
add	x12, -2147483648
	inline execute store success score x12 vm_regs if score x12 vm_regs < x13 vm_regs
	inline execute store success score r0 vm_regs if score r0 vm_regs >= x6 vm_regs
	sub	t3, x12
	mul	r0, t3
	add	r0, x12
	mov	[rsp+188], t2
	mov	t3, t2
	mul	t3, x14
	mov	x12, x3
	mov	[rsp+192], x12
	mov	x6, x12
	mul	x6, x14
	div	x6, 65536
	rem	x6, 65536
	add	x6, t3
	mov	t3, r0
	add	r0, t7
	mov	t7, x6
	rem	x6, 65536
	mov	[rsp+184], t1
	mul	x12, t1
	add	x12, x6
	div	t7, 65536
	rem	t7, 65536
	div	x12, 65536
	rem	x12, 65536
	add	x12, t7
	mov	t7, t2
	mul	t7, t1
	add	t7, x12
add	x2, -2147483648
add	r1, -2147483648
	inline execute store success score x2 vm_regs if score r1 vm_regs < x2 vm_regs
	mov	r6, x5
	mov	r2, [rsp+200]
	add	r6, r2
	mov	[rsp+208], r6
	add	x2, t7
	mov	t7, r6
add	t7, -2147483648
add	r2, -2147483648
	inline execute store success score x6 vm_regs if score t7 vm_regs < r2 vm_regs
	mov	x10, rax
	add	x7, x10
add	r3, -2147483648
	inline execute store success score x13 vm_regs if score r3 vm_regs < r1 vm_regs
	add	x7, x6
	add	x13, x2
	mov	r1, x7
add	r1, -2147483648
	inline execute store success score r1 vm_regs if score r1 vm_regs < t0 vm_regs
	inline execute store success score t0 vm_regs if score x7 vm_regs = x10 vm_regs
	sub	x6, r1
	mul	x6, t0
	rem	r7, 65536
	mov	rax, [rsp+40]
	div	rax, 65536
	rem	rax, 65536
	mov	x8, [rsp+44]
	rem	x8, 65536
	mov	t0, rax
	mul	t0, r7
	mov	t7, x8
	mul	t7, r7
	div	t7, 65536
	rem	t7, 65536
	add	t7, t0
	add	x6, r1
	mov	r1, t7
	rem	t7, 65536
	div	r4, 65536
	rem	r4, 65536
	mov	t0, x8
	mul	t0, r4
	add	t0, t7
	div	r1, 65536
	rem	r1, 65536
	div	t0, 65536
	rem	t0, 65536
	add	t0, r1
	mov	x10, [rsp+12]
	div	x10, 65536
	rem	x10, 65536
	rem	x15, 65536
	mov	r1, x10
	mul	r1, r7
	mul	r7, x15
	div	r7, 65536
	rem	r7, 65536
	add	r7, r1
	mov	r1, rax
	mul	r1, r4
	add	r1, t0
	mov	t0, r7
	rem	r7, 65536
	mov	t7, x15
	mul	t7, r4
	add	t7, r7
	div	t0, 65536
	rem	t0, 65536
	div	t7, 65536
	rem	t7, 65536
	add	t7, t0
	mul	r4, x10
	add	r4, t7
	add	t6, r1
add	r1, -2147483648
	mov	t4, [rsp+48]
	add	t4, t6
add	t6, -2147483648
	inline execute store success score r7 vm_regs if score t6 vm_regs < r1 vm_regs
	add	r7, r4
	mov	r4, [rsp+28]
	rem	r4, 65536
	mov	x2, x10
	mul	x2, r4
	mov	r1, x15
	mul	r1, r4
	mov	r2, rax
	mul	r2, r4
	mul	r4, x8
	div	r4, 65536
	rem	r4, 65536
	add	r4, r2
	mov	t1, [rsp+64]
	div	t1, 65536
	rem	t1, 65536
	mov	r2, r4
	rem	r4, 65536
	mov	r6, r4
	mov	r4, x8
	mul	r4, t1
	add	r4, r6
	div	r2, 65536
	rem	r2, 65536
	div	r4, 65536
	rem	r4, 65536
	add	r4, r2
	mov	x12, x15
	mul	x12, t1
	mov	t7, x10
	mul	t7, t1
	mul	t1, rax
	add	t1, r4
	mov	t2, t1
	mov	r2, r7
	mov	r4, [rsp+68]
	add	r7, r4
	mov	r4, -1
	sub	r4, x7
	mov	t5, t4
	inline execute store success score t4 vm_regs if score t5 vm_regs = r4 vm_regs
add	t5, -2147483648
	inline execute store success score r4 vm_regs if score t5 vm_regs < t6 vm_regs
	add	r4, t2
	mov	t0, r7
	add	r7, r4
	add	x4, x13
	add	x6, r5
add	r5, -2147483648
	inline execute store success score x3 vm_regs if score r5 vm_regs < r3 vm_regs
	add	x4, x3
	inline execute store success score r3 vm_regs if score x4 vm_regs = x13 vm_regs
add	x13, -2147483648
	mov	x5, x4
add	x5, -2147483648
	inline execute store success score x13 vm_regs if score x5 vm_regs < x13 vm_regs
	sub	x3, x13
	mul	x3, r3
	mov	r4, r7
	add	r7, x6
add	x6, -2147483648
	inline execute store success score x11 vm_regs if score x6 vm_regs < r5 vm_regs
	add	x4, x11
	add	x3, x13
	mov	r3, x4
add	r3, -2147483648
	inline execute store success score x5 vm_regs if score r3 vm_regs < x5 vm_regs
	inline execute store success score r3 vm_regs if score x6 vm_regs >= r5 vm_regs
	sub	x11, x5
	mul	r3, x11
	add	r3, x5
	div	r1, 65536
	rem	r1, 65536
	add	r1, x2
add	t3, -2147483648
	add	x3, r0
add	r0, -2147483648
	inline execute store success score r5 vm_regs if score r0 vm_regs < t3 vm_regs
	add	r3, x3
add	x3, -2147483648
	inline execute store success score r0 vm_regs if score x3 vm_regs < r0 vm_regs
	add	r0, r5
	mov	r5, r1
	rem	r1, 65536
	add	x12, r1
	div	r5, 65536
	rem	r5, 65536
	div	x12, 65536
	rem	x12, 65536
	add	x12, r5
	add	t7, x12
add	r2, -2147483648
add	t0, -2147483648
	inline execute store success score r1 vm_regs if score t0 vm_regs < r2 vm_regs
	add	r1, t7
add	r4, -2147483648
	inline execute store success score r2 vm_regs if score r4 vm_regs < t0 vm_regs
	add	r2, r1
	mov	r1, x7
	div	r1, 1073741824
	div	r1, 2
	mul	r1, -2147483648
	mov	r5, x7
	sub	r5, r1
	add	r5, r5
	sub	x7, r5
add	x7, 2147483647
	inline execute store success score r1 vm_regs if score t5 vm_regs > x7 vm_regs
	mov	r5, [rsp+180]
	mov	t3, [rsp+208]
	mov	r5, t3
	div	r5, 1073741824
	div	r5, 2
	mul	r5, -2147483648
	mov	t0, t3
	sub	t0, r5
	add	t0, t0
	sub	t3, t0
add	t3, 2147483647
	mov	r5, [rsp+24]
add	r5, -2147483648
	inline execute store success score r5 vm_regs if score r5 vm_regs > t3 vm_regs
	sub	r5, r1
	mul	t4, r5
	add	t4, r1
	add	x4, r2
	add	t4, r7
add	r7, -2147483648
	inline execute store success score r1 vm_regs if score r7 vm_regs < r4 vm_regs
	add	x4, r1
	inline execute store success score r4 vm_regs if score x4 vm_regs = r2 vm_regs
add	r2, -2147483648
	mov	r5, x4
add	r5, -2147483648
	inline execute store success score r2 vm_regs if score r5 vm_regs < r2 vm_regs
	sub	r1, r2
	mul	r1, r4
	add	r1, r2
	add	r1, r3
add	r3, -2147483648
	inline execute store success score r4 vm_regs if score r3 vm_regs < x3 vm_regs
	mov	r2, t4
add	r2, -2147483648
	inline execute store success score t0 vm_regs if score r2 vm_regs < r7 vm_regs
	add	x4, t0
	add	r4, r0
	mov	r0, x4
add	r0, -2147483648
	inline execute store success score r0 vm_regs if score r0 vm_regs < r5 vm_regs
	inline execute store success score r5 vm_regs if score r2 vm_regs >= r7 vm_regs
	sub	t0, r0
	mul	r5, t0
	mov	r2, x1
	mov	t2, [rsp+156]
	mul	r2, t2
	mov	r6, [rsp+212]
	mov	r7, r6
	mul	r7, t2
	div	r7, 65536
	rem	r7, 65536
	add	r7, r2
	add	r5, r0
	mov	r0, r7
	rem	r7, 65536
	mov	r2, r6
	mov	t0, r6
	mov	x12, [rsp+20]
	mul	r2, x12
	add	r2, r7
	div	r0, 65536
	rem	r0, 65536
	div	r2, 65536
	rem	r2, 65536
	add	r2, r0
	mov	r0, x1
	mov	x11, [rsp+176]
	mul	r0, x11
	mov	r7, t0
	mul	r7, x11
	div	r7, 65536
	rem	r7, 65536
	add	r7, r0
	mov	r0, x1
	mul	r0, x12
	add	r0, r2
	mov	r2, r7
	rem	r7, 65536
	mov	x13, [rsp+16]
	mul	t0, x13
	add	t0, r7
	div	r2, 65536
	rem	r2, 65536
	div	t0, 65536
	rem	t0, 65536
	add	t0, r2
	mov	t3, [rsp+172]
	mov	r2, t3
	mul	r2, t2
	mov	t5, [rsp+168]
	mov	r7, t5
	mul	r7, t2
	div	r7, 65536
	rem	r7, 65536
	add	r7, r2
	mul	x1, x13
	add	x1, t0
	mov	r2, r7
	rem	r7, 65536
	mov	t0, t5
	mov	t7, t5
	mul	t0, x12
	add	t0, r7
	div	r2, 65536
	rem	r2, 65536
	div	t0, 65536
	rem	t0, 65536
	add	t0, r2
	mov	r2, t3
	mov	t5, t3
	mul	r2, x12
	add	r2, t0
	mov	t1, [rsp+32]
	add	t1, r0
add	r0, -2147483648
	mov	r7, t1
add	r7, -2147483648
	inline execute store success score r0 vm_regs if score r7 vm_regs < r0 vm_regs
	add	r0, r2
	mov	r2, [rsp+144]
	add	t1, r2
	mov	r2, r0
	mov	t0, [rsp+140]
	add	r0, t0
	mov	t0, t1
add	t0, -2147483648
	inline execute store success score r7 vm_regs if score t0 vm_regs < r7 vm_regs
	add	r7, x1
	mov	t3, r0
	add	r0, r7
	add	r5, r1
add	r1, -2147483648
	inline execute store success score r3 vm_regs if score r1 vm_regs < r3 vm_regs
	add	r3, r4
	mov	r4, r0
	add	r0, r5
add	r5, -2147483648
	inline execute store success score x3 vm_regs if score r5 vm_regs < r1 vm_regs
	mov	r1, t5
	mul	r1, x11
	mov	r7, t7
	mov	r5, r7
	mul	r5, x11
	div	r5, 65536
	rem	r5, 65536
	add	r5, r1
	add	x3, r3
	mov	r1, r5
	rem	r5, 65536
	mul	r7, x13
	add	r7, r5
	div	r1, 65536
	rem	r1, 65536
	div	r7, 65536
	rem	r7, 65536
	mov	r3, [rsp+36]
	add	t4, r3
	add	r7, r1
	mov	r1, t4
add	r1, -2147483648
add	r3, -2147483648
	inline execute store success score r1 vm_regs if score r1 vm_regs < r3 vm_regs
	add	x4, t1
	mov	r3, t5
	mul	r3, x13
	add	x4, r1
	add	r3, r7
	mov	r7, r3
	mov	r3, x4
add	r3, -2147483648
	inline execute store success score r3 vm_regs if score r3 vm_regs < t0 vm_regs
	inline execute store success score r5 vm_regs if score x4 vm_regs = t1 vm_regs
	sub	r1, r3
	mul	r1, r5
	add	r1, r3
add	r2, -2147483648
add	t3, -2147483648
	inline execute store success score r2 vm_regs if score t3 vm_regs < r2 vm_regs
	add	r2, r7
add	r4, -2147483648
	inline execute store success score r3 vm_regs if score r4 vm_regs < t3 vm_regs
	add	r3, r2
	mov	t1, [rsp+204]
	mov	r2, t1
	mov	r5, [rsp+160]
	mul	r2, r5
	mov	t5, [rsp+228]
	mov	t3, t5
	mul	t3, r5
	mov	r6, r5
	div	t3, 65536
	rem	t3, 65536
	add	t3, r2
	add	x3, r3
	mov	r5, r0
add	r5, -2147483648
	inline execute store success score t2 vm_regs if score r5 vm_regs < r4 vm_regs
	add	x3, t2
	inline execute store success score r2 vm_regs if score x3 vm_regs = r3 vm_regs
add	r3, -2147483648
	mov	r7, x3
add	r7, -2147483648
	inline execute store success score t0 vm_regs if score r7 vm_regs < r3 vm_regs
	sub	t2, t0
	mul	t2, r2
	mov	r2, t3
	rem	t3, 65536
	mov	r3, t5
	mov	x2, [rsp+164]
	mul	r3, x2
	add	r3, t3
	div	r2, 65536
	rem	r2, 65536
	div	r3, 65536
	rem	r3, 65536
	add	r3, r2
	mov	r2, t1
	mov	x5, [rsp+220]
	mul	r2, x5
	mov	t3, t5
	mul	t3, x5
	div	t3, 65536
	rem	t3, 65536
	add	t3, r2
	mov	r2, t1
	mov	r4, t1
	mul	r2, x2
	mov	x1, x2
	add	r2, r3
	mov	r3, t3
	rem	t3, 65536
	mov	x7, [rsp+216]
	mul	t5, x7
	add	t5, t3
	div	r3, 65536
	rem	r3, 65536
	div	t5, 65536
	rem	t5, 65536
	add	t5, r3
	mov	t1, [rsp+188]
	mov	r3, t1
	mul	r3, r6
	mov	x2, [rsp+192]
	mov	t3, x2
	mul	t3, r6
	div	t3, 65536
	rem	t3, 65536
	add	t3, r3
	mov	t7, r4
	mul	t7, x7
	mov	r6, x7
	add	t7, t5
	mov	r3, t3
	rem	t3, 65536
	mov	t5, x2
	mul	t5, x1
	add	t5, t3
	div	r3, 65536
	rem	r3, 65536
	div	t5, 65536
	rem	t5, 65536
	add	t5, r3
	mov	t3, t1
	mov	x7, t1
	mul	t3, x1
	add	t3, t5
	mov	t1, [rsp+52]
	add	t1, r2
add	r2, -2147483648
	mov	t5, t1
add	t5, -2147483648
	inline execute store success score r3 vm_regs if score t5 vm_regs < r2 vm_regs
	add	r3, t3
	mov	r2, [rsp+60]
	add	t1, r2
	mov	r2, r3
	mov	t3, [rsp+56]
	add	r3, t3
	mov	t3, t1
add	t3, -2147483648
	inline execute store success score t5 vm_regs if score t3 vm_regs < t5 vm_regs
	add	t5, t7
	mov	t7, r3
	add	r3, t5
	add	r0, r1
	mov	r1, r3
	add	r3, r0
add	r0, -2147483648
	inline execute store success score t5 vm_regs if score r0 vm_regs < r5 vm_regs
	add	x3, t5
	add	t2, t0
	mov	t0, x3
add	t0, -2147483648
	inline execute store success score r7 vm_regs if score t0 vm_regs < r7 vm_regs
	inline execute store success score r5 vm_regs if score r0 vm_regs >= r5 vm_regs
	sub	t5, r7
	mul	r5, t5
	mov	r0, x7
	mul	r0, x5
	mov	t0, x2
	mul	t0, x5
	div	t0, 65536
	rem	t0, 65536
	add	t0, r0
	add	r5, r7
	mov	r0, t0
	rem	t0, 65536
	mov	t5, x2
	mul	t5, r6
	add	t5, t0
	div	r0, 65536
	rem	r0, 65536
	div	t5, 65536
	rem	t5, 65536
	mov	r7, [rsp+224]
	add	t4, r7
	add	t5, r0
	mov	r0, t4
add	r0, -2147483648
add	r7, -2147483648
	inline execute store success score r7 vm_regs if score r0 vm_regs < r7 vm_regs
	add	x4, t1
	mov	r0, x7
	mul	r0, r6
	add	x4, r7
	add	r0, t5
	mov	t0, x4
add	t0, -2147483648
	inline execute store success score t0 vm_regs if score t0 vm_regs < t3 vm_regs
	inline execute store success score t3 vm_regs if score x4 vm_regs = t1 vm_regs
	sub	r7, t0
	mul	r7, t3
	add	r7, t0
add	r2, -2147483648
add	t7, -2147483648
	inline execute store success score r2 vm_regs if score t7 vm_regs < r2 vm_regs
	add	r2, r0
add	r1, -2147483648
	inline execute store success score r0 vm_regs if score r1 vm_regs < t7 vm_regs
	add	r0, r2
	mov	r2, rax
	mul	r2, x0
	mov	t3, x8
	mul	t3, x0
	div	t3, 65536
	rem	t3, 65536
	add	t3, r2
	add	x3, r0
	mov	t0, r3
add	t0, -2147483648
	inline execute store success score r1 vm_regs if score t0 vm_regs < r1 vm_regs
	add	x3, r1
	inline execute store success score r2 vm_regs if score x3 vm_regs = r0 vm_regs
add	r0, -2147483648
	mov	t5, x3
add	t5, -2147483648
	inline execute store success score x6 vm_regs if score t5 vm_regs < r0 vm_regs
	sub	r1, x6
	mul	r1, r2
	mov	r0, t3
	rem	t3, 65536
	mov	r2, x8
	mul	r2, x9
	add	r2, t3
	div	r0, 65536
	rem	r0, 65536
	div	r2, 65536
	rem	r2, 65536
	add	r2, r0
	mov	r0, rax
	mul	r0, x14
	mov	t3, x8
	mul	t3, x14
	div	t3, 65536
	rem	t3, 65536
	add	t3, r0
	mov	r0, rax
	mul	r0, x9
	add	r0, r2
	mov	r2, t3
	rem	t3, 65536
	mov	t7, x8
	mov	x5, [rsp+184]
	mul	t7, x5
	add	t7, t3
	div	r2, 65536
	rem	r2, 65536
	div	t7, 65536
	rem	t7, 65536
	add	t7, r2
	mov	r2, x10
	mul	r2, x0
	mul	x0, x15
	div	x0, 65536
	rem	x0, 65536
	add	x0, r2
	mov	r2, rax
	mul	r2, x5
	add	r2, t7
	mov	t3, x0
	rem	x0, 65536
	mov	t7, x15
	mul	t7, x9
	add	t7, x0
	div	t3, 65536
	rem	t3, 65536
	div	t7, 65536
	rem	t7, 65536
	add	t7, t3
	mul	x9, x10
	add	x9, t7
	mov	t1, [rsp+72]
	add	t1, r0
add	r0, -2147483648
	mov	r6, t1
add	r6, -2147483648
	inline execute store success score r0 vm_regs if score r6 vm_regs < r0 vm_regs
	add	r0, x9
	mov	t3, [rsp+80]
	add	t1, t3
	mov	t3, r0
	mov	t6, [rsp+76]
	add	r0, t6
	mov	t7, t1
	mov	t6, t1
add	t7, -2147483648
	inline execute store success score r6 vm_regs if score t7 vm_regs < r6 vm_regs
	add	r6, r2
	mov	r2, r0
	add	r0, r6
	add	r3, r7
	mov	r6, r0
	add	r0, r3
add	r3, -2147483648
	inline execute store success score r7 vm_regs if score r3 vm_regs < t0 vm_regs
	add	x3, r7
	add	r1, x6
	mov	x6, [rsp+84]
	mov	x1, x3
add	x1, -2147483648
	inline execute store success score t5 vm_regs if score x1 vm_regs < t5 vm_regs
	inline execute store success score r3 vm_regs if score r3 vm_regs >= t0 vm_regs
	sub	r7, t5
	mul	r3, r7
	mov	r7, x10
	mul	r7, x14
	mul	x14, x15
	div	x14, 65536
	rem	x14, 65536
	add	x14, r7
	add	r3, t5
	mov	r7, x14
	rem	x14, 65536
	mov	t0, x15
	mul	t0, x5
	add	t0, x14
	div	r7, 65536
	rem	r7, 65536
	div	t0, 65536
	rem	t0, 65536
	mov	t1, [rsp+92]
	add	t4, t1
	mov	[rsp+224], t4
	add	t0, r7
add	t4, -2147483648
add	t1, -2147483648
	inline execute store success score r7 vm_regs if score t4 vm_regs < t1 vm_regs
	add	x4, t6
	mov	t1, x5
	mul	t1, x10
	add	x4, r7
	add	t1, t0
	mov	t4, t1
	mov	t0, x4
add	t0, -2147483648
	inline execute store success score t0 vm_regs if score t0 vm_regs < t7 vm_regs
	inline execute store success score t1 vm_regs if score x4 vm_regs = t6 vm_regs
	sub	r7, t0
	mul	r7, t1
	add	r7, t0
add	t3, -2147483648
add	r2, -2147483648
	inline execute store success score t0 vm_regs if score r2 vm_regs < t3 vm_regs
	add	t0, t4
add	r6, -2147483648
	inline execute store success score r2 vm_regs if score r6 vm_regs < r2 vm_regs
	add	r2, t0
	mov	t0, r0
	add	r0, r7
	add	x3, r2
add	t0, -2147483648
	inline execute store success score t3 vm_regs if score t0 vm_regs < r6 vm_regs
	add	x3, t3
	inline execute store success score r6 vm_regs if score x3 vm_regs = r2 vm_regs
add	r2, -2147483648
	mov	r7, x3
add	r7, -2147483648
	inline execute store success score r2 vm_regs if score r7 vm_regs < r2 vm_regs
	sub	t3, r2
	mul	t3, r6
	mov	r6, r0
add	r6, -2147483648
	inline execute store success score t1 vm_regs if score r6 vm_regs < t0 vm_regs
	add	x3, t1
	add	t3, r2
	mov	r2, x3
add	r2, -2147483648
	inline execute store success score r2 vm_regs if score r2 vm_regs < r7 vm_regs
	inline execute store success score t5 vm_regs if score r6 vm_regs >= t0 vm_regs
	sub	t1, r2
	mul	t5, t1
	mov	r6, r4
	mov	x5, [rsp+156]
	mul	r6, x5
	mov	t0, [rsp+228]
	mov	r7, t0
	mul	r7, x5
	div	r7, 65536
	rem	r7, 65536
	add	r7, r6
	add	t5, r2
	mov	r2, r7
	rem	r7, 65536
	mov	r6, t0
	mul	r6, x12
	add	r6, r7
	div	r2, 65536
	rem	r2, 65536
	div	r6, 65536
	rem	r6, 65536
	add	r6, r2
	mov	r2, r4
	mul	r2, x11
	mov	r7, t0
	mul	r7, x11
	div	r7, 65536
	rem	r7, 65536
	add	r7, r2
	mov	r2, r4
	mov	t1, r4
	mul	r2, x12
	add	r2, r6
	mov	r6, r7
	rem	r7, 65536
	mul	t0, x13
	add	t0, r7
	mov	r7, t0
	div	r6, 65536
	rem	r6, 65536
	div	r7, 65536
	rem	r7, 65536
	add	r7, r6
	mov	t0, r7
	mov	r6, x7
	mul	r6, x5
	mov	r7, x2
	mul	r7, x5
	div	r7, 65536
	rem	r7, 65536
	add	r7, r6
	mov	r6, t1
	mul	r6, x13
	add	r6, t0
	mov	t4, r6
	mov	r6, r7
	rem	r7, 65536
	mov	t0, x2
	mov	r4, x2
	mul	t0, x12
	add	t0, r7
	div	r6, 65536
	rem	r6, 65536
	div	t0, 65536
	rem	t0, 65536
	add	t0, r6
	mov	r6, x7
	mul	r6, x12
	add	r6, t0
	mov	t1, [rsp+96]
	add	t1, r2
add	r2, -2147483648
	mov	r7, t1
add	r7, -2147483648
	inline execute store success score t0 vm_regs if score r7 vm_regs < r2 vm_regs
	add	t0, r6
	mov	r6, [rsp+100]
	add	r0, r6
	mov	r2, [rsp+132]
	add	t1, r2
	mov	r2, r0
add	r2, -2147483648
add	r6, -2147483648
	inline execute store success score t6 vm_regs if score r2 vm_regs < r6 vm_regs
	add	x3, t1
	mov	r2, t1
add	r2, -2147483648
	inline execute store success score r7 vm_regs if score r2 vm_regs < r7 vm_regs
	add	x3, t6
	add	r7, t4
	mov	r6, x3
add	r6, -2147483648
	inline execute store success score r2 vm_regs if score r6 vm_regs < r2 vm_regs
	inline execute store success score r6 vm_regs if score x3 vm_regs = t1 vm_regs
	sub	t6, r2
	mul	t6, r6
	mov	r6, rax
	mov	x0, [rsp+160]
	mul	r6, x0
	mov	t1, x8
	mul	t1, x0
	div	t1, 65536
	rem	t1, 65536
	add	t1, r6
	add	t6, r2
	mov	r2, t1
	rem	t1, 65536
	mov	r6, x8
	mov	t4, [rsp+164]
	mul	r6, t4
	add	r6, t1
	div	r2, 65536
	rem	r2, 65536
	div	r6, 65536
	rem	r6, 65536
	add	r6, r2
	mov	r2, rax
	mov	x14, [rsp+220]
	mul	r2, x14
	mov	t1, x8
	mul	t1, x14
	div	t1, 65536
	rem	t1, 65536
	add	t1, r2
	mov	r2, rax
	mul	r2, t4
	add	r2, r6
	mov	r6, t1
	rem	t1, 65536
	mov	t7, x8
	mov	x9, [rsp+216]
	mul	t7, x9
	add	t7, t1
	div	r6, 65536
	rem	r6, 65536
	div	t7, 65536
	rem	t7, 65536
	add	t7, r6
	mov	r6, x10
	mul	r6, x0
	mul	x0, x15
	div	x0, 65536
	rem	x0, 65536
	add	x0, r6
	mov	r6, rax
	mul	r6, x9
	add	r6, t7
	mov	t1, x0
	rem	x0, 65536
	mov	t7, x15
	mul	t7, t4
	add	t7, x0
	div	t1, 65536
	rem	t1, 65536
	div	t7, 65536
	rem	t7, 65536
	add	t7, t1
	mov	t1, t4
	mul	t1, x10
	add	t1, t7
	mov	t4, [rsp+104]
	add	t4, r2
add	r2, -2147483648
	mov	t7, t4
add	t7, -2147483648
	inline execute store success score x0 vm_regs if score t7 vm_regs < r2 vm_regs
	add	x0, t1
	mov	t1, [rsp+108]
	add	r0, t1
	mov	r2, [rsp+120]
	add	t4, r2
	mov	r2, r0
add	r2, -2147483648
add	t1, -2147483648
	inline execute store success score t1 vm_regs if score r2 vm_regs < t1 vm_regs
	add	x3, t4
	mov	r2, t4
add	r2, -2147483648
	inline execute store success score x1 vm_regs if score r2 vm_regs < t7 vm_regs
	add	x3, t1
	add	x1, r6
	mov	r6, x3
add	r6, -2147483648
	inline execute store success score r2 vm_regs if score r6 vm_regs < r2 vm_regs
	inline execute store success score r6 vm_regs if score x3 vm_regs = t4 vm_regs
	sub	t1, r2
	mul	t1, r6
	mov	r6, x10
	mul	r6, x11
	mov	t7, x15
	mul	t7, x11
	div	t7, 65536
	rem	t7, 65536
	add	t7, r6
	add	t1, r2
	mov	r2, t7
	rem	t7, 65536
	mov	x2, x15
	mul	x2, x13
	add	x2, t7
	div	r2, 65536
	rem	r2, 65536
	div	x2, 65536
	rem	x2, 65536
	add	x2, r2
	mov	r2, x7
	mul	r2, x11
	mov	t7, r4
	mul	t7, x11
	div	t7, 65536
	rem	t7, 65536
	add	t7, r2
	mov	r6, x10
	mul	r6, x13
	add	r6, x2
	mov	r2, t7
	rem	t7, 65536
	mov	x2, x13
	mul	r4, x2
	add	r4, t7
	mov	t7, r5
	add	r5, t2
	div	r2, 65536
	rem	r2, 65536
	div	r4, 65536
	rem	r4, 65536
	add	r4, r2
	mov	r2, r5
	add	r5, r1
	mul	x7, x2
	add	x7, r4
	mov	r1, r5
	add	r5, r3
add	t7, -2147483648
add	r2, -2147483648
	inline execute store success score r3 vm_regs if score r2 vm_regs < t7 vm_regs
add	r1, -2147483648
	inline execute store success score r2 vm_regs if score r1 vm_regs < r2 vm_regs
	add	r2, r3
	mov	r3, r5
	add	r5, t3
add	r3, -2147483648
	inline execute store success score r1 vm_regs if score r3 vm_regs < r1 vm_regs
	add	r1, r2
	mov	r2, r5
add	r2, -2147483648
	inline execute store success score r3 vm_regs if score r2 vm_regs < r3 vm_regs
	mov	t3, [rsp+124]
	add	t3, t0
	add	r3, r1
	mov	r4, t3
	add	t3, r7
	add	r5, t5
	mov	r7, t3
	add	t3, r5
	mov	t4, t3
add	r5, -2147483648
	inline execute store success score r1 vm_regs if score r5 vm_regs < r2 vm_regs
	add	r1, r3
add	t0, -2147483648
add	r4, -2147483648
	inline execute store success score r2 vm_regs if score r4 vm_regs < t0 vm_regs
	add	r2, x7
add	r7, -2147483648
	inline execute store success score r4 vm_regs if score r7 vm_regs < r4 vm_regs
	add	r4, r2
	add	r1, r4
	mov	r2, t4
add	r2, -2147483648
	inline execute store success score r3 vm_regs if score r2 vm_regs < r7 vm_regs
	add	r1, r3
	inline execute store success score r5 vm_regs if score r1 vm_regs = r4 vm_regs
add	r4, -2147483648
	mov	r7, r1
add	r7, -2147483648
	inline execute store success score r4 vm_regs if score r7 vm_regs < r4 vm_regs
	sub	r3, r4
	add	x6, x0
	mul	r3, r5
	mov	r5, x6
	add	x6, x1
	add	t4, t6
	mov	t3, x6
	add	x6, t4
	mov	t0, t4
add	t0, -2147483648
	inline execute store success score t5 vm_regs if score t0 vm_regs < r2 vm_regs
	add	r1, t5
	add	r3, r4
	mov	r4, r1
add	r4, -2147483648
	inline execute store success score r4 vm_regs if score r4 vm_regs < r7 vm_regs
	inline execute store success score t0 vm_regs if score t0 vm_regs >= r2 vm_regs
	sub	t5, r4
	mul	t0, t5
	mov	r2, x10
	mov	r7, x14
	mul	r2, r7
	mul	r7, x15
	div	r7, 65536
	rem	r7, 65536
	add	r7, r2
	add	t0, r4
	mov	r2, r7
	rem	r7, 65536
	mov	r4, x15
	mov	t5, x9
	mul	r4, t5
	add	r4, r7
	div	r2, 65536
	rem	r2, 65536
	div	r4, 65536
	rem	r4, 65536
	add	r4, r2
	mul	t5, x10
	add	t5, r4
add	x0, -2147483648
add	r5, -2147483648
	inline execute store success score r2 vm_regs if score r5 vm_regs < x0 vm_regs
	add	r2, t5
add	t3, -2147483648
	inline execute store success score r4 vm_regs if score t3 vm_regs < r5 vm_regs
	add	r4, r2
	add	r1, r4
	mov	r2, x6
add	r2, -2147483648
	inline execute store success score r7 vm_regs if score r2 vm_regs < t3 vm_regs
	add	r1, r7
	inline execute store success score r5 vm_regs if score r1 vm_regs = r4 vm_regs
add	r4, -2147483648
	mov	t3, r1
add	t3, -2147483648
	inline execute store success score r4 vm_regs if score t3 vm_regs < r4 vm_regs
	sub	r7, r4
	add	x6, t1
	mul	r7, r5
	mov	r5, x6
add	r5, -2147483648
	inline execute store success score t5 vm_regs if score r5 vm_regs < r2 vm_regs
	add	r1, t5
	add	r7, r4
	mov	r4, r1
add	r4, -2147483648
	inline execute store success score r4 vm_regs if score r4 vm_regs < t3 vm_regs
	sub	t5, r4
	inline execute store success score t1 vm_regs if score r5 vm_regs >= r2 vm_regs
	mul	t1, t5
	mov	r2, rax
	mul	r2, x5
	mov	r5, x8
	mul	r5, x5
	div	r5, 65536
	rem	r5, 65536
	add	r5, r2
	add	t1, r4
	mov	r2, r5
	rem	r5, 65536
	mov	r4, x8
	mov	t3, x12
	mul	r4, t3
	add	r4, r5
	div	r2, 65536
	rem	r2, 65536
	div	r4, 65536
	rem	r4, 65536
	add	r4, r2
	mov	r2, x10
	mul	r2, x5
	mul	x5, x15
	div	x5, 65536
	rem	x5, 65536
	add	x5, r2
	mov	r2, rax
	mul	r2, t3
	add	r2, r4
	mov	r4, x5
	rem	x5, 65536
	mul	x15, t3
	add	x15, x5
	div	r4, 65536
	rem	r4, 65536
	div	x15, 65536
	rem	x15, 65536
	add	x15, r4
	mul	x10, t3
	add	x10, x15
	mov	r4, rax
	mov	t2, x11
	mul	r4, t2
	mul	t2, x8
	div	t2, 65536
	rem	t2, 65536
	add	t2, r4
	mov	r4, [rsp+128]
	add	r4, r2
add	r2, -2147483648
	mov	t3, [rsp+116]
	add	t3, r4
add	r4, -2147483648
	inline execute store success score r5 vm_regs if score r4 vm_regs < r2 vm_regs
	add	r5, x10
	mov	r2, t2
	rem	t2, 65536
	mul	x8, x2
	add	x8, t2
	div	r2, 65536
	rem	r2, 65536
	div	x8, 65536
	rem	x8, 65536
	add	x8, r2
	mul	rax, x2
	add	rax, x8
	mov	x15, [rsp+224]
	mov	t2, [rsp+112]
	add	x6, t2
	add	r1, t3
	mov	r2, x6
add	r2, -2147483648
add	t2, -2147483648
	inline execute store success score t2 vm_regs if score r2 vm_regs < t2 vm_regs
	mov	r2, t3
	mov	t4, t3
add	r2, -2147483648
	inline execute store success score t3 vm_regs if score r2 vm_regs < r4 vm_regs
	add	r1, t2
	add	t3, rax
	mov	r4, r1
add	r4, -2147483648
	inline execute store success score r2 vm_regs if score r4 vm_regs < r2 vm_regs
	inline execute store success score r4 vm_regs if score r1 vm_regs = t4 vm_regs
	sub	t2, r2
	mul	t2, r4
	mov	x1, [rsp+180]
	mov	r4, x1
add	r4, 4
	add	t2, r2
	mov	r2, r5
	mov	t4, [rsp+136]
	add	r5, t4
add	r2, -2147483648
	mov	t4, r5
add	t4, -2147483648
	inline execute store success score r2 vm_regs if score t4 vm_regs < r2 vm_regs
	add	r5, t3
	add	r2, r6
	mov	r6, r5
add	r6, -2147483648
	inline execute store success score t3 vm_regs if score r6 vm_regs < t4 vm_regs
	add	r5, r3
	add	t3, r2
	mov	r2, r5
add	r2, -2147483648
	inline execute store success score r3 vm_regs if score r2 vm_regs < r6 vm_regs
	add	r5, t0
	add	r3, t3
	mov	r6, r5
add	r6, -2147483648
	inline execute store success score r2 vm_regs if score r6 vm_regs < r2 vm_regs
	add	r5, r7
	add	r2, r3
	mov	r3, r5
add	r3, -2147483648
	inline execute store success score r6 vm_regs if score r3 vm_regs < r6 vm_regs
	add	r5, t1
	add	r6, r2
	mov	r2, r5
add	r2, -2147483648
	inline execute store success score r7 vm_regs if score r2 vm_regs < r3 vm_regs
	add	r5, t2
	add	r7, r6
	mov	r3, r5
add	r3, -2147483648
	inline execute store success score r3 vm_regs if score r3 vm_regs < r2 vm_regs
	add	r3, r7
	mov	[r4], x15
	mov	r6, x1
add	r6, 8
	mov	[r6], x4
	mov	r7, x1
add	r7, 12
	mov	[r7], r0
	mov	t0, x1
add	t0, 16
	mov	[t0], x3
	mov	t1, x1
add	t1, 20
	mov	[t1], x6
	mov	t2, x1
add	t2, 24
	mov	[t2], r1
	mov	x0, x1
add	x0, 28
	mov	[x0], r5
	mov	x7, x1
add	x1, 32
	mov	r2, 0
	mov	[x1], r3
	jl	r3, r2, .LBB123_3
	jmp	.LBB123_1
.LBB123_1:
	mov	t4, x3
	mov	t5, x4
	call	__mcasm_and_255
	mov	r2, rax
	mov	x2, x3
	add	x2, x4
	sub	x2, r2
	mov	t4, r0
	mov	t5, x15
	call	__mcasm_and_255
	mov	r2, rax
	mov	x5, r0
	add	x5, x15
	sub	x5, r2
	mov	t4, x2
	mov	t5, r1
	call	__mcasm_and_255
	mov	r2, rax
	add	x2, r1
	sub	x2, r2
	mov	t4, x5
	mov	t5, x6
	call	__mcasm_and_255
	mov	r2, rax
	add	x5, x6
	sub	x5, r2
	mov	t4, x2
	mov	t5, r3
	call	__mcasm_and_255
	mov	r2, rax
	add	x2, r3
	sub	x2, r2
	mov	t4, x5
	mov	t5, r5
	call	__mcasm_and_255
	mov	r2, rax
	add	x5, r5
	sub	x5, r2
	inline execute store success score r2 vm_regs unless score x5 vm_regs matches 0
	inline execute store success score t3 vm_regs unless score x2 vm_regs matches 0
	add	t3, r2
	jz	t3, .LBB123_3
	jmp	.LBB123_2
.LBB123_2:
	mov	r2, [rsp]
add	r2, 255
	mov	[x7], r2
	mov	r2, r5
	mul	r2, 2
	mov	t3, r1
	div	t3, 1073741824
	div	t3, 2
	sub	r2, t3
	div	r5, 1073741824
	div	r5, 2
	mul	r3, 2
	sub	r3, r5
	mov	r5, x6
	mul	r5, 2
	mov	t3, x3
	div	t3, 1073741824
	div	t3, 2
	sub	r5, t3
	div	x6, 1073741824
	div	x6, 2
	mul	r1, 2
	sub	r1, x6
	mov	t3, r0
	mul	t3, 2
	mov	t4, x4
	div	t4, 1073741824
	div	t4, 2
	sub	t3, t4
	div	r0, 1073741824
	div	r0, 2
	mul	x3, 2
	sub	x3, r0
	mov	r0, x15
	div	r0, 1073741824
	div	r0, 2
	mul	x4, 2
	sub	x4, r0
	mul	x15, 2
	mov	[r4], x15
	mov	[r6], x4
	mov	[t0], x3
	mov	[r7], t3
	mov	[t2], r1
	mov	[t1], r5
	mov	[x1], r3
	mov	[x0], r2
.LBB123_3:
	mov	x15, [rsp+232]
	mov	x14, [rsp+236]
	mov	x13, [rsp+240]
	mov	x12, [rsp+244]
	mov	x11, [rsp+248]
	mov	x10, [rsp+252]
	mov	x9, [rsp+256]
	mov	x8, [rsp+260]
	mov	x7, [rsp+264]
	mov	x6, [rsp+268]
	mov	x5, [rsp+272]
	mov	x4, [rsp+276]
	mov	x3, [rsp+280]
	mov	x2, [rsp+284]
	mov	x1, [rsp+288]
	mov	x0, [rsp+292]
add	rsp, 296
	ret
// -- End function
// -- Begin function ryu_dyadic256_as_mantissa_type
ryu_dyadic256_as_mantissa_type:         // @ryu_dyadic256_as_mantissa_type
// %bb.0:
sub	rsp, 68
	mov	[rsp+64], x0
	mov	[rsp+60], x1
	mov	[rsp+56], x2
	mov	[rsp+52], x3
	mov	[rsp+48], x4
	mov	[rsp+44], x5
	mov	[rsp+40], x6
	mov	[rsp+36], x7
	mov	[rsp+32], x8
	mov	r2, r1
add	r2, 4
	mov	r3, r1
add	r3, 8
	mov	r3, [r3]
	mov	r4, [r2]
	mov	r5, r1
add	r5, 12
	mov	r6, r1
	mov	r5, [r5]
add	r6, 16
	mov	r6, [r6]
	inline execute store success score r4 vm_regs unless score r4 vm_regs matches 0
	inline execute store success score r5 vm_regs unless score r5 vm_regs matches 0
	add	r5, r4
	inline execute store success score r3 vm_regs unless score r3 vm_regs matches 0
	inline execute store success score r4 vm_regs unless score r6 vm_regs matches 0
	add	r4, r3
	mov	r3, r1
	mov	r6, r1
add	r6, 24
	mov	r6, [r6]
add	r3, 20
	mov	r3, [r3]
	inline execute store success score r4 vm_regs unless score r4 vm_regs matches 0
	inline execute store success score r6 vm_regs unless score r6 vm_regs matches 0
	add	r6, r4
	inline execute store success score r4 vm_regs unless score r5 vm_regs matches 0
	inline execute store success score r3 vm_regs unless score r3 vm_regs matches 0
	add	r3, r4
	mov	r4, r1
add	r4, 28
	mov	r5, r1
	mov	r4, [r4]
add	r5, 32
	mov	r5, [r5]
	inline execute store success score r3 vm_regs unless score r3 vm_regs matches 0
	inline execute store success score r4 vm_regs unless score r4 vm_regs matches 0
	add	r4, r3
	inline execute store success score r3 vm_regs unless score r6 vm_regs matches 0
	inline execute store success score r5 vm_regs unless score r5 vm_regs matches 0
	add	r5, r3
	inline execute store success score r3 vm_regs unless score r5 vm_regs matches 0
	inline execute store success score r4 vm_regs unless score r4 vm_regs matches 0
	add	r4, r3
	jnz	r4, .LBB124_2
	jmp	.LBB124_1
.LBB124_1:
	mov	[r0], 0
	mov	r1, r0
add	r1, 28
	mov	[r1], 0
	mov	r1, r0
add	r1, 24
	mov	[r1], 0
	mov	r1, r0
add	r1, 20
	mov	[r1], 0
	mov	r1, r0
add	r1, 16
	mov	[r1], 0
	mov	r1, r0
add	r1, 12
	mov	[r1], 0
	mov	r1, r0
add	r1, 8
	mov	[r1], 0
add	r0, 4
	mov	[r0], 0
	jmp	.LBB124_41
.LBB124_2:
	mov	r7, [r1]
	mov	r1, 1
	jl	r7, r1, .LBB124_20
	jmp	.LBB124_3
.LBB124_3:
	mov	r1, r2
add	r1, 28
	mov	r1, [r1]
	mov	r3, rsp
add	r3, 28
	mov	r4, r2
add	r4, 24
	mov	r4, [r4]
	mov	[r3], r1
	mov	r1, rsp
add	r1, 24
	mov	[r1], r4
	mov	r1, r2
add	r1, 20
	mov	r1, [r1]
	mov	r3, rsp
add	r3, 20
	mov	r4, r2
add	r4, 16
	mov	r4, [r4]
	mov	[r3], r1
	mov	r1, rsp
add	r1, 16
	mov	[r1], r4
	mov	r1, r2
add	r1, 12
	mov	r1, [r1]
	mov	r3, rsp
add	r3, 12
	mov	r4, r2
add	r4, 8
	mov	r4, [r4]
	mov	[r3], r1
	mov	r1, rsp
add	r1, 8
	mov	[r1], r4
	mov	r1, r2
add	r1, 4
	mov	r1, [r1]
	mov	r3, rsp
add	r3, 4
	mov	r2, [r2]
	mov	[r3], r1
	mov	[rsp], r2
	mov	x3, r0
add	x3, 28
	mov	[x3], 0
	mov	x2, r0
add	x2, 24
	mov	[x2], 0
	mov	x1, r0
add	x1, 20
	mov	[x1], 0
	mov	x0, r0
add	x0, 16
	mov	[x0], 0
	mov	r2, r0
add	r2, 12
	mov	[r2], 0
	mov	r3, r0
add	r3, 8
	mov	[r3], 0
	mov	r1, r0
add	r1, 4
	mov	[r1], 0
	mov	r4, 255
	mov	[r0], 0
	jg	r7, r4, .LBB124_19
	jmp	.LBB124_4
.LBB124_4:
	mov	r4, r7
	div	r4, 64
	rem	r4, 67108864
	mov	r5, 3
	sub	r5, r4
	mul	r5, 8
	mov	t3, rsp
	add	t3, r5
	mov	t4, [t3]
	mov	r5, t3
add	r5, 4
	mov	t6, [r5]
	mov	r5, r7
	rem	r5, 64
	mov	t5, 3
	jnz	r5, .LBB124_8
	jmp	.LBB124_5
.LBB124_5:
	mov	[x3], t6
	mov	r0, 191
	mov	[x2], t4
	jg	r7, r0, .LBB124_19
	jmp	.LBB124_6
.LBB124_6:
	mov	r0, 2
	sub	r0, r4
	mul	r0, 8
	mov	r1, rsp
	add	r1, r0
	mov	r0, [r1]
add	r1, 4
	mov	r1, [r1]
	mov	[x1], r1
	mov	r1, 127
	mov	[x0], r0
	jg	r7, r1, .LBB124_19
	jmp	.LBB124_7
.LBB124_7:
	mov	r0, 1
	sub	r0, r4
	mul	r0, 8
	mov	r1, rsp
	add	r1, r0
	mov	r0, [r1]
add	r1, 4
	mov	r1, [r1]
	mov	[r2], r1
	mov	[r3], r0
	jmp	.LBB124_19
.LBB124_8:
	mov	t0, 64
	mov	t7, t4
	div	t7, 2
	sub	t0, r5
	mov	r6, t7
	div	r6, 1073741824
	mul	r6, -2147483648
	sub	t7, r6
	mov	r6, r5
	div	r6, 4
	rem	r6, 2
	mul	r6, 15
add	r6, 1
	mov	t1, r5
	div	t1, 2
	rem	t1, 2
	mul	t1, 3
add	t1, 1
	mul	t1, r6
	mov	r6, r5
	div	r6, 8
	rem	r6, 2
	mul	r6, 255
add	r6, 1
	mul	r6, t1
	mov	t1, r5
	div	t1, 16
	rem	t1, 2
	mul	t1, 65535
add	t1, 1
	mul	t1, r6
	mov	r6, 1073741824
	div	r6, t1
	div	t7, r6
	mov	t2, r5
	rem	t2, 2
	mov	r6, 2
	sub	r6, t2
	div	t7, r6
	mov	r6, t2
add	r6, 1
	mul	r6, t1
	mul	t6, r6
	mul	t4, r6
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
	je	r4, t5, .LBB124_10
	jmp	.LBB124_9
.LBB124_9:
	mov	t4, t3
add	t4, -8
	mov	t4, [t4]
add	t3, -4
	mov	t3, [t3]
	mov	t5, t4
	div	t5, 1073741824
	div	t5, 2
	mov	t6, t3
	sub	t6, t5
	mov	t5, t0
	div	t5, 4
	rem	t5, 2
	mul	t5, 15
add	t5, 1
	mov	t7, t0
	div	t7, 2
	rem	t7, 2
	mul	t7, 3
add	t7, 1
	mul	t7, t5
	mov	t5, t0
	div	t5, 8
	rem	t5, 2
	mul	t5, 255
add	t5, 1
	mul	t5, t7
	mov	t7, t0
	div	t7, 16
	rem	t7, 2
	mul	t7, 65535
add	t7, 1
	mul	t7, t5
	mov	t5, -2147483648
	div	t5, t7
	mov	rax, t0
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
	mov	t5, t0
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
.LBB124_10:
	mov	[x3], x5
	mov	t3, 191
	mov	[x2], x4
	jg	r7, t3, .LBB124_17
	jmp	.LBB124_11
.LBB124_11:
	mov	t3, 2
	sub	t3, r4
	mul	t3, 8
	mov	t4, rsp
	add	t4, t3
	mov	x4, [t4]
	mov	t3, 2
	mov	t5, t4
add	t5, 4
	mov	t6, r6
	mov	t7, x4
	div	t7, 2
	mul	t6, [t5]
	mov	t5, t7
	div	t5, 1073741824
	mul	t5, -2147483648
	sub	t7, t5
	mov	t5, 1073741824
	div	t5, t1
	div	t7, t5
	mov	t5, 2
	sub	t5, t2
	div	t7, t5
	add	t7, t6
	mul	x4, r6
	mov	x2, 0
	sub	x2, x4
	mul	x2, r5
	add	x2, x4
	sub	x4, t7
	mul	x4, r5
	add	x4, t7
	mov	x3, 0
	je	r4, t3, .LBB124_13
	jmp	.LBB124_12
.LBB124_12:
	mov	t3, t4
add	t3, -8
	mov	t3, [t3]
add	t4, -4
	mov	t4, [t4]
	mov	t5, t3
	div	t5, 1073741824
	div	t5, 2
	mov	t6, t4
	sub	t6, t5
	mov	t5, t0
	div	t5, 4
	rem	t5, 2
	mul	t5, 15
add	t5, 1
	mov	t7, t0
	div	t7, 2
	rem	t7, 2
	mul	t7, 3
add	t7, 1
	mul	t7, t5
	mov	t5, t0
	div	t5, 8
	rem	t5, 2
	mul	t5, 255
add	t5, 1
	mul	t5, t7
	mov	t7, t0
	div	t7, 16
	rem	t7, 2
	mul	t7, 65535
add	t7, 1
	mul	t7, t5
	mov	t5, -2147483648
	div	t5, t7
	mov	rax, t0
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
	mov	t5, t0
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
.LBB124_13:
	mov	[x1], x4
	mov	t3, 127
	mov	[x0], x2
	jg	r7, t3, .LBB124_17
	jmp	.LBB124_14
.LBB124_14:
	mov	r7, 1
	sub	r7, r4
	mul	r7, 8
	mov	t4, rsp
	add	t4, r7
	mov	x1, [t4]
	mov	t3, 1
	mov	r7, t4
add	r7, 4
	mov	t5, r6
	mov	t6, x1
	div	t6, 2
	mul	t5, [r7]
	mov	r7, t6
	div	r7, 1073741824
	mul	r7, -2147483648
	sub	t6, r7
	mov	r7, 1073741824
	div	r7, t1
	div	t6, r7
	mov	r7, 2
	sub	r7, t2
	div	t6, r7
	add	t6, t5
	mul	x1, r6
	mov	r7, 0
	sub	r7, x1
	mul	r7, r5
	add	r7, x1
	sub	x1, t6
	mul	x1, r5
	add	x1, t6
	mov	x0, 0
	je	r4, t3, .LBB124_16
	jmp	.LBB124_15
.LBB124_15:
	mov	t3, t4
add	t3, -8
	mov	t3, [t3]
add	t4, -4
	mov	t4, [t4]
	mov	t5, t3
	div	t5, 1073741824
	div	t5, 2
	mov	t6, t4
	sub	t6, t5
	mov	t5, t0
	div	t5, 4
	rem	t5, 2
	mul	t5, 15
add	t5, 1
	mov	t7, t0
	div	t7, 2
	rem	t7, 2
	mul	t7, 3
add	t7, 1
	mul	t7, t5
	mov	t5, t0
	div	t5, 8
	rem	t5, 2
	mul	t5, 255
add	t5, 1
	mul	t5, t7
	mov	t7, t0
	div	t7, 16
	rem	t7, 2
	mul	t7, 65535
add	t7, 1
	mul	t7, t5
	mov	t5, -2147483648
	div	t5, t7
	mov	rax, t0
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
	div	t0, 32
	sub	x0, t4
	mul	x0, t0
	add	x0, t4
	mov	x2, t4
	sub	x2, t3
	mul	x2, t0
	add	x2, t3
	mov	t4, x0
	mov	t5, x1
	call	__mcasm_and_255
	mov	t0, rax
	add	x0, x1
	sub	x0, t0
	mov	t4, x2
	mov	t5, r7
	call	__mcasm_and_255
	mov	t0, rax
	add	x2, r7
	sub	x2, t0
	mov	r7, x2
	mov	x1, x0
.LBB124_16:
	mov	[r2], x1
	mov	[r3], r7
.LBB124_17:
	jnz	r4, .LBB124_19
	jmp	.LBB124_18
.LBB124_18:
	mov	r2, rsp
add	r2, 4
	mov	r3, [rsp]
	mov	r4, r3
	div	r4, 2
	mov	r7, r4
	div	r7, 1073741824
	mul	r7, -2147483648
	sub	r4, r7
	mov	r7, 1073741824
	div	r7, t1
	div	r4, r7
	mul	r3, r6
	mul	r6, [r2]
	mov	r2, 2
	sub	r2, t2
	div	r4, r2
	add	r6, r4
	mov	r2, 0
	sub	r2, r3
	mul	r2, r5
	add	r2, r3
	sub	r3, r6
	mul	r3, r5
	add	r3, r6
	mov	[r0], r2
	mov	[r1], r3
.LBB124_19:
	jmp	.LBB124_41
.LBB124_20:
	mov	r1, r2
add	r1, 28
	mov	r1, [r1]
	mov	r3, rsp
add	r3, 28
	mov	r4, r2
add	r4, 24
	mov	r4, [r4]
	mov	[r3], r1
	mov	r1, rsp
add	r1, 24
	mov	[r1], r4
	mov	r1, r2
add	r1, 20
	mov	r1, [r1]
	mov	r3, rsp
add	r3, 20
	mov	r4, r2
add	r4, 16
	mov	r4, [r4]
	mov	[r3], r1
	mov	r1, rsp
add	r1, 16
	mov	[r1], r4
	mov	r1, r2
add	r1, 12
	mov	r1, [r1]
	mov	r3, rsp
add	r3, 12
	mov	r4, r2
add	r4, 8
	mov	r4, [r4]
	mov	[r3], r1
	mov	r1, rsp
add	r1, 8
	mov	[r1], r4
	mov	r1, r2
add	r1, 4
	mov	r1, [r1]
	mov	r3, rsp
add	r3, 4
	mov	r2, [r2]
	mov	x0, 0
	sub	x0, r7
	mov	[r3], r1
	mov	[rsp], r2
	mov	r1, r0
add	r1, 28
	mov	[r1], 0
	mov	r2, r0
add	r2, 24
	mov	[r2], 0
	mov	r3, r0
add	r3, 20
	mov	[r3], 0
	mov	r4, r0
add	r4, 16
	mov	[r4], 0
	mov	x1, r0
add	x1, 12
	mov	[x1], 0
	mov	x2, r0
add	x2, 8
	mov	[x2], 0
	mov	x3, r0
add	x3, 4
	mov	[x3], 0
	mov	r5, 255
	mov	[r0], 0
	jg	x0, r5, .LBB124_40
	jmp	.LBB124_21
.LBB124_21:
	mov	r6, x0
	div	r6, 64
	rem	r6, 67108864
	mov	r5, r6
	mul	r5, 8
	mov	t0, rsp
	add	t0, r5
	mov	t3, [t0]
	mov	r5, t0
add	r5, 4
	mov	t4, [r5]
	mov	r5, x0
	rem	r5, 64
	jnz	r5, .LBB124_27
	jmp	.LBB124_22
.LBB124_22:
	mov	[r0], t3
	mov	r0, 191
	mov	[x3], t4
	jg	x0, r0, .LBB124_25
	jmp	.LBB124_23
.LBB124_23:
	mov	r0, t0
	mov	r5, t0
add	r5, 12
	mov	r5, [r5]
add	r0, 8
	mov	r0, [r0]
	mov	[x1], r5
	mov	r5, 127
	mov	[x2], r0
	jg	x0, r5, .LBB124_25
	jmp	.LBB124_24
.LBB124_24:
	mov	r0, t0
add	r0, 16
add	t0, 20
	mov	r5, [t0]
	mov	r0, [r0]
	mov	[r3], r5
	mov	[r4], r0
.LBB124_25:
	jnz	r6, .LBB124_40
	jmp	.LBB124_26
.LBB124_26:
	mov	r3, rsp
add	r3, 24
	mov	r0, rsp
add	r0, 28
	mov	r0, [r0]
	mov	r3, [r3]
	jmp	.LBB124_39
.LBB124_27:
	mov	t2, 64
	sub	t2, r5
	mov	r7, t4
	div	r7, 1073741824
	div	r7, 2
	mov	x4, 0
	mov	t5, 0
	sub	t5, r7
	mov	r7, r5
	div	r7, 4
	rem	r7, 2
	mul	r7, 15
add	r7, 1
	mov	t1, r5
	div	t1, 2
	rem	t1, 2
	mul	t1, 3
add	t1, 1
	mul	t1, r7
	mov	t6, r5
	div	t6, 8
	rem	t6, 2
	mul	t6, 255
add	t6, 1
	mul	t6, t1
	mov	r7, r5
	div	r7, 16
	rem	r7, 2
	mul	r7, 65535
add	r7, 1
	mul	r7, t6
	mov	t6, -2147483648
	div	t6, r7
	mov	t1, r5
	rem	t1, 2
add	t1, 1
	div	t6, t1
	mul	t6, -2
	mul	t5, t6
	mov	x5, t4
	div	x5, r7
	div	x5, t1
	add	x5, t5
	mov	x6, 0
	sub	x6, x5
	div	r5, 32
	mul	x6, r5
	add	x6, x5
	mov	t5, t3
	div	t5, 1073741824
	div	t5, 2
	sub	t4, t5
	mul	t4, t6
	div	t3, r7
	div	t3, t1
	add	t3, t4
	sub	x5, t3
	mul	x5, r5
	mov	t4, 3
	add	x5, t3
	je	r6, t4, .LBB124_29
	jmp	.LBB124_28
.LBB124_28:
	mov	t3, t0
add	t3, 8
	mov	t3, [t3]
	mov	t5, t0
	mov	t4, t3
	div	t4, 2
add	t5, 12
	mov	t6, t4
	div	t6, 1073741824
	mul	t6, -2147483648
	sub	t4, t6
	mov	t6, t2
	div	t6, 4
	rem	t6, 2
	mul	t6, 15
add	t6, 1
	mov	t7, t2
	div	t7, 2
	rem	t7, 2
	mul	t7, 3
add	t7, 1
	mul	t7, t6
	mov	t6, t2
	div	t6, 8
	rem	t6, 2
	mul	t6, 255
add	t6, 1
	mul	t6, t7
	mov	t7, t2
	div	t7, 16
	rem	t7, 2
	mul	t7, 65535
add	t7, 1
	mul	t7, t6
	mov	t6, 1073741824
	mov	rax, t2
	rem	rax, 2
	mov	x7, 2
	sub	x7, rax
add	rax, 1
	mul	rax, t7
	mul	t3, rax
	mul	rax, [t5]
	div	t6, t7
	div	t4, t6
	div	t4, x7
	add	rax, t4
	mov	t4, t2
	div	t4, 32
	sub	x4, t3
	mul	x4, t4
	add	x4, t3
	mov	x7, t3
	sub	x7, rax
	mul	x7, t4
	add	x7, rax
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
.LBB124_29:
	mov	[r0], x5
	mov	r0, 191
	mov	[x3], x6
	jg	x0, r0, .LBB124_37
	jmp	.LBB124_30
.LBB124_30:
	mov	t4, r6
add	t4, 1
	mov	r0, t4
	mul	r0, 8
	mov	t3, rsp
	add	t3, r0
	mov	r0, t3
add	r0, 4
	mov	t5, [r0]
	mov	t6, [t3]
	mov	t7, t5
	div	t7, r7
	div	t7, t1
	mov	rax, t5
	div	rax, 1073741824
	div	rax, 2
	mov	x4, 0
	mov	r0, 0
	sub	r0, rax
	mov	rax, -2147483648
	div	rax, r7
	div	rax, t1
	mul	rax, -2
	mul	r0, rax
	add	r0, t7
	mov	x6, 0
	sub	x6, r0
	mul	x6, r5
	add	x6, r0
	mov	t7, t6
	div	t7, r7
	div	t7, t1
	div	t6, 1073741824
	div	t6, 2
	sub	t5, t6
	mul	t5, rax
	add	t5, t7
	sub	r0, t5
	mul	r0, r5
	mov	t6, 3
	add	r0, t5
	je	t4, t6, .LBB124_32
	jmp	.LBB124_31
.LBB124_31:
	mov	t4, t3
add	t4, 8
	mov	x3, [t4]
add	t3, 12
	mov	t4, x3
	div	t4, 2
	mov	x5, [t3]
	mov	t3, t4
	div	t3, 1073741824
	mul	t3, -2147483648
	sub	t4, t3
	mov	t3, t2
	div	t3, 4
	rem	t3, 2
	mul	t3, 15
add	t3, 1
	mov	t5, t2
	div	t5, 2
	rem	t5, 2
	mul	t5, 3
add	t5, 1
	mul	t5, t3
	mov	t3, t2
	div	t3, 8
	rem	t3, 2
	mul	t3, 255
add	t3, 1
	mul	t3, t5
	mov	t5, t2
	div	t5, 16
	rem	t5, 2
	mul	t5, 65535
add	t5, 1
	mul	t5, t3
	mov	t3, 1073741824
	div	t3, t5
	div	t4, t3
	mov	t3, t2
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
	mov	t4, t2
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
	jg	x0, r0, .LBB124_37
	jmp	.LBB124_34
.LBB124_32:
	mov	[x1], x6
	mov	t3, 127
	mov	[x2], r0
	jg	x0, t3, .LBB124_40
	jmp	.LBB124_33
.LBB124_33:
	mov	r0, t0
add	r0, 20
	mov	t3, [r0]
	mov	r0, t0
add	r0, 16
	mov	t4, [r0]
	mov	t5, t3
	div	t5, 1073741824
	div	t5, 2
	mov	r0, 0
	mov	t6, 0
	sub	t6, t5
	mov	t5, -2147483648
	div	t5, r7
	div	t5, t1
	mul	t5, -2
	mul	t6, t5
	mov	x0, t3
	div	x0, r7
	div	x0, t1
	add	x0, t6
	sub	r0, x0
	mul	r0, r5
	add	r0, x0
	mov	t6, t4
	div	t6, 1073741824
	div	t6, 2
	sub	t3, t6
	mul	t3, t5
	div	t4, r7
	div	t4, t1
	add	t4, t3
	sub	x0, t4
	mul	x0, r5
	add	x0, t4
	jmp	.LBB124_35
.LBB124_34:
	mov	t3, x5
	div	t3, 1073741824
	div	t3, 2
	mov	r0, 0
	mov	t4, 0
	sub	t4, t3
	mov	t3, -2147483648
	div	t3, r7
	div	t3, t1
	mul	t3, -2
	mul	t4, t3
	mov	x0, x5
	div	x0, r7
	div	x0, t1
	add	x0, t4
	sub	r0, x0
	mul	r0, r5
	add	r0, x0
	mov	t4, x3
	div	t4, 1073741824
	div	t4, 2
	sub	x5, t4
	mul	x5, t3
	div	x3, r7
	div	x3, t1
	add	x3, x5
	sub	x0, x3
	mul	x0, r5
	mov	t3, 1
	add	x0, x3
	je	r6, t3, .LBB124_36
	jmp	.LBB124_35
.LBB124_35:
	mov	t3, t0
add	t3, 24
	mov	t3, [t3]
	mov	t4, t3
	div	t4, 2
add	t0, 28
	mov	t5, t4
	div	t5, 1073741824
	mul	t5, -2147483648
	sub	t4, t5
	mov	t5, t2
	div	t5, 4
	rem	t5, 2
	mul	t5, 15
add	t5, 1
	mov	t6, t2
	div	t6, 2
	rem	t6, 2
	mul	t6, 3
add	t6, 1
	mul	t6, t5
	mov	t5, t2
	div	t5, 8
	rem	t5, 2
	mul	t5, 255
add	t5, 1
	mul	t5, t6
	mov	t6, t2
	div	t6, 16
	rem	t6, 2
	mul	t6, 65535
add	t6, 1
	mul	t6, t5
	mov	t5, 1073741824
	mov	t7, t2
	rem	t7, 2
	mov	rax, 2
	sub	rax, t7
add	t7, 1
	mul	t7, t6
	mul	t3, t7
	mul	t7, [t0]
	div	t5, t6
	div	t4, t5
	div	t4, rax
	add	t7, t4
	div	t2, 32
	mov	t0, 0
	sub	t0, t3
	mul	t0, t2
	add	t0, t3
	mov	x1, t3
	sub	x1, t7
	mul	x1, t2
	add	x1, t7
	mov	t4, x1
	mov	t5, r0
	call	__mcasm_and_255
	mov	t2, rax
	add	x1, r0
	sub	x1, t2
	mov	t4, t0
	mov	t5, x0
	call	__mcasm_and_255
	mov	r0, rax
	add	t0, x0
	sub	t0, r0
	mov	x0, t0
	mov	r0, x1
.LBB124_36:
	mov	[r3], r0
	mov	[r4], x0
.LBB124_37:
	jnz	r6, .LBB124_40
	jmp	.LBB124_38
.LBB124_38:
	mov	r0, rsp
add	r0, 24
	mov	r4, [r0]
	mov	r0, rsp
add	r0, 28
	mov	r6, [r0]
	mov	r3, r6
	div	r3, 1073741824
	div	r3, 2
	mov	r0, 0
	mov	t0, 0
	sub	t0, r3
	mov	t2, -2147483648
	div	t2, r7
	div	t2, t1
	mul	t2, -2
	mul	t0, t2
	mov	r3, r6
	div	r3, r7
	div	r3, t1
	add	r3, t0
	sub	r0, r3
	mul	r0, r5
	add	r0, r3
	mov	t0, r4
	div	t0, 1073741824
	div	t0, 2
	sub	r6, t0
	mul	r6, t2
	div	r4, r7
	div	r4, t1
	add	r4, r6
	sub	r3, r4
	mul	r3, r5
	add	r3, r4
.LBB124_39:
	mov	[r1], r0
	mov	[r2], r3
.LBB124_40:
.LBB124_41:
	mov	x8, [rsp+32]
	mov	x7, [rsp+36]
	mov	x6, [rsp+40]
	mov	x5, [rsp+44]
	mov	x4, [rsp+48]
	mov	x3, [rsp+52]
	mov	x2, [rsp+56]
	mov	x1, [rsp+60]
	mov	x0, [rsp+64]
add	rsp, 68
	ret
// -- End function
// -- Begin function d2fixed_buffered
d2fixed_buffered:                       // @d2fixed_buffered
// %bb.0:
sub	rsp, 4
	mov	[rsp], x0
	mov	x0, r3
	call	d2fixed_buffered_n
	add	rax, x0
	mov	r0, [rax]
	div	r0, 256
	mul	r0, 256
	mov	[rax], r0
	mov	x0, [rsp]
add	rsp, 4
	ret
// -- End function
// -- Begin function d2fixed
d2fixed:                                // @d2fixed
// %bb.0:
sub	rsp, 16
	mov	[rsp+12], x0
	mov	[rsp+8], x1
	mov	[rsp+4], x2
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
	mov	r0, [rax]
	div	r0, 256
	mul	r0, 256
	mov	[rax], r0
	mov	rax, x3
	mov	x3, [rsp]
	mov	x2, [rsp+4]
	mov	x1, [rsp+8]
	mov	x0, [rsp+12]
add	rsp, 16
	ret
// -- End function
// -- Begin function d2exp_buffered_n
d2exp_buffered_n:                       // @d2exp_buffered_n
// %bb.0:                               // %memcpy.exit
sub	rsp, 104
	mov	[rsp+100], x0
	mov	[rsp+96], x1
	mov	[rsp+92], x2
	mov	[rsp+88], x3
	mov	[rsp+84], x4
	mov	[rsp+80], x5
	mov	[rsp+76], x6
	mov	[rsp+72], x7
	mov	[rsp+68], x8
	mov	[rsp+64], x9
	mov	[rsp+60], x10
	mov	[rsp+56], x11
	mov	[rsp+52], x12
	mov	[rsp+48], x13
	mov	[rsp+44], x14
	mov	[rsp+40], x15
	mov	x0, r3
	mov	x2, r0
	mov	x3, r1
	mov	r0, r1
	div	r0, 1048576
	rem	r0, 2048
	mov	r3, 2047
	rem	x3, 1048576
	jne	r0, r3, .LBB127_6
	jmp	.LBB127_1
.LBB127_1:
	inline execute store success score r0 vm_regs unless score x2 vm_regs matches 0
	inline execute store success score r2 vm_regs unless score x3 vm_regs matches 0
	add	r2, r0
	jz	r2, .LBB127_3
	jmp	.LBB127_2
.LBB127_2:                              // %memcpy.exit63.loopexit184
	mov	r0, [x0]
	mov	r1, x0
add	r1, 1
	div	r0, 256
	mul	r0, 256
add	r0, 110
	mov	[x0], r0
	mov	r0, [r1]
add	x0, 2
	div	r0, 256
	mul	r0, 256
add	r0, 97
	mov	[r1], r0
	mov	r0, [x0]
	div	r0, 256
	mul	r0, 256
add	r0, 110
	mov	[x0], r0
	mov	r0, 3
	jmp	.LBB127_201
.LBB127_3:
	mov	r2, -1
	mov	r0, 8
	jg	r1, r2, .LBB127_5
	jmp	.LBB127_4
.LBB127_4:
	mov	r0, [x0]
	div	r0, 256
	mul	r0, 256
add	r0, 45
	mov	[x0], r0
	mov	r0, 9
.LBB127_5:                              // %memcpy.exit63.loopexit
	div	r1, 1073741824
	div	r1, 2
	sub	x0, r1
	mov	[x0], 1768320585
add	x0, 4
	mov	[x0], 2037672302
	jmp	.LBB127_201
.LBB127_6:
	inline execute store success score r4 vm_regs unless score x2 vm_regs matches 0
	inline execute store success score r3 vm_regs unless score x3 vm_regs matches 0
	add	r3, r4
	jnz	r3, .LBB127_27
	jmp	.LBB127_7
.LBB127_7:
	jnz	r0, .LBB127_27
	jmp	.LBB127_8
.LBB127_8:
	mov	r0, -1
	mov	r7, 0
	jg	r1, r0, .LBB127_10
	jmp	.LBB127_9
.LBB127_9:
	mov	r0, [x0]
	div	r0, 256
	mul	r0, 256
add	r0, 45
	mov	[x0], r0
	mov	r7, 1
.LBB127_10:
	mov	r3, x0
	add	r3, r7
	mov	r1, [r3]
	mov	r0, r7
add	r0, 1
	div	r1, 256
	mul	r1, 256
add	r1, 48
	mov	[r3], r1
	jz	r2, .LBB127_26
	jmp	.LBB127_11
.LBB127_11:
	add	r0, x0
	mov	r4, [r0]
add	r7, 2
	div	r4, 256
	mul	r4, 256
	mov	r1, x0
	add	r1, r7
add	r4, 46
	mov	r5, r1
	rem	r5, 4
	mov	[r0], r4
	mov	r0, r2
	jz	r5, .LBB127_15
	jmp	.LBB127_12
.LBB127_12:                             // %.preheader101.preheader
add	r3, 3
	mov	r4, r1
	mov	r0, r2
.LBB127_13:                             // %.preheader101
                                        // =>This Inner Loop Header: Depth=1
	jz	r0, .LBB127_25
	jmp	.LBB127_14
.LBB127_14:                             //   in Loop: Header=BB127_13 Depth=1
	mov	r5, [r4]
add	r0, -1
	mov	r1, r4
add	r1, 1
	div	r5, 256
	mul	r5, 256
add	r5, 48
	mov	[r4], r5
	mov	r5, r3
	rem	r5, 4
add	r3, 1
	mov	r4, r1
	jnz	r5, .LBB127_13
	jmp	.LBB127_15
.LBB127_15:                             // %.loopexit7.i
	mov	r3, r0
add	r3, -2147483648
	mov	r4, -2147483644
	jl	r3, r4, .LBB127_22
	jmp	.LBB127_16
.LBB127_16:
	mov	r4, -2147483632
	jl	r3, r4, .LBB127_18
	jmp	.LBB127_17
.LBB127_17:                             // %.preheader.i.preheader
	mov	r3, -2147483633
	jmp	.LBB127_20
.LBB127_18:                             // %.preheader418
	mov	r3, -2147483645
	mov	r4, r0
	jmp	.LBB127_21
.LBB127_19:
	mov	r3, 3
	jg	r0, r3, .LBB127_18
	jmp	.LBB127_22
.LBB127_20:                             // %.preheader.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r4, r0
	mov	r5, r1
add	r5, 4
	mov	[r1], 808464432
	mov	r6, r1
add	r6, 8
	mov	[r5], 808464432
	mov	r5, r1
add	r5, 12
	mov	[r6], 808464432
add	r1, 16
	mov	[r5], 808464432
add	r4, 2147483632
add	r0, -16
	jg	r4, r3, .LBB127_20
	jmp	.LBB127_19
.LBB127_21:                             // =>This Inner Loop Header: Depth=1
	mov	[r1], 808464432
add	r0, -4
	mov	r5, r4
add	r5, 2147483644
add	r1, 4
	mov	r4, r0
	jg	r5, r3, .LBB127_21
	jmp	.LBB127_22
.LBB127_22:                             // %.loopexit5.i
	jz	r0, .LBB127_25
	jmp	.LBB127_23
.LBB127_23:                             // %.preheader.preheader
	mov	r3, r1
.LBB127_24:                             // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r4, [r1]
add	r0, -1
add	r3, 1
	div	r4, 256
	mul	r4, 256
add	r4, 48
	mov	[r1], r4
	mov	r1, r3
	jnz	r0, .LBB127_24
	jmp	.LBB127_25
.LBB127_25:                             // %memset.exit
	add	r7, r2
	mov	r0, r7
.LBB127_26:                             // %memcpy.exit65
	add	x0, r0
	mov	[x0], 808463205
add	r0, 4
	jmp	.LBB127_201
.LBB127_27:
	jz	r0, .LBB127_29
	jmp	.LBB127_28
.LBB127_28:
add	x3, 1048576
.LBB127_29:
	mov	r4, -1074
	jz	r0, .LBB127_31
	jmp	.LBB127_30
.LBB127_30:
add	r0, -1075
	mov	r4, r0
.LBB127_31:
	mov	x4, 0
	mov	r3, r2
add	r3, 1
	mov	r0, -1
	mov	x10, 0
	jg	r1, r0, .LBB127_33
	jmp	.LBB127_32
.LBB127_32:
	mov	r0, [x0]
	div	r0, 256
	mul	r0, 256
add	r0, 45
	mov	[x0], r0
	mov	x10, 1
.LBB127_33:
	mov	r0, -52
	mov	[rsp+8], r3
	mov	x13, r3
add	x13, -2147483648
	mov	[rsp+12], r2
	mov	[rsp+4], r4
	jl	r4, r0, .LBB127_79
	jmp	.LBB127_34
.LBB127_34:
	inline execute store success score x5 vm_regs unless score r4 vm_regs matches ..0
	mul	x5, r4
	mov	x6, x5
	mul	x6, 78913
	div	x6, 262144
	rem	x6, 16384
	mul	x6, 7282
add	x6, 182050
	div	x6, 65536
	mov	x7, x5
	sub	x7, r4
add	x7, 128
	mov	r1, 0
	mov	x12, 99999999
	mov	x15, mcasm_static_0c775f4563b99fb562a4db1e554ad98a
	mov	x1, -2147483645
	mov	x9, 0
.LBB127_35:                             // =>This Loop Header: Depth=1
                                        //     Child Loop BB127_45 Depth 2
                                        //     Child Loop BB127_48 Depth 2
                                        //     Child Loop BB127_66 Depth 2
	mov	x11, x6
add	x6, -1
	mov	x8, rsp
add	x8, 16
	mov	x14, r1
	mov	r0, x5
	mov	r1, x6
	mov	r2, x8
	call	ryu_fill_pow10_split_exp
	mov	r0, x2
	mov	r1, x3
	mov	r2, x8
	mov	r3, x7
	call	ryu_mul_shift_mod1e9_exact
	jz	x14, .LBB127_50
	jmp	.LBB127_36
.LBB127_36:                             //   in Loop: Header=BB127_35 Depth=1
	mov	r0, x14
add	r0, -2147483639
	mov	r1, 9
	jg	r0, x13, .LBB127_76
	jmp	.LBB127_37
.LBB127_37:                             //   in Loop: Header=BB127_35 Depth=1
	mov	r0, x0
	add	r0, x10
	jz	rax, .LBB127_39
	jmp	.LBB127_38
.LBB127_38:                             // %memcpy.exit66
                                        //   in Loop: Header=BB127_35 Depth=1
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
	mov	r5, r0
	mov	r6, r3
	mul	r6, -100
	add	r6, r4
	mul	r6, 2
	add	r6, x15
	mov	r4, [r6]
add	r5, 7
	mov	r7, [r5]
add	r6, 1
	rem	r4, 256
	mov	t0, r0
add	t0, 8
	div	r7, 256
	mul	r7, 256
	add	r7, r4
	mov	[r5], r7
	mov	r4, [r6]
	mov	r5, [t0]
	rem	r4, 256
	div	r5, 256
	mul	r5, 256
	add	r5, r4
	mov	[t0], r5
	mov	r4, r0
	mul	r3, 2
	add	r3, x15
	mov	r5, [r3]
add	r4, 5
	mov	r6, [r4]
add	r3, 1
	rem	r5, 256
	mov	r7, r0
add	r7, 6
	div	r6, 256
	mul	r6, 256
	add	r6, r5
	mov	[r4], r6
	mov	r3, [r3]
	div	r1, 100000000
	mov	r4, [r7]
	mov	r5, r1
	mul	r5, 2
	mul	r1, 200000000
	sub	rax, r1
add	rax, -2147483648
	inline execute store success score r1 vm_regs if score rax vm_regs matches -2047483648..
	add	r1, r5
	rem	r3, 256
	mov	r5, r1
	mul	r5, -10000
	add	r5, r2
	div	r4, 256
	mov	r2, r5
	div	r2, 2
	mul	r4, 256
	mov	r6, r2
	div	r6, 1073741824
	mul	r6, -2147483648
	sub	r2, r6
	div	r2, 100
	add	r4, r3
	mov	r3, r2
	mul	r3, 2
	mul	r2, 200
	mov	r6, r5
	sub	r6, r2
add	r6, -2147483648
	inline execute store success score r2 vm_regs if score r6 vm_regs matches -2147483548..
	add	r2, r3
	mov	[r7], r4
	mov	r3, r2
	mul	r3, -100
	add	r3, r5
	mul	r3, 2
	mov	r4, r0
	add	r3, x15
	mov	r5, [r3]
add	r4, 3
	mov	r6, [r4]
add	r3, 1
	rem	r5, 256
	mov	r7, r0
add	r7, 4
	div	r6, 256
	mul	r6, 256
	add	r6, r5
	mov	[r4], r6
	mov	r3, [r3]
	mov	r4, [r7]
	rem	r3, 256
	div	r4, 256
	mul	r4, 256
	add	r4, r3
	mov	[r7], r4
	mul	r2, 2
	add	r2, x15
	mov	r3, r0
add	r3, 1
	mov	r4, [r2]
	mov	r5, [r3]
add	r2, 1
	rem	r4, 256
	div	r5, 256
	mul	r5, 256
	add	r5, r4
	mov	[r3], r5
	mov	r3, r0
add	r3, 2
	mov	r2, [r2]
	mov	r4, [r3]
	rem	r2, 256
	div	r4, 256
	mul	r4, 256
	add	r4, r2
	mov	[r3], r4
	mov	r2, [r0]
	div	r2, 256
	mul	r2, 256
	add	r2, r1
add	r2, 48
	mov	[r0], r2
	jmp	.LBB127_49
.LBB127_39:                             //   in Loop: Header=BB127_35 Depth=1
	mov	r3, r0
	rem	r3, 4
	mov	r2, 9
	mov	r1, r0
	jz	r3, .LBB127_44
	jmp	.LBB127_40
.LBB127_40:                             // %.preheader117.preheader
                                        //   in Loop: Header=BB127_35 Depth=1
	mov	r2, [r0]
	mov	r1, r0
add	r1, 1
	div	r2, 256
	mul	r2, 256
add	r2, 48
	mov	[r0], r2
	mov	r3, r1
	rem	r3, 4
	mov	r2, 8
	jz	r3, .LBB127_44
	jmp	.LBB127_41
.LBB127_41:                             // %.preheader117.1
                                        //   in Loop: Header=BB127_35 Depth=1
	mov	r2, r0
add	r2, 1
	mov	r3, [r2]
	mov	r1, r0
add	r1, 2
	div	r3, 256
	mul	r3, 256
add	r3, 48
	mov	[r2], r3
	mov	r3, r1
	rem	r3, 4
	mov	r2, 7
	jz	r3, .LBB127_44
	jmp	.LBB127_42
.LBB127_42:                             // %.preheader117.2
                                        //   in Loop: Header=BB127_35 Depth=1
	mov	r2, r0
add	r2, 2
	mov	r3, [r2]
	mov	r1, r0
add	r1, 3
	div	r3, 256
	mul	r3, 256
add	r3, 48
	mov	[r2], r3
	mov	r3, r1
	rem	r3, 4
	mov	r2, 6
	jz	r3, .LBB127_44
	jmp	.LBB127_43
.LBB127_43:                             // %.preheader117.3
                                        //   in Loop: Header=BB127_35 Depth=1
	mov	r1, r0
add	r0, 3
	mov	r2, [r0]
add	r1, 4
	div	r2, 256
	mul	r2, 256
add	r2, 48
	mov	[r0], r2
	mov	r2, 5
.LBB127_44:                             // %.thread.preheader
                                        //   in Loop: Header=BB127_35 Depth=1
.LBB127_45:                             // %.thread
                                        //   Parent Loop BB127_35 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r0, r2
	mov	[r1], 808464432
add	r1, 4
add	r0, 2147483644
add	r2, -4
	jg	r0, x1, .LBB127_45
	jmp	.LBB127_46
.LBB127_46:                             // %.loopexit5.i71
                                        //   in Loop: Header=BB127_35 Depth=1
	jz	r2, .LBB127_49
	jmp	.LBB127_47
.LBB127_47:                             // %.preheader116.preheader
                                        //   in Loop: Header=BB127_35 Depth=1
	mov	r0, 0
.LBB127_48:                             // %.preheader116
                                        //   Parent Loop BB127_35 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r3, r1
	add	r3, r0
	mov	r4, [r3]
	div	r4, 256
	mul	r4, 256
add	r4, 48
add	r0, 1
	mov	[r3], r4
	jne	r2, r0, .LBB127_48
	jmp	.LBB127_49
.LBB127_49:                             // %memset.exit73
                                        //   in Loop: Header=BB127_35 Depth=1
add	x14, 9
add	x10, 9
	mov	r1, x14
	jmp	.LBB127_77
.LBB127_50:                             //   in Loop: Header=BB127_35 Depth=1
	mov	r1, 0
	jz	rax, .LBB127_77
	jmp	.LBB127_51
.LBB127_51:                             //   in Loop: Header=BB127_35 Depth=1
	mov	r0, rax
add	r0, -2147483648
	mov	r1, -1147483648
	jl	r0, r1, .LBB127_53
	jmp	.LBB127_52
.LBB127_52:
	call	abort
.LBB127_53:                             //   in Loop: Header=BB127_35 Depth=1
	mov	r1, 9
	jg	rax, x12, .LBB127_62
	jmp	.LBB127_54
.LBB127_54:                             //   in Loop: Header=BB127_35 Depth=1
	mov	r1, 8
	mov	r0, 9999999
	jg	rax, r0, .LBB127_62
	jmp	.LBB127_55
.LBB127_55:                             //   in Loop: Header=BB127_35 Depth=1
	mov	r1, 7
	mov	r0, 999999
	jg	rax, r0, .LBB127_62
	jmp	.LBB127_56
.LBB127_56:                             //   in Loop: Header=BB127_35 Depth=1
	mov	r1, 6
	mov	r0, 99999
	jg	rax, r0, .LBB127_62
	jmp	.LBB127_57
.LBB127_57:                             //   in Loop: Header=BB127_35 Depth=1
	mov	r1, 5
	mov	r0, 9999
	jg	rax, r0, .LBB127_62
	jmp	.LBB127_58
.LBB127_58:                             //   in Loop: Header=BB127_35 Depth=1
	mov	r1, 4
	mov	r0, 999
	jg	rax, r0, .LBB127_62
	jmp	.LBB127_59
.LBB127_59:                             //   in Loop: Header=BB127_35 Depth=1
	mov	r1, 3
	mov	r0, 99
	jg	rax, r0, .LBB127_62
	jmp	.LBB127_60
.LBB127_60:                             //   in Loop: Header=BB127_35 Depth=1
	mov	r1, 2
	mov	r0, 9
	jg	rax, r0, .LBB127_62
	jmp	.LBB127_61
.LBB127_61:                             //   in Loop: Header=BB127_35 Depth=1
	mov	r1, 1
.LBB127_62:                             //   in Loop: Header=BB127_35 Depth=1
	mov	x9, x6
	mul	x9, 9
	add	x9, r1
	mov	r0, r1
add	r0, -2147483648
add	x9, -1
	jg	r0, x13, .LBB127_76
	jmp	.LBB127_63
.LBB127_63:                             //   in Loop: Header=BB127_35 Depth=1
	mov	r0, [rsp+12]
	jz	r0, .LBB127_74
	jmp	.LBB127_64
.LBB127_64:                             //   in Loop: Header=BB127_35 Depth=1
	mov	r0, x0
	add	r0, x10
	mov	r4, 0
	mov	r2, r0
	add	r2, r1
	mov	r3, 10000
	jl	rax, r3, .LBB127_68
	jmp	.LBB127_65
.LBB127_65:                             //   in Loop: Header=BB127_35 Depth=1
	mov	r3, 0
.LBB127_66:                             // %memcpy.exit74
                                        //   Parent Loop BB127_35 Depth=1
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
	mov	r7, r6
	mul	r7, -100
	add	r7, r5
	mov	r5, r2
	add	r5, r3
	mul	r7, 2
	mov	t0, r5
add	t0, -1
	add	r7, x15
	mov	t1, [r7]
	mov	t2, [t0]
add	r7, 1
	rem	t1, 256
	div	t2, 256
	mul	t2, 256
	add	t2, t1
	mov	[t0], t2
	mov	r7, [r7]
	mov	t0, [r5]
	rem	r7, 256
	div	t0, 256
	mul	t0, 256
	add	t0, r7
	mov	[r5], t0
	mul	r6, 2
	mov	r7, r5
	add	r6, x15
	mov	t0, [r6]
add	r7, -3
	mov	t1, [r7]
add	r6, 1
	rem	t0, 256
add	r5, -2
	div	t1, 256
	mul	t1, 256
	add	t1, t0
	mov	[r7], t1
	mov	r6, [r6]
	mov	r7, [r5]
	rem	r6, 256
	div	r7, 256
	mul	r7, 256
	add	r7, r6
	mov	[r5], r7
add	r3, -4
	jg	r4, x12, .LBB127_66
	jmp	.LBB127_67
.LBB127_67:                             // %.loopexit115.loopexit
                                        //   in Loop: Header=BB127_35 Depth=1
	mov	r4, 0
	sub	r4, r3
.LBB127_68:                             // %.loopexit115
                                        //   in Loop: Header=BB127_35 Depth=1
	mov	r3, 100
	jl	rax, r3, .LBB127_70
	jmp	.LBB127_69
.LBB127_69:                             // %memcpy.exit76.loopexit
                                        //   in Loop: Header=BB127_35 Depth=1
	mov	r3, rax
	div	r3, 4
	rem	r3, 16384
	mul	r3, 4
	div	r3, 4
	mul	r3, 5243
	div	r3, 131072
	mov	r5, r3
	mul	r5, -100
	add	r5, rax
	rem	r5, 65536
	sub	r2, r4
	mul	r5, 2
	mov	r4, r2
add	r4, -1
	add	r5, x15
	mov	r6, [r5]
	mov	r7, [r4]
add	r5, 1
	rem	r6, 256
	div	r7, 256
	mul	r7, 256
	add	r7, r6
	mov	[r4], r7
	mov	r4, [r5]
	mov	r5, [r2]
	rem	r4, 256
	div	r5, 256
	mul	r5, 256
	add	r5, r4
	mov	[r2], r5
	mov	rax, r3
.LBB127_70:                             // %memcpy.exit76
                                        //   in Loop: Header=BB127_35 Depth=1
	mov	r2, r0
add	r2, 1
	mov	r3, 10
	jl	rax, r3, .LBB127_72
	jmp	.LBB127_71
.LBB127_71:                             //   in Loop: Header=BB127_35 Depth=1
	mul	rax, 2
	add	rax, x15
	mov	r3, rax
add	r3, 1
	mov	r3, [r3]
	mov	r4, r0
add	r4, 2
	mov	r5, [r4]
	rem	r3, 256
	div	r5, 256
	mul	r5, 256
	add	r5, r3
	mov	[r4], r5
	mov	r3, [r2]
	div	r3, 256
	mul	r3, 256
add	r3, 46
	mov	[r2], r3
	mov	rax, [rax]
	rem	rax, 256
	jmp	.LBB127_73
.LBB127_72:                             //   in Loop: Header=BB127_35 Depth=1
	mov	r3, [r2]
	div	r3, 256
	mul	r3, 256
add	r3, 46
	mov	[r2], r3
	mov	r2, rax
	div	r2, 16
	rem	r2, 4
	mul	r2, 16
	sub	rax, r2
add	rax, 48
.LBB127_73:                             //   in Loop: Header=BB127_35 Depth=1
	mov	r2, [r0]
	rem	rax, 256
	div	r2, 256
	mul	r2, 256
	add	r2, rax
	mov	[r0], r2
	mov	r0, r1
add	r0, 1
	jmp	.LBB127_75
.LBB127_74:                             //   in Loop: Header=BB127_35 Depth=1
	mov	r0, x0
	add	r0, x10
	mov	r2, [r0]
add	rax, 48
	rem	rax, 256
	div	r2, 256
	mul	r2, 256
	add	r2, rax
	mov	[r0], r2
	mov	r0, 1
.LBB127_75:                             //   in Loop: Header=BB127_35 Depth=1
	add	x10, r0
	jmp	.LBB127_77
.LBB127_76:
	jmp	.LBB127_130
.LBB127_77:                             //   in Loop: Header=BB127_35 Depth=1
	mov	r0, 1
	jg	x11, r0, .LBB127_35
	jmp	.LBB127_78
.LBB127_78:
	mov	x5, 0
	mov	r0, [rsp+4]
	jl	r0, x5, .LBB127_80
	jmp	.LBB127_129
.LBB127_79:
	mov	r0, -1
	sub	r0, r4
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
	mov	x9, 0
	mov	r1, 0
.LBB127_80:
	mov	r0, [rsp+4]
	sub	x4, r0
	mov	t3, 200
	mov	x12, -2147483645
	mov	x15, mcasm_static_0c775f4563b99fb562a4db1e554ad98a
	mov	x14, r1
.LBB127_81:                             // =>This Loop Header: Depth=1
                                        //     Child Loop BB127_117 Depth 2
                                        //     Child Loop BB127_96 Depth 2
                                        //     Child Loop BB127_99 Depth 2
	mov	x1, x5
	mov	r0, rsp
add	r0, 36
	mov	[r0], 0
	mov	r0, rsp
add	r0, 32
	mov	[r0], 0
	mov	r0, rsp
add	r0, 28
	mov	[r0], 0
	mov	r0, rsp
add	r0, 24
	mov	[r0], 0
	mov	r0, rsp
add	r0, 20
	mov	[r0], 0
	mov	[rsp+16], 0
add	x5, 1
	jz	x1, .LBB127_83
	jmp	.LBB127_82
.LBB127_82:                             //   in Loop: Header=BB127_81 Depth=1
	mov	r0, x1
	mul	r0, 9
	jg	r0, x4, .LBB127_84
	jmp	.LBB127_83
.LBB127_83:                             //   in Loop: Header=BB127_81 Depth=1
	mov	r2, rsp
add	r2, 16
	mov	r0, x4
	mov	r1, x5
	call	ryu_fill_pow10_split_2_exp
	mov	r1, rsp
add	r1, 20
	mov	r6, [rsp+16]
	mov	r0, x3
	mov	r5, r6
	div	r5, 65536
	rem	r5, 65536
	rem	r0, 65536
	mov	r2, r5
	mov	r4, r6
	rem	r4, 65536
	mul	r2, r0
	mov	r3, r4
	mul	r3, r0
	div	r3, 65536
	rem	r3, 65536
	add	r3, r2
	mov	t0, [r1]
	mov	r2, r3
	div	r2, 65536
	rem	r2, 65536
	rem	r3, 65536
	mov	r1, x3
	div	r1, 65536
	rem	r1, 65536
	mov	t1, r4
	mul	t1, r1
	add	t1, r3
	div	t1, 65536
	rem	t1, 65536
	add	t1, r2
	mov	r7, r5
	mul	r7, r1
	mov	r3, x2
	rem	r3, 65536
	mov	r2, r5
	mul	r2, r3
	mov	t2, r4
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
	mul	r4, r2
	add	r4, t2
	div	r4, 65536
	rem	r4, 65536
	add	r4, t1
	mul	r5, r2
	add	r5, r4
	mov	t3, t0
	mul	t3, x2
	mul	r6, x3
add	r6, -2147483648
	add	r5, t3
	mov	t1, r6
	add	t1, r5
	mov	r4, t0
	div	r4, 65536
	rem	r4, 65536
	inline execute store success score t1 vm_regs if score t1 vm_regs < r6 vm_regs
	mov	r6, r4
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
	mov	r6, r4
	mul	r6, r2
	add	r6, r7
add	r5, -2147483648
add	t3, -2147483648
	inline execute store success score r5 vm_regs if score r5 vm_regs < t3 vm_regs
	add	r5, r6
	mul	t0, x3
	add	t1, r5
	mov	r6, t0
	add	r6, t1
add	t0, -2147483648
	mov	r7, r6
add	r7, -2147483648
	inline execute store success score t0 vm_regs if score r7 vm_regs < t0 vm_regs
add	t1, -2147483648
add	r5, -2147483648
	mov	t3, r4
	mul	t3, r0
	mov	t4, t2
	mul	t4, r0
	div	t4, 65536
	rem	t4, 65536
	add	t4, t3
	inline execute store success score r5 vm_regs if score t1 vm_regs < r5 vm_regs
	mov	t3, t4
	div	t3, 65536
	rem	t3, 65536
	rem	t4, 65536
	mul	t2, r1
	add	t2, t4
	div	t2, 65536
	rem	t2, 65536
	mov	t1, rsp
add	t1, 24
	mov	t5, rsp
add	t5, 28
	mov	t1, [t1]
	add	t2, t3
	mul	r4, r1
	add	r4, t2
	add	r4, r5
	mov	t2, t1
	div	t2, 65536
	rem	t2, 65536
	add	r4, t0
	mov	r5, t2
	mov	t4, t1
	rem	t4, 65536
	mul	r5, r3
	mov	t0, t4
	mul	t0, r3
	div	t0, 65536
	rem	t0, 65536
	add	t0, r5
	mov	x11, [t5]
	mov	r5, t0
	div	r5, 65536
	rem	r5, 65536
	rem	t0, 65536
	mov	t3, t4
	mul	t3, r2
	add	t3, t0
	div	t3, 65536
	rem	t3, 65536
	add	t3, r5
	mov	t0, t2
	mul	t0, r2
	add	t0, t3
	mov	t3, t1
	mov	r5, t2
	mul	r5, r0
	mov	t5, t4
	mul	t5, r0
	div	t5, 65536
	rem	t5, 65536
	add	t5, r5
	mul	t3, x2
	mov	r5, t5
	div	r5, 65536
	rem	r5, 65536
	rem	t5, 65536
	mul	t4, r1
	add	t4, t5
	div	t4, 65536
	rem	t4, 65536
	add	t4, r5
	mul	t2, r1
	mov	r5, x11
	div	r5, 65536
	rem	r5, 65536
	add	t2, t4
	mov	t4, r5
	mov	t5, x11
	rem	t5, 65536
	mul	t4, r3
	mov	t6, t5
	mul	t6, r3
	div	t6, 65536
	rem	t6, 65536
	add	t6, t4
	mul	t1, x3
	mov	t4, t6
	div	t4, 65536
	rem	t4, 65536
	rem	t6, 65536
	mov	t7, t5
	mul	t7, r2
	add	t7, t6
	div	t7, 65536
	rem	t7, 65536
	add	t7, t4
	mov	t4, r5
	mul	t4, r2
	add	t4, t7
	mov	t6, x11
	mov	t7, r5
	mul	t7, r0
	mov	rax, t5
	mul	rax, r0
	div	rax, 65536
	rem	rax, 65536
	add	rax, t7
	mul	t6, x2
	mov	t7, rax
	div	t7, 65536
	rem	t7, 65536
	rem	rax, 65536
	mul	t5, r1
	add	t5, rax
	div	t5, 65536
	rem	t5, 65536
	add	t5, t7
	mul	r5, r1
	add	r5, t5
	mul	x11, x3
	add	t6, t0
add	t0, -2147483648
	mov	t5, t6
add	t5, -2147483648
	inline execute store success score t0 vm_regs if score t5 vm_regs < t0 vm_regs
	add	t0, t4
	add	t6, t1
add	t3, -2147483648
	add	r6, t3
	inline execute store success score t3 vm_regs if score r6 vm_regs < t3 vm_regs
	add	t3, r4
	add	t3, t6
add	t6, -2147483648
	inline execute store success score t1 vm_regs if score t6 vm_regs < t5 vm_regs
	add	t1, t2
	inline execute store success score t4 vm_regs if score t3 vm_regs = r4 vm_regs
add	r4, -2147483648
add	t3, -2147483648
	mov	t2, rsp
add	t2, 32
	mov	t5, rsp
add	t5, 36
	mov	t2, [t2]
	inline execute store success score t3 vm_regs if score t3 vm_regs < r4 vm_regs
	inline execute store success score r4 vm_regs if score r6 vm_regs < r7 vm_regs
	sub	r4, t3
	mul	r4, t4
	mov	r6, t2
	div	r6, 65536
	rem	r6, 65536
	add	r4, t3
	mov	r7, r6
	mov	t6, t2
	rem	t6, 65536
	mul	r7, r3
	mov	t3, t6
	mul	t3, r3
	div	t3, 65536
	rem	t3, 65536
	add	t3, r7
	mov	r7, [t5]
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
	mov	t6, t3
	mul	t6, r3
	mov	t7, r7
	rem	t7, 65536
	mul	r3, t7
	div	r3, 65536
	rem	r3, 65536
	add	r3, t6
	mul	t2, x3
	mov	t6, r3
	div	t6, 65536
	rem	t6, 65536
	rem	r3, 65536
	mov	rax, t7
	mul	rax, r2
	add	rax, r3
	div	rax, 65536
	rem	rax, 65536
	add	rax, t6
	mul	r2, t3
	add	r2, rax
	mov	r3, r7
	mov	t6, t3
	mul	t6, r0
	mul	r0, t7
	div	r0, 65536
	rem	r0, 65536
	add	r0, t6
	mul	r3, x2
	mov	t6, r0
	div	t6, 65536
	rem	t6, 65536
	rem	r0, 65536
	mul	t7, r1
	add	t7, r0
	div	t7, 65536
	rem	t7, 65536
	add	t7, t6
	mul	t3, r1
	add	t3, t7
	mul	r7, x3
	add	r3, t5
add	t5, -2147483648
	mov	r0, r3
add	r0, -2147483648
	inline execute store success score x6 vm_regs if score r0 vm_regs < t5 vm_regs
	add	x6, r2
	add	r3, t2
	add	x11, t4
add	t4, -2147483648
	mov	r1, x11
add	r1, -2147483648
	inline execute store success score r2 vm_regs if score r1 vm_regs < t4 vm_regs
	add	x11, t0
	add	r2, r5
	mov	r5, x11
add	r5, -2147483648
	inline execute store success score r1 vm_regs if score r5 vm_regs < r1 vm_regs
	add	x11, t1
	add	r1, r2
	mov	r2, x11
add	r2, -2147483648
	inline execute store success score x7 vm_regs if score r2 vm_regs < r5 vm_regs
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
	add	x6, r4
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
	mov	x8, x11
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
	add	rax, x11
	jz	x14, .LBB127_101
	jmp	.LBB127_85
.LBB127_84:                             //   in Loop: Header=BB127_81 Depth=1
	mov	r1, 0
	jz	x14, .LBB127_128
	jmp	.LBB127_86
.LBB127_85:                             //   in Loop: Header=BB127_81 Depth=1
	mov	r0, x14
add	r0, -2147483639
	mov	r1, 9
	mov	t3, 200
	jg	r0, x13, .LBB127_127
	jmp	.LBB127_88
.LBB127_86:                             //   in Loop: Header=BB127_81 Depth=1
	mov	r1, 9
	mov	r0, x14
add	r0, -2147483639
	mov	rax, 0
	jg	r0, x13, .LBB127_127
	jmp	.LBB127_87
.LBB127_87:                             //   in Loop: Header=BB127_81 Depth=1
add	x14, 9
	mov	r0, x0
	add	r0, x10
	jmp	.LBB127_90
.LBB127_88:                             //   in Loop: Header=BB127_81 Depth=1
add	x14, 9
	mov	r0, x0
	add	r0, x10
	jz	rax, .LBB127_90
	jmp	.LBB127_89
.LBB127_89:                             // %memcpy.exit77
                                        //   in Loop: Header=BB127_81 Depth=1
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
	mov	r5, r0
	mov	r6, r3
	mul	r6, -100
	add	r6, r4
	mul	r6, 2
	add	r6, x15
	mov	r4, [r6]
add	r5, 7
	mov	r7, [r5]
add	r6, 1
	rem	r4, 256
	mov	t0, r0
add	t0, 8
	div	r7, 256
	mul	r7, 256
	add	r7, r4
	mov	[r5], r7
	mov	r4, [r6]
	mov	r5, [t0]
	rem	r4, 256
	div	r5, 256
	mul	r5, 256
	add	r5, r4
	mov	[t0], r5
	mov	r4, r0
	mul	r3, 2
	add	r3, x15
	mov	r5, [r3]
add	r4, 5
	mov	r6, [r4]
add	r3, 1
	rem	r5, 256
	mov	r7, r0
add	r7, 6
	div	r6, 256
	mul	r6, 256
	add	r6, r5
	mov	[r4], r6
	mov	r3, [r3]
	div	r1, 100000000
	mov	r4, [r7]
	mov	r5, r1
	mul	r5, 2
	mul	r1, 200000000
	sub	rax, r1
add	rax, -2147483648
	inline execute store success score r1 vm_regs if score rax vm_regs matches -2047483648..
	add	r1, r5
	rem	r3, 256
	mov	r5, r1
	mul	r5, -10000
	add	r5, r2
	div	r4, 256
	mov	r2, r5
	div	r2, 2
	mul	r4, 256
	mov	r6, r2
	div	r6, 1073741824
	mul	r6, -2147483648
	sub	r2, r6
	div	r2, 100
	add	r4, r3
	mov	r3, r2
	mul	r3, 2
	mul	r2, 200
	mov	r6, r5
	sub	r6, r2
add	r6, -2147483648
	inline execute store success score r2 vm_regs if score r6 vm_regs matches -2147483548..
	add	r2, r3
	mov	[r7], r4
	mov	r3, r2
	mul	r3, -100
	add	r3, r5
	mul	r3, 2
	mov	r4, r0
	add	r3, x15
	mov	r5, [r3]
add	r4, 3
	mov	r6, [r4]
add	r3, 1
	rem	r5, 256
	mov	r7, r0
add	r7, 4
	div	r6, 256
	mul	r6, 256
	add	r6, r5
	mov	[r4], r6
	mov	r3, [r3]
	mov	r4, [r7]
	rem	r3, 256
	div	r4, 256
	mul	r4, 256
	add	r4, r3
	mov	[r7], r4
	mul	r2, 2
	add	r2, x15
	mov	r3, r0
add	r3, 1
	mov	r4, [r2]
	mov	r5, [r3]
add	r2, 1
	rem	r4, 256
	div	r5, 256
	mul	r5, 256
	add	r5, r4
	mov	[r3], r5
	mov	r3, r0
add	r3, 2
	mov	r2, [r2]
	mov	r4, [r3]
	rem	r2, 256
	div	r4, 256
	mul	r4, 256
	add	r4, r2
	mov	[r3], r4
	mov	r2, [r0]
	div	r2, 256
	mul	r2, 256
	add	r2, r1
add	r2, 48
	mov	[r0], r2
	jmp	.LBB127_100
.LBB127_90:                             //   in Loop: Header=BB127_81 Depth=1
	mov	r1, r0
	rem	r1, 4
	mov	r2, 9
	jz	r1, .LBB127_95
	jmp	.LBB127_91
.LBB127_91:                             // %.preheader111.preheader
                                        //   in Loop: Header=BB127_81 Depth=1
	mov	r1, x0
	add	r1, x10
	mov	r2, [r1]
	mov	r0, r1
add	r0, 1
	div	r2, 256
	mul	r2, 256
add	r2, 48
	mov	[r1], r2
	mov	r3, r0
	rem	r3, 4
	mov	r2, 8
	jz	r3, .LBB127_95
	jmp	.LBB127_92
.LBB127_92:                             // %.preheader111.1
                                        //   in Loop: Header=BB127_81 Depth=1
	mov	r2, r1
add	r2, 1
	mov	r3, [r2]
	mov	r0, r1
add	r0, 2
	div	r3, 256
	mul	r3, 256
add	r3, 48
	mov	[r2], r3
	mov	r3, r0
	rem	r3, 4
	mov	r2, 7
	jz	r3, .LBB127_95
	jmp	.LBB127_93
.LBB127_93:                             // %.preheader111.2
                                        //   in Loop: Header=BB127_81 Depth=1
	mov	r2, r1
add	r2, 2
	mov	r3, [r2]
	mov	r0, r1
add	r0, 3
	div	r3, 256
	mul	r3, 256
add	r3, 48
	mov	[r2], r3
	mov	r3, r0
	rem	r3, 4
	mov	r2, 6
	jz	r3, .LBB127_95
	jmp	.LBB127_94
.LBB127_94:                             // %.preheader111.3
                                        //   in Loop: Header=BB127_81 Depth=1
	mov	r0, r1
add	r1, 3
	mov	r2, [r1]
add	r0, 4
	div	r2, 256
	mul	r2, 256
add	r2, 48
	mov	[r1], r2
	mov	r2, 5
.LBB127_95:                             // %.thread98.preheader
                                        //   in Loop: Header=BB127_81 Depth=1
.LBB127_96:                             // %.thread98
                                        //   Parent Loop BB127_81 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r1, r2
	mov	[r0], 808464432
add	r0, 4
add	r1, 2147483644
add	r2, -4
	jg	r1, x12, .LBB127_96
	jmp	.LBB127_97
.LBB127_97:                             // %.loopexit5.i82
                                        //   in Loop: Header=BB127_81 Depth=1
	jz	r2, .LBB127_100
	jmp	.LBB127_98
.LBB127_98:                             // %.preheader110.preheader
                                        //   in Loop: Header=BB127_81 Depth=1
	mov	r1, 0
.LBB127_99:                             // %.preheader110
                                        //   Parent Loop BB127_81 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r3, r0
	add	r3, r1
	mov	r4, [r3]
	div	r4, 256
	mul	r4, 256
add	r4, 48
add	r1, 1
	mov	[r3], r4
	jne	r2, r1, .LBB127_99
	jmp	.LBB127_100
.LBB127_100:                            // %memset.exit84
                                        //   in Loop: Header=BB127_81 Depth=1
add	x10, 9
	mov	r1, x14
	jmp	.LBB127_128
.LBB127_101:                            //   in Loop: Header=BB127_81 Depth=1
	mov	r1, 0
	mov	t3, 200
	jz	rax, .LBB127_128
	jmp	.LBB127_102
.LBB127_102:                            //   in Loop: Header=BB127_81 Depth=1
	mov	r0, rax
add	r0, -2147483648
	mov	r1, -1147483648
	jl	r0, r1, .LBB127_104
	jmp	.LBB127_103
.LBB127_103:
	call	abort
.LBB127_104:                            //   in Loop: Header=BB127_81 Depth=1
	mov	r1, 9
	mov	r0, 99999999
	jg	rax, r0, .LBB127_113
	jmp	.LBB127_105
.LBB127_105:                            //   in Loop: Header=BB127_81 Depth=1
	mov	r1, 8
	mov	r0, 9999999
	jg	rax, r0, .LBB127_113
	jmp	.LBB127_106
.LBB127_106:                            //   in Loop: Header=BB127_81 Depth=1
	mov	r1, 7
	mov	r0, 999999
	jg	rax, r0, .LBB127_113
	jmp	.LBB127_107
.LBB127_107:                            //   in Loop: Header=BB127_81 Depth=1
	mov	r1, 6
	mov	r0, 99999
	jg	rax, r0, .LBB127_113
	jmp	.LBB127_108
.LBB127_108:                            //   in Loop: Header=BB127_81 Depth=1
	mov	r1, 5
	mov	r0, 9999
	jg	rax, r0, .LBB127_113
	jmp	.LBB127_109
.LBB127_109:                            //   in Loop: Header=BB127_81 Depth=1
	mov	r1, 4
	mov	r0, 999
	jg	rax, r0, .LBB127_113
	jmp	.LBB127_110
.LBB127_110:                            //   in Loop: Header=BB127_81 Depth=1
	mov	r1, 3
	mov	r0, 99
	jg	rax, r0, .LBB127_113
	jmp	.LBB127_111
.LBB127_111:                            //   in Loop: Header=BB127_81 Depth=1
	mov	r1, 2
	mov	r0, 9
	jg	rax, r0, .LBB127_113
	jmp	.LBB127_112
.LBB127_112:                            //   in Loop: Header=BB127_81 Depth=1
	mov	r1, 1
.LBB127_113:                            //   in Loop: Header=BB127_81 Depth=1
	mov	x9, -1
	sub	x9, x1
	mul	x9, 9
	add	x9, r1
	mov	r0, r1
add	r0, -2147483648
add	x9, -1
	jg	r0, x13, .LBB127_127
	jmp	.LBB127_114
.LBB127_114:                            //   in Loop: Header=BB127_81 Depth=1
	mov	r0, [rsp+12]
	jz	r0, .LBB127_125
	jmp	.LBB127_115
.LBB127_115:                            //   in Loop: Header=BB127_81 Depth=1
	mov	r0, x0
	add	r0, x10
	mov	r3, 0
	mov	t4, 99999999
	mov	r2, 10000
	jl	rax, r2, .LBB127_119
	jmp	.LBB127_116
.LBB127_116:                            //   in Loop: Header=BB127_81 Depth=1
	mov	r3, r0
	add	r3, r1
	mov	r2, 0
.LBB127_117:                            // %memcpy.exit85
                                        //   Parent Loop BB127_81 Depth=1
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
	mov	r7, r6
	mul	r7, -100
	add	r7, r5
	mov	r5, r3
	add	r5, r2
	mul	r7, 2
	mov	t0, r5
add	t0, -1
	add	r7, x15
	mov	t1, [r7]
	mov	t2, [t0]
add	r7, 1
	rem	t1, 256
	div	t2, 256
	mul	t2, 256
	add	t2, t1
	mov	[t0], t2
	mov	r7, [r7]
	mov	t0, [r5]
	rem	r7, 256
	div	t0, 256
	mul	t0, 256
	add	t0, r7
	mov	[r5], t0
	mul	r6, 2
	mov	r7, r5
	add	r6, x15
	mov	t0, [r6]
add	r7, -3
	mov	t1, [r7]
add	r6, 1
	rem	t0, 256
add	r5, -2
	div	t1, 256
	mul	t1, 256
	add	t1, t0
	mov	[r7], t1
	mov	r6, [r6]
	mov	r7, [r5]
	rem	r6, 256
	div	r7, 256
	mul	r7, 256
	add	r7, r6
	mov	[r5], r7
add	r2, -4
	jg	r4, t4, .LBB127_117
	jmp	.LBB127_118
.LBB127_118:                            // %.loopexit113.loopexit
                                        //   in Loop: Header=BB127_81 Depth=1
	mov	r3, 0
	sub	r3, r2
.LBB127_119:                            // %.loopexit113
                                        //   in Loop: Header=BB127_81 Depth=1
	mov	r2, 100
	jl	rax, r2, .LBB127_121
	jmp	.LBB127_120
.LBB127_120:                            // %memcpy.exit87.loopexit
                                        //   in Loop: Header=BB127_81 Depth=1
	mov	r2, rax
	div	r2, 4
	rem	r2, 16384
	mul	r2, 4
	div	r2, 4
	mul	r2, 5243
	div	r2, 131072
	mov	r4, r2
	mul	r4, -100
	add	r4, rax
	rem	r4, 65536
	mov	r5, r0
	add	r5, r1
	sub	r5, r3
	mul	r4, 2
	mov	r3, r5
add	r3, -1
	add	r4, x15
	mov	r6, [r4]
	mov	r7, [r3]
add	r4, 1
	rem	r6, 256
	div	r7, 256
	mul	r7, 256
	add	r7, r6
	mov	[r3], r7
	mov	r3, [r4]
	mov	r4, [r5]
	rem	r3, 256
	div	r4, 256
	mul	r4, 256
	add	r4, r3
	mov	[r5], r4
	mov	rax, r2
.LBB127_121:                            // %memcpy.exit87
                                        //   in Loop: Header=BB127_81 Depth=1
	mov	r2, 10
	jl	rax, r2, .LBB127_123
	jmp	.LBB127_122
.LBB127_122:                            //   in Loop: Header=BB127_81 Depth=1
	mul	rax, 2
	add	rax, x15
	mov	r2, rax
add	r2, 1
	mov	r2, [r2]
	mov	r3, r0
add	r3, 2
	mov	r4, [r3]
	rem	r2, 256
	div	r4, 256
	mul	r4, 256
	add	r4, r2
	mov	[r3], r4
	mov	r2, r0
add	r2, 1
	mov	r3, [r2]
	div	r3, 256
	mul	r3, 256
add	r3, 46
	mov	[r2], r3
	mov	rax, [rax]
	rem	rax, 256
	jmp	.LBB127_124
.LBB127_123:                            //   in Loop: Header=BB127_81 Depth=1
	mov	r2, r0
add	r2, 1
	mov	r3, [r2]
	div	r3, 256
	mul	r3, 256
add	r3, 46
	mov	[r2], r3
	mov	r2, rax
	div	r2, 16
	rem	r2, 4
	mul	r2, 16
	sub	rax, r2
add	rax, 48
.LBB127_124:                            //   in Loop: Header=BB127_81 Depth=1
	mov	r2, [r0]
	rem	rax, 256
	div	r2, 256
	mul	r2, 256
	add	r2, rax
	mov	[r0], r2
	mov	r0, r1
add	r0, 1
	jmp	.LBB127_126
.LBB127_125:                            //   in Loop: Header=BB127_81 Depth=1
	mov	r0, x0
	add	r0, x10
	mov	r2, [r0]
add	x11, 48
	rem	x11, 256
	div	r2, 256
	mul	r2, 256
	add	r2, x11
	mov	[r0], r2
	mov	r0, 1
.LBB127_126:                            //   in Loop: Header=BB127_81 Depth=1
	add	x10, r0
	jmp	.LBB127_128
.LBB127_127:
	jmp	.LBB127_130
.LBB127_128:                            //   in Loop: Header=BB127_81 Depth=1
	mov	x14, r1
	jne	x5, t3, .LBB127_81
	jmp	.LBB127_129
.LBB127_129:                            // %.loopexit114
	mov	r0, [rsp+8]
	sub	r0, r1
	mov	r2, 0
	mov	x14, r1
	mov	rax, 0
	jmp	.LBB127_134
.LBB127_130:
	mov	t0, [rsp+8]
	mov	r0, t0
	sub	r0, x14
	mov	r3, r0
add	r3, -2147483648
	mov	r4, r1
add	r4, -2147483648
	mov	r2, 0
	jle	r4, r3, .LBB127_134
	jmp	.LBB127_131
.LBB127_131:
	mov	r2, [rsp+12]
	sub	r2, r1
add	r2, 1
.LBB127_132:                            // =>This Inner Loop Header: Depth=1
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
	jne	x14, r2, .LBB127_132
	jmp	.LBB127_133
.LBB127_133:
	mov	r2, rax
	mul	r2, -10
	add	r2, r1
	mov	r1, 5
	je	r2, r1, .LBB127_135
	jmp	.LBB127_134
.LBB127_134:
	inline execute store success score r1 vm_regs unless score r2 vm_regs matches ..5
	jmp	.LBB127_149
.LBB127_135:
	sub	t0, x9
	mov	r1, [rsp+4]
	add	r1, t0
	mov	r2, 0
	sub	r2, r1
	mov	r3, 1
	jl	r2, r3, .LBB127_140
	jmp	.LBB127_136
.LBB127_136:
	mov	r3, 59
	mov	r1, 1
	jg	r2, r3, .LBB127_149
	jmp	.LBB127_137
.LBB127_137:
	mov	r1, rax
	inline execute store success score r3 vm_regs unless score x2 vm_regs matches 0
	inline execute store success score r4 vm_regs unless score x3 vm_regs matches 0
	add	r4, r3
	jnz	r4, .LBB127_139
	jmp	.LBB127_138
.LBB127_138:
	call	abort
.LBB127_139:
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
.LBB127_140:
	mov	r1, -1
	jg	t0, r1, .LBB127_147
	jmp	.LBB127_141
.LBB127_141:
	mov	r1, r3
	rem	r1, 2
	jz	r1, .LBB127_147
	jmp	.LBB127_142
.LBB127_142:
	inline execute store success score r1 vm_regs unless score x2 vm_regs matches 0
	inline execute store success score r2 vm_regs unless score x3 vm_regs matches 0
	add	r2, r1
	jz	r2, .LBB127_144
	jmp	.LBB127_143
.LBB127_143:                            // %.preheader109.preheader
	mov	r2, 0
	sub	r2, t0
	mov	r3, -1
	jmp	.LBB127_145
.LBB127_144:
	call	abort
.LBB127_145:                            // %.preheader109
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
	jnz	r5, .LBB127_145
	jmp	.LBB127_146
.LBB127_146:
add	r2, -2147483648
add	r3, -2147483648
	mov	r1, 1
	jge	r3, r2, .LBB127_148
	jmp	.LBB127_149
.LBB127_147:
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
	jne	r2, r1, .LBB127_149
	jmp	.LBB127_148
.LBB127_148:
	mov	r1, 2
.LBB127_149:
	jz	x14, .LBB127_171
	jmp	.LBB127_150
.LBB127_150:
	mov	r2, x0
	add	r2, x10
	jnz	rax, .LBB127_166
	jmp	.LBB127_151
.LBB127_151:
	mov	r4, r2
	rem	r4, 4
	mov	r3, r0
	jz	r4, .LBB127_156
	jmp	.LBB127_152
.LBB127_152:                            // %.preheader106.preheader
	mov	r3, x0
	add	r3, x10
add	r3, 1
	mov	r4, 0
.LBB127_153:                            // %.preheader106
                                        // =>This Inner Loop Header: Depth=1
	je	r0, r4, .LBB127_183
	jmp	.LBB127_154
.LBB127_154:                            //   in Loop: Header=BB127_153 Depth=1
	mov	r5, r2
	add	r5, r4
	mov	r6, [r5]
	div	r6, 256
	mul	r6, 256
add	r6, 48
	mov	[r5], r6
	mov	r5, r3
	add	r5, r4
	rem	r5, 4
add	r4, 1
	jnz	r5, .LBB127_153
	jmp	.LBB127_155
.LBB127_155:                            // %.loopexit7.i88.loopexit
	add	r2, r4
	mov	r3, r0
	sub	r3, r4
.LBB127_156:                            // %.loopexit7.i88
	mov	r4, r3
add	r4, -2147483648
	mov	r5, -2147483644
	jl	r4, r5, .LBB127_163
	jmp	.LBB127_157
.LBB127_157:
	mov	r5, -2147483632
	jl	r4, r5, .LBB127_159
	jmp	.LBB127_158
.LBB127_158:                            // %.preheader.i90.preheader
	mov	r4, -2147483633
	jmp	.LBB127_161
.LBB127_159:                            // %.preheader435
	mov	r4, -2147483645
	mov	r5, r3
	jmp	.LBB127_162
.LBB127_160:
	mov	r4, 3
	jg	r3, r4, .LBB127_159
	jmp	.LBB127_163
.LBB127_161:                            // %.preheader.i90
                                        // =>This Inner Loop Header: Depth=1
	mov	r5, r3
	mov	r6, r2
add	r6, 4
	mov	[r2], 808464432
	mov	r7, r2
add	r7, 8
	mov	[r6], 808464432
	mov	r6, r2
add	r6, 12
	mov	[r7], 808464432
add	r2, 16
	mov	[r6], 808464432
add	r5, 2147483632
add	r3, -16
	jg	r5, r4, .LBB127_161
	jmp	.LBB127_160
.LBB127_162:                            // =>This Inner Loop Header: Depth=1
	mov	[r2], 808464432
add	r3, -4
	mov	r6, r5
add	r6, 2147483644
add	r2, 4
	mov	r5, r3
	jg	r6, r4, .LBB127_162
	jmp	.LBB127_163
.LBB127_163:                            // %.loopexit5.i89
	jz	r3, .LBB127_183
	jmp	.LBB127_164
.LBB127_164:                            // %.preheader105.preheader
	mov	r4, r2
.LBB127_165:                            // %.preheader105
                                        // =>This Inner Loop Header: Depth=1
	mov	r5, [r2]
add	r3, -1
add	r4, 1
	div	r5, 256
	mul	r5, 256
add	r5, 48
	mov	[r2], r5
	mov	r2, r4
	jz	r3, .LBB127_183
	jmp	.LBB127_165
.LBB127_166:
	mov	r4, r0
add	r4, -1
	mov	r3, 0
	jz	r4, .LBB127_169
	jmp	.LBB127_167
.LBB127_167:
	mov	r5, x10
	add	r5, r0
	add	r5, x0
add	r5, -1
	mov	r7, 0
	mov	r6, mcasm_static_0c775f4563b99fb562a4db1e554ad98a
add	r4, -2147483648
	mov	t0, rax
.LBB127_168:                            // %memcpy.exit92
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
	mov	t1, rax
	mul	t1, -100
	add	t1, t0
	mul	t1, 2
	mov	t0, r5
add	t0, -1
	add	t1, r6
	mov	t2, [t1]
	mov	t3, [t0]
add	t1, 1
	rem	t2, 256
	div	t3, 256
	mul	t3, 256
	add	t3, t2
	mov	[t0], t3
	mov	t0, [t1]
	mov	t1, [r5]
	rem	t0, 256
	div	t1, 256
	mul	t1, 256
	add	t1, t0
	mov	[r5], t1
add	r3, 2
	mov	t1, r7
add	t1, -2147483646
add	r5, -2
	mov	t0, rax
	mov	r7, r3
	jl	t1, r4, .LBB127_168
	jmp	.LBB127_169
.LBB127_169:                            // %.loopexit108
	mov	r4, r0
add	r4, -2147483648
	mov	r5, r3
add	r5, -2147483648
	jge	r5, r4, .LBB127_183
	jmp	.LBB127_170
.LBB127_170:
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
	add	r2, r0
	sub	r2, r3
add	r2, -1
	mov	r3, [r2]
	inline execute store success score r4 vm_regs if score r4 vm_regs matches -2147483638..
	mul	r4, 10
	sub	rax, r4
	div	r3, 256
	mul	r3, 256
	add	r3, rax
add	r3, 48
	mov	[r2], r3
	jmp	.LBB127_183
.LBB127_171:
	mov	r2, [rsp+12]
	jz	r2, .LBB127_182
	jmp	.LBB127_172
.LBB127_172:
	mov	r2, x0
	add	r2, x10
	mov	r5, 0
	mov	r4, rax
add	r4, -2147483648
	mov	r6, -2147473648
	mov	r3, r2
	add	r3, r0
	jl	r4, r6, .LBB127_176
	jmp	.LBB127_173
.LBB127_173:
	mov	r4, 0
	mov	r5, mcasm_static_0c775f4563b99fb562a4db1e554ad98a
	mov	r6, -2047483649
.LBB127_174:                            // %memcpy.exit93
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
	mov	t2, t1
	mul	t2, -100
	add	t2, t0
	mov	t0, r3
	add	t0, r4
	mul	t2, 2
	mov	t3, t0
add	t3, -1
	add	t2, r5
	mov	t4, [t2]
	mov	t5, [t3]
add	t2, 1
	rem	t4, 256
	div	t5, 256
	mul	t5, 256
	add	t5, t4
	mov	[t3], t5
	mov	t2, [t2]
	mov	t3, [t0]
	rem	t2, 256
	div	t3, 256
	mul	t3, 256
	add	t3, t2
	mov	[t0], t3
	mul	t1, 2
	mov	t2, t0
	add	t1, r5
	mov	t3, [t1]
add	t2, -3
	mov	t4, [t2]
add	t1, 1
	rem	t3, 256
add	t0, -2
	div	t4, 256
	mul	t4, 256
	add	t4, t3
	mov	[t2], t4
	mov	t1, [t1]
	mov	t2, [t0]
	rem	t1, 256
	div	t2, 256
	mul	t2, 256
	add	t2, t1
	mov	[t0], t2
add	r7, -2147483648
add	r4, -4
	jg	r7, r6, .LBB127_174
	jmp	.LBB127_175
.LBB127_175:                            // %.loopexit104.loopexit
	mov	r5, 0
	sub	r5, r4
.LBB127_176:                            // %.loopexit104
	mov	r4, 100
	jl	rax, r4, .LBB127_178
	jmp	.LBB127_177
.LBB127_177:                            // %memcpy.exit95.loopexit
	mov	r4, rax
	div	r4, 4
	rem	r4, 16384
	mul	r4, 4
	div	r4, 4
	mul	r4, 5243
	div	r4, 131072
	mov	r6, r4
	mul	r6, -100
	add	r6, rax
	rem	r6, 65536
	sub	r3, r5
	mul	r6, 2
	mov	r5, r3
add	r5, -1
	mov	r7, mcasm_static_0c775f4563b99fb562a4db1e554ad98a
	add	r7, r6
	mov	r6, [r7]
	mov	t0, [r5]
add	r7, 1
	rem	r6, 256
	div	t0, 256
	mul	t0, 256
	add	t0, r6
	mov	[r5], t0
	mov	r5, [r7]
	mov	r6, [r3]
	rem	r5, 256
	div	r6, 256
	mul	r6, 256
	add	r6, r5
	mov	[r3], r6
	mov	rax, r4
.LBB127_178:                            // %memcpy.exit95
	mov	r3, 10
	jl	rax, r3, .LBB127_180
	jmp	.LBB127_179
.LBB127_179:
	mul	rax, 2
	mov	r3, mcasm_static_0c775f4563b99fb562a4db1e554ad98a
	add	r3, rax
	mov	r4, r3
add	r4, 1
	mov	r4, [r4]
	mov	r5, r2
add	r5, 2
	mov	r6, [r5]
	rem	r4, 256
	div	r6, 256
	mul	r6, 256
	add	r6, r4
	mov	[r5], r6
	mov	r4, r2
add	r4, 1
	mov	r5, [r4]
	div	r5, 256
	mul	r5, 256
add	r5, 46
	mov	[r4], r5
	mov	rax, [r3]
	rem	rax, 256
	jmp	.LBB127_181
.LBB127_180:
	mov	r3, r2
add	r3, 1
	mov	r4, [r3]
	div	r4, 256
	mul	r4, 256
add	r4, 46
	mov	[r3], r4
	mov	r3, rax
	div	r3, 16
	rem	r3, 4
	mul	r3, 16
	sub	rax, r3
add	rax, 48
.LBB127_181:
	mov	r3, [r2]
	rem	rax, 256
	div	r3, 256
	mul	r3, 256
	add	r3, rax
	mov	[r2], r3
add	r0, 1
	jmp	.LBB127_183
.LBB127_182:
	mov	r0, x0
	add	r0, x10
	mov	r2, [r0]
add	rax, 48
	rem	rax, 256
	div	r2, 256
	mul	r2, 256
	add	r2, rax
	mov	[r0], r2
	mov	r0, 1
.LBB127_183:                            // %memset.exit91
	add	r0, x10
	jz	r1, .LBB127_196
	jmp	.LBB127_184
.LBB127_184:
	mov	r2, 0
	jz	r0, .LBB127_190
	jmp	.LBB127_185
.LBB127_185:                            // %.preheader103.preheader
	mov	r5, x0
add	r5, -1
	mov	r6, 46
	mov	r7, 57
	mov	r4, r0
.LBB127_186:                            // %.preheader103
                                        // =>This Inner Loop Header: Depth=1
	mov	r3, r5
	add	r3, r4
	mov	t0, [r3]
	rem	t0, 256
	je	t0, r6, .LBB127_195
	jmp	.LBB127_187
.LBB127_187:                            // %.preheader103
                                        //   in Loop: Header=BB127_186 Depth=1
	je	t0, r7, .LBB127_191
	jmp	.LBB127_188
.LBB127_188:                            // %.preheader103
	mov	r2, 45
	jne	t0, r2, .LBB127_192
	jmp	.LBB127_189
.LBB127_189:                            // %.preheader103..loopexit.loopexit_crit_edge
	mov	r2, r4
.LBB127_190:                            // %.loopexit
	add	r2, x0
	mov	r1, [r2]
	div	r1, 256
	mul	r1, 256
add	r1, 49
	mov	[r2], r1
add	x9, 1
	jmp	.LBB127_196
.LBB127_191:                            //   in Loop: Header=BB127_186 Depth=1
	mov	r1, [r3]
	div	r1, 256
	mul	r1, 256
add	r1, 48
	mov	[r3], r1
	mov	r1, 1
	jmp	.LBB127_195
.LBB127_192:
	mov	r2, 2
	jne	r1, r2, .LBB127_194
	jmp	.LBB127_193
.LBB127_193:
	mov	r1, t0
	rem	r1, 2
	rem	r1, 256
	jz	r1, .LBB127_196
	jmp	.LBB127_194
.LBB127_194:
	mov	r1, [r3]
add	t0, 1
	rem	t0, 256
	div	r1, 256
	mul	r1, 256
	add	r1, t0
	mov	[r3], r1
	jmp	.LBB127_196
.LBB127_195:                            //   in Loop: Header=BB127_186 Depth=1
add	r4, -1
	jz	r4, .LBB127_190
	jmp	.LBB127_186
.LBB127_196:
	mov	r1, x0
	add	r1, r0
	mov	r2, [r1]
	div	r2, 256
	mul	r2, 256
add	r2, 101
	mov	[r1], r2
	inline execute store success score r2 vm_regs unless score x9 vm_regs matches 0..
	mul	r2, 2
	mov	r3, -1
add	r2, 43
	jg	x9, r3, .LBB127_198
	jmp	.LBB127_197
.LBB127_197:
	mov	r3, 0
	sub	r3, x9
	mov	x9, r3
.LBB127_198:
	mov	r3, r1
add	r3, 1
	mov	r4, [r3]
	rem	r2, 256
	div	r4, 256
	mul	r4, 256
	add	r4, r2
	mov	[r3], r4
	mov	r3, r0
	mov	r2, 100
add	r3, 2
	jl	x9, r2, .LBB127_200
	jmp	.LBB127_199
.LBB127_199:                            // %memcpy.exit96
	mov	r2, x9
	div	r2, 2
	mov	r4, r2
	div	r4, 1073741824
	mul	r4, -2147483648
	sub	r2, r4
	div	r2, 10
	mov	r4, r2
	mul	r4, 2
	mul	r2, 20
	mov	r5, x9
	sub	r5, r2
add	r5, -2147483648
	inline execute store success score r2 vm_regs if score r5 vm_regs matches -2147483638..
	add	r2, r4
	mov	r4, r2
	mul	r4, 2
	mov	r5, mcasm_static_0c775f4563b99fb562a4db1e554ad98a
	add	r5, r4
	mov	r4, [r5]
	add	x0, r3
	mov	r3, [x0]
add	r5, 1
	rem	r4, 256
	mov	r6, x0
add	r6, 1
	div	r3, 256
	mul	r3, 256
	add	r3, r4
	mov	[x0], r3
	mov	r3, [r5]
	mov	r4, [r6]
	rem	r3, 256
	div	r4, 256
	mul	r4, 256
	add	r4, r3
	mul	r2, 246
	add	r2, x9
	mov	[r6], r4
	mov	r3, r2
	div	r3, 16
	rem	r3, 4
	mul	r3, 16
add	r1, 4
	mov	r4, [r1]
	sub	r2, r3
add	r2, 48
	rem	r2, 256
	div	r4, 256
	mul	r4, 256
	add	r4, r2
	mov	[r1], r4
add	r0, 5
	jmp	.LBB127_201
.LBB127_200:                            // %memcpy.exit97
	mul	x9, 2
	mov	r1, mcasm_static_0c775f4563b99fb562a4db1e554ad98a
	add	r1, x9
	mov	r2, [r1]
	add	x0, r3
	mov	r3, [x0]
add	r1, 1
	rem	r2, 256
	mov	r4, x0
add	r4, 1
	div	r3, 256
	mul	r3, 256
	add	r3, r2
	mov	[x0], r3
	mov	r1, [r1]
	mov	r2, [r4]
	rem	r1, 256
	div	r2, 256
	mul	r2, 256
	add	r2, r1
	mov	[r4], r2
add	r0, 4
.LBB127_201:                            // %memcpy.exit63
	mov	rax, r0
	mov	x15, [rsp+40]
	mov	x14, [rsp+44]
	mov	x13, [rsp+48]
	mov	x12, [rsp+52]
	mov	x11, [rsp+56]
	mov	x10, [rsp+60]
	mov	x9, [rsp+64]
	mov	x8, [rsp+68]
	mov	x7, [rsp+72]
	mov	x6, [rsp+76]
	mov	x5, [rsp+80]
	mov	x4, [rsp+84]
	mov	x3, [rsp+88]
	mov	x2, [rsp+92]
	mov	x1, [rsp+96]
	mov	x0, [rsp+100]
add	rsp, 104
	ret
// -- End function
// -- Begin function d2exp_buffered
d2exp_buffered:                         // @d2exp_buffered
// %bb.0:
sub	rsp, 4
	mov	[rsp], x0
	mov	x0, r3
	call	d2exp_buffered_n
	add	rax, x0
	mov	r0, [rax]
	div	r0, 256
	mul	r0, 256
	mov	[rax], r0
	mov	x0, [rsp]
add	rsp, 4
	ret
// -- End function
// -- Begin function d2exp
d2exp:                                  // @d2exp
// %bb.0:
sub	rsp, 16
	mov	[rsp+12], x0
	mov	[rsp+8], x1
	mov	[rsp+4], x2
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
	mov	r0, [rax]
	div	r0, 256
	mul	r0, 256
	mov	[rax], r0
	mov	rax, x3
	mov	x3, [rsp]
	mov	x2, [rsp+4]
	mov	x1, [rsp+8]
	mov	x0, [rsp+12]
add	rsp, 16
	ret
// -- End function
// -- Begin function strtol
strtol:                                 // @strtol
// %bb.0:
	mov	r3, r2
add	r3, -2147483648
	mov	r4, -2147483612
	jg	r3, r4, .LBB130_3
	jmp	.LBB130_1
.LBB130_1:
	mov	r3, 1
	je	r2, r3, .LBB130_3
	jmp	.LBB130_2
.LBB130_2:                              // %.preheader6.preheader
	mov	r5, r0
add	r5, 1
	mov	r3, -2147483643
	mov	r4, 32
	jmp	.LBB130_5
.LBB130_3:
	mov	r2, mcasm_static_c36e2a1e9dbe54145ed78edb6b5912ff
	mov	[r2], 22
	mov	rax, 0
	jz	r1, .LBB130_40
	jmp	.LBB130_4
.LBB130_4:
	mov	[r1], r0
	jmp	.LBB130_40
.LBB130_5:                              // %.preheader6
                                        // =>This Inner Loop Header: Depth=1
	mov	r6, r5
add	r6, -1
	mov	t0, [r6]
	rem	t0, 256
	mov	r6, t0
add	r6, 2147483639
	jl	r6, r3, .LBB130_9
	jmp	.LBB130_6
.LBB130_6:                              // %.preheader6
                                        //   in Loop: Header=BB130_5 Depth=1
	je	t0, r4, .LBB130_9
	jmp	.LBB130_7
.LBB130_7:                              // %.preheader6
	mov	r3, 43
	je	t0, r3, .LBB130_11
	jmp	.LBB130_8
.LBB130_8:                              // %.preheader6
	mov	r3, 45
	je	t0, r3, .LBB130_10
	jmp	.LBB130_13
.LBB130_9:                              // %.preheader6.backedge
                                        //   in Loop: Header=BB130_5 Depth=1
add	r5, 1
	jmp	.LBB130_5
.LBB130_10:                             // %.loopexit8.loopexit
	mov	r3, 1
	jmp	.LBB130_12
.LBB130_11:                             // %.loopexit8.loopexit1
	mov	r3, 0
.LBB130_12:                             // %.loopexit8
	mov	t0, [r5]
add	r5, 1
	rem	t0, 256
	jmp	.LBB130_14
.LBB130_13:                             // %.loopexit7.loopexit
	mov	r3, 0
.LBB130_14:                             // %.loopexit7
	mov	r4, t0
	rem	r4, 256
	mov	r6, 48
	jne	r4, r6, .LBB130_20
	jmp	.LBB130_15
.LBB130_15:
	mov	r4, r2
	rem	r4, 16
	mov	r6, r2
	div	r6, 32
	rem	r6, 2
	mul	r6, 32
	add	r6, r4
	jnz	r6, .LBB130_18
	jmp	.LBB130_16
.LBB130_16:
	mov	r4, [r5]
	rem	r4, 256
	mov	r6, r4
	rem	r6, 32
	div	r4, 64
	mul	r4, 64
	add	r4, r6
	rem	r4, 256
	mov	r6, 88
	jne	r4, r6, .LBB130_18
	jmp	.LBB130_17
.LBB130_17:
	mov	r0, r5
add	r0, 1
	mov	t0, [r0]
	rem	t0, 256
	mov	r6, r5
add	r6, 2
	mov	r4, 16
	mov	r0, r5
	jmp	.LBB130_22
.LBB130_18:
	mov	r4, 8
	mov	t0, 48
	mov	r6, r5
	jz	r2, .LBB130_22
	jmp	.LBB130_19
.LBB130_19:
	mov	r6, r5
	mov	r4, r2
	jmp	.LBB130_22
.LBB130_20:
	mov	r4, 10
	mov	r6, r5
	jz	r2, .LBB130_22
	jmp	.LBB130_21
.LBB130_21:
	mov	r6, r5
	mov	r4, r2
.LBB130_22:
	rem	t0, 256
	mov	r5, r4
	mov	r7, t0
add	r7, -1
add	r5, -2147483648
	mov	r2, r7
	div	r2, 32
	rem	r2, 2
	mul	r2, 32
	sub	r7, r2
	mov	r2, t0
add	r2, -2147483648
	mov	t1, -2147483591
add	r7, -6
	jg	r2, t1, .LBB130_24
	jmp	.LBB130_23
.LBB130_23:
	mov	r7, t0
.LBB130_24:
	mov	r2, r3
add	r2, 2147483647
	mov	t0, r7
add	t0, 2147483600
	mov	rax, 0
	jge	t0, r5, .LBB130_34
	jmp	.LBB130_25
.LBB130_25:                             // %.preheader.preheader
	mov	r0, r2
	div	r0, 2
	mov	t0, r0
	div	t0, 1073741824
	mov	t1, r4
	div	t1, 1073741824
	mul	t0, -2147483648
	div	t1, 2
	sub	r0, t0
add	t1, 1
	mul	t1, r0
	div	t1, r4
	mul	t1, 2
	mov	r0, t1
	mul	r0, r4
	mov	t0, r2
	sub	t0, r0
add	t0, -2147483648
	inline execute store success score t0 vm_regs if score t0 vm_regs >= r5 vm_regs
	add	t0, t1
	mov	r0, t0
	mul	r0, r4
	mov	t1, r2
	sub	t1, r0
add	r7, -48
add	r6, -1
	mov	t2, t0
add	t2, -2147483648
	mov	t3, -2147483591
add	t1, -2147483648
	mov	r0, r6
.LBB130_26:                             // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r6, rax
add	r6, -2147483648
	jg	r6, t2, .LBB130_29
	jmp	.LBB130_27
.LBB130_27:                             //   in Loop: Header=BB130_26 Depth=1
	mov	r6, r7
add	r6, -2147483648
	jle	r6, t1, .LBB130_30
	jmp	.LBB130_28
.LBB130_28:                             //   in Loop: Header=BB130_26 Depth=1
	jne	rax, t0, .LBB130_30
	jmp	.LBB130_29
.LBB130_29:                             //   in Loop: Header=BB130_26 Depth=1
	mov	r6, r3
	div	r6, 2
	rem	r6, 2
	mul	r6, 2
	sub	r3, r6
add	r3, 2
	jmp	.LBB130_31
.LBB130_30:                             //   in Loop: Header=BB130_26 Depth=1
	mul	rax, r4
	add	rax, r7
.LBB130_31:                             //   in Loop: Header=BB130_26 Depth=1
add	r0, 1
	mov	r7, [r0]
	rem	r7, 256
	mov	r6, r7
add	r6, -1
	mov	t4, r6
	div	t4, 32
	rem	t4, 2
	mul	t4, 32
	sub	r6, t4
	mov	t4, r7
add	t4, -2147483648
add	r6, -6
	jg	t4, t3, .LBB130_33
	jmp	.LBB130_32
.LBB130_32:                             //   in Loop: Header=BB130_26 Depth=1
	mov	r6, r7
.LBB130_33:                             //   in Loop: Header=BB130_26 Depth=1
	mov	r7, r6
add	r6, 2147483600
add	r7, -48
	jl	r6, r5, .LBB130_26
	jmp	.LBB130_34
.LBB130_34:                             // %.loopexit
	jz	r1, .LBB130_36
	jmp	.LBB130_35
.LBB130_35:
	mov	[r1], r0
.LBB130_36:
	mov	r0, r3
	rem	r3, 2
	rem	r0, 256
	jz	r3, .LBB130_38
	jmp	.LBB130_37
.LBB130_37:
	mov	r1, 0
	sub	r1, rax
	mov	rax, r1
.LBB130_38:
	div	r0, 2
	rem	r0, 2
	mul	r0, 2
	jz	r0, .LBB130_40
	jmp	.LBB130_39
.LBB130_39:
	mov	r0, mcasm_static_c36e2a1e9dbe54145ed78edb6b5912ff
	mov	[r0], 34
	mov	rax, r2
.LBB130_40:
	ret
// -- End function
// -- Begin function strtoll
strtoll:                                // @strtoll
// %bb.0:
sub	rsp, 60
	mov	[rsp+56], x0
	mov	[rsp+52], x1
	mov	[rsp+48], x2
	mov	[rsp+44], x3
	mov	[rsp+40], x4
	mov	[rsp+36], x5
	mov	[rsp+32], x6
	mov	[rsp+28], x7
	mov	[rsp+24], x8
	mov	[rsp+20], x9
	mov	[rsp+16], x10
	mov	[rsp+12], x11
	mov	[rsp+8], x12
	mov	[rsp+4], x13
	mov	[rsp], x14
	mov	r3, r2
add	r3, -2147483648
	mov	r4, -2147483612
	mov	x0, r1
	mov	x1, r0
	jg	r3, r4, .LBB131_3
	jmp	.LBB131_1
.LBB131_1:
	mov	r0, 1
	je	r2, r0, .LBB131_3
	jmp	.LBB131_2
.LBB131_2:                              // %.preheader.preheader
	mov	r3, -2147483643
	mov	r4, 32
	mov	r0, x1
	jmp	.LBB131_5
.LBB131_3:
	mov	r0, mcasm_static_c36e2a1e9dbe54145ed78edb6b5912ff
	mov	[r0], 22
	mov	x4, 0
	mov	x3, 0
	jz	x0, .LBB131_46
	jmp	.LBB131_4
.LBB131_4:
	mov	[x0], x1
	jmp	.LBB131_46
.LBB131_5:                              // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r1, [r0]
	rem	r1, 256
	mov	r5, r1
add	r5, 2147483639
	jl	r5, r3, .LBB131_9
	jmp	.LBB131_6
.LBB131_6:                              // %.preheader
                                        //   in Loop: Header=BB131_5 Depth=1
	je	r1, r4, .LBB131_9
	jmp	.LBB131_7
.LBB131_7:                              // %.preheader
	mov	r3, 43
	je	r1, r3, .LBB131_10
	jmp	.LBB131_8
.LBB131_8:                              // %.preheader
	mov	r3, 45
	je	r1, r3, .LBB131_10
	jmp	.LBB131_11
.LBB131_9:                              // %isspace.exit
                                        //   in Loop: Header=BB131_5 Depth=1
add	r0, 1
	jmp	.LBB131_5
.LBB131_10:
add	r0, 1
	rem	r1, 256
	inline execute store success score x5 vm_regs unless score r1 vm_regs matches 45
	jmp	.LBB131_12
.LBB131_11:                             // %.loopexit51.loopexit
	mov	x5, 1
.LBB131_12:                             // %.loopexit51
	mov	r1, r2
	div	r1, 16
	rem	r1, 2
	mul	r1, 16
	mov	r3, r2
	sub	r3, r1
add	r3, 16
	mov	r1, 16
	mov	x2, r2
	je	r3, r1, .LBB131_13
	jmp	.LBB131_18
.LBB131_13:
	mov	r1, [r0]
	rem	r1, 256
	mov	r3, 48
	mov	x2, 10
	jne	r1, r3, .LBB131_16
	jmp	.LBB131_14
.LBB131_14:
	mov	r1, r0
add	r1, 1
	mov	r1, [r1]
	rem	r1, 256
	mov	r3, r1
	div	r3, 32
	rem	r3, 2
	mul	r3, 32
	sub	r1, r3
add	r1, 32
	mov	r3, 120
	mov	x2, 8
	je	r1, r3, .LBB131_15
	jmp	.LBB131_16
.LBB131_15:
add	r0, 2
	mov	x2, 16
	jmp	.LBB131_18
.LBB131_16:
	jz	r2, .LBB131_18
	jmp	.LBB131_17
.LBB131_17:
	mov	x2, r2
.LBB131_18:
	mov	x6, 2147483647
	rem	x5, 2
	mov	x7, -1
	jnz	x5, .LBB131_20
	jmp	.LBB131_19
.LBB131_19:
	mov	x6, -2147483648
	mov	x7, 0
.LBB131_20:
	mov	r2, [r0]
	rem	r2, 256
	mov	r1, r2
	mov	r3, r2
add	r3, 2147483600
	mov	r4, -2147483638
add	r1, -48
	jl	r3, r4, .LBB131_25
	jmp	.LBB131_21
.LBB131_21:
	mov	r1, r2
add	r1, -65
	rem	r1, 256
add	r1, -2147483648
	mov	r3, -2147483622
	jl	r1, r3, .LBB131_24
	jmp	.LBB131_22
.LBB131_22:
	mov	r4, r2
add	r4, -97
	rem	r4, 256
add	r2, -87
add	r4, -2147483648
	mov	r1, r2
	jl	r4, r3, .LBB131_25
	jmp	.LBB131_23
.LBB131_23:
	mov	r1, 36
	jmp	.LBB131_25
.LBB131_24:
add	r2, -55
	mov	r1, r2
.LBB131_25:
	mov	x4, 0
	mov	x3, 0
	jge	r1, x2, .LBB131_42
	jmp	.LBB131_26
.LBB131_26:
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
.LBB131_27:                             // =>This Inner Loop Header: Depth=1
	mov	r0, [x1]
	rem	r0, 256
	mov	x14, r0
	mov	r1, r0
add	r1, 2147483600
add	x14, -48
	jl	r1, x8, .LBB131_32
	jmp	.LBB131_28
.LBB131_28:                             //   in Loop: Header=BB131_27 Depth=1
	mov	r1, r0
add	r1, -65
	rem	r1, 256
add	r1, -2147483648
	jg	r1, x12, .LBB131_30
	jmp	.LBB131_29
.LBB131_29:                             //   in Loop: Header=BB131_27 Depth=1
add	r0, -55
	mov	x14, r0
	jmp	.LBB131_32
.LBB131_30:                             //   in Loop: Header=BB131_27 Depth=1
	mov	r1, r0
add	r1, -97
	rem	r1, 256
add	r0, -87
add	r1, -2147483648
	mov	x14, r0
	jl	r1, x13, .LBB131_32
	jmp	.LBB131_31
.LBB131_31:                             //   in Loop: Header=BB131_27 Depth=1
	mov	x14, 36
.LBB131_32:                             //   in Loop: Header=BB131_27 Depth=1
	jge	x14, x2, .LBB131_42
	jmp	.LBB131_33
.LBB131_33:                             //   in Loop: Header=BB131_27 Depth=1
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
	jnz	r2, .LBB131_41
	jmp	.LBB131_34
.LBB131_34:
	mov	r0, mcasm_static_c36e2a1e9dbe54145ed78edb6b5912ff
	mov	[r0], 34
	mov	r0, -2147483638
	mov	r1, -2147483623
	mov	r2, -2147483622
.LBB131_35:                             // =>This Inner Loop Header: Depth=1
add	x1, 1
	mov	r3, [x1]
	rem	r3, 256
	mov	r4, r3
	mov	r5, r3
add	r5, 2147483600
add	r4, -48
	jl	r5, r0, .LBB131_40
	jmp	.LBB131_36
.LBB131_36:                             //   in Loop: Header=BB131_35 Depth=1
	mov	r4, r3
add	r4, -65
	rem	r4, 256
add	r4, -2147483648
	jg	r4, r1, .LBB131_38
	jmp	.LBB131_37
.LBB131_37:                             //   in Loop: Header=BB131_35 Depth=1
add	r3, -55
	mov	r4, r3
	jmp	.LBB131_40
.LBB131_38:                             //   in Loop: Header=BB131_35 Depth=1
	mov	r5, r3
add	r5, -97
	rem	r5, 256
add	r3, -87
add	r5, -2147483648
	mov	r4, r3
	jl	r5, r2, .LBB131_40
	jmp	.LBB131_39
.LBB131_39:                             //   in Loop: Header=BB131_35 Depth=1
	mov	r4, 36
.LBB131_40:                             //   in Loop: Header=BB131_35 Depth=1
	mov	x4, x7
	mov	x3, x6
	jl	r4, x2, .LBB131_35
	jmp	.LBB131_42
.LBB131_41:                             //   in Loop: Header=BB131_27 Depth=1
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
	jmp	.LBB131_27
.LBB131_42:                             // %.loopexit
	jz	x0, .LBB131_44
	jmp	.LBB131_43
.LBB131_43:
	mov	[x0], x1
.LBB131_44:
	jnz	x5, .LBB131_46
	jmp	.LBB131_45
.LBB131_45:
	mov	r0, 0
	mov	r1, 0
	sub	r1, x4
	inline execute store success score r2 vm_regs unless score x4 vm_regs matches 0
	add	x3, r2
	sub	r0, x3
	mov	x4, r1
	mov	x3, r0
.LBB131_46:
	mov	rax, x4
	mov	t0, x3
	mov	x14, [rsp]
	mov	x13, [rsp+4]
	mov	x12, [rsp+8]
	mov	x11, [rsp+12]
	mov	x10, [rsp+16]
	mov	x9, [rsp+20]
	mov	x8, [rsp+24]
	mov	x7, [rsp+28]
	mov	x6, [rsp+32]
	mov	x5, [rsp+36]
	mov	x4, [rsp+40]
	mov	x3, [rsp+44]
	mov	x2, [rsp+48]
	mov	x1, [rsp+52]
	mov	x0, [rsp+56]
add	rsp, 60
	ret
// -- End function
// -- Begin function strtoul
strtoul:                                // @strtoul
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
	mov	r2, mcasm_static_c36e2a1e9dbe54145ed78edb6b5912ff
	mov	[r2], 22
	mov	rax, 0
	jz	r1, .LBB132_40
	jmp	.LBB132_4
.LBB132_4:
	mov	[r1], r0
	jmp	.LBB132_40
.LBB132_5:                              // %.preheader6
                                        // =>This Inner Loop Header: Depth=1
	mov	r6, r5
add	r6, -1
	mov	r7, [r6]
	rem	r7, 256
	mov	r6, r7
add	r6, 2147483639
	jl	r6, r3, .LBB132_9
	jmp	.LBB132_6
.LBB132_6:                              // %.preheader6
                                        //   in Loop: Header=BB132_5 Depth=1
	je	r7, r4, .LBB132_9
	jmp	.LBB132_7
.LBB132_7:                              // %.preheader6
	mov	r3, 43
	je	r7, r3, .LBB132_11
	jmp	.LBB132_8
.LBB132_8:                              // %.preheader6
	mov	r3, 45
	je	r7, r3, .LBB132_10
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
	mov	r7, [r5]
add	r5, 1
	rem	r7, 256
	jmp	.LBB132_14
.LBB132_13:                             // %.loopexit7.loopexit
	mov	r3, 0
.LBB132_14:                             // %.loopexit7
	mov	r4, r7
	rem	r4, 256
	mov	r6, 48
	jne	r4, r6, .LBB132_20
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
	mov	r4, [r5]
	rem	r4, 256
	mov	r6, r4
	rem	r6, 32
	div	r4, 64
	mul	r4, 64
	add	r4, r6
	rem	r4, 256
	mov	r6, 88
	jne	r4, r6, .LBB132_18
	jmp	.LBB132_17
.LBB132_17:
	mov	r0, r5
add	r0, 1
	mov	r7, [r0]
	rem	r7, 256
	mov	r6, r5
add	r6, 2
	mov	r4, 16
	mov	r0, r5
	jmp	.LBB132_22
.LBB132_18:
	mov	r7, 48
	mov	r4, 8
	mov	r6, r5
	jz	r2, .LBB132_22
	jmp	.LBB132_19
.LBB132_19:
	mov	r4, r2
	mov	r6, r5
	jmp	.LBB132_22
.LBB132_20:
	mov	r4, 10
	mov	r6, r5
	jz	r2, .LBB132_22
	jmp	.LBB132_21
.LBB132_21:
	mov	r4, r2
	mov	r6, r5
.LBB132_22:
	rem	r7, 256
	mov	r2, r4
	mov	r5, r7
add	r5, -1
add	r2, -2147483648
	mov	t0, r5
	div	t0, 32
	rem	t0, 2
	mul	t0, 32
	sub	r5, t0
	mov	t0, r7
add	t0, -2147483648
	mov	t1, -2147483591
add	r5, -6
	jg	t0, t1, .LBB132_24
	jmp	.LBB132_23
.LBB132_23:
	mov	r5, r7
.LBB132_24:
	mov	r7, r5
add	r7, 2147483600
	mov	rax, 0
	jge	r7, r2, .LBB132_34
	jmp	.LBB132_25
.LBB132_25:                             // %.preheader.preheader
	mov	r0, r4
	div	r0, 1073741824
	div	r0, 2
	mul	r0, 2147483647
add	r0, 2147483647
	div	r0, r4
	mul	r0, 2
	mov	r7, r0
	mul	r7, r4
	mov	t0, r7
	div	t0, 2
	rem	t0, 1073741824
	mul	t0, 2
	add	t0, t0
	sub	r7, t0
add	r7, 2147483647
	inline execute store success score r7 vm_regs if score r7 vm_regs >= r2 vm_regs
	add	r7, r0
	mov	r0, r7
	mul	r0, r4
	mov	t0, -1
	sub	t0, r0
add	r5, -48
add	r6, -1
	mov	t1, r7
add	t1, -2147483648
	mov	t2, -2147483591
add	t0, -2147483648
	mov	r0, r6
.LBB132_26:                             // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r6, rax
add	r6, -2147483648
	jg	r6, t1, .LBB132_29
	jmp	.LBB132_27
.LBB132_27:                             //   in Loop: Header=BB132_26 Depth=1
	mov	r6, r5
add	r6, -2147483648
	jle	r6, t0, .LBB132_30
	jmp	.LBB132_28
.LBB132_28:                             //   in Loop: Header=BB132_26 Depth=1
	jne	rax, r7, .LBB132_30
	jmp	.LBB132_29
.LBB132_29:                             //   in Loop: Header=BB132_26 Depth=1
	mov	r5, r3
	div	r5, 2
	rem	r5, 2
	mul	r5, 2
	sub	r3, r5
add	r3, 2
	jmp	.LBB132_31
.LBB132_30:                             //   in Loop: Header=BB132_26 Depth=1
	mul	rax, r4
	add	rax, r5
.LBB132_31:                             //   in Loop: Header=BB132_26 Depth=1
add	r0, 1
	mov	r5, [r0]
	rem	r5, 256
	mov	r6, r5
add	r6, -1
	mov	t3, r6
	div	t3, 32
	rem	t3, 2
	mul	t3, 32
	sub	r6, t3
	mov	t3, r5
add	t3, -2147483648
add	r6, -6
	jg	t3, t2, .LBB132_33
	jmp	.LBB132_32
.LBB132_32:                             //   in Loop: Header=BB132_26 Depth=1
	mov	r6, r5
.LBB132_33:                             //   in Loop: Header=BB132_26 Depth=1
	mov	r5, r6
add	r6, 2147483600
add	r5, -48
	jl	r6, r2, .LBB132_26
	jmp	.LBB132_34
.LBB132_34:                             // %.loopexit
	jz	r1, .LBB132_36
	jmp	.LBB132_35
.LBB132_35:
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
	mov	r0, mcasm_static_c36e2a1e9dbe54145ed78edb6b5912ff
	mov	[r0], 34
	mov	rax, -1
.LBB132_40:
	ret
// -- End function
// -- Begin function strtoull
strtoull:                               // @strtoull
// %bb.0:
sub	rsp, 48
	mov	[rsp+44], x0
	mov	[rsp+40], x1
	mov	[rsp+36], x2
	mov	[rsp+32], x3
	mov	[rsp+28], x4
	mov	[rsp+24], x5
	mov	[rsp+20], x6
	mov	[rsp+16], x7
	mov	[rsp+12], x8
	mov	[rsp+8], x9
	mov	[rsp+4], x10
	mov	[rsp], x11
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
	mov	r3, -2147483643
	mov	r4, 32
	mov	r0, x1
	jmp	.LBB133_5
.LBB133_3:
	mov	r0, mcasm_static_c36e2a1e9dbe54145ed78edb6b5912ff
	mov	[r0], 22
	mov	x4, 0
	mov	x3, 0
	jz	x0, .LBB133_44
	jmp	.LBB133_4
.LBB133_4:
	mov	[x0], x1
	jmp	.LBB133_44
.LBB133_5:                              // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r1, [r0]
	rem	r1, 256
	mov	r5, r1
add	r5, 2147483639
	jl	r5, r3, .LBB133_9
	jmp	.LBB133_6
.LBB133_6:                              // %.preheader
                                        //   in Loop: Header=BB133_5 Depth=1
	je	r1, r4, .LBB133_9
	jmp	.LBB133_7
.LBB133_7:                              // %.preheader
	mov	r3, 43
	je	r1, r3, .LBB133_10
	jmp	.LBB133_8
.LBB133_8:                              // %.preheader
	mov	r3, 45
	je	r1, r3, .LBB133_10
	jmp	.LBB133_11
.LBB133_9:                              // %isspace.exit
                                        //   in Loop: Header=BB133_5 Depth=1
add	r0, 1
	jmp	.LBB133_5
.LBB133_10:
add	r0, 1
	rem	r1, 256
	inline execute store success score x5 vm_regs unless score r1 vm_regs matches 45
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
	mov	r1, [r0]
	rem	r1, 256
	mov	r3, 48
	mov	x2, 10
	jne	r1, r3, .LBB133_16
	jmp	.LBB133_14
.LBB133_14:
	mov	r1, r0
add	r1, 1
	mov	r1, [r1]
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
	mov	r2, [r0]
	rem	r2, 256
	mov	r1, r2
	mov	r3, r2
add	r3, 2147483600
	mov	r4, -2147483638
add	r1, -48
	jl	r3, r4, .LBB133_23
	jmp	.LBB133_19
.LBB133_19:
	mov	r1, r2
add	r1, -65
	rem	r1, 256
add	r1, -2147483648
	mov	r3, -2147483622
	jl	r1, r3, .LBB133_22
	jmp	.LBB133_20
.LBB133_20:
	mov	r4, r2
add	r4, -97
	rem	r4, 256
add	r2, -87
add	r4, -2147483648
	mov	r1, r2
	jl	r4, r3, .LBB133_23
	jmp	.LBB133_21
.LBB133_21:
	mov	r1, 36
	jmp	.LBB133_23
.LBB133_22:
add	r2, -55
	mov	r1, r2
.LBB133_23:
	mov	x4, 0
	mov	x3, 0
	jge	r1, x2, .LBB133_40
	jmp	.LBB133_24
.LBB133_24:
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
.LBB133_25:                             // =>This Inner Loop Header: Depth=1
	mov	r0, [x1]
	rem	r0, 256
	mov	x11, r0
	mov	r1, r0
add	r1, 2147483600
add	x11, -48
	jl	r1, x6, .LBB133_30
	jmp	.LBB133_26
.LBB133_26:                             //   in Loop: Header=BB133_25 Depth=1
	mov	r1, r0
add	r1, -65
	rem	r1, 256
add	r1, -2147483648
	jg	r1, x9, .LBB133_28
	jmp	.LBB133_27
.LBB133_27:                             //   in Loop: Header=BB133_25 Depth=1
add	r0, -55
	mov	x11, r0
	jmp	.LBB133_30
.LBB133_28:                             //   in Loop: Header=BB133_25 Depth=1
	mov	r1, r0
add	r1, -97
	rem	r1, 256
add	r0, -87
add	r1, -2147483648
	mov	x11, r0
	jl	r1, x10, .LBB133_30
	jmp	.LBB133_29
.LBB133_29:                             //   in Loop: Header=BB133_25 Depth=1
	mov	x11, 36
.LBB133_30:                             //   in Loop: Header=BB133_25 Depth=1
	jge	x11, x2, .LBB133_40
	jmp	.LBB133_31
.LBB133_31:                             //   in Loop: Header=BB133_25 Depth=1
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
	jnz	r2, .LBB133_39
	jmp	.LBB133_32
.LBB133_32:
	mov	r0, mcasm_static_c36e2a1e9dbe54145ed78edb6b5912ff
	mov	[r0], 34
	mov	r0, -2147483638
	mov	r1, -2147483623
	mov	r2, -2147483622
	mov	x4, -1
	mov	x3, -1
.LBB133_33:                             // =>This Inner Loop Header: Depth=1
add	x1, 1
	mov	r3, [x1]
	rem	r3, 256
	mov	r4, r3
	mov	r5, r3
add	r5, 2147483600
add	r4, -48
	jl	r5, r0, .LBB133_38
	jmp	.LBB133_34
.LBB133_34:                             //   in Loop: Header=BB133_33 Depth=1
	mov	r4, r3
add	r4, -65
	rem	r4, 256
add	r4, -2147483648
	jg	r4, r1, .LBB133_36
	jmp	.LBB133_35
.LBB133_35:                             //   in Loop: Header=BB133_33 Depth=1
add	r3, -55
	mov	r4, r3
	jmp	.LBB133_38
.LBB133_36:                             //   in Loop: Header=BB133_33 Depth=1
	mov	r5, r3
add	r5, -97
	rem	r5, 256
add	r3, -87
add	r5, -2147483648
	mov	r4, r3
	jl	r5, r2, .LBB133_38
	jmp	.LBB133_37
.LBB133_37:                             //   in Loop: Header=BB133_33 Depth=1
	mov	r4, 36
.LBB133_38:                             //   in Loop: Header=BB133_33 Depth=1
	jl	r4, x2, .LBB133_33
	jmp	.LBB133_40
.LBB133_39:                             //   in Loop: Header=BB133_25 Depth=1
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
	jmp	.LBB133_25
.LBB133_40:                             // %.loopexit
	jz	x0, .LBB133_42
	jmp	.LBB133_41
.LBB133_41:
	mov	[x0], x1
.LBB133_42:
	rem	x5, 2
	jnz	x5, .LBB133_44
	jmp	.LBB133_43
.LBB133_43:
	mov	r0, 0
	mov	r1, 0
	sub	r1, x4
	inline execute store success score r2 vm_regs unless score x4 vm_regs matches 0
	add	x3, r2
	sub	r0, x3
	mov	x4, r1
	mov	x3, r0
.LBB133_44:
	mov	rax, x4
	mov	t0, x3
	mov	x11, [rsp]
	mov	x10, [rsp+4]
	mov	x9, [rsp+8]
	mov	x8, [rsp+12]
	mov	x7, [rsp+16]
	mov	x6, [rsp+20]
	mov	x5, [rsp+24]
	mov	x4, [rsp+28]
	mov	x3, [rsp+32]
	mov	x2, [rsp+36]
	mov	x1, [rsp+40]
	mov	x0, [rsp+44]
add	rsp, 48
	ret
// -- End function
// -- Begin function bcmp
bcmp:                                   // @bcmp
// %bb.0:
	mov	r3, r2
add	r3, -2147483648
	mov	r5, -2147483644
	mov	r4, r2
	jl	r3, r5, .LBB134_5
	jmp	.LBB134_1
.LBB134_1:
	mov	t4, r1
	mov	t5, r0
	call	__mcasm_and_255
	mov	r3, rax
	mov	r4, r1
	add	r4, r0
	sub	r4, r3
	rem	r4, 4
	jnz	r4, .LBB134_6
	jmp	.LBB134_2
.LBB134_2:                              // %.preheader.i.preheader
	mov	r3, -2147483645
.LBB134_3:                              // %.preheader.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r4, [r0]
	mov	r5, [r1]
	jne	r4, r5, .LBB134_6
	jmp	.LBB134_4
.LBB134_4:                              //   in Loop: Header=BB134_3 Depth=1
add	r0, 4
	mov	r4, r2
add	r4, -4
	mov	r5, r2
add	r5, 2147483644
add	r1, 4
	mov	r2, r4
	jg	r5, r3, .LBB134_3
	jmp	.LBB134_5
.LBB134_5:                              // %.loopexit8.i
	mov	rax, 0
	mov	r2, r4
	jz	r4, .LBB134_10
	jmp	.LBB134_6
.LBB134_6:                              // %.loopexit7.i.preheader
.LBB134_7:                              // %.loopexit7.i
                                        // =>This Inner Loop Header: Depth=1
	mov	rax, [r0]
	mov	r3, [r1]
	rem	rax, 256
	rem	r3, 256
	je	rax, r3, .LBB134_9
	jmp	.LBB134_8
.LBB134_8:
	rem	r3, 256
	rem	rax, 256
	sub	rax, r3
	jmp	.LBB134_10
.LBB134_9:                              //   in Loop: Header=BB134_7 Depth=1
add	r2, -1
add	r0, 1
add	r1, 1
	mov	rax, 0
	jnz	r2, .LBB134_7
	jmp	.LBB134_10
.LBB134_10:                             // %memcmp.exit
	ret
// -- End function
// -- Begin function bcopy
bcopy:                                  // @bcopy
// %bb.0:
	mov	r4, r1
add	r4, -2147483648
	mov	r3, r0
add	r3, -2147483648
	jge	r3, r4, .LBB135_10
	jmp	.LBB135_1
.LBB135_1:
	mov	r3, r0
	add	r3, r2
	mov	r5, r3
add	r5, -2147483648
	jge	r4, r5, .LBB135_10
	jmp	.LBB135_2
.LBB135_2:
	mov	r4, r1
	mov	r5, r2
add	r5, -2147483648
	mov	r6, -2147483644
	add	r4, r2
	jl	r5, r6, .LBB135_7
	jmp	.LBB135_3
.LBB135_3:
	mov	t4, r3
	mov	t5, r4
	call	__mcasm_and_255
	mov	r5, rax
	mov	r6, r3
	add	r6, r4
	sub	r6, r5
	rem	r6, 4
	jnz	r6, .LBB135_8
	jmp	.LBB135_4
.LBB135_4:                              // %.preheader.i.preheader
	mov	r3, -2147483645
.LBB135_5:                              // %.preheader.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r4, r2
	mov	r5, r0
	add	r5, r4
add	r5, -4
	mov	r5, [r5]
	mov	r6, r1
	add	r6, r4
add	r6, -4
	mov	[r6], r5
add	r4, 2147483644
add	r2, -4
	jg	r4, r3, .LBB135_5
	jmp	.LBB135_6
.LBB135_6:                              // %.loopexit9.i.loopexit
	add	r0, r2
	add	r1, r2
	mov	r4, r1
	mov	r3, r0
.LBB135_7:                              // %.loopexit9.i
	jz	r2, .LBB135_21
	jmp	.LBB135_8
.LBB135_8:                              // %.preheader
add	r3, -1
add	r4, -1
.LBB135_9:                              // =>This Inner Loop Header: Depth=1
	mov	r0, [r3]
	mov	r1, [r4]
add	r2, -1
	rem	r0, 256
	div	r1, 256
	mul	r1, 256
	add	r1, r0
	mov	[r4], r1
add	r3, -1
add	r4, -1
	jz	r2, .LBB135_21
	jmp	.LBB135_9
.LBB135_10:
	mov	r3, r2
add	r3, -2147483648
	mov	r4, -2147483644
	jl	r3, r4, .LBB135_18
	jmp	.LBB135_11
.LBB135_11:
	mov	t4, r1
	mov	t5, r0
	call	__mcasm_and_255
	mov	r4, rax
	mov	r5, r1
	add	r5, r0
	sub	r5, r4
	rem	r5, 4
	jnz	r5, .LBB135_19
	jmp	.LBB135_12
.LBB135_12:
	mov	r4, -2147483632
	jl	r3, r4, .LBB135_14
	jmp	.LBB135_13
.LBB135_13:                             // %.preheader12.i.preheader
	mov	r3, -2147483633
	jmp	.LBB135_16
.LBB135_14:                             // %.preheader54
	mov	r3, -2147483645
	mov	r4, r2
	jmp	.LBB135_17
.LBB135_15:
	mov	r3, 3
	jg	r2, r3, .LBB135_14
	jmp	.LBB135_18
.LBB135_16:                             // %.preheader12.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r4, [r0]
	mov	r5, r0
add	r5, 4
	mov	[r1], r4
	mov	r4, [r5]
	mov	r5, r1
add	r5, 4
	mov	r6, r0
add	r6, 8
	mov	[r5], r4
	mov	r4, [r6]
	mov	r5, r2
	mov	r6, r1
add	r6, 8
	mov	r7, r0
add	r7, 12
	mov	t0, r1
	mov	[r6], r4
	mov	r4, [r7]
add	t0, 12
add	r0, 16
add	r1, 16
	mov	[t0], r4
add	r5, 2147483632
add	r2, -16
	jg	r5, r3, .LBB135_16
	jmp	.LBB135_15
.LBB135_17:                             // =>This Inner Loop Header: Depth=1
	mov	r5, [r0]
add	r0, 4
	mov	[r1], r5
add	r2, -4
	mov	r5, r4
add	r5, 2147483644
add	r1, 4
	mov	r4, r2
	jg	r5, r3, .LBB135_17
	jmp	.LBB135_18
.LBB135_18:                             // %.loopexit11.i
	jz	r2, .LBB135_21
	jmp	.LBB135_19
.LBB135_19:                             // %.preheader49
	mov	r3, r1
.LBB135_20:                             // =>This Inner Loop Header: Depth=1
	mov	r4, [r0]
add	r2, -1
	mov	r5, [r1]
add	r0, 1
	rem	r4, 256
add	r3, 1
	div	r5, 256
	mul	r5, 256
	add	r5, r4
	mov	[r1], r5
	mov	r1, r3
	jnz	r2, .LBB135_20
	jmp	.LBB135_21
.LBB135_21:                             // %memmove.exit
	ret
// -- End function
// -- Begin function bzero
bzero:                                  // @bzero
// %bb.0:
	mov	r2, r0
	rem	r2, 4
	jz	r2, .LBB136_4
	jmp	.LBB136_1
.LBB136_1:                              // %.preheader1.preheader
	mov	r2, r0
add	r2, 1
	mov	r3, r0
.LBB136_2:                              // %.preheader1
                                        // =>This Inner Loop Header: Depth=1
	jz	r1, .LBB136_14
	jmp	.LBB136_3
.LBB136_3:                              //   in Loop: Header=BB136_2 Depth=1
	mov	r4, [r3]
add	r1, -1
	mov	r0, r3
add	r0, 1
	div	r4, 256
	mul	r4, 256
	mov	[r3], r4
	mov	r4, r2
	rem	r4, 4
add	r2, 1
	mov	r3, r0
	jnz	r4, .LBB136_2
	jmp	.LBB136_4
.LBB136_4:                              // %.loopexit7.i
	mov	r2, r1
add	r2, -2147483648
	mov	r3, -2147483644
	jl	r2, r3, .LBB136_11
	jmp	.LBB136_5
.LBB136_5:
	mov	r3, -2147483632
	jl	r2, r3, .LBB136_7
	jmp	.LBB136_6
.LBB136_6:                              // %.preheader.i.preheader
	mov	r2, -2147483633
	jmp	.LBB136_9
.LBB136_7:                              // %.preheader30
	mov	r2, -2147483645
	mov	r3, r1
	jmp	.LBB136_10
.LBB136_8:
	mov	r2, 3
	jg	r1, r2, .LBB136_7
	jmp	.LBB136_11
.LBB136_9:                              // %.preheader.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r3, r1
	mov	r4, r0
add	r4, 4
	mov	[r0], 0
	mov	r5, r0
add	r5, 8
	mov	[r4], 0
	mov	r4, r0
add	r4, 12
	mov	[r5], 0
add	r0, 16
	mov	[r4], 0
add	r3, 2147483632
add	r1, -16
	jg	r3, r2, .LBB136_9
	jmp	.LBB136_8
.LBB136_10:                             // =>This Inner Loop Header: Depth=1
	mov	[r0], 0
add	r1, -4
	mov	r4, r3
add	r4, 2147483644
add	r0, 4
	mov	r3, r1
	jg	r4, r2, .LBB136_10
	jmp	.LBB136_11
.LBB136_11:                             // %.loopexit5.i
	jz	r1, .LBB136_14
	jmp	.LBB136_12
.LBB136_12:                             // %.preheader.preheader
	mov	r2, r0
.LBB136_13:                             // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r3, [r0]
add	r1, -1
add	r2, 1
	div	r3, 256
	mul	r3, 256
	mov	[r0], r3
	mov	r0, r2
	jnz	r1, .LBB136_13
	jmp	.LBB136_14
.LBB136_14:                             // %memset.exit
	ret
// -- End function
// -- Begin function index
index:                                  // @index
// %bb.0:
	rem	r1, 256
	mov	r3, r0
	rem	r3, 4
	jz	r1, .LBB137_3
	jmp	.LBB137_1
.LBB137_1:
	jz	r3, .LBB137_11
	jmp	.LBB137_2
.LBB137_2:
	mov	r3, r0
add	r3, 1
	jmp	.LBB137_13
.LBB137_3:
	mov	r2, r0
	jz	r3, .LBB137_7
	jmp	.LBB137_4
.LBB137_4:                              // %.preheader2.i.preheader
	mov	r1, r0
add	r1, 1
	mov	r2, r0
.LBB137_5:                              // %.preheader2.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r0, [r2]
	rem	r0, 256
	jz	r0, .LBB137_22
	jmp	.LBB137_6
.LBB137_6:                              //   in Loop: Header=BB137_5 Depth=1
add	r2, 1
	mov	r0, r1
	rem	r0, 4
add	r1, 1
	jnz	r0, .LBB137_5
	jmp	.LBB137_7
.LBB137_7:                              // %.loopexit4.i.preheader
add	r2, -5
	mov	r0, -2139062144
.LBB137_8:                              // %.loopexit4.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r1, r2
add	r1, 5
	mov	r1, [r1]
	mov	r3, 16843008
	sub	r3, r1
	mov	t4, r3
	mov	t5, r1
	call	__mcasm_and_255
	mov	r1, rax
	mov	r3, 16843008
	sub	r3, r1
	mov	r1, r3
	div	r1, 32768
	rem	r1, 2
	mul	r1, 32768
	mov	r4, r3
	div	r4, 128
	rem	r4, 2
	mul	r4, 128
	add	r4, r1
	mov	r1, r3
	div	r1, 8388608
	rem	r1, 2
	mul	r1, 8388608
	add	r1, r4
	div	r3, 1073741824
	div	r3, 2
	mul	r3, -2147483648
	add	r3, r1
add	r2, 4
	je	r3, r0, .LBB137_8
	jmp	.LBB137_9
.LBB137_9:                              // %.preheader.i.preheader
.LBB137_10:                             // %.preheader.i
                                        // =>This Inner Loop Header: Depth=1
add	r2, 1
	mov	r0, [r2]
	rem	r0, 256
	jz	r0, .LBB137_22
	jmp	.LBB137_10
.LBB137_11:                             // %.loopexit9.i
	mov	r3, [r0]
	mov	r4, 16843008
	mov	r2, 16843008
	sub	r2, r3
	mov	t4, r2
	mov	t5, r3
	call	__mcasm_and_255
	mov	r2, rax
	sub	r4, r2
	mov	r2, r4
	div	r2, 32768
	rem	r2, 2
	mul	r2, 32768
	mov	r5, r4
	div	r5, 128
	rem	r5, 2
	mul	r5, 128
	add	r5, r2
	mov	r2, r4
	div	r2, 8388608
	rem	r2, 2
	mul	r2, 8388608
	add	r2, r5
	div	r4, 1073741824
	div	r4, 2
	mul	r4, -2147483648
	add	r4, r2
	mov	r2, -2139062144
	jne	r4, r2, .LBB137_18
	jmp	.LBB137_12
.LBB137_12:                             // %.preheader5.i.preheader
	mov	r4, r1
	mul	r4, 16843009
	jmp	.LBB137_16
.LBB137_13:                             // =>This Inner Loop Header: Depth=1
	mov	r4, [r0]
	rem	r4, 256
	mov	r2, 0
	jz	r4, .LBB137_22
	jmp	.LBB137_14
.LBB137_14:                             //   in Loop: Header=BB137_13 Depth=1
	rem	r4, 256
	mov	r2, r0
	je	r4, r1, .LBB137_22
	jmp	.LBB137_15
.LBB137_15:                             //   in Loop: Header=BB137_13 Depth=1
add	r0, 1
	mov	r2, r3
	rem	r2, 4
add	r3, 1
	jz	r2, .LBB137_11
	jmp	.LBB137_13
.LBB137_16:                             // %.preheader5.i
                                        // =>This Inner Loop Header: Depth=1
	mov	t4, r3
	mov	t5, r4
	call	__mcasm_and_255
	mov	r5, rax
	add	r3, r4
	add	r5, r5
	sub	r3, r5
	mov	r5, 16843008
	sub	r5, r3
	mov	t4, r5
	mov	t5, r3
	call	__mcasm_and_255
	mov	r3, rax
	mov	r5, 16843008
	sub	r5, r3
	mov	r3, r5
	div	r3, 32768
	rem	r3, 2
	mul	r3, 32768
	mov	r6, r5
	div	r6, 128
	rem	r6, 2
	mul	r6, 128
	add	r6, r3
	mov	r3, r5
	div	r3, 8388608
	rem	r3, 2
	mul	r3, 8388608
	add	r3, r6
	div	r5, 1073741824
	div	r5, 2
	mul	r5, -2147483648
	add	r5, r3
	jne	r5, r2, .LBB137_18
	jmp	.LBB137_17
.LBB137_17:                             //   in Loop: Header=BB137_16 Depth=1
add	r0, 4
	mov	r3, [r0]
	mov	r5, 16843008
	sub	r5, r3
	mov	t4, r5
	mov	t5, r3
	call	__mcasm_and_255
	mov	r5, rax
	mov	r6, 16843008
	sub	r6, r5
	mov	r5, r6
	div	r5, 32768
	rem	r5, 2
	mul	r5, 32768
	mov	r7, r6
	div	r7, 128
	rem	r7, 2
	mul	r7, 128
	add	r7, r5
	mov	r5, r6
	div	r5, 8388608
	rem	r5, 2
	mul	r5, 8388608
	add	r5, r7
	div	r6, 1073741824
	div	r6, 2
	mul	r6, -2147483648
	add	r6, r5
	je	r6, r2, .LBB137_16
	jmp	.LBB137_18
.LBB137_18:                             // %.loopexit6.i
add	r0, -1
.LBB137_19:                             // =>This Inner Loop Header: Depth=1
add	r0, 1
	mov	r3, [r0]
	rem	r3, 256
	mov	r2, r3
	rem	r2, 256
	jz	r3, .LBB137_21
	jmp	.LBB137_20
.LBB137_20:                             //   in Loop: Header=BB137_19 Depth=1
	jne	r2, r1, .LBB137_19
	jmp	.LBB137_21
.LBB137_21:
	inline execute store success score r2 vm_regs if score r2 vm_regs = r1 vm_regs
	mul	r2, r0
.LBB137_22:                             // %strchr.exit
	mov	rax, r2
	ret
// -- End function
// -- Begin function memccpy
memccpy:                                // @memccpy
// %bb.0:
	mov	r4, r3
add	r4, -2147483648
	mov	r5, -2147483644
	rem	r2, 256
	jl	r4, r5, .LBB138_5
	jmp	.LBB138_1
.LBB138_1:
	mov	t4, r1
	mov	t5, r0
	call	__mcasm_and_255
	mov	r4, rax
	mov	r5, r1
	add	r5, r0
	sub	r5, r4
	rem	r5, 4
	jnz	r5, .LBB138_5
	jmp	.LBB138_2
.LBB138_2:
	mov	r4, r2
	mul	r4, 16843009
	mov	r5, -2139062144
	mov	r6, -2147483645
.LBB138_3:                              // =>This Inner Loop Header: Depth=1
	mov	r7, [r1]
	mov	t0, r7
	add	t0, r4
	mov	t4, r7
	mov	t5, r4
	call	__mcasm_and_255
	mov	t1, rax
	add	t1, t1
	sub	t0, t1
	mov	t1, 16843008
	sub	t1, t0
	mov	t4, t1
	mov	t5, t0
	call	__mcasm_and_255
	mov	t0, rax
	mov	t1, 16843008
	sub	t1, t0
	mov	t0, t1
	div	t0, 32768
	rem	t0, 2
	mul	t0, 32768
	mov	t2, t1
	div	t2, 128
	rem	t2, 2
	mul	t2, 128
	add	t2, t0
	mov	t0, t1
	div	t0, 8388608
	rem	t0, 2
	mul	t0, 8388608
	add	t0, t2
	div	t1, 1073741824
	div	t1, 2
	mul	t1, -2147483648
	add	t1, t0
	jne	t1, r5, .LBB138_5
	jmp	.LBB138_4
.LBB138_4:                              //   in Loop: Header=BB138_3 Depth=1
add	r1, 4
	mov	[r0], r7
	mov	r7, r3
add	r3, -4
add	r7, 2147483644
add	r0, 4
	jg	r7, r6, .LBB138_3
	jmp	.LBB138_5
.LBB138_5:                              // %.loopexit
.LBB138_6:                              // =>This Inner Loop Header: Depth=1
	mov	rax, 0
	jz	r3, .LBB138_8
	jmp	.LBB138_7
.LBB138_7:                              //   in Loop: Header=BB138_6 Depth=1
	mov	r4, [r1]
add	r3, -1
	mov	r5, [r0]
add	r1, 1
	rem	r4, 256
	mov	rax, r0
add	rax, 1
	div	r5, 256
	mul	r5, 256
	add	r5, r4
	mov	[r0], r5
	mov	r0, rax
	jne	r4, r2, .LBB138_6
	jmp	.LBB138_8
.LBB138_8:
	ret
// -- End function
// -- Begin function memchr
memchr:                                 // @memchr
// %bb.0:
	mov	r3, r0
	rem	r3, 4
	rem	r1, 256
	jz	r3, .LBB139_5
	jmp	.LBB139_1
.LBB139_1:
	mov	r3, r0
add	r3, 1
.LBB139_2:                              // =>This Inner Loop Header: Depth=1
	mov	rax, 0
	jz	r2, .LBB139_13
	jmp	.LBB139_3
.LBB139_3:                              //   in Loop: Header=BB139_2 Depth=1
	mov	r4, [r0]
	rem	r4, 256
	mov	rax, r0
	je	r4, r1, .LBB139_13
	jmp	.LBB139_4
.LBB139_4:                              //   in Loop: Header=BB139_2 Depth=1
add	r0, 1
	mov	r4, r3
	rem	r4, 4
add	r3, 1
add	r2, -1
	jnz	r4, .LBB139_2
	jmp	.LBB139_5
.LBB139_5:                              // %.loopexit9
	mov	r3, r2
add	r3, -2147483648
	mov	r4, -2147483644
	jl	r3, r4, .LBB139_9
	jmp	.LBB139_6
.LBB139_6:
	mov	r4, r1
	mul	r4, 16843009
	mov	r5, -2139062144
	mov	r6, -2147483645
	mov	r3, r2
.LBB139_7:                              // =>This Inner Loop Header: Depth=1
	mov	r2, [r0]
	mov	t4, r2
	mov	t5, r4
	call	__mcasm_and_255
	mov	r7, rax
	add	r2, r4
	add	r7, r7
	sub	r2, r7
	mov	r7, 16843008
	sub	r7, r2
	mov	t4, r7
	mov	t5, r2
	call	__mcasm_and_255
	mov	r2, rax
	mov	r7, 16843008
	sub	r7, r2
	mov	r2, r7
	div	r2, 32768
	rem	r2, 2
	mul	r2, 32768
	mov	t0, r7
	div	t0, 128
	rem	t0, 2
	mul	t0, 128
	add	t0, r2
	mov	r2, r7
	div	r2, 8388608
	rem	r2, 2
	mul	r2, 8388608
	add	r2, t0
	div	r7, 1073741824
	div	r7, 2
	mul	r7, -2147483648
	add	r7, r2
	jne	r7, r5, .LBB139_10
	jmp	.LBB139_8
.LBB139_8:                              //   in Loop: Header=BB139_7 Depth=1
	mov	r2, r3
add	r2, -4
	mov	r7, r3
add	r7, 2147483644
add	r0, 4
	mov	r3, r2
	jg	r7, r6, .LBB139_7
	jmp	.LBB139_9
.LBB139_9:                              // %.loopexit6
	mov	rax, 0
	mov	r3, r2
	jz	r2, .LBB139_13
	jmp	.LBB139_10
.LBB139_10:                             // %.loopexit5
.LBB139_11:                             // =>This Inner Loop Header: Depth=1
	mov	r2, [r0]
	rem	r2, 256
	mov	rax, r0
	je	r2, r1, .LBB139_13
	jmp	.LBB139_12
.LBB139_12:                             //   in Loop: Header=BB139_11 Depth=1
add	r3, -1
add	r0, 1
	mov	rax, 0
	jnz	r3, .LBB139_11
	jmp	.LBB139_13
.LBB139_13:                             // %.loopexit
	ret
// -- End function
// -- Begin function memcmp
memcmp:                                 // @memcmp
// %bb.0:
	mov	r3, r2
add	r3, -2147483648
	mov	r5, -2147483644
	mov	r4, r2
	jl	r3, r5, .LBB140_5
	jmp	.LBB140_1
.LBB140_1:
	mov	t4, r1
	mov	t5, r0
	call	__mcasm_and_255
	mov	r3, rax
	mov	r4, r1
	add	r4, r0
	sub	r4, r3
	rem	r4, 4
	jnz	r4, .LBB140_6
	jmp	.LBB140_2
.LBB140_2:                              // %.preheader.preheader
	mov	r3, -2147483645
.LBB140_3:                              // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r4, [r0]
	mov	r5, [r1]
	jne	r4, r5, .LBB140_6
	jmp	.LBB140_4
.LBB140_4:                              //   in Loop: Header=BB140_3 Depth=1
add	r0, 4
	mov	r4, r2
add	r4, -4
	mov	r5, r2
add	r5, 2147483644
add	r1, 4
	mov	r2, r4
	jg	r5, r3, .LBB140_3
	jmp	.LBB140_5
.LBB140_5:                              // %.loopexit8
	mov	rax, 0
	mov	r2, r4
	jz	r4, .LBB140_10
	jmp	.LBB140_6
.LBB140_6:                              // %.loopexit7.preheader
.LBB140_7:                              // %.loopexit7
                                        // =>This Inner Loop Header: Depth=1
	mov	rax, [r0]
	mov	r3, [r1]
	rem	rax, 256
	rem	r3, 256
	je	rax, r3, .LBB140_9
	jmp	.LBB140_8
.LBB140_8:
	rem	r3, 256
	rem	rax, 256
	sub	rax, r3
	jmp	.LBB140_10
.LBB140_9:                              //   in Loop: Header=BB140_7 Depth=1
add	r2, -1
add	r0, 1
add	r1, 1
	mov	rax, 0
	jnz	r2, .LBB140_7
	jmp	.LBB140_10
.LBB140_10:                             // %.loopexit
	ret
// -- End function
// -- Begin function memcpy
memcpy:                                 // @memcpy
// %bb.0:
	mov	r3, r2
add	r3, -2147483648
	mov	r5, -2147483632
	mov	rax, r0
	mov	r4, rax
	jl	r3, r5, .LBB141_13
	jmp	.LBB141_1
.LBB141_1:
	mov	r4, rax
	rem	r4, 4
	mov	r3, 8
	sub	r3, r4
	mov	r0, 0
	mov	r5, r1
.LBB141_2:                              // =>This Inner Loop Header: Depth=1
	mov	r6, r1
	add	r6, r0
	mov	r7, rax
	add	r7, r0
	mov	r6, [r6]
	mov	t0, [r7]
	rem	r6, 256
	div	t0, 256
	mul	t0, 256
	add	t0, r6
	mov	[r7], t0
add	r0, 1
add	r5, 1
	jne	r3, r0, .LBB141_2
	jmp	.LBB141_3
.LBB141_3:
	mov	r3, r1
	add	r3, r0
	add	r2, r4
	mov	r4, r3
	rem	r4, 4
add	r2, -8
	jnz	r4, .LBB141_10
	jmp	.LBB141_4
.LBB141_4:
	mov	r4, rax
	mov	r5, r2
add	r5, -2147483648
	mov	r6, -2147483632
	add	r4, r0
	jl	r5, r6, .LBB141_7
	jmp	.LBB141_5
.LBB141_5:                              // %.preheader.preheader
	mov	r4, rax
	add	r4, r0
	add	r1, r0
	mov	r0, 0
	mov	r3, -2147483633
	jmp	.LBB141_8
.LBB141_6:
	add	r1, r0
	mov	r5, 4
	add	r4, r0
	mov	r3, r1
	jl	r2, r5, .LBB141_13
	jmp	.LBB141_7
.LBB141_7:                              // %.preheader59
	mov	r0, -2147483645
	mov	r5, r2
	mov	r1, r3
	jmp	.LBB141_9
.LBB141_8:                              // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r5, r2
	mov	r6, r1
	add	r6, r0
	mov	r7, r4
	mov	t0, [r6]
	mov	t1, r6
add	t1, 4
	mov	t1, [t1]
	add	r7, r0
	mov	[r7], t0
	mov	t0, r7
add	t0, 4
	mov	[t0], t1
	mov	t0, r6
add	t0, 8
	mov	t0, [t0]
	mov	t1, r7
add	r6, 12
	mov	r6, [r6]
add	t1, 8
	mov	[t1], t0
add	r7, 12
	mov	[r7], r6
add	r2, -16
add	r5, 2147483632
add	r0, 16
	jg	r5, r3, .LBB141_8
	jmp	.LBB141_6
.LBB141_9:                              // =>This Inner Loop Header: Depth=1
	mov	r3, [r1]
add	r1, 4
	mov	[r4], r3
add	r2, -4
	mov	r3, r5
add	r3, 2147483644
add	r4, 4
	mov	r5, r2
	jg	r3, r0, .LBB141_9
	jmp	.LBB141_13
.LBB141_10:
	mov	r6, 8
	sub	r6, r4
	rem	r5, 4
	sub	r1, r5
	mul	r4, 8
	mov	r5, r1
	add	r5, r0
	mov	t0, [r5]
	mov	r7, r1
add	r7, 4
	mov	r5, 0
	mov	t1, r4
	div	t1, 4
	rem	t1, 2
	mul	t1, 15
add	t1, 1
	mov	t2, r4
	div	t2, 2
	rem	t2, 2
	mul	t2, 3
add	t2, 1
	mul	t2, t1
	mov	t3, r4
	div	t3, 8
	rem	t3, 2
	mul	t3, 255
add	t3, 1
	mul	t3, t2
	mov	t1, r4
	div	t1, 16
	rem	t1, 2
	mul	t1, 65535
add	t1, 1
	mul	t1, t3
	mov	t2, -2147483648
	div	t2, t1
	rem	r4, 2
add	r4, 1
	div	t2, r4
add	r6, -2147483648
.LBB141_11:                             // =>This Inner Loop Header: Depth=1
	mov	t3, r2
	mov	t4, rax
	mov	t5, r0
	add	t5, r5
	add	t5, r7
	mov	t5, [t5]
	add	t4, r5
	add	t4, r0
	mov	t6, t0
	div	t6, 1073741824
	div	t6, 2
	mov	t7, t5
	sub	t7, t6
	mul	t7, t2
	mul	t7, 2
	div	t0, t1
	div	t0, r4
	sub	t0, t7
	mov	[t4], t0
add	r2, -4
add	t3, 2147483644
add	r5, 4
	mov	t0, t5
	jge	t3, r6, .LBB141_11
	jmp	.LBB141_12
.LBB141_12:
	mov	r4, r3
	div	r4, 4
	mul	r4, 4
	sub	r3, r4
	add	r3, r5
	add	r3, r1
	add	r3, r0
	add	r0, rax
	add	r0, r5
	mov	r4, r0
	mov	r1, r3
	jmp	.LBB141_14
.LBB141_13:                             // %.loopexit8
	jz	r2, .LBB141_16
	jmp	.LBB141_14
.LBB141_14:                             // %.preheader56
	mov	r0, r4
.LBB141_15:                             // =>This Inner Loop Header: Depth=1
	mov	r3, [r1]
add	r2, -1
	mov	r5, [r4]
add	r1, 1
	rem	r3, 256
add	r0, 1
	div	r5, 256
	mul	r5, 256
	add	r5, r3
	mov	[r4], r5
	mov	r4, r0
	jnz	r2, .LBB141_15
	jmp	.LBB141_16
.LBB141_16:                             // %.loopexit
	ret
// -- End function
// -- Begin function two_way_long_needle
two_way_long_needle:                    // @two_way_long_needle
// %bb.0:
sub	rsp, 1052
	mov	[rsp+1048], x0
	mov	[rsp+1044], x1
	mov	[rsp+1040], x2
	mov	[rsp+1036], x3
	mov	[rsp+1032], x4
	mov	[rsp+1028], x5
	mov	[rsp+1024], x6
	mov	r6, 0
	mov	r4, 1
	mov	r7, r3
add	r7, -2147483648
	mov	t0, -2147483646
	mov	r5, 0
	jl	r7, t0, .LBB142_22
	jmp	.LBB142_1
.LBB142_1:                              // %.preheader30.preheader
	mov	r5, -1
	mov	t2, 0
	mov	t1, 1
	mov	t0, 1
.LBB142_2:                              // %.preheader30
                                        // =>This Inner Loop Header: Depth=1
	mov	t3, r2
	add	t3, t1
	mov	t3, [t3]
	mov	t4, r2
	add	t4, r5
	add	t4, t0
	mov	t4, [t4]
	rem	t3, 256
	rem	t4, 256
	mov	t5, t3
add	t5, -2147483648
	mov	t6, t4
add	t6, -2147483648
	jge	t5, t6, .LBB142_4
	jmp	.LBB142_3
.LBB142_3:                              //   in Loop: Header=BB142_2 Depth=1
	mov	r4, t1
	sub	r4, r5
	mov	t0, 1
	jmp	.LBB142_9
.LBB142_4:                              //   in Loop: Header=BB142_2 Depth=1
	rem	t4, 256
	rem	t3, 256
	jne	t3, t4, .LBB142_8
	jmp	.LBB142_5
.LBB142_5:                              //   in Loop: Header=BB142_2 Depth=1
	je	t0, r4, .LBB142_7
	jmp	.LBB142_6
.LBB142_6:                              //   in Loop: Header=BB142_2 Depth=1
add	t0, 1
	mov	t1, t2
	jmp	.LBB142_9
.LBB142_7:                              //   in Loop: Header=BB142_2 Depth=1
	add	t2, r4
	mov	t0, 1
	mov	t1, t2
	jmp	.LBB142_9
.LBB142_8:                              //   in Loop: Header=BB142_2 Depth=1
	mov	t1, t2
add	t1, 1
	mov	t0, 1
	mov	r5, t2
	mov	r4, 1
.LBB142_9:                              //   in Loop: Header=BB142_2 Depth=1
	mov	t2, t1
	mov	t1, t0
	add	t1, t2
	mov	t3, t1
add	t3, -2147483648
	jl	t3, r7, .LBB142_2
	jmp	.LBB142_10
.LBB142_10:                             // %.preheader29.preheader
	mov	t0, -1
	mov	t4, 0
	mov	t3, 1
	mov	t1, 1
	mov	t2, 1
.LBB142_11:                             // %.preheader29
                                        // =>This Inner Loop Header: Depth=1
	mov	t5, r2
	add	t5, t3
	mov	t5, [t5]
	mov	t6, r2
	add	t6, t0
	add	t6, t2
	mov	t6, [t6]
	rem	t5, 256
	rem	t6, 256
	mov	t7, t5
add	t7, -2147483648
	mov	rax, t6
add	rax, -2147483648
	jge	rax, t7, .LBB142_13
	jmp	.LBB142_12
.LBB142_12:                             //   in Loop: Header=BB142_11 Depth=1
	mov	t1, t3
	sub	t1, t0
	mov	t2, 1
	jmp	.LBB142_18
.LBB142_13:                             //   in Loop: Header=BB142_11 Depth=1
	rem	t6, 256
	rem	t5, 256
	jne	t5, t6, .LBB142_17
	jmp	.LBB142_14
.LBB142_14:                             //   in Loop: Header=BB142_11 Depth=1
	je	t2, t1, .LBB142_16
	jmp	.LBB142_15
.LBB142_15:                             //   in Loop: Header=BB142_11 Depth=1
add	t2, 1
	mov	t3, t4
	jmp	.LBB142_18
.LBB142_16:                             //   in Loop: Header=BB142_11 Depth=1
	add	t4, t1
	mov	t2, 1
	mov	t3, t4
	jmp	.LBB142_18
.LBB142_17:                             //   in Loop: Header=BB142_11 Depth=1
	mov	t3, t4
add	t3, 1
	mov	t2, 1
	mov	t0, t4
	mov	t1, 1
.LBB142_18:                             //   in Loop: Header=BB142_11 Depth=1
	mov	t4, t3
	mov	t3, t2
	add	t3, t4
	mov	t5, t3
add	t5, -2147483648
	jl	t5, r7, .LBB142_11
	jmp	.LBB142_19
.LBB142_19:
	mov	r7, r5
add	r7, 1
	mov	t2, t0
add	r5, -2147483647
add	t0, -2147483647
add	t2, 1
	jl	t0, r5, .LBB142_21
	jmp	.LBB142_20
.LBB142_20:
	mov	r4, t1
.LBB142_21:
	mov	t0, t2
	sub	t0, r7
	mov	r5, r7
add	r5, -2147483648
add	t2, -2147483648
	inline execute store success score r5 vm_regs if score t2 vm_regs > r5 vm_regs
	mul	r5, t0
	add	r5, r7
.LBB142_22:
	mov	r7, 1024
	jmp	.LBB142_25
.LBB142_23:
	jz	r3, .LBB142_27
	jmp	.LBB142_24
.LBB142_24:                             // %.preheader27.preheader
	mov	r6, r3
add	r6, -1
	mov	r7, -1
	mov	t0, r2
	jmp	.LBB142_26
.LBB142_25:                             // =>This Inner Loop Header: Depth=1
	mov	t0, rsp
	add	t0, r6
add	r6, 4
	mov	[t0], r3
	je	r6, r7, .LBB142_23
	jmp	.LBB142_25
.LBB142_26:                             // %.preheader27
                                        // =>This Inner Loop Header: Depth=1
	mov	t1, [t0]
	rem	t1, 256
	mul	t1, 4
	mov	t2, rsp
	add	t2, t1
	mov	[t2], r6
add	r6, -1
add	t0, 1
	jne	r6, r7, .LBB142_26
	jmp	.LBB142_27
.LBB142_27:                             // %.loopexit28
	mov	t0, r2
	mov	r6, r5
add	r6, -2147483648
	mov	t1, -2147483644
	add	t0, r4
	mov	t2, r5
	mov	r7, r2
	jl	r6, t1, .LBB142_33
	jmp	.LBB142_28
.LBB142_28:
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
	jnz	t2, .LBB142_35
	jmp	.LBB142_29
.LBB142_29:                             // %.preheader.i.preheader
	mov	t3, -2147483645
	mov	r7, r2
	mov	t1, r5
.LBB142_30:                             // %.preheader.i
                                        // =>This Inner Loop Header: Depth=1
	mov	t0, r7
	add	t0, r4
	mov	t2, [r7]
	mov	t4, [t0]
	jne	t2, t4, .LBB142_34
	jmp	.LBB142_31
.LBB142_31:                             //   in Loop: Header=BB142_30 Depth=1
	mov	t2, t1
add	t2, -4
	mov	t0, t1
add	t0, 2147483644
add	r7, 4
	mov	t1, t2
	jg	t0, t3, .LBB142_30
	jmp	.LBB142_32
.LBB142_32:                             // %.loopexit8.i.loopexit
	mov	t0, r7
	add	t0, r4
.LBB142_33:                             // %.loopexit8.i
	mov	t1, t2
	jz	t2, .LBB142_38
	jmp	.LBB142_35
.LBB142_34:                             // %.loopexit7.i.preheader.loopexit
.LBB142_35:                             // %.loopexit7.i.preheader
.LBB142_36:                             // %.loopexit7.i
                                        // =>This Inner Loop Header: Depth=1
	mov	t2, [r7]
	mov	t3, [t0]
	rem	t2, 256
	rem	t3, 256
	jne	t2, t3, .LBB142_53
	jmp	.LBB142_37
.LBB142_37:                             //   in Loop: Header=BB142_36 Depth=1
add	t1, -1
add	r7, 1
add	t0, 1
	jnz	t1, .LBB142_36
	jmp	.LBB142_38
.LBB142_38:                             // %memcmp.exit.thread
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
.LBB142_39:                             // =>This Loop Header: Depth=1
                                        //     Child Loop BB142_47 Depth 2
                                        //     Child Loop BB142_49 Depth 2
	mov	rax, r0
	add	rax, t5
	mov	t7, rax
	add	t7, r3
add	t7, -1
	mov	t7, [t7]
	rem	t7, 256
	mul	t7, 4
	mov	x0, rsp
	add	x0, t7
	mov	x0, [x0]
	jz	x0, .LBB142_44
	jmp	.LBB142_40
.LBB142_40:                             //   in Loop: Header=BB142_39 Depth=1
	mov	x4, 0
	jz	t6, .LBB142_43
	jmp	.LBB142_41
.LBB142_41:                             //   in Loop: Header=BB142_39 Depth=1
	mov	t6, r4
add	t6, -2147483648
	mov	t7, x0
add	t7, -2147483648
	jge	t7, t6, .LBB142_43
	jmp	.LBB142_42
.LBB142_42:                             //   in Loop: Header=BB142_39 Depth=1
	mov	x0, r7
.LBB142_43:                             //   in Loop: Header=BB142_39 Depth=1
	add	t5, x0
	mov	t7, t5
add	t7, -2147483648
	mov	rax, 0
	mov	t6, x4
	jg	t7, r1, .LBB142_65
	jmp	.LBB142_39
.LBB142_44:                             //   in Loop: Header=BB142_39 Depth=1
	mov	x0, r5
	sub	x0, t6
	mov	t7, t6
add	t7, -2147483648
	inline execute store success score x1 vm_regs if score r6 vm_regs > t7 vm_regs
	mul	x1, x0
	add	x1, t6
	mov	x0, x1
add	x0, -2147483648
	jge	x0, t4, .LBB142_46
	jmp	.LBB142_45
.LBB142_45:                             // %.preheader.preheader
                                        //   in Loop: Header=BB142_39 Depth=1
	mov	x0, t1
	add	x0, x1
	mov	x2, t0
	sub	x2, x1
	mov	x3, r2
	add	x3, x1
	add	x1, t5
	add	x1, r0
	jmp	.LBB142_47
.LBB142_46:                             // %.loopexit
                                        //   in Loop: Header=BB142_39 Depth=1
	mov	x0, t6
	sub	x0, r5
	inline execute store success score x1 vm_regs if score t7 vm_regs < r6 vm_regs
	mul	x1, x0
	add	x1, r5
	mov	x0, t2
	add	x0, t5
	mov	x2, r5
	jmp	.LBB142_49
.LBB142_47:                             // %.preheader
                                        //   Parent Loop BB142_39 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	x5, [x3]
	mov	x6, [x1]
	rem	x5, 256
	rem	x6, 256
	mov	x4, 0
	jne	x5, x6, .LBB142_43
	jmp	.LBB142_48
.LBB142_48:                             //   in Loop: Header=BB142_47 Depth=2
add	x0, 1
add	x2, -1
add	x3, 1
add	x1, 1
	jz	x2, .LBB142_46
	jmp	.LBB142_47
.LBB142_49:                             //   Parent Loop BB142_39 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	x3, x2
add	x3, -2147483648
	jge	t7, x3, .LBB142_52
	jmp	.LBB142_50
.LBB142_50:                             //   in Loop: Header=BB142_49 Depth=2
	mov	x3, x2
	mov	x4, t3
	add	x4, x2
	mov	x4, [x4]
	add	x2, x0
	mov	x5, [x2]
add	x3, -1
	rem	x4, 256
	rem	x5, 256
	mov	x2, x3
	je	x4, x5, .LBB142_49
	jmp	.LBB142_51
.LBB142_51:                             // %._crit_edge
                                        //   in Loop: Header=BB142_39 Depth=1
add	x3, 1
	mov	x1, x3
.LBB142_52:                             //   in Loop: Header=BB142_39 Depth=1
add	t6, -2147483647
add	x1, -2147483648
	mov	x0, r4
	mov	x4, r7
	jl	x1, t6, .LBB142_65
	jmp	.LBB142_43
.LBB142_53:                             // %memcmp.exit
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
.LBB142_54:                             // =>This Loop Header: Depth=1
                                        //     Child Loop BB142_59 Depth 2
                                        //     Child Loop BB142_62 Depth 2
	mov	rax, r0
	add	rax, t4
	mov	t5, rax
	add	t5, r3
add	t5, -1
	mov	t5, [t5]
	rem	t5, 256
	mul	t5, 4
	mov	t6, rsp
	add	t6, t5
	mov	t5, [t6]
	jnz	t5, .LBB142_57
	jmp	.LBB142_55
.LBB142_55:                             //   in Loop: Header=BB142_54 Depth=1
	jle	r7, r6, .LBB142_61
	jmp	.LBB142_56
.LBB142_56:                             // %.preheader24.preheader
                                        //   in Loop: Header=BB142_54 Depth=1
	mov	t6, t2
	add	t6, t4
	mov	t5, 0
	jmp	.LBB142_59
.LBB142_57:                             //   in Loop: Header=BB142_54 Depth=1
	add	t4, t5
.LBB142_58:                             //   in Loop: Header=BB142_54 Depth=1
	mov	t5, t4
add	t5, -2147483648
	mov	rax, 0
	jg	t5, r1, .LBB142_65
	jmp	.LBB142_54
.LBB142_59:                             // %.preheader24
                                        //   Parent Loop BB142_54 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	t7, t1
	add	t7, t5
	mov	t7, [t7]
	mov	x0, t6
	add	x0, t5
	mov	x0, [x0]
	rem	t7, 256
	rem	x0, 256
	jne	t7, x0, .LBB142_64
	jmp	.LBB142_60
.LBB142_60:                             //   in Loop: Header=BB142_59 Depth=2
add	t5, 1
	jne	t0, t5, .LBB142_59
	jmp	.LBB142_61
.LBB142_61:                             // %.loopexit25.preheader
                                        //   in Loop: Header=BB142_54 Depth=1
	mov	t6, t3
	add	t6, t4
	mov	t7, r5
.LBB142_62:                             // %.loopexit25
                                        //   Parent Loop BB142_54 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	jz	t7, .LBB142_65
	jmp	.LBB142_63
.LBB142_63:                             //   in Loop: Header=BB142_62 Depth=2
	mov	t5, t7
	mov	x0, r2
	add	x0, t7
	mov	x0, [x0]
	add	t7, t6
	mov	x1, [t7]
add	t5, -1
	rem	x0, 256
	rem	x1, 256
	mov	t7, t5
	mov	t5, r4
	je	x0, x1, .LBB142_62
	jmp	.LBB142_64
.LBB142_64:                             // %.loopexit23
                                        //   in Loop: Header=BB142_54 Depth=1
	add	t4, t5
add	t4, 1
	jmp	.LBB142_58
.LBB142_65:                             // %.loopexit21
	mov	x6, [rsp+1024]
	mov	x5, [rsp+1028]
	mov	x4, [rsp+1032]
	mov	x3, [rsp+1036]
	mov	x2, [rsp+1040]
	mov	x1, [rsp+1044]
	mov	x0, [rsp+1048]
add	rsp, 1052
	ret
// -- End function
// -- Begin function memmem
memmem:                                 // @memmem
// %bb.0:
sub	rsp, 304
	mov	[rsp+300], x0
	mov	[rsp+296], x1
	mov	[rsp+292], x2
	mov	[rsp+288], x3
	mov	[rsp+284], x4
	mov	[rsp+280], x5
	mov	[rsp+276], x6
	mov	[rsp+272], x7
	mov	[rsp+268], x8
	mov	[rsp+264], x9
	mov	[rsp+260], x10
	mov	[rsp+256], x11
	mov	rax, r0
	jz	r3, .LBB143_78
	jmp	.LBB143_1
.LBB143_1:
	mov	r4, 1
	jne	r3, r4, .LBB143_15
	jmp	.LBB143_2
.LBB143_2:
	mov	r3, [r2]
	rem	r3, 256
	mov	r4, r0
	rem	r4, 4
	mov	r2, r3
	rem	r2, 256
	jz	r4, .LBB143_7
	jmp	.LBB143_3
.LBB143_3:                              // %.preheader25.preheader
	mov	r4, r0
add	r4, 1
.LBB143_4:                              // %.preheader25
                                        // =>This Inner Loop Header: Depth=1
	mov	rax, 0
	jz	r1, .LBB143_78
	jmp	.LBB143_5
.LBB143_5:                              //   in Loop: Header=BB143_4 Depth=1
	mov	r5, [r0]
	rem	r5, 256
	mov	rax, r0
	je	r5, r2, .LBB143_78
	jmp	.LBB143_6
.LBB143_6:                              //   in Loop: Header=BB143_4 Depth=1
add	r0, 1
	mov	r5, r4
	rem	r5, 4
add	r4, 1
add	r1, -1
	jnz	r5, .LBB143_4
	jmp	.LBB143_7
.LBB143_7:                              // %.loopexit9.i
	mov	r4, r1
add	r4, -2147483648
	mov	r5, -2147483644
	jl	r4, r5, .LBB143_11
	jmp	.LBB143_8
.LBB143_8:
	mul	r3, 16843009
	mov	r5, -2139062144
	mov	r6, -2147483645
	mov	r4, r1
.LBB143_9:                              // =>This Inner Loop Header: Depth=1
	mov	r1, [r0]
	mov	t4, r1
	mov	t5, r3
	call	__mcasm_and_255
	mov	r7, rax
	add	r1, r3
	add	r7, r7
	sub	r1, r7
	mov	r7, 16843008
	sub	r7, r1
	mov	t4, r7
	mov	t5, r1
	call	__mcasm_and_255
	mov	r1, rax
	mov	r7, 16843008
	sub	r7, r1
	mov	r1, r7
	div	r1, 32768
	rem	r1, 2
	mul	r1, 32768
	mov	t0, r7
	div	t0, 128
	rem	t0, 2
	mul	t0, 128
	add	t0, r1
	mov	r1, r7
	div	r1, 8388608
	rem	r1, 2
	mul	r1, 8388608
	add	r1, t0
	div	r7, 1073741824
	div	r7, 2
	mul	r7, -2147483648
	add	r7, r1
	jne	r7, r5, .LBB143_12
	jmp	.LBB143_10
.LBB143_10:                             //   in Loop: Header=BB143_9 Depth=1
	mov	r1, r4
add	r1, -4
	mov	r7, r4
add	r7, 2147483644
add	r0, 4
	mov	r4, r1
	jg	r7, r6, .LBB143_9
	jmp	.LBB143_11
.LBB143_11:                             // %.loopexit6.i
	mov	rax, 0
	mov	r4, r1
	jz	r1, .LBB143_78
	jmp	.LBB143_12
.LBB143_12:                             // %.loopexit5.i.preheader
.LBB143_13:                             // %.loopexit5.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r1, [r0]
	rem	r1, 256
	mov	rax, r0
	je	r1, r2, .LBB143_78
	jmp	.LBB143_14
.LBB143_14:                             //   in Loop: Header=BB143_13 Depth=1
add	r4, -1
add	r0, 1
	mov	rax, 0
	jz	r4, .LBB143_78
	jmp	.LBB143_13
.LBB143_15:
	mov	r4, r3
add	r4, -2147483648
	mov	r5, r1
add	r5, -2147483648
	mov	rax, 0
	jl	r5, r4, .LBB143_78
	jmp	.LBB143_16
.LBB143_16:
	mov	r5, r1
	sub	r5, r3
	mov	x1, r0
	mov	r6, 2
	add	x1, r5
	jne	r3, r6, .LBB143_24
	jmp	.LBB143_17
.LBB143_17:
	mov	r3, [r2]
add	r2, 1
	mov	r1, [r2]
	rem	r3, 256
	mul	r3, 65536
	rem	r1, 256
	mov	r4, [r0]
	mov	r2, r0
add	r2, 1
	mov	r2, [r2]
	add	r1, r3
	rem	r4, 256
	mul	r4, 65536
	rem	r2, 256
	mov	r3, 1
	add	r2, r4
	jl	r5, r3, .LBB143_23
	jmp	.LBB143_18
.LBB143_18:
	je	r2, r1, .LBB143_23
	jmp	.LBB143_19
.LBB143_19:                             // %.preheader.preheader
add	r0, 2
add	x1, -2147483648
.LBB143_20:                             // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r3, r0
	mov	r4, r2
	mov	r2, [r3]
	mul	r4, 65536
	rem	r2, 256
	add	r2, r4
add	r3, -2147483648
add	r0, 1
	jg	r3, x1, .LBB143_22
	jmp	.LBB143_21
.LBB143_21:                             // %.preheader
                                        //   in Loop: Header=BB143_20 Depth=1
	jne	r2, r1, .LBB143_20
	jmp	.LBB143_22
.LBB143_22:                             // %.loopexit.loopexit
add	r0, -2
.LBB143_23:                             // %.loopexit
	inline execute store success score rax vm_regs if score r2 vm_regs = r1 vm_regs
	mul	rax, r0
	jmp	.LBB143_78
.LBB143_24:
	mov	r6, -2147483391
	jl	r4, r6, .LBB143_26
	jmp	.LBB143_25
.LBB143_25:
	call	two_way_long_needle
	jmp	.LBB143_78
.LBB143_26:
	mov	r1, rsp
	mov	r7, r1
	rem	r7, 4
	mov	r6, 256
	jz	r7, .LBB143_31
	jmp	.LBB143_27
.LBB143_27:                             // %.preheader22.preheader
	mov	r6, rsp
	mov	r1, -1
	sub	r1, r6
	rem	r1, 4
add	r1, 1
	mov	r7, 0
.LBB143_28:                             // =>This Inner Loop Header: Depth=1
	mov	r6, rsp
	add	r6, r7
	mov	t0, [r6]
	div	t0, 256
	mul	t0, 256
add	r7, 1
	mov	[r6], t0
	jne	r1, r7, .LBB143_28
	jmp	.LBB143_29
.LBB143_29:                             // %.loopexit7.i
	mov	r1, rsp
	add	r1, r7
	mov	r6, 256
	mov	t0, -2147483391
	sub	t0, r7
	mov	t1, -2147483643
	sub	r6, r7
	jl	t0, t1, .LBB143_36
	jmp	.LBB143_30
.LBB143_30:                             // %.loopexit7.i.thread
	mov	r7, r6
add	r7, -2147483648
	mov	t0, -2147483632
	jl	r7, t0, .LBB143_32
	jmp	.LBB143_31
.LBB143_31:                             // %.preheader.i.preheader
	mov	r7, -2147483633
	jmp	.LBB143_34
.LBB143_32:                             // %.preheader239
	mov	r7, -2147483645
	mov	t0, r6
	jmp	.LBB143_35
.LBB143_33:
	mov	r7, r6
add	r7, 16
	mov	t0, 19
	jg	r7, t0, .LBB143_32
	jmp	.LBB143_36
.LBB143_34:                             // %.preheader.i
                                        // =>This Inner Loop Header: Depth=1
	mov	t0, r6
	mov	t1, r1
add	t1, 4
	mov	[r1], 0
	mov	t2, r1
add	t2, 8
	mov	[t1], 0
	mov	t1, r1
add	t1, 12
	mov	[t2], 0
add	r1, 16
	mov	[t1], 0
add	t0, 2147483632
add	r6, -16
	jg	t0, r7, .LBB143_34
	jmp	.LBB143_33
.LBB143_35:                             // =>This Inner Loop Header: Depth=1
	mov	[r1], 0
add	r6, -4
	mov	t1, t0
add	t1, 2147483644
add	r1, 4
	mov	t0, r6
	jg	t1, r7, .LBB143_35
	jmp	.LBB143_36
.LBB143_36:                             // %.loopexit5.i6
	jz	r6, .LBB143_39
	jmp	.LBB143_37
.LBB143_37:                             // %.preheader21.preheader
	mov	r7, r1
.LBB143_38:                             // %.preheader21
                                        // =>This Inner Loop Header: Depth=1
	mov	t0, [r1]
add	r6, -1
add	r7, 1
	div	t0, 256
	mul	t0, 256
	mov	[r1], t0
	mov	r1, r7
	jnz	r6, .LBB143_38
	jmp	.LBB143_39
.LBB143_39:                             // %memset.exit.preheader
	mov	x0, r3
add	x0, -1
	mov	r1, r3
add	r1, -2
	mov	r6, 0
.LBB143_40:                             // %memset.exit
                                        // =>This Inner Loop Header: Depth=1
	mov	r7, r2
	add	r7, r6
	mov	t0, r7
add	t0, 1
	mov	t0, [t0]
	mov	r7, [r7]
	rem	t0, 256
	rem	r7, 256
	mul	r7, 8
	sub	t0, r7
	rem	t0, 256
	mov	r7, rsp
	add	r7, t0
	mov	t0, [r7]
add	r6, 1
	div	t0, 256
	mul	t0, 256
	add	t0, r6
	mov	[r7], t0
	jne	r1, r6, .LBB143_40
	jmp	.LBB143_41
.LBB143_41:
	mov	r1, r2
	add	r1, x0
	mov	r6, [r1]
add	r1, -1
	mov	r1, [r1]
	rem	r6, 256
	rem	r1, 256
	mul	r1, 8
	sub	r6, r1
	rem	r6, 256
	mov	r1, rsp
	add	r1, r6
	mov	r6, [r1]
	mov	r7, r6
	rem	r7, 256
	mov	x2, x0
	sub	x2, r7
	div	r6, 256
	mul	r6, 256
	add	r6, x0
	mov	r7, 17
	mov	[r1], r6
	jl	r3, r7, .LBB143_43
	jmp	.LBB143_42
.LBB143_42:                             // %.preheader19.preheader
	mov	x3, 0
add	x1, -2147483648
	mov	x4, x0
add	x4, -2147483648
	mov	x5, -2147483645
	jmp	.LBB143_59
.LBB143_43:                             // %.preheader14
	mov	rax, 0
	jl	r5, rax, .LBB143_77
	jmp	.LBB143_44
.LBB143_44:                             // %.preheader13.lr.ph
add	x1, -2147483648
	mov	r1, x0
add	r1, -2147483648
	mov	r3, -2147483643
	mov	r5, -2147483645
.LBB143_45:                             // %.preheader13
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB143_52 Depth 2
                                        //     Child Loop BB143_56 Depth 2
	mov	rax, r0
	add	rax, x0
	mov	r0, [rax]
	mov	r6, rax
add	r6, -1
	mov	r6, [r6]
	rem	r0, 256
	rem	r6, 256
	mul	r6, 8
	sub	r0, r6
	rem	r0, 256
	mov	r6, rsp
	add	r6, r0
	mov	r6, [r6]
	rem	r6, 256
	mov	r0, rax
add	r0, -2147483648
	rem	r6, 256
	jg	r0, x1, .LBB143_47
	jmp	.LBB143_46
.LBB143_46:                             // %.preheader13
                                        //   in Loop: Header=BB143_45 Depth=1
	mov	r0, rax
	jz	r6, .LBB143_45
	jmp	.LBB143_47
.LBB143_47:                             //   in Loop: Header=BB143_45 Depth=1
	sub	rax, r6
add	r6, -2147483648
	jle	r1, r6, .LBB143_49
	jmp	.LBB143_48
.LBB143_48:                             //   in Loop: Header=BB143_45 Depth=1
	mov	r6, rax
add	r6, -2147483648
	mov	r0, rax
	mov	rax, 0
	jg	r6, x1, .LBB143_77
	jmp	.LBB143_45
.LBB143_49:                             //   in Loop: Header=BB143_45 Depth=1
	mov	t0, x0
	mov	r6, rax
	mov	r0, r2
	jl	r4, r3, .LBB143_54
	jmp	.LBB143_50
.LBB143_50:                             //   in Loop: Header=BB143_45 Depth=1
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
	jnz	t0, .LBB143_55
	jmp	.LBB143_51
.LBB143_51:                             // %.preheader.i8.preheader
                                        //   in Loop: Header=BB143_45 Depth=1
	mov	r0, r2
	mov	r6, rax
	mov	r7, x0
.LBB143_52:                             // %.preheader.i8
                                        //   Parent Loop BB143_45 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	t0, [r6]
	mov	t1, [r0]
	jne	t0, t1, .LBB143_55
	jmp	.LBB143_53
.LBB143_53:                             //   in Loop: Header=BB143_52 Depth=2
add	r6, 4
	mov	t0, r7
add	t0, -4
	mov	t1, r7
add	t1, 2147483644
add	r0, 4
	mov	r7, t0
	jg	t1, r5, .LBB143_52
	jmp	.LBB143_54
.LBB143_54:                             // %.loopexit8.i
                                        //   in Loop: Header=BB143_45 Depth=1
	mov	r7, t0
	jz	t0, .LBB143_77
	jmp	.LBB143_55
.LBB143_55:                             // %.loopexit7.i7.preheader
                                        //   in Loop: Header=BB143_45 Depth=1
.LBB143_56:                             // %.loopexit7.i7
                                        //   Parent Loop BB143_45 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	t0, [r6]
	mov	t1, [r0]
	rem	t0, 256
	rem	t1, 256
	jne	t0, t1, .LBB143_58
	jmp	.LBB143_57
.LBB143_57:                             //   in Loop: Header=BB143_56 Depth=2
add	r7, -1
add	r6, 1
add	r0, 1
	jz	r7, .LBB143_77
	jmp	.LBB143_56
.LBB143_58:                             // %memcmp.exit
                                        //   in Loop: Header=BB143_45 Depth=1
	add	rax, x2
	jmp	.LBB143_48
.LBB143_59:                             // %.preheader19
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB143_60 Depth 2
                                        //       Child Loop BB143_62 Depth 3
	mov	r4, r0
.LBB143_60:                             //   Parent Loop BB143_59 Depth=1
                                        // =>  This Loop Header: Depth=2
                                        //       Child Loop BB143_62 Depth 3
	mov	r0, r4
	mov	r1, r0
add	r1, -2147483648
	mov	rax, 0
	jg	r1, x1, .LBB143_77
	jmp	.LBB143_61
.LBB143_61:                             // %.preheader16.preheader
                                        //   in Loop: Header=BB143_60 Depth=2
	mov	r1, r0
	add	r1, r3
	mov	x6, 0
.LBB143_62:                             // %.preheader16
                                        //   Parent Loop BB143_59 Depth=1
                                        //     Parent Loop BB143_60 Depth=2
                                        // =>    This Inner Loop Header: Depth=3
	mov	r4, r1
	add	r4, x6
	mov	r5, r4
add	r5, -1
	mov	r5, [r5]
	mov	r6, r4
add	r6, -2
	mov	r6, [r6]
	rem	r5, 256
	rem	r6, 256
	mul	r6, 8
	sub	r5, r6
	rem	r5, 256
	mov	r6, rsp
	add	r6, r5
	mov	x7, [r6]
	rem	x7, 256
	add	x6, x0
add	r4, 2147483647
	rem	x7, 256
	jg	r4, x1, .LBB143_64
	jmp	.LBB143_63
.LBB143_63:                             // %.preheader16
                                        //   in Loop: Header=BB143_62 Depth=3
	jz	x7, .LBB143_62
	jmp	.LBB143_64
.LBB143_64:                             //   in Loop: Header=BB143_60 Depth=2
	mov	r1, r0
	sub	r1, x7
	mov	r4, r1
	mov	r5, x7
add	r5, -2147483648
	add	r4, x6
	jg	x4, r5, .LBB143_60
	jmp	.LBB143_65
.LBB143_65:                             //   in Loop: Header=BB143_59 Depth=1
	mov	r4, x3
	add	r4, r0
	sub	r4, x7
	mov	r5, r2
	add	r5, x3
	add	r4, x6
	mov	t4, r4
	mov	t5, r5
	call	__mcasm_and_255
	mov	r6, rax
	mov	r7, r4
	add	r7, r5
	sub	r7, r6
	rem	r7, 4
	jnz	r7, .LBB143_67
	jmp	.LBB143_66
.LBB143_66:                             // %.preheader.i10.preheader
                                        //   in Loop: Header=BB143_59 Depth=1
	mov	r6, [r4]
	mov	r7, [r5]
	je	r6, r7, .LBB143_71
	jmp	.LBB143_67
.LBB143_67:                             // %.loopexit7.i9
                                        //   in Loop: Header=BB143_59 Depth=1
	mov	r6, [r4]
	mov	r7, [r5]
	rem	r6, 256
	rem	r7, 256
	jne	r6, r7, .LBB143_75
	jmp	.LBB143_68
.LBB143_68:                             // %.loopexit7.i9.1
                                        //   in Loop: Header=BB143_59 Depth=1
	mov	r6, r4
add	r6, 1
	mov	r7, r5
add	r7, 1
	mov	r6, [r6]
	mov	r7, [r7]
	rem	r6, 256
	rem	r7, 256
	jne	r6, r7, .LBB143_75
	jmp	.LBB143_69
.LBB143_69:                             // %.loopexit7.i9.2
                                        //   in Loop: Header=BB143_59 Depth=1
	mov	r6, r4
add	r6, 2
	mov	r7, r5
add	r7, 2
	mov	r6, [r6]
	mov	r7, [r7]
	rem	r6, 256
	rem	r7, 256
	jne	r6, r7, .LBB143_75
	jmp	.LBB143_70
.LBB143_70:                             // %.loopexit7.i9.3
                                        //   in Loop: Header=BB143_59 Depth=1
add	r4, 3
add	r5, 3
	mov	r4, [r4]
	mov	r5, [r5]
	rem	r4, 256
	rem	r5, 256
	jne	r4, r5, .LBB143_75
	jmp	.LBB143_71
.LBB143_71:                             // %memcmp.exit12.thread
                                        //   in Loop: Header=BB143_59 Depth=1
	mov	x8, r3
	mov	x9, r0
	mov	r0, r1
	add	r0, x6
	mov	x11, r0
	mov	x10, r2
	mov	r1, r2
	mov	r2, x0
	call	memcmp
	jz	rax, .LBB143_76
	jmp	.LBB143_72
.LBB143_72:                             //   in Loop: Header=BB143_59 Depth=1
	mov	r0, x3
add	r0, -2147483648
	jg	r0, x5, .LBB143_74
	jmp	.LBB143_73
.LBB143_73:                             //   in Loop: Header=BB143_59 Depth=1
	mov	x3, x0
.LBB143_74:                             //   in Loop: Header=BB143_59 Depth=1
add	x3, -4
	mov	r0, x9
	mov	r2, x10
	mov	r3, x8
.LBB143_75:                             // %memcmp.exit12
                                        //   in Loop: Header=BB143_59 Depth=1
	add	r0, x2
	sub	r0, x7
	add	r0, x6
	jmp	.LBB143_59
.LBB143_76:                             // %memcmp.exit.thread.loopexit4
	mov	rax, x11
.LBB143_77:                             // %memcmp.exit.thread
.LBB143_78:                             // %memchr.exit
	mov	x11, [rsp+256]
	mov	x10, [rsp+260]
	mov	x9, [rsp+264]
	mov	x8, [rsp+268]
	mov	x7, [rsp+272]
	mov	x6, [rsp+276]
	mov	x5, [rsp+280]
	mov	x4, [rsp+284]
	mov	x3, [rsp+288]
	mov	x2, [rsp+292]
	mov	x1, [rsp+296]
	mov	x0, [rsp+300]
add	rsp, 304
	ret
// -- End function
// -- Begin function memmove
memmove:                                // @memmove
// %bb.0:
	mov	r4, r0
add	r4, -2147483648
	mov	r3, r1
add	r3, -2147483648
	jge	r3, r4, .LBB144_10
	jmp	.LBB144_1
.LBB144_1:
	mov	r3, r1
	add	r3, r2
	mov	r5, r3
add	r5, -2147483648
	jge	r4, r5, .LBB144_10
	jmp	.LBB144_2
.LBB144_2:
	mov	r4, r0
	mov	r5, r2
add	r5, -2147483648
	mov	r6, -2147483644
	add	r4, r2
	jl	r5, r6, .LBB144_7
	jmp	.LBB144_3
.LBB144_3:
	mov	t4, r3
	mov	t5, r4
	call	__mcasm_and_255
	mov	r5, rax
	mov	r6, r3
	add	r6, r4
	sub	r6, r5
	rem	r6, 4
	jnz	r6, .LBB144_8
	jmp	.LBB144_4
.LBB144_4:                              // %.preheader.preheader
	mov	r3, -2147483645
.LBB144_5:                              // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r4, r2
	mov	r5, r1
	add	r5, r4
add	r5, -4
	mov	r5, [r5]
	mov	r6, r0
	add	r6, r4
add	r6, -4
	mov	[r6], r5
add	r4, 2147483644
add	r2, -4
	jg	r4, r3, .LBB144_5
	jmp	.LBB144_6
.LBB144_6:                              // %.loopexit9.loopexit
	add	r1, r2
	mov	r4, r0
	add	r4, r2
	mov	r3, r1
.LBB144_7:                              // %.loopexit9
	jz	r2, .LBB144_21
	jmp	.LBB144_8
.LBB144_8:                              // %.preheader56
add	r3, -1
add	r4, -1
.LBB144_9:                              // =>This Inner Loop Header: Depth=1
	mov	r1, [r3]
	mov	r5, [r4]
add	r2, -1
	rem	r1, 256
	div	r5, 256
	mul	r5, 256
	add	r5, r1
	mov	[r4], r5
add	r3, -1
add	r4, -1
	jz	r2, .LBB144_21
	jmp	.LBB144_9
.LBB144_10:
	mov	r4, r2
add	r4, -2147483648
	mov	r5, -2147483644
	mov	r3, r0
	jl	r4, r5, .LBB144_18
	jmp	.LBB144_11
.LBB144_11:
	mov	t4, r1
	mov	t5, r0
	call	__mcasm_and_255
	mov	r3, rax
	mov	r5, r1
	add	r5, r0
	sub	r5, r3
	rem	r5, 4
	mov	r3, r0
	jnz	r5, .LBB144_19
	jmp	.LBB144_12
.LBB144_12:
	mov	r5, -2147483632
	mov	r3, r0
	jl	r4, r5, .LBB144_15
	jmp	.LBB144_13
.LBB144_13:                             // %.preheader12.preheader
	mov	r4, -2147483633
	mov	r3, r0
	jmp	.LBB144_16
.LBB144_14:
	mov	r4, 4
	jl	r2, r4, .LBB144_18
	jmp	.LBB144_15
.LBB144_15:                             // %.preheader66
	mov	r4, -2147483645
	mov	r5, r2
	jmp	.LBB144_17
.LBB144_16:                             // %.preheader12
                                        // =>This Inner Loop Header: Depth=1
	mov	r5, [r1]
	mov	r6, r1
add	r6, 4
	mov	[r3], r5
	mov	r5, [r6]
	mov	r6, r3
add	r6, 4
	mov	r7, r1
add	r7, 8
	mov	[r6], r5
	mov	r5, [r7]
	mov	r6, r2
	mov	r7, r3
add	r7, 8
	mov	t0, r1
add	t0, 12
	mov	t1, r3
	mov	[r7], r5
	mov	r5, [t0]
add	t1, 12
add	r1, 16
add	r3, 16
	mov	[t1], r5
add	r6, 2147483632
add	r2, -16
	jg	r6, r4, .LBB144_16
	jmp	.LBB144_14
.LBB144_17:                             // =>This Inner Loop Header: Depth=1
	mov	r6, [r1]
add	r1, 4
	mov	[r3], r6
add	r2, -4
	mov	r6, r5
add	r6, 2147483644
add	r3, 4
	mov	r5, r2
	jg	r6, r4, .LBB144_17
	jmp	.LBB144_18
.LBB144_18:                             // %.loopexit11
	jz	r2, .LBB144_21
	jmp	.LBB144_19
.LBB144_19:                             // %.preheader61
	mov	r4, r3
.LBB144_20:                             // =>This Inner Loop Header: Depth=1
	mov	r5, [r1]
add	r2, -1
	mov	r6, [r3]
add	r1, 1
	rem	r5, 256
add	r4, 1
	div	r6, 256
	mul	r6, 256
	add	r6, r5
	mov	[r3], r6
	mov	r3, r4
	jnz	r2, .LBB144_20
	jmp	.LBB144_21
.LBB144_21:                             // %.loopexit
	mov	rax, r0
	ret
// -- End function
// -- Begin function mempcpy
mempcpy:                                // @mempcpy
// %bb.0:
	mov	r3, r2
add	r3, -2147483648
	mov	r4, -2147483644
	jl	r3, r4, .LBB145_8
	jmp	.LBB145_1
.LBB145_1:
	mov	t4, r1
	mov	t5, r0
	call	__mcasm_and_255
	mov	r4, rax
	mov	r5, r1
	add	r5, r0
	sub	r5, r4
	rem	r5, 4
	jnz	r5, .LBB145_9
	jmp	.LBB145_2
.LBB145_2:
	mov	r4, -2147483632
	jl	r3, r4, .LBB145_5
	jmp	.LBB145_3
.LBB145_3:                              // %.preheader.preheader
	mov	r3, -2147483633
	jmp	.LBB145_6
.LBB145_4:
	mov	r3, 4
	jl	r2, r3, .LBB145_8
	jmp	.LBB145_5
.LBB145_5:                              // %.preheader35
	mov	r3, -2147483645
	mov	r4, r2
	jmp	.LBB145_7
.LBB145_6:                              // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r4, [r1]
	mov	r5, r1
add	r5, 4
	mov	[r0], r4
	mov	r4, [r5]
	mov	r5, r0
add	r5, 4
	mov	r6, r1
add	r6, 8
	mov	[r5], r4
	mov	r4, [r6]
	mov	r5, r2
	mov	r6, r0
add	r6, 8
	mov	r7, r1
add	r7, 12
	mov	t0, r0
	mov	[r6], r4
	mov	r4, [r7]
add	t0, 12
add	r1, 16
add	r0, 16
	mov	[t0], r4
add	r5, 2147483632
add	r2, -16
	jg	r5, r3, .LBB145_6
	jmp	.LBB145_4
.LBB145_7:                              // =>This Inner Loop Header: Depth=1
	mov	r5, [r1]
add	r1, 4
	mov	[r0], r5
add	r2, -4
	mov	r5, r4
add	r5, 2147483644
add	r0, 4
	mov	r4, r2
	jg	r5, r3, .LBB145_7
	jmp	.LBB145_8
.LBB145_8:                              // %.loopexit4
	jz	r2, .LBB145_11
	jmp	.LBB145_9
.LBB145_9:                              // %.preheader32
	mov	r3, r0
.LBB145_10:                             // =>This Inner Loop Header: Depth=1
	mov	r4, [r1]
add	r2, -1
	mov	r5, [r3]
add	r1, 1
	rem	r4, 256
add	r0, 1
	div	r5, 256
	mul	r5, 256
	add	r5, r4
	mov	[r3], r5
	mov	r3, r0
	jnz	r2, .LBB145_10
	jmp	.LBB145_11
.LBB145_11:                             // %.loopexit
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
.LBB146_1:                              // =>This Inner Loop Header: Depth=1
	mov	r4, r0
	mov	r7, r2
	add	r7, r6
	rem	r7, 4
	add	r4, r2
	jz	r7, .LBB146_4
	jmp	.LBB146_2
.LBB146_2:                              //   in Loop: Header=BB146_1 Depth=1
	je	r2, r5, .LBB146_16
	jmp	.LBB146_3
.LBB146_3:                              //   in Loop: Header=BB146_1 Depth=1
add	r4, -1
	mov	r4, [r4]
	rem	r4, 256
add	r5, 1
add	r0, -1
add	r6, -1
	je	r4, r1, .LBB146_15
	jmp	.LBB146_1
.LBB146_4:
	mov	r5, r4
	mov	r6, r3
add	r6, -2147483648
	mov	r7, -2147483644
add	r5, -1
	jl	r6, r7, .LBB146_11
	jmp	.LBB146_5
.LBB146_5:
	mov	r6, r1
	mul	r6, 16843009
	mov	r5, 0
	mov	r7, -2139062144
	mov	t0, -2147483645
.LBB146_6:                              // =>This Inner Loop Header: Depth=1
	mov	t1, r2
	add	t1, r5
	add	t1, r0
add	t1, -4
	mov	t1, [t1]
	mov	t4, t1
	mov	t5, r6
	call	__mcasm_and_255
	mov	t2, rax
	add	t1, r6
	add	t2, t2
	sub	t1, t2
	mov	t2, 16843008
	sub	t2, t1
	mov	t4, t2
	mov	t5, t1
	call	__mcasm_and_255
	mov	t1, rax
	mov	t2, 16843008
	sub	t2, t1
	mov	t1, t2
	div	t1, 32768
	rem	t1, 2
	mul	t1, 32768
	mov	t3, t2
	div	t3, 128
	rem	t3, 2
	mul	t3, 128
	add	t3, t1
	mov	t1, t2
	div	t1, 8388608
	rem	t1, 2
	mul	t1, 8388608
	add	t1, t3
	div	t2, 1073741824
	div	t2, 2
	mul	t2, -2147483648
	add	t2, t1
	jne	t2, r7, .LBB146_8
	jmp	.LBB146_7
.LBB146_7:                              //   in Loop: Header=BB146_6 Depth=1
add	r5, -4
	mov	t1, r3
	add	t1, r5
	mov	t2, t1
add	t2, -2147483648
	jg	t2, t0, .LBB146_6
	jmp	.LBB146_9
.LBB146_8:                              // %split
	add	r4, r5
	add	r3, r5
	mov	r5, r4
	jmp	.LBB146_10
.LBB146_9:                              // %._crit_edge
	add	r4, r5
	mov	r5, r4
	mov	r3, t1
.LBB146_10:
add	r5, -1
.LBB146_11:
	mov	rax, 0
	jz	r3, .LBB146_16
	jmp	.LBB146_12
.LBB146_12:                             // %.preheader.preheader
.LBB146_13:                             // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r0, [r5]
	rem	r0, 256
	mov	rax, r5
	je	r0, r1, .LBB146_16
	jmp	.LBB146_14
.LBB146_14:                             //   in Loop: Header=BB146_13 Depth=1
add	r3, -1
add	r5, -1
	mov	rax, 0
	jz	r3, .LBB146_16
	jmp	.LBB146_13
.LBB146_15:                             // %..loopexit.loopexit1_crit_edge
	add	r0, r2
	mov	rax, r0
.LBB146_16:                             // %.loopexit
	ret
// -- End function
// -- Begin function memset
memset:                                 // @memset
// %bb.0:
	mov	rax, r0
	mov	r3, rax
	rem	r3, 4
	rem	r1, 256
	jz	r3, .LBB147_4
	jmp	.LBB147_1
.LBB147_1:
	mov	r3, rax
add	r3, 1
	mov	r4, rax
.LBB147_2:                              // =>This Inner Loop Header: Depth=1
	jz	r2, .LBB147_14
	jmp	.LBB147_3
.LBB147_3:                              //   in Loop: Header=BB147_2 Depth=1
	mov	r5, [r4]
add	r2, -1
	mov	r0, r4
add	r0, 1
	div	r5, 256
	mul	r5, 256
	add	r5, r1
	mov	[r4], r5
	mov	r5, r3
	rem	r5, 4
add	r3, 1
	mov	r4, r0
	jnz	r5, .LBB147_2
	jmp	.LBB147_4
.LBB147_4:                              // %.loopexit7
	mov	r4, r2
add	r4, -2147483648
	mov	r3, -2147483644
	jl	r4, r3, .LBB147_11
	jmp	.LBB147_5
.LBB147_5:
	mov	r3, r1
	mov	r5, -2147483632
	mul	r3, 16843009
	jl	r4, r5, .LBB147_8
	jmp	.LBB147_6
.LBB147_6:                              // %.preheader.preheader
	mov	r4, -2147483633
	jmp	.LBB147_9
.LBB147_7:
	mov	r4, 4
	jl	r2, r4, .LBB147_11
	jmp	.LBB147_8
.LBB147_8:                              // %.preheader35
	mov	r4, -2147483645
	mov	r5, r2
	jmp	.LBB147_10
.LBB147_9:                              // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r5, r2
	mov	r6, r0
add	r6, 4
	mov	[r0], r3
	mov	r7, r0
add	r7, 8
	mov	[r6], r3
	mov	r6, r0
add	r6, 12
	mov	[r7], r3
add	r0, 16
	mov	[r6], r3
add	r5, 2147483632
add	r2, -16
	jg	r5, r4, .LBB147_9
	jmp	.LBB147_7
.LBB147_10:                             // =>This Inner Loop Header: Depth=1
	mov	[r0], r3
add	r2, -4
	mov	r6, r5
add	r6, 2147483644
add	r0, 4
	mov	r5, r2
	jg	r6, r4, .LBB147_10
	jmp	.LBB147_11
.LBB147_11:                             // %.loopexit5
	jz	r2, .LBB147_14
	jmp	.LBB147_12
.LBB147_12:
	mov	r3, r0
.LBB147_13:                             // =>This Inner Loop Header: Depth=1
	mov	r4, [r0]
add	r2, -1
add	r3, 1
	div	r4, 256
	mul	r4, 256
	add	r4, r1
	mov	[r0], r4
	mov	r0, r3
	jnz	r2, .LBB147_13
	jmp	.LBB147_14
.LBB147_14:                             // %.loopexit
	ret
// -- End function
// -- Begin function rawmemchr
rawmemchr:                              // @rawmemchr
// %bb.0:
	mov	r2, r0
	rem	r2, 4
	rem	r1, 256
	jz	r2, .LBB148_4
	jmp	.LBB148_1
.LBB148_1:
	mov	r2, r0
add	r2, 1
.LBB148_2:                              // =>This Inner Loop Header: Depth=1
	mov	r3, [r0]
	rem	r3, 256
	je	r3, r1, .LBB148_8
	jmp	.LBB148_3
.LBB148_3:                              //   in Loop: Header=BB148_2 Depth=1
add	r0, 1
	mov	r3, r2
	rem	r3, 4
add	r2, 1
	jnz	r3, .LBB148_2
	jmp	.LBB148_4
.LBB148_4:                              // %.loopexit2
	mov	r2, r1
	mul	r2, 16843009
add	r0, -5
	mov	r3, -2139062144
.LBB148_5:                              // =>This Inner Loop Header: Depth=1
	mov	r4, r0
add	r4, 5
	mov	r4, [r4]
	mov	t4, r4
	mov	t5, r2
	call	__mcasm_and_255
	mov	r5, rax
	add	r4, r2
	add	r5, r5
	sub	r4, r5
	mov	r5, 16843008
	sub	r5, r4
	mov	t4, r5
	mov	t5, r4
	call	__mcasm_and_255
	mov	r4, rax
	mov	r5, 16843008
	sub	r5, r4
	mov	r4, r5
	div	r4, 32768
	rem	r4, 2
	mul	r4, 32768
	mov	r6, r5
	div	r6, 128
	rem	r6, 2
	mul	r6, 128
	add	r6, r4
	mov	r4, r5
	div	r4, 8388608
	rem	r4, 2
	mul	r4, 8388608
	add	r4, r6
	div	r5, 1073741824
	div	r5, 2
	mul	r5, -2147483648
	add	r5, r4
add	r0, 4
	je	r5, r3, .LBB148_5
	jmp	.LBB148_6
.LBB148_6:
.LBB148_7:                              // =>This Inner Loop Header: Depth=1
add	r0, 1
	mov	r2, [r0]
	rem	r2, 256
	jne	r2, r1, .LBB148_7
	jmp	.LBB148_8
.LBB148_8:                              // %.loopexit
	mov	rax, r0
	ret
// -- End function
// -- Begin function rindex
rindex:                                 // @rindex
// %bb.0:
	rem	r1, 256
	jz	r1, .LBB149_16
	jmp	.LBB149_1
.LBB149_1:                              // %.preheader.split.preheader.i
	mov	r3, r1
	mul	r3, 16843009
	mov	r2, 0
	mov	r4, -2139062144
.LBB149_2:                              // %.preheader.split.i
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB149_6 Depth 2
                                        //     Child Loop BB149_9 Depth 2
                                        //     Child Loop BB149_12 Depth 2
	mov	r5, r0
	rem	r5, 4
	jz	r5, .LBB149_4
	jmp	.LBB149_3
.LBB149_3:                              // %.preheader29.i.preheader
                                        //   in Loop: Header=BB149_2 Depth=1
	mov	r5, r0
add	r5, 1
	jmp	.LBB149_6
.LBB149_4:                              // %.loopexit9.i.i
                                        //   in Loop: Header=BB149_2 Depth=1
	mov	r5, [r0]
	mov	r6, 16843008
	sub	r6, r5
	mov	t4, r6
	mov	t5, r5
	call	__mcasm_and_255
	mov	r6, rax
	mov	r7, 16843008
	sub	r7, r6
	mov	r6, r7
	div	r6, 32768
	rem	r6, 2
	mul	r6, 32768
	mov	t0, r7
	div	t0, 128
	rem	t0, 2
	mul	t0, 128
	add	t0, r6
	mov	r6, r7
	div	r6, 8388608
	rem	r6, 2
	mul	r6, 8388608
	add	r6, t0
	div	r7, 1073741824
	div	r7, 2
	mul	r7, -2147483648
	add	r7, r6
	jne	r7, r4, .LBB149_11
	jmp	.LBB149_5
.LBB149_5:                              // %.preheader5.i.i.preheader
                                        //   in Loop: Header=BB149_2 Depth=1
	jmp	.LBB149_9
.LBB149_6:                              // %.preheader29.i
                                        //   Parent Loop BB149_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r6, [r0]
	rem	r6, 256
	jz	r6, .LBB149_24
	jmp	.LBB149_7
.LBB149_7:                              //   in Loop: Header=BB149_6 Depth=2
	rem	r6, 256
	je	r6, r1, .LBB149_15
	jmp	.LBB149_8
.LBB149_8:                              //   in Loop: Header=BB149_6 Depth=2
add	r0, 1
	mov	r6, r5
	rem	r6, 4
add	r5, 1
	jz	r6, .LBB149_4
	jmp	.LBB149_6
.LBB149_9:                              // %.preheader5.i.i
                                        //   Parent Loop BB149_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	t4, r5
	mov	t5, r3
	call	__mcasm_and_255
	mov	r6, rax
	add	r5, r3
	add	r6, r6
	sub	r5, r6
	mov	r6, 16843008
	sub	r6, r5
	mov	t4, r6
	mov	t5, r5
	call	__mcasm_and_255
	mov	r5, rax
	mov	r6, 16843008
	sub	r6, r5
	mov	r5, r6
	div	r5, 32768
	rem	r5, 2
	mul	r5, 32768
	mov	r7, r6
	div	r7, 128
	rem	r7, 2
	mul	r7, 128
	add	r7, r5
	mov	r5, r6
	div	r5, 8388608
	rem	r5, 2
	mul	r5, 8388608
	add	r5, r7
	div	r6, 1073741824
	div	r6, 2
	mul	r6, -2147483648
	add	r6, r5
	jne	r6, r4, .LBB149_11
	jmp	.LBB149_10
.LBB149_10:                             //   in Loop: Header=BB149_9 Depth=2
add	r0, 4
	mov	r5, [r0]
	mov	r6, 16843008
	sub	r6, r5
	mov	t4, r6
	mov	t5, r5
	call	__mcasm_and_255
	mov	r6, rax
	mov	r7, 16843008
	sub	r7, r6
	mov	r6, r7
	div	r6, 32768
	rem	r6, 2
	mul	r6, 32768
	mov	t0, r7
	div	t0, 128
	rem	t0, 2
	mul	t0, 128
	add	t0, r6
	mov	r6, r7
	div	r6, 8388608
	rem	r6, 2
	mul	r6, 8388608
	add	r6, t0
	div	r7, 1073741824
	div	r7, 2
	mul	r7, -2147483648
	add	r7, r6
	je	r7, r4, .LBB149_9
	jmp	.LBB149_11
.LBB149_11:                             // %.loopexit6.i.i.preheader
                                        //   in Loop: Header=BB149_2 Depth=1
add	r0, -1
.LBB149_12:                             // %.loopexit6.i.i
                                        //   Parent Loop BB149_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
add	r0, 1
	mov	r6, [r0]
	rem	r6, 256
	mov	r5, r6
	rem	r5, 256
	jz	r6, .LBB149_14
	jmp	.LBB149_13
.LBB149_13:                             // %.loopexit6.i.i
                                        //   in Loop: Header=BB149_12 Depth=2
	jne	r5, r1, .LBB149_12
	jmp	.LBB149_14
.LBB149_14:                             //   in Loop: Header=BB149_2 Depth=1
	jne	r5, r1, .LBB149_24
	jmp	.LBB149_15
.LBB149_15:                             // %strchr.exit.i
                                        //   in Loop: Header=BB149_2 Depth=1
	mov	r5, r0
add	r5, 1
	mov	r2, r0
	mov	r0, r5
	jmp	.LBB149_2
.LBB149_16:
	mov	r1, r0
	rem	r1, 4
	mov	r2, r0
	jz	r1, .LBB149_20
	jmp	.LBB149_17
.LBB149_17:                             // %.preheader2.i1.i.preheader
	mov	r1, r0
add	r1, 1
	mov	r2, r0
.LBB149_18:                             // %.preheader2.i1.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r0, [r2]
	rem	r0, 256
	jz	r0, .LBB149_24
	jmp	.LBB149_19
.LBB149_19:                             //   in Loop: Header=BB149_18 Depth=1
add	r2, 1
	mov	r0, r1
	rem	r0, 4
add	r1, 1
	jnz	r0, .LBB149_18
	jmp	.LBB149_20
.LBB149_20:                             // %.loopexit4.i2.i.preheader
add	r2, -5
	mov	r0, -2139062144
.LBB149_21:                             // %.loopexit4.i2.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r1, r2
add	r1, 5
	mov	r1, [r1]
	mov	r3, 16843008
	sub	r3, r1
	mov	t4, r3
	mov	t5, r1
	call	__mcasm_and_255
	mov	r1, rax
	mov	r3, 16843008
	sub	r3, r1
	mov	r1, r3
	div	r1, 32768
	rem	r1, 2
	mul	r1, 32768
	mov	r4, r3
	div	r4, 128
	rem	r4, 2
	mul	r4, 128
	add	r4, r1
	mov	r1, r3
	div	r1, 8388608
	rem	r1, 2
	mul	r1, 8388608
	add	r1, r4
	div	r3, 1073741824
	div	r3, 2
	mul	r3, -2147483648
	add	r3, r1
add	r2, 4
	je	r3, r0, .LBB149_21
	jmp	.LBB149_22
.LBB149_22:                             // %.preheader.i3.i.preheader
.LBB149_23:                             // %.preheader.i3.i
                                        // =>This Inner Loop Header: Depth=1
add	r2, 1
	mov	r0, [r2]
	rem	r0, 256
	jnz	r0, .LBB149_23
	jmp	.LBB149_24
.LBB149_24:                             // %strrchr.exit
	mov	rax, r2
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
	jnz	r3, .LBB150_4
	jmp	.LBB150_1
.LBB150_1:
	mov	r2, [r1]
	mov	r4, 16843008
	mov	r3, 16843008
	sub	r3, r2
	mov	t4, r3
	mov	t5, r2
	call	__mcasm_and_255
	mov	r3, rax
	sub	r4, r3
	mov	r3, r4
	div	r3, 32768
	rem	r3, 2
	mul	r3, 32768
	mov	r5, r4
	div	r5, 128
	rem	r5, 2
	mul	r5, 128
	add	r5, r3
	mov	r3, r4
	div	r3, 8388608
	rem	r3, 2
	mul	r3, 8388608
	add	r3, r5
	div	r4, 1073741824
	div	r4, 2
	mul	r4, -2147483648
	add	r4, r3
	mov	r3, -2139062144
	jne	r4, r3, .LBB150_4
	jmp	.LBB150_2
.LBB150_2:                              // %.preheader.preheader
.LBB150_3:                              // %.preheader
                                        // =>This Inner Loop Header: Depth=1
add	r1, 4
	mov	[r0], r2
	mov	r2, [r1]
	mov	r4, 16843008
	sub	r4, r2
	mov	t4, r4
	mov	t5, r2
	call	__mcasm_and_255
	mov	r4, rax
	mov	r5, 16843008
	sub	r5, r4
	mov	r4, r5
	div	r4, 32768
	rem	r4, 2
	mul	r4, 32768
	mov	r6, r5
	div	r6, 128
	rem	r6, 2
	mul	r6, 128
	add	r6, r4
	mov	r4, r5
	div	r4, 8388608
	rem	r4, 2
	mul	r4, 8388608
	add	r4, r6
	div	r5, 1073741824
	div	r5, 2
	mul	r5, -2147483648
	add	r5, r4
add	r0, 4
	je	r5, r3, .LBB150_3
	jmp	.LBB150_4
.LBB150_4:                              // %.loopexit.preheader
add	r0, -1
.LBB150_5:                              // %.loopexit
                                        // =>This Inner Loop Header: Depth=1
add	r0, 1
	mov	r2, [r1]
	mov	r3, [r0]
add	r1, 1
	rem	r2, 256
	div	r3, 256
	mul	r3, 256
	add	r3, r2
	mov	[r0], r3
	jnz	r2, .LBB150_5
	jmp	.LBB150_6
.LBB150_6:
	mov	rax, r0
	ret
// -- End function
// -- Begin function stpncpy
stpncpy:                                // @stpncpy
// %bb.0:
	mov	r3, r2
add	r3, -2147483648
	mov	r4, -2147483644
	jl	r3, r4, .LBB151_5
	jmp	.LBB151_1
.LBB151_1:
	mov	t4, r1
	mov	t5, r0
	call	__mcasm_and_255
	mov	r3, rax
	mov	r4, r1
	add	r4, r0
	sub	r4, r3
	rem	r4, 4
	jnz	r4, .LBB151_5
	jmp	.LBB151_2
.LBB151_2:                              // %.preheader5.preheader
	mov	r3, -2139062144
	mov	r4, -2147483645
.LBB151_3:                              // %.preheader5
                                        // =>This Inner Loop Header: Depth=1
	mov	r5, [r1]
	mov	r6, 16843008
	sub	r6, r5
	mov	t4, r6
	mov	t5, r5
	call	__mcasm_and_255
	mov	r6, rax
	mov	r7, 16843008
	sub	r7, r6
	mov	r6, r7
	div	r6, 32768
	rem	r6, 2
	mul	r6, 32768
	mov	t0, r7
	div	t0, 128
	rem	t0, 2
	mul	t0, 128
	add	t0, r6
	mov	r6, r7
	div	r6, 8388608
	rem	r6, 2
	mul	r6, 8388608
	add	r6, t0
	div	r7, 1073741824
	div	r7, 2
	mul	r7, -2147483648
	add	r7, r6
	jne	r7, r3, .LBB151_5
	jmp	.LBB151_4
.LBB151_4:                              //   in Loop: Header=BB151_3 Depth=1
	mov	r6, r2
add	r2, -4
add	r1, 4
	mov	[r0], r5
add	r6, 2147483644
add	r0, 4
	jg	r6, r4, .LBB151_3
	jmp	.LBB151_5
.LBB151_5:                              // %.loopexit6.preheader
	mov	r3, 0
.LBB151_6:                              // %.loopexit6
                                        // =>This Inner Loop Header: Depth=1
	je	r2, r3, .LBB151_12
	jmp	.LBB151_7
.LBB151_7:                              //   in Loop: Header=BB151_6 Depth=1
	mov	r4, r1
	add	r4, r3
	mov	r4, [r4]
	mov	r5, r0
	add	r5, r3
	mov	r6, [r5]
	rem	r4, 256
	div	r6, 256
	mul	r6, 256
	add	r6, r4
	mov	[r5], r6
add	r3, 1
	jnz	r4, .LBB151_6
	jmp	.LBB151_8
.LBB151_8:
	mov	rax, r0
	add	rax, r3
	mov	r1, rax
add	r1, -1
	je	r2, r3, .LBB151_13
	jmp	.LBB151_9
.LBB151_9:                              // %.preheader.preheader
	sub	r2, r3
	mov	r4, 0
.LBB151_10:                             // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r5, r0
	add	r5, r4
	add	r5, r3
	mov	r6, [r5]
	div	r6, 256
	mul	r6, 256
add	r4, 1
	mov	[r5], r6
	jne	r2, r4, .LBB151_10
	jmp	.LBB151_11
.LBB151_11:                             // %.loopexit.loopexit
	add	r0, r3
	add	r0, r4
	mov	rax, r0
	jmp	.LBB151_13
.LBB151_12:                             // %.loopexit.loopexit1
	add	r0, r3
	mov	r1, 0
	mov	rax, r0
.LBB151_13:                             // %.loopexit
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
	jz	r3, .LBB152_4
	jmp	.LBB152_1
.LBB152_1:                              // %.preheader2.preheader
	mov	r3, r0
add	r3, 1
	mov	r2, r0
.LBB152_2:                              // %.preheader2
                                        // =>This Inner Loop Header: Depth=1
	mov	r4, [r2]
	rem	r4, 256
	jz	r4, .LBB152_9
	jmp	.LBB152_3
.LBB152_3:                              //   in Loop: Header=BB152_2 Depth=1
add	r2, 1
	mov	r4, r3
	rem	r4, 4
add	r3, 1
	jnz	r4, .LBB152_2
	jmp	.LBB152_4
.LBB152_4:                              // %.loopexit4
	mov	r3, [r2]
	rem	r3, 256
	jz	r3, .LBB152_9
	jmp	.LBB152_5
.LBB152_5:                              // %.preheader1.preheader
add	r2, -5
	mov	r3, -2139062144
.LBB152_6:                              // %.preheader1
                                        // =>This Inner Loop Header: Depth=1
	mov	r4, r2
add	r4, 5
	mov	r4, [r4]
	mov	r5, 16843008
	sub	r5, r4
	mov	t4, r5
	mov	t5, r4
	call	__mcasm_and_255
	mov	r4, rax
	mov	r5, 16843008
	sub	r5, r4
	mov	r4, r5
	div	r4, 32768
	rem	r4, 2
	mul	r4, 32768
	mov	r6, r5
	div	r6, 128
	rem	r6, 2
	mul	r6, 128
	add	r6, r4
	mov	r4, r5
	div	r4, 8388608
	rem	r4, 2
	mul	r4, 8388608
	add	r4, r6
	div	r5, 1073741824
	div	r5, 2
	mul	r5, -2147483648
	add	r5, r4
add	r2, 4
	je	r5, r3, .LBB152_6
	jmp	.LBB152_7
.LBB152_7:                              // %.preheader.preheader
.LBB152_8:                              // %.preheader
                                        // =>This Inner Loop Header: Depth=1
add	r2, 1
	mov	r3, [r2]
	rem	r3, 256
	jnz	r3, .LBB152_8
	jmp	.LBB152_9
.LBB152_9:                              // %.loopexit
	mov	t4, r2
	mov	t5, r1
	call	__mcasm_and_255
	mov	r3, rax
	mov	r4, r2
	add	r4, r1
	sub	r4, r3
	rem	r4, 4
	jnz	r4, .LBB152_13
	jmp	.LBB152_10
.LBB152_10:
	mov	r3, [r1]
	mov	r5, 16843008
	mov	r4, 16843008
	sub	r4, r3
	mov	t4, r4
	mov	t5, r3
	call	__mcasm_and_255
	mov	r4, rax
	sub	r5, r4
	mov	r4, r5
	div	r4, 32768
	rem	r4, 2
	mul	r4, 32768
	mov	r6, r5
	div	r6, 128
	rem	r6, 2
	mul	r6, 128
	add	r6, r4
	mov	r4, r5
	div	r4, 8388608
	rem	r4, 2
	mul	r4, 8388608
	add	r4, r6
	div	r5, 1073741824
	div	r5, 2
	mul	r5, -2147483648
	add	r5, r4
	mov	r4, -2139062144
	jne	r5, r4, .LBB152_13
	jmp	.LBB152_11
.LBB152_11:                             // %.preheader.i.preheader
.LBB152_12:                             // %.preheader.i
                                        // =>This Inner Loop Header: Depth=1
add	r1, 4
	mov	[r2], r3
	mov	r3, [r1]
	mov	r5, 16843008
	sub	r5, r3
	mov	t4, r5
	mov	t5, r3
	call	__mcasm_and_255
	mov	r5, rax
	mov	r6, 16843008
	sub	r6, r5
	mov	r5, r6
	div	r5, 32768
	rem	r5, 2
	mul	r5, 32768
	mov	r7, r6
	div	r7, 128
	rem	r7, 2
	mul	r7, 128
	add	r7, r5
	mov	r5, r6
	div	r5, 8388608
	rem	r5, 2
	mul	r5, 8388608
	add	r5, r7
	div	r6, 1073741824
	div	r6, 2
	mul	r6, -2147483648
	add	r6, r5
add	r2, 4
	je	r6, r4, .LBB152_12
	jmp	.LBB152_13
.LBB152_13:                             // %.loopexit.i.preheader
	mov	r3, r2
.LBB152_14:                             // %.loopexit.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r4, [r1]
	mov	r5, [r2]
add	r1, 1
	rem	r4, 256
add	r3, 1
	div	r5, 256
	mul	r5, 256
	add	r5, r4
	mov	[r2], r5
	mov	r2, r3
	jnz	r4, .LBB152_14
	jmp	.LBB152_15
.LBB152_15:                             // %strcpy.exit
	mov	rax, r0
	ret
// -- End function
// -- Begin function strchr
strchr:                                 // @strchr
// %bb.0:
	rem	r1, 256
	mov	r3, r0
	rem	r3, 4
	jz	r1, .LBB153_3
	jmp	.LBB153_1
.LBB153_1:
	jz	r3, .LBB153_11
	jmp	.LBB153_2
.LBB153_2:
	mov	r3, r0
add	r3, 1
	jmp	.LBB153_13
.LBB153_3:
	mov	r2, r0
	jz	r3, .LBB153_7
	jmp	.LBB153_4
.LBB153_4:                              // %.preheader2.preheader
	mov	r1, r0
add	r1, 1
	mov	r2, r0
.LBB153_5:                              // %.preheader2
                                        // =>This Inner Loop Header: Depth=1
	mov	r0, [r2]
	rem	r0, 256
	jz	r0, .LBB153_22
	jmp	.LBB153_6
.LBB153_6:                              //   in Loop: Header=BB153_5 Depth=1
add	r2, 1
	mov	r0, r1
	rem	r0, 4
add	r1, 1
	jnz	r0, .LBB153_5
	jmp	.LBB153_7
.LBB153_7:                              // %.loopexit4.preheader
add	r2, -5
	mov	r0, -2139062144
.LBB153_8:                              // %.loopexit4
                                        // =>This Inner Loop Header: Depth=1
	mov	r1, r2
add	r1, 5
	mov	r1, [r1]
	mov	r3, 16843008
	sub	r3, r1
	mov	t4, r3
	mov	t5, r1
	call	__mcasm_and_255
	mov	r1, rax
	mov	r3, 16843008
	sub	r3, r1
	mov	r1, r3
	div	r1, 32768
	rem	r1, 2
	mul	r1, 32768
	mov	r4, r3
	div	r4, 128
	rem	r4, 2
	mul	r4, 128
	add	r4, r1
	mov	r1, r3
	div	r1, 8388608
	rem	r1, 2
	mul	r1, 8388608
	add	r1, r4
	div	r3, 1073741824
	div	r3, 2
	mul	r3, -2147483648
	add	r3, r1
add	r2, 4
	je	r3, r0, .LBB153_8
	jmp	.LBB153_9
.LBB153_9:                              // %.preheader.preheader
.LBB153_10:                             // %.preheader
                                        // =>This Inner Loop Header: Depth=1
add	r2, 1
	mov	r0, [r2]
	rem	r0, 256
	jz	r0, .LBB153_22
	jmp	.LBB153_10
.LBB153_11:                             // %.loopexit9
	mov	r3, [r0]
	mov	r4, 16843008
	mov	r2, 16843008
	sub	r2, r3
	mov	t4, r2
	mov	t5, r3
	call	__mcasm_and_255
	mov	r2, rax
	sub	r4, r2
	mov	r2, r4
	div	r2, 32768
	rem	r2, 2
	mul	r2, 32768
	mov	r5, r4
	div	r5, 128
	rem	r5, 2
	mul	r5, 128
	add	r5, r2
	mov	r2, r4
	div	r2, 8388608
	rem	r2, 2
	mul	r2, 8388608
	add	r2, r5
	div	r4, 1073741824
	div	r4, 2
	mul	r4, -2147483648
	add	r4, r2
	mov	r2, -2139062144
	jne	r4, r2, .LBB153_18
	jmp	.LBB153_12
.LBB153_12:                             // %.preheader5.preheader
	mov	r4, r1
	mul	r4, 16843009
	jmp	.LBB153_16
.LBB153_13:                             // =>This Inner Loop Header: Depth=1
	mov	r4, [r0]
	rem	r4, 256
	mov	r2, 0
	jz	r4, .LBB153_22
	jmp	.LBB153_14
.LBB153_14:                             //   in Loop: Header=BB153_13 Depth=1
	rem	r4, 256
	mov	r2, r0
	je	r4, r1, .LBB153_22
	jmp	.LBB153_15
.LBB153_15:                             //   in Loop: Header=BB153_13 Depth=1
add	r0, 1
	mov	r2, r3
	rem	r2, 4
add	r3, 1
	jz	r2, .LBB153_11
	jmp	.LBB153_13
.LBB153_16:                             // %.preheader5
                                        // =>This Inner Loop Header: Depth=1
	mov	t4, r3
	mov	t5, r4
	call	__mcasm_and_255
	mov	r5, rax
	add	r3, r4
	add	r5, r5
	sub	r3, r5
	mov	r5, 16843008
	sub	r5, r3
	mov	t4, r5
	mov	t5, r3
	call	__mcasm_and_255
	mov	r3, rax
	mov	r5, 16843008
	sub	r5, r3
	mov	r3, r5
	div	r3, 32768
	rem	r3, 2
	mul	r3, 32768
	mov	r6, r5
	div	r6, 128
	rem	r6, 2
	mul	r6, 128
	add	r6, r3
	mov	r3, r5
	div	r3, 8388608
	rem	r3, 2
	mul	r3, 8388608
	add	r3, r6
	div	r5, 1073741824
	div	r5, 2
	mul	r5, -2147483648
	add	r5, r3
	jne	r5, r2, .LBB153_18
	jmp	.LBB153_17
.LBB153_17:                             //   in Loop: Header=BB153_16 Depth=1
add	r0, 4
	mov	r3, [r0]
	mov	r5, 16843008
	sub	r5, r3
	mov	t4, r5
	mov	t5, r3
	call	__mcasm_and_255
	mov	r5, rax
	mov	r6, 16843008
	sub	r6, r5
	mov	r5, r6
	div	r5, 32768
	rem	r5, 2
	mul	r5, 32768
	mov	r7, r6
	div	r7, 128
	rem	r7, 2
	mul	r7, 128
	add	r7, r5
	mov	r5, r6
	div	r5, 8388608
	rem	r5, 2
	mul	r5, 8388608
	add	r5, r7
	div	r6, 1073741824
	div	r6, 2
	mul	r6, -2147483648
	add	r6, r5
	je	r6, r2, .LBB153_16
	jmp	.LBB153_18
.LBB153_18:                             // %.loopexit6
add	r0, -1
.LBB153_19:                             // =>This Inner Loop Header: Depth=1
add	r0, 1
	mov	r3, [r0]
	rem	r3, 256
	mov	r2, r3
	rem	r2, 256
	jz	r3, .LBB153_21
	jmp	.LBB153_20
.LBB153_20:                             //   in Loop: Header=BB153_19 Depth=1
	jne	r2, r1, .LBB153_19
	jmp	.LBB153_21
.LBB153_21:
	inline execute store success score r2 vm_regs if score r2 vm_regs = r1 vm_regs
	mul	r2, r0
.LBB153_22:                             // %.loopexit
	mov	rax, r2
	ret
// -- End function
// -- Begin function strchrnul
strchrnul:                              // @strchrnul
// %bb.0:
	rem	r1, 256
	mov	r3, r0
	rem	r3, 4
	jz	r1, .LBB154_3
	jmp	.LBB154_1
.LBB154_1:
	mov	r2, r0
	jz	r3, .LBB154_11
	jmp	.LBB154_2
.LBB154_2:
	mov	r4, r0
add	r4, 1
	mov	r2, r0
	jmp	.LBB154_13
.LBB154_3:
	mov	r2, r0
	jz	r3, .LBB154_7
	jmp	.LBB154_4
.LBB154_4:                              // %.preheader2.i.preheader
	mov	r1, r0
add	r1, 1
	mov	r2, r0
.LBB154_5:                              // %.preheader2.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r0, [r2]
	rem	r0, 256
	jz	r0, .LBB154_32
	jmp	.LBB154_6
.LBB154_6:                              //   in Loop: Header=BB154_5 Depth=1
add	r2, 1
	mov	r0, r1
	rem	r0, 4
add	r1, 1
	jnz	r0, .LBB154_5
	jmp	.LBB154_7
.LBB154_7:                              // %.loopexit4.i.preheader
add	r2, -5
	mov	r0, -2139062144
.LBB154_8:                              // %.loopexit4.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r1, r2
add	r1, 5
	mov	r1, [r1]
	mov	r3, 16843008
	sub	r3, r1
	mov	t4, r3
	mov	t5, r1
	call	__mcasm_and_255
	mov	r1, rax
	mov	r3, 16843008
	sub	r3, r1
	mov	r1, r3
	div	r1, 32768
	rem	r1, 2
	mul	r1, 32768
	mov	r4, r3
	div	r4, 128
	rem	r4, 2
	mul	r4, 128
	add	r4, r1
	mov	r1, r3
	div	r1, 8388608
	rem	r1, 2
	mul	r1, 8388608
	add	r1, r4
	div	r3, 1073741824
	div	r3, 2
	mul	r3, -2147483648
	add	r3, r1
add	r2, 4
	je	r3, r0, .LBB154_8
	jmp	.LBB154_9
.LBB154_9:                              // %.preheader.i.preheader
.LBB154_10:                             // %.preheader.i
                                        // =>This Inner Loop Header: Depth=1
add	r2, 1
	mov	r0, [r2]
	rem	r0, 256
	jz	r0, .LBB154_32
	jmp	.LBB154_10
.LBB154_11:                             // %.loopexit9.i
	mov	r5, [r2]
	mov	r6, 16843008
	mov	r4, 16843008
	sub	r4, r5
	mov	t4, r4
	mov	t5, r5
	call	__mcasm_and_255
	mov	r4, rax
	sub	r6, r4
	mov	r4, r6
	div	r4, 32768
	rem	r4, 2
	mul	r4, 32768
	mov	r7, r6
	div	r7, 128
	rem	r7, 2
	mul	r7, 128
	add	r7, r4
	mov	r4, r6
	div	r4, 8388608
	rem	r4, 2
	mul	r4, 8388608
	add	r4, r7
	div	r6, 1073741824
	div	r6, 2
	mul	r6, -2147483648
	add	r6, r4
	mov	r4, -2139062144
	jne	r6, r4, .LBB154_18
	jmp	.LBB154_12
.LBB154_12:                             // %.preheader5.i.preheader
	mov	r6, r1
	mul	r6, 16843009
	jmp	.LBB154_16
.LBB154_13:                             // =>This Inner Loop Header: Depth=1
	mov	r5, [r2]
	rem	r5, 256
	jz	r5, .LBB154_22
	jmp	.LBB154_14
.LBB154_14:                             //   in Loop: Header=BB154_13 Depth=1
	rem	r5, 256
	je	r5, r1, .LBB154_32
	jmp	.LBB154_15
.LBB154_15:                             //   in Loop: Header=BB154_13 Depth=1
add	r2, 1
	mov	r5, r4
	rem	r5, 4
add	r4, 1
	jz	r5, .LBB154_11
	jmp	.LBB154_13
.LBB154_16:                             // %.preheader5.i
                                        // =>This Inner Loop Header: Depth=1
	mov	t4, r5
	mov	t5, r6
	call	__mcasm_and_255
	mov	r7, rax
	add	r5, r6
	add	r7, r7
	sub	r5, r7
	mov	r7, 16843008
	sub	r7, r5
	mov	t4, r7
	mov	t5, r5
	call	__mcasm_and_255
	mov	r5, rax
	mov	r7, 16843008
	sub	r7, r5
	mov	r5, r7
	div	r5, 32768
	rem	r5, 2
	mul	r5, 32768
	mov	t0, r7
	div	t0, 128
	rem	t0, 2
	mul	t0, 128
	add	t0, r5
	mov	r5, r7
	div	r5, 8388608
	rem	r5, 2
	mul	r5, 8388608
	add	r5, t0
	div	r7, 1073741824
	div	r7, 2
	mul	r7, -2147483648
	add	r7, r5
	jne	r7, r4, .LBB154_18
	jmp	.LBB154_17
.LBB154_17:                             //   in Loop: Header=BB154_16 Depth=1
add	r2, 4
	mov	r5, [r2]
	mov	r7, 16843008
	sub	r7, r5
	mov	t4, r7
	mov	t5, r5
	call	__mcasm_and_255
	mov	r7, rax
	mov	t0, 16843008
	sub	t0, r7
	mov	r7, t0
	div	r7, 32768
	rem	r7, 2
	mul	r7, 32768
	mov	t1, t0
	div	t1, 128
	rem	t1, 2
	mul	t1, 128
	add	t1, r7
	mov	r7, t0
	div	r7, 8388608
	rem	r7, 2
	mul	r7, 8388608
	add	r7, t1
	div	t0, 1073741824
	div	t0, 2
	mul	t0, -2147483648
	add	t0, r7
	je	t0, r4, .LBB154_16
	jmp	.LBB154_18
.LBB154_18:                             // %.loopexit6.i
add	r2, -1
.LBB154_19:                             // =>This Inner Loop Header: Depth=1
add	r2, 1
	mov	r5, [r2]
	rem	r5, 256
	mov	r4, r5
	rem	r4, 256
	jz	r5, .LBB154_21
	jmp	.LBB154_20
.LBB154_20:                             //   in Loop: Header=BB154_19 Depth=1
	jne	r4, r1, .LBB154_19
	jmp	.LBB154_21
.LBB154_21:
	je	r4, r1, .LBB154_32
	jmp	.LBB154_22
.LBB154_22:                             // %strchr.exit
	jz	r3, .LBB154_27
	jmp	.LBB154_23
.LBB154_23:
	mov	r1, [r0]
	rem	r1, 256
	mov	r2, r0
	jz	r1, .LBB154_31
	jmp	.LBB154_24
.LBB154_24:                             // %.preheader1.i.preheader
	mov	r1, r0
add	r1, 1
	mov	r2, r0
	mov	r0, r1
	jmp	.LBB154_26
.LBB154_25:                             //   in Loop: Header=BB154_26 Depth=1
	mov	r1, [r0]
	rem	r1, 256
add	r0, 1
	jz	r1, .LBB154_31
	jmp	.LBB154_26
.LBB154_26:                             // %.preheader1.i
                                        // =>This Inner Loop Header: Depth=1
add	r2, 1
	mov	r1, r2
	rem	r1, 4
	jnz	r1, .LBB154_25
	jmp	.LBB154_27
.LBB154_27:                             // %.loopexit.i.preheader
	mov	r1, r0
add	r1, -1
	mov	r3, -2139062144
.LBB154_28:                             // %.loopexit.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r2, [r0]
	mov	r4, 16843008
	sub	r4, r2
	mov	t4, r4
	mov	t5, r2
	call	__mcasm_and_255
	mov	r2, rax
	mov	r4, 16843008
	sub	r4, r2
	mov	r2, r1
	mov	r5, r4
	div	r5, 32768
	rem	r5, 2
	mul	r5, 32768
	mov	r6, r4
	div	r6, 128
	rem	r6, 2
	mul	r6, 128
	add	r6, r5
	mov	r5, r4
	div	r5, 8388608
	rem	r5, 2
	mul	r5, 8388608
	add	r5, r6
	div	r4, 1073741824
	div	r4, 2
	mul	r4, -2147483648
	add	r4, r5
add	r0, 4
add	r1, 4
	je	r4, r3, .LBB154_28
	jmp	.LBB154_29
.LBB154_29:                             // %.preheader.i1.preheader
	mov	r1, -4
.LBB154_30:                             // %.preheader.i1
                                        // =>This Inner Loop Header: Depth=1
	mov	r3, r0
	add	r3, r1
	mov	r3, [r3]
	rem	r3, 256
add	r2, 1
add	r1, 1
	jnz	r3, .LBB154_30
	jmp	.LBB154_31
.LBB154_31:                             // %strlen.exit
.LBB154_32:                             // %strchr.exit.thread
	mov	rax, r2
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
	jz	r3, .LBB155_2
	jmp	.LBB155_1
.LBB155_1:
	mov	r2, [r0]
	rem	r2, 256
	jmp	.LBB155_7
.LBB155_2:
	mov	r2, [r0]
	mov	r3, [r1]
	jne	r2, r3, .LBB155_7
	jmp	.LBB155_3
.LBB155_3:                              // %.preheader5.preheader
	mov	r3, -2139062144
.LBB155_4:                              // %.preheader5
                                        // =>This Inner Loop Header: Depth=1
	mov	r4, 16843008
	sub	r4, r2
	mov	t4, r4
	mov	t5, r2
	call	__mcasm_and_255
	mov	r2, rax
	mov	r4, 16843008
	sub	r4, r2
	mov	r2, r4
	div	r2, 32768
	rem	r2, 2
	mul	r2, 32768
	mov	r5, r4
	div	r5, 128
	rem	r5, 2
	mul	r5, 128
	add	r5, r2
	mov	r2, r4
	div	r2, 8388608
	rem	r2, 2
	mul	r2, 8388608
	add	r2, r5
	div	r4, 1073741824
	div	r4, 2
	mul	r4, -2147483648
	add	r4, r2
	mov	rax, 0
	jne	r4, r3, .LBB155_13
	jmp	.LBB155_5
.LBB155_5:                              //   in Loop: Header=BB155_4 Depth=1
add	r0, 4
add	r1, 4
	mov	r2, [r0]
	mov	r4, [r1]
	je	r2, r4, .LBB155_4
	jmp	.LBB155_6
.LBB155_6:
.LBB155_7:
	mov	r3, r2
	rem	r3, 256
	mov	rax, 0
	jz	r3, .LBB155_12
	jmp	.LBB155_8
.LBB155_8:                              // %.preheader.preheader
add	r0, 1
.LBB155_9:                              // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r3, [r1]
	rem	r3, 256
	mov	r4, r2
	rem	r4, 256
	mov	rax, r2
	jne	r4, r3, .LBB155_11
	jmp	.LBB155_10
.LBB155_10:                             //   in Loop: Header=BB155_9 Depth=1
	mov	r2, [r0]
add	r1, 1
	rem	r2, 256
add	r0, 1
	mov	rax, 0
	jnz	r2, .LBB155_9
	jmp	.LBB155_11
.LBB155_11:
	rem	rax, 256
.LBB155_12:
	mov	r0, [r1]
	rem	r0, 256
	sub	rax, r0
.LBB155_13:                             // %.loopexit
	ret
// -- End function
// -- Begin function strcpy
strcpy:                                 // @strcpy
// %bb.0:
	mov	t4, r1
	mov	t5, r0
	call	__mcasm_and_255
	mov	r2, rax
	mov	r4, r1
	add	r4, r0
	sub	r4, r2
	rem	r4, 4
	mov	r3, r0
	jnz	r4, .LBB156_4
	jmp	.LBB156_1
.LBB156_1:
	mov	r2, [r1]
	mov	r5, 16843008
	mov	r3, 16843008
	sub	r3, r2
	mov	t4, r3
	mov	t5, r2
	call	__mcasm_and_255
	mov	r3, rax
	sub	r5, r3
	mov	r3, r5
	div	r3, 32768
	rem	r3, 2
	mul	r3, 32768
	mov	r4, r5
	div	r4, 128
	rem	r4, 2
	mul	r4, 128
	add	r4, r3
	mov	r3, r5
	div	r3, 8388608
	rem	r3, 2
	mul	r3, 8388608
	add	r3, r4
	div	r5, 1073741824
	div	r5, 2
	mul	r5, -2147483648
	add	r5, r3
	mov	r4, -2139062144
	mov	r3, r0
	jne	r5, r4, .LBB156_4
	jmp	.LBB156_2
.LBB156_2:                              // %.preheader.preheader
	mov	r3, r0
.LBB156_3:                              // %.preheader
                                        // =>This Inner Loop Header: Depth=1
add	r1, 4
	mov	[r3], r2
	mov	r2, [r1]
	mov	r5, 16843008
	sub	r5, r2
	mov	t4, r5
	mov	t5, r2
	call	__mcasm_and_255
	mov	r5, rax
	mov	r6, 16843008
	sub	r6, r5
	mov	r5, r6
	div	r5, 32768
	rem	r5, 2
	mul	r5, 32768
	mov	r7, r6
	div	r7, 128
	rem	r7, 2
	mul	r7, 128
	add	r7, r5
	mov	r5, r6
	div	r5, 8388608
	rem	r5, 2
	mul	r5, 8388608
	add	r5, r7
	div	r6, 1073741824
	div	r6, 2
	mul	r6, -2147483648
	add	r6, r5
add	r3, 4
	je	r6, r4, .LBB156_3
	jmp	.LBB156_4
.LBB156_4:                              // %.loopexit.preheader
	mov	r2, r3
.LBB156_5:                              // %.loopexit
                                        // =>This Inner Loop Header: Depth=1
	mov	r4, [r1]
	mov	r5, [r3]
add	r1, 1
	rem	r4, 256
add	r2, 1
	div	r5, 256
	mul	r5, 256
	add	r5, r4
	mov	[r3], r5
	mov	r3, r2
	jnz	r4, .LBB156_5
	jmp	.LBB156_6
.LBB156_6:
	mov	rax, r0
	ret
// -- End function
// -- Begin function strcspn
strcspn:                                // @strcspn
// %bb.0:
	mov	r2, [r0]
	rem	r2, 256
	mov	rax, r0
	jz	r2, .LBB157_9
	jmp	.LBB157_1
.LBB157_1:
	mov	r3, [r1]
	rem	r3, 256
	jz	r3, .LBB157_3
	jmp	.LBB157_2
.LBB157_2:                              // %.preheader4.preheader
add	r1, 1
	mov	rax, r0
	jmp	.LBB157_5
.LBB157_3:                              // %.preheader.preheader
	mov	rax, r0
.LBB157_4:                              // %.preheader
                                        // =>This Inner Loop Header: Depth=1
add	rax, 1
	mov	r1, [rax]
	rem	r1, 256
	jz	r1, .LBB157_9
	jmp	.LBB157_4
.LBB157_5:                              // %.preheader4
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB157_7 Depth 2
	rem	r2, 256
	mov	r4, r1
	mov	r5, r3
	jmp	.LBB157_7
.LBB157_6:                              //   in Loop: Header=BB157_7 Depth=2
	mov	r5, [r4]
	rem	r5, 256
add	r4, 1
	jz	r5, .LBB157_8
	jmp	.LBB157_7
.LBB157_7:                              //   Parent Loop BB157_5 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	rem	r5, 256
	je	r2, r5, .LBB157_9
	jmp	.LBB157_6
.LBB157_8:                              //   in Loop: Header=BB157_5 Depth=1
add	rax, 1
	mov	r2, [rax]
	rem	r2, 256
	jnz	r2, .LBB157_5
	jmp	.LBB157_9
.LBB157_9:                              // %.loopexit
	sub	rax, r0
	ret
// -- End function
// -- Begin function strdup
strdup:                                 // @strdup
// %bb.0:
sub	rsp, 8
	mov	[rsp+4], x0
	mov	[rsp], x1
	mov	x0, r0
	mov	r1, x0
	rem	r1, 4
	jz	r1, .LBB158_5
	jmp	.LBB158_1
.LBB158_1:
	mov	r0, [x0]
	rem	r0, 256
	mov	x1, x0
	jz	r0, .LBB158_9
	jmp	.LBB158_2
.LBB158_2:                              // %.preheader1.i.preheader
	mov	r0, x0
add	r0, 1
	mov	x1, x0
	jmp	.LBB158_4
.LBB158_3:                              //   in Loop: Header=BB158_4 Depth=1
	mov	r1, [r0]
	rem	r1, 256
add	r0, 1
	jz	r1, .LBB158_9
	jmp	.LBB158_4
.LBB158_4:                              // %.preheader1.i
                                        // =>This Inner Loop Header: Depth=1
add	x1, 1
	mov	r1, x1
	rem	r1, 4
	jnz	r1, .LBB158_3
	jmp	.LBB158_5
.LBB158_5:                              // %.loopexit.i.preheader
	mov	r1, r0
add	r1, -1
	mov	r2, -2139062144
.LBB158_6:                              // %.loopexit.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r3, [r0]
	mov	r4, 16843008
	sub	r4, r3
	mov	t4, r4
	mov	t5, r3
	call	__mcasm_and_255
	mov	r3, rax
	mov	r4, 16843008
	sub	r4, r3
	mov	x1, r1
	mov	r3, r4
	div	r3, 32768
	rem	r3, 2
	mul	r3, 32768
	mov	r5, r4
	div	r5, 128
	rem	r5, 2
	mul	r5, 128
	add	r5, r3
	mov	r3, r4
	div	r3, 8388608
	rem	r3, 2
	mul	r3, 8388608
	add	r3, r5
	div	r4, 1073741824
	div	r4, 2
	mul	r4, -2147483648
	add	r4, r3
add	r0, 4
add	r1, 4
	je	r4, r2, .LBB158_6
	jmp	.LBB158_7
.LBB158_7:                              // %.preheader.i.preheader
	mov	r1, -4
.LBB158_8:                              // %.preheader.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r2, r0
	add	r2, r1
	mov	r2, [r2]
	rem	r2, 256
add	x1, 1
add	r1, 1
	jnz	r2, .LBB158_8
	jmp	.LBB158_9
.LBB158_9:                              // %strlen.exit
	sub	x1, x0
add	x1, 1
	mov	r0, x1
	call	malloc
	jz	rax, .LBB158_26
	jmp	.LBB158_10
.LBB158_10:
	mov	r0, x1
add	r0, -2147483648
	mov	r2, -2147483632
	mov	r1, rax
	jl	r0, r2, .LBB158_23
	jmp	.LBB158_11
.LBB158_11:
	mov	r1, rax
	rem	r1, 4
	mov	r2, 8
	sub	r2, r1
	mov	r0, 0
	mov	r3, x0
.LBB158_12:                             // =>This Inner Loop Header: Depth=1
	mov	r4, rax
	add	r4, r0
	mov	r5, x0
	add	r5, r0
	mov	r5, [r5]
	mov	r6, [r4]
	rem	r5, 256
	div	r6, 256
	mul	r6, 256
	add	r6, r5
	mov	[r4], r6
add	r0, 1
add	r3, 1
	jne	r2, r0, .LBB158_12
	jmp	.LBB158_13
.LBB158_13:
	mov	r2, x0
	add	r2, r0
	add	x1, r1
	mov	r1, r2
	rem	r1, 4
add	x1, -8
	jnz	r1, .LBB158_20
	jmp	.LBB158_14
.LBB158_14:
	mov	r1, rax
	mov	r3, x1
add	r3, -2147483648
	mov	r4, -2147483632
	add	r1, r0
	jl	r3, r4, .LBB158_16
	jmp	.LBB158_15
.LBB158_15:                             // %.preheader.i2.preheader
	mov	r1, rax
	add	r1, r0
	add	x0, r0
	mov	r0, 0
	mov	r2, -2147483633
	jmp	.LBB158_18
.LBB158_16:                             // %.preheader77
	mov	r0, -2147483645
	mov	r3, x1
	mov	x0, r2
	jmp	.LBB158_19
.LBB158_17:
	add	x0, r0
	mov	r3, 3
	add	r1, r0
	mov	r2, x0
	jg	x1, r3, .LBB158_16
	jmp	.LBB158_23
.LBB158_18:                             // %.preheader.i2
                                        // =>This Inner Loop Header: Depth=1
	mov	r3, x0
	add	r3, r0
	mov	r4, [r3]
	mov	r5, r1
	add	r5, r0
	mov	[r5], r4
	mov	r4, r3
add	r4, 4
	mov	r4, [r4]
	mov	r6, r5
add	r6, 4
	mov	[r6], r4
	mov	r4, r3
add	r4, 8
	mov	r4, [r4]
	mov	r6, r5
add	r6, 8
	mov	[r6], r4
add	r3, 12
	mov	r3, [r3]
	mov	r4, x1
add	r5, 12
	mov	[r5], r3
add	x1, -16
add	r4, 2147483632
add	r0, 16
	jg	r4, r2, .LBB158_18
	jmp	.LBB158_17
.LBB158_19:                             // =>This Inner Loop Header: Depth=1
	mov	r2, [x0]
add	x0, 4
	mov	[r1], r2
add	x1, -4
	mov	r2, r3
add	r2, 2147483644
add	r1, 4
	mov	r3, x1
	jg	r2, r0, .LBB158_19
	jmp	.LBB158_23
.LBB158_20:
	mov	r4, 8
	sub	r4, r1
	rem	r3, 4
	sub	x0, r3
	mul	r1, 8
	mov	r3, x0
	add	r3, r0
	mov	r6, [r3]
	mov	r5, x0
add	r5, 4
	mov	r3, 0
	mov	r7, r1
	div	r7, 4
	rem	r7, 2
	mul	r7, 15
add	r7, 1
	mov	t0, r1
	div	t0, 2
	rem	t0, 2
	mul	t0, 3
add	t0, 1
	mul	t0, r7
	mov	t1, r1
	div	t1, 8
	rem	t1, 2
	mul	t1, 255
add	t1, 1
	mul	t1, t0
	mov	r7, r1
	div	r7, 16
	rem	r7, 2
	mul	r7, 65535
add	r7, 1
	mul	r7, t1
	mov	t0, -2147483648
	div	t0, r7
	rem	r1, 2
add	r1, 1
	div	t0, r1
add	r4, -2147483648
.LBB158_21:                             // =>This Inner Loop Header: Depth=1
	mov	t1, x1
	mov	t2, rax
	mov	t3, r0
	add	t3, r3
	add	t3, r5
	mov	t3, [t3]
	add	t2, r3
	add	t2, r0
	mov	t4, r6
	div	t4, 1073741824
	div	t4, 2
	mov	t5, t3
	sub	t5, t4
	mul	t5, t0
	mul	t5, 2
	div	r6, r7
	div	r6, r1
	sub	r6, t5
	mov	[t2], r6
add	x1, -4
add	t1, 2147483644
add	r3, 4
	mov	r6, t3
	jge	t1, r4, .LBB158_21
	jmp	.LBB158_22
.LBB158_22:
	mov	r1, r2
	div	r1, 4
	mul	r1, 4
	sub	r2, r1
	add	r2, r3
	add	r2, x0
	add	r2, r0
	mov	r1, rax
	add	r1, r0
	add	r1, r3
	mov	x0, r2
	jmp	.LBB158_24
.LBB158_23:                             // %.loopexit8.i
	jz	x1, .LBB158_26
	jmp	.LBB158_24
.LBB158_24:                             // %.preheader
	mov	r0, r1
.LBB158_25:                             // =>This Inner Loop Header: Depth=1
	mov	r2, [x0]
add	x1, -1
	mov	r3, [r1]
add	x0, 1
	rem	r2, 256
add	r0, 1
	div	r3, 256
	mul	r3, 256
	add	r3, r2
	mov	[r1], r3
	mov	r1, r0
	jnz	x1, .LBB158_25
	jmp	.LBB158_26
.LBB158_26:                             // %memcpy.exit
	mov	x1, [rsp]
	mov	x0, [rsp+4]
add	rsp, 8
	ret
// -- End function
// -- Begin function strlen
strlen:                                 // @strlen
// %bb.0:
	mov	r2, r0
	rem	r2, 4
	mov	r1, r0
	jz	r2, .LBB159_5
	jmp	.LBB159_1
.LBB159_1:
	mov	r1, [r0]
	rem	r1, 256
	mov	rax, r0
	jz	r1, .LBB159_9
	jmp	.LBB159_2
.LBB159_2:                              // %.preheader1.preheader
	mov	r1, r0
add	r1, 1
	mov	rax, r0
	jmp	.LBB159_4
.LBB159_3:                              //   in Loop: Header=BB159_4 Depth=1
	mov	r2, [r1]
	rem	r2, 256
add	r1, 1
	jz	r2, .LBB159_9
	jmp	.LBB159_4
.LBB159_4:                              // %.preheader1
                                        // =>This Inner Loop Header: Depth=1
add	rax, 1
	mov	r2, rax
	rem	r2, 4
	jnz	r2, .LBB159_3
	jmp	.LBB159_5
.LBB159_5:                              // %.loopexit.preheader
	mov	r2, r1
add	r2, -1
	mov	r3, -2139062144
.LBB159_6:                              // %.loopexit
                                        // =>This Inner Loop Header: Depth=1
	mov	r4, [r1]
	mov	r5, 16843008
	sub	r5, r4
	mov	t4, r5
	mov	t5, r4
	call	__mcasm_and_255
	mov	r4, rax
	mov	r5, 16843008
	sub	r5, r4
	mov	rax, r2
	mov	r4, r5
	div	r4, 32768
	rem	r4, 2
	mul	r4, 32768
	mov	r6, r5
	div	r6, 128
	rem	r6, 2
	mul	r6, 128
	add	r6, r4
	mov	r4, r5
	div	r4, 8388608
	rem	r4, 2
	mul	r4, 8388608
	add	r4, r6
	div	r5, 1073741824
	div	r5, 2
	mul	r5, -2147483648
	add	r5, r4
add	r1, 4
add	r2, 4
	je	r5, r3, .LBB159_6
	jmp	.LBB159_7
.LBB159_7:                              // %.preheader.preheader
	mov	r2, -4
.LBB159_8:                              // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r3, r1
	add	r3, r2
	mov	r3, [r3]
	rem	r3, 256
add	rax, 1
add	r2, 1
	jnz	r3, .LBB159_8
	jmp	.LBB159_9
.LBB159_9:                              // %.loopexit2
	sub	rax, r0
	ret
// -- End function
// -- Begin function strncat
strncat:                                // @strncat
// %bb.0:
	mov	r4, r0
	rem	r4, 4
	mov	r3, r0
	jz	r4, .LBB160_4
	jmp	.LBB160_1
.LBB160_1:                              // %.preheader5.preheader
	mov	r4, r0
add	r4, 1
	mov	r3, r0
.LBB160_2:                              // %.preheader5
                                        // =>This Inner Loop Header: Depth=1
	mov	r5, [r3]
	rem	r5, 256
	jz	r5, .LBB160_9
	jmp	.LBB160_3
.LBB160_3:                              //   in Loop: Header=BB160_2 Depth=1
add	r3, 1
	mov	r5, r4
	rem	r5, 4
add	r4, 1
	jnz	r5, .LBB160_2
	jmp	.LBB160_4
.LBB160_4:                              // %.loopexit7
	mov	r4, [r3]
	rem	r4, 256
	jz	r4, .LBB160_9
	jmp	.LBB160_5
.LBB160_5:                              // %.preheader4.preheader
add	r3, -5
	mov	r4, -2139062144
.LBB160_6:                              // %.preheader4
                                        // =>This Inner Loop Header: Depth=1
	mov	r5, r3
add	r5, 5
	mov	r5, [r5]
	mov	r6, 16843008
	sub	r6, r5
	mov	t4, r6
	mov	t5, r5
	call	__mcasm_and_255
	mov	r5, rax
	mov	r6, 16843008
	sub	r6, r5
	mov	r5, r6
	div	r5, 32768
	rem	r5, 2
	mul	r5, 32768
	mov	r7, r6
	div	r7, 128
	rem	r7, 2
	mul	r7, 128
	add	r7, r5
	mov	r5, r6
	div	r5, 8388608
	rem	r5, 2
	mul	r5, 8388608
	add	r5, r7
	div	r6, 1073741824
	div	r6, 2
	mul	r6, -2147483648
	add	r6, r5
add	r3, 4
	je	r6, r4, .LBB160_6
	jmp	.LBB160_7
.LBB160_7:                              // %.preheader2.preheader
.LBB160_8:                              // %.preheader2
                                        // =>This Inner Loop Header: Depth=1
add	r3, 1
	mov	r4, [r3]
	rem	r4, 256
	jnz	r4, .LBB160_8
	jmp	.LBB160_9
.LBB160_9:                              // %.loopexit3
	jz	r2, .LBB160_14
	jmp	.LBB160_10
.LBB160_10:                             // %.preheader.preheader
.LBB160_11:                             // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r4, [r1]
	mov	r5, [r3]
	rem	r4, 256
	div	r5, 256
	mul	r5, 256
	add	r5, r4
	mov	[r3], r5
	jz	r4, .LBB160_14
	jmp	.LBB160_12
.LBB160_12:                             //   in Loop: Header=BB160_11 Depth=1
add	r3, 1
add	r2, -1
add	r1, 1
	jnz	r2, .LBB160_11
	jmp	.LBB160_13
.LBB160_13:
	mov	r1, [r3]
	div	r1, 256
	mul	r1, 256
	mov	[r3], r1
.LBB160_14:                             // %.loopexit
	mov	rax, r0
	ret
// -- End function
// -- Begin function strncmp
strncmp:                                // @strncmp
// %bb.0:
	mov	r3, 0
	jz	r2, .LBB161_14
	jmp	.LBB161_1
.LBB161_1:
	mov	r4, r2
add	r4, -2147483648
	mov	r5, -2147483644
	jl	r4, r5, .LBB161_8
	jmp	.LBB161_2
.LBB161_2:
	mov	t4, r1
	mov	t5, r0
	call	__mcasm_and_255
	mov	r4, rax
	mov	r5, r1
	add	r5, r0
	sub	r5, r4
	rem	r5, 4
	jnz	r5, .LBB161_8
	jmp	.LBB161_3
.LBB161_3:                              // %.preheader10.preheader
	mov	r4, 4
	mov	r5, -2139062144
	mov	r6, -2147483645
.LBB161_4:                              // %.preheader10
                                        // =>This Inner Loop Header: Depth=1
	mov	r7, [r0]
	mov	t0, [r1]
	jne	r7, t0, .LBB161_8
	jmp	.LBB161_5
.LBB161_5:                              //   in Loop: Header=BB161_4 Depth=1
	je	r2, r4, .LBB161_14
	jmp	.LBB161_6
.LBB161_6:                              //   in Loop: Header=BB161_4 Depth=1
	mov	t0, 16843008
	sub	t0, r7
	mov	t4, t0
	mov	t5, r7
	call	__mcasm_and_255
	mov	r7, rax
	mov	t0, 16843008
	sub	t0, r7
	mov	r7, t0
	div	r7, 32768
	rem	r7, 2
	mul	r7, 32768
	mov	t1, t0
	div	t1, 128
	rem	t1, 2
	mul	t1, 128
	add	t1, r7
	mov	r7, t0
	div	r7, 8388608
	rem	r7, 2
	mul	r7, 8388608
	add	r7, t1
	div	t0, 1073741824
	div	t0, 2
	mul	t0, -2147483648
	add	t0, r7
	jne	t0, r5, .LBB161_14
	jmp	.LBB161_7
.LBB161_7:                              //   in Loop: Header=BB161_4 Depth=1
add	r2, -4
add	r0, 4
	mov	r7, r2
add	r7, -2147483648
add	r1, 4
	jg	r7, r6, .LBB161_4
	jmp	.LBB161_8
.LBB161_8:                              // %.loopexit11
	mov	r4, [r0]
	mov	r5, [r1]
	rem	r4, 256
	rem	r5, 256
	jne	r4, r5, .LBB161_13
	jmp	.LBB161_9
.LBB161_9:                              // %.preheader.preheader
add	r2, -1
add	r1, 1
add	r0, 1
.LBB161_10:                             // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	rem	r4, 256
	jz	r4, .LBB161_14
	jmp	.LBB161_11
.LBB161_11:                             // %.preheader
                                        //   in Loop: Header=BB161_10 Depth=1
	jz	r2, .LBB161_14
	jmp	.LBB161_12
.LBB161_12:                             //   in Loop: Header=BB161_10 Depth=1
	mov	r4, [r0]
	mov	r5, [r1]
	rem	r4, 256
	rem	r5, 256
add	r2, -1
add	r1, 1
add	r0, 1
	je	r4, r5, .LBB161_10
	jmp	.LBB161_13
.LBB161_13:                             // %.loopexit9
	rem	r4, 256
	rem	r5, 256
	sub	r4, r5
	mov	r3, r4
.LBB161_14:                             // %.loopexit
	mov	rax, r3
	ret
// -- End function
// -- Begin function strncpy
strncpy:                                // @strncpy
// %bb.0:
	mov	r4, r2
add	r4, -2147483648
	mov	r5, -2147483644
	mov	r3, r0
	jl	r4, r5, .LBB162_5
	jmp	.LBB162_1
.LBB162_1:
	mov	t4, r1
	mov	t5, r0
	call	__mcasm_and_255
	mov	r3, rax
	mov	r4, r1
	add	r4, r0
	sub	r4, r3
	rem	r4, 4
	mov	r3, r0
	jnz	r4, .LBB162_5
	jmp	.LBB162_2
.LBB162_2:                              // %.preheader4.preheader
	mov	r5, -2139062144
	mov	r6, -2147483645
	mov	r3, r0
	mov	r4, r2
.LBB162_3:                              // %.preheader4
                                        // =>This Inner Loop Header: Depth=1
	mov	r7, [r1]
	mov	r2, 16843008
	sub	r2, r7
	mov	t4, r2
	mov	t5, r7
	call	__mcasm_and_255
	mov	r2, rax
	mov	t0, 16843008
	sub	t0, r2
	mov	r2, t0
	div	r2, 32768
	rem	r2, 2
	mul	r2, 32768
	mov	t1, t0
	div	t1, 128
	rem	t1, 2
	mul	t1, 128
	add	t1, r2
	mov	r2, t0
	div	r2, 8388608
	rem	r2, 2
	mul	r2, 8388608
	add	r2, t1
	div	t0, 1073741824
	div	t0, 2
	mul	t0, -2147483648
	add	t0, r2
	jne	t0, r5, .LBB162_6
	jmp	.LBB162_4
.LBB162_4:                              //   in Loop: Header=BB162_3 Depth=1
	mov	r2, r4
add	r2, -4
add	r1, 4
	mov	[r3], r7
	mov	r7, r4
add	r7, 2147483644
add	r3, 4
	mov	r4, r2
	jg	r7, r6, .LBB162_3
	jmp	.LBB162_5
.LBB162_5:                              // %.loopexit6
	mov	r4, r2
	jz	r2, .LBB162_12
	jmp	.LBB162_6
.LBB162_6:                              // %.loopexit5.preheader
	mov	r2, 1
.LBB162_7:                              // %.loopexit5
                                        // =>This Inner Loop Header: Depth=1
	mov	r6, [r1]
	mov	r7, r3
	mov	r5, r4
	mov	t0, [r7]
add	r4, -1
	rem	r6, 256
add	r3, 1
	div	t0, 256
	mul	t0, 256
	add	t0, r6
	mov	[r7], t0
	jz	r6, .LBB162_9
	jmp	.LBB162_8
.LBB162_8:                              // %.loopexit5
                                        //   in Loop: Header=BB162_7 Depth=1
add	r1, 1
	jne	r5, r2, .LBB162_7
	jmp	.LBB162_9
.LBB162_9:
	jz	r4, .LBB162_12
	jmp	.LBB162_10
.LBB162_10:                             // %.preheader.preheader
	mov	r1, 0
.LBB162_11:                             // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r2, r3
	add	r2, r1
	mov	r5, [r2]
	div	r5, 256
	mul	r5, 256
add	r1, 1
	mov	[r2], r5
	jne	r4, r1, .LBB162_11
	jmp	.LBB162_12
.LBB162_12:                             // %.loopexit
	mov	rax, r0
	ret
// -- End function
// -- Begin function strndup
strndup:                                // @strndup
// %bb.0:
sub	rsp, 8
	mov	[rsp+4], x0
	mov	[rsp], x1
	mov	x0, r0
	mov	x1, x0
	jz	r1, .LBB163_4
	jmp	.LBB163_1
.LBB163_1:
	mov	r0, x0
	add	r0, r1
	mov	r2, x0
.LBB163_2:                              // =>This Inner Loop Header: Depth=1
	mov	r3, [r2]
	rem	r3, 256
	mov	x1, r2
	jz	r3, .LBB163_4
	jmp	.LBB163_3
.LBB163_3:                              //   in Loop: Header=BB163_2 Depth=1
add	r1, -1
add	r2, 1
	mov	x1, r0
	jnz	r1, .LBB163_2
	jmp	.LBB163_4
.LBB163_4:                              // %.loopexit
	sub	x1, x0
	mov	r0, x1
add	r0, 1
	call	malloc
	jz	rax, .LBB163_22
	jmp	.LBB163_5
.LBB163_5:
	mov	r1, x1
add	r1, -2147483648
	mov	r2, -2147483632
	mov	r3, rax
	mov	r0, x1
	jl	r1, r2, .LBB163_18
	jmp	.LBB163_6
.LBB163_6:
	mov	r0, rax
	rem	r0, 4
	mov	r2, 8
	sub	r2, r0
	mov	r1, 0
	mov	r4, x0
.LBB163_7:                              // =>This Inner Loop Header: Depth=1
	mov	r3, rax
	add	r3, r1
	mov	r5, x0
	add	r5, r1
	mov	r5, [r5]
	mov	r6, [r3]
	rem	r5, 256
	div	r6, 256
	mul	r6, 256
	add	r6, r5
	mov	[r3], r6
add	r1, 1
add	r4, 1
	jne	r2, r1, .LBB163_7
	jmp	.LBB163_8
.LBB163_8:
	mov	r2, x0
	add	r2, r1
	add	r0, x1
	mov	r3, r2
	rem	r3, 4
add	r0, -8
	jnz	r3, .LBB163_15
	jmp	.LBB163_9
.LBB163_9:
	mov	r3, rax
	mov	r4, r0
add	r4, -2147483648
	mov	r5, -2147483632
	add	r3, r1
	jl	r4, r5, .LBB163_11
	jmp	.LBB163_10
.LBB163_10:                             // %.preheader.i.preheader
	mov	r3, rax
	add	r3, r1
	add	x0, r1
	mov	r1, 0
	mov	r2, -2147483633
	jmp	.LBB163_13
.LBB163_11:                             // %.preheader55
	mov	r1, -2147483645
	mov	r4, r0
	mov	x0, r2
	jmp	.LBB163_14
.LBB163_12:
	add	x0, r1
	mov	r4, 3
	add	r3, r1
	mov	r2, x0
	jg	r0, r4, .LBB163_11
	jmp	.LBB163_18
.LBB163_13:                             // %.preheader.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r4, x0
	add	r4, r1
	mov	r5, [r4]
	mov	r6, r3
	add	r6, r1
	mov	[r6], r5
	mov	r5, r4
add	r5, 4
	mov	r5, [r5]
	mov	r7, r6
add	r7, 4
	mov	[r7], r5
	mov	r5, r4
add	r5, 8
	mov	r5, [r5]
	mov	r7, r6
add	r7, 8
	mov	[r7], r5
add	r4, 12
	mov	r4, [r4]
	mov	r5, r0
add	r6, 12
	mov	[r6], r4
add	r0, -16
add	r5, 2147483632
add	r1, 16
	jg	r5, r2, .LBB163_13
	jmp	.LBB163_12
.LBB163_14:                             // =>This Inner Loop Header: Depth=1
	mov	r2, [x0]
add	x0, 4
	mov	[r3], r2
add	r0, -4
	mov	r2, r4
add	r2, 2147483644
add	r3, 4
	mov	r4, r0
	jg	r2, r1, .LBB163_14
	jmp	.LBB163_18
.LBB163_15:
	mov	r5, 8
	sub	r5, r3
	rem	r4, 4
	sub	x0, r4
	mul	r3, 8
	mov	r4, x0
	add	r4, r1
	mov	r7, [r4]
	mov	r6, x0
add	r6, 4
	mov	r4, 0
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
add	r5, -2147483648
.LBB163_16:                             // =>This Inner Loop Header: Depth=1
	mov	t2, r0
	mov	t3, rax
	mov	t4, r1
	add	t4, r4
	add	t4, r6
	mov	t4, [t4]
	add	t3, r4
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
	mov	[t3], r7
add	r0, -4
add	t2, 2147483644
add	r4, 4
	mov	r7, t4
	jge	t2, r5, .LBB163_16
	jmp	.LBB163_17
.LBB163_17:
	mov	r3, r2
	div	r3, 4
	mul	r3, 4
	sub	r2, r3
	add	r2, r4
	add	r2, x0
	add	r2, r1
	add	r1, rax
	add	r1, r4
	mov	r3, r1
	mov	x0, r2
	jmp	.LBB163_19
.LBB163_18:                             // %.loopexit8.i
	jz	r0, .LBB163_21
	jmp	.LBB163_19
.LBB163_19:                             // %.preheader
	mov	r1, r3
.LBB163_20:                             // =>This Inner Loop Header: Depth=1
	mov	r2, [x0]
add	r0, -1
	mov	r4, [r3]
add	x0, 1
	rem	r2, 256
add	r1, 1
	div	r4, 256
	mul	r4, 256
	add	r4, r2
	mov	[r3], r4
	mov	r3, r1
	jnz	r0, .LBB163_20
	jmp	.LBB163_21
.LBB163_21:                             // %memcpy.exit
	mov	r0, rax
	add	r0, x1
	mov	r1, [r0]
	div	r1, 256
	mul	r1, 256
	mov	[r0], r1
.LBB163_22:
	mov	x1, [rsp]
	mov	x0, [rsp+4]
add	rsp, 8
	ret
// -- End function
// -- Begin function strnlen
strnlen:                                // @strnlen
// %bb.0:
	mov	rax, r0
	jz	r1, .LBB164_4
	jmp	.LBB164_1
.LBB164_1:
	mov	r2, r0
	add	r2, r1
	mov	r3, r0
.LBB164_2:                              // =>This Inner Loop Header: Depth=1
	mov	r4, [r3]
	rem	r4, 256
	mov	rax, r3
	jz	r4, .LBB164_4
	jmp	.LBB164_3
.LBB164_3:                              //   in Loop: Header=BB164_2 Depth=1
add	r1, -1
add	r3, 1
	mov	rax, r2
	jnz	r1, .LBB164_2
	jmp	.LBB164_4
.LBB164_4:                              // %.loopexit
	sub	rax, r0
	ret
// -- End function
// -- Begin function strnstr
strnstr:                                // @strnstr
// %bb.0:
sub	rsp, 4
	mov	[rsp], x0
	mov	r4, r1
	mov	x0, r0
	mov	r3, r4
	jz	r2, .LBB165_4
	jmp	.LBB165_1
.LBB165_1:
	mov	r0, r4
	add	r0, r2
	mov	r1, r2
	mov	r5, r4
.LBB165_2:                              // =>This Inner Loop Header: Depth=1
	mov	r6, [r5]
	rem	r6, 256
	mov	r3, r5
	jz	r6, .LBB165_4
	jmp	.LBB165_3
.LBB165_3:                              //   in Loop: Header=BB165_2 Depth=1
add	r1, -1
add	r5, 1
	mov	r3, r0
	jnz	r1, .LBB165_2
	jmp	.LBB165_4
.LBB165_4:                              // %strnlen.exit
	sub	r3, r4
	mov	r0, r3
add	r0, -2147483648
	mov	r1, r2
add	r1, -2147483648
	jl	r0, r1, .LBB165_6
	jmp	.LBB165_5
.LBB165_5:
	mov	r0, r4
	add	r0, r3
	mov	r0, [r0]
	rem	r0, 256
	mov	rax, 0
	jnz	r0, .LBB165_21
	jmp	.LBB165_6
.LBB165_6:
	mov	r0, x0
	mov	r1, r2
	mov	r2, r4
	call	memmem
	mov	r0, rax
	mov	rax, 0
	jz	r0, .LBB165_21
	jmp	.LBB165_7
.LBB165_7:
	mov	r4, r0
	mov	r1, x0
	rem	r1, 4
	sub	r4, x0
	jz	r1, .LBB165_13
	jmp	.LBB165_8
.LBB165_8:                              // %.preheader2.preheader
	mov	r1, x0
.LBB165_9:                              // %.preheader2
                                        // =>This Inner Loop Header: Depth=1
	mov	rax, r0
	je	r0, r1, .LBB165_21
	jmp	.LBB165_10
.LBB165_10:                             //   in Loop: Header=BB165_9 Depth=1
	mov	r2, [x0]
	rem	r2, 256
	mov	rax, 0
	jz	r2, .LBB165_21
	jmp	.LBB165_11
.LBB165_11:                             //   in Loop: Header=BB165_9 Depth=1
add	r1, 1
	mov	r2, r1
	rem	r2, 4
add	x0, 1
	jnz	r2, .LBB165_9
	jmp	.LBB165_12
.LBB165_12:                             // %.loopexit9.i.loopexit
	mov	r4, r0
	sub	r4, r1
.LBB165_13:                             // %.loopexit9.i
	mov	r1, r4
add	r1, -2147483648
	mov	r2, -2147483644
	jl	r1, r2, .LBB165_17
	jmp	.LBB165_14
.LBB165_14:                             // %.preheader.preheader
	mov	r2, -2139062144
	mov	r3, -2147483645
	mov	r1, r4
.LBB165_15:                             // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r4, [x0]
	mov	r5, 16843008
	sub	r5, r4
	mov	t4, r5
	mov	t5, r4
	call	__mcasm_and_255
	mov	r4, rax
	mov	r5, 16843008
	sub	r5, r4
	mov	r4, r5
	div	r4, 32768
	rem	r4, 2
	mul	r4, 32768
	mov	r6, r5
	div	r6, 128
	rem	r6, 2
	mul	r6, 128
	add	r6, r4
	mov	r4, r5
	div	r4, 8388608
	rem	r4, 2
	mul	r4, 8388608
	add	r4, r6
	div	r5, 1073741824
	div	r5, 2
	mul	r5, -2147483648
	add	r5, r4
	jne	r5, r2, .LBB165_18
	jmp	.LBB165_16
.LBB165_16:                             //   in Loop: Header=BB165_15 Depth=1
	mov	r4, r1
add	r4, -4
	mov	r5, r1
add	r5, 2147483644
add	x0, 4
	mov	r1, r4
	jg	r5, r3, .LBB165_15
	jmp	.LBB165_17
.LBB165_17:                             // %.loopexit6.i
	mov	r1, r4
	mov	rax, r0
	jz	r4, .LBB165_21
	jmp	.LBB165_18
.LBB165_18:                             // %.loopexit5.i.preheader
.LBB165_19:                             // %.loopexit5.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r2, [x0]
	rem	r2, 256
	mov	rax, 0
	jz	r2, .LBB165_21
	jmp	.LBB165_20
.LBB165_20:                             //   in Loop: Header=BB165_19 Depth=1
add	r1, -1
add	x0, 1
	mov	rax, r0
	jnz	r1, .LBB165_19
	jmp	.LBB165_21
.LBB165_21:                             // %memchr.exit
	mov	x0, [rsp]
add	rsp, 4
	ret
// -- End function
// -- Begin function strpbrk
strpbrk:                                // @strpbrk
// %bb.0:
	mov	r2, [r0]
	rem	r2, 256
	mov	rax, 0
	jz	r2, .LBB166_7
	jmp	.LBB166_1
.LBB166_1:
	mov	r3, [r1]
	rem	r3, 256
	jz	r3, .LBB166_7
	jmp	.LBB166_2
.LBB166_2:                              // %.preheader.preheader
add	r1, 1
.LBB166_3:                              // %.preheader
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB166_5 Depth 2
	mov	rax, r0
	rem	r2, 256
	mov	r0, r1
	mov	r4, r3
	jmp	.LBB166_5
.LBB166_4:                              //   in Loop: Header=BB166_5 Depth=2
	mov	r4, [r0]
	rem	r4, 256
add	r0, 1
	jz	r4, .LBB166_6
	jmp	.LBB166_5
.LBB166_5:                              //   Parent Loop BB166_3 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	rem	r4, 256
	je	r2, r4, .LBB166_7
	jmp	.LBB166_4
.LBB166_6:                              //   in Loop: Header=BB166_3 Depth=1
add	rax, 1
	mov	r2, [rax]
	rem	r2, 256
	mov	r0, rax
	mov	rax, 0
	jnz	r2, .LBB166_3
	jmp	.LBB166_7
.LBB166_7:                              // %.loopexit
	ret
// -- End function
// -- Begin function strrchr
strrchr:                                // @strrchr
// %bb.0:
	rem	r1, 256
	jz	r1, .LBB167_16
	jmp	.LBB167_1
.LBB167_1:                              // %.preheader.split.preheader
	mov	r3, r1
	mul	r3, 16843009
	mov	r2, 0
	mov	r4, -2139062144
.LBB167_2:                              // %.preheader.split
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB167_6 Depth 2
                                        //     Child Loop BB167_9 Depth 2
                                        //     Child Loop BB167_12 Depth 2
	mov	r5, r0
	rem	r5, 4
	jz	r5, .LBB167_4
	jmp	.LBB167_3
.LBB167_3:                              // %.preheader29.preheader
                                        //   in Loop: Header=BB167_2 Depth=1
	mov	r5, r0
add	r5, 1
	jmp	.LBB167_6
.LBB167_4:                              // %.loopexit9.i
                                        //   in Loop: Header=BB167_2 Depth=1
	mov	r5, [r0]
	mov	r6, 16843008
	sub	r6, r5
	mov	t4, r6
	mov	t5, r5
	call	__mcasm_and_255
	mov	r6, rax
	mov	r7, 16843008
	sub	r7, r6
	mov	r6, r7
	div	r6, 32768
	rem	r6, 2
	mul	r6, 32768
	mov	t0, r7
	div	t0, 128
	rem	t0, 2
	mul	t0, 128
	add	t0, r6
	mov	r6, r7
	div	r6, 8388608
	rem	r6, 2
	mul	r6, 8388608
	add	r6, t0
	div	r7, 1073741824
	div	r7, 2
	mul	r7, -2147483648
	add	r7, r6
	jne	r7, r4, .LBB167_11
	jmp	.LBB167_5
.LBB167_5:                              // %.preheader5.i.preheader
                                        //   in Loop: Header=BB167_2 Depth=1
	jmp	.LBB167_9
.LBB167_6:                              // %.preheader29
                                        //   Parent Loop BB167_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r6, [r0]
	rem	r6, 256
	jz	r6, .LBB167_24
	jmp	.LBB167_7
.LBB167_7:                              //   in Loop: Header=BB167_6 Depth=2
	rem	r6, 256
	je	r6, r1, .LBB167_15
	jmp	.LBB167_8
.LBB167_8:                              //   in Loop: Header=BB167_6 Depth=2
add	r0, 1
	mov	r6, r5
	rem	r6, 4
add	r5, 1
	jz	r6, .LBB167_4
	jmp	.LBB167_6
.LBB167_9:                              // %.preheader5.i
                                        //   Parent Loop BB167_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	t4, r5
	mov	t5, r3
	call	__mcasm_and_255
	mov	r6, rax
	add	r5, r3
	add	r6, r6
	sub	r5, r6
	mov	r6, 16843008
	sub	r6, r5
	mov	t4, r6
	mov	t5, r5
	call	__mcasm_and_255
	mov	r5, rax
	mov	r6, 16843008
	sub	r6, r5
	mov	r5, r6
	div	r5, 32768
	rem	r5, 2
	mul	r5, 32768
	mov	r7, r6
	div	r7, 128
	rem	r7, 2
	mul	r7, 128
	add	r7, r5
	mov	r5, r6
	div	r5, 8388608
	rem	r5, 2
	mul	r5, 8388608
	add	r5, r7
	div	r6, 1073741824
	div	r6, 2
	mul	r6, -2147483648
	add	r6, r5
	jne	r6, r4, .LBB167_11
	jmp	.LBB167_10
.LBB167_10:                             //   in Loop: Header=BB167_9 Depth=2
add	r0, 4
	mov	r5, [r0]
	mov	r6, 16843008
	sub	r6, r5
	mov	t4, r6
	mov	t5, r5
	call	__mcasm_and_255
	mov	r6, rax
	mov	r7, 16843008
	sub	r7, r6
	mov	r6, r7
	div	r6, 32768
	rem	r6, 2
	mul	r6, 32768
	mov	t0, r7
	div	t0, 128
	rem	t0, 2
	mul	t0, 128
	add	t0, r6
	mov	r6, r7
	div	r6, 8388608
	rem	r6, 2
	mul	r6, 8388608
	add	r6, t0
	div	r7, 1073741824
	div	r7, 2
	mul	r7, -2147483648
	add	r7, r6
	je	r7, r4, .LBB167_9
	jmp	.LBB167_11
.LBB167_11:                             // %.loopexit6.i.preheader
                                        //   in Loop: Header=BB167_2 Depth=1
add	r0, -1
.LBB167_12:                             // %.loopexit6.i
                                        //   Parent Loop BB167_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
add	r0, 1
	mov	r6, [r0]
	rem	r6, 256
	mov	r5, r6
	rem	r5, 256
	jz	r6, .LBB167_14
	jmp	.LBB167_13
.LBB167_13:                             // %.loopexit6.i
                                        //   in Loop: Header=BB167_12 Depth=2
	jne	r5, r1, .LBB167_12
	jmp	.LBB167_14
.LBB167_14:                             //   in Loop: Header=BB167_2 Depth=1
	jne	r5, r1, .LBB167_24
	jmp	.LBB167_15
.LBB167_15:                             // %strchr.exit
                                        //   in Loop: Header=BB167_2 Depth=1
	mov	r5, r0
add	r5, 1
	mov	r2, r0
	mov	r0, r5
	jmp	.LBB167_2
.LBB167_16:
	mov	r1, r0
	rem	r1, 4
	mov	r2, r0
	jz	r1, .LBB167_20
	jmp	.LBB167_17
.LBB167_17:                             // %.preheader2.i1.preheader
	mov	r1, r0
add	r1, 1
	mov	r2, r0
.LBB167_18:                             // %.preheader2.i1
                                        // =>This Inner Loop Header: Depth=1
	mov	r0, [r2]
	rem	r0, 256
	jz	r0, .LBB167_24
	jmp	.LBB167_19
.LBB167_19:                             //   in Loop: Header=BB167_18 Depth=1
add	r2, 1
	mov	r0, r1
	rem	r0, 4
add	r1, 1
	jnz	r0, .LBB167_18
	jmp	.LBB167_20
.LBB167_20:                             // %.loopexit4.i2.preheader
add	r2, -5
	mov	r0, -2139062144
.LBB167_21:                             // %.loopexit4.i2
                                        // =>This Inner Loop Header: Depth=1
	mov	r1, r2
add	r1, 5
	mov	r1, [r1]
	mov	r3, 16843008
	sub	r3, r1
	mov	t4, r3
	mov	t5, r1
	call	__mcasm_and_255
	mov	r1, rax
	mov	r3, 16843008
	sub	r3, r1
	mov	r1, r3
	div	r1, 32768
	rem	r1, 2
	mul	r1, 32768
	mov	r4, r3
	div	r4, 128
	rem	r4, 2
	mul	r4, 128
	add	r4, r1
	mov	r1, r3
	div	r1, 8388608
	rem	r1, 2
	mul	r1, 8388608
	add	r1, r4
	div	r3, 1073741824
	div	r3, 2
	mul	r3, -2147483648
	add	r3, r1
add	r2, 4
	je	r3, r0, .LBB167_21
	jmp	.LBB167_22
.LBB167_22:                             // %.preheader.i3.preheader
.LBB167_23:                             // %.preheader.i3
                                        // =>This Inner Loop Header: Depth=1
add	r2, 1
	mov	r0, [r2]
	rem	r0, 256
	jnz	r0, .LBB167_23
	jmp	.LBB167_24
.LBB167_24:                             // %strchr.exit4
	mov	rax, r2
	ret
// -- End function
// -- Begin function strsep
strsep:                                 // @strsep
// %bb.0:
	mov	r2, [r0]
	mov	rax, 0
	jz	r2, .LBB168_14
	jmp	.LBB168_1
.LBB168_1:
	mov	r4, [r2]
	mov	r3, r2
add	r3, 1
	rem	r4, 256
	rem	r4, 256
	mov	r5, r1
.LBB168_2:                              // =>This Inner Loop Header: Depth=1
	mov	r6, [r5]
	rem	r6, 256
	jz	r6, .LBB168_5
	jmp	.LBB168_3
.LBB168_3:                              //   in Loop: Header=BB168_2 Depth=1
	rem	r6, 256
add	r5, 1
	jne	r4, r6, .LBB168_2
	jmp	.LBB168_4
.LBB168_4:
	mov	[r0], r3
	mov	r0, [r2]
	div	r0, 256
	mul	r0, 256
	mov	[r2], r0
	mov	rax, r2
	jmp	.LBB168_14
.LBB168_5:                              // %.loopexit.i
	jz	r4, .LBB168_7
	jmp	.LBB168_6
.LBB168_6:                              // %.preheader.i.preheader
	jmp	.LBB168_8
.LBB168_7:
	mov	[r0], 0
	jmp	.LBB168_14
.LBB168_8:                              // %.preheader.i
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB168_9 Depth 2
	mov	r4, r3
	mov	r5, [r4]
add	r3, 1
	rem	r5, 256
	rem	r5, 256
	mov	r6, r1
.LBB168_9:                              //   Parent Loop BB168_8 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r7, [r6]
	rem	r7, 256
	jne	r7, r5, .LBB168_13
	jmp	.LBB168_10
.LBB168_10:
	mov	r1, 0
	jz	r5, .LBB168_12
	jmp	.LBB168_11
.LBB168_11:
	mov	r1, [r4]
	div	r1, 256
	mul	r1, 256
	mov	[r4], r1
	mov	r1, r3
.LBB168_12:
	mov	[r0], r1
	mov	rax, r2
	jmp	.LBB168_14
.LBB168_13:                             //   in Loop: Header=BB168_9 Depth=2
	rem	r7, 256
add	r6, 1
	jz	r7, .LBB168_8
	jmp	.LBB168_9
.LBB168_14:                             // %__strtok_r.exit
	ret
// -- End function
// -- Begin function strspn
strspn:                                 // @strspn
// %bb.0:
	mov	r2, [r0]
	rem	r2, 256
	mov	rax, r0
	jz	r2, .LBB169_7
	jmp	.LBB169_1
.LBB169_1:
	mov	r3, [r1]
	rem	r3, 256
	mov	rax, r0
	jz	r3, .LBB169_7
	jmp	.LBB169_2
.LBB169_2:                              // %.preheader.preheader
add	r1, 1
	mov	rax, r0
.LBB169_3:                              // %.preheader
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB169_5 Depth 2
	rem	r2, 256
	mov	r4, r1
	mov	r5, r3
	jmp	.LBB169_5
.LBB169_4:                              //   in Loop: Header=BB169_5 Depth=2
	mov	r5, [r4]
	rem	r5, 256
add	r4, 1
	jz	r5, .LBB169_7
	jmp	.LBB169_5
.LBB169_5:                              //   Parent Loop BB169_3 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	rem	r5, 256
	jne	r2, r5, .LBB169_4
	jmp	.LBB169_6
.LBB169_6:                              //   in Loop: Header=BB169_3 Depth=1
add	rax, 1
	mov	r2, [rax]
	rem	r2, 256
	jnz	r2, .LBB169_3
	jmp	.LBB169_7
.LBB169_7:                              // %.loopexit
	sub	rax, r0
	ret
// -- End function
// -- Begin function two_way_long_needle.65
two_way_long_needle.65:                 // @two_way_long_needle.65
// %bb.0:
sub	rsp, 1056
	mov	[rsp+1052], x0
	mov	[rsp+1048], x1
	mov	[rsp+1044], x2
	mov	[rsp+1040], x3
	mov	[rsp+1036], x4
	mov	[rsp+1032], x5
	mov	[rsp+1028], x6
	mov	[rsp+1024], x7
	mov	r6, 0
	mov	r4, 1
	mov	r7, r3
add	r7, -2147483648
	mov	t0, -2147483646
	mov	r5, 0
	jl	r7, t0, .LBB170_22
	jmp	.LBB170_1
.LBB170_1:                              // %.preheader31.preheader
	mov	r5, -1
	mov	t2, 0
	mov	t1, 1
	mov	t0, 1
.LBB170_2:                              // %.preheader31
                                        // =>This Inner Loop Header: Depth=1
	mov	t3, r2
	add	t3, t1
	mov	t3, [t3]
	mov	t4, r2
	add	t4, r5
	add	t4, t0
	mov	t4, [t4]
	rem	t3, 256
	rem	t4, 256
	mov	t5, t3
add	t5, -2147483648
	mov	t6, t4
add	t6, -2147483648
	jge	t5, t6, .LBB170_4
	jmp	.LBB170_3
.LBB170_3:                              //   in Loop: Header=BB170_2 Depth=1
	mov	r4, t1
	sub	r4, r5
	mov	t0, 1
	jmp	.LBB170_9
.LBB170_4:                              //   in Loop: Header=BB170_2 Depth=1
	rem	t4, 256
	rem	t3, 256
	jne	t3, t4, .LBB170_8
	jmp	.LBB170_5
.LBB170_5:                              //   in Loop: Header=BB170_2 Depth=1
	je	t0, r4, .LBB170_7
	jmp	.LBB170_6
.LBB170_6:                              //   in Loop: Header=BB170_2 Depth=1
add	t0, 1
	mov	t1, t2
	jmp	.LBB170_9
.LBB170_7:                              //   in Loop: Header=BB170_2 Depth=1
	add	t2, r4
	mov	t0, 1
	mov	t1, t2
	jmp	.LBB170_9
.LBB170_8:                              //   in Loop: Header=BB170_2 Depth=1
	mov	t1, t2
add	t1, 1
	mov	t0, 1
	mov	r5, t2
	mov	r4, 1
.LBB170_9:                              //   in Loop: Header=BB170_2 Depth=1
	mov	t2, t1
	mov	t1, t0
	add	t1, t2
	mov	t3, t1
add	t3, -2147483648
	jl	t3, r7, .LBB170_2
	jmp	.LBB170_10
.LBB170_10:                             // %.preheader30.preheader
	mov	t0, -1
	mov	t4, 0
	mov	t3, 1
	mov	t1, 1
	mov	t2, 1
.LBB170_11:                             // %.preheader30
                                        // =>This Inner Loop Header: Depth=1
	mov	t5, r2
	add	t5, t3
	mov	t5, [t5]
	mov	t6, r2
	add	t6, t0
	add	t6, t2
	mov	t6, [t6]
	rem	t5, 256
	rem	t6, 256
	mov	t7, t5
add	t7, -2147483648
	mov	rax, t6
add	rax, -2147483648
	jge	rax, t7, .LBB170_13
	jmp	.LBB170_12
.LBB170_12:                             //   in Loop: Header=BB170_11 Depth=1
	mov	t1, t3
	sub	t1, t0
	mov	t2, 1
	jmp	.LBB170_18
.LBB170_13:                             //   in Loop: Header=BB170_11 Depth=1
	rem	t6, 256
	rem	t5, 256
	jne	t5, t6, .LBB170_17
	jmp	.LBB170_14
.LBB170_14:                             //   in Loop: Header=BB170_11 Depth=1
	je	t2, t1, .LBB170_16
	jmp	.LBB170_15
.LBB170_15:                             //   in Loop: Header=BB170_11 Depth=1
add	t2, 1
	mov	t3, t4
	jmp	.LBB170_18
.LBB170_16:                             //   in Loop: Header=BB170_11 Depth=1
	add	t4, t1
	mov	t2, 1
	mov	t3, t4
	jmp	.LBB170_18
.LBB170_17:                             //   in Loop: Header=BB170_11 Depth=1
	mov	t3, t4
add	t3, 1
	mov	t2, 1
	mov	t0, t4
	mov	t1, 1
.LBB170_18:                             //   in Loop: Header=BB170_11 Depth=1
	mov	t4, t3
	mov	t3, t2
	add	t3, t4
	mov	t5, t3
add	t5, -2147483648
	jl	t5, r7, .LBB170_11
	jmp	.LBB170_19
.LBB170_19:
	mov	r7, r5
add	r7, 1
	mov	t2, t0
add	r5, -2147483647
add	t0, -2147483647
add	t2, 1
	jl	t0, r5, .LBB170_21
	jmp	.LBB170_20
.LBB170_20:
	mov	r4, t1
.LBB170_21:
	mov	t0, t2
	sub	t0, r7
	mov	r5, r7
add	r5, -2147483648
add	t2, -2147483648
	inline execute store success score r5 vm_regs if score t2 vm_regs > r5 vm_regs
	mul	r5, t0
	add	r5, r7
.LBB170_22:
	mov	r7, 1024
	jmp	.LBB170_25
.LBB170_23:
	jz	r3, .LBB170_27
	jmp	.LBB170_24
.LBB170_24:                             // %.preheader28.preheader
	mov	r6, r3
add	r6, -1
	mov	r7, -1
	mov	t0, r2
	jmp	.LBB170_26
.LBB170_25:                             // =>This Inner Loop Header: Depth=1
	mov	t0, rsp
	add	t0, r6
add	r6, 4
	mov	[t0], r3
	je	r6, r7, .LBB170_23
	jmp	.LBB170_25
.LBB170_26:                             // %.preheader28
                                        // =>This Inner Loop Header: Depth=1
	mov	t1, [t0]
	rem	t1, 256
	mul	t1, 4
	mov	t2, rsp
	add	t2, t1
	mov	[t2], r6
add	r6, -1
add	t0, 1
	jne	r6, r7, .LBB170_26
	jmp	.LBB170_27
.LBB170_27:                             // %.loopexit29
	mov	t0, r2
	mov	r6, r5
add	r6, -2147483648
	mov	t1, -2147483644
	add	t0, r4
	mov	t2, r5
	mov	r7, r2
	jl	r6, t1, .LBB170_33
	jmp	.LBB170_28
.LBB170_28:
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
	jnz	t2, .LBB170_35
	jmp	.LBB170_29
.LBB170_29:                             // %.preheader.i.preheader
	mov	t3, -2147483645
	mov	r7, r2
	mov	t1, r5
.LBB170_30:                             // %.preheader.i
                                        // =>This Inner Loop Header: Depth=1
	mov	t0, r7
	add	t0, r4
	mov	t2, [r7]
	mov	t4, [t0]
	jne	t2, t4, .LBB170_34
	jmp	.LBB170_31
.LBB170_31:                             //   in Loop: Header=BB170_30 Depth=1
	mov	t2, t1
add	t2, -4
	mov	t0, t1
add	t0, 2147483644
add	r7, 4
	mov	t1, t2
	jg	t0, t3, .LBB170_30
	jmp	.LBB170_32
.LBB170_32:                             // %.loopexit8.i.loopexit
	mov	t0, r7
	add	t0, r4
.LBB170_33:                             // %.loopexit8.i
	mov	t1, t2
	jz	t2, .LBB170_38
	jmp	.LBB170_35
.LBB170_34:                             // %.loopexit7.i.preheader.loopexit
.LBB170_35:                             // %.loopexit7.i.preheader
.LBB170_36:                             // %.loopexit7.i
                                        // =>This Inner Loop Header: Depth=1
	mov	t2, [r7]
	mov	t3, [t0]
	rem	t2, 256
	rem	t3, 256
	jne	t2, t3, .LBB170_58
	jmp	.LBB170_37
.LBB170_37:                             //   in Loop: Header=BB170_36 Depth=1
add	t1, -1
add	r7, 1
add	t0, 1
	jnz	t1, .LBB170_36
	jmp	.LBB170_38
.LBB170_38:                             // %memcmp.exit.thread
	mov	t0, r3
	div	t0, 2048
	rem	t0, 2
	mul	t0, 2048
	mov	r7, r3
	sub	r7, t0
add	r7, 2048
	mov	t0, r3
	sub	t0, r4
	mov	t1, r3
add	t1, -1
	mov	t2, 1
	sub	t2, r5
	mov	t3, r0
add	t3, -1
	mov	t4, r2
add	t4, -1
	mov	t5, 0
	mov	t6, t1
add	t6, -2147483648
	mov	t7, 0
.LBB170_39:                             // =>This Loop Header: Depth=1
                                        //     Child Loop BB170_41 Depth 2
                                        //     Child Loop BB170_52 Depth 2
                                        //     Child Loop BB170_54 Depth 2
	mov	rax, r1
	sub	rax, r3
add	rax, -2147483648
	mov	x0, t5
add	x0, -2147483648
	jle	x0, rax, .LBB170_44
	jmp	.LBB170_40
.LBB170_40:                             //   in Loop: Header=BB170_39 Depth=1
	mov	rax, r0
	add	rax, r1
	mov	x1, rax
	add	x1, r7
	mov	x2, r7
	mov	x3, rax
.LBB170_41:                             //   Parent Loop BB170_39 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	x5, [x3]
	rem	x5, 256
	mov	x4, x3
	jz	x5, .LBB170_43
	jmp	.LBB170_42
.LBB170_42:                             //   in Loop: Header=BB170_41 Depth=2
add	x2, -1
add	x3, 1
	mov	x4, x1
	jnz	x2, .LBB170_41
	jmp	.LBB170_43
.LBB170_43:                             // %strnlen.exit
                                        //   in Loop: Header=BB170_39 Depth=1
	sub	x4, rax
	add	r1, x4
	mov	x1, r1
	sub	x1, r3
add	x1, -2147483648
	mov	rax, 0
	jg	x0, x1, .LBB170_74
	jmp	.LBB170_44
.LBB170_44:                             //   in Loop: Header=BB170_39 Depth=1
	mov	rax, r0
	add	rax, t5
	mov	x0, rax
	add	x0, r3
add	x0, -1
	mov	x0, [x0]
	rem	x0, 256
	mul	x0, 4
	mov	x1, rsp
	add	x1, x0
	mov	x1, [x1]
	jz	x1, .LBB170_49
	jmp	.LBB170_45
.LBB170_45:                             //   in Loop: Header=BB170_39 Depth=1
	mov	x5, 0
	jz	t7, .LBB170_48
	jmp	.LBB170_46
.LBB170_46:                             //   in Loop: Header=BB170_39 Depth=1
	mov	t7, r4
add	t7, -2147483648
	mov	rax, x1
add	rax, -2147483648
	jge	rax, t7, .LBB170_48
	jmp	.LBB170_47
.LBB170_47:                             //   in Loop: Header=BB170_39 Depth=1
	mov	x1, t0
.LBB170_48:                             //   in Loop: Header=BB170_39 Depth=1
	add	t5, x1
	mov	t7, x5
	jmp	.LBB170_39
.LBB170_49:                             //   in Loop: Header=BB170_39 Depth=1
	mov	x1, r5
	sub	x1, t7
	mov	x0, t7
add	x0, -2147483648
	inline execute store success score x2 vm_regs if score r6 vm_regs > x0 vm_regs
	mul	x2, x1
	add	x2, t7
	mov	x1, x2
add	x1, -2147483648
	jge	x1, t6, .LBB170_51
	jmp	.LBB170_50
.LBB170_50:                             // %.preheader.preheader
                                        //   in Loop: Header=BB170_39 Depth=1
	mov	x1, t2
	add	x1, x2
	mov	x3, t1
	sub	x3, x2
	mov	x4, r2
	add	x4, x2
	add	x2, t5
	add	x2, r0
	jmp	.LBB170_52
.LBB170_51:                             // %.loopexit
                                        //   in Loop: Header=BB170_39 Depth=1
	mov	x1, t7
	sub	x1, r5
	inline execute store success score x2 vm_regs if score x0 vm_regs < r6 vm_regs
	mul	x2, x1
	add	x2, r5
	mov	x1, t3
	add	x1, t5
	mov	x3, r5
	jmp	.LBB170_54
.LBB170_52:                             // %.preheader
                                        //   Parent Loop BB170_39 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	x6, [x4]
	mov	x7, [x2]
	rem	x6, 256
	rem	x7, 256
	mov	x5, 0
	jne	x6, x7, .LBB170_48
	jmp	.LBB170_53
.LBB170_53:                             //   in Loop: Header=BB170_52 Depth=2
add	x1, 1
add	x3, -1
add	x4, 1
add	x2, 1
	jz	x3, .LBB170_51
	jmp	.LBB170_52
.LBB170_54:                             //   Parent Loop BB170_39 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	x4, x3
add	x4, -2147483648
	jge	x0, x4, .LBB170_57
	jmp	.LBB170_55
.LBB170_55:                             //   in Loop: Header=BB170_54 Depth=2
	mov	x4, x3
	mov	x5, t4
	add	x5, x3
	mov	x5, [x5]
	add	x3, x1
	mov	x6, [x3]
add	x4, -1
	rem	x5, 256
	rem	x6, 256
	mov	x3, x4
	je	x5, x6, .LBB170_54
	jmp	.LBB170_56
.LBB170_56:                             // %._crit_edge
                                        //   in Loop: Header=BB170_39 Depth=1
add	x4, 1
	mov	x2, x4
.LBB170_57:                             //   in Loop: Header=BB170_39 Depth=1
add	t7, -2147483647
add	x2, -2147483648
	mov	x1, r4
	mov	x5, t0
	jl	x2, t7, .LBB170_74
	jmp	.LBB170_48
.LBB170_58:                             // %memcmp.exit
	mov	r7, r3
	sub	r7, r5
	mov	t0, r5
	sub	t0, r7
	mov	r4, r7
add	r4, -2147483648
	inline execute store success score r4 vm_regs if score r6 vm_regs > r4 vm_regs
	mul	r4, t0
	add	r4, r7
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
	sub	t1, r5
	mov	t2, r2
	add	t2, r5
	mov	t3, r0
	add	t3, r5
	mov	t4, r0
add	t4, -1
add	r2, -1
	mov	t5, 0
add	t0, -2147483648
.LBB170_59:                             // =>This Loop Header: Depth=1
                                        //     Child Loop BB170_61 Depth 2
                                        //     Child Loop BB170_68 Depth 2
                                        //     Child Loop BB170_71 Depth 2
	mov	t7, r1
	sub	t7, r3
add	t7, -2147483648
	mov	t6, t5
add	t6, -2147483648
	jle	t6, t7, .LBB170_64
	jmp	.LBB170_60
.LBB170_60:                             //   in Loop: Header=BB170_59 Depth=1
	mov	t7, r0
	add	t7, r1
	mov	rax, t7
	add	rax, r7
	mov	x0, r7
	mov	x1, t7
.LBB170_61:                             //   Parent Loop BB170_59 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	x3, [x1]
	rem	x3, 256
	mov	x2, x1
	jz	x3, .LBB170_63
	jmp	.LBB170_62
.LBB170_62:                             //   in Loop: Header=BB170_61 Depth=2
add	x0, -1
add	x1, 1
	mov	x2, rax
	jnz	x0, .LBB170_61
	jmp	.LBB170_63
.LBB170_63:                             // %strnlen.exit21
                                        //   in Loop: Header=BB170_59 Depth=1
	sub	x2, t7
	add	r1, x2
	mov	t7, r1
	sub	t7, r3
add	t7, -2147483648
	mov	rax, 0
	jg	t6, t7, .LBB170_74
	jmp	.LBB170_64
.LBB170_64:                             //   in Loop: Header=BB170_59 Depth=1
	mov	rax, r0
	add	rax, t5
	mov	t6, rax
	add	t6, r3
add	t6, -1
	mov	t6, [t6]
	rem	t6, 256
	mul	t6, 4
	mov	t7, rsp
	add	t7, t6
	mov	t6, [t7]
	jnz	t6, .LBB170_67
	jmp	.LBB170_65
.LBB170_65:                             //   in Loop: Header=BB170_59 Depth=1
	jle	t0, r6, .LBB170_70
	jmp	.LBB170_66
.LBB170_66:                             // %.preheader25.preheader
                                        //   in Loop: Header=BB170_59 Depth=1
	mov	t7, t3
	add	t7, t5
	mov	t6, 0
	jmp	.LBB170_68
.LBB170_67:                             //   in Loop: Header=BB170_59 Depth=1
	add	t5, t6
	jmp	.LBB170_59
.LBB170_68:                             // %.preheader25
                                        //   Parent Loop BB170_59 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	x0, t2
	add	x0, t6
	mov	x0, [x0]
	mov	x1, t7
	add	x1, t6
	mov	x1, [x1]
	rem	x0, 256
	rem	x1, 256
	jne	x0, x1, .LBB170_73
	jmp	.LBB170_69
.LBB170_69:                             //   in Loop: Header=BB170_68 Depth=2
add	t6, 1
	jne	t1, t6, .LBB170_68
	jmp	.LBB170_70
.LBB170_70:                             // %.loopexit26.preheader
                                        //   in Loop: Header=BB170_59 Depth=1
	mov	t7, t4
	add	t7, t5
	mov	x0, r5
.LBB170_71:                             // %.loopexit26
                                        //   Parent Loop BB170_59 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	jz	x0, .LBB170_74
	jmp	.LBB170_72
.LBB170_72:                             //   in Loop: Header=BB170_71 Depth=2
	mov	t6, x0
	mov	x1, r2
	add	x1, x0
	mov	x1, [x1]
	add	x0, t7
	mov	x2, [x0]
add	t6, -1
	rem	x1, 256
	rem	x2, 256
	mov	x0, t6
	mov	t6, r4
	je	x1, x2, .LBB170_71
	jmp	.LBB170_73
.LBB170_73:                             // %.loopexit24
                                        //   in Loop: Header=BB170_59 Depth=1
	add	t5, t6
add	t5, 1
	jmp	.LBB170_59
.LBB170_74:                             // %.loopexit22
	mov	x7, [rsp+1024]
	mov	x6, [rsp+1028]
	mov	x5, [rsp+1032]
	mov	x4, [rsp+1036]
	mov	x3, [rsp+1040]
	mov	x2, [rsp+1044]
	mov	x1, [rsp+1048]
	mov	x0, [rsp+1052]
add	rsp, 1056
	ret
// -- End function
// -- Begin function strstr
strstr:                                 // @strstr
// %bb.0:
sub	rsp, 64
	mov	r2, r1
	mov	r1, [r2]
	rem	r1, 256
	mov	rax, r0
	jz	r1, .LBB171_91
	jmp	.LBB171_1
.LBB171_1:
	mov	r6, r2
add	r6, 1
	mov	r3, [r6]
	rem	r3, 256
	jnz	r3, .LBB171_15
	jmp	.LBB171_2
.LBB171_2:
	mov	r2, r0
	rem	r2, 4
	rem	r1, 256
	jz	r2, .LBB171_4
	jmp	.LBB171_3
.LBB171_3:                              // %.preheader.preheader
	mov	r2, r0
add	r2, 1
	jmp	.LBB171_6
.LBB171_4:                              // %.loopexit9.i
	mov	r3, [r0]
	mov	r4, 16843008
	mov	r2, 16843008
	sub	r2, r3
	mov	t4, r2
	mov	t5, r3
	call	__mcasm_and_255
	mov	r2, rax
	sub	r4, r2
	mov	r2, r4
	div	r2, 32768
	rem	r2, 2
	mul	r2, 32768
	mov	r5, r4
	div	r5, 128
	rem	r5, 2
	mul	r5, 128
	add	r5, r2
	mov	r2, r4
	div	r2, 8388608
	rem	r2, 2
	mul	r2, 8388608
	add	r2, r5
	div	r4, 1073741824
	div	r4, 2
	mul	r4, -2147483648
	add	r4, r2
	mov	r2, -2139062144
	jne	r4, r2, .LBB171_11
	jmp	.LBB171_5
.LBB171_5:                              // %.preheader5.i.preheader
	mov	r4, r1
	mul	r4, 16843009
	jmp	.LBB171_9
.LBB171_6:                              // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r3, [r0]
	rem	r3, 256
	mov	rax, 0
	jz	r3, .LBB171_91
	jmp	.LBB171_7
.LBB171_7:                              //   in Loop: Header=BB171_6 Depth=1
	rem	r3, 256
	mov	rax, r0
	je	r3, r1, .LBB171_91
	jmp	.LBB171_8
.LBB171_8:                              //   in Loop: Header=BB171_6 Depth=1
add	r0, 1
	mov	r3, r2
	rem	r3, 4
add	r2, 1
	jz	r3, .LBB171_4
	jmp	.LBB171_6
.LBB171_9:                              // %.preheader5.i
                                        // =>This Inner Loop Header: Depth=1
	mov	t4, r3
	mov	t5, r4
	call	__mcasm_and_255
	mov	r5, rax
	add	r3, r4
	add	r5, r5
	sub	r3, r5
	mov	r5, 16843008
	sub	r5, r3
	mov	t4, r5
	mov	t5, r3
	call	__mcasm_and_255
	mov	r3, rax
	mov	r5, 16843008
	sub	r5, r3
	mov	r3, r5
	div	r3, 32768
	rem	r3, 2
	mul	r3, 32768
	mov	r6, r5
	div	r6, 128
	rem	r6, 2
	mul	r6, 128
	add	r6, r3
	mov	r3, r5
	div	r3, 8388608
	rem	r3, 2
	mul	r3, 8388608
	add	r3, r6
	div	r5, 1073741824
	div	r5, 2
	mul	r5, -2147483648
	add	r5, r3
	jne	r5, r2, .LBB171_11
	jmp	.LBB171_10
.LBB171_10:                             //   in Loop: Header=BB171_9 Depth=1
add	r0, 4
	mov	r3, [r0]
	mov	r5, 16843008
	sub	r5, r3
	mov	t4, r5
	mov	t5, r3
	call	__mcasm_and_255
	mov	r5, rax
	mov	r6, 16843008
	sub	r6, r5
	mov	r5, r6
	div	r5, 32768
	rem	r5, 2
	mul	r5, 32768
	mov	r7, r6
	div	r7, 128
	rem	r7, 2
	mul	r7, 128
	add	r7, r5
	mov	r5, r6
	div	r5, 8388608
	rem	r5, 2
	mul	r5, 8388608
	add	r5, r7
	div	r6, 1073741824
	div	r6, 2
	mul	r6, -2147483648
	add	r6, r5
	je	r6, r2, .LBB171_9
	jmp	.LBB171_11
.LBB171_11:                             // %.loopexit6.i.preheader
add	r0, -1
.LBB171_12:                             // %.loopexit6.i
                                        // =>This Inner Loop Header: Depth=1
add	r0, 1
	mov	r3, [r0]
	rem	r3, 256
	mov	r2, r3
	rem	r2, 256
	jz	r3, .LBB171_14
	jmp	.LBB171_13
.LBB171_13:                             // %.loopexit6.i
                                        //   in Loop: Header=BB171_12 Depth=1
	jne	r2, r1, .LBB171_12
	jmp	.LBB171_14
.LBB171_14:
	inline execute store success score rax vm_regs if score r2 vm_regs = r1 vm_regs
	mul	rax, r0
	jmp	.LBB171_91
.LBB171_15:
	mov	r4, r2
add	r4, 2
	mov	r4, [r4]
	rem	r4, 256
	jnz	r4, .LBB171_21
	jmp	.LBB171_16
.LBB171_16:
	mov	r2, [r0]
	rem	r2, 256
	mov	rax, 0
	jz	r2, .LBB171_91
	jmp	.LBB171_17
.LBB171_17:                             // %.preheader24.preheader
	rem	r1, 256
	mul	r1, 65536
	rem	r3, 256
	add	r3, r1
add	r0, -2
	mov	r1, 0
	mov	r4, r0
.LBB171_18:                             // %.preheader24
                                        // =>This Inner Loop Header: Depth=1
	rem	r2, 256
	mul	r1, 65536
	add	r1, r2
add	r4, 1
	je	r3, r1, .LBB171_20
	jmp	.LBB171_19
.LBB171_19:                             // %.preheader24
                                        //   in Loop: Header=BB171_18 Depth=1
add	r0, 3
	mov	r2, [r0]
	rem	r2, 256
	mov	r5, r2
	rem	r5, 256
	mov	r0, r4
	jnz	r5, .LBB171_18
	jmp	.LBB171_20
.LBB171_20:
	inline execute store success score rax vm_regs if score r3 vm_regs = r1 vm_regs
	mul	rax, r4
	jmp	.LBB171_91
.LBB171_21:
	mov	r5, r2
add	r5, 3
	mov	r5, [r5]
	rem	r5, 256
	jnz	r5, .LBB171_27
	jmp	.LBB171_22
.LBB171_22:
	mov	r2, [r0]
	rem	r2, 256
	mov	rax, 0
	jz	r2, .LBB171_91
	jmp	.LBB171_23
.LBB171_23:                             // %.preheader25.preheader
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
.LBB171_24:                             // %.preheader25
                                        // =>This Inner Loop Header: Depth=1
	rem	r2, 256
	add	r1, r2
	mul	r1, 256
add	r3, 1
	je	r4, r1, .LBB171_26
	jmp	.LBB171_25
.LBB171_25:                             // %.preheader25
                                        //   in Loop: Header=BB171_24 Depth=1
add	r0, 4
	mov	r2, [r0]
	rem	r2, 256
	mov	r5, r2
	rem	r5, 256
	mov	r0, r3
	jnz	r5, .LBB171_24
	jmp	.LBB171_26
.LBB171_26:
	inline execute store success score rax vm_regs if score r4 vm_regs = r1 vm_regs
	mul	rax, r3
	jmp	.LBB171_91
.LBB171_27:
	mov	r7, r2
add	r7, 4
	mov	r7, [r7]
	rem	r7, 256
	jnz	r7, .LBB171_33
	jmp	.LBB171_28
.LBB171_28:
	mov	r2, [r0]
	rem	r2, 256
	mov	rax, 0
	jz	r2, .LBB171_91
	jmp	.LBB171_29
.LBB171_29:                             // %.preheader26.preheader
	mul	r1, 16777216
	rem	r3, 256
	mul	r3, 65536
	add	r3, r1
	rem	r4, 256
	mul	r4, 256
	add	r4, r3
	rem	r5, 256
	add	r5, r4
add	r0, -4
	mov	r1, 0
.LBB171_30:                             // %.preheader26
                                        // =>This Inner Loop Header: Depth=1
	rem	r2, 256
	mul	r1, 256
	add	r1, r2
	mov	r2, r0
add	r2, 5
	mov	r2, [r2]
	rem	r2, 256
add	r0, 1
	jz	r2, .LBB171_32
	jmp	.LBB171_31
.LBB171_31:                             // %.preheader26
                                        //   in Loop: Header=BB171_30 Depth=1
	jne	r5, r1, .LBB171_30
	jmp	.LBB171_32
.LBB171_32:
	inline execute store success score rax vm_regs if score r5 vm_regs = r1 vm_regs
	mul	rax, r0
	jmp	.LBB171_91
.LBB171_33:
	mov	r3, r2
	rem	r3, 4
	mov	r1, r2
	jz	r3, .LBB171_37
	jmp	.LBB171_34
.LBB171_34:                             // %.preheader1.i.preheader
	mov	r3, r2
	mov	r1, r6
	jmp	.LBB171_36
.LBB171_35:                             //   in Loop: Header=BB171_36 Depth=1
	mov	r4, [r1]
	rem	r4, 256
add	r1, 1
	jz	r4, .LBB171_41
	jmp	.LBB171_36
.LBB171_36:                             // %.preheader1.i
                                        // =>This Inner Loop Header: Depth=1
add	r3, 1
	mov	r4, r3
	rem	r4, 4
	jnz	r4, .LBB171_35
	jmp	.LBB171_37
.LBB171_37:                             // %.loopexit.i.preheader
	mov	r4, r1
add	r4, -1
	mov	r5, -2139062144
.LBB171_38:                             // %.loopexit.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r3, [r1]
	mov	r6, 16843008
	sub	r6, r3
	mov	t4, r6
	mov	t5, r3
	call	__mcasm_and_255
	mov	r3, rax
	mov	r6, 16843008
	sub	r6, r3
	mov	r3, r4
	mov	r7, r6
	div	r7, 32768
	rem	r7, 2
	mul	r7, 32768
	mov	t0, r6
	div	t0, 128
	rem	t0, 2
	mul	t0, 128
	add	t0, r7
	mov	r7, r6
	div	r7, 8388608
	rem	r7, 2
	mul	r7, 8388608
	add	r7, t0
	div	r6, 1073741824
	div	r6, 2
	mul	r6, -2147483648
	add	r6, r7
add	r1, 4
add	r4, 4
	je	r6, r5, .LBB171_38
	jmp	.LBB171_39
.LBB171_39:                             // %.preheader.i14.preheader
	mov	r4, -4
.LBB171_40:                             // %.preheader.i14
                                        // =>This Inner Loop Header: Depth=1
	mov	r5, r1
	add	r5, r4
	mov	r5, [r5]
	rem	r5, 256
add	r3, 1
add	r4, 1
	jnz	r5, .LBB171_40
	jmp	.LBB171_41
.LBB171_41:                             // %strlen.exit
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
.LBB171_42:                             // =>This Inner Loop Header: Depth=1
	mov	r6, r0
	add	r6, r5
	mov	r7, [r6]
	rem	r7, 256
	jz	r7, .LBB171_44
	jmp	.LBB171_43
.LBB171_43:                             //   in Loop: Header=BB171_42 Depth=1
add	r5, 1
	je	r4, r5, .LBB171_45
	jmp	.LBB171_42
.LBB171_44:                             // %.strnlen.exit_crit_edge
	mov	r1, r6
.LBB171_45:                             // %strnlen.exit
	sub	r1, r0
	mov	r5, r1
add	r5, -2147483648
	mov	r4, r3
add	r4, -2147483648
	mov	rax, 0
	jl	r5, r4, .LBB171_91
	jmp	.LBB171_46
.LBB171_46:
	mov	r5, -2147483394
	jg	r4, r5, .LBB171_90
	jmp	.LBB171_47
.LBB171_47:
	add	r1, r0
	mov	r5, r3
	mov	r6, rsp
add	r5, 1
	mov	t0, r6
	rem	t0, 4
	mov	r7, 64
	jz	t0, .LBB171_52
	jmp	.LBB171_48
.LBB171_48:
	mov	t0, rsp
	mov	r6, rsp
add	r6, 1
	mov	r7, [rsp]
	rem	t0, 4
	div	r7, 256
	mul	r7, 256
	add	r7, r5
	mov	[rsp], r7
	mov	t1, 3
	mov	r7, 63
	je	t0, t1, .LBB171_52
	jmp	.LBB171_49
.LBB171_49:
	mov	r6, rsp
add	r6, 2
	mov	r7, rsp
add	r7, 1
	mov	t1, [r7]
	div	t1, 256
	mul	t1, 256
	add	t1, r5
	mov	[r7], t1
	mov	t1, 2
	mov	r7, 62
	je	t0, t1, .LBB171_52
	jmp	.LBB171_50
.LBB171_50:
	mov	r6, rsp
add	r6, 3
	mov	r7, rsp
add	r7, 2
	mov	t1, [r7]
	div	t1, 256
	mul	t1, 256
	add	t1, r5
	mov	[r7], t1
	mov	t1, 1
	mov	r7, 61
	je	t0, t1, .LBB171_52
	jmp	.LBB171_51
.LBB171_51:
	mov	r6, rsp
add	r6, 4
	mov	r7, rsp
add	r7, 3
	mov	t0, [r7]
	div	t0, 256
	mul	t0, 256
	add	t0, r5
	mov	[r7], t0
	mov	r7, 60
.LBB171_52:                             // %.preheader.i17.preheader
	sub	r1, r3
	mov	t0, r5
	mul	t0, 16843009
	mov	t1, -2147483633
	jmp	.LBB171_55
.LBB171_53:
	mov	t1, r7
add	t1, 16
	mov	t2, 20
	jl	t1, t2, .LBB171_57
	jmp	.LBB171_54
.LBB171_54:                             // %.preheader194.preheader
	mov	t1, -2147483645
	mov	t2, r7
	jmp	.LBB171_56
.LBB171_55:                             // %.preheader.i17
                                        // =>This Inner Loop Header: Depth=1
	mov	t2, r7
	mov	t3, r6
add	t3, 4
	mov	[r6], t0
	mov	t4, r6
add	t4, 8
	mov	[t3], t0
	mov	t3, r6
add	t3, 12
	mov	[t4], t0
add	r6, 16
	mov	[t3], t0
add	t2, 2147483632
add	r7, -16
	jg	t2, t1, .LBB171_55
	jmp	.LBB171_53
.LBB171_56:                             // %.preheader194
                                        // =>This Inner Loop Header: Depth=1
	mov	[r6], t0
add	r7, -4
	mov	t3, t2
add	t3, 2147483644
add	r6, 4
	mov	t2, r7
	jg	t3, t1, .LBB171_56
	jmp	.LBB171_57
.LBB171_57:                             // %.loopexit5.i
	jz	r7, .LBB171_60
	jmp	.LBB171_58
.LBB171_58:
	mov	t0, r6
.LBB171_59:                             // =>This Inner Loop Header: Depth=1
	mov	t1, [r6]
add	r7, -1
add	t0, 1
	div	t1, 256
	mul	t1, 256
	add	t1, r5
	mov	[r6], t1
	mov	r6, t0
	jnz	r7, .LBB171_59
	jmp	.LBB171_60
.LBB171_60:                             // %memset.exit
	jz	r3, .LBB171_63
	jmp	.LBB171_61
.LBB171_61:                             // %.preheader30.preheader
	mov	r5, r2
	mov	r6, r3
.LBB171_62:                             // %.preheader30
                                        // =>This Inner Loop Header: Depth=1
	mov	r7, [r5]
	rem	r7, 256
	rem	r7, 64
	mov	t0, rsp
	add	t0, r7
	mov	r7, [t0]
	div	r7, 256
	mul	r7, 256
	add	r7, r6
	mov	[t0], r7
add	r6, -1
add	r5, 1
	jnz	r6, .LBB171_62
	jmp	.LBB171_63
.LBB171_63:                             // %.loopexit31
	mov	r5, 2047
	mov	r6, -2147483644
	mov	r7, -2147483645
.LBB171_64:                             // =>This Loop Header: Depth=1
                                        //     Child Loop BB171_73 Depth 2
                                        //       Child Loop BB171_75 Depth 3
                                        //       Child Loop BB171_80 Depth 3
                                        //     Child Loop BB171_69 Depth 2
                                        //       Child Loop BB171_70 Depth 3
                                        //     Child Loop BB171_86 Depth 2
add	r0, -1
	mov	t0, r0
	add	t0, r3
	mov	t0, [t0]
	rem	t0, 256
	rem	t0, 64
	mov	t1, rsp
	add	t1, t0
	mov	rax, [t1]
	rem	rax, 256
	add	rax, r0
	mov	t0, rax
add	t0, -2147483648
	mov	r0, r1
add	r0, -2147483648
	jg	t0, r0, .LBB171_83
	jmp	.LBB171_65
.LBB171_65:                             // %.preheader27
                                        //   in Loop: Header=BB171_64 Depth=1
	jl	r4, r6, .LBB171_67
	jmp	.LBB171_66
.LBB171_66:                             // %.preheader27.split.preheader
                                        //   in Loop: Header=BB171_64 Depth=1
	jmp	.LBB171_73
.LBB171_67:                             // %.preheader27.split.us
                                        //   in Loop: Header=BB171_64 Depth=1
	jz	r3, .LBB171_89
	jmp	.LBB171_68
.LBB171_68:                             // %.loopexit8.i.us.preheader
                                        //   in Loop: Header=BB171_64 Depth=1
.LBB171_69:                             // %.loopexit8.i.us
                                        //   Parent Loop BB171_64 Depth=1
                                        // =>  This Loop Header: Depth=2
                                        //       Child Loop BB171_70 Depth 3
	mov	t0, 0
.LBB171_70:                             //   Parent Loop BB171_64 Depth=1
                                        //     Parent Loop BB171_69 Depth=2
                                        // =>    This Inner Loop Header: Depth=3
	mov	t1, r2
	add	t1, t0
	mov	t2, rax
	add	t2, t0
	mov	t2, [t2]
	mov	t1, [t1]
	rem	t2, 256
	rem	t1, 256
	je	t2, t1, .LBB171_72
	jmp	.LBB171_71
.LBB171_71:                             // %memcmp.exit.us
                                        //   in Loop: Header=BB171_69 Depth=2
	mov	t0, rax
	add	t0, r3
	mov	t0, [t0]
	rem	t0, 256
	rem	t0, 64
	mov	t1, rsp
	add	t1, t0
	mov	t0, [t1]
	rem	t0, 256
	add	rax, t0
	mov	t0, rax
add	t0, -2147483648
	jg	t0, r0, .LBB171_83
	jmp	.LBB171_69
.LBB171_72:                             //   in Loop: Header=BB171_70 Depth=3
add	t0, 1
	je	r3, t0, .LBB171_89
	jmp	.LBB171_70
.LBB171_73:                             // %.preheader27.split
                                        //   Parent Loop BB171_64 Depth=1
                                        // =>  This Loop Header: Depth=2
                                        //       Child Loop BB171_75 Depth 3
                                        //       Child Loop BB171_80 Depth 3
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
	mov	t0, r3
	mov	t1, r2
	mov	t2, rax
	jnz	t3, .LBB171_79
	jmp	.LBB171_74
.LBB171_74:                             // %.preheader.i20.preheader
                                        //   in Loop: Header=BB171_73 Depth=2
	mov	t3, 0
	mov	t4, r3
.LBB171_75:                             // %.preheader.i20
                                        //   Parent Loop BB171_64 Depth=1
                                        //     Parent Loop BB171_73 Depth=2
                                        // =>    This Inner Loop Header: Depth=3
	mov	t1, r2
	add	t1, t3
	mov	t2, rax
	add	t2, t3
	mov	t0, [t2]
	mov	t5, [t1]
	jne	t0, t5, .LBB171_78
	jmp	.LBB171_76
.LBB171_76:                             //   in Loop: Header=BB171_75 Depth=3
	mov	t0, t4
add	t0, -4
	mov	t1, t4
add	t1, 2147483644
add	t3, 4
	mov	t4, t0
	jg	t1, r7, .LBB171_75
	jmp	.LBB171_77
.LBB171_77:                             // %.loopexit8.i.loopexit
                                        //   in Loop: Header=BB171_73 Depth=2
	mov	t1, r2
	add	t1, t3
	add	t3, rax
	mov	t2, t3
	jz	t0, .LBB171_89
	jmp	.LBB171_79
.LBB171_78:                             // %.loopexit7.i18.preheader.loopexit
                                        //   in Loop: Header=BB171_73 Depth=2
	mov	t0, t4
.LBB171_79:                             // %.loopexit7.i18.preheader
                                        //   in Loop: Header=BB171_73 Depth=2
.LBB171_80:                             // %.loopexit7.i18
                                        //   Parent Loop BB171_64 Depth=1
                                        //     Parent Loop BB171_73 Depth=2
                                        // =>    This Inner Loop Header: Depth=3
	mov	t3, [t2]
	mov	t4, [t1]
	rem	t3, 256
	rem	t4, 256
	jne	t3, t4, .LBB171_82
	jmp	.LBB171_81
.LBB171_81:                             //   in Loop: Header=BB171_80 Depth=3
add	t0, -1
add	t2, 1
add	t1, 1
	jz	t0, .LBB171_89
	jmp	.LBB171_80
.LBB171_82:                             // %memcmp.exit
                                        //   in Loop: Header=BB171_73 Depth=2
	mov	t0, rax
	add	t0, r3
	mov	t0, [t0]
	rem	t0, 256
	rem	t0, 64
	mov	t1, rsp
	add	t1, t0
	mov	t0, [t1]
	rem	t0, 256
	add	rax, t0
	mov	t0, rax
add	t0, -2147483648
	jle	t0, r0, .LBB171_73
	jmp	.LBB171_83
.LBB171_83:                             // %.loopexit
                                        //   in Loop: Header=BB171_64 Depth=1
	mov	t0, r1
	add	t0, r3
	mov	t1, [t0]
	mov	r0, rax
	rem	t1, 256
	mov	rax, 0
	jz	t1, .LBB171_89
	jmp	.LBB171_84
.LBB171_84:                             //   in Loop: Header=BB171_64 Depth=1
	mov	t1, t0
add	t1, 2048
	mov	t2, 0
	jmp	.LBB171_86
.LBB171_85:                             // %thread-pre-split
                                        //   in Loop: Header=BB171_86 Depth=2
	mov	t3, t0
	add	t3, t2
add	t3, 1
	mov	t3, [t3]
	rem	t3, 256
add	t2, 1
	jz	t3, .LBB171_87
	jmp	.LBB171_86
.LBB171_86:                             //   Parent Loop BB171_64 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	je	t2, r5, .LBB171_88
	jmp	.LBB171_85
.LBB171_87:                             // %thread-pre-split.strnlen.exit22_crit_edge
                                        //   in Loop: Header=BB171_64 Depth=1
	add	t2, t0
	mov	t1, t2
.LBB171_88:                             // %strnlen.exit22
                                        //   in Loop: Header=BB171_64 Depth=1
	sub	t1, t0
	add	r1, t1
	mov	t0, r1
add	t0, -2147483648
	mov	t1, r0
add	t1, -2147483648
	mov	rax, 0
	jle	t1, t0, .LBB171_64
	jmp	.LBB171_89
.LBB171_89:                             // %memcmp.exit.thread
	jmp	.LBB171_91
.LBB171_90:
	call	two_way_long_needle.65
.LBB171_91:                             // %strchr.exit
add	rsp, 64
	ret
// -- End function
// -- Begin function strtok
strtok:                                 // @strtok
// %bb.0:
	jnz	r0, .LBB172_2
	jmp	.LBB172_1
.LBB172_1:
	mov	r0, mcasm_static_0862a8094393a742d9b41d995a13458e
	mov	r0, [r0]
	mov	rax, 0
	jz	r0, .LBB172_14
	jmp	.LBB172_2
.LBB172_2:                              // %.preheader7.i.preheader
.LBB172_3:                              // %.preheader7.i
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB172_4 Depth 2
	mov	r2, r0
	mov	r4, [r2]
add	r0, 1
	rem	r4, 256
	rem	r4, 256
	mov	r3, r1
.LBB172_4:                              //   Parent Loop BB172_3 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r5, [r3]
	rem	r5, 256
	jz	r5, .LBB172_6
	jmp	.LBB172_5
.LBB172_5:                              //   in Loop: Header=BB172_4 Depth=2
	rem	r5, 256
add	r3, 1
	je	r4, r5, .LBB172_3
	jmp	.LBB172_4
.LBB172_6:                              // %.loopexit.i
	mov	r3, 0
	mov	rax, 0
	jz	r4, .LBB172_13
	jmp	.LBB172_7
.LBB172_7:                              // %.preheader.i.preheader
.LBB172_8:                              // %.preheader.i
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB172_9 Depth 2
	mov	r4, r0
	mov	r5, [r4]
add	r0, 1
	rem	r5, 256
	rem	r5, 256
	mov	r6, r1
.LBB172_9:                              //   Parent Loop BB172_8 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r7, [r6]
	rem	r7, 256
	jne	r7, r5, .LBB172_12
	jmp	.LBB172_10
.LBB172_10:
	mov	rax, r2
	jz	r5, .LBB172_13
	jmp	.LBB172_11
.LBB172_11:
	mov	r1, [r4]
	div	r1, 256
	mul	r1, 256
	mov	[r4], r1
	mov	r3, r0
	mov	rax, r2
	jmp	.LBB172_13
.LBB172_12:                             //   in Loop: Header=BB172_9 Depth=2
	rem	r7, 256
add	r6, 1
	jz	r7, .LBB172_8
	jmp	.LBB172_9
.LBB172_13:                             // %__strtok_r.exit.sink.split
	mov	r0, mcasm_static_0862a8094393a742d9b41d995a13458e
	mov	[r0], r3
.LBB172_14:                             // %__strtok_r.exit
	ret
// -- End function
// -- Begin function __strtok_r
__strtok_r:                             // @__strtok_r
// %bb.0:
	jnz	r0, .LBB173_2
	jmp	.LBB173_1
.LBB173_1:
	mov	r0, [r2]
	mov	rax, 0
	jz	r0, .LBB173_20
	jmp	.LBB173_2
.LBB173_2:
	jz	r3, .LBB173_4
	jmp	.LBB173_3
.LBB173_3:                              // %.preheader7.preheader
	mov	r3, r0
	jmp	.LBB173_7
.LBB173_4:
	mov	r4, [r0]
	mov	r3, r0
	rem	r4, 256
add	r3, 1
	mov	r5, r4
	rem	r5, 256
	mov	r6, r1
.LBB173_5:                              // =>This Inner Loop Header: Depth=1
	mov	r7, [r6]
	rem	r7, 256
	jz	r7, .LBB173_11
	jmp	.LBB173_6
.LBB173_6:                              //   in Loop: Header=BB173_5 Depth=1
	rem	r7, 256
add	r6, 1
	je	r5, r7, .LBB173_10
	jmp	.LBB173_5
.LBB173_7:                              // %.preheader7
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB173_8 Depth 2
	mov	r0, r3
	mov	r4, [r0]
	rem	r4, 256
add	r3, 1
	mov	r5, r4
	rem	r5, 256
	mov	r6, r1
.LBB173_8:                              //   Parent Loop BB173_7 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r7, [r6]
	rem	r7, 256
	jz	r7, .LBB173_11
	jmp	.LBB173_9
.LBB173_9:                              //   in Loop: Header=BB173_8 Depth=2
	rem	r7, 256
add	r6, 1
	je	r5, r7, .LBB173_7
	jmp	.LBB173_8
.LBB173_10:
	mov	[r2], r3
	mov	r1, [r0]
	div	r1, 256
	mul	r1, 256
	mov	[r0], r1
	mov	rax, r0
	jmp	.LBB173_20
.LBB173_11:                             // %.loopexit
	rem	r4, 256
	jz	r4, .LBB173_13
	jmp	.LBB173_12
.LBB173_12:                             // %.preheader.preheader
	jmp	.LBB173_14
.LBB173_13:
	mov	[r2], 0
	mov	rax, 0
	jmp	.LBB173_20
.LBB173_14:                             // %.preheader
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB173_15 Depth 2
	mov	r4, r3
	mov	r5, [r4]
add	r3, 1
	rem	r5, 256
	rem	r5, 256
	mov	r6, r1
.LBB173_15:                             //   Parent Loop BB173_14 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r7, [r6]
	rem	r7, 256
	jne	r7, r5, .LBB173_19
	jmp	.LBB173_16
.LBB173_16:
	mov	r1, 0
	jz	r5, .LBB173_18
	jmp	.LBB173_17
.LBB173_17:
	mov	r1, [r4]
	div	r1, 256
	mul	r1, 256
	mov	[r4], r1
	mov	r1, r3
.LBB173_18:
	mov	[r2], r1
	mov	rax, r0
	jmp	.LBB173_20
.LBB173_19:                             //   in Loop: Header=BB173_15 Depth=2
	rem	r7, 256
add	r6, 1
	jz	r7, .LBB173_14
	jmp	.LBB173_15
.LBB173_20:
	ret
// -- End function
// -- Begin function strtok_r
strtok_r:                               // @strtok_r
// %bb.0:
	jnz	r0, .LBB174_2
	jmp	.LBB174_1
.LBB174_1:
	mov	r0, [r2]
	mov	rax, 0
	jz	r0, .LBB174_14
	jmp	.LBB174_2
.LBB174_2:                              // %.preheader31
.LBB174_3:                              // =>This Loop Header: Depth=1
                                        //     Child Loop BB174_4 Depth 2
	mov	r3, r0
	mov	r5, [r3]
add	r0, 1
	rem	r5, 256
	rem	r5, 256
	mov	r4, r1
.LBB174_4:                              //   Parent Loop BB174_3 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r6, [r4]
	rem	r6, 256
	jz	r6, .LBB174_6
	jmp	.LBB174_5
.LBB174_5:                              //   in Loop: Header=BB174_4 Depth=2
	rem	r6, 256
add	r4, 1
	je	r5, r6, .LBB174_3
	jmp	.LBB174_4
.LBB174_6:
	mov	r4, 0
	mov	rax, 0
	jz	r5, .LBB174_13
	jmp	.LBB174_7
.LBB174_7:                              // %.preheader.preheader
.LBB174_8:                              // %.preheader
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB174_9 Depth 2
	mov	r5, r0
	mov	r6, [r5]
add	r0, 1
	rem	r6, 256
	rem	r6, 256
	mov	r7, r1
.LBB174_9:                              //   Parent Loop BB174_8 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	t0, [r7]
	rem	t0, 256
	jne	t0, r6, .LBB174_12
	jmp	.LBB174_10
.LBB174_10:
	mov	rax, r3
	jz	r6, .LBB174_13
	jmp	.LBB174_11
.LBB174_11:
	mov	r1, [r5]
	div	r1, 256
	mul	r1, 256
	mov	[r5], r1
	mov	r4, r0
	mov	rax, r3
	jmp	.LBB174_13
.LBB174_12:                             //   in Loop: Header=BB174_9 Depth=2
	rem	t0, 256
add	r7, 1
	jz	t0, .LBB174_8
	jmp	.LBB174_9
.LBB174_13:
	mov	[r2], r4
.LBB174_14:
	ret
// -- End function
// -- Begin function mbrtoc16
mbrtoc16:                               // @mbrtoc16
// %bb.0:
	mov	rax, 0
                                        // implicit-def: $r3
	jz	r1, .LBB175_5
	jmp	.LBB175_1
.LBB175_1:
	mov	rax, -2
	jz	r2, .LBB175_7
	jmp	.LBB175_2
.LBB175_2:
	mov	r3, [r1]
	rem	r3, 256
	mul	r3, 16777216
	div	r3, 16777216
	mov	rax, -1
	jg	r3, rax, .LBB175_4
	jmp	.LBB175_3
.LBB175_3:
	mov	r0, mcasm_static_c36e2a1e9dbe54145ed78edb6b5912ff
	mov	[r0], 84
	jmp	.LBB175_7
.LBB175_4:
	inline execute store success score rax vm_regs unless score r3 vm_regs matches 0
.LBB175_5:                              // %mbrtowc.exit
	jz	r0, .LBB175_7
	jmp	.LBB175_6
.LBB175_6:
	mov	r1, [r0]
	rem	r3, 65536
	div	r1, 65536
	mul	r1, 65536
	add	r1, r3
	mov	[r0], r1
.LBB175_7:                              // %mbrtowc.exit.thread
	ret
// -- End function
// -- Begin function c16rtomb
c16rtomb:                               // @c16rtomb
// %bb.0:
	mov	rax, 1
	jz	r0, .LBB176_4
	jmp	.LBB176_1
.LBB176_1:
	mov	r2, r1
add	r2, -2147483648
	mov	r3, -2147483520
	jl	r2, r3, .LBB176_3
	jmp	.LBB176_2
.LBB176_2:
	mov	r0, mcasm_static_c36e2a1e9dbe54145ed78edb6b5912ff
	mov	[r0], 84
	mov	rax, -1
	jmp	.LBB176_4
.LBB176_3:
	mov	r2, [r0]
	rem	r1, 256
	div	r2, 256
	mul	r2, 256
	add	r2, r1
	mov	[r0], r2
.LBB176_4:                              // %wcrtomb.exit
	ret
// -- End function
// -- Begin function mbrtoc32
mbrtoc32:                               // @mbrtoc32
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
	mov	r3, [r1]
	rem	r3, 256
	mul	r3, 16777216
	div	r3, 16777216
	mov	rax, -1
	jg	r3, rax, .LBB177_4
	jmp	.LBB177_3
.LBB177_3:
	mov	r0, mcasm_static_c36e2a1e9dbe54145ed78edb6b5912ff
	mov	[r0], 84
	jmp	.LBB177_7
.LBB177_4:
	inline execute store success score rax vm_regs unless score r3 vm_regs matches 0
.LBB177_5:                              // %mbrtowc.exit
	jz	r0, .LBB177_7
	jmp	.LBB177_6
.LBB177_6:
	mov	[r0], r3
.LBB177_7:                              // %mbrtowc.exit.thread
	ret
// -- End function
// -- Begin function c32rtomb
c32rtomb:                               // @c32rtomb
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
	mov	r0, mcasm_static_c36e2a1e9dbe54145ed78edb6b5912ff
	mov	[r0], 84
	mov	rax, -1
	jmp	.LBB178_4
.LBB178_3:
	mov	r2, [r0]
	div	r2, 256
	mul	r2, 256
	add	r2, r1
	mov	[r0], r2
.LBB178_4:                              // %wcrtomb.exit
	ret
// -- End function
// -- Begin function btowc
btowc:                                  // @btowc
// %bb.0:
	mov	r1, r0
add	r1, -2147483648
	mov	r2, -2147483521
	mov	rax, -1
	jg	r1, r2, .LBB179_2
	jmp	.LBB179_1
.LBB179_1:
	mov	rax, r0
.LBB179_2:
	ret
// -- End function
// -- Begin function wctob
wctob:                                  // @wctob
// %bb.0:
	mov	r1, r0
add	r1, -2147483648
	mov	r2, -2147483521
	mov	rax, -1
	jg	r1, r2, .LBB180_2
	jmp	.LBB180_1
.LBB180_1:
	mov	rax, r0
.LBB180_2:
	ret
// -- End function
// -- Begin function mbsinit
mbsinit:                                // @mbsinit
// %bb.0:
	mov	rax, 1
	jz	r0, .LBB181_2
	jmp	.LBB181_1
.LBB181_1:
	mov	r0, [r0]
	inline execute store success score rax vm_regs if score r0 vm_regs matches 0
.LBB181_2:
	ret
// -- End function
// -- Begin function mbrtowc
mbrtowc:                                // @mbrtowc
// %bb.0:
	mov	rax, 0
	jz	r1, .LBB182_7
	jmp	.LBB182_1
.LBB182_1:
	mov	rax, -2
	jz	r2, .LBB182_7
	jmp	.LBB182_2
.LBB182_2:
	mov	r1, [r1]
	rem	r1, 256
	mov	r3, r1
	div	r3, 128
	rem	r3, 2
	mul	r3, 128
	add	r3, r3
	mov	r2, r1
	sub	r2, r3
	mov	rax, -1
	jg	r2, rax, .LBB182_4
	jmp	.LBB182_3
.LBB182_3:
	mov	r0, mcasm_static_c36e2a1e9dbe54145ed78edb6b5912ff
	mov	[r0], 84
	jmp	.LBB182_7
.LBB182_4:
	jz	r0, .LBB182_6
	jmp	.LBB182_5
.LBB182_5:
	mov	[r0], r1
.LBB182_6:
	rem	r2, 256
	inline execute store success score rax vm_regs unless score r2 vm_regs matches 0
.LBB182_7:
	ret
// -- End function
// -- Begin function mbrlen
mbrlen:                                 // @mbrlen
// %bb.0:
	mov	rax, 0
	jz	r0, .LBB183_5
	jmp	.LBB183_1
.LBB183_1:
	mov	rax, -2
	jz	r1, .LBB183_5
	jmp	.LBB183_2
.LBB183_2:
	mov	r0, [r0]
	rem	r0, 256
	mul	r0, 16777216
	div	r0, 16777216
	mov	rax, -1
	jg	r0, rax, .LBB183_4
	jmp	.LBB183_3
.LBB183_3:
	mov	r0, mcasm_static_c36e2a1e9dbe54145ed78edb6b5912ff
	mov	[r0], 84
	jmp	.LBB183_5
.LBB183_4:
	inline execute store success score rax vm_regs unless score r0 vm_regs matches 0
.LBB183_5:
	ret
// -- End function
// -- Begin function wcrtomb
wcrtomb:                                // @wcrtomb
// %bb.0:
	mov	rax, 1
	jz	r0, .LBB184_4
	jmp	.LBB184_1
.LBB184_1:
	mov	r2, r1
add	r2, -2147483648
	mov	r3, -2147483520
	jl	r2, r3, .LBB184_3
	jmp	.LBB184_2
.LBB184_2:
	mov	r0, mcasm_static_c36e2a1e9dbe54145ed78edb6b5912ff
	mov	[r0], 84
	mov	rax, -1
	jmp	.LBB184_4
.LBB184_3:
	mov	r2, [r0]
	div	r2, 256
	mul	r2, 256
	add	r2, r1
	mov	[r0], r2
.LBB184_4:
	ret
// -- End function
// -- Begin function mbstowcs
mbstowcs:                               // @mbstowcs
// %bb.0:
	jz	r0, .LBB185_2
	jmp	.LBB185_1
.LBB185_1:                              // %.preheader9.preheader
	mov	r3, 0
	mov	r4, -1
	mov	r5, r2
add	r5, -2147483648
	mov	r6, r0
	jmp	.LBB185_6
.LBB185_2:
	mov	r4, [r1]
	rem	r4, 256
	mov	rax, 0
	jz	r4, .LBB185_15
	jmp	.LBB185_3
.LBB185_3:                              // %.preheader.preheader
add	r1, 1
	mov	r5, 0
	mov	r3, 0
.LBB185_4:                              // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	rem	r4, 256
	mov	r6, r4
	div	r6, 128
	rem	r6, 2
	mul	r6, 128
	add	r6, r6
	sub	r4, r6
	jl	r4, r5, .LBB185_8
	jmp	.LBB185_5
.LBB185_5:                              //   in Loop: Header=BB185_4 Depth=1
	mov	r4, r1
	add	r4, r3
	mov	r4, [r4]
	rem	r4, 256
add	r3, 1
	jz	r4, .LBB185_12
	jmp	.LBB185_4
.LBB185_6:                              // %.preheader9
                                        // =>This Inner Loop Header: Depth=1
	mov	r7, r1
	add	r7, r3
	mov	r7, [r7]
	rem	r7, 256
	mul	r7, 16777216
	div	r7, 16777216
	jz	r7, .LBB185_12
	jmp	.LBB185_7
.LBB185_7:                              //   in Loop: Header=BB185_6 Depth=1
	jg	r7, r4, .LBB185_9
	jmp	.LBB185_8
.LBB185_8:                              // %.loopexit
	mov	r0, mcasm_static_c36e2a1e9dbe54145ed78edb6b5912ff
	mov	[r0], 84
	mov	rax, -1
	jmp	.LBB185_15
.LBB185_9:                              //   in Loop: Header=BB185_6 Depth=1
	mov	t0, r3
add	t0, -2147483648
	jge	t0, r5, .LBB185_11
	jmp	.LBB185_10
.LBB185_10:                             //   in Loop: Header=BB185_6 Depth=1
	rem	r7, 256
	mov	[r6], r7
.LBB185_11:                             //   in Loop: Header=BB185_6 Depth=1
add	r3, 1
add	r6, 4
	mov	rax, r2
	je	r2, r3, .LBB185_15
	jmp	.LBB185_6
.LBB185_12:                             // %.loopexit8
	mov	rax, r3
	jz	r0, .LBB185_15
	jmp	.LBB185_13
.LBB185_13:                             // %.loopexit8
add	r2, -2147483648
	mov	r1, r3
add	r1, -2147483648
	mov	rax, r3
	jge	r1, r2, .LBB185_15
	jmp	.LBB185_14
.LBB185_14:
	mov	r1, r3
	mul	r1, 4
	add	r0, r1
	mov	[r0], 0
	mov	rax, r3
.LBB185_15:                             // %.loopexit12
	ret
// -- End function
// -- Begin function wcstombs
wcstombs:                               // @wcstombs
// %bb.0:
	jz	r0, .LBB186_2
	jmp	.LBB186_1
.LBB186_1:                              // %.preheader9.preheader
	mov	r3, 0
	mov	r4, -2147483520
	mov	r5, r2
add	r5, -2147483648
	jmp	.LBB186_6
.LBB186_2:
	mov	r4, [r1]
	mov	rax, 0
	jz	r4, .LBB186_15
	jmp	.LBB186_3
.LBB186_3:                              // %.preheader.preheader
add	r1, 4
	mov	r3, 0
	mov	r5, -2147483521
.LBB186_4:                              // %.preheader
                                        // =>This Inner Loop Header: Depth=1
add	r4, -2147483648
	jg	r4, r5, .LBB186_8
	jmp	.LBB186_5
.LBB186_5:                              //   in Loop: Header=BB186_4 Depth=1
	mov	r4, [r1]
add	r3, 1
add	r1, 4
	jz	r4, .LBB186_12
	jmp	.LBB186_4
.LBB186_6:                              // %.preheader9
                                        // =>This Inner Loop Header: Depth=1
	mov	r6, [r1]
	jz	r6, .LBB186_12
	jmp	.LBB186_7
.LBB186_7:                              //   in Loop: Header=BB186_6 Depth=1
	mov	r7, r6
add	r7, -2147483648
	jl	r7, r4, .LBB186_9
	jmp	.LBB186_8
.LBB186_8:                              // %.loopexit
	mov	r0, mcasm_static_c36e2a1e9dbe54145ed78edb6b5912ff
	mov	[r0], 84
	mov	rax, -1
	jmp	.LBB186_15
.LBB186_9:                              //   in Loop: Header=BB186_6 Depth=1
	mov	r7, r3
add	r7, -2147483648
	jge	r7, r5, .LBB186_11
	jmp	.LBB186_10
.LBB186_10:                             //   in Loop: Header=BB186_6 Depth=1
	mov	r7, r0
	add	r7, r3
	mov	t0, [r7]
	div	t0, 256
	mul	t0, 256
	add	t0, r6
	mov	[r7], t0
.LBB186_11:                             //   in Loop: Header=BB186_6 Depth=1
add	r3, 1
add	r1, 4
	mov	rax, r2
	je	r2, r3, .LBB186_15
	jmp	.LBB186_6
.LBB186_12:                             // %.loopexit8
	mov	rax, r3
	jz	r0, .LBB186_15
	jmp	.LBB186_13
.LBB186_13:                             // %.loopexit8
add	r2, -2147483648
	mov	r1, r3
add	r1, -2147483648
	mov	rax, r3
	jge	r1, r2, .LBB186_15
	jmp	.LBB186_14
.LBB186_14:
	add	r0, r3
	mov	r1, [r0]
	div	r1, 256
	mul	r1, 256
	mov	[r0], r1
	mov	rax, r3
.LBB186_15:                             // %.loopexit12
	ret
// -- End function
// -- Begin function wcslen
wcslen:                                 // @wcslen
// %bb.0:
	mov	rax, -1
.LBB187_1:                              // =>This Inner Loop Header: Depth=1
	mov	r1, [r0]
add	rax, 1
add	r0, 4
	jnz	r1, .LBB187_1
	jmp	.LBB187_2
.LBB187_2:
	ret
// -- End function
// -- Begin function wcscpy
wcscpy:                                 // @wcscpy
// %bb.0:
	mov	rax, r0
	mov	r0, 0
.LBB188_1:                              // =>This Inner Loop Header: Depth=1
	mov	r2, r1
	add	r2, r0
	mov	r2, [r2]
	mov	r3, rax
	add	r3, r0
	mov	[r3], r2
add	r0, 4
	jnz	r2, .LBB188_1
	jmp	.LBB188_2
.LBB188_2:
	ret
// -- End function
// -- Begin function wcsncpy
wcsncpy:                                // @wcsncpy
// %bb.0:
	mov	rax, r0
	mov	r0, 0
	jz	r2, .LBB189_4
	jmp	.LBB189_1
.LBB189_1:                              // %.preheader3.preheader
	mov	r3, rax
.LBB189_2:                              // %.preheader3
                                        // =>This Inner Loop Header: Depth=1
	mov	r4, [r1]
	jz	r4, .LBB189_4
	jmp	.LBB189_3
.LBB189_3:                              //   in Loop: Header=BB189_2 Depth=1
	mov	[r3], r4
add	r0, 1
add	r3, 4
add	r1, 4
	je	r2, r0, .LBB189_7
	jmp	.LBB189_2
.LBB189_4:                              // %.loopexit4
	mov	r1, r0
add	r1, -2147483648
	mov	r3, r2
add	r3, -2147483648
	jle	r3, r1, .LBB189_7
	jmp	.LBB189_5
.LBB189_5:                              // %.preheader.preheader
	sub	r2, r0
	mul	r0, 4
	add	r0, rax
.LBB189_6:                              // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	[r0], 0
add	r2, -1
add	r0, 4
	jnz	r2, .LBB189_6
	jmp	.LBB189_7
.LBB189_7:                              // %.loopexit
	ret
// -- End function
// -- Begin function wcscat
wcscat:                                 // @wcscat
// %bb.0:
	mov	rax, r0
	mov	r0, 0
.LBB190_1:                              // =>This Inner Loop Header: Depth=1
	mov	r2, rax
	add	r2, r0
	mov	r2, [r2]
add	r0, 4
	jnz	r2, .LBB190_1
	jmp	.LBB190_2
.LBB190_2:
add	r0, -4
.LBB190_3:                              // =>This Inner Loop Header: Depth=1
	mov	r2, [r1]
	mov	r3, rax
	add	r3, r0
add	r1, 4
	mov	[r3], r2
add	r0, 4
	jnz	r2, .LBB190_3
	jmp	.LBB190_4
.LBB190_4:
	ret
// -- End function
// -- Begin function wcsncat
wcsncat:                                // @wcsncat
// %bb.0:
	mov	rax, r0
add	r0, -4
.LBB191_1:                              // =>This Inner Loop Header: Depth=1
add	r0, 4
	mov	r3, [r0]
	jnz	r3, .LBB191_1
	jmp	.LBB191_2
.LBB191_2:
	mov	r5, 0
	jz	r2, .LBB191_6
	jmp	.LBB191_3
.LBB191_3:                              // %.preheader.preheader
	mov	r3, 0
	mov	r4, r0
.LBB191_4:                              // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r6, [r1]
	mov	r5, r3
	jz	r6, .LBB191_6
	jmp	.LBB191_5
.LBB191_5:                              //   in Loop: Header=BB191_4 Depth=1
	mov	[r4], r6
add	r3, 1
add	r4, 4
add	r1, 4
	mov	r5, r2
	jne	r2, r3, .LBB191_4
	jmp	.LBB191_6
.LBB191_6:                              // %.loopexit
	mul	r5, 4
	add	r0, r5
	mov	[r0], 0
	ret
// -- End function
// -- Begin function wcscmp
wcscmp:                                 // @wcscmp
// %bb.0:
	mov	r2, [r0]
	mov	r3, 0
	jz	r2, .LBB192_4
	jmp	.LBB192_1
.LBB192_1:                              // %.preheader.preheader
add	r0, 4
.LBB192_2:                              // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r4, [r1]
	mov	r3, r2
	jne	r2, r4, .LBB192_4
	jmp	.LBB192_3
.LBB192_3:                              //   in Loop: Header=BB192_2 Depth=1
	mov	r2, [r0]
add	r1, 4
add	r0, 4
	mov	r3, 0
	jnz	r2, .LBB192_2
	jmp	.LBB192_4
.LBB192_4:                              // %.loopexit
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
	jz	r2, .LBB193_6
	jmp	.LBB193_1
.LBB193_1:                              // %.preheader.preheader
	jmp	.LBB193_3
.LBB193_2:                              //   in Loop: Header=BB193_3 Depth=1
add	r2, -1
add	r1, 4
add	r0, 4
	jz	r2, .LBB193_6
	jmp	.LBB193_3
.LBB193_3:                              // %.preheader
                                        // =>This Inner Loop Header: Depth=1
	mov	r3, [r0]
	mov	r4, [r1]
	jz	r3, .LBB193_5
	jmp	.LBB193_4
.LBB193_4:                              // %.preheader
                                        //   in Loop: Header=BB193_3 Depth=1
	je	r3, r4, .LBB193_2
	jmp	.LBB193_5
.LBB193_5:
	inline execute store success score r0 vm_regs if score r3 vm_regs < r4 vm_regs
	inline execute store success score rax vm_regs if score r3 vm_regs > r4 vm_regs
	sub	rax, r0
.LBB193_6:                              // %.loopexit
	ret
// -- End function
// -- Begin function wcschr
wcschr:                                 // @wcschr
// %bb.0:
.LBB194_1:                              // =>This Inner Loop Header: Depth=1
	mov	r2, [r0]
	mov	rax, r0
	je	r2, r1, .LBB194_3
	jmp	.LBB194_2
.LBB194_2:                              //   in Loop: Header=BB194_1 Depth=1
add	r0, 4
	mov	rax, 0
	jnz	r2, .LBB194_1
	jmp	.LBB194_3
.LBB194_3:
	ret
// -- End function
// -- Begin function wcsrchr
wcsrchr:                                // @wcsrchr
// %bb.0:
	mov	rax, 0
.LBB195_1:                              // =>This Inner Loop Header: Depth=1
	mov	r2, [r0]
	mov	r3, rax
	inline execute store success score r4 vm_regs if score r2 vm_regs = r1 vm_regs
	mov	rax, r0
	sub	rax, r3
	mul	rax, r4
	add	rax, r3
add	r0, 4
	jnz	r2, .LBB195_1
	jmp	.LBB195_2
.LBB195_2:
	ret
// -- End function
// -- Begin function wcsspn
wcsspn:                                 // @wcsspn
// %bb.0:
	mov	r2, [r0]
	mov	rax, 0
	jz	r2, .LBB196_6
	jmp	.LBB196_1
.LBB196_1:                              // %.preheader.preheader
.LBB196_2:                              // %.preheader
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB196_3 Depth 2
	mov	r3, r1
.LBB196_3:                              //   Parent Loop BB196_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r4, [r3]
	je	r4, r2, .LBB196_5
	jmp	.LBB196_4
.LBB196_4:                              //   in Loop: Header=BB196_3 Depth=2
add	r3, 4
	jz	r4, .LBB196_6
	jmp	.LBB196_3
.LBB196_5:                              //   in Loop: Header=BB196_2 Depth=1
add	rax, 1
	mov	r2, rax
	mul	r2, 4
	add	r2, r0
	mov	r2, [r2]
	jnz	r2, .LBB196_2
	jmp	.LBB196_6
.LBB196_6:                              // %.loopexit
	ret
// -- End function
// -- Begin function wcscspn
wcscspn:                                // @wcscspn
// %bb.0:
	mov	r2, [r0]
	mov	rax, 0
	jz	r2, .LBB197_6
	jmp	.LBB197_1
.LBB197_1:                              // %.preheader.preheader
.LBB197_2:                              // %.preheader
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB197_3 Depth 2
	mov	r3, r1
.LBB197_3:                              //   Parent Loop BB197_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r4, [r3]
	je	r4, r2, .LBB197_6
	jmp	.LBB197_4
.LBB197_4:                              //   in Loop: Header=BB197_3 Depth=2
add	r3, 4
	jnz	r4, .LBB197_3
	jmp	.LBB197_5
.LBB197_5:                              //   in Loop: Header=BB197_2 Depth=1
add	rax, 1
	mov	r2, rax
	mul	r2, 4
	add	r2, r0
	mov	r2, [r2]
	jnz	r2, .LBB197_2
	jmp	.LBB197_6
.LBB197_6:                              // %.loopexit
	ret
// -- End function
// -- Begin function wcspbrk
wcspbrk:                                // @wcspbrk
// %bb.0:
	mov	r2, [r0]
	mov	rax, 0
	jz	r2, .LBB198_6
	jmp	.LBB198_1
.LBB198_1:                              // %.preheader.preheader
.LBB198_2:                              // %.preheader
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB198_3 Depth 2
	mov	rax, r0
	mov	r0, r1
.LBB198_3:                              //   Parent Loop BB198_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r3, [r0]
	je	r3, r2, .LBB198_6
	jmp	.LBB198_4
.LBB198_4:                              //   in Loop: Header=BB198_3 Depth=2
add	r0, 4
	jnz	r3, .LBB198_3
	jmp	.LBB198_5
.LBB198_5:                              //   in Loop: Header=BB198_2 Depth=1
add	rax, 4
	mov	r2, [rax]
	mov	r0, rax
	mov	rax, 0
	jnz	r2, .LBB198_2
	jmp	.LBB198_6
.LBB198_6:                              // %.loopexit
	ret
// -- End function
// -- Begin function wcsstr
wcsstr:                                 // @wcsstr
// %bb.0:
	mov	r2, -1
	mov	r3, r1
.LBB199_1:                              // =>This Inner Loop Header: Depth=1
	mov	r4, [r3]
add	r2, 1
add	r3, 4
	jnz	r4, .LBB199_1
	jmp	.LBB199_2
.LBB199_2:
	mov	rax, r0
	jz	r2, .LBB199_11
	jmp	.LBB199_3
.LBB199_3:
	mov	r3, [r0]
	mov	rax, 0
	jz	r3, .LBB199_11
	jmp	.LBB199_4
.LBB199_4:                              // %.preheader.preheader
.LBB199_5:                              // %.preheader
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB199_7 Depth 2
	mov	rax, r0
	mov	r0, 0
	mov	r3, r2
	jmp	.LBB199_7
.LBB199_6:                              //   in Loop: Header=BB199_7 Depth=2
add	r3, -1
add	r0, 4
	jz	r3, .LBB199_11
	jmp	.LBB199_7
.LBB199_7:                              //   Parent Loop BB199_5 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	r4, rax
	add	r4, r0
	mov	r4, [r4]
	mov	r5, r1
	add	r5, r0
	mov	r5, [r5]
	jz	r4, .LBB199_9
	jmp	.LBB199_8
.LBB199_8:                              //   in Loop: Header=BB199_7 Depth=2
	je	r4, r5, .LBB199_6
	jmp	.LBB199_9
.LBB199_9:                              //   in Loop: Header=BB199_5 Depth=1
	je	r4, r5, .LBB199_11
	jmp	.LBB199_10
.LBB199_10:                             //   in Loop: Header=BB199_5 Depth=1
add	rax, 4
	mov	r3, [rax]
	mov	r0, rax
	mov	rax, 0
	jnz	r3, .LBB199_5
	jmp	.LBB199_11
.LBB199_11:                             // %.loopexit
	ret
// -- End function
// -- Begin function iswalnum
iswalnum:                               // @iswalnum
// %bb.0:
	mov	r1, r0
add	r1, -2147483648
	mov	r2, -2147483521
	mov	rax, 0
	jg	r1, r2, .LBB200_2
	jmp	.LBB200_1
.LBB200_1:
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
.LBB200_2:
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
	jl	r2, r3, .LBB208_2
	jmp	.LBB208_1
.LBB208_1:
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
.LBB208_2:                              // %ispunct.exit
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
	jg	r1, r2, .LBB209_5
	jmp	.LBB209_1
.LBB209_1:
	mov	r2, r0
add	r2, 2147483639
	mov	r1, -2147483646
	mov	rax, 1
	jl	r2, r1, .LBB209_5
	jmp	.LBB209_2
.LBB209_2:
	mov	r2, r0
add	r2, 2147483636
	jl	r2, r1, .LBB209_5
	jmp	.LBB209_3
.LBB209_3:
	mov	r1, 32
	je	r0, r1, .LBB209_5
	jmp	.LBB209_4
.LBB209_4:
	inline execute store success score rax vm_regs if score r0 vm_regs matches 11
.LBB209_5:                              // %isspace.exit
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
	jg	r1, r2, .LBB211_2
	jmp	.LBB211_1
.LBB211_1:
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
.LBB211_2:
	ret
// -- End function
// -- Begin function towlower
towlower:                               // @towlower
// %bb.0:
	mov	rax, r0
add	r0, 2147483557
	mov	r1, 2147483622
	jl	r0, r1, .LBB212_2
	jmp	.LBB212_1
.LBB212_1:
add	rax, 32
.LBB212_2:
	ret
// -- End function
// -- Begin function towupper
towupper:                               // @towupper
// %bb.0:
	mov	rax, r0
add	r0, 2147483525
	mov	r1, 2147483622
	jl	r0, r1, .LBB213_2
	jmp	.LBB213_1
.LBB213_1:
add	rax, -32
.LBB213_2:
	ret
// -- End function
// -- Begin function wctype
wctype:                                 // @wctype
// %bb.0:
sub	rsp, 4
	mov	[rsp], x0
	mov	r2, r0
	rem	r2, 4
	jz	r2, .LBB214_2
	jmp	.LBB214_1
.LBB214_1:
	mov	r1, [r0]
	rem	r1, 256
	mov	r3, mcasm_static_ca5f529f6c5e2ada87af866f3afd4691
	mov	r5, r1
	mov	r4, r0
	jmp	.LBB214_7
.LBB214_2:
	mov	r1, [r0]
	mov	r6, 1970170977
	mov	r3, mcasm_static_ca5f529f6c5e2ada87af866f3afd4691
	mov	r5, r1
	mov	r4, r0
	jne	r1, r6, .LBB214_7
	jmp	.LBB214_3
.LBB214_3:                              // %.preheader5.i.preheader
	mov	r5, -2139062144
	mov	r4, r0
.LBB214_4:                              // %.preheader5.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r7, 16843008
	sub	r7, r6
	mov	t4, r7
	mov	t5, r6
	call	__mcasm_and_255
	mov	r6, rax
	mov	r7, 16843008
	sub	r7, r6
	mov	r6, r7
	div	r6, 32768
	rem	r6, 2
	mul	r6, 32768
	mov	t0, r7
	div	t0, 128
	rem	t0, 2
	mul	t0, 128
	add	t0, r6
	mov	r6, r7
	div	r6, 8388608
	rem	r6, 2
	mul	r6, 8388608
	add	r6, t0
	div	r7, 1073741824
	div	r7, 2
	mul	r7, -2147483648
	add	r7, r6
	mov	rax, 1
	jne	r7, r5, .LBB214_113
	jmp	.LBB214_5
.LBB214_5:                              //   in Loop: Header=BB214_4 Depth=1
add	r4, 4
add	r3, 4
	mov	r6, [r4]
	mov	r7, [r3]
	je	r6, r7, .LBB214_4
	jmp	.LBB214_6
.LBB214_6:
	mov	r5, r6
.LBB214_7:
	mov	r7, r5
	rem	r7, 256
	mov	r6, 0
	jz	r7, .LBB214_12
	jmp	.LBB214_8
.LBB214_8:                              // %.preheader.i.preheader
add	r4, 1
.LBB214_9:                              // %.preheader.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r7, [r3]
	rem	r7, 256
	mov	t0, r5
	rem	t0, 256
	mov	r6, r5
	jne	t0, r7, .LBB214_11
	jmp	.LBB214_10
.LBB214_10:                             //   in Loop: Header=BB214_9 Depth=1
	mov	r5, [r4]
add	r3, 1
	rem	r5, 256
add	r4, 1
	mov	r6, 0
	jnz	r5, .LBB214_9
	jmp	.LBB214_11
.LBB214_11:
	rem	r6, 256
.LBB214_12:                             // %strcmp.exit
	mov	r3, [r3]
	rem	r3, 256
	mov	rax, 1
	je	r6, r3, .LBB214_113
	jmp	.LBB214_13
.LBB214_13:
	mov	r3, mcasm_static_6e930da40c57747a9f058f5b0621d77d
	mov	r5, r1
	mov	r4, r0
	jnz	r2, .LBB214_19
	jmp	.LBB214_14
.LBB214_14:
	mov	r1, [r0]
	mov	r6, 1752198241
	mov	r5, r1
	mov	r4, r0
	jne	r1, r6, .LBB214_19
	jmp	.LBB214_15
.LBB214_15:                             // %.preheader5.i2.preheader
	mov	r5, -2139062144
	mov	r4, r0
.LBB214_16:                             // %.preheader5.i2
                                        // =>This Inner Loop Header: Depth=1
	mov	r7, 16843008
	sub	r7, r6
	mov	t4, r7
	mov	t5, r6
	call	__mcasm_and_255
	mov	r6, rax
	mov	r7, 16843008
	sub	r7, r6
	mov	r6, r7
	div	r6, 32768
	rem	r6, 2
	mul	r6, 32768
	mov	t0, r7
	div	t0, 128
	rem	t0, 2
	mul	t0, 128
	add	t0, r6
	mov	r6, r7
	div	r6, 8388608
	rem	r6, 2
	mul	r6, 8388608
	add	r6, t0
	div	r7, 1073741824
	div	r7, 2
	mul	r7, -2147483648
	add	r7, r6
	mov	rax, 2
	jne	r7, r5, .LBB214_113
	jmp	.LBB214_17
.LBB214_17:                             //   in Loop: Header=BB214_16 Depth=1
add	r4, 4
add	r3, 4
	mov	r6, [r4]
	mov	r7, [r3]
	je	r6, r7, .LBB214_16
	jmp	.LBB214_18
.LBB214_18:
	mov	r5, r6
.LBB214_19:
	mov	r7, r5
	rem	r7, 256
	mov	r6, 0
	jz	r7, .LBB214_24
	jmp	.LBB214_20
.LBB214_20:                             // %.preheader.i1.preheader
add	r4, 1
.LBB214_21:                             // %.preheader.i1
                                        // =>This Inner Loop Header: Depth=1
	mov	r7, [r3]
	rem	r7, 256
	mov	t0, r5
	rem	t0, 256
	mov	r6, r5
	jne	t0, r7, .LBB214_23
	jmp	.LBB214_22
.LBB214_22:                             //   in Loop: Header=BB214_21 Depth=1
	mov	r5, [r4]
add	r3, 1
	rem	r5, 256
add	r4, 1
	mov	r6, 0
	jnz	r5, .LBB214_21
	jmp	.LBB214_23
.LBB214_23:
	rem	r6, 256
.LBB214_24:                             // %strcmp.exit3
	mov	r3, [r3]
	rem	r3, 256
	mov	rax, 2
	je	r6, r3, .LBB214_113
	jmp	.LBB214_25
.LBB214_25:
	mov	r3, mcasm_static_c0b0574bb5ad5fdcfed28d121c7f4de1
	mov	r5, r1
	mov	r4, r0
	jnz	r2, .LBB214_31
	jmp	.LBB214_26
.LBB214_26:
	mov	r1, [r0]
	mov	r6, 1851878498
	mov	r5, r1
	mov	r4, r0
	jne	r1, r6, .LBB214_31
	jmp	.LBB214_27
.LBB214_27:                             // %.preheader5.i5.preheader
	mov	r5, -2139062144
	mov	r4, r0
.LBB214_28:                             // %.preheader5.i5
                                        // =>This Inner Loop Header: Depth=1
	mov	r7, 16843008
	sub	r7, r6
	mov	t4, r7
	mov	t5, r6
	call	__mcasm_and_255
	mov	r6, rax
	mov	r7, 16843008
	sub	r7, r6
	mov	r6, r7
	div	r6, 32768
	rem	r6, 2
	mul	r6, 32768
	mov	t0, r7
	div	t0, 128
	rem	t0, 2
	mul	t0, 128
	add	t0, r6
	mov	r6, r7
	div	r6, 8388608
	rem	r6, 2
	mul	r6, 8388608
	add	r6, t0
	div	r7, 1073741824
	div	r7, 2
	mul	r7, -2147483648
	add	r7, r6
	mov	rax, 3
	jne	r7, r5, .LBB214_113
	jmp	.LBB214_29
.LBB214_29:                             //   in Loop: Header=BB214_28 Depth=1
add	r4, 4
add	r3, 4
	mov	r6, [r4]
	mov	r7, [r3]
	je	r6, r7, .LBB214_28
	jmp	.LBB214_30
.LBB214_30:
	mov	r5, r6
.LBB214_31:
	mov	r7, r5
	rem	r7, 256
	mov	r6, 0
	jz	r7, .LBB214_36
	jmp	.LBB214_32
.LBB214_32:                             // %.preheader.i4.preheader
add	r4, 1
.LBB214_33:                             // %.preheader.i4
                                        // =>This Inner Loop Header: Depth=1
	mov	r7, [r3]
	rem	r7, 256
	mov	t0, r5
	rem	t0, 256
	mov	r6, r5
	jne	t0, r7, .LBB214_35
	jmp	.LBB214_34
.LBB214_34:                             //   in Loop: Header=BB214_33 Depth=1
	mov	r5, [r4]
add	r3, 1
	rem	r5, 256
add	r4, 1
	mov	r6, 0
	jnz	r5, .LBB214_33
	jmp	.LBB214_35
.LBB214_35:
	rem	r6, 256
.LBB214_36:                             // %strcmp.exit6
	mov	r3, [r3]
	rem	r3, 256
	mov	rax, 3
	je	r6, r3, .LBB214_113
	jmp	.LBB214_37
.LBB214_37:
	mov	r3, mcasm_static_e90520f26940b2a24e2b0e431c57918a
	mov	r5, r1
	mov	r4, r0
	jnz	r2, .LBB214_43
	jmp	.LBB214_38
.LBB214_38:
	mov	r1, [r0]
	mov	r6, 1920233059
	mov	r5, r1
	mov	r4, r0
	jne	r1, r6, .LBB214_43
	jmp	.LBB214_39
.LBB214_39:                             // %.preheader5.i8.preheader
	mov	r5, -2139062144
	mov	r4, r0
.LBB214_40:                             // %.preheader5.i8
                                        // =>This Inner Loop Header: Depth=1
	mov	r7, 16843008
	sub	r7, r6
	mov	t4, r7
	mov	t5, r6
	call	__mcasm_and_255
	mov	r6, rax
	mov	r7, 16843008
	sub	r7, r6
	mov	r6, r7
	div	r6, 32768
	rem	r6, 2
	mul	r6, 32768
	mov	t0, r7
	div	t0, 128
	rem	t0, 2
	mul	t0, 128
	add	t0, r6
	mov	r6, r7
	div	r6, 8388608
	rem	r6, 2
	mul	r6, 8388608
	add	r6, t0
	div	r7, 1073741824
	div	r7, 2
	mul	r7, -2147483648
	add	r7, r6
	mov	rax, 4
	jne	r7, r5, .LBB214_113
	jmp	.LBB214_41
.LBB214_41:                             //   in Loop: Header=BB214_40 Depth=1
add	r4, 4
add	r3, 4
	mov	r6, [r4]
	mov	r7, [r3]
	je	r6, r7, .LBB214_40
	jmp	.LBB214_42
.LBB214_42:
	mov	r5, r6
.LBB214_43:
	mov	r7, r5
	rem	r7, 256
	mov	r6, 0
	jz	r7, .LBB214_48
	jmp	.LBB214_44
.LBB214_44:                             // %.preheader.i7.preheader
add	r4, 1
.LBB214_45:                             // %.preheader.i7
                                        // =>This Inner Loop Header: Depth=1
	mov	r7, [r3]
	rem	r7, 256
	mov	t0, r5
	rem	t0, 256
	mov	r6, r5
	jne	t0, r7, .LBB214_47
	jmp	.LBB214_46
.LBB214_46:                             //   in Loop: Header=BB214_45 Depth=1
	mov	r5, [r4]
add	r3, 1
	rem	r5, 256
add	r4, 1
	mov	r6, 0
	jnz	r5, .LBB214_45
	jmp	.LBB214_47
.LBB214_47:
	rem	r6, 256
.LBB214_48:                             // %strcmp.exit9
	mov	r3, [r3]
	rem	r3, 256
	mov	rax, 4
	je	r6, r3, .LBB214_113
	jmp	.LBB214_49
.LBB214_49:
	mov	r3, mcasm_static_846c5cbe41e437839fc1132af02a9f04
	mov	r5, r1
	mov	r4, r0
	jnz	r2, .LBB214_55
	jmp	.LBB214_50
.LBB214_50:
	mov	r1, [r0]
	mov	r6, 1768384868
	mov	r5, r1
	mov	r4, r0
	jne	r1, r6, .LBB214_55
	jmp	.LBB214_51
.LBB214_51:                             // %.preheader5.i11.preheader
	mov	r5, -2139062144
	mov	r4, r0
.LBB214_52:                             // %.preheader5.i11
                                        // =>This Inner Loop Header: Depth=1
	mov	r7, 16843008
	sub	r7, r6
	mov	t4, r7
	mov	t5, r6
	call	__mcasm_and_255
	mov	r6, rax
	mov	r7, 16843008
	sub	r7, r6
	mov	r6, r7
	div	r6, 32768
	rem	r6, 2
	mul	r6, 32768
	mov	t0, r7
	div	t0, 128
	rem	t0, 2
	mul	t0, 128
	add	t0, r6
	mov	r6, r7
	div	r6, 8388608
	rem	r6, 2
	mul	r6, 8388608
	add	r6, t0
	div	r7, 1073741824
	div	r7, 2
	mul	r7, -2147483648
	add	r7, r6
	mov	rax, 5
	jne	r7, r5, .LBB214_113
	jmp	.LBB214_53
.LBB214_53:                             //   in Loop: Header=BB214_52 Depth=1
add	r4, 4
add	r3, 4
	mov	r6, [r4]
	mov	r7, [r3]
	je	r6, r7, .LBB214_52
	jmp	.LBB214_54
.LBB214_54:
	mov	r5, r6
.LBB214_55:
	mov	r7, r5
	rem	r7, 256
	mov	r6, 0
	jz	r7, .LBB214_60
	jmp	.LBB214_56
.LBB214_56:                             // %.preheader.i10.preheader
add	r4, 1
.LBB214_57:                             // %.preheader.i10
                                        // =>This Inner Loop Header: Depth=1
	mov	r7, [r3]
	rem	r7, 256
	mov	t0, r5
	rem	t0, 256
	mov	r6, r5
	jne	t0, r7, .LBB214_59
	jmp	.LBB214_58
.LBB214_58:                             //   in Loop: Header=BB214_57 Depth=1
	mov	r5, [r4]
add	r3, 1
	rem	r5, 256
add	r4, 1
	mov	r6, 0
	jnz	r5, .LBB214_57
	jmp	.LBB214_59
.LBB214_59:
	rem	r6, 256
.LBB214_60:                             // %strcmp.exit12
	mov	r3, [r3]
	rem	r3, 256
	mov	rax, 5
	je	r6, r3, .LBB214_113
	jmp	.LBB214_61
.LBB214_61:
	mov	r3, mcasm_static_1de19e6c9d1c0fe73e03a076056420c0
	mov	r5, r1
	mov	r4, r0
	jnz	r2, .LBB214_67
	jmp	.LBB214_62
.LBB214_62:
	mov	r1, [r0]
	mov	r6, 1885434471
	mov	r5, r1
	mov	r4, r0
	jne	r1, r6, .LBB214_67
	jmp	.LBB214_63
.LBB214_63:                             // %.preheader5.i14.preheader
	mov	r5, -2139062144
	mov	r4, r0
.LBB214_64:                             // %.preheader5.i14
                                        // =>This Inner Loop Header: Depth=1
	mov	r7, 16843008
	sub	r7, r6
	mov	t4, r7
	mov	t5, r6
	call	__mcasm_and_255
	mov	r6, rax
	mov	r7, 16843008
	sub	r7, r6
	mov	r6, r7
	div	r6, 32768
	rem	r6, 2
	mul	r6, 32768
	mov	t0, r7
	div	t0, 128
	rem	t0, 2
	mul	t0, 128
	add	t0, r6
	mov	r6, r7
	div	r6, 8388608
	rem	r6, 2
	mul	r6, 8388608
	add	r6, t0
	div	r7, 1073741824
	div	r7, 2
	mul	r7, -2147483648
	add	r7, r6
	mov	rax, 6
	jne	r7, r5, .LBB214_113
	jmp	.LBB214_65
.LBB214_65:                             //   in Loop: Header=BB214_64 Depth=1
add	r4, 4
add	r3, 4
	mov	r6, [r4]
	mov	r7, [r3]
	je	r6, r7, .LBB214_64
	jmp	.LBB214_66
.LBB214_66:
	mov	r5, r6
.LBB214_67:
	mov	r7, r5
	rem	r7, 256
	mov	r6, 0
	jz	r7, .LBB214_72
	jmp	.LBB214_68
.LBB214_68:                             // %.preheader.i13.preheader
add	r4, 1
.LBB214_69:                             // %.preheader.i13
                                        // =>This Inner Loop Header: Depth=1
	mov	r7, [r3]
	rem	r7, 256
	mov	t0, r5
	rem	t0, 256
	mov	r6, r5
	jne	t0, r7, .LBB214_71
	jmp	.LBB214_70
.LBB214_70:                             //   in Loop: Header=BB214_69 Depth=1
	mov	r5, [r4]
add	r3, 1
	rem	r5, 256
add	r4, 1
	mov	r6, 0
	jnz	r5, .LBB214_69
	jmp	.LBB214_71
.LBB214_71:
	rem	r6, 256
.LBB214_72:                             // %strcmp.exit15
	mov	r3, [r3]
	rem	r3, 256
	mov	rax, 6
	je	r6, r3, .LBB214_113
	jmp	.LBB214_73
.LBB214_73:
	mov	r3, mcasm_static_85b9583d7ccc0af9f877eb5b6a402e49
	mov	r5, r1
	mov	r4, r0
	jnz	r2, .LBB214_79
	jmp	.LBB214_74
.LBB214_74:
	mov	r1, [r0]
	mov	r6, 1702326124
	mov	r5, r1
	mov	r4, r0
	jne	r1, r6, .LBB214_79
	jmp	.LBB214_75
.LBB214_75:                             // %.preheader5.i17.preheader
	mov	r5, -2139062144
	mov	r4, r0
.LBB214_76:                             // %.preheader5.i17
                                        // =>This Inner Loop Header: Depth=1
	mov	r7, 16843008
	sub	r7, r6
	mov	t4, r7
	mov	t5, r6
	call	__mcasm_and_255
	mov	r6, rax
	mov	r7, 16843008
	sub	r7, r6
	mov	r6, r7
	div	r6, 32768
	rem	r6, 2
	mul	r6, 32768
	mov	t0, r7
	div	t0, 128
	rem	t0, 2
	mul	t0, 128
	add	t0, r6
	mov	r6, r7
	div	r6, 8388608
	rem	r6, 2
	mul	r6, 8388608
	add	r6, t0
	div	r7, 1073741824
	div	r7, 2
	mul	r7, -2147483648
	add	r7, r6
	mov	rax, 7
	jne	r7, r5, .LBB214_113
	jmp	.LBB214_77
.LBB214_77:                             //   in Loop: Header=BB214_76 Depth=1
add	r4, 4
add	r3, 4
	mov	r6, [r4]
	mov	r7, [r3]
	je	r6, r7, .LBB214_76
	jmp	.LBB214_78
.LBB214_78:
	mov	r5, r6
.LBB214_79:
	mov	r7, r5
	rem	r7, 256
	mov	r6, 0
	jz	r7, .LBB214_84
	jmp	.LBB214_80
.LBB214_80:                             // %.preheader.i16.preheader
add	r4, 1
.LBB214_81:                             // %.preheader.i16
                                        // =>This Inner Loop Header: Depth=1
	mov	r7, [r3]
	rem	r7, 256
	mov	t0, r5
	rem	t0, 256
	mov	r6, r5
	jne	t0, r7, .LBB214_83
	jmp	.LBB214_82
.LBB214_82:                             //   in Loop: Header=BB214_81 Depth=1
	mov	r5, [r4]
add	r3, 1
	rem	r5, 256
add	r4, 1
	mov	r6, 0
	jnz	r5, .LBB214_81
	jmp	.LBB214_83
.LBB214_83:
	rem	r6, 256
.LBB214_84:                             // %strcmp.exit18
	mov	r3, [r3]
	rem	r3, 256
	mov	rax, 7
	je	r6, r3, .LBB214_113
	jmp	.LBB214_85
.LBB214_85:
	mov	r3, mcasm_static_e40f54355a07635f70a1780b3c56d752
	mov	r5, r1
	mov	r4, r0
	jnz	r2, .LBB214_91
	jmp	.LBB214_86
.LBB214_86:
	mov	r1, [r0]
	mov	r6, 1852404336
	mov	r5, r1
	mov	r4, r0
	jne	r1, r6, .LBB214_91
	jmp	.LBB214_87
.LBB214_87:                             // %.preheader5.i20.preheader
	mov	r5, -2139062144
	mov	r4, r0
.LBB214_88:                             // %.preheader5.i20
                                        // =>This Inner Loop Header: Depth=1
	mov	r7, 16843008
	sub	r7, r6
	mov	t4, r7
	mov	t5, r6
	call	__mcasm_and_255
	mov	r6, rax
	mov	r7, 16843008
	sub	r7, r6
	mov	r6, r7
	div	r6, 32768
	rem	r6, 2
	mul	r6, 32768
	mov	t0, r7
	div	t0, 128
	rem	t0, 2
	mul	t0, 128
	add	t0, r6
	mov	r6, r7
	div	r6, 8388608
	rem	r6, 2
	mul	r6, 8388608
	add	r6, t0
	div	r7, 1073741824
	div	r7, 2
	mul	r7, -2147483648
	add	r7, r6
	mov	rax, 8
	jne	r7, r5, .LBB214_113
	jmp	.LBB214_89
.LBB214_89:                             //   in Loop: Header=BB214_88 Depth=1
add	r4, 4
add	r3, 4
	mov	r6, [r4]
	mov	r7, [r3]
	je	r6, r7, .LBB214_88
	jmp	.LBB214_90
.LBB214_90:
	mov	r5, r6
.LBB214_91:
	mov	r7, r5
	rem	r7, 256
	mov	r6, 0
	jz	r7, .LBB214_96
	jmp	.LBB214_92
.LBB214_92:                             // %.preheader.i19.preheader
add	r4, 1
.LBB214_93:                             // %.preheader.i19
                                        // =>This Inner Loop Header: Depth=1
	mov	r7, [r3]
	rem	r7, 256
	mov	t0, r5
	rem	t0, 256
	mov	r6, r5
	jne	t0, r7, .LBB214_95
	jmp	.LBB214_94
.LBB214_94:                             //   in Loop: Header=BB214_93 Depth=1
	mov	r5, [r4]
add	r3, 1
	rem	r5, 256
add	r4, 1
	mov	r6, 0
	jnz	r5, .LBB214_93
	jmp	.LBB214_95
.LBB214_95:
	rem	r6, 256
.LBB214_96:                             // %strcmp.exit21
	mov	r3, [r3]
	rem	r3, 256
	mov	rax, 8
	je	r6, r3, .LBB214_113
	jmp	.LBB214_97
.LBB214_97:
	mov	r3, mcasm_static_377e42fd0ec518cab0e5fdc2c9a83683
	mov	r4, r0
	jnz	r2, .LBB214_103
	jmp	.LBB214_98
.LBB214_98:
	mov	r1, [r0]
	mov	r2, 1668183408
	mov	r4, r0
	jne	r1, r2, .LBB214_103
	jmp	.LBB214_99
.LBB214_99:                             // %.preheader5.i23.preheader
	mov	r1, -2139062144
	mov	r4, r0
.LBB214_100:                            // %.preheader5.i23
                                        // =>This Inner Loop Header: Depth=1
	mov	r5, 16843008
	sub	r5, r2
	mov	t4, r5
	mov	t5, r2
	call	__mcasm_and_255
	mov	r2, rax
	mov	r5, 16843008
	sub	r5, r2
	mov	r2, r5
	div	r2, 32768
	rem	r2, 2
	mul	r2, 32768
	mov	r6, r5
	div	r6, 128
	rem	r6, 2
	mul	r6, 128
	add	r6, r2
	mov	r2, r5
	div	r2, 8388608
	rem	r2, 2
	mul	r2, 8388608
	add	r2, r6
	div	r5, 1073741824
	div	r5, 2
	mul	r5, -2147483648
	add	r5, r2
	mov	rax, 9
	jne	r5, r1, .LBB214_113
	jmp	.LBB214_101
.LBB214_101:                            //   in Loop: Header=BB214_100 Depth=1
add	r4, 4
add	r3, 4
	mov	r2, [r4]
	mov	r5, [r3]
	je	r2, r5, .LBB214_100
	jmp	.LBB214_102
.LBB214_102:
	mov	r1, r2
.LBB214_103:
	mov	r5, r1
	rem	r5, 256
	mov	r2, 0
	jz	r5, .LBB214_108
	jmp	.LBB214_104
.LBB214_104:                            // %.preheader.i22.preheader
add	r4, 1
.LBB214_105:                            // %.preheader.i22
                                        // =>This Inner Loop Header: Depth=1
	mov	r5, [r3]
	rem	r5, 256
	mov	r6, r1
	rem	r6, 256
	mov	r2, r1
	jne	r6, r5, .LBB214_107
	jmp	.LBB214_106
.LBB214_106:                            //   in Loop: Header=BB214_105 Depth=1
	mov	r1, [r4]
add	r3, 1
	rem	r1, 256
add	r4, 1
	mov	r2, 0
	jnz	r1, .LBB214_105
	jmp	.LBB214_107
.LBB214_107:
	rem	r2, 256
.LBB214_108:                            // %strcmp.exit24
	mov	r1, [r3]
	rem	r1, 256
	mov	rax, 9
	je	r2, r1, .LBB214_113
	jmp	.LBB214_109
.LBB214_109:
	mov	r1, mcasm_static_979d903cf6bd2985e343a2be49740644
	mov	x0, r0
	call	strcmp
	mov	r0, rax
	mov	rax, 10
	jz	r0, .LBB214_113
	jmp	.LBB214_110
.LBB214_110:
	mov	r1, mcasm_static_2bbaa091a89767d8568b647a73ebfc4e
	mov	r0, x0
	call	strcmp
	mov	r1, rax
	mov	rax, 11
	jz	r1, .LBB214_113
	jmp	.LBB214_111
.LBB214_111:
	mov	r1, mcasm_static_499c98980ea1a0857bbeb090f75a2ffa
	mov	r0, x0
	call	strcmp
	mov	r0, rax
	mov	rax, 12
	jz	r0, .LBB214_113
	jmp	.LBB214_112
.LBB214_112:
	mov	rax, 0
.LBB214_113:                            // %strcmp.exit.thread
	mov	x0, [rsp]
add	rsp, 4
	ret
// -- End function
// -- Begin function iswctype
iswctype:                               // @iswctype
// %bb.0:
	mov	r2, 6
	mov	rax, 0
	jg	r1, r2, .LBB215_8
	jmp	.LBB215_1
.LBB215_1:
	mov	r2, 3
	jg	r1, r2, .LBB215_5
	jmp	.LBB215_2
.LBB215_2:
	mov	r2, 1
	je	r1, r2, .LBB215_15
	jmp	.LBB215_3
.LBB215_3:
	mov	r2, 2
	je	r1, r2, .LBB215_17
	jmp	.LBB215_4
.LBB215_4:
	mov	r2, 3
	je	r1, r2, .LBB215_19
	jmp	.LBB215_40
.LBB215_5:
	mov	r2, 4
	je	r1, r2, .LBB215_21
	jmp	.LBB215_6
.LBB215_6:
	mov	r2, 5
	je	r1, r2, .LBB215_23
	jmp	.LBB215_7
.LBB215_7:
	mov	r2, 6
	je	r1, r2, .LBB215_25
	jmp	.LBB215_40
.LBB215_8:
	mov	r2, 9
	jg	r1, r2, .LBB215_12
	jmp	.LBB215_9
.LBB215_9:
	mov	r2, 7
	je	r1, r2, .LBB215_27
	jmp	.LBB215_10
.LBB215_10:
	mov	r2, 8
	je	r1, r2, .LBB215_29
	jmp	.LBB215_11
.LBB215_11:
	mov	r2, 9
	je	r1, r2, .LBB215_31
	jmp	.LBB215_40
.LBB215_12:
	mov	r2, 10
	je	r1, r2, .LBB215_33
	jmp	.LBB215_13
.LBB215_13:
	mov	r2, 11
	je	r1, r2, .LBB215_35
	jmp	.LBB215_14
.LBB215_14:
	mov	r2, 12
	je	r1, r2, .LBB215_37
	jmp	.LBB215_40
.LBB215_15:
	mov	r1, r0
add	r1, -2147483648
	mov	r2, -2147483521
	jg	r1, r2, .LBB215_40
	jmp	.LBB215_16
.LBB215_16:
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
	jmp	.LBB215_40
.LBB215_17:
	mov	r1, r0
add	r1, -2147483648
	mov	r2, -2147483521
	jg	r1, r2, .LBB215_40
	jmp	.LBB215_18
.LBB215_18:
	mov	r1, r0
	rem	r1, 32
	div	r0, 64
	rem	r0, 2
	mul	r0, 64
	add	r0, r1
add	r0, 2147483583
	inline execute store success score rax vm_regs unless score r0 vm_regs matches -2147483622..
	jmp	.LBB215_40
.LBB215_19:
	mov	r1, r0
add	r1, -2147483648
	mov	r2, -2147483521
	jg	r1, r2, .LBB215_40
	jmp	.LBB215_20
.LBB215_20:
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
	jmp	.LBB215_40
.LBB215_21:
	mov	r1, r0
add	r1, -2147483648
	mov	r2, -2147483521
	jg	r1, r2, .LBB215_40
	jmp	.LBB215_22
.LBB215_22:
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
	jmp	.LBB215_40
.LBB215_23:
	mov	r1, r0
add	r1, -2147483648
	mov	r2, -2147483521
	jg	r1, r2, .LBB215_40
	jmp	.LBB215_24
.LBB215_24:
add	r0, 2147483600
	inline execute store success score rax vm_regs unless score r0 vm_regs matches -2147483638..
	jmp	.LBB215_40
.LBB215_25:
	mov	r1, r0
add	r1, -2147483648
	mov	r2, -2147483521
	jg	r1, r2, .LBB215_40
	jmp	.LBB215_26
.LBB215_26:
add	r0, 2147483615
	inline execute store success score rax vm_regs unless score r0 vm_regs matches -2147483554..
	jmp	.LBB215_40
.LBB215_27:
	mov	r1, r0
add	r1, -2147483648
	mov	r2, -2147483521
	jg	r1, r2, .LBB215_40
	jmp	.LBB215_28
.LBB215_28:
add	r0, 2147483551
	inline execute store success score rax vm_regs unless score r0 vm_regs matches -2147483622..
	jmp	.LBB215_40
.LBB215_29:
	mov	r1, r0
add	r1, -2147483648
	mov	r2, -2147483521
	jg	r1, r2, .LBB215_40
	jmp	.LBB215_30
.LBB215_30:
add	r0, 2147483616
	inline execute store success score rax vm_regs unless score r0 vm_regs matches -2147483553..
	jmp	.LBB215_40
.LBB215_31:
	mov	r1, r0
add	r1, 2147483521
	mov	r2, 2147483554
	jl	r1, r2, .LBB215_40
	jmp	.LBB215_32
.LBB215_32:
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
	jmp	.LBB215_40
.LBB215_33:
	mov	r1, r0
add	r1, -2147483648
	mov	r2, -2147483521
	jg	r1, r2, .LBB215_40
	jmp	.LBB215_34
.LBB215_34:
	mov	r1, r0
add	r1, 2147483639
	mov	r2, -2147483624
	jl	r1, r2, .LBB215_39
	jmp	.LBB215_40
.LBB215_35:
	mov	r1, r0
add	r1, -2147483648
	mov	r2, -2147483521
	jg	r1, r2, .LBB215_40
	jmp	.LBB215_36
.LBB215_36:
add	r0, 2147483583
	inline execute store success score rax vm_regs unless score r0 vm_regs matches -2147483622..
	jmp	.LBB215_40
.LBB215_37:
	mov	r1, r0
add	r1, -2147483648
	mov	r2, -2147483521
	jg	r1, r2, .LBB215_40
	jmp	.LBB215_38
.LBB215_38:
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
	jmp	.LBB215_40
.LBB215_39:                             // %switch.lookup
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
.LBB215_40:                             // %ispunct.exit
	rem	rax, 2
	ret
// -- End function
// -- Begin function wctrans
wctrans:                                // @wctrans
// %bb.0:
	mov	r2, r0
	rem	r2, 4
	jz	r2, .LBB216_2
	jmp	.LBB216_1
.LBB216_1:
	mov	r1, [r0]
	rem	r1, 256
	mov	r3, mcasm_static_20e303abb5656dc1621a054e1f60055b
	mov	r5, r1
	mov	r4, r0
	jmp	.LBB216_7
.LBB216_2:
	mov	r1, [r0]
	mov	r6, 1869377396
	mov	r3, mcasm_static_20e303abb5656dc1621a054e1f60055b
	mov	r5, r1
	mov	r4, r0
	jne	r1, r6, .LBB216_7
	jmp	.LBB216_3
.LBB216_3:                              // %.preheader5.i.preheader
	mov	r5, -2139062144
	mov	r4, r0
.LBB216_4:                              // %.preheader5.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r7, 16843008
	sub	r7, r6
	mov	t4, r7
	mov	t5, r6
	call	__mcasm_and_255
	mov	r6, rax
	mov	r7, 16843008
	sub	r7, r6
	mov	r6, r7
	div	r6, 32768
	rem	r6, 2
	mul	r6, 32768
	mov	t0, r7
	div	t0, 128
	rem	t0, 2
	mul	t0, 128
	add	t0, r6
	mov	r6, r7
	div	r6, 8388608
	rem	r6, 2
	mul	r6, 8388608
	add	r6, t0
	div	r7, 1073741824
	div	r7, 2
	mul	r7, -2147483648
	add	r7, r6
	mov	rax, 1
	jne	r7, r5, .LBB216_26
	jmp	.LBB216_5
.LBB216_5:                              //   in Loop: Header=BB216_4 Depth=1
add	r4, 4
add	r3, 4
	mov	r6, [r4]
	mov	r7, [r3]
	je	r6, r7, .LBB216_4
	jmp	.LBB216_6
.LBB216_6:
	mov	r5, r6
.LBB216_7:
	mov	r7, r5
	rem	r7, 256
	mov	r6, 0
	jz	r7, .LBB216_12
	jmp	.LBB216_8
.LBB216_8:                              // %.preheader.i.preheader
add	r4, 1
.LBB216_9:                              // %.preheader.i
                                        // =>This Inner Loop Header: Depth=1
	mov	r7, [r3]
	rem	r7, 256
	mov	t0, r5
	rem	t0, 256
	mov	r6, r5
	jne	t0, r7, .LBB216_11
	jmp	.LBB216_10
.LBB216_10:                             //   in Loop: Header=BB216_9 Depth=1
	mov	r5, [r4]
add	r3, 1
	rem	r5, 256
add	r4, 1
	mov	r6, 0
	jnz	r5, .LBB216_9
	jmp	.LBB216_11
.LBB216_11:
	rem	r6, 256
.LBB216_12:                             // %strcmp.exit
	mov	r3, [r3]
	rem	r3, 256
	mov	rax, 1
	je	r6, r3, .LBB216_26
	jmp	.LBB216_13
.LBB216_13:
	mov	r3, mcasm_static_493d25e9f43aff9f5a59d4be33c0e8f4
	jnz	r2, .LBB216_19
	jmp	.LBB216_14
.LBB216_14:
	mov	r1, [r0]
	mov	r2, 1886744436
	jne	r1, r2, .LBB216_19
	jmp	.LBB216_15
.LBB216_15:                             // %.preheader5.i2.preheader
	mov	r1, -2139062144
.LBB216_16:                             // %.preheader5.i2
                                        // =>This Inner Loop Header: Depth=1
	mov	r4, 16843008
	sub	r4, r2
	mov	t4, r4
	mov	t5, r2
	call	__mcasm_and_255
	mov	r2, rax
	mov	r4, 16843008
	sub	r4, r2
	mov	r2, r4
	div	r2, 32768
	rem	r2, 2
	mul	r2, 32768
	mov	r5, r4
	div	r5, 128
	rem	r5, 2
	mul	r5, 128
	add	r5, r2
	mov	r2, r4
	div	r2, 8388608
	rem	r2, 2
	mul	r2, 8388608
	add	r2, r5
	div	r4, 1073741824
	div	r4, 2
	mul	r4, -2147483648
	add	r4, r2
	jne	r4, r1, .LBB216_25
	jmp	.LBB216_17
.LBB216_17:                             //   in Loop: Header=BB216_16 Depth=1
add	r0, 4
add	r3, 4
	mov	r2, [r0]
	mov	r4, [r3]
	je	r2, r4, .LBB216_16
	jmp	.LBB216_18
.LBB216_18:
	mov	r1, r2
.LBB216_19:
	mov	r4, r1
	rem	r4, 256
	mov	rax, 0
	mov	r2, 0
	jz	r4, .LBB216_24
	jmp	.LBB216_20
.LBB216_20:                             // %.preheader.i1.preheader
add	r0, 1
.LBB216_21:                             // %.preheader.i1
                                        // =>This Inner Loop Header: Depth=1
	mov	r4, [r3]
	rem	r4, 256
	mov	r5, r1
	rem	r5, 256
	mov	r2, r1
	jne	r5, r4, .LBB216_23
	jmp	.LBB216_22
.LBB216_22:                             //   in Loop: Header=BB216_21 Depth=1
	mov	r1, [r0]
add	r3, 1
	rem	r1, 256
add	r0, 1
	mov	r2, 0
	jnz	r1, .LBB216_21
	jmp	.LBB216_23
.LBB216_23:
	rem	r2, 256
.LBB216_24:                             // %strcmp.exit3
	mov	r0, [r3]
	rem	r0, 256
	jne	r2, r0, .LBB216_26
	jmp	.LBB216_25
.LBB216_25:                             // %strcmp.exit3.thread
	mov	rax, 2
.LBB216_26:                             // %strcmp.exit.thread
	ret
// -- End function
// -- Begin function towctrans
towctrans:                              // @towctrans
// %bb.0:
	mov	r2, 2
	mov	rax, r0
	je	r1, r2, .LBB217_5
	jmp	.LBB217_1
.LBB217_1:
	mov	r0, 1
	jne	r1, r0, .LBB217_8
	jmp	.LBB217_2
.LBB217_2:
	mov	r0, rax
add	r0, -2147483648
	mov	r1, -2147483521
	jg	r0, r1, .LBB217_8
	jmp	.LBB217_3
.LBB217_3:
	mov	r0, rax
add	r0, 2147483557
	mov	r1, 2147483622
	jl	r0, r1, .LBB217_8
	jmp	.LBB217_4
.LBB217_4:
add	rax, 32
	jmp	.LBB217_8
.LBB217_5:
	mov	r0, rax
add	r0, -2147483648
	mov	r1, -2147483521
	jg	r0, r1, .LBB217_8
	jmp	.LBB217_6
.LBB217_6:
	mov	r0, rax
add	r0, 2147483525
	mov	r1, 2147483622
	jl	r0, r1, .LBB217_8
	jmp	.LBB217_7
.LBB217_7:
add	rax, -32
.LBB217_8:
	ret
// -- End function
static mcasm_static_e4b29910a820d721b23732f7918cbcda [67, 0]
static mcasm_static_e83f1b99bc63463317f5508201b13cc0 [67, 0]
static mcasm_static_96ffff71a98baf5014a44348cb3f4b87 [80, 79, 83, 73, 88, 0]
static mcasm_static_12f96fd4cacea9e4dda7106f695635f4 [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 127, 127, 127, 127, 127, 127, 127, 127]
static mcasm_static_c3b8aff2ff0d446f3c0288ecd8cf1388 [46, 0]
static mcasm_static_7d894084bf353ff2fe5030bde4cec553 [0]
static mcasm_static_ede937f9687b8a44f2b0d0e006cbbc1a [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
static mcasm_static_6325a853d2770b9580bc10289e3b8aaf [0]
static mcasm_static_894236415b05ec49b9b24d78bd23f0ef [0, 0, 0, 0]
static mcasm_static_645f5811ad2cee0fb5713eba523b226d [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
static mcasm_static_28babadaec4a536d2213510cbdb9eed2 [40, 110, 117, 108, 108, 41, 0]
static mcasm_static_432ac954ac162ee5eef20b46baf37591 [48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 0]
static mcasm_static_0961d829c75c9173f94a4eee25b45fd8 [0]
static mcasm_static_703dc987fde950a9a1a77e622af50a64 [78, 65, 78, 0]
static mcasm_static_0d981468e49a729f8303055d0c902ab3 [73, 78, 70, 0]
static mcasm_static_65c55511637fec06741d4398d1844614 [78, 97, 78, 0]
static mcasm_static_c2740cbaedfbdf30c447207c9753d286 [110, 97, 110, 0]
static mcasm_static_97d51ba1c831c9260ec9dc911cb3a7ef [73, 110, 102, 105, 110, 105, 116, 121, 0]
static mcasm_static_7bdf16df9bdb1c554a0569b0524e9b41 [105, 110, 102, 0]
static mcasm_static_6afd673aae47e31789a593f15218de6e [45, 73, 110, 102, 105, 110, 105, 116, 121, 0]
static mcasm_static_e049f6f243dce597b2093e5bd47e8dd5 [45, 105, 110, 102, 0]
static mcasm_static_76a14052bf9006dda5ae652fea85a995 [48, 48, 48, 49, 48, 50, 48, 51, 48, 52, 48, 53, 48, 54, 48, 55, 48, 56, 48, 57, 49, 48, 49, 49, 49, 50, 49, 51, 49, 52, 49, 53, 49, 54, 49, 55, 49, 56, 49, 57, 50, 48, 50, 49, 50, 50, 50, 51, 50, 52, 50, 53, 50, 54, 50, 55, 50, 56, 50, 57, 51, 48, 51, 49, 51, 50, 51, 51, 51, 52, 51, 53, 51, 54, 51, 55, 51, 56, 51, 57, 52, 48, 52, 49, 52, 50, 52, 51, 52, 52, 52, 53, 52, 54, 52, 55, 52, 56, 52, 57, 53, 48, 53, 49, 53, 50, 53, 51, 53, 52, 53, 53, 53, 54, 53, 55, 53, 56, 53, 57, 54, 48, 54, 49, 54, 50, 54, 51, 54, 52, 54, 53, 54, 54, 54, 55, 54, 56, 54, 57, 55, 48, 55, 49, 55, 50, 55, 51, 55, 52, 55, 53, 55, 54, 55, 55, 55, 56, 55, 57, 56, 48, 56, 49, 56, 50, 56, 51, 56, 52, 56, 53, 56, 54, 56, 55, 56, 56, 56, 57, 57, 48, 57, 49, 57, 50, 57, 51, 57, 52, 57, 53, 57, 54, 57, 55, 57, 56, 57, 57, 0]
static mcasm_static_4fffc39905d4019b822770c7f556f4fa [48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 0]
static mcasm_static_3ebe3c00c70225f056b134b06f771cfc [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
static mcasm_static_0c775f4563b99fb562a4db1e554ad98a [48, 48, 48, 49, 48, 50, 48, 51, 48, 52, 48, 53, 48, 54, 48, 55, 48, 56, 48, 57, 49, 48, 49, 49, 49, 50, 49, 51, 49, 52, 49, 53, 49, 54, 49, 55, 49, 56, 49, 57, 50, 48, 50, 49, 50, 50, 50, 51, 50, 52, 50, 53, 50, 54, 50, 55, 50, 56, 50, 57, 51, 48, 51, 49, 51, 50, 51, 51, 51, 52, 51, 53, 51, 54, 51, 55, 51, 56, 51, 57, 52, 48, 52, 49, 52, 50, 52, 51, 52, 52, 52, 53, 52, 54, 52, 55, 52, 56, 52, 57, 53, 48, 53, 49, 53, 50, 53, 51, 53, 52, 53, 53, 53, 54, 53, 55, 53, 56, 53, 57, 54, 48, 54, 49, 54, 50, 54, 51, 54, 52, 54, 53, 54, 54, 54, 55, 54, 56, 54, 57, 55, 48, 55, 49, 55, 50, 55, 51, 55, 52, 55, 53, 55, 54, 55, 55, 55, 56, 55, 57, 56, 48, 56, 49, 56, 50, 56, 51, 56, 52, 56, 53, 56, 54, 56, 55, 56, 56, 56, 57, 57, 48, 57, 49, 57, 50, 57, 51, 57, 52, 57, 53, 57, 54, 57, 55, 57, 56, 57, 57]
static mcasm_static_0862a8094393a742d9b41d995a13458e [0, 0, 0, 0]
static mcasm_static_c36e2a1e9dbe54145ed78edb6b5912ff [0, 0, 0, 0]
static mcasm_static_ca5f529f6c5e2ada87af866f3afd4691 [97, 108, 110, 117, 109, 0]
static mcasm_static_6e930da40c57747a9f058f5b0621d77d [97, 108, 112, 104, 97, 0]
static mcasm_static_c0b0574bb5ad5fdcfed28d121c7f4de1 [98, 108, 97, 110, 107, 0]
static mcasm_static_e90520f26940b2a24e2b0e431c57918a [99, 110, 116, 114, 108, 0]
static mcasm_static_846c5cbe41e437839fc1132af02a9f04 [100, 105, 103, 105, 116, 0]
static mcasm_static_1de19e6c9d1c0fe73e03a076056420c0 [103, 114, 97, 112, 104, 0]
static mcasm_static_85b9583d7ccc0af9f877eb5b6a402e49 [108, 111, 119, 101, 114, 0]
static mcasm_static_e40f54355a07635f70a1780b3c56d752 [112, 114, 105, 110, 116, 0]
static mcasm_static_377e42fd0ec518cab0e5fdc2c9a83683 [112, 117, 110, 99, 116, 0]
static mcasm_static_979d903cf6bd2985e343a2be49740644 [115, 112, 97, 99, 101, 0]
static mcasm_static_2bbaa091a89767d8568b647a73ebfc4e [117, 112, 112, 101, 114, 0]
static mcasm_static_499c98980ea1a0857bbeb090f75a2ffa [120, 100, 105, 103, 105, 116, 0]
static mcasm_static_20e303abb5656dc1621a054e1f60055b [116, 111, 108, 111, 119, 101, 114, 0]
static mcasm_static_493d25e9f43aff9f5a59d4be33c0e8f4 [116, 111, 117, 112, 112, 101, 114, 0]
static mcasm_static_401092d9105c7ee23790cbe94d5d7ea6 [0, 0, 0, 0, 0, 0, 0, 0]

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

export _ll_shared:z/__mc_str_begin_rt_0:
    inline data modify storage std:vm s1 set value {str: "", next: ""}
    inline $data modify storage std:vm s1.str set from storage std:vm char2str_map."$(a)"
	ret

export _ll_shared:z/__mc_str_begin_rt_1:
    inline $data modify storage std:vm s1.next set from storage std:vm char2str_map."$(a)"
    inline function std:_internal/merge_string with storage std:vm s1
	ret
