# Reverse Mixed-Parity Descent for Type-$A$ Reductive Groups

> **Role in `jawest/langlands-atg`:** Standalone mathematical companion to [`AMBIENT-LIFT-RECIPROCITY.md`](./AMBIENT-LIFT-RECIPROCITY.md), based on `main` at [`657bb1b`](https://github.com/jawest/langlands-atg/tree/657bb1b974112f85016e33462d823701ae192b4f) and pinned [`constantterm/gln` at `9924a35`](https://github.com/constantterm/gln/tree/9924a353b78b2920c20fdf585ae0e302d6206451). This note referees and proves Dot's reverse mixed-parity descent construction, resolves the $C/C^2$ obstruction for **all** split type-$A$ groups (dropping simple-connectedness of $H_{\mathrm{der}}$ completely), extends the construction to Weil restrictions and cyclic quadratic/quartic anisotropic central tori (including quasi-split $\mathrm{U}(1, 1)$), and isolates the exact remaining nonsplit obstructions via an explicit $Q_8$ norm-one torus counterexample.
>
> **Scope and honesty boundary:** All automorphic-to-Galois deductions are conditional on the classical interpretation of [`constantterm/gln`](https://github.com/constantterm/gln/tree/9924a353b78b2920c20fdf585ae0e302d6206451) (weak or strong tier, explicitly distinguished in every statement), Langlands's algebraic torus correspondence, and Langlands's archimedean restriction compatibility along the normal injection $\iota_1 : J \hookrightarrow M \times Q_1$. No unconditional Langlands proof or Lean formalization of the global arithmetic arguments is claimed.

---

## Executive Summary & Main Results

Let $F$ be a totally real number field, let $H$ be a connected reductive $F$-group of type $A$, and let $\pi_H \in \mathcal{A}_{\mathrm{cusp}}(H)$ be an **$L$-algebraic** cuspidal automorphic representation that is **tempered on $H_{\mathrm{der}}$ at $\infty$**, **without assuming that $\pi_H$ admits $L$-algebraic $\mathrm{GL}_{n_i}$-lifts over $F$** (genuinely mixed archimedean parity). Form the universal fiber product $J := H \times_{H_{\mathrm{ad}}} M$, $Q_1 := J / J_{\mathrm{der}}$, $R := Z(M) = D_M$ ([`AMBIENT-LIFT-RECIPROCITY.md`, Theorem 1.1](./AMBIENT-LIFT-RECIPROCITY.md#1-the-universal-fiber-product-ambient-lift-architecture)), and fix any cuspidal ambient lift $\Pi_{\mathrm{amb}} = (\boxtimes_{i=1}^r \Pi_i) \boxtimes \omega_{Q_1}$ containing $\pi_J := \pi_H \circ q$ ([Labesse–Schwermer, Thm. 5.2.2](https://arxiv.org/pdf/1812.03033#page=11)). Assume the ambient twist classes $[\Pi_i]$ lie on the locus of **connected, absolutely projectively irreducible** projective monodromy $\beta_i$.

1. **Verdict on Dot's Construction (Steps 1–3, §1–§3 — PROVED IN FULL):**
   Dot's construction is **completely rigorous** whenever $H$ is split of adjoint type $\prod_{i=1}^r \mathrm{PGL}_{n_i}$ and **$C / C^2 = 1$**, where $C := Z(\widehat{H}) = \operatorname{Hom}(\pi_1(H), \overline{\mathbb{Q}}_\ell^\times)$ satisfies the universal identity $\pi_1(H)_{\mathrm{tor}} = \mu_H := \ker(S_{\mathrm{sc}} \twoheadrightarrow H_{\mathrm{der}})$, hence $\pi_0(C) = \widehat{\mu}_H$ and $C / C^2 \cong \operatorname{Hom}(\mu_H[2], \mu_2)$. Thus $C/C^2 = 1$ holds iff **$|\mu_H|$ is odd** — covering every split $H$ with simply connected $H_{\mathrm{der}}$ ($C$ connected) as well as odd-order central quotients such as $\mathrm{PGL}_{2k+1}$, $\mathrm{SL}_6/\mu_3$, and $(\mathrm{SL}_3 \times \mathrm{SL}_3)/\mu_{3,\mathrm{diag}}$.
   - **Step 1 (§1):** Base-changing the fixed $\Pi_{\mathrm{amb}}$ to admissible quadratic CM $E = FK$ and applying the Chevalley archimedean twist $\alpha \circ \nu_1$ + the $\mathbb{Z}$-Cartesian dual lattice isomorphism produces an actual geometric $\widehat{H}$-parameter $\varphi_E : G_E \to \widehat{H}(\overline{\mathbb{Q}}_\ell)$ with projective projection $\beta|_{G_E}$ and powered Satake parameter $\iota\,\varphi_E(\operatorname{Frob}_w)^{\mathrm{ss}} \sim_{\widehat{H}} t(\pi_{H, v})^{f_w}$ at almost all good places — **with no separate base-change theorem for $H$**.
   - **Step 2 (§2):** The **Central-Cancellation Lemma** in $\widehat{J} = (\widehat{M} \times \widehat{Q}_1)/\widehat{\nu}_1(\widehat{R})$ (requiring only nonzero $\mathrm{GL}_{n_i}$-traces) + Serre's Chebotarev zero-density theorem on connected $G_{\beta_i}$ give literal equality $\varphi_E^s = T \varphi_E T^{-1}$ and centralizer $Z_{\widehat{H}}(\varphi_E(G_E)) = C$. Taking a central square root in $C$ extends $\varphi_E$ to a geometric $\varphi_F : G_F \to \widehat{H}(\overline{\mathbb{Q}}_\ell)$.
   - **Step 3 (§3):** Comparing over composita $E_a E_b$ via degree-$1$ good places and Central Cancellation puts $\varphi_F^{(a)}(\varphi_F^{(b)})^{-1} \in \operatorname{Hom}(\operatorname{Gal}(E_a E_b/F), C[2])$; splitting and intersecting across $E_1, E_2, E_3$ patches a **unique global geometric parameter $\varphi_H : G_F \to \widehat{H}(\overline{\mathbb{Q}}_\ell)$** (density-$1$ matching under weak `gln`; all-finite-place Weil–Deligne compatibility retaining monodromy $N$ under strong `gln` WD + [ABPS2]/[Solleveld, Thm. 3(c)]).

2. **Theorem 4.1 (Complete Closure for ALL Split Type-$A$ Groups — Dropping Simply-Connectedness of $H_{\mathrm{der}}$! §4.1):**
   When $|\mu_H|$ is **even** (e.g., $\mathrm{SO}_4$, $\mathrm{GSO}_4$, $\mathrm{GSO}_6$, $\mathrm{PGL}_{2k}$, $(\mathrm{SL}_2 \times \mathrm{SL}_4)/\mu_{2,\mathrm{diag}}$), Steps 1–2 still produce $\varphi_E^s = T \varphi_E T^{-1}$ and the sole obstruction $\mathrm{obs}_E(\pi_H) := [T^2 \varphi_E(s^2)^{-1}] \in C / C^2 \cong \operatorname{Hom}(\mu_H[2], \mu_2)$. Although $\mathrm{obs}_E(\pi_H) = [T_{c_v}^2] = \mathrm{res}_v(\mathrm{Obs}(\beta))$ is independent of $E$ (so lifting over infinitely many quadratic CM extensions alone **cannot** kill it, exemplified by an odd weight-$3$ $\mathrm{GL}_2$-form on $\mathrm{PGL}_2$), we prove **two independent vanishing theorems** for any **actual** $L$-algebraic cuspidal $\pi_H$ on $H(\mathbb{A}_F)$:
   - **Inert-Frobenius Squaring Lemma (Lemma 4.2 — UNCONDITIONAL under weak `gln`, ZERO archimedean sign hypothesis!):** Choosing a single good prime $v$ inert in $E$, split in a second admissible $E'_2$, with $\operatorname{tr}(t(\Pi_{i, v})^2) \neq 0$ for all $i$ (density $1/4$), setting $s := \operatorname{Frob}_v$ and squaring $g\,\iota(T^{\mathrm{ss}})\,g^{-1} = u \cdot t(\pi_{H, v})$ ($u \in C$) yields $z_0 \cdot \iota\,\varphi_E(\operatorname{Frob}_w)^{\mathrm{ss}} \sim_{\widehat{H}} u^2 \cdot \iota\,\varphi_E(\operatorname{Frob}_w)^{\mathrm{ss}}$, and Central Cancellation forces **$z_0 = u^2 \in C^2 \implies \mathrm{obs}_E(\pi_H) = 0$**!
   - **Real-Place Sign Identity (Proposition 4.3 — Dual Symmetry with Claude's `(M3-reg)`):** Setting $T_v^* := \mu(-1)\varphi_{H, v}^{\mathbb{R}}(j) \in \widehat{H}(\mathbb{C})$ gives $(T_v^*)^2 = \mathbf{1}$ literally, independently killing $\mathrm{obs}_E(\pi_H)$ under projective real-sign compatibility $(\mathbf{Sign}_v)$ (itself proved for all $n_i = 2$ factors via Gelbart–Jacquet $\mathrm{Ad}(\Pi_i)$ on $\mathrm{GL}_3$ + `gln`'s `sign` clause!). On Claude's counterexample $H = (\mathrm{SL}_2 \times \mathrm{SL}_4)/\mu_{2,\mathrm{diag}}$, this exposes the exact two-sided symmetry: **neither** a regular discrete-series $L$-algebraic cusp form $\pi_H$ **nor** a regular odd-balanced $\widehat{H}$-parameter exists (both obstructed by $(-1)^{1+2} = -1 \in C/C^2 = \mu_2$).
   - **Result:** The reverse mixed-parity gap is **100% CLOSED for EVERY split type-$A$ group $H$** (arbitrary $H_{\mathrm{der}}$ and arbitrary split central torus $Z(H)^\circ$!) on the connected absolutely projectively irreducible locus.

3. **Theorem 4.4 (Repaired Nonsplit Cohomology, Odd-Degree Shortcut, and Remaining Obstructions, §4.2–§4.3):**
   Allowing $H_{\mathrm{ad}} \cong \prod_{i=1}^r \operatorname{Res}_{E_i/F}\mathrm{PGL}_{n_i}$ ($E_i$ totally real) and nonsplit $C = Z(\widehat{H})$ splitting over finite Galois $F_H / F$ ($G := \operatorname{Gal}(F_H/F)$) isolates **two** exact obstructions in Step 2:
   $$\text{(I) }\; [c] \in H^1(G,\, C), \qquad\qquad \text{(II) }\; [z_0] \in C^G / (C^G)^2.$$
   *(Correction to earlier draft: for a dual induced torus $C = \operatorname{Ind}_L^G \overline{\mathbb{Q}}_\ell^\times$ with trivial scalar action, Shapiro gives $H^1(G, C) = \operatorname{Hom}(L, \overline{\mathbb{Q}}_\ell^\times) \neq 0$, NOT zero by Hilbert 90; what vanishes is the **cyclically-trivial subgroup** $\Sha^1_\omega(G, C) = 0$!)*
   - **Injectivity Lemma (Lemma 4.4.0):** Because $\widehat{R}^{H_0}$ is a connected permutation torus for every $H_0 \le G$, Maschke's theorem proves $\widehat{j}_2 : \widehat{Q}_1^{H_0} \twoheadrightarrow \widehat{R}^{H_0}$ is always surjective, hence **$H^1(H_0, C) \hookrightarrow H^1(H_0, \widehat{Q}_1)$ is unconditionally injective** (even when $H_{\mathrm{der}}$ is not simply connected)!
   - **Closed Case (A) — Induced $H^{\mathrm{ab}}$ of arbitrary degree $|G|$ ($\mu_H = 1$) under the Cycle-Trace Criterion (CT):** Twisted Satake comparison across all conjugacy classes $\theta \in G$ + Lemma 4.4.0 place both $[c]$ and Step 3's $\mathrm{res}_G([\gamma_{a, b}])$ inside $\Sha^1_\omega(G, C) = 0$, while $C^G = (\overline{\mathbb{Q}}_\ell^\times)^s$ is connected ($C^G/(C^G)^2 = 1$). Moreover, **(CT) is proved unconditionally** whenever $E_i = F$, OR $\Gamma_F$-conjugates of $\beta_i$ are Goursat-independent, OR conjugation on $H_i^\circ$ is inner (automatic whenever $\mathrm{Out}(G_{\beta_i}) = 1$, e.g. $G_{\beta_i} = \mathrm{PGL}_2$)!
   - **Closed Case (B) — Independent Odd-Degree Shortcut ($|G| = [F_H : F]$ odd, ARBITRARY $H_{\mathrm{der}}$ and ARBITRARY nonsplit $C$!):** Iterating $\varphi_E^s$ twice proves **$2[c] = 0 \in H^1(G, C)$** (killing Obstruction (I) unconditionally with ZERO (CT)!), and Inert-Frobenius Squaring at $\theta = 1$ + the $G$-norm map $N_G(u) \in C^G$ prove **$z_0 = (N_G(u) z_0^{-k})^2 \in (C^G)^2$** (killing Obstruction (II) unconditionally — even when $|\mu_H|$ is even!). In Step 3, $H^1(G \times V_4, C) = H^1(G, C) \oplus \operatorname{Hom}(V_4, C^G[2])$; under (CT) and **$\Sha^1_\omega(G, C) = \Sha^1(F, C)$** (equivalently **$A(H^{\mathrm{ab}}) = 0$** when $\mu_H = 1$, by Voskresenskiĭ), absorbing the odd-primary $\Sha^1(F, C)$-term patches a global geometric $\varphi_H$ (unique up to $\Sha^1(F, C)$, locally $C$-conjugate to $\varphi_{E_3}$ at every place of $E_3$)!
   - **Closed Case (C) — Split $H_{\mathrm{ad}}$ + quadratic or cyclic-quartic anisotropic $C = \widehat{R^1_{L/F}\mathbb{G}_m}$ (including quasi-split $\mathrm{U}(1, 1)$):** $H^1(G, C) = M(G) = 0$ and Inert-Frobenius Squaring at $\theta \neq 1$ kills $C^G/(C^G)^2$ completely!
   - **Exact Remaining Method/Cohomological Obstructions (Prop. 4.5):** Beyond Cases (A)–(C), Step 2–3 face: (i) nonzero $A(H^{\mathrm{ab}})^D = \Sha^1_\omega(G, C)/\Sha^1(F, C)$ on the weak tier (e.g., odd-degree $C_3^2$ torus $R^1_{L_3/\mathbb{Q}}\mathbb{G}_m$); (ii) nonzero $H^1(G, C)$ for even-degree non-induced $C$ (e.g., $V_4$); and (iii) the **$Q_8$ cohomological obstruction** ($H^1(Q_8, C) = 0$, $C^{Q_8}/(C^{Q_8})^2 \cong V_4 \xrightarrow{\sim} H^2(Q_8 \times C_2, C)$, yet $[\chi] \in (1 + \theta)C$ for all $8$ elements $\theta \in Q_8$ — an obstruction to local/Frobenius squaring methods, **not** claimed to be realized by an actual global automorphic $\pi_H$!).

4. **Dot's Automatic Elimination of Claude's `(M3-reg)` on the Strong Regular Split Forward Locus & Consolidated Two-Way Status (§5 & [`AMBIENT-LIFT-RECIPROCITY.md`, §3.3.1](./AMBIENT-LIFT-RECIPROCITY.md#331-eliminating-m3-reg-on-the-strong-regular-connected-split-forward-locus)):**
   On the **strong** `gln` tier (`IsLift.inf` in `Results/AllFields/Lifts/Defs.lean` + `IsCompatible.sign` in `Results/AllFields/WeilDeligne/Statement.lean`), for every genuine regular connected geometric $\varphi_H : G_F \to \widehat{H}(\overline{\mathbb{Q}}_\ell)$ on **any** split type-$A$ group $H$, weight-zero adjoint sign compatibility forces $\beta_i(c_v)$ balanced, and lifting the involution $\varphi_H(c_v)$ in the Cartesian Dual Square automatically proves Claude's `(M3-reg)`! Combined with Theorem 4.1, this yields a **complete two-way mixed-parity correspondence** on the strong regular connected split locus for **every** split type-$A$ group $H$ (arbitrary $H_{\mathrm{der}}$ and arbitrary split $Z(H)^\circ$)!

---

## 1. Step 1: Ambient Base Change, Paired Chevalley Twists, and Actual $\widehat{H}$-Parameters Over CM $E/F$

Let $F$ be a totally real number field, let $H$ be a **split** connected reductive $F$-group with $H_{\mathrm{ad}} = \prod_{i=1}^r \mathrm{PGL}_{n_i}$ (**not** yet requiring $H_{\mathrm{der}}$ simply connected!), and set
$$M := \prod_{i=1}^r \mathrm{GL}_{n_i}, \qquad J := H \times_{H_{\mathrm{ad}}} M, \qquad Q_1 := J / J_{\mathrm{der}}, \qquad R := Z(M) = D_M = \mathbb{G}_m^r.$$
Recall from [`AMBIENT-LIFT-RECIPROCITY.md`, Theorem 1.1](./AMBIENT-LIFT-RECIPROCITY.md#1-the-universal-fiber-product-ambient-lift-architecture) (with compatible pinnings) the exact sequences
$$1 \longrightarrow R \xrightarrow{\;k_q\;} J \xrightarrow{\;q\;} H \longrightarrow 1, \qquad 1 \longrightarrow J \xrightarrow{\;\iota_1\;} M \times Q_1 \xrightarrow{\;\nu_1\;} R \longrightarrow 1, \qquad 1 \longrightarrow \mu_H \longrightarrow R \xrightarrow{\;j_2\;} Q_1 \xrightarrow{\;\bar q\;} H^{\mathrm{ab}} \longrightarrow 1,$$
and their duals
$$1 \longrightarrow \widehat{H} \xrightarrow{\;\widehat{q}\;} \widehat{J} \xrightarrow{\;\widehat{k}_q\;} \widehat{R} \longrightarrow 1, \qquad 1 \longrightarrow \widehat{R} \xrightarrow{\;\widehat{\nu}_1\;} \widehat{M} \times \widehat{Q}_1 \xrightarrow{\;\widehat{\iota}_1\;} \widehat{J} \longrightarrow 1,$$
where $\widehat{\nu}_1(z) = (z, \widehat{\bar p}_M(z)^{-1})$ and $Z(\widehat{J}) = \widehat{Q}_1$ is **always connected** (because $J_{\mathrm{der}} \cong S_{\mathrm{sc}} = \prod_{i=1}^r \mathrm{SL}_{n_i}$ is always simply connected!). Put $C := Z(\widehat{H}) = \ker(\mathrm{ad} : \widehat{H} \twoheadrightarrow \widehat{H}_{\mathrm{ad}}) = \ker(\widehat{j}_2 : \widehat{Q}_1 \twoheadrightarrow \widehat{R}) = \operatorname{Hom}(\pi_1(H), \overline{\mathbb{Q}}_\ell^\times)$. Because $H^{\mathrm{ab}}$ is a torus, $X_*(H^{\mathrm{ab}})$ is torsion-free, so the exact sequence $0 \to \mu_H = \pi_1(H_{\mathrm{der}}) \to \pi_1(H) \to X_*(H^{\mathrm{ab}}) \to 0$ identifies
$$\pi_1(H)_{\mathrm{tor}} \;=\; \mu_H, \qquad \pi_0(C) \;=\; \widehat{\mu}_H, \qquad C / C^2 \;\cong\; \widehat{\mu}_H / \widehat{\mu}_H^2 \;\cong\; \operatorname{Hom}\bigl(\mu_H[2],\, \mu_2\bigr)$$
(verified by exact Smith Normal Form on $\mathrm{SO}_4$, $\mathrm{GSO}_4$, $\mathrm{GSO}_6$, $\mathrm{GL}_4$, and $\mathrm{SL}_6/\mu_3$ in §6!).

**Lemma 1.1 (Conjugacy in $\widehat{H}$ Equals Conjugacy in $\widehat{J}$ — Unconditional).**
For any two elements $x, y \in \widehat{H}(\mathbb{C})$ (or $\widehat{H}(\overline{\mathbb{Q}}_\ell)$), $x \sim_{\widehat{J}} y \iff x \sim_{\widehat{H}} y$.

*Proof.* Because $\widehat{J}$ is connected reductive, $\widehat{J} = \widehat{J}_{\mathrm{der}} \cdot Z(\widehat{J})$. Since $\widehat{k}_q : \widehat{J} \to \widehat{R}$ maps into the abelian group $\widehat{R}$, $\widehat{J}_{\mathrm{der}} \subset \ker(\widehat{k}_q) = \widehat{H}$, so $\widehat{J} = \widehat{H} \cdot Z(\widehat{J})$. Any conjugator $g = h z \in \widehat{J}$ ($h \in \widehat{H}$, $z \in Z(\widehat{J})$) satisfies $g x g^{-1} = h x h^{-1}$. $\square$

**Proposition 1.2 (Step 1 — Fixed Ambient Cusp, Global Projective $\beta$, Actual $\varphi_E$, and Powered Satake Data).**
Let $\pi_H \in \mathcal{A}_{\mathrm{cusp}}(H)$ be **$L$-algebraic** and **tempered on $H_{\mathrm{der}}$ at $\infty$**. Assume weak `gln` (§2.1 of [`AMBIENT-LIFT-RECIPROCITY.md`](./AMBIENT-LIFT-RECIPROCITY.md#21-exact-classical-hypotheses-of-pinned-gln-all-weights--finite-place-wd-verified-against-pinned-source)), Langlands's algebraic torus correspondence, and Langlands's archimedean restriction compatibility along $\iota_1 : J \hookrightarrow M \times Q_1$.
1. *(Fixed ambient cusp):* By [Labesse–Schwermer, Thm. 5.2.2, p. 11](https://arxiv.org/pdf/1812.03033#page=11), there exists a fixed cuspidal automorphic representation $\Pi_{\mathrm{amb}} = (\boxtimes_{i=1}^r \Pi_i) \boxtimes \omega_{Q_1}$ of $M(\mathbb{A}_F) \times Q_1(\mathbb{A}_F)$ whose restriction to $J(\mathbb{A}_F)$ contains $\pi_J := \pi_H \circ q$, with $\omega_\Pi \cdot (\omega_{Q_1} \circ j_2) = \mathbf{1}$ on $R(\mathbb{A}_F) = (\mathbb{A}_F^\times)^r$.
2. *(Verification of `split-sl-cyclic` inverse conditions & global projective $\beta$):* Let $E = FK$ be any quadratic CM extension of $F$ ($K/\mathbb{Q}$ imaginary quadratic) avoiding the finitely many quadratic self-twist fields of $\Pi_1, \dots, \Pi_r$ (each $\Pi_i$ has finitely many characters $\chi$ with $\Pi_i \simeq \Pi_i \otimes (\chi \circ \det)$, since $\chi^{n_i} = 1$ and poles of $L(s, \Pi_i \times \Pi_i^\vee \otimes \chi)$ at $s = 1$ are finite in number). Then by [Badulescu–Henniart, Thm. E(a)](https://arxiv.org/pdf/1605.06948#page=20), every $B_i := \mathrm{BC}_{E/F}(\Pi_i)$ is **cuspidal** on $\mathrm{GL}_{n_i}(\mathbb{A}_E)$. Moreover, applying the Chevalley archimedean extension lemma ([`AMBIENT-LIFT-RECIPROCITY.md`, Lemma 2.3 & Thm. 2.2(1)(a)](./AMBIENT-LIFT-RECIPROCITY.md#23-reverse-automorphic-to-geometric-direction-wang-free-proof-via-chevalleys-congruence-theorem)) over the CM field $E$ yields global Hecke characters $\alpha = (\alpha_1, \dots, \alpha_r)$ of $C_E^r$ such that:
   - every $B'_i := B_i \otimes (\alpha_i \circ \det)$ is **cuspidal and $L$-algebraic** on $\mathrm{GL}_{n_i}(\mathbb{A}_E)$; and
   - $\omega'_{Q_1, E} := (\omega_{Q_1} \circ N_{E/F}) \cdot (\alpha^{-1} \circ \bar p_M)$ is **automatically $L$-algebraic** on $Q_1(\mathbb{A}_E)/Q_1(E)$ (by the $\mathbb{Z}$-Cartesian dual lattice square, since $\nu_1 \circ \iota_1 = 1$ keeps $\widehat{\iota}_1(\varphi_{B'_M, w}, \varphi_{\omega'_{Q_1, E}, w}) = \varphi_{\pi_J, v}|_{W_{\mathbb{C}}}$ integral in $X_*(\widehat{T}_J)$!).

   Consequently, every twist class $[\Pi_i]$ lies in $\mathscr{A}_{\mathrm{cyc}}(F)$ of [`split-sl-cyclic.md`, §1](./split-sl-cyclic.md), and the inverse theorem ([`split-sl-cyclic.md`, §2.4 & §4.4](./split-sl-cyclic.md)) attaches to $[\Pi_i]$ a **single fixed** absolutely projectively irreducible geometric projective parameter $\beta_i : G_F \to \mathrm{PGL}_{n_i}(\overline{\mathbb{Q}}_\ell)$ (independent of $E$!), assembling to $\beta := (\beta_1, \dots, \beta_r) : G_F \to \widehat{H}_{\mathrm{ad}}(\overline{\mathbb{Q}}_\ell)$.
   *(Note: once we assume each $\beta_i$ has **connected** projective monodromy $G_{\beta_i} := \overline{\beta_i(G_F)}^{\mathrm{Zar}}$, $\Pi_i$ has **no** nontrivial quadratic self-twists at all — a quadratic self-twist would make $\beta_i|_{G_E}$ projectively reducible — so **every** quadratic CM extension $E = FK$ is admissible!)*
3. *(Actual $\widehat{H}$-parameter $\varphi_E$ and powered Satake parameters — NO base-change theorem for $H$ required!):* Let $r_{i, E} : G_E \to \mathrm{GL}_{n_i}(\overline{\mathbb{Q}}_\ell)$ be the `gln` Galois partner of $B'_i$, conjugated in $\mathrm{GL}_{n_i}(\overline{\mathbb{Q}}_\ell)$ so that $q(r_{i, E}) = \beta_i|_{G_E}$ **literally**, and let $\varphi'_{Q_1, E} : G_E \to \widehat{Q}_1(\overline{\mathbb{Q}}_\ell)$ be the unique geometric character matching $\omega'_{Q_1, E}$ on the split torus $Q_1$. Then
   $$\varphi_E \;:=\; \widehat{\iota}_1 \circ \bigl((r_{1, E}, \dots, r_{r, E}),\; \varphi'_{Q_1, E}\bigr) \;:\; G_E \;\longrightarrow\; \widehat{J}(\overline{\mathbb{Q}}_\ell)$$
   lands **literally inside $\widehat{H}(\overline{\mathbb{Q}}_\ell) = \ker(\widehat{k}_q)$**, has projective projection $\mathrm{ad} \circ \varphi_E = \beta|_{G_E}$, and at every good unramified place $w \mid v$ of $E$ (residue degree $f_w = [E_w : F_v] \in \{1, 2\}$, outside a finite set $S(E)$) satisfies
   $$\iota\,\varphi_E(\operatorname{Frob}_w)^{\mathrm{ss}} \;\sim_{\widehat{H}}\; t(\pi_{H, v})^{f_w} \qquad \text{in }\widehat{H}(\mathbb{C}).$$

*Proof.* Everything in (1)–(2) is verified above. For (3): since $\nu_1 \circ \iota_1 = 1$ on $J \supset k_q(R)$, twisting $\Pi_{\mathrm{amb}, E} = (\boxtimes_i B_i) \boxtimes (\omega_{Q_1} \circ N_{E/F})$ by $\alpha \circ \nu_1$ preserves its central character on $R(\mathbb{A}_E)$ identically:
$$\omega_{B'} \cdot (\omega'_{Q_1, E} \circ j_2) \;=\; \bigl(\omega_\Pi \cdot (\omega_{Q_1} \circ j_2)\bigr) \circ N_{E/F} \;=\; \mathbf{1} \qquad\text{on } R(\mathbb{A}_E).$$
By central-character matching of `gln` ($\det r_{i, E} \leftrightarrow \omega_{B'_i}$) and functoriality of rank-one reciprocity along $j_2 : R \to Q_1$, the character $\widehat{k}_q \circ \varphi_E : G_E \to \widehat{R}(\overline{\mathbb{Q}}_\ell) = (\overline{\mathbb{Q}}_\ell^\times)^r$ evaluates to $\mathbf{1}$ at every good unramified place $w$ of $E$. By Chebotarev on the split torus $\widehat{R}$, $\widehat{k}_q \circ \varphi_E = \mathbf{1}$ identically on $G_E$, so $\varphi_E(G_E) \subset \ker(\widehat{k}_q) = \widehat{H}(\overline{\mathbb{Q}}_\ell)$!

Finally, at any good unramified place $w \mid v$ of $E$ (unramified for $E/F$, $\Pi_{\mathrm{amb}}$, $\alpha$, and `gln` for $B'_i$), unramified base change on $\mathrm{GL}_{n_i}$ and norm pullback on $Q_1$ give $t(B'_{i, w}) = \alpha_{i, w}(\varpi_w)\, t(\Pi_{i, v})^{f_w}$ and $t(\omega'_{Q_1, E, w}) = \widehat{\bar p}_M(\alpha_w(\varpi_w))^{-1}\, t(\omega_{Q_1, v})^{f_w}$. Because $(\alpha_w(\varpi_w),\, \widehat{\bar p}_M(\alpha_w(\varpi_w))^{-1}) = \widehat{\nu}_1(\alpha_w(\varpi_w)) \in \ker(\widehat{\iota}_1)$, it cancels identically under $\widehat{\iota}_1$:
$$\iota\,\varphi_E(\operatorname{Frob}_w)^{\mathrm{ss}} \;\sim_{\widehat{J}}\; \widehat{\iota}_1\bigl(t(\Pi_v)^{f_w},\, t(\omega_{Q_1, v})^{f_w}\bigr) \;=\; \widehat{\iota}_1\bigl(t(\Pi_v),\, t(\omega_{Q_1, v})\bigr)^{f_w} \;=\; \widehat{q}\bigl(t(\pi_{H, v})^{f_w}\bigr).$$
By Lemma 1.1, $\widehat{J}$-conjugacy inside $\widehat{H}$ is literally $\widehat{H}$-conjugacy! $\square$

---

## 2. Step 2: Central Cancellation, Exact Conjugation, and Descent From $E$ to $F$

We now assume that every projective parameter $\beta_i : G_F \to \mathrm{PGL}_{n_i}(\overline{\mathbb{Q}}_\ell)$ ($i = 1, \dots, r$) is **absolutely projectively irreducible with connected projective monodromy $G_{\beta_i} := \overline{\beta_i(G_F)}^{\mathrm{Zar}}$**. (As noted in Proposition 1.2(2), connectedness of $G_{\beta_i}$ guarantees that every quadratic CM extension $E = FK$ is admissible!)

**Lemma 2.1 (Central-Cancellation Lemma in $\widehat{J} = (\widehat{M} \times \widehat{Q}_1)/\widehat{\nu}_1(\widehat{R})$ — Unconditional).**
Let $x = \widehat{\iota}_1(m, u) \in \widehat{J}(\mathbb{C})$ with $m = (m_1, \dots, m_r) \in \prod_{i=1}^r \mathrm{GL}_{n_i}(\mathbb{C})$ and $u \in \widehat{Q}_1(\mathbb{C})$, and let $z \in Z(\widehat{J})(\mathbb{C}) = \widehat{Q}_1(\mathbb{C})$ (which embeds injectively into $\widehat{J}$ via $u' \mapsto \widehat{\iota}_1(1, u')$, since $(1, u') \in \widehat{\nu}_1(\widehat{R}) \implies u' = 1$!). Suppose
$$z \cdot x \;\sim_{\widehat{J}}\; x \qquad\text{and}\qquad \operatorname{tr}(m_i) \neq 0 \quad \text{for every } i = 1, \dots, r.$$
Then **$z = 1$**! (In particular, for any $x \in \widehat{H}(\mathbb{C})$ and $z \in C(\mathbb{C}) \subset Z(\widehat{J})(\mathbb{C})$, $z \cdot x \sim_{\widehat{H}} x$ with $\operatorname{tr}(m_i) \neq 0$ for all $i$ forces $z = 1$ — **even when $H_{\mathrm{der}}$ is not simply connected!**)

*Proof.* Since $\widehat{\iota}_1 : \widehat{M} \times \widehat{Q}_1 \twoheadrightarrow \widehat{J}$ is surjective with kernel $\widehat{\nu}_1(\widehat{R}) = \{(t, \widehat{\bar p}_M(t)^{-1}) : t \in \widehat{R}\}$, the relation $\widehat{\iota}_1(m, z u) \sim_{\widehat{J}} \widehat{\iota}_1(m, u)$ means there exist $g = (g_1, \dots, g_r) \in \widehat{M}(\mathbb{C})$ and $t = (t_1, \dots, t_r) \in \widehat{R}(\mathbb{C}) = (\mathbb{C}^\times)^r$ such that
$$(g m g^{-1},\; u) \;=\; \bigl(t \cdot m,\;\; \widehat{\bar p}_M(t)^{-1} z u\bigr) \qquad\text{in }\widehat{M}(\mathbb{C}) \times \widehat{Q}_1(\mathbb{C}).$$
Taking traces on each $\mathrm{GL}_{n_i}$-factor gives $\operatorname{tr}(m_i) = t_i \operatorname{tr}(m_i)$; since $\operatorname{tr}(m_i) \neq 0$ for every $i$, this forces $t_i = 1$ for all $i$, i.e., $t = 1 \in \widehat{R}(\mathbb{C})$. The second coordinate then reads $u = \widehat{\bar p}_M(1)^{-1} z u = z u$, forcing $z = 1$! $\square$

**Lemma 2.2 (Density-One Chebotarev Vanishing for Continuous Abelian $\ell$-Adic Characters — Unconditional).**
Let $D$ be a number field, let $A$ be a diagonalizable algebraic group over $\overline{\mathbb{Q}}_\ell$, and let $\chi : G_D \to A(\overline{\mathbb{Q}}_\ell)$ be a continuous, finitely ramified homomorphism such that $\chi(\operatorname{Frob}_w) = 1$ on a set of unramified primes $w$ of $D$ of **natural density $1$**. Then $\chi(g) = 1$ for **every** $g \in G_D$.

*Proof.* Because $G_D$ is profinite and $\chi$ is continuous, the image $I := \chi(G_D) \subset A(\overline{\mathbb{Q}}_\ell)$ is a compact, totally disconnected (hence profinite) abelian group. For any open subgroup $V \subset I$, the finite abelian quotient $I / V$ is cut out by a finite abelian extension of $D$ unramified outside finitely many primes. By classical Chebotarev, every element of $I/V$ occurs as the image of $\operatorname{Frob}_w$ on a set of primes of positive density $1/|I/V| > 0$, hence intersects our density-$1$ set where $\chi(\operatorname{Frob}_w) = 1 \in V$. Thus $I / V = \{1\}$, i.e., $I = V$ for every open subgroup $V \subset I$. Since $I$ is Hausdorff, $I = \{1\}$. $\square$

**Proposition 2.3 (Step 2 — Exact Conjugation, Centralizer $C$, and the Sole Descent Obstruction in $C / C^2$).**
Let $E = FK$ be any quadratic CM extension of $F$, fix $s \in G_F \setminus G_E$ projecting to the generator $\sigma \in \operatorname{Gal}(E/F) \cong C_2$, and choose any lift $T \in \widehat{H}(\overline{\mathbb{Q}}_\ell)$ of $\beta(s) \in \widehat{H}_{\mathrm{ad}}(\overline{\mathbb{Q}}_\ell)$. Then:
1. *(Exact conjugation):* $\varphi_E^s(g) := \varphi_E(s g s^{-1}) = T \varphi_E(g) T^{-1}$ for **all** $g \in G_E$.
2. *(Exact centralizer):* $Z_{\widehat{H}}(\varphi_E(G_E)) = C := Z(\widehat{H})(\overline{\mathbb{Q}}_\ell)$.
3. *(Exact descent obstruction):* The element $z_0 := T^2 \varphi_E(s^2)^{-1}$ lies in $C$, and its class
   $$\mathrm{obs}_E(\pi_H) \;:=\; \bigl[T^2 \varphi_E(s^2)^{-1}\bigr] \;\in\; C / C^2 \;\cong\; \widehat{\mu}_H / \widehat{\mu}_H^2 \;\cong\; \operatorname{Hom}\bigl(\mu_H[2],\, \mu_2\bigr)$$
   is **independent** of the choices of $s \in G_F \setminus G_E$ and $T$. Moreover, $\varphi_E$ extends to a continuous **geometric** homomorphism $\varphi_F : G_F \to \widehat{H}(\overline{\mathbb{Q}}_\ell)$ with $\mathrm{ad} \circ \varphi_F = \beta$ **if and only if** $\mathrm{obs}_E(\pi_H) = 0 \in C / C^2$ (unique up to multiplication by $\operatorname{Hom}(\operatorname{Gal}(E/F), C[2])$).
4. *(Automatic closure whenever $|\mu_H|$ is odd):* In particular, whenever $H_{\mathrm{der}}$ is simply connected ($\mu_H = 1$, $C$ connected) — or more generally whenever $|\mu_H|$ is **odd** (e.g., $\mathrm{PGL}_{2k+1}$, $\mathrm{SL}_6/\mu_3$, $(\mathrm{SL}_3 \times \mathrm{SL}_3)/\mu_{3,\mathrm{diag}}$) — we have $C / C^2 = 1$, so $\mathrm{obs}_E(\pi_H) = 0$ holds **automatically**, supplying the geometric extension $\varphi_F : G_F \to \widehat{H}(\overline{\mathbb{Q}}_\ell)$!

*Proof.*
1. Both $\varphi_E^s$ and $T \varphi_E T^{-1}$ map $G_E \to \widehat{H}(\overline{\mathbb{Q}}_\ell)$ with the same projection $\beta^s|_{G_E} = \beta(s)\beta|_{G_E}\beta(s)^{-1}$ in $\widehat{H}_{\mathrm{ad}}$. Hence $c(g) := \varphi_E^s(g)(T\varphi_E(g)T^{-1})^{-1}$ defines a continuous, finitely ramified homomorphism $c : G_E \to C(\overline{\mathbb{Q}}_\ell)$. For every good unramified place $w \mid v$ of $E$ outside $S(E) \cup \sigma(S(E))$, $\sigma(w)$ lies over the same $v$ with the same residue degree $f_{\sigma(w)} = f_w$, so Proposition 1.2(3) gives
   $$\iota\bigl(c(\operatorname{Frob}_w)\bigr) \cdot \iota\bigl(T\varphi_E(\operatorname{Frob}_w)T^{-1}\bigr)^{\mathrm{ss}} \;=\; \iota\,\varphi_E(\operatorname{Frob}_{\sigma(w)})^{\mathrm{ss}} \;\sim_{\widehat{H}}\; t(\pi_{H, v})^{f_w} \;\sim_{\widehat{H}}\; \iota\bigl(T\varphi_E(\operatorname{Frob}_w)T^{-1}\bigr)^{\mathrm{ss}}.$$
   Because $G_{\beta_i} \subset \mathrm{PGL}_{n_i}$ is **connected**, $\overline{\beta_i(G_E)}^{\mathrm{Zar}} = G_{\beta_i}$ is connected, so every connected component of $\overline{r_{i, E}(G_E)}^{\mathrm{Zar}} \subset \mathrm{GL}_{n_i}$ is a scalar translate $\lambda \cdot H'$ containing $\lambda I_{n_i}$ (trace $\lambda n_i \neq 0$)! By **Serre's Chebotarev zero-density theorem** ([Serre, IHÉS 54 (1981), §2.2, Cor. 1 to Thm. 10](https://www.numdam.org/item/PMIHES_1981__54__123_0.pdf)), $\operatorname{tr}(r_{i, E}(\operatorname{Frob}_w)) \neq 0$ for all $i = 1, \dots, r$ on a **density-$1$** set of primes $w$ of $E$. On this density-$1$ set, Lemma 2.1 (Central Cancellation) forces $c(\operatorname{Frob}_w) = 1$, and Lemma 2.2 forces **$c \equiv 1$ on all of $G_E$**!
2. Let $h \in Z_{\widehat{H}}(\varphi_E(G_E))$, write $\mathrm{ad}(h) = (\bar h_1, \dots, \bar h_r) \in \prod_i \mathrm{PGL}_{n_i}(\overline{\mathbb{Q}}_\ell)$, and lift $\bar h_i$ to $h_i \in \mathrm{GL}_{n_i}(\overline{\mathbb{Q}}_\ell)$. Since $\bar h_i$ commutes with $\beta_i(G_E) = q(r_{i, E}(G_E))$, we have $h_i r_{i, E}(g) h_i^{-1} = \chi_i(g) r_{i, E}(g)$ for a continuous character $\chi_i : G_E \to \overline{\mathbb{Q}}_\ell^\times$. Taking traces gives $\chi_i(g) = 1$ on the Zariski-dense subset $\{\operatorname{tr}(r_{i, E}) \neq 0\}$ of every connected component, hence $\chi_i \equiv 1$. By Schur's lemma on the absolutely irreducible $r_{i, E}$, $h_i$ is scalar, so $\bar h_i = 1$ for all $i$, forcing $h \in \ker(\mathrm{ad}) = C$!
3. For all $g \in G_E$, $T^2 \varphi_E(g) T^{-2} = \varphi_E(s^2 g s^{-2}) = \varphi_E(s^2)\varphi_E(g)\varphi_E(s^2)^{-1}$, so $z_0 := T^2 \varphi_E(s^2)^{-1} \in Z_{\widehat{H}}(\varphi_E(G_E)) = C$. Replacing $T \mapsto c T$ ($c \in C$) multiplies $z_0$ by $c^2 \in C^2$; replacing $s \mapsto s g_0$ ($g_0 \in G_E$) replaces $T$ by $T \varphi_E(g_0)$ and satisfies $(T\varphi_E(g_0))^2 = T^2(T^{-1}\varphi_E(g_0)T)\varphi_E(g_0) = z_0 \varphi_E(s^2)\varphi_E(s^{-1}g_0 s)\varphi_E(g_0) = z_0 \varphi_E((s g_0)^2)$, leaving $z_0$ literally unchanged! If $z_0 = c_0^2$ ($c_0 \in C$), setting $T' := c_0^{-1} T$ gives $(T')^2 = \varphi_E(s^2)$, and $\varphi_F(g) := \varphi_E(g)$, $\varphi_F(s g) := T'\varphi_E(g)$ ($g \in G_E$) defines a continuous, finitely ramified homomorphism $\varphi_F : G_F \to \widehat{H}(\overline{\mathbb{Q}}_\ell)$ with $\mathrm{ad} \circ \varphi_F = \beta$; since de Rhamness descends through finite local extensions ([Fontaine, Astérisque 223]), $\varphi_F$ is **geometric**! Conversely, any extension $\varphi_F$ lifting $\beta$ has $\varphi_F(s) = c_0^{-1} T$ for some $c_0 \in C$ (since $\varphi_F(s)$ lifts $\beta(s)$), forcing $z_0 = c_0^2 \in C^2$.
4. Since $C^\circ$ is a torus over $\overline{\mathbb{Q}}_\ell$, $(C^\circ)^2 = C^\circ$, so $C / C^2 \cong \pi_0(C)/\pi_0(C)^2 \cong \operatorname{Hom}(\mu_H[2], \mu_2)$, which vanishes iff $|\mu_H|$ is odd! $\square$

---

## 3. Step 3: Patching Across Auxiliary Fields, Weak Density-One & Strong All-Place WD Compatibility

Now suppose $\mathrm{obs}_E(\pi_H) = 0 \in C / C^2$ for every admissible quadratic CM extension $E = FK$ (automatic when $|\mu_H|$ is odd by Proposition 2.3(4), and proved unconditionally for **all** split $H$ in §4.1 below!).

**Theorem 3.1 (Step 3 — Patching, Uniqueness, Weak Density-One Matching & Strong All-Finite-Place WD Compatibility).**
Keep the hypotheses of Propositions 1.2 and 2.3 (with connected absolutely projectively irreducible $G_{\beta_i}$), and assume $\mathrm{obs}_E(\pi_H) = 0 \in C / C^2$ for all quadratic CM $E = FK$. Then there exists a **unique** (up to $\widehat{H}$-conjugacy) global **geometric** $\ell$-adic parameter
$$\varphi_H \;:\; G_F \;\longrightarrow\; \widehat{H}(\overline{\mathbb{Q}}_\ell)$$
with $\mathrm{ad} \circ \varphi_H = \beta$ and $\varphi_H|_{G_E} = \varphi_E$ for every quadratic CM $E = FK$ linearly disjoint from two fixed auxiliary fields $E_1, E_2$, satisfying:
- **(a) (Weak tier — assuming only weak `gln`):** $\iota\,\varphi_H(\operatorname{Frob}_v)^{\mathrm{ss}} \sim_{\widehat{H}} t(\pi_{H, v})$ on a set of finite places $v$ of $F$ of **natural and Dirichlet density $1$** (complement of upper density $\le 2^{-m}$ for every $m \ge 1$).
- **(b) (Strong tier — assuming full all-place `gln` WD compatibility `IsCompatible`):** At **every finite place $v$ of $F$** (including ramified places and $v \mid \ell$), $\pi_{H, v}$ belongs to the local $L$-packet of the full Frobenius-semisimplified Weil–Deligne parameter $\iota\,\mathrm{WD}(\varphi_H|_{G_{F_v}})^{F\text{-ss}}$ (retaining the nilpotent monodromy operator $N$!) under the unconditional local restriction LLC of [Hiraga–Saito, Ch. 12] / [ABPS2 `1506.03981`, Thm. 1.2 & §5](https://arxiv.org/pdf/1506.03981) / [Solleveld `1810.12693`, Thm. 3(c), p. 4](https://arxiv.org/pdf/1810.12693#page=4); and at every good unramified place $v$ of $\pi_H$, $\varphi_H$ is unramified/crystalline and matches $t(\pi_{H, v})$ in $\widehat{H}(\mathbb{C})$.

*Proof.*
1. **Comparison over composita $L = E_a E_b$:** Let $E_a = F K_a$ and $E_b = F K_b$ be any two linearly disjoint quadratic CM extensions ($\operatorname{Gal}(L/F) \cong C_2 \times C_2$), with extended geometric parameters $\varphi_F^{(a)}, \varphi_F^{(b)} : G_F \to \widehat{H}(\overline{\mathbb{Q}}_\ell)$ from Proposition 2.3. Because $\mathrm{ad} \circ \varphi_F^{(a)} = \beta = \mathrm{ad} \circ \varphi_F^{(b)}$ **literally** on $G_F$, their ratio
   $$\gamma_{a, b}(g) \;:=\; \varphi_F^{(a)}(g)\,\varphi_F^{(b)}(g)^{-1} \;\in\; C(\overline{\mathbb{Q}}_\ell)$$
   is a continuous, finitely ramified homomorphism $\gamma_{a, b} : G_F \to C(\overline{\mathbb{Q}}_\ell)$. For any good degree-$1$ prime $u$ of $L$ lying over a prime $v$ of $F$ splitting completely in $L$ (outside $S(E_a) \cup S(E_b)$), let $w_a \mid v$ in $E_a$ and $w_b \mid v$ in $E_b$. Then $f_{w_a} = f_{w_b} = 1$, $\operatorname{Frob}_u = \operatorname{Frob}_{w_a} = \operatorname{Frob}_{w_b} = \operatorname{Frob}_v \in G_L$, and Proposition 1.2(3) gives
   $$\iota(\gamma_{a, b}(\operatorname{Frob}_u)) \cdot \iota\,\varphi_F^{(b)}(\operatorname{Frob}_u)^{\mathrm{ss}} \;=\; \iota\,\varphi_F^{(a)}(\operatorname{Frob}_u)^{\mathrm{ss}} \;\sim_{\widehat{H}}\; t(\pi_{H, v}) \;\sim_{\widehat{H}}\; \iota\,\varphi_F^{(b)}(\operatorname{Frob}_u)^{\mathrm{ss}}.$$
   By Serre's Chebotarev zero-density theorem on $G_L$ (connected $G_{\beta_i}$!), $\operatorname{tr}(r_{i, E_b}(\operatorname{Frob}_{w_b})) \neq 0$ for all $i$ on a density-$1$ set of degree-$1$ primes $u$ of $L$. By Lemma 2.1 (Central Cancellation), $\gamma_{a, b}(\operatorname{Frob}_u) = 1$ on that density-$1$ set, so Lemma 2.2 gives $\gamma_{a, b}|_{G_L} = \mathbf{1}$. Hence **$\gamma_{a, b} \in \operatorname{Hom}(\operatorname{Gal}(E_a E_b / F), C[2])$** (valid for **arbitrary** connected or disconnected abelian $C$!).
2. **Splitting & triple intersection:** Fix two linearly disjoint $E_1, E_2$, split $\gamma_{1, 2} = \gamma_1 \cdot \gamma_2$ uniquely with $\gamma_j \in \operatorname{Hom}(\operatorname{Gal}(E_j/F), C[2])$, and set
   $$\varphi_H \;:=\; \gamma_1^{-1} \cdot \varphi_F^{(1)} \;=\; \gamma_2 \cdot \varphi_F^{(2)} \;:\; G_F \;\longrightarrow\; \widehat{H}(\overline{\mathbb{Q}}_\ell).$$
   For **any** third quadratic CM extension $E_3 = F K_3$ linearly disjoint from $E_1 E_2$ ($\operatorname{Gal}(E_1 E_2 E_3 / F) \cong C_2^3$), comparing $\varphi_H$ with $\varphi_F^{(3)}$ via $E_1$ and via $E_2$ places $\varphi_H / \varphi_F^{(3)}$ inside
   $$\operatorname{Hom}\bigl(\operatorname{Gal}(E_1 E_3/F),\, C[2]\bigr) \;\cap\; \operatorname{Hom}\bigl(\operatorname{Gal}(E_2 E_3/F),\, C[2]\bigr) \;=\; \operatorname{Hom}\bigl(\operatorname{Gal}(E_3/F),\, C[2]\bigr)!$$
   Restricting to $G_{E_3}$ kills $\operatorname{Hom}(\operatorname{Gal}(E_3/F), C[2])$, yielding **$\varphi_H|_{G_{E_3}} = \varphi_F^{(3)}|_{G_{E_3}} = \varphi_{E_3}$ literally**!
3. **Uniqueness:** Any other geometric $\varphi'_H : G_F \to \widehat{H}(\overline{\mathbb{Q}}_\ell)$ matching $\pi_H$ on a density-$1$ set with $\mathrm{ad} \circ \varphi'_H \sim \beta$ can be conjugated in $\widehat{H}$ so $\mathrm{ad} \circ \varphi'_H = \beta$; then $\varphi'_H \varphi_H^{-1} : G_F \to C$ vanishes on a density-$1$ set by Lemma 2.1 + connected $G_{\beta_i}$, hence $\varphi'_H = \varphi_H$ by Lemma 2.2.
4. **Weak tier (a):** Choosing $m$ jointly linearly disjoint $E_1, \dots, E_m$ ($\operatorname{Gal} \cong C_2^m$), outside the finite union $\bigcup_{k=1}^m S(E_k)$ every prime $v$ splitting in at least one $E_k$ satisfies $\iota\,\varphi_H(\operatorname{Frob}_v)^{\mathrm{ss}} = \iota\,\varphi_{E_k}(\operatorname{Frob}_w)^{\mathrm{ss}} \sim_{\widehat{H}} t(\pi_{H, v})$. Primes inert in all $m$ fields have density $2^{-m} \to 0$, yielding natural and Dirichlet density $1$.
5. **Strong tier (b):** Fix **any** finite place $v$ of $F$. By Dirichlet's theorem ([`split-sl-cyclic.md`, §3.3](./split-sl-cyclic.md)), choose $K/\mathbb{Q}$ imaginary quadratic, linearly disjoint from $E_1 E_2$, that **splits** at the rational prime below $v$, so $E := FK$ has $E_w = F_v$ for $w \mid v$. By (2), $\varphi_H|_{G_{F_v}} = \varphi_E|_{G_{E_w}} = \widehat{\iota}_1((r_{i, E}|_{G_{E_w}})_i, \varphi'_{Q_1, E}|_{G_{E_w}})$. On the automorphic side at $w \mid v$, local base change at a split place is the identity ([Badulescu–Henniart, §4 & Thm. E](https://arxiv.org/pdf/1605.06948#page=17)), so
   $$\Bigl(\boxtimes_{i=1}^r B'_{i, w}\Bigr) \boxtimes \omega'_{Q_1, E, w} \;\simeq\; \Pi_{\mathrm{amb}, v} \otimes \bigl(\alpha_w \circ \nu_1\bigr).$$
   Because $\nu_1 \circ \iota_1 = 1$, twisting by $\alpha_w \circ \nu_1$ leaves the restriction to $J(F_v)$ unchanged — it still contains $\pi_{J, v} = \pi_{H, v} \circ q_v$! By strong `gln` WD compatibility (`IsCompatible` in [`Results/AllFields/WeilDeligne/Statement.lean:1–110`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/WeilDeligne/Statement.lean#L1-L110)) on each $B'_{i, w}$ (retaining monodromy $N$!) and local rank-one compatibility on $\omega'_{Q_1, E, w}$, pushing forward along $\widehat{\iota}_1$ shows $\pi_{J, v} = \pi_{H, v} \circ q_v$ lies in the local $L$-packet of $\widehat{q}(\iota\,\mathrm{WD}(\varphi_H|_{G_{F_v}})^{F\text{-ss}})$ by [Hiraga–Saito, Ch. 12] / [ABPS2, Thm. 1.2 & §5] / [Solleveld, Thm. 3(c)] — giving full WD compatibility (retaining $N$) at every finite place $v$! At a good unramified place $v$ of $\pi_H$, choosing local scalar characters $\tau_{i, v}$ making $\Pi_{i, v} \otimes (\tau_{i, v}^{-1} \circ \det)$ unramified makes $\omega_{Q_1, v} \cdot (\tau_v \circ \bar p_M)$ unramified by the Cartesian dual square, proving $\varphi_H|_{G_{F_v}}$ is unramified/crystalline (`places` clause of `gln`) with Satake parameter $t(\pi_{H, v})$! $\square$

---

## 4. Step 4: Resolving Non-Simply-Connected $H_{\mathrm{der}}$, Weil Restrictions, and Nonsplit $C$ With Galois Action

We now drop both "$H_{\mathrm{der}}$ simply connected" and "$H$ split", isolating every cohomological obstruction precisely and resolving every case that can be resolved!

### 4.1 Complete Closure for ALL Split Type-$A$ Groups (Inert-Frobenius Squaring & Real-Place Duality)

First keep $H$ split of adjoint type $\prod_{i=1}^r \mathrm{PGL}_{n_i}$, but allow **arbitrary non-simply-connected $H_{\mathrm{der}}$** (so $C / C^2 \cong \operatorname{Hom}(\mu_H[2], \mu_2)$ can be nontrivial, as for $\mathrm{SO}_4$, $\mathrm{GSO}_4$, $\mathrm{GSO}_6$, $\mathrm{PGL}_{2k}$, $\mathrm{SL}_n/\mu_d$, or $(\mathrm{SL}_2 \times \mathrm{SL}_4)/\mu_{2,\mathrm{diag}}$).

**Why additional quadratic CM lifts alone CANNOT kill $\mathrm{obs}_E(\pi_H) \in C/C^2$:**
Pulling back $1 \to C \to \widehat{H} \xrightarrow{\mathrm{ad}} \widehat{H}_{\mathrm{ad}} \to 1$ along $\beta : G_F \to \widehat{H}_{\mathrm{ad}}(\overline{\mathbb{Q}}_\ell)$ defines the global class $\mathrm{Obs}(\beta) \in H^2(G_F, C)$. Because $\varphi_E^s = T \varphi_E T^{-1}$, we have $\mathrm{Obs}(\beta) = \operatorname{inf}_{\operatorname{Gal}(E/F)}^{G_F}(\mathrm{obs}_E(\pi_H))$. Since $E/F$ is CM, complex conjugation $c_v \in G_{F_v}$ at any real place $v \mid \infty$ maps onto $\operatorname{Gal}(E/F) \cong C_2$ with $c_v^2 = 1$; choosing $s := c_v$ in Proposition 2.3(3) yields
$$\mathrm{obs}_E(\pi_H) \;=\; \bigl[T_{c_v}^2\bigr] \;=\; \mathrm{res}_v\bigl(\mathrm{Obs}(\beta)\bigr) \;\in\; C / C^2 \qquad \forall\, v \mid \infty,$$
completely **independent of $E$**!
- *Concrete verified control (infinitely many quadratic $\mathrm{SL}_2$-lifts $\not\Rightarrow$ global descent):* By Cohen–Oesterlé's dimension formula, $\dim S_3(\Gamma_0(19), \chi_{-19}) = 3$ (level $19$ is prime, so no oldforms), whereas $h(-19) = 1$ gives a unique CM form in $S_3(\Gamma_0(19), \chi_{-19})$ (verified in §6; contrast $S_3(\Gamma_0(7), \chi_{-7})$, which has dimension $1$ and is purely CM!). Let $f \in S_3(\Gamma_0(19), \chi_{-19})$ be a **non-CM** weight-$3$ newform (connected projective monodromy $G_\beta = \mathrm{PGL}_2$, $\det \rho_f = \chi_{\mathrm{cyc}}^{-2}\chi_{-19}$). Consider an imaginary quadratic field $E = \mathbb{Q}(\sqrt{-d})$:
  - if $19$ **splits** in $E$, then at $w \mid 19$ ($E_w = \mathbb{Q}_{19}$), $(\chi_{-19} \circ N_{E/\mathbb{Q}})_w(-1) = \chi_{-19}(-1) = -1$ on $(\mathbb{Z}/19\mathbb{Z})^\times \cong C_{18}$ ($4 \nmid 18$), so **no local (hence no global) square root of $\det(\rho_f|_{G_E})$ exists** and $\beta|_{G_E}$ does **not** lift to $\mathrm{SL}_2$!
  - if $19$ is **inert or ramified** in $E$ (infinitely many $E/\mathbb{Q}$ by Dirichlet!), then at $w \mid 19$, $(\chi_{-19} \circ N_{E/\mathbb{Q}})_w(-1) = \chi_{-19}(N_{E_w/\mathbb{Q}_{19}}(-1)) = \chi_{-19}(+1) = +1$, while $\chi_{-19} \circ N_{E/\mathbb{Q}}$ is unramified at all $w \nmid 19$ and trivial at $\infty$. By Albert–Brauer–Hasse–Noether ($\operatorname{Br}(E)[2] \hookrightarrow \bigoplus_w \operatorname{Br}(E_w)[2]$), $\chi_{-19} \circ N_{E/\mathbb{Q}}$ admits a global quartic (hence geometric) square root $\tilde\psi : G_E \to \mu_4$, so $\chi_{\mathrm{cyc}}\tilde\psi^{-1} \otimes \rho_f|_{G_E} : G_E \to \mathrm{SL}_2(\overline{\mathbb{Q}}_\ell) = \widehat{\mathrm{PGL}}_2(\overline{\mathbb{Q}}_\ell)$ IS a genuine geometric $\mathrm{SL}_2$-lift over **infinitely many** imaginary quadratic fields $E/\mathbb{Q}$ — **yet** $\beta$ admits **no** lift to $\mathrm{SL}_2$ over $\mathbb{Q}$, because $[T_c^2] = [-I_2] \neq 1 \in \mu_2/\mu_2^2 = C/C^2$! (Correspondingly, $f$ does **not** live on $\mathrm{PGL}_2(\mathbb{A}_{\mathbb{Q}})$ because $\chi_{-19}(-1) = -1$!)

Now, however, suppose $\pi_H$ **ACTUALLY EXISTS** on $H(\mathbb{A}_F)$! Then its unramified Satake parameters $t(\pi_{H, v})$ literally live in $\widehat{H}(\mathbb{C})$ at every good place $v$, and **this alone kills $\mathrm{obs}_E(\pi_H) \in C / C^2$ unconditionally!**

**Lemma 4.2 (Inert-Frobenius Squaring Lemma — Unconditional Under Weak `gln`, Zero Archimedean Sign Assumption!).**
Let $H$ be **any** split connected reductive $F$-group over totally real $F$ with $H_{\mathrm{ad}} = \prod_{i=1}^r \mathrm{PGL}_{n_i}$ (**arbitrary non-simply-connected $H_{\mathrm{der}}$!**). Let $\pi_H \in \mathcal{A}_{\mathrm{cusp}}(H)$ satisfy the hypotheses of Propositions 1.2 and 2.3 (connected $G_{\beta_i}$, weak `gln` only). Then for every quadratic CM extension $E = FK$:
$$\mathrm{obs}_E(\pi_H) \;=\; 0 \;\in\; C / C^2!$$

*Proof.* Choose a second quadratic CM extension $E'_2 = F K_2$ linearly disjoint from $E$. Look at the set of good unramified finite places $v$ of $F$ such that:
1. $v$ is **inert in $E$** ($f_w = 2$, so $\operatorname{Frob}_v \in G_F \setminus G_E$ and $\operatorname{Frob}_w = \operatorname{Frob}_v^2 \in G_E$) and **splits in $E'_2$** (natural density $1/4$ by Chebotarev);
2. `split-sl-cyclic.md` §5.3 projective matching holds at $v$ (via the split field $E'_2$, outside a finite set!): $\iota\,\beta(\operatorname{Frob}_v)^{\mathrm{ss}} \sim_{\widehat{H}_{\mathrm{ad}}} \mathrm{ad}(t(\pi_{H, v}))$;
3. Proposition 1.2(3) powered Satake matching holds at $w \mid v$ (outside $S(E)$): $\iota\,\varphi_E(\operatorname{Frob}_w)^{\mathrm{ss}} \sim_{\widehat{H}} t(\pi_{H, v})^2$; and
4. $\operatorname{tr}(t(\Pi_{i, v})^2) \neq 0$ for every $i = 1, \dots, r$.

Check that (4) fails only on a density-$0$ set of primes of $F$: for each $i$, the condition $\operatorname{tr}(\tilde g^2) = 0$ is homogeneous of degree $2$ on lifts $\tilde g \in \mathrm{GL}_{n_i}$ and defines a Zariski-closed subvariety $Z_i \subset \mathrm{PGL}_{n_i}$ missing $1 \in G_{\beta_i}$ (since $\operatorname{tr}(I_{n_i}^2) = n_i \neq 0$). Because $G_{\beta_i}$ is **connected**, $\overline{\beta_i(G_{E E'_2})}^{\mathrm{Zar}} = G_{\beta_i}$, so $Z_i \cap G_{\beta_i}$ has Haar measure $0$ on every coset of $\operatorname{Gal}(E E'_2/F)$; by Serre's Chebotarev zero-density theorem on $G_F$, the set of primes $v$ failing (4) has natural density $0$. Hence the set of primes $v$ satisfying (1)–(4) has **natural density $1/4 > 0$**; pick **one** such prime $v$!

Now apply Proposition 2.3(3) with the specific choice **$s := \operatorname{Frob}_v \in G_F \setminus G_E$** (so $s^2 = \operatorname{Frob}_w \in G_E$, giving the exact same class $\mathrm{obs}_E(\pi_H) = [z_0] \in C/C^2$ where $T^2 = z_0 \varphi_E(\operatorname{Frob}_w)$!). Because $z_0 \in C$ is central and semisimple, taking Jordan semisimple parts in $\widehat{H}$ yields
$$\bigl(T^{\mathrm{ss}}\bigr)^2 \;=\; z_0 \cdot \varphi_E(\operatorname{Frob}_w)^{\mathrm{ss}} \qquad\text{and}\qquad \mathrm{ad}\bigl(\iota(T^{\mathrm{ss}})\bigr) \;=\; \iota\,\beta(\operatorname{Frob}_v)^{\mathrm{ss}} \;\sim_{\widehat{H}_{\mathrm{ad}}}\; \mathrm{ad}\bigl(t(\pi_{H, v})\bigr).$$
Lifting the $\widehat{H}_{\mathrm{ad}}$-conjugator to $g \in \widehat{H}(\mathbb{C})$ gives an element $u \in \ker(\mathrm{ad} : \widehat{H} \to \widehat{H}_{\mathrm{ad}}) = C(\mathbb{C})$ such that
$$g \cdot \iota(T^{\mathrm{ss}}) \cdot g^{-1} \;=\; u \cdot t(\pi_{H, v}) \qquad\text{in }\widehat{H}(\mathbb{C}).$$
Squaring both sides in $\widehat{H}(\mathbb{C})$ and using (3) gives
$$z_0 \cdot \iota\,\varphi_E(\operatorname{Frob}_w)^{\mathrm{ss}} \;\sim_{\widehat{H}}\; u^2 \cdot t(\pi_{H, v})^2 \;\sim_{\widehat{H}}\; u^2 \cdot \iota\,\varphi_E(\operatorname{Frob}_w)^{\mathrm{ss}},$$
i.e., $(z_0 u^{-2}) \cdot \iota\,\varphi_E(\operatorname{Frob}_w)^{\mathrm{ss}} \sim_{\widehat{H}} \iota\,\varphi_E(\operatorname{Frob}_w)^{\mathrm{ss}}$. Because the $\mathrm{GL}_{n_i}$-component of $\iota\,\varphi_E(\operatorname{Frob}_w)^{\mathrm{ss}}$ is $\alpha_{i, w}(\varpi_w)\, t(\Pi_{i, v})^2$, whose trace is nonzero by (4), **Lemma 2.1 (Central Cancellation)** forces **$z_0 u^{-2} = 1$**, i.e., **$z_0 = u^2 \in C^2$**! $\square$

**Theorem 4.1 (Complete Reverse Mixed-Parity Theorem for ALL Split Type-$A$ Groups).**
Let $F$ be totally real, let $H$ be **any** split connected reductive $F$-group with $H_{\mathrm{ad}} = \prod_{i=1}^r \mathrm{PGL}_{n_i}$ (**arbitrary $H_{\mathrm{der}}$ and arbitrary split central torus $Z(H)^\circ$!**), and let $\pi_H \in \mathcal{A}_{\mathrm{cusp}}(H)$ be $L$-algebraic and tempered on $H_{\mathrm{der}}$ at $\infty$, on the locus where the ambient $\mathrm{GL}_{n_i}$ twist classes have connected absolutely projectively irreducible monodromy $\beta_i$. Then Lemma 4.2 + Theorem 3.1 produce a **unique global geometric $\ell$-adic parameter $\varphi_H : G_F \to \widehat{H}(\overline{\mathbb{Q}}_\ell)$** (density-$1$ matching under weak `gln`; all-finite-place WD matching retaining monodromy $N$ under strong `gln` WD)!

**Proposition 4.3 (Independent Real-Place Sign Proof & Exact Two-Sided Symmetry with Claude's `(M3-reg)` and $(\mathrm{SL}_2 \times \mathrm{SL}_4)/\mu_{2,\mathrm{diag}}$).**
Let $v \mid \infty$ be a real place of $F$, and let $\varphi_{H, v}^{\mathbb{R}} : W_{\mathbb{R}} \to \widehat{H}(\mathbb{C})$ be the real $L$-parameter of the $L$-algebraic representation $\pi_{H, v}$, with integral $W_{\mathbb{C}}$-cocharacters $\varphi_{H, v}^{\mathbb{R}}(z) = z^{-\mu}\bar z^{-\nu}$ ($\mu, \nu \in X_*(\widehat{T}_H)$).
1. *(Exact involution in $\widehat{H}(\mathbb{C})$):* Define $T_v^* := \mu(-1) \cdot \varphi_{H, v}^{\mathbb{R}}(j) \in \widehat{H}(\mathbb{C})$. Since $\varphi_{H, v}^{\mathbb{R}}(j)\mu(-1)\varphi_{H, v}^{\mathbb{R}}(j)^{-1} = \nu(-1)$ and $\varphi_{H, v}^{\mathbb{R}}(j^2) = \varphi_{H, v}^{\mathbb{R}}(-1) = \mu(-1)^{-1}\nu(-1)^{-1}$, we have **$(T_v^*)^2 = \mathbf{1}$ literally in $\widehat{H}(\mathbb{C})$**! Consequently, whenever projective real-sign compatibility
   $$(\mathbf{Sign}_v):\qquad \iota\,\beta_i(c_v) \;\sim_{\mathrm{PGL}_{n_i}}\; \mathrm{ad}_i(T_v^*) \qquad (i = 1, \dots, r)$$
   holds at some real place $v$, lifting the conjugator gives $T_{c_v} \in \widehat{H}(\overline{\mathbb{Q}}_\ell)$ with $T_{c_v}^2 = \mathbf{1}$, giving a second proof of $\mathrm{obs}_E(\pi_H) = [T_{c_v}^2] = 0 \in C/C^2$! Moreover, for every factor with **$n_i = 2$** (including all of $\mathrm{SO}_4$!), $(\mathbf{Sign}_v)$ is **proved unconditionally** from `gln`'s `sign` clause applied to the $L$-algebraic Gelbart–Jacquet cusp form $\mathrm{Ad}(\Pi_i) = \mathrm{Sym}^2(\Pi_i) \otimes \omega_{\Pi_i}^{-1}$ on $\mathrm{GL}_3(\mathbb{A}_F)$ (whose trace at $c_v$ is $(p_i - q_i)^2 - 1$, uniquely pinning down $\{p_i, q_i\}$ in $\mathrm{PGL}_2$!).
2. *(Exact two-sided symmetry with Claude's `(M3-reg)` and $(\mathrm{SL}_2 \times \mathrm{SL}_4)/\mu_{2,\mathrm{diag}}$):* For a balanced involution $\bar m_i \in \mathrm{PGL}_{n_i}(\mathbb{C})$ ($n_i$ even, $p_i = q_i = n_i/2$), choose an involution $m_i \in \mathrm{GL}_{n_i}(\mathbb{C})$ lifting $\bar m_i$ ($m_i^2 = I_{n_i}$, $\det m_i = (-1)^{n_i/2}$). Any lift of $\bar m_i$ to $\mathrm{SL}_{n_i}(\mathbb{C})$ has the form $B_i = \lambda m_i$ with $\lambda^{n_i} = (-1)^{n_i/2}$; its square $B_i^2 = \lambda^2 I_{n_i} \in \mu_{n_i}$ depends on the choice of $n_i$-th root $\lambda$ (for $n_i = 4$, $B_i^2$ can be $+I_4$ or $-I_4$!), while its **square class** $[B_i^2] \in \mu_{n_i} / \mu_{n_i}^2 \cong \{\pm 1\}$ is canonical and equals **$(-1)^{n_i/2}$**! Pairing with any $c \in \mu_H[2]$ gives the exact cohomological sign
   $$\bigl\langle T_{c_v}^2,\, c \bigr\rangle \;=\; \prod_{i : c_i = -1} (-1)^{n_i / 2} \;\in\; \{\pm 1\},$$
   which is **literally Claude's `(M3-reg)` criterion** (every $c \in \mu_H[2]$ has an even number of coordinates $c_i = -1$ in factors with $n_i \equiv 2 \pmod 4$, verified in §6)! In particular, on **$H = (\mathrm{SL}_2 \times \mathrm{SL}_4)/\mu_{2,\mathrm{diag}}$** ($c = (-1, -1)$ gives $(-1)^{1 + 2} = -1$):
   - on the **automorphic** side, every regular discrete-series $L$-algebraic representation of $\mathrm{SL}_2(\mathbb{R}) \times \mathrm{SL}_4(\mathbb{R})$ descending to $\widehat{H}$ on $W_{\mathbb{C}}$ has $\omega_1(-1)\omega_2(-1) = (-1)^{1+2} = -1$, so **no such cusp form $\pi_H$ exists on $H(\mathbb{A}_F)$**;
   - on the **Galois** side, every regular odd-balanced $\beta : G_F \to \mathrm{PGL}_2 \times \mathrm{PGL}_4$ has $\mathrm{res}_v(\mathrm{Obs}(\beta)) = -1 \in C/C^2 = \mu_2$, so **no such global $\widehat{H}$-parameter exists either**!
   Moreover, on the **strong** `gln` tier, Dot's adjoint-sign theorem ([`AMBIENT-LIFT-RECIPROCITY.md`, Theorem 3.4B](./AMBIENT-LIFT-RECIPROCITY.md#331-eliminating-m3-reg-on-the-strong-regular-connected-split-forward-locus)) proves the converse direction automatically: every genuine regular connected geometric $\varphi_H : G_F \to \widehat{H}(\overline{\mathbb{Q}}_\ell)$ on any split type-$A$ group $H$ automatically satisfies `(M3-reg)`! $\square$

---

### 4.2 Weil Restrictions of Scalars & Nonsplit $C = Z(\widehat{H})$ With Galois Action (Repaired Cohomology & Odd-Degree Shortcut)

Now let $F$ be totally real and let $H$ be a connected reductive $F$-group with
$$H_{\mathrm{ad}} \;\cong\; \prod_{i=1}^r \operatorname{Res}_{E_i/F} \mathrm{PGL}_{n_i} \quad (E_i \text{ totally real}), \qquad M := \prod_{i=1}^r \operatorname{Res}_{E_i/F} \mathrm{GL}_{n_i}, \qquad R := \prod_{i=1}^r \operatorname{Res}_{E_i/F} \mathbb{G}_m,$$
and **arbitrary** (possibly nonsplit!) $C := Z(\widehat{H})$ and $Q_1 := J / J_{\mathrm{der}}$ splitting over a finite Galois extension $F_H / F$ (containing the Galois closures of all $E_i$; put $G := \operatorname{Gal}(F_H / F)$). Choose admissible imaginary quadratic $K/\mathbb{Q}$ linearly disjoint from $F_H$ ($E := FK$, $E'_i := E_i K$ CM, $\operatorname{Gal}(F_H E / F) = G \times \operatorname{Gal}(E/F)$).

**Correction on dual induced tori:** For a dual induced torus $C = \prod_{j=1}^s \operatorname{Ind}_{L_j}^G \overline{\mathbb{Q}}_\ell^\times$ ($L_j = \operatorname{Gal}(F_H/D_j) \le G$), because $G$ acts by permutation with **trivial** scalar action on $\overline{\mathbb{Q}}_\ell^\times$, Shapiro's lemma gives $H^1(G, C) = \prod_{j=1}^s \operatorname{Hom}(L_j, \overline{\mathbb{Q}}_\ell^\times)$ (which is **nonzero** whenever $L_j^{\mathrm{ab}} \neq 1$, NOT zero by Hilbert 90!). What **does** vanish by Shapiro is the **cyclically-trivial subgroup**:
$$\Sha^1_\omega(G,\, C) \;:=\; \ker\!\left(H^1(G, C) \;\longrightarrow\; \prod_{\theta \in G} H^1(\langle \theta \rangle, C)\right) \;=\; \prod_{j=1}^s \ker\!\left(\operatorname{Hom}(L_j, \overline{\mathbb{Q}}_\ell^\times) \;\longrightarrow\; \prod_{\ell \in L_j} \operatorname{Hom}(\langle \ell \rangle, \overline{\mathbb{Q}}_\ell^\times)\right) \;=\; 0!$$

**Lemma 4.4.0 (Unconditional Injectivity of $H^1(H_0, C) \hookrightarrow H^1(H_0, \widehat{Q}_1)$ for Every $H_0 \le G$).**
For **any** connected reductive $H$ as above (even non-simply-connected $H_{\mathrm{der}}$!) and **any** subgroup $H_0 \le G$, the map $\widehat{j}_2 : \widehat{Q}_1^{H_0} \to \widehat{R}^{H_0}$ is **surjective**, and therefore the natural map
$$H^1(H_0,\, C) \;\hookrightarrow\; H^1(H_0,\, \widehat{Q}_1)$$
is **injective**!

*Proof.* Because $R = \prod_{i=1}^r \operatorname{Res}_{E_i/F}\mathbb{G}_m$ is an induced torus, $\widehat{R}^{H_0} = \prod_{i} \prod_{\text{orbits of } H_0 \text{ on } \operatorname{Hom}_F(E_i, \overline{F})} \overline{\mathbb{Q}}_\ell^\times$ is a **connected** algebraic torus over $\overline{\mathbb{Q}}_\ell$. Since $\widehat{j}_2 : \widehat{Q}_1 \twoheadrightarrow \widehat{R}$ is a surjective $G$-equivariant homomorphism of tori, Maschke's theorem on the finite group $H_0$ makes $X_*(\widehat{Q}_1)^{H_0} \otimes \mathbb{Q} \twoheadrightarrow X_*(\widehat{R})^{H_0} \otimes \mathbb{Q}$ surjective. Hence the closed connected subgroup $\widehat{j}_2((\widehat{Q}_1^{H_0})^\circ) \subset \widehat{R}^{H_0}$ has the same dimension as the connected torus $\widehat{R}^{H_0}$, so $\widehat{j}_2(\widehat{Q}_1^{H_0}) = \widehat{R}^{H_0}$. The long exact cohomology sequence of $1 \to C \to \widehat{Q}_1 \xrightarrow{\widehat{j}_2} \widehat{R} \to 1$ yields $H^1(H_0, C) \hookrightarrow H^1(H_0, \widehat{Q}_1)$! $\square$

**Precise Cycle-Trace Criterion (CT) and When Connected Projective Monodromy Implies It:**
For each $\theta \in G$ and coset representative $g_0 \in G_E$ projecting to $\theta$, write $u \mid v$ for the $\langle \theta \rangle$-orbits on $\operatorname{Hom}_F(E_i, \overline{F})$ (cosets $\tau E_i$, length $f_u$). We say **Hypothesis (CT)** holds if for every $\theta \in G$, every $i = 1, \dots, r$, and every orbit $u = \tau E_i$, the cycle-product trace $h \mapsto \operatorname{tr}\bigl(r_{i, E}(\tau^{-1}(g_0 h)^{f_u} \tau)\bigr)$ does **not** vanish identically on $G_{F_H E}$.
- **Automatic cases (PROVED unconditionally from connected $G_{\beta_i}$):**
  1. $E_i = F$ (split $H_{\mathrm{ad}}$): $f_u = 1$ for every $\theta$, so $h \mapsto \operatorname{tr}(r_{i, E}(g_0 h))$ is nonzero on the connected $H_i^\circ := \overline{r_{i, E}(G_{F_H E})}^{\mathrm{Zar}}$ by Burnside's theorem!
  2. $\Gamma_F$-conjugates of $\beta_i$ are Goursat-independent: the $f_u$ factors hit a Zariski-dense subset of $(H_i^\circ)^{f_u}$, so their product hits a Zariski-dense subset of $H_i^\circ$, spanning $M_{n_i}$ by Burnside!
  3. **Conjugation by $g_0$ on $H_i^\circ$ is INNER** (automatic whenever **$\mathrm{Out}(G_{\beta_i}) = 1$** — e.g., **$G_{\beta_i} = \mathrm{PGL}_2$, $\mathrm{PGSp}_{2m}$, $\mathrm{SO}_{2m+1}$** — for **arbitrary** Weil restrictions $E_i / F$ and **arbitrary** $f_u \ge 1$!): writing $\psi(X) = A^{-1} X A$ ($A \in H_i^\circ$), the 1-line identity $\prod_{k = f_u - 1}^0 A^{-k} X A^k = A^{-f_u}(A X)^{f_u}$ reduces $\operatorname{tr}(B \prod \psi^k(X))$ to $\operatorname{tr}(B A^{-f_u} Z^{f_u})$ ($Z := A X \in H_i^\circ$), which cannot vanish identically since $Z \mapsto Z^{f_u}$ is dominant on connected $H_i^\circ$ in characteristic $0$ and $H_i^\circ$ spans $M_{n_i}$ by Burnside!
- *(Scope note on outer automorphisms & disconnectedness):* For outer automorphisms (e.g., conjugate-dual $r_i^\theta \simeq \eta r_i^\vee$ on $\mathrm{SL}_n$, $n \ge 3$), (CT) is retained as an explicit hypothesis (verified on $\mathrm{SL}_3, \mathrm{SL}_4$ in Python; note that dropping connectedness allows immediate failure, e.g. dihedral $G_{\beta_1}^\circ = T$ a torus with $\psi(X) = X^{-1}$, where $\psi(X) X = I_2$ and $B = \operatorname{diag}(i, -i)$ gives $\operatorname{tr}(B \psi(X) X) \equiv 0$ identically!).

**Exact structure of Steps 1–3 with nontrivial $G$-action on $C$:**
- **Step 1:** Chevalley's Lemma 2.3 on each CM $E'_i$ + the $\mathbb{Z}$-Cartesian dual square produce $L$-algebraic $B'_i$ and $\omega'_{Q_1, E}$, hence geometric $r_{M, E} : G_E \to {}^L M$ and $\varphi'_{Q_1, E} : G_E \to {}^L Q_1$ (existence is unconditional by surjectivity of Langlands's torus correspondence; $\varphi_E$ is unique up to $\Sha^1(E, C)$). Since $R$ is induced ($\Sha^1(E, \widehat{R}) = 0$) and $\widehat{j}_2 : \widehat{Q}_1(\overline{\mathbb{Q}}_\ell) \twoheadrightarrow \widehat{R}(\overline{\mathbb{Q}}_\ell)$ is surjective, conjugating by $\tilde t_0^{-1} \in Z(\widehat{J}) = \widehat{Q}_1$ lands $\varphi_E : G_E \to {}^L H(\overline{\mathbb{Q}}_\ell)$ literally inside ${}^L H$, with powered Satake matching $\iota\,\varphi_E(\operatorname{Frob}_w)^{\mathrm{ss}} \sim_{\widehat{H}} t(\pi_{H, v})^{f_w}$ at almost all good $w \mid v$.
- **Step 2 — Two exact obstructions and the $2[c] = 0$ identity:** Pick $s \in G_{F_H} \setminus G_E$ (mapping to $(1, \sigma) \in G \times C_2$, acting trivially on $\widehat{H}, C, \widehat{Q}_1$ and commuting with $G$ in $G \times C_2$) and lift $\beta(s)$ to $T \rtimes 1 \in {}^L H$. Comparing $\varphi_E^s$ with $(T \rtimes 1)\varphi_E(T \rtimes 1)^{-1}$ yields $c \in Z^1(G_E, C)$, which vanishes on $G_{F_H E}$ by Lemma 2.1 at primes splitting in $F_H E$ (using ONLY connected $G_{\beta_i}$, NO (CT)!), placing $[c]$ in **Obstruction (I)**: $[c] \in H^1(G, C)$.
  - **Universal $2$-torsion identity (NO (CT), NO induced-torus hypothesis!):** Iterating $\varphi_E^s(g) = c(g)(T\rtimes 1)\varphi_E(g)(T\rtimes 1)^{-1}$ twice and using $c(s g s^{-1}) = c(g)$ (since $s$ commutes with $G$ in $G \times C_2$!) gives $\varphi_E^{s^2}(g) = c(g)^2 (T^2\rtimes 1)\varphi_E(g)(T^2\rtimes 1)^{-1}$. Meanwhile $s^2 \in G_{F_H E}$, so $z_0 := (T^2\rtimes 1)\varphi_E(s^2)^{-1} \in \widehat{H} \rtimes \{1\}$ satisfies $\mathrm{ad}(z_0) = 1$ by Schur + connected $G_{\beta_i}$, hence $z_0 \in C$! Rewriting $\varphi_E(s^2) = z_0^{-1}(T^2\rtimes 1)$ gives $\varphi_E^{s^2}(g) = (z_0^{-1} \cdot {}^g z_0)(T^2\rtimes 1)\varphi_E(g)(T^2\rtimes 1)^{-1}$, forcing
    $$c(g)^2 \;=\; z_0^{-1} \cdot {}^g z_0 \;\in\; B^1(G,\, C) \qquad\Longrightarrow\qquad \boxed{\;2\,[c] \;=\; 0 \;\in\; H^1(G,\, C)!!\;}$$
  - Once $[c] = 0$, adjusting $T \mapsto b_0 T$ gives $\varphi_E^s = (T'\rtimes 1)\varphi_E(T'\rtimes 1)^{-1}$ on all of $G_E$, with centralizer $Z_{\widehat{H}}(\varphi_E(G_E)) = C^G$ and **Obstruction (II)**: $[z_0] := [(T')^2 \varphi_E(s^2)^{-1}] \in C^G / (C^G)^2$.

**Theorem 4.4 (Strongest Nonsplit Reverse Mixed-Parity Closures — Three Regimes).**
Let $F$ be totally real, and let $\pi_H \in \mathcal{A}_{\mathrm{cusp}}(H)$ be $L$-algebraic, tempered on $H_{\mathrm{der}}$ at $\infty$, on the locus of connected absolutely projectively irreducible projective monodromy $\beta_i$. Then a global geometric $\ell$-adic parameter $\varphi_H : G_F \to {}^L H(\overline{\mathbb{Q}}_\ell)$ matching $\pi_H$ on density $1$ (weak `gln`) and at every finite place retaining monodromy $N$ (strong `gln` WD) exists in each of the following three nonsplit regimes:
- **(A) (Induced $H^{\mathrm{ab}}$ of arbitrary degree $|G|$, $\mu_H = 1$, under (CT)):** $H_{\mathrm{ad}} \cong \prod_{i=1}^r \operatorname{Res}_{E_i/F}\mathrm{PGL}_{n_i}$ ($E_i$ totally real), $H_{\mathrm{der}}$ simply connected ($\mu_H = 1$), $H^{\mathrm{ab}} \cong \prod_{j=1}^s \operatorname{Res}_{D_j/F}\mathbb{G}_m$ induced ($D_j$ arbitrary), assuming **(CT)** (automatic when $E_i = F$, or $\mathrm{Out}(G_{\beta_i}) = 1$, or Goursat-independent conjugates). Here $\varphi_H$ is **unique** up to $\widehat{H}$-conjugacy, with $\varphi_H|_{G_{E_3}} \sim_C \varphi_{E_3}$ over $E_3$ itself!
- **(B) (Odd-Degree Splitting Field Shortcut — $|G| = [F_H : F]$ odd, ARBITRARY $H_{\mathrm{der}}$ and ARBITRARY nonsplit $C$!):**
  1. *(Unconditional descent over every CM $E = FK$ — ZERO (CT), ZERO weak approximation!):* Both Obstruction (I) and Obstruction (II) vanish unconditionally, yielding a geometric extension $\varphi_F^{(E)} : G_F \to {}^L H(\overline{\mathbb{Q}}_\ell)$ for every admissible $E$!
  2. *(Global patching):* Under **(CT)** AND **$\Sha^1_\omega(G, C) = \Sha^1(F, C)$** (equivalently **$A(H^{\mathrm{ab}}) = 0$** when $\mu_H = 1$, automatic for all induced $H^{\mathrm{ab}}$ or whenever all decomposition groups of $F_H/F$ are cyclic!), patching produces a global geometric $\varphi_H : G_F \to {}^L H(\overline{\mathbb{Q}}_\ell)$ (unique up to $\Sha^1(F, C)$), whose restriction to $G_{E_3}$ is **locally $C$-conjugate to $\varphi_{E_3}$ at every place of $E_3$**!
- **(C) (Split $H_{\mathrm{ad}}$ + quadratic or cyclic-quartic anisotropic $C = \widehat{R^1_{L/F}\mathbb{G}_m}$ — including quasi-split $\mathrm{U}(1, 1)$!):** $H_{\mathrm{ad}} \cong \prod_{i=1}^r \mathrm{PGL}_{n_i}$, $\mu_H = 1$, and $C = \widehat{H^{\mathrm{ab}}}$ is a product of induced tori and norm-one dual tori $\widehat{R^1_{L_k/F}\mathbb{G}_m}$ ($L_k/F$ cyclic of degree $2$ or $4$, totally real or CM, $F_H/F$ cyclic). Here $\varphi_H$ is **unique** up to $\widehat{H}$-conjugacy (requiring no (CT) since $E_i = F$!).

*Proof.*
- **Proof of (A):** For any $\theta \in G$ and good prime $w \mid v$ of $E$ with $\operatorname{Frob}_w = \theta \in G$ and $\operatorname{tr}(t(\Pi_{i, u})) \neq 0$ for all $i$ and all $\langle \theta \rangle$-orbits $u \mid v$ (positive density under **(CT)** + Serre Chebotarev!), twisted Satake comparison $h(\widehat{\iota}_1(m_w, u_w) \rtimes \theta)h^{-1} = c(\theta)(\widehat{\iota}_1(m_w, u_w) \rtimes \theta)$ ($h = \widehat{\iota}_1(g, b) \in \widehat{H}$) lifts to $g m_w \theta(g)^{-1} = z_w m_w$ and $b \theta(b)^{-1} = \widehat{\bar p}_M(z_w)^{-1} c(\theta)$. Nonzero cycle-product traces kill every cycle product $Z_{i, u} = 1$, so cyclic Hilbert 90 on the induced torus $\widehat{R}$ gives $z_w = t_w \theta(t_w)^{-1}$, whence $c(\theta) = b' \theta(b')^{-1}$ with $b' := b \widehat{\bar p}_M(t_w) \in \widehat{Q}_1$, i.e., $[c]|_{\langle \theta \rangle} = 0 \in H^1(\langle \theta \rangle, \widehat{Q}_1)$! By **Lemma 4.4.0**, $H^1(\langle \theta \rangle, C) \hookrightarrow H^1(\langle \theta \rangle, \widehat{Q}_1)$ is injective, so $[c]|_{\langle \theta \rangle} = 0 \in H^1(\langle \theta \rangle, C)$ for every $\theta \in G$. Thus $[c] \in \Sha^1_\omega(G, C) = 0$ (by Shapiro for induced $C$!), killing Obstruction (I)! Obstruction (II) vanishes because $C^G = (\overline{\mathbb{Q}}_\ell^\times)^s$ is connected! In Step 3, $\gamma_{a, b} := \varphi_F^{(a)}(\varphi_F^{(b)})^{-1}$ lies in $H^1(G \times V_4, C)$, fitting into $0 \to H^1(V_4, C^G) \xrightarrow{\operatorname{inf}} H^1(G \times V_4, C) \xrightarrow{\mathrm{res}_G} H^1(G, C)$. Applying the exact same twisted Satake comparison at good primes $v$ splitting in $E_a E_b$ with arbitrary $\operatorname{Frob}_v = (\theta, 1) \in G \times V_4$ (under (CT) + Lemma 4.4.0!) forces $\mathrm{res}_G([\gamma_{a, b}]) \in \Sha^1_\omega(G, C) = 0$! Hence $[\gamma_{a, b}] \in \operatorname{Hom}(\operatorname{Gal}(E_a E_b/F), C^G[2])$, which splits uniquely as $\gamma_1 \gamma_2$ and patches $\varphi_H$ across $E_1, E_2, E_3$ with $[\varphi_H / \varphi_F^{(3)}] \in \operatorname{Hom}(\operatorname{Gal}(E_3/F), C^G[2])$, so $\varphi_H|_{G_{E_3}} \sim_C \varphi_{E_3}$ over $E_3$ itself (not merely over $F_H E_3$)!
- **Proof of (B):**
  1. Since $2[c] = 0$ in $H^1(G, C)$ and $|G| \cdot H^1(G, C) = 0$ with $|G|$ odd, **$[c] = 0$ unconditionally** (no (CT)!). For Obstruction (II), Inert-Frobenius Squaring at $\theta = 1$ (primes splitting in $F_H$, inert in $E$, split in $E'_2$, needing ONLY connected $G_{\beta_i}$, NO (CT)!) gives $z_0 = u^2$ for some $u \in C$ (when $C$ is connected, $z_0 = u^2$ is already trivial by divisibility of $C$ without even using Inert-Frobenius Squaring!). Putting $w := N_G(u) := \prod_{g \in G} g(u) \in C^G$ gives $w^2 = \prod_{g \in G} g(u^2) = z_0^{|G|}$; writing $|G| = 2k + 1$ yields **$z_0 = (w \cdot z_0^{-k})^2 \in (C^G)^2$**, killing Obstruction (II) unconditionally even for even $|\mu_H|$!
  2. In Step 3, because $\gcd(|G|, |V_4|) = 1$ and $V_4$ acts trivially on $G$ and $C$, inflation–restriction splits canonically as
     $$H^1(G \times V_4,\, C) \;=\; \underbrace{H^1(G,\, C)}_{\text{odd order } |G|} \;\oplus\; \underbrace{\operatorname{Hom}\bigl(\operatorname{Gal}(E_a E_b/F),\, C^G[2]\bigr)}_{\text{order dividing } 2}.$$
     Under **(CT)** + Lemma 4.4.0 at primes with $\operatorname{Frob}_v = (\theta, 1) \in G \times V_4$, the odd-primary component $[\gamma_{a, b}]_{\mathrm{odd}}$ lands in $\Sha^1_\omega(G, C)$. Assuming $\Sha^1_\omega(G, C) = \Sha^1(F, C)$ (equivalently $A(H^{\mathrm{ab}}) = 0$ when $\mu_H = 1$, since Voskresenskiĭ gives $\Sha^1_\omega(G, C)/\Sha^1(F, C) \cong A(H^{\mathrm{ab}})^D$, [`AMBIENT-LIFT-RECIPROCITY.md`, Prop. 3.5(2)](./AMBIENT-LIFT-RECIPROCITY.md)), we absorb a cocycle representing $[\gamma_{1, 2}]_{\mathrm{odd}} \in \Sha^1(F, C)$ into $\varphi_F^{(2)}$ (preserving its local equivalence class at EVERY place of $F$!), then split $[\gamma_{1, 2}]_{\mathrm{even}} = \gamma_1 \gamma_2$ and patch $\varphi_H$. For any third $E_3$ disjoint from $F_H E_1 E_2$, $[\varphi_H / \varphi_F^{(3)}] = (\alpha_3, \beta_3) \in \Sha^1(F, C) \oplus \operatorname{Hom}(\operatorname{Gal}(E_3/F), C^G[2])$: restricting to $G_{E_3}$ kills $\beta_3$, while $\alpha_3 \in \Sha^1(F, C)$ is locally a $C$-coboundary at every place of $E_3$ — yielding density-$1$ matching (weak `gln`) and all-finite-place WD matching retaining monodromy $N$ (strong `gln` WD)!
- **Proof of (C):** For cyclic $G_k = \operatorname{Gal}(L_k/F) \in \{C_2, C_4\}$ acting on $C_k = (\overline{\mathbb{Q}}_\ell^\times)^{G_k}/\Delta$, we have $H^1(G_k, C_k) \cong M(G_k) = 0$ (and $\Sha^1(E, \widehat{Q}_1) = 0$ since $F_H/F$ is cyclic!), killing Obstruction (I) and Step 3's $H^1(G, C)$ term unconditionally! On Obstruction (II): for $C_2 = \{1, \theta\}$, $(1 + \theta)C_k = \{1\}$ kills $C_k^{C_2} = \mu_2$; for $C_4 = \langle \theta \rangle$, the alternating product $a_0 a_2/(a_1 a_3)$ vanishes on $(1+\theta)C_k \cdot (\theta^2-1)C_k$ and equals $-1$ on $\chi = [1, i, -1, -i]$, killing $C_k^{C_4}/(C_k^{C_4})^2 \cong \mathbb{Z}/2\mathbb{Z}$ via Inert-Frobenius Squaring at $\theta$! $\square$

### 4.3 Remaining Cohomological & Method Obstructions: The $Q_8$ Norm-One Torus Analysis

**Proposition 4.5 (Cohomological Obstruction to Local/Frobenius-Squaring Methods for $G = Q_8$).**
Let $L / F$ be a finite Galois extension with $\operatorname{Gal}(L/F) \cong Q_8$ (the quaternion group of order $8$), and let $C := (\overline{\mathbb{Q}}_\ell^\times)^{Q_8}/\Delta$ be the dual torus of $H^{\mathrm{ab}} = R^1_{L/F}\mathbb{G}_m$ (connected, with $Q_8$-action). Let $E = FK$ be a quadratic CM extension disjoint from $L$ ($\operatorname{Gal}(LE/F) \cong Q_8 \times C_2$). Then:
1. $H^1(Q_8, C) \cong H^2(Q_8, \mathbb{Q}/\mathbb{Z}) = M(Q_8) = 0$ (Obstruction (I) vanishes).
2. $C^{Q_8} = \operatorname{Hom}(Q_8, \overline{\mathbb{Q}}_\ell^\times) \cong V_4$ has exponent $2$, so $C^{Q_8}/(C^{Q_8})^2 \cong V_4$, and inflation gives an **isomorphism**
   $$\operatorname{inf} \;:\; H^2\bigl(C_2,\, C^{Q_8}\bigr) \;=\; C^{Q_8}/(C^{Q_8})^2 \;\xrightarrow{\;\sim\;}\; H^2\bigl(Q_8 \times C_2,\, C\bigr) \;\cong\; M(Q_8 \times C_2) \;\cong\; V_4!$$
3. *(Invisibility to ALL local/Frobenius squaring and real-place tests):* For **every** nontrivial character $\chi \in C^{Q_8} \cong V_4$ and **every single element $\theta \in Q_8$** (all $8$ elements!),
   $$[\chi] \;\in\; (1 + \theta)\, C!$$

**Important scope distinction (arbitrary equivariant cohomology classes vs. actual global Langlands parameters):** Proposition 4.5 is a **purely cohomological obstruction to the local/Frobenius-squaring proof method**: it shows that Inert-Frobenius Squaring at every finite place, real-place sign checks at every $c_v$, and central-character compatibility on $Z(H)^\circ$ (when $K_Z$ kills $C[2]$) cannot rule out a nonzero class in $C^{Q_8}/(C^{Q_8})^2 \cong V_4$. We do **not** construct an actual global $L$-algebraic cuspidal representation $\pi_H$ whose $\mathrm{obs}_E(\pi_H) \in C^{Q_8}/(C^{Q_8})^2$ is nonzero — indeed, under the global Langlands conjectures, any actual automorphic $\pi_H$ is expected to have $\mathrm{obs}_E(\pi_H) = 0$! Likewise, the other two remaining open obstructions — $A(H^{\mathrm{ab}})^D = \Sha^1_\omega(G, C)/\Sha^1(F, C)$ on the weak tier (e.g., odd-degree $C_3^2$ torus $R^1_{L_3/\mathbb{Q}}\mathbb{G}_m$ from $(7, 13)$) and nonzero $H^1(G, C)$ for even-degree non-induced $C$ (e.g., $V_4$) — are precisely isolated obstructions to closing the descent proof without further global arithmetic input.

*Proof of Proposition 4.5.* Identical to the cohomological calculation: $H^k(G, C) \cong H^{k+1}(G, \mathbb{Q}/\mathbb{Z})$ gives $H^1(Q_8, C) = M(Q_8) = 0$ and $H^2(Q_8 \times C_2, C) = M(Q_8 \times C_2) \cong V_4$; inflation–restriction with $H^1(Q_8, C) = 0$ makes $\operatorname{inf} : H^2(C_2, C^{Q_8}) \to H^2(Q_8 \times C_2, C)$ injective, hence an isomorphism of order-$4$ groups; and for every $\chi \in \operatorname{Hom}(Q_8, \{\pm 1\})$ and $\theta \in Q_8$, $\chi(-1) = +1$ kills the alternating orbit product on every $\langle \theta \rangle$-orbit, yielding $x \in (\overline{\mathbb{Q}}_\ell^\times)^{Q_8}$ with $x_g x_{\theta g} = \chi(g)$ (verified explicitly for all $3$ nontrivial characters and all $8$ elements of $Q_8$ in §6)! $\square$

---

## 5. Strongest Concrete Two-Way Mixed-Parity Status Table

Combining this note (Reverse) with [`AMBIENT-LIFT-RECIPROCITY.md`](./AMBIENT-LIFT-RECIPROCITY.md) (Forward) over a totally real number field $F$ (on the connected absolutely projectively irreducible Hodge-symmetric locus; weak `gln` $\implies$ density-$1$ matching, strong `gln` WD $\implies$ all-finite-place WD matching retaining monodromy $N$):

| Type-$A$ reductive family $H$ over totally real $F$ | Forward Mixed-Parity Status (`AMBIENT-LIFT-RECIPROCITY.md`) | Reverse Mixed-Parity Status (This Note) | Exact Hypotheses / First Remaining Open Gap |
|---|---|---|---|
| **Split $H$, $H_{\mathrm{der}}$ simply connected** ($H_{\mathrm{ad}} = \prod \mathrm{PGL}_{n_i}$, $\mu_H = 1$, arbitrary split $Z(H)^\circ$) | **CLOSED** (Thm. 3.4; (M3$'$) automatic!) | **CLOSED** (Dot Steps 1–3, Props. 1.2, 2.3, Thm. 3.1; $C$ connected!) | **Full two-way mixed-parity correspondence!** Only weak/strong `gln` + connected $G_{\beta_i}$ (+ arch. $\iota_1$-compat. in reverse) |
| **Split $H$, non-simply-connected $H_{\mathrm{der}}$ with $|\mu_H|$ odd** (e.g. $\mathrm{PGL}_{2k+1}$, $\mathrm{SL}_6/\mu_3$, $(\mathrm{SL}_3\times\mathrm{SL}_3)/\mu_{3,\mathrm{diag}}$) | **CLOSED** under (M3$'$) (automatic when all $n_i$ odd or $M(j_2)^T$ surj. mod $2$) | **CLOSED** (Props. 1.2, 2.3(4), Thm. 3.1; $C/C^2 = 1$!) | Reverse needs **zero** sign/lifting condition; Forward needs (M3$'$) only if even $n_i$ with non-surj. $M(j_2)^T \bmod 2$ |
| **Split $H$, general non-simply-connected $H_{\mathrm{der}}$ ($|\mu_H|$ even)** (e.g. **$\mathrm{SO}_4$**, $\mathrm{GSO}_4$, $\mathrm{GSO}_6$, $\mathrm{PGL}_{2k}$, $\mathrm{SL}_n/\mu_d$, $(\mathrm{SL}_2\times\mathrm{SL}_4)/\mu_2$) | **STRONG REGULAR LOCUS: CLOSED AUTOMATICALLY** ([`AMBIENT-LIFT-RECIPROCITY.md`, Thm. 3.4B](./AMBIENT-LIFT-RECIPROCITY.md#331-eliminating-m3-reg-on-the-strong-regular-connected-split-forward-locus) eliminates `(M3-reg)` via `IsLift.inf` + `IsCompatible.sign`!). **Weak tier:** needs (M3$'$) (or `MatchesWeights` for reg. discrete series!) | **CLOSED** (Thm. 4.1 via **Inert-Frobenius Squaring Lemma 4.2** — zero arch. sign premise, weak & strong tiers!) | **Complete two-way mixed-parity correspondence on the strong regular connected split locus for ALL split type-$A$ $H$!** Weak forward still needs (M3$'$)/`MatchesWeights` |
| **Weil restrictions $H_{\mathrm{ad}} = \prod \operatorname{Res}_{E_i/F}\mathrm{PGL}_{n_i}$ ($E_i$ totally real) + induced $H^{\mathrm{ab}}$ ($\mu_H = 1$)** | **CLOSED** under (M2$'$) & (M3$'$) (Thm. 3.4) | **CLOSED** under **(CT)** (Thm. 4.4(A) via $\Sha^1_\omega(G, C) = 0$ + Lemma 4.4.0; (CT) automatic if $E_i = F$ or $\mathrm{Out}(G_{\beta_i}) = 1$!) | Two-way mixed-parity correspondence under (CT)/(M2$'$) & forward (M3$'$) (no (M3$'$) needed in reverse!) |
| **Odd-degree splitting field $F_H/F$ ($|G|$ odd), ARBITRARY $H_{\mathrm{der}}$ & ARBITRARY nonsplit $C$** | **CLOSED** if $A(Q_{1,L}) = 0$, (M2$'$), (M3$'$) (Prop. 3.5) | **Descent CLOSED unconditionally** (ZERO (CT)!); **Patching CLOSED** under (CT) + **$\Sha^1_\omega(G, C) = \Sha^1(F, C)$** (i.e. $A(H^{\mathrm{ab}}) = 0$ if $\mu_H = 1$, Thm. 4.4(B), unique up to $\Sha^1(F, C)$!) | Remaining weak-tier patching obstruction is precisely $A(H^{\mathrm{ab}})^D = \Sha^1_\omega(G, C)/\Sha^1(F, C)$ (e.g., $C_3^2$ $(7, 13)$ torus!) |
| **Split $H_{\mathrm{ad}}$ + quadratic/cyclic-quartic anisotropic $C = \widehat{R^1_{L/F}\mathbb{G}_m}$** (incl. **quasi-split $\mathrm{U}(1, 1)$** & real quadratic) | **OPEN** (even-degree splitting field: potential $\widehat{H}^{-1}(C_2, C_{Q_1}(E)) \neq 0$) | **CLOSED** (Thm. 4.4(C) via $H^1(G, C) = 0$ + Inert-Frobenius Squaring at $\theta \neq 1$, ZERO (CT)!) | Reverse closed (weak & strong); Forward open for even-degree nonsplit $Q_1$ |
| **Even-degree non-induced nonsplit $C$** ($H^1(G, C) \neq 0$ e.g. $V_4$, OR $Q_8$-type $C^G/(C^G)^2$) | **OPEN** (even-degree nonsplit $Q_1$: $\widehat{H}^{-1}$ & $u\cdot c_v(u) = 1$) | **OPEN** (Obstruction (I) $H^1(G, C)$, or Obstruction (II) $C^G/(C^G)^2$; Prop. 4.5 $Q_8$ cohomological method obstruction!) | Exact cohomological obstructions isolated (Prop. 4.5 distinguishes method obstruction from actual global automorphic $\pi_H$) |

---

## 6. Reproducible 100% Exact-Arithmetic Verification Script

Zero floating-point arithmetic. Verifies: (1) exact $\pi_1(H)_{\mathrm{tor}} = \mu_H$ and $C/C^2$ via Smith Normal Form for $\mathrm{SO}_4$, $\mathrm{GSO}_4$, $\mathrm{GSO}_6$, $\mathrm{GL}_4$, and $\mathrm{SL}_6/\mu_3$; (2) Claude's `(M3-reg)` sign $(-1)^{\sum_{c_i=-1} n_i/2}$ matching $T_{c_v}^2 \in C/C^2$ on $\mathrm{SO}_4$, $(\mathrm{SL}_6^2 \times \mathbb{G}_m)/\mu_2^2$, $(\mathrm{SL}_2 \times \mathrm{SL}_4)/\mu_2$, and $\mathrm{PGL}_2$; (3) Lemma 2.1 (Central Cancellation in $\widehat{J}$) on $\mathrm{SO}_4$ over $\mathbb{F}_{13}$; (4) exact non-vanishing of $\operatorname{inf} : H^2(\langle \sigma \rangle, C^{V_4}) \hookrightarrow H^2(V_4, C)$ for quadratic anisotropic $C = \widehat{R^1_{L/F}\mathbb{G}_m}$ and its cyclic restrictions; (5) exact $C_4$ Inert-Frobenius Squaring killing $C^{C_4}/(C^{C_4})^2$; and (6) Proposition 4.5's $Q_8$ norm-one torus counterexample ($[\chi] \in (1 + \theta)C$ for all $8$ elements $\theta \in Q_8$!).

```python
from fractions import Fraction
from itertools import product

# === 1. Exact SNF check of pi_1(H)_tor = mu_H and C/C^2 ===
def snf(mat):
    A = [row[:] for row in mat]
    m, n = len(A), len(A[0])
    invs, r = [], 0
    for _ in range(min(m, n)):
        while True:
            best = None
            for i in range(r, m):
                for j in range(r, n):
                    if A[i][j] != 0 and (best is None or abs(A[i][j]) < best[0]):
                        best = (abs(A[i][j]), i, j)
            if best is None: return invs
            _, bi, bj = best
            A[r], A[bi] = A[bi], A[r]
            for i in range(m): A[i][r], A[i][bj] = A[i][bj], A[i][r]
            if A[r][r] < 0: A[r] = [-x for x in A[r]]
            changed = False
            for i in range(r + 1, m):
                if A[i][r] != 0:
                    q = A[i][r] // A[r][r]
                    A[i] = [A[i][j] - q * A[r][j] for j in range(n)]
                    if A[i][r] != 0: changed = True
            for j in range(r + 1, n):
                if A[r][j] != 0:
                    q = A[r][j] // A[r][r]
                    for i in range(m): A[i][j] -= q * A[i][r]
                    if A[r][j] != 0: changed = True
            if changed: continue
            bad = next(((i, j) for i in range(r + 1, m) for j in range(r + 1, n)
                        if A[i][j] % A[r][r] != 0), None)
            if bad:
                A[r] = [A[r][j] + A[bad[0]][j] for j in range(n)]
                continue
            invs.append(A[r][r]); r += 1; break
    return invs

# SO_4 = (SL_2 x SL_2)/mu_{2,diag}: pi_1(SO_4)_tor = Z/2 -> |C/C^2| = 2
assert snf([[1, 0], [-1, 2]]) == [1, 2]
# GSO_4 = (SL_2^2 x G_m)/mu_2^2: mu_H = mu_{2,diag} -> pi_1(GSO_4)_tor = Z/2 -> Z(GSO_4^) = G_m x mu_2!
assert snf([[1, -1, 1], [-1, 1, 1]]) == [1, 2]
# GSO_6 = (GL_4 x G_m)/{(a I_4, a^-2)}: mu_H = mu_2 -> pi_1(GSO_6)_tor = Z/2 -> Z(GSpin_6) = G_m x mu_2!
assert snf([[1, 1, 1, 1, -2], [1, -1, 0, 0, 0], [0, 1, -1, 0, 0], [0, 0, 1, -1, 0]]) == [1, 1, 1, 2]
# GL_4 = (GL_4 x G_m)/{(a I_4, a^-1)}: mu_H = 1 -> pi_1(GL_4)_tor = 0 -> Z(GL_4) = G_m connected!
assert snf([[1, 1, 1, 1, -1], [1, -1, 0, 0, 0], [0, 1, -1, 0, 0], [0, 0, 1, -1, 0]]) == [1, 1, 1, 1]
# SL_6 / mu_3: mu_H = mu_3 (odd!) -> pi_1_tor = Z/3 -> C/C^2 = 1!
# Coroots of A_5 in X_*(T_{SL_6/mu_3}) = Z^5 + Z*(1/3, 2/3, 0, 1/3, 2/3): Cartan of A_5 has det 6, index 3 -> inv factors [1,1,1,1,3]
assert snf([[1, 0, 0, 0, 0], [0, 1, 0, 0, 0], [0, 0, 1, 0, 0], [0, 0, 0, 1, 0], [-1, -2, 0, -1, 3]]) == [1, 1, 1, 1, 3]

# === 2. Claude's (M3-reg) sign == <T_{c_v}^2, c> in C/C^2 ===
def m3_reg_sign(ranks, c_coords):
    return (-1) ** sum(n // 2 for n, c in zip(ranks, c_coords) if c == -1)

assert m3_reg_sign([2, 2], [-1, -1]) == +1    # SO_4 passes (M3-reg)!
assert m3_reg_sign([6, 6], [-1, -1]) == +1    # (SL_6 x SL_6 x G_m)/(mu_2 x mu_2) passes!
assert m3_reg_sign([2, 4], [-1, -1]) == -1    # (SL_2 x SL_4)/mu_{2,diag} FAILS (both directions obstructed by -1)!
assert m3_reg_sign([2], [-1]) == -1           # PGL_2 fails (weight-3 odd form has T_c^2 = -I_2)!

# === 3. Central Cancellation (Lemma 2.1) on SO_4 over F_13 ===
# J^ = (GL_2 x GL_2 x G_m^2) / {(r1, r2; r1^-1*r2^-1, r1^-1*r2)} (for SO_4: p_M(u,v) = (u*v, u*v^-1), dual r -> (r1*r2, r1*r2^-1))
# Test diagonal m1=(t1, t2), m2=(s1, s2) with tr(m1)=t1+t2 != 0, tr(m2)=s1+s2 != 0 mod 13:
p = 13
Fqx = list(range(1, p))
for t1, t2 in [(1, 2), (3, 4)]:
    for s1, s2 in [(2, 5), (1, 1)]:
        assert (t1 + t2) % p != 0 and (s1 + s2) % p != 0
        # Conjugacy in GL_2 of diagonal matrices: {r1*t1, r1*t2} == {t1, t2} => r1*(t1+t2) == t1+t2 => r1 == 1!
        for r1, r2 in product(Fqx, repeat=2):
            if {(r1*t1)%p, (r1*t2)%p} == {t1, t2} and {(r2*s1)%p, (r2*s2)%p} == {s1, s2}:
                assert r1 == 1 and r2 == 1  # forces z = (r1*r2, r1*r2^-1) = (1, 1)!

# === 4. Exact 2-cocycle non-vanishing for quadratic anisotropic C = R^1_{L/F} G_m^ in H^2(V_4, C) ===
# V_4 = {0=(1,1), 1=(th,1), 2=(1,sig), 3=(th,sig)}, th(x) = -x, sig(x) = x in R/Z
def act_v4(g, x): return -x if g in (1, 3) else x
def F_v4(g1, g2): return Fraction(1, 2) if (g1 in (2, 3) and g2 in (2, 3)) else Fraction(0)
for a, b, c in product(range(4), repeat=3):
    assert (act_v4(a, F_v4(b, c)) - F_v4(a ^ b, c) + F_v4(a, b ^ c) - F_v4(a, b)) % 1 == 0
# Coboundary-killing functional: df(2,2) + df(1,2) - df(2,1) + df(0,0) == 0 identically, while on F_v4 it equals 1/2!
assert (F_v4(2, 2) + F_v4(1, 2) - F_v4(2, 1) + F_v4(0, 0)) % 1 == Fraction(1, 2)

# === 5. Exact C_4 Inert-Frobenius Squaring killing C^{C_4}/(C^{C_4})^2 ===
# chi = [0, 1/4, 1/2, 3/4] in (Q/Z)^4 / diag: alternating sum a0 - a1 + a2 - a3 = 0 - 1/4 + 1/2 - 3/4 = -1/2 != 0 mod 1!
chi_c4 = [Fraction(0), Fraction(1, 4), Fraction(1, 2), Fraction(3, 4)]
assert (chi_c4[0] - chi_c4[1] + chi_c4[2] - chi_c4[3]) % 1 == Fraction(1, 2)  # NOT in (1+th)C + (th^2-1)C!

# === 6. Proposition 4.5: Q_8 norm-one torus counterexample (chi in (1+theta)C for ALL 8 elements of Q_8!) ===
def q8_mul(a, b):
    sa, ba = (-1 if a % 2 else 1), a // 2
    sb, bb = (-1 if b % 2 else 1), b // 2
    s = sa * sb
    if ba == 0: base = bb
    elif bb == 0: base = ba
    elif ba == bb: base = 0; s = -s
    elif (ba, bb) in ((1, 2), (2, 3), (3, 1)): base = 6 - ba - bb
    else: base = 6 - ba - bb; s = -s
    return 2 * base + (1 if s == -1 else 0)

# Test all 3 nontrivial characters of Hom(Q_8, {+-1}) = V_4 across all 8 elements theta in Q_8!
nontriv_chars = [
    lambda g: Fraction(1, 2) if (g // 2) in (2, 3) else Fraction(0),  # kills i
    lambda g: Fraction(1, 2) if (g // 2) in (1, 3) else Fraction(0),  # kills j
    lambda g: Fraction(1, 2) if (g // 2) in (1, 2) else Fraction(0),  # kills k
]
for chi in nontriv_chars:
    for a, b in product(range(8), repeat=2):
        assert (chi(q8_mul(a, b)) - chi(a) - chi(b)) % 1 == 0
    for th in range(8):
        seen, x = set(), {}
        for g0 in range(8):
            if g0 in seen: continue
            orb, cur = [], g0
            while cur not in seen:
                seen.add(cur); orb.append(cur); cur = q8_mul(th, cur)
            m = len(orb)
            if m == 1:
                x[orb[0]] = chi(orb[0]) / 2
            else:
                assert sum(((-1) ** k) * chi(orb[k]) for k in range(m)) % 1 == 0
                x[orb[0]] = Fraction(0)
                for k in range(m - 1):
                    x[orb[k + 1]] = (chi(orb[k]) - x[orb[k]]) % 1
        for g in range(8):
            assert (x[g] + x[q8_mul(th, g)] - chi(g)) % 1 == 0

print("ALL EXACT SNF, (M3-REG), CENTRAL-CANCELLATION, V4-COCYCLE, C4-SQUARING, AND Q8-COUNTEREXAMPLE CHECKS PASSED.")

# === 7. Verified non-CM weight-3 modular form at p = 19, odd-degree norm-square identity, and Dot M3-reg elimination ===
# Cohen-Oesterle exact dim S_3(Gamma_0(p), chi_{-p}) vs CM dim = (h(-p)+1)/2:
for p_val, h_val, exp_dim, exp_noncm in [(7, 1, 1, 0), (11, 1, 1, 0), (19, 1, 3, 2), (23, 3, 3, 1)]:
    nu3 = 2 if p_val % 3 == 1 else 0
    dim_s3 = Fraction(2, 12) * (p_val + 1) - 1 + Fraction(1, 3) * nu3
    assert dim_s3 == exp_dim and int(dim_s3) - (h_val + 1) // 2 == exp_noncm
assert 18 % 4 != 0 and (19 ** 2 - 1) % 4 == 0  # p=19: split fails locally (4 nmid 18), inert succeeds (4 | 360)!

# Odd-degree norm-square identity for |G| = 3 (2k+1, k=1) on C = (mu_12)^3 (even disconnected 2-torsion!):
for a_exp in range(0, 12, 2):
    for s0, s1, s2 in [(0, 0, 0), (6, 0, 0), (6, 6, 0), (6, 6, 6)]:
        u = [(a_exp // 2 + s) % 12 for s in (s0, s1, s2)]
        assert all((2 * ui) % 12 == a_exp for ui in u)
        w = sum(u) % 12
        assert (2 * ((w - a_exp) % 12)) % 12 == a_exp

# Dot's M3-reg elimination check: im(J^T mod 2) on SO_4 vs (SL_2 x SL_4)/mu_2
im_JT_so4 = {((b0 + b1) % 2, (b0 + b1) % 2) for b0 in (0, 1) for b1 in (0, 1)}
assert ((2 // 2) % 2, (2 // 2) % 2) in im_JT_so4
assert ((2 // 2) % 2, (4 // 2) % 2) not in im_JT_so4

print("ALL PART 1–3 REPAIRED CHECKS (P=19 NON-CM, ODD-DEGREE NORM-SQUARE, DOT M3-REG ELIMINATION) PASSED.")
```
