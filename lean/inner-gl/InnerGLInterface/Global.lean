/-
Global interfaces for `H = GL_m(D)` over a number field and the *conditional*
assembly of Theorem A (INNER-GL-FULL-CLOSURE.md §2) from them.

The split cuspidal representations are the pinned gln
`AutomorphicRepresentation.Rep F p`, and their local parameters are the pinned
families `AutomorphicRepresentation.Fam F p` with `Rep.Rec` (module
`Functoriality/Statements/Statements/AutomorphicRepresentations/Functoriality`,
an 8-module gln closure).  The Galois side enters only through `Seeds`.  That
structure records exactly what the pinned `Model.AdicReciprocity` supplies
for *irreducible* seeds (fields `galois`, `automorphic`, `cuspidal`,
`form_unique`, `representation_unique`), together with the geometric
Frobenius normalization `ε_ℓ ↔ ν`.  The gln module stating
`AdicReciprocity` pulls in a closure of about 68k modules, which is not
built here, so this link is an interface and not an import.

Proved here, from the hypothesis structures and the verified core:
* `supportOf_injective`, `exists_starts`: L-algebraic cuspidal supports are
  exactly the multisets of seed starts, and these are faithfully coded;
* `theoremA_exists` (Galois → automorphic): every admissible `R` of
  dimension `md` has an L-algebraic automorphic `π` with the decoded support;
* `theoremA_param` (automorphic → Galois): every L-algebraic `π` has an
  admissible `R`, and two such `π` have the same `R` iff they have the same
  cuspidal support.

**Not formalized.** The existence of any automorphic representation, the
Badulescu–Renard transfer, Langlands's constituent theorem, the inner and
split LLC, and gln reciprocity.  All of these are fields of the
hypothesis structures below.
-/
import Functoriality.Statements.Statements.AutomorphicRepresentations.Functoriality
import InnerGLInterface.Local

namespace InnerGL.Interface

open InnerGL

variable (F : Type) [Field F] [NumberField F]

/-- Global objects for `H = GL_m(D)`, `deg D = d`. -/
structure InnerGLData where
  d : ℕ
  m : ℕ
  /-- local data at every finite place (index `d_v` etc.) -/
  loc : ∀ v : RamanujanSelberg.Pl F, InnerLocalData (LocalCorrespondence.lf v)
  /-- actual irreducible automorphic representations of `H(𝔸)` in the
  Borel–Jacquet/Langlands constituent sense, up to isomorphism -/
  AutRep : Type
  LAlg : AutRep → Prop
  /-- essentially cuspidal automorphic representations of `GL_r(D)(𝔸)`, `r` varying -/
  Cusp : Type
  cuspRank : Cusp → ℕ
  /-- the essentially cuspidal inducing support -/
  support : AutRep → Multiset Cusp
  /-- unitary cuspidal representations `ρ` of split `GL_p`, up to isomorphism -/
  SplitCusp : Type
  splitRep : SplitCusp → Σ p, AutomorphicRepresentation.Rep F p
  /-- the minimal compatible length `k_ρ` -/
  minLen : SplitCusp → ℕ
  /-- **Start convention** (INNER-GL-FULL-CLOSURE (2)):
  `C(ρ, x) = 𝐆⁻¹(MW(ρ, k_ρ) ν^{x + (k_ρ−1)/2})`, the inner cusp whose split
  cuspidal support is `ρν^x, ρν^{x+1}, …, ρν^{x+k_ρ−1}` (`splitExps`,
  `splitExps_eq_mw`).  `x` is the **start**, not the centre. -/
  antecedent : SplitCusp → ℝ → Cusp
  /-- `ρ ν^x` (the start of `C(ρ, x)`) is L-algebraic -/
  startLAlg : SplitCusp → ℝ → Prop
  /-- the pinned local Langlands datum for split parameters -/
  splitRec : LocalCorrespondence.Rec
  /-- the finite places where `D` does not split -/
  ramFin : Finset (RamanujanSelberg.Pl F)
  /-- the real embeddings at which `D ⊗ ℝ` is quaternionic (local index 2) -/
  ramReal : Finset (F →+* ℂ)
  /-- the blocks `τ ⊠ S_b` (`b = 1`, `p ∈ {1, 2}`) of an archimedean parameter -/
  archBlocks : ∀ (τ : F →+* ℂ) {n : ℕ},
    Representation ℂ (ArchimedeanLanglandsParameter.W τ) (Fin n → ℂ) → List Block

