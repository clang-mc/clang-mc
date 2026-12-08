# Internal: Read Lectern page $(idx) at ($(x), $(y), $(z)) into storage std:vm input.text

$data modify storage std:vm input.text set from block $(x) $(y) $(z) Book.components."minecraft:writable_book_content".pages[$(idx)].raw
