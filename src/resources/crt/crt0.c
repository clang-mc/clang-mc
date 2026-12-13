//
// Created by xia__mc on 2026/3/6.
//

#include "stdlib.h"

int main(int, char**);

void _start(void) {
    int ret = main(0, NULL);

    __asm volatile (
        "inline return %0"
        :
        : "r"(ret)
    );
    /* The inline macro returns from its helper. End this function too so
       control cannot fall through into that helper without macro arguments. */
    return;
}
