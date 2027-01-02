import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-!
# Rigidity of lists with a common window relation

The arithmetic input is external: a nonzero linear map annihilates the
admissible lists of one length. Its codomain can be an obstruction space.
Neither endpoint coefficient is required to be nonzero.
-/

namespace ReductiveReciprocity.JLLists

open Module

variable {E V : Type*} [Field E] [AddCommGroup V] [Module E V]
variable {n m d : ℕ}

/-- A contiguous slice, starting at the zero-based offset `s`. -/
def window (x : Fin n → E) (s : ℕ) (h : s + m ≤ n) : Fin m → E :=
  fun i => x ⟨s + i.val, by omega⟩

/-- Constant lists are allowed, and all contiguous slices remain allowed. -/
structure Family (E : Type*) [Field E] where
  space : ∀ n : ℕ, Submodule E (Fin n → E)
  constants : ∀ (n : ℕ) (a : E), (fun _ => a) ∈ space n
  windows : ∀ {n m : ℕ} {x : Fin n → E}, x ∈ space n →
    ∀ (s : ℕ) (h : s + m ≤ n), window x s h ∈ space m

/-- The largest list space satisfying the translated relation at length `n`. -/
def solutions (f : (Fin m → E) →ₗ[E] V) (n : ℕ) : Submodule E (Fin n → E) where
  carrier := {x | ∀ (s : ℕ) (h : s + m ≤ n), f (window x s h) = 0}
  zero_mem' := fun _ _ => map_zero f
  add_mem' := by
    intro x y hx hy s h
    change f (window x s h + window y s h) = 0
    rw [map_add, hx s h, hy s h, add_zero]
  smul_mem' := by
    intro a x hx s h
    change f (a • window x s h) = 0
    rw [map_smul, hx s h, smul_zero]

private theorem expand (f : (Fin m → E) →ₗ[E] V) (x : Fin m → E) :
    f x = ∑ i, x i • f (Pi.single i 1) := by
  conv => lhs; rw [← Finset.univ_sum_single x, map_sum]
  apply Finset.sum_congr rfl
  intro i _
  rw [← map_smul]
  congr 1
  funext j
  by_cases h : j = i <;> simp [Pi.single_apply, h]

/-- The pivot is the *first* nonzero coefficient. -/
private theorem pivot (f : (Fin m → E) →ₗ[E] V) (hf : f ≠ 0) :
    ∃ p : Fin m, f (Pi.single p 1) ≠ 0 ∧
      ∀ i, f (Pi.single i 1) ≠ 0 → p.val ≤ i.val := by
  classical
  let support := Finset.univ.filter fun i => f (Pi.single i 1) ≠ 0
  have hs : support.Nonempty := by
    by_contra h
    apply hf
    apply LinearMap.ext
    intro x
    rw [expand f x]
    apply Finset.sum_eq_zero
    intro i hi
    have hz : f (Pi.single i 1) = 0 := by
      by_contra hn
      exact h ⟨i, Finset.mem_filter.mpr ⟨hi, hn⟩⟩
    rw [hz, smul_zero]
  obtain ⟨p, hp, hmin⟩ := Finset.exists_min_image support Fin.val hs
  exact ⟨p, (Finset.mem_filter.mp hp).2,
    fun i hi => hmin i (Finset.mem_filter.mpr ⟨Finset.mem_univ i, hi⟩)⟩

/-- Keep the first `p` entries and the last `d - p` entries. -/
private def boundary (p : Fin (d + 1)) (hn : d ≤ n) (j : Fin d) : Fin n :=
  if j.val < p.val then ⟨j.val, by omega⟩ else ⟨j.val + (n - d), by omega⟩

