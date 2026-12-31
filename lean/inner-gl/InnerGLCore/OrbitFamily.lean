/-
Several Tate orbits at once: the combinatorial skeleton of Theorem A
(INNER-GL-FULL-CLOSURE.md §2) over an arbitrary index type of orbits.

A semisimple `R` is recorded orbitwise by `M : O → Mult` (after choosing a
representative of each orbit); a cuspidal support is recorded orbitwise by
its multisets of string starts `S : O → ℤ →₀ ℕ`.  Orbits never interact
(referee §3.1 step 5), and the dimension bookkeeping says that the inner
ranks of the cusps add up to `m` exactly when `dim R = n = m d`.
-/
import InnerGLCore.StringDivision

namespace InnerGL

open Finset

variable {O : Type*}

/-- Inner-support admissibility of a whole semisimple parameter, (1). -/
def FamAdmissible (K : O → ℕ) (M : O → Mult) : Prop := ∀ o, Admissible (K o) (M o)

/-- The orbitwise multiplicity polynomials of a cuspidal support. -/
noncomputable def famExpand (K : O → ℕ) (S : O → ℤ →₀ ℕ) : O → Mult := fun o => expand (K o) (S o)

theorem famExpand_injective {K : O → ℕ} (hK : ∀ o, 0 < K o) : Function.Injective (famExpand K) := by
  intro S S' h; funext o; exact expand_injective (hK o) (congrFun h o)

theorem famAdmissible_iff (K : O → ℕ) (M : O → Mult) :
    FamAdmissible K M ↔ ∃ S, famExpand K S = M := by
  constructor
  · intro h
    choose S hS using fun o => (admissible_iff_expand (K o) (M o)).mp (h o)
    exact ⟨S, funext hS⟩
  · rintro ⟨S, rfl⟩ o; exact (admissible_iff_expand _ _).mpr ⟨S o, rfl⟩

/-- Theorem A, combinatorial form: cuspidal supports ↔ admissible parameters. -/
noncomputable def famEquiv {K : O → ℕ} (hK : ∀ o, 0 < K o) :
    (O → ℤ →₀ ℕ) ≃ {M : O → Mult // FamAdmissible K M} :=
  Equiv.ofBijective (fun S => ⟨famExpand K S, (famAdmissible_iff K _).mpr ⟨S, rfl⟩⟩)
    ⟨fun S S' h => famExpand_injective hK (congrArg Subtype.val h),
     fun ⟨M, hM⟩ => by
       obtain ⟨S, hS⟩ := (famAdmissible_iff K M).mp hM
       exact ⟨S, Subtype.ext hS⟩⟩

/-- Independence of the choice of orbit representatives. -/
theorem famAdmissible_reindex (K : O → ℕ) (s : O → ℤ) (M : O → Mult) :
    FamAdmissible K (fun o => shift (s o) (M o)) ↔ FamAdmissible K M :=
  forall_congr' fun o => admissible_shift (K o) (s o) (M o)

/-! ### Dimension bookkeeping -/

/-- Total multiplicity `∑_j M j`. -/
noncomputable def total (Q : Mult) : ℤ := Q.sum fun _ v => v

theorem total_add (P Q : Mult) : total (P + Q) = total P + total Q := by
  unfold total; exact Finsupp.sum_add_index' (fun _ => rfl) (fun _ _ _ => rfl)

theorem total_shift (s : ℤ) (Q : Mult) : total (shift s Q) = total Q := by
  unfold total shift
  exact Finsupp.sum_mapDomain_index (fun _ => rfl) (fun _ _ _ => rfl)

theorem total_strMul (K : ℕ) (Q : Mult) : total (strMul K Q) = K * total Q := by
  induction K with
  | zero => simp [strMul, total]
  | succ K ih =>
    rw [strMul, sum_range_succ, ← strMul, total_add, ih, total_shift]; push_cast; ring

theorem total_ofStarts (S : ℤ →₀ ℕ) : total (ofStarts S) = (S.sum fun _ v => (v : ℤ)) := by
  unfold total ofStarts
  exact Finsupp.sum_mapRange_index (fun _ => rfl)

/-- `dim R = ∑_o dim U_o · ∑_j M_o(j)` equals `d · ∑_cusps rank`, where a cusp
starting in orbit `o` has inner rank `K_o dim U_o / d`.  With `dim R = m d`
this says that the inner ranks of the support add up to `m`. -/
theorem dim_eq_rank_sum [Fintype O] (K dimU rank : O → ℕ) (d : ℕ)
    (hrank : ∀ o, K o * dimU o = d * rank o) (S : O → ℤ →₀ ℕ) :
    ∑ o, (dimU o : ℤ) * total (famExpand K S o) =
      d * ∑ o, (rank o : ℤ) * (S o).sum fun _ v => (v : ℤ) := by
  rw [Finset.mul_sum]
  refine sum_congr rfl fun o _ => ?_
  rw [famExpand, expand, total_strMul, total_ofStarts]
  have := congrArg (fun x : ℕ => (x : ℤ)) (hrank o)
  push_cast at this
  linear_combination (S o).sum (fun _ v => (v : ℤ)) * this

end InnerGL
