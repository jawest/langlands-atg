# Sharp first detection of principal labels at odd primes

These results concern normalized linear actions on divided-power invariants for one regular Jordan block. They require no geometric Weil descent.

## 1. Result

Let $k$ have odd characteristic $p$. On $W_n$ take $Nv_i=v_{i-1}$ for $1\le i<n$ and $Nv_0=0$. Write
$$
 U_n=1+\sum_{i=1}^{n-1} t_iN^i,\qquad
 I_n(m)=(\Gamma^m W_n)^{U_n},\qquad
 \Gamma^m W_n=(W_n^{\otimes m})^{\mathfrak S_m}.
$$
Invariance is for the algebraic group, with independent formal parameters. For a positive integer $q$ prime to $p$, let $A_q$ be the action on $I_n(m)$ of a conjugator $\Phi$ satisfying $\Phi(1+N)\Phi^{-1}=(1+N)^q$, divided by $\lambda^m$ where $\lambda$ is its eigenvalue on $\ker N$.

**Theorem.** Put $L=p^e$ with $e\ge1$. For $q=1+cL$ with $p\nmid c$, the first detecting divided degree and the minimum detecting rank are both $L+1$.

* For $m\le L$ or $n\le L$, $A_q=A_1=1$.
* At $m=L+1$ and every $n\ge L+1$, there is an explicit pair $w,v$ of fixed vectors for $U_n$ with
$$
 A_qw=w+2c\,v,\qquad A_qv=v.
$$
On the entire space $(A_q-1)^2=0$. Its first nonzero component in the dual substitution model has rank one from polynomial degree $2$ to $L+1$. For $e=1$ the whole difference has rank one.

