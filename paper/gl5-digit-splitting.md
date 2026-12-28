# A low-digit splitting for the GL₅ regular centralizer

## Scope and result

Work in characteristic $p$ with the algebraic unipotent group
$$
U_n=\{1+t_1N+\cdots+t_{n-1}N^{n-1}\},\qquad Nv_j=v_{j-1},\quad Nv_0=0 .
$$
This is the unipotent factor of the regular centralizer in $\mathrm{GL}_n$. Fixed means a polynomial identity, not just fixed by rational points of a finite group. In $\Gamma^m W=(W^{\otimes m})^{\mathfrak S_m}$ let $E(t)$ be the sum of **distinct** words with count vector $t=(t_0,\ldots,t_{n-1})$. Support counts these orbit sums in this fixed Jordan basis. Use weight $r=\sum j t_j$. The invariant space is graded by weight, by giving each group parameter $t_j$ in the group display weight $j$ (the parameters and word counts are independent).

For rank five write the counts as $(a,b,c,d,e)$. Call a count full if it is $-1$ modulo $p$. The **full block** consists of terms with $a,b,c,d$ full. A **reading** at fixed degree and weight groups terms with the same four low digits in $a,b,c,d$ and the same exact $e$, then replaces the first four counts by their floors after division by $p$. We use readings on the residual part only.

**Theorem.**

1. For every odd prime, coordinate projection onto the full block preserves invariants. Removing a digit on that block gives a smaller rank-five problem with identical coefficients and support. In the complement $e\le3$.
2. For $p\ge5$ there are at most **16 residual readings per weight**, and each is a GL₄ invariant. First-order equations still relate the readings. In particular the rank-five invariant space has a basis of support at most **192**, uniformly in the degree and in $p\ge5$. The constant is an upper bound only.
3. For $p=3$ there are at most **10 residual readings**. They admit a two-step filtration with GL₄ invariant readings on its graded pieces. The stronger conjecture that each raw residual reading is invariant is **false**, first at degree 6, weight 4. The splitting and filtration in this characteristic use a finite, all-degree state certificate in §5. They give no unconditional bound here on the support of lifts of those graded pieces.

The argument does not address $p=2$, intrinsic geometry or arithmetic Frobenius.

## 1. Coefficients and the staircase

Write $T_{h,q}$ for the coefficient of $s^q$ on $1+sN^h$, and call $T_{1,q},T_{2,q},T_{3,q},T_{4,q}$ respectively $X_q,Y_q,Z_q,L_q$. Choose move counts $u_i$ from letter $i$ to $i-h$ for $i\ge h$, with $0\le u_i\le t_i$, $\sum u_i=q$. Missing indices have $u_i=0$. The resulting output has counts and coefficient
$$
 t'_j=t_j-u_j+u_{j+h},\qquad
 \prod_{i=h}^{n-1}\binom{t_{i-h}-u_{i-h}+u_i}{u_i}.
$$
Indeed these are the choices of the moved letters in a fixed output word.

It suffices to test each $q$ a power of $p$, including 1. Descend in $h$. On the subspace fixed by all higher curves, the curve of step $h$ acts additively, since its multiplication defect is a product of higher curves by triangular elimination. These subspaces are stable by commutativity. The identity $H_iH_j=\binom{i+j}i H_{i+j}$ for additive action coefficients, followed by addition of digits without carries, proves the test.

For a contributing move put $\bar u_i=u_i\bmod p$ in $[0,p-1]$ and let $f(x)=(-1-x)\bmod p$ in the same range. Lucas gives
$$
 \bar u_i\le f(t_{i-h}-u_{i-h})\le f(t_{i-h})+\bar u_{i-h}.
 \tag{1}
$$
Also $\bar u_i\le t_i$. If every move is divisible by $p$, the coefficients are exactly the corresponding high-digit ones. In a full block all contributing moves are divisible by $p$ by (1) in increasing order of $i$. At fixed degree the final residue is fixed too. The full block itself carries a Frobenius substitution of the smaller action. The question is whether residual inputs can feed its equations.

