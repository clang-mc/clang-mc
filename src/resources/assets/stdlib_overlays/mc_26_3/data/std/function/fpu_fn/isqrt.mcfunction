# Exact 32-bit integer sqrt: floor(sqrt(r0)) -> rax (0 for r0 <= 0)
execute if score r0 vm_regs matches ..0 run scoreboard players set rax vm_regs 0
execute if score r0 vm_regs matches ..0 run return 1
execute store result score rax vm_regs run compute default integer std:math/isqrt_r0
scoreboard players operation t0 vm_regs = rax vm_regs
scoreboard players operation t0 vm_regs *= rax vm_regs
execute if score t0 vm_regs > r0 vm_regs run scoreboard players remove rax vm_regs 1
scoreboard players operation t0 vm_regs = rax vm_regs
scoreboard players add t0 vm_regs 1
scoreboard players operation t1 vm_regs = t0 vm_regs
scoreboard players operation t1 vm_regs *= t0 vm_regs
execute if score t0 vm_regs matches ..46340 if score t1 vm_regs <= r0 vm_regs run scoreboard players add rax vm_regs 1
