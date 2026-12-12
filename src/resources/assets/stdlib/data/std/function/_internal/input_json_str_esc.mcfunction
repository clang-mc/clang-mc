# Internal: Decode one JSON escape sequence after '\' into input.esc_buf, then resume input_json_str_loop

function std:_internal/input_json_peek
execute unless data storage std:vm input.jch run return run scoreboard players set input_j_ok vm_regs 0
scoreboard players add input_j_pos vm_regs 1
scoreboard players set input_j_handled vm_regs 0
execute if data storage std:vm {input:{jch:'"'}} run scoreboard players set input_j_handled vm_regs 1
execute if data storage std:vm {input:{jch:'"'}} if score input_esc_tot vm_regs matches ..255 run data modify storage std:vm input.esc_buf append value "\\\""
execute if data storage std:vm {input:{jch:'"'}} if score input_esc_tot vm_regs matches ..255 run scoreboard players add input_esc_tot vm_regs 1
execute if score input_j_handled vm_regs matches 0 if data storage std:vm {input:{jch:"\\"}} run scoreboard players set input_j_handled vm_regs 1
execute if data storage std:vm {input:{jch:"\\"}} if score input_esc_tot vm_regs matches ..255 run data modify storage std:vm input.esc_buf append value "\\\\"
execute if data storage std:vm {input:{jch:"\\"}} if score input_esc_tot vm_regs matches ..255 run scoreboard players add input_esc_tot vm_regs 1
execute if score input_j_handled vm_regs matches 0 if data storage std:vm {input:{jch:"/"}} run scoreboard players set input_j_handled vm_regs 1
execute if data storage std:vm {input:{jch:"/"}} if score input_esc_tot vm_regs matches ..255 run data modify storage std:vm input.esc_buf append value "/"
execute if data storage std:vm {input:{jch:"/"}} if score input_esc_tot vm_regs matches ..255 run scoreboard players add input_esc_tot vm_regs 1
execute if score input_j_handled vm_regs matches 0 if data storage std:vm {input:{jch:"n"}} run scoreboard players set input_j_handled vm_regs 2
execute if score input_j_handled vm_regs matches 0 if data storage std:vm {input:{jch:"r"}} run scoreboard players set input_j_handled vm_regs 2
execute if score input_j_handled vm_regs matches 0 if data storage std:vm {input:{jch:"t"}} run scoreboard players set input_j_handled vm_regs 2
execute if score input_j_handled vm_regs matches 2 if score input_esc_tot vm_regs matches ..255 run data modify storage std:vm input.esc_buf append value " "
execute if score input_j_handled vm_regs matches 2 if score input_esc_tot vm_regs matches ..255 run scoreboard players add input_esc_tot vm_regs 1
execute if score input_j_handled vm_regs matches 0 if data storage std:vm {input:{jch:"b"}} run scoreboard players set input_j_handled vm_regs 1
execute if score input_j_handled vm_regs matches 0 if data storage std:vm {input:{jch:"f"}} run scoreboard players set input_j_handled vm_regs 1
execute if score input_j_handled vm_regs matches 0 if data storage std:vm {input:{jch:"u"}} run scoreboard players set input_j_handled vm_regs 3
execute if score input_j_handled vm_regs matches 3 run function std:_internal/input_json_str_u
execute if score input_j_handled vm_regs matches 0 if score input_esc_tot vm_regs matches ..255 run data modify storage std:vm input.esc_buf append from storage std:vm input.jch
execute if score input_j_handled vm_regs matches 0 if score input_esc_tot vm_regs matches ..255 run scoreboard players add input_esc_tot vm_regs 1
execute if score input_j_ok vm_regs matches 1 run function std:_internal/input_json_str_loop
