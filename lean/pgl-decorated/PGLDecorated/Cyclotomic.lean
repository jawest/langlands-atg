import PGLDecorated.WeightedCentral
import PGLDecorated.OwnCentral

/-!
# `det ρ = ε_ℓ^k ⟺ CentralNormPow P k`, with mathlib's cyclotomic character

Reference: `research/reductive-reciprocity/PGL-CYCLOTOMIC-FROBENIUS.md` (branch
`review/dot-pgl-central-bridge`, `010a51b`), read without merging.

Fix a continuous `ρ : Gal(F̄/F) → GL_n(\bar ℚ_ℓ)` matching the family `φ` of a pinned `Rep` `P`
(`Mirror.Model.Matching`, verbatim). For every `k : ℤ`:
`det ρ = ε_ℓ^k ⟺ CentralNormPow P k` (`det_eq_cycPow_iff_centralNormPow`).

* **The character** (`cycChar`) is mathlib's `cyclotomicCharacter (AlgebraicClosure F) ℓ`, composed
  with the ring action `MulSemiringAction.toRingAut`, then embedded by `ℤ_ℓ → ℚ_ℓ → \bar ℚ_ℓ`.
  Continuity is `cyclotomicCharacter.continuous`, with the coefficients kept on the `ℓ`-adic side.
* **Frobenius congruence** (`frob_pow_root_of_unity`, `cycChar_frob`). Let `𝔓` be a prime of
  `𝓞 F̄` not containing `ℓ`, and let `g x ≡ x^q (mod 𝔓)` for all `x ∈ 𝓞 F̄`. For an `N`-th root of
  unity `ζ` (`N = ℓ^j`), `u = g(ζ) ζ^{-q}` is integral, `u^N = 1` and `u ≡ 1`. If `u ≠ 1`, cancel
  `u - 1` in the domain `𝓞 F̄` **before** reducing: `∑_{i<N} u^i = 0`, whose reduction is `N ∈ 𝔓`,
  impossible. So `g ζ = ζ^q`. Then `modularCyclotomicCharacter.unique` at each level `ℓ^j`
  (with `j = 0` included) and `PadicInt.ext_of_toZModPow` give `ε_ℓ(g) = q` in `ℤ_ℓ`. The value is
  proved, not assumed. The **arithmetic** lift `g` has value `q`; the pinned `Eigenvalues` uses
  `g⁻¹`, with value `q⁻¹` (`cycChar_frob_inv`).
* **Forward** (`cofinite_WDDetNrm_of_det_cycPow`). Only `Matching` is used, never a raw restriction
  at `ℓ`. Off the exceptions of the two matching clauses and the primes above `ℓ`, one global lift
  (`FrobeniusElementsExist`) and one local geometric `Φ` (`LocalDataNonempty`) share the multiset
  `b v`, so `det φ_v(Φ) = ι(det ρ(g⁻¹)) = q^{-k}`. Unramifiedness then gives
  `det φ_v(w) = q^{k deg w}` (`wdDetNrm_of_unr`), i.e. cofinite `WDDetNrm`. Then
  `centralNormPow_of_WDDetNrm`.
* **Converse** (`det_eq_cycPow_of_centralNormPow`). `normPow_fin_WDDetNrm` gives `WDDetNrm` at every
  place. For **arbitrary** `𝔓, g` in the pinned `Eigenvalues` predicate,
  `ι(det ρ(g⁻¹)) = det φ_v(Φ) = q^{-k} = ι(ε_ℓ(g⁻¹)^k)`. The rank-one uniqueness lemma for
  `det ρ / χ` (`det_eq_char_of_frob`, `GaloisBridge.lean`) with `χ = ε_ℓ^k` finishes. The global
  existence of a lift is not used here.

Inputs, all typed hypotheses: pinned LLC (`IsArt`, `IsLocalLanglandsCorrespondence`,
`LocalDataNonempty`), `FrobeniusElementsExist` (discharged from the pin), `LocalCentralCharacters`,
Flath `Factorisation`/`Uniqueness`, and the rank-one clauses `AdicReciprocity rec F 1 ι` (mirror) and
`StrongArtinIsobaric rec F` (projection). No local Fontaine determinant theorem, no global-to-local
Galois surjection, no comparison of local Weil–Deligne constructions (gate G-WDdet) and no global
automorphic twist (gate G-twist).
-/

set_option autoImplicit false

open scoped Classical

noncomputable section

namespace PGLDecorated

open NumberField IsDedekindDomain Filter
open AutomorphicRepresentation RamanujanSelberg LocalCorrespondence MainClauses.ArithmeticGeometry
open PGLDecorated.Mirror.Model (Matching AdicReciprocity StrongArtinIsobaric)
open MainClauses.ArithmeticGeometry.Model (Eigenvalues Geometric)

