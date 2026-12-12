# Prototype: int std:input/player_keys_nearest()
# Sample nearest player @p movement/action bitmask (MC 1.21.2+) into rax

scoreboard players set rax vm_regs 0
execute as @p run function std:input/player_keys