Throughout, a term *present* means its coefficient in an invariant is nonzero. Every order-one move with nonzero coefficient from a present term needs a different present input at the same output. We use this even if the competing inputs are not uniquely specified.

**Staircase.** In rank five, $e\ge j$ forces the first $j$ counts full for $1\le j\le4$. Indeed the move $4\to j-1$ would otherwise need a competitor moving to an earlier place. This competitor has $e-1$ terminal letters and one earlier count decreased from full, contrary to induction. The same argument works in smaller ranks. In particular $e\le3$ off the full block. Full inputs have zero first-order moves and can never serve as nonzero competitors there.

## 2. The residual budget for $p\ge5$

Except for the single-move case $c=d=e=0$, a contributing $X$ move on a present residual term satisfies
$$
 \bar u_1+\bar u_2+\bar u_3+\bar u_4\le4.
 \tag{2}
$$
Denote these four residues by $i,j,k,l$ and abbreviate $f(a),f(b),f(c)$ by $\alpha,\beta,\gamma$. Thus $i\le\alpha$, $j\le\beta+i$, $k\le\gamma+j$, $l\le e$. A zero source count forbids its move. In the checks below a competing move is found by undoing it on the proposed output.

### Positive $e$

* $e=3$ gives $i=j=k=0$. At $e=2$, $i=j=0$. If $d>0$ and $c$ is nonfull, the $X_1$ move $d\to c$ (letter 3 to 2) can only pair with an $e=3$ input with count $c+1$ full. Undoing either earlier move would lower a full count at $e=2$. Hence $k\le1$.
* At $e=1$, $i=0$. If $d>0$ and $\beta>0$, the $Y_1$ move $d\to b$ requires an $e=2$ input with $b+1,c-1,d-1$. Thus $\beta=1$, $c>0$. If $d=0,c>0$, a nonzero $X_1$ move $c\to b$ requires an $e=1,d=1$ input with $b+1$, so $\beta\le2$. This settles $d=0$ and $d\le2$ in (2).
* Still at $e=1$, let $d\ge3$ and $\gamma>0$. Pair $d\to c$ under $X_1$. Undoing $e\to d$ gives an $e=2$ input with $c+1,d-2$. Undoing $c\to b$ gives an $e=1$ input with $b-1,c+2,d-1$. Since the competing move has nonzero coefficient, $b\not\equiv0$ in the latter case, so $b-1$ is nonfull and its $Y_1$ competitor as above again gives $e=2$ with $c+1,d-2$. Thus $\gamma\le2$. Moreover, if $\beta=1$, the earlier $Y_1$ argument gives an $e=2$ input with $c-1,d-1$, so $c$ is $0$ or $-1$ modulo $p$. The former violates $\gamma\le2$. Hence either $\beta=0,\gamma\le2$ or $\beta=1,\gamma=0$, proving (2).

### $e=0,\ d>0$

