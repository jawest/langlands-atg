# Cyclic determinant norms: a packet and a determinant character of arbitrary order

**Conditional research draft.** An [independent model review](https://github.com/jawest/langlands-atg/blob/8181bbe6cbab674294b4bb4a041e5f70c7afea49/research/reductive-reciprocity/CYCLIC-NORM-PACKET-DESCENT-REFEREE.md) supports the determinant identity; its §3.5 separates the extra finite-place inputs. This generalizes the [quadratic argument](https://github.com/jawest/langlands-atg/blob/2cacc96b6a61b9ee9ff22768c1abe0dd359e03fb/research/reductive-reciprocity/QUADRATIC-NORM-DESCENT.md) to cyclic extensions of **any** degree, including composite degree and nontrivial proper stabilizers. Two details matter: the matrix calculation is projective on the full Galois group, and the auxiliary field must preserve every constituent, not just the total dimension.

## 1. Statement and inputs

Let $K/F$ be cyclic of degree $d\ge2$, $C=\mathrm{Gal}(K/F)$, $n=dr$, and
$$
 H=(\mathrm{SL}_n\times R^1_{K/F}\mathbf G_m)/\{(zI,z^r):z^n=1\}.
$$
Fix an algebraic unitary character $\omega$ of the centre $T=R^1_{K/F}\mathbf G_m$. Use L-normalization, geometric Frobenius, a coefficient prime and an identification of the algebraically closed coefficient fields.

**Claim.** Irreducible geometric parameters in §2, up to dual conjugacy and with torus projection attached to $\omega$, correspond to packets of L-algebraic cusps of $H$ at $\omega$. For a unitary Hecke extension $\xi$ of $\omega$ to $K$, such a packet is one orbit of unitary $\mathrm{GL}_n/F$ cusps $\pi$ under $C^\vee$, with
$$
 \omega_\pi=(\xi|_{J_F})^{-r},\qquad
 \Sigma=\mathrm{BC}_{K/F}(\pi)\otimes\xi\quad\text{L-algebraic}.
$$
Here $J$ denotes idèles. The actual members are the local choices whose Whittaker-normalized labels multiply trivially on the global self-twist group, each once. The number of distinct irreducible blocks of the restricted Galois representation is the order of this self-twist group. There is no arbitrary choice of an individual packet member on the parameter side.

For the spectral assertion use [the restriction calculation, §§2–3](FULL-KNOT-CUSPIDAL-MULTIPLICITY.md): the knot vanishes by cyclic Hasse. Thus only the support projection remains. In particular, no all-place monomial sharpness argument from §4 of that note is needed. The extension $\xi$ exists by character extension on the compact norm-one quotient. Ratios of choices descend through the norm on idèle classes by cyclic Hasse, then extend from its closed finite-index image. Changing $\xi$ by $\gamma\circ N$ changes $\pi$ by $\gamma^{-1}$ and leaves $\Sigma$ and the member data unchanged. On the character lattice of the matrix model the relation is $(-\mathbf1;1,\dots,1)$. Setting the first torus weight to zero leaves matrix weights shifted by that weight and torus differences. Hence the above integral test is precisely the L-algebraic one: the differences are integral by algebraicity of $\omega$.

Use the classical reading of pinned [isobaric GL reciprocity](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Clauses/AutomorphicForms/IsobaricReciprocity/Statement.lean) over all number fields. For the cyclic orbit and fibre statements we use [Henniart, Theorems 1–2](https://numdam.org/item/10.24033/bsmf.2622.pdf#page=5) directly; compare the pinned [Transfers clauses](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Clauses/AutomorphicForms/Transfer/Statement.lean). We use rank-one class field theory and the [torus comparison](TORUS-FULL-CLOSURE.md). For classical prime cyclic lifting compare [Arthur–Clozel III, 4.2 and §6](https://www.claymath.org/library/cw/arthur/pdf/30.pdf#page=218). The proof explicitly uses cyclic descent **also in composite degree**; it is not inferred merely by iterating invariant descent without a check of invariance. This is neither a Lean verification nor a claim covering residual or nonalgebraic parameters.

## 2. The normalized cocycle

Let $G=G_F$, $N=G_K$ (in group arguments), and choose $t\in G$ lifting a generator. In the dual scalar model put $E=(\mathbf G_m)^d$, with $t$ shifting tuple indices so $(te)_i=e_{i+1}$. Write $b(e)=(\prod_i e_i)^r$. Then
$$
 \widehat H=\{(M,e):\det M\, b(e)=1\}/\{(z^{-1}I,\mathrm{diag}(z))\}.
$$
Here $\mathrm{diag}(z)$ denotes a constant tuple. This is dual to the two relations $\det g=Np$ and $(g,p)\sim(ag,a^rp)$ in the matrix presentation.

Represent the torus cocycle in $E/\mathbf G_m$ by tuples $e_g$ with zeroth coordinate one, and normalize $e_t=1$. This is possible by diagonal-coordinate recursion: rescale a representative of the generator value to product one, then solve the cyclic coboundary equation. On $N$ the tuple consists of the avatars of the ratios $\xi^{t^i}/\xi$, indexed compatibly with the shift (on Galois characters the superscript means evaluation on $t^i h t^{-i}$). These ratios are algebraic since they evaluate $\omega$ on a quotient of conjugate idèles. This restriction description follows by splitting the torus and taking coordinate ratios. It determines the global class: two such cocycles agreeing on $N$ differ by a cocycle of $C$ in the quotient torus, killed by the same recursion. In particular $e_{t^d}=1$.

Put $c(g,h)=(g e_h)_0$ and use the normalized matrix $R_g$ paired with $e_g$. The equations are
$$
 e_{gh}=e_g(g e_h)/c(g,h),\qquad R_{gh}=c(g,h)R_gR_h .
$$
Thus $R$ is generally **not** an ordinary representation. Write $V=R|_N$, $A=R_t$, and $\alpha(h)=(e_h)_1$. The relations reduce to
$$
 V(tht^{-1})=\alpha(h)A V(h) A^{-1},\qquad A^d=V(t^d). \tag{1}
$$
Indeed $R_{ht^j}=V(h)A^j$ and the scalar in crossing $t^j$ past $h$ is the telescoping product $\prod_{i<j}\alpha(t^iht^{-i})=(e_h)_j$. These identities also verify sufficiency, including the carry at $d$. Require continuity, irreducibility for the matrices jointly, and geometricity after splitting ($V$ and the torus data geometric).

Initially impose only $\det V=b(e|_N)^{-1}$. The obstruction to the full dual equation is the ordinary character
$$
                 \Delta(g)=\det R_g\,b(e_g)\quad\text{of } C.
$$
Indeed the scalar powers cancel since $dr=n$. Changing $A$ by a $d$-th root of unity does not change $\Delta$ and is dual conjugacy: use a tuple in geometric progression whose shift differs by a constant $d$-th root, and scale the matrix conjugator to meet the determinant relation. All ordinary matrix conjugations are likewise available.

## 3. The common orbit problem

On irreducible $N$-modules use the operation $U\mapsto\alpha^{-1}\otimes U^t$. It has order dividing $d$ on classes. The possible restrictions $V$ before the determinant test are precisely the sums of one transitive orbit of **distinct** irreducibles with the prescribed determinant. For each there is only one extension up to the conjugacies just described.

To see this, the sum of translates of a simple $N$-submodule is everything, hence restriction is semisimple, with transitive isotypic pieces. First pick an invertible $A_0$ implementing the first equation of (1), available whenever the multiplicities are orbit-constant. Then $A_0^d V(t^d)^{-1}$ commutes with both $V$ and $A_0$, by telescoping and $\alpha(t^d)=1$. In the irreducible case this is scalar. If an isotypic multiplicity exceeds one and the orbit length is $a$, the return operator $A^a$ on a chosen piece is a fixed simple intertwiner times an invertible multiplicity matrix. An eigenline and its translates give a proper stable subspace. Conversely on distinct blocks the displayed commuting operator is scalar by transitivity, so rescaling $A_0$ solves the second equation and transitivity gives irreducibility. Two solutions differ by block scalars with product $P$ around the orbit satisfying $P^{d/a}=1$. Divide by a common $d$-th root of unity with $a$-th power $P$; the remaining scalars telescope by block conjugation. In particular the determinant multiplier $P^{n/a}$ is one since $n/a=(d/a)r$.

On the automorphic side the identical operation on the blocks of $\Sigma$ is conjugation after untwisting by $\xi$. The composite-degree check is exactly the orbit statement in [Henniart, Theorems 1–2, pp. 4–5](https://numdam.org/item/10.24033/bsmf.2622.pdf#page=5). Write $a$ for the order of the stabilizer of $\pi$ under $C^\vee$. Theorem 1 gives a sum of $a$ distinct cusps of rank $n/a$, with stabilizer of each block generated by the $a$-th power of a generator of $C$. It also identifies the entire fibre as one $C^\vee$-orbit. Conversely, given a transitive sum of $a$ distinct unitary cusps after untwisting, $a$ divides both $d$ and $n$, and the cyclic stabilizer is precisely that subgroup. Theorem 2 supplies a **cuspidal** descent. This handles proper nontrivial stabilizers without trying to preserve invariance along a tower of prime-degree descents.

Now compare $V$ with $\Sigma$ by GL over $K$. Block operations, conjugation and determinants agree by good primes, Chebotarev and isobaric uniqueness. In particular the determinant condition over $K$ corresponds to $\det\Sigma=\xi^n/((\xi|_{J_F})\circ N)^r$, an expression using only the algebraic ratios. In the Galois-to-automorphic direction the blocks are unitary: their real norm exponents coincide by transitivity under unitary twists and their determinant product is unitary. The remaining automorphic defect is
$$
               \delta=\omega_\pi(\xi|_{J_F})^r\in C^\vee .
$$
Neither twisting $\pi$ by $C^\vee$ nor testing only split places determines whether it is trivial.

## 4. One auxiliary field sees the whole character

We prove $\Delta=\delta_\ell$, not merely equality of their orders. Choose $L=FM$ with $M$ imaginary quadratic over $\mathbf Q$, $[L:F]=2$, $K\cap L=F$, and $K'=KL$. Take the generator lift $t$ inside $G_L$ when making the normalization in §2, possible by disjointness. Keep all blocks of $V$ irreducible and distinct over $K'$. Only finitely many quadratic characters of $G_K$ are forbidden, since a new intertwiner requires such a character in a finite-dimensional pairwise Hom module. There are infinitely many choices, even requiring any given finite place of $F$ to split in $L$ (take $M=\mathbf Q(\sqrt{-p})$ for varying primes $p\equiv-1$ modulo eight times the rational prime below that place).

**Integral rounding for an orbit of length $d$.** Put $\xi_0=\xi\circ N_{K'/K}$. At the embeddings of $K'$ over each embedding of $L$, the infinity exponents of $\xi_0$ differ by integers. Subtract their orbit mean to get rational numbers $u_i$ with sum zero on each orbit. Every conjugate $c$ of complex conjugation negates $u$: indeed the differences under each cyclic shift are weights of algebraic unitary Hecke characters, so are negated by $c$ by the unit theorem (the symmetrization is constant and has mean zero). The shifts commute with postcomposition by $c$, and the sums are zero. In particular the fractional part of $u_i$ is constant on an orbit. On embeddings above one chosen embedding of $M$ put $a_i=\lfloor u_i\rfloor$; above its conjugate put $a_i=\lceil u_i\rceil$. Then
$$
       a_i-a_j=u_i-u_j\ \text{within each orbit},\qquad a_{ci}=-a_i .
$$
This last equality works even at half-integers. The resulting monomial is unitary and takes units to roots of unity by Kronecker, since every conjugate has absolute value one.

The ratio of the infinity character of $\xi_0$ to this monomial factors through the norm to $L$; write the factor as $\gamma_\infty$. Its values on units have finite image since their $d$-th powers are the ratio evaluated on diagonal units. By [Chevalley's unit congruence theorem](https://doi.org/10.2969/jmsj/00310036) choose a compact open finite unit level meeting global units in the kernel. Set the finite character to one on the level and prescribe triviality on principal idèles; the prescription is consistent and extends to a unitary Hecke character $\gamma$ of $L$ by divisibility of the circle. Consequently
$$
       \xi'=\xi_0/(\gamma\circ N_{K'/L}),\qquad
       \pi'=\mathrm{BC}_{L/F}\pi\otimes\gamma
$$
are algebraic (for $\pi'$ use the integral weights of $\mathrm{BC}_{K'/K}\Sigma$ and undo the algebraic $\xi'$). The latter may be isobaric.

Over $L$ take the ordinary GL avatar of $\pi'$ and the induced-torus avatar of $\xi'$. Their pair, temporarily without the determinant constraint, has defect the avatar of $\omega_{\pi'}(\xi'|_{J_L})^r=\delta\circ N_{L/F}$ by transfer; the $\gamma^n$ factors cancel. Normalize the tuple cocycle as in §2. Its ratios are the prescribed ones over $K'$, and the normalized matrix there is the avatar of $\mathrm{BC}_{K'/K}\Sigma$ by good-place comparison. The restriction of the original system to $G_L$ has the same block pattern, still transitive by linear disjointness and preservation of the blocks. By §3 the systems agree up to conjugacy (including the outside cyclic character, which is already conjugation by §2). These operations do not change the defect. Restriction $G_L\to C$ is surjective, so equality over $L$ proves the desired equality over $F$.

This gives both directions: the same block datum passes one determinant test iff it passes the other. It also works at a specified finite place by choosing $L$ split there. This is a separate assertion: it needs all-place GL compatibility with monodromy ($\text{IsExact.finite}$), split local base change, twist compatibility of local reciprocity and local comparison for the induced torus. Cofinite matching alone is insufficient. With those inputs, restrict the pair at that split place and cancel the auxiliary twist; the algebraic operations on WD data retain monodromy. This last comparison concerns the transported parameter, not a reconstruction of raw local Galois data or a proof of endoscopic normalization.

## 5. Composite-degree check

Take $d=n=4$ and $K$ the quartic field $\mathbf Q(\zeta_5)$ over $\mathbf Q$. Let $L_0=\mathbf Q(\sqrt5)$, and take the standard two-dimensional Artin representation for the splitting field of $x^3-2$. Its Galois group is $S_3$ with quadratic subfield $\mathbf Q(\sqrt{-3})$, so the splitting field is disjoint from $K$. Over $L_0$ twist that representation by the quadratic character of $b=4+\sqrt5$, of norm 11, with valuation one at one place over 11 and valuation zero at the other. The two primes exist since $11\equiv1\bmod5$.

The representation stays irreducible over $K$ by disjointness before twisting. Its two conjugates remain different there by ramification above 11: only the chosen side gains ramification, and the $S_3$ field is unramified at 11. By the classical monomial result [Arthur–Clozel III Proposition 7.2](https://www.claymath.org/library/cw/arthur/pdf/30.pdf#page=237) the twist supplies a cusp over $L_0$ (the degree-two representation is induced from the quadratic subfield after extension of scalars to $L_0$, and twisting commutes with induction). Its induction to $\mathbf Q$ is cuspidal and has two blocks over $K$, not one or four. The seed determinant is the sign of $S_3$ restricted to $L_0$, and the determinant of the induced representation is one because transfer squares that sign and the permutation sign is squared. Thus simply take $\xi=1$. This is a test of a proper nontrivial stabilizer, not only of the two endpoints.

## 6. What this does not do

For noncyclic groups, the return intertwiner on a multiplicity space is replaced by a projective action of a stabilizer. Such actions can have irreducible dimension greater than one. In addition the left knot sectors in the spectral calculation need not disappear. Treating those as cyclic sign choices would miss both issues. At real places this draft asserts the labelled weight test, not a full comparison of involutions. The quadratic note's endomorphism method is a separate possible refinement.
