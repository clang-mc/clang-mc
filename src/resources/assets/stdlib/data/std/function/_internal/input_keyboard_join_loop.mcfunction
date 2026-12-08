# Internal: Copy escaped keyboard characters into flat join slots (0..255)

$data modify storage std:vm input.join.c$(idx) set from storage std:vm input.esc_chars[$(idx)]
scoreboard players add input_join_i vm_regs 1
execute store result storage std:vm input.join.idx int 1 run scoreboard players get input_join_i vm_regs
execute if score input_join_i vm_regs < input_tmp vm_regs run function std:_internal/input_keyboard_join_loop with storage std:vm input.join
