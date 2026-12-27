"""Fetch pinned public data only. Never import code from a model repository."""

import argparse
import hashlib
import json
import re
import zipfile
from pathlib import Path
from urllib.request import urlopen

GRU = "https://raw.githubusercontent.com/Aziz-Marnissi/tinyGRU-esp32/2e99c1d10fe77dc79611927b7743411ea5e1b476/"
FC = "https://huggingface.co/Safeeq/FCtiny/resolve/93c6960a55cb1daa361ffb3b228341e0f6c2843b/"
LOOM = "https://huggingface.co/textilelabs/Loom-Planck-300k/resolve/1b46b5c85c699ba53205cfb6e44b4bcda4104cc4/"
FILES = {
    "loom/ATTRIBUTION.md": (
        LOOM + "ATTRIBUTION.md",
        "75786fb68511fb4154902710b2e14f4d856fef37ab143ac5c0fd94a06c7e79cb",
    ),
    "fc-code/LICENSE": (
        "https://raw.githubusercontent.com/Safeeq008/tiny-fc-lm/2b62766e6b47f59ae1d7cd577bc04ea73b1c479f/LICENSE",
        "6108b43dd609b851c9b1e36171b8481161175fe2ff03b118d71235c6204381b2",
    ),
    "loom/model.safetensors": (
        LOOM + "model.safetensors",
        "aeb7dfa53e57e7a72b4d9fd4408b387423a6d8a90e26676299f00cf5c61bc4f5",
    ),
    "loom/tokenizer.json": (
        LOOM + "tokenizer.json",
        "ce80273a8e37f6c543cde0fac0c39a098fed222ffe1b4cc12dd3b8b8da1126dd",
    ),
    "loom/config.json": (
        LOOM + "config.json",
        "3ff173d638acedef0bb58f6554f73a6640dff5235f7165a7f40dde9a01b88cc3",
    ),
    "loom/LICENSE": (
        LOOM + "LICENSE",
        "2fe87b2d121fbdafacf2c906cb2b53f99e552ef55222ca09294bed8ae551b92d",
    ),
    "gru/src/vocab.h": (
        GRU + "src/vocab.h",
        "774de0ab866c5edd9e8e5ff09a5d3bb989d696484baca8494236a82195863eaf",
    ),
    "gru/src/weights_float.h": (
        GRU + "src/weights_float.h",
        "fcb648b78f85b7235159ca8dd85360de6009b8b2f7a10db5428072ea65b0ca88",
    ),
    "fc/tokenizer.json": (
        FC + "tokenizer.json",
        "fdd7801a2918ca3f3569933850ee6ff70b57eb05bc92c0556945af24e050e954",
    ),
    "fc/config.json": (
        FC + "config.json",
        "7379e24833bf5f5e021f0b6332f51b8bcd17ef07b9aae8fad37c9617fc801c68",
    ),
    "fc/model.safetensors": (
        FC + "model.safetensors",
        "d21eb215bf98573077ad0a03b1e837878d21729a052b7221cd78abc5eecc26ca",
    ),
}


def file(root, name):
    path = Path(root) / name
    url, expected = FILES[name]
    if not path.exists():
        with urlopen(url, timeout=60) as resp:
            data = resp.read(4_000_000)
        if hashlib.sha256(data).hexdigest() != expected:
            raise ValueError(f"Unexpected checksum downloading {name}")
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_bytes(data)
    elif hashlib.sha256(path.read_bytes()).hexdigest() != expected:
        raise ValueError(f"Wrong local checksum for {path}")
    return path


def gru_weights(root):
    import numpy as np

    header = file(root, "gru/src/weights_float.h").read_text()
    arrays = {}
    for name, length, num in re.findall(r"const float (\w+)\[(\d+)\] = \{([^}]+)\}", header):
        arrays[name] = np.fromstring(num.replace("f", ""), dtype=np.float32, sep=",")
        if arrays[name].size != int(length):
            raise ValueError(name)
    if sum(a.size for a in arrays.values()) != 80974:
        raise ValueError("Unexpected GRU size")
    return arrays


