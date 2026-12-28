# Eight is the sharp uniform orbit-support bound for the GL₄ regular centralizer

## The question and result

Let $k$ have prime characteristic $p$. Fix a Jordan basis $x,y,z,w$ of $W$ with $Nw=z$, $Nz=y$, $Ny=x$, $Nx=0$. We use the unipotent factor
$$
 U=\{1+AN+BN^2+CN^3\}
$$
of the regular centralizer in $\mathrm{GL}_4$. Invariance is a polynomial identity in the three parameters, even over a finite field. On $D_m=\Gamma^mW=(W^{\otimes m})^{\mathfrak S_m}$ write $E(a,b,c,d)$ for the sum of distinct words in the four letters with these multiplicities. Measure support in this basis. Give this vector weight $r=b+2c+3d$. The normalizing algebraic torus with weights $0,1,2,3$ grades the invariant space, also seen directly by giving $A,B,C$ weights $1,2,3$ in the polynomial identities.

Define $s_p(m)$ to be the least possible maximum support of an element of a basis of $D_m^U$. Equivalently, it is the least support cutoff whose vectors span. We allow inhomogeneous bases. Projection to any weight preserves invariants and cannot increase support, so one may work weight by weight.

**Theorem.** For every prime $p$,
$$
 \sup_{m\ge0}s_p(m)=8.
$$
Equality occurs in infinitely many degrees for each fixed prime. In particular the eight-term example at $p=5,m=35$ cannot be iterated to force arbitrarily large basis support.

The upper bound is a digit recursion. A full low digit in the first three letters reproduces a smaller GL₄ problem with unchanged support. All remaining coefficients have at most two copies of $w$. For odd primes they split into at most four GL₃ readings. For $p=2$ there is a genuine cross term. An exact identity with the parity operator controls it.

This is about basis support in a chosen frame. It does not bound the support of arbitrary linear combinations, compute the full dimension, or identify a basis-independent support invariant in a geometric category. The scalar torus acts by weight $m$ and is omitted throughout.

## 1. Operators and digit reduction

Write $X_q,Y_q,Z_q$ for coefficients of order $q$ on the three pure parameter curves, respectively. Count preimages of an output word to get
$$
\begin{aligned}
X_q E(a,b,c,d)&=\sum_{i+j+l=q}
 {a+i\choose i}{b-i+j\choose j}{c-j+l\choose l}
 E(a+i,b-i+j,c-j+l,d-l),\\
Y_q E(a,b,c,d)&=\sum_{i+l=q}
 {a+i\choose i}{b+l\choose l}E(a+i,b+l,c-i,d-l),\\
Z_q E(a,b,c,d)&={a+q\choose q}E(a+q,b,c,d-q).
\end{aligned}
$$
Omit unavailable moves. In $X$ the three numbers count moves of $y,z,w$. In $Y$ they count moves of $z,w$. For GL₃ on $x,y,z$ use the same $X,Y$ with $d=0$.

It suffices to kill all three operators at powers of $p$, including 1. The last two curves are additive. On their fixed space the first curve acts additively since the multiplication defect is in the subgroup they generate. Commutativity gives stability. For an additive action $H_iH_j=\binom{i+j}{i}H_{i+j}$, so building digits without carries gives all coefficients. The pure curves generate $U$.

Call an integer **full** if it is $-1$ modulo $p$. If $a$ is full then a nonzero $\binom{a+i}{i}$ requires $p\mid i$, by Lucas. If $a,b,c$ are full, the same reasoning in sequence forces $i,j,l$ divisible by $p$ in every nonzero $X$ move, and likewise in $Y,Z$. The span with residues $(p-1,p-1,p-1,d_0)$ therefore carries exactly the action on the high digits, with parameters raised to $p$. Here and below high digits mean taking the floor after division by $p$ in each coordinate. This gives an invariant-space isomorphism in the indicated residue block, preserving support. The analogous GL₃ assertion fills $a,b$ and fixes the low digit of $c$.