variable {F : Type} [Field F] [NumberField F] {ℓ n : ℕ} [Fact ℓ.Prime]

/-! ### The `ℓ`-adic cyclotomic character in the coefficient field -/

variable (ℓ) in
/-- `ℤ_ℓ → ℚ_ℓ → \bar ℚ_ℓ`. -/
def padicIntToAlgCl : ℤ_[ℓ] →+* PadicAlgCl ℓ :=
  (algebraMap ℚ_[ℓ] (PadicAlgCl ℓ)).comp PadicInt.Coe.ringHom

lemma continuous_padicIntToAlgCl : Continuous (padicIntToAlgCl ℓ) :=
  (continuous_algebraMap ℚ_[ℓ] (PadicAlgCl ℓ)).comp continuous_subtype_val

variable (F ℓ) in
/-- **The `ℓ`-adic cyclotomic character** `ε_ℓ : Gal(F̄/F) → \bar ℚ_ℓ^×`: mathlib's
`cyclotomicCharacter` of `F̄`, composed with the ring action, embedded via `ℤ_ℓ → \bar ℚ_ℓ`. -/
def cycChar : Gal(AlgebraicClosure F/F) →* (PadicAlgCl ℓ)ˣ :=
  (Units.map (padicIntToAlgCl ℓ).toMonoidHom).comp
    ((cyclotomicCharacter (AlgebraicClosure F) ℓ).comp
      (MulSemiringAction.toRingAut Gal(AlgebraicClosure F/F) (AlgebraicClosure F)))

omit [NumberField F] in
/-- Continuity, from mathlib's `cyclotomicCharacter.continuous`. -/
lemma cycChar_continuous : Continuous (cycChar F ℓ) :=
  (Continuous.units_map _ continuous_padicIntToAlgCl).comp
    (cyclotomicCharacter.continuous ℓ F (AlgebraicClosure F))

variable (F ℓ) in
/-- `ε_ℓ^k`. -/
def cycPow (k : ℤ) : Gal(AlgebraicClosure F/F) →* (PadicAlgCl ℓ)ˣ := (zpowGroupHom k).comp (cycChar F ℓ)

omit [NumberField F] in
@[simp] lemma cycPow_apply (k : ℤ) (g : Gal(AlgebraicClosure F/F)) : cycPow F ℓ k g = cycChar F ℓ g ^ k := rfl

omit [NumberField F] in
lemma cycPow_continuous (k : ℤ) : Continuous (cycPow F ℓ k) :=
  (continuous_zpow k).comp cycChar_continuous

/-! ### The Frobenius congruence: cancel before reducing -/

