# Internal: Parse JSON object into {text:"...", extra:[...]} in input.jres (decrements input_j_depth)

scoreboard players add input_j_pos vm_regs 1
data modify storage std:vm input.jstack append value {text: "", extra: []}
function std:_internal/input_json_skip_ws
execute if data storage std:vm {input:{jch:"}"}} run scoreboard players add input_j_pos vm_regs 1
execute unless data storage std:vm {input:{jch:"}"}} run function std:_internal/input_json_obj_loop
data remove storage std:vm input.jstack[-1]._k
data modify storage std:vm input.jres set from storage std:vm input.jstack[-1]
data remove storage std:vm input.jstack[-1]
scoreboard players remove input_j_depth vm_regs 1