We will also use the following elementary fact. For moves all divisible by $p$, in **any** residue block the coefficients are the corresponding high-digit coefficients by Lucas. Availability is identical. Thus if no other moves contribute at orders $pQ$, the equations in the block are exactly the corresponding high-digit equations. Fixing degree, weight and residues fixes high degree and high weight.

### GL₃ lemma

At each fixed degree and weight the GL₃ invariant space is at most a line, of support at most two. To see this, $c>0$ forces $a$ full by $Y_1$. For $c\ge2$, the $X_1$ move from $z$ has no possible competitor, since the competing $y$ move needs $a-1$ with positive $c$. Thus $b$ is full. At fixed degree $m$ and weight $r$ one has $a=m-r+c$, $b=r-2c$. If a term with $c\ge2$ occurs, all positive $c$ terms have the same residue of $c$ and full $a,b$. A pure $x,y$ term with nonfull $a$ would need a $c=1$ partner with nonfull $b$, impossible. A pure term with full $a$ forces the other $c$ counts to be zero modulo $p$ and hence lies in the same full block. Hence we recurse by removing one digit. Otherwise only $c=0,1$ occur. The $X_1$ equation ties the two coefficients or kills one of them, since when the $c=1$ term has full $a$, the pure term has $a$ one lower and nonzero $y$-move coefficient if present. This proves the lemma by induction, starting at degree zero.

## 2. Splitting off the smaller GL₄ problem

Consider only terms with nonzero coefficient in a fixed homogeneous invariant. At first order:

* If $d>0$ then $a$ is full, by $Z_1$.
* If $d\ge2$ then $b$ is full. The $Y_1$ move from $w$ could only be paired with a term having $a-1$ and $d-1>0$.
* If $d\ge3$ then $c$ is full. To pair the $X_1$ move from $w$, the two possible competitors have either $a-1$ or $b-1$ at $d-1\ge2$.

Separate all terms with $a,b,c$ full. They are killed individually by the order-one operators. At fixed degree their $d$ residue is fixed. We prove below that at every higher prime power no remaining term contributes to this full block. The full part is then independently invariant and reduces by §1 to a smaller degree. The complement, called the residual part, has $d\le2$. It suffices to bound the support of that part in one weight. Adding the two parts is unnecessary for building a basis, since the splitting is linear.

Two more order-one restrictions on the residual part will be useful.

1. For $d=1,c>0$, either $b$ is full or $b\equiv-2$. Indeed a nonzero $X_1$ move from $z$ needs a $d=2$ partner with $b+1$ full. The possible $d=1$ competitor with $a-1$ is forbidden.
2. For $d=0,c>0$ with $a$ nonfull, $Y_1$ requires a partner $(a+1,b-1,c-1,1)$, so $a\equiv-2$ and $b\not\equiv0$. If $c>1$, applying restriction 1 to this partner forces $b$ full.

## 3. Odd primes

For $q=pQ$ every contributing move on the residual part is digitwise, meaning each move count is divisible by $p$. For $Z$ there is no available move. In $Y$, if $d>0$ then $a$ full forces $p\mid i$, hence $l=0$.

For $X$, when $d>0$ again $p\mid i$. A positive $l$ would require $j\equiv-l$. At $d=2$, $b$ full precludes this. At $d=1$ it requires $j\equiv-1$ with $c>0$, which carries against either allowed residue of $b$ since $p$ is odd. Now take $d=0$. If $c=0$ or $a$ is full, the claim is immediate. Otherwise $a\equiv-2$, so the only exceptional possibility is $i\equiv1,j\equiv-1$. This needs $c\ge p-1>1$, whence $b$ full, and the residue $p-2$ of $b-i$ forces a carry.

In particular every surviving move at these orders preserves the four residues. Thus the full block splits off, and each remaining residue block separately reads a GL₃ invariant at high digits, since $d<p$. Each contributes at most two terms by the lemma.