def emit(out, name, arr):
    data = list(map(str, arr.ravel().tolist()))
    print(f"static const int {name}[{len(data)}] = {{", file=out)
    for i in range(0, len(data), 32):
        print(",".join(data[i : i + 32]) + ",", file=out)
    print("};", file=out)


KV_TILE = 16


def attention_providers():
    """Only the active tile is addressed. Cache size does not affect the number of resources."""

    def product(score, path):
        source = {
            "type": "minecraft:storage",
            "storage": "tiny:kv",
            "path": "s.tile" + path,
            "fallback": 0,
        }
        return {"type": "minecraft:mul", "inputs": [f"tiny:x/{score}", source]}

    for t in range(KV_TILE):
        # The per-product floor and bias must match the signed right shift in loom.c.
        terms = []
        for j in range(32):
            plus = {"type": "minecraft:add", "inputs": [product(j, f"[{t}].k[{j}]"), 4]}
            terms.append({"type": "minecraft:floor_div", "left": plus, "right": 8})
        yield f"key/{t}", {"type": "minecraft:add", "inputs": terms}
    # A partial tile never addresses missing NBT elements, including on its first token.
    for length in range(1, KV_TILE + 1):
        for j in range(32):
            terms = [product(t, f"[{t}].v[{j}]") for t in range(length)]
            yield (
                f"value/{(length - 1) * 32 + j}",
                (terms[0] if length == 1 else {"type": "minecraft:add", "inputs": terms}),
            )


class Providers:
    """Export learned constants as data-driven dot products. No function is patched."""

    def __init__(self):
        self.rows = []

    def matrix(self, out, name, mat):
        print(f"#define {name} {len(self.rows)}", file=out)
        self.rows.extend(mat.tolist())

    def write(self, pack, tiles=False):
        def write_provider(archive, name, data):
            path = "data/tiny/context_int_provider/" + name + ".json"
            if path in archive.NameToInfo:
                raise ValueError("Resource collision: " + path)
            archive.writestr(path, json.dumps(data, separators=(",", ":")))

        with zipfile.ZipFile(pack, "a", compression=zipfile.ZIP_DEFLATED) as archive:
            if tiles:
                for name, provider in attention_providers():
                    write_provider(archive, name, provider)
            for i in range(max(map(len, self.rows))):
                write_provider(
                    archive,
                    f"x/{i}",
                    {
                        "type": "minecraft:score",
                        "score": "tiny_vector",
                        "target": {"type": "minecraft:fixed", "name": f"#v{i}"},
                        "fallback": 0,
                    },
                )
            for r, row in enumerate(self.rows):
                terms = [
                    {"type": "minecraft:mul", "inputs": [x, f"tiny:x/{j}"]}
                    for j, x in enumerate(row)
                    if x
                ]
                write_provider(
                    archive, f"row/{r}", {"type": "minecraft:add", "inputs": terms or [0, 0]}
                )


def generate_gru(root, path, bank=None, paired=False):
    import numpy as np

    source = gru_weights(root)
    with path.open("w", encoding="ascii") as out:
        # Q10 hidden state, Q12 projection weights, 32-bit dot products.
        for k, x in source.items():
            scalar = k == "EMBED_W" or "_B" in k
            q = np.rint(x.astype(np.float64) * (1024 if scalar else 4096)).astype(np.int64)
            if not scalar:
                row = 32 if "_IH" in k else 96 if "_HH" in k else 194 if k == "VALUE_W" else 192
                peak = np.max(np.abs(source["EMBED_W"])) if row == 32 else 1
                assert (np.abs(q.reshape(-1, row)).sum(1).max() * np.ceil(peak * 1024) + 2048) < 2**31
            if bank is not None and k.startswith("GRU_W_"):
                bank.matrix(out, "ROW_" + k, q.reshape(288, -1))
                if not paired:
                    continue
            emit(out, k, q)
        x = np.arange(-1024, 1025, dtype=np.float64) / 128
        emit(out, "sig_lut", np.rint(1024 / (1 + np.exp(-x))).astype(np.int32))


def attention_table(out, fractional_bits):
    """Both decoders use Q14 probabilities but their score scales differ."""
    import numpy as np

    scale = 1 << fractional_bits
    print(f"#define ATTN_FRAC_BITS {fractional_bits}", file=out)
    emit(out, "EXP_LUT", np.rint(16384 * np.exp(-np.arange(12 * scale + 1) / scale)).astype(np.int32))


