# Marked Degree-Four Lifts, Unique $\mathrm{GSO}_6$ Realizations, and the Embedded Split $\mathrm{SO}_6$ Theorem

> **Role in `jawest/langlands-atg`:** Concrete type-$D_3 = A_3$ companion to [`MINIMAL-RECONSTRUCTION-BRIDGE.md`](https://github.com/jawest/langlands-atg/blob/7e8d2abcb7fee53ac62746fce1f6396341803168/research/reductive-reciprocity/MINIMAL-RECONSTRUCTION-BRIDGE.md), [`JOINT-PARAMETER-RECONSTRUCTION.md`](https://github.com/jawest/langlands-atg/blob/7e8d2abcb7fee53ac62746fce1f6396341803168/research/reductive-reciprocity/JOINT-PARAMETER-RECONSTRUCTION.md), and [`READERS-GUIDE.md`](https://github.com/jawest/langlands-atg/blob/7e8d2abcb7fee53ac62746fce1f6396341803168/research/reductive-reciprocity/READERS-GUIDE.md), using pinned `constantterm/gln` at [`9924a353b78b2920c20fdf585ae0e302d6206451`](https://github.com/constantterm/gln/tree/9924a353b78b2920c20fdf585ae0e302d6206451).
>
> **Central question:** *How does a marked $\mathrm{GL}_4$ lift $(\Pi, \chi)$ ($\omega_\Pi = \chi^2$) produce an actual cuspidal automorphic theorem for split $\mathrm{GSO}_6$ and for embedded split $\mathrm{SO}_6$ restriction spaces — without promoting an abstract packet to a labelled one — and where is the first genuine remaining gap?*
>
> **Scope discipline:** Everything proved below concerns the **oriented degree-four ($\mathrm{GSpin}_6$-liftable) locus** via the accidental type-$A_3/D_3$ central quotient $\mathrm{GL}_4 \times \mathbb{G}_m \twoheadrightarrow \mathrm{GSO}_6$. It is **not** a claim of arbitrary split $\mathrm{SO}_6$ reciprocity (in particular, non-liftable or non-cuspidal $\mathrm{SO}_6$ parameters and higher-rank $\mathrm{SO}_{2n}$ for $n \ge 4$ remain outside its scope).

---

## Executive Summary

1. **The $\mathrm{GSO}_6$ stage is an exact, multiplicity-one bijection (Theorem 3.1):**
   Using the surjective central quotient
   $$\Phi \;:\; \mathrm{GL}_4 \times \mathbb{G}_m \;\twoheadrightarrow\; \mathrm{GSO}_6, \qquad (g, z) \;\longmapsto\; z\,\Lambda^2(g), \qquad \ker(\Phi) \;=\; \bigl\{(a I_4,\, a^{-2}) : a \in \mathbb{G}_m\bigr\} \;\cong\; \mathbb{G}_m,$$
   Hilbert's Theorem 90 ($H^1(K, \mathbb{G}_m) = 1$, $\operatorname{Pic}(\mathcal{O}_v) = 1$) makes $\Phi$ **surjective on rational, local, integral-good, and adelic points**. Consequently, for a fixed Hecke character $\chi : \mathbb{A}_F^\times/F^\times \to \mathbb{C}^\times$, the formula
   $$(\Phi_! f_\Pi)\bigl(z\,\Lambda^2(g)\bigr) \;:=\; \chi(z)\, f_\Pi(g) \qquad \bigl(\omega_\Pi = \chi^2\bigr)$$
   is a **literal two-sided isomorphism** (with inverse $(\Phi^* F)(g) := F(\Lambda^2(g))$) between irreducible cuspidal $\Pi \subset \mathcal{A}_{\mathrm{cusp}}(\mathrm{GL}_4, \chi^2)$ and irreducible cuspidal $\sigma \subset \mathcal{A}_{\mathrm{cusp}}(\mathrm{GSO}_6, \chi)$, inheriting multiplicity one, global genericity, and shift-free good-place Satake parameters directly from $\mathrm{GL}_4$.
   - **Quadratic-twist resolution:** A nontrivial quadratic twist $\Pi \otimes \eta$ ($\eta^2 = 1$, $\Pi \otimes \eta \not\simeq \Pi$) **cannot** occur for the same $\mathrm{GSO}_6$-representation $\sigma$ with $\chi = \omega_\sigma$ fixed! Although $\Lambda^2(\mathrm{GL}_4(\mathbb{A}_F))$ has square-class cokernel $\mathbb{A}_F^\times/(\mathbb{A}_F^\times)^2$ inside $\mathrm{GSO}_6(\mathbb{A}_F)$, the center $Z(\mathrm{GSO}_6(\mathbb{A}_F))$ maps **surjectively** onto that cokernel and acts by the single scalar $\chi$; instead, $\Phi_!(\Pi \otimes \eta, \chi) = (\eta \circ \nu) \otimes \sigma$ is a **different** $\mathrm{GSO}_6$-representation (same $\chi$, same $\mathrm{SO}_6$-restriction).
   - **$L$-algebraicity of $\chi$** is kept explicitly as a hypothesis: $\Pi$ being $L$-algebraic forces $\omega_\Pi = \chi^2$ to be $L$-algebraic, which guarantees only half-integral archimedean exponents for $\chi$, not integral ones.
2. **The embedded $\mathrm{SO}_6$ restriction-space bijection — and where abstract $\mathrm{SO}_6$ constituents still fail (Theorem 3.2 & Proposition 3.3):**
   Restricting $\sigma = \Phi_!(\Pi, \chi)$ to $\mathrm{SO}_6$ yields an **embedded** cuspidal subspace $\mathcal{R}_{\mathrm{SO}_6}(\Pi, \chi) \subset \mathcal{A}_{\mathrm{cusp}}(\mathrm{SO}_6)$. By Fourier inversion on the compact quotient $C_F/C_F^2$ plus multiplicity one for $\mathrm{GSO}_6$, two spaces $\mathcal{R}_{\mathrm{SO}_6}(\Pi_1, \chi_1)$ and $\mathcal{R}_{\mathrm{SO}_6}(\Pi_2, \chi_2)$ are non-orthogonal (in particular, equal) **if and only if** they differ by a similitude twist $(\psi \circ \nu)$, i.e. $(\Pi_2, \chi_2) \simeq (\psi \Pi_1, \psi^2 \chi_1)$ — **matching the exact $\mathrm{GSpin}_6$-lift equivalence on the Galois side (Theorem 2.1)!**
   - Conditional on `gln` for $\mathrm{GL}_4, \mathrm{GL}_1$, this establishes an **exact oriented two-way bijection** between $\mathrm{SO}_6$-conjugacy classes of geometric parameters admitting an irreducible geometric $\mathrm{GSpin}_6$-lift $(\tilde\rho, \chi)$ and embedded restriction spaces $\mathcal{R}_{\mathrm{SO}_6}(\Pi, \chi) \subset \mathcal{A}_{\mathrm{cusp}}(\mathrm{SO}_6)$ with $(\Pi, \chi)$ $L$-algebraic.
   - Fixing a Whittaker datum $\mathfrak{w}$ selects a **unique** globally $\mathfrak{w}$-generic constituent $\pi^{\mathfrak{w}}(\sigma)$ inside $\mathcal{R}_{\mathrm{SO}_6}(\sigma)$ (via Shalika local Whittaker uniqueness). On **abstract** $\mathrm{SO}_6$-isomorphism classes, two inequivalent classes $[\sigma_1] \neq [\sigma_2]$ collide ($\pi^{\mathfrak{w}}(\sigma_1) \simeq \pi^{\mathfrak{w}}(\sigma_2)$) iff $(\Pi_{2,v}, \chi_{2,v}) \simeq (\psi_v \Pi_{1,v}, \psi_v^2 \chi_{1,v})$ locally at every place $v$, producing two $L^2$-orthogonal copies ($m_{\mathrm{cusp}} \ge 2$). This all-place collision is proved **unconditionally** over an explicit Krasner base field $F$ for $\Gamma = (\mathbb{Z}/4\mathbb{Z})^3 \rtimes V_4$ in [`SO6-ALL-PLACE-COLLISION.md`](./SO6-ALL-PLACE-COLLISION.md) (reconciled with $m_{\mathrm{disc}} = 2$ under Arthur's even-orthogonal multiplicity formula).

---

## 1. Type $D_3 = A_3$ Central Maps and the Surjective Quotient $\Phi : \mathrm{GL}_4 \times \mathbb{G}_m \twoheadrightarrow \mathrm{GSO}_6$

Let $K$ be any field of characteristic $\neq 2$. Fix $W = K^4$ with ordered basis $e_1, e_2, e_3, e_4$ and volume form $\omega_4 \in \det(W^*)$ normalized by $\omega_4(e_1 \wedge e_2 \wedge e_3 \wedge e_4) = 1$. On $V := \Lambda^2 W$, define the nondegenerate symmetric bilinear pairing $\langle u, v \rangle_{\omega_4} := \omega_4(u \wedge v)$. In the ordered bivector basis
$$v_0 = e_1 \wedge e_2,\quad v_1 = e_1 \wedge e_3,\quad v_2 = e_1 \wedge e_4,\quad v_3 = e_2 \wedge e_3,\quad v_4 = -e_2 \wedge e_4,\quad v_5 = e_3 \wedge e_4,$$
the Gram matrix is literally **$J_6 = \mathrm{antidiag}(1,1,1,1,1,1)$**. For every $g \in \mathrm{GL}_4$, $\Lambda^2(g)^t J_6 \Lambda^2(g) = \det(g)\, J_6$ and $\det(\Lambda^2(g)) = \det(g)^3 = \nu(\Lambda^2(g))^3$, so $\Lambda^2$ lands in $\mathrm{GSO}_6 = \mathrm{GO}(J_6)^\circ$.

### 1.1 Exact Central Maps and Kernel of $\Phi$

Define the central quotient morphism of split reductive algebraic groups over $K$:
$$\Phi \;:\; \mathrm{GL}_4 \times \mathbb{G}_m \;\longrightarrow\; \mathrm{GSO}_6, \qquad \Phi(g, z) \;:=\; z\,\Lambda^2(g), \qquad \nu\bigl(\Phi(g, z)\bigr) \;=\; z^2 \det(g).$$
- **Exact kernel:** $z\Lambda^2(g) = I_6 \iff \Lambda^2(g) = z^{-1} I_6 \iff g = a I_4$ with $a^2 = z^{-1}$, i.e. $z = a^{-2}$. Thus we have an exact sequence of split algebraic groups over $K$ (and smooth reductive group schemes over $\mathbb{Z}[1/2]$; indeed the differential of $a \mapsto (a I_4, a^{-2})$ at $a=1$ is $(I_4, -2)$, nowhere vanishing):
  $$1 \longrightarrow \mathbb{G}_m \xrightarrow{\;a \mapsto (a I_4,\, a^{-2})\;} \mathrm{GL}_4 \times \mathbb{G}_m \xrightarrow{\;\Phi\;} \mathrm{GSO}_6 \longrightarrow 1.$$
- **Comparison with $\mathrm{Spin}_6 = \mathrm{SL}_4$, $\mathrm{GSpin}_6$, $\mathrm{SO}_6$, and $\mathrm{PSO}_6$:**
  The spin-similitude group $\mathrm{GSpin}_6 := (\mathrm{SL}_4 \times \mathbb{G}_m)/\langle(-I_4, -1)\rangle$ identifies over $K$ via $(h, s) \mapsto (s h, s^2)$ with $\{(g, t) \in \mathrm{GL}_4 \times \mathbb{G}_m : \det g = t^2\}$, sitting in the diagram:

$$
\begin{array}{ccccccc}
\mathrm{Spin}_6 = \mathrm{SL}_4 & \hookrightarrow & \mathrm{GSpin}_6 = \{(g,t) : \det g = t^2\} & \xrightarrow{\;(g,t)\mapsto g\,(\ker=\mu_2)\;} & \mathrm{GL}_4 & \xrightarrow{\;\ker=\mathbb{G}_m\;} & \mathrm{PGL}_4 \\
\Big\downarrow\scriptstyle{\varphi_1 = \Lambda^2\,(\ker=\mu_2)} & & \Big\downarrow\scriptstyle{p_{\mathrm{SO}} : (g,t)\mapsto t^{-1}\Lambda^2(g)\,(\ker=\mathbb{G}_m)} & & \Big\downarrow\scriptstyle{\varphi_2 = \Lambda^2\,(\ker=\mu_2)} & & \Big\downarrow\scriptstyle{\overline{\varphi}\;(\sim)} \\
\mathrm{SO}_6 & = & \mathrm{SO}_6 & \hookrightarrow & \mathrm{GSO}_6 & \xrightarrow{\;\ker=\mathbb{G}_m\;} & \mathrm{PSO}_6 = \mathrm{PGSO}_6
\end{array}
$$

The derived isogeny $\varphi_1 : \mathrm{SL}_4 \to \mathrm{SO}_6$ does **not** identify $\mathrm{GSO}_6$ with $\mathrm{GL}_4$: $\varphi_2 = \Phi|_{\mathrm{GL}_4 \times \{1\}} : \mathrm{GL}_4 \to \mathrm{GSO}_6$ has kernel $\mu_2$ and cokernel $K^\times/(K^\times)^2$ on $K$-points (the generalized spinor norm $\delta_{\mathrm{GSO}}$, with $\delta_{\mathrm{GSO}}(s I_6) = s \bmod (K^\times)^2$!). Adjoining the central scalar factor $\mathbb{G}_m$ restores a **connected** kernel $\mathbb{G}_m$ and full surjectivity.

### 1.2 Surjectivity of $\Phi$ on Rational, Local, Integral-Good, and Adelic Points

**Proposition 1.1 (Surjectivity of $\Phi$ Everywhere and Dual Torus Identification).**
Let $F$ be a number field.
1. **Rational points:** $\Phi : \mathrm{GL}_4(F) \times F^\times \twoheadrightarrow \mathrm{GSO}_6(F)$ is **surjective**, with kernel $\{(a I_4, a^{-2}) : a \in F^\times\}$.
2. **Local points:** For every place $v$ of $F$ (finite or archimedean), $\Phi : \mathrm{GL}_4(F_v) \times F_v^\times \twoheadrightarrow \mathrm{GSO}_6(F_v)$ is **surjective**, with kernel $\{(a I_4, a^{-2}) : a \in F_v^\times\}$.
3. **Integral-good points:** For every finite place $v$ at which $\mathrm{GSO}_6$ is smooth over $\mathcal{O}_v$ (in particular every $v \nmid 2$), $\Phi : \mathrm{GL}_4(\mathcal{O}_v) \times \mathcal{O}_v^\times \twoheadrightarrow \mathrm{GSO}_6(\mathcal{O}_v)$ is **surjective**, with kernel $\{(a I_4, a^{-2}) : a \in \mathcal{O}_v^\times\}$.
4. **Adelic points:** $\Phi : \mathrm{GL}_4(\mathbb{A}_F) \times \mathbb{A}_F^\times \twoheadrightarrow \mathrm{GSO}_6(\mathbb{A}_F)$ is **surjective**, with kernel $K(\mathbb{A}_F) = \{(a I_4, a^{-2}) : a \in \mathbb{A}_F^\times\}$. In particular, $\mathrm{GSO}_6(\mathbb{A}_F) = Z(\mathrm{GSO}_6(\mathbb{A}_F)) \cdot \varphi_2(\mathrm{GL}_4(\mathbb{A}_F))$.
5. **Dual group:** Dualizing $\Phi : \mathrm{GL}_4 \times \mathbb{G}_m \twoheadrightarrow \mathrm{GSO}_6$ identifies $\widehat{\mathrm{GSO}_6}$ with the exact subgroup
   $$\widehat\Phi \;:\; \widehat{\mathrm{GSO}_6} \;\xrightarrow{\;\sim\;}\; \bigl\{(g, c) \in \mathrm{GL}_4(\mathbb{C}) \times \mathbb{C}^\times \;:\; \det(g) = c^2\bigr\} \;=\; \mathrm{GSpin}_6(\mathbb{C}) \;\subset\; \widehat{\mathrm{GL}_4} \times \mathbb{C}^\times.$$

*Proof.* (1) and (2) follow from the exact Galois cohomology sequence of $1 \to \mathbb{G}_m \to \mathrm{GL}_4 \times \mathbb{G}_m \xrightarrow{\Phi} \mathrm{GSO}_6 \to 1$ and Hilbert's Theorem 90 ($H^1(F, \mathbb{G}_m) = H^1(F_v, \mathbb{G}_m) = 1$). (3) holds because over $\operatorname{Spec}\mathcal{O}_v$ (for $v \nmid 2$, where $J_6$ defines a smooth reductive group scheme $\mathrm{GSO}_6$), $\Phi$ is a smooth $\mathbb{G}_m$-torsor and $H^1_{\text{ét}}(\mathcal{O}_v, \mathbb{G}_m) = \operatorname{Pic}(\mathcal{O}_v) = 1$ since $\mathcal{O}_v$ is a local ring. (4) follows immediately from (2) and (3) by definition of the restricted direct product. (5) follows by dualizing the cocharacter quotient $X_*(T_{\mathrm{GL}_4}) \oplus \mathbb{Z} \twoheadrightarrow X_*(T_{\mathrm{GSO}_6})$ with kernel $\mathbb{Z}\cdot(1,1,1,1; -2)$: a character $(\alpha_1, \alpha_2, \alpha_3, \alpha_4; c)$ vanishes on $(1,1,1,1; -2)$ iff $\alpha_1\alpha_2\alpha_3\alpha_4 c^{-2} = 1$, i.e. $\det(g) = c^2$. $\square$

---

## 2. Galois Side: Marked Degree-Four Lifts, Contragredient Swap, and Automatic Irreducibility

Fix an algebraically closed field $k$ of characteristic zero ($\overline{\mathbb{Q}}_\ell$ or $\mathbb{C}$), a group $\Gamma$, and $\rho : \Gamma \to \mathrm{SO}_6(k)$.

### 2.1 Lifting Obstructions, Scalar Characters, and the Square-Root Choice

- A **strict $\mathrm{SL}_4$-lift** $\tilde\rho : \Gamma \to \mathrm{SL}_4(k)$ ($\Lambda^2 \circ \tilde\rho = \rho$) has obstruction $\operatorname{obs}_{\mathrm{SL}_4}(\rho) = w_2(\rho) \in H^2(\Gamma, \mu_2)$; when it vanishes, strict lifts form a torsor under quadratic characters $\tilde\rho \mapsto \eta\tilde\rho$ ($\eta^2 = 1$).
- A **similitude ($\mathrm{GSpin}_6$) lift** $(\tilde\rho, \chi) : \Gamma \to \mathrm{GSpin}_6(k)$ ($\det\tilde\rho = \chi^2$, $\chi^{-1}\Lambda^2(\tilde\rho) = \rho$) has obstruction $\operatorname{obs}_{\mathrm{GSpin}_6}(\rho) \in H^2(\Gamma, k^\times)$ (the image of $w_2(\rho)$). For continuous $\rho : G_F \to \mathrm{SO}_6(\overline{\mathbb{Q}}_\ell)$, Tate's theorem ($H^2(G_F, \mathbb{Q}/\mathbb{Z}) = 0$) kills the continuous obstruction; geometric liftability is governed by Patrikis's Hodge–Tate/archimedean parity condition (Patrikis 2019, Cor. 3.2.15).
- Since $\ker(p_{\mathrm{SO}} : \mathrm{GSpin}_6 \to \mathrm{SO}_6) = \{(s I_4, s^2) : s \in k^\times\}$, all $\mathrm{GSpin}_6$-lifts of a fixed $\rho$ are generated from one lift $(\tilde\rho, \chi)$ by **simultaneous central twists** $(\tilde\rho, \chi) \mapsto (\psi\tilde\rho, \psi^2\chi)$. By contrast, keeping $\tilde\rho$ fixed and changing the square root $\chi \mapsto \eta\chi$ ($\eta^2 = 1$) replaces $\rho$ by its **quadratic twist $\eta \otimes \rho$**.

### 2.2 Exact Orientation Recovery, Contragredient Swap, and Automatic Irreducibility

**Theorem 2.1 (Marked Degree-Four Orientation Recovery and Contragredient-Swap Criterion).**
Let $k = \bar k$, $\operatorname{char} k = 0$, and fix $(V, J_6) = (\Lambda^2 W, \langle -, -\rangle_{\omega_4})$.

1. **Exact contragredient-outer-involution identity:** For **every** $g \in \mathrm{GL}_4(k)$ with $\det(g) = \chi^2$,
   $$\chi\,\Lambda^2(g^{-t}) \;=\; J_6\Bigl(\chi^{-1}\Lambda^2(g)\Bigr) J_6^{-1}, \qquad \det(J_6) = (-1)^3 = -1.$$
   Hence $(\tilde\rho^\vee, \chi^{-1})$ — and identically its central twist $(\chi\otimes\tilde\rho^\vee, \chi)$ — maps under $p_{\mathrm{SO}}$ to the opposite orientation $\widehat\theta(\rho) := J_6 \rho J_6^{-1}$.
2. **Exact bijection on the Zariski-reductive liftable locus:** $(\tilde\rho, \chi) \mapsto \chi^{-1}\Lambda^2(\tilde\rho)$ induces a **bijection**
   $$\frac{\bigl\{(\tilde\rho, \chi) : \Gamma \to \mathrm{GSpin}_6(k) \text{ Zariski-reductive}\bigr\}}{\mathrm{GSpin}_6(k)\text{-conj.} \times \bigl\{(\tilde\rho, \chi) \sim (\psi\tilde\rho, \psi^2\chi)\bigr\}} \;\xrightarrow{\;\sim\;}\; \frac{\bigl\{\rho : \Gamma \to \mathrm{SO}_6(k) \text{ liftable, Zariski-reductive}\bigr\}}{\mathrm{SO}_6(k)},$$
   determined completely by the **1-variable** character pair $(\operatorname{tr}\tilde\rho, \chi)$ modulo $(\psi\operatorname{tr}\tilde\rho, \psi^2\chi)$ (Brauer–Nesbitt).
3. **Exact criterion for contragredient orientation exchange:** For any lift $(\tilde\rho, \chi)$ of $\rho$, the two orientations $\rho$ and $\widehat\theta(\rho)$ are **already $\mathrm{SO}_6(k)$-conjugate** **if and only if** there exists a **quadratic character** $\eta : \Gamma \to \{\pm 1\}$ such that
   $$\tilde\rho^\vee \;\simeq_{\mathrm{GL}_4(k)}\; \eta \chi^{-1} \otimes \tilde\rho \qquad \bigl(\text{equivalently, } \chi\otimes\tilde\rho^\vee \simeq_{\mathrm{GL}_4(k)} \eta\otimes\tilde\rho\bigr).$$
   Otherwise, swapping $(\tilde\rho, \chi) \longleftrightarrow (\tilde\rho^\vee, \chi^{-1})$ (or $(\chi\tilde\rho^\vee, \chi)$) **strictly exchanges** the two distinct $\mathrm{SO}_6(k)$-orientations! *(Note: If $\tilde\rho^\vee \simeq \psi\tilde\rho$ with $(\psi\chi)^2 = \zeta \neq 1$, then $\widehat\theta(\rho) \sim_{\mathrm{SO}_6} \zeta \otimes \rho$, not $\rho$.)*
4. **Middle-exterior $D_3$ constituents:** Under $p_{\mathrm{SO}}$, the two $10$-dimensional middle-exterior constituents $\Lambda^3_+ V, \Lambda^3_- V$ (of $\mathrm{SO}_6$ highest weights $2\omega_2, 2\omega_3$) pull back to $\chi^{-1}\operatorname{Sym}^2(W)$ and $\chi\operatorname{Sym}^2(W^*)$, satisfying $\operatorname{tr}(\chi^{-1}\operatorname{Sym}^2(g)) - \operatorname{tr}(\chi\operatorname{Sym}^2(g^{-t})) = -P_{J_6}(\chi^{-1}\Lambda^2(g))$.

*Proof.* (1) rearranges $\Lambda^2(g)^t J_6 \Lambda^2(g) = \chi^2 J_6$. (2) lifts any $g_0 \in \mathrm{SO}_6(k)$ conjugating $\rho_1$ to $\rho_2$ to $\tilde g_0 \in \mathrm{SL}_4(k)$, forcing $(\tilde g_0 \tilde\rho_1 \tilde g_0^{-1}, \chi_1)$ and $(\tilde\rho_2, \chi_2)$ to differ by a unique central twist $(\psi I_4, \psi^2) \in \ker(p_{\mathrm{SO}})$. (3) applies injectivity from (2) to $(\tilde\rho, \chi)$ and $(\tilde\rho^\vee, \chi^{-1})$: $\chi^{-1} = \psi^2\chi \iff \psi = \eta\chi^{-1}$ ($\eta^2 = 1$), and any $\mathrm{GL}_4$-intertwiner scales over $k = \bar k$ to $\mathrm{SL}_4(k)$. (4) uses $\Lambda^3(\Lambda^2 W) = (\operatorname{Sym}^2 W \otimes \det W) \oplus (\operatorname{Sym}^2 W^* \otimes (\det W)^2)$ and Lemma 3.3 of [`MINIMAL-RECONSTRUCTION-BRIDGE.md`](https://github.com/jawest/langlands-atg/blob/7e8d2abcb7fee53ac62746fce1f6396341803168/research/reductive-reciprocity/MINIMAL-RECONSTRUCTION-BRIDGE.md). $\square$

**Lemma 2.2 (Automatic Irreducibility of $\mathrm{GSpin}_6$-Lifts on the Oriented Discrete Locus).**
Let $\rho : \Gamma \to \mathrm{SO}_6(k)$ be a **discrete** semisimple parameter with nontrivial orientation — a multiplicity-free sum of distinct irreducible **even-dimensional** orthogonal blocks (dimensions $(6)$, $(4,2)$, or $(2,2,2)$). If $\rho = \chi^{-1}\Lambda^2(\tilde\rho)$ admits a $\mathrm{GSpin}_6$-lift $(\tilde\rho, \chi)$, then **$\tilde\rho$ is automatically irreducible**.

*Proof.* Since $\rho$ has reductive Zariski closure and $\ker(p_{\mathrm{SO}}) = \mathbb{G}_m$ is central reductive, $\tilde\rho$ is semisimple. We check all **four** reducible partitions of $4$:
- **$2 + 2$** ($\tilde\rho = \tau_1 \oplus \tau_2$, $\dim\tau_i = 2$ irreducible): $\chi^{-1}\Lambda^2\tilde\rho = (\chi^{-1}\det\tau_1) \oplus (\chi^{-1}\det\tau_2) \oplus (\chi^{-1}\tau_1 \otimes \tau_2)$ contains two $1$-dimensional (odd!) summands — impossible.
- **$3 + 1$** ($\tilde\rho = \tau_3 \oplus \lambda$, $\dim\tau_3 = 3$ irreducible): $\chi^{-1}\Lambda^2\tilde\rho = (\chi^{-1}\lambda \otimes \tau_3) \oplus (\chi^{-1}\det(\tau_3)\otimes\tau_3^\vee)$ is a direct sum of two $3$-dimensional (odd!) irreducible summands — impossible.
- **$2 + 1 + 1$** ($\tilde\rho = \tau_2 \oplus \lambda_1 \oplus \lambda_2$, $\dim\tau_2 = 2$ irreducible): $\chi^{-1}\Lambda^2\tilde\rho = (\chi^{-1}\det\tau_2) \oplus (\chi^{-1}\lambda_1\lambda_2) \oplus (\chi^{-1}\lambda_1\tau_2) \oplus (\chi^{-1}\lambda_2\tau_2)$ contains two $1$-dimensional (odd!) summands — impossible.
- **$1 + 1 + 1 + 1$** ($\tilde\rho = \bigoplus_{i=1}^4 \lambda_i$): $\chi^{-1}\Lambda^2\tilde\rho = \bigoplus_{1 \le i < j \le 4}(\chi^{-1}\lambda_i\lambda_j)$ is a sum of six $1$-dimensional (odd!) summands — impossible.

No reducible partition can occur, so $\tilde\rho$ is irreducible. $\square$

### 2.3 Concrete Tests Where the Marked Degree-$4$ Lift Sees Strictly More Than the $6$-Dim Character

1. **Test 1 — Weidner's $C_4 \times C_4 \to \mathrm{SO}_6$ (reducible, non-discrete):**
   The strict $\mathrm{SL}_4(\mathbb{Z}[i])$-lift $\tilde\rho(x) = \operatorname{diag}(i, 1, -i, 1)$, $\tilde\rho(y) = \operatorname{diag}(i, -i, 1, 1)$ ($\chi = 1$) satisfies $\Lambda^2(\tilde\rho) = \rho_1$ and $\Lambda^2(\tilde\rho^\vee) = J_6 \rho_1 J_6^{-1} \sim_{\mathrm{SO}_6} \rho_2$. Every $1$-variable $\mathrm{SO}_6$-character matches ($P_{J_6} \equiv 0$, $\Lambda^3_+ \simeq \Lambda^3_-$), yet at $x y$, $\operatorname{tr}(\tilde\rho(xy)) = -2i \neq +2i = \operatorname{tr}(\tilde\rho^\vee(xy))$ and no quadratic twist $\eta\tilde\rho$ matches $\tilde\rho^\vee$. *(Non-discrete in $\mathrm{SO}_6$: lands in the split maximal torus.)*
2. **Test 2 — Irreducible, discrete, one-input-blind finite $2$-group $\Gamma = (\mathbb{Z}/4\mathbb{Z})^3 \rtimes V_4$ (order $256$, verified in exact $\mathbb{Z}[i]$ arithmetic in §4):**
   Let $A = (\mathbb{Z}/4\mathbb{Z})^3$ with the four characters $c_0(a) = a_0$, $c_1(a) = a_1$, $c_2(a) = a_2$, $c_3(a) = -(a_0 + a_1 + a_2)$ summing to $0 \bmod 4$, permuted by $V_4 = \{\mathrm{id}, (01)(23), (02)(13), (03)(12)\} \le A_4$, and set
   $$\tilde\rho \;:=\; \operatorname{Ind}_A^\Gamma\bigl(a \mapsto i^{a_0}\bigr) \;:\; \Gamma \;\longrightarrow\; \mathrm{SL}_4(\mathbb{Z}[i]) \qquad (\chi = 1).$$
   Exact $\mathbb{Z}[i]$ calculation (§4) proves:
   - $\tilde\rho$ is **absolutely irreducible** ($\sum_{g \in \Gamma} |\operatorname{tr}\tilde\rho(g)|^2 = 256$), landing strictly in $\mathrm{SL}_4(\mathbb{Z}[i])$.
   - $\rho = \Lambda^2(\tilde\rho)$ is **discrete even-block ($2 + 2 + 2$)** ($\frac{1}{256}\sum |\operatorname{tr}\rho|^2 = 3$: three distinct irreducible $2$-dimensional orthogonal blocks).
   - **$P_{J_6}(\rho(g)) = 0$ on ALL $256$ elements $g \in \Gamma$** (so every $1$-variable $\mathrm{SO}_6$-character matches between $\rho$ and $\widehat\theta(\rho)$, including $\Lambda^3_+ \simeq \Lambda^3_-$!).
   - **Yet $\rho \not\sim_{\mathrm{SO}_6} \widehat\theta(\rho)$**, witnessed both by the exact polarized Pfaffian $Q_{J_6}(\rho(1,0,0), \rho(0,1,0), \rho(0,0,1)) = -16i \neq +16i$ AND by the four traces on the marked degree-$4$ lift at $a_1 = (1,1,0)$, $a_2 = (1,0,1)$, $a_3 = (0,1,1)$, and $a_1 + a_2 + a_3 = (2,2,2)$: any character $\psi : \Gamma \to \mathbb{C}^\times$ (of any order!) satisfying $\tilde\rho^\vee \simeq \psi \otimes \tilde\rho$ must satisfy $\psi(a_k) = -1$ for $k = 1, 2, 3$ (since $\operatorname{tr}\tilde\rho(a_k) = +2i$ vs. $-2i$), forcing $\psi(2,2,2) = (-1)^3 = -1$, whereas $\tilde\rho(2,2,2) = -I_4 = \tilde\rho^\vee(2,2,2)$ forces $\psi(2,2,2) = +1$, contradiction! (For the full unconditional all-place number-field realization of this group, see [`SO6-ALL-PLACE-COLLISION.md`](./SO6-ALL-PLACE-COLLISION.md).)
3. **Test 3 — Irreducible moving discrete example vs. self-dual control (verified in exact $\mathbb{Q}(\zeta_{15})$ and $\mathbb{Q}(\zeta_5)$ arithmetic in §4):**
   For $\Gamma = C_{15} \rtimes C_4$ ($b a b^{-1} = a^2$), $\tilde\rho = \operatorname{Ind}_{C_{15}}^\Gamma(a \mapsto \zeta_{15})$ is irreducible with nontrivial order-$4$ character $\chi(b) = i$, $\rho = r_4 \oplus r_2$ ($4+2$ even blocks), $\operatorname{tr}(\tilde\rho(a)) = \frac{1 + i\sqrt{15}}{2} \neq \frac{1 - i\sqrt{15}}{2}$, and $P_{J_6}(\rho(a))^2 = -15 \neq 0$; by contrast, on $F_{20} = C_5 \rtimes C_4$, $\tilde\rho^\vee \simeq \tilde\rho \simeq \chi^{-1}\tilde\rho$ ($\eta = 1$) and $\rho = r_4 \oplus \mathbf{1} \oplus \chi_2$ has odd blocks ($4+1+1$), so orientations coincide.

---

## 3. Automorphic Theorem: Unique $\mathrm{GSO}_6$ Realization, Embedded $\mathrm{SO}_6$ Restriction Space, and Exact Obstructions

Let $F$ be a number field.

### 3.1 The $\mathrm{GSO}_6$ Stage: Exact Bijection, Multiplicity One, and Resolution of Quadratic Twists

**Theorem 3.1 (Unique Cuspidal $\mathrm{GSO}_6$ Realization via $\Phi : \mathrm{GL}_4 \times \mathbb{G}_m \twoheadrightarrow \mathrm{GSO}_6$).**
Fix a Hecke character $\chi : \mathbb{A}_F^\times / F^\times \to \mathbb{C}^\times$. Define the maps
$$\Phi_! \;:\; \mathcal{A}_{\mathrm{cusp}}\bigl(\mathrm{GL}_4,\, \chi^2\bigr) \;\longrightarrow\; \mathcal{A}_{\mathrm{cusp}}\bigl(\mathrm{GSO}_6,\, \chi\bigr), \qquad (\Phi_! f)\bigl(z\,\Lambda^2(g)\bigr) \;:=\; \chi(z)\, f(g),$$
$$\Phi^* \;:\; \mathcal{A}_{\mathrm{cusp}}\bigl(\mathrm{GSO}_6,\, \chi\bigr) \;\longrightarrow\; \mathcal{A}_{\mathrm{cusp}}\bigl(\mathrm{GL}_4,\, \chi^2\bigr), \qquad (\Phi^* F)(g) \;:=\; F\bigl(\Lambda^2(g)\bigr).$$
Then:
1. **Well-defined two-sided isomorphism:** $\Phi_!$ and $\Phi^*$ are well-defined, mutually inverse $\mathbb{C}$-linear isomorphisms respecting right translation via $R(z\Lambda^2(g))\,\Phi_!(f) = \chi(z)\,\Phi_!(R(g) f)$.
2. **Exact bijection on irreducible cuspidal realizations (multiplicity one & global genericity):** $\Phi_!$ and $\Phi^*$ induce a **bijection**
   $$\Bigl\{\text{irreducible cuspidal } \Pi \subset \mathcal{A}_{\mathrm{cusp}}(\mathrm{GL}_4) \text{ with } \omega_\Pi = \chi^2\Bigr\} \;\xleftrightarrow[\;\Phi^*\;]{\;\Phi_!\;}\; \Bigl\{\text{irreducible cuspidal } \sigma \subset \mathcal{A}_{\mathrm{cusp}}(\mathrm{GSO}_6) \text{ with } \omega_\sigma = \chi\Bigr\}.$$
   Every irreducible cuspidal $\sigma$ of $\mathrm{GSO}_6(\mathbb{A}_F)$ occurs with **multiplicity $1$** in $\mathcal{A}_{\mathrm{cusp}}(\mathrm{GSO}_6)$ and is **globally generic** (inherited directly from Shalika's multiplicity-one and genericity theorems on $\mathrm{GL}_4$).
3. **Normalized good-place Satake parameters (shift-free in $L$-algebraic normalization):** At every good unramified finite place $v$ (where $\Pi_v, \chi_v$ are unramified and $\Phi(\mathrm{GL}_4(\mathcal{O}_v) \times \mathcal{O}_v^\times) = \mathrm{GSO}_6(\mathcal{O}_v)$), the positive roots of $\mathrm{GSO}_6$ pull back identically to the six positive roots of $\mathrm{GL}_4$, so $\delta_{B_{\mathrm{GSO}_6}}(\Phi(t, z)) = \delta_{B_{\mathrm{GL}_4}}(t)$ with **zero shift**. Thus the unramified Satake parameter of $\sigma_v = \Phi_!(\Pi_v, \chi_v)$ under $\widehat\Phi : \widehat{\mathrm{GSO}_6} \xrightarrow{\sim} \mathrm{GSpin}_6(\mathbb{C})$ is literally
   $$s(\sigma_v) \;=\; \bigl(\operatorname{diag}(\alpha_1, \alpha_2, \alpha_3, \alpha_4),\; c_v\bigr) \;\in\; \mathrm{GSpin}_6(\mathbb{C}) / S_4 \qquad \bigl(c_v = \chi_v(\varpi_v),\;\; \alpha_1\alpha_2\alpha_3\alpha_4 = c_v^2\bigr),$$
   whose image under $p_{\mathrm{SO}}$ in $\widehat T_{\mathrm{SO}_6} / W_{\mathrm{SO}_6}$ is $c_v^{-1}\Lambda^2(\operatorname{diag}(\alpha_1, \alpha_2, \alpha_3, \alpha_4))$.
4. **Explicit resolution of quadratic twists and exact twist dictionary:**
   - **No nontrivial quadratic twist $\Pi \otimes \eta$ ($\eta^2 = 1$, $\Pi \otimes \eta \not\simeq \Pi$) can occur for the same $\mathrm{GSO}_6$-representation $\sigma$ with $\chi = \omega_\sigma$ fixed!** Although $\varphi_2(\mathrm{GL}_4(\mathbb{A}_F))$ has square-class cokernel $\mathbb{A}_F^\times/(\mathbb{A}_F^\times)^2$ inside $\mathrm{GSO}_6(\mathbb{A}_F)$, Proposition 1.1(4) shows $\mathrm{GSO}_6(\mathbb{A}_F) = Z(\mathrm{GSO}_6(\mathbb{A}_F))\cdot\varphi_2(\mathrm{GL}_4(\mathbb{A}_F))$, and $Z(\mathrm{GSO}_6(\mathbb{A}_F))$ acts by the single scalar $\chi$; hence $\sigma|_{\varphi_2(\mathrm{GL}_4(\mathbb{A}_F))}$ is **strictly irreducible** and equals $\Pi$ alone!
   - Instead, all twists and the outer involution $\theta = \operatorname{Ad}(J_6)$ satisfy the exact identities:
     $$\Phi_!\bigl(\psi \otimes \Pi,\; \psi^2 \chi\bigr) \;=\; (\psi \circ \nu) \otimes \Phi_!(\Pi,\; \chi) \qquad (\forall \psi \in \widehat{\mathbb{A}_F^\times/F^\times}),$$
     $$\Phi_!\bigl(\eta \otimes \Pi,\; \chi\bigr) \;=\; (\eta \circ \nu) \otimes \Phi_!(\Pi,\; \chi), \qquad \Phi_!\bigl(\Pi,\; \eta\chi\bigr) \;=\; (\eta \circ \delta_{\mathrm{GSO}}) \otimes \Phi_!(\Pi,\; \chi) \qquad (\forall \eta^2 = 1),$$
     $$\Phi_!(\Pi,\; \chi)^\theta \;=\; \Phi_!\bigl(\chi \otimes \Pi^\vee,\; \chi\bigr).$$

*Proof.*
- *Kernel invariance & well-definedness:* If $z'\Lambda^2(g') = z\Lambda^2(g)$, then $(g', z') = (a g, a^{-2} z)$ for $a \in \mathbb{A}_F^\times$, so $\chi(z') f(g') = \chi(a)^{-2}\chi(z)\omega_\Pi(a) f(g) = \chi(z) f(g)$ because $\omega_\Pi = \chi^2$. By Proposition 1.1(4), $\Phi$ is surjective on $\mathbb{A}_F$-points, so $\Phi_! f$ is defined everywhere on $\mathrm{GSO}_6(\mathbb{A}_F)$, with central character $\chi$ on $s I_6 = \Phi(I_4, s)$. Clearly $\Phi^* \circ \Phi_! = \mathrm{id}$ and $\Phi_! \circ \Phi^* = \mathrm{id}$ (since $F(z\Lambda^2(g)) = \chi(z) F(\Lambda^2(g))$).
- *Rational invariance:* For $\gamma \in \mathrm{GSO}_6(F)$, Proposition 1.1(1) writes $\gamma = \zeta \Lambda^2(\gamma_0)$ with $\gamma_0 \in \mathrm{GL}_4(F), \zeta \in F^\times$; then $(\Phi_! f)(\gamma \cdot z\Lambda^2(g)) = \chi(\zeta z) f(\gamma_0 g) = \chi(z) f(g)$.
- *Smoothness, finiteness, and moderate growth:* Because $\Phi$ is a surjective submersion at archimedean places and an open surjective homomorphism at finite places mapping open compact subgroups onto open compact subgroups, smoothness, $K$-finiteness, and $\mathcal{Z}(\mathfrak{g}_\infty)$-finiteness transfer identically between $F$ and $f \boxtimes \chi$. For moderate growth, given $h = \Phi(g, z) \in \mathrm{GSO}_6(\mathbb{A}_F)$, adjusting by $(a I_4, a^{-2}) \in K(\mathbb{A}_F)$ lets us normalize $|a^{-2} z|_v = 1$ at archimedean places ($a_v = |z_v|^{1/2} > 0$) and $|a^{-2} z|_v \in [q_v^{-1}, 1]$ at finite places, bounding the height $\|(g', z')\|$ polynomially by $\|h\|_{\mathrm{GSO}_6}$; hence moderate growth of $f$ and $\chi$ implies moderate growth of $\Phi_! f$, and conversely.
- *Constant terms & cuspidality:* Because $K = \ker(\Phi)$ is central, $P \mapsto Q = \Phi(P \times \mathbb{G}_m)$ bijects proper $F$-parabolics of $\mathrm{GL}_4$ onto proper $F$-parabolics of $\mathrm{GSO}_6$, with $\Phi : N_P \xrightarrow{\sim} N_Q$ matching unipotent radicals and Haar measures. Thus $(\Phi_! f)_{N_Q}(z\Lambda^2(g)) = \chi(z)\, f_{N_P}(g)$, so $\Phi_! f$ is cuspidal iff $f$ is cuspidal.
- *Irreducibility, multiplicity one, Satake, and twists:* Because $R(z\Lambda^2(g))\Phi_!(f) = \chi(z)\Phi_!(R(g) f)$, a subspace $W \subset \mathcal{A}_{\mathrm{cusp}}(\mathrm{GSO}_6, \chi)$ is $\mathrm{GSO}_6(\mathbb{A}_F)$-invariant iff $\Phi^*(W)$ is $\mathrm{GL}_4(\mathbb{A}_F)$-invariant, establishing (2) and the first bullet of (4). For (3), the six positive roots of $\mathrm{GSO}_6$ on $z\Lambda^2(\operatorname{diag}(t_1,t_2,t_3,t_4))$ are $t_2/t_3, t_2/t_4, t_3/t_4, t_1/t_4, t_1/t_3, t_1/t_2$, identical to $\mathrm{GL}_4$, giving $\delta_{B_{\mathrm{GSO}_6}} \circ \Phi = \delta_{B_{\mathrm{GL}_4}}$ and exact Satake matching via Proposition 1.1(5). The twist formulas in (4) follow directly from $\nu(z\Lambda^2(g)) = z^2\det g$, $\delta_{\mathrm{GSO}}(z\Lambda^2(g)) = z \bmod (\mathbb{A}_F^\times)^2$, and $J_6 (z\Lambda^2(g)) J_6^{-1} = (z\det g)\Lambda^2(g^{-t})$. $\square$

*(Explicit $L$-algebraicity hypothesis: Knowing $\Pi$ is $L$-algebraic on $\mathrm{GL}_4$ implies $\omega_\Pi = \chi^2$ is $L$-algebraic, which forces the archimedean exponents of $\chi$ to lie in $\frac{1}{2}\mathbb{Z}$, NOT automatically in $\mathbb{Z}$! Thus **$L$-algebraicity of $\chi$** is retained as an explicit hypothesis whenever invoking `gln` for $(\Pi, \chi)$.)*

### 3.2 Exact Embedded $\mathrm{SO}_6$ Restriction Space, Fixed Whittaker Datum, and Abstract Constituents

For each irreducible cuspidal $\sigma = \Phi_!(\Pi, \chi) \subset \mathcal{A}_{\mathrm{cusp}}(\mathrm{GSO}_6)$, define its **embedded $\mathrm{SO}_6$ restriction space**
$$\mathcal{R}_{\mathrm{SO}_6}(\Pi, \chi) \;:=\; \operatorname{Res}^{\mathrm{GSO}_6}_{\mathrm{SO}_6}\bigl(\Phi_!(\Pi, \chi)\bigr) \;\subset\; \mathcal{A}_{\mathrm{cusp}}(\mathrm{SO}_6).$$

**Theorem 3.2 (Embedded $\mathrm{SO}_6$ Restriction-Space Bijection on the Irreducible Liftable Locus).**
1. *(Unconditional automorphic equivalence)* For two irreducible cuspidal pairs $(\Pi_1, \chi_1)$ and $(\Pi_2, \chi_2)$ ($\omega_{\Pi_j} = \chi_j^2$), the following three statements are equivalent:
   - (a) $\mathcal{R}_{\mathrm{SO}_6}(\Pi_1, \chi_1) = \mathcal{R}_{\mathrm{SO}_6}(\Pi_2, \chi_2)$ as subspaces of $\mathcal{A}_{\mathrm{cusp}}(\mathrm{SO}_6)$;
   - (b) $\mathcal{R}_{\mathrm{SO}_6}(\Pi_1, \chi_1)$ and $\mathcal{R}_{\mathrm{SO}_6}(\Pi_2, \chi_2)$ are **not $L^2$-orthogonal** in $L^2_{\mathrm{cusp}}(\mathrm{SO}_6(F)\backslash\mathrm{SO}_6(\mathbb{A}_F))$;
   - (c) There exists a Hecke character $\psi : \mathbb{A}_F^\times / F^\times \to \mathbb{C}^\times$ such that $\Phi_!(\Pi_2, \chi_2) = (\psi \circ \nu) \otimes \Phi_!(\Pi_1, \chi_1)$, equivalently **$(\Pi_2, \chi_2) \simeq (\psi \otimes \Pi_1,\, \psi^2 \chi_1)$**.
   Moreover, $\mathcal{R}_{\mathrm{SO}_6}(\Pi, \chi)^\theta = \mathcal{R}_{\mathrm{SO}_6}(\chi\Pi^\vee, \chi)$, which equals $\mathcal{R}_{\mathrm{SO}_6}(\Pi, \chi)$ iff $\Pi^\vee \simeq \eta\chi^{-1}\Pi$ for some quadratic character $\eta$.
2. *(Conditional oriented bijection via `gln`)* Assume `gln` reciprocity for $\mathrm{GL}_4$ and $\mathrm{GL}_1$ (in $L$-algebraic normalization). Restrict to pairs $(\Pi, \chi)$ where **both $\Pi$ and $\chi$ are $L$-algebraic** ($\omega_\Pi = \chi^2$, $\Pi$ cuspidal). Then $\mathcal{R}_{\mathrm{SO}_6}(\Pi, \chi) \longleftrightarrow [\chi_{\mathrm{Gal}}^{-1}\Lambda^2(\tilde\rho)]_{\mathrm{SO}_6}$ is an **exact oriented bijection**
   $$\frac{\bigl\{(\tilde\rho, \chi) : G_F \to \mathrm{GSpin}_6(\overline{\mathbb{Q}}_\ell) \text{ irred. geom.}\bigr\}}{\mathrm{GSpin}_6\text{-conj.} \times \bigl\{(\tilde\rho, \chi) \sim (\psi\tilde\rho, \psi^2\chi)\bigr\}} \;\xleftrightarrow{\;\sim\;}\; \Bigl\{\mathcal{R}_{\mathrm{SO}_6}(\Pi, \chi) \subset \mathcal{A}_{\mathrm{cusp}}(\mathrm{SO}_6) \;:\; \Pi \text{ cusp. } L\text{-alg.},\;\; \chi \; L\text{-alg.},\;\; \omega_\Pi = \chi^2\Bigr\},$$
   matching unramified $\mathrm{SO}_6$-Satake parameters inside $\widehat T_{\mathrm{SO}_6}/W_{\mathrm{SO}_6}$ at every good finite place and matching $\theta$ with $\widehat\theta$.

*Proof.* (a) $\Rightarrow$ (b) is trivial (since $\sigma_1$ is globally generic on $U \subset \mathrm{SO}_6$, $\mathcal{R}_{\mathrm{SO}_6}(\sigma_1) \neq 0$), and (c) $\Rightarrow$ (a) is immediate since $\nu|_{\mathrm{SO}_6} = 1$. For (b) $\Rightarrow$ (c): after replacing $\sigma_1$ by $(|\cdot|^a \circ \nu) \otimes \sigma_1$ (which preserves $\mathcal{R}_{\mathrm{SO}_6}(\sigma_1)$), we may assume $\chi_1 \bar\chi_2$ is unitary on $C_F = \mathbb{A}_F^\times/F^\times$. Pick smooth $F_1 \in \sigma_1, F_2 \in \sigma_2$ with $\langle F_1|_{\mathrm{SO}_6}, F_2|_{\mathrm{SO}_6} \rangle_{L^2} \neq 0$, and put
$$\phi(t) \;:=\; \int_{\mathrm{SO}_6(F)\backslash\mathrm{SO}_6(\mathbb{A}_F)} F_1(h g_t)\,\overline{F_2(h g_t)}\,dh \qquad \bigl(t \in C_F,\;\; \nu(g_t) = t\bigr).$$
Then $\phi(1) \neq 0$, and for $s \in \mathbb{A}_F^\times$ with $s I_6$ ($\nu(s I_6) = s^2$), $\phi(s^2 t) = (\chi_1\bar\chi_2)(s)\,\phi(t)$. Whenever $s^2 \in F^\times$, $g_{s^2}$ can be chosen in $\mathrm{GSO}_6(F)$, forcing $(\chi_1\bar\chi_2)(s) = 1$; thus $\chi_1\bar\chi_2$ factors through $C_F^2$ and extends by Pontryagin duality to a unitary character $\psi_0$ of $C_F$ with $\psi_0^2 = \chi_2 \chi_1^{-1}$. Now $\psi_0(t)\phi(t)$ is a nonzero continuous function on the **compact** abelian group $C_F / C_F^2$ (since $\mathbb{R}_{>0} \subset C_F^2$), so Fourier inversion yields a quadratic character $\eta : C_F / C_F^2 \to \{\pm 1\}$ with $\int_{C_F/C_F^2} \eta(t)\psi_0(t)\phi(t)\,dt \neq 0$. Setting $\psi := \eta\psi_0$ (still obeying $\psi^2\chi_1 = \chi_2$), the $L^2$-inner product of $(\psi\circ\nu)\otimes\sigma_1$ and $\sigma_2$ in $L^2_{\mathrm{cusp}}(\mathrm{GSO}_6(F)\backslash\mathrm{GSO}_6(\mathbb{A}_F), \chi_2)$ is nonzero! By **multiplicity one on $\mathrm{GSO}_6$** (Theorem 3.1(2)), $\sigma_2 = (\psi\circ\nu)\otimes\sigma_1$. Part (2) combines (1) with Theorem 2.1(2) and `gln` for $\mathrm{GL}_4, \mathrm{GL}_1$. $\square$

**Proposition 3.3 (Fixed Whittaker Datum $\mathfrak{w}$ vs. Abstract $\mathrm{SO}_6$ Constituents — Exact Hypotheses).**
Fix a global Whittaker datum $\mathfrak{w} = (U, \psi_U)$ on split $\mathrm{SO}_6$ (pulling back via $\Phi$ to the standard Whittaker datum on $\mathrm{GL}_4$, since $\Phi : U_{\mathrm{GL}_4} \xrightarrow{\sim} U_{\mathrm{SO}_6} = U_{\mathrm{GSO}_6}$).
1. **Local uniqueness & global embedded occurrence of the $\mathfrak{w}$-generic constituent (unconditional):** At every place $v$, $\sigma_v|_{\mathrm{SO}_6(F_v)} = \bigoplus_j \pi_{v,j}^{\oplus m_{v,j}}$ is a finite direct sum of irreducibles (Gelbart–Knapp, *J. Funct. Anal.* **45** (1982), Lem. 2.1). Applying $\operatorname{Hom}_{U(F_v)}(-, \psi_{U,v})$ and Shalika's local Whittaker uniqueness on $\mathrm{GL}_4(F_v)$ yields $1 = \sum_j m_{v,j}\dim\operatorname{Hom}_{U(F_v)}(\pi_{v,j}, \psi_{U,v})$, forcing **exactly one** irreducible constituent $\pi_v^{\mathfrak{w}}(\sigma_v)$ to be $\mathfrak{w}_v$-generic, with **multiplicity $1$** inside $\sigma_v|_{\mathrm{SO}_6(F_v)}$. *(This uses only Shalika's Whittaker uniqueness, not an unjustified multiplicity-free claim from the abelian quotient alone; for full multiplicity-freeness of $\mathrm{GSO}_{2n}(F_v) \to \mathrm{SO}_{2n}(F_v)$, see independently Adler–Prasad 2006, Thm. 1.4, and Xu 2016.)* Globally, because the nonzero global Whittaker integral $W_{\mathfrak{w}}$ on $\sigma$ factors through the surjective restriction $r : \sigma \twoheadrightarrow \mathcal{R}_{\mathrm{SO}_6}(\sigma)$ (as $U(\mathbb{A}_F) \subset \mathrm{SO}_6(\mathbb{A}_F)$), the unique multiplicity-$1$ globally $\mathfrak{w}$-generic constituent $\pi^{\mathfrak{w}}(\sigma) := \bigotimes'_v \pi_v^{\mathfrak{w}}(\sigma_v)$ of $\sigma|_{\mathrm{SO}_6(\mathbb{A}_F)}$ cannot lie in $\ker(r)$ and embeds injectively as the unique globally $\mathfrak{w}$-generic subspace $\pi^{\mathfrak{w}}(\sigma) \hookrightarrow \mathcal{R}_{\mathrm{SO}_6}(\sigma) \subset \mathcal{A}_{\mathrm{cusp}}(\mathrm{SO}_6)$.
2. **Exact criterion for abstract $\mathrm{SO}_6$ collision:** Two globally inequivalent similitude-twist classes $[\sigma_1] \neq [\sigma_2]$ yield **isomorphic abstract** globally $\mathfrak{w}$-generic representations $\pi^{\mathfrak{w}}(\sigma_1) \simeq \pi^{\mathfrak{w}}(\sigma_2)$ **if and only if** at **every** place $v$ there exists a **local** character $\psi_v : F_v^\times \to \mathbb{C}^\times$ such that
   $$\bigl(\Pi_{2,v},\; \chi_{2,v}\bigr) \;\simeq\; \bigl(\psi_v \otimes \Pi_{1,v},\; \psi_v^2 \chi_{1,v}\bigr) \qquad \forall v.$$
   Whenever this holds without a global $\psi$, the single abstract representation $\pi_0 := \pi^{\mathfrak{w}}(\sigma_1)$ receives **two $L^2$-orthogonal embedded copies** ($V_1 \subset \mathcal{R}_{\mathrm{SO}_6}(\sigma_1)$, $V_2 \subset \mathcal{R}_{\mathrm{SO}_6}(\sigma_2)$ by Theorem 3.2(1)), forcing $m_{\mathrm{cusp}}(\pi_0) \ge 2$.
3. **Exact injectivity assertion on a chosen subfamily $\mathcal{S}$:** On a specified subfamily $\mathcal{S}$ of similitude-twist classes $[\sigma]$, the map $[\sigma] \mapsto [\pi^{\mathfrak{w}}(\sigma)]$ into abstract globally $\mathfrak{w}$-generic $\mathrm{SO}_6$-representations is injective **if and only if** no two distinct $[\sigma_1], [\sigma_2] \in \mathcal{S}$ satisfy the all-place local twist equivalence in (2). Total cuspidal multiplicity one ($m_{\mathrm{cusp}}(\pi^{\mathfrak{w}}(\sigma)) = 1$ in all of $\mathcal{A}_{\mathrm{cusp}}(\mathrm{SO}_6)$) is **sufficient** for injectivity on $\mathcal{S}$, though not automatically necessary (since a second copy could lie outside $\mathcal{S}$).

### 3.3 Worked All-Place Collision: Unique $\mathrm{GSO}_6$ Step, Yet Exact Abstract $\mathrm{SO}_6$ Multiplicity $2$

The companion proof note [`SO6-ALL-PLACE-COLLISION.md`](./SO6-ALL-PLACE-COLLISION.md) (with its Lean 4 finite group certificate [`ReductiveReciprocity.SO6Collision`](../../lean/reductive-reciprocity/SO6_COLLISION.md)) turns the finite $2$-group $\Gamma = (\mathbb{Z}/4\mathbb{Z})^3 \rtimes V_4$ (order $256$) from §2.3 (Test 2) into an **unconditional all-place collision with exact generic cuspidal multiplicity $2$** over a totally imaginary number field $F$ (constructed from a Shafarevich realization $L/\mathbb{Q}$ via weak approximation and Krasner's lemma so that $E = FL/F$ is **everywhere unramified** with $\operatorname{Gal}(E/F) \cong \Gamma$, avoiding solvable base change from $\mathbb{Q}$ to $F$):
- Building $\Pi = \mathrm{AI}_{K_1/F}(\mathrm{AI}_{K_2/K_1}(\psi_{\mathrm{aut}}))$ directly over $F$ via two cyclic quadratic automorphic inductions yields an everywhere-unramified cuspidal $L$-algebraic $\Pi$ on $\mathrm{GL}_4(\mathbb{A}_F)$ with $\omega_\Pi = \mathbf{1} = \mathbf{1}^2$.
- **Unique $\mathrm{GSO}_6$ & orthogonal embedded $\mathrm{SO}_6$ spaces:** $\sigma = \Phi_!(\Pi, \mathbf{1})$ and $\sigma^\theta = \Phi_!(\Pi^\vee, \mathbf{1})$ are unique, multiplicity-one, distinct cuspidal representations of $\mathrm{GSO}_6(\mathbb{A}_F)$, and no global Hecke character $\psi$ (even not factoring through $\Gamma$) satisfies $\Pi^\vee \simeq \psi \otimes \Pi$; hence $\mathcal{R}_{\mathrm{SO}_6}(\sigma) \perp \mathcal{R}_{\mathrm{SO}_6}(\sigma^\theta)$ in $\mathcal{A}_{\mathrm{cusp}}(\mathrm{SO}_6)$.
- **All-place abstract $\mathrm{SO}_6$ collision (Theorem 1) & unconditional exact multiplicity $2$ (Theorem 2):** Because $E/F$ is everywhere unramified and totally imaginary, at **every** place $v$ of $F$ (finite and complex archimedean) $\Pi_v^\vee \simeq \eta_v \otimes \Pi_v$ ($\eta_v^2 = \mathbf{1}$), giving $\pi^{\mathfrak{w}}(\sigma) \simeq \pi^{\mathfrak{w}}(\sigma^\theta)$ as **abstract** $\mathrm{SO}_6(\mathbb{A}_F)$-representations while $V_+ = \pi^{\mathfrak{w}}(\sigma)$ and $V_- = \pi^{\mathfrak{w}}(\sigma^\theta)$ are $L^2$-orthogonal copies ($m_{\mathrm{cusp}}(\pi_0) \ge 2$, Theorem 1). Separately, computing the Labesse–Schwermer global-versus-local twist quotient ([arXiv:1812.03033, Thm. 5.4.1](https://arxiv.org/pdf/1812.03033#page=13)) via iterated cyclic base change and $2$-group automorphic descent proves unconditionally (without Arthur or `gln`) the matching upper bound $m_{\mathrm{cusp}}(\pi_0) = 2$ (Theorem 2): the multiplicity space $\operatorname{Hom}_{\mathrm{SO}_6(\mathbb{A}_F)}(\pi_0, \mathcal{A}_{\mathrm{cusp}}(\mathrm{SO}_6))$ is two-dimensional and $\mathcal{A}_{\mathrm{cusp}}(\mathrm{SO}_6)[\pi_0] = V_+ \oplus V_-$, reconciling with Arthur's even-orthogonal multiplicity formula (`quasi-split-even-orthogonal.md` §4.2, Case C for $\Psi = \Sigma_1[1] \boxplus \Sigma_2[1] \boxplus \Sigma_3[1]$). Neither the Whittaker functional $W_{\mathfrak{w}}$ nor the rational outer involution $\theta$ (whose eigenspaces correspond to $V_+ \pm V_-$) labels the two embedded lines; the unordered pair $\{V_+, V_-\}$ is recovered from the two specified $\mathrm{GSO}_6$-realizations (and by the $H^+$-conjugation action of $\mathrm{GSO}_6(F)$ via Labesse–Schwermer $(\star)$), while labelling $V_+$ vs. $V_-$ requires the marked choice $\Pi$ vs. $\Pi^\vee$.

### 3.4 Testing Descent from a Cyclic Extension Separately (Hecke Coboundary vs. Classical Hilbert 90)

Suppose over a finite cyclic extension $E/F$ ($\operatorname{Gal}(E/F) = \langle\sigma\rangle$), we have a cuspidal $L$-algebraic $\Pi_E$ on $\mathrm{GL}_4(\mathbb{A}_E)$ with $\omega_{\Pi_E} = \chi_E^2$ ($\chi_E = \chi \circ N_{E/F}$) whose `gln` partner $(\tilde\rho_E, \chi_E)$ lifts the oriented restriction $\rho|_{G_E}$ of a split $\mathrm{SO}_6$-parameter $\rho : G_F \to \mathrm{SO}_6(\overline{\mathbb{Q}}_\ell)$.

1. **Distinguishing the Hecke-character coboundary from classical Hilbert 90:**
   Since $\rho|_{G_E}^\sigma \sim_{\mathrm{SO}_6} \rho|_{G_E}$ and $\chi_E^\sigma = \chi_E$, Theorem 2.1(2) forces $\Pi_E^\sigma \simeq \delta_E \otimes \Pi_E$ for a quadratic Hecke character $\delta_E \in \widehat{C_E}$ ($\delta_E^2 = 1$). To untwist $\Pi_E$ to a $\sigma$-invariant representation $\mu^{-1}\otimes\Pi_E$, we need a **coboundary** $\delta_E = \mu^\sigma / \mu$ in $\widehat{C_E}$ — which is **NOT** given by classical Hilbert 90 on $H^1(\operatorname{Gal}(E/F), E^\times) = 1$ alone! Specifically:
   - Classical Hilbert 90 ($H^1(\operatorname{Gal}(E/F), E^\times) = 1$) applied to $1 \to E^\times \to \mathbb{A}_E^\times \to C_E \to 1$ proves $C_E^{\operatorname{Gal}(E/F)} = C_F$ (i.e. $\ker(1 - \sigma : C_E \to C_E) = C_F$).
   - Taking the Pontryagin dual on Hecke characters $\widehat{C_E}$ shows that $\delta_E = \mu^\sigma / \mu$ for some $\mu \in \widehat{C_E}$ **if and only if $\delta_E|_{C_F} = 1$** — strictly stronger than norm-triviality $\prod_{j=0}^{d-1} \delta_E^{\sigma^j} = 1$ (which only tests $\delta_E|_{N_{E/F}(C_E)} = 1$)! The quotient is the **nontrivial** cohomology group
     $$H^1\bigl(\operatorname{Gal}(E/F),\, \widehat{C_E}\bigr) \;=\; \frac{\{\delta_E \in \widehat{C_E} : \delta_E|_{N_{E/F}(C_E)} = 1\}}{\{\mu^\sigma / \mu : \mu \in \widehat{C_E}\}} \;\cong\; \widehat{C_F / N_{E/F}(C_E)} \;\cong\; \widehat{\operatorname{Gal}(E/F)} \;\neq\; 1!$$
2. **Exact cyclic descent input and remaining obstructions:**
   - When $\Pi_E$ is **Galois-sourced** from $\rho|_{G_E}$ (so its projective representation extends to $G_F$ via $\mathrm{SO}_6 \to \mathrm{PSO}_6 = \mathrm{PGL}_4$), **Patrikis (2019, Lem. 3.3.3)** + global class field theory verify $\delta_E|_{\operatorname{Ver}(G_F^{\mathrm{ab}})} = 1$, i.e. **$\delta_E|_{C_F} = 1$**, supplying $\mu \in \widehat{C_E}$ with $\delta_E = \mu^\sigma / \mu$; for a **purely automorphic** $\Pi_E$ obeying only $\Pi_E^\sigma \simeq \delta_E \otimes \Pi_E$, vanishing of $\delta_E|_{C_F} \in \widehat{C_F / N_{E/F}(C_E)}$ remains an **explicit conditional input**!
   - Even after $\delta_E = \mu^\sigma / \mu$ gives Arthur–Clozel cyclic descent of $\mu^{-1}\Pi_E$ to a rational cuspidal $\Pi$ on $\mathrm{GL}_4(\mathbb{A}_F)$, two obstructions survive: **(D1)** $\mu$ need not be $L$-algebraic (Patrikis's order-$2$ mixed-parity obstruction as in [`split-sl-cyclic.md`](./split-sl-cyclic.md)) and $\omega_\Pi \circ N_{E/F} = \mu^{-4}\chi_E^2$ still requires an $L$-algebraic square root $\chi'$ of $\omega_\Pi$ over $F$; and **(D2)** cyclic descent determines $\Pi$ only up to $\kappa \in \widehat{\operatorname{Gal}(E/F)}$ (when $4 \mid [E:F]$, an order-$4$ character $\kappa$ preserves $\omega_\Pi = \chi^2$ while twisting $\rho$ by $\kappa^2$, requiring inert-prime $\mathrm{SO}_6$-Satake comparison).

### 3.5 First Genuine Remaining Gaps Beyond Theorems 3.1–3.2

1. **Promoting an abstract $\mathrm{SO}_6$ representation (or $\mathrm{GL}_6$-transfer $\Pi_6$) into the embedded $\mathrm{GSO}_6$-liftable locus:** Theorem 3.2 gives an exact oriented bijection for **embedded** restriction spaces $\mathcal{R}_{\mathrm{SO}_6}(\Pi, \chi)$ with $(\Pi, \chi)$ $L$-algebraic. Starting instead from an abstract cuspidal $\pi$ of $\mathrm{SO}_6(\mathbb{A}_F)$ (or its $\mathrm{GL}_6$-transfer $\Pi_6$) faces three genuine gaps: (i) extending $\pi$ to $\sigma$ on $\mathrm{GSO}_6$ is non-unique on abstract isomorphism classes whenever $m_{\mathrm{disc}}(\pi) > 1$ (Proposition 3.3(2), §3.3); (ii) verifying that $\chi = \omega_\sigma$ and $\Pi = \Phi^*(\sigma)$ can be chosen **$L$-algebraic** (ruling out half-integral archimedean parity obstructions); and (iii) verifying global compatibility $\chi^{-1}\Lambda^2(\Pi) \simeq \Pi_6$.
2. **Rank-3 specificity:** $\Phi : \mathrm{GL}_4 \times \mathbb{G}_m \twoheadrightarrow \mathrm{GSO}_6$ is an accidental type-$A_3/D_3$ construction; for $\mathrm{SO}_{2n}$ with $n \ge 4$, $\mathrm{Spin}_{2n}$ is no longer a $\mathrm{GL}_m$, returning to Needed Theorems A and B in [`MINIMAL-RECONSTRUCTION-BRIDGE.md` §3.4](https://github.com/jawest/langlands-atg/blob/7e8d2abcb7fee53ac62746fce1f6396341803168/research/reductive-reciprocity/MINIMAL-RECONSTRUCTION-BRIDGE.md#34-exact-new-number-field-theorems-needed).

---

## 4. Exact-Arithmetic Verification Script and Summary Table

Every finite identity in §§1–3 is checked with **100% exact arithmetic** ($\mathbb{Q}(i)$, $\mathbb{Z}[i]$, and cyclotomic rings $\mathbb{Q}[x]/(\Phi_{15}(x))$, $\mathbb{Q}[x]/(\Phi_5(x))$ — **zero floating-point approximations or tolerances**):

```python
import itertools
from fractions import Fraction

# --- Exact Q(i) arithmetic ---
def qi(a, b=0): return (Fraction(a), Fraction(b))
def q_add(x, y): return (x[0]+y[0], x[1]+y[1])
def q_sub(x, y): return (x[0]-y[0], x[1]-y[1])
def q_neg(x): return (-x[0], -x[1])
def q_mul(x, y): return (x[0]*y[0] - x[1]*y[1], x[0]*y[1] + x[1]*y[0])
def q_inv(x):
    d = x[0]*x[0] + x[1]*x[1]; assert d != 0
    return (x[0]/d, -x[1]/d)
def q_div(x, y): return q_mul(x, q_inv(y))
Q0, Q1, QI = qi(0), qi(1), qi(0, 1)

def mat_mul(A, B):
    n = len(A); out = [[Q0]*n for _ in range(n)]
    for i in range(n):
        for j in range(n):
            s = Q0
            for k in range(n): s = q_add(s, q_mul(A[i][k], B[k][j]))
            out[i][j] = s
    return out
def mat_T(A): return [[A[j][i] for j in range(len(A))] for i in range(len(A[0]))]
def mat_tr(A):
    s = Q0
    for i in range(len(A)): s = q_add(s, A[i][i])
    return s
def mat_inv(A):
    n = len(A)
    M = [row[:] + [Q1 if i==j else Q0 for j in range(n)] for i, row in enumerate(A)]
    for col in range(n):
        piv = next(r for r in range(col, n) if M[r][col] != Q0)
        M[col], M[piv] = M[piv], M[col]
        ip = q_inv(M[col][col]); M[col] = [q_mul(x, ip) for x in M[col]]
        for r in range(n):
            if r != col and M[r][col] != Q0:
                f = M[r][col]; M[r] = [q_sub(M[r][c], q_mul(f, M[col][c])) for c in range(2*n)]
    return [row[n:] for row in M]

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
def tr_sym2(g):
    return q_mul(qi(Fraction(1,2)), q_add(q_mul(mat_tr(g), mat_tr(g)), mat_tr(mat_mul(g, g))))

# 1. Exact non-diagonal GL_4(Q(i)) test with det(g) = chi^2
L = [[Q1,Q0,Q0,Q0], [qi(1,1),Q1,Q0,Q0], [qi(-2,1),qi(0,3),Q1,Q0], [qi(3,-1),qi(1,2),qi(-1,0),Q1]]
chi = qi(2, 1); d1, d2, d3 = qi(1, 2), qi(3, -1), qi(-2, 1)
d4 = q_div(q_mul(chi, chi), q_mul(q_mul(d1, d2), d3))
U = [[d1,qi(2,-1),qi(0,1),qi(-1,3)], [Q0,d2,qi(1,1),qi(2,0)], [Q0,Q0,d3,qi(-1,-2)], [Q0,Q0,Q0,d4]]
g = mat_mul(L, U); L2 = ext2(g); det_g = q_mul(chi, chi); inv_chi = q_inv(chi)
assert mat_mul(mat_mul(mat_T(L2), J6), L2) == [[q_mul(det_g, J6[r][c]) for c in range(6)] for r in range(6)]
rho = [[q_mul(x, inv_chi) for x in row] for row in L2]; giT = mat_T(mat_inv(g))
assert [[q_mul(x, chi) for x in row] for row in ext2(giT)] == mat_mul(mat_mul(J6, rho), J6)
assert q_sub(q_mul(tr_sym2(g), inv_chi), q_mul(tr_sym2(giT), chi)) == q_neg(pfaff(skew_j6(rho)))

# 2. Exact Z[i] verification of Weidner C_4 x C_4 and Gamma = (Z/4Z)^3 rtimes V_4 (order 256)
I_POW = [Q1, QI, qi(-1), qi(0,-1)]
diag4 = lambda v: [[v[i] if i==j else Q0 for j in range(4)] for i in range(4)]
tX, tY = diag4([QI, Q1, qi(0,-1), Q1]), diag4([QI, qi(0,-1), Q1, Q1])
assert mat_tr(mat_mul(tX, tY)) == qi(0, -2) and pfaff(skew_j6(ext2(tX))) == Q0 and pfaff(skew_j6(ext2(tY))) == Q0
PERMS = [(0,1,2,3), (1,0,3,2), (2,3,0,1), (3,2,1,0)]
def eval_c(idx, a): return a[idx]%4 if idx < 3 else (-a[0]-a[1]-a[2])%4
def rep256(a, h=0):
    M = [[Q0]*4 for _ in range(4)]; p = PERMS[h]
    for j in range(4): M[p[j]][j] = I_POW[eval_c(p[j], a)]
    return M
norm2_4 = 0; norm2_6 = 0
for a in itertools.product(range(4), repeat=3):
    for h in range(4):
        M = rep256(a, h); t4 = mat_tr(M); norm2_4 += t4[0]**2 + t4[1]**2
        M6 = ext2(M); t6 = mat_tr(M6); norm2_6 += t6[0]**2 + t6[1]**2
        assert pfaff(skew_j6(M6)) == Q0  # P_J6 === 0 on ALL 256 elements!
assert norm2_4 == 256 and norm2_6 == 3 * 256  # irreducible 4-dim; 2+2+2 discrete SO_6!
for w in [(1,1,0), (1,0,1), (0,1,1)]: assert mat_tr(rep256(w)) == qi(0, 2)
assert mat_tr(rep256((2,2,2))) == qi(-4, 0)   # forces psi(2,2,2)=+1 vs (-1)^3=-1!
R1, R2, R3 = ext2(rep256((1,0,0))), ext2(rep256((0,1,0))), ext2(rep256((0,0,1)))
assert polarized_pfaff([R1, R2, R3]) == qi(0, -16)
assert polarized_pfaff([mat_mul(mat_mul(J6, R), J6) for R in [R1, R2, R3]]) == qi(0, 16)

# 3. Exact Q[x]/(Phi_15(x)) check for C_15 rtimes C_4 and Q[x]/(Phi_5(x)) for F_20
PHI15 = [1, -1, 0, 1, -1, 1, 0, -1, 1]
def cyc_red(p, mod):
    p = [Fraction(c) for c in p]; d = len(mod)-1
    while len(p) > d:
        c = p.pop()
        if c:
            off = len(p)-d
            for i in range(d): p[off+i] -= c*mod[i]
    return p + [Fraction(0)]*(d - len(p))
def cyc_add(a, b): return [x+y for x,y in zip(a,b)]
def cyc_sub(a, b): return [x-y for x,y in zip(a,b)]
def cyc_mul(a, b, mod):
    res = [Fraction(0)]*(len(a)+len(b)-1)
    for i, x in enumerate(a):
        if x:
            for j, y in enumerate(b): res[i+j] += x*y
    return cyc_red(res, mod)
def z15(k):
    k %= 15; p = [Fraction(0)]*(k+1); p[k] = Fraction(1); return cyc_red(p, PHI15)
tr15 = [Fraction(0)]*8
for k in [1, 8, 4, 2]: tr15 = cyc_add(tr15, z15(k))
tr15d = [Fraction(0)]*8
for k in [14, 7, 11, 13]: tr15d = cyc_add(tr15d, z15(k))
assert tr15 != tr15d
assert cyc_add(cyc_sub(cyc_mul(tr15, tr15, PHI15), tr15), [Fraction(4)]+[Fraction(0)]*7) == [Fraction(0)]*8
pj15 = [Fraction(1)]+[Fraction(0)]*7
for k in [9, 5, 3]: pj15 = cyc_mul(pj15, cyc_sub(z15(-k), z15(k)), PHI15)
assert cyc_mul(pj15, pj15, PHI15) == [Fraction(-15)]+[Fraction(0)]*7
print("ALL EXACT TYPE D3 / GSO6 / SO6 CHECKS PASSED.")
```

| Result | Status | Exact Hypotheses & Boundary |
| :--- | :--- | :--- |
| **$\Phi : \mathrm{GL}_4 \times \mathbb{G}_m \twoheadrightarrow \mathrm{GSO}_6$ surjectivity (Prop. 1.1)** | **Proved** | Rational, local, integral-good ($v \nmid 2$), adelic via $H^1(K, \mathbb{G}_m) = \operatorname{Pic}(\mathcal{O}_v) = 1$ |
| **Unique cuspidal $\mathrm{GSO}_6$ realization $\Phi_!$ & quadratic-twist resolution (Thm. 3.1)** | **Proved unconditionally** | $\omega_\Pi = \chi^2$; multiplicity $1$ & genericity on $\mathrm{GSO}_6$; NO nontrivial $\Pi\otimes\eta$ occurs for fixed $(\sigma, \chi)$; $L$-algebraicity of $\chi$ is an explicit hypothesis |
| **Marked $(\tilde\rho, \chi)$ orientation bijection, swap criterion, Lem. 2.2 (Thm. 2.1, Lem. 2.2)** | **Proved & exact-checked** | Liftable locus; all 4 reducible partitions of $4$ excluded on oriented discrete locus |
| **Embedded $\mathrm{SO}_6$ restriction-space bijection (Thm. 3.2)** | **Proved (conditional on `gln` for Gal $\leftrightarrow$ Aut)** | Similitude twists $(\psi\Pi, \psi^2\chi)$ = exact equivalence on $\mathcal{R}_{\mathrm{SO}_6}(\Pi, \chi)$; requires $L$-algebraic $(\Pi, \chi)$ |
| **Fixed Whittaker $\mathfrak{w}$ & abstract $\mathrm{SO}_6$ collision (Prop. 3.3, §3.3, [`SO6-ALL-PLACE-COLLISION.md`](./SO6-ALL-PLACE-COLLISION.md))** | **Proved unconditionally** | Unique $\pi^{\mathfrak{w}}(\sigma)$ in $\mathcal{R}_{\mathrm{SO}_6}(\sigma)$ via Shalika; global mult. $1$ is sufficient (not automatically necessary) for injectivity on a subfamily; $(\mathbb{Z}/4\mathbb{Z})^3 \rtimes V_4$ over Krasner base $F$ gives an actual all-place collision $V_+ \simeq V_-$, $V_+ \perp V_-$ ($m_{\mathrm{cusp}} \ge 2$, reconciled to $m_{\mathrm{disc}} = 2$ under Arthur) |
| **Cyclic descent & Hecke coboundary (§3.4)** | **Conditional / obstructions isolated** | $\delta_E = \mu^\sigma/\mu$ in $\widehat{C_E}$ requires $\delta_E|_{C_F} = 1$ ($H^1(\operatorname{Gal}(E/F), \widehat{C_E}) \cong \widehat{\operatorname{Gal}(E/F)} \neq 1$), automatic for Galois-sourced projective extensions (Patrikis Lem. 3.3.3), conditional purely automorphically; Patrikis order-$2$ & cyclic-twist obstructions remain |
| **Arbitrary abstract $\mathrm{SO}_6$ reciprocity & $\mathrm{SO}_{2n}$ ($n \ge 4$) (§3.5)** | **Open** | Abstract $\pi \to$ embedded $L$-alg. $\sigma$, global multiplicity $1$, $\chi^{-1}\Lambda^2(\Pi) \simeq \Pi_6$; accidental $D_3 = A_3$ does not generalize to $n \ge 4$ |
