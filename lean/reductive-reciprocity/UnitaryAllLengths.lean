import UnitaryLengths

/-!
# Arithmetic of mixed unitary strings of arbitrary length

The ordinary strings below are inputs from a proposed Langlands quotient
formula. This module proves consequences for lists, sizes, exponent multisets
and Jordan-block power ranks. It makes no claim about Jacquet modules,
Aubert duality, unitarity, endoscopic transfer or global multiplicities.
Only the frozen UnitaryLengths module and its Std dependency are imported.
-/

namespace ReductiveReciprocity.UnitaryLengths.AllLengths

/-- false = (+,-), true = (-,+), ordered by decreasing diagonal length. -/
abbrev MinusFirst := Bool

/-- q = twice the residual exponent in the proposed quotient formula. -/
def q (m : MinusFirst) (b : Nat) : Nat :=
  if b % 2 = 0 then 2 else if m then 1 else 3

def residual (v : Nat) : Blocks :=
  if v = 1 then [(2,0)] else [(v+1,0),(v-1,0)]

/-- Passing from b to b+2 adds the outer pair of doubled centres ±(b+1). -/
def wrap (b : Nat) (s : Blocks) : Blocks :=
  (2, (b : Int)+1) :: (s ++ [(2, -((b : Int)+1))])

def shell (v : Nat) : Nat → Blocks
  | 0 => residual v
  | r+1 => wrap (v+2*r) (shell v r)

/-- The arithmetic input. All ordinary parameter claims require b ≥ 2. -/
def ordinary (m : MinusFirst) (b : Nat) : Blocks :=
  shell (q m b) ((b - q m b) / 2)

/-- The rank of the kth power on a list of Jordan strings. -/
def rankAt (s : Blocks) (k : Nat) : Nat :=
  ((lengths s).map fun d => d - k).sum

theorem valid (m : MinusFirst) (b : Nat) (hb : 2 ≤ b) :
    1 ≤ q m b ∧ q m b ≤ 3 ∧ q m b + 2*((b-q m b)/2) = b := by
  unfold q
  split
  · omega
  · split <;> omega

theorem line_step (b : Nat) :
    line (b+2,0) = ((b : Int)+1) :: (line (b,0) ++ [-((b : Int)+1)]) := by
  simp only [line]
  rw [List.range_succ, List.range_succ_eq_map, List.map_append, List.map_cons,
      List.map_map, List.map_cons, List.map_nil, List.cons_append]
  congr 1
  · omega
  · congr 1
    · apply List.map_congr_left
      intro i _
      simp only [Function.comp_apply]
      omega
    · congr 1
      omega

theorem evaluation_step (b : Nat) :
    evaluation 2 (b+2) = wrap b (evaluation 2 b) := by
  simp only [evaluation, line_step, List.map_cons, List.map_append, List.map_nil, wrap]

theorem wrapped_weights (b : Nat) {s t : Blocks} (h : (weights s).Perm (weights t)) :
    (weights (wrap b s)).Perm (weights (wrap b t)) := by
  simp only [weights, wrap, List.flatMap_cons, List.flatMap_append, List.flatMap_nil]
  exact (h.append_right _).append_left _

/-- Only the three central identities reduce by computation. -/
theorem shell_weights (v r : Nat) (hl : 1 ≤ v) (hh : v ≤ 3) :
    (weights (shell v r)).Perm (weights (evaluation 2 (v+2*r))) := by
  induction r with
  | zero =>
    have cases3 : v = 1 ∨ v = 2 ∨ v = 3 := by omega
    rcases cases3 with h | h | h <;> subst v <;> exact same_weights rfl
  | succ r ih =>
    rw [shell, show v + 2*(r+1) = v+2*r+2 by omega, evaluation_step]
    exact wrapped_weights _ ih

