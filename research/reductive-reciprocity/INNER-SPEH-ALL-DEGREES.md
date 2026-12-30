# One mod-3 seed for inner Speh realizations in every degree

**Independent audit:** [D₄ mod-3 seed and every-degree tower](INNER-SPEH-ALL-DEGREES-AUDIT.md) confirms the unconditional theorem and supplies a separate exact replay through degree 200. Wording corrections incorporated; no theorem change.

**Status:** reviewed mathematical theorem on a fixed explicit arithmetic family, using established two-dimensional prescribed-lift and modularity theorems, not gln. No end-to-end Lean verification. This completes the unbounded-degree direction of the [review-branch manuscript](https://github.com/jawest/langlands-atg/blob/e5e2398ed57df1b623279bddf164eb832c92d792/research/reductive-reciprocity/INNER-SPEH-MONODROMY-REALIZATION.md). We give a simpler existence proof for the seed directly from an explicit residual Artin extension: there is no need to identify a CM form by a finite list of traces or to assume a particular characteristic-zero local deformation ring is formally smooth.

## 1. The result

Let \(S=\{2,3,5,17\}\). There exists a single normalized weight-two newform \(f\) of level \(10880=128\cdot5\cdot17\), character \(\psi=(8/\cdot)\), with coefficient prime \(\lambda\mid3\), Steinberg at 5 and 17, supercuspidal at 2 and crystalline at 3. Let \(R_0\) be its two-dimensional geometric modular representation, \(\pi_0=\pi_f^\vee\) the contragredient unitary cusp in the geometric-Frobenius convention of [the level-465 theorem](INNER-SPEH-EISENSTEIN-465.md#1-main-result-and-normalization).

For **every integer \(k\ge3\)** and every central division algebra \(D/\mathbf Q\) of degree \(k\), split away from 5 and 17 (and at infinity), with full local division index \(k\) at both, there is an essentially cuspidal representation \(\pi'_k\) on \(\mathrm{GL}_2(D)\) whose extended split transfer is
\[
 \operatorname{MW}(\pi_0,k)\nu^{k/2}.
\]
There is a genuine continuous geometric representation \(\widetilde R_k\) of dimension \(2k\), unramified outside \(S\) and crystalline at 3, with semisimplification
\[
 \widetilde R_k^{\mathrm{ss}}=\bigoplus_{j=0}^{k-1}R_0\epsilon_3^j ,
\]
whose Frobenius-semisimplified ordinary finite Weil–Deligne parameter agrees with the **intrinsic** inner parameter of \(\pi'_k\) at every finite place. At each nonsplit prime the original length-two block tensored across the Speh string is replaced by two length-\(k\) chains with norm centers \((k-2)/2,k/2\) relative to the original Weil type, retaining the full changed monodromy. The coefficient field may grow with \(k\). This is an unbounded family of actual nonsemisimple realizations on a fixed pair of ramified places, not a claim that every inner Speh parameter is realizable or that the extension classes are unique.

## 2. Explicit residual representation and local lifts

Let \(\beta^2=1+\sqrt3\), \(u=\sqrt{-2}\), and let \(M=\mathbf Q(\beta,u)\). It is the splitting field of \(X^4-2X^2-2\), with roots \(\pm\beta,\pm u/\beta\). It has degree eight: \(\mathbf Q(\beta)\) has degree four (the norm of \(1+\sqrt3\) is \(-2\), not a square), and is real, whereas \(u\) is imaginary. The automorphisms
\[
 r:\beta\mapsto u/\beta,\ u\mapsto-u,\qquad
 s:\beta\mapsto\beta,\ u\mapsto-u
\]
have orders four and two, respectively, and \(srs=r^{-1}\). Thus the Galois group is the dihedral group of order eight. Its three quadratic subfields are
\[
 K_1=\mathbf Q(\sqrt3),\quad K_2=\mathbf Q(\sqrt{-2}),\quad
 K_3=\mathbf Q(\sqrt{-6}).
\]
In these conventions \(K_3\) is the fixed field of the rotation subgroup. Define \(\bar R\) by the usual two-dimensional representation over \(\mathbf F_3\), taking the rotation to \(\begin{pmatrix}0&-1\\1&0\end{pmatrix}\) and the reflection to \(\operatorname{diag}(1,-1)\). It is absolutely irreducible: over the algebraic closure the two distinct rotation eigenspaces are exchanged by the reflection. Its determinant is the quadratic character \((-24/\cdot)=\psi\bar\epsilon_3\), and it is odd. It stays absolutely irreducible over \(\mathbf Q(\zeta_3)\) since that quadratic field is not among the three quadratic subfields. The polynomial discriminant is \(-2^9\cdot3^2\), so the residual representation is unramified away from 2 and 3.

Here are actual local lifts for the fixed determinant \(\psi\epsilon_3\), sufficient to invoke a primary prescribed-lift theorem.

* **At 2:** The three quadratic subfields give ramified extensions of \(\mathbf Q_2\): their quadratic squareclasses are not the unramified squareclass 5 or the trivial one. Consequently wild inertia surjects onto the entire dihedral group, by the Frattini quotient and because the quotient by wild inertia has no nontrivial tame 2-part. Lift the given dihedral matrices to characteristic zero; multiply by the unramified square root of \(\epsilon_3/\bar\epsilon_3^{\mathrm{Teich}}\) (a pro-3 character), to get determinant \(\psi\epsilon_3\). This lift is potentially unramified with irreducible wild restriction. Its Artin conductor exponent at 2 is seven: the quartic permutation module is \(1+\eta_1+R\), where \(\eta_1\) corresponds to the quadratic subfield inside \(\mathbf Q(\beta)\), namely \(K_1\). The polynomial is Eisenstein at 2, so the local discriminant exponent of the quartic field is nine, and the quadratic character's conductor exponent is two. The conductor-discriminant formula gives \(9-2=7\). The scalar twist is unramified. Prescribe this precise inertial type, with zero monodromy.
* **At 3:** The root \(u\in\mathbf Q_3\) exists by Hensel, and \(1+\sqrt3\) is a square in \(\mathbf Q_3(\sqrt3)\) by the same criterion on the uniformizer. Thus \(M_3=\mathbf Q_3(\sqrt3)\) and the residual restriction is \(1\oplus\psi\bar\epsilon_3\). Choose an unramified character \(\chi\) with value \(1+3\) on arithmetic Frobenius. The direct sum \(\chi\oplus\psi\epsilon_3\chi^{-1}\) is ordinary crystalline of weight two with trivial inertial type and correct residual representation and determinant. Its unramified character has infinite order, making it definite crystalline-ordinary (not potentially of cyclotomic-extension type).
* **At 5 and 17:** Their Legendre signs on \((K_1,K_2,K_3)\) are \((-1,-1,+1)\) and \((-1,+1,-1)\), respectively. Frobenius thus has eigenvalues \(\pm i\) at 5 and \(\pm1\) at 17 over \(\mathbf F_9\). Each ratio is \(q\equiv-1\bmod3\). Choose an unramified character \(\vartheta\) with \(\vartheta^2=\psi\), lifting the chosen lower eigenvalue. Twist the nontrivial Kummer extension of \(1\) by \(\epsilon_3\) attached to the uniformizer, with cocycle multiplied by 3, by \(\vartheta\). This is a lift of the unramified split residual representation, with determinant \(\psi\epsilon_3\), trivial inertial **type** and nonzero tame monodromy. It is definite special (type C).

Apply [Snowden, *On two dimensional weight two odd representations of totally real fields*, Theorem 7.2.1 and §7.1–2](https://arxiv.org/pdf/0905.4266#page=21) to this locally solvable lifting problem. Its residual conditions (A1) and (A2) are satisfied: the restriction to the cyclotomic quadratic extension is absolutely irreducible, and the exceptional \(p=5\) hypothesis is irrelevant. The conditions prescribe determinant, ramification set, definite type and inertial type at each place. In particular the local type at 3 is crystalline-ordinary, at 5 and 17 genuinely special, and at 2 the prescribed supercuspidal type with conductor seven. This yields a weight-two \(3\)-adic geometric lift \(R_0\), with exactly these finite local types.

For modularity use Serre's modularity theorem (Khare–Wintenberger, Kisin) for the odd absolutely irreducible residual representation, then [Hu–Paškūnas, Theorem 4.7](https://arxiv.org/pdf/1803.07451#page=15) over \(\mathbf Q\), which applies at 3 with the residual cyclotomic irreducibility and our distinct Hodge–Tate weights. A resulting modular form up to twist can be taken to have weight two and the prescribed character: the Hodge spread is one, and the twisting character is geometric of Hodge weight zero, hence finite order over \(\mathbf Q\) by class field theory. More explicitly the character is a one-dimensional subrepresentation of the tensor of the two geometric representations and so is de Rham; translating both Hodge weights forces weight zero. Absorb it into the modular form and use the determinant. Local-global compatibility now gives the level \(2^7\cdot5\cdot17\) and the stated local parameters. The existence argument never uses an unproved description of the local Barsotti–Tate ring or a finite-prime test for equality of residual CM systems. Alternatively the same four local choices can be placed in the exact framework of [Emerton–Gee–Pan–Zhu, Theorem 1.1.1](https://arxiv.org/pdf/2606.25485v2#page=2) using their prescribed components.

## 3. Four-dimensional residual cohomology and all twists

Put \(W=\operatorname{Ad}^0 R_0\). On any stable lattice the residual adjoint decomposes as the sum of the three distinct nontrivial quadratic characters \(\eta_i\) of the dihedral abelianization. (This follows from conjugation on the trace-zero matrices; the residual representation itself is absolutely irreducible.) Since \(\omega=\bar\epsilon_3\) has order two, **all** residual duals \(\bar W(1-2j)\) are the same module
\[
 M_1=\eta_1\omega\oplus\eta_2\omega\oplus\eta_3\omega
     =(-4/\cdot)\oplus(24/\cdot)\oplus(8/\cdot).
\]
The first and third summands are nontrivial unramified at 3 and the second is ramified there, so \(H^0(\mathbf Q_3,M_1)=0\).

The relevant restriction of \(H^1(G_{\mathbf Q,S},M_1)\) to \(\mathbf Q_3\) is injective. Work over the quadratic field \(K_i\): inflation–restriction at the index two and Kummer theory identify each character's global cohomology with the corresponding anti-invariant \(S\)-unit and class-group eigenspace modulo cubes. The class numbers are \(1,1,2\), respectively (the real quadratic via the Minkowski bound, the imaginary fields by their two reduced-form enumerations), so there is no class-group 3-part. Each ramified or inert place contributes no anti-invariant divisor. The split places and unit contributions give the following explicit bases.

| Field | Anti-invariant basis modulo cubes | Certificate of local independence at 3 |
|---|---|---|
| \(K_1\) | \(2+\sqrt3\) | With uniformizer \(\sqrt3\), its linear coefficient mod the square of the uniformizer is nonzero; that of any cube is zero. |
| \(K_2\) | \((1+\sqrt{-2})/(1-\sqrt{-2}),\ (3+2\sqrt{-2})/(3-2\sqrt{-2})\) | At the place with \(\sqrt{-2}=5\bmod9\), the first valuation is 1 and the second is a unit congruent to 2 mod 9, not a cube. |
| \(K_3\) | \((1+2\sqrt{-6})/(1-2\sqrt{-6})\) | With uniformizer \(\sqrt{-6}\), the unit is \(1+\sqrt{-6}\bmod(\sqrt{-6})^2\); again the coefficient excludes cubes. |

For \(K_1\) the fundamental unit is \(2+\sqrt3\), and 5 and 17 are inert. In \(K_2\), 3 and 17 split with the indicated generators of norm 3 and 17; 5 is inert. In \(K_3\), 5 splits and 17 is inert, and \(1+2\sqrt{-6}\) has norm \(25\), giving nonzero opposite valuations of magnitude two, which suffices modulo three. At the coefficient places in the ramified fields, cubing in the quotient \(\mathcal O/(\pi^2)\) kills the linear term because the characteristic is 3. The \(K_2\) unit calculation uses the cubic unit classes in \(\mathbf Q_3\), where a cube unit is \(\pm1\bmod9\). The valuation and unit tests are independent. All these checks concern Kummer classes in \(K_i\) itself, so no unproved descent through a higher cyclotomic tower is needed. They prove the localization injection on the full four-dimensional residual cohomology.

Now apply the direct lattice/cohomology argument in [the companion construction §3](INNER-SPEH-LOCAL-COMPANION.md#3-a-simpler-global-cohomological-observation). For **every** \(m=2j\ge4\) the residual Tate dual is \(M_1\); the integral localization kernel at 3 is zero by residual injectivity, local \(H^1\)-torsion-freeness and Nakayama. After inverting 3 the global Tate dual has no class trivial at all local places. At 3 its invariants vanish by the same residual test. At 2, 5 and 17, purity and the Weil weights of a rank-two seed with Deligne length at most two imply \(H^0(\mathbf Q_v,W(1-m))=0\) for \(m\ge4\). By local duality and Poitou–Tate this proves
\[
 H^2(G_{\mathbf Q,S},W(2j))=0\quad\text{for all }j\ge2.
\]
For \(j=1\), \(W(-1)\) at 3 has no negative filtration jumps and no invariants, so \(H^1_f(\mathbf Q_3,W(-1))=0\) by the Bloch–Kato dimension formula. The same integral localization injection gives \(H^1_f(\mathbf Q,W(-1))=0\). We have proved the two required cohomological assertions simultaneously without regular primes of arbitrarily large size, Iwasawa control, or any conjectural vanishing of noncritical adjoint Selmer groups.

## 4. End of proof

Use Kummer \(5\cdot17=85\) and the rank-two even determinant-one polynomial corrections of [the level-465 proof §4](INNER-SPEH-EISENSTEIN-465.md#4-the-genuine-all-finite-place-geometric-realization), with the same successive lifting argument through the desired \(k\) as in [the level-1406 theorem](INNER-SPEH-EISENSTEIN-1406.md#2-the-global-arithmetic-consequence). The first correction is attained globally by the vanishing dual finite Selmer group; at all later even slots the obstruction groups have just been proved zero. At 2, because the seed is supercuspidal and pure with zero Deligne nilpotent, the local correction \(H^1\) groups vanish and the scalar Kummer class is unramified. At 5 and 17 the higher correction classes are uniquely locked to the prescribed local correction up to gauge by purity/local duality and the rank-two Weil weight calculation. At 3 the scalar Kummer representation is crystalline since 85 is a unit. The first correction is crystalline by its imposed finite condition, and the induction on polynomial length uses the two already crystalline quotient/subspace objects, exact Bloch–Kato finite gluing, and all \(H^1(\operatorname{End}(R_0)(n-1))\) finite for \(n\ge5\) by Hodge spread one. This proves crystallinity at every further length.

The automorphic existence and precise centers follow exactly from the extended Jacquet–Langlands compatibility test and least compatible Speh length in [Badulescu–Renard](https://arxiv.org/pdf/0905.4143#page=44) and [formula (6)](inner-gl-speh.md#31-finite-places). Each \(k\) has an actual global representation with the stated local properties. No inverse limit or uniform bound on coefficient fields was assumed. \(\square\)

The finite replay `node checks/check_inner_speh_d4.js` checks the quadratic splitting patterns, adjoint characters, class-number forms and elementary local cube tests. It supplements the analytic and cohomological proof; it is not a formalization of Snowden's or the modularity theorems.

An independent audit of the seed, every-twist vanishing and all-degree tower, with a stronger replay, is [INNER-SPEH-ALL-DEGREES-AUDIT.md](INNER-SPEH-ALL-DEGREES-AUDIT.md) (verdict: valid; minor wording corrections in its §5).
