# Prototype: int std:input/keyboard_poll()
# Poll queued /trigger std_input_kb events; return 1 in rax if submitted, else 0

scoreboard players set rax vm_regs 0
execute as @a[scores={std_input_kb=1..}] run function std:_internal/input_keyboard_handle_player
execute if score input_open vm_regs matches 1 run scoreboard players enable @a std_input_kb