* If $\alpha>0$, $Z_1$ on $d\to a$ requires an $e=1$ input with $a+1,b-1,c,d-1$ and $b\not\equiv0$. Thus $\alpha=1$. If $d\ge2$ then $\beta=0$, and if $d=1,c>0$ then $\beta\le1$. If $d\ge3$, in fact $\gamma=0$. Otherwise the $X_1$ move $d\to c$ could not pair. Undoing $b\to a$ would give deficit two at $a$ with positive $d-1$, undoing $c\to b$ would give nonfull $a,b-1$ with $d-1\ge2$, and undoing $e\to d$ would give nonfull $a$ at $e=1$. These bounds give (2), using $k\le d$ for $d\le2$.
* Let $\alpha=0$. For $d\ge2$ one has $\beta\le2$. Indeed if $\beta>0$, the $Y_1$ move $d\to b$ requires $c>0$ and either a nonfull $a-1$ input or an $e=1$ input, both with $b+1,c-1,d-1$. The previous bounds apply except possibly when $c=1,d=2$. In that case use $X_1$ on $c\to b$ instead. A competitor has $b+1$ and either nonfull $a-1,d=2$ or $e=1,d=1$, giving the bound. For $d=1,c\ge2$ the same $c\to b$ move gives $\beta\le3$ because the $b+1$ competitor has either nonfull $a-1,d=1,c-1>0$, or $d=2$, or $e=1,d=0,c-1>0$. For $c<2$ just use $j\le c$. This proves (2) for $d\le2$.
* For $\alpha=0,d\ge3,\beta=2$, one must have $\gamma=0$. Otherwise pair $d\to c$ under $X_1$. A competitor with nonfull $a-1$ requires $\beta=0$, one with $b-1$ would have deficit three at $d-1\ge2$, and one with $e=1$ requires $\beta\le1$ since $d-2>0$. So $j+k\le2j\le4$.
* For $\alpha=0,\beta=1,d\ge4$ the same move if $\gamma>0$ requires either a $b-1,c+2,d-1$ input of deficit two at $b-1$, so $c+2$ is full, or $e=1,c+1,d-2$. In the latter case $d-2\ge2$ and deficit one at $b$ forces $c+1$ to be $0$ or $-1$ modulo $p$ by the positive-$e$ argument using $Y_1$. Thus $\gamma\le2$ and $j+k\le4$. For $d=3$ use $k\le3$.
* Finally $\alpha=\beta=0$ gives $i=j=0$. If $d\ge5$ and $\gamma>0$, the same $d\to c$ move requires one of three inputs. A nonfull $a-1$ input has $c+1$ full. A $b-1$ input has $f(c+2)\le2$ by the preceding case. An $e=1$ input has $f(c+1)\le2$. Thus $\gamma\le4$, as needed. For $d\le4$ use $k\le d$.

### $e=d=0$

Here only $i,j$ occur. If $c>0$ and $\alpha>0$, $Y_1$ on $c\to a$ needs $a+1$ and either $d=1,b-1,c-1$ or $e=1,c-2$. Hence $\alpha\le2$. For $c\le2$ this suffices. For $c\ge3$ the $d=1$ alternative has $b\not\equiv0$ and gives $\beta\le2$, with $\beta=0$ if $\alpha=2$ (then $a+1$ nonfull). The $e=1$ alternative gives $\alpha=1,\beta\le2$. Thus $i+j\le4$. If $\alpha=0,c\ge5$, pairing a nonzero $X_1$ move $c\to b$ requires $b+1$ with either nonfull $a-1,c-1$ or $d=1,c-2$. Hence $\beta\le4$. For $c\le4$ and $\alpha=0$ use $j\le c$.

For $c=d=e=0$ the sole possible move is $i$. In this case (2) need not be used or asserted for unrestricted orders. At a multiple of $p$ the sole move is automatically divisible by $p$.

### Other operators and the reading count

For $Y$ the moves are $c\to a,d\to b,e\to c$. At $e>0$ the first residue is zero. If $e\ge2$ the second also vanishes, and if $e=1$ it is at most one when $d>0$. At $e=0,d>0$ the first two sum to at most two by the bounds above. At $d=e=0$ there is only one move. For $Z$ either there is just one move or $a$ is full and the final move is at most three. For $L$ there is just one move.

Consequently at each positive multiple of $p\ge5$ all move residues are zero. In particular no residual term feeds a full output at the higher tested orders. At order one the full inputs are killed separately, so the residual sum is also killed. Each residual reading is a high-digit GL₄ invariant, since $e<p$. Conversely, those readings together with the order-one equations suffice for residual invariance.

At fixed degree $m=a+b+c+d+e$ and weight $r=b+2c+3d+4e$, knowing $e$ and the residues of $a,b$ determines those of $c,d$, since their two columns in the degree-weight equations have determinant one. The same applies to $a,d,e$ determining $b,c$. The following are upper bounds, allowing overlap.

