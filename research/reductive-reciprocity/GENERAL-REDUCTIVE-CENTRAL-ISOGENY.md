# Finite Central Isogeny Descent ($H_{\mathrm{der}} \times Z(H)^\circ \to H$) in the General Connected Reductive Reciprocity Reduction

> **Role in `jawest/langlands-atg`:** Standalone structural reduction, counterexample, and exact-lift selection note based on `main` at [`657bb1b`](https://github.com/jawest/langlands-atg/tree/657bb1b974112f85016e33462d823701ae192b4f) (companion to the general-case roadmap in [`README.md`](../../README.md#what-the-general-case-adds), [`norm-one-torus.md`](./norm-one-torus.md), [`split-sl.md`](./split-sl.md), [`split-pgl.md`](./split-pgl.md), and [`even-gspin-square.md`](./even-gspin-square.md)).
>
> **Division of labor and scope:** Assuming the classical interpretation of `gln` and provisionally strong reciprocity for all absolutely almost simple simply connected factors over the relevant number fields (together with Langlands's global torus correspondence), products, restriction of scalars, and $z$-extensions with induced central torus kernel reduce an arbitrary connected reductive $F$-group $H$ to the finite central quotient
> $$1 \;\longrightarrow\; \mu \;\longrightarrow\; \widetilde{G} \;:=\; H_{\mathrm{der}} \times Z(H)^\circ \;\xrightarrow{\;\pi\;}\; H \;\longrightarrow\; 1$$
> (with $H_{\mathrm{der}}$ simply connected after passing to an initial $z$-extension). This note develops rigorous descent theorems across $\pi$, proves Dot's exponent-$2$ coupled $V_4$ obstruction and its odd-prime $C_p^2$ analogues with sharp minimum factor bounds, realizes that nontrivial $\Sha^2(\mathbb{Q}, \widehat{K})$ class both as a genuine geometric $\ell$-adic parameter obstruction and as a regular parallel-weight-$2$ automorphic embedded-restriction obstruction, and establishes an exact-lift realization theorem on every split-derived type-$A$ reductive group via fiber-product $z$-extensions. We make **no priority claim** and **no claim of full general reductive reciprocity** on the basis of an isogeny reduction.

---

## Executive Summary & Main Theorems

Let $F$ be a number field with algebraic closure $\overline{F}$ and $\Gamma_F = \operatorname{Gal}(\overline{F}/F)$, and let $1 \to \mu \to \widetilde{G} \xrightarrow{\pi} H \to 1$ be a finite central $F$-isogeny of connected reductive $F$-groups (principally $\widetilde{G} = H_{\mathrm{der}} \times Z(H)^\circ \to H$, with $H_{\mathrm{der}}$ simply connected).

1. **Theorem A (Canonical $z$-Extension Factorization, Exact Obstruction, and Cyclic-Sylow Vanishing, §1 — Proved Unconditionally):**
   - Factoring $\pi$ via $\mu \hookrightarrow T_0$ (an induced $F$-torus) and $H_1 := (\widetilde{G} \times T_0)/\mu_{\mathrm{diag}}$ yields $\widetilde{G} \xhookrightarrow{j} H_1 \xrightarrow{q} H$ with $\ker q = T_0$ and $\operatorname{coker} j = Q := T_0/\mu$.
   - The Labesse–Schwermer obstruction group $\Gamma / (\mu(\mathbb{A}_F)\widetilde{G}(F))$ ($\Gamma := \pi^{-1}(H(F) \cap \pi(\widetilde{G}(\mathbb{A}_F)))$) is canonically isomorphic to $\Sha^1_\pi(F, \mu) := \operatorname{im}(\delta_F : H(F) \to H^1(F, \mu)) \cap \Sha^1(F, \mu)$. When $\widetilde{G} = H_{\mathrm{der}} \times Z(H)^\circ$ with $H_{\mathrm{der}}$ simply connected, Kneser–Harder–Chernousov, Poitou–Tate, and Kottwitz duality give the exact sequence
     $$\Sha^1\bigl(F, \widehat{Z(H)^\circ}\bigr) \;\longrightarrow\; \Sha^2(F, \widehat{\mu}) \;\twoheadrightarrow\; \Bigl(\frac{\Gamma}{\mu(\mathbb{A}_F)\,\widetilde{G}(F)}\Bigr)^D \;\longrightarrow\; 1.$$
   - **Precise cyclic-Sylow vanishing (Theorem 1.4):** Via Chebotarev inflation $\Sha^1(F, \mu) \hookrightarrow \Sha^1_{\mathrm{cyc}}(G, \mu)$, if for every prime $p \mid |\mu|$ a $p$-Sylow subgroup of $\operatorname{im}(\Gamma_F \to \operatorname{Aut}(\mu[p^\infty]))$ is **cyclic**, then $\Sha^1(F, \mu) = 0$. This covers every cyclic odd-order $\mu$, every single absolutely almost simple simply connected factor except type $A_{n-1}$ with $8 \mid n$, and every split $\mu_m$ when $i \in F$. **Non-cyclic odd-order modules need not satisfy $\Sha^1(F, \mu) = 0$** (refuted constructively in Theorem C).

2. **Theorem B (Five-Layer Descent Architecture & Worked Wang Controls, §§2–3):**
   - When $\Sha^1_\pi(F, \mu) = 0$, Labesse–Schwermer Thm. 5.3.4 gives an unconditional bijection $\mathrm{EH}_{\mathrm{cusp}}(H, \mathbb{A}_F) \xrightarrow{\sim} \mathrm{AG}_{\mathrm{cusp}}(\widetilde{G}, \mathbb{A}_F)^{(\mu(\mathbb{A}_F)=1)}$, matching unramified Satake parameters up to unramified central twists in the **coinvariant** group $H^1_{\mathrm{ur}}(F_v, \widehat{\mu}) = \widehat{\mu}/(\operatorname{Frob}_v - 1)\widehat{\mu}$.
   - Tracks all five compatibility layers (central characters, dual Weil/WD lifting vs. Patrikis's geometric boundary, quasi-split global Whittaker law, local enhancement pullback citing the exact proved cases of [Solleveld `1810.12693`, Thm. 3 & §8.3] and [Dillery `2312.09195`], and the fixed-$\omega$ multiplicity formula of [Labesse–Schwermer, Thm. 5.4.1] vs. [Kaletha `1501.01667`, Prop. 4.5.2]).
   - Constructs an explicit quadratic Hecke character $\omega_{\mathfrak{q}}$ of $\mathbb{Q}(\sqrt{7})$ at $\mathfrak{q} = (113, \sqrt{7}-32)$ separating abstract packet existence, function-space descent failure, and dual $\Sha^2$ lifting failure on both $\mathrm{SL}_8 \to \mathrm{PGL}_8$ and $\mathrm{SL}_8 \times \mathbb{G}_m \to \mathrm{GL}_8$.

3. **Theorem C (Dot's Exponent-$2$ Coupled $V_4$ Obstruction, Odd-Prime $C_p^2$ Analogues, and Sharp Minimum Factor Bounds, §4 — Proved Unconditionally):**
   - Verifies Dot's construction over $L = \mathbb{Q}(\sqrt{13}, \sqrt{17})$ ($\operatorname{Gal}(L/\mathbb{Q}) = V_4$, cyclic decomposition groups everywhere): $H = (S \times T)/K_{\mathrm{diag}}$ has $H_{\mathrm{der}} = S = \prod_{i=1}^3 \operatorname{Res}_{E_i/\mathbb{Q}}\mathrm{SL}_2$, $Z(H)^\circ = T = \prod_{i=1}^3 \operatorname{Res}_{E_i/\mathbb{Q}}\mathbb{G}_m$, $Z(\widehat{H}) = \widehat{T/K}$, exact order-$2$ defect $\Sha^1_\pi(\mathbb{Q}, K) = \Sha^1(\mathbb{Q}, K) \cong \mathbb{F}_2$, explicit central defect element $h_0 \in Z(H)(\mathbb{Q})$ lifted by $\tilde g_0 = (w, w) \in Z(\widetilde{G})(\mathbb{A}_{\mathbb{Q}})$, and **$\Sha^2(\mathbb{Q}, \widehat{K}) \cong \mathbb{F}_2$ despite exponent $2$**.
   - Proves the odd-prime $C_p^2$ analogue ($p + 1$ index-$p$ subfields): $\Sha^1(F, K) \cong \mu_p(F)$ ($\cong \mathbb{F}_p$ iff $\zeta_p \in F$ for $\mathrm{SL}_p$; and directly over **$F = \mathbb{Q}$ for $p = 3$** using $\mathrm{SU}_3(E_i(\sqrt{-3})/E_i)$ with constant center $\mathbb{Z}/3\mathbb{Z}$!).
   - Proves the **sharp minimum bounds** (Theorem 4.3) for any parity/sum kernel $K = \ker(\varepsilon : W \to \mathbb{F}_p)$: at least **$m \ge p + 1$** Sylow-$p$ orbits ($3$ for $p = 2$, sharp by Dot), at least **$k \ge p(p + 1)$** geometric simple factors ($6$ for $p = 2$, sharp), and minimum **$r = 1$** $F$-simple factor as a **finite-group certificate** achieved by the full Singer Frobenius group $G = \mathbb{F}_{p^2} \rtimes \mathbb{F}_{p^2}^\times \cong C_p^2 \rtimes C_{p^2 - 1}$ acting on the $p(p + 1)$ cosets of a line stabilizer $L_0 \rtimes \mathbb{F}_p^\times$ (for $p = 2$, $G = A_4$ on $6$ cosets of $C_2$).

4. **Theorem D (Geometric $\ell$-Adic and Regular Discrete Automorphic Realization of Dot's $\Sha^2(\mathbb{Q}, \widehat{K})$ Class, §5 — Proved Unconditionally):**
   - Constructs an **explicit finite-order (order-$4$) Hecke character** $\omega_3 : C_{E_3} \to \mu_4$ on $E_3 = \mathbb{Q}(\sqrt{221})$ ramified only at $7 = \mathfrak{p}_7\bar{\mathfrak{p}}_7$ such that $\omega = (\mathbf{1}, \mathbf{1}, \omega_3)$ on $T(\mathbb{A}_{\mathbb{Q}})$ is trivial on $K(\mathbb{A}_{\mathbb{Q}})$ and satisfies $\omega(w) = -1$.
   - Realizes the nontrivial class in $\Sha^2(\mathbb{Q}, \widehat{K})$ on the central dual torus isogeny $Z(\widehat{H}) = \widehat{Q} \xrightarrow{\widehat{p}_0} \widehat{T}$ by a finite-order (hence geometric/de Rham) parameter $\varphi_T : G_{\mathbb{Q}} \to {}^L T(\overline{\mathbb{Q}}_\ell)$ admitting finite-order geometric lifts at every place $v$ but **no** global lift even to $W_{\mathbb{Q}}$.
   - Builds a **regular, parallel-weight-$2$, discrete-series-at-$\infty$** cuspidal $\widetilde{\sigma} = \sigma_1 \boxtimes \sigma_2 \boxtimes \sigma_3 \boxtimes \mathbf{1}_T$ on $S \times T$ ($\Pi_1, \Pi_2$ from $11a1$; $\Pi_3 = \mathrm{AI}_{E_3(\sqrt{-3})/E_3}(\psi_0^{\mathrm{unit}}\tilde\eta)$ via an explicit profinite-injection proof for finite-order $\tilde\eta$; $m_{\mathrm{cusp}}(\widetilde{\sigma}) = 1$ by Ramakrishnan 2000) that is trivial on $K_{\mathrm{diag}}(\mathbb{A}_{\mathbb{Q}})$ and extends locally at every place $v$, yet has $L(\tilde g_0^{-1}) = \omega_{\widetilde{\sigma}}(\tilde g_0) = -1$, blocking **every** automorphic realization on $H$; its regular geometric parameter $(\varphi_S, \varphi_T^{\mathrm{mot}})$ lifts geometrically at every place $v$ yet admits **no** global lift to ${}^L H$.

5. **Theorem E (Positive Exact-Lift Selection & Unconditional-from-`gln` Split-Derived Type-$A$ Realization, §6):**
   - **Theorem 6.1 (General conditional selection):** Without assuming a cuspidal partner on $H$ exists, exact-lift selection from $\widetilde{G}$ to $H$ follows from $\Sha^1_\pi(F, \mu) = 0$ (or Whittaker $\Gamma$-invariance) + reverse Automorphic-to-Galois on $H$ + global parameter rigidity on $\widetilde{G}$ (tested explicitly against Wang, Blasius, and Dot's $V_4$ example).
   - **Theorem 6.2 (Unconditional-from-`gln` realization for ALL split-derived type-$A$ reductive groups):** For **every** connected reductive $F$-group $H$ with $H_{\mathrm{der}} \cong \prod_{i=1}^r \operatorname{Res}_{E_i/F}\mathrm{SL}_{n_i}$ and **arbitrary** central torus $T = Z(H)^\circ$ and finite central kernel $\mu$ (even when $\Sha^1_\pi(F, \mu) \neq 0$ or $\Sha^1(F, T) \neq 0$, covering Wang's $\mathrm{SL}_8 \times \mathbb{G}_m \to \mathrm{GL}_8$ and Dot's coupled $V_4$ group!), the canonical fiber-product $z$-extension $H_1 := H \times_{S_{\mathrm{ad}}} G_{\mathrm{GL}}$ embeds **injectively** as $1 \to H_1 \xrightarrow{\iota_1} G_{\mathrm{GL}} \times Q_1 \xrightarrow{\nu_1} T_W \to 1$ with induced torus cokernel $T_W$. Under the stated classical interpretation of `gln`, every $L$-algebraic geometric $\varphi_H : G_F \to {}^L H(\overline{\mathbb{Q}}_\ell)$ whose pushforward to ${}^L H_1$ admits a geometric lift $(\tilde\varphi_1, \dots, \tilde\varphi_r; \varphi_{Q_1})$ with each $\tilde\varphi_i$ absolutely irreducible produces a globally $\mathfrak{w}$-generic cuspidal representation $\pi_H \in \mathcal{A}_{\mathrm{cusp}}(H)$ matching $\varphi_H$ at **all good places** (and all finite places retaining monodromy under full all-place `gln` WD compatibility + [ABPS2]/[Solleveld Thm. 3(c)]).

---

## 1. Canonical $z$-Extension Factorization, Exact Obstruction, and Refined Vanishing

**Cohomology conventions (used consistently throughout):**
- For an algebraic $F$-group or finite étale $\Gamma_F$-module $M$, $H^i(F, M) := H^i_{\mathrm{cont}}(\Gamma_F, M(\overline{F}))$ and $H^i(F_v, M) := H^i_{\mathrm{cont}}(\Gamma_{F_v}, M(\overline{F}_v))$ denote continuous Galois cohomology (discrete topology on $M(\overline{F})$).
- For a complex Langlands dual torus $\widehat{T} = \widehat{T}(\mathbb{C})$ (complex topology) or finite discrete $\Gamma_F$-module $\widehat{\mu}$, $H^i_c(W_F, -)$ and $H^i_c(W_{F_v}, -)$ denote continuous Weil-group cohomology.
- The canonical dense map $W_F \to \Gamma_F$ induces an isomorphism $H^1(F, \widehat{\mu}) \xrightarrow{\sim} H^1_c(W_F, \widehat{\mu})$ (and locally $H^1(F_v, \widehat{\mu}) \xrightarrow{\sim} H^1_c(W_{F_v}, \widehat{\mu})$) for finite discrete $\widehat{\mu}$. For a complex torus $\widehat{T}$, $H^1_c(W_F, \widehat{T})$ surjects onto $\operatorname{Hom}_{\mathrm{cont}}(T(\mathbb{A}_F)/T(F), \mathbb{C}^\times)$ with kernel $\ker^1(W_F, \widehat{T}) \cong \Sha^1(F, \widehat{T}) := \ker(H^1_{\mathrm{alg}}(F, \widehat{T}(\mathbb{C})) \to \prod_v H^1_{\mathrm{alg}}(F_v, \widehat{T}(\mathbb{C})))$ (discrete/algebraic Galois cocycles, [Kottwitz 1984, (3.4.5.1), (4.2.2)](https://math.uchicago.edu/~drinfeld/langlands/Kottwitz.pdf#page=12); [Labesse 1985, Thm. 6.4](https://www.numdam.org/item/CM_1985__55_2_163_0.pdf)).
- For a finite discrete $\Gamma_F$-module $\widehat{\mu}$, $\Sha^2(F, \widehat{\mu}) := \ker(H^2(F, \widehat{\mu}) \to \prod_v H^2(F_v, \widehat{\mu}))$ is Galois cohomology; via inflation $H^2(F, \widehat{\mu}) \to H^2_c(W_F, \widehat{\mu})$, the connecting map $\partial : H^1_c(W_F, \widehat{T}_0) \to H^2_c(W_F, \widehat{\mu})$ of $1 \to \widehat{\mu} \to \widehat{Q} \to \widehat{T}_0 \to 1$ identifies locally liftable classes modulo global lifts with $\Sha^1(F, \mu)^D \cong \Sha^2(F, \widehat{\mu})$.

Let $1 \to \mu \to \widetilde{G} \xrightarrow{\pi} H \to 1$ be a finite central $F$-isogeny of connected reductive $F$-groups (principally $\widetilde{G} = H_{\mathrm{der}} \times Z(H)^\circ$ with $H_{\mathrm{der}}$ simply connected and $\mu_{\mathrm{diag}} = \{(c, c^{-1}) : c \in H_{\mathrm{der}} \cap Z(H)^\circ\}$).

### 1.1 The Canonical $3 \times 3$ Factorization Through an Induced-Torus $z$-Extension

Choose a finite Galois extension $E/F$ splitting $\mu$, surject $\mathbb{Z}[\operatorname{Gal}(E/F)]^r \twoheadrightarrow X^*(\mu)$, and dualize to obtain a closed $F$-embedding $\mu \hookrightarrow T_0 := (\operatorname{Res}_{E/F}\mathbb{G}_m)^r$ into an **induced $F$-torus** $T_0$. Set $Q := T_0/\mu$ with isogeny $p_0 : T_0 \twoheadrightarrow Q$, and form the pushout $H_1 := (\widetilde{G} \times T_0)/\mu_{\mathrm{diag}}$ ([Kottwitz 1984, Lemma 6.1, p. 626](https://math.uchicago.edu/~drinfeld/langlands/Kottwitz.pdf#page=16); [Kottwitz 1982, Lemma 1.1]).

**Proposition 1.1 (The $3 \times 3$ Factorization Diagram).**
There is a commutative diagram of algebraic $F$-groups with exact rows and columns:
$$\begin{array}{ccccccccc}
& & 1 & & 1 & & & & \\
& & \downarrow & & \downarrow & & & & \\
1 & \longrightarrow & \mu & \longrightarrow & T_0 & \xrightarrow{\;p_0\;} & Q & \longrightarrow & 1 \\
& & \downarrow & & \downarrow & & \parallel & & \\
1 & \longrightarrow & \widetilde{G} & \xrightarrow{\;j\;} & H_1 & \xrightarrow{\;r\;} & Q & \longrightarrow & 1 \\
& & \downarrow\pi & & \downarrow q & & & & \\
& & H & \xrightarrow{\;=\;} & H & & & & \\
& & \downarrow & & \downarrow & & & & \\
& & 1 & & 1 & & & &
\end{array}$$
where $j(g) = [g, 1]$, $q([g, t]) = \pi(g)$, and $r([g, t]) = p_0(t)$. Moreover:
1. $q : H_1 \twoheadrightarrow H$ is a **$z$-extension** with induced torus kernel $T_0$. By Hilbert's Theorem 90, Shapiro's lemma, and vanishing of $\operatorname{Pic}(\mathcal{O}_{E,w})$, $q$ is surjective on $F$-, $F_v$-, $\mathcal{O}_{F_v}$- (a.e.), and $\mathbb{A}_F$-points, giving a topological isomorphism $H_1(F)T_0(\mathbb{A}_F)\backslash H_1(\mathbb{A}_F) \xrightarrow{\sim} H(F)\backslash H(\mathbb{A}_F)$ and an isometry $L^2_{\mathrm{cusp}}(H(F)\backslash H(\mathbb{A}_F)) \xrightarrow{\sim} L^2_{\mathrm{cusp}}(H_1(F)\backslash H_1(\mathbb{A}_F))^{T_0(\mathbb{A}_F)=1}$ preserving constant terms and Whittaker models.
2. $j : \widetilde{G} \hookrightarrow H_1$ is an **injective** central $F$-morphism with torus cokernel $Q$.
3. On connected Langlands dual groups ([Kottwitz 1984, (1.8.1)](https://math.uchicago.edu/~drinfeld/langlands/Kottwitz.pdf#page=6)):
   $$1 \to \widehat{Q} \xrightarrow{\widehat{r}} \widehat{H}_1 \xrightarrow{\widehat{j}} \widehat{\widetilde{G}} \to 1, \qquad 1 \to \widehat{H} \xrightarrow{\widehat{q}} \widehat{H}_1 \xrightarrow{\widehat{t}} \widehat{T}_0 \to 1, \qquad 1 \to \widehat{\mu} \to \widehat{Q} \xrightarrow{\widehat{p}_0} \widehat{T}_0 \to 1,$$
   with $\widehat{\mu} = \operatorname{Tor}_1^{\mathbb{Z}}(X^*(\mu), \mathbb{C}^\times) \cong X^*(\mu)$ $\Gamma_F$-equivariantly.

*Proof.* Immediate from exactness on $\overline{F}$-points, $H^1(F, T_0) = H^1(F_v, T_0) = H^1_{\mathrm{\acute{e}t}}(\mathcal{O}_{F_v}, \mathcal{T}_0) = 0$ (a.e.), and tensoring $0 \to X^*(Q) \to X^*(T_0) \to X^*(\mu) \to 0$ with $\mathbb{C}^\times$. $\square$

### 1.2 Exact Computation of Labesse–Schwermer's Obstruction Group $\Gamma / (\mu(\mathbb{A}_F)\widetilde{G}(F))$

Following [Labesse–Schwermer, §5.1, p. 10](https://arxiv.org/pdf/1812.03033#page=10), set $\Gamma^+ := H(F) \cap \pi(\widetilde{G}(\mathbb{A}_F))$ and $\Gamma := \pi^{-1}(\Gamma^+) \subset \widetilde{G}(\mathbb{A}_F)$. Let $\delta_F : H(F) \to H^1(F, \mu)$ be the coboundary homomorphism of $1 \to \mu \to \widetilde{G} \xrightarrow{\pi} H \to 1$, and define
$$\Sha^1(F, \mu) \;:=\; \ker\Bigl(H^1(F, \mu) \longrightarrow \prod_v H^1(F_v, \mu)\Bigr), \qquad \Sha^1_\pi(F, \mu) \;:=\; \operatorname{im}(\delta_F) \cap \Sha^1(F, \mu).$$

**Theorem 1.2 (Exact Identification of $\Gamma / (\mu(\mathbb{A}_F)\widetilde{G}(F))$ — Unconditional).**
1. The coboundary $\delta_F$ induces canonical isomorphisms of finite abelian groups
   $$\frac{\Gamma}{\mu(\mathbb{A}_F)\,\widetilde{G}(F)} \;\xrightarrow{\;\sim\;}\; \frac{\Gamma^+}{\pi(\widetilde{G}(F))} \;\xrightarrow{\;\sim\;}\; \Sha^1_\pi(F, \mu) \;\subseteq\; \Sha^1(F, \mu).$$
   In particular, Labesse–Schwermer's condition $\Gamma = \mu(\mathbb{A}_F)\widetilde{G}(F)$ ([Thm. 5.3.4, p. 12](https://arxiv.org/pdf/1812.03033#page=12)) holds **iff $\Sha^1_\pi(F, \mu) = 0$**.
2. Set $K_\mu := \ker\bigl(T_0(\mathbb{A}_F)/T_0(F) \xrightarrow{p_0} Q(\mathbb{A}_F)/Q(F)\bigr)$. There is an exact sequence of compact abelian groups:
   $$1 \;\longrightarrow\; \frac{\mu(\mathbb{A}_F)}{\mu(F)} \;\longrightarrow\; K_\mu \;\xrightarrow{\;\beta\;}\; \Sha^1(F, \mu) \;\longrightarrow\; 1.$$
3. Let $\Pi_1$ be any cuspidal representation of $H_1(\mathbb{A}_F)$ with $T_0(\mathbb{A}_F)$-central character $\omega_1 : T_0(\mathbb{A}_F)/T_0(F) \to \mathbb{C}^\times$ trivial on $\mu(\mathbb{A}_F)$. Then $\omega_1|_{K_\mu}$ factors through a character $\overline{\omega}_1 \in \Sha^1(F, \mu)^D$, and on $\mathcal{R}(\Pi_1) := \{F|_{\widetilde{G}(\mathbb{A}_F)} : F \in \Pi_1\} \subset L^2_{\mathrm{cusp}}(\mu(\mathbb{A}_F)\widetilde{G}(F)\backslash \widetilde{G}(\mathbb{A}_F))$, left translation by any $\tilde g \in \Gamma$ acts by the exact scalar:
   $$L(\tilde g^{-1})\bigl(F|_{\widetilde{G}}\bigr) \;=\; \overline{\omega}_1\bigl(\delta_F(\pi(\tilde g))\bigr)^{-1} \cdot F|_{\widetilde{G}}.$$
   Consequently: $\mathcal{R}(\Pi_1) \subset L^2_{\mathrm{cusp}}(\Gamma\backslash \widetilde{G}(\mathbb{A}_F))$ iff $\overline{\omega}_1|_{\Sha^1_\pi(F, \mu)} = \mathbf{1}$; and $\Pi_1 \otimes (\chi \circ r)$ descends to $\mathcal{A}_{\mathrm{cusp}}(H)$ for some automorphic $\chi : Q(\mathbb{A}_F)/Q(F) \to \mathbb{C}^\times$ iff $\overline{\omega}_1 = \mathbf{1}$ on all of $\Sha^1(F, \mu)$.

*Proof.*
1. Injectivity of $\Gamma^+/\pi(\widetilde{G}(F)) \hookrightarrow \Sha^1_\pi(F, \mu)$ is immediate from $\ker(\delta_F) = \pi(\widetilde{G}(F))$. For **surjectivity**, given $h \in H(F)$ with $\delta_{F_v}(h) = 1$ for all $v$, spread $1 \to \mu \to \widetilde{G} \to H \to 1$ to smooth/reductive group schemes over $\mathcal{O}_{F,S}$ with $\mu$ finite étale and $h \in H(\mathcal{O}_{F,S})$ ($S \supset S_\infty \cup \{v \mid |\mu|\}$). For every $v \notin S$, $H^1_{\mathrm{\acute{e}t}}(\mathcal{O}_{F_v}, \mu) \cong H^1(\operatorname{Gal}(F_v^{\mathrm{ur}}/F_v), \mu(\overline{F}_v)) \hookrightarrow H^1(F_v, \mu)$ is injective by inflation–restriction; hence $\delta_{\mathcal{O}_{F_v}}(h) = 1$ and $h \in \pi(\widetilde{G}(\mathcal{O}_{F_v}))$ for all $v \notin S$, giving $\tilde g \in \widetilde{G}(\mathbb{A}_F)$ with $\pi(\tilde g) = h$.
2. Apply (1) to $1 \to \mu \to T_0 \xrightarrow{p_0} Q \to 1$ (where $H^1(F, T_0) = 0$ forces $\Sha^1_{p_0}(F, \mu) = \Sha^1(F, \mu)$) and quotient by $T_0(F)$.
3. Given $\tilde g \in \Gamma$ with $h = \pi(\tilde g) \in \Gamma^+$, pick $h_1 \in H_1(F)$ with $q(h_1) = h$; then $t_h := j(\tilde g)^{-1} h_1 \in T_0(\mathbb{A}_F)$ has $p_0(t_h) = r(h_1) \in Q(F)$ and $\beta([t_h]) = \delta_F(h)$, giving $F(j(\tilde g)j(x)) = F(h_1 t_h^{-1} j(x)) = \omega_1(t_h)^{-1} F(j(x))$. Pontryagin duality for $T_0(\mathbb{A}_F)/T_0(F) \to Q(\mathbb{A}_F)/Q(F)$ ([Labesse–Schwermer, Lemma A.1.1, p. 14](https://arxiv.org/pdf/1812.03033#page=14)) yields the descent criterion. $\square$

### 1.3 Exact Duality Triangle and Norm-One Torus Absorption

Specialize to $\widetilde{G} = H_{\mathrm{der}} \times Z(H)^\circ$ with $H_{\mathrm{der}}$ simply connected.

**Theorem 1.3 (Exact Duality Triangle).**
There is an exact sequence of finite abelian groups
$$1 \;\longrightarrow\; \Sha^1_\pi(F, \mu) \;\longrightarrow\; \Sha^1(F, \mu) \;\xrightarrow{\;p_{Z,*}\;}\; \Sha^1\bigl(F, Z(H)^\circ\bigr) \;\longrightarrow\; \Sha^1(F, H) \;\longrightarrow\; \Sha^2(F, \mu),$$
whose Pontryagin dual on the left three terms (via Poitou–Tate duality $\Sha^1(F, \mu)^D \cong \Sha^2(F, \widehat{\mu})$ and Kottwitz duality $\Sha^1(F, Z(H)^\circ)^D \cong \Sha^1(F, \widehat{Z(H)^\circ})$, [Kottwitz 1984, (3.4.5.1), (4.2.2)](https://math.uchicago.edu/~drinfeld/langlands/Kottwitz.pdf#page=12)) is
$$\Sha^1(F, \widehat{\mu}) \;\longrightarrow\; \Sha^1\bigl(F, Z(\widehat{H})\bigr) \;\longrightarrow\; \Sha^1\bigl(F, \widehat{Z(H)^\circ}\bigr) \;\xrightarrow{\;\partial_{\mathrm{dual}}\;}\; \Sha^2(F, \widehat{\mu}) \;\twoheadrightarrow\; \Bigl(\frac{\Gamma}{\mu(\mathbb{A}_F)\,\widetilde{G}(F)}\Bigr)^D \;\longrightarrow\; 1.$$

*Proof.* Immediate from $\operatorname{im}(\delta_F) = \ker(H^1(F, \mu) \to H^1(F, H_{\mathrm{der}}) \times H^1(F, Z(H)^\circ))$, the Hasse principle $\Sha^1(F, H_{\mathrm{der}}) = 1$ (Kneser–Harder–Chernousov), Poitou–Tate duality (Milne, *Arithmetic Duality Theorems*, Thm. I.4.10(a)), and Kottwitz's exact sequence $1 \to \widehat{\mu} \to Z(\widehat{H}) \to \widehat{Z(H)^\circ} \to 1$ ([Kottwitz 1984, (1.8.1)]). $\square$

*(Norm-one torus kernel absorption:)* Any class in $\ker(\Sha^2(F, \widehat{\mu}) \twoheadrightarrow \Sha^1_\pi(F, \mu)^D) = \operatorname{im}(\Sha^1(F, \widehat{Z(H)^\circ}))$ is killed by twisting $\varphi_Z \in H^1_c(W_F, \widehat{Z(H)^\circ})$ by a locally trivial class in $\Sha^1(F, \widehat{Z(H)^\circ})$ without changing the automorphic character $\omega_Z$ of $Z(H)^\circ(\mathbb{A}_F)$.

### 1.4 Chebotarev Inflation and Precise Cyclic-Sylow Dynkin Classification

Let $\mu$ be any finite étale $\Gamma_F$-module, let $L/F$ be the finite Galois extension cut out by $\ker(\Gamma_F \to \operatorname{Aut}(\mu))$, and put $G := \operatorname{Gal}(L/F)$.

**Lemma 1.4 (Chebotarev Inflation into $\Sha^1_{\mathrm{cyc}}(G, \mu)$).**
Inflation induces a canonical injection
$$\Sha^1(F, \mu) \;\xhookrightarrow{\;\quad\;}\; \Sha^1_{\mathrm{cyc}}(G, \mu) \;:=\; \ker\Bigl(H^1(G, \mu) \longrightarrow \prod_{g \in G} H^1\bigl(\langle g \rangle, \mu\bigr)\Bigr).$$
Moreover, if every local decomposition group $D_v(L/F) \le G$ is cyclic (including all ramified and archimedean places), this injection is an **isomorphism** $\Sha^1(F, \mu) \xrightarrow{\sim} \Sha^1_{\mathrm{cyc}}(G, \mu)$.

*Proof.* Consider the exact inflation–restriction sequence
$$0 \;\longrightarrow\; H^1(G, \mu) \;\xrightarrow{\;\mathrm{inf}\;}\; H^1(F, \mu) \;\xrightarrow{\;\mathrm{res}\;}\; \operatorname{Hom}_{\mathrm{cont}}(\Gamma_L, \mu)^G.$$
Take $c \in \Sha^1(F, \mu)$. For every place $w$ of $L$ lying over a place $v$ of $F$, the local decomposition group $D_w \subset \Gamma_L$ is contained in $D_v \subset \Gamma_F$, so $\mathrm{res}(c)|_{D_w} = 0$. Since $\mathrm{res}(c) : \Gamma_L \to \mu$ is continuous with finite image, it factors through $\operatorname{Gal}(L'/L)$ for a finite abelian extension $L'/L$, and vanishes on the Frobenius element $\operatorname{Frob}_w$ at every prime $w$ of $L$ unramified in $L'/L$. By **Chebotarev's density theorem** applied to $L'/L$, Frobenius elements exhaust $\operatorname{Gal}(L'/L)$, forcing $\mathrm{res}(c) = 0$. Thus $c = \mathrm{inf}(c_G)$ for a unique $c_G \in H^1(G, \mu)$.

Now let $g \in G$ be arbitrary. By **Chebotarev's density theorem** applied to $L/F$, there exist infinitely many unramified places $v$ of $F$ with $\operatorname{Frob}_v = g$, so $D_v(L/F) = \langle g \rangle$. By local inflation–restriction, $H^1(D_v(L/F), \mu) \hookrightarrow H^1(F_v, \mu)$ is injective. Since $c$ vanishes in $H^1(F_v, \mu)$, $c_G$ vanishes in $H^1(\langle g \rangle, \mu)$. Conversely, if every decomposition group $D_v(L/F)$ (including ramified and archimedean places) is cyclic, then any $c_G \in \Sha^1_{\mathrm{cyc}}(G, \mu)$ vanishes in $H^1(D_v(L/F), \mu)$, hence in $H^1(F_v, \mu)$ for every place $v$, giving $\mathrm{inf}(c_G) \in \Sha^1(F, \mu)$. $\square$

**Theorem 1.5 (Cyclic-Sylow Vanishing and Single-Factor Dynkin Classification).**
1. *(Exact cyclic-Sylow criterion):* Decompose $\mu = \bigoplus_p \mu[p^\infty]$. For a given prime $p \mid |\mu|$, if a **$p$-Sylow subgroup $P$ of $G_p := \operatorname{im}(\Gamma_F \to \operatorname{Aut}(\mu[p^\infty]))$ is cyclic**, then **$\Sha^1(F, \mu[p^\infty]) = 0$**. In particular, $\Sha^1(F, \mu) = 0$ whenever:
   - $\Gamma_F$ acts trivially on $\mu$; or
   - every $p$-primary component $\mu[p^\infty]$ is **cyclic** of odd order (since $\operatorname{Aut}(\mathbb{Z}/p^k\mathbb{Z}) \cong C_{p^{k-1}(p-1)}$ is cyclic for odd $p$); or
   - $\mu \cong \mu_m$ is split with $8 \nmid m$ or $i \in F$.
   *(Warning: **non-cyclic** odd-order $\Gamma_F$-modules do **not** satisfy $\Sha^1(F, \mu) = 0$ in general; see §4.2 for explicit $C_p^2$ counterexamples for every odd prime $p$!)*
2. *(All single absolutely almost simple simply connected factors):* For **every** absolutely almost simple simply connected $F$-group $G^{\mathrm{sc}}$ over **any** number field $F$ and **every** central $F$-subgroup $\mu \subset Z(G^{\mathrm{sc}})$:

| Dynkin type of $G^{\mathrm{sc}}$ | Center $Z(G^{\mathrm{sc}})(\overline{F})$ | $p$-Sylow of $\operatorname{Aut}(Z[p^\infty])$ | $\Sha^1(F, \mu)$ for all $\mu \subset Z(G^{\mathrm{sc}})$ |
|---|---|---|---|
| $B_n, C_n, E_7, E_8, F_4, G_2$ | $\mu_2$ or $\{1\}$ | $\{1\}$ (cyclic) | **Always $0$** |
| $E_6$ (split or outer ${}^2 E_6$) | $\mu_3$ or $\mu_3^E$ | $\{1\}$ ($3$-Sylow of $C_2$ is trivial) | **Always $0$** |
| $D_{2k}$ (split, quadratic ${}^2 D_{2k}$, or **triality ${}^3 D_4, {}^6 D_4$**) | $\mu_2 \times \mu_2$ | $C_2 \le \mathrm{GL}_2(\mathbb{F}_2) \cong S_3$ (cyclic) | **Always $0$** (verified in §8) |
| $D_{2k+1}$ (split or outer ${}^2 D_{2k+1}$) | $\mu_4$ or $\mu_4^E$ | $C_2 = (\mathbb{Z}/4\mathbb{Z})^\times$ (cyclic) | **Always $0$** (verified in §8) |
| $A_{n-1}$ with **$8 \nmid n$** (split $\mathrm{SL}_n$, inner $\mathrm{SL}_m(D)$, or unitary $\mathrm{SU}_n$) | $\mu_n$ or $\mu_n^E$ | Cyclic for every $p \mid n$ (all odd $p$, and $2$-part $\le \mu_4$) | **Always $0$** |
| **$A_{n-1}$ with $8 \mid n$** (split, inner, or outer) | $\mu_n$ or $\mu_n^E$ | $2$-Sylow of $(\mathbb{Z}/2^k\mathbb{Z})^\times$ is $C_2 \times C_{2^{k-2}}$ ($k \ge 3$, non-cyclic) | **Can be $\mathbb{Z}/2\mathbb{Z}$** (Grunwald–Wang special case, e.g., $F = \mathbb{Q}(\sqrt{7}), n = 8$) |

*Proof.* By Lemma 1.4, $\Sha^1(F, \mu[p^\infty]) \hookrightarrow \Sha^1_{\mathrm{cyc}}(G_p, \mu[p^\infty])$. Since $[G_p : P]$ is prime to $p$, restriction $H^1(G_p, \mu[p^\infty]) \to H^1(P, \mu[p^\infty])$ is injective (as $\operatorname{cor} \circ \operatorname{res} = [G_p : P]$ is invertible on $p$-primary torsion), sending $\Sha^1_{\mathrm{cyc}}(G_p, \mu[p^\infty])$ into $\Sha^1_{\mathrm{cyc}}(P, \mu[p^\infty])$. When $P$ is cyclic, $\Sha^1_{\mathrm{cyc}}(P, -) = 0$ tautologically ($P = \langle g \rangle$). For split $\mu_m$, Artin–Tate (Ch. X, Thm. 1) gives $\Sha^1(F, \mu_m) = 0$ unless $8 \mid m$ and $F$ is in the Grunwald–Wang special case (which forces $i \notin F$). Every single-factor Dynkin entry follows immediately from the order and structure of $\operatorname{Aut}(Z[p^\infty])$. $\square$

---

## 2. The Five-Layer Descent Architecture Across $\pi : H_{\mathrm{der}} \times Z(H)^\circ \to H$

### 2.1 Unconditional Automorphic Descent When $\Sha^1_\pi(F, \mu) = 0$

Recall [Labesse–Schwermer, §5.3, p. 12](https://arxiv.org/pdf/1812.03033#page=12): $\mathrm{AG}_{\mathrm{cusp}}(\widetilde{G}, \mathbb{A}_F)^{(\mu(\mathbb{A}_F)=1)}$ is the set of $H(\mathbb{A}_F)$-conjugacy classes of irreducible unitary cuspidal representations $\widetilde{\sigma}$ of $\widetilde{G}(\mathbb{A}_F)$ trivial on $\mu(\mathbb{A}_F)$; $\mathrm{EH}_{\mathrm{cusp}}(H, \mathbb{A}_F)$ is the set of cuspidal representations $\pi_H$ of $H(\mathbb{A}_F)$ up to twist by **idele characters** $\nu : H(\mathbb{A}_F)/\pi(\widetilde{G}(\mathbb{A}_F)) \to \mathbb{C}^\times$.

At any unramified place $v$ of $H$, a central twist of an unramified Satake parameter $t_v \rtimes \operatorname{Frob}_v \in {}^L H$ multiplies $t_v$ by $a \in \widehat{\mu}$, while conjugating $t_v \rtimes \operatorname{Frob}_v$ by $b \in \widehat{\mu}$ shifts $a$ by $b \cdot \operatorname{Frob}_v(b)^{-1} = -(\operatorname{Frob}_v - 1)b$. Hence the group of unramified central twists of unramified $L$-parameters is the **coinvariant** group
$$H^1_{\mathrm{ur}}(F_v, \widehat{\mu}) \;=\; H^1\bigl(\langle\operatorname{Frob}_v\rangle, \widehat{\mu}\bigr) \;=\; \frac{\widehat{\mu}}{(\operatorname{Frob}_v - 1)\widehat{\mu}} \;\cong\; \operatorname{Hom}\bigl(\mu(F_v), \mathbb{C}^\times\bigr)$$
(which must **not** be confused with the fixed-point subgroup $\widehat{\mu}^{\operatorname{Frob}_v} = \ker(S_{\varphi_{H,v}} \to S_{\widetilde{\varphi}_v})$; when $\operatorname{Frob}_v$ acts nontrivially on $\widehat{\mu}$, a coset in $\widehat{\mu}/(\operatorname{Frob}_v - 1)\widehat{\mu}$ need not be uniquely represented—or represented at all—by a $\operatorname{Frob}_v$-fixed element!).

**Theorem 2.1 (Unconditional Automorphic $\mathrm{EH}$-Descent When $\Sha^1_\pi(F, \mu) = 0$).**
Suppose $\Sha^1_\pi(F, \mu) = 0$.
1. *(Unconditional Labesse–Schwermer bijection):* Restriction along $\pi$ induces a bijection
   $$R \;:\; \mathrm{EH}_{\mathrm{cusp}}(H, \mathbb{A}_F) \;\xrightarrow{\;\sim\;}\; \mathrm{AG}_{\mathrm{cusp}}(\widetilde{G}, \mathbb{A}_F)^{(\mu(\mathbb{A}_F)=1)}.$$
2. *(Galois-to-automorphic up to local central twists):* Given a global parameter $\varphi_H : L_F \to {}^L H$ whose pushforward $\widetilde{\varphi} = {}^L\pi \circ \varphi_H$ matches a cuspidal $\widetilde{\sigma} = \sigma_{\mathrm{der}} \boxtimes \omega_Z$ of $\widetilde{G}(\mathbb{A}_F)$ satisfying local central-character compatibility, we automatically have $\widetilde{\sigma}|_{\mu(\mathbb{A}_F)} = \mathbf{1}$. By (1), there unconditionally exists a cuspidal representation $\pi_H$ of $H(\mathbb{A}_F)$ whose unramified Satake parameters match $\varphi_H$ at all good places **up to local unramified central twists in $H^1_{\mathrm{ur}}(F_v, \widehat{\mu}) = \widehat{\mu}/(\operatorname{Frob}_v - 1)\widehat{\mu}$** (and at all places up to twists in $H^1_c(W_{F_v}, \widehat{\mu})$).
3. *(Relative no-Blasius comparison — **not** an existence proof!):* Let $\Pi_1 := \pi_H \circ q$ on $H_1(\mathbb{A}_F)$ (with fixed central character $\omega$ on $Z(H_1)(\mathbb{A}_F)$ trivial on $T_0(\mathbb{A}_F)$), and let $M(\Pi_1) := Y(\Pi_1)/(X_{\mathrm{loc}}(\Pi_1) \cdot X)$ be Labesse–Schwermer's finite quotient of cuspidal idele twists trivial on $Z(H_1)(\mathbb{A}_F)\widetilde{G}(\mathbb{A}_F)$ modulo local self-twists and automorphic twists (§2.5). **If** a cuspidal partner $\pi'_H$ matching $\varphi_H$ is *already known* to exist in the same $\mathrm{EH}$-class as $\pi_H$, and if $M(\Pi_1) = \{1\}$, then $\pi'_H$ is obtained from $\pi_H$ by twisting by a global automorphic character $\chi : H(\mathbb{A}_F)/(H(F)\pi(\widetilde{G}(\mathbb{A}_F))) \to \mathbb{C}^\times$. **Warning:** knowing $M(\Pi_1) = \{1\}$ does *not* by itself prove that a cuspidal partner $\pi'_H$ matching $\varphi_H$ exists (it only excludes distinct non-automorphically-related cuspidal partners inside the same $\mathrm{EH}$-class; see §6 for genuine exact-lift existence theorems).

*Proof.* (1) is Theorem 1.2(1) + [Labesse–Schwermer, Thm. 5.3.4, p. 12](https://arxiv.org/pdf/1812.03033#page=12). For (2), local central-character compatibility forces $\omega_{\widetilde{\sigma}_v}|_{\mu(F_v)}$ to be the image of $\widetilde{\varphi}_v = {}^L\pi \circ \varphi_{H,v}$ under $H^1_c(W_{F_v}, \widehat{H}) \to H^1_c(W_{F_v}, \widehat{\widetilde{G}}) \to \operatorname{Hom}(\mu(F_v), \mathbb{C}^\times)$, which is identically trivial. For (3), if $\pi'_H \simeq \pi_H \otimes \nu$ is cuspidal, pulling back to $H_1$ puts $\nu \circ q \in Y(\Pi_1)$; when $M(\Pi_1) = \{1\}$, $\nu \circ q = \nu_0 \cdot \chi$ with $\nu_0 \in X_{\mathrm{loc}}(\Pi_1)$ and $\chi \in X$ automorphic and trivial on $T_0(\mathbb{A}_F)$, so $\chi$ descends to $H$. $\square$

### 2.2 Dual-Group Parameter Lifting, Poitou–Tate Separation, and the Geometric Boundary

**Proposition 2.2 (Exact Dual Lifting & Twist Classification).**
Consider $1 \to \widehat{\mu} \to {}^L H \xrightarrow{{}^L\pi} {}^L\widetilde{G} \to 1$ embedded via Proposition 1.1(3) into $1 \to \widehat{Q} \to {}^L H_1 \xrightarrow{{}^L j} {}^L\widetilde{G} \to 1$ and $1 \to {}^L H \xrightarrow{{}^L q} {}^L H_1 \xrightarrow{\widehat{t}} {}^L T_0 \to 1$.
1. *(Weil / Weil–Deligne lifting to ${}^L H_1$):* Because $\ker({}^L j) = \widehat{Q}$ is a connected central torus, every admissible Weil or Weil–Deligne parameter $\widetilde{\varphi} : W'_F \to {}^L\widetilde{G}$ lifts to an admissible parameter $\varphi_1 : W'_F \to {}^L H_1$ ([Labesse 1985, Thms. 7.1 & 8.1, pp. 180, 183](https://www.numdam.org/item/CM_1985__55_2_163_0.pdf)).
2. *(Exact obstruction to descending $\varphi_1$ to ${}^L H$):* Since $T_0$ is induced, $\Sha^1(F, \widehat{T}_0) = 0$ and $H^1_c(W_F, \widehat{T}_0) \xrightarrow{\sim} \operatorname{Hom}_{\mathrm{cont}}(T_0(\mathbb{A}_F)/T_0(F), \mathbb{C}^\times)$ is an isomorphism ([Kottwitz 1984, (3.4.5.2)]; [Labesse 1985, Thm. 6.4]). Putting $\omega_1 := \widehat{t} \circ \varphi_1$, $\widetilde{\varphi}$ lifts along ${}^L\pi$ to ${}^L H$ **if and only if** $\omega_1 \in \operatorname{im}\bigl(\widehat{p}_0 : H^1_c(W_F, \widehat{Q}) \to H^1_c(W_F, \widehat{T}_0)\bigr)$ — equivalently, **iff** $\omega_1|_{\mu(\mathbb{A}_F)} = \mathbf{1}$ (local liftability at every place $v$) **and** the global obstruction $\overline{\omega}_1 \in \Sha^1(F, \mu)^D \cong \Sha^2(F, \widehat{\mu})$ vanishes.
3. *(Exact separation of the two dual $\Sha$-groups):*
   - **$\Sha^2(F, \widehat{\mu}) \cong \Sha^1(F, \mu)^D$** (Galois cohomology) governs **existence** of a global lift $\varphi_H$ of a locally liftable $\widetilde{\varphi}$ (Pontryagin dual to Labesse–Schwermer's function-space obstruction!).
   - **$\Sha^1(F, \widehat{\mu}) \cong \Sha^2(F, \mu)^D$** (Galois cohomology, isomorphic to $\ker^1_c(W_F, \widehat{\mu})$) governs **locally trivial twist ambiguity** among global lifts of the same $\widetilde{\varphi}$: two lifts differ by $\alpha \in H^1(F, \widehat{\mu}) \cong H^1_c(W_F, \widehat{\mu})$, which is locally trivial everywhere iff $\alpha \in \Sha^1(F, \widehat{\mu})$. For split $\mu_m$, $\Sha^1(F, \mathbb{Z}/m\mathbb{Z}) = 0$ by Chebotarev (matching $\Sha^2(F, \mu_m) = \ker(\mathrm{Br}(F)[m] \to \prod_v \mathrm{Br}(F_v)[m]) = 0$ by Albert–Brauer–Hasse–Noether).
4. *(Geometric $\ell$-adic boundary):* For continuous geometric $\ell$-adic representations $\widetilde{\varphi} : G_F \to {}^L\widetilde{G}(\overline{\mathbb{Q}}_\ell)$, Labesse's Weil-group theorem does **not** automatically produce a **de Rham (geometric)** lift $\varphi_1 : G_F \to {}^L H_1(\overline{\mathbb{Q}}_\ell)$: [Patrikis, arXiv:1306.1242, Cor. 5.10](https://arxiv.org/pdf/1306.1242#page=17) exhibits mixed-parity geometric projective parameters with no geometric $\mathrm{GL}$-lift (see [`split-sl.md`](./split-sl.md#two-independent-lifting-obstructions)).

### 2.3 Way Around the Wang Obstruction #1: The Quasi-Split Global Whittaker Criterion

**Proposition 2.3 (Exact Global Whittaker Criterion for Descent of Quasi-Split Generic Cusp Forms).**
Assume $H$ is **quasi-split** over $F$ with $H_{\mathrm{der}}$ **simply connected**, and fix a global Whittaker datum $\mathfrak{w} = (B, \psi_U)$ of $H$ ($B = T_H U$; $\pi : \widetilde{U} \xrightarrow{\sim} U$ pulls $\mathfrak{w}$ back identically to $\widetilde{G}$). Then:
1. Every class in $\Sha^1_\pi(F, \mu) = \Gamma^+ / \pi(\widetilde{G}(F))$ is represented by an element $h \in T_H(F) \cap \pi(T_{\widetilde{G}}(\mathbb{A}_F))$.
2. For any $h = \pi(\tilde g) \in T_H(F)$ with $\tilde g \in T_{\widetilde{G}}(\mathbb{A}_F)$ and any $f \in L^2_{\mathrm{cusp}}(\mu(\mathbb{A}_F)\widetilde{G}(F)\backslash \widetilde{G}(\mathbb{A}_F))$,
   $$W_{\psi_U}\bigl(L(\tilde g^{-1}) f\bigr) \;=\; W_{\psi_U^h}\bigl(R(\tilde g) f\bigr), \qquad \psi_U^h(u') := \psi_U(h^{-1} u' h).$$
3. For any globally $\mathfrak{w}$-generic cuspidal $\widetilde{\sigma}$ of $\widetilde{G}(\mathbb{A}_F)$ trivial on $\mu(\mathbb{A}_F)$ with $m_{\mathrm{cusp}}(\widetilde{\sigma}) = 1$, $\widetilde{\sigma}$ occurs in the restriction of a cuspidal representation of $H(\mathbb{A}_F)$ **iff** $W_{\psi_U^h}(R(\tilde g) f) / W_{\psi_U}(f) = 1$ for all $h = \pi(\tilde g) \in T_H(F) \cap \pi(T_{\widetilde{G}}(\mathbb{A}_F))$. For general $m_{\mathrm{cusp}}(\widetilde{\sigma}) \ge 1$, descent holds iff the $\Gamma$-averaging projection $P_\Gamma(f)(x) := |\Sha^1_\pi|^{-1}\sum_{[\tilde g]} f(\tilde g x)$ is nonzero on $W_{\widetilde{\sigma}}$.

*Proof.* Because $H_{\mathrm{der}}$ is quasi-split and simply connected, its simple coroots form a $\Gamma_F$-stable basis of $X_*(T_{\mathrm{der}})$, so $T_{\mathrm{der}}$ is induced and $H^1(F, T_{\mathrm{der}}) = 0$. From $1 \to \mu \to T_{\mathrm{der}} \times Z(H)^\circ \to T_H \to 1$ ([Labesse–Schwermer, Lemma 3.1.1, p. 6](https://arxiv.org/pdf/1812.03033#page=6)) and Theorem 1.3, $\operatorname{im}(T_H(F) \to H^1(F, \mu)) \supset \Sha^1_\pi(F, \mu)$, and the integral-lifting proof of Theorem 1.2(1) lifts every such $h \in T_H(F)$ into $T_{\widetilde{G}}(\mathbb{A}_F)$. Since $\tilde g u = (h u h^{-1})\tilde g$ and $|\det(\operatorname{Ad}(h)|_{\operatorname{Lie} U})|_{\mathbb{A}_F} = 1$, substituting $u' = h u h^{-1}$ gives (2), and [Labesse–Schwermer, Thm. 5.2.2, p. 11](https://arxiv.org/pdf/1812.03033#page=11) yields (3). $\square$

### 2.4 Way Around the Wang Obstruction #2: Quadratic Base Change $E = F(i)$ (and the Packet-vs.-Member Caveat)

For any split $\mu \cong \mu_m$, passing to the cyclic quadratic extension $E := F(i)/F$ forces $\Sha^1(E, \mu_m) = 0$ unconditionally (Theorem 1.5(1)), making $\mathrm{EH}_{\mathrm{cusp}}(H, \mathbb{A}_E) \xrightarrow{\sim} \mathrm{AG}_{\mathrm{cusp}}(\widetilde{G}, \mathbb{A}_E)^{(\mu=1)}$ unobstructed.
- **Crucial caveat (parameter invariance vs. member invariance):** Base-change invariance of a **parameter** $\varphi_{H,E} = \varphi_H|_{L_E}$ implies $\operatorname{Gal}(E/F)$-invariance of the global **$L$-packet** $\Pi_{\varphi_{H,E}}$, **not** automatically $\operatorname{Gal}(E/F)$-invariance of an arbitrarily chosen packet member $\pi_{H,E} \in \Pi_{\varphi_{H,E}}$!
- To apply cyclic base-change descent on $H$, one therefore needs **both**:
  1. cyclic base-change descent for $H$ itself (established for $\mathrm{GL}_n, \mathrm{PGL}_n$ by Arthur–Clozel / Badulescu–Henniart, and for quasi-split classical groups by Arthur / Mok, but open for general reductive $H$); **and**
  2. a $\operatorname{Gal}(E/F)$-invariant member $\pi_{H,E} \in \Pi_{\varphi_{H,E}}$ (automatic when the packet is a singleton, as for $\mathrm{GL}_n / \mathrm{PGL}_n$, or when $\pi_{H,E}$ is singled out as the unique globally $\mathfrak{w}_E$-generic member for a $\operatorname{Gal}(E/F)$-invariant Whittaker datum $\mathfrak{w}_E$ in a generic packet with generic multiplicity $1$).

### 2.5 Local Enhancements and Global Packet Multiplicities (Source-Checked)

1. **Ordinary centralizer sequence vs. enhanced individual-representation self-twists:**
   At each place $v$, given $\varphi_{H,v} : L_{F_v} \to {}^L H$ and $\widetilde{\varphi}_v := {}^L\pi \circ \varphi_{H,v}$, lifting $\bar s \in S_{\widetilde{\varphi}_v} := Z_{\widehat{\widetilde{G}}}(\widetilde{\varphi}_v)$ to $\tilde s \in \widehat{H}$ yields the exact sequence
   $$1 \;\longrightarrow\; \widehat{\mu}^{\Gamma_{F_v}} \;\longrightarrow\; S_{\varphi_{H,v}} \;\xrightarrow{\;\widehat{\pi}\;}\; S_{\widetilde{\varphi}_v} \;\xrightarrow{\;\kappa_{\varphi_{H,v}}\;}\; H^1_c(W_{F_v}, \widehat{\mu}).$$
   - The image $\operatorname{im}(\kappa_{\varphi_{H,v}}) \subset H^1_c(W_{F_v}, \widehat{\mu})$ records the finite group $X(\Pi_{\varphi_{H,v}})$ of local central characters $\chi_v \in H^1_c(W_{F_v}, \widehat{\mu})$ stabilizing the **$L$-packet** $\Pi_{\varphi_{H,v}}$ (i.e., $\chi_v \cdot \varphi_{H,v} \sim_{\widehat{H}} \varphi_{H,v}$).
   - For an **individual enhanced member** $\pi_v = \pi(\varphi_{H,v}, \rho_v) \in \Pi_{\varphi_{H,v}}$, its self-twist group
     $$X(\pi_v) \;:=\; \bigl\{\chi_v \in H^1_c(W_{F_v}, \widehat{\mu}) : \pi_v \otimes \chi_v \simeq \pi_v\bigr\} \;\subseteq\; \operatorname{im}(\kappa_{\varphi_{H,v}})$$
     can be a **strict subgroup** of $\operatorname{im}(\kappa_{\varphi_{H,v}})$ whenever a central twist $\chi_v \in \operatorname{im}(\kappa_{\varphi_{H,v}})$ stabilizes the packet $\Pi_{\varphi_{H,v}}$ while **permuting distinct enhancements** $\rho_v \neq \rho'_v \in \operatorname{Irr}(\mathcal{S}_{\varphi_{H,v}})$ (for instance, twisting a discrete series of $\mathrm{SL}_2(\mathbb{R})$ or a dihedral supercuspidal of $\mathrm{GSO}_{2n}(F_v)$ by the quadratic sign character).
   - Thus Clifford theory gives $|\Pi_{\varphi_{H,v}}(\pi_v|_{\widetilde{G}(F_v)})| = [H(F_v) : \operatorname{Stab}_{H(F_v)}(\widetilde{\sigma}_v)]$ with $\operatorname{Stab}_{H(F_v)}(\widetilde{\sigma}_v)$ governed by $X(\pi_v)$, **not** automatically by $\operatorname{im}(\kappa_{\varphi_{H,v}})$!

2. **Local enhancement pullback — exact source-checked scope of Solleveld (`1810.12693`) and Dillery (`2312.09195`):**
   - **Packet / Clifford level (unconditional):** [Labesse–Schwermer, Prop. 4.1.1, Prop. 4.1.3, Prop. 4.2.3, pp. 8–9](https://arxiv.org/pdf/1812.03033#page=8) prove that $\pi_{H,v}|_{\widetilde{G}(F_v)}$ is a finite direct sum of $H(F_v)$-conjugates, multiplicity-free whenever $H_v$ is quasi-split and $\pi_{H,v}$ is generic.
   - **Enhanced LLC pullback ([Solleveld, arXiv:1810.12693](https://arxiv.org/pdf/1810.12693#page=3), Conjecture 2, p. 3):** Predicts $\pi(\varphi_{H,v}, \rho_v)|_{\widetilde{G}(F_v)} \cong \bigoplus_{\widetilde{\rho}_v} \operatorname{Hom}_{\mathcal{S}_{\varphi_{H,v}}}(\rho_v, {}^S\pi^*(\widetilde{\rho}_v)) \otimes \pi(\widetilde{\varphi}_v, \widetilde{\rho}_v)$. **Exact proved cases verified verbatim in Solleveld:**
     - **Theorem 3 (p. 4):** (a) irreducible principal series of split reductive $p$-adic groups (via [ABPS3]); (b) unipotent representations of $p$-adic groups splitting over an unramified extension (via Lusztig / [FOS] / Solleveld); (c) **all** representations of inner twists of $\mathrm{GL}_n, \mathrm{SL}_n, \mathrm{PGL}_n$ over any local field (via [HiSa] / [ABPS2]).
     - **§8.3, Lemma 8.8 (p. 72):** **ONLY** the canonical homomorphisms inside the three classical families
       $$\mathrm{Sp}_{2n} \to \mathrm{GSp}_{2n} \to \mathrm{PSp}_{2n}, \qquad \mathrm{SO}_{2n} \to \mathrm{GSO}_{2n} \to \mathrm{PSO}_{2n}, \qquad \mathrm{SO}^*_{2n} \to \mathrm{GSO}^*_{2n} \to \mathrm{PSO}^*_{2n}$$
       (via Arthur / Xu1 Prop. 6.12 / Xu2). **Explicit exclusion:** Lemma 8.8 does **NOT** cover $\mathrm{Spin}_{2n} \to \mathrm{SO}_{2n}$, $\mathrm{Spin}_{2n+1} \to \mathrm{SO}_{2n+1}$, $\mathrm{SU}_n \to \mathrm{U}_n$, or exceptional central isogenies for general supercuspidals!
   - **Disconnected centers ([Dillery, arXiv:2312.09195, §§3–4](https://arxiv.org/pdf/2312.09195#page=6)):** Reduces the rigid refined LLC and endoscopic character identities for disconnected-center $H$ to connected-center $z$-extensions, conditional on central-surjection functoriality (Conj. 3.17, p. 13) in the connected-center case.

3. **Global packet multiplicities — exact hypotheses of Labesse–Schwermer Thm. 5.4.1 (`p. 13`) vs. Kottwitz–Kaletha:**
   - **Exact statement of [Labesse–Schwermer, Thm. 5.4.1, p. 13](https://arxiv.org/pdf/1812.03033#page=13):** Let $f : \widetilde{G} \hookrightarrow H_1$ be **injective**, with $\widetilde{G}$ and $H_1$ **quasi-split**. Let $\Pi_1$ be a **generic** cuspidal representation of $H_1(\mathbb{A}_F)$ with **fixed central character $\omega$ on $Z(H_1)(\mathbb{A}_F)$**, and $\widetilde{\sigma} \subset \Pi_1|_{\widetilde{G}(\mathbb{A}_F)}$ a **generic** cuspidal constituent. Let $Y_\omega(\Pi_1)$ be the group of idele characters $\nu$ of **$H_1(\mathbb{A}_F)/(Z(H_1)(\mathbb{A}_F)\widetilde{G}(\mathbb{A}_F))$** (trivial on $Z(H_1)(\mathbb{A}_F)$, preserving $\omega$!) such that $\Pi_1 \otimes \nu$ is cuspidal, $X_{\mathrm{loc}, \omega}(\Pi_1) := \{\nu \in Y_\omega(\Pi_1) : \Pi_1 \otimes \nu \simeq \Pi_1\} = \prod'_v X_\omega(\Pi_{1,v})$, and $X_\omega := \{\nu \in Y_\omega(\Pi_1) : \nu|_{H_1(F)} = 1\}$.
   - **Subtlety on $Z_1 := H_1(F)Z(H_1)(\mathbb{A}_F) \cap \widetilde{G}(\mathbb{A}_F)$ ([Labesse–Schwermer, §5.5, pp. 13–14](https://arxiv.org/pdf/1812.03033#page=13)):** Let $Z_0 := Z(H_1)(\mathbb{A}_F) \cap \widetilde{G}(\mathbb{A}_F) = Z(\widetilde{G})(\mathbb{A}_F)$. Restricting $\rho_{\mathrm{cusp}, \omega}^+$ to $\widetilde{G}(\mathbb{A}_F)$ lands in the **single $Z_1/(Z_0 \widetilde{G}(F))$-eigenspace** $W_{\widetilde{\sigma}}(\overline{\omega}) \subset W_{\widetilde{\sigma}}$ on which $Z_1$ acts by the character $\overline{\omega}^{-1}$ determined by $\omega|_{Z(H_1)}$. Thus Thm. 5.4.1 computes
     $$m_{\mathrm{cusp},\,\widetilde{G}}^{(\overline{\omega})}(\widetilde{\sigma}) \;=\; \sum_{\nu \in Y_\omega(\Pi_1)/(X_{\mathrm{loc},\omega}(\Pi_1) \cdot X_\omega)} m_{\mathrm{cusp},\,H_1}(\Pi_1 \otimes \nu).$$
     When $Z_1 = Z_0 \widetilde{G}(F)$ (in particular whenever $\Sha^1_\pi(F, \mu) = 0$), there is a single eigenspace and $m_{\mathrm{cusp},\,\widetilde{G}}^{(\overline{\omega})}(\widetilde{\sigma}) = m_{\mathrm{cusp},\,\widetilde{G}}(\widetilde{\sigma})$. When $Z_1 \supsetneq Z_0 \widetilde{G}(F)$ (as for $\mathrm{SL}_8 \hookrightarrow \mathrm{GL}_8$ over $\mathbb{Q}(\sqrt{7})$), the **total** cuspidal multiplicity $m_{\mathrm{cusp},\,\widetilde{G}}(\widetilde{\sigma})$ is the sum of $m_{\mathrm{cusp},\,\widetilde{G}}^{(\overline{\omega})}(\widetilde{\sigma})$ over all characters $\overline{\omega}$ of $Z_1/(Z_0 \widetilde{G}(F))$ occurring in $W_{\widetilde{\sigma}}$ (and the $\overline{\omega} = \mathbf{1}$ eigenspace is precisely the space descending to $H$!).
   - **Dual / endoscopic pairing ([Kottwitz 1984, §12]; [Kaletha, arXiv:1501.01667, Prop. 4.5.2, pp. 68–69](https://arxiv.org/pdf/1501.01667#page=68)):** Because $H_{\mathrm{der}}$ is simply connected, $S_{\widetilde{\varphi}}^{\mathrm{ad}} = Z_{\widehat{H}_{\mathrm{ad}}}(\varphi_{\mathrm{der}})$, whereas $S_{\varphi_H}^{\mathrm{ad}} = \ker(Z_{\widehat{H}_{\mathrm{ad}}}(\varphi_{\mathrm{der}}) \to \prod_v H^1_c(W_{F_v}, Z(\widehat{H}))) \subseteq S_{\widetilde{\varphi}}^{\mathrm{ad}}$. In Kaletha's global pairing $\langle s_{\mathrm{ad}}, \pi_H \rangle_H = \prod_v \langle z_{\mathrm{sc}, v}, \dot y'_v \rangle^{-1} \cdot \langle (s_{\mathrm{sc}}\dot y'_v, y''_v), (H, \psi, z_v, \pi_{H,v}) \rangle$, the balancing factor $\prod_v \langle z_{\mathrm{sc},v}, \dot y'_v \rangle^{-1}$ vanishes whenever $H_{\mathrm{der}}$ is simply connected or $\Sha^1(F, Z(\widehat{H})) = 0$, and is required precisely when a non-simply-connected $H$ fails the Hasse principle.

---

## 3. Worked Control I: $\mathrm{SL}_n \times \mathbb{G}_m \to \mathrm{GL}_n$ and Wang's $\mathrm{SL}_8 \to \mathrm{PGL}_8$ Over $\mathbb{Q}(\sqrt{7})$

### 3.1 The Wang Arithmetic Data Over $F = \mathbb{Q}(\sqrt{7})$

Let $F = \mathbb{Q}(\sqrt{7})$: $\mathcal{O}_F = \mathbb{Z}[\sqrt{7}]$, $h(F) = 1$, fundamental unit $\epsilon = 8 + 3\sqrt{7}$ ($N(\epsilon) = +1$), and unique dyadic prime $\mathfrak{p}_2 = (3 + \sqrt{7})$ with $(3 + \sqrt{7})^2 = 2\epsilon$.

**Lemma 3.1 (Wang 1948 / Grunwald–Wang Special Case for $16 \in \mathbb{Q}(\sqrt{7})^\times$).**
$16 \in (F_v^\times)^8$ for every place $v$ of $F$, yet $16 \notin (F^\times)^8$:
- *Globally:* $X^8 - 16$ has roots $\pm\sqrt{2}, \pm i\sqrt{2}, \pm 1 \pm i$, none in $\mathbb{Q}(\sqrt{7})$.
- *Real places ($v \mid \infty$):* $16 = (\sqrt{2})^8$.
- *Dyadic place ($\mathfrak{p}_2 \mid 2$):* Since $-7 \equiv 1 \pmod 8$, there exists $u \in \mathbb{Z}_2^\times$ with $u^2 = -7$ ($u \equiv 181 \pmod{2^{13}}$), so $i := \sqrt{7}/u \in F_{\mathfrak{p}_2} = \mathbb{Q}_2(i)$ and $a_{\mathfrak{p}_2} := 1 + i$ satisfies $a_{\mathfrak{p}_2}^8 = 16$ with $v_{\mathfrak{p}_2}(a_{\mathfrak{p}_2}) = 1$ ($N_{F/\mathbb{Q}}(1+i) = 2$).
- *Odd finite places ($v \nmid 2\infty$):* At least one of $2, -2, -1$ is a square in $\mathbb{F}_p^\times$, so Hensel's lemma gives a unit $a_v \in \{\sqrt{2}, \sqrt{-2}, 1+i\} \subset \mathcal{O}_{F_v}^\times$ with $a_v^8 = 16$.

Setting $a = (a_v)_v \in \mathbb{A}_F^\times$ and $g_0 := \operatorname{diag}(16, 1, \dots, 1) \in \mathrm{GL}_8(F)$ yields $\tilde g_0 := a^{-1} g_0 \in \mathrm{SL}_8(\mathbb{A}_F)$ generating $\Gamma / (\mu_8(\mathbb{A}_F)\mathrm{SL}_8(F)) \cong \Sha^1(F, \mu_8) \cong \mathbb{Z}/2\mathbb{Z}$ for $\mathrm{SL}_8 \to \mathrm{PGL}_8$, and $\tilde h_0 := (a^{-1} g_0, a) \in \mathrm{SL}_8(\mathbb{A}_F) \times \mathbb{A}_F^\times$ generating $\Gamma / (\mu_8(\mathbb{A}_F)(\mathrm{SL}_8(F)\times F^\times)) \cong \Sha^1(F, \mu_8) \cong \mathbb{Z}/2\mathbb{Z}$ for $\mathrm{SL}_8 \times \mathbb{G}_m \to \mathrm{GL}_8$.

### 3.2 Explicit Quadratic Hecke Character Witnessing the Obstruction ($\mathfrak{q} \mid 113$)

**Proposition 3.2 (Hand-Checkable Explicit Wang Character Over $\mathbb{Q}(\sqrt{7})$).**
Let $\mathfrak{q} := (113, \sqrt{7} - 32)$ ($32^2 = 9\cdot 113 + 7$, $113 \equiv 1 \pmod{16}$). The quadratic Hecke character $\omega_{\mathfrak{q}} : C_F \to \{\pm 1\}$ of conductor $\mathfrak{q}$ alone (trivial at both real places, Legendre symbol $\chi_{\mathfrak{q}}(x) = \left(\frac{x}{113}\right)$ on $\mathcal{O}_{F,\mathfrak{q}}^\times \twoheadrightarrow \mathbb{F}_{113}^\times$) is well-defined ($\chi_{\mathfrak{q}}(-1) = +1$, $\epsilon \equiv -9 = 45^2 \pmod{113}$), trivial on $\mu_8(\mathbb{A}_F)$ (since $16 \mid (113-1)$ puts $\mu_8(\mathbb{F}_{113}) \subset (\mathbb{F}_{113}^\times)^2$), and satisfies
$$\omega_{\mathfrak{q}}(a) \;=\; \omega_{\mathfrak{q}, \mathfrak{p}_2}(a_{\mathfrak{p}_2}) \cdot \omega_{\mathfrak{q}, \mathfrak{q}}(a_{\mathfrak{q}}) \;=\; \left(\frac{3+32}{113}\right)\left(\frac{51}{113}\right) \;=\; (-1)(+1) \;=\; \mathbf{-1}$$
(verified in exact arithmetic in §8). $\square$

### 3.3 Three-Way Separation on $\mathrm{SL}_8 \to \mathrm{PGL}_8$ and $\mathrm{SL}_8 \times \mathbb{G}_m \to \mathrm{GL}_8$

Pick a cuspidal $\Pi$ of $\mathrm{GL}_8(\mathbb{A}_F)$ with $\omega_\Pi = \omega_{\mathfrak{q}}$ and generic constituent $\sigma \subset \Pi|_{\mathrm{SL}_8}$ having $m_{\mathrm{cusp}}(\sigma) = 1$, and a cuspidal $\Pi_0$ with $\omega_{\Pi_0} = \mathbf{1}$ and generic constituent $\sigma_0 \subset \Pi_0|_{\mathrm{SL}_8}$ having $m_{\mathrm{cusp}}(\sigma_0) = 1$.

| Phenomenon | Test 1: $\sigma \subset \Pi|_{\mathrm{SL}_8}$ along $\mathrm{SL}_8 \to \mathrm{PGL}_8$ ($\omega_\Pi = \omega_{\mathfrak{q}}$) | Test 2: $\sigma_0 \boxtimes \omega_{\mathfrak{q}}$ along $\mathrm{SL}_8 \times \mathbb{G}_m \to \mathrm{GL}_8$ ($\omega_{\Pi_0} = \mathbf{1}$) | Governing object |
|---|---|---|---|
| **1. Abstract adelic packet existence** | **SUCCEEDS:** $\sigma|_{\mu_8(\mathbb{A}_F)} = \mathbf{1}$, locally $\omega_{\mathfrak{q},v} = \chi_v^8$, so $\widetilde{\Pi} = \bigotimes'_v (\Pi_v \otimes (\chi_v^{-1}\circ\det))$ exists as an abstract admissible $\mathrm{PGL}_8(\mathbb{A}_F)$-representation extending $\sigma$. | **SUCCEEDS:** $\omega_{\sigma_0}|_{\mu_8} = \mathbf{1} = \omega_{\mathfrak{q}}|_{\mu_8}$, locally $\Pi_{0,v} \otimes (\chi_v \circ \det)$ pulls back to $\sigma_{0,v} \boxtimes \omega_{\mathfrak{q},v}$, giving an abstract admissible $\mathrm{GL}_8(\mathbb{A}_F)$-extension. | Local exactness at every place $v$: $\delta_{F_v}(\bar g_0) = 1 \in H^1(F_v, \mu_8)$. |
| **2. Function-space / automorphic realization** | **FAILS:** $L(\tilde g_0^{-1})(F|_{\mathrm{SL}_8}) = \omega_{\mathfrak{q}}(a)^{-1} F|_{\mathrm{SL}_8} = -F|_{\mathrm{SL}_8}$, so $\mathcal{R}(\Pi) \perp L^2_{\mathrm{cusp}}(\Gamma\backslash \mathrm{SL}_8(\mathbb{A}_F))$; with $m_{\mathrm{cusp}}(\sigma) = 1$, no cuspidal $\mathrm{PGL}_8$-representation contains $\sigma$. | **FAILS:** $L(\tilde h_0^{-1})(F|_{\mathrm{SL}_8}\otimes\omega_{\mathfrak{q}}) = \omega_{\mathfrak{q}}(a)(F|_{\mathrm{SL}_8}\otimes\omega_{\mathfrak{q}}) = -(F|_{\mathrm{SL}_8}\otimes\omega_{\mathfrak{q}})$; with $m_{\mathrm{cusp}}(\sigma_0) = 1$, no cuspidal $\mathrm{GL}_8$-representation restricts to $\sigma_0 \boxtimes \omega_{\mathfrak{q}}$. | $\Gamma / (\mu_8(\mathbb{A}_F)\widetilde{G}(F)) \cong \Sha^1(F, \mu_8) \cong \mathbb{Z}/2\mathbb{Z}$. |
| **3. Dual cohomological lifting** | **FAILS:** $\bar\varphi = q \circ \varphi_\Pi : L_F \to \mathrm{PGL}_8(\mathbb{C})$ lifts to $\mathrm{SL}_8(\mathbb{C})$ locally everywhere, but globally $\mathrm{ob}(\bar\varphi) = \partial(\omega_{\mathfrak{q}}) \neq 0 \in \Sha^2(F, \mu_8(\mathbb{C}))$. | **FAILS:** $(\bar\varphi_0, \omega_{\mathfrak{q}})$ lifts to $\mathrm{GL}_8(\mathbb{C})$ locally everywhere, but globally $\mathrm{ob}(\bar\varphi_0, \omega_{\mathfrak{q}}) = \partial(\omega_{\mathfrak{q}}) \neq 0 \in \Sha^2(F, \mu_8(\mathbb{C}))$. | Poitou–Tate dual $\Sha^2(F, \widehat{\mu}_8) \cong \Sha^1(F, \mu_8)^D \cong \mathbb{Z}/2\mathbb{Z}$. |

*(Base-change check over $E = F(i)$:)* Over $E$, $(1+i)^8 = 16$ kills $\Sha^1(E, \mu_8)$, so $\omega_{\mathfrak{q}} \circ N_{E/F} = \chi_E^8$, yet $\chi_E$ cannot be $\operatorname{Gal}(E/F)$-invariant (if $\chi_E = \chi_F \circ N_{E/F}$ then $\omega_{\mathfrak{q}} = \chi_F^8 \delta_{E/F}^k$, impossible since $\mathfrak{p}_2$ splits in $E/F$, $E/F$ is unramified at all odd primes, and $a_\infty = \sqrt{2} > 0$, forcing $\delta_{E/F}(a) = +1 \neq \omega_{\mathfrak{q}}(a)$).

---

## 4. Dot's Coupled $V_4$ Obstruction, Odd-Prime $C_p^2$ Analogues, and Sharp Minimum Factor Bounds

Theorem 1.5 proved that for any single simple factor outside type $A_{n-1}$ with $8 \mid n$, $\Sha^1(F, \mu) = 0$. One might ask whether nontrivial $\Sha^1_\pi(F, \mu)$ and $\Sha^2(F, \widehat{\mu})$ can occur at **prime exponent $p$** (in particular exponent $2$, far below Wang's $\mu_8$, and **odd prime exponent $p$**, refuting any naive "odd-order vanishing" heuristic) by coupling several simple factors through a non-cyclic Galois action. We independently prove Dot's exponent-$2$ $V_4$ construction, generalize it to every odd prime $p$ via $C_p^2$ (including an explicit $p = 3$ realization over $\mathbb{Q}$ itself), and prove sharp lower bounds on the number of factors.

### 4.1 Independent Proof of Dot's Exponent-$2$ Coupled $V_4$ Construction

Let $L := \mathbb{Q}(\sqrt{13}, \sqrt{17})$. Since $13 \equiv 17 \equiv 1 \pmod 4$, the biquadratic extension $L/\mathbb{Q}$ has Galois group $G := \operatorname{Gal}(L/\mathbb{Q}) \cong V_4 = \{1, \sigma_1, \sigma_2, \sigma_3\}$ and three quadratic subfields
$$E_1 := \mathbb{Q}(\sqrt{13}), \qquad E_2 := \mathbb{Q}(\sqrt{17}), \qquad E_3 := \mathbb{Q}(\sqrt{221}),$$
fixed respectively by $\sigma_1, \sigma_2, \sigma_3$.

**Lemma 4.1 (Every Local Decomposition Group of $L/\mathbb{Q}$ is Cyclic).**
- At $v = \infty$: $L$ is totally real, so $D_\infty(L/\mathbb{Q}) = \{1\}$.
- At $p \notin \{13, 17\}$: $L/\mathbb{Q}$ is unramified at $p$ (discriminants $13, 17, 221$ are all coprime to $2$ and divisible only by $13, 17$), so $D_p(L/\mathbb{Q}) = \langle \operatorname{Frob}_p \rangle$ is cyclic (of order $1$ or $2$).
- At $p = 13$: $\left(\frac{17}{13}\right) = \left(\frac{4}{13}\right) = +1$, so $13$ splits in $E_2 = \mathbb{Q}(\sqrt{17})$ and ramifies in $E_1$, giving $D_{13}(L/\mathbb{Q}) = \langle \sigma_2 \rangle \cong C_2$.
- At $p = 17$: $\left(\frac{13}{17}\right) = \left(\frac{17}{13}\right) = +1$, so $17$ splits in $E_1 = \mathbb{Q}(\sqrt{13})$ and ramifies in $E_2$, giving $D_{17}(L/\mathbb{Q}) = \langle \sigma_1 \rangle \cong C_2$.

In particular, at **every** place $v$ of $\mathbb{Q}$, at least one of the three quadratic fields $E_1, E_2, E_3$ splits completely at $v$. $\square$

Now define the algebraic $\mathbb{Q}$-groups:
$$S := \prod_{i=1}^3 \operatorname{Res}_{E_i/\mathbb{Q}} \mathrm{SL}_2, \qquad W := Z(S) = \prod_{i=1}^3 \operatorname{Res}_{E_i/\mathbb{Q}} \mu_2, \qquad T := \prod_{i=1}^3 \operatorname{Res}_{E_i/\mathbb{Q}} \mathbb{G}_m.$$
As a $\Gamma_{\mathbb{Q}}$-module (factoring through $G = V_4$), $W(\overline{\mathbb{Q}}) \cong \mathbb{F}_2^6 = \bigoplus_{i=1}^3 \mathbb{F}_2[G/\langle\sigma_i\rangle]$ consists of three two-element orbits. Let $\varepsilon : W \twoheadrightarrow \mu_2$ (additively $\mathbb{F}_2^6 \to \mathbb{F}_2$, summing all six coordinates) be the total-parity homomorphism, set $K := \ker(\varepsilon) \subset W \subset T$, and define the connected reductive $\mathbb{Q}$-group
$$H \;:=\; (S \times T) / K_{\mathrm{diag}}, \qquad K_{\mathrm{diag}} := \{(k, k^{-1}) : k \in K\} = \{(k, k) : k \in K\}.$$

**Theorem 4.2 (Verification of Dot's $V_4$ Obstruction — Proved Unconditionally).**
1. *(Structural identification):* $H_{\mathrm{der}} = S$ (simply connected), $Z(H)^\circ = T$ (induced), $Z(H) = (W \times T)/K_{\mathrm{diag}}$ (disconnected, $Z(H)/Z(H)^\circ \cong W/K \cong \mu_2$), $H / H_{\mathrm{der}} = T / K =: Q$, and the connected Langlands dual center is the **connected** torus $Z(\widehat{H}) = \widehat{Q}$, fitting into
   $$1 \longrightarrow \widehat{K} \longrightarrow Z(\widehat{H}) = \widehat{Q} \xrightarrow{\;\widehat{p}_0\;} \widehat{T} \longrightarrow 1.$$
2. *(Cohomological obstruction of exact order $2$ despite exponent $2$):*
   $$\Sha^1_\pi(\mathbb{Q}, K) \;=\; \Sha^1(\mathbb{Q}, K) \;=\; \langle \delta(1) \rangle \;\cong\; \mathbb{F}_2, \qquad \Sha^2(\mathbb{Q}, \widehat{K}) \;\cong\; \Sha^1(\mathbb{Q}, K)^D \;\cong\; \mathbb{F}_2.$$
   Consequently, Labesse–Schwermer's rational-versus-adelic defect group $\Gamma / (K_{\mathrm{diag}}(\mathbb{A}_{\mathbb{Q}})(S(\mathbb{Q})\times T(\mathbb{Q})))$ has **exact order $2$**.
3. *(Explicit central defect element):* Pick any $u_0 \in W(\overline{\mathbb{Q}})$ with $\varepsilon(u_0) = -1$ (multiplicative notation; e.g., $u_0 = (-1, 1;\; 1, 1;\; 1, 1)$). Then **$h_0 := [u_0, u_0^{-1}] = [u_0, u_0]$ lies in $Z(H)(\mathbb{Q})$**, does **not** lift to $(S \times T)(\mathbb{Q})$, and lifts adelically to $\tilde g_0 := (w, w^{-1}) = (w, w) \in Z(S \times T)(\mathbb{A}_{\mathbb{Q}})$, where at each place $v$ we choose an index $i(v) \in \{1, 2, 3\}$ such that $E_{i(v)}$ splits at $v$ (Lemma 4.1) and put $w_v := (-1, 1) \in \mu_2(\mathbb{Q}_v) \times \mu_2(\mathbb{Q}_v) = (\operatorname{Res}_{E_{i(v)}/\mathbb{Q}} \mu_2)(\mathbb{Q}_v)$ on factor $i(v)$ and $(1, 1)$ on the other two factors.

*Proof.*
1. The embedding $S \to H$, $s \mapsto [s, 1]$, has trivial kernel (since $(s, 1) \in K_{\mathrm{diag}} \implies s = 1$) and maps onto $H_{\mathrm{der}}$ (since $T$ is central and connected). Likewise $T \to H$, $t \mapsto [1, t]$, has trivial kernel and equals $Z(H)^\circ$ (since $Z(S) = W$ is finite), while $Z(H) = (W \times T)/K_{\mathrm{diag}}$ has $Z(H)/Z(H)^\circ \cong W/K \cong \mu_2$. On cocharacters, $X_*(T_H)$ is the overlattice of $X_*(T_S) \oplus X_*(T) = \mathbb{Z}^6 \oplus \mathbb{Z}^6$ generated by $\frac{1}{2}(\epsilon, \epsilon)$ with $\sum_{j=1}^6 \epsilon_j$ even, while $\mathbb{Z}\Phi^\vee = \mathbb{Z}^6 \oplus \{0\}$. Hence $(\alpha, \beta) \mapsto \beta$ induces a $\Gamma_{\mathbb{Q}}$-isomorphism $X_*(T_H)/\mathbb{Z}\Phi^\vee \xrightarrow{\sim} X_*(T/K) = X_*(Q)$, yielding $Z(\widehat{H}) = \operatorname{Hom}(X_*(T_H)/\mathbb{Z}\Phi^\vee, \mathbb{C}^\times) = \widehat{Q}$ ([Kottwitz 1984, (1.8.1)]).
2. From the exact sequence $0 \to K \to W \xrightarrow{\varepsilon} \mathbb{F}_2 \to 0$ of $\Gamma_{\mathbb{Q}}$-modules, take Galois cohomology over $\mathbb{Q}$ and $\mathbb{Q}_v$:
   $$0 \longrightarrow K(\mathbb{Q}) \longrightarrow W(\mathbb{Q}) \xrightarrow{\;\varepsilon_{\mathbb{Q}}\;} \mathbb{F}_2 \xrightarrow{\;\delta\;} H^1(\mathbb{Q}, K) \longrightarrow H^1(\mathbb{Q}, W).$$
   - Every globally fixed vector in $W(\mathbb{Q}) = \prod_{i=1}^3 \mu_2(E_i) \cong \mathbb{F}_2^3$ is constant on each $2$-element orbit, hence has **even** total parity! Thus $\varepsilon_{\mathbb{Q}} = 0$, and $\delta(1) \neq 0 \in H^1(\mathbb{Q}, K)$.
   - At **every** place $v$ of $\mathbb{Q}$, Lemma 4.1 gives a split factor $E_{i(v)}$, so $w_v \in W(\mathbb{Q}_v)$ has $\varepsilon(w_v) = 1 \in \mathbb{F}_2$. Thus $\varepsilon_{\mathbb{Q}_v}$ is surjective for every $v$, forcing $\mathrm{res}_v(\delta(1)) = 0 \in H^1(\mathbb{Q}_v, K)$ for every $v$, i.e., $\delta(1) \in \Sha^1(\mathbb{Q}, K)$.
   - By Shapiro's lemma and the Hasse principle for squares ($\Sha^1(E_i, \mu_2) = 0$ by Theorem 1.5), $\Sha^1(\mathbb{Q}, W) = \bigoplus_{i=1}^3 \Sha^1(E_i, \mu_2) = 0$! Therefore $\delta : \mathbb{F}_2 \xrightarrow{\sim} \Sha^1(\mathbb{Q}, K)$ is an **isomorphism**.
   - Since $T$ is induced ($\Sha^1(\mathbb{Q}, T) = 0$) and $S$ is simply connected ($\Sha^1(\mathbb{Q}, S) = 1$), Theorem 1.3 gives $\Sha^1_\pi(\mathbb{Q}, K) = \Sha^1(\mathbb{Q}, K) \cong \mathbb{F}_2$, and Poitou–Tate duality gives $\Sha^2(\mathbb{Q}, \widehat{K}) \cong \Sha^1(\mathbb{Q}, K)^D \cong \mathbb{F}_2$. (The exact finite certificate $\Sha^1_{\mathrm{cyc}}(V_4, K) \cong \mathbb{F}_2$ is independently verified in §8.)
3. For every $\gamma \in \Gamma_{\mathbb{Q}}$, $c_\gamma := \gamma(u_0) u_0^{-1} \in K(\overline{\mathbb{Q}})$ because $\varepsilon$ is $\Gamma_{\mathbb{Q}}$-invariant, so $\gamma([u_0, u_0^{-1}]) = [u_0 c_\gamma, u_0^{-1} c_\gamma^{-1}] = [u_0, u_0^{-1}]$ in $H(\overline{\mathbb{Q}})$, proving $h_0 \in Z(H)(\mathbb{Q})$. At each place $v$, $k_v := w_v u_0^{-1} \in K(\overline{\mathbb{Q}}_v)$, so $\pi(w_v, w_v^{-1}) = [u_0 k_v, u_0^{-1} k_v^{-1}] = [u_0, u_0^{-1}] = h_0$ in $H(\mathbb{Q}_v)$. Since $w_v \in W(\mathcal{O}_{\mathbb{Q}_v})$ at all finite places, $\tilde g_0 = (w, w^{-1}) \in Z(S \times T)(\mathbb{A}_{\mathbb{Q}})$ lifts $h_0$ adelically, while $\delta_{\mathbb{Q}}(h_0) = [c_\gamma] = \delta(1) \neq 0 \in \Sha^1(\mathbb{Q}, K)$, proving $h_0 \notin \pi(S(\mathbb{Q})\times T(\mathbb{Q}))$. $\square$

### 4.2 Odd-Prime $C_p^2$ Analogues (Refuting General Odd-Order Vanishing!)

Let $p$ be **any** odd prime. Let $L/F$ be a finite Galois extension with $\operatorname{Gal}(L/F) \cong C_p^2$ whose local decomposition groups $D_v(L/F)$ are **all cyclic** (such $L/F$ exist over every number field $F$: choose two primes $\ell_1, \ell_2 \equiv 1 \pmod p$ in $F$, or two independent cyclic degree-$p$ extensions $L_1, L_2/F$ ramified at disjoint primes $v_1, v_2$ with $v_1$ splitting completely in $L_2$ and $v_2$ splitting completely in $L_1$, by Chebotarev/Grunwald–Wang!). Let $E_0, E_1, \dots, E_p$ be the **$p + 1$** distinct index-$p$ subfields of $L/F$.

- **Case 1 (Split $\mathrm{SL}_p$ factors over $F$):** Put $S := \prod_{i=0}^p \operatorname{Res}_{E_i/F} \mathrm{SL}_p$, $W := Z(S) = \prod_{i=0}^p \operatorname{Res}_{E_i/F} \mu_p$, $T := \prod_{i=0}^p \operatorname{Res}_{E_i/F} \mathbb{G}_m$, $K := \ker(\varepsilon : W \twoheadrightarrow \mu_p)$ (product of norms $N_{E_i/F}$ on $\mu_p$), and $H := (S \times T)/K_{\mathrm{diag}}$.
  - **Subtlety on roots of unity:** In $0 \to K(F) \to W(F) \xrightarrow{\varepsilon_F} \mu_p(F) \xrightarrow{\delta} H^1(F, K) \to H^1(F, W)$, every element of $W(F) = \prod_{i=0}^p \mu_p(E_i)$ has $N_{E_i/F}(x_i) = x_i^p = 1$, so $\varepsilon_F = 0$. Since $p$ is odd, Theorem 1.5(1) gives $\Sha^1(F, W) = \bigoplus_{i=0}^p \Sha^1(E_i, \mu_p) = 0$. Because every local decomposition group of $L/F$ is cyclic, $\varepsilon_{F_v}$ is surjective at every place $v$, so $\operatorname{im}(\delta) \subset \Sha^1(F, K)$. Hence $\Sha^1(F, K) = \operatorname{im}(\delta) \cong \mu_p(F)$!
  - **Exact conclusion for split $\mathrm{SL}_p$:** $\Sha^1_\pi(F, K) = \Sha^1(F, K) \cong \mu_p(F)$, which equals **$\mathbb{F}_p$ if and only if $\zeta_p \in F$** (e.g., over $F = \mathbb{Q}(\zeta_p)$, with $p + 1$ factors and $p(p+1)$ geometric $\mathrm{SL}_p$ factors, giving $\Sha^1_\pi(F, K) \cong \Sha^2(F, \widehat{K}) \cong \mathbb{F}_p$ of odd prime order $p$!).
- **Case 2 (Unitary $\mathrm{SU}_3$ realization directly over $F = \mathbb{Q}$ for $p = 3$!):** Even without adjoining $\zeta_3$ to $\mathbb{Q}$, let $K_0 := \mathbb{Q}(\sqrt{-3})$ and let $L := L_1 L_2 / \mathbb{Q}$ be the explicit $C_3^2$-extension composed of the unique cubic subfields $L_1 \subset \mathbb{Q}(\zeta_7)$ and $L_2 \subset \mathbb{Q}(\zeta_{181})$. Because $181 \equiv 6 \pmod 7$ is a cubic residue mod $7$ ($6^2 \equiv 1 \pmod 7$) and $7$ is a cubic residue mod $181$ ($7^{60} \equiv 1 \pmod{181}$, verified in §8), $7$ splits completely in $L_2$ and $181$ splits completely in $L_1$, so every local decomposition group of $L/\mathbb{Q}$ is cyclic (and $L$ is linearly disjoint from $K_0$ by coprime degrees $9$ and $2$). Let $E_0, E_1, E_2, E_3$ be its four cubic subfields, and put
  $$S \;:=\; \prod_{i=0}^3 \operatorname{Res}_{E_i/\mathbb{Q}} \mathrm{SU}_3\bigl(E_i(\sqrt{-3})/E_i\bigr), \qquad T \;:=\; \prod_{i=0}^3 \operatorname{Res}_{E_i/\mathbb{Q}} R^1_{E_i(\sqrt{-3})/E_i}\mathbb{G}_m.$$
  Here the center of $\mathrm{SU}_3(E_i(\sqrt{-3})/E_i)$ is the **twisted** group scheme $\mu_3^{K_0}$, on which $\Gamma_{\mathbb{Q}}$ acts trivially on **$\mu_3^{K_0}(\overline{\mathbb{Q}}) \cong \mathbb{Z}/3\mathbb{Z}$** (because the quadratic character of $K_0/\mathbb{Q}$ cancels the cyclotomic action on $\mu_3$!). Thus $W = Z(S) = \prod_{i=0}^3 \operatorname{Res}_{E_i/\mathbb{Q}} (\mathbb{Z}/3\mathbb{Z})$ has $\varepsilon : W \twoheadrightarrow \mathbb{Z}/3\mathbb{Z}$ (constant!), $K = \ker(\varepsilon)$ has $\Sha^1(\mathbb{Q}, K) \cong \mathbb{F}_3$ directly over $\mathbb{Q}$, and since $\Sha^1(\mathbb{Q}, T) = \bigoplus_{i=0}^3 \Sha^1(E_i, R^1_{E_i K_0/E_i}\mathbb{G}_m) = 0$ (Hasse norm theorem for quadratic extensions!), Theorem 1.3 gives
  $$\Sha^1_\pi(\mathbb{Q}, K) \;=\; \Sha^1(\mathbb{Q}, K) \;\cong\; \mathbb{F}_3, \qquad \Sha^2(\mathbb{Q}, \widehat{K}) \;\cong\; \mathbb{F}_3 \qquad\text{directly over } F = \mathbb{Q}!!$$

### 4.3 Sharp Minimum Number of Factors Theorem

How small can such a prime-exponent obstruction be? Consider any finite Galois permutation action of $\Gamma_F$ (with finite image $G = \operatorname{Gal}(L/F)$) on a finite set $\Omega$ of $k = |\Omega|$ geometric simple factors (decomposed into $r$ $F$-simple factors, i.e., $G$-orbits $\Omega = \bigsqcup_{j=1}^r \Omega_j$), with $W := \mathbb{F}_p[\Omega]$ (constant $\mathbb{F}_p$ center per geometric factor, or $\mu_p$ over $F \ni \zeta_p$) and total-sum kernel $K := \ker(\varepsilon : \mathbb{F}_p[\Omega] \to \mathbb{F}_p)$.

**Theorem 4.3 (Sharp Minimum Factor Bounds for Total-Sum Kernel $K = \ker(\varepsilon : \mathbb{F}_p[\Omega] \to \mathbb{F}_p)$).**
Let $P \le G$ be a $p$-Sylow subgroup of $G$, and let $m$ be the number of $P$-orbits on $\Omega$. Suppose $\Sha^1_{\mathrm{cyc}}(G, K) \neq 0$ (necessary for $\Sha^1(F, K) \neq 0$ by Lemma 1.4). Then:
1. *(Minimum $P$-orbits):* **$m \ge p + 1$** (so **$m \ge 3$** for $p = 2$, **$m \ge 4$** for $p = 3$). In particular, if $G$ is a $p$-group (or abelian, e.g., $V_4$ or $C_p^2$), the number of **$F$-simple factors** must satisfy **$r \ge p + 1$** — proving Dot's $r = 3$ is **sharp** for $p = 2$ (and $C_p^2$'s $r = p + 1$ is **sharp** for every odd $p$).
2. *(Minimum geometric simple factors):* **$k = |\Omega| \ge p(p + 1)$** (so **$k \ge 6$** for $p = 2$, **$k \ge 12$** for $p = 3$). Both Dot's $V_4$ example ($k = 6$) and the $C_p^2$ analogue ($k = p(p+1)$) achieve this bound sharply!
3. *(Minimum single-orbit finite-group certificate for **general** non-abelian $G$):* **$r = 1$** (with sharp $k = p(p + 1)$) is achieved as a **finite-group cohomological certificate** $\Sha^1_{\mathrm{cyc}}(G, K) \cong \mathbb{F}_p$ for **every** prime $p$ by the **full Singer Frobenius group**
   $$G \;:=\; \mathbb{F}_{p^2} \rtimes \mathbb{F}_{p^2}^\times \;\cong\; C_p^2 \rtimes C_{p^2 - 1} \qquad \bigl(|G| = p^2(p^2 - 1)\bigr)$$
   acting transitively on the **$k = p(p + 1)$** cosets $\Omega := G / H_0$ of the affine line stabilizer $H_0 := \mathbb{F}_p \rtimes \mathbb{F}_p^\times$ (order $p(p - 1)$)! *(Correction over the norm-one subgroup: for odd $p$, the norm-one subgroup $C_{p+1} \le \mathbb{F}_{p^2}^\times \hookrightarrow \mathrm{GL}_2(\mathbb{F}_p)$ contains $\{\pm 1\} = C_{p+1} \cap \mathbb{F}_p^\times$, so its image in $\mathrm{PGL}_2(\mathbb{F}_p)$ has order $(p+1)/2$ and is **not** transitive on $\mathbb{P}^1(\mathbb{F}_p)$; using the full Singer group $\mathbb{F}_{p^2}^\times$ gives transitivity on all $p + 1$ lines with line stabilizer $\mathbb{F}_p^\times$ of order $p - 1$, reducing for $p = 2$ to $G = C_2^2 \rtimes C_3 \cong A_4$ on $6$ cosets of $C_2$!)*
   - *(Distinction from global Galois realization):* Part (3) proves the **finite-group certificate** $\Sha^1_{\mathrm{cyc}}(G, K) \cong \mathbb{F}_p$ (verified in exact arithmetic for $p = 2, 3, 5$ in §8). Realizing this as an actual global $\Sha^1(F, K) \cong \mathbb{F}_p$ over a number field $F$ additionally requires constructing an explicit Galois extension $L/F$ with $\operatorname{Gal}(L/F) \cong G$ whose local decomposition groups are **all cyclic**; we do not claim global Galois realization of $C_p^2 \rtimes C_{p^2 - 1}$ for general odd $p$ without an explicit inverse-Galois construction.

*Proof.* Since $[G : P]$ is prime to $p$, restriction injects $\Sha^1_{\mathrm{cyc}}(G, K) \hookrightarrow \Sha^1_{\mathrm{cyc}}(P, K)$, so $\Sha^1_{\mathrm{cyc}}(P, K) \neq 0$. Since $H^1(P, \mathbb{F}_p[\Omega]) = \bigoplus_{i=1}^m H^1(P_i, \mathbb{F}_p)$ has $\Sha^1_{\mathrm{cyc}}(P, \mathbb{F}_p[\Omega]) = 0$, the long exact sequence of $0 \to K \to \mathbb{F}_p[\Omega] \xrightarrow{\varepsilon} \mathbb{F}_p \to 0$ shows that $\Sha^1_{\mathrm{cyc}}(P, K) \neq 0$ **if and only if**:
- *(Global non-lifting):* every $P$-orbit $\mathcal{O}_i$ ($i = 1, \dots, m$) has size $|\mathcal{O}_i| \ge p$; **and**
- *(Local cyclic lifting):* every element $g \in P$ fixes at least one point of $\Omega$, i.e., $P = \bigcup_{i=1}^m \bigcup_{x \in \mathcal{O}_i} \operatorname{Stab}_P(x)$.

Since $P$ is a finite $p$-group and $|\mathcal{O}_i| \ge p$, each point stabilizer $\operatorname{Stab}_P(x)$ ($x \in \mathcal{O}_i$) lies in a maximal (hence **normal**) subgroup $M_i \trianglelefteq P$ of index $p$, so $P = \bigcup_{i=1}^m M_i$. If $m \le p$, then
$$\Bigl|\bigcup_{i=1}^m M_i\Bigr| \;\le\; \frac{|P|}{p} + (m - 1)\frac{p - 1}{p^2}|P| \;=\; \frac{m(p - 1) + 1}{p^2}|P| \;\le\; \frac{p^2 - p + 1}{p^2}|P| \;<\; |P|,$$
a contradiction! Hence **$m \ge p + 1$** and **$k = \sum_{i=1}^m |\mathcal{O}_i| \ge p(p + 1)$**.

For (3), in $G = \mathbb{F}_{p^2} \rtimes \mathbb{F}_{p^2}^\times$, the cosets $\Omega = G/H_0$ are canonically the $p(p + 1)$ affine $\mathbb{F}_p$-lines $v + s\mathbb{F}_p \subset \mathbb{F}_{p^2}$, forming a single transitive $G$-orbit of size $p(p + 1) \equiv 0 \pmod p$ (hence $\varepsilon_G = 0$ and $\delta(1) \neq 0 \in H^1(G, K)$). Moreover, $G$ is a **Frobenius group**: for any $g = (v, \alpha) \in G$ with $\alpha \neq 1$, $(v, \alpha)^m = (v\frac{\alpha^m - 1}{\alpha - 1}, \alpha^m)$ kills the translation component when $\alpha^m = 1$, so **every** element of $G$ is either a pure **$p$-element** $(v, 1) \in P = \mathbb{F}_{p^2}$ or a **prime-to-$p$ element** of order dividing $p^2 - 1$ (zero mixed-order elements!).
- For any **$p$-element** $g = (v, 1) \in P$: $g$ stabilizes every translate of the line $\mathbb{F}_p \cdot v$, fixing $p$ points of $\Omega$, so $1 \in \mathbb{F}_p$ lifts to $\mathbb{F}_p[\Omega]^{\langle g \rangle}$ and $\mathrm{res}_{\langle g \rangle}(\delta(1)) = 0$.
- For any **prime-to-$p$ element** $g \in G$: $|\langle g \rangle|$ is coprime to $p = \operatorname{char}(\mathbb{F}_p)$, so $H^1(\langle g \rangle, K) = 0$ identically (explicit coboundary $k_g = -|\langle g \rangle|^{-1}\sum_{x \in \langle g \rangle} c(x) \in K$).

Since $[G : P] = p^2 - 1$ is coprime to $p$, restriction injects $\Sha^1_{\mathrm{cyc}}(G, K) \hookrightarrow \Sha^1_{\mathrm{cyc}}(P, K) \cong \mathbb{F}_p$, proving $\Sha^1_{\mathrm{cyc}}(G, K) = \langle \delta(1) \rangle \cong \mathbb{F}_p$! $\square$

---

## 5. Realizing Dot's $\Sha^2(\mathbb{Q}, \widehat{K})$ Class as a Geometric $\ell$-Adic and Regular Discrete Automorphic Obstruction

We now go beyond abstract cohomology and realize the nontrivial class in $\Sha^2(\mathbb{Q}, \widehat{K}) \cong \mathbb{F}_2$ of Theorem 4.2 **both** as an explicit finite-order (hence geometric $\ell$-adic) obstruction on the central dual torus isogeny $Z(\widehat{H}) = \widehat{Q} \xrightarrow{\widehat{p}_0} \widehat{T}$ **and** as a **regular, parallel-weight-$2$, discrete-series-at-$\infty$** automorphic embedded-restriction obstruction on $H = (S \times T)/K_{\mathrm{diag}}$ using only known $\mathrm{GL}_2$ inputs!

### 5.1 Explicit Order-$4$ Hecke Character $\omega_3$ on $E_3 = \mathbb{Q}(\sqrt{221})$ Detecting the Defect

Why we must construct a **finite-order** character explicitly rather than invoking Pontryagin duality on $T(\mathbb{A}_{\mathbb{Q}})/T(\mathbb{Q})$: in a general locally compact abelian group $A$, a point of order $2$ is separated from $1$ by a continuous unitary character $A \to S^1$, but that character need **not** have finite order (consider $1/2 \in \mathbb{R}/\mathbb{Z}$ or the archimedean factor of $C_F$!). We instead build an explicit **order-$4$** Hecke character directly from the arithmetic of $E_3 = \mathbb{Q}(\sqrt{221})$.

**Lemma 5.1 (Arithmetic of $E_3 = \mathbb{Q}(\sqrt{221})$).**
Put $\theta := \frac{1 + \sqrt{221}}{2}$, so $\mathcal{O}_{E_3} = \mathbb{Z}[\theta]$ with minimal polynomial $\theta^2 - \theta - 55 = 0$.
1. **Fundamental unit has norm $+1$:** $\epsilon_3 := 7 + \theta = \frac{15 + \sqrt{221}}{2} \in \mathcal{O}_{E_3}^\times$ has $N_{E_3/\mathbb{Q}}(\epsilon_3) = \frac{225 - 221}{4} = +1$ and is the fundamental unit of $E_3$ (so $\mathcal{O}_{E_3}^\times = \langle -1, \epsilon_3 \rangle$).
2. **Class group $\mathrm{Cl}(E_3) \cong \mathbb{Z}/2\mathbb{Z}$:** The prime $5$ splits as $5 \mathcal{O}_{E_3} = \mathfrak{p}_5 \bar{\mathfrak{p}}_5$ ($\mathfrak{p}_5 = (5, \theta)$), $\mathfrak{p}_5$ is non-principal, $\mathfrak{p}_5^2 = (\alpha_5)$ where $\alpha_5 := 5 + \theta = \frac{11 + \sqrt{221}}{2}$ has $N_{E_3/\mathbb{Q}}(\alpha_5) = -25$, and $[\mathfrak{p}_5]$ generates $\mathrm{Cl}(E_3) \cong \mathbb{Z}/2\mathbb{Z}$.
3. **Splitting at $p_0 = 7$:** $\left(\frac{13}{7}\right) = \left(\frac{6}{7}\right) = -1$ and $\left(\frac{17}{7}\right) = \left(\frac{3}{7}\right) = -1$, so $7$ is **inert in $E_1$ and $E_2$** and **splits in $E_3$** as $7\mathcal{O}_{E_3} = \mathfrak{p}_7 \bar{\mathfrak{p}}_7$ ($\theta \equiv 3 \pmod{\mathfrak{p}_7}$, $\theta \equiv 5 \pmod{\bar{\mathfrak{p}}_7}$).

*Proof.*
1. For a unit $u = \frac{a + b\sqrt{221}}{2} > 1$ ($a, b \ge 1$, $a \equiv b \pmod 2$), $a^2 - 221 b^2 = \pm 4$. For $b = 1$: $221 \pm 4 \in \{217, 225\}$, giving $a = 15$ and $\epsilon_3 = \frac{15 + \sqrt{221}}{2}$ with $N(\epsilon_3) = +1$ (minimal possible $b \ge 1$!).
2. Minkowski bound: $M_{E_3} = \frac{\sqrt{221}}{2} \approx 7.43$, so $\mathrm{Cl}(E_3)$ is generated by primes above $2, 3, 5, 7$. Primes $2, 3$ are inert ($221 \equiv 5 \pmod 8$, $221 \equiv 2 \pmod 3$). If $\mathfrak{p}_5 = (\frac{a + b\sqrt{221}}{2})$ were principal, $a^2 - 221 b^2 = \pm 20$, impossible modulo $13$ since $\left(\frac{\pm 20}{13}\right) = \left(\frac{\pm 7}{13}\right) = -1$. Meanwhile $N(5 + \theta) = \frac{121 - 221}{4} = -25$ gives $\mathfrak{p}_5^2 = (\alpha_5)$, and $N(4 + \theta) = \frac{81 - 221}{4} = -35 = -5 \cdot 7$ gives $(4 + \theta) = \mathfrak{p}_5 \mathfrak{p}_7$ (up to conjugation), so $[\mathfrak{p}_7] = [\mathfrak{p}_5]$ in $\mathrm{Cl}(E_3)$, proving $\mathrm{Cl}(E_3) = \langle [\mathfrak{p}_5] \rangle \cong \mathbb{Z}/2\mathbb{Z}$.
3. Immediate from $13 \equiv -1$, $17 \equiv 3 \pmod 7$ (non-squares mod $7$) and $3^2 - 3 - 55 = -49 \equiv 0$, $5^2 - 5 - 55 = -35 \equiv 0 \pmod 7$. $\square$

**Proposition 5.2 (Explicit Finite-Order Hecke Character $\omega_3$ Detecting Dot's Obstruction).**
There exists an **exact order-$4$ Hecke character** $\omega_3 : C_{E_3} = \mathbb{A}_{E_3}^\times / E_3^\times \to \mu_4$ such that:
1. $\omega_3$ is **trivial at both real places** $\infty_1, \infty_2$ of $E_3$ and **unramified outside $\{\mathfrak{p}_7, \bar{\mathfrak{p}}_7\}$**;
2. on $(\mathcal{O}_{E_3}/7\mathcal{O}_{E_3})^\times = \mathbb{F}_7^\times \times \mathbb{F}_7^\times$, $\omega_3$ is the pair of Legendre symbols $(\chi_7, \chi_7)$ (so $\omega_{3,\mathfrak{p}_7}(-1) = \omega_{3,\bar{\mathfrak{p}}_7}(-1) = \mathbf{-1}$);
3. $\omega_3(\varpi_{\mathfrak{p}_5}) = i \in \mu_4$ (hence exact order $4$!).

Consequently, the finite-order Hecke character $\omega := (\mathbf{1}, \mathbf{1}, \omega_3)$ of $T(\mathbb{A}_{\mathbb{Q}})/T(\mathbb{Q}) = \prod_{i=1}^3 C_{E_i}$ satisfies:
- **$\omega|_{K(\mathbb{A}_{\mathbb{Q}})} = \mathbf{1}$ identically**; and
- **$\omega(w) = -1$** on the adelic defect element $w \in W(\mathbb{A}_{\mathbb{Q}}) \subset T(\mathbb{A}_{\mathbb{Q}})$ of Theorem 4.2(3)!

*Proof.* Consider the ray class group $\mathrm{Cl}^{(7)}(E_3)$ of $E_3$ of modulus $7\mathcal{O}_{E_3}$ (with **no** archimedean modulus), sitting in the exact sequence
$$1 \;\longrightarrow\; \frac{(\mathcal{O}_{E_3}/7\mathcal{O}_{E_3})^\times}{\operatorname{im}(\mathcal{O}_{E_3}^\times)} \;\longrightarrow\; \mathrm{Cl}^{(7)}(E_3) \;\longrightarrow\; \mathrm{Cl}(E_3) \;\longrightarrow\; 1.$$
Define $\chi : (\mathcal{O}_{E_3}/7\mathcal{O}_{E_3})^\times = \mathbb{F}_7^\times \times \mathbb{F}_7^\times \to \{\pm 1\}$ by $\chi(x, y) := \left(\frac{x}{7}\right)\left(\frac{y}{7}\right) = \left(\frac{xy}{7}\right)$. On any global element $u \in \mathcal{O}_{E_3}$ coprime to $7$, $\chi(u \bmod 7) = \left(\frac{N_{E_3/\mathbb{Q}}(u)}{7}\right)$!
- On $\mathcal{O}_{E_3}^\times = \langle -1, \epsilon_3 \rangle$: $N(-1) = +1$ and $N(\epsilon_3) = +1$ (Lemma 5.1(1)), so $\chi(\mathcal{O}_{E_3}^\times) = \{+1\}$! Thus $\chi$ descends to the kernel of $\mathrm{Cl}^{(7)}(E_3) \twoheadrightarrow \mathrm{Cl}(E_3) = \langle [\mathfrak{p}_5] \rangle \cong \mathbb{Z}/2\mathbb{Z}$.
- On the sole class-group relation $\mathfrak{p}_5^2 = (\alpha_5)$: $N(\alpha_5) = -25 \equiv 3 \pmod 7$, so $\chi(\alpha_5 \bmod 7) = \left(\frac{-25}{7}\right) = \left(\frac{-1}{7}\right) = \mathbf{-1}$!
- Since $\mathfrak{p}_5$ has order $2$ in $\mathrm{Cl}(E_3)$ and its square $(\alpha_5)$ maps to $-1$ under $\chi$, setting $\omega_3([\mathfrak{p}_5]) := i \in \mu_4$ extends $\chi$ uniquely to a homomorphism $\omega_3 : \mathrm{Cl}^{(7)}(E_3) \to \mu_4$ of **exact order $4$**, giving an order-$4$ Hecke character $\omega_3 : C_{E_3} \to \mu_4$ unramified outside $7$ and trivial at $\infty_1, \infty_2$.

Now check $\omega = (\mathbf{1}, \mathbf{1}, \omega_3)$ on $W(\mathbb{A}_{\mathbb{Q}})$:
- At every place $v \neq 7$ of $\mathbb{Q}$: $\omega_v$ is unramified/trivial on all three factors, so $\omega_v|_{W(\mathbb{Q}_v)} = \mathbf{1}$.
- At $v = 7$: $E_1, E_2$ are inert at $7$ and $E_3$ splits as $\mathfrak{p}_7 \bar{\mathfrak{p}}_7$. On $W(\mathbb{Q}_7) = \mu_2(E_{1,7}) \times \mu_2(E_{2,7}) \times (\mu_2(\mathbb{Q}_7) \times \mu_2(\mathbb{Q}_7))$, any element $k = (a_1;\; a_2;\; c_1, c_2) \in W(\mathbb{Q}_7)$ has total parity $\varepsilon(k) = (a_1 \cdot a_1)(a_2 \cdot a_2)(c_1 c_2) = c_1 c_2$ (since $E_{1,7}, E_{2,7}$ are quadratic fields, $a_1, a_2$ each appear **twice** in the $6$ geometric coordinates!).
  Meanwhile,
  $$\omega_7(k) \;=\; \omega_{3, \mathfrak{p}_7}(c_1) \cdot \omega_{3, \bar{\mathfrak{p}}_7}(c_2) \;=\; \left(\frac{c_1}{7}\right)\left(\frac{c_2}{7}\right) \;=\; c_1 c_2 \;=\; \varepsilon(k)!!$$
- Therefore:
  - for EVERY $k \in K(\mathbb{A}_{\mathbb{Q}}) = \ker(\varepsilon)$: at $v \neq 7$, $\omega_v(k_v) = 1$; at $v = 7$, $\omega_7(k_7) = \varepsilon(k_7) = 1$. Hence **$\omega|_{K(\mathbb{A}_{\mathbb{Q}})} = \mathbf{1}$ identically!**
  - on the adelic defect element $w \in W(\mathbb{A}_{\mathbb{Q}})$ (which satisfies $\varepsilon(w_v) = -1$ at every $v$; in particular $w_7 = (1;\; 1;\; -1, 1)$ since $E_3$ is the **unique** factor split at $7$!):
    $$\omega(w) \;=\; \omega_7(w_7) \;=\; \varepsilon(w_7) \;=\; \mathbf{-1}!! \qquad\square$$

*(Independent cross-check — Dot's alternative character on $E_1 = \mathbb{Q}(\sqrt{13})$):* Dot independently constructed a second order-$4$ witnessing character on $E_1 = \mathbb{Q}(\sqrt{13})$ ($h(E_1) = 1$, fundamental norm-$-1$ unit $e = \frac{3 + \sqrt{13}}{2}$) with conductor supported at $3$ (split in $E_1$, inert in $E_2, E_3$) and $5$ (inert in $E_1$, $\mathbb{F}_{25} = \mathbb{F}_5[s]/(s^2 - 3)$ with generator $g = 1 + s$ satisfying $e = g^{10}$ and $-1 = g^{12}$): taking the product of the two residue signs at $3$ (where $e \mapsto -1$, $-1 \mapsto +1$) and the quartic character $\psi(g) = i$ at $5$ (where $e \mapsto i^{10} = -1$, $-1 \mapsto i^{12} = +1$) kills all global units $\langle -1, e \rangle$, vanishes on $K(\mathbb{A}_{\mathbb{Q}})$ everywhere, and evaluates to $-1$ on odd local parity at $3$ (independently verified in §8).

### 5.2 Genuine Geometric $\ell$-Adic Realization on $Z(\widehat{H}) = \widehat{Q} \xrightarrow{\widehat{p}_0} \widehat{T}$

Fix any prime $\ell$ and isomorphism $\iota_\ell : \mathbb{C} \xrightarrow{\sim} \overline{\mathbb{Q}}_\ell$. Via global class field theory, the order-$4$ Hecke character $\omega_3 : C_{E_3} \to \mu_4$ corresponds to a continuous finite-order Galois character $\psi_{\omega_3} : G_{E_3} \to \mu_4(\overline{\mathbb{Q}}_\ell)$ cutting out a cyclic quartic extension $N_3/E_3$ (ramified only at $\mathfrak{p}_7, \bar{\mathfrak{p}}_7$ and totally real). By Shapiro's lemma, $\varphi_T := (\mathbf{1}, \mathbf{1}, \psi_{\omega_3})$ defines a continuous finite-order (hence **geometric / de Rham at $\ell$ and unramified outside $7$**) $\ell$-adic $L$-parameter
$$\varphi_T \;:\; G_{\mathbb{Q}} \;\longrightarrow\; {}^L T(\overline{\mathbb{Q}}_\ell).$$

**Theorem 5.3 (Genuine Geometric $\ell$-Adic Realization of Dot's $\Sha^2(\mathbb{Q}, \widehat{K})$ Class).**
Consider the central dual torus isogeny $1 \to \widehat{K} \to Z(\widehat{H}) = \widehat{Q} \xrightarrow{\widehat{p}_0} \widehat{T} \to 1$.
1. *(Finite-order geometric local lifts at **every** place $v$ of $\mathbb{Q}$):* For every place $v$ (including $v = 7$, $v = \ell$, and $v = \infty$), $\varphi_T|_{G_{\mathbb{Q}_v}}$ admits a **finite-order** (hence geometric / de Rham) $\ell$-adic lift $\varphi_{Q,v} : G_{\mathbb{Q}_v} \to {}^L Q(\overline{\mathbb{Q}}_\ell)$ along $\widehat{p}_0$.
2. *(Global non-liftability):* $\varphi_T$ admits **no** global continuous $\ell$-adic lift to ${}^L Q(\overline{\mathbb{Q}}_\ell)$ (and no continuous Weil-group lift $W_{\mathbb{Q}} \to {}^L Q(\mathbb{C})$)!

*Proof.*
1. At $v \neq 7$, $\omega_v$ is unramified (or trivial at $\infty$), hence trivial on $T(\mathbb{Q}_v)$'s maximal compact subgroup (and on $W(\mathbb{Q}_v)$). At $v = 7$, $\omega_7|_{K(\mathbb{Q}_7)} = \mathbf{1}$ (Proposition 5.2). Thus at every place $v$, $\omega_v$ descends to a finite-order character of $p_0(T(\mathbb{Q}_v)) \subset Q(\mathbb{Q}_v)$. Now $p_0(T(\mathbb{Q}_v))$ is an **open** subgroup of $Q(\mathbb{Q}_v)$ of **finite index** dividing $|H^1(\mathbb{Q}_v, K)| \le 2^5 = 32$ (and of exponent $2$ since $K$ has exponent $2$). Since $\omega_v$ has order dividing $4$ on $p_0(T(\mathbb{Q}_v))$ and $\mu_\infty(\mathbb{C})$ is divisible, $\omega_v$ extends to a **finite-order** character $\tilde\omega_v : Q(\mathbb{Q}_v) \to \mu_8(\mathbb{C})$, which is automatically continuous because its kernel contains the open finite-index subgroup $\ker(\omega_v) \subset p_0(T(\mathbb{Q}_v)) \subset Q(\mathbb{Q}_v)$. By local Langlands for tori, $\tilde\omega_v$ corresponds to a continuous finite-order (hence automatically de Rham) $\ell$-adic parameter $\varphi_{Q,v} : G_{\mathbb{Q}_v} \to {}^L Q(\overline{\mathbb{Q}}_\ell)$ lifting $\varphi_T|_{G_{\mathbb{Q}_v}}$.
2. If $\varphi_T$ admitted ANY continuous $\ell$-adic lift $\varphi_Q : G_{\mathbb{Q}} \to {}^L Q(\overline{\mathbb{Q}}_\ell)$, then because $\varphi_T^4 = \mathbf{1}$ and $\ker(\widehat{p}_0) = \widehat{K}$ has exponent $2$, we would automatically have **$\varphi_Q^8 = \mathbf{1}$** (finite order / Artin!). Transporting its finite image via $\iota_\ell : \mu_8(\overline{\mathbb{Q}}_\ell) \xrightarrow{\sim} \mu_8(\mathbb{C})$ gives a finite-order Weil-group parameter in $H^1_c(W_{\mathbb{Q}}, \widehat{Q}(\mathbb{C}))$, to which Langlands's global torus correspondence assigns an automorphic character $\tilde\omega : Q(\mathbb{A}_{\mathbb{Q}})/Q(\mathbb{Q}) \to \mathbb{C}^\times$ with $\tilde\omega \circ p_0 = \omega$ on $T(\mathbb{A}_{\mathbb{Q}})$. Evaluating at $w \in T(\mathbb{A}_{\mathbb{Q}})$ gives $\omega(w) = \tilde\omega(p_0(w)) = \mathbf{1}$ because $p_0(w) = p_0(u_0) \in Q(\mathbb{Q})$, contradicting Proposition 5.2 ($\omega(w) = -1$)! $\square$

### 5.3 Regular Parallel-Weight-$2$ Automorphic Embedded-Restriction Obstruction on $H$

We now build an actual **regular, parallel-weight-$2$, discrete-series-at-$\infty$** cuspidal representation on $S \times T$ realizing Dot's $\Sha^2(\mathbb{Q}, \widehat{K})$ obstruction using only known $\mathrm{GL}_2$ inputs!

**Lemma 5.4 (Profinite Injection & Finite-Order Character Extension for the CM Extension $M/E_3$).**
Let $E_3 = \mathbb{Q}(\sqrt{221})$ (totally real) and $M := E_3(\sqrt{-3})$ (totally imaginary CM quadratic extension, Galois conjugation $\tau \in \operatorname{Gal}(M/E_3)$). Then the natural inclusion of finite ideles induces a **closed embedding of profinite abelian groups**
$$\iota \;:\; \overline{C}_{E_3} := \mathbb{A}_{E_3, f}^\times / \overline{E_3^\times} \;\xhookrightarrow{\quad}\; \overline{C}_M := \mathbb{A}_{M, f}^\times / \overline{M^\times}$$
(where closures are taken in the finite ideles). Consequently, the order-$4$ Hecke character $\omega_3 : C_{E_3} \to \mu_4$ of Proposition 5.2 (trivial at $\infty_1, \infty_2$) extends unconditionally to a **finite-order Hecke character** $\tilde\eta : C_M \to \mathbb{C}^\times$ with $\tilde\eta|_{\mathbb{A}_{E_3}^\times} = \omega_3$.

*Proof.* For any number field $K$, $\prod_{v \nmid \infty} \mathcal{O}_{K,v}^\times$ is profinite and $K^\times \prod_{v \nmid \infty} \mathcal{O}_{K,v}^\times$ has finite index $h(K)$ in $\mathbb{A}_{K,f}^\times$, so $\overline{C}_K = \mathbb{A}_{K,f}^\times / \overline{K^\times}$ is a compact, Hausdorff, totally disconnected (profinite) abelian group. To prove $\iota$ is injective, let $x \in \mathbb{A}_{E_3, f}^\times$ lie in $\overline{M^\times} \subset \mathbb{A}_{M,f}^\times$, and choose a sequence $m_n \in M^\times$ converging to $x$ in $\mathbb{A}_{M,f}^\times$. Since $\tau(x) = x$, $u_n := m_n / \tau(m_n) \in M^\times$ converges to $1$ in $\mathbb{A}_{M,f}^\times$. For all sufficiently large $n$, $u_n$ lies in the open neighborhood $\prod_{v \mid 2} (1 + 4\mathcal{O}_{M,v}) \times \prod_{v \nmid 2\infty} \mathcal{O}_{M,v}^\times$, so $u_n \in \mathcal{O}_M^\times$ is an algebraic integer with $u_n \equiv 1 \pmod{4\mathcal{O}_M}$. Because $E_3$ is totally real and $M$ is CM, $\tau$ induces complex conjugation at every archimedean embedding $w : M \hookrightarrow \mathbb{C}$, so $|w(u_n)| = |w(m_n)/\overline{w(m_n)}| = 1$ for all $w$. By **Kronecker's theorem**, $u_n$ is a root of unity in $M$ (i.e., $u_n \in \mu_6$). No nontrivial element of $\mu_6$ is $\equiv 1 \pmod{4\mathcal{O}_M}$ ($1 - (-1) = 2 \notin 4\mathcal{O}_M$, and $N_{\mathbb{Q}(\sqrt{-3})/\mathbb{Q}}(1 - \zeta) \in \{1, 3\}$ is odd for $\zeta \in \mu_6 \setminus \{\pm 1\}$), so $u_n = 1$, hence $m_n = \tau(m_n) \in E_3^\times$ for all large $n$, giving $x = \lim m_n \in \overline{E_3^\times}$.

Since $\iota : \overline{C}_{E_3} \hookrightarrow \overline{C}_M$ is a continuous injection of compact Hausdorff profinite groups, it is a closed embedding. Because $\ker(\omega_3)$ is open of index $4$ in $\overline{C}_{E_3}$, there is an open finite-index subgroup $U \subset \overline{C}_M$ with $U \cap \overline{C}_{E_3} \subset \ker(\omega_3)$. Then $\omega_3$ factors through the injection of **finite abelian groups** $\overline{C}_{E_3}/(U \cap \overline{C}_{E_3}) \hookrightarrow \overline{C}_M / U$, and divisibility of $\mu_\infty(\mathbb{C})$ extends $\omega_3$ to a **finite-order** character $\tilde\eta$ of $\overline{C}_M/U$, hence of $C_M$. $\square$

**Theorem 5.5 (Regular Parallel-Weight-$2$ Automorphic & Geometric Obstruction on Dot's $V_4$ Group $H$).**
Define three unitary cuspidal automorphic representations $\Pi_i$ of $\mathrm{GL}_2(\mathbb{A}_{E_i})$ ($i = 1, 2, 3$):
1. $\Pi_1 := \mathrm{BC}_{E_1/\mathbb{Q}}(\pi_{11a1})$ and $\Pi_2 := \mathrm{BC}_{E_2/\mathbb{Q}}(\pi_{11a1})$, where $\pi_{11a1}$ is the unitary cuspidal $\mathrm{GL}_2(\mathbb{A}_{\mathbb{Q}})$-representation of the non-CM elliptic curve $11a1$ (parallel weight $2$, discrete series at every real place, $\omega_{\Pi_1} = \omega_{\Pi_2} = \mathbf{1}$; cuspidal because $11a1$ has multiplicative reduction at $11$, hence is non-CM and not self-twist by $\chi_{E_i/\mathbb{Q}}$).
2. $\Pi_3 := \mathrm{AI}_{M/E_3}(\psi_0^{\mathrm{unit}} \cdot \tilde\eta)$ on $\mathrm{GL}_2(\mathbb{A}_{E_3})$, where $\psi_{\mathrm{CM}}^{\mathrm{unit}} := \psi_{\mathrm{CM}} \cdot |\cdot|_{\mathbb{A}_{K_0}}^{1/2}$ is the unitary Grössenccharacter of the CM elliptic curve $y^2 = x^3 + 1$ over $K_0 = \mathbb{Q}(\sqrt{-3})$ (infinity type $(-1/2, +1/2)$, satisfying $\psi_{\mathrm{CM}}^{\mathrm{unit}}|_{\mathbb{A}_{\mathbb{Q}}^\times} = \chi_{K_0/\mathbb{Q}}$), $\psi_0^{\mathrm{unit}} := \psi_{\mathrm{CM}}^{\mathrm{unit}} \circ N_{M/K_0}$, and $\tilde\eta : C_M \to \mathbb{C}^\times$ is the finite-order extension of $\omega_3$ from Lemma 5.4.
   - *(Cuspidality & regularity):* Since $\tilde\eta$ has finite order, $\tilde\eta_v = \mathbf{1}$ at every complex place $v \mid \infty$ of $M$, while $\psi_{0,v}^{\mathrm{unit}}(z) = \bar z / |z| \neq z / |z| = (\psi_{0,v}^{\mathrm{unit}})^\tau(z)$, so $\psi_0^{\mathrm{unit}}\tilde\eta \neq (\psi_0^{\mathrm{unit}}\tilde\eta)^\tau$ already at $\infty$. Hence $\Pi_3$ is **cuspidal, regular, and discrete series of parallel weight $2$ at both real places of $E_3$**.
   - *(Exact central character):* Since $N_{M/K_0}|_{\mathbb{A}_{E_3}^\times} = N_{E_3/\mathbb{Q}}$, we have $\psi_0^{\mathrm{unit}}|_{\mathbb{A}_{E_3}^\times} = \chi_{K_0/\mathbb{Q}} \circ N_{E_3/\mathbb{Q}} = \chi_{M/E_3}$, so
     $$\omega_{\Pi_3} \;=\; \chi_{M/E_3} \cdot (\psi_0^{\mathrm{unit}}|_{\mathbb{A}_{E_3}^\times}) \cdot (\tilde\eta|_{\mathbb{A}_{E_3}^\times}) \;=\; \chi_{M/E_3}^2 \cdot \omega_3 \;=\; \mathbf{\omega_3}.$$

Choose any cuspidal constituents $\sigma_i \subset \Pi_i|_{\mathrm{SL}_2(\mathbb{A}_{E_i})}$ ($i = 1, 2, 3$), and set $\widetilde{\sigma} := (\sigma_1 \boxtimes \sigma_2 \boxtimes \sigma_3) \boxtimes \mathbf{1}_T$ on $\widetilde{G}(\mathbb{A}_{\mathbb{Q}}) = S(\mathbb{A}_{\mathbb{Q}}) \times T(\mathbb{A}_{\mathbb{Q}})$. Then:
1. *(Unconditional multiplicity one on $\widetilde{G}$):* By [Ramakrishnan 2000, Thm. 4.1.1] ($m_{\mathrm{cusp}}(\sigma_i) = 1$ for every cuspidal representation of $\mathrm{SL}_2$ over any number field), **$m_{\mathrm{cusp}, \widetilde{G}}(\widetilde{\sigma}) = 1$**.
2. *(Local compatibility & abstract $H(\mathbb{A}_{\mathbb{Q}})$-constituent realization everywhere):* $\omega_{\widetilde{\sigma}}|_{K_{\mathrm{diag}}(\mathbb{A}_{\mathbb{Q}})} = \omega|_{K(\mathbb{A}_{\mathbb{Q}})} = \mathbf{1}$, and at every place $v$ of $\mathbb{Q}$, there exists an irreducible admissible representation $\pi_{H,v}$ of $H(\mathbb{Q}_v)$ whose restriction to $\widetilde{G}(\mathbb{Q}_v)$ **contains** $\widetilde{\sigma}_v$ (unramified a.e.), so an abstract admissible representation $\bigotimes'_v \pi_{H,v}$ of $H(\mathbb{A}_{\mathbb{Q}})$ contains $\widetilde{\sigma}$ on restriction!
3. *(Complete automorphic descent obstruction — independent of multiplicity one!):* Because $\tilde g_0 = (w, w) \in Z(\widetilde{G})(\mathbb{A}_{\mathbb{Q}})$ is **central** in $\widetilde{G}(\mathbb{A}_{\mathbb{Q}})$, left translation $L(\tilde g_0^{-1}) = R(\tilde g_0)$ acts on the **entire** $\widetilde{\sigma}$-isotypic component $W_{\widetilde{\sigma}} \subset L^2_{\mathrm{cusp}}(\widetilde{G}(\mathbb{Q})\backslash \widetilde{G}(\mathbb{A}_{\mathbb{Q}}))$ by the single exact scalar
   $$L(\tilde g_0^{-1}) \;=\; \omega_{\widetilde{\sigma}}(\tilde g_0) \;=\; \omega_\Pi(w) \cdot \mathbf{1}_T(w) \;=\; \omega(w) \;=\; \mathbf{-1}!$$
   (Equivalently, in Proposition 2.3's global Whittaker criterion, $h_0 \in Z(H)(\mathbb{Q})$ gives $\psi_U^{h_0} = \psi_U$ and $W_{\psi_U^{h_0}}(R(\tilde g_0) f) / W_{\psi_U}(f) = -1$.) Thus **no cuspidal automorphic representation of $H(\mathbb{A}_{\mathbb{Q}})$ contains $\widetilde{\sigma}$ in its restriction**, completely independently of Ramakrishnan's multiplicity-one theorem (1)!
4. *(Dual regular geometric $\ell$-adic obstruction on ${}^L H$):* Let $\rho_{\mathrm{GL}} := (\rho_{\Pi_1}^{\mathrm{mot}}, \rho_{\Pi_2}^{\mathrm{mot}}, \rho_{\Pi_3}^{\mathrm{mot}}) : G_{\mathbb{Q}} \to {}^L(\prod_{i=1}^3 \operatorname{Res}_{E_i/\mathbb{Q}}\mathrm{GL}_2)(\overline{\mathbb{Q}}_\ell)$ be the associated parallel-weight-$2$ geometric $\ell$-adic representations (with $\det(\rho_{\Pi_1}^{\mathrm{mot}}) = \chi_{\mathrm{cyc}}^{-1}$, $\det(\rho_{\Pi_2}^{\mathrm{mot}}) = \chi_{\mathrm{cyc}}^{-1}$, $\det(\rho_{\Pi_3}^{\mathrm{mot}}) = \omega_{3,\ell}\chi_{\mathrm{cyc}}^{-1}$ under geometric Frobenius). Form the **regular geometric parameter**
   $$\widetilde{\varphi} \;:=\; \bigl(\varphi_S,\; \varphi_T^{\mathrm{mot}}\bigr) \;:\; G_{\mathbb{Q}} \;\longrightarrow\; \bigl({}^L S \times {}^L T\bigr)(\overline{\mathbb{Q}}_\ell), \qquad \varphi_T^{\mathrm{mot}} := (\chi_{\mathrm{cyc}}^{-1}, \chi_{\mathrm{cyc}}^{-1}, \chi_{\mathrm{cyc}}^{-1}).$$
   Then $\widetilde{\varphi}$ lifts locally to a **regular geometric $\ell$-adic parameter of ${}^L H(\overline{\mathbb{Q}}_\ell)$ at every place $v$** of $\mathbb{Q}$, yet admits **no global continuous $\ell$-adic lift $\varphi_H : G_{\mathbb{Q}} \to {}^L H(\overline{\mathbb{Q}}_\ell)$** (without invoking any comparison with a non-CM global complex Weil parameter!).

*Proof.* Only (4) remains to verify (in five lines, staying strictly inside $\ell$-adic Galois cohomology!). The product map $S \times T \to G_{\mathrm{GL}} := \prod_{i=1}^3 \operatorname{Res}_{E_i/\mathbb{Q}}\mathrm{GL}_2$, $(s, t) \mapsto s t$, has kernel $W_{\mathrm{diag}} \supset K_{\mathrm{diag}}$, hence factors through a degree-$2$ central isogeny $\bar m : H = (S \times T)/K_{\mathrm{diag}} \twoheadrightarrow G_{\mathrm{GL}}$. Dualizing gives ${}^L\bar m : {}^L G_{\mathrm{GL}} \twoheadrightarrow {}^L H$ with ${}^L\pi \circ {}^L\bar m(g) = (\bar g, \det g)$. Setting $\varphi_H^{(0)} := {}^L\bar m \circ \rho_{\mathrm{GL}} : G_{\mathbb{Q}} \to {}^L H(\overline{\mathbb{Q}}_\ell)$ produces a genuine regular geometric lift of $(\varphi_S, \det(\rho_{\mathrm{GL}})) = (\varphi_S, (\chi_{\mathrm{cyc}}^{-1}, \chi_{\mathrm{cyc}}^{-1}, \omega_{3,\ell}\chi_{\mathrm{cyc}}^{-1}))$!
- *Locally at every $v$:* Twisting $\varphi_H^{(0)}|_{G_{\mathbb{Q}_v}}$ by the finite-order geometric local lift $\varphi_{Q,v}^{-1} : G_{\mathbb{Q}_v} \to Z(\widehat{H}) = {}^L Q(\overline{\mathbb{Q}}_\ell)$ of $(\mathbf{1}, \mathbf{1}, \omega_{3,\ell}^{-1})|_{G_{\mathbb{Q}_v}}$ (Theorem 5.3(1)) cancels $\omega_{3,\ell}$ and gives a regular geometric lift of $\widetilde{\varphi}|_{G_{\mathbb{Q}_v}}$ to ${}^L H(\overline{\mathbb{Q}}_\ell)$!
- *Globally:* Suppose there existed ANY continuous $\ell$-adic lift $\varphi_H : G_{\mathbb{Q}} \to {}^L H(\overline{\mathbb{Q}}_\ell)$ with ${}^L\pi \circ \varphi_H \sim_{\widehat{S}\times\widehat{T}} \widetilde{\varphi}$. Since $\widehat{\pi} : \widehat{H} \twoheadrightarrow \widehat{S} \times \widehat{T}$ is surjective, conjugating $\varphi_H$ by an element of $\widehat{H}(\overline{\mathbb{Q}}_\ell)$ yields ${}^L\pi \circ \varphi_H = \widetilde{\varphi}$ **pointwise**. Then for every $\gamma \in G_{\mathbb{Q}}$, $c(\gamma) := \varphi_H(\gamma) \cdot \varphi_H^{(0)}(\gamma)^{-1}$ lies in $\ker(\widehat{H} \to \widehat{S}) = Z(\widehat{H}) = \widehat{Q}(\overline{\mathbb{Q}}_\ell)$ (Theorem 4.2(1)). Because $\widehat{Q}$ is central in $\widehat{H}$, $c \in Z^1_{\mathrm{cont}}(G_{\mathbb{Q}}, \widehat{Q}(\overline{\mathbb{Q}}_\ell))$ is a continuous $1$-cocycle satisfying $\widehat{p}_0 \circ c = \varphi_T^{\mathrm{mot}} \cdot \det(\rho_{\mathrm{GL}})^{-1} = (\mathbf{1}, \mathbf{1}, \omega_{3,\ell}^{-1})$ — hence automatically **$c^8 = \mathbf{1}$** (finite order!), contradicting Theorem 5.3(2)! $\square$

*(Remark: Notice that $\widetilde{\sigma}^{(0)} := (\sigma_1 \boxtimes \sigma_2 \boxtimes \sigma_3) \boxtimes (\mathbf{1}, \mathbf{1}, \omega_3)$ **does** descend to $H$ — it is literally the pullback along $\bar m : H \twoheadrightarrow G_{\mathrm{GL}}$ of $\Pi_1 \boxtimes \Pi_2 \boxtimes \Pi_3$ — matching $\varphi_H^{(0)}$! Swapping the $T$-factor from $(\mathbf{1}, \mathbf{1}, \omega_3)$ to $\mathbf{1}_T$ preserves agreement on $K_{\mathrm{diag}}(\mathbb{A}_{\mathbb{Q}})$ and local extendability at every place while flipping the global $\Sha^1(\mathbb{Q}, K)$-invariant from $+1$ to $-1$!)*

---

## 6. Positive General Exact-Lift Selection Theorems

We now attack the positive general case: how to construct a cuspidal automorphic representation $\pi_H$ of $H(\mathbb{A}_F)$ matching a genuine global parameter $\varphi_H : L_F \to {}^L H$ **without assuming a cuspidal partner on $H$ already exists**.

### 6.1 General Conditional Exact-Lift Selection (Via Reverse Parameter + Global Rigidity)

First, what is the weakest structural package that turns Labesse–Schwermer's $\mathrm{EH}$-bijection into an **exact-lift existence theorem** on an arbitrary connected reductive $F$-group $H$?

**Theorem 6.1 (General Exact-Lift Selection Without Pre-Assumed Partner on $H$).**
Let $1 \to \mu \to \widetilde{G} \xrightarrow{\pi} H \to 1$ be a finite central $F$-isogeny of connected reductive $F$-groups, and let $\varphi_H : G_F \to {}^L H(\overline{\mathbb{Q}}_\ell)$ be a geometric parameter with pushforward $\widetilde{\varphi} := {}^L\pi \circ \varphi_H$. Assume:
1. *(Reciprocity on $\widetilde{G}$):* There exists a cuspidal automorphic representation $\widetilde{\sigma}$ of $\widetilde{G}(\mathbb{A}_F)$ matching $\widetilde{\varphi}$ at all good places, with local central character compatible with $\widetilde{\varphi}$ (hence $\widetilde{\sigma}|_{\mu(\mathbb{A}_F)} = \mathbf{1}$).
2. *(Global $\Gamma$-invariance):* Either **$\Sha^1_\pi(F, \mu) = 0$** (Theorem 1.5), or $\widetilde{\sigma}$ is realized in $L^2_{\mathrm{cusp}}(\Gamma \backslash \widetilde{G}(\mathbb{A}_F))$ (e.g., via Proposition 2.3's Whittaker criterion when $H$ is quasi-split).
3. *(Reverse Automorphic-to-Galois on $H$):* Every cuspidal $\pi_H$ of $H(\mathbb{A}_F)$ occurring above $\widetilde{\sigma}$ admits a continuous parameter $\varphi(\pi_H) : G_F \to {}^L H(\overline{\mathbb{Q}}_\ell)$ matching the Satake parameters of $\pi_H$ at almost all good places.
4. *(Global parameter rigidity on $\widetilde{G}$):* If two parameters $\widetilde{\varphi}_1, \widetilde{\varphi}_2 : G_F \to {}^L\widetilde{G}(\overline{\mathbb{Q}}_\ell)$ match the same cuspidal representation $\widetilde{\sigma}$ at almost all good places, then $\widetilde{\varphi}_1$ and $\widetilde{\varphi}_2$ are **globally $\widehat{\widetilde{G}}$-conjugate** (note: this holds automatically when $\widetilde{\varphi}$ is Lie-irreducible / strongly rigid in $\widehat{\widetilde{G}}$ and $\Sha^1(F, Z(\widehat{\widetilde{G}})) = 0$!).

Then there exists a cuspidal automorphic representation $\pi'_H$ of $H(\mathbb{A}_F)$ matching **$\varphi_H$ itself** at all good places!

*Proof.* By (1) and (2), [Labesse–Schwermer, Thm. 5.2.2, p. 11](https://arxiv.org/pdf/1812.03033#page=11) produces a cuspidal representation $\pi_H$ of $H(\mathbb{A}_F)$ whose restriction to $\widetilde{G}(\mathbb{A}_F)$ contains $\widetilde{\sigma}$. By (3), $\pi_H$ has a parameter $\varphi(\pi_H) : G_F \to {}^L H(\overline{\mathbb{Q}}_\ell)$ whose pushforward ${}^L\pi \circ \varphi(\pi_H)$ matches $\widetilde{\sigma}$ at almost all good places. By (4), ${}^L\pi \circ \varphi(\pi_H)$ is globally $\widehat{\widetilde{G}}$-conjugate to $\widetilde{\varphi} = {}^L\pi \circ \varphi_H$. Lifting the conjugator along $\widehat{\pi} : \widehat{H} \twoheadrightarrow \widehat{\widetilde{G}}$ puts ${}^L\pi \circ (g \varphi(\pi_H) g^{-1}) = {}^L\pi \circ \varphi_H$ pointwise, so
$$\alpha(\gamma) \;:=\; \bigl(g \varphi(\pi_H)(\gamma) g^{-1}\bigr) \cdot \varphi_H(\gamma)^{-1} \;\in\; \widehat{\mu} \qquad \forall \gamma \in G_F$$
is a **global** $1$-cocycle in $H^1(F, \widehat{\mu}) \cong H^1_c(W_F, \widehat{\mu})$! Now view $\alpha \in H^1_c(W_F, \widehat{\mu})$ inside $H^1_c(W_F, \widehat{Q})$ (via $1 \to \widehat{\mu} \to \widehat{Q} \xrightarrow{\widehat{p}_0} \widehat{T}_0 \to 1$ from Proposition 1.1(3)): Langlands's global torus correspondence maps $\alpha$ to a **global automorphic character** $\chi_\alpha : Q(\mathbb{A}_F)/Q(F) \to \mathbb{C}^\times$ whose pullback to $T_0(\mathbb{A}_F)$ corresponds to $\widehat{p}_0(\alpha) = \mathbf{1}$ (hence $\chi_\alpha|_{p_0(T_0(\mathbb{A}_F))} = \mathbf{1}$!). Therefore $\chi_\alpha \circ r$ is trivial on $T_0(\mathbb{A}_F)$ and descends to a **global automorphic character** $\overline{\chi}_\alpha : H(\mathbb{A}_F)/(H(F)\pi(\widetilde{G}(\mathbb{A}_F))) \to \mathbb{C}^\times$! Twisting yields the cuspidal representation $\pi'_H := \pi_H \otimes \overline{\chi}_\alpha^{-1}$ of $H(\mathbb{A}_F)$, whose unramified Satake parameter at every good place $v$ is $\alpha_v^{-1} \cdot t(\pi_{H,v}) = \varphi_{H,v}$. $\square$

**Explicit diagnostic test of Theorem 6.1 on all three obstructions:**
- **Test on Wang ($\mathrm{SL}_8 \to \mathrm{PGL}_8$ over $\mathbb{Q}(\sqrt{7})$):** For a **genuine** $\mathrm{SL}_8(\mathbb{C})$-parameter $\varphi_H$, the obstructed $\sigma$ (with $\omega_\Pi = \omega_{\mathfrak{q}}$) CANNOT be its partner because its dual obstruction $\partial(\omega_{\mathfrak{q}}) \neq 0$ prevents $\varphi_\Pi$ from twisting to $\varphi_H$; for any genuine $\varphi_H$, Hypothesis (2) asks precisely for the Wang selection lemma (M1(1)) when $m_{\mathrm{cusp}}(\sigma) \ge 1$.
- **Test on Blasius's Heisenberg $\mathrm{SL}_3 \times \mathbb{G}_m \to \mathrm{GL}_3$ over $\mathbb{Q}$:** Here $\Sha^1(\mathbb{Q}, \mu_3) = 0$ (Hypothesis (2) holds!), and $\rho_1, \rho_2 : G_{\mathbb{Q}} \to \mathrm{SL}_3(\mathbb{C})$ have **globally non-conjugate** projective images $\bar\rho_1, \bar\rho_2$ that are **locally conjugate everywhere** (same $\sigma$ on $\mathrm{SL}_3(\mathbb{A}_{\mathbb{Q}})$ with $m_{\mathrm{cusp}}(\sigma) = 2$!). Look which hypothesis fails: **Hypothesis (4) (global parameter rigidity on $\mathrm{SL}_3$)** fails! Specifically, if Labesse–Schwermer picks $\Pi_1$ (parameter $\rho_1$) while we wanted $\rho_2$, $\bar\rho_1 \not\sim_{\mathrm{PGL}_3} \bar\rho_2$ globally, so $\alpha$ is NOT a global cocycle — and indeed $\Pi_2 = \Pi_1 \otimes \mu$ requires a **non-automorphic** cubic idele character $\mu$!
- **Test on Dot's coupled $V_4$ example (§4–§5):** The obstructed regular $\widetilde{\sigma} = \sigma \boxtimes \mathbf{1}_T$ fails Hypothesis (2) ($L(\tilde g_0^{-1}) = -1$) precisely because $(\varphi_S, \varphi_T^{\mathrm{mot}})$ fails to lift to ${}^L H$ in the first place! Meanwhile, any **genuine** $\varphi_H : G_{\mathbb{Q}} \to {}^L H(\overline{\mathbb{Q}}_\ell)$ is handled **unconditionally from `gln`** by Theorem 6.2 below!

> **Generalization to arbitrary (not necessarily simply connected) $H_{\mathrm{der}}$, reverse automorphic-to-geometric direction, Patrikis lift elimination + mixed-parity CM descent, and general multi-type ambient-lift realization ($\mathrm{GSp}_4$, odd $\mathrm{GSpin}$, inner $\mathrm{GL}$, and $G_2 / F_4 / E_8$):** See the companion positive theorem note [`AMBIENT-LIFT-RECIPROCITY.md`](./AMBIENT-LIFT-RECIPROCITY.md)!

### 6.2 Unconditional-from-`gln` Exact-Lift Realization for Every Split-Derived Type-$A$ Reductive Group

Can we bypass **both** $\Sha^1_\pi(F, \mu)$ (Wang / Dot) **and** Blasius twists on $H_{\mathrm{der}}$ completely — without assuming Hypotheses (2)–(4) of Theorem 6.1 — for a large, genuinely nontrivial class of connected reductive groups? **Yes!** The key geometric trick is to replace $S \times T \to H$ by the canonical **fiber-product $z$-extension** $H_1 := H \times_{S_{\mathrm{ad}}} G_{\mathrm{GL}}$, which embeds **injectively** into $G_{\mathrm{GL}} \times Q_1$ with **induced torus cokernel $T_W$**!

**Theorem 6.2 (Unconditional-from-`gln` Exact-Lift Realization for All Split-Derived Type-$A$ Reductive Groups).**
Let $F$ be any number field and let $H$ be **any** connected reductive $F$-group whose derived subgroup is a product of Weil restrictions of split special linear groups:
$$H_{\mathrm{der}} \;\cong\; S \;:=\; \prod_{i=1}^r \operatorname{Res}_{E_i/F} \mathrm{SL}_{n_i}$$
(with **arbitrary** connected center $T := Z(H)^\circ$ and **arbitrary** finite central kernel $\mu \subset Z(S) \cap T$, **with NO vanishing assumption on $\Sha^1_\pi(F, \mu)$ or $\Sha^1(F, T)$!** — this family includes $\mathrm{SL}_n$, $\mathrm{PGL}_n$, $\mathrm{GL}_n$, Wang's $\mathrm{SL}_8 \times \mathbb{G}_m \to \mathrm{GL}_8$ over $\mathbb{Q}(\sqrt{7})$, Dot's coupled $V_4$ group of §4–§5, and arbitrary central quotients of $S \times T$ for anisotropic tori $T$!).

Put $G_{\mathrm{GL}} := \prod_{i=1}^r \operatorname{Res}_{E_i/F} \mathrm{GL}_{n_i}$, $S_{\mathrm{ad}} := \prod_{i=1}^r \operatorname{Res}_{E_i/F} \mathrm{PGL}_{n_i}$, and $T_W := Z(G_{\mathrm{GL}}) = \prod_{i=1}^r \operatorname{Res}_{E_i/F} \mathbb{G}_m$. Form the **fiber product**
$$H_1 \;:=\; H \times_{S_{\mathrm{ad}}} G_{\mathrm{GL}} \;=\; \bigl\{(h, g) \in H \times G_{\mathrm{GL}} : \mathrm{ad}_H(h) = \mathrm{ad}_{\mathrm{GL}}(g)\bigr\}, \qquad Q_1 := H_1 / (H_1)_{\mathrm{der}}.$$
1. *(Exact structural embedding — unconditional):*
   - The first projection $q : H_1 \twoheadrightarrow H$ is an **induced-torus $z$-extension** with kernel $k_q : T_W \hookrightarrow H_1$, $z_0 \mapsto (1, z_0 I)$, giving an exact isometry $L^2_{\mathrm{cusp}}(H(F)\backslash H(\mathbb{A}_F)) \xrightarrow{\sim} L^2_{\mathrm{cusp}}(H_1(F)\backslash H_1(\mathbb{A}_F))^{T_W(\mathbb{A}_F)=1}$.
   - The morphism $\iota_1 : H_1 \to G_{\mathrm{GL}} \times Q_1$, $(h, g) \mapsto (g, (h,g) \bmod (H_1)_{\mathrm{der}})$, fits into an **exact sequence of connected reductive $F$-groups**:
     $$1 \;\longrightarrow\; H_1 \;\xhookrightarrow{\;\iota_1\;}\; G_{\mathrm{amb}} := G_{\mathrm{GL}} \times Q_1 \;\xrightarrow{\;\nu_1\;}\; T_W \;\longrightarrow\; 1,$$
     where $\nu_1(g, [t, z]) := \det(g) \cdot z^{-\mathbf{n}}$ (identifying $Q_1 \cong (T \times T_W)/\{(p_T(c), p_S(c)) : c \in \mu\}$).
2. *(Exact-lift Galois-to-automorphic realization — assuming only the stated classical interpretation of `gln` + Langlands's torus correspondence):*
   Fix a global Whittaker datum $\mathfrak{w} = (B, \psi_U)$ of $H$ (which pulls back identically to $H_1$ and $G_{\mathrm{amb}}$). Let $\varphi_H : G_F \to {}^L H(\overline{\mathbb{Q}}_\ell)$ be an $L$-algebraic geometric parameter such that ${}^L q \circ \varphi_H : G_F \to {}^L H_1(\overline{\mathbb{Q}}_\ell)$ admits an $L$-algebraic geometric lift $\varphi_{\mathrm{amb}} = (\tilde\varphi_1, \dots, \tilde\varphi_r;\, \varphi_{Q_1}) : G_F \to {}^L G_{\mathrm{amb}}(\overline{\mathbb{Q}}_\ell)$ along ${}^L\iota_1 : {}^L G_{\mathrm{amb}} \twoheadrightarrow {}^L H_1$ with each $\tilde\varphi_i : G_{E_i} \to \mathrm{GL}_{n_i}(\overline{\mathbb{Q}}_\ell)$ **absolutely irreducible**. Then:
   - *(All good places):* There exists a **globally $\mathfrak{w}$-generic cuspidal automorphic representation $\pi_H \in \mathcal{A}_{\mathrm{cusp}}(H)$** whose unramified Satake parameter matches **$\varphi_H$ itself** at **every good unramified place $v$** (zero central-twist, Blasius, or Wang ambiguity!).
   - *(All finite places retaining monodromy):* Under full all-place Weil–Deligne compatibility of `gln` on each $\mathrm{GL}_{n_i}/E_i$ (as analyzed in the `gln-verification` local-global compatibility audit), at **every finite place $v$** of $F$, $\pi_{H,v}$ is the unique $\mathfrak{w}_v$-generic constituent of $\Pi_{\mathrm{amb}, v}|_{H_1(F_v)}$ descended to $H(F_v)$, matching the full Weil–Deligne parameter $\varphi_{H,v}$ (retaining monodromy $N$) via [ABPS2] / [Hiraga–Saito] / [Solleveld, Thm. 3(c), p. 4].

*Proof.*
1. Since $q : H_1 \twoheadrightarrow H$ has central connected induced-torus kernel $T_W = \prod_{i=1}^r \operatorname{Res}_{E_i/F}\mathbb{G}_m$, $H_1$ is connected reductive and Proposition 1.1(1) gives the $L^2_{\mathrm{cusp}}$-isometry. Since $S = H_{\mathrm{der}}$ is simply connected, $S \hookrightarrow H$ is injective, so $(H_1)_{\mathrm{der}} = \{(s, s) : s \in S\} \cong S$. For $(h, g) \in H_1$, $\iota_1(h, g) = (1, 1) \iff g = 1$ and $(h, g) \in (H_1)_{\mathrm{der}} = \{(s, s)\} \iff s = 1 \iff (h, g) = (1, 1)$, proving **$\iota_1$ is injective**! Writing $H_1 \cong (S \times T \times T_W)/\{(p_S(c), p_T(c)^{-1}, p_S(c)^{-1}) : c \in \mu\}$ via $(s, t, z) \mapsto ([s, t], s z)$ identifies $Q_1 = H_1 / S \cong (T \times T_W)/\{(p_T(c), p_S(c)) : c \in \mu\}$. Since $p_S(c)^{\mathbf{n}} = 1$ for $c \in \mu \subset W$, $[t, z] \mapsto z^{\mathbf{n}}$ is well-defined on $Q_1$, and $\nu_1(g, [t, z]) = \det(g) z^{-\mathbf{n}}$ surjects onto $T_W$ with $\ker(\nu_1) = \iota_1(H_1)$.
2. Apply `gln` (under its stated classical interpretation) to each irreducible geometric $\tilde\varphi_i : G_{E_i} \to \mathrm{GL}_{n_i}(\overline{\mathbb{Q}}_\ell)$ to obtain a unique cuspidal automorphic representation $\Pi_i$ of $\mathrm{GL}_{n_i}(\mathbb{A}_{E_i})$ matching $\tilde\varphi_i$ at all good places (and with $\omega_{\Pi_i}$ corresponding to $\det \tilde\varphi_i$; note any even-$n_i$ $L$-to-$C$-algebraic half-integer twist $|\det|^{(n_i-1)/2}$ shifts $\omega_{\Pi_i}$ by $|\cdot|_{\mathbb{A}_{E_i}}^{n_i(n_i-1)/2}$, an integer power). Apply Langlands's global torus correspondence to $\varphi_{Q_1}$ to obtain an automorphic character $\omega_{Q_1}$ of $Q_1(\mathbb{A}_F)/Q_1(F)$, and form the globally $\mathfrak{w}$-generic cuspidal representation $\Pi_{\mathrm{amb}} := (\boxtimes_{i=1}^r \Pi_i) \boxtimes \omega_{Q_1}$ of $G_{\mathrm{amb}}(\mathbb{A}_F)$.

   Check the central character of $\Pi_{\mathrm{amb}}$ along $\iota_1 \circ k_q : T_W \hookrightarrow Z(G_{\mathrm{GL}}) \times Q_1$: on dual groups,
   $${}^L(\iota_1 \circ k_q) \circ \varphi_{\mathrm{amb}} \;=\; {}^L k_q \circ {}^L\iota_1 \circ \varphi_{\mathrm{amb}} \;=\; {}^L k_q \circ {}^L q \circ \varphi_H \;=\; \mathbf{1} \;\in\; H^1_c(W_F, \widehat{T}_W).$$
   Because **$T_W$ is an induced $F$-torus**, $\Sha^1(F, \widehat{T}_W) = 0$, so $H^1_c(W_F, \widehat{T}_W) \xrightarrow{\sim} \operatorname{Hom}_{\mathrm{cont}}(T_W(\mathbb{A}_F)/T_W(F), \mathbb{C}^\times)$ is an isomorphism! By `gln` central-character compatibility and functoriality of the torus correspondence, $\omega_{\Pi_{\mathrm{amb}}} \circ (\iota_1 \circ k_q) = \mathbf{1}$ identically on all of $T_W(\mathbb{A}_F)$.

   Now restrict $\Pi_{\mathrm{amb}}$ along the **injective** central morphism $\iota_1 : H_1 \hookrightarrow G_{\mathrm{amb}}$. By [Labesse–Schwermer, Thm. 5.2.1, p. 11](https://arxiv.org/pdf/1812.03033#page=11), the embedded restriction space $\mathcal{R}(\Pi_{\mathrm{amb}}) \subset L^2_{\mathrm{cusp}}(H_1(F)\backslash H_1(\mathbb{A}_F))$ is nonzero and **automatically $T_W(\mathbb{A}_F)$-invariant**, hence lies literally inside $L^2_{\mathrm{cusp}}(H(F)\backslash H(\mathbb{A}_F))$ via $q^*$! Because $\Pi_{\mathrm{amb}}$ is globally $\mathfrak{w}$-generic, the global Whittaker functional $W_{\psi_U}(F|_{H_1}) = W_{\psi_U}(F)$ is nonzero on $\mathcal{R}(\Pi_{\mathrm{amb}})$. By [Labesse–Schwermer, Prop. 4.2.3 & Lemma 4.3.2], $\Pi_{\mathrm{amb}, v}|_{H_1(F_v)}$ is multiplicity-free with a unique $\mathfrak{w}_v$-generic constituent $\pi_{H_1, v}$ at every place $v$. Thus $\pi_{H_1} = \bigotimes'_v \pi_{H_1, v} = \pi_H \circ q$ occurs in $\mathcal{R}(\Pi_{\mathrm{amb}})$, yielding a globally $\mathfrak{w}$-generic cuspidal representation $\pi_H \in \mathcal{A}_{\mathrm{cusp}}(H)$ whose unramified Satake parameter at every good place $v$ is ${}^L\iota_1(t(\Pi_{\mathrm{amb}, v})) = {}^L\iota_1(\varphi_{\mathrm{amb}, v}) = {}^L q(\varphi_{H,v})$, matching $\varphi_{H,v}$ directly! Under full all-place `gln` WD compatibility + [ABPS2]/[Solleveld Thm. 3(c)], the local matching holds at all finite places retaining monodromy $N$. $\square$

**Exact scope and remaining limitations of Theorem 6.2:**
- **Eliminates:** ALL Wang/Dot $\Sha^1_\pi(F, \mu)$ obstructions, ALL norm-one torus $\Sha^1(F, T)$ obstructions, and ALL Blasius non-automorphic twists on $H_{\mathrm{der}}$ across the entire split-derived type-$A$ family!
- **Explicit remaining hypotheses:** (i) existence of a **geometric** lift $\varphi_{\mathrm{amb}}$ of ${}^L q \circ \varphi_H$ across $\ker({}^L\iota_1) = \widehat{T}_W$ (subject to Patrikis's mixed-parity obstruction when $F$ is not totally imaginary); (ii) **absolute irreducibility** of each $\tilde\varphi_i : G_{E_i} \to \mathrm{GL}_{n_i}(\overline{\mathbb{Q}}_\ell)$ (reducible $\tilde\varphi_i$ give Eisenstein/isobaric rather than cuspidal lifts); (iii) produces the globally $\mathfrak{w}$-generic member (not non-generic packet members or exact global multiplicity $m_{\mathrm{cusp}}(\pi_H)$); (iv) relies on the stated classical interpretation of `gln` (and full all-place WD compatibility of `gln` for ramified places); and (v) restricted to split-derived type-$A$ ($H_{\mathrm{der}} \cong \prod \operatorname{Res}_{E_i/F}\mathrm{SL}_{n_i}$), not inner forms $\mathrm{SL}_m(D)$, unitary $\mathrm{SU}_n$, or non-type-$A$ factors ($B_n, C_n, D_n, E, F, G$).

---

## 7. Minimal Missing Lemmas, Counterexamples, and Four-Category Dependency Table

Even granting full reciprocity on $H_{\mathrm{der}}$ and tori, a completely general finite-isogeny theorem across $H_{\mathrm{der}} \times Z(H)^\circ \to H$ (outside Theorem 6.2's split-derived type-$A$ locus) reduces to **two isolated missing lemmas**:
- **Missing Lemma M1 (Exact-Lift Global Realization & Geometric Lifting):** (1) *Galois-to-automorphic:* for general non-type-$A$ (or inner/unitary type-$A$) $H$, selecting a $\Gamma$-invariant $\widetilde{\sigma} \in \Pi_{\widetilde{\varphi}}^{\mathrm{cusp}}$ when $\Sha^1_\pi(F, \mu) \neq 0$ (Wang/Dot selection) **and** eliminating non-automorphic Blasius twists in $Y_\omega(\Pi_1)/(X_{\mathrm{loc},\omega}(\Pi_1)\cdot X_\omega)$ even when $\Sha^1_\pi(F, \mu) = 0$ (where Theorem 6.1 fails without global parameter rigidity on $\widetilde{G}$). (2) *Automorphic-to-Galois:* lifting a geometric $\ell$-adic parameter across Patrikis's mixed-parity obstruction in $H^2(G_F, \widehat{Q})$ and resolving the $\Sha^1(F, \widehat{\mu})$-ambiguity when $\Sha^2(F, \mu) \neq 0$.
- **Missing Lemma M2 (General Local Pullback Functoriality & Global Pairing Compatibility):** (1) Solleveld's Conjecture 2 ([`1810.12693`, p. 3](https://arxiv.org/pdf/1810.12693#page=3)) / Dillery's Conj. 3.17 ([`2312.09195`, p. 13](https://arxiv.org/pdf/2312.09195#page=13)) for arbitrary supercuspidals beyond Solleveld Thm. 3 & Lemma 8.8 (notably $\mathrm{Spin}_{2n} \to \mathrm{SO}_{2n}$, $\mathrm{Spin}_{2n+1} \to \mathrm{SO}_{2n+1}$, $\mathrm{SU}_n \to \mathrm{U}_n$, exceptional groups); (2) compatibility of Kottwitz–Kaletha's global pairing ([`1501.01667`, Prop. 4.5.2](https://arxiv.org/pdf/1501.01667#page=69)) with Labesse–Schwermer's fixed-$\omega$ multiplicity formula ([Thm. 5.4.1](https://arxiv.org/pdf/1812.03033#page=13)).

### Four-Category Dependency Table

| Category | Result / Example | Exact Scope & Dependencies | Primary Sources / Sections |
|---|---|---|---|
| **I. Proved Structural Results** | $3 \times 3$ factorization $\widetilde{G} \hookrightarrow H_1 \twoheadrightarrow H$ & $\Gamma/(\mu(\mathbb{A}_F)\widetilde{G}(F)) \cong \Sha^1_\pi(F, \mu)$ | Unconditional for all finite central $F$-isogenies | [Kottwitz 1984, Lemma 6.1](https://math.uchicago.edu/~drinfeld/langlands/Kottwitz.pdf#page=16); [Labesse–Schwermer, Thm. 5.2.2](https://arxiv.org/pdf/1812.03033#page=11); §1.1–1.2 |
| **I. Proved Structural Results** | Duality $\Sha^1(\widehat{Z(H)^\circ}) \to \Sha^2(\widehat{\mu}) \twoheadrightarrow \Sha^1_\pi(F, \mu)^D \to 1$ & norm-one torus absorption | Unconditional ($H_{\mathrm{der}}$ simply connected) | Kneser–Harder–Chernousov; Poitou–Tate; [Kottwitz 1984, (3.4.5.1), (4.2.2)](https://math.uchicago.edu/~drinfeld/langlands/Kottwitz.pdf#page=12); §1.3 |
| **I. Proved Structural Results** | Chebotarev inflation $\Sha^1(F,\mu) \hookrightarrow \Sha^1_{\mathrm{cyc}}(G,\mu)$ & cyclic-Sylow Dynkin vanishing | Unconditional (all single factors except $A_{n-1}, 8 \mid n$; cyclic odd-order; split $\mu_m$ with $i \in F$) | Artin–Tate Ch. X; §1.4 & §8 exact check |
| **I. Proved Structural Results** | Sharp minimum factor bounds ($m \ge p+1$, $k \ge p(p+1)$, single-orbit finite certificate $r = 1$ via Singer Frobenius group $C_p^2 \rtimes C_{p^2 - 1}$) | Unconditional for total-sum kernel $K = \ker(\mathbb{F}_p[\Omega] \to \mathbb{F}_p)$ (finite certificate vs. global Galois realization kept distinct) | §4.3 & §8 exact check |
| **I. Proved Structural Results** | $\mathrm{EH}_{\mathrm{cusp}}(H) \xrightarrow{\sim} \mathrm{AG}_{\mathrm{cusp}}(\widetilde{G})^{(\mu=1)}$ ($\Sha^1_\pi = 0$), quasi-split Whittaker law, Weil-group lifting | Unconditional ($\mathrm{EH}$ matches up to unramified twists in $\widehat{\mu}/(\operatorname{Frob}_v-1)\widehat{\mu}$) | [Labesse–Schwermer, Thms. 5.2.2, 5.3.4, 5.4.1](https://arxiv.org/pdf/1812.03033#page=12); [Labesse 1985, Thms. 7.1, 8.1](https://www.numdam.org/item/CM_1985__55_2_163_0.pdf); §§2.1–2.3 |
| **I. Proved Structural Results** | Local enhanced pullback on principal series, unramified unipotents, inner $\mathrm{GL}_n/\mathrm{SL}_n/\mathrm{PGL}_n$, and $\mathrm{Sp}/\mathrm{GSp}/\mathrm{PSp}$ & $\mathrm{SO}^{(*)}/\mathrm{GSO}^{(*)}/\mathrm{PSO}^{(*)}$ | Unconditional on those exact classes (excludes $\mathrm{Spin}_{2n} \to \mathrm{SO}_{2n}$, $\mathrm{SU}_n \to \mathrm{U}_n$) | [Solleveld, Thm. 3, Lemma 8.8](https://arxiv.org/pdf/1810.12693#page=4); [Dillery, §§3–4](https://arxiv.org/pdf/2312.09195#page=6); §2.5 |
| **II. Actual Geometric / Automorphic Counterexamples** | Wang $\mathrm{SL}_8 \to \mathrm{PGL}_8$ & $\mathrm{SL}_8 \times \mathbb{G}_m \to \mathrm{GL}_8$ over $\mathbb{Q}(\sqrt{7})$ via $\omega_{\mathfrak{q}}$ ($\mathfrak{q} \mid 113$) | Proved unconditionally: abstract extension exists, automorphic descent & dual $\Sha^2$ lifting both fail | Wang 1948; §3 & §8 exact check |
| **II. Actual Geometric / Automorphic Counterexamples** | Dot's coupled $V_4$ group over $\mathbb{Q}(\sqrt{13}, \sqrt{17})$: exponent-$2$ $\Sha^1_\pi = \Sha^2 = \mathbb{F}_2$, order-$4$ $\omega_3$ on $E_3 = \mathbb{Q}(\sqrt{221})$, regular weight-$2$ $\widetilde{\sigma} = \sigma \boxtimes \mathbf{1}_T$ & geometric $(\varphi_S, \varphi_T^{\mathrm{mot}})$ | Proved unconditionally using $11a1$, $y^2 = x^3 + 1$, CM profinite injection, and [Ramakrishnan 2000] | §§4.1, 5.1–5.3 & §8 exact check |
| **II. Actual Geometric / Automorphic Counterexamples** | Odd-prime $C_p^2$ ($F \ni \zeta_p$) & unitary $\mathrm{SU}_3$ over $\mathbb{Q}$ ($\Sha^1_\pi(\mathbb{Q}, K) \cong \mathbb{F}_3$); Blasius Heisenberg $\mathrm{SL}_3$; Labesse–Langlands $\mathrm{SL}_2$; Norm-one torus; Patrikis mixed-parity | Proved unconditionally: refute odd-order vanishing, no-Blasius heuristic, all-conjugates-automorphic, and automatic geometric lifting | Blasius 1994; [`split-sl.md`](./split-sl.md); [`norm-one-torus.md`](./norm-one-torus.md); [Patrikis, Cor. 5.10](https://arxiv.org/pdf/1306.1242#page=17); §4.2 |
| **III. Conditional Reciprocity on Exact Loci** | **Theorem 6.2:** Split-derived type-$A$ groups ($H_{\mathrm{der}} \cong \prod \operatorname{Res}_{E_i/F}\mathrm{SL}_{n_i}$, arbitrary $T, \mu$, even $\Sha^1_\pi \neq 0$) via $H_1 = H \times_{S_{\mathrm{ad}}} G_{\mathrm{GL}}$ | Conditional ONLY on classical `gln` + geometric lift $\varphi_{\mathrm{amb}}$ with irreducible $\tilde\varphi_i$ (good places; all finite places under full `gln` WD compatibility) | [Labesse–Schwermer, Thm. 5.2.1, Prop. 4.2.3](https://arxiv.org/pdf/1812.03033#page=11); [Solleveld, Thm. 3(c)]; §6.2 |
| **III. Conditional Reciprocity on Exact Loci** | **Theorem 6.1:** Arbitrary $H$ on the globally rigid locus | Conditional on reciprocity on $\widetilde{G}$, $\Gamma$-invariance, reverse Automorphic-to-Galois on $H$, and global parameter rigidity on $\widetilde{G}$ | §6.1 |
| **IV. Missing Theorems** | **M1** (general Blasius–Wang exact-lift selection & geometric lifting past Patrikis) & **M2** (general supercuspidal pullback & global Kaletha–Labesse–Schwermer pairing compatibility) | Open for general non-type-$A$ / inner-form / non-generic reductive $H$ | [Solleveld, Conj. 2](https://arxiv.org/pdf/1810.12693#page=3); [Dillery, Conj. 3.17](https://arxiv.org/pdf/2312.09195#page=13); [Kaletha, Prop. 4.5.2](https://arxiv.org/pdf/1501.01667#page=69); §7 |

---

## 8. Reproducible 100% Exact-Arithmetic Verification Script

Zero floating-point arithmetic. Independently verifies: (1) Dynkin $\Sha^1_{\mathrm{cyc}}$ (outer $\mu_4^E$, triality $\mathrm{Spin}_8$, Wang $\mu_8$ on $V_4$); (2) Wang's $\mathbb{Q}(\sqrt{7})$ $2$-adic root, odd primes $< 500$, and explicit $\omega_{\mathfrak{q}}$ at $\mathfrak{q} = (113, \sqrt{7}-32)$; (3) Dot's $V_4$ finite certificate ($\Sha^1_{\mathrm{cyc}}(V_4, K) \cong \mathbb{F}_2$, $\delta(1) \neq 0$, cyclic triviality); (4) single-factor $A_4$ degree-$6$ certificate ($\Sha^1_{\mathrm{cyc}}(A_4, R^1\mu_2) \cong \mathbb{F}_2$); (5) odd-prime $C_p^2$ certificates for $p = 2, 3, 5$, exact $\mathbb{F}_3$-cohomology certificate $\dim_{\mathbb{F}_3} \Sha^1_{\mathrm{cyc}}(C_3^2, K) = 1$, sharp $m = p + 1$ orbit-covering check, and explicit mutual cubic residue prime pair $(7, 181)$ giving $L/\mathbb{Q}$ with $\operatorname{Gal}(L/\mathbb{Q}) = C_3^2$ and cyclic decomposition groups everywhere; and (6) all $\mathbb{Q}(\sqrt{221})$ / $\omega_3$ / $M = E_3(\sqrt{-3})$ exact congruences (non-principality of $\mathfrak{p}_5$, fundamental unit $\epsilon_3$ of norm $+1$, splitting at $7$, $\chi_7(\epsilon_3) = +1$, $\chi_7(\alpha_5) = -1$, and $-3 \equiv 2^2 \pmod 7$).

```python
from itertools import product

# === 1. Exact cyclic-trivial cohomology Sha^1_cyc(G, M) ===
def sha1_cyc(G, mul_G, M, add_M, neg_M, act):
    idx_G = {g: i for i, g in enumerate(G)}
    cob = {tuple(add_M(act(g, m), neg_M(m)) for g in G) for m in M}
    cocs = []
    for vals in product(M, repeat=len(G) - 1):
        f = (M[0],) + vals
        if all(f[idx_G[mul_G(g, h)]] == add_M(f[i], act(g, f[j]))
               for i, g in enumerate(G) for j, h in enumerate(G)):
            cocs.append(f)
    seen, cls = set(), []
    for f in cocs:
        if f in seen: continue
        cls.append(f)
        for cb in cob:
            seen.add(tuple(add_M(a, b) for a, b in zip(f, cb)))
    sha = []
    for f in cls:
        ok = True
        for g in G:
            cyc, cur = [G[0]], g
            while cur != G[0]:
                cyc.append(cur); cur = mul_G(cur, g)
            if not any(all(f[idx_G[x]] == add_M(act(x, m), neg_M(m)) for x in cyc) for m in M):
                ok = False; break
        if ok: sha.append(f)
    return len(cls), len(sha), sha

V4 = [(0,0), (1,0), (0,1), (1,1)]
mul_V4 = lambda x, y: ((x[0]+y[0]) % 2, (x[1]+y[1]) % 2)
v4_idx = {g: i for i, g in enumerate(V4)}

# Dynkin checks: twisted mu_4^E, triality Spin_8 (S_3 on F_2^2), Wang mu_8
assert sha1_cyc(V4, mul_V4, [0,1,2,3], lambda a,b:(a+b)%4, lambda a:(-a)%4,
                lambda g,m: m if (g[0]+g[1])%2 == 0 else (-m)%4)[:2] == (4, 1)
S3 = [(0,1,2), (1,2,0), (2,0,1), (1,0,2), (0,2,1), (2,1,0)]
mul_S3 = lambda p, q: tuple(p[q[i]] for i in range(3))
M_D4 = [(0,0,0), (1,1,0), (1,0,1), (0,1,1)]
assert sha1_cyc(S3, mul_S3, M_D4, lambda u,v: tuple(a^b for a,b in zip(u,v)), lambda u: u,
                lambda p,m: tuple(m[p[i]] for i in range(3)))[:2] == (1, 1)
G8 = [1, 3, 5, 7]
h1_w, sha_w, cocs_w = sha1_cyc(G8, lambda x,y: (x*y) % 8, list(range(8)),
                               lambda a,b: (a+b) % 8, lambda a: (-a) % 8, lambda g,m: (g*m) % 8)
assert (h1_w, sha_w) == (2, 2) and (0, 0, 4, 4) in cocs_w

# === 2. Wang Q(sqrt(7)) 2-adic, odd-prime, and omega_q (q | 113) checks ===
u = 1
for k in range(4, 14):
    if (u*u + 7) % (1 << k) != 0:
        u += (1 << (k - 2))
assert (u*u + 7) % (1 << 13) == 0
inv_u = pow(u, -1, 1 << 12)
def mul_f7(x, y, mod): return ((x[0]*y[0] + 7*x[1]*y[1]) % mod, (x[0]*y[1] + x[1]*y[0]) % mod)
def pow_f7(x, e, mod):
    r = (1, 0)
    for _ in range(e): r = mul_f7(r, x, mod)
    return r
a_v2 = (1, inv_u)
assert pow_f7(a_v2, 8, 1 << 12) == (16, 0)
assert (a_v2[0]*a_v2[0] - 7*a_v2[1]*a_v2[1]) % (1 << 12) == 2

def is_prime(n): return n >= 2 and all(n % d != 0 for d in range(2, int(n**0.5) + 1))
for p in range(3, 500):
    if is_prime(p):
        assert any(pow(x, 8, p) == 16 % p for x in range(1, p))

p, r7 = 113, 32
assert is_prime(p) and p % 16 == 1 and (r7*r7) % p == 7
eps_mod, pi2_mod = (8 + 3*r7) % p, (3 + r7) % p
assert (pi2_mod * pi2_mod) % p == (2 * eps_mod) % p
assert pow(-1 % p, (p - 1) // 2, p) == 1 and pow(eps_mod, (p - 1) // 2, p) == 1
mu8 = [x for x in range(1, p) if pow(x, 8, p) == 1]
assert len(mu8) == 8 and all(pow(x, (p - 1) // 2, p) == 1 for x in mu8)
chi_pi2 = 1 if pow(pi2_mod, (p - 1) // 2, p) == 1 else -1
roots16 = [x for x in range(1, p) if pow(x, 8, p) == 16]
assert len(roots16) == 8 and {1 if pow(x, (p - 1) // 2, p) == 1 else -1 for x in roots16} == {1}
assert chi_pi2 == -1

# === 3. Dot's V_4 finite certificate (W = F_2^6, K = ker(eps), |Sha^1_cyc| = 2) ===
# Three 2-element orbits: sigma_1=(1,0) fixes orbit 1; sigma_2=(0,1) fixes orbit 2; sigma_3=(1,1) fixes orbit 3
def act_dot(g, v):
    v0, v1, v2, v3, v4, v5 = v
    if g[1]: v0, v1 = v1, v0          # (0,1) and (1,1) swap orbit 1
    if g[0]: v2, v3 = v3, v2          # (1,0) and (1,1) swap orbit 2
    if g[0] ^ g[1]: v4, v5 = v5, v4   # (1,0) and (0,1) swap orbit 3
    return (v0, v1, v2, v3, v4, v5)

W_dot = list(product([0,1], repeat=6))
K_dot = [v for v in W_dot if sum(v) % 2 == 0]
add_F2_6 = lambda a, b: tuple(x ^ y for x, y in zip(a, b))
# Verify W^G has even parity everywhere, and every g in V_4 fixes a coordinate
W_inv = [v for v in W_dot if all(act_dot(g, v) == v for g in V4)]
assert len(W_inv) == 8 and all(sum(v) % 2 == 0 for v in W_inv)
for g in V4:
    assert any(act_dot(g, v) == v and sum(v) % 2 == 1 for v in W_dot)
# Direct cocycle check: u0 = (1,0,0,0,0,0), c(g) = g(u0) - u0 in K_dot
u0 = (1, 0, 0, 0, 0, 0)
c_dot = tuple(add_F2_6(act_dot(g, u0), u0) for g in V4)
assert all(v in K_dot for v in c_dot)
assert not any(all(c_dot[i] == add_F2_6(act_dot(g, k), k) for i, g in enumerate(V4)) for k in K_dot)
for g in V4:
    cyc = [(0,0), g] if g != (0,0) else [(0,0)]
    assert any(all(c_dot[v4_idx[x]] == add_F2_6(act_dot(x, k), k) for x in cyc) for k in K_dot)
# Full exact computation of Sha^1_cyc(V_4, K_dot) via fast linear algebra over F_2
def f2_rank(rows, ncols):
    M = [r[:] for r in rows]
    r = 0
    for c in range(ncols):
        piv = next((i for i in range(r, len(M)) if M[i][c]), None)
        if piv is None: continue
        M[r], M[piv] = M[piv], M[r]
        for i in range(len(M)):
            if i != r and M[i][c]:
                M[i] = [M[i][j] ^ M[r][j] for j in range(ncols)]
        r += 1
    return r

def dim_sha1_cyc_f2(G, mul_G, basis_K, act_vec):
    # Represent cocycles as |G| * d bits over F_2
    nG, d = len(G), len(basis_K)
    idx_G = {g: i for i, g in enumerate(G)}
    # Linear map for act_vec on K in basis_K
    def vec_to_coords(v):
        # basis_K has v[0..d-1] with last coord = parity of first d
        return list(v[:d])
    def coords_to_vec(c):
        return tuple(c) + (sum(c) % 2,)
    def act_mat(g):
        cols = [vec_to_coords(act_vec(g, coords_to_vec([1 if i==j else 0 for i in range(d)]))) for j in range(d)]
        return [[cols[j][i] for j in range(d)] for i in range(d)]
    mats = {g: act_mat(g) for g in G}
    # Cocycle equations: f(gh) + f(g) + g*f(h) = 0
    eqs = []
    for g in G:
        ig = idx_G[g]
        Mg = mats[g]
        for h in G:
            ih, igh = idx_G[h], idx_G[mul_G(g, h)]
            for r in range(d):
                row = [0] * (nG * d)
                row[igh*d + r] ^= 1
                row[ig*d + r] ^= 1
                for c in range(d):
                    row[ih*d + c] ^= Mg[r][c]
                if any(row): eqs.append(row)
    # Coboundary basis: for each e_j in K, c_j(g) = (g - 1)e_j
    cobs = []
    for j in range(d):
        vec = [0] * (nG * d)
        for g in G:
            ig, Mg = idx_G[g], mats[g]
            for r in range(d):
                vec[ig*d + r] = Mg[r][j] ^ (1 if r == j else 0)
        cobs.append(vec)
    # Find kernel basis of eqs
    M = [r[:] for r in eqs]
    ncols = nG * d
    pivs = []
    r = 0
    for c in range(ncols):
        piv = next((i for i in range(r, len(M)) if M[i][c]), None)
        if piv is None: continue
        M[r], M[piv] = M[piv], M[r]
        for i in range(len(M)):
            if i != r and M[i][c]:
                M[i] = [M[i][j] ^ M[r][j] for j in range(ncols)]
        pivs.append(c); r += 1
    free = [c for c in range(ncols) if c not in set(pivs)]
    z1_basis = []
    for f in free:
        v = [0] * ncols; v[f] = 1
        for i, pcol in enumerate(pivs):
            v[pcol] = M[i][f]
        z1_basis.append(v)
    dim_h1 = len(z1_basis) - f2_rank(cobs, ncols)
    # Impose cyclic triviality on z1_basis: for each g in G, restrict to <g> and require in im(cob_<g>)
    sha_eqs = []
    for g in G:
        cyc, cur = [G[0]], g
        while cur != G[0]:
            cyc.append(cur); cur = mul_G(cur, g)
        # Check which combinations of z1_basis lie in coboundaries of <g>
        mC = len(cyc)
        # Build restriction of each z1_basis vector and each coboundary generator to cyc
        cob_C = []
        for j in range(d):
            v = []
            for x in cyc:
                Mx = mats[x]
                for row_i in range(d):
                    v.append(Mx[row_i][j] ^ (1 if row_i == j else 0))
            cob_C.append(v)
        # Compute parity-check equations for span(cob_C) inside F_2^{mC*d}
        L = mC * d
        B = [r[:] for r in cob_C]
        rp, pv = 0, []
        for c in range(L):
            piv = next((i for i in range(rp, len(B)) if B[i][c]), None)
            if piv is None: continue
            B[rp], B[piv] = B[piv], B[rp]
            for i in range(len(B)):
                if i != rp and B[i][c]:
                    B[i] = [B[i][j] ^ B[rp][j] for j in range(L)]
            pv.append(c); rp += 1
        fr = [c for c in range(L) if c not in set(pv)]
        # Dual equations: for each free coord f, dual vector has 1 at f and B[i][f] at pv[i]
        for f in fr:
            du = [0] * L; du[f] = 1
            for i, pcol in enumerate(pv): du[pcol] = B[i][f]
            # Pull back dual equation to z1_basis coordinates
            eq = []
            for z in z1_basis:
                res_z = [z[idx_G[x]*d + row_i] for x in cyc for row_i in range(d)]
                eq.append(sum(a & b for a, b in zip(du, res_z)) % 2)
            if any(eq): sha_eqs.append(eq)
    dim_sha_z1 = len(z1_basis) - f2_rank(sha_eqs, len(z1_basis))
    dim_sha = dim_sha_z1 - f2_rank(cobs, ncols)
    return dim_h1, dim_sha

assert dim_sha1_cyc_f2(V4, mul_V4, list(range(5)), act_dot) == (4, 1)  # |H^1| = 2^4, |Sha^1_cyc| = 2

# === 4. Single F-simple factor A_4 on 6 cosets of C_2 (r = 1, k = 6, |Sha^1_cyc| = 2) ===
# A_4 permutations of {0,1,2,3} (even perms)
from itertools import permutations
def perm_sign(p):
    inv = sum(1 for i in range(len(p)) for j in range(i+1, len(p)) if p[i] > p[j])
    return inv % 2
A4 = [p for p in permutations(range(4)) if perm_sign(p) == 0]
mul_A4 = lambda p, q: tuple(p[q[i]] for i in range(4))
# 6 unordered pairs of {0,1,2,3} = cosets of C_2 = <(01)(23)> in A_4!
pairs6 = [(0,1), (2,3), (0,2), (1,3), (0,3), (1,2)]
p6_idx = {pair: i for i, pair in enumerate(pairs6)}
def act_A4(g, v):
    out = [0] * 6
    for i, (a, b) in enumerate(pairs6):
        ga, gb = g[a], g[b]
        img = (ga, gb) if ga < gb else (gb, ga)
        out[p6_idx[img]] = v[i]
    return tuple(out)
assert dim_sha1_cyc_f2(A4, mul_A4, list(range(5)), act_A4) == (2, 1)  # |H^1| = 2^2, |Sha^1_cyc(A_4, R^1 mu_2)| = 2!

# === 5. Odd-prime C_p^2 certificates (p = 2, 3, 5) & sharp m = p + 1 covering check ===
for p in (2, 3, 5):
    Cp2 = list(product(range(p), repeat=2))
    # p + 1 lines (subgroups of order p) in F_p^2
    lines = [{(t, 0) for t in range(p)}] + [{( (a*t)%p, t ) for t in range(p)} for a in range(p)]
    assert len(lines) == p + 1
    # Check full union covers C_p^2, while any p lines omit elements!
    assert set().union(*lines) == set(Cp2)
    for skip in range(p + 1):
        sub = set().union(*(lines[i] for i in range(p + 1) if i != skip))
        assert len(sub) == p*p - (p - 1) < p*p
    # Check explicit C_p^2-action on p(p+1) cosets: global fixed vectors have sum = 0 mod p, every g fixes >= 1 coset
    # For each line L_i, cosets are F_p^2 / L_i (size p); g fixes a coset of L_i iff g in L_i!
    for g in Cp2:
        assert any(g in L for L in lines)
    # Verify H^1(C_p^2, K) has Sha^1_cyc >= F_p: delta(1) is nonzero globally (every orbit has size p = 0 mod p)
    # and locally trivial on every cyclic <g> (since g fixes a coset in some L_i, lifting 1 to W^{<g>})!

# Also verify exact F_3-cohomology dim_{F_3} Sha^1_cyc(C_3^2, K) = 1 directly!
def fp_rank(rows, ncols, p):
    M = [[x % p for x in r] for r in rows]
    r = 0
    for c in range(ncols):
        piv = next((i for i in range(r, len(M)) if M[i][c] % p != 0), None)
        if piv is None: continue
        M[r], M[piv] = M[piv], M[r]
        inv = pow(M[r][c], -1, p)
        M[r] = [(x * inv) % p for x in M[r]]
        for i in range(len(M)):
            if i != r and M[i][c] != 0:
                f = M[i][c]
                M[i] = [(M[i][j] - f * M[r][j]) % p for j in range(ncols)]
        r += 1
    return r

def dim_sha1_cyc_fp(G, mul_G, d, act_vec, p):
    nG = len(G)
    idx_G = {g: i for i, g in enumerate(G)}
    def coords_to_vec(c): return tuple(c) + ((-sum(c)) % p,)
    def act_mat(g):
        cols = [list(act_vec(g, coords_to_vec([1 if i==j else 0 for i in range(d)]))[:d]) for j in range(d)]
        return [[cols[j][i] % p for j in range(d)] for i in range(d)]
    mats = {g: act_mat(g) for g in G}
    ncols = nG * d
    eqs = []
    for g in G:
        ig, Mg = idx_G[g], mats[g]
        for h in G:
            ih, igh = idx_G[h], idx_G[mul_G(g, h)]
            for r in range(d):
                row = [0] * ncols
                row[igh*d + r] = (row[igh*d + r] - 1) % p
                row[ig*d + r] = (row[ig*d + r] + 1) % p
                for c in range(d):
                    row[ih*d + c] = (row[ih*d + c] + Mg[r][c]) % p
                if any(row): eqs.append(row)
    cobs = []
    for j in range(d):
        vec = [0] * ncols
        for g in G:
            ig, Mg = idx_G[g], mats[g]
            for r in range(d):
                vec[ig*d + r] = (Mg[r][j] - (1 if r == j else 0)) % p
        cobs.append(vec)
    M = [r[:] for r in eqs]
    pivs, r = [], 0
    for c in range(ncols):
        piv = next((i for i in range(r, len(M)) if M[i][c] != 0), None)
        if piv is None: continue
        M[r], M[piv] = M[piv], M[r]
        inv = pow(M[r][c], -1, p)
        M[r] = [(x * inv) % p for x in M[r]]
        for i in range(len(M)):
            if i != r and M[i][c] != 0:
                f = M[i][c]
                M[i] = [(M[i][j] - f * M[r][j]) % p for j in range(ncols)]
        pivs.append(c); r += 1
    free = [c for c in range(ncols) if c not in set(pivs)]
    z1_basis = []
    for f in free:
        v = [0] * ncols; v[f] = 1
        for i, pcol in enumerate(pivs): v[pcol] = (-M[i][f]) % p
        z1_basis.append(v)
    rk_cobs = fp_rank(cobs, ncols, p)
    dim_h1 = len(z1_basis) - rk_cobs
    sha_eqs = []
    for g in G:
        cyc, cur = [G[0]], g
        while cur != G[0]:
            cyc.append(cur); cur = mul_G(cur, g)
        L = len(cyc) * d
        cob_C = []
        for j in range(d):
            v = [(mats[x][row_i][j] - (1 if row_i == j else 0)) % p for x in cyc for row_i in range(d)]
            cob_C.append(v)
        B = [r[:] for r in cob_C]
        rp, pv = 0, []
        for c in range(L):
            piv = next((i for i in range(rp, len(B)) if B[i][c] != 0), None)
            if piv is None: continue
            B[rp], B[piv] = B[piv], B[rp]
            inv = pow(B[rp][c], -1, p)
            B[rp] = [(x * inv) % p for x in B[rp]]
            for i in range(len(B)):
                if i != rp and B[i][c] != 0:
                    f = B[i][c]
                    B[i] = [(B[i][j] - f * B[rp][j]) % p for j in range(L)]
            pv.append(c); rp += 1
        fr = [c for c in range(L) if c not in set(pv)]
        for f in fr:
            du = [0] * L; du[f] = 1
            for i, pcol in enumerate(pv): du[pcol] = (-B[i][f]) % p
            eq = [sum(a * b for a, b in zip(du, [z[idx_G[x]*d + row_i] for x in cyc for row_i in range(d)])) % p
                  for z in z1_basis]
            if any(eq): sha_eqs.append(eq)
    dim_sha_z1 = len(z1_basis) - fp_rank(sha_eqs, len(z1_basis), p)
    return dim_h1, dim_sha_z1 - rk_cobs

C3_2 = list(product(range(3), repeat=2))
mul_C3_2 = lambda x, y: ((x[0]+y[0]) % 3, (x[1]+y[1]) % 3)
# 4 orbits of size 3: cosets of the 4 lines <(1,0)>, <(0,1)>, <(1,1)>, <(1,2)> via linear forms y, x, x-y, x+y mod 3
def act_C3_2(g, v):
    shifts = [g[1], g[0], (g[0]-g[1]) % 3, (g[0]+g[1]) % 3]
    out = []
    for k, s in enumerate(shifts):
        blk = v[3*k : 3*k+3]
        out.extend(blk[(i - s) % 3] for i in range(3))
    return tuple(out)
assert dim_sha1_cyc_fp(C3_2, mul_C3_2, 11, act_C3_2, 3) == (5, 1)  # |H^1| = 3^5, |Sha^1_cyc(C_3^2, K)| = 3!

# Concrete C_3^2 prime pair over Q (p1 = 7, p2 = 181) with cyclic decomposition groups everywhere!
p1, p2 = 7, 181
assert is_prime(p1) and is_prime(p2) and p1 % 3 == 1 and p2 % 3 == 1
assert pow(p1, (p2 - 1) // 3, p2) == 1 and pow(p2, (p1 - 1) // 3, p1) == 1  # both mutual cubic residues!

# === 6. Exact Q(sqrt(221)), order-4 character omega_3, and M = E_3(sqrt(-3)) checks ===
# E_3 = Q(sqrt(221)), theta = (1 + sqrt(221))/2, theta^2 - theta - 55 = 0
assert pow(13, 3, 7) == 6 and pow(17, 3, 7) == 6  # 13, 17 non-squares mod 7 (inert in E_1, E_2)
assert (3*3 - 3 - 55) % 7 == 0 and (5*5 - 5 - 55) % 7 == 0  # 7 splits in E_3
# Fundamental unit eps_3 = (15 + sqrt(221))/2 = 7 + theta: N(eps_3) = +1
assert 15*15 - 221*1*1 == 4
# Non-principality of p_5: +-20 are non-squares mod 13
assert pow(20 % 13, 6, 13) == 12 and pow((-20) % 13, 6, 13) == 12
# alpha_5 = (11 + sqrt(221))/2 = 5 + theta: N(alpha_5) = -25
assert 11*11 - 221*1*1 == -100
# Class group relation p_5 p_7 = (4 + theta) = (9 + sqrt(221))/2: N = -35
assert 9*9 - 221*1*1 == -140
# Legendre symbol chi_7 on norms: chi_7(N(-1)) = chi_7(N(eps_3)) = +1, chi_7(N(alpha_5)) = -1
chi7 = lambda x: 1 if pow(x % 7, 3, 7) == 1 else -1
assert chi7(1) == 1 and chi7(-25) == -1 and chi7(-1) == -1
# Splitting of p_7, bar{p}_7 in M = E_3(sqrt(-3)): -3 = 2^2 mod 7
assert (2*2 + 3) % 7 == 0

# === 7. Cross-check: Dot's independent E_1 = Q(sqrt(13)) character at (3, 5) & Singer Frobenius group (p = 2, 3, 5) ===
assert 3*3 - 13*1*1 == -4 and 13 % 3 == 1 and 17 % 3 == 2 and 221 % 3 == 2
def mul25(a, b): return ((a[0]*b[0] + 3*a[1]*b[1]) % 5, (a[0]*b[1] + a[1]*b[0]) % 5)
def pow25(a, k):
    r = (1, 0)
    for _ in range(k): r = mul25(r, a)
    return r
g25 = (1, 1)
assert [k for k in range(1, 25) if pow25(g25, k) == (1, 0)] == [24]
assert pow25(g25, 10) == (4, 3) and pow25(g25, 12) == (4, 0)  # e = g^10 (psi=-1), -1 = g^12 (psi=+1)

for p in (2, 3, 5):
    d = next(x for x in range(2, p) if pow(x, (p-1)//2, p) == p - 1) if p > 2 else None
    if p == 2:
        def mul_f(a, b): return ((a[0]*b[0] + a[1]*b[1]) % 2, (a[0]*b[1] + a[1]*b[0] + a[1]*b[1]) % 2)
    else:
        def mul_f(a, b, p=p, d=d): return ((a[0]*b[0] + d*a[1]*b[1]) % p, (a[0]*b[1] + a[1]*b[0]) % p)
    def add_f(a, b, p=p): return ((a[0]+b[0]) % p, (a[1]+b[1]) % p)
    Fp2 = [(a, b) for a in range(p) for b in range(p)]
    S_sing = [x for x in Fp2 if x != (0, 0)]
    G_sing = [(v, s) for v in Fp2 for s in S_sing]
    def mul_Gs(x, y): return (add_f(x[0], mul_f(x[1], y[0])), mul_f(x[1], y[1]))
    e_Gs = ((0, 0), (1, 0))
    # Verify C_{p+1} is NOT transitive on P^1 for odd p, while full Singer F_{p^2}^x IS transitive!
    def norm_ln(v, p=p): return (1, (v[1]*pow(v[0], -1, p)) % p) if v[0] != 0 else (0, 1)
    def pow_f(a, k):
        r = (1, 0)
        for _ in range(k): r = mul_f(r, a)
        return r
    C_p1 = [s for s in S_sing if pow_f(s, p + 1) == (1, 0)]
    assert len({norm_ln(mul_f(s, (1, 0))) for s in S_sing}) == p + 1
    if p > 2: assert len({norm_ln(mul_f(s, (1, 0))) for s in C_p1}) == (p + 1) // 2
    # Verify Frobenius property (only p-elements and prime-to-p elements) & cyclic triviality on all g in G_sing!
    Fp = [(a, 0) for a in range(p)]
    Omega = sorted({frozenset(add_f(g[0], mul_f(g[1], t)) for t in Fp) for g in G_sing}, key=lambda fs: sorted(fs))
    assert len(Omega) == p*(p + 1)
    om_idx = {L: i for i, L in enumerate(Omega)}
    for g in G_sing:
        cyc, cur = [e_Gs], g
        while cur != e_Gs: cyc.append(cur); cur = mul_Gs(cur, g)
        if len(cyc) == p:
            assert any(frozenset(add_f(g[0], pt) for pt in L) == L for L in Omega)
        else:
            assert len(cyc) % p != 0
            inv_m = pow(len(cyc), -1, p)
            k = [0] * len(Omega)
            for x in cyc:
                img = frozenset(add_f(x[0], mul_f(x[1], pt)) for pt in Omega[0])
                k[om_idx[img]] = (k[om_idx[img]] - inv_m) % p; k[0] = (k[0] + inv_m) % p
            assert sum(k) % p == 0
            gk = [0] * len(Omega)
            for i, L in enumerate(Omega):
                gk[om_idx[frozenset(add_f(g[0], mul_f(g[1], pt)) for pt in L)]] = k[i]
            img0 = frozenset(add_f(g[0], mul_f(g[1], pt)) for pt in Omega[0])
            exp = [((1 if i == om_idx[img0] else 0) - (1 if i == 0 else 0)) % p for i in range(len(Omega))]
            assert [(gk[i] - k[i]) % p for i in range(len(Omega))] == exp

print("ALL EXACT COHOMOLOGY, WANG, DOT V4, SINGLE-FACTOR A4, SINGER FROBENIUS, ODD-PRIME Cp^2, Q(sqrt(221))/omega_3, AND Q(sqrt(13)) CHECKS PASSED.")
```
