# Internal: Decode 4-digit \uXXXX escape sequence (common ASCII/HTML escapes)

scoreboard players operation input_j_end vm_regs = input_j_pos vm_regs
scoreboard players add input_j_end vm_regs 4
execute if score input_j_end vm_regs > input_j_len vm_regs run return run scoreboard players set input_j_ok vm_regs 0
data modify storage std:vm input.jarg set value {s: 0, e: 0}
execute store result storage std:vm input.jarg.s int 1 run scoreboard players get input_j_pos vm_regs
execute store result storage std:vm input.jarg.e int 1 run scoreboard players get input_j_end vm_regs
function std:_internal/input_json_slice with storage std:vm input.jarg
scoreboard players operation input_j_pos vm_regs = input_j_end vm_regs
execute if score input_esc_tot vm_regs matches 256.. run return 0
execute if data storage std:vm {input:{jch:"0020"}} run data modify storage std:vm input.esc_buf append value " "
execute if data storage std:vm {input:{jch:"0022"}} run data modify storage std:vm input.esc_buf append value "\\\""
execute if data storage std:vm {input:{jch:"0026"}} run data modify storage std:vm input.esc_buf append value "&"
execute if data storage std:vm {input:{jch:"0027"}} run data modify storage std:vm input.esc_buf append value "'"
execute if data storage std:vm {input:{jch:"003c"}} run data modify storage std:vm input.esc_buf append value "<"
execute if data storage std:vm {input:{jch:"003C"}} run data modify storage std:vm input.esc_buf append value "<"
execute if data storage std:vm {input:{jch:"003d"}} run data modify storage std:vm input.esc_buf append value "="
execute if data storage std:vm {input:{jch:"003D"}} run data modify storage std:vm input.esc_buf append value "="
execute if data storage std:vm {input:{jch:"003e"}} run data modify storage std:vm input.esc_buf append value ">"
execute if data storage std:vm {input:{jch:"003E"}} run data modify storage std:vm input.esc_buf append value ">"
execute if data storage std:vm {input:{jch:"005c"}} run data modify storage std:vm input.esc_buf append value "\\\\"
execute if data storage std:vm {input:{jch:"005C"}} run data modify storage std:vm input.esc_buf append value "\\\\"
execute store result score input_esc_tot vm_regs run data get storage std:vm input.esc_buf
