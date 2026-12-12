# Internal: Scan characters of a JSON primitive until delimiter or EOF

function std:_internal/input_json_peek
execute unless data storage std:vm input.jch run return 0
execute if data storage std:vm {input:{jch:" "}} run return 0
execute if data storage std:vm {input:{jch:","}} run return 0
execute if data storage std:vm {input:{jch:"}"}} run return 0
execute if data storage std:vm {input:{jch:"]"}} run return 0
execute if data storage std:vm {input:{jch:'"'}} run return run scoreboard players set input_j_ok vm_regs 0
execute if data storage std:vm {input:{jch:"\\"}} run return run scoreboard players set input_j_ok vm_regs 0
execute if score input_esc_tot vm_regs matches ..255 run data modify storage std:vm input.esc_buf append from storage std:vm input.jch
scoreboard players add input_esc_tot vm_regs 1
scoreboard players add input_j_pos vm_regs 1
function std:_internal/input_json_prim_loop
