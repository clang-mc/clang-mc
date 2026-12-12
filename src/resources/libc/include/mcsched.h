#ifndef _LIBC_MCSCHED_H_
#define _LIBC_MCSCHED_H_

/*
 * mcsched.h - Adaptive Dual-Stopwatch Multi-Slot Cooperative Scheduler for clang-mc
 *             (Minecraft Java Edition 1.21.11+ / 26.3).
 *
 * Architecture:
 *   - When any translation unit references `std:sched/start` or `std:sched/init`,
 *     clang-mc's Builder::link() automatically preserves the scheduler functions through WPO
 *     and registers `std:sched/tick_begin` + `std:sched/slot_0..7` as independent
 *     entries in `data/minecraft/tags/function/tick.json`.
 *   - Each `#minecraft:tick` entry executes in its own fresh 65,536-command
 *     ExecutionContext, allowing heavy workloads to consume idle milliseconds
 *     within a single 50ms (20 TPS) tick without exceeding `maxCommandChainLength`.
 *   - Outer stopwatch (`std:sched_frame`) detects real wall-clock TPS drops and
 *     runs an AIMD controller (with GC jitter & Esc-pause filtering).
 *   - Inner stopwatch (`std:sched_work`) enforces a real-time millisecond deadline
 *     across same-tick slots and inside user loops (`mc_sched_should_yield()`).
 */

#include <stddef.h>
#include <stdint.h>

#ifdef __cplusplus
extern "C" {
#endif

typedef enum {
    MC_TASK_DONE = 0, /* Task finished: stop scheduling */
    MC_TASK_MORE = 1, /* More work pending: continue on next same-tick slot if within ms budget */
    MC_TASK_WAIT = 2  /* Blocked on input/idle: end this tick without expanding AIMD window */
} McTaskStatus;

typedef int (*mc_sched_fn)(void);

static inline void
mc_sched_init(void)
{
    __asm__ volatile ("inline function std:sched/init");
}

/*
 * Start (or replace) the active adaptive task.
 *   - on_tick  : invoked once per Minecraft tick in slot_0 (clock / input / first slice).
 *                May be NULL if on_slice should also run in slot_0.
 *   - on_slice : invoked in slot_1..slot_7 within the same tick while under ms budget.
 *                May be NULL for single-slice-per-tick tasks.
 */
static inline void
mc_sched_start(mc_sched_fn on_tick, mc_sched_fn on_slice)
{
    int tick_uid = (on_tick != NULL) ? (int)(uintptr_t)on_tick : -1;
    int slice_uid = (on_slice != NULL) ? (int)(uintptr_t)on_slice : -1;
    __asm__ volatile (
        "inline scoreboard players set r0 vm_regs %0\n"
        "inline scoreboard players set r1 vm_regs %1\n"
        "inline function std:sched/start"
        :
        : "r"(tick_uid), "r"(slice_uid)
        : "r0", "r1"
    );
}

static inline void
mc_sched_stop(void)
{
    __asm__ volatile ("inline function std:sched/stop");
}

/* Configure adaptive ms budget floor/ceiling (default 6..36 ms) and hard slot cap (1..8). */
static inline void
mc_sched_set_bounds(int min_ms, int max_ms, int hard_slots)
{
    if (min_ms < 1) min_ms = 1;
    if (min_ms > 45) min_ms = 45;
    if (max_ms < min_ms) max_ms = min_ms;
    if (max_ms > 45) max_ms = 45;
    if (hard_slots < 1) hard_slots = 1;
    if (hard_slots > 8) hard_slots = 8;
    __asm__ volatile (
        "inline execute unless score sched_c2 vm_regs matches 2 run function std:sched/init\n"
        "inline scoreboard players set sched_min_ms vm_regs %0\n"
        "inline scoreboard players set sched_max_ms vm_regs %1\n"
        "inline scoreboard players set sched_hard_slots vm_regs %2\n"
        "inline scoreboard players operation sched_budget_ms vm_regs > sched_min_ms vm_regs\n"
        "inline scoreboard players operation sched_budget_ms vm_regs < sched_max_ms vm_regs\n"
        "inline scoreboard players operation sched_max_slots vm_regs < sched_hard_slots vm_regs"
        :
        : "r"(min_ms), "r"(max_ms), "r"(hard_slots)
    );
}

/* Real-time elapsed milliseconds spent inside scheduler slices during the current tick. */
static inline int
mc_sched_work_ms(void)
{
    int ret = 0;
    __asm__ volatile (
        "inline execute store result score %0 vm_regs run stopwatch query std:sched_work 1000"
        : "=r"(ret)
    );
    return ret;
}

static inline int
mc_sched_budget_ms(void)
{
    int ret = 0;
    __asm__ volatile (
        "inline scoreboard players operation %0 vm_regs = sched_budget_ms vm_regs"
        : "=r"(ret)
    );
    return ret;
}

static inline int
mc_sched_frame_ms(void)
{
    int ret = 0;
    __asm__ volatile (
        "inline scoreboard players operation %0 vm_regs = sched_frame_ms vm_regs"
        : "=r"(ret)
    );
    return ret;
}

static inline int
mc_sched_max_slots(void)
{
    int ret = 0;
    __asm__ volatile (
        "inline scoreboard players operation %0 vm_regs = sched_max_slots vm_regs"
        : "=r"(ret)
    );
    return ret;
}

static inline int
mc_sched_slots_ran(void)
{
    int ret = 0;
    __asm__ volatile (
        "inline scoreboard players operation %0 vm_regs = sched_slots_ran vm_regs"
        : "=r"(ret)
    );
    return ret;
}

static inline int
mc_sched_time_left_ms(void)
{
    int left = mc_sched_budget_ms() - mc_sched_work_ms();
    return (left > 0) ? left : 0;
}

/* Lightweight safepoint check for user loops: returns 1 when current tick ms budget is reached. */
static inline int
mc_sched_should_yield(void)
{
    return (mc_sched_work_ms() >= mc_sched_budget_ms()) ? 1 : 0;
}

/*
 * ---- Zero-Stack Protothread Coroutine Sugar (asyncio-style syntax in plain C99) ----
 * Usage:
 *   static McCoro g_coro;
 *   static int g_i; // variables live across yields must be static / in context struct
 *   int my_slice(void) {
 *       MC_CORO_BEGIN(&g_coro);
 *       for (g_i = 0; g_i < 10000; g_i++) {
 *           do_chunk(g_i);
 *           MC_CORO_YIELD_IF_BUDGET(&g_coro);
 *       }
 *       MC_CORO_END(&g_coro);
 *   }
 */
typedef struct {
    int _pc;
} McCoro;

#define MC_CORO_INIT(c) do { (c)->_pc = 0; } while (0)

#define MC_CORO_BEGIN(c) switch ((c)->_pc) { case 0:

#define MC_CORO_YIELD(c) do { (c)->_pc = __LINE__; return MC_TASK_MORE; case __LINE__:; } while (0)

#define MC_CORO_YIELD_IF_BUDGET(c) do { \
    if (mc_sched_should_yield()) { \
        (c)->_pc = __LINE__; \
        return MC_TASK_MORE; \
    } \
    case __LINE__:; \
} while (0)

#define MC_CORO_WAIT(c, cond) do { \
    (c)->_pc = __LINE__; \
    case __LINE__: \
    if (!(cond)) return MC_TASK_WAIT; \
} while (0)

#define MC_CORO_END(c) } (c)->_pc = 0; return MC_TASK_DONE

#ifdef __cplusplus
}
#endif

#endif /* _LIBC_MCSCHED_H_ */
