# Prototype: void std:sched/start(r0 = on_tick_uid or -1, r1 = on_slice_uid or -1)
execute unless score sched_budget_ms vm_regs matches 1.. run function std:sched/init
scoreboard players operation sched_tick_fn vm_regs = r0 vm_regs
scoreboard players operation sched_slice_fn vm_regs = r1 vm_regs
scoreboard players set sched_running vm_regs 1
scoreboard players set sched_waiting vm_regs 0
scoreboard players set sched_slots_ran vm_regs 0
scoreboard players set sched_ok_streak vm_regs 0
scoreboard players set sched_lag_streak vm_regs 0
scoreboard players set sched_cooldown vm_regs 0
stopwatch restart std:sched_frame
