# Internal: invoke user callback uid in sched_call_uid via calld and update run/wait state
data modify storage std:vm s1 set value {uid: -1, str: ""}
execute store result storage std:vm s1.uid int 1 run scoreboard players get sched_call_uid vm_regs
scoreboard players set rax vm_regs 0
function std:_internal/calld with storage std:vm s1
execute if score rax vm_regs matches 0 run scoreboard players set sched_running vm_regs 0
execute if score rax vm_regs matches 2 run scoreboard players set sched_waiting vm_regs 1
execute if score rax vm_regs matches 1 run scoreboard players set sched_waiting vm_regs 0
