# Depth five cannot occur through rank 36

At coefficient 2, base 3 and extension-degree difference of valuation two, the first rank attaining depth five lies in [37,64]. This lower bound covers arbitrary inherited flat quotient-point marked lattices in the primitive tame model over finite unramified coefficients with linear transport. The upper bound is the [separate rank-64 witness](binary-depth-five-rank-64.md). Run the standalone Python replay below with assertions enabled. The exact integer certificate prints 156 218 and excluded 2546. No solver is required.

## From arbitrary lattices to products

By the [geometric test and rank shift](https://github.com/jawest/langlands-atg/blob/66c3140982c0460b5c4054f51859cbd407263c4b/paper/eventual-marked-depth.md), it suffices to exclude rank 36. Write N=n−1, A=O[z]/z^(N+1), T(z)=(1+z)^3−1. We have 32A⊂L⊂A, zL⊂L. Marked reductions are killed by z so the unit normalization factor disappears and L is T-stable. Detection forces (T−1)^4 nonzero on some marked lift y modulo 2L by unipotence. Its first five translates are independent there. Choose ψ:L→O zero modulo two on the first four and unit on the fifth. Let b_i=ψ(32z^(N−i)), b=Σ b_i z^i. The coefficient of degree N−r of b T^a y equals ψ(32 z^r T^a y). Consequently

    b T^a y = 0 mod 64 for a=0,1,2,3
    b T^4 y = 32 ε z^N mod 64 for a unit ε.

For positive shifts this uses zT^a y∈2L. Write y=c z^N+2f, since zy∈2A. The coefficient c need not be even. In degrees below N all b T^a f vanish modulo 32 for 0≤a≤4. Do not impose this in degree N.

## Integral interpolation

Put η_a=T^a(z)/z. Define D_k by subtracting from T^k the evaluation at η_k of the degree <k interpolant on η_0,...,η_(k−1), with data T^a. D_0 is identity. For k≤4 every Lagrange coefficient is integral in O[[z]]. Indeed η_a−η_r is a unit times ((1+z)^(2^t)−1)/z with t=v₂(3^a−3^r). Larger t gives a divisible factor. The script checks the sorted numerator exponents dominate the sorted denominator exponents termwise. Work in power series before truncation.

Writing P_k=∏_(r<k)(η_k−η_r), the monomial formula is

    D_k z^j = z^j P_k h_(j−k)(η_0,...,η_k),

where h is complete homogeneous, zero in negative degree. This is the ordinary divided difference identity. All b D_k f vanish modulo 32 below degree N. The top coefficient of b D_4 f has order exactly four. Indeed P_4(0) has order 1+3+1+4=9, so D_4(c z^N) disappears even before division by two. This is the only top-degree equation needed.

## Hand check at rank 28

Use weight 1 for z and 11/2 for 2 on ordinary polynomial representatives. Put W=wt(b)+wt(f)=wt(bf) by Gauss multiplicativity. Then W≥27 from the low product equations. The only term of P_4 through weight 22 is 2 times an odd unit at z^16, of weight 21.5. Detection at weight 49 forces W≤27.5.

If W=27.5, the initial product is a scalar multiple of P^5 in the graded ring, where P represents two. All lower degrees have order at least five, terms of degree 27 cannot have this weight and higher degrees are too heavy. Thus both initial factors are constant in z, killed on the f side by D_4. If W=27, the initial product is a scalar multiple of Z^27, forcing initial factors Z^i,Z^j up to units. The weight-49 detector coefficient can only come from next terms P³Z^(i−16) or P³Z^(j−16) paired with the other leading term. Their product contributions sum to zero by the degree-11 equation for bf. Their multipliers agree in the residue field since binom(j−16,4)=binom(j,4) modulo two when the shifted exponent exists. All other terms are too heavy or in a different bidegree. This proves the proposed rank-28 exclusion.

## Stronger finite certificate at N=35

Give z weight 5 and two weight N. Again wt(bf)≥5N, so every b_i f_j satisfies 5(i+j)+N(v(b_i)+v(f_j))≥5N. Truncating each valuation at five preserves this inequality and every order comparison below five. This is exact even for zero coefficients.

The script forms every nonempty coefficient row of b D_k f below N modulo 32. A term has order x_i+x_j+c, using separate slots for b and f and known coefficient valuation c. In a zero row a unique minimum below five is impossible. Enumerate every possible detector term of order ≤4 and each pair of endpoint valuations giving this. All other variables start in [0,5].

For each row let p,q denote the two least lower bounds capped at five, and h the least upper bound capped at five. The actual minimum capped at five is at least q. Thus h<q discards a box. If p<q its unique term must reach q, giving x_i+x_j≥q−c. Tighten using opposite upper bounds and iterate together with the Gauss inequalities. If a necessary sum inequality remains unresolved, split on every x_i below the threshold q−c−L_j, raising L_j as required. All larger values form one final branch. The recursion discards only proven contradictions, has no cutoff and raises an exception on any unresolved surviving box. It closes in 2,546 calls. The necessary conditions use no special property of the residue field beyond the unramified valuation.

The same relaxation alone need not exclude larger ranks. No onset equality is claimed.

## Standalone verifier

```python
"""Rank 36 obstruction, no solver. Python 3.9+, assertions enabled."""

from math import comb

N = 35


def mul(a, b):
    return [sum(a[i] * b[j - i] for i in range(j + 1)) % 32 for j in range(N + 1)]


def sub(a, b):
    return [(x - y) % 32 for x, y in zip(a, b)]


def add(a, b):
    return [(x + y) % 32 for x, y in zip(a, b)]


def val(x):
    return (x & -x).bit_length() - 1 if x else 5


one = [1] + [0] * N
eta = [[comb(3**i, j + 1) % 32 for j in range(N + 1)] for i in range(5)]
P = one
rows = []
for k in range(5):
    if k:
        for i in range(k):
            P = mul(P, sub(eta[k], eta[i]))
    # For each Lagrange denominator, pair unit-times-divisibility factors.
    for i in range(k):
        num = sorted(val(3**k - 3**r) for r in range(k) if r != i)
        den = sorted(val(abs(3**i - 3**r)) for r in range(k) if r != i)
        assert all(x >= y for x, y in zip(num, den))
    if k == 4:
        assert val(P[0]) == 5 and P[0] == 0  # exact constant valuation 9
        assert sum(val(81 - 3**r) for r in range(4)) == 9
        assert [
            (j, val(x)) for j, x in enumerate(P) if x and 2 * j + 11 * val(x) <= 44
        ] == [(16, 1)]
    # H[t] = P times the complete homogeneous polynomial of degree t.
    H = [P]
    for i in range(N):
        H.append([0] * (N + 1))
    for t in eta[: k + 1]:
        for i in range(1, N + 1):
            H[i] = add(H[i], mul(t, H[i - 1]))
    P = one
    for d in range(N + 1):
        row = [
            (i, j + N + 1, val(H[j - k][d - i - j]))
            for i in range(d + 1)
            for j in range(k, d - i + 1)
            if H[j - k][d - i - j]
        ]
        if k == 4 and d == N:
            target = row
        elif row and d < N:
            rows.append(row)
print(len(rows), len(target))
M = 2 * (N + 1)
nodes = 0


def visit(L, U):
    global nodes
    nodes += 1
    # No cutoff. Both integer intervals are exhaustively covered.
    while True:
        old = L[:]
        # Gauss weight z=5, 2=N. Every product has weight at least 5*N.
        for a in (0, N + 1):
            b = N + 1 - a
            off = min(5 * j + N * U[b + j] for j in range(N + 1))
            for i in range(N + 1):
                L[a + i] = max(L[a + i], 5 - (off + 5 * i) // N)
        if any(l > h for l, h in zip(L, U)):
            return
        best = None
        for row in rows:
            # Smallest two lower bounds with multiplicity and least upper.
            lo = 5
            q = 5
            hi = 5
            for i, j, c in row:
                m = L[i] + L[j] + c
                if m < lo:
                    q, lo = lo, m
                    u, v, w = i, j, c
                elif m < q:
                    q = m
                if U[i] + U[j] + c < hi:
                    hi = U[i] + U[j] + c
            if hi < q:
                return
            if lo < q:
                L[u] = max(L[u], q - w - U[v])
                L[v] = max(L[v], q - w - U[u])
                if L[u] + L[v] + w < q:
                    best = (u, v, q - w)
        if any(l > h for l, h in zip(L, U)):
            return
        if old == L:
            break
    if not best:
        raise AssertionError((L, U))
    # Necessary inequality x_i+x_j>=m. Last branch groups all larger x_i.
    i, j, m = best
    for x in range(L[i], min(U[i], m - L[j]) + 1):
        l = L[:]
        h = U[:]
        l[i] = x
        l[j] = max(l[j], m - x)
        if x < m - L[j]:
            h[i] = x
        visit(l, h)


# At least one detector term has order at most four.
for i, j, c in target:
    for a in range(5 - c):
        for b in range(5 - c - a):
            if (i + j - N - 1) * 5 + (a + b) * N < N * 5:
                continue
            L = [0] * M
            U = [5] * M
            L[i] = U[i] = a
            L[j] = U[j] = b
            visit(L, U)
assert (len(rows), len(target), nodes) == (156, 218, 2546)
print("excluded", nodes)
```
