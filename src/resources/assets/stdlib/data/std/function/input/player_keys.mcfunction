# Prototype: int std:input/player_keys()
# Sample @s movement/action bitmask (MC 1.21.2+) into rax:
#   1=forward, 2=backward, 4=left, 8=right, 16=jump, 32=sneak, 64=sprint

scoreboard players set rax vm_regs 0
execute if predicate std:input/forward run scoreboard players add rax vm_regs 1
execute if predicate std:input/backward run scoreboard players add rax vm_regs 2
execute if predicate std:input/left run scoreboard players add rax vm_regs 4
execute if predicate std:input/right run scoreboard players add rax vm_regs 8
execute if predicate std:input/jump run scoreboard players add rax vm_regs 16
execute if predicate std:input/sneak run scoreboard players add rax vm_regs 32
execute if predicate std:input/sprint run scoreboard players add rax vm_regs 64
