#once

#include "compiler_rt/math"

// int __fixsfsi(float a)
__fixsfsi:
    mov t0, r0
    mov t1, 1
    jge r0, 0, .pos
    mov t1, -1
    add t0, -2147483648
.pos:
    mov t2, t0
    div t2, 8388608
    sub t2, 127
    jl t2, 0, .ret_zero
    jge t2, 31, .saturate
    mov t3, t0
    rem t3, 8388608
    add t3, 8388608
    jge t2, 23, .shift_left
    mov r0, 23
    sub r0, t2
    inline execute store result score t4 vm_regs run function std:_internal/pow2u_helper
    div t3, t4
    mul t3, t1
    mov rax, t3
    ret
.shift_left:
    mov r0, t2
    sub r0, 23
    inline execute store result score t4 vm_regs run function std:_internal/pow2u_helper
    mul t3, t4
    mul t3, t1
    mov rax, t3
    ret
.ret_zero:
    mov rax, 0
    ret
.saturate:
    jl t1, 0, .sat_min
    mov rax, 2147483647
    ret
.sat_min:
    mov rax, -2147483648
    ret