theorem ordinary_weights (m : MinusFirst) (b : Nat) (hb : 2 ≤ b) :
    (weights (ordinary m b)).Perm (weights (evaluation 2 b)) := by
  obtain ⟨hl, hh, h⟩ := valid m b hb
  have a := shell_weights _ ((b-q m b)/2) hl hh
  rw [h] at a
  exact a

theorem both_weights (b : Nat) (hb : 2 ≤ b) :
    (weights (ordinary false b)).Perm (weights (ordinary true b)) :=
  (ordinary_weights false b hb).trans (ordinary_weights true b hb).symm

theorem evaluation_lengths (b : Nat) :
    lengths (evaluation 2 b) = List.replicate b 2 := by
  simp only [lengths, evaluation, List.map_map, Function.comp_def, List.map_const',
    line, List.length_map, List.length_range]

/-- Canonically ordered partition: 3,2^(b-2),1 or 2^b or 4,2^(b-2). -/
def parts (v b : Nat) : List Nat :=
  if v = 2 then 3 :: (List.replicate (b-2) 2 ++ [1])
  else if v = 1 then List.replicate b 2 else 4 :: List.replicate (b-2) 2

theorem front_twos (d : Nat) (ds : List Nat) :
    (2 :: 2 :: d :: ds).Perm (d :: 2 :: 2 :: ds) :=
  (List.Perm.cons 2 (List.Perm.swap d 2 ds)).trans (List.Perm.swap d 2 (2 :: ds))

