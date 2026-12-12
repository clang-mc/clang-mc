# Internal: Depth-first plain-text extraction step over storage std:vm input.queue

execute unless data storage std:vm input.queue[0] run return 0
execute if score input_tmp vm_regs matches ..0 run return 0
scoreboard players remove input_tmp vm_regs 1
data modify storage std:vm input.node set from storage std:vm input.queue[0]
data remove storage std:vm input.queue[0]
execute if data storage std:vm {input:{node:{}}} run function std:_internal/input_extract_compound
execute if data storage std:vm input.node[0] run function std:_internal/input_extract_list
execute unless data storage std:vm {input:{node:{}}} unless data storage std:vm {input:{node:[]}} unless data storage std:vm input.node[0] run data modify storage std:vm input.piece set from storage std:vm input.node
execute unless data storage std:vm {input:{node:{}}} unless data storage std:vm {input:{node:[]}} unless data storage std:vm input.node[0] run function std:_internal/input_append_piece
execute if data storage std:vm input.queue[0] run function std:_internal/input_extract_queue
