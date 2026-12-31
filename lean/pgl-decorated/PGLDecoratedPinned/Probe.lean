import Results.AllFields.WeilDeligne.Statement
import PGLDecorated.Mirror

/-!
# Smallest real-import probe

This imports exactly one heavy pinned module, `Results.AllFields.WeilDeligne.Statement`
(67,869-module gln closure). That is the module declaring `Place.IsLocalGaloisReading`,
`Place.IsFontaine` and `Place.IsWeilDeligneAt`. The probe checks against the **real** upstream
declarations that:
1. the definitional route of `ae63b9d` fails (`fail_if_success exact Iff.rfl`);
2. the fieldwise reading equivalence holds.

Run: `lake build PGLDecoratedPinned.Probe` (see `BUILD.md`).
-/

set_option autoImplicit false

open MainClauses.ArithmeticGeometry
open LocalCorrespondence (LF)

namespace PGLDecorated.Probe

variable {x : LF} {ℓ r : ℕ} [Fact ℓ.Prime] (R : Gal(x.Kb/x.K) →* GL (Fin r) (PadicAlgCl ℓ))
  (b : x.Kb ≃+* PadicAlgCl ℓ) (K : PadicHodge.PadicCoeffField ℓ) (R' : PadicHodge.Γ ℓ → GL (Fin r) (PadicAlgCl ℓ))

example : Place.IsLocalGaloisReading R b K R' ↔ Mirror.Place.IsLocalGaloisReading R b K R' := by
  fail_if_success exact Iff.rfl
  exact ⟨fun h => ⟨h.continuous, h.range, h.eq⟩, fun h => ⟨h.continuous, h.range, h.eq⟩⟩

end PGLDecorated.Probe
