# Internal: Parse JSON primitive (number/boolean/null) into storage std:vm input.jstr

data modify storage std:vm input.esc_buf set value []
scoreboard players set input_esc_tot vm_regs 0
function std:_internal/input_json_prim_loop
execute unless score input_j_ok vm_regs matches 1 run return 0
execute if score input_esc_tot vm_regs matches ..0 run return run scoreboard players set input_j_ok vm_regs 0
function std:_internal/input_commit_esc_buf
data modify storage std:vm input.jstr set from storage std:vm input.text
data modify storage std:vm input.text set value ""
execute if data storage std:vm {input:{jstr:"null"}} run data modify storage std:vm input.jstr set value ""
