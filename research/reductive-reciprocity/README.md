# Arithmetic reciprocity beyond GL(n)

**Research draft, 29 December 2026.** Working notes for split reductive groups over number fields, separate from this repository's geometric Satake and tensor-geometry projects. This note gives conditional deductions from the arithmetic GL(n) interfaces in [constantterm/gln at 9924a35](https://github.com/constantterm/gln/tree/9924a353b78b2920c20fdf585ae0e302d6206451), assuming their identification with conventional automorphic and Galois objects. It is not a Lean formalization of these deductions or a proof of general Langlands. [The independent MIT check](https://math.mit.edu/~drew/gln/) concerns the exact upstream Lean challenge, not this note.

## 30 December: reviewed results and reader's guide

- **[Inner GL rank 6–12 non-scalar Speh realization](INNER-SPEH-EISENSTEIN-465.md):** unconditional full finite WD for one named weight-two newform and every degree 3–6 of division algebra with precisely the prescribed full-index places. The independently checked Sturm congruence and Stickelberger annihilator give the adjoint Selmer and obstruction vanishings; the actual crystalline extension tower is constructed. Level 1406's characteristic-zero dimensions and numerical cohomology tests are checked, but its seed existence is still separate.
- **[Universal inner Speh local companion construction](INNER-SPEH-LOCAL-COMPANION.md):** exact graded nilpotent for every compatible inner block, all lengths and division degrees; explicit companion matrix avoids the Hessenberg inversion. A residual localization argument also removes the need for Iwasawa theory in one obstruction residue class. Local theorem, not a global realization.

- **[Principal residual Coxeter criterion, G₂/F₄/E₈](coxeter-principal-density.md):** rank-one modular residual input suffices for full connected exceptional monodromy once a characteristic-zero minimal GL companion with the specified tame inertia and polynomial comparison exists. The principal Δ seed has a predicted positive compact F₄ multiplicity but actual occurrence/interpolation are open.

- **Exceptional level raising:** [compact F₄ Coxeter congruences](f4-coxeter-level-raising-reviewed.md) give integral away-Hecke algebra maps from each exceptional type to the four cuspidal unipotent leaf spaces, with full defect precision for the union; actual local Steinberg multiplicities admit the stated quantitative matching. Specific residual localization and characteristic-zero arithmetic interpolation remain open.

- **First full conditional mathematical case: [split PGLₙ](PGL-FULL-CLOSURE.md).** All ranks and number fields, L- and C-algebraic normalization, complete semisimple–isobaric bijection with all finite WD and archimedean data, actual constituent fibres, the precise nonsemisimple `own` attachment, and the spectral/multiplicity rules. The pinned GL statements and established theorems are the inputs, not new downstream axioms. The full Lean case and the separate Selmer image classification remain open.

- **Reverse type-A ambiguity:** [exact fixed-projective central-twist quotient](REVERSE-IMPRIMITIVE-AMBIGUITY.md), with the GL self-twist criterion for admissibility and a real quaternion/norm-one-torus example where counting cyclically trivial classes alone overcounts. The split locally cyclic CM quaternion example gives the opposite strict inclusion, also with a connected dual-center enlargement. [Exact finite cycle criterion](REVERSE-AMBIGUITY-CYCLE-CRITERION.md) now computes weak ambiguity for coupled centers and restriction of scalars, with actual global/local conjugacy quotients, cyclic-Sylow vanishing, and corrected 3- and mixed-primary arithmetic examples on the fixed ambient locus. The [automorphic fibre and multiplicity theorem](REVERSE-TYPE-A-CLOSURE.md) extends the embedded orthogonality count to every actual ambient cusp twist orbit and gives a global character extension test for other GL tuples; enhanced arithmetic comparison is not asserted. [Coupled Heisenberg ghosts](COUPLED-HEISENBERG-GHOSTS.md) give actual diagonal μ₃ quotients with exact binomial residue-class multiplicity and a nonzero global character extension obstruction.
- **Outer adjoint type A:** [odd projective unitary groups](odd-projective-unitary.md) on the generic discrete Hermitian locus, with a proof of rational/adelic surjectivity and determinant-one parameter uniqueness. [Even ranks](even-projective-unitary-orientation.md) now have an explicit middle-exterior-power orientation character and the hyperbolic index-two adelic reduction; [Hyperbolic PGU₄ weak oriented reciprocity](even-projective-unitary-pgu4.md) now uses the D₃ exceptional isogeny to produce actual automorphic degree-six companions and both orientations on the irreducible locus. [Exact global generic multiplicity and local collision](even-projective-unitary-multiplicity.md): one actual globally generic class per orientation, full U₄/SO₆ companion comparison, and a dyadic elementwise-conjugate but not simultaneously conjugate example invisible to every ordinary companion. [Joint Pfaffian criterion](even-projective-unitary-joint-pfaffian.md) recovers the local determinant orientation for semisimple restriction in every even rank, including Deligne monodromy, including the dyadic collision; §5 realizes its two orientations by actual local generic tempered principal-series representations using Solleveld. Actual higher-rank automorphic orientation and unrestricted ramified PGU packet comparison remain separate.

