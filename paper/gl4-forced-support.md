# Forced eight-term invariants for the regular centralizer in GL₄

## Statement

Let $k$ be an algebraically closed field of characteristic $p>0$. On the standard module $W$ use a basis $x,y,z,w$ such that $Nx=0$, $Ny=x$, $Nz=y$, $Nw=z$. The centralizer of $1+N$ in $\mathrm{GL}_4$ is the product of the scalar torus with
$$
U=\{g(A,B,C)=1+AN+BN^2+CN^3\}.
$$
Indeed a commuting operator is determined by its value on the cyclic vector $w$. Write $D_m=\Gamma^m W=(W^{\otimes m})^{\mathfrak S_m}$ and $E(a,b,c,d)$ for the sum of **distinct** words with these letter counts. These orbit sums form the basis in which support is measured. All invariance tests are polynomial identities, with independent parameters.

The torus $\operatorname{diag}(1,s,s^2,s^3)$ normalizes $U$. Consequently $D_m^U$ is graded by the weight $b+2c+3d$. Denote its weight-$r$ space by $I_{m,r}$. Projection to a weight preserves invariants and can only decrease support.

**Theorem.** For every odd prime $p$, every $t\ge1$ and every integer $-3\le\delta\le p-5$, set
$$
n=tp^2,\qquad m=n+2p+\delta,\qquad r=3p+5+2\delta .
$$
Then $I_{m,r}$ is a line. Every nonzero vector on it has the following number of orbit sums.

| $\delta$ | $-3$ | $-2$ | $-1$ | $0$ through $p-5$ |
|---|---:|---:|---:|---:|
| Support | 6 | 7 | 1 | 8 |

Only the columns in the stated range apply. At $p=3$ the first two columns give degrees 12 and 13 for $t=1$. At $p=5$ degree 35 gives eight terms. In characteristic two, $I_{22+16j,13}$ is a line of support seven for every $j\ge0$.

Thus even allowing inhomogeneous vectors, a basis of the full invariant space in these eight-term examples must contain a vector with at least eight terms. The argument does not bound support from above on other weights.

## 1. Reduction and a degree recurrence at fixed weight

Use $\rho(a)=p^{v_p(a+1)}$. The coefficient of $C^j$ on the pure $C$ curve is
$$
\binom{a+j}{j}E(a+j,b,c,d-j).
$$
The map of indices is injective for fixed $j$. By the no-carry criterion of Lucas, the first positive $j$ with nonzero binomial is $\rho(a)$. Hence we may discard precisely the terms with $d\ge\rho(a)$ before imposing any other equation.

Write $X_Q,Y_Q$ for the coefficients of $A^Q,B^Q$ on the respective pure curves. It suffices after the $C$ test to kill the operators $Y_Q$ and then $X_Q$ for $Q$ a power of $p$, including 1. In fact the $B$ curve is additive. On the subspace fixed by the $B,C$ curves the $A$ curve is additive, since its multiplication defect lies in the subgroup they generate. These are stable subspaces since $U$ is commutative. For an additive polynomial action with coefficients $H_i$ one has $H_iH_j=\binom{i+j}{i}H_{i+j}$. Building digits without carries proves the assertion. The three pure curves generate $U$.

The equations used below follow by counting the preimages of any output word. Terms requiring more letters than are available are omitted.
$$
\begin{aligned}
X_Q E(a,b,c,d)
 &=\sum_{i+j+l=Q}
 \binom{a+i}{i}\binom{b-i+j}{j}\binom{c-j+l}{l}
 E(a+i,b-i+j,c-j+l,d-l),\\
Y_Q E(a,b,c,d)
 &=\sum_{i+l=Q}
 \binom{a+i}{i}\binom{b+l}{l}
 E(a+i,b+l,c-i,d-l).
\end{aligned}
$$
Here $i,j,l$ in the first sum count the original $y,z,w$ letters shifted one place. In the second they count the original $z,w$ shifted two places. For $Y_Q$ at a prime power, a surviving term with $i>0$ has $\rho(a)\mid i$ by Lucas. Thus $\rho(a)\mid Q$ and $\rho(a)\mid l$, whence $l=0$ since $d<\rho(a)$. Mixed terms in $X_Q$ cannot in general be discarded by this argument.

