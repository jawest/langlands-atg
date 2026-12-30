# Exact Unbounded All-Place Cuspidal Multiplicity $4^r = n^{2/3}$ on $\mathrm{SL}_{8^r}/\mu_{8^r/2}$ Over $\mathbb{Q}$ via Quaternion Powers $Q_8^r$

> **Role in `jawest/langlands-atg`:** Standalone companion theorem to [`SLN-QUOTIENT-WEAK-AMBIGUITY.md`](./SLN-QUOTIENT-WEAK-AMBIGUITY.md) (built on `review/neon-general-reductive-central-isogeny` at `cc409f9`). For every integer $r \ge 1$, constructs a deliberately engineered family of $r$ **linearly disjoint, everywhere locally cyclic CM $Q_8$-extensions** $L^{(1)}, \dots, L^{(r)}$ of $\mathbb{Q}$ whose compositum $L = L^{(1)} \cdots L^{(r)}$ has Galois group $Q_8^r$, **abelian exponent-$4$ decomposition groups** at every finite place of $\mathbb{Q}$, and **cross-factor ramified decomposition groups** detecting every bit of the Schur multiplier $H^2(Q_8^r, \mathbb{C}^\times) \cong \mathbb{F}_2^{4\binom{r}{2}}$.
>
> Monomial induction of an everywhere-unramified algebraic CM Hecke character $\psi$ of $L$ with **balanced base-$5$ weights** $\pm 2 \cdot 5^k$ ($k = 0, \dots, 4 \cdot 8^{r-1} - 1$) produces, on $H_r := \mathrm{SL}_{8^r}/\mu_{8^r/2}$ over $\mathbb{Q}$ itself (with **no auxiliary base change**):
> 1. *(Unconditional on `gln`):* **$4^r$ globally nonconjugate, everywhere-locally-conjugate** geometric $\widehat{H}_r$-parameters and **$4^r$ pairwise orthogonal embedded copies** of **one abstract globally $\mathfrak{w}$-generic cuspidal representation** $\pi_{H_r}(\mathbf{1})$ in $L^2_{\mathrm{cusp}}(H_r(\mathbb{Q})\backslash H_r(\mathbb{A}_{\mathbb{Q}}))$, proving **unconditionally**
>    $$m_{\mathrm{cusp}}\bigl(\pi_{H_r}(\mathbf{1})\bigr) \;\ge\; 4^r \;=\; n^{2/3} \qquad (n = 8^r)$$
>    with **exact fixed-$[P]$ multiplicity $4^r$**;
> 2. *(Conditional on strong `gln` for $L$-algebraic cuspidal representations of $\mathrm{GL}_{8^r}/\mathbb{Q}$):* **exact total cuspidal multiplicity**
>    $$m_{\mathrm{cusp}}\bigl(\pi_{H_r}(\mathbf{1})\bigr) \;=\; 4^r \;=\; n^{2/3} \qquad \text{in } L^2_{\mathrm{cusp}}\Bigl((\mathrm{SL}_{8^r}/\mu_{8^r/2})(\mathbb{Q})\backslash (\mathrm{SL}_{8^r}/\mu_{8^r/2})(\mathbb{A}_{\mathbb{Q}})\Bigr),$$
>    proved via balanced base-$5$ Sidon weight-difference rigidity on $Q_8^r$, local vanishing of the Schur-multiplier transgression at every finite prime $v \neq \ell$ (with $\ell$ odd and split completely in $L$), and alternating-commutator detection of all $4\binom{r}{2}$ bits of $H^2(Q_8^r, \overline{\mathbb{Q}}_\ell^\times)$ on the prescribed abelian decomposition groups $D_p$!
>
> We also prove by **Chevalley–Warning over $\mathbb{F}_2$** that $2/3$ is the **exact sharp optimal exponent** among all nilpotency-class-$2$ $2$-groups avoiding involutions outside $[G, G]$ (a pure finite-group bound requiring no assumption on $m_g \le \operatorname{ord}(g)$), and carefully state the non-cancellation hypothesis needed for $m_g = \operatorname{ord}(g)$ on monomial cosets in central-product failure and small-rank minimality (§4).
>
> **Scope and honesty boundary:** Theorem 1(A) (all $4^r$ globally distinct, everywhere-locally-conjugate parameters, unconditional cuspidal automorphic realization $P = \operatorname{AI}_{L/\mathbb{Q}}(\psi)$, unconditional lower bound $m_{\mathrm{cusp}}(\pi_{H_r}(\mathbf{1})) \ge 4^r$, and exact fixed-$[P]$ multiplicity $4^r$) is **completely unconditional on `gln`**, using only Dirichlet's theorem, Legendre's theorem / Witt's criterion, iterated quadratic automorphic induction ([Arthur–Clozel 1989]; [Henniart 2012]), local automorphic induction ([Henniart–Herb 1995]), local Langlands compatibility ([Harris–Taylor 2001]; [Henniart 2000]; [Henniart 1993]), and positive-real-center ambient restriction ([Labesse–Schwermer 2019]). Theorem 1(B) (the matching upper bound $m_{\mathrm{cusp}}(\pi_{H_r}(\mathbf{1})) \le 4^r$ over arbitrary competing $\mathrm{GL}_{8^r}$ twist classes) is conditional on **strong `gln`** (`Matches`, `form_unique`, and finite-place Weil–Deligne compatibility at $v \neq \ell$; for $r = 1$, weak `gln` already suffices because $H^2(Q_8, \mathbb{C}^\times) = 0$). No Lean verification of the arithmetic steps is claimed.

---

## Executive Summary & Main Theorems

