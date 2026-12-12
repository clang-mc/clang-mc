# Internal: If string storage std:vm input.raw is a MC 1.21.4 serialized JSON text component,
# decode it into a normalized homogeneous NBT compound {text:"...", extra:[...]} in input.raw.

scoreboard players set input_j_len vm_regs 0
execute store result score input_j_len vm_regs run data get storage std:vm input.raw
execute if score input_j_len vm_regs matches ..1 run return 0
data modify storage std:vm input.jbuf set from storage std:vm input.raw
scoreboard players set input_j_pos vm_regs 0
function std:_internal/input_json_skip_ws
execute unless data storage std:vm {input:{jch:"{"}} unless data storage std:vm {input:{jch:"["}} unless data storage std:vm {input:{jch:'"'}} run return run data remove storage std:vm input.jbuf
scoreboard players set input_j_ok vm_regs 1
scoreboard players set input_j_depth vm_regs 0
data modify storage std:vm input.jstack set value []
data remove storage std:vm input.jres
function std:_internal/input_json_parse_value
execute if score input_j_ok vm_regs matches 1 run function std:_internal/input_json_skip_ws
execute if score input_j_ok vm_regs matches 1 if score input_j_pos vm_regs >= input_j_len vm_regs if data storage std:vm input.jres run data modify storage std:vm input.raw set from storage std:vm input.jres
data remove storage std:vm input.jbuf
data remove storage std:vm input.jch
data remove storage std:vm input.jarg
data remove storage std:vm input.jstr
data remove storage std:vm input.jk
data remove storage std:vm input.jstack
data remove storage std:vm input.jres
data remove storage std:vm input.esc_buf
data remove storage std:vm input.join
