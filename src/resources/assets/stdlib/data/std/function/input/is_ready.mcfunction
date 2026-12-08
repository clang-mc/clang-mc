# Prototype: int std:input/is_ready()
# Return 1 in rax if input buffer has unread submitted text, else 0

scoreboard players operation rax vm_regs = input_ready vm_regs
