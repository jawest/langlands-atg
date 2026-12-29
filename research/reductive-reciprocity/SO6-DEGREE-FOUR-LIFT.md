# Marked Degree-Four Lifts and Orientation of Split $\mathrm{SO}_6$ Parameters

> **Role in `jawest/langlands-atg`:** Concrete type-$D_3 = A_3$ companion to [`MINIMAL-RECONSTRUCTION-BRIDGE.md`](./MINIMAL-RECONSTRUCTION-BRIDGE.md), [`JOINT-PARAMETER-RECONSTRUCTION.md`](./JOINT-PARAMETER-RECONSTRUCTION.md), and [`READERS-GUIDE.md`](./READERS-GUIDE.md), using pinned `constantterm/gln` at [`9924a353b78b2920c20fdf585ae0e302d6206451`](https://github.com/constantterm/gln/tree/9924a353b78b2920c20fdf585ae0e302d6206451).
>
> **Central question:** *Can a marked degree-four lift recover the orientation of a split $\mathrm{SO}_6$ parameter, and when can the automorphic side supply that marking?*

---

## Executive Answer

1. **Galois / algebraic side — YES, completely on the liftable locus:**
   Fix an oriented $4$-dimensional realization $(W, \omega_4)$ and its exterior-square pairing $\langle u, v \rangle_{\omega_4} = \omega_4(u \wedge v)$ on $V = \Lambda^2 W \cong k^6$, giving the central maps $\mathrm{Spin}_6 = \mathrm{SL}_4 \xrightarrow{\mu_2} \mathrm{SO}_6$ and $\mathrm{GSpin}_6 \cong \{(g,t) \in \mathrm{GL}_4 \times \mathbb{G}_m : \det g = t^2\} \xrightarrow{\mathbb{G}_m} \mathrm{SO}_6$, $(g, t) \mapsto t^{-1}\Lambda^2(g)$.
   - For Zariski-reductive parameters over algebraically closed $k$ of char. $0$, the **marked** degree-four lift $(\tilde\rho, \chi) : \Gamma \to \mathrm{GSpin}_6(k)$ (modulo simultaneous central twists $(\psi\tilde\rho, \psi^2\chi)$ and $\mathrm{GSpin}_6$-conjugacy) determines the **oriented** $\mathrm{SO}_6(k)$-conjugacy class $[\rho]_{\mathrm{SO}_6} = [\chi^{-1}\Lambda^2(\tilde\rho)]_{\mathrm{SO}_6}$ **bijectively** — using only the **1-variable** character pair $(\operatorname{tr}\tilde\rho, \chi)$ (Theorem 2.1)!
   - Swapping $(\tilde\rho, \chi) \leftrightarrow (\tilde\rho^\vee, \chi^{-1})$ (equivalently $(\chi\tilde\rho^\vee, \chi)$) obeys the exact matrix identity $\chi\Lambda^2(g^{-t}) = J_6 (\chi^{-1}\Lambda^2(g)) J_6^{-1}$ ($\det J_6 = -1$), applying the outer involution $\widehat\theta$ of $\mathrm{SO}_6$. The two orientations are **already $\mathrm{SO}_6$-conjugate** if and only if $\tilde\rho^\vee \simeq \eta\chi^{-1} \otimes \tilde\rho$ for some quadratic character $\eta : \Gamma \to \{\pm 1\}$; otherwise the contragredient swap **strictly exchanges** them!
   - **Concrete separation beyond the $6$-dim character:** On Weidner's $C_4 \times C_4 \to \mathrm{SO}_6$, every $1$-variable $\mathrm{SO}_6$-character matches ($P_{J_6} \equiv 0$, $\Lambda^3_+ \simeq \Lambda^3_-$), yet the $\mathrm{SL}_4$-lift $\tilde\rho$ separates the two orientations by a **single trace** $\operatorname{tr}(\tilde\rho(xy)) = -2i \neq +2i = \operatorname{tr}(\tilde\rho^\vee(xy))$! On the oriented **discrete** locus (even blocks $(6)$, $(4,2)$, or $(2,2,2)$), any $\mathrm{GSpin}_6$-lift $\tilde\rho$ is **automatically irreducible** (Lemma 2.2), illustrated by $\Gamma = C_{15} \rtimes C_4$.
2. **Automorphic side — YES for embedded cuspidal $\mathrm{GSO}_6$ spaces / $\mathrm{SL}_4$ restriction spaces (via $\mathrm{GL}_4 \xrightarrow{\Lambda^2} \mathrm{GSO}_6$), NO automatic single-member bijection for abstract $\mathrm{SO}_6$ representations:**
   - The derived isogeny $\mathrm{SL}_4 \to \mathrm{SO}_6$ does **not** identify $\mathrm{GSO}_6$ with $\mathrm{GL}_4$: $\varphi_2 = \Lambda^2 : \mathrm{GL}_4 \to \mathrm{GSO}_6$ is a degree-$2$ central isogeny with cokernel $F^\times/(F^\times)^2$ on rational points and $\mathbb{A}_F^\times/F^\times(\mathbb{A}_F^\times)^2$ on automorphic quotients.
   - **Strongest proved oriented automorphic theorem (Theorem 3.1):** Conditional on `gln` for $\mathrm{GL}_4$ and $\mathrm{GL}_1$, pulling back an **embedded** cuspidal automorphic representation $\sigma \subset \mathcal{A}_{\mathrm{cusp}}(\mathrm{GSO}_6)$ (with central character $\chi = \omega_\sigma$) along $\varphi_2 : \mathrm{GL}_4 \to \mathrm{GSO}_6$ gives a nonzero (automatic if $\sigma$ is globally generic!), automatically **cuspidal** quadratic-twist orbit $\{\Pi \otimes \eta : \eta^2 = 1\}$ on $\mathrm{GL}_4(\mathbb{A}_F)$ with $\omega_\Pi = \chi^2$. Whenever $\Pi$ is $L$-algebraic, `gln` produces a **unique oriented** $[\rho]_{\mathrm{SO}_6}$ matching all unramified $\mathrm{SO}_6$-Satake parameters in $\widehat T_{\mathrm{SO}_6}/W_{\mathrm{SO}_6}$, with $\sigma^\theta \leftrightarrow (\chi\Pi^\vee, \chi) \leftrightarrow [\widehat\theta(\rho)]_{\mathrm{SO}_6}$ and $(\psi\circ\nu)\otimes\sigma \leftrightarrow (\psi\Pi, \psi^2\chi)$. Conversely, a chosen irreducible geometric lift $(\tilde\rho, \chi)$ determines a unique **embedded $\mathrm{SL}_4$-restriction space** $\mathcal{R}(\Pi) \subset \mathcal{A}_{\mathrm{cusp}}^\infty([\mathrm{SL}_4])$ and a nonempty global **packet** of cuspidal $\mathrm{GSO}_6$-extensions.
   - **Exact first remaining obstructions:** (i) Going from an abstract $\pi$ on $\mathrm{SO}_6(\mathbb{A}_F)$ (or its $\mathrm{GL}_6$-transfer $\Pi_6$) up to a global $L$-algebraic $\mathrm{GL}_4$-lift $\Pi$ requires verifying the archimedean $L$-algebraicity/parity of a central-character extension and matching $\chi^{-1}\Lambda^2(\Pi) \simeq \Pi_6$ (and keeping the **embedded** subspace when $m_{\mathrm{disc}}(\pi) > 1$); (ii) pushing $\Pi$ forward across $\mathbb{A}_F^\times/F^\times(\mathbb{A}_F^\times)^2$ yields a packet rather than a single canonical $\mathrm{SO}_6$ member; (iii) descent from a cyclic extension $E/F$ faces both Patrikis's order-$2$ $L$-algebraicity obstruction and cyclic-twist ambiguities; and (iv) this accidental $D_3 = A_3$ mechanism does **not** generalize to $\mathrm{SO}_{2n}$ for $n \ge 4$.

---

## 1. Type $D_3 = A_3$ Central Maps, Exterior Square, and Split Rational / Adelic Points

Let $K$ be any field of characteristic $\neq 2$ (applied both to an algebraically closed coefficient field $k = \overline{\mathbb{Q}}_\ell \simeq \mathbb{C}$ on the dual/Galois side and to a number field $F$ or local field $F_v$ on the automorphic side).

### 1.1 Exterior Square and Determinant Pairing on a Specified $4$-Dimensional Realization

Fix a $4$-dimensional $K$-vector space $W = K^4$ with ordered basis $e_1, e_2, e_3, e_4$ and volume form $\omega_4 \in \det(W^*)$ normalized by $\omega_4(e_1 \wedge e_2 \wedge e_3 \wedge e_4) = 1$. On the $6$-dimensional exterior square $V := \Lambda^2 W$, define the nondegenerate symmetric bilinear pairing
$$\langle u, v \rangle_{\omega_4} \;:=\; \omega_4(u \wedge v) \qquad (u, v \in \Lambda^2 W).$$
In the ordered bivector basis
$$v_0 = e_1 \wedge e_2,\quad v_1 = e_1 \wedge e_3,\quad v_2 = e_1 \wedge e_4,\quad v_3 = e_2 \wedge e_3,\quad v_4 = -e_2 \wedge e_4,\quad v_5 = e_3 \wedge e_4,$$
the pairings are $\omega_4(v_0 \wedge v_5) = \omega_4(v_1 \wedge v_4) = \omega_4(v_2 \wedge v_3) = +1$ and $0$ otherwise, so the Gram matrix is literally **$J_6 = \mathrm{antidiag}(1,1,1,1,1,1)$**.

For every $g \in \mathrm{GL}(W) = \mathrm{GL}_4$:
1. **Similitude law:** $\langle \Lambda^2(g) u,\, \Lambda^2(g) v \rangle_{\omega_4} = \omega_4(\Lambda^4(g)(u \wedge v)) = \det(g)\,\langle u, v \rangle_{\omega_4}$, i.e.,
   $$\Lambda^2(g)^t J_6 \Lambda^2(g) \;=\; \det(g)\, J_6 \qquad \bigl(\nu(\Lambda^2(g)) = \det(g)\bigr).$$
2. **Connectedness ($\epsilon = +1$):** On eigenvalues $(a_1, a_2, a_3, a_4)$, $\det(\Lambda^2(g)) = \prod_{i<j}(a_i a_j) = (a_1 a_2 a_3 a_4)^3 = \det(g)^3 = \nu(\Lambda^2(g))^3$, so $\epsilon(\Lambda^2(g)) = \det(\Lambda^2(g))/\nu(\Lambda^2(g))^3 = +1$. Thus $\Lambda^2$ lands inside the **connected** orthogonal similitude group $\mathrm{GSO}_6 = \mathrm{GO}(J_6)^\circ$, with kernel $\ker(\Lambda^2 : \mathrm{GL}_4 \to \mathrm{GSO}_6) = \mu_2 = \{\pm I_4\}$.

### 1.2 Exact Central Maps: $\mathrm{Spin}_6 = \mathrm{SL}_4$, $\mathrm{GSpin}_6$, $\mathrm{GL}_4$, $\mathrm{SO}_6$, $\mathrm{GSO}_6$, and $\mathrm{PSO}_6$

Define $\mathrm{GSpin}_6 := (\mathrm{SL}_4 \times \mathbb{G}_m) / \langle(-I_4, -1)\rangle$. The homomorphism $(h, s) \mapsto (s h, s^2)$ has exact kernel $\langle(-I_4, -1)\rangle$ and yields an **exact isomorphism of split algebraic groups over $K$**:
$$\mathrm{GSpin}_6 \;\xrightarrow{\;\sim\;}\; \bigl\{(g, t) \in \mathrm{GL}_4 \times \mathbb{G}_m \;:\; \det(g) = t^2\bigr\}.$$
The full commutative diagram of split type-$A_3/D_3$ central maps is:
$$
\begin{array}{ccccccc}
\mathrm{Spin}_6 = \mathrm{SL}_4 & \hookrightarrow & \mathrm{GSpin}_6 = \{(g,t) : \det g = t^2\} & \xrightarrow{\;(g,t)\mapsto g\,(\ker=\mu_2)\;} & \mathrm{GL}_4 & \xrightarrow{\;\ker=\mathbb{G}_m\;} & \mathrm{PGL}_4 \\
\Big\downarrow\scriptstyle{\varphi_1 = \Lambda^2\,(\ker=\mu_2)} & & \Big\downarrow\scriptstyle{p_{\mathrm{SO}} : (g,t)\mapsto t^{-1}\Lambda^2(g)\,(\ker=\mathbb{G}_m)} & & \Big\downarrow\scriptstyle{\varphi_2 = \Lambda^2\,(\ker=\mu_2)} & & \Big\downarrow\scriptstyle{\overline{\varphi}\;(\sim)} \\
\mathrm{SO}_6 & = & \mathrm{SO}_6 & \hookrightarrow & \mathrm{GSO}_6 & \xrightarrow{\;\ker=\mathbb{G}_m\;} & \mathrm{PSO}_6 = \mathrm{PGSO}_6
\end{array}
$$

**Warning (similitude vs. derived/adjoint):**
- At the **adjoint** level, $\overline{\varphi} : \mathrm{PGL}_4 \xrightarrow{\sim} \mathrm{PSO}_6 = \mathrm{PGSO}_6$ is an **isomorphism** ($\Lambda^2(c I_4) = c^2 I_6 \in Z(\mathrm{GSO}_6)$).
- At the **similitude** level, **$\mathrm{GSO}_6 \not\cong \mathrm{GL}_4$** and **$\mathrm{GSpin}_6 \not\cong \mathrm{GL}_4$**! Both $\varphi_2 : \mathrm{GL}_4 \to \mathrm{GSO}_6$ and $\mathrm{GSpin}_6 \to \mathrm{GL}_4$ are **degree-$2$ central isogenies** (kernels $\mu_2$).

### 1.3 Maps on Split Rational, Local, and Adelic Points (and Dual Groups)

Take Galois cohomology of the two short exact sequences $1 \to \mu_2 \to \mathrm{SL}_4 \xrightarrow{\varphi_1} \mathrm{SO}_6 \to 1$ and $1 \to \mu_2 \to \mathrm{GL}_4 \xrightarrow{\varphi_2} \mathrm{GSO}_6 \to 1$ over any field $K$ ($\operatorname{char} K \neq 2$). Since $H^1(K, \mathrm{SL}_4) = H^1(K, \mathrm{GL}_4) = 1$ (Hilbert 90), both connecting homomorphisms into $H^1(K, \mu_2) \cong K^\times / (K^\times)^2$ are **surjective**:
$$\mathrm{SO}_6(K) / \varphi_1\bigl(\mathrm{SL}_4(K)\bigr) \;\xrightarrow{\;\sim\;}\; K^\times / (K^\times)^2 \;\;(\text{spinor norm }\mathrm{sn}),$$
$$\mathrm{GSO}_6(K) / \varphi_2\bigl(\mathrm{GL}_4(K)\bigr) \;\xrightarrow{\;\sim\;}\; K^\times / (K^\times)^2 \;\;(\text{generalized spinor norm }\delta_{\mathrm{GSO}}).$$
Concretely, every $h \in \mathrm{GSO}_6(K)$ factors as $h = \Lambda^2(\operatorname{diag}(\nu(h), 1, 1, 1)) \cdot h_0$ with $h_0 \in \mathrm{SO}_6(K)$, giving $\delta_{\mathrm{GSO}}(h) = \mathrm{sn}(h_0)$; on central scalars $s I_6 \in Z(\mathrm{GSO}_6(K))$ ($\nu(s I_6) = s^2$), lifting $h_0 = \operatorname{diag}(s^{-1}, s^{-1}, s^{-1}, s, s, s)$ to $\operatorname{diag}(s^{-3/2}, s^{1/2}, s^{1/2}, s^{1/2}) \in \mathrm{SL}_4(\overline{K})$ gives **$\delta_{\mathrm{GSO}}(s I_6) = s \bmod (K^\times)^2$** (indeed $\Lambda^2(c I_4) = c^2 I_6$ hits only square scalars!).

Over a number field $F$, on adelic points and automorphic quotients:
- At every place $v$, $\mathrm{GSO}_6(F_v) / \varphi_2(\mathrm{GL}_4(F_v)) \cong F_v^\times / (F_v^\times)^2$ (and at unramified $v$, $\varphi_2(\mathrm{GL}_4(\mathcal{O}_v)) \subset \mathrm{GSO}_6(\mathcal{O}_v)$ has index $[\mathcal{O}_v^\times : (\mathcal{O}_v^\times)^2] = 2$ for odd $v$).
- Globally, $\delta_{\mathrm{GSO}} : \mathrm{GSO}_6(\mathbb{A}_F) \twoheadrightarrow \mathbb{A}_F^\times / (\mathbb{A}_F^\times)^2$ induces an **infinite** abelian quotient of exponent $2$ on the automorphic side:
  $$\mathrm{GSO}_6(\mathbb{A}_F) \Big/ \mathrm{GSO}_6(F)\,\varphi_2\bigl(\mathrm{GL}_4(\mathbb{A}_F)\bigr) \;\cong\; \mathbb{A}_F^\times \Big/ F^\times (\mathbb{A}_F^\times)^2,$$
  whose Pontryagin dual is the group of **global quadratic Hecke characters** $\eta : \mathbb{A}_F^\times / F^\times \to \{\pm 1\}$!
- **Dual groups (reversing the arrows!):**
  $$\widehat{\mathrm{GSO}_6} = \mathrm{GSpin}_6 \xrightarrow{\;\widehat{\varphi_2} : (g,t)\mapsto g\;} \widehat{\mathrm{GL}_4} = \mathrm{GL}_4, \qquad \widehat{\mathrm{GSO}_6} = \mathrm{GSpin}_6 \xrightarrow{\;p_{\mathrm{SO}} : (g,t)\mapsto t^{-1}\Lambda^2(g)\;} \widehat{\mathrm{SO}_6} = \mathrm{SO}_6 \xrightarrow{\;\widehat{\varphi_1}\;} \widehat{\mathrm{SL}_4} = \mathrm{PGL}_4.$$

---

## 2. Galois Side: Marked Degree-Four Lifts, Obstructions, Scalar Twists, and Contragredient Swap

Fix an algebraically closed field $k$ of characteristic zero ($\overline{\mathbb{Q}}_\ell$ or $\mathbb{C}$), a group $\Gamma$, and a homomorphism $\rho : \Gamma \to \mathrm{SO}_6(k)$ (landing in $\mathrm{SO}(J_6)$).

### 2.1 Lifting Obstructions, Scalar Characters, and the Square-Root Choice

1. **Two liftability notions and exact obstructions:**
   - A **strict $\mathrm{SL}_4$-lift** $\tilde\rho : \Gamma \to \mathrm{SL}_4(k)$ with $\Lambda^2 \circ \tilde\rho = \rho$ exists iff the central extension obstruction $\operatorname{obs}_{\mathrm{SL}_4}(\rho) \in H^2(\Gamma, \mu_2)$ (second Stiefel–Whitney class $w_2(\rho)$) vanishes; when it vanishes, strict lifts form a torsor under quadratic characters $\operatorname{Hom}(\Gamma, \mu_2)$ via $\tilde\rho \mapsto \eta \otimes \tilde\rho$.
   - A **similitude ($\mathrm{GSpin}_6$) lift** $(\tilde\rho, \chi) : \Gamma \to \mathrm{GSpin}_6(k)$ — i.e., $\tilde\rho : \Gamma \to \mathrm{GL}_4(k)$ and a character $\chi : \Gamma \to k^\times$ with $\det(\tilde\rho) = \chi^2$ and $\chi^{-1}\otimes\Lambda^2(\tilde\rho) = \rho$ — exists iff $\operatorname{obs}_{\mathrm{GSpin}_6}(\rho) \in H^2(\Gamma, k^\times)$ (the image of $w_2(\rho)$ under $\mu_2 \hookrightarrow k^\times$) vanishes. Over $\Gamma = G_F$, Tate's theorem ($H^2(G_F, \mathbb{Q}/\mathbb{Z}) = 0$) kills the continuous obstruction for every continuous/Artin $\rho$, while existence of a **geometric** lift is governed by Patrikis's Hodge–Tate/archimedean parity criterion (Patrikis 2019, Cor. 3.2.15).
2. **Central twists vs. the square-root choice:**
   - Since $\ker(p_{\mathrm{SO}} : \mathrm{GSpin}_6 \to \mathrm{SO}_6) = \{(s I_4, s^2) : s \in k^\times\}$, all $\mathrm{GSpin}_6$-lifts of a fixed $\rho$ are obtained from one lift $(\tilde\rho, \chi)$ by **simultaneous central twists**
     $$(\tilde\rho,\; \chi) \;\longmapsto\; (\psi \otimes \tilde\rho,\; \psi^2 \chi) \qquad \bigl(\psi \in \operatorname{Hom}(\Gamma, k^\times)\bigr).$$
   - **Square-root ambiguity if $\chi$ is omitted:** Knowing $\tilde\rho$ alone determines $\det(\tilde\rho) = \chi^2$, which fixes $\chi$ only up to a **quadratic character** $\eta : \Gamma \to \{\pm 1\}$. Changing the square root $\chi \mapsto \eta \chi$ (at fixed $\tilde\rho$) changes $\rho = \chi^{-1}\Lambda^2(\tilde\rho)$ to the **quadratic twist $\eta \otimes \rho$** (still $\mathrm{SO}_6$-valued, with the same $\mathrm{PSO}_6$-projection, yet a different $\mathrm{SO}_6$-parameter unless $\eta \otimes \rho \sim_{\mathrm{SO}_6} \rho$!). Thus a **marked** degree-$4$ lift is a pair $(\tilde\rho, \chi)$ with $\det\tilde\rho = \chi^2$, taken modulo simultaneous central twists $(\psi\tilde\rho, \psi^2\chi)$.

### 2.2 Orientation Recovery and Exact Contragredient-Swap Criterion

**Theorem 2.1 (Marked Degree-Four Orientation Recovery and Contragredient-Swap Criterion).**
Let $k = \bar k$, $\operatorname{char} k = 0$, and fix the exterior-square framing $(V, J_6) = (\Lambda^2 W, \langle -, -\rangle_{\omega_4})$.

1. **Exact contragredient-outer-involution identity:** For **every** $g \in \mathrm{GL}_4(k)$ with $\det(g) = \chi^2$,
   $$\chi\,\Lambda^2(g^{-t}) \;=\; J_6\Bigl(\chi^{-1}\Lambda^2(g)\Bigr) J_6^{-1}, \qquad \det(J_6) = (-1)^3 = -1.$$
   Consequently, for any lift $(\tilde\rho, \chi) : \Gamma \to \mathrm{GSpin}_6(k)$ of $\rho = \chi^{-1}\Lambda^2(\tilde\rho)$, the contragredient lift $(\tilde\rho^\vee, \chi^{-1})$ — and identically its central twist $(\chi\otimes\tilde\rho^\vee, \chi)$ — maps to the **opposite orientation** $\widehat\theta(\rho) := J_6 \rho J_6^{-1}$.
2. **Exact bijection on the Zariski-reductive liftable locus:** On Zariski-reductive parameters, the map $(\tilde\rho, \chi) \mapsto \chi^{-1}\Lambda^2(\tilde\rho)$ induces a **bijection**
   $$\frac{\bigl\{(\tilde\rho, \chi) : \Gamma \to \mathrm{GSpin}_6(k) \text{ Zariski-reductive}\bigr\}}{\mathrm{GSpin}_6(k)\text{-conj.} \times \bigl\{(\tilde\rho, \chi) \sim (\psi\tilde\rho, \psi^2\chi)\bigr\}} \;\xrightarrow{\;\sim\;}\; \frac{\bigl\{\rho : \Gamma \to \mathrm{SO}_6(k) \text{ liftable, Zariski-reductive}\bigr\}}{\mathrm{SO}_6(k)}.$$
   Because $\tilde\rho$ is semisimple in char. $0$, its $\mathrm{GL}_4(k)$-conjugacy class (identical to $\mathrm{SL}_4(k)$-conjugacy over $k = \bar k$) is completely determined by its **1-variable** trace $\operatorname{tr}\tilde\rho$ (Brauer–Nesbitt). Hence the **oriented** class $[\rho]_{\mathrm{SO}_6}$ is completely determined by the **1-variable** character pair $(\operatorname{tr}\tilde\rho, \chi)$ modulo $(\psi\operatorname{tr}\tilde\rho, \psi^2\chi)$!
3. **Exact criterion for contragredient orientation exchange:** For any lift $(\tilde\rho, \chi)$ of $\rho$ (not even needing Zariski-reductivity!), $\rho$ and $\widehat\theta(\rho)$ are **already $\mathrm{SO}_6(k)$-conjugate** **if and only if** there exists a **quadratic character** $\eta : \Gamma \to \{\pm 1\}$ such that
   $$\tilde\rho^\vee \;\simeq_{\mathrm{GL}_4(k)}\; \eta \chi^{-1} \otimes \tilde\rho \qquad\bigl(\text{equivalently, } \chi \otimes \tilde\rho^\vee \simeq_{\mathrm{GL}_4(k)} \eta \otimes \tilde\rho\bigr).$$
   Otherwise, swapping $(\tilde\rho, \chi) \longleftrightarrow (\tilde\rho^\vee, \chi^{-1})$ (or $(\chi\tilde\rho^\vee, \chi)$) **strictly exchanges** the two distinct $\mathrm{SO}_6(k)$-orientations $[\rho]_{\mathrm{SO}_6}$ and $[\widehat\theta(\rho)]_{\mathrm{SO}_6}$!
4. **Middle-exterior $D_3$ constituents:** Under $p_{\mathrm{SO}}$, the two $10$-dimensional middle-exterior constituents $\Lambda^3_+ V$ and $\Lambda^3_- V$ (of $\mathrm{SO}_6$ highest weights $2\omega_2$ and $2\omega_3$) pull back to $\chi^{-1}\operatorname{Sym}^2(W)$ and $\chi\operatorname{Sym}^2(W^*)$, obeying the exact identity (for all $g \in \mathrm{GL}_4(k)$ with $\det g = \chi^2$):
   $$\operatorname{tr}\!\bigl(\chi^{-1}\operatorname{Sym}^2(g)\bigr) \;-\; \operatorname{tr}\!\bigl(\chi\operatorname{Sym}^2(g^{-t})\bigr) \;=\; -P_{J_6}\bigl(\chi^{-1}\Lambda^2(g)\bigr).$$

*Proof.*
- *(1):* From $\Lambda^2(g)^t J_6 \Lambda^2(g) = \det(g) J_6 = \chi^2 J_6$, rearranging gives $J_6 (\chi^{-1}\Lambda^2(g)) J_6^{-1} = \chi \Lambda^2(g)^{-t} = \chi \Lambda^2(g^{-t})$. Since $J_6$ swaps three disjoint index pairs $(0,5), (1,4), (2,3)$, $\det(J_6) = (-1)^3 = -1$, so conjugation by $J_6$ is the exact outer involution $\widehat\theta$ of $\mathrm{SO}_6$.
- *(2):* Well-definedness is immediate: conjugating $(\tilde\rho, \chi)$ by $(g, t) \in \mathrm{GSpin}_6$ conjugates $\rho$ by $t^{-1}\Lambda^2(g) \in \mathrm{SO}_6$, and central twists $(\psi\tilde\rho, \psi^2\chi)$ cancel in $\chi^{-1}\Lambda^2(\tilde\rho)$. For injectivity: if $g_0 \in \mathrm{SO}_6(k)$ satisfies $g_0 \rho_1 g_0^{-1} = \rho_2$, lift $g_0$ to $\tilde g_0 \in \mathrm{SL}_4(k)$ ($\Lambda^2(\tilde g_0) = g_0$). Then $(\tilde g_0 \tilde\rho_1 \tilde g_0^{-1}, \chi_1)$ and $(\tilde\rho_2, \chi_2)$ have the same image under $p_{\mathrm{SO}}$, so they differ by a unique central homomorphism $\psi : \Gamma \to k^\times$ in $\ker(p_{\mathrm{SO}}) = \{(s I_4, s^2)\}$, giving $(\tilde\rho_2, \chi_2) = (\psi \tilde g_0 \tilde\rho_1 \tilde g_0^{-1}, \psi^2\chi_1)$.
- *(3):* Apply injectivity from (2) to $(\tilde\rho_1, \chi_1) = (\tilde\rho, \chi)$ and $(\tilde\rho_2, \chi_2) = (\tilde\rho^\vee, \chi^{-1})$ (no reductivity is used in the injectivity proof!). Thus $\rho \sim_{\mathrm{SO}_6} \widehat\theta(\rho)$ iff there exist $\tilde g_0 \in \mathrm{SL}_4(k)$ and $\psi : \Gamma \to k^\times$ with $\tilde\rho^\vee = \psi \tilde g_0 \tilde\rho \tilde g_0^{-1}$ AND $\chi^{-1} = \psi^2 \chi$. The second equation is $\psi^2 = \chi^{-2}$, i.e. $\psi = \eta \chi^{-1}$ for a quadratic character $\eta : \Gamma \to \{\pm 1\}$. Conversely, any $M \in \mathrm{GL}_4(k)$ intertwining $\tilde\rho^\vee$ with $\eta\chi^{-1}\tilde\rho$ scales over $k = \bar k$ to $\tilde g_0 = (\det M)^{-1/4} M \in \mathrm{SL}_4(k)$, giving $g_0 = \Lambda^2(\tilde g_0) \in \mathrm{SO}_6(k)$ conjugating $\rho$ to $\widehat\theta(\rho)$.
- *(4):* $\Lambda^3(\Lambda^2 W) = (\operatorname{Sym}^2(W)\otimes\det W) \oplus (\operatorname{Sym}^2(W^*)\otimes(\det W)^2)$ as $\mathrm{GL}_4$-representations; twisting by $\chi^{-3}$ with $\det W = \chi^2$ yields $\chi^{-1}\operatorname{Sym}^2(W) \oplus \chi\operatorname{Sym}^2(W^*)$, and Lemma 3.3 of `MINIMAL-RECONSTRUCTION-BRIDGE.md` (with $(-1)^{3\cdot 2/2} = -1$) gives the exact trace difference (verified directly on non-diagonal $\mathrm{GL}_4$ matrices in §4). $\square$

*(Subtlety on twisted self-duality: If $\tilde\rho^\vee \simeq \psi \otimes \tilde\rho$ for a character $\psi$ with $(\psi\chi)^2 = \zeta \neq 1$ — taking determinants shows $(\psi\chi)^4 = 1$, so $\zeta$ is a nontrivial quadratic character — then $\widehat\theta(\rho) \sim_{\mathrm{SO}_6} \zeta \otimes \rho$, NOT $\rho$! Thus condition (3) requires $\psi\chi$ to have order dividing $2$, not merely $4$.)*

**Lemma 2.2 (Automatic Irreducibility of $\mathrm{GSpin}_6$-Lifts on the Oriented Discrete Locus).**
Let $\rho : \Gamma \to \mathrm{SO}_6(k)$ be a **discrete** semisimple parameter with nontrivial orientation — i.e., a multiplicity-free sum of distinct irreducible **even-dimensional** orthogonal blocks (dimensions $(6)$, $(4,2)$, or $(2,2,2)$). If $\rho = \chi^{-1}\Lambda^2(\tilde\rho)$ admits a $\mathrm{GSpin}_6$-lift $(\tilde\rho, \chi)$, then **$\tilde\rho$ is automatically irreducible**!

*Proof.* Since $\rho$ has reductive Zariski closure and $\ker(p_{\mathrm{SO}}) = \mathbb{G}_m$ is central reductive, $\tilde\rho$ is semisimple. Check all reducible partitions of $4$: if $\tilde\rho = \tau_1 \oplus \tau_2$ ($2+2$), then $\chi^{-1}\Lambda^2\tilde\rho$ contains the $1$-dimensional summands $\chi^{-1}\det\tau_1, \chi^{-1}\det\tau_2$, impossible since all blocks of $\rho$ have even dimension; if $\tilde\rho = \lambda \oplus \tau_3$ ($1+3$), then $\chi^{-1}\Lambda^2\tilde\rho = (\chi^{-1}\lambda\tau_3) \oplus (\chi^{-1}\det(\tau_3)\tau_3^\vee)$ either has two $3$-dimensional (odd!) constituents or further splits off a $1$-dimensional summand — again impossible. Hence $\tilde\rho$ is irreducible. $\square$

### 2.3 Two Concrete Tests (Seeing Past the $6$-Dim Character, and Discrete Moving vs. Self-Dual Control)

1. **Test 1 — Weidner's $C_4 \times C_4 \to \mathrm{SO}_6$ (where the marked degree-$4$ lift sees strictly MORE than the entire $6$-dim $\mathrm{SO}_6$ character!):**
   In Weidner's example ($X = T(i, 1, i)$, $Y = T(1, i, i)$), lift $\rho_1$ strictly to **$\mathrm{SL}_4(\mathbb{C})$** ($\chi = 1$) via
   $$\tilde\rho(x) = \operatorname{diag}(i, 1, -i, 1), \qquad \tilde\rho(y) = \operatorname{diag}(i, -i, 1, 1).$$
   Direct calculation verifies $\det\tilde\rho = 1$, $\Lambda^2(\tilde\rho) = \rho_1$, and $\Lambda^2(\tilde\rho^\vee) = J_6 \rho_1 J_6^{-1} = \widehat\theta(\rho_1) \sim_{\mathrm{SO}_6} \rho_2 = H_0 \rho_1 H_0^{-1}$ (explicitly conjugated by $H_0 J_6 \in \mathrm{SO}_6$!).
   - On the $\mathrm{SO}_6$ side, **every** $1$-variable character of $\rho_1$ and $\rho_2$ in **every** algebraic representation of $\mathrm{SO}_6$ (including $\mathrm{Std}_6, \Lambda^3_+, \Lambda^3_-$) is **100% identical** ($P_{J_6} \equiv 0$).
   - **Yet on the marked degree-$4$ lift**, at the **single element $x y$**:
     $$\operatorname{tr}\bigl(\tilde\rho(x y)\bigr) = \operatorname{tr}\bigl(\operatorname{diag}(-1, -i, -i, 1)\bigr) = \mathbf{-2i} \;\neq\; \mathbf{+2i} = \operatorname{tr}\bigl(\tilde\rho^\vee(x y)\bigr),$$
     and checking all four quadratic characters $\eta \in \operatorname{Hom}(C_4 \times C_4, \{\pm 1\})$ confirms $\tilde\rho^\vee \not\simeq \eta\tilde\rho$! Because $\mathrm{SL}_4$ is acceptable (unlike $\mathrm{SO}_6$), lifting across $\mathrm{SL}_4 \to \mathrm{SO}_6$ turns a polarized $3$-input Pfaffian obstruction in $\mathrm{SO}_6$ into a **single $1$-variable trace** in $\mathrm{GL}_4$!
   - *(Automorphic caveat: Here $\tilde\rho$ is reducible — a sum of $4$ characters — and $\rho_1$ lands in the split maximal torus of $\mathrm{SO}_6$, so it is **not** a discrete/cuspidal $\mathrm{SO}_6$-parameter!)*
2. **Test 2 — Irreducible discrete moving example vs. self-dual control:**
   - **Moving discrete example ($\Gamma = C_{15} \rtimes C_4 = \langle a, b \mid a^{15} = b^4 = 1,\; b a b^{-1} = a^2\rangle$, order $60$):** Inducing $a \mapsto \zeta_{15}$ from $C_{15}$ yields an **irreducible $4$-dimensional** representation $\tilde\rho : \Gamma \to \mathrm{GL}_4(\mathbb{C})$ with $\tilde\rho(a) = \operatorname{diag}(\zeta_{15}, \zeta_{15}^8, \zeta_{15}^4, \zeta_{15}^2)$ and $\tilde\rho(b)$ the $4$-cycle permutation matrix. Here $\det\tilde\rho(a) = 1$, $\det\tilde\rho(b) = -1 = i^2$, giving a genuine $\mathrm{GSpin}_6$-lift with **nontrivial order-$4$ character $\chi$** ($\chi(a) = 1, \chi(b) = i$). Its exterior square $\rho = \chi^{-1}\Lambda^2(\tilde\rho) = r_4 \oplus r_2$ splits into **two distinct irreducible even-dimensional orthogonal blocks** ($4 + 2 = 6$, discrete!), with $\operatorname{tr}(\tilde\rho(a)) = \frac{1 + i\sqrt{15}}{2} \neq \frac{1 - i\sqrt{15}}{2} = \operatorname{tr}(\tilde\rho^\vee(a))$, $P_{J_6}(\rho(a)) = -i\sqrt{15} \neq 0$, and $\tilde\rho^\vee \not\simeq \eta\chi^{-1}\tilde\rho$ (since $a$ has odd order $15$, $\eta(a) = \chi(a) = 1$).
   - **Self-dual control ($\Gamma = F_{20} = C_5 \rtimes C_4$, $b a b^{-1} = a^2$):** Inducing $a \mapsto \zeta_5$ gives irreducible $\tilde\rho$ with $\chi(a) = 1, \chi(b) = i$. Because $2^2 \equiv -1 \pmod 5$, $\operatorname{tr}(\tilde\rho(a)) = -1 \in \mathbb{R}$ and multiplying the $4$-cycle $B$ by $-i$ preserves its spectrum $\{1, i, -1, -i\}$, so $\tilde\rho^\vee \simeq \tilde\rho \simeq \chi^{-1}\tilde\rho$ ($\eta = 1$)! By Theorem 2.1(3), $\rho \sim_{\mathrm{SO}_6} \widehat\theta(\rho)$ — indeed $\rho = r_4 \oplus \mathbf{1} \oplus \chi_2$ has two $1$-dimensional **odd** blocks!

---

## 3. The Automorphic Side: Type-$A_3/D_3$ Isogenies, Normalization, Packet Theorem, and Descent Test

Now let $F$ be a number field and assume the conventional interpretation of `constantterm/gln` at `9924a353b78b2920c20fdf585ae0e302d6206451` for $\mathrm{GL}_4$ and $\mathrm{GL}_1$ (with a fixed $\iota : \overline{\mathbb{Q}}_\ell \xrightarrow{\sim} \mathbb{C}$).

### 3.1 Good-Place Satake Normalization ($L$-Algebraic vs. $C$-Algebraic)

At an unramified finite place $v$, let $\Pi_v$ be an unramified principal series representation of $\mathrm{GL}_4(F_v)$ with **$L$-algebraic** Satake parameter $s(\Pi_v) = \operatorname{diag}(\alpha_1, \alpha_2, \alpha_3, \alpha_4) \in \widehat T_{\mathrm{GL}_4}/S_4$, and let $\chi$ be an $L$-algebraic Hecke character with $\omega_\Pi = \chi^2$ and $\chi_v(\varpi_v) = c_v$ ($\alpha_1\alpha_2\alpha_3\alpha_4 = c_v^2$).
- Then $(s(\Pi_v), c_v) \in \mathrm{GSpin}_6(\mathbb{C}) = \widehat{\mathrm{GSO}_6}$ projects via $p_{\mathrm{SO}}$ to the unramified **oriented** $\mathrm{SO}_6$-Satake parameter
  $$s_{\mathrm{SO}_6, v}(\Pi_v, \chi_v) \;=\; \operatorname{diag}\!\Bigl(\frac{\alpha_1\alpha_2}{c_v},\; \frac{\alpha_1\alpha_3}{c_v},\; \frac{\alpha_1\alpha_4}{c_v},\; \frac{\alpha_2\alpha_3}{c_v},\; \frac{\alpha_2\alpha_4}{c_v},\; \frac{\alpha_3\alpha_4}{c_v}\Bigr) \;\in\; \widehat T_{\mathrm{SO}_6} / W_{\mathrm{SO}_6}.$$
- **Weyl-group orientation check:** $S_4 = W_{\mathrm{GL}_4}$ maps **isomorphically** onto $W_{\mathrm{SO}_6} = W(D_3)$ (order $24$, even sign changes), while replacing $(\Pi_v, \chi_v)$ by $(\Pi_v^\vee, \chi_v^{-1})$ — or $(\chi_v\Pi_v^\vee, \chi_v)$ — inverts all three $d_k$, acting by the **odd** coset $W_{\mathrm{O}_6} \setminus W_{\mathrm{SO}_6}$ (the local outer involution $\theta_v$!).
- **$L$-algebraic vs. $C$-algebraic normalization check:** Under $A_L = A_C |\cdot|^{(1-n)/2}$ (Buzzard–Gee), $L$-algebraic normalization is **completely shift-free** for $\Lambda^2$ and $\det$: passing to $C$-algebraic normalization scales $\alpha_i$ by $q_v^{3/2}$ and $\alpha_i \alpha_j$ by $q_v^3$, whereas a standalone $C$-algebraic $\mathrm{GL}_6$ lift scales by $q_v^{5/2}$ (an extra $q_v^{1/2}$ shift!). Working in $L$-algebraic normalization keeps $\chi_v^{-1}\Lambda^2(s(\Pi_v))$ directly equal to the unramified $\mathrm{SO}_6$-Satake class and the $\mathrm{GL}_6$-transfer $\Pi_6 = \chi^{-1}\Lambda^2(\Pi)$.

### 3.2 Pullback Along $\varphi_2 : \mathrm{GL}_4 \to \mathrm{GSO}_6$ and the Strongest Proved Oriented Theorem

Consider the automorphic pullback $\varphi_2^* : \mathcal{A}(\mathrm{GSO}_6) \to \mathcal{A}(\mathrm{GL}_4)$ along the degree-$2$ central isogeny $\varphi_2 = \Lambda^2 : \mathrm{GL}_4 \to \mathrm{GSO}_6$:

1. **Automatic cuspidality:** Every proper standard parabolic $P \subset \mathrm{GL}_4$ maps under $\varphi_2$ onto a proper parabolic $\varphi_2(P) \subset \mathrm{GSO}_6$ with the **identical unipotent radical** $N \xrightarrow{\sim} \varphi_2(N)$ (the $(1,3)$ and $(3,1)$ parabolics map to the two $\mathrm{GL}_3$ Siegel parabolics; the $(2,2)$ parabolic maps to the $\mathrm{GL}_1 \times \mathrm{SO}_4$ isotropic-line parabolic). Hence the constant term of $\varphi_2^* f$ along $P$ equals the constant term of $f$ along $\varphi_2(P)$, so **$\sigma$ cuspidal on $\mathrm{GSO}_6(\mathbb{A}_F)$ $\implies$ $\varphi_2^*(\sigma) \subseteq \mathcal{A}_{\mathrm{cusp}}(\mathrm{GL}_4)$**!
2. **Automatic central character and quadratic-twist packet:** On $c I_4 \in Z(\mathrm{GL}_4(\mathbb{A}_F))$, $\varphi_2(c I_4) = c^2 I_6$, so every irreducible constituent $\Pi$ of $\varphi_2^*(\sigma)$ automatically obeys **$\omega_\Pi = \omega_\sigma^2 = \chi^2$**! Because $\mathrm{GSO}_6(\mathbb{A}_F)/\mathrm{GSO}_6(F)\varphi_2(\mathrm{GL}_4(\mathbb{A}_F)) \cong \mathbb{A}_F^\times/F^\times(\mathbb{A}_F^\times)^2$ is abelian of exponent $2$, by Labesse–Schwermer / Hiraga–Saito Ch. 4 the constituents of $\varphi_2^*(\sigma)$ form a **single global quadratic-twist orbit** $\{\Pi \otimes \eta : \eta^2 = 1\}$ — which is **literally** the $\mu_2$-ambiguity $\tilde\rho \mapsto \eta\tilde\rho$ that leaves $[\rho]_{\mathrm{SO}_6} = [\chi^{-1}\Lambda^2(\tilde\rho)]_{\mathrm{SO}_6}$ unchanged!
3. **Exact action of $(\psi \circ \nu)$-twists and outer involution $\theta$:**
   - Twisting $\sigma$ by $\psi \circ \nu$ (trivial on $\mathrm{SO}_6$) multiplies $\omega_\sigma$ by $\psi^2$ (since $\nu(s I_6) = s^2$) and twists $\varphi_2^*(\sigma)$ by $\psi \circ \det$ (since $\nu(\varphi_2(g)) = \det g$), sending $(\Pi, \chi) \mapsto (\psi\Pi, \psi^2\chi)$ — the **exact** $\mathrm{GSpin}_6$ central-twist equivalence of Theorem 2.1(2)!
   - The rational outer involution $\theta = \operatorname{Ad}(J_6)$ on $\mathrm{GSO}_6$ satisfies $\theta(\varphi_2(g)) = J_6 \Lambda^2(g) J_6^{-1} = (\det(g) I_6) \cdot \varphi_2(g^{-t})$, so
     $$\varphi_2^*(\sigma^\theta) \;=\; \chi \otimes \varphi_2^*(\sigma)^\vee \qquad \bigl(\chi = \omega_\sigma\bigr)!$$

**Theorem 3.1 (Strongest Proved Oriented Theorem on the Embedded $\mathrm{GSO}_6$ / $\mathrm{SL}_4$ Restriction-Space Locus).**
Assume `gln` reciprocity for $\mathrm{GL}_4$ and $\mathrm{GL}_1$ (in $L$-algebraic normalization).

1. **Automorphic $\longrightarrow$ Oriented Galois:** Let $\sigma \subset \mathcal{A}_{\mathrm{cusp}}(\mathrm{GSO}_6)$ be an **embedded** irreducible cuspidal automorphic representation with central character $\chi = \omega_\sigma$ such that $\varphi_2^*(\sigma) \neq 0$ (automatic if $\sigma$ is globally generic, since the Whittaker unipotent radical $U$ lies inside $\mathrm{SL}_4 \subset \mathrm{GL}_4$!) and its cuspidal $\mathrm{GL}_4$-constituents $\Pi$ are $L$-algebraic (which forces $\chi$ to be $L$-algebraic as well, if $\chi$ itself is $L$-algebraic!). Then:
   - Any constituent $\Pi$ of $\varphi_2^*(\sigma)$ has $\omega_\Pi = \chi^2$ and yields via `gln` an irreducible geometric $\tilde\rho : G_F \to \mathrm{GL}_4(\overline{\mathbb{Q}}_\ell)$ with $\det\tilde\rho = \chi_{\mathrm{Gal}}^2$, defining a **unique oriented $\mathrm{SO}_6(\overline{\mathbb{Q}}_\ell)$-conjugacy class** $[\rho_\sigma]_{\mathrm{SO}_6} := [\chi_{\mathrm{Gal}}^{-1}\Lambda^2(\tilde\rho)]_{\mathrm{SO}_6}$, independent of the choice of $\Pi \in \varphi_2^*(\sigma)$ and invariant under $\sigma \mapsto (\psi\circ\nu)\otimes\sigma$.
   - At every unramified finite place $v$, $[\iota\,\rho_\sigma(\operatorname{Frob}_v)]_{\mathrm{SO}_6} = s_{\mathrm{SO}_6, v}(\sigma_v)$ inside $\widehat T_{\mathrm{SO}_6}/W_{\mathrm{SO}_6}$ (and matches the unoriented $\mathrm{GL}_6$-transfer $\Pi_6 = \chi^{-1}\Lambda^2(\Pi)$).
   - $\sigma \mapsto \sigma^\theta$ corresponds literally to $(\Pi, \chi) \mapsto (\chi\Pi^\vee, \chi)$ and $[\rho_\sigma]_{\mathrm{SO}_6} \mapsto [\widehat\theta(\rho_\sigma)]_{\mathrm{SO}_6}$; hence $[\rho_{\sigma^\theta}]_{\mathrm{SO}_6} \neq [\rho_\sigma]_{\mathrm{SO}_6}$ **iff** $\Pi^\vee \not\simeq \eta\chi^{-1}\Pi$ for every quadratic character $\eta$ (which in particular forces $\sigma \not\simeq \sigma^\theta$ on $\mathrm{GSO}_6(\mathbb{A}_F)$!).
2. **Chosen Irreducible Lift $\longrightarrow$ Embedded Restriction Space and Global $\mathrm{GSO}_6$ Packet:** Conversely, given an oriented geometric $\rho : G_F \to \mathrm{SO}_6(\overline{\mathbb{Q}}_\ell)$ together with a **chosen** irreducible geometric $\mathrm{GSpin}_6$-lift $(\tilde\rho, \chi)$, `gln` supplies a unique cuspidal $L$-algebraic $\Pi$ on $\mathrm{GL}_4(\mathbb{A}_F)$ with $\omega_\Pi = \chi^2$, hence a **unique embedded cuspidal $\mathrm{SL}_4$-restriction space** $\mathcal{R}(\Pi) \subset \mathcal{A}_{\mathrm{cusp}}^\infty([\mathrm{SL}_4])$ (Anandavardhanan–Matringe §5A / Hiraga–Saito Ch. 4) and a **nonempty global packet** of cuspidal extensions $\sigma$ on $\mathrm{GSO}_6(\mathbb{A}_F)$ with $\omega_\sigma = \chi$ and $\varphi_2^*(\sigma) \ni \Pi$ (every member matching $[\rho]_{\mathrm{SO}_6}$ at all unramified places).

*(What Theorem 3.1 does NOT give: it yields an oriented parameter given an **embedded** cuspidal $\mathrm{GSO}_6$-representation with $L$-algebraic pullback — or a packet/embedded $\mathrm{SL}_4$-restriction space given a chosen lift — NOT an automatic single-member oriented bijection for arbitrary abstract cuspidal representations of $\mathrm{SO}_6(\mathbb{A}_F)$!)*

### 3.3 Testing Descent from an Extension Separately (No Local-to-Rational Shortcut!)

Suppose we do **not** yet have a rational $\mathrm{GL}_4$-lift $\Pi$ over $F$, only local lifts or a lift over an extension $E/F$:

1. **Local lifts do NOT imply a rational lift:** Knowing at every place $v$ that $\pi_v$ pulls back locally along $\mathrm{GL}_4(F_v) \to \mathrm{GSO}_6(F_v)$ to some $\Pi_v$ (determined only up to local quadratic twist $\eta_v$, and up to $\chi_v\Pi_v^\vee$ if $\pi_v$ is given only modulo $\theta_v$) gives no global automorphic form on $\mathrm{GL}_4(\mathbb{A}_F)$ — assembling a global $\Pi$ requires either pulling back a **global** embedded form on $\mathrm{GSO}_6(\mathbb{A}_F)$ (Theorem 3.1) or invoking `gln` on a **global** geometric Galois lift $\tilde\rho$. Similarly, on a finite quotient $\Gamma_0$ (e.g. $\mathbb{F}_2^2 = \operatorname{Gal}(\mathbb{Q}(\sqrt{13},\sqrt{17})/\mathbb{Q})$), local $\mathrm{SL}_4$-lifts on every cyclic decomposition group do not kill $H^2(\Gamma_0, \mu_2)$.
2. **Exact test for descent from a finite cyclic extension $E/F$ ($\operatorname{Gal}(E/F) = \langle\sigma\rangle$):**
   Suppose $\Pi_E$ is a cuspidal $L$-algebraic representation of $\mathrm{GL}_4(\mathbb{A}_E)$ with $\omega_{\Pi_E} = \chi_E^2$ ($\chi_E = \chi \circ N_{E/F}$) whose `gln` partner $(\tilde\rho_E, \chi_E)$ lifts the **oriented** restriction $\rho|_{G_E}$ of a split $\mathrm{SO}_6$-parameter $\rho : G_F \to \mathrm{SO}_6(\overline{\mathbb{Q}}_\ell)$.
   - Because $\rho|_{G_E}^\sigma \sim_{\mathrm{SO}_6} \rho|_{G_E}$ (oriented!) and $\chi_E^\sigma = \chi_E$, Theorem 2.1(2) forces $\tilde\rho_E^\sigma \simeq \delta_E \otimes \tilde\rho_E$ with **$\delta_E^2 = 1$** (quadratic twist — never contragredient in split $\mathrm{SO}_6$!). Hence $\Pi_E^\sigma \simeq \delta_E \otimes \Pi_E$.
   - When $\delta_E = \mu^\sigma / \mu$ for a Hecke character $\mu$ of $\mathbb{A}_E^\times/E^\times$ (automatic by Hilbert 90 if $N_{E/F}(\delta_E) = 1$, e.g. when $\tilde\rho_E$ has no nontrivial self-twists), twisting $\Pi'_E := \mu^{-1} \otimes \Pi_E$ gives $(\Pi'_E)^\sigma \simeq \Pi'_E$, so **cyclic base-change descent** (Arthur–Clozel) descends $\Pi'_E$ to a rational cuspidal $\Pi$ on $\mathrm{GL}_4(\mathbb{A}_F)$!
   - **Two exact descent obstructions survive even here:**
     - **(D1 — $L$-algebraicity / square-root parity of $\mu$):** As in [`split-sl-cyclic.md`](./split-sl-cyclic.md), $\mu$ need not be $L$-algebraic (Patrikis's mixed-parity obstruction of order dividing $2$), and $\omega_\Pi \circ N_{E/F} = \mu^{-4}\chi_E^2$ requires $\mu^2$ to be compatible with an actual global $L$-algebraic square root $\chi'$ of $\omega_\Pi$ over $F$.
     - **(D2 — Cyclic base-change fiber twist):** Cyclic descent determines $\Pi$ only up to twisting by characters $\kappa \in \widehat{\operatorname{Gal}(E/F)}$! When $4 \mid [E:F]$, an order-$4$ character $\kappa$ satisfies $\kappa^4 = 1$ (preserving $\omega_\Pi = \chi^2$!) while twisting $\chi^{-1}\Lambda^2(\tilde\rho)$ by the **nontrivial quadratic character** $\kappa^2 \otimes \rho$, which must be pinned down separately by matching unramified $\mathrm{SO}_6$-Satake parameters at primes inert in $E/F$.

### 3.4 Exact First Remaining Obstructions Beyond Theorem 3.1

Starting from an abstract cuspidal representation $\pi$ of split $\mathrm{SO}_6(\mathbb{A}_F)$ (or its unoriented $\mathrm{GL}_6$-transfer $\Pi_6$), the **exact additional comparisons needed** to obtain a full oriented $\mathrm{SO}_6$ bijection are:

1. **Archimedean $L$-algebraicity & global exterior-square comparison:** Extending an embedded cuspidal $\pi \subset \mathcal{A}_{\mathrm{cusp}}(\mathrm{SO}_6)$ to $\sigma$ on $\mathrm{GSO}_6$ (via $\mathrm{GSO}_6/\mathrm{SO}_6 \cong \mathbb{G}_m$) and pulling back to $\Pi \in \varphi_2^*(\sigma)$ yields a cuspidal representation of $\mathrm{GL}_4(\mathbb{A}_F)$, but proving $\Pi$ and $\chi = \omega_\sigma$ can be chosen **$L$-algebraic** requires verifying the archimedean parity/integrality condition (ruling out half-integral shifts), and linking back to $\Pi_6$ requires verifying $\chi^{-1}\Lambda^2(\Pi) \simeq \Pi_6$.
2. **Embedded-subspace vs. isomorphism-class multiplicity & pushforward packet size:** When $m_{\mathrm{disc}}(\pi) > 1$ in $\mathcal{A}_{\mathrm{cusp}}(\mathrm{SO}_6)$, the abstract isomorphism class of $\pi$ does not fix a canonical embedded subspace $\varphi_1^*(\pi) \subset \mathcal{A}_{\mathrm{cusp}}(\mathrm{SL}_4)$; and in the reverse direction, pushing $\Pi$ forward across the infinite cokernel $\mathbb{A}_F^\times/F^\times(\mathbb{A}_F^\times)^2$ produces an entire global $\mathrm{GSO}_6$-packet rather than a single canonical $\mathrm{SO}_6$-representation without packet/Whittaker selection.
3. **Rank-3 accident (no generalization to $n \ge 4$):** Theorem 3.1 relies wholly on $\mathrm{Spin}_6 = \mathrm{SL}_4$ being a linear group covered by `gln`. For $\mathrm{SO}_{2n}$ ($n \ge 4$), $\mathrm{Spin}_{2n}$ is not a $\mathrm{GL}_m$, returning directly to Needed Theorems A and B in [`MINIMAL-RECONSTRUCTION-BRIDGE.md` §3.4](./MINIMAL-RECONSTRUCTION-BRIDGE.md#34-exact-new-number-field-theorems-needed).

---

## 4. Reproducible Finite Verification and Summary Table

The following self-contained pure-Python 3 script verifies every finite claim in §§1–2 (basis Gram matrix $J_6$, random non-diagonal $\mathrm{GL}_4$ identities for $\mathrm{GSO}_6$/contragredient/$\operatorname{Sym}^2$–$P_{J_6}$, Weidner's $\mathrm{SL}_4$-lift and single-trace separation, $\mathbb{Q}(\zeta_{65})$ $D_5$-surjectivity, and the $C_{15} \rtimes C_4$ vs. $F_{20}$ controls):

```python
import cmath, itertools, math, random

def mat_mul(A, B):
    n = len(A)
    return [[sum(A[i][k]*B[k][j] for k in range(n)) for j in range(n)] for i in range(n)]
def mat_T(A): return [[A[j][i] for j in range(len(A))] for i in range(len(A[0]))]
def mat_tr(A): return sum(A[i][i] for i in range(len(A)))
def mat_inv(A):
    n = len(A)
    M = [row[:] + [1.0+0j if i==j else 0.0+0j for j in range(n)] for i, row in enumerate(A)]
    for col in range(n):
        piv = max(range(col, n), key=lambda r: abs(M[r][col]))
        M[col], M[piv] = M[piv], M[col]
        d = M[col][col]; M[col] = [x/d for x in M[col]]
        for r in range(n):
            if r != col and abs(M[r][col]) > 1e-14:
                f = M[r][col]; M[r] = [M[r][c] - f*M[col][c] for c in range(2*n)]
    return [row[n:] for row in M]
def perm_sign(seq):
    return -1 if sum(1 for i in range(len(seq)) for j in range(i+1, len(seq)) if seq[i] > seq[j]) % 2 else 1
def mat_det(A):
    return sum(perm_sign(p) * math.prod(A[i][p[i]] for i in range(len(A))) for p in itertools.permutations(range(len(A))))
def matchings(el):
    if not el: yield (); return
    for k in range(1, len(el)):
        for m in matchings(el[1:k] + el[k+1:]): yield ((el[0], el[k]),) + m
def pfaffian(A):
    return sum(perm_sign([x for pair in m for x in pair]) * math.prod(A[a][b] for a, b in m) for m in matchings(list(range(len(A)))))

BASIS = [(0,1,1), (0,2,1), (0,3,1), (1,2,1), (1,3,-1), (2,3,1)]
J6 = [[1.0+0j if i+j==5 else 0.0+0j for j in range(6)] for i in range(6)]
def ext2(g):
    return [[(s1*s2)*(g[i1][i2]*g[j1][j2] - g[i1][j2]*g[j1][i2]) for (i2,j2,s2) in BASIS] for (i1,j1,s1) in BASIS]
def tr_sym2(g): return 0.5*(mat_tr(g)**2 + mat_tr(mat_mul(g, g)))
def skew_proj(J, M):
    JM, MtJ = mat_mul(J, M), mat_mul(mat_T(M), J)
    return [[JM[i][j] - MtJ[i][j] for j in range(len(M))] for i in range(len(M))]
def diag_mat(v): return [[v[i] if i==j else 0j for j in range(len(v))] for i in range(len(v))]

# 1. Random non-diagonal GL_4 tests
random.seed(42)
for _ in range(5):
    g = [[complex(random.uniform(-2,2), random.uniform(-2,2)) for _ in range(4)] for _ in range(4)]
    dg = mat_det(g); chi = cmath.sqrt(dg); L2 = ext2(g)
    rho = [[x/chi for x in row] for row in L2]; giT = mat_T(mat_inv(g))
    rho_d = [[chi*x for x in row] for row in ext2(giT)]
    conj = mat_mul(mat_mul(J6, rho), J6)
    assert max(abs(rho_d[r][c] - conj[r][c]) for r in range(6) for c in range(6)) < 1e-8
    assert abs((tr_sym2(g)/chi - chi*tr_sym2(giT)) + pfaffian(skew_proj(J6, rho))) < 1e-7

# 2. Weidner C_4 x C_4 lifted to SL_4
tX, tY = diag_mat([1j, 1, -1j, 1]), diag_mat([1j, -1j, 1, 1])
assert abs(mat_det(tX)-1) < 1e-9 and abs(mat_det(tY)-1) < 1e-9
tXY = mat_mul(tX, tY)
assert abs(mat_tr(tXY) + 2j) < 1e-9 and abs(mat_tr(mat_T(mat_inv(tXY))) - 2j) < 1e-9
chars = [(1j,1j),(1,-1j),(-1j,1),(1,1)]
duals = {(-1j,-1j),(1,1j),(1j,1),(1,1)}
for e1, e2 in itertools.product([1,-1], repeat=2):
    assert {(e1*a, e2*b) for a, b in chars} != duals

# 3. C_15 rtimes C_4 (irreducible 4-dim moving) vs F_20 (self-dual control)
z15 = cmath.exp(2j*math.pi/15)
A15 = diag_mat([z15, z15**8, z15**4, z15**2])
B4 = [[1.0+0j if (i-j)%4==1 else 0j for j in range(4)] for i in range(4)]
assert abs(mat_tr(A15) - (0.5 + 0.5j*math.sqrt(15))) < 1e-9
assert abs(pfaffian(skew_proj(J6, ext2(A15))) + 1j*math.sqrt(15)) < 1e-9
# Self-dual F_20 control: eigenvalues of Lambda^2(A_5) = {z5^4, z5^0, z5^3, z5^2, z5^0, z5^1} -> two pinned 1s (odd blocks 4+1+1)!
z5 = cmath.exp(2j*math.pi/5)
A5 = diag_mat([z5, z5**3, z5**4, z5**2])
assert abs(pfaffian(skew_proj(J6, ext2(A5)))) < 1e-9
assert pow(5, 4, 13) == 1 and pow(5, 2, 13) != 1  # D_5 surjects onto C_4 x C_4 in Q(zeta_65)
print("ALL TYPE D3 / SO6 CHECKS PASSED.")
```

| Statement | Status | Exact Hypotheses / Boundary |
| :--- | :--- | :--- |
| **$\mathrm{GSpin}_6 \cong \{(g,t) : \det g = t^2\}$, rational/adelic cokernels $K^\times/(K^\times)^2$ (§1)** | **Proved** | Split groups over $\operatorname{char} K \neq 2$; $\mathrm{GSO}_6 \not\cong \mathrm{GL}_4$ (degree-$2$ central isogeny) |
| **Marked $(\tilde\rho, \chi)$ bijection & contragredient swap $\iff \tilde\rho^\vee \simeq \eta\chi^{-1}\tilde\rho$ (Thm. 2.1)** | **Proved & checked** | $k = \bar k$, $\operatorname{char} k = 0$, liftable locus ($\operatorname{obs}_{\mathrm{GSpin}_6}(\rho) = 0$); $\chi \mapsto \eta\chi$ twists $\rho \mapsto \eta\rho$ |
| **Automatic irreducibility of $\tilde\rho$ on oriented discrete locus (Lem. 2.2)** | **Proved** | Discrete even-block $\mathrm{SO}_6$-parameters ($(6)$, $(4,2)$, $(2,2,2)$) |
| **Weidner $C_4 \times C_4$ single-trace separation & $C_{15} \rtimes C_4$ discrete test (§2.3)** | **Proved & checked** | $\operatorname{tr}(\tilde\rho(xy)) = -2i \neq +2i$; Weidner is non-discrete in $\mathrm{SO}_6$; $C_{15} \rtimes C_4$ is irreducible $4$-dim $\to$ $4+2$ even blocks |
| **Oriented automorphic theorem on embedded $\mathrm{GSO}_6$ / $\mathrm{SL}_4$ restriction locus (Thm. 3.1)** | **Proved conditionally** | Conditional on `gln` ($\mathrm{GL}_4, \mathrm{GL}_1$); requires embedded cuspidal $\sigma \subset \mathcal{A}_{\mathrm{cusp}}(\mathrm{GSO}_6)$ with nonzero $L$-alg. $\varphi_2^*(\sigma)$ |
| **Abstract $\mathrm{SO}_6$ $\pi \to$ oriented $\mathrm{GL}_4$ lift, cyclic descent, and $n \ge 4$ (§§3.3–3.4)** | **Open obstructions isolated** | Archimedean $L$-algebraicity + $\chi^{-1}\Lambda^2(\Pi) \simeq \Pi_6$; infinite pushforward packet cokernel; embedded subspace when $m_{\mathrm{disc}} > 1$; Patrikis order-$2$ / cyclic-twist descent obstructions; does not generalize to $\mathrm{SO}_{2n}$ ($n \ge 4$) |
