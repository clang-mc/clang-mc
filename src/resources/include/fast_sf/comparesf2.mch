#once

#define __cmpsf2 __lesf2
#define __eqsf2 __lesf2
#define __ltsf2 __lesf2
#define __nesf2 __lesf2
#define __gtsf2 __gesf2

// int __unordsf2(float a, float b)
// Returns 1 if either operand is NaN, else 0.
__unordsf2:
    mov t0, r0
    inline execute if score t0 vm_regs matches ..-1 run scoreboard players add t0 vm_regs 2147483647
    inline execute if score r0 vm_regs matches ..-1 run scoreboard players add t0 vm_regs 1
    mov t1, r1
    inline execute if score t1 vm_regs matches ..-1 run scoreboard players add t1 vm_regs 2147483647
    inline execute if score r1 vm_regs matches ..-1 run scoreboard players add t1 vm_regs 1
    mov rax, 1
    jg t0, 2139095040, .nan
    jg t1, 2139095040, .nan
    mov rax, 0
.nan:
    ret

// int __lesf2(float a, float b)
// Returns -1 (a < b), 0 (a == b), 1 (a > b or NaN).
__lesf2:
    mov t0, r0
    inline execute if score t0 vm_regs matches ..-1 run scoreboard players add t0 vm_regs 2147483647
    inline execute if score r0 vm_regs matches ..-1 run scoreboard players add t0 vm_regs 1
    mov t1, r1
    inline execute if score t1 vm_regs matches ..-1 run scoreboard players add t1 vm_regs 2147483647
    inline execute if score r1 vm_regs matches ..-1 run scoreboard players add t1 vm_regs 1
    jg t0, 2139095040, .ret_unord
    jg t1, 2139095040, .ret_unord
    inline execute if score t0 vm_regs matches 0 if score t1 vm_regs matches 0 run scoreboard players set rax vm_regs 0
    inline execute if score t0 vm_regs matches 0 if score t1 vm_regs matches 0 run return 1
    je r0, r1, .ret_eq
    jl r0, 0, .a_neg
    jl r0, r1, .ret_lt
    mov rax, 1
    ret
.a_neg:
    jge r1, 0, .ret_lt
    jg r0, r1, .ret_lt
    mov rax, 1
    ret
.ret_unord:
    mov rax, 1
    ret
.ret_eq:
    mov rax, 0
    ret
.ret_lt:
    mov rax, -1
    ret

// int __gesf2(float a, float b)
// Returns -1 (a < b or NaN), 0 (a == b), 1 (a > b).
__gesf2:
    mov t0, r0
    inline execute if score t0 vm_regs matches ..-1 run scoreboard players add t0 vm_regs 2147483647
    inline execute if score r0 vm_regs matches ..-1 run scoreboard players add t0 vm_regs 1
    mov t1, r1
    inline execute if score t1 vm_regs matches ..-1 run scoreboard players add t1 vm_regs 2147483647
    inline execute if score r1 vm_regs matches ..-1 run scoreboard players add t1 vm_regs 1
    jg t0, 2139095040, .ret_lt
    jg t1, 2139095040, .ret_lt
    inline execute if score t0 vm_regs matches 0 if score t1 vm_regs matches 0 run scoreboard players set rax vm_regs 0
    inline execute if score t0 vm_regs matches 0 if score t1 vm_regs matches 0 run return 1
    je r0, r1, .ret_eq
    jl r0, 0, .a_neg
    jl r0, r1, .ret_lt
    mov rax, 1
    ret
.a_neg:
    jge r1, 0, .ret_lt
    jg r0, r1, .ret_lt
    mov rax, 1
    ret
.ret_eq:
    mov rax, 0
    ret
.ret_lt:
    mov rax, -1
    ret
