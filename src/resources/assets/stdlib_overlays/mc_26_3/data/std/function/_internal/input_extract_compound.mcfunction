# 26.3 rejects empty NBT keys. Native list strings go through input_extract_queue.
# Internal: Extract .text (and queue .extra) from compound text component in input.node

data remove storage std:vm input.piece
execute if data storage std:vm input.node.text run data modify storage std:vm input.piece set from storage std:vm input.node.text
execute if data storage std:vm input.piece run function std:_internal/input_append_piece
execute unless data storage std:vm input.node.extra[0] run return 0
data modify storage std:vm input.next_q set value []
data modify storage std:vm input.next_q append from storage std:vm input.node.extra[]
data modify storage std:vm input.next_q append from storage std:vm input.queue[]
data modify storage std:vm input.queue set from storage std:vm input.next_q
