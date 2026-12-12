# Prototype: int std:input/char_at(int r0)
# Return ASCII code at index r0 in rax (0 if out-of-bounds or non-ASCII)

scoreboard players set rax vm_regs 0
scoreboard players set input_len vm_regs 0
execute store result score input_len vm_regs run data get storage std:vm input.text
execute if score r0 vm_regs matches ..-1 run return 1
execute if score r0 vm_regs >= input_len vm_regs run return 1
scoreboard players operation input_end vm_regs = r0 vm_regs
scoreboard players add input_end vm_regs 1
data modify storage std:vm input.arg set value {s: 0, e: 0}
execute store result storage std:vm input.arg.s int 1 run scoreboard players get r0 vm_regs
execute store result storage std:vm input.arg.e int 1 run scoreboard players get input_end vm_regs
function std:_internal/input_slice with storage std:vm input.arg
execute if data storage std:vm {input:{sub:'"'}} run return run scoreboard players set rax vm_regs 34
execute if data storage std:vm {input:{sub:"\\"}} run return run scoreboard players set rax vm_regs 92
# Decode the single-character placeholders used for 1.21.4 JSON controls.
execute if data storage std:vm {input:{sub:"␁"}} run return run scoreboard players set rax vm_regs 1
execute if data storage std:vm {input:{sub:"␂"}} run return run scoreboard players set rax vm_regs 2
execute if data storage std:vm {input:{sub:"␃"}} run return run scoreboard players set rax vm_regs 3
execute if data storage std:vm {input:{sub:"␄"}} run return run scoreboard players set rax vm_regs 4
execute if data storage std:vm {input:{sub:"␅"}} run return run scoreboard players set rax vm_regs 5
execute if data storage std:vm {input:{sub:"␆"}} run return run scoreboard players set rax vm_regs 6
execute if data storage std:vm {input:{sub:"␇"}} run return run scoreboard players set rax vm_regs 7
execute if data storage std:vm {input:{sub:"␈"}} run return run scoreboard players set rax vm_regs 8
execute if data storage std:vm {input:{sub:"␉"}} run return run scoreboard players set rax vm_regs 9
execute if data storage std:vm {input:{sub:"␊"}} run return run scoreboard players set rax vm_regs 10
execute if data storage std:vm {input:{sub:"␋"}} run return run scoreboard players set rax vm_regs 11
execute if data storage std:vm {input:{sub:"␌"}} run return run scoreboard players set rax vm_regs 12
execute if data storage std:vm {input:{sub:"␍"}} run return run scoreboard players set rax vm_regs 13
execute if data storage std:vm {input:{sub:"␎"}} run return run scoreboard players set rax vm_regs 14
execute if data storage std:vm {input:{sub:"␏"}} run return run scoreboard players set rax vm_regs 15
execute if data storage std:vm {input:{sub:"␐"}} run return run scoreboard players set rax vm_regs 16
execute if data storage std:vm {input:{sub:"␑"}} run return run scoreboard players set rax vm_regs 17
execute if data storage std:vm {input:{sub:"␒"}} run return run scoreboard players set rax vm_regs 18
execute if data storage std:vm {input:{sub:"␓"}} run return run scoreboard players set rax vm_regs 19
execute if data storage std:vm {input:{sub:"␔"}} run return run scoreboard players set rax vm_regs 20
execute if data storage std:vm {input:{sub:"␕"}} run return run scoreboard players set rax vm_regs 21
execute if data storage std:vm {input:{sub:"␖"}} run return run scoreboard players set rax vm_regs 22
execute if data storage std:vm {input:{sub:"␗"}} run return run scoreboard players set rax vm_regs 23
execute if data storage std:vm {input:{sub:"␘"}} run return run scoreboard players set rax vm_regs 24
execute if data storage std:vm {input:{sub:"␙"}} run return run scoreboard players set rax vm_regs 25
execute if data storage std:vm {input:{sub:"␚"}} run return run scoreboard players set rax vm_regs 26
execute if data storage std:vm {input:{sub:"␛"}} run return run scoreboard players set rax vm_regs 27
execute if data storage std:vm {input:{sub:"␜"}} run return run scoreboard players set rax vm_regs 28
execute if data storage std:vm {input:{sub:"␝"}} run return run scoreboard players set rax vm_regs 29
execute if data storage std:vm {input:{sub:"␞"}} run return run scoreboard players set rax vm_regs 30
execute if data storage std:vm {input:{sub:"␟"}} run return run scoreboard players set rax vm_regs 31
execute if data storage std:vm {input:{sub:"␡"}} run return run scoreboard players set rax vm_regs 127
data modify storage std:vm input.lk set value {k: ""}
data modify storage std:vm input.lk.k set from storage std:vm input.sub
function std:_internal/input_char_lookup with storage std:vm input.lk
