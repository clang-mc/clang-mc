# Prototype: int std:input/read_item_name()
# Read held item custom_name from @s into input.text; return length in rax

data modify storage std:vm input.text set value ""
data remove storage std:vm input.raw
data modify storage std:vm input.raw set from entity @s SelectedItem.components."minecraft:custom_name"
function std:_internal/input_extract_text
function std:_internal/input_finish_text
