# Internal: Parse key:value pairs of a JSON object into input.jstack[-1]

function std:_internal/input_json_skip_ws
execute unless data storage std:vm {input:{jch:'"'}} run return run scoreboard players set input_j_ok vm_regs 0
function std:_internal/input_json_parse_string
execute unless score input_j_ok vm_regs matches 1 run return 0
data modify storage std:vm input.jstack[-1]._k set from storage std:vm input.jstr
function std:_internal/input_json_skip_ws
execute unless data storage std:vm {input:{jch:":"}} run return run scoreboard players set input_j_ok vm_regs 0
scoreboard players add input_j_pos vm_regs 1
function std:_internal/input_json_parse_value
execute unless score input_j_ok vm_regs matches 1 run return 0
data modify storage std:vm input.jk set from storage std:vm input.jstack[-1]._k
execute if data storage std:vm {input:{jk:"text"}} run data modify storage std:vm input.jstack[-1].text set from storage std:vm input.jres.text
execute if data storage std:vm {input:{jk:"extra"}} run data modify storage std:vm input.jstack[-1].extra append from storage std:vm input.jres
function std:_internal/input_json_skip_ws
execute if data storage std:vm {input:{jch:","}} run scoreboard players add input_j_pos vm_regs 1
execute if data storage std:vm {input:{jch:","}} run return run function std:_internal/input_json_obj_loop
execute if data storage std:vm {input:{jch:"}"}} run return run scoreboard players add input_j_pos vm_regs 1
scoreboard players set input_j_ok vm_regs 0
