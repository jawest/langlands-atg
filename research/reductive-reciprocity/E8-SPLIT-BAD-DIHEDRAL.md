# Full E₈ along a dihedral step with split bad places

**Proposed deduction for independent review, conditional on XXII and XXVI.A.** The manuscript’s reflection-field inequality is stated for **Weil** positions, not full E₈ positions on the arithmetic group. Here we go back to the two-period identity *before* that assumption. Full image removes the competing terms; the remaining normalization has a local hypothesis which can be secured by choosing the extension **after** the parameter. If the argument survives review, this gives nonnormal base change on a specific locus, not general E₈ reciprocity.

## 1. Claim and the field condition

Fix the equipped tower. Let $q:Z_F\to E_8(\mathbf C)$ be a bounded ordinary position with Zariski-dense image, regular root-integral infinity exponents and pinned discrete multiplicity $m_F>0$. Let $L/F$ be Galois dihedral of order $2p$ for an odd prime p. Require:

1. every archimedean place of F splits completely in L;
2. every finite place where q has nonzero Deligne monodromy splits completely in L.

One can simply require splitting at all the finitely many bad places of q. For a reflection i put $K_i=L^{\langle i\rangle}$; write $m_T$ for the pinned multiplicity of the restriction over T. The proposed inequality is
$$ m_{K_i}\ge m_F. $$
In particular the prescribed full local tuple occurs over the primitive nonnormal field $K_i$. By the [weak-witness argument](E8-WEAK-WITNESS.md) this even gives a pinned cusp with a nonzero global Whittaker period under the cited inputs. There is **no** asserted upper bound or multiplicity-one conclusion.

The model with $m_F=1,m_{K_i}=0,m_L=p+1$ in the [cyclic trace calculation](E8-DIHEDRAL-THRESHOLD.md) satisfies the deck identities. It cannot satisfy the period identities below. This explains the genuinely extra input.

## 2. Source boundary

* [XXVI.A, two periods and the principal term](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39117-L39259) works with a selected bounded ordinary elliptic edge exterior. For p odd it requires split infinite places. It invokes [XXII, elliptic selection](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L130488-L130507) and [the two-period identity](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L130848-L130878). The selected exterior lives over L. No hypothesis here requires factorization of q through the Weil projection.
* [XXVI.A, normalization of the principal pairing](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39382-L39400) allows arbitrary bounded local parameters at completely split places. At finite nonsplit places it requires zero monodromy. It gives factorization at the selected fibre, nonzero normalized scalar and product one, **not** a sign-free assertion deduced from an absolute value. The restrictions above also ensure this for the two-edge polygon $L/K_i$: a place over an originally completely split place is split, and zero monodromy stays zero under restriction.
* Only [the subsequent Gram section](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39530-L39579) starts by taking a map from $W_F$. Its comparison of lists and its treatment of extra descents cannot simply be cited for q. We replace those steps below. We do **not** invoke its [reflection-field proposition](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39817-L39843) on a dense arithmetic position.

## 3. Why only the identity marking survives

At each of the ground, vertex and edge levels the image remains dense by finite index and connectedness. [XXVI.A, Lemma 33.2](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L38844-L38872) gives one ordinary class at each specified exterior, trivial centralizer and trivial symmetry. The primitive mass $B_D$ at that tuple is $m_T$: the reciprocal-centralizer sum is one, and for split E₈ the group already has simply connected derived group and trivial centre. This equality also makes sense when the count is zero. The edge itself occurs by cyclic transport through the rotation-fixed field, using [cyclic return](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L10940-L10981) twice.

Select the exterior of $q|_L$ and its archimedean orbit in the two-period calculation. By the [marking calculation](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39213-L39241), each corrected auxiliary edge position at marking $\kappa$ takes values in $Z_D(\kappa)$. Its exterior is the chosen one, so uniqueness makes its image dense. Consequently $\kappa$ is central and $\kappa=1$. This argument applies to the **corrected edge image**, not merely to the original auxiliary group. It makes the fresh-place reflection-slot computation unnecessary.

At identity marking a surviving ground position restricts to the chosen edge class. Align on $Z_L$. Since $Z_L$ is normal in each ground group used here, the quotient of two extensions centralizes its image. That centralizer is trivial. Thus the only possible descent over F is q, and over $K_i$ it is $q|_{K_i}$. This is uniqueness of arithmetic maps; the vertex's **spectral** multiplicity has not been assumed positive.

