#include <minecraft.h>

int main(void) {
    String cmd1;
    String cmd2;
    String cmd3;
    int r1;
    int r2;
    int r3;

    cmd1 = String_FromLiteral("say clang-mc exec passthrough test");
    cmd2 = String_FromLiteral("scoreboard players set exec_passthrough_probe vm_regs 42");
    cmd3 = String_FromLiteral("execute if score exec_passthrough_probe vm_regs matches 99");
    if (cmd1 == 0 || cmd2 == 0 || cmd3 == 0)
        return 100;

    r1 = exec(cmd1);
    r2 = exec(cmd2);
    r3 = exec(cmd3);

    String_Release(cmd1);
    String_Release(cmd2);
    String_Release(cmd3);

    /* The second command sets 42 but its success flag must still be 1.
     * A false predicate must not inherit the preceding success. */
    if (r1 != 1)
        return 101;
    if (r2 != 1)
        return 102;
    if (r3 != 0)
        return 103;
    return 0;
}
