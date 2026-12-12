/*
 * Adaptive Multi-Slot Scheduler Demo for clang-mc (MC 1.21.11+ / 26.3).
 *
 * Demonstrates:
 *   1. <time.h> real-time wall-clock `clock()` / `mc_clock_ms()` backed by `/stopwatch`
 *   2. <mcsched.h> zero-stack Protothread coroutine with `MC_CORO_YIELD_IF_BUDGET()`
 *   3. Automatic WPO-aware `#minecraft:tick` multi-slot generation by clang-mc Builder
 */
#include <stdio.h>
#include <time.h>
#include <mcsched.h>

static McCoro g_coro;
static int g_row = 0;
static int g_sum = 0;
static int g_t0 = 0;

static int matmul_coro_slice(void) {
    MC_CORO_BEGIN(&g_coro);
    g_t0 = mc_clock_ms();
    g_sum = 0;
    for (g_row = 0; g_row < 32; g_row++) {
        int col = 0;
        for (col = 0; col < 32; col++) {
            g_sum += (g_row * 7 + col * 3 + 1) % 97;
        }
        /* Yields to next fresh 65,536-cmd slot or next tick once ms budget is reached */
        MC_CORO_YIELD_IF_BUDGET(&g_coro);
    }
    printf("Adaptive task done! sum=%d elapsed=%dms (max_slots=%d, budget=%dms)\n",
           g_sum, mc_clock_ms() - g_t0, mc_sched_max_slots(), mc_sched_budget_ms());
    MC_CORO_END(&g_coro);
}

int main(void) {
    MC_CORO_INIT(&g_coro);
    mc_sched_start(NULL, matmul_coro_slice);
    return 0;
}
