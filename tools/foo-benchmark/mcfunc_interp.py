import os, re, sys, glob, copy, tempfile, zipfile, atexit, shutil
sys.setrecursionlimit(4_000_000)

# ROOT = 已解压数据包的根目录（含 data/ 子目录）。
# 用法：
#   python mcfunc_interp.py <解压后的数据包目录>
#   python mcfunc_interp.py <path/to/a.zip>        # 传 .zip 会自动解压到临时目录
# 不传参数时回退到下面的默认路径（历史调试用）。
def _resolve_root(argv):
    default = r"C:\Users\ADMINI~1\AppData\Local\Temp\claude\D--clang-mc-build\2874d2f8-212c-4453-b4d4-153ca4ef54c7\scratchpad\azip"
    p = argv[1] if len(argv) > 1 else os.environ.get("AZIP_ROOT", default)
    if p.lower().endswith(".zip"):
        tmp = tempfile.mkdtemp(prefix="azip_")
        with zipfile.ZipFile(p) as z:
            z.extractall(tmp)
        atexit.register(shutil.rmtree, tmp, ignore_errors=True)
        return tmp
    return p

ROOT = _resolve_root(sys.argv)

# ---------------- load functions ----------------
FUNCS = {}
for f in glob.glob(os.path.join(ROOT, 'data', '**', '*.mcfunction'), recursive=True):
    rel = os.path.relpath(f, os.path.join(ROOT, 'data'))
    parts = rel.replace('\\', '/').split('/')
    ns = parts[0]
    assert parts[1] == 'function'
    name = '/'.join(parts[2:])[:-len('.mcfunction')]
    key = ns + ':' + name
    lines = []
    for ln in open(f, encoding='utf-8'):
        ln = ln.rstrip('\n')
        s = ln.strip()
        if s and not s.startswith('#'):
            lines.append(s)
    FUNCS[key] = lines

# ---------------- MC 26.3 context_(int|float)_provider ----------------
import json as _json_mod, math as _math_mod, struct as _struct_mod

INT_PROVIDERS = {}
FLOAT_PROVIDERS = {}
for _reg_dir, _dst in (('context_int_provider', INT_PROVIDERS), ('context_float_provider', FLOAT_PROVIDERS)):
    for _f in glob.glob(os.path.join(ROOT, 'data', '*', _reg_dir, '**', '*.json'), recursive=True):
        _rel = os.path.relpath(_f, os.path.join(ROOT, 'data')).replace('\\', '/')
        _parts = _rel.split('/')
        _ns = _parts[0]
        _name = '/'.join(_parts[2:])[:-len('.json')]
        _dst[_ns + ':' + _name] = _json_mod.load(open(_f, encoding='utf-8'))

class ComputeCanceled(Exception):
    pass

def _f32(v):
    try:
        r = _struct_mod.unpack('<f', _struct_mod.pack('<f', float(v)))[0]
    except OverflowError:
        raise ComputeCanceled('float overflow')
    if _math_mod.isnan(r) or _math_mod.isinf(r):
        raise ComputeCanceled('float NaN/Inf')
    return r

def _check_i32(v):
    if v < -2147483648 or v > 2147483647:
        raise ComputeCanceled('i32 overflow')
    return int(v)

def _resolve_inputs(raw, eval_fn):
    if isinstance(raw, list):
        if not raw:
            raise ComputeCanceled('empty inputs')
        return [eval_fn(x) for x in raw]
    return [eval_fn(raw)]

