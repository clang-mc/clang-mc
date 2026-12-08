# Internal: Handle Backspace key on virtual keyboard

data remove storage std:vm input.chars[-1]
data remove storage std:vm input.esc_chars[-1]
return run function std:_internal/input_keyboard_render
