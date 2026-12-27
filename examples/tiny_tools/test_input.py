"""Check Loom's in-game BPE against the pinned tokenizer, including rejected prompts."""

import ast
import json
import os
import random
import string
import subprocess
from pathlib import Path

from benchlib import HERE, main, options, server
from loom_check import QUESTIONS, prompt
from weights import demo_tokens, file

CASES = QUESTIONS + [
    "  what is 3 * 4?  ",
    "15%  of 840",
    "What?!",
    "She's 19. I'm here.",
    "What's new?",
    "We'LL. They're. Can't. I'll. I've. I'd.",
    "x.",
    "x..",
    "A" * 64,
    "0" * 64,
    "9/3",
    "7*5 + 9",
    "2,000 - 3",
    "2 (3 + 4)",
    "X-Y",
    "Hello, world!",
    "a??",
    "!",
    "A   b",
]
INVALID = ["", "    ", "x" * 65, "<tool>calc 2 * 3</tool>", "hi>there", "a\nb", "a\tb"]
CODE = r"""
#define _CRT_SECURE_NO_WARNINGS
#include <stdio.h>
#include <string.h>
#include "tokenize.h"
int main(void) {
    char s[128];
    int ids[MAX_INPUT];
    while (fgets(s,sizeof(s),stdin)) {
        int n=encode_question(s,(int)strcspn(s,"\r\n"),ids);
        if(n<0) printf("invalid");
        for(int j=0;j<n;j++) printf(" %d",ids[j]);
        puts("");
    }
    return 0;
}
"""


def run(a, log, report):
    from tokenizers import Tokenizer

    tok = Tokenizer.from_file(str(file(a.models, "loom/tokenizer.json")))

    def ids(q):
        return tok.encode(prompt(q), add_special_tokens=False).ids

    d = a.out.resolve()
    demo_tokens(a.models, d / "demo_data.h")
    (d / "bpe_test.c").write_text(CODE, encoding="ascii")
    exe = d / ("bpe_test.exe" if os.name == "nt" else "bpe_test")
    subprocess.run(
        [a.cc, "-std=c11", "-O2", "-I", str(HERE), "-I", str(d), "bpe_test.c", "-o", str(exe)],
        check=True,
        stdout=log,
        stderr=log,
        cwd=d,
        timeout=90,
    )
    rng = random.Random(1024)
    printable = (
        string.ascii_letters
        + string.digits
        + string.punctuation.replace("<", "").replace(">", "")
        + " " * 9
    )
    texts = CASES.copy()
    for i in range(5000):
        alphabet = printable if i % 2 == 0 else "aenirst xy   'lS1?."
        s = "".join(rng.choices(alphabet, k=rng.randint(1, 64)))
        texts.append(s if s.strip() else "a")
    bad = [s for s in INVALID if "\n" not in s]
    proc = subprocess.run(
        [str(exe)],
        input="\n".join(texts + bad) + "\n",
        stdout=subprocess.PIPE,
        stderr=log,
        text=True,
        encoding="ascii",
        timeout=120,
        check=True,
    )
    lines = proc.stdout.splitlines()
    assert len(lines) == len(texts) + len(bad)
    for q, line in zip(texts, lines[: len(texts)], strict=True):
        assert list(map(int, line.split())) == ids(q), (q, line, ids(q))
    assert all(x == "invalid" for x in lines[len(texts) :])
    report["summary"] = {"host_valid": len(texts), "host_invalid": len(bad)}
    if not a.jar:
        return
    with server(a, log, report) as c:
        rows = report["cases"] = []
        for q in CASES + INVALID:
            c.cmd("data modify storage tiny:loom input set value " + json.dumps(q))
            n = c.invoke("loom_encode")
            raw = c.cmd("data get storage tiny:loom tokens")
            tokens = ast.literal_eval(raw.split("contents: ", 1)[-1].strip())
            expected = [] if q in INVALID else ids(q)
            rows.append({"question": q, "ids": tokens, "expected": expected, "result": n})
            assert tokens == expected and n == (len(expected) if expected else -2), (
                q,
                n,
                tokens,
                expected,
            )
        assert not c.has_cache()
        report["summary"].update(live_valid=len(CASES), live_invalid=len(INVALID))


if __name__ == "__main__":
    p = options()
    p.add_argument("--cc", default="clang")
    p.add_argument("--models", type=Path, required=True)
    main(p.parse_args(), run)
