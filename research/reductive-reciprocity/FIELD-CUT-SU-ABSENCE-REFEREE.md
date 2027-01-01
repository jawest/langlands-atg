# Absence in cyclic special-unitary packets

## Prime powers, a rank-eight formula and changes of local order

This report audits [Absence Rate](https://github.com/jawest/langlands-atg/blob/9a93a720c2e7530469b16a77557973ca03300e63/research/reductive-reciprocity/FIELD-CUT-SU-ABSENCE-RATE.md) and [One Parameter](https://github.com/jawest/langlands-atg/blob/9a93a720c2e7530469b16a77557973ca03300e63/research/reductive-reciprocity/FIELD-CUT-SU-ONE-PARAMETER.md).

**Verdict.** The fixed-order limit and exponential rate are correct for the stated uniform experiment. For prime powers one can determine the entire leading exponential term including its polynomial factor. For example, ranks eight and nine both have 40 local choices. For some $0<\eta<16$ the respective numbers of absent tensors are
$$
 Z_8(k)=\tfrac12(40^k+32^k+28^k)+O(k^2 26^k),\qquad
 Z_9(k)=24k16^{k-1}+O(\eta^k).
$$
The even-rank half limit depends on a common bipartition of the global lines. In the literal consecutive-power family this bipartition cannot change. Allowing separate finite twists of the lines over the same CM pair realizes independent local orders, retaining a single parameter for each experiment, trivial central action and the full spectral counting rule. Two incompatible bipartitions used increasingly often drive absence to **zero even in even rank**.

The finite theorems below are unconditional. Section 5 spells out the full-unitary inputs for their spectral meaning. Neither a general special-unitary classification nor an arithmetic reciprocity conjecture enters.

## 1. The experiment and the fixed-order proof

Number the lines from $0$ to $n-1$, $n\ge3$. Write $W$ for the even words in $\mathbf F_2^n$ and $T$ for cyclic shift. Each orbit $O$ supplies $n/|O|$ different local constituents, called colors. Put
$$
 D=\sum_O n/|O|,\qquad
 m(O_1,\ldots,O_k)=\#\{(x_i)\in\prod O_i:\ \sum x_i=0\}.
$$
Choose independently and uniformly among the $D$ colored letters. Then $Z_n(k)$ counts the strings with $m=0$ among $D^k$. In particular a color multiplies the number of strings, never the number of solutions for one string. Outside factors have target zero. Increasing $k$ changes the parameter. These are neither level dimensions nor a density among all global parameters.

Set $B=(T-1)W$. Each sumset lies in one $B$-coset. In odd rank $B=W$ by the absence of nonzero fixed vectors. In even rank $B$ is the kernel on $W$ of the sum $q$ of alternate coordinates. Indeed $q$ is invariant there and the fixed space is one-dimensional. Write $D_i$ for the letter counts at parity $i$. The forced absences number
$$
 P_k=\tfrac12(D^k-(D_0-D_1)^k)
$$
in even rank and zero otherwise. Both parity classes occur. Write $A_k=Z_n(k)-P_k$.

Here is a useful sharpened version of the stabilizer argument. For a maximal proper invariant $H<B$ put $V_H=(T-1)^{-1}H$ inside $W$ and let $R_H$ count its letters. If the final sumset has translation stabilizer $K$, then $K$ is invariant and contained in $B$. For an extra absence $K\ne B$. Choose $H\supset K$. All but at most $|B|-1$ letters lie in $V_H$. Indeed every step without growth consists of identical translates of the previous sumset, so all orbit differences stabilize it and every later sumset. Each strict growth costs at least one unit. This remains true in any ordering.

Moreover, except for $O(\eta_H^k)$ strings for some $\eta_H<R_H$, **the subword inside $V_H$ alone fills a whole coset of $H$** among strings with this bounded number of exceptions. To see this, fix $u\in O$ for each inside orbit. A sum of at least $\dim H$ copies of $O-u$ fills its span, by padding a basis expansion with zeros. The combined spans equal $H$ since $(T-1)V_H=H$. Failing the threshold on a particular orbit costs a polynomial times $(R_H-n/|O|)^k$, allowing also the bounded exceptional slots. A zero base here means eventual vanishing. This proves the assertion after slightly increasing the error base.

For comparison, the original root-rate lower bound also works in general. If $V_H$ surjects onto $W/B$, one outside slot and otherwise inside slots cannot sum to zero modulo $V_H$, and a positive limiting proportion have total parity zero. Otherwise $V_H=B$ by dimension and maximality. Indeed $(T-1)B+H=B$ would imply $W=B+V_H$, so $(T-1)B\subset H$ and $B\subset V_H$. Then $B/H$ has order two and the inside letters have both constant images modulo $H$. Asymptotically half miss. Together these prove $\lim A_k^{1/k}=\max R_H$.

The small checks survive. At four the parity-one orbit is an entire coset of $B$. Within $B$ eight singleton colors and two alternating colors give extra count $(10^k-6^k+8^k)/2$ for $k\ge1$. At five the three nonzero orbits have respectively $3,6,3,0$ missing ordered tuples at lengths 1 through 4, with every length-four sumset full. This gives the stated binomial formula. Section 4 supplies a second enumeration.

## 2. Odd prime powers

Let $n=p^a$ with $p$ odd. For $0\le b\le a$ put $F_b=2^{p^b-1}$, $F_{-1}=0$, and define the linear functional
$$
 \mathcal L(U)=\sum_{b=0}^a \frac{n}{p^{2b}}(U_b-U_{b-1}),\qquad U_{-1}=0.
$$
The number of words of period dividing $p^b$ is $F_b$, since the repeat count is odd. Exact period $l$ contributes weight $n/l^2$ per word after both orbit division and coloring. Thus $D=\mathcal L(F)$.

Put $d_j=\mathrm{ord}_{p^j}(2)$ for $1\le j\le a$ and
$$
 U^{(j)}_b=\begin{cases}F_b&b<j,\\2^{-d_j}F_b&b\ge j,\end{cases}
 \qquad R_j=\mathcal L(U^{(j)}).
$$
The shift is semisimple and $W$ has each nontrivial binary irreducible factor of $X^n-1$ once. Deleting one factor of root order $p^j$ gives a maximal $H$, here equal to $V_H$, with inside count $R_j$. Indeed the period-dividing space includes that factor precisely for $b\ge j$. The maximizing index set $J$ is computable with only $a$ comparisons. In fact take only the **last index of each plateau** of $d_j$, since all coefficients of $U_b$ in $\mathcal L$ are positive. For $d_{j+1}=p d_j$ the later index loses strictly. To see this write $D-R_j=(1-2^{-d_j})\sum_{b\ge j}c_bF_b$ with $c_b$ the positive coefficients. The dropped term relative to the next is at most $p^2 2^{-(p-1)p^j}$ (also at the final step). It is smaller than $2^{-d_j}$ since $d_j\le(p-1)p^{j-1}$ and $p^2<2^{(p-1)^2p^{j-1}}$. The relative gain in the prefactor is at least $2^{-d_j}$. More directly, to compare any later plateau with the first, for $j$ the last index of the first plateau the total dropped tail through $a-1$ relative to $c_aF_a$ is bounded by $u/(1-u)$ with $u=p^2 2^{-(p-1)p^j}$. Here $u/(1-u)<2^{-d_j}$ (at $p=3,j=1$ it is $9/55<1/4$, and the inequality strengthens with $p,j$). Thus the unique maximizer is the last index of the first plateau. Equivalently $j=\min(a,v_p(2^{d_1}-1))$, by reduction of orders and the binomial formula. Write $h=p^j$, $d=d_j$, $R=R_j$, $t=\varphi(h)/d$.

**Leading polynomial.** In the additive space $K=\mathbf F_{2^d}$ take the cosets of the multiplicative subgroup of order $h$ in $K^\times$. Let $b_s$ count ordered $s$-tuples of these cosets whose Minkowski sum misses zero. Put $c=(2^d-1)/h$ and $w=(D-R)/c$. Then for some $\eta<R$,
$$
 Z_n(k)=t\sum_{s=1}^{2^d-2}\binom{k}{s}b_s w^s R^{k-s}+O(\eta^k). \tag{3}
$$
In fact the upper summation limit can be reduced whenever all shorter products already fill $K$.

To prove this, reduce modulo any maximizing $H$. Outside letters project onto exactly the indicated multiplicative cosets, with equal weight by the automorphisms scaling this simple factor alone. Every nonzero orbit has differences spanning $K$ by irreducibility and nontrivial action. Each addition strictly increases any proper nonempty sumset, so $2^d-1$ additions suffice for fullness. The count for failure in this quotient is therefore the sum displayed without $t$. Simultaneous failure for two distinct maximizing quotients forces bounded exceptions outside their intersection, of strictly smaller letter count. All smaller $R_j$ contribute exponentially less by §1. If a maximizing $H$ contains the final stabilizer and its inside subword fills $H$, failure is exactly failure modulo $H$. The error estimate of §1 proves (3). This proof also works by retaining all maximizers from the finite comparison in case one wishes to bypass the plateau simplification.

For $n=3^a$, $h=3,d=2,t=c=1$ and only $b_1=1$ survives. At nine the period counts are $1,4,256$, and the maximizing inside counts $1,1,64$ give $R=16$ versus 12 on deleting the order-nine factor. For $n=5^a$, $h=5,d=4,t=1,c=3$ and the same three orbit computation as rank five gives $b_1,b_2,b_3=3,6,3$. At 25 this gives $D=25+15+ (2^{24}-16)/25$ and $R=25+(2^{20}-1)/25$. 

## 3. Powers of two

Let $n=2^a\ge4$, $y=T-1$. The regular module is $\mathbf F_2[y]/y^n$ and $W=(y), B=(y^2)$ with unique maximal invariant $H=(y^3)$ inside $B$. Thus $V_H=B$. Use the period formula $\mathcal L$ with $p=2$, now with $F_b=2^{2^b}$ for $b<a$ and $F_a=2^{n-1}$. All shorter periods lie in $B$ by even repetition of a block of even length, or directly for constant words. Therefore
$$
 D=\mathcal L(F),\quad D_1=2^{n-2}/n,\quad R=D_0=D-D_1.
$$
For some $\eta<R$,
$$
 Z_n(k)=\tfrac12\{D^k-(D-2D_1)^k+R^k\}+O(\eta^k). \tag{4}
$$
Indeed for an extra absence at most boundedly many parity-one letters occur. Except for the smaller error of §1 the remaining letters fill a coset of $H$. A parity-one orbit already covers both elements of its parity class modulo $H$, since $yx$ generates $B/H$ for $x\in W\setminus B$. Hence if any occurs and total parity cancels there is no failure. With none present the inside letters have constant images modulo $H$, both values occur, and exactly half miss up to exponentially smaller error by binary character orthogonality. This proves (4). In particular the half limit is approached from above eventually in **every** such rank.

## 4. An exact law at eight

For $k\ge1$ the exact number $Z_8(k)$ is
$$
 \sum_b\frac{b^k}{d_b}\sum_{i=0}^{e_b-1}c_{bi}\binom{k+i}{i}.
$$
The denominator and coefficient list of length $e_b$ are given in the executable table below. This is a finite proof for all $k$. The exact-state recursion starts at the singleton zero sumset and adds each letter with its color weight. The reachable sets increase as a collection since the zero letter gives a loop at every state. They stabilize at 98 states, checked by the code. Consequently the count satisfies a linear recurrence of order at most 98 by Cayley–Hamilton. The proposed formula has order at most $\sum e_b=20$ by finite differences. The difference therefore satisfies a monic recurrence of order at most 118, so checking 120 consecutive positive indices suffices. The small-rank assertions and rank-nine controls are included.

~~~python
from collections import Counter
def table(n,steps):
    left={i for i in range(1<<n) if i.bit_count()%2==0}
    O=[]
    while left:
        a=min(left)
        o=set()
        for _ in range(n):
            o.add(a)
            a=(a<<1)% (1<<n) | (a>>(n-1))
        O.append(o)
        left-=o
    d=sum(n//len(o) for o in O)
    state={frozenset([0]):1}
    out=[]; cache={}
    for k in range(1,steps+1):
        nxt=Counter()
        for S,c in state.items():
            if S not in cache: cache[S]=[(frozenset(a^b for a in S for b in o),n//len(o)) for o in O]
            for t,b in cache[S]: nxt[t]+=c*b
        state=nxt
        assert sum(state.values())==d**k
        out.append(sum(c for s,c in state.items() if 0 not in s))
    if n==8 and steps==120: assert len(cache)==len(state)==98
    return [0]+out,len(state),d

from math import comb
from fractions import Fraction as F
data={
40:(2,[1]),32:(2,[1]),28:(2,[1]),26:(338,[185,-32,16]),
24:(2,[-3]),22:(242,[125,-8,4]),20:(1000,[533,-54,9,12]),
18:(1,[-1]),16:(256,[127,23,-43,21]),12:(2,[-1])}
def exact(k):
    return sum(F(b**k,d)*sum(t*comb(k+i,i) for i,t in enumerate(c))
               for b,(d,c) in data.items())
A,N,D=table(8,120)
assert (N,D)==(98,40)
assert all(A[k]==exact(k) for k in range(1,121))
print(A[:7])
print(table(9,3))

for n in (4,5):
    A,_,D=table(n,6)
    for k in range(1,7):
        if n==4:
            assert 2*A[k]==11**k-9**k+10**k-6**k+8**k
        else:
            assert A[k]==sum(comb(k,s)*b*5**(k-s)
                              for s,b in [(1,3),(2,6),(3,3)] if s<=k)
~~~

The positive-index outputs at eight begin $32,1430,57584,2213120,83245792,3108397952$. At nine they begin $31,1482,55413$. A longer independent direct iteration gives $Z_9(8)=248583217728$, compared with $24\cdot8\cdot16^7=51539607552$. The leading term is an asymptotic and is still a poor approximation at eight slots.

## 5. Spectral audit and actual changes of order

Fix a CM quadratic $E/F$ with $F$ totally real, $V$ definite at infinity, $G=U(V)$ and $H=SU(V)$. Use the regular, unitary, distinct character lines of the pinned construction with common restriction $\omega_{E/F}^{n-1}$ to base idèles, product one and consecutive infinity weights. Take one coherent Whittaker datum. At each selected inert place the standard lines form a torsor for a group of $n$ ramified-ratio characters cyclically generated on residue units. Elsewhere retain the auxiliary sign correction, distinct lines with trivial translations at all negative places, and the fixed outside choices of [the odd construction](https://github.com/jawest/langlands-atg/blob/9a93a720c2e7530469b16a77557973ca03300e63/research/reductive-reciprocity/FIELD-CUT-SU-FIELDS-REFEREE.md) and [the even construction](https://github.com/jawest/langlands-atg/blob/9a93a720c2e7530469b16a77557973ca03300e63/research/reductive-reciprocity/FIELD-CUT-EVEN-CM-REFEREE.md). The split data are unramified away from protected choices.

**Which orders are possible?** Changing the generator of a cyclic group of order $n$ multiplies the indices by a unit modulo $n$. A change of origin translates them. Both leave the rotation subgroup and its orbits unchanged. Thus taking a new character of the prescribed order in the literal consecutive-power prescription cannot destroy the half limit.

There is, however, a small arithmetic enlargement. Write $Q(z)=z/z^c$ and $\mathcal T=U(1)$. Take the initial unselected lines $L_j^0$ with scalar lists at the new primes. In the odd construction each new increment is a character $\xi_v$ of $\mathcal T$ of order $n$ with exponents $a_j=(n-1)/2-j$. In even dimension use order $2n$ and $a_j=n-1-2j$. For **independent permutations** $s_v$ of the indices take
$$
             L_j=L_j^0\prod_{v\in S}(\xi_v\circ Q)^{a_{s_v(j)}}. \tag{5}
$$
All products here are global. The old labels are indexed by the real lines, and the new local cyclic group is generated on them by $s_v^{-1}Ts_v$. The determinant product stays one since $\sum a_j=0$. The local list as an unordered multiset is unchanged at every selected place. In particular at even rank the necessary factor of two was retained. Requiring only $n\mid q_v+1$ can fail the central test, for example at $n=4,q_v=3$ the product of a full four-cycle has quadratic contribution nontrivial on the order-four norm-one group.

For clarity, take $U_B$ with full local groups at infinity and nonsplit places, full split groups at a finite set $B$ containing the protected split places and split valuation generators, and split units elsewhere. The valuation quotient is finite by the ideal class group, since a principal oriented divisor is realized by $Q$ of its generator. Hence $\mathcal T(\mathbb A_F)=\mathcal T(F)U_B$, and $\mathcal T(F)\cap U_B$ is finitely generated by valuations and the finite unit kernel. Adjoin the relevant $n$th or $2n$th roots of generators and roots of unity to $E$. This is Galois over $F$ since conjugation inverts norm-one elements. At Frobenius complex conjugation, outside the bad primes, the chosen roots reduce to norm-one elements, since their complex absolute values are one. The residue group order is divisible by the requested order, and each generator is a power of that order in that group. The local character extended trivially over the other factors of $U_B$ kills the intersection, hence extends globally with unchanged order. Chebotarev supplies positive density. This proves the independence in (5) including protected split uniformizers. Other split uniformizer values may change. This variant does change the global parameter in general. It never permutes signs artificially within a fixed parameter.

**Local and global counting.** The spectral inputs are [Chen–Zou, JEMS, Theorems 2.1 and 2.6, pp. 4777–80](https://ems.press/content/serial-article-files/51452?nt=1#page=9), with their quasi-split dependencies on pp. 4771–72, [local Theorem 2.5.1(5),(9), Theorem 2.5.5](https://arxiv.org/pdf/2008.01771#page=6) and [Proposition 7.2.3](https://arxiv.org/pdf/2008.01771#page=30), [Ichino §5.3.1](https://arxiv.org/pdf/2002.09148#page=13) at infinity, and ordinary split GL theory. We take the generic elliptic formula and the decomposition by weak standard support as stated. Generic refers to Arthur lengths one.

Each selected positive pure space admits exactly the even marks by evaluation at the scalar. Each global generator localizes at its own line and determinant twists transport bits unchanged. The signed determinant product formula makes the remaining target relevant at the auxiliary distinct-line place, so one can fix its mark to cancel every outside sign. At unselected scalar places only the chosen upstairs mark overlaps its own restriction, since a translation preserving a scalar list is trivial. A negative even space cannot be assigned a scalar list in this argument.

The local $H$-commutant decomposes under $G/ZH=\mathcal T_v/\mathcal T_v^n$ into one-dimensional intertwiner lines by Schur. The quotient is finite by local unit theory. A cyclic stabilizer gives a commutative algebra by powers of a single intertwiner, hence $n/|O|$ distinct constituents each once. Overlap between two restrictions forces a twist. Align central characters by extending the ratio through the $n$th-power map (it kills $\mathcal T_v[n]$), then take a finite-quotient eigenvector in the intertwiner space. Split lists modified by (5) need no longer be intervals, but preserving translations at unramified places are unramified and of finite order, hence cyclic. The unique spherical restricted line follows by decomposing the $SL_n(\mathcal O)$-fixed space under determinant units. A nontrivial type would give a ramified spherical twist, impossible by inertia. The same test at selected places excludes spherical restriction because inertia ratios differ. At real places restriction from the compact group is irreducible. Trivial central action follows on admitted words from the product at good places and Hecke uniqueness after pullback by $Q$. For any missing local mark add one fresh selected place with compensating even mark, retaining the original nonsplit components. Split central action follows directly from the product.

The generic formula admits each zero-sum upstairs word once. To see that all these copies survive restriction, integrate the product of two vectors over the derived quotient at fixed determinant. Its Fourier coefficients on the compact determinant quotient are upstairs inner products against automorphic determinant twists. The determinant has a rational section in a diagonal basis. At finite level and finite real type the Fourier expansion is finite. A twist between counted copies would preserve the global list by good standard data and Hecke uniqueness. It would be finite order by permutation, impossible for a nonidentity ratio by infinity weights. Evaluation at determinant one therefore gives isometry and mutual orthogonality. Within a word each specified restricted tensor occurs once by local multiplicity one and the spherical tail, taking intersections of local isotypic projections.

Conversely restrictions are dense by continuous extension from the closed identity fibre of the compact quotient, followed by finite-level and compact-type approximation. Restriction on each individual upstairs copy is bounded by the same Fourier computation and [Labesse–Schwermer, Lemma 5.1.1](https://arxiv.org/pdf/1812.03033v2#page=10). A missed copy would thus have local overlaps everywhere with some competing upstairs tensor by projection and slicing. This step requires all upstairs central characters.

**Repair of exhaustion for (5).** The consecutive ratio argument in One Parameter is valid for its own family but no longer available verbatim. Good standard lists over $E$ agree up to scalar by local overlap. A longer Arthur string is impossible by unequal absolute values at a good split place. Write the remaining distinct unitary cuspidal blocks as $\Pi_i$. Compare incomplete Rankin products at **zero shift**:
$$
 \prod_{i,j}L^S(s,\Pi_i\times\Pi_j^\vee)
             =\prod_{i,j} L^S(s,L_i/L_j).
$$
The right pole order at one is $n$ by distinctness and Hecke nonvanishing. The left pole order is at most the number of blocks by [Cogdell, Lecture 4, Theorem 4.2, p. 44](https://people.math.osu.edu/cogdell.1/pcmi-www.pdf#page=48). Thus all blocks are lines $M_i$. Comparing the same products twisted by inverses of each ratio now gives equality of the global ratio multisets, including repetitions, by the Hecke pole test.

This alone need not reconstruct a configuration. Here all model ratios are powers of one infinite character $\lambda$ times finite characters by (5), where $L_j^0/L_0^0=\lambda^j$. Relative to $M_0$ the competitor exponents are distinct integers with diameter at most $n-1$, because no nonidentity model ratio is torsion. They are consecutive. Reorder and translate to exponents $0,\ldots,n-1$. At good split Frobenii where $\lambda$ has nontorsion value, the cyclic group generated by that value modulo torsion orders the list by these integer exponents up to translation. Projective equality forces identical matching since a finite interval has no translation symmetry. The finite character discrepancies of corresponding ratios therefore vanish there.

For precision such primes detect every finite discrepancy. Take simultaneous class field avatars of $\lambda$ and all finite characters at one coefficient prime. The image of $\lambda$ lies in a finite extension, has finite torsion subgroup and is infinite by nonzero infinity weight. In any open coset of a finite quotient one can therefore find an open subset with nontorsion value, using that the inverse image of torsion has infinite index. Chebotarev over $E$ gives good primes there, and primes over inert places of $F$ have density zero. Algebraic values at primes away from the coefficient prime preserve torsion under the chosen embedding. Thus the global ratios agree termwise. The common line twist is base-trivial by the required parity of every block, hence descends along $Q$ by Hilbert 90. Untwisting changes no restriction. This proves the full count also for (5).

**Projective meaning.** For each coefficient prime the ratios are algebraic anticyclotomic even when the individual weights are half-integral. Their diagonal projective section extends using inverse transpose at complex conjugation. Here is a check of the dense test of [Opposite Flags §§1–3](https://github.com/jawest/langlands-atg/blob/9a93a720c2e7530469b16a77557973ca03300e63/research/reductive-reciprocity/FIELD-CUT-OPPOSITE-FLAGS.md) in this family. Assume a continuous competing section over finite coefficients with cofinite split projective Frobenius agreement. Chebotarev and Brauer–Nesbitt make every adjoint composition factor a character, so the derived subgroup is simultaneously unitriangular in the adjoint action. Its closure is unipotent and has a unique unipotent lift through $SL_n\to PGL_n$. Take successive fixed spaces on quotients. The graded lifts commute projectively. An element with nontorsion $\lambda$ value has distinct eigenvalues without scalar permutation symmetry, so all graded lifts are diagonal in its eigenbasis. Refine to an invariant flag. Graded ratios are model ratios by adjoint comparison, and the preceding interval matching on the dense tests identifies them in one global order.

Normalize triangular lifts by their first diagonal entry, giving a genuine representation with diagonal characters $d_i$. The section relation identifies its conjugate by field involution with its inverse transpose up to a scalar character. Both have diagonal lists $d_i^{-1}$ before this scalar, so it is trivial by absence of translating symmetry. The two resulting flags have constituents in reverse order. The prefix through $i-1$ and transported suffix starting at $i$ have disjoint constituents, hence are complementary. Intersect the prefix through $i$ with that suffix to split off each stable line. The remaining matrix of complex conjugation centralizes the projective diagonal image and is diagonal, removable by taking diagonal square roots. This proves uniqueness up to conjugacy for the stated section test. It attaches no automorphic copy to an absent tensor.

## 6. How changing the order changes the limit

The following statement allows a different prescribed order at every slot. Still sample uniformly and independently among the colored letters for that order. In odd rank the absence probability is exponentially small uniformly in the schedule. In even rank choose a most frequent cyclic subgroup $C$, occurring $m$ times, and let $q$ denote the parity functional of its bipartition. For slot $i$ let $u_i^+,u_i^-$ be the fractions of letters whose orbit has constant $q$ equal to zero or one respectively. Then
$$
 \frac{Z(k)}{D^k}
 =\frac12\left(\prod_i(u_i^++u_i^-)-\prod_i(u_i^+-u_i^-)\right)
       +O_n(e^{-c_n k}),\qquad c_n>0. \tag{6}
$$
In fact the displayed main term is always a lower bound.

To prove this, there are finitely many orders at fixed $n$, so $m\gg_n k$. Except with exponentially small probability the $C$ slots alone fill one coset of $(T_C-1)W$, by the padding proof in §1 with all letters available. This proves the odd claim. In even rank either some other orbit permits both parities, or the parity is fixed and its sum decides failure. Independence gives (6). A second cyclic subgroup has all orbits constant for $q$ exactly if $q$ is invariant under it. Its invariant dual on $W$ has dimension one, so this says its alternate-position partition coincides with the first up to swapping halves. Every incompatible order has $u_i^++u_i^-<1$ and every compatible order has both parities.

Consequently the half limit persists with a common bipartition even for different cyclic subgroups. With a fixed finite set of exceptional slots it becomes one half times the product of their constant-orbit fractions. If the number of slots outside the largest bipartition class tends to infinity the limit is zero. Alternating two incompatible orders gives exponential decay. Arbitrarily varying schedules need not have a limit.

For example in rank four take cycles $(0123)$ and $(0213)$, realizable by (5) with a single transposition. Relative to the first parity, the second cycle's zero and constant words give eight constant-zero colors, its opposite pairs two constant-one colors and its edge orbit one variable color. Hence for $m$ first and $s$ second slots with $m\ge s$ the main term in (6) is
$$
 \tfrac12\big((10/11)^s-(9/11)^m(6/11)^s\big).
$$
With one exceptional slot the limit is $5/11$. A generator change within the original family gives $1/2$. These are different arithmetic experiments even though all the selected unordered local lists coincide. The common cyclic symmetry also underlies the original divisibility argument for multiplicity one. That argument should not be carried over automatically to independent orders.
