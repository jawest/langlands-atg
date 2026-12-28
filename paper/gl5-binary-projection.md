# Binary GL₅ regular centralizer: a square-zero graph and a corrected projection

## Result and conventions

Work over any field of characteristic two. Let $Nv_i=v_{i-1}$ for $i>0$ and $Nv_0=0$. We take invariants of the algebraic unipotent factor $U_n=1+\sum_{h=1}^{n-1}s_h N^h$ of the regular centralizer. The parameters are independent indeterminates. Write $E(t)$ for the sum of **distinct** words with counts $t$ in $\Gamma^m(k^n)$. Its weight is $\sum i t_i$. The normalizing torus grades the invariant space. Write $I_n(m,r)$ for its degree-$m$, weight-$r$ part, and use zero for invalid degrees or weights.

In rank five the counts are $(a,b,c,d,e)$. Let $P$ retain precisely the terms with $a,b,c,d$ all odd. These are the full terms.

**Theorem.**

1. The necessary graph on low readings at even orders has ten directed arrows with no two composable. Each arrow has a nonzero contribution on some genuine invariant at order two on $1+sN$. This is a statement about the separate readings of an invariant before they cancel.
2. The coordinate projection $P$ **fails** to preserve invariants, first at degree 16 and weight 14. Three arrows enter the full node. Their contributions are equal and add to one copy, not zero. There is an infinite family of failures.
3. There is nevertheless an explicit corrected splitting. For $\epsilon=m\bmod 2$ and $r$ even,
$$
 I_5(m,r)\ \simeq\
 I_5\left(\frac{m-4-\epsilon}{2},\frac{r-6-4\epsilon}{2}\right)
 \ \oplus\
 I_3\left(\frac{m-\epsilon}{2},\frac r2\right).
 \tag{1}
$$
The first summand inflates without changing support. The second has an explicit section with at most six terms per source term when $\epsilon=0$, and at most two when $\epsilon=1$. For odd weight the full sector is absent. Both degree parities have the same rank-four two-array description after reindexing, given in §5.

These are identities for the specified algebraic action and Jordan frame. No comparison of geometric objects is used.

## 1. Operators and readings

