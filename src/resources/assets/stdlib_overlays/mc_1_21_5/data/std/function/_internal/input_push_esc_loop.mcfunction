# Internal: Per-character SNBT escape loop for input.src -> input.esc_buf (MC 1.21.5+)

execute if score input_esc_i vm_regs >= input_esc_len vm_regs run return 0
execute if score input_esc_tot vm_regs matches 256.. run return 0
scoreboard players operation input_esc_end vm_regs = input_esc_i vm_regs
scoreboard players add input_esc_end vm_regs 1
data modify storage std:vm input.sarg set value {s: 0, e: 0}
execute store result storage std:vm input.sarg.s int 1 run scoreboard players get input_esc_i vm_regs
execute store result storage std:vm input.sarg.e int 1 run scoreboard players get input_esc_end vm_regs
function std:_internal/input_slice_src with storage std:vm input.sarg
execute if data storage std:vm {input:{ch:'"'}} run data modify storage std:vm input.esc_buf append value "\\\""
execute if data storage std:vm {input:{ch:"\\"}} run data modify storage std:vm input.esc_buf append value "\\\\"
execute if data storage std:vm {input:{ch:"\n"}} run data modify storage std:vm input.esc_buf append value "\\n"
execute if data storage std:vm {input:{ch:"\r"}} run data modify storage std:vm input.esc_buf append value "\\r"
execute if data storage std:vm {input:{ch:"\t"}} run data modify storage std:vm input.esc_buf append value "\\t"
execute unless data storage std:vm {input:{ch:'"'}} unless data storage std:vm {input:{ch:"\\"}} unless data storage std:vm {input:{ch:"\n"}} unless data storage std:vm {input:{ch:"\r"}} unless data storage std:vm {input:{ch:"\t"}} run data modify storage std:vm input.esc_buf append from storage std:vm input.ch
scoreboard players add input_esc_i vm_regs 1
scoreboard players add input_esc_tot vm_regs 1
execute if score input_esc_i vm_regs < input_esc_len vm_regs if score input_esc_tot vm_regs matches ..255 run function std:_internal/input_push_esc_loop
