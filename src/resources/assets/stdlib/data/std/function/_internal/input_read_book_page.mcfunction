# Internal: Read held Book & Quill page $(idx) into storage std:vm input.text

$data modify storage std:vm input.text set from entity @s SelectedItem.components."minecraft:writable_book_content".pages[$(idx)].raw
