# Occurrence of full E₈ positions along towers of nonnormal cubics

**Status.** This is a conditional proof. The pinned December manuscripts are taken as hypotheses: openai/math `a2bbc6fd79ca59f967fa6599169d1e688ca75185`, under `preprints/The-arithmetic-tensor-curve-December-30-2026/`. Links **X**, **A** and **XXI** point to line ranges of XXII, XXVI.A and XXI at that commit. Theorem numbers were recomputed from the `\newtheorem{…}[section]` counters.

The note builds on two earlier documents:

* the [first referee report](https://github.com/jawest/langlands-atg/blob/d845976186af72b926b9e676a1c6bd7e6a21d3f4/research/reductive-reciprocity/E8-NATIVE-SOURCE-REFEREE.md), cited below as **R**;
* the [selector note](https://github.com/jawest/langlands-atg/blob/251bbf13d7bced09d9ddca6a97f616c3a2063052/research/reductive-reciprocity/E8-NATIVE-SOURCE-REVIEW.md) on `review/dot-pgl-central-bridge`. That note also corrects R's item C9: the factor 5² for X³−22X−11 is a polynomial index, not ramification.

The note uses no Gram matrix, no numerical period normalization and no inequality among counts.

## 0. Verdict

**The stronger statement holds under the pinned manuscripts, as Theorem T below.** The two checks left open in R §2.9 close directly from XXII §§226, 233, 235, 245–246, without identifying the two selectors.

The local input beyond printed statements is Lemma N: **a nonzero usable regular response at every local slot**. Some cases of Lemma N follow from printed statements alone:

* split slots;
* slots with zero monodromy;
* discrete local maps, by exact transport from a totally real reference.

The remaining case is a **non-discrete local map with nonzero Deligne map**. There, continuity of the scalar α is not enough. The nonvanishing comes from three facts taken together:

1. C_v equals a *fixed nonzero constant* on a dense set of realized twists.
2. The component ratios r are constant on infinitesimal components.
3. The adjoint factors are units.

§5 gives the shortest route. It does not need the baseline product formula.

If a reader accepts only printed statements, **the minimal missing lemma is Lemma N in case (N3)**. Its proof in §5.3 re-runs the *proof* of A Lemma 34.1 with nonzero monodromy, not its statement.

Some questions are untouched:

* **Primitive A₄ quartics.** The method does not reach them; see §8.
* **Cyclic cubic steps.** The method does not handle them.
* **Constructing a position.** The theorem never constructs an arithmetic position; it only propagates occurrence of one that is given.

## 1. Statement

**Theorem T (conditional).** Let F be a totally imaginary number field. Let q be a full bounded ordinary arithmetic position of split E₈ over F. Here full means Zariski dense; there is no integrality, geometricity, multiplicity or finite-monodromy hypothesis. Assume n_F(q) > 0, where n is the pinned discrete multiplicity at the tuple of the position (X Cor 221.3; A L38816–L38820).

Let F = F₀ ⊂ F₁ ⊂ ⋯ ⊂ F_r be any tower in which each F_{k+1}/F_k is a cubic extension that is **not normal**. Then n_{F_k}(q|_{F_k}) > 0 for every k.

**Inputs used.**

* **XXI:** Thm 1.3(1) (L302–L314), used only for the references.
* **XXII, comparison machinery:**
  * §226 (L123497–L123658);
  * §233.2 and Thm 233.1 (L125226–L125233, L125369–L125400);
  * §235 (L126192–L126331);
  * Lemma 245.4 (L130095–L130177);
  * Props 246.4 and 246.7 (L130488–L130620, L130848–L130968);
  * Def 247.2 with its independence paragraph (L131192–L131222).
* **XXII, local and multiplicity facts:**
  * Thm 204.10 and Cor 204.12 (L114533–L114551, L114712–L114738);
  * Cors 221.3 and 221.4 (L121748–L121883);
  * the pure Whittaker transform (L96924–L96945).
* **XXVI.A:**
  * Lemma 33.2 (L38849–L38872);
  * Prop 33.4 (L38909–L38923);
  * the setup of §35 (L39117–L39190);
  * Lemmas 35.1–35.3 (L39192–L39378);
  * Prop 35.4 (L39381–L39529).
* **External:** Afgoustidis–Aubert [§2.1, (2.1)–(2.2)](https://arxiv.org/pdf/1901.00144#page=3), which holds over any local field.

**Not claimed.**

* No new arithmetic position is constructed over F_k: the position is q|_{F_k}.
* The conclusion is not multiplicity one or any numerical value.
* Nothing is said about cyclic cubic, quadratic or quartic steps.

## 2. One S₃ closure: the two comparisons

Fix a step, writing F for F_k and K for F_{k+1}. Let L be the normal closure of K/F; its group is S₃ because K/F is a nonnormal cubic. Let i be the reflection with L^{⟨i⟩} = K, and let j ≠ i be another reflection. The polygon conventions are in X L123508–L123527.

* **The cross comparison** has ground F and six edges. Its vertex groups are R_{K/F}E₈ and R_{K_j/F}E₈, and its edge group is R_{L/F}E₈.
* **The repeated comparison** is "repeating r uses the two edges of A/A^{⟨r⟩}, with A^{⟨r⟩} as ground field" (X L123518–L123523). Its ground is K and its edge group is R_{L/K}E₈.

All of F, K and L are totally imaginary. Hence:

* every infinite place is split, as required for odd a = 3 (A L39124–L39125);
* a = 1 with i = j is allowed (A L39122);
* **every sector is neutral**. Local H¹ of simply connected E₈ is trivial at finite places and at complex places, and ker¹ = 1 (X L123555–L123571). So the global charts may be taken to be the inclusions, with b_i = 1 in X (226.1).

Write J_ij for the selected left side of X Prop 246.7 for the cross comparison, and J_ii for the repeated one:

J(f) = Σ_{Π selected} ℓ₁ Π(f) ℓ₂^* (X L130851–L130855).

## 3. Closing R §2.9(a): same groups, same functional, same exterior and orbit

1. **Groups and vertex functional.** In both comparisons the adelic edge group is E₈(𝔸_L) and the Hilbert space is L²(E₈(L)\E₈(𝔸_L)); A_E is trivial. The color-i vertex is E₈(K)\E₈(𝔸_K), embedded by the identity incidence maps (X L123530–L123532).

   The period D_i^{T}(φ) = ∫ F^{T}(v) φ(ι_i(v)) dv (X L123643–L123646) is therefore **the same functional** in both comparisons. The only possible difference is a positive Haar scale, which comes from the trace-form conversion of self-dual measures (X L123592–L123600).

   On a cuspidal isotype the truncated periods converge to the full period (X L130899–L130909), so truncation plays no role.

2. **Cut and tests.** Fix a cut Σ_F of F and use every place of K and L above it, so both comparisons see the same set Σ_L of edge places. A cut test in both comparisons is a function on ∏_{w∈Σ_L} E₈(L_w), the same space. Outside the cut, both selections restore the original hyperspecial probabilities (X L130505–L130507), so the outside vectors are the same spherical unit vectors.

3. **Exterior and archimedean orbit.** We **do not** claim that the two selectors are equal. The cross selector translates at places of F that split completely in L; the repeated selector uses places of K that split completely in L. We use only the *output* of X Prop 246.4.

   The proof finds, for every surviving term, "an arithmetic map over L reading the prescribed classes at all but finitely many places of absolute residue degree one". Such places of L lie over completely split places of **either** ground, because L/F and L/K are both Galois (X L130550–L130553). Lemma `indices:linear` then "recovers the entire exterior" (X L130553–L130556).

   So in both comparisons the surviving discrete terms are **exactly the cuspidal isotypes whose edge exterior is the full exterior of q|_L**; X L130892–L130894 records that only selected cuspidal isotypes remain.

   The archimedean orbit WΛ lies in the weight space of ∏_{w|∞ of L} E₈(L_w). Both embeddings are included at each complex place, and W_∞ is the product of the absolute Weyl groups (X L128603–L128605). This space is indexed by the infinite places of L in both comparisons, so the orbit is literally the same set.

**Conclusion.** J_ij and J_ii sum over the same set of isotypes Π and use the same color-i functional. Hypothesis 1 of [E8-FIXED-CUT-VANISHING.md](E8-FIXED-CUT-VANISHING.md) holds.

## 4. Closing R §2.9(b): uniform finite lists and admissible rank-one tests

**Uniform lists.** X Prop 246.7 already states that "the cuspidal lists stay finite with arbitrary levels in the cut" (X L130950–L130953). For a **full** position something sharper holds.

By A Lemma 33.2 (uniqueness at a full exterior), every arithmetic index at the exterior of q|_L reduces to q|_L. By the proof of X Cor 221.3 ("the disjointness of bounded local packets forces the tuple to be y at every place", X L121789–L121791), every selected Π has local components in the packets of the single tuple y_L = tuple of q|_L.

So at each cut place the list is the finite L-packet tensor Π(y_{L,w}). This list is independent of every test and level. Outside the cut, all selected Π are unramified with the same Satake classes.

**Admissible tests.**

* A finite-place polygon test must be regular semisimple (X L125229–L125230).
* One finite place must stay regular, with units outside the cut (X L126317–L126320).
* Regular tests may be replaced by normalized tests. Normalization preserves every vertex-invariant distribution (X Lemma 235.1, L126208–L126212).
* Normalized regular tests have regular matches satisfying the support condition (X Prop 235.2, L126255–L126272). This is the condition required by X Lemma 246.6 (L130769–L130771).

X Lemma 245.4 produces **regular semisimple** compact smooth tests, at finite places and at infinity, that prescribe arbitrary matrices on D₁(π) ⊗ \overline{D₂(π)} for a finite list of irreducibles. It "allows the normalization of regular representatives" (X L130095–L130111).

For the repeated comparison take D₁ = D₂ = D_i, and at each cut place prescribe the rank-one form (λ, μ) ↦ λ(u_w)\overline{μ(u_w)} on the class of each packet member. Then expand global periods place by place (X L130171–L130177). This gives

J_ii(f_u) = Σ_Π c_Π Σ_a |ℓ_{i,Π,a}(u_Σ ⊗ u°)|², with c_Π > 0.

Because the list is the fixed packet tensor, the realizing test cannot reach any representation outside the list. **This is the admissible rank-one family required by hypothesis 2 of the fixed-cut note.** Enlarging the cut to accommodate any smooth vector is harmless, because the vanishing in §5.1 holds on every cut.

## 5. Local responses

### 5.1 The two ground terms

Apply A Lemma 35.1 (L39192–L39213) to both comparisons. The edge image of q|_L is full, so the affine marking is 1 (A L39217–L39224).

The descents to the ground are unique. Two descents agreeing on Z_L differ pointwise by the centralizer of q(Z_L), which is trivial. The symmetry is also trivial, so B_D = n (X Cor 221.4, L121838–L121851). Hence, for regular tensor tests f = ⊗f_v:

* J_ij(f) = \frac{n_F(q)}{r(q)} \frac{A(q_L)}{A(q_K)A(q_{K_j})} ∏_{v∈Σ_F} R_{q_v}(f_v);
* J_ii(f) = \frac{n_K(q|_K)}{r(q|_K)} (⋯) ∏_{w∈Σ_K} R_{q_w}(f_w).

The adjoint ratios are finite and nonzero (A L39155–L39160).

If n_K(q|_K) = 0, then J_ii ≡ 0 on every admissible test of every cut, **whatever the repeated local responses are**. So the repeated comparison needs no local input.

### 5.2 Lemma N and its reduction to α ≠ 0

**Lemma N.** Let v be a finite place of F, with the labelled local S₃-polygon at v for a pair i ≠ j, and let z = q_v be any bounded ordinary local map. Then some regular test φ at v satisfies R_z(φ) ≠ 0. At complex places this holds as well.

*From α ≠ 0 to a regular test.* Three facts from the sources are needed.

* **Pins exist and are nonzero.** Pins are defined for "open" parameters, and open means that the adjoint factor is regular at one (X L96926–L96945). Every bounded map is open, since its Frobenius eigenvalues satisfy |λ| ≤ 1, and each tempered packet has exactly one generic member. The pins of distinct parameters are linearly independent on the sum over sectors (X L131202–L131216). At a finite place only the neutral sector exists (A L39442), so the pins p_{i,z_i} and p_{j,z_j} are nonzero on some open tests f and g. In other words, **usable pairs exist at every bounded z.**
* **Factorization through the upper fibre.** R_z factors through the upper infinitesimal fibre. For N = 0 this is A Prop 35.4 (L39393–L39395); for N ≠ 0 it is §5.3.
* **Regular representatives.** The fibre is over the *infinitesimal* parameter. It may meet several Bernstein components: packets at a jump, or members with different cuspidal supports. Its ideal still has finite codimension in the Bernstein center of the finitely many components, because the twist torus maps finitely to Inf (A L39306–L39316). X Lemma 245.4 (second assertion) therefore gives a regular φ with the same fibre class as f⋆g.

Then R_z(φ) = α_z \overline{p_{i,z_i}(f)} p_{j,z_j}(g). **So Lemma N is equivalent to α_z ≠ 0.** Since C_v(z) = α_z × (finite nonzero adjoint ratio) × (positive r-ratio) (A (35.3), L39337–L39343), this in turn is equivalent to C_v(z) ≠ 0.

### 5.3 The four cases

* **(N0) Complex or completely split v.** A Prop 35.4, first paragraph of the proof (L39399–L39424), gives α_z = r_v(z) > 0 for every bounded parameter; r = 1 at infinity.
* **(N1) Nonsplit, zero monodromy.** A Prop 35.4 states that C_v(z) is nonzero and constant on the labelled polygon (L39395–L39397). This includes reducibility points, through the joint approximation and Lemma 35.2 inside its proof (L39493–L39499).
* **(N2) Nonsplit, nonzero Deligne map, z discrete** (finite centralizer). This is the exact-transport route of R §2.8.
  1. Realize k as B_u for a totally real B, by polynomial approximation and Krasner.
  2. Place a polygon P/B with split real places and the same labelled local map at u (A Lemma 35.3).
  3. Use the shrinking-level construction of R §2.1–2.5: the pinned discrete member of z at u, isolated after the supercuspidal cut by AA (2.1); a Coxeter supercuspidal at a and deep level at b, both completely split in P; principal-exponent discrete series at the real places.
  4. The resulting position is full, because j ≠ 0 makes the image nonabelian and the Coxeter argument applies (A L39083–L39101).
  5. Prop 33.4 gives unit counts on all four totally real fields.
  6. The single-line computation (A L39426–L39470) gives ∏_w R_w ≠ 0 on the reference ("This form is nonzero", L39453).
  7. R_u depends only on local data: the labelled local polygon with all its sheets, z, the neutral sector, the charts, the trace-pulled additive character and the measures of X §226.3. Under B_u ≅ F_v over ℚ_p these are identical, so R_z ≠ 0.
* **(N3) Nonsplit, nonzero Deligne map, z not discrete.** The shortest route has five steps.
  1. **Density.** Let T be a maximal torus of Z(z)° and z_t = z·t. BRT §1 ([E8-BLOCK-AND-RANK-TESTS.md](E8-BLOCK-AND-RANK-TESTS.md)) and R §5.2–5.3 realize, at every t, global references on **one fixed** polygon P/B. Their local maps at u are z_{t_n} with t_n → t. The Coxeter place a_n and the deep place b_n may vary with n but are completely split in P. Everything else is hyperspecial.
  2. **A fixed nonzero value.** On each reference the single-line computation gives ∏_{w∈Σ_n} C_w = 1. This is "Substitution of the three cut squares" (A L39466–L39470), which is valid at any slot, since its factorization step (L39462–L39466) makes no monodromy assumption.

     The cut is fixed except for the split places a_n, b_n, where C = 1. At the other nonsplit places of P/B the reference is spherical, and C_w is the zero-monodromy constant C_w^0 of that labelled slot (N1).

     Hence C_u(z_{t_n}) = c_P := (∏_{w≠u nonsplit in cut} C_w^0)^{-1} ≠ 0, **independently of n and t**. The baseline product ∏C^0 = 1 (A L39520–L39528) is not needed; it would identify c_P with C_u^0.
  3. **Continuity.** A Lemma 35.2 (L39272–L39335) is stated for "a bounded finite parameter" with no monodromy qualification. On a dense set it has the factorization and the product-pin formula, so α_t is continuous at every usable pair, and the factorization holds at every t.
  4. **r does not jump.** X Thm 204.10 makes r_G constant on each component of Inf_G. On every sheet of residue degree d the family t ↦ Inf(z_t|_E) is connected: Frobenius is multiplied by t^d, times a fixed commuting inertia factor. So every r in C_v is constant on the family.
  5. **A is a unit.** The inertia-fixed highest lines of the j-strings are stable under t. Their Frobenius eigenvalues have modulus q^{−m/2} ≤ 1, so each factor 1 − q^{−1}λ is a continuous nonvanishing unit.

  Steps 2–5 give C_v(z_t) = c_P ≠ 0 at **every** t, including reducibility points, so α_z ≠ 0.

**Why this is more than continuity.** Lemma 35.2 gives only continuity of α at a usable pair, and a continuous α could vanish at a jump. What excludes a zero is that α_t = c_P/(A(t)·ρ) on a dense set, where A(t) is a continuous unit and ρ is constant. The limit is therefore c_P/(A(t₀)ρ) ≠ 0.

**The three audited points.**

* **Open tests:** pins are nonzero at every bounded parameter, including a jump. Usability is an open condition, so a pair usable at t₀ stays usable nearby.
* **Component ratio:** r depends on Inf, not on π₀ of the centralizer, so it cannot change at a jump.
* **Upper fibre:** the fibre dimension may jump. Lemma 35.2 works with the module of germs, which is finite over the infinitesimal center by X Lemma 245.4, and "gives factorization on the fiber, even where its dimension jumps" (A L39326–L39328). Regular representatives exist by the finite-codimension surjection.

## 6. Proof of Theorem T and the induction

**One step.**

1. Suppose n_K(q|_K) = 0. Then J_ii ≡ 0 on every admissible test of every cut (§5.1).
2. By §4 the rank-one tests give, for every selected isotype Π, every copy a and every smooth u: ℓ_{i,Π,a}(u) = 0.
3. By §3 the cross comparison sums over the same isotypes with the same ℓ_i. For any admissible f, Π(f)ℓ_j^* is a smooth vector of Π, so J_ij ≡ 0.
4. By Lemma N choose φ_v with R_{q_v}(φ_v) ≠ 0 at every v ∈ Σ_F. By §5.1, J_ij(⊗φ_v) ≠ 0 because n_F(q) > 0. This is a contradiction.

**The output satisfies every hypothesis of the next step.**

* **Totally imaginary:** K is a finite extension of a totally imaginary field.
* **Position:** q|_K is a homomorphism of Z_K = b^{-1}(W_K) ⊂ Z_F (X L528–L533). XXVI.A itself treats it as a full bounded position over K (A L38869–L38871).
* **Full:** a finite-index subgroup of a Zariski-dense image has finite-index Zariski closure in the connected group E₈, hence is dense.
* **Bounded ordinary:** restriction of local maps uses the identity on the Deligne factor (X L551–L556), so boundedness is preserved, and so is the ordinary shape.
* **Positive count:** n_K(q|_K) > 0 is the conclusion. By Lemma 33.2 every index at the exterior of q|_K is q|_K, so B_D(q|_K) = n_K(q|_K) > 0 is the ground mass of the next cross comparison.
* **Local responses:** Lemma N is universal in the local field and the local map, so it applies to all restricted local data over K.

Induction on k proves Theorem T.

**Occurrence versus construction.** The conclusion n_K > 0 is *occurrence*: a discrete automorphic representation of split E₈ over K whose pinned member lies at the tuple of q|_K. No arithmetic position is ever constructed in the tower; restriction supplies it, and Lemma 33.2 identifies it as the unique index. The direction of X Cor 221.3 that *creates* a position from an occurring cusp is used only once, when q itself is built (R §2.3) or in building the local references of (N2)/(N3). The theorem says nothing about positions over F_k that are not restrictions.

## 7. A worked two-step example with a second cubic not pulled up from F

**The fields.** Let F = ℚ(i) and π = 2+i, with v = (π) and v̄ = (2−i). Put K₁ = F(π^{1/3}) and K₂ = F(π^{1/9}).

* X⁹ − π is Eisenstein at v, so [K₂ : F] = 9 and [K₂ : K₁] = 3.
* ζ₃ ∉ K₁, because [K₁ : F] = 3 is odd. So both K₁/F and K₂/K₁ are nonnormal cubics, with closures L₁ = K₁(ζ₃) and L₂ = K₁(ζ₃, π^{1/9}).
* All of these fields are totally imaginary.

**K₂ is not pulled up from F.** Let M = F(ζ₉, π^{1/9}) be the normal closure of K₂/F.

* [F(ζ₉) : F] = 6, because ℚ(i) ∩ ℚ(ζ₉) = ℚ: the two fields ramify only at 2 and only at 3 respectively.
* v is unramified in F(ζ₉) and v(π) = 1 there, so π is not a cube in F(ζ₉).
* Hence Gal(M/F) ≅ ℤ/9 ⋊ (ℤ/9)^×, of order 54. The fixed group of π^{1/9} is a complement H of order 6.
* The subgroups between H and G are H·N′ with N′ ⊂ ℤ/9. These are characteristic, so they are 0, 3ℤ/9 and ℤ/9.
* Therefore K₁ is **the only** cubic subfield of K₂ over F, and K₂ ≠ K₁K′ for every cubic K′/F.

**The position.** Let q be the native position of R §4: Steinberg at v, spherical at v̄, a Coxeter place a and a deep-level place b. Choose b completely split in M; this is a Chebotarev condition compatible with the original requirement that b split in L₁ ⊂ M. Then n_F(q) ≥ 1. Under the fixed-cut hypotheses, which are now closed in §§3–4, R §2 gives step 1: n_{K₁}(q|_{K₁}) ≥ 1.

**Step 2 over K₁, polygon L₂/K₁.** The cut slots are as follows.

| Place of K₁ | Local field | L₂ locally | q_w | Case |
|---|---|---|---|---|
| w | v | K_{1,w} = ℚ₅(5^{1/3}), using π/5 ∈ ℤ₅^{×3} | π^{1/3} is a uniformizer, so the local extension is ℚ₅(5^{1/9}, ζ₃): local S₃, nonsplit | Steinberg, **discrete** | (N2) |
| two places | over v̄ | ℚ₅ and ℚ₂₅, where π ≡ 4 is a cube | π^{1/3} is a unit | spherical | (N1) |
| places | over (1+i) and over 3 | — | — | spherical | (N1) |
| places | over a | — | — | Coxeter, N = 0 | (N1) |
| places | over b | — | split in L₂, since b splits in M | — | (N0) |
| all places | complex | — | split | — | (N0) |

For (N2) at w, use a totally real B with B_u ≅ ℚ₅(5^{1/3}). For example B = ℚ(β) with β³ − 25β − 5 = 0; R §2.7 shows ℚ₅(β) ≅ ℚ₅(5^{1/3}). Then place, over B, a polygon realizing Gal(ℚ₅(5^{1/9}, ζ₃)/ℚ₅(5^{1/3})) at u with split real places (A Lemma 35.3). Under B_u ≅ K_{1,w} over ℚ₅, the trace-pulled characters agree.

Theorem T then gives **n_{K₂}(q|_{K₂}) ≥ 1**, over the degree-18 field ℚ(i)((2+i)^{1/9}).

This example uses only cases (N0)–(N2): exact transport of discrete data, plus zero-monodromy normalization. It does **not** use the packet-jump case (N3). That depends on the choice of b. With the original construction, where b splits only in L₁, the places of K₁ above b contain ζ₃, and L₂ can be a nonsplit unramified Kummer cubic there. The uncontrolled q_b may then be non-discrete with N ≠ 0, and step 2 needs (N3).

## 8. Why this does not reach a primitive A₄ quartic

Each step of the method proves "ground count > 0 ⇒ vertex count > 0" for a vertex field. A vertex field is the fixed field of an involution in a Galois group generated by two involutions: dihedral, Klein four, or order two (X L123508–L123527; A L39120–L39125).

A vertex field therefore has degree p (an odd prime) or 2 over its ground. It is reached only through a chain of subfields. Let K/F be a quartic whose closure has group A₄.

* **No chain exists.** The point stabilizer C₃ is maximal in A₄, so F and K are the only fields between F and K. One step would have degree 4, which is neither 2 nor an odd prime.
* **No other ground works.** A ground F′ ⊂ K with F′ ⊉ F does not carry q, since q is not defined over F′ unless it descends. Positivity over F′ is neither given nor produced.
* **Going up does not help.** The closure L/F passes through the cyclic cubic R = L^{V₄}. A cyclic cubic contains no involution, so it is not a vertex field. A Lemma 33.2 gives only the reverse implication for cyclic steps: m_K = 1 ⇒ m_F = 1 (A L38851–L38852). Even positivity over L would not descend to K ⊂ L. Descent is the ascent direction of A Prop 37.1(2) (L39836–L39839), which needs regular root-integral weights at every embedding; those are unavailable for a totally imaginary source with free complex weights.

So a primitive A₄ quartic needs a genuinely four-sheet comparison. The tetrahedral program on `review/dot-pgl-central-bridge` pursues this, for example [E8-QUARTIC-PERIOD-PATHS.md](E8-QUARTIC-PERIOD-PATHS.md). Theorem T neither supplies nor obstructs it.

## 9. Residual risks, ranked

1. **Locality of R_v.** (N2), (N3) and Lemma N at the target all identify a local response computed on a totally real reference with the response of q. A Prop 35.4 asserts that C_v is a constant "for the labeled local polygon" (L39395–L39397), and X §226 fixes the local charts and measures. But no printed sentence says that R_v is independent of the global field outside the ingredients listed in §5.3 (N2).
2. **Holomorphy at N ≠ 0 in A Lemma 35.2.** The statement covers bounded finite parameters, but the holomorphy is asserted from the local bounds of X §246 rather than proved for nonzero monodromy. Only (N3) depends on it.
3. **The references in (N2)/(N3)** re-run the *proof* of A Lemma 34.1 with shrinking level and nonzero monodromy (R §§2.1–2.5, 5.2–5.3). They do not apply its statement, which requires zero monodromy.
4. **The first link.** For a given q the theorem assumes n_F(q) > 0. For a native q over ℚ(i) that rests on R §4, including the same inputs.
