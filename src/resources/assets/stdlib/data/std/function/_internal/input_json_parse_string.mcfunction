# Internal: Parse JSON string literal starting at '"' into storage std:vm input.jstr

scoreboard players add input_j_pos vm_regs 1
data modify storage std:vm input.esc_buf set value []
scoreboard players set input_esc_tot vm_regs 0
function std:_internal/input_json_str_loop
execute unless score input_j_ok vm_regs matches 1 run return 0
function std:_internal/input_commit_esc_buf
data modify storage std:vm input.jstr set from storage std:vm input.text
data modify storage std:vm input.text set value ""
