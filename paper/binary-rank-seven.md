# Binary rank seven at base three

For v₂(j)=2, the exact inherited one-standard-leg quotient-point marked depth is 22 over Z₂ and 21 over every finite unramified extension with residue field larger than F₂. Transport is coefficient-linear. The lower bound is computer-assisted. The certificate assumes the published geometric test and precomposition lemma in [the rank note](https://github.com/jawest/langlands-atg/blob/4043e82ad10ca598d27c521b8b79af058db932bf/paper/gln-double-modification.md).

## Replay

Tested on CPython 3.12.14. Run with assertions enabled. No solver or random seed is needed.

```
python -m pip install sympy==1.14.0 mpmath==1.3.0
python binary_rank7_bound.py
python binary_rank7_witness.py
python binary_rank7_shift.py
```

Expect 691 nodes, eight leading rows, detector 66, Jacobian t²(t+1) and all checks passed. The independent quadratic replay uses only Python integers. The shift replay prints its rational vector and passed.

## Necessary moments

Write A=O[z]/z⁷, T(z)=3z+3z²+z³ acting by substitution, δ=T−1. Suppose 2²¹A⊂L⊂A. The test gives zL⊂L and marked reductions killed by z. Thus the transport factor g(z) with g(0)=1 can be removed, since it preserves L invertibly and acts trivially on those reductions. T is unipotent modulo two. Separation is equivalent to δ⁴ being nonzero on the marked space since j/4 is odd. Take successive differences to obtain a lift a with δ⁴a nonzero modulo 2L and δ⁵a∈2L. Its orbit forces rank(z mod 2L)≤2. Also za∈2L, so a₀ through a₅ are even.

The coefficient of uʳ in (1−uz)⁻¹=adj(1−uz) gives zʳL⊂2^(r−2)L for r≥2. Each contributing r-minor contains at least r−2 even factors after integral basis changes reducing z modulo two to rank at most two. Put h=za/2, S=(3+3z+z²)⁻¹T. Then zδᵏa=2(S−1)ᵏh. On L/2L, S preserves ker zⁱ and agrees with T on each successive graded piece, hence is unipotent. The quotients by ker z and ker z² have dimensions at most two and one. Thus z²δ²a,z³δa∈4L, also for higher differences.

Choose ψ on L unit on δ⁴a, and λⱼ=ψ(2²¹zʲ). Put Xᵢⱼ=aᵢλⱼ for i≤j. For r+k≤6 use

    b = 21 + max(r−2, [r>0], [k≥5], 2[r≥2 and r+k≥4])
    R[(r,k),(i,j)] = [zʲ] zʳδᵏ(zⁱ) / 2^b.

Then m=RX is integral with m₀₄ a unit. All entries use raw substitution.

## Exhaustive valuation certificate

Replace any aᵢ or λⱼ of order ≥26, including zero, by 2²⁶. This changes X by multiples of 2²⁶ and m by multiples of two since max b=25. Only moment constraints and initial parity are needed after replacement. Every forced valuation below 26 therefore holds before replacement.

The bound script tracks closed integer intervals for orders of 28 products, 28 moments and 14 factors. Initial product bounds are [0,52], factor bounds [0,26] with the first six lower bounds raised to one. Moment bounds are [0,∞], except m₀₄ of order zero. Infinity accommodates exact zero. No finite cutoff is applied to moments.

Every row of [R | −I] annihilates (X,m). So do all rational row combinations. The eight sample vectors only choose pivots for extra exact identities. They impose no restrictions on the factors. In each row a finite minimum term order must occur at least twice. If p≤q are the two smallest lower endpoints including coefficient orders, raise a unique p to q. The minimum upper endpoint h bounds the actual minimum from above. If h<q discard the box. If h=q and only two terms can attain h, both must attain it. Product-order addition propagates bounds in both directions.

After propagation, split a still uncertain factor interval at its midpoint into both disjoint halves. The two unconstrained λ₀,λ₁ need no split. Every surviving box is checked to force

    ord(a₀,…,a₆) = (18,16,12,10,6,4,0)
    ord(λ₂,…,λ₆) = (0,5,7,11,12).

The recursion has no iteration cutoff. Only necessary conditions are used. Completeness here means no genuine solution is discarded. Surviving boxes alone do not prove existence. Since λ₂ is a unit, 2²⁰A⊂L is impossible.

## Elimination and lifting

Scale columns by 2 to the forced product orders, using zero as the lower bound for λ₀,λ₁. Write uᵢ,vⱼ for the resulting normalized factors. Forward elimination chooses a least-order pivot and only integral row operations, preserving integrality equivalently. A row of minimum order −d requires its integral rescaling by 2ᵈ to vanish modulo 2ᵈ. With ij denoting uᵢvⱼ, the eight leading sums in order are

    9   22 + 66
    6   12 + 56
    5   33 + 44 + 55 + 66
    4   44 + 66
    4   23 + 45
    4   02 + 46
    1   55 + 66
    1   34 + 45 + 56

All other rows are integral. The last sum cannot vanish over F₂. Eliminating the original detector by even multiples of the integral moment rows leaves exactly 66 modulo two.

In any larger residue field take t outside {0,1}, c=t(t+1), and set

    u=(tc,tc,c,c,t,t,1)
    v=(0,0,1,1,t+1,t+1,c).

The script checks all eight equations symbolically. For the first six rescaled polynomials the minor in (u₂,u₁,u₃,v₄,v₃,u₀) equals t²(t+1) modulo two. Fix lifts of all other variables, with u₆=1. Starting modulo two, at precision s=1,…,8 correct those six variables by 2ˢ times the solution of the six-by-six Jacobian system with right side minus the full six rescaled polynomial values divided by 2ˢ modulo two. This lifts all six to precision nine, more than required. The precision-one rows 55+66 and 34+45+56 are never lifted. Their residues remain fixed even when v₄ or u₃ changes. The detector remains c≠0.

## Geometric sufficiency

Let X=N_J, X⁶=ιρ, K=ker ρ, Y=a(X), H=(Y−X⁶)/2. Use Λ=2ᴰJ+ΣYᵢ(J)+ΣHᵢ(K), with arithmetic conjugates i=0,…,6 for D=21. The characteristic polynomial of substitution has unit constant, giving stability both ways. Inclusion gives flatness. On the entire kernel Y|K=2H|K and likewise for every conjugate, giving actual quotient-point descent. In the test zYᵢ=2zHᵢ handles g.

The functional λ/2²¹ is integral on full images by the r=0 moments and on all kernel corrections by r≥1, since Hᵢ zA=Yᵢ zA/2. For each r the omitted higher k follow by Cayley–Hamilton on A/(z^(7−r)), with the uniform required lower bound 21+[r>0]. The unit detector proves survival. The quadratic replay checks all 49 pairings directly.

For D=22 the shift script uses za=2(T−9)a supported in z²A and five conjugates with annihilator ∏(U−3ⁱ), i=2,…,6. It verifies that their lattice contains 2²²z²A, absorbs every kernel correction, and has z acting into twice itself. The tested lattice adds the two independent ambient columns 2²² and 2²²z. The reduced cyclic block of length five detects j. The same full-kernel descent applies.

## Included exact replay files

Save the following three listings under the names shown above. The interval check was also independently implemented with exact rational arithmetic, obtaining 219 row relations, 691 visited boxes and one terminal box for the tracked valuation pattern. In particular the lower bound is a reproducible finite certificate, not an inference from a sampled search.

### `binary_rank7_bound.py`

```python
"""Rank seven. Exact interval proof and residue lifting checks. See README."""

from sympy import Matrix, zeros, eye, symbols, Poly


def v(x):
    def u(n):
        return (n & -n).bit_length() - 1

    return u(int(x.p)) - u(int(x.q)) if x else float("inf")


Z = zeros(7)
for i in range(6):
    Z[i + 1, i] = 1
T = Matrix.hstack(*[((3 * Z + 3 * Z**2 + Z**3) ** i)[:, 0] for i in range(7)])
pairs = [(i, i + r) for r in range(7) for i in range(7 - r)]
D = 21
R = []
for r in range(7):
    for k in range(7 - r):
        M = Z**r * (T - eye(7)) ** k
        b = D + max(r - 2, int(r > 0), int(k >= 5), 2 * int(r >= 2 and r + k >= 4))
        if (r, k) == (0, 4):
            special = len(R)
        R.append([M[j, i] / 2**b for i, j in pairs])
inv = Matrix(R).inv()
target = [18, 16, 12, 10, 6, 4, 0, 0, 5, 7, 11, 12]
# Pivot priorities only. They never restrict the interval search.
samples = [
    [18, 14, 12, 9, 8, 3, 1, 1, 4, 0, 9, 6, 10, 11],
    [34, 25, 22, 13, 16, 1, 1, 0, 0, 1, 0, 17, 12, 23],
    [18, 17, 13, 13, 7, 6, 2, 0, 0, 0, 4, 6, 12, 11],
    [17, 14, 17, 9, 11, 4, 14, 8, 3, 8, 4, 6, 9, 11],
    [17, 14, 11, 8, 5, 2, 1, 0, 0, 1, 4, 7, 10, 13],
    [17, 13, 12, 9, 6, 2, 1, 0, 0, 0, 7, 7, 11, 11],
    [19, 12, 13, 7, 6, 1, 0, 0, 0, 1, 6, 7, 11, 12],
    [18, 16, 12, 10, 6, 4, 0, 0, 0, 0, 5, 7, 12, 12],
]
rows = set()


def collect(B):
    for row in B:
        a = tuple((i, v(x)) for i, x in enumerate(row) if x)
        rows.add(tuple((i, t - a[0][1]) for i, t in a))


raw = Matrix(R).row_join(-eye(28))
collect(raw.tolist())
collect((inv * raw).tolist())
for sample in samples:
    weights = [sample[i] + sample[7 + j] for i, j in pairs] + [0] * 28
    B = raw.tolist()
    for k in range(28):
        m, i, j = min(
            (v(a) + weights[j], i, j)
            for i in range(k, 28)
            for j, a in enumerate(B[i])
            if a
        )
        B[i], B[k] = B[k], B[i]
        for i in range(28):
            if i != k and B[i][j]:
                c = B[i][j] / B[k][j]
                B[i] = [a - c * b for a, b in zip(B[i], B[k])]
    collect(B)
rows = sorted(rows, key=lambda a: (len(a), a))
# Coordinates 0..27 products, 28..55 moments, 56..62 a, 63..69 lambda.
nodes = 0


def visit(L, H):
    global nodes
    nodes += 1
    while True:
        old = L + H
        for k, (i, j) in enumerate(pairs):
            a, b = 56 + i, 63 + j
            L[k] = max(L[k], L[a] + L[b])
            H[k] = min(H[k], H[a] + H[b])
            for u, t in ((a, b), (b, a)):
                L[u] = max(L[u], L[k] - H[t])
                H[u] = min(H[u], H[k] - L[t])
        for row in rows:
            p, q = sorted((L[i] + d, i) for i, d in row)[:2]
            if p[0] < q[0]:
                L[p[1]] += q[0] - p[0]
            h = min(H[i] + d for i, d in row)
            if h < q[0]:
                return
            if h == q[0]:
                choices = [(i, d) for i, d in row if L[i] + d <= h]
                if len(choices) == 2:
                    for i, d in choices:
                        H[i] = min(H[i], h - d)
        if any(l > h for l, h in zip(L, H)):
            return
        if old == L + H:
            break
    todo = [i for i in range(56, 70) if i not in (63, 64) and L[i] != H[i]]
    if not todo:
        assert L[56:63] + L[65:] == target, L
        return
    i = min(todo, key=lambda j: H[j] - L[j])
    mid = (L[i] + H[i]) // 2
    x = H.copy()
    x[i] = mid
    visit(L.copy(), x)
    L[i] = mid + 1
    visit(L, H)


L = [0] * 56 + [1] * 6 + [0] * 8
H = [52] * 28 + [float("inf")] * 28 + [26] * 14
H[28 + special] = 0
visit(L, H)
print("nodes", nodes)
assert nodes == 691
# Scale products and apply invertible integral row operations.
w = [(target + [0])[i] + ([0, 0] + target[7:])[j] for i, j in pairs]
B = [[a * 2**t for a, t in zip(row, w)] for row in R]
for k in range(28):
    m, i, j = min((v(a), i, j) for i in range(k, 28) for j, a in enumerate(B[i]) if a)
    B[i], B[k] = B[k], B[i]
    for i in range(k + 1, 28):
        if B[i][j]:
            c = B[i][j] / B[k][j]
            assert v(c) >= 0
            B[i] = [a - c * b for a, b in zip(B[i], B[k])]
assert any(
    min(map(v, row)) == -1
    and [pairs[j] for j, a in enumerate(row) if v(a) == -1] == [(3, 4), (4, 5), (5, 6)]
    for row in B
)
print("three unit contradiction over F2")
for row in B:
    m = min(map(v, row))
    if m < 0:
        print(m, [pairs[j] for j, a in enumerate(row) if v(a) == m])
rr = [a * 2**t for a, t in zip(R[4], w)]
for row in B:
    m, j = min((v(a), j) for j, a in enumerate(row) if a)
    if m >= 0:
        break
    c = rr[j] / row[j]
    assert v(c) >= 1
    rr = [a - c * b for a, b in zip(rr, row)]
print([(pairs[j], v(a)) for j, a in enumerate(rr) if v(a) <= 0])
assert [(pairs[j], v(a)) for j, a in enumerate(rr) if v(a) <= 0] == [((6, 6), 0)]
# Symbolic verification in F_2(t). Clear denominators before reducing.
U = symbols("u0:7")
V = symbols("v0:7")
t = symbols("t")
c = t * (t + 1)
sub = dict(zip(U + V, (t * c, t * c, c, c, t, t, 1, 0, 0, 1, 1, t + 1, t + 1, c)))
E = []
prec = []
for row in B:
    m = min(map(v, row))
    if m < 0:
        prec.append(-m)
        E.append(sum(U[i] * V[j] for (i, j), a in zip(pairs, row) if v(a) == m))
assert prec == [9, 6, 5, 4, 4, 4, 1, 1]
for e in E:
    assert Poly(e.subs(sub), t, modulus=2).is_zero
J = Matrix(E[:6]).jacobian([U[2], U[1], U[3], V[4], V[3], U[0]])
det = Poly(J.det().subs(sub), t, modulus=2)
print("Jacobian", det.as_expr().factor(modulus=2))
assert det == Poly(t * c, t, modulus=2)
print("All checks passed")
```


### `binary_rank7_witness.py`

```python
# Pure Python. Pair (a,b) denotes a+b*w, w^2+w+1=0.
y = [
    (3670016, 1310720),
    (917504, 3473408),
    (2002944, 1310720),
    (1024, 8192),
    (0, 64),
    (0, 16),
    (1, 0),
]
f = [(0, 0), (0, 0), (1, 0), (96, 0), (640, 640), (-2048, -2048), (4096, 0)]


def mul(x, y):
    a, b = x
    c, d = y
    return a * c - b * d, a * d + b * c - b * d


def add(*args):
    return tuple(map(sum, zip(*args)))


def T(y):
    a = [(0, 0)] * 7
    for c in reversed(y):
        a = [c] + [
            add(
                *(
                    [a[i - 1]] * 3
                    + ([a[i - 2]] * 3 if i >= 2 else [])
                    + ([a[i - 3]] if i >= 3 else [])
                )
            )
            for i in range(1, 7)
        ]
    return a


def val(c):
    return min(((n & -n).bit_length() - 1 if n else float("inf")) for n in c)


def pair(y, r):
    return add(*(mul(a, b) for a, b in zip(y, f[r:])))


assert all(val(a) >= 1 for a in y[:-1])
for k in range(7):
    v = [val(pair(y, r)) for r in range(7)]
    print(k, v)
    assert v[0] >= 21 and min(v[1:]) >= 22
    if k == 4:
        assert v[0] == 21
    y = [(c - a, d - b) for (a, b), (c, d) in zip(y, T(y))]
```


### `binary_rank7_shift.py`

```python
from sympy import Matrix, zeros, eye


def v(a):
    def u(n):
        return (n & -n).bit_length() - 1

    return u(int(a.p)) - u(int(a.q)) if a else float("inf")


Z = zeros(7)
for i in range(6):
    Z[i + 1, i] = 1
I = eye(7)
T = Matrix.hstack(*[((3 * Z + 3 * Z**2 + Z**3) ** i)[:, 0] for i in range(7)])
y = (Z - 2 * (T - 9 * I)).nullspace()[0]
assert y[0] == y[1] == 0 and y[6] == 1
Q = Matrix.hstack(*[(T**i * y) for i in range(5)])
W = Q[2:, :].inv()
H = (Q - I[:, 6] * Matrix([[3 ** (6 * i) for i in range(5)]])) / 2
assert min(map(v, H)) >= 0 and min(map(v, W)) == -22
assert min(map(v, W * (Z * Q)[2:, :])) >= 1
for k in range(1, 7):
    assert min(map(v, W * (Z**k * H)[2:, :])) >= 0
assert min(map(v, W * ((Z + Z**2) * T * Q)[2:, :])) >= 1
F = W * ((I + Z + Z**2) * T * Q)[2:, :]
for j in (4, 8, 12):
    assert (min(map(v, (F**j - I[:5, :5])[:, 0])) == 0) == (j != 8)
print(y.T, "passed")
```

## Integral depth-21 witnesses at ranks eight and nine

Over $\mathbf Z_2$ itself, at $B=3$ and $v_2(j)=2$, depth **21 is attainable at both ranks eight and nine**. This is a strict saving over the exact depth 22 at ranks five, six and seven over $\mathbf Z_2$. It is an upper bound only at the new ranks.

In $A=\mathbf Z_2[z]/z^n$ take $y_n=\sum_{i=0}^{n-1}8^{n-1-i}z^i$. The identity $(8-z)y_n=8^n$ makes the first $z$-shift of the generator divisible by two in the orbit-ideal lattice with ambient scalar $2^{21}$ as soon as $3n\ge22$. This property is preserved on its arithmetic conjugates by dividing by the unit $T^i(z)/z$. The exact detecting functionals, in ascending degree order, are
$$
\begin{aligned}
f_8&=(0,0,0,3822225,3101888,258432,1380352,561152),\\
f_9&=(0,0,0,0,1226241,3614912,792960,3936256,2592768).
\end{aligned}
$$
For $\delta=T-1$ and $T(z)=3z+3z^2+z^3$, $f_n(\delta^4y_n)$ has valuation 21; the other $f_n(\delta^ky_n)$ for $0\le k<n$ have valuation at least 22. Every positive-shift pairing $f_n(z^r\delta^ky_n)$ over the same range has valuation at least 24 (the lower bound 22 would suffice).

For genuine descent put $Y=y_n(N_J)$ and $H=(Y-N_J^{n-1})/2$, and use the first $n$ arithmetic conjugates of $Y(J)$ and $H(K)$ with $2^{21}J$. The primitive top factorization gives $Y|_K=2H|_K$ on the full kernel; both transport directions preserve the modification by the integral annihilator with unit constant coefficient. The functional divided by $2^{21}$ is integral on the exact test, including kernel generators $z T^iy_n/2$, and is a unit on the fourth difference. The multiplier with constant coefficient one is trivial on the marked orbit since $zY_i=2zH_i$ in the test. The resulting reading of $T^iy_n$ is $\binom i4\bmod2$: it holds for the initial basis by the checked difference pairings and continues by the annihilator $(T-1)^n$. Thus every difference of valuation two is detected.

The following standalone Python check reproduces the integral pairings.

```python
def check(f):
    n = len(f)
    def mul(a,b):
        return [sum(a[j]*b[i-j] for j in range(i+1)) for i in range(n)]
    z = [0,3,3,1]+[0]*(n-4)
    columns = [[1]+[0]*(n-1)]
    for _ in range(n-1):
        columns.append(mul(columns[-1],z))
    y = [8**(n-1-i) for i in range(n)]
    for k in range(n):
        for r in range(n):
            q = sum(y[i]*f[i+r] for i in range(n-r))
            assert q % (2**22) == (2**21 if (r,k)==(0,4) else 0)
        y = [sum(y[j]*columns[j][i] for j in range(n))-y[i] for i in range(n)]
check([0,0,0,3822225,3101888,258432,1380352,561152])
check([0,0,0,0,1226241,3614912,792960,3936256,2592768])
```

## Exact bounds within the progression family

Keep $p=2$, $B=3$, and $v_2(j)=2$. Depth **17** is attainable over $\mathbf Z_2$ at every rank $n\ge9$. Depth **13** is attainable at every rank $n\ge14$ over any larger finite unramified coefficient ring. These are geometric upper bounds in the full model; the following sharpness assertion concerns only the progression generator, not arbitrary inherited modifications.

For $c\in2\mathcal O$, $c\ne0,-2$, set
$$s=v_2(c),\qquad h=v_2(c)+v_2(c+2)-1,\qquad D=4h+9.$$
For the prescribed marked progression $y_c=\sum_{r=0}^{n-1}c^{n-1-r}z^r$, the exact conditions for separation at depth at most $d$ are
$$d\ge D,\qquad ns\ge D+1.$$
Over $\mathbf Z_2$ one always has $h\ge2$, and $c=4$ attains $D=17$ beginning at rank nine. In any larger residue field take $c=2\theta$, $\bar\theta\notin\{0,1\}$; then $s=h=1$ and $D=13$ from rank fourteen. The earlier choice $c=8$ gives $D=21$ from rank eight.

### Detector from the four orbit nodes

Let $x_i=(1+c)^{3^{-i}}-1$ using integral two-adic powers. The factorization $c-T^i(z)=(x_i-z)U_i(z)$ has $U_i$ a unit. Since $(c-z)y_c=c^n$, modulo $c^nA$ the conjugate $T^iy_c$ is a unit multiple of the coefficient vector $v(x_i)=(x_i^{n-1},\ldots,x_i,1)$. This follows by comparing coefficients in the kernel of $x_i-z$ in the truncated ring; the scalar is one modulo two by the top coordinate.

For $i\ne a$ the node distance has order $h+v_2(3^{i-a}-1)$ by binary lifting. For $P(X)=\prod_{a=0}^3(X-x_a)$ the four factors have total order at least $4h+9$: among the four consecutive differences there are two odd, one of valuation one, and one divisible by four. Equality occurs precisely at $i\equiv4,5,6,7\bmod8$. The normalized unit residue of a node difference is the same for all nonzero differences, because each exponent difference is even and its odd part reduces to one. Thus a fixed unit normalization gives the reading $\binom i4\bmod2$ after division by $2^D$.

Use the reversed coefficients of $P$ as the functional, padding by initial zeros to length $n$. Every positive-shift orbit pairing gains at least one digit because $x_i\in2\mathcal O$. The congruences hold modulo $2^{D+1}$ by $ns\ge D+1$. To obtain the actual geometric modification, use the conjugate images of $Y=y_c(N_J)$ and $H=(Y-N_J^{n-1})/2$ on $J$ and $K$ respectively, and the ambient $2^DJ$. The primitive highest power gives $Y|_K=2H|_K$, and the integral substitution annihilator gives both directions of stability. In the exact test the positive-shift pairings make the functional integral also on the full-kernel correction generators. Normalization is trivial on each reduced marked conjugate by $zY_i=2zH_i$. Since adding a difference of valuation two flips $\binom i4\bmod2$, the construction detects all comparisons in scope.

For $c=4$ the detector modulo $2^{18}$ is $(0^{n-5},1,114368,5088,87040,114944)$ in ascending degree order, using nodes $(4,151132,141732,117052)$ modulo $2^{18}$. The rank-nine replay gives fourth-difference reading $2^{17}$ and zero on every other initial difference and every positive shift modulo $2^{18}$. For $c=2\omega$ with $\omega^2+\omega+1=0$, independent quadratic integer arithmetic at rank fourteen gives fourth-difference reading $2^{13}$, and zero on all analogous other pairings modulo $2^{14}$. The formula over every larger residue field follows from the node distances, not from extending the quadratic example to fields not containing it.

### Obstruction for this generator below the stated bounds

In any inherited lattice admitting this marked lift, precomposition gives $zy_c\in2L$, and therefore $c^n A\subseteq2L$ by $(c-z)y_c=c^n$. Also $2^{d+1}A\subseteq2L$. If either $d<D$ or $ns\le D$, vector-valued Lagrange interpolation at $x_0,x_1,x_2,x_3$ gives $T^4y_c\equiv y_c\bmod2L$. Indeed the remainder at $x_4$ is divisible by $P(x_4)$ of order $D$, and the Lagrange coefficients are integral with reduction $(1,0,0,0)$ by the node-distance orders. Corrections from the congruence modulo $c^nA$ do not affect the test. Thus no comparison of powers with difference of valuation two separates via that progression. This does not rule out other geometric generators at a lower depth.
