# Prototype: void std:time/init()
# Initialize monotonic wall-clock stopwatch std:mono (MC 1.21.11+ / 26.3, millisecond precision)
stopwatch remove std:mono
stopwatch create std:mono
scoreboard players set time_mono_init vm_regs 1
