> **Public review draft.** Independent mathematical proof review is pending. The computational checks are reproducible, but this note is not an accepted result and should not be merged into `main` or cited as settled.

# Rank lower bounds for optimal binary depth at every odd base

The cyclotomic gain gives a two-branch closed-form lower bound for every odd base, with stronger finite exclusions at \(B=5,e=2\) and \(B=3,e=3\).

## Analytic theorem

Let
\[
N=2^e,\quad D=N+1,\quad s=v_2(B-1),\quad q=v_2(B+1),
\]
and set
\[
T_0=2^{s+q-1},\qquad C=2^{s-1}-1.
\]
For \(e\ge1\), define
\[
\boxed{\alpha=
\begin{cases}
\dfrac{2N(T_0+C)}{N+2},& NC\le2T_0,\\[6pt]
\dfrac{N(6T_0+4C)}{3N+4},& NC\ge2T_0.
\end{cases}}
\]

In the inherited quotient-point marked model, the first rank attaining the optimal depth \(D\) satisfies
\[
\boxed{n_{\rm first}\ge1+\lceil (N+1)\alpha\rceil.}
\]

The bound holds over every finite unramified coefficient extension with coefficient-linear transport. It is the optimized bound from this weighted-product inequality, without a claim of sharp onset.

## Proof

Write \(r=n-1\), \(A=\mathcal O[z]/z^{r+1}\), and \(S(z)=(1+z)^B-1\). A detecting marked lift \(y\) has \(N+1\) independent initial translates on reduction. Choose a dual functional zero modulo two on the first \(N\) and unit on the next.

Using the reversed coefficient polynomial \(b\) of this functional scaled by \(2^D\), precomposition gives
\[
bS^iy\equiv0\pmod{2^{D+1}}\quad(i<N),\qquad
bS^Ny\equiv2^D\epsilon z^r\pmod{2^{D+1}}.
\]
Here \(\epsilon\) is a unit. Write \(y=cz^r+2f\). Then \(bf\) vanishes modulo \(2^D\) in degrees below \(r\).

Put \(\eta_i=S^i(z)/z\). The \(N\)-th Newton interpolation remainder operator \(\mathcal D_N\) has monomial formula
\[
\mathcal D_N z^j=z^jP_Nh_{j-N}(\eta_0,\ldots,\eta_N),\qquad
P_N=\prod_{a<N}(\eta_N-\eta_a).
\]
The interpolation coefficients are integral. Indeed each difference factors, up to a unit, into initial binary cyclotomic factors. The denominator factors divide the corresponding numerator products by the usual consecutive-interval divisibility count.

The top correction disappears since
\[
v_2(P_N(0))=\sum_{h=1}^Nv_2(B^h-1)
=Ns+\frac N2(q-1)+v_2(N!)\ge D+1.
\]
Thus the degree-\(r\) coefficient of \(b\mathcal D_N f\) has exact order \(N\).

Give two weight one and \(z\) weight \(x>0\). The cyclotomic factor
\[
(1+z)^{2^{a-1}}+1
\]
has exact weight \(\min(1,2^{a-1}x)\). By Gauss multiplicativity the gain is
\[
G(x)=\sum_{h=1}^N\sum_{a=1}^{v_2(B^h-1)}
\min(1,2^{a-1}x).
\]
Counting the multiplicities gives the stated gain formula.

Meanwhile
\[
w_x(b)+w_x(f)\ge\min(D,rx).
\]
The detecting coefficient therefore forces
\[
\min(D,rx)+G(x)\le N+rx.
\]
For every \(x\) with \(G(x)>N\), this implies
\[
r\ge\frac{1+G(x)}x.
\]
The quotient decreases with \(x\), since \(G\) is concave and vanishes at zero. Let \(x_0\) solve \(G(x_0)=N\). Taking the right limit gives \(r\ge D/x_0\).

For the closed form put \(u=T_0x\). On \(0<u\le1\),
\[
\frac{G(x)}N=
(1+C/T_0)u+
\sum_{j=1}^{e-1}2^{-j-1}\min(1,2^ju).
\]
The crossing lies between \(1/4\) and \(1\). At \(u=1/2\) the value is \(1+C/(2T_0)-1/N\) for \(e\ge2\). The two relevant linear segments therefore give precisely \(\alpha=1/x_0\) above. For \(e=1\) the first branch follows directly.

