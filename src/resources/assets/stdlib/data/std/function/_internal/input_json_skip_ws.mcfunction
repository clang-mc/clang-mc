# Internal: Skip ASCII space characters in input.jbuf and leave current char in input.jch

function std:_internal/input_json_peek
execute if data storage std:vm {input:{jch:" "}} run scoreboard players add input_j_pos vm_regs 1
execute if data storage std:vm {input:{jch:" "}} run function std:_internal/input_json_skip_ws
