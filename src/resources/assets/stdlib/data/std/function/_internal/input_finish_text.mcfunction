# Internal: Measure input.text length into rax/input_len and set input_ready if non-empty

scoreboard players set rax vm_regs 0
execute store result score rax vm_regs run data get storage std:vm input.text
scoreboard players operation input_len vm_regs = rax vm_regs
scoreboard players set input_ready vm_regs 0
scoreboard players set input_source vm_regs 0
execute if score rax vm_regs matches 1.. run scoreboard players set input_ready vm_regs 1
execute if score rax vm_regs matches 1.. run scoreboard players set input_source vm_regs 3
