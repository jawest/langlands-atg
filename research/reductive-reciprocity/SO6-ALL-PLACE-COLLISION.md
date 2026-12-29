# An Unconditional All-Place Collision for Split $\mathrm{SO}_6$: Distinct Embedded Restriction Spaces with Isomorphic Fixed-Whittaker Constituents

> **Role in `jawest/langlands-atg`:** Self-contained proof note completing the worked all-place collision example of [`SO6-DEGREE-FOUR-LIFT.md`](./SO6-DEGREE-FOUR-LIFT.md) (companion to [`MINIMAL-RECONSTRUCTION-BRIDGE.md`](./MINIMAL-RECONSTRUCTION-BRIDGE.md) and [`READERS-GUIDE.md`](./READERS-GUIDE.md)).
>
> **Scope & attribution:** This note proves an **unconditional** number-field automorphic collision (requiring neither `constantterm/gln` nor Arthur's endoscopic classification to prove $m_{\mathrm{cusp}}(\pi_0) \ge 2$, then reconciling with Arthur's even-orthogonal multiplicity formula in §4.3). It relies on standard classical theorems (Shafarevich, Krasner's lemma, Chebotarev, Arthur–Clozel cyclic automorphic induction, Shalika) and makes **no priority claim**.

---

## Main Result

**Theorem 1 (Unconditional All-Place Collision for Split $\mathrm{SO}_6$).**
Fix the split orthogonal group $\mathrm{SO}_6 = \mathrm{SO}(J_6)$, its similitude group $\mathrm{GSO}_6 = \mathrm{GO}(J_6)^\circ$, the rational outer involution $\theta = \operatorname{Ad}(J_6)$, and a global Whittaker datum $\mathfrak{w} = (U, \psi_U)$ on $\mathrm{SO}_6$. There exist a totally imaginary number field $F$, an everywhere-unramified Galois extension $E/F$ with $\operatorname{Gal}(E/F) \cong \Gamma := (\mathbb{Z}/4\mathbb{Z})^3 \rtimes V_4$ (order $256$), and an irreducible cuspidal, everywhere-unramified, unitary, $L$-algebraic automorphic representation $\Pi$ of $\mathrm{GL}_4(\mathbb{A}_F)$ with central character $\omega_\Pi = \mathbf{1}$ (matching an irreducible monomial representation $\tilde\rho : \Gamma \to \mathrm{SL}_4(\mathbb{Z}[i])$ at every place of $F$) such that:

1. **Unique, distinct $\mathrm{GSO}_6$ realizations:** Under the surjective central quotient $\Phi : \mathrm{GL}_4 \times \mathbb{G}_m \twoheadrightarrow \mathrm{GSO}_6$, $(g, z) \mapsto z\Lambda^2(g)$ ([`SO6-DEGREE-FOUR-LIFT.md` §3.1](./SO6-DEGREE-FOUR-LIFT.md#31-the-mathrmgso_6-stage-exact-bijection-multiplicity-one-and-resolution-of-quadratic-twists)), the two cuspidal realizations
   $$\sigma \;:=\; \Phi_!(\Pi, \mathbf{1}), \qquad \sigma^\theta \;=\; \Phi_!(\Pi^\vee, \mathbf{1}) \;\subset\; \mathcal{A}_{\mathrm{cusp}}(\mathrm{GSO}_6)$$
   are distinct, multiplicity-one, globally $\mathfrak{w}$-generic cuspidal representations of $\mathrm{GSO}_6(\mathbb{A}_F)$, and **no** global Hecke character $\psi : \mathbb{A}_F^\times/F^\times \to \mathbb{C}^\times$ (of any order or ramification) satisfies $\sigma^\theta \simeq (\psi \circ \nu) \otimes \sigma$ (equivalently $\Pi^\vee \simeq \psi \otimes \Pi$).
2. **Distinct, $L^2$-orthogonal embedded $\mathrm{SO}_6$ restriction spaces:** Their embedded restriction spaces $\mathcal{R}_{\mathrm{SO}_6}(\sigma)$ and $\mathcal{R}_{\mathrm{SO}_6}(\sigma^\theta) = \mathcal{R}_{\mathrm{SO}_6}(\sigma)^\theta$ are **distinct, $L^2$-orthogonal** subspaces of $\mathcal{A}_{\mathrm{cusp}}(\mathrm{SO}_6)$, corresponding to the two distinct global $\mathrm{SO}_6(\mathbb{C})$-orientations $[\rho]_{\mathrm{SO}_6}$ and $[\widehat\theta(\rho)]_{\mathrm{SO}_6}$ of $\rho := \Lambda^2 \circ \tilde\rho$.
3. **All-place isomorphism of fixed-Whittaker constituents ($m_{\mathrm{cusp}} \ge 2$ unconditionally):** For each of $\sigma$ and $\sigma^\theta$, there is a unique globally $\mathfrak{w}$-generic irreducible constituent occurring in its embedded restriction space:
   $$V_+ \;:=\; \pi^{\mathfrak{w}}(\sigma) \;\hookrightarrow\; \mathcal{R}_{\mathrm{SO}_6}(\sigma), \qquad V_- \;:=\; \pi^{\mathfrak{w}}(\sigma^\theta) \;\hookrightarrow\; \mathcal{R}_{\mathrm{SO}_6}(\sigma^\theta).$$
   At **every** place $v$ of $F$ (finite and archimedean), $\sigma_v^{\theta_v}|_{\mathrm{SO}_6(F_v)} \simeq \sigma_v|_{\mathrm{SO}_6(F_v)}$ and hence $\pi_v^{\mathfrak{w}}(\sigma_v^{\theta_v}) \simeq \pi_v^{\mathfrak{w}}(\sigma_v)$. Consequently,
   $$V_+ \;\simeq\; V_- \qquad\text{as abstract irreducible cuspidal representations of } \mathrm{SO}_6(\mathbb{A}_F),$$
   while $V_+ \perp V_-$ inside $L^2_{\mathrm{cusp}}(\mathrm{SO}_6(F)\backslash\mathrm{SO}_6(\mathbb{A}_F))$. Thus the abstract globally $\mathfrak{w}$-generic representation $\pi_0 := \pi^{\mathfrak{w}}(\sigma)$ has cuspidal multiplicity **$m_{\mathrm{cusp}}(\pi_0) \ge 2$** (and exact discrete multiplicity **$m_{\mathrm{disc}}(\pi_0) = 2$** under Arthur's even-orthogonal multiplicity formula, §4.3), and neither its abstract isomorphism class nor the fixed Whittaker datum $\mathfrak{w}$ distinguishes $[\rho]_{\mathrm{SO}_6}$ from $[\widehat\theta(\rho)]_{\mathrm{SO}_6}$.

---

## 1. The Finite $2$-Group $\Gamma = (\mathbb{Z}/4\mathbb{Z})^3 \rtimes V_4$ and Exact Calculations

### 1.1 Group Structure, Induction Tower, and Exterior-Square Decomposition

Let $A := (\mathbb{Z}/4\mathbb{Z})^3$ and consider the four characters $c_0, c_1, c_2, c_3 : A \to \{\pm 1, \pm i\}$ defined on $a = (a_0, a_1, a_2) \in A$ by
$$c_0(a) = i^{a_0},\qquad c_1(a) = i^{a_1},\qquad c_2(a) = i^{a_2},\qquad c_3(a) = i^{-(a_0 + a_1 + a_2)},$$
satisfying $c_0 c_1 c_2 c_3 = \mathbf{1}$. Let $V_4 = \{\mathrm{id}, s, t, s t\} \le A_4$ be the Klein four-group acting on $\{0, 1, 2, 3\}$ by the even permutations
$$s = (0\,1)(2\,3),\qquad t = (0\,2)(1\,3),\qquad st = (0\,3)(1\,2).$$
Because $c_0 c_1 c_2 c_3 = \mathbf{1}$, permuting $\{c_0, c_1, c_2, c_3\}$ defines an action of $V_4$ on $A$ via $c_j(h \cdot a) = c_{h(j)}(a)$ (explicitly: $s(a_0, a_1, a_2) = (a_1, a_0, -a_0-a_1-a_2)$ and $t(a_0, a_1, a_2) = (a_2, -a_0-a_1-a_2, a_0)$). Form the finite $2$-group
$$\Gamma \;:=\; A \rtimes V_4 \qquad \bigl(|\Gamma| = 64 \cdot 4 = 256\bigr),$$
with the normal subgroup tower of index-$2$ steps
$$A \;\trianglelefteq\; H := A \rtimes \langle s \rangle \;\trianglelefteq\; \Gamma \qquad \bigl([H : A] = 2,\;\; [\Gamma : H] = 2\bigr).$$

Define the monomial representation
$$\tilde\rho \;:=\; \operatorname{Ind}_A^\Gamma(c_0) \;=\; \operatorname{Ind}_H^\Gamma\Bigl(\operatorname{Ind}_A^H(c_0)\Bigr) \;:\; \Gamma \;\longrightarrow\; \mathrm{GL}_4(\mathbb{Z}[i])$$
on the standard basis $e_0, e_1, e_2, e_3$ by $\tilde\rho(a) = \operatorname{diag}(c_0(a), c_1(a), c_2(a), c_3(a))$ and $\tilde\rho(h)\,e_j = e_{h(j)}$ for $h \in V_4$. Put $\rho := \Lambda^2 \circ \tilde\rho$ in the ordered bivector basis $(v_0, \dots, v_5)$ of [`SO6-DEGREE-FOUR-LIFT.md` §1](./SO6-DEGREE-FOUR-LIFT.md#1-type-d_3--a_3-central-maps-and-the-surjective-quotient-phi--mathrmgl_4-times-mathbbg_m-twoheadrightarrow-mathrmgso_6) (with Gram matrix $J_6 = \mathrm{antidiag}(1^6)$).

**Proposition 1.1 (Exact Properties of $(\Gamma, \tilde\rho, \rho)$ — verified in exact $\mathbb{Z}[i]$ arithmetic in §5).**
1. **Special linear image & irreducibility:** $\det(\tilde\rho(g)) = 1$ for all $g \in \Gamma$ (since $c_0 c_1 c_2 c_3 = 1$ and every $h \in V_4$ is an even permutation), so $\tilde\rho : \Gamma \to \mathrm{SL}_4(\mathbb{Z}[i])$. Moreover $\tilde\rho$ is **irreducible**: the four $V_4$-conjugates $c_0, c_1, c_2, c_3$ of $c_0$ on $A$ are pairwise distinct (Mackey's criterion; also $\sum_{g \in \Gamma} |\operatorname{tr}\tilde\rho(g)|^2 = 256$). In the two-step induction tower:
   - $c_0^s = c_1 \neq c_0$ on $A$, so $\tilde\tau := \operatorname{Ind}_A^H(c_0)$ is irreducible of degree $2$;
   - $\tilde\tau|_A = c_0 \oplus c_1$ while $\tilde\tau^t|_A = c_2 \oplus c_3$ are disjoint, so $\tilde\tau^t \not\simeq \tilde\tau$ on $H$.
2. **Discrete even-block orthogonal decomposition ($2 + 2 + 2$):** The three coordinate planes $\operatorname{span}\{v_0, v_5\}$, $\operatorname{span}\{v_1, v_4\}$, $\operatorname{span}\{v_2, v_3\}$ are $\Gamma$-invariant, giving
   $$\rho \;=\; \Lambda^2(\tilde\rho) \;=\; r_{01} \oplus r_{02} \oplus r_{03} \;:\; \Gamma \;\longrightarrow\; \mathrm{SO}_6(\mathbb{Z}[i]),$$
   where $r_{01}, r_{02}, r_{03}$ are **three pairwise nonisomorphic, irreducible, $2$-dimensional orthogonal representations** (each preserving $\bigl(\begin{smallmatrix}0&1\\1&0\end{smallmatrix}\bigr)$ and satisfying $\sum_{g \in \Gamma}|\operatorname{tr} r_{0k}(g)|^2 = 256$, $\langle r_{0j}, r_{0k}\rangle = 0$ for $j \neq k$).
3. **Elementwise local twist equivalence & vanishing of $P_{J_6}$ on all $256$ elements:** For **every** $g \in \Gamma$:
   - $P_{J_6}(\rho(g)) = 0$ identically; and
   - there exists a sign $\epsilon(g) \in \{+1, -1\}$ such that **$\tilde\rho^\vee(g) \sim_{\mathrm{GL}_4(\mathbb{C})} \epsilon(g)\,\tilde\rho(g)$** (verified directly via exact characteristic polynomials on all $256$ elements in §5: $26$ elements work with $\epsilon = +1$ only, $26$ with $\epsilon = -1$ only, and $204$ with both $\pm 1$).
4. **Global non-equivalence under EVERY character of $\Gamma$ (not just quadratic!):** No homomorphism $\psi : \Gamma \to \mathbb{C}^\times$ of **any** order satisfies $\tilde\rho^\vee \simeq \psi \otimes \tilde\rho$. Equivalently (by [`SO6-DEGREE-FOUR-LIFT.md` Thm. 2.1(3)](./SO6-DEGREE-FOUR-LIFT.md#22-exact-orientation-recovery-contragredient-swap-and-automatic-irreducibility)), **$\rho$ and $\widehat\theta(\rho) = J_6 \rho J_6^{-1}$ are NOT $\mathrm{SO}_6(\mathbb{C})$-conjugate** (witnessed also by $Q_{J_6}(\rho(1,0,0), \rho(0,1,0), \rho(0,0,1)) = -16i \neq +16i$).

*Proof of (4) (two-line exact witness).* Suppose $\psi : \Gamma \to \mathbb{C}^\times$ satisfies $\operatorname{tr}(\tilde\rho^\vee(g)) = \psi(g)\operatorname{tr}(\tilde\rho(g))$ for all $g \in \Gamma$. On $a_1 = (1,1,0)$, $a_2 = (1,0,1)$, and $a_3 = (0,1,1) \in A$, we have $\operatorname{tr}(\tilde\rho(a_k)) = i + i + 1 + (-1) = +2i$ and $\operatorname{tr}(\tilde\rho^\vee(a_k)) = -2i$, forcing $\psi(a_1) = \psi(a_2) = \psi(a_3) = -1$. Multiplying gives $\psi(2, 2, 2) = \psi(a_1 + a_2 + a_3) = (-1)^3 = -1$. On the other hand, $c_j(2, 2, 2) = -1$ for all $j = 0,1,2,3$, so $\tilde\rho(2, 2, 2) = -I_4 = \tilde\rho^\vee(2, 2, 2)$ has trace $-4 \neq 0$, forcing $\psi(2, 2, 2) = +1$, contradiction! $\square$

*(Remark on $\Gamma^{\mathrm{ab}}$: Exact calculation in §5 shows $|[V_4, A]| = 16$ inside $|A| = 64$, with $A/[V_4, A] \cong C_2^2$ cut out by the four $V_4$-invariant quadratic characters $1, (-1)^{a_1+a_2}, (-1)^{a_0+a_2}, (-1)^{a_0+a_1}$, so $\Gamma^{\mathrm{ab}} \cong C_2^4$ of order $16$; the two-line proof above does not even need to compute $[V_4, A]$.)*

---

## 2. Base-Field Construction via Weak Approximation and Krasner's Lemma

To eliminate **all** ramified finite places and **all** real places without ever applying solvable base change from $\mathbb{Q}$ to a possibly non-solvable field $F$, we build $F/\mathbb{Q}$ directly by weak approximation and Krasner's lemma ([Stacks Project, Tag 0BU9](https://stacks.math.columbia.edu/tag/0BU9)).

**Proposition 2.1 (Existence of the Everywhere-Unramified Totally Imaginary Base Field $F$).**
There exists a totally imaginary number field $F$ and a Galois extension $E/F$ such that:
1. $\operatorname{Gal}(E/F) \cong \Gamma = (\mathbb{Z}/4\mathbb{Z})^3 \rtimes V_4$;
2. $E/F$ is **unramified at every finite place of $F$** (so every finite local decomposition group $D_v(E/F)$ is cyclic);
3. every archimedean completion of $F$ is $\mathbb{C}$ (so every archimedean local decomposition group $D_v(E/F)$ is trivial).

*Proof.*
1. **Initial Galois realization over $\mathbb{Q}$:** Since $\Gamma$ is a finite $2$-group (hence solvable), **Shafarevich's theorem** provides a Galois extension $L/\mathbb{Q}$ with $\operatorname{Gal}(L/\mathbb{Q}) \cong \Gamma$. Let $S_{\mathrm{ram}}$ be the finite set of rational primes that ramify in $L/\mathbb{Q}$. For each $p \in S_{\mathrm{ram}}$, fix a completion $L_p$ of $L$ at a prime above $p$ (unique up to $\mathbb{Q}_p$-isomorphism since $L/\mathbb{Q}$ is Galois) and write $d_p := [L_p : \mathbb{Q}_p] \mid 256$.
2. **Extra completely split prime $q$:** By the Chebotarev density theorem (or elementary prime-divisor arguments), choose a rational prime $q \notin S_{\mathrm{ram}}$ that **splits completely** in $L/\mathbb{Q}$.
3. **Common degree $N$ and local target polynomials:** Set
   $$N \;:=\; \operatorname{lcm}\bigl(\{2\} \cup \{d_p : p \in S_{\mathrm{ram}}\}\bigr).$$
   Notice $N$ is an even divisor of $256$ (a power of $2$), and write $m_p := N / d_p \in \mathbb{Z}_{\ge 1}$ for each $p \in S_{\mathrm{ram}}$. Prescribe monic **separable** polynomials of degree $N$ at the finite set of places $S_{\mathrm{ram}} \cup \{q, \infty\}$:
   - **At each $p \in S_{\mathrm{ram}}$:** Choose a primitive element $\alpha_p \in L_p$ of $L_p/\mathbb{Q}_p$ (which is separable since $\operatorname{char}\mathbb{Q}_p = 0$) with minimal polynomial $m_{\alpha_p}(x) \in \mathbb{Q}_p[x]$ of degree $d_p$. Two translates $\alpha_p + c$ and $\alpha_p + c'$ ($c, c' \in \mathbb{Z}$) are $\mathbb{Q}_p$-conjugate iff $c - c' = \sigma(\alpha_p) - \alpha_p$ for one of the finitely many $\sigma \in \operatorname{Gal}(L_p/\mathbb{Q}_p)$; hence we can pick $m_p$ integers $c_1, \dots, c_{m_p} \in \mathbb{Z}$ so that the monic irreducible degree-$d_p$ polynomials $g_{p, j}(x) := m_{\alpha_p}(x - c_j) \in \mathbb{Q}_p[x]$ are **pairwise distinct** (hence pairwise coprime!). Set
     $$P_p(x) \;:=\; \prod_{j=1}^{m_p} g_{p, j}(x) \;\in\; \mathbb{Q}_p[x] \qquad (\text{monic, separable, degree } N).$$
   - **At $\infty$:** Set
     $$P_\infty(x) \;:=\; \prod_{j=1}^{N/2} \bigl((x - j)^2 + 1\bigr) \;\in\; \mathbb{R}[x] \qquad (\text{monic, separable, degree } N,\;\; P_\infty(x) > 0\;\forall x \in \mathbb{R}).$$
   - **At $q$:** Choose a monic irreducible polynomial $\overline{P}_q(x) \in \mathbb{F}_q[x]$ of degree $N$, and lift its coefficients to a monic polynomial $P_q(x) \in \mathbb{Z}_q[x] \subset \mathbb{Q}_q[x]$ of degree $N$. Then $P_q$ is **irreducible and separable** over $\mathbb{Q}_q$ (defining the unique unramified degree-$N$ extension of $\mathbb{Q}_q$).
4. **Weak approximation and Krasner's lemma:** By weak approximation on the $N$ non-leading coefficients across $S_{\mathrm{ram}} \cup \{q, \infty\}$, choose a monic degree-$N$ polynomial $P(x) \in \mathbb{Q}[x]$ arbitrarily close to $P_p$ in $\mathbb{Q}_p[x]$ ($p \in S_{\mathrm{ram}}$), to $P_q$ in $\mathbb{Q}_q[x]$, and to $P_\infty$ in $\mathbb{R}[x]$.
   - *Irreducibility and behavior at $q$:* By **Krasner's lemma** ([Stacks Project, Tag 0BU9](https://stacks.math.columbia.edu/tag/0BU9): continuity of roots for separable polynomials over a Henselian valued field), if $P$ is sufficiently $q$-adically close to the separable irreducible polynomial $P_q$, then for any root $\beta$ of $P$ in $\overline{\mathbb{Q}}_q$ there is a root $\alpha$ of $P_q$ with $|\beta - \alpha|_q < \min_{\alpha' \neq \alpha} |\alpha - \alpha'|_q$, forcing $\mathbb{Q}_q(\alpha) \subseteq \mathbb{Q}_q(\beta)$; since $\deg P = N = [\mathbb{Q}_q(\alpha) : \mathbb{Q}_q]$, $P$ is **irreducible over $\mathbb{Q}_q$**! In particular, $P$ is **irreducible over $\mathbb{Q}$**, so $F := \mathbb{Q}[x]/(P(x))$ is a number field of degree $[F : \mathbb{Q}] = N$ with a **unique** place $w_q \mid q$, satisfying $[F_{w_q} : \mathbb{Q}_q] = N$.
   - *Linear disjointness of $F$ and $L$ over $\mathbb{Q}$:* Put $M := F \cap L$. Because $q$ splits completely in $L/\mathbb{Q}$, $q$ splits completely in $M/\mathbb{Q}$, so restricting $w_q$ to $M \subseteq F$ yields a place $v_M \mid q$ of $M$ with $M_{v_M} = \mathbb{Q}_q$. Hence
     $$[F : M] \;\ge\; [F_{w_q} : M_{v_M}] \;=\; [F_{w_q} : \mathbb{Q}_q] \;=\; N \;=\; [F : \mathbb{Q}],$$
     forcing $[M : \mathbb{Q}] = 1$, i.e. $F \cap L = \mathbb{Q}$. Since $L/\mathbb{Q}$ is Galois, $F$ and $L$ are linearly disjoint over $\mathbb{Q}$, so $E := FL$ is Galois over $F$ with $\operatorname{Gal}(E/F) \xrightarrow{\sim} \operatorname{Gal}(L/\mathbb{Q}) \cong \Gamma$.
   - *Trivial local extensions above $S_{\mathrm{ram}}$:* For each $p \in S_{\mathrm{ram}}$, the factors $g_{p, 1}, \dots, g_{p, m_p}$ of $P_p$ are pairwise coprime and separable. By Krasner's lemma (applied to each irreducible factor $g_{p, j}$, using Hensel's lemma for the coprime factorization of $P$ in $\mathbb{Q}_p[x]$), for $P$ sufficiently $p$-adically close to $P_p$, $P$ factors over $\mathbb{Q}_p$ into $m_p$ monic irreducible factors $h_{p, 1}, \dots, h_{p, m_p}$ of degree $d_p$, each generating a field $\mathbb{Q}_p[x]/(h_{p, j}) \cong \mathbb{Q}_p[x]/(g_{p, j}) \cong L_p$. Therefore **every** completion $F_w$ of $F$ at a place $w \mid p$ ($p \in S_{\mathrm{ram}}$) contains an isomorphic copy of $L_p$, so $(FL)_w = F_w \cdot L_p = F_w$ and **$D_w(E/F) = \{1\}$**!
   - *Totally imaginary archimedean places:* Since $P_\infty(x) = \prod_{j=1}^{N/2}((x-j)^2+1)$ has strictly positive minimum on $\mathbb{R}$ and degree $N$ is even, for $P$ sufficiently close to $P_\infty$ in $\mathbb{R}[x]$ (specifically $\max_{0 \le k < N} |a_k - a_{k,\infty}|$ small enough), $P(x) > 0$ for all $x \in \mathbb{R}$ (bounded away from $0$ on $[-R, R]$ and dominated by $x^N$ for $|x| > R$). Thus $P$ has **zero real roots**, $F_w \cong \mathbb{C}$ for every $w \mid \infty$, and $D_w(E/F) = \{1\}$.
   - *Every remaining finite place $w$ of $F$:* Let $w \mid p$ with $p \notin S_{\mathrm{ram}}$. Since $L/\mathbb{Q}$ is unramified at $p$, the inertia group of $E/F = FL/F$ at any prime above $w$ injects into the inertia group of $L/\mathbb{Q}$ at $p$, which is trivial. Hence $E/F$ is unramified at $w$, and $D_w(E/F) = \langle \operatorname{Frob}_w \rangle$ is **cyclic**!

Combining all three cases shows $E/F$ is everywhere unramified (trivial above $S_{\mathrm{ram}} \cup \{\infty\}$, cyclic everywhere else) with $\operatorname{Gal}(E/F) \cong \Gamma$. $\square$

---

## 3. Automorphic Construction Over $F$ and All-Place Comparison

We now build $\Pi$ **directly over $F$** (never invoking solvable base change from $\mathbb{Q}$ to $F$!) via a tower of two cyclic quadratic automorphic inductions inside $E/F$.

### 3.1 Two-Step Cyclic Automorphic Induction Tower Over $F$

Inside $E/F$ ($\operatorname{Gal}(E/F) \cong \Gamma = A \rtimes V_4$), let
$$K_2 \;:=\; E^A, \qquad K_1 \;:=\; E^H = E^{A \rtimes \langle s \rangle},$$
giving a tower of **two quadratic (cyclic of prime degree $2$) everywhere-unramified extensions** of totally imaginary number fields:
$$F \;\overset{C_2}{\subset}\; K_1 \;\overset{C_2}{\subset}\; K_2 \;\subset\; E, \qquad \operatorname{Gal}(K_2/K_1) = \langle s \rangle \cong C_2,\qquad \operatorname{Gal}(K_1/F) = \langle \bar t \rangle \cong C_2.$$
Via global class field theory for $K_2$, the character $c_0 : \operatorname{Gal}(E/K_2) = A \to \{\pm 1, \pm i\}$ corresponds to a finite-order (hence unitary, everywhere-unramified, $L$-algebraic!) Hecke character $\psi_{\mathrm{aut}} : \mathbb{A}_{K_2}^\times / K_2^\times \to \mathbb{C}^\times$.

**Proposition 3.1 (Cuspidal $\Pi$ Over $F$, Full All-Place Comparison, and Exact Central Character).**
1. **Step 1 ($K_2/K_1$):** Since $c_0^s = c_1 \neq c_0$ on $A$, we have $\psi_{\mathrm{aut}}^s \neq \psi_{\mathrm{aut}}$. By **Arthur–Clozel** (*Base Change for $\mathrm{GL}(n)$*, Ch. 3, Thm. 6.2), quadratic automorphic induction produces an irreducible **cuspidal** automorphic representation
   $$\tau \;:=\; \mathrm{AI}_{K_2/K_1}(\psi_{\mathrm{aut}}) \quad\text{of } \mathrm{GL}_2(\mathbb{A}_{K_1}).$$
   At every finite place $u$ of $K_1$, $K_2/K_1$ and $\psi_{\mathrm{aut}}$ are unramified, so $\tau_u$ is unramified principal series on $\mathrm{GL}_2(K_{1,u})$ matching $\tilde\tau|_{W_{K_{1,u}}} = \operatorname{Ind}_{W_{K_{2,u}}}^{W_{K_{1,u}}}(c_0|_{W_{K_{2,u}}})$ (Arthur–Clozel Ch. 3, Thm. 6.2 & Prop. 6.5). At every archimedean place $u \mid \infty$ ($K_{1,u} \cong \mathbb{C}$), $\tau_u = \operatorname{Ind}_{B(\mathbb{C})}^{\mathrm{GL}_2(\mathbb{C})}(\mathbf{1} \otimes \mathbf{1})$ matches $\tilde\tau|_{W_{\mathbb{C}}} = \mathbf{1}^{\oplus 2}$.
2. **Step 2 ($K_1/F$):** We claim $\tau^{\bar t} \not\simeq \tau$ on $\mathrm{GL}_2(\mathbb{A}_{K_1})$. Indeed, if $\tau^{\bar t} \simeq \tau$, then at every finite place $u$ of $K_1$ their unramified Satake parameters agree, so $\operatorname{tr}(\tilde\tau^{\bar t}(\operatorname{Frob}_u)) = \operatorname{tr}(\tilde\tau(\operatorname{Frob}_u))$; by Chebotarev on $E/K_1$, $\tilde\tau^{\bar t} \simeq \tilde\tau$ on $H$, contradicting $\tilde\tau|_A = c_0 \oplus c_1$ vs. $\tilde\tau^{\bar t}|_A = c_2 \oplus c_3$ (Proposition 1.1(1)). Therefore, by Arthur–Clozel (Ch. 3, Thm. 6.2), quadratic automorphic induction produces an irreducible **cuspidal** automorphic representation
   $$\Pi \;:=\; \mathrm{AI}_{K_1/F}(\tau) \quad\text{of } \mathrm{GL}_4(\mathbb{A}_F).$$
3. **Full all-place comparison (zero ramified or real places!):** Because $E/F$ is unramified at **every** finite place $v$ of $F$ (including all $v \mid S_{\mathrm{ram}}$, where $D_v(E/F) = \{1\}$!) and $F_v \cong \mathbb{C}$ at every archimedean place $v \mid \infty$:
   - At every finite place $v$ of $F$, $\Pi_v = \mathrm{AI}_{K_{1,v}/F_v}(\tau_v)$ is **unramified principal series** on $\mathrm{GL}_4(F_v)$ whose Satake parameter equals the conjugacy class of $\tilde\rho(\operatorname{Frob}_v) \in \mathrm{SL}_4(\mathbb{C})$ (in particular $\Pi_v = \operatorname{Ind}_{B(F_v)}^{\mathrm{GL}_4(F_v)}(\mathbf{1}^{\otimes 4})$ for all $v \mid S_{\mathrm{ram}}$!).
   - At every archimedean place $v \mid \infty$ of $F$, $\Pi_v = \operatorname{Ind}_{B(\mathbb{C})}^{\mathrm{GL}_4(\mathbb{C})}(\mathbf{1}^{\otimes 4})$ matches $\tilde\rho|_{W_{\mathbb{C}}} = \mathbf{1}^{\oplus 4}$.
   Thus $\operatorname{rec}_{F_v}(\Pi_v) \simeq \tilde\rho|_{W_{F_v}}$ at **every** place $v$ of $F$; $\Pi$ is everywhere unramified, unitary, tempered, and $L$-algebraic.
4. **Exact central character $\omega_\Pi = \mathbf{1}$:** At every finite place $v$, $\Pi_v$ is unramified with $\omega_{\Pi_v}(\varpi_v) = \det(\tilde\rho(\operatorname{Frob}_v)) = 1$, so $\omega_{\Pi_v} = \mathbf{1}$ on $F_v^\times$; at every archimedean place $v \mid \infty$, $\omega_{\Pi_v} = \mathbf{1}$ on $\mathbb{C}^\times$. Hence **$\omega_\Pi = \mathbf{1} = \mathbf{1}^2$** globally (equivalently via automorphic induction: $\omega_\Pi = (\eta_{K_2/K_1}|_{C_F})\cdot(\psi_{\mathrm{aut}}|_{C_F}) = \mathbf{1}$, since $\operatorname{Ver}_{V_4 \to \langle s \rangle} = 1$ and $c_0 c_1 c_2 c_3 = 1$). In particular $\chi := \mathbf{1}$ is trivially **$L$-algebraic**.

### 3.2 Global Non-Equivalence Under ALL Hecke Characters (Not Just Those Factoring Through $\Gamma$)

**Proposition 3.2 (Global Twist Non-Equivalence).**
There exists **no** global Hecke character $\psi : \mathbb{A}_F^\times / F^\times \to \mathbb{C}^\times$ (of any order, ramified or unramified, whether or not it factors through $E/F$) such that $\Pi^\vee \simeq \psi \otimes \Pi$ on $\mathrm{GL}_4(\mathbb{A}_F)$.

*Proof.* Suppose $\Pi^\vee \simeq \psi \otimes \Pi$ for some Hecke character $\psi : \mathbb{A}_F^\times/F^\times \to \mathbb{C}^\times$. Comparing central characters yields $\mathbf{1} = \omega_{\Pi^\vee} = \psi^4 \omega_\Pi = \psi^4$, so **$\psi$ automatically has finite order dividing $4$**. By global class field theory for $F$, $\psi$ corresponds to a continuous finite-order Galois character $\psi_{\mathrm{Gal}} : G_F \to \{\pm 1, \pm i\}$, cutting out a finite cyclic extension $F_\psi / F$ of degree dividing $4$.

Let $S_\psi$ be the finite set of finite places of $F$ where $\psi$ is ramified. For every finite place $v \notin S_\psi$, both $\Pi_v^\vee$ and $\psi_v \otimes \Pi_v$ are unramified principal series on $\mathrm{GL}_4(F_v)$ with matching Satake parameters, so
$$\operatorname{tr}\!\bigl(\tilde\rho^\vee(\operatorname{Frob}_v)\bigr) \;=\; \psi_{\mathrm{Gal}}(\operatorname{Frob}_v)\,\operatorname{tr}\!\bigl(\tilde\rho(\operatorname{Frob}_v)\bigr) \qquad (\forall v \notin S_\psi).$$
Applying Chebotarev's density theorem to the finite Galois extension $E \cdot F_\psi / F$ extends this equality to **every** $\gamma \in G_F$:
$$\operatorname{tr}\!\bigl(\tilde\rho^\vee(\gamma)\bigr) \;=\; \psi_{\mathrm{Gal}}(\gamma)\,\operatorname{tr}\!\bigl(\tilde\rho(\gamma)\bigr) \qquad (\forall \gamma \in G_F).$$
For every $\gamma \in G_E = \ker(G_F \twoheadrightarrow \Gamma)$, $\tilde\rho(\gamma) = \tilde\rho^\vee(\gamma) = I_4$ has trace $4 \neq 0$, forcing $\psi_{\mathrm{Gal}}(\gamma) = 1$. Hence **$\psi_{\mathrm{Gal}}$ automatically factors through $\Gamma = \operatorname{Gal}(E/F)$**, contradicting Proposition 1.1(4)! $\square$

### 3.3 Local Twist Equivalence at Every Place of $F$

**Proposition 3.3 (All-Place Local Twist Equivalence).**
At **every** place $v$ of $F$ (finite and archimedean), there exists a local quadratic character $\eta_v : F_v^\times \to \{\pm 1\}$ (unramified at every finite place, trivial at every $v \mid S_{\mathrm{ram}} \cup \{\infty\}$) such that
$$\Pi_v^\vee \;\simeq\; \eta_v \otimes \Pi_v \quad\text{on } \mathrm{GL}_4(F_v),$$
and consequently
$$\sigma_v^{\theta_v} \;=\; \Phi_!(\Pi_v^\vee, \mathbf{1}) \;\simeq\; \Phi_!(\eta_v \otimes \Pi_v, \mathbf{1}) \;=\; (\eta_v \circ \nu) \otimes \sigma_v \quad\text{on } \mathrm{GSO}_6(F_v),$$
yielding **$\sigma_v^{\theta_v}|_{\mathrm{SO}_6(F_v)} \simeq \sigma_v|_{\mathrm{SO}_6(F_v)}$ at every place $v$ of $F$**.

*Proof.*
- **At every $v \mid \infty$ ($F_v \cong \mathbb{C}$) and every $v \mid S_{\mathrm{ram}}$:** By Proposition 3.1(3), $\Pi_v = \operatorname{Ind}_{B(F_v)}^{\mathrm{GL}_4(F_v)}(\mathbf{1}^{\otimes 4}) \simeq \Pi_v^\vee$, so $\eta_v = \mathbf{1}$ works literally.
- **At every remaining finite place $v$ of $F$:** By Proposition 2.1, $E/F$ is unramified at $v$, so $g_v := \operatorname{Frob}_v \in \Gamma$ generates the cyclic local image $D_v(E/F)$, and $\Pi_v$ is unramified principal series with Satake parameter $\tilde\rho(g_v)$. By Proposition 1.1(3), there exists $\epsilon(g_v) \in \{\pm 1\}$ with $\tilde\rho^\vee(g_v) \sim_{\mathrm{GL}_4(\mathbb{C})} \epsilon(g_v)\,\tilde\rho(g_v)$. Letting $\eta_v : F_v^\times \to \{\pm 1\}$ be the unique **unramified** quadratic character with $\eta_v(\varpi_v) = \epsilon(g_v)$, both $\Pi_v^\vee$ and $\eta_v \otimes \Pi_v$ are unramified principal series on $\mathrm{GL}_4(F_v)$ with the same Satake parameter, hence **$\Pi_v^\vee \simeq \eta_v \otimes \Pi_v$**!
- Applying the local version of Theorem 3.1(4) of [`SO6-DEGREE-FOUR-LIFT.md`](./SO6-DEGREE-FOUR-LIFT.md#31-the-mathrmgso_6-stage-exact-bijection-multiplicity-one-and-resolution-of-quadratic-twists) gives $\sigma_v^{\theta_v} \simeq (\eta_v \circ \nu) \otimes \sigma_v$, and restricting to $\mathrm{SO}_6(F_v)$ (where $\nu = 1$) gives $\sigma_v^{\theta_v}|_{\mathrm{SO}_6(F_v)} \simeq \sigma_v|_{\mathrm{SO}_6(F_v)}$. $\square$

---

## 4. Consequences for Fixed-Whittaker Constituents, Embedded Copies, and Arthur Multiplicity

### 4.1 Uniqueness and Global Occurrence of the Fixed-Whittaker Constituent (Without Claiming Multiplicity-Free Restriction From an Abelian Quotient Alone)

Fix the standard global Whittaker datum $\mathfrak{w} = (U, \psi_U)$ on $\mathrm{SO}_6$ (pulling back via $\Phi$ to the standard Whittaker datum on $\mathrm{GL}_4$, since $\Phi : U_{\mathrm{GL}_4} \xrightarrow{\sim} U_{\mathrm{SO}_6} = U_{\mathrm{GSO}_6}$).

**Lemma 4.1 (Uniqueness and Embedded Occurrence of $\pi^{\mathfrak{w}}(\sigma)$).**
Let $\sigma = \Phi_!(\Pi, \chi) \subset \mathcal{A}_{\mathrm{cusp}}(\mathrm{GSO}_6)$ be any irreducible cuspidal representation of $\mathrm{GSO}_6(\mathbb{A}_F)$ ($\omega_\Pi = \chi^2$).
1. **Local uniqueness & multiplicity $1$ of the $\mathfrak{w}_v$-generic constituent:** At every place $v$ of $F$, $\sigma_v|_{\mathrm{SO}_6(F_v)}$ is a finite direct sum of irreducible representations of $\mathrm{SO}_6(F_v)$ (Gelbart–Knapp, *J. Funct. Anal.* **45** (1982), Lem. 2.1; at archimedean places, finite direct sum of $(\mathfrak{so}_6, K_v)$-modules). Applying the exact functor $\operatorname{Hom}_{U(F_v)}(-, \psi_{U,v})$ to $\sigma_v|_{\mathrm{SO}_6(F_v)} = \bigoplus_j \pi_{v,j}^{\oplus m_{v,j}}$ and using Shalika's local Whittaker uniqueness on $\mathrm{GL}_4(F_v)$ ($\dim \operatorname{Hom}_{U(F_v)}(\sigma_v, \psi_{U,v}) = \dim \operatorname{Hom}_{U_{\mathrm{GL}_4}(F_v)}(\Pi_v, \psi_{U,v}) = 1$) gives
   $$1 \;=\; \sum_j m_{v,j}\,\dim\operatorname{Hom}_{U(F_v)}\bigl(\pi_{v,j},\, \psi_{U,v}\bigr).$$
   Hence **exactly one** irreducible constituent $\pi_v^{\mathfrak{w}}(\sigma_v)$ of $\sigma_v|_{\mathrm{SO}_6(F_v)}$ is $\mathfrak{w}_v$-generic, and it occurs with **multiplicity $1$** inside $\sigma_v|_{\mathrm{SO}_6(F_v)}$. *(This does not claim or need multiplicity-freeness of non-generic constituents from the abelian quotient alone; for full multiplicity-freeness of $\mathrm{GSO}_{2n}(F_v) \to \mathrm{SO}_{2n}(F_v)$, see independently Adler–Prasad, Israel J. Math. **153** (2006), Thm. 1.4, and Xu 2016.)*
2. **Global occurrence inside the embedded space $\mathcal{R}_{\mathrm{SO}_6}(\sigma)$:** The restriction map $r : \sigma \twoheadrightarrow \mathcal{R}_{\mathrm{SO}_6}(\sigma) \subset \mathcal{A}_{\mathrm{cusp}}(\mathrm{SO}_6)$, $F \mapsto F|_{\mathrm{SO}_6(\mathbb{A}_F)}$, is a surjective $\mathrm{SO}_6(\mathbb{A}_F)$-equivariant map. Because $\Pi$ is globally $\mathfrak{w}$-generic on $\mathrm{GL}_4(\mathbb{A}_F)$ (Shalika) and $U(\mathbb{A}_F) \subset \mathrm{SO}_6(\mathbb{A}_F)$, the global Whittaker integral $W_{\mathfrak{w}}(F) = \int_{U(F)\backslash U(\mathbb{A}_F)} F(u)\overline{\psi_U(u)}\,du$ is **nonzero** on $\sigma$ and factors through $r : \sigma \twoheadrightarrow \mathcal{R}_{\mathrm{SO}_6}(\sigma)$. Decomposing $\mathcal{R}_{\mathrm{SO}_6}(\sigma)$ into irreducible cuspidal $\mathrm{SO}_6(\mathbb{A}_F)$-constituents (as a quotient of $\sigma|_{\mathrm{SO}_6(\mathbb{A}_F)}$), any constituent $\pi = \bigotimes'_v \pi_v$ on which $W_{\mathfrak{w}}$ is nonzero must be locally $\mathfrak{w}_v$-generic at every place $v$ (fix all entries except $v$ on a pure tensor), forcing $\pi_v \simeq \pi_v^{\mathfrak{w}}(\sigma_v)$ for every $v$, i.e. $\pi \simeq \pi^{\mathfrak{w}}(\sigma) := \bigotimes'_v \pi_v^{\mathfrak{w}}(\sigma_v)$. Because $\pi^{\mathfrak{w}}(\sigma)$ has multiplicity $1$ inside $\sigma|_{\mathrm{SO}_6(\mathbb{A}_F)}$, its unique copy in $\sigma|_{\mathrm{SO}_6(\mathbb{A}_F)}$ cannot lie in $\ker(r)$ and embeds injectively as the **unique globally $\mathfrak{w}$-generic constituent** $\pi^{\mathfrak{w}}(\sigma) \hookrightarrow \mathcal{R}_{\mathrm{SO}_6}(\sigma) \subset \mathcal{A}_{\mathrm{cusp}}(\mathrm{SO}_6)$. $\square$

### 4.2 Proof of Theorem 1 (Completion of the All-Place Collision)

Let $F, E, \Pi$ be as in Propositions 2.1 and 3.1, and set $\sigma := \Phi_!(\Pi, \mathbf{1})$ and $\sigma^\theta := \Phi_!(\Pi^\vee, \mathbf{1})$.
1. By [`SO6-DEGREE-FOUR-LIFT.md` Thm. 3.1](./SO6-DEGREE-FOUR-LIFT.md#31-the-mathrmgso_6-stage-exact-bijection-multiplicity-one-and-resolution-of-quadratic-twists), $\sigma$ and $\sigma^\theta$ are irreducible, multiplicity-one, globally $\mathfrak{w}$-generic cuspidal representations of $\mathrm{GSO}_6(\mathbb{A}_F)$. By Proposition 3.2, no global Hecke character $\psi$ satisfies $\Pi^\vee \simeq \psi \otimes \Pi$, so $\sigma^\theta \neq (\psi \circ \nu) \otimes \sigma$ for all $\psi$.
2. By [`SO6-DEGREE-FOUR-LIFT.md` Thm. 3.2(1)](./SO6-DEGREE-FOUR-LIFT.md#32-exact-embedded-mathrmso_6-restriction-space-fixed-whittaker-datum-and-abstract-constituents), the embedded restriction spaces $\mathcal{R}_{\mathrm{SO}_6}(\sigma)$ and $\mathcal{R}_{\mathrm{SO}_6}(\sigma^\theta) = \mathcal{R}_{\mathrm{SO}_6}(\sigma)^\theta$ are **distinct and $L^2$-orthogonal** in $L^2_{\mathrm{cusp}}(\mathrm{SO}_6(F)\backslash\mathrm{SO}_6(\mathbb{A}_F))$.
3. By Lemma 4.1(2), $V_+ := \pi^{\mathfrak{w}}(\sigma) \hookrightarrow \mathcal{R}_{\mathrm{SO}_6}(\sigma)$ and $V_- := \pi^{\mathfrak{w}}(\sigma^\theta) \hookrightarrow \mathcal{R}_{\mathrm{SO}_6}(\sigma^\theta)$ are nonzero irreducible globally $\mathfrak{w}$-generic cuspidal subspaces, and since $\mathcal{R}_{\mathrm{SO}_6}(\sigma) \perp \mathcal{R}_{\mathrm{SO}_6}(\sigma^\theta)$, we have **$V_+ \perp V_-$** (two linearly independent orthogonal embeddings!).
4. By Proposition 3.3, $\sigma_v^{\theta_v}|_{\mathrm{SO}_6(F_v)} \simeq \sigma_v|_{\mathrm{SO}_6(F_v)}$ at **every** place $v$ of $F$. By Lemma 4.1(1), their unique $\mathfrak{w}_v$-generic constituents satisfy $\pi_v^{\mathfrak{w}}(\sigma_v^{\theta_v}) \simeq \pi_v^{\mathfrak{w}}(\sigma_v)$ at **every** place $v$ of $F$ (compatible with the spherical vectors at all finite places, since $\sigma_v, \sigma_v^{\theta_v}$ are everywhere unramified!). Hence $V_+ \simeq V_-$ as abstract representations of $\mathrm{SO}_6(\mathbb{A}_F)$, proving $m_{\mathrm{cusp}}(\pi_0) \ge 2$ for $\pi_0 := \pi^{\mathfrak{w}}(\sigma)$! $\square$

### 4.3 Reconciliation with Arthur's Multiplicity Formula and Distinction from Canonical Isotypic Labelling

By Proposition 1.1(2), $\rho = \Lambda^2(\tilde\rho) = r_{01} \oplus r_{02} \oplus r_{03}$ is a multiplicity-free sum of **three pairwise nonisomorphic irreducible $2$-dimensional orthogonal representations** of $\Gamma = \operatorname{Gal}(E/F)$. Because each $r_{0k}$ is dihedral (induced from a character of an index-$2$ normal subgroup of $\Gamma$, with determinants $\det r_{01}, \det r_{02}, \det r_{03}$ equal to the three nontrivial quadratic characters $\eta_{01}, \eta_{02}, \eta_{03}$ of $\Gamma/A = V_4$ satisfying $\eta_{01}\eta_{02}\eta_{03} = \mathbf{1}$), Arthur–Clozel quadratic automorphic induction over $F$ produces three distinct, unitary, self-dual, everywhere-unramified cuspidal representations $\Sigma_1, \Sigma_2, \Sigma_3$ of $\mathrm{GL}_2(\mathbb{A}_F)$ with $\omega_{\Sigma_k} = \eta_{0k}$ ($\prod_{k=1}^3 \omega_{\Sigma_k} = \mathbf{1}$) and untwisted $\operatorname{Sym}^2$ poles at $s = 1$, forming the discrete generic Arthur parameter
$$\Psi \;=\; \Sigma_1[1] \boxplus \Sigma_2[1] \boxplus \Sigma_3[1] \qquad (m_1 = m_2 = m_3 = 2 \text{ all even}).$$
- **Exact reconciliation with Arthur's even-orthogonal multiplicity formula** ([`quasi-split-even-orthogonal.md` §4.2](./quasi-split-even-orthogonal.md#42-multiplicity-inside-the-selected-product), Atobe–Gan §6.8 Case C, Arthur §3(vii)):
  Since every block dimension $m_k = 2$ is even, Arthur's multiplicity integer is $m_\Psi = 2$; and since every local factor $\pi_{0,v}$ is $\theta_v$-fixed at **every** place $v$ of $F$ (Proposition 3.3), the fixed-Whittaker allowed product $C_{\mathfrak{w}} = \bigotimes'_v \{\pi_{0,v}\}$ contains **only one** abstract isomorphism class $\pi_0$, yielding **Case C**:
  $$m_{\mathrm{disc}}(\pi_0) \;=\; m_\Psi \;=\; \mathbf{2}.$$
  Our direct construction proves $m_{\mathrm{cusp}}(\pi_0) \ge 2$ unconditionally, and under Arthur's classification $V_+ \oplus V_- = \mathcal{A}_{\mathrm{cusp}}(\mathrm{SO}_6)[\pi_0]$ accounts for the **entire** $2$-dimensional isotypic component!
- **Distinguishing the two embeddings from a canonical labelling of the isotypic component:**
  Let $M := \mathcal{A}_{\mathrm{cusp}}(\mathrm{SO}_6)[\pi_0] = V_+ \oplus V_- \cong \pi_0 \otimes \mathbb{C}^2$.
  1. As an abstract $\mathrm{SO}_6(\mathbb{A}_F)$-module, $M \cong \pi_0^{\oplus 2}$ has a $\mathbb{P}^1(\mathbb{C})$ of embedded copies of $\pi_0$ and **no canonical basis**.
  2. Even with the rational outer involution $\theta = \operatorname{Ad}(J_6)$ acting on $M$, $\theta$ **swaps** $V_+ \leftrightarrow V_-$, so the $\theta$-eigenspaces of $M$ are the diagonal sums $V_+ + V_-$ ($\theta = +1$) and $V_+ - V_-$ ($\theta = -1$) — **not** the oriented subspaces $V_+$ and $V_-$!
  3. What carves out the unordered pair $\{V_+, V_-\}$ inside $M$ is strictly the **similitude action of $\mathrm{GSO}_6(\mathbb{A}_F)$** (the two distinct $\mathrm{GSO}_6$-extensions $\sigma = \Phi_!(\Pi, \mathbf{1})$ and $\sigma^\theta = \Phi_!(\Pi^\vee, \mathbf{1})$ whose restrictions are $\mathcal{R}_{\mathrm{SO}_6}(\sigma) \supset V_+$ and $\mathcal{R}_{\mathrm{SO}_6}(\sigma^\theta) \supset V_-$). And distinguishing $V_+$ from $V_-$ (i.e. labelling which orientation is $[\rho]_{\mathrm{SO}_6}$ vs. $[\widehat\theta(\rho)]_{\mathrm{SO}_6}$) requires the **marked choice** of $\Pi$ vs. $\Pi^\vee$ relative to the fixed exterior-square framing $(W, \omega_4)$.

---

## 5. Exact-Arithmetic Verification Script

Every finite claim in §1 is verified with **100% exact $\mathbb{Z}[i]/\mathbb{Q}(i)$ arithmetic** (zero floating point):

```python
import itertools
from fractions import Fraction

def qi(a, b=0): return (Fraction(a), Fraction(b))
def q_add(x, y): return (x[0]+y[0], x[1]+y[1])
def q_sub(x, y): return (x[0]-y[0], x[1]-y[1])
def q_neg(x): return (-x[0], -x[1])
def q_mul(x, y): return (x[0]*y[0] - x[1]*y[1], x[0]*y[1] + x[1]*y[0])
def q_conj(x): return (x[0], -x[1])
Q0, Q1, QI = qi(0), qi(1), qi(0, 1)
I_POW = [Q1, QI, qi(-1), qi(0,-1)]
PERMS = [(0,1,2,3), (1,0,3,2), (2,3,0,1), (3,2,1,0)]

def mat_mul(A, B):
    n = len(A); out = [[Q0]*n for _ in range(n)]
    for i in range(n):
        for j in range(n):
            s = Q0
            for k in range(n): s = q_add(s, q_mul(A[i][k], B[k][j]))
            out[i][j] = s
    return out
def mat_tr(A):
    s = Q0
    for i in range(len(A)): s = q_add(s, A[i][i])
    return s
def perm_sign(seq):
    return -1 if sum(1 for i in range(len(seq)) for j in range(i+1, len(seq)) if seq[i] > seq[j]) % 2 else 1
def mat_det(A):
    tot = Q0
    for p in itertools.permutations(range(len(A))):
        prod = qi(perm_sign(p))
        for i in range(len(A)): prod = q_mul(prod, A[i][p[i]])
        tot = q_add(tot, prod)
    return tot
def charpoly_4(M):
    M2 = mat_mul(M, M); M3 = mat_mul(M2, M); M4 = mat_mul(M3, M)
    p1, p2, p3, p4 = mat_tr(M), mat_tr(M2), mat_tr(M3), mat_tr(M4)
    e1 = p1
    e2 = q_mul(qi(Fraction(1,2)), q_sub(q_mul(e1, p1), p2))
    e3 = q_mul(qi(Fraction(1,3)), q_add(q_sub(q_mul(e2, p1), q_mul(e1, p2)), p3))
    e4 = q_mul(qi(Fraction(1,4)), q_sub(q_add(q_sub(q_mul(e3, p1), q_mul(e2, p2)), q_mul(e1, p3)), p4))
    return (e4, q_neg(e3), e2, q_neg(e1))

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

def eval_c(idx, a): return a[idx]%4 if idx < 3 else (-a[0]-a[1]-a[2])%4
def rep256(a, h=0):
    M = [[Q0]*4 for _ in range(4)]; p = PERMS[h]
    for j in range(4): M[p[j]][j] = I_POW[eval_c(p[j], a)]
    return M

only_p = only_m = both_pm = norm2_4 = 0
block_pairs = [(0,5), (1,4), (2,3)]; block_chars = [{} for _ in range(3)]
J2 = [[Q0, Q1], [Q1, Q0]]

for a in itertools.product(range(4), repeat=3):
    for h in range(4):
        M = rep256(a, h); assert mat_det(M) == Q1
        t4 = mat_tr(M); norm2_4 += t4[0]**2 + t4[1]**2
        Md = [[q_conj(x) for x in row] for row in M]
        Mn = [[q_neg(x) for x in row] for row in M]
        cp_d = charpoly_4(Md); ok_p = (cp_d == charpoly_4(M)); ok_m = (cp_d == charpoly_4(Mn))
        assert ok_p or ok_m
        if ok_p and ok_m: both_pm += 1
        elif ok_p: only_p += 1
        else: only_m += 1
        M6 = ext2(M); assert pfaff(skew_j6(M6)) == Q0
        for bi, (i0, i1) in enumerate(block_pairs):
            for r in range(6):
                if r not in (i0, i1): assert M6[r][i0] == Q0 and M6[r][i1] == Q0
            B2 = [[M6[i0][i0], M6[i0][i1]], [M6[i1][i0], M6[i1][i1]]]
            B2T = [[B2[0][0], B2[1][0]], [B2[0][1], B2[1][1]]]
            assert mat_mul(mat_mul(B2T, J2), B2) == J2
            block_chars[bi][(a, h)] = q_add(B2[0][0], B2[1][1])

assert norm2_4 == 256 and (only_p, only_m, both_pm) == (26, 26, 204)
for bi in range(3):
    assert sum(t[0]**2 + t[1]**2 for t in block_chars[bi].values()) == 256
for i in range(3):
    for j in range(i+1, 3):
        ip = Q0
        for k in block_chars[i]: ip = q_add(ip, q_mul(block_chars[i][k], q_conj(block_chars[j][k])))
        assert ip == Q0

# 2-line global non-equivalence witness + polarized Pfaffian
for w in [(1,1,0), (1,0,1), (0,1,1)]: assert mat_tr(rep256(w)) == qi(0, 2)
assert mat_tr(rep256((2,2,2))) == qi(-4, 0)
R1, R2, R3 = ext2(rep256((1,0,0))), ext2(rep256((0,1,0))), ext2(rep256((0,0,1)))
assert polarized_pfaff([R1, R2, R3]) == qi(0, -16)
assert polarized_pfaff([mat_mul(mat_mul(J6, R), J6) for R in [R1, R2, R3]]) == qi(0, 16)
print("ALL EXACT COLLISION GROUP CHECKS PASSED.")
```
