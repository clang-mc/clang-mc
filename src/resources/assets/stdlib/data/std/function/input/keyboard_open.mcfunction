# Prototype: void std:input/keyboard_open()
# Open English QWERTY virtual keyboard in chat using non-OP /trigger std_input_kb

scoreboard objectives add std_input_kb trigger
scoreboard players set @a std_input_kb 0
data modify storage std:vm input.text set value ""
data modify storage std:vm input.chars set value []
data modify storage std:vm input.esc_chars set value []
scoreboard players set input_len vm_regs 0
scoreboard players set input_shift vm_regs 0
scoreboard players set input_open vm_regs 1
scoreboard players set input_ready vm_regs 0
scoreboard players set input_source vm_regs 0
scoreboard players enable @a std_input_kb
function std:_internal/input_keyboard_render
