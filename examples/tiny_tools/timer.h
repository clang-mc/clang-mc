#pragma once

#ifdef HOST
#define EXPORT
#else
#define EXPORT __declspec(dllexport)
#endif

#ifdef BENCH
#define START() __asm__ volatile("inline stopwatch restart tiny:timer" ::: "memory")
#define LAP(id)                                                                                        \
    __asm__ volatile("inline execute store result score " #id                                          \
                     " tinybench run stopwatch query tiny:timer 1000000" ::                            \
                         : "memory")
#else
#define START() ((void)0)
#define LAP(id) ((void)0)
#endif
