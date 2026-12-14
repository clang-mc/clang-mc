#ifndef _LIBC_MCSCANF_H_
#define _LIBC_MCSCANF_H_

/*
 * mcscanf: formatted input for clang-mc. scanf/vscanf use a mode selector
 * to choose a Minecraft Vanilla input source. The scanf and sscanf families
 * support %d, %i, %u, %o, %x, %X, %p, %c, %s, %[...], %n and %%;
 * floating-point and wide-character conversions are unsupported.
 *
 * Input modes:
 *   - SCANF_BUFFER                 Existing `std:vm input.text` buffer
 *   - SCANF_BOOK(page)             Held Book & Quill page
 *   - SCANF_LECTERN(x, y, z, page) Lectern book page at block coordinates
 *   - SCANF_SIGN(x, y, z, line)    Sign front_text line at block coordinates
 *   - SCANF_ITEM_NAME              Held item custom_name
 *   - SCANF_KEYBOARD               Non-OP chat QWERTY keyboard (/trigger std_input_kb)
 *   - SCANF_DIALOG                 MC 1.21.6+ native text dialog (@s)
 *   - SCANF_DIALOG_ALL             MC 1.21.6+ native text dialog (@a)
 *   - SCANF_PLAYER_KEYS            Real-time movement/action bitmask (MC 1.21.2+)
 *   - SCANF_PLAYER_KEYS_NEAREST    Nearest player movement/action bitmask
 *   - SCANF_PLAYER_SLOT            Selected hotbar slot (0..8)
 *   - SCANF_PLAYER_YAW100          Yaw * 100
 *   - SCANF_PLAYER_PITCH100        Pitch * 100
 *   - SCANF_PLAYER                 "<keys> <slot> <yaw100> <pitch100>"
 */

#include <stdarg.h>
#include <stddef.h>
#include <stdint.h>

