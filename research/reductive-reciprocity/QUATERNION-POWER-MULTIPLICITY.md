# Unbounded All-Place Cuspidal Multiplicity on $\mathrm{SL}_{8^r}/\mu_{8^r/2}$ Over $\mathbb{Q}$ via Quaternion Powers $Q_8^r$

> **Role in `jawest/langlands-atg`:** Standalone companion theorem to [`SLN-QUOTIENT-WEAK-AMBIGUITY.md`](./SLN-QUOTIENT-WEAK-AMBIGUITY.md) (built on `review/neon-general-reductive-central-isogeny` at `f10a2b7` and `main` at `c1c1ac3`). For every integer $r \ge 1$, constructs $r$ **linearly disjoint, everywhere locally cyclic CM $Q_8$-extensions** $L^{(1)}, \dots, L^{(r)}$ of $\mathbb{Q}$ whose compositum $L = L^{(1)} \cdots L^{(r)}$ has Galois group $Q_8^r$ and **abelian exponent-$4$ decomposition groups** at every finite place of $\mathbb{Q}$. Monomial induction of an algebraic CM Hecke character of $L$ produces, on the split reductive group $H_r := \mathrm{SL}_{8^r}/\mu_{8^r/2}$ over $\mathbb{Q}$ itself (with **no auxiliary base change**):
> - **$4^r$ globally nonconjugate, everywhere-locally-conjugate** geometric $\widehat{H}_r$-parameters (matching at every finite place including $\ell$, and at $\infty$); and
> - **$4^r$ pairwise orthogonal embedded copies** of **one abstract globally $\mathfrak{w}$-generic cuspidal automorphic representation** $\pi_{H_r}(\mathbf{1})$ in $L^2_{\mathrm{cusp}}(H_r(\mathbb{Q})\backslash H_r(\mathbb{A}_{\mathbb{Q}}))$, proving **unconditionally**
>   $$m_{\mathrm{cusp}}\bigl(\pi_{H_r}(\mathbf{1})\bigr) \;\ge\; 4^r \;=\; n^{2/3} \qquad (n = 8^r)$$
>   with **exact multiplicity $4^r$** within the fixed $\mathrm{GL}_{8^r}$ twist class $[P]$.
>
> We further prove by **Chevalley–Warning over $\mathbb{F}_2$** that $2/3$ is the **exact sharp optimal exponent** among all nilpotency-class-$2$ $2$-groups avoiding involutions outside $[G, G]$ (ruling out the central product $Q_8^{\circ r}$ and beating odd class-$2$ $p$-groups' $\le 1/2$ bound), and verify that $n = 8, G = Q_8$ is the unique minimal rank among all $14$ finite groups of order $n \le 8$.
>
> **Scope and honesty boundary:** Theorem 1 (all $4^r$ globally distinct, everywhere-locally-conjugate parameters, unconditional cuspidal automorphic realization $P = \operatorname{AI}_{L/\mathbb{Q}}(\psi)$, unconditional lower bound $m_{\mathrm{cusp}}(\pi_{H_r}(\mathbf{1})) \ge 4^r$, and exact fixed-$[P]$ multiplicity $4^r$) is **completely unconditional on `gln`**, resting solely on Dirichlet's theorem, Legendre's theorem / Witt's criterion, iterated quadratic automorphic induction ([Arthur–Clozel 1989]; [Henniart 2012]), local automorphic induction ([Henniart–Herb 1995]), local Langlands compatibility ([Harris–Taylor 2001]; [Henniart 2000]; [Henniart 1993]), and positive-real-center ambient restriction ([Labesse–Schwermer 2019]). For $r \ge 2$, the Schur multiplier $H^2(Q_8^r, \mathbb{C}^\times) \cong (\mathbb{Z}/2\mathbb{Z})^{4\binom{r}{2}}$ is **nonzero**, so proving exact *total* cuspidal multiplicity $= 4^r$ across arbitrary competing $\mathrm{GL}_{8^r}$ twist classes remains open for $r \ge 2$ (Remark 3.2), in sharp contrast to $r = 1$ ([`SLN-QUOTIENT-WEAK-AMBIGUITY.md`, Theorem 4.3](./SLN-QUOTIENT-WEAK-AMBIGUITY.md#42-exact-positive-real-center-exhaustion-and-exact-total-multiplicity-m_mathrmcusppi_hmathbf1--4)). No Lean verification of the arithmetic steps is claimed.

---

## Executive Summary & Main Results

Let $r \ge 1$, $n := 8^r$, $d := n/2 = 4 \cdot 8^{r-1}$, $b := n/d = 2$, and $H_r := \mathrm{SL}_n / \mu_d$ over $\mathbb{Q}$. As in [`SLN-QUOTIENT-WEAK-AMBIGUITY.md`, §1](./SLN-QUOTIENT-WEAK-AMBIGUITY.md#1-exact-weak-ambiguity-criterion-for-h--mathrmsl_n--mu_d-d-mid-n), the fiber-product ambient group is $G_r := \mathrm{GL}_n \times \mathbb{G}_m$, with $J_r = \ker(\nu : (m, q) \mapsto (\det m) q^{-2})$, $R = \ker(q : J_r \twoheadrightarrow H_r)$ embedded via $k_q(z) = (z I_n, z^d)$, $Q = \mathbb{G}_m$, $p(q) = q^2$, $\widehat{H}_r = \mathrm{SL}_n/\mu_2$, and $Z(\widehat{H}_r) = \mu_d$.

**Theorem 1 (Unconditional Unbounded All-Place Multiplicity $4^r = n^{2/3}$ Over $\mathbb{Q}$, §§1–3).**
For every integer $r \ge 1$, there exist $r$ linearly disjoint, everywhere locally cyclic CM $Q_8$-extensions $L^{(1)}, \dots, L^{(r)}$ of $\mathbb{Q}$ (explicitly given for $r = 2$ by $(p_1, q_1) = (17, 89)$ and $(p_2, q_2) = (41, 73)$) with compositum $L := L^{(1)} \cdots L^{(r)}$ ($\operatorname{Gal}(L/\mathbb{Q}) \cong Q_8^r$, $\mu(L) = \{\pm 1\}$) and an everywhere-unramified unitary algebraic Hecke character $\psi$ of $L$ with $n = 8^r$ pairwise distinct antisymmetric weights such that $\rho := \operatorname{Ind}_{G_L}^{G_{\mathbb{Q}}}(\psi_\ell) : G_{\mathbb{Q}} \to \mathrm{SL}_n(\overline{\mathbb{Q}}_\ell)$ and its unconditional iterated quadratic automorphic induction $P := \operatorname{AI}_{L/\mathbb{Q}}(\psi)$ on $\mathrm{GL}_n(\mathbb{A}_{\mathbb{Q}})$ ($\omega_P = \mathbf{1}$) satisfy:
1. *(Actual $\widehat{H}_r$-parameter & $4^r$ globally distinct, everywhere-locally-conjugate twists):* $\varphi_H := \widehat{\iota}(\rho, \mathbf{1}) : G_{\mathbb{Q}} \to \widehat{H}_r(\overline{\mathbb{Q}}_\ell)$ is an irreducible geometric parameter with $\pi_0(G_{\bar\rho}) = Q_8^r$. As $\alpha$ ranges over $\operatorname{Hom}(Q_8^r, \{\pm 1\}) \cong V_4^r$ ($4^r$ characters), the twists $\varphi_H \cdot \alpha$ are **pairwise globally nonconjugate** in $\widehat{H}_r(\overline{\mathbb{Q}}_\ell)$, yet for **every** place $v$ of $\mathbb{Q}$ (every finite prime including $\ell$, and $v = \infty$) there exists an explicit simultaneous diagonal intertwiner $T_v \in \mathrm{SL}_n(\overline{\mathbb{Q}}_\ell)$ whose image in $\widehat{H}_r$ conjugates $\varphi_H|_{G_{\mathbb{Q}_v}}$ to $(\varphi_H \cdot \alpha)|_{G_{\mathbb{Q}_v}}$.
2. *(Exact ambiguity groups):* Within the fixed $\mathrm{GL}_n$ twist class $[P]$,
   $$\mathcal{S}_{\mathbb{C}} \circ p \;=\; \{\mathbf{1}\} \;\subsetneq\; \mathcal{A}_{\mathrm{all}}(P) \;=\; \mathcal{A}_{\mathrm{str}}(P) \;=\; \mathcal{A}_{\mathrm{wk}}(P) \;=\; \operatorname{Hom}(Q_8^r,\, \{\pm 1\}) \;\cong\; V_4^r \qquad (|V_4^r| = 4^r).$$
3. *(Unconditional cuspidal multiplicity lower bound & exact fixed-$[P]$ multiplicity):* All $4^r$ selected globally $\mathfrak{w}$-generic constituents $\pi_{H_r}(\alpha)$ ($\alpha \in V_4^r$) are **isomorphic as abstract representations** of $H_r(\mathbb{A}_{\mathbb{Q}})$, while their $4^r$ ambient restriction spaces $\mathcal{R}(P \boxtimes \alpha)$ are **pairwise orthogonal** in $L^2_{\mathrm{cusp}}(H_r(\mathbb{Q})\backslash H_r(\mathbb{A}_{\mathbb{Q}}))$. Consequently, unconditionally on `gln`,
   $$m_{\mathrm{cusp}}\bigl(\pi_{H_r}(\mathbf{1})\bigr) \;\ge\; 4^r \;=\; n^{2/3},$$
   with **exact multiplicity $4^r$** inside the fixed $\mathrm{GL}_n$ twist class $[P]$.

**Theorem 2 (Sharpness of the Exponent $2/3$ and Rank-Eight Minimality, §4).**
1. *(Central-product failure):* Replacing $Q_8^r$ ($|Q_8^r| = 8^r$) by the smaller central product $E_r := Q_8^{\circ r}$ ($|E_r| = 2 \cdot 4^r$, $r \ge 2$) **completely destroys the phenomenon**: the elements of order $2$ outside $Z(E_r)$ (such as $(i, j, 1, \dots, 1)$) generate $E_r/Z(E_r) \cong V_4^r$, so **every** nontrivial character $\alpha \in \operatorname{Hom}(E_r, \{\pm 1\})$ fails both the weak criterion and local conjugacy!
2. *(Chevalley–Warning sharpness):* For **any** finite nilpotency-class-$2$ $2$-group $G$ with $G^{\mathrm{ab}} \cong \mathbb{F}_2^m$, $[G, G] \cong \mathbb{F}_2^k$, and no involutions outside $[G, G]$ ($\Omega_1(G) \le [G, G]$), Chevalley–Warning over $\mathbb{F}_2$ forces $m \le 2k$, hence
   $$|\operatorname{Hom}(G, \{\pm 1\})| \;=\; 2^m \;\le\; |G|^{2/3} \;=\; n^{2/3}.$$
   Thus $Q_8^r$ achieves the **exact optimal exponent $2/3$**! By contrast, for any odd prime $p$, regularity of class-$2$ $p$-groups forces $m \le k$ and exponent $\le 1/2$ (the smallest example $M_{p^3}$ achieves only $p = (p^3)^{1/3}$).
3. *(Minimality of rank $8$):* Across all $14$ isomorphism classes of finite groups of order $1 \le n \le 8$ and all divisors $d \mid n$, **$n = 8, G = Q_8, H = \mathrm{SL}_8/\mu_4$ is the unique minimal regular-monomial realization** with $\mathcal{S}_{\mathbb{C}}\circ p \subsetneq \mathcal{A}_{\mathrm{wk}}(P)$.

---

## 1. Linearly Disjoint Locally-Cyclic CM $Q_8^r$-Extensions Over $\mathbb{Q}$

### 1.1 Independent Biquadratics, Witt's Obstruction, and Constructive CM $Q_8$-Lifts

**Proposition 1.1 (Constructive Family of Independent Locally-Cyclic CM $Q_8$-Fields Over $\mathbb{Q}$).**
For every integer $r \ge 1$:
1. *(Inductive Dirichlet selection):* There exist $2r$ pairwise distinct primes $p_1, q_1, \dots, p_r, q_r$ satisfying, for each $m = 1, \dots, r$,
   $$p_m \equiv 1 \pmod 8, \qquad q_m \equiv 1 \pmod 8, \qquad \left(\frac{p_m}{q_m}\right) \;=\; \left(\frac{q_m}{p_m}\right) \;=\; +1.$$
   (Inductively, pick any fresh prime $p_m \equiv 1 \pmod 8$, then by Dirichlet's theorem pick a fresh prime $q_m \equiv 1 \pmod{8 p_m}$, whence $(q_m/p_m) = (1/p_m) = +1$ and quadratic reciprocity gives $(p_m/q_m) = +1$.)
2. *(Everywhere locally cyclic biquadratic & vanishing Witt obstruction):* For each $m$, set $K^{(m)} := \mathbb{Q}(\sqrt{p_m}, \sqrt{q_m})$. Then $K^{(m)}$ is totally real, $2$ splits completely in $K^{(m)}$ ($p_m, q_m \in (\mathbb{Q}_2^\times)^2$), $D_{p_m}(K^{(m)}/\mathbb{Q}) \cong C_2$ ($q_m \in (\mathbb{Q}_{p_m}^\times)^2$), $D_{q_m}(K^{(m)}/\mathbb{Q}) \cong C_2$ ($p_m \in (\mathbb{Q}_{q_m}^\times)^2$), and $K^{(m)}/\mathbb{Q}$ is unramified outside $\{p_m, q_m\}$. Hence **$D_v(K^{(m)}/\mathbb{Q}) \le C_2$ is cyclic at every place $v$ of $\mathbb{Q}$**, and Witt's $Q_8$-embedding obstruction ([Witt 1936]) vanishes identically at every place $v$ of $\mathbb{Q}$:
   $$(p_m, q_m)_v \, (p_m, -1)_v \, (q_m, -1)_v \;=\; (+1)(+1)(+1) \;=\; +1 \qquad (\forall\, v).$$
3. *(Explicit constructive CM $Q_8$-extension $L^{(m)}/\mathbb{Q}$):* Write $p_m = x_m^2 + y_m^2$ ($x_m, y_m \in \mathbb{Z}_{>0}$, Fermat's two-square theorem) and choose positive integers $a_m, b_m, t_m \in \mathbb{Z}_{>0}$ solving the ternary conic
   $$q_m a_m^2 - p_m b_m^2 \;=\; t_m^2$$
   (which exists by **Legendre's theorem**, since the Hilbert symbol $(q_m, -p_m)_v$ equals $+1$ at $v = \infty$, at $v = 2$ since $q_m \equiv 1 \pmod 8$, at $v = p_m$ since $(q_m/p_m) = +1$, at $v = q_m$ since $(-p_m/q_m) = (p_m/q_m) = +1$, and at all other primes by unramifiedness; furthermore $a_m, b_m, t_m \neq 0$ because $q_m$ and $p_m q_m$ are non-squares). Put
   $$u^{(m)} \;:=\; \bigl(p_m + x_m\sqrt{p_m}\bigr)\bigl(q_m a_m + b_m\sqrt{p_m q_m}\bigr) \;\in\; K^{(m)}, \qquad L^{(m)} \;:=\; K^{(m)}\bigl(\sqrt{-u^{(m)}}\bigr).$$
   Then $u^{(m)}$ is **totally positive** ($p_m > x_m^2$ and $q_m a_m^2 > p_m b_m^2$), so $-u^{(m)}$ is totally negative and **$L^{(m)}/\mathbb{Q}$ is a CM Galois $Q_8$-extension** with complex conjugation equal to the unique central involution $c_m = -1 \in Z(Q_8)$, and **$D_v(L^{(m)}/\mathbb{Q}) \subsetneq Q_8$ is cyclic (of order $1, 2,$ or $4$) at every place $v$ of $\mathbb{Q}$** (with $D_\infty(L^{(m)}/\mathbb{Q}) = \langle c_m \rangle$).

*Proof of (3).* For the three nontrivial automorphisms $\sigma_1, \sigma_2, \sigma_3 \in \operatorname{Gal}(K^{(m)}/\mathbb{Q})$ acting on $(\sqrt{p_m}, \sqrt{q_m})$ by $(-1, 1), (1, -1), (-1, -1)$ respectively, define
$$u_{m, 3} := \frac{p_m - x_m\sqrt{p_m}}{y_m\sqrt{p_m}}, \qquad u_{m, 2} := \frac{q_m a_m - b_m\sqrt{p_m q_m}}{t_m\sqrt{q_m}}, \qquad u_{m, 1} := u_{m, 3}\, u_{m, 2} = \frac{(p_m - x_m\sqrt{p_m})(q_m a_m - b_m\sqrt{p_m q_m})}{y_m t_m \sqrt{p_m q_m}}.$$
Using $(p_m - x_m\sqrt{p_m})(p_m + x_m\sqrt{p_m}) = p_m y_m^2$ and $(q_m a_m - b_m\sqrt{p_m q_m})(q_m a_m + b_m\sqrt{p_m q_m}) = q_m t_m^2$, direct multiplication gives the literal identities $\sigma_i(-u^{(m)}) = u_{m, i}^2(-u^{(m)})$ and $\sigma_i(u_{m, i})\, u_{m, i} = -1$ for all $i = 1, 2, 3$. Hence $L^{(m)}/\mathbb{Q}$ is Galois of group $Q_8$ with central involution $c_m$ negating $\sqrt{-u^{(m)}}$ (which is complex conjugation because $-u^{(m)}$ is totally negative). Because $\Phi(Q_8) = \langle c_m \rangle = \operatorname{Gal}(L^{(m)}/K^{(m)})$ is the Frattini subgroup and $D_v(K^{(m)}/\mathbb{Q}) \subsetneq V_4$ for every $v$, we have $D_v(L^{(m)}/\mathbb{Q}) \subsetneq Q_8$, hence cyclic (order $1, 2,$ or $4$) at every place $v$. *(Note also that for **any** Witt $Q_8$-solution $K^{(m)}(\sqrt{\beta_m})$, $\sigma_i(\beta_m)/\beta_m = u_i^2 > 0$ forces all four real conjugates of $\beta_m$ to share one sign, so replacing $\beta_m$ by $-\beta_m$ whenever $\beta_m > 0$ always yields a CM $Q_8$-field!)* $\square$

**Concrete $r = 2$ realization (verified in §5):**
- Pair $1$: $(p_1, q_1) = (17, 89)$ ($17 = 1^2 + 4^2$, $89 \cdot 3^2 - 17 \cdot 1^2 = 784 = 28^2$), giving
  $$u^{(1)} \;=\; \bigl(17 + \sqrt{17}\bigr)\bigl(267 + \sqrt{1513}\bigr), \qquad L^{(1)} \;=\; \mathbb{Q}(\sqrt{17}, \sqrt{89})\bigl(\sqrt{-u^{(1)}}\bigr).$$
- Pair $2$: $(p_2, q_2) = (41, 73)$ ($41 = 5^2 + 4^2$, $73 \cdot 3^2 - 41 \cdot 4^2 = 1^2$), giving
  $$u^{(2)} \;=\; \bigl(41 + 5\sqrt{41}\bigr)\bigl(219 + 4\sqrt{2993}\bigr), \qquad L^{(2)} \;=\; \mathbb{Q}(\sqrt{41}, \sqrt{73})\bigl(\sqrt{-u^{(2)}}\bigr).$$

### 1.2 Frattini Linear Disjointness, $\mu(L) = \{\pm 1\}$, and Abelian Exponent-$4$ Local Subgroups

Set $K := K^{(1)} \cdots K^{(r)} = \mathbb{Q}(\sqrt{p_1}, \sqrt{q_1}, \dots, \sqrt{p_r}, \sqrt{q_r})$ and $L := L^{(1)} \cdots L^{(r)}$.

**Proposition 1.2 (Linear Disjointness via Frattini, Roots of Unity, and Local Abelian Structure).**
1. *(Automatic linear disjointness — zero conditions on auxiliary ramification):* Because the $2r$ primes $p_1, q_1, \dots, p_r, q_r$ are pairwise distinct, Kummer theory gives $\operatorname{Gal}(K/\mathbb{Q}) \xrightarrow{\sim} \prod_{m=1}^r \operatorname{Gal}(K^{(m)}/\mathbb{Q}) \cong V_4^r$. The restriction embedding $G := \operatorname{Gal}(L/\mathbb{Q}) \hookrightarrow \prod_{m=1}^r \operatorname{Gal}(L^{(m)}/\mathbb{Q}) = Q_8^r$ surjects onto $Q_8^r / \{\pm 1\}^r = V_4^r = \operatorname{Gal}(K/\mathbb{Q})$. Since $\Phi(Q_8^r) = (Q_8^r)^2 [Q_8^r, Q_8^r] = \{\pm 1\}^r$ is the **Frattini subgroup** of the $2$-group $Q_8^r$ (Burnside's basis theorem), $G \cdot \Phi(Q_8^r) = Q_8^r$ forces **$G = Q_8^r$ literally!** Hence $L^{(1)}, \dots, L^{(r)}$ are linearly disjoint over $\mathbb{Q}$, $[L : \mathbb{Q}] = 8^r$, and $L$ is a **CM field** with complex conjugation $c = (-1, \dots, -1) \in Z(Q_8^r)$.
2. *(Roots of unity):* **$\mu(L) = \{\pm 1\}$ for every $r \ge 1$.** Indeed, for any $\zeta \in \mu(L)$, $\mathbb{Q}(\zeta)/\mathbb{Q}$ is an abelian subextension of $L/\mathbb{Q}$, hence lies inside the maximal abelian subfield $L^{[Q_8^r, Q_8^r]} = K$; since $K$ is totally real, $\mu(K) = \{\pm 1\}$.
3. *(Abelian exponent-$4$ decomposition groups everywhere):* At every finite place $v$ of $\mathbb{Q}$,
   $$D_v \;:=\; D_v(L/\mathbb{Q}) \;\hookrightarrow\; \prod_{m=1}^r D_v\bigl(L^{(m)}/\mathbb{Q}\bigr) \;\le\; Q_8^r.$$
   Because each factor $D_v(L^{(m)}/\mathbb{Q})$ is cyclic of order dividing $4$, **$D_v$ is a finite abelian $2$-group of exponent dividing $4$**:
   $$D_v \;\cong\; C_4^{a_v} \times C_2^{b_v} \qquad (0 \le a_v + b_v \le r, \quad |D_v| \le 4^r).$$
   Moreover, every element $x = (x_1, \dots, x_r) \in D_v$ of order dividing $2$ satisfies $x_m^2 = 1$ in $Q_8$ for all $m$, hence **$x \in \{\pm 1\}^r = [Q_8^r, Q_8^r]$**. At $v = \infty$, $D_\infty = \langle c \rangle \le \{\pm 1\}^r = [Q_8^r, Q_8^r]$. $\square$

---

## 2. Monomial Induction on $Q_8^r$, Determinant-$1$ $\widehat{H}_r$-Parameter, and Simultaneous Local Intertwiners

Fix a CM type $\Phi$ of $L$ ($|\Phi| = n/2 = 4 \cdot 8^{r-1}$) and assign $4 \cdot 8^{r-1}$ pairwise distinct even positive integers $\{w_\tau : \tau \in \Phi\}$ (for example, $w_k := 2 \cdot 3^{k-1}$ for $k = 1, \dots, 4 \cdot 8^{r-1}$). Define
$$\psi_\infty(z) \;:=\; \prod_{\tau \in \Phi} \left(\frac{\tau(z)}{\overline{\tau(z)}}\right)^{w_\tau}.$$
Because $L$ is CM with $\mu(L) = \{\pm 1\}$ (Proposition 1.2(2)) and every $w_\tau$ is even, Kronecker's theorem gives $\psi_\infty(\mathcal{O}_L^\times) = \{+1\}$, extending to an **everywhere-unramified** unitary algebraic Hecke character $\psi_0 : C_L \to S^1$. Let $\rho_0 := \operatorname{Ind}_{G_L}^{G_{\mathbb{Q}}}(\psi_{0, \ell})$ and $N := \operatorname{lcm}(2, N_1, N_2, N_3)$ where $N_1 := |H_0/H_0^\circ|$ ($H_0 := \overline{\rho_0(G_L)}^{\mathrm{Zar}}$), $N_2 := \operatorname{ord}(\psi_0|_{C_{\mathbb{Q}}})$, and $N_3 := \operatorname{ord}(\psi_0 \cdot \psi_0^c)$ (all finite since $\psi_\infty$ is antisymmetric and $\mathbb{Q}$ is totally real). Set
$$\psi \;:=\; \psi_0^N, \qquad \rho \;:=\; \operatorname{Ind}_{G_L}^{G_{\mathbb{Q}}}(\psi_\ell) \;:\; G_{\mathbb{Q}} \;\longrightarrow\; \mathrm{GL}_n(\overline{\mathbb{Q}}_\ell).$$

**Proposition 2.1 (Actual $\widehat{H}_r$-Parameter, Exact Weak Group $V_4^r$, and Unconditional Automorphic Induction).**
1. *(Irreducibility, $\det(\rho) = \mathbf{1}$, and actual $\widehat{H}_r$-parameter):* The $n = 8^r$ labeled Hodge–Tate weights $\{\pm N w_\tau : \tau \in \Phi\}$ are pairwise distinct, so $\rho$ is absolutely irreducible, $G_\rho^\circ = H_0^\circ$ is a connected diagonal torus with $n$ distinct coordinate characters, $\pi_0(G_{\bar\rho}) = Q_8^r$, $K_{\mathrm{comp}} = L$, and $\psi^c = \psi^{-1}$. Every $g \in Q_8^r$ has order $r_g \in \{1, 2, 4\}$ and decomposes in the regular permutation representation into $8^r / r_g$ disjoint $r_g$-cycles; since $8^r / r_g \ge 2 \cdot 8^{r-1}$ is **always even**, the regular permutation sign is identically trivial:
   $$\varepsilon_{\mathrm{reg}}(g) \;=\; \bigl((-1)^{r_g - 1}\bigr)^{8^r/r_g} \;=\; +1 \qquad (\forall\, g \in Q_8^r).$$
   Together with $N_2 \mid N$, $\det(\rho) = \varepsilon_{\mathrm{reg}}(Q_8^r) \cdot (\psi_{0, \ell} \circ \operatorname{Ver})^N = \mathbf{1}$. Hence $\rho : G_{\mathbb{Q}} \to \mathrm{SL}_n(\overline{\mathbb{Q}}_\ell)$, and $\varphi_H := \widehat{\iota}(\rho, \mathbf{1}) : G_{\mathbb{Q}} \to \widehat{H}_r(\overline{\mathbb{Q}}_\ell)$ is an actual geometric $\widehat{H}_r$-parameter.
2. *(Exact weak ambiguity group $\mathcal{A}_{\mathrm{wk}}(P) = V_4^r$ without assuming $\Pi(g) \in \widetilde{C}_g$):* For every $g \in Q_8^r$ of order $4$, every matrix $M = D \cdot \Pi(g) \in \widetilde{C}_g$ is a monomial matrix of $8^r/4$ disjoint $4$-cycles, so $\det(T I_n - M) \in \mathbb{C}[T^4]$ forces $4 \mid m_g$ and hence $2 \mid (m_g / \gcd(m_g, 2))$. Every character $\alpha \in \operatorname{Hom}(Q_8^r, \mathbb{C}^\times)$ already factors through $(Q_8^r)^{\mathrm{ab}} \cong V_4^r$ (exponent $2$), so $\alpha(g) = +1$ on all elements $g \in \{\pm 1\}^r$ of order $1$ or $2$ and $\alpha(g) \in \mu_2 \subseteq \mu_{m_g/\gcd(m_g, 2)}$ on all elements of order $4$. By [`SLN-QUOTIENT-WEAK-AMBIGUITY.md`, Theorem 1.3](./SLN-QUOTIENT-WEAK-AMBIGUITY.md#1-exact-weak-ambiguity-criterion-for-h--mathrmsl_n--mu_d-d-mid-n),
   $$\mathcal{A}_{\mathrm{wk}}(P) \;=\; \operatorname{Hom}(Q_8^r,\, \{\pm 1\}) \;\cong\; V_4^r \quad (|V_4^r| = 4^r), \qquad \text{while}\qquad \mathcal{S}_{\mathbb{C}} \circ p \;=\; \bigl\{\chi^2 : \chi \in V_4^r\bigr\} \;=\; \{\mathbf{1}\}.$$
3. *(Unconditional $3r$-step quadratic automorphic induction & all-place LLC compatibility):* Because $Q_8^r$ is a finite $2$-group, refining $1 \triangleleft \langle c_m \rangle \triangleleft \langle i_m \rangle \triangleleft Q_8$ factor-by-factor yields a subnormal chain of $3r$ quadratic extensions $\mathbb{Q} = F_0 \subset F_1 \subset \dots \subset F_{3r} = L$. Iterating quadratic automorphic induction ([Arthur–Clozel 1989, Ch. 3, Thm. 6.2 & Prop. 6.5]; [Henniart 2012, *Bull. Soc. Math. France* 140, 1–17]) produces an irreducible **cuspidal** automorphic representation $P := \operatorname{AI}_{L/\mathbb{Q}}(\psi)$ of $\mathrm{GL}_n(\mathbb{A}_{\mathbb{Q}})$ with $\omega_P = \mathbf{1}$:
   - *Cuspidality at every step $E/E_0$ ($\operatorname{Gal}(E/E_0) = \langle \sigma \rangle$):* Letting $\tau$ be the induced cuspidal representation on $\mathrm{GL}_{[L:E]}(\mathbb{A}_E)$, we verify $\tau^\sigma \not\simeq \tau$ already at the archimedean places! At any archimedean place $w$ of $E$, the archimedean weights of $\tau_w$ form the subset $S_w \subset \{\pm N w_\tau\}$ of embeddings of $L$ extending $w$:
     - if $\sigma(w) \neq w$ (whether $w$ is complex or real), $S_w$ and $S_{\sigma^{-1}(w)}$ are disjoint subsets of the $8^r$ pairwise distinct weights (and for real $w$, $|S_w|$ and $|S_{\sigma^{-1}(w)}|$ are disjoint subsets of the $4 \cdot 8^{r-1}$ pairwise distinct positive weights $N w_\tau$), so $\tau_w \not\simeq \tau_{\sigma^{-1}(w)}$;
     - if $\sigma(w) = w$ (so $w$ is complex, $v = w|_{E_0}$ is real, and $\sigma$ acts as complex conjugation $c$ on $E_w \cong \mathbb{C}$), then $c \notin \operatorname{Gal}(L/E)$, so $S_w$ contains no conjugate pair $\{a, -a\}$; hence $-S_w \cap S_w = \emptyset$ and $(\tau^\sigma)_w \not\simeq \tau_w$.
     Thus $\tau^\sigma \not\simeq \tau$ at all $3r$ steps, so every step is cuspidal!
   - *All-place local Langlands matching:* By [Henniart 2012] (compatibility of global cyclic automorphic induction at every finite place with the local automorphic induction of [Henniart–Herb 1995, *Duke Math. J.* 78, 131–192]), compatibility of the Local Langlands Correspondence with Henniart–Herb local automorphic induction ([Harris–Taylor 2001, Ch. VII]; [Henniart 2000, *Invent. Math.* 139, 439–455]; [Henniart 1993, *Invent. Math.* 113, 339–350]), and archimedean induction ([Arthur–Clozel 1989, Ch. 3, §6]), $P_v$ matches $\operatorname{Ind}_{W_{L, w}}^{W_{\mathbb{Q}_v}}(\psi_w)$ at **every** place $v$ of $\mathbb{Q}$ (with $N_v = 0$). $\square$

**Proposition 2.2 (Local Square Roots & Simultaneous Determinant-$1$ Intertwiners at Every Place of $\mathbb{Q}$).**
For **every** character $\alpha \in \operatorname{Hom}(Q_8^r, \{\pm 1\}) \cong V_4^r$ and **every** place $v$ of $\mathbb{Q}$:
1. *(Existence of local square root $\eta_v : D_v \to \mu_4$):* At $v = \infty$, $D_\infty = \langle c \rangle \le [Q_8^r, Q_8^r] \le \ker(\alpha)$, so $\alpha_\infty = \mathbf{1}$; take $\eta_\infty := \mathbf{1}$, $T_\infty := I_n$. At any finite place $v$, write $D_v \cong C_4^{a_v} \times C_2^{b_v}$ (Proposition 1.2(3)) with generators $e_1, \dots, e_{a_v}$ of order $4$ and $f_1, \dots, f_{b_v}$ of order $2$. Because every element of order dividing $2$ in $D_v$ lies in $\{\pm 1\}^r = [Q_8^r, Q_8^r] \le \ker(\alpha)$, we have $\alpha(f_t) = +1$ for all $t$ and $\alpha(e_s^2) = +1$ for all $s$. Defining
   $$\eta_v(e_s) \;:=\; \begin{cases} i & \text{if } \alpha(e_s) = -1, \\ 1 & \text{if } \alpha(e_s) = +1, \end{cases} \qquad \eta_v(f_t) \;:=\; 1$$
   gives a well-defined homomorphism $\eta_v : D_v \to \mu_4$ (inflated to $G_{\mathbb{Q}_v}$) satisfying **$\eta_v^2 = \alpha|_{G_{\mathbb{Q}_v}}$ literally!**
2. *(Simultaneous determinant-$1$ diagonal intertwiner $T_v \in \mathrm{SL}_n(\overline{\mathbb{Q}}_\ell)$):* Decompose $Q_8^r = \bigsqcup_{t \in \mathcal{T}} D_v \cdot t$ into $|\mathcal{T}| = 8^r / |D_v|$ left $D_v$-orbits, and define $T_v \in \mathrm{GL}_n(\overline{\mathbb{Q}}_\ell)$ diagonally on the induced basis by $T_v(e_{d t}) := \eta_v(d)^{-1} e_{d t}$ ($d \in D_v, t \in \mathcal{T}$). Then:
   - for every $g \in G_{\mathbb{Q}_v}$ with image $\bar g \in D_v$, $\rho(g)$ sends $e_{d t}$ into the line $e_{(\bar g d) t}$, so
     $$T_v\, \rho(g)\, T_v^{-1} \;=\; \eta_v(g)^{-1} \rho(g) \qquad (\forall\, g \in G_{\mathbb{Q}_v}),$$
     and replacing $\eta_v$ by $\eta_v^{-1}$ gives $T_v \rho(g) T_v^{-1} = \eta_v(g) \rho(g)$ with $\eta_v^2 = \alpha_v$!
   - on a single $D_v$-orbit, $S := \prod_{d \in D_v} \eta_v(d)^{-1} \in \{\pm 1\}$ (inverse pairs $\{d, d^{-1}\}$ cancel, leaving only order-$2$ elements where $\eta_v(d) \in \{\pm 1\}$). Because $|D_v| \le 4^r$ (Proposition 1.2(3)), the number of orbits $|\mathcal{T}| = 8^r / |D_v|$ is divisible by **$2^r \ge 2$ (always even!)**, forcing
     $$\det(T_v) \;=\; S^{8^r/|D_v|} \;=\; (\pm 1)^{\text{even}} \;=\; +1 \quad\Longrightarrow\quad T_v \in \mathrm{SL}_n(\overline{\mathbb{Q}}_\ell)!$$
   Projecting along $\widehat{\iota} : \mathrm{GL}_n \times \mathbb{G}_m \twoheadrightarrow \widehat{J}_r$ (where $\widehat{\iota}(\eta_v(g)\rho(g), 1) = \widehat{\iota}(\rho(g), \eta_v(g)^2) = \widehat{\iota}(\rho(g), \alpha_v(g))$), the image $\overline{T}_v \in \widehat{H}_r(\overline{\mathbb{Q}}_\ell)$ conjugates $\varphi_H|_{G_{\mathbb{Q}_v}}$ to $(\varphi_H \cdot \alpha)|_{G_{\mathbb{Q}_v}}$ simultaneously on all of $G_{\mathbb{Q}_v}$!
3. *(All-place automorphic isomorphism):* By Proposition 2.1(3) (local automorphic induction + LLC compatibility), $P_v \otimes \eta_v \simeq P_v$ at every finite $v$, so $(P_v \boxtimes \alpha_v) \simeq (P_v \boxtimes \mathbf{1}) \otimes (\eta_v^{-1} \circ \nu_v)$ has the exact same restriction to $J_r(\mathbb{Q}_v)$ at every finite $v$ and at $\infty$. By uniqueness of the $\mathfrak{w}_v$-generic constituent ([Labesse–Schwermer 2019, Prop. 4.2.3 & Lemma 4.3.2]), all $4^r$ globally $\mathfrak{w}$-generic representations $\pi_{H_r}(\alpha)$ ($\alpha \in V_4^r$) are **isomorphic as abstract representations of $H_r(\mathbb{A}_{\mathbb{Q}})$**, giving $\mathcal{A}_{\mathrm{all}}(P) = \mathcal{A}_{\mathrm{str}}(P) = \mathcal{A}_{\mathrm{wk}}(P) = V_4^r$. $\square$

---

## 3. Unconditional Multiplicity Lower Bound $m_{\mathrm{cusp}} \ge 4^r = n^{2/3}$ and the $H^2(Q_8^r, \mathbb{C}^\times)$ Boundary for $r \ge 2$

**Theorem 3.1 (Unconditional Multiplicity Lower Bound $4^r = n^{2/3}$ and Exact Fixed-$[P]$ Multiplicity $4^r$).**
On $H_r = \mathrm{SL}_{8^r}/\mu_{8^r/2}$ over $\mathbb{Q}$:
1. The $4^r$ geometric parameters $\varphi_H \cdot \alpha$ ($\alpha \in V_4^r$) are **pairwise globally nonconjugate** in $\widehat{H}_r(\overline{\mathbb{Q}}_\ell)$ (since $\mathcal{S}_{\mathbb{C}}\circ p = \{\mathbf{1}\}$: global $\widehat{H}_r$-conjugacy forces a global scalar self-twist $\chi \in \operatorname{ST}(\rho) = \operatorname{Hom}(Q_8^r, \{\pm 1\})$ with $\chi^2 = \alpha$, impossible for $\alpha \neq \mathbf{1}$!), yet **locally conjugate at every place $v$ of $\mathbb{Q}$** (Proposition 2.2(2)).
2. By the positive-real-center Fourier orthogonality integral and exact exhaustion formula ([`SLN-QUOTIENT-WEAK-AMBIGUITY.md`, Props. 4.1 & 4.2](./SLN-QUOTIENT-WEAK-AMBIGUITY.md#4-positive-real-center-orthogonality-integral-unconditional-lower-bound-4-and-exact-multiplicity--4), which hold verbatim for $G_r = \mathrm{GL}_{8^r} \times \mathbb{G}_m$, $\nu(m, q) = (\det m) q^{-2}$, $R = \mathbb{G}_m$, $k_q(z) = (z I_n, z^{n/2})$), for any $\alpha_1 \neq \alpha_2 \in V_4^r$ the orbits $[P \boxtimes \alpha_1]$ and $[P \boxtimes \alpha_2]$ under $\widehat{C_{\mathbb{Q}}^1} \circ \nu$ are **distinct** (since $(P \boxtimes \alpha_1) \otimes (\lambda \circ \nu) \simeq P \boxtimes \alpha_2$ forces $\lambda \in \operatorname{ST}(P) = V_4^r$ and $\alpha_2 = \alpha_1 \lambda^{-2} = \alpha_1$). Hence the $4^r$ restriction spaces $\mathcal{R}(P \boxtimes \alpha)$ are **pairwise orthogonal** in $L^2_{\mathrm{cusp}}(H_r(\mathbb{Q})\backslash H_r(\mathbb{A}_{\mathbb{Q}}))$, each containing a unique copy of $\pi_{H_r}(\mathbf{1})$!
3. Therefore, **unconditionally on `gln`**,
   $$m_{\mathrm{cusp}}\bigl(\pi_{H_r}(\mathbf{1})\bigr) \;\ge\; 4^r \;=\; n^{2/3} \qquad \text{in } L^2_{\mathrm{cusp}}\Bigl((\mathrm{SL}_{8^r}/\mu_{8^r/2})(\mathbb{Q})\backslash (\mathrm{SL}_{8^r}/\mu_{8^r/2})(\mathbb{A}_{\mathbb{Q}})\Bigr),$$
   and the contribution of the fixed $\mathrm{GL}_{8^r}$ twist class $[P]$ to $m_{\mathrm{cusp}}(\pi_{H_r}(\mathbf{1}))$ is **exact multiplicity $4^r$**. $\square$

**Remark 3.2 (Exact Total Multiplicity for $r \ge 2$ — The Nonzero Schur Multiplier $H^2(Q_8^r, \mathbb{C}^\times)$).**
By Proposition 4.2 of [`SLN-QUOTIENT-WEAK-AMBIGUITY.md`](./SLN-QUOTIENT-WEAK-AMBIGUITY.md#42-exact-positive-real-center-exhaustion-and-exact-total-multiplicity-m_mathrmcusppi_hmathbf1--4), the **exact total cuspidal multiplicity** equals
$$m_{\mathrm{cusp}}\bigl(\pi_{H_r}(\mathbf{1})\bigr) \;=\; \#\Bigl\{[\Pi'] \in \mathcal{O} \;:\; \forall\, v,\; \pi_{J_r, v} \subset \Pi'_v|_{J_r(\mathbb{Q}_v)}\Bigr\},$$
which equals $4^r$ **iff** every cuspidal $P'$ on $\mathrm{GL}_{8^r}(\mathbb{A}_{\mathbb{Q}})$ locally twist-equivalent to $P$ at every place is globally twist-equivalent to $P$. For $r = 1$, Theorem 4.3 proved this (conditional on weak `gln`) using Sidon weight rigidity and **$H^2(Q_8, \overline{\mathbb{Q}}_\ell^\times) = 0$**. For **$r \ge 2$**, however, the Künneth theorem applied to $H_1(Q_8, \mathbb{Z}) \cong V_4$ and $H_2(Q_8, \mathbb{Z}) = 0$ gives
$$H_2(Q_8^r, \mathbb{Z}) \;\cong\; \bigoplus_{1 \le a < b \le r} H_1(Q_8, \mathbb{Z}) \otimes_{\mathbb{Z}} H_1(Q_8, \mathbb{Z}) \;\cong\; (\mathbb{Z}/2\mathbb{Z})^{4\binom{r}{2}}, \qquad H^2(Q_8^r, \mathbb{C}^\times) \;\cong\; (\mathbb{Z}/2\mathbb{Z})^{4\binom{r}{2}} \;\neq\; 0!$$
Consequently, even after establishing (from superincreasing weights and weak `gln`) that a competing lift $\rho'$ has $\rho' \simeq \operatorname{Ind}_{G_L}^{G_{\mathbb{Q}}}(\eta)$ with $\lambda := \eta / \psi_\ell^{g_0} \in \operatorname{Hom}_{\mathrm{cts}}(G_L, \overline{\mathbb{Q}}_\ell^\times)^{Q_8^r}$, the inflation–restriction transgression sends $\lambda$ into the **nonzero** group $H^2(Q_8^r, \overline{\mathbb{Q}}_\ell^\times)$. Ruling out competing twist classes $[P'] \neq [P]$ for $r \ge 2$ therefore requires genuinely new cohomological control over those transgression classes (such as showing no globally realized $\lambda$ with $\delta(\lambda) \neq 0$ can be everywhere locally twist-equivalent to $\rho$). Thus we state **exact total multiplicity $= 4$** only for $r = 1$ (conditional on weak `gln`), while keeping **unconditional $m_{\mathrm{cusp}}(\pi_{H_r}(\mathbf{1})) \ge 4^r$** and **exact fixed-$[P]$ multiplicity $= 4^r$** for every $r \ge 1$!

---

## 4. Sharpness of the Exponent $2/3$, Failure of Central Products, and Rank-Eight Minimality

Can one achieve **stronger growth** than $n^{2/3}$ (for example, by taking a smaller quotient such as the central product $Q_8^{\circ r}$ of order $2 \cdot 4^r$, or using odd $p$-groups), or **smaller rank** than $n = 8$? The answer to both is **no** in our natural class:

**Proposition 4.1 (Complete Failure of the Central Product $E_r = Q_8^{\circ r}$ for $r \ge 2$).**
Let $E_r := Q_8^{\circ r} = Q_8^r / \{(z_1, \dots, z_r) \in \{\pm 1\}^r : \prod_{m=1}^r z_m = 1\}$ ($|E_r| = 2 \cdot 4^r$, $r \ge 2$). Then every nontrivial character $\alpha \in \operatorname{Hom}(E_r, \{\pm 1\}) \cong V_4^r$ **fails** the weak ambiguity criterion (`SLN-QUOTIENT-WEAK-AMBIGUITY.md`, Theorem 1.3) at $b = 2$ (and fails local conjugacy).

*Proof.* For any $a \neq b \in \{1, \dots, r\}$ and any $u \in \{i, j, k\}$ in coordinate $a$, $v \in \{i, j, k\}$ in coordinate $b$, the element $g_{a, b}(u, v) \in E_r$ with $u$ in slot $a$, $v$ in slot $b$, and $1$ elsewhere satisfies $g_{a, b}(u, v)^2 = (-1)_a (-1)_b = 1 \in E_r$, so **$g_{a, b}(u, v)$ has order $2$**! On any order-$2$ element $g \in E_r$, $m_g \mid 2$, so $m_g / \gcd(m_g, 2) = 1$, forcing $\alpha(g) = +1$ for every $\alpha \in \mathcal{A}_{\mathrm{wk}}$! As $a, b, u, v$ vary, the images of $g_{a, b}(u, v)$ in $E_r/Z(E_r) \cong V_4^r$ span ALL of $V_4^r$: indeed, fixing $v = i$ in slot $b$, the products $g_{a, b}(i, i) \cdot g_{a, b}(j, i) \equiv (k)_a$ and $g_{a, b}(i, i) \cdot g_{a, b}(k, i) \equiv (j)_a$ recover every single generator of $V_4^r$! Thus $\mathcal{A}_{\mathrm{wk}}(E_r) = \{\mathbf{1}\}$! (Verified explicitly for $E_2$ of order $32$ in §5: its $19$ involutions kill all $15$ nontrivial characters.) $\square$

**Theorem 4.2 (Chevalley–Warning Sharpness of the Exponent $2/3$ Among Class-$2$ $2$-Groups).**
1. *(Exact $2/3$ upper bound for $p = 2$):* Let $G$ be **any** finite $2$-group of nilpotency class $2$ with $G^{\mathrm{ab}} = G/[G, G] \cong \mathbb{F}_2^m$ and $[G, G] \cong \mathbb{F}_2^k$ (so $|G| = 2^{m + k}$ and $|\operatorname{Hom}(G, \{\pm 1\})| = 2^m$). Suppose every character $\alpha \in \operatorname{Hom}(G, \{\pm 1\})$ vanishes on all involutions of $G$ (which is **necessary** for all $2^m$ characters to pass the weak criterion at $b = 2$ or admit local order-$4$ square roots). Equivalently, $\Omega_1(G) \subseteq [G, G]$. Then
   $$m \;\le\; 2k, \qquad\text{whence}\qquad |\operatorname{Hom}(G, \{\pm 1\})| \;=\; 2^m \;\le\; |G|^{2/3} \;=\; n^{2/3}!$$
   Equality holds for $G = Q_8^r$ ($m = 2r, k = r$) for every $r \ge 1$.
2. *(Strictly weaker $\le 1/2$ bound for odd primes $p$):* Let $p$ be an **odd prime** and $G$ a finite $p$-group of nilpotency class $2$ with $G^{\mathrm{ab}} \cong \mathbb{F}_p^m$, $[G, G] \cong \mathbb{F}_p^k$, and $\Omega_1(G) \subseteq [G, G]$ (necessary for all $p^m$ characters of order $p$ to pass at $b = p$). Then
   $$m \;\le\; k, \qquad\text{whence}\qquad |\operatorname{Hom}(G, \mu_p)| \;=\; p^m \;\le\; |G|^{1/2} \;=\; n^{1/2}.$$
   In fact, for the smallest non-abelian metacyclic $p$-group of exponent $p^2$, $M_{p^3} = \langle a, b : a^{p^2} = b^p = 1, bab^{-1} = a^{1+p} \rangle$ (order $p^3$, $H = \mathrm{SL}_{p^3}/\mu_{p^2}$), the order-$p$ element $b \notin [M_{p^3}, M_{p^3}]$ cuts $\mathcal{A}_{\mathrm{wk}}$ down to order $p = (p^3)^{1/3}$ ($|\mathcal{A}_{\mathrm{wk}}| = 3$ at rank $27$ for $p = 3$).
3. *(Minimality of rank $8$):* Among all $14$ isomorphism classes of finite groups $G$ of order $1 \le n \le 8$ and all divisors $d \mid n$, **only $n = 8, G = Q_8, d = 4$** yields strict inclusion $\mathcal{S}_{\mathbb{C}}\circ p \subsetneq \mathcal{A}_{\mathrm{wk}}(P)$ for regular monomial induction!

*Proof.*
1. Because $G$ has nilpotency class $2$ and $[G, G] \le Z(G)$ has exponent $2$, for any $x, y \in G$ and $z \in [G, G]$ we have $(xz)^2 = x^2$ and $(xy)^2 = x^2 y^2 [y, x]$. Thus squaring descends to a well-defined map $Q : V := G/[G, G] \cong \mathbb{F}_2^m \to [G, G] \cong \mathbb{F}_2^k$, $Q(\bar x) := x^2$, with $Q(0) = 0$ and bilinear polarization $Q(\bar x + \bar y) - Q(\bar x) - Q(\bar y) = [y, x]$. Writing $Q = (Q_1, \dots, Q_k)$ in $\mathbb{F}_2$-coordinates, each $Q_j \in \mathbb{F}_2[X_1, \dots, X_m]$ has **degree $\le 2$** and zero constant term. The hypothesis $\Omega_1(G) \subseteq [G, G]$ means $0$ is the **unique** common zero of $Q_1 = \dots = Q_k = 0$ in $\mathbb{F}_2^m$. By the **Chevalley–Warning theorem** ([Chevalley 1935]; [Warning 1935]), if $m > \sum_{j=1}^k \deg(Q_j) = 2k$, the number of common zeros in $\mathbb{F}_2^m$ is even, forcing a nonzero common zero — contradiction! Therefore $m \le 2k$, so $|G| = 2^{m+k} \ge 2^{3m/2}$ and $2^m \le |G|^{2/3}$.
2. For odd $p$, any class-$2$ $p$-group with $[G, G]$ of exponent $p$ satisfies $(xy)^p = x^p y^p [y, x]^{\binom{p}{2}} = x^p y^p$ (since $p \mid \binom{p}{2}$), so $g \mapsto g^p$ descends to a **linear** map $\mathbb{F}_p^m \to \mathbb{F}_p^k$. Injectivity ($\Omega_1(G) \subseteq [G, G]$) immediately forces $m \le k$, hence $p^m \le p^{(m+k)/2} = |G|^{1/2}$.
3. For $b = 1$, $p(q) = q$ gives $\mathcal{S}_{\mathbb{C}}\circ p = \mathcal{S}_{\mathbb{C}} = \mathcal{A}_{\mathrm{wk}}$; for any abelian $G$ (all $C_n$, $V_4$, $C_4 \times C_2$, $C_2^3$), elementary divisor decomposition shows every $\alpha \in \operatorname{Hom}(G, \mathbb{C}^\times)$ satisfying $\alpha(g) \in \mu_{r_g/\gcd(r_g, b)}$ on every element $g \in G$ equals $\chi^b$ for some $\chi \in \operatorname{Hom}(G, \mathbb{C}^\times)$ (verified exhaustively across all $14$ groups of order $\le 8$ in §5!). For the remaining two non-abelian groups of order $\le 8$ other than $Q_8$: in $S_3$ ($n = 6$), transpositions have order $2$ and generate $S_3^{\mathrm{ab}} \cong C_2$ (killing $\mathcal{A}_{\mathrm{wk}}$ at $b = 2$, while $\chi \mapsto \chi^3 = \chi$ on $C_2$ at $b = 3$); in $D_4$ ($n = 8$), reflections have order $2$ and generate $D_4^{\mathrm{ab}} \cong V_4$ (killing $\mathcal{A}_{\mathrm{wk}}$ at $b = 2, 4$). Thus only $G = Q_8$ ($n = 8, d = 4$) survives! $\square$

---

## 5. Reproducible 100% Exact-Arithmetic Verification Script

Zero floating-point or complex-float arithmetic anywhere. Verifies all 6 exact suites:
1. Explicit Witt CM $Q_8$-identities ($\sigma_i(-u^{(m)}) = u_{m, i}^2(-u^{(m)})$, $\sigma_i(u_{m, i}) u_{m, i} = -1$, total positivity, and all local Hilbert symbols $+1$) for $(17, 89)$, $(41, 73)$, and $(13, 17)$;
2. Full $Q_8^2$ ($n = 64$) group multiplication, regular permutation signs $+1$ on all $64$ elements, and all $16$ characters $\alpha \in V_4^2$ vanishing on all $3$ involutions;
3. Exhaustive simultaneous $\mathrm{SL}_{64}(\mathbb{F}_{17})$ intertwiner check across **all $16$ characters $\alpha \in V_4^2$** and **all $15$ subgroups $D_v \le C_4 \times C_4$** ($\eta_v^2 = \alpha|_{D_v}$, $\det(T_v) = 1 \pmod{17}$, and $T_v (D\Pi(g)) T_v^{-1} = \eta_v(g)^{-1} (D\Pi(g))$);
4. Complete failure of the central product $E_2 = Q_8 \circ Q_8$ (order $32$: $19$ involutions kill all $15$ nontrivial characters);
5. Exhaustive rank-$\le 8$ minimality check across all $14$ isomorphism classes of groups of order $1 \le n \le 8$ and all divisors $d \mid n$;
6. Exact odd-$p$ comparison on $M_{27}$ ($n = 27, b = 3$): $|\mathcal{A}_{\mathrm{wk}}| = 3 = 27^{1/3}$ vs. $Q_8^r$'s $n^{2/3}$.

```python
from fractions import Fraction
from itertools import product
from math import gcd

# === 1. Explicit Witt CM Q_8 identities for r=2 pairs (17, 89) & (41, 73), plus (13, 17) ===
class Biquad:
    def __init__(self, d1, d2, coeffs):
        self.d1, self.d2, self.c = d1, d2, tuple(Fraction(x) for x in coeffs)
    def __eq__(self, o): return self.c == o.c
    def __neg__(self): return Biquad(self.d1, self.d2, [-x for x in self.c])
    def __mul__(self, o):
        a0, a1, a2, a3 = self.c; b0, b1, b2, b3 = o.c; d1, d2 = self.d1, self.d2
        return Biquad(d1, d2, [
            a0*b0 + d1*a1*b1 + d2*a2*b2 + d1*d2*a3*b3,
            a0*b1 + a1*b0 + d2*a2*b3 + d2*a3*b2,
            a0*b2 + d1*a1*b3 + a2*b0 + d1*a3*b1,
            a0*b3 + a1*b2 + a2*b1 + a3*b0,
        ])
    def sig(self, s1, s2):
        a0, a1, a2, a3 = self.c
        return Biquad(self.d1, self.d2, [a0, s1*a1, s2*a2, s1*s2*a3])

def verify_witt_cm(p, q, x, y, a, b, t):
    assert p % 4 == 1 and q % 8 == 1
    assert pow(q, (p - 1) // 2, p) == 1 and pow(p, (q - 1) // 2, q) == 1
    assert p == x*x + y*y and q*a*a - p*b*b == t*t and p > x*x and q*a*a > p*b*b
    B = lambda c: Biquad(p, q, c)
    neg_u = -(B([p, x, 0, 0]) * B([q*a, 0, 0, b]))
    u1 = B([p, -x, 0, 0]) * B([q*a, 0, 0, -b]) * B([0, 0, 0, Fraction(1, y*t*p*q)])
    u2 = B([q*a, 0, 0, -b]) * B([0, 0, Fraction(1, t*q), 0])
    u3 = B([p, -x, 0, 0]) * B([0, Fraction(1, y*p), 0, 0])
    one = B([1, 0, 0, 0])
    for s1, s2, ui in [(-1, 1, u1), (1, -1, u2), (-1, -1, u3)]:
        assert neg_u.sig(s1, s2) == ui * ui * neg_u
        assert ui.sig(s1, s2) * ui == -one

verify_witt_cm(17, 89, 1, 4, 3, 1, 28)   # p_1=17=1^2+4^2, q_1=89, 89*9 - 17*1 = 28^2
verify_witt_cm(41, 73, 5, 4, 3, 4, 1)    # p_2=41=5^2+4^2, q_2=73, 73*9 - 41*16 = 1^2
verify_witt_cm(13, 17, 3, 2, 1, 1, 2)    # r=1 base pair (13, 17)
assert len({17, 89, 41, 73}) == 4 and all(p % 8 == 1 for p in (17, 89, 41, 73))

# === 2. Full Q_8^2 (n = 64) exact group, regular signs == +1, 16 characters ===
QM = {("1","1"):(1,"1"), ("1","i"):(1,"i"), ("1","j"):(1,"j"), ("1","k"):(1,"k"),
      ("i","1"):(1,"i"), ("i","i"):(-1,"1"), ("i","j"):(1,"k"), ("i","k"):(-1,"j"),
      ("j","1"):(1,"j"), ("j","i"):(-1,"k"), ("j","j"):(-1,"1"), ("j","k"):(1,"i"),
      ("k","1"):(1,"k"), ("k","i"):(1,"j"), ("k","j"):(-1,"i"), ("k","k"):(-1,"1")}
Q8 = [(1,"1"), (-1,"1"), (1,"i"), (-1,"i"), (1,"j"), (-1,"j"), (1,"k"), (-1,"k")]
q_idx = {q: i for i, q in enumerate(Q8)}
def qmul(i, j):
    a, b = Q8[i], Q8[j]
    s, u = QM[(a[1], b[1])]
    return q_idx[(a[0]*b[0]*s, u)]
def q_ab(i): return {"1":(0,0), "i":(1,0), "j":(0,1), "k":(1,1)}[Q8[i][1]]

Q8_2 = list(product(range(8), repeat=2))
assert len(Q8_2) == 64
def mul2(x, y): return (qmul(x[0], y[0]), qmul(x[1], y[1]))
def ord2(x):
    cur, k = x, 1
    while cur != (0, 0): cur = mul2(cur, x); k += 1
    return k
def ab2(x): return q_ab(x[0]) + q_ab(x[1])

ord_counts = {1: 0, 2: 0, 4: 0}
for g in Q8_2:
    r = ord2(g); ord_counts[r] += 1
    assert ((-1) ** (r - 1)) ** (64 // r) == 1  # regular perm sign == +1 on ALL 64 elements!
assert ord_counts == {1: 1, 2: 3, 4: 60}

# === 3. Exhaustive SL_64(F_17) simultaneous intertwiners across ALL 16 chars & ALL 15 subgroups D <= C_4 x C_4 ===
D_max = [(a, b) for a in (0, 2, 1, 3) for b in (0, 2, 1, 3)]
subgroups = set()
for g1 in D_max:
    for g2 in D_max:
        H = {(0, 0), g1, g2}
        changed = True
        while changed:
            changed = False
            add = {mul2(x, y) for x in H for y in H}
            if not add.issubset(H): H |= add; changed = True
        subgroups.add(frozenset(H))
assert len(subgroups) == 15

p17, i17 = 17, 4
exp_map = {0: 0, 2: 1, 1: 2, 3: 3}
for v_vec in product((0, 1), repeat=4):
    alpha = {x: (-1) ** (sum(v_vec[k] * ab2(x)[k] for k in range(4)) % 2) for x in Q8_2}
    assert all(alpha[x] == 1 for x in Q8_2 if ord2(x) <= 2)
    eta_max = {(a, b): pow(i17, (v_vec[0]*exp_map[a] + v_vec[2]*exp_map[b]) % 4, p17) for a, b in D_max}
    for D in subgroups:
        for x in D:
            assert (eta_max[x] * eta_max[x]) % p17 == (alpha[x] % p17)
            for y in D:
                assert (eta_max[x] * eta_max[y]) % p17 == eta_max[mul2(x, y)]
        rem = set(Q8_2); T_diag = {}
        while rem:
            t = min(rem)
            for d in D:
                elem = mul2(d, t); T_diag[elem] = pow(eta_max[d], -1, p17); rem.remove(elem)
        det_T = 1
        for val in T_diag.values(): det_T = (det_T * val) % p17
        assert det_T == 1  # AUTOMATIC det(T_v) == +1 in SL_64(F_17)!
        for g in D:
            inv_eta = pow(eta_max[g], -1, p17)
            for h in Q8_2:
                assert (T_diag[mul2(g, h)] * pow(T_diag[h], -1, p17)) % p17 == inv_eta

# === 4. Complete failure of central product E_2 = Q_8 o Q_8 (order 32) ===
def e2_canon(x): return min(x, (qmul(x[0], 1), qmul(x[1], 1)))
E2 = sorted({e2_canon(x) for x in Q8_2})
assert len(E2) == 32
def e2_ord(x):
    cur, k = x, 1
    while cur != (0, 0): cur = e2_canon(mul2(cur, x)); k += 1
    return k
ord2_E2 = [x for x in E2 if e2_ord(x) == 2]
assert len(ord2_E2) == 19
passing_E2 = [v for v in product((0, 1), repeat=4)
              if all(((-1) ** (sum(v[k]*ab2(x)[k] for k in range(4)) % 2)) == 1 for x in ord2_E2)]
assert passing_E2 == [(0, 0, 0, 0)]  # ALL 15 nontrivial characters fail!

# === 5. Exhaustive small-rank minimality check across ALL 14 groups of order 1 <= n <= 8 ===
# Represent a group G by its multiplication table on 0..n-1 (0 = id) and abelianization homs to Z/eZ.
def check_group_strict(name, table):
    n = len(table)
    # Compute commutator subgroup [G, G]
    inv_g = [next(y for y in range(n) if table[x][y] == 0) for x in range(n)]
    gens = {table[table[x][y]][table[inv_g[x]][inv_g[y]]] for x in range(n) for y in range(n)}
    comm = {0} | gens
    changed = True
    while changed:
        changed = False
        add = {table[x][y] for x in comm for y in comm}
        if not add.issubset(comm): comm |= add; changed = True
    # Element orders r_g (for regular monomial induction, m_g = r_g on generic regular torus component, wait:
    # strictly speaking r_g | m_g, and on pure permutation matrix m_g = r_g; check UPPER bound m_g = r_g vs r_g * k?
    # Note: for regular torus, det(T - D*Pi(g)) = prod_{cycles of len r_g} (T^{r_g} - c_cyc), and as D varies over ALL
    # diagonal matrices the elementary symmetric polynomials of {c_cyc} are algebraically independent, so c_{j*r_g} != 0
    # for all j=1..n/r_g! Hence m_g == r_g EXACTLY on the full diagonal torus!)
    ords = []
    for g in range(n):
        cur, k = g, 1
        while cur != 0: cur = table[cur][g]; k += 1
        ords.append(k)
    # Find ALL homomorphisms G -> Z/nZ (additive mod n representing mu_n!)
    # A hom f: G -> Z/nZ kills comm and satisfies f(x*y) = (f(x)+f(y)) mod n.
    # Build cosets of comm:
    rem, cosets, cid = set(range(n)), [], {}
    while rem:
        rep = min(rem)
        c = frozenset(table[rep][z] for z in comm)
        for x in c: cid[x] = len(cosets); rem.remove(x)
        cosets.append(c)
    m_ab = len(cosets)
    ab_table = [[cid[table[min(cosets[i])][min(cosets[j])]] for j in range(m_ab)] for i in range(m_ab)]
    # Enumerate all homs ab_G -> Z/m_ab Z with incremental pruning (runs in milliseconds!)
    homs = []
    def bt(pos, vals):
        if pos == m_ab:
            if all((vals[i] + vals[j]) % m_ab == vals[ab_table[i][j]] for i in range(m_ab) for j in range(m_ab)):
                homs.append(tuple((vals[cid[g]] * (n // m_ab)) % n for g in range(n)))
            return
        for v in range(m_ab):
            if pos == 0 and v != 0: continue
            vals[pos] = v
            ok = True
            for i in range(pos + 1):
                p = ab_table[i][pos]
                if p <= pos and (vals[i] + v) % m_ab != vals[p]:
                    ok = False; break
                for j in range(pos):
                    if ab_table[i][j] == pos and (vals[i] + vals[j]) % m_ab != v:
                        ok = False; break
                if not ok: break
            if ok: bt(pos + 1, vals)
    bt(0, [0] * m_ab)
    assert len(homs) == m_ab
    strict_ds = []
    for d in range(1, n + 1):
        if n % d != 0: continue
        b = n // d
        # S_C o p = {b * chi mod n : chi in homs}
        sc_p = {tuple((b * h[g]) % n for g in range(n)) for h in homs}
        # A_wk = {alpha in homs : alpha(g) has order dividing ords[g] // gcd(ords[g], b) for all g}
        awk = set()
        for h in homs:
            ok = True
            for g in range(n):
                allowed = ords[g] // gcd(ords[g], b)
                if (h[g] * allowed) % n != 0:
                    ok = False; break
            if ok: awk.add(h)
        assert sc_p.issubset(awk)
        if len(awk) > len(sc_p):
            strict_ds.append((d, len(sc_p), len(awk)))
    return strict_ds

def cyclic_tbl(n): return [[(i + j) % n for j in range(n)] for i in range(n)]
def prod_tbl(t1, t2):
    n1, n2 = len(t1), len(t2)
    return [[t1[i // n2][j // n2] * n2 + t2[i % n2][j % n2] for j in range(n1*n2)] for i in range(n1*n2)]
def dih_tbl(k):  # D_k of order 2k: (r, s) -> r + s*k, (r1, s1)*(r2, s2) = ((r1 + (-1)^s1 r2) % k, s1 ^ s2)
    n = 2 * k
    return [[((i % k) + (1 if i < k else -1) * (j % k)) % k + ((i // k) ^ (j // k)) * k for j in range(n)] for i in range(n)]
q8_tbl = [[qmul(i, j) for j in range(8)] for i in range(8)]

groups_le8 = [
    ("C1", cyclic_tbl(1)), ("C2", cyclic_tbl(2)), ("C3", cyclic_tbl(3)),
    ("C4", cyclic_tbl(4)), ("V4", prod_tbl(cyclic_tbl(2), cyclic_tbl(2))),
    ("C5", cyclic_tbl(5)), ("C6", cyclic_tbl(6)), ("S3", dih_tbl(3)),
    ("C7", cyclic_tbl(7)), ("C8", cyclic_tbl(8)),
    ("C4xC2", prod_tbl(cyclic_tbl(4), cyclic_tbl(2))),
    ("C2^3", prod_tbl(cyclic_tbl(2), prod_tbl(cyclic_tbl(2), cyclic_tbl(2)))),
    ("D4", dih_tbl(4)), ("Q8", q8_tbl),
]
assert len(groups_le8) == 14
strict_found = [(name, res) for name, tbl in groups_le8 if (res := check_group_strict(name, tbl))]
assert strict_found == [("Q8", [(4, 1, 4)])]  # ONLY Q_8 (n=8, d=4) has strict inclusion among ALL 14 groups of order <= 8!

# === 6. Odd-p comparison: M_27 (order 27, b = 3 -> H = SL_27 / mu_9) gives |A_wk| = 3 = 27^(1/3) ===
# M_27 = <(a, b) : a^9 = b^3 = 1, b a b^{-1} = a^4>, elements (i, j) for i in 0..8, j in 0..2:
# (i1, j1) * (i2, j2) = ((i1 + 4^{j1} * i2) % 9, (j1 + j2) % 3)
m27_tbl = [[(((i // 3) + pow(4, i % 3, 9) * (j // 3)) % 9) * 3 + ((i % 3 + j % 3) % 3)
            for j in range(27)] for i in range(27)]
assert check_group_strict("M27", m27_tbl) == [(9, 1, 3)]

print("ALL 6 EXACT Q_8^r SUITES (WITT r=2, Q_8^2 SIGNS, 16x15 SL_64 INTERTWINERS, E_2 FAILURE, 14-GROUP MINIMALITY, M_27 ODD-p) PASSED.")
```

---

## 6. Primary Sources

- **[Arthur–Clozel 1989]** J. Arthur and L. Clozel, *Simple Algebras, Base Change, and the Advanced Theory of the Trace Formula*, Annals of Mathematics Studies **120**, Princeton University Press (1989), Ch. 3, Thm. 6.2 & Prop. 6.5.
- **[Chevalley 1935]** C. Chevalley, *Démonstration d'une hypothèse de M. Artin*, Abh. Math. Sem. Univ. Hamburg **11** (1935), 73–75.
- **[Harris–Taylor 2001]** M. Harris and R. Taylor, *The Geometry and Cohomology of Some Simple Shimura Varieties*, Annals of Mathematics Studies **151**, Princeton University Press (2001), Ch. VII.
- **[Henniart 1993]** G. Henniart, *Caractérisation de la correspondance de Langlands locale par les facteurs $\varepsilon$ de paires*, Invent. Math. **113** (1993), 339–350.
- **[Henniart 2000]** G. Henniart, *Une preuve simple des conjectures de Langlands pour $\mathrm{GL}(n)$ sur un corps $p$-adique*, Invent. Math. **139** (2000), 439–455.
- **[Henniart 2012]** G. Henniart, *Induction automorphe globale pour les corps de nombres*, Bull. Soc. Math. France **140** (2012), no. 1, 1–17.
- **[Henniart–Herb 1995]** G. Henniart and R. Herb, *Automorphic induction for $\mathrm{GL}(n)$ (over local non-archimedean fields)*, Duke Math. J. **78** (1995), no. 1, 131–192.
- **[Labesse–Schwermer 2019]** J.-P. Labesse and J. Schwermer, *Central morphisms and cuspidal automorphic representations*, J. Number Theory **205** (2019), 170–193 ([arXiv:1812.03033](https://arxiv.org/pdf/1812.03033)).
- **[Warning 1935]** E. Warning, *Bemerkung zur vorstehenden Arbeit von Herrn Chevalley*, Abh. Math. Sem. Univ. Hamburg **11** (1935), 76–83.
- **[Witt 1936]** E. Witt, *Konstruktion von galoisschen Körpern der Charakteristik $p$ zu vorgegebener Gruppe der Ordnung $p^f$*, J. Reine Angew. Math. **174** (1936), 237–245.
