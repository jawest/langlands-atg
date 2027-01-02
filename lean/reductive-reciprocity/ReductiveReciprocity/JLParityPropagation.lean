import Mathlib.Algebra.Group.Basic

/-!
# Variable adjacent arrows in a chain of k slots

Vertices are numbered from zero. Edge i has endpoints i and i+1, so the
in-range test is i+1 < k. Values of the total functions outside these bounds
are irrelevant. Labels may be normalized multiplier functions under pointwise
multiplication. In that case a ratio different from 1 means variation.

The three inputs in `Laws` are the consecutive-edge comparison and the two
label equalities supplied by leading arrows of distances two and three.
They are hypotheses on the chain, independent of the proofs below.
-/

namespace ReductiveReciprocity.JLParityPropagation

variable {G : Type*} [Group G]

def ratio (r : ℕ → G) (i : ℕ) : G := r (i + 1) / r i

def Varies (A : ℕ → Prop) (r : ℕ → G) (i : ℕ) : Prop :=
  A i ∧ ratio r i ≠ 1

/-- A missing edge in a pair supplies a step-two equality. Exactly one
active outer edge in a triple supplies a step-three equality. -/
def Laws (k : ℕ) (A : ℕ → Prop) (r : ℕ → G) : Prop :=
  (∀ i, i + 2 < k → A i → A (i + 1) → ratio r i = ratio r (i + 1)) ∧
  (∀ i, i + 2 < k → (¬ A i ∨ ¬ A (i + 1)) → r i = r (i + 2)) ∧
  (∀ i, i + 3 < k → (¬ (A i ↔ A (i + 2))) → r i = r (i + 3))

variable {k i j : ℕ} {A : ℕ → Prop} {r : ℕ → G}

/-- The three-edge test, including equality of the two active outer ratios.
When only one outer edge is active its ratio must be trivial. -/
theorem window (L : Laws k A r) (hi : i + 3 < k) :
    (Varies A r i ↔ Varies A r (i + 2)) ∧
    (A i → A (i + 2) → ratio r i = ratio r (i + 2)) := by
  obtain ⟨adj, two, three⟩ := L
  have eq : A i → A (i + 2) → ratio r i = ratio r (i + 2) := by
    intro hl hr
    by_cases hm : A (i + 1)
    · exact (adj i (by omega) hl hm).trans (adj (i + 1) hi hm hr)
    · unfold ratio
      rw [two i (by omega) (.inr hm), two (i + 1) hi (.inl hm)]
  refine ⟨⟨?_, ?_⟩, eq⟩
  · rintro ⟨hl, hv⟩
    have hr : A (i + 2) := by
      by_contra hn
      have h₃ := three i hi (fun e => hn (e.mp hl))
      have h₂ := two (i + 1) hi (.inr hn)
      exact hv (div_eq_one.mpr (h₂.trans h₃.symm))
    exact ⟨hr, (eq hl hr) ▸ hv⟩
  · rintro ⟨hr, hv⟩
    have hl : A i := by
      by_contra hn
      have h₃ := three i hi (fun e => hn (e.mpr hr))
      have h₂ := two i (by omega) (.inl hn)
      exact hv (div_eq_one.mpr (h₃.symm.trans h₂))
    exact ⟨hl, (eq hl hr).symm ▸ hv⟩

/-- Moving any number of windows to the right preserves the variation
test and, when both endpoints are active, the normalized ratio. -/
theorem windows (L : Laws k A r) (n : ℕ) (hi : i + 2 * n + 1 < k) :
    (Varies A r i ↔ Varies A r (i + 2 * n)) ∧
    (Varies A r i → ratio r i = ratio r (i + 2 * n)) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Nat.mul_succ, ← Nat.add_assoc] at hi ⊢
    obtain ⟨he, hq⟩ := ih (by omega)
    obtain ⟨he', hq'⟩ := window L hi
    refine ⟨he.trans he', ?_⟩
    intro hv
    have hw := he.mp hv
    exact (hq hv).trans (hq' hw.1 (he'.mp hw).1)

/-- An arbitrary starting edge propagates in both directions. -/
theorem propagate (L : Laws k A r) (hi : i + 1 < k) (hj : j + 1 < k)
    (hp : i % 2 = j % 2) (hv : Varies A r i) :
    Varies A r j ∧ ratio r j = ratio r i := by
  rcases Nat.le_total i j with h | h
  · obtain ⟨n, rfl⟩ : ∃ n, j = i + 2 * n := ⟨(j - i) / 2, by omega⟩
    obtain ⟨he, hq⟩ := windows L n hj
    exact ⟨he.mp hv, (hq hv).symm⟩
  · obtain ⟨n, rfl⟩ : ∃ n, i = j + 2 * n := ⟨(i - j) / 2, by omega⟩
    obtain ⟨he, hq⟩ := windows L n hi
    exact ⟨he.mpr hv, hq (he.mpr hv)⟩

