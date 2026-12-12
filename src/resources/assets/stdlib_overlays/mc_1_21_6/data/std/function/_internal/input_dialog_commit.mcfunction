# Internal: Commit storage std:vm input.dlg.text into input.text on dialog submission

data modify storage std:vm input.text set from storage std:vm input.dlg.text
data modify storage std:vm input.dlg.done set value 0
scoreboard players set input_len vm_regs 0
execute store result score input_len vm_regs run data get storage std:vm input.text
scoreboard players set input_ready vm_regs 1
scoreboard players set input_source vm_regs 2
scoreboard players set input_open vm_regs 0
scoreboard players set rax vm_regs 1
