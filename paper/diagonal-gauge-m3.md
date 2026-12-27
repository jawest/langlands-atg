# Diagonal Changes and Mod-2 Orbits on $E_3$ (and $E_{2^j-1}$)

**Companion note to:** `paper/addition-equivariant-atg.tex` (Appendix C, following commits `af2ffff`, `d925a08`, `1103de0`, and `d56c1aa` on `review/sym2-dichotomy`)  
**Exact replay script:** `paper/verify_diagonal_gauge_m3.py`  
**Scope:** *Modular flats only* (sufficient congruence certificates via Eto, Theorem 7.11). Sections 1–4 close the **entire rational diagonal family** on $\Psi_m$ and $\widehat{\Psi}_m$ for $m = 3$ and all $m = 2^j - 1$ ($j \ge 1$), including arbitrary final $\mathrm{GL}_d(\mathbb{F}_2)^4$-orbit changes. Section 5 closes the non-diagonal frame $P_{\mathrm{sd}}$ at $m = 3$. Sections 6–7 combine the $13|24$ and $14|23$ Clebsch–Gordan eigenvalues with **partial traces of $A$ and $A^2$** to prove a complete no-enlargement theorem for **all arbitrary rational paired changes $(P, P^{-\mathsf T}, Q, Q^{-\mathsf T})$ reaching $X_4$ directly** at $m = 3$. Section 8 extends partial traces and $\mathbb{F}_2$-ranks to paired changes reaching a **nonidentity mod-$2$ orbit representative $M \otimes N$**, eliminating $T_-$, the entire pairing plane $\Pi_3 \setminus \mathcal{U}_2^{(3)}$ (including $H_3 + J_3 + 2D_3$), and all unipotent classes of $(M, N)$ except Jordan type $(2,2) \times (2,2)$. Nothing here exhausts non-paired changes of $2$-adic lattice in $\mathrm{GL}_4(\mathbb{Q})^4$, characterizes actual maximum-cost maps, or extends to non-modular flats.

---

## 1. Setup and the $X_4$-Fixing Gauge Criterion

For $m \ge 1$ ($d = m + 1$), write a general equivariant tensor $T(\mathbf{c}) \in E_m = \operatorname{End}_{\mathrm{SL}_2}((\operatorname{Sym}^m V)^{\otimes 2})$ in the monomial basis as
$$T(\mathbf{c}) \;=\; \sum_{r=0}^m c_r\, x^{m-r} y^r, \qquad \mathbf{c} = (c_0, \dots, c_m) \in \mathbb{Q}^{m+1}.$$
Work in the unrescaled normalizing frame of Appendix B.1,
$$\Psi_m \;:=\; I \otimes (B_m^{-1})^{\mathsf T} \otimes I \otimes (B_m^{-1})^{\mathsf T}, \qquad (B_m)_{i, m-i} = (-1)^i \binom{m}{i},$$
where $\Psi_m(D_m) = X_d = (\delta_{i,j}\delta_{k,l})$ (and $\Psi_m \in \mathrm{GL}_d(\mathbb{Z}_{(2)})^4$ whenever $m = 2^j - 1$).

First consider $m = 3$ ($d = 4$) and a normalized array $U := \Psi_3(\gamma T(\mathbf{c}))$ ($\gamma \in \mathbb{Q}^\times$) under an $X_4$-fixing diagonal power-of-two gauge: scale legs $1, 2, 3, 4$ by $\operatorname{diag}(2^{\lambda_i})$, $\operatorname{diag}(2^{-\lambda_j})$, $\operatorname{diag}(2^{\mu_k})$, $\operatorname{diag}(2^{-\mu_l})$ with $\lambda, \mu \in \mathbb{Z}^4$. Then $U^{(\lambda,\mu)}_{i,j,k,l} = 2^{\lambda_i - \lambda_j + \mu_k - \mu_l} U_{i,j,k,l}$.

**Proposition 1 (Gauge test for reaching $X_4$ itself).** *For $U = \Psi_3(\gamma T(\mathbf{c}))$, there exist $\lambda, \mu \in \mathbb{Z}^4$ with $U^{(\lambda,\mu)} \in \mathbb{Z}_{(2)}^{256}$ and $U^{(\lambda,\mu)} \equiv X_4 \pmod{2\mathbb{Z}_{(2)}}$ if and only if:*
1. ***Fixed-support unit condition:*** *Every diagonal-support entry $U_{i,i,k,k}$ ($0 \le i, k \le 3$) is already an odd $2$-adic unit, i.e. $v_2(U_{i,i,k,k}) = 0$.*
2. ***Off-support integer linear system:*** *For every $(i,j,k,l)$ with $i \ne j$ or $k \ne l$ and $U_{i,j,k,l} \ne 0$,*
   $$v_2(U_{i,j,k,l}) + \lambda_i - \lambda_j + \mu_k - \mu_l \;\ge\; 1.$$

*Proof.* On $i = j$ and $k = l$, the weight shift $\lambda_i - \lambda_i + \mu_k - \mu_k = 0$ vanishes identically, so $U^{(\lambda,\mu)}_{i,i,k,k} = U_{i,i,k,k}$, which is congruent to $1 \pmod{2\mathbb{Z}_{(2)}}$ iff $v_2(U_{i,i,k,k}) = 0$. Off that support, $(X_4)_{i,j,k,l} = 0$, so $U^{(\lambda,\mu)}_{i,j,k,l} \in 2\mathbb{Z}_{(2)}$ is automatic if $U_{i,j,k,l} = 0$ and otherwise equivalent to $v_2(U_{i,j,k,l}) + \lambda_i - \lambda_j + \mu_k - \mu_l \ge 1$. $\square$

---

## 2. Two Obstructions for $X_d$-Fixing Gauges

### 2.1. Fixed-support obstruction (all $m = 2^j - 1$)

**Lemma 2 (Exact first-row fixed support).** *For every $m \ge 1$ and every $T(\mathbf{c}) = \sum_{r=0}^m c_r x^{m-r} y^r \in E_m$,*
$$\bigl(\Psi_m(T(\mathbf{c}))\bigr)_{0,0,m-r,m-r} \;=\; \frac{(-1)^r}{\binom{m}{r}}\, c_r \qquad (0 \le r \le m).$$

*Proof.* Expanding $x^{m-r}y^r = ([13][24])^{m-r}([14][23])^r$ in the polynomial monomial basis sums over $p_{13},p_{24} \in \{0,\dots,m-r\}$ and $p_{14},p_{23} \in \{0,\dots,r\}$ with leg indices $i = p_{13}+p_{14}$, $j' = p_{24}+p_{23}$, $k = m-p_{13}-p_{23}$, $l' = m-p_{24}-p_{14}$ and summand $(-1)^{p_{13}+p_{24}+p_{14}+p_{23}}\binom{m-r}{p_{13}}\binom{m-r}{p_{24}}\binom{r}{p_{14}}\binom{r}{p_{23}}$. Applying $\Psi_m$ with $((B_m^{-1})^{\mathsf T})_{q,m-q} = (-1)^q/\binom{m}{q}$ (Appendix A.1, eq. (41)): $i = 0$ forces $p_{13} = p_{14} = 0$; $j = 0$ selects $j' = m$ with factor $+1$, forcing $p_{24} + p_{23} = m$ and hence the unique solution $p_{24} = m - r$, $p_{23} = r$. This yields $k = m - r$ and $l' = r$ (so leg $4$ hits only $l = m - r = k$ with factor $(-1)^{m-r}/\binom{m}{r}$), and monomial summand $(-1)^m$. Multiplying gives $(\Psi_m(x^{m-r}y^r))_{0,0,k,k} = \delta_{k,m-r}\,(-1)^r/\binom{m}{r}$. $\square$

When $m = 2^j - 1$ (in particular $m = 3$), every $\binom{m}{r}$ is odd, so requiring $v_2(U_{0,0,m-r,m-r}) = 0$ for $U = \Psi_m(\gamma T(\mathbf{c}))$ immediately forces $v_2(\gamma c_r) = 0$ for all $0 \le r \le m$, i.e. $[T(\mathbf{c})] \in \mathcal{V}_2^{(m)}$, where $\lambda = \mu = 0$ already reaches $X_d \pmod{2\mathbb{Z}_{(2)}}$.

All $16$ fixed-support entries of $\Psi_3(T(\mathbf{c}))$ collapse to $6$ distinct linear forms:

