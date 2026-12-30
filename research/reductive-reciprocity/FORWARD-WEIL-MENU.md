# Forward mixed-parity patching via the splitting Weil group

**Reviewed conditional paper proof, 30 December 2026.** This is a counterpart to [three-CM reverse patching](./THREE-CM-PATCHING.md), using the same elementary gluing mechanism but on the **split subgroup of the global Weil group**. It removes the nonsplit-torus norm obstruction and the separate mod-two central-character solvability hypothesis in the forward mixed-parity construction. It is not a Lean verification.

## 1. Scope and arithmetic inputs

Let F be totally real and H connected reductive with adjoint group a product of restrictions of scalars of split PGL groups from totally real fields D_k. Use the fiber-product ambient architecture of the [ambient-lift note](https://github.com/jawest/langlands-atg/tree/1a24cb3d56e7eab92efff940bd35536386a2d2fd/research/reductive-reciprocity), with M the product of the corresponding GL groups, R=Z(M) the induced central torus, J the z-extension of H by R, Q=J/J_der, and the closed embedding i:J→M×Q. The dual fiber-product square gives a unique Q-dual coordinate once the M-dual lift and the J-dual parameter are fixed. If the M-dual lift is multiplied by a scalar character ξ in the dual of M/M_der, the Q-dual coordinate is multiplied by the inverse image of ξ under the corresponding dual torus homomorphism. Write p:Q→M/M_der for the quotient map; ν(m,q)=det(m)p(q)^{-1} in this notation. Write j:R→Q for the restriction along the central kernel.

Given a geometric L-parameter φ_H, retain:

- classical weak GL reciprocity for absolutely irreducible geometric lifts, algebraic rank-one reciprocity and cyclic GL base change;
- Lie-irreducibility of every projective coordinate (restriction to every finite-index subgroup is absolutely irreducible), and the geometric-lift/Hodge-symmetry input giving actual geometric GL lifts r_{k,A} over each admissible quadratic CM extension D_kA. This is the potential liftability mechanism in [split SL cyclic](./split-sl-cyclic.md); we do not claim all geometric projective parameters meet it;
- classical algebraic torus reciprocity in the direction from geometric torus parameters to automorphic characters, functorial for norms and torus homomorphisms; ordinary complex global Weil-torus reciprocity including its finite kernel. These follow from Langlands’s abelian correspondence with the geometric-to-automorphic construction in §6 below;
- the already used automorphic restriction/Whittaker construction for J→M×Q, and the local restriction-defined packet comparison. For the strong finite tier retain the classical strong GL compatibility input. Full torus WD at the coefficient prime follows from [the reverse theorem, §9](./THREE-CM-PATCHING.md#9-discharge-of-the-two-local-inputs-reviewed-30-december) and §6 below.

**Theorem.** On this locus and under these inputs, arbitrary Q, arbitrary splitting degree and arbitrary central kernel are allowed. No independent invariant-character norm descent for Q, no cyclic trace comparison, no weak approximation, no mod-two residual kernel equation is needed. Obtain a globally generic cuspidal representation matching φ_H on a density-one set, and, assuming classical strong GL compatibility, at every finite place including monodromy in the restriction-defined sense. This is a forward existence result only, not a proof of all forms of type A or full enhanced reciprocity.

## 2. Normalize the GL descents and compare the actual upstairs torus characters

Choose a finite Galois field B/F splitting Q and the root datum and containing the normal closures of all D_k. Choose quadratic CM fields A/F jointly independent over B, with arbitrary prescribed finite sets of split places. The [split-SL cyclic argument, §§3.3 and 4.4](./split-sl-cyclic.md) supplies lifts for all but finitely many imaginary quadratic fields and constructs an essentially unitary cuspidal GL representation P_k over D_k up to arbitrary Hecke twist, *independent* of A. Fix one P_k per coordinate. For each A choose a correcting Hecke character μ_{k,A} over D_kA with

    Π(r_{k,A}) = BC_{D_kA/D_k}(P_k) ⊗ μ_{k,A}.

One obtains this normalization by absorbing the norm pullback of the character relating a chosen descent to the fixed P_k into μ_{k,A}. Use the exact scalar conjugation comparison of the split-SL note, not just equality of projective Satake classes. The normalized base changes stay cuspidal by Lie-irreducibility. The same self-twist argument below makes each μ_{k,A} unique.

The Cartesian dual square supplies the actual geometric Q-dual coordinate a_A for the lift r_A and φ_H|Γ_A. Let ω_A denote its algebraic automorphic character. The corrected ambient representation over A is

    (BC_A(P), θ_A),     θ_A = ω_A · (μ_A ∘ p).

Here μ_A is the character on (M/M_der)(A_A); p is the induced homomorphism after scalar extension. This twist leaves the full J_A restriction unchanged. In particular the restriction of the ambient central character to R_A is trivial, because the R-dual coordinate of the ambient parameter is det(r_A) · ĵ(a_A), and is identically 1 by its literal landing in H-dual. Torus reciprocity and GL central-character compatibility transport this identity. No descent of θ_A is assumed.

**Claim (exact pairwise comparison).** For distinct A_i,A_j and L=A_iA_j, the two characters θ_{A_i}∘N_{L/A_i} and θ_{A_j}∘N_{L/A_j} of Q(A_L)/Q(L) are equal, not merely equal at unramified places.

Proof. Align the GL projectivizations to the restriction of the given φ_H. Over D_kL, the two geometric lifts differ by a geometric scalar character ξ_k:

    r_{k,j}|Γ_{D_kL} = ξ_k · r_{k,i}|Γ_{D_kL}.

The scalar ratio is a subrepresentation of the Hom between the lifts and hence geometric. By rank-one reciprocity, GL uniqueness and cuspidal base change, the two algebraic cusps over D_kL differ by the corresponding algebraic Hecke character ξ_{k,C}. Both also equal the same fixed BC_{D_kL/D_k}(P_k) twisted by the norm pullback of μ_{k,j} or μ_{k,i}. The ratio

    (μ_{k,j}∘N)/(μ_{k,i}∘N · ξ_{k,C})

is therefore a global self-twist of the common cusp over D_kL. Its n_k-th power is trivial by the central character, so it is finite order and has a geometric rank-one avatar. The scalar self-twist group of the geometric partner over D_kL is trivial: a self-twist intertwiner centralizes a finite-index restriction, hence is scalar by Lie-irreducibility. Thus the ratio is trivial. This uses actual GL cuspidality and strong multiplicity one, not a pointwise cyclic trace test.

The Cartesian square now gives, *as an equality of torus parameter classes over L*, a_j/a_i = (p̂ ξ)^{-1}, with ξ the scalar tuple obtained by Shapiro. Algebraic torus functoriality gives the corresponding exact identity of automorphic characters, ω_j,N / ω_i,N = (ξ_C ∘ p)^{-1}. Multiplying by the equality of correcting characters proves θ_{A_i,N}=θ_{A_j,N} on the whole adelic torus. Q need not be induced. In particular there is no appeal to a strong multiplicity-one statement for nonsplit tori, and no use of GL local self-twist vanishing at a particular place. QED by §6.

## 3. An abstract torus gluing lemma

Let W be a topological group with open normal subgroup N and finite quotient G=W/N. Let T be a complex algebraic torus on which W acts through G. Let W_i be inverse images of independent quadratic hyperplanes under a finite elementary abelian quotient of W, jointly independent of G. Suppose continuous cocycles c_i on W_i have restrictions to N∩W_i that agree on N∩W_i∩W_j. (They need not agree on all W_i∩W_j.) Then there is a homomorphism ψ:N→T restricting literally to these homomorphisms, G-equivariant; every c_i extends individually to a continuous cocycle on W. All such global extensions, and those from the remaining jointly independent W_j, have classes in a single finite H¹(G,T)-translate.

Proof. Pick three independent hyperplanes in N's quotient onto (C₂)^3. Because N acts trivially, the c_i restrictions are homomorphisms. Apply the three-subgroup gluing lemma of the reverse note to the sections n↦(n,c_i(n)) into N×T. This gives ψ. For an additional independent subgroup, the intersections with the first two generate its intersection with N, so ψ also agrees there. For g∈W, on N∩W_i choose g_i∈W_i with the same G-image as g; possible since W_i surjects G. Then g g_i^{-1}∈N, conjugation by which disappears under ψ. Normality of N∩W_i and the cocycle rule on W_i give

    ψ(g n g^{-1}) = g·ψ(n)

for n∈N∩W_i. These subgroups generate N, so ψ is equivariant on N.

For every i, W=N W_i and N∩W_i is the common domain. Define

    C_i(n w)=ψ(n)c_i(w)   (n∈N, w∈W_i).

Changing the factorization by an element of N∩W_i leaves the value unchanged. Equivariance of ψ and the cocycle rule for c_i show that C_i is a cocycle. It is continuous by the open subgroup decomposition and gives c_i literally on W_i. For all i, C_i and C_1 agree on N; their ratio is an inflated cocycle from G. The finite-group H¹(G,T) is finite by the multiplication-by-|G| sequence and finite torsion. This proves the lemma. It is equivalent to naturality of the transgression obstruction in the inflation–restriction sequence, but avoids choosing its representatives.

Two hyperplanes alone would not generally suffice to glue a homomorphism into a nonabelian group; here the same three-hyperplane proof gives an elementary uniform construction, without relying on commutativity beyond the coefficient actions stated. For this lemma equality on the split intersections is enough.

## 4. Apply the lemma to W_F

Use the absolute global Weil group W_F and its compatible open subgroups W_A and W_B; their intersections are W_{AB}; see [Arthur, *Classifying automorphic representations*, p. 10](https://www.math.toronto.edu/arthur/pdf/Classifying_automorphic_representations.pdf#page=10). Take N=W_B, T=Q̂(C) with W_F-action through Gal(B/F). By [Langlands, *Representations of abelian algebraic groups*, Thm. 2(b)](https://publications.ias.edu/sites/default/files/representations-of-abelian-algebraic-groups.pdf#page=2), each θ_A is represented by a continuous complex Weil cocycle c_A. This parametrization need not be injective; the point is to work only on the split subgroup before gluing.

On W_{BA}, the cocycle is a homomorphism. Because Q splits over B, restriction of the complex torus reciprocity parameter to W_{BA} is exactly the tuple of rank-one characters of the norm pullback of θ_A. The theorem's finite localization kernel restricts trivially there. By §2, on each W_{BA_iA_j} these homomorphisms agree literally; even a change of representative by a torus coboundary is invisible there. The lemma therefore glues the split homomorphism and extends every c_A individually to a cocycle C_A on W_F, all in one finite menu of H¹(G,Q̂)-translates. Global torus reciprocity maps this menu to a finite menu of actual automorphic characters Ω on Q(F)\Q(A_F), with every selected θ_A equal to the norm base change of some menu member.

**Crucial distinction:** no arbitrary invariant automorphic character on Q_A has been shown to descend, and no difference in the global torus reciprocity kernel has been declared zero globally. The exact pair comparisons on W_B plus the family of actual cocycles supply the extra descent information. This is why the weak approximation examples are not counterexamples to the proposed arithmetic construction.

## 5. Remove the residual central-character defect by the finite menu

Let P be the fixed product of GL cusps. For a menu character Ω let η_Ω be the restriction of the ambient central character of P⊠Ω to R(A_F)/R(F):

    η_Ω = ω_P|_R · (Ω∘j).

The inputs over A ensure that if Ω base-changes to θ_A, then η_Ω∘N_{A/F} is trivial on the induced torus R_A. Since R is induced from the D_k and A is disjoint from their normal closures, each coordinate of η_Ω is either trivial or the quadratic character of D_kA/D_k. A fixed nontrivial coordinate can be killed by restriction to at most one field from a jointly independent family. There are only finitely many menu members. Consequently for all but finitely many members of the infinite family of A, any menu choice realizing θ_A must satisfy η_Ω=1. More generally, one can choose any fresh independent A outside the finitely many excluded quadratic fields, including when imposing prescribed local splitting conditions. This uses rank-one class field theory, not norm-surjectivity for Q itself.

Discard the menu characters with nontrivial η. The remaining finite menu consists of ambient cusps whose J restriction has trivial R-action and therefore descends to H as a cuspidal space. Select the globally generic constituent using the established ambient restriction construction with a fixed Whittaker datum.

Weak existence: some surviving Ω is used for infinitely many independent A. At good primes splitting in any one of these A, the associated H representation matches φ_H by the upstairs comparison. For any m such independent A, the complement has upper density at most 2^{-m}, plus the finite union of their density-zero exceptional sets. Thus the selected representation matches density one.

Strong finite existence: for any finite set S of finite places choose a fresh independent A split at every place in S (with complete disjointness from the initial triple and B). It can avoid the finitely many unwanted norm fields by the same auxiliary-field construction. The corresponding surviving menu character gives full local WD matching simultaneously on S by the local restriction-defined comparison. The subsets of the finite menu satisfying each fixed local condition have the finite intersection property, hence there is a member satisfying every finite-place condition. At a place above ℓ the torus avatar comparison follows from §6 and the reverse theorem §9. Strong comparison remains restriction-defined; no archimedean packet or enhanced global multiplicity claim follows.

The density/pigeonhole step does not claim that every surviving Ω matches at all places, or identify the selected one effectively.

## 6. Geometric torus parameters and local compatibility

The following lemma supplies the torus-direction input. It is independent of the GL conjecture. Let a be a geometric L-parameter for a torus T over a number field E. Langlands's global abelian correspondence, in the topology-free coefficient transport of [Buzzard–Gee §4.1](https://arxiv.org/abs/1009.0785), gives an ℓ-adic idèle-class character χ_ℓ with the local components prescribed by a. The ambiguity in passing back from the global idèle-class character is the everywhere locally trivial kernel of Langlands's Thm. 2(b).

Choose an induced torus R surjecting onto T with torus kernel. Pulling χ_ℓ to R, Shapiro identifies the components above ℓ with de Rham rank-one characters. They are locally algebraic by the Tate–Serre criterion (see [Conrad, Appendix B](https://math.stanford.edu/~conrad/papers/locchar.pdf)). On the connected kernel the algebraic part is trivial, since the pulled-back character is trivial there even on an open subgroup. The algebraic character therefore descends through the quotient lattice; the image of R(E_v) contains an open subgroup of T(E_v). This supplies an algebraic local weight λ above ℓ. Removing λ from χ_ℓ leaves a smooth character at finite places: it is locally constant above ℓ by construction, and away from ℓ a compact unit subgroup maps into finite torsion at the finitely many ramified places, with trivial inertia outside them. The connected archimedean component maps trivially to the ℓ-adic coefficient group. Transport the finite character to C by the fixed coefficient isomorphism and restore λ at infinity. The resulting Hecke character ω(a) is algebraic and trivial on T(E), since the algebraic evaluations of the two weights on E-points agree. Its Buzzard–Gee avatar has the same local Weil class as a; global uniqueness modulo the localization kernel is all that is needed. Both the weight separation and Langlands's map commute with torus morphisms and with norm pullback (Langlands Thms. 1 and 2). At ℓ apply the full local torus WD calculation in the reverse theorem §9, so this comparison keeps inertia and is not merely an equality after restricting to a splitting field.

## 7. Independent referee review

The [independent referee report, §18](https://github.com/jawest/langlands-atg/blob/b11114b4772d880d3b52b4846b76ffd699127f6c/research/reductive-reciprocity/CENTRAL-ISOGENY-REFEREE-REPORT.md#18-dots-forward-weil-menumd-at-d5ff90e-forward-direction) checked the normalization and scalar-ratio signs, the global–global norm functoriality in Langlands's Thm. 1, the finite everywhere-local kernel and its trivial restriction to a split subgroup, the gluing and the finite residual-character menu. Nontrivial scalar self-twists outside the Lie-irreducible locus remain a genuine boundary of the argument as stated. The norm-one and coupled-kernel obstructions to arbitrary norm descent are not obstructions to this compatible-family construction. The referee independently implemented exact finite cocycle controls in [Python](checks/forward_weil_menu_referee.py); in particular the quaternion semidirect example has 16 individually nonextendible cocycles, none belonging to a compatible triple. These are regression controls, not Lean proofs or evidence of an unscoped reciprocity theorem.

The theorem is conditional on the classical GL inputs and its stated geometric locus, with the named published base-change, restriction and local comparison theorems. No archimedean matching, uniqueness, general inner or outer type-A forms, exceptional occurrence or end-to-end Lean verification is asserted.

## Finite regression

[`checks/check_forward_weil_menu.js`](checks/check_forward_weil_menu.js) enumerates cocycles of dihedral and quaternion groups times three binary coordinates, with inversion action on coefficients Z/4. The exact hosted computation found 48 extendible split homomorphisms, 16 obstructed ones, and 3,072 compatible choices of three local extensions. In each case the individual extensions over the whole group exist exactly when they exist over one of the hyperplanes mapping onto G. The finite test does not establish the arithmetic comparison or any torus correspondence.


## 8. Removing Lie-irreducibility by coherent normalization of finite self-twists (30 December)

The forward existence theorem of §1 has a stronger version: replace Lie-irreducibility of every projective coordinate by **absolute projective irreducibility over D_k**. Keep cyclic potential geometric liftability, the totally real field and adjoint-factor hypotheses, and the same GL inputs. Both the weak and strong finite-place conclusions of §§1–5 hold. This includes dihedral, imprimitive and finite-image parameters satisfying the stated lifting hypothesis. It does not imply an ambiguity or multiplicity formula.

The new observation is that the scalar self-twist discrepancies on overlaps extend to a *fixed finite global group*. The proof below extracts the existence argument independently checked from [the review draft at 5f8fe31](https://github.com/jawest/langlands-atg/blob/5f8fe3128934d9a0ea84bde21fbb79dc6e68ae47/research/reductive-reciprocity/FORWARD-NON-LIE-IRREDUCIBLE.md), §§1–4 only. The illustrative examples and ambiguity claims in its later sections are not incorporated.

**Stable centralizers.** For a projective coordinate β: Γ_D→PGL_n, write G_β for its Zariski closure and K/D for the component field, defined by the kernel of Γ_D→π₀(G_β). Enlarge the fixed splitting field B/F to contain the normal closure of each such K and the finitely many fields excluded by the auxiliary-lift construction in split-SL §§3–4. For any auxiliary field A_i=FK_i and any pair or triple compositum, chosen disjoint from B in the sense that their compositum has the full multiquadratic degree over B, the image on Γ_{D A_i…} is Zariski dense in G_β: its closure contains G_β^0 by finite index, and surjects onto the component group by disjointness. Hence every actual linear lift over this subgroup is absolutely irreducible.

Let Z be the projective centralizer of G_β. If z represents a member of Z, the formula z x z^{-1}=χ_z(x)x for a matrix x above G_β defines an algebraic character of G_β into μ_n (take determinants). It is independent of the chosen matrix lifts, and hence factors through π₀(G_β). The map z↦χ_z is injective by Schur's lemma applied to the full inverse image of β. Its image S is a finite abelian group of characters of Γ_D factoring through Gal(K/D), of exponent dividing n. For every restricted geometric lift r over a disjoint overlap M_0, the scalar self-twists of r correspond exactly to projective centralizer elements, by taking an intertwiner in either direction. Thus restriction identifies S with ST(r), and remains injective on every such overlap.

**Fixed global automorphic self-twists.** The fixed cusp P exists by [split-SL cyclic §§3.3, 4.4](./split-sl-cyclic.md); choose correcting characters μ_i as in §2. Every iterated quadratic base change of Π(r_i) on the chosen overlaps stays cuspidal. Indeed the contrary would give a nontrivial quadratic self-twist trivial on the next Galois subgroup by the cyclic cuspidality criterion ([Badulescu–Henniart, Thm. E(a)](https://arxiv.org/pdf/1605.06948#page=20)); its intertwiner centralizes the irreducible next restriction, a contradiction. Consequently the base change of P on every overlap is cuspidal and its automorphic self-twists are exactly the norm pullbacks of S_C, the finite-order Hecke characters corresponding to S. This follows from the classical GL uniqueness, rank-one reciprocity and the stable centralizers just proved.

In fact ST(P)=S_C. For η∈S_C, P⊗η and P have the same cuspidal base change to D A_1. By the quadratic base-change fibre theorem (ibid., Thm. E(b)), P⊗η≅P⊗ε_1^e for e∈{0,1}, where ε_1 cuts out D A_1/D. If e=1, base-changing to D A_2 and cancelling η's self-twist there makes ε_1's norm pullback a nontrivial quadratic self-twist. The next base change to D A_1 A_2 would be noncuspidal, contrary to the previous paragraph. Thus η∈ST(P). Conversely, a member of ST(P) pulls back on D A_1 to a member of S_C. Their ratio is trivial after norm pullback, hence either 1 or ε_1 by class field theory. The latter cannot self-twist P because the base change is cuspidal. This proves equality and the desired canonical identification on all overlaps.

**Exact normalization.** As in §2, align every lift with the given projective parameter literally. On D A_i A_j write r_j=ξ_{ij}r_i; define δ_{ij}=μ_{j,N}/(μ_{i,N}ξ_{ij,C}). This is a self-twist of the common overlap cusp and hence the norm pullback of a unique d_{ij}∈ST(P). On each triple overlap the scalar ratios multiply literally, so δ_{ij}δ_{jt}=δ_{it} after norm pullback. Injectivity of restriction on S gives the exact global identity d_{ij}d_{jt}=d_{it}. Fix A_1 and replace μ_i by μ_i times the norm pullback of d_{1i}^{-1}. This preserves the GL representations because d_{1i} self-twists P. It preserves the central restriction to R either directly by the paired twist identity or because p∘j is the n-th power map and d_{1i}^n=1. The new δ_{ij} is identically 1. Applying the Cartesian square relation a_j/a_i=(p̂ξ_{ij})^{-1} and torus functoriality gives the literal equality of θ_i and θ_j after norm pullback. Apply this to each coordinate.

For the initial infinite family choose distinct imaginary quadratic K_i successively disjoint from B and the preceding compositum (and excluding the finitely many bad lifting fields). For a fresh A_* satisfying any finite set of prescribed split places, choose K_* disjoint from the fixed initial triple and B, avoiding the prescribed finite exclusions; this is possible by the prime progression construction in split-SL §3.3. The same anchored normalization works on the triples (A_1,A_2,A_*) and (A_1,A_3,A_*). Their comparisons give exact agreement on the two intersections that generate W_{BA_*}; this is sufficient for the *same* fixed finite menu in §4. No claim of agreement for arbitrary pairs that are not jointly independent is needed.

Now §§3–5 apply unchanged, including the finite central-character filter, density-one argument, and strong finite intersection argument. The local conclusions are exactly the restriction-defined finite-place comparison of §1; no additional claim about enhanced packets, multiplicity, or archimedean matching is made. This is an audited paper proof of the additional normalization step, not an end-to-end Lean theorem.
