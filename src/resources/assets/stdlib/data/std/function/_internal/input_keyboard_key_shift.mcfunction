# Internal: Toggle Shift state on virtual keyboard

execute if score input_shift vm_regs matches 0 run return run function std:_internal/input_keyboard_shift_on
scoreboard players set input_shift vm_regs 0
return run function std:_internal/input_keyboard_render
