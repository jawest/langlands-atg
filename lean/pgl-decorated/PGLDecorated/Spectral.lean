import PGLDecorated.Flath
import PGLDecorated.Hypotheses

/-!
# Spectral multiplicity: what can be formalized against the pinned types

Dossier reference: `PGL-FULL-CLOSURE.md` (C1) (cuspidal part), (C3) (recovery of `ψ`), Lemma 3.7.

1. **Cuspidal multiplicity one, in pinned terms** (`cuspidal_space_unique`). Let two cuspidal `Rep`s
   carry isomorphic families (pinned `Fam.Iso`), e.g. the same family `ψ`. Then they have the *same*
   space of cusp forms. Inputs: the pinned `FlathDecomposition.Uniqueness` and the published
   [Sha74]/[PS79] (`CuspidalMultiplicityOne`). The `L²` statement (C1) needs the residual spectrum
   [MW89] and an `L²(G(F)\G(𝔸)¹)` model, neither of which is upstream (gate **G-L2**).

2. **Recovery of Arthur data from exponents** (Lemma 3.7, `strings_mult`). Encode `½ℤ` as `ℤ`
   by doubling. The centred string of length `m` is `{m-1, m-3, …, -(m-1)}`. For any finitely
   supported family `k` of string multiplicities,
   `k m = count (m-1) - count (m+1)` in the union of strings, for every `m ≥ 1`. In particular, a
   multiset is a union of centred strings of positive length in at most one way (`strings_injective`). With [JS81]
   (cuspidal data are unique), this is the step "`π_ψ` determines `ψ`" of (C3). The exponents of a
   fixed unitary cusp `σ` in `π_ψ = ⊞ Speh(σ_i, m_i)` form the union of centred strings of the
   lengths `m_i` with `σ_i ≅ σ`.

3. **Not formalized (gate G-S1).** Lemma 3.6 (`S = 1`) needs component groups of centralizers in
   `SL_n(ℂ)`. Mathlib has no algebraic-group component-group API, and the dossier's script check
   (`n ≤ 9`) is not replayed here.
-/

set_option autoImplicit false

open scoped Classical

noncomputable section

namespace PGLDecorated

open AutomorphicRepresentation LocalCorrespondence MainClauses.ArithmeticGeometry

/-! ### Cuspidal multiplicity one -/

