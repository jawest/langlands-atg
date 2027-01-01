# Odd rank at the exceptional Levi

## A field symmetry criterion and a split counterexample to the duality shortcut

**Conclusion.** Ordinary patch duality can hold with the correct shift, the two calibrated boundary facets, an absolute ordinary calibration of rank one, and **zero** full rank. We give a counterexample on the measured scalar and endpoint diagrams. It even has a split boundary triangle and the right generic all-ordinary duality degrees. It fails the auxiliary comparison used to choose *which* facet maps isomorphically to absolute chains. It is not an automorphic counterexample.

A covariant field symmetry is different. We give sufficient equivariance conditions, necessary tests on the marked point, and a parity theorem that allows a permutation of the omitted tester direction. The preparation hypotheses alone do not specify such a symmetry. Even after odd rank has been proved, one must use the correct profile to obtain an odd pinned count.

We use [Two unrestricted places, §§1–3](https://github.com/jawest/langlands-atg/blob/ee15839358e7689160f346f65e9dca555383627b/research/reductive-reciprocity/F4-TWO-UNRESTRICTED.md) and [Tower loss](https://github.com/jawest/langlands-atg/blob/ee15839358e7689160f346f65e9dca555383627b/research/reductive-reciprocity/F4-TOWER-LOSS.md). All linked manuscript statements are from XXVI.A at the December revision and are treated as conditional inputs. In particular the smaller comparison below does not assume the conclusion of [118.7](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L80156-L80173) or the full hypotheses of [128.4](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L96130-L96160).

## 1. The parity to be transported

Take the [minuscule Levi setup](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L79938-L80023) over the prepared totally imaginary field $F$ of degree $d$, coefficient prime two, with distinct dyadic places $A,B$ of common degree $f$, other dyadic flags $R$, and auxiliary sets $S=Z_+\amalg Z_-$. The dual group is simply connected $E_6$, the derived Levi is of type $D_5$, and each external radical has sixteen roots. Put $c=16f$, $p_S=27^{|S|}$. Use the same trivial external twist, probes, shear, passive chambers and scalar completion throughout.

Assume the smaller absolute support and first-change package of [Two unrestricted places, §§1–2](https://github.com/jawest/langlands-atg/blob/ee15839358e7689160f346f65e9dca555383627b/research/reductive-reciprocity/F4-TWO-UNRESTRICTED.md). Thus on the split locus with internal cuts at $A$, $F_\sigma(J)$ is the alternating generic length in the remaining $B$ weight after imposing chamber $-\sigma$ at $A$. The set $J\subset[c]$ indexes positive external endpoints at $B$. Keep one copy per vertex including repeated weights, with internal choices identified along invertible reverses. For an omission $r$ write
$$
 L_\sigma(r)=\sum_{J\not\ni r}(-1)^{|J|}F_\sigma(J),\qquad
 U_\sigma(r)=\sum_{J\not\ni r}(-1)^{|J|}F_\sigma(J\cup\{r\}).
$$
Use the one-change identity and **one** actual ordinary calibration
$$
 n=c_H/p_S=L_+(r)-L_-(r),\qquad
 C_+=L_+(r)-U_+(r)=c_L .
$$
Here $c_H$ already divides out the unrestricted tester rank as in [the generic length calculation](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L80729-L80755). The calibration uses total Koszul degree, not an underived dimension. The parity defect is $U_+(r)+L_-(r)$ modulo two. In particular even a huge number of changes in interior weights can be harmless, but a single unmatched extremal vertex can change the answer.

**Permutation refinement.** Suppose there is a permutation $\pi$ of the $c$ pairs with
$$
 F_-(J)\equiv F_+([c]\setminus\pi J)\pmod2 .
$$
Then
$$
 n-c_L\equiv U_+(r)+U_+(\pi r)\pmod2.
$$
In particular oddness follows for odd $c_L$ if $\pi$ has an odd cycle, or if the positive partial sums agree modulo two along any one edge of $\pi$.

*Proof.* Complementation changes the subsets missing $r$ to those containing $\pi r$. Substitute in the two formulas above. Sum around an odd cycle to cancel every partial sum twice. $\square$

**Layer lemma.** With the internal reverse-arrow isomorphisms of [118, arrows and generic lengths](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L80731-L80747) on all applicable weight pieces and compatibility of the first change, $F_\sigma(J)$ depends only on $|J|$. It follows that *every* permutation in the refinement suffices.

*Proof.* Label the $c$ positions by the sixteen positive external roots with $f$ copies of each. Join equal copies and join roots differing by an internal root. The latter graph is connected. In the half-spin description its vertices are sign strings of length five with fixed parity, and flipping two signs changes the weight by a root $\pm e_i\pm e_j$. The external center coordinate is identical. Any two sign strings of the given parity are connected by such flips.

Edge transpositions of a connected graph generate the full symmetric group, by conjugating along paths. Apply them to a subset of positions. A nontrivial exchange replaces one selected root by another. With the internal endpoints held fixed, the tester weight changes by zero or by an internal root, since each selected endpoint adds exactly its root. Both weights occur. In the latter case the invertible internal arrow in one of the two directions identifies the pieces. This holds at every vertex of the $A$ cube, commuting with its maps, hence also for its Euler lengths. The first-change length comparison suffices to transport the result. This argument needs the arrow between all applicable weights, beyond just flipping a specified internal endpoint in the same vertex presentation. $\square$

Write $a_\sigma(j)$ for the resulting integral layers. A sparse sufficient comparison is
$$
 \sum_{j\preceq c-1}\big(a_-(j)+a_+(c-j)\big)=0\quad\text{in }\mathbf F_2,
 \tag{1}
$$
where $\preceq$ means inclusion of binary digits. Indeed the coefficient of $X^j$ in $(1+X)^{c-1}$ modulo two follows by multiplying $1+X^{2^i}$ over the set bits. Thus (1) is exactly the parity defect. It involves no division by a binomial coefficient or by $c$. For example $f=12$ gives $c-1=191$ and omits the entire interval $64,\ldots,127$.

## 2. What a field involution would have to do

Let $w_L$ be the internal longest element and put $\theta=-w_L$ on roots. This is the action of Chevalley inversion adjusted to preserve internal positives. It exchanges external signs and sends the omitted weight $\omega$ to $-\omega$. There is a subtlety with **individual** external directions. If $\alpha$ is positive external then $\theta\alpha=-w_L\alpha$, so the permutation on positive external roots after changing signs is $w_L$. On the half-spin weights $(\pm1,\ldots,\pm1)/2$ of fixed parity the $D_5$ longest element negates four coordinates and fixes the fifth. Indeed this even sign change takes all $e_i\pm e_j$ for $i<j$ to negative roots. It has **no fixed half-spin weight**. Thus the sixteen blocks form eight transpositions.

Thus one cannot presume a fixed omitted index. The layer lemma handles these transpositions.

**Field criterion.** Suppose an involution of $F$ fixes $A,B$ individually, and combined with the physical opposition corresponding to $\theta$ gives a covariant isomorphism of the selected absolute diagrams. It suffices that it transport the generic split primes with their lengths, identify the probes and ordinary changes, and carry the $B$ idempotents to the complementary relabeled ones up to internal invertible arrows. A common line or degree shift is allowed after identifying the scalar primes. With the layer lemma, $n\equiv c_L\pmod2$.

Indeed a semilinear isomorphism preserves composition lengths after transport of the prime, and the sign of a shift disappears modulo two. This gives the permutation refinement. At finite level a genuine isomorphism of marked spaces with coefficient systems induces chain maps by transport of simplices and labels. Compatible maps on the reductions pass through the patch limits and primary selections. Equivariance of the unrestricted tester and the scalar localization still has to be verified. In particular an exchange of the two *places* would first give a different one-change problem.

Several direct tests precede any such argument.

* At a fixed marked Levi germ the central character $\chi=\omega\circ b$ must be transported to its inverse, allowing the specified coefficient action. Without a field or coefficient action this is impossible for dense Levi image. The two minuscule labels are exchanged. The [inverse translation calculation](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L80523-L80538) recovers the actual central value, not just its reduction. With a field action $\gamma$ and unchanged coefficients one needs $\chi(\gamma h)=\chi(h)^{-1}$, in particular squared value one on fixed inputs.
* The auxiliary types must correspond. At $Z_\sigma$ the central Frobenius reading is $q^{\langle\omega,\rho_\sigma\rangle}$, with opposite nonzero exponents for the two signs since the internal half-sum pairs to zero and the external coroots all have the same nonzero pairing up to sign. Thus a field symmetry must pair the two sets preserving residue cardinality. A fixed auxiliary place is impossible in this construction. The other fixed dyadic chambers must also be transported. The [size and torus conditions](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L79957-L79991) do not impose this matching.
* On the scalar completion a congruence at residue alone cannot replace an identity at the characteristic-zero primary prime. Even a character $1+2^m$ differs from its inverse for every finite $m\ge2$. If using distinct completed points one needs an independent continuation identifying the generic lengths.

## 3. What the actual transpose does

[Duality for the ordinary shear](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L55545-L55600) uses $u\mapsto\Theta(u^{-1})$ and gives
$$
 X_!(T^\dagger)\simeq R\mathrm{Hom}_\Omega(X(T^\bullet),\Omega)[39d+\ell]
$$
up to isogeny, with $\ell$ variable probes. Here $X$ is absolute and $X_!$ is relative. The inversion and the global involution restore the same ordinary readings. The Iwahori adjustment fixes the Laurent algebra and reverses arrows [at the same chamber idempotents](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L80434-L80470). The [moving Weyl norm](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L55635-L55649) also uses an isogeny. None of these statements is an absolute-to-absolute isomorphism between the two $A$ choices.

The local distinctions are important.

1. A cut of weight $\alpha$ runs from $-\alpha/2$ to $\alpha/2$, target degree zero, source degree one [by the change rule](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L80115-L80144). Transposing interchanges source and target. Ordinary vector-space duality inverts a weight, so dualizing both endpoints and reversing the arrow gives the original oriented weight difference. On the cube this reverses degrees $j\leftrightarrow c-j$. The determinant line of the cut space must be retained. With a further action on weights one must compute its permutation separately. Neither the passive transpose nor a list of equal scalar eigenvalues proves a particular duality for the unrestricted $B$ tester.
2. On a facet $P_\tau$ in chamber $a$ the transfer orientation is the inverse unit determinant on the common radical $J_0$. With $\Delta$ denoting the physical external root sum the net character is
$$
 \tfrac12\Delta_\tau-\sum_{\alpha\in\Phi(J_0)}\alpha
      =-\tfrac12\Delta_a .
$$
This is the [integral transfer and ordinary twist calculation](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L95948-L96009). The internal twist completes the full chamber normalization. The shift is $16\sum_{a_v=\tau} f_v$ [after selection](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L80578-L80590). Both facets therefore give the same normalized ordinary readings, with different **even** shifts.
3. For $\lambda=\sigma\omega$ the pairing with $2\rho$ is sixteen. The unit norm is inverse cyclotomic. The inducing $\epsilon^8$ on translation contributes its inverse on the actual inverse translation, canceling $\epsilon^8$ in the moving expression. Common Tate and enlarged central factors multiply both eigenvalues [in the second-site proof](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L96071-L96085). This isolates the correct line **given** the inducing object and Levi position [required there](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L96012-L96030). It does not identify which inducing object occurs in absolute homology.

The triangle has third term $X_!$ and first term the boundary. After any compatible finite-length test its Euler identity is $[X_!]=[X]-[\partial]$. Replacing the relative term by the absolute one without accounting for the boundary loses exactly the information at issue.

## 4. A rank-one choice of the wrong facet

We now construct a counterdiagram for the proposed inference. Its scope is the absolute scalar cubes, both boundary profiles, ordinary scalar duality and even a complementary relative endpoint pairing. There is no claim to realize a full noncommutative patch or its auxiliary resolutions.

Work on the smooth neutral factor of the [measured cone](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L80187-L80204), with both external coordinate lists zero. Use its structure sheaf at precisely the **minimum** external face at each unrestricted site and zero at all other external layers. Call this object $D_-$. Repeat for every internal weight. Take the internal cuts to be coordinate multiplication, their reverse maps identities, and all external maps zero. Take $D_+$ at both maxima by the same construction. These are coherent modules over the cone supported on the vertex locus. Equivalently for these scalar cubes one uses the two extreme central weights of a module annihilated by the external variables. Scalar products are the measured products restricted to the Levi. The internal equations are regular parameters. Off the Levi the objects vanish, so the required off-locus isomorphisms hold. Their common generic length on the full cone is zero.

Use the **actual split scalar functions** pulled back from the neutral factor on both copies, including the measured minuscule laws and the ordinary normalized torus values. No change of an eigenvalue or congruence of two distinct eigenvalues is involved. The two inverse central translations use the prescribed Levi readings for their respective weights, not a false identity $\chi=\chi^{-1}$. The normalizations of §3 apply separately to each. At any specialization with integral scalar values the two copies of each common scalar act identically at every coefficient order, by reduction of an equality. This assertion concerns scalar congruences. It gives no integral identifications of tester arrows, finite-level deck actions or equality of multiplicities across unrelated patches.

Let $d_\tau$ be the sum of local degrees of the already ordinary places in chamber $\tau$. Give $D_\tau$ degree
$$
 k_\tau=10d+16d_\tau.
$$
At a new chamber $-$ the cut arrows are positive, so the minimum vertex is at the source in every external direction. It contributes shift $c$, whereas the maximum contributes zero. Chamber $+$ reverses this. The internal Koszul resolution contributes only degree zero after cutting. Thus at each stage the same formula for $k_\tau$ holds with the enlarged ordinary set. This is precisely the selected facet shift, with the modeled Levi line in degree $10d$. This choice of line models a rank-one ordinary calibration, without asserting concentration of the actual Levi complex.

Take the boundary and its map to absolute chains to be
$$
 D_-\oplus D_+\xrightarrow{\ \mathrm{pr}_-\ } D_- ,
 \qquad X=D_-,\qquad X_!\simeq D_+[1].
$$
This is a triangle of scalar diagrams before and after every cut. All four absolute twice-ordinary Euler lengths are one. The entire $A,+$ change has the expected minimum support and degree. However,
$$
 F_+(J)=F_-(J)={\bf1}_{J=\varnothing},\qquad
 C_+=1,\quad U_+=0,\quad L_-=1,\quad n=0 .
$$
The parity defect consists of one unit at one endpoint, minimal for a nonzero nonnegative calibration. The two absolute chamber ranks are equal but the selected facet does not change. The relative output is the other endpoint in both chambers.

### Check against the dualizing degree

Use the [actual internal dimension](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L90810-L90823) $s+3d+40f+1$. After $20f$ internal cuts at each site this leaves $s+3d+1$. At the fully ordinary scalar test retaining the small rank-six tori the ambient dimension is $s+\ell+6d$ (each split torus contributes $6f_v$). The graph of the smooth selected branch in these coordinates has codimension $a=\ell+3d-1$. Use enough probes to embed the branch. This is a regular immersion in the completed characteristic-zero model. Consequently dualizing its structure sheaf gives the determinant of its normal bundle in Ext degree $a$, by the Koszul resolution. Locally choose a generator of this line, or put the line on the paired copy. This choice is an identification of scalar modules, with no claim of a trivial equivariant orientation on other operations.

The effective shift on generic lengths is therefore
$$
 39d+\ell-a=36d+1,\qquad
 k_-+k_++1=20d+16d+1=36d+1 .
$$
Thus the relative degree agrees **exactly**, even before reducing signs modulo two. The extra central dimension and the cone shift are both essential. The map is the projection of a hyperbolic pair onto one summand. Its kernel is the complementary summand, dual to the quotient with the boundary shift. At a stage retaining $t$ unrestricted sites the two modeled degrees sum with the cone shift to $36d+1-tc$. Pair complementary external endpoints on the smooth neutral locus in this degree. Restoring one ordinary cube adds $c$ to the paired degrees, as required. This is compatible scalar endpoint duality. The noncommutative $\Omega$-duality before applying an unrestricted tester does not by itself specify that scalar pairing.

There is also a useful check independent of the model. With the same smooth generic support and ordinary torus dimensions, generic ordinary duality negates the Euler length because $36d+1$ is odd. The boundary identity then gives $2[X]=[\partial]$ in generic Euler lengths. Two rank-one ordinary facets give exactly the calibrated one. The identity says nothing about whether the projection chose the same summand twice.

**Where it breaks.** At $A$ in chamber $+$ the map $D_+\to X$ is zero. The [facet comparison](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L80672-L80727) would make this map an isomorphism. Its proof uses gap supports, low-degree bounds, Ext vanishing, both transposed building tests and restoration of the Iwahori arrows. It does much more than apply ordinary duality. Thus this example cannot satisfy those full comparisons. If an opposite absolute *graded* calibration is assumed as well, the shift at the wrong facet can reveal the defect. The example addresses one calibrated chamber and all ordinary Euler ranks. It is compatible with the parity of those ranks and with the full graded calibration on the chosen side.

## 5. Normalization and descent

Keep three operations separate.

* **Tester.** A raw generic alternating length $H_{\rm raw}$ at a full point satisfies $H_{\rm raw}=t_{\rm test}c_H$ with the actual tester rank. An even tester rank destroys raw parity. The one-copy formula is already normalized.
* **Levi profile.** With full-branch transport, switch and profile comparison as in [the synthesis](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L91684-L91715), the passive nilpotent is internally regular and contributes $27$ per place on the exceptional side. Thus $c_H=27^{|S|}c_E$ and $c_E=n$ up to any overall sign convention. This factor is odd. It is not the Euler characteristic of an arbitrary passive fiber.
* **Classical count.** To interpret $|c_E|$ as the upstairs pinned folded count use the separate end comparison, with the same passive product as the [classical sign calculation](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L90133-L90166), and the empty-profile identification [at the vertices](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L91668-L91682). [The profile theorem](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L72308-L72325) makes deletion conditional and field-specific. At a regular unramified input with no root value $q_v^{\pm1}$ deletion divides by $|W|$. The zero nilpotent has full flag fiber with this Euler number by Bruhat decomposition. For $D_5$ it is $2^4 5!=1920$ and for $E_6$ it is $27\cdot1920=51840$. Each costs seven binary digits. The same caution applies to every even Springer factor. The classical exterior algebra must be handled by its calibrated degree or dimension polynomial, not the alternating sum of all its dimensions.

Precisely, for an established integer equality $H=P m$ with $P>0$, oddness of $m$ is equivalent to
$$
 H\equiv 2^a\pmod{2^{a+1}},\qquad a=v_2(P).
$$
This applies to combined tester and passive factors whenever their exact product formula holds. With one unramified $E_6$ deletion, counts one and two give $51840$ and $103680$, indistinguishable modulo $128$ and distinct modulo $256$. Exact equalities allow cancellation before taking parity. The same does not follow from mod-two identities of multiplied quantities.

Finally assume the upper folded count equals the upper pinned $F_4$ count, and the [twisted trace step](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L91767-L91812) holds on the multiplicity spaces of the dimensions in question. The printed lemma concludes for a line. For general odd dimension a quadratic generator has trace equal to dimension minus twice its negative eigenspace dimension. Nonnegative downstairs counts therefore stay odd and positive along an all-quadratic tower. With an odd-degree step this conclusion is unavailable in general, as [the trace loss calculation](https://github.com/jawest/langlands-atg/blob/ee15839358e7689160f346f65e9dca555383627b/research/reductive-reciprocity/F4-TOWER-LOSS.md) explains. No tower construction is used here.

## 6. Reproducible controls and the missing input

The following checks use small and large illustrative local degrees. They verify the graph, signs, degree arithmetic and deletion precision. They do not test arithmetic patching.

~~~python
from itertools import product
from math import comb

V = {x for x in product((-1, 1), repeat=5) if x.count(-1) % 2 == 0}
def w(x):
    return tuple(-a for a in x[:4]) + x[4:]
assert len(V) == 16 and all(w(x) in V and w(x) != x for x in V)
seen = {next(iter(V))}
for _ in range(16):
    seen |= {y for x in seen for y in V if sum(a != b for a,b in zip(x,y)) == 2}
assert seen == V
for f in (4, 8, 12, 20, 32):
    c, d, ell = 16*f, 4*f, 500*f
    assert all(comb(c-1,j) % 2 == int((j & (c-1)) == j) for j in range(c))
    for a,b in product((0,1),repeat=2):
        dm = f*(1+a+b)
        km, kp = 10*d+16*dm, 10*d+16*(d-dm)
        assert km % 2 == kp % 2 == 0
        assert km+kp+1 == 39*d+ell-(ell+3*d-1)
    F = [1]+[0]*c
    L = sum((-1)**j*comb(c-1,j)*F[j] for j in range(c))
    U = sum((-1)**j*comb(c-1,j)*F[j+1] for j in range(c))
    assert (L-U,L-L,U+L) == (1,0,1)
assert (51840 % 256, 103680 % 256) == (128,0)
~~~

The first arithmetic target under the one-change assumptions is (1) on the actual absolute generic layers. A covariant symmetry of the marked data with compatible testers would suffice. The printed relative transpose and an ordinary calibration leave the projection in §4 undetermined. A proof by auxiliary comparisons must at least rule out that projection, or compute its contribution to (1) directly. The parity theorem is conditional, and no unconditional occurrence or multiplicity-one result follows.

