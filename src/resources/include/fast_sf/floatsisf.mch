#once

#include "compiler_rt/math"

// float __floatsisf(int a)
__floatsisf:
    je r0, 0, .ret_zero
    je r0, -2147483648, .ret_int_min
    mov t1, 0
    mov t0, r0
    jge r0, 0, .pos
    mov t1, 1
    mov t0, 0
    sub t0, r0
.pos:
    mov t2, 0
    mov t3, t0
    jl t3, 65536, .s4
    add t2, 16
    div t3, 65536
.s4:
    jl t3, 256, .s3
    add t2, 8
    div t3, 256
.s3:
    jl t3, 16, .s2
    add t2, 4
    div t3, 16
.s2:
    jl t3, 4, .s1
    add t2, 2
    div t3, 4
.s1:
    jl t3, 2, .s0
    add t2, 1
.s0:
    jg t2, 23, .shift_right
    mov r0, 23
    sub r0, t2
    inline execute store result score t4 vm_regs run function std:_internal/pow2u_helper
    mov t5, t0
    mul t5, t4
    sub t5, 8388608
    mov rax, t2
    add rax, 127
    mul rax, 8388608
    add rax, t5
    jmp .apply_sign
.shift_right:
    mov r0, t2
    sub r0, 23
    inline execute store result score t4 vm_regs run function std:_internal/pow2u_helper
    mov t5, t0
    div t5, t4
    mov t6, t0
    rem t6, t4
    mov t7, t4
    div t7, 2
    jg t6, t7, .round_up
    jne t6, t7, .round_done
    mov t3, t5
    rem t3, 2
    je t3, 0, .round_done
.round_up:
    add t5, 1
.round_done:
    sub t5, 8388608
    mov rax, t2
    add rax, 127
    mul rax, 8388608
    add rax, t5
.apply_sign:
    je t1, 0, .done
    add rax, -2147483648
.done:
    ret
.ret_zero:
    mov rax, 0
    ret
.ret_int_min:
    mov rax, -822083584
    ret
