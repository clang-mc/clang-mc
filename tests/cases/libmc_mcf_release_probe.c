#include <minecraft.h>

int main(void) {
    /* A valid first slot may have id zero. Its owning pointer cannot. */
    McfStrRef first = McfStrRef_New();
    McfStrRef s;
    if (!first || McfStrRef_SlotId(first) < 0)
        return 101;

    __asm volatile ("inline data modify storage std:vm trace set value \"a\"");
    s = McfStrRef_FromLiteral("clang-mc libmc say test");
    __asm volatile ("inline data modify storage std:vm trace set value \"b\"");
    if (s == 0)
        return 100;

    int id = McfStrRef_SlotId(s);
    if (id < 0 || id == McfStrRef_SlotId(first))
        return 102;
    McfStrRef_Release(first);
    if (McfStrRef_SlotId(s) != id)
        return 103;
    McfStrRef_Release(s);
    __asm volatile ("inline data modify storage std:vm trace set value \"c\"");
    return 0;
}
