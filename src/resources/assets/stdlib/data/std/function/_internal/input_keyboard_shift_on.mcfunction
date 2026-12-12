# Internal: Enable Shift state and re-render virtual keyboard

scoreboard players set input_shift vm_regs 1
return run function std:_internal/input_keyboard_render
