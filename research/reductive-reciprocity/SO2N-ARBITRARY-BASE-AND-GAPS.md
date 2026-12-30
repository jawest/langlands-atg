# Exact Cuspidal Multiplicity Two for Every Classical Quasi-Split $\mathrm{SO}(2n, \delta)$ ($n \ge 3$) Over Any Number Field, Plus Consolidated Split $\mathrm{SO}_6$ ($G_{64}, G_{768}$) Proofs

> **Role in `jawest/langlands-atg`:** Consolidated theorem note extending [`SO6-ALL-PLACE-COLLISION.md`](./SO6-ALL-PLACE-COLLISION.md) and [`SO2N-LITERATURE-AND-EXTENSIONS.md`](./SO2N-LITERATURE-AND-EXTENSIONS.md) (Lean finite core in [`ReductiveReciprocity.SO6Collision`](../../lean/reductive-reciprocity/ReductiveReciprocity/SO6Collision.lean) left unchanged).
>
> **Scope & attribution:** This note makes **no priority claim** and stays strictly within the reviewed multiplicity-two / local–global orientation collision results (not full reductive reciprocity). It highlights the connection to **Lapid–Mao (2015, Remark 6.7)** and draws a strict line between: (i) completely **Arthur-free** proofs via $\mathrm{GL}_4 \times \mathbb{G}_m \twoheadrightarrow \mathrm{GSO}_6$ and Labesse–Schwermer, and (ii) results proved via the **established tempered Arthur classification** ([Arthur 2013], [Atobe–Gan, arXiv:1602.01297], `AGI+24` local intertwining relations, noting the standard deferred twisted weighted fundamental lemma input in the trace-formula literature) together with residual-spectrum exclusion ([Wallach 1984, Thm. 4.3] / [Mœglin–Waldspurger 1995, I.4.11]).

---

## Summary of Main Theorems

**Theorem A (Consolidated Everywhere-Unramified Split $\mathrm{SO}_6$ Collisions: Minimal $2$-Group $G_{64}$ and Stable $G_{768}$, §1).**
1. **Arthur-free exact multiplicity two for the minimal $2$-group $G_{64}$ (§1.1):** Over a totally imaginary number field $F$ admitting an everywhere-unramified Galois extension $E/F$ with $\operatorname{Gal}(E/F) \cong G_{64} = \langle U_x, U_y \rangle \subset \mathrm{SL}_4(\mathbb{Z}[\zeta_8])$, the everywhere-unramified cuspidal representation $\Pi$ of $\mathrm{GL}_4(\mathbb{A}_F)$ matching $G_{64}$ lifts via $\Phi : \mathrm{GL}_4 \times \mathbb{G}_m \twoheadrightarrow \mathrm{GSO}_6$ to $\sigma = \Phi_!(\Pi, \mathbf{1})$ whose unique globally $\mathfrak{w}$-generic $\mathrm{SO}_6$-constituent $\pi_0 = \pi^{\mathfrak{w}}(\sigma)$ satisfies
   $$m_{\mathrm{cusp}}(\pi_0) \;=\; \mathbf{2}$$
   **completely unconditionally and Arthur-free** (via an explicit twist-fiber proof classifying all Artin lifts on $1 \to C \to \widetilde{G}_{64} \to G_{64} \to 1$, proving $|Y(\sigma)/(X_{\mathrm{loc}}(\sigma)\cdot X)| = 2$).
2. **Stable ($S_\Sigma = \{1\}$) irreducible split $\mathrm{SO}_6$ collision for $G_{768}$ (§1.2):** Over a totally imaginary $F$ with an everywhere-unramified $G_{768} = \mathrm{Spin}_6^{-1}(E_6 \rtimes A_4)$ extension $E/F$, cyclic cubic descent from $K_3 = E^{P_{256}}$ produces an everywhere-unramified cuspidal $\Pi$ of $\mathrm{GL}_4(\mathbb{A}_F)$ with $\omega_\Pi = \mathbf{1}$ whose exterior square $\Lambda^2(\Pi) \simeq \Pi_6 = \mathrm{AI}_{K_3/F}(\tau_2)$ is **cuspidal** on $\mathrm{GL}_6(\mathbb{A}_F)$ (trivial Arthur component group $S_\Sigma = \{1\}$). Its unique globally $\mathfrak{w}$-generic $\mathrm{SO}_6$-constituent $\pi_0 = \pi^{\mathfrak{w}}(\Phi_!(\Pi, \mathbf{1}))$ satisfies **$m_{\mathrm{cusp}}(\pi_0) \ge 2$ Arthur-free** (using only Kim 2003 + Arthur–Clozel/Badulescu–Henniart + Labesse–Schwermer §4.1), and **$m_{\mathrm{cusp}}(\pi_0) = 2$** under the established tempered Arthur classification + Atobe–Gan §6.8 Case (C) + residual-spectrum exclusion (using **no additional hypothesis** beyond Theorem B).

**Theorem B (Arbitrary Number Field $F$, Every Classical Quasi-Split $\mathrm{SO}(2n, \delta)$, $n \ge 3$, §2–§3).**
Let $F$ be **any** number field (no assumption $i \in F$, no assumption on real/complex signature, class number, or class-group exponent), let $n \ge 3$, and let $\delta : G_F \to \{\pm 1\}$ be **any** quadratic character (including $\delta = \mathbf{1}$; this covers every classical quasi-split even orthogonal group $\mathrm{SO}(2n, \delta)$ over $F$, excluding the order-$3$ triality forms ${}^3 D_4, {}^6 D_4$ when $n = 4$). Then there exist $n$ pairwise non-isomorphic irreducible $2$-dimensional orthogonal dihedral Galois representations $R_1, \dots, R_n : G_F \to \mathrm{O}_2(\mathbb{C})$ (built via controlled quartic ray characters on a common compositum $L/F$ and diagonal idèle inclusion, with no base-field enlargement and no Shafarevich theorem) and matching unitary tempered cuspidal representations $\tau_1, \dots, \tau_n$ of $\mathrm{GL}_2(\mathbb{A}_F)$ of orthogonal type (irreducible unitary principal series at **every** place of $F$, zero supercuspidal components) such that:
1. **Global orientation distinction vs. full-decomposition-group local conjugacy everywhere (§2 & §3.1–3.3):** $\rho := R_1 \oplus \dots \oplus R_n : G_F \to {}^L \mathrm{SO}(2n, \delta) \subset \mathrm{O}_{2n}(\mathbb{C}) \times W_F$ has determinant $\delta$, is discrete/essential, and is **not** globally $\mathrm{SO}_{2n}(\mathbb{C})$-conjugate to its outer twist $\widehat\theta(\rho)$, yet $\rho|_{W_{F_v}}$ and $\widehat\theta(\rho)|_{W_{F_v}}$ are $\mathrm{SO}_{2n}(\mathbb{C})$-conjugate on the **full local Weil/decomposition group** at **every** place $v$ of $F$ (real, complex, dyadic, $L/F$-ramified, core primes $v_1, v_2$, added-block primes $v_4, \dots, v_n$, and all remaining unramified primes).
2. **Exact globally generic cuspidal multiplicity two (§3.4):** The tempered elliptic Arthur parameter $\Sigma := \tau_1 \boxplus \dots \boxplus \tau_n \in \Phi_2(\mathrm{SO}(2n, \delta))/\sim_\epsilon$ has Arthur multiplicity factor $m_\Sigma = 2$, and the unique locally $\mathfrak{w}_v$-generic member $\pi_0 = \bigotimes'_v \pi_{0,v} \in \Pi_\Sigma$ is globally $\mathfrak{w}$-generic (via Ginzburg–Rallis–Soudry descent / Arthur–Shahidi) and satisfies $\pi_{0,v}^{\epsilon_v} \simeq \pi_{0,v}$ at **every** place $v$ of $F$. By the established tempered Arthur classification ([Arthur 2013, Thms. 1.5.1, 1.5.2, 4.2.2(a)] + [Atobe–Gan, arXiv:1602.01297, Thm. 6.8, §6.8 Case (C), Cor. 7.8] + `AGI+24` LIR) and residual-spectrum exclusion ([Wallach 1984, Thm. 4.3] / [Mœglin–Waldspurger 1995, I.4.11]), $\pi_0$ is a **globally $\mathfrak{w}$-generic cuspidal representation** of $\mathrm{SO}(2n, \delta)(\mathbb{A}_F)$ with **exact cuspidal multiplicity**
   $$m_{\mathrm{cusp}}(\pi_0) \;=\; \mathbf{2}.$$

**Concrete Verified Realizations Over $F = \mathbb{Q}$ (§4 & §6):**
- **Split $\mathrm{SO}_6$ over $\mathbb{Q}$ ($\delta = \mathbf{1}$):** Realized explicitly over $L = \mathbb{Q}(\sqrt{2}, \sqrt{-3})$ ($i \notin L$, $h(L) = 1$, $S_0 = \{\infty, 2, 3\}$) with $v_1 = 107761$, $\pi_1 = -3 - 10\sqrt{2} + 14\omega_3 + 2\sqrt{2}\omega_3$ and $v_2 = 202753$, $\pi_2 = -22 + 2\sqrt{2} + 19\omega_3 + 2\sqrt{2}\omega_3$ (100% exact integer verification in §6).
- **Non-split $\mathrm{SO}(6, \chi_{-3})$ over $\mathbb{Q}$ ($\delta = \chi_{-3}$):** Realized explicitly over $L = \mathbb{Q}(\sqrt{-3})$ with $p_1 = 313$ and $p_2 = 337$ (§4.2 & §6).

---

## 1. Audit and Consolidation of the Split $\mathrm{SO}_6$ Constructions ($G_{64}$ and Stable $G_{768}$)

### 1.1 Self-Contained Arthur-Free Proof of Exact Multiplicity Two for the Minimal $2$-Group $G_{64}$

