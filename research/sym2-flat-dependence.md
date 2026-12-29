# Repaired $\{4,4,1\}$ Merged-Word Extraction, Box-Concavity Certification, and Obstructions Beyond the $\operatorname{Sym}^2$ Edge Ceiling

All logarithms are natural. Conventions match Sections 1, 6, and 7 of [the current manuscript](https://github.com/jawest/langlands-atg/blob/0349e16802cd336440bb140c760d48f099052ef9/paper/addition-equivariant-atg.tex), [the weighted-error edge note](https://github.com/jawest/langlands-atg/blob/0349e16802cd336440bb140c760d48f099052ef9/paper/sym2-weighted-estimate.md), and [the weighted alternating-witness note](https://github.com/jawest/langlands-atg/blob/0349e16802cd336440bb140c760d48f099052ef9/paper/weighted-alternating.md): square placement $y_{\mathrm{sq}}$ with $a=(-1,0)$, $a'=(1,0)$, $b=(0,-1)$, $b'=(0,1)$, mean width $w=2\sqrt{2}$, $L_3=w\log 3=3.10734480\ldots$, $M_3=4\log 3=4.39444915\ldots$, $K=2^{\sqrt{2}-1}$, $\kappa=\log K=(\sqrt{2}-1)\log 2$, and $R(T)=\exp(F(T)/w)$ ($R(0)=0$).

The universal interval for the irreducible symmetric square $W_2 = \operatorname{Sym}^2 \mathbf{Q}^2$ is
$$c_* := 4\log 3 - 2\sqrt{2}\log 4 = 0.47341658\ldots \;\le\; C_2(F) \;\le\; (4 - 2\sqrt{2})\log 3 = 1.28710435\ldots$$
for every admissible ATG flat $F$. The separate edge-line supremum $\beta(F) = \sup_{\lambda \in \mathbf{Q}^\times} F(H + \lambda J) - L_3$ currently satisfies $\beta(F) > 0.39452249281$, with a proved ceiling of $0.39452249282$ for common-marginal, unmerged-block weighted-error extraction (`paper/sym2-weighted-estimate.md`, §§4–5).

---

## Executive summary

1. **Main result — Repaired one-hash $\{4,4,1\}$ extraction and continuous-box certification (§§3–4).**
   - **Rank-1 collision and exact classification (Proposition 3.2):** The binary rank-2 step of `paper/sym2-weighted-estimate.md` §3 fails after the weight-sum merge $\{4,4,1\}$. We reproduce the explicit 8-column common-type collision $(A, B)$ with leg histogram $(3,4,1)$, sharing only leg 4 and having signed difference rows $(v, -2v, v, 0)$ (conditional hash rank $1$). Fixing any one leg, there are **exactly three** genuinely 1-word-sharing rank-1 signed-difference lines—$(1,-2,1,0)$, $(1,1,-2,0)$, and $(2,-1,-1,0)$—each consisting of $4$ pairwise-disjoint unordered column pairs. Moreover, exact rational linear algebra ($\mathbf{Q}$-rank $8$, nullity $4$) proves that **no second non-affine single-slot conservation law** $\sum_{i=1}^4 \beta_i(x_i) = 0$ exists on $S_{\{4,4,1\}}$, so no second single-slot tight hash can force rank 2 without losing the $p_n^{-2}$ target survival rate.
   - **Repair inside the one-hash scheme (Theorem 3.3):** Direct counting and weighting along the $4 \times 3 = 12$ rank-1 lines—combined with the 3-participant and independent/dependent 2-participant accounting of `paper/weighted-alternating.md` §2 (which is also needed because the crude adjacent-pair bound $E + 3b - H(P_{\mathrm{adj}}) < \theta$ fails on $\{4,4,1\}$)—completely repairs one-hash extraction on $S_{\{4,4,1\}}$ without changing the $1/3$ marking penalty.
   - **Block-value non-monotonicity fix (Theorem 3.4):** The penalized score $\Phi_P(r) = H(p) + \frac{1}{3}(H(P) + 4\sum_s P(s) r_s - A_1(p; r))$ is **not monotone** in individual block log-values $r_s = \log R(B_s)$ (we exhibit explicit regimes where $\partial \Phi_P / \partial r_{0211} < 0$, so increasing $R(B_{0211})$ lowers the score). Fixing $P$ makes $\Phi_P(r)$ **concave** in $r$, and replacing $b(P; r)$ by the affine lower bound $b_{Q_0}(P; r)$ from any explicit feasible primal law $Q_0$ makes every weighted-error feasibility residual **convex** in $r$. Hence checking the $2^3 = 8$ corners of the continuous uncertainty box $\mathcal{B}$ via rigorous weak-duality upper bounds certifies both feasibility and the score simultaneously for **every** unknown flat $F$ with block values in $\mathcal{B}$.
   - **Comparison against both benchmarks (Corollary 3.5):**
     - **With currently proved block bounds** ($\mathcal{B}_{\mathrm{proved}}$: $R(B_{1010}) \in [4, 4K^2]$, $R(B_{0211}) \in [2, 4]$, $R(B_{1111}) \in [4e^{G_4}, 4K^2]$): an explicit rational target $P_{\mathrm{proved}}$ passes all 10 target/error checks at all 8 corners (max residual $-0.00790 < 0$) and rigorously certifies a $\{4,4,1\}$ bound of **`0.231132` nats**. Because the lower corner $r^{\mathrm{lo}}$ lies inside $\mathcal{B}_{\mathrm{proved}}$, no adaptive choice over $\mathcal{B}_{\mathrm{proved}}$ can exceed $0.242623$ nats. Thus **no proved $\{4,4,1\}$ score currently clears the `0.39452249282` edge ceiling or the `0.47341658` full $C_2$ lower bound.**
     - **Conditional continuous-box certificates (proving the repaired extraction itself is not obstructed):** If improved non-unmerged block bounds are proved, the same repaired one-hash 8-corner certificate **rigorously clears the `0.39452249282` edge ceiling** on $[4K, 4K^2] \times [2, 4] \times [5.25, 4K^2]$ (`0.395877` nats certified, max residual $-0.04032 < 0$), and **rigorously clears `0.47341658` for the full $C_2$ lower bound** on $[4K, 4K^2] \times [2, 4] \times [6.92, 4K^2]$ (`0.475098` nats certified, max residual $-0.01884 < 0$).
2. **Scoped counterexample to the unequal-marginal correlation extension (§2).**
   - **Theorem 2.1 (scoped to unequal leg marginals):** Both the PSD correlation inequality and grouped pressure lower bound of `paper/sym2-weighted-estimate.md` §5 fail once the four leg word distributions are allowed to be unequal, already at $n = 2$ and $c = 0$, with exact closed-form deficit $\frac{5}{4}\log 3 - \frac{9}{4}\log 2 = -0.18631580\ldots < 0$. **This counterexample is strictly scoped to the unequal-marginal extension and does not refute the published common-marginal ceiling in `paper/sym2-weighted-estimate.md` §5.**
   - **Remark 2.2 (numerical):** Finite-difference directional second derivatives along all 10 feasible basis directions around $t_*$ are negative ($\le -7.02$ at $p = 3$); mixed Hessian entries and global optimization error are not certified.
3. **Full flat-axiom check for Route 1 (§1).** Crofton cut-rank and nontrivial log-linear averages satisfy `(zero)`, `(mono)`, `(mul)`, `(push)`, and `(wire)` but provably fail `(add)` (by strict **convexity** of $u \mapsto \log(e^u + 1)$); 1-marginal Strassen spectral points provably fail `(wire)` on $y_{\mathrm{sq}}$.

---

## 1. Full flat-axiom check: why separating $C_2(F)$ across explicit flats stalls

Recall the six axioms of an ATG flat $F(T; y)$ on rational tensors placed at $y : V_0 \to \mathbf{R}^2$ (`paper/addition-equivariant-atg.tex`, §1): `(zero)`, `(mono)`, `(mul)`, `(push)`, `(wire)`, and `(add)`. At every placement $y$ with $w_y = \operatorname{mw}(y) > 0$, `(add)` together with `(mono)` and `(mul)` is equivalent to $R_y(T) := \exp(F(T; y)/w_y)$ ($R_y(0) = 0$) being **additive on direct sums**: $R_y(S \oplus T) = R_y(S) + R_y(T)$.

### Proposition 1.1 (Crofton cut-rank and log-linear averages fail `(add)`)
Let $\mu_{\mathrm{Crofton}}$ be the rigid-motion-invariant measure on affine lines $L \subset \mathbf{R}^2$ normalized so that $\frac{1}{2}\mu_{\mathrm{Crofton}}(\{L \text{ separating } p, q\}) = |p - q|$. Define the Crofton cut-rank functional
$$F_{\mathrm{cut}}(T; y) := \frac{1}{2} \int_{\text{lines } L} \log \operatorname{rk}_{A_L | B_L}(T)\, d\mu_{\mathrm{Crofton}}(L),$$
where $A_L | B_L$ is the bipartition of $V_0$ induced by $L$ (with $F_{\mathrm{cut}}(0; y) = 0$). Then:
1. $F_{\mathrm{cut}}$ satisfies `(zero)`, `(mono)`, `(mul)`, `(push)`, and `(wire)`—so it is a genuine **preflat**.
2. $F_{\mathrm{cut}}$ **fails `(add)`** at $y_{\mathrm{sq}}$. Explicitly, for $S = \operatorname{EPR}_2(1,3)$ and $T = \operatorname{EPR}_2(2,4)$ placed on $y_{\mathrm{sq}}$,
   $$R_{\mathrm{cut}}(S) = R_{\mathrm{cut}}(T) = \sqrt{2}, \qquad R_{\mathrm{cut}}(S \oplus T) = 3^{2-\sqrt{2}}\cdot 2^{\frac{3(\sqrt{2}-1)}{2}} = 2.92770437\ldots > 2\sqrt{2} = 2.82842712\ldots = R_{\mathrm{cut}}(S) + R_{\mathrm{cut}}(T).$$
3. More generally, let $F(T; y) = \int_\Omega F_\omega(T; y)\, d\nu(\omega)$ be any positive-measure log-linear average of preflats whose exponentials $R_{\omega, y} = \exp(F_\omega / w_{\omega, y})$ are additive on $\oplus$ (with $\int w_{\omega, y}\, d\nu(\omega) = w_y$). Then $R_y(S \oplus T) \ge R_y(S) + R_y(T)$ for all nonzero $S, T$, with **strict inequality** (hence failure of `(add)`) whenever the ratio $R_{\omega, y}(S)/R_{\omega, y}(T)$ is not $\nu$-almost-everywhere constant.

*Proof.* (1) Flattening rank $\operatorname{rk}_{A|B}$ is monotone under local restriction, multiplicative under Kronecker products, and invariant under regrouping legs mapped to the same point in $\mathbf{R}^2$, giving `(mono)`, `(mul)`, and `(push)`; on $\operatorname{EPR}_2(u, v)$, $\operatorname{rk}_{A_L|B_L} = 2$ iff $L$ separates $y(u)$ and $y(v)$, giving `(wire)`.

(2) On $y_{\mathrm{sq}}$, projecting onto direction $e_\theta$ ($\theta \in [0, \pi/4]$) orders the vertices $-\cos\theta < -\sin\theta < \sin\theta < \cos\theta$, giving Crofton measure $\sqrt{2}-1$ to each of the four single-vertex cuts, $2-\sqrt{2}$ to each of the two edge cuts $13|24$ and $14|23$, and $0$ to the non-separable diagonal cut $12|34$. Total measure is $4(\sqrt{2}-1) + 2(2-\sqrt{2}) = 2\sqrt{2} = w$. For $S = \operatorname{EPR}_2(1,3)$, cut ranks are $(2,1,2,1; 1,2)$ in order $(1,2,3,4; 13|24, 14|23)$, giving $F_{\mathrm{cut}}(S) = [2(\sqrt{2}-1)+(2-\sqrt{2})]\log 2 = \sqrt{2}\log 2$ and $R_{\mathrm{cut}}(S) = \sqrt{2}$; identically $R_{\mathrm{cut}}(T) = \sqrt{2}$ for $T = \operatorname{EPR}_2(2,4)$. On $S \oplus T$, cut ranks add to $(3,3,3,3; 2,4)$, giving
$$\frac{F_{\mathrm{cut}}(S \oplus T)}{w} = \frac{4(\sqrt{2}-1)\log 3 + (2-\sqrt{2})(\log 2 + \log 4)}{2\sqrt{2}} = (2-\sqrt{2})\log 3 + \frac{3(\sqrt{2}-1)}{2}\log 2,$$
whence $R_{\mathrm{cut}}(S \oplus T) = 2.92770437\ldots > 2\sqrt{2}$.

(3) Write $\alpha_\omega := w_{\omega, y}/w_y$ so $\int \alpha_\omega\, d\nu(\omega) = 1$, and $R_y(X) = \exp\bigl(\int \alpha_\omega \log R_{\omega, y}(X)\, d\nu(\omega)\bigr)$. Putting $a_\omega = R_{\omega, y}(S)$ and $b_\omega = R_{\omega, y}(T)$, Jensen's inequality applied to the **strictly convex** function $u \mapsto \log(e^u + 1)$ (second derivative $e^u/(e^u + 1)^2 > 0$) gives
$$\int \alpha_\omega \log(a_\omega + b_\omega)\, d\nu(\omega) = \int \alpha_\omega \log b_\omega\, d\nu + \int \alpha_\omega \log\!\bigl(e^{\log(a_\omega/b_\omega)} + 1\bigr)\, d\nu \;\ge\; \log\!\bigl(R_y(S) + R_y(T)\bigr),$$
with equality iff $a_\omega / b_\omega$ is $\nu$-a.e. constant. $\square$

### Proposition 1.2 (1-marginal Strassen spectral points fail `(wire)` on $y_{\mathrm{sq}}$)
Let $R$ be any real-valued functional on 4-tensors at $y_{\mathrm{sq}}$ such that there exist weights $\theta_1, \theta_2, \theta_3, \theta_4 \ge 0$ with $R(\operatorname{EPR}_2(u, v)) = 2^{\theta_u + \theta_v}$ for all $1 \le u < v \le 4$ (this holds for every quantum functional $F_\theta$ of Christandl–Vrana–Zuiddam and every Strassen upper or lower support functional $\zeta^\theta$). Then $F(T) := w \log R(T)$ **violates `(wire)`** on $y_{\mathrm{sq}}$.

*Proof.* The wire law requires $\theta_u + \theta_v = |y(u) - y(v)|/w$ for every pair $u \ne v$. Summing over opposite pairs gives $(\theta_1 + \theta_2) + (\theta_3 + \theta_4) = (\theta_1 + \theta_3) + (\theta_2 + \theta_4)$, whereas on $y_{\mathrm{sq}}$ the Euclidean distances satisfy $(2 + 2)/w = \sqrt{2} > 1 = (\sqrt{2} + \sqrt{2})/w$. $\square$

### Remark 1.3 (Crofton von Neumann entropy and modular flats)
A Crofton-weighted von Neumann entropy functional $F_{\mathrm{CE}}$ fails `(push)` without prior coincident-site merging, and after coincident-site merging still collides with Lagrange interpolation on $I_2 + \lambda s_2$ (which forces $F(I_2 + \lambda s_2) = 4\log 2$ for all but finitely many $\lambda \in \mathbf{Q}$). Modular flats (Remark 15 of the manuscript) pin $F(aH + bJ + cD) = 4\log 3$ on the $2$-adic neighborhood $v_2(a), v_2(b) > v_2(c)$ of $D$, but do not yet separate $C_2(F)$ from general flats.

---

## 2. Scoped counterexample to the unequal-marginal correlation extension

In `paper/sym2-weighted-estimate.md` §5, the ceiling for **common** leg word distributions $\mu_1 = \mu_2 = \mu_3 = \mu_4 = \mu$ on $S_n = S_1^n$ is proved from two inequalities (Eqs. (3)–(4) there):
1. $\mathbf{E}_P\bigl[\prod_{i=1}^4 f(X_i)\bigr] \ge (\mathbf{E}_\nu f)^4$ for every positive $f : \{0,1\}^n \to \mathbf{R}_{>0}$, where $P = \bigotimes_j P_j$ is the product of single-slot Gibbs optimizers;
2. $\sum_j \mathcal{A}_c(\pi_j) - 4 D_\mu \le \mathcal{A}_c(\mu) \le \sum_j \mathcal{A}_c(\pi_j) - D_\mu$.

Allowing **unequal** feasible word distributions $\mu = (\mu_1, \mu_2, \mu_3, \mu_4)$ on $\{0, 1\}^n$ (with single-slot marginals $\pi_{i,j}$, product laws $\nu_i = \bigotimes_j \pi_{i,j}$, and $D_{\mu_i} = D_{\mathrm{KL}}(\mu_i \| \nu_i)$) suggests replacing $4 D_\mu$ by $\sum_{i=1}^4 D_{\mu_i}$ and $(\mathbf{E}_\nu f)^4$ by $\prod_{i=1}^4 \mathbf{E}_{\nu_i} f_i$. While the upper bound $\mathcal{A}_c(\mu) \le \sum_j \mathcal{A}_c(\pi_{\cdot, j}) - \max_i D_{\mu_i}$ remains valid, both the PSD inequality and the pressure lower bound fail sharply once the four leg marginals differ.

> **Scope clarification:** Theorem 2.1 applies strictly to this **unequal-marginal extension**. It does **not** refute the published common-marginal ceiling in `paper/sym2-weighted-estimate.md` §5 (where $f_1 = f_2 = f_3 = f_4 = f$ and $\mu_1 = \mu_2 = \mu_3 = \mu_4 = \mu$ are enforced by the symmetry reduction).

### Theorem 2.1 (Sharp counterexample to the §5 correlation inequality for unequal marginals)
At $n = 2$ copies, with uniform single-slot marginals $\pi_{i, j} = (1/2, 1/2)$ on all four legs ($i \in \{1,2,3,4\}$, $j \in \{1,2\}$):
1. *(Failure of the unequal-function extension of Eq. (4)):* Taking $f_1 = f_2 = f_3 = \mathbf{1}_{\{00, 11\}}$ (even parity) and $f_4 = \mathbf{1}_{\{01, 10\}}$ (odd parity) gives
   $$\mathbf{E}_P\Bigl[\prod_{i=1}^4 f_i(X_i)\Bigr] = 0 \;<\; \frac{1}{16} = \prod_{i=1}^4 \mathbf{E}_{\nu_i}[f_i],$$
   and perturbing $0$ to $\delta > 0$ yields strictly positive $f_i$ with ratio $O(\delta) \to 0$.
2. *(Exact closed-form failure of the unequal-marginal lower bound in Eq. (3)):* For every $\varepsilon \in [1/4, 1/2)$, the unequal correlated marginals on $\{00, 01, 10, 11\}$ defined by
   $$\mu_1 = \mu_2 = \mu_3 = \left(\frac{1-\varepsilon}{2},\, \frac{\varepsilon}{2},\, \frac{\varepsilon}{2},\, \frac{1-\varepsilon}{2}\right), \qquad \mu_4 = \left(\frac{\varepsilon}{2},\, \frac{1-\varepsilon}{2},\, \frac{1-\varepsilon}{2},\, \frac{\varepsilon}{2}\right)$$
   are feasible on $S_2$ (strictly interior for $\varepsilon \in (1/4, 1/2)$), have uniform single-slot marginals $(1/2, 1/2)$ and $D_{\mu_i} = \log 2 - h(\varepsilon)$, and violate $\mathcal{A}_c(\mu) \ge \sum_{j=1}^2 \mathcal{A}_c(1/2) - \sum_{i=1}^4 D_{\mu_i}$. At $\varepsilon = 1/4$ and $c = 0$, the exact values are
   $$\mathcal{A}_0(\mu) = \frac{15}{4}\log 2 + \frac{1}{4}\log 3 = 2.87395500\ldots, \qquad 2\mathcal{A}_0(1/2) - \sum_{i=1}^4 D_{\mu_i} = 6\log 2 - \log 3 = 3.06027079\ldots,$$
   yielding the exact closed-form deficit
   $$\mathcal{A}_0(\mu) - \Bigl(2\mathcal{A}_0(1/2) - \sum_{i=1}^4 D_{\mu_i}\Bigr) = \frac{5}{4}\log 3 - \frac{9}{4}\log 2 = -0.18631580\ldots < 0.$$
   At $c = \kappa$ and $c = 4\kappa$, numerical Sinkhorn evaluation (marginal error $< 10^{-13}$) gives deficits $-0.18860858\ldots$ and $-0.22392206\ldots$ respectively.

*Proof.* Every $(x_1, x_2, x_3, x_4) \in S_1$ obeys $x_1 + x_2 = x_3 + x_4$, hence $x_1 \oplus x_2 \oplus x_3 \oplus x_4 = 0$ in $\mathbf{F}_2$. Summing over both slots of $S_2 = S_1^2$ gives $\operatorname{par}(w_1) \oplus \operatorname{par}(w_2) \oplus \operatorname{par}(w_3) \oplus \operatorname{par}(w_4) = 0$ for every $(w_1, w_2, w_3, w_4) \in S_2$, where $\operatorname{par}(ab) = a \oplus b$. This gives (1).

For (2), let $E_i := \{\operatorname{par}(w_i) = 1\}$. At $\varepsilon = 1/4$, $\mathbf{P}(E_1) = \mathbf{P}(E_2) = \mathbf{P}(E_3) = 1/4$ and $\mathbf{P}(E_4) = 3/4$. Since $E_4 \subseteq E_1 \cup E_2 \cup E_3$, the union bound $\frac{3}{4} = \mathbf{P}(E_4) \le \sum_{i=1}^3 \mathbf{P}(E_i) = \frac{3}{4}$ forces $Q$ to live solely on the four parity classes $(0,0,0,0)$, $(1,0,0,1)$, $(0,1,0,1)$, $(0,0,1,1)$, each with exact probability $1/4$. Explicit enumeration of $S_2$ gives exact class sizes $(6, 4, 4, 4)$: $6$ tuples $(s, s)$ in $(0,0,0,0)$, and $4$ tuples each in $(1,0,0,1)$, $(0,1,0,1)$, and $(0,0,1,1)$. Placing uniform mass within each class gives $H(Q^*) = \log 4 + \frac{1}{4}\log 6 + \frac{3}{4}\log 4 = \frac{15}{4}\log 2 + \frac{1}{4}\log 3$, matching $\mu_i$ by $0 \leftrightarrow 1$ and slot-swap symmetry. Subtracting $2\mathcal{A}_0(1/2) - 4 D_{\mu_i} = 2\log 6 - (3\log 3 - 4\log 2) = 6\log 2 - \log 3$ yields $\frac{5}{4}\log 3 - \frac{9}{4}\log 2 < 0$. Mixing $Q^*$ with the uniform law on $S_2$ gives strictly interior feasible violations for $\varepsilon \in (1/4, 1/2)$ near $1/4$. $\square$

### Remark 2.2 (Numerical local curvature of the 2-copy unequal-marginal score)
Define the per-copy unequal-marginal weighted score $S_p(\mu) := \frac{w}{2}\bigl[\frac{1}{4}\sum_{i=1}^4 H(\mu_i) + 2((1-\bar t)\log 2 - \log 3) + (\mathcal{A}_{(p+1)\kappa}(\mu) - \mathcal{A}_\kappa(\mu))/p\bigr]$ on $S_2$. At the parity point $\varepsilon = 1/4$, both $\mathcal{A}_\kappa$ and $\mathcal{A}_{4\kappa}$ drop together, so $S_3$ does not gain. **Numerical diagnostic (uncertified):** centered finite differences ($\varepsilon = 10^{-4}$) along the 10-element basis of the feasible tangent space at the product optimum $t_* = 0.23729643\ldots$ (four Klein-$4$ correlation modes and six single-slot marginal modes) yield negative directional second derivatives along every basis vector at $p \in \{1, 2, 3\}$ (all $\le -7.02$ at $p = 3$). Because we have not certified the full $10 \times 10$ Hessian matrix (including mixed off-diagonal entries) or global optimization error, this is reported strictly as numerical evidence rather than a proved local or global unequal-marginal ceiling.

---

## 3. $\{4,4,1\}$ merged-word extraction: rank-1 collisions, one-hash repair, and box-concavity certification

### 3.1 Classification of 2-copy tight merges and block-value intervals

### Proposition 3.1 (Complete classification of tight 2-copy merged-word partitions)
Let $\alpha : \{00, 01, 10, 11\} \to \mathbf{Z}$ merge two or more of the four 2-copy flag words of $S_2 = S_1 \times S_1$ into a coarse partition whose induced support on $S_2$ is tight via $\alpha(w_1) + \alpha(w_2) = \alpha(w_3) + \alpha(w_4)$. Up to relabelling and swapping the two copies, there are **exactly two** genuinely 2-copy merged partitions apart from single-copy projection $\{6, 3\}$:
1. **Weight-sum merge $\{4, 4, 1\}$** ($\alpha(xy) = x + y \in \{0, 1, 2\}$): merges `01` and `10` into a 4-letter block `1`, leaving `0` $= \{0,1\}^2$ (size 4) and `2` $= \{(2,2)\}$ (size 1). Its coarse support $S_{\{4,4,1\}} = \{(x_1, x_2, x_3, x_4) \in \{0,1,2\}^4 : x_1 + x_2 = x_3 + x_4\}$ has $19$ tuples in $7$ symmetry orbits: `0000` (1), `1010` (4), `0202` (4), `0211` (4), `1111` (1), `1212` (4), `2222` (1).
2. **Weight-difference merge $\{5, 2, 2\}$** ($\alpha(xy) = y - x \in \{-1, 0, 1\}$): merges `00` and `11` into a 5-letter block.

*Proof.* Since $(00, 11, 01, 10) \in S_2$, tightness forces $\alpha(00) + \alpha(11) = \alpha(01) + \alpha(10)$. Non-injective nonconstant solutions fall into $\alpha(01) = \alpha(10)$ ($\{4,4,1\}$), $\alpha(00) = \alpha(11)$ ($\{5,2,2\}$), or $\alpha(00) \in \{\alpha(01), \alpha(10)\}$ (single-copy projections). $\square$

For $(I_3 + \lambda s_3)^{\otimes 2}$ ($\lambda \ne 0, -1$) with $k = F(I_2 + \lambda s_2)/w - \log 2 \in [0, \kappa]$ (approaching $\kappa$ by binary interpolation, `paper/sym2-weighted-estimate.md` §2), the $7$ block orbits of $\{4,4,1\}$ have the following **proved** exact values and two-sided intervals (as $k \to \kappa$):

| Orbit | Count | Tensor structure & exact rational flattening ranks | Proved lower bound $R^{\mathrm{lo}}$ | Proved upper bound $R^{\mathrm{up}}$ | Status |
|---|---:|---|---:|---:|---|
| `0000` | 1 | $(I_2 + \lambda s_2)^{\otimes 2}$ | $4e^{2k} \to 4K^2 = 7.102993$ | $4e^{2k} \to 4K^2$ | **Exact** |
| `0202` | 4 | $\operatorname{EPR}_4$ along one edge | $2$ | $2$ | **Exact** |
| `1212` | 4 | $(1+\lambda)\operatorname{EPR}_4$ along one edge | $2$ | $2$ | **Exact** |
| `2222` | 1 | scalar $(1+\lambda)^2$ | $1$ | $1$ | **Exact** |
| `1010` | 4 | $4\times 4\times 4\times 4$; $\operatorname{rk}_{13\|24}=7$, $\operatorname{rk}_{14\|23}=16$ ($\lambda\ne 0$) | $4$ (two-point bound) | $4K^2 = 7.102993$ ($F \le 4\log 4$) | **Interval** |
| `0211` | 4 | dim 1 on one leg; sum of two $\operatorname{EPR}_2 \otimes \operatorname{EPR}_2$ ($R=2$ each) | $2$ (projection) | $4$ (subadd. on $y_{\mathrm{sq}}$; $3.6139$ on $y_{134}$) | **Interval** |
| `1111` | 1 | $4\times 4\times 4\times 4$; $\operatorname{rk}_{13\|24}=\operatorname{rk}_{14\|23}=16$ ($\lambda\ne 0,-1$); 6-block $\{L,R\}$-support matching $U_4$ | $4e^{G_4(k)} \to 4e^{G_4} = 4.625529$ | $4K^2 = 7.102993$ ($F \le 4\log 4$) | **Interval** |

Here $G_4(k) = \frac{1}{3}\log\frac{2+e^{4k}}{2+e^k}$ (`paper/weighted-alternating.md`, Eq. (1)), $4\log 4 = w\log(4K^2)$ is the universal $4$-letter cap on $y_{\mathrm{sq}}$ (`Symmetric-powers-ATG.md`, §1), and for `0211`, dropping the 1-dimensional leg by `(mul)`+`(zero)` and applying `(add)` on the 3-point triangle $y_{134}$ ($w_{134} = \sqrt{2}+1$) refines the square-subadditivity cap $R(B_{0211}) \le 2 + 2 = 4$ to $2^{(3\sqrt{2}+1)/(2\sqrt{2})} = 3.613892\ldots$; all certificates below hold even on the wider square-subadditivity interval $[2, 4]$.

---

### 3.2 Exact reproduction of the rank-1 collision, classification, and no-second-tight-hash lemma

In the binary proof (`paper/sym2-weighted-estimate.md`, §3), an unintended tuple sharing exactly one word with a target has conditional hash rank $2$ because three nonzero entries in $\{-1, +1\}$ cannot sum to zero. On the ternary support $S_{\{4,4,1\}}$, entries of the signed difference rows lie in $\{-2, -1, 0, 1, 2\}$, so that argument fails.

### Proposition 3.2 (Rank-1 collisions on $S_{\{4,4,1\}}$ and non-existence of a second single-slot tight hash)
1. **Explicit common-type rank-1 collision:** The two $8$-column tuples in $S_{\{4,4,1\}}^8$,
   $$A = (0211,\, 1001,\, 2011,\, 0110,\, 1102,\, 0110,\, 1120,\, 1001),$$
   $$B = (1001,\, 0211,\, 2011,\, 0110,\, 1102,\, 0110,\, 1120,\, 1001),$$
   have every column in $S_{\{4,4,1\}}$, coarse histogram $(3, 4, 1)$ on all four legs of both $A$ and $B$, and share **only leg 4** (word `11102001`). With signs $(+, +, -, -)$, their four signed difference rows are $(+v, -2v, +v, 0)$ where $v = (1, -1, 0, 0, 0, 0, 0, 0)$, which has **rank $1$** over $\mathbf{Q}$ and over every prime field $\mathbf{F}_{p_n}$.
2. **Complete classification of 1-word-sharing rank-1 lines:** Fixing leg 4 (and symmetrically any other leg), every distinct tuple $B \in S_{\{4,4,1\}}^n$ sharing **only** leg 4 with $A$ whose signed difference matrix $D = (D_1, D_2, D_3, 0)$ has rank $1$ over $\mathbf{F}_{p_n}$ ($p_n > 8$) satisfies $(D_{1,t}, D_{2,t}, D_{3,t}) = v_t(c_1, c_2, c_3)$ with $v_t \in \{-1, 0, +1\}$ for all $t$, where $(c_1, c_2, c_3, 0)$ is one of **exactly three** projective directions:
   - $L_1 = (1, -2, 1, 0)$ (contains $(A, B)$): $4$ disjoint pairs $\{0211, 1001\}$, $\{0220, 1010\}$, $\{1212, 2002\}$, $\{1221, 2011\}$;
   - $L_2 = (1, 1, -2, 0)$: $4$ disjoint pairs $\{0000, 1120\}$, $\{0101, 1221\}$, $\{1001, 2121\}$, $\{1102, 2222\}$;
   - $L_3 = (2, -1, -1, 0)$: $4$ disjoint pairs $\{0101, 2011\}$, $\{0110, 2020\}$, $\{0202, 2112\}$, $\{0211, 2121\}$.

   In each of the $4 \times 3 = 12$ rank-1 lines, the $8$ endpoints are **pairwise disjoint**: every column $s \in S_{\{4,4,1\}}$ has **at most one** partner $s'$ on a given line.
3. **No second single-slot tight conservation law:** The homogeneous linear system $\sum_{i=1}^4 \beta_i(x_i) = 0$ ($s = (x_1, x_2, x_3, x_4) \in S_{\{4,4,1\}}$) in the $12$ variables $(\beta_i(0), \beta_i(1), \beta_i(2))_{i=1}^4$ has exact $\mathbf{Q}$-rank $8$ and nullity $4$, spanned by the $3$ constant shifts ($\beta_i \equiv c_i$, $\sum c_i = 0$) and the single affine relation $x_1 + x_2 - x_3 - x_4 = 0$. Consequently, no second single-slot tight linear hash exists on $S_{\{4,4,1\}}$ that maintains $p_n^{-2}$ target survival while pushing rank-1 collisions to rank $2$.

*Proof.* (1) Direct coordinate verification (replayed exactly in `checks/sym2_flat_dependence.py`).

(2) Every $2 \times 2$ minor of $D$ has entries in $\{-2, -1, 0, 1, 2\}$ and determinant in $[-8, 8]$, so $\operatorname{rk}_{\mathbf{F}_{p_n}}(D) = \operatorname{rk}_{\mathbf{Q}}(D)$ for all $p_n > 8$. If $\operatorname{rk}_{\mathbf{Q}}(D) = 1$ with $D_1, D_2, D_3$ all nonzero and $D_1 + D_2 + D_3 = 0$, then $(D_{1,t}, D_{2,t}, D_{3,t}) = v_t(c_1, c_2, c_3)$ for a primitive integer vector $(c_1, c_2, c_3)$ with $c_i \ne 0$ and $c_1 + c_2 + c_3 = 0$. Since $|v_t c_i| \le 2$ whenever $v_t \ne 0$, we must have $\max |c_i| = 2$ and $|v_t| = 1$, leaving only the three permutations of $(1, 1, -2)$ up to sign. In each line the coordinate with $|\Delta x_i| = 2$ forces $x_i \in \{0, 2\}$ and uniquely pairs $0 \leftrightarrow 2$, so the $4$ unordered column pairs are pairwise disjoint.

(3) Comparing $(0,0,0,0), (1,0,1,0), (0,1,1,0), (1,1,2,0) \in S_{\{4,4,1\}}$ gives $\beta_3(1)-\beta_3(0) = \beta_1(0)-\beta_1(1) = \beta_3(2)-\beta_3(1)$, forcing $\beta_3$ (and by symmetry all $\beta_i$) to be affine; the $19 \times 12$ constraint matrix has exact $\mathbf{Q}$-rank $8$. $\square$

---

### 3.3 Repaired one-hash extraction on $S_{\{4,4,1\}}$ (full accounting)

Even though Proposition 3.2(3) rules out adding a second single-slot tight hash, the one-hash extraction itself **does not fail**: just as in `paper/weighted-alternating.md` §2 for $r \ge 3$, direct counting and weighting over the $12$ rank-1 lines—together with the 3-participant and 2-participant (independent and dependent) accounting—repairs extraction completely with the **same $1/3$ marking penalty**.

Fix a symmetric rational target distribution $P$ on $S_{\{4,4,1\}}$ (invariant under $1 \leftrightarrow 2$, $3 \leftrightarrow 4$, and $(1,2) \leftrightarrow (3,4)$) with common leg marginal $p = (p_0, p_1, p_2)$ on all four legs. Let $r = (r_s)_{s \in S_{\{4,4,1\}}}$ be the true (unknown) block log-values $r_s = \log R(B_s)$ of a flat $F$ on $(I_3 + \lambda s_3)^{\otimes 2}$ (constant on each of the 7 symmetry orbits). Define:
- $E := H(P)$, $h := H(p)$, $\theta := (E - h)/2$, $u(P; r) := \sum_{s \in S_{\{4,4,1\}}} P(s) r_s$;
- $A_1(p; r) := \max_{Q : \mathrm{marg}_i(Q) = p} \bigl(H(Q) + \sum_s Q(s) r_s\bigr)$ and $b(P; r) := \frac{1}{3}\bigl(A_1(p; r) - E - u(P; r)\bigr) \ge 0$;
- Pair entropies $H_{\mathrm{adj}} := H(P_{13})$ and $H_{\mathrm{opp}} := H(P_{12})$;
- For each of the three rank-1 lines $L \in \{L_1, L_2, L_3\}$ fixing leg 4, the **unweighted target-collision rate** and **weighted rank-1 error rate**:
  $$R_1^{\mathrm{tgt}}(P; L) := \sum_{\{s, s'\} \in L} \bigl(P(s) + P(s')\bigr)\, h_{\mathrm{bin}}\!\left(\frac{P(s)}{P(s) + P(s')}\right),$$
  $$R_1^{\mathrm{wt}}(P, r; L) := \sum_{\{s, s'\} \in L} \Bigl(P(s)\log\bigl(1 + e^{r(s') - r(s)}\bigr) + P(s')\log\bigl(1 + e^{r(s) - r(s')}\bigr)\Bigr);$$
