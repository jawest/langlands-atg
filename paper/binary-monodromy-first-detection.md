# First detection of binary normalized monodromy in divided powers

The field has characteristic two. This concerns the normalized linear action for a single regular Jordan block and the full algebraic unipotent centralizer. No arithmetic descent or sheaf identification is used.

## Theorem

Put $L=2^e$ with $e\ge1$. Write $W_n$ for the rank-$n$ block $Nv_i=v_{i-1}$, $Nv_0=0$, and $U_n=1+\sum_{i=1}^{n-1}t_iN^i$. On
$$
 I_n(m)=(\Gamma^m W_n)^{U_n},\qquad
 \Gamma^m W_n=(W_n^{\otimes m})^{\mathfrak S_m},
$$
write $A_q$ for the action of a conjugator carrying $1+N$ to $(1+N)^q$, divided by the $m$-th power of its eigenvalue on $\ker N$. Take $q$ positive and odd.

* In stable rank $n\ge m$, **the first divided degree distinguishing $A_{1+L}$ from $A_1$ is $m=L+2$**.
* More sharply, for fixed rank $n\le L$ there is no detection at any degree. For every fixed $n\ge L+1$ the first degree is $L+2$.
* At this degree the action has a two-dimensional invariant subspace on which it is a nonidentity unipotent Jordan block. For $L\ge4$ the first change in the substitution, ordered by output polynomial degree, has rank one from weight $3$ to weight $L+2$. For $L=2$ it has rank one from weight $1$ to weight $2$. This describes the first change only.

For two distinct positive odd integers $q,q'$ the same detection thresholds for equality of operators hold with $e=v_2(q-q')$. Equality here uses the common block and its canonical normalization. This last assertion does not distinguish arbitrary operators up to independent similarity.

## The model and the order of the quotients

