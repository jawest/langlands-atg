# Diagonal Changes and Mod-2 Orbits on $E_3$ (and $E_{2^j-1}$)

**Companion note to:** `paper/addition-equivariant-atg.tex` (Appendix C, following commits `af2ffff` and `d925a08` on `review/sym2-dichotomy`)  
**Exact replay script:** `paper/verify_diagonal_gauge_m3.py`  
**Scope:** *Modular flats only* (sufficient congruence certificates via Eto, Theorem 7.11). This note closes the **entire rational diagonal family** on the unrescaled normalizing frames $\Psi_m$ and $\widehat{\Psi}_m$ for $m = 3$ and all $m = 2^j - 1$ ($j \ge 1$), even allowing an arbitrary overall scalar and an arbitrary invertible mod-$2$ orbit change in $\mathrm{GL}_d(\mathbb{F}_2)^4$ after clearing odd denominators. It does **not** exhaust non-diagonal changes of $2$-adic lattice in $\mathrm{GL}_d(\mathbb{Q})^4$, does **not** characterize actual maximum-cost maps, and makes no claim about non-modular flats.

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

## 5. Exact Scope and One Specific Non-Diagonal Next Test

**Exact scope established.** For every all-odd binomial power $m = 2^j - 1$ ($j \ge 1$, in particular $m = 3$) and all four unrescaled normalizing frames ($\Psi_m$, $\widehat{\Psi}_m$, and their $(1,3)$, $(1,4)$ twins), **arbitrary rational diagonal leg changes plus an overall scalar followed by an arbitrary $\mathrm{GL}_d(\mathbb{F}_2)^4$-orbit change certify precisely $\mathcal{V}_2^{(m)}$ and nothing more**. (This closes the entire diagonal family in these frames; it makes no claim about non-diagonal changes of $2$-adic lattice in $\mathrm{GL}_d(\mathbb{Q})^4$, non-modular flats, or actual maximum-cost maps.)

**Proposed non-diagonal test for $m = 3$ (without blind search).** To bypass both the torus-weight zero law $i + k = j + l$ (Lemma 4) and the isolated monomial diagonal support $U_{0,0,3-r,3-r} = (-1)^r c_r/\binom{3}{r}$ (Lemma 2), we propose testing the single **symplectic sum-and-difference (Hadamard) frame** on the two symplectic pairs $\{e_0, e_3\}$ and $\{e_1, e_2\}$ of $W_3$:
$$P_{\mathrm{sd}} \;:=\; \begin{pmatrix} 1 & 0 & 0 & 1 \\ 1 & 0 & 0 & -1 \\ 0 & 1 & 1 & 0 \\ 0 & 1 & -1 & 0 \end{pmatrix} \in \mathrm{GL}_4(\mathbb{Q}),
\qquad
\Phi_{\mathrm{sd}} \;:=\; \bigl(P_{\mathrm{sd}} \otimes (P_{\mathrm{sd}}^{-1})^{\mathsf T} \otimes P_{\mathrm{sd}} \otimes (P_{\mathrm{sd}}^{-1})^{\mathsf T}\bigr)\circ \Psi_3.$$

*Why this specific non-diagonal frame is worth testing:*
1. **Genuine $2$-adic lattice change:** $\det P_{\mathrm{sd}} = 4 \notin \mathbb{Z}_{(2)}^\times$ and $(P_{\mathrm{sd}}^{-1})^{\mathsf T} = \tfrac{1}{2} P_{\mathrm{sd}}$, so $\Phi_{\mathrm{sd}}$ lies outside both the fixed-lattice $\mathrm{GL}_4(\mathbb{Z}_{(2)})^4$ limit (Appendix C.2) and the rational diagonal family closed by Theorem 6.
2. **Breaks both diagonal obstructions simultaneously:** Mixing $e_0 \leftrightarrow e_3$ (weights $\pm 3$) and $e_1 \leftrightarrow e_2$ (weights $\pm 1$) destroys the sharp torus-weight zero law $i + k = j + l$ (removing the rectangular-support obstruction of Lemma 4) and replaces isolated coordinates $c_r$ on the fixed support with mixed linear combinations, so a single even monomial coordinate no longer forces an even diagonal-support entry.
3. **Zero denominator penalty on the pairing span $\Pi_3$:** Direct matrix algebra gives
   $$P_{\mathrm{sd}} B_3 P_{\mathrm{sd}}^{\mathsf T} \;=\; 2\,\Omega, \qquad \Omega := \begin{pmatrix} 0 & -1 & 0 & 0 \\ 1 & 0 & 0 & 0 \\ 0 & 0 & 0 & 3 \\ 0 & 0 & -3 & 0 \end{pmatrix}, \qquad \det\Omega = 9 \in \mathbb{Z}_{(2)}^\times.$$
   Because $G_{\mathrm{sd}} = 2\Omega$ has uniform $2$-adic factor $2$ times a unit-determinant matrix in $\mathrm{GL}_4(\mathbb{Z}_{(2)})$, the exact pairing formulas of Appendix A.1 give $\Phi_{\mathrm{sd}}(D_3) = X_4$, $\Phi_{\mathrm{sd}}(J_3)_{ijkl} = -\delta_{i,l}\delta_{j,k}$, and $\Phi_{\mathrm{sd}}(H_3)_{ijkl} = -\Omega_{i,k}(\Omega^{-1})_{j,l} \in \mathbb{Z}_{(2)}$ — preserving the entire pairing-plane locus $\mathcal{U}_2^{(3)}$ with **zero** $2$-adic denominators on $\Pi_3$ while changing the lattice on $E_3 \setminus \Pi_3$, where both $X_4$ and all $15$ mod-$2$ residue classes can then be tested via Proposition 23.
