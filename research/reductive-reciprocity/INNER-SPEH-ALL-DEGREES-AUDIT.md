# Audit: the D₄ mod-3 seed and the every-degree inner Speh tower

**Audited text:** [INNER-SPEH-ALL-DEGREES.md](INNER-SPEH-ALL-DEGREES.md) at `main` ff9e6dd (introduced in 1470ac6), together with the parts of [the level-465 §4 construction](INNER-SPEH-EISENSTEIN-465.md#4-the-genuine-all-finite-place-geometric-realization), [the companion §3](INNER-SPEH-LOCAL-COMPANION.md#3-a-simpler-global-cohomological-observation) and [formula (6)](inner-gl-speh.md#31-finite-places) that it imports. The separate general inner-GL closure dossier was not used.

**Verdict: VALID.** The theorem of §1 holds unconditionally for every \(k\ge3\), as stated. No substantive gap was found and no counterexample exists at any large \(k\) or exceptional prime. Every step below was re-derived independently:

- against the primary sources (Snowden 2009, Hu–Paškūnas 2019, Badulescu–Renard 2010);
- by an independent exact replay, [`checks/check_inner_speh_d4_audit.js`](checks/check_inner_speh_d4_audit.js), which shares no code with the original `check_inner_speh_d4.js`.

Section 5 lists five non-substantive wording or replay corrections. None changes the theorem.

**Independence:** the proof uses no gln input and nothing from the general inner-GL closure. Its only inputs are:

- **Galois-theoretic:** Snowden Thm 7.2.1, Khare–Wintenberger, Hu–Paškūnas Thm 4.7, Carayol and Saito local–global compatibility.
- **Cohomological:** Poitou–Tate, the Bloch–Kato \(H^1_f\) formalism and local Tate duality.
- **Automorphic:** Badulescu–Renard Prop. 15.3(a) and 18.2(b).

Formula (6) of `inner-gl-speh.md` is needed only in the single case \(b=2\), \(s=k\), \(q=0\), \(r=2\). That case is re-derived directly in §4.3 below.

## 1. The seed \(R_0\) (§2 of the note)

**Field.** \(f=X^4-2X^2-2=(X^2-1)^2-3\). Its discriminant is \(16b(a^2-4b)^2=-2^9 3^2\). Here \(b=-2\), \(a^2-4b=12\) and \(b(a^2-4b)=-24\) are all non-squares, so the Galois group is \(D_4\). The quadratic subfields are \(\mathbf Q(\sqrt3),\mathbf Q(\sqrt{-2}),\mathbf Q(\sqrt{-6})\).

- The pairs \(\{\pm\beta\}\) and \(\{\pm u/\beta\}\) are blocks, so Gal is the order-8 block stabiliser. The permutations \(r,s\) of the note lie in it and satisfy \(srs=r^{-1}\). Hence \(r\) fixes \(\sqrt{-6}=u\sqrt3\), and \(K_3\) is the rotation field.
- \(\det\bar R\) has kernel \(\langle r\rangle\), so it equals \((-24/\cdot)=\psi\omega\) with \(\psi=(8/\cdot)\). It is odd because \(K_3\) is imaginary.
- \(\mathbf Q(\sqrt{-3})\) is not a quadratic subfield. So \(\bar R|_{G_{\mathbf Q(\zeta_3)}}\) still has image \(D_4\) and is absolutely irreducible, which is Snowden's (A1). (A2) is vacuous for \(p=3\).
- The replay factors \(f\) mod every prime \(5\le p<400\). The factorisation pattern always agrees with the class predicted by the three Legendre symbols, and \(\det\bar R(\mathrm{Frob}_p)=(-24/p)\) throughout.

**Local lifts and Snowden types.** Snowden's *types* are coarse: A/B/C at \(p\), and AB/C at \(\ell\ne p\) (Snowden §2.1, §2.4, §2.6). Theorem 7.2.1 prescribes a definite type **and** an inertial type \(\tau_v\) at each \(v\in\Sigma\) (§7.2). The lifting problem is \(\Sigma=\{2,3,5,17\}\), \(\psi=(8/\cdot)\), and the following data.

| \(v\) | residual \(\bar R|_{G_v}\) | local solution | definite type | \(\tau_v\) |
|---|---|---|---|---|
| 2 | image \(D_4\); all three \(K_i\) ramified, so \(P_2\twoheadrightarrow D_4\) | Teichmüller \(D_4\) lift ⊗ unramified \(\sqrt{\epsilon_3/\tilde\omega}\) | AB: over the trivialising extension it is \(\mu\oplus\mu\) with \(\mu^2=\epsilon_3\), never \(1\oplus\epsilon_3\) | the irreducible \(D_4\) type, \(a=9-2=7\) |
| 3 | \(1\oplus\psi\omega\), split by \(\mathbf Q_3(\sqrt3)\) | \(\chi\oplus\psi\epsilon_3\chi^{-1}\), \(\chi(\mathrm{Frob})=4\) | A, not A/C, since \(\chi^2\psi\) has infinite order | trivial |
| 5 | \(\mathrm{Frob}\mapsto r\), eigenvalues \(\pm i\) | \(\vartheta\otimes\begin{pmatrix}\epsilon_3&3c\\0&1\end{pmatrix}\), \(\vartheta(\mathrm{Frob})=\pm i\) | C, not AB/C (\(N\ne0\)) | trivial |
| 17 | \(\mathrm{Frob}\mapsto rs\), eigenvalues \(\pm1\) | same, \(\vartheta(\mathrm{Frob})=\pm1\) | C | trivial |

**Ramification at 2.** Inertia surjects onto the Frattini quotient \((\mathbf Z/2)^2\), hence onto \(D_4\). The image is a 2-group and tame inertia is pro-prime-to-2, so wild inertia already surjects.

**Conductor at 2.** \(f\) is Eisenstein at 2, so the local discriminant exponent is \(v_\beta(f'(\beta))=v_\beta(4\beta\sqrt3)=9\). The permutation module is \(1+\eta_1+R\) with \(a(\eta_1)=v_2(12)=2\), so \(a(R)=7\).

**The inertial type at 2 is forced.** With determinant \(\psi\epsilon_3\) fixed, the type at 2 is automatic. \(R|_{P_2}\) is irreducible of order prime to 3, so it is rigid. Any two extensions to \(I_2\) differ by a pro-3 character \(\chi\) of \(I_2/P_2\) with \(\chi^2=1\), so \(\chi=1\). By Schur, \(N\) commutes with an irreducible \(P_2\)-action, so \(N=0\).

**Monodromy at 5 and 17.** Snowden's Thm 7.2.1 yields a weight-two lift \(R_0\), unramified outside \(\Sigma\), with determinant \(\psi\epsilon_3\) and the types above. At 5 and 17 a solution has definite type C and trivial inertial type. If \(N=0\) there, \(R_0\) would be unramified, hence of type AB, which is impossible. Independently, purity (Ramanujan) rules out an unramified representation with Frobenius ratio \(q\).

**Crystalline at 3.** Type A with trivial inertial type means potentially crystalline with inertia acting trivially on \(D_{\rm pst}\), i.e. crystalline.

**Modularity.** Hu–Paškūnas Thm 4.7, for \(F=\mathbf Q\) and \(p=3\) split, needs three inputs:
1. \(\bar R\) modular, which Khare–Wintenberger gives;
2. (A1);
3. \(R_0|_{G_{\mathbf Q_3}}\) potentially semistable with distinct HT weights.

The theorem gives modularity up to a twist \(\chi\). That twist is a summand of the de Rham representation \(R_0\otimes R_g^\vee\), so \(\chi=\text{finite}\cdot\epsilon^n\). Comparing HT weights forces weight 2 and \(n=0\).

The residual \(1\oplus\psi\omega\) at 3 is not a twist of \(1\) by \(\omega\), since \(\psi(3)=-1\). So the case new in HP is not even used, and Kisin's earlier theorem would also apply.

Carayol and Saito then give level \(2^7\cdot5\cdot17=10880\), nebentypus \(\psi\), supercuspidal at 2, Steinberg at 5 and 17, unramified at 3.

## 2. All-twist obstruction vanishing (§3 of the note)

\(\operatorname{Ad}^0\bar R=\eta_1\oplus\eta_2\oplus\eta_3\), and \(\omega\) has order 2. Hence for **every** even \(m\), the reduction of \(\operatorname{Ad}^0(\text{lattice})\otimes\epsilon^{1-m}\) is the same module
\[
M_1=\eta_1\omega\oplus\eta_2\omega\oplus\eta_3\omega=(-4/\cdot)\oplus(24/\cdot)\oplus(8/\cdot).
\]
This periodicity is why no large-\(k\) failure can occur: one finite computation controls all slots.

**Global side.** Inflation–restriction from \(K_i\) has index 2, prime to 3. Kummer theory, valid because \(3\in S\), then gives
\(H^1(G_{\mathbf Q,S},\eta_i\omega)=\bigl(\mathcal O_{K_i,S}^\times/3\oplus \mathrm{Cl}_S(K_i)[3]\bigr)^{\tau=-1}\). The ingredients are:

- **Class numbers:** \(h=1,1,2\) by the Minkowski bounds and the forms of discriminant \(-24\). So there is no 3-part.
- **Units:** the units of \(K_2,K_3\) are \(\pm1\). \(K_1\) has fundamental unit \(2+\sqrt3\); norm \(-1\) is impossible mod 3.
- **Divisors:** ramified and inert primes give \(\tau\)-invariant divisors. The split primes in \(S\) are 3 and 17 in \(K_2\), and 5 in \(K_3\).

So the dimensions are \(1+2+1=4\). The basis is that of the note:

- \(2+\sqrt3\);
- \((1+\sqrt{-2})/(1-\sqrt{-2})\) and \((3+2\sqrt{-2})/(3-2\sqrt{-2})\);
- \((1+2\sqrt{-6})/(1-2\sqrt{-6})\). Its divisor is \(2(\mathfrak p_5-\bar{\mathfrak p}_5)\), and 2 is a unit mod 3. Since \(5\nmid 1+2\sqrt{-6}\), the ideal \((1+2\sqrt{-6})\) is \(\mathfrak p_5^2\).

**Local side at 3.** \(\dim H^1(\mathbf Q_3,M_1)=1+2+1=4\), because \(H^0\) vanishes and \(h^2=h^0(\eta_i)=0,1,0\).

**Non-cube tests.** In \(\mathbf Z_3[\pi]/(9)=\mathcal O/(\pi^4)\), with \(\pi^2=3\) or \(-6\), the replay enumerates all 54 unit residues and finds that the unit cubes are exactly \(\pm1+3c\pi\). The two ramified-field elements \(2+\pi\) and \((1+2\pi)/(1-2\pi)\) have nonzero \(\pi\)-coefficient, so they are not cubes.

In \(\mathbf Z_3\) with \(\sqrt{-2}\equiv5\bmod9\) (Hensel-lifted to \(3^{12}\)):
- the first \(K_2\) element has valuation 1;
- the second is a unit \(\equiv2\bmod9\), while unit cubes are \(\pm1\bmod9\).

Hence the restriction \(H^1(G_{\mathbf Q,S},M_1)\to H^1(\mathbf Q_3,M_1)\) is an **isomorphism** \(4\to4\).

**Integral passage, for any even \(m\).** Take \(T=\operatorname{Ad}^0(\Lambda)(1-m)\), with \(\Lambda\) a lattice in \(R_0\), so that \(\bar T=M_1\).

- \(H^0(G_S,\bar T)=0\) and \(H^0(\mathbf Q_3,\bar T)=0\): \((-4/\cdot)\) and \((8/\cdot)\) are unramified nontrivial at 3, and \((24/\cdot)\) is ramified there.
- So both \(H^1\)'s are torsion-free and reduce injectively.
- A kernel class \(\varpi^n y\) with \(y\notin\varpi H^1\) would give \(\bar y\ne0\) in the residual kernel, a contradiction.

Hence \(H^1(G_S,W(1-m))\hookrightarrow H^1(\mathbf Q_3,W(1-m))\) and \(Ш^1(W(1-m))=0\). This survives any finite coefficient extension (flat base change), so the growth of \(E\ni\zeta_k\) is harmless.

**Local \(H^0\) at the bad places.** These must be checked in **characteristic zero**. It matters: residually, \((-4/5)=1\), so \(H^0(\mathbf Q_5,M_1)\ne0\), and a purely residual Poitou–Tate argument would fail at 5. The note correctly avoids this.

- At \(v=5,17\), \(W^{I_v}=\epsilon\), so \(H^0(\mathbf Q_v,W(n))\ne0\) iff \(q^{n+1}=1\) iff \(n=-1\).
- At 2, \(W^{I_2}=0\) because all three \(\eta_i\) are ramified at 2. So \(H^0(\mathbf Q_2,W(n))=0\) for **all** \(n\), with no purity needed.
- At 3, the vanishing follows from the residual test.

Poitou–Tate gives \(H^2(G_{\mathbf Q,S},W(2j))=0\) for all \(j\ge2\).

**The case \(j=1\).** \(W(-1)\) has twists \(\{-2,-1,0\}\), so \(D_{\rm dR}/\mathrm{Fil}^0=0\) and \(H^1_f(\mathbf Q_3,W(-1))=H^0=0\). By the injectivity above, \(H^1_f(\mathbf Q,W(-1))=0\).

## 3. The every-degree tower (§4 of the note)

**Construction.** Put \(E_n=R_0\otimes E[x]/x^n\). Let \(g\) act by
\[
F(g)\,R_0(g)\exp(c(g)x)D_{\epsilon(g)},
\]
where:
- \(c\) is the Kummer cocycle of 85;
- \(D_\epsilon x^i=\epsilon^ix^i\);
- \(F\) is a cocycle into the determinant-one even group \(G=\{I+A_2x^2+A_4x^4+\cdots\}\), for the twisted action \(A(x)\mapsto R_0(g)A(\epsilon x)R_0(g)^{-1}\).

The scalar part \(E[x]/x^n\) is \(\cong\operatorname{Sym}^{n-1}\) of the Kummer extension; the replay (section H) checks the explicit map \(x^i\mapsto f^{n-1-i}e^i/(n-1-i)!\). So it is crystalline at 3, because 85 is a 3-adic unit. It is unramified at 2. The slot kernels are \(\{I+Ax^{2j}:\operatorname{tr}A=0\}=W(2j)\), and they are central.

**Slot 2.** Use the Greenberg–Wiles/Poitou–Tate sequence, relaxing at 5 and 17. Its cokernel lies in the dual of the \(f\)-dual Selmer group \(H^1_f(\mathbf Q,W(-1))=0\). Since \(H^1_{\rm ur}(\mathbf Q_v,W(2))=0\) (eigenvalue \(q^3\)), the prescribed local classes at 5 and 17 are attained exactly. The class lies in \(H^1_f\) at 3. At 2, \(H^1(\mathbf Q_2,W(2))=0\).

**Slots \(2j\), \(j\ge2\).** The obstruction lies in \(H^2(G_S,W(2j))=0\). Locally, \(H^1(\mathbf Q_v,W(2j))=0\) at \(v=2,5,17\) (Euler characteristic 0, both \(H^0\)'s vanish). So the global restriction is gauge-equivalent to the local model, slot by slot: lift a lower gauge arbitrarily into \(G\), then kill the central difference.

**Local model at \(v=5,17\).** After rescaling the Kummer coordinate (\(v(85)=1\) at both places), inertia acts by \(\exp(tN)\) with \(N=xI+E_{01}+zx^2E_{10}\), where \(z=u^2\) and \(u=(\zeta_k-1)/(\zeta_k+1)\).
- The correction \(\exp(tM)\exp(-tE_{01})\) with \(M^2=zx^2I\) has entries in \(E[x^2]\), determinant 1 and constant term \(I\).
- Frobenius \(\Phi=\operatorname{diag}(q,1)\otimes D_q\) satisfies \(\Phi N\Phi^{-1}=qN\), which is exactly the seed's Steinberg relation.
- \(N^k=x^{k-1}M\cdot\frac{(1+u)^k-(1-u)^k}{2u}=0\), since \((1+u)/(1-u)=\zeta_k\).
- \(\ker N=\{(p,-xp):x^2p=0\}\) is 2-dimensional, in degrees \(k-1\) and \(k\) for \(\deg x^de_0=d+1\) and \(\deg x^de_1=d\).

So there are exactly two chains of length \(k\), starting in degrees 0 and 1.

**Crystallinity at 3, for every \(n\).** For \(n\le4\), \(F\) is a single \(H^1_f\) class and hence a \(B_{\rm cris}\)-gauge. For \(n\ge5\), use the two sequences
\[
0\to R_0(n-1)\to E_n\to E_{n-1}\to0,\qquad 0\to E_{n-1}(1)\cong xE_n\to E_n\to R_0\to0.
\]
The pullback of the class to \(E_{n-2}(1)\) is the crystalline \(xE_n\).
- \(H^1_f\) is right exact on crystalline sequences: it is the cokernel of \(D_{\rm cris}\to D_{\rm cris}\oplus D_{\rm dR}/\mathrm{Fil}^0\), and both functors are exact.
- \(H^1(\operatorname{End}R_0(n-1))=H^1_f\): the twists \(n-2,\dots,n\) are all positive, so \(D_{\rm dR}/\mathrm{Fil}^0\) is everything, and the dual twists \(\le 2-n<0\) have no invariants.

So \(E_n\) is crystalline for every \(n\), with no choice imposed at 3 on the higher slots.

## 4. Matching local parameters and the automorphic side

**4.1 Split places.**
- **At 2:** \(F\) is locally trivial and the scalar part is unramified with distinct Frobenius eigenvalues \(2^i\). So \(\mathrm{WD}=\bigoplus_j\mathrm{WD}(R_0)|\cdot|^{-j}\).
- **At 3:** the representation is crystalline, and the F-semisimplified \(D_{\rm cris}\) is the sum of the twists.
- **Outside \(S\):** unramified.

**4.2 Places 5 and 17.** The graded Jordan form of §3 gives two blocks \(S_k\), with centers \((k-2)/2\) and \(k/2\) relative to the Weil type of \(A=\pi_0\nu^{1/2}\).

**4.3 Compatibility and cuspidality (BR Prop. 15.3(a)).** For \(\delta=\mathrm{St}_2(\chi)\), \(u(\delta,k')\) is \(d\)-compatible iff \(d\mid\deg\delta=2\) or \(d\mid k'\deg\delta/l(\delta)=k'\). With \(d_5=d_{17}=k\ge3\), the least length is exactly \(k\). The places 2, 3 and \(\infty\) are split. Therefore \(k_{\pi_0}=k\), and by BR Prop. 18.2(b) the preimage of \(\mathrm{MW}(\pi_0,k)\) on \(\mathrm{GL}_2(D)\) is cuspidal.

**4.4 The intrinsic parameter.** \(|\mathrm{LJ}|(u(\mathrm{St}_2\chi,k))\) on \(\mathrm{GL}_2(D_v)\) is the Langlands quotient of two characters \(\chi'\circ\mathrm{Nrd}\), each JL-corresponding to \(\mathrm{St}_k\). Its intrinsic parameter is therefore \(\mathrm{St}_k(\chi\nu^{1/2})\oplus\mathrm{St}_k(\chi\nu^{-1/2})\) up to the global shift. The two blocks have the same cuspidal support as \(u(\mathrm{St}_2\chi,k)\): \(\{\pm k/2\}\) once and the interior values twice. This is formula (6) with \(b=2\), \(s=k\), \(h=1\), and it agrees with 4.2.

## 5. Corrections (non-substantive)

1. **§2, "prescribe definite type and inertial type at each place".** This is correct for Snowden §7.2, but the type at 2 is never named. It is AB, and the inertial type at 2 is in any case forced by the fixed determinant (§1 above). "Definite crystalline-ordinary" at 3 is Snowden type A; at 5 and 17 it is type C.
2. **§2, "the quotient by wild inertia has no nontrivial tame 2-part".** The accurate statement: the image of inertia is a 2-group and tame inertia is pro-prime-to-2, so \(P_2\) surjects.
3. **§3, "At 2, … purity and the Weil weights … imply \(H^0=0\)".** True, but stronger and simpler: \(W^{I_2}=0\).
4. **§3, "At 3 its invariants vanish by the same residual test".** Correct. Note also that at 5 and 17 the characteristic-zero (not residual) invariants must be used, because \(\eta_1\omega=(-4/\cdot)\) is trivial at 5.
5. **The original replay `check_inner_speh_d4.js` is weak.** Its cube test asserts the identity \(3a^2b\equiv0\) rather than testing the actual elements. It does not check Frobenius classes against a factorisation of \(f\), or 3-adic Hensel data beyond mod 9. The new [`check_inner_speh_d4_audit.js`](checks/check_inner_speh_d4_audit.js) does all of these, with negative controls recorded below.

## 6. Replay

`node checks/check_inner_speh_d4_audit.js [maxK]` (default 60) checks, exactly:

- \(D_4\) structure, and the Frobenius classes for all \(5\le p<400\);
- the 2-adic ramification and conductor 7;
- the 3-adic factorisation of \(f\) through Hensel to \(3^{12}\);
- the Kummer dimensions and all four local non-cube tests;
- the twist bookkeeping for slots up to 2000;
- for each \(k\le\) `maxK`, over \(\mathbf F_l\) with \(l\equiv1\bmod k\): the graded monodromy, Frobenius compatibility, \(N^k=0\), the ranks \(\operatorname{rk}N^i=2(k-i)\), the kernel degrees \(\{k-1,k\}\), and that the correction is even, has determinant 1 and has constant term \(I\).

The replay also checks (section H) that \(x^i\mapsto f^{n-1-i}e^i/(n-1-i)!\) intertwines \(\exp(cx)D_\epsilon\) with \(\operatorname{Sym}^{n-1}\) of the Kummer extension, for \(n\le30\). Runs on 2026-12-30: default \(k\le60\) in 1.5 s; `node checks/check_inner_speh_d4_audit.js 200`, i.e. every \(k\le200\) (moduli up to \(l=3547\)), in 28 s. Both passed.

Negative controls: the cube set mod 9 is exactly the 6 residues \(\pm1+3c\pi\) out of 54 unit residues, and \((2+\pi)^3\) is detected as a cube. All four Frobenius sign patterns occur below 400.

The finite-field monodromy checks are regressions for the characteristic-zero algebra in §3, which is proved symbolically. The modularity and prescribed-lift theorems are cited, not formalised.