| Sector | Choices | Readings at most |
|---|---|---:|
| $e=3,2$ | $a,b$ full | 2 |
| $e=1$ | $a$ full and $\beta\le2$, plus $c=d=0$ | 4 |
| $e=0,d\ge2$ | $(\alpha,\beta)=(0,0),(0,1),(0,2),(1,0)$ | 4 |
| $e=0,d=1$ | $\alpha=0,1$ | 2 |
| $e=d=0$ | $\alpha=0,1,2$, plus $c=0$ | 4 |

This proves the bound of 16.

## 3. Why a GL₄ basis bound alone would not suffice

Order one can couple the high-digit readings. Replacing an individual reading by several basis elements need not preserve those equations. We give the stronger estimate needed here.

**Lemma.** For $p\ge5$, *every* GL₄ invariant of a single weight has support at most 12.

First, in GL₃ every invariant of fixed degree and weight is supported on at most two terms, with invariant space at most a line. Indeed $c>0$ forces $a$ full and $c\ge2$ forces $b$ full. Since $a=m-r+c$ and $b=r-2c$, if any $c\ge2$ occurs then all positive $c$ terms have the same residues with full $a,b$. A pure first-two-letter term with nonfull $a$ would require a $c=1$ partner with nonfull $b$ to cancel its $X_1$ move. With full $a$ it has the same residues as the other terms. Hence one removes a digit. Otherwise only $c=0,1$ occur and the $X_1$ equation leaves at most a line, since if $c=1$ has full $a$, the $c=0$ term has nonfull $a$ and positive $b$ if present.

For GL₄ write $(a,b,c,d)$ and fill $a,b,c$ for the full block. We recall the elementary residual bound. A residual term has $d\le2$. At $d=2$ the first two counts are full. At $d=1$ the first is full and, if $c>0$, $\beta\le1$ by pairing $c\to b$ under $X_1$ with $d=2$ if needed. At $d=0,c>0$, nonfull $a$ requires $\alpha=1$ and, for $c>1$, $b$ full by pairing $c\to a$ under $Y_1$ with $d=1,b-1,c-1$. These bounds and (1) force digitwise moves at multiples of $p$ (for $d=0,c>0,\alpha=0$, use the fact that only the $c\to b$ residue could be nonzero under $X$). The pure term has only one possible move. Hence the full block splits and each residual block reads a GL₃ invariant.

At fixed degree and weight, $d=1,2$ give at most one residue block each. For $d=0,c>0$ there are at most two from $\alpha=0,1$. The pure $c=d=0$ term could add one more only if both $d=2$ and a new pure residue are possible (otherwise there are at most four). But when $d=2$ occurs, at $d=0$ all $\alpha=1$ terms have full $b$, by $b=2m-2a-r+d$. A pure term with $\alpha$ outside $\{0,1\}$ needs a $c=1$ partner with $a$ one larger and nonfull $b$. This is impossible. Thus the residual support is at most eight.

It remains to bound accumulation along the chain of full blocks. Suppose full and residual parts are simultaneously nonzero. Let $d_0$ be the common last residue in the full block, and $g=m-r$. Then
$$
 g\equiv-2d_0,\quad r\equiv3d_0-3,\quad
 a=g+c+2d,\quad b\equiv d-d_0-1\ \text{when }a\text{ is full}.
$$
A residual $d=2$ would force $d_0=2$ and $c$ full, impossible. A residual $d=1,c>0$ now has full $b$ (no residual $d=2$ competitor), forcing $d_0=1$ and again $c$ full. At $d=0,c>0$, nonfull $a$ needs a $d=1$ partner, forcing $c=1$. If $a$ is full then $b$ cannot be full, since that would force $d_0=0$ and $c$ full. Its $X_1$ move $c\to b$ needs a partner with nonfull $a-1,c-1$ or a $d=1,c-2$ partner, so $c\le2$.

