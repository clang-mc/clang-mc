# Unpack IEEE-754 float bits in t0 -> storage std:vm fpu_b2
execute if score t0 vm_regs matches 0.. run scoreboard players set fpu_sgn vm_regs 1
execute if score t0 vm_regs matches 0.. run scoreboard players operation t1 vm_regs = t0 vm_regs
execute if score t0 vm_regs matches ..-1 run scoreboard players set fpu_sgn vm_regs -1
execute if score t0 vm_regs matches ..-1 run scoreboard players operation t1 vm_regs = t0 vm_regs
execute if score t0 vm_regs matches ..-1 run scoreboard players add t1 vm_regs 2147483647
execute if score t0 vm_regs matches ..-1 run scoreboard players add t1 vm_regs 1
scoreboard players set t2 vm_regs 8388608
scoreboard players operation fpu_exp vm_regs = t1 vm_regs
scoreboard players operation fpu_exp vm_regs /= t2 vm_regs
scoreboard players operation fpu_man vm_regs = t1 vm_regs
scoreboard players operation fpu_man vm_regs %= t2 vm_regs
execute if score fpu_exp vm_regs matches 1..254 run data modify storage std:vm fpu_b2 set compute default float std:fpu/unpack_normal
execute if score fpu_exp vm_regs matches 1..254 run return 1
execute if score fpu_exp vm_regs matches 0 if score fpu_man vm_regs matches 1.. run data modify storage std:vm fpu_b2 set compute default float std:fpu/unpack_subnormal
execute if score fpu_exp vm_regs matches 0 if score fpu_man vm_regs matches 1.. run return 1
execute if score fpu_exp vm_regs matches 0 if score fpu_sgn vm_regs matches 1 run data modify storage std:vm fpu_b2 set value 0.0f
execute if score fpu_exp vm_regs matches 0 if score fpu_sgn vm_regs matches -1 run data modify storage std:vm fpu_b2 set value -0.0f