omit [NumberField F] in
/-- **Cancel before reducing.** Let `𝔓` be a prime of `𝓞 F̄` with `N ∉ 𝔓`, and let
`g x ≡ x^q (mod 𝔓)` for all `x ∈ 𝓞 F̄`. Then `g ζ = ζ^q` for every `N`-th root of unity `ζ`. No
cardinality of a residue field upstairs is used. -/
lemma frob_pow_root_of_unity (g : Gal(AlgebraicClosure F/F)) (𝔓 : Ideal (𝓞 (AlgebraicClosure F)))
    [𝔓.IsPrime] {N : ℕ} (hN : (N : 𝓞 (AlgebraicClosure F)) ∉ 𝔓) (q : ℕ)
    (hg : ∀ x : 𝓞 (AlgebraicClosure F), g • x - x ^ q ∈ 𝔓) {ζ : AlgebraicClosure F} (hζ : ζ ^ N = 1) :
    g ζ = ζ ^ q := by
  have hN0 : N ≠ 0 := by rintro rfl; exact hN (by rw [Nat.cast_zero]; exact 𝔓.zero_mem)
  have hint : ∀ t : AlgebraicClosure F, t ^ N = 1 → IsIntegral ℤ t := fun t ht =>
    ⟨Polynomial.X ^ N - Polynomial.C 1, Polynomial.monic_X_pow_sub_C 1 hN0, by simp [ht]⟩
  have hζ0 : ζ ≠ 0 := by rintro rfl; simp [zero_pow hN0] at hζ
  have hζi : (ζ⁻¹) ^ N = 1 := by rw [inv_pow, hζ, inv_one]
  let z : 𝓞 (AlgebraicClosure F) := ⟨ζ, hint ζ hζ⟩
  let z' : 𝓞 (AlgebraicClosure F) := ⟨ζ⁻¹, hint _ hζi⟩
  have hzz : z * z' = 1 := RingOfIntegers.ext (show ζ * ζ⁻¹ = 1 from mul_inv_cancel₀ hζ0)
  have hzN : z ^ N = 1 := RingOfIntegers.ext (show ζ ^ N = 1 from hζ)
  have hz'N : z' ^ N = 1 := RingOfIntegers.ext (show ζ⁻¹ ^ N = 1 from hζi)
  have hzq : z ^ q * z' ^ q = 1 := by rw [← mul_pow, hzz, one_pow]
  -- `u = g(ζ) ζ^{-q}`: `u^N = 1` and `u ≡ 1 (mod 𝔓)`
  have hu1 : g • z * z' ^ q - 1 ∈ 𝔓 := by
    have e : g • z * z' ^ q - 1 = (g • z - z ^ q) * z' ^ q := by linear_combination hzq
    rw [e]; exact Ideal.mul_mem_right _ _ (hg z)
  have huN : (g • z * z' ^ q) ^ N = 1 := by
    rw [mul_pow, ← smul_pow', hzN, smul_one, one_mul, ← pow_mul, mul_comm q N, pow_mul, hz'N, one_pow]
  have hu : g • z * z' ^ q = 1 := by
    by_contra hne
    -- cancel `u - 1` in the domain first
    have hsum : ∑ i ∈ Finset.range N, (g • z * z' ^ q) ^ i = 0 := by
      have h := geom_sum_mul (g • z * z' ^ q) N
      rw [huN, sub_self] at h
      exact (mul_eq_zero.1 h).resolve_right (sub_ne_zero.2 hne)
    -- then reduce: the sum becomes `N`
    apply hN
    rw [← Ideal.Quotient.eq_zero_iff_mem]
    have hmk : Ideal.Quotient.mk 𝔓 (g • z * z' ^ q) = 1 := by
      rw [← sub_eq_zero, ← map_one (Ideal.Quotient.mk 𝔓), ← map_sub, Ideal.Quotient.eq_zero_iff_mem]
      exact hu1
    have h := congrArg (Ideal.Quotient.mk 𝔓) hsum
    simp only [map_sum, map_pow, hmk, one_pow, Finset.sum_const, Finset.card_range, nsmul_eq_mul,
      mul_one, map_zero] at h
    rw [map_natCast]; exact h
  have hgz : g • z = z ^ q := by
    calc g • z = g • z * (z' ^ q * z ^ q) := by rw [mul_comm (z' ^ q), hzq, mul_one]
    _ = (g • z * z' ^ q) * z ^ q := by ring
    _ = z ^ q := by rw [hu, one_mul]
  exact congrArg (fun x : 𝓞 (AlgebraicClosure F) => (x : AlgebraicClosure F)) hgz

/-- **`ε_ℓ(g) = q` in `ℤ_ℓ`** for an arithmetic Frobenius lift `g` at a prime not containing `ℓ`.
At level `ℓ^j`, `modularCyclotomicCharacter.unique` with `c = q mod ℓ^j`; powers agree since
`ζ^{ℓ^j} = 1`. -/
lemma cyclotomicCharacter_frob (g : Gal(AlgebraicClosure F/F)) (𝔓 : Ideal (𝓞 (AlgebraicClosure F)))
    [𝔓.IsPrime] (hℓ : (ℓ : 𝓞 (AlgebraicClosure F)) ∉ 𝔓) (q : ℕ)
    (hg : ∀ x : 𝓞 (AlgebraicClosure F), g • x - x ^ q ∈ 𝔓) :
    ((cyclotomicCharacter (AlgebraicClosure F) ℓ
      (MulSemiringAction.toRingAut Gal(AlgebraicClosure F/F) (AlgebraicClosure F) g) : ℤ_[ℓ]ˣ) : ℤ_[ℓ]) = q := by
  have : NeZero ((ℓ : ℕ) : F) := ⟨Nat.cast_ne_zero.2 (Fact.out : ℓ.Prime).ne_zero⟩
  refine PadicInt.ext_of_toZModPow.mp fun j => ?_
  rw [cyclotomicCharacter.toZModPow, map_natCast]
  symm
  apply modularCyclotomicCharacter.unique
  intro t ht
  rw [ZMod.val_natCast]
  have htN : (t : AlgebraicClosure F) ^ (ℓ ^ j) = 1 := by
    have := (mem_rootsOfUnity _ _).1 ht
    rw [← Units.val_pow_eq_pow_val, this, Units.val_one]
  have hN : ((ℓ ^ j : ℕ) : 𝓞 (AlgebraicClosure F)) ∉ 𝔓 := by
    rw [Nat.cast_pow]; exact fun h => hℓ (Ideal.IsPrime.mem_of_pow_mem ‹_› j h)
  rw [← pow_eq_pow_mod q htN]
  exact frob_pow_root_of_unity g 𝔓 hN q hg htN

/-- **Arithmetic Frobenius:** `ε_ℓ(g) = q` in `\bar ℚ_ℓ`. -/
lemma cycChar_frob (g : Gal(AlgebraicClosure F/F)) (𝔓 : Ideal (𝓞 (AlgebraicClosure F))) [𝔓.IsPrime]
    (hℓ : (ℓ : 𝓞 (AlgebraicClosure F)) ∉ 𝔓) (q : ℕ)
    (hg : ∀ x : 𝓞 (AlgebraicClosure F), g • x - x ^ q ∈ 𝔓) :
    ((cycChar F ℓ g : (PadicAlgCl ℓ)ˣ) : PadicAlgCl ℓ) = q := by
  show padicIntToAlgCl ℓ ((cyclotomicCharacter (AlgebraicClosure F) ℓ
    (MulSemiringAction.toRingAut Gal(AlgebraicClosure F/F) (AlgebraicClosure F) g) : ℤ_[ℓ]ˣ) : ℤ_[ℓ]) = q
  rw [cyclotomicCharacter_frob g 𝔓 hℓ q hg, map_natCast]

/-- **Geometric Frobenius** (the argument of the pinned `Eigenvalues`): `ε_ℓ(g⁻¹) = q⁻¹`. -/
lemma cycChar_frob_inv (g : Gal(AlgebraicClosure F/F)) (𝔓 : Ideal (𝓞 (AlgebraicClosure F))) [𝔓.IsPrime]
    (hℓ : (ℓ : 𝓞 (AlgebraicClosure F)) ∉ 𝔓) (q : ℕ)
    (hg : ∀ x : 𝓞 (AlgebraicClosure F), g • x - x ^ q ∈ 𝔓) :
    ((cycChar F ℓ g⁻¹ : (PadicAlgCl ℓ)ˣ) : PadicAlgCl ℓ) = (q : PadicAlgCl ℓ)⁻¹ := by
  rw [map_inv, Units.val_inv_eq_inv_val, cycChar_frob g 𝔓 hℓ q hg]

/-- `ι(ε_ℓ(g⁻¹)^k) = q^{-k}`. -/
lemma cycPow_frob_inv (ι : PadicAlgCl ℓ ≃+* ℂ) (g : Gal(AlgebraicClosure F/F))
    (𝔓 : Ideal (𝓞 (AlgebraicClosure F))) [𝔓.IsPrime] (hℓ : (ℓ : 𝓞 (AlgebraicClosure F)) ∉ 𝔓) (q : ℕ)
    (hg : ∀ x : 𝓞 (AlgebraicClosure F), g • x - x ^ q ∈ 𝔓) (k : ℤ) :
    ι ((cycPow F ℓ k g⁻¹ : (PadicAlgCl ℓ)ˣ) : PadicAlgCl ℓ) = ((q : ℂ) ^ k)⁻¹ := by
  rw [cycPow_apply, Units.val_zpow_eq_zpow_val, cycChar_frob_inv g 𝔓 hℓ q hg, inv_zpow, map_inv₀,
    map_zpow₀, map_natCast]

/-! ### Places above `ℓ` -/

variable (F ℓ) in
/-- Only finitely many finite places contain `ℓ`. -/
lemma cofinite_not_mem_ell : ∀ᶠ v : HeightOneSpectrum (𝓞 F) in cofinite, (ℓ : 𝓞 F) ∉ v.asIdeal := by
  have h0 : (ℓ : 𝓞 F) ≠ 0 := Nat.cast_ne_zero.2 (Fact.out : ℓ.Prime).ne_zero
  have hI : Ideal.span {(ℓ : 𝓞 F)} ≠ 0 := by
    rw [Ne, Ideal.zero_eq_bot, Ideal.span_singleton_eq_bot]; exact h0
  refine Filter.eventually_cofinite.2 ((Ideal.finite_factors hI).subset fun v hv => ?_)
  exact Ideal.dvd_span_singleton.2 (not_not.1 hv)

omit [NumberField F] [Fact ℓ.Prime] in
/-- A prime of `𝓞 F̄` over `v ∤ ℓ` does not contain `ℓ`. -/
lemma not_mem_of_liesOver {v : HeightOneSpectrum (𝓞 F)} (hv : (ℓ : 𝓞 F) ∉ v.asIdeal)
    {𝔓 : Ideal (𝓞 (AlgebraicClosure F))} (hlies : 𝔓.LiesOver v.asIdeal) :
    (ℓ : 𝓞 (AlgebraicClosure F)) ∉ 𝔓 := by
  intro h
  apply hv
  rw [hlies.over, Ideal.under_def, Ideal.mem_comap, map_natCast]
  exact h

/-! ### The local determinant from one geometric Frobenius -/

/-- An unramified WD representation with `det V(Φ) = q^{-k}` at one geometric Frobenius has
`det V(w) = q^{k deg w}` for every `w` (the pinned `WDDetNrm V k`). Group powers are taken on
units before taking values; the complex power is matched by `Complex.cpow_intCast`. -/
lemma wdDetNrm_of_unr {x : LF} {V : WD x n} (hU : V.Unr) (Φ : x.W) (hΦ : LF.deg Φ = -1) (k : ℤ)
    (h : (V.ρ Φ).det = ((x.q : ℂ) ^ k)⁻¹) : WDDetNrm V k := by
  have hinv := (WD.inv_eq_top_iff V).1 hU.2
  let d : x.W →* ℂˣ := MonoidHom.toHomUnits (Matrix.detMonoidHom.comp V.ρ)
  have hdv : ∀ w, (d w : ℂ) = (V.ρ w).det := fun w => rfl
  intro w
  set s : x.W := Φ ^ LF.deg w * w
  have hs : LF.deg s = 0 := by rw [deg_mul, deg_zpow, hΦ]; ring
  have hw : w = Φ ^ (-LF.deg w) * s := by simp [s, ← mul_assoc]
  have hds : d s = 1 := Units.ext (by rw [hdv, hinv s hs, Matrix.det_one, Units.val_one])
  have hdw' : d w = d Φ ^ (-LF.deg w) :=
    calc d w = d (Φ ^ (-LF.deg w) * s) := congrArg d hw
    _ = d Φ ^ (-LF.deg w) := by rw [map_mul, map_zpow, hds, mul_one]
  have hdw : (d w : ℂ) = (d Φ : ℂ) ^ (-LF.deg w) := by rw [hdw', Units.val_zpow_eq_zpow_val]
  rw [← hdv, hdw, hdv, h, LF.nrm, inv_zpow', neg_neg, ← zpow_mul, mul_comm k (LF.deg w)]
  have e : ((LF.deg w : ℂ) * (k : ℂ)) = ((LF.deg w * k : ℤ) : ℂ) := by push_cast; ring
  rw [e, Complex.cpow_intCast]

/-! ### Forward: `det ρ = ε_ℓ^k ⇒` cofinite `WDDetNrm` -/

/-- **Forward Frobenius step.** If `det ρ = ε_ℓ^k` and `ρ` matches `φ`, then
`det φ_v(w) = q_v^{k deg w}` at almost every finite place. Only `Matching` is used. -/
theorem cofinite_WDDetNrm_of_det_cycPow (hLD : LocalDataNonempty) (hFr : FrobeniusElementsExist F)
    (ι : PadicAlgCl ℓ ≃+* ℂ) (ρ : Gal(AlgebraicClosure F/F) →* GL (Fin n) (PadicAlgCl ℓ))
    {φ : Fam F n} (hm : Matching ι ρ φ) (k : ℤ)
    (hdet : ∀ g, (ρ g).val.det = ((cycPow F ℓ k g : (PadicAlgCl ℓ)ˣ) : PadicAlgCl ℓ)) :
    ∀ᶠ v in cofinite, WDDetNrm (φ.fin v) k := by
  obtain ⟨b, hb, hev⟩ := hm
  filter_upwards [hb, frob_det_ae ι ρ ⟨b, hb, hev⟩, cofinite_not_mem_ell F ℓ] with v hv hfd hvℓ
  obtain ⟨Φ, hΦ⟩ := (hLD.1 (lf v)).2.2
  obtain ⟨𝔓, h𝔓, hlies, g, hg⟩ := hFr v
  have := h𝔓.isPrime
  refine wdDetNrm_of_unr hv.1 Φ hΦ k ?_
  rw [← hfd Φ hΦ 𝔓 h𝔓 hlies g hg, hdet]
  exact cycPow_frob_inv ι g 𝔓 (not_mem_of_liesOver hvℓ hlies) _ hg k

/-! ### Converse: `WDDetNrm` ⇒ `det ρ = ε_ℓ^k`, by rank-one uniqueness -/

/-- **Converse Frobenius step.** If `ρ` matches `φ` and `WDDetNrm (φ.fin v) k` at every finite
place, then `det ρ = ε_ℓ^k`. The identity `ι(det ρ(g⁻¹)) = ι(ε_ℓ(g⁻¹)^k)` is proved for
**arbitrary** `𝔓, g` in the pinned `Eigenvalues` predicate, then `det_eq_char_of_frob`. -/
theorem det_eq_cycPow_of_WDDetNrm {rec : Rec} (hLD : LocalDataNonempty)
    (hSA : StrongArtinIsobaric rec F) (ι : PadicAlgCl ℓ ≃+* ℂ) (hAR1 : AdicReciprocity rec F 1 ι)
    (ρ : Gal(AlgebraicClosure F/F) →* GL (Fin n) (PadicAlgCl ℓ)) (hρ : Continuous ρ)
    {φ : Fam F n} (hm : Matching ι ρ φ) (k : ℤ) (hk : ∀ v, WDDetNrm (φ.fin v) k) :
    ∀ g, (ρ g).val.det = ((cycPow F ℓ k g : (PadicAlgCl ℓ)ˣ) : PadicAlgCl ℓ) := by
  refine det_eq_char_of_frob hSA ι hAR1 ρ hρ (cycPow F ℓ k) (cycPow_continuous k) ?_
  filter_upwards [frob_det_ae ι ρ hm, cofinite_not_mem_ell F ℓ] with v hfd hvℓ
  intro 𝔓 h𝔓 hlies g hg
  have := h𝔓.isPrime
  obtain ⟨Φ, hΦ⟩ := (hLD.1 (lf v)).2.2
  apply ι.injective
  rw [hfd Φ hΦ 𝔓 h𝔓 hlies g hg, (hk v).det_frob Φ hΦ,
    cycPow_frob_inv ι g 𝔓 (not_mem_of_liesOver hvℓ hlies) _ hg k]
  rfl

/-! ### The equivalence -/

/-- **`det ρ = ε_ℓ^k ⟺ CentralNormPow P k`**, for every `k : ℤ`, every pinned `Rep` `P` (arbitrary
`W`) with family `φ`, and every continuous `ρ` matching `φ`. -/
theorem det_eq_cycPow_iff_centralNormPow {a : ArtinMapFamily} {ε : EpsilonFactorFunction} {rec : Rec}
    (hA : IsArt a) (hL : IsLocalLanglandsCorrespondence a ε rec) (hLD : LocalDataNonempty)
    (hFr : FrobeniusElementsExist F) (hLCC : LocalCentralCharacters)
    (hFact : FlathDecomposition.Factorisation F) (hU : FlathDecomposition.Uniqueness F rec)
    (hSA : StrongArtinIsobaric rec F) (ι : PadicAlgCl ℓ ≃+* ℂ) (hAR1 : AdicReciprocity rec F 1 ι)
    (P : Rep F n) {φ : Fam F n} (hφ : P.Rec rec φ)
    (ρ : Gal(AlgebraicClosure F/F) →* GL (Fin n) (PadicAlgCl ℓ)) (hρ : Continuous ρ)
    (hm : Matching ι ρ φ) (k : ℤ) :
    (∀ g, (ρ g).val.det = ((cycPow F ℓ k g : (PadicAlgCl ℓ)ˣ) : PadicAlgCl ℓ)) ↔ CentralNormPow P k :=
  ⟨fun hdet => centralNormPow_of_WDDetNrm hA hL hLCC hFact hU P hφ k
      (cofinite_WDDetNrm_of_det_cycPow hLD hFr ι ρ hm k hdet),
    fun hP => det_eq_cycPow_of_WDDetNrm hLD hSA ι hAR1 ρ hρ hm k
      (normPow_fin_WDDetNrm hA hL P k hP φ hφ.1)⟩

/-- The three-way form: `det ρ = ε_ℓ^k` ⟺ `WDDetNrm` at almost every place ⟺ at every place. -/
theorem det_eq_cycPow_iff_WDDetNrm {a : ArtinMapFamily} {ε : EpsilonFactorFunction} {rec : Rec}
    (hA : IsArt a) (hL : IsLocalLanglandsCorrespondence a ε rec) (hLD : LocalDataNonempty)
    (hFr : FrobeniusElementsExist F) (hLCC : LocalCentralCharacters)
    (hFact : FlathDecomposition.Factorisation F) (hU : FlathDecomposition.Uniqueness F rec)
    (hSA : StrongArtinIsobaric rec F) (ι : PadicAlgCl ℓ ≃+* ℂ) (hAR1 : AdicReciprocity rec F 1 ι)
    (P : Rep F n) {φ : Fam F n} (hφ : P.Rec rec φ)
    (ρ : Gal(AlgebraicClosure F/F) →* GL (Fin n) (PadicAlgCl ℓ)) (hρ : Continuous ρ)
    (hm : Matching ι ρ φ) (k : ℤ) :
    ((∀ g, (ρ g).val.det = ((cycPow F ℓ k g : (PadicAlgCl ℓ)ˣ) : PadicAlgCl ℓ)) ↔
        ∀ᶠ v in cofinite, WDDetNrm (φ.fin v) k) ∧
      ((∀ g, (ρ g).val.det = ((cycPow F ℓ k g : (PadicAlgCl ℓ)ˣ) : PadicAlgCl ℓ)) ↔
        ∀ v, WDDetNrm (φ.fin v) k) := by
  have h := det_eq_cycPow_iff_centralNormPow hA hL hLD hFr hLCC hFact hU hSA ι hAR1 P hφ ρ hρ hm k
  have h' := centralNormPow_iff_WDDetNrm hA hL hLCC hFact hU P hφ k
  exact ⟨h.trans h'.1, h.trans h'.2⟩

/-- **(B3) with weight.** For an own representation `P` of a geometric `ρ`,
`det ρ = ε_ℓ^k ⟺ CentralNormPow P k`. The family of `P` itself is matched first
(`IsOwnRep.matching`). -/
theorem IsOwnRep.det_eq_cycPow_iff {a : ArtinMapFamily} {ε : EpsilonFactorFunction} {rec : Rec}
    (hGs : Mirror.Gs.GsClauses rec F)
    (hA : IsArt a) (hL : IsLocalLanglandsCorrespondence a ε rec) (hLD : LocalDataNonempty)
    (hFr : FrobeniusElementsExist F) (hLCC : LocalCentralCharacters)
    (hFact : FlathDecomposition.Factorisation F) (hU : FlathDecomposition.Uniqueness F rec)
    (hSA : StrongArtinIsobaric rec F) {ι : PadicAlgCl ℓ ≃+* ℂ} (hAR1 : AdicReciprocity rec F 1 ι)
    {ρ : Gal(AlgebraicClosure F/F) →* GL (Fin n) (PadicAlgCl ℓ)} (hρ : Geometric ρ)
    {P : Rep F n} (hOwn : IsOwnRep rec ι ρ P) (k : ℤ) :
    (∀ g, (ρ g).val.det = ((cycPow F ℓ k g : (PadicAlgCl ℓ)ˣ) : PadicAlgCl ℓ)) ↔ CentralNormPow P k := by
  obtain ⟨ψ, φ, hψ, hm, hPφ, hf⟩ := hOwn
  exact det_eq_cycPow_iff_centralNormPow hA hL hLD hFr hLCC hFact hU hSA ι hAR1 P hPφ ρ hρ.continuous
    (IsOwnRep.matching hGs hρ hψ hm hf) k

/-! ### Regressions -/

omit [NumberField F] in
lemma cycPow_zero : cycPow F ℓ 0 = 1 := by ext g; simp

/-- `k = 0`: `det ρ = 1 ⟺ TrivCC P`. -/
theorem det_eq_one_iff_trivCC {a : ArtinMapFamily} {ε : EpsilonFactorFunction} {rec : Rec}
    (hA : IsArt a) (hL : IsLocalLanglandsCorrespondence a ε rec) (hLD : LocalDataNonempty)
    (hFr : FrobeniusElementsExist F) (hLCC : LocalCentralCharacters)
    (hFact : FlathDecomposition.Factorisation F) (hU : FlathDecomposition.Uniqueness F rec)
    (hSA : StrongArtinIsobaric rec F) (ι : PadicAlgCl ℓ ≃+* ℂ) (hAR1 : AdicReciprocity rec F 1 ι)
    (P : Rep F n) {φ : Fam F n} (hφ : P.Rec rec φ)
    (ρ : Gal(AlgebraicClosure F/F) →* GL (Fin n) (PadicAlgCl ℓ)) (hρ : Continuous ρ)
    (hm : Matching ι ρ φ) : (∀ g, (ρ g).val.det = 1) ↔ TrivCC P := by
  rw [← centralNormPow_zero_iff, ← det_eq_cycPow_iff_centralNormPow hA hL hLD hFr hLCC hFact hU hSA ι
    hAR1 P hφ ρ hρ hm 0, cycPow_zero]
  simp

/-- `k = 1`: `det ρ = ε_ℓ ⟺ |·|_𝔸`-central action. -/
example {a : ArtinMapFamily} {ε : EpsilonFactorFunction} {rec : Rec}
    (hA : IsArt a) (hL : IsLocalLanglandsCorrespondence a ε rec) (hLD : LocalDataNonempty)
    (hFr : FrobeniusElementsExist F) (hLCC : LocalCentralCharacters)
    (hFact : FlathDecomposition.Factorisation F) (hU : FlathDecomposition.Uniqueness F rec)
    (hSA : StrongArtinIsobaric rec F) (ι : PadicAlgCl ℓ ≃+* ℂ) (hAR1 : AdicReciprocity rec F 1 ι)
    (P : Rep F n) {φ : Fam F n} (hφ : P.Rec rec φ)
    (ρ : Gal(AlgebraicClosure F/F) →* GL (Fin n) (PadicAlgCl ℓ)) (hρ : Continuous ρ)
    (hm : Matching ι ρ φ) :
    (∀ g, (ρ g).val.det = ((cycChar F ℓ g : (PadicAlgCl ℓ)ˣ) : PadicAlgCl ℓ)) ↔
      CentralBy P fun z => ((adelicAbs (z : Ad F) : ℝ) : ℂ) := by
  have h := det_eq_cycPow_iff_centralNormPow hA hL hLD hFr hLCC hFact hU hSA ι hAR1 P hφ ρ hρ hm 1
  simp only [cycPow_apply, zpow_one] at h
  rw [h]
  simp [CentralNormPow]

/-- `k = -1`: `det ρ = ε_ℓ⁻¹ ⟺ |·|_𝔸⁻¹`-central action. -/
example {a : ArtinMapFamily} {ε : EpsilonFactorFunction} {rec : Rec}
    (hA : IsArt a) (hL : IsLocalLanglandsCorrespondence a ε rec) (hLD : LocalDataNonempty)
    (hFr : FrobeniusElementsExist F) (hLCC : LocalCentralCharacters)
    (hFact : FlathDecomposition.Factorisation F) (hU : FlathDecomposition.Uniqueness F rec)
    (hSA : StrongArtinIsobaric rec F) (ι : PadicAlgCl ℓ ≃+* ℂ) (hAR1 : AdicReciprocity rec F 1 ι)
    (P : Rep F n) {φ : Fam F n} (hφ : P.Rec rec φ)
    (ρ : Gal(AlgebraicClosure F/F) →* GL (Fin n) (PadicAlgCl ℓ)) (hρ : Continuous ρ)
    (hm : Matching ι ρ φ) :
    (∀ g, (ρ g).val.det = (((cycChar F ℓ g)⁻¹ : (PadicAlgCl ℓ)ˣ) : PadicAlgCl ℓ)) ↔
      CentralBy P fun z => (((adelicAbs (z : Ad F) : ℝ) : ℂ))⁻¹ := by
  have h := det_eq_cycPow_iff_centralNormPow hA hL hLD hFr hLCC hFact hU hSA ι hAR1 P hφ ρ hρ hm (-1)
  simp only [cycPow_apply, zpow_neg_one] at h
  rw [h]
  simp [CentralNormPow]

/-- **Arithmetic versus geometric Frobenius.** The arithmetic lift has `ε_ℓ(g) = q`, the
geometric one `q⁻¹`, and `det φ_v` at a geometric `Φ` is `q^{-k}`. For `q ≥ 2` and `k ≠ 0` the two
candidate values `q^{-k}` and `q^k` differ, so exchanging the normalizations is detected. -/
lemma geom_ne_arith {q : ℕ} (hq : 2 ≤ q) {k : ℤ} (hk : k ≠ 0) : ((q : ℂ) ^ k)⁻¹ ≠ (q : ℂ) ^ k := by
  intro h
  have h' : ((q : ℝ) ^ k)⁻¹ = (q : ℝ) ^ k := by
    apply Complex.ofReal_injective
    push_cast
    exact h
  have hq1 : (1 : ℝ) < q := by exact_mod_cast hq
  have hpos : 0 < (q : ℝ) ^ k := zpow_pos (by linarith) k
  have h1 : (q : ℝ) ^ k = 1 := by
    have hsq : (q : ℝ) ^ k * (q : ℝ) ^ k = 1 := by
      calc (q : ℝ) ^ k * (q : ℝ) ^ k = (q : ℝ) ^ k * ((q : ℝ) ^ k)⁻¹ := by rw [h']
      _ = 1 := mul_inv_cancel₀ hpos.ne'
    nlinarith [hsq, hpos]
  have : (q : ℝ) ^ k = (q : ℝ) ^ (0 : ℤ) := by rw [h1, zpow_zero]
  exact hk (zpow_right_injective₀ (by linarith) hq1.ne' this)

/-- The note's sign witness: `ℓ = 5`, `q = 2`, `k = 1`, `deg w = -1`. The correct value
`q^{k deg w} = 2⁻¹` is `3` modulo `5`; the wrong normalization `q^{-k deg w} = 2` differs. -/
example : (2 : ZMod 5)⁻¹ = 3 ∧ (3 : ZMod 5) ≠ 2 := by
  have : Fact (Nat.Prime 5) := ⟨by norm_num⟩
  exact ⟨inv_eq_of_mul_eq_one_right rfl, by decide⟩

end PGLDecorated

end
