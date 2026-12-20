# Pack finite NBT float storage std:vm fpu_r -> IEEE-754 i32 bits in rax
data modify storage std:vm fpu_abs set compute default float std:fpu/abs_r
execute store success score fpu_cmp vm_regs store result score fpu_sgn vm_regs run compute default float std:fpu/is_neg_r
execute if score fpu_cmp vm_regs matches 0 run scoreboard players set rax vm_regs 0
execute if score fpu_cmp vm_regs matches 0 run return 1
execute store result score fpu_lo vm_regs run compute default float std:fpu/exponent_start
execute store result score fpu_lo vm_regs run compute default float std:fpu/exponent_64
execute store result score fpu_lo vm_regs run compute default float std:fpu/exponent_32
execute store result score fpu_lo vm_regs run compute default float std:fpu/exponent_16
execute store result score fpu_lo vm_regs run compute default float std:fpu/exponent_8
execute store result score fpu_lo vm_regs run compute default float std:fpu/exponent_4
execute store result score fpu_lo vm_regs run compute default float std:fpu/exponent_2
execute store result score fpu_lo vm_regs run compute default float std:fpu/exponent_1
scoreboard players set t2 vm_regs -2147483648
execute if score fpu_lo vm_regs matches -127 store result score rax vm_regs run compute default integer std:fpu_int/sig_subnormal
execute if score fpu_lo vm_regs matches -127 if score fpu_sgn vm_regs matches 1 run scoreboard players operation rax vm_regs += t2 vm_regs
execute if score fpu_lo vm_regs matches -127 run return 1
execute store result score fpu_sig vm_regs run compute default integer std:fpu_int/sig_normal
execute store result score rax vm_regs run compute default integer std:fpu_int/pack_normal
