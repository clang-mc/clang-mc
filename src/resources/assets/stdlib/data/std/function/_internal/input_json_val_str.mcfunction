# Internal: Parse JSON string value into {text:"...", extra:[]} in input.jres (decrements input_j_depth)

function std:_internal/input_json_parse_string
execute if score input_j_ok vm_regs matches 1 run data modify storage std:vm input.jres set value {text: "", extra: []}
execute if score input_j_ok vm_regs matches 1 run data modify storage std:vm input.jres.text set from storage std:vm input.jstr
scoreboard players remove input_j_depth vm_regs 1
