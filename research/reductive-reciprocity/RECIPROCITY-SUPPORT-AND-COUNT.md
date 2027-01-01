# What should count as arithmetic reciprocity?

**Statement for discussion.** Start with a two-sided proposal on a named domain. Do not define “admissible” to mean “occurs”, or use the multiplicity we want to predict as an input. The target below deliberately distinguishes a minimal existence conjecture from a stronger numerical one. Neither is asserted here in general.

## 1. The first theorem to try to state, before proving it

Fix a number field F, a quasi-split connected reductive group $G^*$ over F, a pinning on the dual side and a finite Galois splitting quotient $\Delta$ for its action. Fix $\ell$, an identification $\iota:\overline{\mathbf Q}_\ell\simeq\mathbf C$, compatible local embeddings and the L-algebraic normalization. Use geometric Frobenius, matching the chosen local reciprocity convention, and give the cyclotomic character Hodge–Tate label 1. Fix a rational Whittaker datum, a unitary character on the positive real split centre, and coherent global markings for the inner forms considered. An inner form is not another choice of action of $\Delta$ on the based root datum.

**Domain A: pure, bounded, ordinary, elliptic.** Begin on the geometric side. Take continuous maps
$$\rho:\Gamma_F\longrightarrow \widehat G(\overline{\mathbf Q}_\ell)\rtimes\Delta$$
over the given quotient, up to one global $\widehat G$-conjugacy. Require reductive image closure, finite ramification, de Rham at $\ell$, and pure weight zero in algebraic coefficients of the finite-coordinate target (in the pure comparison category, with the same coefficient convention throughout). Require ellipticity: the dual centralizer modulo the invariant dual centre is finite. Use the corresponding bounded ordinary position $q:Z_F\to{}^LG^*$ on a single equipped tower. There is no Arthur factor in this domain.

**Comparison is a theorem obligation.** The arithmetic formulation can instead start with all bounded elliptic ordinary positions whose algebraic coefficients have integral infinity exponents. One needs the two descriptions to agree, compatibly with the projection, conjugacies, localizations and extension of fields. Apply [XXVI.A, simultaneous comparison](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L11847-L11927) to the finite-coordinate semidirect product, with its projection to $\Delta$ **marked**. Concretely use a tensor frame respecting the given Artin identification on $\mathrm{Rep}(\Delta)$; a frame inducing a different identification there is adjusted using surjectivity onto $\Delta$. The residual frame changes are in $\widehat G$, not arbitrary diagram automorphisms. The same requirement applies to the local frames. Use [XIII, pure local comparison](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XIII/paper.tex#L37034-L37062) for all named operators, including the finite places above $\ell$. This is unfiltered. Independence of auxiliary choices and normalization in any application must be justified, not inferred from linear Frobenius traces.

For a position q write $y(q)$ for the tuple of conjugacy classes of **whole** maps $W'_v\to{}^LG^*$ at every place. Include the Deligne factor at finite places and the full real Weil switch where applicable. Use the central prescription determined by q or require agreement with the fixed one. Let $Y_{\rm ar}$ be the set of these tuples. Let $Y_{\rm disc}$ be the tuples of everywhere tempered L-algebraic representations occurring discretely on some coherently marked inner form, with the same central prescription. Use the same packet conventions and include the entire discrete spectrum satisfying the stated conditions; continuous contributions are a different question.

**Conjecture A (support).**
$$Y_{\rm ar}=Y_{\rm disc}.$$
The equality is of **sets of tuples**. Forward, for every q there is a discrete occurrence with its tuple, with the form allowed to vary. Reverse, each such discrete occurrence has at least one arithmetic antecedent, and the inverse problem is to identify the **whole fibre**, not select a distinguished global class. One can sharpen the forward direction to positivity of the quasi-split pinned tensor. Under the [pinned-member formula](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L121750-L121811) these two forward requirements are equivalent.

## 2. A stronger conjecture one can actually try to falsify

For a bounded algebraic tuple y keep the full list of strict global classes above it. For counting only, take the quotient by the locally trivial central twisting kernel in [XXII's index convention](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L288-L327); call the resulting set $I_y$. Do **not** divide out every central twist that happens to be locally conjugate. The distinction already changes the rank-eight answer.

For an actual restricted tensor $\pi$ of local members on a **specified** coherently marked form, let $M_q(\pi)$ be the product of its local enhancement spaces with the diagonal action of the global symmetry group $S^+(q)$ in that convention. There is no candidate member if local relevance fails. Use zero contribution off the packet.

**Conjecture B (unit weights, stronger).** The list is finite and
$$
 m_{\rm disc}(\pi)=\sum_{[q]\in I_y}\dim M_q(\pi)^{S^+(q)}.
$$
This predicts the pinned count $|I_y|$ and therefore A if the comparison and reverse coverage hold. An empty index set gives zero. A fixed form can have no global member even when its local lists are nonempty. The formula is for dimension, not a canonical isomorphism of multiplicity spaces with a sum of labelled lines.

**Exactly where this goes beyond the manuscripts.** [XXII's individual formula](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L320-L358) in this ordinary domain averages $\mathrm{tr}(s\mid M_q(\pi))$ with weights $w(q,s)$; the Arthur sign is trivial. The [weight reduction to one](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L122603-L122616) is given for types A–D and G₂, not uniformly for the remaining exceptional types. On a full E₈ position the numerical conjecture predicts **one**, whereas support only asks for **positive**. Three copies in the mixed quadratic experiment would refute B there and leave A intact. Do not define A by demanding B.

## 3. Cases that give different answers

| Test | What a statement must allow |
|---|---|
| [Split SL₄, locally cyclic field](SL4-EXACT-RECIPROCITY-TEST.md) | The proposed classical computation gives 28 global classes, one local tuple and 28 copies of a single fixed-datum generic type. A bijection with bare representations loses the global class. |
| [Quaternions and central isogenies](QUATERNION-CENTRAL-PROFILE.md) | The proposed counts 1, 256, 16 use the same inducing character but change the quotient. Keep the full root datum, not merely the Lie algebra. |
| [Compact U(4) and quaternionic GL₂](RECIPROCITY-STATEMENT-TESTS.md) | Local relevance can fail; even if it holds everywhere, the global label condition can fail. Fixing a form is a different question. |
| [Full E₈](E8-WEAK-WITNESS.md) | On the dense locus one weak witness on any form already suffices for strict occurrence under the cited results. Changing the form cannot repair a missing weak witness. |
| [Mixed cubic and the split-prime construction](E8-YUN-FIELD-OF-ORIGIN.md) | Restricting sources from totally real fields is strictly narrower than treating native parameters, even up to potential equivalence. |

## 4. What this does not define away

* **Transfer** starts with an automorphic source and an admissible map; [XXIV's strict transfer](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXIV/paper.tex#L199-L248) asks for an automorphic subquotient, not a multiplicity or a particular packet member. A proof of one of its two E₈ tests would be valuable without proving B.
* **Outside domain A**, separate Arthur data from its evaluated ordinary shadow, fix a Levi, inducing exponent and constituent for continuous or induced data, and specify the relation between actual monodromy and the allowed degeneration. A spectral integral is not a discrete multiplicity. Pure comparison on semisimple coefficients does not assign every extension class to an automorphic representation.
* **A full theorem** still owes the rest of the [completion contract](COMPLETION-CRITERIA.md), including mixed weights, normalization across central extensions, and a precise treatment of nonsemisimple attachments. Neither a better conjecture on A nor an exact worked example closes a group on the main meter.
