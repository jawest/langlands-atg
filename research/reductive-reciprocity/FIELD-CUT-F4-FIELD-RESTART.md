# A second involution for the split F₄ problem

## A classical parity test in E₆ and a field on which it can be used

The proposed comparison uses the **other** outer involution of E₆. Its fixed algebra is symplectic. Its Whittaker-normalized trace at a dense symplectic position is exactly one. Thus the actual pinned multiplicity at this comparison point is odd. This gives a way to replace the exceptional Levi comparison by a single parity comparison **within split E₆**, for a field and residual condition specified below. It also supplies a positive test of the method on the comparison side.

The result does **not** establish occurrence for the principal F₄ family without an additional arithmetic lemma. In particular a congruence of the two parameters does not prove the required congruence of multiplicities. The construction below gives native principal parameters, an explicit failure of a tempting direct identification, and the precise implication of the simultaneous comparison theorem if its arithmetic hypotheses can be supplied. No assertion of priority is intended.

All results from [A = XXVI.A][A] and [X = XXII][X], including their dependencies, are conditional throughout. The group calculations and the elliptic-curve construction do not depend on these manuscripts. By a pinned count we mean the discrete multiplicity of the specified quasi-split pinned **member at the entire tuple** with the manuscript's normalization.

## 1. The comparison point

Let $H=E_6^{\rm sc}(\mathbf C)$, the dual of split adjoint E₆, and $\theta$ the pinned opposition. Put $D=H^\theta$ and let $V$ be a minuscule 27. There is an involution $u\in H\theta$ with
$$
 J=(H^u)^\circ\simeq {\rm PSp}_8,\qquad
 V|_J=\Lambda^2_0 W,\qquad
 \mathfrak h|_J=\mathfrak{sp}(W)\oplus\Lambda^4_0 W ,
$$
where $W$ is the symplectic eight on the cover and subscript zero denotes primitive tensors.

**Construction.** In the F₄ coordinates of [A, lines 89223–89248][prod] and [89594–89628][root], take $h=e_1+e_2$ and $u=h(-1)\theta$. The four-dimensional fixed Cartan has no vanishing ambient root. Each short root comes from a pair exchanged by $\theta$, hence contributes one fixed line for $u$. The 24 long roots were fixed pointwise on their root spaces by $\theta$ and exactly eight have even pairing with $h$, those supported within either pair of indices $12,34$. In coordinates
$$
 b_1,b_2=(e_1\pm e_2)/2,\qquad b_3,b_4=(e_3\pm e_4)/2
$$
the resulting roots are $\pm2b_i,\ \pm b_i\pm b_j$. The weights of $V=1+26$ are the 24 short roots and three zeros, giving the claimed primitive square, faithful on the adjoint quotient. The remaining 42 adjoint weights are the 16 sums $\sum\pm b_i$, the 24 short roots and two zeros, as follows also by subtracting $\Lambda^2 W$ from $\Lambda^4 W$. In particular a symplectic cocharacter with coordinates $a_i$ is ambient regular exactly when
$$
 a_i\ne0,\quad a_i\ne\pm a_j\ (i\ne j),\quad
                   \sum_i\pm a_i\ne0 \ \text{for every sign choice}.
$$
Repeated zero weights of the 27 impose no extra condition.

**Rigidity for the measured endpoint.** Any embedding of $J$ in $H$ giving this 27 is inner conjugate to the displayed one. The centralizer is $Z(H)$ by irreducibility, faithfulness of the 27 and Schur's lemma. The centralizer in $H_{\rm ad}$ is trivial too, since a central commutator on connected $J$ is trivial. The Killing-orthogonal complement to the image Lie algebra has dimension 42 and no trivial constituents. The only nontrivial irreducibles of adjoint C₄ of dimension at most 42 have dimensions 27, 36, 42. Indeed the fundamental dimensions are $8,27,48,42$, the first fundamental weight has odd central parity, its double gives 36, and the Weyl dimension formula excludes all remaining sums by monotonicity. Thus the complement must be the primitive fourth power.

