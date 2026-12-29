import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Tactic.Ring

/-! The F₄ short-root second moment and the two 13-dimensional block exclusions. -/
namespace ReductiveReciprocity.F4Moment

def step (a : ℤ) (xs : List ℤ) := xs.map (a + ·) ++ xs.map (-a + ·)

def signs (a b c d : ℤ) := step a (step b (step c (step d [0])))

def moment (xs : List ℤ) := (xs.map (fun x => x^2)).sum

/-- All sixteen half-sign evaluations are integral precisely on the even-sum lattice. -/
theorem integral_iff (a b c d : ℤ) :
    (∀ x ∈ signs a b c d, 2 ∣ x) ↔ 2 ∣ a+b+c+d := by
  simp only [signs, step, List.map_cons, List.map_nil, List.cons_append,
    List.nil_append, List.mem_cons, List.not_mem_nil]
  constructor
  · intro h
    have e := h (a + (b + (c + (d + 0)))) (Or.inl rfl)
    omega
  · intro h x hx
    simp only [or_false] at hx
    rcases hx with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> omega

theorem moment_append (xs ys : List ℤ) : moment (xs ++ ys) = moment xs + moment ys := by
  simp [moment]

theorem signs_moment (a b c d : ℤ) :
    moment (signs a b c d) = 16 * (a^2+b^2+c^2+d^2) := by
  simp only [signs, step, moment, List.map_cons, List.map_nil, List.cons_append,
    List.nil_append, List.sum_cons, List.sum_nil]
  ring

/-- Without a parity assumption, use twice every weight. This clears
denominators for all integral coordinates, including odd total. -/
theorem doubled_moment (a b c d : ℤ) :
    moment ([2*a,-2*a,2*b,-2*b,2*c,-2*c,2*d,-2*d,0,0] ++ signs a b c d) =
      4 * (6 * (a^2+b^2+c^2+d^2)) := by
  rw [moment_append, signs_moment]
  simp only [moment, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  ring

theorem halve (xs : List ℤ) (h : ∀ x ∈ xs, 2 ∣ x) :
    4 * moment (xs.map (· / 2)) = moment xs := by
  induction xs with
  | nil => simp [moment]
  | cons x xs ih =>
    have hx : 2 * (x / 2) = x := Int.mul_ediv_cancel' (h x (by simp))
    have ht := ih (fun y hy => h y (List.mem_cons_of_mem _ hy))
    change 4 * ((x / 2)^2 + moment (xs.map (· / 2))) = x^2 + moment xs
    rw [mul_add, ht, show 4 * (x / 2)^2 = x^2 from by
      calc
        _ = (2 * (x / 2))^2 := by ring
        _ = x^2 := by rw [hx]]

/-- The parity proof prevents rounding. The two zero slots are retained. -/
def weights (a b c d : ℤ) (_ : 2 ∣ a+b+c+d) : List ℤ :=
  [a,-a,b,-b,c,-c,d,-d,0,0] ++ (signs a b c d).map (· / 2)

theorem length_weights (a b c d : ℤ) (h : 2 ∣ a+b+c+d) :
    (weights a b c d h).length = 26 := by
  simp [weights, signs, step]

theorem weights_moment (a b c d : ℤ) (h : 2 ∣ a+b+c+d) :
    moment (weights a b c d h) = 6 * (a^2+b^2+c^2+d^2) := by
  have hs := halve (signs a b c d) ((integral_iff a b c d).mpr h)
  rw [signs_moment] at hs
  have hc : moment [a,-a,b,-b,c,-c,d,-d,0,0] = 2 * (a^2+b^2+c^2+d^2) := by
    simp only [moment, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
    ring
  rw [weights, moment_append, hc]
  omega

def block : List ℤ := (List.range 13).map fun i => 2 * (i : ℤ) - 12

def trivialBlock : List ℤ := List.replicate 13 0

theorem block_sizes : block.length = 13 ∧ trivialBlock.length = 13 := by decide
theorem block_moment : moment block = 728 := by decide
theorem one_moment : moment (block ++ trivialBlock) = 728 := by decide
theorem two_moment : moment (block ++ block) = 1456 := by decide

theorem exclude_blocks (a b c d : ℤ) (h : 2 ∣ a+b+c+d) :
    ¬ (weights a b c d h).Perm (block ++ trivialBlock) ∧
    ¬ (weights a b c d h).Perm (block ++ block) := by
  have obstruction (ys : List ℤ) (p : (weights a b c d h).Perm ys) : 6 ∣ moment ys := by
    have e : moment (weights a b c d h) = moment ys := (p.map (fun x => x^2)).sum_eq
    rw [← e, weights_moment]
    exact dvd_mul_right _ _
  constructor
  · intro e
    have he := obstruction _ e
    rw [one_moment] at he
    omega
  · intro e
    have he := obstruction _ e
    rw [two_moment] at he
    omega

end ReductiveReciprocity.F4Moment