## 4. Two columns suffice

Take distinct reflections i and j. They generate the dihedral group. Use the pair $(i,j)$ over F and the two repeated pairs over $K_i,K_j$ as [in XXII's description of the polygons](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L123497-L123539). Fix the same pinning, trace character, sectors and cut in the three calculations. Use the unique neutral finite sectors and split archimedean slots. Choose a usable open test $f_i$ with vertex pin one at each slot for the prescribed vertex localization, likewise $f_j$. These are **local** pins, not assertions of vertex automorphy. There is no competing lower localization to eliminate.

Here is the analytic interface to audit. Use the cut and the rank-one Whittaker contractions of [XXVI.A](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39162-L39191), with regular representatives at the prescribed infinitesimal fibre as in [the product calculation](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39749-L39805). The latter step uses finite generation, regular representatives and the unique tempered orbit, not a realization of q as a Weil map. Equivalently, follow [the single-reference calculation](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39420-L39457) **only through the selection of its one principal term**. Do not use its proportionality of period vectors on a line: the upper isotype here may have arbitrary multiplicity. The local response has already been calibrated on other references. On the edge the full isotype is selected, with the local Whittaker contraction killing non-generic local members.

Write $u=q|_L$, $h_i=q|_{K_i}$ for the corresponding tuples. In the common pinned multiplicity space put
$$
 v_i=\frac{D^\Sigma(h_i)}{\sqrt{D^\Sigma(u)}}\,(1\otimes W\Pi_u(f_i))\ell_i^*
$$
using exactly the positive adjoint factors and measures of [the cut formula](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39136-L39178). Before rescaling, the identity marking contributes
$$
 B_D(z)\frac{D^\Sigma(u)}{D^\Sigma(h_i)D^\Sigma(h_j)}
$$
by the principal coefficient, local product factorization and product of phases. Here z is q for the distinct pair and $h_i$ for the repeated pair. The orientation field in the latter comparison is L over $K_i$. Read the formula as zero if the ground coefficient is absent. No ground or vertex spectral mass is a divisor. Thus
$$
 \|v_i\|^2=m_{K_i},\qquad \|v_j\|^2=m_{K_j},\qquad
 \langle v_i,v_j\rangle=m_F .
$$
Cauchy–Schwarz and conjugacy of the reflection fields give the claim. Even the weaker goal of positivity would only require a nonzero mixed product and vanishing of the repeated product at a missing vertex.

**Audit target.** The decisive point is simultaneous use of the *same* smoothed edge vectors in the repeated and distinct identities, with regular representatives matching their contractions. A hypothesis that these representatives, corrected edge maps or pins require a global Weil reference beyond the local normalization would break the argument. The letter of the later Gram proposition is not itself permission to drop its hypothesis.

## 5. A genuinely nonnormal experiment

Take $F=\mathbf Q(i)$ and restrict a [full regular Yun example over $\mathbf Q$](E8-YUN-FIELD-OF-ORIGIN.md) to F. Its count is positive by totally real multiplicity one and cyclic transport. Fix its finite bad places. Construct a cubic over F by weak approximation on monic coefficients:

* make it separable and split at every bad place (take small neighborhoods of three distinct local roots, including at small residue fields);
* at a fresh prime $\mathfrak p$ over a split odd rational prime of residue characteristic greater than three, impose a tame Eisenstein cubic, and at its conjugate impose complete splitting;
* at another fresh prime impose squarefree factorization of type $(1,2)$.

The cubic is irreducible, and a transposition forces its splitting field L to have group $S_3$. Complete splitting at the prescribed places passes to L. The cubic vertex K is neither normal nor reached by a cyclic tower over F. In fact L and its complex conjugate have *different* ramification at $\mathfrak p$, so K cannot be stable under complex conjugation: stability would make the normal closure stable. Thus K is not CM. There is no other proper intermediate field between $\mathbf Q$ and K besides F: another quadratic subfield would give degree four dividing six; a cubic subfield would give K as its compositum with F. The normal closure over F of such a compositum would be the splitting field of a rational cubic over F and is stable under complex conjugation, a contradiction.

The proposed argument therefore reaches a non-CM field outside the totally real plus cyclic path for this source. It does not cover arbitrary native positions on K. Nor does it settle $\mathbf Q(\sqrt[3]{2})/\mathbf Q$: the archimedean place there does **not** split in the normal closure. A separate local comparison is needed for a reflection acting at infinity.
