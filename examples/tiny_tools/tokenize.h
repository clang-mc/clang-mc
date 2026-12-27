#pragma once
#include "demo_data.h"

/* Printable ASCII subset of Loom's byte-level BPE, with a single line of
   user text. Reserved tags are never interpreted as part of the question. */
enum { MAX_TEXT = 64, MAX_INPUT = MAX_TEXT + 9 };

static int letter(int c) {
    int a = c | 32;
    return a >= 'a' && a <= 'z';
}
static int digit(int c) {
    return c >= '0' && c <= '9';
}
static int punctuation(int c) {
    return c > 32 && !letter(c) && !digit(c);
}

/* Tokenizer pre-split: contractions, optional prefix + word, individual
   digits, punctuation with trailing newline, spaces. There is no merge of
   two spaces in this vocabulary. s ends with a newline and two zeroes. */
static int piece_end(const char *s, int i) {
    int c = s[i], n = s[i + 1];
    if (c == '\'') {
        int a = n | 32, b = s[i + 2] | 32;
        if (a == 's' || a == 't' || a == 'm' || a == 'd')
            return i + 2;
        if ((a == 'r' && b == 'e') || (a == 'v' && b == 'e') || (a == 'l' && b == 'l'))
            return i + 3;
    }
    if (digit(c) || c == '\n')
        return i + 1;
    if (letter(c) || letter(n)) {
        ++i;
        while (letter(s[i]))
            ++i;
        return i;
    }
    if (c == ' ')
        ++i;
    while (punctuation(s[i]))
        ++i;
    if (s[i] == '\n')
        ++i;
    return i;
}

/* Packed, sorted tuples (left:10, right:10, result:10). The published
   tokenizer assigns result IDs in merge rank order. */
static int pair_id(int a, int b) {
    int low = 0, high = (int)(sizeof(merges) / sizeof(merges[0])), pair = a * 1024 + b;
    while (low < high) {
        int mid = (low + high) >> 1;
        int row = merges[mid];
        if ((row >> 10) == pair)
            return row & 1023;
        if ((row >> 10) < pair)
            low = mid + 1;
        else
            high = mid;
    }
    return 1024;
}

static int merge_piece(int *v, int n) {
    while (n > 1) {
        int best = 1024, at = 0;
        for (int i = 1; i < n; ++i) {
            int id = pair_id(v[i - 1], v[i]);
            if (id < best) {
                at = i;
                best = id;
            }
        }
        if (best == 1024)
            break;
        v[at - 1] = best;
        --n;
        for (int j = at; j < n; ++j)
            v[j] = v[j + 1];
    }
    return n;
}

/* The caller provides MAX_TEXT+3 writable bytes and MAX_INPUT token slots. */
static int encode_question(char *s, int n, int *ids) {
    if (n <= 0 || n > MAX_TEXT)
        return -1;
    int start = 0;
    while (n && s[n - 1] == ' ')
        --n;
    while (start < n && s[start] == ' ')
        ++start;
    if (start == n)
        return -1;
    for (int i = start; i < n; ++i)
        if (s[i] < 32 || s[i] > 126 || s[i] == '<' || s[i] == '>')
            return -1;
    s[n++] = '\n';
    s[n] = s[n + 1] = 0;
    ids[0] = 3;
    ids[1] = 216;
    ids[2] = 4;
    ids[3] = 216;
    int len = 4;
    while (start < n) {
        int end = piece_end(s, start);
        for (int i = start; i < end; ++i) {
            int c = s[i];
            ids[len + i - start] = c == ' ' ? 238 : c == '\n' ? 216 : c - 15;
        }
        len += merge_piece(ids + len, end - start);
        start = end;
    }
    ids[len++] = 0;
    ids[len++] = 216;
    ids[len++] = 5;
    ids[len++] = 216;
    return len;
}
