# Internal: Toggle Symbols layer on virtual keyboard

execute if score input_shift vm_regs matches 2 run return run function std:_internal/input_keyboard_shift_off
scoreboard players set input_shift vm_regs 2
return run function std:_internal/input_keyboard_render
