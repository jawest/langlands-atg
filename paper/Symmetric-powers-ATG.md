# Addition in arithmetic tensor geometry for irreducible symmetric powers

**Research note · 27 December 2026**  
Four fixed vertices, diagonal length 2, natural logarithms. All claims about an arbitrary flat use the axioms in [Eto, Definition 3.1](https://arxiv.org/pdf/2612.39031). No modularity assumption is needed.

## What is settled

Let $V=\mathbb Q^2$, $W_m=\operatorname{Sym}^m V$, $d=m+1$ and $w=2\sqrt2$. For a fixed flat $F$, let $C_m(F)$ be the optimal binary addition loss for $\mathrm{SL}_2$-equivariant endomorphisms of $W_m\otimes W_m$. Here the index $m$ indicates the **symmetric power**. The earlier note used this index for the unrestricted tensor power.

**The exact value of $C_2(F)$ remains unresolved here.** For every flat the optimal loss satisfies the following bounds.

$$
\boxed{4\log 3-2\sqrt2\log 4\;\le C_2(F)\le\;(4-2\sqrt2)\log 3}
$$

Numerically this is $0.47341658\ldots$ to $1.28710435\ldots$ nats. The general bound $2\sqrt2\log 2=1.96051628\ldots$ cannot be attained or approached here. In particular the symmetric square and the tensor square behave differently even though both are built from two standard factors.

**The minimum and maximum costs are exact for all $m$.** For nonzero equivariant maps the bounds are attained by edge and diagonal pairings respectively.

$$
\boxed{\min F=w\log d,\qquad \max F=4\log d.}
$$

The gap between the extrema gives an upper bound for the loss. To reach it, the two input costs must approach the minimum while the cost of their **sum** approaches the maximum. The distinction is essential already in dimension three.

For all $m\ge1$ the bounds proved below give

$$
\boxed{(4-\sqrt6-\sqrt2)\log 2\ \le C_m(F)
 \le \min\{(4-w)\log d,\ w\log 2\}.}
$$

The lower constant is $0.09447366\ldots$. The upper bound strictly improves on the general sum axiom through $m=4$. The lower bound stays positive as $m$ tends to infinity. Section 5 gives substantially better finite-dimensional lower bounds.

| $m$ | Leg dimension $d$ | Lower bound | Upper bound | Status |
|---:|---:|---:|---:|---|
| 0 | 1 | 0.000000 | 0.000000 | Exact |
| 1 | 2 | 0.812072 | 0.812073 | Exact |
| 2 | 3 | 0.473416 | 1.287105 | Bounded |
| 3 | 4 | 0.238658 | 1.624145 | Bounded |
| 4 | 5 | 0.201748 | 1.885574 | Bounded |
| 5 | 6 | 0.181482 | 1.960517 | Bounded |
| 6 | 7 | 0.165456 | 1.960517 | Bounded |
| 7 | 8 | 0.183903 | 1.960517 | Bounded |
| 8 | 9 | 0.154927 | 1.960517 | Bounded |
| 9 | 10 | 0.185230 | 1.960517 | Bounded |
| 15 | 16 | 0.156568 | 1.960517 | Bounded |
| 31 | 32 | 0.137275 | 1.960517 | Bounded |
| 63 | 64 | 0.127690 | 1.960517 | Bounded |
| 127 | 128 | 0.123350 | 1.960517 | Bounded |
| 255 | 256 | 0.119969 | 1.960517 | Bounded |
| 1023 | 1024 | 0.114378 | 1.960517 | Bounded |

Decimal lower bounds are rounded down, upper bounds up. The formula in §5 specifies the calculation. These results are deductions in this note. I have not established priority or independently formalised them.

**Reading guide.** Section 2 gives the symmetric-square argument. Section 3 is the main technical proof, an entropy estimate for placed tensors. Sections 4 and 5 give the general lower bounds. Sections 6 and 7 describe the exact optimisation that remains, candidate witnesses and an obstruction to a modular proof.

## 1. The four-leg problem

Use the points $a=(-1,0)$, $a'=(1,0)$, $b=(0,-1)$, $b'=(0,1)$. The first two legs are inputs and the last two are outputs. Write

$$
E_m=\operatorname{End}_{\mathrm{SL}_2}(W_m^{\otimes2}),\qquad
C_m(F)=\sup_{\substack{A,B\in E_m\\ A,B,A+B\ne0}}
\left(F(A+B)-\max\{F(A),F(B)\}\right).
$$

The cost always sees four separate sites. Grouping indices for a matrix calculation leaves the placement unchanged. The supremum is nonnegative by taking $A=B$. No compactness of the rational projective space is assumed.

The same constant is obtained on the integral lattice $\operatorname{Sym}^m\mathbb Z^2$. Indeed, multiply both maps by a common denominator. Equivariance extends over $\mathbb Z$ since the coordinate ring of the split group $\mathrm{SL}_2$ is torsion-free, and multiplying a nonzero tensor by a nonzero rational scalar does not change its cost. Changes of rational basis on individual legs also preserve cost. This allows us to identify $W_m$ with its dual via its invariant nondegenerate bilinear form. For odd $m$ that form is alternating, so orientations of the brackets matter up to signs.

### The ATG facts used

A wire of dimension $q$ is the tensor $\sum_{i=1}^q e_i\otimes e_i$ at two sites. Its cost is their distance times $\log q$. An arbitrary two-site tensor of matrix rank $q$ has the same cost by changes of bases and removal of unused coordinates.

- Products add costs. Local linear maps cannot increase the cost of a nonzero result. At a common point, legs can be grouped and contracted. Hence any network of wires gives an upper bound by the sum of its wire costs.
- A common label with $q$ values shared at all four vertices costs $w\log q$, where $w$ is half the perimeter. The sum axiom gives $C_m(F)\le w\log 2$.
- For a direct sum with disjoint summand spaces on every leg, $R(T)=\exp(F(T)/w)$ is additive, with $R(0)=0$. In particular a direct sum of $N$ equal-cost nonzero tensors has cost equal to that common cost plus $w\log N$.
- Moving all four legs from the centre gives $F(T)\le4\log d$ for any nonzero tensor of this format. A pair of diagonal wires attains equality.

These are [Eto, §§3.1–3.3 and 7.2–7.3](https://arxiv.org/pdf/2612.39031), including Theorems 3.4, 3.5, 7.6 and 7.7. The proofs below use the lengths of the specified segments. They require no rotational symmetry of a flat.

## 2. The symmetric square

Write $[ij]$ for the determinant of two variable vectors in $V$. Number $a,a',b,b'$ as $1,2,3,4$ and set

$$
x=[13][24],\qquad y=[14][23],\qquad z=[12][34]=x-y.
$$

The last identity is the Plücker relation. Use the polynomial realisation of the four dual symmetric powers. The degree-$m$ powers $x^m,y^m,z^m$ are the two edge pairings and the diagonal pairing, respectively. Each bracket to the $m$th power gives a two-leg tensor of rank $m+1$, by its binomial expansion. Write $L=w\log d$ and $M=4\log d$.

### The standard representation as a check

For $m=1$, $F(x)=F(y)=L$ and $F(x-y)=M$. By the minimum theorem in §3, $C_1(F)=M-L=(4-w)\log 2$. For $m=0$ every nonzero cost is zero, so $C_0(F)=0$.

### Why the old witness fails and what replaces it

For $m=2$ put $H=x^2$, $J=y^2$, $D=z^2$ and $Q=xy$. The maps $H,J,D$ are independent. Indeed $x,y$ can take arbitrary rational values by fixing the first two vectors as a basis and varying the last two. The three-dimensional space $E_2$ is spanned by these maps. Equivalently $W_2^{\otimes2}$ has constituents of highest weights $4,2,0$, once each.

The difference $H-J$ belongs to the edge span and cannot equal $D$. As an operator it is, up to compatible identifications and scalar, the alternating map $I-s$ of rank three. The earlier rank-one argument has stopped working.

The useful replacement is

$$
D=H+J-2Q,\qquad F(H)=F(J)=L,\qquad F(D)=M.
$$

The tensor $Q$ is obtained from one two-dimensional wire on each of the four sides followed by polynomial multiplication at each vertex. Therefore $F(Q)\le4\sqrt2\log2=w\log4$. Put $C=C_2(F)$. Two uses of the definition yield

$$
M\le\max\{L+C,w\log4\}+C.
$$

It follows that $C\ge\min\{(M-L)/2,M-w\log4\}=M-w\log4$. The upper bound $C\le M-L$ follows from §3. This proves the claimed interval.

**A concrete two-test certificate.** At least one of the pairs $(H,J)$ and $(H+J,-2Q)$ has loss at least $0.47341658\ldots$. Measuring the two individual costs $F(H+J)$ and $F(Q)$ would replace this guarantee by the exact larger of the two observed losses. The identity alone does not show which pair wins or that either optimises the whole problem.

## 3. The sharp minimum for every symmetric power

The main difficulty is a lower bound that also works when neither edge flattening is invertible. The proof uses the tight-support hashing method of [Christandl, Vrana and Zuiddam, §3](https://arxiv.org/pdf/1609.07476). Two features matter here. We count collisions against edges of a prescribed joint type, and we use both edge pairings as auxiliary tensors whose costs cancel exactly. The following proof includes the counting argument. Its aim is to isolate many independent copies on which the cost of a common label can be read off exactly.

### 3.1 A lemma for four blocks of indices

On each leg, split its vector space into a direct sum of spaces indexed by letters. For a four-letter tuple $s$, denote the corresponding subtensor by $T_s$. The support $S$ consists of the tuples for which $T_s\ne0$. It is **tight** if there are injective integer labellings $\alpha_i$ of the four alphabets such that

$$
\sum_{i=1}^4\alpha_i(s_i)=0\qquad(s\in S).
$$

Thus any three letters determine the fourth. Let $P$ maximise entropy on $S$ with four prescribed one-leg marginals, each of the same entropy $h$. Assume the marginals are feasible and rational. Entropy is $H(p)=-\sum p_i\log p_i$.

**Lemma.** For every flat,

$$
F(T)\ \ge\ wh+\sum_{s\in S}P(s)F(T_s).
\tag{1}
$$

The blocks do not have to be one-dimensional. When they are, their nonzero costs vanish.

### 3.2 The two balancing parameters

Fix $\eta>0$. Take a rational distribution $P'$ with the same marginals and $H_0=H(P')\ge H_*- \eta$, where $H_*=H(P)$. Such approximations can converge to $P$ because the feasible polytope is rational. Put

$$
p_x=\min\{H(P'_{13}),H(P'_{24})\},\qquad
p_y=\min\{H(P'_{14}),H(P'_{23})\}.
$$

Any minimising pair for $p_x$ meets one for $p_y$ in a single leg. By entropy submodularity and tightness,

$$
p_x+p_y\ge H_0+h.
\tag{2}
$$

For instance $H(13)+H(14)\ge H(1)+H(134)=h+H_0$. This is the reason that two auxiliary orientations suffice.

Set $e_x=H_*-p_x$, $e_y=H_*-p_y$ and $t=(H_*-h)/2$. Choose nonnegative real numbers $u,v$ such that

$$
u-v=e_y-e_x,\qquad u+v\ge 2t.
$$

Add a common positive quantity if necessary so both are strictly positive. Write

$$
\Theta=t+(u+v)/2.
$$

Equation (2) implies

$$
e_x+u,\ e_y+v\le\Theta+\eta/2,\qquad H_*-h\le\Theta.
\tag{3}
$$

Take $n$ copies of $T$ and append $n_x$ copies of the two binary wires on matching $13,24$, and $n_y$ copies of the two binary wires on matching $14,23$. Take $n_x\log2=nu+O(1)$ and $n_y\log2=nv+O(1)$. All three lengths are chosen to permit the exact types below, along a sequence with $n\to\infty$. Each pair of wires has cost $w\log2$. Its support is tight by using opposite signs for the binary labels on the two ends of each wire.

### 3.3 Target words and their competitors

Restrict each leg to words of the prescribed marginal type in the first $n$ positions and balanced binary type in each auxiliary group. A **type** is the empirical distribution of letters. An edge is a supported tuple of four words. Call an edge a target if its joint type is $P'$ in the first group and uniform on the four allowed tuples in each auxiliary group.

By multinomial counting the number of targets is

$$
\exp\{n(H_0+2u+2v)+o(n)\}.
$$

Fix a target. A competitor is any other supported edge sharing at least one whole word with it, subject to the one-leg type restrictions. Its joint types are free. Form a four-row matrix by subtracting, position by position, the integer labels of the target from the competitor's labels. The rows sum to zero and one is zero, so its rank is 1 or 2. All entries are bounded independently of $n$.

**Rank two.** With one word fixed, the number of competitors is at most

$$
\exp\{n(H_*-h+u+v)+o(n)\}=\exp\{2n\Theta+o(n)\}.
$$

Indeed, for any admissible joint type $Q$ the number of completions of the fixed word is at most $\exp(n(H(Q)-h))$ in the original group, and $H(Q)\le H_*$. The joint types number only polynomially many. An auxiliary coordinate has at most one other free bit when a letter is fixed.

**Rank one.** Every nonzero column lies on the same line in $\mathbb Q^4$. Only finitely many lines can occur because the column entries come from fixed finite alphabets.

- If the line is spanned by a difference of two coordinate vectors along an edge of matching $x$, the two complementary words are fixed. Their joint type in the original group is the corresponding marginal of **the target** $P'$. Thus the original completion exponent is at most $H_*-p_x=e_x$. Only matching $x$ can contribute additional choices, at most one bit per position. The total exponent per $n$ is at most $e_x+u+o(1)$.
- A line along an edge of matching $y$ gives $e_y+v+o(1)$.
- On every other line both auxiliary groups are fixed. A nonzero change in an auxiliary group with one word fixed must change just the two ends of the other wire. The original group contributes at most $H_*-h+o(1)$.

By (3) the total number of rank-one competitors for a target is at most $\exp\{n(\Theta+\eta/2)+o(n)\}$. Fixing the joint type only for the targets is important. A bound on collisions solely among targets would leave unwanted off-diagonal blocks.

### 3.4 Isolating a direct sum

Choose a prime $p$ with $\log p=n(\Theta+2\eta)+o(n)$, possible by Bertrand's postulate. For large $n$ the ranks just calculated are unchanged modulo $p$, since the nonzero minors of orders one and two are bounded integers.

We need a set $B\subset\mathbb F_p$ of size $p^{1-o(1)}$ such that $b_1+b_2+b_3=3b_4$ in $B$ forces all four equal. Here is a short construction. Use $k=\lfloor\sqrt{\log p}\rfloor$ digits in base $3q$, with $q=\lfloor(p/4)^{1/k}/3\rfloor$, digits from $0$ to $q-1$. Restrict to the most frequent squared Euclidean norm of the digit vectors. There are at least $q^k/(kq^2+1)$ vectors. There is no wraparound or carry. Strict convexity of squared norm forces equality when the fourth vector is the average of the first three.

Choose a uniform vector $r$ in $\mathbb F_p^{n+n_x+n_y}$ and independent uniform shifts $\beta_1,\beta_2,\beta_3$, with $\beta_4=-\sum_{i=1}^3\beta_i$. For a word on leg $i$ let $g_i$ be the dot product of $r$ with its word of integer labels, plus $\beta_i$. Retain the words for which $g_1,g_2,g_3,-g_4/3$, respectively, belong to $B$. These are separate tests on the four legs.

On any surviving edge all four tested values agree by tightness. The survival probability for a target is $|B|/p^3=p^{-2+o(1)}$, independent of the value of $r$. Conditional on survival, $r$ is still uniform. A competitor sharing a word must have the same four tested values. The probability is $p^{-j}$ for difference matrix rank $j$. The two competitor bounds and a union bound show that the conditional probability of any surviving competitor is $o(1)$.

Some choice therefore leaves at least

$$
\exp\{n(H_0+2u+2v-2\Theta-4\eta)+o(n)\}
\ \ge\ \exp\{n(h+u+v-5\eta)+o(n)\}
$$

isolated targets. Project to the union of their vertices on each leg. Any remaining extraneous edge would share a word with an isolated target, a contradiction. Thus the result is an actual direct sum of blocks. Each block has cost $n\sum_sP'(s)F(T_s)$ by the product law, since the auxiliary blocks are scalars.

Use the direct-sum law and subtract the auxiliary cost $nw(u+v)+O(1)$ from both sides. After division by $n$ the result is

$$
F(T)\ge w(h-5\eta)+\sum_sP'(s)F(T_s).
$$

Let $\eta\downarrow0$ and $P'\to P$. This proves (1). The finite field is used only to select indices. All the tensor restrictions are defined over $\mathbb Q$.

### 3.5 Applying the lemma to $\operatorname{Sym}^m$

In the rational monomial basis, the diagonal torus has distinct weights $m,m-2,\ldots,-m$. Use the negative weights on dual legs. Any nonzero invariant tensor has tight support because its total weight is zero.

To see that uniform marginals are feasible, extend scalars to $\mathbb C$ just for this argument. Equip the representation with an $\mathrm{SU}(2)$-invariant Hermitian product and normalise the weight basis to be orthonormal. This rescales basis vectors and leaves the support unchanged. Divide the squared absolute values of the tensor entries by their sum. The one-leg marginal is the diagonal of the matrix formed by contracting the tensor against its conjugate on the other three legs and normalising to trace one. The matrix commutes with $\mathrm{SU}(2)$. Irreducibility and Schur's lemma give $I_d/d$ on each leg. There is therefore a distribution with the required uniform marginals. The entropy maximiser may be a different distribution.

Apply (1) with one-dimensional blocks and $h=\log d$. Every nonzero $T\in E_m$ satisfies

$$
w\log d\le F(T)\le4\log d.
$$

Both endpoints are realised by the explicit pairings of §2. This proves the sharp range and the upper bound on $C_m(F)$.

**Scope.** The same proof works for four equal-dimensional irreducibles whose weight spaces are one-dimensional, given a rational weight basis and a compact form acting irreducibly with compact torus compatible with this weight basis. Choose an integer linear functional separating each of the finitely many weights on its leg, using the same functional on all legs. Attainment of the lower bound additionally uses invariant pairings along the edges. Multiplicities in a weight space obstruct this particular reduction to scalar blocks.

## 4. How to force a positive loss for every $m$

We construct an inexpensive basis of $E_m$ in two steps. First, a small rank across an adjacent pair of legs has a geometric consequence. Second, two different choices of adjacent legs allow us to keep every required rank at most $d$.

### 4.1 A bound from a tree with two internal points

Suppose a tensor on four $d$-dimensional legs has matrix rank at most $r$ across either split into opposite **edges**. A rank factorisation presents it as two three-leg tensors joined by a wire of dimension $r$. The two external legs of each factor have dimension $d$.

Use coordinates with the two edges at first coordinates $\pm h_0$, where $h_0=1/\sqrt2$. Their endpoints have second coordinates $\pm h_0$. Put the internal points at $(\pm t,0)$, $0\le t\le h_0$. Each of the four external wires has length $\sqrt{h_0^2+(h_0-t)^2}$. We obtain

$$
F(T)\le4\log d\sqrt{h_0^2+(h_0-t)^2}+2t\log r.
$$

For $d>1$ and $1\le r\le d^{\sqrt2}$, set $u=\log r/\log d$. The minimiser has $h_0-t=h_0u/\sqrt{4-u^2}$. Substitution gives

$$
B_d(r)=\sqrt2\left(\log r+\sqrt{4\log^2d-\log^2r}\right).
\tag{4}
$$

For larger $r$, just take $t=0$ and put $B_d(r)=4\log d$. The coordinates here only compute distances on the given square. The two internal tensors are arbitrary rational contractions, which are allowed in an upper bound even when they are not equivariant.

### 4.2 A basis with two choices for each position

By the [Clebsch–Gordan rule](https://www.math.toronto.edu/vohuan/Notes/ClebschGordan.pdf),

$$
W_m\otimes W_m\simeq\bigoplus_{j=0}^m W_{2j}.
$$

The character identity follows by squaring $t^m+t^{m-2}+\cdots+t^{-m}$ and collecting the characters of the even highest weights. Each constituent occurs once, so Schur’s lemma gives $\dim E_m=m+1$. The $m+1$ independent polynomials $x^{m-k}y^k$ for $0\le k\le m$ form a basis. Their independence also follows by substituting $v_1=(1,0)$, $v_2=(0,1)$, $v_3=(1,1)$, $v_4=(s,t)$, which gives $x=-s$, $y=-t$.

For $0\le j\le m/2$, use the monomial $x^{m-j}y^j$ or the following polynomial.

$$
P_j=x^{m-j}\sum_{i=0}^j\binom ji^2 z^i(-y)^{j-i}.
\tag{5}
$$

It has rank at most $2j+1$ across $13$ versus $24$. To see this, pair the symmetric products $v_1^j v_3^j$ and $v_2^j v_4^j$ using the determinant pairing on $\operatorname{Sym}^{2j}V$. Group the pairings by the number $i$ of copies of $v_1$ contracted with $v_2$. There are $\binom ji^2$ choices up to a common scalar, and the resulting factors are $[12][34]=z$ and $[14][32]=-y$. This gives the sum in (5) up to a nonzero rational scalar. The pairing factors through dimension $2j+1$. The prefactor $x^{m-j}$ acts separately on the two sides of this split.

After removing $x^{m-j}$, setting $x=0$ gives $\binom{2j}{j}(-y)^j\ne0$ as a polynomial. Thus $P_j$ has a nonzero coefficient at $x^{m-j}y^j$ and its other terms have smaller $y$-degree. For $k>m/2$ take $j=m-k$ and interchange the two edge matchings in the construction. Swapping legs 3 and 4 interchanges $x,y$ and sends $z$ to $-z$. The corresponding triangular statement holds from the opposite end.

Consequently **each position can be chosen independently**. Ordered from the two extremes inwards, the change of basis is triangular with nonzero diagonal. For even $m$ the middle position is used only once. This gives a basis with one element per position $k$ of cost at most

$$
b_k=\min\left\{w\log((d-j)(j+1)),\ B_d(2j+1)\right\},
\qquad j=\min(k,m-k).
\tag{6}
$$

The first entry is the cost of the two independent pairs of edge wires for the monomial before multiplying polynomials locally. The second comes from (4) and (5). We choose the vector providing the smaller certificate. We do not assign both bounds to one vector.

### 4.3 A uniform positive constant

Set $a_0=4-\sqrt6-\sqrt2$, $b_0=\sqrt2(1-1/\sqrt3)$ and $c_0=a_0\log2$. For every rank $r=2j+1$ in (6), $r\le d$. Concavity of $u\mapsto\sqrt2(u+\sqrt{4-u^2})$ and its tangent at $u=1$ give

$$
M-B_d(r)\ge a_0\log d+b_0\log(d/r).
$$

Here $b_0>4a_0>0$. Give that term an allowed depth

$$
\ell_r=\left\lfloor\log_2 d+4\log_2(d/r)\right\rfloor.
$$

Then $b_k+c_0\ell_r\le M$. The ranks are the odd integers below $d$, each twice, plus $d$ once when $d$ is odd. Counting with these multiplicities,

$$
\sum_r2^{-\ell_r}\le\frac2d\sum_r (r/d)^4\le1.
$$

For even $d$ the midpoint bound for the convex function $x^4$ on intervals of length 2 gives at most $2/5$ on the right. For odd $d\ge3$ it gives at most $(2/5)(1-1/d)^5+2/d$, which is less than 1 at $d=3$ and at most $4/5$ for $d\ge5$.

Thus a binary tree exists with leaf depths at most the prescribed depths. For completeness, order the lengths increasingly and allocate consecutive dyadic subintervals of $[0,1)$ of sizes $2^{-\ell_r}$. Each starts on its own dyadic grid, so their binary prefixes define the tree. Contract unary nodes.

Expand $z^m$ in the chosen basis and sum according to this tree. Omit zero coefficients. Every nonempty partial sum is nonzero by independence. A scalar coefficient does not affect cost. If $C_m(F)<c_0$, the root has cost strictly below $M$ because every remaining term costs at most $b_k$ and $b_k+c_0\ell_r\le M$. A lone surviving leaf is also impossible since $b_k<M$. But the root is $z^m$, of cost $M$. This proves the uniform bound.

## 5. Reproducing the numerical bounds

For a proposed bound $c$ on the binary loss, the best upper estimate for a sum using the leaf certificates (6) is obtained by repeatedly merging the two smallest numbers $a\le b$ into $b+c$. In a tree minimising $\max_k(b_k+c\,\mathrm{depth}_k)$, the two smallest costs can be moved to a deepest sibling pair by exchanges without increasing that maximum. Contract the pair and induct. This is an optimisation of the **proof using this basis**. Other decompositions may yield better lower bounds.

If the last number is below $M$, the assumed bound $c$ is impossible. To reproduce the table, bisect in $[0,w\log2]$. Here is executable Python for the estimates, using natural logs. The proof uses the real formulas. Floating point is for displaying the values.

```python
from heapq import heapify, heappop, heappush
from math import log, sqrt

def bounds(m):
    if m == 0:
        return 0.0, 0.0
    d, w = m + 1, sqrt(8)
    D = log(d)
    upper = min((4-w)*D, w*log(2))
    leaves = []
    for k in range(d):
        j = min(k, m-k)
        t = log(2*j+1)
        tree = sqrt(2)*(t + sqrt(4*D*D - t*t))
        leaves.append(min(w*log((d-j)*(j+1)), tree))

    def root(c):
        q = leaves.copy()
        heapify(q)
        while len(q) > 1:
            heappop(q)
            b = heappop(q)
            heappush(q, b+c)
        return q[0]

    lo, hi = 0.0, w*log(2)
    for _ in range(65):
        mid = (lo+hi)/2
        if root(mid) < 4*D:
            lo = mid
        else:
            hi = mid
    return lo, upper
```

**Checks.** I independently checked the displayed table at higher precision by testing permissible leaf depths. For $c>0$ the threshold $M$ is feasible precisely when $\sum_k 2^{-\lfloor(M-b_k)/c\rfloor}\le1$. I also expanded (5) into coefficient matrices over the rationals for $1\le m\le10$ and every required $j$. Their ranks were exactly $2j+1$ in these cases. These finite checks supplement the general proofs.

The uneven lower bounds in the table reflect changes in the available binary trees. They are not evidence that the true constants oscillate.

## 6. Where exactness is lost

### 6.1 An exact reduction to projective lines

For $m\ge1$, think of $F$ as a function $f$ on the rational projective space $\mathbb P(E_m)$. On each rational projective line $\ell$ define

$$
s(\ell)=\sup_{P\in\ell}f(P),\qquad
b(\ell)=\inf_{P\ne Q\in\ell}\max\{f(P),f(Q)\}.
$$

Then

$$
C_m(F)=\sup_{\ell}\bigl(s(\ell)-b(\ell)\bigr).
\tag{7}
$$

For the upper bound take the line through the two summands. Proportional summands give zero loss. For the reverse direction, if the difference is positive, choose two distinct points approaching the infimum in $b(\ell)$ and a third point approaching the supremum. For sufficiently small error the third point differs from the first two. Its representative is a rational linear combination with both coefficients nonzero. Absorb these into the two summands. The zero-difference case follows from nonnegativity. This proves (7).

This reduction keeps track of the second cheap direction on a line. One cheap map and one expensive map alone give no lower bound on the loss.

### 6.2 A sharper test in dimension three

For the symmetric square use $\ell_0=\mathbb P(\operatorname{span}\{H,J\})$, $\Delta=M-L$ and

$$
\alpha=\inf_{T\notin\ell_0}(f(T)-L),\qquad
\beta=\sup_{T\in\ell_0}(f(T)-L).
$$

Here $T$ denotes a projective point. Since $H,J$ both have cost $L$, the **exact** loss on the edge line is $\beta$. The whole space obeys

$$
\boxed{\max\{\beta,\Delta-\max(\alpha,\beta)\}
\le C_2(F)\le\max\{\beta,\Delta-\alpha\}.}
\tag{8}
$$

For the upper bound, a pair lying on the edge line gives at most $\beta$. Any other pair has at least one input of cost $\ge L+\alpha$. For the lower bound take a point outside the edge line approaching $L+\alpha$. Normalise its coefficient of $D$ to 1 and write it as $D+P$ with $P$ in the edge span. Subtract $P$ to recover $D$. We may take $P\ne0$ because $Q$ lies off the line and $F(Q)\le w\log4<M$. This proves (8).

There are two useful situations in which the bounds coincide.

- If $\alpha\ge\beta$, the answer is $\max\{\beta,\Delta-\alpha\}$.
- If $\alpha+\beta\ge\Delta$, the answer is $\beta$.

The known $Q$ gives $\alpha\le w\log(4/3)$. A sufficient condition for equality as a supremum with the full range $\Delta$ is $\beta=\Delta$. Another is $\alpha=0$ with the accompanying corrections $P$ also approaching cost $L$. Conversely, attaining the full range as a supremum requires $\beta=\Delta$ or $\alpha=0$. The latter condition by itself need not produce the desired pair in the argument.

### 6.3 A necessary rank check for any extremising sequence

If $C_2(F)=\Delta$, both input costs must tend to $L$ and the output cost must tend to $M$. By (4), $B_3(4)<M$ since $4<3^{\sqrt2}$. Thus eventually **both** edge flattenings of the output must have rank at least five.

For a concrete check, choose the common normalisation of the three pairings coming from the invariant symmetric form on $W_2$ to write a tensor as $aH+bJ+cD$. In the $13$ versus $24$ flattening, identifying by the form, the terms act as contraction followed by insertion of the metric, flip, and identity, respectively. On the scalar, alternating and traceless symmetric spaces the eigenvalues and multiplicities are

$$
3a+b+c\ (1),\qquad c-b\ (3),\qquad c+b\ (5).
$$

The other edge split exchanges $a,b$. Consequently $b+c=0$ or $a+c=0$ rules out a near-maximal output once the tolerance is smaller than $M-B_3(4)$. This calculation only uses the form and its inverse, so does not require an orthonormal basis over $\mathbb Q$.

## 7. A specific witness and an algebraic obstruction

### 7.1 A positive loss for the alternating map

Write $U_d=I-s$ on two copies of a $d$-dimensional vector space. It is an equivariant map on $W_m^{\otimes2}$. Here $s$ exchanges the factors. Its entries are

$$
(U_d)_{ijkl}=\delta_{ik}\delta_{jl}-\delta_{il}\delta_{jk}.
$$

We can say more about this particular witness than the general minimum says.

For $d=3$ split the letters into a two-letter block labelled 0 and a singleton labelled 1. The block support in the order of the four legs is

$$
0000,\quad 1010,\quad 1001,\quad 0110,\quad 0101.
$$

It is tight, with the sum of the first two bits equal to the sum of the last two. Block $0000$ has cost $4\log2$ by the two-dimensional determinant identity. Each other block is a binary edge wire of cost $\sqrt2\log2$. Give each leg singleton probability $t$. The four mixed patterns have total probability $2t$, so the entropy maximiser gives them each probability $t/2$. Put $h(t)=-t\log t-(1-t)\log(1-t)$.

By (1), first for rational $t$ and then by continuity of the right side,

$$
F(U_3)\ge wh(t)+(1-2t)4\log2+2t\sqrt2\log2,\qquad 0\le t\le1/2.
$$

Maximising at $t=1/(1+2^{2\sqrt2-1})$ gives

$$
F(U_3)-w\log3\ge
4\log2+w\log(1+2^{1-2\sqrt2})-w\log3
=0.36693994\ldots
$$

This is weaker than the two-test bound in §2 for the optimum. It certifies a **single explicit pair**, $I,-s$, with positive loss.

For general $d$ put $g_d=F(U_d)-w\log d$ and $\gamma=(4-w)\log 2$. If $d=2r$, split into $r$ two-letter blocks. The block support consists of $(i,j,i,j)$ and $(i,j,j,i)$ with duplicates counted once. It is tight using ordinary distinct integer labels with signs $+,+,-,-$. The uniform law on the $r(2r-1)$ patterns has uniform marginals and maximises entropy. Its $r$ constant patterns have cost $4\log2$. Each other pattern gives a pair of binary edge wires, of cost $w\log2$. Equation (1) yields $g_d\ge\gamma/(d-1)$.

For odd $d\ge3$ split into $d-1$ letters and one singleton, exactly as above. Take $t=1/d$. The constant-zero block is $U_{d-1}$, and each mixed block is a wire of dimension $d-1$. Since $h(1/d)+(1-1/d)\log(d-1)=\log d$, equation (1) gives $g_d\ge(1-2/d)g_{d-1}$. Altogether

$$
F(I-s)-\max\{F(I),F(s)\}\ge
\begin{cases}
\gamma/(d-1), & d\text{ even},\\
\gamma/d, & d\text{ odd},\ d\ge3.
\end{cases}
$$

Thus the original alternating witness continues to work in every dimension, even though its rank-one explanation is special to dimension two.

### 7.2 Why a direct application of the modular square theorem fails

[Eto, Theorem 7.11 and Appendix C, p. 85](https://arxiv.org/pdf/2612.39031) motivate asking whether, after independent rational changes of bases, an integral model reduces modulo 2 to two diagonal wires. The following elementary obstruction applies to the entire edge span in dimensions $d\ge3$, even after taking powers.

**Proposition.** Let $T=uI+vs$ in dimension $d\ge3$ and $n\ge1$. Regroup $T^{\otimes n}$ into its four original sites of dimension $N=d^n$. No integral tensor in its $\mathrm{GL}_N(\mathbb Q)^4$ orbit reduces modulo any prime to two full diagonal wires, even up to invertible local changes over the residue field.

**Proof.** Contract the first input against the coordinate functional selecting the word $1^n$. Contract the second input arbitrarily. Index the resulting matrix by output words $k,l$. In each position at least one of $k,l$ must carry the letter 1, hence

$$
\operatorname{dist}(k,1^n)+\operatorname{dist}(l,1^n)\le n
$$

at every supported entry, with distance counting differing letters. A nonzero determinant term would select every row and column exactly once. The sum of the two distances across its $N$ entries is therefore $2n(d-1)d^{n-1}>nN$. This is impossible. Thus there is a nonzero first covector for which **every** second covector gives a singular output matrix.

Transport that first covector by the inverse change of basis and clear denominators to a primitive integer vector. It remains nonzero modulo every prime. For an integral orbit representative the determinant as a polynomial in the second covector has integer coefficients and vanishes identically over $\mathbb Q$, so also identically after reduction. In contrast, two full diagonal wires give an invertible output matrix for a suitable second covector whenever the first is nonzero. This property survives all invertible changes of bases. The contradiction proves the proposition.

For $n=1$ the same proof reduces to a simpler observation. Each decomposable input contraction of $uI+vs$ gives a sum of two rank-one output matrices. After regrouping powers an arbitrary covector can mix copies, which is why the word argument is useful.

**Limit of the obstruction.** This excludes one way to prove maximal cost. It gives no strict cost inequality. In particular it leaves open restrictions to smaller alphabets, an auxiliary central site, sums of orbit tensors and constructions returning an auxiliary tensor.

## 8. Remaining conjectures and decisive tests

These are proposed targets, with no claim that they are established or new to the literature. The first is the most useful to test. The later ones carry substantially more uncertainty.

### Conjecture A. Sharpness for the symmetric square

For each flat $F$,

$$
C_2(F)=(4-2\sqrt2)\log3.
$$

The attraction of this value is the exact range theorem and the dimension-two precedent. The main counterweight is that the two cheap pairings no longer span the diagonal. A way to prove the conjecture would be to establish

$$
\sup_{\lambda\in\mathbb Q^\times} F(I+\lambda s)=4\log3.
$$

This is a sufficient condition. It is not known here to be necessary. A way to disprove Conjecture A would be to find one flat with a uniform positive cost gap above $L$ off the edge line and a uniform gap below $M$ on that line. Equation (8) then gives a strict inequality immediately.

**First calculation to pursue.** For $U_3=I-s$ the proven interval is

$$
3.47428474\ldots\le F(U_3)\le4.39444915\ldots.
$$

The lower endpoint means the exact expression in §7.1. This witness would by itself settle A if it reached the upper endpoint. An intermediate target is to exceed $L+4\log3-w\log4=3.58076137\ldots$. That would improve the lower bound for the optimum. The three-letter support has an extra constraint to exploit. Whenever $i\ne j$, the output pair has the same unordered pair of letters, so the missing third letter agrees across the two diagonals.

### Conjecture B. The two edge pairings suffice

For every $m\ge1$ and every flat $F$, the largest possible loss as a supremum is already obtained on the projective line of the two edge pairings,

$$
C_m(F)=\sup_{\lambda\in\mathbb Q^\times}
\bigl(F(I+\lambda s)-w\log(m+1)\bigr).
$$

This holds for $m=1$ by dimension. For larger $m$ the two inputs have the smallest possible cost, but a different line might reach considerably more expensive outputs. Equation (7) gives a precise comparison. A single line beating the entire edge line for one flat refutes B.

### Conjecture C. The sharp upper envelope

An ambitious extrapolation is

$$
C_m(F)=\min\{(4-w)\log(m+1),w\log2\}.
$$

It predicts a change at $m=5$. This is where the two upper bounds cross. The calculation does not establish a transition in the actual constants. Even if A and B were true, C would need a new argument in large dimensions.

There is a stringent test for the large-dimensional part of C. By restriction from a direct sum, $R(A+B)\le R(A)+R(B)$, with $R=\exp(F/w)$ on nonzero tensors. Approaching $w\log2$ forces both

$$
\frac{R(A)}{R(B)}\longrightarrow1,\qquad
\frac{R(A+B)}{R(A)+R(B)}\longrightarrow1.
$$

Conversely these two conditions suffice. In the reducible tensor-square example the summands live in disjoint spaces on each leg, so the second ratio equals 1 exactly. Every nonzero equivariant tensor here has full one-leg rank. Each such flattening is an equivariant map from an irreducible representation and its kernel must vanish. Hence the same disjoint-space construction is unavailable. A quantitative strict inequality for this ratio on comparable inputs would be a substantive result even if it did not give the exact constants.

### What belongs to Langlands

Under [integral geometric Satake](https://arxiv.org/abs/math/0401222), these equivariant maps describe morphisms between convolutions on the representation side of the correspondence for $\mathrm{PGL}_2$. The square placement remains extra data. The proof gives a restriction on any proposed cost for those morphisms that agrees with this ATG model. It does not yet give an intrinsic filtration on the Satake category or a global Langlands theorem. The next compatibility question is whether a bound survives a change of the intermediate factorisation of a Hecke correspondence.

## Sources and provenance

- [T. Eto, *The Integers We Thought We Knew*](https://arxiv.org/abs/2612.39031). [Full text](https://arxiv.org/pdf/2612.39031), especially Definition 3.1, Theorems 3.4–3.5, §7 and Appendix C. Source of the flat axioms, the square problem and the direct-sum formula.
- [M. Christandl, P. Vrana and J. Zuiddam, *Asymptotic tensor rank of graph tensors: beyond matrix multiplication*](https://arxiv.org/abs/1609.07476). The tight-support argument in §3 of this note adapts their collision-rank method. The paper is background for the method. The balancing by the two auxiliary edge pairs and its application to these costs are derived above.
- [H. T. Vo, *Representations of $\mathfrak{sl}(2,\mathbb C)$ and Clebsch–Gordan rule*](https://www.math.toronto.edu/vohuan/Notes/ClebschGordan.pdf). Background for the dimension count. Formula (5) makes the required rank and triangularity arguments explicit over $\mathbb Q$.
- [I. Mirković and K. Vilonen, *Geometric Langlands duality and representations of algebraic groups over commutative rings*](https://arxiv.org/abs/math/0401222). Geometric context.
- [OpenAI, *Arithmetic tensor geometry*](https://github.com/openai/math/tree/main/preprints/Arithmetic-tensor-geometry-December-11-2026). Broader arithmetic motivation. None of the 2026 analytic number-theory claims is needed for the deductions in this note.
