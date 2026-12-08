# Prototype: int std:input/length()
# Return input.text character length in rax and sync input_len

scoreboard players set rax vm_regs 0
execute store result score rax vm_regs run data get storage std:vm input.text
scoreboard players operation input_len vm_regs = rax vm_regs
