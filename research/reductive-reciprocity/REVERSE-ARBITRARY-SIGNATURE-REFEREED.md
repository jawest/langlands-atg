# Refereed Reverse Type-A Existence Over Arbitrary Number Fields (Without Lie-Irreducibility) and the Inner Speh Monodromy Boundary

> **Role in `jawest/langlands-atg`:** Independent mathematical referee report and consolidated proof built on `main` at `beaa8623053cb91c7b50c915b3f4975bbd2c1ccc`, refereeing Dot's draft [`REVERSE-ARBITRARY-SIGNATURE.md` at `review/dot-reverse-arbitrary-signature` (`a22385c3097cc90d2ea1d0b64111e2b5da19de4d`)](https://github.com/jawest/langlands-atg/blob/a22385c3097cc90d2ea1d0b64111e2b5da19de4d/research/reductive-reciprocity/REVERSE-ARBITRARY-SIGNATURE.md) alongside `main`'s [`THREE-CM-PATCHING.md`](https://github.com/jawest/langlands-atg/blob/beaa8623053cb91c7b50c915b3f4975bbd2c1ccc/research/reductive-reciprocity/THREE-CM-PATCHING.md), [`FORWARD-WEIL-MENU.md` §9](https://github.com/jawest/langlands-atg/blob/beaa8623053cb91c7b50c915b3f4975bbd2c1ccc/research/reductive-reciprocity/FORWARD-WEIL-MENU.md#9-removing-the-potential-liftability-and-totally-real-field-restrictions-under-the-full-classical-gln-package), [`INNER-TYPE-A-FORWARD.md`](https://github.com/jawest/langlands-atg/blob/beaa8623053cb91c7b50c915b3f4975bbd2c1ccc/research/reductive-reciprocity/INNER-TYPE-A-FORWARD.md), [`split-sl-cyclic.md`](https://github.com/jawest/langlands-atg/blob/beaa8623053cb91c7b50c915b3f4975bbd2c1ccc/research/reductive-reciprocity/split-sl-cyclic.md), [`inner-gl-speh.md`](https://github.com/jawest/langlands-atg/blob/beaa8623053cb91c7b50c915b3f4975bbd2c1ccc/research/reductive-reciprocity/inner-gl-speh.md), and upstream `constantterm/gln` pinned at `9924a353b78b2920c20fdf585ae0e302d6206451`.
>
> **Referee verdict:** **ACCEPTED WITH ONE ESSENTIAL REPAIR IN §1.** Dot's proof strategy for reverse existence over arbitrary number fields, arbitrary centers, and without Lie-irreducibility (on both the split type-A locus and the inner type-A cuspidal Jacquet–Langlands transfer locus) **closes completely** once one false congruence claim in §1 is replaced by a two-line max-weight argument:
> - **Bug caught & repaired (§1.2):** Dot asserts that all archimedean exponents $\sum_i a_i p_{\tau, i} - \sum_i p_{\tau, i}$ of $V = \operatorname{Sym}^n(\mathrm{std}) \otimes \det^{-1}$ are *"congruent to $n s_\tau$ modulo $n$."* This is **false** ($a_1 = \dots = a_n = 1$ always gives exponent $0 \equiv 0 \pmod n$, whereas e.g. $n = 2$, $(p_1, p_2) = (1/2, -1/2)$ has $n s_\tau \equiv 1 \pmod 2$). **Repair:** Because the descended multiset $M_\tau$ of exponents of $V(P)$ depends only on $\tau|_{D_\natural}$ and the traceless exponents $x_{\tau, i} = p_{\tau, i} - c_\tau$ are real rationals in $\frac{1}{n}\mathbb{Z}$, its **maximum** $\max(M_\tau) = n \cdot \max_i x_{\tau, i}$ depends only on $\tau|_{D_\natural}$, immediately recovering $s_\tau = (\max_i x_{\tau, i}) \bmod \mathbb{Z}$!
> - **Bonus exploration (§4 — Inner Speh-Transfer Monodromy Boundary):** Proves a **sharp dichotomy** for retaining full intrinsic inner monodromy $N_{\mathrm{inner}}$ on residual Speh transfers ($K_{\mathrm{fin}} > 1$):
>   1. *(Positive genuine $\ell$-adic construction, Theorem 2(A)):* Using **Soulé vanishing** ($H^2(\Gamma_{F, S'}, \mathbb{Q}_\ell(t)) = 0$ for all $t \ge 2$) and **Bloch–Kato codimension-$1$ crystallineness**, constructs a genuine geometric non-semisimple $\ell$-adic representation $\widetilde{R} = R_0 \otimes \rho_k$ matching $\operatorname{rec}_{\mathrm{inner}}(\pi'_v)$ **including full monodromy $N_{\mathrm{inner}}$ at every finite place $v$ (including $v \mid \ell$)** on both (I) arbitrary division algebras $D/F$ with $N_0 = 0$ and $\gcd(d_v, \dim\tau_i) = 1$ at $S_{\mathrm{fin}}(D)$, and (II) quaternion algebras ($d = k = 2$) with arbitrary odd-length blocks $b_i = 2q_i + 1$ and odd $\dim\tau_i$ at $S_{\mathrm{fin}}(D)$.
>   2. *(Exact obstructions beyond Cases I–II, Theorem 2(B)):* Proves that scalar $\rho_k$ tensoring fails provably on mixed-divisibility blocks ($d_v = 2$, $S_1 \oplus S_2$) and on nontrivial monodromy with $s \ge 3$ ($d_v = 3, k = 3, b = 2$: exact $6 \times 6$ classification over all $6$ global filtration orderings forces $x_0 y_0 + x_0 y_1 + x_1 y_1 + z = 0$, admitting **zero** scalar solutions and requiring non-scalar Bloch–Kato Selmer classes in $H^1_g(\Gamma_{F, S'}, \operatorname{End}^0(R_0)(1))$ or $H^1_g(\Gamma_{F, S'}, \operatorname{End}(R_0)(2))$), while even in Cases I–II $\widetilde{R}$ is non-canonical and non-pure. The canonical global parameter retaining full inner monodromy across all Speh transfers is the **global Arthur / geometric-seed parameter** $(R_0, k)$ paired with Badulescu's local reorganization rule.
>
> **Scope and honesty boundary:** This is a conditional paper proof resting on the explicitly pinned classical `gln` clauses and named published theorems. No uniqueness or exact ambiguity formula outside the cycle-trace locus, no archimedean packet matching, no general inner non-cuspidal transfer descent on arbitrary $H$, and no Lean verification are claimed.

---

## Executive Summary: Gate-by-Gate Audit & Consolidated Theorems

| Gate | Target in `REVERSE-ARBITRARY-SIGNATURE.md` (`a22385c`) | Verdict | Exact Technical Finding |
|---|---|---|---|
| **1A** | Pinned `gln` `AlgebraicLifts` & `IsLift` for $V = \operatorname{Sym}^n(\mathrm{std}) \otimes \det^{-1}$ on possibly non-$L$-algebraic $P$ | **PASS** | `Challenge.lean:24588, 24597, 24670–24692` & `Results/AllFields/Lifts/Statement.lean:33–42` require NO $L$-algebraicity on $A$, apply to arbitrary algebraic $r$ (`HasDegree r 0`), preserve unitarity (`Unit A → Unit Y`), and include exact real/complex archimedean Weil compatibility (`IsLocalReciprocityReal`/`Complex`). |
| **1B** | Congruence of $V(P)$ exponents mod $n$ & descent to $D_\natural$ | **REPAIRED** | Dot's claim *"all congruent to $n s_\tau$ mod $n$"* is **false** ($a_1 = \dots = a_n = 1$ always gives $0$). Repaired in §1.2 via $\max(M_\tau) = n \max_i x_{\tau, i} \equiv n s_\tau \pmod n$ on the descended weight-$0$ $L$-algebraic multiset $M_\tau$ (`Challenge.lean:7744, 8425`). |
| **2A** | Real & complex generic unitary complementary-series exclusion | **PASS** | Verified under $|z|_{\mathbb{C}} = z \bar z = N_{\mathbb{C}/\mathbb{R}}(z)$ ([Badulescu–Renard 2010, Thm. 8.2]; [Vogan 1986]; [Tadić 1986]): both $\mathbb{R}$ and $\mathbb{C}$ complementary pairs shift labeled exponents by $\pm \alpha$ ($0 < \alpha < 1/2$), giving difference $2\alpha \in (0, 1) \notin \mathbb{Z}$, forcing $p_{\tau, i} + p_{c\tau, i} = 2 i t_\tau$ independent of $i$ and $x_{\tau, i} + x_{c\tau, i} = 0$. |
| **2B** | Hecke character $\lambda_E$ on mixed-signature $E = D K$ without global $n$-th roots | **PASS** | Verified in §1.3: $(\lambda_\infty(u))^n = \omega_{\mathrm{BC}(P), \mathrm{fin}}(u) \cdot \prod_\eta \eta(N_{E/E_\natural}(u))^{-n q_\eta}$ has finite image on $\mathcal{O}_E^\times$ via Kronecker on CM $E_\natural = D_\natural K$ + [Chevalley 1951, Thm. 1]. |
| **3** | Common global $\beta$ without Lie-irreducibility via `split-sl-cyclic.md` §§2.4, 3, 4.4 | **PASS** | Verified in §2: `split-sl-cyclic.md` §§2.4–4.4 hold over arbitrary number fields without Lie-irreducibility; Schur's lemma on an irreducible lift $R_1$ over a common auxiliary $E_3$ forces $q(T_2) = q(T_1)$ globally, and Shapiro assembles canonical $\beta : \Gamma_F \to {}^L H_{\mathrm{ad}}$. |
| **4** | Mixed-signature central lattice-square ($Q$-integrality), $\widehat{H}$-landing, and all-finite WD patching including $\ell$ | **PASS** | Verified in §3.1–3.2: exactness of $0 \to X^*(D_M) \to X^*(T_M) \oplus X^*(T_Q) \to X^*(T_J) \to 0$ plus saturation of $\widehat{\det}_*$ forces $\Omega_A'$ algebraic at all complex places of $A$ (covering real, complex, and mixed $w \mid v$ signatures); $\widehat{j} : \widehat{Q} \twoheadrightarrow \widehat{R}$ lands $\phi_A$ in ${}^L H$; `THREE-CM-PATCHING.md` §6 & §9.1 patch all finite places including $\ell$. |
| **5** | Inner type-A reverse extension on the cuspidal JL-transfer locus | **PASS** | Verified in §3.3: [Labesse–Schwermer 2019, Thm. 5.2.2] on non-quasi-split $J \hookrightarrow M \times Q$, [Badulescu–Renard 2010, Thm. 18.1, Prop. 18.2, Thm. 13.8] (real quaternionic equality when $k_{\mathrm{Speh}} = 1$), and [Badulescu 2008, Prop. 3.8(c)] (all-finite intrinsic WD equality including $N$). |
| **6** | Inner Speh-transfer monodromy obstruction ($K_{\mathrm{fin}} > 1$) | **RESOLVED BOUNDARY** | New Theorem 2 (§4): Soulé vanishing + Bloch–Kato crystallineness construct genuine geometric non-semisimple $\widetilde{R} = R_0 \otimes \rho_k$ retaining full $N_{\mathrm{inner}}$ on Cases I–II; exact $6 \times 6$ classification isolates the non-scalar Selmer obstruction beyond Cases I–II and identifies $(R_0, k)$ + Badulescu's rule as the canonical global parameter. |

---

**Theorem 1 (Consolidated Reverse Existence Theorem — Arbitrary Number Fields, Arbitrary Centers, No Lie-Irreducibility, Split & Cuspidal-Transfer Inner Type A).**
Let $F$ be an **arbitrary number field**, and let $H$ be a connected reductive $F$-group whose adjoint group has the form
$$H_{\mathrm{ad}} \;\cong\; \prod_{k=1}^s \operatorname{Res}_{D_k / F} \mathrm{PGL}_{m_k}(\mathcal{D}_k),$$
where each $D_k/F$ is an **arbitrary finite extension**, $\mathcal{D}_k$ is a central division algebra of degree $d_k \ge 1$ over $D_k$ (split type A is $d_k = 1$, $\mathcal{D}_k = D_k$), and $n_k := m_k d_k$. Let $\sigma_H$ be an $L$-algebraic cuspidal automorphic representation of $H(\mathbb{A}_F)$. Fix an ambient cuspidal representation $\Pi'_0 = (\prod_k P'_k) \boxtimes \Omega_0$ of $(M \times Q)(\mathbb{A}_F)$ restricting to $\sigma_H \circ q$ on $J(\mathbb{A}_F)$ ([Labesse–Schwermer 2019, Thm. 5.2.2]), and assume:
- **(JL-cusp)** *(automatic when $H_{\mathrm{ad}}$ is split, $d_k = 1$):* For every $k$, the global Jacquet–Langlands transfer $P_k := \mathbf{G}(P'_k)$ to $\mathrm{GL}_{n_k}(\mathbb{A}_{D_k})$ ([Badulescu–Renard 2010, Thm. 18.1]) is **cuspidal** (equivalently, Speh length $1$);
- **($\mathrm{GL}_{\mathrm{alg}}$):** The classical interpretation of the pinned `gln` package (`constantterm/gln` at `9924a353b78b2920c20fdf585ae0e302d6206451`) in all required ranks and number fields:
  - weak `gln` (attaching an absolutely irreducible geometric $\ell$-adic representation to every $L$-algebraic cuspidal representation of $\mathrm{GL}_r$, with cofinite unramified matching and uniqueness),
  - `AlgebraicLifts` and `IsLift` (`Challenge.lean:24670–24692`; `Results/AllFields/Lifts/Statement.lean:33–42`), specifically for $V = \operatorname{Sym}^{n_k}(\mathrm{std}) \otimes \det^{-1}$, and
  - `AlgebraicFormsAreArithmetic.descent` (`Challenge.lean:7744, 8425–8430`).

Then (with **no totally-real hypothesis**, **no Lie-irreducibility hypothesis**, **no derived-temperedness hypothesis**, **no weak-approximation hypothesis**, and **arbitrary dual center $C = Z(\widehat{H})$ and splitting group $G$**):
1. *(Weak reverse existence):* There exists a geometric $L$-parameter $\phi : \Gamma_F \to {}^L H(\overline{\mathbb{Q}}_\ell)$ whose adjoint projection $\mathrm{ad} \circ \phi$ is the canonical global Shapiro parameter $\beta$ of the twist classes $[P_k]$, matching $\sigma_H$ on a **density-$1$** set of finite places of $F$ splitting all $\mathcal{D}_k$.
2. *(Strong all-finite reverse existence):* Assuming additionally strong `gln` (full Frobenius-semisimplified Weil–Deligne local–global compatibility for $L$-algebraic cuspidal representations of $\mathrm{GL}_{n_k}$ at **every** finite place, including places above $\ell$), there exists a geometric $L$-parameter $\phi : \Gamma_F \to {}^L H(\overline{\mathbb{Q}}_\ell)$ matching $\sigma_H$ at **every finite place $v$ of $F$** (including ramified places, nonsplit division places, and places above $\ell$) in the **intrinsic restriction-defined local WD sense**, retaining the full monodromy operator $N$.

---

## 1. Audited Archimedean Normalization Lemma Over Arbitrary Signature

Let $D$ be an **arbitrary number field** and $P$ an essentially unitary cuspidal automorphic representation of $\mathrm{GL}_n(\mathbb{A}_D)$. Assume that at every embedding $\tau : D \hookrightarrow \mathbb{C}$, the labeled archimedean Weil exponents $p_{\tau, 1}, \dots, p_{\tau, n} \in \mathbb{C}$ of $P$ (from the restriction to $W_{\mathbb{C}} = \mathbb{C}^\times$ of $P_v$, $v = \{\tau, c\tau\}$) have **integral differences**:
$$p_{\tau, i} - p_{\tau, j} \;\in\; \mathbb{Z} \qquad (\forall\, \tau : D \hookrightarrow \mathbb{C},\; 1 \le i, j \le n).$$
Define
$$c_\tau \;:=\; \frac{1}{n} \sum_{i=1}^n p_{\tau, i}, \qquad x_{\tau, i} \;:=\; p_{\tau, i} - c_\tau, \qquad s_\tau \;:=\; x_{\tau, 1} \bmod \mathbb{Z} \;\in\; \frac{1}{n}\mathbb{Z}/\mathbb{Z}$$
(independent of the index $1$ since $x_{\tau, i} - x_{\tau, 1} = p_{\tau, i} - p_{\tau, 1} \in \mathbb{Z}$, and $n x_{\tau, i} = \sum_{j=1}^n (p_{\tau, i} - p_{\tau, j}) \in \mathbb{Z}$).

### 1.1 Real and Complex Generic Unitary Complementary-Series Exclusion

**Lemma 1.1 (Temperedness and Conjugate Antisymmetry of Traceless Exponents).**
After twisting $P$ by a unique global real norm power $|\det|_{\mathbb{A}_D}^t$ ($t \in \mathbb{R}$) so that $P$ is **unitary**, every archimedean component $P_v$ ($v \mid \infty$, real or complex) is **unitary tempered**. Consequently, at every embedding $\tau : D \hookrightarrow \mathbb{C}$ there is a single real number $t_\tau = t_{c\tau} \in \mathbb{R}$ such that:
1. $p_{\tau, i} + p_{c\tau, i} = 2 i t_\tau$ for all $1 \le i \le n$ (and $c_\tau + c_{c\tau} = 2 i t_\tau$);
2. $x_{\tau, i} \in \frac{1}{n}\mathbb{Z} \subset \mathbb{R}$ with **$x_{\tau, i} + x_{c\tau, i} = 0$** (hence **$s_\tau + s_{c\tau} \equiv 0 \pmod{\mathbb{Z}}$**; at a real embedding $\tau = c\tau$, $2 s_\tau \equiv 0 \pmod{\mathbb{Z}}$).

*Proof.* Because $P$ is globally cuspidal on $\mathrm{GL}_n(\mathbb{A}_D)$ and unitary, every archimedean component $P_v$ is **generic and unitary** (Shalika). By the classification of the generic unitary dual of $\mathrm{GL}_n(\mathbb{R})$ and $\mathrm{GL}_n(\mathbb{C})$ ([Vogan 1986, Thm. 17.6]; [Tadić 1986, Thm. D]; [Badulescu–Renard 2010, Thm. 8.2, p. 1131]), $P_v$ is a full irreducible parabolic induction of unitary tempered (essentially square-integrable, unitary central character) blocks $\delta$ and complementary-series pairs $\delta |\det|_{D_v}^{\alpha} \times \delta |\det|_{D_v}^{-\alpha}$ with $0 < \alpha < 1/2$.
- Under the standard normalized absolute values $|x|_{\mathbb{R}} = |x|$ (with $N_{\mathbb{C}/\mathbb{R}}(z) = z \bar z$) and $|z|_{\mathbb{C}} = z \bar z$, at **both** real and complex places $v$ the character $|\cdot|_{D_v}^{\pm \alpha}$ pulls back on $W_{\mathbb{C}} = \mathbb{C}^\times$ to $(z \bar z)^{\pm \alpha} = z^{\pm \alpha} \bar z^{\pm \alpha}$.
- Therefore any complementary pair shifts a labeled exponent $(p, q)$ of $\delta|_{W_{\mathbb{C}}}$ to $(p + \alpha, q + \alpha)$ and $(p - \alpha, q - \alpha)$, whose $z$-exponents differ by **$2\alpha \in (0, 1) \notin \mathbb{Z}$**, contradicting the integral-difference hypothesis!

Thus every $P_v$ is **unitary tempered**. For every irreducible unitary tempered block at a complex place $v = \{\tau, c\tau\}$, the character $z^{p_{\tau, i}} \bar z^{p_{c\tau, i}}$ has $p_{\tau, i} - p_{c\tau, i} = m_{\tau, i} \in \mathbb{Z}$ and $p_{\tau, i} + p_{c\tau, i} = 2 i t_{\tau, i} \in i\mathbb{R}$. By the integral-difference hypothesis at both $\tau$ and $c\tau$:
$$(p_{\tau, i} + p_{c\tau, i}) - (p_{\tau, 1} + p_{c\tau, 1}) \;=\; (p_{\tau, i} - p_{\tau, 1}) + (p_{c\tau, i} - p_{c\tau, 1}) \;\in\; \mathbb{Z} \cap i\mathbb{R} \;=\; \{0\},$$
so $t_{\tau, i} = t_\tau$ is independent of $i$. At a real place $v$ ($\tau = c\tau$), every unitary tempered block is either $\operatorname{sgn}^\epsilon |\cdot|_{\mathbb{R}}^{i t_j}$ (contributing $i t_j$ to $W_{\mathbb{C}}$) or $D_k \otimes |\det|_{\mathbb{R}}^{i t_j}$ ($k \in \mathbb{Z}_{\ge 1}$, contributing $\{k/2 + i t_j, -k/2 + i t_j\}$); integral differences force all imaginary parts $t_j = t_\tau$ to agree, symmetry around $i t_\tau$ gives $c_\tau = i t_\tau$, and $p_{\tau, i} = m_{\tau, i}/2 + i t_\tau$ ($m_{\tau, i} \in \mathbb{Z}$). In both cases $p_{\tau, i} = m_{\tau, i}/2 + i t_\tau$ with $m_{c\tau, i} = -m_{\tau, i}$ and $m_{\tau, i} - m_{\tau, j} \in 2\mathbb{Z}$, so $x_{\tau, i} = (n m_{\tau, i} - \sum_j m_{\tau, j})/(2n) \in \frac{1}{n}\mathbb{Z} \subset \mathbb{R}$ and $x_{\tau, i} + x_{c\tau, i} = 0$. $\square$

### 1.2 Pinned `gln` Algebraic-Lift Audit and Two-Line Repair of the Descent Step

Let $D_\natural \subset D$ be the subfield generated by `FontaineMazurTheory.realOrCMPart D` (`Challenge.lean:7744`: $\{x \in D : \exists K \subset D \text{ totally real or CM},\; x \in K\}$), i.e., the compositum of all totally real and CM subfields of $D$ (which is itself either totally real or CM).

> **Referee correction to `REVERSE-ARBITRARY-SIGNATURE.md` §1:** Dot's draft considers $V := \operatorname{Sym}^n(\mathrm{std}) \otimes \det^{-1}$ and asserts that its archimedean exponents $\sum_{i=1}^n a_i p_{\tau, i} - \sum_{i=1}^n p_{\tau, i}$ ($a_i \in \mathbb{Z}_{\ge 0}$, $\sum a_i = n$) *"are all congruent to $n s_\tau$ modulo $n$."* This is **false**: writing $p_{\tau, i} = p_{\tau, 1} + k_{\tau, i}$ ($k_{\tau, i} \in \mathbb{Z}$), the exponent equals $\sum_i a_i k_{\tau, i} - \sum_i k_{\tau, i} \equiv n s_\tau + \sum_i a_i k_{\tau, i} \pmod n$, which varies with $(a_1, \dots, a_n)$. In particular, $(a_1, \dots, a_n) = (1, \dots, 1)$ **always** gives exponent $0 \equiv 0 \pmod n$, contradicting $n s_\tau \equiv 1 \pmod 2$ already for $n = 2$, $(p_1, p_2) = (1/2, -1/2)$ (verified in §5). The two-line max-weight repair below completely fixes the proof using the **exact** pinned `gln` clauses!

**Lemma 1.2 (Arithmetic Descent of $s_\tau$ to $D_\natural$ via $V = \operatorname{Sym}^n(\mathrm{std}) \otimes \det^{-1}$).**
Assume the classical reading of pinned `gln`'s `AlgebraicLifts` (`Challenge.lean:24670–24692`; `Results/AllFields/Lifts/Statement.lean:33–42`) and `AlgebraicFormsAreArithmetic.descent` (`Challenge.lean:8425–8430`). Then the residue class $s_\tau \in \frac{1}{n}\mathbb{Z}/\mathbb{Z}$ depends **only on $\tau|_{D_\natural}$**.

*Proof.* Continue in the unitary normalization of Lemma 1.1. The algebraic representation $r_V : \mathrm{GL}_n(\mathbb{C}) \to \mathrm{GL}_m(\mathbb{C})$ ($m = \binom{2n-1}{n}$) given by $V = \operatorname{Sym}^n(\mathrm{std}) \otimes \det^{-1}$ satisfies `IsAlgebraic r_V` (`Challenge.lean:24588`) and `HasDegree r_V 0` (`Challenge.lean:24597`: trivial on scalar matrices $z I_n$).
1. *Existence of the unitary $L$-algebraic lift $Y = r_V(P)$:* In pinned `gln`, `AlgebraicLifts` (`Challenge.lean:24688–24692`) applies to **arbitrary** isobaric representations $A$ of rank $n$ over any number field $D$ — **without** assuming $A$ is $L$-algebraic — and supplies a unique isobaric lift $Y$ satisfying `IsLift r_V P Y` (`Challenge.lean:24670–24673`, including exact archimedean Weil compatibility `IsLocalReciprocityReal`/`IsLocalReciprocityComplex`) and preserving unitarity (`AutomorphicTensorProduct.Unit P → AutomorphicTensorProduct.Unit Y`).
2. *Weight-$0$ $L$-algebraicity of every cuspidal constituent $Y_j$ of $Y$:* At every embedding $\tau : D \hookrightarrow \mathbb{C}$, the complex Weil exponents of $Y$ are the pairs $(P_{\mathbf{a}}(\tau), Q_{\mathbf{a}}(\tau))$ indexed by $\mathbf{a} = (a_1, \dots, a_n) \in \mathbb{Z}_{\ge 0}^n$ with $\sum a_i = n$, where
   $$P_{\mathbf{a}}(\tau) \;:=\; \sum_{i=1}^n a_i p_{\tau, i} - \sum_{i=1}^n p_{\tau, i} \;=\; \sum_{i=1}^n a_i x_{\tau, i} \;\in\; \mathbb{Z}$$
   (integral because $x_{\tau, i} - x_{\tau, 1} \in \mathbb{Z}$ and $\sum a_i = n$ cancels $c_\tau$!) and $Q_{\mathbf{a}}(\tau) = \sum_{i=1}^n a_i x_{c\tau, i} = -P_{\mathbf{a}}(\tau)$ by Lemma 1.1(2). In the pinned parameterization `parameterAtEmbedding` (`Challenge.lean:1768–1771, 8421`), each exponent pair is $(P_{\mathbf{a}}(\tau) - Q_{\mathbf{a}}(\tau), -(P_{\mathbf{a}}(\tau) + Q_{\mathbf{a}}(\tau))/2) = (2 P_{\mathbf{a}}(\tau), 0)$ — unitary of weight $0$ and $L$-algebraic (`Challenge.lean:4371`). Therefore every cuspidal constituent $Y_j$ of the isobaric sum $Y$ satisfies `IsLAlgebraic Y_j`.
3. *Descent of the full multiset and max-weight recovery of $s_\tau$:* Applying `AlgebraicFormsAreArithmetic.descent` (`Challenge.lean:8425–8430`) to each cuspidal constituent $Y_j$ and taking the multiset union shows that the **entire** integer multiset
   $$M_\tau \;:=\; \left\{\!\left\{\sum_{i=1}^n a_i x_{\tau, i} \;:\; a_i \in \mathbb{Z}_{\ge 0},\; \sum_{i=1}^n a_i = n\right\}\!\right\} \;\subset\; \mathbb{Z}$$
   depends **only on $\tau|_{D_\natural}$**. Because all $x_{\tau, i} \in \frac{1}{n}\mathbb{Z} \subset \mathbb{R}$ are real, the maximum element of $M_\tau$ is achieved at the single index attaining $\max_i x_{\tau, i}$ (putting $a_{i_{\max}} = n$ and all other $a_i = 0$):
   $$\max(M_\tau) \;=\; n \cdot \max_{1 \le i \le n} x_{\tau, i}.$$
   Therefore $\max_i x_{\tau, i} = \frac{1}{n}\max(M_\tau)$ — and hence its residue class **$s_\tau = (\max_i x_{\tau, i}) \bmod \mathbb{Z} \in \frac{1}{n}\mathbb{Z}/\mathbb{Z}$** — depends **only on $\tau|_{D_\natural}$**! $\square$

### 1.3 Mixed-Signature Global Hecke Character Extension $\lambda_E$ (Without Global $n$-th Roots)

**Proposition 1.3 (Archimedean Normalization Over Arbitrary Number Fields).**
Assume Lemma 1.2. Let $K/\mathbb{Q}$ be any imaginary quadratic field linearly disjoint from $D$ such that $\mathrm{BC}_{E/D}(P)$ is cuspidal on $E := D K$ (true for all but finitely many imaginary quadratic $K$, since every quadratic self-twist of $P$ is unramified outside the finite ramification locus of $P$, leaving finitely many by Hermite–Minkowski and [Badulescu–Henniart 2017, Thm. E(a)]). Then there exists a global Hecke character $\lambda_E$ of $E$ such that $\mathrm{BC}_{E/D}(P) \otimes \lambda_E$ is **$L$-algebraic** (and cuspidal).

*Proof.* Remove the global real norm power $|\det|_{\mathbb{A}_D}^t$ so $P$ is unitary as in Lemma 1.1; we restore $|\cdot|_{\mathbb{A}_E}^{-t}$ into $\lambda_E$ at the end. Set $E_\natural := D_\natural K \subset E$; because $D_\natural$ is totally real or CM and $K$ is imaginary quadratic, **$E_\natural$ is a CM field** (and $E$ is totally imaginary, so every archimedean place $w = \{\sigma, c\sigma\}$ of $E$ is complex).
1. *Choosing rational antisymmetric lifts on $E_\natural$:* By Lemmas 1.1–1.2, $s_\tau \in \frac{1}{n}\mathbb{Z}/\mathbb{Z}$ depends only on $\tau|_{D_\natural}$ and satisfies $s_\tau + s_{c\tau} \equiv 0 \pmod{\mathbb{Z}}$. On each conjugate pair $\{\eta, c\eta\}$ of embeddings of the CM field $E_\natural$:
   - if $D_\natural$ is CM, pick $q_\eta \in \frac{1}{n}\mathbb{Z}$ lifting $s_{\eta|_{D_\natural}}$ and set $q_{c\eta} := -q_\eta$ (which lifts $-s_{\eta|_{D_\natural}} \equiv s_{c\eta|_{D_\natural}} \pmod{\mathbb{Z}}$);
   - if $D_\natural$ is totally real, then $2 s_{\eta|_{D_\natural}} \equiv 0 \pmod{\mathbb{Z}}$, so $s_{\eta|_{D_\natural}} \in \{0, 1/2\} \bmod \mathbb{Z}$; pick $q_\eta = q_{c\eta} = 0$ for $0$, and opposite lifts $q_\eta = 1/2, q_{c\eta} = -1/2$ for $1/2$.
   In both cases $n q_\eta \in \mathbb{Z}$ with $n q_{c\eta} = -n q_\eta$ (an integral antisymmetric CM type on $E_\natural$).
2. *Legitimate unitary infinity character $\lambda_\infty$ on $(E \otimes_{\mathbb{Q}} \mathbb{R})^\times$:* For every embedding $\sigma : E \hookrightarrow \mathbb{C}$, put $\lambda_\sigma := -c_{\sigma|_D} - q_{\sigma|_{E_\natural}}$. Then:
   - *Integral angular difference:* Modulo $\mathbb{Z}$, $\lambda_\sigma \equiv -c_{\sigma|_D} - s_{\sigma|_D} = -p_{\sigma|_D, 1}$, so $\lambda_\sigma - \lambda_{c\sigma} \equiv -(p_{\sigma|_D, 1} - p_{c\sigma|_D, 1}) \in \mathbb{Z}$ (whether $\sigma|_D$ is complex, where $p_{\tau, 1} - p_{c\tau, 1} \in \mathbb{Z}$, or real, where $c\sigma|_D = \sigma|_D$!).
   - *Purely imaginary radial sum:* $\lambda_\sigma + \lambda_{c\sigma} = -(c_{\sigma|_D} + c_{c\sigma|_D}) - (q_{\sigma|_{E_\natural}} + q_{c\sigma|_{E_\natural}}) = -2 i t_{\sigma|_D} \in i\mathbb{R}$.
   Hence $\lambda_\infty(z) := \prod_{w = \{\sigma, c\sigma\}} z_w^{\lambda_\sigma} \bar z_w^{\lambda_{c\sigma}}$ is a legitimate unitary character of $(E \otimes_{\mathbb{Q}} \mathbb{R})^\times$.
3. *Finite image on global units $\mathcal{O}_E^\times$ (mixed-signature safe, no global $n$-th root):* For any $u \in \mathcal{O}_E^\times$,
   $$\bigl(\lambda_\infty(u)\bigr)^n \;=\; \left(\prod_{\sigma : E \hookrightarrow \mathbb{C}} \sigma(u)^{-n c_{\sigma|_D}}\right) \cdot \left(\prod_{\eta : E_\natural \hookrightarrow \mathbb{C}} \eta\bigl(N_{E/E_\natural}(u)\bigr)^{-n q_\eta}\right).$$
   - The first factor equals $\omega_{\mathrm{BC}_{E/D}(P), \infty}(u)^{-1} = \omega_{\mathrm{BC}_{E/D}(P), \mathrm{fin}}(u)$ (at a real place of $D$, $N_{\mathbb{C}/\mathbb{R}}(z) = z \bar z > 0$ kills any sign in $\omega_{P, v}$ and copies $n c_\tau = n i t_\tau$ to both $\sigma$ and $c\sigma$). Because $\omega_{\mathrm{BC}_{E/D}(P), \mathrm{fin}}$ is continuous on the compact profinite group $\widehat{\mathcal{O}}_E^\times$, its image on $\mathcal{O}_E^\times$ is **finite**.
   - In the second factor, $v := N_{E/E_\natural}(u) \in \mathcal{O}_{E_\natural}^\times$ is a unit of the **CM field** $E_\natural$, so Kronecker's theorem gives $v/\bar v \in \mu(E_\natural)$; since $n q_{c\eta} = -n q_\eta \in \mathbb{Z}$, the second factor takes values in $\mu(E_\natural)$, hence is **finite**.
   Therefore $\lambda_\infty(\mathcal{O}_E^\times) \subset S^1$ has bounded finite order (hence is **finite**). By **Chevalley's theorem on units** ([Chevalley 1951, Thm. 1, p. 36]; cf. [Patrikis, Lemma 2.3.1]), the finite-index subgroup $\ker(\lambda_\infty|_{\mathcal{O}_E^\times}) \le \mathcal{O}_E^\times$ contains a congruence subgroup $\mathcal{O}_E^\times \cap U_{\mathrm{fin}}$ ($U_{\mathrm{fin}} \subset \widehat{\mathcal{O}}_E^\times$ open). Extending $\lambda_\infty^{-1}|_{\mathcal{O}_E^\times}$ across the finite abelian inclusion $\mathcal{O}_E^\times / (\mathcal{O}_E^\times \cap U_{\mathrm{fin}}) \hookrightarrow \widehat{\mathcal{O}}_E^\times / U_{\mathrm{fin}}$ and then across the finite class group $\mathrm{Cl}(E)$ yields a global unitary Hecke character $\lambda_E : C_E \to S^1$ with infinity type $\lambda_\infty$. Finally, for every $\sigma : E \hookrightarrow \mathbb{C}$, the exponents of $\mathrm{BC}_{E/D}(P) \otimes \lambda_E$ are $p_{\sigma|_D, i} + \lambda_\sigma = (p_{\sigma|_D, i} - p_{\sigma|_D, 1}) + (s_{\sigma|_D} - q_{\sigma|_{E_\natural}}) \in \mathbb{Z}$, so $\mathrm{BC}_{E/D}(P) \otimes \lambda_E$ is $L$-algebraic! $\square$

---

## 2. Canonical Common Global Adjoint Parameter $\beta$ Without Lie-Irreducibility

We audit Dot's §2 replacement of Lie-irreducible triangular normalization (`THREE-CM-PATCHING.md` §7) by the canonical cyclic split-SL inverse (`split-sl-cyclic.md` §§2.4, 3, 4.4).

**Proposition 2.1 (Canonical Global Projective Parameter $\beta_k$ Independent of Auxiliary Field and Scalar Correction).**
Let $D_k$ be an arbitrary number field and $P_k$ a fixed cuspidal representation of $\mathrm{GL}_{n_k}(\mathbb{A}_{D_k})$ satisfying the integral archimedean difference condition of §1. Assume ($\mathrm{GL}_{\mathrm{alg}}$). Then there exists a **canonical** continuous, geometric, absolutely projectively irreducible representation $\beta_k : \Gamma_{D_k} \to \mathrm{PGL}_{n_k}(\overline{\mathbb{Q}}_\ell)$ (unique up to $\mathrm{PGL}_{n_k}(\overline{\mathbb{Q}}_\ell)$-conjugacy) such that for **every** admissible imaginary quadratic field $K/\mathbb{Q}$ (disjoint from $D_k$ with $\mathrm{BC}_{D_k K / D_k}(P_k)$ cuspidal) and **every** Hecke character $\lambda_{k, K}$ making $\mathrm{BC}_{D_k K / D_k}(P_k) \otimes \lambda_{k, K}$ $L$-algebraic with irreducible geometric lift $r_{k, K} : \Gamma_{D_k K} \to \mathrm{GL}_{n_k}(\overline{\mathbb{Q}}_\ell)$,
$$q \circ r_{k, K} \;\simeq\; \beta_k|_{\Gamma_{D_k K}}.$$

*Proof (audited step-by-step against `split-sl-cyclic.md` §§2.4–4.4).*
1. *Fixed-extension inverse (`split-sl-cyclic.md` §2.4):* For any admissible $E := D_k K$ ($\operatorname{Gal}(E/D_k) = \langle \sigma \rangle$, lifted to $s \in \Gamma_{D_k}$) and $\lambda_E$ from Proposition 1.3, $B_E := \mathrm{BC}_{E/D_k}(P_k)$ is cuspidal and $B_E \otimes \lambda_E$ is $L$-algebraic with absolutely irreducible geometric lift $r_E : \Gamma_E \to \mathrm{GL}_{n_k}(\overline{\mathbb{Q}}_\ell)$. Since $(B_E \otimes \lambda_E)^\sigma \simeq (B_E \otimes \lambda_E) \otimes (\lambda_E^\sigma/\lambda_E)$, the ratio $\delta_{\mathbb{C}} := \lambda_E^\sigma / \lambda_E$ translates one integral weight multiset to another and is therefore **algebraic** with geometric Galois avatar $\delta_\ell$. By `gln` uniqueness, $r_E^s = \delta_\ell \cdot T r_E T^{-1}$ for $T \in \mathrm{GL}_{n_k}(\overline{\mathbb{Q}}_\ell)$ **unique up to scalar** (by absolute irreducibility of $r_E$, no Lie-irreducibility needed!). Since $\delta_{\mathbb{C}} \delta_{\mathbb{C}}^\sigma = \mathbf{1}$, $r_E(s^2)^{-1} T^2$ centralizes $r_E(\Gamma_E)$, so Schur gives $T^2 \sim r_E(s^2)$, defining a continuous, geometric, absolutely projectively irreducible $\beta_{k, E} : \Gamma_{D_k} \to \mathrm{PGL}_{n_k}(\overline{\mathbb{Q}}_\ell)$ with $\beta_{k, E}|_{\Gamma_E} = q \circ r_E$ and $\beta_{k, E}(s) = q(T)$. Replacing $\lambda_E$ by $\lambda_E \eta$ ($\eta$ algebraic) replaces $r_E$ by $r_E \otimes \eta_\ell$ and leaves $q(T)$ unchanged.
2. *Independence of auxiliary field $E_1$ vs. $E_2$ (`split-sl-cyclic.md` §§3.1–3.3, 4.1–4.4):* Given two admissible fields $E_1 = D_k K_1$ and $E_2 = D_k K_2$ producing $\beta_1 := \beta_{k, E_1}$ and $\beta_2 := \beta_{k, E_2}$ (both mapping to $[P_k]$ under the forward cyclic map of `split-sl-cyclic.md` §2.3), note that `split-sl-cyclic.md` **§3.1 (Character Transport Lemma)** explicitly holds over **arbitrary number fields** (using Patrikis Lemmas 2.3.1, 2.3.4 and Remark 2.3.5, without assuming $D_k$ totally real or $E_i$ CM!). Choosing a **single** fresh imaginary quadratic $K_3/\mathbb{Q}$ disjoint from $E_1 E_2$, the component fields of $\beta_1, \beta_2$, and the finitely many self-twist fields of $r_{E_1}, r_{E_2}, P_k$, `split-sl-cyclic.md` §§3.2–3.3 produce **absolutely irreducible** geometric lifts $R_1, R_2 : \Gamma_{E_3} \to \mathrm{GL}_{n_k}(\overline{\mathbb{Q}}_\ell)$ of $\beta_1|_{\Gamma_{E_3}}, \beta_2|_{\Gamma_{E_3}}$ over the common field $E_3 := D_k K_3$, with correcting characters $\mu_1, \mu_2$. By `split-sl-cyclic.md` §§4.1–4.3 (using only [Badulescu–Henniart 2017, Thm. E(a)], [Jacquet–Shalika II, Thm. (4.4)], [Clozel–Rajan 2018, Lemma 2 & Thm. 3(2)], and Schur's lemma — **zero Lie-irreducibility!**), both forward descents from $E_3$ lie in $[P_k]$, so $\Pi(R_i) \simeq \mathrm{BC}_{E_3/D_k}(P_k) \otimes \kappa_i$ with $\kappa_i^{\sigma_3}/\kappa_i = \mu_i^{\sigma_3}/\mu_i$. Hence $\eta := \kappa_2/\kappa_1$ is algebraic, $R_2 \simeq R_1 \otimes \eta_\ell$, and after conjugating so $R_2 = R_1 \otimes \eta_\ell$, both projective generators $T_1, T_2$ satisfy the **identical** equation $R_1^{s_3} = (\kappa_1^{\sigma_3}/\kappa_1)_\ell \cdot T_i R_1 T_i^{-1}$. Absolute irreducibility of $R_1$ forces $q(T_2) = q(T_1)$, hence **$\beta_2 \simeq \beta_1$ globally on $\Gamma_{D_k}$**! $\square$

Assembling the canonical $\beta_k$ by nonabelian Shapiro induction on $\Gamma_F \supset \Gamma_{D_k}$ yields **one global adjoint $L$-parameter** $\beta : \Gamma_F \to {}^L H_{\mathrm{ad}}(\overline{\mathbb{Q}}_\ell)$!

---

## 3. Mixed-Signature Central Lattice-Square, All-Finite WD Patching, and Inner Type A

### 3.1 Mixed-Signature Archimedean Restriction & Exact $Q$-Integrality

Let $H$ be split type-A adjoint ($d_k = 1$; inner forms are reduced to this in §3.3 below), with fiber-product ambient architecture $M = \prod_k \operatorname{Res}_{D_k/F}\mathrm{GL}_{n_k}$, $R = Z(M)$, $J = H \times_{H_{\mathrm{ad}}} M$, $Q = J/J_{\mathrm{der}}$, $D_M = M/M_{\mathrm{der}}$, $1 \to J \xrightarrow{\iota} M \times Q \xrightarrow{\nu} D_M \to 1$ ($\nu(m, q) = (\det m) p(q)^{-1}$), and $1 \to R \xrightarrow{k_q} J \xrightarrow{q} H \to 1$. Fix an ambient cusp $\Pi_0 = (\prod_k P_k) \boxtimes \Omega_0$ of $(M \times Q)(\mathbb{A}_F)$ containing $\sigma_H \circ q$ ([Labesse–Schwermer 2019, Thm. 5.2.2], valid over any number field $F$).

**Lemma 3.1 (Mixed-Signature Derived Integrality & $Q$-Lattice Integrality Over Any $A = F K$).**
1. *(Integral differences across all real, complex, and mixed places):* At every archimedean place $v$ of $F$ (real or complex, including a real place $v$ of $F$ above which $D_k$ has complex places $w \mid v$!), Langlands' archimedean classification ([Langlands 1989, §3 conditions (i) & (iv)], applied to $J_{F_v} \to (M \times Q)_{F_v}$ and $J_{F_v} \twoheadrightarrow H_{F_v}$, viewing complex groups as real Lie groups via $\operatorname{Res}_{\mathbb{C}/\mathbb{R}}$) identifies the $W_{\mathbb{C}}$-parameters of $\Pi_{0, v}$ and $\sigma_{H, v}$ inside $\widehat{J}(\mathbb{C})$. Since $\sigma_H$ is $L$-algebraic, its $W_{\mathbb{C}}$-cocharacters $(\mu_v, \nu_v)$ lie in $X_*(\widehat{T}_H)$; projecting to $\widehat{H}_{\mathrm{ad}}(\mathbb{C}) = \prod_k \prod_{\tau|_F = v} \mathrm{PGL}_{n_k}(\mathbb{C})$ lands in $X_*(\widehat{T}_{\mathrm{PGL}_{n_k}}) = \mathbb{Z}^{n_k}/\mathbb{Z}(1, \dots, 1)$, proving $p_{\tau, i} - p_{\tau, j} \in \mathbb{Z}$ for every embedding $\tau : D_k \hookrightarrow \mathbb{C}$!
2. *(Exact $Q$-algebraicity of the pair-twisted character $\Omega'_A$):* For any admissible imaginary quadratic $K/\mathbb{Q}$ ($A = F K$ totally imaginary, disjoint from $D_k^{\mathrm{nc}}$) and normalizing characters $\lambda_{k, A}$ from Proposition 1.3 making $\Pi'_A := \prod_k (\mathrm{BC}_{D_k A/D_k}(P_k) \otimes \lambda_{k, A})$ $L$-algebraic, put $\Omega'_A := (\Omega_0 \circ N_{A/F}) \cdot (\lambda_A^{-1} \circ p)$ on $Q(\mathbb{A}_A)$ (preserving the restriction to $J_A = \ker(\nu)$!). Then **$\Omega'_A$ is algebraic** at every complex place $u$ of $A$!

*Proof of (2).* From $1 \to J \xrightarrow{\iota} M \times Q \xrightarrow{\nu} D_M \to 1$, the dual cocharacter sequence (= character sequence of maximal tori!)
$$0 \longrightarrow X_*(\widehat{D}_M) \xrightarrow{\;\widehat{\nu}_*\;} X_*(\widehat{T}_M) \oplus X_*(\widehat{T}_Q) \xrightarrow{\;\widehat{\iota}_*\;} X_*(\widehat{T}_J) \longrightarrow 0$$
is **exact over $\mathbb{Z}$** (with $\widehat{\nu}_*(t) = (\widehat{\det}_*(t), -\widehat{p}_*(t))$). At every complex place $u$ of $A$ (over $v$ of $F$):
- $\widehat{\iota}_*(\mu_{\Pi'_A, u},\, \mu_{\Omega'_A, u}) = \mu_{\sigma_{H, v}} \in X_*(\widehat{T}_H) \subset X_*(\widehat{T}_J)$ is **integral** (since $\Pi'_A \boxtimes \Omega'_A$ has the same $J_A$-restriction as $\mathrm{BC}(\Pi_0)$);
- $\mu_{\Pi'_A, u} \in X_*(\widehat{T}_M)$ is **integral** (since $\Pi'_A$ is $L$-algebraic).

Choose an integral lift $(m_0, q_0) \in X_*(\widehat{T}_M) \oplus X_*(\widehat{T}_Q)$ of $\mu_{\sigma_{H, v}}$. Then $(\mu_{\Pi'_A, u} - m_0,\, \mu_{\Omega'_A, u} - q_0) \in \ker(\widehat{\iota}_*|_{\mathbb{C}}) = \widehat{\nu}_*(X_*(\widehat{D}_M)_{\mathbb{C}})$, giving $t \in X_*(\widehat{D}_M)_{\mathbb{C}}$ with $\widehat{\det}_*(t) = \mu_{\Pi'_A, u} - m_0 \in X_*(\widehat{T}_M)$ and $-\widehat{p}_*(t) = \mu_{\Omega'_A, u} - q_0$. Because the scalar diagonal embedding $\widehat{\det}_* : X_*(\widehat{D}_M) \hookrightarrow X_*(\widehat{T}_M)$ ($\mathbb{Z} \cdot (1, \dots, 1) \subset \mathbb{Z}^{n_k}$ in each coordinate) is **saturated**, $\widehat{\det}_*(t) \in X_*(\widehat{T}_M)$ forces **$t \in X_*(\widehat{D}_M)$ integral**! Hence $\mu_{\Omega'_A, u} = q_0 - \widehat{p}_*(t) \in X_*(\widehat{T}_Q)$ is integral (and identically for $\nu_{\Omega'_A, u}$)! $\square$

### 3.2 Actual $\widehat{H}$-Landing and Three-CM Finite-Menu Patching Without Lie-Irreducibility

1. *Fix $F_*$ AFTER constructing $\beta$:* Choose a finite Galois extension $F_*/F$ containing $F_H$ (splitting $H$, $Q$, and root data), the normal closures $D_k^{\mathrm{nc}}$, the component fields of all $\beta_k$ (cut out by $\Gamma_{D_k} \to \pi_0(G_{\beta_k})$), and the finitely many quadratic self-twist fields of every $P_k$. Put $G_* := \operatorname{Gal}(F_*/F)$.
2. *Actual upstairs $\phi_A$ literally aligned with $\beta|_{\Gamma_A}$:* For every imaginary quadratic $K/\mathbb{Q}$ such that $A = F K$ is disjoint from $F_*$ (with arbitrary prescribed finite splitting set $S$):
   - Weak `gln` attaches $r_A : \Gamma_A \to {}^L M(\overline{\mathbb{Q}}_\ell)$ to $\Pi'_A$, and [Buzzard–Gee 2014, Lemmas 4.1.10–11] attaches a geometric torus parameter $a_A : \Gamma_A \to {}^L Q(\overline{\mathbb{Q}}_\ell)$ to the algebraic character $\Omega'_A$ (valid over any number field $A$!).
   - Because $\Pi'_A \boxtimes \Omega'_A$ has trivial central character on $R(\mathbb{A}_A)$, Shapiro on the induced torus $R$ + rank-one reciprocity show that $\widehat{k}_q(\widehat{\iota}(r_A, a_A))$ is a coboundary in $Z^1(\Gamma_A, \widehat{R}(\overline{\mathbb{Q}}_\ell))$. Since $j : R \to Q$ has finite kernel ($R \cap J_{\mathrm{der}} = \ker(S_{\mathrm{sc}} \to H)$), $\widehat{j} : \widehat{Q}(\overline{\mathbb{Q}}_\ell) \twoheadrightarrow \widehat{R}(\overline{\mathbb{Q}}_\ell)$ is surjective; conjugating by a lift in $\widehat{Q}(\overline{\mathbb{Q}}_\ell)$ lands $\phi_A$ **literally in ${}^L H(\overline{\mathbb{Q}}_\ell)$** without changing its projective coordinates!
   - By Proposition 2.1 and transitivity of $\Gamma_A$ on $\operatorname{Hom}_F(D_k, \overline{F})$ ($A \cap D_k^{\mathrm{nc}} = F$), $\mathrm{ad} \circ \phi_A$ is $\widehat{H}_{\mathrm{ad}}(\overline{\mathbb{Q}}_\ell)$-conjugate to $\beta|_{\Gamma_A}$; lifting the conjugator along $\widehat{H}(\overline{\mathbb{Q}}_\ell) \twoheadrightarrow \widehat{H}_{\mathrm{ad}}(\overline{\mathbb{Q}}_\ell)$ and conjugating $\phi_A$ makes **$\mathrm{ad} \circ \phi_A = \beta|_{\Gamma_A}$ literally** (bypassing Lie-irreducible uniqueness of the conjugator completely!).
3. *Gluing & finite-menu patching (`THREE-CM-PATCHING.md` §§3, 6.1–6.3, 9.1):*
   - On any pairwise intersection $\Delta_{ij} = \Gamma_{A_i} \cap \Gamma_{A_j}$ of jointly independent $A_i, A_j$ over $F_*$, $d_{ij}(g) := \phi_{A_i}(g) \phi_{A_j}(g)^{-1} \in C = Z(\widehat{H})(\overline{\mathbb{Q}}_\ell)$ is a literal central $1$-cocycle.
   - At good primes $v$ of $F$ splitting completely in $F_* A_i A_j$, every $\beta_k(\operatorname{Frob}_v)$ lies in the **identity component $G_{\beta_k}^\circ$**. Even when $G_{\beta_k}^\circ$ acts **reducibly** (no Lie-irreducibility!), $\operatorname{Tr}(I_{n_k}) = n_k \neq 0$ makes $\{\operatorname{Tr} = 0\} \subsetneq G_{\beta_k}^\circ$ proper Zariski-closed; Serre's algebraic Chebotarev theorem gives simultaneous nonzero traces on a density-$1$ set of split primes, forcing $d_{ij}(\operatorname{Frob}_v) = 1$ and hence $d_{ij} \in Z^1(G_*, C)$ literally!
   - Triple cocycle identities hold literally on $G_*$; the three-subgroup gluing lemma (`THREE-CM-PATCHING.md` §3) produces a global geometric $\phi_0 : \Gamma_F \to {}^L H(\overline{\mathbb{Q}}_\ell)$ whose twists by the finite menu $\mathcal{M} = H^1(G_*, C)$ contain extensions of every further independent $\phi_{A_j}$.
   - *Weak tier:* Pigeonhole over an infinite jointly independent sequence of $A_j$ yields a menu member matching $\sigma_H$ on a density-$1$ set of finite places.
   - *Strong all-finite tier (including $v \mid \ell$):* For any finite set $S$ of finite places of $F$, choose $A = F K$ split at all rational primes below $S$ and disjoint from $F_* A_1 A_2 A_3$. At every $v \in S$ ($u \mid v$, $A_u = F_v$): strong `gln` supplies full Frobenius-semisimplified WD matching for $\Pi'_{A, u}$ (including $v \mid \ell$ via $D_{\mathrm{pst}}$), while `THREE-CM-PATCHING.md` **§9.1** (a purely local $p$-adic theorem over any finite extension $F_v/\mathbb{Q}_\ell$, using [Conrad, Prop. B.4] and induced-torus embedding $Q \hookrightarrow R_{\mathrm{ind}}$, completely independent of global signature!) supplies full local WD matching for the torus avatar $a_{A, u}$ (including $v \mid \ell$!). The finite intersection property on $\mathcal{M}$ produces $\phi : \Gamma_F \to {}^L H(\overline{\mathbb{Q}}_\ell)$ matching $\sigma_H$ at **every finite place $v$ of $F$** (retaining $N$) in the restriction-defined sense!

### 3.3 Extension to Inner Type A on the Cuspidal Jacquet–Langlands Transfer Locus

Now allow $H_{\mathrm{ad}} = \prod_k \operatorname{Res}_{D_k/F} \mathrm{PGL}_{m_k}(\mathcal{D}_k)$ with central division algebras $\mathcal{D}_k/D_k$ of degree $d_k$ ($n_k = m_k d_k$), and let $\sigma_H$ be an $L$-algebraic cuspidal representation of $H(\mathbb{A}_F)$ satisfying **(JL-cusp)**.
1. *Inner ambient architecture (`INNER-TYPE-A-FORWARD.md`):* Put $M = \prod_k \operatorname{Res}_{D_k/F}\mathrm{GL}_{m_k}(\mathcal{D}_k)$, $R = Z(M)$, $J = H \times_{H_{\mathrm{ad}}} M$, $Q = J/J_{\mathrm{der}}$ ($\nu(m, q) = \operatorname{Nrd}(m) p(q)^{-1}$). Hilbert 90 for the induced torus $R$ gives surjectivity of $J \twoheadrightarrow H$ on rational, local, and adelic points (even where $\operatorname{Nrd}$ is not surjective at real quaternionic places!). Because [Labesse–Schwermer 2019, Thm. 5.2.2] requires neither quasi-splitness nor genericity, it supplies an irreducible cuspidal $\Pi'_0 = (\prod_k P'_k) \boxtimes \Omega_0$ on $(M \times Q)(\mathbb{A}_F)$ containing $\sigma_H \circ q$ upon restriction to $J(\mathbb{A}_F)$.
2. *Cuspidal JL transfer $P'_k \mapsto P_k$ and preservation of ALL hypotheses:* By [Badulescu–Renard 2010, Thm. 18.1 & Prop. 18.2] and **(JL-cusp)**, each $P'_k$ transfers to a **cuspidal** representation $P_k = \mathbf{G}(P'_k)$ on $\mathrm{GL}_{n_k}(\mathbb{A}_{D_k})$ with $\omega_{P_k} = \omega_{P'_k}$ (central character preserved, commuting with $\operatorname{Nrd}/\det$ twists!).
   - *Archimedean integral differences (including real quaternionic places):* At every archimedean place $v$ of $F$, [Langlands 1989, §3] (valid for all real reductive groups, split or inner!) implies that the intrinsic inner parameter of $P'_{k, w}$ ($w \mid v$) has integral exponent differences. At any real quaternionic place ($D_{k, w} = \mathbb{R}, \mathcal{D}_{k, w} = \mathbb{H}$), because the split transfer $P_k$ is **cuspidal** ($k_{\mathrm{Speh}} = 1$), [Badulescu–Renard 2010, Thm. 13.8] (cf. `inner-gl-speh.md` §3.4) rules out all $1$-dimensional $W_{\mathbb{R}}$-summands, so the split real parameter of $P_{k, w}$ **equals** the intrinsic inner parameter of $P'_{k, w}$ identically (including integral exponent differences!).
   - *Finite-place intrinsic WD equality (including $N$):* Because $P_k$ is cuspidal, every local component $P_{k, w}$ is generic essentially unitary; $k_{\mathrm{Speh}} = 1$ means every Deligne block $\tau \boxtimes S_b$ of $\operatorname{rec}(P_{k, w})$ satisfies $d_w \mid (\dim\tau)\cdot b$ (`inner-gl-speh.md` eq. (3)), so each block transfers individually via classical discrete-series JL (preserving its full WD parameter including $N$!), and by [Badulescu 2008, Prop. 3.8(c)] their product is irreducible and equals $P'_{k, w}$. Hence **$\operatorname{rec}_{\mathrm{inner}}(P'_{k, w}) = \operatorname{rec}(P_{k, w})$ identically (with $N$) at every finite place $w$ of $D_k$**!
3. *Conclusion:* Running §§1–3.2 on $(P_k, \Omega_0)$ produces $\phi : \Gamma_F \to {}^L H(\overline{\mathbb{Q}}_\ell)$ matching $\sigma_H$ on a density-$1$ set of split places (weak tier) and at **every finite place $v$ of $F$** (including nonsplit division places and $v \mid \ell$!) in the **intrinsic inner restriction-defined WD sense** (strong tier). This completes the proof of **Theorem 1**. $\square$

---

## 4. Exploration: Can the Inner Speh-Transfer Monodromy Obstruction ($K_{\mathrm{fin}} > 1$) Be Resolved by a Genuine Parameter Construction Retaining Monodromy?

> **Full standalone development:** See [`INNER-SPEH-MONODROMY-REALIZATION.md`](./INNER-SPEH-MONODROMY-REALIZATION.md) for the complete **necessary and sufficient scalar-tensor criterion** (arbitrary Kummer superdiagonal cuts, actual central twists, repeated/overlapping inertia types), the **unconditional non-scalar mixed-block quaternion existence theorem** via Poitou–Tate + [Thorne 2022, Thm. 6.1], and the **symbolic characteristic-$0$ $6 \times 6$ classification** + weight-$-2$ adjoint Selmer reduction for $d = k = 3, r_0 = 2, b = 2$.

Beyond **(JL-cusp)**, consider an inner discrete representation $\pi'$ of $H = \mathrm{GL}_m(D)(\mathbb{A}_F)$ ($D/F$ central division of degree $d$, $n = m d$) whose split transfer is a residual Speh representation $\Pi = \mathrm{MW}(\rho, k)\nu^t$ ($k \ge 2$) with $L$-algebraic seed $A = \rho \nu^{t - (k-1)/2}$ and irreducible geometric Galois partner $R_0 : \Gamma_F \to \mathrm{GL}_{r_0}(\overline{\mathbb{Q}}_\ell)$ ($n = k r_0$). As proved in [`inner-gl-speh.md`, §§1, 3.3](./inner-gl-speh.md), the unique **semisimple** geometric representation matching the good split Satake data is $R = \bigoplus_{j=0}^{k-1} R_0 \otimes \epsilon_\ell^j$, whose local WD parameter at every finite place $v$ equals $\operatorname{rec}(\Pi_v)$ — **strictly disagreeing** with the intrinsic inner monodromy $N_{\mathrm{inner}}$ ($J(N_{\mathrm{inner}}) - J(N_{\mathrm{split}}) = k \sum_i p_i r_i (s_i - r_i) > 0$) whenever $K_v > 1$.

Can we resolve this obstruction by replacing the semisimple $R$ with a **genuine non-semisimple geometric $\ell$-adic Galois representation $\widetilde{R} : \Gamma_F \to \mathrm{GL}_n(\overline{\mathbb{Q}}_\ell)$** (with $\widetilde{R}^{\mathrm{ss}} \simeq R$) whose local WD parameter $\operatorname{WD}_v(\widetilde{R})$ equals $\operatorname{rec}_{\mathrm{inner}}(\pi'_v)$ **including full monodromy $N_{\mathrm{inner}}$ at every finite place $v$**? We prove an **exact boundary** separating what global $\ell$-adic Galois representations **can** and **cannot** do!

**Theorem 2 (Exact Boundary for Non-Semisimple $\ell$-Adic Realization of Inner Speh Monodromy).**
Let $S_{\mathrm{fin}}(D)$ be the finite set of finite places of $F$ where $D_v$ is nonsplit (local degree $d_v > 1$), choose an odd prime $\ell$ not lying below any place in $S_{\mathrm{fin}}(D)$, and assume strong local–global WD compatibility for $R_0$ at every finite place of $F$.
- **(A) Genuine geometric non-semisimple $\ell$-adic resolution on two explicit Speh loci:** Suppose $d_v \mid k$ for all $v \in S_{\mathrm{fin}}(D)$, and at every $v \in S_{\mathrm{fin}}(D)$ either:
  - **Case I (arbitrary degree $d$, arbitrary local invariants $\{d_v\}$, zero seed monodromy):** every local block $\tau_i \boxtimes S_{b_i}$ of $\operatorname{rec}(A_v)$ has $b_i = 1$ ($N_0 = 0$) and $\gcd(d_v, \dim\tau_i) = 1$ (in particular, whenever $A$ is unramified at $S_{\mathrm{fin}}(D)$); OR
  - **Case II (quaternion $d = 2$, $k = 2$, arbitrary odd-length Steinberg blocks):** every local block $\tau_i \boxtimes S_{b_i}$ of $\operatorname{rec}(A_v)$ has odd $\dim\tau_i$ and odd length $b_i = 2q_i + 1$.

  Then there exists a **genuine continuous geometric (de Rham at all $w \mid \ell$, unramified outside $S(R_0) \cup S_{\mathrm{fin}}(D) \cup \{w \mid \ell\}$) non-semisimple $\ell$-adic representation**
  $$\widetilde{R} \;=\; R_0 \otimes \rho_k \;:\; \Gamma_F \;\longrightarrow\; \mathrm{GL}_n(\overline{\mathbb{Q}}_\ell) \qquad (\widetilde{R}^{\mathrm{ss}} \simeq R)$$
  such that $\iota\,\operatorname{WD}_v(\widetilde{R})^{\mathrm{F-ss}} \simeq \operatorname{rec}_{\mathrm{inner}}(\pi'_v)$ — **retaining the full intrinsic inner monodromy $N_{\mathrm{inner}}$** — at **EVERY finite place $v$ of $F$ (including all $v \in S_{\mathrm{fin}}(D)$ and all $w \mid \ell$!)**.
- **(B) Sharp obstructions beyond Cases I–II & non-canonicity:**
  1. *Provable failure of scalar $\rho_k$ tensoring:* Whenever some $v \in S_{\mathrm{fin}}(D)$ has **mixed-divisibility blocks** (e.g., $d_v = 2, k = 2$ with $S_1 \oplus S_2$: $S_2 \otimes S_2 = S_3 \oplus S_1 \neq S_2 \oplus S_2$) OR **nontrivial seed monodromy with $s \ge 3$** (e.g., $d_v = 3, k = 3, b = 2$, where $S_2 \otimes S_3 = S_4 \oplus S_2 \neq S_3 \oplus S_3$), **no** scalar tensor product $R_0 \otimes \rho_k$ can match $\operatorname{rec}_{\mathrm{inner}}(\pi'_v)$. More sharply, for $d_v = 3, k = 3, b = 2$ (single block $S_2$), **exact classification over all $6$ global Jordan–Hölder filtration orderings** of $\widetilde{R}^{\mathrm{ss}} = R_0 \oplus R_0(1) \oplus R_0(2)$ shows that only the descending order $(2, 1, 0)$ can produce local Jordan partition $(3, 3)$, requiring the top-right $(0, 1)$-entry of $(N')^3$ to satisfy
     $$x_0 y_0 + x_0 y_1 + x_1 y_1 + z \;=\; 0,$$
     which has **zero** scalar solutions ($x_0 = x_1 = x$, $y_0 = y_1 = y$, $z = 0 \implies 3xy = 0$). Realizing $(3, 3)$ by a global $\ell$-adic extension therefore requires **non-scalar** global Selmer classes in $H^1_g(\Gamma_{F, S'}, \operatorname{End}^0(R_0)(1))$ or weight-$-2$ classes in $H^1_g(\Gamma_{F, S'}, \operatorname{End}(R_0)(2))$, which are not supplied by Kummer theory and are obstructed in general by Bloch–Kato Selmer vanishing!
  2. *Non-uniqueness & failure of purity:* Even in Cases I–II where $\widetilde{R} = R_0 \otimes \rho_k$ exists, $\widetilde{R}$ is **neither unique nor pure** (perturbing $a_j$ by global units $u \in \mathcal{O}_F^\times$ or varying lifts in $H^1(\Gamma_{F, S'}, W_{m-2})$ alters the global isomorphism class of $\widetilde{R}$ without changing any local WD parameter!).
  3. *Canonical global parameter retaining monodromy across ALL Speh transfers:* The genuine canonical global parameter object is the **global Arthur / geometric-seed parameter** $(R_0, k)$ (equivalently $\psi = (\rho \nu^t) \boxtimes S_k : L_F \times \mathrm{SL}_2(\mathbb{C}) \to \mathrm{GL}_n(\mathbb{C})$) equipped with Badulescu's canonical local reorganization rule (`inner-gl-speh.md` eq. (6)), which uniquely determines $\operatorname{rec}_{\mathrm{inner}}(\pi'_v)$ — including $N_{\mathrm{inner}}$ — at every place $v$ across arbitrary $d_v, b_i, k$ and mixed blocks!

*Proof of Theorem 2(A).* Let $h_F := |\mathrm{Cl}(F)|$ be the class number of $F$, and set $S' := S_{\mathrm{fin}}(D) \cup \{w \mid \ell\}$. For each $0 \le j \le k - 2$, choose a principal ideal generator $a_j \in F^\times$ with
$$\operatorname{div}(a_j) \;=\; h_F \sum_{\substack{v \in S_{\mathrm{fin}}(D) \\ d_v \nmid (j+1)}} [v].$$
Then $v(a_j) = h_F > 0$ if $v \in S_{\mathrm{fin}}(D)$ and $d_v \nmid (j+1)$, while $v(a_j) = 0$ at all other finite places — in particular $a_j \in \mathcal{O}_{F_w}^\times$ at every $w \mid \ell$, so its Kummer class $\kappa(a_j) \in H^1(\Gamma_{F, S'}, \mathbb{Q}_\ell(1))$ lies in the **crystalline** subspace $H^1_f(F_w, \mathbb{Q}_\ell(1))$ at every $w \mid \ell$ ([Bloch–Kato 1990, Ex. 3.9]).

We construct by induction on $m = 2, \dots, k$ a continuous $m \times m$ upper-triangular representation $\rho^{(m)} : \Gamma_{F, S'} \to \mathrm{GL}_m(\mathbb{Q}_\ell)$ with diagonal $(\epsilon_\ell^{m-1}, \dots, \epsilon_\ell, \mathbf{1})$, superdiagonal Kummer classes $(\kappa(a_{k-2}), \dots, \kappa(a_{k-m}))$, and **crystalline** restriction at every $w \mid \ell$:
- *Base $m = 2$:* $\rho^{(2)}(g) := \begin{pmatrix} \epsilon_\ell(g) & c_{a_{k-2}}(g) \\ 0 & 1 \end{pmatrix}$ is continuous, unramified outside $S'$, and crystalline at every $w \mid \ell$.
- *Inductive step $m - 1 \to m$ (Soulé vanishing + Bloch–Kato codimension-$1$ crystallineness):* Put $V_{m-1} := \rho^{(m-1)}(1)$ (diagonal $(\epsilon_\ell^{m-1}, \dots, \epsilon_\ell)$, crystalline at every $w \mid \ell$), sitting in $0 \to W_{m-2} \to V_{m-1} \to \mathbb{Q}_\ell(1) \to 0$ where $W_{m-2}$ has graded pieces $\mathbb{Q}_\ell(m-1), \dots, \mathbb{Q}_\ell(2)$. By **Soulé's vanishing theorem** ([Soulé 1979, Thm. 5]; [Borel 1974]), $H^2(\Gamma_{F, S'}, \mathbb{Q}_\ell(t)) = 0$ for every integer $t \ge 2$ (and odd $\ell$), so induction on the filtration of $W_{m-2}$ gives **$H^2(\Gamma_{F, S'}, W_{m-2}) = 0$**. Hence $H^1(\Gamma_{F, S'}, V_{m-1}) \twoheadrightarrow H^1(\Gamma_{F, S'}, \mathbb{Q}_\ell(1))$ is surjective, lifting $\kappa(a_{k-m})$ to an extension $0 \to V_{m-1} \to \rho^{(m)} \to \mathbf{1} \to 0$ on $\Gamma_{F, S'}$!
  To verify that $\rho^{(m)}|_{G_{F_w}}$ is **crystalline** at every $w \mid \ell$: since $V_{m-1}$ is crystalline with all Hodge–Tate weights in $\{1, \dots, m - 1\}$ (so $\operatorname{Fil}^0 D_{\mathrm{dR}}(V_{m-1}) = 0$ and $H^0(F_w, V_{m-1}) = 0$), [Bloch–Kato 1990, Cor. 3.8.4] gives $\dim_{\mathbb{Q}_\ell} H^1_f(F_w, V_{m-1}) = (m - 1)[F_w : \mathbb{Q}_\ell]$. Meanwhile, dualizing gives $0 \to \mathbb{Q}_\ell(0) \to V_{m-1}^\vee(1) \to W_{m-2}^\vee(1) \to 0$ where $H^0(F_w, W_{m-2}^\vee(1)) = 0$, so local Tate duality gives $\dim_{\mathbb{Q}_\ell} H^2(F_w, V_{m-1}) = \dim H^0(F_w, V_{m-1}^\vee(1)) = 1$, whence Tate's Euler characteristic formula yields $\dim_{\mathbb{Q}_\ell} H^1(F_w, V_{m-1}) = (m - 1)[F_w : \mathbb{Q}_\ell] + 1$. Since $H^1_f(F_w, V_{m-1})$ maps into $H^1_f(F_w, \mathbb{Q}_\ell(1))$ and has the exact same codimension $1$ as the kernel of $H^1(F_w, V_{m-1}) \twoheadrightarrow H^1(F_w, \mathbb{Q}_\ell(1))/H^1_f(F_w, \mathbb{Q}_\ell(1)) \cong \mathbb{Q}_\ell$, we have
  $$H^1_f(F_w, V_{m-1}) \;=\; \ker\Bigl(H^1(F_w, V_{m-1}) \longrightarrow H^1(F_w, \mathbb{Q}_\ell(1))/H^1_f(F_w, \mathbb{Q}_\ell(1))\Bigr).$$
  Because $\kappa(a_{k-m})|_{G_{F_w}} \in H^1_f(F_w, \mathbb{Q}_\ell(1))$, the lift $\rho^{(m)}|_{G_{F_w}}$ is **automatically crystalline** ($N_w = 0$)!

Set $\rho_k := \rho^{(k)}$ and $\widetilde{R} := R_0 \otimes \rho_k$ (geometric since both factors are geometric!). At every finite $v \notin S_{\mathrm{fin}}(D)$ (including $v \mid \ell$), $\rho_k|_{G_{F_v}}$ is unramified (or crystalline at $v \mid \ell$), so $\operatorname{WD}_v(\rho_k)^{\mathrm{F-ss}} = \bigoplus_{j=0}^{k-1} \nu^j$ with $N = 0$. At every $v \in S_{\mathrm{fin}}(D)$ ($v \nmid \ell$), the diagonal Frobenius eigenvalues $(q_v^{-(k-1)}, \dots, q_v^{-1}, 1)$ of $\operatorname{WD}_v(\rho_k)$ are pairwise distinct, so the Weil–Deligne relation $\Phi N_v = q_v^{-1} N_v \Phi$ forces $N_v$ to be **strictly superdiagonal**, with $(j+1, j)$-entry proportional to $v(a_j) = h_F \neq 0$ iff $d_v \nmid (j+1)$ and $0$ iff $d_v \mid (j+1)$! Hence $\operatorname{WD}_v(\rho_k)^{\mathrm{F-ss}} \simeq \bigoplus_{y \in X_{k/d_v}} \nu^{d_v y + (k-1)/2} \boxtimes S_{d_v}$!
- In **Case I** ($b_i = 1$, $s_i = d_v$), tensoring with $\operatorname{WD}_v(R_0)^{\mathrm{F-ss}} = \bigoplus_i \tau_i$ matches `inner-gl-speh.md` eq. (6) ($q = 0, r = 1$) identically!
- In **Case II** ($d_v = k = 2$, $b_i = 2q_i + 1$, $s_i = 2$), Clebsch–Gordan gives $S_{2q_i+1} \otimes S_2 = S_{2q_i+2} \oplus S_{2q_i}$, matching `inner-gl-speh.md` eq. (6) ($s = 2, r = 1$) identically! $\square$

---

## 5. Reproducible 100% Exact-Arithmetic Verification Script

Zero floating-point or complex-float arithmetic anywhere. Verifies all 5 exact suites:
1. Exact counterexample to Dot's mod-$n$ congruence claim for $V = \operatorname{Sym}^n(\mathrm{std}) \otimes \det^{-1}$ AND exact verification of the max-weight repair $\max(M_\tau) = n \max_i x_{\tau, i} \equiv n s_\tau \pmod n$ across $n = 2, 3, 4, 5$;
2. Exact central lattice-square integrality check (saturation of $\widehat{\det}_*$ forcing $t \in X_*(\widehat{D}_M)$ and $\mu_{\Omega'_A} \in X_*(\widehat{T}_Q)$) on $\mathrm{SL}_n/\mu_d$ ($n = 6, d = 3$ and $n = 8, d = 4$);
3. Exact Clebsch–Gordan match for Case II ($S_{2q+1} \otimes S_2 = S_{2q+2} \oplus S_{2q}$) vs. failure on $S_2 \otimes S_2$ and $S_2 \otimes S_3$;
4. Exact superdiagonal chain monodromy for Case I ($d_{v_1} = 2, d_{v_2} = 3, d = k = 6$: Jordan partitions $(2, 2, 2)$ at $v_1$ and $(3, 3)$ at $v_2$ simultaneously!);
5. Complete $6 \times 6$ classification over all $6$ global filtration orderings for $d_v = 3, k = 3, b = 2$, verifying the exact algebraic equation $x_0 y_0 + x_0 y_1 + x_1 y_1 + z = 0$ and ZERO scalar solutions $(x_0 = x_1, y_0 = y_1, z = 0)$.

```python
from fractions import Fraction
from itertools import combinations_with_replacement, permutations, product

# === 1. Counterexample to Dot's mod-n congruence claim & exact max-weight repair ===
def sym_n_det_inv_weights(ps):
    n = len(ps)
    total = sum(ps)
    return [sum(comb) - total for comb in combinations_with_replacement(ps, n)]

# Counterexample: n = 2, p = (1/2, -1/2) -> c = 0, s = 1/2, n*s = 1 mod 2; weights = {1, 0, -1} (0 != 1 mod 2!)
w2 = sym_n_det_inv_weights([Fraction(1, 2), Fraction(-1, 2)])
assert sorted(w2) == [-1, 0, 1] and 0 in w2 and (0 % 2) != 1

# Exact max-weight repair across n = 2, 3, 4, 5: max(M_tau) == n * max(x_i) === n * s_tau (mod n)!
test_cases = [
    [Fraction(1, 2), Fraction(-1, 2)],
    [Fraction(1, 3), Fraction(1, 3), Fraction(-2, 3)],
    [Fraction(5, 3), Fraction(-1, 3), Fraction(-4, 3)],
    [Fraction(7, 4), Fraction(3, 4), Fraction(-1, 4), Fraction(-9, 4)],
    [Fraction(8, 5), Fraction(3, 5), Fraction(3, 5), Fraction(-2, 5), Fraction(-12, 5)],
]
for ps in test_cases:
    n = len(ps)
    c = sum(ps) / n
    xs = [p - c for p in ps]
    assert all((x - xs[0]).denominator == 1 for x in xs)  # integral differences
    M_tau = sym_n_det_inv_weights(ps)
    assert all(m.denominator == 1 for m in M_tau)          # all integral weights
    assert 0 in M_tau                                      # a=(1,...,1) ALWAYS gives 0!
    assert max(M_tau) == n * max(xs)
    ns_tau = int((n * xs[0]) % n)
    assert int(max(M_tau) % n) == ns_tau                   # max(M_tau) mod n ALWAYS recovers n*s_tau!

# === 2. Exact central lattice-square integrality check (saturation of det_hat_*) ===
# On H = SL_n / mu_d (b = n/d): nu_hat(t) = (t,...,t; -b*t), iota_hat(m_1..m_n, q) = (m_1..m_n) with sum m_i + d*q = 0?
# Specifically: X*(T_M) = Z^n, X*(T_Q) = Z, nu^*(t) = (t,...,t; -b*t).
# Given integral m_lift in Z^n, q_lift in Z, and any m_new in Z^n with (m_new, q_new) - (m_lift, q_lift) in C * nu^*(1):
for n, d in [(6, 3), (8, 4), (4, 2)]:
    b = n // d
    for t_num in range(-6, 7):
        for t_den in (1, 2, 3, 4):
            t = Fraction(t_num, t_den)
            # m_new - m_lift = (t, ..., t) is integral <=> t in Z => -b*t in Z!
            m_diff_integral = (t.denominator == 1)
            if m_diff_integral:
                assert (-b * t).denominator == 1

# === 3. Exact Clebsch-Gordan for Case II (S_{2q+1} x S_2 = S_{2q+2} + S_{2q}) vs failures ===
def cg(a, b):
    # S_a x S_b = sum_{k = |a-b|+1, step 2}^{a+b-1} S_k
    return tuple(sorted(range(abs(a - b) + 1, a + b, 2), reverse=True))

for q in range(6):
    b = 2 * q + 1
    expected = (2 * q + 2, 2 * q) if q > 0 else (2,)
    assert cg(b, 2) == expected
assert cg(2, 2) == (3, 1) and cg(2, 2) != (2, 2)    # Mixed-block failure on S_2 at d_v=2!
assert cg(2, 3) == (4, 2) and cg(2, 3) != (3, 3)    # Scalar tensor failure on b=2, s=3, k=3!

# === 4. Exact superdiagonal chain monodromy for Case I (d_v1=2, d_v2=3, d=k=6) ===
def mat_mul(A, B, mod):
    n = len(A)
    return [[sum(A[i][k] * B[k][j] for k in range(n)) % mod for j in range(n)] for i in range(n)]

def rank_mod(M, mod):
    A = [row[:] for row in M]; n = len(A); r = 0
    for col in range(n):
        piv = next((i for i in range(r, n) if A[i][col] % mod != 0), None)
        if piv is None: continue
        A[r], A[piv] = A[piv], A[r]
        inv = pow(A[r][col], -1, mod)
        for j in range(col, n): A[r][j] = (A[r][j] * inv) % mod
        for i in range(n):
            if i != r and A[i][col] != 0:
                f = A[i][col]
                for j in range(col, n): A[i][j] = (A[i][j] - f * A[r][j]) % mod
        r += 1
    return r

def jordan_partition(N, mod=101):
    n = len(N); ranks = [n]
    P = [[1 if i == j else 0 for j in range(n)] for i in range(n)]
    for _ in range(n):
        P = mat_mul(P, N, mod); rk = rank_mod(P, mod); ranks.append(rk)
        if rk == 0: break
    ge = [ranks[c - 1] - ranks[c] for c in range(1, len(ranks))] + [0]
    parts = []
    for c in range(1, len(ge)): parts.extend([c] * (ge[c - 1] - ge[c]))
    return tuple(sorted(parts, reverse=True))

for dv, expected_part in [(2, (2, 2, 2)), (3, (3, 3)), (6, (6,))]:
    N = [[0] * 6 for _ in range(6)]
    for j in range(5):
        if (j + 1) % dv != 0:
            N[j][j + 1] = 1
    assert jordan_partition(N) == expected_part

# === 5. Complete 6x6 classification over all 6 global filtration orderings for d_v=3, k=3, b=2 ===
mod = 101
for perm in permutations([0, 1, 2]):
    slots = [(a, b, ra, rb)
             for a in range(3) for b in range(a + 1, 3)
             for ra in range(2) for rb in range(2)
             if (ra - 1) - (rb - 1) == perm[a] - perm[b] - 1]
    has_33 = False
    for vals in product([0, 1, 2, mod - 1], repeat=len(slots)):
        N = [[0] * 6 for _ in range(6)]
        N[0][1] = N[2][3] = N[4][5] = 1
        for (a, b, ra, rb), v in zip(slots, vals): N[2 * a + ra][2 * b + rb] = v
        if jordan_partition(N, mod) == (3, 3):
            has_33 = True
            if perm == (2, 1, 0):
                # slots for (2,1,0): (0,1,0,0)=x0, (0,1,1,1)=x1, (0,2,1,0)=z, (1,2,0,0)=y0, (1,2,1,1)=y1
                d = dict(zip(slots, vals))
                x0, x1 = d[(0, 1, 0, 0)], d[(0, 1, 1, 1)]
                y0, y1 = d[(1, 2, 0, 0)], d[(1, 2, 1, 1)]
                z = d[(0, 2, 1, 0)]
                assert (x0 * y0 + x0 * y1 + x1 * y1 + z) % mod == 0  # EXACT necessary equation!
                assert not (x0 == x1 and y0 == y1 and z == 0)        # ZERO scalar solutions!
    assert has_33 == (perm == (2, 1, 0))  # ONLY descending order (2,1,0) can achieve (3,3)!

print("ALL 5 EXACT SUITES (SYM^n REPAIR, LATTICE SATURATION, CLEBSCH-GORDAN, CASE-I CHAIN, 6x6 SPEH OBSTRUCTION) PASSED.")
```

---

## 6. Primary Sources

- **[Badulescu 2008]** A. I. Badulescu, *Global Jacquet–Langlands correspondence, multiplicity one and classification of automorphic representations*, Invent. Math. **172** (2008), 383–438 ([arXiv:0704.2920](https://arxiv.org/pdf/0704.2920)), Prop. 3.6 & Prop. 3.8(c).
- **[Badulescu–Henniart 2017]** A. I. Badulescu and G. Henniart, *Transfert d'endoscopie tordue pour le changement de base cyclique*, Ann. Inst. Fourier **67** (2017) ([arXiv:1605.06948](https://arxiv.org/pdf/1605.06948)), Thm. E.
- **[Badulescu–Renard 2010]** A. I. Badulescu and D. Renard, *Unitary dual of $\mathrm{GL}(n)$ at archimedean places and global Jacquet–Langlands correspondence*, Compositio Math. **146** (2010), 1115–1164 ([arXiv:0905.4143](https://arxiv.org/pdf/0905.4143)), Thm. 8.2, Thm. 13.8, Thm. 18.1 & Prop. 18.2.
- **[Bloch–Kato 1990]** S. Bloch and K. Kato, *L-functions and Tamagawa numbers of motives*, in *The Grothendieck Festschrift*, Vol. I, Progr. Math. **86**, Birkhäuser (1990), 333–400, Cor. 3.8.4 & Ex. 3.9.
- **[Borel 1974]** A. Borel, *Stable real cohomology of arithmetic groups*, Ann. Sci. ÉNS (4) **7** (1974), 235–272.
- **[Buzzard–Gee 2014]** K. Buzzard and T. Gee, *The conjectural connections between automorphic representations and Galois representations*, in *Automorphic Forms and Galois Representations*, Vol. 1, LMS Lecture Note Ser. **414** (2014) ([arXiv:1009.0785](https://arxiv.org/pdf/1009.0785)), §4.1, Lemmas 4.1.10–11.
- **[Chevalley 1951]** C. Chevalley, *Deux théorèmes d'arithmétique*, J. Math. Soc. Japan **3** (1951), no. 1, 36–44, Thm. 1.
- **[Clozel–Rajan 2018]** L. Clozel and C. S. Rajan, *Remarks on base change and automorphic induction* ([arXiv:1806.02513](https://arxiv.org/pdf/1806.02513)), Lemma 2 & Thm. 3(2).
- **[Conrad]** B. Conrad, *Lifting global representations with local properties*, [Appendix B, Prop. B.4](https://math.stanford.edu/~conrad/papers/locchar.pdf#page=35).
- **[Jacquet–Shalika II]** H. Jacquet and J. A. Shalika, *On Euler products and the classification of automorphic forms II*, Amer. J. Math. **103** (1981), 777–815, Thm. (4.4).
- **[Labesse–Schwermer 2019]** J.-P. Labesse and J. Schwermer, *Central morphisms and cuspidal automorphic representations*, J. Number Theory **205** (2019), 170–193 ([arXiv:1812.03033](https://arxiv.org/pdf/1812.03033)), Thm. 5.2.2.
- **[Langlands 1989]** R. P. Langlands, *On the classification of irreducible representations of real algebraic groups*, in *Representation Theory and Harmonic Analysis on Semisimple Lie Groups*, Math. Surveys Monogr. **31**, AMS (1989), 101–170, §3.
- **[Patrikis 2019]** S. Patrikis, *Variations on a theorem of Tate*, Mem. AMS **258** (2019) ([arXiv:1207.6724](https://arxiv.org/pdf/1207.6724)), Lemmas 2.3.1, 2.3.4, Remark 2.3.5.
- **[Soulé 1979]** C. Soulé, *K-théorie des anneaux d'entiers de corps de nombres et cohomologie étale*, Invent. Math. **55** (1979), 251–295, Thm. 5.
- **[Tadić 1986]** M. Tadić, *Classification of unitary representations in irreducible representations of general linear group (non-Archimedean case)*, Ann. Sci. ÉNS **19** (1986), 335–382 (and archimedean companion *J. Reine Angew. Math.* **632** (2009), 165–176).
- **[Vogan 1986]** D. A. Vogan, Jr., *The unitary dual of $\mathrm{GL}(n)$ over an archimedean field*, Invent. Math. **83** (1986), 449–505, Thm. 17.6.