- For $(i, j) \in \{(1, 3), (1, 2)\}$ with complementary legs $(k, l)$, the **histogram-constrained pair-completion weighted rate**:
  $$e_{ij}^{\mathrm{wt}}(P, r) := \max_{\substack{Q \text{ on } S_{\{4,4,1\}} \\ Q_{ij} = P_{ij},\; Q_k = Q_l = p}} \Bigl(H(Q) + \sum_s Q(s) r_s\Bigr) - H(P_{ij}) - u(P; r);$$
- And the **dependent 2-participant weighted rate** over the $6$ possible nonzero rational step-ratios $\alpha \in \{-2, -1, -\frac{1}{2}, \frac{1}{2}, 1, 2\}$:
  $$e_{ij}^{\mathrm{dep}}(P, r) := \max_{\alpha \in \{\pm 2, \pm 1, \pm \frac{1}{2}\}} \sum_{s \in S_{\{4,4,1\}}} P(s) \log\!\left(1 + \sum_{\substack{d \in \{\pm 1, \pm 2\},\; \alpha d \in \mathbf{Z} \\ e_{ij}(s, d),\, t_{ij}(s, d, \alpha d) \in S_{\{4,4,1\}}}} e^{r(e_{ij}(s, d)) - r(s)}\right),$$
  where for $(i,j)=(1,3)$ we set $e_{13}(s, d) = (s_1, s_2 + d, s_3, s_4 + d)$ and $t_{13}(s, d, c) = (s_1 + c, s_2 + d, s_3 + c, s_4 + d)$, and for $(i,j)=(1,2)$ we set $e_{12}(s, d) = (s_1, s_2, s_3 + d, s_4 - d)$ and $t_{12}(s, d, c) = (s_1 + c, s_2 - c, s_3 + d, s_4 - d)$.