variable {F}

/-- The split dimension `p` of `ρ`. -/
def InnerGLData.splitDim (D : InnerGLData F) (ρ : D.SplitCusp) : ℕ := (D.splitRep ρ).1

/-- The **actual** places entering `k_ρ` for a family `φ` of `ρ`: every nonsplit
finite place `v` with its index `d_v` and the blocks of `φ.fin v`, and every
quaternionic real place with index 2 and the blocks of `φ.inf τ`. -/
noncomputable def InnerGLData.placeData (D : InnerGLData F) {p : ℕ}
    (φ : AutomorphicRepresentation.Fam F p) : List PlaceData :=
  (D.ramFin.toList.map fun v => ((D.loc v).dv, (D.loc v).blocks (φ.fin v))) ++
    (D.ramReal.toList.map fun τ => (2, D.archBlocks τ (φ.inf τ)))

theorem InnerGLData.placeData_pos (D : InnerGLData F) {p : ℕ} (φ : AutomorphicRepresentation.Fam F p) :
    ∀ v ∈ D.placeData φ, 0 < v.1 := by
  intro w hw
  simp only [InnerGLData.placeData, List.mem_append, List.mem_map, Finset.mem_toList] at hw
  rcases hw with ⟨v, _, rfl⟩ | ⟨τ, _, rfl⟩
  · exact (D.loc v).dv_pos
  · exact two_pos

/-- The exponents (relative to `ρ`) of the split cuspidal support of `C(ρ, x)`. -/
noncomputable def InnerGLData.splitExps (D : InnerGLData F) (ρ : D.SplitCusp) (x : ℝ) : Multiset ℝ :=
  startExps x (D.minLen ρ)

/-- **The `(k_ρ−1)/2` normalization**: `C(ρ, x)` transfers to
`MW(ρ, k_ρ) ν^{x + (k_ρ−1)/2}`, whose exponents are exactly `splitExps ρ x`. -/
theorem InnerGLData.splitExps_eq_mw (D : InnerGLData F) (ρ : D.SplitCusp) (x : ℝ) :
    D.splitExps ρ x = mwExps (startCentre x (D.minLen ρ)) (D.minLen ρ) :=
  (mwExps_start x _).symm

/-- Published inputs, with exact references.
* `cusp_unitary`: `SplitCusp` parametrizes unitary cuspidal `ρ`.
* `antecedent_bijective`: [BR10, Prop. 18.2(b)] (extending [Bad08, Appendix,
  Cor. A.8]) with injectivity of `𝐆` [BR10, Thm. 18.1(a)]: every inner cusp is
  `C(ρ, x)` for a unique `(ρ, x)`.
* `rank`: `d · rank C(ρ,x) = k_ρ · dim ρ`.
* `rec_exists`: every split cusp has a pinned family (gln
  `FlathDecomposition.Result`/`Model` clauses; stated, not imported).
* `split_off`, `ramReal_real`: `ramFin` contains every finite place with
  `d_v > 1`, and `ramReal` consists of real embeddings.
* `minLen_eq`: [BR10, Prop. 18.2(a), 15.1, 15.3, 15.4]: `k_ρ` is the lcm of
  the local minimal lengths of `ρ`'s **own** local parameters (any family `φ`
  of `ρ`) at the **actual** nonsplit places of `D`, finite and real.
