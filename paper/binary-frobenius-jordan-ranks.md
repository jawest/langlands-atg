# Two independent Jordan blocks at every higher binary first detection

All groups and operators below are algebraic or linear. Arithmetic descent is outside the assertion.

## Result

Let $k$ have characteristic two. Put $L=2^e$, $m=L+2$, $q=1+L$ and $n\ge m$. Take the regular block $Nv_i=v_{i-1}$ for $1\le i<n$ with $Nv_0=0$. On
$$
 I_n(m)=(\Gamma^m W_n)^{U_n},\qquad
 \Gamma^m W_n=(W_n^{\otimes m})^{\mathfrak S_m},\qquad
 U_n=1+\sum_{i=1}^{n-1} t_iN^i ,
$$
use the full algebraic group with independent parameters. For $\Phi(1+N)\Phi^{-1}=(1+N)^q$ write $A_q$ for its induced action divided by $\lambda^m$, where $\lambda$ is its eigenvalue on $\ker N$.

**Theorem.** For every $e\ge2$ the difference $A_q-1$ is square-zero and has rank at least two. There are two explicit independent Jordan pairs. Their weight drops are
$$
 m\longrightarrow 3,\qquad
 \frac{L(L+1)}2\longrightarrow\frac{L(L-1)}2.
$$
In particular the smallest higher case, $q=5$, already disproves full rank one. The full stable results of exact elimination are as follows. The first line is the lower-level control.

| $e$ | $m$ | $\dim I_n(m)$ | $\operatorname{rank}(A_q-1)$ | size-two blocks | singletons |
|---:|---:|---:|---:|---:|---:|
|1|4|5|1|1|3|
|2|6|10|2|2|6|
|3|10|52|10|10|32|

A two-step linear recurrence below gives the total rank from weight spaces for all $e\ge2$. It requires the quotient maps in each weight. The table does not predict a closed numerical formula for higher $e$.

## The fixed-space model