**Fixed-weight recurrence.** For $P=p^e>r$ and $m\ge r$, adding $P$ to the $x$ count identifies $I_{m,r}$ with $I_{m+P,r}$, preserving every coefficient and support. More strongly this is a $U$-isomorphism between the subspaces of weights at most $r$ in the two divided powers. Every triple $(b,c,d)$ in the range occurs for both degrees. On any of the pure curves the number $i$ of letters reaching $x$ is at most $r$, and the only coefficient depending on $a$ is $\binom{a+i}{i}$. It is unchanged by $a\mapsto a+P$ by Lucas. All outputs have weight at most the input weight. This proves the claim also for the full action. The scalar character changes with degree. This periodicity is not a recursion for the sum over an increasing range of weights.

## 2. The eight possible terms for odd primes

For $i=0,1$ put
$$
a_i=n-1-ip,\qquad b_i=p-1+2ip,\qquad c_i=p+\delta-ip .
$$
Use the four labels in each row
$$
\begin{array}{ll}
U_i=E(a_i,b_i,c_i,2), & V_i=E(a_i,b_i-1,c_i+2,1),\\
W_i=E(a_i,b_i-2,c_i+4,0), & Z_i=E(a_i-1,b_i,c_i+3,0).
\end{array}
$$
An invalid index denotes an absent term. Both $W_i,Z_i$ always occur. $V_1$ is absent for $\delta=-3$ and $U_1$ is absent for $\delta<0$.

We first prove that an invariant in the marked weight can use no other terms.

1. For $d>0$ the central test requires $a\equiv-1\bmod p$. Also $m-r\le a\le m-r/3$, where $m-r=n-p-5-\delta\ge n-2p$ and $m-r/3=n+p+(\delta-5)/3$. The only possibilities are $a_0,a_1,n+p-1$. The last requires $b=-p-3+d\ge0$ from the weight equations, whereas $d<\rho(n+p-1)=p$.
2. For $a=a_i$ the equations give $b=b_i-2+d$ and $c=c_i+4-2d$. In particular $d\le p-1$ since $c_0+4\le2p-1$. If $d\ge2$, the $Y_1$ move from $w$ to $y$ has coefficient $b+1$. Its only possible competing input has $x$ count $a_i-1$ and positive $w$ count $d-1$, forbidden by the central test. Therefore $b+1\equiv0\bmod p$, forcing $d=2$. The cases $d=2,1$ are $U_i,V_i$.
3. For $d=0$ and $c>0$, if $a\equiv-1\bmod p$ the possibilities are precisely the $W_i$, with the same bound on $a$ as above. Otherwise the $Y_1$ move from $z$ to $x$ must pair with a $V_i$ moving $w$ to $y$, so its input is $Z_i$.
4. The only leftover candidate is $E(m-r,r,0,0)$. For $\delta=-3$ this is already $Z_1$. Otherwise its $X_1$ move to the pure $x,y$ subspace has coefficient $m-r+1\equiv-4-\delta\ne0$. A competing move would require an input with $c=1,d=0$. The only such possibility is $Z_1$ for $\delta=-2$, whose move has coefficient $b_1+1=0$ in $k$. This eliminates the leftover term.

## 3. One small system repeated in two rows

Write $(u_i,v_i,w_i,z_i)$ for the four coefficients. For a row $(a,b,c)=(a_i,b_i,c_i)$ the only possible $Y_1$ destination is $E(a,b,c+2,0)$, giving $-v_i-z_i=0$ if $c\ge-2$. The two $X_1$ destinations are $E(a,b,c+1,1)$ and $E(a,b-1,c+3,0)$. Their equations are
$$
(\delta+1)u_i-v_i=0\quad(c\ge-1),\qquad
(\delta+3)v_i-2w_i-z_i=0 .
$$
These follow from $a\equiv b\equiv-1$, $c\equiv\delta\bmod p$. An absent input has coefficient zero. The two rows have different destinations at order one. In particular row zero has all three equations. Its solution line is spanned by
$$
(u,v,w,z)=
\begin{cases}
\big(-1/(\delta+1),-1,-(\delta+4)/2,1\big)&\delta\ne-1,\\
(1,0,0,0)&\delta=-1 .
\end{cases}
$$

