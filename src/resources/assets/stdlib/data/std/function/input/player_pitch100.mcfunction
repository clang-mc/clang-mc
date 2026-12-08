# Prototype: int std:input/player_pitch100()
# Sample @s Rotation[1] (pitch) scaled by 100 into rax

scoreboard players set rax vm_regs 0
execute store result score rax vm_regs run data get entity @s Rotation[1] 100
