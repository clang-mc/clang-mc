# Independent ExecutionContext slot 7 (fresh 65,536-cmd quota guarded by /stopwatch deadline)
execute unless score sched_active vm_regs matches 1 run return 0
execute unless score sched_running vm_regs matches 1 run return 0
execute unless score sched_waiting vm_regs matches 0 run return 0
execute unless score sched_slice_fn vm_regs matches 0.. run return 0
execute unless score sched_max_slots vm_regs matches 8.. run return 0
execute store result score sched_work_ms vm_regs run stopwatch query std:sched_work 1000
execute if score sched_work_ms vm_regs >= sched_budget_ms vm_regs run return 0
scoreboard players add sched_slots_ran vm_regs 1
scoreboard players operation sched_call_uid vm_regs = sched_slice_fn vm_regs
return run function std:sched/_dispatch
