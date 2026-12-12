# Internal: Append character for ASCII code $(k) to storage std:vm input.chars

$data modify storage std:vm input.chars append from storage std:vm char2str_map."$(k)"
