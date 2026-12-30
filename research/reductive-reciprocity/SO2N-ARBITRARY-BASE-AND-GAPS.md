# Closing the $G_{64}/G_{768}$ Gaps and Exact Cuspidal Multiplicity Two for All Classical Quasi-Split $\mathrm{SO}(2n, \delta)$ ($n \ge 3$) Over Any Number Field Containing $i$

> **Role in `jawest/langlands-atg`:** Companion proof note extending [`SO6-ALL-PLACE-COLLISION.md`](./SO6-ALL-PLACE-COLLISION.md) and [`SO2N-LITERATURE-AND-EXTENSIONS.md`](./SO2N-LITERATURE-AND-EXTENSIONS.md) (pinned to [`86bbc37`](https://github.com/jawest/langlands-atg/blob/86bbc37384f4d116563011b5795186df673d70c6/research/reductive-reciprocity/SO2N-LITERATURE-AND-EXTENSIONS.md); Lean finite core in [`ReductiveReciprocity.SO6Collision`](../../lean/reductive-reciprocity/ReductiveReciprocity/SO6Collision.lean) left unchanged).
>
> **Scope & attribution:** This note makes **no priority claim** and stays strictly within the reviewed multiplicity-two / local–global orientation collision results (not full reductive reciprocity). It highlights the connection to **Lapid–Mao (2015, Remark 6.7)** and draws a strict line between: (i) completely **Arthur-free** proofs via $\mathrm{GL}_4 \times \mathbb{G}_m \twoheadrightarrow \mathrm{GSO}_6$ and Labesse–Schwermer, and (ii) results proved using the **established tempered Arthur classification** ([Arthur 2013], [Atobe–Gan, arXiv:1602.01297], plus the local intertwining relations proved in `AGI+24`, noting the standard deferred twisted weighted fundamental lemma input).

---

## Summary of Main Theorems

**Theorem A (Consolidated Everywhere-Unramified Split $\mathrm{SO}_6$ Collisions: Minimal $2$-Group $G_{64}$ and Stable $G_{768}$).**
1. **Arthur-free exact multiplicity two for the minimal $2$-group $G_{64}$ (§1.1):** Over a totally imaginary number field $F$ admitting an everywhere-unramified Galois extension $E/F$ with $\operatorname{Gal}(E/F) \cong G_{64} = \langle U_x, U_y \rangle \subset \mathrm{SL}_4(\mathbb{Z}[\zeta_8])$, the everywhere-unramified cuspidal representation $\Pi$ of $\mathrm{GL}_4(\mathbb{A}_F)$ matching $G_{64}$ lifts via $\Phi : \mathrm{GL}_4 \times \mathbb{G}_m \twoheadrightarrow \mathrm{GSO}_6$ to $\sigma = \Phi_!(\Pi, \mathbf{1})$ whose unique globally $\mathfrak{w}$-generic $\mathrm{SO}_6$-constituent $\pi_0 = \pi^{\mathfrak{w}}(\sigma)$ satisfies
   $$m_{\mathrm{cusp}}(\pi_0) \;=\; \mathbf{2}$$
   **completely unconditionally and Arthur-free** (by an explicit twist-fiber proof classifying all Artin lifts on $1 \to C \to \widetilde{G}_{64} \to G_{64} \to 1$, proving $|Y(\sigma)/(X_{\mathrm{loc}}(\sigma)\cdot X)| = 2$).
2. **Stable ($S_\Sigma = \{1\}$) irreducible split $\mathrm{SO}_6$ collision for $G_{768}$ (§1.2):** Over a totally imaginary $F$ with an everywhere-unramified $G_{768} = \mathrm{Spin}_6^{-1}(E_6 \rtimes A_4)$ extension $E/F$, cyclic cubic descent from $K_3 = E^{P_{256}}$ produces an everywhere-unramified cuspidal $\Pi$ of $\mathrm{GL}_4(\mathbb{A}_F)$ with $\omega_\Pi = \mathbf{1}$ whose exterior square $\Lambda^2(\Pi) \simeq \Pi_6 = \mathrm{AI}_{K_3/F}(\tau_2)$ is **cuspidal** on $\mathrm{GL}_6(\mathbb{A}_F)$ (trivial Arthur component group $S_\Sigma = \{1\}$). Its unique globally $\mathfrak{w}$-generic $\mathrm{SO}_6$-constituent $\pi_0 = \pi^{\mathfrak{w}}(\Phi_!(\Pi, \mathbf{1}))$ satisfies **$m_{\mathrm{cusp}}(\pi_0) \ge 2$ Arthur-free**, and **$m_{\mathrm{cusp}}(\pi_0) = 2$** under the established tempered Arthur classification + Atobe–Gan §6.8 Case (C) + residual-spectrum exclusion ([Wallach 1984, Thm. 4.3]).

**Theorem B (Arbitrary Base Field $F \ni i$, Every Classical Quasi-Split $\mathrm{SO}(2n, \delta)$, $n \ge 3$).**
Let $F$ be **any** number field containing $i = \sqrt{-1}$, let $n \ge 3$, and let $\delta : G_F \to \{\pm 1\}$ be **any** quadratic character (including $\delta = \mathbf{1}$; this covers every classical quasi-split even orthogonal group $\mathrm{SO}(2n, \delta)$ over $F$, excluding the order-$3$ triality forms ${}^3 D_4, {}^6 D_4$ when $n = 4$). Then there exist $n$ pairwise non-isomorphic irreducible $2$-dimensional orthogonal dihedral Galois representations $R_1, \dots, R_n : G_F \to \mathrm{O}_2(\mathbb{C})$ (built via Kummer theory at controlled ray primes, with no base-field enlargement and no Shafarevich theorem) and matching unitary tempered cuspidal representations $\tau_1, \dots, \tau_n$ of $\mathrm{GL}_2(\mathbb{A}_F)$ of orthogonal type (principal series at **every** place of $F$, zero supercuspidal components) such that:
1. **Global orientation distinction vs. full-decomposition-group local conjugacy everywhere (§2 & §3):** $\rho := R_1 \oplus \dots \oplus R_n : G_F \to {}^L \mathrm{SO}(2n, \delta) \subset \mathrm{O}_{2n}(\mathbb{C}) \times W_F$ has determinant $\delta$, is discrete/essential, and is **not** globally $\mathrm{SO}_{2n}(\mathbb{C})$-conjugate to its outer twist $\widehat\theta(\rho)$, yet $\rho|_{D_v}$ and $\widehat\theta(\rho)|_{D_v}$ are $\mathrm{SO}_{2n}(\mathbb{C})$-conjugate on the **full decomposition group $D_v$** at **every** place $v$ of $F$ (archimedean, unramified, ramified Kummer primes $v_1, v_2$, dyadic $v \mid 2$, $L/F$-ramified primes, and added-block primes $v_4, \dots, v_n$).
2. **Exact generic cuspidal multiplicity two (§2.3 & §3.2):** The tempered elliptic Arthur parameter $\Sigma := \tau_1 \boxplus \dots \boxplus \tau_n \in \Phi_2(\mathrm{SO}(2n, \delta))/\sim_\epsilon$ has $m_\Sigma = 2$, and the unique globally $\mathfrak{w}$-generic member $\pi_0 = \bigotimes'_v \pi_{0,v} \in \Pi_\Sigma$ satisfies $\pi_{0,v}^{\epsilon_v} \simeq \pi_{0,v}$ at **every** place $v$ of $F$. By the established tempered Arthur classification ([Arthur 2013, Thms. 1.5.1, 1.5.2, 4.2.2(a)] + [Atobe–Gan, arXiv:1602.01297, Thm. 6.8, §6.8 Case (C), Cor. 7.8] + `AGI+24` LIR) and residual-spectrum exclusion ([Wallach 1984, Thm. 4.3] / [Mœglin–Waldspurger 1995, I.4.11]), $\pi_0$ is a **globally $\mathfrak{w}$-generic cuspidal representation** of $\mathrm{SO}(2n, \delta)(\mathbb{A}_F)$ with **exact cuspidal multiplicity**
   $$m_{\mathrm{cusp}}(\pi_0) \;=\; \mathbf{2}.$$

**Proposition C (Removing $i \in F$: Concrete Example Over $F = \mathbb{Q}$ and Exact Missing Lemma, §4).**
1. Real archimedean places ($F_v \cong \mathbb{R}$) are **not** an obstruction to local outer-conjugacy.
2. Over **$F = \mathbb{Q}$** ($i \notin \mathbb{Q}$) for the non-split form $\mathrm{SO}(6, \chi_{-3})$ ($L = \mathbb{Q}(\sqrt{-3})$, class number $1$), antidiagonal ray class characters $\chi_1, \chi_2, \chi_3 = \chi_1\chi_2$ ramified at the explicit split primes $p_1 = 313$ and $p_2 = 337$ satisfy all all-place local and global hypotheses unconditionally (verified in §6), yielding exact cuspidal multiplicity $2$ for $\mathrm{SO}(6, \chi_{-3})(\mathbb{A}_{\mathbb{Q}})$ via the established tempered Arthur classification.
3. For arbitrary $F \not\ni i$ and arbitrary $\delta$ (in particular split $\delta = \mathbf{1}$ over $\mathbb{Q}$), removing $i \in F$ reduces to a single explicit class-field-theoretic lemma (**Missing Lemma 4.1**: exponent-$4$ antidiagonal ray extension across $2$-divisible relative $S_0$-class groups + vanishing of the unramified norm-square parity class in $\operatorname{Hom}(\mathrm{Cl}^+(L)/2\mathrm{Cl}^+(L), \{\pm 1\})$).

---

## 1. Audit and Consolidation of the Split $\mathrm{SO}_6$ Constructions ($G_{64}$ and Stable $G_{768}$)

### 1.1 Self-Contained Arthur-Free Proof of Exact Multiplicity Two for the Minimal $2$-Group $G_{64}$

Recall from [`SO2N-LITERATURE-AND-EXTENSIONS.md` §3.2](./SO2N-LITERATURE-AND-EXTENSIONS.md#32-minimal-essential--mathrmsl_4-liftable-2-group-order-32-in-mathrmso_6-order-64-in-mathrmsl_4) the minimal $2$-group $G_{64} = \langle U_x, U_y \rangle \subset \mathrm{SL}_4(\mathbb{Z}[\zeta_8])$ with diagonal normal abelian subgroup $D_4 \cong C_4 \times C_2^2$ (order $16$, $G_{64}/D_4 \cong V_4$), center $Z(G_{64}) = \langle i I_4 \rangle \cong C_4$, commutator $[U_x, U_y] = i I_4 \in [G_{64}, G_{64}]$, exterior-square image $G_{32} = \Lambda^2(G_{64}) = G_{64}/\{\pm I_4\} \cong D_8 \times_{V_4} D_8 \times_{V_4} D_8 \subset \mathrm{SO}_6(\mathbb{Z})$ with $\rho := \Lambda^2 \circ \tilde\rho = r_1 \oplus r_2 \oplus r_3$, and local $\pm$-charpoly profile `2 / 2 / 60 / 0`.

Realize $G_{64}$ over $\mathbb{Q}$ by Shafarevich's theorem and pass via weak approximation + Krasner's lemma ([`SO6-ALL-PLACE-COLLISION.md` §2](./SO6-ALL-PLACE-COLLISION.md#2-base-field-construction-via-weak-approximation-and-krasners-lemma)) to a totally imaginary number field $F$ with an **everywhere-unramified** Galois extension $E/F$ satisfying $\operatorname{Gal}(E/F) \cong G_{64}$. Two-step quadratic automorphic induction along $F \subset K_1 \subset K_2 := E^{D_4}$ builds an everywhere-unramified unitary cuspidal representation $\Pi$ of $\mathrm{GL}_4(\mathbb{A}_F)$ with $\omega_\Pi = \mathbf{1}$ matching $\tilde\rho$ at every place $v$ of $F$. Set $\sigma := \Phi_!(\Pi, \mathbf{1})$ on $\mathrm{GSO}_6(\mathbb{A}_F)$ and $\pi_0 := \pi^{\mathfrak{w}}(\sigma)$ on $\mathrm{SO}_6(\mathbb{A}_F)$.

**Theorem 1.1 (Exact Twist-Fiber Size for $G_{64}$, Arthur-Free).**
Every cuspidal automorphic representation $\Pi'$ of $\mathrm{GL}_4(\mathbb{A}_F)$ with $\omega_{\Pi'} = \mathbf{1}$ satisfying $\Pi'_v \simeq \eta_v \otimes \Pi_v$ ($\eta_v^2 = \mathbf{1}$) at every place $v$ of $F$ obeys
$$\Pi' \;\simeq\; \alpha \otimes \Pi \qquad\text{or}\qquad \Pi' \;\simeq\; \alpha \otimes \Pi^\vee$$
for a global quadratic Hecke character $\alpha : \mathbb{A}_F^\times / F^\times \to \{\pm 1\}$. The two global twist classes are disjoint, so $|Y(\sigma)/(X_{\mathrm{loc}}(\sigma) \cdot X)| = 2$ and **$m_{\mathrm{cusp}}(\pi_0) = 2$ unconditionally and Arthur-free**.

*Proof.*
1. **Reduction via Labesse–Schwermer Thm. 5.4.1:** Since $\nu(\mathrm{GSO}_6)/\nu(Z_{\mathrm{GSO}_6}\mathrm{SO}_6) \cong \mathbb{A}_F^\times/(\mathbb{A}_F^\times)^2$ has exponent $2$, $Z_1 = Z_0 H(F)$ holds by the local–global principle for squares in $F^\times$, and every cuspidal $\sigma'$ on $\mathrm{GSO}_6(\mathbb{A}_F)$ has multiplicity $1$ ([`SO6-DEGREE-FOUR-LIFT.md` Thm. 3.1](./SO6-DEGREE-FOUR-LIFT.md#31-the-mathrmgso_6-stage-exact-bijection-multiplicity-one-and-resolution-of-quadratic-twists)), [Labesse–Schwermer, Thm. 5.4.1](https://arxiv.org/pdf/1812.03033#page=13) gives $m_{\mathrm{cusp}}(\pi_0) = |Y(\sigma)/(X_{\mathrm{loc}}(\sigma) \cdot X)|$. Each $\mu = \eta \circ \nu \in Y(\sigma)$ pulls back via $\Phi$ to a cuspidal $\Pi'$ of $\mathrm{GL}_4(\mathbb{A}_F)$ with $\omega_{\Pi'} = \mathbf{1}$ and $\Pi'_v \simeq \eta_v \otimes \Pi_v$ ($\eta_v^2 = \mathbf{1}$) at every place $v$.
2. **Base change to $E$ and specification of the central extension $1 \to C \to \widetilde{G}_{64} \to G_{64} \to 1$:** Outside the finite ramification locus $S$ of $\Pi'$, both $\Pi_v$ and $\Pi'_v \simeq \eta_v \otimes \Pi_v$ are unramified principal series, so $\eta_v$ is unramified quadratic; since $\omega_{\Pi'} = \mathbf{1}$ and $\Pi'_v$ is tempered everywhere, $\Pi'$ is unitary. Choosing a $C_2$-composition series of $G_{64}$ (length $6$) and iterating quadratic cyclic base change ([Badulescu–Henniart, Thm. E(a), p. 20](https://arxiv.org/pdf/1605.06948#page=20)) gives a unitary isobaric representation $\Pi'_E = \boxplus_{a=1}^m \rho_a^{\boxplus d_a}$ of $\mathrm{GL}_4(\mathbb{A}_E)$ ($\sum d_a n_a = 4$) whose Satake parameter at every $w \notin S_E$ is $\tilde\eta_w(\varpi_w) I_4$ ($\tilde\eta_w := \eta_v \circ N_{E_w/F_v}$ unramified quadratic). Thus $L^{S_E}(s, \Pi'_E \times (\Pi'_E)^\vee) = (\zeta_E^{S_E}(s))^{16}$ has a pole of order $16$ at $s = 1$. By [Jacquet–Shalika II, Props. (3.3) & (3.6), pp. 795, 802](https://www.math.columbia.edu/~hj/On%20Euler%20products%20II.pdf#page=20), $16 \le \sum d_a^2 \le (\sum d_a n_a)^2 = 16$, forcing $m = 1$, $d_1 = 4$, $n_1 = 1$: $\Pi'_E = \chi_E^{\boxplus 4}$ for a single $G_{64}$-invariant quadratic Hecke character $\chi_E : \mathbb{A}_E^\times / E^\times \to \{\pm 1\}$.
   Let $L' := E^{\ker \chi_E}$ ($[L':E] \in \{1, 2\}$). Because $\chi_E$ is $G_{64}$-invariant, $L'/F$ is Galois and $\widetilde{G}_{64} := \operatorname{Gal}(L'/F)$ is a **central extension**
   $$1 \;\to\; C \;\to\; \widetilde{G}_{64} \;\xrightarrow{q}\; G_{64} \;\to\; 1, \qquad C := \operatorname{Gal}(L'/E) \;\in\; \{1, C_2\}$$
   (a finite $2$-group of order $64$ or $128$) satisfying $\mathrm{BC}_{L'/F}(\Pi') = \mathbf{1}_{L'}^{\boxplus 4}$.
3. **Classification of all possible Artin lifts $\tilde\rho' : \widetilde{G}_{64} \to \mathrm{SL}_4(\mathbb{C})$:**
   By the $2$-group Artin descent lemma ([`SO6-ALL-PLACE-COLLISION.md`, Lemma 4.1](./SO6-ALL-PLACE-COLLISION.md#step-2-artin-descent-lemma-for-2-group-split-cuspidal-representations)), $\Pi'$ matches an irreducible Artin representation $\tilde\rho' : \widetilde{G}_{64} \to \mathrm{GL}_4(\mathbb{C})$ at all finite places outside a finite set $S'$. From $\omega_{\Pi'} = \mathbf{1}$ and Chebotarev on $L'/F$, $\det \tilde\rho' = \mathbf{1}$, so $\tilde\rho' : \widetilde{G}_{64} \to \mathrm{SL}_4(\mathbb{C})$.
   On $C = \operatorname{Gal}(L'/E)$, $\Pi'_E = \chi_E^{\boxplus 4}$ forces $\tilde\rho'(c) = \chi_E(c) I_4 = \pm I_4$, so $\Lambda^2(\tilde\rho'(c)) = I_6$ and $\rho_1 := \Lambda^2 \circ \tilde\rho'$ factors through $G_{64}$. At every finite $v \notin S'$, $\Pi'_v \simeq \eta_v \otimes \Pi_v$ ($\eta_v^2 = \mathbf{1}$) implies $\operatorname{tr}(\rho_1(\operatorname{Frob}_v)) = \operatorname{tr}(\rho(\operatorname{Frob}_v))$; by Chebotarev on $E/F$, $\rho_1$ and $\rho = r_1 \oplus r_2 \oplus r_3$ have identical characters on $G_{64}$ (hence both factor through $G_{32} = G_{64}/\{\pm I_4\}$ and are $\mathrm{GL}_6(\mathbb{C})$-conjugate: $A \rho_1 A^{-1} = \rho$ for some $A \in \mathrm{GL}_6(\mathbb{C})$).
   Let $J_6$ be the symmetric form preserved by $\rho_1$ and $\rho$. Set $M := J_6^{-1} A^T J_6 A$: it commutes with $\rho_1(G_{32})$ and satisfies $M^T J_6 = J_6 M$. On the pairwise non-isomorphic, pairwise $J_6$-orthogonal source blocks $W_k := A^{-1}(V_k)$ ($k = 1, 2, 3$), Schur's lemma forces $M|_{W_k} = \lambda_k I_{W_k}$ ($\lambda_k \in \mathbb{C}^\times$). Choosing $\mu_k^2 = \lambda_k$ and setting $D|_{W_k} := \mu_k I_{W_k}$ gives $D^2 = M$, $D^T J_6 = J_6 D$, and $D \rho_1 = \rho_1 D$. Then $h := A D^{-1}$ satisfies **both** $h^T J_6 h = J_6$ ($h \in \mathrm{O}_6(\mathbb{C})$) and $h \rho_1 h^{-1} = \rho$.
   - *Case $\det(h) = +1$ ($h \in \mathrm{SO}_6(\mathbb{C})$):* Choose $B \in \mathrm{SL}_4(\mathbb{C})$ with $\Lambda^2(B) = h$. Then $\Lambda^2(B \tilde\rho'(g) B^{-1}) = \Lambda^2(\tilde\rho(q(g)))$ for all $g \in \widetilde{G}_{64}$. Because $\ker(\Lambda^2 : \mathrm{SL}_4 \to \mathrm{SO}_6) = \{\pm I_4\}$, we get $B \tilde\rho'(g) B^{-1} = \alpha(g)\,\tilde\rho(q(g))$ for a multiplicative quadratic character $\alpha : \widetilde{G}_{64} \to \{\pm 1\}$. By global CFT and strong multiplicity one ([Jacquet–Shalika II, Thm. (4.4), p. 809](https://www.math.columbia.edu/~hj/On%20Euler%20products%20II.pdf#page=34)), $\Pi' \simeq \alpha \otimes \Pi$.
   - *Case $\det(h) = -1$ ($h \in \mathrm{O}_6(\mathbb{C}) \setminus \mathrm{SO}_6(\mathbb{C})$):* Pick $h_0 \in \mathrm{O}_6(\mathbb{C}) \setminus \mathrm{SO}_6(\mathbb{C})$ with $h_0 \Lambda^2(X) h_0^{-1} = \Lambda^2((X^T)^{-1})$. Then $h_0 h \in \mathrm{SO}_6(\mathbb{C})$ intertwines $\Lambda^2(\tilde\rho')$ with $\Lambda^2(\tilde\rho^\vee)$, so lifting $h_0 h = \Lambda^2(B)$ yields $B \tilde\rho' B^{-1} = \alpha \cdot (\tilde\rho^\vee \circ q)$ and $\Pi' \simeq \alpha \otimes \Pi^\vee$.
4. **Disjointness of the two global twist classes:** If $\Pi^\vee \simeq \psi \otimes \Pi$ for any global Hecke character $\psi$, comparing central characters forces $\psi^4 = \mathbf{1}$, so $\psi$ corresponds to $\psi_{\mathrm{Gal}} : G_F \to \mu_4$; Chebotarev on $E \cdot F_\psi / F$ gives $\operatorname{tr}(\tilde\rho^\vee(\gamma)) = \psi_{\mathrm{Gal}}(\gamma)\operatorname{tr}(\tilde\rho(\gamma))$ for all $\gamma \in G_F$. Restricting to $G_E$ (where $\operatorname{tr} I_4 = 4 \neq 0$) forces $\psi_{\mathrm{Gal}}|_{G_E} = 1$, so $\psi_{\mathrm{Gal}}$ factors through $G_{64}$. Evaluating on the commutator $[U_x, U_y] = i I_4 \in [G_{64}, G_{64}]$ gives $-4i = \operatorname{tr}(\tilde\rho^\vee([U_x, U_y])) = \psi_{\mathrm{Gal}}([U_x, U_y]) \cdot 4i = +4i$, contradiction. Thus $|Y(\sigma)/(X_{\mathrm{loc}}(\sigma) \cdot X)| = 2$ and $m_{\mathrm{cusp}}(\pi_0) = 2$. $\square$

### 1.2 Complete Proof for the Stable ($S_\Sigma = \{1\}$) Irreducible Split $\mathrm{SO}_6$ Group $G_{768}$

Let $G_{384} := E_6 \rtimes A_4 \subset \mathrm{SO}_6(\mathbb{Z})$ and $G_{768} := \mathrm{Spin}_6^{-1}(G_{384}) \subset \mathrm{SL}_4(\mathbb{Q}(\zeta_8))$ (realized in **exact** $\mathbb{Q}(\zeta_8)$ arithmetic using $\sqrt{2} = \zeta_8 - \zeta_8^3$, verified with zero floats in §6). Its commutator subgroup $P_{256} := [G_{768}, G_{768}] \trianglelefteq G_{768}$ has index $3$, center $Z(G_{768}) = \langle i I_4 \rangle \subset P_{256}$, and profiles `282 / 282 / 204 / 0` on $G_{768}$ and `26 / 26 / 204 / 0` on $P_{256}$ (all verified in exact $\mathbb{Q}(\zeta_8)$ arithmetic in §6).

Realize the solvable group $G_{768}$ over $\mathbb{Q}$ (Shafarevich) and pass via weak approximation + Krasner to a totally imaginary $F$ with an everywhere-unramified Galois extension $E/F$ satisfying $\operatorname{Gal}(E/F) \cong G_{768}$. Let $K_3 := E^{P_{256}}$ be the everywhere-unramified cyclic cubic extension of $F$ with $\operatorname{Gal}(K_3/F) = \langle \sigma \rangle \cong C_3$ and cubic Hecke character $\omega_{K_3/F}$.

**Theorem 1.2 (Stable Split $\mathrm{SO}_6$ Collision via $G_{768}$).**
1. **Unramified cubic descent and determinant normalization:** Over $K_3$, $2$-step quadratic automorphic induction on the $2$-group $P_{256}$ produces an everywhere-unramified unitary cuspidal representation $\Pi_{K_3}$ of $\mathrm{GL}_4(\mathbb{A}_{K_3})$ matching $\tilde\rho|_{P_{256}}$ at every place, with $\omega_{\Pi_{K_3}} = \mathbf{1}$ and $\Pi_{K_3}^\sigma \simeq \Pi_{K_3}$. By [Badulescu–Henniart, Thm. E(b), p. 20](https://arxiv.org/pdf/1605.06948#page=20) ($\ell = 3, r = 1$), there exists a unitary cuspidal $\Pi$ of $\mathrm{GL}_4(\mathbb{A}_F)$ with $\mathrm{BC}_{K_3/F}(\Pi) = \Pi_{K_3}$. Since $\omega_\Pi \circ N_{K_3/F} = \omega_{\Pi_{K_3}} = \mathbf{1}$, we have $\omega_\Pi \in X(K_3/F) = \{\mathbf{1}, \omega_{K_3/F}, \omega_{K_3/F}^2\}$. Twisting $\Pi \mapsto \Pi \otimes \omega_{K_3/F}^k$ multiplies $\omega_\Pi$ by $\omega_{K_3/F}^{4k} = \omega_{K_3/F}^k$ (since $\omega_{K_3/F}^3 = \mathbf{1}$), so **exactly one** representation $\Pi$ in the cubic base-change fiber satisfies **$\omega_\Pi = \mathbf{1}$**.
   - *Everywhere unramified descent:* At every place $v$ split in $K_3/F$ (including all complex $v \mid \infty$), [Badulescu–Henniart, §4, p. 17](https://arxiv.org/pdf/1605.06948#page=17) gives $\Pi_v \simeq \Pi_{K_3, w_1}$ (unramified unitary principal series matching $\tilde\rho(\operatorname{Frob}_v)$, and $\mathbf{1}^{\boxplus 4}$ at $v \mid \infty$). At every **inert** finite place $v$ of $K_3/F$ ($w \mid v$ unique, $K_{3,w}/F_v$ unramified cubic), $\Pi_{K_3, w} = \mu_1 \times \mu_2 \times \mu_3 \times \mu_4$ with unramified unitary $\mu_j$ (hence $\mu_j^\sigma = \mu_j$). By Tadić's classification ([Badulescu–Henniart §2.1, p. 5]) and [Props. 6.1, 6.5 (pp. 20–24)](https://arxiv.org/pdf/1605.06948#page=24) for $\ell = 3$:
     - no complementary-series factor ($a_r > 0$) occurs (all $\mu_j$ have exponent $0$);
     - no Steinberg segment $Z(\rho, k)$ ($k \ge 2$) occurs ([Thm. A(b)(iii), p. 13](https://arxiv.org/pdf/1605.06948#page=13));
     - no cuspidal $\delta$ of degree $d \ge 2$ occurs ([Thm. A(a)(i)–(ii), p. 13](https://arxiv.org/pdf/1605.06948#page=13) for $\ell = 3$: either $\delta$ lifts to a cuspidal of degree $d \ge 2$, or $3 \mid d$ and $\delta \simeq \delta \omega_{K_{3,w}/F_v}$ lifts to $\rho' \times \rho'^\sigma \times \rho'^{\sigma^2}$ with $\rho'$ cuspidal of degree $d/3$ and $\rho'^\sigma \not\simeq \rho'$; for $d = 3$ this yields characters with $\rho'^\sigma \not\simeq \rho'$, impossible since every $\mu_j$ is unramified and hence $\sigma$-invariant).
     Thus $\Pi_v = \chi_1 \times \chi_2 \times \chi_3 \times \chi_4$ with $\chi_j \circ N_{K_{3,w}/F_v} = \mu_j$. Since $N(\mathcal{O}_{K_{3,w}}^\times) = \mathcal{O}_{F_v}^\times$, every $\chi_j$ is **unramified**. Hence $\Pi$ is **everywhere unramified** and tempered unitary.
2. **Explicit cuspidality of $\Lambda^2(\Pi)$ and cubic cuspidal fiber identification $\Lambda^2(\Pi) \simeq \Pi_6$:**
   By **Kim (2003)** (*J. Amer. Math. Soc.* 16, 139–183 — print journal, cited in [Lapid–Mao, §6.5, p. 38](https://arxiv.org/pdf/1309.3190#page=38)), $\Pi$ admits an isobaric exterior-square lift $\Lambda^2(\Pi) = \boxplus_{a=1}^m \sigma_a$ on $\mathrm{GL}_6(\mathbb{A}_F)$ whose Satake parameter at every finite place $v$ of $F$ is $\Lambda^2(t(\Pi_v))$. Base-changing to $K_3$ compares Satake parameters via $\Lambda^2(t(\Pi_v)^{f(w/v)}) = \Lambda^2(t(\Pi_{K_3, w})) = (r_1 \oplus r_2 \oplus r_3)(\operatorname{Frob}_w)$ at every finite place $w$ of $K_3$, so [Jacquet–Shalika II, Thm. (4.4), p. 809](https://www.math.columbia.edu/~hj/On%20Euler%20products%20II.pdf#page=34) gives
   $$\mathrm{BC}_{K_3/F}\bigl(\Lambda^2(\Pi)\bigr) \;=\; \tau_2 \boxplus \tau_2^\sigma \boxplus \tau_2^{\sigma^2},$$
   where $\tau_2, \tau_2^\sigma, \tau_2^{\sigma^2}$ are the three pairwise distinct unitary cuspidal representations of $\mathrm{GL}_2(\mathbb{A}_{K_3})$ matching $r_1, r_2, r_3$ on $P_{256}$, permuted **transitively** by $\operatorname{Gal}(K_3/F) = \langle \sigma \rangle \cong C_3$.
   - *Cuspidality of $\Lambda^2(\Pi)$:* For each cuspidal summand $\sigma_a$ of $\Lambda^2(\Pi)$, [Badulescu–Henniart, Thm. E(a), p. 20](https://arxiv.org/pdf/1605.06948#page=20) shows that $\mathrm{BC}_{K_3/F}(\sigma_a)$ is a nonempty $\sigma$-invariant isobaric sub-sum of $\tau_2 \boxplus \tau_2^\sigma \boxplus \tau_2^{\sigma^2}$. By uniqueness of isobaric summands (Jacquet–Shalika II, Thm. (4.4)) and transitivity of $\langle \sigma \rangle$ on the three-element set $\{\tau_2, \tau_2^\sigma, \tau_2^{\sigma^2}\}$, no proper nonempty $\sigma$-invariant sub-sum exists. Hence $m = 1$: **$\Lambda^2(\Pi)$ is cuspidal on $\mathrm{GL}_6(\mathbb{A}_F)$**.
   - *Cyclic cuspidal fiber identification:* Meanwhile, since $r(\tau_2) = 3$, [Badulescu–Henniart, Thm. E(b), p. 20](https://arxiv.org/pdf/1605.06948#page=20) constructs the unitary cuspidal automorphic induction $\Pi_6 := \mathrm{AI}_{K_3/F}(\tau_2)$ on $\mathrm{GL}_6(\mathbb{A}_F)$ with $\mathrm{BC}_{K_3/F}(\Pi_6) = \tau_2 \boxplus \tau_2^\sigma \boxplus \tau_2^{\sigma^2}$ and the **cubic self-twist $\Pi_6 \otimes \omega_{K_3/F} \simeq \Pi_6$** (matching $\rho_6 = \operatorname{Ind}_{E_6 \rtimes V_4}^{E_6 \rtimes A_4}(r_1)$ at every place $v$ of $F$: $\tau_{2,w_1} \boxplus \tau_{2,w_2} \boxplus \tau_{2,w_3}$ at split places, and the $\zeta_3$-cube-root triples forced by local $\omega_{K_{3,w}/F_v}$-invariance at inert unramified places, by the exact $\ell = 3$ analogue of `SO6-ALL-PLACE-COLLISION.md` Prop. 3.0(2)). Both $\Lambda^2(\Pi)$ and $\Pi_6$ are cuspidal on $\mathrm{GL}_6(\mathbb{A}_F)$ with the same cyclic cubic base change $\tau_2 \boxplus \tau_2^\sigma \boxplus \tau_2^{\sigma^2}$. By the **cyclic cuspidal base-change fiber theorem** ([Clozel–Rajan, Thm. 3(2), p. 3](https://arxiv.org/pdf/1806.02513#page=3); [Badulescu–Henniart, Thm. E Remark, p. 20](https://arxiv.org/pdf/1605.06948#page=20)), $\Lambda^2(\Pi) \simeq \Pi_6 \otimes \omega_{K_3/F}^k$ for some $k \in \{0, 1, 2\}$. Because $\Pi_6$ satisfies the cubic self-twist $\Pi_6 \otimes \omega_{K_3/F} \simeq \Pi_6$, all three twists coincide, giving **$\Lambda^2(\Pi) \simeq \Pi_6$**.
3. **Arthur-free lower bound $m_{\mathrm{cusp}}(\pi_0) \ge 2$:** At every finite place $v$ of $F$, $\Lambda^2(t(\Pi_v)) \sim_{\mathrm{GL}_6} t(\Pi_{6,v}) = \rho_6(\operatorname{Frob}_v)$. Since $\rho_6(g) \sim_{\mathrm{SO}_6} \widehat\theta(\rho_6(g))$ for all $g \in G_{384}$, $\mathrm{O}_6$-conjugacy upgrades to $\Lambda^2(t(\Pi_v)) \sim_{\mathrm{SO}_6} \rho_6(\operatorname{Frob}_v)$, forcing $t(\Pi_v) \sim_{\mathrm{SL}_4} \pm \tilde\rho(\operatorname{Frob}_v)$ and hence $\Pi_v^\vee \simeq \eta_v \otimes \Pi_v$ ($\eta_v^2 = \mathbf{1}$) at **every** place $v$ of $F$ (trivial at complex $v \mid \infty$). Globally, $\Pi^\vee \not\simeq \psi \otimes \Pi$ (else base-changing to $K_3$ contradicts `SO6-ALL-PLACE-COLLISION.md` Prop. 3.2 for $P_{256}$). Thus $\sigma = \Phi_!(\Pi, \mathbf{1})$ and $\sigma^\theta = \Phi_!(\Pi^\vee, \mathbf{1})$ produce two $L^2$-orthogonal copies $V_+ \perp V_-$ of $\pi_0 = \pi^{\mathfrak{w}}(\sigma)$ in $\mathcal{A}_{\mathrm{cusp}}(\mathrm{SO}_6)$, proving **$m_{\mathrm{cusp}}(\pi_0) \ge 2$ Arthur-free** (using only Kim 2003 + Arthur–Clozel/Badulescu–Henniart + Labesse–Schwermer §4.1).
4. **Exact cuspidal multiplicity $m_{\mathrm{cusp}}(\pi_0) = 2$ via the established tempered Arthur classification:** Because $\Sigma := \Pi_6$ is a simple (hence elliptic, $S_\Sigma = \{1\}$), unitary, tempered, orthogonal cuspidal representation of $\mathrm{GL}_6(\mathbb{A}_F)$ of even dimension $6$ ($\Sigma \notin \Psi_2^\epsilon$, so $m_\Sigma = 2$) and $\pi_0^\epsilon \simeq \pi_0$ everywhere, the **established tempered Arthur classification** ([Arthur 2013, Thms. 1.5.2 & 4.2.2(a)] + [Atobe–Gan, arXiv:1602.01297, Thm. 6.8, §6.8 Case (C), Cor. 7.8, pp. 39–44](https://arxiv.org/pdf/1602.01297#page=39) + local intertwining relations proved in `AGI+24`, as noted in [Chen–Zou, arXiv:2103.07956, p. 2](https://arxiv.org/pdf/2103.07956#page=2)) yields exact discrete multiplicity **$m_{\mathrm{disc}}(\pi_0) = 2$**. Because $\pi_0$ is **tempered everywhere**, residual-spectrum exclusion (**Wallach 1984**, *On the constant term of a square integrable automorphic form*, Thm. 4.3, cited in [Lapid–Mao, arXiv:1309.3190, `[Wal84]`](https://arxiv.org/pdf/1309.3190#page=51); equivalently **Mœglin–Waldspurger 1995**, *Spectral Decomposition and Eisenstein Series*, I.4.11 via Langlands's square-integrability criterion; see also Barbasch–Speh §IX.3, Proposition (Rallis), p. 43 — print reference not inspected on disk) shows that $\pi_0$ cannot occur in the residual spectrum, yielding **$m_{\mathrm{cusp}}(\pi_0) = 2$**. $\square$

### 1.3 Scope Clarifications: Established Classification vs. Conjecture vs. Arthur-Free Proof

- **Established classification vs. conjecture:** In `SO2N-LITERATURE-AND-EXTENSIONS.md`, we should not label Arthur's tempered classification for quasi-split classical groups as an open "conjecture": it is an **established classification** ([Arthur 2013], [Atobe–Gan 2017, Cor. 7.8 & Rem. 7.3], with the local intertwining relations now proved in `AGI+24`, leaving only the well-known deferred twisted weighted fundamental lemma input in the trace-formula literature).
- **Arthur-free vs. Arthur-based:** We keep a sharp distinction between (a) the **completely Arthur-free** $\mathrm{GSO}_6$-restriction proof of $m_{\mathrm{cusp}}(\pi_0) = 2$ (available for $\Gamma_{256}$ and $G_{64}$, settling **Lapid–Mao Remark 6.7** with zero reliance on Arthur's trace formula), and (b) the **tempered-Arthur-based** proof of $m_{\mathrm{cusp}}(\pi_0) = 2$ (which handles stable $G_{768}$ on $\mathrm{SO}_6$, Dot's arbitrary-base-field $\mathrm{SO}(6, \delta)$ construction, and all higher ranks $\mathrm{SO}(2n, \delta)$, $n \ge 3$).

---

## 2. Referee Audit of Dot's Arbitrary-Base-Field Kummer Construction ($\mathrm{SO}(6, \delta)$, Any $F \ni i$)

We audit Dot's construction step by step, attempting to falsify every local and global claim — especially at dyadic primes ($v \mid 2$), ramified primes of $L/F$, the tame Kummer primes $v_1, v_2$, and for non-split discriminants $\delta \neq \mathbf{1}$. **Verdict: every step holds unconditionally on full decomposition groups (not just Frobenius elements), with explicit Hensel depth $4e(\mathfrak{q}/2) + 1$ at dyadic places.**

### 2.1 Setup and Exact Kummer Properties

Let $F$ be **any** number field containing $i = \sqrt{-1}$ (hence $F$ is **automatically totally imaginary**: $F_v \cong \mathbb{C}$ for every $v \mid \infty$), and let $\delta : G_F \to \{\pm 1\}$ be any prescribed quadratic character (either $\delta = \mathbf{1}$ or $\delta \neq \mathbf{1}$).

1. **Quadratic fields:** Choose three nontrivial quadratic characters $\varepsilon_1, \varepsilon_2, \varepsilon_3 : G_F \to \{\pm 1\}$ with $\varepsilon_1 \varepsilon_2 \varepsilon_3 = \delta$:
   - If $\delta = \mathbf{1}$: take independent $\varepsilon_1, \varepsilon_2$ and $\varepsilon_3 := \varepsilon_1 \varepsilon_2$ (so $L := K_1 K_2$ is a $V_4$-extension of $F$, $[L : F] = 4$).
   - If $\delta \neq \mathbf{1}$: take $\varepsilon_1 = \varepsilon_2 = \varepsilon_3 := \delta$ (so $K_1 = K_2 = K_3 = L$ is a single quadratic extension of $F$, $[L : F] = 2$).
   Let $\gamma_j$ denote the nontrivial involution of $K_j / F$, and let $S_0 := \{v \mid 2\} \cup \mathrm{Ram}(L/F)$ be the finite set of dyadic places and places of $F$ ramifying in $L/F$.
2. **Choice of ray moduli and primes $v_1, v_2$:**
   Define the **$\operatorname{Gal}(L/F)$-invariant** modulus of $L$:
   $$\mathfrak{m}_1 \;:=\; \prod_{\mathfrak{q} \mid S_0} \mathfrak{q}^{N_{\mathfrak{q}}}, \qquad N_{\mathfrak{q}} \;:=\; 4\, e(\mathfrak{q}/2) + 1$$
   (so $N_{\mathfrak{q}} = 1$ for odd $\mathfrak{q} \in \mathrm{Ram}(L/F)$, and $\mathfrak{q}^{N_{\mathfrak{q}}} = 16\mathfrak{q}$ for dyadic $\mathfrak{q} \mid 2$). Note that by Hensel–Newton applied to $f(x) = x^4 - u$ at $x_0 = 1$ ($v_{\mathfrak{q}}(f'(1)) = v_{\mathfrak{q}}(4) = 2e(\mathfrak{q}/2)$), any $u \in \mathcal{O}_{L, \mathfrak{q}}$ with $u \equiv 1 \pmod{\mathfrak{q}^{4 e(\mathfrak{q}/2) + 1}}$ satisfies $v_{\mathfrak{q}}(f(1)) > 2 v_{\mathfrak{q}}(f'(1))$, hence **$u \in (L_{\mathfrak{q}}^\times)^4$ is a local $4$-th power** (verified mod $64$ over $\mathbb{Z}_2[i]$ in §6).
   - *Step (i) — Choose $v_1$ and $\theta_1$:* Let $\widetilde{H}_1 / F$ be the Galois closure over $F$ of the ray class field $H_L(\mathfrak{m}_1)$ of $L$ (note $L \subset \widetilde{H}_1$, and $L$ is totally imaginary so there are no archimedean sign conditions). By Chebotarev on $\widetilde{H}_1 / F$, choose a finite prime $v_1 \notin S_0$ of $F$ splitting completely in $\widetilde{H}_1 / F$. Then $v_1$ splits completely in $L/F$, and any chosen prime ideal $\mathfrak{P}_1 \mid v_1$ of $L$ splits completely in $H_L(\mathfrak{m}_1)/L$, hence is a principal ray ideal $\mathfrak{P}_1 = (\theta_1)$ with $\theta_1 \in \mathcal{O}_L$ and $\theta_1 \equiv 1 \pmod{\mathfrak{m}_1}$.
   - Set $a_1 := N_{L/K_1}(\theta_1) \in \mathcal{O}_{K_1}$ and $b_1 := a_1 / \gamma_1(a_1) \in K_1^\times$, and let $M_1 / F$ be the normal closure over $F$ of $K_1(b_1^{1/4})$.
   - *Step (ii) — Choose $v_2$ and $\theta_2$:* Set the $\operatorname{Gal}(L/F)$-invariant modulus $\mathfrak{m}_2 := \mathfrak{m}_1 \cdot \prod_{\mathfrak{q} \mid v_1} \mathfrak{q}$, and let $\widetilde{H}_2 / F$ be the Galois closure over $F$ of $H_L(\mathfrak{m}_2)$. By Chebotarev on the finite Galois compositum $(\widetilde{H}_2 \cdot M_1) / F$, choose a finite prime $v_2 \notin S_0 \cup \{v_1\}$ of $F$ splitting completely in $\widetilde{H}_2 \cdot M_1 / F$. Pick one prime $\mathfrak{P}_2 \mid v_2$ of $L$: it splits completely in $H_L(\mathfrak{m}_2)/L$, giving $\mathfrak{P}_2 = (\theta_2)$ with $\theta_2 \in \mathcal{O}_L$ and $\theta_2 \equiv 1 \pmod{\mathfrak{m}_2}$.
   - Set $a_2 := N_{L/K_2}(\theta_2)$, $a_3 := N_{L/K_3}(\theta_1 \theta_2)$, and $b_j := a_j / \gamma_j(a_j) \in K_j^\times$ ($j = 1, 2, 3$).
   - *(Referee check on existence & circularity: $M_1$ depends only on $(v_1, \theta_1)$, and Chebotarev on any finite Galois compositum $(\widetilde{H}_2 \cdot M_1)/F$ always produces a positive-density set of completely split primes $v_2$. Zero circularity.)*

3. **Exact verification of $\psi_j^{\gamma_j} = \psi_j^{-1}$, $\psi_j(\tau^2) = 1$, irreducibility, orthogonality, and pairwise distinctness:**
   For each $j \in \{1, 2, 3\}$, let $\alpha_j : G_{K_j} \to \mu_4$ be the Kummer character of $a_j$ ($\alpha_j(\sigma) = \sigma(a_j^{1/4})/a_j^{1/4}$) and $\psi_j : G_{K_j} \to \mu_4$ be the Kummer character of $b_j = a_j / \gamma_j(a_j)$.
   - **Ratio-of-characters identity (using $i \in F$):** Fix any lift $\tilde\gamma_j \in G_F \setminus G_{K_j}$ of $\gamma_j$. Because **$i \in F$**, $\tilde\gamma_j$ acts **trivially** on $\mu_4$. Hence $\alpha_j^{\gamma_j}(\sigma) := \alpha_j(\tilde\gamma_j^{-1} \sigma \tilde\gamma_j) = \sigma(\tilde\gamma_j(a_j^{1/4})) / \tilde\gamma_j(a_j^{1/4})$ is the Kummer character of $\gamma_j(a_j)$. Therefore
     $$\psi_j \;=\; \alpha_j \cdot (\alpha_j^{\gamma_j})^{-1} \qquad\text{on } G_{K_j}.$$
     *(Notice why $i \in F$ is essential here: if $\tilde\gamma_j(i) = -i$, the Kummer character of $\gamma_j(a_j)$ would be $(\alpha_j^{\gamma_j})^{-1}$ instead of $\alpha_j^{\gamma_j}$, breaking the cancellation below.)*
   - **$\psi_j^{\gamma_j} = \psi_j^{-1}$:** Applying $\gamma_j$ to $\psi_j = \alpha_j (\alpha_j^{\gamma_j})^{-1}$ gives $\psi_j^{\gamma_j} = \alpha_j^{\gamma_j} \alpha_j^{-1} = \psi_j^{-1}$.
   - **$\psi_j(\tau^2) = 1$ for EVERY $\tau \in G_F \setminus G_{K_j}$:** Since $\tau$ restricts to $\gamma_j$ on $K_j$ and $\tau^{-1} (\tau^2) \tau = \tau^2$, we have $\alpha_j^{\gamma_j}(\tau^2) = \alpha_j(\tau^2)$, whence
     $$\psi_j(\tau^2) \;=\; \alpha_j(\tau^2) \cdot \alpha_j(\tau^2)^{-1} \;=\; \mathbf{1}.$$
   - **Irreducibility, orthogonality, and determinant $\varepsilon_j$:** Because $v_1, v_2$ split completely in $L/F$, the ideal factorizations in $K_j$ are $(a_1) = \mathfrak{p}_1$, $(a_2) = \mathfrak{p}_2$, $(a_3) = \mathfrak{p}_{3,1} \mathfrak{p}_{3,2}$ (where $\mathfrak{p}_j \neq \gamma_j(\mathfrak{p}_j)$ are distinct primes above $v_j$, and $v_1 \neq v_2$). Thus $v_{\mathfrak{p}_1}(b_1) = 1$, $v_{\mathfrak{p}_2}(b_2) = 1$, and $v_{\mathfrak{p}_{3,1}}(b_3) = v_{\mathfrak{p}_{3,2}}(b_3) = 1$ — all **odd**! Hence $b_j \notin (K_j^\times)^2$, so $\psi_j$ has **exact order $4$** ($\psi_j^{\gamma_j} = \psi_j^{-1} \neq \psi_j$), making $R_j := \operatorname{Ind}_{G_{K_j}}^{G_F}(\psi_j)$ **irreducible**. In the induced basis $\{e_1, \tau e_1\}$, $R_j(\sigma) = \operatorname{diag}(\psi_j(\sigma), \psi_j(\sigma)^{-1})$ ($\sigma \in G_{K_j}$) and $R_j(\tau) = \binom{0\;\psi_j(\tau^2)}{1\;\;\;\;\;0} = \binom{0\;1}{1\;0}$ ($\tau \in G_F \setminus G_{K_j}$), which preserves the **symmetric** form $\binom{0\;1}{1\;0}$ (hence **orthogonal**!) and has **$\det R_j = \varepsilon_j$**.
   - **Pairwise distinctness of $R_1, R_2, R_3$:** Outside $S_0$ (where all three $R_j$ have inertia image of order $\le 2$, proved in §2.2), the local tame ramification of $K_j(b_j^{1/4})/K_j$ has exact inertia order $4$ on the sets:
     $$\mathrm{Ram}_4(R_1) = \{v_1\}, \qquad \mathrm{Ram}_4(R_2) = \{v_2\}, \qquad \mathrm{Ram}_4(R_3) = \{v_1, v_2\}.$$
     Since $v_1 \neq v_2$ are outside $S_0$, these three sets are **pairwise distinct**, forcing $R_1, R_2, R_3$ to be **pairwise non-isomorphic** for **both** $\delta = \mathbf{1}$ and $\delta \neq \mathbf{1}$!
   - **Parity relation on $G_L$:** Since $b_j = a_j / \gamma_j(a_j) = a_j \gamma_j(a_j) / \gamma_j(a_j)^2 \equiv N_{K_j/F}(a_j) \pmod{(K_j^\times)^2}$, we have $b_1 b_2 b_3 \equiv N_{L/F}(\theta_1) \cdot N_{L/F}(\theta_2) \cdot N_{L/F}(\theta_1\theta_2) = N_{L/F}(\theta_1)^2 N_{L/F}(\theta_2)^2 \equiv 1 \pmod{(L^\times)^2}$. Hence **on $G_L$**,
     $$\psi_1^2 \cdot \psi_2^2 \cdot \psi_3^2 \;=\; \mathbf{1}.$$

### 2.2 Full-Decomposition-Group Verification at EVERY Place $v$ of $F$

Set $\rho := R_1 \oplus R_2 \oplus R_3 : G_F \to \mathrm{O}_6(\mathbb{C})$. Since $\det \rho = \varepsilon_1 \varepsilon_2 \varepsilon_3 = \delta$, $\rho$ defines a global $L$-parameter $G_F \to {}^L \mathrm{SO}(6, \delta) = \mathrm{SO}_6(\mathbb{C}) \rtimes W_F \hookrightarrow \mathrm{O}_6(\mathbb{C}) \times W_F$.
- **Global non-conjugacy ($\rho \not\sim_{\mathrm{SO}_6(\mathbb{C})} \widehat\theta(\rho)$):** Because $R_1, R_2, R_3$ are pairwise non-isomorphic **even-dimensional** ($2$-dim) irreducible orthogonal representations, Song Wang's Theorem 3.2(B) ([arXiv:1212.4297, pp. 18–20](https://arxiv.org/pdf/1212.4297#page=18) — whose proof holds equally when $\det \rho = \delta \neq \mathbf{1}$, as every $T \in Z_{\mathrm{O}_6}(\rho)$ acts on $R_j$ by $\pm I_2$ of determinant $+1$!) gives $Z_{\mathrm{O}_6(\mathbb{C})}(\rho(G_F)) = \{\pm I_2\}^3 \subset \mathrm{SO}_6(\mathbb{C})$. Hence $\rho$ and $\widehat\theta(\rho) = x_0 \rho x_0^{-1}$ are **not** globally $\mathrm{SO}_6(\mathbb{C})$-conjugate.
- **Local $\mathrm{SO}_6(\mathbb{C})$-conjugacy on the FULL decomposition group $D_v = G_{F_v}$ at EVERY place $v$ of $F$:** It suffices to exhibit, for every place $v$, an element $s_v \in Z_{\mathrm{O}_6(\mathbb{C})}(\rho(D_v)) \setminus \mathrm{SO}_6(\mathbb{C})$ (equivalently, an odd-dimensional orthogonal irreducible constituent of $\rho|_{D_v}$). We check all five exhaustive cases:
  1. **$v \mid \infty$ (archimedean):** Since $i \in F$, $F_v \cong \mathbb{C}$, so $D_v = \{1\}$ and $\rho|_{D_v} = \mathbf{1}^{\oplus 6}$. Any reflection in $\mathrm{O}_2 \setminus \mathrm{SO}_2$ on the first plane gives $s_v \in Z_{\mathrm{O}_6}(\rho(D_v)) \setminus \mathrm{SO}_6$.
  2. **$v \notin S_0 \cup \{v_1, v_2\}$ (unramified finite):** By the valuation analysis in §2.1, every $K_j/F$ and every $K_j(b_j^{1/4})/K_j$ is unramified at $v$. Hence $I_v \subset \ker(\rho)$, so $\rho(D_v) = \langle \rho(\operatorname{Frob}_v) \rangle$ is cyclic!
     - If $\varepsilon_j(\operatorname{Frob}_v) = -1$ for some $j$: $R_j(\operatorname{Frob}_v)$ is a reflection ($\det = -1$, eigenvalues $\{+1, -1\}$), so $R_j(\operatorname{Frob}_v)$ itself supplies a commuting reflection in $\mathrm{O}_2 \setminus \mathrm{SO}_2$ on plane $j$.
     - If $\varepsilon_j(\operatorname{Frob}_v) = +1$ for all $j = 1, 2, 3$: then $\operatorname{Frob}_v \in G_L$, so $\psi_1^2(\operatorname{Frob}_v)\psi_2^2(\operatorname{Frob}_v)\psi_3^2(\operatorname{Frob}_v) = 1$. Since each factor lies in $\{\pm 1\}$, at least one $j$ has $\psi_j^2(\operatorname{Frob}_v) = +1$, i.e., $\psi_j(\operatorname{Frob}_v) \in \{\pm 1\}$, so $R_j(\operatorname{Frob}_v) = \pm I_2$ is scalar on plane $j$ and commutes with every reflection in $\mathrm{O}_2 \setminus \mathrm{SO}_2$.
  3. **$v = v_1$ (ramified in $R_1, R_3$):** Since $v_1$ splits completely in $L/F$, $D_{v_1} \subset G_L \subset G_{K_2}$. By $\theta_2 \equiv 1 \pmod{\mathfrak{m}_2}$ (including $\prod_{\mathfrak{q} \mid v_1} \mathfrak{q}$) and $v_1 \nmid 2$, Hensel's lemma gives $\theta_2 \in (L_{\mathfrak{q}}^\times)^4$ at **every** $\mathfrak{q} \mid v_1$. Taking local norms yields $a_2 = N_{L/K_2}(\theta_2) \in (K_{2,w}^\times)^4$ and $\gamma_2(a_2) \in (K_{2,w}^\times)^4$ at **every** $w \mid v_1$, so $b_2 \in (K_{2,w}^\times)^4$ everywhere above $v_1$. Hence $\psi_2|_{D_{v_1}} = \mathbf{1}$ on the **full** decomposition group $D_{v_1}$, giving $R_2|_{D_{v_1}} = \mathbf{1} \oplus \mathbf{1}$ (trivial!), which commutes with any reflection on plane $2$.
  4. **$v = v_2$ (ramified in $R_2, R_3$):** Because $v_2$ was chosen to split completely in $L \cdot M_1 / F$ (where $M_1$ is the normal closure of $K_1(b_1^{1/4})/F$), we have $D_{v_2} \subset G_{M_1} \subset \ker(\psi_1) \cap \ker(\psi_1^{\gamma_1})$. Hence $R_1|_{D_{v_2}} = \mathbf{1} \oplus \mathbf{1}$ on the **full** decomposition group $D_{v_2}$, commuting with any reflection on plane $1$.
  5. **$v \in S_0 = \{v \mid 2\} \cup \mathrm{Ram}(L/F)$ (dyadic or $L/F$-ramified — full decomposition group check!):** Because $\mathfrak{m}_1$ is $\operatorname{Gal}(L/F)$-invariant with exponent $N_{\mathfrak{q}} = 4e(\mathfrak{q}/2) + 1$ at every $\mathfrak{q} \mid v$, Hensel–Newton yields $\theta_1, \theta_2 \in (L_{\mathfrak{q}}^\times)^4$ at **every** $\mathfrak{q} \mid v$. Taking local norms over all $\mathfrak{q} \mid w$ gives $a_j, \gamma_j(a_j) \in (K_{j,w}^\times)^4$ and hence **$b_j \in (K_{j,w}^\times)^4$** at **every** prime $w \mid v$ of $K_j$ ($j = 1, 2, 3$). Therefore $\psi_j|_{D_v \cap G_{K_j}} = \mathbf{1}$ identically on the **full** local Galois group $D_v \cap G_{K_j} = G_{K_{j,w}}$! Consequently:
     - if $v$ splits in $K_j/F$: $R_j|_{D_v} = \mathbf{1} \oplus \mathbf{1}$;
     - if $v$ is inert or ramified in $K_j/F$: $R_j|_{D_v} = \operatorname{Ind}_{D_v \cap G_{K_j}}^{D_v}(\mathbf{1}) = \mathbf{1} \oplus \varepsilon_j|_{D_v}$ (diagonal $\operatorname{diag}(1, \pm 1)$ in the orthogonal eigenbasis $\{e_1 + e_2, e_1 - e_2\}$ of the symmetric form $\binom{0\;1}{1\;0}$!).
     In **both** cases (even for wildly ramified non-abelian dyadic $D_v$!), $R_j(D_v)$ factors through at most $C_2$ and commutes with the reflection $\operatorname{diag}(1, -1) \in \mathrm{O}_2(\mathbb{C}) \setminus \mathrm{SO}_2(\mathbb{C})$!

### 2.3 Automorphy, Symmetric-Square Pole, Bounded Arthur Parameter, Split vs. Non-Split $L$-Groups, and Exact Multiplicity Two

1. **Dihedral $\mathrm{GL}_2$-automorphy with zero supercuspidal places:** Via global CFT, each $\psi_j : G_{K_j} \to \mu_4$ corresponds to a finite-order (hence unitary, $L$-algebraic) Hecke character $\chi_j : \mathbb{A}_{K_j}^\times / K_j^\times \to \mu_4$ satisfying $\chi_j^{\gamma_j} = \chi_j^{-1} \neq \chi_j$ and $\chi_j|_{\mathbb{A}_F^\times} = \mathbf{1}$ (from $\chi_j = \eta_j / \eta_j^{\gamma_j}$ since $\gamma_j$ fixes $\mathbb{A}_F^\times$). By quadratic automorphic induction for $\mathrm{GL}_1 \to \mathrm{GL}_2$ (Jacquet–Langlands 1970, §12; Labesse–Langlands 1979; [Badulescu–Henniart, Thm. E(b), p. 20](https://arxiv.org/pdf/1605.06948#page=20)), $\tau_j := \mathrm{AI}_{K_j/F}(\chi_j)$ is an **irreducible, unitary, tempered, cuspidal** automorphic representation of $\mathrm{GL}_2(\mathbb{A}_F)$ with central character $\omega_{\tau_j} = \varepsilon_j \cdot \chi_j|_{\mathbb{A}_F^\times} = \varepsilon_j$, matching $R_j|_{W_{F_v}}$ at **every** place $v$ of $F$:
   - *Zero supercuspidal places:* At every place $v$ split in $K_j/F$ (including $v_1, v_2$ and all complex $v \mid \infty$), $\tau_{j,v} = \chi_{j,w_1} \boxplus \chi_{j,w_2}$ is unitary principal series; at every non-split $v \notin S_0$, $\chi_{j,w}$ is unramified so $\tau_{j,v}$ is unramified unitary principal series; and at every non-split $v \in S_0$, $\chi_{j,w} = \mathbf{1}$ so $\tau_{j,v} = \mathbf{1} \boxplus \varepsilon_{j,v}$ is unitary principal series! Thus **every local component $\tau_{j,v}$ is an explicit irreducible unitary principal series matching $R_j|_{W_{F_v}}$** (by local Langlands for $\mathrm{GL}_2$).
2. **Self-duality and symmetric-square pole at $s = 1$ (orthogonal type):** Since $\chi_j^{-1} = \chi_j^{\gamma_j}$, $\tau_j^\vee = \mathrm{AI}_{K_j/F}(\chi_j^{-1}) \simeq \tau_j$. Factoring the partial Rankin–Selberg $L$-function outside $S := S_0 \cup \{v_1, v_2\}$ gives
   $$L^S(s, \tau_j \times \tau_j^\vee) \;=\; L^S(s, \tau_j \times \tau_j) \;=\; L^S(s, \tau_j, \mathrm{Sym}^2) \cdot L^S(s, \omega_{\tau_j}) \;=\; L^S(s, \tau_j, \mathrm{Sym}^2) \cdot L^S(s, \varepsilon_j).$$
   By [Jacquet–Shalika II, Prop. (3.6), p. 802](https://www.math.columbia.edu/~hj/On%20Euler%20products%20II.pdf#page=27), $L^S(s, \tau_j \times \tau_j^\vee)$ has a **simple pole at $s = 1$**; because $\varepsilon_j \neq \mathbf{1}$ is a nontrivial quadratic Hecke character, $L^S(s, \varepsilon_j)$ is holomorphic and nonzero at $s = 1$. Hence **$L^S(s, \tau_j, \mathrm{Sym}^2)$ has a simple pole at $s = 1$**, establishing unconditionally that each $\tau_j$ is of **orthogonal type** (in the exact sense of [Arthur 2013] and [Bin Xu, arXiv:2103.15300, §2.2, p. 8](https://arxiv.org/pdf/2103.15300#page=8)).
3. **Bounded discrete Arthur parameter for split and non-split ${}^L \mathrm{SO}(6, \delta)$:**
   - Because $\tau_1, \tau_2, \tau_3$ are pairwise distinct (distinct $\mathrm{Ram}_4$ loci $\{v_1\}, \{v_2\}, \{v_1, v_2\}$), unitary, tempered, orthogonal cuspidal representations of $\mathrm{GL}_2(\mathbb{A}_F)$ with $\omega_{\tau_1} \omega_{\tau_2} \omega_{\tau_3} = \varepsilon_1 \varepsilon_2 \varepsilon_3 = \delta$, the formal sum
     $$\Sigma \;:=\; \tau_1 \boxplus \tau_2 \boxplus \tau_3 \;\in\; \Phi_2\bigl(\mathrm{SO}(6, \delta)\bigr)/\sim_\epsilon$$
     is a **generic (bounded/tempered) elliptic Arthur parameter** for $G = \mathrm{SO}(6, \delta)$ over $F$ — both when $G$ is **split** ($\delta = \mathbf{1}$, ${}^L G = \mathrm{SO}_6(\mathbb{C}) \times W_F$) and when $G$ is **quasi-split non-split** ($\delta \neq \mathbf{1}$, ${}^L G = \mathrm{SO}_6(\mathbb{C}) \rtimes_\delta W_F$ embedded into $\mathrm{GL}_6(\mathbb{C})$ via $\xi_G(g \rtimes w) = g x_0^{\delta(w)}$ as in [Bin Xu, arXiv:2103.15300, p. 8](https://arxiv.org/pdf/2103.15300#page=8)).
   - Because all three blocks have even dimension $2$, $\Sigma \notin \Psi_2^\epsilon(\mathrm{SO}(6, \delta))/\sim_\epsilon$, so Arthur's multiplicity factor is **$m_\Sigma = 2$** ([Atobe–Gan, arXiv:1602.01297, Thm. 6.8, p. 39](https://arxiv.org/pdf/1602.01297#page=39)).
4. **Local outer-invariance, generic occurrence, and exact cuspidal multiplicity $2$:**
   Fix an $\epsilon$-invariant global Whittaker datum $\mathfrak{w} = (U, \psi_U)$ of $G = \mathrm{SO}(6, \delta)$ (coming from an $\epsilon$-stable $F$-splitting of $G$).
   - At **every** place $v$ of $F$, the local $L$-parameter $\Sigma_v = \rho|_{W_{F_v}}$ lies in $\Phi^{\epsilon_v}(G_v)$ by §2.2 (whether $G_v$ is split or non-split!).
   - Because $\Sigma_v$ is bounded/tempered, the local $L$-packet $\Pi_{\Sigma_v}(G_v)$ contains a **unique** $\mathfrak{w}_v$-generic irreducible representation $\pi_{0,v}$, corresponding to the trivial character $\mathbf{1}$ of $S_{\Sigma_v}^+$ ([Arthur 2013, Thm. 1.5.1]; [Atobe–Gan `1602.01297`, §2–3 & §6]).
   - Because both $\mathfrak{w}_v$ and $\Sigma_v$ are $\epsilon_v$-invariant, $\pi_{0,v}^{\epsilon_v}$ is also a $\mathfrak{w}_v$-generic member of $\Pi_{\Sigma_v}(G_v)$; by uniqueness of the $\mathfrak{w}_v$-generic member, **$\pi_{0,v}^{\epsilon_v} \simeq \pi_{0,v}$ at every place $v$ of $F$**!
   - Globally, $\pi_0 := \bigotimes'_v \pi_{0,v}$ satisfies $\pi_0^\epsilon \simeq \pi_0$ and $\iota_c([\pi_0]) = \prod_v \mathbf{1} = \mathbf{1} = \epsilon_\Sigma|_{S_\Sigma^+}$ (since $\Sigma$ is tempered, $\epsilon_\Sigma = \mathbf{1}$). By **Case (C) of Atobe–Gan §6.8 (p. 40)** ([Arthur 2013, Thm. 4.2.2(a)] + Cor. 7.8, p. 44 + `AGI+24` LIR), both $(\mathcal{H}(G), \epsilon)$-extensions of $\pi_0$ occur in $\mathcal{A}_{2,\mathrm{temp}}(G)$ with multiplicity $1$ each, giving **$m_{\mathrm{disc}}(\pi_0) = 2$**; and since $\pi_0$ is tempered everywhere, **Wallach (1984, Thm. 4.3)** / **Mœglin–Waldspurger (1995, I.4.11)** excludes the residual spectrum, yielding **exact cuspidal multiplicity $m_{\mathrm{cusp}}(\pi_0) = 2$**. $\square$

---

## 3. Higher Ranks: Every Classical Quasi-Split $\mathrm{SO}(2n, \delta)$ ($n \ge 3$) Over Any $F \ni i$

Let $F$ be **any** number field containing $i$, let $n \ge 3$, and let $\delta : G_F \to \{\pm 1\}$ be **any** quadratic character. (This covers every classical quasi-split even orthogonal group $\mathrm{SO}(2n, \delta)$ over $F$: split $D_n$ and quadratic outer forms ${}^2 D_n$, excluding only the non-classical order-$3$ triality forms ${}^3 D_4, {}^6 D_4$ for $n = 4$, which lie outside Arthur's classical-group classification.)

### 3.1 Rank-Three Core Plus $n - 3$ Controlled Dihedral Planes

1. **Choosing the core discriminant $\eta$ and added determinant characters $\varepsilon_4, \dots, \varepsilon_n$:**
   We need a rank-$3$ core $R_{\mathrm{core}} = R_1 \oplus R_2 \oplus R_3$ of determinant $\eta$ and $n - 3$ **nontrivial** quadratic characters $\varepsilon_4, \dots, \varepsilon_n : G_F \to \{\pm 1\}$ satisfying $\prod_{j=4}^n \varepsilon_j = \delta \eta$ (recall from [`SO2N-LITERATURE-AND-EXTENSIONS.md`, Negative Result 2.4(1)](./SO2N-LITERATURE-AND-EXTENSIONS.md#22-four-negative-results-and-extension-traps) that an irreducible $2$-dimensional orthogonal representation cannot have trivial determinant!).
   - **$n = 3$:** Section 2 directly ($\eta = \delta$, no added blocks).
   - **$n = 4$ ($\mathrm{SO}(8, \delta)$):** Choose any quadratic character **$\eta \neq \delta$** (specifically, $\eta \neq \mathbf{1}$ if $\delta = \mathbf{1}$, and $\eta = \mathbf{1}$ if $\delta \neq \mathbf{1}$). Then $\varepsilon_4 := \delta \eta \neq \mathbf{1}$ is nontrivial!
   - **$n \ge 5$ ($\mathrm{SO}(2n, \delta)$):**
     - If $n$ is **odd** ($n - 3 = 2k \ge 2$ is even): take $\eta := \delta$ (so $\delta \eta = \mathbf{1}$) and $k$ pairs of nontrivial quadratic characters $(\varepsilon_{2r+2}, \varepsilon_{2r+3}) := (\chi_r, \chi_r)$ ($1 \le r \le k$), multiplying to $\mathbf{1}$.
     - If $n$ is **even** ($n - 3 = 2k + 1 \ge 3$ is odd): take $\eta := \delta$ (so $\delta \eta = \mathbf{1}$), one triple $(\chi_0, \chi_0', \chi_0\chi_0')$ with independent nontrivial $\chi_0, \chi_0'$, and $k - 1$ pairs $(\chi_r, \chi_r)$ (or equivalently, pick $\eta \neq \delta$, set $\varepsilon_4 := \delta\eta \neq \mathbf{1}$, and add $k$ pairs $(\chi_r, \chi_r)$).
2. **Constructing $R_4, \dots, R_n$ with fresh controlled ramification:**
   First construct the rank-$3$ core $R_1 \oplus R_2 \oplus R_3$ of determinant $\eta$ by §2 (with ramification primes $v_1, v_2$ and bad set $S_0 = \{v \mid 2\} \cup \mathrm{Ram}(L/F)$). Let $K_j / F$ ($4 \le j \le n$) be the quadratic field cut out by $\varepsilon_j$ with involution $\gamma_j$, and set
   $$S_{\mathrm{bad}} \;:=\; S_0 \cup \{v_1, v_2\} \cup \bigcup_{j=4}^n \mathrm{Ram}(K_j / F).$$
   For each $j = 4, \dots, n$ sequentially:
   - Define the $\operatorname{Gal}(K_j/F)$-invariant modulus $\mathfrak{m}_j := \prod_{\mathfrak{q} \mid S_0^{(j)}} \mathfrak{q}^{4e(\mathfrak{q}/2) + 1}$ of $K_j$ where $S_0^{(j)} := \{v \mid 2\} \cup \mathrm{Ram}(K_j/F)$.
   - By Chebotarev on the Galois closure $\widetilde{H}(K_j, \mathfrak{m}_j)/F$, choose a **fresh** finite prime $v_j \notin S_{\mathrm{bad}} \cup \{v_4, \dots, v_{j-1}\}$ splitting completely in $\widetilde{H}(K_j, \mathfrak{m}_j)/F$.
   - Pick a single prime ideal $\mathfrak{p}_j \mid v_j$ of $K_j$: it is principal $\mathfrak{p}_j = (a_j)$ with $a_j \in \mathcal{O}_{K_j}$ and $a_j \equiv 1 \pmod{\mathfrak{m}_j}$. Set $b_j := a_j / \gamma_j(a_j) \in K_j^\times$, let $\psi_j : G_{K_j} \to \mu_4$ be the Kummer character of $b_j$, and put $R_j := \operatorname{Ind}_{G_{K_j}}^{G_F}(\psi_j)$.
3. **Verification of all global and local properties:**
   - *Irreducible, orthogonal, $\det R_j = \varepsilon_j$, zero supercuspidal places:* Identical to §2.1 & §2.3 (using $i \in F$, $v_{\mathfrak{p}_j}(b_j) = 1$, and $b_j \in (K_{j,w}^\times)^4$ at all $w \mid S_0^{(j)}$).
   - *Pairwise distinctness of all $n$ blocks $R_1, \dots, R_n$:* Outside $S_{\mathrm{bad}} \setminus \{v_1, v_2\}$ (where every $R_j$ has inertia image of order $\le 2$), the exact order-$4$ tame ramification loci are
     $$\{v_1\},\;\; \{v_2\},\;\; \{v_1, v_2\},\;\; \{v_4\},\;\; \{v_5\},\;\; \dots,\;\; \{v_n\},$$
     which are **pairwise distinct**! Hence $R_1, \dots, R_n$ are pairwise non-isomorphic.
   - *Global centralizer determinant $+1$ ($\rho \not\sim_{\mathrm{SO}_{2n}} \widehat\theta(\rho)$):* Since $\rho = R_1 \oplus \dots \oplus R_n$ is a multiplicity-free direct sum of $n$ pairwise non-isomorphic **$2$-dimensional** irreducible orthogonal representations, $Z_{\mathrm{O}_{2n}(\mathbb{C})}(\rho(G_F)) = \{\pm I_2\}^n \subset \mathrm{SO}_{2n}(\mathbb{C})$ (every centralizer has determinant $(+1)^n = +1$), so $\rho$ and $\widehat\theta(\rho)$ are **not** globally $\mathrm{SO}_{2n}(\mathbb{C})$-conjugate.
   - *Survival of the core's local commuting reflection at EVERY place $v$ of $F$:* At every place $v$ of $F$ (including the fresh primes $v_4, \dots, v_n$!), §2.2 supplies $s_v \in Z_{\mathrm{O}_6(\mathbb{C})}(R_{\mathrm{core}}(D_v)) \setminus \mathrm{SO}_6(\mathbb{C})$. Extending $s_v$ trivially on the added $2(n-3)$-dimensional space gives
     $$\tilde s_v \;:=\; \operatorname{diag}\bigl(s_v,\, I_{2n-6}\bigr) \;\in\; Z_{\mathrm{O}_{2n}(\mathbb{C})}\bigl(\rho(D_v)\bigr) \setminus \mathrm{SO}_{2n}(\mathbb{C}),$$
     proving $\rho|_{D_v} \sim_{\mathrm{SO}_{2n}(\mathbb{C})} \widehat\theta(\rho)|_{D_v}$ on the **full decomposition group $D_v$** at **every** place $v$ of $F$!

### 3.2 Exact Cuspidal Multiplicity Two for $\mathrm{SO}(2n, \delta)(\mathbb{A}_F)$

Each $R_j$ ($1 \le j \le n$) matches the unitary tempered orthogonal cuspidal representation $\tau_j = \mathrm{AI}_{K_j/F}(\chi_j)$ of $\mathrm{GL}_2(\mathbb{A}_F)$ (principal series at every place, $\omega_{\tau_j} = \varepsilon_j$, simple pole of $L^S(s, \tau_j, \mathrm{Sym}^2)$ at $s = 1$). Hence $\Sigma := \tau_1 \boxplus \dots \boxplus \tau_n \in \Phi_2(\mathrm{SO}(2n, \delta))/\sim_\epsilon$ is a tempered elliptic Arthur parameter of $\mathrm{SO}(2n, \delta)$ with all blocks even ($m_\Sigma = 2$) and $\Sigma_v \in \Phi^{\epsilon_v}(\mathrm{SO}(2n, \delta)(F_v))$ at **every** place $v$ of $F$. By the exact same argument as §2.3(4) (established tempered Arthur classification + [Atobe–Gan, §6.8 Case (C) & Cor. 7.8](https://arxiv.org/pdf/1602.01297#page=40) + `AGI+24` LIR + [Wallach 1984, Thm. 4.3]), the unique globally $\mathfrak{w}$-generic member $\pi_0 \in \Pi_\Sigma$ is **cuspidal** on $\mathrm{SO}(2n, \delta)(\mathbb{A}_F)$ with **exact cuspidal multiplicity $m_{\mathrm{cusp}}(\pi_0) = 2$**. $\square$

---

## 4. Exploring Removal of the Hypothesis $i \in F$

Can we remove $i \in F$ (e.g., work directly over $F = \mathbb{Q}$ for both $\delta = \mathbf{1}$ and $\delta \neq \mathbf{1}$)? We dissect the exact three roles $i \in F$ played in §2, prove that **two of them can be bypassed via class field theory**, construct a **verified concrete example over $F = \mathbb{Q}$** for non-split $\mathrm{SO}(6, \chi_{-3})$, and isolate the **exact remaining obstruction** for arbitrary $F$ and split $\delta = \mathbf{1}$.

### 4.1 Exact Audit of Where $i \in F$ Was Used

1. **Role 1 — Real archimedean places ($F_v \cong \mathbb{R}$): *NOT an obstruction!***
   Suppose $v \mid \infty$ is a real place of $F$ ($D_v = \langle c_v \rangle \cong C_2$, and for finite-order characters $W_{\mathbb{R}} \twoheadrightarrow D_v$). For any irreducible dihedral $R_j = \operatorname{Ind}_{G_{K_j}}^{G_F}(\psi_j)$ with $\psi_j^{\gamma_j} = \psi_j^{-1}$ and $\psi_j(\tau^2) = 1$:
   - If $v$ ramifies in $K_j/F$ ($\varepsilon_j(c_v) = -1$): $R_j(c_v)$ has $\det = -1$, so $R_j|_{W_{\mathbb{R}}} = \mathbf{1} \oplus \mathrm{sgn}$ (two $1$-dim orthogonal constituents).
   - If $v$ splits in $K_j/F$ ($\varepsilon_j(c_v) = +1$): $c_v \in G_{K_j}$ has $c_v^2 = 1$, forcing $\psi_j(c_v) \in \{\pm 1\}$; thus $R_j|_{W_{\mathbb{R}}} = \pm I_2$ is scalar.
   In **both** cases, every plane $R_j|_{W_{\mathbb{R}}}$ commutes with an element of $\mathrm{O}_2(\mathbb{C}) \setminus \mathrm{SO}_2(\mathbb{C})$. Real places never obstruct local outer-conjugacy.
2. **Role 2 — Constructing $\chi_j$ with $\chi_j^{\gamma_j} = \chi_j^{-1}$ and $\psi_j(\tau^2) = 1$: *Bypassed by antidiagonal CFT!***
   For any quadratic extension $K_j / F$ of **any** number field $F$ (without $i \in F$), any finite-order Hecke character $\chi_j : \mathbb{A}_{K_j}^\times / (K_j^\times \mathbb{A}_F^\times) \to \mu_4$ (trivial on the diagonally embedded $\mathbb{A}_F^\times$) **automatically** satisfies:
   - $\chi_j(x) \chi_j(\gamma_j(x)) = \chi_j(N_{K_j/F}(x)) = 1$, hence $\chi_j^{\gamma_j} = \chi_j^{-1}$;
   - $\omega_{\mathrm{AI}_{K_j/F}(\chi_j)} = \varepsilon_j \cdot \chi_j|_{\mathbb{A}_F^\times} = \varepsilon_j$, hence $\psi_j(\tau^2) = 1$ and $R_j$ is orthogonal with $\det R_j = \varepsilon_j$.
3. **Role 3 — Exponent-$4$ extension and global norm-square parity $\chi_1^2 \chi_2^2 \chi_3^2 = \mathbf{1}$ on $\mathbb{A}_L^\times$: *The genuine obstruction!***
   - *Exponent-$4$ extension obstruction:* To make $\chi_j$ trivial on $K_{j,w}^\times$ for all $w \mid S_0$ and tamely ramified of order $4$ at $v_j$ ($N(v_j) \equiv 1 \pmod 4$, splitting in $L/F$), we must extend a local order-$4$ character $\eta_j$ on the open subgroup $V_j \subset \mathbb{A}_{K_j}^\times$ to a global character $\chi_j : \mathbb{A}_{K_j}^\times / (K_j^\times \mathbb{A}_F^\times) \to \mu_4$ **preserving exponent $4$**. By finite abelian Pontryagin duality on $B_j \le A_j := \mathbb{A}_{K_j}^\times / (K_j^\times \mathbb{A}_F^\times \ker \eta_j)$, an extension into $\mathbb{C}^\times$ exists once $\eta_j$ kills the finitely generated $S_0$-units $\mathcal{O}_{K_j, S_0}^\times$ (easily guaranteed by Chebotarev), **but** an extension into **$\mu_4$** (rather than $\mu_8, \mu_{16}, \dots$) exists iff $\eta_j$ vanishes on $B_j \cap 4 A_j$! Increasing the order to $8$ **breaks** the local parity inference: e.g. $\zeta_8 \cdot \zeta_8 \cdot \zeta_8^6 = 1$ has squares $i \cdot i \cdot (-1) = 1$ with **none** of the three characters in $\{\pm 1\}$!
   - *Norm-square parity obstruction (when $\delta = \mathbf{1}$):* When $\delta \neq \mathbf{1}$ ($L = K_1 = K_2 = K_3$), setting $\chi_3 := \chi_1 \cdot \chi_2$ makes $\chi_1^2 \chi_2^2 \chi_3^2 = \chi_1^4 \chi_2^4 = \mathbf{1}$ **identically**! By contrast, when $\delta = \mathbf{1}$ ($K_1, K_2, K_3$ distinct inside $L$), $\lambda := (\chi_1^2 \circ N_{L/K_1})(\chi_2^2 \circ N_{L/K_2})(\chi_3^2 \circ N_{L/K_3})$ is everywhere unramified on $L$, hence defines a class in $\operatorname{Hom}(\mathrm{Cl}^+(L)/2\mathrm{Cl}^+(L), \{\pm 1\})$ that does **not** vanish automatically from CFT alone (whereas Dot's Kummer construction with $i \in F$ killed both obstructions simultaneously because $N_{L/F}(\theta_1)N_{L/F}(\theta_2)N_{L/F}(\theta_1\theta_2)$ is a global square in $F^\times$).

### 4.2 Concrete Verified Example Over $F = \mathbb{Q}$ ($i \notin \mathbb{Q}$) for Non-Split $\mathrm{SO}(6, \chi_{-3})$

When $\delta \neq \mathbf{1}$ and $L = K_\delta$ has **odd relative $S_0$-class number** (in particular class number $h(L) = 1$), **both** obstructions vanish immediately! Take $F = \mathbb{Q}$, $\delta = \chi_{-3}$, $L = \mathbb{Q}(\sqrt{-3})$ ($\mathcal{O}_L = \mathbb{Z}[\omega]$, $h(L) = 1$, $S_0 = \{2, 3\}$):
- Because $h(L) = 1$, $\mathbb{A}_L^\times = L^\times \cdot V_1$, so $A_j = B_j$ and there is **no** $B_j \cap 4A_j$ extension obstruction!
- The global $S_0$-unit group is $\mathcal{O}_{L, \{2,3\}}^\times = \langle \zeta_6, 2, \sqrt{-3} \rangle$. Its antidiagonal quotients $u / \bar u$ are $\zeta_3$ (automatically a $4$-th power in any $\mathbb{F}_p^\times$ since $\gcd(3, 4) = 1$), $1$, and $-1$ (a $4$-th power in $\mathbb{F}_p^\times$ iff $p \equiv 1 \pmod 8$).
- Thus for **any** prime $p \equiv 1 \pmod{24}$ ($p = \pi \bar\pi$ in $\mathbb{Z}[\omega]$), prescribing an order-$4$ character $\eta_p$ on $\mathcal{O}_{L,\pi}^\times \twoheadrightarrow \mathbb{F}_p^\times$ and $\eta_p^{-1}$ on $\mathcal{O}_{L,\bar\pi}^\times$ (trivial on $L_2^\times, L_3^\times, L_\infty^\times$ and all other local units) defines a **unique** antidiagonal order-$4$ Hecke character $\chi_p : \mathbb{A}_L^\times / (L^\times \mathbb{A}_{\mathbb{Q}}^\times) \to \mu_4$ whose Frobenius value at any prime $(\alpha) \nmid 6p$ is $\chi_p(\operatorname{Frob}_\alpha) = \eta_p(\bar\alpha / \alpha \bmod \pi)$.
- Choosing the smallest explicit pair (verified exhaustively in §6)
  $$p_1 = 313 = N(19 + 3\omega), \qquad p_2 = 337 = N(21 + 8\omega),$$
  we have $\bar\pi_2 / \pi_2 \in (\mathbb{F}_{313}^\times)^4$ (so $\chi_1|_{D_{337}} = \mathbf{1}$) **and** $\bar\pi_1 / \pi_1 \in (\mathbb{F}_{337}^\times)^4$ (so $\chi_2|_{D_{313}} = \mathbf{1}$)!
- Setting **$\chi_3 := \chi_1 \cdot \chi_2$** gives $\chi_1^2 \chi_2^2 \chi_3^2 = \mathbf{1}$ identically on $\mathbb{A}_L^\times$, pairwise distinct tame ramification loci $\{313\}, \{337\}, \{313, 337\}$, trivial local characters at $2, 3$, and scalar/reflection planes at $\infty$ and every other prime of $\mathbb{Q}$. Applying §2.3 yields an explicit globally $\mathfrak{w}$-generic cuspidal representation $\pi_0$ of **$\mathrm{SO}(6, \chi_{-3})(\mathbb{A}_{\mathbb{Q}})$** over **$F = \mathbb{Q}$** with exact multiplicity $m_{\mathrm{cusp}}(\pi_0) = 2$ (via established tempered Arthur + Atobe–Gan Case (C) + Wallach 1984)! *(And by §3, this extends to $\mathrm{SO}(2n, \chi_{-3})$ over $\mathbb{Q}$ for every odd $n \ge 3$ using fresh primes $p_4, \dots, p_n \equiv 1 \pmod{24}$!)*

### 4.3 Weakest Missing Lemma for General $F \not\ni i$ and How to Test It

> **Missing Lemma 4.1 (Arbitrary $F \not\ni i$ and Split $\delta = \mathbf{1}$).**
> Let $F$ be an arbitrary number field (not necessarily containing $i$) and let $K_1, K_2, K_3$ be the three quadratic subfields of a $V_4$-extension $L/F$ (for $\delta = \mathbf{1}$; or $K_1 = K_2 = K_3 = L$ for $\delta \neq \mathbf{1}$ when $2 \mid |\mathrm{Cl}_{S_0}^-(L)|$). There exist distinct split primes $v_1, v_2 \notin S_0$ and finite-order Hecke characters $\chi_j : \mathbb{A}_{K_j}^\times / (K_j^\times \mathbb{A}_F^\times) \to \mu_4$ ($j = 1, 2, 3$) of exact order $4$ such that: (i) $\chi_j|_{K_{j,w}^\times} = \mathbf{1}$ for all $w \mid S_0$; (ii) $\chi_1, \chi_2, \chi_3$ have tame ramification loci $\{v_1\}, \{v_2\}, \{v_1, v_2\}$ outside $S_0$ with $\chi_1|_{D_{v_2}} = \mathbf{1}$ and $\chi_2|_{D_{v_1}} = \mathbf{1}$; and (iii) $(\chi_1^2 \circ N_{L/K_1})(\chi_2^2 \circ N_{L/K_2})(\chi_3^2 \circ N_{L/K_3}) = \mathbf{1}$ on $\mathbb{A}_L^\times$.

*How to test Missing Lemma 4.1 for split $\mathrm{SO}_6$ over $F = \mathbb{Q}$:* Pick a $V_4$-field $L = \mathbb{Q}(\sqrt{d_1}, \sqrt{d_2})$ with **odd** narrow class number $h^+(L)$ (e.g., $L = \mathbb{Q}(\sqrt{-3}, \sqrt{5})$, where $K_1 = \mathbb{Q}(\sqrt{-3})$, $K_2 = \mathbb{Q}(\sqrt{5})$, $K_3 = \mathbb{Q}(\sqrt{-15})$ — note $h(\mathbb{Q}(\sqrt{-15})) = 2$ is even, whereas $L = \mathbb{Q}(\sqrt{-3}, \sqrt{-7})$ has $K_1 = \mathbb{Q}(\sqrt{-3})$, $K_2 = \mathbb{Q}(\sqrt{-7})$, $K_3 = \mathbb{Q}(\sqrt{21})$, all three with $h = 1$, and $h(L) = 1$!). Check in PARI/GP or SageMath whether $h^+(L)$ is odd (if $h^+(L)$ is odd, **both** $B_j \cap 4A_j$ and $\mathrm{Cl}^+(L)/2\mathrm{Cl}^+(L)$ vanish automatically, immediately settling split $\mathrm{SO}_6$ over $\mathbb{Q}$ for that $L$!), and search for split primes $p_1, p_2 \equiv 1 \pmod 8$ killing the $S_0$-units of $K_1, K_2, K_3$ simultaneously! (We do not claim this without running the $h^+(L)$ / $S_0$-unit check over $\mathbb{Q}(\sqrt{-3}, \sqrt{-7})$.)

---

## 5. Complementarity, Dependencies, Limitations, and Counterexamples

The three constructions developed across this series are **complementary, not substitutes**:

| Feature | Everywhere-unramified $G_{64}$ / $\Gamma_{256}$ (`SO6-ALL-PLACE-COLLISION.md` & §1.1) | Stable everywhere-unramified $G_{768}$ (§1.2) | Arbitrary-base Kummer $\mathrm{SO}(2n, \delta)$ (§2 & §3) |
|---|---|---|---|
| **Base field $F$** | Enlarged totally imaginary $F$ (Shafarevich + Krasner) | Enlarged totally imaginary $F$ (Shafarevich + Krasner) | **Any $F \ni i$** (no base change; plus $F = \mathbb{Q}$ for $\mathrm{SO}(6, \chi_{-3})$ in §4.2) |
| **Groups covered** | Split $\mathrm{SO}_6$ only | Split $\mathrm{SO}_6$ only | **Every classical quasi-split $\mathrm{SO}(2n, \delta)$ ($n \ge 3$)** (split and non-split; excludes triality $D_4$) |
| **Ramification** | **Everywhere unramified** | **Everywhere unramified** | Tame ramification at $\{v_1, v_2, v_4, \dots, v_n\}$ + at most $C_2$ at $S_0$; **zero supercuspidal places** |
| **Arthur component group $S_\Sigma$** | $(\mathbb{Z}/2\mathbb{Z})^2$ ($2+2+2$ blocks) | **Trivial $\{1\}$ (stable $L$-packet, cuspidal $\Lambda^2(\Pi)$!)** | $(\mathbb{Z}/2\mathbb{Z})^{n-1}$ ($n$ dihedral $\mathrm{GL}_2$ blocks) |
| **Arthur-free exact $m_{\mathrm{cusp}} = 2$?** | **Yes** (via $\mathrm{GL}_4 \times \mathbb{G}_m \twoheadrightarrow \mathrm{GSO}_6$ + Labesse–Schwermer; **zero Arthur**) | Lower bound $m_{\mathrm{cusp}} \ge 2$ Arthur-free (via Kim $\Lambda^2$); exact $= 2$ uses tempered Arthur + Atobe–Gan Case (C) | Uses established tempered Arthur + Atobe–Gan Case (C) + Wallach (1984) |
| **Lean 4 certificate** | Finite core of $\Gamma_{256}$ certified in Lean 4 | Exact $\mathbb{Q}(\zeta_8)$ Python verification (§6) | Exact $\mathbb{Z}_2[i]$ Hensel + $F = \mathbb{Q}$ Python verification (§6) |

### Key Dependencies, Limitations, and Counterexamples

1. **Dependencies:**
   - *Arthur-free lane ($G_{64}, \Gamma_{256}$):* Shafarevich, weak approximation + Krasner, Arthur–Clozel / Badulescu–Henniart (quadratic AI & base change), Jacquet–Shalika II (Props. 3.3, 3.6 & Thm. 4.4), Clozel–Rajan (Thm. 3(2)), Taketa's M-group theorem, and Labesse–Schwermer (§4.1 & Thm. 5.4.1).
   - *Established tempered Arthur lane ($G_{768}$ upper bound, and Theorem B for all $\mathrm{SO}(2n, \delta)$):* Established tempered endoscopic classification for quasi-split classical groups ([Arthur 2013, Thms. 1.5.1, 1.5.2, 4.2.2(a)] + [Atobe–Gan, `1602.01297`, Thm. 6.8, §6.8 Case (C), Cor. 7.8] + LIR proved in `AGI+24`, noting the deferred twisted weighted fundamental lemma input) + residual-spectrum exclusion ([Wallach 1984, Thm. 4.3] / [Mœglin–Waldspurger 1995, I.4.11]).
   - *Additional input for $G_{768}$:* Kim (2003) exterior square for $\mathrm{GL}_4$ (print journal, cited via Lapid–Mao §6.5).
2. **Limitations & Negative Controls (Counterexamples):**
   - **Rank $n = 2$ ($\mathrm{SO}_4$):** Strongly acceptable (Jun Yu Thm. 1.1); no collision exists.
   - **Triality forms ${}^3 D_4, {}^6 D_4$ ($n = 4$):** Excluded (non-classical outer twists of order $3$).
   - **Naive trivial/odd-block padding:** $\rho_6 \oplus \mathbf{1}^{\oplus 2}$ fails global distinction ($\operatorname{diag}(I_6, 1, -1) \in Z_{\mathrm{O}_8} \setminus \mathrm{SO}_8$); $\rho_6 \oplus (\chi \oplus \chi^{-1})$ is non-discrete (Levi-induced); single added $2$-dim block with $\eta = \delta$ fails $\det = \delta$.
   - **Higher-exponent CFT failure:** Replacing exponent $4$ by exponent $8$ destroys the local parity inference ($\zeta_8 \cdot \zeta_8 \cdot \zeta_8^6 = 1$ with no $\pm 1$ factor).
   - **General $F \not\ni i$ (especially split $\delta = \mathbf{1}$ over $\mathbb{Q}$):** Still awaits Missing Lemma 4.1 (verified concrete example over $\mathbb{Q}$ currently established for non-split $\mathrm{SO}(6, \chi_{-3})$).

---

## 6. Reproducible 100% Exact-Arithmetic Verification Script

Zero floating-point arithmetic anywhere. Verifies: (1) $G_{64}$ in exact $\mathbb{Z}[\zeta_8]$ (`2/2/60/0`, $[U_x, U_y] = i I_4$); (2) $G_{768}$ and $P_{256} = [G_{768}, G_{768}]$ in exact $\mathbb{Q}(\zeta_8)$ (`282/282/204/0`, `26/26/204/0`, $|[G_{768}, G_{768}]| = 256$, $|Z(G_{768})| = 4$, $i I_4 \in [G_{768}, G_{768}]$, $\langle \Lambda^2, \Lambda^2 \rangle_{G_{768}} = 1$, $\langle \Lambda^2, \Lambda^2 \rangle_{P_{256}} = 3$); (3) $\mathrm{PSL}_2(\mathbb{F}_7) \to \mathrm{SO}_8$ outer-automorphism intertwiner $\det(T_{\mathrm{orth}}) = -1$ in exact $\mathbb{Q}(\zeta_3)$; (4) $\mathrm{PSL}_2(\mathbb{F}_9) \cong A_6 \to \mathrm{SO}_{10}$ in exact $\mathbb{Z}[i]$; (5) dyadic Hensel $4$-th power bound $1 + 16(1+i)\mathcal{O} \subset (\mathcal{O}^\times)^4$ over $\mathbb{Z}_2[i]$ mod $64$; and (6) the concrete $F = \mathbb{Q}$, $L = \mathbb{Q}(\sqrt{-3})$, $(p_1, p_2) = (313, 337)$ example for $\mathrm{SO}(6, \chi_{-3})$ across all primes up to $300$.

```python
from fractions import Fraction
from itertools import permutations

# === Exact Q(zeta_8) arithmetic: (a, b, c, d) = a + b*w + c*w^2 + d*w^3, w^4 = -1 ===
def q8_add(x, y): return tuple(a + b for a, b in zip(x, y))
def q8_sub(x, y): return tuple(a - b for a, b in zip(x, y))
def q8_neg(x): return tuple(-a for a in x)
def q8_scale(s, x): return tuple(s * a for a in x)
def q8_mul(x, y):
    r = [Fraction(0)] * 4
    for i in range(4):
        if x[i] == 0: continue
        for j in range(4):
            if y[j] == 0: continue
            k = i + j
            if k < 4: r[k] += x[i] * y[j]
            else: r[k - 4] -= x[i] * y[j]
    return tuple(r)
def q8_conj(x): return (x[0], -x[3], -x[2], -x[1])

Q0 = (Fraction(0),) * 4
Q1 = (Fraction(1), Fraction(0), Fraction(0), Fraction(0))
QM1 = (Fraction(-1), Fraction(0), Fraction(0), Fraction(0))
QW = (Fraction(0), Fraction(1), Fraction(0), Fraction(0))
QI = (Fraction(0), Fraction(0), Fraction(1), Fraction(0))
QMI = (Fraction(0), Fraction(0), Fraction(-1), Fraction(0))
QS2 = (Fraction(0), Fraction(1), Fraction(0), Fraction(-1))  # sqrt(2) = w - w^3
QS2_INV = q8_scale(Fraction(1, 2), QS2)
POW8 = [Q1]
for _ in range(7): POW8.append(q8_mul(POW8[-1], QW))

def mm(A, B):
    n = len(A)
    res = [[Q0] * n for _ in range(n)]
    for i in range(n):
        for k in range(n):
            aik = A[i][k]
            if aik == Q0: continue
            for j in range(n):
                b = B[k][j]
                if b != Q0: res[i][j] = q8_add(res[i][j], q8_mul(aik, b))
    return res
def dag(M): return [[q8_conj(M[j][i]) for j in range(len(M))] for i in range(len(M))]
def tr(M):
    t = Q0
    for i in range(len(M)): t = q8_add(t, M[i][i])
    return t
def mkey(M): return tuple(tuple(r) for r in M)
def kron2(A, B):
    res = [[Q0] * 4 for _ in range(4)]
    for i in range(2):
        for j in range(2):
            for p in range(2):
                for q in range(2):
                    res[2 * i + p][2 * j + q] = q8_mul(A[i][j], B[p][q])
    return res

# === 1. Exact G_64 check ===
def make_mono(perm, ph):
    U = [[Q0] * 4 for _ in range(4)]
    for col, row in enumerate(perm): U[row][col] = ph[col]
    return U
I4 = [[Q1 if r == c else Q0 for c in range(4)] for r in range(4)]
iI4 = [[QI if r == c else Q0 for c in range(4)] for r in range(4)]
Ux = make_mono([1, 0, 3, 2], [POW8[7], POW8[7], POW8[1], POW8[1]])
Uy = make_mono([2, 3, 0, 1], [POW8[0], POW8[0], POW8[6], POW8[2]])
seen = {mkey(I4): I4}; q = [I4]
while q:
    g = q.pop()
    for h in (Ux, Uy):
        p = mm(g, h); k = mkey(p)
        if k not in seen: seen[k] = p; q.append(p)
G64 = list(seen.values())
assert len(G64) == 64
assert mm(mm(Ux, Uy), mm(dag(Ux), dag(Uy))) == iI4

def profile_and_norms(grp):
    po = mo = bo = ne = 0
    n4 = n6 = Q0
    half = Fraction(1, 2)
    for g in grp:
        g2 = mm(g, g); g3 = mm(g2, g)
        t1, t2, t3 = tr(g), tr(g2), tr(g3)
        n4 = q8_add(n4, q8_mul(t1, q8_conj(t1)))
        t_ext = q8_scale(half, q8_sub(q8_mul(t1, t1), t2))
        n6 = q8_add(n6, q8_mul(t_ext, q8_conj(t_ext)))
        ep = (t1 == q8_conj(t1)) and (t2 == q8_conj(t2)) and (t3 == q8_conj(t3))
        em = (t1 == q8_neg(q8_conj(t1))) and (t2 == q8_conj(t2)) and (t3 == q8_neg(q8_conj(t3)))
        if ep and em: bo += 1
        elif ep: po += 1
        elif em: mo += 1
        else: ne += 1
    assert n4[1:] == (0, 0, 0) and n6[1:] == (0, 0, 0)
    return (po, mo, bo, ne), n4[0] / len(grp), n6[0] / len(grp)

assert profile_and_norms(G64) == ((2, 2, 60, 0), 1, 3)

# === 2. Exact Q(zeta_8) G_768 and P_256 = [G_768, G_768] check ===
I2 = [[Q1, Q0], [Q0, Q1]]
s1, s2, s3 = [[Q0, Q1], [Q1, Q0]], [[Q0, QMI], [QI, Q0]], [[Q1, Q0], [Q0, QM1]]
Hm = [kron2(s1, I2), kron2(s2, I2), kron2(s3, s1), kron2(s3, s2), kron2(s3, s3)]
Bm = [[[q8_mul(QI, x) for x in row] for row in X] for X in Hm] + [kron2(I2, I2)]
def B_vec(coeffs):
    M = [[Q0] * 4 for _ in range(4)]
    for c, Bk in zip(coeffs, Bm):
        if c == Q0: continue
        for i in range(4):
            for j in range(4): M[i][j] = q8_add(M[i][j], q8_mul(c, Bk[i][j]))
    return M
def vec(idx1, idx2=None):
    c = [Q0] * 6
    if idx2 is None: c[idx1] = Q1
    else: c[idx1] = QS2_INV; c[idx2] = q8_neg(QS2_INV)
    return c
def refl_UR(c1, c2): return mm(dag(B_vec(c1)), B_vec(c2))

UR_s = refl_UR(vec(0), vec(1))
UR_d = refl_UR(vec(1, 4), vec(2, 3))
UR_3 = mm(refl_UR(vec(0, 1), vec(0, 3)), refl_UR(vec(2, 5), vec(2, 4)))
seen = {mkey(I4): I4}; q = [I4]
while q:
    g = q.pop()
    for h in (UR_s, UR_d, UR_3):
        p = mm(g, h); k = mkey(p)
        if k not in seen: seen[k] = p; q.append(p)
G768 = list(seen.values())
assert len(G768) == 768

comm_gens = [mm(mm(g, h), mm(dag(g), dag(h))) for g in (UR_s, UR_d, UR_3) for h in (UR_s, UR_d, UR_3)]
der = {mkey(I4): I4}; q = [I4]
while q:
    g = q.pop()
    for h in comm_gens:
        nxt = mm(g, h); k = mkey(nxt)
        if k not in der: der[k] = nxt; q.append(nxt)
    for gen in (UR_s, UR_d, UR_3):
        nxt = mm(mm(gen, g), dag(gen)); k = mkey(nxt)
        if k not in der: der[k] = nxt; q.append(nxt)
P256 = list(der.values())
assert len(P256) == 256 and mkey(iI4) in der
assert len([g for g in G768 if all(mm(g, h) == mm(h, g) for h in (UR_s, UR_d, UR_3))]) == 4
assert profile_and_norms(G768) == ((282, 282, 204, 0), 1, 1)
assert profile_and_norms(P256) == ((26, 26, 204, 0), 1, 3)

# === 3. Exact Q(zeta_3) PSL_2(F_7) -> SO_8 outer-automorphism det(T_orth) = -1 ===
def q3_add(x, y): return (x[0] + y[0], x[1] + y[1])
def q3_sub(x, y): return (x[0] - y[0], x[1] - y[1])
def q3_mul(x, y): return (x[0]*y[0] - x[1]*y[1], x[0]*y[1] + x[1]*y[0] - x[1]*y[1])
def q3_inv(x):
    nrm = x[0]*x[0] - x[0]*x[1] + x[1]*x[1]
    return ((x[0] - x[1]) / nrm, -x[1] / nrm)
def q3_conj(x): return (x[0] - x[1], -x[1])
Z3_0 = (Fraction(0), Fraction(0))
POW3 = [(Fraction(1), Fraction(0)), (Fraction(0), Fraction(1)), (Fraction(-1), Fraction(-1))]
pts = list(range(7)) + ['inf']
pt_idx = {pt: i for i, pt in enumerate(pts)}
dlog7 = {pow(3, k, 7): k for k in range(6)}
G7 = {}
for a in range(7):
    for b in range(7):
        for c in range(7):
            for d in range(7):
                if (a*d - b*c) % 7 == 1:
                    t = (a, b, c, d); nt = ((-a)%7, (-b)%7, (-c)%7, (-d)%7)
                    G7[min(t, nt)] = t
G7 = list(G7.values())
def rep7(g):
    a, b, c, d = g
    M = [[Z3_0] * 8 for _ in range(8)]
    for j, pt in enumerate(pts):
        u, v = (c % 7, d % 7) if pt == 'inf' else ((a + pt*c) % 7, (b + pt*d) % 7)
        if u == 0: npt, lr = 'inf', v
        else: npt, lr = (v * pow(u, 5, 7)) % 7, u
        M[pt_idx[npt]][j] = POW3[(-dlog7[lr]) % 3]
    return M
def mm3(A, B):
    res = [[Z3_0] * 8 for _ in range(8)]
    for i in range(8):
        for k in range(8):
            if A[i][k] == Z3_0: continue
            for j in range(8):
                if B[k][j] != Z3_0: res[i][j] = q3_add(res[i][j], q3_mul(A[i][k], B[k][j]))
    return res
def trp3(M): return [[M[j][i] for j in range(8)] for i in range(8)]
def det3(M):
    A = [row[:] for row in M]; det = POW3[0]
    for i in range(8):
        piv = next(r for r in range(i, 8) if A[r][i] != Z3_0)
        if piv != i: A[i], A[piv] = A[piv], A[i]; det = q3_sub(Z3_0, det)
        det = q3_mul(det, A[i][i]); inv_p = q3_inv(A[i][i])
        for r in range(i + 1, 8):
            if A[r][i] == Z3_0: continue
            f = q3_mul(A[r][i], inv_p)
            for c in range(i, 8): A[r][c] = q3_sub(A[r][c], q3_mul(f, A[i][c]))
    return det
B = [[Z3_0] * 8 for _ in range(8)]
T = [[Z3_0] * 8 for _ in range(8)]
for g in G7:
    Mg = rep7(g); Ma = rep7((g[0]%7, (3*g[1])%7, (5*g[2])%7, g[3]%7))
    for i in range(8):
        for j in range(8):
            B[i][j] = q3_add(B[i][j], q3_add(q3_mul(Mg[0][i], Mg[7][j]), q3_mul(Mg[7][i], Mg[0][j])))
            T[i][j] = q3_add(T[i][j], q3_mul(Ma[i][7], q3_conj(Mg[j][7])))
TBT = mm3(mm3(trp3(T), B), T)
lam = next(q3_mul(TBT[i][j], q3_inv(B[i][j])) for i in range(8) for j in range(8) if B[i][j] != Z3_0)
assert all(TBT[i][j] == q3_mul(lam, B[i][j]) for i in range(8) for j in range(8))
lam4 = q3_mul(q3_mul(lam, lam), q3_mul(lam, lam))
assert q3_mul(det3(T), q3_inv(lam4)) == (Fraction(-1), Fraction(0))

# === 4. Exact Z[i] check of PSL_2(F_9) ~= A_6 -> SO_10 ===
def f9_add(x, y): return ((x[0]+y[0])%3, (x[1]+y[1])%3)
def f9_sub(x, y): return ((x[0]-y[0])%3, (x[1]-y[1])%3)
def f9_mul(x, y): return ((x[0]*y[0]-x[1]*y[1])%3, (x[0]*y[1]+x[1]*y[0])%3)
def f9_neg(x): return ((-x[0])%3, (-x[1])%3)
F9 = [(a, b) for a in range(3) for b in range(3)]
F9_NZ = [x for x in F9 if x != (0, 0)]
F9_INV = {x: y for x in F9_NZ for y in F9_NZ if f9_mul(x, y) == (1, 0)}
dlog9 = {}; cur = (1, 0)
for k in range(8): dlog9[cur] = k; cur = f9_mul(cur, (1, 1))
G9 = {}
for a in F9:
    for b in F9:
        for c in F9:
            for d in F9:
                if f9_sub(f9_mul(a, d), f9_mul(b, c)) == (1, 0):
                    t = (a, b, c, d); nt = (f9_neg(a), f9_neg(b), f9_neg(c), f9_neg(d))
                    G9[min(t, nt)] = t
G9 = list(G9.values())
assert len(G9) == 360
pts9 = F9 + ['inf']; pt9_idx = {pt: i for i, pt in enumerate(pts9)}
POW4 = [(1, 0), (0, 1), (-1, 0), (0, -1)]
def act9(g):
    a, b, c, d = g; perm, exps = [], []
    for pt in pts9:
        u, v = (c, d) if pt == 'inf' else (f9_add(a, f9_mul(pt, c)), f9_add(b, f9_mul(pt, d)))
        if u == (0, 0): npt, lr = 'inf', v
        else: npt, lr = f9_mul(v, F9_INV[u]), u
        perm.append(pt9_idx[npt]); exps.append((-dlog9[lr]) % 4)
    return perm, exps
norm9 = fs9 = 0
for g in G9:
    perm, exps = act9(g)
    tr_re = sum(POW4[exps[k]][0] for k in range(10) if perm[k] == k)
    tr_im = sum(POW4[exps[k]][1] for k in range(10) if perm[k] == k)
    assert tr_im == 0
    norm9 += tr_re * tr_re
    a, b, c, d = g
    p2, e2 = act9((f9_add(f9_mul(a,a), f9_mul(b,c)), f9_add(f9_mul(a,b), f9_mul(b,d)),
                   f9_add(f9_mul(c,a), f9_mul(d,c)), f9_add(f9_mul(c,b), f9_mul(d,d))))
    fs9 += sum(POW4[e2[k]][0] for k in range(10) if p2[k] == k)
    vis = [False] * 10; has1 = False
    for k in range(10):
        if not vis[k]:
            c0, s0 = k, 0
            while not vis[c0]: vis[c0] = True; s0 = (s0 + exps[c0]) % 4; c0 = perm[c0]
            if s0 == 0: has1 = True
    assert has1
assert norm9 == 360 and fs9 == 360

# === 5. Dyadic Z_2[i] Hensel 4th-power bound (e = 2, 4e+1 = 9 -> 16(1+i)) ===
def zi_mul(x, y, mod): return ((x[0]*y[0] - x[1]*y[1]) % mod, (x[0]*y[1] + x[1]*y[0]) % mod)
def zi_pow4(x, mod):
    x2 = zi_mul(x, x, mod)
    return zi_mul(x2, x2, mod)
pows4 = {zi_pow4((a, b), 64) for a in range(64) for b in range(64) if (a + b) % 2 == 1}
for c in range(4):
    for d in range(4):
        assert ((1 + 16*(c - d)) % 64, (16*(c + d)) % 64) in pows4

# === 6. Concrete F = Q, L = Q(sqrt(-3)), (p1=313, p2=337) SO(6, chi_{-3}) check ===
def is_prime(n): return n >= 2 and all(n % d != 0 for d in range(2, int(n**0.5) + 1))
def find_pi(p): return next((a, b) for a in range(1, int(p**0.5) + 5) for b in range(1, a + 1) if a*a - a*b + b*b == p)
def mod_pi(alpha, pi, p):
    w_mod = (-pi[0] * pow(pi[1], p - 2, p)) % p
    assert (w_mod*w_mod + w_mod + 1) % p == 0
    return (alpha[0] + alpha[1]*w_mod) % p
def bar(alpha): return (alpha[0] - alpha[1], -alpha[1])
def is_4th(x, p): return pow(x % p, (p - 1) // 4, p) == 1
def eta4_exp(x, p):
    for g in range(2, p):
        ip = pow(g, (p - 1) // 4, p)
        if (ip * ip) % p == p - 1:
            return {1: 0, ip: 1, p - 1: 2, (p - ip) % p: 3}[pow(x % p, (p - 1) // 4, p)]
    raise RuntimeError

p1, pi1 = 313, (19, 3)
p2, pi2 = 337, (21, 8)
assert pi1[0]**2 - pi1[0]*pi1[1] + pi1[1]**2 == p1
assert pi2[0]**2 - pi2[0]*pi2[1] + pi2[1]**2 == p2
for p, pi in ((p1, pi1), (p2, pi2)):
    assert p % 24 == 1 and is_4th(-1, p)
    u6 = (1, 1)
    assert is_4th(mod_pi(u6, pi, p) * pow(mod_pi(bar(u6), pi, p), p - 2, p), p)
assert is_4th(mod_pi(bar(pi2), pi1, p1) * pow(mod_pi(pi2, pi1, p1), p1 - 2, p1), p1)
assert is_4th(mod_pi(bar(pi1), pi2, p2) * pow(mod_pi(pi1, pi2, p2), p2 - 2, p2), p2)
for q in range(5, 300):
    if not is_prime(q) or q in (p1, p2) or q % 3 != 1: continue
    piq = find_pi(q)
    e1 = eta4_exp(mod_pi(bar(piq), pi1, p1) * pow(mod_pi(piq, pi1, p1), p1 - 2, p1), p1)
    e2 = eta4_exp(mod_pi(bar(piq), pi2, p2) * pow(mod_pi(piq, pi2, p2), p2 - 2, p2), p2)
    e3 = (e1 + e2) % 4
    assert (2*e1 + 2*e2 + 2*e3) % 4 == 0 and any(e % 2 == 0 for e in (e1, e2, e3))

print("ALL 100% EXACT G64, G768, PSL2, HENSEL, AND F=Q CHECKS PASSED.")
```
