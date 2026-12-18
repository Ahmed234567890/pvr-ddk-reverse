#!/usr/bin/env python3
"""Compressed guard summary for FUN_c000fafc paths to c0010446 (the e5a8 call).

Method: CFG from analysis/tmp-preserve/fafc.cfg2.txt. Each conditional block
is a BDD variable (outcome: taken=1, fall=0). The BDD for "entry reaches
c0010446" is built by topological propagation. Every result is exact.
"""
import re, collections, time

CFG = '/home/ahmed/projects/mesa-gpu/pvr-reverse/analysis/tmp-preserve/fafc.cfg2.txt'
ENTRY = 0xc000fafc
TARGET = 0xc0010446
DOM_CHECK = 0xc000fb9a

blocks = {}
for l in open(CFG):
    l = l.strip()
    if not l or l.startswith('#'):
        continue
    m = re.match(r'(c[0-9a-f]+)\.\.(c[0-9a-f]+)\s+(\S+)(.*)', l)
    a, b, kind, rest = m.groups(); a = int(a, 16); b = int(b, 16)
    edges = [(mm.group(1).lower(), int(mm.group(2), 16))
             for mm in re.finditer(r'(TAKEN|FALL|RET)\s*->\s*(c[0-9a-f]+)', rest)]
    if not edges:
        edges = [('next', int(mm.group(1), 16))
                 for mm in re.finditer(r'->\s*(c[0-9a-f]+)', rest)]
    blocks[a] = {'end': b, 'kind': kind, 'rest': rest.strip(), 'edges': edges}

pred = collections.defaultdict(list)
for a, b in blocks.items():
    for k, t in b['edges']:
        pred[t].append((a, k))

def reach(start):
    seen, st = set(), [start]
    while st:
        x = st.pop()
        if x in seen or x not in blocks:
            continue
        seen.add(x)
        st.extend(t for k, t in blocks[x]['edges'])
    return seen

fwd = reach(ENTRY)
anc, st = set(), [TARGET]
while st:
    x = st.pop()
    if x in anc:
        continue
    anc.add(x)
    st.extend(p for p, k in pred[x])
sl = fwd & anc

indeg = {a: 0 for a in sl}
for a in sl:
    for k, t in blocks[a]['edges']:
        if t in sl:
            indeg[t] += 1
q = collections.deque([a for a in sl if indeg[a] == 0]); topo = []
while q:
    a = q.popleft(); topo.append(a)
    for k, t in blocks[a]['edges']:
        if t in sl:
            indeg[t] -= 1
            if indeg[t] == 0:
                q.append(t)
assert len(topo) == len(sl), 'cycle in slice'

cond = [a for a in topo if blocks[a]['kind'] == 'COND']
vidx = {b: i for i, b in enumerate(cond)}
nv = len(cond)

# BDD manager
nodes = [None, None]; unique = {}; memo = {}
def mk(v, lo, hi):
    if lo == hi: return lo
    key = (v, lo, hi); n = unique.get(key)
    if n is None:
        n = len(nodes); nodes.append(key); unique[key] = n
    return n
def var(v): return mk(v, 0, 1)
def neg(n):
    if n == 0: return 1
    if n == 1: return 0
    key = ('not', n)
    if key in memo: return memo[key]
    v, lo, hi = nodes[n]; r = mk(v, neg(lo), neg(hi)); memo[key] = r; return r
def AND(u, v):
    if u == 0 or v == 0: return 0
    if u == 1: return v
    if v == 1: return u
    if u == v: return u
    if u > v: u, v = v, u
    key = ('and', u, v)
    if key in memo: return memo[key]
    hu = nodes[u][0] if u > 1 else 10**9
    hv = nodes[v][0] if v > 1 else 10**9
    vt = min(hu, hv)
    u0, u1 = (nodes[u][1], nodes[u][2]) if hu == vt else (u, u)
    v0, v1 = (nodes[v][1], nodes[v][2]) if hv == vt else (v, v)
    r = mk(vt, AND(u0, v0), AND(u1, v1)); memo[key] = r; return r
def OR(u, v):
    if u == 1 or v == 1: return 1
    if u == 0: return v
    if v == 0: return u
    if u == v: return u
    if u > v: u, v = v, u
    key = ('or', u, v)
    if key in memo: return memo[key]
    hu = nodes[u][0] if u > 1 else 10**9
    hv = nodes[v][0] if v > 1 else 10**9
    vt = min(hu, hv)
    u0, u1 = (nodes[u][1], nodes[u][2]) if hu == vt else (u, u)
    v0, v1 = (nodes[v][1], nodes[v][2]) if hv == vt else (v, v)
    r = mk(vt, OR(u0, v0), OR(u1, v1)); memo[key] = r; return r

vt = [var(i) for i in range(nv)]
reachb = {ENTRY: 1}
for a in topo:
    r = reachb.get(a, 0)
    if r == 0: continue
    for k, t in blocks[a]['edges']:
        if t not in sl: continue
        if blocks[a]['kind'] == 'COND':
            e = AND(r, vt[vidx[a]]) if k == 'taken' else AND(r, neg(vt[vidx[a]]))
        else:
            e = r
        reachb[t] = OR(reachb.get(t, 0), e)
root = reachb[TARGET]

def count_paths(n, memo={}):
    if n == 1: return 1
    if n == 0: return 0
    if n in memo: return memo[n]
    v, lo, hi = nodes[n]; memo[n] = count_paths(lo) + count_paths(hi); return memo[n]

print(f'CFG blocks {len(blocks)}; slice {len(sl)}; conditional nodes in slice {nv}; slice acyclic')
print(f'exact number of simple branch-outcome paths entry->{TARGET:#x}: {count_paths(root)}')

# Dominance: target not reachable when DOM_CHECK is removed.
def reach_excluding(start, banned):
    seen, st = set(), [start]
    while st:
        x = st.pop()
        if x in seen or x not in blocks or x == banned:
            continue
        seen.add(x)
        st.extend(t for k, t in blocks[x]['edges'])
    return seen
print(f'{DOM_CHECK:#x} dominates {TARGET:#x}: {TARGET not in reach_excluding(ENTRY, DOM_CHECK)} (target unreachable when block removed)')

# Forced branch outcomes on all target paths.
forced_t = []; forced_f = []
for b in cond:
    v = vt[vidx[b]]
    if AND(root, neg(v)) == 0:
        forced_t.append(b)
    elif AND(root, v) == 0:
        forced_f.append(b)
print(f'forced TAKEN branches on all target paths ({len(forced_t)}):')
for b in forced_t:
    print(f'  {b:#x}: {blocks[b]["rest"]}')
print(f'forced FALL branches on all target paths ({len(forced_f)}):')
for b in forced_f:
    print(f'  {b:#x}: {blocks[b]["rest"]}')
