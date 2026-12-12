# Internal: Disable Shift/Symbols layer and re-render virtual keyboard

scoreboard players set input_shift vm_regs 0
return run function std:_internal/input_keyboard_render
