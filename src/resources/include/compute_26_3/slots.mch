#once

// ---- <mcfpu.h> standard-ABI helpers (r0 -> slot / rax) ----
__mcfpu_isqrt:
    inline function std:fpu_fn/isqrt
    ret

__mcfpu_read_r_f32:
    inline function std:fpu_fn/pack_r
    ret

__mcfpu_hypotf:
    inline scoreboard players operation t0 vm_regs = r0 vm_regs
    inline function std:fpu_fn/unpack_a
    inline scoreboard players operation t0 vm_regs = r1 vm_regs
    inline function std:fpu_fn/unpack_b
    inline data modify storage std:vm fpu_r set compute default float std:fpu/hypot
    inline function std:fpu_fn/pack_r
    ret

__mcfpu_length3f:
    inline scoreboard players operation t0 vm_regs = r0 vm_regs
    inline function std:fpu_fn/unpack_a
    inline scoreboard players operation t0 vm_regs = r1 vm_regs
    inline function std:fpu_fn/unpack_b
    inline scoreboard players operation t0 vm_regs = r2 vm_regs
    inline function std:fpu_fn/unpack_c
    inline data modify storage std:vm fpu_r set compute default float std:fpu/length3
    inline function std:fpu_fn/pack_r
    ret

__mcfpu_load_a_int:
    inline data modify storage std:vm fpu_a set compute default float std:fpu/from_r0
    ret

__mcfpu_load_a_bits:
    inline scoreboard players operation t0 vm_regs = r0 vm_regs
    inline function std:fpu_fn/unpack_a
    ret

__mcfpu_load_b_int:
    inline data modify storage std:vm fpu_b set compute default float std:fpu/from_r0
    ret

__mcfpu_load_b_bits:
    inline scoreboard players operation t0 vm_regs = r0 vm_regs
    inline function std:fpu_fn/unpack_b
    ret

__mcfpu_load_c_int:
    inline data modify storage std:vm fpu_c set compute default float std:fpu/from_r0
    ret

__mcfpu_load_c_bits:
    inline scoreboard players operation t0 vm_regs = r0 vm_regs
    inline function std:fpu_fn/unpack_c
    ret

__mcfpu_load_a0_int:
    inline data modify storage std:vm fpu_a0 set compute default float std:fpu/from_r0
    ret

__mcfpu_load_a0_bits:
    inline scoreboard players operation t0 vm_regs = r0 vm_regs
    inline function std:fpu_fn/unpack_a0
    ret

__mcfpu_load_a1_int:
    inline data modify storage std:vm fpu_a1 set compute default float std:fpu/from_r0
    ret

__mcfpu_load_a1_bits:
    inline scoreboard players operation t0 vm_regs = r0 vm_regs
    inline function std:fpu_fn/unpack_a1
    ret

__mcfpu_load_a2_int:
    inline data modify storage std:vm fpu_a2 set compute default float std:fpu/from_r0
    ret

__mcfpu_load_a2_bits:
    inline scoreboard players operation t0 vm_regs = r0 vm_regs
    inline function std:fpu_fn/unpack_a2
    ret

__mcfpu_load_a3_int:
    inline data modify storage std:vm fpu_a3 set compute default float std:fpu/from_r0
    ret

__mcfpu_load_a3_bits:
    inline scoreboard players operation t0 vm_regs = r0 vm_regs
    inline function std:fpu_fn/unpack_a3
    ret

__mcfpu_load_b0_int:
    inline data modify storage std:vm fpu_b0 set compute default float std:fpu/from_r0
    ret

__mcfpu_load_b0_bits:
    inline scoreboard players operation t0 vm_regs = r0 vm_regs
    inline function std:fpu_fn/unpack_b0
    ret

__mcfpu_load_b1_int:
    inline data modify storage std:vm fpu_b1 set compute default float std:fpu/from_r0
    ret

__mcfpu_load_b1_bits:
    inline scoreboard players operation t0 vm_regs = r0 vm_regs
    inline function std:fpu_fn/unpack_b1
    ret

__mcfpu_load_b2_int:
    inline data modify storage std:vm fpu_b2 set compute default float std:fpu/from_r0
    ret

__mcfpu_load_b2_bits:
    inline scoreboard players operation t0 vm_regs = r0 vm_regs
    inline function std:fpu_fn/unpack_b2
    ret

__mcfpu_load_b3_int:
    inline data modify storage std:vm fpu_b3 set compute default float std:fpu/from_r0
    ret

__mcfpu_load_b3_bits:
    inline scoreboard players operation t0 vm_regs = r0 vm_regs
    inline function std:fpu_fn/unpack_b3
    ret

// ---- MC 26.3 `/compute` dynamic shifts (available via <mcfpu.h> after bits.mch retirement) ----
__mcfpu_shl:
    inline execute if score r1 vm_regs matches 0..30 store result score t0 vm_regs run compute default integer std:bits/pow2_r1
    inline execute if score r1 vm_regs matches 0..30 run scoreboard players operation rax vm_regs = r0 vm_regs
    inline execute if score r1 vm_regs matches 0..30 run scoreboard players operation rax vm_regs *= t0 vm_regs
    inline execute if score r1 vm_regs matches 0..30 run return 1
    inline execute if score r1 vm_regs matches 31 run scoreboard players set t0 vm_regs -2147483648
    inline execute if score r1 vm_regs matches 31 run scoreboard players operation rax vm_regs = r0 vm_regs
    inline execute if score r1 vm_regs matches 31 run scoreboard players operation rax vm_regs *= t0 vm_regs
    inline execute if score r1 vm_regs matches 31 run return 1
    inline scoreboard players set rax vm_regs 0
    ret

__mcfpu_sar:
    inline execute if score r1 vm_regs matches 0..30 store result score rax vm_regs run compute default integer std:bits/sar_r0_r1
    inline execute if score r1 vm_regs matches 0..30 run return 1
    inline execute if score r1 vm_regs matches 31 if score r0 vm_regs matches ..-1 run scoreboard players set rax vm_regs -1
    inline execute if score r1 vm_regs matches 31 if score r0 vm_regs matches 0.. run scoreboard players set rax vm_regs 0
    inline execute if score r1 vm_regs matches 31 run return 1
    inline scoreboard players set rax vm_regs 0
    ret

__mcfpu_shr:
    inline execute if score r1 vm_regs matches 0 run scoreboard players operation rax vm_regs = r0 vm_regs
    inline execute if score r1 vm_regs matches 0 run return 1
    inline execute if score r1 vm_regs matches 1..30 if score r0 vm_regs matches 0.. store result score rax vm_regs run compute default integer std:bits/sar_r0_r1
    inline execute if score r1 vm_regs matches 1..30 if score r0 vm_regs matches ..-1 store result score rax vm_regs run compute default integer std:bits/shr_neg_r0_r1
    inline execute if score r1 vm_regs matches 1..30 run return 1
    inline execute if score r1 vm_regs matches 31 if score r0 vm_regs matches ..-1 run scoreboard players set rax vm_regs 1
    inline execute if score r1 vm_regs matches 31 if score r0 vm_regs matches 0.. run scoreboard players set rax vm_regs 0
    inline execute if score r1 vm_regs matches 31 run return 1
    inline scoreboard players set rax vm_regs 0
    ret
