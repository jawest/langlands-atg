/-
Regression tests for the verified core.  Every check is a kernel-evaluated
`decide` on the executable deciders, which `admissibleB_iff` and
`decodeB_iff` identify with the mathematical predicates; no `native_decide`.

1. Dossier examples (INNER-GL-FULL-CLOSURE.md §§2, 6; referee §4.4).
2. Exhaustive cross-check of `admissibleB` against brute-force enumeration
   of nonnegative quotients (all windows in {0,1,2}^N, 1 ≤ N ≤ 5, K ≤ min(3,N)).
3. Exhaustive cross-check of `decodeB` against brute-force enumeration of
   centered decompositions (all 243 windows in {0,1,2}^5 from exponent -2,
   K ≤ 3, seven integral and half-integral centers: 5,103 cases),
   the Lean analogue of `checks/check_inner_gl_centered.js`.
-/
import InnerGLCore

namespace InnerGL.Test

open InnerGL

/-! ### 1. Dossier examples -/

-- I4: R = ⊕_{i<4} ε^i over D ramified at {p,q}, K = 2: Q = 1 + T².
example : admissibleB 2 [1, 1, 1, 1] = true := by decide
example : quotientList 2 [1, 1, 1, 1] = [1, 0, 1] := by decide
-- I2: an elliptic curve with good reduction at a ramified prime: K = 2, M = 1 fails (1).
example : admissibleB 2 [1] = false := by decide
-- Overlapping strings need no grouping: 1 + 2T + T² = (1+T)(1+T).
example : admissibleB 2 [1, 2, 1] = true := by decide
example : quotientList 2 [1, 2, 1] = [1, 1] := by decide
-- Nonnegative rejection: 1 + T + T² = (1+T)(1 + 0T) + T² has no nonnegative quotient.
example : admissibleB 2 [1, 1, 1] = false := by decide
-- Formal quotient exists but is negative: 1 + T - ... (here M = 1 + T³ with K = 2).
example : admissibleB 2 [1, 0, 0, 1] = false := by decide
-- Discrete datum T^j B_{hK} with h = 2, K = 3: starts spaced by K.
example : quotientList 3 [1, 1, 1, 1, 1, 1] = [1, 0, 0, 1] := by decide

-- Centered decoder, integral center 0 (c2 = 0), window starting at -1.
example : decodeB 1 0 (-1) [1, 1, 1] = true := by decide
example : decodeBlocks 0 (-1) [1, 1, 1] = [(3, 1)] := by decide
example : decodeBlocks 0 (-1) [1, 2, 1] = [(1, 1), (3, 1)] := by decide
-- Asymmetry is rejected.
example : decodeB 1 0 (-1) [1, 2, 2] = false := by decide
-- Negative successive difference is rejected (multiplicity increases outward).
example : decodeB 1 0 (-1) [2, 1, 2] = false := by decide
-- Length not divisible by K is rejected (L = 3, K = 2).
example : decodeB 2 0 (-1) [1, 1, 1] = false := by decide
-- Half-integral center 1/2 (c2 = 1): a length-2 block is compatible with K = 2.
example : decodeB 2 1 0 [1, 1] = true := by decide
example : decodeBlocks 1 0 [1, 1] = [(2, 1)] := by decide

/-! ### 2. Division versus brute force -/

/-- `B_K · q` as a list of length `q.length + K - 1`. -/
def convB (K : ℕ) (q : List ℤ) : List ℤ :=
  (List.range (q.length + K - 1)).map fun j =>
    ((List.range K).map fun i => if i ≤ j then q.getD (j - i) 0 else 0).sum

/-- All lists of length `n` with entries in `{0, …, b}`. -/
def vecs (b : ℕ) : ℕ → List (List ℤ)
  | 0 => [[]]
  | n + 1 => (vecs b n).flatMap fun v => (List.range (b + 1)).map fun x => (x : ℤ) :: v

/-- Brute force: some nonnegative quotient with entries ≤ 2 reproduces `m`. -/
def bruteDiv (K : ℕ) (m : List ℤ) : Bool :=
  (vecs 2 (m.length + 1 - K)).any fun q => convB K q == m

theorem division_regression :
    ((List.range 5).map (· + 1)).all (fun N => ([1, 2, 3] : List ℕ).all fun K =>
      (vecs 2 N).all fun m => K ≤ N → admissibleB K m == bruteDiv K m) = true := by
  decide +kernel

/-! ### 3. Centered decoder versus brute force -/

/-- Brute force: try every multiplicity in `{0,1,2}` for every centered
length that fits in the window, with `K ∣ L`. -/
def bruteCentered (K : ℕ) (c2 lo : ℤ) (m : List ℤ) : Bool :=
  let N := m.length
  let cands := (List.range (2 * N + 2)).filter fun L =>
    decide (Good c2 L) && decide (K ∣ L) && decide (lo ≤ lEnd c2 L) &&
      decide (lEnd c2 L + L ≤ lo + N)
  let rec go : List ℕ → List ℤ → Bool
    | [], acc => acc == m
    | L :: Ls, acc => ([0, 1, 2] : List ℤ).any fun c =>
        go Ls ((List.range N).map fun i =>
          acc.getD i 0 + c * (if lEnd c2 L ≤ lo + i ∧ lo + i < lEnd c2 L + L then 1 else 0))
  go cands ((List.range N).map fun _ => 0)

theorem centered_regression :
    ([1, 2, 3] : List ℕ).all (fun K => ([-3, -2, -1, 0, 1, 2, 3] : List ℤ).all fun c2 =>
      (vecs 2 5).all fun m => decodeB K c2 (-2) m == bruteCentered K c2 (-2) m) = true := by
  decide +kernel

end InnerGL.Test
