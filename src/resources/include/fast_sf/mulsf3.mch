#once

#include "compiler_rt/math"

// float __mulsf3(float a, float b)
__mulsf3:
    mov t1, 0
    mov t0, r0
    jge r0, 0, .a_pos
    mov t1, 1
    add t0, -2147483648
.a_pos:
    mov t3, 0
    mov t2, r1
    jge r1, 0, .b_pos
    mov t3, 1
    add t2, -2147483648
.b_pos:
    mov t4, 0
    je t1, t3, .sign_ok
    mov t4, 1
.sign_ok:
    jg t0, 2139095040, .ret_nan
    jg t2, 2139095040, .ret_nan
    je t0, 2139095040, .a_inf
    je t2, 2139095040, .b_inf
    je t0, 0, .ret_zero
    je t2, 0, .ret_zero
    mov r2, t0
    div r2, 8388608
    mov r3, t0
    rem r3, 8388608
    jg r2, 0, .a_norm
    mov r7, 0
    mov r6, r3
    jl r6, 65536, .as4
    add r7, 16
    div r6, 65536
.as4:
    jl r6, 256, .as3
    add r7, 8
    div r6, 256
.as3:
    jl r6, 16, .as2
    add r7, 4
    div r6, 16
.as2:
    jl r6, 4, .as1
    add r7, 2
    div r6, 4
.as1:
    jl r6, 2, .as0
    add r7, 1
.as0:
    mov r0, 23
    sub r0, r7
    inline execute store result score r6 vm_regs run function std:_internal/pow2u_helper
    mul r3, r6
    mov r2, r7
    sub r2, 22
    jmp .unpack_b
.a_norm:
    add r3, 8388608
.unpack_b:
    mov r4, t2
    div r4, 8388608
    mov r5, t2
    rem r5, 8388608
    jg r4, 0, .b_norm
    mov r7, 0
    mov r6, r5
    jl r6, 65536, .bs4
    add r7, 16
    div r6, 65536
.bs4:
    jl r6, 256, .bs3
    add r7, 8
    div r6, 256
.bs3:
    jl r6, 16, .bs2
    add r7, 4
    div r6, 16
.bs2:
    jl r6, 4, .bs1
    add r7, 2
    div r6, 4
.bs1:
    jl r6, 2, .bs0
    add r7, 1
.bs0:
    mov r0, 23
    sub r0, r7
    inline execute store result score r6 vm_regs run function std:_internal/pow2u_helper
    mul r5, r6
    mov r4, r7
    sub r4, 22
    jmp .mul_sigs
.b_norm:
    add r5, 8388608
.mul_sigs:
    add r2, r4
    sub r2, 127
    mov t0, r3
    div t0, 4096
    mov t1, r3
    rem t1, 4096
    mov t2, r5
    div t2, 4096
    mov t3, r5
    rem t3, 4096
    mov t5, t1
    mul t5, t3
    mov t6, t0
    mul t6, t3
    mov t7, t1
    mul t7, t2
    add t6, t7
    mov r6, t5
    div r6, 4096
    add t6, r6
    mul t0, t2
    mov r6, t6
    div r6, 4096
    add t0, r6
    mov r7, t5
    rem r7, 4096
    mov t2, t6
    rem t2, 4096
    mul t2, 4096
    add t2, r7
    jl t0, 8388608, .norm_shift
    add r2, 1
    jmp .check_exp
.norm_shift:
    mul t0, 2
    jl t2, 8388608, .lo_shifted
    add t0, 1
    sub t2, 8388608
.lo_shifted:
    mul t2, 2
.check_exp:
    jge r2, 1, .normal_round
    jl r2, -23, .ret_zero
    mov r0, 1
    sub r0, r2
    inline execute store result score r6 vm_regs run function std:_internal/pow2u_helper
    mov r7, t0
    div r7, r6
    mov r4, t0
    rem r4, r6
    mov r5, r6
    div r5, 2
    jg r4, r5, .sub_round_up
    jne r4, r5, .sub_round_done
    jg t2, 0, .sub_round_up
    mov r3, r7
    rem r3, 2
    je r3, 0, .sub_round_done
.sub_round_up:
    add r7, 1
.sub_round_done:
    mov rax, r7
    jmp .apply_sign
.normal_round:
    jge r2, 255, .ret_inf
    jg t2, 8388608, .norm_round_up
    jne t2, 8388608, .norm_round_done
    mov r3, t0
    rem r3, 2
    je r3, 0, .norm_round_done
.norm_round_up:
    add t0, 1
.norm_round_done:
    jl t0, 16777216, .no_carry
    mov t0, 8388608
    add r2, 1
    jge r2, 255, .ret_inf
.no_carry:
    sub t0, 8388608
    mov rax, r2
    mul rax, 8388608
    add rax, t0
.apply_sign:
    je t4, 0, .done
    add rax, -2147483648
.done:
    ret
.a_inf:
    je t2, 0, .ret_nan
    jmp .ret_inf
.b_inf:
    je t0, 0, .ret_nan
.ret_inf:
    mov rax, 2139095040
    je t4, 0, .ret_inf_done
    add rax, -2147483648
.ret_inf_done:
    ret
.ret_zero:
    mov rax, 0
    je t4, 0, .ret_zero_done
    mov rax, -2147483648
.ret_zero_done:
    ret
.ret_nan:
    mov rax, 2143289344
    ret
