#once

// int __declen(int value)
__declen:
    mov t0, r0
    jl r0, 0, .begin
    mul r0, -1
.begin:
    inline execute store result score rax vm_regs run function std:_internal/declen_helper
    rge t0, 0
    add rax, 1
    ret


// unsigned int __pow2u(unsigned int b)
#ifdef __CLANG_MC_MC263
#define __MC_POW2U_HELPER std:fpu_fn/pow2u_helper
__pow2u:
    mov rax, -1
    inline execute if score r0 vm_regs matches 0..30 store result score rax vm_regs run compute default integer std:bits/pow2_r0
    inline execute if score r0 vm_regs matches 31 run scoreboard players set rax vm_regs -2147483648
    ret
#endif
#ifndef __CLANG_MC_MC263
#define __MC_POW2U_HELPER std:_internal/pow2u_helper
__pow2u:
    inline execute store result score rax vm_regs run function __MC_POW2U_HELPER
    ret
#endif
