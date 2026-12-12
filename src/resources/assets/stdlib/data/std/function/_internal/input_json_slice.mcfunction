# Internal: Slice input.jbuf[$(s):$(e)] into storage std:vm input.jch

$data modify storage std:vm input.jch set string storage std:vm input.jbuf $(s) $(e)
