# Arbitrarily large Tate invariant gaps in rank three

The [binary Tate calculation](binary-tate-hilbert.md) extends to every coefficient prime and every missing precision depth, on a **rank-three modular quotient** of the actual stable Tate lattices. The ratio of the nonsplit to the split divided-power invariant dimensions tends to $1/Q$, where $Q=p^e$ can be arbitrarily large. The entire ordinary symmetric invariant ring is identical for the two quotients.

## Geometric origin and the observed operators

Let $p$ be the coefficient prime, $q$ the residue cardinality with $p\nmid q$, and $Q=p^e$, $e\ge1$. Use the lattices $\Lambda_1,\Lambda_p$ in the same rational degree-$Q$ symmetric power of the Tate curve, as in [the lattice construction](pure-tate-precision.md). In their common marking the basis is $g_0=1,\ g_i=p^{e-v_p(i)}X^{\underline i}$ for $1\le i\le Q$. The actual polynomials on the second summand of $\Lambda_c$ are multiplied by $c$. The adapted Frobenius is $f(X)\mapsto q^Q f(X/q)$.

After reduction modulo $p$, discard the span of $g_1,\ldots,g_{Q-2}$. It is stable because translation preserves degree, the constant term of each translated basis polynomial in this range is divisible by $p$, and dilation also preserves degree and vanishing at zero. Write $x=g_0,\ y=g_{Q-1},\ z=g_Q$ for the quotient. Inertia fixes $x,y$ and has action
$$
 z\longmapsto z+ty+\eta\phi(t)x,\qquad
 \phi(t)=t^Q-t^{Q/p},\qquad \eta=\bar c\in\{0,1\}.
$$
Indeed the coefficient of $X^{\underline{Q-1}}$ in the translated $X^{\underline Q}$ is $Qt$, and its constant term modulo $p$ is $(t^p-t)^{Q/p}$. The $t=1$ matrices are the same, and the adapted Frobenius is the same even before reduction on the full integral lattices. In the quotient it sends $x,y$ to $q x,q y$ and $z$ to $z+\gamma y$, with $\gamma$ the reduction of $(1-q)(Q-1)/2$. This last expression is integral also for $p=2$, since then $q$ is odd. It follows by comparing the next-to-leading coefficients of the two monic falling polynomials.

This is not a rational rank-three realization or a regular $\mathrm{GL}_3$ identification: the quotient is taken only after coefficient reduction, in a geometric rational representation of rank $Q+1$.

## Dimensions and Weil eigenvalues

Write $\rho(i)=p^{v_p(i+1)}$ and $s_p(n)$ for the **number** of nonzero base-$p$ digits of $n$, not their sum. Let $h_\eta(m)$ be the dimension of the algebraic $\mathbb G_a$-invariants in divided degree $m$. Then
$$
 h_0(m)=\sum_{a=1}^{m+1}s_p(a).
$$
The nonsplit dimension is the number of nonnegative quadruples $(i,j,k,d)$ satisfying
$$
 i+Qj+k+d=m,\qquad 0\le d<Q,\qquad
 k<\rho(i),\qquad d=Q-1\ \text{or}\ k<\rho(d).
$$
In particular the first difference is at $m=p$: the dimensions are $p+2$ and $p+1$, respectively. At fixed $p,Q$, as $m\to\infty$,
$$
 h_0(m)=\frac{p-1}{p}m\log_p m+O(m),\qquad
 h_1(m)=\frac{p-1}{pQ}m\log_p m+O(m).
$$

One can also read off the normalized arithmetic Frobenius. Use the line $ky=\operatorname{im}(T-1)$ of scalar $q$ as the source in degree $m$. The multiset of eigenvalues on the nonsplit Hom is $q^{-k}$, once per surviving quadruple; on the split Hom it is $q^{-k}$, once per surviving count monomial from the calculation below. Both actions are semisimple. This statement concerns the quotient, not the possible Frobenius Jordan block in the full module in [the divided-square calculation](tate-divided-square-probe.md).

## Coefficientwise proof

Pair divided-power tensors with ordinary polynomial monomials on the dual. The coinvariant quotient is by the **linear span** of the positive coefficients in the action differences, not by their ideal. The split two-letter shift $A\mapsto A+uC$ leaves count monomials $A^i C^k$ precisely when $k<\rho(i)$: the first nonzero coefficient from a source $A^{i+l}C^{k-l}$ has least possible $l=\rho(i)$, by Lucas and addition without carries. In total degree $n$ there is one survivor for each nonzero digit of $n+1$: select that digit of $n+1$ as the bottom nonzero digit of $i+1$, with $k$ the lower remainder. Summing over the extra fixed letter gives the split answer.

For the nonsplit action choose signs on the dual coordinates to write $A\mapsto A+\phi(t)C,\ B\mapsto B+tC$, with $C$ fixed. The polynomial
$$
 Y=B^Q-B^{Q/p}C^{Q-Q/p}-AC^{Q-1}
$$
is invariant. Monic division identifies the polynomial ring with $\bigoplus_{d=0}^{Q-1}B^d R$ as a graded vector space, where $R=k[A,Y,C]$ and $\deg Y=Q$. In the action on each $B^dR$, use the parameter basis $t^u\phi(t)^v$ for $0\le u<Q,\ v\ge0$. Its leading term has degree $u+Qv$ and every nonconstant element vanishes at zero. The basis change is therefore triangular and preserves exactly the positive-coefficient output span. In particular it is not necessary to discard $t^{Q/p}$ from $\phi$.