Thus the simultaneous residual part has at most four terms, with $(c,d)$ in $\{(0,0),(1,0),(2,0),(0,1)\}$. At least one of these terms has full $a$: take $d=1$ if present, otherwise a positive $c$ if present, otherwise the pure term, which has positive $b$ since the full part has positive weight. Write $j=c+2d+1\in\{1,2,3\}$ on this term. Then $g\equiv-j$, and its high counts are
$$
 A=(g+j)/p-1,\qquad B=\lfloor b/p\rfloor.
$$
The high GL₃ reading on this residue is a single pure term since all four candidate pairs have different low $(c,d)$. Thus $B<p^{v_p(A+1)}$ by Lucas applied to $y\to x$. Take $P=p^L$ the least power strictly above $B$. Then $P\mid A+1$.

After removing the full digit, the *other* part has gap and weight
$$
 g'=(g+2d_0)/p,\qquad r'=(r-3(p-1)-3d_0)/p .
$$
Here $g'\equiv0$ or $1\bmod P$ since $2d_0$ is $j$ or $j+p$, and $0\le r'\le B<P$ since $r-b\le4$. No further simultaneous split is possible. Indeed if $L>0$, a gap congruent to $0$ or $1$ modulo $p$ cannot be $-j$ for $1\le j\le3$ when $p\ge5$. If the full block continues, its last residue is $0$ or $(p-1)/2$ respectively. The next gap remains $0$ or $1$ modulo $p^{L-1}$ respectively, and the weight becomes less than $p^{L-1}$. At $L=0$ the weight is zero. So the chain after a simultaneous split contributes at most eight terms. Including the four residual terms proves the lemma.

## 4. Consequence for GL₅ at $p\ge5$

The residual part in one weight now costs at most $16\cdot12=192$ terms, even before choosing a basis. For the full part choose a basis recursively in the smaller GL₅ degree and inflate without increasing support. The direct splitting allows the two bases to be joined, never added termwise. Induct from degree zero and unite across weights. This gives the claimed **basis** bound. No sharpness assertion is intended.

## 5. Characteristic three, a finite proof for all degrees

The proof here uses a finite overestimate of possible terms. It does not truncate the degree. The companion replay implements this certificate in `states`, `cross_moves` and `sieve`.

Retain $a$ modulo three, and for each of $b,c,d,e$ retain its exact value if below three, otherwise $3$ plus its residue. Start with all such representatives satisfying the staircase for the displayed $e$. Repeatedly delete a state if some order-one move of nonzero coefficient has no possible distinct competing state still in the set. More explicitly, for step $h$ and moving letter $i$, require $t_i>0$ and $t_{i-h}+1\ne0$ in the field. Write $u=t-\mathbf e_i+\mathbf e_{i-h}$. A competitor must be $u-\mathbf e_{j-h}+\mathbf e_j$ for $j\ge h$, $j\ne i$, with $u_{j-h}\ne0$ in the field. Take its state using the representatives above, also allowing a larger representative for a large source count that crosses below three. This is exhaustive since each coordinate changes by at most two, so adding one extra three to a large source count already realizes the large alternative. The first coordinate needs only a residue because it is never the source of a move. No deletion can remove a term of an invariant, by induction on deletion rounds.

For a surviving residual representative enumerate all move residues between zero and two bounded by the available counts. Test the low binomial coefficients as in §1. This test is necessary for every lift, since the low digits of the recipients after their own moves are unchanged by adding multiples of three. Record the nonzero residue tuples whose sum is divisible by three. The successive state counts including full states are $976,586,462,382,374$. There are 326 residual states. All cross moves have step one and residue sum three. The complete list uses digits in count order, and move digits in the order $b,c,d,e$.

