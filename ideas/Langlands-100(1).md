# One hundred problems and constructions

**Langlands, arithmetic tensor geometry and the arithmetic of L-functions**  
Research agenda · 27 December 2026

[Ranked table](#ranked) · [Langlands background](#frontier) · [Recent number theory](#recent) · [Grothendieck’s method](#method) · [Worked notes](#triangle) · [Sources](#sources)

**Jump to ranks**  
[01–10](#r1) · [11–20](#r11) · [21–30](#r21) · [31–40](#r31) · [41–50](#r41) · [51–60](#r51) · [61–70](#r61) · [71–80](#r71) · [81–90](#r81) · [91–100](#r91)

I would start where a successful theorem has discarded information. A norm forgets a phase. A trace forgets an extension. An Euler characteristic on a forest never sees a cycle. In each case we can ask exactly which additional operation would recover what was lost. That question gives a more useful first project than a general appeal to unify the theories.

## Five places to start

[#01](#idea1) Cyclic Riemann–Roch  
The most promising new theory. Three axes are enough to distinguish a formula based only on pairwise energies from one sensitive to composition. Note I gives a sharp numerical target.

[#02](#idea2) Local monodromy  
The cleanest link to Thorne’s programme. A sequence of elementary probes detects the missing Jordan partition. The difficult step is to realise those probes geometrically without assuming compatibility.

[#03](#idea3) The middle orbit  
The best direct continuation of geometric Langlands. Construct a functor on the automorphic side and compare its action on extensions. Move from GL₃ to a disconnected centraliser if the type A case is formal.

[#04](#idea4) Equivariant BSD  
The clearest classical target after the Christmas release. A single congruence in a cyclic group ring illustrates what is lost by characterwise evaluation. Note II gives the calculation.

[#05](#idea5) The binary square  
The best small problem in arithmetic tensor geometry. Try a construction using copies of one tensor, or prove a precise obstruction to a proposed class of constructions.

> The ranked table contains **55 theory proposals** and **45 problem-solving opportunities**. The latter include classical conjectures, explicit cases and recent questions. Rank reflects my judgement of mathematical leverage, a first result one could recognise, and how much a failed attempt could teach. Neighbouring ranks are approximate. No rank is a probability of success.

<a id="frontier"></a>

## What changed the choice of problems

### From eigenvalues to categories and back

Vincent Lafforgue used multiple modifications of bundles on curves over finite fields to organise cuspidal automorphic functions by global parameters. Yun and Zhang related intersections on shtuka spaces to higher derivatives. Fargues and Scholze constructed a geometric setting for local parameters, subsequently extended motivically by Scholze. These are three distinct ways to retain operations before passing to functions. [VL] [YZ] [FS] [MI]

The five-paper geometric Langlands series established the unramified equivalence in its characteristic-zero setting. The 2025 positive-characteristic result covers a union of components. OpenAI’s October catalogue claims more under specified hypotheses. The December paper of Gaitsgory, Lafforgue and Raskin proves unramified Arthur–Ramanujan over function fields and distinguishes its irreducibility and multiplicity conclusions from the finite-level manuscripts. Its §§0.4 and 0.7 directly motivate [#03](#idea3), [#09](#idea9), [#12](#idea12), [#19](#idea19), [#27](#idea27) and [#70](#idea70). [GL] [GC] [OI] [AR]

### Why Newton and Thorne matter here

Newton and Thorne established symmetric-power liftings for holomorphic forms and for regular Hilbert forms. Clozel, Newton and Thorne treated totally real base change for the stated holomorphic forms. Boxer, Calegari, Gee, Newton and Thorne used potential automorphy to obtain Ramanujan and Sato–Tate in their parallel-weight CM setting. A lift after extending the field need not descend to the original field. This distinction drives [#25](#idea25) and [#52](#idea52). [N2] [NT] [BA] [BC]

In July 2026 A’Campo, Hevesi, Thorne and Whitmore proved local–global compatibility at p up to semisimplification in their CM setting, and rational adjoint Selmer vanishing under image and purity hypotheses. Thorne’s August work uses deep congruences for new cases of Fontaine–Mazur. These distinctions between semisimple and full data, and between rational and integral coefficients, motivate [#02](#idea2), [#08](#idea8), [#16](#idea16), [#24](#idea24) and [#38](#idea38). [CM] [CS] [FM]

### Where arithmetic tensor geometry enters

A shared d-valued label placed at several planar points has cost ½ × perimeter of their convex hull × log d. A two-point wire costs its length times log d. The arithmetic content is the control of simultaneous approximation at different places, including a real error and a divisible error under a denominator condition. The simultaneous form chooses one geometric functional and one law per prime for all integral tensors and positive scales. Eto separates several versions of this assertion. [TE] [AD] [ET]

> A Hecke tensor product by itself supplies neither a planar placement nor integral norms. Rows [#07](#idea7), [#22](#idea22), [#33](#idea33) and [#34](#idea34) ask whether choices descend through the operations that a genuine comparison would have to respect.

<a id="recent"></a>

## What the RH results leave to do

The dates below refer to public releases or manuscript editions. “Rechecked” means an independent report describes checks against the stated formal target. I did not rerun those builds. The source’s precise definitions and hypotheses still matter.

### August to October · Estimates that remain useful

Anthropic announced a 67.2% lower bound on the proportion of zeta zeros on the line. Lamzouri obtained more than 67.25% both simple and on the line. The location question changed in November, while multiplicity and spacing survived as distinct questions. The October large-value work of de Faveri and Pandey and December work of Wang also illustrate the distance from zero location to a moment asymptotic. [AN] [LA] [ZM] [WG]

### November to mid-December · Different routes to RH

Andrew Sutherland reports independent checks of the Alpöge–Claude Dirichlet GRH proof announced on 20 November and the December Alpöge–Anonymous–Claude collection, including Artin holomorphy. Axiom Math pursued theta-lift determinants over totally real fields. OpenAI’s family 384 covers Dedekind zeta functions and finite-order Hecke characters. For Artin functions its formal statement controls zeros and poles in the strip. The holomorphy assertion has separate evidence. [VR] [VA] [AX] [VE]

Baiying Liu already proposed a combination of covolume and adelic comparisons. Eto’s analysis explains why one must track which arithmetic inequalities a given proof uses. Sono’s matrix criterion is particularly valuable for Maass forms, where a Galois representation with the necessary properties cannot simply be assumed. [LI] [ET] [SO]

### 19–25 December · Beyond rank

Sutherland reports 48 successful checks repeated on 24 December for the earlier BSD family and related targets, including elliptic RH over ℚ. Higher symmetric powers were outside that verification. The 25 December family 387 lists the full untwisted BSD formula for abelian varieties over number fields, Artin-twisted orders of vanishing and Sato–Tate among its formal targets. This is the release’s own scope statement. The earlier checks do not certify it. [VB] [OH] [SC]

The broader paper claims RH for completed standard and pairwise Rankin–Selberg functions of regular algebraic polarizable cuspidal representations over totally real or CM fields. It also gives right-half-plane results for geometric Euler products, which leave full continuation in general open. Its companion on Artin twists gives a modulus and identifies the outstanding general phase and integral comparison. These distinctions determine [#04](#idea4), [#14](#idea14), [#18](#idea18), [#29](#idea29) and [#72](#idea72). [AV] [AT] [SIV]

> I aimed to exclude targets already covered by a substantial current claim, even where the full argument remains under review. The general arithmetic tensor inequalities are outside the listed family 382 comparator statements. No claim of priority or exhaustive clearance is made for the proposed constructions. [TR] [OI] [OH]

<a id="method"></a>

## How to recognise a useful generalisation

In *Récoltes et Semailles*, Grothendieck gives two tests for a fruitful enlargement of a subject. Familiar constructions must still work, and examples previously beyond their reach must enter the theory. His discussion of topoi is unusually concrete. Replacing a presentation of a space by its sheaves made a cohomological question about schemes possible. The test here is whether a proposed object supports an operation that was missing in a particular proof. [G1] [G3]

### 1   Preserve the symmetries that a choice destroys

In the *Esquisse* he explains why a single base point can obscure symmetries. Working with a suitably invariant set of base points and its fundamental groupoid restores access to those actions. This suggests keeping an entire family of determinant lines and transition maps in [#06](#idea6) and [#31](#idea31). A numerical absolute value cannot tell us whether two orders of comparison differ by a phase. [G2]

### 2   Ask what can be glued from small cases

The Teichmüller tower gives a concrete model for building complicated objects from elementary surfaces and relations between decompositions. For [#01](#idea1) and [#61](#idea61) the corresponding pieces are individual edges and forests. A cycle is the first place where consistency of the pieces is visible. In [#99](#idea99) it is the equality of two composites around a pentagon. Neither analogy is evidence for the desired identity. It selects a decisive test. [G2] [SI]

### 3   Identify the object before taking its numerical shadow

In [#02](#idea2) the missing object is the action of a nilpotent operator on a graded space. In [#03](#idea3) it is a functor on a category of sheaves. In [#04](#idea4) it is the integral lattice relating several character components. The smallest meaningful failure in each case is a pair that an existing invariant cannot distinguish.

### 4   Give a generalisation two jobs

A successful theory of cyclic terms should both explain the known forest formula and predict a new sign or inequality on the triangle. A comparison of prices on tensors should respect local maps and recover the known cost on shared labels. A construction on the automorphic side should recover the extreme orbits as well as the new middle orbit. This is my operational reading of Grothendieck’s method. [G1] [G3] [AR] [ET]

> **Reading the table.** Theory rows propose constructions or refinements. Problem rows state inherited targets or explicit cases. Dates mark the origin of the family of questions or the recent precise formulation. **Pilot** means the first calculation is sharply bounded. **Reach** needs a substantive new lemma. **Long** needs several major steps. Source codes identify the mathematical starting point for each test.

<a id="triangle"></a>

*Note I / [#01](#idea1) [#21](#idea21) [#42](#idea42) [#61](#idea61)*

## What a triangle can detect

The first paper on synthetic arithmetic cohomology assigns widths wᵢ to axes and energies Eᵢⱼ to data on pairs of axes, called seams. Its forest formula for the Euler characteristic χ is a determinant. For a simple cycle the paper proves that changing the unary data leaves the correction to the matching polynomial constant. It explicitly leaves the value open even on a triangle. Assume its frame axioms, positive normalisation λ and positive energies throughout this note. [SI]

$$
\frac{\chi}{\lambda}=w_1w_2w_3-w_1E_{23}-w_2E_{13}-w_3E_{12}+c
$$

Hold the adjusted widths fixed by compensating for each edge change. The alternating sum over all eight edge subsets, with a plus sign for the full triangle, isolates c exactly. Every proper subset is a forest. This identifies what to measure. It does not evaluate c.

### A sharp intermediate conjecture

The forest theorem also gives real roots as widths vary with positive speeds. For a triangle, retaining real roots along *every* such line is equivalent to the following inequality. This equivalence is elementary. The inequality for synthetic cohomology is the research problem.

$$
|c|\leq 2\sqrt{E_{12}E_{23}E_{13}}
$$

**Necessity.** Choose positive dᵢ with dᵢdⱼ = Eᵢⱼ, for example d₁ = √(E₁₂E₁₃/E₂₃). Put wᵢ = t dᵢ and divide by d₁d₂d₃. The cubic becomes t³ − 3t + c/√(E₁₂E₂₃E₁₃). Its extrema at ±1 straddle zero exactly under this bound.

**Sufficiency.** Choose a Hermitian matrix with diagonal wᵢ, off-diagonal moduli √Eᵢⱼ and cyclic product of argument θ such that 2√(E₁₂E₂₃E₁₃) cos θ = c. Its determinant equals χ/λ. For any positive diagonal speed matrix D, the zeros of det(M + tD) are the negatives of the real eigenvalues of $D^{-1/2}MD^{-1/2}$.

### Why the unsigned determinant is risky

The paper’s reflection lemma sends a three-axis frame R to another frame with χ★(D) = −χ(−D). The normalisation agrees by the rectangle formula. Thus c★(p) = −c(−p) for the collection of seam packets p. Negating all packets preserves their energies. A single rule depending only on energies and valid for all frames and their reflections must therefore give zero. In particular the positive extremal value cannot be universal. A particular arithmetic construction might carry additional structure. [SI]

> **First experiment.** Change the sign of one packet and test additivity as in [#42](#idea42). If the correction is trilinear, try to identify it with a signed cyclic trace. The real-root criterion remains meaningful even if that proposed trace is wrong.

<a id="barrier"></a>

*Note I / Where the first estimate stops*

## A factor of two worth explaining

This is a deduction from the definitions of allowances, contacts, inertia and the forest formula in the manuscript. It applies to a fixed frame with the widths and seam changes below admissible. It is a check on one proof strategy. [SI]

### What the vanishing conditions give

Let (a,b) be an allowance for seam 23. At widths (0,a,b), the lower inertia bound for axis 1 and upper bound for axes 2,3 leave only degree one, so χ ≤ 0. At (0,−a,−b) the opposite choices leave only degree two, so χ ≥ 0. Substituting into the triangle polynomial gives

$$
|c|\leq aE_{13}+bE_{12}.
$$

### Why optimising the allowance cannot suffice

A switch pair has disjoint effective null seams S₁ and S₂. Write Sᵢ = Pᵢ + Qᵢ where the packets of Pᵢ and Qᵢ are α and −α. Put E = E₂₃. Write u and v for the two additive masses. The pair P₁,P₂ is separated because the Sᵢ are disjoint null majorants. On a two-axis frame the double slot of this contact is concentrated in degree zero. Its Euler characteristic is nonnegative.

Expand that double difference using the two-axis formula. The width product contributes the cross terms in u and v. The energy term contributes −2E because the packets coincide and energy is quadratic. Consequently

$$
u(P_1)v(P_2)+u(P_2)v(P_1)\geq 2E.
$$

The same inequality holds for Q₁,Q₂. All masses are nonnegative. Adding gives ab ≥ 4E, since (a,b) are the two masses of S₁ + S₂. Hence the right-hand side of the first bound satisfies

$$
aE_{13}+bE_{12}\geq 2\sqrt{abE_{13}E_{12}}\geq 4\sqrt{E_{12}E_{23}E_{13}}.
$$

That is at least twice the sharp threshold in Note I. This is a lower bound on the right-hand side of the estimate. The residual could still be much smaller. The argument gives no counterexample to real-rootedness.

### A replacement to try

Use the rule for two incident edges in the definition of a frame. First take compact seams A₁₂, B₂₃, C₁₃ where the time support of C avoids the sum of the other two supports. Ask whether a guard for A and B disjoint from C gives a length comparison for the triple slot. The missing step is to pass a vanishing statement on one cohomology group through an iterated cone. Test this first on an explicit three-term diagram. [SI] [AP]

<a id="candidate"></a>

*Note I / A proposed formula to test*

## A polynomial for graphs with cycles

Here is a more specific candidate for [#01](#idea1). Work at the trivial Galois level with real signed seams. The ordinates of the zeta zeros occur in opposite pairs and ½ itself is not a zero. For γ > 0 let aᵢⱼ(γ) be the integral of exp((½+iγ)t) pᵢⱼ(t) dt for i < j. Complete these entries to a Hermitian matrix $A_\gamma$ with zero diagonal, using the conjugate entries for reversed edges. Count zeros with multiplicity. Then Eᵢⱼ = $\sum_{\gamma>0}|a_{ij}(\gamma)|^2$ by the paper’s definition of energy. [SI]

### The candidate

Put Z = diag(z₁,…,zₙ). Take the coefficient of the square-free monomial z₁⋯zₙ in the expression below. Interpret the product first with a finite cutoff and then pass to the limit.

$$
P(w)=[z_1\cdots z_n]\,\exp\!\left(\sum_i w_i z_i\right)\prod_{\gamma>0}\det(I-ZA_\gamma)
$$

**Forest check.** In a determinant expansion each nontrivial cycle carries a minus sign. On a forest the only possible cycles are two-cycles. Each used edge contributes −Eᵢⱼ after summing over ordinates. Distinct edges must be vertex-disjoint and unused vertices supply wᵢ. This is precisely the matching polynomial. On a triangle the prediction is

$$
c=-2\operatorname{Re}\sum_{\gamma>0}a_{12}(\gamma)\,a_{23}(\gamma)\,\overline{a_{13}(\gamma)}
$$

The overline denotes complex conjugation. Cauchy–Schwarz and the bound of the supremum norm by the square-sum norm give the sharp inequality of Note I. Products on longer cycles converge absolutely by the same argument applied to two factors, bounding all others by their supremum norms.

### Why this candidate has real roots in every positive direction

For finitely many ordinates, replace the exponential by ∏ᵢ(1+wᵢzᵢ/m)ᵐ. Take every wᵢ in the upper half-plane and every zᵢ in the lower. No wᵢzᵢ is negative real. Also Z⁻¹−$A_\gamma$ has positive definite imaginary part, so its determinant cannot vanish. Thus the approximating product is nonvanishing in these half-planes.

Differentiate once in each zᵢ and set all zᵢ to zero. Differentiation preserves half-plane stability by Gauss–Lucas and a limiting argument for degree drops. Real boundary specialisation follows by Hurwitz. The selected coefficient is independent of m ≥ 1, and contains ∏ᵢwᵢ. The coefficient limit over zeros is stable by the same closure argument. Along any positive direction it is real with no upper half-plane zero, so all roots are real.

**Numerical check.** I expanded 240 finite models with three to six vertices, four Hermitian packets and random positive directions. The 120 path cases agreed with the matching recurrence. All 60 three-vertex cases matched the stated correction, including paths with a zero edge. All computed roots were real. The inputs were simulated. No arithmetic cohomology groups were evaluated.

> **Missing theorem.** Prove P = χ/λ on even one genuine triangle or exhibit a discrepancy. The checks above concern P alone. Changing one seam sign tests the predicted sign. The four-cycle tests whether a common ordinate really runs around a loop.

<a id="tests"></a>

*Note II / [#02](#idea2) [#04](#idea4) [#08](#idea8) [#26](#idea26)*

## Two tests for information loss

### What does the missing monodromy look like?

Take a nilpotent N over a characteristic-zero field, with Jordan block sizes bᵢ. Let Jᵣ be one nilpotent block of size r. Define d₀ = 0 and

$$
d_r=\dim\ker(N\otimes 1+1\otimes J_r)=\sum_i\min(b_i,r).
$$

On a single pair of blocks the kernel identifies, after dualising one factor and changing a sign, with homomorphisms between the truncated polynomial modules of lengths bᵢ and r. Such a homomorphism is specified by the image of 1 killed by the required power of the variable. This gives the minimum. It follows that dᵣ − dᵣ₋₁ counts the blocks of size at least r.

| Partition | dim ker N | dim centraliser in End | d₂ | d₃ |
| --- | --- | --- | --- | --- |
| (4,4,1) | 3 | 21 | 5 | 7 |
| (5,2,2) | 3 | 21 | 6 | 7 |

Even the first two coarse invariants together miss this difference. The centraliser dimension is the sum of the squares of the column lengths. The proposed project is to construct dᵣ on the Galois side independently, with inertia types and Frobenius action retained. The ungraded sequence recovers only the partition. The elementary calculation alone proves no local–global compatibility. [CM] [FS]

### What is lost after evaluating a character?

For an odd prime p and cyclic group Cₚ with generator g, send g to (1,ζₚ). The group ring is the fibre product

$$
\mathbb{Z}_p[C_p]\cong\mathbb{Z}_p\times_{\mathbb{F}_p}\mathbb{Z}_p[\zeta_p].
$$

The two reductions are modulo p and modulo 1−ζₚ. Indeed, x−1 and the pth cyclotomic polynomial have product xᵖ−1, and their sum as ideals gives the common residue field. Thus two component units glue precisely when their reductions agree. The pair (1,2) consists of units for odd p and fails that test.

In [#04](#idea4), first choose common rational bases, divide out the period and local correction factors and establish that the component ratios are units. Then compute the residue mismatch at a tame cyclic extension. Its vanishing would check one integral condition. Refinements with non-free complexes or noncommutative coefficients require more than this illustration. [BM] [AT]

> These calculations are included to specify an attainable first result and a sharp limitation. I make no claim that the underlying linear algebra or fibre product is new.

<a id="ranked"></a>

## Ranked research opportunities

**Theory** marks a proposed construction or refinement. **Problem** marks an open question or a specific case. The scope describes the first test. A **Pilot** starts with a bounded calculation, **Reach** requires a substantial new lemma and **Long** requires several major advances. Source codes link to the underlying papers.

[01–10](#r1) · [11–20](#r11) · [21–30](#r21) · [31–40](#r31) · [41–50](#r41) · [51–60](#r51) · [61–70](#r61) · [71–80](#r71) · [81–90](#r81) · [91–100](#r91)

<a id="r1"></a>

### Ideas 01–10

| Rank | Idea and classification | Target and rationale | First test | What could fail | Sources |
| --- | --- | --- | --- | --- | --- |
| <a id="idea1"></a>01 | **A cyclic Riemann–Roch formula**<br>Theory · Synthetic cohomology · Pilot | Replace pairwise energies by oriented operators on a common space. A forest never tests the composition around a loop. A triangle does. | Compute the three-edge mixed difference of χ with fixed adjusted widths. Reverse or negate one test while retaining its energy. | If the difference is unchanged by all such operations, a signed trilinear trace needs revision. Distinguish zero from an unsigned determinant term. | [SI] [G2] [G3] |
| <a id="idea2"></a>02 | **Recover monodromy by testing against strings**<br>Theory · Automorphy · Pilot | Local–global compatibility at p can forget the nilpotent operator N. A sequence of dimensions after tensoring with special representations detects its Jordan blocks. | Calculate the first two dimensions from nearby cycles on a non-self-dual GL₃ block at Iwahori level. Compare with the local special representation. | Deriving both dimensions from local Langlands would be circular. Retain the Weil grading to pair each block with its eigenvalues. | [CM] [FS] |
| <a id="idea3"></a>03 | **An automorphic formula for the middle orbit**<br>Problem · Geometric Langlands · Reach · 2026 | Identify the spectral coefficient functor using only automorphic operations for the orbit (2,1) in dual GL₃. | Compare a parabolic constant term followed by a regular-orbit coefficient on GL₂ and tempered projection on the remaining torus with the spectral construction on Eisenstein objects. | Agreement of trace functions misses extensions. Require a natural transformation compatible with two Hecke modifications and test its cone. | [AR] [GF] |
| <a id="idea4"></a>04 | **Integral equivariant BSD**<br>Problem · Synthetic cohomology · Reach · 1990s–2019 | Prove the relative K₀ equality in Burns–Macias Castillo, Conjecture 3.3(iv). The characterwise identities leave precisely the gluing of integral lattices unresolved. | For a tame cyclic extension of odd prime degree p, compute at p the gluing of the trivial and cyclotomic determinant components with all local terms included. | After inverting p the gluing obstruction vanishes by construction. Compare the two reductions before passing to the semisimple algebra. | [AT] [BM] [SII] |
| <a id="idea5"></a>05 | **Eto’s four-leg square**<br>Problem · Tensor geometry · Pilot · 2026 | Decide whether every flat assigns 4 log 2 to W₂, the sum of two edge-pair tensors from Remark 7.14. This is a small case where the arithmetic hypothesis still matters. | Seek a restriction to the crossed target X₂ after tensoring with a returned auxiliary tensor, allowing subexponential overhead. First test two copies with the symmetries of the square. | Ordinary flattening ranks cannot decide it. Excluding a bounded-size construction gives a limitation of that construction only. | [ET] |
| <a id="idea6"></a>06 | **Keep the phase of a determinant line**<br>Theory · Synthetic cohomology · Pilot | Replace the norm of the twisted leading term by a comparison between oriented complex lines, with a specified conjugation and local epsilon factors. | For a nonreal cubic character χ and a modular elliptic curve, compare periods, Gauss sums and the leading coefficient for χ and its conjugate. Test a vanishing twist separately. | The functional equation fixes the phase only modulo a sign in the self-dual paired setting. A choice made using the desired coefficient proves nothing. | [AT] [SIII] [BM] |
| <a id="idea7"></a>07 | **Descent of simultaneous adelic inequalities**<br>Theory · Tensor geometry · Pilot | A single law at each prime should respect change of ground field if it is to interact with automorphic induction. Formulate the weakest possible pushforward identity. | Take an integral three-leg tensor over a quadratic field and its tensor product with its conjugate. Compare the predicted losses at a split and an inert prime. | One must descend the tensor with its metrics and normalise by local degrees. An arbitrary choice of local law need not be canonical. | [AD] [TE] |
| <a id="idea8"></a>08 | **Local–global compatibility including N**<br>Problem · Automorphy · Reach · 1990s–2026 | Prove Frobenius-semisimplified Weil–Deligne compatibility at p for non-polarised regular algebraic cusp forms over CM fields, retaining monodromy. | Start with a genuinely non-base-changed GL₃ representation with a length-two special block and a character. Prove a rank-one monodromy lower bound on its Galois realisation. | Purity or a local factor equality might already imply the result for a chosen example. Work where that input is unavailable. | [CM] [CS] |
| <a id="idea9"></a>09 | **Lefschetz operators and coherent support**<br>Theory · Geometric Langlands · Reach | Look for a geometric operator whose nilpotence order realises the orbit filtration. This would relate two explanations for failures of temperedness. | On a bounded, proper shtuka model compute the relative Lefschetz action on a small Hecke summand and its image in the spectral support filtration. | Vary the compactification and ample class. Boundary cohomology and arbitrary choices can manufacture Jordan strings. | [AR] [GF] [VL] |
| <a id="idea10"></a>10 | **A matrix inequality for a growing automorphic family**<br>Theory · Zeros and primes · Pilot | Sono’s prime coefficient matrices are positive one prime power at a time. Seek a lower eigenvalue estimate simultaneous in the family and conductor. | For the trivial representation and one non-dihedral Maass form, separate diagonal fluctuations from the squared off-diagonal sum in the two-by-two determinant. | Positivity alone gives a lower bound of zero. The main term with a saving must survive the removal of bad places and archimedean factors. | [SO] [AV] |

<a id="r11"></a>

### Ideas 11–20

| Rank | Idea and classification | Target and rationale | First test | What could fail | Sources |
| --- | --- | --- | --- | --- | --- |
| <a id="idea11"></a>11 | **A comparison with Selmer complexes that preserves products**<br>Theory · Synthetic cohomology · Pilot | Promote the finite-coefficient Laurent comparison to maps respecting cup products, traces and local duality. The determinant alone cannot detect all pairings. | Use μₚ and ℤ/p over one number field. Compare the synthetic cup product at a place above p with the local invariant of the corresponding Galois pairing. | An isomorphism of diagrams in a derived category need not respect multiplication. Test compatibility with the connecting map for p². | [SII] [BM] |
| <a id="idea12"></a>12 | **Ramified Arthur parameters with irreducibility**<br>Problem · Geometric Langlands · Reach · 1980s–2026 | Construct irreducible Arthur parameters for cuspidal eigenforms with one tame level, in the sense of the unramified theorem. A nilpotent-orbit decomposition alone is weaker. | Take split SO₅ with one Iwahori place. Isolate a fixed local type and test whether a factorisation through a proper Levi forces a nonzero constant term. | Count automorphic multiplicities separately from local fixed-vector dimensions. Existing full-level papers already address weaker assertions. | [AR] [OI] |
| <a id="idea13"></a>13 | **Which comparison axioms survive the sum law?**<br>Theory · Tensor geometry · Pilot | Identify the exact extra inequality that rules out Eto’s Crofton example. A useful axiom should be weaker than assuming the entire arithmetic estimate. | Restrict the two-prime example to tensors closed under products, local maps and labelled sums. Determine the least sum inequality forcing the desired bound there. | A formula for shared indices alone is insufficient. A relation that restates the desired Liouville estimate has no explanatory value. | [ET] [TE] |
| <a id="idea14"></a>14 | **Automorphic quasi-RH beyond algebraic forms**<br>Problem · Zeros and primes · Reach · 1970s–2026 | Find an unconditional zero-free half-plane Re s > Θ with Θ < 1 for a genuine non-dihedral level-one Maass cusp form in unitary normalisation. | Attack the Hecke-twisted cubic Gauss mean square in Sono’s Problem 5.1. Aim below the exponent 7/6 and address the separate density exponent c < 6 in §7.3. | A saving on the sieve side alone does not yield the claimed half-plane. Algebraic Galois trace methods lack an automatic Maass input. | [SO] [AV] |
| <a id="idea15"></a>15 | **Measure the loss on semisimplifying a motive**<br>Theory · Motives and cycles · Pilot | Separate the gap between the analytic pole count and algebraic cycles into lost extensions and missing cycle classes. Each has a different mathematical test. | For a Tate-normalised cohomology representation V, track dim (Vˢˢ)ᴳ − dim Vᴳ through an exact sequence. Realise the calculation first on a mixed extension. | A nonzero mixed example diagnoses information loss. It would say nothing by itself about semisimplicity of smooth projective cohomology. | [AV] [ST] |
| <a id="idea16"></a>16 | **Integral thickness of an adjoint deformation problem**<br>Theory · Automorphy · Pilot | Recover a quantitative congruence invariant after rational adjoint Selmer vanishing. Measure lengths of torsion and of the local conditions separately. | For a Bianchi newform with large image compare the Fitting ideal of an integral adjoint Selmer dual with the congruence ideal in a localised Hecke algebra. | Exclude oldforms and record the local Tamagawa and lattice corrections. Vanishing over a field only implies a rank statement. | [CS] [FM] |
| <a id="idea17"></a>17 | **Two routes to the same Arthur filtration**<br>Theory · Geometric Langlands · Pilot | Compare the support filtration and the finite-level orbit decomposition by a map on the associated graded spaces, before taking dimensions. | At spherical level in split rank two, compare the two orbit projectors on a common Hecke eigenspace and then after extension of the constants. | Equal lists of allowed eigenvalues cannot identify the projectors inside a multiplicity space. Track the actual maps. | [AR] [GF] [OI] |
| <a id="idea18"></a>18 | **Arithmetic phases of nonreal twists**<br>Problem · Synthetic cohomology · Reach · 1970s–2026 | Give a period-and-height expression for the complex leading term of L(A,τ,s) at 1 for non-rational characters, extending the cases in the December manuscript. | Choose a cyclic extension of degree seven with a positive-rank nonreal component. Derive a formula compatible with conjugation and induction from subgroups. | The known modulus, the real-character cases and a worked quintic example do not determine the missing orientation in general. | [AT] [BM] |
| <a id="idea19"></a>19 | **A geometric residue of an Eisenstein family**<br>Theory · Geometric Langlands · Pilot | Define a residue using the first nonzero piece of a degeneration of normalised intertwining kernels. The goal is to recover the residual automorphic summand geometrically. | Compute for a rank-one group at the pole producing the constant representation. Match its trace, shift and normalising scalar over every extension of constants. | Taking a cone detects a singularity but may forget the Laurent coefficient. Test invariance under a change of local parameter with its differential. | [AR] [VL] |
| <a id="idea20"></a>20 | **An arithmetic version of Heegner–Drinfeld intersections**<br>Theory · Synthetic cohomology · Reach | Relate a differentiated two-axis synthetic complex to a height pairing, using the shtuka formula as a specification of the operations to preserve. | Calibrate the first derivative in a Heegner setting of analytic rank one. Identify where the local intersection at a bad prime enters the determinant. | A scalar match deduced via BSD would miss the point. Require a construction carrying individual cycles to classes before taking heights. | [YZ] [SIII] [GP] |

<a id="r21"></a>

### Ideas 21–30

| Rank | Idea and classification | Target and rationale | First test | What could fail | Sources |
| --- | --- | --- | --- | --- | --- |
| <a id="idea21"></a>21 | **Real roots on a triangle**<br>Problem · Synthetic cohomology · Pilot · 2026 | Decide whether the real-root theorem for forests survives its first cycle. For positive edge energies this is exactly the bound on the normalised residual derived in Note I. | Test three identical nonzero seam packets at zero adjusted widths. Seek a Cauchy–Schwarz inequality for the residual using the two-axis complexes. | The existing allowance estimate loses at least a factor of two in this argument. Width differencing alone kills the unknown. | [SI] |
| <a id="idea22"></a>22 | **An adelic cost on a space of lattices**<br>Theory · Tensor geometry · Reach | Separate dependence on an integral model from dependence on a rational tensor. Ask for a transformation law under changing one lattice at a time. | Calculate the change for diagonal rescaling on a two-leg tensor, then on a full-support three-leg tensor with the same marginal lattices. | If equal elementary divisors give different losses, the law must remember flags relative to the tensor. Test a unipotent change with a denominator. | [TE] [AD] |
| <a id="idea23"></a>23 | **Does geometry force arithmetic monotonicity?**<br>Problem · Tensor geometry · Reach · 2026 | Resolve Eto’s Question M by deciding whether every flat respect the integral two-error preorder, with a small real error and a highly divisible error. | Investigate one fixed residue characteristic and a bounded alphabet under tensor powers. Try to simulate the modular approximation using only geometric operations. | Bounds depending exponentially on the number of copies can consume the entire saving. Control overhead after dividing by that number. | [ET] [TE] |
| <a id="idea24"></a>24 | **Derived intersections for level raising**<br>Theory · Automorphy · Pilot | Track the higher Tor groups when old and new Hecke components meet. An ordinary intersection length can conflate different derived structures. | Write two explicit local level-raising equations over a common deformation ring. Test whether the first Tor module survives after imposing the determinant and patching. | An asymmetric condition on two ideals may fail on swapping them. Record a counterexample and state precisely which regularity removes it. | [FM] [CS] |
| <a id="idea25"></a>25 | **Symmetric fifth powers over CM fields**<br>Problem · Automorphy · Reach · 1970s | Prove actual automorphy of Sym⁵ for a non-dihedral, non-descending Bianchi form outside known transfers. Potential automorphy leaves a descent problem. | Choose a non-polarised form with large image. Make the descent obstruction explicit for two auxiliary automorphic extensions and compare their common restriction. | Descent through a solvable extension is a control. A Brauer identity for L-functions by itself gives no cuspidal representation. | [NT] [BC] |
| <a id="idea26"></a>26 | **An integral diagnostic for gluing character data**<br>Theory · Synthetic cohomology · Pilot | Express the failure of integral descent of determinant trivialisations as a residue mismatch in a fibre product of orders. | For ℤₚ[Cₚ] write the two components over ℤₚ and ℤₚ[ζₚ]. Compute their reductions on the cone of a map of free complexes and on a corrected local term. | Testing determinants after tensoring with ℚₚ erases the mismatch. A common rational trivialisation is essential before forming ratios. | [BM] [AT] |
| <a id="idea27"></a>27 | **Define coefficients for disconnected centralisers**<br>Theory · Geometric Langlands · Reach | Construct the automorphic target of a non-extremal orbit from its connected centraliser, outer action and the extension class of the component group. | For a dual symplectic group with partition (2,2), compute the O₂ multiplicity group. Compare inversion-equivariant torus sheaves with contributions of nontrivial component torsors. | Equivariantising the neutral component alone can lose twisted sectors. Compare the trace separately over each torsor. | [AR] [FS] |
| <a id="idea28"></a>28 | **The Tate conjecture for higher cycles**<br>Problem · Motives and cycles · Long · 1960s | Show that actual codimension-two cycle classes span the Tate subspace on a smooth projective fourfold outside known abelian and divisor-generated cases. | Choose a fourfold fibred over a curve with nontrivial primitive variation. Separate the Leray pieces and try to lift one invariant by a relative correspondence. | A pole count sees the trivial factors after semisimplification. Neither descent of the cycle nor the existence of a cycle follows from the count. | [AV] [ST] |
| <a id="idea29"></a>29 | **Uniform cancellation as the representation grows**<br>Theory · Zeros and primes · Reach | Track dependence on highest weight, conductor and derivatives of the smoothing function in Galois trace estimates. Fixed tests cannot resolve shrinking targets. | For a genus-three Jacobian with large monodromy, aim for polynomial dependence on the highest weight along one ray, first for weights up to log X. | Bound the order of differentiation too. A polynomial prefactor is useless if the required number of derivatives grows too fast. | [AV] [NT] |
| <a id="idea30"></a>30 | **Montgomery’s pair correlation**<br>Problem · Zeros and primes · Reach · 1973 | Prove the sine-kernel pair law for zeta zeros beyond the classical Fourier support restriction. RH gives positions on a line and leaves the spacings undetermined. | Target one smooth test supported just beyond frequency one. Express the residual as a weighted average of shifted prime correlations and isolate the needed error. | Translating the test back into an equivalent unsolved prime-pair estimate is a reduction. Show a gain on a specified range of shifts. | [PC] [VR] |

<a id="r31"></a>

### Ideas 31–40

| Rank | Idea and classification | Target and rationale | First test | What could fail | Sources |
| --- | --- | --- | --- | --- | --- |
| <a id="idea31"></a>31 | **A determinant compatible with changing the set of primes**<br>Theory · Synthetic cohomology · Reach | Lift scalar identities for removing Euler factors to isomorphisms of determinant lines satisfying a composition rule. | Remove two primes in opposite orders, one of bad reduction. Compare the two maps with the corresponding local cohomology cones, including Koszul signs. | The norm of a commutator may be one while its phase is nontrivial. The remaining ambiguity must be measured before taking absolute values. | [SII] [SIV] [AT] |
| <a id="idea32"></a>32 | **Enhanced Whittaker–Eisenstein compatibility**<br>Problem · Geometric Langlands · Reach · 2026 | Address the missing compatibility in the Hansen–Mann categorical local Langlands programme beyond generic parameters. | Study GL₃ on a reducibility divisor where two inducing characters differ by a norm twist. Compare the two constructions on the completed block and its first thickening. | Agreement on all generic points cannot rule out a cone supported precisely on the divisor. Check the derived special fibre. | [HM] [ZO] [FS] |
| <a id="idea33"></a>33 | **Prices for contractions in a tensor network**<br>Theory · Tensor geometry · Pilot | Enlarge placed tensors by allowing evaluation and coevaluation with a recorded cost. Hecke diagrams involve contractions, which can involve separated legs in a chosen placement. | Bend a single wire of alphabet size d and compute the least correction that restores both duality identities. Test a closed loop and a pair of crossed wires. | Free creation of a separated shared index contradicts its positive price. Any symmetric duality rule has to account for this asymmetry. | [TE] [VL] |
| <a id="idea34"></a>34 | **Put an arithmetic cost on four Satake factors**<br>Theory · Geometric Langlands · Pilot | Test whether a filtration of integral invariant tensors can be independent of a chosen decomposition of a Hecke correspondence. | Take four standard SL₂ factors. Compare the two pairing lattices, the integral straightening relation and the denominators of the orthogonal projectors at 2. | A plane placement is extra structure. Require covariance under relabelling and explain any metric dependence before claiming an invariant of Satake. | [TE] [FS] [VL] |
| <a id="idea35"></a>35 | **Strong Artin in dimension four**<br>Problem · Automorphy · Long · 1960s–1970s | Establish cuspidal automorphy for genuinely primitive four-dimensional complex Artin representations beyond established transfers. | Pick one primitive image without a monomial or tensor-product reduction. Isolate the analytic properties of twists by non-dihedral GL₂ forms required for a converse theorem. | Artin holomorphy controls finite-image twists. A Maass twist is a different analytic problem, even with its predicted gamma factor in hand. | [VA] [AP] [BK] |
| <a id="idea36"></a>36 | **Density one of simple zeta zeros**<br>Problem · Zeros and primes · Reach · 20th century | Show that multiple zeros contribute o(N(T)) to the count with multiplicity. The simple-zero part of the August–September work survives the later RH results. | Add a second derivative test to the Hilbert-space bound and optimise the resulting small Gram matrix. Bound the multiple-zero contribution explicitly. | A higher lower bound for simple zeros may still have a fixed gap from one. Identify the correlation term responsible for that gap. | [LA] [AN] [PC] |
| <a id="idea37"></a>37 | **Compare a period relation with an algebraic correspondence**<br>Theory · Motives and cycles · Reach | Construct a map from period relations detected by monodromy to candidate correspondences in a family, separating invariant tensors from represented cycles. | Choose a variation with an exceptional invariant. Spread it over a finite cover and test descent of a relative cycle after a degeneration to a tractable fibre. | An algebraic relation among periods is not itself a cycle. Specialisation alone runs in the wrong direction for lifting it. | [TR] [HO] [AV] |
| <a id="idea38"></a>38 | **A numerical form of the deep congruence threshold**<br>Theory · Automorphy · Pilot | Extract from Thorne’s modularity argument the dependence of the necessary congruence depth on the local types and the p-adic image. | Fix an ordinary Hodge–Tate type and compare two lattices in the same representation. Express the change of threshold in terms of their relative elementary divisors. | If a global Selmer length reappears, the proposed refinement loses the independence that makes the existing threshold useful. | [FM] [CS] |
| <a id="idea39"></a>39 | **The prime two in Kato’s main conjecture**<br>Problem · Synthetic cohomology · Reach · 1990s–2000s | Resolve the missing height-one contribution above 2 in the integral cyclotomic zeta-element formula for elliptic curves over ℚ. | Begin with an ordinary elliptic curve and a cyclotomic branch. Compute the two-primary mapping cone comparing period-normalised and classical integral classes. | Projectors involving division by two can hide the correction at issue. Verify the real-place term before splitting signs. | [SC] [AT] |
| <a id="idea40"></a>40 | **How much can finite cohomological data say about zeros?**<br>Theory · Zeros and primes · Pilot | Turn exact recovery of Artin zero multisets from an infinite sequence of lengths into a quantitative stability question for finitely many measurements. | For a fixed finite Galois group separate two near-coincident ordinates by translated tests. Bound the error using a lower spacing hypothesis and a controlled spectral tail. | Arbitrarily close atoms defeat a uniform inverse estimate in strong norms. Give a weaker metric or an explicit conditioning bound. | [SI] [AP] |

<a id="r41"></a>

### Ideas 41–50

| Rank | Idea and classification | Target and rationale | First test | What could fail | Sources |
| --- | --- | --- | --- | --- | --- |
| <a id="idea41"></a>41 | **Fontaine–Mazur over totally real fields**<br>Problem · Automorphy · Long · 1990s | Prove modularity over the original field for irreducible totally odd two-dimensional geometric representations with distinct weights in cases where only potential modularity is available. | Fix an ordinary weight-two representation over a totally real field outside established modularity results. Try to descend along two distinct potential modularity extensions. | A common refinement of the extensions does not supply the descent datum. Check the cocycle on triple intersections and the fixed local types. | [FM] [NT] |
| <a id="idea42"></a>42 | **Detect whether the triangular correction is additive**<br>Theory · Synthetic cohomology · Pilot | Before guessing a cyclic formula, decide whether changing one edge twice has zero mixed effect on the residual with the other two edges fixed. | Set the opposite width to zero. First examine disjoint compact increments on one edge and the associated double slot. Then ask whether disjoint representatives approximate a given packet. | Invariance under unary changes does not imply invariance under moving seam support. A uniform continuity estimate is needed to pass to overlapping supports. | [SI] [AP] |
| <a id="idea43"></a>43 | **Compare the two meanings of a nilpotent operator**<br>Theory · Geometric Langlands · Reach | Treat local monodromy and the global Arthur SL₂ as two commuting actions to be tested separately. Equating them would already fail in basic examples. | In one Iwahori block, record the joint bigrading predicted by the local and global factors. Vary the local level while keeping the global orbit fixed. | A tempered Steinberg representation has nonzero Weil–Deligne N. Any rule forcing the Arthur orbit to be nonzero there fails. | [AR] [CM] [FS] |
| <a id="idea44"></a>44 | **Semisimplicity of geometric Galois representations**<br>Problem · Motives and cycles · Long · 1960s | Prove semisimplicity for higher étale cohomology of smooth projective varieties over number fields beyond known classes. | Find a summand with a two-step filtration. Compute the extension class in a global H¹ and seek a geometric projector killing it, using the local conditions at every bad place. | All Frobenius traces are invariant under semisimplification. An argument using those traces alone cannot detect the extension class. | [AV] [CS] |
| <a id="idea45"></a>45 | **Compare the four versions of adelic control**<br>Theory · Tensor geometry · Pilot | Describe when an existence theorem, a bound with fixed averages, and a simultaneous law give equivalent information. The quantifier on the tensor is decisive. | For a finite menu of tensor tests over two primes formulate the simultaneous law as intersection of convex constraints. Identify the separation certificate for failure. | A tensor-dependent optimiser need not work for mixtures. Show that the allowed product and sum constructions actually realise a separating combination. | [ET] [AD] |
| <a id="idea46"></a>46 | **Tensor-product functoriality for GL₂ × GL₄**<br>Problem · Automorphy · Long · 1970s | Construct the GL₈ transfer for a general pair over a number field. Focus on cases without regular algebraic tensor weights or a smaller known lift. | Choose a GL₄ factor outside the symmetric-cube and automorphic-induction cases. Work out the twisted functional equations missing for a GL₈ converse theorem. | The untwisted Rankin–Selberg L-function is already available. It does not settle the full family of twists or the local matching at ramified places. | [NT] [BK] [BE] |
| <a id="idea47"></a>47 | **Promote finite Selmer comparisons to an inverse system**<br>Theory · Synthetic cohomology · Reach | Seek a single derived p-adic comparison compatible with change from pⁿ⁺¹ to pⁿ. Coherence would allow determinants and duality to pass to limits. | For a fixed abelian variety at a good ordinary place, compare the auxiliary modules encoding the Kummer condition at the first two levels. | Existence separately at every level is insufficient. Compute the obstruction to commuting transition maps and check for derived inverse limits. | [SII] [SC] |
| <a id="idea48"></a>48 | **The sixth zeta moment**<br>Problem · Zeros and primes · Reach · 1990s–2000s | Prove the predicted asymptotic ∫₀ᵀ ∣ζ(½+it)∣⁶ dt ∼ (42a₃/9!) T(log T)⁹, where a₃ is the usual Euler product. | Focus on the averaged off-diagonal ternary-divisor correlation at the transition length $T^{3/2}$. Isolate a range giving a strictly smaller error than the candidate main term. | An upper bound of the right order still leaves the leading constant. Keep the arithmetic factor when removing smoothing. | [ZM] [TD] [WG] |
| <a id="idea49"></a>49 | **A trace that remembers extension data**<br>Theory · Geometric Langlands · Reach | Replace a Frobenius trace on objects by its action on morphism complexes, with a marked extension or a deformation of coefficients. | On a reducible spectral point for GL₂ compute the ordinary trace and a degree-one operation pairing two extensions. Test compatibility with Hecke action. | Taking traces over larger finite fields still cannot distinguish nonsplit objects with the same constituents. The marked operation has to survive descent. | [VL] [GF] [FS] |
| <a id="idea50"></a>50 | **Separate the Hodge and Tate realisations of a projector**<br>Theory · Motives and cycles · Pilot | Ask when a projector singled out by compatible periods can be realised by the same correspondence in characteristic zero and after reduction. | On a family with an extra endomorphism compare the de Rham, crystalline and prime-to-p traces of one projector. Then try a projector outside the divisor algebra. | Compatible numerical pairings need not lift a cycle back to characteristic zero. Record where a deformation obstruction lives. | [TR] [HO] [OI] |

<a id="r51"></a>

### Ideas 51–60

| Rank | Idea and classification | Target and rationale | First test | What could fail | Sources |
| --- | --- | --- | --- | --- | --- |
| <a id="idea51"></a>51 | **The wild geometric Langlands correspondence**<br>Problem · Geometric Langlands · Reach · 2000s | Construct a local-to-global equivalence for prescribed irregular type beyond the unramified and tame categories. | For GL₂ with a single pole of order two and regular semisimple leading coefficient, compare the Stokes parameters with endomorphisms of an automorphic generator. | A match of dimensions on the smooth locus overlooks wall-crossing and the derived structure on the singular strata. | [GL] [TB] |
| <a id="idea52"></a>52 | **Detect descent of a compatible system by its multiplicity spaces**<br>Theory · Automorphy · Reach | Track how distinguished local or global types descend together with a potentially automorphic system. Those spaces can retain the missing scalar cocycle. | Take a potential lift admitting two normalisations of local Whittaker models. Compare the discrepancy on triple overlaps with the intertwiner cocycle. | Trivialising a projective action on the Galois side does not construct an automorphic descent. A map on the automorphic spaces is needed. | [BC] [NT] [BA] |
| <a id="idea53"></a>53 | **Selberg’s eigenvalue conjecture**<br>Problem · Zeros and primes · Long · 1965 | Prove that every nonconstant cuspidal Laplace eigenvalue on a congruence quotient of the upper half-plane is at least 1/4. | For prime level optimise a trace-formula test giving a positive cost to one exceptional eigenvalue. Seek a uniform saving after the oldspace is removed. | Bounds for zeta zeros do not force temperedness at the real place. The geodesic or Kloosterman contribution must be bounded independently. | [SO] [MA] |
| <a id="idea54"></a>54 | **A version of tensor cost on trees**<br>Theory · Tensor geometry · Pilot | Ask which convex-hull and sum laws extend to a metric tree. The goal is to use local geometry of buildings without assuming a Euclidean embedding. | On a tripod compare a weighted sum of edge-cut log ranks with the prescribed cost of a three-way shared index. Test labelled sums of two incompatible supports. | The cut formula can agree on every shared label and fail the sum law on general tensors. That failure would identify a necessary extra axiom. | [TE] [ET] [FS] |
| <a id="idea55"></a>55 | **The rational Hodge conjecture**<br>Problem · Motives and cycles · Long · 1950 | Construct cycles for primitive rational Hodge classes in middle degree on smooth projective fourfolds outside known special classes. | Choose a non-abelian-type family with a Noether–Lefschetz locus. Compare the infinitesimal locus preserving the Hodge class with the deformation locus of a candidate surface. | Dimension agreement is only a necessary test. A horizontal cohomology class still needs a cycle in the desired fibre. | [HO] [TR] [OI] |
| <a id="idea56"></a>56 | **An arithmetic comparison for 1-motives**<br>Theory · Synthetic cohomology · Reach | Package the toric paths and abelian periods of synthetic cohomology into one determinant functor for two-term 1-motives with non-split tori. | First compute the determinant for a quadratic norm-one torus with one marked point. Compare descent with the regulator and the character lattice. | A split calculation omits the integral index of descent. Recover it both in the real regulator and the finite local factors. | [SIII] [SII] [G1] |
| <a id="idea57"></a>57 | **The Ramanujan conjecture for Maass forms**<br>Problem · Automorphy · Long · 20th century | Prove that the finite unramified Satake parameters of a non-dihedral GL₂ Maass form have absolute value one in unitary normalisation. | Seek positive high symmetric-power moment bounds that exclude a single non-tempered prime by amplifying its prime powers. | A fixed finite set of symmetric powers gives a fixed gap from the exponent zero. Regular holomorphic liftings cannot be substituted for Maass liftings. | [MA] [NT] [SO] |
| <a id="idea58"></a>58 | **Two-leg fusion at the boundary of a curve**<br>Theory · Geometric Langlands · Pilot | Define the discrepancy between fusing modifications first and taking nearby cycles first, including the contribution from the node. | On a one-node degeneration with two minuscule GL₂ modifications, compute the cone of the comparison on the first boundary stratum. | A local acyclicity theorem may already give zero away from the node. The candidate contribution must be supported at the collision with the node. | [VL] [TB] [GL] |
| <a id="idea59"></a>59 | **The uniform Liouville estimate**<br>Problem · Tensor geometry · Reach · 2026 | Resolve Eto’s Question L for homogeneous flats. Can geometric axioms force the necessary dimension-independent arithmetic inequality? | Prove a bound for two primes on a class closed under all tensor powers and direct sums. Track the normalisation required in the Liouville inequality. | An estimate with a dimension-dependent constant may fail after taking powers. A positive square test is weaker than the general statement. | [ET] [AD] |
| <a id="idea60"></a>60 | **A comparison between lengths and covolumes**<br>Theory · Zeros and primes · Pilot | Identify a common finite determinant whose two asymptotics give a lattice bound and a placed-tensor bound, with an explicit error in passage between them. | Fix a finite-order character and a single smoothed window. Match the two main terms and the loss from changing the auxiliary extension. | A hybrid proof has already been proposed. The new result would be a comparison of invariants fine enough to transfer errors between the arguments. | [LI] [ET] [AX] |

<a id="r61"></a>

### Ideas 61–70

| Rank | Idea and classification | Target and rationale | First test | What could fail | Sources |
| --- | --- | --- | --- | --- | --- |
| <a id="idea61"></a>61 | **A gluing law for several cycles**<br>Theory · Synthetic cohomology · Reach | Extend the triangle experiment to graphs glued at one vertex. Determine whether the extra data consist of individual cycle terms or also interactions between them. | Take two triangles sharing a vertex. Subtract terms from all vertex-disjoint edge and cycle collections, then vary the common width. | A residual involving both triangles would rule out an ordinary scalar determinant with one phase per edge. Test this before proposing a general graph formula. | [SI] |
| <a id="idea62"></a>62 | **Irregular-weight symmetric power functoriality**<br>Problem · Automorphy · Long · 1970s | Construct symmetric powers in genuine partial-weight-one Hilbert cases outside regular-weight theorems, allowing the correct isobaric output. | At the first degree beyond general low-degree functoriality, specialise a regular family to a mixed-weight point. Control the eigenspace where Hodge–Tate weights coalesce. | A limit of overconvergent eigenpackets need not be a classical automorphic representation. Establish classicality at the singular point. | [NT] [PW] |
| <a id="idea63"></a>63 | **Classify simultaneous equality cases**<br>Theory · Tensor geometry · Pilot | Find a structural description of tensors nearly saturating an adelic comparison. Equality in the scalar product formula suggests looking for rigid factorisations. | Start with two-leg integral matrices and test sensitivity to singular values and local elementary divisors. Then add a third correlated index. | A large gap in a chosen upper bound can arise from a nonoptimal law. Quantify the slack separately in the geometric and arithmetic estimates. | [TE] [AD] |
| <a id="idea64"></a>64 | **The Lefschetz standard conjecture B**<br>Problem · Motives and cycles · Long · 1960s | Realise the inverse of hard Lefschetz by an algebraic correspondence for general smooth projective varieties. | Take a fourfold with primitive degree-three cohomology. Use a family of hyperplane sections to construct a correspondence H⁵ → H³ inverse to cup product with a hyperplane. | An inverse in cohomology is automatic. The correspondence must be algebraic and act on the entire specified summand. | [ST] [HO] |
| <a id="idea65"></a>65 | **A local categorical test of integral torsion**<br>Theory · Geometric Langlands · Reach | Find an invariant on the parameter side detecting torsion created when a mod ℓ parameter crosses out of the Langlands–Shahidi locus. | In GL₂ choose a family whose reduction hits a reducibility wall. Compare higher Tor on the derived fibre with torsion in the corresponding Hecke functor. | Over the generic locus an equivalence is already known. Show the example genuinely crosses the excluded locus and control flatness of the family. | [ZO] [HM] [FS] |
| <a id="idea66"></a>66 | **Lang–Trotter for a fixed nonzero trace**<br>Problem · Zeros and primes · Long · 1976 | Prove the predicted asymptotic for primes with aₚ(E)=a for a fixed non-CM elliptic curve and an admissible nonzero integer a. | Interpolate from a smoothed interval of traces to congruence-restricted intervals, keeping the local density and the archimedean density in the same calculation. | Sato–Tate controls fixed regions. A singleton is at the lattice scale, where a uniform absolute error can exceed the entire main term. | [LT] [AV] |
| <a id="idea67"></a>67 | **A regulator comparison in higher weight**<br>Theory · Synthetic cohomology · Reach | Extend the comparison of real path integrals and finite Selmer determinants to a higher-weight modular summand with an explicitly given motivic class. | On one Kuga–Sato variety compare an Eisenstein or diagonal class under the real and syntomic regulators. Fix the rational structure and every boundary term. | A period ratio determines only a scalar up to rational factors. To reach an integral formula one needs the same lattice in both calculations. | [SIII] [GP] [BK2] |
| <a id="idea68"></a>68 | **Beilinson–Bloch in analytic rank two**<br>Problem · Motives and cycles · Long · 1980s | Relate the order of central vanishing of an odd-weight motivic L-function to the rank of the corresponding homologically trivial Chow group in the predicted summand. | For a root-number +1 triple-product motive with a double zero, seek two independent projected cycles with a nonsingular height matrix. | Exhibiting two classes gives a lower bound. An upper bound requires a separate argument controlling the whole projected group. | [GP] [YZ] |
| <a id="idea69"></a>69 | **An independence-of-ℓ test for the full embedding**<br>Theory · Automorphy · Pilot | Refine abstract isomorphism of connected monodromy groups to conjugacy in the ambient general linear group for reducible systems. | Take two isotypic blocks interchanged by components. Use tensor constructions with distinguished idempotents to recover the relative central characters. | Dimension data of unmarked tensor powers may coincide for different embeddings. The irreducible connected-action case is already addressed in the new manuscript. | [AV] [SC] |
| <a id="idea70"></a>70 | **Ramified categorical trace**<br>Problem · Geometric Langlands · Reach · 2010s–2026 | Prove a geometric trace description of automorphic functions with level, including the action of the local Hecke algebra. | For a single Iwahori place in rank one compare the expected trace with the functions on the level stack, matching convolution by both simple reflections. | A trace on the unramified category or an eigenvalue decomposition cannot determine the necessary module structure at level. | [AR] [TB] [VL] |

<a id="r71"></a>

### Ideas 71–80

| Rank | Idea and classification | Target and rationale | First test | What could fail | Sources |
| --- | --- | --- | --- | --- | --- |
| <a id="idea71"></a>71 | **An arithmetic obstruction to extending a local price**<br>Theory · Tensor geometry · Pilot | Take spectral data on a fixed configuration and ask whether they extend to all points while satisfying the arithmetic comparison. | Start from the square, attach its centre and then the four side midpoints. Write the constraints from relabelling, merging, products and labelled sums. | Infeasibility on a finite collection is decisive for those assigned values. Feasibility alone does not supply a global functional. | [ET] |
| <a id="idea72"></a>72 | **Hasse–Weil continuation in higher dimension**<br>Problem · Automorphy · Long · 1950s–1970s | Obtain meromorphic continuation on the whole plane and a functional equation for a general abelian threefold over a number field. | Choose a genus-three Jacobian with full symplectic monodromy outside known automorphy theorems. Try to construct the duality taking s to 2−s on the determinant complex. | Nonvanishing for Re s > 1 and a germ at 1 leave the rest of the boundary untreated. Prove passage across an open vertical segment away from 1. | [SIV] [AV] [AB] |
| <a id="idea73"></a>73 | **A product formula for the loss from a sharp cutoff**<br>Theory · Zeros and primes · Reach | Quantify the trade-off between the differentiability required by a smooth trace estimate and cancellation over intervals with endpoints. | Partition a dyadic interval into an interior and two boundary layers. Optimise their widths in terms of the order k of the derivative loss. Seek a gain from cancellation between layers. | Optimising a naive smoothing reproduces a known power loss. Improvement needs an estimate on differences of nearby windows. | [AV] [SO] |
| <a id="idea74"></a>74 | **The Hodge standard conjecture in positive characteristic**<br>Problem · Motives and cycles · Long · 1960s | Prove the predicted sign of the intersection pairing on primitive algebraic classes beyond the cases controlled by lifting or abelian motives. | In middle degree on a fourfold, separate classes lifting to characteristic zero from new primitive cycles. Bound the mixed intersection matrix by a Hodge-index inequality. | Positivity on the lifted part says nothing about the sign of its orthogonal complement. Test a class created only on the special fibre. | [ST] [HC] |
| <a id="idea75"></a>75 | **Local terms for categorical base change**<br>Theory · Geometric Langlands · Pilot | Measure the discrepancy between restriction of parameters and base change of a categorical kernel in the presence of ramification. | For a tamely ramified quadratic extension compare the two maps on one principal-series block and on the reducible special fibre, carrying the normalised intertwiner. | Spherical Satake parameters see only the generic equality. An exceptional summand could be supported entirely at the branch point. | [FS] [HM] [BA] |
| <a id="idea76"></a>76 | **GUE statistics for zeta zeros**<br>Problem · Zeros and primes · Long · 1970s–1990s | Prove the full local determinantal statistics of rescaled high zeros. Pair correlation fixes only the second statistic. | Target the connected three-level function for tests extending a known restricted-support range. Isolate terms involving three distinct primes or prime powers. | The three-cycle contribution is not determined by the pair law alone. In particular a kernel reconstructed only from absolute values loses phases. | [PC] [SI] |
| <a id="idea77"></a>77 | **Can a local Laurent comparison recover epsilon factors?**<br>Theory · Synthetic cohomology · Reach | Investigate whether the determinant of a local comparison carries a canonical phase once an additive character and a self-dual measure have been fixed. | Compare a tame character, its inverse and a ramified quadratic twist. Change the additive character and verify the predicted determinant factor. | Recovering the conductor or the absolute value falls short. Wild ramification is the next test if the tame normalisation works. | [SII] [AT] [FS] |
| <a id="idea78"></a>78 | **Geometric functoriality for a non-Levi embedding**<br>Problem · Geometric Langlands · Long · 2000s | Construct an automorphic kernel for the principal SL₂ into a higher dual group that agrees with spectral pushforward in a specified category. | For Sym³ into Sp₄, first compute the nilpotent support of the proposed transform on a reducible local system. Check two generating Hecke operators. | Composition of local systems is easy. A coherent pushforward can fail to preserve the required support or finiteness condition. | [GL] [GF] [NT] |
| <a id="idea79"></a>79 | **Track exceptional local types through symmetric powers**<br>Theory · Automorphy · Pilot | Define a local conductor-and-monodromy filtration on families of symmetric powers that remains computable across changes in inertia type. | For a two-dimensional parameter with a single wild break, compare Symᵐ before and after twisting. Derive exact jump positions when powers acquire inertia invariants. | A conductor formula for generic m misses exceptional residue classes. Test a scalar inertia character whose order divides m. | [NT] [BA] [CM] |
| <a id="idea80"></a>80 | **Lehmer’s tau conjecture**<br>Problem · Zeros and primes · Long · 1947 | Prove τ(n) ≠ 0 for every n ≥ 1 for the weight-twelve form Δ. Concentrate on the remaining prime-index obstruction. | Combine the local congruence restrictions at a fixed set of primes with a small-interval estimate for the normalised trace. Quantify any improvement on the exceptional set. | Even a density-zero set can be infinite. No finite batch of congruences establishes nonvanishing unless it rules out all residue classes. | [LE] [NT] [AV] |

<a id="r81"></a>

### Ideas 81–90

| Rank | Idea and classification | Target and rationale | First test | What could fail | Sources |
| --- | --- | --- | --- | --- | --- |
| <a id="idea81"></a>81 | **Quantitative comparison for filtered tensors**<br>Theory · Tensor geometry · Reach | Compare the cost of a placed tensor with the instability of the same tensor under a Hodge filtration. Determine which weighted flags have arithmetic meaning. | Use a tensor with two distinct filtration steps and a non-split integral extension. Compare the cost before and after passage to its associated graded object. | A filtration records no metric unless one is supplied. If the cost changes with the splitting, report precisely the additional norm data required. | [TE] [TR] [AD] |
| <a id="idea82"></a>82 | **The Broadhurst–Kreimer depth conjecture**<br>Problem · Motives and cycles · Reach · 1990s | Determine the depth-graded dimensions of multiple zeta values. An unfiltered basis in each weight does not compute the depth filtration. | Track the first cusp-form relation in weight twelve and its exceptional depth-four element. Seek an argument for a family of higher weights using period polynomials. | Repeated verification in low weights cannot control higher homology. State the injectivity or vanishing assertion that would make the pattern persist. | [MZ] [TR] |
| <a id="idea83"></a>83 | **A numerical test for arithmetic duality across the centre**<br>Theory · Synthetic cohomology · Pilot | Ask whether the synthetic complex at s admits a dual description at 2−s after including gamma factors and the conductor for a weight-one motive. | For an elliptic curve with split multiplicative reduction, derive the change of the local determinant and compare it to the completed functional equation. | Taking the known functional equation as the definition of the dual complex is circular. Construct the map from the local expansions. | [SIV] [AV] |
| <a id="idea84"></a>84 | **The global reciprocity conjecture**<br>Problem · Automorphy · Long · 1990s | Associate a cuspidal automorphic representation to an irreducible regular geometric Galois system beyond the polarised or potentially automorphic ranges. | Start with a non-polarisable three-dimensional compatible system over a CM field with distinct weights. Identify a concrete missing twisted functional equation. | Analytic prime cancellation in the right half-plane is weaker than a converse theorem. No implication to automorphy follows without continuation and growth. | [CM] [AV] [BK] |
| <a id="idea85"></a>85 | **A geometric comparison of trace formula kernels**<br>Theory · Geometric Langlands · Reach | Filter the geometric kernels in a trace formula by centralisers of singular elements. This could organise the boundary terms in beyond endoscopy. | For the GL₂ symmetric-square test separate the contribution of central elements from the regular orbital integrals. Match one singular distribution after Fourier transform. | An identity on regular semisimple test functions can miss a distribution supported on the discriminant. Keep a test supported near it. | [BE] [LM] [GF] |
| <a id="idea86"></a>86 | **Grothendieck’s period conjecture**<br>Problem · Motives and cycles · Long · 1960s | Prove that every algebraic relation among periods in a chosen motivic category comes from its algebraic tensor relations. Target a category outside known or claimed monodromy results. | Read off the predicted period torsor for a mixed extension of a non-abelian-type pure motive. Separate relations supplied by a family from those at a single special fibre. | A lower bound on transcendence degree for one family may miss fixed parts. The cycle-theoretic formulation also demands algebraicity of invariant tensors. | [TR] [HO] |
| <a id="idea87"></a>87 | **A theory of costs under extension of scalars**<br>Theory · Tensor geometry · Pilot | Quantify how much information is lost on passing from rational to integral tensors before using a two-error comparison. | Compare two denominator-clearing schemes on the same three-leg tensor at p and q. Determine whether a bounded denominator can become a linear loss under tensor powers. | Rescaling may preserve the geometric value and change the divisibility error. Keep both logarithmic denominators throughout the limiting argument. | [ET] [TE] |
| <a id="idea88"></a>88 | **The ratios conjecture**<br>Problem · Zeros and primes · Long · 2000s | Prove a two-over-two ratio asymptotic for zeta with a power saving and control at the scale of the mean zero spacing. | First bound the covariance of the two numerator shifts for denominators a fixed positive distance to the right of the line. Move them to a distance of order 1/log T. | A result with a fixed shift can lose all uniformity near a zero. Differentiation of an asymptotic requires a bound in a complex neighbourhood. | [RC] [VR] |
| <a id="idea89"></a>89 | **A categorical detector for cuspidality after transfer**<br>Theory · Automorphy · Reach | Compare primitivity of a transfer with the absence of a proper-Levi component of a spectral kernel. Calibrate against lifts whose isobaric decomposition is known. | Test the construction on symmetric powers of a dihedral form and on a non-CM holomorphic form. Compute the exact change in constant terms. | A zero constant term for one orbit cannot exclude all other parabolics. Include the extra summands created by self-twists. | [NT] [AR] [GL] |
| <a id="idea90"></a>90 | **The Bloch–Kato Tamagawa number conjecture**<br>Problem · Motives and cycles · Long · 1990 | Give the exact integral special-value formula for higher-weight motives with nontrivial Selmer rank, beyond abelian varieties. | Fix a modular motive of weight greater than two and a critical twist with rank two. Isolate one bad prime and compare the predicted lattice index and regulator. | A rational period relation leaves an undetermined factor at precisely the primes of interest. Account for torsion in all degrees. | [BK2] [SIII] [BM] |

<a id="r91"></a>

### Ideas 91–100

| Rank | Idea and classification | Target and rationale | First test | What could fail | Sources |
| --- | --- | --- | --- | --- | --- |
| <a id="idea91"></a>91 | **Predict how many prime tests determine an orbit**<br>Theory · Zeros and primes · Pilot | Convert a weighted Gram estimate into a quantitative test distinguishing automorphic parameters up to a prescribed analytic conductor. | For two representations outside common norm twists, determine how the first distinguishing unramified prime depends on the least eigenvalue of the smoothed sum. | Existing effective multiplicity-one results set the benchmark. A new result must improve conductor dependence or work for a larger simultaneous family. | [SO] [AV] |
| <a id="idea92"></a>92 | **A global Poisson formula for reductive monoids**<br>Problem · Geometric Langlands · Long · 1990s | Prove the global summation identity for a nonstandard L-monoid with all boundary distributions, a route to new functional equations. | Pick a specific symmetric-power representation and match the unramified basic function, one ramified transform and the archimedean Mellin factors. | Having local Schwartz spaces does not supply a global identity. State the missing singular terms and convergence domain explicitly. | [LM] [BE] |
| <a id="idea93"></a>93 | **Relative cycle classes with an obstruction to lifting**<br>Theory · Motives and cycles · Pilot | Define an obstruction to deforming an algebraic correspondence from a good reduction to a family. Require a composition law for correspondences. | Begin with graphs of endomorphisms of a special abelian fibre. Compare the obstruction to lifting the graph with preservation of the varying Hodge filtration. | A special fibre can have more endomorphisms than its generic fibre. Any automatic lifting claim must fail on this control. | [HO] [TR] |
| <a id="idea94"></a>94 | **Modularity over general number fields**<br>Problem · Automorphy · Long · 1970s | Obtain an actual GL₂ automorphic representation for every elliptic curve over a number field, with the correct bad factors. | Take an elliptic curve over a mixed-signature cubic field with no descent to ℚ. Identify the obstruction to finding its eigenpacket in cuspidal cohomology or the analytic spectrum. | Totally real base change, imaginary quadratic results and analytic continuation near 1 do not supply the desired automorphic form. | [OI] [BA] [AV] |
| <a id="idea95"></a>95 | **A common determinant for local and global heights**<br>Theory · Synthetic cohomology · Reach | Seek a refinement of the synthetic height comparison that retains individual local heights with their reciprocity ambiguities. | Move a divisor representative by a rational function. Derive the local logarithmic changes from the comparison complex before summing over places. | The global product formula can hide an arbitrary redistribution of local terms. Fix a rigidification and check functoriality under a finite extension. | [SIII] [AD] |
| <a id="idea96"></a>96 | **Grothendieck’s section conjecture**<br>Problem · Motives and cycles · Long · 1980s | Show that a section of the full arithmetic étale fundamental group of a proper hyperbolic curve over a number field comes from a rational point in the remaining global cases. | For a positive-rank genus-two Jacobian over a mixed-signature field, test whether all nonabelian neighbourhoods force the same global point from the local section points. | Finiteness of the Tate–Shafarevich group gives strong abelian information. A point in a profinite completion need not be a rational point of the curve. | [SE] [OI] [G2] |
| <a id="idea97"></a>97 | **A variational formula for the best common law**<br>Theory · Tensor geometry · Reach | Determine whether simultaneous adelic comparison has a dual formulation as an extremum over finite collections of weighted tensor tests. | Prove a minimax formula with a finite alphabet, primes and scales. Determine conditions for tightness as the alphabet and the number of scales grow. | An interchange of limit and supremum could change the value. Produce a sequence witnessing failure if compactness is absent. | [AD] [ET] |
| <a id="idea98"></a>98 | **Hardy–Littlewood prime pairs**<br>Problem · Zeros and primes · Long · 1923 | Prove the asymptotic for p and p+4 both prime, with the predicted singular series. The ratios route specifies a stringent uniformity target. | Use Lee’s two-over-two criterion. First seek the required error averaged over short boxes of imaginary shifts, then calculate the cost of recovering individual shifts. | RH does not provide the four-shift estimate. Bounds with fixed imaginary parts lose the oscillation used in the argument. | [HL] [RC] [VR] |
| <a id="idea99"></a>99 | **A gluing principle for low-complexity Hecke correspondences**<br>Theory · Geometric Langlands · Long | Find a small collection of modifications and relations that determines a Hecke-compatible functor on a larger category, inspired by Grothendieck’s work on groupoids. | For a rank-one group specify one modification, its duality maps and the three-leg associativity constraint. Check independence of the two paths around the four-leg pentagon. | Low-arity relations need not imply higher coherence. A nontrivial automorphism around the pentagon would identify a missing generator. | [G2] [VL] [FS] |
| <a id="idea100"></a>100 | **The standard conjecture D**<br>Problem · Motives and cycles · Long · 1960s | Prove that numerical and homological equivalence agree for algebraic cycles in general, for a specified Weil cohomology. | In the middle dimension of a smooth fourfold, choose a subspace generated by known correspondences. Look for a cohomologically nonzero vector orthogonal to every algebraic test in an enlarged span. | A radical for a small intersection matrix may disappear after adding cycles. Certify completeness of the span or construct a separating correspondence. | [ST] [HC] [AV] |

<a id="sources"></a>

## Annotated sources

The 66 sources below identify the evidence, mathematical background and published questions behind the proposals. The ranking and proposed first tests are my assessment.

### Grothendieck and geometric Langlands

**[G1]** — Grothendieck · Récoltes et Semailles. The twelve themes and the account of sites and topoi, especially P40–41. English translation.

**[G2]** — Grothendieck · Esquisse d’un programme, 1984. §2. Invariant sets of base points, groupoids, generators and gluing of the Teichmüller tower.

**[G3]** — Colin McLarty · The Rising Sea, 2003. Grothendieck’s account of generality, with a historical reading of the Weil conjectures.

**[VL]** — V. Lafforgue · Shtukas for reductive groups. The global parameter decomposition, excursion operators and multiple modifications.

**[FS]** — Fargues & Scholze · Geometrization of the local Langlands correspondence. Bundles on the Fargues–Fontaine curve, geometric Satake and spectral action.

**[GL]** — Gaitsgory & Raskin · Geometric Langlands V. The final paper of the unramified proof series. Multiplicity one for an irreducible local system.

**[GC]** — Gaitsgory & Raskin · Positive characteristic from characteristic zero. The result concerns a union of connected components in the restricted setting.

**[GF]** — Gaitsgory, Lafforgue & Raskin · Tempered vs generic functions. The support filtration on unramified automorphic functions and its analytic interpretation.

**[AR]** — Gaitsgory, Lafforgue & Raskin · Unramified Arthur–Ramanujan. Read §§0.1.11, 0.4.9 and 0.7.2–6 for comparisons and explicit questions. December 2026.

**[YZ]** — Yun & Zhang · Shtukas and the Taylor expansion of L-functions II. Heegner–Drinfeld cycles, modifications and derivatives in the function-field setting.

**[TB]** — Tame local Betti geometric Langlands. A local tame benchmark. Wild and global comparisons require additional input.

**[HM]** — Hansen & Mann · The categorical local Langlands conjecture. Reduction for GLₙ with an enhanced Whittaker–Eisenstein compatibility hypothesis.

**[ZO]** — Zou · Categorical local Langlands for GLₙ with integral coefficients. Equivalence and exactness on the Langlands–Shahidi locus.

**[MI]** — Scholze · Geometrization of local Langlands, motivically. Independence of ℓ for the parameters constructed with Fargues.

### Automorphy and Galois representations

**[NT]** — Newton & Thorne · Symmetric power functoriality for Hilbert modular forms. Regular weights over totally real fields. See also the earlier holomorphic forms papers.

**[N2]** — Newton & Thorne · Symmetric power functoriality II. The holomorphic theorem, following the initial level-one and related cases.

**[BA]** — Clozel, Newton & Thorne · Non-abelian base change. Symmetric powers of non-CM holomorphic forms of weight at least two to totally real extensions.

**[BC]** — Boxer, Calegari, Gee, Newton & Thorne · Bianchi modular forms. Ramanujan and Sato–Tate through potential automorphy of symmetric powers.

**[CM]** — A’Campo, Hevesi, Thorne & Whitmore · Local–global compatibility at p. §1.1 distinguishes the version retaining N from the semisimplified version. July 2026.

**[CS]** — A’Campo, Hevesi, Thorne & Whitmore · Adjoint Bloch–Kato Selmer groups. Image and purity hypotheses in the main theorem. Rational coefficient vanishing. July 2026.

**[FM]** — Thorne · Towards the Fontaine–Mazur conjecture for GL₂. Potential modularity, ordinary types and control by deep congruences. August 2026.

### Number theory and verification records

**[AN]** — Anthropic · Claude’s progress on the Riemann hypothesis. 10 August. The earlier 67.2% critical-line result is distinct from the later Lean proof.

**[LA]** — Lamzouri · Simple zeros on the critical line. September. A different proof giving more than 67.25% simple and on the line.

**[VR]** — Sutherland · Independent checks of Dirichlet GRH. The November Alpöge–Claude announcement, theorem statements and verification files.

**[VA]** — Sutherland · Alpöge–Anonymous–Claude results. December. Checks for 41 statements, including Artin holomorphy. See the statement files.

**[VE]** — Sutherland · Extended Riemann hypothesis. OpenAI family 384. Distinguishes the Dedekind, Hecke and Artin assertions.

**[VB]** — Sutherland · Weak BSD and related results. Family 386 checks repeated on 24 December. The independent checks here predate family 387.

**[AX]** — Axiom Math · Extended RH for totally real fields. A November adaptation of the theta-lift determinant method. Check cited inputs separately.

**[LI]** — Baiying Liu · Alternative proof of extended RH. A proposed hybrid of covolumes and tensor comparison. December 2026.

**[ET]** — Tokuhiro Eto · The Integers We Thought We Knew. §§7–9. Square problem, Questions L and M, distinct quantifiers in the arithmetic comparisons.

**[SO]** — Keiju Sono · Criteria for quasi-RH for automorphic L-functions. Matrix criterion, Problem 5.1 and §7.3. The paper identifies two separate obstacles.

### OpenAI research releases

**[OI]** — OpenAI · Manuscript catalogue. Especially families 010, 014, 019, 030, 032 and 069. Treat these as separate claims with separate scopes.

**[OH]** — OpenAI · Version history and withdrawals. Check release chronology, the older withdrawals and the change from family 386 to 387.

**[TE]** — OpenAI · Arithmetic tensor geometry. Planar placement, cost of shared labels and the two-error theorem. December 11 edition.

**[AD]** — OpenAI · Simultaneous adelic comparison. Theorem 1.3 and the order of quantifiers for tensors, scales and primewise laws. December 14.

**[TR]** — OpenAI · Family 382 formal scope. Transcendence and zeta statements. See the explicit exclusions for general comparison theorems.

**[SI]** — OpenAI · Synthetic arithmetic cohomology I. Frame rules, reflection, forest theorem and the paragraph on graphs with cycles. Source version of 25 December.

**[SII]** — OpenAI · Synthetic arithmetic cohomology II. Comparison with Galois localisation diagrams for finite coefficients and Kummer conditions.

**[SIII]** — OpenAI · Synthetic arithmetic cohomology III. Paths, periods, heights and Selmer determinants for comparing leading terms.

**[SIV]** — OpenAI · Synthetic arithmetic cohomology IV. Continuation to the centre and modulus of the leading coefficient. See the definition of an arriving branch.

**[AV]** — OpenAI · BSD for abelian varieties over number fields. §1 on Frobenius sums, higher degrees, functional equations and the role of polarisation. Manuscript scope.

**[AT]** — OpenAI · Artin twists and equivariant BSD. Introduction on phase and equivariant BSD. The general integral comparison remains open there.

**[SC]** — OpenAI · Family 387 formal scope. 25 December. Untwisted leading terms, twisted ranks, Sato–Tate, monodromy and cyclotomic qualifications.

**[AP]** — OpenAI · Artin holomorphy and positive interpolation. Interpolation of spectral data with one-sided support. Part of the December 25 release.

### Further conjectures and comparisons

**[BM]** — Burns & Macias Castillo · Refined conjectures of BSD type. Conjecture 3.3 and the connection to integral equivariant Tamagawa numbers.

**[AB]** — Boxer, Calegari, Gee & Pilloni · Abelian surfaces. Potential modularity over totally real fields. A lower-dimensional benchmark for continuation.

**[BK]** — Cogdell & Piatetski-Shapiro · Converse theorems and functoriality. What twisted L-functions have to supply to produce automorphic representations.

**[BK2]** — Tamagawa numbers and Kolyvagin’s conjecture for modular motives. Higher-weight Selmer groups and the role of regulator and Abel–Jacobi assumptions.

**[GP]** — Li & Liu · Chow groups and L-derivatives for unitary groups. Arithmetic theta lifts, height formulae and the Beilinson–Bloch setting.

**[BE]** — Beyond endoscopy for the symmetric square. The simple trace formula case, for comparison with the proposed boundary construction.

**[LM]** — Schwartz spaces on L-monoids. The non-archimedean theory and its scope. Local input to the global Poisson question.

**[PW]** — Partial weight one modularity. Mod p Hilbert modular forms and partial weight one. A comparison for singular weights.

**[MA]** — Density theorems for exceptional eigenvalues. Kuznetsov bounds for exceptional Hecke and Laplace eigenvalues on congruence quotients.

**[HO]** — Voisin · Hodge loci and absolute Hodge classes. Distinctions between horizontal classes, specialisation and algebraic cycles.

**[HC]** — Ancona · Standard conjectures for abelian fourfolds. A positive-characteristic comparison for the sign of the intersection pairing.

**[ST]** — Milne · On the Tate and standard conjectures over finite fields. Relations between cycle classes, realisations, numerical equivalence and standard conjectures.

**[SE]** — The section conjecture for projective Fermat curves. A special result over ℚ. Compare the local and modular cases in the OpenAI catalogue.

**[MZ]** — Brown · Depth-graded motivic multiple zeta values. Period polynomials, exceptional elements and the depth-graded conjecture.

**[LE]** — Variants of Lehmer’s speculation for newforms. Vanishing of Fourier coefficients and the prime-index problem.

**[LT]** — Lang–Trotter phenomena and unlikely intersections. Related fixed-trace questions and the distinction between local conditions and exact equality.

**[PC]** — Pair correlation, variations on a theme. Background, the Fourier support barrier and the relation to the explicit formula.

**[ZM]** — De Faveri & Pandey · The sixth moment of zeta. October 2026 large-value estimates. The conjectural asymptotic is a separate target.

**[TD]** — The sixth moment and ternary additive divisor sums. Reduction to an additive divisor problem with the required averaging over shifts.

**[WG]** — Qihang Wang · Coupling nearby heights in the sixth moment. December 2026. The normalisation and a comparison over nearby heights.

**[RC]** — Averages of ratios of zeta and correlations of divisor sums. How correlations arise in shifted-ratio calculations.

**[HL]** — SeungJu Lee · The Hardy–Littlewood asymptotic for p and p+4. Conditional on a uniform two-over-two ratios estimate with specified shift ranges.

[G1]: https://jacksontvandyke.com/notes/ReS/recoltes_et_semailles.pdf
[G2]: https://webusers.imj-prg.fr/~leila.schneps/grothendieckcircle/EsquisseEng.pdf
[G3]: https://www.cse.iitk.ac.in/users/nitin/courses/CS688-2022-23-II/pdfs/the-rising-sea.pdf
[VL]: https://arxiv.org/abs/1803.03791
[FS]: https://arxiv.org/abs/2102.13459
[GL]: https://arxiv.org/abs/2409.09856
[GC]: https://arxiv.org/abs/2508.02237
[GF]: https://arxiv.org/abs/2603.26925
[AR]: https://arxiv.org/abs/2612.29494
[YZ]: https://arxiv.org/abs/1712.08026
[TB]: https://arxiv.org/abs/2501.14157
[HM]: https://arxiv.org/abs/2606.00983
[ZO]: https://arxiv.org/abs/2504.06499
[MI]: https://arxiv.org/abs/2501.07944
[NT]: https://arxiv.org/abs/2212.03595
[N2]: https://arxiv.org/abs/2009.07180
[BA]: https://arxiv.org/abs/2312.01774
[BC]: https://arxiv.org/abs/2309.15880
[CM]: https://arxiv.org/abs/2607.11763
[CS]: https://arxiv.org/abs/2607.11769
[FM]: https://arxiv.org/abs/2608.07186
[AN]: https://www.anthropic.com/research/riemann-zeta
[LA]: https://arxiv.org/abs/2609.02882
[VR]: https://math.mit.edu/~drew/grh/
[VA]: https://math.mit.edu/~drew/alpoge-anon-claude/
[VE]: https://math.mit.edu/~drew/erh/
[VB]: https://math.mit.edu/~drew/openai-bsd/
[AX]: https://hexagonmath.org/2611.01389v1
[LI]: https://arxiv.org/abs/2612.21460
[ET]: https://arxiv.org/abs/2612.39031
[SO]: https://arxiv.org/abs/2612.41354
[OI]: https://github.com/openai/math/blob/main/CONTENTS.md
[OH]: https://github.com/openai/math/blob/main/history.md
[TE]: https://github.com/openai/math/blob/main/preprints/Arithmetic-tensor-geometry-December-11-2026/build/main.tex
[AD]: https://github.com/openai/math/blob/main/preprints/Simultaneous-adelic-comparison-and-arithmetic-tensor-geometry-December-14-2026/build/main.tex
[TR]: https://github.com/openai/math/blob/main/lean/docs/382.md
[SI]: https://github.com/openai/math/blob/main/preprints/Synthetic-arithmetic-cohomology-I-Construction-and-Riemann-Roch-December-25-2026/build/main.tex
[SII]: https://github.com/openai/math/blob/main/preprints/Synthetic-arithmetic-cohomology-II-Comparison-to-Galois-cohomology-December-25-2026/build/main.tex
[SIII]: https://github.com/openai/math/blob/main/preprints/Synthetic-arithmetic-cohomology-III-Periods-heights-and-regulators-December-25-2026/build/main.tex
[SIV]: https://github.com/openai/math/blob/main/preprints/Synthetic-arithmetic-cohomology-IV-L-functions-of-abelian-varieties-December-25-2026/build/main.tex
[AV]: https://github.com/openai/math/blob/main/preprints/The-Birch-and-Swinnerton-Dyer-conjecture-for-abelian-varieties-over-number-fields-December-25-2026/build/main.tex
[AT]: https://github.com/openai/math/blob/main/preprints/Artin-twists-and-the-equivariant-Birch-and-Swinnerton-Dyer-conjecture-December-25-2026/build/main.tex
[SC]: https://github.com/openai/math/blob/main/lean/docs/387.md
[AP]: https://github.com/openai/math/blob/main/preprints/Artin-holomorphy-and-positive-interpolation-December-25-2026/build/main.tex
[BM]: https://arxiv.org/abs/1909.03959
[AB]: https://arxiv.org/abs/1812.09269
[BK]: https://arxiv.org/abs/math/0304230
[BK2]: https://arxiv.org/abs/2211.04907
[GP]: https://arxiv.org/abs/2006.06139
[BE]: https://arxiv.org/abs/2607.25383
[LM]: https://arxiv.org/abs/2607.28507
[PW]: https://arxiv.org/abs/2603.02014
[MA]: https://arxiv.org/abs/1609.06740
[HO]: https://arxiv.org/abs/math/0605766
[HC]: https://arxiv.org/abs/1806.03216
[ST]: https://arxiv.org/abs/1907.04143
[SE]: https://arxiv.org/abs/2612.37200
[MZ]: https://arxiv.org/abs/1301.3053
[LE]: https://arxiv.org/abs/2005.10354
[LT]: https://arxiv.org/abs/2605.00759
[PC]: https://arxiv.org/abs/2502.20569
[ZM]: https://arxiv.org/abs/2610.01035
[TD]: https://arxiv.org/abs/1610.04977
[WG]: https://arxiv.org/abs/2612.15262
[RC]: https://arxiv.org/abs/1611.09198
[HL]: https://arxiv.org/abs/2610.32672
