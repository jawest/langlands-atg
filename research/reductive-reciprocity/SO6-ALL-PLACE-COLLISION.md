# An Unconditional All-Place Collision and Exact Generic Multiplicity Two for Split $\mathrm{SO}_6$

> **Role in `jawest/langlands-atg`:** Self-contained proof note completing the worked all-place collision example of [`SO6-DEGREE-FOUR-LIFT.md`](./SO6-DEGREE-FOUR-LIFT.md) (companion to [`MINIMAL-RECONSTRUCTION-BRIDGE.md`](./MINIMAL-RECONSTRUCTION-BRIDGE.md) and [`READERS-GUIDE.md`](./READERS-GUIDE.md)). For the primary-source literature audit, the minimal order-$64$ $2$-group simplification, the irreducible/stable $S_\psi = \{1\}$ strengthening, and higher-rank $\mathrm{SO}_{2n}$ ($n \ge 3$) extensions and obstructions, see [`SO2N-LITERATURE-AND-EXTENSIONS.md`](./SO2N-LITERATURE-AND-EXTENSIONS.md).
>
> **Finite Lean certificate:** The finite group and exact $\mathbb{Z}[i]$ matrix-algebraic core ($\Gamma = (\mathbb{Z}/4\mathbb{Z})^3 \rtimes V_4$, all-256 local $\pm$ characteristic-polynomial comparison, `26 / 26 / 204` regression, and global twist obstruction) is certified in [`ReductiveReciprocity.SO6Collision`](../../lean/reductive-reciprocity/ReductiveReciprocity/SO6Collision.lean) ([certificate note](../../lean/reductive-reciprocity/SO6_COLLISION.md)). All number-field and automorphic arguments below are paper proofs external to Lean.
>
> **Scope & attribution:** Both **Theorem 1** (lower bound $m_{\mathrm{cusp}}(\pi_0) \ge 2$) and **Theorem 2** (exact upper bound $m_{\mathrm{cusp}}(\pi_0) = 2$) are **unconditional** — neither uses `constantterm/gln` nor Arthur's endoscopic classification. This note relies on classical theorems and makes **no priority claim**.

---

## One-Page Overview: The Collision, the Whittaker Datum, and the Upper Bound

**The punchline.** Over a totally imaginary number field $F$, there exist **two globally distinct oriented $\mathrm{SO}_6$-parameters** $\rho$ and $\widehat\theta(\rho) : G_F \twoheadrightarrow \Gamma \to \mathrm{SO}_6(\mathbb{C})$ (non-conjugate in $\mathrm{SO}_6(\mathbb{C})$) that **agree at every local place $v$ of $F$** (finite and archimedean), and produce **two $L^2$-orthogonal embedded copies** $V_+ \perp V_-$ of **one and the same abstract globally generic cuspidal representation** $\pi_0$ of $\mathrm{SO}_6(\mathbb{A}_F)$. Moreover, no further cuspidal copies exist: the multiplicity space $\operatorname{Hom}_{\mathrm{SO}_6(\mathbb{A}_F)}(\pi_0, \mathcal{A}_{\mathrm{cusp}}(\mathrm{SO}_6))$ is **exactly two-dimensional** ($m_{\mathrm{cusp}}(\pi_0) = 2$).

**How the two copies arise.** We start from the order-$256$ $2$-group $\Gamma = (\mathbb{Z}/4\mathbb{Z})^3 \rtimes V_4$ and its irreducible monomial representation $\tilde\rho : \Gamma \to \mathrm{SL}_4(\mathbb{Z}[i])$. On every single element $g \in \Gamma$, $\tilde\rho^\vee(g)$ is conjugate to $+\tilde\rho(g)$ or $-\tilde\rho(g)$; yet globally no character $\psi : \Gamma \to \mathbb{C}^\times$ satisfies $\tilde\rho^\vee \simeq \psi \otimes \tilde\rho$ (because three elements $a_1, a_2, a_3 \in A$ with trace $+2i$ force $\psi(a_k) = -1$, while their product $z_{222} = a_1 a_2 a_3$ has $\tilde\rho(z_{222}) = -I_4$, forcing $\psi(z_{222}) = +1 \neq (-1)^3$). Realizing $\Gamma$ over $\mathbb{Q}$ (Shafarevich) and passing via weak approximation and Krasner's lemma to a totally imaginary base field $F$ that splits all ramified local extensions (while staying linearly disjoint from $L/\mathbb{Q}$) yields an **everywhere-unramified** extension $E/F$ with $\operatorname{Gal}(E/F) \cong \Gamma$. Two quadratic automorphic inductions directly over $F$ build an everywhere-unramified cuspidal representation $\Pi$ of $\mathrm{GL}_4(\mathbb{A}_F)$ with $\omega_\Pi = \mathbf{1}$ matching $\tilde\rho$ at every place. Via the surjective central quotient $\Phi : \mathrm{GL}_4 \times \mathbb{G}_m \twoheadrightarrow \mathrm{GSO}_6$, $(g, z) \mapsto z \Lambda^2(g)$, the lifts $\sigma = \Phi_!(\Pi, \mathbf{1})$ and $\sigma^\theta = \Phi_!(\Pi^\vee, \mathbf{1})$ are distinct, multiplicity-one cuspidal representations of $\mathrm{GSO}_6(\mathbb{A}_F)$ not related by any global similitude twist, so their restriction spaces $\mathcal{R}_{\mathrm{SO}_6}(\sigma)$ and $\mathcal{R}_{\mathrm{SO}_6}(\sigma^\theta)$ are **$L^2$-orthogonal** in $\mathcal{A}_{\mathrm{cusp}}(\mathrm{SO}_6)$.

