# Internal: Prepend list text component elements in input.node onto input.queue

execute unless data storage std:vm input.node[0] run return 0
data modify storage std:vm input.next_q set value []
data modify storage std:vm input.next_q append from storage std:vm input.node[]
data modify storage std:vm input.next_q append from storage std:vm input.queue[]
data modify storage std:vm input.queue set from storage std:vm input.next_q
