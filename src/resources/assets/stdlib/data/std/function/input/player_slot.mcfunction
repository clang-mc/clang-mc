# Prototype: int std:input/player_slot()
# Sample @s selected hotbar slot (0..8) into rax (-1 if unavailable)

scoreboard players set rax vm_regs -1
execute store result score rax vm_regs run data get entity @s SelectedItemSlot
