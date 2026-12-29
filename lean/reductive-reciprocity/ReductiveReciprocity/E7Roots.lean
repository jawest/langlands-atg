import ReductiveReciprocity.E7Weights

/-!
# Recovering the roots from the 56 weights

Green's coordinates multiply the usual weights and roots by four. The roots
are the 56 ordered differences 4(eᵢ−eⱼ) and the 70 sign vectors with four
entries +2 and four entries −2. This is a finite statement about the given
Euclidean realization. It does not identify an algebraic group.
-/
namespace ReductiveReciprocity.E7Roots

open ReductiveReciprocity.E7Weights

def differences : List W :=
  indices.flatMap fun i => (indices.filter (· != i)).map fun j k =>
    if k = i then 4 else if k = j then -4 else 0

def halves : List W :=
  indices.flatMap fun i => (indices.filter (i < ·)).flatMap fun j =>
    (indices.filter (j < ·)).flatMap fun k =>
      (indices.filter (k < ·)).map fun l m =>
        if m = i ∨ m = j ∨ m = k ∨ m = l then 2 else -2

def roots := differences ++ halves

def inner (x r : W) : ℤ := ∑ i, x i * r i

/-- The denominator is half the common squared root length. -/
def pairing (x r : W) : ℤ := inner x r / 16

def reflect (r x : W) : W := fun i => x i - pairing x r * r i

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000

/-- Keep the kernel's reduction cache bounded by checking separate blocks. -/
private theorem blocks (n : ℕ) (l : List W) (P : W → Prop)
    (a : ∀ x ∈ l.take n, P x) (b : ∀ x ∈ l.drop n, P x) : ∀ x ∈ l, P x := by
  intro x hx
  rw [← List.take_append_drop n l, List.mem_append] at hx
  exact hx.elim (a x) (b x)

theorem root_count : differences.length = 56 ∧ halves.length = 70 ∧
    roots.length = 126 ∧ roots.Nodup := by decide +kernel

theorem root_norm : ∀ r ∈ roots, normSq r = 32 := by decide +kernel

theorem distances : ∀ x ∈ e7, ∀ y ∈ e7, x = y ∨ 32 < normSq (x-y) ∨
    (normSq (x-y) = 32 ∧ x-y ∈ roots) := by
  refine blocks 28 _ _ ?_ ?_ <;> refine blocks 14 _ _ ?_ ?_ <;> refine blocks 7 _ _ ?_ ?_ <;>
    decide +kernel

theorem actions : ∀ r ∈ roots, ∀ x ∈ e7,
    inner x r = 0 ∨ ((inner x r = 16 ∨ inner x r = -16) ∧ reflect r x ∈ e7) := by
  refine blocks 64 _ _ ?_ ?_ <;> refine blocks 32 _ _ ?_ ?_ <;> refine blocks 16 _ _ ?_ ?_ <;> refine blocks 8 _ _ ?_ ?_ <;>
    decide +kernel

theorem witnesses : ∀ r ∈ roots, ∃ x ∈ e7, inner x r = 16 := by
  refine blocks 64 _ _ ?_ ?_ <;> refine blocks 32 _ _ ?_ ?_ <;> refine blocks 16 _ _ ?_ ?_ <;>
    decide +kernel

/-- Exact division and the minuscule range, including negative pairings. -/
theorem coroot (r : W) (hr : r ∈ roots) (x : W) (hx : x ∈ e7) :
    2 * inner x r = normSq r * pairing x r ∧
    (pairing x r = -1 ∨ pairing x r = 0 ∨ pairing x r = 1) := by
  rw [root_norm r hr]
  unfold pairing
  rcases actions r hr x hx with h | ⟨h | h, _⟩ <;> rw [h] <;> decide

theorem reflection_closed (r : W) (hr : r ∈ roots) (x : W) (hx : x ∈ e7) :
    reflect r x ∈ e7 := by
  rcases actions r hr x hx with h | h
  · have he : reflect r x = x := by
      funext i
      simp [reflect, pairing, h]
    exact he.symm ▸ hx
  · exact h.2

theorem twice (r : W) (hr : r ∈ roots) (x : W) (hx : x ∈ e7) :
    reflect r (reflect r x) = x := by
  have he : inner (reflect r x) r = inner x r - pairing x r * normSq r := by
    unfold inner normSq
    rw [Finset.mul_sum, ← Finset.sum_sub_distrib]
    apply Finset.sum_congr rfl
    intro i _
    unfold reflect
    ring
  have hp : pairing (reflect r x) r = -pairing x r := by
    have h := (coroot r hr x hx).1
    have k := (coroot r hr (reflect r x) (reflection_closed r hr x hx)).1
    rw [he, root_norm r hr] at k
    rw [root_norm r hr] at h
    omega
  funext i
  change reflect r x i - pairing (reflect r x) r * r i = x i
  rw [hp]
  unfold reflect
  ring

/-- Each root is detected by a pairing-one string of weights. -/
theorem string (r : W) (hr : r ∈ roots) :
    ∃ x ∈ e7, pairing x r = 1 ∧ x - r ∈ e7 := by
  obtain ⟨x, hx, h⟩ := witnesses r hr
  have hp : pairing x r = 1 := by rw [pairing, h]; decide
  have he : reflect r x = x - r := by
    funext i
    simp [reflect, hp]
  exact ⟨x, hx, hp, he ▸ reflection_closed r hr x hx⟩

def Difference (r : W) : Prop := ∃ x ∈ e7, ∃ y ∈ e7, x ≠ y ∧ x - y = r

theorem lower_bound {r : W} (h : Difference r) : 32 ≤ normSq r := by
  obtain ⟨x, hx, y, hy, hn, rfl⟩ := h
  rcases distances x hx y hy with e | lt | eq
  · exact (hn e).elim
  · exact lt.le
  · exact eq.1.ge

theorem root_iff (r : W) : r ∈ roots ↔ Difference r ∧ normSq r = 32 := by
  constructor
  · intro hr
    obtain ⟨x, hx, _, hy⟩ := string r hr
    have hn : r ≠ 0 := by
      intro e
      have h := root_norm r hr
      rw [e] at h
      simp [normSq] at h
    refine ⟨⟨x, hx, x - r, hy, ?_, sub_sub_cancel x r⟩, root_norm r hr⟩
    intro e
    apply hn
    calc
      r = x - (x - r) := (sub_sub_cancel x r).symm
      _ = 0 := by rw [← e, sub_self]
  · rintro ⟨⟨x, hx, y, hy, hn, rfl⟩, h⟩
    rcases distances x hx y hy with e | lt | eq
    · exact (hn e).elim
    · exact (lt.ne h.symm).elim
    · exact eq.2

theorem minimal_iff (r : W) : r ∈ roots ↔
    Difference r ∧ ∀ s, Difference s → normSq r ≤ normSq s := by
  constructor
  · intro hr
    refine ⟨((root_iff r).mp hr).1, fun s hs => ?_⟩
    rw [root_norm r hr]
    exact lower_bound hs
  · rintro ⟨h, hm⟩
    obtain ⟨s, hs⟩ : ∃ s, s ∈ roots := ⟨fun i => if i = 0 then 4 else
        if i = 1 then -4 else 0, by decide +kernel⟩
    obtain ⟨hd, he⟩ := (root_iff s).mp hs
    exact (root_iff r).mpr ⟨h, le_antisymm ((hm s hd).trans_eq he) (lower_bound h)⟩

end ReductiveReciprocity.E7Roots