| Input | Moves | Output |
|---|---|---|
| 02100 | 2100 | 21000 |
| 11010 | 1200 | 22110 |
| 11200 | 1200 | 22000 |
| 12120 | 1110 | 22110 |
| 12210 | 1110 | 22200 |
| 12220 | 1110 | 22210 |
| 20001 | 0201 | 22110 |
| 20220 | 0210 | 22110 |
| 21111 | 0111 | 22110 |
| 21120 | 0120 | 22200 |
| 21211 | 0111 | 22210 |
| 22021 | 0021 | 22210 |

No output is full. Thus the full block splits, since order one itself kills every full input and all higher tested orders preserve the projection on invariants. Also no cross output is a cross input. These are necessary low patterns, not an assertion that each one occurs.

Counting residual reading labels (first four residues and **exact** $e$) gives the following upper bounds, rows indexed by $m\bmod3$ and columns by $r\bmod3$ in order $0,1,2$:
$$
 \begin{pmatrix}10&10&6\\8&5&7\\4&2&4\end{pmatrix}.
$$

The distinction between $e=0$ and $e=3$ matters. Even a digitwise move may send three final letters out of an $e=3$ input. Such an input has low word $22200$ or $22210$ by the staircase and exclusion of the full block. Its digitwise contribution goes to $e=0$ in that same residue when the three letters move. These extra arrows, like every listed cross move, end in one of the five listed output words at **exact** $e=0$. No such target can feed another reading at orders divisible by three.

Project the residual invariant space to all readings except those five targets. Each retained reading satisfies the homogeneous high GL₄ equations since it receives no other contribution at $3Q$ for $Q$ a power of three. On the kernel of this projection each remaining target reading also satisfies those homogeneous equations. This proves the filtration claim. Order-one constraints can still cut down either graded piece. A support bound on the graded pieces does not control the support needed for lifts.

## 6. First failure of independent readings

At $(p,m,r)=(3,6,4)$ the five columns in order are
$$
 E(5,0,0,0,1),\quad E(4,1,0,1,0),\quad E(4,0,2,0,0),\quad
 E(3,2,1,0,0),\quad E(2,4,0,0,0).
$$
The unique line is generated by $(1,1,1,1,-1)$. For clarity the complete nonzero prime-power rows on these columns are

| Operator | Output | Coefficients mod 3 |
|---|---|---|
| $X_1$ | 41100 | 0 1 1 1 0 |
| $Y_1$ | 42000 | 0 2 0 1 0 |
| $X_1$ | 50010 | 1 2 0 0 0 |
| $Y_1$ | 50100 | 1 0 2 0 0 |
| $Z_1$ | 51000 | 1 2 0 0 0 |
| $X_3$ | 51000 | 0 0 0 1 1 |

At the last output, moving two $b$ letters and one $c$ letter in column four gives $\binom52=10\equiv1$. Moving three $b$ letters in column five gives $\binom53=10\equiv1$. The signed contributions cancel. The fifth column's isolated high reading is $-E(0,1,0,0)$, which is not invariant. In particular simply projecting away all mixed movements loses a compulsory coefficient.

The replay checks minimality in degree over characteristic three. It expands the full polynomial action on the transpose ordinary monomial side in every degree from 0 through 6, without the state sieve. For $m<6$, it tests the digitwise part of every pure positive order divisible by three on an entire kernel basis. Since each output has a unique digitwise input residue and $e=3$ is impossible below degree 6 by the staircase, this proves that every isolated high reading is invariant there. The degree-six full matrix has 210 columns and 9,047 nonzero coefficient rows. Its weight-four kernel is a line.

## 7. Replay and limits

Save the code below as `gl5_digit_replay.py` and run `python3 gl5_digit_replay.py` with Python 3.9 or later and no external packages. The ternary state argument is a finite proof over all counts via the representative construction. The same replay at 5 and 7 is a check on the symbolic argument, not the basis for extending it to larger primes. The representation argument uses neither a geometric equivalence nor a Frobenius comparison. It supplies no rank-uniform formula.

