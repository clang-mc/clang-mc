#pragma once
#include <mcscanf.h>
#include "words.h"

static int alnum(int c) {
    return (c >= '0' && c <= '9') || (c >= 'a' && c <= 'z');
}

/* The checkpoint uses the first number as a separate feature. Preserve
   alphanumeric device names such as 28byj48 as words. */
static int lookup(const char *s, int n, int *number) {
    int value = 0, all_digits = 1;
    for (int i = 0; i < n; ++i) {
        if (s[i] < '0' || s[i] > '9') {
            all_digits = 0;
            break;
        }
        value = value * 10 + s[i] - '0';
        if (value > 180)
            value = 180;
    }
    if (all_digits) {
        if (*number < 0)
            *number = value;
        return 2;
    }
    if (n > 11)
        return -1;
    for (int id = 3; id < 118; ++id) {
        int i = 0;
        while (i < n && words[id][i] == s[i])
            ++i;
        if (i == n && words[id][n] == 0)
            return id;
    }
    return -1;
}

static int classify(char *s, int len) {
    if (len < 1 || len > 64)
        return -1;
    for (int i = 0; i < len; ++i) {
        if (s[i] < 32 || s[i] > 126)
            return -1;
        if (s[i] >= 'A' && s[i] <= 'Z')
            s[i] += 'a' - 'A';
    }
    int ids[MAX_WORDS], n = 0, number = -1;
    for (int i = 0; i < len;) {
        if (!alnum(s[i])) {
            ++i;
            continue;
        }
        if (n >= MAX_WORDS)
            return -1;
        int begin = i;
        while (i < len && alnum(s[i]))
            ++i;
        int id = lookup(s + begin, i - begin, &number);
        if (id < 0)
            return -1;
        ids[n++] = id;
    }
    if (!n)
        return -1;
    pending = infer(ids, n, number);
    return pending;
}

EXPORT int lamp_ask(void) {
    pending = value_q10 = 0;
    _mc_scanf_ensure_init();
    __asm__ volatile("inline data modify storage std:vm input.text set value \"\"\n"
                     "inline data modify storage std:vm input.text set from storage tiny:lamp input" ::
                         : "memory");
    char text[66];
    int len = _mc_scanf_read_text(text, sizeof(text));
    __asm__ volatile("inline data modify storage std:vm input.text set value \"\"" ::: "memory");
    int code = classify(text, len);
    __asm__ volatile("inline $data modify storage tiny:lamp plan set value %0" ::"r"(code) : "memory");
    if (code == 11)
        __asm__ volatile("inline tellraw @s {text:\"Plan: light the lamp. Confirm at the marked "
                         "lamp.\",color:\"gold\"}" ::
                             : "memory");
    else if (code == 21)
        __asm__ volatile("inline tellraw @s {text:\"Plan: turn the lamp off. Confirm at the marked "
                         "lamp.\",color:\"aqua\"}" ::
                             : "memory");
    else
        __asm__ volatile("inline tellraw @s {text:\"No supported lamp action.\",color:\"gray\"}" ::
                             : "memory");
    return code;
}

EXPORT int lamp_confirm(void) {
    return lamp_apply(pending);
}
