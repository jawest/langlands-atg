# Sparse trace controls for fixed-prime \(F_4\) comparison

**Review draft, 31 December 2026.** This is a refinement of §7 of the [fixed-prime patching submission](https://github.com/jawest/langlands-atg/blob/ba65ca186102eb0405f42430ae26d2e8d156b415/research/reductive-reciprocity/f4-fixed-prime-patching.md), not an assertion of automorphic occurrence or an end-to-end formalization.

## 1. A much smaller finite set of good primes

Retain exactly the residual seed, strict local deformation conditions, sufficiently large odd coefficient prime \(\ell\), and notation of that submission. In particular \(k=\mathbf F_\ell\), the residual image is the full \(B(k)=\operatorname{Spin}_9(k)\), and \(V=26\) restricts to \(1\oplus9\oplus16\). Let \(R_*\) be the strict special deformation ring, \(\Gamma=\Gamma_{\mathbf Q,\{\ell,q,\infty\}}\), \(K=\ker\bar R\), and \(\Phi(K)=\overline{K^\ell[K,K]}\). Let
\[
d=\dim_k K/\Phi(K).
\]
This number is finite by the finite-ramification elementary-abelian extension bound over the residual field. The coefficient field of the residual seed is stipulated to be the prime field.

**Sparse comparison lemma.** One can choose the good-prime control list \(P_0\) in §7.1 with at most
\[
36(d+1)+d+128d(d+1)
\]
primes, avoiding any prescribed finite set, rather than choosing a representative of every conjugacy class in \(\Gamma/\Phi(\Phi(K))\). Under the same hypotheses as §7.1, the special-fibre quotient imposing the old residual 26 traces at these primes still has square-zero maximal ideal and the same tangent space as the full trace-control quotient. Its invariant ring under the spin involution is \(k\). Consequently the invariant-ring generation and Fitting-ideal descent of §7.2 use this smaller list without requiring minimal rigidity or special-fibre finiteness of the unconstrained deformation ring.

### Proof

The residual Lie algebra splits as \(\mathfrak d_k=\mathfrak b_k\oplus S_k\), with dimensions \(36,16\). The central involution \(z\in B(k)\) acts by \(+1,-1\). In particular the \(S_k\) matrices in \(dV\) have zero diagonal blocks for the \(1,9,16\) decomposition. We use the source's \(H^1(B(k),\mathfrak d_k)=0\); its finite-group proof is a required input, not a global Selmer vanishing assumption.

1. Choose \(g_1,\ldots,g_d\in K\) lifting a basis of \(K/\Phi(K)\). Choose 36 elements \(h_a\in\Gamma\) so that
   \[
   X\longmapsto\big(\operatorname{tr}(dV(X)V(\bar R(h_a)))\big)_a
   \]
   is injective on \(\mathfrak b_k\). Such a choice exists: the span of the residual 26 matrices is the full product of matrix algebras on the three inequivalent absolutely simple summands. The differential on \(\mathfrak b_k\) is faithful (already on the 9 for odd \(\ell\)), so the restriction of these trace functionals spans its dual. Keep the words \(h_a\) and \(g_i h_a\).
2. Choose 256 elements \(t_b\in\Gamma\) whose actions on \(S_k\) span \(\operatorname{End}_k(S_k)\); absolute irreducibility gives this by density for the finite residual group. Keep the words \(g_i\) and
   \[
   g_i t_b g_j t_b^{-1}\qquad(1\le i\le j\le d).
   \]
   The number of selected words is at most the displayed bound.
3. Take one good Frobenius per selected word's conjugacy class in the finite quotient \(\Gamma/\Phi(\Phi(K))\). (Repeated classes can use the same prime.) Chebotarev supplies such primes outside the prescribed excluded set. The comparison quotient \(J\) of \(R_*/\ell\) is defined by setting these prime traces to their old residual values. Set \(\mathfrak n=\mathfrak m_J\). Over \(J/\mathfrak n^3\) the universal representation factors through the indicated finite quotient, since commutators and \(\ell\)-powers at least double the order in the congruence filtration. Thus the selected words have the specified residual traces.
4. Write \(\rho(g_i)=1+dV(X_i)\bmod\mathfrak n^2\), with \(X_i\in\mathfrak d_k\otimes_k\mathfrak n/\mathfrak n^2\), using the 26 in this expression. Subtract the traces at \(g_i h_a,h_a\). The 36 tests kill the \(\mathfrak b_k\) part of every \(X_i\). The coefficients of all \(X_i\) in \(S_k\) span \(\mathfrak n/\mathfrak n^2\): a linear functional killing all of them would give a strict tangent class trivial on \(K/\Phi(K)\), hence on \(K\); inflation-restriction and the finite-group \(H^1\) vanishing kill it globally.
5. Compare the traces at \(g_i t_b g_j t_b^{-1},g_i,g_j,1\) modulo \(\mathfrak n^3\). The last trace is always 26; conjugation invariance handles the second single-factor trace. The result is
   \[
   \operatorname{tr}\big(dV(X_i)dV(\operatorname{Ad}\bar R(t_b) X_j)\big)=0
   \quad\text{in }\mathfrak n^2/\mathfrak n^3 .
   \]
   The trace pairing on \(S_k\) is nondegenerate for the large primes in the seed: it is invariant, and the opposite-root pairing is nonzero (the short-root strings have total trace index 12, up to the sign convention for the opposite vectors). The 256 actions span all endomorphisms. Therefore linear combinations of these tests extract every coefficient product of \(X_i,X_j\). It suffices to take \(i\le j\) because products in the coefficient ring commute. All products of cotangent generators vanish in \(\mathfrak n^2/\mathfrak n^3\). Nakayama gives \(\mathfrak n^2=0\).
6. Conversely every \(z\)-negative tangent class fixes all first-order trace functions, since those functions are invariant under the involution whose differential on that tangent class is minus the identity. Thus \(J\) has exactly the spin tangent space of the original special deformation problem. Because \(\ell\ne2\), averaging and the square-zero conclusion give \(J^{\langle z\rangle}=k\).

**Tangent-adapted variant.** If the finite special Selmer tangent space is available, the bound improves further: take \(d\) to be the size of a list of elements of \(K\) jointly detecting this tangent space by restriction. Such a list of size at most \(h=\dim_k T(R_*/\ell)\) exists, since restriction is injective by \(H^1(B(k),\mathfrak d_k)=0\), and successively testing a nonzero undetected class lowers the dimension of the undetected subspace by at least one. Choose the smaller of this list and a basis of \(K/\Phi(K)\). In step 4 the tangent-class argument then uses detection on the chosen list instead of generation of \(K/\Phi(K)\); by \(z\)-equivariance this detects the positive and negative parts as well. All second-order arguments remain identical. This refinement requires computing or bounding the tangent space, not its vanishing.

This proves the lemma. The complete Nakayama argument from §7.1 now gives generation of \(R_*^{\langle z\rangle}\) over \(O\) by the sparse trace list. Its auxiliary-level version uses the same special fibre after augmentation. No cardinality estimate for the number of conjugacy classes of the potentially enormous second Frattini quotient is necessary. **The Frobenius primes still have to satisfy Chebotarev in that quotient**; the bound is on the count of comparison coordinates, not on the sizes of the primes or the work required to compute the quotient.

## 2. Why this is useful, and what remains open

The §7.2 comparison module uses \(N_r\otimes_{\Lambda_r}R_{*,r}\) modulo the differences between the sparse trace operators and arithmetic trace functions (and one scalar test). This is the right object, rather than commuting the image of the Hecke algebra with augmentation. If \(J\) denotes the quotient just computed, the residual comparison module has dimension at most \(n\dim_k J\), via the filtration of the rank-\(n\) compact residual space by its commuting scalar generalized eigenspaces. The square-zero proof gives \(\dim_k J=1+h_S\). Completeness gives finiteness over the group ring because the base-ideal and deformation maximal-ideal topologies on this module are equivalent: a power of the latter annihilates its finite-length residual quotient. Its zeroth Fitting ideal commutes with augmentation.

If the base comparison has finite length \(m\) over \(O\), then \(\operatorname{Fitt}_0^O(D_0)=(\ell^m)\). A successful primitive \(\ell^j\)-character annihilates the evaluated Fitting ideal, so every polynomial representative of every generator is divisible by \(\Phi_{\ell^j}(U)\). Distinct successful orders supply distinct monic factors, even though their reductions coincide. Since each evaluates to \(\ell\) at \(U=1\), \(b\) successful orders imply \(m\ge b\). Thus unboundedly many orders defeat every finite-length obstruction, and the finite base comparison list allows a single separating scalar test. This does **not** produce the successful orders.

The trace-control argument uses the residual symmetric-pair decomposition in an essential way: a trace detects the positive part linearly but detects the negative part through products of two first-order terms. It is not sufficient merely to ask that the characteristic polynomials of individual Frobenius elements resemble a spin seed. Nor is a comparison at a single primitive character of arbitrarily large conductor enough, as the submission's cyclotomic counterexample shows.

## 3. Source and proof-review boundaries

* [Booher–Levin, Theorem A and Remark 1.1.8](https://arxiv.org/pdf/2010.02328) justify the crystalline smoothness argument only with a nonempty crystalline lift and the indicated regular Fontaine–Laffaille type and simply-connected derived hypothesis; the seed supplies nonemptiness. This is not a theorem producing new global lifts.
* [Bellovin–Gee, Proposition 4.2.6](https://arxiv.org/pdf/1708.04885) supplies the odd, regular, nonempty-local-component dimension lower bound, not flatness of the global ring. A dimension-one purely vertical ring is a real obstruction.
* [Whitmore, Proposition 5.9 and Corollary 5.14](https://arxiv.org/pdf/2205.05062) concern the local diamond/torus localization; they do not attach \(F_4\)-valued Galois representations to these compact Hecke modules. The rank-one and integral crossing premises in §3 still need their previous seed and ordinary stabilization inputs.
* The pinned [AdicReciprocity](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L23713-L23730), [Ramanujan](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L23632), and [strong local comparison](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/WeilDeligne/Statement.lean#L117-L125) can constrain or attach a GL companion **after** an actual characteristic-zero geometric arithmetic point has been produced. They do not prove the auxiliary comparison hypothesis.

The next proof gate is a positive mechanism furnishing the sparse simultaneous comparisons, or the corresponding Fitting divisibility, at multiple distinct diamond orders. It is not enough to show compact and arithmetic points exist separately. The global arithmetic and compact Hecke matrices have not been computed here. This review is a paper-level refinement, awaiting independent review; it gives no new full-case or Lean checkpoint.
