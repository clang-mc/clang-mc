# Internal: Append SNBT-escaped character for ASCII code $(k) to storage std:vm input.esc_chars

$data modify storage std:vm input.esc_chars append from storage std:vm char2str_map."$(k)"
