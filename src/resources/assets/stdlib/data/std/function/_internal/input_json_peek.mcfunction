# Internal: Load input.jbuf[input_j_pos] into storage std:vm input.jch (or remove if EOF)

data remove storage std:vm input.jch
execute if score input_j_pos vm_regs >= input_j_len vm_regs run return 0
scoreboard players operation input_j_end vm_regs = input_j_pos vm_regs
scoreboard players add input_j_end vm_regs 1
data modify storage std:vm input.jarg set value {s: 0, e: 0}
execute store result storage std:vm input.jarg.s int 1 run scoreboard players get input_j_pos vm_regs
execute store result storage std:vm input.jarg.e int 1 run scoreboard players get input_j_end vm_regs
function std:_internal/input_json_slice with storage std:vm input.jarg