Thus for distinct positive integers $q,q'$ with $p\nmid qq'$, if $e=v_p(q-q')\ge1$, the corresponding **actual normalized operators** differ in at least one degree through $M$ at rank $n$ exactly when
$$
 \min(n,M)>p^e .
$$
When $e=0$ the criterion is $M\ge p$ and $n\ge2$. This cumulative criterion does not assume persistence at each larger individual degree.

## 2. Model and lower bound

We use the [coinvariant model](https://github.com/jawest/langlands-atg/blob/cfba8d37f49795f976dc585ad93464ebfc22cfa6/paper/monodromy-coinvariant-model.md) and [normalized substitution formula](https://github.com/jawest/langlands-atg/blob/d0606f455a140a799931b2bb4fe03cd9cb904f1c/paper/monodromy-frobenius-substitution.md). Set
$$
 C_{m,n}=k[x_1,\ldots,x_m]/(x_i^n,e_1,\ldots,e_m),
 \qquad B_{m,n}=(C_{m,n})_{\mathfrak S_m},
$$
where $e_h$ are elementary symmetric functions and the last quotient is by the **linear span** of permutation differences. Form products before passing to permutation classes. The formulas are
$$
 I_n(m)=B_{m,n}^*,\qquad A_q=(\sigma_q^{-1})^*,
 \qquad \sigma_q(x_i)=(1+x_i)^q-1.
$$

Indeed, in $W_n=k[x]/x^n$ use $v_i=x^{n-1-i}$. Multiplication by $\prod_i(1+tx_i)$ gives the elementary coefficients, whose simultaneous annihilator is the fixed space on the tensor power since all other positive parameter coefficients are symmetric of positive degree. Pairing by the coefficient of $\prod_i x_i^{n-1}$ and taking permutation invariants identifies that space of symmetric fixed tensors with the stated dual. Substitution conjugates the generator. Its adjoint change of the top-coefficient functional is multiplication by a symmetric factor with constant $q^{m(n-1)}$ followed by the inverse substitution on the test argument. The positive symmetric terms vanish in $C_{m,n}$ and the constant cancels the kernel-line normalization. Any two conjugators differ by the centralizer, whose unipotent part acts trivially and whose scalar part cancels. This explains the inverse and the sign below.

In $C_{m,n}$ each $x_i^m=0$ for $m>0$ by substituting $T=x_i$ into $\prod_j(T-x_j)=T^m$. For $q=1+cL$,
$$
 (1+x)^q=(1+x)(1+x^L)^c .
$$
This proves the lower bound, including the rank obstruction. Degree zero is trivial.

## 3. The single-zero functional

Let $m=L+1$ and $n\ge m$. In the ring $C_{m,n}$ we now have $\sigma_q(x_i)=x_i+c x_i^L$. Moreover
$$
 x_i^L=(-1)^L\prod_{j\ne i}x_j,\qquad x_i^L x_j^L=0\quad (i\ne j).
$$
The first identity follows by removing the factor $1+t x_i$ from $\prod_j(1+t x_j)=1$ and comparing degree $L$. The second follows by truncation. On monomials only exponents $1$ can change and all double replacements vanish. Hence
$$
 \sigma_q=1+cD,\qquad D^2=0,\qquad \sigma_q^{-1}=1-cD,
$$
where $D=\sigma_{1+L}-1$ sums the single replacements $1\mapsto L$ on exponent lists. This holds on $C_{m,n}$ and $B_{m,n}$ in every polynomial degree.

Define $w$ on degree $m$ polynomials by
$$
 w(f)=\sum_{i=1}^{m} f(\mathbf 1-\mathbf e_i)
$$
with $\mathbf e_i$ a coordinate vector, and set it zero on other homogeneous pieces. On degree-$m$ monomials this counts the zero exponents modulo $p$.

**Descent.** At each evaluation point the elementary generating polynomial is $(1+t)^L=1+t^L$. Thus only $e_L$ needs testing, with a linear cofactor. Every coordinate function sums to $L=0$ over the points. When $n=m$ the possible truncation generators $x_i^m$ likewise sum to $L=0$. Larger $n$ needs no truncation test in this degree. The functional is symmetric, so it descends to $B_{m,n}$.

For $g=x_1x_2$ the decisive signed coefficient is
$$
 w(Dg)=w(x_1^Lx_2+x_1x_2^L)=2(m-2)=-2.
$$
The other degree-two type $x_1^2$ has zero change. Since $D$ raises degree by exactly $L-1$ wherever nonzero, $wD=-2v$, where $v$ is the functional testing monomials of type $x_i x_j$ for distinct $i,j$. Thus $v$ descends and $vD=0$. The inverse formula gives $A_qw=w+2c\,v$. The coefficient $2$ is precisely where this test loses detection in characteristic two.

The change on weight one is zero in $B_{m,n}$ because $[x_i^L]=0$ by the power sum $\sum_j x_j^L$ and $m=1$ in $k$. Consequently the calculation on weight two gives the first component and its exact rank.

**Divided-power coordinates.** For a multiset $\alpha$ of $m$ indices in $[0,n-1]$ write $E(\alpha)$ for the sum of distinct tensor words with those indices. Under the pairing, it tests the corresponding exponent multiset. Thus
$$
 w=\sum_{\sum \alpha_i=m}\#\{i:\alpha_i=0\}\,E(\alpha),
 \qquad v=E(0^{m-2},1,1),
$$
with one summand per multiset. At $p=3$, $m=n=4$ the pair is
$$
 w=-E(0013)-E(0022)+E(0112),\qquad v=E(0011).
$$
For $q=4$ the one-site conjugator sends $v_2$ to $v_2+v_0$ and fixes the other letters. The resulting change on $w$ is $-v=2v$ in characteristic three.

## 4. Equality of labels and similarity

Substitution composes multiplicatively in the integer labels. Choose $a>v_p(q-q')$ with $p^a\ge n$. Labels congruent modulo $p^a$ give the same substitution by truncation. If $e\ge1$, choose a positive $z\equiv q/q'\pmod{p^a}$, so $v_p(z-1)=e$. Equality of operators reduces to triviality at $z$, proving the cumulative criterion.

If $q,q'$ differ modulo $p$, all $m<p$ have only the constant quotient. Indeed averaging is legal and every positive-degree symmetric polynomial dies. Rank one also gives only constants. At $m=p$ and $n\ge2$ the weight-one functional taking every $x_i$ to $1$ kills $e_1$ because $p=0$ in $k$. It is a normalized eigenvector of eigenvalue $q^{-1}$, which distinguishes the two labels.

At $m=L+1$ every nonzero principal digit $c\bmod p$ gives a distinct operator $1-cD^*$ on the same marked space. All these operators are similar since the nonzero scalar multiples of a square-zero map have the same Jordan sizes. All eigenvalues are one, including for the identity. The comparison with the identity does distinguish similarity classes by the nonzero difference.

## 5. Stronger normal form at the first odd-prime level

Assume $m=p+1$ and $n\ge m$. Then $B_{m,n}$ has dimension $p$, with basis the constant and
$$
 z_d=[x_1x_2^{d-1}]\qquad (2\le d\le p-1\text{ or }d=p+1).
$$
The entire positive-degree monomial of degree $d$ with $r$ positive positions has class $(r-1)z_d$, setting $z_d=0$ outside the displayed degrees.

**Proof.** Write $[a,b,\dots]$ for positive exponents padded with zeros. Power sums kill single-position classes as $m=1$ in the field. For $a,b,h>0$, multiply the power sum of degree $h$ by $x_1^a x_2^b$. This gives
$$
 [a+h,b]+[a,b+h]+(m-2)[a,b,h]=0.
$$
Subtract the identity with $a,h$ exchanged. The first and third terms cancel, so $[a,b+h]=[h,b+a]$. Taking $h=1$ reduces every two-position class to $z_d$, zero by truncation if $d>p+1$.

For $3\le r\le p+1$, multiply a monomial having $r-1$ positive exponents by the power sum of degree equal to the desired last exponent. The new-position coefficient is $m-r+1=-(r-2)$ modulo $p$, which is nonzero in this range. The $r-1$ old-position terms each give $(r-2)z_d$ by induction. Terms past truncation have $d>p+1$ and satisfy the same formula. This yields $(r-1)z_d$. At $d=p$, $e_p$ gives $\binom{p+1}{p}[1^p]=0$, hence $z_p=0$. At each displayed degree $d$, the single-zero functional restricted to degree $d$ descends by the same evaluation argument, since for $d<p$ the multiplier $e_p$ cannot occur. It takes $z_d$ to $p-1=-1$, proving independence by grading. $\square$

For principal $q=1+cp$, substitution changes $z_2$ by $2c z_{p+1}$ and fixes every other basis vector. Thus when $p\nmid c$ the normalized operator has one size-two block and $p-2$ singleton blocks.

More generally for any positive unit label $q$ write $a=q\bmod p$. The normalized eigenvalues with multiplicity are $a^{-d}$ for the listed basis degrees including zero, by triangularity. The operator is semisimple if $q^{p-1}\equiv1\bmod p^2$. Otherwise it has exactly one size-two block, at eigenvalue $a^{-2}$, and all other blocks are singletons. Indeed $A_q^{p-1}=A_{q^{p-1}}$ and $X^{p-1}-1$ has simple roots. In the second case $A_q^{p-1}-1$ has rank one with image the line $kv$ above. On that line $A_q$ has eigenvalue $a^{-2}$ by degree two and the vanishing of weight one. This argument uses only $e=1$ for the complete normal form.

## 6. Reproduction

Save the code below as `odd-monodromy-first-detection.py` and run `python3 odd-monodromy-first-detection.py` with Python 3.9+ and assertions enabled. Only the standard library is needed.

* The replay forms the linear elementary-multiplier relations, using labelled increments with their binomial multiplicities before grouping permutations. It computes quotient classes by modular elimination. In ranks and degrees $4,6,8$ for $p=3,5,7$ it checks the normal form on every monomial, the full difference rank and square, and the $(p-1)$-st matrix powers for all unit labels modulo $p^2$.
* It checks the first change through polynomial degree $m$ at ranks $m,m+1$ for $(p,L)=(3,3),(5,5),(7,7),(3,9),(11,11),(13,13)$.
* Independently it expands the orbit sums under the full polynomial curve $1+tN$ and the normalized block conjugator in ranks $m,m+1,m+3$, including nontrivial scalar digits and a zero-digit control. In the rank-four ternary case it also expands every labelled tensor word directly. These checks support the proofs and do not supply any arithmetic comparison.

A separate implementation checked all first-curve coefficients on six of the functional witnesses and the surviving coefficient −2. See [the binary comparison](binary-monodromy-first-detection.md) for the extra degree in characteristic two.

```python
#!/usr/bin/env python3
"""Odd-prime normalized monodromy, independent finite checks.
Python 3.9+, stdlib, assertions enabled. Run directly with python3.
"""
from collections import Counter, defaultdict
from functools import lru_cache
from itertools import combinations, combinations_with_replacement, groupby, product
from math import comb, prod

if not __debug__:
    raise SystemExit("Enable Python assertions.")


def parts(m, n, cap):
    # Sorted monomials up to total degree cap, each exponent < n.
    if not m:
        yield ()
        return
    def gen(k, lo, left):
        if k == 0:
            yield ()
            return
        for x in range(lo, min(n-1, left//k)+1):
            for t in gen(k-1, x, left-x):
                yield (x,)+t
    yield from gen(m, 0, cap)


def add(row, g, c, p):
    t = (row.get(g, 0)+c) % p
    if t:
        row[g] = t
    else:
        row.pop(g, None)


def erase(row, basis, p):
    while row:
        j = max(row)
        if j not in basis:
            break
        a = row[j]
        for i, b in basis[j].items():
            add(row, i, -a*b, p)
    return row


def insert(row, basis, p):
    if erase(row, basis, p):
        j = max(row)
        inv = pow(row[j], -1, p)
        basis[j] = {i: b*inv % p for i, b in row.items()}


def relations(t, n, hmax, p):
    # Multiply the *labelled* monomial by each elementary function,
    # then take the linear permutation class. Group identical positions
    # with their binomial multiplicities.
    opts = []
    for a, k in Counter(t).items():
        opts.append([(j, (a,)*(k-j)+(a+1,)*j, comb(k, j))
                     for j in range(min(k, hmax)+1)
                     if a+1 < n or not j])
    rows = defaultdict(dict)
    for g in product(*opts):
        h = sum(u[0] for u in g)
        if 1 <= h <= hmax:
            add(rows[h], sum((u[1] for u in g), ()), prod(u[2] for u in g), p)
    yield from rows.values()


@lru_cache(None)
def sub(i, q, n, p):
    # Compute ((1+x)^q - 1)^i without the first-detection simplification.
    terms = {j: comb(q,j) % p for j in range(1, min(q+1,n)) if comb(q,j)%p}
    v = {0: 1}
    for _ in range(i):
        w = {}
        for j, a in v.items():
            for k, b in terms.items():
                if j+k < n:
                    add(w, j+k, a*b, p)
        v = w
    return v


def delta(t, q, n, p, cap):
    out = {t: p-1}
    # Only terms of degree <= cap can contribute.
    def visit(i, spare, u, c):
        if i == len(t):
            add(out, tuple(sorted(u)), c, p)
            return
        for j, b in sub(t[i], q, n, p).items():
            if j-t[i] <= spare:
                visit(i+1, spare-j+t[i], u+(j,), c*b % p)
    visit(0, cap-sum(t), (), 1)
    return out


def dual_value(row, m, p):
    return sum(c*t.count(0) for t,c in row.items() if sum(t)==m) % p


def check_jordan(p, basis):
    # Build substitution from the verified complete quotient basis,
    # then actually iterate its matrix (p-1) times, for all unit labels.
    m = p+1
    rows = [0] + list(range(2,p)) + [p+1]
    reps = [(0,)*m] + [(0,)*(m-2)+(1,d-1) for d in rows[1:]]
    for q in range(1,p*p):
        if q%p == 0:
            continue
        mat = []
        for j,t in enumerate(reps):
            image = delta(t,q,m,p,m*(m-1))
            add(image,t,1,p)
            col = [0]*p
            for g,a in image.items():
                d = sum(g)
                if d in rows:
                    col[rows.index(d)] += a*(m-g.count(0)-1 if d else 1)
            col = [x%p for x in col]
            assert col[j] == pow(q,rows[j],p)
            for g,x in zip(reps,col):
                add(image,g,-x,p)
            assert not erase(image,basis,p)
            mat.append(col)
        c = (pow(q,p-1,p*p)-1)//p
        for j in range(p):
            u = [int(i==j) for i in range(p)]
            y = u[:]
            for _ in range(p-1):
                y = [sum(a*b for a,b in zip(row,y))%p for row in zip(*mat)]
            if j==1:
                u[-1] = 2*c % p
            assert y == u


def check_quotient(p, L, n, full=False):
    m = L+1
    cap = m*(n-1) if full else m
    words = list(parts(m,n,cap))
    basis = {}
    for t in words:
        for row in relations(t, n, min(m,cap-sum(t)), p):
            assert dual_value(row, m, p) == 0
            insert(row, basis, p)
    f = (0,)*(m-2)+(1,1)
    changed = set()
    images = basis.copy()
    for t in words:
        d = delta(t, 1+L, n, p, cap)
        assert dual_value(d, m, p) == (-2 if t==f else 0) % p
        first = {g:c for g,c in d.items() if sum(g)<=m}
        if erase(first, basis, p):
            changed.add(t)
        if full:
            dd = {}
            for g, a in d.items():
                for h, b in delta(g, 1+L, n, p, cap).items():
                    add(dd,h,a*b,p)
            assert not erase(dd,basis,p)
            insert(d, images, p)
    assert changed == {f}
    if full:
        assert L==p and len(images)-len(basis)==1
        assert len(words)-len(basis)==p
        for t in words:
            d = sum(t)
            keep = 2 <= d <= p+1 and d != p
            row = {t:1}
            if keep:
                ref = (0,)*(m-2)+(1,d-1)
                add(row,ref, -(m-t.count(0)-1), p)
            if d:
                assert not erase(row,basis,p)
        check_jordan(p,basis)
        # General labels. Directly take the difference for q^(p-1)
        # after reducing that label modulo p^2 by truncation.
        for q in range(1,p*p):
            if q%p==0: continue
            z = pow(q,p-1,p*p)
            f0 = (0,)*(m-2)+(1,1)
            assert dual_value(delta(f0,z,n,p,cap),m,p) == (-2*((z-1)//p))%p
    print('quotient p=%d m=%d n=%d cap=%d dim=%d first-input=11' %
          (p, m, n, cap, len(words)-len(basis)),
          ('rank_delta=%d square_zero normal_forms=ok' % (len(images)-len(basis))) if full else '')


def act(vec, mat, p):
    # Independent orbit-sum action. A block of identical input letters
    # produces each output word with its product coefficient. Combining
    # different blocks gives the binomial shuffle factors at each letter.
    out = {}
    for t, c in vec.items():
        opts = []
        for i, k in Counter(t).items():
            opts.append([(Counter(a), prod(mat[i][j] for j in a) % p)
                for a in combinations_with_replacement(sorted(mat[i]), k)])
        for groups in product(*opts):
            u = Counter()
            val = c
            for g, coeff in groups:
                val *= coeff
                for j, b in g.items():
                    val *= comb(u[j]+b,b)
                    u[j] += b
            if val % p:
                add(out, tuple(sorted(u.elements())), val, p)
    return out


def curve(n):
    return [{0:1}]+[{i:1, i-1:1} for i in range(1,n)]


def normalized(p, q, n):
    # On v_i=x^(n-1-i), divide by the kernel-line eigenvalue per slot.
    scale = pow(q, -(n-1), p)
    return [{n-1-j:a*scale % p for j,a in sub(n-1-i,q,n,p).items()}
            for i in range(n)]


def check_pair(p,L,n):
    m = L+1
    f = (0,)*(m-2)+(1,1)
    v = {f:1}
    w = {t:t.count(0)%p for t in parts(m,n,m) if sum(t)==m and t.count(0)%p}
    if L == 3:
        assert w == {(0,0,1,3):2, (0,0,2,2):2, (0,1,1,2):1}
    # On each homogeneous input the weight drop determines the t-power
    # in (1+tN)^tensor m, so this checks the whole curve coefficientwise.
    for vec in [w,v]:
        assert act(vec,curve(n),p) == vec
    for c in (1, 2, p-1, p):
        phi = normalized(p,1+c*L,n)
        expected = dict(w)
        add(expected, f, 2*c, p)
        assert act(w,phi,p) == expected
        assert act(v,phi,p) == v
    print('orbit p=%d m=%d n=%d support=%d signed +2c passed' % (p,m,n,len(w)))


def check_residue(p):
    f = (0,)*(p-1)+(1,)
    for n in (2,p,p+2):
        assert act({f:1},curve(n),p) == {f:1}
        for q in range(1,p):
            assert act({f:1},normalized(p,q,n),p) == {f:pow(q,-1,p)}


def check_labelled_four():
    # Literal labelled four-slot expansion, no shuffle or row reduction.
    p = 3
    words = list(product(range(4),repeat=4))
    w = {t:t.count(0)%3 for t in words if sum(t)==4 and t.count(0)%3}
    out = {}
    # S_4 sends v_2 to v_2+v_0, fixes the other three basis vectors.
    for t,a in w.items():
        for u in product(*[(2,0) if i==2 else (i,) for i in t]):
            add(out,u,a,p)
    for ij in combinations(range(4),2):
        t = tuple(int(i in ij) for i in range(4))
        add(w,t,2,p)
    assert out == w


if __name__ == '__main__':
    check_labelled_four()
    for p in (3,5,7,11,13):
        check_residue(p)
    for p,L in [(3,3),(5,5),(7,7),(3,9),(11,11),(13,13)]:
        m = L+1
        check_quotient(p,L,m,full=L<=7)
        check_quotient(p,L,m+1)
        for n in (m,m+1,m+3):
            check_pair(p,L,n)
        # At the rank threshold minus one the generator is unchanged.
        assert normalized(p,L+1,L) == [{i:1} for i in range(L)]
    print('all exact checks passed')
```
