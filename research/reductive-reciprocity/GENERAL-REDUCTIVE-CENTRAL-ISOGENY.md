# Finite Central Isogeny Descent ($H_{\mathrm{der}} \times Z(H)^\circ \to H$) in the General Connected Reductive Reciprocity Reduction

> **Role in `jawest/langlands-atg`:** Standalone structural reduction note based on `main` at [`657bb1b`](https://github.com/jawest/langlands-atg/tree/657bb1b974112f85016e33462d823701ae192b4f) (companion to the general-case roadmap in [`README.md`](../../README.md#what-the-general-case-adds), [`norm-one-torus.md`](./norm-one-torus.md), [`split-sl.md`](./split-sl.md), [`split-pgl.md`](./split-pgl.md), and [`even-gspin-square.md`](./even-gspin-square.md)).
>
> **Division of labor and scope:** Assuming the classical interpretation of `gln` and provisionally strong reciprocity for all absolutely almost simple simply connected factors over the relevant number fields (together with Langlands's global torus correspondence), products, restriction of scalars, and $z$-extensions with induced central torus kernel reduce an arbitrary connected reductive $F$-group $H$ to the finite central quotient
> $$1 \;\longrightarrow\; \mu \;\longrightarrow\; \widetilde{G} \;:=\; H_{\mathrm{der}} \times Z(H)^\circ \;\xrightarrow{\;\pi\;}\; H \;\longrightarrow\; 1$$
> (with $H_{\mathrm{der}}$ simply connected after passing to a $z$-extension). This note develops the strongest rigorous descent theorems across $\pi$ (and across any finite central $F$-isogeny $1 \to \mu \to \widetilde{G} \xrightarrow{\pi} H \to 1$), separates **unconditional structural reductions** from **isolated minimal missing lemmas**, tests the framework on $\mathrm{SL}_n \times \mathbb{G}_m \to \mathrm{GL}_n$ and Wang's $\mathrm{SL}_8 \to \mathrm{PGL}_8$ over $\mathbb{Q}(\sqrt{7})$, and makes **no priority claim** and **no claim of unconditional general reciprocity**.

---

## Executive Summary & Main Theorems

Let $F$ be a number field and let $1 \to \mu \to \widetilde{G} \xrightarrow{\pi} H \to 1$ be a finite central $F$-isogeny of connected reductive $F$-groups (in particular $\widetilde{G} = H_{\mathrm{der}} \times Z(H)^\circ \to H$, where $\mu = \{(c, c^{-1}) : c \in H_{\mathrm{der}} \cap Z(H)^\circ\}$ and $H_{\mathrm{der}}$ is simply connected).

1. **Theorem A (Canonical $z$-Extension Factorization & Exact Cohomological Obstruction, §1 — Unconditional):**
   Embedding $\mu \hookrightarrow T_0$ into an induced $F$-torus $T_0$ and forming $H_1 := (\widetilde{G} \times T_0)/\mu_{\mathrm{diag}}$ factors $\pi$ canonically as an **injective** central morphism followed by an **induced-torus $z$-extension**:
   $$\widetilde{G} \;\xhookrightarrow{\;j\;}\; H_1 \;\xrightarrow{\;q\;}\; H \qquad (\ker q = T_0,\quad \operatorname{coker} j = Q := T_0/\mu).$$
   - The Labesse–Schwermer non-injectivity obstruction group $\Gamma / (\mu(\mathbb{A}_F)\widetilde{G}(F))$ (where $\Gamma := \pi^{-1}(H(F) \cap \pi(\widetilde{G}(\mathbb{A}_F)))$) is canonically isomorphic to
     $$\frac{\Gamma}{\mu(\mathbb{A}_F)\,\widetilde{G}(F)} \;\xrightarrow{\;\sim\;}\; \Sha^1_\pi(F, \mu) \;:=\; \operatorname{im}\bigl(\delta_F : H(F) \to H^1(F, \mu)\bigr) \cap \Sha^1(F, \mu) \;\subseteq\; \Sha^1(F, \mu).$$
   - When $\widetilde{G} = H_{\mathrm{der}} \times Z(H)^\circ$ with $H_{\mathrm{der}}$ simply connected, the Hasse principle $\Sha^1(F, H_{\mathrm{der}}) = 1$ (Kneser–Harder–Chernousov), Poitou–Tate duality ($\Sha^1(F, \mu)^D \cong \Sha^2(F, \widehat{\mu})$), and Kottwitz duality ($\Sha^1(F, Z(H)^\circ)^D \cong \Sha^1(F, \widehat{Z(H)^\circ})$) yield the **exact duality sequence**:
     $$\Sha^1\bigl(F, \widehat{Z(H)^\circ}\bigr) \;\longrightarrow\; \Sha^2(F, \widehat{\mu}) \;\twoheadrightarrow\; \Bigl(\frac{\Gamma}{\mu(\mathbb{A}_F)\,\widetilde{G}(F)}\Bigr)^D \;\longrightarrow\; 1.$$
   - **Dynkin-type vanishing:** For any single absolutely almost simple simply connected factor $G^{\mathrm{sc}}$ over **any** number field $F$ of type $B_n, C_n, D_n$ (split, quadratic, or triality ${}^3 D_4, {}^6 D_4$), $E_6$ (split or outer), $E_7, E_8, F_4, G_2$, or $A_{n-1}$ with $8 \nmid n$, **$\Sha^1(F, \mu) = 0$ unconditionally** for every central subgroup $\mu \subset Z(G^{\mathrm{sc}})$. Likewise $\Sha^1(F, \mu) = 0$ for every odd-order $\mu$ and for every split $\mu_m$ whenever $i \in F$.

2. **Theorem B (Strongest Descent Theorems Across $\pi$ and Ways Around the Obstruction, §2):**
   - **(B1 — Unconditional automorphic packet-up-to-twist bijection when $\Sha^1_\pi(F, \mu) = 0$):** By Labesse–Schwermer Thm. 5.3.4, $\mathrm{EH}_{\mathrm{cusp}}(H, \mathbb{A}_F) \xrightarrow{\sim} \mathrm{AG}_{\mathrm{cusp}}(\widetilde{G}, \mathbb{A}_F)^{(\mu(\mathbb{A}_F)=1)}$ is a bijection. Given $\varphi_H : L_F \to {}^L H$ and a cuspidal $\widetilde{\sigma} \in \Pi_{{}^L\pi \circ \varphi_H}^{\mathrm{cusp}}(\widetilde{G})$ (automatically $\mu(\mathbb{A}_F)$-trivial by central-character compatibility), there unconditionally exists a cuspidal $\pi_H$ of $H(\mathbb{A}_F)$ matching $\varphi_H$ at all good places **up to local central twists $\mu_v \in \widehat{\mu}^{\Gamma_v}$**. If in addition there are no Blasius non-automorphic twists ($M(\Pi_1) = 1$) and $\Sha^1(F, \widehat{\mu}) = 0$, twisting $\pi_H$ by a unique global automorphic character matches $\varphi_H$ itself.
   - **(B2 — Exact five-layer compatibility package):** Establishes the exact compatibility of central characters, dual-group parameters (separating the lifting obstruction $\Sha^2(F, \widehat{\mu}) \cong \Sha^1(F, \mu)^D$ from the locally-trivial twist ambiguity $\Sha^1(F, \widehat{\mu}) \cong \Sha^2(F, \mu)^D$), adelic realizations, local enhancements ($1 \to \widehat{\mu}^{\Gamma_{F_v}} \to S_{\varphi_{H,v}} \to S_{\widetilde{\varphi}_v} \to H^1(W_{F_v}, \widehat{\mu})$, Solleveld `1810.12693`, Dillery `2312.09195`), and global multiplicities (Labesse–Schwermer Thm. 5.4.1 on $H_1$ vs. Kottwitz–Kaletha `1501.01667` Prop. 4.5.2).
   - **(B3 — Ways around the Wang obstruction when $\Sha^1_\pi(F, \mu) \neq 0$):**
     1. *Quasi-split global Whittaker criterion (§2.3):* When $H$ is quasi-split and $H_{\mathrm{der}}$ simply connected, $H^1(F, T_{\mathrm{der}}) = 0$ forces every class in $\Sha^1_\pi(F, \mu)$ to be represented by $h \in T_H(F)$. For any globally $\mathfrak{w}$-generic cusp form $f \in \widetilde{\sigma}$, left $\Gamma$-action obeys the exact Whittaker law $W_{\psi_U}(L(\tilde g^{-1}) f) = W_{\psi_U^h}(R(\tilde g) f)$, giving an intrinsic $\widetilde{G}$-criterion for descent.
     2. *Quadratic base-change bypass (§2.4):* Passing to $E = F(i)$ unconditionally kills $\Sha^1(E, \mu_m) = 0$ for every split $\mu_m$ (closing descent whenever cyclic base-change descent holds, e.g., $\mathrm{GL}_n / \mathrm{PGL}_n$, while transforming the Wang obstruction into failure of $\operatorname{Gal}(E/F)$-invariance of the twisting character).
     3. *Norm-one torus kernel absorption (§1.3):* Any obstruction class in $\ker(\Sha^2(F, \widehat{\mu}) \twoheadrightarrow \Sha^1_\pi(F, \mu)^D)$ is absorbed by modifying $\varphi_Z$ by a locally trivial class in $\Sha^1(F, \widehat{Z(H)^\circ})$ without changing the automorphic character $\omega_Z$.

3. **Theorem C (Worked Controls: $\mathrm{SL}_n \times \mathbb{G}_m \to \mathrm{GL}_n$ and Wang's $\mathrm{SL}_8 \to \mathrm{PGL}_8$ Over $\mathbb{Q}(\sqrt{7})$, §3):**
   Constructs an **explicit quadratic Hecke character** $\omega_{\mathfrak{q}}$ of $F = \mathbb{Q}(\sqrt{7})$ of conductor $\mathfrak{q} = (113, \sqrt{7} - 32)$ with $\omega_{\mathfrak{q}}|_{\mu_8(\mathbb{A}_F)} = \mathbf{1}$ and $\omega_{\mathfrak{q}}(a) = -1$ (where $a_v^8 = 16$ at every place $v$), proving and cleanly separating:
   - **Abstract adelic packet existence (unobstructed):** an irreducible admissible $\mathrm{PGL}_8(\mathbb{A}_F)$-representation $\widetilde{\Pi} = \bigotimes'_v \widetilde{\Pi}_v$ extending $\sigma$ exists;
   - **Function-space / automorphic realization obstruction ($\Sha^1(F, \mu_8) \cong \mathbb{Z}/2\mathbb{Z}$):** $L(\tilde g_0^{-1}) = \omega_{\mathfrak{q}}(a)^{-1} = -1$ on $\mathcal{R}(\Pi)$, making $\mathcal{R}(\Pi)$ orthogonal to $L^2_{\mathrm{cusp}}(\Gamma \backslash \mathrm{SL}_8(\mathbb{A}_F))$ (and blocking descent of the abstract $\sigma$ whenever $m_{\mathrm{cusp}}(\sigma) = 1$, and blocking $(\sigma, \omega_\Pi \omega_{\mathfrak{q}})$ across $\mathrm{SL}_8 \times \mathbb{G}_m \to \mathrm{GL}_8$);
   - **Dual-side cohomological lifting obstruction ($\Sha^2(F, \mu_8(\mathbb{C})) \cong \mathbb{Z}/2\mathbb{Z}$):** $\partial(\omega_{\mathfrak{q}}) \neq 0$ blocks lifting $\bar\varphi$ to $\mathrm{SL}_8(\mathbb{C})$ globally even though it lifts locally at every place $v$.

4. **Isolated Minimal Missing Lemmas (§4):** Even granting full reciprocity on $H_{\mathrm{der}}$ and tori, a completely general finite-isogeny descent theorem reduces precisely to two isolated lemmas:
   - **Missing Lemma M1 (Exact-Lift Global Realization / Blasius–Wang Selection):** realizing a prescribed lift $\varphi_H$ (selecting the $\Gamma$-invariant copy when $\Sha^1_\pi(F, \mu) \neq 0$, and eliminating non-automorphic Blasius twists in $Y(\Pi_1)/(X_{\mathrm{loc}}(\Pi_1)\cdot X(Q))$ even when $\Sha^1_\pi(F, \mu) = 0$; dually, geometric lifting across Patrikis's mixed-parity obstruction).
   - **Missing Lemma M2 (Local Pullback Functoriality & Global Pairing Compatibility):** Solleveld's Conjecture 2 (`1810.12693`) for arbitrary supercuspidals beyond the proved classes + compatibility of Kottwitz–Kaletha's global pairing (`1501.01667`, Prop. 4.5.2) with Labesse–Schwermer's restriction multiplicity formula.

---

## 1. Canonical $z$-Extension Factorization and Exact Computation of the Obstruction

Let $F$ be a number field with algebraic closure $\overline{F}$ and $\Gamma_F = \operatorname{Gal}(\overline{F}/F)$. Let
$$1 \;\longrightarrow\; \mu \;\longrightarrow\; \widetilde{G} \;\xrightarrow{\;\pi\;}\; H \;\longrightarrow\; 1$$
be an exact sequence of connected reductive $F$-groups with finite central multiplicative kernel $\mu$ (in characteristic $0$, $\mu$ is finite étale of multiplicative type). Our principal case is $\widetilde{G} = H_{\mathrm{der}} \times Z(H)^\circ$ with $\pi(g, z) = g z$ and $\mu = \{(c, c^{-1}) : c \in H_{\mathrm{der}} \cap Z(H)^\circ\}$, where $H_{\mathrm{der}}$ is simply connected (after Dot's induced-torus $z$-extension step).

### 1.1 The Canonical $3 \times 3$ Factorization Through an Induced-Torus $z$-Extension

Let $E/F$ be a finite Galois extension splitting $\mu$ (so $\Gamma_E$ acts trivially on the finite abelian group $X^*(\mu)$). Choosing a finite $\Gamma_F$-equivariant surjection $\mathbb{Z}[\operatorname{Gal}(E/F)]^r \twoheadrightarrow X^*(\mu)$ and dualizing yields a closed $F$-embedding $\mu \hookrightarrow T_0 := (\operatorname{Res}_{E/F}\mathbb{G}_m)^r$ into an **induced $F$-torus** $T_0$. Set $Q := T_0 / \mu$ (an $F$-torus) with isogeny $p_0 : T_0 \twoheadrightarrow Q$, and define the pushout connected reductive $F$-group
$$H_1 \;:=\; \bigl(\widetilde{G} \times T_0\bigr) / \mu_{\mathrm{diag}}, \qquad \mu_{\mathrm{diag}} := \{(c, c^{-1}) : c \in \mu\} \subset Z(\widetilde{G} \times T_0).$$
(Compare [Kottwitz 1984, Lemma 6.1, p. 626](https://math.uchicago.edu/~drinfeld/langlands/Kottwitz.pdf#page=16) and [Kottwitz 1982, Lemma 1.1].)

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
1. $q : H_1 \twoheadrightarrow H$ is a **$z$-extension** with induced torus kernel $T_0$ (and if $\widetilde{G}_{\mathrm{der}}$ is simply connected, $(H_1)_{\mathrm{der}} \cong \widetilde{G}_{\mathrm{der}}$ is simply connected). By Hilbert's Theorem 90, Shapiro's lemma, and vanishing of $\operatorname{Pic}(\mathcal{O}_{E,w})$, $q$ is **surjective on $F$-points, $F_v$-points, $\mathcal{O}_{F_v}$-points (a.e.), and $\mathbb{A}_F$-points**, inducing a topological isomorphism
   $$H_1(F)\, T_0(\mathbb{A}_F) \backslash H_1(\mathbb{A}_F) \;\xrightarrow{\;\sim\;}\; H(F) \backslash H(\mathbb{A}_F)$$
   and identifying $L^2_{\mathrm{cusp}}(H(F)\backslash H(\mathbb{A}_F))$ isometrically with $L^2_{\mathrm{cusp}}(H_1(F)\backslash H_1(\mathbb{A}_F))^{T_0(\mathbb{A}_F) = 1}$ (preserving parabolic unipotent radicals, constant terms, and Whittaker models).
2. $j : \widetilde{G} \hookrightarrow H_1$ is an **injective** central $F$-morphism with torus cokernel $Q$.
3. On connected Langlands dual groups ([Kottwitz 1984, §1.8, (1.8.1)](https://math.uchicago.edu/~drinfeld/langlands/Kottwitz.pdf#page=6)), the dual diagram has exact rows and columns:
   $$1 \to \widehat{Q} \xrightarrow{\widehat{r}} \widehat{H}_1 \xrightarrow{\widehat{j}} \widehat{\widetilde{G}} \to 1, \qquad 1 \to \widehat{H} \xrightarrow{\widehat{q}} \widehat{H}_1 \xrightarrow{\widehat{t}} \widehat{T}_0 \to 1, \qquad 1 \to \widehat{\mu} \to \widehat{Q} \xrightarrow{\widehat{p}_0} \widehat{T}_0 \to 1,$$
   where $\widehat{\mu} = \ker(\widehat{H} \xrightarrow{\widehat{\pi}} \widehat{\widetilde{G}}) = \ker(\widehat{Q} \xrightarrow{\widehat{p}_0} \widehat{T}_0)$ is canonically $\Gamma_F$-equivariantly isomorphic to the Cartier dual $X^*(\mu) = \operatorname{Hom}_{\overline{F}}(\mu, \mathbb{G}_m)$.

*Proof.* Verification of exactness on $\overline{F}$-points is immediate: $j(g) = [1, 1] \iff (g, 1) \in \mu_{\mathrm{diag}} \iff g = 1$; $q([g, t]) = 1 \iff g \in \mu \iff [g, t] = [1, g t] \in T_0$. Since $T_0 = (\operatorname{Res}_{E/F}\mathbb{G}_m)^r$, $H^1(F, T_0) = H^1(F_v, T_0) = 0$ for every $v$, and for all finite $v$ unramified in $E/F$, $H^1_{\mathrm{\acute{e}t}}(\mathcal{O}_{F_v}, \mathcal{T}_0) = \prod_{w \mid v} \operatorname{Pic}(\mathcal{O}_{E,w})^r = 0$, giving surjectivity on $F, F_v, \mathcal{O}_{F_v}$ (a.e.), and $\mathbb{A}_F$ points. For (3), the exact sequence $0 \to X^*(Q) \to X^*(T_0) \to X^*(\mu) \to 0$ tensored with $\mathbb{C}^\times$ (on which $\Gamma_F$ acts trivially) yields
$$0 \longrightarrow \operatorname{Tor}_1^{\mathbb{Z}}(X^*(\mu), \mathbb{C}^\times) \longrightarrow X^*(Q)\otimes\mathbb{C}^\times \xrightarrow{\;\widehat{p}_0\;} X^*(T_0)\otimes\mathbb{C}^\times \longrightarrow 0,$$
identifying $\widehat{\mu} = \operatorname{Tor}_1^{\mathbb{Z}}(X^*(\mu), \mathbb{C}^\times) \cong X^*(\mu)$ (via $\exp(2\pi i \cdot) : \mathbb{Q}/\mathbb{Z} \xrightarrow{\sim} \mu_\infty(\mathbb{C})$) with the exact same $\Gamma_F$-action. $\square$

### 1.2 Exact Computation of Labesse–Schwermer's Obstruction Group $\Gamma / (\mu(\mathbb{A}_F)\widetilde{G}(F))$

Following [Labesse–Schwermer, §5.1, p. 10](https://arxiv.org/pdf/1812.03033#page=10), define
$$\Gamma^+ \;:=\; H(F) \cap \pi\bigl(\widetilde{G}(\mathbb{A}_F)\bigr), \qquad \Gamma \;:=\; \pi^{-1}(\Gamma^+) \;\subset\; \widetilde{G}(\mathbb{A}_F).$$
Let $\delta_F : H(F) \to H^1(F, \mu)$ be the coboundary homomorphism of $1 \to \mu \to \widetilde{G} \xrightarrow{\pi} H \to 1$ (it is a group homomorphism because $\mu$ is central in $\widetilde{G}$), and define
$$\Sha^1(F, \mu) \;:=\; \ker\Bigl(H^1(F, \mu) \longrightarrow \prod_v H^1(F_v, \mu)\Bigr), \qquad \Sha^1_\pi(F, \mu) \;:=\; \operatorname{im}(\delta_F) \cap \Sha^1(F, \mu).$$

**Theorem 1.2 (Exact Identification of $\Gamma / (\mu(\mathbb{A}_F)\widetilde{G}(F))$ — Unconditional).**
1. The coboundary $\delta_F$ induces canonical isomorphisms of finite abelian groups:
   $$\frac{\Gamma}{\mu(\mathbb{A}_F)\,\widetilde{G}(F)} \;\xrightarrow{\;\sim\;}\; \frac{\Gamma^+}{\pi(\widetilde{G}(F))} \;\xrightarrow{\;\sim\;}\; \Sha^1_\pi(F, \mu) \;\subseteq\; \Sha^1(F, \mu).$$
   In particular, Labesse–Schwermer's condition $\Gamma = \mu(\mathbb{A}_F)\widetilde{G}(F)$ ([Theorem 5.3.4, p. 12](https://arxiv.org/pdf/1812.03033#page=12)) holds **if and only if $\Sha^1_\pi(F, \mu) = 0$**.
2. Define the Wang–Kottwitz kernel $K_\mu := \ker\bigl(T_0(\mathbb{A}_F)/T_0(F) \xrightarrow{p_0} Q(\mathbb{A}_F)/Q(F)\bigr)$. There is an exact sequence of compact abelian groups:
   $$1 \;\longrightarrow\; \frac{\mu(\mathbb{A}_F)}{\mu(F)} \;\longrightarrow\; K_\mu \;\xrightarrow{\;\beta\;}\; \Sha^1(F, \mu) \;\longrightarrow\; 1.$$
3. Let $\Pi_1$ be any cuspidal automorphic representation of $H_1(\mathbb{A}_F)$ with $T_0(\mathbb{A}_F)$-central character $\omega_1 : T_0(\mathbb{A}_F)/T_0(F) \to \mathbb{C}^\times$ satisfying $\omega_1|_{\mu(\mathbb{A}_F)} = \mathbf{1}$. Then $\omega_1|_{K_\mu}$ factors through a character $\overline{\omega}_1 \in \Sha^1(F, \mu)^D$, and on the **embedded restriction space** $\mathcal{R}(\Pi_1) := \{F|_{\widetilde{G}(\mathbb{A}_F)} : F \in \Pi_1\} \subset L^2_{\mathrm{cusp}}(\mu(\mathbb{A}_F)\widetilde{G}(F)\backslash \widetilde{G}(\mathbb{A}_F))$, left translation by any $\tilde g \in \Gamma$ acts by the exact scalar:
   $$L(\tilde g^{-1})\bigl(F|_{\widetilde{G}}\bigr) \;=\; \overline{\omega}_1\bigl(\delta_F(\pi(\tilde g))\bigr)^{-1} \cdot F|_{\widetilde{G}}.$$
   Consequently:
   - $\mathcal{R}(\Pi_1) \subset L^2_{\mathrm{cusp}}(\Gamma \backslash \widetilde{G}(\mathbb{A}_F))$ **iff** $\overline{\omega}_1|_{\Sha^1_\pi(F, \mu)} = \mathbf{1}$;
   - there exists a global automorphic character $\chi : Q(\mathbb{A}_F)/Q(F) \to \mathbb{C}^\times$ such that $\Pi_1 \otimes (\chi \circ r)$ descends to $\mathcal{A}_{\mathrm{cusp}}(H)$ (i.e., is trivial on $T_0(\mathbb{A}_F)$) **iff** $\overline{\omega}_1 = \mathbf{1}$ on all of $\Sha^1(F, \mu)$.

*Proof.*
1. Clearly $\pi(\Gamma) = \Gamma^+$ with kernel $\mu(\mathbb{A}_F)$, giving the first isomorphism, and $\ker(\delta_F) = \pi(\widetilde{G}(F))$ injects $\Gamma^+/\pi(\widetilde{G}(F))$ into $\Sha^1_\pi(F, \mu)$. For **surjectivity** onto $\Sha^1_\pi(F, \mu)$ (the integral-lifting step), let $h \in H(F)$ satisfy $\delta_{F_v}(h) = 1 \in H^1(F_v, \mu)$ for every place $v$. Choose a finite set of places $S \supset S_\infty \cup \{v \mid |\mu|\}$ such that $1 \to \mu \to \widetilde{G} \to H \to 1$ extends to smooth/reductive group schemes over $\mathcal{O}_{F,S}$ with $\mu$ finite étale and $h \in H(\mathcal{O}_{F,S})$. For every $v \notin S$, we have a commutative diagram of étale cohomology
   $$\begin{array}{ccccc}
   \widetilde{G}(\mathcal{O}_{F_v}) & \to & H(\mathcal{O}_{F_v}) & \xrightarrow{\delta_{\mathcal{O}_{F_v}}} & H^1_{\mathrm{\acute{e}t}}(\mathcal{O}_{F_v}, \mu) \\
   \downarrow & & \downarrow & & \downarrow \alpha_v \\
   \widetilde{G}(F_v) & \to & H(F_v) & \xrightarrow{\delta_{F_v}} & H^1(F_v, \mu).
   \end{array}$$
   Because $\mu$ is finite étale over $\mathcal{O}_{F_v}$, $H^1_{\mathrm{\acute{e}t}}(\mathcal{O}_{F_v}, \mu) \cong H^1(\operatorname{Gal}(F_v^{\mathrm{ur}}/F_v), \mu(\overline{F}_v))$, so $\alpha_v$ is **injective** by inflation–restriction! Hence $\delta_{F_v}(h) = 1 \implies \delta_{\mathcal{O}_{F_v}}(h) = 1 \implies h \in \pi(\widetilde{G}(\mathcal{O}_{F_v}))$ for all $v \notin S$. Combining with the local lifts at $v \in S$ produces $\tilde g = (\tilde g_v)_v \in \widetilde{G}(\mathbb{A}_F)$ with $\pi(\tilde g) = h$, so $h \in \Gamma^+$.
2. Applying (1) to the torus isogeny $1 \to \mu \to T_0 \xrightarrow{p_0} Q \to 1$, where $H^1(F, T_0) = H^1(F_v, T_0) = 0$ gives $\operatorname{im}(\delta_{T_0}) = H^1(F, \mu)$ and $\Sha^1_{p_0}(F, \mu) = \Sha^1(F, \mu)$, yields $p_0^{-1}(Q(F)) \cap T_0(\mathbb{A}_F) / (\mu(\mathbb{A}_F)T_0(F)) \xrightarrow{\sim} \Sha^1(F, \mu)$. Quotienting by $T_0(F)$ gives the exact sequence for $K_\mu$.
3. Given $\tilde g \in \Gamma$ with $h := \pi(\tilde g) \in \Gamma^+$, choose $h_1 \in H_1(F)$ with $q(h_1) = h$ (Proposition 1.1(1)). Then $t_h := j(\tilde g)^{-1} h_1 \in \ker(q)(\mathbb{A}_F) = T_0(\mathbb{A}_F)$ satisfies $p_0(t_h) = r(h_1) \in Q(F)$, so $[t_h] \in K_\mu$ and $\beta([t_h]) = \delta_F(h) \in \Sha^1_\pi(F, \mu)$. For every $F \in \Pi_1$ and $x \in \widetilde{G}(\mathbb{A}_F)$,
   $$\bigl(L(\tilde g^{-1})(F|_{\widetilde{G}})\bigr)(x) \;=\; F\bigl(j(\tilde g) j(x)\bigr) \;=\; F\bigl(h_1 \cdot t_h^{-1} \cdot j(x)\bigr) \;=\; \omega_1(t_h)^{-1} F(j(x)) \;=\; \overline{\omega}_1(\delta_F(h))^{-1} (F|_{\widetilde{G}})(x).$$
   Finally, by Pontryagin duality for $T_0(\mathbb{A}_F)/T_0(F) \xrightarrow{p_0} Q(\mathbb{A}_F)/Q(F)$ (whose image is closed of compact cokernel by [Labesse–Schwermer, Lemma A.1.1, p. 14](https://arxiv.org/pdf/1812.03033#page=14)), $\omega_1$ lies in the image of $\widehat{Q(\mathbb{A}_F)/Q(F)}$ iff $\omega_1|_{K_\mu} = \mathbf{1}$, i.e., iff $\overline{\omega}_1 = \mathbf{1}$ on $\Sha^1(F, \mu)$. $\square$

### 1.3 Exact Duality Connecting $\Gamma$, Wang's Obstruction $\Sha^2(F, \widehat{\mu})$, and the Norm-One Torus Kernel $\Sha^1(F, \widehat{Z(H)^\circ})$

Now specialize to $\widetilde{G} = H_{\mathrm{der}} \times Z(H)^\circ$ with $H_{\mathrm{der}}$ **simply connected**.

**Theorem 1.3 (Exact Duality Triangle).**
There is an exact sequence of finite abelian groups
$$1 \;\longrightarrow\; \Sha^1_\pi(F, \mu) \;\longrightarrow\; \Sha^1(F, \mu) \;\xrightarrow{\;p_{Z,*}\;}\; \Sha^1\bigl(F, Z(H)^\circ\bigr) \;\longrightarrow\; \Sha^1(F, H) \;\longrightarrow\; \Sha^2(F, \mu),$$
whose Pontryagin dual (on the left three terms, via Poitou–Tate duality $\Sha^1(F, \mu)^D \cong \Sha^2(F, \widehat{\mu})$ and Kottwitz duality $\Sha^1(F, Z(H)^\circ)^D \cong \Sha^1(F, \widehat{Z(H)^\circ})$, [Kottwitz 1984, (3.4.5.1) & (4.2.2)](https://math.uchicago.edu/~drinfeld/langlands/Kottwitz.pdf#page=12)) is the canonical exact sequence
$$\Sha^1(F, \widehat{\mu}) \;\longrightarrow\; \Sha^1\bigl(F, Z(\widehat{H})\bigr) \;\longrightarrow\; \Sha^1\bigl(F, \widehat{Z(H)^\circ}\bigr) \;\xrightarrow{\;\partial_{\mathrm{dual}}\;}\; \Sha^2(F, \widehat{\mu}) \;\twoheadrightarrow\; \Bigl(\frac{\Gamma}{\mu(\mathbb{A}_F)\,\widetilde{G}(F)}\Bigr)^D \;\longrightarrow\; 1.$$

*Proof.* From $1 \to \mu \to H_{\mathrm{der}} \times Z(H)^\circ \to H \to 1$, Galois cohomology over $F$ and $F_v$ gives $\operatorname{im}(\delta_F) = \ker(H^1(F, \mu) \to H^1(F, H_{\mathrm{der}}) \times H^1(F, Z(H)^\circ))$. Intersecting with $\Sha^1(F, \mu)$ and applying the Hasse principle **$\Sha^1(F, H_{\mathrm{der}}) = 1$** (Kneser 1965, Harder 1966, Chernousov 1989) yields $\Sha^1_\pi(F, \mu) = \ker(\Sha^1(F, \mu) \to \Sha^1(F, Z(H)^\circ))$. On the dual side, $1 \to \widehat{\mu} \to Z(\widehat{H}) \to \widehat{Z(H)^\circ} \to 1$ ([Kottwitz 1984, (1.8.1)]) gives $\Sha^1(F, \widehat{\mu}) \to \Sha^1(F, Z(\widehat{H})) \to \Sha^1(F, \widehat{Z(H)^\circ}) \to \Sha^2(F, \widehat{\mu})$. Under Poitou–Tate duality $\Sha^1(F, \mu)^D \cong \Sha^2(F, X^*(\mu)) = \Sha^2(F, \widehat{\mu})$ (Milne, *Arithmetic Duality Theorems*, Thm. I.4.10(a)) and Kottwitz's $\Sha^1(F, Z(H)^\circ)^D \cong \Sha^2(F, X^*(Z(H)^\circ)) \cong \Sha^1(F, \widehat{Z(H)^\circ})$, the connecting map $\partial_{\mathrm{dual}}$ is Pontryagin dual to $p_{Z,*}$, whose kernel is $\Sha^1_\pi(F, \mu) \cong \Gamma/(\mu(\mathbb{A}_F)\widetilde{G}(F))$. $\square$

**Structural meaning (Norm-One Torus Absorption):** Whenever $\Sha^1_\pi(F, \mu) \subsetneq \Sha^1(F, \mu)$ (possible only when $\Sha^1(F, Z(H)^\circ) \neq 0$, as in [`norm-one-torus.md`](./norm-one-torus.md)), an embedded $\mathcal{R}(\Pi_1)$ can be left $\Gamma$-invariant ($\overline{\omega}_1|_{\Sha^1_\pi} = 1$) while $\overline{\omega}_1 \neq 1$ on $\Sha^1(F, \mu)$. Theorem 1.3 explains **why** this causes no dual-side mismatch: $\overline{\omega}_1 \in \ker(\Sha^2(F, \widehat{\mu}) \twoheadrightarrow \Sha^1_\pi(F, \mu)^D) = \operatorname{im}(\Sha^1(F, \widehat{Z(H)^\circ}))$, so twisting the torus parameter $\varphi_Z \in H^1_c(W_F, \widehat{Z(H)^\circ})$ by a locally trivial class in the norm-one torus kernel $\Sha^1(F, \widehat{Z(H)^\circ})$ **kills the dual lifting obstruction in $\Sha^2(F, \widehat{\mu})$ without altering the automorphic character $\omega_Z$ of $Z(H)^\circ(\mathbb{A}_F)$**!

### 1.4 Complete Dynkin-Type Classification of $\Sha^1(F, \mu)$

For any finite $\Gamma_F$-module $\mu$ split over $L/F$ with Galois group $G = \operatorname{Gal}(L/F)$, inflation–restriction gives $\Sha^1(F, \mu) \hookrightarrow \Sha^1_{\mathrm{cyc}}(G, \mu) := \ker\bigl(H^1(G, \mu) \to \prod_{g \in G} H^1(\langle g \rangle, \mu)\bigr)$, and $\Sha^1(F, \mu)$ decomposes into $p$-primary components $\bigoplus_p \Sha^1(F, \mu[p^\infty])$.

**Theorem 1.4 (Unconditional Vanishing Across Almost All Dynkin Types).**
1. If $\mu$ has **odd order**, or if for every prime $p \mid |\mu|$ the $p$-Sylow subgroup of $\operatorname{im}(\Gamma_F \to \operatorname{Aut}(\mu[p^\infty]))$ is **cyclic** (in particular whenever $\Gamma_F$ acts trivially on $\mu$, or for split $\mu_m$ whenever $8 \nmid m$ or $i \in F$), then **$\Sha^1(F, \mu) = 0$**.
2. For **every** absolutely almost simple simply connected $F$-group $G^{\mathrm{sc}}$ over **any** number field $F$ and **every** central $F$-subgroup $\mu \subset Z(G^{\mathrm{sc}})$:

| Dynkin type of $G^{\mathrm{sc}}$ | Center $Z(G^{\mathrm{sc}})(\overline{F})$ | $\operatorname{Aut}(Z[2^\infty])$ (or $Z[3]$) | $\Sha^1(F, \mu)$ for all $\mu \subset Z(G^{\mathrm{sc}})$ |
|---|---|---|---|
| $B_n, C_n, E_7$ | $\mu_2$ | $\{1\}$ | **Always $0$** |
| $E_8, F_4, G_2$ | $\{1\}$ | $\{1\}$ | **Always $0$** |
| $E_6$ (split or outer ${}^2 E_6$) | $\mu_3$ or $\mu_3^E$ | $C_2$ (coprime to $3$) | **Always $0$** |
| $D_{2k}$ (split, quadratic ${}^2 D_{2k}$, or **triality ${}^3 D_4, {}^6 D_4$**) | $\mu_2 \times \mu_2$ | $\mathrm{GL}_2(\mathbb{F}_2) \cong S_3$ (Sylow-$2$ is $C_2$, cyclic!) | **Always $0$** (verified in §6) |
| $D_{2k+1}$ (split or outer ${}^2 D_{2k+1}$) | $\mu_4$ or $\mu_4^E$ | $(\mathbb{Z}/4\mathbb{Z})^\times \cong C_2$ (cyclic!) | **Always $0$** (verified in §6) |
| $A_{n-1}$ with **$8 \nmid n$** (split $\mathrm{SL}_n$, inner $\mathrm{SL}_m(D)$, or unitary $\mathrm{SU}_n$) | $\mu_n$ or $\mu_n^E$ | $p$-odd: cyclic; $2$-part $\le \mu_4$: cyclic! | **Always $0$** |
| **$A_{n-1}$ with $8 \mid n$** (split or outer/inner) | $\mu_n$ or $\mu_n^E$ | $(\mathbb{Z}/2^k\mathbb{Z})^\times \cong C_2 \times C_{2^{k-2}}$ ($k \ge 3$, non-cyclic) | **Can be $\mathbb{Z}/2\mathbb{Z}$** (Grunwald–Wang special case, e.g., $F = \mathbb{Q}(\sqrt{7}), n = 8$) |

*Proof.* For any prime $p \mid |\mu|$, passing to the fixed field $E_p$ of a $p$-Sylow subgroup of $\operatorname{Gal}(F(\mu[p^\infty])/F)$ is a prime-to-$p$ extension, so restriction $\Sha^1(F, \mu[p^\infty]) \hookrightarrow \Sha^1(E_p, \mu[p^\infty])$ is injective (since $\operatorname{cor}\circ\operatorname{res} = [E_p:F]$ is invertible on $p$-torsion). If the $p$-Sylow subgroup $P$ is cyclic, then Chebotarev implies every element of $P$ is a Frobenius element, so $\Sha^1_{\mathrm{cyc}}(P, \mu[p^\infty]) = 0$. This immediately covers all odd cyclic modules ($\operatorname{Aut}(\mathbb{Z}/p^k\mathbb{Z})$ is cyclic), $\mu_2$, $\mu_4$ and twisted $\mu_4^E$ ($\operatorname{Aut}(\mathbb{Z}/4\mathbb{Z}) = C_2$), and $\mu_2 \times \mu_2$ with any Galois action ($\mathrm{GL}_2(\mathbb{F}_2) \cong S_3$ has cyclic $2$-Sylow $C_2$). For split $\mu_m$, Artin–Tate (Ch. X, Thm. 1) gives $\Sha^1(F, \mu_m) = 0$ unless $8 \mid m$ and $F$ is in the Grunwald–Wang special case (which requires $-1 \notin (F^\times)^2$, so $i \in F$ forces $\Sha^1(F, \mu_m) = 0$). $\square$

*(Caution on products: if $H_{\mathrm{der}}$ has multiple factors with non-cyclic Galois permutation action on a diagonal $\mu \subset \prod_i \operatorname{Res}_{E_i/F} Z(G_i^{\mathrm{sc}})$, $\Sha^1(F, \mu)$ is still a finite computable obstruction inside $\Sha^1_{\mathrm{cyc}}(G, \mu)$ and need not vanish in general for large non-cyclic $2$-group modules; for $R^1_{E/F}\mu_2$ and $(\operatorname{Res}_{E/F}\mu_2)/\mu_2$ over a $V_4$-extension $E/F$, exact computation in §6 confirms $\Sha^1_{\mathrm{cyc}} = 0$.)*

---

## 2. The Five-Layer Descent Architecture Across $\pi : H_{\mathrm{der}} \times Z(H)^\circ \to H$

Assume reciprocity on $\widetilde{G} = H_{\mathrm{der}} \times Z(H)^\circ$ (from the provisionally assumed strong reciprocity for all absolutely almost simple simply connected factors over the relevant number fields, together with Langlands's torus correspondence and Dot's product/restriction-of-scalars steps). We analyze the exact five compatibility layers needed to descend to $H$, eliminating conjectural assumptions wherever established theorems apply.

### 2.1 Unconditional Automorphic Descent When $\Sha^1_\pi(F, \mu) = 0$

Recall [Labesse–Schwermer, §5.3, pp. 12–13](https://arxiv.org/pdf/1812.03033#page=12):
- $\mathrm{AG}_{\mathrm{cusp}}(\widetilde{G}, \mathbb{A}_F)^{(\mu(\mathbb{A}_F)=1)}$ = $H(\mathbb{A}_F)$-conjugacy classes of irreducible unitary cuspidal representations $\widetilde{\sigma} = \sigma_{\mathrm{der}} \boxtimes \omega_Z$ of $\widetilde{G}(\mathbb{A}_F)$ trivial on $\mu(\mathbb{A}_F)$ (equivalently, $\omega_{\sigma_{\mathrm{der}}}|_{\mu(\mathbb{A}_F)} = \omega_Z|_{\mu(\mathbb{A}_F)}$);
- $\mathrm{EH}_{\mathrm{cusp}}(H, \mathbb{A}_F)$ = cuspidal representations $\pi_H$ of $H(\mathbb{A}_F)$ up to twist by **idele characters** $\nu : H(\mathbb{A}_F)/\pi(\widetilde{G}(\mathbb{A}_F)) \to \mathbb{C}^\times$ (which need not be automorphic!).

**Theorem 2.1 (Strongest Unconditional Automorphic Descent — Zero Extra Conjectures).**
Suppose $\Sha^1_\pi(F, \mu) = 0$ (in particular, all cases of Theorem 1.4).
1. *(Unconditional Labesse–Schwermer bijection):* Restriction along $\pi : \widetilde{G}(\mathbb{A}_F) \to H(\mathbb{A}_F)$ induces a bijection
   $$R \;:\; \mathrm{EH}_{\mathrm{cusp}}(H, \mathbb{A}_F) \;\xrightarrow{\;\sim\;}\; \mathrm{AG}_{\mathrm{cusp}}(\widetilde{G}, \mathbb{A}_F)^{(\mu(\mathbb{A}_F)=1)}.$$
2. *(Galois-to-automorphic up to local central twists):* Given any discrete tempered global parameter $\varphi_H : L_F \to {}^L H$ whose pushforward $\widetilde{\varphi} = {}^L\pi \circ \varphi_H$ matches a cuspidal $\widetilde{\sigma} = \sigma_{\mathrm{der}} \boxtimes \omega_Z$ of $\widetilde{G}(\mathbb{A}_F)$ satisfying local central-character compatibility, we automatically have $\widetilde{\sigma}|_{\mu(\mathbb{A}_F)} = \mathbf{1}$. Hence Theorem 2.1(1) produces a cuspidal representation $\pi_H$ of $H(\mathbb{A}_F)$ whose unramified Satake parameters match $\varphi_H$ at all good places **up to local central twists $\mu_v \in \widehat{\mu}^{\Gamma_v}$** (equivalently, $\pi_H|_{\widetilde{G}}$ contains $\widetilde{\sigma}$).
3. *(Exact parameter descent under the no-Blasius condition):* Fix $\Pi_1 := \pi_H \circ q$ on $H_1(\mathbb{A}_F)$ (so $\omega_{\Pi_1}|_{T_0} = \mathbf{1}$) and let $Y(\Pi_1)$ be the group of idele characters $\nu$ of $Q(\mathbb{A}_F)$ such that $\Pi_1 \otimes (\nu \circ r)$ is cuspidal, $X_{\mathrm{loc}}(\Pi_1) := \{\nu : \Pi_1 \otimes (\nu \circ r) \simeq \Pi_1\}$, and $X(Q) := \widehat{Q(\mathbb{A}_F)/Q(F)}$. If $M(\Pi_1) := Y(\Pi_1)/(X_{\mathrm{loc}}(\Pi_1) \cdot X(Q)) = \{1\}$ (no non-automorphic Blasius twists) and $\pi_H$ is known to share its $\mathrm{EH}$-class with a cuspidal partner of $\varphi_H$, then $\pi_H$ can be twisted by a **global automorphic character** $\chi \in X(Q)$ (trivial on $T_0(\mathbb{A}_F)$) so that $\pi_H \otimes (\chi \circ \overline{r})$ matches $\varphi_H$ at all good places (and uniquely on the dual side if $\Sha^1(F, \widehat{\mu}) = 0$).

*Proof.* (1) follows directly from Theorem 1.2(1) ($\Gamma = \mu(\mathbb{A}_F)\widetilde{G}(F)$) and [Labesse–Schwermer, Thm. 5.3.4, p. 12](https://arxiv.org/pdf/1812.03033#page=12). For (2), local central-character compatibility on $\widetilde{G}$ ensures that $\omega_{\widetilde{\sigma}_v}|_{\mu(F_v)}$ is the image of $\widetilde{\varphi}_v = {}^L\pi \circ \varphi_{H,v}$ under $H^1(W_{F_v}, \widehat{H}) \to H^1(W_{F_v}, \widehat{\widetilde{G}}) \to \operatorname{Hom}(\mu(F_v), \mathbb{C}^\times)$, which vanishes identically because $\varphi_{H,v}$ factors through ${}^L H$. For (3), any two cuspidal representations in the same $\mathrm{EH}$-class on $H$ pull back to $\Pi_1, \Pi'_1$ on $H_1$ differing by $\nu \in Y(\Pi_1)$; when $M(\Pi_1) = 1$, $\nu = \nu_0 \cdot \chi$ with $\nu_0 \in X_{\mathrm{loc}}(\Pi_1)$ and $\chi \in X(Q)$ automorphic, and triviality on $T_0(\mathbb{A}_F)$ makes $\chi$ descend to $H(\mathbb{A}_F)/(H(F)\pi(\widetilde{G}(\mathbb{A}_F)))$. $\square$

### 2.2 Dual-Group Parameter Lifting, Poitou–Tate Separation, and the Geometric Boundary

On the dual side, $1 \to \widehat{\mu} \to {}^L H \xrightarrow{{}^L\pi} {}^L \widetilde{G} \to 1$ embeds via Proposition 1.1(3) into the exact sequences
$$1 \;\longrightarrow\; \widehat{Q} \;\longrightarrow\; {}^L H_1 \;\xrightarrow{\;{}^L j\;}\; {}^L \widetilde{G} \;\longrightarrow\; 1, \qquad 1 \;\longrightarrow\; {}^L H \;\xrightarrow{\;{}^L q\;}\; {}^L H_1 \;\xrightarrow{\;\widehat{t}\;}\; {}^L T_0 \;\longrightarrow\; 1,$$
with $1 \to \widehat{\mu} \to \widehat{Q} \xrightarrow{\widehat{p}_0} \widehat{T}_0 \to 1$.

**Proposition 2.2 (Exact Dual Lifting & Twist Classification).**
1. *(Weil / Weil–Deligne parameters — unconditional lifting to ${}^L H_1$):* By [Labesse 1985, Thms. 7.1 & 8.1, pp. 180, 183](https://www.numdam.org/item/CM_1985__55_2_163_0.pdf), because $\ker({}^L j) = \widehat{Q}$ is a **connected central torus**, every admissible Weil or Weil–Deligne parameter $\widetilde{\varphi} : W'_F \to {}^L \widetilde{G}$ lifts to an admissible parameter $\varphi_1 : W'_F \to {}^L H_1$.
2. *(Exact obstruction to descending $\varphi_1$ from ${}^L H_1$ to ${}^L H$):* Let $\omega_1 := \widehat{t} \circ \varphi_1 \in H^1_c(W_F, \widehat{T}_0) \xrightarrow{\sim} \operatorname{Hom}_{\mathrm{cont}}(T_0(\mathbb{A}_F)/T_0(F), \mathbb{C}^\times)$ (an isomorphism because $T_0$ is induced, so $\Sha^1(F, \widehat{T}_0) = 0$ by [Kottwitz 1984, (3.4.5.2)] and [Labesse 1985, Thm. 6.4]). Then $\widetilde{\varphi}$ lifts along ${}^L\pi$ to ${}^L H$ **if and only if** $\omega_1$ lies in the image of $\widehat{p}_0 : H^1_c(W_F, \widehat{Q}) \to H^1_c(W_F, \widehat{T}_0)$ — equivalently, **iff**:
   - $\omega_1|_{\mu(\mathbb{A}_F)} = \mathbf{1}$ (local liftability at every place $v$), **AND**
   - the global obstruction class $\partial(\omega_1) = \overline{\omega}_1 \in \Sha^1(F, \mu)^D \cong \Sha^2(F, \widehat{\mu})$ vanishes!
   (Wait: once $\omega_1$ is killed by twisting $\varphi_1$ by $\chi^{-1} \in H^1_c(W_F, \widehat{Q})$, $\widehat{t} \circ (\chi^{-1}\varphi_1) = 1$ in $H^1_c(W_F, \widehat{T}_0)$; lifting the coboundary $t \in \widehat{T}_0$ to $\tilde t \in Z(\widehat{H}_1)$ via exactness of $1 \to Z(\widehat{H}) \to Z(\widehat{H}_1) \to \widehat{T}_0 \to 1$ ([Kottwitz 1984, (1.8.1)]) conjugates $\chi^{-1}\varphi_1$ literally into ${}^L H$!)
3. *(Exact separation of the two dual $\Sha$-groups):*
   - **$\Sha^2(F, \widehat{\mu}) \cong \Sha^1(F, \mu)^D$** governs **existence** of a global lift $\varphi_H : L_F \to {}^L H$ of a locally liftable $\widetilde{\varphi}$ (Pontryagin-dual to Labesse–Schwermer's function-space obstruction!).
   - **$\Sha^1(F, \widehat{\mu}) \cong \Sha^2(F, \mu)^D$** governs **locally trivial twist ambiguity** among global lifts $\varphi_H$ of the same $\widetilde{\varphi}$: two lifts $\varphi_H, \varphi'_H$ differ by $\alpha \in H^1_c(W_F, \widehat{\mu})$, and $\alpha$ is locally trivial at every place $v$ iff $\alpha \in \Sha^1(F, \widehat{\mu})$. For split $\mu_m$, $\Sha^1(F, \widehat{\mu}_m) = \Sha^1(F, \mathbb{Z}/m\mathbb{Z}) = 0$ by Chebotarev (matching $\Sha^2(F, \mu_m) = \ker(\mathrm{Br}(F)[m] \to \prod_v \mathrm{Br}(F_v)[m]) = 0$ by Albert–Brauer–Hasse–Noether!).
4. *(Geometric $\ell$-adic boundary):* For continuous $\ell$-adic geometric representations $\widetilde{\varphi} : G_F \to {}^L\widetilde{G}(\overline{\mathbb{Q}}_\ell)$, Labesse's Weil-group Theorem 7.1 does **not** automatically produce a **de Rham (geometric)** lift $\varphi_1 : G_F \to {}^L H_1(\overline{\mathbb{Q}}_\ell)$: [Patrikis, arXiv:1306.1242, Cor. 5.10](https://arxiv.org/pdf/1306.1242#page=17) (recalled in [`split-sl.md`](./split-sl.md#two-independent-lifting-obstructions)) exhibits mixed-parity geometric projective parameters admitting no geometric $\mathrm{GL}$-lift. When $\widetilde{\varphi}$ originates from an $L$-algebraic cuspidal representation $\pi_H$ on $H$, the Hodge–Tate parity obstruction is expected to vanish, but proving geometric liftability directly from $\pi_H$ requires bypassing Patrikis's obstruction (part of Missing Lemma M1).

### 2.3 Way Around the Wang Obstruction #1: The Quasi-Split Global Whittaker Criterion

When $\Sha^1_\pi(F, \mu) \neq 0$, how can one test—and force—$\Gamma$-invariance directly on $\widetilde{G}(\mathbb{A}_F)$ without already knowing a cuspidal lift on $H_1$?

**Proposition 2.3 (Exact Global Whittaker Criterion for Descent of Quasi-Split Generic Cusp Forms).**
Assume $H$ is **quasi-split** over $F$ with $H_{\mathrm{der}}$ **simply connected**, and fix a global Whittaker datum $\mathfrak{w} = (B, \psi_U)$ of $H$ (with $B = T_H U$; since $\pi : \widetilde{U} \xrightarrow{\sim} U$ is an $F$-isomorphism, $\mathfrak{w}$ pulls back identically to a global Whittaker datum of $\widetilde{G}$). Then:
1. Every class in $\Sha^1_\pi(F, \mu) = \Gamma^+ / \pi(\widetilde{G}(F))$ is represented by an element **$h \in T_H(F) \cap \pi(T_{\widetilde{G}}(\mathbb{A}_F))$** inside the rational maximal torus $T_H(F) \subset B(F)$.
2. For any $h = \pi(\tilde g) \in T_H(F)$ with $\tilde g \in T_{\widetilde{G}}(\mathbb{A}_F)$ and any cusp form $f \in L^2_{\mathrm{cusp}}(\mu(\mathbb{A}_F)\widetilde{G}(F)\backslash \widetilde{G}(\mathbb{A}_F))$, the global $\psi_U$-Whittaker functional satisfies the **exact transformation law**:
   $$W_{\psi_U}\bigl(L(\tilde g^{-1}) f\bigr) \;=\; W_{\psi_U^h}\bigl(R(\tilde g) f\bigr), \qquad\text{where } \psi_U^h(u') := \psi_U(h^{-1} u' h).$$
3. Consequently, for any globally $\mathfrak{w}$-generic cuspidal representation $\widetilde{\sigma}$ of $\widetilde{G}(\mathbb{A}_F)$ trivial on $\mu(\mathbb{A}_F)$ with $m_{\mathrm{cusp}}(\widetilde{\sigma}) = 1$:
   $$\widetilde{\sigma} \text{ occurs in the restriction of a cuspidal representation of } H(\mathbb{A}_F) \quad\Longleftrightarrow\quad \frac{W_{\psi_U^h}(R(\tilde g) f)}{W_{\psi_U}(f)} = 1 \quad\forall h = \pi(\tilde g) \in T_H(F) \cap \pi\bigl(T_{\widetilde{G}}(\mathbb{A}_F)\bigr).$$
   For general multiplicity $m_{\mathrm{cusp}}(\widetilde{\sigma}) \ge 1$, descent holds iff the $\Gamma$-averaging projection $P_\Gamma(f)(x) := |\Sha^1_\pi|^{-1}\sum_{[\tilde g]} f(\tilde g x)$ is nonzero on the $\widetilde{\sigma}$-isotypic component $W_{\widetilde{\sigma}}$.

*Proof.*
1. By [Labesse–Schwermer, Lemma 3.1.1, p. 6](https://arxiv.org/pdf/1812.03033#page=6), $1 \to \mu \to T_{\widetilde{G}} \to T_H \to 1$ has the same kernel $\mu$, where $T_{\widetilde{G}} = T_{\mathrm{der}} \times Z(H)^\circ$. Because $H_{\mathrm{der}}$ is quasi-split and **simply connected**, its simple coroots $\Delta^\vee$ form a $\Gamma_F$-stable $\mathbb{Z}$-basis of $X_*(T_{\mathrm{der}})$, so $T_{\mathrm{der}}$ is an **induced $F$-torus**! Hence $H^1(F, T_{\mathrm{der}}) = 0$, giving $\ker(H^1(F, \mu) \to H^1(F, T_{\widetilde{G}})) = \ker(H^1(F, \mu) \to H^1(F, Z(H)^\circ)) \supset \Sha^1_\pi(F, \mu)$ by Theorem 1.3. Thus $T_H(F) \to H^1(F, \mu)$ surjects onto $\Sha^1_\pi(F, \mu)$, and the integral-lifting argument of Theorem 1.2(1) applied to $T_{\widetilde{G}} \to T_H$ lifts every such $h \in T_H(F)$ into $T_{\widetilde{G}}(\mathbb{A}_F)$.
2. Since $h = \pi(\tilde g) \in T_H(F)$ normalizes $U$ rationally and $\tilde g u = (h u h^{-1}) \tilde g$ in $\widetilde{G}(\mathbb{A}_F)$, substituting $u' = h u h^{-1}$ (adelic Jacobian $|\det(\operatorname{Ad}(h)|_{\operatorname{Lie} U})|_{\mathbb{A}_F} = 1$ by the product formula for $F^\times$) yields
   $$W_{\psi_U}(L(\tilde g^{-1}) f) \;=\; \int_{U(F)\backslash U(\mathbb{A}_F)} f(\tilde g u) \overline{\psi_U(u)}\, du \;=\; \int_{U(F)\backslash U(\mathbb{A}_F)} f(u' \tilde g) \overline{\psi_U(h^{-1} u' h)}\, du' \;=\; W_{\psi_U^h}(R(\tilde g) f).$$
3. Since $L(\tilde g^{-1})$ commutes with right $\widetilde{G}(\mathbb{A}_F)$-translations, when $m_{\mathrm{cusp}}(\widetilde{\sigma}) = 1$ it acts on $W_{\widetilde{\sigma}} \cong \widetilde{\sigma}$ by a single scalar $\chi_\Gamma(\tilde g)$, which equals $W_{\psi_U}(L(\tilde g^{-1}) f) / W_{\psi_U}(f) = W_{\psi_U^h}(R(\tilde g) f) / W_{\psi_U}(f)$ for any $f$ with $W_{\psi_U}(f) \neq 0$. Applying [Labesse–Schwermer, Thm. 5.2.2, p. 11](https://arxiv.org/pdf/1812.03033#page=11) completes the proof. $\square$

### 2.4 Way Around the Wang Obstruction #2: Killing $\Sha^1(F, \mu)$ by Quadratic Base Change

For **every** split central kernel $\mu \cong \mu_m$ (including Wang's $\mu_8$ over $F = \mathbb{Q}(\sqrt{7})$), adjoining $i = \sqrt{-1}$ yields a **cyclic quadratic** extension $E := F(i)/F$ over which **$\Sha^1(E, \mu_m) = 0$ unconditionally** (Theorem 1.4(1)). More generally, for any finite multiplicative $\mu$, passing to a finite Galois splitting field $E/F$ containing $i$ gives $\Sha^1(E, \mu) = 0$.
- Over $E$, Theorem 2.1(1) gives an **unobstructed** descent from $\widetilde{G}(\mathbb{A}_E)$ to $H(\mathbb{A}_E)$!
- Whenever cyclic base-change descent is available on $H$ (for example, on $\mathrm{GL}_n$ and $\mathrm{PGL}_n$ via Arthur–Clozel / Badulescu–Henniart!), starting from a genuine global parameter $\varphi_H : L_F \to {}^L H$ gives a $\operatorname{Gal}(E/F)$-invariant cuspidal representation $\pi_{H,E}$ on $H(\mathbb{A}_E)$, which descends directly to $\pi_H$ on $H(\mathbb{A}_F)$ — **completely bypassing $\Sha^1(F, \mu_m)$**!
- Conversely, if one starts from an obstructed pair $(\sigma, \omega_{\mathfrak{q}})$ whose Wang invariant is $-1$, base change to $E = F(i)$ *does* produce a $\mathrm{PGL}_8(\mathbb{A}_E)$-cusp $\Pi_E \otimes (\chi_E^{-1} \circ \det)$, **but** $\chi_E$ fails to be $\operatorname{Gal}(E/F)$-invariant (proved explicitly in §3.3), so cyclic descent cleanly rejects the obstructed object!

### 2.5 Local Enhancements and Global Packet Multiplicities

How do local $L$-packets, their enhancements, and global discrete multiplicities transform across $\pi : \widetilde{G} \to H$?

1. **Local centralizer / $S$-group exact sequence:** At every place $v$ of $F$, given $\varphi_{H,v} : L_{F_v} \to {}^L H$ and $\widetilde{\varphi}_v := {}^L\pi \circ \varphi_{H,v} : L_{F_v} \to {}^L \widetilde{G}$, lifting $\bar s \in S_{\widetilde{\varphi}_v} = Z_{\widehat{\widetilde{G}}}(\widetilde{\varphi}_v)$ to $\tilde s \in \widehat{H}$ and forming the $1$-cocycle $w \mapsto \tilde s^{-1} \varphi_{H,v}(w) \tilde s \varphi_{H,v}(w)^{-1} \in \widehat{\mu}$ yields the exact sequence
   $$1 \;\longrightarrow\; \widehat{\mu}^{\Gamma_{F_v}} \;\longrightarrow\; S_{\varphi_{H,v}} \;\xrightarrow{\;\widehat{\pi}\;}\; S_{\widetilde{\varphi}_v} \;\xrightarrow{\;\kappa_{\varphi_{H,v}}\;}\; H^1(W_{F_v}, \widehat{\mu}).$$
   The image $\operatorname{im}(\kappa_{\varphi_{H,v}}) \subset H^1(W_{F_v}, \widehat{\mu})$ corresponds precisely to the finite group $X(\pi_{H,v})$ of local self-twist characters of $\pi_{H,v}$ trivial on $\pi(\widetilde{G}(F_v))$ ([Labesse–Schwermer, Lemma 4.1.1 & Prop. 2.3.1, pp. 4, 8](https://arxiv.org/pdf/1812.03033#page=8)).
2. **Local enhancement pullback (Solleveld & Dillery):** Passing to component groups $\mathcal{S}_{\varphi_{H,v}} \to \mathcal{S}_{\widetilde{\varphi}_v}$ (or Kaletha's rigidified $\mathcal{S}^+$-groups), **Solleveld's Functoriality Conjecture 2** ([arXiv:1810.12693, p. 3](https://arxiv.org/pdf/1810.12693#page=3)) predicts for every enhanced parameter $(\varphi_{H,v}, \rho_v)$:
   $$\pi(\varphi_{H,v}, \rho_v)\big|_{\widetilde{G}(F_v)} \;\cong\; \bigoplus_{\widetilde{\rho}_v \in \operatorname{Irr}(\mathcal{S}_{\widetilde{\varphi}_v})} \operatorname{Hom}_{\mathcal{S}_{\varphi_{H,v}}}\!\bigl(\rho_v,\, {}^{S}\pi^*(\widetilde{\rho}_v)\bigr) \otimes \pi(\widetilde{\varphi}_v, \widetilde{\rho}_v).$$
   - **What is already established (not conjectural!):**
     - On the packet / Clifford-theory level: [Labesse–Schwermer, Prop. 4.1.3 & Prop. 4.2.3, pp. 8–9](https://arxiv.org/pdf/1812.03033#page=8) prove unconditionally that $\pi_{H,v}|_{\widetilde{G}(F_v)}$ is a finite direct sum of $H(F_v)$-conjugates (multiplicity-free whenever $H_v$ is quasi-split and $\pi_{H,v}$ is generic!).
     - On the enhanced-parameter level: [Solleveld, Thm. 3 & §8.3, pp. 4, 70](https://arxiv.org/pdf/1810.12693#page=4) proves Conjecture 2 for (a) principal series of all split $p$-adic groups, (b) unipotent representations of all unramified $p$-adic groups, (c) all inner twists of $\mathrm{GL}_n, \mathrm{SL}_n, \mathrm{PGL}_n$, and (d) quasi-split classical groups via endoscopy.
     - For rigid inner forms with disconnected center: [Dillery, arXiv:2312.09195, §§3–4](https://arxiv.org/pdf/2312.09195#page=6) (and [Kaletha 2018]) proves that the rigid refined LLC and endoscopic character identities for arbitrary $H$ follow from the connected-center case (modulo central-surjection functoriality in the connected-center case).
3. **Global packet multiplicities (Labesse–Schwermer vs. Kottwitz–Kaletha):**
   - *Automorphic side (unconditional for quasi-split generic cusp forms):* Applying [Labesse–Schwermer, Thm. 5.4.1, p. 13](https://arxiv.org/pdf/1812.03033#page=13) to the **injective** morphism $j : \widetilde{G} \hookrightarrow H_1$ and restricting to the $T_0(\mathbb{A}_F)$-trivial subspace $\mathcal{A}_{\mathrm{cusp}}(H) = \mathcal{A}_{\mathrm{cusp}}(H_1)^{T_0 = 1}$ yields
     $$m_{\mathrm{cusp},\, \widetilde{G}}(\widetilde{\sigma}) \;=\; \sum_{\nu \in M(\Pi_1)} m_{\mathrm{cusp},\, H_1}(\Pi_1 \otimes \nu), \qquad m_{\mathrm{cusp},\, \widetilde{G}}^{(\Gamma)}(\widetilde{\sigma}) \;=\; \sum_{\substack{\nu \in M(\Pi_1) \\ \overline{\omega}_{\Pi_1 \otimes \nu} = 1}} m_{\mathrm{cusp},\, H}(\pi_{H, \nu}),$$
     where $m_{\mathrm{cusp},\, \widetilde{G}}^{(\Gamma)}(\widetilde{\sigma}) := \dim \operatorname{Hom}_{\widetilde{G}(\mathbb{A}_F)}(\widetilde{\sigma}, L^2_{\mathrm{cusp}}(\Gamma \backslash \widetilde{G}(\mathbb{A}_F)))$.
   - *Dual / endoscopic side ([Kottwitz 1984, §12]; [Kaletha, arXiv:1501.01667, §4.5, Prop. 4.5.2, pp. 68–69](https://arxiv.org/pdf/1501.01667#page=68)):* Because $H_{\mathrm{der}}$ is simply connected, $\widehat{H_{\mathrm{der}}} = \widehat{H}_{\mathrm{ad}}$ has trivial center, so Kottwitz's global $S$-group for $\widetilde{G} = H_{\mathrm{der}} \times Z(H)^\circ$ is $S_{\widetilde{\varphi}}^{\mathrm{ad}} = Z_{\widehat{H}_{\mathrm{ad}}}(\varphi_{\mathrm{der}})$, whereas Kottwitz's global $S$-group for $H$ is the **subgroup**
     $$S_{\varphi_H}^{\mathrm{ad}} \;=\; \ker\Bigl(Z_{\widehat{H}_{\mathrm{ad}}}(\varphi_{\mathrm{der}}) \longrightarrow \prod_v H^1\bigl(W_{F_v}, Z(\widehat{H})\bigr)\Bigr) \;\subseteq\; S_{\widetilde{\varphi}}^{\mathrm{ad}}.$$
     Thus a global packet member $\pi_H \in \Pi_{\varphi_H}(H)$ can satisfy Kottwitz's multiplicity condition on the smaller group $\mathcal{S}_{\varphi_H}$ while some constituents of $\pi_H|_{\widetilde{G}}$ fail the stronger condition on $\mathcal{S}_{\widetilde{\varphi}}$ (precisely explaining why not all $H(\mathbb{A}_F)$-conjugates in $\pi_H|_{\widetilde{G}}$ are automorphic, [Labesse–Schwermer, Remark 5.3.5(1)]!). Furthermore, in Kaletha's global pairing ([Prop. 4.5.2, p. 69](https://arxiv.org/pdf/1501.01667#page=69))
     $$\langle s_{\mathrm{ad}},\, \pi_H \rangle_H \;=\; \prod_v \langle z_{\mathrm{sc}, v},\, \dot{y}'_v \rangle^{-1} \cdot \langle (s_{\mathrm{sc}}\dot{y}'_v, y''_v),\, (H, \psi, z_v, \pi_{H,v}) \rangle,$$
     the balancing factor $\prod_v \langle z_{\mathrm{sc}, v}, \dot{y}'_v \rangle^{-1}$ vanishes whenever $H_{\mathrm{der}}$ is simply connected (in particular on $\widetilde{G}$ and $H_1$) **or** whenever $H$ satisfies the Hasse principle ($\Sha^1(F, Z(\widehat{H})) = 0$, Theorem 1.3), and is required precisely when a non-simply-connected $H$ fails the Hasse principle!

---

## 3. Worked Controls: $\mathrm{SL}_n \times \mathbb{G}_m \to \mathrm{GL}_n$ and Wang's $\mathrm{SL}_8 \to \mathrm{PGL}_8$ Over $\mathbb{Q}(\sqrt{7})$

### 3.1 The Wang Arithmetic Data Over $F = \mathbb{Q}(\sqrt{7})$

Let $F = \mathbb{Q}(\sqrt{7})$: $\mathcal{O}_F = \mathbb{Z}[\sqrt{7}]$, class number $h(F) = 1$, fundamental unit $\epsilon = 8 + 3\sqrt{7}$ ($N(\epsilon) = +1$, so $\mathcal{O}_F^\times = \langle -1, \epsilon \rangle$), and unique dyadic prime $\mathfrak{p}_2 = (3 + \sqrt{7})$ satisfying $(3 + \sqrt{7})^2 = 2\epsilon$.

**Lemma 3.1 (Wang 1948 / Grunwald–Wang Special Case for $16 \in \mathbb{Q}(\sqrt{7})^\times$).**
The element $16 \in F^\times$ lies in $(F_v^\times)^8$ for **every** place $v$ of $F$, yet $16 \notin (F^\times)^8$:
- *Globally:* $X^8 - 16 = (X^2 - 2)(X^2 + 2)(X^2 - 2X + 2)(X^2 + 2X + 2)$ has roots $\pm\sqrt{2}, \pm i\sqrt{2}, \pm 1 \pm i$, none of which lies in $\mathbb{Q}(\sqrt{7})$.
- *Real places ($v \mid \infty$):* $16 = (\sqrt{2})^8 \in (\mathbb{R}^\times)^8$.
- *Unique dyadic place ($v = \mathfrak{p}_2 \mid 2$):* Since $-7 \equiv 1 \pmod 8$, there exists $u \in \mathbb{Z}_2^\times$ with $u^2 = -7$ ($u \equiv 181 \pmod{2^{13}}$, verified in §6), so $i := \sqrt{7}/u \in F_{\mathfrak{p}_2}$ and $F_{\mathfrak{p}_2} = \mathbb{Q}_2(i)$. Setting $a_{\mathfrak{p}_2} := 1 + i$ gives $a_{\mathfrak{p}_2}^8 = ((1+i)^2)^4 = (2i)^4 = \mathbf{16}$ (with $v_{\mathfrak{p}_2}(a_{\mathfrak{p}_2}) = 1$, since $N_{F/\mathbb{Q}}(1 + i) = 2$!).
- *Every odd finite place ($v \nmid 2\infty$, residue prime $p$):* In $\mathbb{F}_p^\times$, at least one of $2, -2, -1 = (-2)/2$ is a square. By Hensel's lemma, at least one of $\sqrt{2}, \sqrt{-2}, i$ lies in $\mathbb{Q}_p \subset F_v$, so one of $\sqrt{2}, \sqrt{-2}, 1+i$ is a unit $a_v \in \mathcal{O}_{F_v}^\times$ with $a_v^8 = 16$.

Choosing $a = (a_v)_v \in \mathbb{A}_F^\times$ with $a_v^8 = 16$ everywhere ($a_v \in \mathcal{O}_{F_v}^\times$ for $v \nmid 2\infty$, $a_{\mathfrak{p}_2} = 1 + i$, $a_\infty = \sqrt{2}$), the matrix $g_0 := \operatorname{diag}(16, 1, \dots, 1) \in \mathrm{GL}_8(F)$ yields:
- For **$\pi_{\mathrm{PGL}} : \mathrm{SL}_8 \to \mathrm{PGL}_8$** ($\mu = \mu_8$): $\bar g_0 = [g_0] \in \mathrm{PGL}_8(F)$ lifts adelically to $\tilde g_0 := a^{-1} g_0 \in \mathrm{SL}_8(\mathbb{A}_F)$ ($\tilde g_{0,v} \in \mathrm{SL}_8(\mathcal{O}_{F_v})$ for $v \nmid 2\infty$), but **not** rationally ($\delta_F(\bar g_0) = 16 \bmod (F^\times)^8 \neq 1$). Thus $\Gamma / (\mu_8(\mathbb{A}_F)\mathrm{SL}_8(F)) = \langle \tilde g_0 \rangle \cong \Sha^1(F, \mu_8) \cong \mathbb{Z}/2\mathbb{Z}$.
- For **$\pi_{\mathrm{GL}} : \mathrm{SL}_8 \times \mathbb{G}_m \to \mathrm{GL}_8$** ($\mu = \mu_8$): $g_0 \in \mathrm{GL}_8(F)$ lifts adelically to $\tilde h_0 := (a^{-1} g_0,\, a) \in \mathrm{SL}_8(\mathbb{A}_F) \times \mathbb{A}_F^\times$, but **not** rationally ($\det g_0 = 16 \notin (F^\times)^8$). Thus $\Gamma / (\mu_8(\mathbb{A}_F)(\mathrm{SL}_8(F)\times F^\times)) = \langle \tilde h_0 \rangle \cong \Sha^1(F, \mu_8) \cong \mathbb{Z}/2\mathbb{Z}$.

### 3.2 Explicit Quadratic Hecke Character Witnessing the Obstruction ($\mathfrak{q} \mid 113$)

**Proposition 3.2 (Hand-Checkable Explicit Wang Character Over $\mathbb{Q}(\sqrt{7})$).**
Let $\mathfrak{q} := (113,\, \sqrt{7} - 32)$ be the split prime of $F = \mathbb{Q}(\sqrt{7})$ of norm $113 \equiv 1 \pmod{16}$ (note $32^2 = 1024 = 9 \cdot 113 + 7$). Define the quadratic Hecke character $\omega_{\mathfrak{q}} : \mathbb{A}_F^\times / F^\times \to \{\pm 1\}$ of conductor $\mathfrak{q}$ alone (unramified outside $\mathfrak{q}$, trivial at both real places $\infty_1, \infty_2$) whose $\mathfrak{q}$-component on $\mathcal{O}_{F,\mathfrak{q}}^\times \twoheadrightarrow \mathbb{F}_{113}^\times$ is the Legendre symbol $\chi_{\mathfrak{q}}(x) = \left(\frac{x}{113}\right)$. Then:
1. **Well-defined on $C_F$:** Since $h(F) = 1$, well-definedness reduces to $\chi_{\mathfrak{q}}(\mathcal{O}_F^\times) = 1$: $\chi_{\mathfrak{q}}(-1) = (-1)^{56} = +1$ and $\epsilon = 8 + 3\sqrt{7} \equiv 104 \equiv -9 = (45)^2 \pmod{113}$, so $\chi_{\mathfrak{q}}(\epsilon) = +1$.
2. **Trivial on $\mu_8(\mathbb{A}_F)$ (locally an $8$-th power everywhere):** At $v \neq \mathfrak{q}$, $\omega_{\mathfrak{q}, v}$ is unramified/trivial, hence trivial on $\mu_8(F_v)$. At $v = \mathfrak{q}$, $16 \mid (113 - 1)$, so $\mu_8(\mathbb{F}_{113}) \subset (\mathbb{F}_{113}^\times)^2 = \ker(\chi_{\mathfrak{q}})$. Hence **$\omega_{\mathfrak{q}}|_{\mu_8(\mathbb{A}_F)} = \mathbf{1}$**, and at every place $v$ there exists a local character $\chi_v : F_v^\times \to \mathbb{C}^\times$ with $\chi_v^8 = \omega_{\mathfrak{q}, v}$ (unramified for $v \neq \mathfrak{q}$).
3. **Nontrivial Wang pairing $\omega_{\mathfrak{q}}(a) = -1$:**
   - At $v \notin \{\mathfrak{p}_2, \mathfrak{q}\}$: $a_v \in \mathcal{O}_{F_v}^\times$ (or $\sqrt{2} > 0$) and $\omega_{\mathfrak{q}, v}$ is unramified/trivial, contributing $+1$.
   - At $v = \mathfrak{p}_2$: $v_{\mathfrak{p}_2}(a_{\mathfrak{p}_2}) = 1$, and global reciprocity on $\pi_2 = 3 + \sqrt{7}$ gives $\omega_{\mathfrak{q}, \mathfrak{p}_2}(a_{\mathfrak{p}_2}) = \chi_{\mathfrak{q}}(3 + 32) = \left(\frac{35}{113}\right) = \left(\frac{5}{113}\right)\left(\frac{7}{113}\right) = (-1)(+1) = \mathbf{-1}$.
   - At $v = \mathfrak{q}$: $51^2 \equiv 2 \pmod{113}$, so $a_{\mathfrak{q}} \equiv 51 \pmod{113}$ satisfies $a_{\mathfrak{q}}^8 \equiv 16 \pmod{113}$, and $\chi_{\mathfrak{q}}(51) = \left(\frac{3}{113}\right)\left(\frac{17}{113}\right) = (-1)(-1) = \mathbf{+1}$ (independent of the choice of $8$-th root since $\chi_{\mathfrak{q}}|_{\mu_8} = 1$).
   - Multiplying across all places gives **$\omega_{\mathfrak{q}}(a) = (-1)(+1) = \mathbf{-1}$** (independently verified in §6). $\square$

### 3.3 Three-Way Separation on Both $\mathrm{SL}_8 \to \mathrm{PGL}_8$ and $\mathrm{SL}_8 \times \mathbb{G}_m \to \mathrm{GL}_8$

Choose any cuspidal automorphic representation $\Pi$ of $\mathrm{GL}_8(\mathbb{A}_F)$ with central character $\omega_\Pi = \omega_{\mathfrak{q}}$ (e.g., an automorphic induction $\Pi = \mathrm{AI}_{K/F}(\psi)$ from a cyclic degree-$8$ extension $K/F$ with $\delta_{K/F}\cdot \psi|_{\mathbb{A}_F^\times} = \omega_{\mathfrak{q}}$; even cleaner, choose $\Pi$ with trivial self-twists and no Blasius partners, so its generic $\mathrm{SL}_8$-constituent $\sigma \subset \mathcal{R}(\Pi)$ has $m_{\mathrm{cusp}}(\sigma) = 1$). For the $\mathrm{SL}_8 \times \mathbb{G}_m \to \mathrm{GL}_8$ test, choose instead any cuspidal $\Pi_0$ of $\mathrm{GL}_8(\mathbb{A}_F)$ with $\omega_{\Pi_0} = \mathbf{1}$ (and generic $\mathrm{SL}_8$-constituent $\sigma_0$ with $m_{\mathrm{cusp}}(\sigma_0) = 1$), and pair $\sigma_0$ with the central character $\omega := \omega_{\mathfrak{q}}$ on $\mathbb{G}_m$.

| Phenomenon | Test 1: $\sigma \subset \Pi|_{\mathrm{SL}_8}$ along $\mathrm{SL}_8 \to \mathrm{PGL}_8$ ($\omega_\Pi = \omega_{\mathfrak{q}}$) | Test 2: $\sigma_0 \boxtimes \omega_{\mathfrak{q}}$ along $\mathrm{SL}_8 \times \mathbb{G}_m \to \mathrm{GL}_8$ ($\omega_{\Pi_0} = \mathbf{1}$) | Governing mathematical object |
|---|---|---|---|
| **1. Local compatibility & abstract adelic packet existence** | **SUCCEEDS!** $\sigma|_{\mu_8(\mathbb{A}_F)} = \mathbf{1}$. Locally $\omega_{\mathfrak{q},v} = \chi_v^8$, so $\widetilde{\Pi}_v := \Pi_v \otimes (\chi_v^{-1}\circ\det)$ is an irreducible $\mathrm{PGL}_8(F_v)$-representation (unramified a.e.), and **$\widetilde{\Pi} = \bigotimes'_v \widetilde{\Pi}_v$ exists** as an abstract admissible representation of $\mathrm{PGL}_8(\mathbb{A}_F)$ containing $\sigma$. | **SUCCEEDS!** $\omega_{\sigma_0}|_{\mu_8(\mathbb{A}_F)} = \mathbf{1} = \omega_{\mathfrak{q}}|_{\mu_8(\mathbb{A}_F)}$. Locally $\Pi_{0,v} \otimes (\chi_v \circ \det)$ is an irreducible $\mathrm{GL}_8(F_v)$-representation pulling back to $\sigma_{0,v} \boxtimes \omega_{\mathfrak{q},v}$, so an **abstract admissible $\mathrm{GL}_8(\mathbb{A}_F)$-extension exists**. | Local exactness at every place $v$: $\delta_{F_v}(\bar g_0) = 1 \in H^1(F_v, \mu_8)$. |
| **2. Function-space / automorphic realization obstruction** | **FAILS!** For every $F \in \Pi$, $L(\tilde g_0^{-1})(F|_{\mathrm{SL}_8})(x) = F(a^{-1}g_0 x) = \omega_{\mathfrak{q}}(a)^{-1} F(x) = \mathbf{-}F(x)$. Thus $\mathcal{R}(\Pi) \subset L^2_{\mathrm{cusp}}^- \perp L^2_{\mathrm{cusp}}(\Gamma\backslash \mathrm{SL}_8(\mathbb{A}_F))$. When $m_{\mathrm{cusp}}(\sigma) = 1$, **no** cuspidal representation of $\mathrm{PGL}_8(\mathbb{A}_F)$ contains $\sigma$ ([Labesse–Schwermer, Thm. 5.2.2]). | **FAILS!** For every $F \in \Pi_0$, $L(\tilde h_0^{-1})(F|_{\mathrm{SL}_8}\otimes\omega_{\mathfrak{q}})(x,z) = F(a^{-1}g_0 x)\omega_{\mathfrak{q}}(az) = \omega_{\Pi_0}(a)^{-1}\omega_{\mathfrak{q}}(a)(F\otimes\omega_{\mathfrak{q}})(x,z) = \mathbf{-}(F\otimes\omega_{\mathfrak{q}})(x,z)$. When $m_{\mathrm{cusp}}(\sigma_0) = 1$, **no** cuspidal representation of $\mathrm{GL}_8(\mathbb{A}_F)$ restricts to $\sigma_0 \boxtimes \omega_{\mathfrak{q}}$. | Labesse–Schwermer group $\Gamma/(\mu_8(\mathbb{A}_F)\widetilde{G}(F)) \cong \Sha^1(F, \mu_8) \cong \mathbb{Z}/2\mathbb{Z}$. |
| **3. Dual-side cohomological parameter lifting** | **FAILS!** Projective parameter $\bar\varphi = q \circ \varphi_\Pi : L_F \to \mathrm{PGL}_8(\mathbb{C})$ lifts to $\mathrm{SL}_8(\mathbb{C})$ locally at every place $v$ ($\partial_v(\omega_{\mathfrak{q},v}) = 0$), but globally $\mathrm{ob}(\bar\varphi) = \partial(\omega_{\mathfrak{q}}) \neq 0 \in \Sha^2(F, \mu_8(\mathbb{C})) \cong \mathbb{Z}/2\mathbb{Z}$ (no global $\chi$ has $\chi^8 = \omega_{\mathfrak{q}}$). | **FAILS!** Pair $(\bar\varphi_0, \omega_{\mathfrak{q}}) : L_F \to \mathrm{PGL}_8(\mathbb{C}) \times \mathbb{C}^\times$ lifts to $\mathrm{GL}_8(\mathbb{C})$ locally everywhere, but globally $\mathrm{ob}(\bar\varphi_0, \omega_{\mathfrak{q}}) = \partial(\omega_{\mathfrak{q}}) \neq 0 \in \Sha^2(F, \mu_8(\mathbb{C})) \cong \mathbb{Z}/2\mathbb{Z}$. | Poitou–Tate dual $\Sha^2(F, \widehat{\mu}_8) \cong \Sha^1(F, \mu_8)^D \cong \mathbb{Z}/2\mathbb{Z}$. |

**Base-change diagnostic over $E = F(i) = \mathbb{Q}(\sqrt{7}, i)$:** Over $E$, $(1 + i)^8 = 16 \in (E^\times)^8$ kills $\Sha^1(E, \mu_8) = 0$, so $\omega_{\mathfrak{q}} \circ N_{E/F} = \chi_E^8$ for a global Hecke character $\chi_E$ of $E$, and $\Pi_E \otimes (\chi_E^{-1} \circ \det)$ **does** descend to $\mathrm{PGL}_8(\mathbb{A}_E)$. Yet $\chi_E$ cannot descend to $F$: if $\chi_E^\tau = \chi_E$, then $\chi_E = \chi_F \circ N_{E/F}$ and $\omega_{\mathfrak{q}} = \chi_F^8 \delta_{E/F}^k$ ($k \in \{0,1\}$); however, $\mathfrak{p}_2$ splits in $E/F$ (since $i \in F_{\mathfrak{p}_2} = \mathbb{Q}_2(i)$!), $E/F$ is unramified at all odd primes, and $a_\infty = \sqrt{2} > 0$, forcing $\delta_{E/F}(a) = +1$, contradicting $\omega_{\mathfrak{q}}(a) = -1$! Thus base change to $E = F(i)$ cleanly bypasses $\Sha^1$ for genuine $F$-parameters $\varphi_H$ (whose $\chi_E$ is trivial/invariant) while rejecting the obstructed $\omega_{\mathfrak{q}}$ at the Galois-descent step.

---

## 4. Minimal Missing Lemmas and Five Sharp Counterexamples

Even after reducing general connected reductive groups (via products, restriction of scalars, induced-torus $z$-extensions, and Theorems A–B above) to absolutely almost simple simply connected factors and tori, **exactly two missing lemmas** remain for a completely general finite-isogeny theorem across $\pi : \widetilde{G} = H_{\mathrm{der}} \times Z(H)^\circ \to H$:

> **Minimal Missing Lemma M1 (Exact-Lift Global Realization & Blasius–Wang Selection).**
> 1. *(Galois-to-automorphic):* Given a discrete tempered global parameter $\varphi_H : L_F \to {}^L H$ with pushforward $\widetilde{\varphi} = {}^L\pi \circ \varphi_H$ and cuspidal packet $\Pi_{\widetilde{\varphi}}^{\mathrm{cusp}}(\widetilde{G})$:
>    - *(Wang selection, only when $\Sha^1_\pi(F, \mu) \neq 0$):* Show that some $\widetilde{\sigma} \in \Pi_{\widetilde{\varphi}}^{\mathrm{cusp}}(\widetilde{G})$ has nonzero projection to $L^2_{\mathrm{cusp}}(\Gamma \backslash \widetilde{G}(\mathbb{A}_F))$ (equivalently, in the quasi-split multiplicity-one case, satisfies the global Whittaker criterion $W_{\psi_U^h}(R(\tilde g) f) = W_{\psi_U}(f)$ of Proposition 2.3).
>    - *(Blasius selection, needed even when $\Sha^1_\pi(F, \mu) = 0$!):* Among the cuspidal extensions $\pi_H$ of $\Pi_{\widetilde{\varphi}}^{\mathrm{cusp}}(\widetilde{G})$ to $H(\mathbb{A}_F)$ supplied by Labesse–Schwermer Thm. 5.2.2, show that **at least one** has **automorphic** local Satake discrepancy $(\mu_v)_v \in \operatorname{Hom}_{\mathrm{cont}}(H(\mathbb{A}_F)/(H(F)\pi(\widetilde{G}(\mathbb{A}_F))), \mathbb{C}^\times)$ relative to $\varphi_H$ (so twisting by $\mu^{-1}$ produces an actual cuspidal representation matching $\varphi_H$ itself, not merely $\widetilde{\varphi}$).
> 2. *(Automorphic-to-Galois, geometric $\ell$-adic version):* Given an $L$-algebraic cuspidal representation $\pi_H$ of $H(\mathbb{A}_F)$ whose pullback $\widetilde{\sigma}$ on $\widetilde{G}$ has geometric $\ell$-adic parameter $\widetilde{\varphi} : G_F \to {}^L\widetilde{G}(\overline{\mathbb{Q}}_\ell)$, construct a **de Rham (geometric)** lift $\varphi_H : G_F \to {}^L H(\overline{\mathbb{Q}}_\ell)$ matching $t(\pi_{H,v})$ at almost all places (bypassing Patrikis's mixed-parity obstruction in $H^2(G_F, \widehat{Q})$ and fixing the $\Sha^1(F, \widehat{\mu})$-ambiguity when $\Sha^2(F, \mu) \neq 0$).

> **Minimal Missing Lemma M2 (Local Enhancement Pullback & Global Pairing Compatibility).**
> 1. *(Local):* Solleveld's Conjecture 2 ([arXiv:1810.12693, p. 3](https://arxiv.org/pdf/1810.12693#page=3)) / Dillery's central-surjection functoriality ([arXiv:2312.09195, Conj. 3.17](https://arxiv.org/pdf/2312.09195#page=13)) for arbitrary supercuspidal representations across $\pi : \widetilde{G}(F_v) \to H(F_v)$ (beyond the already-proved cases: split principal series, unramified unipotents, inner $\mathrm{GL}_n/\mathrm{SL}_n/\mathrm{PGL}_n$, and quasi-split classical groups).
> 2. *(Global):* Compatibility of Kottwitz–Kaletha's global multiplicity pairing ([Kaletha, arXiv:1501.01667, Prop. 4.5.2](https://arxiv.org/pdf/1501.01667#page=69)) across $\pi$ with Labesse–Schwermer's restriction multiplicity formula ([Thm. 5.4.1](https://arxiv.org/pdf/1812.03033#page=13)), including Kaletha's balancing factor $\prod_v \langle z_{\mathrm{sc}, v}, \dot{y}'_v \rangle^{-1}$ when $H$ is non-simply-connected and fails the Hasse principle.

### Five Sharp Counterexamples to Overly Strong Versions

1. **Counterexample 1 (Wang $\mathrm{SL}_8 \to \mathrm{PGL}_8$ over $\mathbb{Q}(\sqrt{7})$ with $\omega_{\mathfrak{q}}$, §3.2–3.3):** Refutes *"local $\mu(\mathbb{A}_F)$-triviality + existence of an abstract admissible $H(\mathbb{A}_F)$-extension $\implies$ automorphic descent to $H$"*.
2. **Counterexample 2 ($\mathrm{SL}_8 \times \mathbb{G}_m \to \mathrm{GL}_8$ over $\mathbb{Q}(\sqrt{7})$ with $\sigma_0 \boxtimes \omega_{\mathfrak{q}}$, §3.3):** Refutes *"central-character agreement on $\mu(\mathbb{A}_F)$ is sufficient to descend cuspidal pairs from $H_{\mathrm{der}} \times Z(H)^\circ$ to $H$"*.
3. **Counterexample 3 (Blasius Heisenberg $\mathrm{SL}_3 \times \mathbb{G}_m \to \mathrm{GL}_3$ over $\mathbb{Q}$, [`split-sl.md`](./split-sl.md#why-the-global-twist-class-matters)):** Here $\Sha^1(\mathbb{Q}, \mu_3) = 0$ (zero Wang obstruction!), yet two globally non-conjugate $\mathrm{SL}_3(\mathbb{C})$-parameters $\rho_1, \rho_2$ produce $\Pi_1, \Pi_2$ on $\mathrm{GL}_3$ differing by a **non-automorphic** cubic idele character $\mu$ and sharing the exact same $\sigma$ on $\mathrm{SL}_3$. Refutes *"$\Sha^1(F, \mu) = 0$ ensures that Labesse–Schwermer's cuspidal extension $\pi_H$ matches $\varphi_H$ up to a global automorphic twist"* — proving that the Blasius selection clause of M1 is genuinely needed even when $\Sha^1(F, \mu) = 0$!
4. **Counterexample 4 (Labesse–Langlands 1979, $\mathrm{SL}_2 \to \mathrm{GL}_2$, [Labesse–Schwermer, Remark 5.3.5(1)](https://arxiv.org/pdf/1812.03033#page=13)):** For an endoscopic dihedral cusp $\Pi$ of $\mathrm{GL}_2$, half of the $\mathrm{GL}_2(\mathbb{A}_F)$-conjugates in $\Pi|_{\mathrm{SL}_2(\mathbb{A}_F)}$ are **non-automorphic** ($S_{\varphi_{\mathrm{GL}_2}}^{\mathrm{ad}} = \{1\} \subsetneq S_{\bar\varphi}^{\mathrm{ad}} = \mathbb{Z}/2\mathbb{Z}$). Refutes *"every local constituent of $\pi_H|_{\widetilde{G}}$ is globally automorphic"*.
5. **Counterexample 5 (Norm-one torus [`norm-one-torus.md`](./norm-one-torus.md) & Patrikis [arXiv:1306.1242, Cor. 5.10](https://arxiv.org/pdf/1306.1242#page=17)):** Refutes *"global dual parameters of $H$ are uniquely determined by local parameters"* (ambiguity $\Sha^1(F, \widehat{Z(H)^\circ})$ and $\Sha^1(F, \widehat{\mu})$) and *"Labesse's Weil-group lifting Theorem 7.1 automatically lifts geometric $\ell$-adic parameters to geometric parameters"*.

---

## 5. Reduction Status & Primary-Source Dependency Table

| Component of $H_{\mathrm{der}} \times Z(H)^\circ \to H$ | Status | Exact primary sources used | What remains open / conditional |
|---|---|---|---|
| $3 \times 3$ factorization $\widetilde{G} \hookrightarrow H_1 \twoheadrightarrow H$ (induced $T_0$) | **Proved unconditionally (§1.1)** | [Kottwitz 1982, Lemma 1.1]; [Kottwitz 1984, §1.8, Lemma 6.1](https://math.uchicago.edu/~drinfeld/langlands/Kottwitz.pdf#page=16) | None |
| $\Gamma / (\mu(\mathbb{A}_F)\widetilde{G}(F)) \cong \Sha^1_\pi(F, \mu)$ & integral lifting | **Proved unconditionally (§1.2)** | [Labesse–Schwermer, §5.1, Thm. 5.2.2](https://arxiv.org/pdf/1812.03033#page=10) + étale inflation–restriction | None |
| Exact duality $\Sha^1(\widehat{Z(H)^\circ}) \to \Sha^2(\widehat{\mu}) \twoheadrightarrow (\Gamma/\mu\widetilde{G}(F))^D \to 1$ | **Proved unconditionally (§1.3)** | Kneser–Harder–Chernousov; Poitou–Tate (Milne I.4.10); [Kottwitz 1984, (3.4.5.1), (4.2.2)](https://math.uchicago.edu/~drinfeld/langlands/Kottwitz.pdf#page=12) | None |
| Dynkin-type vanishing $\Sha^1(F, \mu) = 0$ (all single factors except $A_{n-1}, 8 \mid n$) | **Proved unconditionally (§1.4)** | Grunwald–Wang (Artin–Tate Ch. X); Sylow-cyclic Chebotarev + §6 exact check | Non-cyclic multi-factor diagonal $2$-group kernels checked case-by-case |
| Automorphic bijection $\mathrm{EH}_{\mathrm{cusp}}(H) \xrightarrow{\sim} \mathrm{AG}_{\mathrm{cusp}}(\widetilde{G})^{(\mu=1)}$ when $\Sha^1_\pi = 0$ | **Proved unconditionally (§2.1)** | [Labesse–Schwermer, Thm. 5.3.4, p. 12](https://arxiv.org/pdf/1812.03033#page=12) | Exact-lift selection (eliminating non-automorphic Blasius twists) = **M1(1)** |
| Quasi-split global Whittaker criterion for $\Gamma$-invariance | **Proved unconditionally (§2.3)** | [Labesse–Schwermer, Lemma 3.1.1, Thm. 5.2.2](https://arxiv.org/pdf/1812.03033#page=6) + induced $T_{\mathrm{der}}$ | Evaluating global Whittaker ratio from $\varphi_H$ = **M1(1)** |
| Dual Weil/WD parameter lifting $\widetilde{\varphi} \leadsto \varphi_1 \leadsto \varphi_H$ | **Proved for $W'_F$ (§2.2)** | [Labesse 1985, Thms. 6.4, 7.1, 8.1](https://www.numdam.org/item/CM_1985__55_2_163_0.pdf); [Kottwitz 1984, (1.8.1)] | Geometric $\ell$-adic lifting across Patrikis obstruction = **M1(2)** |
| Local enhancement pullback & disconnected centers | **Proved on broad classes (§2.5)** | [Solleveld, arXiv:1810.12693, Thm. 3, §8.3](https://arxiv.org/pdf/1810.12693#page=4); [Dillery, arXiv:2312.09195, §§3–4](https://arxiv.org/pdf/2312.09195#page=6) | General supercuspidal pullback functoriality = **M2(1)** |
| Global multiplicity formula comparison | **Proved conditionally (§2.5)** | [Labesse–Schwermer, Thm. 5.4.1](https://arxiv.org/pdf/1812.03033#page=13); [Kaletha, arXiv:1501.01667, Prop. 4.5.2](https://arxiv.org/pdf/1501.01667#page=69) | Endoscopic character identities + pairing compatibility = **M2(2)** |

---

## 6. Reproducible 100% Exact-Arithmetic Verification Script

Zero floating-point arithmetic. Verifies: (1) exact $\Sha^1_{\mathrm{cyc}}(G, \mu)$ for twisted $\mu_4^E$ (outer $D_{2k+1}/\mathrm{SU}_4$), triality $\mathrm{Spin}_8$ ($S_3$ on $\mathbb{F}_2^2$), Wang's $\mu_8$ on $V_4 = (\mathbb{Z}/8\mathbb{Z})^\times$ with exact cocycle `(0,0,4,4)`, and $V_4$ modules $R^1_{E/F}\mu_2$ and $(\operatorname{Res}_{E/F}\mu_2)/\mu_2$; (2) Wang's $2$-adic root $a_{\mathfrak{p}_2} = 1 + 3485\sqrt{7} \pmod{2^{12}}$ with $a_{\mathfrak{p}_2}^8 \equiv 16 \pmod{2^{12}}$ and $N(a_{\mathfrak{p}_2}) \equiv 2 \pmod{2^{12}}$, $(1+i)^8 = 16$ in $\mathbb{Q}(i)$, and $16 \in (\mathbb{Q}_p^\times)^8$ for all odd primes $p < 500$; and (3) all congruences for the explicit quadratic Wang Hecke character $\omega_{\mathfrak{q}}$ at $\mathfrak{q} = (113, \sqrt{7} - 32)$ proving $\omega_{\mathfrak{q}}|_{\mu_8(\mathbb{A}_F)} = \mathbf{1}$ and $\omega_{\mathfrak{q}}(a) = -1$.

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

# Twisted mu_4^E (outer D_{2k+1} / SU_4): Sha^1_cyc = 0
assert sha1_cyc(V4, mul_V4, [0,1,2,3], lambda a,b:(a+b)%4, lambda a:(-a)%4,
                lambda g,m: m if (g[0]+g[1])%2 == 0 else (-m)%4)[:2] == (4, 1)

# Triality Spin_8 center (S_3 on F_2^2): H^1 = 0, Sha^1_cyc = 0
S3 = [(0,1,2), (1,2,0), (2,0,1), (1,0,2), (0,2,1), (2,1,0)]
mul_S3 = lambda p, q: tuple(p[q[i]] for i in range(3))
M_D4 = [(0,0,0), (1,1,0), (1,0,1), (0,1,1)]
assert sha1_cyc(S3, mul_S3, M_D4, lambda u,v: tuple(a^b for a,b in zip(u,v)), lambda u: u,
                lambda p,m: tuple(m[p[i]] for i in range(3)))[:2] == (1, 1)

# Norm-one mu_2 and quotient (Res_{E/F} mu_2)/mu_2 for V_4: Sha^1_cyc = 0
M_R1 = [v for v in product([0,1], repeat=4) if sum(v) % 2 == 0]
assert sha1_cyc(V4, mul_V4, M_R1, lambda u,v: tuple(a^b for a,b in zip(u,v)), lambda u: u,
                lambda g,m: tuple(m[v4_idx[mul_V4(V4[i], g)]] for i in range(4)))[:2] == (2, 1)
M_Q = [(0, a, b, c) for a, b, c in product([0,1], repeat=3)]
norm_Q = lambda v: tuple(x ^ v[0] for x in v)
assert sha1_cyc(V4, mul_V4, M_Q, lambda u,v: norm_Q(tuple(a^b for a,b in zip(u,v))), lambda u: u,
                lambda g,m: norm_Q(tuple(m[v4_idx[mul_V4(V4[i], g)]] for i in range(4))))[:2] == (8, 1)

# Split mu_8 with Gal(F(zeta_8)/F) = (Z/8Z)^x = V_4 (Wang!): |Sha^1_cyc| = 2, cocycle (0,0,4,4)
G8 = [1, 3, 5, 7]
h1_w, sha_w, cocs_w = sha1_cyc(G8, lambda x,y: (x*y) % 8, list(range(8)),
                               lambda a,b: (a+b) % 8, lambda a: (-a) % 8, lambda g,m: (g*m) % 8)
assert (h1_w, sha_w) == (2, 2) and (0, 0, 4, 4) in cocs_w

# === 2. Exact Wang 2-adic, Q(i), and odd-prime arithmetic over F = Q(sqrt(7)) ===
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
assert (a_v2[0]*a_v2[0] - 7*a_v2[1]*a_v2[1]) % (1 << 12) == 2  # v_{p_2}(a_{p_2}) = 1

def mul_qi(x, y): return (x[0]*y[0] - x[1]*y[1], x[0]*y[1] + x[1]*y[0])
z = (1, 1)
for _ in range(3): z = mul_qi(z, z)
assert z == (16, 0)

def is_prime(n): return n >= 2 and all(n % d != 0 for d in range(2, int(n**0.5) + 1))
for p in range(3, 500):
    if is_prime(p):
        assert any(pow(x, 8, p) == 16 % p for x in range(1, p))

# === 3. Explicit quadratic Wang Hecke character omega_q at q = (113, sqrt(7) - 32) ===
p, r7 = 113, 32
assert is_prime(p) and p % 16 == 1 and (r7*r7) % p == 7
eps_mod, pi2_mod = (8 + 3*r7) % p, (3 + r7) % p
assert (pi2_mod * pi2_mod) % p == (2 * eps_mod) % p
assert pow(-1 % p, (p - 1) // 2, p) == 1 and pow(eps_mod, (p - 1) // 2, p) == 1
mu8 = [x for x in range(1, p) if pow(x, 8, p) == 1]
assert len(mu8) == 8 and all(pow(x, (p - 1) // 2, p) == 1 for x in mu8)
chi_pi2 = 1 if pow(pi2_mod, (p - 1) // 2, p) == 1 else -1
roots16 = [x for x in range(1, p) if pow(x, 8, p) == 16]
assert len(roots16) == 8
chi_aq_vals = {1 if pow(x, (p - 1) // 2, p) == 1 else -1 for x in roots16}
assert chi_pi2 == -1 and chi_aq_vals == {1} and chi_pi2 * 1 == -1

print("ALL EXACT COHOMOLOGY, WANG 2-ADIC, ODD-PRIME, AND EXPLICIT CHARACTER CHECKS PASSED.")
```