Use the [coinvariant model](https://github.com/jawest/langlands-atg/blob/cfba8d37f49795f976dc585ad93464ebfc22cfa6/paper/monodromy-coinvariant-model.md) and [substitution formula](https://github.com/jawest/langlands-atg/blob/d0606f455a140a799931b2bb4fe03cd9cb904f1c/paper/monodromy-frobenius-substitution.md). In stable rank put
$$
 C=k[x_1,\ldots,x_m]/(e_1,\ldots,e_m),\qquad
 B=C_{\mathfrak S_m},
$$
where $e_j$ are elementary symmetric polynomials. Each $x_i^m=0$ by evaluating $\prod_j(T+x_j)=T^m$ at $T=x_i$. Thus $x_i^n=0$ is redundant. The second quotient takes **linear** permutation classes. All products are formed before taking those classes. We have $I_n(m)=B^*$ and $A_q=(\sigma^{-1})^*$ with
$$
 \sigma(x_i)=(1+x_i)^q-1=x_i+x_i^L+x_i^{L+1}.
$$
The weight of a divided tensor is its sum of Jordan indices. An orbit sum $E(\alpha)$ of distinct words with index multiset $\alpha$ pairs with the monomial class of the same exponent multiset. A linear combination descends as a functional on $B$ precisely when it is fixed by $U_n$. This follows by the top-coefficient pairing in the truncated tensor ring with $v_i=x^{n-1-i}$. In particular this uses no averaging in modular characteristic.

Since $q^2-1$ is divisible by $2L\ge m$, $\sigma^2=1$ in $C$. With $\Delta=\sigma-1$ we get $\Delta^2=0$ and $A_q-1=\Delta^*$. Hence the full rank is the number of size-two blocks. Throughout the proof of the two pairs take $L\ge4$. For any $r\ge2$, $\sigma(x_i^r)=x_i^r$. Indeed for $r=2$ use squaring, and for $r\ge3$ all changes are beyond truncation.

## A half of the two-variable relation

Write $M=m(m-1)/2$ and $R=M-(m-1)=L(L+1)/2$. In $C$ we have the relation
$$
 h_{m-1}(x_i,x_j)=\sum_{a=0}^{m-1} x_i^a x_j^{m-1-a}=0
 \quad(i\ne j).
$$
The inverse of $(1+t x_i)(1+t x_j)$ equals the product of the other $m-2$ factors, so its coefficient of $t^{m-1}$ vanishes.

Define
$$
 F=\sum_{i<j}\sum_{a=0}^{m/2-1} x_i^a x_j^{m-1-a}\in C .
$$
The odd integer $m-1$ has no middle exponent pair. Interchanging the order of a given pair in this sum changes its summand by exactly $h_{m-1}(x_i,x_j)$. Thus $F$ is permutation-invariant **in the ring $C$**. Its chosen polynomial representative need not be symmetric.

Let $\tau$ take value one on monomials whose exponents are a permutation of $0,1,\ldots,m-1$, and zero otherwise. It descends to $C$ and is permutation-invariant. Indeed, in degree $M$ the sum of all permutations of a polynomial equals its $\tau$ value times the Vandermonde in characteristic two. Repeated exponents give even multiplicity and distinct exponents of sum $M$ give the staircase. In degree below $M$ every monomial has a repeated exponent and the permutation sum is zero. Applying this to a lower-degree cofactor of a positive elementary multiplier proves descent in degree $M$, the only degree in question.

We have $\tau\sigma=\tau$. A new staircase term requires replacing one or more original exponents $1$. Exactly one $1$ must remain. Selecting that remaining position and assigning distinct new high exponents to all the others gives even multiplicity whenever there is a change. Equivalently the original repeated ones can be transposed freely in pairs of assignments with distinct outputs.

Now $w_1(f)=\tau(Ff)$ is a functional on $B$ supported in degree $R$. Because $\sigma^2=1$,
$$
 w_1\Delta(f)=\tau((\sigma F-F)f).
$$
Only the term $a=1$ in each half-sum can change. The change is
$$
 \sigma F-F
 =\sum_{i<j} x_i^L x_j^L+\sum_{i<j} x_i^{L+1}x_j^L
 =\sum_{i<j} x_i^{L+1}x_j^L \quad\text{in } C.
$$
The discarded sum is $e_2^L$. To complete a monomial in the last sum to the staircase, both selected positions of $f$ must be zero. Increasing the exponent $L$ to $L+1$ would repeat the top. The other positions must have exponents $0,1,\ldots,L-1$ in some order. The input therefore has exactly three zeros, and each of the $\binom32=3$ choices of the selected pair contributes once. Hence
$$
 w_1\Delta=v_1=E(0,0,0,1,2,\ldots,L-1).
$$
This is an exact equality on all weights. In particular $v_1\ne0$ and $v_1\Delta=0$.

## The lower pair and independence

For completeness let $w_0$ be the sum of evaluations at all points with two zeros and $L$ ones, applied only to degree $m$. The value on a monomial there is $\binom{b_0}{2}$ modulo two where $b_0$ counts zero exponents. The elementary generating polynomial at every such point is $1+t^L$, so only $e_L$ times a quadratic needs testing. The two quadratic types give sums $\binom{L+1}{2}$ and $\binom L2$, both even. Thus $w_0$ descends. Its only possible changed inputs in output degree $m$ are weight two via the $L+1$ replacement or weight three via the $L$ replacement, since $2L>m$. Two ones give equal cancelling terms. On weight three the type $(2,1)$ gives $\binom L2=0$ and three ones give $3\binom{L-1}{2}=1$ modulo two. Therefore
$$
 w_0\Delta=v_0=E(0^{m-3},1,1,1).
$$
The images $v_0,v_1$ have different weights since $L(L-1)/2>3$. Applying $\Delta^*$ to a putative linear relation among the four vectors gives independence, including at $L=4$ where $w_0$ and $v_1$ have the same weight. This proves the all-level lower bound. Both pairs can be extended to a Jordan basis by first extending their images to a basis of the image.

For $m=6$ the concrete pairs are written below with leading zeros omitted and each word padded back to length six.
$$
 \begin{aligned}
 E(114)+E(123)+E(222)+E(1113)+E(1122)&\longmapsto E(111),\\
 E(145)+E(235)+E(1234)+E(11125)+E(11134)+E(12223)&\longmapsto E(123).
 \end{aligned}
$$
The arrows here are $A_5-1$.

## Two adjacent output weights and an exact rank recurrence

Repeated exponents $a\ge m/2$ give a zero class in $B$. To see this, multiply the displayed $h_{m-1}$ relation by $x_j^{2a-(m-1)}$ and any monomial in the other positions. After truncation the surviving pairs of exponents are symmetric about $(a,a)$. All except the middle pair cancel in permutation classes.

Consequently only single replacements matter in $\Delta$ on $B$. Multiple replacements either repeat a high exponent or introduce one each of $L,L+1$, in which latter case the two assignments cancel. For a monomial with $b_1$ ones, replace one $1$ by $L$ or $L+1$ and multiply both resulting classes by $b_1$ modulo two. If there are no ones use zero. Write the two maps as
$$
 J_d:B_d\to B_{d+L-1},\qquad K_d:B_d\to B_{d+L}.
$$
These maps are well-defined as the two homogeneous components of $\Delta$ on degree $d$. 

Set $P_{-1}=0$. In order of increasing $d$ use
$$
 G_d=P_{d-1}+J_d B_d,\qquad
 P_d=K_d\big(J_d^{-1}(P_{d-1})\big).
$$
Then
$$
 \operatorname{rank} (A_q-1)=\sum_{d=0}^{m(m-1)+1}\dim G_d ,
$$
where spaces beyond the available weights are zero. Indeed, modulo all already processed output weights, the old columns that cancel in those weights can leave only $P_{d-1}$ at the current output weight $d+L-1$. Adding the degree-$d$ columns therefore contributes $\dim G_d$ to the rank of the projection through that output weight. The condition to cancel there is exactly $J_dx\in P_{d-1}$, leaving $K_dx$ at the next weight. This proves the recurrence by induction, including the final zero-input step. It uses only consecutive weight spaces and their linear maps.

## Exact small ranks

The accompanying replay eliminates the classes of all $e_h x^\alpha$ in each weight, after taking the linear permutation quotient of truncated monomials. For multiplicity $b$ of an exponent, incrementing $j$ of those slots has coefficient $\binom bj$ modulo two. These rows span all relations because the $e_h$ generate the ideal and their symmetry permits sorting the multiplier. There are $\binom{2m-1}m$ sorted monomials before elimination.

For $m=6$ the resulting ten free classes in replay order are
$$
 1_{\rm const},[1],[111],[113],[114],[115],[123],[125],[145],[12345].
$$
The only nonzero substitution-difference columns are
$$
 [111]\longmapsto[114]+[115],\qquad [123]\longmapsto[145].
$$
In particular three component ranks equal one, at $(3,6),(3,7),(6,10)$, while the whole rank is two. At $m=10$ there are fifteen nonzero component ranks, each one, and the recurrence contributes one at each output weight
$$
 10,14,19,20,21,24,25,27,29,36 .
$$
Thus the full rank is ten. At $m=4$ the lone nonzero column is $[1]\mapsto[2]+[3]$. This control uses direct substitution without the $L\ge4$ simplification.

Save the code below as `binary-jordan-higher-weights.py` and run `python3 binary-jordan-higher-weights.py` with Python 3.9+ and assertions enabled. The replay uses only the standard library. It checks full polynomial substitution on all free columns, square-zero, and the normal forms of every input against the two-weight formula for $m=6,10$. It also performs direct orbit-sum action checks for both pairs in the reversed Jordan basis, using the whole polynomial curve $1+tN$ by homogeneity and the explicit conjugator $x\mapsto(1+x)^q-1$ at rank $m$. The finite computations establish the displayed small ranks. The half-pair proof and recurrence apply in all the stated levels.

A separate direct orbit-sum check verified both degree-six Jordan-pair displacements under the normalized transvection.

```python
#!/usr/bin/env python3
"""Full binary Jordan ranks and two uniform witnesses. Exact private replay, Python 3.9+ stdlib.
Run with assertions enabled. No symbolic algebra or external data required.
"""
from itertools import combinations_with_replacement, groupby, product
from math import comb
from collections import defaultdict
from functools import lru_cache

if not __debug__:
    raise SystemExit("Enable assertions for replay.")


def parts(m, n, cap):
    # Nondecreasing exponents, polynomial degree through cap.
    def rec(a, left, deg):
        if left == 0:
            yield ()
            return
        for i in range(a, min(n - 1, deg // left) + 1):
            for b in rec(i, left - 1, deg - i):
                yield (i,) + b
    return rec(0, m, cap)


def elem(f, n, upto):
    # All e_h * f before taking permutation classes. Choose how many
    # positions to increment per equal-exponent group, with multiplicity.
    choices = []
    for a, group in groupby(f):
        b = len(list(group))
        choices.append([(j, (a,) * (b-j) + (a+1,) * j)
                        for j in range(min(b, upto) + 1)
                        if (a+1 < n or j == 0) and comb(b, j) % 2])
    for p in product(*choices):
        h = sum(j for j, _ in p)
        if 1 <= h <= upto:
            yield h, sum((u for _, u in p), ())


@lru_cache(None)
def subst1(i, q, n):
    # Direct binomial expansion and multiplication over F2.
    terms = [a for a in range(1, min(n, q+1)) if comb(q, a) % 2]
    v = {0}
    for _ in range(i):
        w = set()
        for j in v:
            for a in terms:
                if j + a < n:
                    w ^= {j+a}
        v = w
    return tuple(v)


def diff(f, q, n, cap):
    choices = [subst1(i, q, n) for i in f]
    if sum(f) > cap:
        return set()
    assert all(min(w) == i for i, w in zip(f, choices))
    if not any(sum(f) + j-i <= cap for i, w in zip(f, choices) for j in w if j != i):
        return set()
    terms = {f}
    for g in product(*choices):
        if sum(g) <= cap:
            terms ^= {tuple(sorted(g))}
    return terms


def reduce2(a, piv):
    while a and (j := a.bit_length()-1) in piv:
        a ^= piv[j]
    return a


class Quotient:
    def __init__(self, m, n, cap=None):
        self.n = n
        self.m = m
        self.cap = m*(n-1) if cap is None else cap
        self.idx = {}
        self.piv = defaultdict(dict)
        counts = defaultdict(int)
        for f in parts(m, n, self.cap):
            d = sum(f)
            self.idx[f] = 1 << counts[d]
            counts[d] += 1
        for f in self.idx:
            d = sum(f)
            if d == self.cap:
                continue
            rows = defaultdict(int)
            for h, g in elem(f, n, min(m, self.cap-d)):
                rows[d+h] ^= self.idx[g]
            for r, a in rows.items():
                p = self.piv[r]
                b = reduce2(a, p)
                if b:
                    p[b.bit_length()-1] = b
        self.dim = len(self.idx) - sum(map(len, self.piv.values()))


    def normal(self, v):
        by = defaultdict(int)
        for g in v:
            by[sum(g)] ^= self.idx[g]
        s = 0
        for r,a in by.items():
            p = self.piv[r]
            while a:
                a = reduce2(a,p)
                if not a: break
                j = a.bit_length()-1
                s ^= self.code[(r,j)]
                a ^= 1<<j
        return s

    def compute(self):
        self.base = [f for f,u in self.idx.items() if u.bit_length()-1 not in self.piv[sum(f)]]
        self.code = {(sum(f),self.idx[f].bit_length()-1):1<<j for j,f in enumerate(self.base)}
        assert len(self.code)==self.dim
        mat = [self.normal(diff(f,self.m-1,self.n,self.cap)) for f in self.base]
        return mat


def lin(mat,s):
    u=0
    while s:
        bit = s & -s
        u ^= mat[bit.bit_length()-1]
        s ^= bit
    return u


def rank(mat):
    piv = {}
    for a in mat:
        u = reduce2(a,piv)
        if u: piv[u.bit_length()-1]=u
    return len(piv)


def names(f):
    return ''.join(map(str,f)).lstrip('0') or 'empty'


def act(support, matrix):
    # Matrix columns have 0/1 entries, each given as a tuple of row labels.
    # E(f) sums distinct words. Each homogeneous input block gives
    # each output multiset once. Shuffling different blocks contributes
    # the binomial overlap factors for an individual output word.
    out = set()
    for f in support:
        opts = [combinations_with_replacement(matrix[i], len(list(group)))
                for i, group in groupby(f)]
        for groups in product(*opts):
            mult = defaultdict(int)
            valid = True
            for z in groups:
                for j, equal in groupby(z):
                    a = len(list(equal))
                    if comb(mult[j]+a, a) % 2 == 0:
                        valid = False
                        break
                    mult[j] += a
                if not valid:
                    break
            if valid:
                out ^= {tuple(sorted(sum(groups, ())))}
    return out



def top_pair(f):
    # Coefficient tau(F f) by the signed half-pair formula.
    m = len(f)
    if sum(f) != (m-1)*(m-2)//2:
        return 0
    val = 0
    for i in range(m):
        for j in range(i+1,m):
            for a in range(m//2):
                y = list(f)
                y[i] += a
                y[j] += m-1-a
                val ^= (sorted(y) == list(range(m)))
    return val


def direct_pairs(Q):
    m = Q.m
    w0 = {g for g in Q.idx if sum(g)==m and comb(g.count(0),2)%2}
    w1 = {g for g in Q.idx if top_pair(g)}
    v0 = {(0,)*(m-3)+(1,1,1)}
    v1 = {(0,0,0)+tuple(range(1,m-2))}
    assert len({sum(next(iter(v))) for v in (w0,w1,v0,v1)})>=3
    if m==6:
        assert set(map(names,w1)) == {'145','235','1234','11125','11134','12223'}
        assert set(map(names,w0)) == {'114','123','222','1113','1122'}
    # Use actual n=m reversed Jordan coordinates, no quotient elimination.
    # Homogeneous input means weight drop equals parameter degree for the curve.
    curve = [(0,)]+[(i-1,i) for i in range(1,m)]
    phi = [tuple(sorted(m-1-j for j in subst1(m-1-i,m-1,m))) for i in range(m)]
    for w, v in [(w0,v0),(w1,v1)]:
        assert act(w,curve)==w and act(v,curve)==v
        assert act(w,phi)==w^v and act(v,phi)==v
        print('   direct Jordan pair, supports',len(w),len(v),
              'weight',sum(next(iter(w))),'->',sum(next(iter(v))))


def shifts(Q, f):
    # Compressed single-replacement formula on permutation classes.
    if f.count(1)%2==0:
        return 0,0
    u = list(f)
    u.remove(1)
    return tuple(Q.normal([tuple(sorted(u+[j]))]) for j in [Q.m-2,Q.m-1])


def band_rank(Q):
    blocks = defaultdict(list)
    for f in Q.base:
        blocks[sum(f)].append(shifts(Q,f))
    carry = []
    total = 0
    for d in range(max(blocks)+2):
        piv = {}
        nxt = []
        for a,c in [(p,0) for p in carry]+blocks[d]:
            while a:
                j = a.bit_length()-1
                if j not in piv:
                    piv[j] = a,c
                    break
                x,y = piv[j]
                a ^= x
                c ^= y
            if not a and c:
                nxt.append(c)
        if piv:
            print('   output weight',d+Q.m-3,'gain',len(piv))
        total += len(piv)
        carry = nxt
    assert not carry
    return total


def check(m,expected_dim,expected_rank):
    Q=Quotient(m,m)
    assert len(Q.idx)==comb(2*m-1,m)
    mat=Q.compute()  # direct polynomial substitution on each free column
    r = rank(mat)
    assert (Q.dim,r)==(expected_dim,expected_rank)
    assert not any(lin(mat,v) for v in mat)
    print('m',m,'classes before elementary relations',len(Q.idx),
          'dimension',Q.dim,'rank',r,'singletons',Q.dim-2*r)
    arrows = {}
    component = defaultdict(list)
    for f,s in zip(Q.base,mat):
        if s:
            arrows[names(f)]=[names(g) for i,g in enumerate(Q.base) if s>>i&1]
        for w in {sum(g) for i,g in enumerate(Q.base) if s>>i&1}:
            mask = sum(1<<i for i,g in enumerate(Q.base) if sum(g)==w)
            component[sum(f),w].append(s&mask)
    print('   component ranks',sorted((k,rank(b)) for k,b in component.items()))
    print('   nonzero columns',arrows)
    if m==6:
        assert list(map(names,Q.base))==['empty','1','111','113','114','115',
                                          '123','125','145','12345']
        assert arrows=={'111':['114','115'],'123':['145']}
    # Verify all monomial classes, not only a choice of representatives.
    for f in Q.idx:
        s = lin(mat,Q.normal([f]))
        if m>=6:
            a,c = shifts(Q,f)
            assert s == a^c
        if m<=6:
            assert s==Q.normal(diff(f,m-1,m,Q.cap))
    if m>=6:
        assert band_rank(Q)==r
        direct_pairs(Q)


if __name__ == '__main__':
    check(4,5,1)
    check(6,10,2)
    check(10,52,10)
    print('all exact checks passed')
```
