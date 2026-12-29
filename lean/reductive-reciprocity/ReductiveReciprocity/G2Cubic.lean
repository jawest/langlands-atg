import Mathlib.FieldTheory.IsAlgClosed.Basic
import Mathlib.Algebra.Polynomial.Degree.SmallDegree
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-! Reciprocal torus coordinates from the cubic coefficient condition.
All roots are counted with multiplicity, encoded by the three Viète equations. -/

namespace ReductiveReciprocity.G2Cubic
open Polynomial
variable {K : Type*} [Field K]

def tr (x : K) := x + x⁻¹

def Vieta (a b c u v w : K) : Prop :=
  a = u + v + w ∧ b = u*v + u*w + v*w ∧ c = u*v*w

theorem vieta_factor {a b c u v w : K} (h : Vieta a b c u v w) :
    X^3 - C a * X^2 + C b * X - C c = (X - C u) * (X - C v) * (X - C w) := by
  rcases h with ⟨rfl, rfl, rfl⟩
  simp only [map_add, map_mul]
  ring

/-- The two possible third traces for fixed lifts of the first two. -/
theorem third_factor {x y : K} (hx : x ≠ 0) (hy : y ≠ 0) (w : K) :
    (w - tr (x*y)) * (w - tr (x*y⁻¹)) =
      (tr x)^2 + (tr y)^2 + w^2 - tr x * tr y * w - 4 := by
  simp only [tr, mul_inv_rev, inv_inv]
  field_simp
  ring

theorem third_iff {x y : K} (hx : x ≠ 0) (hy : y ≠ 0) (w : K) :
    (tr x)^2 + (tr y)^2 + w^2 = tr x * tr y * w + 4 ↔
      w = tr (x*y) ∨ w = tr (x*y⁻¹) := by
  rw [← sub_eq_zero, ← sub_sub, ← third_factor hx hy, mul_eq_zero,
    sub_eq_zero, sub_eq_zero]

theorem trace_relation {x y : K} (hx : x ≠ 0) (hy : y ≠ 0) :
    (tr x)^2 + (tr y)^2 + (tr (x*y))^2 = tr x * tr y * tr (x*y) + 4 :=
  (third_iff hx hy _).mpr (Or.inl rfl)

/-- The degree-seven reciprocal polynomial (T−1) T³ Q(T+T⁻¹),
written without Laurent powers. -/
noncomputable def reciprocal (a b c : K) : K[X] :=
  (X-1) * ((X^2+1)^3 - C a * X * (X^2+1)^2 + C b * X^2 * (X^2+1) - C c * X^3)

noncomputable def pair (x : K) : K[X] := (X - C x) * (X - C (x⁻¹))

theorem pair_eq {x : K} (hx : x ≠ 0) : pair x = X^2 + 1 - C (tr x) * X := by
  have e : C x * C (x⁻¹) = (1 : K[X]) := by rw [← map_mul, mul_inv_cancel₀ hx, map_one]
  unfold pair tr
  rw [map_add]
  calc
    _ = X^2 + C x * C (x⁻¹) - (C x + C (x⁻¹)) * X := by ring
    _ = _ := by rw [e]

theorem reciprocal_of_vieta {a b c x y : K} (hx : x ≠ 0) (hy : y ≠ 0)
    (h : Vieta a b c (tr x) (tr y) (tr (x*y))) :
    reciprocal a b c = (X-1) * pair x * pair y * pair (x*y) := by
  rcases h with ⟨rfl, rfl, rfl⟩
  rw [reciprocal, pair_eq hx, pair_eq hy, pair_eq (mul_ne_zero hx hy)]
  simp only [map_add, map_mul]
  ring

variable [IsAlgClosed K] [CharZero K]

/-- Split a monic quadratic with arbitrary sum and product, even at a double root. -/
theorem lift_pair (s p : K) : ∃ v w : K, v + w = s ∧ v * w = p := by
  obtain ⟨d, hd⟩ := IsAlgClosed.exists_pow_nat_eq (s^2 - 4*p) (n := 2) (by decide)
  refine ⟨(s+d)/2, (s-d)/2, by ring, ?_⟩
  calc
    _ = (s^2 - d^2) / 4 := by ring
    _ = p := by rw [hd]; ring

