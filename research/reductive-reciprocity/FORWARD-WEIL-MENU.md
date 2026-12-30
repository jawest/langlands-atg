# Forward mixed-parity patching via the splitting Weil group

**Research draft, 30 December 2026. Not yet independently reviewed.** This is a proposed counterpart to [three-CM reverse patching](./THREE-CM-PATCHING.md), using the same elementary gluing mechanism but on the **split subgroup of the global Weil group**. It is intended to remove the nonsplit-torus norm obstruction and the separate mod-two central-character solvability hypothesis in the forward mixed-parity construction. It is not a Lean verification.

## 1. Scope and arithmetic inputs

Let F be totally real and H connected reductive with adjoint group a product of restrictions of scalars of split PGL groups from totally real fields D_k. Use the fiber-product ambient architecture of the [ambient-lift note](https://github.com/jawest/langlands-atg/tree/1a24cb3d56e7eab92efff940bd35536386a2d2fd/research/reductive-reciprocity), with M the product of the corresponding GL groups, R=Z(M) the induced central torus, J the z-extension of H by R, Q=J/J_der, and the closed embedding i:J→M×Q. The dual fiber-product square gives a unique Q-dual coordinate once the M-dual lift and the J-dual parameter are fixed. If the M-dual lift is multiplied by a scalar character ξ in the dual of M/M_der, the Q-dual coordinate is multiplied by the inverse image of ξ under the corresponding dual torus homomorphism. Write p:Q→M/M_der for the quotient map; ν(m,q)=det(m)p(q)^{-1} in this notation. Write j:R→Q for the restriction along the central kernel.

Given a geometric L-parameter φ_H, retain:

- classical weak GL reciprocity for absolutely irreducible geometric lifts, algebraic rank-one reciprocity and cyclic GL base change;
- Lie-irreducibility of every projective coordinate (restriction to every finite-index subgroup is absolutely irreducible), and the geometric-lift/Hodge-symmetry input giving actual geometric GL lifts r_{k,A} over each admissible quadratic CM extension D_kA. This is the potential liftability mechanism in [split SL cyclic](./split-sl-cyclic.md); we do not claim all geometric projective parameters meet it;
- classical algebraic torus reciprocity in the direction from geometric torus parameters to automorphic characters, functorial for norms and torus homomorphisms; ordinary complex global Weil-torus reciprocity including its finite kernel. These must be verified with the precise p-adic avatar convention;
- the already used automorphic restriction/Whittaker construction for J→M×Q, and the local restriction-defined packet comparison. For the strong finite tier retain the strong GL and torus WD compatibility inputs; at places above the coefficient prime the latter is still a separate gate.

**Proposed conclusion.** On this locus and under these inputs, arbitrary Q, arbitrary splitting degree and arbitrary central kernel are allowed. No independent invariant-character norm descent for Q, no cyclic trace comparison, no weak approximation, no mod-two residual kernel equation is needed. Obtain a globally generic cuspidal representation matching φ_H on a density-one set, and with strong local inputs at every finite place including monodromy. This is a forward existence result only, not a proof of all forms of type A or full enhanced reciprocity.

## 2. Normalize the GL descents and compare the actual upstairs torus characters

Choose a finite Galois field B/F splitting Q and the root datum and containing the normal closures of all D_k. Choose quadratic CM fields A/F jointly independent over B, with arbitrary prescribed finite sets of split places. The split-SL cyclic argument constructs an essentially unitary cuspidal GL representation P_k over D_k up to arbitrary Hecke twist, *independent* of A. Fix one P_k per coordinate. For each A choose a correcting Hecke character μ_{k,A} over D_kA with

    Π(r_{k,A}) = BC_{D_kA/D_k}(P_k) ⊗ μ_{k,A}.

One obtains this normalization by absorbing the norm pullback of the character relating a chosen descent to the fixed P_k into μ_{k,A}. Use the exact scalar conjugation comparison of the split-SL note, not just equality of projective Satake classes. The normalized base changes stay cuspidal by Lie-irreducibility.

The Cartesian dual square supplies the actual geometric Q-dual coordinate a_A for the lift r_A and φ_H|Γ_A. Let ω_A denote its algebraic automorphic character. The corrected ambient representation over A is

    (BC_A(P), θ_A),     θ_A = ω_A · (μ_A ∘ p).

Here μ_A is the character on (M/M_der)(A_A); p is the induced homomorphism after scalar extension. This twist leaves the full J_A restriction unchanged. In particular the restriction of the ambient central character to R_A is trivial, by the induced-torus central-character argument and the literal geometric landing in H-dual. No descent of θ_A is assumed.

**Claim (exact pairwise comparison).** For distinct A_i,A_j and L=A_iA_j, the two characters θ_{A_i}∘N_{L/A_i} and θ_{A_j}∘N_{L/A_j} of Q(A_L)/Q(L) are equal, not merely equal at unramified places.

Proof. Align the GL projectivizations to the restriction of the given φ_H. Over D_kL, the two geometric lifts differ by a geometric scalar character ξ_k:

    r_{k,j}|Γ_{D_kL} = ξ_k · r_{k,i}|Γ_{D_kL}.

The scalar ratio is a subrepresentation of the Hom between the lifts and hence geometric. By rank-one reciprocity, GL uniqueness and cuspidal base change, the two algebraic cusps over D_kL differ by the corresponding algebraic Hecke character ξ_{k,C}. Both also equal the same fixed BC_{D_kL/D_k}(P_k) twisted by the norm pullback of μ_{k,j} or μ_{k,i}. The ratio

    (μ_{k,j}∘N)/(μ_{k,i}∘N · ξ_{k,C})

is therefore a global self-twist of the common cusp over D_kL. Its n_k-th power is trivial by the central character, so it is finite order and has a geometric rank-one avatar. The scalar self-twist group of the geometric partner over D_kL is trivial: a self-twist intertwiner centralizes a finite-index restriction, hence is scalar by Lie-irreducibility. Thus the ratio is trivial. This uses actual GL cuspidality and strong multiplicity one, not a pointwise cyclic trace test.

The Cartesian square now gives, *as an equality of torus parameter classes over L*, a_j/a_i = (p̂ ξ)^{-1}, with ξ the scalar tuple obtained by Shapiro. Algebraic torus functoriality gives the corresponding exact identity of automorphic characters, ω_j,N / ω_i,N = (ξ_C ∘ p)^{-1}. Multiplying by the equality of correcting characters proves θ_{A_i,N}=θ_{A_j,N} on the whole adelic torus. Q need not be induced. In particular there is no appeal to a strong multiplicity-one statement for nonsplit tori, and no use of GL local self-twist vanishing at a particular place. QED, subject to the functoriality inputs in §1.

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

Strong finite existence: for any finite set S of finite places choose a fresh independent A split at every place in S (with complete disjointness from the initial triple and B). It can avoid the finitely many unwanted norm fields by the same auxiliary-field construction. The corresponding surviving menu character gives full local WD matching simultaneously on S by the local restriction-defined comparison. The subsets of the finite menu satisfying each fixed local condition have the finite intersection property, hence there is a member satisfying every finite-place condition. At a place above ℓ this requires the full torus WD avatar input; without that input state all-place matching only away from ℓ. Strong comparison remains restriction-defined; no archimedean packet or enhanced global multiplicity claim follows.

The density/pigeonhole step does not claim that every surviving Ω matches at all places, or identify the selected one effectively.

## 6. Referee gates

1. Verify pairwise equality §2 from the actual corrected lifts with the same P, including the signs of p̂ and norms, the existence of the rank-one avatar of the self-twist, and the fully functorial geometric-torus → Hecke-character map. This is the main arithmetic gate. Strong irreducibility is essential here; the earlier finite or dihedral boundary is not silently removed.
2. Check the Weil group subgroup identifications, base-change/norm functoriality for arbitrary tori of the **complex** Weil correspondence and absence of any residual ambiguity on W_{BA}. Do not assume complex continuity of the original ℓ-adic representation; only the torus characters have complex Weil cocycles.
3. Verify abstract gluing and individual extension, then the finite-menu residual kernel argument including freedom to prescribe finite splitting and exclude all unwanted quadratic fields. Test with the nonsplit even-degree induced-Q example and the V₄ and C₃² norm-one examples; these are obstructions to arbitrary descent, not necessarily to this compatible family.
4. Check whether the stronger inputs of the existing forward theory already justify local comparison at every split place before applying the menu. In particular distinguish strong GL WD, torus WD, and spherical identification for central morphisms.
5. If accepted, this would broaden the conditional type-A forward existence result to arbitrary nonsplit centers on the Lie-irreducible potentially liftable locus, complementary to the reviewed reverse theorem. No result for exceptional groups, inner/outer type-A forms, non-Lie-irreducible parameters or full enhanced packets is implied.

## Finite regression

[`checks/check_forward_weil_menu.js`](checks/check_forward_weil_menu.js) enumerates cocycles of dihedral and quaternion groups times three binary coordinates, with inversion action on coefficients Z/4. The exact hosted computation found 48 extendible split homomorphisms, 16 obstructed ones, and 3,072 compatible choices of three local extensions. In each case the individual extensions over the whole group exist exactly when they exist over one of the hyperplanes mapping onto G. The finite test does not establish the arithmetic comparison or any torus correspondence.