### Theorem 3.3 (Repaired one-hash $\{4,4,1\}$ weighted-error extraction)
Suppose a symmetric rational target law $P$ on $S_{\{4,4,1\}}$ satisfies the following ten strict inequalities at the flat's block log-values $r$:
1. *(Unweighted target pruning):* $\max_{L \in \{L_1, L_2, L_3\}} R_1^{\mathrm{tgt}}(P; L) < \theta$, $E - H_{\mathrm{adj}} < \theta$, and $E - H_{\mathrm{opp}} < \theta$.
2. *(4-participant rank-1 errors):* $\max_{L \in \{L_1, L_2, L_3\}} R_1^{\mathrm{wt}}(P, r; L) < \theta + 3 b(P; r)$.
3. *(3-participant errors):* $e_{\mathrm{adj}}^{\mathrm{wt}}(P, r) < \theta + 2 b(P; r)$ and $e_{\mathrm{opp}}^{\mathrm{wt}}(P, r) < \theta + 2 b(P; r)$.
4. *(2-participant independent errors):* $e_{\mathrm{adj}}^{\mathrm{wt}}(P, r) + (E - H_{\mathrm{adj}}) < 2\theta + b(P; r)$ and $e_{\mathrm{opp}}^{\mathrm{wt}}(P, r) + (E - H_{\mathrm{opp}}) < 2\theta + b(P; r)$.
5. *(2-participant dependent errors):* $e_{\mathrm{adj}}^{\mathrm{dep}}(P, r) < \theta + b(P; r)$ and $e_{\mathrm{opp}}^{\mathrm{dep}}(P, r) < \theta + b(P; r)$.