**The coupling at order $p$.** Under $X_p$ the row-zero letters move $p$ copies of $z$ to $y$ with coefficient $+1$ when available. The matching row-one letters move $p$ copies of $y$ to $x$ with coefficient $-1$. The four resulting destinations agree in respective pairs since
$$
(a_1+p,b_1-p,c_1)=(a_0,b_0+p,c_0-p).
$$
Apply the same offsets to each side for $V,W,Z$. These destinations are distinct between labels. A row-zero move is available exactly when its row-one partner exists.

Here are the carry checks needed for this assertion.

* In row zero $b<p$ for each input, and a positive $y$-to-$x$ shift of size below $p$ vanishes except possibly size one in $Z_0$. That size would require $p-1$ moves from $z$, which carry against $b_0-1=p-2$. With no $y$ move, a positive $l$ from $w$ requires $p-l$ moves from $z$, which carry because the available $y$ count in $U_0,V_0$ is at least $l$. The pure $z$ shift has coefficient $\binom{b+p}{p}=1$ modulo $p$.
* In row one the $z,w$ counts sum to at most $p-1$, and for $Z_1$ at most $p-2$. Thus neither zero nor the exceptional single $y$ move can contribute. The pure $y$ shift has coefficient $-1$, as the $p$ digit of $n-1$ and $n-2$ is $p-1$.
* $Y_p$ vanishes. The mixed case was excluded in §1. A row-zero $z$ shift carries into the $p$ digit of $n-1$ or $n-2$, and row one has fewer than $p$ letters $z$. No $w$ count reaches $p$.
* No higher prime powers enter. For $X_Q$ row zero has at most one contributing $y$ move and at most $2p-1$ available $z,w$ letters. In row one the $y$ count is below $3p$, and a nonzero move must be a multiple of $p$ except for possible residue one in $Z_1$. The total shift is at most $3p-1<p^2$ in either row. For $Y_Q$ there are fewer than $p^2$ available letters.

Hence row one must equal row zero on every existing label. Copying those coefficients satisfies the row-one first-order equations as well. For $\delta=-3$ only $-2w_1-z_1=0$ remains, and for $\delta=-2$ the missing $u_1$ is not needed. At $\delta=-1$ row one is zero. For all other allowed $\delta$ the four displayed coefficients are nonzero since $1\le\delta+4\le p-1$. This proves the theorem for odd primes. The exact generator is the sum of both rows with the displayed coefficients, dropping absent labels.

### Explicit sign check

At $p=3,m=12,r=8$, the generator is
$$
-E(8,2,0,2)-E(8,1,2,1)+E(8,0,4,0)+E(7,2,3,0)
+E(5,6,1,0)+E(4,8,0,0).
$$
The last two terms are forced by $X_3$ at $E(8,3,1,0)$ and $E(7,5,0,0)$. Negating that second row produces coefficient $2$ at both destinations. A first-order test alone cannot enforce the coupling. At $p=5,m=35,r=20$, the two rows both have coefficients $(-1,-1,-2,1)$. Their eight distinct terms are all necessary.

## 4. A binary seven-term line

At $p=2,m=22,r=13$, the central test leaves the following twelve columns, numbered in order.
$$
\begin{array}{r|rrrr}
1&(15,4,0,3)&(15,3,2,2)&(15,2,4,1)&(15,1,6,0)\\
5&(14,3,5,0)&(13,6,2,1)&(13,5,4,0)&(12,7,3,0)\\
9&(11,10,0,1)&(11,9,2,0)&(10,11,1,0)&(9,13,0,0)
\end{array}
$$
The left entry is the first column number in its row. In the order $1,6,7,8,12$ the following five outputs successively kill the indicated coefficients, using §1:
$$
Y_1:(15,5,0,2),\quad
Y_2:(15,6,0,1),\quad
Y_2:(15,5,2,0),\quad
Y_2:(14,7,1,0),\quad
X_4:(13,9,0,0).
$$
On the remaining seven columns the complete nonzero equations, with repetitions removed, set the two indicated entries equal.

| Operator | Pairs of column numbers |
|---|---|
| $X_1$ | $(2,3),(3,5),(9,11)$ |
| $Y_1$ | $(3,5),(9,11)$ |
| $X_2$ | $(4,5),(10,11)$ |
| $X_4$ | $(3,9),(4,10),(5,11)$ |

