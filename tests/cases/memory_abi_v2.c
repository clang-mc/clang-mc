/* Byte-level checks must survive optimization across a call boundary. */
#include <stdint.h>
#include <mcasm_memory.h>
#include <stdarg.h>
#include <string.h>
#include <stdlib.h>

#define NOINLINE __attribute__((noinline))
#define CHECK(test, code) do { if (!(test)) return (code); } while (0)

static uint32_t word = 0x44434241u;
static _Alignas(4) unsigned char bytes[4] = {65, 66, 67, 68};
static const char *volatile literal = "ABCD";
static NOINLINE int bridge(volatile unsigned char *p, int i) {
    uintptr_t slot = mcasm_slot_of(p + i);
    return slot >= 0x4000u && slot < 0x20000u && mcasm_lane_of(p + i) == (unsigned)i
        && mcasm_slot_base(slot) == p && mcasm_slot_base(slot)[i] == p[i];
}
static NOINLINE unsigned at(const unsigned char *p, int i) { return p[i]; }
static NOINLINE void clear(void) { __builtin_memset(bytes, 0, sizeof(bytes)); }
static NOINLINE void change(unsigned char *p, int i, unsigned char x) { p[i] = x; }
static NOINLINE int increment(int i) { return i + 1; }
typedef int (*callback)(int);
static callback volatile fn = increment;
/* These names must not rewrite instructions or resolve to VM registers. */
static int add(int) __attribute__((alias("increment")));
static volatile int R0 = 17, rsp = 19, x15 = 23;
static volatile int *volatile reg_ptr = &R0;
static NOINLINE int indirect_tail(int n) { return fn(n); }
static NOINLINE callback get_increment(void) { return add; }
static NOINLINE int decrement(int i) { return i - 1; }
static callback volatile callbacks[] = { increment, 0, decrement };

struct __attribute__((packed)) WideBytes {
    unsigned char left;
    uint64_t value;
    _Bool flag;
    unsigned char right;
};
static _Alignas(4) volatile struct WideBytes wide_bytes = {0x83, 0, 0, 0xa4};
static NOINLINE int packed_wide(uint64_t v) {
    wide_bytes.value = v;
    wide_bytes.flag = v;
    return wide_bytes.value == v && wide_bytes.flag == (v != 0)
        && wide_bytes.left == 0x83 && wide_bytes.right == 0xa4;
}
struct __attribute__((packed)) Links {
    unsigned char before;
    unsigned char *p;
    callback f;
    unsigned char after;
};
static volatile struct Links links = {0x81, bytes + 2, add, 0xc3};

struct __attribute__((packed)) Unaligned {
    uint16_t half;
    uint32_t data;
};
static NOINLINE uint32_t transfer(volatile struct Unaligned *p, uint16_t h, uint32_t x) {
    p->data = x;
    p->half = h;
    return p->data + p->half;
}
/* Each packed element is seven bytes, so four elements visit all lanes. */
struct __attribute__((packed)) Item {
    struct Unaligned value;
    unsigned char guard;
};
static NOINLINE int test_lane(int lane) {
    _Alignas(4) struct Item items[6];
    memset(items, 0x5a, sizeof(items));
    struct Item *item = &items[lane + 1];
    const unsigned char *p = (const unsigned char *)&item->value;
    return transfer(&item->value, 0xff80, 0x89abcdefu) == 0x89abcdefu + 0xff80
        && item[-1].guard == 0x5a && item->guard == 0x5a
        && p[0] == 0x80 && p[1] == 0xff && p[2] == 0xef && p[5] == 0x89;
}
static volatile uint64_t big = 0x87654321fedcba98ULL;
static NOINLINE int wide(void) {
    volatile unsigned char *p = (volatile unsigned char *)&big;
    if (p[7] != 0x87 || p[0] != 0x98) return 0;
    p[4] = 0x80;
    volatile signed char c = -128;
    volatile int16_t h = -32767;
    return big == 0x87654380fedcba98ULL && c + h == -32895;
}
static NOINLINE int stack(int n, int a, int b, int c, int d, int e, int f, int g, int last) {
    _Alignas(8) volatile unsigned char fixed[7] = {0};
    volatile int guard = last;
    volatile unsigned char vla[n];
    fixed[3] = (unsigned char)guard;
    vla[n - 1] = (unsigned char)(a + b + c + d + e + f + g);
    vla[0] = fixed[3];
    return ((uintptr_t)fixed & 7) == 0 && fixed[6] == 0 && fixed[3] == last
        && vla[0] == guard && vla[n - 1] == 28 && guard == 47;
}

