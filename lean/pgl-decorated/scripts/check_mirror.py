#!/usr/bin/env python3
"""Textual faithfulness check of PGLDecorated/Mirror.lean against pinned gln 9924a35.

Usage: python3 -I scripts/check_mirror.py <gln-root> <Mirror.lean>

For every mirrored declaration, extract the upstream declaration body (from its `def`/`structure`
keyword, or for structure fields from the field name, up to the next declaration/field), normalize
whitespace, and compare with the mirror's body.  Structure fields `f (binders) : T` are compared
with the mirror `def F : Prop := ∀ (binders), T`.  Exit code 0 iff every comparison matches.
"""
import re, sys

GLN, MIRROR = sys.argv[1], sys.argv[2]

def norm(s):
    s = re.sub(r'--[^\n]*', '', s)
    return re.sub(r'\s+', ' ', s).strip()

def block(text, start_pat, stop_pats):
    m = re.search(start_pat, text, re.M)
    if not m:
        raise SystemExit(f'pattern not found: {start_pat}')
    rest = text[m.start():]
    lines = rest.split('\n')
    out = [lines[0]]
    for ln in lines[1:]:
        if any(re.match(p, ln) for p in stop_pats):
            break
        out.append(ln)
    return '\n'.join(out)

TOP = [r'^\S', r'^\s*$', r'^/--']          # a top-level decl ends at an unindented line / blank / docstring
FIELD = [r'^  [a-z]\w* ?[:(]', r'^\S', r'^\s*$']  # a field ends at the next field

def strip_head(s, kw, name):
    # remove "def Name" / "structure Name" keyword+name, keep binders and body
    return norm(re.sub(rf'^\s*{kw}\s+{re.escape(name)}', '', s, count=1))

def field_as_prop(s, name):
    s = norm(s)
    s = re.sub(rf'^{re.escape(name)}\s*', '', s)
    if s.startswith(':'):
        return norm(s[1:])
    depth = 0
    for i, ch in enumerate(s):
        depth += ch in '([{⟨'
        depth -= ch in ')]}⟩'
        if depth == 0 and s.startswith(' : ', i):
            return norm(f'∀ {s[:i]}, {s[i + 3:]}')
    raise SystemExit(f'no top-level colon in field {name}')

up = lambda f: open(f'{GLN}/{f}', encoding='utf-8').read()
mir = open(MIRROR, encoding='utf-8').read()

checks = []
def decl(upfile, kw, name, mname=None):
    mname = mname or name
    u = strip_head(block(up(upfile), rf'^{kw} {re.escape(name)}\b', TOP), kw, name)
    m = strip_head(block(mir, rf'^{kw} {re.escape(mname)}\b', TOP), kw, mname)
    checks.append((f'{kw} {name}', u == m, u, m))

def field(upfile, struct, fname, mname):
    t = up(upfile)
    s = t[t.index(f'structure {struct}'):]
    u = field_as_prop(block(s, rf'^  {fname}\b', FIELD), fname)
    m = norm(re.sub(rf'^def {mname} : Prop :=', '', norm(block(mir, rf'^def {mname}\b', TOP))))
    checks.append((f'{struct}.{fname}', u == m, u, m))

def sfield(upfile, struct, fname, mstruct):
    t = up(upfile)
    u = norm(block(t[t.index(f'structure {struct}'):], rf'^  {fname}\b', FIELD))
    m = norm(block(mir[mir.index(f'structure {mstruct}'):], rf'^  {fname}\b', FIELD))
    checks.append((f'{struct}.{fname} (structure field)', u == m, u, m))

ANF = 'Results/Clauses/AutomorphicForms/AbstractNumberField/Statement.lean'
ADIC = 'Results/Clauses/NumberFields/ReciprocityModels/AdicStatement.lean'
ISUM = 'Results/Clauses/GaloisRepresentations/IsobaricSums/Defs.lean'
WD = 'Results/AllFields/WeilDeligne/Statement.lean'
GS = 'Results/AllFields/NonSemisimple/Statement.lean'
HW = 'Results/Clauses/NumberFields/HasseWeilTransport/Statement.lean'

decl(ANF, 'def', 'Isobaric')
decl(ADIC, 'def', 'Algebraic')
decl(ADIC, 'def', 'Matching')
decl(ISUM, 'def', 'IsSemisimple')
decl(ISUM, 'def', 'IsIrreducible')
for f in ['galois', 'automorphic', 'form_unique', 'representation_unique', 'cuspidal']:
    sfield(ADIC, 'AdicReciprocity', f, 'AdicReciprocity')
decl(WD, 'structure', 'WeilDeligne')
for n in ['WeilDeligne.IsoOver', 'WeilDeligne.IsoAfter', 'WeilDeligne.Semisimplifies', 'IsGrothendieck',
          'IsFontaineAlong', 'IsFontaine', 'IsWeilDeligne', 'IsRestriction', 'IsWeilDeligneAt']:
    decl(WD, 'def', n)
decl(WD, 'structure', 'IsLocalGaloisReading')
decl(GS, 'def', 'IsFamilyOfRep')
for f, m in [('own', 'OwnClause'), ('isobaric', 'IsobaricClause'), ('constituents', 'ConstituentsClause'),
             ('monodromy', 'MonodromyClause'), ('agree', 'AgreeClause')]:
    field(GS, 'IsAutomorphic', f, m)

# Gs.Automorphy vs GsClauses: identical except `IsAutomorphic rec ι ρ ψ` ↦ `Clauses rec ι ρ ψ`
u = strip_head(block(up(GS), r'^def Automorphy\b', TOP), 'def', 'Automorphy').replace('IsAutomorphic rec ι ρ ψ', 'Clauses rec ι ρ ψ')
m = strip_head(block(mir, r'^def GsClauses\b', TOP), 'def', 'GsClauses')
checks.append(('Gs.Automorphy ↦ GsClauses (IsAutomorphic ↦ Clauses)', u == m, u, m))

# Field.GeometricRepresentations, first conjunct
u = strip_head(block(up(HW), r'^def GeometricRepresentations\b', TOP), 'def', 'GeometricRepresentations')
u = u.replace(' ∧ (IsIrreducible ρ → ∃ w, IsPure ι ρ w)', '')
m = strip_head(block(mir, r'^def GeometricRepresentationsIsobaric\b', TOP), 'def', 'GeometricRepresentationsIsobaric')
checks.append(('Field.GeometricRepresentations (first conjunct)', u == m, u, m))

ok = True
for name, good, u, m in checks:
    print(('OK   ' if good else 'DIFF ') + name)
    if not good:
        ok = False
        print('  upstream:', u)
        print('  mirror  :', m)
print(f'{sum(c[1] for c in checks)}/{len(checks)} declarations match')
sys.exit(0 if ok else 1)