## Stronger finite instances

The generalized interval certificate adds every lower-degree Newton product equation to the Gauss constraints.

| Base | \(e\) | Optimal depth | Analytic first rank ≥ | Certified first rank ≥ |
|---|---:|---:|---:|---:|
| 3 | 2 | 5 | 28 | 37, previous certificate |
| 5 | 2 | 5 | 35 | **41** |
| 3 | 3 | 9 | 59 | **62** |

The two new exclusions replayed as follows.

```text
python binary_gain.py 5 2 39
analytic first rank >= 35
168 173
excluded 562

python binary_gain.py 3 3 60
analytic first rank >= 59
471 413
excluded 548
```

The arguments are base, extension-difference valuation and rank minus one. The interval search uses necessary conditions over arbitrary unramified residue fields, caps valuations at \(D\), branches exhaustively on unresolved sum inequalities and rejects any unclosed box by exception.

## Standalone exact verifier

Save the following as `binary_gain.py` and run with assertions enabled.

```python
"""Binary depth-onset certificate. Python 3.9+, no dependencies.
Usage: python binary_gain.py BASE E TOP_DEGREE
The last argument is rank minus one. A surviving box fails the certificate
and does not establish existence. Run with assertions enabled.
"""

from math import comb

from fractions import Fraction as F
from math import ceil
import sys

B, E, N = map(int, sys.argv[1:])  # N in code is top degree, not digit size.
assert B > 1 and B % 2 and E >= 1 and N >= 2**E


def v2(x):
    return (x & -x).bit_length() - 1


s, q = v2(B - 1), v2(B + 1)
L = 2**E
T = 2 ** (s + q - 1)
C = 2 ** (s - 1) - 1
alpha = (
    F(2 * L * (T + C), L + 2) if L * C <= 2 * T else F(L * (6 * T + 4 * C), 3 * L + 4)
)


def gain(x):
    return sum(
        min(1, (1 << j) * x) for h in range(1, L + 1) for j in range(v2(B**h - 1))
    )


assert gain(1 / alpha) == L
print("analytic first rank >=", 1 + ceil((L + 1) * alpha), flush=True)
D = (1 << E) + 1


def mul(a, b):
    return [sum(a[i] * b[j - i] for i in range(j + 1)) % (1 << D) for j in range(N + 1)]


def sub(a, b):
    return [(x - y) % (1 << D) for x, y in zip(a, b)]


def add(a, b):
    return [(x + y) % (1 << D) for x, y in zip(a, b)]


def val(x):
    return (x & -x).bit_length() - 1 if x else D


one = [1] + [0] * N
eta = [[comb(B**i, j + 1) % (1 << D) for j in range(N + 1)] for i in range(D)]
P = one
rows = []
for k in range(D):
    if k:
        for i in range(k):
            P = mul(P, sub(eta[k], eta[i]))
    # For each Lagrange denominator, pair unit-times-divisibility factors.
    for i in range(k):
        num = sorted(val(B**k - B**r) for r in range(k) if r != i)
        den = sorted(val(abs(B**i - B**r)) for r in range(k) if r != i)
        assert all(x >= y for x, y in zip(num, den))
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
        if k == D - 1 and d == N:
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
        # Gauss weight z=D, 2=N. Every product has weight at least D*N.
        for a in (0, N + 1):
            b = N + 1 - a
            off = min(D * j + N * U[b + j] for j in range(N + 1))
            for i in range(N + 1):
                L[a + i] = max(L[a + i], D - (off + D * i) // N)
        if any(l > h for l, h in zip(L, U)):
            return
        best = None
        for row in rows:
            # Smallest two lower bounds with multiplicity and least upper.
            lo = D
            q = D
            hi = D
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
        raise AssertionError((nodes, L, U))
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


# At least one detector term has order at most D-1.
for i, j, c in target:
    for a in range(D - c):
        for b in range(D - c - a):
            if (i + j - N - 1) * D + (a + b) * N < N * D:
                continue
            L = [0] * M
            U = [D] * M
            L[i] = U[i] = a
            L[j] = U[j] = b
            visit(L, U)
print("excluded", nodes)
```
