"""Compare the C implementation with the unmodified published Gemma 3 checkpoint."""

import argparse
import json
import os
import subprocess
import traceback
from pathlib import Path

from weights import file, generate_loom

HERE = Path(__file__).resolve().parent
QUESTIONS = [
    "2 * 3",
    "what is 2 * 3?",
    "calculate 2 * 3",
    "what is 6 * 7?",
    "6 * 7",
    "calculate 6 * 7",
    "what is 7 * 6",
    "what is 7 * 6?",
    "what's 15% of 840?",
    "15% of 840",
    "what is 15% of 840?",
    "what is 12 * 5?",
    "what is 3 * 4?",
    "what is 3 x 4?",
    "3*4",
    "what is 10% of 100?",
    "what is 20% of 200?",
    "what is 2 + 3?",
    "hello",
    "no",
    "what is python",
    "what is the capital of france?",
    "hi",
    "what date is 14 days from today?",
    "what is 5 * 5?",
    "what is 3 * 7?",
    "calculate 8 * 8",
    "how much is 10 times 10?",
    "8 x 8",
    "what is 5 plus 6?",
]

PROGRAM = r"""
#define _CRT_SECURE_NO_WARNINGS
#include <stdio.h>
#include "loom.c"
static void show(int t) {
    for(int i=0; i<48; i++) {
        printf(" %d",t);
        if (t==0 || i==47) break;
        t=loom_next();
    }
    puts("");
}
int main(void) {
    int n;
    while(scanf("%d",&n)==1) {
        if(loom_start()!=0) return 1;
        int id;
        for(int j=0;j<n;j++) {
            if(scanf("%d",&id)!=1) return 2;
            if(j<n-1 && loom_push(id)!=j+1) return 3;
        }
        show(loom_first(id));
        int value=loom_calc();
        printf("%d\n",value);
        if(value>=0) {
            int t=-1;
            for(int i=0;i<12 && t==-1;i++) t=loom_reply();
            if(t<0) return 4;
            show(t);
        } else puts("");
        if(loom_release()!=0) return 5;
    }
    return 0;
}
"""


def prompt(message):
    return "<tools:on>\n<user>\n" + message.strip() + "\n<|eot|>\n<loom>\n"


def reference(args, tok):
    import torch

    torch.set_num_threads(1)
    from transformers import AutoModelForCausalLM

    file(args.models, "loom/config.json")
    path = file(args.models, "loom/model.safetensors")
    model = AutoModelForCausalLM.from_pretrained(
        path.parent,
        local_files_only=True,
        trust_remote_code=False,
        dtype=torch.float32,
        attn_implementation="eager",
    ).eval()
    assert sum(w.numel() for w in model.parameters()) == 313920

    def generate(ids):
        tensor = torch.tensor([ids])
        with torch.inference_mode():
            y = model.generate(
                tensor,
                attention_mask=torch.ones_like(tensor),
                max_new_tokens=48,
                do_sample=False,
                use_cache=True,
                pad_token_id=1,
            )[0, len(ids) :].tolist()
        return y

    return generate


def run(args, log, report):
    from tokenizers import Tokenizer

    tok = Tokenizer.from_file(str(file(args.models, "loom/tokenizer.json")))
    out = args.out.resolve()
    generate_loom(args.models, out / "loom_data.h", None)
    (out / "loom_test.c").write_text(PROGRAM, encoding="utf8")
    exe = out / ("loom_test.exe" if os.name == "nt" else "loom_test")
    cmd = [
        args.cc,
        "-std=c11",
        "-O2",
        "-DHOST",
        "-I",
        str(HERE),
        "-I",
        str(out),
        "loom_test.c",
        "-o",
        str(exe),
    ]
    subprocess.run(cmd, check=True, cwd=out, stdout=log, stderr=log, timeout=180)
    inputs = [tok.encode(prompt(q), add_special_tokens=False).ids for q in QUESTIONS]
    data = "".join(" ".join(map(str, [len(x), *x])) + "\n" for x in inputs)
    r = subprocess.run(
        [str(exe)], text=True, input=data, stdout=subprocess.PIPE, stderr=log, check=True, timeout=300
    )
    lines = r.stdout.splitlines()
    assert len(lines) == len(QUESTIONS) * 3
    generate = reference(args, tok)
    rows = report["cases"] = []
    for i, (question, ids) in enumerate(zip(QUESTIONS, inputs)):
        tokens = list(map(int, lines[3 * i].split()))
        value = int(lines[3 * i + 1])
        reply = list(map(int, lines[3 * i + 2].split()))
        expected = generate(ids)
        first = tok.decode(tokens, skip_special_tokens=False)
        expected_reply = []
        if value >= 0:
            # Evaluate both decoders on the same actual calculator result.
            suffix = tok.encode(f"\n<output>\n{value}\n<|eot|>\n<loom>\n", add_special_tokens=False).ids
            expected_reply = generate(ids + tokens + suffix)
        row = {
            "question": question,
            "ids": ids,
            "tokens": tokens,
            "first": first,
            "expected": expected,
            "same": (tokens == expected),
            "value": value,
            "reply": reply,
            "expected_reply": expected_reply,
            "answer": tok.decode(reply, skip_special_tokens=False),
            "same_reply": (reply == expected_reply),
        }
        rows.append(row)
        print(
            question,
            row["same"],
            first,
            row["value"],
            row["answer"],
            row["same_reply"],
            file=log,
            flush=True,
        )
    report["exact"] = sum(row["same"] for row in rows)
    report["calls"] = sum(row["value"] >= 0 for row in rows)
    report["exact_replies"] = sum(row["same_reply"] and row["value"] >= 0 for row in rows)
    report["ok"] = all(row["same"] and row["same_reply"] for row in rows)


if __name__ == "__main__":
    p = argparse.ArgumentParser()
    p.add_argument("--models", required=True, type=Path)
    p.add_argument("--out", required=True, type=Path)
    p.add_argument("--cc", default="clang")
    opts = p.parse_args()
    opts.out.mkdir(parents=True, exist_ok=True)
    report = {"ok": False}
    with (opts.out / "loom_check.log").open("w", encoding="utf8") as log:
        try:
            run(opts, log, report)
        except Exception as e:  # noqa: BLE001 - preserve the failure in the test report
            report["error"] = str(e)
            traceback.print_exc(file=log)
    (opts.out / "loom_check.json").write_text(
        json.dumps(report, ensure_ascii=False, indent=2) + "\n", encoding="utf8"
    )
    print({k: v for k, v in report.items() if k != "cases"})
    print(
        "Different:",
        [r["question"] for r in report.get("cases", []) if not r["same"] or not r["same_reply"]],
    )
    if not report["ok"]:
        raise SystemExit(1)
