#pragma once
/* Accept a complete Loom calc call only. IDs are from the pinned tokenizer.
   No externally supplied text is interpolated into Minecraft commands. */
static int take(int *at, int token) {
    if (*at >= used || output[*at] != token)
        return 0;
    ++*at;
    return 1;
}

static int number(int *at) {
    int value = 0, before = *at;
    while (*at < used && output[*at] >= 33 && output[*at] <= 42) {
        if (*at - before >= 4)
            return -1;
        value = 10 * value + output[*at] - 33;
        ++*at;
    }
    return *at == before ? -1 : value;
}

static int calc(void) {
    if (used > 48)
        return -1;
    int i = 0;
    if (!take(&i, TOOL) || !take(&i, 84) || !take(&i, 294) || !take(&i, 84) || !take(&i, 238))
        return -1;
    int a = number(&i);
    if (a < 0 || !take(&i, 238) || i >= used)
        return -1;
    int op = output[i++];
    if (!take(&i, 238))
        return -1;
    int b = number(&i);
    if (b < 0)
        return -1;
    int value;
    switch (op) {
    case 27:
        value = a * b;
        break;
    case 28:
        value = a + b;
        break;
    case 30:
        value = a - b;
        break;
    case 32:
        if (!b || a % b)
            return -1;
        value = a / b;
        break;
    default:
        return -1;
    }
    if (op == 27 && take(&i, 238)) {
        if (!take(&i, 32) || !take(&i, 238))
            return -1;
        int d = number(&i);
        if (d <= 0 || value % d)
            return -1;
        value /= d;
    }
    if (!take(&i, TOOL_END) || !take(&i, EOT) || i != used || value < 0 || value > 255)
        return -1;
    return value;
}

/* Feed the decimal result back in the author's <output> template.
   The model has predicted EOT but has not consumed it yet. */
EXPORT int loom_calc(void) {
    if (phase != FINISHED || count != 0)
        return -1;
    START();
    int v = calc();
    if (v < 0 || pos > MAX_POS - 12)
        return -1;
    pending = v;
    reply[count++] = EOT;
    reply[count++] = NEWLINE;
    reply[count++] = RESULT;
    reply[count++] = NEWLINE;
    if (v >= 100)
        reply[count++] = 33 + v / 100;
    if (v >= 10)
        reply[count++] = 33 + (v / 10) % 10;
    reply[count++] = 33 + v % 10;
    reply[count++] = NEWLINE;
    reply[count++] = EOT;
    reply[count++] = NEWLINE;
    reply[count++] = LOOM;
    reply[count++] = NEWLINE;
    phase = FEEDBACK;
    rd = used = 0;
    LAP(us);
    return v;
}

EXPORT int loom_reply(void) {
    if (phase != FEEDBACK || rd >= count || pos >= MAX_POS)
        return -2;
    START();
    int token = reply[rd++], y = -1;
    if (rd == count)
        y = emit(token);
    else
        step(token);
    LAP(us);
    return y;
}

#ifndef HOST
/* The anchor is the leftmost lamp. Each cell is a lamp, an editable power
   slot and a gold block. Check the entire board before writing any cell. */
#define TEST(x, kind, dst)                                                                             \
    __asm__ volatile("inline scoreboard players set %0 vm_regs 0\n"                                    \
                     "inline execute "                                                                 \
                     "if block ~" #x " ~ ~ minecraft:redstone_lamp "                                   \
                     "if block ~" #x " ~-2 ~ minecraft:gold_block "                                    \
                     "if block ~" #x " ~-1 ~ minecraft:" kind                                          \
                     " run scoreboard players set %0 vm_regs 1"                                        \
                     : "=r"(dst)                                                                       \
                     :                                                                                 \
                     : "memory")
#define CHECK(x)                                                                                       \
    do {                                                                                               \
        int air, redstone;                                                                             \
        TEST(x, "air", air);                                                                           \
        TEST(x, "redstone_block", redstone);                                                           \
        if (!air && !redstone)                                                                         \
            return -2;                                                                                 \
    } while (0)
#define WRITE(x, mask)                                                                                 \
    do {                                                                                               \
        if (expected & (mask))                                                                         \
            __asm__ volatile("inline execute if block ~" #x " ~-1 ~ minecraft:air run setblock ~" #x   \
                             " ~-1 ~ minecraft:redstone_block keep" ::                                 \
                                 : "memory");                                                          \
        else                                                                                           \
            __asm__ volatile("inline execute if block ~" #x                                            \
                             " ~-1 ~ minecraft:redstone_block run setblock ~" #x                       \
                             " ~-1 ~ minecraft:air" ::                                                 \
                                 : "memory");                                                          \
    } while (0)

EXPORT int loom_display(int expected) {
    if (!count || pending < 0 || pending != expected) {
        pending = -1;
        return -1;
    }
    pending = -1;
    START();
    CHECK(0);
    CHECK(2);
    CHECK(4);
    CHECK(6);
    CHECK(8);
    CHECK(10);
    CHECK(12);
    CHECK(14);
    WRITE(0, 128);
    WRITE(2, 64);
    WRITE(4, 32);
    WRITE(6, 16);
    WRITE(8, 8);
    WRITE(10, 4);
    WRITE(12, 2);
    WRITE(14, 1);
    LAP(action);
    return expected;
}
#endif
