#once

#include "compiler_rt/math"

// float __addsf3(float a, float b)
__addsf3:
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
    jge t0, t2, .ordered
    mov t4, t0
    mov t0, t2
    mov t2, t4
    mov t4, t1
    mov t1, t3
    mov t3, t4
.ordered:
    jg t0, 2139095040, .ret_nan
    je t0, 2139095040, .a_inf
    je t2, 0, .b_zero
    mov r2, t0
    div r2, 8388608
    mov r3, t0
    rem r3, 8388608
    jg r2, 0, .a_norm
    mov r2, 1
    jmp .unpack_b
.a_norm:
    add r3, 8388608
.unpack_b:
    mov r4, t2
    div r4, 8388608
    mov r5, t2
    rem r5, 8388608
    jg r4, 0, .b_norm
    mov r4, 1
    jmp .align
.b_norm:
    add r5, 8388608
.align:
    mov t4, r3
    mul t4, 8
    mov t6, r2
    sub t6, r4
    je t6, 0, .diff0
    je t6, 1, .diff1
    je t6, 2, .diff2
    je t6, 3, .diff3
    jge t6, 27, .diff_huge
    mov r0, t6
    sub r0, 3
    inline execute store result score r6 vm_regs run function std:_internal/pow2u_helper
    mov t5, r5
    div t5, r6
    mov r7, r5
    rem r7, r6
    je r7, 0, .aligned
    mov r4, t5
    rem r4, 2
    jne r4, 0, .aligned
    add t5, 1
    jmp .aligned
.diff0:
    mov t5, r5
    mul t5, 8
    jmp .aligned
.diff1:
    mov t5, r5
    mul t5, 4
    jmp .aligned
.diff2:
    mov t5, r5
    mul t5, 2
    jmp .aligned
.diff3:
    mov t5, r5
    jmp .aligned
.diff_huge:
    mov t5, 1
.aligned:
    jne t1, t3, .opp_sign
    add t4, t5
    jl t4, 134217728, .round
    mov r6, t4
    rem r6, 2
    div t4, 2
    add r2, 1
    je r6, 0, .round
    mov r7, t4
    rem r7, 2
    jne r7, 0, .round
    add t4, 1
    jmp .round
.opp_sign:
    sub t4, t5
    je t4, 0, .ret_pos_zero
    jge t4, 67108864, .round
    jle r2, 1, .round
    mov r6, 0
    mov r7, t4
    jl r7, 65536, .s4
    add r6, 16
    div r7, 65536
.s4:
    jl r7, 256, .s3
    add r6, 8
    div r7, 256
.s3:
    jl r7, 16, .s2
    add r6, 4
    div r7, 16
.s2:
    jl r7, 4, .s1
    add r6, 2
    div r7, 4
.s1:
    jl r7, 2, .s0
    add r6, 1
.s0:
    mov r4, 26
    sub r4, r6
    mov r5, r2
    sub r5, 1
    jle r4, r5, .shift_ok
    mov r4, r5
.shift_ok:
    mov r0, r4
    inline execute store result score r6 vm_regs run function std:_internal/pow2u_helper
    mul t4, r6
    sub r2, r4
.round:
    mov r6, t4
    div r6, 8
    mov r7, t4
    rem r7, 8
    jg r7, 4, .round_up
    jne r7, 4, .round_done
    mov r4, r6
    rem r4, 2
    je r4, 0, .round_done
.round_up:
    add r6, 1
.round_done:
    jl r6, 16777216, .no_carry
    mov r6, 8388608
    add r2, 1
.no_carry:
    jge r2, 255, .ret_inf
    jl r6, 8388608, .pack_subnormal
    sub r6, 8388608
    mov rax, r2
    mul rax, 8388608
    add rax, r6
    jmp .apply_sign
.pack_subnormal:
    mov rax, r6
.apply_sign:
    je t1, 0, .done
    add rax, -2147483648
.done:
    ret
.a_inf:
    jne t2, 2139095040, .ret_a
    jne t1, t3, .ret_nan
    jmp .ret_a
.b_zero:
    je t0, 0, .both_zero
.ret_a:
    mov rax, t0
    je t1, 0, .ret_raw
    add rax, -2147483648
.ret_raw:
    ret
.both_zero:
    mov rax, 0
    jne t1, 1, .ret_zero_done
    jne t3, 1, .ret_zero_done
    mov rax, -2147483648
.ret_zero_done:
    ret
.ret_pos_zero:
    mov rax, 0
    ret
.ret_inf:
    mov rax, 2139095040
    je t1, 0, .ret_inf_done
    add rax, -2147483648
.ret_inf_done:
    ret
.ret_nan:
    mov rax, 2143289344
    ret