* `lalg_class`: twists of one unitary `ρ` that are L-algebraic form one
  `ℤ`-coset (referee §3.1 step 5).
* `support_rank`, `support_exists`: [Bad08, Prop. 5.7(b,c)], [BR10, §18 last
  paragraph], [Lan79, Lemma 1, Prop. 2]: supports are the multisets of cusps
  of total rank `m`, and each is the support of an actual constituent.
* `lalg_iff`: infinitesimal characters concatenate along induction and are
  preserved by `𝐆` ([BR10, Lemma 13.1]; referee §3.1 steps 3–4). -/
structure BadulescuRenard (D : InnerGLData F) : Prop where
  cusp_unitary : ∀ ρ, (D.splitRep ρ).2.Cuspidal ∧ (D.splitRep ρ).2.Unitary
  antecedent_bijective : Function.Bijective fun p : D.SplitCusp × ℝ => D.antecedent p.1 p.2
  rank : ∀ ρ x, D.d * D.cuspRank (D.antecedent ρ x) = D.minLen ρ * D.splitDim ρ
  rec_exists : ∀ ρ, ∃ φ, (D.splitRep ρ).2.Rec D.splitRec φ
  split_off : ∀ v, v ∉ D.ramFin → (D.loc v).dv = 1
  ramReal_real : ∀ τ ∈ D.ramReal, NumberField.ComplexEmbedding.IsReal τ
  minLen_eq : ∀ ρ φ, (D.splitRep ρ).2.Rec D.splitRec φ → D.minLen ρ = globalLen (D.placeData φ)
  lalg_class : ∀ ρ x y, D.startLAlg ρ x → (D.startLAlg ρ y ↔ ∃ j : ℤ, y = x + j)
  support_rank : ∀ π, ((D.support π).map D.cuspRank).sum = D.m
  support_exists : ∀ S : Multiset D.Cusp, (S.map D.cuspRank).sum = D.m → ∃ π, D.support π = S
  lalg_iff : ∀ π, D.LAlg π ↔ ∀ c ∈ D.support π, ∃ ρ x, c = D.antecedent ρ x ∧ D.startLAlg ρ x

namespace BadulescuRenard

variable {D : InnerGLData F} (hBR : BadulescuRenard D)
include hBR

/-- `k_ρ ∣ k` iff the length-`k` string is compatible at every actual nonsplit
place of `D`, finite and real, for the blocks of `ρ`'s own family `φ`. -/
theorem minLen_dvd_iff (ρ : D.SplitCusp) (φ : AutomorphicRepresentation.Fam F (D.splitRep ρ).1)
    (hφ : (D.splitRep ρ).2.Rec D.splitRec φ) (k : ℕ) :
    D.minLen ρ ∣ k ↔
      (∀ v ∈ D.ramFin, ∀ B ∈ (D.loc v).blocks (φ.fin v), Compatible (D.loc v).dv B k) ∧
      (∀ τ ∈ D.ramReal, ∀ B ∈ D.archBlocks τ (φ.inf τ), Compatible 2 B k) := by
  rw [hBR.minLen_eq ρ φ hφ]
  refine (compatible_everywhere_iff _ (D.placeData_pos φ) k).symm.trans ?_
  simp only [InnerGLData.placeData, List.mem_append, List.mem_map, Finset.mem_toList]
  constructor
  · intro h
    exact ⟨fun v hv B hB => h _ (Or.inl ⟨v, hv, rfl⟩) B hB,
      fun τ hτ B hB => h _ (Or.inr ⟨τ, hτ, rfl⟩) B hB⟩
  · rintro ⟨h1, h2⟩ w (⟨v, hv, rfl⟩ | ⟨τ, hτ, rfl⟩) B hB
    · exact h1 v hv B hB
    · exact h2 τ hτ B hB

