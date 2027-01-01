# Whole-tuple fibres for split $E_8$ with abelian Weyl image

## Result

**Pinned multiplicity need not be one.** Over $\mathbf Q$ there is an infinite family of bounded ordinary elliptic Weil positions with connected image component a regular three-dimensional torus and Weyl image a Klein four group. For each position precisely two strict global classes have the same whole local tuple. Both have symmetry group $C_4\times C_2^4$. Every insertion has weight one. Thus the normalized primitive mass is $1/32$ and the pinned discrete multiplicity is **two**.

The construction uses $\mathbf Q(\sqrt{17},\sqrt{89})$. No nonidentity Weyl element is elliptic on the Cartan, although the joint action is. The two classes stay distinct with the same whole tuple over **every** finite extension disjoint from this biquadratic field. Over every other finite extension they become nonelliptic. A second construction with $\mathbf Q(\sqrt{17},\sqrt{41})$ has the same Weyl action and two exterior classes but only **one** class in the specified whole-tuple fibre.

The global multiplicity and exterior-recovery statements are conditional on the cited XXII manuscript (X). The lattice calculation, Weil constructions and local conjugacies are given below. The starting weight argument is [Cyclotomic symmetries, §4](https://github.com/jawest/langlands-atg/blob/de208b91724f7bd3280e8d659f826e62970da7a0/research/reductive-reciprocity/E8-CYCLOTOMIC-SYMMETRIES.md#L113-L127). All counts here concern entire maps up to inner conjugacy, with one conjugator per place for the local condition.

## 1. The exact fibre and its local tests

Write $D=E_8(\mathbf C)$, $U$ its compact form and $T$ a compact maximal torus, with complexification $T_{\mathbf C}$. Use the marked tower [X 528–606](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L528-L606). Let $q$ be the compact group coordinate of a bounded ordinary position over $F$, $H$ its compact closure, $S=H^\circ$ a torus with $Z_D(S)=T_{\mathbf C}$. Hence $H$ normalizes $T$. Let $\gamma:Z_F\to\Gamma\subset W$ be its Weyl action and $V=\mathrm{Lie}(T)$ in real lattice coordinates. Assume $\Gamma$ abelian and $V^\Gamma=0$. The full centralizer is $T^\Gamma$, finite (the complex fixed group has the same points). Indeed any centralizer lies in $T_{\mathbf C}$, and the positive real part has zero fixed Lie algebra. The kernel of the Weil projection is connected by [X 559–566](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L559-L566), so $\gamma$ factors through Weil and gives a finite Galois quotient.

For a cocycle $z:\Gamma\to T$ put $q^z(x)=z(\gamma x)q(x)$, in multiplicative notation. This definition uses the actual $q$, and works whether or not the normalizer extension splits. Put $\Gamma_v=\gamma(\iota_v W'_v)$, with $\iota_v$ the marked localization. Define
$$
 \mathcal L_v=\ker\left[H^1(\Gamma_v,T)\longrightarrow
 H^1(W'_v,U_{\mathrm{Ad}q_v})\right],
 \qquad
 \mathcal F(q)=\bigcap_v\mathrm{res}_{\Gamma_v}^{-1}(\mathcal L_v)
       \ \subseteq H^1(\Gamma,T).
 \tag{1}
$$
Here the arrow inflates and includes. The kernel means inverse image of the distinguished point. This is a pointed-set condition and need not be replaced by the kernel of a homomorphism of abelian groups. Both maps being compact, complex conjugacy and compact conjugacy agree by polar decomposition.

**Fibre theorem.** The strict classes giving the whole tuple of $q$ are in bijection with $\mathcal F(q)$. Consequently under the cited weight results
$$
 n(y)=|\mathcal F(q)|,\qquad B_D(y)=|\mathcal F(q)|/|T^\Gamma| .
 \tag{2}
$$

*Alignment proof.* Every competitor with the tuple has the same exterior. The bounded Arthur comparison [X 707–740](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L707-L740) excludes a nontrivial Arthur variable and gives elementwise conjugacy. Pass to the joint compact closure. Conjugacy is closed there, and both projections are injective since the only conjugate of one is one. The graph therefore gives an isomorphism of compact images. Align on $S$ by conjugating a dense cyclic generator. For each $h\in H$ its mate acts identically on $S$ by conjugation, so differs from $h$ by an element of $T$.

In fact the comparison is identical on **all** of $H\cap T$. For any such pair $t,t'$ compare $tu,t'u$ for every $u\in S$. The finitely many possible Weyl conjugators give a cover by closed cosets. One coset has interior and hence is all of the connected torus. That Weyl element fixes $S$ pointwise, thus is trivial by regularity of $S$. The difference therefore factors through $\Gamma$ and is a cocycle. Conversely every cocycle gives a bounded ordinary position, since the correction factors through a finite field extension. Conjugation between two aligned maps centralizes $S$ pointwise, so is by $T$ in the compact form. This gives exactly coboundaries. There is **no further quotient by the normalizer**, including by elements permuting the characters of $\Gamma$. The input group and markings are fixed. Finally the local equation is precisely (1). This proves the bijection.

For a direct test of $\mathcal L_v$, set $C_v=Z_U(q_v(\ker\gamma_v))$. A correction is locally invisible exactly when one $g\in C_v$ satisfies
$$
 z(\sigma)=gq_v(x_\sigma)g^{-1}q_v(x_\sigma)^{-1}
 \quad(\sigma\in\Gamma_v)
$$
for any chosen lifts $x_\sigma$. The kernel condition makes this independent of the lifts. In particular torus coboundaries always suffice. They are necessary when the local kernel contains a regular torus element, since then $C_v=T$. A different conjugator for each local element would not prove the equation.

### A finite reduction for the exterior

Write
$$
 H^1_{\rm cyc}(\Gamma,T)=\ker\left[H^1(\Gamma,T)\to
                       \prod_{\sigma\in\Gamma}H^1(\langle\sigma\rangle,T)\right].
$$
This group always gives elementwise conjugacies and hence equal exteriors. There is a useful sufficient condition for the converse. Put $S_\sigma=(S^\sigma)^\circ$ and $T_\sigma=(T^\sigma)^\circ$. Require
$$
 Z_U(S_\sigma)=Z_U(T_\sigma)\qquad(\sigma\in\Gamma).
 \tag{3}
$$
Equivalently the two subtori have the same vanishing roots. This is automatic if $S=T$, but we verify it below with $\dim S=3$.

Let $r$ be the order of $\sigma$ and take $h\in H$ above it. A power $(hu)^r=h^r u^r$, $u\in S_\sigma$, can be chosen with cyclic closure containing $S_\sigma$. Indeed avoid the countably many equations $\chi(h^r u^r)=1$ for characters of $T$ nontrivial on $S_\sigma$. Each is nowhere dense, and characters separate a closed subgroup of a torus from outside points. The two aligned images of $hu$ have identical $r$-th power, since it lies in the torus kernel. A conjugator must therefore centralize $S_\sigma$. By (3) it lies in $P=Z_U(T_\sigma)$, which also contains $hu$. Hence $z(\sigma)$ belongs to $T\cap[P,P]$. This last torus is generated by coroots vanishing on $T_\sigma$ in the sense that their corresponding roots vanish there. Its Lie algebra is contained in the orthogonal complement of $V^\sigma$ for a Weyl-invariant metric. Equivalently, using the maximal torus of the connected derived group of $P$,
$$
 T\cap[P,P]\subseteq (1-\sigma)T .
$$
Thus the correction is a cyclic coboundary. This argument needs equality of the two centralizers in (3), not regularity of $S$ alone.

Under (3) the exterior fibre is exactly $H^1_{\rm cyc}$. For the whole tuple start with that group and retain (1) only at places with **noncyclic** decomposition image. There are finitely many such places. In particular if every decomposition image is cyclic there is equality with $H^1_{\rm cyc}$. The cohomology computation is finite since $H^1(\Gamma,T)\simeq H^2(\Gamma,\Lambda)$ for $\Lambda=\ker(V\to T)$ by averaging on $V$.

### Why the class count is the pinned count

For clarity, the weight argument does not assume the result on fibres. The universal ratio and product conventions are [X 118882–118974](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L118882-L118974). For an elliptic simple action whose connected image is a regular torus with abelian Cartan action, use induction on rank. The classical and $G_2$ cases are [X 122603–122614](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L122603-L122614). On one exceptional diagram take a nontrivial character occurring in the Cartan. One exists by ellipticity and abelianness. It factors through Weil. The stable character comparison [X 147669–147691](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L147669-L147691) and arithmetic count [X 119294–119428](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L119294-L119428) compute the mass on a universal lift as the sum, over **all** strict realizations of its tuple, of the weights on the centralizers of the respective full character spaces divided by the original divisors. This uses the general comparison [X 145445–145457](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L145445-L145457), [X 147076–147138](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L147076-L147138), including quadratic characters in types $E_7,E_8$. The shorter corollary [X 147718–147732](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L147718-L147732) does not give this quadratic conclusion on its own.

Every competitor projects to an elementwise conjugate action with the same diagram projection. Align on the regular connected torus as above. Differences are inner torus elements, hence the Cartan actions agree. The full character space lies in the Cartan by invariance under the connected torus. It is nonzero, so its centralizer is a proper Levi. Its simple ideals inherit regularity and abelian Cartan action over their stabilizer fields. Finite restriction preserves the connected component, and an invariant on a factor would sum over its orbit to an ambient invariant. Induction makes every lower weight one. Thus the **sum** is the reciprocal-divisor sum and the universal ratio is one. This does not equate two summands of distinct stable formulas individually.

For the ambient $E_8$ action every symmetry lies in $T^\Gamma$. Its connected centralizer contains $T$ and each simple ideal inherits the same hypotheses. The insertion formula [X 120573–120604](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L120573-L120604) gives weight one for every symmetry of every competitor. The global group is the actual $T^\Gamma$ since $E_8$ is simply connected and centerless. Now [X 121748–121808](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L121748-L121808) gives one pinned copy **per strict class** after averaging. Strict primitive mass [X 118966–118978](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L118966-L118978) gives the second equality in (2). These statements concern multiplicities. They do not canonically label individual automorphic copies by arithmetic maps.

## 2. The Klein four calculation

Write $\Gamma=\{1,a,b,c=ab\}$. Use additive torus coordinates. With no common fixed direction the rational eigenspaces can be arranged as follows.

| Block | $a$ | $b$ | $c$ |
|---|---:|---:|---:|
| $A$ | $-$ | $-$ | $+$ |
| $B$ | $-$ | $+$ | $-$ |
| $C$ | $+$ | $-$ | $-$ |

For instance $\Lambda_{AB}=\Lambda\cap(A\oplus B)$. Then
$$
 H^1_{\rm cyc}(\Gamma,T)
 \simeq \Lambda/(\Lambda_{AB}+\Lambda_{AC}+\Lambda_{BC}).
 \tag{4}
$$

*Proof.* Kill the value on $a$ by a coboundary. The value $x$ on $b$ is fixed by $a$ and equals the value on $c$. Cyclic triviality on $b,c$ says $x\in T_{AC}\cap T_{BC}$, where $T_{IJ}$ here denotes the image of a block sum. Conversely every such point works. Indeed it can be written $x=[\lambda_A+u_C]$ with $\lambda\in\Lambda$, by subtracting its two representatives. Then $2\lambda_A=(1+c)\lambda\in\Lambda$, so $a$ fixes $x$, and $b$ inverts it. These are exactly the remaining cocycle relations.

The residual coboundaries are $(1-b)T^a$, containing the image of $C$ by doubling. Modulo that image the map $\lambda\mapsto[\lambda_A]$ is onto the intersection quotient, with kernel $\Lambda_{AC}+\Lambda_{BC}$ by subtracting representatives. For $t=[v]\in T^a$, $2(v_A+v_B)\in\Lambda_{AB}$ and $(1-b)t=[2v_A+2v_C]$. Conversely every element of $\Lambda_{AB}$ occurs this way by halving. This proves (4), including the possibly disconnected fixed torus. If any block is absent the quotient is zero. Thus under (3) the Klein four action containing inversion gives uniqueness. The example below uses all three blocks.

### The $E_8$ lattice

Use the even unimodular model
$$
 \Lambda=D_8\ \cup\ (\tfrac12\mathbf1+D_8),\qquad
 D_8=\{v\in\mathbf Z^8:\textstyle\sum v_i\equiv0\bmod 2\}.
$$
Take blocks of lengths $2,2,4$ in order. The three sign changes flip $4,6,6$ coordinates, so belong to $W(D_8)\subset W(E_8)$. No single element is elliptic. Each pair-supported lattice is integral and the three together contain every $\pm e_i\pm e_j$, hence generate $D_8$. Formula (4) gives $C_2$. A representative of its nonzero class is
$$
 z(a)=0,\qquad z(b)=z(c)=[(1/2,1/2,0,0,0,0,0,0)] .
 \tag{5}
$$
For $b$ the displayed vector is supported on the flipped set. For $c$ subtract $\mathbf1/2$ to obtain that property. Halving the respective representatives supplies explicit cyclic conjugators. A simultaneous conjugator in $T$ fixing the $a$ lift would require $2(v_A+v_B)\in\Lambda_{AB}$ and hence integral $2v_A$. This cannot produce (5) even after adding $C$ and the lattice, since the $B$ coordinates preclude a half-integral lattice shift. The nonsplit gluing of the two lattice cosets is essential.

For the symmetry count, a lift $v$ of a fixed point satisfies $2(v_A+v_B)\in\Lambda_{AB}$ and $2(v_A+v_C)\in\Lambda_{AC}$. Thus $2v$ is integral and its three block sums have equal parity. These are two independent conditions on $(\frac12\mathbf Z)^8/\Lambda$ of size 256. The fixed group has order 64. Its 32 elements of order dividing two have all block sums even. All elements have order dividing four, so the group is $C_4\times C_2^4$.

## 3. Arithmetic realization over $\mathbf Q$

### A simultaneous normalizer lift

In the compact $\mathrm{Spin}(16)$ model of the $D_8$ subsystem, number the orthogonal vector basis from 0 to 15, with plane $i$ spanned by $2i,2i+1$ for $0\le i<8$. Use the Clifford products over
$$
 P=\{0,2,4,6\},\qquad Q=\{1,2,4,5,8,10,12,14\}.
$$
An even product negates the indicated vector coordinates. Its Weyl action flips precisely the planes having odd incidence. These give $a$ and $b$ respectively. Both products square to one since their lengths are multiples of four, and commute since the intersection has size two. Their images under the compact group map into $E_8$ still project to the two independent Weyl elements. The map exists by integrating the $D_8$ root subalgebra from its simply connected group. This constructs a section $\sigma:\Gamma\to N_U(T)$ for this particular subgroup. Merely taking one vector from each of six planes would have produced square $-1$ in the spin group.

### Producing the regular connected torus

Take $M=\mathbf Q(\sqrt{17},\sqrt{89})$, and identify the sign changes of the two radicals with $a,b$ respectively. Write $\chi_J$ for the three sign characters in the block table and $M_J$ for the real quadratic field cut out by $\chi_J$. In the corresponding blocks take the integral cocharacters
$$
 u_A=(2,4),\qquad u_B=(2,4),\qquad u_C=(2,4,8,16),
$$
extended by zero. Their sums are even. On each real quadratic field $R=M_J$ choose a fundamental unit $\epsilon_R$ with first absolute value greater than one. For an integer $n\ge1$ use the unitary archimedean character
$$
 (x_1,x_2)\longmapsto
 \exp\!\left(2\pi i n\,
 \frac{\log|x_1|-\log|x_2|}{2\log|\epsilon_R|}\right).
$$
It kills units. Define the inverse character on principal fractional ideals and extend to all fractional ideals by divisibility of the circle. This gives a Hecke character $\psi_{J,n}$ unramified at finite places. Via Weil reciprocity corestrict $u_J\circ\psi_{J,n}$ from $W_R$ to $W_{\mathbf Q}$ with the indicated $\Gamma$ action on $T$. The subgroup $W_R$ fixes the cocharacter, so this really is a cocycle on the subgroup.

For explicitness, if $s_i$ lift the two cosets and $w s_i=s_{wi}h_i$, take the sum of the two terms $s_{wi}\cdot u_J(\psi_{J,n}(h_i))$ in additive coordinates. Substitution proves the cocycle law. On $W_R$ this is the cocharacter applied to the quotient of the character and its conjugate. In particular at a real place the conjugate logarithmic slope and the action on $u_J$ both reverse sign, so the slope doubles. Only the cocharacter line is involved. Add the three cocycles to get $f_n$ and put
$$
 q_n(w)=f_n(w)\,\sigma(\gamma w)
$$
in multiplicative notation. Pull back by the Weil projection. This is bounded ordinary, unramified outside a finite set and has trivial Deligne action. The three cocharacters and the finite section are compatible with exactly the same fixed Weyl action.

All connected values lie in the product of the three indicated circles. At infinity the derivative on positive real numbers is a vector with nonzero component on every line. The Lie algebra of the connected closure is $\Gamma$-stable, so the three character projections put all three lines in it. Thus $S$ is exactly this three-torus. No rational independence of logarithms is required. The norm of the archimedean derivative grows linearly with $n$, distinguishing the family even up to Weyl conjugation.

The roots are $\pm e_i\pm e_j$ and the half-vectors with even minus parity. On each block a root pairs trivially with $u_J$ precisely when its restriction to the block is zero. For the half-roots the largest coordinate strictly dominates the sum of the smaller ones. For integral roots use distinct positive coordinates within a block. Hence $S$ is regular. For each involution its fixed subspace is a single block, and the corresponding fixed connected subtorus of $S$ is the line of that block. The same calculation proves (3). In particular there are exactly two exterior classes by §§1–2.

### All local conditions

The quadratic discriminants are $17,89,1513$. Away from 17 and 89 the extension is unramified, including at 2, so decomposition groups are cyclic. At 17 the other radical is already local since $89\equiv4\bmod17$. At 89 the other radical is local by quadratic reciprocity. At infinity the extension splits completely. Thus every local image is cyclic. For (5) the cyclic conjugator works on the **entire** local Weil map, regardless of the torus part of the character or local ramification. The Deligne maps on both sides are trivial. There is no compatibility requirement on conjugators at different places.

This gives the explicit pair $q_n,q_n^z$. They cannot be globally conjugate since a conjugator must fix the common torus kernel pointwise, hence belongs to $T$, contradicting (5). Their whole-tuple fibre has size two, not merely at least two. The count is
$$
 B_D(y)=2/64=1/32,\qquad
 n(y)=\frac{2(1+63)}{64}=2 .
$$
The 63 nonidentity symmetries in each class account together for $63/32$. For an arbitrary packet member the individual formula [X 121660–121689](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L121660-L121689), [X 121730–121743](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L121730-L121743) gives the **sum of two invariant dimensions**, using the respective local transports of the global symmetry actions. One should not double an arbitrary member's rank without comparing those actions. The pinned tensor needs no such identification.

For any finite $K/\mathbf Q$ the connected image is unchanged and the remaining Weyl group is $\mathrm{Gal}(M/(K\cap M))$. If this is all of $\Gamma$, the same proof applies, since every local image is still cyclic. Otherwise a proper subgroup fixes a nonzero Cartan direction. By [X 619–630](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L619-L630) and [X 161246–161253](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L161246-L161253) the discrete spectrum at that exterior vanishes. This proves the asserted exact restriction rule, including for nonnormal $K$.

## 4. A control where the whole tuple separates the two classes

It is important that (1) tests complete local maps. Replace $89$ by $41$, keeping the same identification and cocharacters. Now $41$ is a nonsquare modulo 17. At 17 the two quadratic extensions are ramified and unramified respectively, so the local decomposition group is the full Klein four group. We construct an additional torus cocycle ensuring that no conjugator outside $T$ can hide (5) there.

Let $M'=\mathbf Q(\sqrt{17},\sqrt{41})$ and $E=M'_w$ at the unique place above 17. Use the preceding construction first, with the three real quadratic characters unramified at finite places. On inertia of $W_E$ this initial position is trivial. Indeed in the corestriction formula each conjugated inertia argument remains inertia over the relevant quadratic field, and the finite section is trivial on $W_E$.

Choose a normal basis $\{g\theta:g\in\Gamma\}$ of $E/\mathbf Q_{17}$. Scale its integral span by a large power of 17 to a lattice $L$ so deep that exponential and logarithm identify it with a subgroup of principal units. Choose $t\in T[17^r]$ with $4t$ regular, for example $\rho^\vee/17^r$ for $17^r>29$, using the maximum positive root height 29. On $\exp L$ define a finite character with values in $T$ by sending the exponential of each scaled basis element to $g t$ and extending $\mathbf Z_{17}$-linearly modulo $17^r$. This is $\Gamma$-equivariant on that subgroup. Extend to $\mathcal O_E^\times$ through the finite quotient by $\exp(17^r L)$ using divisibility of $T$. Take the 17-primary projection of the extension, so $-1$ is killed. Equivariance of the extension outside the specified subgroup is not needed.

Here are the global details of this prescription. Give all other finite unit groups the trivial character. On the four real slots choose a $T$-valued character of the absolute logarithms cancelling the finite values on global units. This is possible because the log images of a fundamental system of units form a basis of the trace-zero hyperplane by Dirichlet's theorem. Lift the prescribed inverse values on that basis to $V$ and extend the linear map to $\mathbf R^4$. The only torsion units are $\pm1$. The resulting character on infinite factors times finite units descends modulo the principal idèles in that subgroup. Extend to the idèle class group using divisibility of $T$ and the finite ideal class quotient. The extension is continuous since the subgroup is open.

Corestrict this torus-valued character from $W_{M'}$ to $W_{\mathbf Q}$ and multiply it into the initial position. The action on $T$ is trivial over $M'$. On the specified local principal units the four conjugates contribute the same character, by equivariance and local reciprocity. There is just one place above 17. Thus the local kernel image contains $4t$, a regular torus element. The added archimedean derivative is fixed independently of $n$. For all sufficiently large $n$, the three block projections of the new derivative still have nonzero pairing with every root supported nontrivially on the respective block, by the earlier strict nonvanishing and linear growth. They lie in the connected image Lie algebra by character projection. This suffices for regularity and (3) even if the connected torus has grown.

The exterior still has two classes, since (5) is elementwise invisible and (3) still applies. But a local conjugator at 17 must centralize $4t$, hence belongs to $T$. Since the local image is all of $\Gamma$, that would make (5) a global coboundary. This is impossible. Formula (1) leaves only the trivial class. Here $n(y)=1$ and $B_D(y)=1/64$. This also shows why one cannot replace whole-tuple equality by the comparison of all good Frobenius classes.

## 5. Reproducible finite checks

The following Python uses no external packages. It checks the lattice quotient, fixed group, root restrictions, Clifford signs and residue tests. For the order computation, $2\mathbf Z^8$ lies in the sum of the pair-supported lattices. Thus reduction modulo $2\mathbf Z^8$ loses no quotient information. The coordinates in the grid are doubled.

~~~python
from itertools import product, combinations
from math import prod

# Basis-independent arithmetic checks in the D8 coordinate model.
def in_L(v):                       # v represents 2*x
    return len({t%2 for t in v})==1 and sum(v)%4==0
def sub(v,w):
    return tuple(a-b for a,b in zip(v,w))
def mask(v,B):
    return tuple(x if i in B else 0 for i,x in enumerate(v))
A,B,C = set(range(2)),set(range(2,4)),set(range(4,8))
blocks = [A,B,C]
N = range(8)
# In (1/2 Z)^8 / 2 Z^8, the image of L has 256 elements.
grid = list(product(range(4),repeat=8))
glue = [v for v in grid if in_L(v)]
fix = [v for v in grid if all(in_L(tuple(2*t for t in mask(v,J)))
                                for J in (A|B,A|C))]
assert len(glue)==256 and len(fix)==64*256
assert sum(in_L(tuple(2*t for t in v)) for v in fix)==32*256
def add4(v,w):
    return tuple((x+y)%4 for x,y in zip(v,w))
pairs = [[v for v in glue if mask(v,J)==(0,)*8] for J in blocks]
span = {(0,)*8}
for patch in pairs:
    span = {add4(x,y) for x in span for y in patch}
assert len(span)==128 and (1,)*8 not in span
# Doubled roots, and one vector on each block.
roots = [tuple(2*(s*(i==k)+t*(j==k)) for k in N)
         for i,j in combinations(N,2) for s,t in product((1,-1),repeat=2)]
roots += [v for v in product((1,-1),repeat=8) if prod(v)==1]
u = (2,4,2,4,2,4,8,16)
for J in blocks:
    for r in roots:
        assert (sum(r[i]*u[i] for i in J)==0)==all(r[i]==0 for i in J)
# Spin lifts, numbered 0 to 15.
P = {0,2,4,6}
Q = {1,2,4,5,8,10,12,14}
assert len(P)%4==len(Q)%4==len(P&Q)%2==0
for S,J in [(P,A|B),(Q,A|C)]:
    assert {i for i in N if len(S&{2*i,2*i+1})%2}==J
assert pow(89,8,17)==pow(17,44,89)==1
assert pow(41,8,17)==16
~~~

These finite checks do not establish the arithmetic comparison theorems. The noncyclic examples above use the exact local test and explicit Hecke characters. The cyclic-kernel equality for the exterior was proved under (3), with no assumption that all regular subtori satisfy that additional condition.