| Linear form $U_{i,i,k,k}$ | Fixed-support indices $(i,i,k,k)$ |
| :--- | :--- |
| $c_0$ | $(0,0,3,3),\; (3,3,0,0)$ |
| $-c_1/3$ | $(0,0,2,2),\; (1,1,3,3),\; (2,2,0,0),\; (3,3,1,1)$ |
| $c_2/3$ | $(0,0,1,1),\; (1,1,0,0),\; (2,2,3,3),\; (3,3,2,2)$ |
| $-c_3$ | $(0,0,0,0),\; (3,3,3,3)$ |
| $c_0 + \tfrac{4}{9}c_1 + \tfrac{4}{9}c_2$ | $(1,1,2,2),\; (2,2,1,1)$ |
| $-\tfrac{4}{9}c_1 - \tfrac{4}{9}c_2 - c_3$ | $(1,1,1,1),\; (2,2,2,2)$ |

### 2.2. Independent off-support opposite-pair obstruction

**Lemma 3 (Opposite-pair symmetry).** *For every $m \ge 1$, every $T \in E_m$, and all $0 \le i,j,k,l \le m$, $U = \Psi_m(T)$ satisfies*
$$U_{j,i,l,k} \;=\; \frac{\binom{m}{j}\binom{m}{l}}{\binom{m}{i}\binom{m}{k}}\, U_{i,j,k,l}.$$

*Proof.* Simultaneously swapping legs $(1,3) \leftrightarrow (2,4)$ fixes $x, y$, and reversing the monomial basis $e_r \mapsto e_{m-r}$ on all four legs negates every bracket and likewise fixes $x, y$, giving $T_{i,m-j,k,m-l} = T_{j,m-i,l,m-k}$. Weight-$0$ torus invariance gives $i + (m-j) + k + (m-l) = 2m$, i.e. $i + k = j + l$, so $(-1)^{i+k} = (-1)^{j+l}$. Multiplying by the leg-$2$ and leg-$4$ entries of $\Psi_m$ gives the stated ratio. $\square$

When $m = 2^j - 1$, the binomial ratio is a $2$-adic unit, so $v_2(U_{j,i,l,k}) = v_2(U_{i,j,k,l})$. Summing the two off-support gauge inequalities for any nonzero opposite pair $\{(i,j,k,l),(j,i,l,k)\}$ cancels $\pm(\lambda_i - \lambda_j + \mu_k - \mu_l)$ identically and forces $v_2(U_{i,j,k,l}) \ge 1$ already at $\lambda = \mu = 0$. (For $m \ne 2^j - 1$, the ratio has nonzero $2$-adic valuation, which is why diagonal balancing succeeds in Appendix A.3 Case 1.) At $m = 3$, the $28$ nonzero off-support entries form $14$ opposite pairs:

| Opposite pair $(i,j,k,l) \leftrightarrow (j,i,l,k)$ | Ratio $U_{j,i,l,k}/U_{i,j,k,l}$ | Entry $U_{i,j,k,l}$ |
| :--- | :---: | :--- |
| $(0,1,1,0) \leftrightarrow (1,0,0,1)$ | $1$ | $-c_2/3 - c_3$ |
| $(0,1,2,1) \leftrightarrow (1,0,1,2)$ | $3$ | $2c_1/9 + 2c_2/9$ |
| $(0,1,3,2) \leftrightarrow (1,0,2,3)$ | $9$ | $-c_0/3 - c_1/9$ |
| $(0,2,2,0) \leftrightarrow (2,0,0,2)$ | $1$ | $-c_1/3 - 2c_2/3 - c_3$ |
| $(0,2,3,1) \leftrightarrow (2,0,1,3)$ | $9$ | $c_0/3 + 2c_1/9 + c_2/9$ |
| $(0,3,3,0) \leftrightarrow (3,0,0,3)$ | $1$ | $-c_0 - c_1 - c_2 - c_3$ |
| $(1,2,1,0) \leftrightarrow (2,1,0,1)$ | $1/3$ | $2c_1/3 + 2c_2/3$ |
| $(1,2,2,1) \leftrightarrow (2,1,1,2)$ | $1$ | $-c_0 - 5c_1/9 - 5c_2/9 - c_3$ |
| $(1,2,3,2) \leftrightarrow (2,1,2,3)$ | $3$ | $2c_1/9 + 2c_2/9$ |
| $(1,3,2,0) \leftrightarrow (3,1,0,2)$ | $1/9$ | $3c_0 + 2c_1 + c_2$ |
| $(1,3,3,1) \leftrightarrow (3,1,1,3)$ | $1$ | $-c_1/3 - 2c_2/3 - c_3$ |
| $(2,3,1,0) \leftrightarrow (3,2,0,1)$ | $1/9$ | $-3c_0 - c_1$ |
| $(2,3,2,1) \leftrightarrow (3,2,1,2)$ | $1/3$ | $2c_1/3 + 2c_2/3$ |
| $(2,3,3,2) \leftrightarrow (3,2,2,3)$ | $1$ | $-c_2/3 - c_3$ |

---

## 3. Closing the Full Arbitrary-Diagonal + Mod-2 Orbit Family

We now remove both restrictions of Section 1: allow **arbitrary rational diagonal matrices** on all four legs together with an overall rational scalar (not just $X_d$-fixing power-of-two gauges), and test whether the resulting integral mod-$2$ residue can lie **anywhere in the orbit $\mathrm{GL}_d(\mathbb{F}_2)^4 \cdot X_d$** (not just at $X_d$ itself).

**Lemma 4 (Torus-weight support forces any orbit residue to be $X_d$ itself).** *Let $m \ge 1$ ($d = m + 1$), $T \in E_m$, and $U = \Psi_m(T)$ (or $U = \widehat{\Psi}_m(T)$ in the swapped $(2,3)$ frame). Apply any overall scalar $\gamma \in \mathbb{Q}^\times$ and any four invertible rational diagonal matrices $\operatorname{diag}(a_i), \operatorname{diag}(b_j), \operatorname{diag}(c_k), \operatorname{diag}(d_l) \in \mathrm{GL}_d(\mathbb{Q})$, forming $W_{i,j,k,l} := \gamma a_i b_j c_k d_l U_{i,j,k,l}$. If $W \in \mathbb{Z}_{(2)}^{d^4}$ and its mod-$2$ reduction $\bar{W} \in \mathbb{F}_2^{d^4}$ lies in $\mathrm{GL}_d(\mathbb{F}_2)^4 \cdot X_d$, then necessarily $\bar{W} = X_d$ already over $\mathbb{F}_2$.*

*Proof.* By $\mathrm{SL}_2$ torus-weight invariance, every nonzero entry $T_{i',j',k',l'}$ satisfies $i' + j' + k' + l' = 2m$. In $\Psi_m$ ($j' = m - j$, $l' = m - l$), every nonzero entry of $U$ therefore satisfies $i + k = j + l$, i.e. $i - j = -(k - l)$; in the swapped frame $\widehat{\Psi}_m = I \otimes (B_m^{-1})^{\mathsf T} \otimes B_m^{-1} \otimes I$ ($j' = m - j$, $k' = m - k$), every nonzero entry satisfies $i + l = j + k$, i.e. $i - j = +(k - l)$. Write this unified support law as $i - j = \varepsilon(k - l)$ ($\varepsilon = -1$ for $\Psi_m$, $\varepsilon = +1$ for $\widehat{\Psi}_m$).

Diagonal scaling preserves every zero entry, as does clearing odd denominators and reducing modulo $2$; hence $\bar{W}_{i,j,k,l} = 0$ whenever $i - j \ne \varepsilon(k - l)$. Since $\bar{W} \in \mathrm{GL}_d(\mathbb{F}_2)^4 \cdot X_d$, Proposition 23(a) of the main paper writes $\bar{W}_{i,j,k,l} = (M_{12})_{i,j}(M_{34})_{k,l}$ for invertible $d \times d$ pair factors $M_{12}, M_{34} \in \mathrm{GL}_d(\mathbb{F}_2)$. Let $S_{12} := \operatorname{supp}(M_{12})$ and $S_{34} := \operatorname{supp}(M_{34})$ (both nonempty). Because $\operatorname{supp}(\bar{W}) = S_{12} \times S_{34}$ is rectangular, every $(i,j) \in S_{12}$ and $(k,l) \in S_{34}$ satisfy $i - j = \varepsilon(k - l)$. Fixing $(k_0,l_0) \in S_{34}$ and setting $s := \varepsilon(k_0 - l_0)$ forces $i - j = s$ identically on $S_{12}$ and $k - l = \varepsilon s$ identically on $S_{34}$.

If $s \ne 0$, then $M_{12}$ is supported on a single nonzero constant offset $i - j = s$: row $0$ vanishes identically if $s > 0$, and row $d - 1$ vanishes identically if $s < 0$, contradicting invertibility of $M_{12}$. Hence $s = 0$, so both $M_{12}$ and $M_{34}$ are diagonal invertible matrices over $\mathbb{F}_2$, forcing $M_{12} = M_{34} = I_d$ and $\bar{W} = X_d$. $\square$

Next, to deduce that arbitrary rational diagonal weights cannot even shift the $2$-adic valuations across the diagonal support $W_{i,i,k,k}$, we use one elementary parity identity:

