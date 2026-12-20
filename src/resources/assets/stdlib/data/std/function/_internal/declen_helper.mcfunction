execute if score r0 vm_regs matches -9.. run return 1
execute if score r0 vm_regs matches -99.. run return 2
execute if score r0 vm_regs matches -999.. run return 3
execute if score r0 vm_regs matches -9999.. run return 4
execute if score r0 vm_regs matches -99999.. run return 5
execute if score r0 vm_regs matches -999999.. run return 6
execute if score r0 vm_regs matches -9999999.. run return 7
execute if score r0 vm_regs matches -99999999.. run return 8
return 9