For example $X_2$ on 5 moves one $y$ and one $z$ to produce $(15,3,4,0)$, also reached from 4 by two $z$ moves. This mixed term is essential. The table follows by the two binomial expansions in §1. Its graph is connected, so the sum of the seven remaining orbit sums is the unique line. Taking $P=16>13$ in the recurrence proves the binary family.

## 5. Geometric meaning and scope

For the modular comparison use [Bezrukavnikov, Riche and Rider, *Modular affine Hecke category and regular unipotent centralizer*, Theorem 5.4 and Figure 5.1, Proposition 5.8, Theorem 6.1, Corollary 9.3 and Proposition 9.4](https://arxiv.org/abs/2005.05583). Take split GL₄ over an algebraic closure of a finite field of characteristic different from the coefficient prime $p$, with coefficients an algebraic closure of $\mathbb F_p$. Both lattice quotients by the respective root lattices are free of rank one by summation. The first alternative in Theorem 5.4(1) applies, and the type A₃ table requires $p>1$, including 2.

In the projected Iwahori category write $Z^0$ for the projected central functor. Let $\mathcal L_m$ be the $m$th quotient convolution power of the kernel of monodromy minus identity on $Z^0 W$. Under the equivalence the line has scalar weight $m$, and
$$
\operatorname{Hom}(\mathcal L_m,Z^0D_m)\simeq D_m^U .
$$
Each computed line therefore gives a contribution to this Hom space after the specified identification. The grading uses a normalizing torus, and orbit support depends on the chosen Jordan basis. Neither is asserted to be an intrinsic support invariant of perverse sheaves. The results give no whole-degree count outside the computed slices and no arithmetic Frobenius comparison.

## 6. Exact replay

Save the code below as `gl4_support_replay.py` and run `python3 gl4_support_replay.py` using Python 3.9 or later. No dependencies outside the standard library are needed. The script independently expands the full polynomial action on the reversed ordinary symmetric-power side. Specifically $E(a,b,c,d)$ pairs with $x^d y^c z^b w^a$. Reversal conjugates the transpose of $g$ back to $g$. Thus the coefficients of
$$
x^d(y+Ax)^c(z+Ay+Bx)^b(w+Az+By+Cx)^a
$$
give all equations for the divided invariants. For each lower weight, retaining monomials in $(A,B,C)$ of weighted degree equal to the gap to $r$ is exact because these parameters have weights $(1,2,3)$. No preliminary central test, candidate-column restriction or prime-power truncation is used by this elimination.

The replay checks all coefficients on each proposed vector, each odd-prime single-sign reversal for nontrivial supports, and the rank of the full constraint matrix. There are 26 one-dimensional spaces and 51,918 nonzero coefficient rows. Examples include ranks 9 of 10 columns at $(3,12,8)$, 13 of 14 at $(3,13,10)$, 43 of 44 at $(5,35,20)$, and 20 of 21 at $(2,22,13)$, with triples ordered as $(p,m,r)$. The finite checks supplement the proofs.

As a separate check, elimination using the complete coefficients of the three pure curves tested 106 weight spaces, including primes 11 and 13 and values of $t$ up to 17.

```python
#!/usr/bin/env python3
"""Exact GL4 regular-centralizer weight checks. Python >= 3.9, standard library only.

Run: python3 gl4_support_replay.py
No input, file writes, floating-point arithmetic, or network.
"""
from collections import defaultdict
from functools import lru_cache
from math import comb


def require(condition, why):
    if not condition:
        raise ArithmeticError(why)


def labels(m, w):
    for d in range(min(m, w // 3) + 1):
        for c in range(min(m - d, (w - 3 * d) // 2) + 1):
            b = w - 3 * d - 2 * c
            a = m - b - c - d
            if a >= 0:
                yield (a, b, c, d)


@lru_cache(None)
def moves(p, n, lim, size):
    # From n copies of the same letter, choose i, j, k replacements
    # by the A, B, C terms allowed in the reversed ordinary action.
    out = []
    for i in range(min(n, lim) + 1):
        ci = comb(n, i) % p
        if not ci:
            continue
        for j in range((min(n - i, (lim - i) // 2) if size >= 2 else 0) + 1):
            cij = ci * comb(n - i, j) % p
            if not cij:
                continue
            for k in range((min(n - i - j, (lim - i - 2*j) // 3)
                            if size >= 3 else 0) + 1):
                mult = cij * comb(n - i - j, k) % p
                if mult:
                    out.append((i, j, k, mult))
    return out


def constraints(p, m, weight):
    # No central-letter filter, prime-power shortcut or predicted support.
    # E(a,b,c,d) is dual to x^d y^c z^b w^a. Expand all monomials
    # (w+A z+B y+C x)^a (z+A y+B x)^b (y+A x)^c x^d.
    for low in range(weight):
        gap = weight - low
        for a, b, c, d in labels(m, low):
            rows = defaultdict(dict)
            for i, j, k, u in moves(p, a, gap, 3):
                rem = gap - i - 2*j - 3*k
                for l, r, _, v in moves(p, b, rem, 2):
                    s = rem - l - 2*r
                    if s > c:
                        continue
                    val = u * v * comb(c, s) % p
                    if not val:
                        continue
                    term = (a-i-j-k, b+i-l-r, c+j+l-s, d+k+r+s)
                    key = (i+l+s, j+r, k)
                    row = rows[key]
                    row[term] = (row.get(term, 0) + val) % p
            for key, row in rows.items():
                row = {v: x for v, x in row.items() if x}
                if row:
                    yield (a,b,c,d), key, row


def add_row(piv, row, p):
    v = row.copy()
    while v:
        j = min(v)
        if j not in piv:
            a = pow(v[j], -1, p)
            piv[j] = {k: a*x % p for k, x in v.items()}
            return
        a = v[j]
        for k, x in piv[j].items():
            z = (v.get(k, 0) - a*x) % p
            if z:
                v[k] = z
            else:
                v.pop(k, None)


def odd(p, t, delta):
    A = t*p*p
    m, weight = A + 2*p + delta, 3*p + 5 + 2*delta
    v = {}
    for i in (0, 1):
        a,b,c = A-1-i*p, p-1+2*i*p, p+delta-i*p
        terms = [(a,b,c,2), (a,b-1,c+2,1), (a,b-2,c+4,0), (a-1,b,c+3,0)]
        coeff = ([1,0,0,0] if delta == -1 else
                 [-pow(delta+1,-1,p), -1, -(delta+4)*pow(2,-1,p), 1])
        for term, z in zip(terms, coeff):
            if min(term)>=0 and z % p:
                v[term] = z % p
    support = {-3:6, -2:7, -1:1}.get(delta, 8)
    require(len(v)==support, 'support size')
    return p, m, weight, v


def binary(t):
    v = [(15,3,2,2),(15,2,4,1),(15,1,6,0),(14,3,5,0),
         (11,10,0,1),(11,9,2,0),(10,11,1,0)]
    return 2, 22+16*t, 13, {(a+16*t,b,c,d):1 for a,b,c,d in v}


def check(p, m, w, v):
    cols = set(labels(m, w))
    require(v and set(v)<=cols, 'support outside weight')
    piv, touched = {}, set()
    count = 0
    for dst, key, row in constraints(p, m, w):
        require(row.keys()<=cols, 'grading')
        val = sum(x*v.get(k,0) for k,x in row.items())
        require(val%p==0, ('nonzero coefficient',p,m,w,dst,key,val%p))
        for k in row.keys() & v.keys():
            touched.add(k)
            if p!=2:
                require((val-2*row[k]*v[k])%p!=0, 'sign flip')
        add_row(piv,row,p)
        count += 1
    require(len(cols)-len(piv)==1, ('nullity',p,m,w,len(cols)-len(piv)))
    if len(v)>1:
        require(touched==set(v), 'unused column')
    return len(cols),len(piv),count


def main():
    cases = [odd(p,t,d) for p in (3,5,7) for t in (1,2)
             for d in range(-3,p-4)] + [binary(0),binary(1)]
    nrows = 0
    print(' p   m   wt  columns  rank  support  nonzero coefficient rows')
    for p,m,w,v in cases:
        n,r,rows = check(p,m,w,v)
        nrows += rows
        print(f'{p:2} {m:3} {w:4} {n:8} {r:5} {len(v):8} {rows:12}')
    print(f'PASS: {len(cases)} one-dimensional spaces, {nrows} rows')


if __name__ == '__main__':
    main()
```
