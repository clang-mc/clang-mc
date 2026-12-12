# Prototype: void std:input/dialog_open_all()
# Open native text dialog std:input_text for all players @a (MC 1.21.6+)

data modify storage std:vm input.dlg set value {done: 0, text: ""}
scoreboard players set input_open vm_regs 2
scoreboard players set input_ready vm_regs 0
scoreboard players set input_source vm_regs 0
dialog show @a std:input_text