/-- Any nonzero width-`d+1` relation bounds the solution dimension by `d`.
The proof takes the rightmost nonzero entry of a list with zero boundary
and aligns the first nonzero coefficient of the relation with that entry. -/
theorem finrank_solutions_le (f : (Fin (d + 1) → E) →ₗ[E] V) (hf : f ≠ 0)
    (n : ℕ) : finrank E (solutions f n) ≤ min n d := by
  classical
  have hn' : finrank E (solutions f n) ≤ n := by
    simpa [finrank_pi] using (solutions f n).finrank_le
  refine le_min hn' ?_
  by_cases hn : d ≤ n
  · obtain ⟨p, hp, first⟩ := pivot f hf
    let read : solutions f n →ₗ[E] (Fin d → E) :=
      { toFun := fun x j => x.val (boundary p hn j)
        map_add' := by intros; rfl
        map_smul' := by intros; rfl }
    have hinj : Function.Injective read := by
      rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
      intro x hx
      have hb (j : Fin d) : x.val (boundary p hn j) = 0 := congrFun hx j
      apply Subtype.ext
      change x.val = 0
      by_contra hne
      let nz := Finset.univ.filter fun i => x.val i ≠ 0
      have hne' : nz.Nonempty := by
        obtain ⟨i, hi⟩ := Function.ne_iff.mp hne
        exact ⟨i, Finset.mem_filter.mpr ⟨Finset.mem_univ _, hi⟩⟩
      obtain ⟨k, hk, last⟩ := Finset.exists_max_image nz Fin.val hne'
      have hk0 := (Finset.mem_filter.mp hk).2
      have lo : p.val ≤ k.val := by
        by_contra! h
        apply hk0
        simpa [boundary, h] using hb ⟨k.val, by omega⟩
      have hi : k.val < p.val + (n - d) := by
        by_contra! h
        let j : Fin d := ⟨k.val - (n - d), by omega⟩
        have he : boundary p hn j = k := by
          unfold boundary
          have hj : ¬ j.val < p.val := by dsimp [j]; omega
          rw [if_neg hj]
          apply Fin.ext
          dsimp [j]
          omega
        exact hk0 (he ▸ hb j)
      let s := k.val - p.val
      have fits : s + (d + 1) ≤ n := by dsimp [s]; omega
      have eq := x.property s fits
      rw [expand, Finset.sum_eq_single p] at eq
      · have ep : (⟨s + p.val, by omega⟩ : Fin n) = k := by
          apply Fin.ext
          dsimp [s]
          omega
        unfold window at eq
        rw [ep] at eq
        exact (smul_ne_zero hk0 hp) eq
      · intro i _ hip
        by_cases hz : f (Pi.single i 1) = 0
        · rw [hz, smul_zero]
        have hpi := first i hz
        have hval : i.val ≠ p.val := fun h => hip (Fin.ext h)
        have hw : window x.val s fits i = 0 := by
          by_contra hw
          have hlast := last ⟨s + i.val, by omega⟩
            (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hw⟩)
          dsimp [s] at hlast
          omega
        rw [hw, zero_smul]
      · simp
    simpa [finrank_pi] using LinearMap.finrank_le_finrank_of_injective hinj
  · omega

theorem Family.finrank_le (C : Family E) (f : (Fin (d + 1) → E) →ₗ[E] V)
    (hf : f ≠ 0) (ann : ∀ x ∈ C.space (d + 1), f x = 0) (n : ℕ) :
    finrank E (C.space n) ≤ min n d := by
  have sub : C.space n ≤ solutions f n :=
    fun x hx s h => ann _ (C.windows hx s h)
  exact (Submodule.finrank_mono sub).trans (finrank_solutions_le f hf n)

theorem Family.finrank_le_three (C : Family E) (f : (Fin 4 → E) →ₗ[E] V)
    (hf : f ≠ 0) (ann : ∀ x ∈ C.space 4, f x = 0) (n : ℕ) :
    finrank E (C.space n) ≤ 3 :=
  (C.finrank_le (d := 3) f hf ann n).trans (min_le_right _ _)

/-- An excluded list suffices. The quotient supplies an obstruction map
without choosing coordinates on its target. -/
theorem Family.finrank_le_of_proper (C : Family E)
    (h : C.space (d + 1) ≠ ⊤) (n : ℕ) :
    finrank E (C.space n) ≤ min n d := by
  have hn : (C.space (d + 1)).mkQ ≠ 0 := by
    intro he
    apply h
    apply top_unique
    intro x _
    exact (Submodule.Quotient.mk_eq_zero _).mp (DFunLike.congr_fun he x)
  exact C.finrank_le (d := d) _ hn
    (fun x hx => (Submodule.Quotient.mk_eq_zero _).mpr hx) n

/-- Collect the values of a scalar relation over all translates. -/
def translateMap (f : (Fin (d + 1) → E) →ₗ[E] E) (n : ℕ) :
    (Fin n → E) →ₗ[E] (Fin (n - d) → E) where
  toFun x i := f (window x i.val (by omega))
  map_add' := by
    intro x y
    funext i
    exact map_add f (window x i.val (by omega)) (window y i.val (by omega))
  map_smul' := by
    intro a x
    funext i
    exact map_smul f a (window x i.val (by omega))

/-- For one scalar relation the bound is sharp even when both endpoints
have zero coefficient. The full solution space has no other constraints. -/
theorem finrank_solutions_eq (f : (Fin (d + 1) → E) →ₗ[E] E)
    (hf : f ≠ 0) (n : ℕ) :
    finrank E (solutions f n) = min n d := by
  have sub : LinearMap.ker (translateMap f n) ≤ solutions f n := by
    intro x hx s hs
    exact congrFun (LinearMap.mem_ker.mp hx) (⟨s, by omega⟩ : Fin (n-d))
  have h := (translateMap f n).finrank_range_add_finrank_ker
  have hr := (LinearMap.range (translateMap f n)).finrank_le
  simp only [finrank_pi, Fintype.card_fin] at hr h
  refine le_antisymm (finrank_solutions_le _ hf n)
    (le_trans ?_ (Submodule.finrank_mono sub))
  omega

/-- Values of polynomials of degree at most two on `0, ..., n - 1`. -/
def quadratics (E : Type*) [Field E] (n : ℕ) : Submodule E (Fin n → E) where
  carrier := {x | ∃ a b c : E, ∀ i : Fin n,
    x i = a + b * (i.val : E) + c * (i.val : E)^2}
  zero_mem' := by
    exact ⟨0, 0, 0, by simp⟩
  add_mem' := by
    rintro x y ⟨a,b,c,h⟩ ⟨a',b',c',h'⟩
    refine ⟨a+a', b+b', c+c', fun i => ?_⟩
    rw [Pi.add_apply, h, h']
    ring
  smul_mem' := by
    rintro r x ⟨a,b,c,h⟩
    refine ⟨r*a, r*b, r*c, fun i => ?_⟩
    rw [Pi.smul_apply, smul_eq_mul, h]
    ring

def quadraticFamily (E : Type*) [Field E] : Family E where
  space := quadratics E
  constants := fun _ a => ⟨a, 0, 0, by simp⟩
  windows := by
    rintro n m x ⟨a,b,c,h⟩ s hs
    refine ⟨a + b*s + c*s^2, b + 2*c*s, c, fun i => ?_⟩
    unfold window
    rw [h]
    simp only [Nat.cast_add]
    ring

/-- The third forward difference on four successive values. -/
def third (E : Type*) [Field E] : (Fin 4 → E) →ₗ[E] E where
  toFun x := x 3 - 3*x 2 + 3*x 1 - x 0
  map_add' := by intros; simp only [Pi.add_apply]; ring
  map_smul' := by intros; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; ring

theorem third_ne_zero (E : Type*) [Field E] : third E ≠ 0 := by
  intro h
  have bad := DFunLike.congr_fun h (Pi.single (3 : Fin 4) (1 : E))
  simp [third, Pi.single_apply] at bad

theorem quadratics_le_solutions (E : Type*) [Field E] (n : ℕ) :
    quadratics E n ≤ solutions (third E) n := by
  rintro x ⟨a,b,c,h⟩ s hs
  change window x s hs 3 - 3 * window x s hs 2 + 3 * window x s hs 1 -
    window x s hs 0 = 0
  simp only [window, h, Nat.cast_add, show (3 : Fin 4).val = 3 from rfl]
  norm_num
  ring

/-- The first `min n 3` coordinates can be prescribed independently. -/
def samples (E : Type*) [Field E] (n : ℕ) :
    quadratics E n →ₗ[E] (Fin (min n 3) → E) where
  toFun x i := x.val ⟨i.val, by omega⟩
  map_add' := by intros; rfl
  map_smul' := by intros; rfl

theorem samples_surjective (E : Type*) [Field E] [CharZero E] (n : ℕ) :
    Function.Surjective (samples E n) := by
  intro y
  let v (i : ℕ) := if h : i < min n 3 then y ⟨i,h⟩ else 0
  let c := (v 2 - 2*v 1 + v 0) / 2
  let b := v 1 - v 0 - c
  let x : Fin n → E := fun i => v 0 + b * i.val + c * (i.val : E)^2
  have hx : x ∈ quadratics E n := ⟨v 0,b,c,fun _ => rfl⟩
  refine ⟨⟨x,hx⟩, ?_⟩
  funext i
  change v 0 + b * i.val + c * (i.val : E)^2 = y i
  have hi : y i = v i.val := by unfold v; rw [dif_pos i.isLt]
  rw [hi]
  have cases : i.val = 0 ∨ i.val = 1 ∨ i.val = 2 := by omega
  rcases cases with h | h | h <;> rw [h] <;>
    dsimp [b,c] <;> norm_num <;> field_simp <;> ring

theorem finrank_quadratics (E : Type*) [Field E] [CharZero E] (n : ℕ) :
    finrank E (quadratics E n) = min n 3 := by
  apply le_antisymm
  · exact (Submodule.finrank_mono (quadratics_le_solutions E n)).trans
      (finrank_solutions_le (d := 3) _ (third_ne_zero E) n)
  · have h := LinearMap.finrank_range_le (samples E n)
    rw [LinearMap.range_eq_top.mpr (samples_surjective E n), finrank_top,
      finrank_pi, Fintype.card_fin] at h
    exact h

theorem quadratics_eq_solutions (E : Type*) [Field E] [CharZero E] (n : ℕ) :
    quadratics E n = solutions (third E) n := by
  have sub := quadratics_le_solutions E n
  apply Submodule.eq_of_le_of_finrank_eq sub
  refine le_antisymm (Submodule.finrank_mono sub) ?_
  rw [finrank_quadratics]
  exact finrank_solutions_le (d := 3) _ (third_ne_zero E) n

/-- This includes short lists, for which the difference condition is vacuous. -/
theorem quadratic_iff_third [CharZero E] (x : Fin n → E) :
    (∃ a b c : E, ∀ i : Fin n, x i = a + b * (i.val : E) + c * (i.val : E)^2) ↔
    ∀ (s : ℕ) (h : s + 4 ≤ n), third E (window x s h) = 0 := by
  change x ∈ quadratics E n ↔ x ∈ solutions (third E) n
  rw [quadratics_eq_solutions]

end ReductiveReciprocity.JLLists
