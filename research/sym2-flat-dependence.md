# Repaired $\{4,4,1\}$ Merged-Word Extraction, Zero-Float Box-Concavity Certificate, and Uniform Lower Bound on $R(B_{1010})$

All logarithms are natural. Conventions match Sections 1, 6, and 7 of [the current manuscript](https://github.com/jawest/langlands-atg/blob/0349e16802cd336440bb140c760d48f099052ef9/paper/addition-equivariant-atg.tex), [the weighted-error edge note](https://github.com/jawest/langlands-atg/blob/0349e16802cd336440bb140c760d48f099052ef9/paper/sym2-weighted-estimate.md), and [the weighted alternating-witness note](https://github.com/jawest/langlands-atg/blob/0349e16802cd336440bb140c760d48f099052ef9/paper/weighted-alternating.md): square placement $y_{\mathrm{sq}}$ with $a=(-1,0)$, $a'=(1,0)$, $b=(0,-1)$, $b'=(0,1)$, mean width $w=2\sqrt{2}$, $L_3=w\log 3$, $M_3=4\log 3$, $K=2^{\sqrt{2}-1}$, $\kappa=\log K=(\sqrt{2}-1)\log 2$, and $R(T)=\exp(F(T)/w)$ ($R(0)=0$).

The universal interval for the irreducible symmetric square $W_2 = \operatorname{Sym}^2 \mathbf{Q}^2$ is
$$c_* := 4\log 3 - 2\sqrt{2}\log 4 \in [0.473416580798,\; 0.473416580799] \;\le\; C_2(F) \;\le\; (4 - 2\sqrt{2})\log 3 = 1.28710435\ldots$$
for every admissible ATG flat $F$. The separate edge-line supremum $\beta(F) = \sup_{\lambda \in \mathbf{Q}^\times} F(H + \lambda J) - L_3$ currently satisfies $\beta(F) > 0.39452249281$, with a proved ceiling of $0.39452249282$ for common-marginal, unmerged-block weighted-error extraction (`paper/sym2-weighted-estimate.md`, §§4–5).

---

## Executive summary

1. **Independently checkable, zero-float, zero-optimizer certificate for $\{4,4,1\}$ extraction (§3, `checks/sym2_441_cert.py`).**
   - **Rank-1 collision regression & exact classification (Proposition 3.2):** We keep the exact 8-column common-type collision $(A, B)$ with leg histogram $(3,4,1)$, shared leg `[4]`, and signed difference rows $(+v, -2v, +v, 0)$ (rank $1$) as an exact rational regression. Fixing any leg, there are **exactly three** genuinely 1-word-sharing rank-1 lines—$(1,-2,1,0)$, $(1,1,-2,0)$, $(2,-1,-1,0)$—each partitioning $8$ columns into $4$ pairwise-disjoint pairs, and exact linear algebra ($\mathbf{Q}$-rank $8$, nullity $4$) proves **no second single-slot tight conservation law** exists on $S_{\{4,4,1\}}$.
   - **Audited one-hash extraction (Theorem 3.3):** Every participant partition—`1+1+1+1` (rank $2$ and rank $1$), `2+1+1`, and `2+2` (independent and dependent)—is audited against the single common target normalization $\mathbf{E}[R(D')] = (1-o(1)) L_n N_{\mathrm{tgt}} p_n^{-2-o(1)} \rho$ (§3.3 table).
   - **Continuous-box concavity & zero-float certificate (Theorem 3.4, §3.5):** Because $\Phi_P(r)$ is **not monotone** in $r_o = \log R(B_o)$ (certified strictly on the conditional edge box where $\Phi_P(R_{0211}=4) \le 0.39587702 < 0.39613102 \le \Phi_P(R_{0211}=2)$), we freeze exact rational targets $P$, feasible anchors $Q_0$, and rational dual vectors for $A_1$, $e_{\mathrm{adj}}^{\mathrm{wt}}$, and $e_{\mathrm{opp}}^{\mathrm{wt}}$ at all $8$ corners of each outer box and verify all $80$ residuals per box strictly negative (`riv.hi < 0`) in pure-integer outward-rounded dyadic interval arithmetic ($S = 2^{120}$, working precision $2^{160}$; zero floats, zero `math.log/exp/sqrt`, zero optimizers):
     - **Proved box** $[4, 4K^2] \times [2, 4] \times [4e^{G_4}, 4K^2]$: certified $\min \Phi_P \ge \mathbf{0.23113246}$, worst of $80$ residuals `2p_ind_adj@c6` $\le -0.007902 < 0$. Furthermore, a frozen $N = 8$ simplex triangulation ($45$ primal vertices, $64$ dual triangles, verified in pure integer interval arithmetic) globally certifies $\max_{p \in \Delta_2} \Psi(p; r^{\mathrm{lo}}) \le \mathbf{0.37723102} < 0.39452249281 < c_*$ (the pointwise figure `0.242623` is a numerical optimum estimate inside this certified global ceiling).
     - **Conditional targets (not proved block bounds):** On $[4K, 4K^2] \times [2, 4] \times [5.25, 4K^2]$, certified $\min \Phi_P \ge \mathbf{0.39587701} > 0.39452249282$ (worst residual `3p_adj@c4` $\le -0.040320 < 0$); on $[4K, 4K^2] \times [2, 4] \times [6.92, 4K^2]$, certified $\min \Phi_P \ge \mathbf{0.47509806} > c_*$ (worst residual `2p_ind_adj@c6` $\le -0.018834 < 0$).
2. **Concrete proved block lemma raising $R(B_{1010})$ uniformly from $4$ toward $4K$ (§4, Theorem 4.1).**
   - Every block $B_s(\lambda)$ in the `1010` orbit ($s \in \{1010, 0101, 1001, 0110\}$) is an exact degree-$1$ pencil in $\lambda$ (after scaling off the overall $\lambda$ on `1001, 0110`). At $\lambda = -1$, $I_2 - s_2 \cong \operatorname{EPR}_2(1,2) \otimes \operatorname{EPR}_2(3,4)$ induces an explicit $6$-block tight partition (four edge-wire blocks $R = \sqrt{2}$ and two diagonal-wire blocks $R = 2K$).
   - Applying `Symmetric-powers-ATG.md` Lemma 3.1 directly with **zero** isometry/symmetry hypothesis on $F$ proves for every $s \in \{1010, 0101, 1001, 0110\}$:
     $$R\bigl(B_s(-1)\bigr) \;\ge\; 4 K^{1 - t_*} 2^{-t_*/2} \in [4.615870654620,\; 4.615870654914] \;>\; 4,$$
     where $t_* \in [0.227092195199, 0.227092195301]$ solves $H_{\mathrm{bin}}(t) + t\log 2 = \log 2$.
   - On the coupled $2$-copy witness $B_{1010}(-1) \otimes B_{0101}(-1)$ (and $B_{1001}(-1) \otimes B_{0110}(-1)$), equalizing leg entropies gives the exact closed-form bound
     $$\sqrt{R\bigl(B_{1010}(-1)\bigr)\, R\bigl(B_{0101}(-1)\bigr)} \;\ge\; 2\sqrt{2(1 + K^2)} \in [4.712322845755,\; 4.712322845756]$$
     (closing $53.5\%$ of the gap from $4$ to $4K = 5.330288\ldots$). Simultaneous cofinite Lagrange interpolation transfers both bounds to all but finitely many $\lambda \in \mathbf{Q} \setminus \{0, -1\}$ together with $k(\lambda) \to \kappa$.
   - Plugging the single-copy lower bound $4.615870654620$ into the zero-float verifier raises the unconditionally certified proved $\{4,4,1\}$ box bound from `0.23113246` to **`0.28848186` nats** (worst residual `3p_adj@c4` $\le -0.028166 < 0$). We also prove why this $6$-block tight partition cannot exceed $2\sqrt{2(1+K^2)} < 4K$: leg marginal $p_1(2) = 1 - t$ pins the mass on the $R = 2K$ blocks, leaving no slack for weighted-error tilting.
3. **Scoped unequal-marginal counterexample (§2) & flat-axiom obstructions (§1).** Theorem 2.1 refutes the unequal-marginal extension of `paper/sym2-weighted-estimate.md` §5 without affecting the published common-marginal theorem; Proposition 1.1(3) uses strict **convexity** of $u \mapsto \log(e^u + 1)$; the 10-mode curvature diagnostic (Remark 2.2) and pointwise frontier numbers (Remark 3.6) are labeled strictly numerical.

---

## 1. Full flat-axiom check: why separating $C_2(F)$ across explicit flats stalls

Recall the six axioms of an ATG flat $F(T; y)$ on rational tensors placed at $y : V_0 \to \mathbf{R}^2$ (`paper/addition-equivariant-atg.tex`, §1): `(zero)`, `(mono)`, `(mul)`, `(push)`, `(wire)`, and `(add)`. At every placement $y$ with $w_y = \operatorname{mw}(y) > 0$, `(add)` together with `(mono)` and `(mul)` is equivalent to $R_y(T) := \exp(F(T; y)/w_y)$ ($R_y(0) = 0$) being **additive on direct sums**: $R_y(S \oplus T) = R_y(S) + R_y(T)$.

### Proposition 1.1 (Crofton cut-rank and log-linear averages fail `(add)`)
Let $\mu_{\mathrm{Crofton}}$ be the rigid-motion-invariant measure on affine lines $L \subset \mathbf{R}^2$ normalized so that $\frac{1}{2}\mu_{\mathrm{Crofton}}(\{L \text{ separating } p, q\}) = |p - q|$. Define the Crofton cut-rank functional
$$F_{\mathrm{cut}}(T; y) := \frac{1}{2} \int_{\text{lines } L} \log \operatorname{rk}_{A_L | B_L}(T)\, d\mu_{\mathrm{Crofton}}(L),$$
where $A_L | B_L$ is the bipartition of $V_0$ induced by $L$ (with $F_{\mathrm{cut}}(0; y) = 0$). Then:
1. $F_{\mathrm{cut}}$ satisfies `(zero)`, `(mono)`, `(mul)`, `(push)`, and `(wire)`—so it is a genuine **preflat**.
2. $F_{\mathrm{cut}}$ **fails `(add)`** at $y_{\mathrm{sq}}$: for $S = \operatorname{EPR}_2(1,3)$ and $T = \operatorname{EPR}_2(2,4)$,
   $$R_{\mathrm{cut}}(S) = R_{\mathrm{cut}}(T) = \sqrt{2}, \qquad R_{\mathrm{cut}}(S \oplus T) = 3^{2-\sqrt{2}}\cdot 2^{\frac{3(\sqrt{2}-1)}{2}} = 2.92770437\ldots > 2\sqrt{2} = R_{\mathrm{cut}}(S) + R_{\mathrm{cut}}(T).$$
3. More generally, let $F(T; y) = \int_\Omega F_\omega(T; y)\, d\nu(\omega)$ be any positive-measure log-linear average of preflats whose exponentials $R_{\omega, y} = \exp(F_\omega / w_{\omega, y})$ are additive on $\oplus$ (with $\int w_{\omega, y}\, d\nu(\omega) = w_y$). Then $R_y(S \oplus T) \ge R_y(S) + R_y(T)$ for all nonzero $S, T$, with **strict inequality** (failure of `(add)`) whenever $R_{\omega, y}(S)/R_{\omega, y}(T)$ is not $\nu$-a.e. constant.

*Proof.* (1)–(2) On $y_{\mathrm{sq}}$, single-vertex cuts have Crofton measure $\sqrt{2}-1$, edge cuts $13|24$ and $14|23$ have measure $2-\sqrt{2}$, and $12|34$ has measure $0$. Cut ranks add on $S \oplus T$ from $(2,1,2,1;1,2)$ and $(1,2,1,2;1,2)$ to $(3,3,3,3;2,4)$, giving $R_{\mathrm{cut}}(S \oplus T) = 2.92770437\ldots > 2\sqrt{2}$. (3) Setting $\alpha_\omega = w_{\omega, y}/w_y$, $a_\omega = R_{\omega, y}(S)$, $b_\omega = R_{\omega, y}(T)$, Jensen's inequality applied to the **strictly convex** function $u \mapsto \log(e^u + 1)$ (second derivative $e^u/(e^u + 1)^2 > 0$) gives
$$\int \alpha_\omega \log(a_\omega + b_\omega)\, d\nu(\omega) = \int \alpha_\omega \log b_\omega\, d\nu + \int \alpha_\omega \log\!\bigl(e^{\log(a_\omega/b_\omega)} + 1\bigr)\, d\nu \;\ge\; \log\!\bigl(R_y(S) + R_y(T)\bigr),$$
with equality iff $a_\omega / b_\omega$ is $\nu$-a.e. constant. $\square$

### Proposition 1.2 (1-marginal Strassen spectral points fail `(wire)` on $y_{\mathrm{sq}}$)
Any functional $R$ with $R(\operatorname{EPR}_2(u, v)) = 2^{\theta_u + \theta_v}$ ($\theta_u \ge 0$) obeys $(\theta_1+\theta_2)+(\theta_3+\theta_4) = (\theta_1+\theta_3)+(\theta_2+\theta_4)$, violating `(wire)` on $y_{\mathrm{sq}}$ where $(2+2)/w = \sqrt{2} > 1 = (\sqrt{2}+\sqrt{2})/w$. $\square$

---

## 2. Scoped counterexample to the unequal-marginal correlation extension

> **Scope clarification:** Theorem 2.1 applies strictly to the **unequal-marginal extension** of `paper/sym2-weighted-estimate.md` §5. It does **not** refute the published common-marginal ceiling in `paper/sym2-weighted-estimate.md` §5 (where $f_1 = f_2 = f_3 = f_4 = f$ and $\mu_1 = \mu_2 = \mu_3 = \mu_4 = \mu$).

### Theorem 2.1 (Sharp counterexample to the §5 correlation inequality for unequal marginals)
At $n = 2$ copies on $S_2 = S_1^2$, with uniform single-slot marginals $\pi_{i, j} = (1/2, 1/2)$ on all four legs:
1. Taking $f_1 = f_2 = f_3 = \mathbf{1}_{\{00, 11\}}$ and $f_4 = \mathbf{1}_{\{01, 10\}}$ gives $\mathbf{E}_P\bigl[\prod_{i=1}^4 f_i(X_i)\bigr] = 0 < \frac{1}{16} = \prod_{i=1}^4 \mathbf{E}_{\nu_i}[f_i]$ (perturbing $0 \to \delta > 0$ makes $f_i > 0$ with ratio $O(\delta)$).
2. For $\varepsilon \in [1/4, 1/2)$, the feasible unequal marginals $\mu_1 = \mu_2 = \mu_3 = \bigl(\frac{1-\varepsilon}{2}, \frac{\varepsilon}{2}, \frac{\varepsilon}{2}, \frac{1-\varepsilon}{2}\bigr)$ and $\mu_4 = \bigl(\frac{\varepsilon}{2}, \frac{1-\varepsilon}{2}, \frac{1-\varepsilon}{2}, \frac{\varepsilon}{2}\bigr)$ violate $\mathcal{A}_c(\mu) \ge \sum_{j=1}^2 \mathcal{A}_c(1/2) - \sum_{i=1}^4 D_{\mu_i}$. At $\varepsilon = 1/4$ and $c = 0$, union-bound pinning onto the four parity classes $(0,0,0,0)$, $(1,0,0,1)$, $(0,1,0,1)$, $(0,0,1,1)$ of sizes $(6, 4, 4, 4)$ gives the exact closed-form deficit
   $$\mathcal{A}_0(\mu) - \Bigl(2\mathcal{A}_0(1/2) - \sum_{i=1}^4 D_{\mu_i}\Bigr) = \Bigl(\frac{15}{4}\log 2 + \frac{1}{4}\log 3\Bigr) - \bigl(6\log 2 - \log 3\bigr) = \frac{5}{4}\log 3 - \frac{9}{4}\log 2 = -0.18631580\ldots < 0.$$
   Numerical Sinkhorn evaluation (marginal error $< 10^{-13}$) gives deficits $-0.18860858\ldots$ at $c = \kappa$ and $-0.22392206\ldots$ at $c = 4\kappa$, with strictly interior violations for $\varepsilon \in (1/4, 1/2)$. $\square$

### Remark 2.2 (Numerical local curvature diagnostic)
Around the product optimum $t_* = 0.23729643\ldots$, centered finite differences ($\varepsilon = 10^{-4}$) along the 10-element basis of the feasible tangent space at $p = 3$ give negative directional second derivatives along every basis vector (all $\le -7.02$). Because mixed Hessian entries and global optimization error are not certified, this is strictly a numerical diagnostic, not a proved local or global unequal-marginal ceiling.

---

## 3. $\{4,4,1\}$ merged-word extraction: audit and zero-float box certificate

### 3.1 Classification of 2-copy tight merges and block-value intervals

### Proposition 3.1 (Tight 2-copy merged-word partitions)
On $S_2 = S_1 \times S_1$, tightness $\alpha(00)+\alpha(11)=\alpha(01)+\alpha(10)$ yields **exactly two** genuinely 2-copy merged partitions beyond single-copy projection $\{6,3\}$: the weight-sum merge $\{4,4,1\}$ ($\alpha(xy) = x+y \in \{0,1,2\}$, $19$ blocks in $7$ symmetry orbits `0000` (1), `1010` (4), `0202` (4), `0211` (4), `1111` (1), `1212` (4), `2222` (1)) and the weight-difference merge $\{5,2,2\}$ ($\alpha(xy) = y-x$). $\square$

For $(I_3 + \lambda s_3)^{\otimes 2}$ ($\lambda \ne 0, -1$) with $k \to \kappa$, the $7$ block orbits of $\{4,4,1\}$ satisfy:
- **Exact:** $R(B_{0000}) = 4e^{2k} \to 4K^2$, $R(B_{0202}) = R(B_{1212}) = 2$, $R(B_{2222}) = 1$.
- **Intervals (baseline before Theorem 4.1):** $R(B_{1010}) \in [4,\; 4K^2]$ (from $\operatorname{rk}_{14|23} = 16$ and the universal $4$-letter cap $F \le 4\log 4 = w\log(4K^2)$); $R(B_{0211}) \in [2,\; 4]$ (projection lower bound $2$; square subadditivity $2 + 2 = 4$, sharpened to $2^{(3\sqrt{2}+1)/(2\sqrt{2})} = 3.61389\ldots$ on $y_{134}$); $R(B_{1111}) \in [4e^{G_4(k)},\; 4K^2] \to [4e^{G_4},\; 4K^2]$ (`paper/weighted-alternating.md`, Eq. (1)). Theorem 4.1 below upgrades $R(B_{1010})^{\mathrm{lo}}$ from $4$ to $4K^{1-t_*}2^{-t_*/2} \ge 4.615870654620$.

---

### 3.2 Rank-1 collision regression, 3-line classification, and no-second-tight-hash lemma

### Proposition 3.2 (Rank-1 collisions on $S_{\{4,4,1\}}$ and non-existence of a second single-slot tight hash)
1. **Explicit common-type rank-1 collision (kept as an exact regression in `checks/sym2_441_cert.py`):**
   $$A = (0211,\, 1001,\, 2011,\, 0110,\, 1102,\, 0110,\, 1120,\, 1001),$$
   $$B = (1001,\, 0211,\, 2011,\, 0110,\, 1102,\, 0110,\, 1120,\, 1001)$$
   lie in $S_{\{4,4,1\}}^8$, have coarse histogram $(3,4,1)$ on all four legs, share **only leg 4**, and have signed difference rows $(+v, -2v, +v, 0)$ with $v = (1,-1,0,0,0,0,0,0)$—conditional hash rank **$1$** over $\mathbf{Q}$ and every $\mathbf{F}_{p_n}$.
2. **Complete classification:** Fixing leg 4 (and symmetrically any other leg), every distinct $B \in S_{\{4,4,1\}}^n$ sharing only leg 4 with $A$ whose signed difference matrix $D = (D_1, D_2, D_3, 0)$ has rank $1$ over $\mathbf{F}_{p_n}$ ($p_n > 8$, exceeding every $2 \times 2$ minor determinant in $[-8, 8]$) satisfies $(D_{1,t}, D_{2,t}, D_{3,t}) = v_t(c_1, c_2, c_3)$ ($v_t \in \{-1, 0, +1\}$) along one of **exactly three** projective directions:
   - $L_1 = (1,-2,1,0)$: $\{0211,1001\}, \{0220,1010\}, \{1212,2002\}, \{1221,2011\}$;
   - $L_2 = (1,1,-2,0)$: $\{0000,1120\}, \{0101,1221\}, \{1001,2121\}, \{1102,2222\}$;
   - $L_3 = (2,-1,-1,0)$: $\{0101,2011\}, \{0110,2020\}, \{0202,2112\}, \{0211,2121\}$.
   In each of the $4 \times 3 = 12$ lines, all $8$ endpoints are pairwise disjoint (every column has at most one partner).
3. **No second single-slot tight hash:** The homogeneous system $\sum_{i=1}^4 \beta_i(x_i) = 0$ on $S_{\{4,4,1\}}$ has exact $\mathbf{Q}$-rank $8$ and nullity $4$ (3 constant shifts + $x_1 + x_2 - x_3 - x_4 = 0$). $\square$

---

### 3.3 Audited one-hash extraction on $S_{\{4,4,1\}}$ (common normalization across all charges)

Fix a symmetric rational target law $P$ on $S_{\{4,4,1\}}$ with leg marginal $p$, $E = H(P)$, $h = H(p)$, $\theta = (E - h)/2$, $u = u(P; r) = \sum_s P(s) r_s$, $A_1(p; r) = \max_{Q : \mathrm{marg}_i(Q) = p}(H(Q) + \sum Q(s) r_s)$, $b = b(P; r) = (A_1(p; r) - E - u)/3 \ge 0$, pair entropies $H_{\mathrm{adj}} = H(P_{13})$ and $H_{\mathrm{opp}} = H(P_{12})$, and the collision rates $R_1^{\mathrm{tgt}}(P; L)$, $R_1^{\mathrm{wt}}(P, r; L)$, $e_{ij}^{\mathrm{wt}}(P, r)$, and $e_{ij}^{\mathrm{dep}}(P, r)$ (over the $6$ exhaustive step-ratios $\alpha \in \{\pm 2, \pm 1, \pm \frac{1}{2}\}$ for $p_n > 8$).

**Common normalization audit:** Take $n$ clearing the denominators of $P$, restrict each leg to coarse words of exact type $p$, and apply the one-hash Behrend filter ($p_n = e^{n(\theta + \eta)} > 8$, $|B|/p_n = p_n^{-o(1)}$, $a + b + c = 3d \implies a = b = c = d$). Each of the $N_{\mathrm{tgt}} = e^{nE + o(n)}$ targets has value $L_n = e^{n u}$ and survives the hash with probability $\mathbf{P}(\mathcal{H}(T)) = |B| p_n^{-3} = p_n^{-2 - o(1)}$; conditional on $\mathcal{H}(T)$, the dot-product vector remains uniform in $\mathbf{F}_{p_n}^n$.

- **Matching pruning (Step 1):** Deleting targets touched by another surviving target removes an $o(1)$ fraction in expectation whenever $\max_L R_1^{\mathrm{tgt}}(P; L) < \theta$, $E - H_{\mathrm{adj}} < \theta$, and $E - H_{\mathrm{opp}} < \theta$ (since rank-2 1-word collisions have rate $E - h = 2\theta$ against $p_n^{-2}$, while rank-1 1-word and 2-word collisions face $p_n^{-1}$). The remaining targets form a deterministic matching $\mathcal{M}$ given the hashes.
- **Marking and unified error charge audit (Step 2):** Mark each $T \in \mathcal{M}$ independently with probability $\rho = e^{-n(b + \eta)}$. The expected desired direct-sum value is
  $$\mathbf{E}[R(D')] = (1 - o(1)) \cdot L_n \cdot N_{\mathrm{tgt}} \cdot \mathbf{P}(\mathcal{H}(T)) \cdot \rho.$$
  Charging every extraneous marked tuple $E'$ to one participating pruned target $T^{(1)} \in \mathcal{M}$ and summing over all $N_{\mathrm{tgt}}$ choices of $T^{(1)}$, dividing the expected total error charge by $L_n N_{\mathrm{tgt}} \mathbf{P}(\mathcal{H}(T)) \rho$ reduces the condition $\mathbf{E}[\sum R(E')] = o(\mathbf{E}[R(D')])$ identically to showing that, for fixed $T^{(1)}$ conditional on $\mathcal{H}(T^{(1)})$, every participant class has normalized expected charge / $\rho = o(1)$ (the $|B|/p_n = p_n^{-o(1)}$ factor cancels identically with $\mathbf{P}(\mathcal{H}(T^{(1)}))$, and no extra Behrend membership is needed because all surviving words inherit $h(T^{(1)}) \in B$):

| Error class | # part. | Cond. hash prob $\mid \mathcal{H}(T^{(1)})$ | Mark prob $\mid (r, s)$ | Weighted completion log-rate (in $L_n$-units) | Normalized charge / $\rho$ (up to $e^{o(n)}$) | Sufficient condition |
|---|---:|---:|---:|---|---|---|
| `1+1+1+1`, rank $2$ | $4$ | $p_n^{-2}$ | $\le \rho^4$ | $A_1(p; r) - u - h = 2\theta + 3b$ | $e^{n(2\theta + 3b)} p_n^{-2} \rho^3 = e^{-5n\eta}$ | automatic ($b = \frac{A_1-E-u}{3}$) |
| `1+1+1+1`, rank $1$ | $4$ | $p_n^{-1}$ | $\le \rho^4$ | $\le R_1^{\mathrm{wt}}(P, r; L)$ ($12$ lines $L$) | $e^{n(R_1^{\mathrm{wt}} - \theta - 3b - 4\eta)}$ | $R_1^{\mathrm{wt}}(P, r; L) < \theta + 3b$ |
| `2+1+1` | $3$ | $p_n^{-1}$ | $\le \rho^3$ | $\le e_{ij}^{\mathrm{wt}}(P, r)$ ($6$ pairs) | $e^{n(e_{ij}^{\mathrm{wt}} - \theta - 2b - 3\eta)}$ | $e_{ij}^{\mathrm{wt}}(P, r) < \theta + 2b$ |
| `2+2`, indep. | $2$ | $p_n^{-2}$ | $\le \rho^2$ | $\le e_{ij}^{\mathrm{wt}}(P, r) + (E - H(P_{kl}))$ | $e^{n(e_{ij}^{\mathrm{wt}} + E - H(P_{kl}) - 2\theta - b - 3\eta)}$ | $e_{ij}^{\mathrm{wt}} + E - H(P_{kl}) < 2\theta + b$ |
| `2+2`, dep. | $2$ | $p_n^{-1}$ | $\le \rho^2$ | $\le e_{ij}^{\mathrm{dep}}(P, r)$ ($6$ ratios $\alpha$) | $e^{n(e_{ij}^{\mathrm{dep}} - \theta - b - 2\eta)}$ | $e_{ij}^{\mathrm{dep}}(P, r) < \theta + b$ |

*(Audit notes: In `1+1+1+1` and `2+1+1`, the hash survival of the other targets $T^{(2)}, \dots$ is upper-bounded by $1$, while conditional on $(r, s)$ the matching $\mathcal{M}$ fixes each participant uniquely so the marking coins give $\le \rho^4$ and $\le \rho^3$. In `2+2`, if $T^{(1)}$ has Behrend hash $h$ and $T^{(2)}$ has $h'$, then $E'$ has two hashes equal to $h$ and two equal to $h'$, so $a+b+c=3d$ forces $2h \equiv 2h' \pmod{p_n}$, hence $h = h'$ for $p_n > 2$; therefore $\mathcal{H}(E') \cap \mathcal{H}(T^{(2)}) \mid \mathcal{H}(T^{(1)})$ is the linear system $\langle r, D^{(1)} \rangle = \langle r, D^{(2)} \rangle = 0$ with exact conditional probability $p_n^{-2}$ when independent and $p_n^{-1}$ when $D^{(2)} = \alpha D^{(1)}$, where entries in $\{-2,-1,0,1,2\}$ and $p_n > 8$ force $\alpha \in \{\pm 2, \pm 1, \pm \frac{1}{2}\}$ over $\mathbf{Q}$. Moreover, $T^{(2)}$ having type $P$ forces $E'$'s $(k,l)$-marginal to equal $P_{kl}$, so the unweighted count of $T^{(2)}$ given $E'$ is $e^{n(E - H(P_{kl})) + o(n)}$.)*

### Theorem 3.3 (Repaired one-hash $\{4,4,1\}$ extraction)
Under the ten strict inequalities of Steps 1–2 (three target-pruning inequalities and seven weighted-error inequalities in the audit table above),
$$\frac{F(I_3 + \lambda s_3) - L_3}{w} \;\ge\; \frac{1}{2}\Bigl(H(p) + \frac{H(P) + 4 u(P; r) - A_1(p; r)}{3} - 2\log 3\Bigr) =: \frac{\Phi_P(r)}{w}. \qquad \square$$

---

### 3.4 Continuous-box concavity and zero-float weak-duality certification

### Theorem 3.4 (Continuous-box corner reduction)
Let $\mathcal{B} = \prod_{o} [r_o^{\mathrm{lo}}, r_o^{\mathrm{up}}]$ be any compact log-value box enclosed inside an outer rational box $\mathcal{B}_{\mathrm{outer}} = \prod_o [r_o^{\mathrm{lo},-}, r_o^{\mathrm{up},+}]$. Fix a symmetric rational target $P$ (marginal $p$) and an explicit rational feasible anchor $Q_0$ with $\mathrm{marg}_i(Q_0) = p$, giving the affine lower bound
$$b_{Q_0}(P; r) := \frac{1}{3}\Bigl(H(Q_0) - H(P) + \sum_{s \in S_{\{4,4,1\}}} (Q_0(s) - P(s))\, r_s\Bigr) \;\le\; b(P; r) \qquad (\forall r \in \mathcal{B}_{\mathrm{outer}}).$$
Then:
1. $r \mapsto \Phi_P(r)$ is **concave**, so $\min_{r \in \mathcal{B}} \Phi_P(r) \ge \min_{r \in \operatorname{vert}(\mathcal{B}_{\mathrm{outer}})} \Phi_P(r)$, where each corner's $A_1(p; r)$ is rigorously upper-bounded by weak duality at a frozen rational dual vector $\lambda = (\lambda_0, 0, \lambda_2)$.
2. Every error rate $R_1^{\mathrm{wt}}$, $e_{ij}^{\mathrm{wt}}$, $e_{ij}^{\mathrm{dep}}$ is **convex** in $r$, so each of the seven weighted residuals with $b(P; r)$ replaced by $b_{Q_0}(P; r)$ is **convex** and attains its global maximum over $\mathcal{B}_{\mathrm{outer}}$ at a corner $r \in \operatorname{vert}(\mathcal{B}_{\mathrm{outer}})$, where $e_{ij}^{\mathrm{wt}}$ is rigorously upper-bounded by weak duality at frozen rational dual vectors $(\lambda_k, \lambda_l)$. $\square$

---

### 3.5 Zero-float outward-rounded enclosures and certified box summary

All values below are verified by the standalone zero-float, zero-optimizer, pure-integer outward-rounded dyadic interval script `checks/sym2_441_cert.py` ($S = 2^{120}$, working scale $2^{160}$):

- **Certified constant enclosures:**
  - $K \in [1.332572071345,\; 1.332572071346]$, $\kappa \in [0.287110962908,\; 0.287110962909]$,
  - $G_4 \in [0.145296471967,\; 0.145296471968]$, $4e^{G_4} \in [4.625529417617,\; 4.625529417618]$,
  - $4K \in [5.330288285380,\; 5.330288285381]$, $4K^2 \in [7.102993301316,\; 7.102993301317]$,
  - $c_* \in [0.473416580798,\; 0.473416580799]$,
  - Theorem 4.1 constants: $t_* \in [0.227092195199,\; 0.227092195301]$, $4K^{1-t_*}2^{-t_*/2} \in [4.615870654620,\; 4.615870654914]$, $2\sqrt{2(1+K^2)} \in [4.712322845755,\; 4.712322845756]$.

- **Certified 8-corner continuous-box table** (full per-corner tables of all 10 outward-rounded residual intervals are printed by `checks/sym2_441_cert.py`; every one of the 80 residuals per box satisfies `riv.hi < 0`):

| Uncertainty box $\mathcal{B}$ for $(R_{1010}, R_{0211}, R_{1111})$ | Status of block bounds | Frozen $p$ (over $10^4$) | Worst of 80 residuals (outer upper endpoint) | **Certified $\min_{r \in \mathcal{B}} \Phi_P(r)$** | Min corner | Clears `0.39452249`? | Clears $c_*$? |
|---|---|---|---:|---:|---:|:---:|:---:|
| $[4,\; 4K^2] \times [2,\; 4] \times [4e^{G_4},\; 4K^2]$ | **Proved (baseline)** | $(5901, 3399, 700)$ | `2p_ind_adj@c6` $\le -0.007902$ | **$\ge 0.23113246$** | `c0` ($R_{0211}=2$) | **No** | **No** |
| $[4K^{1-t_*}2^{-t_*/2},\; 4K^2] \times [2,\; 4] \times [4e^{G_4},\; 4K^2]$ | **Proved (Thm 4.1)** | $(5700, 3699, 601)$ | `3p_adj@c4` $\le -0.028166$ | **$\ge 0.28848186$** | `c0` ($R_{0211}=2$) | **No** | **No** |
| $[4K,\; 4K^2] \times [2,\; 4] \times [5.25,\; 4K^2]$ | **Conditional target** | $(5680, 3821, 499)$ | `3p_adj@c4` $\le -0.040320$ | **$\ge 0.39587701$** | `c2` ($R_{0211}=4$) | **Yes** | No |
| $[4K,\; 4K^2] \times [2,\; 4] \times [6.92,\; 4K^2]$ | **Conditional target** | $(4952, 4639, 409)$ | `2p_ind_adj@c6` $\le -0.018834$ | **$\ge 0.47509806$** | `c0` ($R_{0211}=2$) | **Yes** | **Yes** |

*(The `5.25` and `6.92` rows are conditional targets showing the repaired extraction is not obstructed; neither lower bound on $B_{1111}$ is proved. On the conditional edge box, `checks/sym2_441_cert.py` strictly certifies non-monotonicity: $\Phi_P(c2, R_{0211}=4) \le 0.39587702 < 0.39613102 \le \Phi_P(c0, R_{0211}=2)$.)*

- **Globally certified adaptive ceiling at the baseline lower corner $r^{\mathrm{lo}} = (4, 2, 4e^{G_4})$:**
  On any triangle $T = \operatorname{conv}(v_1, v_2, v_3) \subset \Delta_2$ with centroid $c_T$, $H(p) \le -\sum_k p_k \log c_{T,k}$ (by $D_{\mathrm{KL}}(p \| c_T) \ge 0$), $A_4(p; r^{\mathrm{lo}}) \le \log Z_4(\lambda_T) - 4 \sum_k p_k \lambda_{T,k}$ (weak duality), and $A_1(p; r^{\mathrm{lo}}) \ge \sum_{a=1}^3 \alpha_a \ell(v_a)$ (concavity of $A_1$ in $p$, with $\ell(v_a)$ evaluated at an exact feasible rational primal law $Q^{(v_a)}$). Hence $\Psi(p; r^{\mathrm{lo}})$ is upper-bounded on $T$ by an affine function maximized at its three vertices. Verifying the frozen $N = 8$ triangulation ($45$ primal vertices, $64$ dual triangles) in pure integer interval arithmetic (`checks/sym2_441_cert.py`) globally certifies
  $$\max_{p \in \Delta_2} \Psi(p; r^{\mathrm{lo}}) \;\le\; 0.37723102 \;<\; 0.39452249281 \;<\; c_*.$$
  The sharper value `0.242623` (and `0.2945` at the Theorem 4.1 lower corner) is a **pointwise numerical optimum estimate** inside this certified global ceiling.

### Remark 3.6 (Numerical pointwise frontier, $\{5,2,2\}$ merge, and off-edge rank floor)
Pointwise numerical estimates (uncertified optimization error) at $R(B_{0211}) = 2$ give $\Psi \approx 0.4232$ at $(4, 4K^2)$, $0.3758$ at $(4K, 4e^{G_4})$, and thresholds $R(B_{1111}) \approx 5.203$ / $6.858$ at $R(B_{1010}) = 4K$; the $\{5,2,2\}$ merge gives numerical scores $0.2844$ ($U_3^{\otimes 2}$) and $0.3099$ ($I_3 + \lambda s_3$). By Proposition 13(a)–(b) of `paper/addition-equivariant-atg.tex`, every off-edge tensor $T \in E_2 \setminus \ell_0$ satisfies $\max(\operatorname{rk}_{13|24}(T), \operatorname{rk}_{14|23}(T)) \ge 4$, ruling out $F(T) < w\log 4$ from $\langle q \rangle_{1234}$ alone.

---

## 4. Concrete block lemma: raising $R(B_{1010})$ uniformly from $4$ toward $4K$

We now prove an unconditional, uniform lower bound raising $R(B_{1010}(\lambda))$ strictly above the two-point floor $4$ toward $4K = 5.330288\ldots$, and identify the exact obstruction preventing this tight partition from reaching $4K$.

### Theorem 4.1 (Uniform lower bound on the `1010` orbit via $\lambda = -1$ tight extraction and simultaneous Lagrange transfer)
Let $F$ be **any** admissible ATG flat on $y_{\mathrm{sq}}$ (requiring **no** rotational/reflectional invariance or modularity of $F$), and let $\mathcal{O}_{1010} = \{(1,0,1,0), (0,1,0,1), (1,0,0,1), (0,1,1,0)\}$ be the `1010` orbit of the $\{4,4,1\}$ merge of $(I_3 + \lambda s_3)^{\otimes 2}$.
1. **Single-copy lower bound at $\lambda = -1$:** For every $s \in \mathcal{O}_{1010}$,
   $$R\bigl(B_s(-1)\bigr) \;\ge\; 4 \cdot K^{1 - t_*} \cdot 2^{-t_*/2} \;\in\; [4.615870654620,\; 4.615870654914] \;>\; 4,$$
   where $t_* \in [0.227092195199, 0.227092195301]$ is the unique root in $(0, 1/2)$ of $H_{\mathrm{bin}}(t) + t\log 2 = \log 2$.
2. **Coupled 2-copy lower bound at $\lambda = -1$ (exact closed form):** On the coupled products $B_{1010}(-1) \otimes B_{0101}(-1)$ and $B_{1001}(-1) \otimes B_{0110}(-1)$,
   $$\sqrt{R\bigl(B_{1010}(-1)\bigr)\, R\bigl(B_{0101}(-1)\bigr)} \;\ge\; 2\sqrt{2(1 + K^2)} \;\in\; [4.712322845755,\; 4.712322845756],$$
   and identically for $\sqrt{R(B_{1001}(-1))\, R(B_{0110}(-1))}$ (closing $53.5\%$ of the gap from $4$ to $4K$).
3. **Simultaneous cofinite transfer to $\lambda \in \mathbf{Q} \setminus \{0, -1\}$:** For every $\varepsilon > 0$, **all but finitely many** $\lambda \in \mathbf{Q} \setminus \{0, -1\}$ satisfy simultaneously
   $$k(\lambda) \ge \kappa - \varepsilon, \qquad R\bigl(B_s(\lambda)\bigr) \ge 4 K^{1 - t_*} 2^{-t_*/2} - \varepsilon \quad (\forall s \in \mathcal{O}_{1010}),$$
   and $\sqrt{R(B_{1010}(\lambda))\, R(B_{0101}(\lambda))},\; \sqrt{R(B_{1001}(\lambda))\, R(B_{0110}(\lambda))} \ge 2\sqrt{2(1 + K^2)} - \varepsilon$.

*Proof.* Write block `0` $= \{0,1\}^2$ (slots $1, 2$) and block `1` $= \{L, R\} \otimes \mathbf{Q}^2_{\mathrm{val}}$ ($|L, a\rangle = |a, 2\rangle$, $|R, a\rangle = |2, a\rangle$). Directly expanding $(I_3 + \lambda s_3)^{\otimes 2}$ on $s = (1,0,1,0)$ forces the two `2`s on legs 1 and 3 into the same slot, giving
$$B_{1010}(\lambda) = |L\rangle_1 |L\rangle_3 \otimes (I_2 + \lambda s_2)_{1_{\mathrm{val}}, 2_1, 3_{\mathrm{val}}, 4_1} \otimes \operatorname{EPR}_2(2_2, 4_2) + |R\rangle_1 |R\rangle_3 \otimes \operatorname{EPR}_2(2_1, 4_1) \otimes (I_2 + \lambda s_2)_{1_{\mathrm{val}}, 2_2, 3_{\mathrm{val}}, 4_2},$$
which is **exact degree $1$** in $\lambda$. Symmetrically $B_{0101}(\lambda)$ is degree $1$ in $\lambda$, while $B_{1001}(\lambda)$ and $B_{0110}(\lambda)$ carry an overall factor $\lambda$ (from $\lambda s_3$ on the `2`-slot) times a degree-$1$ pencil (verified symbolically over $\mathbf{Q}$ in `checks/sym2_441_cert.py`).

**Step 1 (Tight 6-block decomposition at $\lambda = -1$).** At $\lambda = -1$, $I_2 - s_2$ equals $\operatorname{EPR}_2(1,2) \otimes \operatorname{EPR}_2(3,4)$ up to local $\mathrm{GL}_2(\mathbf{Q})$ basis changes on legs 1 and 3. Indexing leg 1 and leg 3 by $\{0=(L,0), 1=(L,1), 2=(R,0), 3=(R,1)\}$ and leg 2 and leg 4 by $\{0=(0,0), 1=(0,1), 2=(1,0), 3=(1,1)\}$, $B_{1010}(-1)$ has the exact $16$-entry $0$-$1$ support
$$S_{m1} = \bigl\{(x_1, 2x_1+x_2, y_1, 2y_1+x_2) : x_1, x_2, y_1 \in \{0,1\}\bigr\} \;\cup\; \bigl\{(2+x_2, 2x_1+x_2, 2+y_2, 2x_1+y_2) : x_1, x_2, y_2 \in \{0,1\}\bigr\}.$$
Group the four legs by the coarse partition $\bigl((0,1,2,2), (0,0,1,1), (0,1,2,2), (0,0,1,1)\bigr)$ (alphabet $\{0,1,2\}$ of block sizes $1,1,2$ on legs 1 and 3; alphabet $\{0,1\}$ of block sizes $2,2$ on legs 2 and 4). This induces exactly $6$ nonzero blocks:
- $(0,0,0,0), (0,0,1,1), (1,1,0,0), (1,1,1,1)$: each is a single edge wire $\operatorname{EPR}_2(2,4)$ (side length $\sqrt{2}$ on $y_{\mathrm{sq}}$), with exact $R = \sqrt{2}$;
- $(2,0,2,0), (2,1,2,1)$: each is a pair of diagonal wires $\operatorname{EPR}_2(1,2) \otimes \operatorname{EPR}_2(3,4)$ (lengths $2 + 2 = 4$), with exact $R = 2K$.

The $6$-block support $S_{\#2}$ is **tight** via the injective integer labellings $\alpha_1 = (0,1,3)$, $\alpha_2 = (0,-1)$, $\alpha_3 = (0,-1,-3)$, $\alpha_4 = (0,1)$, which satisfy $\sum_{i=1}^4 \alpha_i(b_i) = 0$ on all $6$ blocks. For any $t \in (0, 1)$, prescribing leg marginals $p_1 = p_3 = (t/2, t/2, 1-t)$ and $p_2 = p_4 = (1/2, 1/2)$ uniquely forces mass $(1-t)/2$ on each of $(2,0,2,0)$ and $(2,1,2,1)$ (from $p_2(0) - p_1(0) = (1-t)/2$), and the unique max-entropy completion on the remaining $2\times 2$ square puts $t/4$ on each of the four $\operatorname{EPR}_2(2,4)$ blocks.

**Step 2 (Proof of (1) and (2)).** For (1), choose rational $t \to t_*$ where $H(p_1) = H_{\mathrm{bin}}(t_*) + t_*\log 2 = \log 2 = H(p_2)$. All four legs have common entropy $h = \log 2$, so `Symmetric-powers-ATG.md` Lemma 3.1 gives
$$\log R\bigl(B_{1010}(-1)\bigr) \;\ge\; \log 2 + (1 - t_*)\log(2K) + t_*\log\sqrt{2} = \log\bigl(4 K^{1 - t_*} 2^{-t_*/2}\bigr).$$
The identical argument applies to $B_{0101}(-1)$, $B_{1001}(-1)$, and $B_{0110}(-1)$ (every edge wire $\operatorname{EPR}_2(1,3)$, $\operatorname{EPR}_2(2,3)$, $\operatorname{EPR}_2(1,4)$ is a side of $y_{\mathrm{sq}}$ of length $\sqrt{2}$, and both diagonal wires have length $2$; no rotational invariance of $F$ is used).

For (2), form the coupled tensor $B_{1010}(-1) \otimes B_{0101}(-1)$ with product $36$-block support $S_{\#2} \times S_{\#2}^{\mathrm{swap}}$. Setting $\beta = (\alpha_2, \alpha_1, \alpha_4, \alpha_3)$, the combined labellings $\gamma_i(x, y) := \alpha_i(x) + 10\beta_i(y)$ are injective on all $6$ pairs per leg and sum to zero on all $36$ blocks, so the product support is tight. For any rational $t \in (0, 1)$, the product law $P_t \otimes P_t^{\mathrm{swap}}$ uniquely maximizes entropy for its leg marginals, and **all four legs** have identical entropy $H(p_1) + H(p_2) = H_{\mathrm{bin}}(t) + t\log 2 + \log 2$. Applying Lemma 3.1 and dividing by $2$ gives
$$\frac{1}{2}\log\Bigl(R\bigl(B_{1010}(-1)\bigr)\, R\bigl(B_{0101}(-1)\bigr)\Bigr) \;\ge\; \frac{1}{2}H_{\mathrm{bin}}(t) + \frac{3}{2}\log 2 + (1 - t)\kappa.$$
The right-hand side is strictly concave in $t$ and maximized at $t = (1 + K^2)^{-1}$, where $\frac{1}{2}H_{\mathrm{bin}}(t) + (1-t)\kappa = \frac{1}{2}\log(1 + K^2)$, yielding $\frac{1}{2}\log(8(1 + K^2)) = \log(2\sqrt{2(1+K^2)})$. Taking rational $t \to (1 + K^2)^{-1}$ proves (2) (and identically for $B_{1001}(-1) \otimes B_{0110}(-1)$).

**Step 3 (Simultaneous cofinite Lagrange transfer).** For any degree-$1$ pencil $P(\lambda) = A + \lambda B$ and any $\varepsilon > 0$, choose $n$ with $w\frac{\log(n+1)}{n} < \varepsilon$. If $n+1$ distinct rational $\lambda_0, \dots, \lambda_n$ all satisfied $F(P(\lambda_j)) \le F(P(-1)) - \varepsilon$, then Lagrange interpolation $P(-1)^{\otimes n} = \sum_{j=0}^n c_j P(\lambda_j)^{\otimes n}$ ($c_j \in \mathbf{Q}$) plus subadditivity and multiplicativity of $R$ would give $R(P(-1))^n \le (n+1) R(P(-1))^n e^{-n\varepsilon/w} < R(P(-1))^n$, a contradiction. Thus each of the five degree-$1$ pencils $I_2 + \lambda s_2$, $B_{1010}(\lambda)$, $B_{0101}(\lambda)$, $\lambda^{-1} B_{1001}(\lambda)$, $\lambda^{-1} B_{0110}(\lambda)$ has at most $n$ exceptional $\lambda \in \mathbf{Q}$; intersecting their five cofinite complements (and excluding $\{0, -1\}$) proves (3). $\square$

### Remark 4.2 (Exact ceiling of Partition #2 and why $4K$ remains open)
On the $6$-block tight support $S_{\#2}$, the total mass on the two $R = 2K$ blocks is uniquely pinned to $1 - t$ by $p_1(2) = 1 - t$, so weighted-error tilting produces zero gain over Lemma 3.1 ($A_4 - A_1 = 3((1-t)\log(2K) + t\log\sqrt{2})$ identically). Thus $2\sqrt{2(1+K^2)} = 4.71232\ldots$ is the **exact ceiling** of Partition #2 (short of $4K = 5.33029\ldots$). Moreover, even with our upgraded single-copy bound $R(B_{1010}) \ge 4.615870654620$ certified in `checks/sym2_441_cert.py` (`0.28848186` nats, worst residual `-0.028166 < 0`), clearing `0.39452249` still requires both raising $R(B_{1010})$ further toward $4K$ (e.g., via a non-product 2-copy merge of $B_{1010}(-1)^{\otimes 2}$ or non-tight extraction) **and** raising $R(B_{1111})$ strictly above its unmerged $4e^{G_4}$ floor.

---

## Reproducible exact verification

1. **Zero-float, zero-optimizer pure-integer certificate verifier** (no `float`, no `math.log/exp/sqrt`, no tolerance-based `PASS`):
   ```bash
   python3 checks/sym2_441_cert.py
   ```
   Prints outward-rounded enclosures for all constants and outer box endpoints, all $10$ outward-rounded residual intervals and conservative $\Phi_P$ lower bounds at all $8$ corners of each box, the exact $(A, B)$ rank-1 regression, Theorem 4.1 verification, and the $N = 8$ global lower-corner ceiling $\le 0.37723102 < 0.39452249281$.
2. **Full regression suite (Sections 1–4, including Section 1–2 checks):**
   ```bash
   python3 checks/sym2_flat_dependence.py
   ```
