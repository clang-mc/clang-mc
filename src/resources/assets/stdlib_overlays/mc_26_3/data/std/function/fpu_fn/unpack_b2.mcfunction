# Unpack IEEE-754 float bits in t0 -> storage std:vm fpu_b2
execute store result score fpu_sgn vm_regs run compute default integer std:fpu_int/unpack_sign
execute store result score fpu_exp vm_regs run compute default integer std:fpu_int/unpack_exp
execute store result score fpu_man vm_regs run compute default integer std:fpu_int/unpack_man
execute if score fpu_exp vm_regs matches 1..254 run data modify storage std:vm fpu_b2 set compute default float std:fpu/unpack_normal
execute if score fpu_exp vm_regs matches 1..254 run return 1
execute if score fpu_exp vm_regs matches 0 if score fpu_man vm_regs matches 1.. run data modify storage std:vm fpu_b2 set compute default float std:fpu/unpack_subnormal
execute if score fpu_exp vm_regs matches 0 if score fpu_man vm_regs matches 1.. run return 1
execute if score fpu_exp vm_regs matches 0 if score fpu_sgn vm_regs matches 1 run data modify storage std:vm fpu_b2 set value 0.0f
execute if score fpu_exp vm_regs matches 0 if score fpu_sgn vm_regs matches -1 run data modify storage std:vm fpu_b2 set value -0.0f
