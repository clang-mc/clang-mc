# Internal: Decode one JSON escape sequence after '\' into input.esc_buf, then resume input_json_str_loop

function std:_internal/input_json_peek
execute unless data storage std:vm input.jch run return run scoreboard players set input_j_ok vm_regs 0
scoreboard players add input_j_pos vm_regs 1
# 1.21.4 cannot parse SNBT \n or \r in a function. Store one control picture
# per control byte through both joins. input/char_at restores its ASCII value.
execute unless data storage std:vm {input:{jch:"u"}} if score input_esc_tot vm_regs matches ..255 run data modify storage std:vm input.esc_buf append from storage std:vm input.jch
execute if data storage std:vm {input:{jch:"b"}} if score input_esc_tot vm_regs matches ..255 run data modify storage std:vm input.esc_buf[-1] set value "␈"
execute if data storage std:vm {input:{jch:"t"}} if score input_esc_tot vm_regs matches ..255 run data modify storage std:vm input.esc_buf[-1] set value "␉"
execute if data storage std:vm {input:{jch:"n"}} if score input_esc_tot vm_regs matches ..255 run data modify storage std:vm input.esc_buf[-1] set value "␊"
execute if data storage std:vm {input:{jch:"f"}} if score input_esc_tot vm_regs matches ..255 run data modify storage std:vm input.esc_buf[-1] set value "␌"
execute if data storage std:vm {input:{jch:"r"}} if score input_esc_tot vm_regs matches ..255 run data modify storage std:vm input.esc_buf[-1] set value "␍"
execute if data storage std:vm {input:{jch:'"'}} if score input_esc_tot vm_regs matches ..255 run data modify storage std:vm input.esc_buf[-1] set value "\\\""
execute if data storage std:vm {input:{jch:"\\"}} if score input_esc_tot vm_regs matches ..255 run data modify storage std:vm input.esc_buf[-1] set value "\\\\"
execute if data storage std:vm {input:{jch:"u"}} run function std:_internal/input_json_str_u
execute store result score input_esc_tot vm_regs run data get storage std:vm input.esc_buf
execute if score input_j_ok vm_regs matches 1 run function std:_internal/input_json_str_loop