Let $r \ge 1$, $n := 8^r$, $d := n/2 = 4 \cdot 8^{r-1}$, $b := n/d = 2$, and $H_r := \mathrm{SL}_n / \mu_d$ over $\mathbb{Q}$. As in [`SLN-QUOTIENT-WEAK-AMBIGUITY.md`, §1](./SLN-QUOTIENT-WEAK-AMBIGUITY.md#1-exact-weak-ambiguity-criterion-for-h--mathrmsl_n--mu_d-d-mid-n), the fiber-product ambient group is $G_r := \mathrm{GL}_n \times \mathbb{G}_m$, with $J_r = \ker(\nu : (m, q) \mapsto (\det m) q^{-2})$, $R = \ker(q : J_r \twoheadrightarrow H_r)$ embedded via $k_q(z) = (z I_n, z^d)$, $Q = \mathbb{G}_m$, $p(q) = q^2$, $\widehat{H}_r = \mathrm{SL}_n/\mu_2$, and $Z(\widehat{H}_r) = \mu_d$.

**Theorem 1 (Unconditional $m_{\mathrm{cusp}} \ge 4^r = n^{2/3}$ & Exact Total Multiplicity $m_{\mathrm{cusp}} = 4^r$ Conditional on Strong `gln`, §§1–3).**
For every integer $r \ge 1$, there exists a CM Galois $Q_8^r$-extension $L = L^{(1)} \cdots L^{(r)}$ of $\mathbb{Q}$ (explicitly given for $r = 1$ by $K^{(1)} = \mathbb{Q}(\sqrt{13}, \sqrt{17})$ and for $r = 2$ by the $8$-prime radicands $A_1 = 17 \cdot 353$, $B_1 = 1721 \cdot 3001$, $A_2 = 41 \cdot 2593$, $B_2 = 409 \cdot 11273$) with $\mu(L) = \{\pm 1\}$, abelian exponent-$4$ decomposition groups $D_v(L/\mathbb{Q})$ at every finite place $v$, and $4\binom{r}{2}$ cross-factor detector primes $p_{i,a;j,b}$ whose decomposition images $D_p(K/\mathbb{Q})$ span $\langle e_{i, a}, e_{j, b} \rangle \subset V_4^r$. Inducing an everywhere-unramified powered CM Hecke character $\psi = \psi_0^N$ of $L$ with balanced base-$5$ weights $\pm 2 N \cdot 5^k$ ($0 \le k < n/2$) produces $\rho := \operatorname{Ind}_{G_L}^{G_{\mathbb{Q}}}(\psi_\ell) : G_{\mathbb{Q}} \to \mathrm{SL}_n(\overline{\mathbb{Q}}_\ell)$ and its unconditional iterated quadratic automorphic induction $P := \operatorname{AI}_{L/\mathbb{Q}}(\psi)$ on $\mathrm{GL}_n(\mathbb{A}_{\mathbb{Q}})$ ($\omega_P = \mathbf{1}$) such that:
- **(A) Unconditional lower bound & all-place collision (§§1–2):**
  1. $\varphi_H := \widehat{\iota}(\rho, \mathbf{1}) : G_{\mathbb{Q}} \to \widehat{H}_r(\overline{\mathbb{Q}}_\ell)$ is an irreducible geometric parameter with $\pi_0(G_{\bar\rho}) = Q_8^r$. As $\alpha$ varies over $V_4^r = \operatorname{Hom}(Q_8^r, \{\pm 1\})$, the $4^r$ twists $\varphi_H \cdot \alpha$ are **pairwise globally nonconjugate** in $\widehat{H}_r(\overline{\mathbb{Q}}_\ell)$ yet **locally conjugate at every place $v$ of $\mathbb{Q}$** (via explicit simultaneous diagonal intertwiners $T_v \in \mathrm{SL}_n(\overline{\mathbb{Q}}_\ell)$ at every finite $v$ including $\ell$, and $T_\infty = I_n$).
  2. Within $[P]$, $\mathcal{S}_{\mathbb{C}}\circ p = \{\mathbf{1}\} \subsetneq \mathcal{A}_{\mathrm{all}}(P) = \mathcal{A}_{\mathrm{str}}(P) = \mathcal{A}_{\mathrm{wk}}(P) = V_4^r$ ($|V_4^r| = 4^r$). All $4^r$ globally $\mathfrak{w}$-generic constituents $\pi_{H_r}(\alpha)$ are **isomorphic as abstract representations** of $H_r(\mathbb{A}_{\mathbb{Q}})$, while their $4^r$ restriction spaces $\mathcal{R}(P \boxtimes \alpha)$ are **pairwise orthogonal** in $L^2_{\mathrm{cusp}}(H_r(\mathbb{Q})\backslash H_r(\mathbb{A}_{\mathbb{Q}}))$, proving **unconditionally**
     $$m_{\mathrm{cusp}}\bigl(\pi_{H_r}(\mathbf{1})\bigr) \;\ge\; 4^r \;=\; n^{2/3} \qquad (\text{exact fixed-}[P]\text{ multiplicity } 4^r).$$
- **(B) Exact total cuspidal multiplicity conditional on strong `gln` (§3):**
  Assume strong `gln` (`Matches`, `form_unique`, and finite-place Weil–Deligne compatibility at $v \neq \ell$ for an odd prime $\ell$ splitting completely in $L/\mathbb{Q}$) for $L$-algebraic cuspidal representations of $\mathrm{GL}_n/\mathbb{Q}$. Then every competing cuspidal ambient lift $P'$ of $\pi_{J_r}$ is globally twist-equivalent to $P$, whence exact positive-real-center exhaustion ([`SLN-QUOTIENT-WEAK-AMBIGUITY.md`, Proposition 4.2](./SLN-QUOTIENT-WEAK-AMBIGUITY.md#42-exact-positive-real-center-exhaustion-and-exact-total-multiplicity-m_mathrmcusppi_hmathbf1--4)) gives
  $$m_{\mathrm{cusp}}\bigl(\pi_{H_r}(\mathbf{1})\bigr) \;=\; 4^r \;=\; n^{2/3} \qquad \text{in } L^2_{\mathrm{cusp}}\Bigl((\mathrm{SL}_{8^r}/\mu_{8^r/2})(\mathbb{Q})\backslash (\mathrm{SL}_{8^r}/\mu_{8^r/2})(\mathbb{A}_{\mathbb{Q}})\Bigr)!$$

**Theorem 2 (Chevalley–Warning Sharpness & Corrected Monomial-Coset Scope, §4).**
1. *(Pure finite-group Chevalley–Warning optimality — independent of $m_g \le \operatorname{ord}(g)$):* For **any** finite nilpotency-class-$2$ $2$-group $G$ with $G^{\mathrm{ab}} \cong \mathbb{F}_2^m$, $[G, G] \cong \mathbb{F}_2^k$, and $\Omega_1(G) \subseteq [G, G]$ (the exact condition for every $\alpha \in \operatorname{Hom}(G, \{\pm 1\})$ to vanish on all involutions and admit local order-$4$ square roots on cyclic subgroups), Chevalley–Warning over $\mathbb{F}_2$ forces $m \le 2k$, hence $|\operatorname{Hom}(G, \{\pm 1\})| = 2^m \le |G|^{2/3} = n^{2/3}$ (equality at $Q_8^r$). For odd primes $p$, regularity of class-$2$ $p$-groups forces $m \le k$ and $|\operatorname{Hom}(G, \mu_p)| \le |G|^{1/2} = n^{1/2}$.
2. *(Monomial-coset caveat, central products, and rank-$8$ minimality):* For a general monomial coset $\widetilde{C}_g = H_0^\circ \cdot M_0$, cycle structure alone yields **$\operatorname{ord}(g) \mid m_g$** ($m_g \ge \operatorname{ord}(g)$), **not** $m_g \le \operatorname{ord}(g)$ without an extra non-cancellation control on the cycle-product characters of $H_0^\circ$ (such as full diagonal torus $H_0^\circ = \mathbb{G}_m^n$, or pairwise distinct cycle-weight sums via Dedekind's lemma). On the central product $E_r = Q_8^{\circ r}$ ($r \ge 2$), the local-square-root mechanism already fails unconditionally on every nontrivial $\alpha \in \operatorname{Hom}(E_r, \{\pm 1\})$ (because involutions outside $Z(E_r)$ generate $V_4^r$), while weak-criterion failure on $E_r$ and the $14$-group rank-$\le 8$ minimality classification hold under the explicit non-cancellation hypothesis $m_g = \operatorname{ord}(g)$ (which holds for balanced base-$5$ weights on all involutions $g \neq c$ by Dedekind's lemma!).

---

## 1. Cross-Factor Detector Family of Linearly Disjoint Locally-Cyclic CM $Q_8^r$-Extensions Over $\mathbb{Q}$

For $r = 1$, take $K^{(1)} = \mathbb{Q}(\sqrt{13}, \sqrt{17})$ and $L^{(1)} = K^{(1)}(\sqrt{-u_2})$ as in [`SLN-QUOTIENT-WEAK-AMBIGUITY.md`, §2.1](./SLN-QUOTIENT-WEAK-AMBIGUITY.md#21-the-two-explicit-cm-q_8-fields-l_1-l_2-over-mathbbq-sign-flip-construction--frattini-locality) (where $H^2(Q_8, \mathbb{C}^\times) = 0$ already). Assume now **$r \ge 2$**.

### 1.1 Squarefree Radicands $A_i, B_i$ with Prescribed Symmetric Legendre Matrix

For each factor $i \in \{1, \dots, r\}$ and each abelianization coordinate $a \in \{1, 2\}$, we construct a squarefree radicand $R_{i, a}$ ($A_i := R_{i, 1}$, $B_i := R_{i, 2}$) as a product of $2(r - 1)$ distinct primes $\equiv 1 \pmod 8$, pairwise coprime across all $2r$ radicands:

- For each ordered $4$-tuple $(i, a; j, b)$ with $1 \le i < j \le r$ and $a, b \in \{1, 2\}$ (there are $4\binom{r}{2}$ such tuples), allocate a fresh pair of distinct primes $\bigl(p_{i, a; j, b},\; q_{i, a; j, b}\bigr)$, putting
  $$p_{i, a; j, b} \;\mid\; R_{i, a} \qquad\text{and}\qquad q_{i, a; j, b} \;\mid\; R_{j, b}.$$
  Let $\mathcal{P}$ be the set of all $8\binom{r}{2} = 4r(r - 1)$ primes thus allocated, and require:
  1. Every $\ell \in \mathcal{P}$ satisfies $\ell \equiv 1 \pmod 8$;
  2. For every pair of distinct primes $\ell_1, \ell_2 \in \mathcal{P}$,
     $$\left(\frac{\ell_1}{\ell_2}\right) \;=\; \left(\frac{\ell_2}{\ell_1}\right) \;=\; \begin{cases} -1 & \text{if } \{\ell_1, \ell_2\} = \{p_{i, a; j, b},\; q_{i, a; j, b}\} \text{ for some } i < j,\; a, b \in \{1, 2\}, \\ +1 & \text{otherwise.} \end{cases}$$

**Proposition 1.1 (Dirichlet Realizability, Within-Factor Witt Vanishing, CM $Q_8$-Lifts, and Cross-Factor Decomposition Images).**
1. *(Sequential Dirichlet realization):* Ordering $\mathcal{P} = \{\ell_1, \dots, \ell_M\}$ ($M = 4r(r - 1)$), suppose $\ell_1, \dots, \ell_{t-1} \equiv 1 \pmod 8$ have been chosen realizing the upper-left $(t-1) \times (t-1)$ Legendre submatrix. Prescribing $\ell_t \equiv 1 \pmod 8$ and $\ell_t \bmod \ell_s$ ($1 \le s < t$) to be a quadratic residue (for $+1$) or non-residue (for $-1$) defines a coprime residue class modulo $8 \prod_{s=1}^{t-1} \ell_s$ by the Chinese Remainder Theorem; Dirichlet's theorem supplies infinitely many primes $\ell_t$ in this class, and since $\ell_s \equiv \ell_t \equiv 1 \pmod 4$, quadratic reciprocity ensures $\left(\frac{\ell_s}{\ell_t}\right) = \left(\frac{\ell_t}{\ell_s}\right)$.
2. *(Everywhere locally cyclic $K^{(i)}$ and vanishing Witt obstruction):* Set $K^{(i)} := \mathbb{Q}(\sqrt{A_i}, \sqrt{B_i})$ ($i = 1, \dots, r$). Then:
   - At $v = \infty$: $A_i, B_i > 0$, so $K^{(i)}$ is totally real ($D_\infty(K^{(i)}/\mathbb{Q}) = \{1\}$).
   - At $v = 2$: every prime factor is $\equiv 1 \pmod 8$, so $A_i \equiv B_i \equiv 1 \pmod 8 \implies A_i, B_i \in (\mathbb{Q}_2^\times)^2$ ($D_2(K^{(i)}/\mathbb{Q}) = \{1\}$).
   - At any prime $p \mid A_i$: every prime $q \mid B_i$ lies in the **same factor $i$** as $p$, so $\{p, q\}$ is never a cross-factor pair; hence $\left(\frac{q}{p}\right) = +1$ for all $q \mid B_i$, giving $\left(\frac{B_i}{p}\right) = +1$, $B_i \in (\mathbb{Q}_p^\times)^2$, and $D_p(K^{(i)}/\mathbb{Q}) \cong C_2$. Symmetrically, at every $q \mid B_i$, $\left(\frac{A_i}{q}\right) = +1$ and $D_q(K^{(i)}/\mathbb{Q}) \cong C_2$.
   - At any other odd prime $v \nmid 2 A_i B_i$: $K^{(i)}/\mathbb{Q}$ is unramified, so $D_v(K^{(i)}/\mathbb{Q}) \le C_2$.
   Consequently **$D_v(K^{(i)}/\mathbb{Q}) \le C_2$ at every place $v$ of $\mathbb{Q}$**, and Witt's $Q_8$-embedding obstruction ([Witt 1936]) vanishes identically at every place $v$ of $\mathbb{Q}$:
   $$(A_i, B_i)_v \, (A_i, -1)_v \, (B_i, -1)_v \;=\; (+1)(+1)(+1) \;=\; +1 \qquad (\forall\, v).$$
3. *(Constructive CM $Q_8$-extension $L^{(i)}/\mathbb{Q}$):* Because every prime factor of $A_i$ is $\equiv 1 \pmod 4$, Brahmagupta–Fibonacci writes $A_i = X_i^2 + Y_i^2$ ($X_i, Y_i \in \mathbb{Z}_{>0}$). Moreover $(B_i, -A_i)_v = +1$ at every place $v$ of $\mathbb{Q}$ (indefinite at $\infty$, $B_i \equiv 1 \pmod 8$ at $2$, $(B_i/p) = +1$ at $p \mid A_i$, $(-A_i/q) = (+1)(+1) = +1$ at $q \mid B_i$, unramified elsewhere), so **Legendre's theorem** yields positive integers $a_i, b_i, t_i \in \mathbb{Z}_{>0}$ solving $B_i a_i^2 - A_i b_i^2 = t_i^2$ (nonzero since $A_i, B_i, A_i B_i$ are squarefree $> 1$). Setting
   $$u^{(i)} \;:=\; \bigl(A_i + X_i\sqrt{A_i}\bigr)\bigl(B_i a_i + b_i\sqrt{A_i B_i}\bigr) \;\in\; K^{(i)}, \qquad L^{(i)} \;:=\; K^{(i)}\bigl(\sqrt{-u^{(i)}}\bigr)$$
   gives a totally positive $u^{(i)}$ ($A_i > X_i^2$, $B_i a_i^2 > A_i b_i^2$) and literal identities $\sigma_s(-u^{(i)}) = u_{i, s}^2(-u^{(i)})$, $\sigma_s(u_{i, s})u_{i, s} = -1$ ($s = 1, 2, 3$), where $u_{i, 3} = \frac{A_i - X_i\sqrt{A_i}}{Y_i\sqrt{A_i}}$, $u_{i, 2} = \frac{B_i a_i - b_i\sqrt{A_i B_i}}{t_i\sqrt{B_i}}$, and $u_{i, 1} = u_{i, 3} u_{i, 2}$. Thus **$L^{(i)}/\mathbb{Q}$ is a CM Galois $Q_8$-extension** with complex conjugation $c_i = -1 \in Z(Q_8)$, and by the Frattini property ($\Phi(Q_8) = \langle c_i \rangle = \operatorname{Gal}(L^{(i)}/K^{(i)})$), **$D_v(L^{(i)}/\mathbb{Q}) \subsetneq Q_8$ is cyclic (order $1, 2,$ or $4$) at EVERY place $v$ of $\mathbb{Q}$** (including any secondary primes ramifying in $L^{(i)}/K^{(i)}$!). *(Equivalently, any Witt solution $K^{(i)}(\sqrt{\beta_i})$ has constant real sign across all $4$ real embeddings of $K^{(i)}$, so replacing $\beta_i$ by $-\beta_i$ if $\beta_i > 0$ always produces a CM $Q_8$-extension!)*
4. *(Linear disjointness via Frattini, $\mu(L) = \{\pm 1\}$, and abelian exponent-$4$ decomposition groups):* Put $K := K^{(1)} \cdots K^{(r)}$ and $L := L^{(1)} \cdots L^{(r)}$. Because the $2r$ squarefree radicands $R_{i, a} > 1$ are pairwise coprime, $\operatorname{Gal}(K/\mathbb{Q}) \xrightarrow{\sim} V_4^r$ with standard basis $\{e_{i, a}\}$ ($e_{i, a}$ flips $\sqrt{R_{i, a}}$ and fixes all other $\sqrt{R_{k, c}}$). The embedding $G := \operatorname{Gal}(L/\mathbb{Q}) \hookrightarrow Q_8^r$ surjects onto $Q_8^r/\Phi(Q_8^r) = V_4^r$ ($\Phi(Q_8^r) = (Q_8^r)^2[Q_8^r, Q_8^r] = \{\pm 1\}^r$), forcing **$G = Q_8^r$ literally!** Hence $L$ is CM with complex conjugation $c = (-1, \dots, -1) \in Z(Q_8^r)$, **$\mu(L) = \{\pm 1\}$** (every abelian subextension $\mathbb{Q}(\zeta)/\mathbb{Q}$ lies inside the totally real field $L^{[Q_8^r, Q_8^r]} = K$), and at **every** finite place $v$ of $\mathbb{Q}$,
   $$D_v \;:=\; D_v(L/\mathbb{Q}) \;\hookrightarrow\; \prod_{i=1}^r D_v\bigl(L^{(i)}/\mathbb{Q}\bigr) \;\le\; Q_8^r$$
   is **abelian of exponent dividing $4$** ($D_v \cong C_4^{a_v} \times C_2^{b_v}$, $|D_v| \le 4^r$, and $\Omega_1(D_v) \le \{\pm 1\}^r = [Q_8^r, Q_8^r]$).
5. *(Exact cross-factor decomposition image at every detector prime $p = p_{i_0, a_0; j_0, b_0}$):* At $p := p_{i_0, a_0; j_0, b_0} \in \mathcal{P}$:
   - $v_p(R_{i_0, a_0}) = 1$, so $p$ **ramifies** in $\mathbb{Q}(\sqrt{R_{i_0, a_0}})$;
   - $p \nmid R_{j_0, b_0}$, and $\left(\frac{R_{j_0, b_0}}{p}\right) = \left(\frac{q_{i_0, a_0; j_0, b_0}}{p}\right) \cdot \prod_{\ell \mid R_{j_0, b_0},\, \ell \neq q_{i_0, a_0; j_0, b_0}} (+1) = -1$, so $p$ is **inert** in $\mathbb{Q}(\sqrt{R_{j_0, b_0}})$;
   - for every $(k, c) \notin \{(i_0, a_0), (j_0, b_0)\}$, $p \nmid R_{k, c}$ and every prime factor $\ell \mid R_{k, c}$ has $\left(\frac{\ell}{p}\right) = +1$, so $p$ **splits completely** in $\mathbb{Q}(\sqrt{R_{k, c}})$.
   Therefore, inside $V_4^r = \operatorname{Gal}(K/\mathbb{Q})$, the inertia group is $I_p(K/\mathbb{Q}) = \langle e_{i_0, a_0} \rangle$ and Frobenius modulo inertia acts as $e_{j_0, b_0}$ modulo $\langle e_{i_0, a_0} \rangle$, giving **exact equality**
   $$\pi\bigl(D_p(L/\mathbb{Q})\bigr) \;=\; D_p(K/\mathbb{Q}) \;=\; \operatorname{span}_{\mathbb{F}_2}\bigl(e_{i_0, a_0},\; e_{j_0, b_0}\bigr) \;\subset\; V_4^r! \qquad \square$$

**Concrete $r = 2$ realization (verified in §5):**
Sequential Dirichlet selection produces the $8$ primes $\equiv 1 \pmod 8$:
$$(p_{11, 21}, q_{11, 21}) = (17, 41), \quad (p_{11, 22}, q_{11, 22}) = (353, 409), \quad (p_{12, 21}, q_{12, 21}) = (1721, 2593), \quad (p_{12, 22}, q_{12, 22}) = (3001, 11273),$$
yielding the four squarefree radicands
$$A_1 = 17 \cdot 353 = 6001, \quad B_1 = 1721 \cdot 3001 = 5164721, \quad A_2 = 41 \cdot 2593 = 106313, \quad B_2 = 409 \cdot 11273 = 4610657,$$
with detector primes $p \in \{17, 353, 1721, 3001\}$ whose decomposition images in $V_4^2$ equal $\langle e_{1, 1}, e_{2, 1} \rangle$, $\langle e_{1, 1}, e_{2, 2} \rangle$, $\langle e_{1, 2}, e_{2, 1} \rangle$, and $\langle e_{1, 2}, e_{2, 2} \rangle$ respectively!

---

## 2. Balanced Base-$5$ Monomial Induction, Simultaneous Local Intertwiners, and Unconditional $m_{\mathrm{cusp}} \ge 4^r$

Fix a CM type $\Phi = \{\tau_0, \tau_1, \dots, \tau_{M-1}\}$ of $L$ ($M := n/2 = 4 \cdot 8^{r-1}$) and assign the **balanced base-$5$ even antisymmetric infinity weights**
$$w_k \;:=\; 2 \cdot 5^k \qquad (k = 0, 1, \dots, M - 1), \qquad \psi_\infty(z) \;:=\; \prod_{k=0}^{M-1} \left(\frac{\tau_k(z)}{\overline{\tau_k(z)}}\right)^{w_k}.$$
Because $L$ is CM with $\mu(L) = \{\pm 1\}$ (Proposition 1.1(4)) and every $w_k$ is even, Kronecker's theorem gives $\psi_\infty(\mathcal{O}_L^\times) = \{+1\}$, extending to an **everywhere-unramified** unitary algebraic Hecke character $\psi_0 : C_L \to S^1$. Choose an **odd prime $\ell$ splitting completely in $L/\mathbb{Q}$** (by Chebotarev; note $\ell \notin \mathcal{P}$ automatically since every $p \in \mathcal{P}$ ramifies in $K \subset L$). Put $\rho_0 := \operatorname{Ind}_{G_L}^{G_{\mathbb{Q}}}(\psi_{0, \ell})$ and $N := \operatorname{lcm}(2, N_1, N_2, N_3)$ ($N_1 := |H_0/H_0^\circ|$, $N_2 := \operatorname{ord}(\psi_0|_{C_{\mathbb{Q}}})$, $N_3 := \operatorname{ord}(\psi_0 \cdot \psi_0^c)$), and set
$$\psi \;:=\; \psi_0^N \quad (\text{still everywhere unramified!}), \qquad \rho \;:=\; \operatorname{Ind}_{G_L}^{G_{\mathbb{Q}}}(\psi_\ell) \;:\; G_{\mathbb{Q}} \;\longrightarrow\; \mathrm{GL}_n(\overline{\mathbb{Q}}_\ell).$$

**Proposition 2.1 (Determinant-$1$ Parameter, Unconditional $3r$-Step Automorphic Induction, Simultaneous $\mathrm{SL}_n$-Intertwiners, and Unconditional Lower Bound $m_{\mathrm{cusp}} \ge 4^r$).**
1. *(Actual $\widehat{H}_r$-parameter & exact weak group $V_4^r$):* The $n = 8^r$ Hodge–Tate weights $\{\pm 2 N \cdot 5^k\}$ are pairwise distinct, so $\rho$ is absolutely irreducible, $G_\rho^\circ = H_0^\circ$ is a connected diagonal torus with $n$ distinct coordinate characters, $\pi_0(G_{\bar\rho}) = Q_8^r$, $K_{\mathrm{comp}} = L$, and $\psi^c = \psi^{-1}$. Every $g \in Q_8^r$ has order $r_g \in \{1, 2, 4\}$ with $8^r/r_g \ge 2 \cdot 8^{r-1}$ always even, so $\varepsilon_{\mathrm{reg}}(Q_8^r) \equiv +1$ and $\det(\rho) = \mathbf{1}$. Hence $\varphi_H := \widehat{\iota}(\rho, \mathbf{1}) : G_{\mathbb{Q}} \to \widehat{H}_r(\overline{\mathbb{Q}}_\ell)$ is an actual geometric parameter. On every order-$4$ element $g \in Q_8^r$, every matrix $M = D \cdot \Pi(g) \in \widetilde{C}_g$ satisfies $\det(T I_n - M) \in \mathbb{C}[T^4]$, so $4 \mid m_g$ and $2 \mid (m_g/\gcd(m_g, 2))$; since $(Q_8^r)^{\mathrm{ab}} = V_4^r$ has exponent $2$, [`SLN-QUOTIENT-WEAK-AMBIGUITY.md`, Theorem 1.3](./SLN-QUOTIENT-WEAK-AMBIGUITY.md#1-exact-weak-ambiguity-criterion-for-h--mathrmsl_n--mu_d-d-mid-n) gives $\mathcal{A}_{\mathrm{wk}}(P) = V_4^r$ ($|V_4^r| = 4^r$) and $\mathcal{S}_{\mathbb{C}}\circ p = \{\mathbf{1}\}$.
2. *(Unconditional cuspidal automorphic induction & all-place LLC compatibility):* Refining $1 \triangleleft \langle c_i \rangle \triangleleft \langle i_i \rangle \triangleleft Q_8$ factor-by-factor yields a $3r$-step quadratic subnormal tower $\mathbb{Q} = F_0 \subset \dots \subset F_{3r} = L$. Iterated quadratic automorphic induction ([Arthur–Clozel 1989, Ch. 3, Thm. 6.2 & Prop. 6.5]; [Henniart 2012, *Bull. Soc. Math. France* 140, 1–17]) produces a cuspidal representation $P := \operatorname{AI}_{L/\mathbb{Q}}(\psi)$ of $\mathrm{GL}_n(\mathbb{A}_{\mathbb{Q}})$ with $\omega_P = \mathbf{1}$ (at every step $E/E_0$ with $\operatorname{Gal}(E/E_0) = \langle \sigma \rangle$, $\tau^\sigma \not\simeq \tau$ already at infinity because the $n$ weights $\{\pm 2N \cdot 5^k\}$ and their $n/2$ absolute values are pairwise distinct, handling both $\sigma(w) \neq w$ and complex conjugation $\sigma(w) = w$!). By [Henniart 2012], [Henniart–Herb 1995], [Harris–Taylor 2001, Ch. VII], [Henniart 2000], [Henniart 1993], and [Arthur–Clozel 1989, Ch. 3, §6], $P_v$ matches $\operatorname{Ind}_{W_{L, w}}^{W_{\mathbb{Q}_v}}(\psi_w)$ at **every** place $v$ of $\mathbb{Q}$ (with $N_v = 0$).
3. *(Simultaneous determinant-$1$ local intertwiners everywhere):* At $v = \infty$, $D_\infty = \langle c \rangle \le [Q_8^r, Q_8^r] \le \ker(\alpha)$, so $T_\infty = I_n$. At every finite place $v$, $D_v \cong C_4^{a_v} \times C_2^{b_v}$ (Proposition 1.1(4)) has $\Omega_1(D_v) \le [Q_8^r, Q_8^r] \le \ker(\alpha)$, so assigning $\eta_v(e_s) := i$ if $\alpha(e_s) = -1$ (else $1$) on $C_4$-generators and $\eta_v(f_t) := 1$ on $C_2$-generators yields $\eta_v : D_v \to \mu_4$ with $\eta_v^2 = \alpha|_{D_v}$ literally! Defining $T_v(e_{d t}) := \eta_v(d)^{-1} e_{d t}$ across the $|\mathcal{T}| = 8^r/|D_v|$ left $D_v$-cosets gives $T_v \rho(g) T_v^{-1} = \eta_v(g)^{-1} \rho(g)$ (replace $\eta_v$ by $\eta_v^{-1}$ for $\eta_v(g)\rho(g)$) simultaneously on all of $G_{\mathbb{Q}_v}$, with $\det(T_v) = (\pm 1)^{8^r/|D_v|} = +1$ (since $|D_v| \le 4^r \implies 2^r \mid (8^r/|D_v|)$ is always even!). Hence $T_v \in \mathrm{SL}_n(\overline{\mathbb{Q}}_\ell)$ conjugates $\varphi_H|_{G_{\mathbb{Q}_v}}$ to $(\varphi_H \cdot \alpha)|_{G_{\mathbb{Q}_v}}$ at **every** place $v$ (including $\ell$ and $\infty$), and all $4^r$ globally $\mathfrak{w}$-generic representations $\pi_{H_r}(\alpha)$ are isomorphic as abstract representations of $H_r(\mathbb{A}_{\mathbb{Q}})$.
4. *(Unconditional multiplicity lower bound $4^r = n^{2/3}$ & exact fixed-$[P]$ multiplicity):* By [`SLN-QUOTIENT-WEAK-AMBIGUITY.md`, Propositions 4.1 & 4.2](./SLN-QUOTIENT-WEAK-AMBIGUITY.md#4-positive-real-center-orthogonality-integral-unconditional-lower-bound-4-and-exact-multiplicity--4), the $4^r$ restriction spaces $\mathcal{R}(P \boxtimes \alpha)$ ($\alpha \in V_4^r$) lie in distinct $\widehat{C_{\mathbb{Q}}^1} \circ \nu$-orbits and are pairwise orthogonal in $L^2_{\mathrm{cusp}}(H_r(\mathbb{Q})\backslash H_r(\mathbb{A}_{\mathbb{Q}}))$, proving **unconditionally** $m_{\mathrm{cusp}}(\pi_{H_r}(\mathbf{1})) \ge 4^r = n^{2/3}$ with exact fixed-$[P]$ multiplicity $4^r$. $\square$

---

## 3. Exact Total Cuspidal Multiplicity $m_{\mathrm{cusp}}(\pi_{H_r}(\mathbf{1})) = 4^r$ Conditional on Strong `gln`

We now prove the matching upper bound $m_{\mathrm{cusp}}(\pi_{H_r}(\mathbf{1})) \le 4^r$ for all $r \ge 1$! By Proposition 4.2 of [`SLN-QUOTIENT-WEAK-AMBIGUITY.md`](./SLN-QUOTIENT-WEAK-AMBIGUITY.md#42-exact-positive-real-center-exhaustion-and-exact-total-multiplicity-m_mathrmcusppi_hmathbf1--4), every copy of $\pi_{H_r}(\mathbf{1})$ in $L^2_{\mathrm{cusp}}(H_r(\mathbb{Q})\backslash H_r(\mathbb{A}_{\mathbb{Q}}))$ comes uniquely from a $\widehat{C_{\mathbb{Q}}^1} \circ \nu$-orbit $[\Pi'] = [P' \boxtimes \Omega'] \in \mathcal{O}$ in $\mathcal{H}_{G_r}$ satisfying $\pi_{J_r, v} \subset \Pi'_v|_{J_r(\mathbb{Q}_v)}$ for every place $v$ of $\mathbb{Q}$. It therefore suffices to prove that every such $P'$ satisfies $P' \simeq P \otimes \chi_{\mathbb{C}}$ globally.

### 3.1 Balanced Base-$5$ Sidon Weight-Difference Rigidity on $Q_8^r$

**Lemma 3.1 (Balanced Base-$5$ Uniqueness & Rigidity on $Q_8^r$).**
Let $v(\psi) \in \mathbb{Z}^{Q_8^r}$ be the Hodge–Tate weight vector of $\psi_\ell$ with entries $\{\pm 2 N \cdot 5^k : 0 \le k < M\}$ ($M = 4 \cdot 8^{r-1}$) satisfying $c \cdot v(\psi) = -v(\psi)$, and let $D_\psi$ be the multiset of $n(n-1)$ nonzero difference vectors $\{d(g, h) := g \cdot v(\psi) - h \cdot v(\psi) : g \neq h \in Q_8^r\}$. Then:
1. *(Unique equality classes up to central involution):* For $g \neq h$ and $g' \neq h'$ in $Q_8^r$,
   $$d(g, h) \;=\; d(g', h') \quad\Longleftrightarrow\quad (g', h') \in \bigl\{(g, h),\; (h c, g c)\bigr\}.$$
   Hence $D_\psi$ consists of exactly $n$ singletons $\{(g, g c)\}$ and $\frac{n(n-2)}{2}$ pairs $\{(g, h), (h c, g c)\}$.
2. *(Global shift rigidity):* If $v(\eta) \in \mathbb{Z}^{Q_8^r}$ satisfies $D_\eta = D_\psi$ as multisets, then there exist $g_0 \in Q_8^r$ and $C \in \mathbb{Z}$ such that
   $$v(\eta) \;=\; g_0 \cdot v(\psi) + C \cdot \mathbf{1}.$$

*Proof.* Divide by $2 N$ throughout so $v(\psi)$ bijects $Q_8^r \xrightarrow{\sim} \{\pm 5^k : 0 \le k < M\}$ with $v(\psi)_{x c} = -v(\psi)_x$.
1. For any $A, B, A', B' \in \{\pm 5^k : 0 \le k < M\}$ with $A \neq B$ and $A' \neq B'$, suppose $A - B = A' - B'$. Write $A - B = \epsilon_1 5^{k_1} + (-\epsilon_2) 5^{k_2}$ ($\epsilon_i \in \{\pm 1\}$): if $k_1 = k_2$, then $\epsilon_1 = -\epsilon_2$ gives a single balanced base-$5$ digit $\pm 2$ at $k_1$; if $k_1 \neq k_2$, it has two nonzero digits $\epsilon_1$ at $k_1$ and $-\epsilon_2$ at $k_2$, all in $\{-2, -1, 0, 1, 2\}$. Because balanced base-$5$ representation is **unique** (any difference of two balanced base-$5$ integers has digits in $\{-4, \dots, 4\}$, hence is nonzero mod $5$ at its lowest differing place!), $\{A', -B'\} = \{A, -B\}$, i.e., $(A', B') \in \{(A, B), (-B, -A)\}$. Applying this at any coordinate $y \in Q_8^r$ to $d(g, h)_y = v(\psi)_{g^{-1} y} - v(\psi)_{h^{-1} y}$ gives either $(g^{-1} y, h^{-1} y) = ((g')^{-1} y, (h')^{-1} y)$ (so $(g', h') = (g, h)$) or $(g^{-1} y, h^{-1} y) = ((h')^{-1} y c, (g')^{-1} y c) = ((h' c)^{-1} y, (g' c)^{-1} y)$ (so $(g', h') = (h c, g c)$, since $c$ is central!).
2. Since $c \cdot v(\psi) = -v(\psi)$, every vector $d \in D_\psi = D_\eta$ satisfies $c \cdot d = -d$. Thus $(1 + c)(g - 1) v(\eta) = 0$ for all $g \in Q_8^r$, so transitivity of $Q_8^r$ forces $v(\eta) + c \cdot v(\eta) = 2 C \cdot \mathbf{1}$ for some $C \in \mathbb{Z}$. Let $w_{\max} := 5^{M-1}$. Every entry magnitude of $D_\psi$ lies in $\bigl[0, \frac{6}{5} w_{\max}\bigr] \cup \{2 w_{\max}\}$ (since $5^{M-1} + 5^{M-2} = \frac{6}{5} w_{\max}$), with $2 w_{\max}$ attained **only** at the $n$ singleton vectors $d(g_0, g_0 c) = 2(g_0 \cdot v(\psi))$. Because $D_\eta = D_\psi$ is $Q_8^r$-invariant, there exist $u_0 \in Q_8^r \setminus \{1\}$ and $g_0 \in Q_8^r$ with
   $$v(\eta) - u_0 \cdot v(\eta) \;=\; 2(g_0 \cdot v(\psi)).$$
   - *If $\operatorname{ord}(u_0) = 4$:* Then $u_0^2 \neq 1$, so $v(\eta) - u_0^2 \cdot v(\eta) = (1 + u_0)\bigl(v(\eta) - u_0 \cdot v(\eta)\bigr) = 2(1 + u_0)(g_0 \cdot v(\psi)) \in D_\eta = D_\psi$. At the coordinate $x_0$ where $(g_0 \cdot v(\psi))_{x_0} = w_{\max}$, we have $u_0^{-1} x_0 \notin \{x_0, x_0 c\}$ (since $u_0 \notin \{1, c\}$), so $(g_0 \cdot v(\psi))_{u_0^{-1} x_0} = \pm w$ with $0 < w \le \frac{1}{5} w_{\max}$. Hence the $x_0$-entry of $2(1 + u_0)(g_0 \cdot v(\psi))$ has magnitude
     $$2(w_{\max} \pm w) \;\in\; \left[\frac{8}{5} w_{\max},\; \frac{12}{5} w_{\max}\right] \;\setminus\; \{2 w_{\max}\},$$
     strictly disjoint from $\bigl[0, \frac{6}{5} w_{\max}\bigr] \cup \{2 w_{\max}\}$ — contradiction!
   - *If $\operatorname{ord}(u_0) = 2$ with $u_0 \neq c$:* Multiplying by $(1 + u_0)$ gives $2(1 + u_0)(g_0 \cdot v(\psi)) = (1 - u_0^2) v(\eta) = 0$, so $u_0 \cdot (g_0 \cdot v(\psi)) = -(g_0 \cdot v(\psi)) = c \cdot (g_0 \cdot v(\psi))$. Hence the nontrivial element $u_0 c \neq 1$ fixes $g_0 \cdot v(\psi)$, contradicting pairwise distinctness of the $n$ coordinates of $g_0 \cdot v(\psi)$!
   Therefore $u_0 = c$, so $v(\eta) - c \cdot v(\eta) = 2(g_0 \cdot v(\psi))$. Adding $v(\eta) + c \cdot v(\eta) = 2 C \cdot \mathbf{1}$ gives $v(\eta) = g_0 \cdot v(\psi) + C \cdot \mathbf{1}$! $\square$

### 3.2 Alternating Commutator Pairing on $H^2(Q_8^r, \overline{\mathbb{Q}}_\ell^\times)$ and Local Vanishing at $v \neq \ell$

**Lemma 3.2 (Explicit Basis & Commutator Detection of $H^2(Q_8^r, \overline{\mathbb{Q}}_\ell^\times)$).**
Let $\ell$ be an odd prime, and for each $1 \le i < j \le r$ and $a, b \in \{1, 2\}$, let $\chi_{i, a}, \chi_{j, b} \in \operatorname{Hom}(Q_8^r, \mathbb{F}_2)$ be the abelianization coordinate projections onto $e_{i, a}^\vee, e_{j, b}^\vee$, and define the $2$-cocycle $c_{i, a; j, b}(g, h) := (-1)^{\chi_{i, a}(g)\chi_{j, b}(h)} \in Z^2(Q_8^r, \{\pm 1\})$. Then:
1. The $4\binom{r}{2}$ classes $\{[c_{i, a; j, b}] : 1 \le i < j \le r,\; a, b \in \{1, 2\}\}$ form an **$\mathbb{F}_2$-basis** of $H^2(Q_8^r, \overline{\mathbb{Q}}_\ell^\times) \cong \mathbb{F}_2^{4\binom{r}{2}}$.
2. For any class $[c] = \prod_{i<j, a, b} [c_{i, a; j, b}]^{\varepsilon_{i, a; j, b}} \in H^2(Q_8^r, \overline{\mathbb{Q}}_\ell^\times)$ ($\varepsilon_{i, a; j, b} \in \mathbb{F}_2$) and ANY abelian subgroup $D \le Q_8^r$ whose projection $\pi(D) \subset V_4^r$ contains $e_{i_0, a_0}$ and $e_{j_0, b_0}$ ($i_0 < j_0$), picking any lifts $x, y \in D$ with $\pi(x) = e_{i_0, a_0}$ and $\pi(y) = e_{j_0, b_0}$ (automatically commuting since $D$ is abelian!), the coboundary-invariant alternating commutator pairing $\langle x, y \rangle_c := c(x, y)/c(y, x)$ satisfies
   $$\langle x, y \rangle_c \;=\; (-1)^{\varepsilon_{i_0, a_0; j_0, b_0}}.$$
   In particular, $\operatorname{res}_D^{Q_8^r}([c]) = 0 \in H^2(D, \overline{\mathbb{Q}}_\ell^\times) \implies \varepsilon_{i_0, a_0; j_0, b_0} = 0$!

*Proof.* Since $\ell$ is odd, $\overline{\mathbb{Q}}_\ell^\times$ is divisible with $2$-primary torsion $\mu_{2^\infty}$, so the $2$-torsion group $H^2(Q_8^r, \overline{\mathbb{Q}}_\ell^\times) \cong H^2(Q_8^r, \mathbb{Q}/\mathbb{Z}) \cong \operatorname{Hom}(H_2(Q_8^r, \mathbb{Z}), \overline{\mathbb{Q}}_\ell^\times)$ has order $2^{4\binom{r}{2}}$ by the Künneth theorem applied to $H_1(Q_8, \mathbb{Z}) \cong V_4$ and $H_2(Q_8, \mathbb{Z}) = H^3(Q_8, \mathbb{Z}) = 0$ (proved via $Q_8 \backslash S^3$ in [`SLN-QUOTIENT-WEAK-AMBIGUITY.md`, §4.2](./SLN-QUOTIENT-WEAK-AMBIGUITY.md#42-exact-positive-real-center-exhaustion-and-exact-total-multiplicity-m_mathrmcusppi_hmathbf1--4)). For any commuting pair $(x, y)$ with $\pi(x) = e_{i_0, a_0}$ and $\pi(y) = e_{j_0, b_0}$, we have $\chi_{i, a}(x)\chi_{j, b}(y) - \chi_{i, a}(y)\chi_{j, b}(x) = \delta_{(i, a; j, b),\, (i_0, a_0; j_0, b_0)} \pmod 2$, giving $\langle x, y \rangle_c = (-1)^{\varepsilon_{i_0, a_0; j_0, b_0}}$! Evaluating on single-factor commuting lifts proves $\mathbb{F}_2$-linear independence of the $4\binom{r}{2}$ classes $[c_{i, a; j, b}]$, hence they form a basis by order count! Finally, if $\operatorname{res}_D^{Q_8^r}([c]) = 0$, then $c|_{D \times D}$ is a coboundary on the abelian group $D$, so $\langle x, y \rangle_c = 1$ and $\varepsilon_{i_0, a_0; j_0, b_0} = 0$. $\square$

### 3.3 Proof of Exact Total Cuspidal Multiplicity $m_{\mathrm{cusp}}(\pi_{H_r}(\mathbf{1})) = 4^r$

**Theorem 3.3 (Exact Total Cuspidal Multiplicity $m_{\mathrm{cusp}}(\pi_{H_r}(\mathbf{1})) = 4^r = n^{2/3}$ Conditional on Strong `gln`).**
Assume strong `gln` (`Matches`, `form_unique`, and finite-place Weil–Deligne compatibility at every $v \neq \ell$, where $\ell$ is the chosen odd prime splitting completely in $L/\mathbb{Q}$) for $L$-algebraic cuspidal representations of $\mathrm{GL}_{8^r}/\mathbb{Q}$. Then on $H_r = \mathrm{SL}_{8^r}/\mu_{8^r/2}$ over $\mathbb{Q}$,
$$m_{\mathrm{cusp}}\bigl(\pi_{H_r}(\mathbf{1})\bigr) \;=\; 4^r \;=\; n^{2/3} \qquad \text{in } L^2_{\mathrm{cusp}}\Bigl((\mathrm{SL}_{8^r}/\mu_{8^r/2})(\mathbb{Q})\backslash (\mathrm{SL}_{8^r}/\mu_{8^r/2})(\mathbb{A}_{\mathbb{Q}})\Bigr)!$$

*Proof.* For $r = 1$, this is [`SLN-QUOTIENT-WEAK-AMBIGUITY.md`, Theorem 4.3](./SLN-QUOTIENT-WEAK-AMBIGUITY.md#42-exact-positive-real-center-exhaustion-and-exact-total-multiplicity-m_mathrmcusppi_hmathbf1--4). Assume $r \ge 2$, and let $[\Pi'] = [P' \boxtimes \Omega'] \in \mathcal{O}$ be any orbit contributing to $m_{\mathrm{cusp}}(\pi_{H_r}(\mathbf{1}))$ in [`SLN-QUOTIENT-WEAK-AMBIGUITY.md`, Proposition 4.2](./SLN-QUOTIENT-WEAK-AMBIGUITY.md#42-exact-positive-real-center-exhaustion-and-exact-total-multiplicity-m_mathrmcusppi_hmathbf1--4). At every place $v$ of $\mathbb{Q}$, $P'_v \simeq P_v \otimes \chi_v$ and $\Omega'_v = \chi_v^{-2}$.

1. *$L$-algebraicity, adjoint equivalence, and Clifford monomiality:* Since $\Pi' \in \mathcal{H}_{G_r}$, $\Omega'_\infty|_{\mathbb{R}_{>0}} = \mathbf{1}$ forces $\Omega'_\infty = \mathbf{1}$ and $\chi_\infty = \operatorname{sgn}^\delta$, so $P'$ is $L$-algebraic! Strong `gln` provides an irreducible geometric representation $\rho' : G_{\mathbb{Q}} \to \mathrm{GL}_n(\overline{\mathbb{Q}}_\ell)$ matching $P'$ on a cofinite set of good primes and satisfying $\operatorname{WD}(\rho'|_{G_{\mathbb{Q}_v}})^{\mathrm{F-ss}} \simeq \iota^{-1}\operatorname{rec}(P'_v)$ at every finite $v \neq \ell$. At all good primes $v$, $\mathrm{Ad}(P'_v) \simeq \mathrm{Ad}(P_v)$ gives $\rho' \otimes (\rho')^\vee \simeq \rho \otimes \rho^\vee$ globally (Brauer–Nesbitt + Chebotarev), hence $\dim \operatorname{End}_{G_L}(\rho'|_{G_L}) = n = 8^r$. By Clifford theory on $G_L \triangleleft G_{\mathbb{Q}}$, $\rho'|_{G_L} \simeq \bigoplus_{a=1}^k \tau_a^{\oplus m}$ ($\dim \tau_a = d$) satisfies $k m d = n$ and $k m^2 = n$, forcing $d = m$. On a density-$1$ set of degree-$1$ primes $w$ of $L$ (Serre's Chebotarev on $H_0^\circ$), $\rho'(\operatorname{Frob}_w)^{\mathrm{ss}} \sim \chi_v(v)\rho(\operatorname{Frob}_w)^{\mathrm{ss}}$ has $n$ pairwise distinct eigenvalues, forcing $m = d = 1$ and $k = n$! Thus **$\rho' \simeq \operatorname{Ind}_{G_L}^{G_{\mathbb{Q}}}(\eta)$** for a geometric character $\eta : G_L \to \overline{\mathbb{Q}}_\ell^\times$.
2. *Invariant character $\lambda$ via balanced base-$5$ Sidon rigidity:* From $\rho'|_{G_L} \otimes (\rho'|_{G_L})^\vee \simeq \rho|_{G_L} \otimes (\rho|_{G_L})^\vee$, the weight-difference multisets satisfy $D_\eta = D_\psi$, so Lemma 3.1(2) gives $v(\eta) = g_0 \cdot v(\psi) + C \cdot \mathbf{1}$. By Lemma 3.1(1) and $\psi^c = \psi^{-1}$, every distinct weight-difference vector in $D_\psi$ corresponds to a **unique** character in $\{\psi_\ell^a/\psi_\ell^b\}$, forcing $\eta^h / \eta = \psi_\ell^{h g_0} / \psi_\ell^{g_0}$ for all $h \in Q_8^r$, i.e.,
   $$\lambda \;:=\; \frac{\eta}{\psi_\ell^{g_0}} \;\in\; \operatorname{Hom}_{\mathrm{cts}}\bigl(G_L,\, \overline{\mathbb{Q}}_\ell^\times\bigr)^{Q_8^r}.$$
3. *Local vanishing of the Schur-multiplier transgression $\delta(\lambda) \in H^2(Q_8^r, \overline{\mathbb{Q}}_\ell^\times)$ at every finite $v \neq \ell$:* Let $v \neq \ell$ be any finite prime and $w \mid v$ a place of $L$ with decomposition group $D_v = \operatorname{Gal}(L_w/\mathbb{Q}_v) \le Q_8^r$. By Mackey's formula,
   $$\rho'|_{G_{\mathbb{Q}_v}} \;\simeq\; \bigoplus_{t \in D_v \backslash Q_8^r} \operatorname{Ind}_{G_{L_w}}^{G_{\mathbb{Q}_v}}\bigl(\eta^t|_{G_{L_w}}\bigr), \qquad \rho|_{G_{\mathbb{Q}_v}} \;\simeq\; \bigoplus_{t \in D_v \backslash Q_8^r} \operatorname{Ind}_{G_{L_w}}^{G_{\mathbb{Q}_v}}\bigl(\psi_\ell^t|_{G_{L_w}}\bigr),$$
   both having $N = 0$ and already Frobenius-semisimple on $W_{\mathbb{Q}_v}$ (as induced from $1$-dimensional characters!). By strong `gln` (and Proposition 2.1(2) for $P$), $\operatorname{WD}(\rho'|_{G_{\mathbb{Q}_v}}) \simeq \operatorname{WD}(\rho|_{G_{\mathbb{Q}_v}}) \otimes \chi_{v, \ell}$ on $W_{\mathbb{Q}_v}$, where $\chi_{v, \ell} := \iota^{-1} \circ \chi_v : W_{\mathbb{Q}_v} \to \overline{\mathbb{Q}}_\ell^\times$. Restricting both sides to $W_{L_w}$ compares $\bigoplus_{g \in Q_8^r} \eta^g|_{W_{L_w}} \simeq \bigoplus_{g \in Q_8^r} (\psi_\ell^g|_{W_{L_w}} \cdot \chi_{v, \ell}|_{W_{L_w}})$, giving an element $g_v \in Q_8^r$ such that
   $$\eta|_{W_{L_w}} \;=\; \psi_\ell^{g_v}|_{W_{L_w}} \cdot \chi_{v, \ell}|_{W_{L_w}} \quad\Longrightarrow\quad \lambda|_{W_{L_w}} \;=\; \mu_w \cdot \chi_{v, \ell}|_{W_{L_w}}, \qquad \mu_w \;:=\; \bigl(\psi_\ell^{g_v}/\psi_\ell^{g_0}\bigr)\big|_{W_{L_w}}.$$
   Because $\psi = \psi_0^N$ is **everywhere unramified**, every conjugate $\psi^g$ is unramified at $w$, so $\mu_w$ is an **unramified** character of $W_{L_w}$! Letting $f_v := [k_w : \mathbb{F}_v]$ ($\operatorname{Frob}_w = \operatorname{Frob}_v^{f_v}$) and picking an $f_v$-th root of $\mu_w(\operatorname{Frob}_w)$ in the algebraically closed field $\overline{\mathbb{Q}}_\ell^\times$ extends $\mu_w$ to an unramified homomorphism $\widetilde{\mu}_v : W_{\mathbb{Q}_v} \to \overline{\mathbb{Q}}_\ell^\times$. Thus $\widetilde{\chi}_v := \widetilde{\mu}_v \cdot \chi_{v, \ell} : W_{\mathbb{Q}_v} \to \overline{\mathbb{Q}}_\ell^\times$ satisfies $\lambda|_{W_{L_w}} = \widetilde{\chi}_v|_{W_{L_w}}$. Choosing any set-theoretic section $s : D_v \to W_{\mathbb{Q}_v} \subset G_{\mathbb{Q}_v}$ (possible since $W_{\mathbb{Q}_v} \twoheadrightarrow D_v$ is surjective!), naturality of inflation–restriction represents $\operatorname{res}_{D_v}^{Q_8^r}(\delta(\lambda)) \in H^2(D_v, \overline{\mathbb{Q}}_\ell^\times)$ by the $2$-cocycle
   $$(d_1, d_2) \;\longmapsto\; \lambda\bigl(s(d_1) s(d_2) s(d_1 d_2)^{-1}\bigr) \;=\; \widetilde{\chi}_v(s(d_1))\, \widetilde{\chi}_v(s(d_2))\, \widetilde{\chi}_v(s(d_1 d_2))^{-1} \;\in\; B^2(D_v, \overline{\mathbb{Q}}_\ell^\times),$$
   proving **$\operatorname{res}_{D_v}^{Q_8^r}(\delta(\lambda)) = 0 \in H^2(D_v, \overline{\mathbb{Q}}_\ell^\times)$** for every finite $v \neq \ell$!
4. *Global vanishing of $\delta(\lambda)$ and continuous extension $\chi : G_{\mathbb{Q}} \to \overline{\mathbb{Q}}_\ell^\times$:* Because $\ell$ splits completely in $L/\mathbb{Q}$, every detector prime $p = p_{i_0, a_0; j_0, b_0} \in \mathcal{P}$ (which ramifies in $K \subset L$) satisfies $p \neq \ell$. At each such $p$, $D_p(L/\mathbb{Q})$ is abelian with $\pi(D_p(L/\mathbb{Q})) = \operatorname{span}_{\mathbb{F}_2}(e_{i_0, a_0}, e_{j_0, b_0})$ (Proposition 1.1(4)–(5)). Combining Step 3 with Lemma 3.2(2) forces $\varepsilon_{i_0, a_0; j_0, b_0} = 0$ for all $4\binom{r}{2}$ cross-factor pairs, hence
   $$\delta(\lambda) \;=\; 0 \;\in\; H^2\bigl(Q_8^r,\, \overline{\mathbb{Q}}_\ell^\times\bigr)!$$
   By inflation–restriction, $\lambda : G_L \to \overline{\mathbb{Q}}_\ell^\times$ extends to a homomorphism $\chi : G_{\mathbb{Q}} \to \overline{\mathbb{Q}}_\ell^\times$; because $G_L \le G_{\mathbb{Q}}$ is open of finite index $8^r$, $\chi$ is **automatically continuous** (and automatically geometric because $\chi|_{G_L} = \eta/\psi_\ell^{g_0}$ is geometric!).
5. *Exact multiplicity $= 4^r$:* Therefore $\rho' \simeq \operatorname{Ind}_{G_L}^{G_{\mathbb{Q}}}(\psi_\ell^{g_0} \cdot \chi|_{G_L}) \simeq \rho \otimes \chi$ globally on $G_{\mathbb{Q}}$, so `gln` `form_unique` yields $P' \simeq P \otimes \chi_{\mathbb{C}}$. Thus every contributing orbit $[\Pi']$ lies in the fixed-$[P]$ twist family, whose exact count in [`SLN-QUOTIENT-WEAK-AMBIGUITY.md`, Proposition 4.2(2)](./SLN-QUOTIENT-WEAK-AMBIGUITY.md#42-exact-positive-real-center-exhaustion-and-exact-total-multiplicity-m_mathrmcusppi_hmathbf1--4) is $|\mathcal{A}_{\mathrm{all}}(P)| = |V_4^r| = 4^r$! $\square$

---

## 4. Chevalley–Warning Sharpness ($2/3$ Exponent) and Corrected Monomial-Coset Caveat

### 4.1 Pure Finite-Group Chevalley–Warning Sharpness (No Assumption on $m_g \le \operatorname{ord}(g)$)

**Theorem 4.1 (Chevalley–Warning Optimality of the Exponent $2/3$ Among Class-$2$ $2$-Groups).**
1. *(Exact $2/3$ bound for $p = 2$):* Let $G$ be **any** finite $2$-group of nilpotency class $2$ with $G^{\mathrm{ab}} = G/[G, G] \cong \mathbb{F}_2^m$ and $[G, G] \cong \mathbb{F}_2^k$ (so $|G| = 2^{m + k}$ and $|\operatorname{Hom}(G, \{\pm 1\})| = 2^m$). Suppose every character $\alpha \in \operatorname{Hom}(G, \{\pm 1\})$ vanishes on all involutions of $G$ — equivalently $\Omega_1(G) \subseteq [G, G]$, which is the **exact** group-theoretic necessary and sufficient condition for every $\alpha \in \operatorname{Hom}(G, \{\pm 1\})$ to admit an order-$4$ square root $\eta : C \to \mu_4$ on every cyclic subgroup $C \le G$ of exponent dividing $4$ (no assumption on $m_g \le \operatorname{ord}(g)$!). Then
   $$m \;\le\; 2k, \qquad\text{whence}\qquad |\operatorname{Hom}(G, \{\pm 1\})| \;=\; 2^m \;\le\; |G|^{2/3} \;=\; n^{2/3}!$$
   Equality holds for $G = Q_8^r$ ($m = 2r, k = r$) for every $r \ge 1$.
2. *(Strictly weaker $\le 1/2$ bound for odd primes $p$):* Let $p$ be an **odd prime** and $G$ a finite $p$-group of nilpotency class $2$ with $G^{\mathrm{ab}} \cong \mathbb{F}_p^m$, $[G, G] \cong \mathbb{F}_p^k$, and $\Omega_1(G) \subseteq [G, G]$. Then
   $$m \;\le\; k, \qquad\text{whence}\qquad |\operatorname{Hom}(G, \mu_p)| \;=\; p^m \;\le\; |G|^{1/2} \;=\; n^{1/2}.$$

*Proof.*
1. Because $G$ has nilpotency class $2$ and $[G, G] \le Z(G)$ has exponent $2$, $(xz)^2 = x^2$ for $z \in [G, G]$ and $(xy)^2 = x^2 y^2 [y, x]$, so squaring descends to $Q : G/[G, G] \cong \mathbb{F}_2^m \to [G, G] \cong \mathbb{F}_2^k$ with $Q(0) = 0$ and bilinear polarization $[y, x]$. In $\mathbb{F}_2$-coordinates, $Q = (Q_1, \dots, Q_k)$ consists of $k$ polynomials of degree $\le 2$ with zero constant term, and $\Omega_1(G) \subseteq [G, G]$ means $0$ is their unique common zero in $\mathbb{F}_2^m$. If $m > 2k = \sum_{j=1}^k \deg(Q_j)$, the **Chevalley–Warning theorem** ([Chevalley 1935]; [Warning 1935]) forces an even number of common zeros in $\mathbb{F}_2^m$, hence a nonzero zero — contradiction! Thus $m \le 2k$ and $2^m \le 2^{2(m+k)/3} = |G|^{2/3}$.
2. For odd $p$ and $[G, G]$ of exponent $p$, $(xy)^p = x^p y^p [y, x]^{\binom{p}{2}} = x^p y^p$ (since $p \mid \binom{p}{2}$), so $g \mapsto g^p$ descends to an injective $\mathbb{F}_p$-linear map $\mathbb{F}_p^m \hookrightarrow \mathbb{F}_p^k$, forcing $m \le k$ and $p^m \le |G|^{1/2}$. $\square$

### 4.2 Corrected Scope for Monomial Cosets ($m_g$ vs. $\operatorname{ord}(g)$), Central Products, and Rank-$8$ Minimality

> **Important caveat on $m_g \le \operatorname{ord}(g)$:** On a general monomial component $\widetilde{C}_g = H_0^\circ \cdot (D_0 \cdot \Pi(g)) \subset \mathrm{GL}_n$, the cycle factorization $\det(T I_n - D D_0 \Pi(g)) = \prod_{C} \bigl(T^{r_g} - \chi_C(D D_0)\bigr)$ ($r_g := \operatorname{ord}(g)$, where $\chi_C(D) := \prod_{h \in C} D_h$) proves **ONLY** the divisibility $r_g \mid m_g$ (used in our positive Theorem 1). The **reverse inequality $m_g \le r_g$** (i.e., $m_g = r_g$, equivalently $c_{r_g}|_{\widetilde{C}_g} = -\sum_C \chi_C(D_0) \chi_C|_{H_0^\circ} \not\equiv 0$) does **NOT** hold for an arbitrary proper subtorus $H_0^\circ \subsetneq \mathbb{G}_m^n$ without an additional non-cancellation control — for example:
> - *(Full diagonal torus):* $H_0^\circ = \mathbb{G}_m^n$ (all $n/r_g$ cycle-product characters $\chi_C$ are independent); OR
> - *(Distinct cycle-weight sums via Dedekind's lemma):* the $n/r_g$ characters $\chi_C|_{H_0^\circ}$ are not identically canceling (in particular, if at least one cycle-product character is distinct from all others — e.g., for balanced base-$5$ weights on any involution $g \neq c$, every $2$-cycle weight sum $v_h + v_{gh} = \pm 5^{k_1} \pm 5^{k_2}$ uniquely identifies the unordered pair $\{h, gh\}$ by balanced base-$5$ uniqueness, so all $n/2$ cycle-product characters $\chi_C|_{H_0^\circ}$ are pairwise distinct and Dedekind's lemma forces $c_2|_{\widetilde{C}_g} \not\equiv 0$, hence $m_g = 2 = \operatorname{ord}(g)$ literally!).

Under these clean, separated hypotheses:

**Proposition 4.2 (Central-Product Failure on $E_r = Q_8^{\circ r}$ and Conditional Small-Rank Minimality).**
1. *(Central product $E_r = Q_8^{\circ r}$, $|E_r| = 2 \cdot 4^r$, $r \ge 2$):* For every $a \neq b$ and $u, v \in \{i, j, k\}$, the element $g_{a, b}(u, v) \in E_r$ has order $2$ outside $Z(E_r)$, and these involutions generate $E_r/Z(E_r) \cong V_4^r$.
   - *(Unconditional on $m_g$ — local obstruction):* Every nontrivial $\alpha \in \operatorname{Hom}(E_r, \{\pm 1\})$ takes value $-1$ on some involution $g \in E_r \setminus Z(E_r)$, so $\alpha|_{\langle g \rangle}$ admits **no** local order-$4$ square root on $D_v = \langle g \rangle \cong C_2$ (blocking the local-square-root mechanism of Proposition 2.1(3)!).
   - *(Weak-criterion failure under non-cancellation):* Whenever $m_g = \operatorname{ord}(g) = 2$ on these non-central involutions (e.g., full diagonal torus, or balanced base-$5$ weights via Dedekind's lemma above), $m_g / \gcd(m_g, 2) = 1$ forces $\alpha(g) = +1$ and hence $\mathcal{A}_{\mathrm{wk}}(E_r) = \{\mathbf{1}\}$.
2. *(Small-rank minimality under $m_g = \operatorname{ord}(g)$):* Across all $14$ isomorphism classes of finite groups $G$ of order $1 \le n \le 8$ and all divisors $d \mid n$, **assuming** the non-cancellation condition $m_g = \operatorname{ord}(g)$ on each component of $\widetilde{C}_g$, **$n = 8, G = Q_8, d = 4$ is the unique regular-monomial realization** with $\mathcal{S}_{\mathbb{C}}\circ p \subsetneq \mathcal{A}_{\mathrm{wk}}(P)$. (Under the same hypothesis $m_g = \operatorname{ord}(g)$, the odd metacyclic group $M_{27}$ at $n = 27, d = 9$ gives $|\mathcal{A}_{\mathrm{wk}}| = 3 = 27^{1/3}$.) $\square$

---

## 5. Reproducible 100% Exact-Arithmetic Verification Script

Zero floating-point or complex-float arithmetic anywhere. Verifies all 7 exact suites:
1. Explicit $r = 2$ cross-factor $8$-prime family ($A_1 = 17 \cdot 353$, $B_1 = 1721 \cdot 3001$, $A_2 = 41 \cdot 2593$, $B_2 = 409 \cdot 11273$): all $28$ mutual Legendre symbols, within-factor Witt vanishing / local cyclicity, and exact cross-factor detector behavior at $p \in \{17, 353, 1721, 3001\}$;
2. Balanced base-$5$ Sidon rigidity on $Q_8^2$ ($n = 64$, weights $\pm 2 \cdot 5^k$ for $k = 0, \dots, 31$): exact $64$ singletons $\{(g, gc)\}$ + $1984$ pairs $\{(g, h), (hc, gc)\}$ across all $4032$ ordered differences, max-coordinate gap $\frac{6}{5} w_{\max}$ vs. all $62$ order-$4$ shifts $2(w_{\max} \pm w)$, and non-$c$ involution exclusion;
3. Exact $H^2(Q_8^2, \{\pm 1\}) \cong \mathbb{F}_2^4$ alternating commutator pairing detection matrix $= I_4$ across all $16$ cohomology classes $\varepsilon \in \mathbb{F}_2^4$ and all $16$ central perturbation pairs $(z_1, z_2) \in (\{\pm 1\}^2)^2$;
4. Full $Q_8^2$ ($n = 64$) regular permutation signs $+1$ and exhaustive simultaneous $\mathrm{SL}_{64}(\mathbb{F}_{17})$ intertwiners across all $16$ characters $\alpha \in V_4^2$ and all $15$ subgroups $D_v \le C_4 \times C_4$;
5. Central product $E_2 = Q_8 \circ Q_8$ (order $32$): $19$ involutions kill all $15$ nontrivial characters (and balanced base-$5$ $2$-cycle weight sums on non-central involutions are pairwise distinct, verifying Dedekind's lemma for $m_g = 2$!);
6. Exhaustive $14$-group minimality check for $1 \le n \le 8$ under $m_g = \operatorname{ord}(g)$;
7. Odd-$p$ comparison on $M_{27}$ ($n = 27, d = 9$) under $m_g = \operatorname{ord}(g)$.

```python
from itertools import product
from math import gcd

# === 1. Explicit r=2 cross-factor 8-prime family & exact detector decomposition images ===
def is_prime(n):
    if n < 2: return False
    if n % 2 == 0: return n == 2
    d = 3
    while d * d <= n:
        if n % d == 0: return False
        d += 2
    return True

def legendre(a, p):
    v = pow(a % p, (p - 1) // 2, p)
    return -1 if v == p - 1 else v

P_list = [17, 41, 353, 409, 1721, 2593, 3001, 11273]
partner = {0:1, 1:0, 2:3, 3:2, 4:5, 5:4, 6:7, 7:6}
assert all(is_prime(p) and p % 8 == 1 for p in P_list) and len(set(P_list)) == 8
for u in range(8):
    for v in range(8):
        if u == v: continue
        assert legendre(P_list[u], P_list[v]) == (-1 if partner[u] == v else 1)

rad = {(0, 0): 17 * 353, (0, 1): 1721 * 3001, (1, 0): 41 * 2593, (1, 1): 409 * 11273}
for p in (17, 353): assert legendre(rad[(0, 1)], p) == 1
for q in (1721, 3001): assert legendre(rad[(0, 0)], q) == 1
for p in (41, 2593): assert legendre(rad[(1, 1)], p) == 1
for q in (409, 11273): assert legendre(rad[(1, 0)], q) == 1
for p, ram_slot, inert_slot in [(17, (0, 0), (1, 0)), (353, (0, 0), (1, 1)),
                                 (1721, (0, 1), (1, 0)), (3001, (0, 1), (1, 1))]:
    for slot, val in rad.items():
        if slot == ram_slot:
            assert val % p == 0 and (val // p) % p != 0
        elif slot == inert_slot:
            assert val % p != 0 and legendre(val, p) == -1
        else:
            assert val % p != 0 and legendre(val, p) == 1

# === 2. Balanced base-5 Sidon rigidity on Q_8^2 (n = 64, weights +- 2 * 5^k, k=0..31) ===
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
qinv = [next(j for j in range(8) if qmul(i, j) == 0) for i in range(8)]
def q_ab(i): return {"1":(0,0), "i":(1,0), "j":(0,1), "k":(1,1)}[Q8[i][1]]

Q8_2 = list(product(range(8), repeat=2))
idx2 = {x: i for i, x in enumerate(Q8_2)}
def mul2(x, y): return (qmul(x[0], y[0]), qmul(x[1], y[1]))
def inv2(x): return (qinv[x[0]], qinv[x[1]])
def ord2(x):
    cur, k = x, 1
    while cur != (0, 0): cur = mul2(cur, x); k += 1
    return k
def ab2(x): return q_ab(x[0]) + q_ab(x[1])
c_elem = (1, 1)

rem = set(Q8_2); v_map = {}; k_exp = 0
while rem:
    x = min(rem); xc = mul2(x, c_elem)
    w = 2 * (5 ** k_exp)
    v_map[x] = w; v_map[xc] = -w
    rem.remove(x); rem.remove(xc); k_exp += 1
assert k_exp == 32
v_psi = tuple(v_map[x] for x in Q8_2)
def act2(g, v):
    gi = inv2(g)
    return tuple(v[idx2[mul2(gi, x)]] for x in Q8_2)

classes = {}
for g in Q8_2:
    vg = act2(g, v_psi)
    for h in Q8_2:
        if g == h: continue
        vh = act2(h, v_psi)
        d = tuple(a - b for a, b in zip(vg, vh))
        classes.setdefault(d, []).append((g, h))

singles = [ps for ps in classes.values() if len(ps) == 1]
doubles = [ps for ps in classes.values() if len(ps) == 2]
assert len(singles) == 64 and len(doubles) == 1984 and len(classes) == 2048
for [(g, h)] in singles: assert h == mul2(g, c_elem)
for [(g1, h1), (g2, h2)] in doubles: assert (g2, h2) == (mul2(h1, c_elem), mul2(g1, c_elem))

w_max = 2 * (5 ** 31)
max_non_singleton = max(abs(x) for d, ps in classes.items() if len(ps) == 2 for x in d)
assert 5 * max_non_singleton == 6 * w_max
for k in range(31):
    w = 2 * (5 ** k)
    for val in (2 * (w_max - w), 2 * (w_max + w)):
        assert val > max_non_singleton and val != 2 * w_max
for u in [(1, 0), (0, 1)]:
    vu = act2(u, v_psi)
    assert any(a + b != 0 for a, b in zip(v_psi, vu))

# === 3. Exact H^2(Q_8^2, {+-1}) alternating commutator pairing detection matrix == I_4 ===
def pairing_bit(eps, x, y):
    ax, ay = ab2(x), ab2(y)
    tot = 0
    for bit, (ia, jb) in zip(eps, [(0, 2), (0, 3), (1, 2), (1, 3)]):
        if bit: tot ^= (ax[ia] & ay[jb]) ^ (ay[ia] & ax[jb])
    return tot

basis_reps = [(2, 0), (4, 0), (0, 2), (0, 4)]
centers = [(0, 0), (1, 0), (0, 1), (1, 1)]
for eps in product((0, 1), repeat=4):
    for z1 in centers:
        for z2 in centers:
            detected = []
            for ia, jb in [(0, 2), (0, 3), (1, 2), (1, 3)]:
                x, y = mul2(basis_reps[ia], z1), mul2(basis_reps[jb], z2)
                assert mul2(x, y) == mul2(y, x)
                detected.append(pairing_bit(eps, x, y))
            assert tuple(detected) == eps

# === 4. Q_8^2 regular signs == +1 & exhaustive 16 x 15 SL_64(F_17) simultaneous intertwiners ===
for g in Q8_2:
    r = ord2(g)
    assert ((-1) ** (r - 1)) ** (64 // r) == 1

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
        assert det_T == 1
        for g in D:
            inv_eta = pow(eta_max[g], -1, p17)
            for h in Q8_2:
                assert (T_diag[mul2(g, h)] * pow(T_diag[h], -1, p17)) % p17 == inv_eta

# === 5. Central product E_2 = Q_8 o Q_8 (order 32) & balanced base-5 Dedekind non-cancellation ===
def e2_canon(x): return min(x, (qmul(x[0], 1), qmul(x[1], 1)))
E2 = sorted({e2_canon(x) for x in Q8_2})
assert len(E2) == 32
def e2_mul(x, y): return e2_canon(mul2(x, y))
def e2_ord(x):
    cur, k = x, 1
    while cur != (0, 0): cur = e2_mul(cur, x); k += 1
    return k
ord2_E2 = [x for x in E2 if e2_ord(x) == 2]
assert len(ord2_E2) == 19
passing_E2 = [v for v in product((0, 1), repeat=4)
              if all(((-1) ** (sum(v[k]*ab2(x)[k] for k in range(4)) % 2)) == 1 for x in ord2_E2)]
assert passing_E2 == [(0, 0, 0, 0)]
# Verify Dedekind non-cancellation (m_g == 2) on all 18 non-central involutions of E_2 with balanced base-5 weights:
c_E2 = e2_canon((1, 0))  # unique central involution (-1, 1) == (1, -1) in E_2
rem_e2, ve2, ke2 = set(E2), {}, 0
while rem_e2:
    x = min(rem_e2); xc = e2_mul(x, c_E2)
    ve2[x] = 2 * (5 ** ke2); ve2[xc] = -2 * (5 ** ke2)
    rem_e2.remove(x); rem_e2.remove(xc); ke2 += 1
for g in ord2_E2:
    if g == c_E2: continue
    cyc_sums = set()
    seen = set()
    for h in E2:
        if h in seen: continue
        gh = e2_mul(g, h); seen.add(h); seen.add(gh)
        cyc_sums.add(ve2[h] + ve2[gh])
    assert len(cyc_sums) == 16  # ALL 16 2-cycle weight sums pairwise distinct -> Dedekind forces c_2 != 0 -> m_g = 2!

# === 6 & 7. 14-group minimality (n <= 8) and M_27 under non-cancellation hypothesis m_g == ord(g) ===
def check_group_strict_noncancel(table):
    n = len(table)
    inv_g = [next(y for y in range(n) if table[x][y] == 0) for x in range(n)]
    comm = {0} | {table[table[x][y]][table[inv_g[x]][inv_g[y]]] for x in range(n) for y in range(n)}
    changed = True
    while changed:
        changed = False
        add = {table[x][y] for x in comm for y in comm}
        if not add.issubset(comm): comm |= add; changed = True
    ords = []
    for g in range(n):
        cur, k = g, 1
        while cur != 0: cur = table[cur][g]; k += 1
        ords.append(k)
    rem, cosets, cid = set(range(n)), [], {}
    while rem:
        rep = min(rem)
        c = frozenset(table[rep][z] for z in comm)
        for x in c: cid[x] = len(cosets); rem.remove(x)
        cosets.append(c)
    m_ab = len(cosets)
    ab_table = [[cid[table[min(cosets[i])][min(cosets[j])]] for j in range(m_ab)] for i in range(m_ab)]
    homs = []
    def bt(pos, vals):
        if pos == m_ab:
            if all((vals[i] + vals[j]) % m_ab == vals[ab_table[i][j]] for i in range(m_ab) for j in range(m_ab)):
                homs.append(tuple((vals[cid[g]] * (n // m_ab)) % n for g in range(n)))
            return
        for v in range(m_ab):
            if pos == 0 and v != 0: continue
            vals[pos] = v; ok = True
            for i in range(pos + 1):
                p = ab_table[i][pos]
                if p <= pos and (vals[i] + v) % m_ab != vals[p]: ok = False; break
                for j in range(pos):
                    if ab_table[i][j] == pos and (vals[i] + vals[j]) % m_ab != v: ok = False; break
                if not ok: break
            if ok: bt(pos + 1, vals)
    bt(0, [0] * m_ab)
    assert len(homs) == m_ab
    strict_ds = []
    for d in range(1, n + 1):
        if n % d != 0: continue
        b = n // d
        sc_p = {tuple((b * h[g]) % n for g in range(n)) for h in homs}
        awk = {h for h in homs if all((h[g] * (ords[g] // gcd(ords[g], b))) % n == 0 for g in range(n))}
        if len(awk) > len(sc_p): strict_ds.append((d, len(sc_p), len(awk)))
    return strict_ds

def cyclic_tbl(n): return [[(i + j) % n for j in range(n)] for i in range(n)]
def prod_tbl(t1, t2):
    n1, n2 = len(t1), len(t2)
    return [[t1[i // n2][j // n2] * n2 + t2[i % n2][j % n2] for j in range(n1*n2)] for i in range(n1*n2)]
def dih_tbl(k):
    n = 2 * k
    return [[((i % k) + (1 if i < k else -1) * (j % k)) % k + ((i // k) ^ (j // k)) * k for j in range(n)] for i in range(n)]
q8_tbl = [[qmul(i, j) for j in range(8)] for i in range(8)]

groups_le8 = [
    ("C1", cyclic_tbl(1)), ("C2", cyclic_tbl(2)), ("C3", cyclic_tbl(3)), ("C4", cyclic_tbl(4)),
    ("V4", prod_tbl(cyclic_tbl(2), cyclic_tbl(2))), ("C5", cyclic_tbl(5)), ("C6", cyclic_tbl(6)),
    ("S3", dih_tbl(3)), ("C7", cyclic_tbl(7)), ("C8", cyclic_tbl(8)),
    ("C4xC2", prod_tbl(cyclic_tbl(4), cyclic_tbl(2))),
    ("C2^3", prod_tbl(cyclic_tbl(2), prod_tbl(cyclic_tbl(2), cyclic_tbl(2)))),
    ("D4", dih_tbl(4)), ("Q8", q8_tbl),
]
assert [(name, res) for name, tbl in groups_le8 if (res := check_group_strict_noncancel(tbl))] == [("Q8", [(4, 1, 4)])]
m27_tbl = [[(((i // 3) + pow(4, i % 3, 9) * (j // 3)) % 9) * 3 + ((i % 3 + j % 3) % 3)
            for j in range(27)] for i in range(27)]
assert check_group_strict_noncancel(m27_tbl) == [(9, 1, 3)]

print("ALL 7 EXACT Q_8^r SUITES (8-PRIME DETECTOR FAMILY, BALANCED BASE-5 SIDON, H^2 I_4 DETECTION, 16x15 SL_64, E_2 DEDEKIND, 14-GROUP, M_27) PASSED.")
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
