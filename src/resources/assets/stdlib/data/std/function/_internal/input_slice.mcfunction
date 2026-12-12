# Internal: Slice input.text[$(s):$(e)] into storage std:vm input.sub

$data modify storage std:vm input.sub set string storage std:vm input.text $(s) $(e)