static NOINLINE int args(int first, ...) {
    va_list ap;
    va_start(ap, first);
    int sum = first;
    for (int i = 0; i < 10; i++) sum += va_arg(ap, int);
    va_end(ap);
    return sum;
}
struct Payload { int count; char text[7]; };
static NOINLINE int mutate(struct Payload value, const struct Payload *source) {
    ++value.count;
    value.text[2] = 'X';
    return value.count - source->count + value.text[2] - source->text[2];
}
struct Result { int a, b, c, d, e; };
static NOINLINE struct Result rotate(struct Result r) {
    return (struct Result){r.e, r.a, r.b, r.c, r.d};
}
static NOINLINE int many(int first, ...) {
    va_list ap, copy;
    va_start(ap, first);
    for (int i = 1; i <= 6; i++) {
        if (va_arg(ap, int) != i) { va_end(ap); return 0; }
    }
    va_copy(copy, ap);
    /* Low word in r7 and high word on the stack. */
    uint64_t x = va_arg(ap, uint64_t);
    uint64_t y = va_arg(copy, uint64_t);
    int last = va_arg(ap, int);
    va_end(copy);
    va_end(ap);
    return x == 0x8877665511223344ULL && x == y && last == first;
}
static NOINLINE int filled(const unsigned char *p, int n, unsigned v) {
    for (int i = 0; i < n; i++) if (p[i] != v) return 0;
    return 1;
}
static NOINLINE int local(void) {
    unsigned char seven[7] = {0};
    return filled(seven, 7, 0);
}
static NOINLINE int allocator(void) {
    unsigned char *a = malloc(13), *guard = malloc(8);
    CHECK(a && guard && ((uintptr_t)a & 7) == 0 && ((uintptr_t)guard & 7) == 0, 21);
    memset(a, 0x8a, 13);
    memset(guard, 0x32, 8);
    a = realloc(a, 52);
    CHECK(a && filled(a, 13, 0x8a) && filled(guard, 8, 0x32), 22);
    a = realloc(a, 7);
    CHECK(a && filled(a, 7, 0x8a), 23);
    free(guard);
    free(a);
    unsigned char *z = calloc(17, 3);
    CHECK(z && filled(z, 51, 0), 24);
    free(z);
    volatile size_t huge = (size_t)-1;
    /* Make each result observable. LLVM can elide an allocation used
       only in a null comparison, even when its size is volatile. */
    void *volatile oversized = malloc(huge);
    CHECK(oversized == NULL, 25);
    oversized = calloc(huge, 2);
    CHECK(oversized == NULL, 29);
    a = malloc(9);
    CHECK(a, 26);
    a[8] = 0xf1;
    oversized = realloc(a, huge);
    CHECK(oversized == NULL && a[8] == 0xf1, 27);
    free(a);
    return 0;
}

NOINLINE int last_arg(int first, int b, int c, int d, int e, int f, int g, int h, int last) {
    return first + last;
}

static NOINLINE int calls_across_vla(int n) {
    int x = last_arg(3, 2, 3, 4, 5, 6, 7, 8, n);
    volatile int buffer[n];
    buffer[0] = 33;
    return last_arg(x, 2, 3, 4, 5, 6, 7, 8, buffer[0]);
}

static volatile int length = 13;
int main(void) {
    CHECK(*reg_ptr == 17 && rsp == 19 && x15 == 23, 37);
    CHECK(indirect_tail(41) == 42, 38);
    CHECK(calls_across_vla(length) == 49, 39);
    CHECK(literal && literal[1] == 'B', 30);
    for (int i = 0; i < 4; ++i) CHECK(bridge(bytes, i), 31);
    CHECK(callbacks[0] && !callbacks[1] && callbacks[2]
        && callbacks[2](callbacks[0](20)) == 20, 32);
    CHECK(packed_wide(big) && packed_wide(0), 33);
    CHECK(at((unsigned char *)&word, 1) == 66, 1);
    change((unsigned char *)&word, 2, 0xfe);
    CHECK(word == 0x44fe4241u, 2);
    CHECK(fn && fn(8) == 9, 3);
    CHECK(links.p == bytes + 2 && *links.p == 67, 4);
    CHECK(links.f == fn && get_increment() == fn && get_increment()(8) == 9, 36);
    CHECK(links.before == 0x81 && links.after == 0xc3 && links.f(3) == 4, 5);
    clear();
    CHECK(at(bytes, 1) == 0 && filled(bytes, 4, 0), 6);
    CHECK(local(), 7);
    CHECK(test_lane(0) && test_lane(1) && test_lane(2) && test_lane(3), 8);
    CHECK(wide() && stack(length, 1, 2, 3, 4, 5, 6, 7, 47), 9);
    char buf[13] = "abcdefg";
    memmove(buf + 2, buf, 8);
    CHECK(strcmp(buf, "ababcdefg") == 0, 16);
    memmove(buf, buf + 2, 8);
    CHECK(strcmp(buf, "abcdefg") == 0, 17);
    _Alignas(4) char high[12];
    memset(high, 0xff, sizeof high);
    for (int i = 7; i >= 0; --i) {
        high[i] = 0;
        CHECK(strlen(high) == (size_t)i, 28);
    }
    CHECK(args(1,2,3,4,5,6,7,8,9,10,11) == 66, 18);
    struct Payload source = {length, "abcdef"};
    CHECK(mutate(source, &source) == 1 + 'X' - 'c', 34);
    CHECK(source.count == 13 && source.text[2] == 'c', 35);
    struct Result r = rotate((struct Result){length, 2, 3, 4, 5});
    CHECK(r.a == 5 && r.b == 13 && r.e == 4, 19);
    CHECK(many(77, 1, 2, 3, 4, 5, 6, 0x8877665511223344ULL, 77), 20);
    return allocator();
}
