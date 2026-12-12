# Entry 0 in #minecraft:tick: measure real wall-clock TPS frame interval and arm work stopwatch
execute store result score sched_frame_ms vm_regs run stopwatch query std:sched_frame 1000
stopwatch restart std:sched_frame
scoreboard players set sched_active vm_regs 0
execute unless score sched_running vm_regs matches 1 run return 0
execute if score sched_slots_ran vm_regs matches 1.. if score sched_waiting vm_regs matches 0 if score sched_frame_ms vm_regs matches 1..500 run function std:sched/_adapt
scoreboard players set sched_slots_ran vm_regs 0
scoreboard players set sched_active vm_regs 1
scoreboard players set sched_work_ms vm_regs 0
stopwatch restart std:sched_work
