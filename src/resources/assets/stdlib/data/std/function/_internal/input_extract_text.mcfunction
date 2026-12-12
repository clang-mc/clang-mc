# Internal: Extract plain text from storage std:vm input.raw into storage std:vm input.text
# Supports bare strings, compound text components ({text:"...", extra:[...]}), and list text components ([...]).

data modify storage std:vm input.text set value ""
execute unless data storage std:vm input.raw run return 0
execute unless data storage std:vm {input:{raw:{}}} unless data storage std:vm {input:{raw:[]}} unless data storage std:vm input.raw[0] run return run data modify storage std:vm input.text set from storage std:vm input.raw
data modify storage std:vm input.queue set value []
data modify storage std:vm input.queue append from storage std:vm input.raw
scoreboard players set input_tmp vm_regs 64
function std:_internal/input_extract_queue
data remove storage std:vm input.queue
data remove storage std:vm input.next_q
data remove storage std:vm input.node
data remove storage std:vm input.piece
data remove storage std:vm input.cat
