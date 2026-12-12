# Prototype: void std:input/clear()
# Clear current input buffer, pending characters, length, and state flags

scoreboard players set @a std_input_kb 0
data modify storage std:vm input.text set value ""
data modify storage std:vm input.chars set value []
data modify storage std:vm input.esc_chars set value []
data modify storage std:vm input.dlg set value {done: 0, text: ""}
scoreboard players set input_len vm_regs 0
scoreboard players set input_ready vm_regs 0
scoreboard players set input_source vm_regs 0
scoreboard players set input_open vm_regs 0
