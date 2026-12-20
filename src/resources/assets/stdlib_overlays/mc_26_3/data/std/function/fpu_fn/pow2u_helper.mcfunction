execute if score r0 vm_regs matches 0..30 run return run compute default integer std:bits/pow2_r0
execute if score r0 vm_regs matches 31 run return -2147483648
return -1