/-- The same over **all** finite places: split places (`d_v = 1`) impose nothing. -/
theorem minLen_dvd_iff_all (ρ : D.SplitCusp) (φ : AutomorphicRepresentation.Fam F (D.splitRep ρ).1)
    (hφ : (D.splitRep ρ).2.Rec D.splitRec φ) (k : ℕ) :
    D.minLen ρ ∣ k ↔
      (∀ v, ∀ B ∈ (D.loc v).blocks (φ.fin v), Compatible (D.loc v).dv B k) ∧
      (∀ τ ∈ D.ramReal, ∀ B ∈ D.archBlocks τ (φ.inf τ), Compatible 2 B k) := by
  rw [hBR.minLen_dvd_iff ρ φ hφ k]
  refine and_congr ⟨fun h v B hB => ?_, fun h v _ => h v⟩ Iff.rfl
  by_cases hv : v ∈ D.ramFin
  · exact h v hv B hB
  · rw [hBR.split_off v hv]; exact Or.inl (one_dvd _)

theorem minLen_pos (ρ : D.SplitCusp) : 0 < D.minLen ρ := by
  obtain ⟨φ, hφ⟩ := hBR.rec_exists ρ
  rw [hBR.minLen_eq ρ φ hφ]
  exact globalLen_pos _ (D.placeData_pos φ)

/-- `k_ρ` is the least positive length compatible at every actual place. -/
theorem minLen_minimal (ρ : D.SplitCusp) (φ : AutomorphicRepresentation.Fam F (D.splitRep ρ).1)
    (hφ : (D.splitRep ρ).2.Rec D.splitRec φ) (k : ℕ) (hk : 0 < k)
    (hc : (∀ v ∈ D.ramFin, ∀ B ∈ (D.loc v).blocks (φ.fin v), Compatible (D.loc v).dv B k) ∧
      (∀ τ ∈ D.ramReal, ∀ B ∈ D.archBlocks τ (φ.inf τ), Compatible 2 B k)) :
    D.minLen ρ ≤ k :=
  Nat.le_of_dvd hk ((hBR.minLen_dvd_iff ρ φ hφ k).mpr hc)

/-- A cusp of total rank `m` comes from a seed of split dimension at most `md`. -/
theorem splitDim_le {π : D.AutRep} {ρ : D.SplitCusp} {x : ℝ} (h : D.antecedent ρ x ∈ D.support π) :
    D.splitDim ρ ≤ D.d * D.m := by
  have h2 : D.cuspRank (D.antecedent ρ x) ≤ D.m := by
    rw [← hBR.support_rank π]
    exact Multiset.le_sum_of_mem (Multiset.mem_map_of_mem _ h)
  calc D.splitDim ρ ≤ D.minLen ρ * D.splitDim ρ := Nat.le_mul_of_pos_left _ (hBR.minLen_pos ρ)
    _ = D.d * D.cuspRank (D.antecedent ρ x) := (hBR.rank ρ x).symm
    _ ≤ D.d * D.m := Nat.mul_le_mul_left _ h2

end BadulescuRenard