/-- Two cuspidal `Rep`s with isomorphic families have the same space of cusp forms. -/
theorem cuspidal_space_unique {F : Type} [Field F] [NumberField F] {n : ℕ} {rec : Rec}
    (hU : FlathDecomposition.Uniqueness F rec) (hM : CuspidalMultiplicityOne F n)
    {P P' : Rep F n} {φ φ' : Fam F n} (hP : P.Cuspidal) (hP' : P'.Cuspidal)
    (hφ : P.Rec rec φ) (hφ' : P'.Rec rec φ') (hiso : φ.Iso φ') : P'.V = P.V :=
  hM P P' hP hP' ((isoTo_iff_fam_iso hU hφ hφ').2 hiso)

/-! ### Centred strings (Lemma 3.7) -/

/-- The centred string of length `m`, doubled: `{m-1, m-3, …, -(m-1)}` as a multiset of integers. -/
def str (m : ℕ) : Multiset ℤ := (Multiset.range m).map fun j : ℕ => (m : ℤ) - 1 - 2 * j

/-- The union of centred strings with multiplicities `k m`. -/
def strings (k : ℕ →₀ ℕ) : Multiset ℤ := k.sum fun m c => c • str m

lemma str_nodup (m : ℕ) : (str m).Nodup :=
  (Multiset.nodup_range m).map fun i j h => by simpa using h

lemma mem_str_iff (m : ℕ) (x : ℤ) : x ∈ str m ↔ ∃ j : ℕ, j < m ∧ (m : ℤ) - 1 - 2 * j = x := by
  simp [str]

lemma count_str (m : ℕ) (x : ℤ) : (str m).count x = if x ∈ str m then 1 else 0 :=
  Multiset.count_eq_of_nodup (str_nodup m)

lemma mem_str_sub {m : ℕ} (hm : 1 ≤ m) (m' : ℕ) : ((m : ℤ) - 1) ∈ str m' ↔ ∃ j : ℕ, m' = m + 2 * j := by
  rw [mem_str_iff]
  constructor
  · rintro ⟨j, -, hj⟩; exact ⟨j, by omega⟩
  · rintro ⟨j, rfl⟩; exact ⟨j, by omega, by push_cast; ring⟩

lemma mem_str_add (m m' : ℕ) : ((m : ℤ) + 1) ∈ str m' ↔ ∃ j : ℕ, m' = m + 2 + 2 * j := by
  rw [mem_str_iff]
  constructor
  · rintro ⟨j, -, hj⟩; exact ⟨j, by omega⟩
  · rintro ⟨j, rfl⟩; exact ⟨j, by omega, by push_cast; ring⟩

lemma count_strings (k : ℕ →₀ ℕ) (x : ℤ) :
    (strings k).count x = k.sum fun m c => c * (str m).count x := by
  unfold strings Finsupp.sum
  rw [Multiset.count_sum']
  exact Finset.sum_congr rfl fun m _ => Multiset.count_nsmul _ _ _

/-- **Lemma 3.7.** The number of strings of length `m ≥ 1` is `count (m-1) - count (m+1)`. -/
theorem strings_mult (k : ℕ →₀ ℕ) (m : ℕ) (hm : 1 ≤ m) :
    ((strings k).count ((m : ℤ) - 1) : ℤ) = (strings k).count ((m : ℤ) + 1) + k m := by
  rw [count_strings, count_strings]
  unfold Finsupp.sum
  push_cast
  have key : ∀ m' : ℕ, (((str m').count ((m : ℤ) - 1) : ℕ) : ℤ) =
      (((str m').count ((m : ℤ) + 1) : ℕ) : ℤ) + (if m' = m then 1 else 0) := by
    intro m'
    rw [count_str, count_str]
    by_cases h0 : m' = m
    · subst h0
      have h1 : ((m' : ℤ) - 1) ∈ str m' := (mem_str_sub hm m').2 ⟨0, by ring⟩
      have h2 : ((m' : ℤ) + 1) ∉ str m' := fun h => by
        obtain ⟨j, hj⟩ := (mem_str_add m' m').1 h; omega
      simp [h1, h2]
    · have : ((m : ℤ) - 1) ∈ str m' ↔ ((m : ℤ) + 1) ∈ str m' := by
        rw [mem_str_sub hm, mem_str_add]
        constructor
        · rintro ⟨j, hj⟩
          rcases j with _ | j
          · omega
          · exact ⟨j, by omega⟩
        · rintro ⟨j, hj⟩; exact ⟨j + 1, by omega⟩
      by_cases h1 : ((m : ℤ) + 1) ∈ str m'
      · simp [this.2 h1, h1, h0]
      · simp [mt this.1 h1, h1, h0]
  simp_rw [mul_comm ((k _ : ℕ) : ℤ), key, add_mul, Finset.sum_add_distrib]
  congr 1
  rw [Finset.sum_eq_single m]
  · simp
  · intro b _ hb; simp [hb]
  · intro hm'; rw [Finsupp.notMem_support_iff.1 hm']; simp

/-- **Uniqueness of string decompositions.** Strings of length `0` are empty, so only the
multiplicities of lengths `m ≥ 1` are determined, and they are. -/
theorem strings_injective {k k' : ℕ →₀ ℕ} (h : strings k = strings k') (m : ℕ) (hm : 1 ≤ m) :
    k m = k' m := by
  have h1 := strings_mult k m hm
  have h2 := strings_mult k' m hm
  rw [h] at h1
  omega

end PGLDecorated

end