Negating this complement and fixing the subalgebra is a Lie involution. To see the bracket assertion, every invariant trilinear form on three primitive fourth powers extends equivariantly by projection to three fourth tensor powers. The [symplectic first fundamental theorem][fft] expresses it by pairings. Internal contractions vanish. Exactly two edges join each pair of factors. All contractions are proportional after alternating inside each block, and interchanging two blocks preserves the contraction (two edge reversals and interchange of two pairs). Thus no antisymmetric bracket can land in the complement. The involution is outer since its fixed rank is four.

For clarity, the outer involutions used here can also be distinguished without a table. The displayed Lie decomposition gives a two-dimensional zero space in the complement, so a generic direction of the fixed Cartan is ambient regular. Its centralizing torus and positive Borel are invariant. Conjugate the pair to the pinned pair and write the automorphism as toral times pinned opposition in the adjoint group. Torus conjugation removes the scalars on the two exchanged simple pairs because the products are one. On the two fixed adjacent nodes the signs remain. The two simple reflections at those nodes act on sign bits by adding one coordinate to the other, transitively on the three nonzero patterns. The zero pattern has fixed dimension 52. Thus the dimension-36 involution is unique up to inner conjugation. Type C₄ has no diagram symmetry, proving the embedding claim. The same argument gives uniqueness from the adjoint restriction alone when the image is isomorphic to $J$ and has the displayed Lie decomposition.

## 2. A pinned count with known parity

