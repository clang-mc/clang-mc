# Prototype: int std:input/consume_ready()
# Read input_ready into rax and clear input_ready to 0

scoreboard players operation rax vm_regs = input_ready vm_regs
scoreboard players set input_ready vm_regs 0
scoreboard players set input_source vm_regs 0
