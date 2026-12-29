# Reciprocal cubic criterion for the split G₂ torus

[The Lean proof](ReductiveReciprocity/G2Cubic.lean) works in
`ReductiveReciprocity.G2Cubic`. Let K be an algebraically closed field
of characteristic zero, Q(U) = U³ − aU² + bU − c, and t(z) = z + z⁻¹.

`torus_iff` proves that a² = 2b + c + 4 is equivalent to the existence of
nonzero x and y for which t(x), t(y), t(xy) have exactly the three Viète
coefficients a,b,c. The identity `vieta_factor` gives the polynomial
factorization of Q, including multiplicities. No roots are supplied as inputs.

The proof finds one cubic root and solves a quadratic for the other two.
For ordered roots u,v,w the criterion becomes u² + v² + w² = uvw + 4.
Lift u and v to traces of nonzero x and y. Then `third_factor` gives

    (w − t(xy))(w − t(x/y)) = u² + v² + w² − uvw − 4.

If the second factor vanishes, invert y. This proves `recover` for the
given ordering even if roots coincide. No root differences are inverted.

`reciprocal_factor` explicitly splits the degree-seven polynomial
(T−1)T³Q(T+T⁻¹) as T−1 times (T−z)(T−z⁻¹) for z = x,y,xy.
The code clears Laurent powers before defining the polynomial.
These are field and polynomial statements. They do not identify a global
G₂ subgroup or prove descent or compatibility of monodromy.

## Replay

Use Lean v4.19.0 and Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b
from the committed pins. Run from this directory.

```sh
lake build ReductiveReciprocity.G2Cubic
lake env lean TestG2Cubic.lean
```

[Tests](TestG2Cubic.lean) cover (U−2)³ giving (T−1)⁷, traces 2,−2,−2,
the inverse branch for lifts 2 and 3, the triple root −1 and the excluded
triple zero. All twelve theorems have transitive axiom audits.
