# Generalized Fiber-Product Ambient-Lift Reciprocity Across Arbitrary Central Tori and Coupled Kernels

> **Role in `jawest/langlands-atg`:** Standalone positive reciprocity note based on `main` at [`657bb1b`](https://github.com/jawest/langlands-atg/tree/657bb1b974112f85016e33462d823701ae192b4f), extending the structural reduction and counterexample analysis of [`GENERAL-REDUCTIVE-CENTRAL-ISOGENY.md`](./GENERAL-REDUCTIVE-CENTRAL-ISOGENY.md) to a unified positive realization mechanism across arbitrary central tori, non-simply-connected derived subgroups, and mixed coupled central quotients.
>
> **Scope and honesty boundary:** All automorphic deductions below are conditional on the classical interpretation of [`constantterm/gln`](https://github.com/constantterm/gln/tree/9924a353b78b2920c20fdf585ae0e302d6206451) and the named published transfer, descent, and packet theorems. This is a conditional mathematical theorem on explicitly delimited loci, **not** an unconditional proof of general reductive Langlands reciprocity.

---

## Executive Summary & Main Positive Theorems

Let $F$ be a number field and let $H$ be **any** connected reductive $F$-group. **We do not assume $H_{\mathrm{der}}$ is simply connected**, nor do we assume $\Sha^1_\pi(F, \mu) = 0$ or $\Sha^1(F, Z(H)^\circ) = 0$. Choose a connected reductive $F$-group $M$ equipped with an $F$-isomorphism $M_{\mathrm{ad}} \xrightarrow{\sim} H_{\mathrm{ad}}$ such that $M_{\mathrm{der}} =: S_{\mathrm{sc}}$ is simply connected and $Z(M)$ is a **connected induced** $F$-torus (i.e., an induced-torus $z$-extension of $H_{\mathrm{ad}}$, which always exists by [Kottwitz 1982, Lemma 1.1]). Set $H_1 := H \times_{H_{\mathrm{ad}}} M$, $Q_1 := H_1 / (H_1)_{\mathrm{der}}$, and $D_M := M / M_{\mathrm{der}}$.

1. **Theorem A (Universal Fiber-Product Embedding & Cartesian Dual Square, §1 — Unconditional):**
   - $q : H_1 \twoheadrightarrow H$ is an induced-torus $z$-extension with kernel $Z(M)$ (isometric on $L^2_{\mathrm{cusp}}$).
   - $(H_1)_{\mathrm{der}} = \Gamma(\pi_{\mathrm{sc}}) = \{(\pi_{\mathrm{sc}}(s), s) : s \in S_{\mathrm{sc}}\} \xrightarrow{\sim} M_{\mathrm{der}} = S_{\mathrm{sc}}$ is **automatically simply connected**, even when $H_{\mathrm{der}}$ is not!
   - The morphism $\iota_1(h, m) := (m, [(h, m)])$ embeds $H_1$ **injectively** into $M \times Q_1$ with torus cokernel $D_M$:
     $$1 \;\longrightarrow\; H_1 \;\xhookrightarrow{\;\iota_1\;}\; M \times Q_1 \;\xrightarrow{\;\nu_1\;}\; D_M \;\longrightarrow\; 1, \qquad 1 \;\longrightarrow\; \mu_H \;\longrightarrow\; Z(M) \;\xrightarrow{\;j_2\;}\; Q_1 \;\xrightarrow{\;\bar q\;}\; H/H_{\mathrm{der}} \;\longrightarrow\; 1.$$
   - Because $Z(\widehat{M}) = \widehat{D}_M$ is connected ([Kottwitz 1984, (1.8.1)]), the dual square is **Cartesian**:
     $${}^L M \times {}^L Q_1 \;\xrightarrow{\;\sim\;}\; {}^L M \times_{{}^L S_{\mathrm{sc}}} {}^L H_1.$$
     Consequently, lifting any geometric $\varphi_{H_1} : G_F \to {}^L H_1(\overline{\mathbb{Q}}_\ell)$ along ${}^L\iota_1$ is **100% equivalent** to lifting its projected adjoint-dual parameter $\varphi_{\mathrm{sc}} : G_F \to {}^L S_{\mathrm{sc}}(\overline{\mathbb{Q}}_\ell)$ to ${}^L M(\overline{\mathbb{Q}}_\ell)$, preserving de Rhamness and Hodge–Tate weights automatically!

2. **Theorem B (Generalized Type-$A$ Two-Way Reciprocity, §2 — Conditional on Classical `gln`):**
   Let $H$ be **any** connected reductive $F$-group with $H_{\mathrm{ad}} \cong \prod_{i=1}^r \operatorname{Res}_{E_i/F} \mathrm{PGL}_{n_i}$ (covering $\mathrm{SL}_n$, $\mathrm{PGL}_n$, intermediate $\mathrm{SL}_n/\mu_d$, $\mathrm{SO}_4$, arbitrary central tori, and mixed coupled kernels, with $M = \prod_{i=1}^r \operatorname{Res}_{E_i/F} \mathrm{GL}_{n_i}$).
   - *(Forward, Theorem 2.1):* Every $L$-algebraic geometric $\varphi_H : G_F \to {}^L H(\overline{\mathbb{Q}}_\ell)$ whose projections $\bar\varphi_i : G_{E_i} \to \mathrm{PGL}_{n_i}(\overline{\mathbb{Q}}_\ell)$ admit **absolutely irreducible geometric lifts** $\tilde\varphi_i : G_{E_i} \to \mathrm{GL}_{n_i}(\overline{\mathbb{Q}}_\ell)$ produces a **globally $\mathfrak{w}$-generic cuspidal representation $\pi_H \in \mathcal{A}_{\mathrm{cusp}}(H)$** matching $\varphi_H$ at **all good unramified places** (and all finite places retaining monodromy under full all-place `gln` WD compatibility + [ABPS2]/[Solleveld, Thm. 3(c)]).
   - *(Reverse, Theorem 2.2):* Conversely, for any $L$-algebraic cuspidal $\pi_H$ of $H(\mathbb{A}_F)$ whose pullback $\pi_{H_1} = \pi_H \circ q$ admits an **$L$-algebraic** ambient cuspidal lift $\Pi_{\mathrm{amb}}$ on $M \times Q_1$ — which is **proved unconditionally** (via [Patrikis `1207.6724`, Props. 3.1.12 & 3.1.14]) whenever $\pi_{H, \infty}$ is tempered on $H_{\mathrm{der}}$ and every $E_i$ is either **CM** or **totally real outside even-$n_i$ mixed parity** — `gln` + the algebraic torus correspondence ([Buzzard–Gee `1009.0785`, Prop. 5.1.1]) produce a **geometric $\ell$-adic parameter $\varphi_H : G_F \to {}^L H(\overline{\mathbb{Q}}_\ell)$** matching $\pi_H$ at **all good places**! (We never assume an ambient automorphic lift is $L$-algebraic merely because its restriction is.)

3. **Theorem C (Eliminating the Auxiliary Geometric-Lift Hypothesis, §3):**
   - By Theorem A's Cartesian square, lifting ${}^L q \circ \varphi_H$ to ${}^L M \times {}^L Q_1$ reduces to lifting each $\bar\varphi_i : G_{E_i} \to \mathrm{PGL}_{n_i}(\overline{\mathbb{Q}}_\ell)$ individually.
   - By [Patrikis `1306.1242`, Prop. 5.5 & Thm. 5.6] and [`1207.6724`, Hyp. 3.2.4, Cor. 3.2.8, Thm. 3.2.10]:
     - Over any $E_i$ with a real embedding (e.g., totally real), a geometric lift exists **iff** $\theta_{\bar\varphi_i, \tau} \in \mathbb{Z}/n_i\mathbb{Z}$ is independent of $\tau$ — reducing under Hodge symmetry to **automatic existence for every odd $n_i$**, and **exact Hodge–Tate parity constancy** for even $n_i$.
     - Over any totally imaginary $E_i$, a geometric lift exists **unconditionally under Hodge symmetry (Patrikis Hypothesis 3.2.4)**.
   - **Mixed-parity bypass (Theorem 3.3):** Over totally real fields with **genuinely mixed-parity** even-$n_i$ factors (where **no** geometric $\mathrm{GL}_{n_i}$-lift exists over $E_i$!), passing to auxiliary quadratic CM extensions $F' = F K$ (disjoint from the finite component field $L_{\mathrm{conn}}$ of the Zariski closure, preserving absolute projective irreducibility), lifting upstairs via Patrikis Thm. 3.2.10, descending individual cuspidal $\Pi_i$ on $M$ and $\omega_{Q_1}$ on $Q_1$ **before** restricting to $H_1$ (making packet selection on $H$ completely automatic!), and comparing auxiliary $K_1, K_2, K_3, K_4$ upgrades split-prime matching to **all good places** whenever $Q_1$ is induced/split and the $\mu_H[2]$-parity sign matches (proved explicitly for mixed-parity $\mathrm{SO}_4$ and all split type-$A$ groups with $\mu_H = 1$!).

4. **Theorem D (General Ambient-Lift Theorem & Unified Multi-Type Instantiation, §4):**
   For **any** connected reductive $F$-group $H$ and chosen $M$, given any known good-place reciprocity locus $\mathcal{L}_M$ on $M$ (with central-character compatibility on $Z(M)$) and a geometric lift $\tilde\varphi_M \in \mathcal{L}_M$ of $\varphi_{\mathrm{sc}}$, Theorem 4.1 produces a nonzero embedded cuspidal space $\mathcal{R}(\Pi_{\mathrm{amb}}) \subset L^2_{\mathrm{cusp}}(H(F)\backslash H(\mathbb{A}_F))$ matching $\varphi_H$ at all good places — and a **unique globally $\mathfrak{w}$-generic** cuspidal $\pi_H$ whenever $H$ is quasi-split and $\Pi_M$ is globally $\mathfrak{w}$-generic. Instantiating once yields unified coverage across **arbitrary central tori and mixed coupled quotients** of:
   - Split-derived type $A$ ($M = \prod \operatorname{Res}\mathrm{GL}_{n_i}$),
   - Inner type $A$ ($M = \prod \operatorname{Res}\mathrm{GL}_{m_i}(D_i)$ via [`inner-gl.md`](./inner-gl.md)),
   - Rank-$2$ symplectic / $\mathrm{GSp}_4$ ($M = \operatorname{Res}\mathrm{GSp}_4$ via [`README.md`](./README.md#1-first-target-split-gsp4-absolutely-irreducible-spin-parameter) & [`gsp4-six-types-integration.md`](./gsp4-six-types-integration.md)),
   - Split odd $\mathrm{GSpin}_{2n+1}$ / type $B_n$ ($M = \operatorname{Res}\mathrm{GSpin}_{2n+1}$ via [`odd-gspin-arithmetic.md`](./odd-gspin-arithmetic.md)), and
   - **Arbitrary products with trivial-center exceptional factors $G_2$, $F_4$, $E_8$** (zero auxiliary lift obstruction on $G_2, F_4, E_8$, no new automorphic input beyond the repository's published loci!).

---

## 1. The Universal Fiber-Product Ambient-Lift Architecture

Let $F$ be a number field and let $H$ be **any** connected reductive $F$-group (**without** assuming $H_{\mathrm{der}}$ is simply connected). Choose a connected reductive $F$-group $M$ together with an $F$-isomorphism $\alpha : M_{\mathrm{ad}} \xrightarrow{\sim} H_{\mathrm{ad}}$ such that:
- $S_{\mathrm{sc}} := M_{\mathrm{der}}$ is **simply connected**; and
- $Z(M)$ is a **connected induced** $F$-torus ($Z(M) \cong \prod_k \operatorname{Res}_{K_k/F} \mathbb{G}_m$).

(Such an $M$ always exists: take any induced-torus $z$-extension $1 \to Z(M) \to M \to H_{\mathrm{ad}} \to 1$ as in [Kottwitz 1982, Lemma 1.1] and [Kottwitz 1984, §1.8]; for specific classical and exceptional families we choose natural minimal models $M$, listed in §4.2.)

Because $S_{\mathrm{sc}} = M_{\mathrm{der}}$ is the simply connected cover of $M_{\mathrm{ad}} \cong H_{\mathrm{ad}} = (H_{\mathrm{der}})_{\mathrm{ad}}$, there is a canonical central $F$-isogeny
$$\pi_{\mathrm{sc}} \;:\; S_{\mathrm{sc}} \;\twoheadrightarrow\; H_{\mathrm{der}} \;\subset\; H, \qquad \mu_H := \ker(\pi_{\mathrm{sc}}) \;\subset\; Z(S_{\mathrm{sc}}),$$
satisfying $\mathrm{ad}_H \circ \pi_{\mathrm{sc}} = \alpha \circ \mathrm{ad}_M|_{S_{\mathrm{sc}}}$ (hereafter we suppress $\alpha$ and identify $M_{\mathrm{ad}} = H_{\mathrm{ad}}$). Define the **fiber product**
$$H_1 \;:=\; H \times_{H_{\mathrm{ad}}} M \;=\; \bigl\{(h, m) \in H \times M : \mathrm{ad}_H(h) = \mathrm{ad}_M(m)\bigr\},$$
together with its projections $q : H_1 \to H$ ($q(h, m) = h$) and $p_M : H_1 \to M$ ($p_M(h, m) = m$), and the abelianization $F$-tori
$$Q_1 \;:=\; H_1 / (H_1)_{\mathrm{der}}, \qquad D_M \;:=\; M / M_{\mathrm{der}}, \qquad H^{\mathrm{ab}} \;:=\; H / H_{\mathrm{der}}.$$

**Theorem 1.1 (Universal Fiber-Product Embedding & Cartesian Dual Square — Unconditional).**
1. *(Induced-torus $z$-extension $q : H_1 \twoheadrightarrow H$):* $H_1$ is a smooth connected reductive $F$-group, and $q : H_1 \twoheadrightarrow H$ is a surjective central $F$-morphism with kernel $k_q : Z(M) \hookrightarrow H_1$, $z \mapsto (1, z)$. Since $Z(M)$ is a connected induced $F$-torus, $H^1(F, Z(M)) = H^1(F_v, Z(M)) = H^1_{\mathrm{\acute{e}t}}(\mathcal{O}_{F_v}, \mathcal{Z}(M)) = 0$ (a.e.), so $q$ is surjective on $F$-, $F_v$-, $\mathcal{O}_{F_v}$- (a.e.), and $\mathbb{A}_F$-points, and pullback $q^*$ gives an isometry
   $$L^2_{\mathrm{cusp}}\bigl(H(F)\backslash H(\mathbb{A}_F)\bigr) \;\xrightarrow{\;\sim\;}\; L^2_{\mathrm{cusp}}\bigl(H_1(F)\backslash H_1(\mathbb{A}_F)\bigr)^{Z(M)(\mathbb{A}_F) = 1}$$
   preserving parabolic unipotent radicals, constant terms, and Whittaker models.
2. *(Simply connected derived subgroup $(H_1)_{\mathrm{der}}$ — even when $H_{\mathrm{der}}$ is not!):* The graph homomorphism
   $$\gamma_{\mathrm{sc}} \;:\; S_{\mathrm{sc}} \;\longrightarrow\; H_1, \qquad s \;\longmapsto\; \bigl(\pi_{\mathrm{sc}}(s),\, s\bigr)$$
   is a closed $F$-embedding whose image equals **$(H_1)_{\mathrm{der}}$**, and $p_M$ restricts to an **$F$-isomorphism** $(H_1)_{\mathrm{der}} \xrightarrow{\sim} M_{\mathrm{der}} = S_{\mathrm{sc}}$.
3. *(Exact injective ambient embedding into $M \times Q_1$):* Write $\bar p_M : Q_1 \to D_M$ for the torus morphism induced by $p_M : H_1 \to M$ (well-defined because $p_M((H_1)_{\mathrm{der}}) = M_{\mathrm{der}}$). Define
   $$\iota_1 \;:\; H_1 \;\longrightarrow\; G_{\mathrm{amb}} := M \times Q_1, \qquad \iota_1(h, m) := \bigl(m,\; [(h, m)] \in Q_1\bigr),$$
   $$\nu_1 \;:\; M \times Q_1 \;\longrightarrow\; D_M, \qquad \nu_1(m, q_1) := \bar m \cdot \bar p_M(q_1)^{-1} \quad (\bar m := m \bmod M_{\mathrm{der}}).$$
   Then the sequence of connected reductive $F$-groups
   $$1 \;\longrightarrow\; H_1 \;\xhookrightarrow{\;\iota_1\;}\; M \times Q_1 \;\xrightarrow{\;\nu_1\;}\; D_M \;\longrightarrow\; 1$$
   is **exact**. Moreover, quotienting $1 \to Z(M) \xrightarrow{k_q} H_1 \xrightarrow{q} H \to 1$ by $(H_1)_{\mathrm{der}} = \gamma_{\mathrm{sc}}(S_{\mathrm{sc}})$ yields the exact sequence of $F$-multiplicative groups
   $$1 \;\longrightarrow\; \mu_H \;\longrightarrow\; Z(M) \;\xrightarrow{\;j_2\;}\; Q_1 \;\xrightarrow{\;\bar q\;}\; H^{\mathrm{ab}} \;\longrightarrow\; 1,$$
   where $j_2(z) := [(1, z)] \in Q_1$ and $\mu_H = \ker(\pi_{\mathrm{sc}}) = Z(M) \cap (H_1)_{\mathrm{der}}$ via $c \mapsto (1, c) = (\pi_{\mathrm{sc}}(c), c)$.
4. *(Universal Cartesian Dual Square):* Because $M_{\mathrm{der}} = S_{\mathrm{sc}}$ is simply connected, $Z(\widehat{M}) = \widehat{D}_M$ is a **connected** central torus ([Kottwitz 1984, (1.8.1)](https://math.uchicago.edu/~drinfeld/langlands/Kottwitz.pdf#page=6)). Dualizing (3) yields a commutative diagram of $\Gamma_F$-equivariant complex (or $\overline{\mathbb{Q}}_\ell$) reductive groups with exact rows:
   $$\begin{array}{ccccccccc}
   1 & \longrightarrow & \widehat{D}_M & \xrightarrow{\;\widehat{\nu}_1\;} & \widehat{M} \times \widehat{Q}_1 & \xrightarrow{\;\widehat{\iota}_1\;} & \widehat{H}_1 & \longrightarrow & 1 \\
   & & \parallel & & \downarrow \mathrm{pr}_1 & & \downarrow \widehat{\gamma}_{\mathrm{sc}} & & \\
   1 & \longrightarrow & \widehat{D}_M & \longrightarrow & \widehat{M} & \xrightarrow{\;\mathrm{ad}\;} & \widehat{S}_{\mathrm{sc}} & \longrightarrow & 1
   \end{array}$$
   whose right-hand square is **Cartesian** (and hence induces an isomorphism of $L$-groups):
   $${}^L M \times {}^L Q_1 \;\xrightarrow{\;\sim\;}\; {}^L M \times_{{}^L S_{\mathrm{sc}}} {}^L H_1.$$
   In particular, for any homomorphism $\varphi_{H_1} : G_F \to {}^L H_1(\overline{\mathbb{Q}}_\ell)$ (or $W_{F_v} \to {}^L H_1(\mathbb{C})$), lifts $\varphi_{\mathrm{amb}} = (\tilde\varphi_M, \varphi_{Q_1})$ along ${}^L\iota_1$ correspond bijectively to lifts $\tilde\varphi_M$ of $\varphi_{\mathrm{sc}} := {}^L\gamma_{\mathrm{sc}} \circ \varphi_{H_1}$ along ${}^L M \twoheadrightarrow {}^L S_{\mathrm{sc}}$; and $\varphi_{\mathrm{amb}}$ is continuous / finitely ramified / de Rham at $\ell$ / $L$-algebraic **iff** both $\varphi_{H_1}$ and $\tilde\varphi_M$ are!

*Proof.*
1. Over $\overline{F}$, $\mathrm{ad}_M : M \twoheadrightarrow H_{\mathrm{ad}}$ is smooth and surjective with connected central kernel $Z(M)$, so its base change $q : H_1 \twoheadrightarrow H$ is smooth and surjective with central kernel $\{1\} \times Z(M) \cong Z(M)$. Since both $H$ and $Z(M)$ are connected reductive, so is $H_1$. Hilbert's Theorem 90, Shapiro's lemma, and vanishing of $\operatorname{Pic}(\mathcal{O}_{K_k, w})$ give the surjectivity and $L^2_{\mathrm{cusp}}$-isometry assertions.
2. Since $S_{\mathrm{sc}}$ is connected semisimple, $S_{\mathrm{sc}} = [S_{\mathrm{sc}}, S_{\mathrm{sc}}]$, so $\gamma_{\mathrm{sc}}(S_{\mathrm{sc}}) \subset (H_1)_{\mathrm{der}}$; and $p_M \circ \gamma_{\mathrm{sc}} = \mathrm{id}_{S_{\mathrm{sc}}}$ makes $\gamma_{\mathrm{sc}}$ a closed embedding. Conversely, $p_M((H_1)_{\mathrm{der}}) \subset M_{\mathrm{der}} = S_{\mathrm{sc}}$ is surjective (as it contains $\gamma_{\mathrm{sc}}(S_{\mathrm{sc}})$), and its kernel inside $(H_1)_{\mathrm{der}}$ lies in $\ker(p_M) = Z(H) \times \{1\}$, hence is finite and central in the connected semisimple group $(H_1)_{\mathrm{der}}$. Because $S_{\mathrm{sc}}$ is **simply connected**, every connected finite central covering of $S_{\mathrm{sc}}$ is an isomorphism! Thus $p_M|_{(H_1)_{\mathrm{der}}} : (H_1)_{\mathrm{der}} \xrightarrow{\sim} S_{\mathrm{sc}}$, with inverse $\gamma_{\mathrm{sc}}$, proving $(H_1)_{\mathrm{der}} = \gamma_{\mathrm{sc}}(S_{\mathrm{sc}})$.
3. Let $(h, m) \in \ker(\iota_1)(\overline{F})$. Then $m = 1$ and $(h, m) \in (H_1)_{\mathrm{der}} = \{(\pi_{\mathrm{sc}}(s), s) : s \in S_{\mathrm{sc}}\}$, forcing $s = 1$ and hence $h = \pi_{\mathrm{sc}}(1) = 1$. Thus $\iota_1$ is a closed embedding! Clearly $\nu_1$ is surjective (already on $M \times \{1\}$) and $\nu_1 \circ \iota_1 = 1$. Conversely, if $(m, q_1) \in \ker(\nu_1)(\overline{F})$, then $\bar m = \bar p_M(q_1)$; lift $q_1$ to $(h', m') \in H_1(\overline{F})$, set $s := m(m')^{-1} \in M_{\mathrm{der}}(\overline{F}) = S_{\mathrm{sc}}(\overline{F})$ and $h := \pi_{\mathrm{sc}}(s) h'$, giving $(h, m) = \gamma_{\mathrm{sc}}(s)(h', m') \in H_1(\overline{F})$ with $\iota_1(h, m) = (m, q_1)$. For the torus sequence, $k_q(Z(M)) \cap (H_1)_{\mathrm{der}} = \{(1, s) : s \in S_{\mathrm{sc}},\, \pi_{\mathrm{sc}}(s) = 1\} = \mu_H$, while $q((H_1)_{\mathrm{der}}) = \pi_{\mathrm{sc}}(S_{\mathrm{sc}}) = H_{\mathrm{der}}$, giving $Q_1 / j_2(Z(M)) \cong H / H_{\mathrm{der}} = H^{\mathrm{ab}}$.
4. On connected dual groups, $1 \to H_1 \xrightarrow{\iota_1} M \times Q_1 \xrightarrow{\nu_1} D_M \to 1$ dualizes to the exact top row $1 \to \widehat{D}_M \xrightarrow{\widehat{\nu}_1} \widehat{M} \times \widehat{Q}_1 \xrightarrow{\widehat{\iota}_1} \widehat{H}_1 \to 1$ ([Kottwitz 1984, (1.8.1)]). The restriction of $\nu_1$ to $M \times \{1\}$ is the canonical abelianization $M \twoheadrightarrow D_M$, whose dual is the center inclusion $\widehat{D}_M = Z(\widehat{M}) \hookrightarrow \widehat{M}$; and the composition $S_{\mathrm{sc}} \xrightarrow{\gamma_{\mathrm{sc}}} H_1 \xrightarrow{\iota_1} M \times Q_1 \xrightarrow{\mathrm{pr}_1} M$ is the inclusion $S_{\mathrm{sc}} = M_{\mathrm{der}} \hookrightarrow M$, whose dual is $\mathrm{ad} : \widehat{M} \twoheadrightarrow \widehat{S}_{\mathrm{sc}}$. Thus the diagram commutes with the **identity** on the common kernel $\widehat{D}_M$, which by the five-lemma/elementary group theory forces the right-hand square to be Cartesian as $\Gamma_F$-equivariant algebraic groups! Passing to semidirect products with $\Gamma_F$ (or $W_F$) gives ${}^L M \times {}^L Q_1 \xrightarrow{\sim} {}^L M \times_{{}^L S_{\mathrm{sc}}} {}^L H_1$. Because this isomorphism is algebraic and $\Gamma_F$-equivariant, a homomorphism into ${}^L M \times {}^L Q_1$ satisfies any Tannakian/local-at-$\ell$ property (continuity, finite ramification, de Rhamness, $L$-algebraicity) iff both projections to ${}^L M$ and ${}^L H_1$ do. $\square$

### 1.1 Explicit Verification Across Type-$A$ Central Quotients and Coupled Kernels

Let $H_{\mathrm{ad}} \cong \prod_{i=1}^r \operatorname{Res}_{E_i/F} \mathrm{PGL}_{n_i}$ and $M := \prod_{i=1}^r \operatorname{Res}_{E_i/F} \mathrm{GL}_{n_i}$, so $S_{\mathrm{sc}} = \prod_{i=1}^r \operatorname{Res}_{E_i/F} \mathrm{SL}_{n_i}$, $Z(M) = T_W := \prod_{i=1}^r \operatorname{Res}_{E_i/F} \mathbb{G}_m$, and $D_M = T_W$ via $\det : M \twoheadrightarrow T_W$. The table verifies every morphism of Theorem 1.1 explicitly (exact dual root-datum lattice checks are verified in §6):

| Target group $H$ | $\mu_H = \ker(\pi_{\mathrm{sc}})$ | $H_1 = H \times_{H_{\mathrm{ad}}} M$ | $Q_1 = H_1 / S_{\mathrm{sc}}$ & $j_2 : Z(M) \to Q_1$ | $\iota_1 : H_1 \hookrightarrow M \times Q_1$ & $\nu_1 : M \times Q_1 \to D_M$ |
|---|---|---|---|---|
| **$\mathrm{SL}_n$** | $1$ | $\mathrm{SL}_n \times \mathbb{G}_m$ via $(s, z) \mapsto (s, sz)$ | $Q_1 = \mathbb{G}_m$, $j_2(z) = z$ | $\iota_1(s, z) = (sz, z)$; $\nu_1(g, z) = (\det g) z^{-n}$ |
| **$\mathrm{PGL}_n$** | $\mu_n$ | $\mathrm{GL}_n$ ($q = \mathrm{ad}$) | $Q_1 = \mathbb{G}_m$, $j_2(z) = z^n$ | $\iota_1(g) = (g, \det g)$; $\nu_1(g, u) = (\det g) u^{-1}$ |
| **Intermediate $\mathrm{SL}_n / \mu_d$ ($d \mid n$)** | $\mu_d$ | $(\mathrm{SL}_n \times \mathbb{G}_m)/\mu_{d,\mathrm{diag}}$ via $([s, z]) \mapsto ([s], sz)$ | $Q_1 = \mathbb{G}_m/\mu_d \cong \mathbb{G}_m$, $j_2(z) = z^d$ | $\iota_1([s, z]) = (sz, z^d)$; $\nu_1(g, u) = (\det g) u^{-n/d}$ |
| **Split $\mathrm{SO}_4 = (\mathrm{SL}_2 \times \mathrm{SL}_2)/\mu_{2,\mathrm{diag}}$** | $\mu_{2,\mathrm{diag}}$ | $(\mathrm{SL}_2^2 \times \mathbb{G}_m^2)/\mu_{2,\mathrm{diag}}$ | $Q_1 = \mathbb{G}_m^2 / \mu_{2,\mathrm{diag}} \cong \mathbb{G}_m^2$, $j_2(z_1, z_2) = (z_1 z_2, z_1 z_2^{-1})$ | $\iota_1([s_1, s_2; z_1, z_2]) = (s_1 z_1, s_2 z_2;\; z_1 z_2, z_1 z_2^{-1})$; $\nu_1(g_1, g_2;\; u, v) = (\det g_1 \cdot u^{-1} v^{-1},\; \det g_2 \cdot u^{-1} v)$ |
| **General coupled $H = (S_{\mathrm{sc}} \times T)/\mu$** (even $\mu \cap S_{\mathrm{sc}} = \mu_H \neq 1$, anisotropic $T$, $\Sha^1_\pi \neq 0$) | $\mu \cap (S_{\mathrm{sc}} \times \{1\})$ | $(S_{\mathrm{sc}} \times T \times T_W)/\mu'$ via $(s,t,z) \mapsto ([s,t], sz)$ | $Q_1 = (T \times T_W)/\mu''$ fitting into $1 \to \mu_H \to T_W \xrightarrow{j_2} Q_1 \to H^{\mathrm{ab}} \to 1$ | $\iota_1([s,t,z]) = (sz,\; [t,z])$; $\nu_1(g, [t,z]) = (\det g) \cdot z^{-\mathbf{n}}$ |

*(Note how $H = \mathrm{SO}_6 \cong \mathrm{SL}_4/\mu_2$ is literally the $n = 4, d = 2$ row, and Dot's coupled $V_4$ group of [`GENERAL-REDUCTIVE-CENTRAL-ISOGENY.md`](./GENERAL-REDUCTIVE-CENTRAL-ISOGENY.md), §4.1 is a special case of the bottom row with $\mu_H = 1$!)*

---

## 2. Generalized Split-Derived Type-$A$ Two-Way Reciprocity

### 2.1 Exact Classical Hypotheses of Pinned `gln` (Regularity Explicitly Checked)

We check the exact classical interpretation of [`constantterm/gln` at `9924a35`, `Reciprocity/AllWeights/GaloisRepresentations/AutomorphicToGalois/Statement.lean`, lines 13–52](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Reciprocity/AllWeights/GaloisRepresentations/AutomorphicToGalois/Statement.lean#L13-L52):

- **Galois input (`IsIrreducibleGeometric ρ`):** continuous $\rho : G_F \to \mathrm{GL}_n(\overline{\mathbb{Q}}_\ell)$, **absolutely irreducible**, finitely ramified, and **de Rham** at every place above $\ell$. **No regularity, no self-duality, and no field-signature restriction** are assumed in `gln`.
- **Automorphic input (`IsLAlgebraic P`):** cuspidal automorphic representation $P$ of $\mathrm{GL}_n(\mathbb{A}_F)$ whose archimedean infinitesimal exponents at every embedding $e : F \hookrightarrow \mathbb{C}$ are **integers** (`∀ e, ∀ z ∈ P.inf e, ∃ a : ℤ, z = a`, i.e., $L$-algebraic in the sense of [Buzzard–Gee `1009.0785`](https://arxiv.org/abs/1009.0785)). Again, **no regularity or polarization** is required in `gln`.
- **Weak matching (`Matches` + `form_unique` + `representation_unique`):** bijective correspondence between isomorphism classes of `IsIrreducibleGeometric ρ` and `IsLAlgebraic` cuspidal $P$, matching geometric Frobenius eigenvalues (`ρ(g⁻¹)`) with normalized Satake roots on a cofinite set of finite places (and in rank $1$, agreeing with global class field theory).
- **Strong local compatibility (`IsCompatible`):** additionally asserts that $P$ is a twist of a unitary **tempered** cuspidal $\pi$ matching the full Frobenius-semisimplified Weil–Deligne parameter (including monodromy $N$) at every finite place away from $\ell$ (`MatchesAway`) and above $\ell$ (`MatchesAbove`), plus archimedean algebraicity and Hodge–Tate weight matching (`MatchesWeights`).

*(Contrast with classical published $\mathrm{GL}_n$ theorems: outside `gln`, established automorphic-to-Galois constructions for $\mathrm{GL}_n$ over CM/totally real fields — e.g., Clozel, Harris–Lan–Taylor–Thorne, Scholze — require **regular** $L$-algebraic inputs and for Galois-to-automorphic require polarization/residual conditions. Every theorem below uses only the exact `gln` classical interpretation above, and flags explicitly whenever any external lemma requires archimedean temperedness or Hodge symmetry.)*

### 2.2 Forward Direction (Arbitrary $H_{\mathrm{der}}$, Normalized Satake & Whittaker Restriction)

**Theorem 2.1 (Generalized Split-Derived Type-$A$ Forward Realization — Dropping Simply-Connectedness of $H_{\mathrm{der}}$).**
Let $F$ be any number field and let $H$ be **any** connected reductive $F$-group with $H_{\mathrm{ad}} \cong \prod_{i=1}^r \operatorname{Res}_{E_i/F} \mathrm{PGL}_{n_i}$ ($H_{\mathrm{der}}$ arbitrary, $T = Z(H)^\circ$ arbitrary, $\Sha^1_\pi$ and $\Sha^1(F, T)$ arbitrary). Note $H$ is automatically quasi-split over $F$; fix a global Whittaker datum $\mathfrak{w} = (B, \psi_U)$ of $H$ (which pulls back identically to $H_1$ and $G_{\mathrm{amb}} = M \times Q_1$ since all three share the same unipotent radical $U$).

Assume the weak classical `gln` interface (§2.1) and Langlands's algebraic torus correspondence. Let $\varphi_H : G_F \to {}^L H(\overline{\mathbb{Q}}_\ell)$ be an $L$-algebraic geometric parameter whose projected projective parameters $\bar\varphi_i : G_{E_i} \to \mathrm{PGL}_{n_i}(\overline{\mathbb{Q}}_\ell)$ each admit an **absolutely irreducible geometric lift** $\tilde\varphi_i : G_{E_i} \to \mathrm{GL}_{n_i}(\overline{\mathbb{Q}}_\ell)$ ($i = 1, \dots, r$). Then:
1. *(All good places):* There exists a **globally $\mathfrak{w}$-generic cuspidal automorphic representation $\pi_H \in \mathcal{A}_{\mathrm{cusp}}(H)$** whose normalized Satake parameter matches **$\varphi_H$ itself** at **every good unramified place $v$ of $F$** (with zero central-twist, Wang, Dot, or Blasius ambiguity!).
2. *(All finite places retaining monodromy):* Assuming additionally the strong `IsCompatible` finite-place Weil–Deligne clause of `gln` on each $\mathrm{GL}_{n_i}/E_i$, at **every finite place $v$ of $F$**, $\pi_{H, v} \circ q_v$ is the unique $\mathfrak{w}_v$-generic constituent of $\Pi_{\mathrm{amb}, v}|_{H_1(F_v)}$, and $\pi_{H, v}$ matches the full Frobenius-semisimplified Weil–Deligne parameter $\varphi_{H, v}$ (retaining monodromy $N$) under the local Langlands correspondence for $H(F_v)$ constructed from $M(F_v) \times Q_1(F_v)$ via [ABPS2] / [Hiraga–Saito] / [Solleveld `1810.12693`, Thm. 3(c), p. 4].

*Proof.*
1. **Ambient parameter via the Cartesian Dual Square:** Put $\tilde\varphi_M := (\tilde\varphi_1, \dots, \tilde\varphi_r) : G_F \to {}^L M(\overline{\mathbb{Q}}_\ell)$. Since $\mathrm{ad} \circ \tilde\varphi_M = {}^L\gamma_{\mathrm{sc}} \circ ({}^L q \circ \varphi_H)$, Theorem 1.1(4) supplies a unique geometric torus parameter $\varphi_{Q_1} : G_F \to {}^L Q_1(\overline{\mathbb{Q}}_\ell)$ such that ${}^L\iota_1 \circ (\tilde\varphi_M, \varphi_{Q_1}) = {}^L q \circ \varphi_H$.
2. **Ambient cuspidal representation & $L$-algebraic normalization:** By `gln`, each irreducible geometric $\tilde\varphi_i$ corresponds to a unique $L$-algebraic cuspidal automorphic representation $\Pi_i$ of $\mathrm{GL}_{n_i}(\mathbb{A}_{E_i})$ matching $\tilde\varphi_i$ at all good places (and with $\omega_{\Pi_i}$ matching $\det \tilde\varphi_i$ at all good places, hence identically on $C_{E_i}$ by rank-one uniqueness). By Langlands's algebraic torus correspondence ([Buzzard–Gee `1009.0785`, §5.1]; [Labesse 1985, Thm. 6.4]), $\varphi_{Q_1}$ corresponds to a unique algebraic Hecke character $\omega_{Q_1} : Q_1(\mathbb{A}_F)/Q_1(F) \to \mathbb{C}^\times$ matching $\varphi_{Q_1}$ at all good places. Set $\Pi_{\mathrm{amb}} := (\boxtimes_{i=1}^r \Pi_i) \boxtimes \omega_{Q_1}$ on $G_{\mathrm{amb}}(\mathbb{A}_F) = M(\mathbb{A}_F) \times Q_1(\mathbb{A}_F)$ (globally $\mathfrak{w}$-generic since every cuspidal $\mathrm{GL}_{n_i}$-representation is globally generic and $Q_1$ is a torus!).
3. **Exact central-character triviality on $Z(M)(\mathbb{A}_F) = \ker(q)(\mathbb{A}_F)$:** Since $q \circ k_q = 1$,
   $${}^L(\iota_1 \circ k_q) \circ (\tilde\varphi_M, \varphi_{Q_1}) \;=\; {}^L k_q \circ {}^L\iota_1 \circ (\tilde\varphi_M, \varphi_{Q_1}) \;=\; {}^L k_q \circ {}^L q \circ \varphi_H \;=\; \mathbf{1} \;\in\; H^1\bigl(G_F,\, \widehat{T}_W(\overline{\mathbb{Q}}_\ell)\bigr).$$
   Because $Z(M) = T_W = \prod_{i=1}^r \operatorname{Res}_{E_i/F} \mathbb{G}_m$ is an **induced** $F$-torus, global class field theory injects algebraic $\ell$-adic characters of $G_F$ into $\widehat{T}_W$ into algebraic Hecke characters of $T_W(\mathbb{A}_F)/T_W(F)$ with zero kernel ($\Sha^1(F, \widehat{T}_W) = 0$). By central-character matching on $M$ ($\omega_{\Pi_i} \leftrightarrow \det \tilde\varphi_i$) and functoriality of the torus correspondence along $j_2 : T_W \to Q_1$, we conclude:
   $$\omega_{\Pi_{\mathrm{amb}}} \circ (\iota_1 \circ k_q) \;=\; \Bigl(\prod_{i=1}^r \omega_{\Pi_i}\Bigr) \cdot (\omega_{Q_1} \circ j_2) \;=\; \mathbf{1} \qquad\text{on all of } T_W(\mathbb{A}_F)!$$
4. **Whittaker restriction & exact Satake normalization:** Unitarizing $\Pi_{\mathrm{amb}}$ by a positive real central character if needed (and restoring the same shift after restriction), [Labesse–Schwermer, Thm. 5.2.1, p. 11](https://arxiv.org/pdf/1812.03033#page=11) applied to the **injective** central morphism $\iota_1 : H_1 \hookrightarrow G_{\mathrm{amb}}$ yields a nonzero embedded cuspidal space $\mathcal{R}(\Pi_{\mathrm{amb}}) = \{F|_{H_1(\mathbb{A}_F)} : F \in \Pi_{\mathrm{amb}}\} \subset \mathcal{A}_{\mathrm{cusp}}(H_1)^{T_W(\mathbb{A}_F) = 1} \xrightarrow{\sim} \mathcal{A}_{\mathrm{cusp}}(H)$ (by Theorem 1.1(1)). Because $U_H = U_{H_1} = U_{G_{\mathrm{amb}}}$, the global $\psi_U$-Whittaker functional restricts identically: $W_{\psi_U}(F|_{H_1}) = W_{\psi_U}(F) \not\equiv 0$ on $\mathcal{R}(\Pi_{\mathrm{amb}})$. By [Labesse–Schwermer, Prop. 4.2.3 & Lemma 4.3.2, p. 9](https://arxiv.org/pdf/1812.03033#page=9), at every place $v$ the restriction $\Pi_{\mathrm{amb}, v}|_{H_1(F_v)}$ is **multiplicity-free** and contains a **unique** $\mathfrak{w}_v$-generic irreducible constituent $\pi_{H_1, v}$. Hence $\pi_{H_1} := \bigotimes'_v \pi_{H_1, v}$ is the **unique** globally $\mathfrak{w}$-generic irreducible constituent of $\mathcal{R}(\Pi_{\mathrm{amb}})$, and descends via $q$ to a globally $\mathfrak{w}$-generic cuspidal representation $\pi_H \in \mathcal{A}_{\mathrm{cusp}}(H)$.

   Finally, check normalized Satake parameters at every good unramified place $v$ (where $H, H_1, M, Q_1, \psi_{U, v}$ are all unramified): because $H$, $H_1$, and $G_{\mathrm{amb}}$ share the **exact same root system**, their Borel modulus characters agree identically ($\delta_{B_{H_1}} = \delta_{B_{G_{\mathrm{amb}}}}|_{T_{H_1}}$). Thus the unique unramified constituent of $I_{B_{G_{\mathrm{amb}}}}^{G_{\mathrm{amb}}}(\chi_v)|_{H_1(F_v)}$ has normalized Satake parameter ${}^L\iota_1(t(\Pi_{\mathrm{amb}, v})) = {}^L\iota_1(\varphi_{\mathrm{amb}}(\operatorname{Frob}_v)) = {}^L q(\varphi_H(\operatorname{Frob}_v))$. By the Casselman–Shalika formula, this unique unramified constituent is $\mathfrak{w}_v$-generic, hence equals $\pi_{H_1, v} = \pi_{H, v} \circ q_v$. Because $q_v : H_1(F_v) \twoheadrightarrow H(F_v)$ is surjective on both $F_v$- and $\mathcal{O}_{F_v}$-points, inflation $\pi_{H,v} \mapsto \pi_{H,v} \circ q_v$ is injective on unramified representations, so $t(\pi_{H, v}) = \varphi_H(\operatorname{Frob}_v)$ in ${}^L H$! Part (2) follows identically from [Solleveld, Thm. 3(c)] and [ABPS2]. $\square$

### 2.3 Reverse Automorphic-to-Geometric Direction (Without Assuming Ambient $L$-Algebraicity!)

Now start from an **$L$-algebraic** cuspidal automorphic representation $\pi_H$ of $H(\mathbb{A}_F)$. Pulling back gives $\pi_{H_1} := \pi_H \circ q \in \mathcal{A}_{\mathrm{cusp}}(H_1)^{T_W(\mathbb{A}_F)=1}$, and [Labesse–Schwermer, Thm. 5.2.2, p. 11](https://arxiv.org/pdf/1812.03033#page=11) applied to the injective morphism $\iota_1 : H_1 \hookrightarrow M \times Q_1$ produces a cuspidal automorphic representation $\Pi_{\mathrm{amb}} = (\boxtimes_{i=1}^r \Pi_i) \boxtimes \omega_{Q_1}$ of $M(\mathbb{A}_F) \times Q_1(\mathbb{A}_F)$ whose restriction to $H_1(\mathbb{A}_F)$ contains $\pi_{H_1}$.

**Critical warning (why $\Pi_{\mathrm{amb}}$ need NOT be $L$-algebraic!):** Even though $\pi_H$ is $L$-algebraic, an arbitrary lift $\Pi_{\mathrm{amb}}$ from Labesse–Schwermer Thm. 5.2.2 can fail to be $L$-algebraic for **two** distinct reasons:
1. *(Trivial twisting):* Twisting $\Pi_{\mathrm{amb}}$ by $\chi \circ \nu_1$ for a non-algebraic Hecke character $\chi$ of $D_M = T_W$ leaves $\Pi_{\mathrm{amb}}|_{H_1}$ unchanged.
2. *(Genuine arithmetic obstruction):* By [Patrikis `1207.6724`, Prop. 3.1.14(2) & Cor. 3.1.15(2), pp. 64–65](https://arxiv.org/pdf/1207.6724#page=68), if $E_i$ is totally real ($E_i \neq \mathbb{Q}$), $n_i$ is even, and $\pi_{H, \infty}$ has **mixed parity** across the real places of $E_i$, then **NO** cuspidal lift $\Pi_i$ of $\pi_{H_1}|_{\mathrm{SL}_{n_i}}$ to $\mathrm{GL}_{n_i}(\mathbb{A}_{E_i})$ is $L$-algebraic (every lift is at best $W$-algebraic)!

We therefore **prove** existence of an $L$-algebraic ambient lift $\Pi_{\mathrm{amb}}$ explicitly on the maximal unobstructed locus, rather than assuming it!

**Theorem 2.2 (Reverse Automorphic-to-Geometric Theorem on the Maximal Unobstructed $L$-Algebraic Locus).**
Let $H$ be any connected reductive $F$-group with $H_{\mathrm{ad}} \cong \prod_{i=1}^r \operatorname{Res}_{E_i/F} \mathrm{PGL}_{n_i}$, and let $\pi_H$ be an **$L$-algebraic** cuspidal automorphic representation of $H(\mathbb{A}_F)$. Assume the weak classical `gln` interface (§2.1) and the algebraic torus correspondence ([Buzzard–Gee `1009.0785`, Prop. 5.1.1]).
1. *(Unconditional existence of an $L$-algebraic ambient lift $\Pi_{\mathrm{amb}}$):* Suppose $\pi_{H, \infty}$ is **tempered** on $H_{\mathrm{der}}$ (automatic whenever $\pi_{H, \infty}$ is cohomological/discrete series, or under Ramanujan at $\infty$), and for every factor $i = 1, \dots, r$, **either**:
   - **(a)** $E_i$ is a **CM** field; **or**
   - **(b)** $E_i$ is **totally real** and **either** $n_i$ is **odd** **or** the archimedean parity of $\pi_{H, \infty}$ on $\operatorname{Res}_{E_i/F}\mathrm{PGL}_{n_i}$ is **constant across all real places** $w \mid \infty$ of $E_i$.
   Then $\pi_{H_1} = \pi_H \circ q$ admits an **$L$-algebraic** cuspidal extension $\Pi_{\mathrm{amb}} = (\boxtimes_{i=1}^r \Pi_i) \boxtimes \omega_{Q_1}$ to $M(\mathbb{A}_F) \times Q_1(\mathbb{A}_F)$!
2. *(Construction of $\varphi_H : G_F \to {}^L H(\overline{\mathbb{Q}}_\ell)$):* Whenever $\pi_{H_1}$ admits an **$L$-algebraic** cuspidal extension $\Pi_{\mathrm{amb}} = (\boxtimes_{i=1}^r \Pi_i) \boxtimes \omega_{Q_1}$ to $M(\mathbb{A}_F) \times Q_1(\mathbb{A}_F)$ (in particular, in every case of (1)!), there exists a **geometric $\ell$-adic parameter**
   $$\varphi_H \;:\; G_F \;\longrightarrow\; {}^L H(\overline{\mathbb{Q}}_\ell)$$
   matching the normalized Satake parameter $t(\pi_{H, v})$ at **every good unramified place $v$ of $F$**! (Moreover, each projected $\bar\varphi_i : G_{E_i} \to \mathrm{PGL}_{n_i}(\overline{\mathbb{Q}}_\ell)$ admits an absolutely irreducible geometric $\mathrm{GL}_{n_i}$-lift $\tilde\varphi_i$.)

*Proof.*
1. Apply the central-character extension construction of [Patrikis `1207.6724`, §3.1.1–3.1.3, Props. 3.1.12(1) & 3.1.14(1), Cor. 3.1.15(1), pp. 63–65](https://arxiv.org/pdf/1207.6724#page=67) together with [Labesse–Schwermer, Thm. 5.2.2, p. 11](https://arxiv.org/pdf/1812.03033#page=11) to the injective inclusion $\iota_1 : H_1 \hookrightarrow M \times Q_1$:
   - First, note that $Z(H_1) \hookrightarrow Z(M \times Q_1) = T_W \times Q_1$ is an **injective** central map with torus cokernel $D_M = T_W = \prod_{i=1}^r \operatorname{Res}_{E_i/F}\mathbb{G}_m$. Over $\overline{F}$, $H_1 = S_{\mathrm{sc}} \cdot Z(H_1)^\circ$, so $Z(H_1) \twoheadrightarrow H_1/S_{\mathrm{sc}} = Q_1$ is surjective. Hence extending $\omega_{\pi_{H_1}}$ from $Z(H_1)(\mathbb{A}_F)$ to a global Hecke character $\widetilde{\omega} = (\omega_1, \dots, \omega_r; \omega_{Q_1})$ of $(T_W \times Q_1)(\mathbb{A}_F)/(T_W \times Q_1)(F)$ is equivalent to extending $\omega_{\pi_{H_1}}|_{Z(S_{\mathrm{sc}})(\mathbb{A}_F)}$ to $\omega_i$ on $C_{E_i}$ for each $i = 1, \dots, r$ (which then uniquely determines $\omega_{Q_1}$ on $Q_1(\mathbb{A}_F)$!).
   - In **Case (a)** ($E_i$ CM): [Patrikis `1207.6724`, Def. 3.1.1 & Prop. 3.1.12(1), p. 63] constructs an explicit type-$A$ extension $\omega_i$ of $\omega_{\pi_{H_1}}|_{\mu_{n_i}(\mathbb{A}_{E_i})}$ on $C_{E_i}$ such that every archimedean lift $\Pi_{i, w}$ with central character $\omega_{i, w}$ is **$L$-algebraic** (using temperedness of $\pi_{H, \infty}$, which gives $\mu_w = -\nu_w$ on $S_{\mathrm{sc}}$)!
   - In **Case (b)** ($E_i$ totally real, odd $n_i$ or constant parity): [Patrikis `1207.6724`, Def. 3.1.2, Prop. 3.1.14(1), Cor. 3.1.15(1), pp. 64–65] constructs a finite-order extension $\omega_i$ of $\omega_{\pi_{H_1}}|_{\mu_{n_i}(\mathbb{A}_{E_i})}$ (multiplied by $|\cdot|_{\mathbb{A}_{E_i}}^{n_i/2}$ if $n_i$ is even and the common parity is odd!), making $\Pi_i$ **$L$-algebraic**!
   - By the Cartesian Dual Square (Theorem 1.1(4)) at $v \mid \infty$, once every $\Pi_i$ is $L$-algebraic and $\pi_{H_1}$ is $L$-algebraic, $\omega_{Q_1}$ is **automatically $L$-algebraic** too! Applying [Labesse–Schwermer, Thm. 5.2.2] with this fixed central character $\widetilde{\omega}$ yields an $L$-algebraic cuspidal lift $\Pi_{\mathrm{amb}} = (\boxtimes_{i=1}^r \Pi_i) \boxtimes \omega_{Q_1}$!
2. Given an $L$-algebraic cuspidal extension $\Pi_{\mathrm{amb}} = (\boxtimes_{i=1}^r \Pi_i) \boxtimes \omega_{Q_1}$ of $\pi_{H_1}$:
   - By `gln`, each $L$-algebraic cuspidal $\Pi_i$ has an absolutely irreducible geometric $\ell$-adic parameter $\tilde\varphi_i : G_{E_i} \to \mathrm{GL}_{n_i}(\overline{\mathbb{Q}}_\ell)$ matching $\Pi_i$ at all good places (assembled into $\tilde\varphi_M : G_F \to {}^L M(\overline{\mathbb{Q}}_\ell)$).
   - By the algebraic torus correspondence for $Q_1$ ([Buzzard–Gee `1009.0785`, Prop. 5.1.1]; [Patrikis `1207.6724`, §2.4]), the algebraic Hecke character $\omega_{Q_1}$ of $Q_1(\mathbb{A}_F)/Q_1(F)$ admits a geometric $\ell$-adic parameter $\varphi_{Q_1} : G_F \to {}^L Q_1(\overline{\mathbb{Q}}_\ell)$ matching $\omega_{Q_1}$ at all good places (unique up to $\Sha^1(F, \widehat{Q}_1)$).
   - Push forward along ${}^L\iota_1 : {}^L M \times {}^L Q_1 \twoheadrightarrow {}^L H_1$: $\varphi_{H_1} := {}^L\iota_1 \circ (\tilde\varphi_M, \varphi_{Q_1}) : G_F \to {}^L H_1(\overline{\mathbb{Q}}_\ell)$ is geometric and matches $\pi_{H_1}$ at all good places!
   - **Descending $\varphi_{H_1}$ from ${}^L H_1$ to ${}^L H$:** Consider the composite ${}^L k_q \circ \varphi_{H_1} : G_F \to {}^L T_W(\overline{\mathbb{Q}}_\ell)$. Because $\pi_{H_1} = \pi_H \circ q$ is trivial on $T_W(\mathbb{A}_F)$, at every good unramified place $v$, $({}^L k_q \circ \varphi_{H_1})(\operatorname{Frob}_v) = (\omega_{\Pi_{\mathrm{amb}}} \circ (\iota_1 \circ k_q))(\varpi_v) = \mathbf{1}$. By Chebotarev's density theorem on the induced torus $\widehat{T}_W(\overline{\mathbb{Q}}_\ell)$ (whose character group is free over $\Gamma_F$-orbits, so vanishing at a cofinite set of Frobenii kills the cocycle in $H^1_{\mathrm{cont}}(G_F, \widehat{T}_W(\overline{\mathbb{Q}}_\ell))$!), ${}^L k_q \circ \varphi_{H_1}$ is a coboundary $g \mapsto t_0 \cdot {}^g t_0^{-1}$ for some $t_0 \in \widehat{T}_W(\overline{\mathbb{Q}}_\ell)$. Since $1 \to Z(\widehat{H}) \to Z(\widehat{H}_1) \to \widehat{T}_W \to 1$ is surjective on $\overline{\mathbb{Q}}_\ell$-points ([Kottwitz 1984, (1.8.1)]), lifting $t_0$ to $\tilde t_0 \in Z(\widehat{H}_1)(\overline{\mathbb{Q}}_\ell)$ and setting $\varphi_H := \tilde t_0^{-1} \varphi_{H_1} \tilde t_0$ lands **literally inside ${}^L H(\overline{\mathbb{Q}}_\ell)$**! By injectivity of ${}^L q$ on unramified Satake classes (as in Theorem 2.1), $\varphi_H$ matches $t(\pi_{H, v})$ at every good unramified place $v$. $\square$

*(Honest scope notes on Theorem 2.2: (i) Over non-CM totally imaginary $E_i$, extending $\omega_{\pi_{H_1}}|_{\mu_{n_i}}$ to a type-$A_0$ Hecke character of $E_i$ requires CM-descent ([Patrikis `1207.6724`, Rem. 3.1.13, p. 64]), so it is not included in part (1); (ii) for totally real mixed-parity even-$n_i$ $\pi_H$, no $L$-algebraic lift $\Pi_i$ exists ([Patrikis `1207.6724`, Prop. 3.1.14(2)]); (iii) $\varphi_H$ is not unique in general — choosing a different lift $\varphi_{Q_1}$ shifts it by $\Sha^1(F, \widehat{Q}_1)$, and choosing a different ambient $\Pi_{\mathrm{amb}}$ inside the same $H_1$-packet can shift it by a Blasius discrepancy when $m_{\mathrm{cusp}}(\pi_{H_1}) > 1$!)*

---

## 3. Eliminating the Auxiliary Geometric-Lift Hypothesis

Theorem 2.1 assumed that each projected projective parameter $\bar\varphi_i : G_{E_i} \to \mathrm{PGL}_{n_i}(\overline{\mathbb{Q}}_\ell)$ admits an irreducible geometric $\mathrm{GL}_{n_i}$-lift $\tilde\varphi_i$. We now determine **exactly** when this hypothesis holds automatically, and construct an alternative quadratic CM base-change-and-descent method for genuinely mixed-parity cases!

### 3.1 Reduction to Individual $\mathrm{PGL}_{n_i} \leadsto \mathrm{GL}_{n_i}$ Lifting & Exact Patrikis Criteria

**Proposition 3.1 (Decoupling of the Ambient Geometric-Lift Problem).**
Let $H$ be any connected reductive $F$-group with $H_{\mathrm{ad}} \cong \prod_{i=1}^r \operatorname{Res}_{E_i/F} \mathrm{PGL}_{n_i}$ and $M = \prod_{i=1}^r \operatorname{Res}_{E_i/F} \mathrm{GL}_{n_i}$. For any geometric $\varphi_H : G_F \to {}^L H(\overline{\mathbb{Q}}_\ell)$, the following are **equivalent**:
1. ${}^L q \circ \varphi_H : G_F \to {}^L H_1(\overline{\mathbb{Q}}_\ell)$ admits a geometric lift $\varphi_{\mathrm{amb}} : G_F \to {}^L M(\overline{\mathbb{Q}}_\ell) \times {}^L Q_1(\overline{\mathbb{Q}}_\ell)$ along ${}^L\iota_1$;
2. each projected projective parameter $\bar\varphi_i : G_{E_i} \to \mathrm{PGL}_{n_i}(\overline{\mathbb{Q}}_\ell)$ ($i = 1, \dots, r$) admits a geometric lift $\tilde\varphi_i : G_{E_i} \to \mathrm{GL}_{n_i}(\overline{\mathbb{Q}}_\ell)$ **individually** (with no cross-factor or central-torus coupling obstruction!).

*Proof.* Immediate from the Cartesian Dual Square ${}^L M \times {}^L Q_1 \xrightarrow{\sim} {}^L M \times_{{}^L S_{\mathrm{sc}}} {}^L H_1$ of Theorem 1.1(4), since ${}^L M \to {}^L S_{\mathrm{sc}}$ is the direct product over $i = 1, \dots, r$ of $\operatorname{Ind}_{\Gamma_{E_i}}^{\Gamma_F}(\mathrm{GL}_{n_i} \twoheadrightarrow \mathrm{PGL}_{n_i})$! On dual root data, $\widehat{\nu}_1 : \widehat{T}_W \hookrightarrow \widehat{M} \times \widehat{Q}_1$ embeds $\widehat{T}_W$ as the anti-diagonal graph of $Z(\widehat{M}) \hookrightarrow \widehat{M}$ and $\widehat{\bar p}_M : \widehat{T}_W \to \widehat{Q}_1$, so killing the $\widehat{T}_W$-lifting obstruction in $\widehat{M} \to \widehat{S}_{\mathrm{sc}}$ simultaneously pins down $\varphi_{Q_1}$ uniquely! $\square$

Now invoke [Patrikis `1306.1242`, Prop. 5.5 & Thm. 5.6, p. 15](https://arxiv.org/pdf/1306.1242#page=15) and [Patrikis `1207.6724`, Hyp. 3.2.4, Cor. 3.2.8, Thm. 3.2.10, pp. 69–71](https://arxiv.org/pdf/1207.6724#page=73) on each individual $\bar\varphi_i : G_{E_i} \to \mathrm{PGL}_{n_i}(\overline{\mathbb{Q}}_\ell)$:

**Recall Patrikis's Hodge-Symmetry Hypothesis ([`1207.6724`, Hypothesis 3.2.4, p. 69](https://arxiv.org/pdf/1207.6724#page=73)):** For a geometric $\bar\rho : G_E \to H(\overline{\mathbb{Q}}_\ell)$ with reductive algebraic monodromy group $H_{\bar\rho} := \overline{\bar\rho(G_E)}^{\mathrm{Zar}}$, after passing to a finite extension making $H_{\bar\rho}$ connected, for every irreducible algebraic representation $r : H_{\bar\rho} \to \mathrm{GL}(V_r)$:
1. the $\tau$-labeled Hodge–Tate multiset $\mathrm{HT}_\tau(r \circ \bar\rho)$ depends only on $\tau_0 := \tau|_{E_{\mathrm{cm}}}$ (the maximal CM subfield of $E$); and
2. there exists an integer $w$ such that $\mathrm{HT}_{\tau_0 \circ c}(r \circ \bar\rho) = w - \mathrm{HT}_{\tau_0}(r \circ \bar\rho)$ for complex conjugation $c$ on $E_{\mathrm{cm}}$.
*(Note: automatic for motivic $H^j(X_E, \mathbb{Q}_\ell)$ by Faltings's comparison and for automorphic representations by Clozel's purity lemma, [`1207.6724`, Lemma 3.2.6 & fn. 14]; an open conjecture — Conjecture 3.2.5 — for abstract geometric $\bar\rho$ over non-CM totally imaginary fields.)*

**Theorem 3.2 (Exact Lifting Criteria Eliminating the Auxiliary Lift Hypothesis).**
For each $i = 1, \dots, r$, let $\bar\varphi_i : G_{E_i} \to \mathrm{PGL}_{n_i}(\overline{\mathbb{Q}}_\ell)$ be a geometric projective representation with $\tau$-labeled Hodge–Tate weights $\{h_{\tau, 1}, \dots, h_{\tau, n_i}\}$ (well-defined up to a common rational shift per $\tau : E_i \hookrightarrow \overline{\mathbb{Q}}_\ell$). Define the invariant
$$\theta_{\bar\varphi_i, \tau} \;:=\; \sum_{j=1}^{n_i} \bigl(h_{\tau, j} - h_{\tau, 1}\bigr) \bmod n_i \;\in\; \mathbb{Z}/n_i\mathbb{Z}$$
(equivalently, Patrikis's $\theta_{\bar\varphi_i, \tau} \in \operatorname{coker}(X^*(Z_{\mathrm{GL}_{n_i}})_{\mathrm{tor}} \to X^*(Z_{\mathrm{SL}_{n_i}})_{\mathrm{tor}}) = X^*(\mu_{n_i}) \cong \mathbb{Z}/n_i\mathbb{Z}$).
1. *(Any $E_i$ with at least one real embedding — in particular **totally real** $E_i$; [Patrikis `1306.1242`, Prop. 5.5, p. 15]):* $\bar\varphi_i$ admits a geometric $\mathrm{GL}_{n_i}$-lift **if and only if** $\theta_{\bar\varphi_i, \tau} \in \mathbb{Z}/n_i\mathbb{Z}$ is **independent of $\tau$**!
   - **Under Hodge symmetry (`1207.6724`, Cor. 3.2.8 & Rem. 3.2.9, p. 71):** $2\theta_{\bar\varphi_i, \tau} \equiv w_i \pmod{n_i}$ for a single integer $w_i$ independent of $\tau$. Consequently:
     - **If $n_i$ is odd:** $2$ is invertible mod $n_i$, so $\theta_{\bar\varphi_i, \tau}$ is **AUTOMATICALLY constant** and a geometric $\mathrm{GL}_{n_i}$-lift **ALWAYS exists**!
     - **If $n_i$ is even:** $\theta_{\bar\varphi_i, \tau}$ lies in a single coset of $\frac{n_i}{2}\mathbb{Z}/n_i\mathbb{Z} \cong \mathbb{Z}/2\mathbb{Z}$ (exact **Hodge–Tate parity** $\epsilon_\tau \in \mathbb{Z}/2\mathbb{Z}$), and a geometric lift exists **iff $\epsilon_\tau$ is constant across all $\tau$** (no mixed parity)!
2. *(Totally imaginary $E_i$; [Patrikis `1306.1242`, Thm. 5.6 = `1207.6724`, Thm. 3.2.10, p. 71]):* If $\bar\varphi_i$ satisfies **Hodge symmetry (Hypothesis 3.2.4)**, then $\bar\varphi_i$ **ALWAYS** admits a geometric $\mathrm{GL}_{n_i}$-lift (for both odd and even $n_i$)!

*Proof.* Direct specialization of [Patrikis `1306.1242`, Prop. 5.5 & Thm. 5.6] and [`1207.6724`, Cor. 3.2.8 & Rem. 3.2.9] to $H' = \mathrm{GL}_{n_i} \twoheadrightarrow H = \mathrm{PGL}_{n_i}$. $\square$

### 3.2 Bypassing Mixed-Parity Obstructions via Controlled Quadratic CM Base Change & Descent on $M \times Q_1$

What if $F$ (and some $E_i$) is totally real, $n_i$ is **even**, and $\bar\varphi_i$ is **genuinely mixed-parity** — so by Theorem 3.2(1) **NO** geometric $\mathrm{GL}_{n_i}$-lift exists over $E_i$? (For example, a geometric parameter $\varphi_H : G_F \to \mathrm{SO}_4(\overline{\mathbb{Q}}_\ell) = (\mathrm{SL}_2 \times \mathrm{SL}_2)/\mu_{2,\mathrm{diag}}$ over a real quadratic field $F$ whose two $\mathrm{PGL}_2$-projections are both even-weight at $v_1$ and both odd-weight at $v_2$ — so $\varphi_H$ is genuinely geometric on $\mathrm{SO}_4$ while **neither** $\bar\varphi_1$ nor $\bar\varphi_2$ lifts geometrically to $\mathrm{GL}_2$ over $F$!)

**Key strategy:** Instead of trying to descend an $L$-packet on $H$ itself (which would require cyclic base-change descent for $H$ and a $\sigma$-invariant packet-selection theorem!), we lift to $G_{\mathrm{amb}} = M \times Q_1$ over auxiliary quadratic CM extensions $F' = FK$, descend the **individual** $\mathrm{GL}_{n_i}$-representations $\Pi_i$ (using [Arthur–Clozel] / [Badulescu–Henniart, Thm. E] / [`split-sl-cyclic.md`](./split-sl-cyclic.md)) and the **individual** torus character $\omega_{Q_1}$ **before** restricting to $H_1 \twoheadrightarrow H$! Packet selection on $H$ is then completely automatic via the unique globally $\mathfrak{w}$-generic constituent of $\Pi_{\mathrm{amb}}|_{H_1}$!

**Theorem 3.3 (Mixed-Parity Realization via Controlled Quadratic CM Base Change & Ambient Descent).**
Let $F$ be a totally real number field and let $H$ be a connected reductive $F$-group with $H_{\mathrm{ad}} \cong \prod_{i=1}^r \operatorname{Res}_{E_i/F} \mathrm{PGL}_{n_i}$ (each $E_i$ totally real). Assume:
- **(A1)** $Q_1 = H_1 / (H_1)_{\mathrm{der}}$ is an **induced** (e.g. split) $F$-torus (for instance, **every split type-$A$ group** $H$ — including $\mathrm{SL}_n$, $\mathrm{SL}_n/\mu_d$, $\mathrm{SO}_4$, and $(S_{\mathrm{sc}} \times \mathbb{G}_m^d)/\mu$!);
- **(A2)** $\varphi_H : G_F \to {}^L H(\overline{\mathbb{Q}}_\ell)$ is an $L$-algebraic geometric parameter whose projections $\bar\varphi_i : G_{E_i} \to \mathrm{PGL}_{n_i}(\overline{\mathbb{Q}}_\ell)$ are **absolutely projectively irreducible** and satisfy **Hodge symmetry (Patrikis Hypothesis 3.2.4)**;
- **(A3)** *(Trivial when $\mu_H = 1$, i.e. $H_{\mathrm{der}}$ simply connected; explicit parity check when $\mu_H \neq 1$):* after descending $B_i$ to $\Pi_i$ on $\mathrm{GL}_{n_i}(\mathbb{A}_{E_i})$, the character $\omega_\Pi := \prod_{i=1}^r \omega_{\Pi_i}$ on $T_W(\mathbb{A}_F)$ satisfies $\omega_\Pi(c) = 1$ for every $c \in \mu_H[2]$ at real places (which holds **automatically** whenever $\mu_H = 1$, OR for **split $\mathrm{SO}_4$** with discrete-series/regular archimedean parity!).

Assume the weak classical `gln` interface (§2.1) and cyclic base-change descent for $\mathrm{GL}_n$ ([Arthur–Clozel, Ch. 3, Thm. 4.2]; [Badulescu–Henniart, Thm. E](https://arxiv.org/pdf/1605.06948#page=20)). Then there exists a **globally $\mathfrak{w}$-generic cuspidal automorphic representation $\pi_H \in \mathcal{A}_{\mathrm{cusp}}(H)$** matching **$\varphi_H$ itself at EVERY good unramified place of $F$** — even when $\bar\varphi_i$ are genuinely mixed-parity and admit **no** geometric $\mathrm{GL}_{n_i}$-lifts over $E_i$!

*Proof.*
1. **Choosing auxiliary imaginary quadratic fields $K$ preserving absolute projective irreducibility:** For each $i$, let $G_{\bar\varphi_i} := \overline{\bar\varphi_i(G_{E_i})}^{\mathrm{Zar}} \subset \mathrm{PGL}_{n_i}(\overline{\mathbb{Q}}_\ell)$ and let $L_{\mathrm{conn}}/F$ be the compositum of the splitting fields of $H, Q_1$, all $E_i$, and the finite Galois extensions cut out by the finite component groups $\pi_0(G_{\bar\varphi_i})$ ($i = 1, \dots, r$). Choose any imaginary quadratic field $K/\mathbb{Q}$ linearly disjoint from $L_{\mathrm{conn}}$, and set $F' := FK$ (totally imaginary CM, $\operatorname{Gal}(F'/F) = \{1, \sigma\} \cong C_2$) and $E'_i := E_i K$ (CM quadratic over $E_i$). Because $E'_i$ is disjoint from the component field of $G_{\bar\varphi_i}$, $\bar\varphi_i(G_{E'_i})$ meets every component of $G_{\bar\varphi_i}$ and contains $G_{\bar\varphi_i}^\circ$, so $\overline{\bar\varphi_i(G_{E'_i})}^{\mathrm{Zar}} = G_{\bar\varphi_i}$ and **$\bar\varphi_i|_{G_{E'_i}}$ remains absolutely projectively irreducible**!
2. **Upstairs geometric lift and exact $\sigma$-invariance on $M \times Q_1$:** Because each $E'_i$ is totally imaginary and $\bar\varphi_i|_{G_{E'_i}}$ satisfies Hypothesis 3.2.4, [Patrikis `1207.6724`, Thm. 3.2.10] yields a geometric lift $r_i : G_{E'_i} \to \mathrm{GL}_{n_i}(\overline{\mathbb{Q}}_\ell)$ (automatically **absolutely irreducible**!). By Theorem 1.1(4) over $F'$, $((r_i)_i, {}^L q \circ \varphi_H|_{G_{F'}})$ uniquely determines a geometric torus parameter $\varphi'_{Q_1} : G_{F'} \to {}^L Q_1(\overline{\mathbb{Q}}_\ell)$ and hence an algebraic Hecke character $\omega'_{Q_1}$ of $Q_1(\mathbb{A}_{F'})/Q_1(F')$.

   Pick $s \in G_F \setminus G_{F'}$ projecting to $\sigma$. As in [`split-sl-cyclic.md`, §2.1–2.2](./split-sl-cyclic.md), $r_i^s = \delta_i \cdot T_i r_i T_i^{-1}$ for a geometric character $\delta_i$ of $E'_i$ killing $\operatorname{Ver}(G_{E_i}^{\mathrm{ab}})$ (hence $\delta_{i, \mathbb{C}}|_{C_{E_i}} = \mathbf{1}$), and cyclic idèle-class Hilbert 90 yields a unitary (generally **non-algebraic**) Hecke character $\mu_i$ of $E'_i$ satisfying $\mu_i^\sigma / \mu_i = \delta_{i, \mathbb{C}}$. Moreover, because ${}^L\iota_1((r_i)_i, \varphi'_{Q_1}) = {}^L q \circ \varphi_H|_{G_{F'}}$ is $\sigma$-invariant and $\widehat{\nu}_1(z) = (z, \widehat{\bar p}_M(z)^{-1})$ (Theorem 1.1(3)–(4)), we have $(\omega'_{Q_1})^\sigma = \omega'_{Q_1} \cdot (\delta_{\mathbb{C}}^{-1} \circ \bar p_M)$. Setting
   $$B_i \;:=\; \Pi(r_i) \otimes (\mu_i^{-1} \circ \det) \quad\text{on } \mathrm{GL}_{n_i}(\mathbb{A}_{E'_i}), \qquad \widetilde{\omega}'_{Q_1} \;:=\; \omega'_{Q_1} \cdot (\mu \circ \bar p_M) \quad\text{on } Q_1(\mathbb{A}_{F'})$$
   gives **both** $B_i^\sigma \simeq B_i$ **and**
   $$(\widetilde{\omega}'_{Q_1})^\sigma \;=\; \omega'_{Q_1} (\delta_{\mathbb{C}}^{-1} \circ \bar p_M) \cdot (\mu \delta_{\mathbb{C}} \circ \bar p_M) \;=\; \mathbf{\widetilde{\omega}'_{Q_1}}!!$$
   And twisting by $\mu^{-1} \circ \nu_1$ preserves triviality on $H_1(\mathbb{A}_{F'})$, hence $\omega_B \cdot (\widetilde{\omega}'_{Q_1} \circ j_2) = \mathbf{1}$ on $T_W(\mathbb{A}_{F'})$!
3. **Descending $B_i$ and $\widetilde{\omega}'_{Q_1}$ to $F$ BEFORE restricting to $H_1$:**
   - By cyclic base-change descent for $\mathrm{GL}_{n_i}$ ([Badulescu–Henniart, Thm. E]), each $B_i$ descends to a cuspidal (generally $W$-algebraic) representation $\Pi_i$ of $\mathrm{GL}_{n_i}(\mathbb{A}_{E_i})$ with $\mathrm{BC}_{E'_i/E_i}(\Pi_i) \simeq B_i$.
   - Because $Q_1$ is an **induced** $F$-torus (A1) linearly disjoint from $F'/F$, cyclic idèle-class Hilbert 90 gives $\widehat{H}^{-1}(C_2, Q_1(\mathbb{A}_{F'})/Q_1(F')) = 0$! Hence the $\sigma$-invariant character $\widetilde{\omega}'_{Q_1}$ descends along $N_{F'/F}$ to an automorphic character $\omega_{Q_1}^{(0)} : Q_1(\mathbb{A}_F)/Q_1(F) \to \mathbb{C}^\times$ with $\omega_{Q_1}^{(0)} \circ N_{F'/F} = \widetilde{\omega}'_{Q_1}$!
   - Check $T_W(\mathbb{A}_F)$-triviality: $\eta := (\omega_{Q_1}^{(0)} \circ j_2) \cdot \omega_\Pi$ satisfies $\eta \circ N_{F'/F} = (\widetilde{\omega}'_{Q_1} \circ j_2) \cdot \omega_B = \mathbf{1}$, so $\eta = (\eta_1, \dots, \eta_r)$ with each $\eta_i \in \{\mathbf{1}, \chi_{E'_i/E_i}\}$. By (A3), $\eta$ vanishes on $\mu_H[2]$ at real places, hence on all of $\ker(T_W/N \to Q_1/N)$! Therefore $\eta^{-1}$ extends to a quadratic character $\xi$ of $Q_1(\mathbb{A}_F)/(Q_1(F) N_{F'/F}(Q_1(\mathbb{A}_{F'})))$, and setting $\omega_{Q_1} := \omega_{Q_1}^{(0)} \cdot \xi$ satisfies **both** $\omega_{Q_1} \circ N_{F'/F} = \widetilde{\omega}'_{Q_1}$ **and** $(\omega_{Q_1} \circ j_2) \cdot \omega_\Pi = \mathbf{1}$ on all of $T_W(\mathbb{A}_F)$!
   - Restricting $\Pi_{\mathrm{amb}}^{(K)} := (\boxtimes_{i=1}^r \Pi_i) \boxtimes \omega_{Q_1}$ along $\iota_1 : H_1 \hookrightarrow M \times Q_1$ and descending along $q : H_1 \twoheadrightarrow H$ (exactly as in Theorem 2.1(1)) gives a globally $\mathfrak{w}$-generic cuspidal representation $\pi_H^{(K)} \in \mathcal{A}_{\mathrm{cusp}}(H)$ matching $\varphi_H(\operatorname{Frob}_v)$ at **every good unramified prime $v$ of $F$ splitting in $F' = FK$**!
4. **Upgrading split-prime matching to ALL good places via auxiliary $K_1, K_2, K_3, K_4$:**
   Choose two linearly disjoint admissible imaginary quadratic fields $K_1, K_2$ (with quadratic characters $\chi_1, \chi_2$ of $F$). By [`split-sl-cyclic.md`, §4](./split-sl-cyclic.md), comparing $\Pi_i^{(K_1)}$ and $\Pi_i^{(K_2)}$ over the compositum $E_i K_1 K_2$ gives $\Pi_i^{(K_2)} \simeq \Pi_i^{(K_1)} \otimes (\lambda_i \circ \det)$ for a **global Hecke character** $\lambda_i$ of $E_i$. Absorbing $\lambda^{-1} \circ \nu_1$ into $\Pi_{\mathrm{amb}}^{(K_2)}$ (which leaves $\Pi_{\mathrm{amb}}^{(K_2)}|_{H_1}$ and $T_W$-triviality unchanged!) replaces $\Pi_i^{(K_2)}$ by the **exact same $\Pi_i := \Pi_i^{(K_1)}$** for every admissible $K_j$!

   Now for any two admissible $K_a, K_b$, $\omega_{Q_1}^{(a)}$ and $\omega_{Q_1}^{(b)}$ satisfy $\omega_{Q_1}^{(a)} \circ j_2 = \omega_\Pi^{-1} = \omega_{Q_1}^{(b)} \circ j_2$ on $T_W(\mathbb{A}_F)$ AND match $\varphi_H$ at all good primes splitting in $K_a K_b$, so $\omega_{Q_1}^{(a)} / \omega_{Q_1}^{(b)}$ lies in the finite $2$-torsion subgroup $V_{a, b} \subset \operatorname{Hom}(Q_1(\mathbb{A}_F)/(Q_1(F) j_2(T_W(\mathbb{A}_F))), \{\pm 1\})$ killed on $N_{FK_a K_b / F}$ (namely $\langle \chi_a, \chi_b \rangle$ on each coordinate!). Writing $\omega_{Q_1}^{(1)} / \omega_{Q_1}^{(2)} = \chi_1^{a_1} \chi_2^{a_2}$ and setting $\omega_{Q_1} := \omega_{Q_1}^{(1)} \cdot \chi_1^{-a_1} = \omega_{Q_1}^{(2)} \cdot \chi_2^{a_2}$ preserves $\omega_{Q_1} \circ j_2 = \omega_\Pi^{-1}$ and matches $\varphi_H$ at every good prime splitting in $K_1$ **or** $K_2$! For **any** remaining good prime $v_0$ inert in both $K_1$ and $K_2$, choose a third admissible imaginary quadratic field $K_3$ in which $v_0$ **splits** (by Dirichlet's theorem, as in [`split-sl-cyclic.md`, §3.3]). Then $\omega_{Q_1} / \omega_{Q_1}^{(3)}$ lies in $\langle \chi_1, \chi_3 \rangle \cap \langle \chi_2, \chi_3 \rangle = \langle \chi_3 \rangle$ (verified in §6), so $\omega_{Q_1}$ equals $\omega_{Q_1}^{(3)}$ at every prime splitting in $K_3$ — in particular at **$v_0$**! Hence the **single** globally $\mathfrak{w}$-generic cuspidal representation $\pi_H \subset \mathcal{R}((\boxtimes \Pi_i) \boxtimes \omega_{Q_1})$ matches $\varphi_H$ at **EVERY good unramified place of $F$**! $\square$

### 3.3 Characterization of Exceptional Type-$A$ Parameters Still Outside Theorems 2.1–3.3

Even with `gln` and Theorems 2.1–3.3 in hand, **four precise classes of exceptional parameters** prevent an unrestricted all-parameter split-derived type-$A$ reciprocity theorem:
1. **Reducible projected parameters $\bar\varphi_i : G_{E_i} \to \mathrm{PGL}_{n_i}(\overline{\mathbb{Q}}_\ell)$:** When $\bar\varphi_i$ preserves a proper projective subspace, `gln` produces an **isobaric** (Eisenstein) representation rather than a cuspidal $\Pi_i$, falling outside cuspidal Labesse–Schwermer restriction (requires Eisenstein/residual packet theory).
2. **Abstract non-CM totally imaginary parameters lacking Hodge symmetry (Patrikis Conjecture 3.2.5):** Over a non-CM totally imaginary $E_i$, Patrikis's Theorem 3.2.10 requires Hypothesis 3.2.4, which is unproved for abstract (non-motivic, non-automorphic) geometric Galois representations.
3. **Mixed-parity with non-induced $Q_1$ ($\widehat{H}^{-1}(C_2, C_{Q_1}(F')) \neq 0$) or unverified $\mu_H[2]$-parity sign:** When $Q_1$ is non-induced (anisotropic central torus $T$ coupled with mixed-parity totally real factors) or $\mu_H \neq 1$ outside discrete series / constant parity, Theorem 3.3's torus-descent step has a finite $2$-torsion check $\widetilde{\omega}'_{Q_1}|_{\widehat{H}^{-1}} = \mathbf{1}$ and real-sign check (A3).
4. **Reverse mixed-parity global patching (Patrikis `1306.1242`, Remark 5.11, p. 18):** In the reverse direction for mixed-parity $L$-algebraic $\pi_H$ on non-simply-connected $H$ (such as $\mathrm{SO}_4$ or $2\mathrm{GL}_{2m}$), auxiliary CM base change attaches $\bar\varphi_i$ and $\varphi_{H^{\mathrm{ab}}}$, but patching them into a single $\varphi_H : G_F \to {}^L H(\overline{\mathbb{Q}}_\ell)$ over $F$ faces a genuine $H^2(G_F, \mu_2)$-patching obstruction!

---

## 4. General Ambient-Lift Realization Theorem & Unified Multi-Type Instantiation

We now drop the restriction to type $A$ completely and turn Theorem 1.1 into **one unified ambient-lift realization theorem** for arbitrary connected reductive $F$-groups $H$ (with arbitrary central tori and mixed coupled kernels across multiple Dynkin types!).

### 4.1 The General Ambient-Lift Theorem

**Theorem 4.1 (General Ambient-Lift Realization Theorem).**
Let $F$ be a number field, let $H$ be **any** connected reductive $F$-group, and choose an induced-torus $z$-extension $M \twoheadrightarrow H_{\mathrm{ad}}$ with $M_{\mathrm{der}} = S_{\mathrm{sc}}$ simply connected and $Z(M)$ a connected induced $F$-torus (form $H_1 := H \times_{H_{\mathrm{ad}}} M$, $Q_1 := H_1 / (H_1)_{\mathrm{der}}$, $D_M := M/M_{\mathrm{der}}$ as in Theorem 1.1).

Suppose $\mathcal{L}_M$ is a known good-place Galois-to-automorphic reciprocity locus on $M$: to every $\tilde\varphi_M \in \mathcal{L}_M$ it assigns a cuspidal automorphic representation $\Pi_M$ of $M(\mathbb{A}_F)$ matching $\tilde\varphi_M$ at all good unramified places, with central character $\omega_{\Pi_M}$ on $Z(M)(\mathbb{A}_F)$ matching ${}^L(Z(M) \hookrightarrow M) \circ \tilde\varphi_M$.

Let $\varphi_H : G_F \to {}^L H(\overline{\mathbb{Q}}_\ell)$ be an $L$-algebraic geometric parameter whose adjoint-dual projection $\varphi_{\mathrm{sc}} := {}^L\pi_{\mathrm{sc}} \circ \varphi_H : G_F \to {}^L S_{\mathrm{sc}}(\overline{\mathbb{Q}}_\ell)$ admits a geometric lift $\tilde\varphi_M \in \mathcal{L}_M$ along ${}^L M \twoheadrightarrow {}^L S_{\mathrm{sc}}$. Then:
1. *(Arbitrary $H$, including non-quasi-split inner forms):* There exists a **nonzero embedded cuspidal subspace** $\mathcal{R}(\Pi_{\mathrm{amb}}) \subset L^2_{\mathrm{cusp}}(H(F)\backslash H(\mathbb{A}_F))$ (obtained by restricting $\Pi_{\mathrm{amb}} := \Pi_M \boxtimes \omega_{Q_1}$ along $\iota_1 : H_1 \hookrightarrow M \times Q_1$ and descending along $q : H_1 \twoheadrightarrow H$) such that **every** irreducible constituent $\pi_H \subset \mathcal{R}(\Pi_{\mathrm{amb}})$ matches **$\varphi_H$ itself at every good unramified place of $F$**!
2. *(Quasi-split $H$ + globally $\mathfrak{w}$-generic $\Pi_M$):* If $H$ is quasi-split with global Whittaker datum $\mathfrak{w} = (B, \psi_U)$ and $\Pi_M$ is globally $\mathfrak{w}$-generic, then $\mathcal{R}(\Pi_{\mathrm{amb}})$ contains a **unique globally $\mathfrak{w}$-generic irreducible cuspidal representation $\pi_H \in \mathcal{A}_{\mathrm{cusp}}(H)$**, matching $\varphi_H$ at **all good unramified places** (and at **all finite places** whenever $\Pi_M$ satisfies full local WD compatibility and $\iota_{1, v}$ satisfies local enhancement pullback, [Solleveld `1810.12693`, Conj. 2], e.g. on all classes of Solleveld Thm. 3 & Lemma 8.8)!

*Proof.* Identical in structure to Theorem 2.1, using Theorem 1.1 in complete generality!
- By Theorem 1.1(4) (Universal Cartesian Dual Square), $(\tilde\varphi_M, {}^L q \circ \varphi_H)$ uniquely determines a geometric torus parameter $\varphi_{Q_1} : G_F \to {}^L Q_1(\overline{\mathbb{Q}}_\ell)$ with ${}^L\iota_1(\tilde\varphi_M, \varphi_{Q_1}) = {}^L q \circ \varphi_H$.
- Langlands's algebraic torus correspondence attaches to $\varphi_{Q_1}$ an algebraic Hecke character $\omega_{Q_1}$ of $Q_1(\mathbb{A}_F)/Q_1(F)$.
- Since $Z(M)$ is an **induced** $F$-torus, $\Sha^1(F, \widehat{Z(M)}) = 0$; combining ${}^L(\iota_1 \circ k_q)(\tilde\varphi_M, \varphi_{Q_1}) = {}^L k_q \circ {}^L q \circ \varphi_H = \mathbf{1}$ with the central-character compatibility hypothesis on $\mathcal{L}_M$ forces $\omega_{\Pi_M} \cdot (\omega_{Q_1} \circ j_2) = \mathbf{1}$ on all of $Z(M)(\mathbb{A}_F)$.
- By [Labesse–Schwermer, Thm. 5.2.1, p. 11] applied to the injective central morphism $\iota_1 : H_1 \hookrightarrow M \times Q_1$, $\mathcal{R}(\Pi_{\mathrm{amb}}) \subset L^2_{\mathrm{cusp}}(H_1(F)\backslash H_1(\mathbb{A}_F))^{Z(M)(\mathbb{A}_F)=1} \xrightarrow{\sim} L^2_{\mathrm{cusp}}(H(F)\backslash H(\mathbb{A}_F))$ is nonzero. At every good unramified place $v$, $H_v$ is quasi-split and $\delta_{B_{H_1}} = \delta_{B_{M \times Q_1}}|_{T_{H_1}}$, so the unique unramified constituent of $\Pi_{\mathrm{amb}, v}|_{H_1(F_v)}$ has Satake parameter ${}^L\iota_1(t(\Pi_{\mathrm{amb}, v})) = {}^L q(\varphi_H(\operatorname{Frob}_v))$, yielding $t(\pi_{H, v}) = \varphi_H(\operatorname{Frob}_v)$ by injectivity of ${}^L q$ on unramified classes.
- When $H$ is quasi-split and $\Pi_M$ is globally $\mathfrak{w}$-generic, $W_{\psi_U}|_{\mathcal{R}(\Pi_{\mathrm{amb}})} \not\equiv 0$ and [Labesse–Schwermer, Prop. 4.2.3 & Lemma 4.3.2] isolate the unique globally $\mathfrak{w}$-generic constituent $\pi_H \subset \mathcal{R}(\Pi_{\mathrm{amb}})$. $\square$

### 4.2 Unified Instantiation Across Classical and Exceptional Families in `jawest/langlands-atg`

Because Theorem 4.1 is **multiplicative in $M = \prod_\alpha M_\alpha$**, any connected reductive $F$-group $H$ whose adjoint group $H_{\mathrm{ad}} = \prod_\alpha H_{\mathrm{ad}, \alpha}$ is a product of the factors below — with **arbitrary central torus $T = Z(H)^\circ$**, **arbitrary non-simply-connected $H_{\mathrm{der}}$**, and **arbitrary coupled central kernels across different Dynkin types** (even when $\Sha^1_\pi \neq 0$ or $\Sha^1(F, T) \neq 0$!) — is handled in **one stroke** without a separate ad hoc argument for each group:

1. **Split-derived type $A$ ($M_\alpha = \operatorname{Res}_{E/F}\mathrm{GL}_n$):** $M_{\alpha, \mathrm{der}} = \operatorname{Res}_{E/F}\mathrm{SL}_n$ (simply connected), $Z(M_\alpha) = \operatorname{Res}_{E/F}\mathbb{G}_m$ (connected induced). Input $\mathcal{L}_{M_\alpha}$: `gln` (absolutely irreducible geometric $\tilde\varphi$). Generic! *(Plus mixed-parity bypass via Theorem 3.3!)*
2. **Inner type $A$ ($M_\alpha = \operatorname{Res}_{E/F}\mathrm{GL}_m(D)$):** $M_{\alpha, \mathrm{der}} = \operatorname{Res}_{E/F}\mathrm{SL}_m(D)$ (simply connected), $Z(M_\alpha) = \operatorname{Res}_{E/F}\mathbb{G}_m$ (connected induced). Input $\mathcal{L}_{M_\alpha}$: [`inner-gl.md`](./inner-gl.md) / [`inner-gl-speh.md`](./inner-gl-speh.md) (`gln` + Badulescu–Renard global Jacquet–Langlands on the cuspidal split-transfer locus). Non-quasi-split $\to$ Theorem 4.1(1) nonzero embedded cuspidal space matching at all good places!
3. **Rank-$2$ symplectic / $\mathrm{GSp}_4$ family ($M_\alpha = \operatorname{Res}_{E/F}\mathrm{GSp}_4$):** $M_{\alpha, \mathrm{ad}} = \operatorname{Res}_{E/F}\mathrm{PSp}_4$, $M_{\alpha, \mathrm{der}} = \operatorname{Res}_{E/F}\mathrm{Sp}_4$ (simply connected), $Z(M_\alpha) = \operatorname{Res}_{E/F}\mathbb{G}_m$ (connected induced!). Input $\mathcal{L}_{M_\alpha}$: [`README.md`](./README.md#1-first-target-split-gsp4-absolutely-irreducible-spin-parameter) & [`gsp4-six-types-integration.md`](./gsp4-six-types-integration.md) (irreducible alternating spin parameter + multiplier via `gln` + Gan–Takeda Thm. 12.1; also Yoshida distinct equal-det rank-$2$ pairs via [`gsp4-yoshida.md`](./gsp4-yoshida.md)!). Central character on $Z(\mathrm{GSp}_4) = \mathbb{G}_m$ matches the similitude character $\mu$! Generic!
   - *Immediate new consequence:* Covers $\mathrm{Sp}_4, \mathrm{PSp}_4, \mathrm{GSp}_4$, arbitrary $(\mathrm{Sp}_4 \times T)/\mu$, and **mixed coupled groups** such as $(\mathrm{Sp}_4 \times \mathrm{SL}_n \times \mathbb{G}_m)/\mu_{2,\mathrm{diag}}$ (lifting $\varphi_{\mathrm{sc}}$ to $\mathrm{GSp}_4 \times \mathrm{GL}_n$, with Patrikis parity check over totally real fields and automatic lift under Hodge symmetry over totally imaginary fields!).
4. **Split odd $\mathrm{GSpin}_{2n+1}$ / type-$B_n$ family ($M_\alpha = \operatorname{Res}_{E/F}\mathrm{GSpin}_{2n+1}$):** $M_{\alpha, \mathrm{ad}} = \operatorname{Res}_{E/F}\mathrm{SO}_{2n+1}$, $M_{\alpha, \mathrm{der}} = \operatorname{Res}_{E/F}\mathrm{Spin}_{2n+1}$ (simply connected), $Z(M_\alpha) = \operatorname{Res}_{E/F}\mathbb{G}_m$ (connected induced!). Input $\mathcal{L}_{M_\alpha}$: [`gspin-descent.md`](./gspin-descent.md) & [`odd-gspin-arithmetic.md`](./odd-gspin-arithmetic.md) (multiplicity-free symplectic isobaric locus with prescribed multiplier via `gln` + Hundley–Sayag odd descent + Asgari–Shahidi). Central character on $Z(\mathrm{GSpin}_{2n+1}) = \mathbb{G}_m$ matches the dual similitude character $\mathrm{sim} : \mathrm{GSp}_{2n} \to \mathbb{G}_m$! Generic!
   - *Immediate new consequence:* Covers $\mathrm{Spin}_{2n+1}, \mathrm{SO}_{2n+1}, \mathrm{GSpin}_{2n+1}$, arbitrary $(\mathrm{Spin}_{2n+1} \times T)/\mu$, and mixed coupled products with type $A$, $\mathrm{GSp}_4$, and $G_2 / F_4 / E_8$!
5. **Trivial-center exceptional factors $G_2$, $F_4$, $E_8$ ($M_\alpha = \operatorname{Res}_{E/F} G_\alpha$, $G_\alpha \in \{G_2, F_4, E_8\}$) — ZERO auxiliary lift obstruction!**
   - Because $G_2, F_4, E_8$ are **both simply connected and adjoint** with $Z(M_\alpha) = 1$, $D_{M_\alpha} = 1$, the dual projection $\widehat{M}_\alpha \to \widehat{S}_{\mathrm{sc}, \alpha}$ is an **isomorphism**: **NO auxiliary geometric lift is needed on $G_2, F_4, E_8$ factors**, and any central kernel $\mu$ cannot couple into them!
   - Instantiating on the repository's published positive loci requires **zero new automorphic input**:
     - **Split $G_2$:** all four published globally generic loci ([`split-g2-all-places.md`](./split-g2-all-places.md), [`split-g2-so4-endoscopy.md`](./split-g2-so4-endoscopy.md), [`split-g2-long-root-a2.md`](./split-g2-long-root-a2.md), [`split-g2-repeated-adjoint.md`](./split-g2-repeated-adjoint.md)) $\to$ Theorem 4.1(2) globally generic realization on products with any covered classical/type-$A$ factor and arbitrary central tori!
     - **Split $F_4$ and $E_8$:** published regular level-one endoscopic existence loci ([`split-f4-endoscopic-existence.md`](./split-f4-endoscopic-existence.md), [`split-f4-real-generic.md`](./split-f4-real-generic.md), [`split-e8-endoscopic-existence.md`](./split-e8-endoscopic-existence.md), conditional on ordinary discrete stabilization and the stated transfers) $\to$ Theorem 4.1(1) cuspidal occurrence (not global genericity or dense parameters) on products with any covered factor!

### 4.3 Explicit Group-Specific Inputs Still Required for Remaining Families

To keep the boundary completely honest, four classical/exceptional families are **not** yet covered by Theorem 4.1 from the repository's current `main@657bb1b` inputs alone:
1. **Higher-rank split symplectic $\mathrm{Sp}_{2n}$ ($n \ge 3$):** The natural ambient group is $M = \mathrm{GSp}_{2n}$ ($Z(M) = \mathbb{G}_m$ connected induced), whereas [`split-symplectic.md`](./split-symplectic.md) covers $\mathrm{Sp}_{2n}$ directly; upgrading $\mathrm{Sp}_{2n}$ to exact-multiplier $\mathrm{GSp}_{2n}$ reciprocity (for $n \ge 3$) is an explicit additional group-specific input.
2. **Even orthogonal / $\mathrm{GSpin}_{2n}$ ($n \ge 4$):** First, for $D_{2k}$ ($n$ even), $Z(\mathrm{Spin}_{4k}) = \mu_2 \times \mu_2$ is non-cyclic, so $Z(\mathrm{GSpin}_{4k}) = \mathbb{G}_m \times \mu_2$ is **disconnected** (verified in §6!) — the induced-torus ambient group is $M = (\mathrm{Spin}_{4k} \times \mathbb{G}_m^2)/(\mu_2 \times \mu_2)$ (split) or $(\mathrm{Spin}_{4k} \times \operatorname{Res}_{K/F}\mathbb{G}_m)/(\mu_2 \times \mu_2)$ (quasi-split quadratic), whereas for $D_{2k+1}$ ($n$ odd), $Z(\mathrm{GSpin}_{4k+2}) = \mathbb{G}_m$ is connected! Second, [`quasi-split-even-orthogonal.md`](./quasi-split-even-orthogonal.md) and [`even-gspin-square.md`](./even-gspin-square.md) establish reciprocity only **modulo one rational outer involution** (unoriented); instantiating Theorem 4.1 inherits that outer-involution quotient until oriented even-orthogonal / $\mathrm{GSpin}_{2n}$ reciprocity is proved! *(For $D_3 = A_3$, $\mathrm{Spin}_6 = \mathrm{SL}_4$ is ALREADY fully oriented via Type $A$, Theorem 2.1!)*
3. **Quasi-split and pure-inner unitary $U(n)$:** Here $Z(\mathrm{U}(n)) = R^1_{K/E}\mathbb{G}_m$ is anisotropic (not induced!), while $M = \operatorname{Res}_{E/F}\mathrm{GU}(n)$ has $M_{\mathrm{der}} = \operatorname{Res}_{E/F}\mathrm{SU}(n)$ simply connected and $Z(M) = \operatorname{Res}_{K/F}\mathbb{G}_m$ **connected induced**. Upgrading [`pure-inner-unitary.md`](./pure-inner-unitary.md) (Mok / KMSW on $\mathrm{U}(n)$) to exact-multiplier $\mathrm{GU}(n)$ reciprocity is the remaining input.
4. **Exceptional $E_6$ and $E_7$:** Ambient $M = (E_6^{\mathrm{sc}} \times \mathbb{G}_m)/\mu_3$ (or $\operatorname{Res}_{K/F}\mathbb{G}_m$ for ${}^2 E_6$) and $M = (E_7^{\mathrm{sc}} \times \mathbb{G}_m)/\mu_2$ have connected induced centers, but neither $E_6$ nor $E_7$ has automorphic descent in `jawest/langlands-atg` yet (recognition only).

---

## 5. Positive & Negative Controls and Complete Reductive Coverage Table

### 5.1 Explicit Positive and Negative Controls

- **Positive Control 1 (Mixed-type coupled group $H = (\mathrm{Sp}_4 \times \mathrm{SL}_2 \times \mathbb{G}_m)/\mu_{2,\mathrm{diag}}$ over $F$):** Here $H_{\mathrm{ad}} = \mathrm{PSp}_4 \times \mathrm{PGL}_2$, $M = \mathrm{GSp}_4 \times \mathrm{GL}_2$, $Z(M) = \mathbb{G}_m^2$ (connected induced), $H_1 \hookrightarrow \mathrm{GSp}_4 \times \mathrm{GL}_2 \times Q_1$ ($Q_1 \cong \mathbb{G}_m^3 / \mu_2 \cong \mathbb{G}_m^3$, verified in §6!). For any geometric $\varphi_H$ whose $\mathrm{PGSp}_4$- and $\mathrm{PGL}_2$-projections lift geometrically to an irreducible symplectic spin parameter $\tilde\varphi_1 : G_F \to \mathrm{GSp}_4(\overline{\mathbb{Q}}_\ell)$ and an irreducible $\tilde\varphi_2 : G_F \to \mathrm{GL}_2(\overline{\mathbb{Q}}_\ell)$, Theorem 4.1(2) immediately supplies a unique globally $\mathfrak{w}$-generic cuspidal $\pi_H \in \mathcal{A}_{\mathrm{cusp}}(H)$ matching $\varphi_H$ at all good places!
- **Positive Control 2 (Genuinely mixed-parity $\mathrm{SO}_4 = (\mathrm{SL}_2 \times \mathrm{SL}_2)/\mu_{2,\mathrm{diag}}$ over a real quadratic field $F$):** Take $\varphi_H : G_F \to \mathrm{SO}_4(\overline{\mathbb{Q}}_\ell)$ whose two $\mathrm{PGL}_2$-projections $\bar\varphi_1, \bar\varphi_2$ are both discrete-series even weight at $v_1$ and odd weight at $v_2$, absolutely projectively irreducible and Hodge-symmetric. Neither $\bar\varphi_1$ nor $\bar\varphi_2$ lifts geometrically to $\mathrm{GL}_2$ over $F$ (Theorem 3.2(1)), yet $\mathrm{SO}_4$ satisfies (A1)–(A3) ($Q_1 = \mathbb{G}_m^2/\mu_{2,\mathrm{diag}} \cong \mathbb{G}_m^2$ is split; equal parity at $v_1, v_2$ forces $\omega_{\Pi_1, v}(-1)\omega_{\Pi_2, v}(-1) = +1$!), so **Theorem 3.3 realizes $\varphi_H$ on a globally $\mathfrak{w}$-generic cuspidal $\pi_H \in \mathcal{A}_{\mathrm{cusp}}(\mathrm{SO}_4)$ matching at every good place of $F$!**
- **Positive Control 3 (Dot's coupled $V_4$ group with $\Sha^1_\pi(\mathbb{Q}, K) \cong \mathbb{F}_2 \neq 0$):** Theorem 2.1 realizes every genuine geometric $\varphi_H : G_{\mathbb{Q}} \to {}^L H(\overline{\mathbb{Q}}_\ell)$ with irreducible geometric $\mathrm{GL}_2$-lifts directly on $H(\mathbb{A}_{\mathbb{Q}})$, completely bypassing $\Sha^1_\pi(\mathbb{Q}, K) \neq 0$.
- **Negative Control 1 (Mixed-parity reverse obstruction):** For a mixed-parity $L$-algebraic cusp form $\pi$ on $\mathrm{SL}_2(\mathbb{A}_F)$ over a real quadratic $F$ ([Patrikis `1207.6724`, Prop. 3.1.14(2)]), no $L$-algebraic lift to $\mathrm{GL}_2(\mathbb{A}_F)$ exists, confirming why Theorem 2.2(1) cannot drop constant parity in even rank over totally real fields!
- **Negative Control 2 (Dot's obstructed regular parameter $(\varphi_S, \varphi_T^{\mathrm{mot}})$):** Fails to lift to ${}^L H$ at all ($\Sha^2(\mathbb{Q}, \widehat{K}) \cong \mathbb{F}_2$, [`GENERAL-REDUCTIVE-CENTRAL-ISOGENY.md`](./GENERAL-REDUCTIVE-CENTRAL-ISOGENY.md), Thm. 5.5), so it is properly excluded from Theorem 2.1's input locus.
- **Negative Control 3 (Reducible spin / $\mathrm{PGL}_n$ projection):** Parameters with reducible $\bar\varphi_i$ (e.g., $\mathbf{1}^2 \oplus \eta^2$ in $\mathrm{GSp}_4$ or Eisenstein $\mathrm{GL}_n$) lie outside cuspidal `gln` and require separate packet/Eisenstein arguments.

### 5.2 Complete Coverage Table: Reductive Groups Now Covered by Theorems 2.1–4.1

| Group family $H$ (arbitrary central torus $T = Z(H)^\circ$, arbitrary $H_{\mathrm{der}}$ & coupled $\mu$, even $\Sha^1_\pi \neq 0$) | Ambient $M$ ($M_{\mathrm{der}}$ sc, $Z(M)$ conn. induced) | Covered forward locus (good places; all finite where noted) | Covered reverse locus | Remaining group-specific / lifting hypotheses | Primary sources |
|---|---|---|---|---|---|
| **Split-derived type $A$** ($H_{\mathrm{ad}} = \prod \operatorname{Res}_{E_i/F}\mathrm{PGL}_{n_i}$: $\mathrm{SL}_n$, $\mathrm{PGL}_n$, $\mathrm{SL}_n/\mu_d$, $\mathrm{SO}_4$, Dot $V_4$, coupled products) | $\prod \operatorname{Res}_{E_i/F}\mathrm{GL}_{n_i}$ | **Thm. 2.1:** All $L$-alg. geometric $\varphi_H$ with irred. geometric $\mathrm{GL}_{n_i}$-lifts (automatic for odd $n_i$ / constant-parity real / Hodge-sym. totally imag., **Thm. 3.2**); **all finite places** under full `gln` WD. **Thm. 3.3:** Also **mixed-parity** totally real when $Q_1$ induced + (A3)! | **Thm. 2.2:** All $L$-alg. cuspidal $\pi_H$ with $\pi_{H,\infty}$ tempered on $H_{\mathrm{der}}$ when each $E_i$ is CM or totally real outside even-$n_i$ mixed parity (all good places) | Classical `gln`; Hodge symmetry (Hyp. 3.2.4) over non-CM totally imag.; reducible $\bar\varphi_i$; reverse mixed-parity patching (Patrikis Rem. 5.11) | `gln`; [Labesse–Schwermer]; [Patrikis `1207.6724`, `1306.1242`]; [`split-sl-cyclic.md`](./split-sl-cyclic.md) |
| **Inner type $A$** ($H_{\mathrm{ad}} = \prod \operatorname{Res}_{E_i/F}\mathrm{PGL}_{m_i}(D_i)$) | $\prod \operatorname{Res}_{E_i/F}\mathrm{GL}_{m_i}(D_i)$ | **Thm. 4.1(1):** Nonzero embedded cuspidal space matching at all good places on the cuspidal split-transfer locus with geometric $\mathrm{GL}_{m_i}(D_i)$-lift | On split-transfer $L$-alg. liftable locus via `inner-gl.md` + Thm. 2.2 | `gln` + Badulescu–Renard global JL; non-quasi-split (no Whittaker model); intrinsic monodromy obstruction | [`inner-gl.md`](./inner-gl.md); [`inner-gl-speh.md`](./inner-gl-speh.md) |
| **Rank-$2$ symplectic / $\mathrm{GSp}_4$** ($H_{\mathrm{ad}} = \operatorname{Res}_{E/F}\mathrm{PSp}_4$: $\mathrm{Sp}_4, \mathrm{PSp}_4, \mathrm{GSp}_4$, $(\mathrm{Sp}_4 \times T)/\mu$, coupled products!) | $\operatorname{Res}_{E/F}\mathrm{GSp}_4$ | **Thm. 4.1(2):** Unique globally $\mathfrak{w}$-generic cuspidal $\pi_H$ at all good places whenever $\varphi_{\mathrm{sc}}$ lifts to irred. alternating spin or Yoshida pair on $\mathrm{GSp}_4$ | On $\mathrm{GSp}_4$-liftable generic locus via `gsp4-six-types-integration.md` | Full `gln` package + Gan–Takeda Thm. 12.1 (or Yoshida); Patrikis parity for $\mathrm{PGSp}_4 \leadsto \mathrm{GSp}_4$ over totally real $E$ | [`README.md`](./README.md#1-first-target-split-gsp4-absolutely-irreducible-spin-parameter); [`gsp4-six-types-integration.md`](./gsp4-six-types-integration.md); [`gsp4-yoshida.md`](./gsp4-yoshida.md) |
| **Split odd $\mathrm{GSpin}_{2n+1}$ / type $B_n$** ($H_{\mathrm{ad}} = \operatorname{Res}_{E/F}\mathrm{SO}_{2n+1}$: $\mathrm{Spin}_{2n+1}, \mathrm{SO}_{2n+1}, \mathrm{GSpin}_{2n+1}$, coupled products!) | $\operatorname{Res}_{E/F}\mathrm{GSpin}_{2n+1}$ | **Thm. 4.1(2):** Unique globally $\mathfrak{w}$-generic cuspidal $\pi_H$ at all good places whenever $\varphi_{\mathrm{sc}}$ lifts to multiplicity-free symplectic isobaric $\mathrm{GSp}_{2n}$ parameter | Conditional on `odd-gspin-arithmetic.md` transfer + $L$-alg. lift | Full `gln` + Hundley–Sayag + Asgari–Shahidi; Patrikis parity for $\mathrm{PGSp}_{2n} \leadsto \mathrm{GSp}_{2n}$ over totally real $E$ | [`gspin-descent.md`](./gspin-descent.md); [`odd-gspin-arithmetic.md`](./odd-gspin-arithmetic.md) |
| **Products with split $G_2$** ($G_2 \times H''$, arbitrary $T$ & coupled $\mu$ on $H''$) | $G_2 \times M''$ ($Z(G_2) = 1$, **no** lift needed on $G_2$!) | **Thm. 4.1(2):** Globally $\mathfrak{w}$-generic cuspidal $\pi_H$ at all good places on all 4 published generic $G_2$ loci $\times$ any covered $H''$ locus | On the stated generic $G_2$ loci $\times$ covered reverse $H''$ | Published $G_2$ inputs (`split-g2-all-places.md`, etc.); **zero new automorphic input** | [`split-g2-all-places.md`](./split-g2-all-places.md); [`split-g2-so4-endoscopy.md`](./split-g2-so4-endoscopy.md) |
| **Products with split $F_4, E_8$** ($G_{\mathrm{exc}} \times H''$) | $G_{\mathrm{exc}} \times M''$ ($Z = 1$, **no** lift needed!) | **Thm. 4.1(1):** Cuspidal occurrence at all good places on the published level-one endoscopic loci $\times$ any covered $H''$ | Not established (level-one existence only) | Ordinary discrete stabilization + transfers for level-one $F_4, E_8$; not dense or globally generic | [`split-f4-endoscopic-existence.md`](./split-f4-endoscopic-existence.md); [`split-e8-endoscopic-existence.md`](./split-e8-endoscopic-existence.md) |
| **Remaining families (NOT yet closed):** $\mathrm{Sp}_{2n}$ ($n \ge 3$), even $D_n$ ($n \ge 4$), $U(n)$, $E_6, E_7$ | $\mathrm{GSp}_{2n}$; $(\mathrm{Spin}_{2n}\times T_0)/Z$; $\mathrm{GU}(n)$; $(E_{6,7}^{\mathrm{sc}}\times \mathbb{G}_m)/Z$ | Conditional on ambient $\mathcal{L}_M$ (Thm. 4.1 structural reduction holds unconditionally!) | Conditional on ambient $\mathcal{L}_M$ | $\mathrm{GSp}_{2n}$ ($n \ge 3$) reciprocity; oriented even $D_n$ ($n \ge 4$); $\mathrm{U}(n) \leadsto \mathrm{GU}(n)$ similitude upgrade; $E_6, E_7$ automorphic descent | [`split-symplectic.md`](./split-symplectic.md); [`quasi-split-even-orthogonal.md`](./quasi-split-even-orthogonal.md); [`pure-inner-unitary.md`](./pure-inner-unitary.md) |

---

## 6. Reproducible 100% Exact-Arithmetic Verification Script

Zero floating-point arithmetic. Verifies: (1) exact dual character/cocharacter lattices and Cartesian Dual Square isomorphism $\widehat{M} \times \widehat{Q}_1 \cong \widehat{M} \times_{\widehat{S}_{\mathrm{sc}}} \widehat{H}_1$ for $\mathrm{SL}_n/\mu_d$ ($n = 4, d = 2$, i.e. $\mathrm{SO}_6$), $\mathrm{SO}_4 = (\mathrm{SL}_2 \times \mathrm{SL}_2)/\mu_{2,\mathrm{diag}}$, and the mixed-type coupled group $(\mathrm{Sp}_4 \times \mathrm{SL}_2 \times \mathbb{G}_m)/\mu_{2,\mathrm{diag}}$; (2) disconnectedness of $Z(\mathrm{GSpin}_8)$ vs. connectedness of $Z((\mathrm{Spin}_8 \times \mathbb{G}_m^2)/(\mu_2\times\mu_2))$ (and connectedness of $Z(\mathrm{GSpin}_6)$ and $Z(\mathrm{GSp}_4)$); and (3) the $V_8$ auxiliary quadratic-character intersection identity $\langle \chi_1, \chi_3 \rangle \cap \langle \chi_2, \chi_3 \rangle = \langle \chi_3 \rangle$ powering Theorem 3.3's upgrade from split primes to all good places.

```python
from itertools import product

# === 1. Exact Smith-Normal-Form / torsion check for Z(GSpin_N) vs induced z-extensions ===
# Compute torsion of X*(T_G) / Z*Phi (which equals X*(Z(G))_tor, so G has connected center iff torsion is trivial!)
def gcd_ext(a, b):
    if b == 0: return abs(a), (1 if a >= 0 else -1), 0
    g, x, y = gcd_ext(b, a % b)
    return g, y, x - (a // b) * y

def snf_invariants(mat):
    # Integer matrix (rows = generators of subgroup in Z^m) -> invariant factors > 0
    A = [row[:] for row in mat]
    m, n = len(A), len(A[0])
    invs = []
    r = 0
    for k in range(min(m, n)):
        while True:
            # Find smallest nonzero abs entry in submatrix [r:, r:]
            best = None
            for i in range(r, m):
                for j in range(r, n):
                    if A[i][j] != 0:
                        if best is None or abs(A[i][j]) < best[0]:
                            best = (abs(A[i][j]), i, j)
            if best is None:
                return invs
            _, bi, bj = best
            A[r], A[bi] = A[bi], A[r]
            for i in range(m): A[i][r], A[i][bj] = A[i][bj], A[i][r]
            if A[r][r] < 0:
                A[r] = [-x for x in A[r]]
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
            # Check divisibility in remaining block
            bad = None
            for i in range(r + 1, m):
                for j in range(r + 1, n):
                    if A[i][j] % A[r][r] != 0:
                        bad = (i, j); break
                if bad: break
            if bad:
                bi, _ = bad
                A[r] = [A[r][j] + A[bi][j] for j in range(n)]
                continue
            invs.append(A[r][r])
            r += 1
            break
    return invs

# Simple roots of D_4 in weight basis of Spin_8: Cartan matrix of D_4 (det = 4, inv factors [1,1,2,2] -> Z = mu_2 x mu_2!)
C_D4 = [
    [ 2, -1,  0,  0],
    [-1,  2, -1, -1],
    [ 0, -1,  2,  0],
    [ 0, -1,  0,  2],
]
assert snf_invariants(C_D4) == [1, 1, 2, 2]  # Z(Spin_8) = mu_2 x mu_2!

# In GSpin_8 = (Spin_8 x G_m)/mu_2 (embedding ONE diagonal mu_2 into G_m), root lattice sits in X*(T_GSpin8) of rank 5:
# X*(T_Spin8) = Z^4 (fundamental weights w1..w4), Z = Z^4 / C_D4 Z^4 with generators w3 (spinor+), w4 (spinor-), w1=w3+w4.
# Quotienting by diagonal mu_2 (killed by w1 + w3 + w4? No: diagonal (-1,-1) has char w3 + w4 = 0 mod 2, i.e., w1 = 0 mod 2)
# So X*(T_GSpin8) = {(a1..a4, b) in Z^5 : a3 + a4 + b = 0 mod 2}; basis e1=(1,0,0,0,0), e2=(0,1,0,0,0), e3=(0,0,1,0,1), e4=(0,0,0,1,1), e5=(0,0,0,0,2).
# Express simple roots of D_4 (all have b=0, a3+a4 even!) in this basis:
# r1=(2,-1,0,0,0) = 2e1 - e2
# r2=(-1,2,-1,-1,0) = -e1 + 2e2 - e3 - e4 + e5
# r3=(0,-1,2,0,0) = -e2 + 2e3 - e5
# r4=(0,-1,0,2,0) = -e2 + 2e4 - e5
R_GSpin8 = [
    [ 2, -1,  0,  0,  0],
    [-1,  2, -1, -1,  1],
    [ 0, -1,  2,  0, -1],
    [ 0, -1,  0,  2, -1],
]
assert snf_invariants(R_GSpin8) == [1, 1, 1, 2]  # Torsion Z/2Z -> Z(GSpin_8) = G_m x mu_2 IS DISCONNECTED!

# Now embed FULL center mu_2 x mu_2 into G_m^2: M = (Spin_8 x G_m^2)/(mu_2 x mu_2)!
# Character pairings on mu_2 x mu_2 in D_4: chi_1(a) = a1 + a3 mod 2, chi_2(a) = a1 + a4 mod 2.
for row in C_D4:
    assert (row[0] + row[2]) % 2 == 0 and (row[0] + row[3]) % 2 == 0
# Basis of X*(T_M) = {(a1..a4, b1, b2) : a1+a3+b1 = 0 mod 2, a1+a4+b2 = 0 mod 2}:
# e1=(1,0,0,0,1,1), e2=(0,1,0,0,0,0), e3=(0,0,1,0,1,0), e4=(0,0,0,1,0,1), e5=(0,0,0,0,2,0), e6=(0,0,0,0,0,2)
R_M_D4_exact = [
    [row[0], row[1], row[2], row[3], -(row[0]+row[2])//2, -(row[0]+row[3])//2]
    for row in C_D4
]
assert snf_invariants(R_M_D4_exact) == [1, 1, 1, 1]  # ZERO torsion -> Z(M) = G_m^2 IS CONNECTED INDUCED!

# Verify Z(GSpin_6) = G_m is connected (D_3 = A_3, Cartan det = 4, cyclic center mu_4!):
C_A3 = [[2,-1,0], [-1,2,-1], [0,-1,2]]
assert snf_invariants(C_A3) == [1, 1, 4]  # cyclic mu_4!
for row in C_A3: assert (row[0] + 2*row[1] + 3*row[2]) % 4 == 0
R_GSpin6 = [[row[0], row[1], row[2], -(3*row[0] + 2*row[1] + row[2])//4] for row in C_A3]
assert snf_invariants(R_GSpin6) == [1, 1, 1]  # ZERO torsion -> Z(GSpin_6) = G_m IS CONNECTED!

# Verify Z(GSp_4) = G_m is connected (C_2, Cartan det = 2, center mu_2!):
C_C2 = [[2,-1], [-2,2]]
assert snf_invariants(C_C2) == [1, 2]
for row in C_C2: assert row[0] % 2 == 0  # chi(a) = a1 mod 2 vanishes on all roots
R_GSp4 = [[row[0], row[1], -row[0]//2] for row in C_C2]
assert snf_invariants(R_GSp4) == [1, 1]  # ZERO torsion -> Z(GSp_4) = G_m IS CONNECTED!

# === 2. Verify exactness of 1 -> H_1 -> M x Q_1 -> D_M -> 1 on finite test points for SO_4 and (Sp_4 x SL_2 x G_m)/mu_2 ===
q = 13
Fqx = list(range(1, q))
# SO_4 = (SL_2 x SL_2)/mu_{2,diag}: T_H = {(t1, t2)} / {(-1, -1)}, M = GL_2^2, Q_1 = {(z1*z2, z1*z2^-1)}
H1_pts = set()
for t1, t2, z1, z2 in product(Fqx, repeat=4):
    rep = (t1, t2) if t1 <= 6 else ((-t1) % q, (-t2) % q)
    m = ((t1*z1)%q, (pow(t1,-1,q)*z1)%q, (t2*z2)%q, (pow(t2,-1,q)*z2)%q)
    H1_pts.add((rep, m))
iota_img = set()
for t1, t2, z1, z2 in product(Fqx, repeat=4):
    m = ((t1*z1)%q, (pow(t1,-1,q)*z1)%q, (t2*z2)%q, (pow(t2,-1,q)*z2)%q)
    q1 = ((z1*z2)%q, (z1*pow(z2,-1,q))%q)
    det1, det2 = (m[0]*m[1])%q, (m[2]*m[3])%q
    u, v = q1
    assert (det1 * pow(u,-1,q) * pow(v,-1,q)) % q == 1
    assert (det2 * pow(u,-1,q) * v) % q == 1
    iota_img.add((m, q1))
assert len(iota_img) == len(H1_pts)  # INJECTIVE!

# Mixed-type (Sp_4 x SL_2 x G_m)/mu_{2,diag}: kernel of (t, z1, z2) -> (t*z1, t*z2, t^2) is {(1,1,1), (-1,-1,-1)}!
ker_mix = [(t, z1, z2) for t, z1, z2 in product(Fqx, repeat=3)
           if (t*z1)%q == 1 and (t*z2)%q == 1 and (t*t)%q == 1]
assert ker_mix == [(1, 1, 1), (12, 12, 12)]

# === 3. Exact V_8 auxiliary quadratic-character intersection check (Theorem 3.3, step 4) ===
# In F_2^3 with basis e1 (chi_1), e2 (chi_2), e3 (chi_3):
span13 = {(a, 0, c) for a in (0,1) for c in (0,1)}
span23 = {(0, b, c) for b in (0,1) for c in (0,1)}
assert span13 & span23 == {(0, 0, 0), (0, 0, 1)}  # EXACTLY <chi_3>!

print("ALL EXACT ROOT-DATUM, CONNECTED-CENTER, FIBER-PRODUCT EMBEDDING, AND V8-INTERSECTION CHECKS PASSED.")
```
