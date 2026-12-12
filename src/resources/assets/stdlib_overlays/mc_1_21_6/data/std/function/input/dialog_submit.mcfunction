# Prototype: void std:input/dialog_submit(macro {text: "..."})
# Store submitted dialog text into storage std:vm input.text and mark ready

$data modify storage std:vm input.text set value "$(text)"
scoreboard players set input_len vm_regs 0
execute store result score input_len vm_regs run data get storage std:vm input.text
scoreboard players set input_ready vm_regs 1
scoreboard players set input_source vm_regs 2
scoreboard players set input_open vm_regs 0
