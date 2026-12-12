# Internal: Extract plain text from storage std:vm input.raw into storage std:vm input.text (MC 1.21.4)
# Decodes serialized JSON text strings (custom_name, sign front_text.messages) as well as
# native compound/list text components and bare strings.

data modify storage std:vm input.text set value ""
execute unless data storage std:vm input.raw run return 0
execute unless data storage std:vm {input:{raw:{}}} unless data storage std:vm {input:{raw:[]}} unless data storage std:vm input.raw[0] run function std:_internal/input_json_try_decode
execute unless data storage std:vm {input:{raw:{}}} unless data storage std:vm {input:{raw:[]}} unless data storage std:vm input.raw[0] run return run data modify storage std:vm input.text set from storage std:vm input.raw
data modify storage std:vm input.esc_buf set value []
data modify storage std:vm input.queue set value []
data modify storage std:vm input.queue append from storage std:vm input.raw
scoreboard players set input_tmp vm_regs 128
function std:_internal/input_extract_queue
function std:_internal/input_commit_esc_buf
data remove storage std:vm input.queue
data remove storage std:vm input.next_q
data remove storage std:vm input.node
data remove storage std:vm input.piece
data remove storage std:vm input.esc_buf
data remove storage std:vm input.src
data remove storage std:vm input.ch
data remove storage std:vm input.sarg
data remove storage std:vm input.join
