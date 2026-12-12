# Prototype: void std:sched/init()
# Initialize dual-stopwatch AIMD adaptive multi-slot scheduler (MC 1.21.11+ / 26.3)
scoreboard players set sched_c2 vm_regs 2
scoreboard players set sched_running vm_regs 0
scoreboard players set sched_waiting vm_regs 0
scoreboard players set sched_active vm_regs 0
scoreboard players set sched_tick_fn vm_regs -1
scoreboard players set sched_slice_fn vm_regs -1
scoreboard players set sched_min_ms vm_regs 6
scoreboard players set sched_max_ms vm_regs 36
scoreboard players set sched_budget_ms vm_regs 12
scoreboard players set sched_hard_slots vm_regs 8
scoreboard players set sched_max_slots vm_regs 1
scoreboard players set sched_slots_ran vm_regs 0
scoreboard players set sched_frame_ms vm_regs 50
scoreboard players set sched_work_ms vm_regs 0
scoreboard players set sched_ok_streak vm_regs 0
scoreboard players set sched_lag_streak vm_regs 0
scoreboard players set sched_cooldown vm_regs 0
stopwatch remove std:sched_frame
stopwatch remove std:sched_work
stopwatch create std:sched_frame
stopwatch create std:sched_work