Use the [coinvariant model at cfba8d37](https://github.com/jawest/langlands-atg/blob/cfba8d37f49795f976dc585ad93464ebfc22cfa6/paper/monodromy-coinvariant-model.md) and [substitution at d0606f4](https://github.com/jawest/langlands-atg/blob/d0606f455a140a799931b2bb4fe03cd9cb904f1c/paper/monodromy-frobenius-substitution.md). Put
$$
 C_{m,n}=k[x_1,\dots,x_m]/(x_i^n,e_1,\dots,e_m),\qquad
 B_{m,n}=(C_{m,n})_{\mathfrak S_m}.
$$
Here $e_j$ denotes an elementary symmetric polynomial. Brackets $[f]$ denote the **linear** permutation class. Products in the proof are formed before this last quotient. In particular a positive homogeneous symmetric polynomial times any polynomial has zero class. All $p_h=\sum_i x_i^h$, $h>0$, may be used this way. Substituting $x_i$ into $\prod_j(T+x_j)=T^m$ gives $x_i^m=0$ in $C_{m,n}$ for $m>0$.

For clarity, $W_n=k[x]/x^n$ with $v_i=x^{n-1-i}$. Pair monomials by the coefficient of the product of all top powers in their product. The family $(1+tN)^{\otimes m}$ multiplies by $\sum e_jt^j$. Its simultaneous fixed vectors annihilate the ideal of the positive $e_j$ and hence are fixed under all of $U_n$, by symmetry of all nonconstant parameter coefficients. Taking permutation invariants on this dual identifies $I_n(m)=B_{m,n}^*$. The orbit sum $E(\alpha)$ of distinct words with index multiset $\alpha$ tests exactly the monomials with exponent multiset $\alpha$ before quotienting.

The cited substitution theorem gives $A_q=(\sigma_q^{-1})^*$, where $\sigma_q$ substitutes $(1+x_i)^q-1$ for each variable. Indeed substitution conjugates the block action and the adjoint correction for the top-coefficient pairing is a symmetric multiplier with constant term $1$ in characteristic two. Its positive part dies in $C_{m,n}$. The ambiguity in the conjugator cancels on the normalized fixed space. Thus it suffices to test substitution on $B_{m,n}$. In particular $A_1=1$.

## Odd-degree cancellation at the last letter

The following lemma needs no power-of-two condition.

**Lemma.** Let $m\ge3$ be odd. In $B_{m,n}$ a monomial with a marked exponent $m-1$ and an even number of exponents equal to $1$ is zero.

**Proof.** Write $f=x_1^{m-1}\prod_{i>1}x_i^{a_i}$ with $0\le a_i<m$. Let $b_0,b_1$ count zeros and ones among the unmarked exponents. If $b_0$ is even, take the product of $p_{m-1}$ with $\prod_{i>1}x_i^{a_i}$. All terms except those at zero exponents vanish by truncation, so $0=(b_0+1)[f]=[f]$. This part works for all $b_1$.

Suppose $b_0$ is odd and $b_1$ even. The set $J=\{i>1:a_i\ge2\}$ has odd size. For each $i\in J$ reset $a_i$ to $1$ in $f$, calling the result $f_i$. Expand
$$
 0=\sum_{i\in J}[p_{a_i-1} f_i].
$$
The summand raising the reset position gives $[f]$ once per $i$. Raising the marked exponent gives zero. Raising another position of exponent $1$ gives $[f]$ by permutation, with even multiplicity $b_1$ per $i$. Raising a zero leaves the marked top exponent and an even number of zeros, so its class is zero by the first case. Finally raising $j\in J$ distinct from $i$ gives exponents $1,a_i+a_j-1$ at those two positions. The term for $(j,i)$ has these swapped, so they cancel even when two original exponents agree. The odd number of diagonal terms proves $[f]=0$. $\square$

For $q=1+L$ the substitution is $x\mapsto x+x^L+x^{L+1}$. It is trivial whenever $n\le L$ or $m\le L$, including constants. At $m=L+1$ only exponents $1$ can change, to $m-1$. Two such replacements vanish already in the ring. Indeed
$$
 x_i^{m-1}=e_{m-1}(x_1,\ldots,\widehat{x_i},\ldots,x_m)=\prod_{j\ne i}x_j
$$
by eliminating $x_i$ from the elementary generating series, so $x_i^{m-1}x_j^{m-1}=0$ for $j\ne i$. The single replacements give identical classes. If their number is odd, each has an even number of ones left, and the lemma applies. This proves the lower bound.

## A functional at the detecting degree

Take $m=L+2$ and $n\ge L+1$. First suppose $L\ge4$. Define a functional $w$ supported in polynomial degree $m$ by
$$
 w(f)=\sum_{1\le i<j\le m} f(\mathbf{1}-\mathbf e_i-\mathbf e_j)
 \qquad(f\text{ homogeneous of degree }m),
$$
where $\mathbf e_i$ is a coordinate vector. Equivalently its value on a degree-$m$ monomial with $b_0$ zeros is $\binom{b_0}{2}$ reduced modulo two. These are evaluations of one homogeneous piece on the polynomial ring.

To see descent, each evaluation uses exactly $L$ ones. The value of $e_h$ there is $\binom Lh$, zero for positive $h$ except $h=L$. That remaining multiplier has a degree-two cofactor. For its two monomial types the evaluation sums are $\binom{L+1}{2}$ and $\binom L2$, both even. A degree-$m$ monomial divisible by $x_i^n$ uses at most two variables and at least one. The same counts give zero. The functional is symmetric and so descends to $B_{m,n}$.

Put $g=x_1x_2x_3$. In degree $m$, $(\sigma_{1+L}-1)g$ gives three copies of the class of $x_1^L x_2x_3$. Consequently
$$
 w((\sigma_{1+L}-1)g)=3\binom{L-1}{2}=1\quad\text{in } k .
$$
This works even for $n=L+1$.

To see that this is the first component, write $\Delta=\sigma_{1+L}-1$. On positive weights the degree increase is at least $L-1$. In weight one the possible outputs are $[x_1^L]$ and $[x_1^{L+1}]$, both zero. For the former, $e_2(x_1^{L/2},\ldots,x_m^{L/2})$ kills $[x_1^{L/2}x_2^{L/2}]$ since $\binom m2$ is odd. Now use $p_{L/2}x_1^{L/2}$. For the latter, $x_1^{L+1}=\prod_{j>1}x_j$ and $x_1e_{m-2}$ gives the squarefree class of degree $m-1$ with coefficient $m-1$ and the remaining class with coefficient $\binom{m-1}{2}$ even. On weight two the square changes only in degrees at least $2L>m$ and the two linear replacements of $x_1x_2$ cancel through degree $m$. On weight three, $x_1^3$ gives no change through degree $m$ and $x_1^2 x_2$ gives $[x_1^2 x_2^L]=0$ by $p_2 x_2^L$ and $m-1$ odd. Thus the one surviving component through output degree $m$ has rank one.

For $L=2$, take $m=4$, $g=x_1$, and $w$ evaluation at four ones restricted to degree two. This kills the relations since $\binom41$ and $\binom42$ are even and $n\ge3$. Then $w(\Delta g)=1$ from $x_1^2$, again the only initial monomial type.

## Explicit divided-power pair and cumulative precision

Write $d=m$ for $L\ge4$, $d=2$ for $L=2$. Take all multisets $\alpha$ of $m$ indices in $[0,n-1]$ with sum $d$. The first vector is
$$
 w=\sum_\alpha c_\alpha E(\alpha),\qquad
 c_\alpha=\begin{cases}
 \binom{\#\{i:\alpha_i=0\}}2\bmod 2&L\ge4,\\
 1&L=2.
 \end{cases}
$$
The second vector $v$ is the orbit sum for the exponent multiset of $g$ padded with zeros. The calculation shows $w\Delta=v$ and $v\Delta=0$ in functional notation, the latter by degree and the vanishing of $\Delta$ on constants. In particular both descend. Since the inverse is the identity plus the same first change on this pair in characteristic two,
$$
 A_{1+L}w=w+v,\qquad A_{1+L}v=v .
$$
For example at $m=6$, writing the indices as strings, $w=E(000114)+E(000123)+E(000222)+E(001113)+E(001122)$ and $v=E(000111)$.

For general $q,q'$ choose $2^a\ge n$ with $a>e$, and a positive odd $z\equiv q/q'\pmod{2^a}$. Substitutions compose multiplicatively in the labels and depend only on their residue mod $2^a$. Thus equality reduces to triviality for $z$. Since $z\equiv1+L\bmod 2L$, its substitution coincides with that for $1+L$ through divided degree $L+2\le2L$ by truncation, and also in every degree for $n\le L$. This proves the remaining assertion. Equivalently, through all divided degrees $0\le m\le M$ at fixed rank $n$, two distinct odd labels are distinguished exactly when
$$
 2^{v_2(q-q')}\le\min(n-1,M-2).
$$
This cumulative statement does not assert persistence at each larger individual degree.

## Exact checks

Save the code below as `binary-monodromy-first-detection.py` and run `python3 binary-monodromy-first-detection.py` with ordinary Python 3.9+ and assertions enabled. The replay works over the prime field, independently forming all elementary-multiplier relations after sorting the output exponent lists. Full quotients at $m=n=3,5,9$ have respectively $10,126,24310$ input multisets and dimensions $2,5,26$. Substitution minus identity vanishes on all of them. At $m=4,6,10,18$ it checks both $n=m-1$ and $n=m$ through output weight $d$, including the functional on every relation in that weight. Separately it acts on the explicit orbit sums by the polynomial curve and by the actual one-variable conjugator in the reversed Jordan basis. It also tests the binomial identities for $2\le e\le10$. The arguments above establish the result in all degrees.

A separate implementation also tested the witness against every coefficient of the first polynomial curve at detecting and stable ranks for powers of two from 2 through 32.

```python
#!/usr/bin/env python3
"""Binary normalized monodromy. Exact private replay, Python 3.9+ stdlib.
Run with assertions enabled. No symbolic algebra or external data required.
"""
from itertools import combinations_with_replacement, groupby, product
from math import comb
from collections import defaultdict
from functools import lru_cache

assert __debug__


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

    def seen(self, f, q):
        rows = defaultdict(int)
        for g in diff(f, q, self.n, self.cap):
            rows[sum(g)] ^= self.idx[g]
        return {r for r, a in rows.items() if reduce2(a, self.piv[r])}


def check_lower(L):
    m = L+1
    # Full quotient including all polynomial weights, no parity sieve.
    Q = Quotient(m, m)
    assert len(Q.idx) == comb(2*m-1, m)
    for f, mask in Q.idx.items():
        assert not Q.seen(f, 1+L)
        if f[-1] == m-1 and f.count(1) % 2 == 0:
            assert reduce2(mask, Q.piv[sum(f)]) == 0
    print('full m=%d words=%d dim=%d difference=0' % (m, len(Q.idx), Q.dim))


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


def check_orbit(m, n, L, d, f):
    w = {g for g in parts(m, n, d) if sum(g)==d and
         (L==2 or comb(g.count(0), 2)%2)}
    if m == 6:
        assert {''.join(map(str,z)) for z in w} == {
            '000114','000123','000222','001113','001122'}
        assert f == (0,0,0,1,1,1)
    curve = [(0,)] + [(i-1, i) for i in range(1, n)]
    # On a weight-homogeneous vector the output weight determines
    # the parameter exponent in (1+tN)^{tensor m}.
    assert act(w, curve) == w and act({f}, curve) == {f}
    # Actual conjugator on v_i=x^(n-1-i), scalar on v_0 is one.
    phi = [tuple(sorted(n-1-j for j in subst1(n-1-i, L+1, n))) for i in range(n)]
    assert act(w, phi) == w ^ {f}
    assert act({f}, phi) == {f}


def check_upper(L):
    m = L+2
    d = 2 if L == 2 else m
    f = (0,)*(m-1) + (1,) if L == 2 else (0,)*(m-3) + (1,)*3
    # Test the first polynomial degree of the difference, both ranks.
    for n in (m-1, m):
        check_orbit(m, n, L, d, f)
        Q = Quotient(m, n, d)
        seen = {g: s for g in Q.idx if (s := Q.seen(g, 1+L))}
        assert seen == {f: {d}}, (m, n, seen)
        def phi(g):
            return int(sum(g)==d) * (1 if L==2 else comb(g.count(0), 2) % 2)
        # Separate test of the proposed functional on each relation.
        for g in Q.idx:
            h = d-sum(g)
            if h > 0:
                assert sum(phi(z) for a, z in elem(g, n, h) if a==h) % 2 == 0
        assert sum(map(phi, diff(f, 1+L, n, d))) % 2 == 1
        print('m=%d n=%d through weight %d unique detecting input %s' %
              (m, n, d, tuple(a for a in f if a)))
    # Same witness in rank L gives zero prior to dividing by e_h.
    assert not diff(f, 1+L, L, d)


def counts(L):
    # Independently replay the closed evaluations for much larger L.
    m = L+2
    assert all(comb(L, h) % 2 == 0 for h in range(1, L))
    assert comb(L+1, 2)%2 == comb(L, 2)%2 == 0
    assert comb(L-1, 2)%2 == comb(m, 2)%2 == 1
    assert (L+1)%2 == 1


if __name__ == '__main__':
    for L in (2, 4, 8):
        check_lower(L)
    for L in (2, 4, 8, 16):
        check_upper(L)
    for e in range(2, 11):
        counts(2**e)
    print('binomial controls e=2..10 passed')
```