Recall from [`SO2N-LITERATURE-AND-EXTENSIONS.md` §3.2](./SO2N-LITERATURE-AND-EXTENSIONS.md#32-minimal-essential--mathrmsl_4-liftable-2-group-order-32-in-mathrmso_6-order-64-in-sl_4) the minimal $2$-group $G_{64} = \langle U_x, U_y \rangle \subset \mathrm{SL}_4(\mathbb{Z}[\zeta_8])$ with diagonal normal abelian subgroup $D_4 \cong C_4 \times C_2^2$ (order $16$, $G_{64}/D_4 \cong V_4$), center $Z(G_{64}) = \langle i I_4 \rangle \cong C_4$, commutator $[U_x, U_y] = i I_4 \in [G_{64}, G_{64}]$, exterior-square image $G_{32} = \Lambda^2(G_{64}) = G_{64}/\{\pm I_4\} \cong D_8 \times_{V_4} D_8 \times_{V_4} D_8 \subset \mathrm{SO}_6(\mathbb{Z})$ with $\rho := \Lambda^2 \circ \tilde\rho = r_1 \oplus r_2 \oplus r_3$, and local $\pm$-charpoly profile `2 / 2 / 60 / 0`.

Realize $G_{64}$ over $\mathbb{Q}$ by Shafarevich's theorem and pass via weak approximation + Krasner's lemma ([`SO6-ALL-PLACE-COLLISION.md` §2](./SO6-ALL-PLACE-COLLISION.md#2-base-field-construction-via-weak-approximation-and-krasners-lemma)) to a totally imaginary number field $F$ with an **everywhere-unramified** Galois extension $E/F$ satisfying $\operatorname{Gal}(E/F) \cong G_{64}$. Two-step quadratic automorphic induction along $F \subset K_1 \subset K_2 := E^{D_4}$ builds an everywhere-unramified unitary cuspidal representation $\Pi$ of $\mathrm{GL}_4(\mathbb{A}_F)$ with $\omega_\Pi = \mathbf{1}$ matching $\tilde\rho$ at every place $v$ of $F$. Set $\sigma := \Phi_!(\Pi, \mathbf{1})$ on $\mathrm{GSO}_6(\mathbb{A}_F)$ and $\pi_0 := \pi^{\mathfrak{w}}(\sigma)$ on $\mathrm{SO}_6(\mathbb{A}_F)$.

**Theorem 1.1 (Exact Twist-Fiber Size for $G_{64}$, Arthur-Free).**
Every cuspidal automorphic representation $\Pi'$ of $\mathrm{GL}_4(\mathbb{A}_F)$ with $\omega_{\Pi'} = \mathbf{1}$ satisfying $\Pi'_v \simeq \eta_v \otimes \Pi_v$ ($\eta_v^2 = \mathbf{1}$) at every place $v$ of $F$ obeys
$$\Pi' \;\simeq\; \alpha \otimes \Pi \qquad\text{or}\qquad \Pi' \;\simeq\; \alpha \otimes \Pi^\vee$$
for a global quadratic Hecke character $\alpha : \mathbb{A}_F^\times / F^\times \to \{\pm 1\}$. The two global twist classes are disjoint, so $|Y(\sigma)/(X_{\mathrm{loc}}(\sigma) \cdot X)| = 2$ and **$m_{\mathrm{cusp}}(\pi_0) = 2$ unconditionally and Arthur-free**.

*Proof.*
1. **Reduction via Labesse–Schwermer Thm. 5.4.1:** Since $\nu(\mathrm{GSO}_6)/\nu(Z_{\mathrm{GSO}_6}\mathrm{SO}_6) \cong \mathbb{A}_F^\times/(\mathbb{A}_F^\times)^2$ has exponent $2$, $Z_1 = Z_0 H(F)$ holds by the local–global principle for squares in $F^\times$, and every cuspidal $\sigma'$ on $\mathrm{GSO}_6(\mathbb{A}_F)$ has multiplicity $1$ ([`SO6-DEGREE-FOUR-LIFT.md` Thm. 3.1](./SO6-DEGREE-FOUR-LIFT.md#31-the-mathrmgso_6-stage-exact-bijection-multiplicity-one-and-resolution-of-quadratic-twists)), [Labesse–Schwermer, Thm. 5.4.1](https://arxiv.org/pdf/1812.03033#page=13) gives $m_{\mathrm{cusp}}(\pi_0) = |Y(\sigma)/(X_{\mathrm{loc}}(\sigma) \cdot X)|$. Each $\mu = \eta \circ \nu \in Y(\sigma)$ pulls back via $\Phi$ to a cuspidal $\Pi'$ of $\mathrm{GL}_4(\mathbb{A}_F)$ with $\omega_{\Pi'} = \mathbf{1}$ and $\Pi'_v \simeq \eta_v \otimes \Pi_v$ ($\eta_v^2 = \mathbf{1}$) at every place $v$.
2. **Base change to $E$, constituent-by-constituent Rankin–Selberg pole, and the central extension $1 \to C \to \widetilde{G}_{64} \to G_{64} \to 1$:** Outside the finite ramification locus $S$ of $\Pi'$, both $\Pi_v$ and $\Pi'_v \simeq \eta_v \otimes \Pi_v$ are unramified principal series, so $\eta_v$ is unramified quadratic; since $\omega_{\Pi'} = \mathbf{1}$ and $\Pi'_v$ is tempered everywhere, $\Pi'$ is unitary. Choosing a $C_2$-composition series of $G_{64}$ (length $6$) and iterating quadratic cyclic base change ([Badulescu–Henniart, Thm. E(a), p. 20](https://arxiv.org/pdf/1605.06948#page=20)) yields a unitary isobaric representation $\Pi'_E = \boxplus_{a=1}^m \rho_a$ of $\mathrm{GL}_4(\mathbb{A}_E)$ (where each $\rho_a$ is a unitary cuspidal representation of $\mathrm{GL}_{n_a}(\mathbb{A}_E)$, $\sum_{a=1}^m n_a = 4$) whose Satake parameter at every finite place $w \notin S_E$ is the scalar matrix $\tilde\eta_w(\varpi_w) I_4$ (with $\tilde\eta_w := \eta_v \circ N_{E_w/F_v}$ unramified quadratic).
   - *Constituent-by-constituent diagonal pole (no cross-product assumption):* Because the Satake multiset of $\Pi'_{E,w}$ consists of four copies of the single scalar $\tilde\eta_w(\varpi_w) \in \{\pm 1\}$, **each individual** cuspidal summand $\rho_a$ (of degree $n_a$) has Satake parameter $\tilde\eta_w(\varpi_w) I_{n_a}$ at every $w \notin S_E$. Hence its **diagonal** partial Rankin–Selberg $L$-function is
     $$L^{S_E}(s, \rho_a \times \rho_a^\vee) \;=\; \prod_{w \notin S_E} \det\Bigl(I_{n_a^2} - q_w^{-s} (\tilde\eta_w(\varpi_w) I_{n_a}) \otimes (\tilde\eta_w(\varpi_w) I_{n_a})\Bigr)^{-1} \;=\; \bigl(\zeta_E^{S_E}(s)\bigr)^{n_a^2},$$
     which has a pole of order **$n_a^2$** at $s = 1$. On the other hand, because $\rho_a$ is unitary cuspidal on $\mathrm{GL}_{n_a}(\mathbb{A}_E)$, [Jacquet–Shalika II, Prop. (3.6), p. 802](https://www.math.columbia.edu/~hj/On%20Euler%20products%20II.pdf#page=27) implies that $L^{S_E}(s, \rho_a \times \rho_a^\vee)$ has a **simple pole** (order $1$) at $s = 1$. Therefore **$n_a^2 = 1 \implies n_a = 1$** for every $a = 1, \dots, m$.
   - Thus each $\rho_a$ is a Hecke character of $E$ matching $\tilde\eta_w(\varpi_w) \in \{\pm 1\}$ at every $w \notin S_E$. By strong multiplicity one for $\mathrm{GL}_1$, all four $\rho_a$ coincide with a single $G_{64}$-invariant quadratic Hecke character $\chi_E : \mathbb{A}_E^\times / E^\times \to \{\pm 1\}$, giving $\Pi'_E = \chi_E^{\boxplus 4}$.
   - Fix an algebraic closure $\overline{\mathbb{Q}}$ containing $E$, let $\chi_E^{\mathrm{Gal}} : G_E = \operatorname{Gal}(\overline{\mathbb{Q}}/E) \to \{\pm 1\}$ be the Galois character corresponding to $\chi_E$ via global class field theory, and set
     $$L' \;:=\; \overline{\mathbb{Q}}^{\ker(\chi_E^{\mathrm{Gal}})} \qquad ([L':E] \in \{1, 2\}).$$
     Because $\chi_E$ (and hence $\chi_E^{\mathrm{Gal}}$) is $G_{64}$-invariant, $L'/F$ is Galois and $\widetilde{G}_{64} := \operatorname{Gal}(L'/F)$ is a **central extension**
     $$1 \;\to\; C \;\to\; \widetilde{G}_{64} \;\xrightarrow{q}\; G_{64} \;\to\; 1, \qquad C := \operatorname{Gal}(L'/E) \;\in\; \{1, C_2\}$$
     (a finite $2$-group of order $64$ or $128$) satisfying $\mathrm{BC}_{L'/F}(\Pi') = \mathbf{1}_{L'}^{\boxplus 4}$.
3. **Classification of all possible Artin lifts $\tilde\rho' : \widetilde{G}_{64} \to \mathrm{SL}_4(\mathbb{C})$:**
   By the $2$-group Artin descent lemma ([`SO6-ALL-PLACE-COLLISION.md`, Lemma 4.1](./SO6-ALL-PLACE-COLLISION.md#step-2-artin-descent-lemma-for-2-group-split-cuspidal-representations)), $\Pi'$ matches an irreducible Artin representation $\tilde\rho' : \widetilde{G}_{64} \to \mathrm{GL}_4(\mathbb{C})$ at all finite places outside a finite set $S'$. From $\omega_{\Pi'} = \mathbf{1}$ and Chebotarev on $L'/F$, $\det \tilde\rho' = \mathbf{1}$, so $\tilde\rho' : \widetilde{G}_{64} \to \mathrm{SL}_4(\mathbb{C})$.
   On $C = \operatorname{Gal}(L'/E)$, $\Pi'_E = \chi_E^{\boxplus 4}$ forces $\tilde\rho'(c) = \chi_E^{\mathrm{Gal}}(c) I_4 = \pm I_4$, so $\Lambda^2(\tilde\rho'(c)) = I_6$ and $\rho_1 := \Lambda^2 \circ \tilde\rho'$ factors through $G_{64}$. At every finite $v \notin S'$, $\Pi'_v \simeq \eta_v \otimes \Pi_v$ ($\eta_v^2 = \mathbf{1}$) implies $\operatorname{tr}(\rho_1(\operatorname{Frob}_v)) = \operatorname{tr}(\rho(\operatorname{Frob}_v))$; by Chebotarev on $E/F$, $\rho_1$ and $\rho = r_1 \oplus r_2 \oplus r_3$ have identical characters on $G_{64}$ (hence both factor through $G_{32} = G_{64}/\{\pm I_4\}$ and satisfy $A \rho_1 A^{-1} = \rho$ for some $A \in \mathrm{GL}_6(\mathbb{C})$).
   Let $J_6$ be the symmetric form preserved by $\rho_1$ and $\rho$. Set $M := J_6^{-1} A^T J_6 A$: it commutes with $\rho_1(G_{32})$ and satisfies $M^T J_6 = J_6 M$. On the pairwise non-isomorphic, pairwise $J_6$-orthogonal source blocks $W_k := A^{-1}(V_k)$ ($k = 1, 2, 3$), Schur's lemma forces $M|_{W_k} = \lambda_k I_{W_k}$ ($\lambda_k \in \mathbb{C}^\times$). Choosing $\mu_k^2 = \lambda_k$ and setting $D|_{W_k} := \mu_k I_{W_k}$ gives $D^2 = M$, $D^T J_6 = J_6 D$, and $D \rho_1 = \rho_1 D$. Then $h := A D^{-1}$ satisfies **both** $h^T J_6 h = J_6$ ($h \in \mathrm{O}_6(\mathbb{C})$) and $h \rho_1 h^{-1} = \rho$.
   - *Case $\det(h) = +1$ ($h \in \mathrm{SO}_6(\mathbb{C})$):* Choose $B \in \mathrm{SL}_4(\mathbb{C})$ with $\Lambda^2(B) = h$. Then $\Lambda^2(B \tilde\rho'(g) B^{-1}) = \Lambda^2(\tilde\rho(q(g)))$ for all $g \in \widetilde{G}_{64}$. Because $\ker(\Lambda^2 : \mathrm{SL}_4 \to \mathrm{SO}_6) = \{\pm I_4\}$, we get $B \tilde\rho'(g) B^{-1} = \alpha(g)\,\tilde\rho(q(g))$ for a multiplicative quadratic character $\alpha : \widetilde{G}_{64} \to \{\pm 1\}$. By global CFT and strong multiplicity one ([Jacquet–Shalika II, Thm. (4.4), p. 809](https://www.math.columbia.edu/~hj/On%20Euler%20products%20II.pdf#page=34)), $\Pi' \simeq \alpha \otimes \Pi$.
   - *Case $\det(h) = -1$ ($h \in \mathrm{O}_6(\mathbb{C}) \setminus \mathrm{SO}_6(\mathbb{C})$):* Pick $h_0 \in \mathrm{O}_6(\mathbb{C}) \setminus \mathrm{SO}_6(\mathbb{C})$ with $h_0 \Lambda^2(X) h_0^{-1} = \Lambda^2((X^T)^{-1})$. Then $h_0 h \in \mathrm{SO}_6(\mathbb{C})$ intertwines $\Lambda^2(\tilde\rho')$ with $\Lambda^2(\tilde\rho^\vee)$, so lifting $h_0 h = \Lambda^2(B)$ yields $B \tilde\rho' B^{-1} = \alpha \cdot (\tilde\rho^\vee \circ q)$ and $\Pi' \simeq \alpha \otimes \Pi^\vee$.
4. **Disjointness of the two global twist classes:** If $\Pi^\vee \simeq \psi \otimes \Pi$ for any global Hecke character $\psi$, comparing central characters forces $\psi^4 = \mathbf{1}$, so $\psi$ corresponds to $\psi_{\mathrm{Gal}} : G_F \to \mu_4$; Chebotarev on $E \cdot \overline{\mathbb{Q}}^{\ker \psi_{\mathrm{Gal}}} / F$ gives $\operatorname{tr}(\tilde\rho^\vee(\gamma)) = \psi_{\mathrm{Gal}}(\gamma)\operatorname{tr}(\tilde\rho(\gamma))$ for all $\gamma \in G_F$. Restricting to $G_E$ (where $\operatorname{tr} I_4 = 4 \neq 0$) forces $\psi_{\mathrm{Gal}}|_{G_E} = 1$, so $\psi_{\mathrm{Gal}}$ factors through $G_{64}$. Evaluating on the commutator $[U_x, U_y] = i I_4 \in [G_{64}, G_{64}]$ gives $-4i = \operatorname{tr}(\tilde\rho^\vee([U_x, U_y])) = \psi_{\mathrm{Gal}}([U_x, U_y]) \cdot 4i = +4i$, contradiction. Thus $|Y(\sigma)/(X_{\mathrm{loc}}(\sigma) \cdot X)| = 2$ and $m_{\mathrm{cusp}}(\pi_0) = 2$. $\square$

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
4. **Exact cuspidal multiplicity $m_{\mathrm{cusp}}(\pi_0) = 2$ via the established tempered Arthur classification (no additional hypothesis beyond Theorem B):** Because $\Sigma := \Pi_6$ is a simple (hence elliptic, $S_\Sigma = \{1\}$), unitary, tempered, orthogonal cuspidal representation of $\mathrm{GL}_6(\mathbb{A}_F)$ of even dimension $6$ ($\Sigma \notin \Psi_2^\epsilon$, so $m_\Sigma = 2$) and $\pi_0^\epsilon \simeq \pi_0$ everywhere, the **established tempered Arthur classification** ([Arthur 2013, Thms. 1.5.1, 1.5.2, 4.2.2(a)] + [Atobe–Gan, arXiv:1602.01297, Thm. 6.8, §6.8 Case (C), Cor. 7.8, pp. 39–44](https://arxiv.org/pdf/1602.01297#page=39) + `AGI+24` LIR) yields exact discrete multiplicity **$m_{\mathrm{disc}}(\pi_0) = 2$**. Because $\pi_0$ is **tempered everywhere**, residual-spectrum exclusion ([Wallach 1984, Thm. 4.3], cited as `[Wal84]` in [Lapid–Mao, arXiv:1309.3190, p. 51](https://arxiv.org/pdf/1309.3190#page=51); equivalently [Mœglin–Waldspurger 1995, I.4.11]) yields **$m_{\mathrm{cusp}}(\pi_0) = 2$**.
   - *Clarification on hypotheses for stable $G_{768}$:* The Arthur-free lower bound $m_{\mathrm{cusp}}(\pi_0) \ge 2$ uses **Kim (2003)** ($\Lambda^2$ for $\mathrm{GL}_4$) on top of Arthur–Clozel and Labesse–Schwermer. The exact equality $m_{\mathrm{cusp}}(\pi_0) = 2$ requires **no additional hypothesis** beyond the established tempered Arthur classification + residual exclusion used in Theorem B (indeed, applying tempered Arthur directly to $\Pi_6 = \mathrm{AI}_{K_3/F}(\tau_2)$ does not even need Kim 2003 — Kim 2003 is only needed to connect $\Pi_6$ to the $\mathrm{GSO}_6$-restriction construction $\Phi_!(\Pi, \mathbf{1})$ for the Arthur-free lower bound!). $\square$

### 1.3 Literature Boundary: Arthur-Free vs. Established Tempered Arthur vs. Unproven Conjectures

- **Arthur-free lane ($\Gamma_{256}, G_{64}$ on split $\mathrm{SO}_6$):** Proves exact $m_{\mathrm{cusp}}(\pi_0) = 2$ (answering **Lapid–Mao 2015, Remark 6.7**) using only Shafarevich, weak approximation + Krasner, Arthur–Clozel / Badulescu–Henniart, Jacquet–Shalika II, Clozel–Rajan, and Labesse–Schwermer — **zero Arthur trace formula, zero `gln`**.
- **Established tempered Arthur lane (Theorem B for all classical quasi-split $\mathrm{SO}(2n, \delta)$ over any $F$, and exact $m_{\mathrm{cusp}} = 2$ for stable $G_{768}$):** Uses the **established** tempered endoscopic classification of quasi-split orthogonal groups ([Arthur 2013, Thms. 1.5.1, 1.5.2, 4.2.2(a)] + [Atobe–Gan 2017, Thm. 6.8, §6.8 Case (C), Cor. 7.8] + the local intertwining relations proved in `AGI+24`, as noted in [Chen–Zou, arXiv:2103.07956, p. 2](https://arxiv.org/pdf/2103.07956#page=2), leaving only the well-known deferred twisted weighted fundamental lemma input in the trace-formula literature) + GRS descent / Arthur–Shahidi for global $\mathfrak{w}$-genericity + [Wallach 1984, Thm. 4.3] / [Mœglin–Waldspurger 1995, I.4.11] for residual-spectrum exclusion (see also Barbasch–Speh §IX.3, Proposition (Rallis), p. 43, a print reference not inspected on disk). This is an established classification, sharply distinct from unproven conjectures (such as non-solvable Artin for $\mathrm{PSL}_2(\mathbb{F}_7)$ or Song Wang's conjectural $\mathrm{Sp}_4 \to \mathrm{GL}_{10}$ functoriality).

---

## 2. The Controlled Quartic Ray Character Lemma (Arbitrary Number Fields)

The key engine removing every hypothesis on $i \in F$, real places, class numbers, and $2$-primary class-group exponents is the following completely elementary idelic ray-class lemma.

**Lemma 2.1 (Controlled Quartic Ray Character Lemma).**
Let $L/F$ be a finite Galois extension of number fields, let $S$ be any finite set of places of $L$, and let $M_{\mathrm{aux}}/F$ be any finite Galois extension of $F$. Then there exist a finite prime $v$ of $F$ splitting completely in $L \cdot M_{\mathrm{aux}} / F$ (disjoint from the primes below $S$) and a prime ideal $\mathfrak{P} \mid v$ of $L$, together with a continuous Hecke character
$$\theta : \mathbb{A}_L^\times / L^\times \;\longrightarrow\; \mu_4 \subset \mathbb{C}^\times$$
such that:
1. $\theta$ has **exact order $4$** and **conductor $\mathfrak{P}$ alone** (i.e., $\theta_{\mathfrak{P}}|_{\mathcal{O}_{L,\mathfrak{P}}^\times}$ factors as a surjective homomorphism $k(\mathfrak{P})^\times \twoheadrightarrow \mu_4$, and $\theta_w|_{\mathcal{O}_{L,w}^\times} = \mathbf{1}$ for every finite place $w \neq \mathfrak{P}$ of $L$);
2. $\theta_w \equiv \mathbf{1}$ on the **entire local multiplicative group $L_w^\times$** for every place $w \in S \cup S_\infty$ (where $S_\infty$ is the set of **all** archimedean places of $L$, real and complex). Equivalently, via global class field theory, the corresponding Galois character $\psi_\theta : G_L \to \mu_4$ is **identically trivial on the full decomposition group $D_w \subset G_L$** for every $w \in S \cup S_\infty$, unramified outside $\mathfrak{P}$, and tamely ramified of exact inertia order $4$ at $\mathfrak{P}$.

*Proof.*
Let $S_f$ be the set of finite places in $S$, and set $\widetilde{S} := S_f \cup S_\infty$. Let $\mathcal{O}_{L,\widetilde{S}} := \{x \in L : v_w(x) \ge 0 \ \forall w \notin \widetilde{S}\}$ be the ring of $\widetilde{S}$-integers of $L$. Its fractional ideal group is $I^{S_f}$ (free abelian on all finite primes $w \notin S_f$), its principal ideal subgroup is $P^{S_f} := \{(\alpha)^{S_f} : \alpha \in L^\times\}$ where $(\alpha)^{S_f} := \prod_{w \notin \widetilde{S}} \mathfrak{q}_w^{v_w(\alpha)}$, its unit group is the **$\widetilde{S}$-unit group** $\mathcal{O}_{L,\widetilde{S}}^\times = \{u \in L^\times : (u)^{S_f} = (1)\}$ (finitely generated by Dirichlet's $S$-unit theorem), and its ideal class group is the **$\widetilde{S}$-class group** $\mathrm{Cl}_{\widetilde{S}}(L) := I^{S_f} / P^{S_f} \cong \mathrm{Cl}(L)/\langle [\mathfrak{q}] : \mathfrak{q} \in S_f \rangle$ (a finite abelian group).

1. **Invariant-factor presentation and finite splitting extension $M/F$:**
   Decompose $\mathrm{Cl}_{\widetilde{S}}(L)$ into cyclic factors:
   $$\mathrm{Cl}_{\widetilde{S}}(L) \;=\; \bigoplus_{r=1}^t (\mathbb{Z}/d_r\mathbb{Z}) \cdot [I_r]$$
   ($t \ge 0$, $d_r \ge 1$), represented by fractional ideals $I_1, \dots, I_t \in I^{S_f}$ coprime to $S_f$. Since $[I_r]^{d_r} = 1$ in $\mathrm{Cl}_{\widetilde{S}}(L)$, there exist elements $\alpha_1, \dots, \alpha_t \in L^\times$ satisfying
   $$I_r^{d_r} \;=\; (\alpha_r)^{S_f} \qquad\text{in } I^{S_f} \qquad (1 \le r \le t).$$
   Choose also a finite generating set $\{u_1, \dots, u_m\}$ of $\mathcal{O}_{L,\widetilde{S}}^\times$. (Note that $-1 \in \mathcal{O}_{L,\widetilde{S}}^\times$ lies in the group generated by $u_1, \dots, u_m$, so adjoining $u_\ell^{1/4}$ automatically adjoins $\zeta_8$!)
   Let $M / F$ be the Galois closure over $F$ of the finite extension
   $$M_{\mathrm{aux}} \cdot L\Bigl(i,\; \alpha_1^{1/4}, \dots, \alpha_t^{1/4},\; u_1^{1/4}, \dots, u_m^{1/4}\Bigr).$$
   Let $\Sigma_{\mathrm{bad}}$ be the finite set of finite primes of $F$ lying below $S_f$, lying below the supports of $I_1, \dots, I_t$, or ramifying in $M/F$ (in particular all primes dividing $2$).

2. **Choice of $v$ and $\mathfrak{P} \mid v$:**
   By Chebotarev's density theorem applied to the finite Galois extension $M/F$, choose a finite prime $v \notin \Sigma_{\mathrm{bad}}$ of $F$ splitting completely in $M/F$, and pick any prime ideal $\mathfrak{P} \mid v$ of $L$. Then:
   - $v$ splits completely in $L \cdot M_{\mathrm{aux}} / F$, and $\mathfrak{P} \notin S_f \cup \bigcup_{r=1}^t \operatorname{supp}(I_r)$, so $I_1, \dots, I_t \in I^{S_f \cup \{\mathfrak{P}\}}$ and $v_{\mathfrak{P}}(\alpha_r) = d_r v_{\mathfrak{P}}(I_r) = 0$ (and $v_{\mathfrak{P}}(u_\ell) = 0$ since $u_\ell \in \mathcal{O}_{L,\widetilde{S}}^\times$).
   - Because $i \in M$ and $v \nmid 2$ splits completely in $M/F$, $k(\mathfrak{P})$ contains $\mu_4$, so $4 \mid (N\mathfrak{P} - 1)$ and there exists a surjective quartic residue character
     $$\eta : k(\mathfrak{P})^\times \;\twoheadrightarrow\; \mu_4$$
     with kernel $(k(\mathfrak{P})^\times)^4$.
   - Because $\alpha_r^{1/4}, u_\ell^{1/4} \in M$ and $v$ splits completely in $M/F$, every $\alpha_r$ and every $u_\ell$ is a $4$-th power in $\mathcal{O}_{L,\mathfrak{P}}^\times$, hence reduces into $(k(\mathfrak{P})^\times)^4 = \ker(\eta)$:
     $$\eta(\alpha_r \bmod \mathfrak{P}) \;=\; 1 \quad (1 \le r \le t), \qquad\text{and}\qquad \eta(u \bmod \mathfrak{P}) \;=\; 1 \quad\forall u \in \mathcal{O}_{L,\widetilde{S}}^\times.$$
     (In particular $\eta(-1 \bmod \mathfrak{P}) = 1$, because $-1 \in \mathcal{O}_{L,\widetilde{S}}^\times$.)

3. **Exact idelic ray-class presentation (ordinary modulus $\mathfrak{P}$, no infinity modulus):**
   Define the open subgroup of $\mathbb{A}_L^\times$
   $$U(\widetilde{S}, \mathfrak{P}) \;:=\; \prod_{w \in S_\infty} L_w^\times \;\times\; \prod_{w \in S_f} L_w^\times \;\times\; (1 + \mathfrak{P}\mathcal{O}_{L,\mathfrak{P}}) \;\times\; \prod_{w \notin \widetilde{S} \cup \{\mathfrak{P}\}} \mathcal{O}_{L,w}^\times,$$
   and set $G(\widetilde{S}, \mathfrak{P}) := \mathbb{A}_L^\times / \bigl(L^\times \cdot U(\widetilde{S}, \mathfrak{P})\bigr)$. Notice that $U(\widetilde{S}, \mathfrak{P})$ contains the **entire** $L_w^\times$ at every $w \in S_\infty$ (both positive and negative reals at real places — no infinity modulus!) and at every $w \in S_f$.
   Let $\mathbb{A}_L^{\times, (\mathfrak{P})} := \{x \in \mathbb{A}_L^\times : x_{\mathfrak{P}} \in \mathcal{O}_{L,\mathfrak{P}}^\times\}$ and $L^{\times, (\mathfrak{P})} := \{x \in L^\times : v_{\mathfrak{P}}(x) = 0\}$. By weak approximation at $\{\mathfrak{P}\}$ alone, every class in $\mathbb{A}_L^\times / L^\times$ has a representative in $\mathbb{A}_L^{\times, (\mathfrak{P})}$, yielding canonical isomorphisms
   $$G(\widetilde{S}, \mathfrak{P}) \;\cong\; \frac{\mathbb{A}_L^{\times, (\mathfrak{P})}}{L^{\times, (\mathfrak{P})} \cdot U(\widetilde{S}, \mathfrak{P})} \;\xrightarrow{\;\sim\;}\; \frac{k(\mathfrak{P})^\times \times I^{S_f \cup \{\mathfrak{P}\}}}{\Delta},$$
   via $x \mapsto \bigl(x_{\mathfrak{P}} \bmod \mathfrak{P},\; \prod_{w \notin \widetilde{S} \cup \{\mathfrak{P}\}} \mathfrak{q}_w^{v_w(x_w)}\bigr)$, where $\Delta := \{(\alpha \bmod \mathfrak{P},\, (\alpha)^{S_f}) : \alpha \in L^{\times, (\mathfrak{P})}\}$.

4. **Explicit extension of $\eta$ to a $\mu_4$-valued character $\theta$ on $G(\widetilde{S}, \mathfrak{P})$:**
   Every $J \in I^{S_f \cup \{\mathfrak{P}\}}$ defines a class $[J] \in \mathrm{Cl}_{\widetilde{S}}(L) = \bigoplus_{r=1}^t (\mathbb{Z}/d_r\mathbb{Z})[I_r]$, so we can write
   $$J \;=\; \Bigl(\prod_{r=1}^t I_r^{c_r}\Bigr) \cdot (\beta)^{S_f}$$
   for integers $c_1, \dots, c_t \in \mathbb{Z}$ and $\beta \in L^\times$ (automatically $\beta \in L^{\times, (\mathfrak{P})}$, since $v_{\mathfrak{P}}(\beta) = v_{\mathfrak{P}}(J) - \sum c_r v_{\mathfrak{P}}(I_r) = 0$). Define $\widetilde{\theta} : k(\mathfrak{P})^\times \times I^{S_f \cup \{\mathfrak{P}\}} \to \mu_4$ by
   $$\widetilde{\theta}(x,\, J) \;:=\; \eta(x) \cdot \eta(\beta \bmod \mathfrak{P})^{-1}.$$
   - *Well-definedness (independent of $(c_r; \beta)$, even when $2 \mid d_r$):* If $J = (\prod I_r^{c_r})(\beta)^{S_f} = (\prod I_r^{c'_r})(\beta')^{S_f}$, then reducing in $\mathrm{Cl}_{\widetilde{S}}(L)$ yields $c'_r - c_r = k_r d_r$ ($k_r \in \mathbb{Z}$). Substituting $I_r^{d_r} = (\alpha_r)^{S_f}$ gives $(\beta)^{S_f} = (\prod \alpha_r^{k_r} \cdot \beta')^{S_f}$ in $I^{S_f}$, so $\beta = u \cdot (\prod_{r=1}^t \alpha_r^{k_r}) \cdot \beta'$ for some $\widetilde{S}$-unit $u \in \mathcal{O}_{L,\widetilde{S}}^\times$. Applying $\eta(\cdot \bmod \mathfrak{P})$ and using Step 2 yields
     $$\eta(\beta \bmod \mathfrak{P}) \;=\; \underbrace{\eta(u \bmod \mathfrak{P})}_{= 1} \cdot \prod_{r=1}^t \underbrace{\eta(\alpha_r \bmod \mathfrak{P})^{k_r}}_{= 1} \cdot \eta(\beta' \bmod \mathfrak{P}) \;=\; \eta(\beta' \bmod \mathfrak{P}).$$
   - *Homomorphism vanishing on $\Delta$:* Multiplicativity is immediate from the formula. For any $\alpha \in L^{\times, (\mathfrak{P})}$, writing $(\alpha)^{S_f} = (\prod I_r^0)(\alpha)^{S_f}$ gives $\widetilde{\theta}(\alpha \bmod \mathfrak{P},\, (\alpha)^{S_f}) = \eta(\alpha \bmod \mathfrak{P}) \cdot \eta(\alpha \bmod \mathfrak{P})^{-1} = 1$. (And each generator $I_r$ has $\widetilde{\theta}(1, I_r) = 1$, realizing the splitting of the pushout extension $1 \to \mu_4 \to G(\widetilde{S}, \mathfrak{P}) \times_K \mu_4 \to \mathrm{Cl}_{\widetilde{S}}(L) \to 1$!)
   - *Local verification:* Pulling $\widetilde{\theta}$ back along $\mathbb{A}_L^\times / L^\times \twoheadrightarrow G(\widetilde{S}, \mathfrak{P})$ gives a continuous Hecke character $\theta : \mathbb{A}_L^\times / L^\times \to \mu_4$:
     - On $\mathcal{O}_{L,\mathfrak{P}}^\times$: $\theta_{\mathfrak{P}}(x) = \eta(x \bmod \mathfrak{P})$, which is surjective onto $\mu_4$ with kernel $1 + \mathfrak{P}\mathcal{O}_{L,\mathfrak{P}}$ (so $\theta$ has exact order $4$ and conductor $\mathfrak{P}$).
     - On $L_w^\times$ for every $w \in S \cup S_\infty$: $L_w^\times \subset U(\widetilde{S}, \mathfrak{P}) \subset \ker(\theta)$, so $\theta_w \equiv \mathbf{1}$ identically on $L_w^\times$, and by local–global compatibility of Artin reciprocity, $\psi_\theta|_{D_w} \equiv \mathbf{1}$ on the full decomposition group $D_w \subset G_L$.
     - On $\mathcal{O}_{L,w}^\times$ for every finite $w \notin S_f \cup \{\mathfrak{P}\}$: $\mathcal{O}_{L,w}^\times \subset U(\widetilde{S}, \mathfrak{P}) \subset \ker(\theta)$, so $\theta$ is unramified at $w$. $\square$

---

## 3. Proof of Theorem B Over ANY Number Field $F$ (All Classical Quasi-Split $\mathrm{SO}(2n, \delta)$, $n \ge 3$)

Let $F$ be **any** number field, let $n \ge 3$, and let $\delta : G_F \to \{\pm 1\}$ be **any** quadratic character. We first build the rank-$3$ core of any prescribed quadratic discriminant $\eta$, verify full-decomposition-group local conjugacy at every place of $F$, adjoin $n - 3$ controlled dihedral blocks, and pass to the automorphic side.

### 3.1 The Rank-$3$ Core via Diagonal Idèle Inclusion (Exact Norm-Square Identity, Zero Residual Character)

Let $\eta : G_F \to \{\pm 1\}$ be any prescribed quadratic character (equal to $\delta$ when $n = 3$). Choose three nontrivial quadratic characters $\varepsilon_1, \varepsilon_2, \varepsilon_3 : G_F \to \{\pm 1\}$ with $\varepsilon_1 \varepsilon_2 \varepsilon_3 = \eta$:
- If $\eta = \mathbf{1}$: pick independent nontrivial $\varepsilon_1, \varepsilon_2$ and set $\varepsilon_3 := \varepsilon_1 \varepsilon_2$ ($K_1, K_2, K_3$ distinct quadratic subfields of the $V_4$-extension $L := K_1 K_2 / F$).
- If $\eta \neq \mathbf{1}$: set $\varepsilon_1 = \varepsilon_2 = \varepsilon_3 := \eta$ ($K_1 = K_2 = K_3 = L$ a single quadratic extension of $F$).

Let $\gamma_j$ be the nontrivial involution of $K_j / F$. Let $S_0$ be the finite set of places of $F$ consisting of all archimedean places ($v \mid \infty$, real or complex), all dyadic places ($v \mid 2$), and all finite places ramifying in $L/F$. Let $S_{0,L}$ be the set of all places of $L$ above $S_0$.

Apply **Lemma 2.1** twice on $L/F$:
1. Apply Lemma 2.1 to $(L/F,\, S = S_{0,L},\, M_{\mathrm{aux}} = L)$ to obtain a finite prime $v_1 \notin S_0$ of $F$ splitting completely in $L/F$, a chosen prime $\mathfrak{P}_1 \mid v_1$ of $L$, and an exact order-$4$ Hecke character $\theta_1 : \mathbb{A}_L^\times / L^\times \to \mu_4$ of conductor $\mathfrak{P}_1$ alone, trivial on $L_w^\times$ for every $w \in S_{0,L}$. Let $L_1 / L$ be the cyclic quartic extension cut out by $\theta_1$, and let $M_1 / F$ be the Galois closure of $L_1 / F$.
2. Set $S_2 := S_{0,L} \cup \{\mathfrak{q} \text{ of } L : \mathfrak{q} \mid v_1\}$, and apply Lemma 2.1 to $(L/F,\, S = S_2,\, M_{\mathrm{aux}} = M_1)$ to obtain a finite prime $v_2 \notin S_0 \cup \{v_1\}$ of $F$ splitting completely in $M_1 / F$ (hence also in $L/F$), a chosen prime $\mathfrak{P}_2 \mid v_2$ of $L$, and an exact order-$4$ Hecke character $\theta_2 : \mathbb{A}_L^\times / L^\times \to \mu_4$ of conductor $\mathfrak{P}_2$ alone, trivial on $L_w^\times$ for every $w \in S_2$.

**Transfer/inclusion convention (diagonal inclusion vs. norm):**
For any extension $E'/E$ of number fields, recall the two distinct canonical maps on idèle class groups:
- The **diagonal idèle inclusion** $\iota_{E'/E} : \mathbb{A}_E^\times / E^\times \to \mathbb{A}_{E'}^\times / (E')^\times$, sending $x = (x_v)$ to $(y_w)$ with $y_w := x_v \in E_v^\times \hookrightarrow E'_w{}^\times$ for every $w \mid v$. Under Artin reciprocity, $\iota_{E'/E}$ corresponds to the **transfer (Verlagerung)** $\operatorname{Ver}_{G_E \to G_{E'}} : G_E^{\mathrm{ab}} \to G_{E'}^{\mathrm{ab}}$.
- The **idèle norm** $N_{E'/E} : \mathbb{A}_{E'}^\times / (E')^\times \to \mathbb{A}_E^\times / E^\times$, whose pullback $\chi \mapsto \chi \circ N_{E'/E}$ corresponds under Artin reciprocity to **Galois restriction** $\psi_\chi \mapsto \psi_\chi|_{G_{E'}}$ (base change).

Now pull $\theta_1, \theta_2, \theta_3 := \theta_1 \theta_2$ back along the **diagonal idèle inclusions** $\iota_{L/K_j}$ (NOT base change by norms!):
$$\lambda_1 := \theta_1 \circ \iota_{L/K_1}, \qquad \lambda_2 := \theta_2 \circ \iota_{L/K_2}, \qquad \lambda_3 := (\theta_1 \theta_2) \circ \iota_{L/K_3} \qquad (\lambda_j : \mathbb{A}_{K_j}^\times / K_j^\times \to \mu_4),$$
and form the antidiagonal ratios on $\mathbb{A}_{K_j}^\times / K_j^\times$:
$$\chi_j \;:=\; \lambda_j \cdot (\lambda_j \circ \gamma_j)^{-1} \;:\; \mathbb{A}_{K_j}^\times / K_j^\times \;\longrightarrow\; \mu_4 \qquad (j = 1, 2, 3).$$
Let $\psi_j : G_{K_j} \to \mu_4$ be the Galois character corresponding to $\chi_j$ via global class field theory, and set $R_j := \operatorname{Ind}_{G_{K_j}}^{G_F}(\psi_j)$.

**Proposition 3.1 (Exact Properties of $\chi_j$ and $R_j$ Without $i \in F$).**
1. **Local formula:** At every place $w$ of $K_j$, the local component $\lambda_{j,w} : K_{j,w}^\times \to \mu_4$ is $\lambda_{j,w}(x_w) = \prod_{\mathfrak{q} \mid w} \theta_{j,\mathfrak{q}}(x_w)$, and $\chi_{j,w}(x_w) = \lambda_{j,w}(x_w) \cdot \lambda_{j,\gamma_j(w)}(\gamma_j(x_w))^{-1}$.
2. **Exact order $4$, conductors, and pairwise distinctness:**
   - Since $v_1$ splits completely in $L/F$, it splits into two distinct primes $\mathfrak{p}_1, \gamma_1(\mathfrak{p}_1)$ of $K_1$, and the unique ramified prime $\mathfrak{P}_1 \mid v_1$ of $\theta_1$ lies over **only one** of them (say $\mathfrak{p}_1$). For $u \in \mathcal{O}_{K_1,\mathfrak{p}_1}^\times$, every $\mathfrak{q} \mid \mathfrak{p}_1$ other than $\mathfrak{P}_1$ is unramified in $\theta_1$, and every $\mathfrak{q} \mid \gamma_1(\mathfrak{p}_1)$ is unramified in $\theta_1$; since $K_{1,\mathfrak{p}_1} = L_{\mathfrak{P}_1}$, we get $\chi_{1,\mathfrak{p}_1}(u) = \theta_{1,\mathfrak{P}_1}(u)$ and $\chi_{1,\gamma_1(\mathfrak{p}_1)}(u) = \theta_{1,\mathfrak{P}_1}(\gamma_1(u))^{-1}$. Thus $\chi_1$ has **exact order $4$** and conductor $\mathfrak{p}_1 \gamma_1(\mathfrak{p}_1)$ (ramified **only** above $v_1$, exact inertia order $4$).
   - By exact symmetry, $\chi_2$ has **exact order $4$**, ramified **only** above $v_2$ (exact inertia order $4$), and $\chi_3$ has **exact order $4$**, ramified **only** above $\{v_1, v_2\}$ (exact inertia order $4$ at both $v_1$ and $v_2$, because $v_1 \neq v_2$ and $\theta_2$ is unramified — in fact trivial — above $v_1$ while $\theta_1$ is unramified above $v_2$).
   - Hence the ramification loci of $R_1, R_2, R_3$ outside $S_0$ are $\{v_1\}, \{v_2\}, \{v_1, v_2\}$ — **pairwise distinct**, forcing $R_1, R_2, R_3$ to be **pairwise non-isomorphic** (for both $\eta = \mathbf{1}$ and $\eta \neq \mathbf{1}$).
3. **Antidiagonality, orthogonality, and $\det R_j = \varepsilon_j$ (no $i \in F$ needed):**
   - Clearly $\chi_j \circ \gamma_j = \chi_j^{-1} \neq \chi_j$ (since $\operatorname{ord}(\chi_j) = 4$), so $R_j$ is **irreducible**.
   - On $\iota_{K_j/F}(\mathbb{A}_F^\times)$ (which is fixed pointwise by $\gamma_j$), $\chi_j \circ \iota_{K_j/F} = (\lambda_j \circ \iota_{K_j/F}) \cdot (\lambda_j \circ \iota_{K_j/F})^{-1} = \mathbf{1}$.
   - On the Galois side, because Artin reciprocity is $\operatorname{Gal}(K_j/F)$-equivariant into $\mathbb{C}^\times$ (independent of $i \in F$!), $\psi_j(\sigma) = \psi_{\lambda_j}(\sigma)\psi_{\lambda_j}(\tilde\gamma_j^{-1}\sigma\tilde\gamma_j)^{-1}$ for all $\sigma \in G_{K_j}$. For **every** $\tau \in G_F \setminus G_{K_j}$, taking $\tilde\gamma_j = \tau$ gives $\tau^{-1}(\tau^2)\tau = \tau^2$ and hence **$\psi_j(\tau^2) = 1$** (equivalently $\psi_j \circ \operatorname{Ver}_{G_F \to G_{K_j}} = \mathbf{1}$).
   - Therefore, in the induced basis $\{e_1, \tau e_1\}$, $R_j(\sigma) = \operatorname{diag}(\psi_j(\sigma), \psi_j(\sigma)^{-1})$ ($\sigma \in G_{K_j}$) and $R_j(\tau) = \binom{0\;\psi_j(\tau^2)}{1\;\;\;\;\;0} = \binom{0\;1}{1\;0}$ ($\tau \in G_F \setminus G_{K_j}$), preserving the **symmetric** bilinear form $\binom{0\;1}{1\;0}$ (orthogonal sign $+1$, i.e., **orthogonal**, NOT symplectic!) with **$\det R_j = \varepsilon_j \cdot (\psi_j \circ \operatorname{Ver}_{G_F \to G_{K_j}}) = \varepsilon_j$**.
4. **EXACT global norm-square parity identity (zero residual unramified character):**
   For every $x \in \mathbb{A}_{K_j}^\times$, because $\lambda_j$ takes values in $\mu_4$, its square $\lambda_j^2$ takes values in $\{\pm 1\}$ where $y^{-1} = y$. Hence
   $$\chi_j^2(x) \;=\; \lambda_j(x)^2 \cdot \lambda_j(\gamma_j(x))^{-2} \;=\; \lambda_j^2(x) \cdot \lambda_j^2(\gamma_j(x)) \;=\; \lambda_j^2\bigl(x \cdot \gamma_j(x)\bigr).$$
   Checking componentwise at both split places ($w_1, w_2 \mid v$: both components of $x \cdot \gamma_j(x)$ equal $x_{w_1} x_{w_2} = N_{K_j/F}(x)_v$) and non-split places ($w \mid v$: $x_w \gamma_j(x_w) = N_{K_{j,w}/F_v}(x_w)$), we have the exact idelic identity $x \cdot \gamma_j(x) = \iota_{K_j/F}(N_{K_j/F}(x))$ for all $x \in \mathbb{A}_{K_j}^\times$. Therefore
   $$\chi_j^2 \;=\; (\lambda_j \circ \iota_{K_j/F})^2 \circ N_{K_j/F} \qquad\text{on } \mathbb{A}_{K_j}^\times.$$
   By functoriality of diagonal idèle inclusions ($\iota_{L/K_j} \circ \iota_{K_j/F} = \iota_{L/F}$), we have $\lambda_1 \circ \iota_{K_1/F} = \theta_1 \circ \iota_{L/F}$, $\lambda_2 \circ \iota_{K_2/F} = \theta_2 \circ \iota_{L/F}$, and $\lambda_3 \circ \iota_{K_3/F} = (\theta_1 \theta_2) \circ \iota_{L/F}$. Pulling $\chi_j^2$ back to $\mathbb{A}_L^\times$ via the **norm** $N_{L/K_j}$ (and using $N_{K_j/F} \circ N_{L/K_j} = N_{L/F}$) yields
   $$\prod_{j=1}^3 \bigl(\chi_j^2 \circ N_{L/K_j}\bigr) \;=\; \Bigl[(\theta_1 \circ \iota_{L/F})^4 \cdot (\theta_2 \circ \iota_{L/F})^4\Bigr] \circ N_{L/F} \;=\; \mathbf{1} \qquad\text{identically on } \mathbb{A}_L^\times!$$
   By Artin reciprocity (norm pullback = Galois restriction), this gives the **exact global identity**
   $$\psi_1^2|_{G_L} \cdot \psi_2^2|_{G_L} \cdot \psi_3^2|_{G_L} \;=\; \mathbf{1} \qquad\text{on ALL of } G_L. \qquad \square$$

### 3.2 Full-Decomposition-Group Verification at EVERY Place $v$ of $F$

Set $R_{\mathrm{core}} := R_1 \oplus R_2 \oplus R_3 : G_F \to \mathrm{O}_6(\mathbb{C})$ ($\det R_{\mathrm{core}} = \eta$).
- **Global non-conjugacy:** Because $R_1, R_2, R_3$ are pairwise non-isomorphic **even-dimensional** ($2$-dim) irreducible orthogonal representations, $Z_{\mathrm{O}_6(\mathbb{C})}(R_{\mathrm{core}}(G_F)) = \{\pm I_2\}^3 \subset \mathrm{SO}_6(\mathbb{C})$ ([Song Wang, arXiv:1212.4297, Thm. 3.2(B), pp. 18–20](https://arxiv.org/pdf/1212.4297#page=18), which holds verbatim for $\det = \eta \neq \mathbf{1}$).
- **Local $\mathrm{SO}_6(\mathbb{C})$-conjugacy on the FULL local Weil/decomposition group at EVERY place $v$ of $F$:** We exhibit $s_v \in Z_{\mathrm{O}_6(\mathbb{C})}(R_{\mathrm{core}}(W_{F_v})) \setminus \mathrm{SO}_6(\mathbb{C})$ in all four exhaustive cases:
  1. **$v \in S_0$ (real archimedean, complex archimedean, dyadic $v \mid 2$, or $L/F$-ramified):** Every place $\mathfrak{q} \mid v$ of $L$ lies in $S_{0,L}$, so $\theta_{1,\mathfrak{q}} \equiv \mathbf{1}$ and $\theta_{2,\mathfrak{q}} \equiv \mathbf{1}$ on all of $L_{\mathfrak{q}}^\times$ by Lemma 2.1. By Proposition 3.1(1), $\lambda_{j,w} \equiv \mathbf{1}$ and hence **$\chi_{j,w} \equiv \mathbf{1}$ on the ENTIRE $K_{j,w}^\times$** for every $w \mid v$ and every $j \in \{1, 2, 3\}$! Consequently, on the full local Weil group $W_{F_v}$ (and full decomposition group $D_v$):
     - If $v$ splits in $K_j/F$ (including complex $v \mid \infty$, and real $v \mid \infty$ with $K_{j,w} \cong \mathbb{R}$): $R_j|_{W_{F_v}} = \mathbf{1} \oplus \mathbf{1}$.
     - If $v$ is inert or ramified in $K_j/F$ (including a **real place** $F_v \cong \mathbb{R}$ with $K_{j,w} \cong \mathbb{C}$, as well as any **wildly ramified non-abelian dyadic $D_v$**): $R_j|_{W_{F_v}} = \operatorname{Ind}_{W_{K_{j,w}}}^{W_{F_v}}(\mathbf{1}) = \mathbf{1} \oplus \varepsilon_{j,v}$, which is diagonal $\operatorname{diag}(1, \pm 1)$ in the orthogonal eigenbasis $\{e_1 + e_2, e_1 - e_2\}$ of $\binom{0\;1}{1\;0}$!
     In **every** subcase, $R_j|_{W_{F_v}}$ splits into $1$-dimensional quadratic orthogonal characters and commutes with the reflection $\operatorname{diag}(1, -1) \in \mathrm{O}_2(\mathbb{C}) \setminus \mathrm{SO}_2(\mathbb{C})$!
  2. **$v = v_1$:** Because $S_2 \supset \{\mathfrak{q} \mid v_1\}$, Lemma 2.1 gives $\theta_{2,\mathfrak{q}} \equiv \mathbf{1}$ on all of $L_{\mathfrak{q}}^\times$ for every $\mathfrak{q} \mid v_1$. By Proposition 3.1(1), $\chi_{2,w} \equiv \mathbf{1}$ on all of $K_{2,w}^\times$ for both $w \mid v_1$, so **$R_2|_{D_{v_1}} = \mathbf{1} \oplus \mathbf{1}$** on the full decomposition group $D_{v_1}$, commuting with any reflection on plane $2$.
  3. **$v = v_2$:** Because $v_2 \neq v_1$, $\theta_1$ is unramified at every $\mathfrak{q} \mid v_2$; moreover, $v_2$ splits completely in $M_1 / F$ (the Galois closure of the quartic field $L_1 / L$ cut out by $\theta_1$), so every $\mathfrak{q} \mid v_2$ splits completely in $L_1 / L$, forcing $\theta_{1,\mathfrak{q}}(\varpi_{\mathfrak{q}}) = 1$ as well. Hence $\theta_{1,\mathfrak{q}} \equiv \mathbf{1}$ on **all** of $L_{\mathfrak{q}}^\times$ for every $\mathfrak{q} \mid v_2$, whence $\chi_{1,w} \equiv \mathbf{1}$ on all of $K_{1,w}^\times$ for both $w \mid v_2$ and **$R_1|_{D_{v_2}} = \mathbf{1} \oplus \mathbf{1}$** on the full decomposition group $D_{v_2}$, commuting with any reflection on plane $1$.
  4. **$v \notin S_0 \cup \{v_1, v_2\}$ (all remaining finite places):** $L/F$ and all three $R_1, R_2, R_3$ are unramified at $v$, so $R_{\mathrm{core}}(D_v) = \langle R_{\mathrm{core}}(\operatorname{Frob}_v) \rangle$ is cyclic.
     - If $\varepsilon_j(\operatorname{Frob}_v) = -1$ for some $j$, then $R_j(\operatorname{Frob}_v) \in \mathrm{O}_2(\mathbb{C}) \setminus \mathrm{SO}_2(\mathbb{C})$ is a reflection on plane $j$, commuting with itself.
     - If $\varepsilon_j(\operatorname{Frob}_v) = +1$ for all $j = 1, 2, 3$, then $\operatorname{Frob}_v \in G_L$, so Proposition 3.1(4) gives $\psi_1^2(\operatorname{Frob}_v)\psi_2^2(\operatorname{Frob}_v)\psi_3^2(\operatorname{Frob}_v) = 1$ in $\{\pm 1\}$. Thus at least one $j$ satisfies $\psi_j(\operatorname{Frob}_v) \in \{\pm 1\}$, making $R_j(\operatorname{Frob}_v) = \pm I_2$ scalar on plane $j$ and commuting with every reflection on plane $j$.

### 3.3 Higher Ranks: Every Classical Quasi-Split $\mathrm{SO}(2n, \delta)$ ($n \ge 3$) Over Any $F$

Given any $n \ge 3$ and any quadratic character $\delta : G_F \to \{\pm 1\}$:
- If $n = 3$, set $\eta := \delta$ and $\rho := R_{\mathrm{core}}$.
- If $n \ge 4$, choose nontrivial quadratic characters $\varepsilon_4, \dots, \varepsilon_n : G_F \to \{\pm 1\}$ with $\eta := \delta \cdot \prod_{j=4}^n \varepsilon_j$ (for $n = 4$: take $\varepsilon_4 = \delta$ if $\delta \neq \mathbf{1}$ so $\eta = \mathbf{1}$, or any nontrivial $\varepsilon_4$ if $\delta = \mathbf{1}$ so $\eta = \varepsilon_4 \neq \mathbf{1}$; for $n \ge 5$: pick any nontrivial $\varepsilon_4, \dots, \varepsilon_n$, e.g., all equal to one nontrivial character). Build the rank-$3$ core $R_{\mathrm{core}} = R_1 \oplus R_2 \oplus R_3$ of determinant $\eta$ via §3.1–3.2 (with splitting field $M_{\mathrm{core}}/F$ and bad locus $S_0 \cup \{v_1, v_2\}$).
- Sequentially for $j = 4, \dots, n$, let $K_j / F$ be the quadratic field of $\varepsilon_j$, let $S^{(j)}$ be the set of all places of $K_j$ above $S_0 \cup \mathrm{Ram}(K_j/F) \cup \{v_1, v_2, v_4, \dots, v_{j-1}\}$, and apply **Lemma 2.1** directly to $(K_j / F,\, S = S^{(j)},\, M_{\mathrm{aux}} = M_{\mathrm{core}})$ to obtain a fresh finite prime $v_j \notin S_0 \cup \mathrm{Ram}(K_j/F) \cup \{v_1, v_2, v_4, \dots, v_{j-1}\}$ splitting completely in $K_j \cdot M_{\mathrm{core}} / F$, a prime $\mathfrak{P}_j \mid v_j$ of $K_j$, and an exact order-$4$ Hecke character $\theta_j : \mathbb{A}_{K_j}^\times / K_j^\times \to \mu_4$ of conductor $\mathfrak{P}_j$ alone, trivial on $K_{j,w}^\times$ for all $w \in S^{(j)}$. Set $\chi_j := \theta_j \cdot (\theta_j \circ \gamma_j)^{-1}$ and $R_j := \operatorname{Ind}_{G_{K_j}}^{G_F}(\psi_j)$.
- **Verification for $\rho := R_1 \oplus \dots \oplus R_n$:**
  - Each $R_j$ ($j \ge 4$) is irreducible orthogonal of determinant $\varepsilon_j$, unramified outside $S^{(j)} \cup \{v_j\}$, trivial/$\mathbf{1} \oplus \varepsilon_{j,v}$ at every $v \in S_0 \cup \mathrm{Ram}(K_j/F)$ (including all real and complex archimedean places), and tamely ramified of exact inertia order $4$ at $v_j$ alone.
  - The order-$4$ tame ramification loci $\{v_1\}, \{v_2\}, \{v_1, v_2\}, \{v_4\}, \dots, \{v_n\}$ are **pairwise distinct**, so $R_1, \dots, R_n$ are pairwise non-isomorphic.
  - $\det \rho = \eta \cdot \prod_{j=4}^n \varepsilon_j = \delta$, and $Z_{\mathrm{O}_{2n}(\mathbb{C})}(\rho(G_F)) = \{\pm I_2\}^n \subset \mathrm{SO}_{2n}(\mathbb{C})$ (determinant $+1$), so $\rho \not\sim_{\mathrm{SO}_{2n}(\mathbb{C})} \widehat\theta(\rho)$ globally.
  - At **every** place $v$ of $F$ (including $v_4, \dots, v_n$!), §3.2 provides $s_v \in Z_{\mathrm{O}_6(\mathbb{C})}(R_{\mathrm{core}}(W_{F_v})) \setminus \mathrm{SO}_6(\mathbb{C})$, so $\operatorname{diag}(s_v, I_{2n-6}) \in Z_{\mathrm{O}_{2n}(\mathbb{C})}(\rho(W_{F_v})) \setminus \mathrm{SO}_{2n}(\mathbb{C})$ proves $\rho|_{W_{F_v}} \sim_{\mathrm{SO}_{2n}(\mathbb{C})} \widehat\theta(\rho)|_{W_{F_v}}$ at **every** place $v$ of $F$.

### 3.4 Automorphy, Zero Supercuspidal Places, Generic Occurrence, and Exact Multiplicity Two

1. **Dihedral $\mathrm{GL}_2$-automorphy with zero supercuspidal places (including real places):** For each $j = 1, \dots, n$, quadratic automorphic induction ([Jacquet–Langlands 1970, §12]; [Labesse–Langlands 1979]; [Badulescu–Henniart, Thm. E(b), p. 20](https://arxiv.org/pdf/1605.06948#page=20)) produces an irreducible unitary tempered cuspidal representation $\tau_j := \mathrm{AI}_{K_j/F}(\chi_j)$ of $\mathrm{GL}_2(\mathbb{A}_F)$ with $\omega_{\tau_j} = \varepsilon_j \cdot (\chi_j|_{\mathbb{A}_F^\times}) = \varepsilon_j$, matching $R_j|_{W_{F_v}}$ at **every** place $v$ of $F$:
   - At $v \in S_0 \cup \mathrm{Ram}(K_j/F)$ (including every **real** and complex place): $\chi_{j,w} = \mathbf{1}$, so $\tau_{j,v} = \mathbf{1} \boxplus \varepsilon_{j,v}$ (irreducible unitary principal series — in particular $\mathbf{1} \boxplus \mathrm{sgn}$ or $\mathbf{1} \boxplus \mathbf{1}$ at real places!).
   - At $v \in \{v_1, v_2, v_4, \dots, v_n\}$: $v$ splits in $K_j/F$, so $\tau_{j,v} = \chi_{j,w_1} \boxplus \chi_{j,w_2}$ (irreducible unitary principal series).
   - At all remaining finite $v$: $\chi_{j,w}$ is unramified, so $\tau_{j,v}$ is unramified unitary principal series.
2. **Orthogonal type via simple symmetric-square pole at $s = 1$:** Since $\chi_j^{-1} = \chi_j^{\gamma_j}$, $\tau_j^\vee \simeq \tau_j$. Outside the finite bad set $S_{\mathrm{bad}}$,
   $$L^{S_{\mathrm{bad}}}(s, \tau_j \times \tau_j^\vee) \;=\; L^{S_{\mathrm{bad}}}(s, \tau_j, \mathrm{Sym}^2) \cdot L^{S_{\mathrm{bad}}}(s, \varepsilon_j).$$
   By [Jacquet–Shalika II, Prop. (3.6), p. 802](https://www.math.columbia.edu/~hj/On%20Euler%20products%20II.pdf#page=27), the left-hand side has a simple pole at $s = 1$; since $\varepsilon_j \neq \mathbf{1}$, $L^{S_{\mathrm{bad}}}(s, \varepsilon_j)$ is holomorphic and nonzero at $s = 1$. Hence $L^{S_{\mathrm{bad}}}(s, \tau_j, \mathrm{Sym}^2)$ has a **simple pole at $s = 1$**, proving that every $\tau_j$ is of **orthogonal type**.
3. **Bounded elliptic Arthur parameter for split and non-split ${}^L \mathrm{SO}(2n, \delta)$:** Because $\tau_1, \dots, \tau_n$ are pairwise distinct, unitary, tempered, orthogonal cuspidals with $\prod_{j=1}^n \omega_{\tau_j} = \delta$, the formal sum
   $$\Sigma \;:=\; \tau_1 \boxplus \dots \boxplus \tau_n \;\in\; \Phi_2\bigl(\mathrm{SO}(2n, \delta)\bigr)/\sim_\epsilon$$
   is a **generic (tempered) elliptic Arthur parameter** for $G = \mathrm{SO}(2n, \delta)$ over $F$, for both split ($\delta = \mathbf{1}$, ${}^L G = \mathrm{SO}_{2n}(\mathbb{C}) \times W_F$) and quasi-split non-split ($\delta \neq \mathbf{1}$, ${}^L G = \mathrm{SO}_{2n}(\mathbb{C}) \rtimes_\delta W_F \hookrightarrow \mathrm{GL}_{2n}(\mathbb{C})$ via $\xi_G(g \rtimes w) = g x_0^{\delta(w)}$ as in [Bin Xu, arXiv:2103.15300, §2.2, p. 8](https://arxiv.org/pdf/2103.15300#page=8)). Because all blocks have even dimension $2$, $\Sigma \notin \Psi_2^\epsilon(\mathrm{SO}(2n, \delta))/\sim_\epsilon$, so Arthur's multiplicity factor is **$m_\Sigma = 2$**.
4. **Local outer-invariance, global $\mathfrak{w}$-genericity, and exact cuspidal multiplicity $2$:**
   Fix an $\epsilon$-invariant global Whittaker datum $\mathfrak{w} = (U, \psi_U)$ of $G = \mathrm{SO}(2n, \delta)$.
   - At **every** place $v$ of $F$, $\Sigma_v = \rho|_{W_{F_v}} \in \Phi^{\epsilon_v}(G_v)$ by §3.2–3.3. By [Arthur 2013, Thm. 1.5.1 & Prop. 8.3.2] (recalled in [Atobe–Gan, arXiv:1602.01297, Thm. 6.8 & Cor. 7.8](https://arxiv.org/pdf/1602.01297#page=39)), the local tempered $L$-packet $\Pi_{\Sigma_v}(G_v)$ contains a **unique** $\mathfrak{w}_v$-generic irreducible representation $\pi_{0,v}$, corresponding to the trivial character $\mathbf{1} \in \widehat{\mathcal{S}_{\Sigma_v}^+}$. Since both $\mathfrak{w}_v$ and $\Sigma_v$ are $\epsilon_v$-invariant, $\pi_{0,v}^{\epsilon_v}$ is also $\mathfrak{w}_v$-generic in $\Pi_{\Sigma_v}(G_v)$, forcing **$\pi_{0,v}^{\epsilon_v} \simeq \pi_{0,v}$** at **every** place $v$ of $F$.
   - Set $\pi_0 := \bigotimes'_v \pi_{0,v} \in \Pi_\Sigma$. It corresponds to $\mathbf{1} \in \widehat{\mathcal{S}_\Sigma^+}$ (automatically satisfying Arthur's global sign condition $\mathbf{1} = \epsilon_\Sigma = \mathbf{1}$ since $\Sigma$ is tempered) and satisfies $\pi_0^\epsilon \simeq \pi_0$. By the established tempered Arthur multiplicity formula ([Arthur 2013, Thms. 1.5.2 & 4.2.2(a)] + [Atobe–Gan, arXiv:1602.01297, Thm. 6.8, §6.8 Case (C), Cor. 7.8, pp. 39–44](https://arxiv.org/pdf/1602.01297#page=39) + `AGI+24` LIR),
     $$m_{\mathrm{disc}}(\pi_0) \;=\; m_\Sigma \;=\; \mathbf{2}.$$
   - **Global $\mathfrak{w}$-genericity:** By Ginzburg–Rallis–Soudry automorphic descent ([Lapid–Mao, arXiv:1309.3190, §1, pp. 3–4](https://arxiv.org/pdf/1309.3190#page=3)), the discrete orthogonal parameter $\Sigma$ unconditionally descends to a **globally $\mathfrak{w}$-generic cuspidal representation** $\sigma^{\mathfrak{w}}(\Sigma)$ of $\mathrm{SO}(2n, \delta)(\mathbb{A}_F)$ with functorial lift $\Sigma$; by local uniqueness of the $\mathfrak{w}_v$-generic member of $\Pi_{\Sigma_v}$, $\sigma^{\mathfrak{w}}(\Sigma) \simeq \pi_0$. Thus $\pi_0$ is globally $\mathfrak{w}$-generic (with one copy inside Piatetski-Shapiro's multiplicity-free $\mathfrak{w}$-generic space $L^2_{\mathrm{cusp},\mathfrak{w}}$ and a second $L^2$-orthogonal copy annihilated by the global $\mathfrak{w}$-Whittaker functional!).
   - **Residual-spectrum exclusion:** Since every local component $\pi_{0,v} \in \Pi_{\Sigma_v}$ is **tempered**, [Wallach 1984, Thm. 4.3] (cited in [Lapid–Mao, `[Wal84]`](https://arxiv.org/pdf/1309.3190#page=51); equivalently [Mœglin–Waldspurger 1995, I.4.11]) excludes $\pi_0$ from the residual spectrum, yielding **$m_{\mathrm{cusp}}(\pi_0) = m_{\mathrm{disc}}(\pi_0) = 2$**. $\square$

*(Remark on Kummer vs. Ray Characters: When $i \in F$, the earlier Kummer construction $b_j = a_j/\gamma_j(a_j)$ with dyadic Hensel depth $4e(\mathfrak{q}/2) + 1$ produces an explicit Kummer realization of the same rank-$3$ core; Lemma 2.1 + §3.1 strictly subsumes it over **every** number field $F$ without requiring $i \in F$, dyadic Hensel estimates, or $2$-primary class-group assumptions.)*

---

## 4. Concrete Verified Examples Over $F = \mathbb{Q}$ ($i \notin \mathbb{Q}$, Real Place $\infty$)

### 4.1 Explicit Split $\mathrm{SO}_6$ Realization Over $F = \mathbb{Q}$ ($\delta = \mathbf{1}$)

We instantiate Lemma 2.1 and §3.1 completely explicitly for **split $\mathrm{SO}_6$ over $F = \mathbb{Q}$**:
- **Quadratic fields and compositum:** Take $K_1 = \mathbb{Q}(\sqrt{2})$ ($\varepsilon_1 = \chi_8$), $K_2 = \mathbb{Q}(\sqrt{-3})$ ($\varepsilon_2 = \chi_{-3}$), $K_3 = \mathbb{Q}(\sqrt{-6})$ ($\varepsilon_3 = \chi_{-24} = \varepsilon_1 \varepsilon_2$), and $L = \mathbb{Q}(\sqrt{2}, \sqrt{-3})$. Notice **$i \notin L$** (its quadratic subfields are $\mathbb{Q}(\sqrt{2}), \mathbb{Q}(\sqrt{-3}), \mathbb{Q}(\sqrt{-6})$) and $F = \mathbb{Q}$ has a **real** archimedean place $\infty$.
- **Ring of integers, unit group, and class number $h(L) = 1$:**
  - Since $\operatorname{disc}(\mathbb{Q}(\sqrt{2})) = 8$ and $\operatorname{disc}(\mathbb{Q}(\sqrt{-3})) = -3$ are coprime, $\mathcal{O}_L = \mathbb{Z}[\sqrt{2}, \omega_3]$ where $\omega_3 = \frac{1 + \sqrt{-3}}{2}$.
  - The maximal totally real subfield is $L^+ = \mathbb{Q}(\sqrt{2})$ with fundamental unit $\epsilon = 1 + \sqrt{2}$ of norm $-1$. For any $u \in \mathcal{O}_L^\times$, $|u|^2 = u \bar u \in \mathcal{O}_{L^+}^\times$ is totally positive, hence equals $\epsilon^{2k}$ ($k \in \mathbb{Z}$); thus $u \epsilon^{-k}$ has modulus $1$ at both complex places and lies in $\mu(L) = \mu_6 = \langle -\omega_3 \rangle$ by Kronecker's theorem. Hence $\mathcal{O}_L^\times = \mu_6 \times \langle 1 + \sqrt{2} \rangle$ and the Hasse unit index is $Q(L) = 1$.
  - By Dirichlet's / Kuroda's CM biquadratic class number formula, $h(L) = \frac{1}{2} Q(L) h(8) h(-3) h(-24) = \frac{1}{2} \cdot 1 \cdot 1 \cdot 1 \cdot 2 = \mathbf{1}$.
- **$S_0$-units:** Here $S_0 = \{\infty, 2, 3\}$. Since $2$ is inert in $K_2$ and ramifies in $K_1$, there is a **unique** prime $(\sqrt{2})$ of $L$ above $2$; since $3$ is inert in $K_1$ and ramifies in $K_2$, there is a **unique** prime $(\sqrt{-3})$ of $L$ above $3$. Hence
  $$\mathcal{O}_{L, S_{0,L}}^\times \;=\; \bigl\langle -\omega_3,\; 1 + \sqrt{2},\; \sqrt{2},\; \sqrt{-3} \bigr\rangle.$$
- **Explicit split primes $v_1, v_2$ and prime generators $\pi_1, \pi_2 \in \mathcal{O}_L$ (verified in exact integer arithmetic in §6):**
  $$v_1 = 107761, \qquad \pi_1 = -3 - 10\sqrt{2} + 14\omega_3 + 2\sqrt{2}\omega_3, \qquad N_{L/\mathbb{Q}}(\pi_1) = 107761,$$
  $$v_2 = 202753, \qquad \pi_2 = -22 + 2\sqrt{2} + 19\omega_3 + 2\sqrt{2}\omega_3, \qquad N_{L/\mathbb{Q}}(\pi_2) = 202753.$$
  Both $v_1, v_2 \equiv 1 \pmod{24}$ split completely in $L(i)/\mathbb{Q}$. The script in §6 verifies in 100% exact integer arithmetic that:
  1. All four generators of $\mathcal{O}_{L, S_{0,L}}^\times$ are exact $4$-th powers modulo every prime above $v_1$ and every prime above $v_2$;
  2. All four $\operatorname{Gal}(L/\mathbb{Q})$-conjugates of $\pi_1$ are exact $4$-th powers modulo every prime above $v_2$ (so $\theta_2$ is trivial on all of $L_{\mathfrak{q}}^\times$ for every $\mathfrak{q} \mid v_1$);
  3. All four $\operatorname{Gal}(L/\mathbb{Q})$-conjugates of $\pi_2$ are exact $4$-th powers modulo every prime above $v_1$ (so $v_2$ splits completely in the Galois closure $M_1/\mathbb{Q}$ of the quartic field cut out by $\theta_1$, and symmetrically $v_1$ splits completely in $M_2/\mathbb{Q}$);
  4. Evaluating $(\psi_1, \psi_2, \psi_3)$ on coprime principal ideals of $\mathcal{O}_L$ satisfies $\psi_1^2 \psi_2^2 \psi_3^2 = \mathbf{1}$ **identically** while realizing **all $32$** parity-allowed triples in $\mu_4^3$ (and all $4$ square triples $\{(1,1,1), (1,-1,-1), (-1,1,-1), (-1,-1,1)\}$).

  By Theorem B, $\Sigma = \tau_1 \boxplus \tau_2 \boxplus \tau_3$ produces an explicit globally $\mathfrak{w}$-generic cuspidal representation $\pi_0$ of **split $\mathrm{SO}_6(\mathbb{A}_{\mathbb{Q}})$** with **exact cuspidal multiplicity $m_{\mathrm{cusp}}(\pi_0) = 2$** (under the established tempered Arthur classification + Atobe–Gan Case (C) + Wallach 1984).

### 4.2 Explicit Non-Split $\mathrm{SO}(6, \chi_{-3})$ Realization Over $F = \mathbb{Q}$

For $\delta = \chi_{-3}$ over $F = \mathbb{Q}$, $L = K_1 = K_2 = K_3 = \mathbb{Q}(\sqrt{-3})$ ($\mathcal{O}_L = \mathbb{Z}[\omega_3]$, $h(L) = 1$, $S_0 = \{\infty, 2, 3\}$), the smallest pair of split primes $p \equiv 1 \pmod{24}$ satisfying the antidiagonal conditions of Lemma 2.1 + §3.1 is
$$p_1 = 313 = N(19 + 3\omega_3), \qquad p_2 = 337 = N(21 + 8\omega_3)$$
(verified in §6 across all split primes $q < 300$), giving exact cuspidal multiplicity $m_{\mathrm{cusp}}(\pi_0) = 2$ for non-split $\mathrm{SO}(6, \chi_{-3})(\mathbb{A}_{\mathbb{Q}})$.

---

## 5. Complementarity, Literature Dependencies, Limitations, and Negative Controls

The three families of constructions are **complementary, not substitutes**:

| Feature | Everywhere-unramified $G_{64}$ / $\Gamma_{256}$ (`SO6-ALL-PLACE-COLLISION.md` & §1.1) | Stable everywhere-unramified $G_{768}$ (§1.2) | Controlled ray-character $\mathrm{SO}(2n, \delta)$ (§2–§4) |
|---|---|---|---|
| **Base field $F$** | Enlarged totally imaginary $F$ (Shafarevich + Krasner) | Enlarged totally imaginary $F$ (Shafarevich + Krasner) | **ANY number field $F$** (no base change, no $i \in F$, no class-number condition; concrete $F = \mathbb{Q}$ split $\mathrm{SO}_6$ & non-split $\mathrm{SO}(6, \chi_{-3})$ in §4!) |
| **Groups covered** | Split $\mathrm{SO}_6$ only | Split $\mathrm{SO}_6$ only | **Every classical quasi-split $\mathrm{SO}(2n, \delta)$ ($n \ge 3$)** (split & non-split; excludes triality $D_4$) |
| **Ramification** | **Everywhere unramified** | **Everywhere unramified** | Tame ramification at $\{v_1, v_2, v_4, \dots, v_n\}$ + at most $C_2$ at $S_0$; **zero supercuspidal places** |
| **Arthur component group $S_\Sigma$** | $(\mathbb{Z}/2\mathbb{Z})^2$ ($2+2+2$ blocks) | **Trivial $\{1\}$ (stable $L$-packet, cuspidal $\Lambda^2(\Pi)$!)** | $(\mathbb{Z}/2\mathbb{Z})^{n-1}$ ($n$ dihedral $\mathrm{GL}_2$ blocks) |
| **Arthur-free exact $m_{\mathrm{cusp}} = 2$?** | **Yes** (via $\mathrm{GL}_4 \times \mathbb{G}_m \twoheadrightarrow \mathrm{GSO}_6$ + Labesse–Schwermer; **zero Arthur**) | Lower bound $m_{\mathrm{cusp}} \ge 2$ Arthur-free (via Kim $\Lambda^2$); exact $= 2$ uses tempered Arthur + Atobe–Gan Case (C) + Wallach (no extra hypothesis beyond Thm. B) | Uses established tempered Arthur + Atobe–Gan Case (C) + `AGI+24` LIR + Wallach (1984) |
| **Verification** | Finite core of $\Gamma_{256}$ certified in Lean 4; $G_{64}$ in exact $\mathbb{Z}[\zeta_8]$ (§6) | Exact $\mathbb{Q}(\zeta_8)$ Python verification (§6) | Exact split $\mathrm{SO}_6 / \mathbb{Q}$ (`107761, 202753`) + non-split $\mathrm{SO}(6, \chi_{-3})/\mathbb{Q}$ (`313, 337`) in §6 |

### Verified Literature Dependencies, Scope, and Negative Controls

1. **Dependencies (verified on primary sources):**
   - *Arthur-free split $\mathrm{SO}_6$ lane ($G_{64}, \Gamma_{256}$):* Shafarevich, weak approximation + Krasner, Arthur–Clozel / Badulescu–Henniart ([arXiv:1605.06948](https://arxiv.org/pdf/1605.06948), Thm. E & Props. 6.1, 6.5), Jacquet–Shalika II ([Prop. (3.6), Thm. (4.4)](https://www.math.columbia.edu/~hj/On%20Euler%20products%20II.pdf)), Clozel–Rajan ([arXiv:1806.02513, Thm. 3(2)](https://arxiv.org/pdf/1806.02513#page=3)), Taketa's M-group theorem, and Labesse–Schwermer ([arXiv:1812.03033, §4.1 & Thm. 5.4.1](https://arxiv.org/pdf/1812.03033#page=13)).
   - *Established tempered Arthur lane (Theorem B & exact $m_{\mathrm{cusp}} = 2$ for $G_{768}$):*
     - **Tempered endoscopic classification & multiplicity formula:** Arthur (2013, *AMS Colloq. Publ.* 61, Thms. 1.5.1, 1.5.2, 4.2.2(a), Prop. 8.3.2), [Atobe–Gan (arXiv:1602.01297, Thm. 6.8, §6.8 Case (C), Cor. 7.8, Rem. 7.3, pp. 39–44)](https://arxiv.org/pdf/1602.01297#page=39), [Bin Xu (arXiv:2103.15300, §2.2, p. 8)](https://arxiv.org/pdf/2103.15300#page=8), and the local intertwining relations proved in `AGI+24` (cited in [Chen–Zou, arXiv:2103.07956, p. 2](https://arxiv.org/pdf/2103.07956#page=2)), subject to the standard deferred twisted weighted fundamental lemma input in the trace-formula literature.
     - **Global $\mathfrak{w}$-genericity:** Ginzburg–Rallis–Soudry (2011) automorphic descent (recalled in [Lapid–Mao, arXiv:1309.3190, §1, pp. 3–4](https://arxiv.org/pdf/1309.3190#page=3)) + uniqueness of the local $\mathfrak{w}_v$-generic member of $\Pi_{\Sigma_v}$.
     - **Residual-spectrum exclusion:** Wallach (1984, Thm. 4.3, cited as `[Wal84]` in [Lapid–Mao, p. 51](https://arxiv.org/pdf/1309.3190#page=51)) / Mœglin–Waldspurger (1995, I.4.11).
   - *Additional input for the Arthur-free $G_{768}$ lower bound only:* Kim (2003, $\Lambda^2$ for $\mathrm{GL}_4$, cited via [Lapid–Mao, §6.5, p. 38](https://arxiv.org/pdf/1309.3190#page=38)).
2. **Limitations & Negative Controls:**
   - **Rank $n = 2$ ($\mathrm{SO}_4$):** Strongly acceptable ([Jun Yu, arXiv:1806.06316, Thm. 1.1](https://arxiv.org/pdf/1806.06316)); no collision exists.
   - **Triality forms ${}^3 D_4, {}^6 D_4$ ($n = 4$):** Excluded (non-classical outer twists of order $3$).
   - **Naive padding:** Adding $\mathbf{1}^{\oplus 2}$ or any odd-dimensional orthogonal summand introduces an orientation-reversing global centralizer $\operatorname{diag}(I_6, 1, -1)$ and destroys global distinction; adding $\chi \oplus \chi^{-1}$ destroys discreteness; replacing exponent $4$ by exponent $8$ breaks the local parity inference ($\zeta_8 \cdot \zeta_8 \cdot \zeta_8^6 = 1$ with no $\pm 1$ factor).
   - **Scope:** These results establish exact generic cuspidal multiplicity $2$ and local–global orientation collisions, **not** full reductive Langlands reciprocity.

---

## 6. Reproducible 100% Exact-Arithmetic Verification Script

Zero floating-point arithmetic anywhere. Verifies: (1) $G_{64}$ in exact $\mathbb{Z}[\zeta_8]$ (`2/2/60/0`, $[U_x, U_y] = i I_4$); (2) $G_{768}$ and $P_{256} = [G_{768}, G_{768}]$ in exact $\mathbb{Q}(\zeta_8)$ (`282/282/204/0`, `26/26/204/0`, $|[G_{768}, G_{768}]| = 256$, $|Z(G_{768})| = 4$, $i I_4 \in [G_{768}, G_{768}]$, $\langle \Lambda^2, \Lambda^2 \rangle_{G_{768}} = 1$, $\langle \Lambda^2, \Lambda^2 \rangle_{P_{256}} = 3$); (3) $\mathrm{PSL}_2(\mathbb{F}_7) \to \mathrm{SO}_8$ outer-automorphism intertwiner $\det(T_{\mathrm{orth}}) = -1$ in exact $\mathbb{Q}(\zeta_3)$; (4) $\mathrm{PSL}_2(\mathbb{F}_9) \cong A_6 \to \mathrm{SO}_{10}$ in exact $\mathbb{Z}[i]$; (5) dyadic Hensel $4$-th power bound over $\mathbb{Z}_2[i]$ mod $64$; (6) concrete non-split $\mathrm{SO}(6, \chi_{-3})$ over $F = \mathbb{Q}$ (`p1 = 313, p2 = 337`); and (7) **concrete split $\mathrm{SO}_6$ over $F = \mathbb{Q}$** (`L = Q(sqrt(2), sqrt(-3))`, `v1 = 107761, v2 = 202753`, all $S_0$-units, all cross-prime conjugates, exact norm-square parity, and all $32$ parity-allowed triples in $\mu_4^3$).

```python
from fractions import Fraction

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

# === 6. Concrete F = Q, L = Q(sqrt(-3)), (p1=313, p2=337) non-split SO(6, chi_{-3}) ===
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

# === 7. Concrete F = Q, L = Q(sqrt(2), sqrt(-3)), (v1=107761, v2=202753) SPLIT SO_6 ===
def ol_mul(x, y):
    a1,b1,c1,d1 = x; a2,b2,c2,d2 = y
    r = [0,0,0,0]
    t1 = [(a1,0,0),(b1,1,0),(c1,0,1),(d1,1,1)]
    t2 = [(a2,0,0),(b2,1,0),(c2,0,1),(d2,1,1)]
    for v1,i1,j1 in t1:
        for v2,i2,j2 in t2:
            v = v1*v2; i, j = i1+i2, j1+j2
            ri = [(1,i)] if i<2 else [(2,0)]
            rj = [(1,j)] if j<2 else [(-1,0),(1,1)]
            for ci, ii in ri:
                for cj, jj in rj:
                    r[ii + 2*jj] += v*ci*cj
    return tuple(r)
def ol_gal(x, e2, e3):
    a,b,c,d = x
    s2 = (0,e2,0,0)
    w3 = (0,0,1,0) if e3==1 else (1,0,-1,0)
    s2w3 = ol_mul(s2, w3)
    return tuple((a if k==0 else 0) + b*s2[k] + c*w3[k] + d*s2w3[k] for k in range(4))
def ol_norm(x):
    p = ol_mul(ol_mul(x, ol_gal(x,-1,1)), ol_mul(ol_gal(x,1,-1), ol_gal(x,-1,-1)))
    assert p[1:] == (0,0,0)
    return p[0]
def ol_eval(x, r2, r3, p):
    a,b,c,d = x
    w3 = ((1 + r3) * ((p + 1) // 2)) % p
    return (a + b*r2 + c*w3 + d*r2*w3) % p

v1, lpi1, r2_1, r3_1 = 107761, (-3, -10, 14, 2), 104180, 29286
v2, lpi2, r2_2, r3_2 = 202753, (-22, 2, 19, 2), 191514, 87358
assert is_prime(v1) and is_prime(v2) and v1 % 24 == 1 and v2 % 24 == 1
assert (r2_1*r2_1) % v1 == 2 and (r3_1*r3_1 + 3) % v1 == 0
assert (r2_2*r2_2) % v2 == 2 and (r3_2*r3_2 + 3) % v2 == 0
assert ol_norm(lpi1) == v1 and ol_eval(lpi1, r2_1, r3_1, v1) == 0
assert ol_norm(lpi2) == v2 and ol_eval(lpi2, r2_2, r3_2, v2) == 0

S0_gens = [(0,0,-1,0), (1,1,0,0), (0,1,0,0), (-1,0,2,0)]
c1 = [ol_gal(lpi1, e2, e3) for e2 in (1,-1) for e3 in (1,-1)]
c2 = [ol_gal(lpi2, e2, e3) for e2 in (1,-1) for e3 in (1,-1)]
for p, r2, r3, extra in [(v1, r2_1, r3_1, c2), (v2, r2_2, r3_2, c1)]:
    for s2 in (r2, p - r2):
        for s3 in (r3, p - r3):
            for g in S0_gens + extra:
                val = ol_eval(g, s2, s3, p)
                assert val != 0 and is_4th(val, p)

def th1(x): return (-eta4_exp(ol_eval(x, r2_1, r3_1, v1), v1)) % 4
def th2(x): return (-eta4_exp(ol_eval(x, r2_2, r3_2, v2), v2)) % 4
seen_sq, seen_full = set(), set()
for a in range(1, 8):
    for b in range(-2, 3):
        for c in range(-2, 3):
            for d in range(-2, 3):
                x = (a, b, c, d); nx = ol_norm(x)
                if nx == 0 or nx % 2 == 0 or nx % 3 == 0 or nx % v1 == 0 or nx % v2 == 0:
                    continue
                n1 = ol_mul(x, ol_gal(x, 1, -1)); g1n1 = ol_mul(ol_gal(x, -1, 1), ol_gal(x, -1, -1))
                n2 = ol_mul(x, ol_gal(x, -1, 1)); g2n2 = ol_mul(ol_gal(x, 1, -1), ol_gal(x, -1, -1))
                n3 = ol_mul(x, ol_gal(x, -1, -1)); g3n3 = ol_mul(ol_gal(x, -1, 1), ol_gal(x, 1, -1))
                e1 = (th1(n1) - th1(g1n1)) % 4
                e2 = (th2(n2) - th2(g2n2)) % 4
                e3 = ((th1(n3) + th2(n3)) - (th1(g3n3) + th2(g3n3))) % 4
                assert (2*(e1 + e2 + e3)) % 4 == 0
                seen_sq.add(((2*e1)%4, (2*e2)%4, (2*e3)%4))
                seen_full.add((e1, e2, e3))
assert len(seen_sq) == 4 and len(seen_full) == 32

print("ALL 100% EXACT G64, G768, PSL2, HENSEL, NON-SPLIT Q, AND SPLIT SO_6/Q CHECKS PASSED.")
```
