#pragma once
#include <mcscanf.h>
#include "tokenize.h"

/* A single, opt-in interactive session. A scheduled function executes as the
   server, so only the player who started the example is tagged for output. */
static int running, cursor, second, input_len, input_ids[MAX_INPUT];
#define UI(cmd) __asm__ volatile("inline " cmd ::: "memory")
#define CMD(cmd) UI("data modify storage tiny:loom " cmd)
#define WATCH "@a[tag=tiny_loom_viewer]"
#define TEXT(path) "{nbt:\"" path "[]\",storage:\"tiny:loom\",separator:\"\"}"
#define QUEUE() UI("schedule function _ll_shared:loom_tick 1t replace")

static void finish(int done) {
    running = 0;
    if (done) {
        CMD("state set value \"ready\"");
        UI("tellraw " WATCH " [{text:\"Loom  \",color:\"gold\"}," TEXT("answer") "]");
    } else {
        CMD("state set value \"stopped\"");
        pending = -1;
    }
    UI("tag " WATCH " remove tiny_loom_viewer");
    UI("data remove storage tiny:loom vocab");
    discard_cache();
}

EXPORT int loom_stop(void) {
    UI("schedule clear _ll_shared:loom_tick");
    finish(0);
    return 0;
}

/* Read an NBT string through libc. Nothing in the user input is used as a
   command, a function name, a storage path, or a tool argument. */
EXPORT int loom_encode(void) {
    if (running || phase != IDLE)
        return -1;
    pending = -1;
    CMD("state set value \"invalid\"");
    CMD("call set value []");
    CMD("answer set value []");
    CMD("value set value -1");
    CMD("tokens set value []");
    CMD("question set value \"\"");
    CMD("question set from storage tiny:loom input");
    _mc_scanf_ensure_init();
    UI("data modify storage std:vm input.text set from storage tiny:loom question");
    char text[MAX_TEXT + 3];
    int n = _mc_scanf_read_text(text, MAX_TEXT + 2);
    UI("data modify storage std:vm input.text set value \"\"");
    input_len = encode_question(text, n, input_ids);
    if (input_len <= 0)
        return -2;
    for (int i = 0; i < input_len; ++i)
        __asm__ volatile("inline $data modify storage tiny:loom tokens append value %0"
                         :
                         : "r"(input_ids[i])
                         : "memory");
    CMD("state set value \"encoded\"");
    return input_len;
}

EXPORT int loom_ask(void) {
    int n = loom_encode();
    if (n < 0) {
        UI("tellraw @s {text:\"Loom is busy or the input is invalid. Use 1-64 printable ASCII "
           "characters without angle brackets.\",color:\"red\"}");
        return n;
    }
    if (loom_start() < 0) {
        CMD("state set value \"stopped\"");
        return -3;
    }
    running = 1;
    cursor = second = 0;
    UI("tag " WATCH " remove tiny_loom_viewer");
    UI("tag @s[type=minecraft:player] add tiny_loom_viewer");
    CMD("state set value \"reading\"");
    LOAD_VOCAB();
    UI("tellraw " WATCH " [{text:\"Loom  \",color:\"gold\"},{nbt:\"question\",storage:\"tiny:loom\"}]");
    QUEUE();
    return 1;
}

EXPORT int loom_multiply(void) {
    if (running || phase != IDLE)
        return -1;
    CMD("input set value \"calculate 6 * 7\"");
    return loom_ask();
}
EXPORT int loom_percent(void) {
    if (running || phase != IDLE)
        return -1;
    CMD("input set value \"15%% of 840\"");
    return loom_ask();
}
EXPORT int loom_add(void) {
    if (running || phase != IDLE)
        return -1;
    CMD("input set value \"what is 2 + 3?\"");
    return loom_ask();
}

/* After reviewing the result, a player can confirm it without retyping it. */
EXPORT int loom_confirm(void) {
    if (running || phase != IDLE || pending < 0)
        return -1;
    return loom_display(pending);
}

EXPORT int loom_tick(void) {
    if (!running)
        return -1;
    int id;
    if (phase == INPUT) {
        int token = input_ids[cursor++];
        if (cursor < input_len) {
            if (loom_push(token) < 0) {
                finish(0);
                return -2;
            }
            QUEUE();
            return 0;
        }
        CMD("state set value \"decoding\"");
        id = loom_first(token);
    } else if (phase == FEEDBACK) {
        id = loom_reply();
    } else {
        id = loom_next();
    }
    if (id < -1 || used >= 48) {
        finish(0);
        return -2;
    }
    if (id > 0 && !second) {
        __asm__ volatile(
            "inline $data modify storage tiny:loom call append from storage tiny:loom vocab[%0]"
            :
            : "r"(id)
            : "memory");
        UI("title " WATCH " actionbar " TEXT("call"));
    } else if (id > 0) {
        __asm__ volatile(
            "inline $data modify storage tiny:loom answer append from storage tiny:loom vocab[%0]"
            :
            : "r"(id)
            : "memory");
        UI("title " WATCH " actionbar " TEXT("answer"));
    } else if (id == 0) {
        if (second) {
            finish(1);
            return 1;
        }
        int result = loom_calc();
        if (result < 0) {
            UI("data modify storage tiny:loom answer set from storage tiny:loom call");
            finish(1);
            return 1;
        }
        second = 1;
        CMD("state set value \"answering\"");
        __asm__ volatile("inline $data modify storage tiny:loom value set value %0"
                         :
                         : "r"(result)
                         : "memory");
        UI("tellraw " WATCH " [" TEXT("call") ",{text:\" = \"},{nbt:\"value\",storage:\"tiny:loom\"}]");
    }
    QUEUE();
    return 0;
}

/* Verify all 24 empty slots first. 'keep' also prevents replacing any existing
   block. No board is created on load or when running a prompt. */
#define EMPTY(x)                                                                                       \
    do {                                                                                               \
        int ok;                                                                                        \
        __asm__ volatile("inline scoreboard players set %0 vm_regs 0\n"                                \
                         "inline execute "                                                             \
                         "if block ~" #x " ~ ~ minecraft:air if block ~" #x " ~-1 ~ minecraft:air "    \
                         "if block ~" #x                                                               \
                         " ~-2 ~ minecraft:air run scoreboard players set %0 vm_regs 1"                \
                         : "=r"(ok)                                                                    \
                         :                                                                             \
                         : "memory");                                                                  \
        if (!ok)                                                                                       \
            return -1;                                                                                 \
    } while (0)
#define CELL(x)                                                                                        \
    do {                                                                                               \
        UI("setblock ~" #x " ~-2 ~ minecraft:gold_block keep");                                        \
        UI("setblock ~" #x " ~ ~ minecraft:redstone_lamp keep");                                       \
    } while (0)

EXPORT int loom_make_board(void) {
    EMPTY(0);
    EMPTY(2);
    EMPTY(4);
    EMPTY(6);
    EMPTY(8);
    EMPTY(10);
    EMPTY(12);
    EMPTY(14);
    CELL(0);
    CELL(2);
    CELL(4);
    CELL(6);
    CELL(8);
    CELL(10);
    CELL(12);
    CELL(14);
    return 8;
}
