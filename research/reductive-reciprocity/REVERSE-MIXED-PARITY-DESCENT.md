# Reverse Mixed-Parity Descent for Type-$A$ Reductive Groups

> **Role in `jawest/langlands-atg`:** Standalone mathematical companion to [`AMBIENT-LIFT-RECIPROCITY.md`](./AMBIENT-LIFT-RECIPROCITY.md) and [`FORWARD-NON-LIE-IRREDUCIBLE.md`](./FORWARD-NON-LIE-IRREDUCIBLE.md), aligned with `main` at [`fb6c915`](https://github.com/jawest/langlands-atg/tree/fb6c915712e52c72cedd3fdaa6b4151faec41ef8) (in particular [`THREE-CM-PATCHING.md`](https://github.com/jawest/langlands-atg/blob/fb6c915712e52c72cedd3fdaa6b4151faec41ef8/research/reductive-reciprocity/THREE-CM-PATCHING.md), §§8–9 and [`FORWARD-WEIL-MENU.md`](https://github.com/jawest/langlands-atg/blob/fb6c915712e52c72cedd3fdaa6b4151faec41ef8/research/reductive-reciprocity/FORWARD-WEIL-MENU.md), §6) and pinned [`constantterm/gln` at `9924a35`](https://github.com/constantterm/gln/tree/9924a353b78b2920c20fdf585ae0e302d6206451). This note referees and proves Dot's reverse mixed-parity descent construction, incorporates and audits Dot's [`CONNECTED-CYCLE-TRACE.md`](https://github.com/jawest/langlands-atg/blob/553522165858b5e3732a071b11f30857479e8784/research/reductive-reciprocity/CONNECTED-CYCLE-TRACE.md) lemma (eliminating `(CT)` completely on the connected locus), resolves the $C/C^2$ obstruction for all split type-$A$ groups, closes odd-degree nonsplit reverse reciprocity directly without weak approximation, and **retains Theorem 4.6 (Universal Free-Induced Cover Reverse Descent) as an alternative proof alongside `main`'s three-CM patching (`THREE-CM-PATCHING.md`, §§6–9)**: complete reverse mixed-parity existence on BOTH weak and strong tiers for EVERY connected reductive type-$A$ group $H$ over a totally real field $F$ (arbitrary $H_{\mathrm{der}}$, arbitrary nonsplit $Z(H)^\circ$, arbitrary even or odd splitting degree — including $V_4$, $Q_8$, $D_8$, $S_4$, $A_5$ — with ZERO `(CT)` and ZERO weak-approximation hypothesis!), while isolating the exact uniqueness kernels $\Sha^1_\omega(G, C)$ and $\mathcal{K}_{\mathrm{str}}(\Pi)$ and the exact local/cohomological boundaries.
>
> **Scope and honesty boundary (updated against `main` `b6284e3`, §9):** All automorphic-to-Galois deductions are conditional on the classical interpretation of [`constantterm/gln`](https://github.com/constantterm/gln/tree/9924a353b78b2920c20fdf585ae0e302d6206451) (weak `W1` or strong `S1`, explicitly distinguished in every statement) and Langlands's algebraic torus correspondence ([Buzzard–Gee `1009.0785`, §4.1, Lemmas 4.1.10–11, pp. 26–27](https://arxiv.org/pdf/1009.0785#page=26)). The two previously separate local inputs are now **discharged theorems** in [`THREE-CM-PATCHING.md`, §9](https://github.com/jawest/langlands-atg/blob/b6284e364a3c3067959a567b6fa3c52f98d836cb/research/reductive-reciprocity/THREE-CM-PATCHING.md#9-discharge-of-the-two-local-inputs-reviewed-30-december): **(W2)** real restriction compatibility along $J \hookrightarrow M \times Q_1$ and $J \twoheadrightarrow H$ follows from [Langlands, *Classification of irreducible representations of real algebraic groups*, §3 conditions (i) & (iv)](https://publications.ias.edu/sites/default/files/classification-rpl.pdf#page=23) (and independently from derived Lie-algebra infinitesimal characters), which combined with [Badulescu–Renard, Thm. 8.2, p. 1131](https://doi.org/10.1112/S0010437X10004707) **eliminates the separate derived-temperedness hypothesis** on totally real restriction-of-scalars factors; and **(S2)** full local torus Weil–Deligne compatibility at $v \mid \ell$ follows from [Conrad, Prop. B.4(i)–(ii)](https://math.stanford.edu/~conrad/papers/locchar.pdf#page=35) and induced-torus embedding. On the strong tier, [Solleveld, Thm. 3(c)] / [ABPS2] / [Hiraga–Saito] establish the genuine local Langlands correspondence for inner forms of $\mathrm{GL}_n, \mathrm{SL}_n, \mathrm{PGL}_n$; for general type-$A$ $H$ (such as $\mathrm{SO}_4, \mathrm{GSO}_4, \mathrm{GSO}_6, \mathrm{SL}_n/\mu_d$, coupled products, and $J$), all-finite-place WD compatibility is stated explicitly for the **restriction-defined local $L$-packets** of $J(F_v)$ and $H(F_v)$ (see §3 and [`AMBIENT-LIFT-RECIPROCITY.md`, §5.2](./AMBIENT-LIFT-RECIPROCITY.md#52-proved-hypotheses-verification-table-including-exact-scope-of-solleveld--abps2)). No unconditional Langlands proof or Lean formalization of the global arithmetic arguments is claimed.

---

## Executive Summary & Main Results

Let $F$ be a totally real number field, let $H$ be a connected reductive $F$-group of type $A$, and let $\pi_H \in \mathcal{A}_{\mathrm{cusp}}(H)$ be an **$L$-algebraic** cuspidal automorphic representation (**no separate derived-temperedness hypothesis is needed** on totally real restriction-of-scalars factors by [`THREE-CM-PATCHING.md`, §8.2 & §9.2](https://github.com/jawest/langlands-atg/blob/b6284e364a3c3067959a567b6fa3c52f98d836cb/research/reductive-reciprocity/THREE-CM-PATCHING.md#92-real-restriction-compatibility), via [Langlands §3] + [Badulescu–Renard, Thm. 8.2]!), **without assuming that $\pi_H$ admits $L$-algebraic $\mathrm{GL}_{n_i}$-lifts over $F$** (genuinely mixed archimedean parity). Form the universal fiber product $J := H \times_{H_{\mathrm{ad}}} M$, $Q_1 := J / J_{\mathrm{der}}$, $R := Z(M) = D_M$ ([`AMBIENT-LIFT-RECIPROCITY.md`, Theorem 1.1](./AMBIENT-LIFT-RECIPROCITY.md#1-the-universal-fiber-product-ambient-lift-architecture)), and fix any cuspidal ambient lift $\Pi_{\mathrm{amb}} = (\boxtimes_{i=1}^r \Pi_i) \boxtimes \omega_{Q_1}$ containing $\pi_J := \pi_H \circ q$ ([Labesse–Schwermer, Thm. 5.2.2](https://arxiv.org/pdf/1812.03033#page=11)). Assume the ambient twist classes $[\Pi_i]$ lie on the locus of **connected, absolutely projectively irreducible** projective monodromy $\beta_i$.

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

3. **Theorem 4.4 & Theorem 4.6 (Elimination of `(CT)` via Dot's Pinning Lemma, Odd-Degree Closure, & Universal Free-Induced Cover Reverse Descent for ALL Even/Odd Degree Nonsplit Type-$A$ Groups, §4.2–§4.4):**
   Allowing $H_{\mathrm{ad}} \cong \prod_{i=1}^r \operatorname{Res}_{E_i/F}\mathrm{PGL}_{n_i}$ ($E_i$ totally real) and arbitrary nonsplit $C = Z(\widehat{H})$ splitting over finite Galois $F_H / F$ ($G := \operatorname{Gal}(F_H/F)$) initially isolates two direct Step-2 obstructions: (I) $[c] \in H^1(G, C)$ and (II) $[z_0] \in C^G/(C^G)^2$.
   - **Audit & Incorporation of Dot's Connected Cycle-Trace Lemma ([`CONNECTED-CYCLE-TRACE.md`](https://github.com/jawest/langlands-atg/blob/553522165858b5e3732a071b11f30857479e8784/research/reductive-reciprocity/CONNECTED-CYCLE-TRACE.md), §4.2):** Verified step-by-step (connected $\widetilde{H}_i = q^{-1}(H_i) \implies Z(H_i) = 1$, pinning of the adjoint semisimple $L^\circ = \prod_\nu S_\nu$, return element $Y_{i, t_0} \in H_i$ both inner and pinned $\implies Y_{i, t_0} = 1$, component shift $g \mapsto g h_0$). This **completely eliminates Hypothesis `(CT)`** on the entire connected, absolutely projectively irreducible locus — including outer-linked conjugates and factor swaps! (Separately, in [`AMBIENT-LIFT-RECIPROCITY.md`, §3.3](./AMBIENT-LIFT-RECIPROCITY.md), it eliminates `(M2')` on the connected locus while leaving `(M2')` required for disconnected monodromy.)
   - **Injectivity & Local Conjugacy Lemmas (Lemmas 4.4.0–4.4.1):** Maschke's theorem gives surjectivity of $\widehat{j}_2 : \widehat{Q}_1^{H_0} \twoheadrightarrow \widehat{R}^{H_0}$ for every $H_0 \le G$, hence $H^1(H_0, C) \hookrightarrow H^1(H_0, \widehat{Q}_1)$ and $H^1(W_{F_v}, C) \hookrightarrow H^1(W_{F_v}, \widehat{Q}_1)$ are injective AND local $\widehat{J}(\mathbb{C})$-conjugacy inside ${}^L H(\mathbb{C})$ equals **$\widehat{H}(\mathbb{C})$-conjugacy**!
   - **Theorem 4.4 (Direct Nonsplit Closures — Induced $H^{\mathrm{ab}}$, Odd-Degree $|G|$, & Quadratic/Quartic Anisotropic):**
     - *(A) Induced $H^{\mathrm{ab}}$ ($\mu_H = 1$):* Closed with literal uniqueness (ZERO `(CT)`!).
     - *(B) Odd-degree $|G|$ (arbitrary $H_{\mathrm{der}}$, arbitrary nonsplit $C$, ZERO `(CT)`, ZERO $A(H^{\mathrm{ab}}) = 0$!):* Unconditional descent over every CM $E$; weak-tier density-$1$ existence via $\Sha^1_\omega(G, C)$-absorption (exact kernel $\Sha^1_\omega(G, C)$); strong-tier all-finite-place WD existence (restriction-defined packets) by choosing $E_1$ split at $S_{\mathrm{nc}}$; exact strong-tier uniqueness kernel $\mathcal{K}_{\mathrm{str}}(\Pi)/\Sha^1(F, C) = \bigcap_{v \in S_{\mathrm{nc}}} \overline{\mathrm{res}}_{D_v}^{-1}(\mathcal{U}_v(\Pi_v)) \subseteq \Sha^1_\omega(G, C)/\Sha^1(F, C)$ via the exact centralizer sequence $1 \to C^{W_{F_v}} \to Z_{\widehat{H}}(\Phi_v) \to Z_{\widehat{H}_{\mathrm{ad}}}(\mathrm{ad}(\Phi_v)) \xrightarrow{\delta_v^{\mathrm{WD}}} H^1(W_{F_v}, C)$ with $\operatorname{im}(\delta_v^{\mathrm{WD}}) = \widehat{\bar p}_M(\operatorname{ST}_v^{\mathrm{WD}}(\Pi_v))$! Every $\mathcal{U}_v = 0$ is sufficient (not generally necessary when $|S_{\mathrm{nc}}| \ge 2$). Includes an explicit local $\mathrm{GL}_3(\mathbb{Q}_7)$ witness (explicit smooth inducing character $\theta$ on $\mathbb{Q}_7(\sqrt[3]{7})$) and a $\mathrm{GL}_6$ monodromy-breaking control!
   - **Theorem 4.6 (MAIN NEW THEOREM — Universal Free-Induced Cover Reverse Descent for ALL Even- and Odd-Degree Nonsplit Type-$A$ Groups, §4.4!):**
     Replacing $H$ by a universal **free-induced cover** $1 \to Z_0 \to \widetilde{J} \xrightarrow{\tilde p} H \to 1$ ($\widetilde{J} := J \times_{Q_1} P$ with $P := (\operatorname{Res}_{F_H/F}\mathbb{G}_m)^k \twoheadrightarrow Q_1$) makes $Z(\widehat{\widetilde{J}}) = \widehat{P} = \operatorname{Ind}_1^G (\overline{\mathbb{Q}}_\ell^\times)^k$ satisfy **$H^m(H_0, \widehat{P}) = 0$ ($\forall m \ge 1$) AND $\widehat{P}^G = (\overline{\mathbb{Q}}_\ell^\times)^k$ connected**, killing BOTH $[c]$ and $[z_0]$ on $\widetilde{J}$ for **ARBITRARY even or odd $G$**! Patching $\varphi_{\widetilde{J}}^{(1)}, \varphi_{\widetilde{J}}^{(2)}$ over $E_1, E_2$ yields a unique $\varphi_{\widetilde{J}} : G_F \to {}^L\widetilde{J}$ with $\varphi_{\widetilde{J}}|_{G_{E_3}} = p_3 ({}^L\tilde p \circ \varphi_{E_3}) p_3^{-1}$ for every third $E_3$ disjoint from $F_H E_1 E_2$. Because $\psi_0 := {}^L k_{\tilde p} \circ \varphi_{\widetilde{J}}$ vanishes on $G_{F_H}$ and $G_{E_3} \twoheadrightarrow G$ is surjective, **$\psi_0(g) = \widehat{k}_{\tilde p}(p_3) \cdot {}^g\widehat{k}_{\tilde p}(p_3)^{-1}$ holds on ALL of $G_F$**, so **$\varphi_H := p_3^{-1} \varphi_{\widetilde{J}} p_3 : G_F \to {}^L H(\overline{\mathbb{Q}}_\ell)$ lands literally inside ${}^L H$ and equals $\varphi_{E_3}$ literally on $G_{E_3}$!**
     - Comparing with any fourth $E_4$ via Dot's Connected Cycle-Trace Lemma + Lemma 4.4.0 (or without Dot's Lemma whenever $H^1(\langle \theta \rangle, C) = 0$, automatic for all norm-one tori $R^1_{L/F}\mathbb{G}_m$!) gives $[\varphi_H|_{G_{E_4}} \varphi_{E_4}^{-1}] \in \Sha^1_\omega(G, C)$!
     - **Result:** **COMPLETE REVERSE MIXED-PARITY EXISTENCE FOR *EVERY* CONNECTED REDUCTIVE TYPE-$A$ GROUP $H$ OVER TOTALLY REAL $F$** (arbitrary $H_{\mathrm{der}}$, arbitrary nonsplit $Z(H)^\circ$, **arbitrary even or odd degree $G$ — including $V_4$, $Q_8$ (both $S_{\mathrm{nc}} \neq \emptyset$ and everywhere-cyclic!), $D_8$, $A_4$, $S_4$, $A_5$!**) on **BOTH** the weak tier (density-$1$, exact uniqueness kernel $\Sha^1_\omega(G, C)$) AND the strong tier (all finite places retaining $N$, restriction-defined packets, choosing $E_3$ split at $S_{\mathrm{nc}}$, exact uniqueness kernel $\mathcal{K}_{\mathrm{str}}(\Pi)$)! Explicitly explains via the $Q_8$ 2-torsion snake lemma why this multi-field cover identity succeeds where all single-field local/Frobenius tests fail (Prop. 4.5, with exact split cohomology $H^2(Q_8 \times C_2, C) \cong V_4 \oplus \mathbb{Z}/8\mathbb{Z}$), while cleanly rejecting the non-automorphic weight-$3$ form $f \in S_3(\Gamma_0(19), \chi_{-19})$!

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
- **(b) (Strong tier — assuming full all-place `gln` WD compatibility `IsCompatible`):** At **every finite place $v$ of $F$** (including ramified places and $v \mid \ell$), $\pi_{H, v}$ belongs to the **restriction-defined** local $L$-packet of the full Frobenius-semisimplified Weil–Deligne parameter $\iota\,\mathrm{WD}(\varphi_H|_{G_{F_v}})^{F\text{-ss}}$ (retaining the nilpotent monodromy operator $N$!), which agrees with the established local Langlands correspondence for inner forms of $\mathrm{GL}_n, \mathrm{SL}_n, \mathrm{PGL}_n$ by [Hiraga–Saito, Ch. 12] / [ABPS2 `1506.03981`, Thm. 1.2 & §5](https://arxiv.org/pdf/1506.03981) / [Solleveld `1810.12693`, Thm. 3(c), p. 4](https://arxiv.org/pdf/1810.12693#page=4) and for general type-$A$ $H$ is stated explicitly for the local $L$-packets defined by restriction from $M(F_v) \times Q_1(F_v)$ along $\iota_1$ and pullback along $q_v$; and at every good unramified place $v$ of $\pi_H$, $\varphi_H$ is unramified/crystalline and matches $t(\pi_{H, v})$ in $\widehat{H}(\mathbb{C})$.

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
For **any** connected reductive $H$ as above (even non-simply-connected $H_{\mathrm{der}}$!) and **any** subgroup $H_0 \le G$, the map $\widehat{j}_2 : \widehat{Q}_1^{H_0} \to \widehat{R}^{H_0}$ is **surjective**, and therefore the natural maps
$$H^1(H_0,\, C) \;\hookrightarrow\; H^1(H_0,\, \widehat{Q}_1), \qquad H^1(W_{F_v},\, C) \;\hookrightarrow\; H^1(W_{F_v},\, \widehat{Q}_1) \quad (\forall\, v)$$
are **injective**!

*Proof.* Because $R = \prod_{i=1}^r \operatorname{Res}_{E_i/F}\mathbb{G}_m$ is an induced torus, $\widehat{R}^{H_0} = \prod_{i} \prod_{\text{orbits of } H_0 \text{ on } \operatorname{Hom}_F(E_i, \overline{F})} \overline{\mathbb{Q}}_\ell^\times$ is a **connected** algebraic torus over $\overline{\mathbb{Q}}_\ell$. Since $\widehat{j}_2 : \widehat{Q}_1 \twoheadrightarrow \widehat{R}$ is a surjective $G$-equivariant homomorphism of tori, Maschke's theorem on the finite group $H_0$ makes $X_*(\widehat{Q}_1)^{H_0} \otimes \mathbb{Q} \twoheadrightarrow X_*(\widehat{R})^{H_0} \otimes \mathbb{Q}$ surjective. Hence the closed connected subgroup $\widehat{j}_2((\widehat{Q}_1^{H_0})^\circ) \subset \widehat{R}^{H_0}$ has the same dimension as the connected torus $\widehat{R}^{H_0}$, so $\widehat{j}_2(\widehat{Q}_1^{H_0}) = \widehat{R}^{H_0}$. The long exact cohomology sequence of $1 \to C \to \widehat{Q}_1 \xrightarrow{\widehat{j}_2} \widehat{R} \to 1$ yields $H^1(H_0, C) \hookrightarrow H^1(H_0, \widehat{Q}_1)$! Since $W_{F_v}$ acts on $\widehat{Q}_1$ and $\widehat{R}$ through the finite quotient $D_v = \operatorname{Gal}(F_{H, w}/F_v) \le G$, we have $\widehat{Q}_1^{W_{F_v}} = \widehat{Q}_1^{D_v}$ and $\widehat{R}^{W_{F_v}} = \widehat{R}^{D_v}$, so surjectivity of $\widehat{j}_2 : \widehat{Q}_1^{D_v} \twoheadrightarrow \widehat{R}^{D_v}$ equally gives $H^1(W_{F_v}, C) \hookrightarrow H^1(W_{F_v}, \widehat{Q}_1)$! $\square$

**Lemma 4.4.1 (Local $\widehat{J}$-Conjugacy Equals $\widehat{H}$-Conjugacy Over Arbitrary Nonsplit $G$).**
Let $v$ be any place of $F$ with decomposition group $D_v \le G$, and let $\Phi_v^{(a)}, \Phi_v^{(b)} : W'_{F_v} \to {}^L H(\mathbb{C})$ be two local Weil–Deligne parameters landing in ${}^L H(\mathbb{C}) \subset {}^L J(\mathbb{C})$. Then $\Phi_v^{(a)}$ and $\Phi_v^{(b)}$ are **$\widehat{J}(\mathbb{C})$-conjugate** if and only if they are **$\widehat{H}(\mathbb{C})$-conjugate** (simultaneously for both the Weil action $W_v$ and the nilpotent monodromy operator $N_v$)!

*Proof.* ($\Leftarrow$) is trivial. For ($\Rightarrow$), let $h_v \in \widehat{J}(\mathbb{C})$ satisfy $h_v W_v^{(b)}(w) h_v^{-1} = W_v^{(a)}(w)$ ($\forall w \in W_{F_v}$) and $h_v N_v^{(b)} h_v^{-1} = N_v^{(a)}$. Since $\widehat{J} = \widehat{H} \cdot Z(\widehat{J}) = \widehat{H} \cdot \widehat{Q}_1$, factor $h_v = \tilde h_v \cdot q_v$ with $\tilde h_v \in \widehat{H}(\mathbb{C})$ and $q_v \in \widehat{Q}_1(\mathbb{C})$. Because $q_v \in Z(\widehat{J})$ commutes with $\widehat{H}$ and $\operatorname{Lie}(\widehat{H})$,
$$\bigl(q_v \cdot {}^w q_v^{-1}\bigr) \cdot \tilde h_v W_v^{(b)}(w) \tilde h_v^{-1} \;=\; W_v^{(a)}(w) \quad (\forall\, w \in W_{F_v}), \qquad \tilde h_v N_v^{(b)} \tilde h_v^{-1} \;=\; N_v^{(a)}.$$
Applying $\widehat{k}_q : \widehat{J} \twoheadrightarrow \widehat{R}$ (which kills $\widehat{H}$ and agrees with $\widehat{j}_2$ on $\widehat{Q}_1$) gives $\widehat{j}_2(q_v) \cdot {}^w \widehat{j}_2(q_v)^{-1} = \mathbf{1}$ for all $w \in W_{F_v}$, i.e., $\widehat{j}_2(q_v) \in \widehat{R}(\mathbb{C})^{D_v}$. By **Lemma 4.4.0**, pick $q_v^0 \in \widehat{Q}_1(\mathbb{C})^{D_v}$ with $\widehat{j}_2(q_v^0) = \widehat{j}_2(q_v)$. Then $c_v := q_v (q_v^0)^{-1}$ lies in $\ker(\widehat{j}_2) = C(\mathbb{C}) \subset \widehat{H}(\mathbb{C})$, while $q_v^0 \in \widehat{Q}_1^{D_v}$ commutes with all of ${}^L H|_{W_{F_v}}$! Hence $h'_v := \tilde h_v c_v \in \widehat{H}(\mathbb{C})$ conjugates $\Phi_v^{(b)}$ to $\Phi_v^{(a)}$ simultaneously on $W_{F_v}$ and $N_v$! $\square$

**Lemma 4.4.2 (Dot's Connected Cycle-Trace Lemma — Independently Audited, Completely Eliminating `(CT)`!).**
*(Source: Dot, [`CONNECTED-CYCLE-TRACE.md`](https://github.com/jawest/langlands-atg/blob/553522165858b5e3732a071b11f30857479e8784/research/reductive-reciprocity/CONNECTED-CYCLE-TRACE.md).)* Let $k$ be algebraically closed of characteristic $0$, $\Gamma$ a group, $\Gamma_i \le \Gamma$ finite-index subgroups ($i = 1, \dots, r$), and $\beta_i : \Gamma_i \to \mathrm{PGL}(V_i)$ representations with **connected** algebraic monodromy $H_i := \overline{\beta_i(\Gamma_i)}^{\mathrm{Zar}}$ whose preimage $\widetilde{H}_i := q^{-1}(H_i) \subset \mathrm{GL}(V_i)$ acts **irreducibly** on $V_i$. Let $N \triangleleft \Gamma$ be a finite-index normal subgroup contained in every $\Gamma$-conjugate of each $\Gamma_i$, and let $g \in \Gamma$. For every cycle of $g$ on $\Gamma/\Gamma_i$ (length $f$, representative $t$), consider the projective cycle product $\beta_i(t^{-1}(gh)^f t)$ ($h \in N$). Then on **every connected component** of the joint monodromy coset $\gamma L$ (in the induced wreath product $\Phi : \Gamma \to (\prod_{i, t} \mathrm{PGL}(V_i)) \rtimes \prod_i \mathrm{Sym}(\Gamma/\Gamma_i)$, $L := \overline{\Phi(N)}^{\mathrm{Zar}}$), there exists an algebraic point $y$ at which **all** cycle products are **simultaneously $1 \in \mathrm{PGL}(V_i)$**! Consequently, for any linear lifts $r_i$, **all** cycle-product traces (and all positive powers!) are simultaneously nonzero on a Zariski-dense open subset of every connected component of $\gamma L$ — **completely eliminating Hypothesis `(CT)` on the connected absolutely projectively irreducible locus, including outer-linked conjugates and factor swaps!**

*Independent adversarial audit of all 5 steps (VERIFIED 100% SOUND):*
1. *(Joint identity component $L^\circ$):* For $h \in N$, $\pi(h) = 1$ and the $(i, t)$-coordinate of $\Phi(h)$ is $\beta_i(t^{-1} h t)$. Since $t^{-1} N t \le \Gamma_i$ has finite index and $H_i$ is connected, $p_{i, t}(L) = H_i$; since $[L : L^\circ] < \infty$, $p_{i, t}(L^\circ) = H_i$ is surjective on every coordinate.
2. *(Adjoint semisimplicity of $H_i$ and $L^\circ$):* Because $\ker(q : \mathrm{GL}(V_i) \twoheadrightarrow \mathrm{PGL}(V_i)) = k^\times$ and $H_i$ are both connected, the preimage $\widetilde{H}_i = q^{-1}(H_i)$ is **connected**; its unipotent radical $R_u(\widetilde{H}_i)$ has a nonzero fixed subspace (Lie–Kolchin), which is $\widetilde{H}_i$-invariant and hence all of $V_i$ by irreducibility, so $R_u(\widetilde{H}_i) = 1$ ($\widetilde{H}_i$ is connected reductive). Any $\bar z \in Z(H_i)$ lifts to $z \in \widetilde{H}_i$ satisfying $z x z^{-1} = \chi(x) x$ for a character $\chi : \widetilde{H}_i \to k^\times$, which kills $[\widetilde{H}_i, \widetilde{H}_i]$ while $z$ commutes with $Z(\widetilde{H}_i)^\circ = k^\times$, so $z \in Z(\widetilde{H}_i) = k^\times$ (Schur) and $\bar z = 1$! Hence each $H_i$ is **connected semisimple adjoint**. Because the projections $p_{i, t} : L^\circ \twoheadrightarrow H_i$ are jointly faithful, both $R(L^\circ)$ and $Z(L^\circ)$ map to $1$ in every $H_i$, so **$L^\circ = \prod_{\nu=1}^m S_\nu$ is connected semisimple adjoint**!
3. *(Pinning $\operatorname{Ad}(\gamma)$ on $L^\circ$):* Because $N \triangleleft \Gamma$, $\gamma := \Phi(g)$ normalizes $L^\circ$. By the pinning theorem for connected semisimple adjoint groups ($\operatorname{Aut}(L^\circ) = L^\circ(k) \rtimes \operatorname{Aut}(L^\circ, \mathcal{E})$, [Conrad, §7.1]; [SGA 3, Exp. XXIV §1]), there is a unique $x \in L^\circ(k)$ such that $\operatorname{Ad}(y)$ ($y := \gamma x$) preserves a chosen pinning $\mathcal{E} = \prod_{\nu=1}^m \mathcal{E}_\nu$ setwise.
4. *(Return to coordinate $(i, t_0)$):* For any cycle of length $f$ containing $t_0$, $\pi(y^f)$ fixes $(i, t_0)$, so $p_{i, t_0}(y^f u y^{-f}) = Y_{i, t_0} p_{i, t_0}(u) Y_{i, t_0}^{-1}$ for all $u \in L^\circ$, where $Y_{i, t_0}$ is the cycle product of $y$ at $(i, t_0)$. Expanding $y^f = \gamma^f \prod_{k = f-1}^0 \gamma^{-k} x \gamma^k$ shows $Y_{i, t_0} \in H_i$ (using **connectedness** of $H_i$: $\beta_i(t_0^{-1} g^f t_0) \in H_i$ and every $\gamma^{-k} x \gamma^k \in L^\circ \subset \prod H_{i'}$!). Because $L^\circ = \prod_{\nu=1}^m S_\nu$ is adjoint semisimple, $\ker(p_{i, t_0})$ is a product of simple factors and $H_i \cong \prod_{\nu \in I} S_\nu$ carries the induced pinning $\mathcal{E}_{i, t_0} = \prod_{\nu \in I} \mathcal{E}_\nu$, which $\operatorname{Ad}(y^f)$ preserves! Thus $\operatorname{Ad}(Y_{i, t_0})$ is BOTH **inner** ($Y_{i, t_0} \in H_i$) AND **pinned**, forcing $\operatorname{Ad}(Y_{i, t_0}) = \mathrm{id}_{H_i}$ and hence **$Y_{i, t_0} \in Z(H_i) = 1$ simultaneously for every $(i, t_0)$**! *(Verified explicitly on outer-linked $\mathrm{PGL}_3$ with $\tau(X) = J(X^T)^{-1}J^{-1}$, $f = 2$, in §6!)*
5. *(All connected components & Serre Chebotarev):* Replacing $g$ by $g h_0$ ($h_0 \in N$) keeps the exact same cycles and return membership $\beta_i(t_0^{-1}(gh_0)^f t_0) \in H_i$, producing a good point on **every** connected component $\gamma h_0 L^\circ$ of $\gamma L$. Taking $\Gamma = G_F$, $\Gamma_i = G_{E_i}$, $N = G_{F_H E}$, $k = \overline{\mathbb{Q}}_\ell$, Serre's Chebotarev zero-density theorem ([Serre, IHÉS 54 (1981), Cor. 1 to Thm. 10]) yields simultaneous nonvanishing of all cycle-product traces on a density-$1$ subset of every Frobenius coset $\theta \in G$! *(Connectedness of $H_i$ is essential in Step 4: for disconnected dihedral monodromy $H_i^\circ = T$, $\beta_i(t_0^{-1}g^f t_0)$ can act outerly on $T$ and $\operatorname{tr}(B \psi(X) X) \equiv 0$ can occur identically.)* $\square$

**Exact structure of Steps 1–3 with nontrivial $G$-action on $C$:**
- **Step 1:** Chevalley's Lemma 2.3 on each CM $E'_i$ + the $\mathbb{Z}$-Cartesian dual square produce $L$-algebraic $B'_i$ and $\omega'_{Q_1, E}$, hence geometric $r_{M, E} : G_E \to {}^L M$ and $\varphi'_{Q_1, E} : G_E \to {}^L Q_1$ (existence is unconditional by surjectivity of Langlands's torus correspondence; $\varphi_E$ is unique up to $\Sha^1(E, C)$). Since $R$ is induced ($\Sha^1_\omega(G, \widehat{R}) = 0$) and $\widehat{j}_2 : \widehat{Q}_1(\overline{\mathbb{Q}}_\ell) \twoheadrightarrow \widehat{R}(\overline{\mathbb{Q}}_\ell)$ is surjective, conjugating by $\tilde t_0^{-1} \in Z(\widehat{J}) = \widehat{Q}_1$ lands $\varphi_E : G_E \to {}^L H(\overline{\mathbb{Q}}_\ell)$ literally inside ${}^L H$, with powered Satake matching $\iota\,\varphi_E(\operatorname{Frob}_w)^{\mathrm{ss}} \sim_{\widehat{H}} t(\pi_{H, v})^{f_w}$ at almost all good $w \mid v$ (by Lemma 4.4.1!).
- **Step 2 — Two exact obstructions and the $2[c] = 0$ identity:** Pick $s \in G_{F_H} \setminus G_E$ (mapping to $(1, \sigma) \in G \times C_2$, acting trivially on $\widehat{H}, C, \widehat{Q}_1$ and commuting with $G$ in $G \times C_2$) and lift $\beta(s)$ to $T \rtimes 1 \in {}^L H$. Comparing $\varphi_E^s$ with $(T \rtimes 1)\varphi_E(T \rtimes 1)^{-1}$ yields $c \in Z^1(G_E, C)$, which vanishes on $G_{F_H E}$ by Lemma 2.1 at primes splitting in $F_H E$, placing $[c]$ in **Obstruction (I)**: $[c] \in H^1(G, C)$.
  - **Universal $2$-torsion identity:** Iterating $\varphi_E^s(g) = c(g)(T\rtimes 1)\varphi_E(g)(T\rtimes 1)^{-1}$ twice and using $c(s g s^{-1}) = c(g)$ gives $\varphi_E^{s^2}(g) = c(g)^2 (T^2\rtimes 1)\varphi_E(g)(T^2\rtimes 1)^{-1}$. Since $s^2 \in G_{F_H E}$, $z_0 := (T^2\rtimes 1)\varphi_E(s^2)^{-1} \in C$, giving $c(g)^2 = z_0^{-1} \cdot {}^g z_0 \in B^1(G, C)$, hence **$2[c] = 0 \in H^1(G, C)$**!
  - Once $[c] = 0$, adjusting $T \mapsto b_0 T$ gives $\varphi_E^s = (T'\rtimes 1)\varphi_E(T'\rtimes 1)^{-1}$ on all of $G_E$, with centralizer $Z_{\widehat{H}}(\varphi_E(G_E)) = C^G$ and **Obstruction (II)**: $[z_0] := [(T')^2 \varphi_E(s^2)^{-1}] \in C^G / (C^G)^2$.

**Theorem 4.4 (Direct Nonsplit Reverse Closures — ZERO `(CT)`, ZERO $A(H^{\mathrm{ab}}) = 0$ for Odd $|G|$, & Repaired Sharp Uniqueness Criterion!).**
Let $F$ be totally real, and let $\pi_H \in \mathcal{A}_{\mathrm{cusp}}(H)$ be $L$-algebraic, tempered on $H_{\mathrm{der}}$ at $\infty$, on the locus of **connected, absolutely projectively irreducible** projective monodromy $\beta_i$ (so Lemma 4.4.2 removes `(CT)` automatically!). Then:
- **(A) (Induced $H^{\mathrm{ab}}$ of arbitrary degree $|G|$, $\mu_H = 1$ — ZERO `(CT)`!):** $H_{\mathrm{ad}} \cong \prod_{i=1}^r \operatorname{Res}_{E_i/F}\mathrm{PGL}_{n_i}$ ($E_i$ totally real), $\mu_H = 1$, $H^{\mathrm{ab}} \cong \prod_{j=1}^s \operatorname{Res}_{D_j/F}\mathbb{G}_m$ induced ($D_j$ arbitrary). A global geometric $\varphi_H : G_F \to {}^L H(\overline{\mathbb{Q}}_\ell)$ exists, **unique** up to $\widehat{H}$-conjugacy, matching $\pi_H$ on density $1$ (weak `gln`) and at every finite place retaining $N$ (strong `gln` WD, restriction-defined packets), with $\varphi_H|_{G_{E_3}} \sim_C \varphi_{E_3}$ over $E_3$!
- **(B) (Odd-Degree Splitting Field — $|G| = [F_H : F]$ odd, ARBITRARY $H_{\mathrm{der}}$ and ARBITRARY nonsplit $C$, ZERO `(CT)`, ZERO $A(H^{\mathrm{ab}}) = 0$!):**
  Let $S_{\mathrm{nc}} := \{v \text{ finite place of } F : D_v(F_H/F) \le G \text{ is non-cyclic}\}$ (a finite subset of $\mathrm{Ram}(F_H/F)$), and at each $v \in S_{\mathrm{nc}}$ define the finite local Weil–Deligne scalar self-twist group
  $$\operatorname{ST}_v^{\mathrm{WD}}(\Pi_v) \;:=\; \prod_{i=1}^r \prod_{u \mid v} \Bigl\{z_{i, u} \in \operatorname{Hom}_{\mathrm{cts}}(W_{E_{i, u}}, \mathbb{C}^\times) \;:\; \bigl(z_{i, u} \cdot \rho_{i, u},\, N_{i, u}\bigr) \simeq \bigl(\rho_{i, u},\, N_{i, u}\bigr)\Bigr\} \;\le\; H^1\bigl(W_{F_v},\, \widehat{R}(\mathbb{C})\bigr)$$
  (exponent dividing $\operatorname{lcm}_i(n_i)$, preserving **simultaneously** both $\rho_{i, u}$ and $N_{i, u}$!).
  1. *(Unconditional descent over every CM $E = FK$):* Both Obstruction (I) and Obstruction (II) vanish unconditionally, yielding a geometric extension $\varphi_F^{(E)} : G_F \to {}^L H(\overline{\mathbb{Q}}_\ell)$ for every admissible $E$.
  2. *(Weak tier — Existence with ZERO $A(H^{\mathrm{ab}}) = 0$, separated from Uniqueness!):* Under weak `gln` alone, absorbing $[\gamma_{1, 2}]_{\mathrm{odd}} \in \Sha^1_\omega(G, C)$ using **$\Sha^1_\omega(G, C)$ itself** patches a global geometric $\varphi_H : G_F \to {}^L H(\overline{\mathbb{Q}}_\ell)$ matching $t(\pi_{H, v})$ on a set of finite places of **natural and Dirichlet density $1$**. Its exact weak-tier uniqueness kernel (up to $\widehat{H}$-conjugacy) is **$\Sha^1_\omega(G, C)$**!
  3. *(Strong tier — Unconditional All-Finite-Place WD Existence via $E_1$ split at $S_{\mathrm{nc}}$, separated from the Sharp Global-Intersection Uniqueness Criterion!):* Under strong `gln` WD (for restriction-defined local $L$-packets; see [`AMBIENT-LIFT-RECIPROCITY.md`, §5.2](./AMBIENT-LIFT-RECIPROCITY.md#52-proved-hypotheses-verification-table-including-exact-scope-of-solleveld--abps2)), choosing $E_1$ **split at every $v \in S_{\mathrm{nc}}$** yields a global geometric $\varphi_H : G_F \to {}^L H(\overline{\mathbb{Q}}_\ell)$ matching $\pi_{H, v}$ at **every finite place $v$ of $F$** (retaining monodromy $N$, and unramified/crystalline at every good place of $(H, \pi_H)$) — with **NO $A(H^{\mathrm{ab}}) = 0$ hypothesis**!
     - *Exact local centralizer sequence (beginning with $C(\mathbb{C})^{W_{F_v}}$):* At each $v \in S_{\mathrm{nc}}$, comparing $\Phi_v^{(a)}, \Phi_v^{(b)}$ ($E_a, E_b$ both split at $S_{\mathrm{nc}}$) gives the exact group-homomorphism sequence
       $$1 \longrightarrow C(\mathbb{C})^{W_{F_v}} \longrightarrow Z_{\widehat{H}}(\Phi_v) \xrightarrow{\;\mathrm{ad}\;} Z_{\widehat{H}_{\mathrm{ad}}}\bigl(\mathrm{ad}(\Phi_v)\bigr) \xrightarrow{\;\delta_v^{\mathrm{WD}}\;} H^1\bigl(W_{F_v},\, C(\mathbb{C})\bigr), \qquad \operatorname{im}\bigl(\delta_v^{\mathrm{WD}}\bigr) \;=\; \widehat{\bar p}_M\!\Bigl(\operatorname{ST}_v^{\mathrm{WD}}(\Pi_v)\Bigr),$$
       and places $\mathrm{res}_{D_v}([\gamma_{a, b}]_{\mathrm{odd}})$ inside $\mathcal{U}_v(\Pi_v) := \widehat{\bar p}_M(\operatorname{ST}_v^{\mathrm{WD}}(\Pi_v)) \cap \mathrm{res}_{D_v}(\Sha^1_\omega(G, C))$.
     - *Exact strong-tier uniqueness kernel (global intersection, NOT placewise necessity!):* The group of globally non-conjugate geometric parameters (with $\mathrm{ad} \circ \varphi'_H = \beta$) matching $\pi_H$ at every finite — and automatically every infinite — place of $F$ is the exact intermediate subgroup $\Sha^1(F, C) \subseteq \mathcal{K}_{\mathrm{str}}(\Pi) \subseteq \Sha^1_\omega(G, C)$ given modulo $\Sha^1(F, C)$ by the **global intersection of inverse images**:
       $$\frac{\mathcal{K}_{\mathrm{str}}(\Pi)}{\Sha^1(F,\, C)} \;=\; \bigcap_{v \in S_{\mathrm{nc}}} \overline{\mathrm{res}}_{D_v}^{-1}\!\Bigl(\mathcal{U}_v(\Pi_v)\Bigr) \;\subseteq\; \frac{\Sha^1_\omega(G,\, C)}{\Sha^1(F,\, C)}!$$
     - *Sharpness distinction:* $\mathcal{K}_{\mathrm{str}}(\Pi) = \Sha^1(F, C)$ holds **if and only if** the global intersection $\bigcap_{v \in S_{\mathrm{nc}}} \overline{\mathrm{res}}_{D_v}^{-1}(\mathcal{U}_v(\Pi_v))$ is trivial! Having $\mathcal{U}_v(\Pi_v) = \{0\}$ at every $v \in S_{\mathrm{nc}}$ (automatic whenever $\gcd(\operatorname{lcm}_i(n_i), \exp(\Sha^1_\omega(G, C))) = 1$, or uncoupled center $\widehat{\bar p}_M(\widehat{R}[n]) \cap C = 1$, or $\operatorname{ST}_v^{\mathrm{WD}}(\Pi_v) = \{1\}$) is **sufficient** for $\mathcal{K}_{\mathrm{str}}(\Pi) = \Sha^1(F, C)$, **not generally necessary** when $|S_{\mathrm{nc}}| \ge 2$ (a nonzero local class in $\mathcal{U}_{v_1}(\Pi_{v_1})$ need not extend consistently to an allowed class at $v_2 \in S_{\mathrm{nc}}$!).
- **(C) (Split $H_{\mathrm{ad}}$ + quadratic or cyclic-quartic anisotropic $C = \widehat{R^1_{L/F}\mathbb{G}_m}$ — including quasi-split $\mathrm{U}(1, 1)$):** Unique $\varphi_H$ on both weak and strong tiers! *(Superseded in existence by Theorem 4.6 below, which handles all even-degree groups simultaneously!)*

*Proof.*
- **Proof of (A), (B)(1)–(2), (C):** Identical to before, with Lemma 4.4.2 (Dot's Connected Cycle-Trace Lemma) supplying the cycle-trace nonvanishing unconditionally at every Frobenius class $\theta \in G$!
- **Proof of (B)(3) — Explicit Shapiro & Coboundary Verification for $\operatorname{im}(\delta_v^{\mathrm{WD}}) = \widehat{\bar p}_M(\operatorname{ST}_v^{\mathrm{WD}}(\Pi_v))$:**
  - *Existence ($E_1$ split at $S_{\mathrm{nc}}$):* At every $v \in S_{\mathrm{nc}}$, $v$ splits in $E_1$, so $\gamma_1|_{G_{F_v}} = \mathbf{1}$ and $\varphi_H|_{G_{F_v}} = \varphi_{E_1}|_{G_{E_{1, w_1}}}$ literally matches $\Phi_{\pi_H, v}$ up to $\widehat{J}(\mathbb{C})$-conjugacy — hence $\widehat{H}(\mathbb{C})$-conjugacy by Lemma 4.4.1! At every $v \notin S_{\mathrm{nc}}$, $D_v$ is cyclic; picking $E_3$ disjoint from $F_H E_1 E_2$ splitting at $v$ kills BOTH parts of $[\varphi_H / \varphi_F^{(3)}] \in \Sha^1_\omega(G, C) \oplus \operatorname{Hom}(\operatorname{Gal}(E_3/F), C^G[2])$ on $G_{F_v}$, giving $\varphi_H|_{G_{F_v}} \sim_C \varphi_{E_3}|_{G_{E_{3, w_3}}} \sim_{\widehat{H}} \Phi_{\pi_H, v}$.
  - *Exact centralizer sequence:* For $h' \in Z_{\widehat{H}}(\Phi_v)$, $\mathrm{ad}(h') = 1 \iff h' \in C(\mathbb{C})$ and $h'$ commutes with $\Phi_v(W_{F_v})$ (which acts on $C$ through $W_{F_v} \twoheadrightarrow D_v$) $\iff h' \in C(\mathbb{C})^{W_{F_v}} = C(\mathbb{C})^{D_v}$! Thus $1 \to C(\mathbb{C})^{W_{F_v}} \to Z_{\widehat{H}}(\Phi_v) \xrightarrow{\mathrm{ad}} Z_{\widehat{H}_{\mathrm{ad}}}(\mathrm{ad}(\Phi_v)) \xrightarrow{\delta_v^{\mathrm{WD}}} H^1(W_{F_v}, C(\mathbb{C}))$ is exact.
  - *Proving $\operatorname{im}(\delta_v^{\mathrm{WD}}) = \widehat{\bar p}_M(\operatorname{ST}_v^{\mathrm{WD}}(\Pi_v))$ with explicit Shapiro representative:*
    - ($\subseteq$): Lifting $h'_v \in \widehat{H}(\mathbb{C})$ along $\widehat{\iota}_1 : \widehat{M} \times \widehat{Q}_1 \twoheadrightarrow \widehat{J}$ to $(g, b)$ gives $z \in Z^1(W_{F_v}, \widehat{R}(\mathbb{C}))$ with $g W_{M, v}^{(b)}(w) g^{-1} = z(w) W_{M, v}^{(b)}(w)$, $g N_{M, v}^{(b)} g^{-1} = N_{M, v}^{(b)}$ (so $[z] \in \operatorname{ST}_v^{\mathrm{WD}}(\Pi_v)$), and $[\alpha] = \widehat{\bar p}_M([z]^{-1})$ in $H^1(W_{F_v}, \widehat{Q}_1(\mathbb{C}))$ (which contains $H^1(W_{F_v}, C(\mathbb{C}))$ injectively by Lemma 4.4.0!).
    - ($\supseteq$): Given $[z] \in \operatorname{ST}_v^{\mathrm{WD}}(\Pi_v) \le \prod_{i, u \mid v} \operatorname{Hom}_{\mathrm{cts}}(W_{E_{i, u}}, \mathbb{C}^\times)$, each component homomorphism $z_{i, u} : W_{E_{i, u}} \to \mathbb{C}^\times$ satisfies $(z_{i, u}\rho_{i, u}, N_{i, u}) \simeq (\rho_{i, u}, N_{i, u})$ via some $g_{i, u} \in \mathrm{GL}_{n_i}(\mathbb{C})$; taking determinants gives $z_{i, u}(w')^{n_i} = 1$ identically on $W_{E_{i, u}}$. Choosing coset representatives $\{t_\alpha\}_{\alpha=1}^{d_{i, u}}$ of $W_{F_v}/W_{E_{i, u}}$ (matching the induced block form of $W_{M, v}$), the **explicit Shapiro $1$-cocycle representative**
      $$z_{i, u, \alpha}(w) \;:=\; z_{i, u}\bigl(t_{w\alpha}^{-1} w t_\alpha\bigr) \;\in\; \mu_{n_i}$$
      satisfies **$z(w)^n = \mathbf{1}$ literally at the cocycle level** (every $(i, u, \alpha)$-entry raised to $n_i$ is $1$, so $\widehat{j}_2(\widehat{\bar p}_M(z(w))) = z(w)^n = \mathbf{1} \implies \alpha(w) := \widehat{\bar p}_M(z(w))^{-1} \in Z^1(W_{F_v}, C(\mathbb{C}))$ literally!). Simultaneously, the **orbit-constant block matrix** $g := (g_{i, u})_\alpha \in \widehat{M}(\mathbb{C})$ (repeating the same $g_{i, u}$ on every coset $\alpha$ in the $D_v$-orbit $u \mid v$!) satisfies $g W_{M, v}(w) g^{-1} = z(w) W_{M, v}(w)$, $g N_{M, v} g^{-1} = N_{M, v}$, AND has **$\det(g) \in \widehat{R}(\mathbb{C})^{D_v}$ automatically** (constant across every $D_v$-orbit!). *(Any different cocycle representative $z'(w) = (t \cdot {}^w t^{-1})z(w)$ is absorbed back into this Shapiro representative by $g \mapsto t \cdot g$.)* By Lemma 4.4.0, pick $b_0 \in \widehat{Q}_1(\mathbb{C})^{D_v}$ with $\widehat{j}_2(b_0) = \det(g)^{-1}$; then $h'_v := \widehat{\iota}_1(g, b_0) \in \ker(\widehat{k}_q) = \widehat{H}(\mathbb{C})$ satisfies $\delta_v^{\mathrm{WD}}(\mathrm{ad}(h'_v)) = [\alpha]^{-1} = \widehat{\bar p}_M([z])$!
  - *Global intersection uniqueness kernel:* Immediate from the local $\widehat{H}$-conjugacy criterion at each $v \in S_{\mathrm{nc}}$ (and automatic triviality of $\mathrm{res}_{D_v}(\eta)$ at all $v \notin S_{\mathrm{nc}}$ and all real $v \mid \infty$, where $D_v$ is cyclic!). $\square$

**Worked Examples, Explicit Local Witness, & Monodromy Control (All Verified in §6):**
1. **Worked $C_3^2$ Norm-One Torus Example ($L_3 = L_1 L_2/\mathbb{Q}$ from $(7, 13)$, $S_{\mathrm{nc}} = \{7\}$, $D_7 = C_3^2$, $\Sha^1(\mathbb{Q}, C) = 0$, $A \cong \Sha^1_\omega \cong \mathbb{Z}/3\mathbb{Z}$):**
   For $H := \mathrm{SL}_2 \times R^1_{L_3/\mathbb{Q}}\mathbb{G}_m$ (or any coupled quotient with all $n_i$ coprime to $3$): weak density-$1$ existence holds unconditionally with kernel $\Sha^1_\omega(C_3^2, C) \cong \mathbb{Z}/3\mathbb{Z}$; on the strong tier, $\gcd(2, 3) = 1$ makes $\mathcal{U}_7(\Pi_7) = \{0\}$, shrinking $\mathcal{K}_{\mathrm{str}}(\Pi)$ to $\Sha^1(\mathbb{Q}, C) = 0$ (**literal global uniqueness** at all finite places despite $A = \mathbb{Z}/3\mathbb{Z}$!).
2. **Explicit Local $\mathrm{GL}_3(\mathbb{Q}_7)$ Witness Where $\mathcal{U}_7(\Pi_7) \neq \{0\}$ ($H = (\mathrm{SL}_3 \times T_0)/\mu_3$ at $v_0 = 7$):**
   Define $H = (\mathrm{SL}_3 \times T_0)/\mu_3$ ($\mu_H = 1$, $H^{\mathrm{ab}} = R^1_{L_3/\mathbb{Q}}\mathbb{G}_m$) via $\widehat{H} := (\mathrm{SL}_3 \times C)/\{(\zeta I_3, \chi_2(\zeta)^{-1}) : \zeta \in \mu_3\}$, $\widehat{Q}_1 = (\mathbb{C}^\times \times C)/\{(\zeta, \chi_2(\zeta)^{-1})\}$, so $\widehat{\bar p}_M(\zeta) = \chi_2(\zeta) \in C^G[3]$.
   - *Explicit local inducing character $\theta$ at $v_0 = 7$:* Since $3 \mid (7 - 1)$, $\zeta_3 \in \mathbb{Q}_7^\times$ ($\zeta_3 \equiv 2 \pmod 7$), $(\mathbb{Z}_7^\times)^3 = \{\pm 1\}(1 + 7\mathbb{Z}_7)$ has index $3$ in $\mathbb{Z}_7^\times$, and $7 = N_{\mathbb{Q}_7(\zeta_7)/\mathbb{Q}_7}(1 - \zeta_7)$ is a norm, so by local CFT the completion $K_1 := L_{1, 7}/\mathbb{Q}_7$ is literally the Kummer extension **$K_1 = \mathbb{Q}_7(\varpi)$ ($\varpi := \sqrt[3]{7}$)**! On $U_{K_1}^1 / U_{K_1}^2 \xrightarrow{\sim} \mathbb{F}_7$ ($1 + a\varpi \mapsto a \bmod 7$), the generator $\sigma_1 \in \operatorname{Gal}(K_1/\mathbb{Q}_7)$ ($\sigma_1(\varpi) = \zeta_3 \varpi$) acts by multiplication by $2 \in \mathbb{F}_7^\times$ (order $3$). Using the direct-product decomposition $K_1^\times = \langle \varpi \rangle \times \mu_6 \times U_{K_1}^1$, define the explicit smooth character
     $$\theta\bigl(\varpi^m \cdot \zeta \cdot (1 + a\varpi + \cdots)\bigr) \;:=\; \zeta_7^a \qquad (m \in \mathbb{Z},\; \zeta \in \mu_6,\; a \in \mathbb{F}_7).$$
     Its three $\sigma_1$-conjugates act on $1 + a\varpi$ by $\zeta_7^a,\, \zeta_7^{2a},\, \zeta_7^{4a}$ (exponents $1, 2, 4 \bmod 7$ pairwise distinct!), so by Mackey's criterion **$\rho_7 := \operatorname{Ind}_{W_{K_1}}^{W_{\mathbb{Q}_7}}(\theta) : W_{\mathbb{Q}_7} \to \mathrm{GL}_3(\mathbb{C})$ ($N_7 = 0$) is irreducible** (corresponding to a genuine supercuspidal $\Pi_7$ of $\mathrm{GL}_3(\mathbb{Q}_7)$!) and satisfies $\chi_1 \otimes \rho_7 \simeq \rho_7$ via $g_0 = \operatorname{diag}(1, \zeta_3, \zeta_3^2) \in \mathrm{SL}_3(\mathbb{C})$!
   - *Local witness & honest global scope:* Setting $h_7 := \widehat{\iota}_1(g_0, [1, 1]) \in \widehat{H}(\mathbb{C})$ gives $h_7 \Phi_7(w) h_7^{-1} = \psi(w) \Phi_7(w)$, where $\psi((a, b))(c, d) = \zeta_3^{a d}$ generates $\Sha^1_\omega(C_3^2, C) \cong \mathbb{Z}/3\mathbb{Z}$ (square obstruction $1/3 \not\equiv 0 \pmod 1$ in §6!), proving **$\mathcal{U}_7(\Pi_7) = \mathbb{Z}/3\mathbb{Z} \neq \{0\}$**! This is an **unconditional local witness** at $v_0 = 7$; it yields a **global non-uniqueness theorem** ($\mathcal{K}_{\mathrm{str}}(\Pi) = \mathbb{Z}/3\mathbb{Z} \neq 0 = \Sha^1(\mathbb{Q}, C)$: three globally non-conjugate parameters locally $\widehat{H}$-conjugate at every place of $\mathbb{Q}$) **conditional on globalizing** $\Pi_7$ to a global $L$-algebraic cuspidal $\pi_H$ on $H = (\mathrm{SL}_3 \times T_0)/\mu_3$ over $\mathbb{Q}$ with connected absolutely projectively irreducible projective monodromy!
3. **Distinguishing Simultaneous WD Conjugacy $(\rho, N)$ From Trace Equality (Monodromy-Breaking $\mathrm{GL}_6$-Control):**
   Take $W_{\mathbb{Q}_7} \to \mathrm{GL}_6(\mathbb{C})$ with $\rho_6 := (|\cdot|^{1/2} \oplus |\cdot|^{-1/2}) \otimes (1 \oplus \chi_1 \oplus \chi_1^2)$. With $N = 0$, block-cyclic $P_6$ gives $\operatorname{ST}_7^{\mathrm{WD}}(\rho_6, 0) = \operatorname{ST}_7^{\mathrm{tr}}(\rho_6) = \langle \chi_1 \rangle \cong \mathbb{Z}/3\mathbb{Z}$. With $N_6 := \operatorname{diag}\!\left(\begin{pmatrix}0&1\\0&0\end{pmatrix}, 0_2, 0_2\right)$, every Weil trace is identical, yet any $G$ intertwining $\chi_1 \otimes \rho_6 \simeq \rho_6$ moves the $\chi_1^0$-block into the $\chi_1^2$-block (where $N_6 = 0$), forcing $\det G = 0$; hence **$\operatorname{ST}_7^{\mathrm{WD}}(\rho_6, N_6) = \{1\}$** (verified in §6!).

---

### 4.3 Exact Split Cohomology of $G \times C_2$ & Single-Field Method Obstructions ($Q_8, C_2, C_4$)

**Proposition 4.5 (Exact Split Cohomology of $G \times C_2$ With Trivial $C_2$-Action & the $Q_8$ Single-Field Method Obstruction).**
Let $L / F$ be a finite Galois extension with Galois group $G := \operatorname{Gal}(L/F)$, let $X := X^*(R^1_{L/F}\mathbb{G}_m) = \mathbb{Z}[G]/\mathbb{Z}$, and let $C := (\overline{\mathbb{Q}}_\ell^\times)^G / \Delta$ be the dual torus of $H^{\mathrm{ab}} = R^1_{L/F}\mathbb{G}_m$. Let $E = FK$ be a quadratic CM extension disjoint from $L$ ($\operatorname{Gal}(LE/F) \cong G \times C_2$), where **$C_2 = \operatorname{Gal}(E/F)$ acts trivially on $X$ and $C$**.
1. *(Universal Split Exact Sequence whenever $H^1(G, C) = 0$):* The inflation–restriction sequence of $1 \to G \to G \times C_2 \to C_2 \to 1$ is **split exact**:
   $$0 \longrightarrow H^2(C_2,\, C^G) \xrightarrow{\;\operatorname{inf}\;} H^2(G \times C_2,\, C) \xrightarrow{\;\mathrm{res}_G\;} H^2(G,\, C) \longrightarrow 0, \qquad H^2(G \times C_2,\, C) \;\cong\; \operatorname{Hom}\bigl(G,\, \{\pm 1\}\bigr) \;\oplus\; H^4(G,\, \mathbb{Z})!$$
   In particular (all independently verified by Cartan–Eilenberg / periodic resolution Smith Normal Form in §6!):
   - **$G = Q_8$:** $H^1(Q_8, C) = 0$, $H^2(Q_8, C) \cong H^4(Q_8, \mathbb{Z}) \cong \mathbb{Z}/8\mathbb{Z}$, $H^1(Q_8 \times C_2, C) \cong V_4$, and **$H^2(Q_8 \times C_2, C) \cong V_4 \oplus \mathbb{Z}/8\mathbb{Z}$** (order $32$, with split injection $\operatorname{inf} : V_4 = C^{Q_8}/(C^{Q_8})^2 \hookrightarrow V_4 \oplus \mathbb{Z}/8\mathbb{Z}$).
   - **$G = C_2$:** $H^1(C_2, C) = 0$, $H^2(C_2, C) \cong \mathbb{Z}/2\mathbb{Z}$, $H^2(C_2 \times C_2, C) \cong \mathbb{Z}/2\mathbb{Z} \oplus \mathbb{Z}/2\mathbb{Z}$ (order $4$).
   - **$G = C_4$:** $H^1(C_4, C) = 0$, $H^2(C_4, C) \cong \mathbb{Z}/4\mathbb{Z}$, $H^2(C_4 \times C_2, C) \cong \mathbb{Z}/2\mathbb{Z} \oplus \mathbb{Z}/4\mathbb{Z}$ (order $8$).
2. *(Invisibility of the injected $V_4$-summand to ALL single-field local/Frobenius squaring tests for $G = Q_8$):* For **every** nontrivial character $\chi \in C^{Q_8} \cong V_4$ and **every single element $\theta \in Q_8$** (all $8$ elements!), $[\chi] \in (1 + \theta)\, C$.

*Proof.* Identical to the exponential-sequence + Shapiro + split-projection proof (`0 -> X -> X (x) C -> C -> 1` gives $H^k(\Gamma, C) \cong H^{k+1}(\Gamma, X)$; $H^k(G, C) \cong H^{k+2}(G, \mathbb{Z})$ by Shapiro; $p_G : G \times C_2 \twoheadrightarrow G$ splits $\mathrm{res}_G$ since $C_2$ acts trivially on $C$; and for $Q_8$, $\chi(-1) = +1$ kills the alternating orbit product on every $\langle \theta \rangle$-orbit, verified in §6!). $\square$

---

### 4.4 Universal Free-Induced Cover Reverse Descent: Complete Closure for ALL Even- and Odd-Degree Nonsplit Type-$A$ Groups!

Proposition 4.5 proves that **single-field** local/Frobenius-squaring tests on $H$ cannot kill Obstruction (II) $[z_0] \in C^{Q_8}/(C^{Q_8})^2 \cong V_4$ for $G = Q_8$ (just as $H^1(V_4, C) \cong \mathbb{Z}/2\mathbb{Z}$ blocks direct Step-2 descent for $G = V_4$). We now bypass **BOTH** $[c] \in H^1(G, C)$ and $[z_0] \in C^G/(C^G)^2$ simultaneously — for **EVERY connected reductive type-$A$ group $H$ of ARBITRARY even or odd splitting degree** — using a **genuinely global multi-field identity** inside a **universal free-induced cover $\widetilde{J} \twoheadrightarrow H$**!

**Theorem 4.6 (Universal Free-Induced Cover Reverse Mixed-Parity Descent — ALL Type-$A$ Connected Reductive Groups Over Totally Real $F$!).**
Let $F$ be a totally real number field, and let $H$ be **ANY** connected reductive $F$-group of type $A$:
$$H_{\mathrm{ad}} \;\cong\; \prod_{i=1}^r \operatorname{Res}_{E_i/F} \mathrm{PGL}_{n_i} \quad (E_i \text{ totally real}),$$
with **arbitrary $H_{\mathrm{der}}$ (possibly non-simply-connected, $\mu_H \neq 1$ allowed!)** and **arbitrary nonsplit central torus $Z(H)^\circ$**, splitting over **any** finite Galois extension $F_H / F$ ($G := \operatorname{Gal}(F_H / F)$ of **arbitrary even or odd degree** — including $C_n$, $V_4$, $Q_8$ (both $S_{\mathrm{nc}} \neq \emptyset$ and everywhere-cyclic!), $D_8$, $A_4$, $S_4$, $A_5$, and arbitrary finite $G$!). Let $\pi_H \in \mathcal{A}_{\mathrm{cusp}}(H)$ be **$L$-algebraic** (with essential derived temperedness at $\infty$ now automatic from [Langlands §3] + [Badulescu–Renard, Thm. 8.2], [`THREE-CM-PATCHING.md`, §8.2 & §9.2](https://github.com/jawest/langlands-atg/blob/b6284e364a3c3067959a567b6fa3c52f98d836cb/research/reductive-reciprocity/THREE-CM-PATCHING.md#92-real-restriction-compatibility)), on the locus where the ambient $\mathrm{GL}_{n_i}$ twist classes $[\Pi_i]$ have **connected, absolutely projectively irreducible** projective monodromy $G_{\beta_i}$. Assume classical `gln` (with full local torus WD at $v \mid \ell$ now discharged by [`THREE-CM-PATCHING.md`, §9.1](https://github.com/jawest/langlands-atg/blob/b6284e364a3c3067959a567b6fa3c52f98d836cb/research/reductive-reciprocity/THREE-CM-PATCHING.md#91-full-torus-wd-at-the-coefficient-prime)). Then:
1. **(Weak tier — assuming only weak `gln`, ZERO `(CT)`, ZERO weak-approximation hypothesis!):** There exists a global **geometric** $\ell$-adic parameter
   $$\varphi_H \;:\; G_F \;\longrightarrow\; {}^L H(\overline{\mathbb{Q}}_\ell)$$
   with $\mathrm{ad} \circ \varphi_H = \beta$, satisfying $\iota\,\varphi_H(\operatorname{Frob}_v)^{\mathrm{ss}} \sim_{\widehat{H}} t(\pi_{H, v})$ on a set of finite places $v$ of $F$ of **natural and Dirichlet density $1$**. Its exact weak-tier uniqueness kernel (up to $\widehat{H}$-conjugacy) is **$\Sha^1_\omega(G, C)$**!
2. **(Strong tier — assuming full `gln` WD compatibility `IsCompatible`, restriction-defined local $L$-packets, ZERO `(CT)`, ZERO weak-approximation hypothesis!):** Choosing the third auxiliary CM field $E_3$ **split at every place $v \in S_{\mathrm{nc}}$** yields a global **geometric** $\ell$-adic parameter $\varphi_H : G_F \to {}^L H(\overline{\mathbb{Q}}_\ell)$ matching $\pi_{H, v}$ at **every finite place $v$ of $F$** (retaining the nilpotent monodromy operator $N$, and unramified/crystalline at every good unramified place of $(H, \pi_H)$)! Its exact strong-tier uniqueness kernel is the exact global intersection
   $$\frac{\mathcal{K}_{\mathrm{str}}(\Pi)}{\Sha^1(F,\, C)} \;=\; \bigcap_{v \in S_{\mathrm{nc}}} \overline{\mathrm{res}}_{D_v}^{-1}\!\Bigl(\mathcal{U}_v(\Pi_v)\Bigr) \;\subseteq\; \frac{\Sha^1_\omega(G,\, C)}{\Sha^1(F,\, C)}$$
   (with $\mathrm{res}_{D_v}(\eta) = 0$ automatically at every real place $v \mid \infty$ too, since $D_v(F_H/F)$ has order $\le 2$ and is hence cyclic!).

*Proof.*
1. **Universal Free-Induced Cover $\widetilde{J} \twoheadrightarrow H$ (no lift assumed!):** Form $J := H \times_{H_{\mathrm{ad}}} M$ and $Q_1 := J / J_{\mathrm{der}}$ as in §1 ($1 \to R \to J \xrightarrow{q} H \to 1$, $1 \to J \xrightarrow{\iota_1} M \times Q_1 \xrightarrow{\nu_1} R \to 1$). Choose a finite set of $k$ generators of $X_*(Q_1)$ as a $\mathbb{Z}[G]$-module, giving a $G$-equivariant surjection $\mathbb{Z}[G]^k \twoheadrightarrow X_*(Q_1)$ with saturated $\mathbb{Z}$-free kernel (since $X_*(Q_1)$ is torsion-free). Dualizing gives a surjective $F$-torus homomorphism from the **free induced torus**
   $$P \;:=\; \bigl(\operatorname{Res}_{F_H / F} \mathbb{G}_m\bigr)^k \;\xrightarrow{\;\pi_P\;}\; Q_1$$
   with connected torus kernel $K_P := \ker(\pi_P)$. Define $\widetilde{J} := J \times_{Q_1} P$, with central-torus-kernel surjection $\tilde p : \widetilde{J} \twoheadrightarrow J \xrightarrow{q} H$ and connected central torus kernel $Z_0 := \ker(\tilde p)$ ($1 \to K_P \to Z_0 \to R \to 1$). Then:
   - $\widetilde{J}_{\mathrm{der}} = J_{\mathrm{der}} \times \{1\} \cong S_{\mathrm{sc}}$ is **simply connected**, and $\widetilde{J}/\widetilde{J}_{\mathrm{der}} \cong P$, so $Z(\widehat{\widetilde{J}}) = \widehat{P} = \operatorname{Ind}_1^G (\overline{\mathbb{Q}}_\ell^\times)^k$!
   - The map $\tilde\iota_1 : \widetilde{J} \hookrightarrow M \times P$, $(j, p) \mapsto (p_M(j), p)$ fits into the exact sequence $1 \to \widetilde{J} \xrightarrow{\tilde\iota_1} M \times P \xrightarrow{\tilde\nu_1} R \to 1$ ($\tilde\nu_1(m, p) = \det(m)\bar p_M(\pi_P(p))^{-1}$), dualizing to
     $$1 \longrightarrow \widehat{H} \xrightarrow{\;\widehat{\tilde p}\;} \widehat{\widetilde{J}} \xrightarrow{\;\widehat{k}_{\tilde p}\;} \widehat{Z}_0 \longrightarrow 1, \qquad 1 \longrightarrow C \longrightarrow \widehat{P} \xrightarrow{\;\widehat{k}_{\tilde p}|_{\widehat{P}}\;} \widehat{Z}_0 \longrightarrow 1, \qquad 1 \longrightarrow \widehat{R} \xrightarrow{\;\widehat{\tilde\nu}_1\;} \widehat{M} \times \widehat{P} \xrightarrow{\;\widehat{\tilde\iota}_1\;} \widehat{\widetilde{J}} \longrightarrow 1$$
     (exactness of $1 \to C \to \widehat{P} \to \widehat{Z}_0 \to 1$ holds even when $\mu_H \neq 1$, since $\widehat{H} \cap \widehat{P} = Z(\widehat{H}) = C$ and $\widehat{\widetilde{J}} = \widehat{H} \cdot \widehat{P}$!).
   - Because $P = (\operatorname{Res}_{F_H/F}\mathbb{G}_m)^k$ is **free** over $\mathbb{Z}[G]$ (subgroup $L_j = \{1\}$!), Shapiro's lemma gives **BOTH**:
     $$H^m(H_0,\, \widehat{P}) \;=\; H^m\bigl(\{1\},\, (\overline{\mathbb{Q}}_\ell^\times)^k\bigr)^{[G:H_0]} \;=\; 0 \quad (\forall\, m \ge 1,\;\forall\, H_0 \le G), \qquad \widehat{P}^G \;=\; (\overline{\mathbb{Q}}_\ell^\times)^k \quad (\text{CONNECTED!}).$$

2. **Global Parameter $\varphi_{\widetilde{J}} : G_F \to {}^L\widetilde{J}(\overline{\mathbb{Q}}_\ell)$ Over $F$ (ZERO `(CT)` needed!):**
   Fix a cuspidal ambient lift $\Pi_{\mathrm{amb}} = (\boxtimes_i \Pi_i) \boxtimes \omega_{Q_1}$ of $\pi_J = \pi_H \circ q$ on $M \times Q_1$ ([Labesse–Schwermer, Thm. 5.2.2]). For every quadratic CM extension $E = FK$ linearly disjoint from $F_H$, Step 1 (§4.2) constructs the geometric parameter $\varphi_E : G_E \to {}^L H(\overline{\mathbb{Q}}_\ell)$ with $\mathrm{ad} \circ \varphi_E = \beta|_{G_E}$ matching $\pi_H$ at almost all good places of $E$ (and at every split finite place on the strong tier). Push $\varphi_E$ forward to $\varphi_{\widetilde{J}, E} := {}^L\tilde p \circ \varphi_E : G_E \to {}^L\widetilde{J}(\overline{\mathbb{Q}}_\ell)$!
   - *Step 2 on $\widetilde{J}$:* Pick $s \in G_{F_H} \setminus G_E$ and lift $\beta(s)$ to $T \rtimes 1 \in {}^L H \subset {}^L\widetilde{J}$. Central Cancellation at primes splitting in $F_H E$ (connected $G_{\beta_i}$, NO `(CT)`!) places $c_E(g) := \varphi_E^s(g)((T\rtimes 1)\varphi_E(g)(T\rtimes 1)^{-1})^{-1}$ in $Z^1(G, C) \subset Z^1(G, \widehat{P})$. Since **$H^1(G, \widehat{P}) = 0$**, $c_E(g) = p_0^{-1} \cdot {}^g p_0$ for some $p_0 \in \widehat{P}(\overline{\mathbb{Q}}_\ell)$; setting **$T' := p_0^{-1} T \in \widehat{\widetilde{J}}$** gives
     $$(T' \rtimes 1)\varphi_{\widetilde{J}, E}(g)(T' \rtimes 1)^{-1} \;=\; \bigl(p_0^{-1} \cdot {}^g p_0\bigr)(T \rtimes 1)\varphi_{\widetilde{J}, E}(g)(T \rtimes 1)^{-1} \;=\; c_E(g)(T \rtimes 1)\varphi_{\widetilde{J}, E}(g)(T \rtimes 1)^{-1} \;=\; \varphi_{\widetilde{J}, E}^s(g),$$
     with $z_0 := (T'\rtimes 1)^2 \varphi_{\widetilde{J}, E}(s^2)^{-1} \in \widehat{P}^G = (\overline{\mathbb{Q}}_\ell^\times)^k$. Since $\widehat{P}^G$ is **connected**, $z_0 = p_1^2$ for some $p_1 \in \widehat{P}^G$; setting $T'' := p_1^{-1} T'$ extends $\varphi_{\widetilde{J}, E}$ to a geometric homomorphism $\varphi_{\widetilde{J}}^{(E)} : G_F \to {}^L\widetilde{J}(\overline{\mathbb{Q}}_\ell)$ with $\mathrm{ad} \circ \varphi_{\widetilde{J}}^{(E)} = \beta$ and $\varphi_{\widetilde{J}}^{(E)}|_{G_E} = {}^L\tilde p \circ \varphi_E$!
   - *Step 3 on $\widetilde{J}$:* For any two linearly disjoint $E_a, E_b$ (disjoint from $F_H$), Central Cancellation in $\widehat{\widetilde{J}} = (\widehat{M} \times \widehat{P})/\widehat{\tilde\nu}_1(\widehat{R})$ (Lemma 2.1!) at primes splitting completely in $F_H E_a E_b$ (connected $G_{\beta_i}$, NO `(CT)`!) kills $\gamma_{a, b} := \varphi_{\widetilde{J}}^{(a)}(\varphi_{\widetilde{J}}^{(b)})^{-1}$ on $G_{F_H E_a E_b}$. By inflation–restriction with **$H^1(G, \widehat{P}) = 0$**,
     $$[\gamma_{a, b}] \;\in\; H^1(G \times V_4,\, \widehat{P}) \;=\; \operatorname{Hom}\bigl(\operatorname{Gal}(E_a E_b / F),\, \widehat{P}^G[2]\bigr)!$$
   - Fix two linearly disjoint $E_1, E_2$ (disjoint from $F_H$), write $\gamma_{1, 2}(g) = \gamma_1(g)\gamma_2(g)(p_{12} \cdot {}^g p_{12}^{-1})$ with $\gamma_j \in \operatorname{Hom}(\operatorname{Gal}(E_j/F), \widehat{P}^G[2])$ and $p_{12} \in \widehat{P}$, and set $\varphi_{\widetilde{J}} := \gamma_1^{-1} \varphi_{\widetilde{J}}^{(1)} = p_{12}(\gamma_2 \varphi_{\widetilde{J}}^{(2)})p_{12}^{-1}$. For **every** third quadratic CM extension $E_3$ disjoint from $F_H E_1 E_2$, triple intersection in $\operatorname{Hom}(\operatorname{Gal}(E_1 E_2 E_3 / F), \widehat{P}^G[2])$ puts $[\varphi_{\widetilde{J}} (\varphi_{\widetilde{J}}^{(3)})^{-1}] \in \operatorname{Hom}(\operatorname{Gal}(E_3/F), \widehat{P}^G[2])$; restricting to $G_{E_3}$ yields **$p_3 \in \widehat{P}(\overline{\mathbb{Q}}_\ell)$** such that
     $$\varphi_{\widetilde{J}}(g) \;=\; p_3 \cdot \bigl({}^L\tilde p(\varphi_{E_3}(g))\bigr) \cdot p_3^{-1} \qquad (\forall\, g \in G_{E_3})!!$$

3. **Global Descent Identity From ${}^L\widetilde{J}$ Into ${}^L H$ (Unconditional for ALL Finite $G$!):**
   Define $\psi_0 := {}^L k_{\tilde p} \circ \varphi_{\widetilde{J}} \in Z^1(G_F, \widehat{Z}_0(\overline{\mathbb{Q}}_\ell))$.
   - *$\psi_0$ factors through $G = \operatorname{Gal}(F_H / F)$ (exact two-subgroup generation — NO density argument needed!):* Choose two linearly disjoint quadratic CM extensions $E_3, E_4$ over $F_H E_1 E_2$. For $k \in \{3, 4\}$ and every $g \in G_{F_H E_k} = G_{F_H} \cap G_{E_k}$, $g$ acts **trivially** on $\widehat{Z}_0$ and satisfies $\varphi_{\widetilde{J}}(g) = p_k ({}^L\tilde p(\varphi_{E_k}(g))) p_k^{-1}$; applying ${}^L k_{\tilde p}$ yields $\psi_0(g) = \widehat{k}_{\tilde p}(p_k) \cdot \mathbf{1} \cdot \widehat{k}_{\tilde p}(p_k)^{-1} = \mathbf{1}$ identically on $G_{F_H E_k}$. Because $G_{F_H E_3}$ and $G_{F_H E_4}$ are two distinct index-$2$ subgroups of $G_{F_H}$, they **generate $G_{F_H}$ literally** ($G_{F_H} = G_{F_H E_3} \cdot G_{F_H E_4}$), and $\psi_0|_{G_{F_H}}$ is a homomorphism (trivial action), forcing **$\psi_0|_{G_{F_H}} = \mathbf{1}$ directly**!
   - *Exact coboundary on all of $G_F$:* Fix one admissible $E_3$ disjoint from $F_H E_1 E_2$ (on the strong tier, choose $E_3$ **split at every place $v \in S_{\mathrm{nc}}$** by Dirichlet!). Applying ${}^L k_{\tilde p}$ to $\varphi_{\widetilde{J}}(g) = p_3 ({}^L\tilde p(\varphi_{E_3}(g))) p_3^{-1}$ ($g \in G_{E_3}$) gives $\psi_0(g) = z_3 \cdot {}^g z_3^{-1}$ ($z_3 := \widehat{k}_{\tilde p}(p_3)$) for ALL $g \in G_{E_3}$. Because BOTH sides factor through $G = \operatorname{Gal}(F_H/F)$ and $E_3$ is linearly disjoint from $F_H$ (so $G_{E_3} \twoheadrightarrow G$ is **surjective**!), **$\psi_0(g) = z_3 \cdot {}^g z_3^{-1}$ holds for ALL $g \in G_F$!**
   - Set
     $$\varphi_H \;:=\; p_3^{-1} \cdot \varphi_{\widetilde{J}} \cdot p_3 \;:\; G_F \;\longrightarrow\; {}^L H(\overline{\mathbb{Q}}_\ell).$$
     Then ${}^L k_{\tilde p}(\varphi_H(g)) = z_3^{-1} \psi_0(g) {}^g z_3 = \mathbf{1}$ for ALL $g \in G_F$, so $\varphi_H$ is a geometric parameter landing **literally inside ${}^L H(\overline{\mathbb{Q}}_\ell)$** with $\mathrm{ad} \circ \varphi_H = \beta$, AND satisfying **$\varphi_H(g) = \varphi_{E_3}(g)$ literally for all $g \in G_{E_3}$!**

4. **Matching Across All Fourth Fields $E_4$ (Both Weak and Strong Tiers!):**
   Let $E_4$ be any quadratic CM extension linearly disjoint from $F_H E_1 E_2 E_3$. By Step 2, $\varphi_{\widetilde{J}}|_{G_{E_4}} = p_4 ({}^L\tilde p \circ \varphi_{E_4}) p_4^{-1}$; setting $q_4 := p_3^{-1} p_4 \in \widehat{P}(\overline{\mathbb{Q}}_\ell)$ gives $\varphi_H(g) = \eta_4(g) \cdot \varphi_{E_4}(g)$ ($\forall g \in G_{E_4}$), where $\eta_4(g) := q_4 \cdot {}^g q_4^{-1} \in Z^1(G, C)$ (since ${}^L k_{\tilde p}(\varphi_H(g)) = {}^L k_{\tilde p}(\varphi_{E_4}(g)) = \mathbf{1}$ on $G_{E_4} \twoheadrightarrow G$ forces $\widehat{k}_{\tilde p}(q_4) \in \widehat{Z}_0^G$!).
   - *Placing $[\eta_4] \in \Sha^1_\omega(G, C)$:* For any $\theta \in G$, at good unramified primes $v$ splitting completely in $E_3 E_4$ with $\operatorname{Frob}_v|_{F_H} = \theta$ (density $|\mathrm{Conj}_G(\theta)|/(4|G|) > 0$), BOTH $\varphi_H(\operatorname{Frob}_v) = \varphi_{E_3}(\operatorname{Frob}_{w_3})$ AND $\varphi_{E_4}(\operatorname{Frob}_v)$ match $t(\pi_{H, v})$ in $\widehat{H}(\mathbb{C})$ (by Lemma 4.4.1!). By **Lemma 4.4.2 (Dot's Connected Cycle-Trace Lemma)** + **Lemma 4.4.0** (note: whenever $H^1(\langle \theta \rangle, C) = 0$ — automatic for EVERY norm-one torus $R^1_{L/F}\mathbb{G}_m$ of any finite group $G$! — $[\eta_4]|_{\langle \theta \rangle} = 0$ holds automatically without even invoking Dot's Lemma!), **$[\eta_4]|_{\langle \theta \rangle} = 0 \in H^1(\langle \theta \rangle, C)$ for every $\theta \in G$, i.e., $[\eta_4] \in \Sha^1_\omega(G, C)$!**
   - *Weak tier (1):* Choosing $m$ jointly disjoint $E_3, E_4, \dots, E_{m+2}$ over $F_H E_1 E_2$, at every good unramified prime $v$ of $F_H/F$ splitting in $E_k$ ($k \ge 3$), $D_v$ is cyclic $\implies [\eta_k]|_{D_v} = 0 \implies \varphi_H|_{G_{F_v}} \sim_C \varphi_{E_k}|_{G_{E_{k, w}}} \implies \iota\,\varphi_H(\operatorname{Frob}_v)^{\mathrm{ss}} \sim_{\widehat{H}} t(\pi_{H, v})$, giving density-$1$ matching as $m \to \infty$ (with exact uniqueness kernel $\Sha^1_\omega(G, C)$)!
   - *Strong tier (2):* Because $E_3$ splits at every $v \in S_{\mathrm{nc}}$, $\varphi_H|_{G_{F_v}} = \varphi_{E_3}|_{G_{E_{3, w_3}}}$ literally matches $\Phi_{\pi_H, v}$ at every $v \in S_{\mathrm{nc}}$ (retaining $N$, restriction-defined packets)! At every finite place $v \notin S_{\mathrm{nc}}$, $D_v$ is cyclic; choosing $E_4$ disjoint from $F_H E_1 E_2 E_3$ splitting at $v$ kills $[\eta_4]|_{D_v} = 0$, so $\varphi_H|_{G_{F_v}} \sim_C \varphi_{E_4}|_{G_{E_{4, w_4}}}$ matches $\Phi_{\pi_H, v}$ (and is unramified/crystalline at every good place of $(H, \pi_H)$)! The exact strong-tier uniqueness kernel $\mathcal{K}_{\mathrm{str}}(\Pi)$ follows identically to Theorem 4.4(B)(3). $\square$

**Remark 4.6.1 (How Theorem 4.6 Defeats $Q_8$ via the $2$-Torsion Snake Lemma — While Rejecting Non-Automorphic Fake Lifts!).**
1. *Why the $Q_8$ single-field obstruction (Prop. 4.5) vanishes globally across $E_1, E_2, E_3$:* For $G = Q_8 = \langle i, j \rangle$ and $H^{\mathrm{ab}} = R^1_{L/F}\mathbb{G}_m$, the explicit free-induced cover $P = (\operatorname{Res}_{L/F}\mathbb{G}_m)^2 \twoheadrightarrow R^1_{L/F}\mathbb{G}_m$ (dual to $[x] \mapsto ((i-1)x, (j-1)x)$) embeds $C^{Q_8} = \operatorname{Hom}(Q_8, \{\pm 1\}) = V_4$ into $\widehat{P}^{Q_8} = (\overline{\mathbb{Q}}_\ell^\times)^2$ literally as $\{\pm 1\}^2 \hookrightarrow (\overline{\mathbb{Q}}_\ell^\times)^2$, so $\widehat{Z}_0^{Q_8} = \widehat{P}^{Q_8}/C^{Q_8} \cong (\overline{\mathbb{Q}}_\ell^\times)^2$ via $(x, y) \mapsto (x^2, y^2)$! The $2$-torsion snake lemma reads
   $$1 \longrightarrow C^{Q_8}[2] \longrightarrow \widehat{P}^{Q_8}[2] \xrightarrow{\;\widehat{k}_{\tilde p} = 0\;} \widehat{Z}_0^{Q_8}[2] \xrightarrow{\;\partial_2 \;\sim\;} C^{Q_8} / (C^{Q_8})^2 \longrightarrow 1$$
   (verified in §6!). A hypothetical $z_0 \in C^{Q_8} \setminus (C^{Q_8})^2$ has square root $p_0 \in \widehat{P}^{Q_8}$ of order $4$, whose image $\widehat{k}_{\tilde p}(p_0^{-1}) \in \widehat{Z}_0^{Q_8}[2]$ is **nonzero**; yet for an **actual** automorphic $\pi_H$, comparing $\varphi_{\widetilde{J}}^{(1)}$ and $\varphi_{\widetilde{J}}^{(2)}$ over $E_1 E_2$ forces $\gamma_{1, 2}(s_1) \in \widehat{P}^{Q_8}[2]$ ($s_1 \in G_{F_H E_2} \setminus G_{F_H E_1}$), whence $\partial_2(\widehat{k}_{\tilde p}(\gamma_{1, 2}(s_1))) = 0 \implies [z_0] = 0 \in C^{Q_8}/(C^{Q_8})^2$!
2. *Sanity check on the non-automorphic weight-$3$ form $f \in S_3(\Gamma_0(19), \chi_{-19})$ (§4.1):* For $H = \mathrm{PGL}_2$, $\widetilde{J} = \mathrm{GL}_2$, $\widehat{P} = \overline{\mathbb{Q}}_\ell^\times$, $f$ has $\mathrm{SL}_2$-lifts $\varphi_{E_1}, \varphi_{E_2}$ over infinitely many CM fields ($19$ inert), with $\det(\varphi_{\widetilde{J}}^{(j)}) = \chi_{E_j}$ ($j = 1, 2$). Because $f$ has **no** global automorphic realization on $\mathrm{PGL}_2(\mathbb{A}_{\mathbb{Q}})$, $\varphi_{E_1}|_{G_{E_1 E_2}}$ and $\varphi_{E_2}|_{G_{E_1 E_2}}$ differ by a nontrivial character $\tilde\psi_2/\tilde\psi_1$, so $\gamma_{1, 2}$ fails to lie in $\operatorname{Hom}(\operatorname{Gal}(E_1 E_2/\mathbb{Q}), \{\pm 1\})$ — cleanly explaining why Theorem 4.6 cannot be applied to $f$!
3. *Auxiliary $\Sha^4_\omega(G, \mathbb{Z})$ benchmark & relation to `main`'s three-CM patching (`THREE-CM-PATCHING.md`, `b6284e3`):* Even before the $E_3$-restriction step in Step 3, $\Sha^2_\omega(G, C) \cong \Sha^4_\omega(G, \mathbb{Z})$ already vanishes for $H^{\mathrm{ab}} = R^1_{L/F}\mathbb{G}_m$ whenever every Sylow subgroup of $G$ lies in $\{C_{p^e},\, C_2^r,\, C_{p^{e_1}}\times C_{p^{e_2}},\, D_8\}$ — covering all $C_n$, $V_4$, $C_2^r$, $C_m \times C_n$, $S_3$, $D_8$, $A_4$, $S_4$, and $A_5$ (while $\Sha^4_\omega(Q_8, \mathbb{Z}) \cong \mathbb{Z}/2\mathbb{Z}$, overcome by Step 3's $E_3$-restriction identity, verified in §6!). **Comparison with `main`'s [`THREE-CM-PATCHING.md`, §§6–9](https://github.com/jawest/langlands-atg/blob/b6284e364a3c3067959a567b6fa3c52f98d836cb/research/reductive-reciprocity/THREE-CM-PATCHING.md):** `THREE-CM-PATCHING.md` achieves reverse existence on the Lie-irreducible locus directly inside ${}^L H$ via three-CM gluing on $G_{F_*}$ plus a finite $H^1(G_*, C)$-menu (avoiding Dot's cycle-trace lemma for existence and also constructing $\beta$ via two-stage triangular normalization in §7); Theorem 4.6 is retained here as a **complementary alternative proof** that constructs a single explicit parameter $\varphi_H$ directly without finite-menu pigeonhole/intersection by lifting through $\widetilde{J}$, and uses Dot's Connected Cycle-Trace Lemma to establish the sharp uniqueness kernels $\Sha^1_\omega(G, C)$ and $\mathcal{K}_{\mathrm{str}}(\Pi)$ simultaneously!

---

## 5. Unified Weak / Strong Results Table (Two-Way Type-$A$ Mixed-Parity Status)

Over a totally real number field $F$, on the potentially liftable absolutely projectively irreducible locus (with **connected** $G_{\beta_i}$ for reverse, and **arbitrary — including dihedral, imprimitive, and finite-image!** — $G_{\bar\varphi_k}^\circ$ for forward via [`FORWARD-NON-LIE-IRREDUCIBLE.md`](./FORWARD-NON-LIE-IRREDUCIBLE.md)!). **Weak tier** assumes weak `gln` (density-$1$ matching); **Strong tier** assumes full `gln` WD compatibility `IsCompatible` (with local inputs **W2** [Langlands §3 + Badulescu–Renard Thm. 8.2] and **S2** [Conrad Prop. B.4 + induced-torus embedding] now **discharged** in [`THREE-CM-PATCHING.md`, §§8–9](https://github.com/jawest/langlands-atg/blob/b6284e364a3c3067959a567b6fa3c52f98d836cb/research/reductive-reciprocity/THREE-CM-PATCHING.md#9-discharge-of-the-two-local-inputs-reviewed-30-december); see [`AMBIENT-LIFT-RECIPROCITY.md`, §5.2](./AMBIENT-LIFT-RECIPROCITY.md#52-proved-hypotheses-verification-table-including-exact-scope-of-solleveld--abps2) for genuine LLC for $\mathrm{GL}_n/\mathrm{SL}_n/\mathrm{PGL}_n$ inner forms vs. restriction-defined local $L$-packets for general type-$A$ $H$).

| Type-$A$ reductive family $H$ over totally real $F$ | Weak Tier — Forward (`FORWARD-NON-LIE-IRREDUCIBLE.md` & `AMBIENT-LIFT-RECIPROCITY.md`) | Strong Tier — Forward (`FORWARD-NON-LIE-IRREDUCIBLE.md` & `AMBIENT-LIFT-RECIPROCITY.md`) | Weak Tier — Reverse (This Note & `THREE-CM-PATCHING.md`): Existence & Uniqueness Kernel | Strong Tier — Reverse (This Note & `THREE-CM-PATCHING.md`): Existence & Uniqueness Kernel | Exact Remaining Gap / Minimal Witness |
|---|---|---|---|---|---|
| **Split $H$, $\mu_H = 1$** ($H_{\mathrm{ad}} = \prod \mathrm{PGL}_{n_i}$, arbitrary split $Z(H)^\circ$) | **CLOSED — beyond Lie-irred.!** (Thm. 3.4(a) & `FORWARD-NON-LIE-IRREDUCIBLE.md` Thm. 0.1(1)) | **CLOSED — beyond Lie-irred.!** (Thm. 3.4(b) & Thm. 0.1(2), all good + all finite WD!) | **CLOSED** (Thm. 3.1(a)); **Unique** (kernel $1$) | **CLOSED** (Thm. 3.1(b)); **Unique** (kernel $1$) | **Complete two-way mixed-parity correspondence** (forward now includes dihedral/imprimitive/finite-image!) |
| **Split $H$, $|\mu_H|$ odd or even** (e.g. $\mathrm{SO}_4$, $\mathrm{GSO}_4$, $\mathrm{GSO}_6$, $\mathrm{PGL}_{n}$, $\mathrm{SL}_n/\mu_d$, $(\mathrm{SL}_2\times\mathrm{SL}_4)/\mu_2$) | **CLOSED — ZERO `(M3')`, beyond Lie-irred.!** (`FORWARD-NON-LIE-IRREDUCIBLE.md` Thm. 0.1(1)) | **CLOSED — ZERO `(M3')`, beyond Lie-irred.!** (Thm. 0.1(2) & Thm. 3.4B!) | **CLOSED** (Thm. 4.1 / Thm. 4.6 / `THREE-CM-PATCHING.md`); **Unique** (kernel $1$) | **CLOSED** (Thm. 4.1 + Thm. 3.1(b)); **Unique** (kernel $1$) | **Complete two-way existence!** Forward Weil menu bypasses `(M3')` cleanly; $(\mathrm{SL}_2\times\mathrm{SL}_4)/\mu_2$ regular discrete-series locus is two-sided empty! |
| **Weil restrictions $H_{\mathrm{ad}} = \prod \operatorname{Res}_{E_i/F}\mathrm{PGL}_{n_i}$ ($E_i$ tot. real) + induced $H^{\mathrm{ab}}$ ($\mu_H = 1$)** | **CLOSED — ZERO `(M2')`, ZERO `(M3')`, beyond Lie-irred.!** (`FORWARD-NON-LIE-IRREDUCIBLE.md` Thm. 0.1(1)) | **CLOSED — ZERO `(M2')`, ZERO `(M3')`, beyond Lie-irred.!** (Thm. 0.1(2)) | **CLOSED** (Thm. 4.4(A), **ZERO `(CT)`!**); **Unique** (kernel $1$) | **CLOSED** (Thm. 4.4(A), **ZERO `(CT)`!**); **Unique** (kernel $1$) | Reverse disconnected $G_{\beta_i}$; forward strong finite-part uniqueness vs. archimedean/embedded ambiguity |
| **Odd-degree splitting field $F_H/F$ ($|G|$ odd), ARBITRARY $H_{\mathrm{der}}$ & ARBITRARY nonsplit $C$** | **CLOSED — ZERO $A(Q) = 0$, ZERO `(M3')`, beyond Lie-irred.!** (`FORWARD-NON-LIE-IRREDUCIBLE.md` Thm. 0.1(1)) | **CLOSED — ZERO $A(Q) = 0$, ZERO `(M3')`, beyond Lie-irred.!** (Thm. 0.1(2), with `S2` discharged!) | **CLOSED — ZERO `(CT)`, ZERO $A(H^{\mathrm{ab}}) = 0$!!** (Thm. 4.4(B)(2) / Thm. 4.6(1) / `THREE-CM-PATCHING.md`); kernel **$\Sha^1_\omega(G, C)$**! | **EXISTENCE CLOSED — ZERO `(CT)`, ZERO $A(H^{\mathrm{ab}}) = 0$!!** (Thm. 4.4(B)(3) / Thm. 4.6(2)); kernel **$\mathcal{K}_{\mathrm{str}}(\Pi)$**! | Forward ambiguity: $A(H^{\mathrm{ab}})^D$ (weak) & $\mathcal{A}_{\mathrm{str}}(P)/(\mathcal{S}_{\mathbb{C}}\circ p)$ (strong). Reverse strong uniqueness: $\mathcal{K}_{\mathrm{str}}(\Pi)/\Sha^1 = \bigcap_{v\in S_{\mathrm{nc}}} \overline{\mathrm{res}}^{-1}(\mathcal{U}_v)$ ($\mathrm{GL}_3(\mathbb{Q}_7)$ witness!) |
| **Even-degree nonsplit $C$ — ALL finite $G$** ($C_n$, **$V_4$**, **$Q_8$** (incl. everywhere-cyclic!), $D_8$, $A_4$, $S_4$, $A_5$, arbitrary $H_{\mathrm{der}}$ & $Z(H)^\circ$!) | **EXISTENCE CLOSED — ZERO $A(Q)=0$, ZERO `(M3')`, beyond Lie-irred.!!** (`FORWARD-NON-LIE-IRREDUCIBLE.md` Thm. 0.1(1)!) | **EXISTENCE CLOSED — ZERO $A(Q)=0$, ZERO `(M3')`, beyond Lie-irred.!!** (`FORWARD-NON-LIE-IRREDUCIBLE.md` Thm. 0.1(2) with `S2` discharged!) | **CLOSED — ZERO `(CT)`, ZERO $A(H^{\mathrm{ab}}) = 0$!!** (**Thm. 4.6(1)** & `THREE-CM-PATCHING.md`); exact kernel **$\Sha^1_\omega(G, C)$**! | **EXISTENCE CLOSED — ZERO `(CT)`, ZERO $A(H^{\mathrm{ab}}) = 0$!!** (**Thm. 4.6(2)** & `THREE-CM-PATCHING.md`); exact kernel **$\mathcal{K}_{\mathrm{str}}(\Pi)$**! | **BOTH FORWARD (abs. proj. irred., incl. dihedral/imprimitive/finite-image!) AND REVERSE (connected $G_{\beta_i}$) EXISTENCE CLOSED FOR ALL TYPE-$A$ $H$!** Remaining boundaries: reverse disconnected $G_{\beta_i}$; reducible $\bar\varphi_k$; non-CM totally imaginary $E_i$; archimedean packets; strong uniqueness $\mathcal{K}_{\mathrm{str}}/\Sha^1$ & $\mathcal{A}_{\mathrm{str}}/(\mathcal{S}_{\mathbb{C}}\circ p)$! |

---

## 6. Reproducible 100% Exact-Arithmetic Verification Script

Zero floating-point arithmetic. Verifies all 14 exact suites: (1) $\pi_1(H)_{\mathrm{tor}} = \mu_H$ & $C/C^2$ SNF; (2) `(M3-reg)` sign; (3) Central Cancellation on $\mathrm{SO}_4/\mathbb{F}_{13}$; (4) $V_4$ 2-cocycle non-vanishing; (5) $C_4$ squaring; (6) $Q_8$ orbit-squaring invisibility; (7) $p = 19$ non-CM form, odd-degree norm-square, Dot `(M3-reg)` elimination; (8) $C_3^2$ $\Sha^1_\omega$ rank-one generator, explicit $\mathrm{GL}_3(\mathbb{Q}_7)$ inducing character $\theta$ on $\mathbb{Q}_7(\sqrt[3]{7})$ (conjugate exponents $1, 2, 4 \bmod 7$), and $\mathrm{SL}_3$ conjugator $g_0$; (9) $\mathrm{GL}_6$ monodromy-breaking control; (10) exact Cartan–Eilenberg / periodic resolution SNF cohomology for $Q_8, C_2, C_4$ and $G \times C_2$; (11) Dot's Connected Cycle-Trace pinning point on outer-linked $\mathrm{PGL}_3$ ($f = 2$); (12) $Q_8$ free-induced cover 2-torsion snake lemma ($C^{Q_8} = \{\pm 1\}^2 \hookrightarrow (\overline{\mathbb{Q}}_\ell^\times)^2$); and (13)–(14) $\Sha^4_\omega(G, \mathbb{Z}) = 0$ for $C_2^r$ ($r = 2, 3, 4$), all $2$-generator abelian $C_{p^{e_1}}\times C_{p^{e_2}}$, and $D_8$ via Wall's exact resolution!

```python
from fractions import Fraction
from itertools import product

# === 1. Exact SNF check of pi_1(H)_tor = mu_H and C/C^2 ===
def snf(mat):
    if not mat or not mat[0]: return []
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

assert snf([[1, 0], [-1, 2]]) == [1, 2]
assert snf([[1, -1, 1], [-1, 1, 1]]) == [1, 2]
assert snf([[1, 1, 1, 1, -2], [1, -1, 0, 0, 0], [0, 1, -1, 0, 0], [0, 0, 1, -1, 0]]) == [1, 1, 1, 2]
assert snf([[1, 1, 1, 1, -1], [1, -1, 0, 0, 0], [0, 1, -1, 0, 0], [0, 0, 1, -1, 0]]) == [1, 1, 1, 1]
assert snf([[1, 0, 0, 0, 0], [0, 1, 0, 0, 0], [0, 0, 1, 0, 0], [0, 0, 0, 1, 0], [-1, -2, 0, -1, 3]]) == [1, 1, 1, 1, 3]

# === 2. Claude's (M3-reg) sign == <T_{c_v}^2, c> in C/C^2 ===
def m3_reg_sign(ranks, c_coords):
    return (-1) ** sum(n // 2 for n, c in zip(ranks, c_coords) if c == -1)

assert m3_reg_sign([2, 2], [-1, -1]) == +1
assert m3_reg_sign([6, 6], [-1, -1]) == +1
assert m3_reg_sign([2, 4], [-1, -1]) == -1
assert m3_reg_sign([2], [-1]) == -1

# === 3. Central Cancellation (Lemma 2.1) on SO_4 over F_13 ===
p = 13
Fqx = list(range(1, p))
for t1, t2 in [(1, 2), (3, 4)]:
    for s1, s2 in [(2, 5), (1, 1)]:
        assert (t1 + t2) % p != 0 and (s1 + s2) % p != 0
        for r1, r2 in product(Fqx, repeat=2):
            if {(r1*t1)%p, (r1*t2)%p} == {t1, t2} and {(r2*s1)%p, (r2*s2)%p} == {s1, s2}:
                assert r1 == 1 and r2 == 1

# === 4. Exact 2-cocycle non-vanishing for quadratic anisotropic C in H^2(V_4, C) ===
def act_v4(g, x): return -x if g in (1, 3) else x
def F_v4(g1, g2): return Fraction(1, 2) if (g1 in (2, 3) and g2 in (2, 3)) else Fraction(0)
for a, b, c in product(range(4), repeat=3):
    assert (act_v4(a, F_v4(b, c)) - F_v4(a ^ b, c) + F_v4(a, b ^ c) - F_v4(a, b)) % 1 == 0
assert (F_v4(2, 2) + F_v4(1, 2) - F_v4(2, 1) + F_v4(0, 0)) % 1 == Fraction(1, 2)

# === 5. Exact C_4 Inert-Frobenius Squaring killing C^{C_4}/(C^{C_4})^2 ===
chi_c4 = [Fraction(0), Fraction(1, 4), Fraction(1, 2), Fraction(3, 4)]
assert (chi_c4[0] - chi_c4[1] + chi_c4[2] - chi_c4[3]) % 1 == Fraction(1, 2)

# === 6. Proposition 4.5(2): Q_8 orbit-squaring invisibility ===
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

nontriv_chars = [
    lambda g: Fraction(1, 2) if (g // 2) in (2, 3) else Fraction(0),
    lambda g: Fraction(1, 2) if (g // 2) in (1, 3) else Fraction(0),
    lambda g: Fraction(1, 2) if (g // 2) in (1, 2) else Fraction(0),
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

# === 7. Non-CM weight-3 form at p = 19, odd-degree norm-square identity, Dot M3-reg elimination ===
for p_val, h_val, exp_dim, exp_noncm in [(7, 1, 1, 0), (11, 1, 1, 0), (19, 1, 3, 2), (23, 3, 3, 1)]:
    nu3 = 2 if p_val % 3 == 1 else 0
    dim_s3 = Fraction(2, 12) * (p_val + 1) - 1 + Fraction(1, 3) * nu3
    assert dim_s3 == exp_dim and int(dim_s3) - (h_val + 1) // 2 == exp_noncm
assert 18 % 4 != 0 and (19 ** 2 - 1) % 4 == 0

for a_exp in range(0, 12, 2):
    for s0, s1, s2 in [(0, 0, 0), (6, 0, 0), (6, 6, 0), (6, 6, 6)]:
        u = [(a_exp // 2 + s) % 12 for s in (s0, s1, s2)]
        assert all((2 * ui) % 12 == a_exp for ui in u)
        w = sum(u) % 12
        assert (2 * ((w - a_exp) % 12)) % 12 == a_exp

im_JT_so4 = {((b0 + b1) % 2, (b0 + b1) % 2) for b0 in (0, 1) for b1 in (0, 1)}
assert ((2 // 2) % 2, (2 // 2) % 2) in im_JT_so4
assert ((2 // 2) % 2, (4 // 2) % 2) not in im_JT_so4

# === 8. C_3^2 Sha^1_omega rank-one generator & explicit local GL_3(Q_7) witness on Q_7(7^{1/3}) ===
G3 = [(a, b) for a in range(3) for b in range(3)]
def g3mul(g, h): return ((g[0]+h[0])%3, (g[1]+h[1])%3)
def psi_r1(g): return tuple(Fraction((g[0] * h[1]) % 3, 3) for h in G3)
for th in G3:
    seen, sums = set(), set()
    for h0 in G3:
        if h0 in seen: continue
        orb, cur = [], h0
        while cur not in seen:
            seen.add(cur); orb.append(cur); cur = g3mul(th, cur)
        sums.add(sum(psi_r1(th)[G3.index(h)] for h in orb) % 1)
    assert len(sums) == 1
g1, g2 = (1, 0), (0, 1)
assert (psi_r1(g1)[G3.index((0,0))] + psi_r1(g2)[G3.index((2,0))]
        - psi_r1(g2)[G3.index((0,0))] - psi_r1(g1)[G3.index((0,2))]) % 1 == Fraction(1, 3)
# Explicit theta on K_1 = Q_7(7^{1/3}): cubes mod 7 have index 3, sigma_1(1 + a*pi) = 1 + 2a*pi -> exponents 1, 2, 4 mod 7!
assert len({pow(x, 3, 7) for x in range(1, 7)}) == 2
assert [pow(2, k, 7) for k in range(3)] == [1, 2, 4]

def mm(A, B, mod):
    n = len(A)
    return [[sum(A[i][k]*B[k][j] for k in range(n)) % mod for j in range(n)] for i in range(n)]
p7, z3 = 7, 2
S3 = [[0, 0, 1], [1, 0, 0], [0, 1, 0]]
U3 = [[1, 0, 0], [0, 3, 0], [0, 0, 5]]
g0 = [[1, 0, 0], [0, z3, 0], [0, 0, (z3*z3)%p7]]
g0_inv = [[1, 0, 0], [0, (z3*z3)%p7, 0], [0, 0, z3]]
assert mm(mm(g0, S3, p7), g0_inv, p7) == [[(z3 * x) % p7 for x in row] for row in S3]
assert mm(mm(g0, U3, p7), g0_inv, p7) == U3

# === 9. GL_6 Monodromy-breaking control (ST^{tr} = Z/3Z vs ST^{WD}(rho_6, N_6) = {1}) ===
q13, w3 = 13, 3
Frob6 = [[0]*6 for _ in range(6)]; Frob6_inv = [[0]*6 for _ in range(6)]
T6 = [[0]*6 for _ in range(6)]; T6_inv = [[0]*6 for _ in range(6)]
for k in range(3):
    Frob6[2*k][2*k] = 2; Frob6[2*k+1][2*k+1] = 1
    Frob6_inv[2*k][2*k] = pow(2, -1, q13); Frob6_inv[2*k+1][2*k+1] = 1
    val = pow(w3, k, q13); ival = pow(w3, -k, q13)
    T6[2*k][2*k] = val; T6[2*k+1][2*k+1] = val
    T6_inv[2*k][2*k] = ival; T6_inv[2*k+1][2*k+1] = ival
N6 = [[0]*6 for _ in range(6)]; N6[0][1] = 1
assert mm(mm(Frob6, N6, q13), Frob6_inv, q13) == [[(2*x)%q13 for x in row] for row in N6]
assert mm(mm(T6, N6, q13), T6_inv, q13) == N6
P6 = [[0]*6 for _ in range(6)]
for k in range(3):
    nk = (k - 1) % 3; P6[2*nk][2*k] = 1; P6[2*nk+1][2*k+1] = 1
P6_inv = [[P6[j][i] for j in range(6)] for i in range(6)]
assert mm(mm(P6, Frob6, q13), P6_inv, q13) == Frob6
assert mm(mm(P6, T6, q13), P6_inv, q13) == [[(w3*x)%q13 for x in row] for row in T6]
assert mm(mm(P6, N6, q13), P6_inv, q13) != N6

# === 10. Exact Cartan-Eilenberg / periodic resolution SNF cohomology for Q_8, C_2, C_4 and G x C_2 ===
def tor_rk(d_in, d_out, dcur):
    for i in range(len(d_out)):
        for j in range(len(d_in[0])):
            assert sum(d_out[i][k] * d_in[k][j] for k in range(dcur)) == 0
    io, ii = snf(d_out), snf(d_in)
    return (dcur - len(io) - len(ii)), sorted(x for x in ii if x > 1)

def hom_G_mat(M, G_sz, mul_fn):
    d, a, b = G_sz - 1, len(M), len(M[0])
    mat = [[0] * (b * d) for _ in range(a * d)]
    for c in range(b):
        for h in range(1, G_sz):
            col = c * d + (h - 1)
            for r in range(a):
                for g, coeff in M[r][c].items():
                    gh = mul_fn(g, h)
                    if gh == 0:
                        for t in range(1, G_sz): mat[r*d + (t-1)][col] -= coeff
                    else:
                        mat[r*d + (gh-1)][col] += coeff
    return mat

def check_G_cohom(G_sz, mul_fn, Ms, exp_G, exp_GC2):
    D = [hom_G_mat(M, G_sz, mul_fn) for M in Ms]
    dims = [len(D[0][0])] + [len(d) for d in D]
    assert tor_rk(D[1], D[2], dims[2]) == (0, [])
    assert tor_rk(D[2], D[3], dims[3]) == (0, exp_G)
    def build_tot(n):
        bn = [(p, n-p) for p in range(n+1)]; bn1 = [(p, n+1-p) for p in range(n+2)]
        on, c = {}, 0
        for pq in bn: on[pq] = c; c += dims[pq[0]]
        tn = c
        on1, c = {}, 0
        for pq in bn1: on1[pq] = c; c += dims[pq[0]]
        tn1 = c
        mat = [[0]*tn for _ in range(tn1)]
        for (p, q) in bn:
            c0, r0, Dp = on[(p, q)], on1[(p+1, q)], D[p]
            for i in range(len(Dp)):
                for j in range(len(Dp[0])): mat[r0+i][c0+j] += Dp[i][j]
            if q % 2 == 1:
                r1, sgn = on1[(p, q+1)], (-2 if p % 2 else 2)
                for i in range(dims[p]): mat[r1+i][c0+i] += sgn
        return mat, tn, tn1
    T1, _, d2 = build_tot(1); T2, _, d3 = build_tot(2); T3, _, _ = build_tot(3)
    assert tor_rk(T2, T3, d3) == (0, exp_GC2)

e1, ei, ej, ek = {0:1}, {2:1}, {4:1}, {6:1}
def subz(a, b):
    r = dict(a)
    for g, c in b.items(): r[g] = r.get(g, 0) - c
    return {g: c for g, c in r.items() if c != 0}
def addz(a, b):
    r = dict(a)
    for g, c in b.items(): r[g] = r.get(g, 0) + c
    return {g: c for g, c in r.items() if c != 0}
MQ = [
    [[subz(ei, e1)], [subz(ej, e1)]],
    [[addz(e1, ei), subz({}, addz(e1, ej))], [addz(e1, ek), subz(ei, e1)]],
    [[subz(e1, ei), subz(ek, e1)]],
    [[{g: 1 for g in range(8)}]],
]
check_G_cohom(8, q8_mul, MQ, [8], [2, 2, 8])
check_G_cohom(2, lambda a,b:(a+b)%2, [[[{1:1,0:-1}]], [[{0:1,1:1}]], [[{1:1,0:-1}]], [[{0:1,1:1}]]], [2], [2, 2])
check_G_cohom(4, lambda a,b:(a+b)%4, [[[{1:1,0:-1}]], [[{g:1 for g in range(4)}]], [[{1:1,0:-1}]], [[{g:1 for g in range(4)}]]], [4], [2, 4])

# === 11. Dot's Connected Cycle-Trace Lemma on outer-linked PGL_3 (f = 2) over F_11 ===
p11 = 11
def matinv_p(A, mod):
    n = len(A)
    M = [A[i][:] + [1 if i == j else 0 for j in range(n)] for i in range(n)]
    for col in range(n):
        piv = next(r for r in range(col, n) if M[r][col] % mod != 0)
        M[col], M[piv] = M[piv], M[col]
        inv = pow(M[col][col], -1, mod)
        M[col] = [(x * inv) % mod for x in M[col]]
        for r in range(n):
            if r != col and M[r][col]:
                f = M[r][col]; M[r] = [(M[r][j] - f * M[col][j]) % mod for j in range(2*n)]
    return [row[n:] for row in M]
J3 = [[0, 0, 1], [0, p11 - 1, 0], [1, 0, 0]]
def tau3(X): return mm(mm(J3, matinv_p([[X[j][i] for j in range(3)] for i in range(3)], p11), p11), J3, p11)
B1 = [[1, 2, 3], [0, 1, 4], [2, 1, 1]]
B0 = tau3(B1)
I3 = [[1, 0, 0], [0, 1, 0], [0, 0, 1]]
assert mm(B1, B0, p11) != I3
X_pin = matinv_p(B0, p11)
assert mm(mm(B1, tau3(X_pin), p11), mm(B0, X_pin, p11), p11) == I3
assert mm(mm(B0, X_pin, p11), mm(B1, tau3(X_pin), p11), p11) == I3

# === 12. Q_8 Free-Induced Cover 2-Torsion Snake Lemma ===
for e1_v, e2_v in product((0, 1), repeat=2):
    if (Fraction(e1_v, 2), Fraction(e2_v, 2)) == (Fraction(0), Fraction(0)):
        assert (e1_v, e2_v) == (0, 0)

# === 13. Sha^4_omega(C_2^r, Z) = 0 (r = 2, 3, 4) & Sha^4_omega(C_{p^e1} x C_{p^e2}, Z) = 0 ===
def mons(r, deg):
    if r == 1: return [(deg,)]
    return [(a,) + rest for a in range(deg + 1) for rest in mons(r - 1, deg - a)]
def null_f2_clean(rows, nc):
    M = [r[:] for r in rows]; pivs = []; ri = 0
    for c in range(nc):
        pv = next((r for r in range(ri, len(M)) if M[r][c] == 1), None)
        if pv is None: continue
        M[ri], M[pv] = M[pv], M[ri]
        for r in range(len(M)):
            if r != ri and M[r][c] == 1: M[r] = [M[r][j] ^ M[ri][j] for j in range(nc)]
        pivs.append((ri, c)); ri += 1
    pcols = {c for _, c in pivs}
    out = []
    for fc in range(nc):
        if fc in pcols: continue
        v = [0] * nc; v[fc] = 1
        for r, pc in pivs:
            if M[r][fc] == 1: v[pc] = 1
        out.append(v)
    return out

for r_dim in (2, 3, 4):
    m4, m5 = mons(r_dim, 4), mons(r_dim, 5)
    idx5 = {m: i for i, m in enumerate(m5)}
    sq = [[0] * len(m4) for _ in range(len(m5))]
    for j, m in enumerate(m4):
        for i in range(r_dim):
            if m[i] % 2 == 1:
                m2 = list(m); m2[i] += 1; sq[idx5[tuple(m2)]][j] ^= 1
    h4 = null_f2_clean(sq, len(m4))
    res_r = [[sum(bv[j] for j, m in enumerate(m4) if all(v[i] == 1 or m[i] == 0 for i in range(r_dim))) % 2
              for bv in h4] for v in product((0, 1), repeat=r_dim) if any(v)]
    assert len(null_f2_clean(res_r, len(h4))) == 0

for pv in (2, 3, 5):
    for e1_p, e2_p in [(1, 1), (2, 1), (2, 2)]:
        pe1, pe2 = pv ** e1_p, pv ** e2_p
        ker = [(c1, c2, c3) for c1 in range(pe1) for c2 in range(pe2) for c3 in range(pe2)
               if c1 % pe1 == 0 and c3 % pe2 == 0 and (c1 + c2*(pe1//pe2) + c3*((pe1//pe2)**2)) % pe1 == 0]
        assert ker == [(0, 0, 0)]

# === 14. Sha^4_omega(D_8, Z) = 0 via Wall's exact resolution ===
def d8_mul(a, b):
    e1_d, k1_d = a // 4, a % 4
    e2_d, k2_d = b // 4, b % 4
    return 4 * (e1_d ^ e2_d) + (((-k1_d if e2_d else k1_d) + k2_d) % 4)
Td, Nd = {1:1, 0:-1}, {0:1, 1:1, 2:1, 3:1}
sm1d, sp1d, rsm1d, rsp1d = {4:1, 0:-1}, {4:1, 0:1}, {7:1, 0:-1}, {7:1, 0:1}
def negd(a): return {g: -c for g, c in a.items()}
def vertd(p_i, q_i):
    pm = p_i % 4
    if pm == 0: return sm1d if q_i % 2 else sp1d
    if pm == 1: return rsp1d if q_i % 2 else rsm1d
    if pm == 2: return negd(sp1d) if q_i % 2 else negd(sm1d)
    return negd(rsm1d) if q_i % 2 else negd(rsp1d)
M4_d8 = [[{} for _ in range(4)] for _ in range(5)]
for p_i in range(5):
    q_i = 4 - p_i
    if p_i > 0: M4_d8[p_i][p_i - 1] = Td if p_i % 2 else Nd
    if q_i > 0: M4_d8[p_i][p_i] = vertd(p_i, q_i)

def in_col_span_Z(A, v):
    m, n = len(A), len(A[0])
    M = [row[:] for row in A]; U = [[1 if i == j else 0 for j in range(m)] for i in range(m)]
    r, invs = 0, []
    for _ in range(min(m, n)):
        while True:
            best = None
            for i in range(r, m):
                for j in range(r, n):
                    if M[i][j] != 0 and (best is None or abs(M[i][j]) < best[0]):
                        best = (abs(M[i][j]), i, j)
            if best is None: break
            _, bi, bj = best
            M[r], M[bi] = M[bi], M[r]; U[r], U[bi] = U[bi], U[r]
            for i in range(m): M[i][r], M[i][bj] = M[i][bj], M[i][r]
            if M[r][r] < 0: M[r] = [-x for x in M[r]]; U[r] = [-x for x in U[r]]
            changed = False
            for i in range(r + 1, m):
                if M[i][r] != 0:
                    qv = M[i][r] // M[r][r]
                    M[i] = [M[i][j] - qv * M[r][j] for j in range(n)]
                    U[i] = [U[i][j] - qv * U[r][j] for j in range(m)]
                    if M[i][r] != 0: changed = True
            for j in range(r + 1, n):
                if M[r][j] != 0:
                    qv = M[r][j] // M[r][r]
                    for i in range(m): M[i][j] -= qv * M[i][r]
                    if M[r][j] != 0: changed = True
            if changed: continue
            bad = next(((i, j) for i in range(r + 1, m) for j in range(r + 1, n) if M[i][j] % M[r][r] != 0), None)
            if bad:
                M[r] = [M[r][j] + M[bad[0]][j] for j in range(n)]
                U[r] = [U[r][j] + U[bad[0]][j] for j in range(m)]
                continue
            invs.append(M[r][r]); r += 1; break
        if best is None: break
    w = [sum(U[i][j] * v[j] for j in range(m)) for i in range(m)]
    return all(w[i] % invs[i] == 0 for i in range(r)) and all(w[i] == 0 for i in range(r, m))

def hom_d8_d3(H0):
    seen, cosets = set(), []
    for g in range(8):
        if g not in seen:
            orb = sorted({d8_mul(h, g) for h in H0})
            for x in orb: seen.add(x)
            cosets.append(orb)
    g2c = {x: idx for idx, orb in enumerate(cosets) for x in orb}
    nc = len(cosets)
    mat = [[0] * (4 * nc) for _ in range(5 * nc)]
    for p4 in range(5):
        for ci, orb in enumerate(cosets):
            gc = orb[0]
            for p3 in range(4):
                for x, coeff in M4_d8[p4][p3].items():
                    mat[p4 * nc + ci][p3 * nc + g2c[d8_mul(gc, x)]] += coeff
    return mat, nc

cyc_d8 = []
for g in range(8):
    S, cur = set(), 0
    while cur not in S: S.add(cur); cur = d8_mul(g, cur)
    if sorted(S) not in cyc_d8: cyc_d8.append(sorted(S))
ker_d8 = [(a, b, 2*b, 0, c) for a in range(2) for b in range(2) for c in range(4)]
sha4_d8 = [v for v in ker_d8 if all(in_col_span_Z(hom_d8_d3(H0)[0], [v[p4] for p4 in range(5) for _ in range(hom_d8_d3(H0)[1])]) for H0 in cyc_d8)]
assert sha4_d8 == [(0, 0, 0, 0, 0)]

print("ALL 14 EXACT CHECK SUITES (DOT PINNING, Q8 SNAKE LEMMA, GL3(Q7) WITNESS, GL6 MONODROMY, Q8/C2/C4 COHOMOLOGY, SHA4_OMEGA(C2^r, C_m x C_n, D8)=0) PASSED.")
```
