# Internal: healthy 20 TPS additive increase clamped to [sched_min_ms..sched_max_ms] & sched_hard_slots
scoreboard players set sched_ok_streak vm_regs 0
scoreboard players add sched_budget_ms vm_regs 2
scoreboard players operation sched_budget_ms vm_regs < sched_max_ms vm_regs
scoreboard players add sched_max_slots vm_regs 1
scoreboard players operation sched_max_slots vm_regs < sched_hard_slots vm_regs
