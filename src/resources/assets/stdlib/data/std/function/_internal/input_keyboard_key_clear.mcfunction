# Internal: Handle Clear key on virtual keyboard

data modify storage std:vm input.chars set value []
data modify storage std:vm input.esc_chars set value []
return run function std:_internal/input_keyboard_render
