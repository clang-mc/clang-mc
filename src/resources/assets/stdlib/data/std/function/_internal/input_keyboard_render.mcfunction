# Internal: Render English QWERTY virtual keyboard in chat

execute if score input_open vm_regs matches 0 run return 1
tellraw @a {"text":"\n\n\n"}
tellraw @a ["",{"text":"> ","color":"gray"},{"storage":"std:vm","nbt":"input.chars[]","separator":"","interpret":true,"color":"white"},{"text":"_","color":"aqua"}]
execute if score input_shift vm_regs matches 1 run return run function std:_internal/input_keyboard_render_upper
execute if score input_shift vm_regs matches 2 run return run function std:_internal/input_keyboard_render_symbols
return run function std:_internal/input_keyboard_render_lower
