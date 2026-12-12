# Internal: Read Sign front_text line $(idx) at ($(x), $(y), $(z)) into storage std:vm input.text

data remove storage std:vm input.raw
$data modify storage std:vm input.raw set from block $(x) $(y) $(z) front_text.messages[$(idx)]
function std:_internal/input_extract_text
