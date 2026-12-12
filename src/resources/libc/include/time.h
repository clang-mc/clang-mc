#ifndef _LIBC_TIME_H_
#define _LIBC_TIME_H_

/*
 * Standard C <time.h> subset for clang-mc backed by Minecraft 1.21.11+ / 26.3
 * native `/stopwatch` (real-world wall-clock time, millisecond precision, OP 2).
 * Compile with `--mc-version 1.21.11` (or newer, e.g. `26.3`) to package and
 * initialize `std:time/init`.
 */

#include <stddef.h>
#include <stdint.h>

#ifdef __cplusplus
extern "C" {
#endif

typedef int32_t clock_t;
typedef int32_t time_t;

#define CLOCKS_PER_SEC 1000

/*
 * Monotonic wall-clock milliseconds since VM init (or last mc_clock_restart()).
 * Acts as clang-mc's real-time `rdtsc` primitive without needing external mods.
 */
static inline void
mc_clock_init(void)
{
    __asm__ volatile ("inline function std:time/init");
}

static inline int32_t
mc_clock_ms(void)
{
    int32_t ret = 0;
    __asm__ volatile (
        "inline execute unless score time_mono_init vm_regs matches 1 run function std:time/init\n"
        "inline execute store result score %0 vm_regs run stopwatch query std:mono 1000"
        : "=r"(ret)
    );
    return ret;
}

static inline void
mc_clock_restart(void)
{
    __asm__ volatile (
        "inline execute unless score time_mono_init vm_regs matches 1 run function std:time/init\n"
        "inline stopwatch restart std:mono"
    );
}

static inline clock_t
clock(void)
{
    return (clock_t)mc_clock_ms();
}

static inline time_t
time(time_t *out)
{
    time_t secs = (time_t)(mc_clock_ms() / 1000);
    if (out != NULL) {
        *out = secs;
    }
    return secs;
}

static inline double
difftime(time_t t1, time_t t0)
{
    return (double)(t1 - t0);
}

#ifdef __cplusplus
}
#endif

#endif /* _LIBC_TIME_H_ */
