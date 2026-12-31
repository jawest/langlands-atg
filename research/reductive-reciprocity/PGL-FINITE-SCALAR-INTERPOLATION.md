# PGL: finite scalar translations already determine the full centre

**Implementation note for G-arch. Paper proof, not compiled Lean.** This is a shortcut after the [ninth Capelli pass](https://github.com/jawest/langlands-atg/blob/ff19c76272f1dfeb4b68ba83fed0e5913916497a/research/reductive-reciprocity/PGL-DECORATED-LEAN.md). No new ODE, derivative of an intertwiner, continuity of a quotient map, or Flath uniqueness is needed to transport the central character. The Capelli work is essential: it gives finite-dimensionality of each archimedean scalar orbit **before taking the quotient**.

## Simultaneous interpolation

Let $P_i=(W_i\subset V_i)$ be any finite list of [pinned automorphic records](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Functoriality/Statements/Statements/AutomorphicRepresentations/Defs.lean#L35-L63) over the same number field, and choose $f_i\in V_i$. Write $R(z)$ for right translation by the scalar matrix of the appropriate rank. For **each** idèle $z$ there are finitely many finite idèles $b_j$ and complex numbers $c_j$ such that

$$
\sum_j c_j=1,\qquad R(z)f_i=\sum_j c_j R(1,b_j)f_i\quad\text{for all }i.
$$

These are exact identities of functions, with a single choice of coefficients for the whole list. The interpolation may depend on the vectors and on $z$. It does not assert equality with one finite translation or a common finite sum for an entire infinite-dimensional representation.

**Proof.** Fix the finite coordinate $z_f$ and write $h_i=R(1,z_f)f_i\in V_i$. Consider
$$
m\longmapsto \Psi(m)=(1,(R(m,1)h_i)_i)
$$
on the units of the mixed archimedean space. It is continuous in the product topology by the pinned smoothness condition, coordinate by coordinate. Its values lie in
$$
E=\mathbf C\times\prod_i \mathrm{archSpan}(h_i),
$$
which is finite-dimensional by the Capelli pass. Let $D$ be the algebraic span of $\Psi(a_\infty)$ for $a\in F^\times$. As $D\subseteq E$, it too is finite-dimensional and therefore closed in the ambient Hausdorff product of function spaces. Weak approximation and openness of the units give $\Psi(z_\infty)\in D$.

For a principal $a$, commutation of scalars and rational invariance give
$$
R(a_\infty,1)h_i
=R(1,a_f^{-1}z_f)R(a_\infty,a_f)f_i
=R(1,a_f^{-1}z_f)f_i .
$$
Read off the coefficients from a span expression, using the leading 1 for their sum. In particular the $b_j$ may all be taken of the form $a_{j,f}^{-1}z_f$. No closure of the entire finite-adelic orbit or of $W_i$ has been used.

## Consequences at the pin

1. Both $V$ and $W$ are stable under all scalar idèles, since they are stable under finite translations. For $w\in W$ use $W\subset V$ to obtain its finite-dimensional orbit.
2. **FinTrivCC iff TrivCC.** For $f\in V$, sum the relations $R(1,b_j)f-f\in W$ with weights $c_j$. The reverse direction is restriction. This gives the shortest proof of the trivial-character transport through the already proved `FinTrivCC.of_isoTo`.
3. **Every central scalar action transports.** Suppose $T$ witnesses the pinned isomorphism from $V/W$ to $V'/W'$. Given $g\in V'$, choose $f\in V$ with $Tf-g\in W'$. For each finite idèle $b$, finite intertwining and stability of $W'$ give
$$
T R(1,b) f - R(1,b)g\in W'.
$$
Use simultaneous interpolation on $(f,g)$ and linearity to obtain $TR(z)f-R(z)g\in W'$. If $R(z)f-\alpha f\in W$ for all $f\in V$, then
$$
R(z)g-\alpha g
= T(R(z)f-\alpha f) - (TR(z)f-R(z)g) + \alpha(Tf-g)
\in W'.
$$
This works for each $z,\alpha$ separately, so it transports `CentralBy P Ω` for an arbitrary prescribed function $\Omega$, not only unitary characters. It also transports witness-by-witness the central scalar clauses in the pinned unitarity and exponent predicates. It **does not construct** the nonzero-weight central character from finite determinant data.
4. The same argument applies to any linear relation on a finite tuple preserved under simultaneous finite scalars. In particular the archimedean scalar action on the pinned quotient is determined even by an intertwiner not known to commute with Lie derivatives.

## Smallest implementation path

There is no need to formalize arbitrary tuples or extract span coefficients for G-arch. Use the two-vector argument with a **closed intersection**, in the same ambient function types as [SubquotientCentral.lean](https://github.com/jawest/langlands-atg/blob/ff19c76272f1dfeb4b68ba83fed0e5913916497a/lean/pgl-decorated/PGLDecorated/SubquotientCentral.lean).

* Start after [CapelliSlice.lean](https://github.com/jawest/langlands-atg/blob/ff19c76272f1dfeb4b68ba83fed0e5913916497a/lean/pgl-decorated/PGLDecorated/CapelliSlice.lean). For the two finite translates $h,h'$ obtain `archSpan_finiteDimensional` twice.
* Form the submodule $D_T=\{(u,v):Tu-v\in W'\}$ by taking the linear preimage of $W'$. Intersect with $\mathrm{archSpan}(h)\times\mathrm{archSpan}(h')$. Only this intersection needs to be closed. Do **not** apply continuity to $T$ on the full function space.
* Use [CuspCentral.lean](https://github.com/jawest/langlands-atg/blob/ff19c76272f1dfeb4b68ba83fed0e5913916497a/lean/pgl-decorated/PGLDecorated/CuspCentral.lean): `arch_continuous` for both functions, `weakApproximation` with the empty finite set projected by the first coordinate, and `isOpen_isUnit_mixed`. The principal-point calculation above is the existing calculation with no local correction. The pair map into the ambient product is continuous on the unit locus. Conclude by closure of the intersection.
* The preimage witness and difference modulo $W'$ are already used in [CentralCharacter.lean](https://github.com/jawest/langlands-atg/blob/ff19c76272f1dfeb4b68ba83fed0e5913916497a/lean/pgl-decorated/PGLDecorated/CentralCharacter.lean#L251). Invoke the isomorphism's $W$ clause on $R(z)f-\alpha f\in W\subset V$. This last inclusion is why one need not prove full scalar stability separately for the transport theorem.
* For weight zero alone use the one-vector map $m\mapsto R(m,1)h-f$ into the intersection of $W$ with $\mathrm{archSpan}(h)+\mathbf C f$. This avoids pairs, $T$, and all character corrections.

**Regression checks.** Include a nonclosed $W$, a nontrivial scalar character, and a logarithmic Jordan action before taking the quotient. A proof silently replacing the affine combination by one translate fails already for $F=\mathbf Q$: on the two functions $1$ and $\log|\det|_{\mathbf A}$ at rank one, the archimedean translation of modulus $\sqrt 2$ cannot equal a finite idèle translation, whose modulus is rational. These functions illustrate the interpolation lemma in a scalar-stable space; no irreducibility of their span is claimed. Neither the integrated upstream build nor the downstream case meter is affected by this note.