theorem parts_step (v b : Nat) (hv : v ≤ b) (hl : 1 ≤ v) :
    (2 :: 2 :: parts v b).Perm (parts v (b+2)) := by
  by_cases h : v = 1
  · subst v
    exact .refl _
  have sub : b+2-2 = (b-2)+2 := by omega
  by_cases h' : v = 2
  · simp only [parts, if_pos h', sub]
    exact front_twos _ _
  · simp only [parts, if_neg h, if_neg h', sub]
    exact front_twos _ _

theorem wrap_lengths (b : Nat) (s : Blocks) :
    (lengths (wrap b s)).Perm (2 :: 2 :: lengths s) := by
  simp only [lengths, wrap, List.map_cons, List.map_append, List.map_nil]
  apply List.Perm.cons
  exact (List.perm_middle (a := 2) (l₁ := s.map Prod.fst) (l₂ := [])).trans
    (by rw [List.append_nil])

theorem shell_partition (v r : Nat) (hl : 1 ≤ v) (hh : v ≤ 3) :
    (lengths (shell v r)).Perm (parts v (v+2*r)) := by
  induction r with
  | zero =>
    have cases3 : v = 1 ∨ v = 2 ∨ v = 3 := by omega
    rcases cases3 with h | h | h <;> subst v <;> exact .refl _
  | succ r ih =>
    rw [shell, show v + 2*(r+1) = v+2*r+2 by omega]
    exact (wrap_lengths _ _).trans ((List.Perm.cons 2 (.cons 2 ih)).trans
      (parts_step v _ (by omega) hl))

theorem ordinary_partition (m : MinusFirst) (b : Nat) (hb : 2 ≤ b) :
    (lengths (ordinary m b)).Perm (parts (q m b) b) := by
  obtain ⟨hl, hh, h⟩ := valid m b hb
  have a := shell_partition _ ((b-q m b)/2) hl hh
  rw [h] at a
  exact a

/-! The closed form checks the indexing and the order of the negative centres. -/

def positive (b r : Nat) : Blocks :=
  (List.range r).map fun (j : Nat) => (2, (b : Int)-1-2*(j : Int))

def reflect (d : StringData) : StringData := (d.1, -d.2)

theorem positive_step (b r : Nat) :
    positive (b+2) (r+1) = (2, (b : Int)+1) :: positive b r := by
  simp only [positive, List.range_succ_eq_map (n := r), List.map_cons, List.map_map]
  congr 1
  · congr 1
    omega
  · apply List.map_congr_left
    intro i _
    simp only [Function.comp_apply]
    congr 1
    omega

theorem shell_formula (v r : Nat) :
    let ps := positive (v+2*r) r
    shell v r = ps ++ residual v ++ ps.reverse.map reflect := by
  dsimp only
  induction r with
  | zero => simp [shell, positive]
  | succ r ih =>
    rw [shell, show v+2*(r+1) = v+2*r+2 by omega, positive_step, ih]
    simp only [wrap, List.reverse_cons, List.map_append, List.map_cons, List.map_nil,
      reflect, List.cons_append, List.append_assoc]

theorem ordinary_formula (m : MinusFirst) (b : Nat) (hb : 2 ≤ b) :
    let ps := positive b ((b-q m b)/2)
    ordinary m b = ps ++ residual (q m b) ++ ps.reverse.map reflect := by
  have a := shell_formula (q m b) ((b-q m b)/2)
  rw [(valid m b hb).2.2] at a
  exact a

/-! All power ranks, with k = 0 included. -/

theorem sum_permuted {xs ys : List Nat} (h : xs.Perm ys) : xs.sum = ys.sum := by
  induction h with
  | nil => rfl
  | cons x _ ih => rw [List.sum_cons, List.sum_cons, ih]
  | swap x y xs => simp only [List.sum_cons]; omega
  | trans _ _ ih₁ ih₂ => exact ih₁.trans ih₂

theorem rank_permuted {s t : Blocks} (h : (lengths s).Perm (lengths t)) (k : Nat) :
    rankAt s k = rankAt t k :=
  sum_permuted (h.map (fun d => d-k))

theorem rank_zero (s : Blocks) : rankAt s 0 = (lengths s).sum := by
  simp [rankAt]

theorem weights_length (s : Blocks) : (weights s).length = (lengths s).sum := by
  simp only [weights, lengths, List.length_flatMap]
  apply congrArg List.sum
  apply List.map_congr_left
  intro i _
  simp only [line, List.length_map, List.length_range]

theorem evaluation_rank (b k : Nat) :
    rankAt (evaluation 2 b) k = b*(2-k) := by
  unfold rankAt
  rw [evaluation_lengths]
  induction b with
  | zero => simp
  | succ b ih =>
    rw [List.replicate_succ, List.map_cons, List.sum_cons, ih, Nat.succ_mul, Nat.add_comm]

theorem evaluation_size (b : Nat) : (lengths (evaluation 2 b)).sum = 2*b := by
  rw [← rank_zero, evaluation_rank, Nat.sub_zero, Nat.mul_comm]

theorem ordinary_size (m : MinusFirst) (b : Nat) (hb : 2 ≤ b) :
    (lengths (ordinary m b)).sum = 2*b := by
  rw [← weights_length, (ordinary_weights m b hb).length_eq, weights_length, evaluation_size]

theorem parts_size (m : MinusFirst) (b : Nat) (hb : 2 ≤ b) :
    (parts (q m b) b).sum = 2*b :=
  (sum_permuted (ordinary_partition m b hb)).symm.trans (ordinary_size m b hb)

theorem wrap_rank (b k : Nat) (s : Blocks) :
    rankAt (wrap b s) k = (2-k) + ((2-k) + rankAt s k) := by
  unfold rankAt
  rw [sum_permuted ((wrap_lengths b s).map (fun d => d-k))]
  rfl

theorem shell_rank (v r k : Nat) (hl : 1 ≤ v) (hh : v ≤ 3) :
    rankAt (shell v r) k = (2*r)*(2-k) + (v+1-k) + (v-1-k) := by
  induction r with
  | zero =>
    have cases3 : v = 1 ∨ v = 2 ∨ v = 3 := by omega
    rcases cases3 with h | h | h <;> subst v <;>
      simp [shell, rankAt, lengths, residual]
  | succ r ih =>
    rw [shell, wrap_rank, ih, Nat.mul_succ 2 r, Nat.add_mul, Nat.two_mul (2-k)]
    omega

theorem ordinary_rank (m : MinusFirst) (b : Nat) (hb : 2 ≤ b) (k : Nat) :
    let v := q m b
    rankAt (ordinary m b) k = (b-v)*(2-k) + (v+1-k) + (v-1-k) := by
  obtain ⟨hl, hh, h⟩ := valid m b hb
  have a := shell_rank _ ((b-q m b)/2) k hl hh
  rw [show 2*((b-q m b)/2) = b-q m b by omega] at a
  exact a

theorem ordinary_powers (m : MinusFirst) (b : Nat) (hb : 2 ≤ b) :
    let s := ordinary m b
    let v := q m b
    rankAt s 0 = 2*b ∧ rankAt s 1 = b + (v-2) ∧ rankAt s 2 = v-1 ∧
      rankAt s 3 = v-2 ∧ ∀ k, 4 ≤ k → rankAt s k = 0 := by
  obtain ⟨hl, hh, h⟩ := valid m b hb
  dsimp only
  refine ⟨(rank_zero _).trans (ordinary_size m b hb), ?_, ?_, ?_, ?_⟩
  · rw [ordinary_rank m b hb, show 2-1 = (1 : Nat) by rfl, Nat.mul_one]
    omega
  · rw [ordinary_rank m b hb, Nat.sub_self, Nat.mul_zero]
    omega
  · rw [ordinary_rank m b hb, show 2-3 = (0 : Nat) by rfl, Nat.mul_zero]
    omega
  · intro k hk
    rw [ordinary_rank m b hb, show 2-k = 0 by omega, Nat.mul_zero]
    omega

theorem rank_zero_iff (m : MinusFirst) (b : Nat) (hb : 2 ≤ b) (k : Nat) :
    rankAt (ordinary m b) k = 0 ↔ q m b + 1 ≤ k := by
  obtain ⟨hl, hh, h⟩ := valid m b hb
  rw [ordinary_rank m b hb]
  constructor
  · intro hz
    omega
  · intro hk
    rw [show 2-k = 0 by omega, Nat.mul_zero]
    omega

/-! Recover the parity distinction from a single positive-power rank. -/

theorem second_of_profile {s t : Blocks} (hs : 2 ≤ (lengths s).sum)
    (h : profile s = profile t) : rankAt s 2 = rankAt t 2 := by
  have dimension := congrArg List.length h
  simp only [profile, List.length_map, List.length_range] at dimension
  unfold profile at h
  rw [dimension] at h
  apply List.map_inj_left.mp h 2
  rw [List.mem_range]
  omega

theorem second_injective (m n : MinusFirst) (b : Nat) (hb : 2 ≤ b) :
    rankAt (ordinary m b) 2 = rankAt (ordinary n b) 2 ↔ q m b = q n b := by
  have hm := (valid m b hb).1
  have hn := (valid n b hb).1
  rw [(ordinary_powers m b hb).2.2.1, (ordinary_powers n b hb).2.2.1]
  omega

theorem q_parity (b : Nat) : q false b = q true b ↔ b % 2 = 0 := by
  by_cases h : b % 2 = 0 <;> simp [q, h]

theorem ordinary_equal_even (b : Nat) (he : b % 2 = 0) :
    ordinary false b = ordinary true b := by
  unfold ordinary
  rw [(q_parity b).mpr he]

theorem comparison (b : Nat) (hb : 2 ≤ b) :
    let s := ordinary false b
    let t := ordinary true b
    (s.Perm t ↔ b % 2 = 0) ∧
    ((lengths s).Perm (lengths t) ↔ b % 2 = 0) ∧
    (profile s = profile t ↔ b % 2 = 0) ∧
    ((∀ k, rankAt s k = rankAt t k) ↔ b % 2 = 0) ∧
    (rankAt s 2 = rankAt t 2 ↔ b % 2 = 0) := by
  dsimp only
  have h₂ := (second_injective false true b hb).trans (q_parity b)
  have hs : 2 ≤ (lengths (ordinary false b)).sum := by
    rw [ordinary_size false b hb]
    omega
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩, h₂⟩
  · exact fun h => h₂.mp (rank_permuted (h.map Prod.fst) 2)
  · intro he
    rw [ordinary_equal_even b he]
  · exact fun h => h₂.mp (rank_permuted h 2)
  · intro he
    rw [ordinary_equal_even b he]
  · exact fun h => h₂.mp (second_of_profile hs h)
  · intro he
    rw [ordinary_equal_even b he]
  · exact fun h => h₂.mp (h 2)
  · intro he k
    rw [ordinary_equal_even b he]

theorem shell_one (r : Nat) : shell 1 r = evaluation 2 (1+2*r) := by
  induction r with
  | zero => rfl
  | succ r ih =>
    rw [shell, ih, show 1+2*(r+1) = 1+2*r+2 by omega, evaluation_step]

theorem equals_evaluation (m : MinusFirst) (b : Nat) (hb : 2 ≤ b) :
    ordinary m b = evaluation 2 b ↔ m = true ∧ b % 2 = 1 := by
  have a : q m b = 1 ↔ m = true ∧ b % 2 = 1 := by
    cases m <;> by_cases h : b % 2 = 0 <;> simp [q, h] <;> omega
  rw [← a]
  obtain ⟨hl, _, h⟩ := valid m b hb
  constructor
  · intro e
    have sec := (ordinary_powers m b hb).2.2.1
    rw [e, evaluation_rank, Nat.sub_self, Nat.mul_zero] at sec
    omega
  · intro e
    rw [e] at h
    unfold ordinary
    rw [e, shell_one, h]

theorem evaluation_comparison (m : MinusFirst) (b : Nat) (hb : 2 ≤ b) :
    let s := ordinary m b
    let t := evaluation 2 b
    let ok := m = true ∧ b % 2 = 1
    (s.Perm t ↔ ok) ∧ ((lengths s).Perm (lengths t) ↔ ok) ∧
    (profile s = profile t ↔ ok) ∧ ((∀ k, rankAt s k = rankAt t k) ↔ ok) ∧
    (rankAt s 2 = rankAt t 2 ↔ ok) := by
  dsimp only
  have he := (equals_evaluation m b hb).mpr
  have h₂ : rankAt (ordinary m b) 2 = rankAt (evaluation 2 b) 2 → m = true ∧ b % 2 = 1 := by
    rw [(ordinary_powers m b hb).2.2.1, evaluation_rank, Nat.sub_self, Nat.mul_zero]
    cases m <;> by_cases h : b % 2 = 0 <;> simp [q, h] <;> omega
  have hs : 2 ≤ (lengths (ordinary m b)).sum := by
    rw [ordinary_size m b hb]
    omega
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨h₂, ?_⟩⟩
  · exact fun h => h₂ (rank_permuted (h.map Prod.fst) 2)
  · intro h
    rw [he h]
  · exact fun h => h₂ (rank_permuted h 2)
  · intro h
    rw [he h]
  · exact fun h => h₂ (second_of_profile hs h)
  · intro h
    rw [he h]
  · exact fun h => h₂ (h 2)
  · intro h k
    rw [he h]
  · intro h
    rw [he h]

theorem each_power_iff (b : Nat) (hb : 2 ≤ b) (k : Nat) :
    rankAt (ordinary false b) k = rankAt (ordinary true b) k ↔
      b % 2 = 0 ∨ k = 0 ∨ 4 ≤ k := by
  by_cases he : b % 2 = 0
  · rw [ordinary_equal_even b he]
    simp [he]
  obtain ⟨a₀,a₁,a₂,a₃,a₄⟩ := ordinary_powers false b hb
  obtain ⟨c₀,c₁,c₂,c₃,c₄⟩ := ordinary_powers true b hb
  simp [q, he] at a₁ a₂ a₃ c₁ c₂ c₃
  have cases5 : k = 0 ∨ k = 1 ∨ k = 2 ∨ k = 3 ∨ 4 ≤ k := by omega
  rcases cases5 with h | h | h | h | h
  · rw [h, a₀, c₀]
    omega
  · rw [h, a₁, c₁]
    omega
  · rw [h, a₂, c₂]
    omega
  · rw [h, a₃, c₃]
    omega
  · rw [a₄ k h, c₄ k h]
    omega

theorem weights_iff_size (m n : MinusFirst) (b c : Nat) (hb : 2 ≤ b) (hc : 2 ≤ c) :
    (weights (ordinary m b)).Perm (weights (ordinary n c)) ↔ b = c := by
  constructor
  · intro h
    have a := h.length_eq
    rw [weights_length, weights_length, ordinary_size m b hb, ordinary_size n c hc] at a
    omega
  · intro h
    subst c
    exact (ordinary_weights m b hb).trans (ordinary_weights n b hb).symm

theorem each_evaluation_power_iff (m : MinusFirst) (b : Nat) (hb : 2 ≤ b) (k : Nat) :
    rankAt (ordinary m b) k = rankAt (evaluation 2 b) k ↔
      if b % 2 = 0 then k ≠ 2 else m = true ∨ k = 0 ∨ 4 ≤ k := by
  by_cases he : b % 2 = 0
  · rw [if_pos he]
    obtain ⟨h₀,h₁,h₂,h₃,h₄⟩ := ordinary_powers m b hb
    simp [q, he] at h₁ h₂ h₃
    have cases5 : k = 0 ∨ k = 1 ∨ k = 2 ∨ k = 3 ∨ 4 ≤ k := by omega
    rw [evaluation_rank]
    rcases cases5 with h | h | h | h | h
    · rw [h, h₀, Nat.sub_zero, Nat.mul_comm]
      omega
    · rw [h, h₁, show 2-1 = (1 : Nat) by rfl, Nat.mul_one]
      omega
    · rw [h, h₂, Nat.sub_self, Nat.mul_zero]
      omega
    · rw [h, h₃, show 2-3 = (0 : Nat) by rfl, Nat.mul_zero]
      omega
    · rw [h₄ k h, show 2-k = 0 by omega, Nat.mul_zero]
      omega
  · have ho := (equals_evaluation true b hb).mpr ⟨rfl, by omega⟩
    rw [if_neg he, ← ho]
    cases m
    · rw [each_power_iff b hb]
      simp [he]
    · simp

theorem evaluation_profile (b : Nat) :
    profile (evaluation 2 b) =
      (List.range (2*b+1)).map (fun k => b*(2-k)) := by
  unfold profile
  rw [evaluation_size]
  apply List.map_congr_left
  intro k _
  exact evaluation_rank b k

theorem ordinary_profile (m : MinusFirst) (b : Nat) (hb : 2 ≤ b) :
    let v := q m b
    profile (ordinary m b) = (List.range (2*b+1)).map
      (fun k => (b-v)*(2-k) + (v+1-k) + (v-1-k)) := by
  dsimp only [profile]
  rw [ordinary_size m b hb]
  apply List.map_congr_left
  intro k _
  exact ordinary_rank m b hb k

/-! Exact low endpoints and agreement with the imported examples. -/

theorem endpoint_two (m : MinusFirst) :
    ordinary m 2 = [(3,0),(1,0)] ∧
    evaluation 2 2 = [(2,1),(2,-1)] ∧
    profile (ordinary m 2) = [4,2,1,0,0] ∧
    profile (evaluation 2 2) = [4,2,0,0,0] ∧
    (weights (ordinary m 2)).Perm (weights (evaluation 2 2)) :=
  by cases m <;> exact ⟨rfl,rfl,rfl,rfl,same_weights rfl⟩

theorem endpoint_three :
    ordinary false 3 = ordinary3 ∧ ordinary true 3 = evaluation 2 3 ∧
    profile (ordinary false 3) = [6,4,2,1,0,0,0] ∧
    profile (ordinary true 3) = [6,3,0,0,0,0,0] ∧
    (weights (ordinary false 3)).Perm (weights (ordinary true 3)) :=
  ⟨rfl,rfl,rfl,rfl,exponents3.2.2.symm⟩

theorem recover_four (m : MinusFirst) :
    ordinary m 4 = ordinary4 ∧
    profile (ordinary m 4) = [8,4,1,0,0,0,0,0,0] ∧
    (weights (ordinary m 4)).Perm (weights (evaluation 2 4)) :=
  by cases m <;> exact ⟨rfl,rfl,exponents4.2.2.symm⟩

theorem examples_five_six :
    ordinary false 5 = [(2,4),(4,0),(2,0),(2,-4)] ∧
    ordinary true 5 = [(2,4),(2,2),(2,0),(2,-2),(2,-4)] ∧
    ordinary false 6 = [(2,5),(2,3),(3,0),(1,0),(2,-3),(2,-5)] ∧
    ordinary true 6 = ordinary false 6 :=
  ⟨rfl,rfl,rfl,rfl⟩

/-! Exact point multiplicity on the doubled Weil line. -/

def multiplicity (b : Nat) (x : Int) : Nat :=
  if x = (b : Int) ∨ x = -(b : Int) then 1
  else if -(b : Int) < x ∧ x < (b : Int) ∧ x % 2 = (b : Int) % 2 then 2
  else 0

theorem outer_exponents (b : Nat) :
    weights (evaluation 2 (b+2)) =
      [(b : Int)+2, (b : Int)] ++ weights (evaluation 2 b) ++
        [-(b : Int), -(b : Int)-2] := by
  have two (c : Int) : line (2,c) = [c+1,c-1] := by
    change [c+2-1-2*0,c+2-1-2*1] = _
    congr 1
    · omega
    · congr 1
      omega
  rw [evaluation_step]
  simp only [weights, wrap, List.flatMap_cons, List.flatMap_append, List.flatMap_nil,
    List.append_nil, List.append_assoc, two, show (b : Int)+1+1 = (b : Int)+2 by omega,
    show (b : Int)+1-1 = (b : Int) by omega,
    show -((b : Int)+1)+1 = -(b : Int) by omega,
    show -((b : Int)+1)-1 = -(b : Int)-2 by omega]

theorem multiplicity_step (b : Nat) (hb : 1 ≤ b) (x : Int) :
    [(b : Int)+2, (b : Int)].count x + multiplicity b x +
      [-(b : Int), -(b : Int)-2].count x = multiplicity (b+2) x := by
  simp only [List.count_cons, List.count_nil, beq_iff_eq, multiplicity]
  repeat' first | omega | split

theorem evaluation_count (x : Int) :
    ∀ b, 1 ≤ b → (weights (evaluation 2 b)).count x = multiplicity b x
  | 0, h => by omega
  | 1, _ => by
    change [1,-1].count x = _
    simp only [List.count_cons, List.count_nil, beq_iff_eq, multiplicity]
    repeat' first | omega | split
  | 2, _ => by
    change [2,0,0,-2].count x = _
    simp only [List.count_cons, List.count_nil, beq_iff_eq, multiplicity]
    repeat' first | omega | split
  | n+3, _ => by
    rw [outer_exponents (n+1), List.count_append, List.count_append,
      evaluation_count x (n+1) (by omega)]
    exact multiplicity_step (n+1) (by omega) x

theorem ordinary_count (m : MinusFirst) (b : Nat) (hb : 2 ≤ b) (x : Int) :
    (weights (ordinary m b)).count x = multiplicity b x :=
  ((ordinary_weights m b hb).count_eq x).trans (evaluation_count x b (by omega))

end ReductiveReciprocity.UnitaryLengths.AllLengths
