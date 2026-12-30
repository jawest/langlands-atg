# Inner Speh in all degrees 3 through 12: the level-1406 seed

**Status:** reviewed mathematical construction, with a separate exact modular-symbol certificate for existence of the characteristic-zero congruent seed. No input from gln and no Lean verification. This completes the second finite family proposed in [Neon's higher-degree manuscript](https://github.com/jawest/langlands-atg/blob/0da4be5ecc815ea6d9c27c5f0edcaea6fd7f08a1/research/reductive-reciprocity/INNER-SPEH-MONODROMY-REALIZATION.md#53-audited-unconditional-higher-degree-geometric-realization-over-mathbbq-d--k-in--via-eisenstein-congruent-weight-2-newforms). The [level-465 theorem](INNER-SPEH-EISENSTEIN-465.md) gives a separate, explicitly named seed for degrees 3–6.

## 1. Exact existence of the second seed

Let \(N=1406=2\cdot19\cdot37\), \(\ell=13\). Take the even primitive order-six character \(\psi\) of conductor 37 given by \(\psi(2)=-\omega_3\) with \(\omega_3\) a primitive cube root; choose the coefficient prime \(\omega_3=3\bmod13\). The residual character values are \(\psi(2)=10,\psi(19)=4,\psi(13)=4\). We prove the existence of a normalized characteristic-zero cuspidal **newform** \(f\) of weight two, level \(N\), character \(\psi\), and a coefficient prime above 13 satisfying
\[
 a_p(f)\equiv1+\psi(p)p\bmod\lambda\quad (p\nmid N),\qquad
 U_2=7,\ U_{19}=11,\ U_{37}=1\bmod\lambda .
\tag{1}
\]

The independent JavaScript implementation [here](checks/check_inner_speh_1406.js) computes the relative plus Manin-symbol modules over \(\mathbf F_{13}\), their boundary and both degeneracy maps, and the Hecke action via rational endpoint decompositions. Its computations reproduce the following ranks:

| Level \(M\) | Characteristic-zero cusp dimension | Mod-13 relative plus dimension | Expected relative plus dimension |
|---|---:|---:|---:|
| 37 | 2 | 4 | 4 |
| 74 | 8 | 12 | 12 |
| 703 | 60 | 64 | 64 |
| 1406 | 186 | 194 | 194 |

The first column follows from the Cohen–Oesterlé dimension formula as independently checked in [the level-465 certificate](checks/check_inner_speh_465.js). The expected relative dimension adds one for each of the \(2^{\omega(M)}\) cusp classes at squarefree \(M\), all surviving for this even character of prime conductor, and the plus cuspidal dimension is the cusp-form dimension. See [Stein, general modular symbols, boundary Manin symbols and degeneracy maps](https://wstein.org/books/modform/modform/modular_symbols.html), and [the newspace pairing](https://wstein.org/books/modform/modform/newforms.html).

For clarity, in the computation projective bottom-row representatives are products of the \((1,d)\) and \((0,1)\) representatives mod each prime dividing the level, combined by CRT. Scaling a row by a unit contributes its \(\psi\)-value. The three defining relations are the order-two, order-three and plus involution relations on Manin symbols. Integral boundary at a lifted endpoint \(a/c\) uses \(g=\gcd(c,M)\); its class with denominator \(g\) has character factor given by the unit \(d\) with \(d=a^{-1}\bmod g\) and \(d=c/g\bmod M/g\). The two maps to level \(M/p\) use the original modular symbol and its image under \(z\mapsto pz\). Continued fractions compute paths from infinity as sums of signed Manin symbols. For \(T_p\) the chosen representatives act by \(z\mapsto (z+h)/p\), \(0\le h<p\), together with \(z\mapsto pz\) weighted by \(\psi(p)\) for good \(p\). For \(U_p\) only the first set is present. All computations use the same nebentypus convention throughout.

Here is why the finite calculation entails characteristic-zero existence and is not a dimension heuristic. Over the unramified coefficient DVR \(\mathbf Z_{13}\) using the lifted Teichmüller character, the integral Manin presentation specializes exactly to the one used by the script. Agreement of the mod-13 dimension with the characteristic-zero rank at all four levels proves each relative module free (the dimension exceeds the rank by the number of nonzero torsion invariant factors). Cuspidality and newness are imposed by the **single combined map** into the boundary module and the two copies of each lower-level relative module. These target modules are free, and the kernel is saturated. By Atkin–Lehner–Li newform theory its characteristic-zero rank is
\[
186-2(60)-2(8)+4(2)=58.
\]
The script computes dimension 58 for the actual kernel of the combined mod-13 maps. Therefore the cokernel of the integral combined map has no 13-torsion, by tensoring its kernel/image exact sequences. In particular this computed mod-13 kernel is exactly reduction of the integral new cuspidal lattice.

Intersecting the eigenspaces for \(T_3,T_5,T_7\) with eigenvalues \(1+\psi(p)p\) on that kernel yields a line of dimension exactly one. The script then checks this line against all 75 primes through 380, including the three bad-prime operators in (1). Commutativity of the full Hecke action makes this one-dimensional simultaneous eigenspace stable under every Hecke operator. Applying the ordinary lifting of an eigencharacter of a finite commutative torsion-free Hecke algebra (Deligne–Serre, Lemme 6.11) gives a characteristic-zero eigenform in the newspace: alternatively take a maximal ideal of the integral Hecke algebra with this residual character and a characteristic-zero minimal prime contained in it. The latter exists by torsion-freeness; the Hecke algebra acts faithfully on the new lattice and its characteristic-zero simple factors correspond to normalized newforms.

The comparison Eisenstein series is \(E_2^{(1,\psi)}\) at level 37, stabilized at 2 and 19 by \(1-V_p\). It has zero constant coefficient after stabilization, and \(U_p=\psi(p)p\) there, \(U_{37}=1\). These are exactly the eigenvalue residues above. The complete Hecke recurrences and multiplicativity determine all coefficients through the common Sturm bound \([\mathrm{SL}_2(\mathbf Z):\Gamma_0(N)]/6=2280/6=380\). Sturm therefore proves the full congruence. This supplies (1) with no asserted newform database label. An explicit coefficient field identifier would be useful for human reproductions, but is not necessary for the existence proof.

## 2. The global arithmetic consequence

Let \(R_0=V_\lambda(f)\) denote the ordinary geometric modular representation, in the arithmetic determinant convention \(\det R_0=\psi\epsilon_{13}\). With geometric Frobenius for ordinary WD, use the **contragredient** unitary automorphic form \(\pi_0=\pi_f^\vee\) and \(A=\pi_0\nu^{1/2}\) as in [the level-465 normalization](INNER-SPEH-EISENSTEIN-465.md#1-main-result-and-normalization). Local modular compatibility gives the exact seed parameters, including Steinberg at 2 and 19, ramified principal series at 37, crystalline at 13 with Hodge spread one, and unramified elsewhere. The newform's conductor and primitive nebentypus force these local types.

**Theorem.** For each \(k=3,\ldots,12\), and every central division algebra \(D/\mathbf Q\) of degree \(k\) with full local division degree at exactly 2 and 19 and split at infinity, there exists an essentially cuspidal \(\pi'\) of \(\mathrm{GL}_2(D)(\mathbf A)\) whose extended split transfer is \(\mathrm{MW}(\pi_0,k)\nu^{k/2}\). There is a continuous geometric \(2k\)-dimensional representation \(\widetilde R_k\) unramified outside \(S=\{2,19,37,13\}\), crystalline at 13, and with semisimplification
\[
 \widetilde R_k^{\mathrm{ss}}=\bigoplus_{j=0}^{k-1}R_0\epsilon_{13}^j
\]
whose intrinsic ordinary finite WD parameter retains **all the changed monodromy** and matches \(\pi'\) at every finite place. At both nonsplit places the two length-\(k\) WD blocks have centers \((k-2)/2\) and \(k/2\) relative to the Weil type of the seed's length-two block. This is an existence theorem for these nonsemisimple parameters, not a claim of uniqueness of extension classes.

**Proof.** The automorphic step is identical to the level-465 proof: [Badulescu–Renard](https://arxiv.org/pdf/0905.4143#page=44) classify the discrete transfer, and the least compatible Speh length at each nonsplit place is \(k\), so it is an actual essentially cuspidal inner representation. By (1) the residual semisimplification is precisely \(1\oplus\psi\bar\epsilon_{13}\). All the numerical class-field tests needed for this residue pattern were independently verified in [§3 of the level-465 note](INNER-SPEH-EISENSTEIN-465.md#3-unconditional-adjoint-vanishing), already including the \(\ell=13\) Bernoulli residues for indices 1 through 5, regularity and local real cyclotomic-unit coefficients. Therefore the Stickelberger/Poitou–Tate argument there proves
\[
 H^1_f(\mathbf Q,\operatorname{Ad}^0 R_0(-1))=0,\qquad
 H^2(G_{\mathbf Q,S},\operatorname{Ad}^0 R_0(2j))=0
 \quad (2\le j\le5).
\]
These vanishings are unconditional, now that the seed exists, and hold on any stable lattice after passage to characteristic zero.

Replace Kummer 15 by Kummer 38 in [the explicit correction construction](INNER-SPEH-EISENSTEIN-465.md#4-the-genuine-all-finite-place-geometric-realization). The scalar Kummer cocycle is crystalline at 13 and has nonzero tame valuation at both nonsplit places. The same first correction local classes in \(W(2)\), \(W=\operatorname{Ad}^0R_0\), are attained globally by the vanishing dual finite Selmer group. For every successive even polynomial slot \(2j\), the determinant-one central kernel \(W(2j)x^{2j}\) has zero global \(H^2\), so the lower correction lifts. At all bad places away from 13 the higher \(H^1(W(2j))\) vanish by the rank-two pure Weil weights and local duality for \(j\ge2\); hence each higher global lift matches the prescribed local target up to gauge regardless of the choice of lift. This also forces the correction to be trivial at 37, where \(N_0=0\). At every good place outside \(S\) the construction is unramified. The local target and the Frobenius centers at nonsplit places are those of the original rank-two calculation; it works for each \(k\), extending the coefficient field by the real cyclotomic numbers used in that calculation.

At 13 repeat the crystalline last-slot argument for every \(n=5,\ldots,k\). The quotient \(E_{n-1}\) and the shift subspace \(E_{n-1}(1)\) of \(E_n\) are already crystalline by induction; pull back the last-slot extension along \(E_{n-2}(1)\subset E_{n-1}\). The exact sequence of crystalline Hom coefficients and the Bloch–Kato finite exponential sequence give a crystalline lift of the restricted extension. Its difference from the actual extension comes from \(H^1(\operatorname{End}(R_0)(n-1))\), which is entirely finite because the Hodge spread is one and \(n-1\ge4\). This is precisely the induction from the degree 5 and 6 proof, with the same local conditions at every additional slot. It proves crystallinity for every \(n\le k\), not merely for the initial truncation. Thus the full finite WD comparisons required in the theorem hold. \(\square\)

The necessary higher slots reach \(2\lfloor(k-1)/2\rfloor\le10\), exactly the verified range. The theorem gives actual examples up to dimension 24. [The residual localization extension](INNER-SPEH-LOCAL-COMPANION.md#3-a-simpler-global-cohomological-observation) likewise handles the congruence class \(m\equiv2\bmod12\) for positive even \(m\ge4\), and the previous tested classes 4,6,8,10 persist under equal residual twists. The remaining \(m\equiv0\bmod12\) first enters at degrees 13 and 14. No all-degree global theorem or full inner-GL row closure is claimed.

## 3. Replay

Run `node checks/check_inner_speh_1406.js` from this directory. This is an independent implementation of the mod-13 calculation rather than running the original review-branch Python. It verifies the displayed relative dimensions, the 58-dimensional combined kernel, the one-dimensional common eigenline and every prime coefficient through Sturm. The arithmetic seed's ordinary geometric representation is supplied by the classical modular local-global theorem; the finite script does not verify the latter.