#ifdef __cplusplus
extern "C" {
#endif

#ifndef EOF
#define EOF (-1)
#endif

/* Bitmask flags returned by SCANF_PLAYER_KEYS / SCANF_PLAYER_KEYS_NEAREST / SCANF_PLAYER. */
typedef enum {
    INPUT_KEY_FORWARD  = 1 << 0,
    INPUT_KEY_BACKWARD = 1 << 1,
    INPUT_KEY_LEFT     = 1 << 2,
    INPUT_KEY_RIGHT    = 1 << 3,
    INPUT_KEY_JUMP     = 1 << 4,
    INPUT_KEY_SNEAK    = 1 << 5,
    INPUT_KEY_SPRINT   = 1 << 6
} InputKeyFlag;

typedef enum {
    SCANF_MODE_BUFFER = 0,
    SCANF_MODE_BOOK,
    SCANF_MODE_LECTERN,
    SCANF_MODE_SIGN,
    SCANF_MODE_ITEM_NAME,
    SCANF_MODE_KEYBOARD,
    SCANF_MODE_DIALOG,
    SCANF_MODE_DIALOG_ALL,
    SCANF_MODE_PLAYER_KEYS,
    SCANF_MODE_PLAYER_KEYS_NEAREST,
    SCANF_MODE_PLAYER_SLOT,
    SCANF_MODE_PLAYER_YAW100,
    SCANF_MODE_PLAYER_PITCH100,
    SCANF_MODE_PLAYER
} ScanfModeKind;

typedef struct {
    ScanfModeKind kind;
    int           x;
    int           y;
    int           z;
    int           index;
} ScanfMode;

/* Keep constant modes visible at the scanf call site, including at -O0. */
#ifdef __cplusplus
#define _mc_scanf_mode(k, x, y, z, i) (ScanfMode{(k), (x), (y), (z), (i)})
#else
#define _mc_scanf_mode(k, x, y, z, i) ((ScanfMode){(k), (x), (y), (z), (i)})
#endif

#define SCANF_BUFFER                    _mc_scanf_mode(SCANF_MODE_BUFFER, 0, 0, 0, 0)
#define SCANF_BOOK(page)                _mc_scanf_mode(SCANF_MODE_BOOK, 0, 0, 0, (page))
#define SCANF_LECTERN(x, y, z, page)    _mc_scanf_mode(SCANF_MODE_LECTERN, (x), (y), (z), (page))
#define SCANF_SIGN(x, y, z, line)       _mc_scanf_mode(SCANF_MODE_SIGN, (x), (y), (z), (line))
#define SCANF_ITEM_NAME                 _mc_scanf_mode(SCANF_MODE_ITEM_NAME, 0, 0, 0, 0)
#define SCANF_KEYBOARD                  _mc_scanf_mode(SCANF_MODE_KEYBOARD, 0, 0, 0, 0)
#define SCANF_DIALOG                    _mc_scanf_mode(SCANF_MODE_DIALOG, 0, 0, 0, 0)
#define SCANF_DIALOG_ALL                _mc_scanf_mode(SCANF_MODE_DIALOG_ALL, 0, 0, 0, 0)
#define SCANF_PLAYER_KEYS               _mc_scanf_mode(SCANF_MODE_PLAYER_KEYS, 0, 0, 0, 0)
#define SCANF_PLAYER_KEYS_NEAREST       _mc_scanf_mode(SCANF_MODE_PLAYER_KEYS_NEAREST, 0, 0, 0, 0)
#define SCANF_PLAYER_SLOT               _mc_scanf_mode(SCANF_MODE_PLAYER_SLOT, 0, 0, 0, 0)
#define SCANF_PLAYER_YAW100             _mc_scanf_mode(SCANF_MODE_PLAYER_YAW100, 0, 0, 0, 0)
#define SCANF_PLAYER_PITCH100           _mc_scanf_mode(SCANF_MODE_PLAYER_PITCH100, 0, 0, 0, 0)
#define SCANF_PLAYER                    _mc_scanf_mode(SCANF_MODE_PLAYER, 0, 0, 0, 0)

#define _MC_SCANF_BUF_CAP (256 + 1)

#define _MC_INPUT_SOURCE_NONE     0
#define _MC_INPUT_SOURCE_KEYBOARD 1
#define _MC_INPUT_SOURCE_DIALOG   2
#define _MC_INPUT_SOURCE_NBT      3

/* --- Character & integer helpers ----------------------------------------- */

static inline int
_mc_scanf_isspace(int c)
{
    return c == ' ' || c == '\t' || c == '\n' || c == '\r' || c == '\f' || c == '\v';
}

static inline int
_mc_scanf_digit(int c, int base)
{
    int d = -1;

    if (c >= '0' && c <= '9') {
        d = c - '0';
    } else if (c >= 'a' && c <= 'z') {
        d = c - 'a' + 10;
    } else if (c >= 'A' && c <= 'Z') {
        d = c - 'A' + 10;
    }
    return (d >= 0 && d < base) ? d : -1;
}

static inline size_t
_mc_scanf_i32_to_str(int val, char *dst, size_t cap)
{
    char rev[16];
    size_t rev_len = 0u;
    size_t pos = 0u;
    unsigned int uval;

    if (dst == NULL || cap == 0u) {
        return 0u;
    }
    if (val < 0) {
        if (pos + 1u < cap) {
            dst[pos++] = '-';
        }
        uval = 0u - (unsigned int)val;
    } else {
        uval = (unsigned int)val;
    }
    do {
        rev[rev_len++] = (char)('0' + (int)(uval % 10u));
        uval /= 10u;
    } while (uval != 0u && rev_len < sizeof(rev));

    while (rev_len > 0u && pos + 1u < cap) {
        dst[pos++] = rev[--rev_len];
    }
    dst[pos] = '\0';
    return pos;
}

/* --- Minecraft VM input bridge ------------------------------------------- */

static inline void
_mc_scanf_ensure_init(void)
{
    __asm__ volatile (
        "inline execute unless score input_init vm_regs matches 1 run function std:input/init"
    );
}

static inline int
_mc_scanf_read_text(char *dst, size_t cap)
{
    int raw_len;
    int copy_len;
    int i;
    int ch;

    if (dst == NULL || cap == 0u) {
        return -1;
    }
    __asm__ volatile (
        "inline function std:input/length\n"
        "inline scoreboard players operation %0 vm_regs = rax vm_regs"
        : "=r"(raw_len)
        :
        : "rax"
    );
    if (raw_len <= 0) {
        dst[0] = '\0';
        return 0;
    }
    copy_len = raw_len;
    if ((size_t)copy_len >= cap) {
        copy_len = (int)(cap - 1u);
    }
    for (i = 0; i < copy_len; i++) {
        __asm__ volatile (
            "inline scoreboard players set r0 vm_regs %1\n"
            "inline function std:input/char_at\n"
            "inline scoreboard players operation %0 vm_regs = rax vm_regs"
            : "=r"(ch)
            : "r"(i)
            : "r0", "rax"
        );
        dst[i] = (char)ch;
    }
    dst[copy_len] = '\0';
    return copy_len;
}

static inline int
_mc_scanf_read_block_nbt(int x, int y, int z, int idx, int is_sign)
{
    int len;

    __asm__ volatile (
        "inline data modify storage std:vm input.text set value \"\"\n"
        "inline data modify storage std:vm input.pos set value %{x: 0, y: 0, z: 0, idx: 0%}\n"
        "inline data modify storage std:vm input.pos.x set value %0\n"
        "inline data modify storage std:vm input.pos.y set value %1\n"
        "inline data modify storage std:vm input.pos.z set value %2\n"
        "inline data modify storage std:vm input.pos.idx set value %3"
        :
        : "r"(x), "r"(y), "r"(z), "r"(idx)
    );
    if (is_sign) {
        __asm__ volatile ("inline function std:_internal/input_read_sign_at with storage std:vm input.pos");
    } else {
        __asm__ volatile ("inline function std:_internal/input_read_lectern_at with storage std:vm input.pos");
    }
    __asm__ volatile (
        "inline function std:_internal/input_finish_text\n"
        "inline scoreboard players operation %0 vm_regs = rax vm_regs"
        : "=r"(len)
        :
        : "rax"
    );
    return len;
}

static inline int
_mc_scanf_consume_ready_if_set(void)
{
    int ready;

    __asm__ volatile (
        "inline function std:input/consume_ready\n"
        "inline scoreboard players operation %0 vm_regs = rax vm_regs"
        : "=r"(ready)
        :
        : "rax"
    );
    return ready;
}

static inline int
_mc_scanf_consume_ready_for_source(int expected_source)
{
    int ready = 0;
    int source = 0;

    __asm__ volatile (
        "inline scoreboard players operation %0 vm_regs = input_ready vm_regs\n"
        "inline scoreboard players operation %1 vm_regs = input_source vm_regs"
        : "=r"(ready), "=r"(source)
    );
    if (ready != 1 || source != expected_source) {
        return 0;
    }
    _mc_scanf_consume_ready_if_set();
    return 1;
}

static inline int
_mc_scanf_get_open(void)
{
    int open_state;

    __asm__ volatile (
        "inline scoreboard players operation %0 vm_regs = input_open vm_regs"
        : "=r"(open_state)
    );
    return open_state;
}

static inline int
_mc_scanf_sample_player(ScanfModeKind kind)
{
    int val = 0;

    switch (kind) {
    case SCANF_MODE_PLAYER_KEYS:
        __asm__ volatile (
            "inline function std:input/player_keys\n"
            "inline scoreboard players operation %0 vm_regs = rax vm_regs"
            : "=r"(val)
            :
            : "rax"
        );
        return val;
    case SCANF_MODE_PLAYER_KEYS_NEAREST:
        __asm__ volatile (
            "inline function std:input/player_keys_nearest\n"
            "inline scoreboard players operation %0 vm_regs = rax vm_regs"
            : "=r"(val)
            :
            : "rax"
        );
        return val;
    case SCANF_MODE_PLAYER_SLOT:
        __asm__ volatile (
            "inline function std:input/player_slot\n"
            "inline scoreboard players operation %0 vm_regs = rax vm_regs"
            : "=r"(val)
            :
            : "rax"
        );
        return val;
    case SCANF_MODE_PLAYER_YAW100:
        __asm__ volatile (
            "inline function std:input/player_yaw100\n"
            "inline scoreboard players operation %0 vm_regs = rax vm_regs"
            : "=r"(val)
            :
            : "rax"
        );
        return val;
    case SCANF_MODE_PLAYER_PITCH100:
        __asm__ volatile (
            "inline function std:input/player_pitch100\n"
            "inline scoreboard players operation %0 vm_regs = rax vm_regs"
            : "=r"(val)
            :
            : "rax"
        );
        return val;
    default:
        return 0;
    }
}

typedef int (*_mc_dialog_reader)(ScanfModeKind, char *, size_t);

static inline int
_mc_scanf_dialog(ScanfModeKind kind, char *dst, size_t cap)
{
    int polled;
    if (_mc_scanf_consume_ready_for_source(_MC_INPUT_SOURCE_DIALOG)) {
        return _mc_scanf_read_text(dst, cap);
    }
    if (_mc_scanf_get_open() != 2) {
        if (kind == SCANF_MODE_DIALOG_ALL) {
            __asm__ volatile ("inline function std:input/dialog_open_all");
        } else {
            __asm__ volatile ("inline function std:input/dialog_open");
        }
        return -1;
    }
    __asm__ volatile (
        "inline function std:input/dialog_poll\n"
        "inline scoreboard players operation %0 vm_regs = rax vm_regs"
        : "=r"(polled)
        :
        : "rax"
    );
    if (polled == 1) {
        _mc_scanf_consume_ready_if_set();
        return _mc_scanf_read_text(dst, cap);
    }
    return -1;
}

static inline int
_mc_scanf_fetch(ScanfMode mode, char *dst, size_t cap, _mc_dialog_reader dialog)
{
    int len = 0;
    int polled = 0;
    size_t pos;

    if (dst == NULL || cap == 0u) {
        return -1;
    }
    dst[0] = '\0';
    /* The caller may have filled input.text before the first scanf. */
    if (mode.kind != SCANF_MODE_BUFFER) {
        _mc_scanf_ensure_init();
    }

    switch (mode.kind) {
    case SCANF_MODE_BUFFER:
        _mc_scanf_consume_ready_if_set();
        len = _mc_scanf_read_text(dst, cap);
        return len > 0 ? len : -1;

    case SCANF_MODE_BOOK:
        __asm__ volatile (
            "inline scoreboard players set r0 vm_regs %1\n"
            "inline function std:input/read_book\n"
            "inline scoreboard players operation %0 vm_regs = rax vm_regs"
            : "=r"(len)
            : "r"(mode.index)
            : "r0", "rax"
        );
        if (len <= 0) {
            return -1;
        }
        _mc_scanf_consume_ready_if_set();
        return _mc_scanf_read_text(dst, cap);

    case SCANF_MODE_LECTERN:
        len = _mc_scanf_read_block_nbt(mode.x, mode.y, mode.z, mode.index, 0);
        if (len <= 0) {
            return -1;
        }
        _mc_scanf_consume_ready_if_set();
        return _mc_scanf_read_text(dst, cap);

    case SCANF_MODE_SIGN:
        len = _mc_scanf_read_block_nbt(mode.x, mode.y, mode.z, mode.index, 1);
        if (len <= 0) {
            return -1;
        }
        _mc_scanf_consume_ready_if_set();
        return _mc_scanf_read_text(dst, cap);

    case SCANF_MODE_ITEM_NAME:
        __asm__ volatile (
            "inline function std:input/read_item_name\n"
            "inline scoreboard players operation %0 vm_regs = rax vm_regs"
            : "=r"(len)
            :
            : "rax"
        );
        if (len <= 0) {
            return -1;
        }
        _mc_scanf_consume_ready_if_set();
        return _mc_scanf_read_text(dst, cap);

    case SCANF_MODE_KEYBOARD:
        if (_mc_scanf_consume_ready_for_source(_MC_INPUT_SOURCE_KEYBOARD)) {
            return _mc_scanf_read_text(dst, cap);
        }
        if (_mc_scanf_get_open() != 1) {
            __asm__ volatile ("inline function std:input/keyboard_open");
            return -1;
        }
        __asm__ volatile (
            "inline function std:input/keyboard_poll\n"
            "inline scoreboard players operation %0 vm_regs = rax vm_regs"
            : "=r"(polled)
            :
            : "rax"
        );
        if (polled == 1) {
            _mc_scanf_consume_ready_if_set();
            return _mc_scanf_read_text(dst, cap);
        }
        return -1;

    case SCANF_MODE_DIALOG:
    case SCANF_MODE_DIALOG_ALL:
        return dialog ? dialog(mode.kind, dst, cap) : -1;

    case SCANF_MODE_PLAYER_KEYS:
    case SCANF_MODE_PLAYER_KEYS_NEAREST:
    case SCANF_MODE_PLAYER_SLOT:
    case SCANF_MODE_PLAYER_YAW100:
    case SCANF_MODE_PLAYER_PITCH100:
        return (int)_mc_scanf_i32_to_str(_mc_scanf_sample_player(mode.kind), dst, cap);

    case SCANF_MODE_PLAYER:
        pos = 0u;
        pos += _mc_scanf_i32_to_str(_mc_scanf_sample_player(SCANF_MODE_PLAYER_KEYS), dst + pos, cap - pos);
        if (pos + 1u < cap) {
            dst[pos++] = ' ';
        }
        pos += _mc_scanf_i32_to_str(_mc_scanf_sample_player(SCANF_MODE_PLAYER_SLOT), dst + pos, cap - pos);
        if (pos + 1u < cap) {
            dst[pos++] = ' ';
        }
        pos += _mc_scanf_i32_to_str(_mc_scanf_sample_player(SCANF_MODE_PLAYER_YAW100), dst + pos, cap - pos);
        if (pos + 1u < cap) {
            dst[pos++] = ' ';
        }
        pos += _mc_scanf_i32_to_str(_mc_scanf_sample_player(SCANF_MODE_PLAYER_PITCH100), dst + pos, cap - pos);
        dst[pos] = '\0';
        return (int)pos;

    default:
        return -1;
    }
}

/* --- ISO C formatted scanning engine ------------------------------------- */

typedef enum {
    _MC_SCANF_LEN_DEFAULT = 0,
    _MC_SCANF_LEN_HH,
    _MC_SCANF_LEN_H,
    _MC_SCANF_LEN_L,
    _MC_SCANF_LEN_LL,
    _MC_SCANF_LEN_Z
} _McScanfLenMod;

static inline void
_mc_scanf_store_signed(_McScanfLenMod mod, va_list *ap, long long val)
{
    switch (mod) {
    case _MC_SCANF_LEN_HH:
        *va_arg(*ap, signed char *) = (signed char)val;
        break;
    case _MC_SCANF_LEN_H:
        *va_arg(*ap, short *) = (short)val;
        break;
    case _MC_SCANF_LEN_L:
        *va_arg(*ap, long *) = (long)val;
        break;
    case _MC_SCANF_LEN_LL:
        *va_arg(*ap, long long *) = val;
        break;
    case _MC_SCANF_LEN_Z:
        *va_arg(*ap, size_t *) = (size_t)val;
        break;
    default:
        *va_arg(*ap, int *) = (int)val;
        break;
    }
}

static inline void
_mc_scanf_store_unsigned(_McScanfLenMod mod, va_list *ap, unsigned long long val)
{
    switch (mod) {
    case _MC_SCANF_LEN_HH:
        *va_arg(*ap, unsigned char *) = (unsigned char)val;
        break;
    case _MC_SCANF_LEN_H:
        *va_arg(*ap, unsigned short *) = (unsigned short)val;
        break;
    case _MC_SCANF_LEN_L:
        *va_arg(*ap, unsigned long *) = (unsigned long)val;
        break;
    case _MC_SCANF_LEN_LL:
        *va_arg(*ap, unsigned long long *) = val;
        break;
    case _MC_SCANF_LEN_Z:
        *va_arg(*ap, size_t *) = (size_t)val;
        break;
    default:
        *va_arg(*ap, unsigned int *) = (unsigned int)val;
        break;
    }
}

static inline int
_mc_scanf_in_scanset(int ch, const char *set_start, const char *set_end, int negate)
{
    const char *q = set_start;
    int matched = 0;

    while (q < set_end) {
        if (q + 2 < set_end && q[1] == '-') {
            unsigned char lo = (unsigned char)q[0];
            unsigned char hi = (unsigned char)q[2];
            unsigned char uc = (unsigned char)ch;

            if (lo <= uc && uc <= hi) {
                matched = 1;
                break;
            }
            q += 3;
        } else {
            if ((unsigned char)*q == (unsigned char)ch) {
                matched = 1;
                break;
            }
            q++;
        }
    }
    return negate ? !matched : matched;
}

static inline int
__mc_vsscanf(const char *str, const char *fmt, va_list ap)
{
    const char *s = str;
    const char *p = fmt;
    va_list args;
    int assigned = 0;

    if (str == NULL || fmt == NULL) {
        return EOF;
    }
    va_copy(args, ap);

    while (*p != '\0') {
        int suppress = 0;
        int width = 0;
        _McScanfLenMod len_mod = _MC_SCANF_LEN_DEFAULT;
        char conv;

        if (_mc_scanf_isspace((unsigned char)*p)) {
            while (_mc_scanf_isspace((unsigned char)*p)) {
                p++;
            }
            while (_mc_scanf_isspace((unsigned char)*s)) {
                s++;
            }
            continue;
        }

        if (*p != '%') {
            if (*s == '\0') {
                va_end(args);
                return assigned > 0 ? assigned : EOF;
            }
            if (*s != *p) {
                va_end(args);
                return assigned;
            }
            s++;
            p++;
            continue;
        }

        p++;
        if (*p == '%') {
            if (*s == '\0') {
                va_end(args);
                return assigned > 0 ? assigned : EOF;
            }
            if (*s != '%') {
                va_end(args);
                return assigned;
            }
            s++;
            p++;
            continue;
        }

        if (*p == '*') {
            suppress = 1;
            p++;
        }
        while (*p >= '0' && *p <= '9') {
            width = width * 10 + (*p - '0');
            p++;
        }
        if (*p == 'h') {
            p++;
            if (*p == 'h') {
                len_mod = _MC_SCANF_LEN_HH;
                p++;
            } else {
                len_mod = _MC_SCANF_LEN_H;
            }
        } else if (*p == 'l') {
            p++;
            if (*p == 'l') {
                len_mod = _MC_SCANF_LEN_LL;
                p++;
            } else {
                len_mod = _MC_SCANF_LEN_L;
            }
        } else if (*p == 'z') {
            len_mod = _MC_SCANF_LEN_Z;
            p++;
        }

        conv = *p;
        if (conv == '\0') {
            break;
        }
        p++;

        if (conv == 'n') {
            if (!suppress) {
                _mc_scanf_store_signed(len_mod, &args, (long long)(s - str));
            }
            continue;
        }

        if (conv == 'c') {
            int count = (width > 0) ? width : 1;
            char *out = suppress ? NULL : va_arg(args, char *);
            int i;

            if (*s == '\0') {
                va_end(args);
                return assigned > 0 ? assigned : EOF;
            }
            for (i = 0; i < count; i++) {
                if (*s == '\0') {
                    va_end(args);
                    return assigned;
                }
                if (!suppress) {
                    out[i] = *s;
                }
                s++;
            }
            if (!suppress) {
                assigned++;
            }
            continue;
        }

        if (conv == '[') {
            int negate = 0;
            const char *set_start;
            const char *set_end;
            int limit = (width > 0) ? width : 0x7fffffff;
            int count = 0;
            char *out;

            if (*p == '^') {
                negate = 1;
                p++;
            }
            set_start = p;
            if (*p == ']') {
                p++;
            }
            while (*p != '\0' && *p != ']') {
                p++;
            }
            if (*p != ']') {
                va_end(args);
                return assigned;
            }
            set_end = p;
            p++;

            if (*s == '\0') {
                va_end(args);
                return assigned > 0 ? assigned : EOF;
            }
            out = suppress ? NULL : va_arg(args, char *);
            while (count < limit && *s != '\0' &&
                   _mc_scanf_in_scanset((unsigned char)*s, set_start, set_end, negate)) {
                if (!suppress) {
                    out[count] = *s;
                }
                s++;
                count++;
            }
            if (count == 0) {
                va_end(args);
                return assigned;
            }
            if (!suppress) {
                out[count] = '\0';
                assigned++;
            }
            continue;
        }

        /* All remaining conversions skip leading whitespace. */
        while (_mc_scanf_isspace((unsigned char)*s)) {
            s++;
        }
        if (*s == '\0') {
            va_end(args);
            return assigned > 0 ? assigned : EOF;
        }

        if (conv == 's') {
            int limit = (width > 0) ? width : 0x7fffffff;
            int count = 0;
            char *out = suppress ? NULL : va_arg(args, char *);

            while (count < limit && *s != '\0' && !_mc_scanf_isspace((unsigned char)*s)) {
                if (!suppress) {
                    out[count] = *s;
                }
                s++;
                count++;
            }
            if (count == 0) {
                va_end(args);
                return assigned;
            }
            if (!suppress) {
                out[count] = '\0';
                assigned++;
            }
            continue;
        }

        if (conv == 'd' || conv == 'i' || conv == 'u' ||
            conv == 'o' || conv == 'x' || conv == 'X' || conv == 'p') {
            int rem = (width > 0) ? width : 0x7fffffff;
            int neg = 0;
            int base = 10;
            int digits = 0;
            unsigned long long uval = 0ULL;

            if (rem > 0 && (*s == '+' || *s == '-')) {
                neg = (*s == '-');
                s++;
                rem--;
            }

            if (conv == 'o') {
                base = 8;
            } else if (conv == 'x' || conv == 'X' || conv == 'p') {
                base = 16;
                if (rem > 2 && s[0] == '0' && (s[1] == 'x' || s[1] == 'X') &&
                    _mc_scanf_digit((unsigned char)s[2], 16) >= 0) {
                    s += 2;
                    rem -= 2;
                }
            } else if (conv == 'i') {
                if (rem > 2 && s[0] == '0' && (s[1] == 'x' || s[1] == 'X') &&
                    _mc_scanf_digit((unsigned char)s[2], 16) >= 0) {
                    base = 16;
                    s += 2;
                    rem -= 2;
                } else if (rem >= 1 && s[0] == '0') {
                    base = 8;
                }
            }

            while (rem > 0 && *s != '\0') {
                int d = _mc_scanf_digit((unsigned char)*s, base);

                if (d < 0) {
                    break;
                }
                uval = uval * (unsigned long long)base + (unsigned long long)d;
                s++;
                rem--;
                digits++;
            }
            if (digits == 0) {
                va_end(args);
                return assigned;
            }
            if (neg) {
                uval = 0ULL - uval;
            }
            if (!suppress) {
                if (conv == 'p') {
                    *va_arg(args, void **) = (void *)(uintptr_t)uval;
                } else if (conv == 'd' || conv == 'i') {
                    _mc_scanf_store_signed(len_mod, &args, (long long)uval);
                } else {
                    _mc_scanf_store_unsigned(len_mod, &args, uval);
                }
                assigned++;
            }
            continue;
        }

        va_end(args);
        return assigned;
    }

    va_end(args);
    return assigned;
}

static inline int
__mc_sscanf(const char *str, const char *fmt, ...)
{
    va_list ap;
    int ret;

    va_start(ap, fmt);
    ret = __mc_vsscanf(str, fmt, ap);
    va_end(ap);
    return ret;
}

static inline int
__mc_vscanf(ScanfMode mode, _mc_dialog_reader dialog, const char *fmt, va_list ap)
{
    char buf[_MC_SCANF_BUF_CAP];
    int n;

    if (fmt == NULL) {
        return EOF;
    }
    n = _mc_scanf_fetch(mode, buf, sizeof(buf), dialog);
    if (n < 0) {
        return EOF;
    }
    return __mc_vsscanf(buf, fmt, ap);
}

static inline int
__mc_scanf(ScanfMode mode, _mc_dialog_reader dialog, const char *fmt, ...)
{
    va_list ap;
    int ret;

    va_start(ap, fmt);
    ret = __mc_vscanf(mode, dialog, fmt, ap);
    va_end(ap);
    return ret;
}

/* The varargs function cannot be inlined to specialize its input switch.
 * Avoid retaining dialog commands for a known ordinary source. A dynamic
 * selector must still support every kind. Do not evaluate mode twice. */
#define _MC_SCANF_DIALOG_READER(mode) \
    (__builtin_constant_p((mode).kind) && (mode).kind != SCANF_MODE_DIALOG && \
     (mode).kind != SCANF_MODE_DIALOG_ALL ? (_mc_dialog_reader)0 : _mc_scanf_dialog)
#define scanf(mode, ...)      __mc_scanf((mode), _MC_SCANF_DIALOG_READER((mode)), __VA_ARGS__)
#define vscanf(mode, fmt, ap) __mc_vscanf((mode), _MC_SCANF_DIALOG_READER((mode)), (fmt), (ap))
#define sscanf                __mc_sscanf
#define vsscanf               __mc_vsscanf

#ifdef __cplusplus
}
#endif

#endif