**Lemma 5 (Diagonal-support parity identity).** *For every $m \ge 1$, every $0 \le r \le m - 1$, and every $0 \le i \le m$, the polynomial monomial entry $(x^{m-r} y^r)_{i,m-i,i,m-i}$ is even.*

*Proof.* Put $a := m - r \ge 1$ and $b := r \ge 0$. In the expansion of Lemma 2, setting $(i, j', k, l') = (i, m-i, i, m-i)$ gives $p_{13}+p_{14}=i$, $p_{24}+p_{23}=m-i$, $p_{13}+p_{23}=m-i$, and $p_{24}+p_{14}=i$, forcing $p_{13} = p_{24} =: s \in \{0,\dots,a\}$, $p_{14} = i - s$, and $p_{23} = m - i - s$. Thus
$$(x^a y^b)_{i,m-i,i,m-i} \;=\; (-1)^m \sum_{s=0}^a \binom{a}{s}^2 \binom{b}{i-s}\binom{b}{m-i-s}.$$
The involution $s \mapsto a - s$ maps $\binom{a}{s}^2 \mapsto \binom{a}{a-s}^2 = \binom{a}{s}^2$ and swaps $\binom{b}{i-s}$ with $\binom{b}{b-(i-(a-s))} = \binom{b}{m-i-s}$, leaving every summand unchanged. All terms with $s \ne a - s$ cancel in pairs modulo $2$, while the only possible fixed point $s = a/2$ (when $a = 2t \ge 2$ is even) has even coefficient $\binom{2t}{t} = 2\binom{2t-1}{t-1}$. Hence the sum is even. $\square$

**Theorem 6 (Closure of the arbitrary rational diagonal + mod-2 orbit family for $m = 2^j - 1$).** *Let $m = 2^j - 1$ ($j \ge 1$, $d = m + 1$), and let $\Phi$ be any of the four unrescaled normalizing frames (choice $(2,4)$ giving $\Psi_m$, choice $(2,3)$ giving $\widehat{\Psi}_m$, or their $(1,3)$ and $(1,4)$ twins). Suppose $T(\mathbf{c}) \in E_m$ is nonzero and there exist an overall scalar $\gamma \in \mathbb{Q}^\times$ and four rational diagonal matrices $\operatorname{diag}(a_i), \operatorname{diag}(b_j), \operatorname{diag}(c_k), \operatorname{diag}(d_l) \in \mathrm{GL}_d(\mathbb{Q})$ such that*
$$W_{i,j,k,l} \;:=\; \gamma\, a_i b_j c_k d_l\, \Phi(T(\mathbf{c}))_{i,j,k,l} \;\in\; \mathbb{Z}_{(2)}$$
*reduces modulo $2\mathbb{Z}_{(2)}$ into the orbit $\mathrm{GL}_d(\mathbb{F}_2)^4 \cdot X_d$. Then:*
1. *$W \equiv X_d \pmod{2\mathbb{Z}_{(2)}}$ already over $\mathbb{F}_2$;*
2. *the two paired valuation sums $\alpha_i := v_2(a_i) + v_2(b_i)$ and $\beta_k := v_2(c_k) + v_2(d_k)$ are constants $\alpha_0, \beta_0 \in \mathbb{Z}$ independent of $i, k$, satisfying $v_2(\gamma) + \alpha_0 + \beta_0 = -v_2(c_0)$ (equivalently $v_2(\gamma) + \alpha_0 + \beta_0 = 0$ once $T(\mathbf{c})$ is normalized to $\min_r v_2(c_r) = 0$);*
3. *after absorbing $2^{\alpha_0}, 2^{\beta_0}$ into legs $2, 4$ and $2^{\alpha_0+\beta_0}$ into $\gamma$, the transformation reduces directly to an $X_d$-fixing gauge (up to odd $2$-adic units on each leg), and $[T(\mathbf{c})] \in \mathcal{V}_2^{(m)}$, i.e. $v_2(c_0) = v_2(c_1) = \dots = v_2(c_m) < +\infty$.*

*Proof.* First reduce all four frames to $\Phi = \Psi_m$: swapping legs $3 \leftrightarrow 4$ swaps $x \leftrightarrow y$ (reversing $c_r \leftrightarrow c_{m-r}$, which preserves $\mathcal{V}_2^{(m)}$), swaps $\operatorname{diag}(c_k) \leftrightarrow \operatorname{diag}(d_l)$, preserves $\mathrm{GL}_d(\mathbb{F}_2)^4 \cdot X_d$, and sends $\Psi_m \mapsto (-1)^m \widehat{\Psi}_m$; simultaneously swapping $(1,2)$ and $(3,4)$ covers choices $(1,3)$ and $(1,4)$ identically.

Assume now $\Phi = \Psi_m$ and put $U := \Psi_m(T(\mathbf{c}))$. By Lemma 4, $\bar{W} = X_d$, proving (1). Being odd on every diagonal-support entry $W_{i,i,k,k}$ gives $U_{i,i,k,k} \ne 0$ and
$$v_2(U_{i,i,k,k}) \;=\; -g - \alpha_i - \beta_k \qquad (\forall\, 0 \le i, k \le m), \tag{$\star$}$$
where $g := v_2(\gamma)$, $\alpha_i := v_2(a_i) + v_2(b_i)$, and $\beta_k := v_2(c_k) + v_2(d_k)$.

Two symmetries of $E_m$ act on the diagonal support of $U$:
- Reversing coordinates $e_r \mapsto e_{m-r}$ fixes $x, y$ and gives $U_{m-i,m-i,m-k,m-k} = U_{i,i,k,k}$. By $(\star)$, $\alpha_{m-i} - \alpha_i = \beta_k - \beta_{m-k}$ is constant; substituting $i \leftrightarrow m - i$ negates the left-hand side, forcing $\alpha_{m-i} = \alpha_i$ and $\beta_{m-k} = \beta_k$ for all $i, k$.
- Swapping $(1,2) \leftrightarrow (3,4)$ ($1 \leftrightarrow 3$, $2 \leftrightarrow 4$) negates every bracket and fixes $x, y$, giving $U_{k,k,i,i} = U_{i,i,k,k}$. By $(\star)$, $\alpha_i - \beta_i = \alpha_0 - \beta_0$ is constant.

Put $\Delta_i := \alpha_i - \alpha_0 = \beta_i - \beta_0$ (so $\Delta_0 = \Delta_m = 0$ and $\Delta_{m-i} = \Delta_i$) and $v_0 := -g - \alpha_0 - \beta_0$. Then $(\star)$ reads
$$v_2(U_{i,i,k,k}) \;=\; v_0 - \Delta_i - \Delta_k \qquad (\forall\, 0 \le i, k \le m). \tag{$\star\star$}$$
Since $m = 2^j - 1$, every $\binom{m}{r}$ is odd, so Lemma 2 and $(\star\star)$ at $i = 0, k = m - r$ force $c_r \ne 0$ and
$$v_2(c_r) \;=\; v_2(U_{0,0,m-r,m-r}) \;=\; v_0 - \Delta_{m-r} \;=\; v_0 - \Delta_r \qquad (0 \le r \le m).$$
Let $\Delta_{\max} := \max_{0 \le r \le m} \Delta_r \ge \Delta_0 = 0$, attained at $r_*$. Because $\Psi_m \in \mathrm{GL}_d(\mathbb{Z}_{(2)})^4$ and every monomial tensor $x^{m-r}y^r$ is integral, every entry of $U$ is a $\mathbb{Z}_{(2)}$-linear combination of $c_0, \dots, c_m$, so the ultrametric inequality gives
$$v_0 - 2\Delta_{\max} \;=\; v_2(U_{r_*,r_*,r_*,r_*}) \;\ge\; \min_{0 \le r \le m} v_2(c_r) \;=\; v_0 - \Delta_{\max}.$$
Hence $\Delta_{\max} \le 0$, so $\Delta_r \le 0$ and $v_2(c_r) \ge v_0$ for all $0 \le r \le m$ (with $v_2(c_m) = v_0$ since $\Delta_m = 0$).

Now evaluate $U_{i,i,i,i}$ for any $0 \le i \le m$. By Lemma 5 and oddness of $\binom{m}{i}$, $(\Psi_m(x^{m-r}y^r))_{i,i,i,i} \in 2\mathbb{Z}_{(2)}$ for every $0 \le r \le m - 1$, whereas $(\Psi_m(y^m))_{i,i,i,i} = (-1)^m = -1$ (Appendix A.2). Therefore every $r < m$ term in $U_{i,i,i,i} = \sum_{r=0}^m c_r (\Psi_m(x^{m-r}y^r))_{i,i,i,i}$ has $2$-adic valuation at least $v_0 + 1$, while the $r = m$ term $-c_m$ has exact valuation $v_0$. By the ultrametric inequality, $v_2(U_{i,i,i,i}) = v_0$. Comparing with $(\star\star)$ at $k = i$ ($v_2(U_{i,i,i,i}) = v_0 - 2\Delta_i$) forces $\Delta_i = 0$ for all $0 \le i \le m$.

