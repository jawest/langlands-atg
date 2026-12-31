#!/usr/bin/env python3
"""Import closure (within a Lean source tree) of the given modules.

Usage: python3 -I scripts/closure.py <gln-root> <Module.Name>... [--list]
Prints `<k> modules <l> lines`; with --list also the module names.
"""
import os, re, sys
args = [a for a in sys.argv[1:] if a != '--list']
root, mods = args[0], args[1:]
seen, stack = set(), list(mods)
while stack:
    m = stack.pop()
    if m in seen:
        continue
    p = os.path.join(root, *m.split('.')) + '.lean'
    if not os.path.exists(p):
        continue
    seen.add(m)
    for line in open(p, encoding='utf-8'):
        mm = re.match(r'\s*import\s+(.*)', line)
        if mm:
            stack.extend(mm.group(1).split())
lines = sum(sum(1 for _ in open(os.path.join(root, *m.split('.')) + '.lean', encoding='utf-8')) for m in seen)
print(len(seen), 'modules', lines, 'lines')
if '--list' in sys.argv:
    print('\n'.join(sorted(seen)))