An independent implementation of the ternary sieve also recovered the same successive state counts, twelve cross moves, and reading-count matrix. For the rank-four comparison see [the sharp support bound](gl4-sharp-support-eight.md).

```python
#!/usr/bin/env python3
"""GL5 divided powers, unipotent part of the regular centralizer.
Run python3 gl5_digit_replay.py with Python 3.9+. No files or packages needed.
"""
from itertools import product
from collections import defaultdict
from math import comb


def check(ok, *msg):
    if not ok:
        raise AssertionError(msg)


def full(t, p):
    return all(a % p == p-1 for a in t[:4])


def states(p):
    # Exact quotient for first residues, finite overapproximation for support.
    # First count is tested only modulo p. Other counts are stored exactly
    # below p, modulo p with a positive high digit otherwise.
    def label(t):
        return (t[0]%p,)+tuple(x if x<p else p+x%p for x in t[1:])

    def successors(t, h, i, j):
        # Undo the j move after doing i. Inputs differ by at most two
        # in a coordinate, so adding one extra p realizes every large label.
        z=list(t)
        z[i]-=1
        z[i-h]+=1
        if z[j-h]%p == 0:
            return
        z[j-h]-=1
        z[j]+=1
        choices=[[x,x+p] if k and t[k]>=p and x<p else [x]
                 for k,x in enumerate(z)]
        for y in product(*choices):
            yield label(y)

    def admissible(t, alive):
        for h in range(1,5):
            for i in range(h,5):
                if t[i] and (t[i-h]+1)%p:
                    if not any(u in alive for j in range(h,5) if j!=i
                               for u in successors(t,h,i,j)):
                        return False
        return True

    alive=set()
    for t in product(range(p), *[range(2*p) for _ in range(4)]):
        # The first-order staircase, using only guaranteed lower bounds.
        if all(t[i]%p==p-1 for i in range(min(t[4],4))):
            alive.add(t)
    sizes=[len(alive)]
    while True:
        prev=alive
        alive={t for t in prev if admissible(t,prev)}
        if alive==prev:
            break
        sizes.append(len(alive))
    print("p =",p,"successive state counts",sizes)
    return [t for t in alive if not full(t,p)]


def cross_moves(t,p):
    # Necessary low-digit condition for every order divisible by p.
    for h in range(1,5):
        for v in product(*(range(min(p,t[i]+1)) for i in range(h,5))):
            if not sum(v) or sum(v)%p:
                continue
            u=list(t)
            for i,n in enumerate(v,h):
                if comb(u[i-h]+n,n)%p==0:
                    break
                u[i-h]+=n
                u[i]-=n
            else:
                yield h,v,tuple(z%p for z in u)


def digits(t):
    return ''.join(map(str,t))


def sieve(p):
    live=states(p)
    labels=defaultdict(set)
    mixed=set()
    for t in live:
        key=sum(t)%p, sum(i*j for i,j in enumerate(t))%p
        v=tuple(x%p for x in t)
        labels[key].add((v,t[4]))
        check(t[4]<=3,"staircase",t)
        if p>=5 and any(t[2:]):
            budget = 0
            prior = 0
            for x,y in zip(t,t[1:]):
                prior = min(y,p-1,(-1-x)%p+prior)
                budget += prior
            check(budget<=4, "X move budget",t,budget)
        for h,k,w in cross_moves(t,p):
            mixed.add((v,h,k,w))
            check(not full(w,p),"incoming",t,h,k,w)
    print("residual states",len(live),"cross patterns",len(mixed),
          "max slices",max(map(len,labels.values())))
    if p==3:
        counts=[len(labels[m,r]) for m in range(3) for r in range(3)]
        check(counts==[10,10,6,8,5,7,4,2,4],counts)
        print("slice counts by (degree,weight) residue",counts)
        check(len(mixed)==12)
        check({v for v,h,k,w in mixed}.isdisjoint({w for v,h,k,w in mixed}))
        for v,h,k,w in sorted(mixed):
            check(h==1 and sum(k)==3 and w[-1]==0)
            print(digits(v),digits(k),digits(w))
    else:
        check(not mixed and max(map(len,labels.values()))<=16)


# Independent direct check, using the transpose action on ordinary monomials.
# In a fixed order (0..4), the dual variable X_i goes to sum A_j X_(i+j),
# with A_0=1. Pair monomials with distinct-word sums, without factorials.
def words(m,n=5):
    if n==1:
        yield (m,)
    else:
        for i in range(m+1):
            for t in words(m-i,n-1):
                yield (i,)+t


def equations(m,p):
    zero=(0,)*5
    for dst in words(m):
        acc={(zero,zero):1}
        for i,count in enumerate(dst):
            for _ in range(count):
                nxt=defaultdict(int)
                for (key,src),z in acc.items():
                    for j in range(5-i):
                        a,b=list(key),list(src)
                        a[j]+=1
                        b[i+j]+=1
                        nxt[tuple(a),tuple(b)]+=z
                acc={k:z%p for k,z in nxt.items() if z%p}
        rows=defaultdict(dict)
        for (key,src),z in acc.items():
            if sum(key[1:]):
                rows[key[1:]][src]=z
        for k,row in rows.items():
            yield dst,k,row


def kernel(cols,eqs,p):
    piv={}
    for _,_,eq in eqs:
        row=eq.copy()
        while row:
            x=min(row)
            if x not in piv:
                piv[x]={i:z*pow(row[x],-1,p)%p for i,z in row.items()}
                break
            c=row[x]
            for i,z in piv[x].items():
                v=(row.get(i,0)-c*z)%p
                if v:
                    row[i]=v
                else:
                    row.pop(i,None)
    for x in set(cols)-set(piv):
        w={x:1}
        for t in sorted(piv,reverse=True):
            c=-sum(v*w.get(i,0) for i,v in piv[t].items())%p
            if c:
                w[t]=c
        yield w


def wt(t):
    return sum(i*x for i,x in enumerate(t))


def small():
    p=3
    v={(5,0,0,0,1):1,(4,1,0,1,0):1,(4,0,2,0,0):1,
       (3,2,1,0,0):1,(2,4,0,0,0):2}
    for m in range(7):
        eq=list(equations(m,p))
        # positive orders divisible by p on each pure curve
        high=[(o,k,row) for o,k,row in eq
              if sum(x>0 for x in k)==1 and sum(k)%p==0]
        cols=list(words(m))
        ker=list(kernel(cols,eq,p))
        for w in ker:
            for o,k,row in eq:
                check(sum(w.get(i,0)*x for i,x in row.items())%p==0)
        if m<6:
            for w in ker:
                for o,k,row in high:
                    check(not sum(w.get(i,0)*x for i,x in row.items()
                                  if all((a-b)%p==0 for a,b in zip(i,o)))%p,
                          "earlier failure",m,w,o,k)
        else:
            for o,k,row in eq:
                check(sum(v.get(i,0)*x for i,x in row.items())%p==0,"output",o,k)
            c=[t for t in cols if wt(t)==4]
            sub=[(o,k,{i:x for i,x in row.items() if wt(i)==4}) for o,k,row in eq]
            check(len(list(kernel(c,sub,p)))==1)
            row=next(row for o,k,row in eq if o==(5,1,0,0,0) and k==(3,0,0,0))
            vals={t:row[t]*v[t]%p for t in row.keys()&v.keys()}
            check(vals=={(3,2,1,0,0):1,(2,4,0,0,0):2},vals)
            print("signed cubic contributions",vals)
        print("m",m,"columns",len(cols),"coefficient rows",len(eq),"nullity",len(ker))


if __name__=="__main__":
    for prime in (3,5,7):
        sieve(prime)
    small()
    print("PASS")
```
