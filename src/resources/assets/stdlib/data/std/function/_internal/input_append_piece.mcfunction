# Internal: Append string storage std:vm input.piece onto storage std:vm input.text

execute unless data storage std:vm input.piece run return 0
execute if data storage std:vm {input:{piece:""}} run return 0
execute if data storage std:vm {input:{text:""}} run return run data modify storage std:vm input.text set from storage std:vm input.piece
data modify storage std:vm input.cat set value {a: "", b: ""}
data modify storage std:vm input.cat.a set from storage std:vm input.text
data modify storage std:vm input.cat.b set from storage std:vm input.piece
function std:_internal/input_concat_text with storage std:vm input.cat
