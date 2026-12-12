# Internal: Append string storage std:vm input.piece (SNBT-escaped) onto storage std:vm input.esc_buf

execute unless data storage std:vm input.piece run return 0
execute if data storage std:vm {input:{piece:""}} run return 0
data modify storage std:vm input.src set from storage std:vm input.piece
function std:_internal/input_push_esc_str
