# Independent ExecutionContext slot 0 (runs on_tick if set, else on_slice)
execute unless score sched_active vm_regs matches 1 run return 0
execute unless score sched_running vm_regs matches 1 run return 0
scoreboard players add sched_slots_ran vm_regs 1
execute if score sched_tick_fn vm_regs matches 0.. run scoreboard players operation sched_call_uid vm_regs = sched_tick_fn vm_regs
execute if score sched_tick_fn vm_regs matches 0.. run return run function std:sched/_dispatch
execute if score sched_slice_fn vm_regs matches 0.. run scoreboard players operation sched_call_uid vm_regs = sched_slice_fn vm_regs
execute if score sched_slice_fn vm_regs matches 0.. run return run function std:sched/_dispatch
