# Internal: Read Sign front_text line $(idx) at ($(x), $(y), $(z)) into storage std:vm input.text

$data modify storage std:vm input.text set from block $(x) $(y) $(z) front_text.messages[$(idx)]
