# Internal: severe lag (>= 65ms/tick) immediate multiplicative backoff
scoreboard players set sched_ok_streak vm_regs 0
scoreboard players set sched_lag_streak vm_regs 0
scoreboard players set sched_cooldown vm_regs 40
scoreboard players remove sched_budget_ms vm_regs 8
scoreboard players operation sched_budget_ms vm_regs > sched_min_ms vm_regs
scoreboard players operation sched_max_slots vm_regs /= sched_c2 vm_regs
execute if score sched_max_slots vm_regs matches ..0 run scoreboard players set sched_max_slots vm_regs 1
