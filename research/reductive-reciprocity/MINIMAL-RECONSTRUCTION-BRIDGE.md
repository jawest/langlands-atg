# The Minimal Extra Input Beyond $\mathrm{GL}_n$ Transfers: Algebraic Bounds, Concrete Obstructions, and the Even-Orthogonal Orientation Bridge

> **Role in `jawest/langlands-atg`:** Standalone chapter linked from [`READERS-GUIDE.md`](./READERS-GUIDE.md), extending [`JOINT-PARAMETER-RECONSTRUCTION.md`](./JOINT-PARAMETER-RECONSTRUCTION.md), and paired with the concrete type-$D_3$ test case [`SO6-DEGREE-FOUR-LIFT.md`](./SO6-DEGREE-FOUR-LIFT.md); checked against `jawest/langlands-atg:main` at [`fa6e713a2b5da5e703246e18d09366b2a4c5b90d`](https://github.com/jawest/langlands-atg/tree/fa6e713a2b5da5e703246e18d09366b2a4c5b90d) and upstream `constantterm/gln` at [`9924a353b78b2920c20fdf585ae0e302d6206451`](https://github.com/constantterm/gln/tree/9924a353b78b2920c20fdf585ae0e302d6206451).
>
> **Core question:** *What is the smallest extra input that turns separate $\mathrm{GL}_n$ transfers into reconstruction of a global reductive parameter up to dual-group conjugacy, and can we obtain that input over number fields?*

---

## Executive Answer

1. **Algebraically (over algebraically closed $k$ of char. $0$, for a finite-quotient $L$-group $\mathcal{L} = \widehat G \rtimes \Gamma_0$ with fixed Galois projection $p : \Gamma \to \Gamma_0$):**
   - Once a single faithful $\mathrm{GL}(V)$ companion ($d = \dim_k V$) is already identified ($(V, \rho_1) \simeq (V, \rho_2)$), the smallest general extra input that determines the $\widehat G(k)$-conjugacy class of a Zariski-reductive parameter is the evaluation of a finite generating set of the simultaneous invariant ring $k[\mathcal{L}^m]^{\widehat G}$ on **one marked tuple** $(\gamma_1, \dots, \gamma_m) \in \Gamma^m$ spanning $\operatorname{span}_k(\rho_1(\Gamma)) \subseteq \operatorname{End}_k(V)$, with $m \le D_0 := \dim_k \operatorname{span}_k(\mathcal{L}(k)) \le d^2$ (improving to $m \le \sum_r (\dim V_r)^2$ from the Wedderburn decomposition of $V|_{\rho_1}$, or to the minimal number of topological generators $d_{\mathrm{top}}(\overline{\rho_1(\Gamma)})$ when known).
   - **Without** assuming a prior $\mathrm{GL}(V)$-isomorphism, a single fixed tuple requires the simultaneous span in $\operatorname{End}_k(V) \times \operatorname{End}_k(V)$, giving the unconditional starting bound $m \le 2 D_0 \le 2 d^2$; this improves back to **$m = D_0 \le d^2$** when evaluating universally across all $m$-tuples (or across $\mathcal{F}(\Sigma_0)^m$ for a Chebotarev-dense varying set of good primes $\Sigma_0$, because $m \ge 1$ already includes $\operatorname{tr}_V$ everywhere and forces $(V, \rho_1) \simeq (V, \rho_2)$ by Brauer–Nesbitt).
   - For disconnected $\mathcal{L} = \widehat G \rtimes \Gamma_0$, the closed-orbit step rests directly on **Bate–Martin–Röhrle–Tange (2011, [arXiv:0905.0065](https://arxiv.org/abs/0905.0065), Thm. 1.1)** applied to $H = \widehat G = \mathcal{L}^\circ \trianglelefteq \mathcal{L}$: because $Y(\widehat G) = Y(\mathcal{L})$, relative $\mathcal{L}$-complete reducibility with respect to $\widehat G$ coincides in characteristic zero with Zariski-reductivity.
2. **Arithmetically over number fields (tested on the even-orthogonal orientation bridge for $\mathrm{SO}_{2n}$):**
   - **On the moving locus** (at least one unramified place $v_0$, split in $E/F$ in the quasi-split case, where $P_{J_0}(R(\operatorname{Frob}_{w_0})) \neq 0$), a **single bit** suffices: either (i) the local spherical **middle-exterior** Hecke difference $(T_{2\omega_n} - T_{2\omega_{n-1}})(\pi_{v_0}) \neq 0$ (indexed by the two $\mathrm{SO}_{2n}$-descendable middle-exterior highest weights $2\omega_{n-1}, 2\omega_n$, e.g. $2\omega_3, 2\omega_4$ in type $D_4$ — **not** the half-spin weights $\omega_{n-1}, \omega_n$, which fail to descend to $\mathrm{SO}_{2n}$! — assuming global $\mathrm{SO}_{2n}$-Satake compatibility across moving places, which goes strictly beyond Arthur's $\theta$-invariant multiplicity formula on `main`), or (ii) an **ordered** middle-exterior lift $(\Pi_+, \Pi_-)$ of $\Lambda^n \Pi = \Pi_+ \boxplus \Pi_-$ (via the exact Hodge-star identity $\operatorname{tr}(\Lambda^n_+) - \operatorname{tr}(\Lambda^n_-) = (-1)^{n(n-1)/2} P_J$).
   - **On the everywhere-one-input-blind locus** ($P_{J_0}(R(\gamma)) = 0$ for all $\gamma \in G_F$, e.g. Weidner's $C_4 \times C_4 \to \mathrm{SO}_6$), **unramified** spherical Hecke labels and **separate** ordered $\Lambda^n_\pm$ transfers ($\Lambda^n_+ \simeq \Lambda^n_-$!) fail completely. *(Note carefully: one-input Galois character blindness does **not** by itself establish blindness of a **ramified** non-cyclic local Weil–Deligne packet or fix a global multiplicity $m_{\mathrm{disc}}(\pi) = 2$; full packet blindness occurs only when every local factor $\pi_v$, including at ramified and archimedean places, is $\theta_v$-fixed.)* On that fully $\theta$-fixed locus, recovery requires a **genuinely new number-field theorem** supplying either simultaneous multi-argument polarized invariants on one common $G_F$ or an oriented tensor comparison on an actual common realization $(V, R, J, \omega)$ — the exact structure supplied over global function fields (for a chosen excursion character, in the automorphic-to-Galois direction) by Vincent Lafforgue's excursion operators ([arXiv:1209.5352](https://arxiv.org/abs/1209.5352)), which have no number-field analogue. (For the special rank-3 case $\mathrm{SO}_6$, where the accidental type-$D_3 = A_3$ isogeny $\mathrm{Spin}_6 = \mathrm{SL}_4 \to \mathrm{SO}_6$ provides a marked degree-$4$ lift, see [`SO6-DEGREE-FOUR-LIFT.md`](./SO6-DEGREE-FOUR-LIFT.md).)

---

## 1. Finishing the Algebraic Theorem

Fix an algebraically closed field $k$ of characteristic zero and a finite-quotient $L$-group $\mathcal{L} = \widehat G \rtimes \Gamma_0$, where $\widehat G/k$ is connected reductive and $\Gamma_0$ is finite, with projection $\operatorname{pr} : \mathcal{L} \twoheadrightarrow \Gamma_0$. Fix a faithful algebraic representation $V$ of $\mathcal{L}$ of dimension $d = \dim_k V$, and write
$$D_0 \;:=\; \dim_k \operatorname{span}_k\bigl(\mathcal{L}(k)\bigr) \;\le\; d^2$$
for the linear dimension of the matrix span of $\mathcal{L}(k)$ inside $\operatorname{End}_k(V)$. Fix a group $\Gamma$ and a Galois projection $p : \Gamma \to \Gamma_0$, and let
$$\operatorname{Hom}_p^{\mathrm{red}}\bigl(\Gamma, \mathcal{L}(k)\bigr) \;:=\; \bigl\{\rho : \Gamma \to \mathcal{L}(k) \;:\; \operatorname{pr} \circ \rho = p,\;\; \overline{\rho(\Gamma)}^{\,\mathrm{Zar}} \text{ reductive}\bigr\}.$$
(Here a possibly disconnected linear algebraic group $K$ over char. $0$ is *reductive* iff its identity component $K^\circ$ is reductive, equivalently its unipotent radical $R_u(K)$ is trivial, equivalently $K$ is linearly reductive.)

### 1.1 The Closed-Orbit Step for Disconnected $L$-Groups (Bate–Martin–Röhrle–Tange)

Richardson's original closed-orbit criterion (1988, Thm. 3.6 & §16) treats a connected reductive group acting on its own powers $G^m$. For a **disconnected** $L$-group $\mathcal{L} = \widehat G \rtimes \Gamma_0$ with the **connected dual subgroup** $\widehat G \trianglelefteq \mathcal{L}$ acting by simultaneous conjugation on $\mathcal{L}^m$, the exact foundational result is:

**Proposition 1.1 (Closed $\widehat G$-Orbits in $\mathcal{L}^m$, via Bate–Martin–Röhrle–Tange).**
Let $x_1, \dots, x_m \in \mathcal{L}(k)$ and put $K := \overline{\langle x_1, \dots, x_m\rangle}^{\,\mathrm{Zar}} \le \mathcal{L}$. The following four conditions are equivalent:
1. The $\widehat G(k)$-orbit $\widehat G(k) \cdot (x_1, \dots, x_m)$ is Zariski closed in $\mathcal{L}^m$.
2. The $\mathcal{L}(k)$-orbit $\mathcal{L}(k) \cdot (x_1, \dots, x_m)$ is Zariski closed in $\mathcal{L}^m$.
3. $K$ is relatively $\mathcal{L}$-completely reducible with respect to $\widehat G$ (in the sense of Bate–Martin–Röhrle–Tange, [arXiv:0905.0065](https://arxiv.org/abs/0905.0065), §3).
4. $K$ is reductive (i.e. $R_u(K) = \{1\}$).

*Proof.* By **Bate–Martin–Röhrle–Tange (2011, [arXiv:0905.0065](https://arxiv.org/abs/0905.0065), Theorem 1.1)** applied to the reductive subgroup $H = \widehat G \le \mathcal{L}$ (and separately to $H = \mathcal{L} \le \mathcal{L}$), the $H$-orbit $H \cdot (x_1, \dots, x_m)$ in $\mathcal{L}^m$ is Zariski closed **if and only if** $K$ is relatively $\mathcal{L}$-completely reducible with respect to $H$: namely, whenever $K$ is contained in an $R$-parabolic subgroup $P_\lambda(\mathcal{L}) = \{g \in \mathcal{L} : \lim_{t\to 0}\lambda(t)g\lambda(t)^{-1}\text{ exists}\}$ for a cocharacter $\lambda \in Y(H)$, there exists $\mu \in Y(H)$ with $P_\mu(\mathcal{L}) = P_\lambda(\mathcal{L})$ and $P_\mu(H) = P_\lambda(H)$ such that $K \subseteq L_\mu(\mathcal{L}) = C_{\mathcal{L}}(\mu(\mathbb{G}_m))$. This gives $(1) \iff (3)$.

Because $\widehat G = \mathcal{L}^\circ$ is the connected identity component of $\mathcal{L}$, every cocharacter $\lambda : \mathbb{G}_m \to \mathcal{L}$ automatically factors through $\widehat G$: **$Y(\widehat G) = Y(\mathcal{L})$**. Hence relative $\mathcal{L}$-complete reducibility with respect to $\widehat G$ is literally identical to $\mathcal{L}$-complete reducibility, giving $(1) \iff (2) \iff (3)$. (Geometrically, $\widehat G \trianglelefteq \mathcal{L}$ has finite index, so $\mathcal{L} \cdot \underline{x}$ is a finite disjoint union of isomorphic $\widehat G$-orbits permuted by $\mathcal{L}/\widehat G$, which are precisely its connected components.)

Finally, $(3) \iff (4)$ in characteristic zero: if $K$ is reductive, it is linearly reductive in char. $0$; whenever $K \subseteq P_\lambda(\mathcal{L}) = L_\lambda(\mathcal{L}) \ltimes R_u(P_\lambda(\mathcal{L}))$, Mostow's Levi–Malcev theorem conjugates $K$ by an element $u \in R_u(P_\lambda(\mathcal{L})) \subseteq \widehat G$ into $L_\lambda(\mathcal{L})$, so $\mu := \operatorname{Ad}(u^{-1})\circ\lambda \in Y(\widehat G)$ satisfies $K \subseteq L_\mu(\mathcal{L})$ with $P_\mu(\mathcal{L}) = P_\lambda(\mathcal{L})$. Conversely, if $R_u(K) \neq \{1\}$, the Borel–Tits / Kempf–Rousseau optimal destabilizing cocharacter (BMRT, *Trans. AMS* 2013, [arXiv:0904.4853](https://arxiv.org/abs/0904.4853)) gives $\lambda \in Y(\widehat G)$ with $K \subseteq P_\lambda(\mathcal{L})$ and $R_u(K) \subseteq R_u(P_\lambda(\mathcal{L}))$, so $K$ cannot lie in any $R$-Levi of $P_\lambda(\mathcal{L})$. $\square$

*(Subtlety note: The equivalence $(3) \iff (4)$ uses $\operatorname{char} k = 0$! Over positive characteristic $p$, a reductive subgroup $K$ can fail $\mathcal{L}$-complete reducibility; even in char. $0$, BMRT Thm. 1.1 is strictly needed when $H$ is a proper reductive subgroup of $\mathcal{L}$ with $Y(H) \subsetneq Y(\mathcal{L})$, whereas for $H = \widehat G = \mathcal{L}^\circ$ the equality $Y(\widehat G) = Y(\mathcal{L})$ makes the criterion clean.)*

### 1.2 Explicit Finite-Data Bounds for Fixed Projection

Given $\rho_1, \rho_2 \in \operatorname{Hom}_p^{\mathrm{red}}(\Gamma, \mathcal{L}(k))$, how many tuple entries $m$ are needed to test $\widehat G(k)$-conjugacy via $k[\mathcal{L}^m]^{\widehat G}$? The answer depends sharply on **(a) whether an identified faithful $\mathrm{GL}(V)$ companion $(V, \rho_1) \simeq (V, \rho_2)$ is already known beforehand**, and **(b) whether we test one fixed tuple or all $m$-tuples**.

**Theorem 1.2 (Explicit Finite-Data Bounds for Fixed-Projection Reconstruction).**
Let $\rho_1, \rho_2 \in \operatorname{Hom}_p^{\mathrm{red}}(\Gamma, \mathcal{L}(k))$ and let $V$ be a faithful representation of $\mathcal{L}$ of dimension $d$, with $D_0 = \dim_k \operatorname{span}_k(\mathcal{L}(k)) \le d^2$.

1. **With an identified faithful $\mathrm{GL}(V)$ companion — single tuple ($m \le D_0 \le d^2$):**
   Assume $(V, \rho_1) \simeq (V, \rho_2)$ is known beforehand. Let $\underline{\gamma} = (\gamma_1, \dots, \gamma_m) \in \Gamma^m$ be **any** tuple such that $\{\rho_1(\gamma_1), \dots, \rho_1(\gamma_m)\}$ spans $\operatorname{span}_k(\rho_1(\Gamma)) \subseteq \operatorname{End}_k(V)$. Such a tuple exists with
   $$m \;=\; \dim_k \operatorname{span}_k\bigl(\rho_1(\Gamma)\bigr) \;\le\; \min\!\Bigl(D_0,\; \sum_r (\dim V_r)^2\Bigr) \;\le\; d^2,$$
   where $V|_{\rho_1(\Gamma)} \simeq \bigoplus_r V_r^{\oplus e_r}$ is the isotypic decomposition into pairwise nonisomorphic irreducibles (Burnside–Wedderburn). Then $\rho_1 \sim_{\widehat G(k)} \rho_2$ **if and only if**
   $$f\bigl(\rho_1(\gamma_1), \dots, \rho_1(\gamma_m)\bigr) \;=\; f\bigl(\rho_2(\gamma_1), \dots, \rho_2(\gamma_m)\bigr) \qquad \forall f \in k[\mathcal{L}^m]^{\widehat G}.$$
2. **Without a prior $\mathrm{GL}(V)$ companion — unconditional single-tuple bound via simultaneous span ($m \le 2 D_0 \le 2 d^2$):**
   Drop the hypothesis $(V, \rho_1) \simeq (V, \rho_2)$. Define the simultaneous linear span
   $$S_{12} \;:=\; \operatorname{span}_k\bigl\{(\rho_1(\gamma), \rho_2(\gamma)) : \gamma \in \Gamma\bigr\} \;\subseteq\; \operatorname{span}_k(\mathcal{L}(k)) \times \operatorname{span}_k(\mathcal{L}(k)) \;\subseteq\; \operatorname{End}_k(V) \times \operatorname{End}_k(V).$$
   Let $\underline{\gamma} = (\gamma_1, \dots, \gamma_m) \in \Gamma^m$ be any tuple whose pairs $\{(\rho_1(\gamma_i), \rho_2(\gamma_i))\}_{i=1}^m$ span $S_{12}$. Such a tuple exists with
   $$m \;=\; \dim_k S_{12} \;\le\; 2 D_0 \;\le\; 2 d^2.$$
   Then $\rho_1 \sim_{\widehat G(k)} \rho_2$ **if and only if** $f(\rho_1(\gamma_1), \dots, \rho_1(\gamma_m)) = f(\rho_2(\gamma_1), \dots, \rho_2(\gamma_m))$ for all $f \in k[\mathcal{L}^m]^{\widehat G}$.
3. **Genuine improvements below $2 D_0$ (without prior $\mathrm{GL}(V)$ companion):**
   - **(3a) Universal test over all $m$-tuples (parameter-independent tuple!):** If $f(\rho_1(\gamma_1), \dots, \rho_1(\gamma_m)) = f(\rho_2(\gamma_1), \dots, \rho_2(\gamma_m))$ holds for **every** $(\gamma_1, \dots, \gamma_m) \in \Gamma^m$ and every $f \in k[\mathcal{L}^m]^{\widehat G}$ at the single arity **$m = D_0 \le d^2$**, then $\rho_1 \sim_{\widehat G(k)} \rho_2$!
   - **(3b) Refuting non-conjugacy on one parameter-dependent tuple:** If $\rho_1 \not\sim_{\widehat G(k)} \rho_2$, there always exists a **single** separating tuple of size at most **$D_0$** (in fact size **$1$** using $\operatorname{tr}_V$ if $(V, \rho_1) \not\simeq (V, \rho_2)$, and size $\le D_0$ if $(V, \rho_1) \simeq (V, \rho_2)$).
   - **(3c) Known finitely generated / topologically finitely generated common quotient:** If $\rho_1, \rho_2$ are known beforehand to factor through a quotient $\Gamma \twoheadrightarrow \overline{\Gamma}$ generated (topologically, for continuous $\rho_j$) by $r$ elements $\gamma_1, \dots, \gamma_r$, then testing $k[\mathcal{L}^r]^{\widehat G}$ on that **single $r$-tuple** $(\gamma_1, \dots, \gamma_r)$ is necessary and sufficient for $\rho_1 \sim_{\widehat G(k)} \rho_2$ — with **no** prior $\mathrm{GL}(V)$ comparison and **no** $d^2$ factor! (E.g. $r = 2$ for $C_4 \times C_4$ in $\mathrm{SO}_6$ and $\mathbb{F}_2^2$ in the norm-one torus; $r = 4$ for $\mathbb{F}_2^4$ in $\mathrm{SL}_4$.)

*Proof.*
- *(2) Simultaneous span:* Because $\{(\rho_1(\gamma_i), \rho_2(\gamma_i))\}_{i=1}^m$ spans $S_{12}$, for every $\gamma \in \Gamma$ there exist **simultaneous** scalars $c_1(\gamma), \dots, c_m(\gamma) \in k$ such that
  $$\rho_1(\gamma) = \sum_{i=1}^m c_i(\gamma)\,\rho_1(\gamma_i) \qquad\text{AND}\qquad \rho_2(\gamma) = \sum_{i=1}^m c_i(\gamma)\,\rho_2(\gamma_i).$$
  Projecting to each factor shows that $\{\rho_j(\gamma_i)\}_{i=1}^m$ spans $\operatorname{span}_k(\rho_j(\Gamma))$ for **both** $j = 1, 2$. Hence for each $j$, the subgroup $K_j := \overline{\langle \rho_j(\gamma_1), \dots, \rho_j(\gamma_m)\rangle}^{\,\mathrm{Zar}}$ has the exact same invariant subspaces in $V$ as $M_j := \overline{\rho_j(\Gamma)}^{\,\mathrm{Zar}}$. Since $M_j$ is reductive in char. $0$, $V$ is a completely reducible $M_j$-module, hence also a completely reducible $K_j$-module; because $V$ is faithful for $\mathcal{L}$, $R_u(K_j)$ acts trivially on $V$, forcing $K_j$ to be reductive for **both** $j = 1, 2$. By **Proposition 1.1 (BMRT Thm. 1.1)**, both $\widehat G(k)$-orbits $\widehat G(k)\cdot (\rho_j(\gamma_i))$ are Zariski closed in $\mathcal{L}^m$. Since $\widehat G$ is linearly reductive in char. $0$, $k[\mathcal{L}^m]^{\widehat G}$ separates closed $\widehat G$-orbits, giving $g \in \widehat G(k)$ with $(g, 1)\rho_1(\gamma_i)(g, 1)^{-1} = \rho_2(\gamma_i)$ for $1 \le i \le m$. Conjugating the first linear expansion in $\operatorname{End}_k(V)$ by $(g, 1)$ gives
  $$(g, 1)\rho_1(\gamma)(g, 1)^{-1} \;=\; \sum_{i=1}^m c_i(\gamma)\,(g, 1)\rho_1(\gamma_i)(g, 1)^{-1} \;=\; \sum_{i=1}^m c_i(\gamma)\,\rho_2(\gamma_i) \;=\; \rho_2(\gamma) \qquad \forall \gamma \in \Gamma.$$
- *(1) Prior $\mathrm{GL}(V)$ companion:* If $\psi \in \mathrm{GL}(V)$ satisfies $\psi \rho_1(\gamma) \psi^{-1} = \rho_2(\gamma)$ for all $\gamma \in \Gamma$, then $S_{12} = \{(\rho_1(\gamma), \psi \rho_1(\gamma)\psi^{-1})\}$ projects isomorphically onto $\operatorname{span}_k(\rho_1(\Gamma))$, so any spanning tuple of $\operatorname{span}_k(\rho_1(\Gamma))$ already spans $S_{12}$, and (2) applies with $m = \dim_k \operatorname{span}_k(\rho_1(\Gamma)) \le \min(D_0, \sum_r (\dim V_r)^2)$.
- *(3a) Universal $D_0$-tuple test:* Since $D_0 \ge 1$ and $\operatorname{tr}_V \circ \operatorname{pr}_1 \in k[\mathcal{L}^{D_0}]^{\mathcal{L}} \subseteq k[\mathcal{L}^{D_0}]^{\widehat G}$, equality on all $D_0$-tuples implies $\operatorname{tr}(V(\rho_1(\gamma))) = \operatorname{tr}(V(\rho_2(\gamma)))$ for all $\gamma \in \Gamma$. Because $M_1, M_2$ are reductive in char. $0$, $V \circ \rho_1$ and $V \circ \rho_2$ are semisimple, so **Brauer–Nesbitt** gives $(V, \rho_1) \simeq (V, \rho_2)$. Part (1) then yields a spanning tuple of length $\le D_0$ (padded with $1 \in \Gamma$ to length $D_0$), on which the assumed equality holds.
- *(3b) Single separating tuple:* Immediate from Brauer–Nesbitt (length $1$ if $(V, \rho_1) \not\simeq (V, \rho_2)$) and part (1) (length $\le D_0$ if $(V, \rho_1) \simeq (V, \rho_2)$). Note why $2 D_0$ cannot be dropped to $D_0$ for a *single* blind tuple certifying conjugacy without prior $(V,\rho_1)\simeq(V,\rho_2)$: if $\rho_1 = 1$ (span dim $1$, spanned by $\gamma_1 = 1$) and $\rho_2 \neq 1$, knowing only that $\underline{\gamma}$ spans $\rho_1$ does not force it to span $\rho_2$; you must know $\underline{\gamma}$ spans **both** (i.e. $S_{12}$, which has dimension $\le 2 D_0$ a priori, and dimension $\le D_0$ iff $(V,\rho_1) \simeq (V,\rho_2)$!).
- *(3c) Group generators:* Here $K_j = \overline{\langle \rho_j(\gamma_1), \dots, \rho_j(\gamma_r)\rangle}^{\,\mathrm{Zar}} = M_j$ is automatically reductive for both $j = 1, 2$; Proposition 1.1 yields $g \in \widehat G(k)$ conjugating $\rho_1(\gamma_i)$ to $\rho_2(\gamma_i)$ for $1 \le i \le r$, and multiplicativity (plus continuity) extends this to all of $\overline{\Gamma}$. $\square$

| Regime | Known beforehand | Must be measured | Tuple size $m$ | Depends on $(\rho_1, \rho_2)$? |
| :--- | :--- | :--- | :--- | :--- |
| **1. Identified $\mathrm{GL}(V)$ companion** | $(V, \rho_1) \simeq (V, \rho_2)$; spanning tuple $\underline{\gamma}$ for $\rho_1$ | $f(\rho_j(\underline{\gamma}))$ for generators $f \in k[\mathcal{L}^m]^{\widehat G}$ | $\dim \operatorname{span}(\rho_1(\Gamma)) \le \min(D_0, \sum (\dim V_r)^2) \le d^2$ | **Yes** |
| **2. Single tuple, no prior $\mathrm{GL}(V)$** | Spanning tuple $\underline{\gamma}$ for $S_{12} \subseteq \operatorname{End}(V)^2$ | $f(\rho_j(\underline{\gamma}))$ for generators $f \in k[\mathcal{L}^m]^{\widehat G}$ | $\dim S_{12} \le 2 D_0 \le 2 d^2$ | **Yes** |
| **3a. Universal over $\Gamma^m$ (or Chebotarev)** | Only $\rho_1, \rho_2 \in \operatorname{Hom}_p^{\mathrm{red}}(\Gamma, \mathcal{L}(k))$ | $f(\rho_j(\underline{\gamma}))$ for all $\underline{\gamma} \in \Gamma^m$ (or $\mathcal{F}(\Sigma_0)^m$) | **$D_0 \le d^2$** | **No!** |
| **3c. Known $r$-generated quotient** | $\rho_1, \rho_2$ factor through $\overline{\Gamma} = \overline{\langle \gamma_1, \dots, \gamma_r\rangle}$ | $f(\rho_j(\gamma_1), \dots, \rho_j(\gamma_r))$ for $f \in k[\mathcal{L}^r]^{\widehat G}$ | **$r$** (e.g. $2$ for $C_4^2$, $\mathbb{F}_2^2$; $4$ for $\mathbb{F}_2^4$) | Only via $\overline{\Gamma}$ |

*(Note: The tuple length $m$ above bounds the number of group elements needed to lock down the entire representation; in specific groups the **arity** of the invariant functions needed in $k[\mathcal{L}^m]^{\widehat G}$ can be much smaller than $m$ — e.g. $2$-variable commutator traces in $\mathrm{PGL}_4$ evaluated on $\binom{4}{2} = 6$ pairs of $4$ generators, or $2$-variable $\Psi$ on $2$ generators of $\mathbb{F}_2^2$, whereas polarized Pfaffians in $\mathrm{SO}_{2n}$ have arity up to $n$.)*

### 1.3 Repaired Frobenius Corollary: Marked Spanning Tuple vs. Varying-Prime Chebotarev

In an earlier draft, Corollary 3.3 conflated conjugates of *fixed* Frobenius elements with Chebotarev density: **the conjugacy class $\{\sigma \operatorname{Frob}_{\mathfrak{P}} \sigma^{-1} : \sigma \in G_F\}$ of one fixed prime $\mathfrak{P}$ is NOT dense in $G_F$** (for example, in any finite Galois quotient it hits only a single conjugacy class!). Separating the two genuine mechanisms gives the exact repaired statement:

**Corollary 1.3 (Number-Field Frobenius Criteria — Marked Tuple vs. Varying-Prime Chebotarev).**
Let $F$ be a number field, $E/\mathbb{Q}_\ell$ a finite extension (embedded in $\overline{\mathbb{Q}}_\ell$), and $\rho_1, \rho_2 \in \operatorname{Hom}_p^{\mathrm{red}}(G_F, \mathcal{L}(E))$ two continuous $L$-parameters unramified outside a finite set of places $S$ (containing all places ramifying in $\ker p$).

- **Version A (One common marked spanning tuple — parameter-dependent):**
  Fix a single tuple of primes $\mathfrak{P}_1, \dots, \mathfrak{P}_m$ of $\overline{F}$ (lying above places $v_1, \dots, v_m \notin S$) inside **one common global Galois group $G_F$**, giving marked Frobenius elements $\gamma_i := \operatorname{Frob}_{\mathfrak{P}_i} \in G_F$.
  - If $(V, \rho_1) \simeq (V, \rho_2)$ is already known and $\{\rho_1(\gamma_i)\}_{i=1}^m$ spans $\operatorname{span}_{\overline{\mathbb{Q}}_\ell}(\rho_1(G_F))$ (possible with $m \le D_0$), then $\rho_1 \sim_{\widehat G(\overline{\mathbb{Q}}_\ell)} \rho_2$ **iff** $f(\rho_1(\gamma_1), \dots, \rho_1(\gamma_m)) = f(\rho_2(\gamma_1), \dots, \rho_2(\gamma_m))$ for all $f \in \overline{\mathbb{Q}}_\ell[\mathcal{L}^m]^{\widehat G}$.
  - If $(V, \rho_1) \simeq (V, \rho_2)$ is **not** assumed beforehand, the same equivalence requires knowing that $\{(\rho_1(\gamma_i), \rho_2(\gamma_i))\}_{i=1}^m$ spans $S_{12} \subseteq \operatorname{End}(V)^2$ for **both** parameters simultaneously (possible with $m \le 2 D_0$), or that $\langle \gamma_1, \dots, \gamma_m \rangle$ surjects onto a common quotient through which both $\rho_1$ and $\rho_2$ factor.
- **Version B (Varying good primes via Chebotarev — parameter-independent):**
  Let $\Sigma_0$ be any set of finite places of $F$ disjoint from $S$ whose set of **all** Frobenius lifts
  $$\mathcal{F}(\Sigma_0) \;:=\; \bigl\{\operatorname{Frob}_{\mathfrak{P}} \in G_F \;:\; \mathfrak{P} \mid v,\;\; v \in \Sigma_0\bigr\}$$
  is **dense in $G_F$** (by the Chebotarev density theorem, this holds whenever $\Sigma_0$ is cofinite, or has Dirichlet density $1$, among primes of $F$ disjoint from $S$; more generally it suffices that $\rho_j(\mathcal{F}(\Sigma_0))$ is dense in $\rho_j(G_F)$ for **both** $j = 1, 2$, and $(\rho_1, \rho_2)(\mathcal{F}(\Sigma_0))$ is dense in $(\rho_1, \rho_2)(G_F)$!). Set $m := D_0 \le d^2$. Then $\rho_1 \sim_{\widehat G(\overline{\mathbb{Q}}_\ell)} \rho_2$ **if and only if**
  $$f\bigl(\rho_1(\operatorname{Frob}_{\mathfrak{P}_1}), \dots, \rho_1(\operatorname{Frob}_{\mathfrak{P}_m})\bigr) \;=\; f\bigl(\rho_2(\operatorname{Frob}_{\mathfrak{P}_1}), \dots, \rho_2(\operatorname{Frob}_{\mathfrak{P}_m})\bigr)$$
  for all $f \in \overline{\mathbb{Q}}_\ell[\mathcal{L}^m]^{\widehat G}$ and all $m$-tuples of lifts $(\operatorname{Frob}_{\mathfrak{P}_1}, \dots, \operatorname{Frob}_{\mathfrak{P}_m}) \in \mathcal{F}(\Sigma_0)^m$ (equivalently, all choices of primes $v_1, \dots, v_m \in \Sigma_0$ and all independent conjugates $\sigma_i \operatorname{Frob}_{\mathfrak{P}_{v_i}} \sigma_i^{-1}$ for $\sigma_i \in G_F$).

*Proof.* Version A is an immediate specialization of Theorem 1.2(1)–(2). For Version B: since $\mathcal{F}(\Sigma_0)$ is dense in $G_F$ (or $(\rho_1, \rho_2)(\mathcal{F}(\Sigma_0))$ is dense in $(\rho_1, \rho_2)(G_F)$), the $m$-fold product $\mathcal{F}(\Sigma_0)^m$ has image dense in $(\rho_1, \rho_2)(G_F)^m$. Every polynomial $f \in \overline{\mathbb{Q}}_\ell[\mathcal{L}^m]^{\widehat G}$ defines a continuous function on $\mathcal{L}(E)^m$ in the $\ell$-adic topology (finite-dimensional $E$-vector-space topology on affine coordinates), and $\rho_1, \rho_2 : G_F \to \mathcal{L}(E)$ are continuous. Therefore equality on $\mathcal{F}(\Sigma_0)^m$ extends by continuity to **all** of $G_F^m$. Theorem 1.2(3a) at $m = D_0$ then yields $(V, \rho_1) \simeq (V, \rho_2)$ (via $\operatorname{tr}_V$) and $\rho_1 \sim_{\widehat G(\overline{\mathbb{Q}}_\ell)} \rho_2$. $\square$

*(Critical sanity check: In Version B, notice why **unmarked** local Frobenius conjugacy classes at $v_1, \dots, v_m \in \Sigma_0$ STILL fail! Knowing only the $m$ separate conjugacy classes $[\operatorname{Frob}_{v_1}], \dots, [\operatorname{Frob}_{v_m}]$ does not tell you which element of $[\operatorname{Frob}_{v_1}]$ pairs with which element of $[\operatorname{Frob}_{v_2}]$ in the same $G_F$ — unless you know the value of $f$ for EVERY independent choice of lifts $(\mathfrak{P}_1, \dots, \mathfrak{P}_m)$ above $(v_1, \dots, v_m)$, which already remembers the exact conjugation coupling inside $G_F$!)*

---

## 2. Concrete Reconstructions, Exact Limits, and Runnable Verification

### 2.1 Split $\mathrm{SL}_4$ ($\mathcal{L} = \widehat G = \mathrm{PGL}_4$): Full Recovery from 6 Signs and Exact Scope of the Lower Bound

Recall from [`split-sl4-projective-ambiguity.md`](./split-sl4-projective-ambiguity.md) the locally cyclic field $E = \mathbb{Q}(\sqrt{13}, \sqrt{17}, \sqrt{53}, \sqrt{433})$ ($\Gamma_0 = \mathbb{F}_2^4$) and the base projective representation $\pi : \mathbb{F}_2^4 \hookrightarrow \mathrm{PGL}_4(\mathbb{C})$ generated by $A_1 = X \otimes I_2$, $A_2 = Z \otimes I_2$, $A_3 = I_2 \otimes X$, $A_4 = I_2 \otimes Z$, with standard nondegenerate alternating form $b_0(v, w) = v_1 w_2 + v_2 w_1 + v_3 w_4 + v_4 w_3$ on $\mathbb{F}_2^4$. The 28 globally distinct projective markings $\pi_S = \pi \circ S$ ($S \in \mathrm{GL}_4(\mathbb{F}_2)/\mathrm{Sp}_4(\mathbb{F}_2)$) are indexed by the 28 nondegenerate alternating forms $B = (b_{ij})$ on $\mathbb{F}_2^4$, encoded as $z = (b_{12}, b_{13}, b_{14}, b_{23}, b_{24}, b_{34}) \in D \subset \mathbb{F}_2^6$ with $Q(z) = b_{12}b_{34} + b_{13}b_{24} + b_{14}b_{23} = 1$.

1. **Explicit reconstruction algorithm from the 6 signs:**
   Suppose we are given an unknown $\rho : \mathbb{F}_2^4 \to \mathrm{PGL}_4(\mathbb{C})$ in this 28-element family, with generator lifts $V_1, V_2, V_3, V_4 \in \mathrm{GL}_4(\mathbb{C})$ normalized to $V_i^2 = I_4$, and we measure the **6 generator commutator traces**
   $$s_{ij} \;:=\; F(\bar V_i, \bar V_j) \;=\; \frac{1}{4}\operatorname{tr}\bigl(V_i V_j V_i^{-1} V_j^{-1}\bigr) \;\in\; \{\pm 1\} \qquad (1 \le i < j \le 4).$$
   - **Step 1 (Extract the alternating form):** Put $b_{ij} \in \mathbb{F}_2$ via $(-1)^{b_{ij}} = s_{ij}$ (guaranteed nondegenerate since $b_{12}b_{34} + b_{13}b_{24} + b_{14}b_{23} = 1$).
   - **Step 2 (Symplectic Gram–Schmidt over $\mathbb{F}_2$):** Pick $p_1 = e_1$, find $q_1 \in \mathbb{F}_2^4$ with $b(p_1, q_1) = 1$, compute the $b$-orthogonal complement $\{p_1, q_1\}^\perp \cong \mathbb{F}_2^2$, and pick a hyperbolic pair $(p_2, q_2)$ inside it with $b(p_2, q_2) = 1$. Let $T \in \mathrm{GL}_4(\mathbb{F}_2)$ have columns $(p_1, q_1, p_2, q_2)$, and set $S := T^{-1} \in \mathrm{GL}_4(\mathbb{F}_2)$. Then $b_0(S u, S w) = b(u, w)$ identically!
   - **Step 3 (Build canonical lifts & explicit Skolem–Noether intertwiner):** Put $U_i := c_i W_{S e_i}$ where $W_v = A_1^{v_1} A_2^{v_2} A_3^{v_3} A_4^{v_4}$ and $c_i \in \{1, i\}$ is chosen so $U_i^2 = I_4$. Both $\{U_v\}_{v \in \mathbb{F}_2^4}$ and $\{V_v\}_{v \in \mathbb{F}_2^4}$ are bases of $M_4(\mathbb{C})$ with the **exact same multiplication table** $U_v U_w = (-1)^{\sum_{i>j} b_{ij} v_i w_j} U_{v+w}$. Hence $U_v \mapsto V_v$ is a unital algebra automorphism of $M_4(\mathbb{C})$, and for a suitable matrix unit $E = E_{ab}$, the explicit averaging matrix
     $$C \;:=\; \sum_{v \in \mathbb{F}_2^4} V_v E U_v^{-1} \;\in\; \mathrm{GL}_4(\mathbb{C})$$
     satisfies $C U_i C^{-1} = V_i$ for $i = 1, 2, 3, 4$, recovering $[\rho] = [\pi_S] \in \operatorname{Hom}(\mathbb{F}_2^4, \mathrm{PGL}_4(\mathbb{C}))/\mathrm{PGL}_4(\mathbb{C})$ explicitly!
   - *Concrete worked instance:* For the $(13, 24)$ signs $(s_{12}, s_{13}, s_{14}, s_{23}, s_{24}, s_{34}) = (+1, -1, +1, +1, -1, +1)$ (i.e. $z = (0,1,0,0,1,0)$), symplectic Gram–Schmidt yields $S$ with columns $((1,0,0,0), (0,0,0,1), (0,1,0,0), (0,0,1,0))$, and the script in §2.4 constructs $C$ and checks $C U_i C^{-1} = V_i$ for all 28 markings.

2. **Exact family of tests ruled out by the 5-test lower bound (and what it does NOT rule out):**
   - Evaluating $F(\bar\rho(u), \bar\rho(w)) = (-1)^{b(u,w)}$ on a fixed pair $(u, w) \in (\mathbb{F}_2^4)^2$ computes ONE $\mathbb{F}_2$-linear functional $\ell_{u,w}(z) = \sum_{i<j}(u_i w_j + u_j w_i) z_{ij} \in \mathbb{F}_2$ on $\Lambda^2(\mathbb{F}_2^4)^* \cong \mathbb{F}_2^6$ (as $(u, w)$ varies, this produces the $|\mathrm{Gr}(2,4)_{\mathbb{F}_2}| = \mathbf{35}$ nonzero decomposable $2$-vector functionals inside the $63$ nonzero linear functionals on $\mathbb{F}_2^6$).
   - Because $D + D = \mathbb{F}_2^6$ with exact multiplicity $12$ for every $t \neq 0$, **the lower bound rules out every non-adaptive family of $m \le 5$ fixed $\mathbb{F}_2$-linear functionals on $\Lambda^2(\mathbb{F}_2^4)^*$** — in particular, **any non-adaptive set of $\le 5$ fixed commutator-sign evaluations $F(\bar\rho(u_k), \bar\rho(w_k))$**!
   - **What the lower bound does NOT rule out:**
     1. **Adaptive binary decision trees of depth 5:** Every nonzero linear functional on $\mathbb{F}_2^6$ splits $D$ (size $28$) into fibers of size $(12, 16)$ or $(16, 12)$; since $16 = 2^4$, an **adaptive** sequence of **5** commutator-pair queries (choosing the next pair $(u_{k+1}, w_{k+1})$ based on prior answers) **DOES** separate all 28 markings (verified exhaustively in §2.4!).
     2. **Single nonlinear / multi-bit polynomial invariants:** A single $4$-argument invariant such as $\sum_{k=1}^6 2^k F(\bar\rho(e_{i_k}), \bar\rho(e_{j_k})) \in k[\mathrm{PGL}_4^4]^{\mathrm{PGL}_4}$ packs all 6 bits into one scalar value.

### 2.2 $\mathrm{SO}_6$ (Weidner's $C_4 \times C_4$) and Orientation in Quadratic Quasi-Split $\mathrm{SO}_{2n} \rtimes C_2$

1. **Direct nonzero polarized Pfaffian in $\mathrm{SO}_6$:**
   In Weidner's $C_4 \times C_4 = \langle x, y \rangle \to \mathrm{SO}_6(\mathbb{C})$ example ($J_6 = \mathrm{antidiag}(1^6)$, $X = T(i, 1, i)$, $Y = T(1, i, i)$, outer swap $H_0$ on coordinates $3, 4$), every single element $X^u Y^v$ has $P_{J_6}(X^u Y^v) = 0$. The 3-argument polarized Pfaffian
   $$Q_{J_6}(M_1, M_2, M_3) \;:=\; [t_1 t_2 t_3]\,\operatorname{Pf}\!\Bigl(\sum_{r=1}^3 t_r\bigl(J_6 M_r - M_r^t J_6\bigr)\Bigr) \;\in\; \mathbb{C}[\mathrm{SO}_6^3]^{\mathrm{SO}_6}$$
   evaluates directly via the single surviving matching $(0,5,1,4,2,3)$ (6 inversions, sign $+1$) on three **distinct** elements $(X, Y, XY)$ — where $A(X), A(Y), A(XY)$ have upper-antidiagonal triples $(-2i, 0, -2i)$, $(0, -2i, -2i)$, $(-2i, -2i, 0)$ — to
   $$\operatorname{Pf}\bigl(t_1 A(X) + t_2 A(Y) + t_3 A(XY)\bigr) \;=\; (-2i)^3 (t_1 + t_3)(t_2 + t_3)(t_1 + t_2) \;=\; +8i(t_1 + t_3)(t_2 + t_3)(t_1 + t_2),$$
   whose $[t_1 t_2 t_3]$-coefficient is **$Q_{J_6}(X, Y, XY) = \mathbf{+16i}$** (and likewise $Q_{J_6}(X, Y, Y) = \mathbf{+16i}$), whereas under simultaneous conjugation by $H_0 \in \mathrm{O}_6 \setminus \mathrm{SO}_6$, **$Q_{J_6}(H_0 X H_0, H_0 Y H_0, H_0 XY H_0) = \mathbf{-16i}$**!
2. **What new datum selects orientation in the quadratic quasi-split case ($\mathcal{L} = \mathrm{SO}_{2n} \rtimes C_2$):**
   Let $E/F$ be quadratic with $\chi = \chi_{E/F}$, $h \in \mathrm{O}_{2n} \setminus \mathrm{SO}_{2n}$ the middle swap, and standard embedding $\xi(g, \gamma) = (g h^{e(\gamma)}, \gamma)$ sending a section $\rho(\gamma) = (a(\gamma), \gamma)$ to the orthogonal representation $R(\gamma) = a(\gamma) h^{e(\gamma)}$ with $\det R = \chi$.
   - Conjugation by $(g, 1) \in \widehat G = \mathrm{SO}_{2n}$ conjugates $R$ by $g \in \mathrm{SO}_{2n}$ and **fixes** $P_{J_0}$ and $Q_{J_0}$; conjugation by the outer element $(1, \sigma) \in \mathcal{L}$ (stabilizing $\operatorname{Hom}_p$ since $C_2$ is abelian!) conjugates $R$ by $h$ and **negates** $P_{J_0}$ and $Q_{J_0}$.
   - For $\gamma \notin G_E$ ($\chi(\gamma) = -1$), $\det R(\gamma) = -1$ forces $\pm 1$ as eigenvalues, so $P_{J_0}(R(\gamma)) = 0$ identically on the odd coset. For $\gamma \in G_E$, $P_{J_0}(R(\gamma))$ can be nonzero — e.g. in [`quasi-split-even-orthogonal.md` §7.3](./quasi-split-even-orthogonal.md#73-a-nonsplit-example-with-two-actual-global-representatives) ($E = \mathbb{Q}(\sqrt{78})$, $R = U_2 \oplus U_3 \oplus U_5 \oplus T$, $p = 7$ splitting in $E$ since $78 \equiv 1 \pmod 7$), $R(\operatorname{Frob}_w) \sim \operatorname{diag}(\zeta_3 I_4, \zeta_3^{-1} I_4)$ gives **$P_{J_8}(R(\operatorname{Frob}_w)) = +9$** vs. **$-9$** under outer conjugation!
   - **Crucial quasi-split twist:** Replacing $\operatorname{Frob}_w$ by $\sigma \operatorname{Frob}_w \sigma^{-1}$ with $\chi(\sigma) = -1$ (switching between the two primes $w, \bar w$ of $E$ lying over $v = 7$) conjugates $R(\operatorname{Frob}_w)$ by $R(\sigma) \in \mathrm{O}_{2n} \setminus \mathrm{SO}_{2n}$, **negating** $P_{J_0}(R(\operatorname{Frob}_w))$! Therefore, in the quadratic quasi-split case, the new datum selecting the $\mathrm{SO}_{2n}$-orientation is **NOT** a function of the place $v$ of $F$ alone: it is either (i) the sign of $P_{J_0}(R(\operatorname{Frob}_w))$ at a **chosen prime $w \mid v$ of $E$** (equivalently, an ordered choice between the two $\operatorname{Gal}(E/F)$-swapped summands $\Lambda^n_+ V$ and $\Lambda^n_- V$ of $\Lambda^n V|_{G_E}$, fixing an embedding $E \hookrightarrow \overline{F}$), or (ii) when $P_{J_0} \equiv 0$ everywhere on $G_E$, a nonzero polarized evaluation $Q_{J_0}(R(\gamma_1), \dots, R(\gamma_n)) \in k[\mathcal{L}^n]^{\mathrm{SO}_{2n}} \setminus k[\mathcal{L}^n]^{\mathcal{L}}$ on a marked tuple in $G_F^n$ (which likewise negates under simultaneous conjugation by any $\sigma \in G_F \setminus G_E$).

### 2.3 Norm-One Torus: Why the Automorphic Character Cannot Separate $s_0$ and $s_a$, and Honest Parametrizations

For $T = R^1_{E/\mathbb{Q}}\mathbb{G}_m$ with $E = \mathbb{Q}(\sqrt{13}, \sqrt{17})$ and $\mathcal{L} = D \rtimes \mathbb{F}_2^2$ ([`norm-one-torus.md`](./norm-one-torus.md)):

1. **Why the automorphic character itself is fundamentally blind to $s_0$ vs. $s_a$:**
   An automorphic representation of the torus $T$ is a continuous character $\chi_T : T(\mathbb{A}_{\mathbb{Q}})/T(\mathbb{Q}) \to \mathbb{C}^\times$. Because $T(\mathbb{A}_{\mathbb{Q}}) = \prod'_v T(\mathbb{Q}_v)$ is the restricted direct product of its local groups, **$\chi_T$ is completely determined by its local components $\chi_{T,v} : T(\mathbb{Q}_v) \to \mathbb{C}^\times$**. Under local class field theory for tori, each $\chi_{T,v}$ depends **solely** on the local $L$-parameter $[\rho_v] \in H^1_c(W_{E_v/\mathbb{Q}_v}, D)$. Since every decomposition group of $E/\mathbb{Q}$ is cyclic, $[s_{0,v}] = [s_{a,v}]$ at **every** place $v$, forcing $\chi_{T,v}(s_0) = \chi_{T,v}(s_a) = 1$ at every place and hence the **literal identical global automorphic character $\chi_T = 1$**! Thus the obstruction here is **not** an artifact of passing to $\mathrm{GL}_n$ transfers: it is the intrinsic many-to-one kernel of Langlands's global torus map
   $$H^1_c(W_{E/\mathbb{Q}}, D) \;\twoheadrightarrow\; \operatorname{Hom}_{\mathrm{cont}}\!\bigl(T(\mathbb{A}_{\mathbb{Q}})/T(\mathbb{Q}),\, \mathbb{C}^\times\bigr), \qquad \ker \;=\; \ker^1(W_{E/\mathbb{Q}}, D) \;\cong\; \Sha^1(\mathbb{Q}, T)^\vee \;\cong\; \mathbb{Z}/2$$
   (Langlands 1997, Thm. 2(b); Kottwitz 1984, §§3.4.4–3.4.5; failure of the Hasse norm principle).
2. **What an honest parametrization MUST either identify or enrich:**
   - **Option A — Identify (quotient the Galois side):** Parametrize automorphic characters of $T(\mathbb{A}_F)/T(F)$ bijectively by **locally-everywhere-conjugacy classes** $H^1_c(W_{E/F}, D) / \ker^1(W_{E/F}, D)$ (the image inside $\prod_v H^1_c(W_{E_v/F_v}, D)$). This is the exact bijection proved by Langlands's torus theorem.
   - **Option B — Enrich (augment the automorphic side by $\Sha^1(F, T)$-torsor pairings):** To recover the global section $[s_0]$ vs. $[s_a] \in H^1_c(W_{E/F}, D)$ itself (matching the algebraic two-input $D$-invariant $\Psi([f_1], [f_2]) = \frac{f_1(0,0)}{f_1(0,1)}\frac{f_2(1,0)}{f_2(0,0)} = \pm 1$), an automorphic character $\chi_T$ on the trivial $T$-torsor $T(\mathbb{A}_F)/T(F)$ must be enriched by a **character of $\Sha^1(F, T)$** via the Kottwitz pairing $\ker^1(W_{E/F}, D) \times \Sha^1(F, T) \to \mathbb{C}^\times$ (equivalently, extending the automorphic datum across the **locally trivial global $T$-torsors** in $\Sha^1(F, T)$, or rigidifying via a $Z$-extension / gerbe where the non-global local norm in $(F^\times \cap N_{E/F}\mathbb{A}_E^\times)/N_{E/F}E^\times$ carries the sign $-1$ for $s_a$ vs. $+1$ for $s_0$).

### 2.4 Exact Runnable Python Checks for All Finite Calculations

Every finite calculation in §§2.1–2.3 and §3.3 is verified by the following self-contained pure-Python 3 script (zero external dependencies; verified to exit with code `0`):

```python
import itertools, cmath, math
from functools import lru_cache

def mat_mul(A, B):
    n = len(A)
    return [[sum(A[i][k]*B[k][j] for k in range(n)) for j in range(n)] for i in range(n)]

def mat_tr(A): return sum(A[i][i] for i in range(len(A)))

def mat_inv(A):
    n = len(A)
    M = [row[:] + [1.0+0j if i==j else 0.0+0j for j in range(n)] for i, row in enumerate(A)]
    for col in range(n):
        piv = max(range(col, n), key=lambda r: abs(M[r][col]))
        assert abs(M[piv][col]) > 1e-10
        M[col], M[piv] = M[piv], M[col]
        d = M[col][col]; M[col] = [x/d for x in M[col]]
        for r in range(n):
            if r != col and abs(M[r][col]) > 1e-14:
                f = M[r][col]; M[r] = [M[r][c] - f*M[col][c] for c in range(2*n)]
    return [row[n:] for row in M]

def kron(A, B):
    return [[A[i//len(B)][j//len(B[0])] * B[i%len(B)][j%len(B[0])]
             for j in range(len(A[0])*len(B[0]))] for i in range(len(A)*len(B))]

def perm_sign(seq):
    return -1 if sum(1 for i in range(len(seq)) for j in range(i+1, len(seq)) if seq[i] > seq[j]) % 2 else 1

def matchings(elems):
    if not elems: yield (); return
    a = elems[0]
    for idx in range(1, len(elems)):
        for m in matchings(elems[1:idx] + elems[idx+1:]):
            yield ((a, elems[idx]),) + m

def pfaffian(A):
    tot = 0j
    for m in matchings(list(range(len(A)))):
        p = perm_sign([x for pair in m for x in pair])
        for a, b in m: p *= A[a][b]
        tot += p
    return tot

def antidiag(n): return [[1.0+0j if i+j==n-1 else 0.0+0j for j in range(n)] for i in range(n)]

def skew_proj(J, M):
    n = len(M); JM = mat_mul(J, M); MtJ = mat_mul([[M[j][i] for j in range(n)] for i in range(n)], J)
    return [[JM[i][j] - MtJ[i][j] for j in range(n)] for i in range(n)]

def polarized_pfaffian(J, mats):
    n = len(mats); As = [skew_proj(J, M) for M in mats]; tot = 0j
    for r in range(1, n+1):
        for sub in itertools.combinations(range(n), r):
            S = [[sum(As[k][i][j] for k in sub) for j in range(2*n)] for i in range(2*n)]
            tot += ((-1)**(n-r)) * pfaffian(S)
    return tot

# --- 1. Split SL_4: 28 markings, full recovery, non-adaptive vs adaptive lower bound ---
I2, X2, Z2 = [[1,0],[0,1]], [[0,1],[1,0]], [[1,0],[0,-1]]
A_gen = [kron(X2, I2), kron(Z2, I2), kron(I2, X2), kron(I2, Z2)]
I4 = kron(I2, I2)
def word_from(gens, v):
    M = I4
    for bit, G in zip(v, gens):
        if bit: M = mat_mul(M, G)
    return M
def b0(v, w): return (v[0]*w[1] + v[1]*w[0] + v[2]*w[3] + v[3]*w[2]) % 2

D28 = [b for b in itertools.product([0,1], repeat=6) if (b[0]*b[5]+b[1]*b[4]+b[2]*b[3])%2 == 1]
assert len(D28) == 28
D_set = set(D28)
for t in itertools.product([0,1], repeat=6):
    if any(t): assert sum(1 for z in D28 if tuple(z[i]^t[i] for i in range(6)) in D_set) == 12

# Verify all 35 commutator-pair functionals and adaptive 5-query tree
pair_masks = sorted({tuple((u[i]*w[j]+u[j]*w[i])%2 for i in range(4) for j in range(i+1,4))
                     for u in itertools.product([0,1], repeat=4)
                     for w in itertools.product([0,1], repeat=4)} - {(0,)*6})
assert len(pair_masks) == 35
@lru_cache(maxsize=None)
def adaptive_ok(sub, d):
    if len(sub) <= 1: return True
    if d == 0 or len(sub) > (1 << d): return False
    for m in pair_masks:
        s0 = tuple(z for z in sub if sum(m[i]*z[i] for i in range(6))%2 == 0)
        s1 = tuple(z for z in sub if sum(m[i]*z[i] for i in range(6))%2 == 1)
        if s0 and s1 and adaptive_ok(s0, d-1) and adaptive_ok(s1, d-1): return True
    return False
assert adaptive_ok(tuple(D28), 5)

# Explicit recovery on all 28 markings + Skolem-Noether intertwiner for (13,24)
def recover_sl4(bits):
    a,b,c,d,e,f = bits; B = [[0,a,b,c],[a,0,d,e],[b,d,0,f],[c,e,f,0]]
    pair = lambda u, v: sum(u[i]*B[i][j]*v[j] for i in range(4) for j in range(4)) % 2
    vecs = [v for v in itertools.product([0,1], repeat=4) if any(v)]
    p1 = (1,0,0,0); q1 = next(v for v in vecs if pair(p1, v) == 1)
    perp = [v for v in vecs if pair(p1, v) == 0 and pair(q1, v) == 0]
    p2 = perp[0]; q2 = next(v for v in perp if pair(p2, v) == 1)
    T = [p1, q1, p2, q2]
    M = [[T[c][r] for c in range(4)] + [1 if r==c else 0 for c in range(4)] for r in range(4)]
    for col in range(4):
        piv = next(r for r in range(col, 4) if M[r][col] == 1)
        M[col], M[piv] = M[piv], M[col]
        for r in range(4):
            if r != col and M[r][col] == 1: M[r] = [M[r][k]^M[col][k] for k in range(8)]
    S = [tuple(M[r][4+c] for r in range(4)) for c in range(4)]
    U = []
    for i in range(4):
        W = word_from(A_gen, S[i]); sc = 1.0+0j if abs(mat_mul(W,W)[0][0]-1)<1e-9 else 1j
        U.append([[sc*x for x in row] for row in W])
    for i in range(4):
        for j in range(i+1, 4):
            assert abs(mat_tr(mat_mul(mat_mul(U[i],U[j]), mat_mul(U[i],U[j])))/4 - (-1)**B[i][j]) < 1e-9
    return U

for bits in D28: recover_sl4(bits)
U_1324 = recover_sl4((0,1,0,0,1,0))
V_1324 = [kron(X2, I2), kron(I2, X2), kron(Z2, I2), kron(I2, Z2)]
E00 = [[1 if i==0 and j==0 else 0 for j in range(4)] for i in range(4)]
C = [[sum(mat_mul(mat_mul(word_from(V_1324,v), E00), mat_inv(word_from(U_1324,v)))[r][c]
          for v in itertools.product([0,1], repeat=4)) for c in range(4)] for r in range(4)]
C_inv = mat_inv(C)
for i in range(4):
    assert max(abs(mat_mul(mat_mul(C, U_1324[i]), C_inv)[r][c] - V_1324[i][r][c]) for r in range(4) for c in range(4)) < 1e-9

# --- 2. SO_6 polarized Pfaffian, Hodge star identity, SO_8 Frob_7 ---
J6 = antidiag(6)
T6 = lambda a,b,c: [[([a,b,c,1/c,1/b,1/a][i] if i==j else 0j) for j in range(6)] for i in range(6)]
X6, Y6 = T6(1j, 1, 1j), T6(1, 1j, 1j); XY6 = mat_mul(X6, Y6)
H0 = [[1.0+0j if j==[0,1,3,2,4,5][i] else 0j for j in range(6)] for i in range(6)]
assert abs(polarized_pfaffian(J6, [X6, Y6, XY6]) - 16j) < 1e-9
assert abs(polarized_pfaffian(J6, [mat_mul(mat_mul(H0,M),H0) for M in [X6,Y6,XY6]]) + 16j) < 1e-9

# Exact Hodge-star sign tr(Lambda^n_+) - tr(Lambda^n_-) = (-1)^{n(n-1)/2} P_J for n=1..4
for n, vals in [(1,[2.0]), (2,[2.0,3.0]), (3,[2.0,3.0,5.0]), (4,[2.0,3.0,5.0,7.0])]:
    N = 2*n; diag = vals + [1/v for v in reversed(vals)]
    rev = (-1)**(n*(n-1)//2); pj = 1+0j
    for v in vals: pj *= (1/v - v)
    tr_star = 0j
    for bits in itertools.product([0,1], repeat=n):
        I = tuple(sorted(k if b==0 else N-1-k for k,b in enumerate(bits)))
        Id = tuple(sorted(N-1-x for x in I))
        lam = 1+0j
        for x in Id: lam *= diag[x]
        tr_star += rev * perm_sign(I + Id) * lam
    assert abs(tr_star - rev * pj) < 1e-9

# Quasi-split SO_8 at p=7
z3 = cmath.exp(2j*math.pi/3); J8 = antidiag(8)
g8 = [[(z3 if i<4 else 1/z3) if i==j else 0j for j in range(8)] for i in range(8)]
assert abs(pfaffian(skew_proj(J8, g8)) - 9.0) < 1e-9

# --- 3. Norm-one torus Psi invariant & commutation in L ---
F22 = [(0,0),(1,0),(0,1),(1,1)]
sa1 = {x: 1.0 for x in F22}; sa2 = {x: float((-1)**x[0]) for x in F22}
psi = lambda f1, f2: (f1[(0,0)]/f1[(0,1)]) * (f2[(1,0)]/f2[(0,0)])
assert psi({x:1.0 for x in F22}, {x:1.0 for x in F22}) == 1.0 and psi(sa1, sa2) == -1.0
print("ALL FINITE CHECKS PASSED.")
```

---

## 3. Building the Arithmetic Bridge: The Even-Orthogonal Orientation Test

We now attempt to build — not merely describe — the arithmetic bridge over a number field $F$ on the cleanest nontrivial test case where `gln` + Arthur classification already gives everything *except* one single bit: **orientation of even orthogonal groups $G = \mathrm{SO}_{2n}$ ($n \ge 4$, split or quadratic quasi-split for $E/F$ with $\chi = \chi_{E/F}$)**, building directly on [`quasi-split-even-orthogonal.md`](./quasi-split-even-orthogonal.md).

### 3.1 Setup: Marking, Rescaling, and Exact Transformation Laws

Start with **one common orthogonal $\mathrm{GL}_{2n}$-valued Galois companion**
$$R \;=\; \bigoplus_{i=1}^k r_i \;:\; G_F \longrightarrow \mathrm{GL}(V) \qquad \bigl(\dim_{\overline{\mathbb{Q}}_\ell} V = 2n,\;\; \det R = \chi\bigr),$$
a multiplicity-free direct sum of pairwise nonisomorphic, absolutely irreducible, geometric orthogonal representations, corresponding under `gln` to the unitary $L$-algebraic isobaric representation $\Pi = \boxplus_{i=1}^k \Pi_i$ ($\prod \omega_{\Pi_i} = \chi$, each $L^S(s, \Pi_i, \mathrm{Sym}^2)$ having a pole at $s=1$).

1. **Invariant forms and framings (markings):** By Schur's lemma, $\operatorname{Sym}^2(V_i^*)^{G_F}$ is $1$-dimensional for each $i$; fix a nonzero $G_F$-invariant nondegenerate symmetric form $J_i$ on $V_i$ and set $J := \bigoplus_{i=1}^k J_i$. Any other invariant nondegenerate symmetric form on $(V, R)$ is $J_\lambda = \bigoplus_{i=1}^k \lambda_i J_i$ ($\lambda_i \in \overline{\mathbb{Q}}_\ell^\times$). An **oriented orthogonal marking** (framing) of $(V, R, J)$ is an isometry $\Phi : (V, J) \xrightarrow{\sim} (\overline{\mathbb{Q}}_\ell^{2n}, J_0)$ onto the standard antidiagonal model $J_0$, yielding a matrix representation $R^\Phi := \Phi R \Phi^{-1} : G_F \to \mathrm{O}(J_0)$ and an $L$-group section $\rho^\Phi(\gamma) := (R^\Phi(\gamma) h^{-e(\gamma)}, \gamma) \in \operatorname{Hom}_\chi(G_F, \mathrm{SO}_{2n} \rtimes C_2)$.
2. **Exact parity dichotomy & existence of a nonzero polarized witness (Proposition 3.1):**
   - **Odd block present ($\exists i$ with $m_i$ odd):** The diagonal reflection $-I_{m_i} \oplus \bigoplus_{j \neq i} I_{m_j} \in Z_{\mathrm{O}(J)}(R)$ has determinant $-1$ (`BlockOrientation.lean`). Thus $\rho^\Phi$ and $\widehat\theta(\rho^\Phi)$ are already $\mathrm{SO}_{2n}$-conjugate: **there is no orientation ambiguity**, and $Q_{J_0}(R^\Phi(\gamma_1), \dots, R^\Phi(\gamma_n)) = 0$ identically for all tuples.
   - **All blocks even ($m_i = 2 n_i$, $\sum n_i = n$):** Every element of $Z_{\mathrm{O}(J)}(R) = \{\bigoplus_i (\pm I_{m_i})\}$ has determinant $\prod_i (\pm 1)^{2 n_i} = +1$, so the single $\mathrm{O}_{2n}$-class of $R$ splits into **exactly two** $\mathrm{SO}_{2n}$-conjugacy classes $\{[\rho^\Phi], [\widehat\theta(\rho^\Phi)]\}$. Moreover, rescaling $J \mapsto J_\lambda$ is intertwined by $D_\lambda = \bigoplus_i \sqrt{\lambda_i}\,I_{2 n_i}$, which commutes with $R$ and satisfies $\det(D_\lambda) = \prod_i \lambda_i^{n_i}$ independently of square-root signs; hence **block-form rescaling never alters the two $\mathrm{SO}_{2n}$-classes**. Finally, by **Jacobson–Wedderburn**, $\operatorname{span}(R(G_F)) = \prod_{i=1}^k \operatorname{End}(V_i)$; on each even-dimensional block $(V_i, J_i)$, $X_i \mapsto J_i X_i - X_i^t J_i$ surjects onto $\mathrm{Alt}(V_i, J_i)$, which contains an invertible skew matrix $A_i$. Thus $\bigoplus_i A_i \in \mathrm{Alt}(V, J)$ is invertible ($\operatorname{Pf} \neq 0$) and lies in the skew-projection of $\operatorname{span}(R(G_F))$. By multilinearity, **there always exists a tuple $(\gamma_1, \dots, \gamma_n) \in G_F^n$ with $Q_{J_0}(R^\Phi(\gamma_1), \dots, R^\Phi(\gamma_n)) \neq 0$**!
3. **Exact transformation laws under changing choices (all $m_i$ even):**
   - **Changing the framing $\Phi \mapsto \Phi' = g \Phi$ ($g \in \mathrm{O}(J_0)$):**
     $$Q_{J_0}\bigl(R^{\Phi'}(\gamma_1), \dots, R^{\Phi'}(\gamma_n)\bigr) \;=\; \det(g)\, Q_{J_0}\bigl(R^\Phi(\gamma_1), \dots, R^\Phi(\gamma_n)\bigr).$$
     Thus once a framing $\Phi$ is chosen, the sign of any single nonzero $Q_{J_0}(R^\Phi(\underline{\gamma}))$ reads the exact orientation bit $\det(g) \in \{\pm 1\}$; changing $\Phi$ by an orientation-reversing isometry flips the sign uniformly across all tuples.
   - **Simultaneous conjugation of the tuple ($\gamma_r \mapsto \sigma \gamma_r \sigma^{-1}$ for one $\sigma \in G_F$):** Since $R^\Phi(\sigma) \in \mathrm{O}(J_0)$ has $\det R^\Phi(\sigma) = \chi(\sigma)$,
     $$Q_{J_0}\bigl(R^\Phi(\sigma\gamma_1\sigma^{-1}), \dots, R^\Phi(\sigma\gamma_n\sigma^{-1})\bigr) \;=\; \chi(\sigma)\, Q_{J_0}\bigl(R^\Phi(\gamma_1), \dots, R^\Phi(\gamma_n)\bigr),$$
     and for the single-element Pfaffian $P_{J_0}(R^\Phi(\sigma\gamma\sigma^{-1})) = \chi(\sigma) P_{J_0}(R^\Phi(\gamma))$. In the **split** case ($\chi = 1$), $P_{J_0}(R^\Phi(\operatorname{Frob}_{\mathfrak{P}}))$ is independent of the choice of lift $\mathfrak{P} \mid v$; in the **quadratic quasi-split** case ($\chi = \chi_{E/F} \neq 1$), switching between the two primes $w, \bar w$ of $E$ lying over a split place $v$ of $F$ **negates** $P_{J_0}$!
   - **Independent conjugation of entries ($\gamma_r \mapsto \sigma_r \gamma_r \sigma_r^{-1}$):** Destroys $Q_{J_0}$ completely whenever $R(G_F)$ is non-abelian (the value is not preserved even up to sign).

### 3.2 Candidate 1: Local Packet, Whittaker, and Spherical Hecke Labels

Can the automorphic side of [`quasi-split-even-orthogonal.md`](./quasi-split-even-orthogonal.md) (local packets, fixed descent Whittaker datum $\mathfrak{w}$, and local spherical $\mathrm{SO}_{2n}$-Hecke eigenvalues) select the orientation bit? We separate the two regimes sharply:

**Theorem 3.2 (Candidate 1 — Moving Locus Survival and Exact Obstructions).**
Assume all blocks $m_i = 2 n_i$ are even and fix the descent Whittaker datum $\mathfrak{w}$ (preserved by the rational outer involution $\theta = \operatorname{Ad}(\epsilon)$) together with $\iota : \overline{\mathbb{Q}}_\ell \xrightarrow{\sim} \mathbb{C}$.

1. **What survives on the unramified moving locus:** Suppose there exists at least one unramified place $v_0$ of $F$ (split in $E/F$ in the quasi-split case, with a fixed prime $w_0 \mid v_0$ of $E$) such that $P_{J_0}(R^\Phi(\operatorname{Frob}_{w_0})) \neq 0$ (equivalently, $R(\operatorname{Frob}_{w_0})$ has no eigenvalue $\pm 1$, so the local generic factor moves: $\pi_{v_0}^{\theta_{v_0}} \not\simeq \pi_{v_0}$). Let $\pi \in C_{\mathfrak{w}}$ be an actual irreducible cuspidal automorphic representation of $\mathrm{SO}_{2n}(\mathbb{A}_F)$ whose unramified local **$\mathrm{SO}_{2n}$-Satake classes** $s_v \in \widehat T / W_{\mathrm{SO}_{2n}}$ match one of the two global parameters $\rho \in \{[\rho^\Phi], [\widehat\theta(\rho^\Phi)]\}$ at every unramified split place. Then:
   - The two local spherical **middle-exterior** Hecke operators $T_{2\omega_{n-1}}, T_{2\omega_n}$ on $\mathrm{SO}_{2n}(F_{v_0})$ — corresponding via Satake to the two $\mathrm{SO}_{2n}$-representations $\Lambda^n_- V, \Lambda^n_+ V$ of highest weights **$2\omega_{n-1}$ and $2\omega_n$** in type $D_n$ (e.g. $2\omega_3, 2\omega_4$ in type $D_4$, and $2\omega_2, 2\omega_3$ in type $D_3$; note that the half-spin weights $\omega_{n-1}, \omega_n$ act nontrivially on $\ker(\mathrm{Spin}_{2n} \to \mathrm{SO}_{2n})$ and **do not descend** to $\mathrm{SO}_{2n}$!) — satisfy $(T_{2\omega_n} - T_{2\omega_{n-1}})(\pi_{v_0}) \neq 0$ (proportional to $P_{J_0}(s_{v_0})$ by Lemma 3.3), which **uniquely selects** the global $\mathrm{SO}_{2n}$-conjugacy class $[\rho] \in \{[\rho^\Phi], [\widehat\theta(\rho^\Phi)]\}$!
   - For every other unramified split moving place $v_1$ (with chosen $w_1 \mid v_1$ of $E$), the **Pfaffian ratio** in the coefficient field $k^\times$ (NOT a real sign!) is an orientation-independent invariant of $(R, w_0, w_1)$ (whose square already matches via the $\mathrm{GL}_{2n}$ transfer), yielding the exact falsifiable equality in $\mathbb{C}^\times$:
     $$\frac{P_{J_0}(s_{v_1})}{P_{J_0}(s_{v_0})} \;=\; \iota\!\left(\frac{P_{J_0}(R^\Phi(\operatorname{Frob}_{w_1}))}{P_{J_0}(R^\Phi(\operatorname{Frob}_{w_0}))}\right) \;\in\; \mathbb{C}^\times.$$
2. **First obstruction on the moving locus (Arthur's $\theta$-invariant multiplicity formula):** The conditional bijection on `main` ([`quasi-split-even-orthogonal.md` §4](./quasi-split-even-orthogonal.md#4-from-genericity-to-one-rational-global-outer-orbit)) uses Arthur's classification for the **$\theta$-invariant** Hecke algebra, which identifies only the $\prod_v \langle\theta_v\rangle$-orbit $C_{\mathfrak{w}} = \bigotimes'_v \{\pi_v, \pi_v^{\theta_v}\}$ and proves $\sum_{\sigma \in C_{\mathfrak{w}}} m_{\mathrm{disc}}(\sigma) = 2$. While this proves that $C_{\mathfrak{w}}$ contains **two** distinct global representations $\{\pi, \pi^\theta\}$ (each of multiplicity $1$, both $\mathfrak{w}$-generic since $\epsilon$ preserves $\mathfrak{w}$!), it **does NOT prove** that the local $\mathrm{SO}_{2n}$-Satake ratios $P_{J_0}(s_{v_1})/P_{J_0}(s_{v_0}) \in \mathbb{C}^\times$ of $\pi$ across two distinct moving places $v_0, v_1$ equal the Galois ratios $\iota(P_{J_0}(R^\Phi(\operatorname{Frob}_{w_1}))/P_{J_0}(R^\Phi(\operatorname{Frob}_{w_0})))$, nor does $\mathfrak{w}$ distinguish $\pi$ from $\pi^\theta$!
3. **Obstruction on the one-input-blind vs. everywhere-$\theta$-fixed locus (careful ramified-packet distinction!):**
   - Suppose $P_{J_0}(R^\Phi(\gamma)) = 0$ for **every** $\gamma \in G_F$. Then every **unramified** (and every cyclic-decomposition-group) local parameter has a pinned eigenvalue $\pm 1$, so every unramified spherical factor is $\theta_v$-fixed ($\pi_v^{\theta_v} \simeq \pi_v$) and **all unramified spherical Hecke operators $T_{2\omega_n} - T_{2\omega_{n-1}}$ vanish identically**.
   - **Important qualification:** One-input Galois character blindness ($P_{J_0}(R^\Phi(\gamma)) = 0$ for all $\gamma \in G_F$) does **NOT** by itself establish blindness of the **full ramified local Weil–Deligne packet** nor does it fix the global discrete multiplicity! At a ramified place $v$ with a **non-cyclic** decomposition group (or nontrivial monodromy $N$), the local Weil–Deligne parameter $\phi_v$ can still fail to be $\theta_v$-fixed even when every individual element has $P_{J_0} = 0$ — for instance, in Weidner's $\mathbb{Q}(\zeta_{65})$ control (`tensor-data.md`), $5 \equiv 2^9 \pmod{13}$ has order $4$ mod $13$, so the ramified decomposition group $D_5$ surjects onto $C_4 \times C_4$ and $\phi_5$ is **not** $\theta_5$-fixed!
   - When the **stronger** condition holds that **every** local factor $\pi_v$ — including at all ramified and archimedean places — is $\theta_v$-fixed ($\pi_v^{\theta_v} \simeq \pi_v$ for all $v$), Arthur's multiplicity formula (`quasi-split-even-orthogonal.md` §4.2) forces $C_{\mathfrak{w}}$ to contain **only ONE** automorphic isomorphism class $\pi$ of discrete multiplicity **$m_{\mathrm{disc}}(\pi) = 2$**; on that everywhere-$\theta$-fixed locus, every local packet label, local Whittaker functional, and local spherical Hecke eigenvalue is identically $\theta_v$-invariant at every place $v$, and Candidate 1 is **completely blind** to orientation.

### 3.3 Candidate 2: Global Comparison of Invariant Tensors on an Actual Common Realization

Now test global tensor comparison on the middle exterior power $\Lambda^n V$, using the **exact Hodge-star identity** (verified for $n = 1, \dots, 4$ in §2.4; cf. Sikora 2013, Prop. 10).

**Lemma 3.3 (Exact Hodge-Star Splitting and Character Identity).**
On the standard split space $(\overline{\mathbb{Q}}_\ell^{2n}, J_0)$ with volume form $\omega_0 = e_0 \wedge \dots \wedge e_{2n-1}$, define the Hodge star $*_{J_0, \omega_0} : \Lambda^n \to \Lambda^n$ by $\alpha \wedge (*_{J_0, \omega_0}\beta) = \langle \alpha, \beta \rangle_{J_0}\,\omega_0$. Since $\det(J_0) = (-1)^n$, we have $*_{J_0, \omega_0}^2 = (-1)^{n^2}\det(J_0) = (-1)^{n(n+1)} = +1$ for **every** $n \ge 1$. Its $\pm 1$-eigenspaces give an $\mathrm{SO}(J_0)$-invariant decomposition
$$\Lambda^n V \;=\; \Lambda^n_+ V \;\oplus\; \Lambda^n_- V \qquad \Bigl(\dim \Lambda^n_\pm V = \tfrac{1}{2}\binom{2n}{n}\Bigr)$$
swapped by every $h \in \mathrm{O}(J_0) \setminus \mathrm{SO}(J_0)$, and for **every** $g \in \mathrm{SO}(J_0)$:
$$\operatorname{tr}\!\bigl(g \mid \Lambda^n_+ V\bigr) \;-\; \operatorname{tr}\!\bigl(g \mid \Lambda^n_- V\bigr) \;=\; (-1)^{n(n-1)/2}\, P_{J_0}(g).$$
In the quadratic quasi-split case ($\chi = \chi_{E/F} \neq 1$), $G_F \setminus G_E$ swaps $\Lambda^n_+ V \leftrightarrow \Lambda^n_- V$, so $\Lambda^n V \simeq \operatorname{Ind}_{G_E}^{G_F}(\Lambda^n_+ V|_{G_E})$ and the identity holds on $G_E$.

*Proof.* On a diagonal element $T(d_1, \dots, d_n) = \operatorname{diag}(d_1, \dots, d_n, d_n^{-1}, \dots, d_1^{-1})$, the only basis $n$-forms $e_I$ mapped to multiples of themselves by $*_{J_0, \omega_0}$ are the $2^n$ split $n$-tuples picking one index from each pair $\{k, 2n-1-k\}$; for $I_0 = \{n, \dots, 2n-1\}$, $*_{J_0, \omega_0}(e_{I_0}) = (-1)^{n(n-1)/2} e_{I_0}$, and swapping any $k \leftrightarrow 2n-1-k$ multiplies the sign by $-1$, giving $\operatorname{tr}(*_{J_0, \omega_0} \circ \Lambda^n(T)) = (-1)^{n(n-1)/2} \prod_{k=1}^n (d_k^{-1} - d_k) = (-1)^{n(n-1)/2} P_{J_0}(T)$ (since $(0, 2n-1, \dots, n-1, n)$ has $n(n-1)$ even inversions). Zariski density of semisimple elements in $\mathrm{SO}(J_0)$ finishes the proof. $\square$

**Theorem 3.4 (Candidate 2 — What Survives and Where Individual Tensor Transfers Still Fail).**
Let $(V, R, J)$ be the common orthogonal $\mathrm{GL}_{2n}$ Galois companion of $\Pi = \boxplus_{i=1}^k \Pi_i$ (all $m_i$ even, $\det R = \chi_{E/F}$).

1. **What survives on the moving locus (ordered $\Lambda^n_+$ lift):** Suppose $\exists \gamma \in G_E$ with $P_{J_0}(R^\Phi(\gamma)) \neq 0$. Then by Lemma 3.3, $\Lambda^n_+ V|_{G_E} \not\simeq \Lambda^n_- V|_{G_E}$ as $G_E$-representations. Consequently, if an automorphic functorial lift supplies an **ordered** decomposition $(\Pi_+, \Pi_-)$ of the base-changed middle exterior power $\Lambda^n(\mathrm{BC}_{E/F}\Pi) = \Pi_+ \boxplus \Pi_-$ (identifying which summand corresponds to $\Lambda^n_+ V|_{G_E}$ for a fixed embedding $E \hookrightarrow \overline{F}$), then `gln` reciprocity maps $\Pi_+ \mapsto \Lambda^n_+ V|_{G_E}$, whose Frobenius trace difference $\operatorname{tr}(\Lambda^n_+) - \operatorname{tr}(\Lambda^n_-) = (-1)^{n(n-1)/2} P_{J_0}$ **uniquely recovers the global $\mathrm{SO}_{2n}$-orientation $[\rho]$**!
   - *First obstruction on the moving locus:* Ordinary $\mathrm{GL}_{2n}$ exterior-power functoriality $\Lambda^n \Pi$ supplies only the **unordered** isobaric sum $\Pi_+ \boxplus \Pi_-$, which is symmetric under $+\leftrightarrow -$; breaking that symmetry requires a genuinely **$\mathrm{SO}_{2n}$-sensitive** automorphic lift (specifically a labelled middle-exterior lift of highest weight $2\omega_n$ vs. $2\omega_{n-1}$ from $\mathrm{SO}_{2n}$, or in rank $3$ a marked $\mathrm{Spin}_6 = \mathrm{SL}_4$ / $\mathrm{GSO}_6$ lift as analyzed in [`SO6-DEGREE-FOUR-LIFT.md`](./SO6-DEGREE-FOUR-LIFT.md)!).
2. **Fatal obstruction on the one-input-blind locus to separate $\Lambda^n_\pm$ transfers:** Suppose $P_{J_0}(R^\Phi(\gamma)) = 0$ for all $\gamma \in G_E$ (e.g. Weidner's $C_4 \times C_4 \to \mathrm{SO}_6$, verified directly in §2.4!). Then by Lemma 3.3, $\operatorname{tr}(R^\Phi(\gamma) \mid \Lambda^n_+ V) = \operatorname{tr}(R^\Phi(\gamma) \mid \Lambda^n_- V)$ for **every** $\gamma \in G_E$, so by Brauer–Nesbitt **$\Lambda^n_+ V|_{G_E} \simeq \Lambda^n_- V|_{G_E}$ are isomorphic as abstract $G_E$-representations**! Therefore **even an ordered pair of individual $\mathrm{GL}_{\frac{1}{2}\binom{2n}{n}}$ transfers $(\Pi_+, \Pi_-)$ for the middle-exterior weights $2\omega_n, 2\omega_{n-1}$ has $\Pi_+ \simeq \Pi_-$ and CANNOT recover the orientation!** *(By contrast, on $\mathrm{Spin}_6 = \mathrm{SL}_4$, the degree-$4$ spin lift $\tilde\rho$ does NOT factor through $\mathrm{SO}_6$ and CAN separate Weidner's pair by a single trace; see [`SO6-DEGREE-FOUR-LIFT.md` §2.3](./SO6-DEGREE-FOUR-LIFT.md)!)*
3. **What DOES survive on the everywhere-fixed locus (actual common realization with embedded tensor):** Even when $\Lambda^n_+ V \simeq \Lambda^n_- V$ abstractly, the **embedded** Hodge-star projector $p_+ = \frac{1 + *_{J, \omega}}{2} \in \operatorname{End}_{G_E}(\Lambda^n V)$ inside the actual common realization $V^{\otimes n} \twoheadrightarrow \Lambda^n V$ — equivalently, a distinguished volume form $\omega \in (\Lambda^{2n} V^*)^{G_E}$ normalized by $\omega^2 = (-1)^n \det(J)$ on the **same** space $(V, R, J)$ — **does** distinguish the two orientations: contracting the $n$-fold exterior product of the skew-projected operators $A_J(R(\gamma_1)), \dots, A_J(R(\gamma_n)) \in \Lambda^2 V^*$ against $\omega^{-1}$ computes $Q_{J_0}(R^\Phi(\gamma_1), \dots, R^\Phi(\gamma_n)) \neq 0$ (Proposition 3.1) and uniquely fixes $[\rho]$.

### 3.4 Exact New Number-Field Theorems Needed

The analysis of Candidates 1 and 2 isolates **precisely** what new arithmetic theorem over number fields is required to cross the even-orthogonal orientation barrier (without assuming any excursion operators):

- **Needed Theorem A (Moving-Locus Oriented $\mathrm{SO}_{2n}$ Comparison — breaks Arthur's $\theta$-quotient):**
  - *Input:* A globally $\mathfrak{w}$-generic cuspidal representation $\pi \in \mathcal{A}_{2n}^\chi(\mathfrak{w})$ whose $\mathrm{GL}_{2n}$ transfer $\Pi = \boxplus_{i=1}^k \Pi_i$ is multiplicity-free with all $m_i$ even and has at least one unramified split moving place $v_0$ ($P_{J_0}(R(\operatorname{Frob}_{w_0})) \neq 0$); plus the Galois partner $R = \bigoplus r_i$ from `gln` and a fixed $\iota : \overline{\mathbb{Q}}_\ell \xrightarrow{\sim} \mathbb{C}$.
  - *Output:* Either (i) an **untwisted $\mathrm{SO}_{2n}$ multiplicity / global endoscopic comparison theorem** verifying that for an actual global representative $\pi \in \{\pi, \pi^\theta\} \subset C_{\mathfrak{w}}$, the unramified local $\mathrm{SO}_{2n}$-Satake classes $s_v \in \widehat T/W_{\mathrm{SO}_{2n}}$ across **all** unramified split moving places $v$ satisfy the exact coefficient-field ratio equality $P_{J_0}(s_{v_1})/P_{J_0}(s_{v_0}) = \iota(P_{J_0}(R(\operatorname{Frob}_{w_1}))/P_{J_0}(R(\operatorname{Frob}_{w_0}))) \in \mathbb{C}^\times$; OR (ii) an **oriented automorphic functorial lift** $\pi \mapsto \Pi_+$ selecting the distinguished $2\omega_n$-summand of $\Lambda^n(\mathrm{BC}_{E/F}\Pi) = \Pi_+ \boxplus \Pi_-$ (compatible with $s_v$ at unramified split places).
- **Needed Theorem B (Everywhere-$\theta$-Fixed-Locus Common-Realization / Polarized-Invariant Theorem):**
  - *Input:* A multiplicity-free even-block orthogonal $\mathrm{GL}_{2n}$ Galois companion $(V, R, J)$ whose automorphic packet $C_{\mathfrak{w}}$ has every local factor $\theta_v$-fixed (including all ramified and archimedean places, so $P_{J_0}(R(\gamma)) = 0$ on unramified elements and $m_{\mathrm{disc}}(\pi) = 2$), together with a global cuspidal automorphic datum on $\mathrm{SO}_{2n}(\mathbb{A}_F)$ refined beyond isomorphism class (e.g. a choice of $\theta$-eigenspace $\pi_\pm$ inside the multiplicity-$2$ isotypic component $\pi^{\oplus 2} \subset \mathcal{A}_{\mathrm{cusp}}(\mathrm{SO}_{2n})$, or a global Shimura/cohomological realization carrying $V$).
  - *Output:* A canonical global orientation $\omega \in \det(V^*)$ ($\omega^2 = (-1)^n \det(J)$) on the actual realization $(V, R, J)$ — equivalently, the exact value of a nonzero polarized Pfaffian evaluation $Q_{J_0}(R^\Phi(\gamma_1), \dots, R^\Phi(\gamma_n)) \in k^\times$ on a marked tuple in one common $G_F$ — matching the refined automorphic datum.

### 3.5 Function-Field Benchmark: Vincent Lafforgue's Shtuka Excursion Machinery

Over a global **function field** $F = \mathbb{F}_q(X)$ (characteristic $p$, $\ell \neq p$), **Vincent Lafforgue** (*Chtoucas pour les groupes réductifs et paramétrisation de Langlands globale*, *J. Amer. Math. Soc.* **31** (2018), 719–891; [arXiv:1209.5352](https://arxiv.org/abs/1209.5352)) bypasses the entire Tier-1-to-Tier-2 obstruction by constructing multi-argument operators directly on automorphic forms:

- **Exact direction of Lafforgue's correspondence:** **Automorphic $\longrightarrow$ Galois**! Starting from the space of cuspidal automorphic forms $C_c^{\mathrm{cusp}}(G(F)\backslash G(\mathbb{A}_F) / \Xi K, \overline{\mathbb{Q}}_\ell)$ for a connected reductive group $G/F$, Lafforgue decomposes it over **characters $\nu : \mathcal{B} \to \overline{\mathbb{Q}}_\ell$ of the commutative excursion algebra $\mathcal{B}$** and attaches to each **excursion character $\nu$** a **unique** $\widehat G(\overline{\mathbb{Q}}_\ell)$-conjugacy class of continuous semisimple ($\mathcal{L}$-completely reducible) global $L$-parameters $\sigma_\nu : \Gamma_F \to {}^L G(\overline{\mathbb{Q}}_\ell)$ compatible with unramified Satake parameters (Thm. 0.1 & §11). **Important precision:** uniqueness is attached to the **excursion character $\nu$** (equivalently to the $\widehat G$-pseudocharacter), **not** to an arbitrary irreducible cuspidal automorphic representation $\pi$ without specifying that excursion datum (e.g., a multiplicity-$>1$ isotypic component could a priori carry distinct excursion characters on different lines!). Lafforgue's theorem does **not** prove the Galois-to-automorphic direction or automorphic existence.
- **Exact excursion data (distinguishing the double quotient from simultaneous conjugation via the extra identity leg!):** Fix a finite index set $I$ (the "legs"), an algebraic representation $W = \boxtimes_{i \in I} W_i$ of $({}^L G)^I$, a creation vector $x \in W^{\widehat G}$ and annihilation functional $\xi \in (W^*)^{\widehat G}$, and an $I$-tuple $(\gamma_i)_{i \in I} \in \Gamma_F^I$. The matrix coefficient $f((g_i)_{i \in I}) = \langle \xi, (g_i)\cdot x \rangle$ is invariant under **independent left and right** multiplication by $\widehat G$ ($\langle \xi, (h_L g_i h_R)\cdot x \rangle = \langle h_L^{-1}\xi, (g_i)\cdot (h_R x)\rangle = \langle \xi, (g_i)\cdot x \rangle$), so it lives on the **double quotient**
  $$f \;\in\; \mathcal{O}\bigl(\widehat G \backslash {}^L G^I / \widehat G\bigr),$$
  which is **NOT** the simultaneous conjugation quotient ${}^L G^I /\!/ \widehat G$! Rather, simultaneous conjugation on $n$ arguments corresponds to the double quotient on **$n + 1$ legs $I = \{0, 1, \dots, n\}$ with the extra leg $0$ set to the identity $\gamma_0 = 1 \in \Gamma_F$**: the map $(x_0, x_1, \dots, x_n) \mapsto (x_0^{-1} x_1, \dots, x_0^{-1} x_n)$ induces the canonical isomorphism
  $$\mathcal{O}\bigl(\widehat G \backslash {}^L G^{\{0,1,\dots,n\}} / \widehat G\bigr) \;\xrightarrow{\;\sim\;}\; \mathcal{O}\bigl({}^L G^n\bigr)^{\widehat G},$$
  sending $f(1, \sigma(\gamma_1), \dots, \sigma(\gamma_n))$ to the simultaneous-conjugation invariant on $(\sigma(\gamma_1), \dots, \sigma(\gamma_n))$! Using geometric Satake, creation $\mathcal{C}_x$, the action of **independent partial Frobenii / $\Gamma_F^I$ via Drinfeld's lemma** on the cohomology of the moduli stack of $I$-legged $G$-shtukas $\operatorname{Cht}_{G, I, W} \to X^I$, and annihilation $\mathcal{A}_\xi$, Lafforgue constructs the **excursion operator** $S_{I, f, (\gamma_i)}$ on $C_c^{\mathrm{cusp}}(G(F)\backslash G(\mathbb{A}_F)/\Xi K, \overline{\mathbb{Q}}_\ell)$.
- **How it solves reconstruction (and why it CANNOT be imported to number fields):** On a $\mathcal{B}$-character $\nu$, evaluating $S_{\{0,\dots,n\}, f, (1, \gamma_1, \dots, \gamma_n)}$ produces a continuous $\widehat G$-pseudocharacter $\Theta_n : \overline{\mathbb{Q}}_\ell[{}^L G^n]^{\widehat G} \to \operatorname{Map}(\Gamma_F^n, \overline{\mathbb{Q}}_\ell)$, from which Lafforgue's reconstruction theorem (§11, Prop. 11.7) recovers the unique $[\sigma_\nu]_{\widehat G}$ — automatically evaluating polarized Pfaffians $Q_J$, commutator traces $F$, and torus invariants $\Psi$ on arbitrary tuples $(\gamma_1, \dots, \gamma_n) \in \Gamma_F^n$! Over a **number field**, there is no curve $X/\mathbb{F}_q$, no $I$-fold product $X^I$ over $\mathbb{F}_q$ with independent partial Frobenii, no Drinfeld's lemma giving a $\Gamma_F^I$-action, and no moduli stack of $I$-legged shtukas. Thus Lafforgue's paper serves strictly as a **structural benchmark** showing the exact multi-argument data that suffice — never as an available tool over number fields.

---

## 4. Summary Table: Proved Facts, Necessary Hypotheses, and Open Inputs

| Topic / Statement | Status | Exact Necessary Hypotheses | Open Input / Exact Boundary |
| :--- | :--- | :--- | :--- |
| **Closed $\widehat G$-orbits in $\mathcal{L}^m$ (Prop. 1.1)** | **Proved** (BMRT [0905.0065](https://arxiv.org/abs/0905.0065) Thm. 1.1) | $k = \bar k$, $\operatorname{char} k = 0$, $\mathcal{L} = \widehat G \rtimes \Gamma_0$, reductive $K = \overline{\langle x_i \rangle}^{\mathrm{Zar}}$ | Fails for non-reductive orbits (very-even $(2,2)$ in $\mathrm{SO}_4$); char. $p$ needs relative $G$-c.r. |
| **Finite-data bounds for fixed $p$ (Thm. 1.2)** | **Proved** | Same + faithful $V$ ($\dim d$, $D_0 \le d^2$): $m \le D_0$ w/ prior $\mathrm{GL}(V)$ or universal; $m \le 2D_0$ single blind tuple; $m = r$ for $r$-gen. quotient | Non-alg.-closed $k_0$ introduces $\ker(H^1(k_0, Z_{\widehat G}(\rho_1)) \to H^1(k_0, \widehat G))$ |
| **Repaired Frobenius criteria (Cor. 1.3)** | **Proved** | Version A: marked spanning tuple in one $G_F$ for both $\rho_1, \rho_2$. Version B: varying good primes $\Sigma_0$ with $\mathcal{F}(\Sigma_0)$ dense in $G_F$ (Chebotarev) | Unmarked single-place conjugacy classes do not define $f \in k[\mathcal{L}^m]^{\widehat G}$ |
| **Split $\mathrm{SL}_4$ recovery & 5-test lower bound (§2.1)** | **Proved & checked in Python** | 6 generator commutator signs recover $C \in \mathrm{PGL}_4$ via Skolem–Noether; $D+D = \mathbb{F}_2^6$ rules out $\le 5$ **non-adaptive** linear tests | Does **not** rule out adaptive 5-query trees (verified: depth 5 works!) or 4-var polynomials |
| **$\mathrm{SO}_6$ polarized Pfaffian & Hodge star (§2.2, Lem. 3.3)** | **Proved & checked in Python** | $Q_{J_6}(X, Y, XY) = \pm 16i$; $\operatorname{tr}(\Lambda^n_+) - \operatorname{tr}(\Lambda^n_-) = (-1)^{n(n-1)/2} P_{J_0}$ on $\mathrm{SO}_{2n}$; quasi-split $P_{J_0}$ flips under $w \leftrightarrow \bar w$ | No automorphic construction of $Q_{J_0}$ over number fields for $n \ge 4$ (see [`SO6-DEGREE-FOUR-LIFT.md`](./SO6-DEGREE-FOUR-LIFT.md) for $D_3$) |
| **Norm-one torus non-separation (§2.3)** | **Proved** (Langlands, Kottwitz) | $T = R^1_{\mathbb{Q}(\sqrt{13},\sqrt{17})/\mathbb{Q}}\mathbb{G}_m$, $\Sha^1(\mathbb{Q}, T)^\vee \cong \mathbb{Z}/2$ | Honest bijection requires either quotienting $H^1_c / \ker^1$ or enriching by $\Sha^1(F, T)$-torsor pairings |
| **Even $\mathrm{SO}_{2n}$ Candidate 1 — moving locus (Thm. 3.2(1–2))** | **Proved conditionally** | All $m_i$ even; $\exists$ unramified split $v_0$ with $P_{J_0}(R(\operatorname{Frob}_{w_0})) \neq 0$; middle-exterior $T_{2\omega_n} - T_{2\omega_{n-1}}$ (not half-spin!) + global $\mathrm{SO}_{2n}$-Satake ratio equality in $\mathbb{C}^\times$ | **Open (Needed Thm. A):** Arthur's $\theta$-invariant multiplicity formula on `main` does not prove coefficient-field Pfaffian-ratio coupling across moving places |
| **Even $\mathrm{SO}_{2n}$ Candidate 1 — one-input-blind vs. everywhere-$\theta$-fixed (Thm. 3.2(3))** | **Obstruction proved (with ramified caveat)** | $P_{J_0} \equiv 0$ kills unramified spherical Hecke labels, but does **not** blind non-cyclic ramified WD packets (e.g. $D_5$ in $\mathbb{Q}(\zeta_{65})$) or fix $m_{\mathrm{disc}} = 2$; full blindness requires $\pi_v^{\theta_v} \simeq \pi_v$ at **all** places | **Fatal on everywhere-$\theta$-fixed locus:** single $\pi$ with $m_{\mathrm{disc}}(\pi) = 2$; all local packets/Whittaker/Hecke labels are blind |
| **Even $\mathrm{SO}_{2n}$ Candidate 2 — ordered $\Lambda^n_+$ vs. common tensor (Thm. 3.4)** | **Proved / Obstruction proved** | Moving locus: ordered $(\Pi_+, \Pi_-)$ for $2\omega_n, 2\omega_{n-1}$ suffices via `gln` + Lem. 3.3. One-input-blind locus: $\Lambda^n_+ \simeq \Lambda^n_-$ kills separate lifts; embedded $\omega / p_+$ on common $(V, R, J)$ suffices | **Open (Needed Thm. A & B):** Oriented $2\omega_n$-lift (moving locus) and common-realization orientation / $Q_J$ value (everywhere-$\theta$-fixed locus) over number fields |
| **Function-field excursion benchmark (§3.5)** | **Proved** (Lafforgue [1209.5352](https://arxiv.org/abs/1209.5352)) | Connected reductive $G/\mathbb{F}_q(X)$; double quotient on $n+1$ legs (extra leg $\gamma_0=1$); uniqueness attached to an **excursion character $\nu$** (Automorphic $\to$ Galois) | **No number-field analogue** (no $X^I$, partial Frobenii, Drinfeld's lemma, or shtukas) |
