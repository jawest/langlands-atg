# Langlands and arithmetic tensor geometry

**A research agenda from five distinct source texts · 27 December 2026**

The most promising common question is **what information survives when a representation, a lattice or a correspondence is replaced by a numerical cost?** The square experiment shows that addition can raise that cost. A local lattice example shows that taking rank can erase the whole depth of a congruence. A character calculation shows why even an ideal positive cost would miss some Hecke eigenvalues.

These examples suggest a concrete design. Keep the equivariant map and its composition law, choose the integral data when arithmetic matters, and attach an inequality to each operation. The first test for any proposed geometry is whether that inequality gives the same prediction after a change of coordinates, factorisation or field.

**70 projects** are organised below, with **29 theory-building proposals** and **41 problem-solving opportunities**. Every numbered row in the three long lists has one primary entry, as does each of the six priorities and five pillars in the shorter texts. The table labels describe the proposed work. They make no claim that every cited conjecture remains open in its original form.

## Where to start

| Priority | Project | A result worth bringing back |
|---|---|---|
| 1 | [01 · Symmetric square](#project-01) | Improve one endpoint of the current interval with explicit maps or a uniform inequality. Keep this as the common benchmark for both research lanes. |
| 2 | [02–04 · Equivariant operations](#project-02) | A comparison between two definitions of tensor restriction, with one Satake relation that the comparison preserves and one test where it fails. |
| 3 | [11 · Lattices and placed tensors](#project-11) | One determinant computed both ways with all local normalisations and errors. An explicit discrepancy would be valuable. |
| 4 | [19 · Monodromy](#project-19) | Recover a Jordan partition from independent geometric probes and identify which eigenvalue labels still need to be supplied. |
| 5 | [14–15 · Periods](#project-14) | A normalised local inequality that survives rescaling at a bad place. This would give a concrete input for relative Langlands. |
| 6 | [29–30 · Growing symmetric powers](#project-29) | A bound uniform in the highest weight with an explicit derivative loss, strong enough to test a shrinking interval. |

The [repository README](https://github.com/jawest/langlands-atg/blob/main/README.md) records the parallel work on project 01. The suggested split gives Codex a constructive lower-bound search and Neon an independent proof audit and upper-bound test. Projects 02–04 can start without waiting for a sharp constant.

## Three calculations that separate the proposals

### A. The same representation, two different questions

Let $V=\mathbb Q^2$, $W=\operatorname{Sym}^2V$ and $w=2\sqrt2$. Fix an ATG flat $F$ on a square of diagonal length 2 with opposite inputs and opposite outputs. For equivariant endomorphisms $A,B$ of $W^{\otimes2}$, consider the supremum of $F(A+B)-\max\{F(A),F(B)\}$ over nonzero terms. The [symmetric-powers note](https://github.com/jawest/langlands-atg/blob/main/paper/Symmetric-powers-ATG.md) gives

$$
4\log 3-w\log 4\ \le C(W,F)\le (4-w)\log3.
$$

The interval is approximately $[0.47341658,1.28710436]$ in natural-log units. The note proves that the edge pairings minimise the individual cost and the diagonal pairing maximises it. For $W$ these three pairings are linearly independent. The cheap pair therefore cannot be subtracted to produce the diagonal as it can for $V$. This is the difference between knowing the range of a function and understanding its behaviour under addition.

**A distinction for project 02.** The note restricts the input tensors to equivariant maps. Its proof permits general linear restrictions on individual legs. Requiring those restrictions themselves to intertwine a group action changes the problem. In particular the weight projections in the entropy argument need a fresh justification. First define which auxiliary representations and contractions are allowed.

### B. Why positivity cannot by itself parametrise Satake eigenvalues

The five-pillar memo suggests identifying positive points of a semiring with Satake parameters. Test the simplest interpretation on the semiring of actual finite-dimensional algebraic representations of $\mathrm{SL}_2$ in characteristic zero. Let a unital semiring map to $\mathbb R_{\ge0}$ take $V$ to $t$ and $\operatorname{Sym}^mV$ to $x_m$. The Clebsch–Gordan rule gives

$$
x_0=1,\qquad x_1=t,\qquad t x_m=x_{m+1}+x_{m-1}\quad(m\ge1).
$$

For $0\le t<2$, write $t=2\cos\theta$ with $0<\theta\le\pi/2$. The recurrence gives $x_m=\sin((m+1)\theta)/\sin\theta$. Choose $m+1=\lfloor\pi/\theta\rfloor+1$. The numerator is then negative. Thus positivity in every degree forces $t\ge2$. Yet the compact parameter $\operatorname{diag}(i,-i)$ has trace 0 on $V$ and trace $-1$ on its symmetric square.

**What survives.** Keep the complex character and the nonnegative bound as two pieces of data. On the compact torus the elementary bound is $\lvert\chi_m\rvert\le m+1$ because the trace is a sum of $m+1$ unit complex numbers. Project 03 asks which refinements survive convolution. This calculation rules out the direct identification above. It does not classify spectra of other preorders.

### C. An arithmetic control and a monodromy control

For $r\ge1$ put $T_r=\operatorname{diag}(1,p^r)$. Every $T_r$ has rational rank two and rank one modulo $p$. The two-site rational cost at distance $a$ is always $a\log 2$. But the cokernel over $\mathbb Z_p$ has length $r$. Any proposed refinement in projects 07 and 20 should specify exactly how it retains that extra integer.

For a nilpotent operator $N$ with block sizes $b_j$, put $k_r=\dim\ker N^r$ and $k_0=0$. Each block contributes $\min(r,b_j)$, so $k_r-k_{r-1}$ counts blocks of size at least $r$. In rank three the pairs $(k_1,k_2)$ distinguish $(3)$, $(2,1)$ and $(1,1,1)$ by giving $(1,2)$, $(2,3)$ and $(3,3)$. This is the elementary part of project 19. The research problem is to obtain those measurements from geometric data independently of the parameter one wants to recover.

## How to read the catalogue

**T** denotes a construction or general principle. **P** denotes a problem with a proposed first test. Projects 01–16 are the most direct ATG work. Projects 17–49 give possible applications or comparisons. Projects 50–60 ask what larger machinery would have to explain. Projects 61–70 preserve more distant suggestions and specify the missing link before treating them as Langlands applications.

The source codes are links to the original rows in the [raw archive](https://github.com/jawest/langlands-atg/tree/main/ideas). The numbers refer to different lists. For example, L34 is about four Satake factors, G34 is about arithmetic circuits, and A34 is about wild ramification. Search for a code such as **G24** to find its primary project.

| Codes | Archived text | Contribution |
|---|---|---|
| L1–L100 | [One hundred problems and constructions](https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md) | Ranked projects, controls and worked examples. |
| A1–A54 and B1–B46 | [Langlands, ATG and the 2026 RH results](https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md) | Theories, open problems and a comparison of proof methods. |
| G1–G100 | [Grothendieck-style synthesis](https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md) and its [identical copy](https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities%20%281%29.md) | Proposed general structures and long-range targets. |
| S1–S6 | [Langlands with ATG](https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-with-ATG%281%29.md) | Six priorities and the worked Satake square. |
| M1–M5 | [Five-pillar memo](https://github.com/jawest/langlands-atg/blob/main/ideas/langlands_with_arithmetic_tensor_geometry_atg.md) | Pillars I–V, including the equivariant spectrum proposal tested above. |

The two Grothendieck uploads are byte-identical. Both names are preserved in the archive and their rows enter the catalogue once. The two source files with L and S codes match the corresponding root notes. The five-pillar memo uses the numbering of G. The root symmetric-powers note supplies the follow-up results in calculation A and is outside the count of 300 original list entries.

**Evidence policy.** The inputs disagree about the scope of several reported 2026 results. Their source links and status language are preserved in the archive. This synthesis does not independently certify those claims. Projects distinguish a preprint from its checked statements, a formal result from a proposed application, and a theorem about one flat from a theorem about every flat. In particular, Artin holomorphy and strong Artin automorphy are different targets. The equivariant integral BSD question also retains data that scalar equalities can lose.

| Projects | Section |
|---|---|
| 01–08 | [Equivariant tensors and Hecke operations](#section-1) |
| 09–16 | [Adelic comparison, periods and lattices](#section-2) |
| 17–28 | [Automorphy, local structure and trace formulas](#section-3) |
| 29–38 | [Frobenius statistics, analytic estimates and zeros](#section-4) |
| 39–49 | [Determinants, cohomology and motivic information](#section-5) |
| 50–60 | [Geometry over number fields and proof reconstruction](#section-6) |
| 61–70 | [Further tests and neighbouring problems](#section-7) |

<a name="section-1"></a>

## 1. Equivariant tensors and Hecke operations

| ID | Research question | First test | Sources |
|---|---|---|---|
| <a name="project-01"></a>P01 | **The symmetric square**<br>Find the largest loss under addition on four copies of the three-dimensional irreducible. The individual extrema alone leave a gap. | Improve the lower bound with a single pair of summands or prove a strict upper bound for one flat. Test both edge flattenings. | [L5], [L34], [S1] |
| <a name="project-02"></a>T02 | **Which maps are allowed?**<br>Compare an ordinary flat evaluated on invariant tensors with a theory whose local changes of basis and restrictions must intertwine the group action. | For the standard and adjoint representations of $\mathrm{SL}_2$, list the local operations in the square proof. Identify the first one that fails equivariance and try to replace it. | [G3], [G4], [G12], [M5] |
| <a name="project-03"></a>T03 | **Positive costs and complex Satake parameters**<br>Determine when a nonnegative bound on size can coexist with a complex character recording a Hecke eigenvalue. | Prove a sharp majorisation for the characters of $\operatorname{Sym}^m V$ on a compact torus. Then evaluate the same characters on a real diagonal parameter outside the compact torus. See the calculation above. | [G10], [G25], [A12] |
| <a name="project-04"></a>T04 | **Composition of Hecke correspondences**<br>A price for evaluation and coevaluation should account for separating the two ends of a wire and should survive a change of factorisation. | Compute a closed loop, the two duality identities and two paths around the associativity pentagon. Compare the resulting bounds for the same external legs. | [L33], [L99], [S3] |
| <a name="project-05"></a>T05 | **The cost of geometry**<br>Ask whether the relative position of lattices can determine the placement, starting with the building of $\mathrm{PGL}_2$. | Compare a line, a tripod and two apartments sharing an edge. Test the labelled direct-sum rule and invariance under simultaneous basis change before proposing a formula from cuts. | [L22], [L54], [G20], [A16], [A19], [S4] |
| <a name="project-06"></a>T06 | **Local models for a global flat**<br>Which proposed values on a square extend to the whole plane? A finite obstruction would rule out an entire construction. | Add the centre and side midpoints. Record the consequences of merging, products and restrictions. Give a certificate for an inconsistency or a feasible finite table with its exact scope. | [L71], [A15], [G16], [G35] |
| <a name="project-07"></a>T07 | **Recovering integral depth**<br>Compare the geometric cost, an integral lattice index and a local valuation functional for a single map. | Change the lattice by a diagonal and then a unipotent matrix. Determine which data distinguish two maps with the same reduction and rational rank. Keep the Hodge filtration explicit. | [L81], [G8], [G14], [G17], [G44], [A17], [M2] |
| <a name="project-08"></a>P08 | **Does geometry force arithmetic comparison?**<br>Separate the existence of a suitable flat from a statement about every flat. Determine when a Liouville estimate can be made uniform in the alphabet. | Trace the role of the sum axiom through one tensor-power proof. Identify the first constant depending on the dimension and test whether it grows under powers. | [L13], [L23], [L59] |

<a name="section-2"></a>

## 2. Adelic comparison, periods and lattices

| ID | Research question | First test | Sources |
|---|---|---|---|
| <a name="project-09"></a>T09 | **A common law across places**<br>Compare prime-by-prime bounds with the existence of a single choice of local laws that works simultaneously for every tensor. | On two primes and a finite collection of tensors, derive a finite optimisation problem and its dual. Specify the compactness estimate needed to pass to infinitely many tests. | [L45], [L97], [A14], [G1], [G6] |
| <a name="project-10"></a>T10 | **Base change and induction**<br>Define a transformation rule for local costs when a tensor and its Galois conjugate descend to the ground field. | Use a quadratic extension with one split and one inert prime. Track local degrees, denominators and the archimedean metric before and after a tensor power. | [L7], [L87], [S5] |
| <a name="project-11"></a>T11 | **One calculation in two proofs**<br>Determine whether a theta-lattice estimate and a placed-tensor estimate measure the same determinant or merely share a proof pattern. | Use a rank-two Hermitian lattice. Compare one local index and the archimedean covolume under basis change. Repeat after tensoring, retaining the two arithmetic errors separately. | [L60], [G18], [G26], [A5], [A13] |
| <a name="project-12"></a>T12 | **The cost of divisibility**<br>Find the precise gain in prime-power divisibility per step of an auxiliary tower and the corresponding increase in size. | For one inert prime, tabulate the integral exponents and their smooth approximation. Test whether composition preserves the claimed error, including the floor terms. | [G13], [G38], [A2], [A8], [A27] |
| <a name="project-13"></a>T13 | **Positivity behind the estimates**<br>Ask which part of an auxiliary-lattice inequality follows from a positive intersection form and which part uses arithmetic input. | Reconstruct the degree and intersection pairing on a product of curves over a finite field. Test the proposed positivity on a two-dimensional space of functions. | [A1], [A3], [A43] |
| <a name="project-14"></a>T14 | **Norms of automorphic periods**<br>Use relative Langlands to choose the period and ATG to ask about its size. Local lines alone do not determine the value. | Choose a toric period on $\mathrm{GL}_2$. Fix measures and a test vector, compute one unramified and one ramified factor, then rescale the vector. State exactly what the proposed invariant predicts. | [G21], [G27], [A35], [M3] |
| <a name="project-15"></a>P15 | **Arithmetic periods and heights**<br>Ask whether the tensor construction can reproduce a local intersection contribution to an arithmetic period formula. | For a low-rank unitary pair, compare a single bad-place term of a height pairing with a derivative of a local orbital integral. Track the signs and the dependence on the test function. | [L20], [L95], [A36], [B30], [G59] |
| <a name="project-16"></a>T16 | **Equality and rigidity**<br>Assess whether small loss in an adelic comparison forces a structural factorisation of the tensor. | Solve the two-leg calculation with fixed elementary divisors. Add a third correlated index and separate slack in the chosen local law from slack in the geometric estimate. | [L63], [G2] |

<a name="section-3"></a>

## 3. Automorphy, local structure and trace formulas

| ID | Research question | First test | Sources |
|---|---|---|---|
| <a name="project-17"></a>P17 | **The middle nilpotent orbit**<br>Construct an automorphic description of the $(2,1)$ coefficient for $\mathrm{GL}_3$ and compare the two proposed filtrations. | On an Eisenstein object, apply a constant term and a $\mathrm{GL}_2$ coefficient. Test naturality under two modifications and evaluate the cone on an extension. | [L3], [L9], [L17], [L32] |
| <a name="project-18"></a>T18 | **Independent nilpotent actions**<br>Distinguish Weil–Deligne monodromy from the global Arthur action. Add component-group data when the centraliser is disconnected. | Use a tempered Steinberg example as a control. In an Iwahori block record the two gradings, then change level while holding the global orbit fixed. | [L12], [L27], [L43], [B27] |
| <a name="project-19"></a>P19 | **Recovering monodromy**<br>Test whether local–global compatibility can be upgraded from semisimplification to include the nilpotent operator and its Weil grading. | In rank three compute two kernel dimensions by nearby cycles independently of the local parameter. Compare the inferred Jordan blocks with the predicted ones. | [L2], [L8], [L44], [B43] |
| <a name="project-20"></a>T20 | **Integral patching**<br>Detect torsion and derived intersections that disappear after inverting the residue characteristic. | Compare two equal-rank deformation complexes with different torsion lengths. At one level-raising point test whether the proposed invariant detects the difference before patching. | [L16], [L24], [L38], [L65], [G24] |
| <a name="project-21"></a>P21 | **Beyond regular self-dual lifts**<br>Separate construction of a compatible system, potential automorphy and descent back to the original field. | Track Hodge–Tate multiplicities under one cyclic induction. Identify a precise obstruction to descent and test an irregular symmetric power over a CM field. | [L25], [L41], [L62], [G52], [A39], [B25], [B26] |
| <a name="project-22"></a>P22 | **Modularity over larger fields**<br>Work on an exceptional local type left out of a modularity argument for an elliptic curve or abelian surface. | Fix the base field, ordinary or nonordinary type and residual image. Isolate the exact local lifting or cohomological input that a higher Coleman method would have to supply. | [L94], [A40], [B23], [B24] |
| <a name="project-23"></a>P23 | **Tensor transfer and cuspidality**<br>Test functorial transfer against a concrete tensor product, including exceptional decompositions. | For $\mathrm{GL}_2\times\mathrm{GL}_4$, compare local factors and constant terms on induced and non-induced examples. Track all proper Levi contributions before claiming cuspidality. | [L46], [L78], [L89], [B21], [G51] |
| <a name="project-24"></a>P24 | **Reciprocity and descent**<br>Separate a global parameter, an automorphic realisation and analytic continuation of its associated function. | For a finite-image four-dimensional example, list the local factors, the character-induction identity and the additional evidence needed for strong Artin. Test descent on multiplicity spaces. | [L35], [L52], [L69], [L84], [G30], [G53], [B6] |
| <a name="project-25"></a>P25 | **Local Langlands with coefficients**<br>Compare two coefficient theories while retaining the integral or torsion information required by the application. | On a rank-two potentially semistable example, list the objects on each side and the compatible Hecke action. State the restricted comparison actually used. | [G28], [G57], [A37], [B29] |
| <a name="project-26"></a>P26 | **Wild ramification and fusion**<br>Relate local trace categories, Stokes data and global fusion in the presence of ramification. | Start with two modifications colliding at a tame point. Compare nearby cycles on both orders of fusion. Identify the first extra datum needed at a wild point. | [L51], [L58], [L70], [L75], [A34], [B28] |
| <a name="project-27"></a>T27 | **What a categorical trace forgets**<br>Identify the hypotheses under which a Hecke-compatible comparison can be recovered from its action on generators and extensions. | Start with a split and nonsplit extension with the same trace. Require a functor that separates them and compare the Betti and de Rham versions on that example. | [L49], [A31], [A32], [A41] |
| <a name="project-28"></a>P28 | **Trace formulas and boundary terms**<br>Test whether ATG can bound a specific remainder in beyond endoscopy while a separate signed invariant preserves cancellation. | Isolate one singular orbital term for $\mathrm{GL}_2$ and specify its tensor and test functions. For a symmetric-power monoid, match one ramified transform before global summation. | [L19], [L85], [L92], [G46], [G60], [A20], [A38], [M4] |

<a name="section-4"></a>

## 4. Frobenius statistics, analytic estimates and zeros

| ID | Research question | First test | Sources |
|---|---|---|---|
| <a name="project-29"></a>P29 | **Uniformity in the highest weight**<br>Determine how the constant and the smoothing norm in a Frobenius trace estimate grow with the representation. | For one non-CM elliptic curve, take $1\le m\le\log X$. Record the exact derivative order and local conductor contribution. Repeat along one highest-weight ray in genus three. | [L29], [L73], [L79], [G58], [S2] |
| <a name="project-30"></a>P30 | **Shrinking Frobenius targets**<br>Convert equidistribution into a statement that can distinguish a specified trace. | Compute how many characters are needed to resolve an interval of width $X^{-1/2}$ and insert the actual coefficient errors. Compare a fixed nonzero trace with the trace-zero problem for the Ramanujan form. | [L66], [L80], [G87] |
| <a name="project-31"></a>P31 | **Prime tests for automorphic forms**<br>Identify which matrix estimate would give an effective way to distinguish representations, then ask if it can exclude zeros for a Maass form. | Start with a two-by-two prime-coefficient Gram matrix. Bound its determinant after subtracting the main term and track the conductor. Exhibit any algebraic tensor used to represent the coefficients. | [L10], [L14], [L91], [A4], [B4], [S6] |
| <a name="project-32"></a>P32 | **Temperedness and subconvexity**<br>Determine whether local norm estimates can control either a Satake exponent or an analytic conductor loss. | Keep the finite-place Ramanujan bound and the archimedean Selberg gap separate. Test one complementary-series parameter against a proposed local inequality before claiming either conclusion. | [L53], [L57], [G54], [G55], [G74], [B22] |
| <a name="project-33"></a>P33 | **Continuation and zeros of larger families**<br>Specify which analytic properties a prime-sum estimate can give by itself and what still needs an independent functional equation. | For one higher-dimensional geometric Euler product, draw the domains of convergence, continuation and nonvanishing supplied by each hypothesis. Mark any remaining strip explicitly. | [L72], [G56], [B5] |
| <a name="project-34"></a>T34 | **Weil representation and metaplectic families**<br>Compare the oscillator representation used in a theta construction with the local data of a family of metaplectic forms. | Compute a local Fourier transform with fixed additive character and measure. Check whether the resulting sign agrees with the family symmetry used in the moment calculation. | [A6], [A7], [A42] |
| <a name="project-35"></a>P35 | **Simplicity and independence of zeros**<br>Distinguish stability of recovering a finite zero measure, density-one simplicity and linear independence of ordinates. | Compare a double atom with two nearby atoms on a finite set of tests. Quantify the spacing or tail assumption needed to distinguish them. Isolate forced central zeros in other families. | [L36], [L40], [G71], [G73], [B13] |
| <a name="project-36"></a>P36 | **Pair correlation and higher statistics**<br>Identify the first correlation that would distinguish a proposed arithmetic model from a random-matrix prediction. | State a two-point statistic with a specified Fourier support and a three-point statistic invisible to it. Locate exactly where the off-diagonal estimate is missing. | [L30], [L76], [G72], [A51], [B12] |
| <a name="project-37"></a>P37 | **Moments and ratios**<br>Determine whether a ratios formula with a quantified remainder is strong enough to survive coalescing shifts. | Differentiate only inside an explicit domain of uniformity and recover a known moment term before isolating the sixth-moment error. | [L48], [L88], [B14] |
| <a name="project-38"></a>T38 | **A spectral explanation of positivity**<br>Separate self-adjointness, spectral identification and the arithmetic trace identity in Hilbert–Pólya proposals. | Write a finite truncation of the suggested operator and specify its domain and trace weights. Check which part survives a change of cutoff without inserting zero locations by hand. | [G40], [A9], [A33], [B11] |

<a name="section-5"></a>

## 5. Determinants, cohomology and motivic information

| ID | Research question | First test | Sources |
|---|---|---|---|
| <a name="project-39"></a>T39 | **Riemann–Roch on a cycle**<br>Detect a term that vanishes on every tree but remembers composition around a loop. | On a triangle take the three-edge mixed difference with individual energies fixed. Reverse one sign and test additivity. Only then glue two triangles across an edge. | [L1], [L21], [L42], [L61] |
| <a name="project-40"></a>T40 | **Phases of determinant lines**<br>Refine identities of absolute values to isomorphisms of oriented determinant lines with a composition rule. | Remove two Euler factors in opposite orders, including a bad prime. Compute the commutator with signs. Test duality under reflection at the centre against the local epsilon factor. | [L6], [L18], [L31], [L77], [L83] |
| <a name="project-41"></a>P41 | **Integral equivariant BSD**<br>Recover the gluing data discarded by separate character identities. | For a cyclic extension of odd prime degree, compare the trivial and cyclotomic components at that prime before inverting it. Identify the residual congruence required of the determinant. | [L4], [L26], [B32], [G61] |
| <a name="project-42"></a>P42 | **Selmer complexes and special values**<br>Decide which finite comparison results can survive products and passage up a tower. | Test cup products and transition maps for one Selmer complex, then isolate the integral correction at 2. Compare the resulting determinant with the local Tamagawa term. | [L11], [L39], [L47], [L90], [B33], [G29], [G65] |
| <a name="project-43"></a>P43 | **Regulators and higher-rank heights**<br>Carry archimedean periods and local regulator factors through a change of basis in a higher-weight or rank-two example. | Compute the change of a regulator determinant and its predicted period factor. In rank two retain the off-diagonal height term and specify the kernel of the pairing. | [L67], [L68], [B34], [G66], [G68] |
| <a name="project-44"></a>T44 | **Extension data in a motivic realisation**<br>Construct an invariant that distinguishes a nonsplit one-motive from its associated graded while retaining the tensor comparison. | Use a Kummer extension and compare the extension class, regulator and scalar cost. State what must be remembered after semisimplification. | [L15], [L56], [A18], [G11] |
| <a name="project-45"></a>P45 | **Period identities and correspondences**<br>Separate a relation among numbers, a relation in a comparison algebra and an algebraic correspondence producing it. | Choose a CM example with known endomorphisms. Compute its period relation before and after passing to tensor powers. Locate any step requiring faithfulness of realisation. | [L37], [L86], [A44], [B40], [G19], [G67] |
| <a name="project-46"></a>P46 | **Cycle classes in families**<br>Identify the obstruction to lifting a special-fibre projector through a family. | Take a fibre with extra endomorphisms. Test preservation of the moving Hodge filtration and compare the predicted Tate and Hodge classes at the generic fibre. | [L28], [L50], [L55], [L93], [B37], [B38], [G45], [G62], [G63] |
| <a name="project-47"></a>P47 | **Standard conjectures for cycles**<br>Separate algebraicity of an inverse Lefschetz operator, positivity on primitive classes and equivalence of numerical and homological vanishing. | On one explicit correspondence algebra, compute the primitive intersection matrix, its radical and a candidate inverse operator. Record the exact implication each check supplies. | [L64], [L74], [L100], [B39], [G64] |
| <a name="project-48"></a>T48 | **Higher operations on multiple zeta values**<br>Test whether a proposed algebra of periods distinguishes relations that ordinary graded dimensions miss. | In a fixed weight and depth compare the predicted generators with the shuffle and stuffle relations. Identify the first residual relation that would require extra structure. | [L82], [G48] |
| <a name="project-49"></a>P49 | **Higher algebraic K-groups**<br>Identify the part of a proposed arithmetic trace formula sensitive to higher K-groups. Separate rational vanishing over finite fields from integral finite generation over arithmetic bases. | Compare the trace and the localisation sequence for a smooth curve and a removed point. Test where a torsion contribution disappears on tensoring with the rationals. | [G69], [G70] |

<a name="section-6"></a>

## 6. Geometry over number fields and proof reconstruction

| ID | Research question | First test | Sources |
|---|---|---|---|
| <a name="project-50"></a>T50 | **A minimum specification for an arithmetic shtuka**<br>List the legs, modifications, partial Frobenius maps and gluing laws required to import an excursion construction. | Work over a finite field first. Use a split torus on a curve with a nontrivial degree-zero class group or add nontrivial level structure. Recover a nonconstant character from two modifications, then list which operations have a number-field analogue. | [A21], [A22], [A29], [A30], [G22], [G23], [M1] |
| <a name="project-51"></a>T51 | **A common base for local theories**<br>Choose between proposed arithmetic spaces by testing a single descent diagram and a trace identity. | State the objects and morphisms needed for pullback, compactly supported pushforward and base change for one open–closed pair. Require the same boundary term at finite places and at infinity. | [A23], [A24], [A26], [G5], [G7], [G9], [G100] |
| <a name="project-52"></a>P52 | **Cyclotomic variation**<br>Distinguish integral gluing of characters, nonvanishing of a regulator and control in an Iwasawa tower. | Write one norm-compatible system across two conductor levels. Test integral divisibility and the change of local period before attempting a general Stark or main-conjecture statement. | [A25], [B31], [B35], [B36], [G83], [G84] |
| <a name="project-53"></a>P53 | **Anabelian tests**<br>Ask which information from a fundamental group is retained by a tensor construction and which section data are lost. | Compare two rational-point sections on a hyperbolic curve through successive quotients. Exhibit the first quotient that separates their conjugacy classes or a precise obstruction to separation. | [L96], [A53], [B42], [G43] |
| <a name="project-54"></a>P54 | **Vanishing curvature after reduction**<br>Which local data about a connection are needed to certify finite monodromy in characteristic zero? | Test a logarithmic rank-one connection with rational residues away from denominator primes. Identify the step that ceases to be scalar in rank two. | [B41] |
| <a name="project-55"></a>P55 | **Effective Diophantine bounds**<br>Convert geometric height comparisons into explicit dependencies on the field, bad places and auxiliary choices. | Reconstruct the function-field covering argument in a fixed family. For its number-field analogue write every ineffective step, including point counting and height comparison, before claiming a constant. | [A28], [A45], [A46], [A48], [B3], [G15], [G47], [G89] |
| <a name="project-56"></a>P56 | **Ranks and rational points**<br>Separate bounds for a curve under a rank hypothesis from bounds on ranks themselves. | For a family with explicit local conditions, compare the dimension of the image of the Selmer variety with the space of local points. State every bound that depends on the rank. | [A47], [B45], [G88] |
| <a name="project-57"></a>P57 | **Uniform Galois images**<br>Identify the arithmetic information needed to control exceptional primes for non-CM elliptic curves as the curve varies. | Choose one possible proper subgroup for the residual image. Translate it into a condition on Frobenius classes and list all constants that still depend on the curve. | [B44] |
| <a name="project-58"></a>P58 | **Counting rational points on Fano varieties**<br>Distinguish factors in a height asymptotic from the obstruction to existence of a rational point. | Choose a split example and a twist. Compare the predicted local densities after removing accumulating subsets, then identify the information the Brauer pairing adds. | [B46], [G90] |
| <a name="project-59"></a>T59 | **Resolution and specialisation**<br>Make a proposed tensor invariant functorial under a blowup over a mixed-characteristic base. | Calculate a regular chart, the exceptional divisor and the correction to the invariant. Check a second blowup in two orders before using the rule for singular models. | [G39], [G91] |
| <a name="project-60"></a>T60 | **Audit and compression of proofs**<br>Extract the reusable inequalities from the cited RH and ERH arguments. Track what an informal statement, a formal definition and a verified theorem each assert. | For a single prime-sum estimate, record quantifiers, normalisations, hypotheses, exact version, dependencies and the first irreducible arithmetic input. Test any proposed shortcut on a second proof. | [A10], [A11], [A49], [A50], [A54], [B1], [B2], [G31], [G32], [G33], [G50] |

<a name="section-7"></a>

## 7. Further tests and neighbouring problems

| ID | Research question | First test | Sources |
|---|---|---|---|
| <a name="project-61"></a>P61 | **Effective consequences of prime distribution**<br>Separate conditional consequences of a zero estimate from the proof of that estimate itself. | For one fixed extension, track the dependence of an effective Chebotarev estimate on degree and discriminant. Identify the uniformity a family of primitive-root or least-prime questions would additionally require. | [B7], [B8], [B9], [B10], [G79] |
| <a name="project-62"></a>P62 | **Higher correlations of primes**<br>Determine what a one-variable explicit formula leaves unknown about prime pairs, polynomial patterns and gaps. | Compare sequences with the same one-point density but different two-point correlations. State the missing averaged or parity-sensitive estimate separately for each application. | [L98], [B15], [B16], [B17], [B18], [G75], [G76], [G77], [G78], [G80] |
| <a name="project-63"></a>P63 | **Heights of algebraic numbers**<br>Keep Mahler measure distinct from the degree-normalised logarithmic height in any tensor reformulation of Lehmer's problem. | Evaluate the two quantities on the positive real $n$th root of 2. Its height is $(\log2)/n$ while its Mahler measure is 2. Reject a proposed bound that confuses them. | [B19], [G86] |
| <a name="project-64"></a>P64 | **Families of fields and Galois groups**<br>Separate existence of a given Galois group from its frequency and from the distribution of class groups. | For a small group and one prescribed local behaviour, write the existence condition, the counting prediction and the class-group statistic as three distinct assertions. | [B20], [G81], [G82], [G85] |
| <a name="project-65"></a>T65 | **Nonlinear operations on spectra**<br>Specify which parts of a tensor comparison survive a nonlinear change of representation or a change of coefficient category. | Expand a symmetric square of a direct sum. Record its mixed term as a separate operation and check composition with a third summand before seeking a universal construction. | [G36], [G42] |
| <a name="project-66"></a>T66 | **Information retained by an entropy model**<br>Test whether an entropy calculation on quantum or motivic examples predicts a geometric cost beyond shared labels. | Take two networks with identical single-site ranks and different wire lengths. Require the model to distinguish their costs and document any dependence on the chosen field. | [G37], [G49] |
| <a name="project-67"></a>P67 | **Tensor complexity and algebraic circuits**<br>Distinguish a bound on an asymptotic tensor invariant from a bound on arithmetic circuits or a complexity-class separation. | Choose a small matrix multiplication tensor. Write the precise implication from a proposed invariant to a rank bound, including its behaviour under degeneration. Identify the additional reduction needed for a circuit claim. | [G34], [G94], [G95], [G96] |
| <a name="project-68"></a>P68 | **Polynomial maps and operator algebras**<br>Test the nonlinear algebraic proposals where an inverse or a leading term is known explicitly. | Track a triangular polynomial automorphism and a Weyl-algebra example through a filtration. Check which identities are destroyed by passage to associated graded objects. | [G92], [G93] |
| <a name="project-69"></a>P69 | **Group rings and assembly**<br>Identify what an invariant of finite-support operators could detect about idempotents, kernels and assembly maps. | On a torsion-free abelian example compare the algebraic and completed group algebras. Record which step would require a theorem about completion or assembly in other groups. | [G97], [G98] |
| <a name="project-70"></a>T70 | **Gauge-theoretic comparisons**<br>Ask which finite-lattice observable could correspond to a boundary operation in geometric Langlands. | Specify one boundary condition, group and refinement map. Check functoriality under two refinements. Treat a continuum mass gap as a separate problem requiring uniform analytic control. | [A52], [G41], [G99] |

## When to move from an example to a theory

A useful result should name the input, the operations allowed on it and the quantity those operations preserve or bound. Then test it on a second example where an attractive simplification fails.

- **Before claiming functoriality**, test a direct sum. The mixed term in the symmetric square of a direct sum prevents taking a symmetric square from being an additive map on the representation semiring.
- **Before claiming an arithmetic comparison**, change the integral model at one place and keep the rational tensor fixed. Report which parts of the answer depend on the model.
- **Before claiming a new implication for a conjecture**, identify the uniform estimate or missing comparison needed at the last step. A proof for a fixed representation can be silent about a family whose weight grows.

For the current square problem, the most useful next contribution would be either an explicit restriction that beats the existing lower bound or a uniform obstruction covering all candidate summands for one fixed flat. A failed search becomes reusable when it specifies exactly which operations, auxiliary dimensions and tensor powers have been ruled out.

[A1]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L68
[A2]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L69
[A3]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L70
[A4]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L71
[A5]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L72
[A6]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L73
[A7]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L74
[A8]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L75
[A9]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L76
[A10]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L77
[A11]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L78
[A12]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L84
[A13]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L85
[A14]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L86
[A15]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L87
[A16]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L88
[A17]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L89
[A18]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L90
[A19]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L91
[A20]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L92
[A21]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L98
[A22]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L99
[A23]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L100
[A24]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L101
[A25]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L102
[A26]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L103
[A27]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L104
[A28]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L105
[A29]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L111
[A30]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L112
[A31]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L113
[A32]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L114
[A33]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L115
[A34]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L116
[A35]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L117
[A36]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L118
[A37]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L119
[A38]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L120
[A39]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L121
[A40]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L122
[A41]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L123
[A42]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L124
[A43]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L130
[A44]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L131
[A45]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L132
[A46]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L133
[A47]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L134
[A48]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L135
[A49]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L136
[A50]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L142
[A51]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L143
[A52]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L144
[A53]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L145
[A54]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L146
[B1]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L154
[B2]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L155
[B3]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L156
[B4]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L157
[B5]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L158
[B6]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L159
[B7]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L160
[B8]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L161
[B9]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L162
[B10]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L163
[B11]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L164
[B12]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L165
[B13]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L166
[B14]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L167
[B15]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L168
[B16]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L169
[B17]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L170
[B18]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L171
[B19]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L172
[B20]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L173
[B21]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L174
[B22]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L175
[B23]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L176
[B24]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L177
[B25]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L178
[B26]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L179
[B27]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L180
[B28]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L181
[B29]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L182
[B30]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L183
[B31]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L184
[B32]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L185
[B33]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L186
[B34]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L187
[B35]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L188
[B36]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L189
[B37]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L190
[B38]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L191
[B39]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L192
[B40]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L193
[B41]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L194
[B42]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L195
[B43]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L196
[B44]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L197
[B45]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L198
[B46]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands%20ATG%20and%202026%20RH%20results%20-%20100%20ideas.md?plain=1#L199
[L1]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L257
[L2]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L258
[L3]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L259
[L4]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L260
[L5]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L261
[L6]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L262
[L7]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L263
[L8]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L264
[L9]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L265
[L10]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L266
[L11]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L274
[L12]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L275
[L13]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L276
[L14]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L277
[L15]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L278
[L16]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L279
[L17]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L280
[L18]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L281
[L19]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L282
[L20]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L283
[L21]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L291
[L22]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L292
[L23]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L293
[L24]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L294
[L25]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L295
[L26]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L296
[L27]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L297
[L28]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L298
[L29]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L299
[L30]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L300
[L31]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L308
[L32]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L309
[L33]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L310
[L34]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L311
[L35]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L312
[L36]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L313
[L37]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L314
[L38]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L315
[L39]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L316
[L40]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L317
[L41]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L325
[L42]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L326
[L43]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L327
[L44]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L328
[L45]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L329
[L46]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L330
[L47]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L331
[L48]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L332
[L49]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L333
[L50]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L334
[L51]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L342
[L52]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L343
[L53]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L344
[L54]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L345
[L55]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L346
[L56]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L347
[L57]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L348
[L58]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L349
[L59]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L350
[L60]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L351
[L61]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L359
[L62]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L360
[L63]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L361
[L64]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L362
[L65]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L363
[L66]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L364
[L67]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L365
[L68]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L366
[L69]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L367
[L70]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L368
[L71]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L376
[L72]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L377
[L73]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L378
[L74]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L379
[L75]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L380
[L76]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L381
[L77]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L382
[L78]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L383
[L79]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L384
[L80]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L385
[L81]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L393
[L82]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L394
[L83]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L395
[L84]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L396
[L85]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L397
[L86]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L398
[L87]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L399
[L88]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L400
[L89]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L401
[L90]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L402
[L91]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L410
[L92]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L411
[L93]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L412
[L94]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L413
[L95]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L414
[L96]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L415
[L97]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L416
[L98]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L417
[L99]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L418
[L100]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-100%281%29.md?plain=1#L419
[G1]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L19
[G2]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L20
[G3]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L21
[G4]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L22
[G5]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L23
[G6]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L24
[G7]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L25
[G8]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L26
[G9]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L27
[G10]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L28
[G11]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L29
[G12]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L30
[G13]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L31
[G14]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L32
[G15]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L33
[G16]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L34
[G17]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L35
[G18]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L36
[G19]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L37
[G20]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L38
[G21]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L39
[G22]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L40
[G23]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L41
[G24]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L42
[G25]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L43
[G26]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L44
[G27]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L45
[G28]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L46
[G29]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L47
[G30]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L48
[G31]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L49
[G32]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L50
[G33]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L51
[G34]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L52
[G35]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L53
[G36]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L54
[G37]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L55
[G38]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L56
[G39]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L57
[G40]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L58
[G41]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L59
[G42]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L60
[G43]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L61
[G44]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L62
[G45]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L63
[G46]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L64
[G47]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L65
[G48]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L66
[G49]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L67
[G50]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L68
[G51]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L69
[G52]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L70
[G53]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L71
[G54]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L72
[G55]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L73
[G56]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L74
[G57]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L75
[G58]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L76
[G59]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L77
[G60]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L78
[G61]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L79
[G62]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L80
[G63]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L81
[G64]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L82
[G65]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L83
[G66]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L84
[G67]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L85
[G68]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L86
[G69]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L87
[G70]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L88
[G71]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L89
[G72]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L90
[G73]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L91
[G74]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L92
[G75]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L93
[G76]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L94
[G77]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L95
[G78]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L96
[G79]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L97
[G80]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L98
[G81]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L99
[G82]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L100
[G83]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L101
[G84]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L102
[G85]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L103
[G86]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L104
[G87]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L105
[G88]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L106
[G89]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L107
[G90]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L108
[G91]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L109
[G92]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L110
[G93]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L111
[G94]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L112
[G95]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L113
[G96]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L114
[G97]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L115
[G98]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L116
[G99]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L117
[G100]: https://github.com/jawest/langlands-atg/blob/main/ideas/grothendieck_synthesis_100_theory_building_open_problem_opportunities.md?plain=1#L118
[S1]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-with-ATG%281%29.md?plain=1#L10
[S2]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-with-ATG%281%29.md?plain=1#L11
[S3]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-with-ATG%281%29.md?plain=1#L12
[S4]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-with-ATG%281%29.md?plain=1#L13
[S5]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-with-ATG%281%29.md?plain=1#L14
[S6]: https://github.com/jawest/langlands-atg/blob/main/ideas/Langlands-with-ATG%281%29.md?plain=1#L15
[M1]: https://github.com/jawest/langlands-atg/blob/main/ideas/langlands_with_arithmetic_tensor_geometry_atg.md?plain=1#L13
[M2]: https://github.com/jawest/langlands-atg/blob/main/ideas/langlands_with_arithmetic_tensor_geometry_atg.md?plain=1#L19
[M3]: https://github.com/jawest/langlands-atg/blob/main/ideas/langlands_with_arithmetic_tensor_geometry_atg.md?plain=1#L26
[M4]: https://github.com/jawest/langlands-atg/blob/main/ideas/langlands_with_arithmetic_tensor_geometry_atg.md?plain=1#L33
[M5]: https://github.com/jawest/langlands-atg/blob/main/ideas/langlands_with_arithmetic_tensor_geometry_atg.md?plain=1#L40