**For the future exposition:** [Key mathematical insights](KEY-INSIGHTS.md) records the arguments that unlocked the proofs, the false shortcuts, and the exact distinction between established and still-open steps. Keep it current as substantive milestones land.

The following notes distinguish the classical interpretation of the pinned GL inputs, named transfer and packet results, and independently checked finite Lean pieces. They are separate scoped results, not a completed general correspondence.

- **GSp₄:** [six elliptic types](gsp4-six-types-integration.md), [discrete semisimple packets](split-gsp4-discrete-geometric-packets.md), [CAP Kummer comparison](split-gsp4-cap-kummer.md), [HPS fibre](hps-kummer-fibre.md), [Soudry and principal](gsp4-soudry-principal.md), [regular CM fibre](gsp4-soudry-extension-fibre.md), [cyclotomic extension](SOUDRY-CYCLOTOMIC-ADDENDUM.md).
- **G₂:** [generic support table](split-g2-quadratic-lines.md), [22 short-root CAP cusps](g2-short-root/g2-short-root-overview.md) ([three-page PDF](g2-short-root/g2-short-root-overview.pdf)).
- **SLₙ:** [prime-power projective families](split-sl-prime-power.md), [checked sharp finite lifting theorem](../../lean/reductive-reciprocity/SHARP_MINIMUM.md).
- **SO₄ and SO₆:** [nonsplit SO₄ multiplicity](SO4-NONSPLIT-MULTIPLICITY.md), [minimum joint image](SO4-NONSPLIT-MINIMUM.md), [split SO₆ collision](SO6-ALL-PLACE-COLLISION.md).
- **GSpin:** [complete weak nonsquare generic image](even-gspin-nonsquare-weak.md) (both directions modulo standard-transfer fibres, not individual uniqueness), [odd generic arithmetic comparison](odd-gspin-arithmetic.md), [quadratic rank-eight example](quadratic-gspin8-six-plus-two.md), [all even dimensions ≥8](quadratic-even-gspin-monomial.md), [two-class nonzero-monodromy criterion](even-gspin-nonsquare-monodromy.md), [supplement](quadratic-even-gspin-addendum.md).
- **Unitary:** [anti-tempered enhanced locus](unitary-arthur-strings.md), [mixed Arthur examples](unitary-mixed-arthur.md), [three- and four-length blocks](unitary-lengths.md), [arbitrary lengths](unitary-arbitrary-length-refereed.md), [compact global fibres](COMPACT-UNITARY-ALL-LENGTHS.md), [three-row local calculation](unitary-three-row-reviewed.md).

## 1. First target: split GSp4, absolutely irreducible spin parameter

**Conditional theorem.** Let F be a number field, fix an isomorphism of coefficient fields, and let r be a continuous, finitely ramified, de Rham, absolutely irreducible four-dimensional ℓ-adic representation of its absolute Galois group. Suppose r admits a nondegenerate alternating pairing valued in a specified geometric character μ. Assume classical GL(1), GL(4) and GL(6) reciprocity in geometric-Frobenius normalization as well as the conventional exterior-square transfer and its common-central-exponent behavior. Then there is a unique globally generic cuspidal representation of split GSp4 whose spin transfer realizes r and whose central character corresponds to μ. The statement permits a common norm twist to unitarize and then untwist. This conclusion is about the generic member, not all members of a packet.

