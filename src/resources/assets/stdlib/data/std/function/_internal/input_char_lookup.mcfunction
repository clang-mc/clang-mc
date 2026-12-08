# Internal: char_at lookup helper $(k) in str2char_map -> rax

$execute store result score rax vm_regs run data get storage std:vm str2char_map."$(k)"
