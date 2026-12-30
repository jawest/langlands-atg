# Principal residual Coxeter criterion in G₂, F₄ and E₈

**Scope.** This is an arithmetic recognition and construction result, not an automorphic occurrence theorem. It extends the first case of the [four-form Coxeter density argument](https://github.com/jawest/langlands-atg/blob/2e56f7aee18cf99313a608626713b26be4d7a44e/research/reductive-reciprocity/f4-coxeter-level-raising.md#6-a-degree-26-density-theorem-allowing-auxiliary-ramification) to a single principal modular seed and two further types. No upper bound on auxiliary ramification, regularity assumption on the interpolated representation, or irreducibility assumption is needed. No Lean verification.

## 1. Uniform conditional recognition theorem

Write \(D\) for the split simple group of one of the three indicated types, \(V\) for its smallest nontrivial representation, \(r=\operatorname{rank} D\), and \(h\) for the Coxeter number.

| \(D\) | \(r\) | \(h\) | \(\dim V\) | \(\Phi_h(X)\) |
|---|---:|---:|---:|---|
| G₂ | 2 | 6 | 7 | \(X^2-X+1\) |
| F₄ | 4 | 12 | 26 | \(X^4-X^2+1\) |
| E₈ | 8 | 30 | 248 | \(X^8+X^7-X^5-X^4-X^3+X+1\) |

All three groups are centre-free, have no diagram automorphism, and \(\varphi(h)=r\). In each case every element of \(D\) has eigenvalue one in \(V\) (a zero weight). The two quasi-minuscule representations have the six or twenty-four short-root weights and respectively one or two zero weights; the E₈ adjoint has the 240 roots and eight zero weights.

Let \(\ell\) be sufficiently large in terms of the type, with \(\ell\equiv1\bmod 2h\). Let \(a\in\mathbf F_\ell^\times\) have order \(h\). Suppose \(\bar r:\Gamma_{\mathbf Q}\to\mathrm{GL}_2(\mathbf F_\ell)\) has image containing \(\mathrm{SL}_2(\mathbf F_\ell)\), and that at a prime \(q\ne\ell\), it is unramified, with \(q=a\bmod\ell\) and principal projective Frobenius in \(\mathrm{PSL}_2(\mathbf F_\ell)\). Denote by \(\bar R_0=V\circ\iota_{\rm pr}\circ\mathbb P\bar r\) its principal residual companion. The principal homomorphism \(\iota_{\rm pr}:\mathrm{PGL}_2\to D\) is obtained by killing the central sign in the principal \(\mathrm{SL}_2\), and is faithful in sufficiently large characteristic.

**Theorem.** Let \(R:\Gamma_{\mathbf Q}\to\mathrm{GL}_{\dim V}(E)\) be continuous, semisimple, over a finite extension \(E/\mathbf Q_\ell\), unramified outside a finite set. Assume:

1. The semisimplified reduction of a stable lattice of \(R\) is isomorphic to \(\bar R_0\) after extending residue coefficients.
2. The characteristic polynomials of \(R\) at a Chebotarev-dense set of good Frobenius classes lie in the polynomial image of \(V(D)\) (in particular, cofinite good-place comparison suffices).
3. At \(q\), inertia has an element with nonidentity semisimple part.

Then the algebraic monodromy group of \(R\) is conjugate over \(\overline E\) to \(V(D)\).

This statement permits arbitrarily many auxiliary ramified primes, and its conclusion includes connectedness. It is useful for a hypothetical GL interpolation of the exceptional compact Hecke system: the required local inertia is enough to force full monodromy even if the residual source has rank one.

### Proof

Let \(M\) be the algebraic monodromy group, \(H=M^\circ\), and \(\Gamma\) the compact Galois image. Semisimplicity makes \(M\) reductive in characteristic zero (every unipotent radical in the identity component acts trivially on every irreducible constituent). We work over \(\overline E\).

**Rank bound.** The image of the maximal torus of \(D\) under its ordered weights is a closed subtorus in \((\mathbf G_m)^{\dim V}\). The quotient by coordinate permutation is finite. Thus its polynomial image is closed among polynomials with invertible constant term, and it equals the polynomial image of \(D\) by Jordan decomposition. Condition 2 and Chebotarev imply the polynomial image of \(M\) is contained there. Diagonalizing a faithful maximal torus of \(H\) now places its ordered image inside a finite union of coordinate permutations of the fixed torus of \(D\), so \(\operatorname{rank}H\le r\).

**Control of disconnected components.** Reduction followed by semisimplification gives a surjection
\[
\Gamma\longrightarrow B:=\operatorname{im}\bar R_0
\]
with pro-\(\ell\) kernel \(U\): choose a composition flag of the actual residual representation, on whose diagonal the kernel acts trivially, so its residual image is unitriangular. The congruence kernel is pro-\(\ell\) as well. Let \(A\subset B\) be the image of \(\mathrm{PSL}_2(\mathbf F_\ell)\). It is simple and perfect, and \(B\) embeds in \(\mathrm{PGL}_2(\mathbf F_\ell)\). The principal residual representation is faithful; its usual small highest-weight summands are semisimple for large \(\ell\).

The finite component group \(M/H\) has an abelian normal subgroup of index at most the characteristic-zero Jordan bound \(J(\dim V)\). To see the applicability of Jordan's theorem, choose a maximal torus \(T_H\) of \(H\). Its normalizer in \(M\) meets every component, and its quotient by the torus is finite. A finite subgroup maps onto that latter quotient: the extension cocycle in torus points is killed in cohomology by the order of the quotient. Take roots of the correcting cochain in the algebraically closed torus to make the cocycle torsion-valued; adjoining the finite invariant subgroup of torsion points to the adjusted representatives gives a finite subgroup. Apply [Jordan's theorem](https://ora.ox.ac.uk/objects/uuid%3Ae1afc89d-0fed-4be7-a361-fb53f4698959) to its faithful linear representation and pass to the quotient. Subgroups and quotients inherit the same abelian-index bound.

Consequently \(B/\operatorname{red}(\Gamma\cap H)\) has that bound as well. The image of \(A\) there is either trivial or simple nonabelian of order \(|\mathrm{PSL}_2(\mathbf F_\ell)|\). In the latter case it intersects a normal abelian subgroup trivially, contradicting the index bound for sufficiently large \(\ell\). Hence \(\operatorname{red}(\Gamma\cap H)\supset A\). For a chosen arithmetic Frobenius \(F_q\) in \(\Gamma\), its reduction belongs to \(A\), so \(F_q\in(\Gamma\cap H)U\). In particular \(F_q^{\ell^u}\in H\) for some nonnegative integer \(u\).

Since \(\ell>J(\dim V)\), the image of \(U\) in \(M/H\) is abelian: it is a finite \(\ell\)-group mapping trivially to the quotient by the normal abelian group of bounded index. The inertia at \(q\) maps to \(U\) by the unramified residual input. Its wild part dies since \(q\ne\ell\); the tame image is procyclic pro-\(\ell\). Frobenius acts trivially on its component-group image because \(F_q\) lies in \((\Gamma\cap H)U\), but the tame relation says that the action raises to \(q\). As \(q\not\equiv1\bmod\ell\), the inertia component-group image is trivial. Thus inertia lies in \(H\).

**A Weyl eigenvalue of full cyclotomic degree.** Let \(x\) be the semisimple part of the image of a tame generator. It is nontrivial by condition 3 and has finite \(\ell\)-power order: the tame relation permutes its eigenvalues by the \(q\)-power map, making them roots of unity, and their prime-to-\(\ell\) part is trivial by the pro-\(\ell\) inertia reduction. Thus \(x\in H\) and an appropriate power \(s\) has order \(\ell\). Conjugation by \(F_q^{\ell^u}\in H\) sends \(s\) to \(s^{q^{\ell^u}}\). Choose a maximal torus of \(H\) containing \(s\); the two relevant maximal tori in the identity component of its centralizer can be conjugated there. After multiplying the original conjugator by an element centralizing \(s^{q^{\ell^u}}\), it normalizes this torus. The resulting Weyl element acts on its \(\ell\)-torsion with eigenvalue \(q^{\ell^u}\) of order \(h\) modulo \(\ell\).

The Weyl action is a finite-order integral matrix of dimension at most \(r\). Its rational characteristic polynomial is a product of cyclotomic polynomials. In this bounded dimension, taking \(\ell\) sufficiently large rules out any prime dividing their orders, so the primitive eigenvalue of order \(h\) in characteristic \(\ell\) forces the factor \(\Phi_h\) in characteristic zero. Its degree is exactly \(r\). Therefore \(H\) has rank \(r\) and the Weyl characteristic polynomial is precisely \(\Phi_h\). This polynomial is irreducible over \(\mathbf Q\), so there is no central torus and no nontrivial product of simple factors: each would give a rational invariant summand of the torus representation.

Now \(H\) is simple of rank \(r\). For types \(A_r,B_r,C_r,D_r\), the Weyl group acts by permutations on the sum-zero hyperplane in \(r+1\) coordinates in type A, or signed permutations in \(r\) coordinates in the other types. A single eigenvalue of exact order \(h\) requires a cycle of length at least \(h\) in type A, or at least \(h/2\) in the signed case. These inequalities are impossible for \((r,h)=(2,6),(4,12),(8,30)\). By the classification of irreducible root systems, the only remaining types at these ranks are respectively G₂, F₄ and E₈.

**Identify the representation and the whole group.** Weyl's dimension formula gives the following smallest fundamental dimensions and hence the smallest nontrivial irreducible dimension. (Every highest weight is a nonnegative integral sum of fundamental weights and the Weyl formula is monotone in the coefficients.)

| Type | Fundamental dimensions, in the ordering of the companion exact check |
|---|---|
| G₂ | 7, 14 |
| F₄ | 52, 1274, 273, 26 |
| E₈ | 3875, 6696000, 6899079264, 146325270, 2450240, 30380, 248, 147250 |

The minimum occurs once in each row. Since \(H\) acts faithfully in exactly this minimum dimension, its representation is the indicated irreducible \(V\). All forms over the algebraic closure have the given root datum (trivial centre), hence \(H=V(D)\) up to conjugacy. Every element of \(M\) acts on \(H\) by an automorphism; the absence of outer automorphisms and Schur's lemma give \(M\subset H\mathbf G_m\). Any additional scalar in \(M\) is one: every element of the prescribed polynomial image has eigenvalue one, including every such scalar matrix by condition 2. Thus \(M=H\). ∎

## 2. A concrete principal seed for the compact F₄ search

Take the residual two-dimensional representation of the weight-12 level-one modular form \(\Delta\). The established large-image theorem for this non-CM form (see also [Loeffler, Theorem 3.4.2](https://arxiv.org/pdf/1411.1789#page=10)) gives \(\mathrm{SL}_2(\mathbf F_\ell)\) in its residual image for all sufficiently large \(\ell\). Its arithmetic determinant is \(\bar\varepsilon^{11}\); complex conjugation has determinant \(-1\). Choose \(\ell\equiv1\bmod24\), sufficiently large. For \(a\) of order 12 choose a residual arithmetic Frobenius with eigenvalues \((a^6,a^5)\): the determinant is \(a^{11}\) and the ratio is \(a\). The image of the kernel of the cyclotomic character contains \(\mathrm{SL}_2\), by the perfectness of this latter group and the abelian cyclotomic quotient. Thus the full required determinant fibre is available with prescribed cyclotomic value \(a\). Moreover \(a\) is a square, so the indicated projective image lies in \(\mathrm{PSL}_2\). Chebotarev gives infinitely many such primes \(q\), also with \(q\equiv1\bmod d\) for any fixed integer \(d\) prime to \(\ell\) supported on the compact stabilizer orders: the residual/cyclotomic field at \(\ell\) and \(\mathbf Q(\zeta_d)\) are disjoint as their intersection is everywhere unramified at finite primes.

The principal cocharacter of \(\mathrm{PGL}_2\) is mapped to \(\rho^\vee\) of F₄. The resulting normalized Hodge cocharacter is \(11\rho^\vee\), up to the common Frobenius convention, giving compact highest weight \(10\rho^\vee\) in dual coordinates. The principal Frobenius element \(\rho^\vee(a)\) is the regular Coxeter class by [Kostant–Prasad](https://arxiv.org/pdf/1402.5504#page=6). This is precisely the residual affine Steinberg Satake class used in the [compact level-raising criterion](f4-coxeter-level-raising-reviewed.md#4-the-affine-calculation-and-actual-steinberg-congruences).

For comparison with the previous four-form compact source, the minimal representation restricts to \(\operatorname{Sym}^{16}\oplus\operatorname{Sym}^{8}\) on principal SL₂. The determinant-normalized GL companions are available by symmetric powers or the pinned GL arithmetic input. [Shan's Proposition* 6.3.4](https://arxiv.org/pdf/2407.05859#page=69) predicts compact level-one multiplicity one for this family because its global centralizer is trivial. **This is conditional on the exceptional Arthur multiplicity formula and the global Langlands-group interpretation stated in Theorem* 6.3.1.** It is not established compact occurrence. The old four-form packet sign obstruction is absent for this predicted source; proving an actual compact source (or directly a positive localized sign contribution) is still required.

The arithmetic side is also a direct instance of [Fakhruddin–Khare–Patrikis, Theorem 7.3 and Remark 7.4](https://arxiv.org/pdf/1904.02374#page=57). The principal adjoint decomposition has constituents of highest weights \(2,10,14,22\). At an odd conjugation the trace is \(-4\), with fixed dimension 24. The crystalline lift at \(\ell\) has regular Hodge cocharacter \(11\rho^\vee\). At the prime \(q\) above, one can use the following tame local lift: choose the \(a\)-eigenline of the Coxeter action on the cocharacter lattice modulo \(\ell\), and evaluate a nonzero vector on an \(\ell\)-th root of unity to obtain \(t\) with \(w(t)=t^q\). It is regular for sufficiently large \(\ell\): each nonzero root functional has four independent rational Coxeter translates since \(\Phi_{12}\) is irreducible, and these remain independent outside finitely many primes. Send the tame generator to \(t\) and arithmetic Frobenius to a pinned representative of \(w\). As \(\det(1-w)=1\), the representative has order 12 and its reduction is conjugate to \(\rho^\vee(a)\). Refined local approximation in FKP fixes this local parameter up to conjugacy if the precision is sufficiently high: the tame semisimple classes satisfying \(s^q\sim s\) are finite (on a torus solve \(s^q=w's\) for finitely many \(w'\)), hence can be separated by their fundamental characters. Regularity then forces the unipotent part to vanish and the map \(1-w\) on the torus removes the Frobenius ambiguity. This supplies genuine dense geometric lifts with the prescribed Coxeter inertia, allowing the auxiliary primes of FKP.

The very same principal construction is available in G₂ and E₈ with their Coxeter numbers 6 and 30, respectively. The point of the recognition theorem is different from the lifting result: if a compact or split exceptional eigenpacket is interpolated by a geometric degree-\(\dim V\) GL representation and its tame inertia is as prescribed, the theorem forces the full exceptional monodromy without needing to prove that the interpolation equals a particular FKP lift.

## 3. What remains

- Produce an actual compact or split eigenpacket with the specified principal residual ideal, for example via the exact sign/leaf test in the Coxeter level-raising paper. The conjectural multiplicity-one prediction is not a proof of this.
- Interpolate its characteristic-zero good-place Hecke data by an actual geometric GL representation with the specified nontrivial semisimple local inertia. Residual congruence alone does not imply this, nor do existing FKP lifts identify the entire Hecke system.
- For F₄, recover every required joint parameter invariant, not just the minimal characteristic polynomial (the stronger ordinary companion criterion remains separate). All-place comparison and actual global packets for arbitrary parameters are still open in these types.

**Finite checks.** The [companion exact script](checks/coxeter-principal-density.js) verifies the finite root counts and fundamental dimensions by the Weyl formula, the cyclotomic full-degree property and the exclusion by signed cycles. The structural argument above is a mathematical proof from those elementary checks and the stated Jordan bound, not an end-to-end Lean check.