**Proof.** Let Π and χ be the GL(4) and GL(1) partners of r and μ. The alternating contraction gives an equivariant surjection from the exterior square of r to μ; indeed the symplectic bivector gives a splitting in characteristic zero. Apply GL(6) reciprocity to the semisimplification of that square. At unramified places its roots are the pairwise products of the four roots of r. The exterior-square automorphic lift has exactly those roots; strong multiplicity one identifies it with the GL(6) partner. Consequently its isobaric decomposition contains χ (use the direct-sum match and uniqueness for the complement). Equivalently one can use the repository's [exterior-square compatibility](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/Lifts/Statement.lean#L69-L74) and [subquotient comparison](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/Transfers/Statement.lean#L57-L65). Its separate [square-sign criterion](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/Transfers/Statement.lean#L44-L49) sees the same form but takes both square lifts as data; it is not needed for this GL(1)/GL(4)/GL(6) route.

Write ν for the idèlic norm. If Π unitarizes by ν^a on the determinant, use χν^(2a) for the multiplier; det(r)=μ² and the corresponding central-character identity ensure that this character is unitary. The degree-two exterior-square twist cancels the multiplier twist. The exterior-square lift of the unitary Π is unitary isobaric under the stated common-exponent hypothesis; this is a condition on every constituent, not just its total central character. The [upstream lift clause](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/Lifts/Statement.lean#L34-L36) asserts this behavior. After division by the unitary multiplier, the partial twisted exterior-square L-function is the incomplete Dedekind zeta function times the partial standard L-functions of the remaining unitary cuspidal constituents. The latter cannot cancel the pole at 1, by the [GL Rankin–Selberg nonvanishing theorem](https://www.math.columbia.edu/~hj/On%20Euler%20products%20II.pdf). Thus the pole is a deduction, not a separate hypothesis. [Gan–Takeda, Theorem 12.1](https://annals.math.princeton.edu/2011/173-3/p12) gives existence and uniqueness on the globally generic spectrum, and strong spin transfer. Untwist by the norm on the similitude to recover χ. This does not require a square root of χ.

**Normalization control.** The spin representation of the split dual group is its four-dimensional defining inclusion, not its five-dimensional standard representation. The exterior square twisted by the inverse similitude is the sum of a trivial line and that five-dimensional representation. Under the convention A_L=A_C ν^((1−n)/2), passing from the L-algebraic GL(4) form to the C-algebraic form scales the spin representation by ν^(3/2) and hence its multiplier by ν^3. A standalone GL(1) C/L conversion has no shift. The exterior square of the C-normalized GL(4) form differs from the C-normalized GL(6) lift by an extra ν^(1/2). See [Buzzard–Gee](https://arxiv.org/abs/1009.0785) for the distinction.

**Negative control.** The irreducible four-dimensional augmentation representation of A5 has determinant one and a symmetric invariant form, but no alternating invariant form, by Schur's lemma. Self-duality and determinant compatibility do not prove the correct sign. Also, the same spin object 1² ⊕ η² for a quadratic character η permits alternating forms with similitudes 1 and η. Keep the specified multiplier rather than infer it from the determinant.

## 2. Full finite-place parameters, conditional on the WD comparison

If the full GL(4) Weil–Deligne comparison holds at a finite place (including its nilpotent operator) and the WD construction transports the symplectic pairing with its multiplier, the GSp4 parameter matches at that place. [Gan–Takeda, Lemma 6.1 and Theorem 12.1](https://arxiv.org/abs/0706.0952) give injectivity for spin plus similitude and all-place equality for the generic automorphic transfer.

There is a direct linear-algebra check that retains monodromy. On the common WD space, write the two alternating forms as B and B'(x,y)=B(Ax,y). The invertible A is self-adjoint for B and commutes with the Weil action (same similitude) and with N (both forms make N skew-adjoint). Over an algebraically closed field of characteristic zero, choose a polynomial square root S of A by interpolation on its generalized eigenspaces. Then S still commutes with the full WD pair and B(Sx,Sy)=B'(x,y). This upgrades a spin intertwiner to a symplectic one without ignoring N. The outstanding arithmetic check is pairing compatibility for the chosen WD functor, especially above ℓ, and agreement of the normalized local character. This argument determines the parameter, not its enhancement.

## 3. Packet question and the next groups

[The F₄ orthogonal shadow](f4-orthogonal-shadow.md) derives conditional symmetric-square and symmetric-cube poles and descent to split SO₂₆, and identifies the missing descent to F₄ itself.

[Inner forms of odd special orthogonal groups](inner-odd-orthogonal.md): regular generic reciprocal parameters over totally real fields, actual packet selection on all inner forms, and all-finite WD comparison including nonsplit places under strong GL. The compact SO₇ example distinguishes local relevance from global occurrence.

[Split symplectic groups](split-symplectic.md): conditional generic descent from irreducible determinant-one orthogonal GL(2n+1) parameters over arbitrary number fields. This is a different transfer from the GSp₄ spin comparison.

[Continuation: conditional descent for odd and even GSpin](gspin-descent.md). The odd result extends generic existence to all split odd GSpin ranks under the indicated GL hypotheses. In even rank, a four-dimensional example shows why the standard transfer and multiplier cannot recover orientation.

For two distinct absolutely irreducible rank-two Galois summands of equal determinant, their determinant pairings give a direct-sum symplectic form. If normalized GL(2) reciprocity produces distinct cuspidal partners with the same central character, the established Yoshida packet machinery applies. The global selection rule matters: in the tempered Yoshida case, an even number of nongeneric local choices (including at infinity) is required. This follows from the global component-character condition in [Gee–Taïbi](https://arxiv.org/abs/1807.03988), §§6–7. This does not address repeated summands, CAP cases, or mixed symmetric and alternating blocks.

Next milestones:

1. Check the exact upstream common-exponent and exterior-square interfaces against conventional transfer; record the minimal ranked dependency for the pole argument and give a finite-place normalization example.
2. Check tensor compatibility of the specific WD implementation and separate all-place parameter comparison from the global multiplicity assertions used to select a member.
3. Test the same strategy for split odd GSpin using [Hundley–Sayag descent](https://arxiv.org/abs/1110.6788): the symplectic type condition is similar, but the descent and local assertions must be checked at the right rank. For even GSpin, test the symmetric-square condition, discriminant and outer-automorphism ambiguity separately. Neither step supplies the tensor data or automorphic descent needed for arbitrary exceptional groups.

[Inner forms of GL with discrete split transfer](inner-gl-speh.md): the residual Speh extension of [the cuspidal split-transfer case](inner-gl.md), with separate tests for transfer and full intrinsic Weil–Deligne equality.

[Non-scalar inner Speh monodromy realization](INNER-SPEH-NONSCALAR-REALIZATION.md): mixed quaternion theorem under exact seed/Selmer hypotheses and unconditional degree-three elliptic families at coefficients 5 and 7, with seven independent arithmetic examples and full finite local WD. General non-scalar realization remains open.

[Induced Jacquet–Langlands for products of Speh blocks](inner-gl-induced-speh.md): common-twist compatible products, exact subquotient uniqueness criterion, and an additive monodromy discrepancy even for overlapping strings.

[Conditional all-place standard reciprocity for split G₂](split-g2-all-places.md): integral generic locus with absolutely irreducible standard parameter and cuspidal GL₇ transfer, including singular infinite places and finite monodromy. See also [the near-equivalence note](split-g2.md).

[Split and quadratic quasi-split even orthogonal groups](quasi-split-even-orthogonal.md): conditional two-way generic reciprocity modulo one rational outer involution with a fixed Whittaker datum, and finite-place WD comparison in that quotient. This does not establish oriented reciprocity.

[Unitary groups on the pure-inner generic discrete locus](pure-inner-unitary.md): arithmetic parametrization, local enhancement completion criterion and compact U(4) nonoccurrence despite local relevance everywhere. Extends the [quasi-split case](quasi-split-unitary.md).

[Compact-at-infinity F₄: geometric parameters for Shan’s theta lifts](compact-f4-theta-parameter.md). This related example realizes a reducible, proper-image family, separate from split generic F₄ and its open automorphic descent.

[Split E₇ minuscule recognition](split-e7-recognition.md): a rank-seven Galois-side result, its prior-work dependencies and an explicit disconnected counterexample. Separately, [seven elliptic forms](split-e7-seven-forms.md) gives a reviewed conditional level-one endoscopic occurrence family, with exact finite Satake classes and a Whittaker-generic discrete series at infinity under the prescribed normalization. This is not dense E₇ descent.

[Finite GL companion criterion for cuspidality](finite-gl-cuspidality.md): a proper constant term forces a signed cancellation among global Hecke twists of finitely many GL companions. This gives an obstruction in split and nonsplit settings, not an existence theorem.

[Finite companion criterion for F₄ recognition](f4-finite-companions.md): simultaneous degree-26, 52, 273, 324 and 2652 data with stated multiplicity tests give a Galois reduction, even for finite image. Automorphic existence is not part of this deduction.

[Split SLₙ for geometric projective parameters admitting irreducible geometric lifts](split-sl.md): conditional correspondence with embedded cuspidal restriction packets. This is distinct from [split PGLₙ on the determinant-one locus](split-pgl.md).

[Ordered SO₄ endoscopy for split G₂](split-g2-so4-endoscopy.md): conditional all-place compatibility for two globally generic lifts on the 3+4 standard-support locus. The exterior-cube pole has exact order two on this family; a simple pole alone does not give exceptional descent.

[Classical norm-one torus reconstruction ambiguity](norm-one-torus.md): an explicit pair of globally distinct but everywhere locally conjugate parameters with isomorphic GL comparisons. The finite cocycle identities have a standalone Lean audit.

[Split F₄ Whittaker kernel and sharp Poincaré obstruction](f4-whittaker-poincare.md): exact local construction and Euler factors, sharp height cutoffs and finite global interpolation, but no ordinary summation at the intended Hecke eigenvalue and no global automorphic realization.

[Split F₄ height-Mellin regularization](f4-height-mellin.md): automorphic L² continuation beyond the absolute summation line, a scalar natural boundary and a separate spherical Borel obstruction. These rule out a particular extraction method, not automorphic existence by other methods.

[Cyclic potential liftability for split SLₙ](split-sl-cyclic.md): extends the [geometric-linear-lift locus](split-sl.md) to cyclic potential lifts, conditional on GL reciprocity, with a mixed-parity example and a separate density-one versus all-finite comparison.

[Tempered Yoshida packets for GSp₄](gsp4-yoshida.md): distinct equal-determinant pairs give conditional arithmetic packets with an exact even-parity rule, including coincident square-integrable local inputs. This separate result uses almost-everywhere arithmetic comparison, not finite-place pairing transport.

[Split SL₄ projective reconstruction ambiguity](split-sl4-projective-ambiguity.md): 28 globally distinct, projectively irreducible parameters agree everywhere locally and on every individual GL transfer. Six fixed commutator signs are sharp within this family, with a standalone finite Lean audit.

[Odd GSpin generic uniqueness beyond square multipliers](odd-gspin-nonsquare.md): exact local support parity, a nonsquare GSpin₇ Artin example and the remaining residual supercuspidal boundary.

[Nongeneric unitary examples](unitary-nongeneric-examples.md): a quasi-split U(2,2) simple Arthur label occurs both residually and cuspidally; an anisotropic U₂ example separates ordinary monodromy from the Arthur specialization.

[Regular level-one split F₄ realization from PGSp₈](split-f4-endoscopic-existence.md): conditional on ordinary discrete stabilization and the stated transfers, Spin₉ endoscopy gives exact finite Satake classes and cuspidal occurrence. Includes a nonempty weight family and an explicit four-eigenform source. The [real-generic supplement](split-f4-real-generic.md) selects a Whittaker-generic member at infinity with the same exact finite sequence, under additional stabilization and transfer inputs. It does not prove global genericity.

[Long-root A₂ family for split G₂](split-g2-long-root-a2.md): the direct split E₆ theta construction gives generic cuspidal occurrence with full finite standard parameters. A separate conditional Siegel constant-term comparison covers arbitrary generic representatives of this family and gives all-place uniqueness under the stated integral assumptions.

[Repeated-adjoint family for split G₂](split-g2-repeated-adjoint.md): direct split E₆ theta existence and full finite localization for 1+Ad(π)+Ad(π), including nonzero monodromy.

[Odd GSpin depth-zero supercuspidals](odd-gspin-depth-zero.md): defining transfer is injective for fixed multiplier in odd residue characteristic, without requiring a square root of that multiplier.

[Odd GSpin reverse depth zero](odd-gspin-reverse-depth.md): at odd primes a tame defining transfer forces a generic supercuspidal to have depth zero, using forward congruence of transfers at auxiliary coefficient prime 2.

[Odd GSpin finite automorphic defining parameters](odd-gspin-local-wd.md): tempered-core cancellation and Deligne-block inversion give full finite-place automorphic comparison under the named transfer input, independently of the nonsquare generic uniqueness criterion.

[Regular level-one split E₈ realization](split-e8-endoscopic-existence.md): a conditional construction through half-spin endoscopy, with exact finite classes supplied by eight elliptic forms.

[Square-multiplier GSpin₆ and GSpin₈](even-gspin-square.md): a conditional two-way correspondence modulo one rational outer involution, with an exact transported finite comparison under strong GL inputs.