Thus $\alpha_i = \alpha_0$ and $\beta_k = \beta_0$ are constant, $v_2(c_0) = \dots = v_2(c_m) = v_0 = -g - \alpha_0 - \beta_0 < +\infty$ (so $[T(\mathbf{c})] \in \mathcal{V}_2^{(m)}$), and normalizing $T(\mathbf{c})$ to $v_0 = 0$ gives $v_2(\gamma) + \alpha_0 + \beta_0 = 0$. Replacing $(b_j, d_l, \gamma)$ by $(2^{-\alpha_0} b_j, 2^{-\beta_0} d_l, 2^{\alpha_0+\beta_0} \gamma)$ preserves $W$ identically while making $v_2(\tilde{\gamma}) = 0$ and $v_2(\tilde{a}_i) + v_2(\tilde{b}_i) = v_2(\tilde{c}_k) + v_2(\tilde{d}_k) = 0$, reducing directly to an $X_d$-fixing gauge (up to odd $2$-adic units on each leg) and completing (2)–(3). $\square$

---

## 4. Verification at $m = 3$ and Negative Control $T_- = x^3 + 2x^2y + xy^2 + y^3$

For the negative control $T_- = x^3 + 2x^2y + xy^2 + y^3 \in E_3 \setminus \Pi_3$ ($\mathbf{c} = (1, 2, 1, 1)$) from Appendix B.1, the replay script `paper/verify_diagonal_gauge_m3.py` verifies all hypotheses of Lemma 4 and Theorem 6 directly on $\Psi_3(T_-)$ (and $\widehat{\Psi}_3(T_-)$):
- **Torus-weight support:** Every entry outside $i + k = j + l$ vanishes identically in $\Psi_3(T_-)$ (and outside $i + l = j + k$ in $\widehat{\Psi}_3(T_-)$), so by Lemma 4 any rational diagonal rescaling reducing into $\mathrm{GL}_4(\mathbb{F}_2)^4 \cdot X_4$ must already equal $X_4 \pmod{2\mathbb{Z}_{(2)}}$.
- **Fixed-support obstruction (even against arbitrary rational diagonal factors and scalar):** The $4 \times 4$ fixed-support valuation matrix $V_{i,k} := v_2(\Psi_3(T_-)_{i,i,k,k})$ is
  $$V \;=\; \begin{pmatrix} 0 & 0 & 1 & 0 \\ 0 & 0 & 0 & 1 \\ 1 & 0 & 0 & 0 \\ 0 & 1 & 0 & 0 \end{pmatrix}.$$
  Under **any** rational diagonal rescaling $W_{i,j,k,l} = \gamma a_i b_j c_k d_l U_{i,j,k,l}$, every $2 \times 2$ cross-difference of $v_2(W_{i,i,k,k})$ cancels $\gamma, a_i, b_i, c_k, d_k$ identically. For rows $\{0, 1\}$ and columns $\{2, 3\}$,
  $$v_2(W_{0,0,2,2}) + v_2(W_{1,1,3,3}) - v_2(W_{0,0,3,3}) - v_2(W_{1,1,2,2}) \;=\; V_{0,2} + V_{1,3} - V_{0,3} - V_{1,2} \;=\; 1 + 1 - 0 - 0 \;=\; 2 \;\ne\; 0.$$
  Hence no rational diagonal rescaling and overall scalar can make all four diagonal-support entries $(0,0,2,2)$, $(1,1,3,3)$, $(0,0,3,3)$, $(1,1,2,2)$ odd $2$-adic units simultaneously.
- **Secondary off-support check:** For $X_4$-fixing gauges, $6$ of the $14$ opposite off-support pairs are also odd at $\gamma = 1$ (e.g. $(0,1,3,2) \mapsto -5/9$ and $(1,0,2,3) \mapsto -5$).

Because Theorem 6 certifies **zero** new projective points outside $\mathcal{V}_2^{(3)}$ across all rational diagonal changes and all mod-$2$ orbits of $X_4$, no new edge-pairing cost bounds arise anywhere in this family.

---

## 5. Closing the Symplectic Sum-and-Difference Frame $P_{\mathrm{sd}}$ at $m = 3$

To test a genuinely non-diagonal $2$-adic lattice change that breaks both the torus-weight zero law $i + k = j + l$ (Lemma 4) and the isolated monomial fixed support (Lemma 2) while keeping $G$ a $2$-adic unit multiple of $2$ on $\Pi_3$, consider the symplectic sum-and-difference (Hadamard) frame on $\{e_0, e_3\}$ and $\{e_1, e_2\}$ of $W_3$:
$$P_{\mathrm{sd}} \;:=\; \begin{pmatrix} 1 & 0 & 0 & 1 \\ 1 & 0 & 0 & -1 \\ 0 & 1 & 1 & 0 \\ 0 & 1 & -1 & 0 \end{pmatrix} \in \mathrm{GL}_4(\mathbb{Q}),
\qquad
\Phi_{\mathrm{sd}} \;:=\; \bigl(P_{\mathrm{sd}} \otimes (P_{\mathrm{sd}}^{-1})^{\mathsf T} \otimes P_{\mathrm{sd}} \otimes (P_{\mathrm{sd}}^{-1})^{\mathsf T}\bigr)\circ \Psi_3.$$
Here $\det P_{\mathrm{sd}} = 4 \notin \mathbb{Z}_{(2)}^\times$ and $P_{\mathrm{sd}} B_3 P_{\mathrm{sd}}^{\mathsf T} = 2\Omega$ with $\det\Omega = 9 \in \mathbb{Z}_{(2)}^\times$, so $\Phi_{\mathrm{sd}}(D_3) = X_4$ and $\Phi_{\mathrm{sd}}(H_3), \Phi_{\mathrm{sd}}(J_3) \in \mathbb{Z}_{(2)}^{256}$.

**Proposition 7 (Exact lattice and orbit enumeration for $P_{\mathrm{sd}}$).** *Let $\Lambda_3^{\mathrm{sd}} := \{T \in E_3 : \Phi_{\mathrm{sd}}(T) \in \mathbb{Z}_{(2)}^{256}\}$.*
1. *Exact $\mathbb{Z}_{(2)}$-lattice:*
   $$\Lambda_3^{\mathrm{sd}} \;=\; \mathbb{Z}_{(2)} H_3 \oplus \mathbb{Z}_{(2)} J_3 \oplus \mathbb{Z}_{(2)} D_3 \oplus 2\mathbb{Z}_{(2)}\, x^2 y \;=\; \bigl\{T(\mathbf{c}) : c_0, c_1, c_2, c_3 \in \mathbb{Z}_{(2)},\; c_1 \equiv c_2 \!\!\pmod{2\mathbb{Z}_{(2)}}\bigr\}.$$
   *Equivalently, $\Lambda_3^{\mathrm{sd}} \subsetneq \Lambda_3$ has index $2$.*
2. *Checkable unit-minor witness:* *In the basis $(H_3, J_3, D_3, 2x^2y)$, the $4 \times 4$ evaluation submatrix $M_{\mathrm{wit}}$ of $\Phi_{\mathrm{sd}}$ on the four $4$-tuples $(0,0,0,0)$, $(0,0,1,1)$, $(0,0,2,2)$, $(0,1,0,1)$ satisfies $\det M_{\mathrm{wit}} = 1 \in \mathbb{Z}_{(2)}^\times$ and*
   $$9 M_{\mathrm{wit}} \;=\; \begin{pmatrix} 0 & -9 & 9 & -9 \\ 9 & 0 & 9 & 9 \\ 0 & 0 & 9 & -3 \\ 0 & 0 & 0 & 9 \end{pmatrix}.$$
3. *Exhaustive $15$-class $12|34$ orbit enumeration:* *Across the $15$ nonzero residue classes of $\Lambda_3^{\mathrm{sd}} / 2\Lambda_3^{\mathrm{sd}}$ under $\Phi_{\mathrm{sd}} \bmod 2$, the $12|34$ flattening $\mathbb{F}_2$-rank histogram is*
   $$1{:}1,\quad 3{:}1,\quad 4{:}1,\quad 6{:}2,\quad 7{:}2,\quad 16{:}8,$$
   *and **only** the class $D_3 + 2\Lambda_3^{\mathrm{sd}}$ has rank $1$ and lies in $\mathrm{GL}_4(\mathbb{F}_2)^4 \cdot X_4$.*
