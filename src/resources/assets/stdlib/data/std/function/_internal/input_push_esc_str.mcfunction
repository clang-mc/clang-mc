# Internal: Append every character of input.src (escaping " and \) onto input.esc_buf (capped at 256)

scoreboard players set input_esc_len vm_regs 0
execute store result score input_esc_len vm_regs run data get storage std:vm input.src
execute if score input_esc_len vm_regs matches ..0 run return 0
scoreboard players set input_esc_tot vm_regs 0
execute store result score input_esc_tot vm_regs run data get storage std:vm input.esc_buf
execute if score input_esc_tot vm_regs matches 256.. run return 0
scoreboard players set input_esc_i vm_regs 0
function std:_internal/input_push_esc_loop
