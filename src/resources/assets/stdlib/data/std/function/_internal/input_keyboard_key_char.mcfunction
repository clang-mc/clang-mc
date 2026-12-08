# Internal: Handle printable character key (ASCII 32..126 in input_tmp)

data modify storage std:vm input.lk set value {k: "32"}
execute store result storage std:vm input.lk.k int 1 run scoreboard players get input_tmp vm_regs
execute if score input_tmp vm_regs matches 92 run data modify storage std:vm input.chars append value "\\"
execute unless score input_tmp vm_regs matches 92 run function std:_internal/input_keyboard_append_char with storage std:vm input.lk
execute if score input_tmp vm_regs matches 34 run data modify storage std:vm input.esc_chars append value "\\\""
execute if score input_tmp vm_regs matches 92 run data modify storage std:vm input.esc_chars append value "\\\\"
execute unless score input_tmp vm_regs matches 34 unless score input_tmp vm_regs matches 92 run function std:_internal/input_keyboard_append_esc with storage std:vm input.lk
return run function std:_internal/input_keyboard_render