/-- Even without an odd-length hypothesis, every active edge has the
same nontrivial ratio once a single varying edge is known. -/
theorem active_ratio (L : Laws k A r) (hi : i + 1 < k) (hj : j + 1 < k)
    (hv : Varies A r i) (ha : A j) : ratio r j = ratio r i := by
  by_cases hp : i % 2 = j % 2
  · exact (propagate L hi hj hp hv).2
  cases j with
  | zero =>
    have hk : 1 + 1 < k := by omega
    obtain ⟨h₁, he⟩ := propagate L hi hk (by omega) hv
    exact (L.1 0 hk ha h₁.1).trans he
  | succ j =>
    obtain ⟨h₁, he⟩ := propagate L hi (show j + 1 < k by omega) (by omega) hv
    exact (L.1 j hj h₁.1 ha).symm.trans he

/-- With an active edge of the opposite parity the whole chain varies. -/
theorem full_of_opposite (L : Laws k A r) (hi : i + 1 < k) (hj : j + 1 < k)
    (hv : Varies A r i) (ha : A j) (hp : i % 2 ≠ j % 2) :
    ∀ m, m + 1 < k → Varies A r m := by
  have hjv : Varies A r j := ⟨ha, by rw [active_ratio L hi hj hv ha]; exact hv.2⟩
  intro m hm
  by_cases e : i % 2 = m % 2
  · exact (propagate L hi hm e hv).1
  · exact (propagate L hj hm (by omega) hjv).1

/-- In a non-full chain, one varying edge determines the exact active support. -/
theorem support (L : Laws k A r) (hi : i + 1 < k) (hv : Varies A r i)
    (notFull : ¬ ∀ m, m + 1 < k → Varies A r m) (hj : j + 1 < k) :
    A j ↔ i % 2 = j % 2 := by
  constructor
  · intro ha
    by_contra hp
    exact notFull (full_of_opposite L hi hj hv ha hp)
  · intro hp
    exact (propagate L hi hj hp hv).1.1

/-- Only the two external inputs about the active support and the local
strings are needed beyond the window laws. This works for any k. -/
theorem exclusion (L : Laws k A r)
    (evenEdge : ∃ e, e + 1 < k ∧ A e ∧ e % 2 = 0)
    (oddEdge : ∃ o, o + 1 < k ∧ A o ∧ o % 2 = 1)
    (notFull : ¬ ∀ m, m + 1 < k → Varies A r m) :
    ∀ i, i + 1 < k → A i → ratio r i = 1 := by
  intro i hi ha
  by_contra hn
  obtain ⟨e, he, ae, pe⟩ := evenEdge
  obtain ⟨o, ho, ao, po⟩ := oddEdge
  have h₀ := (support L hi ⟨ha, hn⟩ notFull he).mp ae
  have h₁ := (support L hi ⟨ha, hn⟩ notFull ho).mp ao
  omega

/-- Odd lengths k = 2m+1, m positive. The geometric hypotheses are supplied
as functions of the length so that the result applies uniformly. -/
theorem odd_exclusion (active : ℕ → ℕ → Prop) (labels : ℕ → ℕ → G)
    (laws : ∀ k, 3 ≤ k → k % 2 = 1 → Laws k (active k) (labels k))
    (both : ∀ k, 3 ≤ k → k % 2 = 1 → ∀ p : ℕ, p < 2 →
      ∃ i, i + 1 < k ∧ active k i ∧ i % 2 = p)
    (strings : ∀ k, 3 ≤ k → k % 2 = 1 →
      ¬ ∀ i, i + 1 < k → Varies (active k) (labels k) i)
    (m : ℕ) (hm : 0 < m) :
    ∀ i, i + 1 < 2 * m + 1 → active (2 * m + 1) i →
      ratio (labels (2 * m + 1)) i = 1 := by
  have hk : 3 ≤ 2 * m + 1 := by omega
  have ho : (2 * m + 1) % 2 = 1 := by omega
  exact exclusion (laws _ hk ho) (both _ hk ho 0 (by decide))
    (both _ hk ho 1 (by decide)) (strings _ hk ho)

end ReductiveReciprocity.JLParityPropagation