Write $T_{h,q}$ for the coefficient of $s^q$ on $1+sN^h$, using $X_q,Y_q,Z_q,L_q$ for steps $1,2,3,4$. Order zero is identity, and a step beyond the module has zero positive coefficients. To move $u_i$ of letter $i$ to $i-h$ require $0\le u_i\le t_i$ for $i\ge h$ and $\sum u_i=q$, with other $u_i$ zero. The output and coefficient are
$$
 t'_j=t_j-u_j+u_{j+h},\qquad
 \prod_{i\ge h}\binom{t'_{i-h}}{u_i}.
 \tag{2}
$$
This counts which letters at each destination came from the move. The pure curves generate the group by triangular elimination.

Let $K$ be the intersection of the kernels of the four order-one operators. It is stable under the group since the group is commutative. On $K$ all odd coefficient operators vanish. Indeed, for $g(s)=1+sN^h$, its infinitesimal variation is $g(s)(1+\eta g(s)^{-1}N^h)$ with $\eta^2=0$. The tangent vector is a linear combination of the four powers of $N$, which act infinitesimally by zero on $K$. The derivative of the action on any such vector is zero, proving the claim in characteristic two. In particular weight parity on $K$ is stable.

If $e\ge j$ then the first $j$ counts of a present term in $K$ are odd, for $1\le j\le4$. To prove this inductively, the move from the terminal letter to position $j-1$ needs a competitor if its coefficient is nonzero. Such an input has one fewer terminal letter and a previously odd count lowered by one, contrary to induction. In particular nonfull terms have $e\le3$.

On full inputs every contributing move count is even by (2) in increasing order of $i$. The last low bit is $\epsilon$, so the full node $F_\epsilon$ consists of one inflated rank-five array, with high counts obtained by floor division by two. Every even-order operator there is its half-order counterpart, by Lucas.

On a nonfull input the reading label is
$$
 (a\bmod2,b\bmod2,c\bmod2,d\bmod2,e).
$$
The last count is **exact**, so final 2 and 3 are retained. The high array has four counts $\lfloor(a,b,c,d)/2\rfloor$. If $d<2$ throughout the array we may also use three counts. Denote inflation at a label $s$ by $[s]V$, extending shorter count vectors by zeros. Thus, for example, $[01010]E(i,j,k)=E(2i,2j+1,2k,1,0)$. For a full array use $[F_\epsilon]E(t)=E(2t+(1,1,1,1,\epsilon))$.

Use $\partial_j$ to lower count $j$ by one, with coefficient one and value zero when unavailable. Also use $M_j E(t)=(t_j+1)E(t+\mathbf e_j)$. We index these operators by a letter or by its position starting at zero. In particular $\partial_c$ lowers the third count. These normalizations matter for divided powers.

## 2. Finite certificate in all degrees

Here is the finite argument behind the reading list. Keep $a$ modulo two and for each other count retain $0,1$ exactly and represent larger counts by $2,3$ of the correct parity. Start with representatives satisfying the terminal observation in §1 at the represented terminal count. In testing an order-one move from $i$ of step $h$, if $t_i>0$ and $t_{i-h}$ is even, form $u=t-\mathbf e_i+\mathbf e_{i-h}$. Try every $j\ge h$ distinct from $i$ with $u_{j-h}$ odd. The only possible competing inputs are
$$
 u-\mathbf e_{j-h}+\mathbf e_j.
$$
For each originally large count whose representative drops below two, allow the alternative with two added as well. This covers all lifts because the change is at most two. The first count needs only parity since it never moves out. Repeatedly delete any state having a move without a possible distinct competitor. Induction on deletion rounds proves that no state supporting a vector of $K$ is lost. Full terms are separately killed by the order-one operators and cannot act as competitors.

The successive state counts are $240,176,156,152,148$, leaving 116 nonfull states. Here are their labels by degree and weight parity. For **even weight** the remaining fourth counts $d$ are all less than two, a further checked part of the certificate.

| $m$ parity | $r$ parity | Nonfull labels |
|---|---|---|
| even | even | 00000, 01010, 10001, 10100, 11011 |
| odd | even | 10000, 11010 |
| even | odd | 01100, 10010, 10111, 11000, 11002, 11101, 11103 |
| odd | odd | 10110, 11001, 11100, 11102 |

For even orders keep the low bits of the moves from nonterminal letters, but the **whole** move from the last letter. Test every positive even sum of these numbers bounded by the available counts. For an odd move the recipient after its own move must be even by (2). This low test is necessary for every lift, but imposes no high-bit sufficiency. The table below gives all surviving patterns with step one and no move of two terminal letters. We write the four moves in order $b,c,d,e$.

| Source | Moves | Destination | High pre-operation |
|---|---|---|---|
| 01010 | 1010 | 10100 | identity |
| 01010 | 1100 | $F_0$ | $\partial_c$ |
| 10001 | 0101 | $F_0$ | $\partial_c$ |
| 11011 | 0011 | $F_0$ | identity |
| 01100 | 1100 | 11000 | identity |
| 10110 | 0110 | 11100 | identity |
| 10111 | 0110 | 11101 | identity |

For each of these entries the high contribution at order $2Q$, $Q\ge1$, is $X_{Q-1}$ after the indicated pre-operation. Indeed only the second and third patterns borrow from a high count, each moving one $c$ out of an even count. Availability of the other moves is then the high-digit condition and all low factors are one. The output into $F_0$ has zero high fourth and fifth counts.

There are three more arrows, each with four step labels $h=1,2,3,4$:
$$
 11002\to11000,\qquad 11102\to11100,\qquad 11103\to11101.
$$
They move two terminal letters, with all other move counts even. The contribution at order $2Q$ is
$$
 M_{4-h}\,T_{h,Q-1}.
 \tag{3}
$$
Move the other letters first, then choose the two incoming letters in their final recipient. Lucas gives exactly the coefficient of $M_{4-h}$ on its high count. All remaining contributions are diagonal $T_{h,Q}$ on high arrays.

The replay verifies this list as an exact enumeration of the *necessary* low patterns. There are 19 step-labelled patterns and ten directed arrows. No destination is a source. Full-node internal changes of high terminal count are diagonal operations within that node. The strictly off-diagonal graph has square zero in this convention. The complete operators include diagonal actions and are not asserted to have square zero. Nor is the order-one kernel a direct sum of independently chosen readings.

## 3. The even-weight splitting

Write $m=2n+\epsilon$, $r=2u$. Every element of $K$ in this bidegree has a unique expression
$$
 [F_\epsilon]F+\sigma_\epsilon(D)
$$
where $F$ has rank five, degree $n-2$, weight $u-3-2\epsilon$, and $D$ has rank three, degree $n$, weight $u$. These are arbitrary arrays at this stage. The formulas are
$$
\begin{aligned}
 \sigma_0(D)={}&[00000]D+[01010]\partial_cD+[10001]\partial_cD\\
 &+[11011]\partial_c^2D+[10100]\partial_bD
   +[F_0]\partial_b\partial_c D,\\
 \sigma_1(D)={}&[10000]D+[11010]\partial_cD.
\end{aligned}
\tag{4}
$$
The mixed contraction in the last full term of $\sigma_0$ is padded by zero fourth and fifth counts.

To verify the parametrization, write $D,A,B,C,W$ for readings $00000,01010,10001,11011,10100$. For each order-one operator the following list gives every nonzero output row before the equations are imposed. A row is set equal to zero.

| Operator | Output label | Row |
|---|---|---|
| $X_1$ | 01100 | $\partial_cD+A$ |
| $X_1$ | 11000 | $\partial_bD+W$ |
| $X_1$ | 10010 | $A+B$ |
| $X_1$ | 11101 | $\partial_cB+C$ |
| $Y_1$ | 10100 | $\partial_cD+B$ |
| $Y_1$ | 11110 | $\partial_cA+C$ |
| $Z_1$ | 11000 | $A+B$ |

Here 11110 denotes exact terminal count zero at the output. For odd degree only one equation remains, $X_1$ at 11100, equating the 11010 array with $\partial_c$ of 10000. These rows follow from (2). The full array is unconstrained at order one, so including the mixed contraction in (4) just changes the free coordinate by a linear shear.

**Why the shear works.** On rank three $\partial_c$ commutes with all pure actions. Contraction by the second covector satisfies
$$
 \partial_b X_Q=X_Q\partial_b+X_{Q-1}\partial_c
$$
by applying the covector to $1+sN$, and commutes with higher steps. Thus the arrow into 10100 supplies precisely the correction needed for $\partial_bD$. The three arrows into $F_0$ together give
$$
 X_{Q-1}(\partial_cA+\partial_cB+C)
 =X_{Q-1}\partial_c^2D.
$$
In characteristic two, three equal terms sum to one copy. This is exactly the correction for $\partial_b\partial_cD$. Consequently
$$
 T_{h,2Q}\sigma_\epsilon(D)=\sigma_\epsilon(T_{h,Q}D)
$$
in all steps, with absent steps interpreted as zero for positive order. Odd orders vanish by §1. The same intertwining holds on the separate full inflation. This proves (1) and exhibits a splitting on the entire first-order kernel after Frobenius substitution.

In particular, at even degree and weight the corrected projection of a vector $v$ onto the full invariant summand is
$$
 P(v)+[F_0]\partial_b\partial_cD,\qquad D=\text{the 00000 reading of }v .
$$
It is identity on the full summand. On invariants the **uncorrected** projection works exactly when $\partial_c^2D=0$: necessity follows at $X_2$, sufficiency at all orders by the same identities. For odd degree and even weight the projection already works. At odd weight it is zero since $b+d$ is odd.

## 4. The first failure and its repetitions

Take $j\ge2$, $h=2^j-1$ and $D=E(h,h,2)$ in rank three. It is invariant: the first two counts are full through $j$ bits so every contributing move is a multiple of $2^j$, beyond the available counts. Its second lowering $\partial_c^2D$ is nonzero. Thus (4) gives failures at
$$
 m=2^{j+2},\qquad r=2^{j+1}+6 .
$$
At $j=2$ the generator at $(m,r)=(16,14)$ is
$$
 E(6,6,4,0,0)+E(6,7,2,1,0)+E(7,6,2,0,1)
 +E(7,7,0,1,1)+E(7,4,5,0,0)+E(7,5,3,1,0).
$$
Only the last term survives $P$. Its quadratic output is $E(7,7,1,1,0)$. The other five terms have exactly the same defect. The replay expands the entire four-parameter action on both parts and checks that this quadratic coefficient is the sole nonconstant output on each. The three distinct off-diagonal contributions at that output come from 01010, 10001 and 11011. The whole weight has invariant-kernel dimension one by elimination, rank 46 of 47 columns.

**Minimality.** A failure requires a GL₃ invariant $D$ with some present $(a,b,c)$ with $c\ge2$. Then $a,b$ are odd by the staircase, and $c<2^{v_2(a+1)}$ by the single move $c\to a$ and Lucas. Thus $a\ge3$. In degrees below eight the only possibilities are $(3,1,2)$ and $(3,1,3)$. Neither can occur. In the same degree and weight every positive $c$ term has odd $a$, hence the same parity of $c$ by $a=m_D-r_D+c$. Here $b=r_D-2c$ is odd. The pure term, if present, must also have odd $a$: otherwise its nonzero $b\to a$ move would require a $c=1$ competitor with even $b$. So the whole vector is a full GL₃ inflation. In both cases the indicated high term is $(1,0,1)$. Its $X_1$ move needs a partner $(0,2,0)$, whose $X_2$ output at $(2,0,0)$ has no competitor in degree two and weight two. This is impossible. At degree eight the same necessary conditions leave only $(3,3,2)$ with $c\ge2$. This proves the first failure assertion independently of the full rank computation.

## 5. Odd weights and a two-step filtration

Here is the remaining system, which makes the distinction between arrows and lifts precise. Put $m=2n+\epsilon$ and $R=(r-3-2\epsilon)/2$ for odd $r$. Use rank-four arrays $A,H$ of degree $n-1$ and respective weights $R,R+1$. Put $B=\partial_d A$. The complete parametrization of $K$ is

| Degree parity | Readings | Array |
|---|---|---|
| even | 01100, 10010 | $A$ |
| even | 10111, 11002 | $B$ |
| even | 11103 | $\partial_d B$ |
| even | 11000 | $H$ |
| even | 11101 | $\partial_c A+\partial_d H$ |
| odd | 10110, 11001 | $A$ |
| odd | 11102 | $B$ |
| odd | 11100 | $H$ |

For verification, denote the array at label $s$ by $V_s$. For even degree the distinct order-one equations from (2) are
$$
\begin{aligned}
 V_{01100}&=V_{10010},&
 V_{10111}&=V_{11002},\\
 V_{10111}&=\partial_d V_{01100},&
 V_{11103}&=\partial_d V_{11002},\\
 V_{11101}&=\partial_c V_{10010}+\partial_d V_{11000}.
\end{aligned}
$$
For odd degree they are $V_{10110}=V_{11001}$ and $V_{11102}=\partial_d V_{11001}$. These equations account for every label from §2. In particular the parametrization involves no choices of independent opposite readings.

Since $K$ is stable, it suffices to track its two free coordinates. By §2, for $Q\ge1$ the action of $T_{h,2Q}$ has coordinates
$$
 \left(T_{h,Q}A,\quad T_{h,Q}H+
 \mathbf1_{h=1}X_{Q-1}A+M_{4-h}T_{h,Q-1}\partial_d A\right).
 \tag{5}
$$
Thus the kernel of projection to $A$ is stable and the quotient has ordinary rank-four action with Frobenius substitution. For invariance, $A$ must be invariant. Then $B$ is invariant since contraction with the last covector is equivariant. The **exact** remaining conditions are
$$
 X_1H=A+M_3B,\quad Y_1H=M_2B,\quad Z_1H=M_1B,\quad M_0B=0,
 \qquad T_{h,Q}H=0\quad(Q>1).
 \tag{6}
$$
In particular the last step-four contribution $M_0B$ vanishes automatically on invariant $A$: a positive fourth count forces an odd first count. This also kills $M_0\partial_d B$. Thus the three step-four patterns allowed by the low test do not give nonzero individual contributions on invariants. The analogous step-three pattern from 11103 also vanishes since a fourth count at least two in $A$ forces odd second count. The ten **arrows** are a different statement.

Projection on invariants surjects onto the $A$ satisfying (6) for some $H$, and need not surject onto all invariant arrays. In degrees and weights $(2,3)$ or $(3,5)$ take the scalar $A=1$. Then $B=0$ and $H$ must be zero by degree and weight, contradicting $X_1H=A$. In contrast, at $(4,3)$ or $(5,5)$ take $A=E(1,0,0,0)$ and $H=E(0,1,0,0)$. This solves (6) with $H$ genuinely noninvariant. Thus even in odd weight an independent reading test can discard valid invariants.

## 6. Realized edges and replay

An arrow $s\to t$ is called active here if for a genuine invariant $v$ the $t$ reading of $X_2$ applied to its isolated $s$ reading is nonzero. This does not say that $X_2v$ itself is nonzero. The following controls together exercise all ten arrows.

| Degree, weight | Data |
|---|---|
| 16, 14 | The six-term vector of §4 |
| 4, 3 and 5, 5 | The last pair of §5 |
| 10, 15 and 11, 17 | $A=E(1,1,1,1)$ and $H=0$ |
| 24, 21 | $A=E(7,1,1,2)+E(5,3,3,0)+E(3,7,1,0)$ and $H=E(7,1,0,3)+E(5,3,2,1)+E(3,7,0,1)$ |

For the last case $B=E(7,1,1,1)$, so 11103 contributes at 11101 even though the 11101 input is zero. Its contribution cancels the one from 10111. This is an example of a realized edge without a surviving net defect.

Save the code below as `gl5_binary_projection.py` and run `python3 gl5_binary_projection.py` with Python 3.9 or later and no external packages.

* The finite certificate verifies the state counts, parity list, terminal precision and complete graph. Its role in the all-degree proof is the overestimate justified in §2.
* Independent unfactored moves check 5,568 single-column identities, hitting all 19 low patterns before invariance. The two parametrizations are tested on individual high columns, including noninvariant ones, with 10,560 even-weight checks and 40,128 odd-weight pairs of checks.
* For an independent polynomial check the replay distributes each original letter among all permitted recipients, retaining a multinomial coefficient precisely when the incoming multiplicities have disjoint binary digits. It collects every parameter monomial, checks the complete controls, the first failure and its next family member, and checks actual activity of the ten arrows. It also eliminates on rank-three degrees zero through eight and checks all even degrees and even weights through degree 16 by pure-curve elimination, including the 47-column weight.

The result gives a corrected even-weight splitting, and an exact lifting problem (6) at odd weight. It leaves a general description of the image in (6) open.

An independent direct enumeration also recovered the same 19 step-labelled patterns, and verified that the degree-16 invariant is fixed while its raw projection has exactly the quadratic defect displayed above.

```python
#!/usr/bin/env python3
"""GL5 at 2. Run with Python >=3.9. Only standard library imports."""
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


def tag(t):
    return ''.join(str(x%2) for x in t[:4])+str(t[4])


def edge_data():
    edges = {}
    for x,h,v,y in [("01010",1,"1010","10100"),("01010",1,"1100","11110"),
                    ("10001",1,"0101","11110"),("11011",1,"0011","11110"),
                    ("01100",1,"1100","11000"),("10110",1,"0110","11100"),
                    ("10111",1,"0110","11101")]:
        edges[x,h,tuple(map(int,v))]=y
    for x,y in [("11002","11000"),("11102","11100"),("11103","11101")]:
        for h in range(1,5):
            edges[x,h,(0,)*(4-h)+(2,)]=y
    return edges


def sieve():
    live=states(2)
    labels=defaultdict(set)
    edges={}
    for t in live:
        check(t[4]<=3)
        key=(sum(t)%2,wt(t)%2)
        labels[key].add(tag(t))
        if key[1]==0:
            check(t[3]<=1,"even-weight fourth count",t)
        for h in range(1,5):
            for bits in product(*(range(min(1,t[i])+1) for i in range(h,4)),
                                range(t[4]+1)):
                if not sum(bits) or sum(bits)%2:
                    continue
                u=list(t)
                for i,b in enumerate(bits,h):
                    if (b&1) and (u[i-h]&1):
                        break
                    u[i-h]+=b
                    u[i]-=b
                else:
                    keyedge=(tag(t),h,bits)
                    check(edges.setdefault(keyedge,tag(u))==tag(u))
    check(edges==edge_data(),edges)
    rows=["00000 01010 10001 10100 11011","01100 10010 10111 11000 11002 11101 11103",
          "10000 11010","10110 11001 11100 11102"]
    check([' '.join(sorted(labels[k])) for k in sorted(labels)]==rows)
    check(set(x for x,h,v in edges).isdisjoint(edges.values()))
    print("states",len(live),"residual labels",sum(map(len,labels.values())),
          "patterns",len(edges),"arrows",len({(x,y) for (x,h,v),y in edges.items()}))
    return live


def moves(t,h,q,p):
    if q==0:
        yield t,1
        return
    if h>=len(t):return
    a=list(t)
    def go(i,left,value):
        if i==len(t):
            if not left: yield tuple(a),value
            return
        for k in range(0 if i<len(t)-1 else left, min(left,t[i])+1):
            # the recipient i-h may have shifted out
            b=value*comb(a[i-h]+k,k)%p
            if not b: continue
            a[i]-=k
            a[i-h]+=k
            yield from go(i+1,left-k,b)
            a[i-h]-=k
            a[i]+=k
    yield from go(h,q,1)


def pure(v,h,q):
    out=set()
    for t in v:
        for dst,_ in moves(t,h,q,2):
            out.symmetric_difference_update([dst])
    return out


def wt(t):
    return sum(i*x for i,x in enumerate(t))


def raw(s,t):
    # A residual reading has four high counts. Even-weight small readings
    # have only three. The full reading may have five high counts.
    return tuple(int(bit)+2*x for bit,x in zip(s,t+(0,)*(5-len(t))))


def inflate(s,v):
    return {raw(s,t) for t in v}


def lower(v,i):
    return {t[:i]+(t[i]-1,)+t[i+1:] for t in v if t[i]}


def raise_dp(v,i):
    return {t[:i]+(t[i]+1,)+t[i+1:] for t in v if t[i]%2==0}


def even(D,par):
    if par:
        return inflate("10000",D) | inflate("11010",lower(D,2))
    b,c=lower(D,1),lower(D,2)
    return (inflate("00000",D) | inflate("01010",c) | inflate("10001",c) |
            inflate("11011",lower(c,2)) | inflate("10100",b) |
            inflate("11110",lower(c,1)))


def odd(A,H,par):
    P=lower(A,3)
    if par:
        return (inflate("10110",A) | inflate("11001",A) | inflate("11102",P)
                | inflate("11100",H))
    return (inflate("01100",A) | inflate("10010",A) | inflate("10111",P)
            | inflate("11002",P) | inflate("11103",lower(P,3)) | inflate("11000",H)
            | inflate("11101",lower(A,2)^lower(H,3)))


def check_edges(live):
    # Coefficient-level factorization on individual states and larger lifts.
    edge=edge_data()
    seen=set()
    tests=0
    for base in live:
        for shift in (0,2,6):
            t=tuple(x+shift if i==0 or (i<4 and x>=2) else x
                    for i,x in enumerate(base))
            s=tag(t)
            a={tuple(x//2 for x in t[:4])}
            for h in range(1,5):
                for Q in (1,2,3,4):
                    out=inflate(s,pure(a,h,Q))
                    for (x,j,bits),y in edge.items():
                        if x!=s or h!=j:continue
                        if bits[-1]==2:
                            z=raise_dp(pure(a,h,Q-1),4-h)
                        else:
                            z=a
                            for i,n in enumerate(bits,h):
                                if i<4 and n>int(s[i]):
                                    z=lower(z,i)
                            z=pure(z,h,Q-1)
                        if z:seen.add((x,h,bits))
                        out ^= inflate(y,z)
                    check(out==pure({t},h,2*Q),"edge",t,h,Q,out)
                    tests+=1
    check(seen==set(edge))
    print("single-column factorization checks",tests,"patterns exercised",len(seen))


def words(m,n):
    if n==1:
        yield (m,)
    else:
        for i in range(m+1):
            for t in words(m-i,n-1):
                yield (i,)+t


def check_forms():
    ne=no=0
    for m in range(8):
        for t in words(m,3):
            for par in (0,1):
                v=even({t},par)
                for h in range(1,5):
                    for q in range(1,2*m+par+1):
                        out=even(pure({t},h,q//2),par) if q%2==0 else set()
                        check(pure(v,h,q)==out,"even",t,par,h,q)
                        ne+=1
        for t in words(m,4):
            for par in (0,1):
                for A,H in [({t},set()),(set(),{t})]:
                    v=odd(A,H,par)
                    for h in range(1,5):
                        for Q in range(m+2):
                            # Low-order Lie equations and all even coefficients
                            # on the two-array model, without assuming invariance.
                            z=pure(A,h,Q)
                            y=pure(H,h,Q)
                            if Q:
                                if h==1:y^=pure(A,1,Q-1)
                                y^=raise_dp(pure(lower(A,3),h,Q-1),4-h)
                            check(pure(v,h,2*Q)==odd(z,y,par),"odd",t,par,h,Q,A,H)
                            check(not pure(v,h,2*Q+1),"odd order",t,par,h,Q)
                            no+=1
    print("even model checks",ne,"odd model pairs",no)


def full_action(v):
    # Direct expansion with independent parameters for the whole group.
    # Allocate each input letter to all possible lower letters. For each
    # recipient the multinomial coefficient is odd iff the contributions
    # have pairwise disjoint bits. No low-state sieve is used here.
    out=set()
    for t in v:
        n=len(t)
        acc={((0,)*n,(0,)*(n-1))}
        for i,num in enumerate(t):
            nxt=set()
            for dist in words(num,i+1):
                for dst,exps in acc:
                    if any(x&y for x,y in zip(dist,dst)):continue
                    u=tuple(x+y for x,y in zip(dist+(0,)*(n-i-1),dst))
                    j=tuple(x+y for x,y in zip(dist[-2::-1]+(0,)*(n-i-1),exps))
                    nxt.symmetric_difference_update([(u,j)])
            acc=nxt
        out^=acc
    return out


def defects(v):
    return {(t,a) for t,a in full_action(v) if any(a)}


def basis(m,r):
    # Exact Gaussian elimination in F2. All columns in this weight,
    # every positive pure coefficient, including non-powers.
    cols=[t for t in words(m,5) if wt(t)==r]
    piv={}
    ker=[]
    for t in cols:
        a={(h,q,u) for h in range(1,5) for q in range(1,sum(t[h:])+1)
                    for u,z in moves(t,h,q,2)}
        v={t}
        while a:
            j=min(a)
            if j not in piv:
                piv[j]=a,v
                break
            a^=piv[j][0]
            v^=piv[j][1]
        if not a:ker.append(v)
    return len(cols),ker


def obstruction():
    # Analytic minimality uses the smaller GL3 source. Independently test
    # all its kernel vectors through half-degree 8, without any sieving.
    failures=[]
    for m in range(9):
        piv={}
        for t in words(m,3):
            a=defects({t})
            v={t}
            while a:
                key=min(a)
                if key not in piv:
                    piv[key]=a,v
                    break
                a^=piv[key][0]
                v^=piv[key][1]
            if not a and lower(lower(v,2),2):
                failures.append((m,v))
    check(failures==[(8,{(3,3,2)})],failures)
    v=even({(3,3,2)},0)
    check(v=={(7,7,0,1,1),(7,6,2,0,1),(7,5,3,1,0),(7,4,5,0,0),
              (6,7,2,1,0),(6,6,4,0,0)})
    check(not defects(v))
    proj={t for t in v if full(t,2)}
    check(proj=={(7,5,3,1,0)})
    expect={((7,7,1,1,0),(2,0,0,0))}
    check(defects(proj)==defects(v-proj)==expect,"projected",defects(proj))
    hit={tag(t) for t in v if (7,7,1,1,0) in pure({t},1,2)}
    check(hit=={"11110","01010","10001","11011"},hit)
    for m in range(0,17,2):
        for r in range(0,4*m+1,2):
            n,k=basis(m,r)
            if (m,r)==(16,14):
                check(k==[v])
                saved=n,len(k)
            else:
                for t in k:
                    f={u for u in t if full(u,2)}
                    if f and len(f)!=len(t):
                        check(not defects(f),"earlier failure",m,r)
    n,dim=saved
    print("first failure: m=16 r=14, rank",n-dim,"of",n,
          "full and complementary defects",expect)
    # The same pattern recurs for a=b=2^j-1, c=2. Check j=3 too.
    v=even({(7,7,2)},0)
    check(not defects(v) and defects({t for t in v if full(t,2)}))
    print("larger family member: m=32 r=22, full action verified")


def hits(v):
    # Record off-diagonal contributions of actual source readings at X_2.
    result=set()
    for s in set(map(tag,v)):
        if s[:4]=="1111":
            continue
        src={t for t in v if tag(t)==s}
        for u in pure(src,1,2):
            if tag(u)!=s:
                result.add((s,tag(u)))
    return result


def odd_controls():
    seen=hits(even({(3,3,2)},0))
    for m,r,v in [
        (4,3,{(3,0,0,1,0),(2,1,1,0,0),(1,3,0,0,0)}),
        (5,5,{(3,1,0,0,1),(3,0,1,1,0),(1,3,1,0,0)}),
        (10,15,{(3,3,2,0,2),(3,3,1,2,1),(3,2,3,1,1),(3,2,2,3,0),(2,3,3,2,0)}),
        (11,17,{(3,3,3,0,2),(3,3,2,2,1),(3,2,3,3,0)}),
        (24,21,{(15,3,3,0,3),(15,3,2,2,2),(15,3,0,6,0),(15,2,3,3,1),
                (15,2,2,5,0),(14,3,3,4,0),(11,7,4,2,0),(11,6,6,1,0),
                (10,7,7,0,0),(7,15,0,2,0),(7,14,2,1,0),(6,15,3,0,0)})]:
        check(all(sum(t)==m and wt(t)==r for t in v))
        check(not defects(v),m,r)
        tagA="01100" if m%2==0 else "10110"
        tagH="11000" if m%2==0 else "11100"
        def read(label):
            return {tuple(x//2 for x in t[:4]) for t in v if tag(t)==label}
        A,H=read(tagA),read(tagH)
        check(odd(A,H,m%2)==v,m,r)
        if m in (4,5):check(defects(H))
        if m==24:
            check(A=={(7,1,1,2),(5,3,3,0),(3,7,1,0)})
            check(H=={(7,1,0,3),(5,3,2,1),(3,7,0,1)})
        seen.update(hits(v))
        print("odd weight",m,r,"support",len(v),"max terminal",max(t[4] for t in v))
    check(seen=={(s,y) for (s,h,v),y in edge_data().items()},seen)
    print("all ten directed arrows active on invariant controls at X_2")
    for m,r in ((2,3),(3,5)):
        check(not basis(m,r)[1],"nonliftable",m,r)


if __name__=="__main__":
    check_edges(sieve())
    check_forms()
    obstruction()
    odd_controls()
    print("PASS")
```