Let $q:Z_k\to J$ be bounded ordinary and Zariski dense on the kernel over Weil, over any number field $k$ in the equipped setting of X. Write $y$ for its whole tuple in $H$. For every finite extension $k'/k$,
$$
       {\rm tr}(\theta\mid M_{k'}(y))=1,\qquad
       m_{k'}(y)=1+2\dim M_{k'}(y)^- .
$$
Here $M$ is the pinned multiplicity space and the operator uses Whittaker normalization. This is an occurrence assertion for **E₆** under X.

Indeed the kernel stays dense. Exterior agreement identifies linear realizations by [the argument of A, lines 89429–89458][rig]. In the faithful 27 this identifies the competitor's closure with the same abstract group, and §1 identifies the embedding. There is one strict class. Opposition preserves the tuple since $u$ fixes its representative. Apply [X, Proposition 215.5][trace], which explicitly allows split groups as in its opening convention. The operator is pinned $\theta$ but the returning element in the formula is allowed to be its **inner translate**. Here $A_H=1$, $s_H(q)=3$, and the exact centralizing coset is $Z(H)u$. Each of the three elements acts on $H$ by the same involution and has connected fixed group $J$. The induced extension is split with inner action from $q$, since $q$ itself lands in $J$. Its ordinary weight is one by [X, Proposition 224.2][class]. Hence the trace is $3/3$. One can work directly on the universal split central enlargement $(H\times T_H)/\mu_3$ to avoid any issue about the range of split groups in the trace formula. Lift into the derived group. The connected central torus then cancels in both centralizer counts, leaving one return of weight one. A competitor has trivial abelianization by equality of its local characters, so lies in the derived group. The dual physical map onto the adjoint group has split central torus kernel. With trivial kernel character pullback identifies the automorphic spaces by Hilbert 90 and preserves the pinned member and normalization, as in [X, the cubic argument][fold]. The normalized operator squares to one, proving the formula. This does not identify its negative eigenspace.

Contrast [X, the pinned fold][fold]. There the equality of dimension and trace in the elliptic case uses the invariant line of the 27 and the cubic Levi argument. At our endpoint the invariant dimension is zero. A representation with two positive and one negative lines already refutes the numerical inference from trace one to dimension one.

## 3. A numerical source and the choice of field

It suffices to have one such regular $q$ with a geometric dyadic companion. Here is a concrete source specification. Use a level-one self-dual symplectic cuspidal eight over $\mathbf Q$ of doubled positive weights
$$
                         (25,21,15,7).
$$
[Chenevier–Renard, Corollary 1.12 (double asterisk) and Table 8][cr] list two. The double asterisk is significant. We take existence of one as an input for this example, retaining the conditional status of that reference. The parity lemma does not require this enumeration. Use the algebraic twist and pure tensor dictionary as in [A, lines 89764–89824][aux], assuming the irreducible bounded realization with the stated self-duality, all finite localizations and geometric companion. In unitary normalization the pairing is alternating (already so at infinity on the distinct odd two-dimensional Weil summands). Projectivize to remove the weight twist.

There is no need to assume the proposed Sato–Tate group. The finite component quotient is unramified everywhere finite by level one and factors through the finite Galois quotient of the arithmetic source. Minkowski excludes it over $\mathbf Q$. The connected closure in the symplectic group is semisimple by irreducibility. For a product of simple ideals the eight must be a tensor product. A two-by-four decomposition has weights $\pm a\pm b,\pm a\pm c$ by self-duality, forcing a signed relation among four positive representatives, also for three factors of two. For a simple ideal the only irreducible symplectic eights are the seventh symmetric power for A₁ and the defining C₄. Indeed in ranks at most four the other dimension-eight candidates are the A₂ adjoint, B₃ spin and D₄ vector or half-spins, all orthogonal (use the fundamental dimensions and Weyl's formula). The seventh symmetric power also has a signed relation. Here the half-total of the four integers is 34 and no subset sums to 34. Thus the closure is full, and normality and virtual abelianity of Weil give density on the compact kernel. The half-integral coordinates define a cocharacter of adjoint C₄, integral on the ambient roots by §1. This proves regularity and fullness in C₄, not fullness in E₆.

Fix a finite field extension $k_0/\mathbf Q$ containing $\mu_{48}$ and killing the reduction of this **projective** companion in an integral $H$-frame. One can first trivialize a finite reduction in a faithful linear frame and pass far enough into an open neighborhood mapping to the principal congruence subgroup of $H$. This uses continuity and a finite extension of coefficient scalars. This field choice is made **before** posing the native problem. There is no claim of solvable descent from $k_0$ to $\mathbf Q$. The projected companion is crystalline at two and unramified away from two with zero monodromy under the stipulated level-one compatibility. The cocharacters lie in the opposition-fixed torus, so the central correction in [A, lines 89951–90021][angle] can be taken trivial as for the fold. In particular opposition fixes the dominant representative and negates the weight-lattice quotient of order three.

## 4. Native principal inputs on every finite extension of this field

Take $k\supset k_0$ finite. Choose an odd rational prime $p>3$ splitting completely in the normal closure of $k$ and distinguish one place $v\mid p$. Choose an integer $t\in\mathcal O_k$ by the Chinese remainder theorem, a unit at two, of valuation one at $v$, and with $16t$ neither zero nor one modulo all other places over $p$. Put $\lambda=16t$ and use
$$
                    C:\quad y^2=x(x-1)(x-\lambda).
$$
All two-torsion is rational. At two put $x=4X,\ y=8Y+4iX$. The new equation and discriminant are
$$
 Y^2+iXY=X^3-4t X^2+tX,\qquad
                         \Delta'=t^2(1-16t)^2 .
$$
Away from two the only bad primes divide $\lambda(1-\lambda)$. At each the nodal tangents are split since $i\in k$. Thus there is good reduction at two and only split multiplicative bad reduction. The Weil part at bad places has connected closure after projectivization (the split Steinberg parameter has trivial bounded Weil part). At $v$ the pole of $j$ rules out CM. Equivalently, in the dyadic representation multiplicative inertia gives a nontrivial unipotent, and irreducibility over every finite extension follows from the isogeny theorem for a non-CM elliptic curve. Thus the connected projective closure is $\mathrm{PGL}_2$.

Use the principal homomorphism to $D$ and then the pinned inclusion $g:D\hookrightarrow H$. The projective geometric parameter has trivial residual map, using the integral principal model of [A, the principal reduction][root] after the allowed coefficient extension and conjugation. More explicitly the full Tate-module image lies in $1+2M_2(\mathbf Z_2)$, hence is pro-2. Even if a different integral frame is used, a finite residual 2-group can be killed by a quadratic tower before making the comparison. At every embedding the projective root label is one, giving the regular principal direction. At the distinguished place the nonzero Deligne operator stays nonzero under both inclusions. At every other place over $p$ it is zero. If the parameter descended up to conjugacy from a proper subfield, at least two places over the same lower place would have identical monodromy status, including $v$ and another prolongation, since all these local extensions have degree one. This is impossible. Infinitely many such classes result by choosing each new $p$ away from the bad primes of all earlier curves.

These are geometric assertions. For the spectral statement take the corresponding bounded ordinary realization $r$ with the entire indicated localizations, under the pure arithmetic correspondence stipulated in [A][aux], or explicitly require that realization. This does not use an assertion of unconditional modularity of every elliptic curve over $k$. The principal image is case (i) of [A][list]. The argument below works equally for any case (i) or (ii) already having the indicated preparation and trivial residual map.

## 5. What comparison suffices

**Conditional implication.** Let $K/k$ be a tower of quadratic extensions, possibly empty. It suffices to prove just
$$
 \boxed{\qquad m_{H,K}(gr)\equiv m_{H,K}(q)\pmod 2.\qquad} \tag{P}
$$
Both entries use the split adjoint physical group over the **same** field. Under X this gives odd positive pinned count on split F₄ over $k$. Indeed the right side is odd by §2. The left count equals the F₄ count upstairs by [X, cubic comparison][fold], strict uniqueness and the individual formula as in [A, lines 91767–91812][return]. In each quadratic step that proof up to its last multiplicity-line argument computes the lower count as the trace on the upper space. An involution has trace congruent to dimension modulo two. This is sufficient at every step. It gives no equality of the counts in general.

**A concrete sufficient diagram for (P).** Use the [simultaneous integral tuple theorem of A][sticks] on just
$$
            gr\quad\longleftrightarrow\quad V_*
                 \quad\longleftrightarrow\quad q .
$$
Here $V_*$ denotes a full integral **free tuple**, not the minuscule representation or an automorphic input. On a free group mapping densely to the joint compact image include redundant generators. Map them at the middle vertex to sufficiently small exponentials of a Lie basis of $\mathfrak h$, taking other generators to one. The Zariski closure contains the logarithm directions by taking powers tending to one. Thus this vertex is full and both edges have literally equal reductions. The two sides need not have equal characteristic-zero tuples.

Here are the actual checks and qualifications for that application.

* The [word-test hypotheses][seed] concern connected semisimple image with central action trivial on $\mathfrak h$, zero Lie centralizer and a regular cocharacter. These hold by §§1–4 and [A, strict uniqueness][rig]. The more stringent [classical germ condition][germ] asks for embedding rigidity from the minuscule tests. Section 1 supplies this for the additional endpoint. No assumption that its minuscule weights are all distinct is justified. Regular powers for the slots form nonempty open tests for each fixed finite list of powers.
* The statement of [A, Proposition 123.10][poly] concerns its listed ends. For $q$ one needs its argument, not its statement verbatim. The minuscule rigidity above and adjoint centralizer remove the competing embeddings on the kernel. As at [A, lines 90063–90086][poly], equality on the kernel determines the adjoint map by normality, and any central ambiguity is detected in the faithful 27 on each coset since the kernel image is dense in $J$. Ellipticity excludes Levi supply. With the same Betti, local genericity and Hecke comparisons used there, the rest of that proof applies with the two minuscule tests, the trivial central correction, and $m=m_{H,K}(q)$ left unevaluated. The resulting polynomial for either end is
$$
       m\,\prod_{v\in S}\chi_{\rm top}(\mathcal B_{H,e_v})\,
                        X^{18d}(1+X)^{3d},\qquad d=[K:\mathbf Q].
$$
  The zero-monodromy comparison point needs no passive ramification. At a common unramified passive place the factor is $|W_H|$. At the principal multiplicative places the Deligne nilpotent is principal also in $H$ (the pinned simple orbit sums meet every simple root), giving one flag. **Divide out the exact positive Springer factors before reducing modulo two.** In particular parity of unnormalized Iwahori dimensions at a zero-monodromy place can carry no such information.
* For the [unrestricted path][connect], at good dyadic places a cyclotomic or inverse-cyclotomic line in the adjoint contradicts the pure weight-zero crystalline Frobenius eigenvalues, using the stipulated local comparison. Away from two the analogous exclusion at split multiplicative places follows from the principal Deligne strings with the local duality convention, or directly from $H^0(\mathfrak h^*(1))=0$: inertia invariants are highest vectors, with arithmetic Frobenius eigenvalues positive powers of the residue size before the extra Tate twist. Good places have weight zero. This checks the local smoothness criterion for the natural inputs.
* Assume the remaining path, slot, dimension and sufficiently late field conditions of [A][sticks], and its stated arithmetic inputs **for these two edges**. These include the passive and ordinary measured support, unrestricted coherence and local operations, and the [classical test][end] with its Artin de Rham and graph comparisons. Its conclusion identifies both classical multiplicities with the same signed normalized integer at $V_*$. Modulo two even equality of those normalized readings only modulo two suffices. The endpoint hypotheses are substantive and are not proved by this construction.

**Why a quadratic preparation is plausible here, and its precise extent.** In [A, independent cyclotomy and local preparation][field] take $p_{\rm coeff}=2$ and start after trivial residual reduction. The compact congruence image, all finite-precision tuple images with trivial reduction and every permitted additional quotient are pro-2 or finite 2-groups. Thus $D'$ is a 2-group and $D'/D^*$ is a 2-group as well. The initial cyclotomic enlargements are 2-extensions. In the displayed proof the chief-factor obstruction and disjointness steps have degree two, as does the restriction by the solvable quotient after refining its series. Trivializing the finite local images requires only local 2-extensions. Make degree and residue-degree lower bounds by unramified doublings, adjoin dyadic roots of unity by quadratic steps and use the prescribed fresh ramification to maintain disjointness. For an odd residue size $Q$, $Q^{2^a}$ tends to one 2-adically, including after taking the positive square root for $a\ge1$. The final paired step and split cyclotomic adjustment are again 2-primary. Thus all **displayed** operations work with quadratic steps when the divisibilities requested are powers of two. A fixed extra odd local divisor, if needed, can instead be built into the initial field before choosing the native curve. This argument does not cover a new requirement of unbounded odd divisibility or arbitrary auxiliary local extensions. The end hypotheses must hold along this sequence. A mixed tower would invalidate the parity argument, as the regular representation of $C_3$ shows.

## 6. Falsification tests and remaining scope

The [two-place formula][two] recovers a normalized rank from one-site changes. [Odd rank][odd] distinguishes duality from a covariant symmetry and [Anticyclotomic marking][anti] shows why an exchanged pair can leave a mixed-corner error. None of those geometric identities proves (P). Conversely this diagram has **no** rank-five Levi vertex, no three-block sign action and no comparison across a minuscule parabolic. It still faces the unrestricted classical problem identified in [Classical specialization][spec] and [Twisted inertia][inertia]. Applying the simultaneous theorem to the additional end requires its inputs there. The original five calibrations do not include it.

There is an actual obstruction to converting §2 into a direct twisted proof for $r$. On the principal fold $V$ has exactly one invariant by the principal decomposition of the 26 (or [A, strict uniqueness][rig] and $\mathfrak h=\mathfrak d+26$). On the dense C₄ comparison it has none. These dimensions persist under **every** finite extension. More strongly the returning coset for $gr$ is precisely $Z(H)\theta$ by its centralizer calculation. All three returns fix type F₄, none fixes C₄. Thus an inner adjustment cannot replace the required unknown weight at this very tuple by the classical one. This is a counterexample to that shortcut even for trivial dyadic reduction and semistable native input. The elementary trace data by themselves also permit a zero-dimensional folded space and a one-dimensional comparison space.

A minimal remaining arithmetic task for this route is the equality modulo two of the two **normalized end readings at the same full vertex** in §5, with the actual classical counts recovered at the ends. Neither unnormalized parity nor a comparison of residual pseudocharacters will do. In the language of [Tower loss][loss], the field restriction protects a single bit once obtained. It cannot create it. No all-fields transfer, unconditional F₄ occurrence or multiplicity-one conclusion follows here.

### Reproducible root and weight checks

~~~python
from itertools import product, combinations
a = (25,21,15,7)
assert len(set(a)) == 4 and min(a) > 0
assert all(sum(x*y for x,y in zip(a,s)) != 0
           for s in product((-1,1),repeat=4))
long = [(i,j,x,y) for i,j in combinations(range(4),2)
        for x,y in product((-1,1),repeat=2)]
fixed = [(i,j) for i,j,x,y in long
         if (x*(i<2)+y*(j<2)) % 2 == 0]
assert len(fixed)==8 and set(fixed)=={(0,1),(2,3)}
assert 4+24+len(fixed)==36 and 16+24+2==78-36
assert 25+7 != 21+15
~~~

[A]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex
[X]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex
[fft]: https://arxiv.org/pdf/1504.02586#page=4
[cr]: https://arxiv.org/pdf/1207.0724#page=8
[prod]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L89223-L89248
[root]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L89535-L89628
[rig]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L89429-L89483
[trace]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L119193-L119222
[class]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L122628-L122633
[fold]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L148470-L148610
[aux]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L89764-L89824
[angle]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L89951-L90021
[list]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L89307-L89332
[return]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L91767-L91812
[sticks]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L79783-L79864
[seed]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L52519-L52575
[germ]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L79485-L79532
[poly]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L90023-L90168
[connect]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L53920-L53946
[end]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L79582-L79616
[field]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L52372-L52507
[two]: https://github.com/jawest/langlands-atg/blob/8b3a30970c20b9aedd35c5304ab62e4486817dae/research/reductive-reciprocity/F4-TWO-UNRESTRICTED.md
[odd]: https://github.com/jawest/langlands-atg/blob/8b3a30970c20b9aedd35c5304ab62e4486817dae/research/reductive-reciprocity/F4-ODD-RANK.md
[anti]: https://github.com/jawest/langlands-atg/blob/8b3a30970c20b9aedd35c5304ab62e4486817dae/research/reductive-reciprocity/F4-ANTICYCLOTOMIC-MARKING.md
[spec]: https://github.com/jawest/langlands-atg/blob/8b3a30970c20b9aedd35c5304ab62e4486817dae/research/reductive-reciprocity/F4-CLASSICAL-SPECIALIZATION.md
[inertia]: https://github.com/jawest/langlands-atg/blob/8b3a30970c20b9aedd35c5304ab62e4486817dae/research/reductive-reciprocity/F4-TWISTED-INERTIA.md
[loss]: https://github.com/jawest/langlands-atg/blob/8b3a30970c20b9aedd35c5304ab62e4486817dae/research/reductive-reciprocity/F4-TOWER-LOSS.md
