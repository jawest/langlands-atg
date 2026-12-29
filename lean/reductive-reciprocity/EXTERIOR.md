# The multiplier in the exterior square

[Exterior.lean](ReductiveReciprocity/Exterior.lean) uses Mathlib's exterior power
and its universal alternating map. All declarations are in `ReductiveReciprocity`.

For an alternating bilinear form B, `contraction_apply` gives
c(x ∧ y) = B(x,y). If B(gx,gy) = μ B(x,y), then `contraction_map` gives
c((Λ²g)z) = μ c(z) for every z. The scalar target is the one-dimensional
multiplier line. The statements are pointwise, so the law applies to every
element of an acting group. `contraction_kernel_map` gives stability of the
kernel. For nondegenerate B on a nonzero space, `contraction_surjective`
and `contraction_ne_zero` hold over any field, even in infinite dimension.

## Canonical section

For a finite basis e, let d be the left B-dual basis, so B(dᵢ,eⱼ) = δᵢⱼ.
The bivector Ω = ∑ᵢ dᵢ ∧ eᵢ contracts to the dimension n.
The order of the factors fixes the sign.

`bivector_map` proves (Λ²g)Ω = μ Ω with independent bases on the two sides.
It expands g dᵢ in the target dual basis, interchanges the two finite sums
and reconstructs each target vector by applying g to its inverse image.
The identity action gives `bivector_independent`.

In nonzero finite dimension over a characteristic-zero field, define
s(t) = t n⁻¹ Ω. Then `multiplierSection_map` gives (Λ²g)s(t) = s(μt),
and `contraction_section` gives c(s(t)) = t. The section is injective and
`multiplier_complement` proves that its image and ker c are complementary.
The decomposition is z = (z − s(c(z))) + s(c(z)).

This proves a linear-algebra summand. It makes no claim about automorphic
transfer, analytic poles, descent or the construction of a Weil–Deligne functor.

## Replay

Use Lean v4.19.0 and the committed Mathlib pin
`c44e0c8ee63ca166450922a373c7409c5d26b00b`. From this directory run

```sh
lake build
lake env lean Test.lean
```

For a fresh cache the optional cache command in [COMPARISON.md](COMPARISON.md)
can also include Mathlib.LinearAlgebra.ExteriorPower.Basic and Mathlib.Tactic.FinCases.
The regression tests evaluate the determinant form on the standard wedge and
check that the coordinate swap has multiplier −1 on the split line.
The 17 new public declarations and 13 earlier declarations are individually
audited in Test.lean. Their axiom lists contain only propext, Classical.choice
and Quot.sound.