At target slot $B^dR$, the terms with $u=0,v>0$ give the ordinary $A$-translation difference span. Terms with $u>0,v=0$ can come from $B^{d+u}$ with $d+u<Q$; they contribute $\binom{d+u}u C^u R$. For $d<Q-1$ the first nonzero allowed $u$ is $\rho(d)$; for $d=Q-1$ there is none. The terms with both indices positive lie in this same sum. No output coefficient links two $B$-slots. This proves the reported monomial basis $B^d A^i Y^j C^k$ with the two displayed restrictions.

In degrees below $p$, no split survivor has $k>0$, and the nonsplit polynomial $Y$ does not create a difference. If $Q=p$, at $m=p$ the new $Y$ replaces the formal $B^p$ count; if $Q>p$ neither reduction is needed. In both cases exactly the first split survivor with $k>0$, $(i,k,d)=(p-1,1,0)$, is killed.

For the asymptotics, a base-$p$ position is nonzero for fraction $(p-1)/p$, up to a total $O(m)$ error after summing the incomplete digit blocks. In the nonsplit count, $d<Q-1$ has bounded $k$ and contributes only $O(m)$. The $d=Q-1$ slot sums the digit count along one residue class modulo $Q$. The bottom $e$ digits are fixed and the higher digits range consecutively; this gives the factor $1/Q$.

For the Weil assertion, factor the quotient Frobenius into the diagonal map with weights $q,q,1$ and a translation whose parameter lies in $\mathbb F_p$, so $\phi$ vanishes at that parameter. The translation acts trivially on the invariant space. After normalizing by the line scalar, the dual weights are $1,1,q$ on $A,B,C$. The three monomials in $Y$ all have weight one since both $Q-Q/p$ and $Q-1$ are multiples of $p-1$. The coinvariant weights are therefore $q^k$; dualizing proves the assertion. Finally a nonconstant polynomial in $z$ over $k(x,y)$ cannot be fixed by translation by the nonconstant polynomial $ty+\eta\phi(t)x$: its leading parameter coefficient is nonzero. Hence ordinary invariants are $k[x,y]$ in both markings.


### The gap persists in each normalized Frobenius eigenspace

Let $\nu$ be the multiplicative order of $q$ in $\mathbb F_p^\times$. For each of the $\nu$ possible eigenvalues, the multiplicity is $h_\eta(m)/\nu+O(m)$. In the split basis, fixing the exponent on the moved dual letter leaves the admissible exponent $k$ in one interval; its counts in residue classes modulo $\nu$ differ by at most one. In the nonsplit basis only the $d=Q-1$ slot contributes at the order $m\log m$. Fixing $i$ there leaves $k$ in one progression of step $Q$ inside $0\le k<\rho(i)$. Since $Q\equiv1\bmod\nu$, this progression again has residue discrepancy at most one. There are $O(m)$ fixed exponents to sum over, and the remaining slots altogether contribute $O(m)$. Thus the limiting ratio $1/Q$ holds eigenvalue by eigenvalue, not just on the total dimension.

## Reproducible exact check

This rank check does not use the invariant $Y$ at all. It expands all polynomial coefficients of the tensor action by orbit counts and compares the kernel dimension with the formula. A separate exact implementation checked degrees 0 through 12 for $(p,e)=(2,1),(2,2),(2,3),(3,1),(3,2),(5,1),(7,1)$.

```python
from collections import defaultdict

def check(p, e, m, eta):
    Q = p**e
    words = [(a,b,m-a-b) for a in range(m+1) for b in range(m-a+1)]
    pos = {w:i for i,w in enumerate(words)}
    S = [[(0,0,1)], [(1,0,1), (2,1,1)], [(2,0,1)]]
    if eta:
        S[0] += [(2,Q,1), (2,Q//p,-1)]
    pivots = {}
    for word in words:
        states = {(0,0,0,0): 1}
        for out, multiplicity in enumerate(word):
            for _ in range(multiplicity):
                nxt = defaultdict(int)
                for key, v in states.items():
                    for src, power, c in S[out]:
                        a = list(key)
                        a[src] += 1
                        a[3] += power
                        nxt[tuple(a)] += c*v
                states = {a:v%p for a,v in nxt.items() if v%p}
        rows = defaultdict(dict)
        for (a,b,c,k), v in states.items():
            if k:
                rows[k][pos[(a,b,c)]] = v
        for row in rows.values():
            while row:
                i = min(row)
                if i not in pivots:
                    u = pow(row[i], -1, p)
                    pivots[i] = {j:u*v%p for j,v in row.items()}
                    break
                c = row[i]
                for j,v in pivots[i].items():
                    w = (row.get(j,0)-c*v)%p
                    if w:
                        row[j] = w
                    else:
                        row.pop(j, None)
    def rho(i):
        n, r = i+1, 1
        while n % p == 0:
            n, r = n//p, r*p
        return r
    def digits(i):
        z = 0
        while i:
            z += bool(i % p)
            i //= p
        return z
    if not eta:
        expected = sum(digits(i) for i in range(1,m+2))
    else:
        expected = sum(k < rho(m-d-Q*j-k) and (d == Q-1 or k < rho(d))
                       for d in range(min(Q,m+1))
                       for j in range((m-d)//Q+1)
                       for k in range(m-d-Q*j+1))
    assert len(words)-len(pivots) == expected, (p,e,m,eta)

for p,e in [(2,1),(2,2),(2,3),(3,1),(3,2),(5,1),(7,1)]:
    for m in range(13):
        for eta in (0,1):
            check(p,e,m,eta)

```
