#include <stdio.h>

int main(void) {
    int value = -1;
    char bytes[7];

    /* The first format can live at VM address zero. The first read must also
       leave a caller-provided input buffer intact until it is consumed. */
    __asm__ volatile ("inline data modify storage std:vm input.text set value \"123\"");
    if (scanf(SCANF_BUFFER, "%d", &value) != 1 || value != 123)
        return 101;

    /* A serialized 1.21.4 text component, as read from a sign. */
    __asm__ volatile (
        "inline data modify storage std:vm input.raw set value '\"A\\\\tB\\\\nC\\\\rD\"'\n"
        "inline function std:_internal/input_extract_text"
    );
    if (scanf(SCANF_BUFFER, "%7c", bytes) != 1)
        return 102;
    if (bytes[0] != 'A' || bytes[1] != '\t' || bytes[2] != 'B' || bytes[3] != '\n' ||
        bytes[4] != 'C' || bytes[5] != '\r' || bytes[6] != 'D')
        return 103;
    return value;
}