def generate_fc(root, path, bank):
    import math

    import numpy as np
    from fc_reference import load

    _, params = load(root)

    def q(x, scale=4096):
        return np.rint(x.astype(np.float64) * scale).astype(np.int64)

    with path.open("w", encoding="ascii") as out:

        def matrix(name, data, bound=8):
            quant = q(data)
            # 32-bit signed multiply and every partial sum must fit, even for
            # the largest possible clipped activation in a row.
            peak = np.abs(quant).sum(axis=1).max() * bound * 2048 + 2048
            if peak >= 2**31:
                raise ValueError((name, peak))
            if bank is None:
                emit(out, name, quant)
            else:
                bank.matrix(out, name, quant)

        for name in ("n1.w", "n2.w", "qkv.weight", "proj.weight", "up.weight", "down.weight"):
            combined = np.stack([params[f"blocks.{layer_idx}.{name}"] for layer_idx in range(4)])
            if name.endswith(".w"):
                emit(out, name[:2].upper(), q(combined))
            else:
                matrix(name.split(".")[0].upper(), combined.reshape(-1, combined.shape[-1]))
        emit(out, "FINAL_NORM", q(params["norm.w"]))
        matrix("TIED", params["emb.weight"], 11)
        if bank:
            # Pack two signed embedding components per word for random access.
            emb = q(params["emb.weight"])
            assert np.abs(emb).max() < 32768
            emit(out, "EMBED", emb[:, 1::2] * 65536 + emb[:, 0::2] + 32768)
        angles = np.arange(80)[:, None] / 10000.0 ** (np.arange(10) / 10)
        emit(out, "ROC", q(np.cos(angles)))
        emit(out, "ROS", q(np.sin(angles)))
        attention_table(out, fractional_bits=7)
        x = np.arange(-1024, 1025) / 256
        emit(
            out,
            "GELU_LUT",
            q(x * (0.5 + 0.5 * np.array([math.erf(t / math.sqrt(2)) for t in x])), 2048),
        )


def generate_loom(root, path, bank):
    import numpy as np
    from safetensors.numpy import load_file

    w = load_file(str(file(root, "loom/model.safetensors")))
    file(root, "loom/LICENSE")
    assert sum(x.size for x in w.values()) == 313920

    def q(x, scale=4096):
        return np.rint(x.astype(np.float64) * scale).astype(np.int64)

    def layer(name):
        return np.stack([w[f"model.layers.{i}.{name}.weight"] for i in range(8)])

    with path.open("w", encoding="ascii") as out:

        def linear(name, value):
            m = q(value).reshape(-1, value.shape[-1])
            assert np.max(np.abs(m).sum(axis=1)) * 12288 + 2048 < 2**31
            if bank is None:
                emit(out, name, m)
            else:
                bank.matrix(out, name, m)

        for short, name in [
            ("NI", "input_layernorm"),
            ("NA", "post_attention_layernorm"),
            ("NF", "pre_feedforward_layernorm"),
            ("NO", "post_feedforward_layernorm"),
            ("NQ", "self_attn.q_norm"),
            ("NK", "self_attn.k_norm"),
        ]:
            emit(out, short, q(1.0 + layer(name)))
        emit(out, "FINAL_NORM", q(1.0 + w["model.norm.weight"]))
        linear(
            "QKV", np.concatenate([layer("self_attn." + n + "_proj") for n in ("q", "k", "v")], axis=1)
        )
        linear("PROJ", layer("self_attn.o_proj"))
        linear("GATE_UP", np.concatenate([layer("mlp." + n + "_proj") for n in ("gate", "up")], axis=1))
        linear("DOWN", layer("mlp.down_proj"))
        linear("TIED", w["model.embed_tokens.weight"])
        if bank is not None:
            e = q(w["model.embed_tokens.weight"])
            assert np.abs(e).max() < 32768
            emit(out, "EMBED", e[:, 1::2] * 65536 + e[:, 0::2] + 32768)
        # Decompose each RoPE position as a + 64*b instead of storing a full
        # trigonometric table for every position in both frequency bands.
        positions = np.r_[np.arange(64), 64 * np.arange(32)]
        angles = np.stack(
            [positions[:, None] / base ** (np.arange(16) / 16) for base in [10000.0, 1000000.0]]
        )
        emit(out, "ROC", q(np.cos(angles)))
        emit(out, "ROS", q(np.sin(angles)))
        attention_table(out, fractional_bits=10)
        x = np.arange(-4096, 4097) / 1024
        emit(
            out,
            "GELU_LUT",
            q(x * (0.5 + 0.5 * np.tanh(np.sqrt(2 / np.pi) * (x + 0.044715 * x**3))), 1024),
        )


