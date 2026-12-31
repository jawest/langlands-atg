/-
The `(K−1)/2` normalization of the inner cusps (INNER-GL-FULL-CLOSURE.md §2,
(2); INNER-GL-DISCRETE-INTERFACE-REVIEW §3).

Throughout, real exponents are relative to a fixed unitary cuspidal `ρ`.

* `startExps x K` is the exponent list of the minimal string *starting* at `x`:
  `ρν^x, ρν^{x+1}, …, ρν^{x+K-1}`.
* `mwExps c K` is the cuspidal exponent list of the Speh quotient
  `MW(ρ, K) ν^c`.  It is *centred* at `c`: `c − (K−1)/2, …, c + (K−1)/2`.

The inner cusp of the interface uses the **start** convention:
`C(ρ, x) = 𝐆⁻¹(MW(ρ, K) ν^{x + (K−1)/2})`, whose split support starts at
`ρν^x` (`mwExps_start`).  L-algebraicity of every exponent is then exactly
integrality of the start (`integral_startExps_iff`).  The centre reading
`𝐆⁻¹(MW(ρ, K) ν^x)` would test the wrong exponents whenever `K` is even
(`centre_reading_K2`).

Under the start convention, `h` minimal strings spaced by `K` concatenate to
the exponents of the discrete point's transfer `MW(ρ, hK) ν^{x + (hK−1)/2}`
(`spaced_startExps`, `discrete_centre`).
-/
import Mathlib

namespace InnerGL

/-- Exponents of the string of length `K` starting at `x`. -/
noncomputable def startExps (x : ℝ) (K : ℕ) : Multiset ℝ :=
  (Multiset.range K).map fun i : ℕ => x + i

/-- Cuspidal exponents of the Speh quotient `MW(ρ, K) ν^c`, centred at `c`. -/
noncomputable def mwExps (c : ℝ) (K : ℕ) : Multiset ℝ :=
  (Multiset.range K).map fun i : ℕ => c - ((K : ℝ) - 1) / 2 + i

/-- The twist `c = x + (K−1)/2` of `MW(ρ, K)` whose support starts at `x`. -/
noncomputable def startCentre (x : ℝ) (K : ℕ) : ℝ := x + ((K : ℝ) - 1) / 2

/-- **The `(K−1)/2` shift.**  `MW(ρ, K) ν^{x + (K−1)/2}` has the start-`x` exponents. -/
theorem mwExps_start (x : ℝ) (K : ℕ) : mwExps (startCentre x K) K = startExps x K := by
  unfold mwExps startCentre startExps
  refine Multiset.map_congr rfl fun i _ => ?_
  ring

/-- Conversely the centred list is the string starting at `c − (K−1)/2`. -/
theorem mwExps_eq_startExps (c : ℝ) (K : ℕ) : mwExps c K = startExps (c - ((K : ℝ) - 1) / 2) K := rfl

/-- All exponents are integers. -/
def IntegralExps (s : Multiset ℝ) : Prop := ∀ e ∈ s, ∃ n : ℤ, e = n

/-- Integrality of a nonempty string is integrality of its start. -/
theorem integral_startExps_iff (x : ℝ) {K : ℕ} (hK : 0 < K) :
    IntegralExps (startExps x K) ↔ ∃ n : ℤ, x = n := by
  constructor
  · intro h
    have h0 : x + ((0 : ℕ) : ℝ) ∈ startExps x K :=
      Multiset.mem_map.mpr ⟨0, Multiset.mem_range.mpr hK, rfl⟩
    obtain ⟨n, hn⟩ := h _ h0
    exact ⟨n, by simpa using hn⟩
  · rintro ⟨n, rfl⟩ e he
    obtain ⟨i, _, rfl⟩ := Multiset.mem_map.mp he
    exact ⟨n + i, by push_cast; ring⟩

/-- `h` strings of length `K` spaced by `K` concatenate to one string of length `hK`. -/
theorem spaced_startExps (x : ℝ) (K h : ℕ) :
    ((Multiset.range h).map fun i : ℕ => startExps (x + i * K) K).join = startExps x (h * K) := by
  induction h with
  | zero => simp [startExps]
  | succ h ih =>
    rw [Multiset.range_succ, Multiset.map_cons, Multiset.join_cons, ih, add_comm]
    unfold startExps
    rw [Nat.succ_mul, Multiset.range_add, Multiset.map_add, Multiset.map_map]
    congr 1
    refine Multiset.map_congr rfl fun i _ => ?_
    simp only [Function.comp_apply]
    push_cast; ring

/-- The discrete point over the spaced string transfers to `MW(ρ, hK) ν^{x + (hK−1)/2}`:
its cuspidal exponents are those of the `h` cusps together. -/
theorem discrete_centre (x : ℝ) (K h : ℕ) :
    mwExps (startCentre x (h * K)) (h * K) =
      ((Multiset.range h).map fun i : ℕ => startExps (x + i * K) K).join := by
  rw [mwExps_start, spaced_startExps]

/-! ### The quaternion test of the review (§3): `K = 2`, `x = 0`, `ρ = 1` -/

/-- Start reading: `C(1, 0) = 𝐆⁻¹(MW(1, 2) ν^{1/2})` has exponents `0, 1` (L-algebraic). -/
theorem start_reading_K2 : startExps 0 2 = {0, 1} := by
  simp [startExps, Multiset.range_succ]
  exact Multiset.cons_swap _ _ _

/-- Its transfer is `MW(1, 2) ν^{1/2}`. -/
theorem startCentre_K2 : startCentre 0 2 = 1 / 2 := by norm_num [startCentre]

/-- Centre reading `𝐆⁻¹(MW(1, 2) ν^0)`: exponents `−1/2, 1/2`, not integral. -/
theorem centre_reading_K2 : mwExps 0 2 = {-1 / 2, 1 / 2} ∧ ¬ IntegralExps (mwExps 0 2) := by
  have h : mwExps 0 2 = {-1 / 2, 1 / 2} := by
    simp only [mwExps, Multiset.range_succ, Multiset.range_zero, Multiset.map_cons,
      Multiset.map_zero]
    norm_num
    exact Multiset.cons_swap _ _ _
  refine ⟨h, fun hi => ?_⟩
  obtain ⟨n, hn⟩ := hi (1 / 2) (by rw [h]; simp)
  have h2 : (2 : ℝ) * n = 1 := by rw [← hn]; norm_num
  have h3 : (2 : ℤ) * n = 1 := by exact_mod_cast h2
  omega

end InnerGL
