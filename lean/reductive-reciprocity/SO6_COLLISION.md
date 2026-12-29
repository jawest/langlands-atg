# Split SO₆ all-place collision: finite group certificate

[Lean module](ReductiveReciprocity/SO6Collision.lean) · [Regression tests and axiom audit](TestSO6Collision.lean) · [Proof note](../../research/reductive-reciprocity/SO6-ALL-PLACE-COLLISION.md)

This is a finite certificate for the order-256 group $\Gamma = (\mathbb{Z}/4\mathbb{Z})^3 \rtimes V_4$ and its monomial representation $\tilde\rho : \Gamma \to \mathrm{SL}_4(\mathbb{Z}[i])$ used in the [split $\mathrm{SO}_6$ all-place collision note](../../research/reductive-reciprocity/SO6-ALL-PLACE-COLLISION.md).

## Pinned environment and replay

Lean `v4.19.0`, Mathlib `c44e0c8ee63ca166450922a373c7409c5d26b00b` (existing `lean-toolchain` and `lake-manifest.json`, unchanged).
Run from `lean/reductive-reciprocity` with pinned dependencies installed:

```sh
lake build ReductiveReciprocity.SO6Collision
lake env lean TestSO6Collision.lean
```

## What Lean proves

Coefficients are exact Gaussian integers `ZI := GaussianInt` ($\mathbb{Z}[i]$) with no floating point and no division.

* **Group enumeration and homomorphism:** `allGamma` lists all 256 elements of $\Gamma = (\mathbb{Z}/4\mathbb{Z})^3 \rtimes V_4$; `card_allGamma`, `nodup_allGamma`, and `mem_allGamma` certify that `allGamma` is a duplicate-free enumeration of the entire type `Gamma`. `rep_one`, `rep_mul`, `rep_det_one`, and `rep_unitary` prove that `rep : Gamma → Mat4` is a unitary, determinant-one group homomorphism into $\mathrm{SL}_4(\mathbb{Z}[i])$, so entrywise conjugation `repDual g := matConj (rep g)` equals the contragredient `(rep g)⁻¹ᵀ`. `rep_irred_norm` certifies $\sum_{g \in \Gamma} |\operatorname{tr}(\tilde\rho(g))|^2 = 256 = |\Gamma|$.
* **Exact characteristic polynomial:** `charpolyDet M` computes the direct $4 \times 4$ polynomial determinant $\det(X I_4 - M) \in \mathbb{Z}[i][X]$. `charpolyDet_eq_charpoly` proves it equals the principal-minor expansion `charpoly M` for every $4 \times 4$ matrix `M` over $\mathbb{Z}[i]$.
* **Local $\pm$ comparison on all 256 elements:** `local_charpoly_sign` certifies that for every $g \in \Gamma$,
  $$\det(X I_4 - \tilde\rho^\vee(g)) = \det(X I_4 - \tilde\rho(g)) \quad\text{or}\quad \det(X I_4 - \tilde\rho^\vee(g)) = \det(X I_4 + \tilde\rho(g)).$$
* **Regression counts:** `sign_counts` certifies that among the 256 elements of $\Gamma$, exactly **26** match $+$ only, **26** match $-$ only, and **204** match both $\pm$ ($26 + 26 + 204 = 256$).
* **Global twist obstruction:** On the three test elements `a1 = ((1,1,0), 0)`, `a2 = ((1,0,1), 0)`, `a3 = ((0,1,1), 0)` and `z222 = ((2,2,2), 0)`, `test_sum` proves `mulG (mulG a1 a2) a3 = z222`, `test_traces` certifies $\operatorname{tr}\tilde\rho(a_k) = 2i$ and $\operatorname{tr}\tilde\rho(z_{222}) = -4$, and `test_dual_traces` certifies $\operatorname{tr}\tilde\rho^\vee(a_k) = -2i$ and $\operatorname{tr}\tilde\rho^\vee(z_{222}) = -4$. `no_global_twist` deduces that for **any** commutative ring $R$ with $1 \neq 0$ and $2$ a non-zero-divisor (in particular any field of characteristic $\neq 2$, such as $\mathbb{C}$ or $\overline{\mathbb{Q}}_\ell$) and any ring homomorphism $\varphi : \mathbb{Z}[i] \to R$, no multiplicative map $\psi : \Gamma \to R$ satisfies $\varphi(\operatorname{tr}\tilde\rho^\vee(g)) = \psi(g)\,\varphi(\operatorname{tr}\tilde\rho(g))$ for all $g \in \Gamma$.

## Separation from external mathematics

This Lean module proves **only** the finite group and exact matrix-algebraic facts listed above. The number-field realization of $\Gamma$ (Shafarevich's theorem, weak approximation, and Krasner's lemma), the automorphic construction and base-change descent (Arthur–Clozel, Jacquet–Shalika, Shalika), the $\mathrm{GSO}_6$/$\mathrm{SO}_6$ restriction and multiplicity formula (Labesse–Schwermer), and the comparison with Arthur's even-orthogonal classification remain external paper proofs in [`SO6-ALL-PLACE-COLLISION.md`](../../research/reductive-reciprocity/SO6-ALL-PLACE-COLLISION.md).

## Smoke tests and axiom audit

The pinned build (`lake build ReductiveReciprocity.SO6Collision`) and all 12 targeted smoke tests and regressions in `TestSO6Collision.lean` (including concrete checks on `a1`, `z222`, the three sign classes, the `26 / 26 / 204` split, and instantiation of `no_global_twist` over $\mathbb{Z}[i]$) passed with exit code `0`.

`TestSO6Collision.lean` audits 15 declarations via `#print axioms`:
* `card_allGamma`, `nodup_allGamma`, `rep_one`, `charpolyDet_eq_charpoly`, `sign_counts`, `rep_irred_norm`, `test_sum`, `test_traces`, `test_dual_traces`, `no_global_twist`: `[propext, Quot.sound]`.
* `mem_allGamma`, `rep_mul`, `rep_det_one`, `rep_unitary`, `local_charpoly_sign`: `[propext, Classical.choice, Quot.sound]`.

An independent pinned replay additionally audited all 30 named public theorems: 4 used only `propext`, 19 used `propext` and `Quot.sound`, and 7 used `propext`, `Classical.choice`, and `Quot.sound`. The build, 12 regression examples, and audit each exited successfully. No `sorryAx` or `Lean.ofReduceBool` appeared in those transitive axiom closures. The two replayed source blobs are unchanged.
