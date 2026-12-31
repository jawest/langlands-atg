# B3: use the matching family before comparing local determinants

**Dependency correction for review.** The [B3 row](https://github.com/jawest/langlands-atg/blob/bc14bdba60a61fcb7cf1a799851028c535addeba/lean/pgl-decorated/DEPENDENCIES.md#L75) lists G-WDdet as necessary to show that the distinguished GL representation attached to a geometric determinant-one parameter has trivial scalar action. It is not needed for that implication. The [G-WDdet row](https://github.com/jawest/langlands-atg/blob/bc14bdba60a61fcb7cf1a799851028c535addeba/lean/pgl-decorated/DEPENDENCIES.md#L164) also needs a different right-hand side at places over $\ell$. This note specifies the actual composition behind [the paper’s B3 argument](PGL-FULL-CLOSURE.md). It is not a build or an upgrade of the completion meter.

## 1. The order matters

Fix a number field, a geometric $\rho$, coefficient identification $\iota$, and an own attachment $P=\pi_\rho$. Write $\psi$ for its isobaric reference family, $\varphi$ for the family of $P$. Do **not** replace $\varphi$ by $\psi$; their monodromy can differ. Use the stated pinned inputs to the four steps below.

| Input | Consequence | Source |
|---|---|---|
| Own attachment, geometric $\rho$, Gs clauses | $\varphi$ itself matches $\rho$ | [Own, lines 119–145](https://github.com/jawest/langlands-atg/blob/bc14bdba60a61fcb7cf1a799851028c535addeba/lean/pgl-decorated/PGLDecorated/Own.lean#L119-L145) |
| Matching, $\det\rho=1$, local and global Frobenius existence | $\det\varphi_v=1$ cofinitely | [CuspCentral](https://github.com/jawest/langlands-atg/blob/bc14bdba60a61fcb7cf1a799851028c535addeba/lean/pgl-decorated/PGLDecorated/CuspCentral.lean#L79-L96) |
| That cofinite test, local central characters, Artin and LLC data, Flath factorisation and uniqueness | $R(z)f-f\in W$ for every idèle $z$ and $f\in V$ | [CapelliSlice](https://github.com/jawest/langlands-atg/blob/bc14bdba60a61fcb7cf1a799851028c535addeba/lean/pgl-decorated/PGLDecorated/CapelliSlice.lean#L525-L541) |
| This scalar action, LLC and the finite part of the family relation | $\det\varphi_v(w)=1$ for **every** finite $v$ and every $w$ | [CentralCharacter](https://github.com/jawest/langlands-atg/blob/bc14bdba60a61fcb7cf1a799851028c535addeba/lean/pgl-decorated/PGLDecorated/CentralCharacter.lean#L224-L233) |

For an implementation the body below is a **proposed composition**, not a checked declaration. Here hOwn is the mirror-level IsOwnRep witness; hρ is geometricity and hdet is the determinant-one assertion. The target is TrivCC P. Use a downstream module importing both Own and CapelliSlice, not a reverse import into Own.

~~~lean
  obtain ⟨ψ, φ, hψ, hm, hPφ, hf⟩ := hOwn
  have hmatch := IsOwnRep.matching hGs hρ hψ hm hf
  have hgood := good_places_WDSL hLD hFr ι ρ hdet hmatch
  exact trivCC_of_det_one_subquotient hA hL hLCC hFact hU P hPφ hgood
~~~

In fact [the upstream own field](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/NonSemisimple/Statement.lean#L40-L46) gives matching immediately for its chosen representative. The first step only transports it to an arbitrary own witness. Once the scalar law is known, pass to the quotient class or find a presentation by scalar-invariant functions as in [the pinned bridge](PGL-PINNED-CENTRAL-BRIDGE.md). Trivial action on $V/W$ does **not** imply pointwise invariance on $V$. This distinction and the actual upstream import checks remain in force.

## 2. Recover the determinant of the given WD object, not just the automorphic family

There is an additional payoff. For **any** $V_v$ satisfying the pinned local WD predicate for $\rho$, the [family condition](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/NonSemisimple/Statement.lean#L40-L41) gives [Semisimplifies and IsoAfter](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/WeilDeligne/Statement.lean#L28-L33). Thus for some invertible $X$ and unipotent $u$,
$$
 \varphi_v(w) X = X\,\iota(V_v(w))\, u^{\deg w}.
$$
Taking determinants and cancelling gives $\det\varphi_v(w)=\iota(\det V_v(w))$, including negative degrees. Here and below only the Weil operators are inside determinants.

**A proof of the unipotent step without Jordan form.** If $N=u-1$ is nilpotent, $I+tN$ over $\mathbf C[t]$ is invertible by a finite geometric sum. Its determinant is a [polynomial unit](https://github.com/leanprover-community/mathlib4/blob/d13f23b723b8a846827a245b89c10fc7d3f11612/Mathlib/Algebra/Polynomial/Degree/Units.lean#L46-L53), hence constant. Evaluate at zero and one. This proof needs neither the commutation condition in Semisimplifies nor a monodromy-rank hypothesis.

Consequently $\det V_v(w)=1$ everywhere when $\det\rho=1$, including $v\mid\ell$. Existence of such $V_v$ is not inferred from a universal quantifier: use [WordsFor.deRham](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/WeilDeligne/Statement.lean#L79-L85) and geometricity. For $\det\rho=\varepsilon_\ell^k$ the [cofinite arithmetic lemma](PGL-CYCLOTOMIC-FROBENIUS.md) and [weighted argument](PGL-ANCHOR-CHARACTER.md) instead give
$$
 \det V_v(w)=q_v^{k\deg w}.
$$
This value is rational, so transporting it back along $\iota$ introduces no choice of topology or complex logarithm.

## 3. Compare to the rank-one WD construction if needed

More generally suppose $\delta=\det\rho$ is **also supplied as geometric** with the required rank-one attachment. Then for any of their local WD objects,
$$
 \det V_v(\rho)(w)=V_v(\delta)(w)_{11}.
$$
Indeed the matching families of $\rho$ and $\delta$ have identical determinant and rank-one Frobenius value at almost every place, by the same polynomial-roots calculation. The two automorphic central characters therefore have ratio one outside a finite set: both are unramified there and agree on a uniformizer by LLC. Apply [the coupled argument, §3B](PGL-PINNED-CENTRAL-BRIDGE.md#3b-the-bad-places-cancel-on-the-inducing-cusps-even-for-a-nonembedded-constituent) with exponents $1,-1$, or use weak approximation on the ratio of the two idèle class characters. This gives equality at every finite place. Apply §2 twice and cancel $\iota$. This is a global argument on the indicated class of inputs, **not** the local tensor-compatibility theorem for arbitrary de Rham representations. The determinant-one argument in §1 needs no geometricity theorem for $\delta$.

## 4. What not to require

* At $v\mid\ell$ the raw restriction of the Galois determinant to the local Weil group need not even be smooth. For $\mathbf Q_\ell(1)$ inertia acts through an infinite group: the $\ell^j$ cyclotomic extensions are totally ramified of unbounded degree (apply Eisenstein after translating the cyclotomic polynomial by one). A smooth Weil character on compact inertia has finite image. Thus the literal raw-restriction formula is not a general target. The rank-one **WD** character is the appropriate comparison.
* Away from $\ell$, [IsRestriction](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/WeilDeligne/Statement.lean#L70-L74) does not ask for a surjection from the global Galois group to the local one. Given the embedding $j$ and a local automorphism $s$, the elements algebraic over $F$ inside the local algebraic closure are exactly $j(\bar F)$: a polynomial over $F$ splits there. This subfield is stable under $s$ and $s^{-1}$. Restrict and conjugate by $j$ to obtain the unique global $g$ with $jg=sj$. This explains the direction even if one chooses the direct local proof.

**Review boundary.** The short composition only targets the central-action part of B3. The dependency list should distinguish that step from comparison of local constructions, descent of function spaces, and independent replay against the heavy pin.