/-- Galois-side seeds.  `Orbit` is the set of integral Tate-twist orbits of
irreducible geometric `ℓ`-adic representations `U` of dimension at most
`n = md`.  `seed o = (ρ, a)` records the unitary cuspidal `ρ` and real
exponent `a` with `U_o ↔ ρ ν^a` under the pinned `Model.AdicReciprocity`
(`automorphic`/`galois` for existence, `cuspidal` for irreducible ↔ cuspidal,
`form_unique`/`representation_unique` for uniqueness); `U_o(j) ↔ ρ ν^{a+j}`.
Not instantiated here. -/
structure Seeds (D : InnerGLData F) where
  Orbit : Type
  [decEq : DecidableEq Orbit]
  seed : Orbit → D.SplitCusp × ℝ
  /-- every seed is L-algebraic -/
  seed_lalg : ∀ o, D.startLAlg (seed o).1 (seed o).2
  /-- distinct orbits have distinct (unitary seed, exponent class) -/
  seed_inj : ∀ o o', (seed o).1 = (seed o').1 → (∃ j : ℤ, (seed o').2 = (seed o).2 + j) → o = o'
  /-- every L-algebraic `ρ ν^x` of split dimension at most `md` (the range of the
  geometric orbits) is a Tate twist of some seed -/
  seed_surj : ∀ ρ x, D.splitDim ρ ≤ D.d * D.m → D.startLAlg ρ x →
    ∃ o, (seed o).1 = ρ ∧ ∃ j : ℤ, x = (seed o).2 + j

attribute [instance] Seeds.decEq

variable {D : InnerGLData F} (G : Seeds D)

/-- The inner cusp attached to the start `(o, j)`: `C(ρ_o, a_o + j)`. -/
def Seeds.cusp (p : G.Orbit × ℤ) : D.Cusp := D.antecedent (G.seed p.1).1 ((G.seed p.1).2 + p.2)

/-- The cuspidal support with given starts. -/
def Seeds.supportOf (P : Multiset (G.Orbit × ℤ)) : Multiset D.Cusp := P.map G.cusp

/-- Minimal length of each orbit. -/
def Seeds.K (o : G.Orbit) : ℕ := D.minLen (G.seed o).1

/-- The seed dimension `dim U_o = dim ρ_o`. -/
def Seeds.dimU (o : G.Orbit) : ℕ := D.splitDim (G.seed o).1

variable {G}

theorem Seeds.cusp_injective (hBR : BadulescuRenard D) : Function.Injective G.cusp := by
  rintro ⟨o, j⟩ ⟨o', j'⟩ h
  have h2 : ((G.seed o).1, (G.seed o).2 + (j : ℝ)) = ((G.seed o').1, (G.seed o').2 + (j' : ℝ)) :=
    hBR.antecedent_bijective.1 h
  simp only [Prod.mk.injEq] at h2
  obtain ⟨h1, hx⟩ := h2
  have ho : o = o' := G.seed_inj o o' h1 ⟨j - j', by push_cast; linarith⟩
  subst ho
  simp only [Prod.mk.injEq, true_and]
  exact_mod_cast (add_left_cancel hx)

theorem Seeds.supportOf_injective (hBR : BadulescuRenard D) : Function.Injective G.supportOf :=
  Multiset.map_injective (G.cusp_injective hBR)

/-- Every cusp of an L-algebraic representation is a seed start. -/
theorem Seeds.exists_starts (hBR : BadulescuRenard D) (π : D.AutRep) (hπ : D.LAlg π) :
    ∃ P, G.supportOf P = D.support π := by
  have key : ∀ c ∈ D.support π, ∃ p, G.cusp p = c := by
    intro c hc
    obtain ⟨ρ, x, rfl, hx⟩ := (hBR.lalg_iff π).mp hπ c hc
    obtain ⟨o, ho, j, hj⟩ := G.seed_surj ρ x (hBR.splitDim_le hc) hx
    exact ⟨(o, j), by simp [Seeds.cusp, ho, hj]⟩
  choose f hf using key
  refine ⟨(D.support π).attach.map fun c => f c.1 c.2, ?_⟩
  rw [Seeds.supportOf, Multiset.map_map]
  conv_rhs => rw [← Multiset.attach_map_val (D.support π)]
  exact Multiset.map_congr rfl fun c _ => hf c.1 c.2

theorem Seeds.supportOf_lalg (hBR : BadulescuRenard D) (P : Multiset (G.Orbit × ℤ)) (π : D.AutRep)
    (h : D.support π = G.supportOf P) : D.LAlg π := by
  rw [hBR.lalg_iff, h]
  intro c hc
  obtain ⟨⟨o, j⟩, _, rfl⟩ := Multiset.mem_map.mp hc
  refine ⟨(G.seed o).1, (G.seed o).2 + j, rfl, ?_⟩
  exact (hBR.lalg_class _ _ _ (G.seed_lalg o)).mpr ⟨j, rfl⟩

/-- Rank bookkeeping: `d · ∑ ranks = ∑_{(o,j) ∈ R} dim U_o` for `R = expand P`. -/
theorem Seeds.rank_sum (hBR : BadulescuRenard D) (P : Multiset (G.Orbit × ℤ)) :
    D.d * ((G.supportOf P).map D.cuspRank).sum = ((expandP G.K P).map fun p => G.dimU p.1).sum := by
  induction P using Multiset.induction_on with
  | empty => simp [Seeds.supportOf, expandP]
  | cons p P ih =>
    simp only [Seeds.supportOf, Multiset.map_cons, Multiset.sum_cons, mul_add] at ih ⊢
    rw [ih, expandP_cons, Multiset.map_add, Multiset.sum_add]
    congr 1
    rw [Multiset.map_map]
    simp only [Function.comp_def, Multiset.map_const', Multiset.sum_replicate, Multiset.card_range,
      smul_eq_mul]
    rw [Seeds.cusp, hBR.rank]; rfl

/-- **Theorem A, Galois → automorphic (conditional).** An admissible semisimple
parameter of dimension `md` has an L-algebraic automorphic representation
whose cuspidal support consists of the cusps of its minimal-string quotient. -/
theorem theoremA_exists (hBR : BadulescuRenard D) (R : Multiset (G.Orbit × ℤ))
    (hR : AdmissibleP G.K R) (hdim : (R.map fun p => G.dimU p.1).sum = D.d * D.m) (hd : 0 < D.d) :
    ∃ P π, expandP G.K P = R ∧ D.LAlg π ∧ D.support π = G.supportOf P := by
  obtain ⟨P, rfl⟩ := (admissibleP_iff G.K R).mp hR
  have hrank : ((G.supportOf P).map D.cuspRank).sum = D.m := by
    have := G.rank_sum hBR P
    rw [hdim] at this
    exact Nat.eq_of_mul_eq_mul_left hd this
  obtain ⟨π, hπ⟩ := hBR.support_exists _ hrank
  exact ⟨P, π, rfl, G.supportOf_lalg hBR P π hπ, hπ⟩

/-- The semisimple parameter of an L-algebraic `π`. -/
noncomputable def Seeds.param (hBR : BadulescuRenard D) (π : D.AutRep) (hπ : D.LAlg π) :
    Multiset (G.Orbit × ℤ) :=
  expandP G.K (Classical.choose (G.exists_starts hBR π hπ))

/-- **Theorem A, automorphic → Galois (conditional).** The parameter is
admissible, has dimension `md`, and determines the cuspidal support. -/
theorem theoremA_param (hBR : BadulescuRenard D) (π π' : D.AutRep) (hπ : D.LAlg π) (hπ' : D.LAlg π') :
    AdmissibleP G.K (G.param hBR π hπ) ∧
    ((G.param hBR π hπ).map fun p => G.dimU p.1).sum = D.d * D.m ∧
    (G.param hBR π hπ = G.param hBR π' hπ' ↔ D.support π = D.support π') := by
  have hP := Classical.choose_spec (G.exists_starts hBR π hπ)
  have hP' := Classical.choose_spec (G.exists_starts hBR π' hπ')
  refine ⟨(admissibleP_iff _ _).mpr ⟨_, rfl⟩, ?_, ?_⟩
  · rw [Seeds.param, ← G.rank_sum hBR, hP, hBR.support_rank]
  · rw [Seeds.param, Seeds.param]
    constructor
    · intro h
      have := expandP_injective (fun o => hBR.minLen_pos (G.seed o).1) h
      rw [← hP, ← hP', this]
    · intro h
      rw [← hP, ← hP'] at h
      rw [G.supportOf_injective hBR h]

end InnerGL.Interface
