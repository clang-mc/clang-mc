#pragma once

#include <stdint.h>

#if !defined(__MCASM_ABI_VERSION__) || __MCASM_ABI_VERSION__ != 2
#error "mcasm_memory.h requires the Mcasm C ABI v2 compiler"
#endif

/* C data addresses count bytes. Raw Mcasm memory operands count slots.
 * These conversions do not access memory or make a read-modify-write atomic.
 * Use only with data objects in VM memory, never with function IDs. */
static inline uintptr_t mcasm_slot_of(const volatile void *ptr) {
    return (uintptr_t)ptr / 4u;
}

static inline unsigned mcasm_lane_of(const volatile void *ptr) {
    return (unsigned)((uintptr_t)ptr % 4u);
}

/* The first byte of a VM slot. The caller supplies a valid slot index. */
static inline unsigned char *mcasm_slot_base(uintptr_t slot) {
    return (unsigned char *)(slot * 4u);
}
