# Internal: Parse any JSON value into normalized compound {text:"...", extra:[...]} in input.jres

execute unless score input_j_ok vm_regs matches 1 run return 0
execute if score input_j_depth vm_regs matches 16.. run return run scoreboard players set input_j_ok vm_regs 0
scoreboard players add input_j_depth vm_regs 1
function std:_internal/input_json_skip_ws
execute unless data storage std:vm input.jch run scoreboard players set input_j_ok vm_regs 0
execute if score input_j_ok vm_regs matches 1 if data storage std:vm {input:{jch:"{"}} run return run function std:_internal/input_json_parse_object
execute if score input_j_ok vm_regs matches 1 if data storage std:vm {input:{jch:"["}} run return run function std:_internal/input_json_parse_array
execute if score input_j_ok vm_regs matches 1 if data storage std:vm {input:{jch:'"'}} run return run function std:_internal/input_json_val_str
execute if score input_j_ok vm_regs matches 1 run function std:_internal/input_json_parse_prim
execute if score input_j_ok vm_regs matches 1 run data modify storage std:vm input.jres set value {text: "", extra: []}
execute if score input_j_ok vm_regs matches 1 run data modify storage std:vm input.jres.text set from storage std:vm input.jstr
scoreboard players remove input_j_depth vm_regs 1
