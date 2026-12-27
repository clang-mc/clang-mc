"""Check the integer C port against independent FP32 decoding before deployment."""

import argparse
import json
import os
import subprocess
import traceback
from pathlib import Path

from fc_reference import load, predict
from weights import generate_fc

HERE = Path(__file__).resolve().parent
PROMPTS = [
    "hello",
    "tokyo weather today",
    "bitcoin price",
    "what is python",
    "search paris weather today",
    "news",
    "gold",
    "please turn off the lamp",
    "what is the weather in tokyo today",
    "weather in london",
    "latest minecraft news",
    "hi",
    "no",
    "can you hear me",
    "count to ten",
    "weather in tokyo",
    "is it going to rain",
    "tell me a joke",
    "current usd to eur exchange rate",
    "time in paris",
    "what is the capital of france",
    "minecraft",
    "london weather today",
    "summarize this",
    "latest news about spacex",
    "new iphone price",
    "hi there",
    "openai news",
    "latest ai news",
    "current price of gold",
    "What is the latest news on Nvidia?",
    "can you give me a recipe for pasta?",
]

PROGRAM = r"""
#define _CRT_SECURE_NO_WARNINGS
#include <stdio.h>
#include "fctiny.c"
int main(void) {
    int n;
    while (scanf("%d",&n)==1) {
        if(fc_start()!=1) return 1;
        for (int i=0; i<n; ++i) {
            int id;
            if (scanf("%d",&id)!=1 || fc_prompt(id)<0) return 2;
        }
        int route = fc_route();
        printf("%d",route);
        if (route==1) {
            for (int t=0; t<45; ++t) {
                int x = fc_next();
                if (x == -1) continue;
                printf(" %d",x);
                if(x==3 || x<0) break;
            }
        }
        puts("");
        if (fc_release()!=0) return 3;
    }
    return 0;
}
"""


def run(args, log, report):
    out = args.out.resolve()
    generate_fc(args.models, out / "fc_data.h", None)
    (out / "compare.c").write_text(PROGRAM, encoding="utf8")
    exe = out / ("compare.exe" if os.name == "nt" else "compare")
    cmd = [
        args.cc,
        "-std=c11",
        "-O2",
        "-DHOST",
        "-I",
        str(HERE),
        "-I",
        str(out),
        "compare.c",
        "-o",
        str(exe),
    ]
    subprocess.run(cmd, check=True, cwd=out, stdout=log, stderr=log, timeout=120)
    model = load(args.models)
    inputs = [predict(model, s) for s in PROMPTS]
    data = "".join(
        " ".join(map(str, [len(x["prompt"]) - 2, *x["prompt"][1:-1]])) + "\n" for x in inputs
    )
    r = subprocess.run(
        [str(exe)], text=True, input=data, stdout=subprocess.PIPE, stderr=log, check=True, timeout=180
    )
    lines = r.stdout.splitlines()
    assert len(lines) == len(inputs)
    for row, text in zip(inputs, lines):
        route, *ids = map(int, text.split())
        row["c_route"] = bool(route)
        row["c_tokens"] = ids
        row["same"] = row["route"] == bool(route) and row["generated"] == ids
        print(row["text"], row["call"], ids, row["same"], file=log)
    report.update(exact=sum(x["same"] for x in inputs), cases=inputs)
    report["ok"] = all(x["same"] for x in inputs)


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--models", required=True, type=Path)
    p.add_argument("--out", required=True, type=Path)
    p.add_argument("--cc", default="clang")
    args = p.parse_args()
    args.out.mkdir(parents=True, exist_ok=True)
    report = {"ok": False}
    with (args.out / "host.log").open("w", encoding="utf8") as log:
        try:
            run(args, log, report)
        except Exception as e:  # noqa: BLE001 - preserve the failure in the test report
            report["error"] = str(e)
            traceback.print_exc(file=log)
    (args.out / "host.json").write_text(
        json.dumps(report, ensure_ascii=False, indent=2) + "\n", encoding="utf8"
    )
    print(
        report.get("exact"), len(PROMPTS), [x["text"] for x in report.get("cases", []) if not x["same"]]
    )
    if not report["ok"]:
        raise SystemExit(1)
