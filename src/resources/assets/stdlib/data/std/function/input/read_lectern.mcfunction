# Prototype: int std:input/read_lectern(int r0, int r1, int r2, int r3)
# Read Lectern Book page r3 at (r0, r1, r2) into input.text; return length in rax

data modify storage std:vm input.text set value ""
data modify storage std:vm input.pos set value {x: 0, y: 0, z: 0, idx: 0}
execute store result storage std:vm input.pos.x int 1 run scoreboard players get r0 vm_regs
execute store result storage std:vm input.pos.y int 1 run scoreboard players get r1 vm_regs
execute store result storage std:vm input.pos.z int 1 run scoreboard players get r2 vm_regs
execute store result storage std:vm input.pos.idx int 1 run scoreboard players get r3 vm_regs
function std:_internal/input_read_lectern_at with storage std:vm input.pos
function std:_internal/input_finish_text