def eval_int_provider(spec):
    if isinstance(spec, str):
        if spec not in INT_PROVIDERS:
            raise RuntimeError('unknown context_int_provider: ' + spec)
        return eval_int_provider(INT_PROVIDERS[spec])
    if isinstance(spec, (int, float)) and not isinstance(spec, bool):
        return _check_i32(int(spec))
    t = spec['type']
    if not t.startswith('minecraft:'):
        t = 'minecraft:' + t
    if t == 'minecraft:constant':
        return _check_i32(int(spec['value']))
    if t == 'minecraft:score':
        tgt = spec['target']
        name = tgt['name'] if isinstance(tgt, dict) else str(tgt)
        if name in SCORE:
            return sget(name)
        return eval_int_provider(spec.get('fallback', 0))
    if t == 'minecraft:storage':
        ns = spec['storage']
        pth = spec['path']
        try:
            v = get_src(ns, pth)
            if isinstance(v, (int, float)) and not isinstance(v, bool):
                return _check_i32(int(v))
        except Exception:
            pass
        return eval_int_provider(spec.get('fallback', 0))
    if t == 'minecraft:from_float':
        fv = eval_float_provider(spec['input'])
        iv = int(_math_mod.trunc(fv))
        return _check_i32(iv)
    if t == 'minecraft:add':
        return _check_i32(sum(_resolve_inputs(spec['inputs'], eval_int_provider)))
    if t == 'minecraft:sub':
        return _check_i32(eval_int_provider(spec['left']) - eval_int_provider(spec['right']))
    if t == 'minecraft:mul':
        acc = 1
        for x in _resolve_inputs(spec['inputs'], eval_int_provider):
            acc = _check_i32(acc * x)
        return acc
    if t == 'minecraft:div':
        l = eval_int_provider(spec['left'])
        r = eval_int_provider(spec['right'])
        if r == 0:
            raise ComputeCanceled('div by zero')
        q = int(_math_mod.trunc(l / r))
        return _check_i32(q)
    if t == 'minecraft:floor_div':
        l = eval_int_provider(spec['left'])
        r = eval_int_provider(spec['right'])
        if r == 0:
            raise ComputeCanceled('floor_div by zero')
        return _check_i32(l // r)
    if t == 'minecraft:mod':
        l = eval_int_provider(spec['left'])
        r = eval_int_provider(spec['right'])
        if r == 0:
            raise ComputeCanceled('mod by zero')
        q = int(_math_mod.trunc(l / r))
        return _check_i32(l - q * r)
    if t == 'minecraft:floor_mod':
        l = eval_int_provider(spec['left'])
        r = eval_int_provider(spec['right'])
        if r == 0:
            raise ComputeCanceled('floor_mod by zero')
        return _check_i32(l - (l // r) * r)
    if t == 'minecraft:pow':
        b = eval_int_provider(spec['base'])
        e = eval_int_provider(spec['exponent'])
        if e < 0 or (b == 0 and e == 0):
            raise ComputeCanceled('invalid int pow')
        if b == 0:
            return 0
        if b == 1:
            return 1
        if b == -1:
            return -1 if (e & 1) else 1
        if e > 31:
            raise ComputeCanceled('int pow overflow')
        return _check_i32(b ** e)
    if t == 'minecraft:abs':
        return _check_i32(abs(eval_int_provider(spec['input'])))
    if t == 'minecraft:negate':
        return _check_i32(-eval_int_provider(spec['input']))
    if t == 'minecraft:min':
        return min(_resolve_inputs(spec['inputs'], eval_int_provider))
    if t == 'minecraft:max':
        return max(_resolve_inputs(spec['inputs'], eval_int_provider))
    raise RuntimeError('unsupported int provider: ' + t)

def eval_float_provider(spec):
    if isinstance(spec, str):
        if spec not in FLOAT_PROVIDERS:
            raise RuntimeError('unknown context_float_provider: ' + spec)
        return eval_float_provider(FLOAT_PROVIDERS[spec])
    if isinstance(spec, (int, float)) and not isinstance(spec, bool):
        return _f32(spec)
    t = spec['type']
    if not t.startswith('minecraft:'):
        t = 'minecraft:' + t
    if t == 'minecraft:constant':
        return _f32(spec['value'])
    if t == 'minecraft:storage':
        ns = spec['storage']
        pth = spec['path']
        try:
            v = get_src(ns, pth)
            if isinstance(v, (int, float)) and not isinstance(v, bool):
                return _f32(v)
        except Exception:
            pass
        return eval_float_provider(spec.get('fallback', 0.0))
    if t == 'minecraft:from_int':
        return _f32(eval_int_provider(spec['input']))
    if t == 'minecraft:add':
        vals = _resolve_inputs(spec['inputs'], eval_float_provider)
        acc = _f32(0.0)
        for x in vals:
            acc = _f32(acc + x)
        return acc
    if t == 'minecraft:sub':
        return _f32(eval_float_provider(spec['left']) - eval_float_provider(spec['right']))
    if t == 'minecraft:mul':
        vals = _resolve_inputs(spec['inputs'], eval_float_provider)
        acc = _f32(1.0)
        for x in vals:
            acc = _f32(acc * x)
        return acc
    if t == 'minecraft:div':
        l = eval_float_provider(spec['left'])
        r = eval_float_provider(spec['right'])
        if r == 0.0:
            raise ComputeCanceled('float div by zero')
        return _f32(l / r)
    if t == 'minecraft:mod':
        l = eval_float_provider(spec['left'])
        r = eval_float_provider(spec['right'])
        if r == 0.0:
            raise ComputeCanceled('float mod by zero')
        return _f32(_math_mod.fmod(l, r))
    if t == 'minecraft:pow':
        b = eval_float_provider(spec['base'])
        e = eval_float_provider(spec['exponent'])
        try:
            v = _math_mod.pow(b, e)
        except (ValueError, OverflowError):
            raise ComputeCanceled('float pow error')
        return _f32(v)
    if t == 'minecraft:sqrt':
        x = eval_float_provider(spec['input'])
        if x < 0.0:
            raise ComputeCanceled('sqrt negative')
        return _f32(_math_mod.sqrt(x))
    if t == 'minecraft:sin':
        index = int(eval_float_provider(spec["input"]) * (65536 / _math_mod.tau))
        return _f32(_math_mod.sin((index & 65535) * (_math_mod.tau / 65536)))
    if t == 'minecraft:cos':
        index = int(eval_float_provider(spec["input"]) * (65536 / _math_mod.tau) + 16384)
        return _f32(_math_mod.sin((index & 65535) * (_math_mod.tau / 65536)))
    if t == 'minecraft:abs':
        return _f32(abs(eval_float_provider(spec['input'])))
    if t == 'minecraft:negate':
        return _f32(-eval_float_provider(spec['input']))
    if t == 'minecraft:floor':
        return _f32(_math_mod.floor(eval_float_provider(spec['input'])))
    if t == 'minecraft:ceil':
        return _f32(_math_mod.ceil(eval_float_provider(spec['input'])))
    if t == 'minecraft:round':
        # MC 26.3 spec: ties round towards +infinity (Java Math.floor(x + 0.5))
        return _f32(_math_mod.floor(eval_float_provider(spec['input']) + 0.5))
    if t == 'minecraft:truncate':
        return _f32(_math_mod.trunc(eval_float_provider(spec['input'])))
    if t == 'minecraft:min':
        return min(_resolve_inputs(spec['inputs'], eval_float_provider))
    if t == 'minecraft:max':
        return max(_resolve_inputs(spec['inputs'], eval_float_provider))
    if t == 'minecraft:length':
        vals = _resolve_inputs(spec['inputs'], eval_float_provider)
        return _f32(_math_mod.hypot(*vals))
    raise RuntimeError('unsupported float provider: ' + t)

_LAST_CMD_OK = True

def run_compute_cmd(toks):
    global _LAST_CMD_OK
    # compute default integer <id> | compute default float <id> [<scale>]
    assert toks[1] == 'default', 'compute target: ' + ' '.join(toks)
    kind = toks[2]
    prov = toks[3]
    if prov.startswith('{'):
        prov = _json_mod.loads(prov)
    try:
        if kind == 'integer':
            v = eval_int_provider(prov)
            _LAST_CMD_OK = True
            return v
        elif kind == 'float':
            scale = float(toks[4]) if len(toks) >= 5 else 1.0
            fv = eval_float_provider(prov)
            iv = _check_i32(_math_mod.floor(fv * scale))
            _LAST_CMD_OK = True
            return iv
        raise RuntimeError('compute kind: ' + kind)
    except ComputeCanceled:
        _LAST_CMD_OK = False
        return 0

# ---------------- 32-bit ----------------
def w32(v):
    v &= 0xFFFFFFFF
    if v >= 0x80000000: v -= 0x100000000
    return v

# ---------------- scoreboards ----------------
SCORE = {}  # player -> int (objective vm_regs only)
def sget(p):
    return SCORE.get(p, 0)
def sset(p, v):
    SCORE[p] = w32(v)

# ---------------- storage std:vm ----------------
class Heap:
    __slots__ = ('data', 'length')
    def __init__(self):
        self.data = {}
        self.length = 0
STORAGE = {}   # key -> python value; 'heap' -> Heap

# ---------------- SNBT parser ----------------
class P:
    def __init__(self, s):
        self.s = s; self.i = 0; self.n = len(s)
    def ws(self):
        while self.i < self.n and self.s[self.i] in ' \t\n': self.i += 1
    def parse(self):
        self.ws()
        c = self.s[self.i]
        if c == '{': return self.compound()
        if c == '[': return self.lst()
        if c == '"' or c == "'": return self.string()
        return self.scalar()
    def string(self):
        q = self.s[self.i]; self.i += 1; out = []
        while self.i < self.n:
            c = self.s[self.i]
            if c == '\\':
                out.append(self.s[self.i+1]); self.i += 2; continue
            if c == q:
                self.i += 1; break
            out.append(c); self.i += 1
        return ''.join(out)
    def compound(self):
        self.i += 1; d = {}
        self.ws()
        if self.s[self.i] == '}':
            self.i += 1; return d
        while True:
            self.ws()
            if self.s[self.i] in '"\'':
                key = self.string()
            else:
                j = self.i
                while self.s[self.i] not in ':' : self.i += 1
                key = self.s[j:self.i].strip()
            self.ws(); assert self.s[self.i] == ':'; self.i += 1
            val = self.parse(); d[key] = val
            self.ws()
            c = self.s[self.i]
            if c == ',': self.i += 1; continue
            if c == '}': self.i += 1; break
        return d
    def lst(self):
        self.i += 1; a = []
        self.ws()
        if self.s[self.i] == ']':
            self.i += 1; return a
        # possible typed array prefix like [I; ...] - handle generic
        while True:
            self.ws()
            val = self.parse(); a.append(val)
            self.ws(); c = self.s[self.i]
            if c == ',': self.i += 1; continue
            if c == ']': self.i += 1; break
        return a
    def scalar(self):
        j = self.i
        while self.i < self.n and self.s[self.i] not in ',{}[]:':
            self.i += 1
        tok = self.s[j:self.i].strip()
        return parse_scalar(tok)

def parse_scalar(tok):
    # numeric with optional type suffix
    m = re.fullmatch(r'(-?\d+)([bslBSL])?', tok)
    if m: return int(m.group(1))
    m = re.fullmatch(r'(-?(?:\d+\.\d*|\.\d+|\d+))([fdFD])', tok)
    if m: return float(m.group(1))
    m = re.fullmatch(r'-?\d+\.\d+', tok)
    if m: return float(tok)
    if tok == 'true': return 1
    if tok == 'false': return 0
    return tok  # bareword string

def snbt(s):
    return P(s).parse()

# ---------------- path handling ----------------
# returns list of segments: ('key', name) or ('idx', int) or ('all',)
def parse_path(path):
    segs = []
    i = 0; n = len(path)
    # first segment is a bareword key
    while i < n:
        c = path[i]
        if c == '.':
            i += 1
            if path[i] == '"' or path[i] == "'":
                q = path[i]; i += 1; j = i
                buf = []
                while path[i] != q:
                    if path[i] == '\\':
                        buf.append(path[i+1]); i += 2; continue
                    buf.append(path[i]); i += 1
                i += 1
                segs.append(('key', ''.join(buf)))
            else:
                j = i
                while i < n and path[i] not in '.[': i += 1
                segs.append(('key', path[j:i]))
        elif c == '[':
            i += 1
            if path[i] == ']':
                i += 1; segs.append(('all',))
            else:
                j = i
                while path[i] != ']': i += 1
                segs.append(('idx', int(path[j:i]))); i += 1
        else:
            j = i
            while i < n and path[i] not in '.[': i += 1
            segs.append(('key', path[j:i]))
    return segs

def get_path(path):
    segs = parse_path(path)
    # heap special
    if segs[0] == ('key', 'heap'):
        h = STORAGE['heap']
        if len(segs) == 1:
            return h
        assert segs[1][0] == 'idx'
        idx = segs[1][1]
        return h.data.get(idx, 0)
    cur = STORAGE
    for s in segs:
        if s[0] == 'key':
            cur = cur[s[1]]
        elif s[0] == 'idx':
            idx = s[1]
            if idx < 0: idx += len(cur)
            cur = cur[idx]
        else:
            raise Exception('all in get')
    return cur

def set_path(path, value):
    segs = parse_path(path)
    if segs[0] == ('key', 'heap'):
        if len(segs) == 1:
            # set whole heap
            if isinstance(value, list):
                nh = Heap(); nh.length = len(value)
                for i, v in enumerate(value):
                    if v != 0: nh.data[i] = v
                STORAGE['heap'] = nh
            return
        h = STORAGE['heap']
        assert segs[1][0] == 'idx'
        idx = segs[1][1]
        h.data[idx] = value
        if idx + 1 > h.length: h.length = idx + 1
        return
    if len(segs) == 1:
        STORAGE[segs[0][1]] = value
        return
    cur = STORAGE
    try:
        for s in segs[:-1]:
            if s[0] == 'key':
                cur = cur[s[1]]
            elif s[0] == 'idx':
                idx = s[1]
                if idx < 0: idx += len(cur)
                cur = cur[idx]
        last = segs[-1]
        if last[0] == 'key':
            cur[last[1]] = value
        elif last[0] == 'idx':
            idx = last[1]
            if idx < 0: idx += len(cur)
            cur[idx] = value
    except (KeyError, IndexError, TypeError):
        return   # intermediate path missing -> MC command fails, no-op

def append_path(path, value):
    if path == 'heap':
        # only used with set value; not here
        STORAGE['heap'].data  # noop
        return
    cur = get_path(path)
    cur.append(value)

# ---------------- return signal ----------------
class Ret(Exception):
    pass

MAXI = 200_000_000
counter = 0
counting = False

# ---------------- command executor returning value ----------------
EXTERNAL = []  # log of external leaf commands executed on counted path

def exec_value(cmd, macro):
    global _LAST_CMD_OK
    _LAST_CMD_OK = True
    # returns integer result of running cmd (side effects performed)
    toks = cmd.split()
    if toks[0] == 'compute':
        return run_compute_cmd(toks)
    if toks[0] == 'scoreboard':
        return sb(toks)
    if toks[0] == 'data' and len(toks) > 3 and toks[2] == 'storage' and toks[3] == 'std:vm':
        return data_cmd(cmd, toks)
    if toks[0] == 'function' and ':' in toks[1] and (toks[1] in FUNCS):
        return call_function(cmd, toks, macro)
    if toks[0] == 'tellraw':
        raise RuntimeError('CRASH: tellraw reached (program aborted)')
    if toks[0] == 'schedule':
        return 0
    # External / vanilla leaf command (e.g. assembled `data modify entity ... Health ...`).
    # Touches game state only; invokes no datapack function -> a single leaf, result treated as 1.
    if counting:
        EXTERNAL.append(cmd)
    return 1

def sb(toks):
    # scoreboard players ...
    if toks[1] == 'objectives':
        return 0
    assert toks[1] == 'players'
    op = toks[2]
    if op == 'get':
        return sget(toks[3])
    if op == 'set':
        v = int(toks[5]); sset(toks[3], v); return sget(toks[3])
    if op == 'add':
        sset(toks[3], sget(toks[3]) + int(toks[5])); return sget(toks[3])
    if op == 'remove':
        sset(toks[3], sget(toks[3]) - int(toks[5])); return sget(toks[3])
    if op == 'operation':
        dst = toks[3]; operator = toks[5]; src = toks[6]
        a = sget(dst); b = sget(src)
        if operator == '=': r = b
        elif operator == '+=': r = a + b
        elif operator == '-=': r = a - b
        elif operator == '*=': r = a * b
        elif operator == '/=':
            if b == 0: r = a
            else: r = a // b   # floor division (MC)
        elif operator == '%=':
            if b == 0: r = a
            else: r = a - (a // b) * b  # floored modulo
        else: raise RuntimeError('op ' + operator)
        sset(dst, r); return sget(dst)
    raise RuntimeError('sb ' + op)

def data_cmd(cmd, toks):
    # data get storage std:vm PATH [scale]
    # data modify storage std:vm PATH <op> ...
    if toks[1] == 'get':
        # toks: data get storage std:vm PATH [scale]
        path = toks[4]
        scale = 1
        if len(toks) >= 6:
            scale = float(toks[5])
        val = get_path(path)
        if isinstance(val, bool): val = int(val)
        # MC: data get on a list/compound/string returns element/char count
        if isinstance(val, (list, dict, str)):
            val = len(val)
        res = val * scale
        return int(res)
    if toks[1] == 'remove':
        assert toks[2:4] == ['storage', 'std:vm'] and '.' not in toks[4]
        return int(STORAGE.pop(toks[4], None) is not None)
    if toks[1] == 'remove':
        assert toks[2:4] == ['storage', 'std:vm'] and '.' not in toks[4]
        return int(STORAGE.pop(toks[4], None) is not None)
    assert toks[1] == 'modify'
    # data modify storage std:vm PATH OP ...
    path = toks[4]
    op = toks[5]
    if op == 'set':
        if toks[6] == 'value':
            # value is remainder after 'set value '
            m = re.search(r'\bset value ', cmd)
            valstr = cmd[m.end():]
            set_path(path, snbt(valstr))
            return 1
        elif toks[6] == 'compute':
            # set compute default (integer|float) <provider>
            global _LAST_CMD_OK
            assert toks[7] == 'default', 'data set compute target: ' + cmd
            kind = toks[8]
            prov = toks[9]
            try:
                if kind == 'integer':
                    val = eval_int_provider(prov)
                elif kind == 'float':
                    val = eval_float_provider(prov)
                else:
                    raise RuntimeError('data set compute kind: ' + kind)
            except ComputeCanceled:
                val = 0.0 if kind == "float" else 0
            _LAST_CMD_OK = STORAGE.get(path) != val
            set_path(path, val)
            return 1
        elif toks[6] == 'from':
            # set from storage NS SRCPATH
            ns = toks[8]
            src = toks[9]
            try:
                v = copy.deepcopy(get_src(ns, src))
            except (KeyError, IndexError, TypeError):
                return 0   # source path matches nothing -> no-op (dst unchanged)
            set_path(path, v)
            return 1
    elif op == 'append':
        if toks[6] == 'value':
            m = re.search(r'\bappend value ', cmd)
            valstr = cmd[m.end():]
            append_path(path, snbt(valstr))
            return 1
        elif toks[6] == 'from':
            ns = toks[8]; src = toks[9]
            # heap self-doubling special
            if path == 'heap' and src == 'heap[]':
                STORAGE['heap'].length *= 2
                return 1
            if src.endswith('[]'):
                base = src[:-2]
                try:
                    els = list(get_src(ns, base))
                except (KeyError, IndexError, TypeError):
                    return 0
                for el in els:
                    append_path(path, copy.deepcopy(el))
                return 1
            try:
                v = copy.deepcopy(get_src(ns, src))
            except (KeyError, IndexError, TypeError):
                return 0
            append_path(path, v)
            return 1
    raise RuntimeError('data op: ' + cmd)

def path_exists(ns, path):
    try:
        get_src(ns, path)
        return True
    except (KeyError, IndexError, TypeError):
        return False

def get_src(ns, path):
    if ns == 'std:vm':
        return get_path(path)
    # other storages: build lazily as empty dict
    st = STORAGE.setdefault('__ns__' + ns, {})
    # navigate
    cur = st
    for s in parse_path(path):
        if s[0] == 'key': cur = cur.get(s[1], {})
        elif s[0] == 'idx':
            idx = s[1]
            cur = cur[idx] if isinstance(cur, list) and idx < len(cur) else {}
    return cur

# ---------------- function call (value) ----------------
def call_function(cmd, toks, macro_unused):
    # function NS:PATH [with storage std:vm PATH]
    target = toks[1]
    macro = None
    if 'with' in toks:
        wi = toks.index('with')
        # with storage std:vm PATH
        assert toks[wi+1] == 'storage'
        srcpath = toks[wi+3]
        macro = copy.deepcopy(get_path(srcpath))
    return run_top(target, macro)

# ---------------- macro substitution ----------------
def subst(line, macro):
    def rep(m):
        key = m.group(1)
        v = macro[key]
        if isinstance(v, float):
            return repr(v)
        return str(v)
    return re.sub(r'\$\(([^)]*)\)', rep, line)

# ---------------- execute handler ----------------
def cmp_scores(a, operator, b):
    if operator == '<': return a < b
    if operator == '<=': return a <= b
    if operator == '=': return a == b
    if operator == '>': return a > b
    if operator == '>=': return a >= b
    raise RuntimeError('cmp ' + operator)

def match_range(v, rng):
    if '..' in rng:
        lo, hi = rng.split('..')
        if lo != '' and v < int(lo): return False
        if hi != '' and v > int(hi): return False
        return True
    return v == int(rng)

def handle_execute(cmd, macro):
    # returns ('return',v) or ('tailcall',f) or None
    toks = cmd.split()
    i = 1
    stores = []   # list of ('score',player) or ('storage',path,mult)
    while i < len(toks):
        t = toks[i]
        if t == 'store':
            # LLVM emits a terminal score comparison. Read both inputs before
            # writing the result, since the destination can alias either input.
            if toks[i+1:i+3] == ['success', 'score'] and 'run' not in toks:
                assert i == 1 and toks[6] in ('if', 'unless') and toks[7] == 'score'
                lhs = sget(toks[8])
                if toks[10] == 'matches':
                    assert len(toks) == 12
                    passed = match_range(lhs, toks[11])
                else:
                    assert len(toks) == 13
                    passed = cmp_scores(lhs, toks[10], sget(toks[11]))
                sset(toks[4], int(passed != (toks[6] == 'unless')))
                return None
            mode = toks[i+1]
            assert mode in ('result', 'success')
            if toks[i+2] == 'storage':
                # storage std:vm PATH int MULT
                path = toks[i+4]
                assert toks[i+5] == 'int'
                mult = float(toks[i+6])
                stores.append(('storage', mode, path, mult))
                i += 7
            elif toks[i+2] == 'score':
                player = toks[i+3]
                # toks[i+4] == 'vm_regs'
                stores.append(('score', mode, player))
                i += 5
            else:
                raise RuntimeError('store ' + cmd)
        elif t == 'if' or t == 'unless':
            neg = (t == 'unless')
            if toks[i+1] == 'score':
                a = sget(toks[i+2])
                # toks[i+3]=vm_regs
                op = toks[i+4]
                if op == 'matches':
                    rng = toks[i+5]
                    res = match_range(a, rng)
                    i += 6
                else:
                    b = sget(toks[i+5])
                    # toks[i+6]=vm_regs
                    res = cmp_scores(a, op, b)
                    i += 7
            elif toks[i+1] == 'function':
                fn = toks[i+2]
                val = run_top(fn, None)
                res = (val != 0)
                i += 3
            elif toks[i+1] == 'data':
                # if/unless data storage NS PATH  -> passes if path exists
                assert toks[i+2] == 'storage'
                ns = toks[i+3]; pth = toks[i+4]
                res = path_exists(ns, pth)
                i += 5
            else:
                raise RuntimeError('cond ' + cmd)
            if neg: res = not res
            if not res:
                return None   # short-circuit; command not run
        elif t == 'run':
            action = ' '.join(toks[i+1:])
            return run_action(action, stores, macro)
        else:
            raise RuntimeError('exec clause ' + t + ' :: ' + cmd)
    raise RuntimeError('no run in execute: ' + cmd)

def run_action(action, stores, macro):
    atoks = action.split()
    if atoks[0] == 'return':
        # conditional return (all conds passed)
        return do_return(action, atoks, macro)
    # value-producing / side-effect command
    val = exec_value(action, macro)
    ok = 1 if _LAST_CMD_OK else 0
    for st in stores:
        if st[0] == 'score':
            _, mode, player = st
            sset(player, ok if mode == 'success' else val)
        else:
            _, mode, path, mult = st
            v = ok if mode == 'success' else val
            set_path(path, w32(int(v * mult)))
    return None

def do_return(action, atoks, macro):
    # return N  |  return run function F  |  return run <cmd>
    if len(atoks) == 2:
        return ('return', int(atoks[1]))
    assert atoks[1] == 'run'
    rest = ' '.join(atoks[2:])
    rtoks = rest.split()
    if rtoks[0] == 'return':
        # nested: `return run return run ... function F` (indirect-call pass artifact)
        return do_return(rest, rtoks, macro)
    if rtoks[0] == 'execute':
        # `return run execute ... run return X` (assembled indirect dispatch):
        # the execute's own `run return`/`run function` yields the signal; if the
        # execute's condition fails (no run), the outer `return run <fail>` -> return 0.
        sig = handle_execute(rest, macro)
        return sig if sig is not None else ('return', 0)
    if rtoks[0] == 'function' and 'with' not in rtoks:
        return ('tailcall', rtoks[1])
    # otherwise run and return its value
    val = exec_value(rest, macro)
    return ('return', val)

# ---------------- line executor ----------------
def exec_line(line, macro):
    global counter
    if line[0] == '$':
        line = subst(line[1:], macro)
    t0 = line.split(' ', 1)[0]
    if t0 == 'scoreboard' or t0 == 'data' or t0 == 'compute':
        exec_value(line, macro)
        return None
    if t0 == 'function':
        toks = line.split()
        call_function(line, toks, macro)
        return None
    if t0 == 'execute':
        return handle_execute(line, macro)
    if t0 == 'return':
        return do_return(line, line.split(), macro)
    if t0 == 'tellraw':
        raise RuntimeError('CRASH: tellraw reached')
    if t0 == 'schedule':
        return None
    raise RuntimeError('line: ' + line)

# ---------------- run function (trampoline) ----------------
from collections import Counter as _Counter
FN_ENTRIES = _Counter()

def run_top(name, macro):
    global counter
    cur = name
    curmacro = macro
    while True:
        if counting:
            FN_ENTRIES[cur] += 1
        lines = FUNCS[cur]
        sig = None
        for line in lines:
            if counting:
                counter += 1
                if counter > MAXI:
                    raise RuntimeError('exceeded MAXI at ' + cur)
            sig = exec_line(line, curmacro)
            if sig is not None:
                break
        if sig is None:
            return 0   # fell off end -> return 0
        if sig[0] == 'return':
            return sig[1]
        # tailcall
        cur = sig[1]; curmacro = None

# ---------------- run init (uncounted) ----------------
import json
def run_init():
    global counting
    counting = False
    # read #minecraft:load tag -> load entry functions; run their scheduled functions in order
    tag = os.path.join(ROOT, 'data', 'minecraft', 'tags', 'function', 'load.json')
    entries = json.load(open(tag))['values']
    sched = []
    for e in entries:
        for line in FUNCS[e]:
            toks = line.split()
            if toks[0] == 'schedule' and toks[1] == 'function':
                sched.append(toks[2])
            elif toks[0] == 'function':
                sched.append(toks[1])
    print('init order:', sched)
    for fn in sched:
        run_top(fn, None)

if __name__ == '__main__':
    run_init()
    print('heap length after init:', STORAGE['heap'].length)
    sbkeys = [k for k in SCORE if k.startswith('sb_')]
    print('sb base regs:', {k: sget(k) for k in sbkeys})
    print('rsp:', sget('rsp'), 'shp:', sget('shp'))
    # now count foo
    counting = True
    counter = 0
    ret = run_top('_ll_shared:foo', None)
    print('foo return:', ret)
    print('INSTRUCTION COUNT:', counter)
    print('external leaf commands on path:', len(EXTERNAL))
    for c in EXTERNAL:
        print('   EXT>', c)
    print('distinct functions entered:', len(FN_ENTRIES))
    print('total function-body executions:', sum(FN_ENTRIES.values()))
    print('top 15 hottest functions (entries):')
    for fn, c in FN_ENTRIES.most_common(15):
        print(f'   {c:>8}  {fn}')