4. *Strict shrinkage of the projective certificate:* *The resulting projective certificate set is*
   $$\mathcal{P}_3^{\mathrm{sd}} \;=\; \bigl\{[T(\mathbf{c})] \in \mathcal{V}_2^{(3)} : c_1 + c_2 \equiv 0 \!\!\pmod{2^{v_2(c_0)+2}\mathbb{Z}_{(2)}}\bigr\} \;\subsetneq\; \mathcal{V}_2^{(3)}.$$
   *In particular, $P_{\mathrm{sd}}$ is **not** an enlargement of $\mathcal{V}_2^{(3)}$: for example, $T_+ = x^3 + x^2y + xy^2 + y^3 \in \mathcal{V}_2^{(3)}$ lies in $\Lambda_3^{\mathrm{sd}}$ (since $c_1 \equiv c_2 \pmod 2$) but fails mod-$2$ congruence to $X_4$ (with off-support entry $\Phi_{\mathrm{sd}}(T_+)_{0,1,0,1} = 1 \not\equiv 0$).*

*Verification.* Independently confirmed by full $256$-row exact $\mathbb{Z}$-HNF, direct determinant check $\det(9M_{\mathrm{wit}}) = 9^4$, and exhaustive $15$-class rank computation in `paper/verify_diagonal_gauge_m3.py`. $\square$

---

## 6. Frame-Independent Eigenvalue Necessary Test for Arbitrary Paired Changes

Rather than searching over individual non-diagonal matrices, we now obtain a **frame-independent necessary condition** for arbitrary rational paired changes preserving $X_d$, using the other two flattenings ($13|24$ and $14|23$).

### 6.1. Similarity invariance on $13|24$ and $14|23$

For any $m \ge 1$ ($d = m + 1$) and $U = \Psi_m(T)$ ($T \in E_m$), write $F := \operatorname{Flat}_{13|24}(U) \in \mathbb{Q}^{d^2 \times d^2}$ (entry $U_{i,j,k,l}$ in row $(i,k)$ and column $(j,l)$) and $F' := \operatorname{Flat}_{14|23}(U) \in \mathbb{Q}^{d^2 \times d^2}$ (entry $U_{i,j,k,l}$ in row $(i,l)$ and column $(j,k)$). In **both** flattenings, $X_d = (\delta_{i,j}\delta_{k,l})$ is literally the $d^2 \times d^2$ identity matrix $I_{d^2}$.