Then for $T = I_3 + \lambda s_3$ ($\lambda \ne 0, -1$), the flat $F$ satisfies
$$\frac{F(T) - L_3}{w} \;\ge\; \frac{1}{2}\Bigl(H(p) + \frac{H(P) + 4 u(P; r) - A_1(p; r)}{3} - 2\log 3\Bigr) =: \frac{\Phi_P(r)}{w}.$$

*Proof.* Take $n$ clearing the denominators of $P$ and restrict each leg of $T^{\otimes 2n}$ to coarse words in $\{0, 1, 2\}^n$ of exact type $p$. Hash each signed word (signs $+, +, -, -$) by a common uniform dot product modulo a prime $p_n$ of log rate $\theta + \eta$ ($\eta > 0$ small, $p_n > 8$) plus uniform sum-zero shifts, scaling the four hashes by $(1, 1, 1, -1/3)$ and keeping words landing in a Behrend set $B \subset \mathbf{F}_{p_n}$ of size $p_n^{1-o(1)}$ where $a + b + c = 3d$ forces $a = b = c = d$.

**Step 1 (Target survivors and matching pruning).** A fixed target $T^{(0)}$ of exact joint type $P$ has $\exp(n E + o(n))$ peers and survives the hash with probability $p_n^{-2 - o(1)}$; conditional on its survival, the dot-product vector remains uniform. Any other target $T'$ sharing at least one word with $T^{(0)}$ must share its common Behrend hash value $h \in B$, hence survives conditionally with probability $p_n^{-j}$ where $j = \operatorname{rk}_{\mathbf{F}_{p_n}}(T' - T^{(0)}) = \operatorname{rk}_{\mathbf{Q}}(T' - T^{(0)}) \in \{1, 2\}$ (since $p_n > 8$ exceeds every $2\times 2$ minor determinant). Suppressing polynomial factors and the $O(1)$ choices of shared leg(s)/line:
- *1 word shared, rank 2:* conditional multinomial count $\le \exp(n(E - h) + o(n)) = \exp(2n\theta + o(n))$, survival $p_n^{-2} \implies e^{-2n\eta + o(n)} = o(1)$.
- *1 word shared, rank 1:* by Proposition 3.2(2), $T' - T^{(0)}$ lies on one of $12$ lines $L$, each partitioning $8$ columns into $4$ disjoint pairs $\{s, s'\}$. Preserving the exact joint type $P$ requires equal flip counts $s \to s'$ and $s' \to s$ on each pair, giving count $\prod_{\{s,s'\}\in L} \binom{n(P(s)+P(s'))}{n P(s)} = \exp(n R_1^{\mathrm{tgt}}(P; L) + o(n))$. With survival $p_n^{-1}$, condition (1) makes the collision probability $o(1)$.
- *2 words shared:* rank $1$ ($p_n^{-1}$), target count $\exp(n(E - H(P_{ij})) + o(n))$; condition (1) makes this $o(1)$.
- *3 words shared:* impossible for $T' \ne T^{(0)}$ by tightness $x_1 + x_2 = x_3 + x_4$.

