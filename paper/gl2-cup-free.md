# Ten legs by retaining a cup, and the same test on eight legs

This improves the special prime-three test from [the eleven-leg construction at 6998697](https://github.com/jawest/langlands-atg/blob/69986977b8585ea81bc9e3b43b4132c37caffa84/paper/gl2-eleven.md), especially §§1 and 5. Coefficients are $\mathbf Z_3$, bars denote reduction, and $\Pi$ is modular regular projection. Use the same split GL₂, arithmetic and tame conventions. We construct actual point maps before projection. Both choices below separate every pair of prime-power cardinalities prime to three with $v_3(q'-q)=2$. The reading uses fixed markings and the quotient point arrow.

## 1. The repair

Let $c$ count determinant cups, $t=6-c$ count free legs and $n=2c+t$. Start with $V=Z^{\star c}\star J^{\star t}$ and $X=X_n$. For the $i$-th map $f_i$, insert the $c$ signed cups $z:Z\to J\star J$, change the cups in $A_i$ by applying $N$ on their first letters, and apply $N$ on the first $m_i=2i-|A_i|$ free legs. Thus $F_q(f_i)=q^{2i}f_i$. Cup numbers here start at one.

| $n$ | $c,t$ | $A_0,A_1,A_2,A_3$ | $m_0,m_1,m_2,m_3$ |
|---|---|---|---|
|10|4,2|$\varnothing,\{1,2\},\{1,2,3\},\{1,2,3,4\}$|0,0,1,2|
|8|2,4|$\varnothing,\{1\},\{2\},\{1,2\}$|0,1,3,4|

In the original ten-leg proposal, changing all four cups for $f_2$ and no free leg makes $f_2(ee)=f_3(vv)$ after projection. The first belongs to the unscaled kernel input. Instead change three cups and one free letter. A signed cup now remains, keeping this kernel away from the last all-$e$ word. What matters is that the four subsets are **distinct**, not nested. The eight-leg row uses all subsets of two cups in the identical proof.

## 2. Factor the kernel maps geometrically

Use the factorization $J\xrightarrow{\pi}I\hookrightarrow J$ of $N$, with $I$ the free point line of §1 of the linked note. The inclusion is Weil and $\pi$ has weight one. The preceding geometric facts used here are that the corrected alternating projector supplies the determinant point map with signed reading $ve-ev$, and $\Pi\bar\pi$ sends $v$ to the point generator and $e$ to zero. They follow from shifted central specialization, the node, and the modular regular comparison as in that section. Point convolution is translation. A convolution of the point maps below and identity maps on the remaining standard legs is a map between perverse objects. We do not use exactness of convolution with arbitrary kernels.

Put
\[
 R=Z^{\star c}\star I^{\star t},\qquad
 V_i=Z^{\star c}\star I^{\star m_i}\star J^{\star(t-m_i)}.
\]
Define $b_i:V\to V_i$ using $\pi$ on the indicated free legs and $\pi_i:V_i\to R$ using $\pi$ on all remaining free legs. Write $K_i=\ker\pi_i$. Their composites $\pi_i b_i=\pi_0$ are equal by functoriality. In particular $V_0=V$, $V_3=R$ and $K_3=0$. Each $\pi_i$ is epic: the target is a free point line and the composite of reduction and projection is nonzero on the all-$v$ input, so the cokernel vanishes by Nakayama on the point. Thus $K_i$ are flat and their kernel sequences reduce exactly. Write $P=V/K_0$ with induced quotient arrow. Geometrically $P\to R$ is an isomorphism of weight $t$, not necessarily an identification of Weil arrows.

Let $d_i:V_i\to X$ insert the specified cups and include the first $m_i$ point letters by $I\hookrightarrow J$. Then $f_i=d_i b_i$ and $b_i(K_0)\subseteq K_i$. The required **unscaled** generators will be $d_i|_{K_i}$, rather than taking three copies of the original kernel as if all three restrictions were injective. In particular the ten-leg $i=2$ generator now has projected domain dimension one. No assertion that $b_i$ is epic on kernels is required.

In projected coordinates a basis of $\Pi\bar V_i$ consists of all remaining free words $w$ of length $t-m_i$ with the common point factors suppressed. The image under $d_i$ is
\[
       \left(\bigotimes_{a=1}^{c}
             \begin{cases}ee&a\in A_i\\ ve-ev&a\notin A_i\end{cases}
       \right)e^{\otimes m_i}w .
\]
At a cup where two subsets differ the word supports are disjoint. For one subset the free suffix distinguishes the words. Hence the columns over all $i$ are independent. The kernel columns use all suffixes except $v^{\otimes(t-m_i)}$. The four top columns $f_i(v^{\otimes t})$ are precisely the omitted ones, including the empty suffix at $i=3$.

## 3. Integral modification and survival

On the four ambient map labels take $B f_i=4^i f_i$, an arithmetic transport at 2 and a fixed coefficient operation for other fields. Write $f=\sum f_i$, $P_j(T)=\prod_{a<j}(T-4^a)$, and
\[
 a_j=3P_j(B)f=3^{1+s_j}u_j,\quad
 (s_0,s_1,s_2,s_3)=(0,1,2,4).
\]
The columns of the $u_j$ in the $f_i$ coordinates are
\[
 U=\begin{pmatrix}1&0&0&0\\1&1&0&0\\1&5&20&0\\1&21&420&2240\end{pmatrix}.
\]
This follows by substitution and has unit determinant over $\mathbf Z_3$. Define in the integral perverse heart
\[
 \Lambda=243X+\sum_{i<3}\operatorname{im}(d_i|_{K_i})
                 +\sum_{j<3}\operatorname{im}(a_j).
\]
It is flat as a subobject. It is obtained by successive inverse images via $\Lambda+3^lX$ for $0\le l\le5$. The last column $a_3=243u_3$ already lands in $\Lambda$. Each $a_j$ sends $K_0$ into $3\Lambda$ by the geometric factorization above. Its reduction in the modified target therefore gives an actual point map $c_j:\bar P\to\bar\Lambda$.

Write $b=\sum_{i<3}(2^{t-m_i}-1)$. Present $\Pi\bar\Lambda$ by the projected reductions of the displayed generators from
\[
 \bigoplus_{i<3}\Pi\bar K_i\ \oplus\
 (\Pi\bar V)^3\ \oplus\ \Pi\bar X .
\]
The target has dimension $2^n$: each elementary inverse image $3S\subseteq S'\subseteq S$ has reduction extending $S'/3S$ by $\bar S/(S'/3S)$, so exact projection preserves the dimension at each step. Right exact reduction and exact projection give an epimorphism with kernel dimension $b+3\cdot 2^t$. We account for its entire kernel:
* $3(2^t-1)$ dimensions in the three middle copies, from $K_0$.
* $b$ independent kernel word columns in the last summand, killed there by the unscaled generators.
* Three further independent columns $u_j(v^{\otimes t})$, $j<3$, also in the last summand, since $243u_j$ factors through $3\Lambda$.

Independence in the last summand follows from the disjoint supports and $U$. These dimensions sum to the required kernel dimension. Thus the middle top quotient columns $c_0,c_1,c_2$ survive independently. The last point map $c_3$ is represented in the last summand by the missing fourth column $u_3(v^{\otimes t})$ and survives independently as well. The numerical kernel checks are $9+7+3=19$ at ten legs and $45+23+3=71$ at eight. Since independence holds after projection it holds already before projection.

## 4. Transport and scope

The unscaled kernel images are individually stable. On the coefficient lattice generated by the four $a_j$, $B a_j=4^j a_j+a_{j+1}$ with $a_4=0$. This triangular matrix has unit determinant, and the coefficient lattice is closed. For every $3\nmid q$, write $q^2=4^{\theta(q)}$ with $\theta(q)\in\mathbf Z_3$ (4 generates $1+3\mathbf Z_3$). Actual transport on the $f_i$ is the continuous limit of these integral powers on coefficients. Thus the same $\Lambda$ recipe is stable at every allowed cardinality. This reasoning concerns finite combinations of actual maps, without an auxiliary Weil system.

The quotient arrow on $P$ gives on the marked $c_j$ the matrix $(1+D)^{\theta(q)}$ with $Dc_j=c_{j+1}$ and $Dc_3=0$. For $v_3(q'-q)=2$, the sum $q'+q$ is a unit, whence $v_3(\theta(q')-\theta(q))=1$. The coefficient difference at $c_3$ on $c_0$ is $(\theta(q')-\theta(q))/3\bmod3$, nonzero. In particular $F_{256}-F_4=2D^3$. The marked maps live on the actual quotient line; the Jordan types in this pair agree.

For nonliftability, the reference $Z^{\star(n/2)}$ maps isomorphically to $R$ by changing the last $t/2$ cups into pairs of point letters, of total weight $t/2$. Each such map is a unit between free point lines by its nonzero projected reduction. Hence $P$ maps geometrically to the reference with weight $t/2$. The ballot basis of the linked §4 gives relative integral exponents $t/2,\ldots,t/2+n/2$ in $X$. These are $1,\ldots,6$ or $2,\ldots,6$. The annihilator at 2 on integral point maps into $X$, and therefore into $\Lambda$, reduces to a divisor of $T^6-1$. Yet $(F_2^6-1)c_0=2c_3\ne0$. The first point map is genuinely modular. There is no assertion of minimality or integral BRR equivalence.

Run **python3 gl2-cup-free.py**. It checks the original collision, all signed word and translation coefficients, the kernel and top ranks, the Newton matrix and every unit residue modulo 27.


## 5. The logarithmic cup count at every coefficient prime

The eight-leg layout is a special case of a uniform construction. At odd coefficient prime $p$ and separating order $k\ge1$ set $g=p-1$ and $r=p^{k-1}$. At coefficient two and $k\ge2$ set $g=2$ and $r=2^{k-2}$. Put $h=gr$ and $c=\lceil\log_2(r+1)\rceil$. **Then $h+c$ standard legs suffice** uniformly for the marked separation of all pairs with $v_p(q'-q)=k$. This is an upper bound in the enlarged model, not a minimum or a bound for computing one literal digit with a single linear coefficient. For example, the ternary modulo-27 count is $6+2=8$, and the binary modulo-32 count is $8+3=11$.

Use $c$ cups and $t=h-c$ free standard legs. Select $r+1$ distinct subsets of the $c$ cup positions, including all $c+1$ members of a full nested chain from the empty set to the full set. This is possible since $c\le r$ and $2^c\ge r+1$. Order the chosen subsets $A_0,\ldots,A_r$ by size. The inclusion of the chain ensures
\[
 |A_i|\le i,\qquad c-|A_i|\le r-i .
\]
Indeed there is at least one chosen subset of each smaller cardinality and at least one of each larger cardinality. Thus $m_i=gi-|A_i|$ lies in $[0,t]$. Change the cups in $A_i$ and lower the first $m_i$ free letters; all last $r$-index free letters are lowered since $m_r=t$. The construction gives the geometric maps $f_i$ of weight $q^{gi}$ and factorizations through $V_i$ with kernels $K_i$ exactly as in §2. Use the integral binary cup from the corrected exchange image at coefficient two, not an alternating projector. The disjoint signed-support proof is the same for arbitrary $c$ and also works over $\mathbf F_2$.

Choose an auxiliary prime $b\mid(p+1)$ with $v_p(b^{p-1}-1)=1$ at odd $p$, and $b=3$ at coefficient two. Write $Q=b^g$ and $P_j(T)=\prod_{a<j}(T-Q^a)$. On map labels take $Bf_i=Q^if_i$, and write $P_j(B)f=p^{s_j}u_j$ for $f=\sum_i f_i$ and $s_j=\sum_{d=1}^j v_p(Q^d-1)$. The [depth-factorial estimate](gl2-depth-factorial.md) makes the $u_j$ integral with unit triangular pivots. Use $p^{s_r+1}X$, the unscaled images of $d_i|_{K_i}$ for $i<r$, and $a_j=pP_j(B)f$ for $j<r$ as generators. The column $a_r=p^{s_r+1}u_r$ is present in the ambient scalar summand. As each $a_j$ sends $K_0$ into $p\Lambda$, all reduced columns descend to the point quotient. Their projected independence follows by the same dimension count as §3: if $b_K=\sum_{i<r}\dim\Pi\bar K_i$, the kernel dimension of the presentation is $b_K+r2^t$, exhausted by $r(2^t-1)$ killed middle columns, $b_K$ unscaled kernel columns in the last summand, and the $r$ low Newton top columns there. The last top column survives by the unit triangular matrix. The result is geometric before projection since independence holds after projection.

Every $q^g$ lies in the topologically generated subgroup $\langle Q\rangle^{\rm cl}$, so the coefficient construction and unscaled kernels are stable at every base cardinality. On the marked quotient point maps the operator is $(1+D)^{\theta(q)}$ with $Q^{\theta(q)}=q^g$ and $D$ the downshift of length $r+1$. The valuation of $\theta(q')-\theta(q)$ is $k-1$ at odd $p$ and $k-2$ at coefficient two: in the binary case use $v_2(q'^2-q^2)=k+1$ and $v_2(9-1)=3$. In both cases the exponent difference is a unit multiple of $r$ and gives a nonzero multiple of $D^r$. This yields the asserted uniform marked separation.

The first class does not lift integrally. From the usual ballot basis on $n=h+c$ legs, after the quotient-reference shift the weights of integral point maps lie in $\lceil t/2\rceil,\ldots,h$. To see the shift, map the usual reference to $Z^{\star c}\star I^{\star t}$ by changing $\lfloor t/2\rfloor$ determinant cups, and use the free-leg quotient map of total weight $t$. At odd $p$ these exponents give at most $r$ distinct weights per residue character, so the integral maps cannot distinguish $Q$ from $Q^{1+r}$ after reduction, by the annihilator argument of the fixed point-lattice bound. At coefficient two use its separating obstruction for the pair $5,5^{1+r}$ when $n<4r$; the quotient-reference scalar is the same after reduction. Our marked class distinguishes the indicated pair in either case. The replay additionally tests the combinatorial cup/free construction and the residue separation over representative odd and binary parameters.


## 6. Ballot prefixes reduce the overhead

In §5 one may instead take $c$ to be the least integer with
\[
                 \binom{2c}{c}\ge r+1 .
\]
With the same arithmetic parameters and quotient-point marking, $h+c$ standard legs suffice. In particular binary separation modulo $32$ ($k=4$) takes ten legs rather than eleven, and the bounds at $(p,k)=(5,2)$ and $(3,3)$ drop to 22 and 21 respectively. The ternary order-two bound is still eight. This is an improved upper bound, not a minimum.

On the same $2c$ prefix legs use the integral ballot maps of [the point-multiplicity calculation](gl2-eleven.md#4-detection-and-nonliftability). For weight $a$, use $c-a$ signed determinant cups and $2a$ point letters, obtained by applying $N$ to the first leg of each of $a$ other cups. Corrected exchanges place these letters and paired ends in their prescribed positions, and the tensorator gives relative transport weight $q^a$. This uses the integral determinant map also at coefficient two. In projected coordinates let $e<v$. Take each word with $c-a$ letters $v$ whose suffixes have at least as many $e$ as $v$, matching each $v$ to a free $e$ to its right. Put $ve-ev$ at each matched pair and $e$ elsewhere. The original word is the greatest word of its tensor and has coefficient $1$. Therefore the tags are independent over every residue field, even when their supports overlap. Reflection gives $\binom{2c}{c-a}-\binom{2c}{c-a-1}$ tags at weight $a$, with the second binomial zero at $a=c$. The total is $\binom{2c}{c}$.

Choose $r+1$ tags including one of every weight (possible since $c\le r$), and list their weights $a_i$ in increasing order. The lower and upper counts give $a_i\le i$ and $c-a_i\le r-i$. Thus the same free-leg budget $t=h-c$ allows $m_i=gi-a_i$ lowerings, with $m_0=0$ and $m_r=t$. The maps $d_i$ still factor through the same geometric free-leg quotient and use the full kernels $K_i$ of §2. In projection their entire concatenated family of columns is independent: apply a dual coordinate functional on the prefix to isolate one tag, then read the ordinary distinct suffix words of that map. This gives independence of all unscaled kernel columns together with all the omitted top columns, exactly where §§3 and 5 had used disjoint support. The integral modification, dimension count, divided Newton columns, transport matrix and first-class nonliftability argument are unchanged. For the latter, $n<4r$ in the binary case since $c\le r$; in the odd case $\lceil t/2\rceil>0$, so the interval of integral exponents still has at most $r$ representatives in each residue character.

For example, with $p=2,k=4$, the four-leg prefix has tag multiplicities $(2,3,1)$ by weight. Choose five tags of weights $(0,0,1,1,2)$ and use six free legs; their lowering counts are $(0,2,3,5,6)$. The marked point Hom test is strictly smaller than the sharp sixteen-leg integral point-lattice bound. Both bounds concern marked operators, not their conjugacy classes.


## 7. A shared anchor leaves one extra leg

In fact **$h+1$ standard legs suffice**, with $h=gr$ as in §5. This gives seven legs for ternary comparison modulo $27$ ($k=2$) and nine for binary comparison modulo $32$ ($k=4$). The result is an upper bound in the enlarged marked model, not a minimum or an assertion about unmarked conjugacy.

Take one determinant source factor and $t=h-1$ free legs. Label the output positions $0,\ldots,h$. For $i<r$, use $m_i=gi$ free-leg quotients as in §2, place the unchanged signed cup at $(0,i+1)$, and place the $m_i$ included $e$ letters outside the cup, including at positions $1,\ldots,i$. This is possible since $i\le m_i\le t$. On the last map lower all $t$ free legs and one end of the cup: the top word is all $e$ and the weight exponent is $t+1=h$. For $i<r$ the weight exponents are $m_i=gi$. Apply corrected permutations at the output of the ordinary geometric maps $d_i$ after cup insertion and point inclusion. No change to $b_i$, $\pi_i$, or their full geometric kernels is needed. At coefficient two use the integral corrected-exchange image, not division by two.

For each projected column in group $i<r$, read its word with $e$ at the anchor $0$ and $v$ at $i+1$. Its coefficient is a unit, it has $e$ at every earlier cup partner, and the remaining letters distinguish the columns within group $i$. Every word from an earlier group either has $v$ at the anchor or has $v$ at its own, earlier partner. Thus none contains this pivot. The last all-$e$ word is absent from all earlier groups. Starting with the last group in a putative dependence proves independence of the entire family. This checks both the unscaled kernel directions and the omitted top directions at once. The unit triangular Newton change of basis and the exact projection of the presentation in §5 now give the same independent geometric point maps, with the same arithmetic transport.

For a direct nonliftability check let $\rho:V\to P$ be the quotient and $\iota:\Lambda\hookrightarrow X$ the inclusion. If $H$ integrally lifts $c_0$, then $H\rho-a_0=pz$ in $\Lambda$; also $\iota H=pH'$ in $X$, because $a_0$ has zero reduction in $X$ and the reduced quotient is epic. Cancelling $p$ gives $H'\rho=f+\iota z$. Evaluate the projected reduction on the all-$v$ free input. The first top word tensor contains $h$ letters $v$. Every other top and every unscaled kernel image has strictly fewer, and the remaining generators of $\Lambda$ vanish on reduction in $X$. Integral point maps into $X_{h+1}$ have at most $\lfloor(h+1)/2\rfloor<h$ letters $v$ by the ballot basis. This contradicts the nonzero degree-$h$ component.

The exact checks for the two examples are:

| Coefficient prime, valuation | Legs | Combined unscaled kernel rank | Rank with all Newton tops | Projected modified dimension |
|---|---:|---:|---:|---:|
| $p=3,k=2$ | 7 | 39 | 43 | 128 |
| $p=2,k=4$ | 9 | 166 | 171 | 512 |

For a short reproducible word check, encode $v$ by a set bit, choose the first $gi$ admissible positions for the fixed $e$ letters, and run:

```python
for p, g, r, expected in [(3, 2, 3, (39, 43)), (2, 2, 4, (166, 171))]:
    h, n = g*r, g*r+1
    earlier = set()
    columns = 1
    for i in range(r):
        partner = 1 << (i+1)
        admissible = [j for j in range(1,n) if j != i+1]
        fixed = sum(1 << j for j in admissible[:g*i])
        free = ((1 << n)-1) & ~(1 | partner | fixed)
        group = set()
        sub = free
        while True:
            pivot, other = partner | sub, 1 | sub
            assert pivot not in earlier and pivot not in group
            group.update((pivot, other))
            columns += 1
            if not sub:
                break
            sub = (sub-1) & free
        earlier.update(group)
    assert 0 not in earlier
    assert (columns-r-1, columns) == expected
```


## 8. An unmarked obstruction and the first binary exception

Fix a finite collection of finite-dimensional modular Weil point Hom probes over one common $\mathbf F_B$, with coefficients algebraic over $\mathbf F_p$. Assume the arrows over $\mathbf F_{B^a}$ are induced from those over $\mathbf F_B$, so on the $i$th probe they are $F_i^a$. This assumption refers to both source and target arrows on the Hom. We compare the conjugacy classes of the Frobenius operators individually, without retaining other marked morphisms.

Write $F_i=S_iU_i$ for the multiplicative Jordan decomposition over the algebraic closure and let $L$ be the least common multiple of the semisimple orders. It is prime to $p$. Then
\[
 a\equiv a'\pmod L,\qquad v_p(a)=v_p(a')
 \quad\Longrightarrow\quad
 F_i^a\sim F_i^{a'}\quad\text{for all }i .
\]
Indeed, the semisimple powers are equal. On each original semisimple eigenspace write $U_i=1+J$ and $a=p^v u$ with $u$ prime to $p$. Then $U_i^a-1=J^{p^v}G(J^{p^v})$ for a polynomial $G$ with $G(0)=u\bmod p$. The second factor commutes with the first and is invertible, so the ranks of all powers of the nilpotent part depend only on $v$. Apply the same argument to $a'$ and conjugate separately on the original eigenspaces. The resulting conjugators need not respect any additional morphisms or shared markings.

* At odd coefficient prime $p$, fix $B=b^{p-1}$ with the prime $b$ of §5. For each $k\ge1$, take $a=L$, $a'=L(1+p^{k-1})$. Both are $p$-units and $v_p(B^{a'}-B^a)=k$. Thus no such fixed finite family of unmarked probes over this base distinguishes every pair at order $k$.
* At coefficient two, fix $B=5$. For $k\ge3$, take $a=L$, $a'=L(1+2^{k-2})$. Both are odd and $v_2(5^{a'}-5^a)=k$, giving the same obstruction.
* The first binary order $k=2$ is different. Over $\mathbf F_5$, $v_2(5^{a'}-5^a)=2$ precisely when the extension degrees have opposite parities. An odd power preserves the maximum unipotent block size of $F_i$; an even power strictly decreases it if it is greater than one. So a family containing a nonsemisimple probe always distinguishes these pairs even without markings. Conversely, if every $F_i$ is semisimple, the opposite-parity pair $1,1+L$ has identical powers on the whole family. The three-leg construction from §7 gives an actual nonsemisimple probe over $\mathbf F_5$: in this case $r=1$, and $5^2$ has odd procyclic exponent in base $9$, so on the marked two-space $F_5=1+D$ with $D\ne0$. The full point Hom is therefore nonsemisimple. The Weil structures used for its extensions are induced from those over $\mathbf F_5$.

This is a limitation on individual conjugacy classes in a fixed, finite, common-base family. It does not exclude recovery from a simultaneous tuple with inertia or additional morphisms, or comparisons with separately chosen extension arrows.


## 9. One leg is sharp for the first binary common-base test

In the inherited-Weil model over $\mathbf F_5$, **one standard leg suffices** to separate every pair of extensions with cardinalities agreeing modulo $4$ but not modulo $8$, even by the Jordan type of Frobenius alone. No fixed finite family of inherited rank-one zero-leg point probes (or semisimple sums of them) can do this. This common-base result does not require separation for all odd field sizes.

Indeed, over $\mathbf Z_2$ put $X=J$, let $P$ be the rank-one quotient of $J$ by $K=\ker\pi$, with its quotient Weil arrow, and use $N=\iota\pi$. Its image lies in $K$ since $N^2=0$. Set
\[
 a=N+8\,\mathrm{id},\qquad
 \Lambda=32J+4K+\operatorname{im}(a).
\]
The relative transport satisfies $F_5(a)=5a-32\,\mathrm{id}$, so $\Lambda$ is Weil-stable in both directions. Both $a$ and $32\,\mathrm{id}$ send $K$ into $2\Lambda$ and reduce to geometric point maps $c,d:\bar P\to\bar\Lambda$.

In regular projection the presentation from $\bar K\oplus\bar J\oplus\bar J$ has dimensions $5\to2$; as in §3, the target dimension follows by exact projection along elementary modifications. In projected coordinates $e,v$ the kernel contains the three independent vectors $(0,e,0),(0,0,e),(e,0,v)$, the last by $4a=4N+32\,\mathrm{id}$. They exhaust the kernel. Hence the two top classes survive independently, and $F_5(c)=c+d$, $F_5(d)=d$. In particular the full point Hom has a nontrivial unipotent block. Odd and even powers of its Frobenius differ in their largest Jordan block size. These are precisely the opposite-parity extension degrees needed for a mod-$8$ pair over $\mathbf F_5$. Conversely if $L$ is the odd least common multiple of the scalar orders of a finite family of inherited rank-one zero-leg probes, degrees $1$ and $1+L$ give the same operator on every probe but give a mod-$8$ pair. This lower bound does not allow arbitrarily prescribed nonsemisimple zero-leg Weil systems.

### Allowing all modifications of bounded ambient targets

The obstruction of §8 also applies to the possibly infinite family of all inherited-Weil stable flat finite-index modifications of a **fixed finite set** of ambient standard tensor powers and fixed rank-one reference point objects. To see this, let $p^M X\subseteq\Lambda\subseteq X$, let $L_j$ be the inverse image of $\Lambda$ under $p^j:X\to X$, and let $S_j$ be the image of $L_j$ in $\bar X$, for $0\le j\le M$, with $S_{-1}=0$. Filter $\bar\Lambda$ by the images of $\Lambda\cap p^jX$. Multiplication by $p^j$ identifies its $j$th grade with $S_j/S_{j-1}$: the kernel on $L_j$ is $L_{j-1}+(L_j\cap pX)$, by cancellation in the flat $X$ (use $L_{-1}=0$ at $j=0$). This is a Weil-equivariant identification, and $S_M=\bar X$. Thus the two reductions have the same Weil composition factors. A Frobenius eigenline in a geometric point Hom gives an embedding of its rank-one reference point with the Weil arrow twisted by that eigenvalue. Only finitely many eigenvalues can occur as the ambient Weil factors and reference points vary over the fixed finite list. Their orders give a common prime-to-$p$ bound $L$ for every such modification. The pairs in §8 therefore work simultaneously for all these individual conjugacy tests, without any bound on the depth of the modifications. This does not assert lattice independence of the point-Hom semisimplification itself.


### Classification over a fixed base

Fix any base cardinality $B$ prime to the coefficient prime $p$, and continue to require induced Weil arrows on its extensions. For $p=2$, the unique attainable positive valuation at which a finite family can separate all pairs by individual conjugacy is $s=v_2(B-1)$. At that order **one standard leg is sharp** against finite semisimple zero-leg families. In contrast, for odd $p$ no attainable positive valuation permits uniform unmarked separation by a fixed finite family. This also holds for the bounded-ambient family above, using its common order bound $L$.

At odd $p$ let $m=\operatorname{ord}_{\mathbf F_p^\times}(B)$ and $s_0=v_p(B^m-1)$. A positive order requires $m\mid a'-a$, and then the order is $s_0+v_p(a'-a)$. Enlarge the prime-to-$p$ order bound $L$ by $m$ and take $a=L$, $a'=L(1+p^{k-s_0})$ for any $k\ge s_0$. These degrees are both $p$-units, so §8 gives a conjugacy collision. At $p=2$, odd degree differences give order $s$ and even differences give orders $k\ge s+t$, where $t=v_2(B+1)$. To produce a collision at any such $k$ take $a=L$, $a'=L(1+2^{k-s-t+1})$; both are odd. This leaves only the opposite-parity order $s$.

To obtain the one-leg witness whenever $s=v_p(B-1)\ge1$, use
\[
 a=N+p^{s+1}\mathrm{id},\qquad
 \Lambda=p^{2s+1}J+p^sK+\operatorname{im}(a).
\]
The three relations of the preceding construction are unchanged, with $p^s a=p^sN+p^{2s+1}\mathrm{id}$. On the surviving classes $F_B(c)=c-\bar u\,d$, $F_B(d)=d$, where $u=(B-1)/p^s$ is a unit. This gives the binary result by comparing opposite parity, and for odd $p$ with $B\equiv1\bmod p$ it gives **marked** detection at order $s$. Zero-leg sharpness at that order follows by taking $1,1+L$, with $L$ the prime-to-$p$ order bound of the zero-leg semisimple family.

There is no other positive order with uniform **one-leg marked** separation in this inherited model. For the quotient-point reference, the only possible eigenvalues in one leg are $1$ and $B\bmod p$, coming from the quotient and subobject point factors of $\bar J$. Both account for the entire two-dimensional regular projection. The depth filtration preserves these Weil factors under modification, and exact projection is injective on maps out of a point simple. If $B\not\equiv1\bmod p$, the action is therefore semisimple and its powers agree at every positive order. If $B\equiv1\bmod p$, its unipotent part has order dividing $p$, so the powers agree when $p\mid a'-a$. For a different reference the two possible eigenvalues carry a common prime-to-$p$ scalar twist; literal equality then also requires matching that twist. Such twists do not give uniform separation at any excluded order, since the degree difference can be chosen divisible by their orders without changing the required valuation. For example, one leg separates unmarked mod-$32$ pairs over extensions of $\mathbf F_{17}$, which is a different problem from comparing arbitrary field sizes modulo $32$.


### A marked bound for powers of one fixed base

Put $e=v_p(a'-a)$ and $r=p^e$. Over a fixed base $\mathbf F_B$ with $B\equiv1\bmod p$ (in particular every odd $B$ at coefficient two), **$r$ standard legs suffice** for marked separation of the induced powers $F_B^a,F_B^{a'}$. At odd $p$ with $m=\operatorname{ord}_{\mathbf F_p^\times}(B)>1$, the bound from this construction is $mr$ legs, not $r$. Neither assertion is an optimality claim.

Use the [reversed-depth construction](https://github.com/jawest/langlands-atg/blob/fd8591dc59f0042c490a89357f9d23bdf9e5bf61/research/gl2-h-leg-bound.md) with $g=m$ (take $m=1$ when $B\equiv1\bmod p$), $h=gr$, and Newton base $Q=B^g$. Intermediate weight-$gi$ maps use the descended cup at $(0,i)$ with $gi-1$ lowerings; if the remaining free-leg count is zero, its kernel summand is zero. All weights for the single base arrow are $Q^i$, and as $Q\equiv1\bmod p$ the reduced chain is a single unipotent block of size $r+1$. Its $r$th shift coefficient distinguishes the powers. The divided Newton estimate holds also when $p=2$ and $B\equiv3\bmod4$: $v_p(Q^d-1)$ is the sum over $\ell\ge1$ of indicators that $\operatorname{ord}_{p^\ell}(Q)$ divides $d$. An interval of $j$ consecutive positive differences has at least as many multiples of each order as $1,\ldots,j$, where the Newton pivot attains equality. Use the ambient depth $2s_r+2$ of the full construction.

For a short nonliftability check write $\rho:X_h\to P$ for the actual quotient with its induced arrow. The determinant cup and all fully lowered maps have zero composite to $P$, so $\rho(\Lambda)=p^{s_r+2}P$ from the identity term. Dividing the restriction by this scalar gives an integral map $\Lambda\to P$ that sends the reduced first marked class to the identity. Every integral map $P\to X_h$ has zero composite to $P$: the ballot weights relative to the quotient arrow are $\lceil h/2\rceil,\ldots,h$, whereas the endomorphism of the reference point has weight zero and integral point Hom is torsion-free. For odd $h$, compare with the ordinary reference $Z^{\star\lfloor h/2\rfloor}\star I$ with the subobject arrow on its last factor. This proves nonliftability without requiring an auxiliary prime with primitive residue.

At odd $p$ with $m>1$, forcing $g=1$ does not recover the smaller bound by this chain. Its diagonal entries modulo $p$ are the successive $B^i$; each eigenvalue occurs at most $\lceil(r+1)/m\rceil\le r$ times, so the entire reduced operator has order dividing $mr$. For example $p=3,B=2,r=3$ gives $F_B^6=1$ on that chain. By contrast, at $p=2,B=3,r=4$ the divided Newton valuations are $0,1,4,5,9$ and $F_B^4c_0=c_0+c_4$ on four standard legs.


## 10. Sharp depth for the shared-anchor reversed Newton generators

This is a lower bound in the specific generator family of the [reversed-depth proof](https://github.com/jawest/langlands-atg/blob/fd8591dc59f0042c490a89357f9d23bdf9e5bf61/research/gl2-h-leg-bound.md), not for arbitrary modifications on $h$ legs. Let $K_0=\ker(X_h\to P)$ for the actual quotient point, $f_0=\mathrm{id}$, and let $f_i$, $1\le i\le r$, be the positive-index shared-anchor maps of that construction. Write
\[
 a_0=u+p^A\mathrm{id},\qquad u\in\sum_{i=1}^r\mathbf Z_p f_i .
\]
The terminal reversed Newton map is a unit times $p^{A+s_r}\mathrm{id}$, where $s_r=\sum_{d=1}^r v_p(Q^d-1)$. If $a_0:X_h\to\Lambda$ descends geometrically modulo $p$ through $P$, survival of the terminal class requires $A\ge s_r+1$. Thus the least possible ambient depth in this family is $2s_r+1$, attained by the depth-saving variant. The lower bound is independent of the choice of joint kernel correction.

Indeed, the positive maps all land in $K_0$, and $f_jf_i=0$ integrally for all $i,j>0$. Here is a proof of the latter that does not interchange arbitrary point maps with corrected exchanges. For $i<r$, put $l_i=gi+1$ and choose the corrected permutation defining $f_i$ within the initial $l_i$ slots. Its integral factorization is
\[
 f_i=(D_i\pi^{\star l_i})\star\mathrm{id}^{\star(h-l_i)},
 \qquad D_i:I^{\star l_i}\longrightarrow J^{\star l_i}
\]
with $D_i$ of relative weight $-1$. Every positive $f_j$ starts by taking the point quotient on the first two slots; denote the common quotient on those slots by $b$. The prefix composite in $bf_i$ has weight $+1$, since it applies two maps $\pi$ after $D_i$. Translating away the first two point factors gives a map $I^{\star(l_i-2)}\to X_{l_i-2}$ of weight $+1$. The integral ballot weights relative to that reference are $-\lfloor(l_i-2)/2\rfloor,\ldots,0$; this uses the determinant-and-one-point reference in odd length as before. Torsion-free integral Hom therefore forces the composite to vanish. For $i=r$, $f_r=N^{\star h}$ and $bf_r=0$ follows from $\pi\iota=0$ on the point image of $N$. Hence $u^2=0$.

For $A\ge1$ descent means $a_0(K_0)\subseteq p\Lambda$. Consequently $a_0u=p^Au$ lands in $p\Lambda$, and
\[
                 p^{2A}\mathrm{id}=p^Aa_0-a_0u
\]
also lands there. If $A\le s_r$, the terminal column is then zero on reduction. When $A=0$, $1+u$ restricts to an automorphism of $K_0$, so descent would give $K_0\subseteq p\Lambda\subseteq pX_h$, contradicting its nonzero projected reduction. Finally, an ambient depth smaller than $A+s_r$ itself kills the terminal column. This proves the numerical bound without assuming that the full unscaled kernel is among the generators of $\Lambda$.

For the matching upper bound in the depth-saving variant, put $s=s_r$. The first paired kernel relation comes from $p^s a_0$; its first component is the $f_r$ top column. For $1\le j<r$, use $p^{s-s_j-1}a_j$ instead. This multiplier is divisible by $p$, and the terminal coefficient is $\widetilde P_j(1)/p^{s_j+1}$, integral by LTE and $v_p\binom rj\ge1$. The remaining first components have the independent reversed pivots $f_{r-1},\ldots,f_1$. Thus the relation count still gives survival at $M=2s_r+1$. The scoped depths at the six- and eight-leg benchmarks are respectively $9$ and $31$.


## 11. Exact fixed-base standard-leg count for marked separation

Fix a split base of cardinality $B$ prime to the coefficient prime $p$, with the induced Weil arrows on all its extensions. Put $m=\operatorname{ord}_{\mathbf F_p^\times}(B)$, $e=v_p(a'-a)$ and $r=p^e$. Consider uniform separation of marked operators for pairs of positive extension degrees with this $e$ and with $B^a\equiv B^{a'}\bmod p$. In the inherited flat finite-index modification model of §9 the exact number of standard GL₂ legs is **$mr$**. The lower bound permits a fixed finite list of rank-one point reference twists. It is not a statement about unmarked conjugacy or comparisons between unrelated base fields.

**An integral linear test.** A Weil arrow itself is not a linear endomorphism of the underlying sheaf. Choose a finite closed union of split affine Schubert varieties containing $X_n$, in its component, and work in the geometric ordinary orbit-constructible perverse heart, forgetting equivariance. By [Riche–Soergel–Williamson, §§2.1–2.4](https://arxiv.org/pdf/1209.3760v1#page=9), in particular Proposition 2.4.1 and Corollary 2.4.2, the modular projective cover of the length-zero point has a flat integral projective lift $E$. These results are from the general stratified-variety part, not the later large-prime theorem.

Here the orbit strata are affine spaces, and the constancy condition (2.1.1) follows from equivariance: a deep congruence subgroup acts trivially on the finite union and the resulting smooth Iwahori quotient has algebraic sections over its orbits. Explicitly, for a representative $\operatorname{diag}(z^a,z^b)\sigma$, set $d=a-b+\mathbf 1_{\sigma\ne1}$. The upper and lower stabilizer root thresholds are $\max(0,d)$ and $\max(1,1-d)$, respectively; triangular elimination gives sections using upper root coefficients in degrees $0,\ldots,d-1$ when $d\ge0$ and lower root coefficients in degrees $1,\ldots,-d$ when $d<0$. Smooth base change gives equivariance of the stratum direct images, and pulling it back along a section makes their restrictions constant. This avoids assuming affine spaces are étale simply connected.

Let $P_n$ be the quotient point with its actual quotient arrow. Choose the cover $\epsilon:E\to P_n$ lifting the modular cover. Frobenius pullback preserves $E$ up to isomorphism by uniqueness of the lifted projective. Normalize a Weil arrow of $E$ so that $\epsilon$ is Weil, using $\operatorname{Hom}(E,P_n)\cong\mathbf Z_p$. The resulting functor $M(Y)=\operatorname{Hom}(E,Y)$ is exact and has actual Frobenius transport on its values. For flat $Y$ the multiplication-by-$p$ sequence, projectivity and coefficient adjunction give $M(Y)/p=M(\bar Y)$, where the right-hand side uses $\bar E$. Precomposition with the modular cover injects modular point Hom into this test.

**Integral annihilator.** The modular regular projection of [BRR, §5.1 and Theorem 5.4](https://arxiv.org/pdf/2005.05583v2#page=25) gives point composition multiplicity $2^n$ for $\bar X_n$, so $M(X_n)$ is free of rank $2^n$. Lift $\epsilon$ along $X_n\twoheadrightarrow P_n$ to $x\in M(X_n)$. Write $N_S=\prod_{i\in S}N_i$ for the commuting, square-zero standard-leg monodromy operators. The vectors $N_S x$ form an integral basis: in a nonzero modular relation take an inclusion-minimal contributing subset $S$ and apply $N_{S^c}$. This leaves only its coefficient times the nonzero total lowering, which factors through the point quotient and then the point inclusion. The rank and Nakayama finish the argument.

Frobenius sends $x$ to $x$ plus a combination of the nonempty-subset vectors. Indeed the quotient map sends $x$ to the Weil generator and kills every nonempty lowering. Since each $N_i$ has relative weight $B$, the subset-size filtration has scalar $B^j$ on size $j$. Hence the actual linear transport on $M(X_n)$ satisfies
\[
\prod_{j=0}^n(F_B-B^j)=0 .
\]
The identity restricts integrally to $M(\Lambda)$ for every inherited flat modification, descends by the proved base change, and holds on the marked point Hom. This does not require the inclusion $\bar\Lambda\to\bar X_n$ to remain monic.

**The sharp threshold.** For $n<mr$, each residue root of the annihilator has multiplicity at most $r$. Thus the reduced annihilator divides $(T^m-1)^r=T^{mr}-1$. For a fixed finite list of reference twists, let $L$ be a prime-to-$p$ common multiple of $m$ and all their residue scalar orders. The pair of extension degrees $1,1+Lr$ then has identical marked operators simultaneously on all inherited modifications below $mr$ legs with those references. The difference has $p$-valuation exactly $e$. The cardinality valuation is $v_p(B^m-1)+e$ at odd $p$; at $p=2$ it is $v_2(B-1)$ if $e=0$ and $v_2(B-1)+v_2(B+1)+e-1$ otherwise. The upper construction in §9 works uniformly with $mr$ legs, proving equality.

For example, $p=3$, $B=2$, $e=1$ gives $m=2$ and six legs; below six the reduced transport satisfies $F_B^6=1$ with the quotient reference. At $p=2$, $B=3$, $e=2$, four legs are needed and the cardinality valuation is four. The residue-root count is directly reproducible: among the integers $0,\ldots,n$ each congruence class modulo $m$ appears at most $\lfloor n/m\rfloor+1$ times.


## 12. The depth bound is unchanged for arbitrary highest-weight generators

Take exactly $h=gr$ standard legs and Newton base $Q=B^g$, with $v_p(Q^r-1)>0$. In the reversed Newton construction, keep the identity terminal and write $a_0=p^A\mathrm{id}+\sum_{i=1}^{r-1}U_i+C$, where $U_i$ is any integral geometric eigenmap of relative weight $gi$ and $C$ has weight $h$. Assume the Newton columns take values in the inherited flat modification $\Lambda$, $a_0(K_0)\subset p\Lambda$, and the reduced terminal column factors through the actual quotient point. Then terminal survival forces $A\ge s_r+1$ and ambient depth at least $2s_r+1$. Equality is attained by §10. No pairwise vanishing hypothesis on the $U_i$ is needed.

Apply the exact projective test $M$ of §11. On $M(X_h)\otimes\mathbf Q_p$, the labels $B^0,\ldots,B^h$ are distinct and the two extreme eigenspaces are lines, by the subset basis. Thus $M(C)$ is a scalar multiple of the full lowering $M(N^{\star h})$: both annihilate weights other than zero and send weight zero into weight $h$. This scalar is integral, since the full lowering sends the chosen lift $x$ to the primitive basis vector $N_{\mathrm{all}}x$. In particular the image of $M(C)$ lies in $M(K_0)$ and all positive-weight maps kill it. This is an identity in the test, not an assertion of global faithfulness. Consequently $p^A M(C)=M(a_0)M(C)$ lands in $pM(\Lambda)$.

Set $H(T)=\prod_{i=1}^{r-1}(T-Q^i)$. Applying $H$ to the relative Frobenius transport of $a_0$ is an integral combination of the first $r$ reversed Newton columns. It isolates the identity and $C$ terms; their respective polynomial coefficients have the same valuation $s_{r-1}$ by
\[
H(Q^r)=(-1)^{r-1}Q^{r(r-1)/2}H(1).
\]
Multiply this relation by $p^{s_r-s_{r-1}}$. Its tested image is in $pM(\Lambda)$. If $A\le s_r$, the tested $C$ term already belongs there by descent, so $p^{A+s_r}M(X_h)\subseteq pM(\Lambda)$. The reduced terminal point map vanishes because the projective point cover detects it by precomposition. Depth smaller than $A+s_r$ would also kill the terminal: if $p^D X_h\subseteq\Lambda$ and $D<A+s_r$, then $p^{A+s_r}X_h\subseteq p\Lambda$. This proves the bound for the enlarged generator class. It does not rule out different terminals, different descent mechanisms, or placing the same weight grid on more standard legs.


## 13. Monodromy-compatible weight-zero terminals cannot save depth

In §12 replace the identity by an integral weight-zero geometric endomorphism $Z$ commuting with total monodromy. Keep the same source, the geometric descent through the standard point quotient, and the reversed Newton weight grid. The terminal is now a unit times $p^{A+s_r}Z$. The depth bound remains $2s_r+1$. If $Z$ kills the highest line in the projective test, its descended terminal class vanishes at every depth.

Let $L=M(X_h)$, with the projective test of §11. Write $\tau_i$ for the adjacent corrected exchanges, and $S=\bigcap_i\ker(M(\tau_i)-1)\subset L$. This is saturated. Over $\mathbf Q_p$, take a weight-zero vector $y$ mapping to the quotient generator. The exchanges preserve the quotient and commute with transport, so they fix $y$. They commute with total monodromy under the central tensorator (see [Achar–Riche, §§2.4 and 3.4](https://riche.perso.math.cnrs.fr/central.pdf), and [BRR, Proposition 4.4](https://arxiv.org/pdf/2005.05583v2#page=21) after reduction). Hence $y,Dy,\ldots,D^hy$ belong to $S_{\mathbf Q_p}$, where $D=\log\prod_i(1+N_i)=\sum_iN_i$ over $\mathbf Q_p$. They are independent by their distinct weights and $D^hy=h!N_{\rm all}y\ne0$.

In the modular regular projection the simultaneous kernel of the corrected exchanges is the ordinary permutation invariants of the word basis. It has dimension $h+1$ in every characteristic, and the all-$v$ tensor maps onto the projected quotient point. Exactness of the projection and of the projective test gives the same dimension for the simultaneous kernel in $L/pL$, and surjectivity onto the point in the test. Indeed both exact functors measure point composition multiplicity, also for the kernel and the image in the point. Saturation now gives equality of $S/pS$ with that modular kernel. In particular one can choose $x\in S$ mapping to the generator of $M(P)$. No division by $h!$ is used integrally.

Since $Z$ commutes with Frobenius and $D$, it acts on this whole rational chain by its scalar $\lambda$ on $y$. Thus $M(Z)|_S=\lambda\,\mathrm{id}$ with $\lambda\in\mathbf Z_p$, and the same scalar acts on the highest line. If $\lambda=0$, the terminal kills $x$ before reduction. A terminal that descends through the point is detected by evaluation at $\bar x$, so its point class vanishes.

Otherwise put $l=v_p(\lambda)$. The tested composition $M(a_0)M(C)=p^A\lambda M(C)$ has image in $pM(\Lambda)$ by descent, exactly as in §12. Applying the same short interpolation polynomial shows that $A+l\le s_r$ would kill the entire tested terminal. Survival therefore gives $A+l\ge s_r+1$. Evaluation at $x$ gives a vector of $L$ divisible by $p^{A+s_r+l}$, so survival further requires ambient depth at least $A+s_r+l\ge2s_r+1$. This includes monodromy-compatible combinations of corrected exchanges and integral cup operators, not arbitrary terminals or a different descent mechanism.


## 14. One extra leg lowers the sharp depth for the full standard source

Use the all-cardinality parameters of §7 with $g\ge2$, $h=gr$ and $s_j=\sum_{a=1}^jv_p(Q^a-1)$. For the full standard source with its usual point quotient, the reversed Newton construction with monodromy-compatible weight-zero terminal has sharp depth $2s_r+1$ on $h$ legs (§13) and **$s_r+1$ on $h+1$ legs**. The numerical upper depth on the larger leg count was already available with a different source in §7; here the source remains the full standard tensor power. No minimum outside this reversed Newton family is asserted.

Let $n=h+1$, $X=J^{\star n}$, $K=\ker(X\to P)$ and $d=s_r+1$. For odd $p$, use one disjoint pair per index with projector $(1+\tau)/2$ and signed direction $ev-ve$. For $p=2$, use disjoint triples with cyclic average $(1+\sigma+\sigma^2)/3$ and two signed directions $eve-vee$ and $eev-vee$. Here the exchanges are corrected and $\sigma$ is the three-cycle. Let $Z$ be the product of all block projectors. Place one signed cup per index $i$ in its assigned block, lower the other letters in the first $gi+1$ positions, and leave the suffix free. The block fits since $2i\le gi+1$ for pairs and $3\lceil i/2\rceil\le2i+1$ for triples. The resulting weight-$gi$ map $U_i=d_i b_i$ has the integral descended-cup factorization, with $b_i(K)$ contained in the full free-tail quotient kernel $K_i$. In particular $K_r=0$. The exchanges preserve the full quotient, so $Z(K)$ is a flat direct summand of $K$.

Use $a_0=U_r+p\sum_{0<i<r}U_i+pZ$, let $a_j=\widetilde P_j(\mathcal B)a_0$ be the reversed Newton columns with $\mathcal B U_i=Q^iU_i$ and $\mathcal B Z=Z$, and take
\[
\Lambda=p^d X+Z(K)+\sum_{0<i<r}d_i(K_i)+\sum_{0\le j<r}\operatorname{im}a_j .
\]
Each $a_j(K)$ lies in $p\Lambda$: the only unscaled positive map at $j=0$ kills $K$, and for $j>0$ its Newton coefficient is zero. This is descent in the geometric category, not in projection.

For survival let $D=2^n$, let $z$ be the rank of the projected $Z$, and put $b=z-1+\sum_{i=1}^{r-1}(2^{n-gi-1}-1)$. Thus $z=3^r2^{n-2r}$ for pairs and $z=4^{\lceil r/2\rceil}2^{n-3\lceil r/2\rceil}$ for triples. Positive projected columns lie outside the invariant block: an earlier block is all-$e$ in every later group, and within a triple the two signed directions are independent, including modulo two. Consequently their free-tail columns are independent of one another and of the image of $Z$. The presentation has dimension $b+(r+1)D$ and target dimension $D$. Its kernel is exhausted by $r(D-1)$ middle directions from geometric descent, $b$ unscaled directions in the final summand and $r$ extra Newton pivots. The first extra pivot comes from $p^da_0$ and is the top $U_r$ column. For $1\le j<r$, multiply $a_j$ by $p^{s_r-s_j}$; dividing the resulting relation by the ambient $p^d$ gives an integral pivot with unit $U_{r-j}$ coefficient, by the reversed Newton valuation. The terminal $a_r$ is a unit times $p^dZ$ and its top word $Z(v^{\otimes n})=v^{\otimes n}$ is independent of these directions. Thus all $r+1$ point maps survive.

The base transport is integral triangular, $\mathcal B a_j=Q^{r-j}a_j+a_{j+1}$, with $a_{r+1}=0$. The other generators are independently stable. All allowed $q^g$ belong to the pro-$p$ cyclic closure of $Q$; continuous powers of the triangular operator give actual transport, since they act on the integral eigenmaps with the specified weights. In reduction the marked chain is $(1+D_0)^{\theta(q)}$, where $Q^{\theta(q)}=q^g$ and $D_0$ is the single shift. The exponent-difference criterion of §7 therefore gives the same uniform separation.

For the matching lower bound, keep the geometric point quotient and monodromy-compatible terminal from §13 and first column $p^AZ$ plus positive weights. Let $\lambda$ be the terminal scalar on the saturated symmetric lift of that section, with $l=v_p(\lambda)$ if nonzero. If it is zero, the terminal point map vanishes. Otherwise reducing $a_0$ into the unmodified $X$ shows $A+l\ge1$: the quotient coefficient of a point map into $X$ is zero, because the first raised-degree term of projected total monodromy applied to the all-$v$ word has nonzero one-$e$ coefficients, which no other word can contribute. Positive-weight terms have zero quotient component by the test of §11. Evaluating the terminal on the saturated lift now forces depth at least $A+s_r+l\ge s_r+1$.

Exact projected checks, separate from the geometric proof, give the following presentation and kernel dimensions. These counts are reproduced directly by the formulas for $b$ and $D$ above.

| Coefficient prime | Legs | Depth | Presentation | Kernel |
|---:|---:|---:|---:|---:|
| 2 | 3 | 4 | 19 | 11 |
| 2 | 5 | 8 | 114 | 82 |
| 2 | 9 | 16 | 2768 | 2256 |
| 3 | 3 | 2 | 21 | 13 |
| 3 | 7 | 5 | 583 | 455 |
| 5 | 5 | 2 | 87 | 55 |

For the binary five-leg example, $Q=9$, $r=2$, $a_0=C+2U+2Z$, $a_1=-144U-160Z$, and $a_2=1280Z$. The depth changes from 15 on four legs to 8 on five. The other benchmark changes are 9 to 5 on six versus seven ternary legs and 31 to 16 on eight versus nine binary legs.


## 15. A single cyclic projector handles the fixed-base unit case

Fix a base $B\equiv1\bmod p$, and put $r=p^e$ with $e\ge1$. For marked separation of induced powers with $v_p(a'-a)=e$, the sharp depth in the full-standard-source reversed Newton family is $2s_r+1$ on $r$ legs and **$s_r+1$ on $r+1$ legs**, with $s_j=\sum_{i=1}^jv_p(B^i-1)$. This is a fixed-base result, including $B\equiv3\bmod4$ at coefficient two. It does not compare unrelated cardinalities.

The disjoint blocks of §14 do not fit when the weight step is one. Instead take $n=r+1$, let $\sigma$ cyclically permute all $n$ standard legs using corrected exchanges, and set $Z=n^{-1}\sum_{j=0}^{n-1}\sigma^j$. The denominator is a unit. For $1\le i\le r$, the geometric map $U_i$ uses the descended cup on $(0,i)$, lowers positions $1,\ldots,i-1$, and leaves the suffix free. It has relative weight $i$ and factors through the first $i+1$ point quotients; it takes the full geometric source kernel into the corresponding free-tail kernel under the factorization, as in §14.

Here the columns are not individually killed by $Z$. Instead use the following independence argument. A column of $U_i$ is the difference of words with $v$-sets $\{i\}\cup T$ and $\{0\}\cup T$, for $T\subseteq\{i+1,\ldots,r\}$. The non-anchor word is a unique pivot. Their joint span consists of vectors with zero empty coefficient and with
\[
c_{\{0\}\cup T}+\sum_{i=1}^{\min T-1}c_{\{i\}\cup T}=0,\qquad \min\varnothing=n.
\]
Its intersection with the cyclic invariants is zero. For singletons the empty-$T$ equation is multiplication by the unit $n$. For a subset with at least two letters, rotate a smallest cyclic gap $\delta$ to begin at zero. Every other term of its equation has a smaller gap, at most $\delta-i$. Induction on the gap, starting at one, kills all coefficients. Thus the column span is disjoint from the image of $Z$ in every residue characteristic in scope.

Use the same $a_0=U_r+p\sum_{0<i<r}U_i+pZ$, lattice, and geometric descent as §14, now with Newton base $B$. Set $z=n^{-1}\sum_{j=0}^{n-1}2^{\gcd(n,j)}$, the number of cyclic orbits, and $b=z-1+\sum_{i=1}^{r-1}(2^{r-i}-1)$. The presentation has dimension $b+(r+1)2^n$ and target dimension $2^n$. The kernel relations are the same three groups as in §14; the terminal word survives by the disjoint-span lemma. The Newton valuations follow by counting multiples of each order of $B$ modulo $p^\ell$ in consecutive intervals, so apply without change at binary slope $3\bmod4$. Modulo $p$ the marked classes carry $1+D_0$ with one shift of size $r+1$; $F_B^{a'}-F_B^a$ sends the first class to $((a'-a)/r\bmod p)$ times the last. The saturated-lift lower bound of §14 still applies to this monodromy-compatible terminal and gives depth $s_r+1$ on $r+1$ legs.

For $(p,B,r)=(2,3,2)$ and $(3,4,3)$, the respective leg counts change from two to three and from three to four, and in both examples depth changes from nine to five. Independent finite-field row reductions of the cyclic coefficient equations give rank $z-1$ in these cases and for $(2,3,4)$, $(5,11,5)$, $(2,5,8)$ and $(3,4,9)$.


## 16. Absolute depth bounds on the first two leg counts

Fix $B\equiv1\bmod p$, $r=p^e$ with $e\ge1$, and write $s_r=\sum_{i=1}^rv_p(B^i-1)$. Among **all inherited flat finite-index modifications** of the full standard powers with the quotient-point reference, the minimum ambient depth for marked separation at $v_p(a'-a)=e$ is **$2s_r+1$ on $r$ legs and $s_r+1$ on $r+1$ legs**. The lower bounds do not assume Newton generators, a chosen terminal map, or stability under the individual leg operators. The constructions in §§9–10 and 15 attain the bounds. The base field and its induced Frobenius arrows are fixed.

**Symmetric lowering acts by precomposition.** Let $E,\epsilon,x$ be the projective cover and symmetric integral lift of §§11 and 13 on $n$ legs. In the subset basis, identify $M(X_n)=A=\mathbf Z_p[z_1,\ldots,z_n]/(z_i^2)$, with $1$ represented by $x$ and $z_i$ acting by $N_i$. Let $\sigma_j$ denote the elementary symmetric functions. The vectors $\sigma_jx$ form an integral basis of the corrected-exchange invariants: rationally they are the divided powers of the symmetric logarithmic chain, and their disjoint primitive subset coordinates make their span saturated.

The image $U$ of $\bar x$ in the ordinary modular perverse heart is equivariant, even though the source cover need not be. On the finite Schubert union use a smooth connected quotient of the Iwahori. Shifted pullback along its projection is fully faithful on the perverse heart by connectedness, Künneth and the vanishing of negative perverse Ext; hence the equivariant forgetful functor is exact and fully faithful. Its simple objects remain simple after forgetting, since the orbit stabilizers are connected. Its essential image is therefore closed under subquotients by [BRR, Lemma 7.12](https://arxiv.org/pdf/2005.05583v2#page=41). This applies to $U$.

Under [BRR's modular regular equivalence](https://arxiv.org/pdf/2005.05583v2#page=25), the resulting subrepresentation of the standard tensor power contains a vector with unit all-$v$ coefficient, since $\rho\bar x=\bar\epsilon$. Applying the algebraic translation $\prod_i(1+tN_i)$, the coefficient of $t^j$ has first nonzero lowering degree $j$ with the corresponding sum of $j$-subset words. These $n+1$ independent coefficients belong to the subrepresentation. Its dimension is at most $n+1$ by corrected-exchange invariance. Thus $M(U)$ is the full modular symmetric span. Projectivity of $\bar E$ lifts these maps through $\bar E\twoheadrightarrow U$. Reduction of $\operatorname{End}(E)$ is onto $\operatorname{End}(\bar E)$ by [RSW Proposition 2.4.1(4)](https://arxiv.org/pdf/1209.3760v1#page=16); Nakayama gives integral $u_j$ with $xu_j=\sigma_jx$ and $\epsilon u_j=0$ for $j>0$.

For any modification, put $L=M(\Lambda)$. Precomposition therefore gives $\sigma_jL\subset L$ and $\sigma_j y\in pL$ for every lift $y\in L$ of a marked modular point class and $j>0$. Frobenius sends $x$ to $g x$ with $g=1+\sum_{j>0}g_j\sigma_j$, by symmetry and quotient normalization. Multiplication by $g^{-1}$ preserves $L$ and reduces to the identity on these classes. Hence one may use the diagonal operator $T(z_S)=B^{|S|}z_S$ to compute the marked action, without splitting the original Weil sheaf. Separation requires $(T-1)^r y\notin pL$, because the exponent difference has $p$-valuation $e$ and the reduced action is unipotent.

**On $n=r$ legs.** The two polynomials $\prod_{j=0}^{r-1}(T-B^j)$ and $\prod_{j=1}^r(T-B^j)$ both reduce to $(T-1)^r$. Applied to $y$ they isolate the top coefficient $t$ and constant coefficient $c$, respectively, each times $p^{s_r}$ and a unit. Both values survive modulo $pL$. But $\sigma_r y=c z_1\cdots z_r\in pL$, so $v_p(c)>s_r+v_p(t)\ge s_r$. Survival of the constant value forces depth at least $2s_r+1$.

**On $n=r+1$ legs.** The joint annihilator of positive $\sigma_j$ modulo $p$ has no constant or linear terms. Use $\sigma_n$ for the constant coefficient, $\sigma_{n-1}$ for the sum of the linear coefficients, and $\sigma_{n-2}$ for the sums with one coefficient omitted; here $n\ge3$. The polynomial $\prod_{j=2}^{r+1}(T-B^j)$ still reduces to $(T-1)^r$ and kills weights at least two. Its value at weight one has valuation $s_r$, and at weight zero has valuation at least $s_r$, since $B^{r+1}-1$ is divisible by $B-1$. The two remaining components of $y$ are divisible by $p$. The polynomial value hence belongs to $p^{s_r+1}A$ and must survive modulo $pL$, forcing depth at least $s_r+1$.

For $p=2$, $B=3$, $e=1$, these are depth nine on two legs and depth five on three. The low-degree annihilator calculation was independently checked on all 16 and 256 binary word vectors, respectively. This result does not assert a minimum for other reference types, unrelated base fields, or numbers of legs beyond the first two.


### Base cardinality of nontrivial residue order

At odd $p$, put $m=\operatorname{ord}_{\mathbf F_p^\times}(B)>1$, $r=p^e$ for $e\ge0$, $h=mr$, and $s=\sum_{i=1}^rv_p(B^{mi}-1)$. For fixed-base marked separation with $m\mid(a'-a)$ and $v_p(a'-a)=e$, the absolute depths are **$2s+1$ on $h$ legs and $s+1$ on $h+1$ legs** in the same inherited quotient-point model. The congruence condition is essential: without it, simple residue eigenvalues already separate.

The geometric lifting and diagonal normalization above did not use $B\equiv1\bmod p$. Now $T^m$ is unipotent on reduction, and separation requires $(T^m-1)^r y\notin pL$. At $n=h$, the products over $j=0,\ldots,h-1$ and $j=1,\ldots,h$ of $(T-B^j)$ both reduce to $(T^m-1)^r$, since each is a union of $r$ full periods of the residue roots. They isolate the top and constant coefficients with valuation $s$: only differences of exponents divisible by $m$ contribute. The relation $\sigma_h y\in pL$ now gives the same extra divisibility of the constant coefficient and the lower bound $2s+1$.

At $n=h+1\ge3$, use the product over $j=2,\ldots,h+1$. It reduces to the same polynomial and leaves only degrees zero and one. The multipliers in both degrees have valuation $s$ because the shifted intervals $[1,h]$ and $[2,h+1]$ contain the same multiples of $m$. Both coefficients of $y$ carry an extra $p$, giving the lower bound $s+1$. The constructions of §§9–10 and §14, with step $g=m$ and Newton base $Q=B^m$, attain these bounds for induced powers of the fixed base. When $r=1$ the intermediate Newton relations are empty.

For example, at $p=3,B=2,e=0$, the depths are 3 and 2 on two and three legs; for $e=1$ they are 9 and 5 on six and seven legs. For $p=5,B=2,e=1$, they are 13 and 7 on twenty and twenty-one legs. These endpoint valuations can also be computed from $s=r\,v_p(B^m-1)+v_p(r!)$.


## 17. A universal depth floor, attained on four legs in the smallest binary case

In the fixed-base marked model of §16, retain $m=\operatorname{ord}_{\mathbf F_p^\times}(B)$, $r=p^e$, $h=mr$ and $s=\sum_{i=1}^rv_p(B^{mi}-1)$. Require $m\mid a'-a$. For every leg count $n\ge h$, **depth at least $s$** is necessary. In the normalized diagonal test use $\prod_{j=n-h+1}^n(T-B^j)$. It reduces to $(T^m-1)^r$, and its nonzero values on lower degrees have valuation at least $s$: the valuations count multiples of the orders of $B$ modulo $p^\ell$ in an interval of $h$ consecutive positive integers, and each count is minimized on $1,\ldots,h$. Thus the polynomial value lies in $p^s A$ and must survive in $L/pL$ for separation. This lower bound is independent of the number of spare standard legs.

For $p=2,B=3,e=1$, this gives depth four as a lower bound. It is attained at **four standard legs**, so the first three finite minima, at two, three and four legs, are **nine, five and four**. This construction uses integral point maps rather than genuinely modular first classes.

Let $C=ve-ev$ denote the integral signed determinant cup in projection. On four legs choose the integral ballot maps with readings $u_2=C\otimes C$, $u_3=C\otimes ee$, $u_4=eeee$, of quotient-reference weights $2,3,4$. Their projected reductions are independent, so their joint map from three free point lines has flat cokernel and identifies a saturated point subobject $W$ of $X_4$. Set
\[
c_0=u_2+u_3+u_4,\qquad c_1=18u_3+72u_4,\qquad c_2=3888u_4.
\]
Transport sends $c_0\mapsto9c_0+c_1$, $c_1\mapsto27c_1+c_2$, and $c_2\mapsto81c_2$. If $W'$ is their integral span, ordinary triangular elimination gives $16W\subseteq W'$ (the column Smith orders are $0,1,4$). Take $\Lambda=16X_4+W'$. Its exact quotient by $W'$ is $16(X_4/W)$, which is flat; thus all three classes survive as actual geometric point maps on reduction. The reduced transport is one unipotent block of size three, distinguishing every pair in scope. The displayed identities and Smith orders are finite integer controls for the construction.


## 18. The complete fixed-base marked depth sequence

Keep the notation and hypotheses of §17 and assume $h\ge2$. Among inherited flat finite-index modifications of the full standard power with the quotient-point reference, the minimum depth at each leg count is
\[
d_{\min}(n)=
\begin{cases}
2s+1,&n=h,\\
s+1,&h<n<2h,\\
s,&n\ge2h.
\end{cases}
\]
No leg count below $h$ suffices uniformly by §11. The minimum here is for marked comparison of induced powers of one base, with $m\mid(a'-a)$ and $v_p(a'-a)=e$.

**Intermediate lower bound.** In §16's diagonal test the ambient reduction of any point lift is killed by all positive elementary symmetric lowerings, equivalently fixed by the algebraic translation $\prod_i(1+t z_i)$. Its homogeneous degree-$j$ component has torus weight $2j-n$ in the standard $\mathrm{SL}_2$ tensor power. A nonzero upper-unipotent-fixed weight vector has nonnegative weight in any characteristic: a nonzero matrix coefficient of that vector descends along the first-column map $\mathrm{SL}_2\to\mathbf A^2\setminus\{0\}$, a locally trivial upper-unipotent torsor. The matrix coefficient is homogeneous of the same weight as the vector by right-torus scaling. Regular functions on the punctured plane extend to polynomials, so its degree cannot be negative. Consequently all point-lift components of degree $j<\lceil n/2\rceil$ are divisible by $p$ in the ambient test module. For $n<2h$, §17's polynomial kills degrees above $n-h<\lceil n/2\rceil$, so its value is in $p^{s+1}A$. That value must survive in the reduced modified test, forcing depth at least $s+1$.

**Intermediate upper bound.** Pad the depth-$s+1$ modification $\Lambda_0\subset X_{h+1}$ of §§14–16 by convolving with $t=n-h-1$ standard central legs. The padded object is flat perverse: derived reduction commutes with convolution, the modular convolution is perverse by [BRR Theorem 4.2(2)](https://arxiv.org/pdf/2005.05583v2#page=20), and the multiplication-by-$p$ triangle and perverse Nakayama then give integral perversity and flatness. The original inclusion and reverse multiplication-by-$p^{s+1}$ map have both composites equal to $p^{s+1}$. After convolution this still holds, so flatness gives an actual monic inherited modification of depth at most $s+1$. Append the point inclusion on each spare leg to the existing marked maps. The [exact monoidal regular quotient](https://arxiv.org/pdf/2005.05583v2#page=25) reads the appended maps as the original independent vectors tensored with $e^{\otimes t}$, so the geometric point maps remain independent. The additional transport scalar is $B^t$, which cannot affect separation for differences divisible by $m$.

**Attainment of the floor for $n\ge2h$.** Take the integral point maps $u_i$, $0\le i\le r$, whose projected words have $h-mi$ determinant cups and $n-2(h-mi)$ point letters. They have distinct lowering degrees, independent reductions, and weights $n-h+mi$. Their integral joint image $W$ is a saturated free point subobject as in §17. Let $\lambda_i=B^{n-h+mi}$, $f=\sum_i u_i$ and $c_j=\prod_{\ell<j}(F-\lambda_\ell)f$, where $F$ denotes transport on the maps. The coefficient of $u_i$ is zero for $i<j$, and for $i\ge j$ has valuation at least $s_j=\sum_{\ell=1}^j v_p(B^{m\ell}-1)$, with equality at the diagonal, by interval counts of multiples of the orders of $B^m$ modulo $p^a$. Thus the normalized columns form an integral unit triangular basis, and the span $W'$ of the $c_j$ contains $p^sW$. The modification $p^sX_n+W'$ has flat quotient by $W'$ and all integral point classes survive after reduction. On them transport is $\alpha I+D$ with $\alpha=B^{n-h}\bmod p$ and $D$ a shift of size $r+1$. If $a'-a=ru$ with $p\nmid u$ and $m\mid a'-a$, the difference on the first class is $u\alpha^{a-r}$ times the last, hence nonzero. This attains §17's universal floor.

For example, $p=2,B=3,e=2$ gives $h=4,s=9$: depth 19 at four legs, 10 at five through seven, and 9 from eight onward. At $p=3,B=2,e=1$ it gives $h=6,s=4$: depth 9 at six legs, 5 at seven through eleven, and 4 from twelve onward. The intermediate polynomial valuations and the normalized Newton triangular identities admit independent exact integer checks in these and the other displayed benchmarks.


### The one-leg endpoint

For $h=1$, equivalently $B\equiv1\bmod p$ and $v_p(a'-a)=0$, the same sequence holds with the middle range empty: depth $2s+1$ on one leg and $s$ on every $n\ge2$, with $s=v_p(B-1)$. The endpoint-polynomial proof in §16 on $n=r=1$ and the universal floor in §17 apply directly. The saturated two-weight point lattice of §18 attains $s$ for $n\ge2$.

For one leg, take the §9 modification generated by $p^sK$, $A=N+p^{s+1}\mathrm{id}$ and $D=p^{2s+1}\mathrm{id}$. The last generator is redundant using $p^sA=p^sN+D$. The geometric quotient of the modification is $p^{s+1}P$, with kernel $p^sK$: the image of $A$ intersects $K$ in $p^{s+1}K$. Both reduced point columns descend through the full geometric kernel. The $A$ column maps to the normalized quotient generator, and the $D$ column is the negative primitive point map in the reduced kernel, by the same relation. Thus they are independent. Transport sends $A$ to $BA-((B-1)/p^s)D$ and fixes $D$, giving separation of every marked pair with degree difference prime to $p$. This includes $B\equiv3\bmod4$ at coefficient two.