There are at most four such blocks. At each $d=1,2$, fullness of $a$ determines all residues by the degree and weight. At $d=0,c>0$ there are only the two possibilities $a\equiv-1,-2$. The pure $c=d=0$ term adds at most one block, so the only issue is when $d=2$ occurs. In that case all $d=0$ terms with $a\equiv-2$ have full $b$ by the degree and weight equations ($b=2m-2a-r+d$). A pure term with $a$ outside the two allowed residues and $b>0$ would require a $c=1$ partner with $a$ one larger and nonfull $b$ there. This is impossible. At $b=0$ its weight would be zero. This proves the bound $4\cdot2=8$.

## 4. The binary coupling

For $p=2$, all residual terms with $d=2$ have $a,b$ odd and $c$ even. At $d=1$ the residual terms have $a$ odd and $c$ even. Indeed if $c$ is odd, $b$ odd gives a full block and $b$ even requires a $d=2$ partner with odd $c-2$, whose first-order $w$ move is zero. At $d=0,c>0$ a nonfull $a$ requires the partner in §2, so $a$ is even, $b,c$ odd.

The exceptional parity is **$m$ even, $r$ odd**. It contains all residual $d=2$ terms, all $d=1$ terms with even $b$, and all $d=0,c>0$ terms with even $a$. It contains no full block, since full $a,b,c$ imply $m\equiv r$. Outside this parity, the residual $d=1$ terms have full $a,b$, so $X_{2Q},Y_{2Q}$ have only even moves. The residual $d=0$ terms also have only even moves, since $c=0$ or $a$ is full. This proves splitting in every parity. Outside the exceptional parity there are at most three residual blocks ($d=1$, $d=0$ with odd $a$, and possibly a pure term), each costing at most two terms as before.

### 4.1. Two arrays with one common source

In the exceptional parity write the terms as follows, with nonnegative $A,B,C$ and unavailable indices omitted.

| Label | $(a,b,c,d)$ |
|---|---|
| $L$ | $(2A+1,2B+1,2C-2,2)$, only for $C\ge1$ |
| $V$ | $(2A+1,2B,2C,1)$ |
| $Z$ | $(2A,2B+1,2C+1,0)$ |
| $H$ | $(2A+1,2B+1,2C,0)$ |

The pure term is included in $H$. The $Y_1$ equation says $V=Z$ coefficientwise. The $X_1$ equation says $L=V$ for $C\ge1$ and repeats $V=Z$. Call the common array $F$. The arrays $F,H$ in GL₃ notation $E(A,B,C)$ have degree $(m-2)/2$ and weights $(r-3)/2,(r-1)/2$, respectively. Missing weight spaces mean zero.

The $Z$-label outputs under $X_{2Q},Y_{2Q}$ see just the even moves of the $Z$ inputs, since $a$ odd stays odd and $a$ even must stay even to reach these outputs. Thus $F$ is GL₃ invariant. In particular it has support at most two. Let $\Pi$ denote projection onto even third counts $C$ in the high-digit space.

**Coupling identity.** The $H$ outputs under $X_{2Q}$ for $Q\ge1$ are exactly
$$
 X_Q H+\Pi X_{Q-1}F,\qquad X_0=1 .
$$
Here the right side uses GL₃ operators. To check it, write $i=2i'+\epsilon_i$ and similarly for $j$.

