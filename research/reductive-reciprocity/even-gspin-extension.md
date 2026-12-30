# Even GSpin beyond GSpin₆ and GSpin₈: all ranks for square multipliers, a nonsquare family with monodromy, and the minimal nonsquare obstruction

*Extends [square-multiplier GSpin₆ and GSpin₈](even-gspin-square.md). Uses [conditional GSpin descent](gspin-descent.md), [Pfaffian orientation](even-orientation.md), [quadratic monomial families](quadratic-even-gspin-monomial.md) and [quasi-split even SO](quasi-split-even-orthogonal.md), all at `b6284e3`. Finite checks: [`check_even_gspin_extension.py`](check_even_gspin_extension.py).*

The note has three results and one obstruction.

1. **Theorem A (square multipliers, all ranks).** For every \(n\ge3\) and every split or quadratic quasi-split \(\mathrm{GSpin}_{2n}\), there is a conditional two-way generic correspondence modulo one rational outer involution whenever the connected central character \(\omega\) is a square. That holds exactly when \(\omega_v(-1)=1\) at every place. The square root need not be \(L\)-algebraic, which removes the even-weight restriction of [the GSpin₆/GSpin₈ note](even-gspin-square.md). Under the strong local GL inputs, the transported finite Weil–Deligne comparison retains monodromy.
2. **Theorem C (a nonsquare two-class criterion with monodromy).** This is the rank-uniform criterion of [the quadratic monomial note](quadratic-even-gspin-monomial.md#1-a-sufficient-local-criterion-in-arbitrary-rank), restated without the zero-monodromy and trivial-real-parameter hypotheses. It adds an intrinsic finite parameter for each local component and its exact standard comparison, including monodromy.
3. **Theorem D (an explicit nonsquare family).** Over \(\mathbf Q\), for \(G=\mathrm{GSpin}^{\chi_{21}}_{2n}\) with \(n\in\{7,9,10,11,\dots\}\), the family has infinitely many geometric transfers. Each contains a six-dimensional block built from the elliptic curve 21a1. Each transfer has exactly two fixed-datum generic cuspidal classes. Finite WD matches at every finite place, with two 3×3 Jordan blocks at the nonsquare places 3 and 7. The GL inputs here are known classical theorems, not conjectures. **Theorem D′** shows that the full central character then selects the orientation, giving an oriented matching with no outer quotient on this family. D′ depends on the named lifting and torus results listed in §0.
4. **The obstruction (§6).** For a general nonsquare multiplier, the missing step is a single **synchronization statement**: an upper bound of two on generic multiplicity inside one product of local outer classes. A second, local input is needed only at the finitely many nonsquare places. This is the generic nonsquare case of the Gee–Taïbi formulation of Arthur's conjecture for GSpin. Square-root twisting cannot supply it, because the restrictions to Spin are genuine. A concrete GSpin₈ test family is given in which every other input holds and synchronization alone is open.

No enhanced GSpin LLC, unrestricted nonsquare classification, or Lean proof is claimed.

## 0. Ledger of inputs

### GL inputs (classical interpretation of [`gln` at `9924a35`](https://github.com/constantterm/gln/tree/9924a353b78b2920c20fdf585ae0e302d6206451))

These are used **only** in Theorem A and Proposition 6.1. Theorems C and D are automorphic, and in Theorem D the arithmetic comparison uses known theorems instead.

| | Input | Pinned source |
|---|---|---|
| G1 | Geometric semisimple ↔ \(L\)-algebraic isobaric, irreducible ↔ cuspidal, compatible with sums, duality and rank one | As in [quasi-split SO, §2, item 1](quasi-split-even-orthogonal.md#2-arithmetic-hypotheses-and-theorem) |
| G2 | Symmetric-square lift with sign comparison **at arbitrary Tate exponent** \(a\): \(\lvert\cdot\rvert^{-a}\in Y\iff\) a symmetric form with \(r^tJr=\epsilon_{\rm cyc}^{a}J\) | [`tate_iff`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Clauses/GaloisRepresentations/LGroup/SymmetricExteriorSquares.lean#L157-L169), with general `a`; the earlier notes used only \(a=0\) |
| G3 | Temperedness of unitary normalizations of the cuspidal constituents | [`Results.words`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Main.lean#L111-L120) |
| G4 | Full Frobenius-semisimple WD compatibility at every finite place, including potentially semistable comparison above \(\ell\) | As in [quasi-split SO, §5](quasi-split-even-orthogonal.md#5-all-finite-places) |

### Named classical results

| | Result | Where used |
|---|---|---|
| N1 | Arthur's classification for quasi-split \(\mathrm{SO}_{2n}\), with the Mœglin–Waldspurger stabilization; Atobe–Gan weak LLC, fixed-datum generic uniqueness and global O-multiplicity ([Desideratum 3.2, Thm 3.3, Prop 3.5](https://arxiv.org/pdf/1602.01297#page=10); [Thm 6.8, Cor 7.8](https://arxiv.org/pdf/1602.01297#page=40)) | A |
| N2 | CKPSS/CPSS standard transfer, Soudry descent ([as in the SO note, §3](quasi-split-even-orthogonal.md#3-arithmetic-construction-and-constituent-signs)); the Jiang–Liu bound in rank three ([square note, §2](even-gspin-square.md#2-the-rank-three-and-rank-four-orthogonal-input)) | A |
| N3 | Hundley–Sayag even descent, **nonsquare \(\omega\) only** ([Main Theorem, even case](https://arxiv.org/pdf/1110.6788#page=39); [Thm 16.3.1](https://arxiv.org/pdf/1110.6788#page=50)) | C, D, T |
| N4 | Asgari–Shahidi quasi-split transfer, including archimedean places, and image description ([Thm 3.3](https://arxiv.org/pdf/1101.3467#page=10), [Thm 5.11](https://arxiv.org/pdf/1101.3467#page=25)) | C, D, T |
| N5 | Asgari–Cogdell–Shahidi residual supercuspidal transfer ([Def 3.1, Thm 3.2](https://arxiv.org/pdf/1412.6191#page=6)); Shahidi's functional equation; Casselman–Shalika/Rodier generic uniqueness in principal series; Keys–Shahidi rank-one factors, all as in [the monomial note, §§3–4](quadratic-even-gspin-monomial.md#3-the-finite-comparison-by-character-twists) | C, D, T |
| N6 | Shelstad: one generic member per Whittaker datum in a real tempered packet ([Thm 11.5](https://sites.rutgers.edu/diana-shelstad/wp-content/uploads/sites/189/2019/10/shelstadtempend3.pdf#page=42)); Langlands' real LLC with central characters | A, C, D |
| N7 | Gelbart–Jacquet adjoint lift; Arthur–Clozel cyclic base change and automorphic induction; Henniart's local induction; Jacquet–Shalika and Shahidi nonvanishing on \(\Re s=1\); Rankin–Selberg pole criterion | D, T |
| N8 | Carayol (and Saito at \(p=\ell\)) local–global compatibility for 21a1; local compatibility of the GL operations in N7 | D |
| N9 | Lifting of geometric Galois parameters through central torus extensions ([Patrikis, *Variations on a theorem of Tate*](https://arxiv.org/abs/1207.6724)); Langlands' class field theory for tori; the Borel–Langlands central-character recipe via \(z\)-extensions | D′ |

### Steps proved in this note

Lemmas 1.1–1.4, the reduction in Theorem A from the cited rank-three and rank-\(\ge4\) inputs, the parameter and WD statement in Theorem C(ii), all local verifications for Theorem D, the synchronization argument of Theorem D′, and Proposition 6.1.

### Steps not proved

- **O1.** Local generic injectivity modulo \(\theta_v\) at nonsquare places when the support is not toral (§6.1).
- **O2.** Synchronization for general nonsquare transfers (§6.2). In particular, Open statement 6.3 for the test family T is not proved.
- **O3.** Oriented reciprocity in the square case (§3.3).
- **O4.** For a nonsquare multiplier \(\mu\), the symmetric-square sign comparison for \(\mu\)-orthogonal blocks. G2 covers only Tate-power multipliers, and Lemma 1.2 shows that a nonsquare \(\omega\) is never of the form \(\kappa^2\lvert\cdot\rvert^w\). Theorem D proves its poles directly instead.

## 1. Four lemmas

Let \(F\) be a number field, \(V=\mathbb H^{n-1}\perp(E,cN_{E/F})\) with \(E/F\) quadratic étale of character \(\delta\), \(H=\mathrm{SO}(V)\) and \(G=\mathrm{GSpin}(V)\). The Clifford projection \(q:G\to H\) has kernel the connected scalar center \(Z^\circ\simeq\mathbf G_m\), and the Clifford norm \(\nu\) satisfies \(\nu|_{Z^\circ}=(\cdot)^2\). Write \(\omega\) for the character of \(Z^\circ(\mathbf A_F)\) and \(\theta\) for a rational datum-preserving reflection, as in [the square note](even-gspin-square.md).

**Lemma 1.1 (square criterion).** A Hecke character \(\omega\) of \(F\) is the square of a Hecke character if and only if \(\omega_v(-1)=1\) for every place \(v\). The set \(S_\omega=\{v:\omega_v(-1)=-1\}\) is finite, has even cardinality, and every \(v\in S_\omega\) is a place where \(\omega_v\) has no square root.

*Proof.* By Pontryagin duality, the squares in the character group of \(C_F=F^\times\backslash\mathbf A_F^\times\) form the annihilator of \(C_F[2]\). If \(x\in\mathbf A_F^\times\) has \(x^2=f\in F^\times\), then \(f\) is a local square everywhere, hence a global square \(b^2\) (the Hasse principle for squares; Grunwald–Wang does not affect exponent two). Thus \(x/b\in\prod_v\{\pm1\}\), and \(C_F[2]\) is the image of \(\prod'_v\{\pm1\}\). The annihilator condition is \(\omega_v(-1)=1\) for all \(v\). Finiteness holds because unramified characters are trivial on \(-1\), and evenness because \(\prod_v\omega_v(-1)=\omega(-1)=1\). Locally, \(\omega_v\) is a square if and only if it is trivial on \(F_v^\times[2]=\{\pm1\}\). \(\square\)

**Lemma 1.2 (\(L\)-algebraic squares).** An \(L\)-algebraic \(\omega\) is a square if and only if \(\omega=\kappa^2\lvert\cdot\rvert^{w}\) with \(\kappa\) \(L\)-algebraic and \(w\in\mathbf Z\). The pair \((\kappa,w)\) is unique up to \((\kappa,w)\mapsto(\kappa\kappa_0\lvert\cdot\rvert^{j},w-2j)\) with \(\kappa_0^2=1\).

*Proof.* At a complex place \(\omega_v(z)=z^{a}\bar z^{b}\) with \(a,b\in\mathbf Z\), and \(\omega_v(-1)=(-1)^{a+b}\). At a real place \(\omega_v=\operatorname{sgn}^{e}\lvert\cdot\rvert^{a}\), and the square condition forces \(e=0\). An algebraic Hecke character has a common weight \(a_\sigma+b_\sigma\), so the parity of the exponents is uniform. Choose \(w\) of that parity. Then \(\omega\lvert\cdot\rvert^{-w}\) has even exponents and is still a square by Lemma 1.1. Any square root \(\kappa\) has algebraic infinity type, because \(\mathbf C^\times\) has no nontrivial continuous character of order two and the real components are determined up to sign by \(\kappa_v^2\). \(\square\)

The earlier square note asked for an \(L\)-algebraic \(\eta\) with \(\eta^2=\omega\), which is the case \(w\) even. Over \(\mathbf Q\), \(\omega=\lvert\cdot\rvert\) is a square but has no \(L\)-algebraic square root.

**Lemma 1.3 (odd blocks force squares).** Let \(r\) be irreducible of odd dimension \(d\) with a nondegenerate symmetric form of multiplier \(\mu\). Then \(\mu=(\det r\cdot\mu^{-(d-1)/2})^2\). The same holds locally. Consequently:

1. If \(\omega\) is not a square, every global block of a \(\mu\)-orthogonal multiplicity-free \(R\) is even-dimensional. The orthogonal similitude class of \(R\) then splits into **two** connected classes.
2. At every \(v\in S_\omega\), every self-paired local constituent is even-dimensional, so every local orthogonal similitude class splits.

*Proof.* Taking determinants of \(r^tJr=\mu J\) gives \((\det r)^2=\mu^d\). For multiplicity-free \(R=\bigoplus r_i\), the similitude centralizer consists of scalars \(x_i\) with \(x_i^2=\mu\). Its orientation sign is \(\prod_i(x_i/\sqrt\mu)^{\dim r_i}\), which is always \(+1\) when every \(\dim r_i\) is even. Locally, the multiplicity-space form on an even-dimensional constituent is symmetric or alternating, and a reflection in it has determinant \(+1\) on the total space. \(\square\)

**Lemma 1.4 (the volume element).** Let \(z_V=e_1\cdots e_{2n}\) for a rational orthogonal basis. Then \(z_V\in G(F)\) is central, \(q(z_V)=-I\), and \(z_V^2=(-1)^n\prod_iq(e_i)\in Z^\circ(F)\). Every rational reflection \(\theta\) satisfies \(\theta(z_V)=-z_V\). Hence, for any irreducible \(\pi_v\) with central character \(\omega_{\pi_v}\),
\[
\omega_{\pi_v^\theta}(z_V)=\omega_v(-1)\,\omega_{\pi_v}(z_V).
\]
In particular \(\pi_v^\theta\not\simeq\pi_v\) at every \(v\in S_\omega\), and \(\pi^\theta\not\simeq\pi\) globally whenever \(\omega\) is not a square.

*Proof.* \(z_V\) anticommutes with \(V\) in even dimension, so it lies in \(C^+(V)^\times\), normalizes \(V\) and is central in \(C^+(V)\). Conjugation by an anisotropic vector anticommutes with \(z_V\). The check script verifies these identities exactly for \(n=2,3,4\) on nonsplit diagonal forms. \(\square\)

For square \(\omega\), the two classes \(\pi,\pi^\theta\) have the **same** full central character. This difference between the two cases is used in §3.3 and §5.3.

## 2. Theorem A: square multipliers in every rank

Fix \(n\ge3\), \(E/F\) quadratic étale, a rational Whittaker datum \(\mathfrak w\), and a datum-preserving rational reflection \(\theta\). For \(n=4\), \(E\) determines the form with the vector node fixed; trialitarian forms are excluded. Let \(\omega\) be an \(L\)-algebraic square with Galois partner \(\mu\), and write \(\omega=\kappa^2\lvert\cdot\rvert^{w}\) as in Lemma 1.2.

**Theorem A.** Assume G1–G3 and the named results N1, N2 and N6. There is a bijection between:

- continuous geometric sections \(\rho:\Gamma_F\to{}^LG(\overline{\mathbf Q}_\ell)\) whose standard representation \(R\) is a multiplicity-free sum of distinct absolutely irreducible \(\mu\)-orthogonal blocks with \(\det R=\mu^n\delta\), modulo \(\widehat G\)-conjugacy and the dual outer involution; and
- isomorphism classes of globally \(\mathfrak w\)-generic cuspidal representations of \(G(\mathbf A_F)\) with character \(\omega\) on \(Z^\circ(\mathbf A_F)\) and \(L\)-algebraic standard transfer, modulo \(\theta\).

Both sides are parametrized by unordered collections of distinct unitary-up-to-twist cuspidal \(\Pi_i\) on \(\mathrm{GL}_{m_i}\) with \(\Pi_i\simeq\Pi_i^\vee\otimes\omega\), \(\prod_i\omega_{\Pi_i}=\omega^n\delta\), and a pole at \(s=1\) of \(L^S(s,\Pi_i,\operatorname{Sym}^2\otimes\omega^{-1})\). Each \(\theta\)-orbit contains one class if some \(m_i\) is odd, and otherwise one or two classes according to whether every local factor is \(\theta\)-fixed. Under G4 and pairing-compatible realization, at every finite place the transported parameter satisfies
\[
[\iota\,\mathrm{WD}(R_v)^{F\text{-ss}}]_{\mathrm{GO}_{2n}(\mathbf C)}=[\operatorname{Std}\circ(\eta_v\cdot\phi_{\sigma_v})]_{\mathrm{GO}_{2n}(\mathbf C)},\qquad \eta=\kappa\lvert\cdot\rvert^{w/2},
\]
with monodromy retained. Here \(\sigma=(\pi\otimes\eta^{-1}\circ\nu)\circ q^{-1}\) is the descended orthogonal representation and \(\phi_{\sigma_v}\) its Arthur/Atobe–Gan parameter.

*Proof.*

1. **Transport.** The proof of [square note §1](even-gspin-square.md#1-reduction-to-the-orthogonal-group) is independent of rank. It uses only Hilbert 90 for \(Z^\circ\), triviality of \(\nu\) on unipotent radicals, the lift of the reflection to the Clifford algebra, and the dual formula \((b,z,w)\mapsto(zb,w)\). It does not use algebraicity of \(\eta\). Here \(\eta=\kappa\lvert\cdot\rvert^{w/2}\) is a Hecke character with \(\eta^2=\omega\). The twist \(\pi\otimes\eta^{-1}\circ\nu\) is trivial on \(Z^\circ(\mathbf A_F)\) and descends through \(q\). So \(\pi\mapsto\sigma\) is a bijection onto the globally \(\mathfrak w\)-generic cuspidal representations of \(H(\mathbf A_F)\). It preserves the fixed datum and is \(\theta\)-equivariant. Its standard transfer is \(\Pi\otimes\eta^{-1}\).
2. **Orthogonal input.** For \(n=3\) use [square note §2](even-gspin-square.md#2-the-rank-three-and-rank-four-orthogonal-input). For \(n\ge4\) use the automorphic half of [quasi-split SO, §§3.3 and 4](quasi-split-even-orthogonal.md#4-from-genericity-to-one-rational-global-outer-orbit), applied to the unitary self-dual blocks \(\Pi_i\otimes\eta^{-1}\). None of those automorphic steps uses \(L\)-algebraicity. The image is the stated collection, and the fiber over it is one rational outer orbit, of size given by the [Atobe–Gan case table](quasi-split-even-orthogonal.md#42-multiplicity-inside-the-selected-product).
3. **Arithmetic blocks.** Put \(r'_i=r_i\otimes\lambda_\kappa^{-1}\) and \(\Pi'_i=\Pi_i\otimes\kappa^{-1}\). Then \(r'_i\) is \(L\)-algebraic, geometric, and carries a symmetric form with multiplier a Tate power \(\epsilon_{\rm cyc}^{a}\), \(a=\pm w\) in the chosen normalization. Apply G2 at exponent \(a\). The pole of \(L^S(s,\Pi_i,\operatorname{Sym}^2\otimes\omega^{-1})=L^S(s,\Pi'_i,\operatorname{Sym}^2\otimes\lvert\cdot\rvert^{-w})\) at \(s=1\) is then equivalent to the existence of the symmetric \(\mu\)-form on \(r_i\), by the [Jacquet–Shalika argument](quasi-split-even-orthogonal.md#the-square-sign-comparison) applied to the lift of \(\Pi'_i\). Schur's lemma and square roots of scalars make the \(\mu\)-orthogonal realization of \(R\) unique up to orthogonal similitude. The section is recovered as in [square note §1](even-gspin-square.md#1-reduction-to-the-orthogonal-group).
4. **Finite WD.** Combine the transported local parameter from [square note §3](even-gspin-square.md#3-exact-transported-finite-comparison) with [SO note §5](quasi-split-even-orthogonal.md#5-all-finite-places). The polynomial square-root correction of a GL intertwiner works for any common multiplier.
5. **Independence of choices.** Changing \((\kappa,w)\) as in Lemma 1.2 changes \(\eta\) by a quadratic \(\kappa_0\), and [square note §3](even-gspin-square.md#3-exact-transported-finite-comparison) shows the final transport is unchanged. \(\square\)

**What is new relative to the GSpin₆/₈ note.** The rank range is now every \(n\ge3\), and odd \(w\) is allowed. For example, over \(\mathbf Q\), sums of tensor products \(\rho_{A_i}\otimes\sigma_i\) of elliptic-curve representations with determinant-one dihedral Artin representations have multiplier \(\epsilon_{\rm cyc}^{-1}\). That multiplier corresponds to \(\omega=\lvert\cdot\rvert\), which is a square but has no \(L\)-algebraic square root.

**Consistency with Gee–Taïbi.** [Gee–Taïbi, Theorem 2.6.1](https://arxiv.org/pdf/1807.03988#page=15) records the same twisting reduction for their Conjectures 2.4.1, 2.5.3 and 2.5.6 when the similitude character is a square. Theorem A is the generic multiplicity-free arithmetic version of that reduction. The fixed-datum, one-orbit statement and the transported WD comparison are the additions.

## 3. Audit: published results, outer conjugation and orientation

### 3.1. What each result gives

| Result | Even GSpin scope | Square / nonsquare | Sees orientation? | Role here |
|---|---|---|---|---|
| [Hundley–Sayag](https://arxiv.org/pdf/1110.6788#page=39), even descent | Quasi-split \(\mathrm{GSpin}^\chi_{2n}\), \(n\ge2\), blocks of **even** degree | Hypothesis: \(\omega\) **not** a square | No. The descent space is \(\theta\)-stable and contains both \(\pi\) and \(\pi^\theta\) ([monomial note §2](quadratic-even-gspin-monomial.md#2-descent-and-the-rational-reflection)). No irreducibility or uniqueness | Existence in C, D, T |
| Ordinary SO descent (GRS/Soudry) after twisting | All \(n\) | Square only | No | Existence in A |
| [Asgari–Shahidi](https://arxiv.org/pdf/1101.3467#page=10) transfer and image | Split and quasi-split, all \(n\) | Both | No. \(\operatorname{Std}\circ\widehat\theta\simeq\operatorname{Std}\) in GL, so \(\pi\) and \(\pi^\theta\) have the same transfer. Exceptional set is a finite set of finite places | A, C, D, T |
| [Asgari–Cogdell–Shahidi](https://arxiv.org/pdf/1412.6191#page=6) local transfer | Generic supercuspidals, split and nonsplit | Both | No. No injectivity claimed | Residual exclusion |
| [Heiermann–Kim](https://arxiv.org/pdf/1312.6482#page=11) generic parameters | **Split** GSpin only; even case "similar to the odd case" (Thms 4.7–4.8) | Both | The parameter is constructed so that it factors through the L-group. No GSO- versus GO-class is selected. No injectivity | Not needed. Theorem C(ii) builds the parameter directly |
| [Asgari–Choiy](https://arxiv.org/abs/1510.02553) LLC | \(\mathrm{GSpin}_4,\mathrm{GSpin}_6\) and inner forms | Both | **Yes**, through \(\mathrm{GL}_2\times\mathrm{GL}_2\) and \(\mathrm{GL}_4\times\mathrm{GL}_1\) | Rank \(\le3\) only |
| [Gee–Taïbi §2](https://arxiv.org/pdf/1807.03988#page=11) | Conjectural Arthur classification for \(\mathrm{GSpin}^\alpha_{2n}\) (Conj 2.4.1, 2.5.3, 2.5.6) | **Proved for square \(\chi\)** (Thm 2.6.1); for nonsquare \(\chi\) only \(\mathrm{GSpin}_5\) and \(N\le3\) | No by design. Packets are of \(\{1,\delta\}\)-orbits, the Hecke algebra is \(\delta\)-stable, and \(\widetilde\Psi\) "only sees orbits … under outer conjugation" ([after Def 2.5.2](https://arxiv.org/pdf/1807.03988#page=13)) | Benchmark for O2 |
| Arthur; [Atobe–Gan](https://arxiv.org/pdf/1602.01297#page=10) | Quasi-split \(\mathrm{SO}_{2n}\) | Trivial similitude | Weak LLC up to \(\sim_\epsilon\), i.e. up to \(\mathrm{O}(V)\) (Desideratum 3.2) | A |
| [Chen–Zou](https://arxiv.org/abs/2103.07956), AMF for \(\mathrm{O}_{2n}\) | Full orthogonal group, generic part | Trivial similitude | They move the ambiguity into \(\mathrm O(V)\), not orient \(\mathrm{SO}(V)\). [Peng, introduction](https://arxiv.org/pdf/2506.17907#page=1) restates that Arthur's classification is only up to \(\mathrm O(V)\)-conjugacy | Context |
| [Bin Xu](https://arxiv.org/abs/1503.04897) | \(\mathrm{GSp}(2n)\), \(\mathrm{GO}(2n)\): dual groups are GSpin, **not** GSpin groups themselves | Lifts from Sp/SO | Uses \(\Sigma_0=\langle\theta_0\rangle\)-orbits | The similitude-packet method is restriction to the derived group. For GSpin this would require Arthur for **Spin**, which is not available |

The search was run on 30 December 2026. It found no published proof of Gee–Taïbi Conjecture 2.5.6 for even GSpin with nonsquare similitude character in rank \(\ge3\). That case remains **open** here.

### 3.2. Where outer conjugation enters

All GL-side tools see the standard representation, and \(\operatorname{Std}\circ\widehat\theta\simeq\operatorname{Std}\) as GL representations. Every result built on GL alone (HS, AS, ACS, HK, CKPSS, CPSS, the `gln` package) therefore determines at most a \(\mathrm{GO}_{2n}\)-class. Arthur, Atobe–Gan and Gee–Taïbi build the outer quotient into the statement through \(\widetilde{\mathcal H}\). Chen–Zou trade it for the disconnected group. Only the exceptional isomorphisms in rank \(\le3\) and the unramified Satake isomorphism see GSO-classes intrinsically.

### 3.3. The missing orientation datum

**Square \(\omega\).** By §2, \(\pi\) and \(\pi^\theta\) share standard transfer, connected scalar and full central character (Lemma 1.4), and fixed-datum genericity. An oriented statement needs a datum that changes under \(\theta\). Unramified oriented Satake classes supply such a datum, and the Pfaffian \(P_J\) of [even-orientation §1](even-orientation.md#1-the-one-element-invariant) detects it. Nothing in the current inputs relates the oriented Satake classes of \(\pi\) to those of one global oriented \(\rho\). That relation is **O3**.

Moreover, the [split SO₆ collision](SO6-ALL-PLACE-COLLISION.md#main-theorems-unconditional--without-gln-and-without-arthur) gives two globally nonconjugate oriented parameters that are \(\mathrm{SO}_6(\mathbf C)\)-conjugate at every place and realize one abstract representation twice. So in the square case the orientation datum is **global**: even a complete oriented local correspondence would not make oriented classes correspond bijectively to isomorphism classes. The correct automorphic object is the multiplicity space. This is why Theorem A, like the SO note, is stated modulo one rational involution.

**Nonsquare \(\omega\).** By Lemma 1.4 the full central character evaluated on \(z_V\) changes exactly at \(S_\omega\) under \(\theta\). On the dual side, the Borel–Langlands central character of an oriented parameter changes the same way. So the center carries a genuine orientation datum at the nonsquare places. Section 5.3 shows that this datum removes the outer quotient on the family of Theorem D.

## 4. Nonsquare: structure and the two-class criterion

### 4.1. Unconditional structure

Let \(\omega\) be a nonsquare unitary Hecke character, and let \(\tau=\boxplus_i\tau_i\) be a sum of distinct unitary cuspidal \(\omega^{-1}\)-orthogonal blocks with \(\prod_i\omega_{\tau_i}\omega^{-n_i}=\delta\). Let \(C(\tau)\) be the set of fixed-datum generic cuspidal classes on \(G(\mathbf A_F)\) with scalar character \(\omega\) and weak transfer \(\tau\).

1. \(C(\tau)\ne\varnothing\) by N3. Lemma 1.3 forces every block to have even degree, matching the HS hypothesis.
2. \(\theta\) acts freely on \(C(\tau)\), and the full central characters of \(\pi,\pi^\theta\) differ exactly at \(S_\omega\) (Lemma 1.4).
3. For \(v\notin S_\omega\), choose a local square root \(\eta_v\) of \(\omega_v\). Then \(\pi_v\otimes\eta_v^{-1}\circ\nu\) descends to \(H(F_v)\). For \(v\in S_\omega\) no twist exists. The restriction of \(\pi_v\) to the image of \(\mathrm{Spin}(V)(F_v)\) is nontrivial on \(\ker(\mathrm{Spin}\to\mathrm{SO})\). Dually, the projective parameter in \(\mathrm{PSO}_{2n}(\mathbf C)\) has no lift to \(\mathrm{SO}_{2n}(\mathbf C)\). No result of Arthur type for \(\mathrm{SO}\) applies to these places.

### 4.2. Theorem C

Work over \(F=\mathbf Q\), with \(E=\mathbf Q(\sqrt{21})\), \(\delta=\omega=\chi_{21}\), \(S_\omega=\{3,7\}\) and \(G=\mathrm{GSpin}^\delta_{2n}\), \(n\ge3\). Let \(\tau\) be as in [monomial Theorem 1](quadratic-even-gspin-monomial.md#1-a-sufficient-local-criterion-in-arbitrary-rank), with \(\omega_\tau=\delta^{n+1}\) and all twisted symmetric-square poles.

A **slot** at \(v\) is an element of the supercuspidal support of \(\tau_v\), as a multiset of irreducible supercuspidal representations of general linear groups with exact exponents. A character slot \(\lambda\) is **self-paired** if \(\lambda^2=\delta_v\).

| Place | Hypothesis on slots |
|---|---|
| Split finite | All slots are characters; every self-paired character has even multiplicity; at least one slot is self-paired |
| Inert unramified | All slots are unramified characters |
| \(3,7\) | \(2n-2\) character slots and one irreducible \(\operatorname{Ind}_{E_v}\xi_v\), with \(\xi_v\) of conductor one extending \(\delta_v\) |
| Real | Tempered parameter with an irreducible orthogonal constituent of odd dimension |

No assumption is made on Deligne monodromy.

**Theorem C.** Under N3–N6:

1. \(C(\tau)=\{\pi,\pi^\theta\}\) has exactly two elements. They coincide locally off \(\{3,7\}\), differ at \(3\) and at \(7\), have distinct full central characters, and both occur in the HS descent space.
2. Suppose also that every \(\tau_v\) is tempered and that every self-paired Steinberg string \(\mathrm{St}_k(\chi)\) with \(k>1\) occurs with even multiplicity. Then at each finite \(v\), \(\pi_v\) is the unique generic constituent of a unitary induction \(I(\tau_M)\). Here \(\tau_M\) is a tempered generic representation of a Levi \(M\simeq\prod_j\mathrm{GL}_{k_j}\times T_0\), with Steinberg factors and a terminal torus, and it is determined by \(\tau_v\) up to the relative Weyl group. With \(\phi_{\pi_v}:=\iota_M\circ\mathrm{LLC}_M(\tau_M)\),
\[
\boxed{\operatorname{Std}\circ\phi_{\pi_v}\simeq\operatorname{rec}_v(\tau_v)}
\]
as Frobenius-semisimple WD representations, with monodromy retained. The GSO-class of \(\phi_{\pi_v}\) is well defined. It equals the GO-class for \(v\ne3,7\), and at \(3,7\) the local reflection exchanges the classes of \(\pi_v\) and \(\pi_v^\theta\).

*Proof of 1.* Follow [monomial §§2–4](quadratic-even-gspin-monomial.md#2-descent-and-the-rational-reflection), with three changes.

- **Slots.** Replace "character slots of the zero-monodromy GL parameter" by the supercuspidal support. The character-test divisor in [monomial (3)](quadratic-even-gspin-monomial.md#32-degree-one-support-and-the-residual-rank) is computed from \(\gamma\)-factors. These are multiplicative in the support and blind to monodromy, and the injectivity of \(\lambda\mapsto[a^{-1}]-[q^{-1}a^{-1}]\) recovers each character with its exact exponent. The counting, the residual exclusion and the terminal-torus analysis of §§3.2–3.3 then apply verbatim. Residual supercuspidal transfers are unitary (ACS) and contribute self-paired characters once each.
- **Local uniqueness.** [Monomial §4](quadratic-even-gspin-monomial.md#4-local-uniqueness-and-rational-synchronization) uses only the Weyl orbit of the inducing data and Rodier uniqueness of the generic constituent of a principal series, both independent of monodromy.
- **Real place.** By N4 the real parameter of \(\pi_\infty\) has the given GO-class. The odd orthogonal constituent makes it \(\widehat\theta\)-fixed, hence a single GSO-class. Shelstad gives one generic member for \(\mathfrak w_\infty\), and \(\theta\) fixes it because it preserves \(\mathfrak w_\infty\) and the packet.

The synchronization at \(3,7\) by \(z_V\) is then [monomial §4](quadratic-even-gspin-monomial.md#4-local-uniqueness-and-rational-synchronization), now read through Lemma 1.4.

*Proof of 2.*

1. **Grouping slots into strings.** Temperedness writes \(\operatorname{rec}_v(\tau_v)=\bigoplus\chi\boxtimes S_k\) with unitary \(\chi\). The slots are the exponent strings. By the string lemma (checked to dimension twelve in the script), the decomposition is recovered from the slot multiset.
2. **Pairing strings.** The pairing \(\lambda\mapsto\delta_v\lambda^{-1}\) pairs a non-self-paired string \(\mathrm{St}_k(\chi)\) with \(\mathrm{St}_k(\delta_v\chi^{-1})\). By hypothesis self-paired strings of length \(>1\) also pair.
3. **Choosing a Levi.** Choose one string from each pair as a GL-block of \(M\), and put the remaining characters and the terminal factor into the torus \(T_0\). By §1 of the proof, the GSpin support of \(\pi_v\) is the corresponding Weyl orbit.
4. **Locating \(\pi_v\).** Each \(\mathrm{St}_k(\chi)\) is a constituent of the string principal series, so by induction in stages every constituent of \(I(\tau_M)\) is a constituent of the full principal series. \(I(\tau_M)\) is unitarily induced from tempered generic data, so it has a generic constituent (Rodier), and its constituents are tempered. The principal series has exactly one generic constituent, namely \(\pi_v\). So \(\pi_v\subset I(\tau_M)\) is tempered.
5. **The comparison.** By construction \(\operatorname{Std}\circ\phi_{\pi_v}\) has the strings of \(\tau_v\), so it is isomorphic to \(\operatorname{rec}_v(\tau_v)\) by the string lemma.
6. **Well-definedness.** Relative Weyl conjugation of \(\tau_M\) is inner on the dual side, so the GSO-class is well defined.

\(\square\)

## 5. Theorem D: the elliptic-curve family

### 5.1. The blocks

Let \(A\) be the elliptic curve 21a1, \(y^2+xy=x^3-4x-1\). It has discriminant \(3^4 7^2\) and \(c_4=193\), so it is multiplicative exactly at \(3\) and \(7\) (\(a_3=1\), \(a_7=-1\)) and has no CM. Let \(\operatorname{Ad}\rho_A=\operatorname{Sym}^2\rho_A\otimes\det^{-1}\), an orthogonal representation of multiplier one and weight zero. From [monomial §7.3](quadratic-even-gspin-monomial.md#73-two-different-quadratic-planes-including-mathrmgspin_10), take \(D=\mathbf Q(\sqrt{337})\), \(D'=\mathbf Q(\sqrt{7077})\), the characters \(\lambda,\lambda'\) with \(\lambda|_{\mathbf Q}=\lambda'|_{\mathbf Q}=\delta\), and the planes \(P_D=\operatorname{Ind}_D\lambda\) and \(P_{D'}=\operatorname{Ind}_{D'}\lambda'\). Put
\[
B=\operatorname{Ad}\rho_A\otimes P_D\quad(\dim 6),\qquad
R=\bigoplus_{i}R_{2h_i}\oplus B\oplus P_{D'},
\]
where the \(R_{2h_i}\) are the odd-degree large blocks of [monomial §5](quadratic-even-gspin-monomial.md#5-infinitely-many-two-block-examples). They have distinct auxiliary primes avoiding \(\{2,3,5,7,173,337\}\), and \(H=\sum h_i\) is a sum of odd integers \(\ge3\). Then \(2n=2H+8\), so \(n\in\{7,9,10,11,\dots\}\).

**Lemma 5.1.**

1. \(B\) is irreducible and \(\delta\)-orthogonal.
2. Its partner \(\Pi_B=\operatorname{AI}_D(\mathrm{BC}_D(\operatorname{Ad}\pi_A)\otimes\lambda)\) is cuspidal on \(\mathrm{GL}_6\).
3. \(L^S(s,\Pi_B,\operatorname{Sym}^2\otimes\delta^{-1})\) has a simple pole at \(s=1\).
4. \(\det R=\delta^{n}\cdot\delta\), so \(R\) defines a section of \({}^LG\).

*Proof.*

1. *Irreducibility.* \(\operatorname{Ad}\rho_A|_D\) is irreducible with no nontrivial self-twist, by open image. \(\lambda\ne\lambda^c\) by [monomial §7.3](quadratic-even-gspin-monomial.md#73-two-different-quadratic-planes-including-mathrmgspin_10). So \(\operatorname{Ad}\otimes\lambda\not\simeq\operatorname{Ad}\otimes\lambda^c\), and the induction is irreducible. Cuspidality follows the same way from Gelbart–Jacquet and Arthur–Clozel (N7).
2. *The pole.* Write \(P=P_D\), with \(\operatorname{Sym}^2P\otimes\delta^{-1}=1\oplus\operatorname{Ind}_D(\lambda/\lambda^c)\) and \(\wedge^2P\otimes\delta^{-1}=\chi_D\). At unramified places, using \(\wedge^2\operatorname{Ad}=\operatorname{Ad}\),
\[
L^S(\wedge^2\Pi_B\otimes\delta^{-1})
=L^S(\operatorname{Ad}\pi_A)\,L^S(\operatorname{Ad}\pi_A\times\operatorname{AI}(\lambda/\lambda^c))\,
\frac{L^S(\operatorname{Ad}\pi_A\times\operatorname{Ad}\pi_A\otimes\chi_D)}{L^S(\operatorname{Ad}\pi_A\otimes\chi_D)}.
\]
Every factor is a cuspidal or Rankin–Selberg \(L\)-function that is regular and nonzero at \(s=1\). The Rankin–Selberg factors are regular because \(\operatorname{Ad}\pi_A\not\simeq\operatorname{Ad}\pi_A\otimes\chi_D\), and Jacquet–Shalika/Shahidi give nonvanishing. Since \(L^S(\Pi_B\times\Pi_B^\vee)\) has a simple pole and \(\Pi_B^\vee\simeq\Pi_B\otimes\delta^{-1}\), the symmetric-square factor carries it.
3. *Determinant.* \(\det B=(\delta\chi_D)^3=\delta\chi_D\), \(\det P_{D'}=\chi_D\) and \(\det R_{2h_i}=\delta^{h_i}\). The total is \(\delta^{H+1}=\delta^{n+1}\). \(\square\)

### 5.2. Local verification

Write slots additively. The check script models every split place type in \(\mathbf Z/8\).

| Place | \(\operatorname{Ad}\rho_A\) | \(P_D\) | \(B\) and \(P_{D'}\) | Theorem C hypothesis |
|---|---|---|---|---|
| \(3\) | \(\mathrm{St}_3\) | \(\lambda_{w}\oplus\lambda_{\bar w}\) (3 splits in \(D\)) | \(\mathrm{St}_3(\lambda_w)\oplus\mathrm{St}_3(\lambda_{\bar w})\): three pairs with exponents \(\pm1,0\). \(P_{D'}\): conductor-one terminal | \(2n-2\) character slots + one induction ✓ |
| \(7\) | \(\mathrm{St}_3\) | pair (7 splits in \(D\)) | same shape | ✓ |
| Split in \(E\), split in \(D\) | unramified \((t,0,-t)\) | \(\lambda_w\oplus\lambda_w^{-1}\) | slot pairing \((i,w)\leftrightarrow(-i,\bar w)\) is fixed-point free, so self-paired multiplicities are even | ✓, with a self-paired slot supplied by the \(R_{2h_i}\) |
| Split in \(E\), inert in \(D\) (so in \(D'\)) | unramified | \(\mu\oplus\mu\gamma\), both self-paired | \(B\) contributes \(\{\mu,\mu\gamma\}\) oddly and \(P_{D'}\) contributes the same set oddly, so the total is even | ✓ |
| \(r=337\) | unramified | \(1\oplus\gamma_r\) | \(P_{D'}=1\oplus\gamma_r\); even total | ✓ |
| \(173\) | unramified | inverse quartic pair | fixed-point free | ✓ |
| Inert in \(E\) (e.g. \(2,11\)) | unramified | unramified | all slots unramified | ✓ |
| \(\infty\) | \(\operatorname{Ind}(z/\lvert z\rvert)^2\oplus\operatorname{sgn}\) | \(1\oplus1\) | \(\operatorname{sgn}\) with two-dimensional symmetric multiplicity space | odd orthogonal constituent ✓ |

The large blocks satisfy their part of the table by [monomial §§5.3 and 7.2](quadratic-even-gspin-monomial.md#53-the-local-checks). The scalar character is forced as in [monomial §7.3](quadratic-even-gspin-monomial.md#73-two-different-quadratic-planes-including-mathrmgspin_10): \(P_{D'}\) gives \(\eta^2=1\), an odd large block gives \(\eta_E=1\), and \(\delta\) does not self-twist \(B\). The last point holds because the only candidate isomorphism forces either \(\operatorname{Ad}\simeq\operatorname{Ad}\otimes\delta_D\) or \(\lambda^2=1\).

**Theorem D.** For every transfer \(\tau\leftrightarrow R\) of §5.1:

1. \(C(\tau)=\{\pi,\pi^\theta\}\) has exactly two elements, with the properties of Theorem C(1).
2. No conjectural GL input is needed. The poles are proved in Lemma 5.1, temperedness holds by Ramanujan for 21a1 and finiteness of the other images, and the local WD compatibility of the blocks with their GL partners is given by N7–N8: Carayol, Gelbart–Jacquet, Arthur–Clozel and Henniart, with Saito at \(p=\ell\). So for every finite \(v\),
\[
[\iota\,\mathrm{WD}(R_v)^{F\text{-ss}}]_{\mathrm{GO}_{2n}}=[\operatorname{Std}\circ\phi_{\pi_v}]_{\mathrm{GO}_{2n}}
\]
with \(\phi_{\pi_v}\) as in Theorem C(2). At \(v=3,7\) the monodromy has exactly two nilpotent Jordan blocks of size three.

*Proof.* Theorem C applies by §5.2. Self-paired strings of length \(>1\) cannot occur. At \(3,7\) no character is self-paired, and elsewhere \(\operatorname{Ad}\rho_A\) is unramified. GL WD compatibility for \(\operatorname{rec}_v(\tau_v)\) and the GO-upgrade by the polynomial square-root argument give the arithmetic equality. \(\square\)

### 5.3. Theorem D′: orientation from the center

Let \(\rho\) and \(\widehat\theta\rho\) be the two oriented sections attached to \(R\) (Lemma 1.3, since all blocks are even). For \(v\ne3,7\) the local GO-class is \(\widehat\theta\)-fixed, so the oriented class is determined. At \(3,7\) the oriented class of \(\pi_v\) is that of \(\phi_{\pi_v}\).

**Theorem D′.** Assume N9. For each oriented \(\rho\), exactly one of \(\pi,\pi^\theta\) has oriented local parameter equal to \(\rho_v\) at **every** place. It is the one whose full central character equals the Galois central character \(c_\rho\) on \(Z_G(\mathbf A)\).

*Proof.*

1. **The Galois central character.** Let \(S=\operatorname{Res}_{E/\mathbf Q}\mathbf G_m\supset Z_G\), with \(z_V\mapsto\sqrt{c_V}\), and let \(\widetilde G=(G\times S)/Z_G\), which has connected center \(S\). Lift \(\rho\) geometrically to \({}^L\widetilde G\) (Patrikis). Let \(c_\rho\) be the restriction to \(Z_G(\mathbf A)\) of the Hecke character of \(S\) attached to the central projection of the lift. It is independent of the lift and is trivial on \(Z_G(\mathbf Q)\).
2. **Local compatibility.** At each \(v\) its component is the Borel–Langlands central character of \(\rho_v\). For the principal-series and tempered-induced \(\pi_v\) of Theorem C(2), and for the real packet, this equals \(\omega_{\pi_v}\) once the oriented classes agree. For tori and \(\mathrm{GL}\) this is LLC compatibility with central characters.
3. **Mismatch signs.** Off \(\{3,7\}\) oriented agreement is automatic. Write \(\epsilon_v\in\{\pm1\}\) for the sign of \(\omega_{\pi_v}(z_V)/c_{\rho,v}(z_V)\). By Lemma 1.4 and its dual, \(\epsilon_v=-1\) exactly when the oriented classes disagree at \(v\in\{3,7\}\).
4. **Product formula.** Both \(\omega_\pi\) and \(c_\rho\) are trivial on the rational element \(z_V\), so \(\epsilon_3\epsilon_7=1\). \(\square\)

## 6. The minimal nonsquare obstruction

Fix a nonsquare \(\omega\), \(\tau\) as in §4.1, and \(\pi\in C(\tau)\). For each \(v\) let \([\pi_v]=\{\pi_v,\pi_v^{\theta}\}\).

### 6.1. Local input O1

**O1(\(v\)).** Every generic \(\pi'_v\) with scalar character \(\omega_v\) and the same local transfer as \(\pi_v\), meaning the same \(\gamma(s,\pi'_v\times\rho)\) for all supercuspidal \(\rho\), lies in \([\pi_v]\).

Status of O1:

- **Proved for \(v\notin S_\omega\).** Twist by a local square root and use N1. Over \(\mathbf Q\), the character tests of Theorem C give O1 directly for toral supports.
- **Proved for \(v\in S_\omega\) with toral support** (Theorem C).
- **Open in general for \(v\in S_\omega\).** These are genuine Spin-type local factors. The [odd analogue](odd-gspin-nonsquare.md#8-the-remaining-higher-rank-question) is open for the same reason. Asgari–Choiy covers residual rank \(\le3\) after an exact-support reduction, which is not carried out here.

### 6.2. Global input O2

**O2(\(\tau\)) (synchronization).**
\[
\sum_{\sigma\in\bigotimes'_v[\pi_v]} m_{\rm cusp}(\sigma)\le 2 .
\]

The nonsquare case of Gee–Taïbi Conjectures 2.4.1, 2.5.3 and 2.5.6 implies O2, together with the normalization that the fixed-datum generic member of a tempered local packet has trivial character. For generic \(\tau\) with all \(N_i\) even (forced by Lemma 1.3), Conjecture 2.5.6 gives \(m_\psi=2\). The generic product is then an allowed product, and since the sum is over \(\{1,\delta\}\)-orbits it equals \(2\).

**Proposition 6.1.** Assume O1 at every \(v\in S_\omega\) and O2(\(\tau\)). Then \(C(\tau)=\{\pi,\pi^\theta\}\). Together with Theorem A, this gives the automorphic half of the generic multiplicity-free correspondence modulo one rational outer involution in every rank \(n\ge3\) and for all \(\omega\). The two-way arithmetic statement for nonsquare \(\omega\) additionally needs O4 and G1, G3 and G4. Wherever the analogue of Theorem C(2) is available, the WD comparison follows.

*Proof.* By O1 at \(S_\omega\) and its proved form off \(S_\omega\), \(C(\tau)\subset\bigotimes'_v[\pi_v]\). This product contains \(\pi\) and \(\pi^\theta\), which are distinct by Lemma 1.4. O2 leaves no room for others. \(\square\)

**Why O2 is minimal.**

- O2 is exactly what remains once local injectivity is known. The two known cases are \(|S_\omega|=2\) and \(\pi_v\simeq\pi_v^\theta\) for all \(v\notin S_\omega\), where Lemma 1.4 gives O2 (Theorem C).
- It is a statement about one product of local outer classes, not a full classification.
- It cannot come from twisting. The twisting route of Theorem A and of Gee–Taïbi Theorem 2.6.1 needs \(\omega=\eta^2\), and §4.1(3) shows the obstruction is intrinsic.
- It cannot come from the HS descent, which is \(\theta\)-stable with no irreducibility statement.
- It cannot come from GL-based results, which are \(\theta\)-blind (§3.2).
- Restriction to the derived group, the method of Gee–Taïbi for \(\mathrm{GSpin}_5\) and of Xu, would need Arthur's classification for \(\mathrm{Spin}_{2n}\). That is available only when \(\mathrm{Spin}_{2n}\) is classical, which in the range \(n\ge3\) never happens.

**Two triggers.**

1. \(|S_\omega|\ge4\). For example \(\omega=\chi_{4389}\), \(4389=3\cdot7\cdot11\cdot19\), has \(S_\omega=\{3,7,11,19\}\) (checked). Central characters then leave \(8\) candidate classes in \(4\) outer orbits, even with no moving square place.
2. Square places where \(\pi_v\not\simeq\pi_v^\theta\). Each one doubles the count.

### 6.3. Test family T

On \(\mathrm{GSpin}^{\chi_{21}}_8\), take \(R_T=B\oplus P^\kappa_{D'}\). Here \(P^\kappa_{D'}=\operatorname{Ind}_{D'}(\lambda'\kappa)\), and \(\kappa=\mu\otimes\mu^{-1}\) at the two places of \(D'\) over \(s'=41\), with \(\mu\) quartic on \(\mathbf F_{41}^\times\). The prime \(41\) is the least prime \(\equiv1\pmod4\) that splits in \(E\), \(D\) and \(D'\) and at which the residue ratios of \(u'=673+8\sqrt{7077}\) and \(z=337+4\sqrt{7077}\) are fourth powers (checked). So \(\kappa\) kills the units, \(\kappa|_{\mathbf Q}=1\), and \(\lambda'\kappa\) is still trivial at \(337\).

**Proposition 6.2.**

1. \(C(\tau_T)\supset\{\pi,\pi^\theta\}\), and \(\pi^\theta\not\simeq\pi\).
2. O1 holds at every place, so \(C(\tau_T)\subset\bigotimes'_v[\pi_v]\).
3. The set \(M\) of square places \(v\) with \(\pi_v\not\simeq\pi_v^\theta\) has positive Dirichlet density.
4. Consequently the candidates are \(\pi^{(T)}\) for finite \(T\subset M\cup\{3,7\}\) with \(|T\cap\{3,7\}|\) even. Only \(\pi\) and \(\pi^\theta\) are known to be automorphic.

*Proof.* The rows of §5.2 for \(B\) and \(P_{D'}\) apply. The checked parity model covers every split place type, and at \(41\) the twisted plane is a fixed-point-free ramified pair. Theorem C's injectivity argument (proof of part 1) does not use the self-paired-slot hypothesis, which only serves \(\theta\)-fixedness. This gives (1) and (2).

For (3), take \(v\) split in \(E\), \(D\) and \(D'\), with \(\lambda_w(\mathrm{Frob})\) of order \(4\) and \((\lambda'\kappa)_w(\mathrm{Frob})^2\ne1\). Then no slot is self-paired. A slot \(a\lambda_w\) with \(a=\alpha/\beta\) would need \(a_v(A)^2=2v\), which is impossible. Two \(W(D_4)\)-orbits remain. The characters \(\lambda\circ N\) and \((\lambda'\kappa)\circ N\) on \(ED\) are quartic on the units at \(173\) and at \(41\) respectively, and each is unramified at the other prime. So their joint image contains \((i,i)\), and Chebotarev for the ray class field of \(ED\) gives positive density. \(\square\)

**Open statement 6.3.** \(C(\tau_T)=\{\pi,\pi^\theta\}\). This is equivalent to O2(\(\tau_T\)) and follows from the nonsquare generic case of Gee–Taïbi Conjecture 2.5.6. T is a clean test: existence, transfer, local injectivity, parity and scalar data are all established, and only synchronization is missing.

## 7. Checks and scope

`python3 check_even_gspin_extension.py` (standard library, under one second) verifies:

- the Clifford identities of Lemma 1.4 for \(n=2,3,4\);
- the square criterion of Lemma 1.1, by brute force over Dirichlet characters, and the sets \(S_\omega\);
- the parity lemmas of Lemma 1.3;
- the string lemma to dimension twelve;
- the synchronization counts;
- the invariants and reduction types of 21a1, together with \(a_p^2\ne2p\) for \(p<200\);
- all splitting data;
- the self-paired parity of \(B\oplus P_{D'}\) at every split place type, and the absence of self-paired slots in T;
- the auxiliary prime \(41\).

The automorphic arguments are paper proofs.

Scope:

- Theorem A is conditional on the GL inputs and holds modulo one rational involution.
- Theorems C and D are unconditional modulo the named results.
- D′ adds N9.
- O1 in general, O2 in general and O3 are open.
- No enhanced GSpin LLC, nongeneric packet statement, or Lean verification is claimed.
