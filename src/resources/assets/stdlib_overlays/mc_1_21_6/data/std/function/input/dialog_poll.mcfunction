# Prototype: int std:input/dialog_poll()
# Poll pending dialog submission in storage std:vm input.dlg; return 1 in rax if submitted, else 0

scoreboard players set rax vm_regs 0
execute if data storage std:vm {input:{dlg:{done:1}}} run return run function std:_internal/input_dialog_commit