theorem lift_trace (s : K) : ∃ x : K, x ≠ 0 ∧ tr x = s := by
  obtain ⟨x, y, h, e⟩ := lift_pair s 1
  have hx : x ≠ 0 := fun z => by simp [z] at e
  exact ⟨x, hx, by rw [tr, inv_eq_of_mul_eq_one_right e, h]⟩

/-- Recover the ordered traces. If needed invert the second lift. -/
theorem recover {u v w : K} (h : u^2 + v^2 + w^2 = u*v*w + 4) :
    ∃ x y : K, x ≠ 0 ∧ y ≠ 0 ∧ tr x = u ∧ tr y = v ∧ tr (x*y) = w := by
  obtain ⟨x, hx, rfl⟩ := lift_trace u
  obtain ⟨y, hy, rfl⟩ := lift_trace v
  rcases (third_iff hx hy w).mp h with e | e
  · exact ⟨x, y, hx, hy, rfl, rfl, e.symm⟩
  · exact ⟨x, y⁻¹, hx, inv_ne_zero hy, rfl, by simp [tr, add_comm], e.symm⟩

theorem cubic_roots (a b c : K) : ∃ u v w, Vieta a b c u v w := by
  let Q := C (1 : K) * X^3 + C (-a) * X^2 + C b * X + C (-c)
  have hd : Q.degree ≠ 0 := by
    unfold Q
    rw [degree_cubic (by exact one_ne_zero)]
    decide
  obtain ⟨u, hu⟩ := IsAlgClosed.exists_root Q hd
  have e : u^3 + -a * u^2 + b*u + -c = 0 := by simpa [Q, IsRoot] using hu
  obtain ⟨v, w, s, p⟩ := lift_pair (a-u) (b-u*(a-u))
  refine ⟨u,v,w, ?_, ?_, ?_⟩
  · rw [add_assoc, s]; ring
  · rw [← mul_add, s, p]; ring
  · rw [mul_assoc, p]
    calc
      c = c + (u^3 + -a * u^2 + b*u + -c) := by rw [e, add_zero]
      _ = _ := by ring

/-- Exact coefficient criterion, with no supplied roots or distinctness hypotheses. -/
theorem torus_iff (a b c : K) :
    a^2 = 2*b + c + 4 ↔
      ∃ x y : K, x ≠ 0 ∧ y ≠ 0 ∧ Vieta a b c (tr x) (tr y) (tr (x*y)) := by
  constructor
  · intro h
    obtain ⟨u,v,w, rfl, rfl, rfl⟩ := cubic_roots a b c
    have r : u^2 + v^2 + w^2 = u*v*w + 4 := by
      calc
        _ = (u+v+w)^2 - 2*(u*v + u*w + v*w) := by ring
        _ = _ := by rw [h]; ring
    obtain ⟨x,y,hx,hy,rfl,rfl,rfl⟩ := recover r
    exact ⟨x, y, hx, hy, rfl, rfl, rfl⟩
  · rintro ⟨x, y, hx, hy, rfl, rfl, rfl⟩
    calc
      _ = 2*(tr x*tr y + tr x*tr (x*y) + tr y*tr (x*y)) +
          ((tr x)^2 + (tr y)^2 + (tr (x*y))^2) := by ring
      _ = _ := by rw [trace_relation hx hy]; ring

theorem reciprocal_factor {a b c : K} (h : a^2 = 2*b + c + 4) :
    ∃ x y : K, x ≠ 0 ∧ y ≠ 0 ∧
      reciprocal a b c = (X-1) * pair x * pair y * pair (x*y) := by
  obtain ⟨x, y, hx, hy, hv⟩ := (torus_iff a b c).mp h
  exact ⟨x, y, hx, hy, reciprocal_of_vieta hx hy hv⟩

end ReductiveReciprocity.G2Cubic