Now let $P, Q \in \mathrm{GL}_d(\mathbb{Q})$ be **arbitrary** invertible rational matrices, and apply the $X_d$-preserving paired change $(P, P^{-\mathsf T}, Q, Q^{-\mathsf T}) \in \mathrm{GL}_d(\mathbb{Q})^4$ together with a scalar $\gamma \in \mathbb{Q}^\times$, setting $W := \gamma (P \otimes P^{-\mathsf T} \otimes Q \otimes Q^{-\mathsf T}) U$. Then
$$\operatorname{Flat}_{13|24}(W) \;=\; (P \otimes Q)(\gamma F)(P \otimes Q)^{-1},
\qquad
\operatorname{Flat}_{14|23}(W) \;=\; (P \otimes Q^{-\mathsf T})(\gamma F')(P \otimes Q^{-\mathsf T})^{-1}.$$

**Proposition 8 (Eigenvalue necessary test for paired changes aiming directly at $X_d$).** *Suppose there exist $\gamma \in \mathbb{Q}^\times$ and $P, Q \in \mathrm{GL}_d(\mathbb{Q})$ such that $W = \gamma (P \otimes P^{-\mathsf T} \otimes Q \otimes Q^{-\mathsf T}) \Psi_m(T) \in \mathbb{Z}_{(2)}^{d^4}$ satisfies $W \equiv X_d \pmod{2\mathbb{Z}_{(2)}}$. Then both $(P \otimes Q)\bigl(\tfrac{1}{2}(\gamma F - I_{d^2})\bigr)(P \otimes Q)^{-1}$ and $(P \otimes Q^{-\mathsf T})\bigl(\tfrac{1}{2}(\gamma F' - I_{d^2})\bigr)(P \otimes Q^{-\mathsf T})^{-1}$ lie in $M_{d^2}(\mathbb{Z}_{(2)})$. Consequently, every rational eigenvalue $\lambda$ of $F$ and every rational eigenvalue $\mu$ of $F'$ must satisfy*
$$\frac{\gamma \lambda - 1}{2} \;\in\; \mathbb{Z}_{(2)}, \qquad \frac{\gamma \mu - 1}{2} \;\in\; \mathbb{Z}_{(2)},$$
*i.e., after one common scalar normalization $\gamma \in \mathbb{Q}^\times$, **all rational eigenvalues of $F$ and $F'$ must be odd $2$-adic units** (all nonzero with identical $2$-adic valuation).*

*Proof.* Every matrix in $M_{d^2}(\mathbb{Z}_{(2)})$ has a monic characteristic polynomial in $\mathbb{Z}_{(2)}[t]$, which is invariant under rational similarity. Since $\mathbb{Z}_{(2)}$ is integrally closed in $\mathbb{Q}$, every rational root $(\gamma\lambda - 1)/2$ (resp. $(\gamma\mu - 1)/2$) must lie in $\mathbb{Z}_{(2)}$, i.e. $\gamma\lambda \equiv 1 \pmod{2\mathbb{Z}_{(2)}}$ (equivalently $v_2(\gamma\lambda) = 0$). $\square$

*(Scope distinction: Proposition 8 applies to arbitrary rational paired changes $(P, P^{-\mathsf T}, Q, Q^{-\mathsf T})$ aiming **directly at $X_d \pmod{2\mathbb{Z}_{(2)}}$**. It does **not** automatically cover an arbitrary final mod-$2$ orbit change $A \in \mathrm{GL}_d(\mathbb{F}_2)^4$ after conjugation, since a general element $M_{12} \otimes_{12|34} M_{34}$ of $\mathrm{GL}_d(\mathbb{F}_2)^4 \cdot X_d$ has $13|24$ flattening $M_{12} \otimes M_{34}$ rather than $I_{d^2}$.)*

### 6.2. Exact Clebsch–Gordan eigenvalues for $m = 3$ and comparison with $\mathcal{V}_2^{(3)}$

For $m = 3$, the decomposition $W_3^{\otimes 2} \cong W_6 \oplus W_4 \oplus W_2 \oplus W_0$ (dimensions $7, 5, 3, 1$) is multiplicity-free over $\mathbb{Q}$, so $F = \operatorname{Flat}_{13|24}(\Psi_3(T(\mathbf{c})))$ and $F' = \operatorname{Flat}_{14|23}(\Psi_3(T(\mathbf{c})))$ are each simultaneously diagonalizable over $\mathbb{Q}$ with four rational linear-form eigenvalues (verified by exact symbolic minimal polynomials and trace checks in `paper/verify_diagonal_gauge_m3.py`):

| Clebsch–Gordan block | Multiplicity | $13|24$ eigenvalue $\lambda_{2j}(\mathbf{c})$ | $14|23$ eigenvalue $\mu_{2j}(\mathbf{c})$ |
| :--- | :---: | :--- | :--- |
| $W_6$ | $7$ | $-c_3$ | $c_0$ |
| $W_4$ | $5$ | $c_3 + \tfrac{2}{3}c_2$ | $-c_0 - \tfrac{2}{3}c_1$ |
| $W_2$ | $3$ | $-c_3 - \tfrac{10}{9}(c_1 + c_2)$ | $c_0 + \tfrac{10}{9}(c_1 + c_2)$ |
| $W_0$ | $1$ | $c_3 + \tfrac{4}{3}c_2 + 2c_1 + 4c_0$ | $-c_0 - \tfrac{4}{3}c_1 - 2c_2 - 4c_3$ |

**Proposition 9 (Exact valuation loci of the $m = 3$ eigenvalue tests).** *Let $T(\mathbf{c}) \in E_3$ be nonzero.*
1. ***$13|24$ test alone:*** *There exists $\gamma \in \mathbb{Q}^\times$ making all four $\gamma\lambda_{2j}(\mathbf{c})$ odd $2$-adic units if and only if*
   $$c_3 \ne 0, \qquad v_2(c_1),\, v_2(c_2) \ge v_2(c_3), \qquad v_2(c_0) \ge v_2(c_3) - 1.$$
2. ***Combined $13|24$ and $14|23$ test (one common scalar $\gamma$):*** *There exists $\gamma \in \mathbb{Q}^\times$ making all eight $\gamma\lambda_{2j}(\mathbf{c}), \gamma\mu_{2j}(\mathbf{c})$ odd $2$-adic units if and only if*
   $$v_2(c_0) \;=\; v_2(c_3) \;<\; +\infty \qquad\text{and}\qquad v_2(c_1),\, v_2(c_2) \;\ge\; v_2(c_0).$$

*Proof.* For (1), absorb $\gamma$ into $\mathbf{c}$. Then $v_2(\lambda_6) = 0 \iff v_2(c_3) = 0$. Given $v_2(c_3) = 0$: $v_2(c_3 + \tfrac{2}{3}c_2) = 0 \iff v_2(\tfrac{2}{3}c_2) \ge 1 \iff v_2(c_2) \ge 0$ (if $v_2(\tfrac{2}{3}c_2) = 0$, the sum of two odd units is even; if $< 0$, the ultrametric valuation is negative). Next, $v_2(-c_3 - \tfrac{10}{9}(c_1 + c_2)) = 0 \iff v_2(\tfrac{10}{9}(c_1 + c_2)) \ge 1 \iff v_2(c_1 + c_2) \ge 0$, which given $v_2(c_2) \ge 0$ is equivalent to $v_2(c_1) \ge 0$. Finally, $c_3 + \tfrac{4}{3}c_2 + 2c_1$ is then an odd unit, so $v_2(\lambda_0) = 0 \iff v_2(4c_0) \ge 1 \iff v_2(c_0) \ge -1$. Restoring $\gamma$ gives (1). Applying the symmetric reduction to $\mu_{2j}$ ($c_0 \leftrightarrow c_3$, $c_1 \leftrightarrow c_2$) with the same scalar $\gamma$ yields (2). $\square$

### 6.3. Comparison with $\mathcal{V}_2^{(3)}$, explicit survivors, and next constructive test

- **What the eigenvalue test rules out (frame-independently across all paired changes):** Any $T(\mathbf{c})$ failing $v_2(c_0) = v_2(c_3) \le \min\{v_2(c_1), v_2(c_2)\}$—for instance $2x^3 + x^2y + xy^2 + 2y^3$ (where $v_2(c_1) = 0 < 1 = v_2(c_0)$) or $2x^3 + x^2y + xy^2 + y^3$ ($v_2(c_0) \ne v_2(c_3)$)—cannot be carried directly to $X_4 \pmod{2\mathbb{Z}_{(2)}}$ by **any** rational paired change $(P, P^{-\mathsf T}, Q, Q^{-\mathsf T}) \in \mathrm{GL}_4(\mathbb{Q})^4$.
- **Why the eigenvalue test is strictly weaker than $\mathcal{V}_2^{(3)}$ (and strictly necessary, not sufficient):**
  - On $13|24$ alone, even $J_3 = y^3$ ($\mathbf{c} = (0,0,0,1)$, cost $2\sqrt{2}\log 4 < 4\log 4$) passes, because $\operatorname{Flat}_{13|24}(\Psi_3(J_3)) = -S$ has eigenvalues $(-1, 1, -1, 1)$ (while failing $14|23$, where its rank is $1$).
  - On **both** $13|24$ and $14|23$ together, $H_3 + J_3 = x^3 + y^3$ ($\mathbf{c} = (1,0,0,1)$) passes with eigenvalues $(-1,1,-1,5)$ and $(1,-1,1,-5)$, even though Proposition 11 of the main paper proves that $H_3 + J_3$ admits **no** $\mathrm{GL}_4(\mathbb{Q})^4$ congruence to $X_4 \pmod 2$.
- **Isolated explicit survivor for future constructive testing:** Our existing negative control
  $$T_- \;=\; x^3 + 2x^2y + xy^2 + y^3 \;\in\; E_3 \setminus \Pi_3 \qquad \bigl(\mathbf{c} = (1, 2, 1, 1)\bigr)$$
  survives **every** known general obstruction while lying outside $\mathcal{V}_2^{(3)}$:
  - $13|24$ eigenvalues: $(-1,\; 5/3,\; -13/3,\; 31/3)$ (all odd $2$-adic units);
  - $14|23$ eigenvalues: $(1,\; -7/3,\; 13/3,\; -29/3)$ (all odd $2$-adic units);
  - escapes Proposition 11 (contracting leg $1$ with each basis vector $e_0, e_1, e_2, e_3$ yields a non-identically-zero $4\times 4$ determinant in the leg-$2$ covector, in contrast to $H_3 + J_3$ where all four vanish identically);
  - yet fails $\mathcal{V}_2^{(3)}$, fails all rational diagonal + mod-$2$ orbit changes (Theorem 6), and fails $P_{\mathrm{sd}}$ (Proposition 7).
  *(A second clean survivor on the pairing plane $\Pi_3$ itself, with pure odd integer eigenvalues $(1,3,1,7)$ on $13|24$ and $(3,1,3,-3)$ on $14|23$, is $H_3 + J_3 + 2D_3 = 3x^3 - 6x^2y + 6xy^2 - y^3$.)*

Because $F(T_-)$ is diagonalizable over $\mathbb{Q}$ with eigenvalues in $1 + 2\mathbb{Z}_{(2)}$, the matrix $\tfrac{1}{2}(F(T_-) - I_{16})$ always preserves an abstract $\mathbb{Z}_{(2)}$-lattice in $\mathbb{Q}^{16}$. Deciding whether $T_-$ (or $H_3 + J_3 + 2D_3$) can be certified by a paired change $(P, P^{-\mathsf T}, Q, Q^{-\mathsf T})$ directly to $X_4 \pmod{2\mathbb{Z}_{(2)}}$ therefore reduces cleanly to a single concrete lattice question: *does $\tfrac{1}{2}(F(T_-) - I_{16})$ preserve a decomposable (rank-$1$ tensor product) $\mathbb{Z}_{(2)}$-lattice $L_1 \otimes L_3 \subset W_3 \otimes W_3$?*

---

## 7. Partial-Trace Closure of All Paired Changes Reaching $X_4$ Directly

We now resolve the survivors of Section 6 completely for arbitrary rational paired changes $(P, P^{-\mathsf T}, Q, Q^{-\mathsf T})$ aiming directly at $X_4 \pmod{2\mathbb{Z}_{(2)}}$, without any lattice search.

Put $R := \mathbb{Z}_{(2)}$, $F := \operatorname{Flat}_{13|24}(\Psi_3(T(\mathbf{c})))$, and $A := (\gamma F - I_{16})/2$. For any operator $Z \in \operatorname{End}(W_3 \otimes W_3)$, write $\operatorname{tr}_2(Z) \in \operatorname{End}(W_3)$ for its partial trace over the second factor ($\operatorname{tr}_2(Z)_{i,j} = \sum_{k=0}^3 Z_{(i,k),(j,k)}$), and $\operatorname{tr}_1(Z)$ for the partial trace over the first factor.

**Theorem 10 (Partial-trace no-enlargement for paired changes reaching $X_4$ directly).** *Let $T(\mathbf{c}) \in E_3$ be nonzero. There exist a rational scalar $\gamma \in \mathbb{Q}^\times$ and arbitrary invertible rational matrices $P, Q \in \mathrm{GL}_4(\mathbb{Q})$ such that*
$$W \;:=\; \gamma\bigl(P \otimes P^{-\mathsf T} \otimes Q \otimes Q^{-\mathsf T}\bigr)\Psi_3\bigl(T(\mathbf{c})\bigr) \;\in\; R^{256}$$
*satisfies $W \equiv X_4 \pmod{2R}$ **if and only if** $[T(\mathbf{c})] \in \mathcal{V}_2^{(3)}$ (i.e. $v_2(c_0) = v_2(c_1) = v_2(c_2) = v_2(c_3) < +\infty$), already attained at $P = Q = I_4$.*

*Proof.* Sufficiency is Proposition 21(a). For necessity, assume $W \equiv X_4 \pmod{2R}$. Then $(P \otimes Q) A (P \otimes Q)^{-1} \in M_{16}(R)$ is integral on the product lattice, so $(P \otimes Q) A^n (P \otimes Q)^{-1} \in M_{16}(R)$ for every $n \ge 1$; in particular, its partial trace on the first factor lies in $M_4(R)$.

Because $F$ is $\mathrm{SL}_2$-equivariant on $W_3 \otimes W_3$, every polynomial $p(F)$ commutes with $\rho_3(g) \otimes \rho_3(g)$, so by cyclicity of the second-factor trace $\operatorname{tr}_2(p(F)) \in \operatorname{End}_{\mathrm{SL}_2}(W_3)$. Since $W_3 = \operatorname{Sym}^3 V$ is absolutely irreducible over $\mathbb{Q}$, Schur's lemma gives $\operatorname{tr}_2(p(F)) = \tfrac{1}{4}\operatorname{tr}(p(F))\, I_4$. Under conjugation by $P \otimes Q$, $Q$ cancels by cyclicity of $\operatorname{tr}_2$ and $P$ commutes with scalar matrices, giving
$$\operatorname{tr}_2\!\bigl((P \otimes Q)\, p(F)\, (P \otimes Q)^{-1}\bigr) \;=\; \frac{\operatorname{tr}(p(F))}{4}\, I_4 \qquad \text{(independent of } P, Q\text{)}.$$
Applying this to $p(F) = A$ and $p(F) = A^2$ yields two necessary divisibilities over $R = \mathbb{Z}_{(2)}$:
$$\frac{\operatorname{tr}(A)}{4} \;\in\; R, \qquad \frac{\operatorname{tr}(A^2)}{4} \;\in\; R.$$

Absorb $\gamma$ into $\mathbf{c}$ (so $\gamma = 1$). By Propositions 8 and 9(2), $c_0, c_3 \in R^\times$ are odd units and $c_1, c_2 \in R$. Summing the Clebsch–Gordan eigenvalues in Section 6.2 with multiplicities $(7, 5, 3, 1)$ gives
$$\frac{\operatorname{tr}(F)}{4} \;=\; c_0 - c_3 + \frac{c_2 - c_1}{3},
\qquad\text{so}\qquad
\frac{\operatorname{tr}(A)}{4} \;=\; \frac{c_0 - c_3 + \tfrac{1}{3}(c_2 - c_1) - 4}{2}.$$
Because $c_0, c_3$ are both odd, $c_0 - c_3 \equiv 0 \pmod{2R}$, so $\operatorname{tr}(A)/4 \in R$ forces $\tfrac{1}{3}(c_2 - c_1) \in 2R$, i.e. $c_1 \equiv c_2 \pmod{2R}$.

If $c_1, c_2$ are both odd, then $[T(\mathbf{c})] \in \mathcal{V}_2^{(3)}$ and we are done. Suppose instead that $c_1, c_2 \in 2R$ are both even. Then from Section 6.2, $\tfrac{2}{3}c_2 \in 4R$, $\tfrac{10}{9}(c_1+c_2) \in 4R$, and $\tfrac{4}{3}c_2 + 2c_1 + 4c_0 \in 4R$, so the four eigenvalues of $F$ modulo $4R$ alternate strictly:
$$(\lambda_6,\; \lambda_4,\; \lambda_2,\; \lambda_0) \;\equiv\; (-c_3,\; c_3,\; -c_3,\; c_3) \pmod{4R}.$$
Hence the eigenvalues $a_{2j} = (\lambda_{2j} - 1)/2 \in R$ of $A$ are odd when $\lambda_{2j} \equiv 3 \pmod{4R}$ and even when $\lambda_{2j} \equiv 1 \pmod{4R}$. The odd eigenvalues of $A$ therefore have total multiplicity either $7 + 3 = 10$ (if $c_3 \equiv 1 \pmod{4R}$) or $5 + 1 = 6$ (if $c_3 \equiv 3 \pmod{4R}$). Since $a^2 \equiv 1 \pmod{4R}$ for odd $a$ and $a^2 \equiv 0 \pmod{4R}$ for even $a$,
$$\operatorname{tr}(A^2) \;=\; 7 a_6^2 + 5 a_4^2 + 3 a_2^2 + a_0^2 \;\equiv\; 10 \text{ or } 6 \;\equiv\; 2 \pmod{4R},$$
contradicting $\operatorname{tr}(A^2)/4 \in R$. Thus no even-$(c_1, c_2)$ tensor survives, leaving precisely $\mathcal{V}_2^{(3)}$. $\square$

*(Scope: Theorem 10 applies strictly to arbitrary rational paired changes $(P, P^{-\mathsf T}, Q, Q^{-\mathsf T})$ reaching **$X_4$ itself** modulo $2R$.)*

### Exact checks on both Section 6 survivors (both odd scalar classes $\gamma \equiv 1, 3 \pmod 4$)

| Survivor $T(\mathbf{c})$ | Scalar class $\gamma$ | $\operatorname{tr}(A)/4$ | $v_2(\operatorname{tr}(A)/4)$ | $\operatorname{tr}(A^2)/4$ | $v_2(\operatorname{tr}(A^2)/4)$ | Obstruction |
| :--- | :---: | :---: | :---: | :---: | :---: | :--- |
| $T_- = (1, 2, 1, 1)$ | $\gamma = +1$ ($\equiv 1 \bmod 4$) | $-13/6$ | $-1$ | $38/3$ | $+1$ | Fails $\operatorname{tr}(A)/4 \in R$ |
| $T_- = (1, 2, 1, 1)$ | $\gamma = -1$ ($\equiv 3 \bmod 4$) | $-11/6$ | $-1$ | $37/3$ | $0$ | Fails $\operatorname{tr}(A)/4 \in R$ |
| $H_3+J_3+2D_3 = (3,-6,6,-1)$ | $\gamma = +1$ ($\equiv 1 \bmod 4$) | $2$ | $+1$ | $7/2$ | $-1$ | Fails $\operatorname{tr}(A^2)/4 \in R$ |
| $H_3+J_3+2D_3 = (3,-6,6,-1)$ | $\gamma = -1$ ($\equiv 3 \bmod 4$) | $-6$ | $+1$ | $23/2$ | $-1$ | Fails $\operatorname{tr}(A^2)/4 \in R$ |

*(Verified symbolically in `paper/verify_diagonal_gauge_m3.py` across all $\gamma = 4t + 1$ and $\gamma = 4t + 3$ with $t \in \mathbb{Z}_{(2)}$: for $T_-$, $v_2(\operatorname{tr}(A)/4) = -1$ identically; for $H_3 + J_3 + 2D_3$, $v_2(\operatorname{tr}(A^2)/4) = -1$ identically.)*

---

## 8. Paired Changes Reaching a Nonidentity Mod-2 Orbit Representative $M \otimes N$

We now drop the assumption that the mod-$2$ reduction is $X_4$ itself and test whether a rational paired change $(P, P^{-\mathsf T}, Q, Q^{-\mathsf T})$ can carry $\gamma \Psi_3(T(\mathbf{c}))$ into $R^{256}$ with mod-$2$ reduction $M \otimes_{12|34} N$ for arbitrary $M, N \in \mathrm{GL}_4(\mathbb{F}_2)$. In the $13|24$ and $14|23$ flattenings,
$$B \;:=\; (P \otimes Q)(\gamma F)(P \otimes Q)^{-1} \;\equiv\; M \otimes N \pmod{2R},
\qquad
B' \;:=\; (P \otimes Q^{-\mathsf T})(\gamma F')(P \otimes Q^{-\mathsf T})^{-1} \;\equiv\; M \otimes N^{\mathsf T} \pmod{2R}.$$

**Proposition 11 (Partial-trace and rank constraints on $(M, N)$ and $\mathbf{c}$).** *Suppose $B, B' \in M_{16}(R)$ reduce modulo $2R$ to $M \otimes N$ and $M \otimes N^{\mathsf T}$ for some $M, N \in \mathrm{GL}_4(\mathbb{F}_2)$, and absorb $\gamma$ into $\mathbf{c}$. Then:*
1. ***Eigenvalue locus and unipotency:*** *$c_0, c_3 \in R^\times$ are odd units and $c_1, c_2 \in R$ (Proposition 9(2) holds unchanged). Moreover, both $M$ and $N$ are **unipotent** in $\mathrm{GL}_4(\mathbb{F}_2)$: $\chi_M(t) = \chi_N(t) = (t + 1)^4$ in $\mathbb{F}_2[t]$, and $\operatorname{tr}(M^r) = \operatorname{tr}(N^r) = 0$ in $\mathbb{F}_2$ for all $r \ge 1$.*
2. ***First partial trace rules out $c_1 \not\equiv c_2 \pmod{2R}$ (including $T_-$) for all $(M, N)$:*** *$\operatorname{tr}(F)/4 \equiv 0 \pmod{2R}$, forcing $c_1 \equiv c_2 \pmod{2R}$.*
3. ***Second partial trace mod $4$ forces commutator solvability when $c_1, c_2 \in 2R$:*** *If $c_1, c_2$ are both even, then $\operatorname{tr}(F^2) \equiv 8 \pmod{16R}$ identically, and writing $M = I_4 + U$, $N = I_4 + V$ over $\mathbb{F}_2$, there must exist $\bar{X}, \bar{Y} \in M_4(\mathbb{F}_2)$ solving*
   $$U \bar{X} + \bar{X} U \;=\; I_4, \qquad V \bar{Y} + \bar{Y} V \;=\; I_4 \qquad \text{in } M_4(\mathbb{F}_2).$$
   *Consequently, neither $M$ nor $N$ can have a $1$-dimensional Jordan block, eliminating three of the five unipotent conjugacy classes in $\mathrm{GL}_4(\mathbb{F}_2)$—$(1,1,1,1)$, $(2,1,1)$, and $(3,1)$—and leaving only Jordan types $(2, 2)$ or $(4)$ for both $M$ and $N$.*
4. ***Mod-$2$ rank bound eliminates Jordan type $(4)$ on all of $E_3$, and eliminates all of $\Pi_3 \setminus \mathcal{U}_2^{(3)}$ (including $H_3 + J_3 + 2D_3$):*** *For any $T(\mathbf{c}) \in E_3$ with $c_0, c_3$ odd and $c_1, c_2$ even:*
   - *$\operatorname{rk}_{\mathbb{F}_2}(M \otimes N + I_{16}) \le \operatorname{rk}_{\mathbb{Q}}(B - \lambda_6 I_{16}) \le 16 - 7 = 9$, which rules out Jordan type $(4)$ on either factor (since $\operatorname{rk}_{\mathbb{F}_2}(M \otimes N + I_{16}) = 12$ whenever a $(4)$-block occurs, vs $8$ for $(2,2) \times (2,2)$).*
   - *On the pairing plane $\Pi_3$ ($c_1 + c_2 = 0$), $\lambda_2 = \lambda_6 = -c_3$ has multiplicity $7 + 3 = 10$, giving $\operatorname{rk}_{\mathbb{F}_2}(M \otimes N + I_{16}) \le 16 - 10 = 6 < 8$, a contradiction. Thus **no** tensor in $\Pi_3 \setminus \mathcal{U}_2^{(3)}$ (including $H_3 + J_3$ and $H_3 + J_3 + 2D_3$) can be reached by a paired change even up to arbitrary $M \otimes N$.*

*Proof.*
(1) Since $B \in M_{16}(R)$ is similar to $F$ and $\det(B) \equiv \det(M \otimes N) = 1 \pmod 2$, every rational eigenvalue $\lambda_{2j}$ lies in $R^\times$ (and likewise $\mu_{2j} \in R^\times$ from $B'$), giving Proposition 9(2). Hence $\chi_{M \otimes N}(t) = \chi_B(t) \bmod 2 = (t + 1)^{16}$. Over $\overline{\mathbb{F}}_2$, if $\alpha_a$ and $\beta_b$ are the eigenvalues of $M$ and $N$, then $\alpha_a \beta_b = 1$ for all $a, b$, so $\alpha_a = \omega$ and $\beta_b = \omega^{-1}$ are constant with $\omega^4 = \det M = 1$; in characteristic $2$, $(\omega + 1)^4 = 0 \implies \omega = 1$. Thus $M$ and $N$ are unipotent, and every power $M^r, N^r$ has trace $4 \cdot 1 = 0$ in $\mathbb{F}_2$.

(2) By equivariance and Schur's lemma, $\operatorname{tr}_2(B) = (\operatorname{tr}(F)/4) I_4 \in M_4(R)$. Reducing modulo $2R$ gives $(\operatorname{tr}(F)/4) I_4 \equiv \operatorname{tr}_2(M \otimes N) = \operatorname{tr}(N)\, M = 0 \pmod{2R}$, so $c_0 - c_3 + (c_2 - c_1)/3 \in 2R$, forcing $c_1 \equiv c_2 \pmod{2R}$.

(3) Write $c_1 = 2a_1, c_2 = 2a_2$ ($a_1, a_2 \in R$) and $c_0, c_3 \in R^\times$. Direct expansion modulo $16R$ gives $\lambda_6^2 = c_3^2$, $\lambda_4^2 \equiv c_3^2 + 8a_2$, $\lambda_2^2 \equiv c_3^2 + 8(a_1 + a_2)$, and $\lambda_0^2 \equiv c_3^2 + 8(a_1 + 1)$ (since $c_0 c_3$ is odd). Weighting by $(7, 5, 3, 1)$ cancels $c_3^2$ ($16$), $8a_1$ ($32$), and $8a_2$ ($64$) modulo $16R$, leaving $\operatorname{tr}(F^2) \equiv 8 \pmod{16R}$ and hence $\operatorname{tr}_2(B^2) = \operatorname{tr}_1(B^2) = (\operatorname{tr}(F^2)/4) I_4 \equiv 2 I_4 \pmod{4R}$.

On the other hand, lift $M, N$ to any $\widetilde{M}, \widetilde{N} \in M_4(R)$ and write $B = \widetilde{M} \otimes \widetilde{N} + 2E$ ($E \in M_{16}(R)$). Because $\chi_{\widetilde{N}}(t) = t^4 - e_1 t^3 + e_2 t^2 - e_3 t + e_4 \equiv t^4 + 1 \pmod{2R}$, both $e_1, e_2 \in 2R$, so Newton's identity gives $\operatorname{tr}(\widetilde{N}^2) = e_1^2 - 2e_2 \equiv 0 \pmod{4R}$ (independent of the lift $\widetilde{N}$!). Squaring $B$ modulo $4R$ and taking $\operatorname{tr}_2$ gives
$$2 I_4 \;\equiv\; \operatorname{tr}_2(B^2) \;\equiv\; \operatorname{tr}(\widetilde{N}^2)\widetilde{M}^2 + 2\bigl(\widetilde{M} X + X \widetilde{M}\bigr) \;\equiv\; 2\bigl(\widetilde{M} X + X \widetilde{M}\bigr) \pmod{4R},$$
where $X := \operatorname{tr}_2((I \otimes \widetilde{N})E) \in M_4(R)$. Dividing by $2$ and reducing modulo $2R$ gives $M \bar{X} + \bar{X} M = I_4$ in $M_4(\mathbb{F}_2)$, which for $M = I_4 + U$ becomes $U \bar{X} + \bar{X} U = I_4$ in characteristic $2$ (and symmetrically $V \bar{Y} + \bar{Y} V = I_4$ from $\operatorname{tr}_1(B^2)$). If $U$ has a $1$-dimensional Jordan block (conjugate to $0 \oplus U'$), the $(1,1)$-entry of $U\bar{X} + \bar{X}U$ is $0 \ne 1$, eliminating Jordan types $(1,1,1,1)$, $(2,1,1)$, and $(3,1)$; types $(2,2)$ and $(4)$ both admit explicit solutions $\bar{X}$.

(4) Since $\lambda_6 \in R^\times$ is odd, reducing $B - \lambda_6 I_{16} \in M_{16}(R)$ modulo $2R$ yields $M \otimes N + I_{16}$, so $\operatorname{rk}_{\mathbb{F}_2}(M \otimes N + I_{16}) \le \operatorname{rk}_{\mathbb{Q}}(B - \lambda_6 I_{16})$. On $E_3$, the $W_6$-eigenspace gives $\operatorname{rk}_{\mathbb{Q}}(B - \lambda_6 I_{16}) \le 16 - 7 = 9$, and on $\Pi_3$ ($c_1 + c_2 = 0$), $W_6 \oplus W_2$ gives $\operatorname{rk}_{\mathbb{Q}}(B - \lambda_6 I_{16}) \le 16 - 10 = 6$. Direct $\mathbb{F}_2$-rank computation on the four Jordan-type pairs in $\{(2,2), (4)\}^2$ gives rank $8$ for $(2,2) \times (2,2)$ and rank $12$ for the other three pairs, completing the proof. $\square$

**Exact remaining open boundary for paired changes at $m = 3$:** Outside $\mathcal{V}_2^{(3)}$, no rational paired change $(P, P^{-\mathsf T}, Q, Q^{-\mathsf T})$ can reach $X_4$ directly (Theorem 10), nor reach any mod-$2$ orbit representative $M \otimes N$ from either $c_1 \not\equiv c_2 \pmod 2$ (e.g. $T_-$) or the pairing plane $\Pi_3 \setminus \mathcal{U}_2^{(3)}$ (e.g. $H_3 + J_3 + 2D_3$). The **sole** remaining open case for paired changes reaching $M \otimes N$ is off-pairing-plane tensors with $v_2(c_0) = v_2(c_3) < \min\{v_2(c_1), v_2(c_2)\}$ and $c_1 + c_2 \ne 0$ (such as $T_{\mathrm{sym}} = x^3 + 2x^2y + 2xy^2 + y^3$), targeting the single conjugacy class where both $M$ and $N$ are unipotent involutions of Jordan type $(2, 2)$.

---

## 9. Exact Replay

Running `py paper/verify_diagonal_gauge_m3.py` (Python 3 stdlib + SymPy) verifies from scratch all results of Sections 1–8: torus-weight support laws, fixed-support and opposite-pair identities ($m = 1,\dots,5$), diagonal parity ($m = 1,\dots,5, 7$), the $T_-$ gauge-invariant $2\times 2$ cross-difference, the exact $P_{\mathrm{sd}}$ lattice, $4\times 4$ witness minor, and $15$-class histogram, the $13|24$ and $14|23$ Clebsch–Gordan minimal polynomials, traces, survivors, and contraction determinants, the Pass 9 partial-trace identities and both-odd-scalar-class checks on $T_-$ and $H_3 + J_3 + 2D_3$, the mod-$16$ identity $\operatorname{tr}(F^2) \equiv 8 \pmod{16}$, commutator solvability across all $5$ nilpotent Jordan types, and the exact $\mathbb{F}_2$-ranks ($8$ vs $12$) for $\{(2,2), (4)\}^2$.
