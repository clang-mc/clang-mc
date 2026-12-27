"""Independent full-precision cached decoder for the published FCtiny state dict."""

import math

import numpy as np
from weights import file

D, HEADS, DIM, LIMIT = 80, 4, 20, 80
USER, CALL, END = 1, 2, 3
PREFIX = "web_search|query="


def load(root):
    from safetensors.numpy import load_file
    from tokenizers import Tokenizer

    tok = Tokenizer.from_file(str(file(root, "fc/tokenizer.json")))
    params = load_file(str(file(root, "fc/model.safetensors")))
    assert sum(t.size for t in params.values()) == 471760
    assert tok.encode(PREFIX).ids == [274, 66, 271, 95, 277, 32]
    assert tok.encode("none").ids == [328]
    return tok, params


def rotate(x, c, s):
    a, b = x[:, 0::2], x[:, 1::2]
    return np.stack([a * c - b * s, a * s + b * c], axis=-1).reshape(HEADS, DIM)


def predict(model, text, max_tokens=40, track=None):
    tok, p = model
    prompt = [USER] + tok.encode(text).ids + [CALL]
    prefix = tok.encode(PREFIX).ids
    if len(prompt) + len(prefix) >= LIMIT:
        raise ValueError("Long input would require context rollover.")
    cache = [[] for _ in range(4)]
    emb = p["emb.weight"]

    def log(k, x):
        if track is not None:
            track[k] = max(track.get(k, 0.0), float(np.max(abs(x))))

    def rms(x, gamma):
        return x * (np.mean(x * x) + np.float32(1e-6)) ** np.float32(-0.5) * gamma

    def step(token):
        pos = len(cache[0])
        angles = pos / (10000.0 ** (np.arange(0, DIM, 2, dtype=np.float32) / DIM))
        c, s = np.cos(angles), np.sin(angles)
        h = emb[token].copy()
        for layer_idx in range(4):
            b = f"blocks.{layer_idx}."
            log("resid", h)
            log("sum_sq", np.dot(h, h))
            x = rms(h, p[b + "n1.w"])
            q, k, v = (p[b + "qkv.weight"] @ x).reshape(3, HEADS, DIM)
            q, k = rotate(q, c, s), rotate(k, c, s)
            log("qkv", np.stack([q, k, v]))
            cache[layer_idx].append((k, v))
            keys, values = np.stack(cache[layer_idx], axis=1)
            scores = np.einsum("thd,hd->ht", keys, q) / math.sqrt(DIM)
            exp = np.exp(scores - scores.max(1, keepdims=True))
            z = np.einsum("ht,thd->hd", exp / exp.sum(1, keepdims=True), values)
            h += p[b + "proj.weight"] @ z.reshape(-1)
            log("sum_sq", np.dot(h, h))
            t = p[b + "up.weight"] @ rms(h, p[b + "n2.w"])
            log("gelu", t)
            a = t * (
                np.float32(0.5)
                + np.float32(0.5)
                * np.fromiter((math.erf(x / math.sqrt(2)) for x in t), dtype=np.float32)
            )
            h += p[b + "down.weight"] @ a
        log("sum_sq", np.dot(h, h))
        return rms(h, p["norm.w"])

    for token in prompt:
        x = step(token)
    scores = emb[[328, prefix[0]]] @ x
    routed = bool(scores[0] <= scores[1] + 0.6)
    result = {
        "text": text,
        "prompt": prompt,
        "route": routed,
        "forced": [],
        "generated": [],
        "call": "none",
    }
    if not routed:
        return result
    result["forced"] = prefix
    for token in prefix:
        x = step(token)
    for _ in range(min(max_tokens, LIMIT - len(prompt) - len(prefix) + 1)):
        token = int(np.argmax(emb @ x))
        result["generated"].append(token)
        if token == END:
            break
        x = step(token)
    result["call"] = PREFIX + tok.decode(result["generated"])
    return result
