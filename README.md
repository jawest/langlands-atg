# Langlands and arithmetic tensor geometry

## Arithmetic Langlands for reductive groups

The main results are **conditional deductions** from the classical interpretation of the arithmetic GL reciprocity statements in [`constantterm/gln`](https://github.com/constantterm/gln/tree/9924a353b78b2920c20fdf585ae0e302d6206451) and the transfer theorems specified in each note. The notes also give Galois-side recognition results and counterexamples, including for split E₈. Neither kind of result establishes the full correspondence for general reductive groups.

**What “depends only on `gln`” means here.** Beyond published classical theorems and the stated restrictions on the input, there is no further unproved arithmetic conjecture on the indicated locus. This is conditional on interpreting the pinned Lean interfaces as the conventional number-field statements. It does not mean the downstream proof is checked in Lean, or that a standard GL transfer determines an entire packet.

- **Basic GL reciprocity** means the correspondence, matching and uniqueness in the required ranks, including the sum and character clauses where used. The cleanest published deductions are split G₂ on the stated generic locus, the irreducible forward case for split Sp₂ₙ, inner GL with cuspidal split transfer, and split PGLₙ on the determinant-one locus.
- **Full GL package** additionally uses the pinned [algebraic lifts and norm-twist laws](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/Lifts/Statement.lean#L33-L40), [subquotient, square-sign and Asai clauses](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/Transfers/Statement.lean#L43-L69), or [Weil–Deligne comparison](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/WeilDeligne/Statement.lean#L93-L101) as indicated. These are stronger inputs than almost-everywhere reciprocity alone.


**Roadmap coverage**

```text
 /\_/\
( o.o )  [###++:+#.###~:.~:.]
 > ^ <   7 complete | 6 partial | 2 in review | 3 not started
```

Read left to right in table order, skipping the upstream GLₙ row.

- `#` **Complete on the stated scope:** the published correspondence, or the stated existence-and-uniqueness result, follows from `gln` and published theorems. This does not mean full reciprocity for the group or a Lean proof of the deduction.
- `+` **Partial, automorphic side:** a transfer or existence result is published, but a two-way correspondence or the required uniqueness or orientation is still missing.
- `:` **Partial, recognition only:** there is a published Galois-side recognition result or obstruction, but no automorphic descent for the target group.
- `~` **In review:** a group-specific draft exists, but no result for that target is on `main`.
- `.` **Not started here:** no group-specific result or draft is tracked in this table. Results elsewhere are not counted.
- `-` **Upstream input:** shown in the table, not counted by the meter.

| Group or family | Status | Strongest result on `main` | Dependency / remaining gap |
|---|:---:|---|---|
| [Split GSp₄](research/reductive-reciprocity/README.md) | `#` | **Unique globally generic cuspidal partner** for an absolutely irreducible four-dimensional geometric spin parameter with specified symplectic similitude, under GL₁/GL₄/GL₆ reciprocity and compatible exterior-square transfer. Finite-place matching retains monodromy when the GL comparison transports the pairing and similitude. | **Full package:** the exterior-square lift and common-exponent law supply the pole. Full finite-place GSp₄ matching still needs the pairing and similitude transported explicitly. |
| [Split G₂](research/reductive-reciprocity/split-g2.md) | `#` | **Two-way reciprocity up to near-equivalence**, conditional on classical GL₇ reciprocity, on the irreducible standard, generic cuspidal locus over number fields. In the regular totally real case the generic partner is unique and the comparison covers all finite places with the stated GL₇ compatibility. The [torus coefficient criterion](lean/reductive-reciprocity/G2_CUBIC.md) is checked in Lean. | **Basic GL₇:** two-way near-equivalence with published descent and recognition. Full finite-place comparison on the regular totally real locus also uses GL local compatibility and published local theta results. |
| [Split Sp₂ₙ](research/reductive-reciprocity/split-symplectic.md) | `#` | **Conditional two-way reciprocity up to near-equivalence** for multiplicity-free orthogonal parameters, with fixed-Whittaker uniqueness and finite-place monodromy comparison under the additional stated inputs. The irreducible forward case needs no separate square reciprocity. | **Basic GL₂ₙ₊₁** for irreducible forward descent; **full package** (including square signs) for the multiplicity-free two-way result. Stronger local assertions have the stated locality and temperedness conditions. |
| [Split odd GSpin](research/reductive-reciprocity/gspin-descent.md#odd-gspin-generic-existence-in-every-rank) | `+` | Conditional **generic cuspidal existence in every rank**. The generic partner is unique when the prescribed central character is a global square. | **Full package:** exterior-square and twist laws give generic existence with published descent. Uniqueness is stated only for square multipliers. |
| [Even GSpin, split or quasi-split](research/reductive-reciprocity/gspin-descent.md#even-gspin-the-discriminant-and-orientation) | `+` | Conditional generic descent to the quasi-split form specified by the discriminant. The standard transfer and multiplier leave an orientation ambiguity; [Pfaffian data](research/reductive-reciprocity/even-orientation.md) distinguish orientations in the stated cases, but are not constructed automorphically. | **Full package** for weak generic descent, using the symmetric-square counterpart and the published square-multiplier route. Standard data do not recover orientation. |
| [Split F₄](research/reductive-reciprocity/f4-orthogonal-shadow.md) | `:` | **Galois-side recognition:** for absolutely irreducible 26-dimensional representations of infinite image, almost-everywhere F₄ Frobenius spectra force monodromy group F₄. A [finite PSL₂(25) counterexample](research/reductive-reciprocity/f4-finite-counterexample.md) shows the infinite-image condition matters. Separately, conditional degree-26 transfer gives a split SO₂₆ realization, **not** an F₄ automorphic descent. | **Recognition only.** Exceptional automorphic descent is missing. |
| Split SO₂ₙ (type D) | `+` | [Orientation comparison and counterexamples](research/reductive-reciprocity/even-orientation.md); [conditional SO₂₆ realization](research/reductive-reciprocity/f4-orthogonal-shadow.md) in the stated F₄-derived case. No general SO₂ₙ reciprocity result. | **Partial.** The general two-way theorem modulo the outer involution remains under review; oriented reciprocity is not proved. |
| [Split SO₂ₙ₊₁](research/reductive-reciprocity/split-odd-orthogonal.md) | `#` | Conditional two-way reciprocity on the generic cuspidal locus corresponding to distinct symplectic GL constituents. The generic partner is unique; full finite-place comparison uses the stated extra inputs. | **Full package:** square-sign and isobaric clauses with published generic descent. Full finite comparison also uses GL local compatibility. |
| Other split GSp and classical inner forms | `.` | N/A for these groups beyond the results listed above. | **Not established here.** |
| [Split GLₙ (type A)](https://github.com/constantterm/gln/tree/9924a353b78b2920c20fdf585ae0e302d6206451) | `-` | Upstream input, not a result of this repository. [Independent Lean verification status](https://math.mit.edu/~drew/gln/). | **Upstream input.** Not counted as a downstream result. |
| [Inner forms GLₘ(D)](research/reductive-reciprocity/inner-gl.md) | `#` | Conditional two-way reciprocity on the cuspidal split-transfer locus. The local division index must divide every Weil–Deligne block degree, with intrinsic finite-place matching under the stated split compatibility. | **Basic GLₙ** plus global and local Jacquet–Langlands on the cuspidal split-transfer locus. GL local compatibility adds finite-place matching. |
| [Quasi-split U(n)](research/reductive-reciprocity/quasi-split-unitary.md) | `#` | Conditional two-way reciprocity for multiplicity-free discrete generic packets over quadratic extensions. Every constituent has the ambient Asai sign; the global product condition selects individual packet members. | **Full package** (or the stated tensor-induction/GL route) plus Mok and its stated hypotheses, for packets and the specified normalization, not individual parametrization. |
| [Split PGLₙ](research/reductive-reciprocity/split-pgl.md) | `#` | Conditional two-way correspondence for irreducible determinant-one geometric parameters and individual L-algebraic cusp forms. | **Basic GLₙ** and rank-one reciprocity give the PGLₙ result by the central quotient. GL local compatibility adds the finite-place comparison. |
| Split SLₙ | `~` | Lift-marked restriction packets are under review; no result on `main` yet. | A geometric GL lift is required by the proposed theorem. The lift class is not determined by the abstract local packet. |
| [Split adjoint E₆](research/reductive-reciprocity/split-e6.md) | `:` | **Galois-side recognition:** the 27-dimensional Frobenius spectra force E₆ monodromy if the rank-six identity component acts irreducibly. The 45-versus-36 weight-triple test is checked in Lean. No automorphic descent is proved. | **Recognition only.** Exceptional automorphic descent is missing. |
| Outer E₆ | `.` | N/A on `main`. | **Not established here.** |
| E₇ | `~` | N/A on `main`; minuscule recognition is under review. | **Recognition drafts under review.** No automorphic descent proved. |
| [Split E₈](research/reductive-reciprocity/split-e8.md) | `:` | **Galois-side recognition:** full-rank adjoint Frobenius spectra recover a closed-root-subsystem reduction of connected monodromy. Absolute irreducibility forces full E₈; an order-five example shows that unrestricted adjoint matching does not give uniqueness. The [finite order-five collision](lean/reductive-reciprocity/E8_COLLISION.md) is checked in Lean. No number-field automorphic descent is proved. | **Recognition and obstruction only.** Exceptional automorphic descent is missing. |
| Tori and general connected reductive groups | `.` | No new group-specific result here. [General tensor-data criteria](research/reductive-reciprocity/tensor-data.md) isolate what separate GL transfers do not determine. | **No general deduction.** Classical class field theory covers tori separately; separate GL transfers do not supply the required joint data. |

“N/A” means no result published in this repository for that target, not that the group has no results in the literature.

**Upstream submission order.** First package the generic GSp₄ existence and uniqueness argument, with the GL clauses and external descent theorem identified exactly. The determinant-one PGLₙ deduction is the next compact candidate; keep it separate from the SLₙ packet draft. Treat the all-finite-place GSp₄ comparison and the stronger G₂ local extensions as separate follow-ups, not prerequisites for the first submission. An upstream contribution should say exactly which theorem is new, which inputs are already published, and which steps Lean checks.

[Tensor-data comparison](research/reductive-reciprocity/tensor-data.md) explains what compatible data a general reductive parameter needs beyond separate GL transfers.

**Checked in Lean:** [fixed-similitude comparison](lean/reductive-reciprocity/COMPARISON.md) constructs the isometry preserving the action and monodromy; [the exterior-square result](lean/reductive-reciprocity/EXTERIOR.md) splits off the multiplier line equivariantly and independently of a basis. These are the linear-algebra steps, not a Lean proof of the analytic pole or automorphic descent. See the [replay instructions and status](lean/reductive-reciprocity/README.md).

**Roadmap:** Add a related-work section comparing [Christian Johansson’s work on classicality and Galois representations](https://spiral.imperial.ac.uk/entities/publication/c200a475-0fec-4572-b2ce-7dd89d4f4660) with the hypotheses and conclusions of the conditional GSp₄ descent argument.

## Arithmetic tensor geometry

**How much more can the sum of two equivariant maps cost than either summand?** The first open case here is the irreducible symmetric square of the standard representation of $\mathrm{SL}_2$. The notes bound the optimal loss between **0.473416 and 1.287105 nats**. The exact value is open.

The connection to Langlands comes through [integral geometric Satake](https://arxiv.org/abs/math/0401222) for $\mathrm{PGL}_2$, whose dual group is $\mathrm{SL}_2$. We study the representation side with four tensor legs placed at specified points in the plane. An intrinsic construction compatible with Hecke convolution remains a longer-term goal.

## Reading order

| Note | What to read it for |
|---|---|
| [Research synthesis](Langlands-ATG-synthesis.md) | Six starting points and 70 projects drawn from five distinct texts. Each project links to its sources in the [archive of all six uploads](ideas/). |
| [Symmetric powers](Symmetric-powers-ATG.md) | Current proofs, reproducible bounds and Conjectures A–C. Start with §§1–2 and §6. |
| [Langlands with ATG](Langlands-with-ATG.md) | The original square experiment, the reducible tensor-power calculation and six proposed research directions. |
| [One hundred problems and constructions](Langlands-100.md) | Broader research agenda. Ideas [5](Langlands-100.md#idea5) and [34](Langlands-100.md#idea34) led to this problem. Ideas [33](Langlands-100.md#idea33) and [99](Langlands-100.md#idea99) concern contraction and Hecke compatibility. |

## Monodromy and modular centralizers

These notes compare fixed vectors for a single regular unipotent operator with invariants under its full algebraic centralizer.

| Note | Main result |
|---|---|
| [All ranks: coinvariant model](paper/monodromy-coinvariant-model.md) | Full algebraic-centralizer invariance is tested by the family $1+tN$. In degree $m$ the rank stabilizes at $m$. |
| [All ranks: Frobenius substitution](paper/monodromy-frobenius-substitution.md) | Normalized Frobenius is dual to inverse substitution on the coinvariant model, including its modular Jordan blocks. |
| [GL₃: modular invariants](paper/modular-gl3-monodromy.md) | All-degree digit formula and an explicit basis with at most two orbit sums per vector. |
| [GL₄: sharp support bound](paper/gl4-sharp-support-eight.md) | At most eight orbit sums per basis vector in every degree and prime characteristic, and eight is necessary infinitely often. See also the [first-strip calculation](paper/modular-gl4-monodromy.md) and [forced-support examples](paper/gl4-forced-support.md). |
| [GL₅: low-digit splitting](paper/gl5-digit-splitting.md) | A degree-independent support bound of 192 for primes at least five; characteristic three has a mixed cubic term and a [separate uniform bound](paper/gl5-ternary-lifts.md). Characteristic two has a [corrected splitting](paper/gl5-binary-projection.md) and [sharp support bound of 48](paper/gl5-binary-odd-image.md). |
| [GL₆ in characteristic two](paper/gl6-binary-lifting.md) | Exact smaller-rank recurrences in all four degree/weight parity sectors; see also [odd–odd](paper/gl6-binary-odd-odd.md) and [even–even](paper/gl6-binary-even-even.md). |
| [GL₃: Frobenius normalizer](paper/gl3-frobenius-normalizer.md) | An all-degree formula for size-two blocks in characteristic two. |
| [GL₄: Frobenius modulo nine](paper/gl4-frobenius-mod-nine.md) | Characteristic-three probe distinguishes two Frobenius residues with the same eigenvalues; the [order-three action has no size-three blocks](paper/gl4-square-zero-normalizer.md) in any divided degree. |
| [GL₅: Frobenius modulo eight](paper/gl5-frobenius-mod-eight.md) | Coefficient characteristic two detects residues 1 and 5 by Jordan type, first in divided degree six. |

The [split GLₙ Weil comparison](paper/split-gln-weil-thresholds.md) identifies these geometric Hom spaces with their **induced** Weil action and gives the exact extension-field period. It uses the signed Satake commutor and the actual monodromy kernel line. It does not identify arbitrary Weil lifts or an arithmetic quotient, and it does not change the tensor-cost bounds above.

### Recovering monodromy from finite-precision samples

| Note | Main result |
|---|---|
| [Integral generator recovery](paper/precision-lattice-unipotent.md) | Recovering degree-$D$ polynomial coefficients costs exactly $\lfloor\log_p D\rfloor$ extra digits. One regular element does not determine the full algebraic centralizer action. |
| [Frobenius and the choice of lattice](paper/frobenius-precision-tradeoff.md) | Exact split weights remove that loss, but exactly known Frobenius does not improve the worst case across integral lattices. |
| [One Tate-curve symmetric power](paper/pure-tate-precision.md) | The full loss already occurs in two stable lattices of the same geometric rational representation. Their polynomial actions can differ even after forgetting the marking. |
| [Fixed standard binary Tate lattice](paper/binary-tate-fixed-lattice-precision.md) | With one target bit, known Frobenius can save a digit in a fixed integral lattice. |
| [Several target bits, diagonal](paper/binary-standard-many-bits.md) and [affine](paper/binary-tate-nonremovable-offsets.md) | Exact thresholds when one translation digit is missing. The answer depends on the affine offset; degree two has a separate exception. |
| [Unknown Frobenius offset](paper/binary-tate-unmarked-offset.md) | Even exact Frobenius can hide the offset class. This does not worsen coefficient recovery in degrees at least four; degree two has an extra-bit exception. |
| [Divided-square invariant probe](paper/tate-divided-square-probe.md) | In every coefficient prime, indistinguishable sampled Tate lattices give different algebraic divided-square invariants. The odd-prime Frobenius block need not match the tensor-induced Satake action. |
| [All divided degrees](paper/binary-tate-hilbert.md) and [rank-three quotients at every depth](paper/tate-rank-three-all-depths.md) | Exact Hilbert functions. For coefficient prime $p$ and depth $e$, the quotient dimensions have limiting ratio $p^{-e}$, separately in each normalized Frobenius eigenspace. |
| [Full ternary modules](paper/odd-tate-hilbert.md), [phase theorem](paper/ternary-tate-oscillation.md) and [exact ratio certificate](paper/ternary-tate-phase-ratio.md) | Both invariant counts have oscillating quadratic leading terms. The limiting nonsplit/split ratio ranges from about 0.5991842443 to 0.6707396204. |
| [Full Tate modules in larger primes](paper/quintic-tate-transfer.md) and [strict gap](paper/odd-tate-cycle-gap.md) | A common block function gives the two leading profiles. An explicit cycle pairing proves a positive relative gap for every prime at least five. |
| [Integral Weil modification](paper/tate-weil-modification.md) | One additional Frobenius digit recovers the missing Tate shear in an explicit rank-two model. The modular construction alone cannot produce it. |
| [Affine-flag realization, odd primes](paper/gl2-odd-geometry.md) and [coefficient two](paper/gl2-binary-geometry.md) | The elementary modification is performed on integral split GL₂ perverse objects before modular projection. In characteristic two, mixed Weil Hom detects the correction even though the usual invariant Hom does not. |
| [Higher-rank geometric construction](paper/gln-double-modification.md) and [removing rank cancellation](paper/gln-rank-cancellation.md) | Two inverse images recover the comparison in split GLₙ. A polynomial change of monodromy removes the rank-dependent cancellation, including the binary GL₃ exception. |
| [Marked point probes](paper/gl2-mod16.md), [binary leg bound](paper/gl2-leg-bound.md), [odd-prime leg bound](paper/gl2-odd-legs.md) | Fixed geometric point lattices detect arbitrarily deep Frobenius digits with sharp standard-leg counts. These are marked comparisons, not Jordan-type invariants or bounds for arbitrary geometric modifications. |
| [Nonlifting modular point maps](paper/gl2-eleven.md) | Uniform separation with one fewer standard leg at every prime than the sharp integral point-lattice bound; optimality in the enlarged model is open. |
| [Sharp ambient depth](paper/gl2-depth-factorial.md) and [permutation-norm obstruction](paper/gl2-cube-norm.md) | The ambient-depth factorial is sharp for integral eigenmap-generated modifications. Canonical permutation norm lattices give no added distinction at any depth when the base cardinality is one modulo the coefficient prime. |

These are statements about specified observations. The arithmetic Frobenius lift and its affine offset are not assumed to be canonical.

## Results in the notes

Fix a flat $F$ in the sense of [Eto, Definition 3.1](https://arxiv.org/pdf/2612.39031). It assigns a cost to a tensor with specified positions for its legs. Use a square with diagonals of length 2, opposite inputs and opposite outputs. All logs are natural. For a representation $W$, define

$$
C(W,F)=\sup_{A,B}\left(F(A+B)-\max\{F(A),F(B)\}\right),
$$

where $A,B$ are equivariant endomorphisms of $W^{\otimes 2}$ and $A,B,A+B$ are nonzero. We write the representation explicitly because the two notes use different subscripts. Put $V=\mathbb Q^2$ and $w=2\sqrt2$.

| Representation on each leg | Optimal loss or proved bounds |
|---|---|
| Standard $V$ | Exactly $(4-w)\log 2$ |
| Full tensor power $V^{\otimes n}$, $n\ge2$ | Exactly $w\log 2$, the largest loss the sum axiom allows |
| Irreducible $\mathrm{Sym}^2 V$ | From $4\log 3-w\log 4$ to $(4-w)\log 3$ |
| Irreducible $\mathrm{Sym}^m V$, $m\ge1$, $d=m+1$ | From $(4-\sqrt6-\sqrt2)\log 2$ to $\min\{(4-w)\log d,w\log 2\}$ |

For the irreducible family the minimum and maximum **individual** costs are exactly $w\log d$ and $4\log d$. To attain their difference as the optimal loss, two input costs must approach the minimum while their sum approaches the maximum. In dimension three the two edge pairings alone no longer span the diagonal pairing.

These are research arguments awaiting independent scrutiny. The symmetric-powers note includes numerical checks and code in §5. Its proofs use no recent claims about the Riemann hypothesis.
