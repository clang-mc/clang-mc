# Prototype: int std:input/player_yaw100()
# Sample @s Rotation[0] (yaw) scaled by 100 into rax

scoreboard players set rax vm_regs 0
execute store result score rax vm_regs run data get entity @s Rotation[0] 100
