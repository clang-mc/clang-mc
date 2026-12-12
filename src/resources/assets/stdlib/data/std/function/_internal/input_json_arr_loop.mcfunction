# Internal: Parse comma-separated elements of a JSON array into input.jstack[-1].extra

function std:_internal/input_json_parse_value
execute unless score input_j_ok vm_regs matches 1 run return 0
data modify storage std:vm input.jstack[-1].extra append from storage std:vm input.jres
function std:_internal/input_json_skip_ws
execute if data storage std:vm {input:{jch:","}} run scoreboard players add input_j_pos vm_regs 1
execute if data storage std:vm {input:{jch:","}} run return run function std:_internal/input_json_arr_loop
execute if data storage std:vm {input:{jch:"]"}} run return run scoreboard players add input_j_pos vm_regs 1
scoreboard players set input_j_ok vm_regs 0
