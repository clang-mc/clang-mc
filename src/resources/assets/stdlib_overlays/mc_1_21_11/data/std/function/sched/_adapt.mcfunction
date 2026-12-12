# Internal: outer-loop AIMD controller driven by real wall-clock frame interval
execute if score sched_frame_ms vm_regs matches 65.. run return run function std:sched/_backoff_hard
execute if score sched_frame_ms vm_regs matches 53..64 run return run function std:sched/_on_mild_lag
scoreboard players set sched_lag_streak vm_regs 0
execute if score sched_cooldown vm_regs matches 1.. run return run function std:sched/_dec_cooldown
scoreboard players add sched_ok_streak vm_regs 1
execute if score sched_ok_streak vm_regs matches 4.. run function std:sched/_ramp_up
