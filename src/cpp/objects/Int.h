//
// Created by xia__mc on 2025/5/25.
//

#ifndef CLANG_MC_INT_H
#define CLANG_MC_INT_H

#include "utils/Common.h"

class Int {
private:
    i32 value;
public:
    Int() = delete;

    FORCEINLINE constexpr Int(i32 value) noexcept: value(value) { // NOLINT(*-explicit-constructor)
    }

    [[nodiscard]] inline constexpr bool checkAdd(Int rhs) const noexcept {
        const i64 result = static_cast<i64>(value) + static_cast<i64>(rhs.value);
        return LIKELY(result >= INT32_MIN && result <= INT32_MAX);
    }

    [[nodiscard]] inline constexpr bool checkSub(Int rhs) const noexcept {
        const i64 result = static_cast<i64>(value) - static_cast<i64>(rhs.value);
        return LIKELY(result >= INT32_MIN && result <= INT32_MAX);
    }

    [[nodiscard]] inline constexpr bool checkMul(Int rhs) const noexcept {
        const i64 result = static_cast<i64>(value) * static_cast<i64>(rhs.value);
        return LIKELY(result >= INT32_MIN && result <= INT32_MAX);
    }

    [[nodiscard]] inline constexpr bool checkDiv(Int rhs) const noexcept {
        return rhs.value != 0;
    }

    [[nodiscard]] inline constexpr bool checkRem(Int rhs) const noexcept {
        return rhs.value != 0;
    }

    FORCEINLINE constexpr bool operator==(Int rhs) const noexcept {
        return value == rhs.value;
    }

    FORCEINLINE constexpr bool operator==(i32 rhs) const noexcept {
        return operator==(Int(rhs));
    }

    FORCEINLINE constexpr Int operator+(Int rhs) const noexcept {
        return static_cast<i32>(static_cast<u32>(value) + static_cast<u32>(rhs.value));
    }

    FORCEINLINE constexpr Int operator-(Int rhs) const noexcept {
        return static_cast<i32>(static_cast<u32>(value) - static_cast<u32>(rhs.value));
    }

    FORCEINLINE constexpr Int operator*(Int rhs) const noexcept {
        return static_cast<i32>(static_cast<u32>(value) * static_cast<u32>(rhs.value));
    }

    // Minecraft scoreboard division follows Java Math.floorDiv semantics. The
    // caller must check the divisor before evaluating an operation.
    FORCEINLINE constexpr Int operator/(Int rhs) const noexcept {
        assert(checkDiv(rhs));
        const i64 quotient = static_cast<i64>(value) / static_cast<i64>(rhs.value);
        const i64 remainder = static_cast<i64>(value) % static_cast<i64>(rhs.value);
        const i64 floorQuotient = remainder != 0 && ((value < 0) != (rhs.value < 0))
                                      ? quotient - 1
                                      : quotient;
        return static_cast<i32>(static_cast<u32>(floorQuotient));
    }

    FORCEINLINE constexpr Int operator%(Int rhs) const noexcept {
        assert(checkRem(rhs));
        const i64 quotient = static_cast<i64>(operator/(rhs));
        const i64 remainder = static_cast<i64>(value) - quotient * static_cast<i64>(rhs.value);
        return static_cast<i32>(static_cast<u32>(remainder));
    }

    FORCEINLINE constexpr i32 operator+(i32 rhs) const noexcept { return operator+(Int(rhs)); }
    FORCEINLINE constexpr i32 operator-(i32 rhs) const noexcept { return operator-(Int(rhs)); }
    FORCEINLINE constexpr i32 operator*(i32 rhs) const noexcept { return operator*(Int(rhs)); }
    FORCEINLINE constexpr i32 operator/(i32 rhs) const noexcept { return operator/(Int(rhs)); }
    FORCEINLINE constexpr i32 operator%(i32 rhs) const noexcept { return operator%(Int(rhs)); }

    FORCEINLINE constexpr operator i32() const noexcept { return value; } // NOLINT(*-explicit-constructor)

    [[nodiscard]] FORCEINLINE std::string toString() const {
        return std::to_string(value);
    }
};

#endif //CLANG_MC_INT_H