* $H$ inputs give $X_QH$.
* $V$ inputs would need $l=1$, $i$ even and $j$ odd. Their last binomial is zero since the original $c$ is even.
* $Z$ inputs need $i,j$ odd. At high digits the result is $X_{Q-1}F$, since after the odd $i$ move one has $b-i=2(B-i')$. The output has high counts $(A+i',B-i'+j',C-j')$.
* $L$ inputs need $l=2$ and even $i,j$. The extra binomial $\binom{2(C-j')}{2}$ multiplies that same high move by $C-j'$ modulo two. At $j'=C$ the coefficient is zero, precisely accounting for the missing move, also when $C=0$.

Adding the last two contributions selects even output count. Hence
$$
 X_1H=\Pi F,\qquad X_QH=0\quad(Q=2,4,8,\dots).
$$

In fact $Y_QH=0$ at every prime power. The only possible extra $H$ contribution to $Y_{2Q}$ is from $L$ with $l=2$. On a nonzero $L$, $C>0$ forces $A$ odd by $Y_1 F=0$, so the original $a$ ends in two full digits. Thus $4\mid i$ and only $Q=1$ can contribute among prime powers. The coefficient then is $B+1$ modulo two. For $C>1$ the GL₃ lemma forces $B$ odd. For $C=1$ and even $B$, $X_1 F=0$ would require a nonzero partner $(A-1,B+2,0)$. That term has both first counts even, so it is outside the image of $X_1$ on GL₃ by the two move coefficients. This contradicts $X_1H=\Pi F$. The extra contribution therefore vanishes.

### 4.2. Support budget

Since $Y_1H=0$, every positive third count in $H$ has odd first count. The even-order $X,Y$ equations therefore have only even moves on $H$, so each residue block is a GL₃ invariant after removing one digit. At fixed weight and degree all positive third counts in $H$ share one residue block. They cost at most two terms. There is at most one additional pure term.

The $L,V,Z$ rows cost at most $3|\operatorname{supp}F|$, saving one if $F$ has a pure term. Thus the only potential excess over eight requires two positive third counts in $F$. Both have odd first count and hence their third counts have the same parity. If odd, $\Pi F=0$ and $H$ itself is GL₃ invariant, costing at most two. If even, each of the two targets $(A,B,C)$ in $\Pi F$ forces the input $(A,B-1,C+1)$ in $H$. Indeed the competing input $(A-1,B+1,C)$ has even first count and positive third count. This exhausts both positive slots with third counts at least three. A pure $H$ term would have even first count because the two positive inputs have odd first count and odd third count. Its $y$ move could neither have a partner of third count one nor appear in $\Pi F$. Its second count is positive by the weight. Thus it vanishes. This completes the upper bound for every prime.

## 5. Sharpness in each characteristic

Here are explicit constructions. In all cases a basis must contain a vector whose projection has a nonzero coefficient at a specified term, and those equations force the rest of the support.

### Odd primes

Take $m=p^3+2p^2$, $r=3p^2+5$. For the two triples
$$
 (A,B,C)=(p^2-1,p-1,p+1),\quad(p^2-p-1,3p-1,1)
$$
put $a=pA+p-1$, $b=pB+p-1$, $c=p(C-1)$. In each row take
$$
 -E(a,b,c,2)-E(a,b-1,c+2,1)-2E(a,b-2,c+4,0)+E(a-1,b,c+3,0).
$$
Sum the two rows. To see invariance, write $u,v,h,z$ for the four coefficients of a row. The order-one equations on it are
$$
 -v-z=0,\qquad u-v=0,\qquad 3v-2h-z=0.
$$
The $Z_1$ operator vanishes. For the higher prime powers §3 applies directly to these terms. The four high-digit readings are each proportional to one of the pairs $(A,B,C)$ or $(A,B,C-1)$ summed over the two triples. Indeed the offsets in $c$ are $0,2,4,3$ and can add at most one to the high count. Both pairs are GL₃ invariant by full-digit inflation of
$$
 E(p-1,0,1)+E(p-2,2,0).
$$
In this last sum the two first-order moves cancel, and the only possible higher move of size two has coefficient $\binom p2=0$ in odd characteristic.

For necessity, the $d=2$ residue block is a GL₃ line after digit removal. It forces both leading terms if either is present. The three displayed equations then force all six companions, even allowing other terms. Indeed $X_1$ at $(a,b,c+1,1)$ has no additional $y$ input by fullness of the first count for $d>0$, $Y_1$ at $(a,b,c+2,0)$ has only the two displayed inputs, and $X_1$ at $(a,b-1,c+3,0)$ lists all three possible inputs. A full block cannot change these equations.

For $p\ge5$ there is also the shorter example $m=p^2+2p$, $r=3p+5$. Use the same row formula with $(A,B,C)=(p-1,0,2),(p-2,2,1)$. All four high-digit readings are proportional to the same displayed GL₃ sum since $4<p$. This includes $(p,m,r)=(5,35,20)$.

### Binary

Take $(m,r)=(50,33)$ and use the arrays in §4. Put ones at
$$
 F:(15,3,6),(11,11,2),\qquad H:(15,2,7),(11,10,3),
$$
with all other entries zero. The two $F$ terms each give one term of each of $L,V,Z$. The high array $F$ is invariant by two full-digit inflations of $E(3,0,1)+E(2,2,0)$, using low residues $(3,3,2)$ modulo four. In the base pair the two first moves cancel and $\binom42=0$ in the field. The $H$ array has $X_1H=F$, $Y_1H=0$, and its high digits $(7,1,3),(5,5,1)$ are another full-digit inflation of the base pair. Thus the higher GL₃ equations on $H$ vanish.

To check sufficiency on all four labels, the order-one equations hold, and the central test on $L$ holds as $A$ is odd. The $L$ outputs at higher orders read the invariant array obtained by lowering the third counts of $F$ by one. This lowering is equivariant on GL₃ divided powers by contraction with the fixed covector $z^*$, dual to multiplication by $z^*$ on ordinary symmetric powers of the dual. The $V,Z$ outputs read $F$, since $L$ cannot feed $V$ at even order ($X$ would require odd $j$ against odd $b-i$, and $Y$ odd $i$). The $H$ outputs vanish by §4.1. Finally a nonzero projection on the first $Z$ term forces both $F$ terms by the GL₃ lemma, all six $L,V,Z$ terms by order one, and both $H$ terms by §4.2.

### Infinite repetitions

For any of the displayed weights $r$ choose $P=p^e>r$. When $m\ge r$, adding $P$ to the first count identifies the two divided-power subspaces of weights at most $r$ in degrees $m$ and $m+P$ as $U$-modules. All triples of remaining counts in range occur, and Lucas leaves the factor $\binom{a+i}{i}$ unchanged because $i\le r$. All outputs have weight at most the input weight. The sharpness examples thus repeat indefinitely without any increase in support.

## 6. Reproducibility and scope

Save the code below as `gl4_eight_replay.py` and run `python3 gl4_eight_replay.py` with Python 3.9 or later. The default run checks $(p,m,r)=(2,50,33),(3,45,32),(5,35,20),(7,63,26)$ with ranks $107/108,101/102,43/44,69/70$ (rank / columns), 16,701 nonzero rows altogether, and 7,128 pairs of binary operator checks. Adding `--long` includes the more expensive $(5,175,80)$ expansion with rank 573 on 574 columns and 285,349 additional nonzero rows. The independent check expands every parameter monomial in the transposed ordinary symmetric action in the marked weights, without any initial column pruning. It also checks the binary coupling as an operator identity on individual test arrays, including noninvariant inputs. The all-degree argument is the proof above, not an extrapolation from these checks.

The centralizer comparison, when applied in the projected modular setting with matching scalar character, transports a Hom space. This proof uses only the framed representation and does not require a comparison of geometric gradings, arithmetic Frobenius, or fixed vectors of a single generator.

A separate direct check of the proposed vectors against all coefficients on the three pure curves passed 16 sharpness cases through prime 23. For the first explicit forced lines and the fixed-weight recurrence, see [the preceding support calculation](gl4-forced-support.md).

```python
#!/usr/bin/env python3
"""Exact GL4 sharp-support controls. Python 3.9+, standard library only.
Run python3 gl4_eight_replay.py. Add --long for (5,175,80). No input files or network required.
"""
import argparse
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



def odd_pair(p, short):
    if short:
        require(p>=5, 'short example needs p>=5')
        triples = [(p-1,0,2), (p-2,2,1)]
        m,r = p*p+2*p,3*p+5
    else:
        triples = [(p*p-1,p-1,p+1),(p*p-p-1,3*p-1,1)]
        m,r = p**3+2*p*p,3*p*p+5
    v = {}
    for A,B,C in triples:
        a,b,c = p*A+p-1,p*B+p-1,p*(C-1)
        terms = [(a,b,c,2),(a,b-1,c+2,1),(a,b-2,c+4,0),(a-1,b,c+3,0)]
        for e,k in zip(terms,[-1,-1,-2,1]):
            v[e] = k%p
    return p,m,r,v


def binary_labels(A,B,C):
    return [(2*A+1,2*B+1,2*C-2,2),(2*A+1,2*B,2*C,1),
            (2*A,2*B+1,2*C+1,0),(2*A+1,2*B+1,2*C,0)]


def binary_pair():
    v = {}
    for A,B,C in [(15,3,6),(11,11,2)]:
        for e in binary_labels(A,B,C)[:3]:
            v[e] = 1
        v[binary_labels(A,B-1,C+1)[3]] = 1
    return 2,50,33,v


def binary_x(e,q):
    # Standard divided-power action. Return support, as the field is F2.
    a,b,c,d = e
    out = set()
    for l in range(min(q,d)+1):
        for i in range(min(q-l,b)+1):
            j = q-i-l
            if j<=c and (comb(a+i,i)*comb(b-i+j,j)*comb(c-j+l,l))%2:
                out.symmetric_difference_update([(a+i,b-i+j,c-j+l,d-l)])
    return out


def binary_coupling():
    # Eq. 4.1 on delta-function F, including C=0, without assuming invariance.
    # Also check the H summand independently. Include non-prime-power Q.
    count = hits = 0
    for A in range(8):
        for B in range(9):
            for C in range(9):
                L,V,Z,H = binary_labels(A,B,C)
                for Q in range(1,B+C+4):
                    actual = binary_x(V,2*Q)^binary_x(Z,2*Q)
                    if C:
                        actual ^= binary_x(L,2*Q)
                    def project(s):
                        return {(a//2,b//2,c//2,0) for a,b,c,d in s
                                if (a%2,b%2,c%2,d)==(1,1,0,0)}
                    rhs = {e for e in binary_x((A,B,C,0),Q-1) if e[2]%2==0}
                    require(project(actual)==rhs, ('F coupling',A,B,C,Q))
                    require(project(binary_x(H,2*Q))==binary_x((A,B,C,0),Q),
                            ('H coupling',A,B,C,Q))
                    hits += bool(rhs)
                    count += 1
    require(hits>0, 'vacuous coupling check')
    print(f'Binary coupling: {count} pairs of checks, {hits} nonzero F readings')


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--long", action="store_true", help="also expand the large p=5 case")
    args = parser.parse_args()
    binary_coupling()
    cases = [binary_pair(),odd_pair(3,False),odd_pair(5,True),odd_pair(7,True)]
    if args.long:
        cases.append(odd_pair(5,False))
    nrows = 0
    print(' p   m   wt  columns  rank  support  nonzero coefficient rows')
    for p,m,w,v in cases:
        require(len(v)==8 and all(v.values()), 'support')
        n,r,rows = check(p,m,w,v)
        nrows += rows
        print(f'{p:2} {m:3} {w:4} {n:8} {r:5} {len(v):8} {rows:12}')
    print(f'PASS: {len(cases)} forced eight-term lines, {nrows} rows')


if __name__ == '__main__':
    main()
```
