# Prototype: void std:input/init()
# Initialize storage std:vm input state, vm_regs flags, and trigger std_input_kb

scoreboard objectives add std_input_kb trigger
scoreboard players set @a std_input_kb 0
data modify storage std:vm input set value {text: "", chars: [], esc_chars: [], sub: "", arg: {s: 0, e: 0}, lk: {k: ""}, pos: {x: 0, y: 0, z: 0, idx: 0}, dlg: {done: 0, text: ""}, join: {}}
scoreboard players set input_len vm_regs 0
scoreboard players set input_ready vm_regs 0
scoreboard players set input_source vm_regs 0
scoreboard players set input_shift vm_regs 0
scoreboard players set input_open vm_regs 0
scoreboard players set input_join_i vm_regs 0
scoreboard players set input_init vm_regs 1
