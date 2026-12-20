#ifndef _LIBC_MCFPU_H_
#define _LIBC_MCFPU_H_

/*
 * Native Minecraft Java Edition 26.3 `/compute` FPU & integer math primitives.
 *
 * Compile with `--mc-version 26.3` so `std:fpu/*`, `std:math/*`, and
 * `std:fpu_fn/*` are packaged by the linker (pruned automatically under -O1/-O2).
 *
 * Native FPU register slots live in command storage `std:vm`:
 *   fpu_a, fpu_b, fpu_c     - scalar operands (NBT float)
 *   fpu_r                   - scalar result   (NBT float)
 *   fpu_a0..a3, fpu_b0..b3  - fused vector/polynomial operands (dot4 / poly3)
 *
 * Operating directly on native FPU slots avoids IEEE-754 unpack/pack overhead:
 * every arithmetic, trig, root, power, length, dot4, or poly3 step executes in
 * ONE single Minecraft command with ZERO `$` macro expansions.
 */

#include <stdint.h>

#ifdef __cplusplus
extern "C" {
#endif

static inline int32_t __mcfpu_f2u(float v) {
    union { float f; int32_t i; } u;
    u.f = v;
    return u.i;
}

static inline float __mcfpu_u2f(int32_t bits) {
    union { float f; int32_t i; } u;
    u.i = bits;
    return u.f;
}

/* ---- Standard-ABI runtime entry points (implemented in compute_26_3/mathf.mch) ---- */
extern int32_t __mcfpu_isqrt(int32_t x);
extern int32_t __mcfpu_shl(int32_t a, int32_t b);
extern int32_t __mcfpu_sar(int32_t a, int32_t b);
extern int32_t __mcfpu_shr(int32_t a, int32_t b);
extern int32_t __mcfpu_read_r_f32(void);
extern int32_t __mcfpu_hypotf(int32_t a_bits, int32_t b_bits);
extern int32_t __mcfpu_length3f(int32_t a_bits, int32_t b_bits, int32_t c_bits);

#define __MCFPU_DECL_SLOT(SLOT)                                                 \
extern void __mcfpu_load_##SLOT##_int(int32_t x);                               \
extern void __mcfpu_load_##SLOT##_bits(int32_t bits);                           \
static inline void mc_fpu_load_##SLOT##_int(int32_t x) {                        \
    __mcfpu_load_##SLOT##_int(x);                                               \
}                                                                               \
static inline void mc_fpu_load_##SLOT(float x) {                                \
    __mcfpu_load_##SLOT##_bits(__mcfpu_f2u(x));                                 \
}

__MCFPU_DECL_SLOT(a)
__MCFPU_DECL_SLOT(b)
__MCFPU_DECL_SLOT(c)
__MCFPU_DECL_SLOT(a0)
__MCFPU_DECL_SLOT(a1)
__MCFPU_DECL_SLOT(a2)
__MCFPU_DECL_SLOT(a3)
__MCFPU_DECL_SLOT(b0)
__MCFPU_DECL_SLOT(b1)
__MCFPU_DECL_SLOT(b2)
__MCFPU_DECL_SLOT(b3)

/* ---- Exact 32-bit integer square root (floor(sqrt(x)), 0 for x <= 0) ---- */
static inline int32_t mc_isqrt(int32_t x) {
    return __mcfpu_isqrt(x);
}

/* ---- 1-command `/compute` dynamic shifts (zero macros, bit-exact) ---- */
static inline int32_t mc_shl(int32_t a, int32_t b) {
    return __mcfpu_shl(a, b);
}

static inline int32_t mc_sar(int32_t a, int32_t b) {
    return __mcfpu_sar(a, b);
}

static inline uint32_t mc_shr(uint32_t a, int32_t b) {
    return (uint32_t)__mcfpu_shr((int32_t)a, b);
}

/* ---- Move FPU result slot -> operand slot (1 command inline) ---- */
static inline void mc_fpu_mov_r_to_a(void) {
    __asm__ volatile ("inline data modify storage std:vm fpu_a set from storage std:vm fpu_r");
}

static inline void mc_fpu_mov_r_to_b(void) {
    __asm__ volatile ("inline data modify storage std:vm fpu_b set from storage std:vm fpu_r");
}

static inline void mc_fpu_mov_r_to_c(void) {
    __asm__ volatile ("inline data modify storage std:vm fpu_c set from storage std:vm fpu_r");
}

/* ---- Read result slot -> int (1 command inline) or C IEEE-754 float ---- */
static inline int32_t mc_fpu_read_r_int(void) {
    int32_t ret = 0;
    __asm__ volatile (
        "inline execute store result score %0 vm_regs run compute default float std:fpu/read_r"
        : "=r"(ret)
    );
    return ret;
}

static inline int32_t mc_fpu_read_r_milli(void) {
    int32_t ret = 0;
    __asm__ volatile (
        "inline execute store result score %0 vm_regs run compute default float std:fpu/read_r 1000"
        : "=r"(ret)
    );
    return ret;
}

static inline float mc_fpu_read_r_f32(void) {
    return __mcfpu_u2f(__mcfpu_read_r_f32());
}

/* ---- 1-command native FPU operations (std:vm fpu_{a,b,c,...} -> fpu_r) ---- */
#define __MCFPU_DEF_OP(NAME, PROV)                                              \
static inline void mc_fpu_##NAME(void) {                                        \
    __asm__ volatile (                                                          \
        "inline data modify storage std:vm fpu_r set compute default float std:fpu/" #PROV \
    );                                                                          \
}

__MCFPU_DEF_OP(add, add)
__MCFPU_DEF_OP(sub, sub)
__MCFPU_DEF_OP(mul, mul)
__MCFPU_DEF_OP(div, div)
__MCFPU_DEF_OP(mod, mod)
__MCFPU_DEF_OP(pow, pow)
__MCFPU_DEF_OP(sqrt, sqrt)
__MCFPU_DEF_OP(sin, sin)
__MCFPU_DEF_OP(cos, cos)
__MCFPU_DEF_OP(tan, tan)
__MCFPU_DEF_OP(exp, exp)
__MCFPU_DEF_OP(abs, abs)
__MCFPU_DEF_OP(neg, negate)
__MCFPU_DEF_OP(floor, floor)
__MCFPU_DEF_OP(ceil, ceil)
__MCFPU_DEF_OP(round, round)
__MCFPU_DEF_OP(trunc, truncate)
__MCFPU_DEF_OP(min, min)
__MCFPU_DEF_OP(max, max)
__MCFPU_DEF_OP(hypot, hypot)
__MCFPU_DEF_OP(length3, length3)
__MCFPU_DEF_OP(dot4, dot4)
__MCFPU_DEF_OP(poly3, poly3)

/* ---- Convenience high-level helpers ---- */
static inline float mc_hypotf(float a, float b) {
    return __mcfpu_u2f(__mcfpu_hypotf(__mcfpu_f2u(a), __mcfpu_f2u(b)));
}

static inline float mc_length3f(float a, float b, float c) {
    return __mcfpu_u2f(__mcfpu_length3f(__mcfpu_f2u(a), __mcfpu_f2u(b), __mcfpu_f2u(c)));
}

#ifdef __cplusplus
}
#endif

#endif /* _LIBC_MCFPU_H_ */
