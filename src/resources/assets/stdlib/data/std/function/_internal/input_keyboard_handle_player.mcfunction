# Internal: Dispatch queued /trigger std_input_kb action for executing player @s

scoreboard players operation input_tmp vm_regs = @s std_input_kb
scoreboard players set @s std_input_kb 0
execute if score input_tmp vm_regs matches 8 run return run function std:_internal/input_keyboard_key_backspace
execute if score input_tmp vm_regs matches 13 run return run function std:_internal/input_keyboard_key_enter
execute if score input_tmp vm_regs matches 14 run return run function std:_internal/input_keyboard_key_shift
execute if score input_tmp vm_regs matches 15 run return run function std:_internal/input_keyboard_key_sym
execute if score input_tmp vm_regs matches 27 run return run function std:_internal/input_keyboard_key_clear
execute if score input_tmp vm_regs matches 28 run return run function std:input/keyboard_close
execute if score input_tmp vm_regs matches 32..126 run return run function std:_internal/input_keyboard_key_char
