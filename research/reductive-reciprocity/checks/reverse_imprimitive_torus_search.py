# Nonsplit single-factor family: Ĥ = (SL2 x T^)/<(-1, L(lambda0))>, T^ = G_m^{V4}/G_m.
# Q = C2^r elementary abelian; p: Q ->> V4 (action on T^); b: Q ->> V4' = projective V4 in PGL2.
# Test A_w == Sha + delta(S_beta) in H^1(Q, T^). Companion search for REVERSE-IMPRIMITIVE-EXISTENCE.md §7.
# Usage: python3 reverse_imprimitive_torus_search.py 3   (about 2.5 hours; result recorded in the note:
#   126 configurations, no mismatch; classes (|H1|,|Sha|,|delta S|,|Sha+delta S|,|A_w|) in
#   {(8,2,2,2,2), (8,2,2,4,4), (8,2,4,4,4)}; the first type is the Q8-style overcount Sha in delta(S)).
import itertools, sys
r=int(sys.argv[1]) if len(sys.argv)>1 else 3
M=2**r      # |Q| kills H^1(Q,T^); cocycles with values in T^[M] represent all classes
V=[0,1,2,3]
def norm(t,m): return tuple((x-t[0])%m for x in t)
def act(v,t): return tuple(t[x^v] for x in V)
def add(a,b,m): return norm(tuple(x+y for x,y in zip(a,b)),m)
def sub(a,b,m): return norm(tuple(x-y for x,y in zip(a,b)),m)
def up(t,k): return tuple(x*k for x in t)
Q=list(range(2**r))
def lin_maps():
    # surjective linear maps F2^r -> F2^2 given by images of basis vectors
    res=[]
    for imgs in itertools.product(range(4),repeat=r):
        if len({eval_lin(q,imgs) for q in Q})==4: res.append(imgs)
    return res
def eval_lin(q,imgs):
    v=0
    for i in range(r):
        if (q>>i)&1: v^=imgs[i]
    return v
TM=[norm((0,)+t,M) for t in itertools.product(range(M),repeat=3)]
T2M=[norm((0,)+t,2*M) for t in itertools.product(range(2*M),repeat=3)]
zero=norm((0,)*4,M); zero2=norm((0,)*4,2*M)
def L(ch,m): return norm(tuple((m//2)*ch(x) for x in V),m)
chars=[lambda v:0, lambda v:v&1, lambda v:(v>>1)&1, lambda v:(v&1)^((v>>1)&1)]
maps=lin_maps()
# p is fixed as projection to the first two coordinates (all surjections are equivalent under GL_r(F2))
p_imgs=tuple([1,2]+[0]*(r-2))
results=set(); count=0; bad=0
for b_imgs in maps:
  for l0 in (1,2,3):
    lam0=chars[l0]
    P=lambda q: eval_lin(q,p_imgs); B=lambda q: eval_lin(q,b_imgs)
    # cocycles: values on basis e_i with (1+g_i)c_i=0 and (1-g_j)c_i=(1-g_i)c_j
    gens=[1<<i for i in range(r)]
    cand=[[c for c in TM if add(c,act(P(g),c),M)==zero] for g in gens]
    Z=[]
    def rec(i,chosen):
        if i==r:
            Z.append(list(chosen)); return
        for c in cand[i]:
            ok=True
            for j in range(i):
                lhs=add(chosen[j],act(P(gens[j]),c),M)   # c(e_j e_i) = c_j + e_j c_i
                rhs=add(c,act(P(gens[i]),chosen[j]),M)
                if lhs!=rhs: ok=False;break
            if ok: rec(i+1,chosen+[c])
    rec(0,[])
    def full(cs):
        c={0:zero}
        # build by increasing q: c(e_i + rest) = c_i + e_i c(rest)
        for q in range(1,2**r):
            i=(q&-q).bit_length()-1; rest=q^(1<<i)
            c[q]=add(cs[i],act(P(1<<i),c[rest]),M)
        return c
    cocs=[full(cs) for cs in Z]
    # coboundaries in T^[2M]
    Bset=set(tuple(sub(act(P(q),t),t,2*M) for q in Q) for t in T2M)
    def key(c):
        return min(tuple(add(up(c[q],2),bb[k],2*M) for k,q in enumerate(Q)) for bb in Bset)
    classes={}
    for c in cocs:
        classes.setdefault(key(c),c)
    # image sets (1-g)T^ in T^[2M] for each action element
    img={v:set(sub(act(v,t),t,2*M) for t in T2M) for v in V}
    L0=L(lam0,2*M)
    def in_A(c):
        for q in Q[1:]:
            x=up(c[q],2)
            if x in img[P(q)]: continue
            if B(q)!=0 and sub(x,L0,2*M) in img[P(q)]: continue
            return False
        return True
    def in_Sha(c):
        return all(up(c[q],2) in img[P(q)] for q in Q[1:])
    # delta(S): for y in projective V4 (nonzero y), eps_y(q) = 1 iff B(q) not in {0,y}
    deltas=[]
    for y in (1,2,3):
        d={q:(L(lam0,M) if B(q) not in (0,y) else zero) for q in Q}
        deltas.append(key(d))
    deltas.append(key({q:zero for q in Q}))
    Akeys={k for k,c in classes.items() if in_A(c)}
    Shakeys={k for k,c in classes.items() if in_Sha(c)}
    # sum Sha + delta: add representatives
    def addc(k1,k2):
        c1=dict(zip(Q,k1)); c2=dict(zip(Q,k2))
        # keys are 2M-valued; recompute key via adding then minimizing
        s={q:add(c1[q],c2[q],2*M) for q in Q}
        return min(tuple(add(s[q],bb[k],2*M) for k,q in enumerate(Q)) for bb in Bset)
    SD={addc(a,d) for a in Shakeys for d in deltas}
    count+=1
    rec_=(len(classes),len(Shakeys),len(set(deltas)),len(SD),len(Akeys),Akeys==SD)
    results.add(rec_)
    if Akeys!=SD: bad+=1; print('MISMATCH b',b_imgs,'lam0',l0,rec_,flush=True)
print('r',r,'configs',count,'mismatches',bad)
for x in sorted(results): print(' |H1|,|Sha|,|delta(S)|,|Sha+delta|,|A_w|,equal:',x)
