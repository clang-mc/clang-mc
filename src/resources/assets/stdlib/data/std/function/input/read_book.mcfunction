# Prototype: int std:input/read_book(int r0)
# Read held Book & Quill page r0 from @s into input.text; return length in rax

data modify storage std:vm input.text set value ""
data modify storage std:vm input.pos set value {x: 0, y: 0, z: 0, idx: 0}
execute store result storage std:vm input.pos.idx int 1 run scoreboard players get r0 vm_regs
function std:_internal/input_read_book_page with storage std:vm input.pos
function std:_internal/input_finish_text