def demo_tokens(root, path):
    """The game gets the original vocabulary and BPE rules, never a prompt-answer table."""
    from tokenizers import Tokenizer

    source = file(root, "loom/tokenizer.json")
    tok = Tokenizer.from_file(str(source))
    model = json.loads(source.read_text(encoding="utf8"))["model"]
    v = model["vocab"]
    assert all(v[chr(c)] == c - 15 for c in range(33, 127))
    assert (v["Ġ"], v["Ċ"]) == (238, 216)
    pairs = []
    for rank, (a, b) in enumerate(model["merges"]):
        merged = v[a + b]
        assert merged == rank + 274 and merged < 1024
        pairs.append((v[a] << 20) | (v[b] << 10) | merged)
    pairs.sort()
    vocab = []
    for i in range(1024):
        text = tok.decode([i], skip_special_tokens=False)
        # The bundled questions are in English. The desktop client decodes byte
        # fragments together, including UTF-8, when running custom prompts.
        vocab.append("".join(ch if ch.isprintable() else " " for ch in text))
    with path.open("w", encoding="utf8") as out:
        print("static const int merges[] = {", file=out)
        for i in range(0, len(pairs), 12):
            print(",".join(map(str, pairs[i : i + 12])) + ",", file=out)
        print("};", file=out)
        line = "inline data modify storage tiny:loom vocab set value " + json.dumps(
            vocab, ensure_ascii=False, separators=(",", ":")
        )
        print(
            "#define LOAD_VOCAB() __asm__ volatile("
            + json.dumps(line.replace("%", "%%"), ensure_ascii=False)
            + ' ::: "memory")',
            file=out,
        )


def lamp_vocab(root):
    header = file(root, "gru/src/vocab.h").read_text(encoding="utf8")
    vocab = {w: int(n) for w, n in re.findall(r'\{"([^"]+)", (\d+)\}', header)}
    assert sorted(vocab.values()) == list(range(118))
    return vocab


def lamp_words(root, path):
    vocab = lamp_vocab(root)
    with path.open("w", encoding="ascii") as out:
        print("static const char words[118][12] = {", file=out)
        for word, idx in vocab.items():
            if idx >= 3:
                assert re.fullmatch(r"[a-z0-9]{1,11}", word)
                print(f'[{idx}]="{word}",', file=out)
        print("};", file=out)


def lamp_inputs(root, text):
    vocab = lamp_vocab(root)
    if not text.isascii() or not text.isprintable() or len(text) > 64:
        raise ValueError("Use up to 64 printable ASCII characters")
    tokens = re.findall(r"[a-z0-9]+", text.lower())
    if not 1 <= len(tokens) <= 12:
        raise ValueError("Supply 1 to 12 words")
    ids = [2 if x.isdigit() else vocab.get(x, 1) for x in tokens]
    packed = [sum(x << (7 * i) for i, x in enumerate(ids[j : j + 4])) for j in (0, 4, 8)]
    number = next((min(180, int(x)) for x in tokens if x.isdigit()), -1)
    return ids, [*packed, number]


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("models", type=Path)
    p.add_argument("text", nargs="+")
    a = p.parse_args()
    ids, regs = lamp_inputs(a.models, " ".join(a.text))
    print("tokens", ids)
    for i, x in enumerate(regs):
        print(f"/scoreboard players set r{i} vm_regs {x}")
    print("/function _ll_shared:lamp_plan")
    print("/scoreboard players get rax vm_regs")
