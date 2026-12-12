# Internal: mild lag (53..64ms/tick) with 1-tick GC jitter filter
scoreboard players set sched_ok_streak vm_regs 0
scoreboard players add sched_lag_streak vm_regs 1
execute unless score sched_lag_streak vm_regs matches 2.. run return 0
scoreboard players set sched_lag_streak vm_regs 0
scoreboard players set sched_cooldown vm_regs 30
scoreboard players remove sched_budget_ms vm_regs 4
scoreboard players operation sched_budget_ms vm_regs > sched_min_ms vm_regs
scoreboard players remove sched_max_slots vm_regs 1
execute if score sched_max_slots vm_regs matches ..0 run scoreboard players set sched_max_slots vm_regs 1