Deleting every surviving target touched by another surviving target removes an $o(1)$ fraction in expectation and leaves a **matching** of surviving targets (every surviving word belongs to at most one pruned target).

**Step 2 (Marking and weighted error accounting).** Mark each pruned surviving target independently with probability $\rho = e^{-n(b + \eta)}$, where $b = b(P; r)$, and project each leg onto the union of marked words. Because the pruned targets form a matching, each word of an extraneous error tuple $E'$ comes from a unique pruned target, and by tightness no pruned target supplies $3$ words of $E'$. Conditioning on the hash realization (which fixes the matching deterministically) and taking expectations over the independent marking coins and then over the hashes conditional on the charged target $T^{(1)}$ passing the hash, it suffices to show the conditional expected error charge (in units of $R(T^{(1)}) = e^{n u(P; r)}$) is $o(\rho)$ for each participant partition of $\{1, 2, 3, 4\}$:
- **4 participants (`1+1+1+1`), rank 2:** Charge to $T^{(1)}$ (factor $4$). Weighted completions of one word have rate $\le A_1(p; r) - u(P; r) - h = 2\theta + 3b$; conditional survival is $p_n^{-2}$ and marking probability is $\le \rho^4$, giving $e^{n(2\theta + 3b) + o(n)} p_n^{-2} \rho^4 = e^{-n(5\eta) + o(n)} \rho = o(\rho)$.
- **4 participants (`1+1+1+1`), rank 1:** By Proposition 3.2(2), $E' - T^{(1)}$ lies on one of $12$ lines $L$ with $4$ disjoint column pairs $\{s, s'\}$. Summing relative weights $\prod_t (1 + e^{r(s') - r(s)})$ over all binary flip patterns (ignoring even the leg-histogram constraint) gives total weighted count $\le \exp(n R_1^{\mathrm{wt}}(P, r; L) + o(n))$. With conditional survival $p_n^{-1}$ and marks $\le \rho^4$, condition (2) gives $e^{n R_1^{\mathrm{wt}}(P, r; L) + o(n)} p_n^{-1} \rho^4 = o(\rho)$.
- **3 participants (`2+1+1`):** Charge to the unique target $T^{(1)}$ supplying pair $(i, j)$. The error $E'$ has exact leg marginals $p$ on the complementary legs $(k, l)$ and agrees with $T^{(1)}$ on $(i, j)$ (which has empirical distribution $P_{ij}$), so weighted completions have log rate at most $e_{ij}^{\mathrm{wt}}(P, r)$. Conditional survival is $p_n^{-1}$ and marks $\le \rho^3$; condition (3) gives $e^{n e_{ij}^{\mathrm{wt}}(P, r) + o(n)} p_n^{-1} \rho^3 = o(\rho)$.
- **2 participants (`2+2`):** $T^{(1)}$ supplies pair $(i, j)$ and $T^{(2)} \ne T^{(1)}$ supplies complementary pair $(k, l)$. If $T^{(1)}$ has Behrend hash $h$ and $T^{(2)}$ has Behrend hash $h'$, then $E'$ has two tested hashes equal to $h$ and two equal to $h'$, so $a + b + c = 3d$ reduces to $2h = 2h'$, forcing $h = h'$ (as $p_n > 2$). Thus both $D^{(1)} = E' - T^{(1)}$ (nonzero on $(k, l)$) and $D^{(2)} = T^{(2)} - E'$ (nonzero on $(i, j)$) must be orthogonal to the dot-product vector mod $p_n$.
  - *Independent equations ($\operatorname{rk}_{\mathbf{F}_{p_n}}(D^{(1)}, D^{(2)}) = 2$):* Conditional survival is $p_n^{-2}$ and marks $\rho^2$. Choosing $E'$ (weighted rate $\le e_{ij}^{\mathrm{wt}}(P, r)$) and then an unweighted target $T^{(2)}$ of type $P$ sharing pair $(k, l)$ with $E'$ (forcing $E'$'s $(k,l)$-marginal to equal $P_{kl}$, hence $\le e^{n(E - H(P_{kl})) + o(n)}$ choices) gives $e^{n(e_{ij}^{\mathrm{wt}}(P, r) + E - H(P_{kl})) + o(n)} p_n^{-2} \rho^2 = o(\rho)$ by condition (4).
  - *Dependent equations ($D^{(2)} \equiv \alpha D^{(1)} \pmod{p_n}$):* Since entries of $D^{(1)}, D^{(2)}$ lie in $\{-2,-1,0,1,2\}$ and $p_n > 8$, the ratio $\alpha$ must lie in $\{-2, -1, -\frac{1}{2}, \frac{1}{2}, 1, 2\}$ and $D^{(2)} = \alpha D^{(1)}$ holds identically over $\mathbf{Q}$. Given $T^{(1)}$, $\alpha$, and the step vector $d \in \{-2,-1,0,1,2\}^n$, both $E'$ and $T^{(2)}$ are uniquely determined, so the total weighted count is at most $\exp(n e_{ij}^{\mathrm{dep}}(P, r) + o(n))$. With conditional survival $p_n^{-1}$ and marks $\rho^2$, condition (5) gives $o(\rho)$.

**Step 3 (Extraction inequality).** Subadditivity of $R$ gives $R(D' + E') \ge R(D') - \sum R(\text{error})$. Taking expectations leaves $(1 - o(1)) \exp(n(h + u(P; r) - b - 3\eta) + o(n))$ in $R$-units for $T^{\otimes 2n}$. Taking $\frac{1}{2n}\log$, subtracting $\log 3$, and sending $\eta \downarrow 0$ yields $\Phi_P(r)/w$. $\square$

---

### 3.4 Fixing block-value non-monotonicity: exact box-concavity and weak-duality certification

For any fixed target law $P$, the partial derivative of the score with respect to an orbit log-value $r_o$ is
$$\frac{\partial \Phi_P(r)}{\partial r_o} = \frac{w}{6}\Bigl(4 P(o) - Q_1^*(o; r)\Bigr),$$
where $Q_1^*(\cdot; r)$ is the Gibbs maximizer of $A_1(p; r)$. Whenever an error-heavy orbit has $Q_1^*(o; r) > 4 P(o)$, **increasing its block value strictly lowers the score**—and the same occurs for the adaptive score $\Psi(p; r) := \max_P \Phi_P(r) = \frac{w}{2}(H(p) + (A_4(p; r) - A_1(p; r))/3 - 2\log 3)$. Explicitly, at $p_{\mathrm{hi}} = (0.489014, 0.470828, 0.040158)$ and $R_{1010} = 4K, R_{1111} = 4K^2$, the optimal target $P_{\mathrm{hi}}$ has $4 P_{\mathrm{hi}}(0211) - Q_1^*(0211) = -0.0053 < 0$ at $R_{0211} = 2$ (and $-0.0361$ at $R_{0211} = 3.614$), so raising $R(B_{0211})$ from $2$ to $3.614$ **lowers** $\Phi_{P_{\mathrm{hi}}}$ from $0.487991$ down to $0.482298$. Thus lower bounds on uncertain blocks **cannot** be substituted into $\Phi_P$ or $\Psi$ monotonically.

### Theorem 3.4 (Continuous-box concavity and convex weak-duality certification)
Let $\mathcal{B} = \prod_{o \in \mathcal{O}} [r_o^{\mathrm{lo}}, r_o^{\mathrm{up}}]$ be any compact log-value box for the $7$ orbits of $S_{\{4,4,1\}}$, with corner set $\operatorname{vert}(\mathcal{B})$ ($|\operatorname{vert}(\mathcal{B})| \le 2^m$ where $m = 3$ is the number of uncertain orbits `1010`, `0211`, `1111`). Fix a symmetric rational target law $P$ (marginal $p$) and **any** explicit feasible symmetric distribution $Q_0$ on $S_{\{4,4,1\}}$ with exact marginal $\mathrm{marg}_i(Q_0) = p$, and set the affine lower bound
$$b_{Q_0}(P; r) := \frac{1}{3}\Bigl(H(Q_0) - H(P) + \sum_{s \in S_{\{4,4,1\}}} (Q_0(s) - P(s))\, r_s\Bigr) \;\le\; b(P; r) \qquad (\forall r \in \mathcal{B}).$$
Then:
1. **Exact corner minimum of the score:** $r \mapsto \Phi_P(r)$ is **concave** on $\mathcal{B}$, so $\min_{r \in \mathcal{B}} \Phi_P(r) = \min_{r \in \operatorname{vert}(\mathcal{B})} \Phi_P(r)$. Moreover, at each corner $r \in \operatorname{vert}(\mathcal{B})$, any dual vector $\lambda = (\lambda_0, 0, \lambda_2) \in \mathbf{R}^3$ gives the rigorous weak-duality upper bound
   $$A_1(p; r) \;\le\; \log\!\left(\sum_{s \in S_{\{4,4,1\}}} \exp\Bigl(r_s + \sum_{i=1}^4 \lambda_{s_i}\Bigr)\right) - 4 \sum_{v=0}^2 p_v \lambda_v,$$
   hence a rigorous lower bound on $\Phi_P(r)$ with no optimization-error assumption.
2. **Exact corner maximum of all feasibility residuals:** Every error-rate function $r \mapsto R_1^{\mathrm{wt}}(P, r; L)$, $r \mapsto e_{ij}^{\mathrm{wt}}(P, r)$, and $r \mapsto e_{ij}^{\mathrm{dep}}(P, r)$ is **convex** on $\mathcal{B}$. Because $b_{Q_0}(P; r)$ is **affine** in $r$, each of the seven weighted residuals in Theorem 3.3(2)–(5) with $b(P; r)$ replaced by $b_{Q_0}(P; r)$ is **convex** on $\mathcal{B}$, hence attains its global maximum over the continuous box $\mathcal{B}$ at a corner $r \in \operatorname{vert}(\mathcal{B})$. At each corner, $e_{ij}^{\mathrm{wt}}(P, r)$ is rigorously upper-bounded by weak duality over any dual multipliers $(\lambda_k, \lambda_l)$.

Consequently, if the three $r$-independent inequalities of Theorem 3.3(1) hold and all seven affine-lower-bounded convex residuals are strictly negative at every corner $r \in \operatorname{vert}(\mathcal{B})$ (via weak duality), then Theorem 3.3 holds **simultaneously for every unknown flat $F$ with block values in $\mathcal{B}$**, certifying
$$\beta(F) \;\ge\; \min_{r \in \operatorname{vert}(\mathcal{B})} \Phi_P^{\mathrm{dual}}(r).$$

*Proof.* $A_1(p; r) = \max_{Q : \mathrm{marg}(Q) = p}(H(Q) + \sum Q(s) r_s)$ is a pointwise maximum of affine functions of $r$, hence convex; therefore $\Phi_P(r)$ is concave in $r$, and $A_1(p; r) \ge H(Q_0) + \sum Q_0(s) r_s$ yields $b_{Q_0}(P; r) \le b(P; r)$ identically. Likewise $e_{ij}^{\mathrm{wt}}(P, r)$ is a pointwise maximum of affine functions of $r$ minus the linear term $u(P; r)$, and $R_1^{\mathrm{wt}}$ and $e_{ij}^{\mathrm{dep}}$ are maxima of sums of log-sum-exp functions of $r$, so all three are convex in $r$. Subtracting affine multiples of $b_{Q_0}(P; r)$ preserves convexity. A concave (resp. convex) function on a compact convex polytope attains its global minimum (resp. maximum) at an extreme point. Finally, strict negativity of all ten inequalities at $k = \kappa$ persists by continuity for $k$ sufficiently close to $\kappa$, giving the lower bound on $\beta(F)$ by binary interpolation (`paper/sym2-weighted-estimate.md`, §2). $\square$

---

### 3.5 Certified results vs. the edge ceiling (`0.39452249`) and full $C_2$ bound (`0.47341658`)

Applying Theorem 3.4 with exact rational target laws $P$ and primal anchor laws $Q_0$ (denominator $10\,000$, verified in `checks/sym2_flat_dependence.py` at all $8$ corners of each continuous box using weak duality) gives the following exact accounting:

| Uncertainty box $\mathcal{B}$ for $(R_{1010}, R_{0211}, R_{1111})$ | Status of block bounds | Rational target $p$ (over $10^4$) | Worst of 10 residuals over all 8 corners | **Certified $\min_{r \in \mathcal{B}} \Phi_P^{\mathrm{dual}}(r)$** | Clears `0.39452249`? | Clears $c_* = 0.47341658$? |
|---|---|---|---:|---:|:---:|:---:|
| $[4,\; 4K^2] \times [2,\; 4] \times [4e^{G_4},\; 4K^2]$ | **Proved** | $(5901, 3399, 700)$ | $-0.007902$ (`2p_ind_adj`) | **`0.231132` nats** | **No** | **No** |
| $[4K,\; 4K^2] \times [2,\; 4] \times [5.25,\; 4K^2]$ | Conditional | $(5680, 3821, 499)$ | $-0.040321$ (`3p_adj`) | **`0.395877` nats** | **Yes** | No |
| $[4K,\; 4K^2] \times [2,\; 4] \times [6.92,\; 4K^2]$ | Conditional | $(4952, 4639, 409)$ | $-0.018835$ (`2p_ind_adj`) | **`0.475098` nats** | **Yes** | **Yes** |

*(In the conditional edge-ceiling box, the minimizing corner of $\Phi_P$ is explicitly the mixed corner $(4K, 4, 5.25)$ with $\Phi_P = 0.395877$, strictly below the all-lower corner $(4K, 2, 5.25)$ where $\Phi_P = 0.396131$—confirming that the box-concavity fix is actively binding; in the conditional $c_*$ box, $\Phi_P$ rises from $0.475098$ at $R_{0211}=2$ to $0.476280$ at $R_{0211}=3.614$ before bending down to $0.475590$ at $R_{0211}=4$.)*

### Corollary 3.5 (Exact status of the $\{4,4,1\}$ route)
1. **No unconditional gain survives with current block bounds:** On the proved uncertainty box $\mathcal{B}_{\mathrm{proved}}$, Theorem 3.4 rigorously certifies $\beta(F) \ge 0.231132$ nats (with all rank-1, 3-participant, and 2-participant collisions controlled), and because the lower corner $r^{\mathrm{lo}} = (4, 2, 4e^{G_4})$ belongs to $\mathcal{B}_{\mathrm{proved}}$, even an arbitrary flat-adaptive target $P(r)$ over $\mathcal{B}_{\mathrm{proved}}$ cannot exceed $\max_p \Psi(p; r^{\mathrm{lo}}) = 0.242623\ldots$ nats. Thus $\{4,4,1\}$ extraction with current block bounds clears **neither** the `0.39452249282` edge ceiling **nor** the `0.47341658` full $C_2$ lower bound.
2. **The obstruction is entirely in the block bounds on $B_{1010}$ and $B_{1111}$, not in the one-hash extraction:** Once future work proves non-unmerged lower bounds $R(B_{1010}) \ge 4K = 5.3303$ and $R(B_{1111}) \ge 5.25$ (resp. $6.92 < 4K^2 = 7.1030$), the repaired one-hash 8-corner certificate immediately and rigorously clears `0.39452249282` (resp. $c_* = 0.47341658$) without needing exact values for any of the three uncertain blocks.

### Remark 3.6 (Numerical frontier, $\{5,2,2\}$ merge, and off-edge rank floor)
- **Numerical $\{4,4,1\}$ frontier (pointwise, uncertified optimization error):** At exact point values with $R(B_{0211}) = 2$, numerical optimization of $\max_p \Psi(p; r)$ gives $0.4232$ at $(R_{1010}, R_{1111}) = (4, 4K^2)$ (so $R(B_{1010}) = 4$ cannot reach $c_*$ even at the $4$-letter cap $R(B_{1111}) = 4K^2$), while at $R(B_{1010}) = 4K$ the pointwise threshold is numerically $R(B_{1111}) \approx 5.203$ for $0.394522$ and $R(B_{1111}) \approx 6.858$ for $c_*$ (consistent with the rigorously certified 8-corner box values $5.25$ and $6.92$ above).
- **Weight-difference merge $\{5,2,2\}$:** Merging `00` and `11` yields proved lower bounds $R(B_{1111}(U_3^{\otimes 2})) \ge 4K^2 + K^{-2} = 7.666136\ldots$ and $R(B_{1111}(I_3+\lambda s_3)^{\otimes 2}) \ge 7.695324\ldots$, but the loss of relative entropy on the eight mixed blocks drops the numerical pointwise score to $0.2844$ ($U_3^{\otimes 2}$) and $0.3099$ ($I_3 + \lambda s_3$), well below $0.394522$.
- **Proposition 3.7 (Universal off-edge rank floor on $E_2 \setminus \ell_0$):** By Proposition 13(a)–(b) of `paper/addition-equivariant-atg.tex`, every off-edge tensor $T = aH + bJ + cD \in E_2$ ($c \ne 0$) satisfies $\max(\operatorname{rk}_{13|24}(T), \operatorname{rk}_{14|23}(T)) \ge 4$, with equality only at $[Q] = [-1:-1:1]$. Thus no asymptotic-rank preparation of any off-edge tensor from $\langle q \rangle_{1234}$ alone can prove $F(T) < w\log 4$ or improve the two-test lower bound $c_* = 4\log 3 - w\log 4$.

---

## 4. What this does and does not say about the full $C_2(F)$

- **Does NOT change the universal interval:** $0.47341658\ldots \le C_2(F) \le 1.28710435\ldots$ remains the best proved universal interval for all ATG flats $F$, and $\beta(F) > 0.39452249281$ remains the best proved universal edge-line bound.
- **Resolves the $\{4,4,1\}$ extraction question:** The rank-1 collision $(A, B)$ breaks the verbatim binary rank-2 step of `paper/sym2-weighted-estimate.md` §3, and no second single-slot tight hash exists on $S_{\{4,4,1\}}$, **but** one-hash extraction is completely repaired by explicit 12-line rank-1 accounting plus 3- and 2-participant bounds (Theorem 3.3) and continuous-box concavity + weak duality (Theorem 3.4). With current proved block bounds it certifies $0.231132$ nats (clearing neither $0.39452249$ nor $c_*$); with improved non-unmerged block bounds on $B_{1010}$ and $B_{1111}$ it rigorously clears both.
- **Scoped unequal-marginal result:** Theorem 2.1 refutes the unequal-marginal extension of the §5 correlation inequality at $n = 2$ without affecting the published common-marginal theorem.

---

## Reproducible exact check

Run with standard-library Python 3 (assertions enabled):
```bash
python3 checks/sym2_flat_dependence.py
```
This verifies: (1) the Crofton cut-rank failure of `(add)` and 1-marginal `(wire)` obstruction (§1); (2) the exact closed-form 18-tuple parity counterexample at $\varepsilon = 1/4$ ($c = 0, \kappa, 4\kappa$), strictly interior violations, and the 10-mode numerical directional curvature diagnostic (§2); (3) exact reproduction of the rank-1 collision $(A, B)$, exhaustive classification of all 6 projective lines fixing leg 4 (3 rank-1 lines of 4 disjoint pairs each), exact $\mathbf{Q}$-rank $8$ / nullity $4$ proof of no second single-slot tight hash, exact rational flattening ranks of $B_{1111}$ and $B_{1010}$, explicit non-monotonicity of $\Phi_P$ in $R(B_{0211})$, and all three weak-duality 8-corner continuous-box certificates (`0.231132` proved, `0.395877` conditional edge, `0.475098` conditional $c_*$) plus the off-edge rank floor (§3).