**What a fixed Whittaker datum singles out locally — and why it fails globally.** Fix a global Whittaker datum $\mathfrak{w} = (U, \psi_U)$ on $\mathrm{SO}_6$ (matching the standard Whittaker datum on $\mathrm{GL}_4$ under $\Phi$).
- *Locally:* At every place $v$ of $F$, restricting the generic representation $\sigma_v$ from $\mathrm{GSO}_6(F_v)$ to $\mathrm{SO}_6(F_v)$ produces a finite multiplicity-free sum of $\mathrm{GSO}_6(F_v)$-conjugate irreducibles ([Labesse–Schwermer, §4.1, p. 9](https://arxiv.org/pdf/1812.03033#page=9)). By Shalika's local Whittaker uniqueness on $\mathrm{GL}_4(F_v)$, **exactly one** constituent $\pi_v^{\mathfrak{w}}(\sigma_v)$ of $\sigma_v|_{\mathrm{SO}_6(F_v)}$ is $\mathfrak{w}_v$-generic, and it occurs with multiplicity $1$. Globally, the nonvanishing Whittaker integral $W_{\mathfrak{w}}$ selects $V_+ := \pi^{\mathfrak{w}}(\sigma) \hookrightarrow \mathcal{R}_{\mathrm{SO}_6}(\sigma)$ and $V_- := \pi^{\mathfrak{w}}(\sigma^\theta) \hookrightarrow \mathcal{R}_{\mathrm{SO}_6}(\sigma^\theta)$ as unique globally $\mathfrak{w}$-generic constituents.
- *Why $\mathfrak{w}$ does not distinguish $V_+$ from $V_-$:* Because $E/F$ is everywhere unramified and totally imaginary, every local decomposition group is cyclic (or trivial at $\infty$). At every place $v$ of $F$, $\Pi_v^\vee \simeq \eta_v \otimes \Pi_v$ for an unramified local quadratic character $\eta_v : F_v^\times \to \{\pm 1\}$, so $\sigma_v^{\theta_v} \simeq (\eta_v \circ \nu) \otimes \sigma_v$ and therefore $\sigma_v^{\theta_v}|_{\mathrm{SO}_6(F_v)} \simeq \sigma_v|_{\mathrm{SO}_6(F_v)}$. Uniqueness of the $\mathfrak{w}_v$-generic constituent then forces $\pi_v^{\mathfrak{w}}(\sigma_v^{\theta_v}) \simeq \pi_v^{\mathfrak{w}}(\sigma_v)$ at **every** place $v$ (compatible with spherical vectors at all finite places). Hence $V_+ \simeq V_- \simeq \pi_0$ as abstract $\mathrm{SO}_6(\mathbb{A}_F)$-representations, even though $V_+ \perp V_-$ inside $L^2_{\mathrm{cusp}}(\mathrm{SO}_6)$. Nor does the rational outer involution $\theta = \operatorname{Ad}(J_6)$ separate them: $\theta$ swaps $V_+ \leftrightarrow V_-$, so its eigenspaces are the diagonal copies $V_+ \pm V_-$, not the oriented copies $V_+$ and $V_-$.

**What extra argument gives the exact upper bound of two.** Proving $m_{\mathrm{cusp}}(\pi_0) \le 2$ requires ruling out **every** other cuspidal $\mathrm{GSO}_6$-extension $\sigma'$ of $\pi_0$, including ones not assumed to arise from $\Gamma$. Three ingredients close the gap unconditionally:
1. *Labesse–Schwermer multiplicity formula ([Thm. 5.4.1](https://arxiv.org/pdf/1812.03033#page=13)):* Because $\nu(\mathrm{GSO}_6)/\nu(Z_{\mathrm{GSO}_6}\mathrm{SO}_6) \cong \mathbb{A}_F^\times/(\mathbb{A}_F^\times)^2$ has exponent $2$, $Z_1 = Z_0 H(F)$ holds via the local–global principle for squares, and every cuspidal representation of $\mathrm{GSO}_6$ has multiplicity $1$, $m_{\mathrm{cusp}}(\pi_0)$ equals the index $|Y(\sigma)/(X_{\mathrm{loc}}(\sigma)\cdot X)|$, counting cuspidal $\Pi'$ on $\mathrm{GL}_4(\mathbb{A}_F)$ ($\omega_{\Pi'} = \mathbf{1}$) obeying $\Pi'_v \simeq \eta_v \otimes \Pi_v$ ($\eta_v^2 = \mathbf{1}$) at all places, modulo global quadratic twists.
2. *Base change to $E$ and Rankin–Selberg pole order:* Iterated quadratic cyclic base change along the $2$-group $E/F$ sends $\Pi'$ to an isobaric $\Pi'_E = \boxplus_a \rho_a^{\boxplus d_a}$ whose Satake parameters are scalar signs $\tilde\eta_w(\varpi_w) I_4$ almost everywhere. Comparing the pole order $16$ of $(\zeta_E^{S_E}(s))^{16}$ with the Jacquet–Shalika upper bound $\sum d_a^2 \le (\sum d_a n_a)^2 = 16$ forces $\Pi'_E = \chi_E^{\boxplus 4}$ for a single $\Gamma$-invariant quadratic Hecke character $\chi_E$ of $E$.
3. *$2$-group Artin descent and source-block $\mathrm{O}_6$-conjugacy:* Passing to $L' = E^{\ker \chi_E}$ (a central $2$-group extension $\widetilde\Gamma$ of $\Gamma$) makes $\mathrm{BC}_{L'/F}(\Pi') = \mathbf{1}_{L'}^{\boxplus 4}$. Induction on $|\widetilde\Gamma|$ via cyclic base-change fibers and Taketa's M-group theorem proves $\Pi'$ matches an Artin representation $\tilde\rho' : \widetilde\Gamma \to \mathrm{SL}_4(\mathbb{C})$ whose exterior square factors through $\Gamma$ with the same trace as $\rho = r_{01} \oplus r_{02} \oplus r_{03}$. Correcting a $\mathrm{GL}_6$-intertwiner $A$ by an equivariant $J_6$-self-adjoint square root $D$ on the source blocks yields $h = A D^{-1} \in \mathrm{O}_6(\mathbb{C})$ intertwining $\Lambda^2(\tilde\rho')$ with $\rho$, forcing $\Pi' \simeq \alpha \otimes \Pi$ or $\alpha \otimes \Pi^\vee$ for a global quadratic Hecke character $\alpha$, and hence $m_{\mathrm{cusp}}(\pi_0) = 2$.

---

## Main Theorems (Unconditional — Without `gln` and Without Arthur)

Fix the split orthogonal group $\mathrm{SO}_6 = \mathrm{SO}(J_6)$, its similitude group $\mathrm{GSO}_6 = \mathrm{GO}(J_6)^\circ$ with similitude character $\nu : \mathrm{GSO}_6 \twoheadrightarrow \mathbb{G}_m$, the rational outer involution $\theta = \operatorname{Ad}(J_6)$, and a global Whittaker datum $\mathfrak{w} = (U, \psi_U)$ on $\mathrm{SO}_6$.

**Theorem 1 (Unconditional All-Place Split $\mathrm{SO}_6$ Collision and Lower Bound $m_{\mathrm{cusp}}(\pi_0) \ge 2$).**
There exist a totally imaginary number field $F$, an everywhere-unramified Galois extension $E/F$ with $\operatorname{Gal}(E/F) \cong \Gamma := (\mathbb{Z}/4\mathbb{Z})^3 \rtimes V_4$, and an irreducible, cuspidal, everywhere-unramified, unitary, $L$-algebraic automorphic representation $\Pi$ of $\mathrm{GL}_4(\mathbb{A}_F)$ with $\omega_\Pi = \mathbf{1}$ matching $\tilde\rho : \Gamma \to \mathrm{SL}_4(\mathbb{Z}[i])$ at every place of $F$, such that:

1. **Distinct oriented parameters, locally identical everywhere:** The two global parameters $\rho := \Lambda^2 \circ \tilde\rho$ and $\widehat\theta(\rho) = \Lambda^2 \circ \tilde\rho^\vee : G_F \twoheadrightarrow \Gamma \to \mathrm{SO}_6(\mathbb{C})$ are **not** $\mathrm{SO}_6(\mathbb{C})$-conjugate globally, yet $\rho|_{W_{F_v}}$ and $\widehat\theta(\rho)|_{W_{F_v}}$ are $\mathrm{SO}_6(\mathbb{C})$-conjugate at **every** place $v$ of $F$.
2. **Non-twist-equivalent multiplicity-one $\mathrm{GSO}_6$ realizations:** Under $\Phi : \mathrm{GL}_4 \times \mathbb{G}_m \twoheadrightarrow \mathrm{GSO}_6$, $(g, z) \mapsto z \Lambda^2(g)$ ([`SO6-DEGREE-FOUR-LIFT.md` Thm. 3.1](./SO6-DEGREE-FOUR-LIFT.md#31-the-mathrmgso_6-stage-exact-bijection-multiplicity-one-and-resolution-of-quadratic-twists)),
   $$\sigma \;:=\; \Phi_!(\Pi, \mathbf{1}), \qquad \sigma^\theta \;=\; \Phi_!(\Pi^\vee, \mathbf{1}) \;\subset\; \mathcal{A}_{\mathrm{cusp}}(\mathrm{GSO}_6)$$
   are distinct, multiplicity-one, globally $\mathfrak{w}$-generic cuspidal representations of $\mathrm{GSO}_6(\mathbb{A}_F)$ with central character $\mathbf{1}$, and **no** global Hecke character $\psi : \mathbb{A}_F^\times/F^\times \to \mathbb{C}^\times$ (of any order or ramification) satisfies $\sigma^\theta \simeq (\psi \circ \nu) \otimes \sigma$ (equivalently $\Pi^\vee \simeq \psi \otimes \Pi$).
3. **Two $L^2$-orthogonal embedded copies of one abstract globally $\mathfrak{w}$-generic $\mathrm{SO}_6$ representation ($m_{\mathrm{cusp}} \ge 2$):** Their embedded restriction spaces $\mathcal{R}_{\mathrm{SO}_6}(\sigma)$ and $\mathcal{R}_{\mathrm{SO}_6}(\sigma^\theta) = \mathcal{R}_{\mathrm{SO}_6}(\sigma)^\theta$ are distinct and **$L^2$-orthogonal** in $L^2_{\mathrm{cusp}}(\mathrm{SO}_6(F)\backslash\mathrm{SO}_6(\mathbb{A}_F))$. Their unique globally $\mathfrak{w}$-generic irreducible constituents
   $$V_+ \;:=\; \pi^{\mathfrak{w}}(\sigma) \;\hookrightarrow\; \mathcal{R}_{\mathrm{SO}_6}(\sigma), \qquad V_- \;:=\; \pi^{\mathfrak{w}}(\sigma^\theta) \;\hookrightarrow\; \mathcal{R}_{\mathrm{SO}_6}(\sigma^\theta)$$
   satisfy
   $$V_+ \;\simeq\; V_- \qquad\text{as abstract irreducible cuspidal representations of } \mathrm{SO}_6(\mathbb{A}_F), \qquad V_+ \perp V_-.$$
   Setting $\pi_0 := \pi^{\mathfrak{w}}(\sigma)$, the multiplicity space $\mathcal{M}(\pi_0) := \operatorname{Hom}_{\mathrm{SO}_6(\mathbb{A}_F)}(\pi_0, \mathcal{A}_{\mathrm{cusp}}(\mathrm{SO}_6))$ has dimension **$m_{\mathrm{cusp}}(\pi_0) \ge 2$**.

**Theorem 2 (Unconditional Exact Upper Bound: $m_{\mathrm{cusp}}(\pi_0) = 2$).**
For the globally $\mathfrak{w}$-generic cuspidal representation $\pi_0 = \pi^{\mathfrak{w}}(\sigma)$ of Theorem 1:
1. Every cuspidal automorphic representation $\sigma'$ of $\mathrm{GSO}_6(\mathbb{A}_F)$ with central character $\omega_{\sigma'} = \mathbf{1}$ whose restriction to $\mathrm{SO}_6(\mathbb{A}_F)$ contains $\pi_0$ satisfies
   $$\sigma' \;\simeq\; (\alpha \circ \nu) \otimes \sigma \qquad\text{or}\qquad \sigma' \;\simeq\; (\alpha \circ \nu) \otimes \sigma^\theta$$
   for some global quadratic Hecke character $\alpha : \mathbb{A}_F^\times / F^\times \to \{\pm 1\}$.
2. Consequently, by the Labesse–Schwermer generic multiplicity formula ([arXiv:1812.03033, Thm. 5.4.1](https://arxiv.org/pdf/1812.03033#page=13)), the multiplicity space $\mathcal{M}(\pi_0) = \operatorname{Hom}_{\mathrm{SO}_6(\mathbb{A}_F)}(\pi_0, \mathcal{A}_{\mathrm{cusp}}(\mathrm{SO}_6))$ is **two-dimensional**, i.e.
   $$m_{\mathrm{cusp}}(\pi_0) \;=\; \mathbf{2},$$
   and the full $\pi_0$-isotypic component $\mathcal{A}_{\mathrm{cusp}}(\mathrm{SO}_6)[\pi_0] = V_+ \oplus V_- \cong \pi_0 \otimes \mathcal{M}(\pi_0)$ has length $2$ as an $\mathrm{SO}_6(\mathbb{A}_F)$-module.

### Exact Boundary Between the Lean 4 Finite Certificate and the Paper Proof

| Component | Status | Exact artifact / reference |
|---|---|---|
| Order-$256$ enumeration of $\Gamma = (\mathbb{Z}/4\mathbb{Z})^3 \rtimes V_4$, unitary $\mathrm{SL}_4(\mathbb{Z}[i])$ homomorphism `rep`, irreducibility norm $\sum |\operatorname{tr}\tilde\rho|^2 = 256$ | **Machine-checked in Lean 4** | [`SO6Collision.lean`](../../lean/reductive-reciprocity/ReductiveReciprocity/SO6Collision.lean): `card_allGamma`, `nodup_allGamma`, `mem_allGamma`, `rep_one`, `rep_mul`, `rep_det_one`, `rep_unitary`, `rep_irred_norm` |
| Exact $\det(X I_4 - M) \in \mathbb{Z}[i][X]$ comparison on all $256$ elements ($\tilde\rho^\vee(g)$ vs. $\pm\tilde\rho(g)$) and `26 / 26 / 204` sign-class split | **Machine-checked in Lean 4** | `charpolyDet_eq_charpoly`, `local_charpoly_sign`, `sign_counts` |
| Global twist obstruction from $a_1 a_2 a_3 = z_{222}$ over any commutative ring $R$ with $1 \neq 0$ and $2$ regular (including $\mathbb{C}$ and $\overline{\mathbb{Q}}_\ell$) | **Machine-checked in Lean 4** | `test_sum`, `test_traces`, `test_dual_traces`, `no_global_twist` ([certificate note](../../lean/reductive-reciprocity/SO6_COLLISION.md)) |
| Exterior-square $2+2+2$ orthogonal block decomposition $\rho = r_{01} \oplus r_{02} \oplus r_{03}$, $P_{J_6} \equiv 0$, and polarized Pfaffian $Q_{J_6} = \pm 16i$ | **Paper proof + exact $\mathbb{Z}[i]$ Python script** | §1 (Prop. 1.1(4)) and §6 |
| Totally imaginary base field $F$ with everywhere-unramified $E/F$, $\operatorname{Gal}(E/F) \cong \Gamma$ | **Paper proof (external to Lean)** | §2 (Shafarevich, Chebotarev, weak approximation, Krasner's lemma) |
| Two-step automorphic induction $\Pi$ over $F$, all-place comparison, global non-equivalence, local quadratic twist, and $V_+ \simeq V_-$, $V_+ \perp V_-$ (**Theorem 1**) | **Paper proof (external to Lean)** | §§3–4.1 (Badulescu–Henniart / Arthur–Clozel, Shalika, Labesse–Schwermer §4.1, [`SO6-DEGREE-FOUR-LIFT.md`](./SO6-DEGREE-FOUR-LIFT.md) Thms. 3.1–3.2) |
| Exact generic cuspidal multiplicity $m_{\mathrm{cusp}}(\pi_0) = 2$ (**Theorem 2**) | **Paper proof (external to Lean)** | §4.2 (Labesse–Schwermer §5.1–5.5, Badulescu–Henniart, Clozel–Rajan, Jacquet–Shalika II, Taketa, source-block $\mathrm{O}_6$-conjugacy) |
| Full discrete weak-equivalence packet / non-generic realizations | **External reconciliation with Arthur** | §5.2–5.3 (Arthur's even-orthogonal Case C, $m_{\mathrm{disc}}(\pi_0) = 2$) |

---

## 1. The Finite Group $\Gamma = (\mathbb{Z}/4\mathbb{Z})^3 \rtimes V_4$ (Lean-Certified Finite Core)

Let $A := (\mathbb{Z}/4\mathbb{Z})^3$ and define four characters $c_0, c_1, c_2, c_3 : A \to \{\pm 1, \pm i\}$ on $a = (a_0, a_1, a_2) \in A$ by
$$c_0(a) = i^{a_0},\qquad c_1(a) = i^{a_1},\qquad c_2(a) = i^{a_2},\qquad c_3(a) = i^{-(a_0 + a_1 + a_2)},$$
so $c_0 c_1 c_2 c_3 = \mathbf{1}$. Let $V_4 = \{\mathrm{id}, s, t, st\} \le A_4$ act on $\{0, 1, 2, 3\}$ by $s = (0\,1)(2\,3)$, $t = (0\,2)(1\,3)$, $st = (0\,3)(1\,2)$, and hence on $A$ by $c_j(h \cdot a) = c_{h(j)}(a)$ (note $h^{-1} = h$ in $V_4$). Form the order-$256$ finite $2$-group
$$\Gamma \;:=\; A \rtimes V_4, \qquad A \;\trianglelefteq\; H := A \rtimes \langle s \rangle \;\trianglelefteq\; \Gamma \qquad ([H : A] = [\Gamma : H] = 2).$$
Define the monomial representation $\tilde\rho := \operatorname{Ind}_A^\Gamma(c_0) = \operatorname{Ind}_H^\Gamma(\operatorname{Ind}_A^H(c_0)) : \Gamma \to \mathrm{SL}_4(\mathbb{Z}[i])$ by $\tilde\rho(a, h)\,e_j = c_{h(j)}(a)\,e_{h(j)}$, and set $\rho := \Lambda^2 \circ \tilde\rho : \Gamma \to \mathrm{SO}_6(\mathbb{Z}[i])$ in the ordered bivector basis $(v_0, \dots, v_5)$ of [`SO6-DEGREE-FOUR-LIFT.md` §1](./SO6-DEGREE-FOUR-LIFT.md#1-type-d_3--a_3-central-maps-and-the-surjective-quotient-phi--mathrmgl_4-times-mathbbg_m-twoheadrightarrow-mathrmgso_6) (Gram matrix $J_6 = \mathrm{antidiag}(1^6)$).

**Proposition 1.1 (Finite Group Properties — Machine-Checked Core + Exterior-Square Decomposition).**
1. **Unitary $\mathrm{SL}_4(\mathbb{Z}[i])$ homomorphism & irreducibility (Lean-certified):** $\tilde\rho : \Gamma \to \mathrm{SL}_4(\mathbb{Z}[i])$ is a unitary, determinant-one group homomorphism (`rep_one`, `rep_mul`, `rep_det_one`, `rep_unitary`), so the contragredient $\tilde\rho^\vee(g) = (\tilde\rho(g)^{-1})^T$ equals the entrywise complex conjugate $\overline{\tilde\rho(g)}$. Moreover $\sum_{g \in \Gamma} |\operatorname{tr}\tilde\rho(g)|^2 = 256 = |\Gamma|$ (`rep_irred_norm`), so $\tilde\rho$ is irreducible. In the two-step induction tower, $c_0^s = c_1 \neq c_0$ on $A$, so $\tilde\tau := \operatorname{Ind}_A^H(c_0)$ is irreducible of degree $2$, and $\tilde\tau|_A = c_0 \oplus c_1$ is disjoint from $\tilde\tau^t|_A = c_2 \oplus c_3$, so $\tilde\tau^t \not\simeq \tilde\tau$ on $H$.
2. **Local $\pm$ characteristic-polynomial comparison on all $256$ elements (Lean-certified):** For **every** $g \in \Gamma$,
   $$\det(X I_4 - \tilde\rho^\vee(g)) = \det(X I_4 - \tilde\rho(g)) \quad\text{or}\quad \det(X I_4 - \tilde\rho^\vee(g)) = \det(X I_4 + \tilde\rho(g))$$
   (`local_charpoly_sign`, with `charpolyDet_eq_charpoly`). Among the $256$ elements, exactly **$26$** match $+$ only, **$26$** match $-$ only, and **$204$** match both $\pm$ (`sign_counts`). Because $\tilde\rho(g)$ and $\tilde\rho^\vee(g)$ are unitary (hence semisimple over $\mathbb{C}$), equal characteristic polynomials imply that for every $g \in \Gamma$ there exists $\epsilon(g) \in \{\pm 1\}$ with
   $$\tilde\rho^\vee(g) \;\sim_{\mathrm{GL}_4(\mathbb{C})}\; \epsilon(g)\,\tilde\rho(g).$$
3. **Global twist obstruction (Lean-certified):** On the three test elements $a_1 = ((1,1,0), 0)$, $a_2 = ((1,0,1), 0)$, $a_3 = ((0,1,1), 0)$ and $z_{222} = ((2,2,2), 0)$ in $A \subset \Gamma$, we have $a_1 a_2 a_3 = z_{222}$ (`test_sum`), $\operatorname{tr}\tilde\rho(a_k) = +2i$, $\operatorname{tr}\tilde\rho^\vee(a_k) = -2i$, and $\operatorname{tr}\tilde\rho(z_{222}) = \operatorname{tr}\tilde\rho^\vee(z_{222}) = -4$ (`test_traces`, `test_dual_traces`). Hence (`no_global_twist`) for **any** field $K$ of characteristic $\neq 2$ (such as $\mathbb{C}$ or $\overline{\mathbb{Q}}_\ell$), **no** homomorphism $\psi : \Gamma \to K^\times$ of any order satisfies $\operatorname{tr}(\tilde\rho^\vee(g)) = \psi(g)\operatorname{tr}(\tilde\rho(g))$ for all $g \in \Gamma$ (since $a_1, a_2, a_3$ force $\psi(a_k) = -1 \implies \psi(z_{222}) = (-1)^3 = -1$, while $z_{222}$ forces $-4 = -4\psi(z_{222}) \implies \psi(z_{222}) = +1$). By [`SO6-DEGREE-FOUR-LIFT.md` Thm. 2.1(3)](./SO6-DEGREE-FOUR-LIFT.md#22-exact-orientation-recovery-contragredient-swap-and-automatic-irreducibility), $\rho = \Lambda^2 \circ \tilde\rho$ and $\widehat\theta(\rho) = \Lambda^2 \circ \tilde\rho^\vee$ are **not** $\mathrm{SO}_6(\mathbb{C})$-conjugate.
4. **Discrete $2 + 2 + 2$ orthogonal block decomposition (paper + exact Python regression in §6):** In the bivector basis $(v_0, \dots, v_5)$, the three hyperbolic planes $V_1 := \operatorname{span}\{v_0, v_5\}$, $V_2 := \operatorname{span}\{v_1, v_4\}$, $V_3 := \operatorname{span}\{v_2, v_3\}$ are $\Gamma$-invariant and pairwise $J_6$-orthogonal, giving
   $$\rho \;=\; \Lambda^2(\tilde\rho) \;=\; r_{01} \oplus r_{02} \oplus r_{03} \;:\; \Gamma \;\longrightarrow\; \mathrm{SO}_6(\mathbb{Z}[i]),$$
   where $r_{01}, r_{02}, r_{03}$ are **three pairwise nonisomorphic, irreducible, $2$-dimensional orthogonal representations** (each preserving $\bigl(\begin{smallmatrix}0&1\\1&0\end{smallmatrix}\bigr)$, hence self-dual, with $\det r_{01}, \det r_{02}, \det r_{03}$ equal to the three nontrivial quadratic characters $\eta_{01}, \eta_{02}, \eta_{03}$ of $\Gamma/A \cong V_4$, whose product is $\mathbf{1}$). Also $P_{J_6}(\rho(g)) = 0$ identically on all $256$ elements while $Q_{J_6}(\rho(1,0,0), \rho(0,1,0), \rho(0,0,1)) = -16i \neq +16i$.

---

## 2. Base-Field Construction via Weak Approximation and Krasner's Lemma

To remove **all** ramified finite places and **all** real places without ever applying solvable base change from $\mathbb{Q}$ to a possibly non-solvable field $F$, we construct $F/\mathbb{Q}$ directly using Shafarevich's theorem, weak approximation, and Krasner's lemma ([Stacks Project, Tag 0BU9](https://stacks.math.columbia.edu/tag/0BU9)).

**Proposition 2.1 (Everywhere-Unramified Totally Imaginary Base Field $F$).**
There exist a totally imaginary number field $F$ and a Galois extension $E/F$ such that:
1. $\operatorname{Gal}(E/F) \cong \Gamma = (\mathbb{Z}/4\mathbb{Z})^3 \rtimes V_4$;
2. $E/F$ is **unramified at every finite place of $F$** (so every finite decomposition group $D_v(E/F)$ is cyclic);
3. every archimedean completion of $F$ is $\mathbb{C}$ (so every archimedean decomposition group $D_v(E/F)$ is trivial).

*Proof.*
1. **Realization over $\mathbb{Q}$:** Since $\Gamma$ is a finite $2$-group (hence solvable), Shafarevich's theorem supplies a Galois extension $L/\mathbb{Q}$ with $\operatorname{Gal}(L/\mathbb{Q}) \cong \Gamma$. Let $S_{\mathrm{ram}}$ be the finite set of rational primes ramifying in $L/\mathbb{Q}$, and for each $p \in S_{\mathrm{ram}}$ let $L_p$ be a completion of $L$ above $p$ with local degree $d_p := [L_p : \mathbb{Q}_p] \mid 256$.
2. **Auxiliary completely split prime $q$:** By Chebotarev's density theorem, choose a rational prime $q \notin S_{\mathrm{ram}}$ that splits completely in $L/\mathbb{Q}$.
3. **Prescribed local polynomials of common degree $N$:** Put $N := \operatorname{lcm}(\{2\} \cup \{d_p : p \in S_{\mathrm{ram}}\})$ (an even divisor of $256$) and $m_p := N / d_p \in \mathbb{Z}_{\ge 1}$. Prescribe monic separable degree-$N$ polynomials at $S_{\mathrm{ram}} \cup \{q, \infty\}$:
   - *At $p \in S_{\mathrm{ram}}$:* Pick a primitive element $\alpha_p \in L_p$ of $L_p/\mathbb{Q}_p$ with minimal polynomial $m_{\alpha_p} \in \mathbb{Q}_p[x]$ of degree $d_p$. Choosing $m_p$ integers $c_1, \dots, c_{m_p} \in \mathbb{Z}$ whose differences avoid the finite set $\{\sigma(\alpha_p) - \alpha_p : \sigma \in \operatorname{Gal}(L_p/\mathbb{Q}_p)\}$ makes $g_{p,j}(x) := m_{\alpha_p}(x - c_j)$ pairwise coprime monic irreducibles of degree $d_p$; set $P_p(x) := \prod_{j=1}^{m_p} g_{p,j}(x) \in \mathbb{Q}_p[x]$.
   - *At $\infty$:* Set $P_\infty(x) := \prod_{j=1}^{N/2} ((x - j)^2 + 1) \in \mathbb{R}[x]$ (separable, strictly positive on $\mathbb{R}$).
   - *At $q$:* Lift a monic irreducible degree-$N$ polynomial from $\mathbb{F}_q[x]$ to a monic $P_q(x) \in \mathbb{Z}_q[x]$ (irreducible and separable over $\mathbb{Q}_q$).
4. **Weak approximation and Krasner's lemma:** Choose a monic degree-$N$ polynomial $P(x) \in \mathbb{Q}[x]$ sufficiently close to $P_p$ in $\mathbb{Q}_p[x]$ ($p \in S_{\mathrm{ram}}$), to $P_q$ in $\mathbb{Q}_q[x]$, and to $P_\infty$ in $\mathbb{R}[x]$.
   - *Irreducibility and linear disjointness from $L$:* By Krasner's lemma ([Stacks Project, Tag 0BU9](https://stacks.math.columbia.edu/tag/0BU9)), $P$ is irreducible over $\mathbb{Q}_q$, hence over $\mathbb{Q}$, so $F := \mathbb{Q}[x]/(P(x))$ has degree $N$ and a unique place $w_q \mid q$ with $[F_{w_q} : \mathbb{Q}_q] = N$. Writing $M := F \cap L$, $q$ splits completely in $M/\mathbb{Q}$, so $M_{w_q|_M} = \mathbb{Q}_q$ and $[F : M] \ge [F_{w_q} : \mathbb{Q}_q] = N = [F : \mathbb{Q}]$, forcing $F \cap L = \mathbb{Q}$. Thus $E := FL$ is Galois over $F$ with $\operatorname{Gal}(E/F) \xrightarrow{\sim} \operatorname{Gal}(L/\mathbb{Q}) \cong \Gamma$.
   - *Trivial completions above $S_{\mathrm{ram}}$:* For $p \in S_{\mathrm{ram}}$, Hensel's lemma + Krasner's lemma factor $P$ over $\mathbb{Q}_p$ into $m_p$ irreducibles $h_{p,j}$ with $\mathbb{Q}_p[x]/(h_{p,j}) \cong \mathbb{Q}_p[x]/(g_{p,j}) \cong L_p$. Hence every completion $F_w$ ($w \mid p$) contains an isomorphic copy of $L_p$, giving $(FL)_w = F_w$ and $D_w(E/F) = \{1\}$.
   - *Totally imaginary archimedean places:* $P_\infty$ is bounded away from $0$ on $\mathbb{R}$ and $N$ is even, so $P(x) > 0$ for all $x \in \mathbb{R}$; hence $F_w \cong \mathbb{C}$ and $D_w(E/F) = \{1\}$ for all $w \mid \infty$.
   - *Unramified at all other finite places:* For $w \mid p$ with $p \notin S_{\mathrm{ram}}$, $L/\mathbb{Q}$ is unramified at $p$, so $E/F = FL/F$ is unramified at $w$ and $D_w(E/F) = \langle \operatorname{Frob}_w \rangle$ is cyclic. $\square$

---

## 3. All-Unramified Automorphic Induction Over $F$ and Local–Global Twist Comparison

### 3.1 Quadratic Automorphic Induction: Explicit Local Formulas at Split, Inert Unramified, and Complex Places

Let $K'/K$ be a quadratic extension of number fields with $\operatorname{Gal}(K'/K) = \langle \gamma \rangle \cong C_2$ and quadratic Hecke character $\omega_{K'/K}$, and let $\tau$ be an irreducible unitary cuspidal automorphic representation of $\mathrm{GL}_m(\mathbb{A}_{K'})$ with $\tau^\gamma \not\simeq \tau$. By **Arthur–Clozel** (*Simple Algebras, Base Change, and the Advanced Theory of the Trace Formula*, Ann. of Math. Stud. **120**, 1989, Ch. 3) as restated with every-place Shintani compatibility in **[Badulescu–Henniart, Theorem E(b), p. 20](https://arxiv.org/pdf/1605.06948#page=20)**, there exists a unitary cuspidal automorphic representation $\pi = \mathrm{AI}_{K'/K}(\tau)$ of $\mathrm{GL}_{2m}(\mathbb{A}_K)$ satisfying:
- $\pi \otimes \omega_{K'/K} \simeq \pi$ (so $m(\pi) = 1$, since $r(\tau) = 2$); and
- $\Pi := \tau \boxplus \tau^\gamma$ is the Shintani lift (base change) of $\pi$ at **every** place $v$ of $K$.

*(Citation note: Local non-archimedean automorphic induction is constructed directly by Henniart–Herb, *Duke Math. J.* **78** (1995), 131–192, and globally by Arthur–Clozel (1989, Ch. 3); because we do not have those two print volumes on disk to verify internal theorem numbers, we derive all three local formulas below directly from the page-verified statements of [Badulescu–Henniart, arXiv:1605.06948](https://arxiv.org/pdf/1605.06948) and [Jacquet–Shalika II](https://www.math.columbia.edu/~hj/On%20Euler%20products%20II.pdf).)*

**Proposition 3.0 (Local Formula at Every Unramified or Complex Place).**
Let $\pi = \mathrm{AI}_{K'/K}(\tau)$ be as above. At any place $v$ of $K$ that is either complex archimedean or finite and unramified in $K'/K$ with $\tau_w$ unramified unitary principal series for all $w \mid v$, the local component $\pi_v$ is uniquely determined as follows:

1. **Split finite place $v$ ($v = w_1 w_2$ in $K'$, $K'_{w_1} = K'_{w_2} = K_v$):**
   Here $K'_v = K_v \times K_v$ and $\gamma$ swaps $w_1 \leftrightarrow w_2$, so the $w_1$-component of $\tau \boxplus \tau^\gamma$ is $\tau_{w_1} \boxplus \tau_{w_2}$. By [Badulescu–Henniart, §4, p. 17](https://arxiv.org/pdf/1605.06948#page=17), $\Pi_v = (\tau_{w_1} \boxplus \tau_{w_2}) \boxtimes (\tau_{w_2} \boxplus \tau_{w_1})$ is a Shintani lift of $\pi_v$ if and only if $\tau_{w_1} \boxplus \tau_{w_2}$ is a Shintani lift of $\pi_v$ for $\gamma^2 = \mathrm{id}$, giving the **sum over both places above $v$**:
   $$\pi_v \;\simeq\; \tau_{w_1} \boxplus \tau_{w_2} \;=\; \operatorname{Ind}_{P_{m,m}(K_v)}^{\mathrm{GL}_{2m}(K_v)}\bigl(\tau_{w_1} \boxtimes \tau_{w_2}\bigr),$$
   which is irreducible unitary unramified principal series with Satake parameter $t(\tau_{w_1}) \oplus t(\tau_{w_2})$.
2. **Inert unramified finite place $v$ ($w \mid v$ unique, $K'_w/K_v$ unramified quadratic with uniformizer $\varpi_v = \varpi_w$):**
   Write the unramified unitary principal series $\tau_w = \mu_1 \times \dots \times \mu_m$ with Satake eigenvalues $\alpha_j = \mu_j(\varpi_w)$ ($|\alpha_j| = 1$). Because each $\mu_j$ is unramified, $\mu_j^\gamma = \mu_j$, so $\tau_w \boxplus \tau_w^\gamma = \mu_1 \times \mu_1 \times \dots \times \mu_m \times \mu_m$. For each $j$, pick an unramified unitary character $\tilde\mu_j : K_v^\times \to \mathbb{C}^\times$ with $\tilde\mu_j(\varpi_v)^2 = \alpha_j$ (so $\tilde\mu_j \circ N_{K'_w/K_v} = \mu_j$ and $(\omega_{K'_w/K_v}\tilde\mu_j) \circ N_{K'_w/K_v} = \mu_j$). Then $\pi_v$ is the unramified unitary principal series given by the **$\pm$ square-root Satake pairs** $\{\pm \alpha_j^{1/2}\}_{j=1}^m$:
   $$\pi_v \;\simeq\; \tilde\mu_1 \times \bigl(\omega_{K'_w/K_v}\tilde\mu_1\bigr) \times \dots \times \tilde\mu_m \times \bigl(\omega_{K'_w/K_v}\tilde\mu_m\bigr).$$
   *Proof from [Badulescu–Henniart](https://arxiv.org/pdf/1605.06948):* Because $\pi$ is unitary cuspidal, $\pi_v$ is unitary and generic; by Tadić's classification ([§2.1, p. 5](https://arxiv.org/pdf/1605.06948#page=5)), $\pi_v$ is an irreducible product of square-integrable representations $\delta_i$ and complementary-series pairs $\nu^{a_r}\delta'_r \times \nu^{-a_r}\delta'_r$ ($a_r \in (0, 1/2)$). By [Prop. 6.1(b)–(c) and Prop. 6.5 (pp. 20–24)](https://arxiv.org/pdf/1605.06948#page=24), the Shintani lift of $\pi_v$ is the product of the Shintani lifts of these factors. Comparing against $\tau_w \boxplus \tau_w^\gamma = \mu_1^{\times 2} \times \dots \times \mu_m^{\times 2}$ via uniqueness of Tadić factors ([§2.1, p. 5](https://arxiv.org/pdf/1605.06948#page=5)):
   - no complementary-series factor ($a_r > 0$) can occur, since all $\mu_j$ are unitary (exponent $0$);
   - no non-cuspidal square-integrable segment $Z(\rho, k)$ ($k \ge 2$) can occur, since by [Theorem A(b)(iii), p. 13](https://arxiv.org/pdf/1605.06948#page=13) its lift consists of segments of length $k \ge 2$;
   - no cuspidal $\delta$ of degree $d \ge 2$ can occur, since by [Theorem A(a)(i)–(ii), p. 13](https://arxiv.org/pdf/1605.06948#page=13) its lift is either cuspidal of degree $d \ge 2$ (when $\delta \not\simeq \delta\omega_{K'_w/K_v}$) or $\rho' \times \rho'^\gamma$ with $\rho'$ cuspidal of degree $d/2$ and $\rho'^\gamma \not\simeq \rho'$ (when $\delta \simeq \delta\omega_{K'_w/K_v}$); the first cannot yield degree-$1$ factors, and the second has $d/2 \ge 2$ if $d \ge 3$ and $\rho'^\gamma \not\simeq \rho'$ if $d = 2$, whereas every $\mu_j$ has degree $1$ and satisfies $\mu_j^\gamma = \mu_j$.
   Hence $\pi_v = \chi_1 \times \dots \times \chi_{2m}$ for $2m$ unitary characters $\chi_i$ of $K_v^\times$ whose norm pullbacks $\chi_i \circ N_{K'_w/K_v}$ give the multiset $\{\mu_1, \mu_1, \dots, \mu_m, \mu_m\}$. Because $K'_w/K_v$ is unramified quadratic ($N(\mathcal{O}_{K'_w}^\times) = \mathcal{O}_{K_v}^\times$), every $\chi_i$ is unramified and lies in the $2$-element norm fiber $\{\tilde\mu, \omega_{K'_w/K_v}\tilde\mu\}$ above its image $\mu$. Finally, global $\omega_{K'/K}$-invariance ($\pi \otimes \omega_{K'/K} \simeq \pi$) gives local invariance $\pi_v \otimes \omega_{K'_w/K_v} \simeq \pi_v$, which swaps $\tilde\mu \leftrightarrow \omega_{K'_w/K_v}\tilde\mu$ inside each disjoint $2$-element fiber and forces equal multiplicity for both characters in every fiber (even when eigenvalues $\alpha_j$ coincide!). This uniquely yields $\pi_v \simeq \tilde\mu_1 \times (\omega_{K'_w/K_v}\tilde\mu_1) \times \dots \times \tilde\mu_m \times (\omega_{K'_w/K_v}\tilde\mu_m)$, matching $\operatorname{Ind}_{W_{K'_w}}^{W_{K_v}}$ since $\operatorname{Frob}_v^2 = \operatorname{Frob}_w$. $\square$
3. **Complex archimedean place $v \mid \infty$ ($K_v \cong \mathbb{C}$):**
   Every complex place $v$ of $K$ splits completely into two complex places $w_1, w_2$ of $K'$ with $K'_{w_1} \cong K'_{w_2} \cong \mathbb{C}$ (so $K'_v = \mathbb{C} \times \mathbb{C}$). Applying the split-place Shintani relation ([Badulescu–Henniart, §4, p. 17](https://arxiv.org/pdf/1605.06948#page=17) and [§2.6, p. 12](https://arxiv.org/pdf/1605.06948#page=12)) gives the exact same sum over both places above $v$:
   $$\pi_v \;\simeq\; \tau_{w_1} \boxplus \tau_{w_2} \;=\; \operatorname{Ind}_{P_{m,m}(\mathbb{C})}^{\mathrm{GL}_{2m}(\mathbb{C})}\bigl(\tau_{w_1} \boxtimes \tau_{w_2}\bigr),$$
   which is irreducible unitary principal series whenever $\tau_{w_1}, \tau_{w_2}$ are unitary principal series.

*(Notice why the direct $\omega_v$-invariance argument in (2) is strictly better than claiming a "singleton tempered base-change fiber": for a non-elliptic principal series $\tau_w \boxplus \tau_w^\gamma = \mu \times \mu$, the full tempered local base-change fiber contains both $\tilde\mu \times \tilde\mu$ and $\tilde\mu \times \omega_v\tilde\mu$, and it is precisely the local $\omega_{K'_w/K_v}$-invariance of $\mathrm{AI}_{K'/K}(\tau)$ that singles out the $\pm$ square-root pair.)*

### 3.2 Two-Step Construction of $\Pi$ Over $F$ and All-Place Matching

Inside $E/F$ ($\operatorname{Gal}(E/F) \cong \Gamma = A \rtimes V_4$), set $K_2 := E^A$ and $K_1 := E^{A \rtimes \langle s \rangle}$, giving a tower of two **everywhere-unramified quadratic** extensions of totally imaginary number fields:
$$F \;\overset{C_2}{\subset}\; K_1 \;\overset{C_2}{\subset}\; K_2 \;\subset\; E, \qquad \operatorname{Gal}(K_2/K_1) = \langle s \rangle,\qquad \operatorname{Gal}(K_1/F) = \langle \bar t \rangle.$$
Via global class field theory for $K_2$, $c_0 : \operatorname{Gal}(E/K_2) = A \to \{\pm 1, \pm i\}$ corresponds to an everywhere-unramified, finite-order (hence unitary and $L$-algebraic) Hecke character $\psi_{\mathrm{aut}} : \mathbb{A}_{K_2}^\times / K_2^\times \to \mathbb{C}^\times$ (with $\psi_{\mathrm{aut}, w} = \mathbf{1}$ at every complex place $w \mid \infty$ of $K_2$).

**Proposition 3.1 (Construction of $\Pi$, Exact All-Place Matching, and $\omega_\Pi = \mathbf{1}$).**
1. **Step 1 ($K_2/K_1$):** Since $c_0^s = c_1 \neq c_0$ on $A$, $\psi_{\mathrm{aut}}^s \neq \psi_{\mathrm{aut}}$, so §3.1 yields an irreducible, unitary, everywhere-unramified cuspidal representation $\tau := \mathrm{AI}_{K_2/K_1}(\psi_{\mathrm{aut}})$ of $\mathrm{GL}_2(\mathbb{A}_{K_1})$. By Proposition 3.0(1)–(3), at every finite place $u$ of $K_1$, $\tau_u$ is unramified unitary principal series matching $\tilde\tau(\operatorname{Frob}_u)$, and at every complex place $u \mid \infty$ of $K_1$, $\tau_u = \mathbf{1} \boxplus \mathbf{1} = \operatorname{Ind}_{B(\mathbb{C})}^{\mathrm{GL}_2(\mathbb{C})}(\mathbf{1} \otimes \mathbf{1})$.
2. **Step 2 ($K_1/F$):** If $\tau^{\bar t} \simeq \tau$, comparing unramified Satake parameters at every finite place $u$ of $K_1$ and applying Chebotarev on $E/K_1$ would force $\tilde\tau^{\bar t} \simeq \tilde\tau$ on $H$, contradicting Proposition 1.1(1). Hence §3.1 yields an irreducible, unitary, everywhere-unramified cuspidal representation
   $$\Pi \;:=\; \mathrm{AI}_{K_1/F}(\tau) \quad\text{of } \mathrm{GL}_4(\mathbb{A}_F).$$
3. **All-place comparison:** By Proposition 3.0(1)–(3) and induction in stages for normalized parabolic induction:
   - At **every finite place $v$ of $F$** (including all $v \mid S_{\mathrm{ram}}$, where $D_v(E/F) = \{1\}$), $\Pi_v$ is unramified unitary principal series on $\mathrm{GL}_4(F_v)$ whose Satake parameter equals the conjugacy class of $\tilde\rho(\operatorname{Frob}_v) \in \mathrm{SL}_4(\mathbb{C})$.
   - At **every archimedean place $v \mid \infty$ of $F$** ($F_v \cong \mathbb{C}$), $\Pi_v = \tau_{u_1} \boxplus \tau_{u_2} = \operatorname{Ind}_{B(\mathbb{C})}^{\mathrm{GL}_4(\mathbb{C})}(\mathbf{1}^{\otimes 4})$ matches $\tilde\rho|_{W_{\mathbb{C}}} = \mathbf{1}^{\oplus 4}$.
   Thus $\Pi$ is everywhere unramified, unitary, tempered, and $L$-algebraic.
4. **Central character $\omega_\Pi = \mathbf{1}$:** At every finite place $v$, $\omega_{\Pi_v}$ is unramified with $\omega_{\Pi_v}(\varpi_v) = \det(\tilde\rho(\operatorname{Frob}_v)) = 1$ (`rep_det_one`), and at every complex place $v \mid \infty$, $\omega_{\Pi_v} = \mathbf{1}$ on $\mathbb{C}^\times$. Hence **$\omega_\Pi = \mathbf{1} = \mathbf{1}^2$** globally, and $\chi := \mathbf{1}$ is trivially $L$-algebraic. $\square$

### 3.3 Global Twist Non-Equivalence and All-Place Local Quadratic Twist Equivalence

**Proposition 3.2 (Global Non-Equivalence Under ALL Hecke Characters).**
No global Hecke character $\psi : \mathbb{A}_F^\times/F^\times \to \mathbb{C}^\times$ (of any order or ramification, whether or not it factors through $E/F$) satisfies $\Pi^\vee \simeq \psi \otimes \Pi$.

*Proof.* If $\Pi^\vee \simeq \psi \otimes \Pi$, comparing central characters gives $\mathbf{1} = \omega_{\Pi^\vee} = \psi^4 \omega_\Pi = \psi^4$, so $\psi$ has finite order dividing $4$. By global class field theory, $\psi$ corresponds to a continuous character $\psi_{\mathrm{Gal}} : G_F \to \{\pm 1, \pm i\}$ factoring through a finite cyclic extension $F_\psi/F$. At every finite place $v$ outside the finite ramification locus $S_\psi$ of $\psi$, comparing unramified Satake traces gives $\operatorname{tr}(\tilde\rho^\vee(\operatorname{Frob}_v)) = \psi_{\mathrm{Gal}}(\operatorname{Frob}_v)\operatorname{tr}(\tilde\rho(\operatorname{Frob}_v))$. By Chebotarev on $E \cdot F_\psi / F$, this identity holds for **all** $\gamma \in G_F$. On $G_E = \ker(G_F \twoheadrightarrow \Gamma)$, $\tilde\rho(\gamma) = \tilde\rho^\vee(\gamma) = I_4$ has trace $4 \neq 0$, forcing $\psi_{\mathrm{Gal}}|_{G_E} = 1$. Hence $\psi_{\mathrm{Gal}}$ factors through $\Gamma$, contradicting Proposition 1.1(3) (`no_global_twist`). $\square$

**Proposition 3.3 (All-Place Local Unramified Quadratic $\mathrm{GL}_4$ Twist — No Oriented $\mathrm{SO}_6$ LLC Needed).**
At **every** place $v$ of $F$ (finite and archimedean), there exists a local quadratic character $\eta_v : F_v^\times \to \{\pm 1\}$ (unramified at every finite place, and $\eta_v = \mathbf{1}$ at every $v \mid S_{\mathrm{ram}} \cup \{\infty\}$) such that
$$\Pi_v^\vee \;\simeq\; \eta_v \otimes \Pi_v \quad\text{on } \mathrm{GL}_4(F_v).$$
Consequently, setting $\sigma := \Phi_!(\Pi, \mathbf{1})$ and $\sigma^\theta = \Phi_!(\Pi^\vee, \mathbf{1})$ on $\mathrm{GSO}_6(\mathbb{A}_F)$, we have $\sigma_v^{\theta_v} \simeq (\eta_v \circ \nu) \otimes \sigma_v$ on $\mathrm{GSO}_6(F_v)$ and hence **$\sigma_v^{\theta_v}|_{\mathrm{SO}_6(F_v)} \simeq \sigma_v|_{\mathrm{SO}_6(F_v)}$ at every place $v$ of $F$**.

*Proof.*
- At every $v \mid \infty$ ($F_v \cong \mathbb{C}$) and every $v \mid S_{\mathrm{ram}}$, $\Pi_v = \operatorname{Ind}_{B(F_v)}^{\mathrm{GL}_4(F_v)}(\mathbf{1}^{\otimes 4}) \simeq \Pi_v^\vee$, so $\eta_v = \mathbf{1}$.
- At every other finite place $v$, $E/F$ is unramified at $v$, so $\Pi_v$ is unramified principal series with Satake parameter $\tilde\rho(\operatorname{Frob}_v)$. By Proposition 1.1(2) (`local_charpoly_sign`), there exists $\epsilon_v \in \{\pm 1\}$ such that $\tilde\rho^\vee(\operatorname{Frob}_v) \sim_{\mathrm{GL}_4(\mathbb{C})} \epsilon_v\,\tilde\rho(\operatorname{Frob}_v)$. Letting $\eta_v : F_v^\times \to \{\pm 1\}$ be the unique unramified quadratic character with $\eta_v(\varpi_v) = \epsilon_v$, both $\Pi_v^\vee$ and $\eta_v \otimes \Pi_v$ are unramified principal series on $\mathrm{GL}_4(F_v)$ with the same Satake parameter, hence **$\Pi_v^\vee \simeq \eta_v \otimes \Pi_v$**.
- Applying the local functoriality of $\Phi_!$ ([`SO6-DEGREE-FOUR-LIFT.md` Thm. 3.1(4)](./SO6-DEGREE-FOUR-LIFT.md#31-the-mathrmgso_6-stage-exact-bijection-multiplicity-one-and-resolution-of-quadratic-twists)) gives $\sigma_v^{\theta_v} = \Phi_!(\Pi_v^\vee, \mathbf{1}) \simeq \Phi_!(\eta_v \otimes \Pi_v, \mathbf{1}) = (\eta_v \circ \nu) \otimes \sigma_v$, and restricting to $\mathrm{SO}_6(F_v) = \ker \nu$ yields $\sigma_v^{\theta_v}|_{\mathrm{SO}_6(F_v)} \simeq \sigma_v|_{\mathrm{SO}_6(F_v)}$. This proof operates strictly through unramified principal series on $\mathrm{GL}_4(F_v)$ and the explicit central quotient $\Phi$; it never invokes an oriented local Langlands correspondence for $\mathrm{SO}_6$. $\square$

---

## 4. Proof of Theorem 1 (Lower Bound) and Theorem 2 (Exact Upper Bound)

### 4.1 Proof of Theorem 1 via Labesse–Schwermer §4.1 (Independently Reviewed Lower Bound)

Apply Labesse–Schwermer ([*Central morphisms and cuspidal automorphic representations*, arXiv:1812.03033, §4.1](https://arxiv.org/pdf/1812.03033#page=8)) to the injective central inclusion $f : H := \mathrm{SO}_6 \hookrightarrow G := \mathrm{GSO}_6$ of split (hence quasi-split) connected reductive groups over $F$, with fixed global Whittaker datum $\mathfrak{w} = (U, \psi_U)$ on $\mathrm{SO}_6$ (pulling back via $\Phi$ to the standard Whittaker datum on $\mathrm{GL}_4$, since $\Phi : U_{\mathrm{GL}_4} \xrightarrow{\sim} U_{\mathrm{SO}_6} = U_{\mathrm{GSO}_6}$).

1. **Local multiplicity-free generic restriction (Labesse–Schwermer §4.1):** For any irreducible generic unitary representation $\sigma_v$ of $\mathrm{GSO}_6(F_v)$ (such as $\sigma_v = \Phi_!(\Pi_v, \mathbf{1})$), [Labesse–Schwermer, Prop. 4.1.3 & generic-restriction remark, p. 9](https://arxiv.org/pdf/1812.03033#page=9) proves that $\sigma_v|_{\mathrm{SO}_6(F_v)}$ is a **finite multiplicity-free direct sum** of $\mathrm{GSO}_6(F_v)$-conjugate irreducible unitary representations of $\mathrm{SO}_6(F_v)$. By Shalika's local Whittaker uniqueness on $\mathrm{GL}_4(F_v)$ ($\dim \operatorname{Hom}_{U(F_v)}(\sigma_v, \psi_{U,v}) = \dim \operatorname{Hom}_{U_{\mathrm{GL}_4}(F_v)}(\Pi_v, \psi_{U,v}) = 1$), **exactly one** irreducible constituent $\pi_v^{\mathfrak{w}}(\sigma_v)$ of $\sigma_v|_{\mathrm{SO}_6(F_v)}$ is $\mathfrak{w}_v$-generic, occurring with multiplicity $1$.
2. **Global occurrence in $\mathcal{R}_{\mathrm{SO}_6}(\sigma)$ and orthogonal collision:** Since $\Pi$ is globally $\mathfrak{w}$-generic (Shalika) and $U(\mathbb{A}_F) \subset \mathrm{SO}_6(\mathbb{A}_F)$, the global Whittaker functional $W_{\mathfrak{w}}$ is nonzero on $\sigma$ and factors through the surjective restriction $r : \sigma \twoheadrightarrow \mathcal{R}_{\mathrm{SO}_6}(\sigma) \subset \mathcal{A}_{\mathrm{cusp}}(\mathrm{SO}_6)$. Any irreducible constituent of $\mathcal{R}_{\mathrm{SO}_6}(\sigma)$ on which $W_{\mathfrak{w}} \neq 0$ is locally $\mathfrak{w}_v$-generic at every $v$, hence isomorphic to $\pi^{\mathfrak{w}}(\sigma) := \bigotimes'_v \pi_v^{\mathfrak{w}}(\sigma_v)$; since $\pi^{\mathfrak{w}}(\sigma)$ has multiplicity $1$ in $\sigma|_{\mathrm{SO}_6(\mathbb{A}_F)}$, it embeds as the **unique** globally $\mathfrak{w}$-generic constituent $V_+ := \pi^{\mathfrak{w}}(\sigma) \hookrightarrow \mathcal{R}_{\mathrm{SO}_6}(\sigma)$, and likewise $V_- := \pi^{\mathfrak{w}}(\sigma^\theta) \hookrightarrow \mathcal{R}_{\mathrm{SO}_6}(\sigma^\theta)$.
3. **Completion of Theorem 1:** By [`SO6-DEGREE-FOUR-LIFT.md` Thm. 3.1](./SO6-DEGREE-FOUR-LIFT.md#31-the-mathrmgso_6-stage-exact-bijection-multiplicity-one-and-resolution-of-quadratic-twists) and Proposition 3.2, $\sigma$ and $\sigma^\theta$ are distinct, multiplicity-one cuspidal representations of $\mathrm{GSO}_6(\mathbb{A}_F)$ not related by any global similitude twist $(\psi \circ \nu)$. By [`SO6-DEGREE-FOUR-LIFT.md` Thm. 3.2(1)](./SO6-DEGREE-FOUR-LIFT.md#32-exact-embedded-mathrmso_6-restriction-space-fixed-whittaker-datum-and-abstract-constituents), $\mathcal{R}_{\mathrm{SO}_6}(\sigma) \perp \mathcal{R}_{\mathrm{SO}_6}(\sigma^\theta)$ in $L^2_{\mathrm{cusp}}(\mathrm{SO}_6)$, so **$V_+ \perp V_-$**. By Proposition 3.3, $\sigma_v^{\theta_v}|_{\mathrm{SO}_6(F_v)} \simeq \sigma_v|_{\mathrm{SO}_6(F_v)}$ at every place $v$ of $F$, so their unique $\mathfrak{w}_v$-generic constituents satisfy $\pi_v^{\mathfrak{w}}(\sigma_v^{\theta_v}) \simeq \pi_v^{\mathfrak{w}}(\sigma_v)$ at every $v$ (compatible with spherical vectors at all finite places). Hence **$V_+ \simeq V_-$** as abstract representations of $\mathrm{SO}_6(\mathbb{A}_F)$, proving Theorem 1 and $m_{\mathrm{cusp}}(\pi_0) \ge 2$ unconditionally. $\square$

---

### 4.2 Proof of Theorem 2 (Exact Upper Bound $m_{\mathrm{cusp}}(\pi_0) = 2$)

#### Dependency Checklist for Theorem 2

| Proof stage | Exact results used | Verified primary reference |
|---|---|---|
| **1. Labesse–Schwermer quotient** | Generic restriction multiplicity-freeness; $L^2_{\mathrm{cusp}}(H(F)\backslash H(\mathbb{A}_F), \mathbf{1}) \xrightarrow{\sim} L^2_{\mathrm{cusp}}(G(F)\backslash H^+, \mathbf{1})$ using $Z_1 = Z_0 H(F)$; lifting every cuspidal copy to $\sigma' = \sigma \otimes \mu$; multiplicity formula $m_{\mathrm{cusp}}(\pi_0) = |Y(\sigma)/(X_{\mathrm{loc}}(\sigma)\cdot X)|$ | [Labesse–Schwermer (arXiv:1812.03033)](https://arxiv.org/pdf/1812.03033): §4.1 Prop. 4.1.3 & remark (p. 9), §5.1 eq. $(\star)$ & Thm. 5.2.2 (p. 11), Prop. 5.3.3 (p. 12), Thm. 5.4.1 & §5.5 (p. 13); plus `SO6-DEGREE-FOUR-LIFT.md` Thm. 3.1 ($m_{\mathrm{cusp}}(\sigma') = 1$ via Shalika 1974) and local–global principle for squares in $F^\times$ |
| **2. Pole-order rigidity** | Iterated quadratic cyclic base change $\Pi' \mapsto \Pi'_E = \boxplus_a \rho_a^{\boxplus d_a}$; simple pole of $L_S(s, \rho_a \times \rho_a^\vee)$ and continuity at $s=1$ for $\rho_a \not\simeq \rho_b$; strong multiplicity one / uniqueness of isobaric summands | [Badulescu–Henniart (arXiv:1605.06948)](https://arxiv.org/pdf/1605.06948) Thm. E(a) (p. 20); [Jacquet–Shalika II (1981)](https://www.math.columbia.edu/~hj/On%20Euler%20products%20II.pdf) Prop. (3.3) (p. 795), Prop. (3.6) (p. 802), and Thm. (4.4) (p. 809) |
| **3. $2$-group Artin descent** | Cyclic quadratic cuspidality dichotomy & automorphic induction; split/inert unramified local matching; cuspidal cyclic base-change fibers; monomiality of finite $2$-groups | [Badulescu–Henniart (arXiv:1605.06948)](https://arxiv.org/pdf/1605.06948) §2.1 (p. 5), Thm. A(a)–(b) (p. 13), §4 (p. 17), Thm. E(a)–(b) (p. 20), Props. 6.1 & 6.5 (pp. 20–24); [Clozel–Rajan (arXiv:1806.02513)](https://arxiv.org/pdf/1806.02513) Thm. 3(2) (p. 3); Taketa's M-group theorem (Serre, *Linear Representations of Finite Groups*, §8.5, Thm. 16 — standard textbook, not inspected on disk) |
| **4. Source-block $\mathrm{O}_6$-conjugacy & coset count** | $M = J^{-1} A^T J A$ commutes with source $\Lambda^2(\tilde\rho')$; equivariant $J$-self-adjoint square root $D$ on source blocks $W_k = A^{-1}(V_k)$; $h = A D^{-1} \in \mathrm{O}_6(\mathbb{C})$; $\ker(\Lambda^2 : \mathrm{SL}_4 \to \mathrm{SO}_6) = \{\pm I_4\}$; strong multiplicity one | Elementary linear algebra (proved in full in Step 3(4) below) + [Jacquet–Shalika II, Thm. (4.4)](https://www.math.columbia.edu/~hj/On%20Euler%20products%20II.pdf#page=34) + Proposition 3.2 |

#### Step 1: Exact Application of Labesse–Schwermer Thm. 5.4.1 and Structure of the Twist Group

Let $G = \mathrm{GSO}_6$, $H = \mathrm{SO}_6$, and $H^+ := Z_G(\mathbb{A}_F) G(F) H(\mathbb{A}_F) \trianglelefteq G(\mathbb{A}_F)$.

1. **Why the twist group consists exclusively of quadratic characters:**
   - The similitude character $\nu : \mathrm{GSO}_6 \twoheadrightarrow \mathbb{G}_m$ has $\ker(\nu) = \mathrm{SO}_6$ (exact on $R$-points for every ring $R$, since $\det g = \nu(g)^3$ on $\mathrm{GSO}_6$), and $Z_{\mathrm{GSO}_6}(R) = R^\times \cdot I_6$ satisfies $\nu(z I_6) = z^2$.
   - The diagonal map $c \mapsto \operatorname{diag}(c, c, c, 1, 1, 1)$ is a global integral section $\mathbb{G}_m \to \mathrm{GSO}_6$ of $\nu$ over $\mathbb{Z}$, so $\nu$ is surjective on $F$-points, $F_v$-points, $\mathcal{O}_v$-points (at every finite $v$), and $\mathbb{A}_F$-points.
   - Hence $\nu$ induces topological group isomorphisms
     $$G(\mathbb{A}_F) / \bigl(Z_G(\mathbb{A}_F)\, H(\mathbb{A}_F)\bigr) \;\xrightarrow{\;\sim\;}\; \mathbb{A}_F^\times / (\mathbb{A}_F^\times)^2, \qquad G(\mathbb{A}_F) / H^+ \;\xrightarrow{\;\sim\;}\; \mathbb{A}_F^\times / \bigl(F^\times (\mathbb{A}_F^\times)^2\bigr).$$
   - Because $\mathbb{A}_F^\times / (\mathbb{A}_F^\times)^2$ has **exponent $2$**, every continuous character $\mu$ of $G(\mathbb{A}_F)/(Z_G(\mathbb{A}_F)H(\mathbb{A}_F))$ has order dividing $2$ and is uniquely of the form $\mu = \eta \circ \nu$ for a continuous (not necessarily automorphic) quadratic idele character $\eta = \bigotimes_v \eta_v : \mathbb{A}_F^\times \to \{\pm 1\}$ (unramified for almost all $v$). The subgroup $X := (G(\mathbb{A}_F)/H^+)^\wedge$ consists precisely of $\alpha \circ \nu$ for **global quadratic Hecke characters** $\alpha : \mathbb{A}_F^\times/F^\times \to \{\pm 1\}$.
2. **Exact equality $Z_1 = Z_0 H(F)$ ([Labesse–Schwermer, §5.5](https://arxiv.org/pdf/1812.03033#page=13)):**
   Let $Z_0 := Z_G(\mathbb{A}_F) \cap H(\mathbb{A}_F) = \mu_2(\mathbb{A}_F) = Z_H(\mathbb{A}_F)$ and $Z_1 := Z_G(\mathbb{A}_F) G(F) \cap H(\mathbb{A}_F)$. If $h = z \gamma \in Z_1$ ($z \in \mathbb{A}_F^\times$, $\gamma \in \mathrm{GSO}_6(F)$), then $1 = \nu(h) = z^2 \nu(\gamma)$, so $\nu(\gamma) = z^{-2} \in F^\times \cap (\mathbb{A}_F^\times)^2$. By the local–global principle for squares in a number field $F$ (Chebotarev on $F(\sqrt{\nu(\gamma)})/F$), $\nu(\gamma) = c^2$ for some $c \in F^\times$. Setting $z_0 := z c \in Z_0$ and $\gamma_0 := c^{-1} \gamma \in \mathrm{SO}_6(F) = H(F)$ gives $h = z_0 \gamma_0 \in Z_0 H(F)$. Hence **$Z_1 = Z_0 H(F)$** holds unconditionally over $F$, so $\omega_1 = \omega_0 = \mathbf{1}$ is unique (no splitting across characters of $Z_1/(Z_0 H(F))$), and [Labesse–Schwermer, §5.1 eq. $(\star)$, p. 11](https://arxiv.org/pdf/1812.03033#page=11) with $\omega = \mathbf{1}$ gives a Hilbert-space isomorphism on the **entire** central-character-$\mathbf{1}$ cuspidal spectrum:
   $$(\star)\qquad L^2_{\mathrm{cusp}}\bigl(\mathrm{SO}_6(F)\backslash\mathrm{SO}_6(\mathbb{A}_F),\, \mathbf{1}\bigr) \;\xrightarrow{\;\sim\;}\; L^2_{\mathrm{cusp}}\bigl(\mathrm{GSO}_6(F)\backslash H^+,\, \mathbf{1}\bigr).$$
3. **How Labesse–Schwermer Thm. 5.4.1 counts every contributor to $m_{\mathrm{cusp}}(\pi_0)$:**
   - The inclusion $f : \mathrm{SO}_6 \hookrightarrow \mathrm{GSO}_6$ is an injective central morphism of split (hence quasi-split) connected reductive groups, $\sigma$ is generic cuspidal on $G(\mathbb{A}_F)$, and $\pi_0$ is generic cuspidal on $H(\mathbb{A}_F)$ with central character $\omega_0 = \mathbf{1}$ occurring in $\sigma|_{H(\mathbb{A}_F)}$.
   - Under $(\star)$, every irreducible $H^+$-constituent $\sigma^+ \subset \rho^+_{\mathrm{cusp}, \mathbf{1}} := L^2_{\mathrm{cusp}}(G(F)\backslash H^+, \mathbf{1})$ whose restriction to $H(\mathbb{A}_F)$ contains $\pi_0$ occurs in $\sigma'|_{H^+}$ for some irreducible cuspidal $\sigma' \subset \operatorname{Ind}_{H^+}^{G(\mathbb{A}_F)}(\sigma^+) \subset \rho_{\mathrm{cusp}, \mathbf{1}}$ ([Labesse–Schwermer, Thm. 5.2.2](https://arxiv.org/pdf/1812.03033#page=11)).
   - Because $\sigma'|_{H(\mathbb{A}_F)}$ and $\sigma|_{H(\mathbb{A}_F)}$ both contain $\pi_0$, [Labesse–Schwermer, Prop. 4.1.3 & Prop. 5.3.3](https://arxiv.org/pdf/1812.03033#page=12) imply $\sigma' \simeq \sigma \otimes \mu$ for some $\mu = \eta \circ \nu \in Y(\sigma)$, where $Y(\sigma)$ is the set of characters $\mu$ of $G(\mathbb{A}_F)/(Z_G(\mathbb{A}_F)H(\mathbb{A}_F))$ such that $\sigma \otimes \mu$ is a cuspidal automorphic representation of $G(\mathbb{A}_F)$.
   - Every cuspidal representation $\sigma' = \sigma \otimes \mu$ ($\mu \in Y(\sigma)$) of $\mathrm{GSO}_6(\mathbb{A}_F)$ has central character $\omega_{\sigma'}(z) = \eta(z^2) = 1$, is globally generic (since $\sigma' = \Phi_!(\Pi', \mathbf{1})$ with $\Pi'$ cuspidal on $\mathrm{GL}_4$), and has cuspidal multiplicity **$m_{\mathrm{cusp}}(\sigma') = 1$** ([`SO6-DEGREE-FOUR-LIFT.md` Thm. 3.1(2)](./SO6-DEGREE-FOUR-LIFT.md#31-the-mathrmgso_6-stage-exact-bijection-multiplicity-one-and-resolution-of-quadratic-twists)). By [Labesse–Schwermer §4.1 (p. 9)](https://arxiv.org/pdf/1812.03033#page=9), $\sigma'|_{H(\mathbb{A}_F)}$ is multiplicity-free, so $\pi_0$ occurs with multiplicity $1$ in a unique $\sigma^+ \subset \sigma'|_{H^+}$, and Clifford theory for the compact abelian quotient $G(\mathbb{A}_F)/H^+$ gives $m(\sigma^+) = m_{\mathrm{cusp}}(\sigma') = 1$. Two $\mu, \mu' \in Y(\sigma)$ define the same isomorphism class of $\sigma^+$ iff $\sigma \otimes \mu' \simeq (\sigma \otimes \mu) \otimes \chi$ for some $\chi \in X$, i.e. iff $\mu' \mu^{-1} \in X_{\mathrm{loc}}(\sigma) \cdot X$ where $X_{\mathrm{loc}}(\sigma) := \{\lambda : \sigma \otimes \lambda \simeq \sigma\} = \prod'_v X(\sigma_v)$.
   - Therefore [Labesse–Schwermer, Thm. 5.4.1](https://arxiv.org/pdf/1812.03033#page=13) gives
     $$m_{\mathrm{cusp}}(\pi_0) \;=\; \sum_{\mu \in M(\sigma)} m_{\mathrm{cusp}}(\sigma \otimes \mu) \;=\; \bigl|\, Y(\sigma) / \bigl(X_{\mathrm{loc}}(\sigma) \cdot X\bigr) \,\bigr|.$$
4. **Pullback to $\mathrm{GL}_4(\mathbb{A}_F)$:** For any $\mu = \eta \circ \nu \in Y(\sigma)$, writing $\sigma' := \sigma \otimes (\eta \circ \nu) = \Phi_!(\Pi', \mathbf{1})$ with $\Pi'$ cuspidal on $\mathrm{GL}_4(\mathbb{A}_F)$ and $\omega_{\Pi'} = \mathbf{1}$, and using $(\eta_v \circ \nu)(\Phi(g, z)) = \eta_v(z^2 \det g) = \eta_v(\det g)$, pulling back $\sigma'_v \simeq \sigma_v \otimes (\eta_v \circ \nu)$ along $\Phi$ yields
   $$\Pi'_v \;\simeq\; \eta_v \otimes \Pi_v \qquad \text{at every place } v \text{ of } F.$$

#### Step 2: Artin Descent Lemma for $2$-Group-Split Cuspidal Representations

**Lemma 4.1 (Artin Descent for $2$-Group-Split Cuspidal Representations of $\mathrm{GL}_n$).**
Let $K'/K$ be a Galois extension of number fields whose Galois group $P = \operatorname{Gal}(K'/K)$ is a finite $2$-group, and let $\pi$ be a unitary cuspidal automorphic representation of $\mathrm{GL}_n(\mathbb{A}_K)$ whose iterated cyclic base change to $K'$ satisfies $\mathrm{BC}_{K'/K}(\pi) = \mathbf{1}_{K'}^{\boxplus n}$. Then there exists an irreducible Artin representation $r : P \to \mathrm{GL}_n(\mathbb{C})$ such that $\pi_v$ matches $r(\operatorname{Frob}_v)$ at all finite places $v$ of $K$ outside a finite set.

*(Well-definedness of $\mathrm{BC}_{K'/K}(\pi)$: along any composition series of $P$ with $C_2$ quotients, iterating [Badulescu–Henniart, Thm. E(a), p. 20](https://arxiv.org/pdf/1605.06948#page=20) raises the Satake parameter at unramified $w \mid v$ to the $f(w/v)$-th power; since $f(w/v)$ is multiplicative in towers, [Jacquet–Shalika II, Thm. (4.4), p. 809](https://www.math.columbia.edu/~hj/On%20Euler%20products%20II.pdf#page=34) makes $\mathrm{BC}_{K'/K}(\pi)$ independent of the chosen tower.)*

*Proof.* Induct on $|P| = 2^k$. For $|P| = 1$, $\pi = \mathbf{1}_K^{\boxplus n}$ is cuspidal, forcing $n = 1$, $\pi = \mathbf{1}_K$, and $r = \mathbf{1}$. For $|P| > 1$, choose a normal subgroup $P_1 \trianglelefteq P$ of index $2$, let $K_1 := (K')^{P_1}$ with $\operatorname{Gal}(K_1/K) = \langle \gamma \rangle \cong C_2$ and quadratic Hecke character $\omega_{K_1/K}$, and set $\pi_1 := \mathrm{BC}_{K_1/K}(\pi)$ ([Badulescu–Henniart, Thm. E(a), p. 20](https://arxiv.org/pdf/1605.06948#page=20)).

- *Case 1 ($\pi_1$ is not cuspidal):* By [Badulescu–Henniart, Thm. E(a), p. 20](https://arxiv.org/pdf/1605.06948#page=20), $r = 2 / m(\pi) = 2$ divides $n$, so $n$ is even, **$\pi \simeq \pi \otimes \omega_{K_1/K}$**, and $\pi_1 = \tau \boxplus \tau^\gamma$ for a unitary cuspidal representation $\tau$ of $\mathrm{GL}_{n/2}(\mathbb{A}_{K_1})$ with $\tau^\gamma \not\simeq \tau$. Since $\mathrm{BC}_{K'/K_1}(\tau) \boxplus \mathrm{BC}_{K'/K_1}(\tau^\gamma) = \mathbf{1}_{K'}^{\boxplus n}$, uniqueness of isobaric summands ([Jacquet–Shalika II, Thm. (4.4), p. 809](https://www.math.columbia.edu/~hj/On%20Euler%20products%20II.pdf#page=34)) forces $\mathrm{BC}_{K'/K_1}(\tau) = \mathbf{1}_{K'}^{\boxplus (n/2)}$. By induction on $P_1$, $\tau$ matches an irreducible $r_1 : P_1 \to \mathrm{GL}_{n/2}(\mathbb{C})$ at all finite places outside a finite set; since $\tau^\gamma \not\simeq \tau$, Chebotarev on $K'/K_1$ gives $r_1^\gamma \not\simeq r_1$. Because $\pi \simeq \pi \otimes \omega_{K_1/K}$ and $\mathrm{BC}_{K_1/K}(\pi) = \tau \boxplus \tau^\gamma$ at every place, Proposition 3.0(1)–(2) applies directly to $\pi$ at every finite place $v$ of $K$ unramified in $K'/K$ outside the finite ramification locus of $\pi$ and $\tau$, showing that $\pi_v$ matches $r(\operatorname{Frob}_v)$ where $r := \operatorname{Ind}_{P_1}^P(r_1)$ is irreducible.
- *Case 2 ($\pi_1$ is cuspidal):* By induction on $P_1$, $\pi_1$ matches an irreducible $r_1 : P_1 \to \mathrm{GL}_n(\mathbb{C})$ outside a finite set of places. Since $\pi_1 = \mathrm{BC}_{K_1/K}(\pi)$ is $\gamma$-invariant ([Badulescu–Henniart, Thm. E(a), p. 20](https://arxiv.org/pdf/1605.06948#page=20)), Chebotarev on $K'/K_1$ gives $r_1^\gamma \simeq r_1$. By Clifford theory for $P/P_1 \cong C_2$, $r_1$ extends to two nonisomorphic irreducible representations $r_+, r_- = \omega_{K_1/K} \otimes r_+ : P \to \mathrm{GL}_n(\mathbb{C})$ (distinct since $r_+ \simeq \omega_{K_1/K} \otimes r_+$ would force $\operatorname{tr} r_+ = 0$ off $P_1$ and hence $\sum_{P_1} |\operatorname{tr} r_1|^2 = |P| = 2|P_1|$, contradicting irreducibility of $r_1$). Because $P$ is a finite $2$-group, $P$ is supersolvable, hence an M-group (**Taketa's theorem**; Serre, *Linear Representations of Finite Groups*, §8.5, Thm. 16), so $r_+ \simeq \operatorname{Ind}_Q^P(\psi_0)$ for a subgroup $Q \le P$ and a character $\psi_0 : Q \to \mathbb{C}^\times$. Because every subgroup of a finite $p$-group is subnormal, choose a chain $Q = Q_0 \trianglelefteq Q_1 \trianglelefteq \dots \trianglelefteq Q_t = P$ with $[Q_{j+1}:Q_j] = 2$, and set $M_j := (K')^{Q_j}$. Irreducibility of $r_+$ implies that each intermediate induction $r^{(j)} := \operatorname{Ind}_Q^{Q_j}(\psi_0)$ is irreducible and not $Q_{j+1}/Q_j$-invariant; iterating [Badulescu–Henniart, Thm. E(b), p. 20](https://arxiv.org/pdf/1605.06948#page=20) (and matching unramified Satake parameters outside a finite set of places at each step by Proposition 3.0(1)–(2)) constructs unitary cuspidal representations $\pi(r_+)$ and $\pi(r_-) = \omega_{K_1/K} \otimes \pi(r_+)$ of $\mathrm{GL}_n(\mathbb{A}_K)$ matching $r_+, r_-$ almost everywhere. Since $r_+ \not\simeq r_-$, Chebotarev gives $\pi(r_+) \not\simeq \omega_{K_1/K} \otimes \pi(r_+)$, so by [Badulescu–Henniart, Thm. E(a), p. 20](https://arxiv.org/pdf/1605.06948#page=20) $\mathrm{BC}_{K_1/K}(\pi(r_+))$ is cuspidal; its unramified Satake parameters match $r_1$ (hence $\pi_1$) almost everywhere, so [Jacquet–Shalika II, Thm. (4.4), p. 809](https://www.math.columbia.edu/~hj/On%20Euler%20products%20II.pdf#page=34) yields $\mathrm{BC}_{K_1/K}(\pi(r_+)) = \pi_1 = \mathrm{BC}_{K_1/K}(\pi)$. Finally, by the cuspidal cyclic base-change fiber theorem ([Clozel–Rajan, Thm. 3(2), p. 3](https://arxiv.org/pdf/1806.02513#page=3); also [Badulescu–Henniart, Thm. E Remark, p. 20](https://arxiv.org/pdf/1605.06948#page=20)), $\pi$ differs from $\pi(r_+)$ by a character of $\operatorname{Gal}(K_1/K)$, forcing $\pi \in \{\pi(r_+), \pi(r_-)\}$. $\square$

#### Step 3: Classification of Every $\Pi'$ with $\Pi'_v \simeq \eta_v \otimes \Pi_v$ ($\forall v$, $\eta_v^2 = \mathbf{1}$) and Completion of Theorem 2

**Proposition 4.2 (Exact $\mathrm{GL}_4$ Local-Quadratic-Twist Rigidity and Proof of Theorem 2).**
Let $\Pi'$ be **any** cuspidal automorphic representation of $\mathrm{GL}_4(\mathbb{A}_F)$ with $\omega_{\Pi'} = \mathbf{1}$ such that $\Pi'_v \simeq \eta_v \otimes \Pi_v$ at every place $v$ of $F$ for local quadratic characters $\eta_v : F_v^\times \to \{\pm 1\}$. Then there exists a **global** quadratic Hecke character $\alpha : \mathbb{A}_F^\times/F^\times \to \{\pm 1\}$ such that
$$\Pi' \;\simeq\; \alpha \otimes \Pi \qquad\text{or}\qquad \Pi' \;\simeq\; \alpha \otimes \Pi^\vee.$$
Consequently every $\mu \in Y(\sigma)$ falls in one of the two disjoint cosets $X_{\mathrm{loc}}(\sigma)\cdot X$ or $\mu_\theta \cdot (X_{\mathrm{loc}}(\sigma)\cdot X)$, giving $|M(\sigma)| = 2$ and **$m_{\mathrm{cusp}}(\pi_0) = 2$ unconditionally**.

*Proof.*
1. **Unramified locus and iterated base change to $E$:** Let $S$ be the finite set of finite places of $F$ where $\Pi'$ is ramified. For every finite $v \notin S$, both $\Pi_v$ and $\Pi'_v \simeq \eta_v \otimes \Pi_v$ are unramified principal series, so by uniqueness of supercuspidal support $\eta_v$ is a ratio of two unramified characters, hence unramified. Since $\omega_{\Pi'} = \mathbf{1}$ (and $\Pi'_v$ is tempered everywhere), $\Pi'$ is unitary. Choose a composition series $1 = \Gamma_8 \trianglelefteq \dots \trianglelefteq \Gamma_0 = \Gamma$ with $\Gamma_k/\Gamma_{k+1} \cong C_2$ and iterate cyclic quadratic base change ([Badulescu–Henniart, Thm. E(a), p. 20](https://arxiv.org/pdf/1605.06948#page=20)) componentwise on cuspidal summands from $F$ to $E$. This produces a unitary isobaric representation $\Pi'_E = \boxplus_{a=1}^m \rho_a^{\boxplus d_a}$ of $\mathrm{GL}_4(\mathbb{A}_E)$ ($\rho_a$ pairwise distinct unitary cuspidal on $\mathrm{GL}_{n_a}(\mathbb{A}_E)$, $\sum_{a=1}^m d_a n_a = 4$) whose Satake parameter at every finite place $w$ of $E$ outside $S_E := \{w \mid S \cup \{\infty\}\}$ is
   $$\bigl(\eta_v(\varpi_v)\,\tilde\rho(\operatorname{Frob}_v)\bigr)^{f(w/v)} \;=\; \tilde\eta_w(\varpi_w)\,\tilde\rho(\operatorname{Frob}_w) \;=\; \tilde\eta_w(\varpi_w)\,I_4,$$
   where $\tilde\eta_w := \eta_v \circ N_{E_w/F_v}$ is unramified quadratic (since $\operatorname{Frob}_w = 1 \in \operatorname{Gal}(E/E)$).
2. **Jacquet–Shalika pole-order rigidity:** Since $\tilde\eta_w(\varpi_w)^2 = 1$, at every $w \notin S_E$ the local Rankin–Selberg factor of $\Pi'_{E,w} \times (\Pi'_{E,w})^\vee$ has Satake parameter $I_{16}$, so
   $$L^{S_E}\bigl(s,\, \Pi'_E \times (\Pi'_E)^\vee\bigr) \;=\; \bigl(\zeta_E^{S_E}(s)\bigr)^{16},$$
   which has a pole of order **$16$** at $s = 1$. Expanding $\Pi'_E = \boxplus_{a=1}^m \rho_a^{\boxplus d_a}$ gives $\prod_{a,b} L^{S_E}(s, \rho_a \times \rho_b^\vee)^{d_a d_b}$. By [Jacquet–Shalika II, Prop. (3.3), p. 795](https://www.math.columbia.edu/~hj/On%20Euler%20products%20II.pdf#page=20) (when $n_a \neq n_b$) and [Prop. (3.6), p. 802](https://www.math.columbia.edu/~hj/On%20Euler%20products%20II.pdf#page=27) (when $n_a = n_b$), for unitary cuspidal $\rho_a, \rho_b$, $L^{S_E}(s, \rho_a \times \rho_b^\vee)$ has a simple pole at $s = 1$ if $a = b$ and extends continuously without pole at $s = 1$ if $a \neq b$. Comparing the asymptotics as $s \to 1^+$ gives
   $$16 \;\le\; \sum_{a=1}^m d_a^2 \;\le\; \Bigl(\sum_{a=1}^m d_a\Bigr)^2 \;\le\; \Bigl(\sum_{a=1}^m d_a n_a\Bigr)^2 \;=\; 16.$$
   Equality forces $m = 1$, $d_1 = 4$, $n_1 = 1$, so $\Pi'_E = \chi_E^{\boxplus 4}$ for a single unitary Hecke character $\chi_E$ of $E$. Comparing Satake parameters at $w \notin S_E$ gives $\chi_{E,w} = \tilde\eta_w = \eta_v \circ N_{E_w/F_v}$, so by strong multiplicity one for $\mathrm{GL}_1$, **$\chi_E^2 = \mathbf{1}$** and **$\chi_E^\gamma = \chi_E$** for all $\gamma \in \Gamma$.
3. **Artin descent to $\widetilde\Gamma$:** Let $L' := E^{\ker \chi_E}$ ($[L':E] \in \{1, 2\}$). Since $\chi_E$ is $\Gamma$-invariant, $L'/F$ is Galois with group $\widetilde\Gamma := \operatorname{Gal}(L'/F)$ fitting into a central extension $1 \to C \to \widetilde\Gamma \to \Gamma \to 1$ ($|C| \in \{1, 2\}$), still a finite $2$-group. One further base change along $L'/E$ gives $\mathrm{BC}_{L'/F}(\Pi') = \mathbf{1}_{L'}^{\boxplus 4}$. By Lemma 4.1, $\Pi'$ matches an irreducible Artin representation $\tilde\rho' : \widetilde\Gamma \to \mathrm{GL}_4(\mathbb{C})$ at all finite places outside a finite set $S'$.
4. **Comparison on $\mathrm{SL}_4 \to \mathrm{SO}_6$ and explicit source-block $\mathrm{O}_6$-conjugacy:**
   From $\omega_{\Pi'} = \mathbf{1}$ and Chebotarev on $L'/F$, $\det \tilde\rho' = \mathbf{1}$, so $\tilde\rho' : \widetilde\Gamma \to \mathrm{SL}_4(\mathbb{C})$. On $C = \operatorname{Gal}(L'/E)$, $\Pi'_E = \chi_E^{\boxplus 4}$ forces $\tilde\rho'(c) = \chi_E(c) I_4 = \pm I_4$, so $\Lambda^2(\tilde\rho'(c)) = I_6$ and the source representation $\rho_1 := \Lambda^2 \circ \tilde\rho' : \Gamma \to \mathrm{SO}_6(\mathbb{C})$ factors through $\Gamma = \widetilde\Gamma/C$ (preserving $J := J_6$, where $J^T = J$). At every finite $v \notin S'$, $\Pi'_v \simeq \eta_v \otimes \Pi_v$ ($\eta_v^2 = \mathbf{1}$) implies $\operatorname{tr}(\rho_1(\operatorname{Frob}_v)) = \operatorname{tr}(\rho(\operatorname{Frob}_v))$, so by Chebotarev $\rho_1$ and the target $\rho = r_{01} \oplus r_{02} \oplus r_{03}$ have identical characters on $\Gamma$. Hence there exists $A \in \mathrm{GL}_6(\mathbb{C})$ intertwining the source with the target:
   $$A \rho_1(g) A^{-1} \;=\; \rho(g) \qquad (\forall g \in \Gamma).$$
   Set $M := J^{-1} A^T J A \in \mathrm{GL}_6(\mathbb{C})$.
   - *$M$ commutes with the source $\rho_1(\Gamma)$ and is $J$-self-adjoint:* Because both $\rho_1$ and $\rho$ preserve $J$ (i.e. $\rho_1(g)^T J \rho_1(g) = J$ and $\rho(g)^T J \rho(g) = J$), we have
     $$\rho_1(g)^T (A^T J A) \rho_1(g) \;=\; A^T \rho(g)^T J \rho(g) A \;=\; A^T J A \qquad (\forall g \in \Gamma).$$
     Multiplying on the left by $J^{-1} \rho_1(g)^{-T} = \rho_1(g) J^{-1}$ gives **$M \rho_1(g) = \rho_1(g) M$** for all $g \in \Gamma$. Moreover $(J M)^T = (A^T J A)^T = A^T J A = J M$, i.e. $M^T J = J M$.
   - *Equivariant $J$-self-adjoint square root $D$ on the source blocks:* Pulling back the target block decomposition $\mathbb{C}^6 = V_1 \oplus V_2 \oplus V_3$ along $A$ decomposes the source space as $\mathbb{C}^6 = W_1 \oplus W_2 \oplus W_3$ with $W_k := A^{-1}(V_k)$, a direct sum of three pairwise nonisomorphic, self-dual irreducible $\rho_1(\Gamma)$-subspaces (Proposition 1.1(4)). Because $J$ induces a $\rho_1(\Gamma)$-equivariant isomorphism $\mathbb{C}^6 \xrightarrow{\sim} (\mathbb{C}^6)^\vee$ and $\operatorname{Hom}_\Gamma(W_j, W_k^\vee) = 0$ for $j \neq k$ by Schur's lemma, the source blocks are **pairwise $J$-orthogonal** ($W_j \perp_J W_k$ for $j \neq k$). Since $M \in \operatorname{End}_\Gamma(\rho_1)$ is invertible, Schur's lemma shows $M|_{W_k} = \lambda_k \mathrm{id}_{W_k}$ for nonzero scalars $\lambda_k \in \mathbb{C}^\times$ ($k = 1, 2, 3$). Choose $\mu_k \in \mathbb{C}^\times$ with $\mu_k^2 = \lambda_k$, and define $D \in \mathrm{GL}_6(\mathbb{C})$ on the source blocks by $D|_{W_k} := \mu_k \mathrm{id}_{W_k}$. Then:
     1. $D$ commutes with the source $\rho_1(\Gamma)$ (acting by a scalar on each $\rho_1(\Gamma)$-invariant block $W_k$);
     2. $D^2 = M$; and
     3. $D$ is $J$-self-adjoint ($D^T J = J D$): for $w_j \in W_j, w_k \in W_k$, both $(D w_j)^T J w_k$ and $w_j^T J (D w_k)$ vanish when $j \neq k$ (by $W_j \perp_J W_k$) and equal $\mu_k w_k^T J w_k'$ when $j = k$.
     Hence $D^T J D = J D^2 = J M = A^T J A$.
   - *Explicit verification of $h := A D^{-1} \in \mathrm{O}_6(\mathbb{C})$:*
     $$h^T J h \;=\; (D^{-1})^T (A^T J A) D^{-1} \;=\; (D^{-1})^T (D^T J D) D^{-1} \;=\; (D D^{-1})^T J (D D^{-1}) \;=\; J,$$
     and since $D$ (hence $D^{-1}$) commutes with the source $\rho_1 = \Lambda^2 \circ \tilde\rho'$,
     $$h \cdot \Lambda^2(\tilde\rho') \cdot h^{-1} \;=\; A D^{-1} \rho_1 D A^{-1} \;=\; A \rho_1 D^{-1} D A^{-1} \;=\; A \rho_1 A^{-1} \;=\; \rho.$$
   - *Lifting from $\mathrm{SO}_6(\mathbb{C})$ to $\mathrm{SL}_4(\mathbb{C})$:*
     - *If $\det h = +1$:* Lift $h = \Lambda^2(u)$ with $u \in \mathrm{SL}_4(\mathbb{C})$. Then $\Lambda^2(u \tilde\rho'(\tilde g) u^{-1}) = \Lambda^2(\tilde\rho(\bar g))$, so $\alpha(\tilde g) I_4 := u \tilde\rho'(\tilde g) u^{-1} \tilde\rho(\bar g)^{-1} \in \ker(\Lambda^2) = \{\pm I_4\}$ defines a group homomorphism $\alpha : \widetilde\Gamma \to \{\pm 1\}$, hence (via $G_F \twoheadrightarrow \widetilde\Gamma$ and global CFT) a global quadratic Hecke character $\alpha_{\mathrm{aut}} : \mathbb{A}_F^\times/F^\times \to \{\pm 1\}$ with $\Pi'_v \simeq \alpha_{\mathrm{aut}, v} \otimes \Pi_v$ for all $v \notin S'$. By [Jacquet–Shalika II, Thm. (4.4), p. 809](https://www.math.columbia.edu/~hj/On%20Euler%20products%20II.pdf#page=34), **$\Pi' \simeq \alpha_{\mathrm{aut}} \otimes \Pi$**.
     - *If $\det h = -1$:* Since $\det J_6 = -1$, $J_6 h \in \mathrm{SO}_6(\mathbb{C})$ conjugates $\Lambda^2(\tilde\rho')$ to $J_6 \rho J_6^{-1} = \widehat\theta(\rho) = \Lambda^2(\tilde\rho^\vee)$, and the identical argument gives **$\Pi' \simeq \alpha_{\mathrm{aut}} \otimes \Pi^\vee$** for a global quadratic Hecke character $\alpha_{\mathrm{aut}}$.
5. **Why every contributor in $Y(\sigma)$ falls in one of two disjoint cosets ($|M(\sigma)| = 2$):**
   Let $\mu_\theta := \eta_\theta \circ \nu \in Y(\sigma)$ be the all-place local quadratic twist from Proposition 3.3 ($\sigma^\theta \simeq \mu_\theta \otimes \sigma$). For any $\mu = \eta \circ \nu \in Y(\sigma)$ with $\sigma' = \sigma \otimes \mu = \Phi_!(\Pi', \mathbf{1})$:
   - if $\Pi' \simeq \alpha \otimes \Pi$ ($\alpha^2 = \mathbf{1}$), then by [`SO6-DEGREE-FOUR-LIFT.md` Thm. 3.1(4)](./SO6-DEGREE-FOUR-LIFT.md#31-the-mathrmgso_6-stage-exact-bijection-multiplicity-one-and-resolution-of-quadratic-twists) $\sigma \otimes \mu \simeq \sigma' \simeq (\alpha \circ \nu) \otimes \sigma$; since $\alpha^2 = \mathbf{1}$, $\mu \cdot (\alpha \circ \nu) \in X_{\mathrm{loc}}(\sigma)$, hence $\mu \in X_{\mathrm{loc}}(\sigma) \cdot X$;
   - if $\Pi' \simeq \alpha \otimes \Pi^\vee$ ($\alpha^2 = \mathbf{1}$), then $\sigma \otimes \mu \simeq \sigma' \simeq (\alpha \circ \nu) \otimes \sigma^\theta \simeq (\alpha \circ \nu) \mu_\theta \otimes \sigma$, so $\mu \cdot \mu_\theta \cdot (\alpha \circ \nu) \in X_{\mathrm{loc}}(\sigma)$, hence $\mu \in \mu_\theta \cdot (X_{\mathrm{loc}}(\sigma) \cdot X)$.
   Conversely, both cosets lie in $Y(\sigma)$ (since $\sigma$ and $\sigma^\theta \simeq \mu_\theta \otimes \sigma$ are cuspidal, and twisting by $X_{\mathrm{loc}}(\sigma) \cdot X$ preserves cuspidality). They are disjoint: $\mu_\theta \in X_{\mathrm{loc}}(\sigma) \cdot X$ would give $\sigma^\theta \simeq (\alpha \circ \nu) \otimes \sigma$ for a global quadratic Hecke character $\alpha$, forcing $\Pi^\vee \simeq \alpha \otimes \Pi$ ([`SO6-DEGREE-FOUR-LIFT.md` Thm. 3.1(4)](./SO6-DEGREE-FOUR-LIFT.md#31-the-mathrmgso_6-stage-exact-bijection-multiplicity-one-and-resolution-of-quadratic-twists), with $\chi = \mathbf{1}$ fixed), contradicting Proposition 3.2. Because $G(\mathbb{A}_F)/(Z_G(\mathbb{A}_F)H(\mathbb{A}_F))$ has exponent $2$, $Y(\sigma) = (X_{\mathrm{loc}}(\sigma)\cdot X) \sqcup \mu_\theta(X_{\mathrm{loc}}(\sigma)\cdot X)$ is a subgroup with $|M(\sigma)| = 2$, and [Labesse–Schwermer, Thm. 5.4.1](https://arxiv.org/pdf/1812.03033#page=13) yields **$m_{\mathrm{cusp}}(\pi_0) = 2$**. $\square$

---

## 5. Multiplicity Space Structure, Geometric Lifts vs. Automorphic Realizations, and Arthur Reconciliation

### 5.1 What Is Recovered Inside the Two-Dimensional Multiplicity Space $\mathcal{M}(\pi_0)$

By Theorems 1 and 2, the $\pi_0$-isotypic component
$$M \;:=\; \mathcal{A}_{\mathrm{cusp}}(\mathrm{SO}_6)[\pi_0] \;=\; V_+ \oplus V_- \;\cong\; \pi_0 \otimes \mathcal{M}(\pi_0)$$
has length $2$ as an $\mathrm{SO}_6(\mathbb{A}_F)$-module, with **two-dimensional multiplicity space** $\mathcal{M}(\pi_0) := \operatorname{Hom}_{\mathrm{SO}_6(\mathbb{A}_F)}(\pi_0, \mathcal{A}_{\mathrm{cusp}}(\mathrm{SO}_6)) \cong \mathbb{C}^2$ spanned by the embeddings of $V_+$ and $V_-$. It is essential to separate what each piece of extra structure recovers:
1. **Abstract $\mathrm{SO}_6(\mathbb{A}_F)$-module + Whittaker functional + rational outer involution $\theta$:**
   - As an $\mathrm{SO}_6(\mathbb{A}_F)$-module, $M \cong \pi_0^{\oplus 2}$ has a $\mathbb{P}^1(\mathbb{C})$ of embedded copies of $\pi_0$ (lines in $\mathcal{M}(\pi_0)$) and no canonical basis.
   - The fixed Whittaker functional $W_{\mathfrak{w}}$ is nonzero on both $V_+$ and $V_-$ (and on a dense open subset of lines in $\mathcal{M}(\pi_0)$), so it does not select either line.
   - The rational outer involution $\theta = \operatorname{Ad}(J_6)$ acts on $\mathcal{A}_{\mathrm{cusp}}(\mathrm{SO}_6)$ by $f(h) \mapsto f(J_6^{-1} h J_6)$ and **swaps** $V_+ \leftrightarrow V_-$. Its $\pm 1$-eigenspaces inside $\mathcal{M}(\pi_0)$ correspond to the diagonal copies $V_+ + V_-$ and $V_+ - V_-$ — **not** the oriented copies $V_+$ and $V_-$. Thus $W_{\mathfrak{w}}$ and $\theta$ alone do **not** recover or label the two embedded lines $V_+, V_-$.
2. **What is recovered from the two specified $\mathrm{GSO}_6$ realizations $\sigma = \Phi_!(\Pi, \mathbf{1})$ and $\sigma^\theta = \Phi_!(\Pi^\vee, \mathbf{1})$ (and from $H^+$):**
   - There is **no** canonical action of the full adelic group $\mathrm{GSO}_6(\mathbb{A}_F)$ on the automorphic quotient $\mathrm{SO}_6(F)\backslash\mathrm{SO}_6(\mathbb{A}_F)$. What **does** act naturally on $L^2_{\mathrm{cusp}}(\mathrm{SO}_6(F)\backslash\mathrm{SO}_6(\mathbb{A}_F), \mathbf{1})$ is the normal subgroup $H^+ = Z_{\mathrm{GSO}_6}(\mathbb{A}_F)\mathrm{GSO}_6(F)\mathrm{SO}_6(\mathbb{A}_F)$ via the Labesse–Schwermer bijection $(\star)$ (where $\gamma \in \mathrm{GSO}_6(F)$ acts by rational conjugation $f(h) \mapsto f(\gamma^{-1} h \gamma)$, $Z_{\mathrm{GSO}_6}(\mathbb{A}_F)$ acts trivially, and $\mathrm{SO}_6(\mathbb{A}_F)$ acts by right translation).
   - Under $(\star)$, the two specified $\mathrm{GSO}_6(\mathbb{A}_F)$-realizations $\sigma = \Phi_!(\Pi, \mathbf{1})$ and $\sigma^\theta = \Phi_!(\Pi^\vee, \mathbf{1})$ restrict to two **non-isomorphic** irreducible $H^+$-submodules $\sigma^+, (\sigma^+)^\theta \subset \rho^+_{\mathrm{cusp}, \mathbf{1}}$ (each of multiplicity $1$, corresponding to the two distinct $X$-orbits $[\sigma]_X \neq [\sigma^\theta]_X$). Their intersections with $M$ recover precisely the **two embedded copies** $V_+ = \pi^{\mathfrak{w}}(\sigma) \subset \mathcal{R}_{\mathrm{SO}_6}(\sigma)$ and $V_- = \pi^{\mathfrak{w}}(\sigma^\theta) \subset \mathcal{R}_{\mathrm{SO}_6}(\sigma^\theta)$ (i.e., the two coordinate lines of $\mathcal{M}(\pi_0)$).
   - Even so, the $H^+$-decomposition $M = V_+ \oplus V_-$ recovers only the **unordered** pair $\{V_+, V_-\}$. **Labelling** which embedded line corresponds to $[\rho]_{\mathrm{SO}_6}$ versus $[\widehat\theta(\rho)]_{\mathrm{SO}_6}$ requires the marked choice of the $\mathrm{GL}_4$-realization $\Pi$ versus $\Pi^\vee$ relative to the fixed exterior-square framing $(W, \omega_4)$.

### 5.2 All Oriented Geometric Lifts Over $F$ vs. Every Automorphic Realization Over $F$

Keep the Galois-side and automorphic-side classification scopes distinct:

- **All oriented geometric / Galois lifts over $F$ (completely accounted for by the finite-image example):**
  Let $\rho' : G_F \to \mathrm{SO}_6(\overline{\mathbb{Q}}_\ell)$ be **any** continuous semisimple representation (in particular any geometric $\ell$-adic parameter) whose unramified Frobenius classes match $\rho(\operatorname{Frob}_v)$ at almost all finite places $v$ of $F$ (even merely as $\mathrm{GL}_6$-traces). By Chebotarev density and Brauer–Nesbitt, $\rho'$ is $\mathrm{GL}_6(\overline{\mathbb{Q}}_\ell)$-conjugate to $\rho$ — hence automatically has finite image factoring through $\Gamma = \operatorname{Gal}(E/F)$. By the source-block $\mathrm{O}_6$-conjugacy argument in Proposition 4.2(4) (with $h = A D^{-1}$), $\rho'$ is $\mathrm{O}_6(\overline{\mathbb{Q}}_\ell)$-conjugate to $\rho$, so its oriented $\mathrm{SO}_6$-class is strictly one of the two classes $[\rho]_{\mathrm{SO}_6}$ or $[\widehat\theta(\rho)]_{\mathrm{SO}_6}$ (and every continuous lift $\tilde\rho' : G_F \to \mathrm{SL}_4(\overline{\mathbb{Q}}_\ell)$ with $\Lambda^2(\tilde\rho')$ locally matching $\rho$ equals $\alpha \otimes \tilde\rho$ or $\alpha \otimes \tilde\rho^\vee$ for a global quadratic character $\alpha : G_F \to \{\pm 1\}$).
- **Automorphic realizations over $F$ (what Theorem 2 proves unconditionally vs. what still requires Arthur):**
  The Galois classification above does **not** by itself classify automorphic realizations over $F$. Our **separate** automorphic theorem (Theorem 2 / Proposition 4.2 + Labesse–Schwermer Thm. 5.4.1) proves unconditionally that:
  1. every cuspidal automorphic representation $\sigma'$ of $\mathrm{GSO}_6(\mathbb{A}_F)$ with $\omega_{\sigma'} = \mathbf{1}$ whose restriction to $\mathrm{SO}_6(\mathbb{A}_F)$ contains $\pi_0$ lies in the $X$-orbit of $\sigma$ or $\sigma^\theta$; and
  2. the **globally $\mathfrak{w}$-generic** abstract representation $\pi_0$ has exact cuspidal multiplicity **$m_{\mathrm{cusp}}(\pi_0) = 2$** ($\mathcal{A}_{\mathrm{cusp}}(\mathrm{SO}_6)[\pi_0] = V_+ \oplus V_-$).
  What remains **outside** Theorem 2 — and still relies on Arthur's endoscopic classification — is classifying **every** discrete automorphic representation $\pi$ of $\mathrm{SO}_6(\mathbb{A}_F)$ in the full weak near-equivalence class of $\rho$ (including potentially non-generic cuspidal or residual discrete realizations, and verifying that $m_{\mathrm{disc}}(\pi_0) = m_{\mathrm{cusp}}(\pi_0) = 2$ with no residual contribution).

### 5.3 Reconciliation with Arthur's Even-Orthogonal Multiplicity Formula

By Proposition 1.1(4), $\rho = r_{01} \oplus r_{02} \oplus r_{03}$ decomposes into three pairwise nonisomorphic dihedral $2$-dimensional orthogonal representations of $\Gamma$, with determinants $\eta_{01}, \eta_{02}, \eta_{03}$ (the three nontrivial quadratic characters of $V_4$, product $\mathbf{1}$). Quadratic automorphic induction over $F$ (§3.1) produces three distinct, unitary, self-dual, everywhere-unramified cuspidal representations $\Sigma_1, \Sigma_2, \Sigma_3$ of $\mathrm{GL}_2(\mathbb{A}_F)$ with $\omega_{\Sigma_k} = \eta_{0k}$ ($\prod \omega_{\Sigma_k} = \mathbf{1}$) and untwisted $\operatorname{Sym}^2$ poles at $s = 1$, giving the discrete generic Arthur parameter
$$\Psi \;=\; \Sigma_1[1] \boxplus \Sigma_2[1] \boxplus \Sigma_3[1] \qquad (m_1 = m_2 = m_3 = 2 \text{ all even}).$$
Under Arthur's even-orthogonal multiplicity formula ([`quasi-split-even-orthogonal.md` §4.2](./quasi-split-even-orthogonal.md#42-multiplicity-inside-the-selected-product); Atobe–Gan §6.8, Case C; Arthur §3(vii)):
- Since all block dimensions $m_k = 2$ are even, $m_\Psi = 2$;
- Since every local factor $\pi_{0,v}$ is $\theta_v$-fixed (Proposition 3.3), the fixed-Whittaker allowed product $C_{\mathfrak{w}} = \bigotimes'_v \{\pi_{0,v}\}$ consists of the single isomorphism class $\pi_0$, yielding **Case C**:
  $$m_{\mathrm{disc}}(\pi_0) \;=\; m_\Psi \;=\; \mathbf{2}.$$
This matches our unconditional Labesse–Schwermer computation $m_{\mathrm{cusp}}(\pi_0) = 2$ on the nose.

---

## 6. Complementary Exact-Arithmetic Regression Script (Exterior-Square Blocks & Polarized Pfaffian)

The core finite theorem (order-$256$ enumeration, $\mathrm{SL}_4(\mathbb{Z}[i])$ homomorphism and unitarity, irreducibility norm, all-256 local $\pm$ characteristic polynomials, `26 / 26 / 204` split, and global obstruction `no_global_twist`) is formally proved in Lean 4 at [`lean/reductive-reciprocity/ReductiveReciprocity/SO6Collision.lean`](../../lean/reductive-reciprocity/ReductiveReciprocity/SO6Collision.lean). The short exact-$\mathbb{Z}[i]$ Python script below independently checks the exterior-square $2+2+2$ orthogonal block decomposition, $P_{J_6} \equiv 0$, and the polarized Pfaffian witness $Q_{J_6} = \pm 16i$ (Proposition 1.1(4)):

```python
import itertools
from fractions import Fraction

def qi(a, b=0): return (Fraction(a), Fraction(b))
def q_add(x, y): return (x[0]+y[0], x[1]+y[1])
def q_sub(x, y): return (x[0]-y[0], x[1]-y[1])
def q_neg(x): return (-x[0], -x[1])
def q_mul(x, y): return (x[0]*y[0] - x[1]*y[1], x[0]*y[1] + x[1]*y[0])
def q_conj(x): return (x[0], -x[1])
Q0, Q1, QI = qi(0), qi(1), qi(0, 1)
I_POW = [Q1, QI, qi(-1), qi(0,-1)]
PERMS = [(0,1,2,3), (1,0,3,2), (2,3,0,1), (3,2,1,0)]

def mat_mul(A, B):
    n = len(A); out = [[Q0]*n for _ in range(n)]
    for i in range(n):
        for j in range(n):
            s = Q0
            for k in range(n): s = q_add(s, q_mul(A[i][k], B[k][j]))
            out[i][j] = s
    return out
def perm_sign(seq):
    return -1 if sum(1 for i in range(len(seq)) for j in range(i+1, len(seq)) if seq[i] > seq[j]) % 2 else 1
def matchings(el):
    if not el: yield (); return
    for k in range(1, len(el)):
        for m in matchings(el[1:k] + el[k+1:]): yield ((el[0], el[k]),) + m
MATCH6 = [(perm_sign([x for p in m for x in p]), m) for m in matchings(list(range(6)))]
def pfaff(A):
    tot = Q0
    for sgn, m in MATCH6:
        p = qi(sgn)
        for r, c in m: p = q_mul(p, A[r][c])
        tot = q_add(tot, p)
    return tot

BASIS = [(0,1,1), (0,2,1), (0,3,1), (1,2,1), (1,3,-1), (2,3,1)]
J6 = [[Q1 if i+j==5 else Q0 for j in range(6)] for i in range(6)]
J2 = [[Q0, Q1], [Q1, Q0]]
def ext2(g):
    M = [[Q0]*6 for _ in range(6)]
    for col, (i2,j2,s2) in enumerate(BASIS):
        for row, (i1,j1,s1) in enumerate(BASIS):
            d = q_sub(q_mul(g[i1][i2], g[j1][j2]), q_mul(g[i1][j2], g[j1][i2]))
            M[row][col] = d if s1*s2 == 1 else q_neg(d)
    return M
def skew_j6(M): return [[q_sub(M[5-r][c], M[5-c][r]) for c in range(6)] for r in range(6)]
def polarized_pfaff(mats):
    As = [skew_j6(M) for M in mats]; tot = Q0
    for r in range(1, 4):
        sgn = (-1)**(3-r)
        for sub in itertools.combinations(range(3), r):
            S = [[Q0]*6 for _ in range(6)]
            for k in sub:
                for i in range(6):
                    for j in range(6): S[i][j] = q_add(S[i][j], As[k][i][j])
            p = pfaff(S); tot = q_add(tot, p if sgn == 1 else q_neg(p))
    return tot

def eval_c(idx, a): return a[idx]%4 if idx < 3 else (-a[0]-a[1]-a[2])%4
def rep256(a, h=0):
    M = [[Q0]*4 for _ in range(4)]; p = PERMS[h]
    for j in range(4): M[p[j]][j] = I_POW[eval_c(p[j], a)]
    return M

block_pairs = [(0,5), (1,4), (2,3)]; block_chars = [{} for _ in range(3)]
for a in itertools.product(range(4), repeat=3):
    for h in range(4):
        M6 = ext2(rep256(a, h))
        assert pfaff(skew_j6(M6)) == Q0
        for bi, (i0, i1) in enumerate(block_pairs):
            for r in range(6):
                if r not in (i0, i1): assert M6[r][i0] == Q0 and M6[r][i1] == Q0
            B2 = [[M6[i0][i0], M6[i0][i1]], [M6[i1][i0], M6[i1][i1]]]
            B2T = [[B2[0][0], B2[1][0]], [B2[0][1], B2[1][1]]]
            assert mat_mul(mat_mul(B2T, J2), B2) == J2
            block_chars[bi][(a, h)] = q_add(B2[0][0], B2[1][1])

for bi in range(3):
    assert sum(t[0]**2 + t[1]**2 for t in block_chars[bi].values()) == 256
for i in range(3):
    for j in range(i+1, 3):
        ip = Q0
        for k in block_chars[i]: ip = q_add(ip, q_mul(block_chars[i][k], q_conj(block_chars[j][k])))
        assert ip == Q0

R1, R2, R3 = ext2(rep256((1,0,0))), ext2(rep256((0,1,0))), ext2(rep256((0,0,1)))
assert polarized_pfaff([R1, R2, R3]) == qi(0, -16)
assert polarized_pfaff([mat_mul(mat_mul(J6, R), J6) for R in [R1, R2, R3]]) == qi(0, 16)
print("ALL EXTERIOR-SQUARE & POLARIZED PFAFFIAN CHECKS PASSED.")
```
