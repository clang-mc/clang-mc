#once

// Builtins
#include "compiler_rt/math"

// Compiler RT
#include "compiler_rt/adddf3.mch"
#include "compiler_rt/adddi3.mch"
#include "compiler_rt/ashldi3.mch"
#include "compiler_rt/ashrdi3.mch"
#include "compiler_rt/comparedf2.mch"
#include "compiler_rt/divdf3.mch"
#include "compiler_rt/divdi3.mch"
#include "compiler_rt/extendsfdf2.mch"
#include "compiler_rt/fixdfdi.mch"
#include "compiler_rt/fixdfsi.mch"
#include "compiler_rt/fixsfdi.mch"
#include "compiler_rt/fixunsdfdi.mch"
#include "compiler_rt/fixunsdfsi.mch"
#include "compiler_rt/fixunssfdi.mch"
#include "compiler_rt/fixunssfsi.mch"
#include "compiler_rt/floatdidf.mch"
#include "compiler_rt/floatdisf.mch"
#include "compiler_rt/floatsidf.mch"
#include "compiler_rt/floatundidf.mch"
#include "compiler_rt/floatundisf.mch"
#include "compiler_rt/floatunsidf.mch"
#include "compiler_rt/floatunsisf.mch"
#include "compiler_rt/fp_mode.mch"
#include "compiler_rt/lshrdi3.mch"
#include "compiler_rt/math.mch"
#include "compiler_rt/muldf3.mch"
#include "compiler_rt/muldi3.mch"
#include "compiler_rt/subdf3.mch"
#include "compiler_rt/subdi3.mch"
#include "compiler_rt/truncdfsf2.mch"
#include "compiler_rt/udivdi3.mch"
#include "compiler_rt/udivmoddi4.mch"
#include "compiler_rt/udivsi3.mch"
#include "compiler_rt/umoddi3.mch"
#include "compiler_rt/umodsi3.mch"

#ifdef __CLANG_MC_FAST_SF
#include "fast_sf/addsf3.mch"
#include "fast_sf/comparesf2.mch"
#include "fast_sf/divsf3.mch"
#include "fast_sf/fixsfsi.mch"
#include "fast_sf/floatsisf.mch"
#include "fast_sf/mulsf3.mch"
#include "fast_sf/subsf3.mch"
#endif
#ifndef __CLANG_MC_FAST_SF
#include "compiler_rt/addsf3.mch"
#include "compiler_rt/comparesf2.mch"
#include "compiler_rt/divsf3.mch"
#include "compiler_rt/fixsfsi.mch"
#include "compiler_rt/floatsisf.mch"
#include "compiler_rt/mulsf3.mch"
#include "compiler_rt/subsf3.mch"
#endif

// LTO supplies libc from bitcode and omits _ll_libc. Native slot calls
// still need the assembly entry points in both link modes.
#ifdef __CLANG_MC_MC263
#include "compute_26_3/slots"
#endif
