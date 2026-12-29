# Full-Axiom Obstructions to Flat Separation and Tests Beyond the Common-Marginal Unmerged $\operatorname{Sym}^2$ Edge Ceiling

All logarithms are natural. Conventions match Sections 1, 6, and 7 of [the current manuscript](https://github.com/jawest/langlands-atg/blob/0349e16802cd336440bb140c760d48f099052ef9/paper/addition-equivariant-atg.tex), [the weighted-error edge note](https://github.com/jawest/langlands-atg/blob/0349e16802cd336440bb140c760d48f099052ef9/paper/sym2-weighted-estimate.md), and [the weighted alternating-witness note](https://github.com/jawest/langlands-atg/blob/0349e16802cd336440bb140c760d48f099052ef9/paper/weighted-alternating.md): square placement $y_{\mathrm{sq}}$ with $a=(-1,0)$, $a'=(1,0)$, $b=(0,-1)$, $b'=(0,1)$, mean width $w=2\sqrt{2}$, $L_3=w\log 3=3.10734480\ldots$, $M_3=4\log 3=4.39444915\ldots$, $K=2^{\sqrt{2}-1}$, $\kappa=\log K=(\sqrt{2}-1)\log 2$, and $R(T)=\exp(F(T)/w)$ ($R(0)=0$).

The universal interval for the irreducible symmetric square $W_2 = \operatorname{Sym}^2 \mathbf{Q}^2$ is
$$c_* := 4\log 3 - 2\sqrt{2}\log 4 = 0.47341658\ldots \;\le\; C_2(F) \;\le\; (4 - 2\sqrt{2})\log 3 = 1.28710435\ldots$$
for every admissible ATG flat $F$. The separate edge-line supremum $\beta(F) = \sup_{\lambda \in \mathbf{Q}^\times} F(H + \lambda J) - L_3$ currently satisfies $\beta(F) > 0.39452249281$, with a proved ceiling of $0.39452249282$ for common-marginal, unmerged-block weighted-error extraction (`paper/sym2-weighted-estimate.md`, §§4–5).

---

## Executive summary

1. **Why Route 1 (separating $C_2(F)$ across two explicit admissible ATG flats) stalls at the full axioms (§1).** Checking all six flat axioms—`(zero)`, `(mono)`, `(mul)`, `(push)`, `(wire)`, and `(add)`—rules out the natural candidate families of flats:
   - **Proposition 1.1:** Any nontrivial log-linear average of spectral points (in particular, the Crofton cut-rank preflat $F_{\mathrm{cut}}(T; y) = \frac{1}{2}\int \log\operatorname{rk}_{A_L|B_L}(T)\, d\mu(L)$) satisfies `(zero)`, `(mono)`, `(mul)`, `(push)`, and `(wire)`, yet **provably fails `(add)`** already on $S \oplus T = \operatorname{EPR}_2(1,3) \oplus \operatorname{EPR}_2(2,4)$ on $y_{\mathrm{sq}}$ ($R_{\mathrm{cut}}(S \oplus T) = 3^{2-\sqrt{2}}\cdot 2^{3(\sqrt{2}-1)/2} = 2.927704\ldots > 2\sqrt{2} = R_{\mathrm{cut}}(S) + R_{\mathrm{cut}}(T)$).
   - **Proposition 1.2:** Every 1-marginal Strassen spectral point (every CVZ quantum functional $F_\theta$ and every Strassen support functional $\zeta^\theta$) induces a star wire metric $d(u,v) = w_y(\theta_u + \theta_v)$ and **provably fails `(wire)`** on $y_{\mathrm{sq}}$ ($4 > 2\sqrt{2}$).
   - **Remark 1.3:** Even a bipartition Crofton von Neumann entropy functional $F_{\mathrm{CE}}$ fails `(push)` without coincident-site grouping and collides with Lagrange interpolation on the $m=1$ pencil $I_2 + \lambda s_2$ unless its orbit-closure supremum reaches $4\log 2$. No explicit admissible ATG flat is currently known, and even modular flats do not yet separate $C_2(F)$ from general flats.
2. **Route 2A — Unequal correlated word distributions: sharp counterexample to the §5 correlation lemma and 2-copy local rigidity (§2).**
   - **Theorem 2.1 (Sharp counterexample to an intermediate claim):** Both the PSD correlation inequality $\mathbf{E}_P[\prod_{i=1}^4 f_i(X_i)] \ge \prod_{i=1}^4 \mathbf{E}_{\nu_i}[f_i]$ (Eq. (4) of `paper/sym2-weighted-estimate.md`) and the grouped pressure lower bound $\mathcal{A}_c(\mu_1, \mu_2, \mu_3, \mu_4) \ge \sum_{j=1}^n \mathcal{A}_c(\pi_{\cdot, j}) - \sum_{i=1}^4 D_{\mu_i}$ (lower half of Eq. (3) there) **fail for unequal correlated leg marginals already at $n = 2$ copies and $c = 0$**. On the explicit parity-pinned family $\mu_1 = \mu_2 = \mu_3 = (\frac{3}{8}, \frac{1}{8}, \frac{1}{8}, \frac{3}{8})$, $\mu_4 = (\frac{1}{8}, \frac{3}{8}, \frac{3}{8}, \frac{1}{8})$, union-bound pinning onto four parity classes of sizes $(6, 4, 4, 4)$ gives the exact closed-form deficit
     $$\mathcal{A}_0(\mu) - \Bigl(2\mathcal{A}_0(1/2) - \sum_{i=1}^4 D_{\mu_i}\Bigr) = \frac{5}{4}\log 3 - \frac{9}{4}\log 2 = -0.18631580\ldots < 0$$
     (and $-0.18860858\ldots$ at $c = \kappa$, $-0.22392206\ldots$ at $c = 4\kappa$), with interior strictly positive feasible violations for all $\varepsilon \in (1/4, 1/2)$.
   - **Proposition 2.2 (Local rigidity):** Despite the breakdown of the §5 proof mechanism, the 2-copy unequal-marginal weighted score $S_p(\mu_1, \mu_2, \mu_3, \mu_4)$ has strictly negative second derivative along all 10 feasible tangent directions (4 Klein-$4$ correlation modes and 6 single-slot marginal modes) around the equal-marginal product optimum $t_*$, not only at $p = 3$ (all $\le -7.02$) but also at $p = 1$ and $p = 2$.
3. **Route 2B — Complete classification of 2-copy tight merged-word blockings and exact threshold frontier (§3).**
   - **Proposition 3.1:** On $S_2 = S_1 \times S_1$, tightness $\alpha(00)+\alpha(11)=\alpha(01)+\alpha(10)$ admits **exactly two** nontrivial merged-word partitions beyond single-copy projection: the weight-sum merge $\{4,4,1\}$ ($\alpha = x+y$) and the weight-difference merge $\{5,2,2\}$ ($\alpha = y-x$).
   - **Theorem 3.2:** We compute exact block ranks and proved lower bounds for both merges ($R(B_{1111}) \ge 4e^{G_4} = 4.625529\ldots$ and $R(B_{1010}) \ge 4$ in $\{4,4,1\}$; $R(B_{1111}) \ge 4K^2 + K^{-2} = 7.666136\ldots$ for $U_3^{\otimes 2}$ and $7.695324\ldots$ for $I_3 + \lambda s_3$ in $\{5,2,2\}$). Because merging destroys flag entropy ($p_1 \log 2$ in $\{4,4,1\}$; the `00`/`11` split on 8 mixed blocks in $\{5,2,2\}$), bounding merged blocks by unmerging them back drops the penalized score below the unmerged ceiling ($0.242623$ on $\{4,4,1\}$; $0.309921$ on $\{5,2,2\}$). We compute the exact $(R(B_{1010}), R(B_{1111}))$ frontier on $\{4,4,1\}$ required to beat $0.39452249$ and $c_* = 0.47341658$: at the proved $R(B_{1010}) = 4$, $\{4,4,1\}$ cannot reach $c_*$ even at the 4-letter maximum $R(B_{1111}) = 4K^2$; at the break-even value $R(B_{1010}) = 4K$, $\{4,4,1\}$ beats $0.394522$ once $R(B_{1111}) \ge 5.202853$ and beats $c_*$ once $R(B_{1111}) \ge 6.858241$ ($F(B_{1111}) \ge 5.4460 < 4\log 4 = 5.5452$).
   - **Proposition 3.3:** On the upper-bound side for $C_2(F)$, every off-edge tensor $T \in E_2 \setminus \ell_0$ satisfies $\max(\operatorname{rk}_{13|24}(T), \operatorname{rk}_{14|23}(T)) \ge 4$, ruling out any asymptotic-rank preparation $F(T) < w\log 4$ from $\langle q \rangle_{1234}$ alone.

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

(2) On $y_{\mathrm{sq}}$, projecting onto direction $e_\theta$ ($\theta \in [0, \pi/4]$) orders the vertices $-\cos\theta < -\sin\theta < \sin\theta < \cos\theta$, giving Crofton measure $\sqrt{2}-1$ to each of the four single-vertex cuts, $2-\sqrt{2}$ to each of the two edge cuts $13|24$ and $14|23$, and $0$ to the non-separable diagonal cut $12|34$. Total measure is $4(\sqrt{2}-1) + 2(2-\sqrt{2}) = 2\sqrt{2} = w$. For $S = \operatorname{EPR}_2(1,3)$, the cut ranks are $(2,1,2,1; 1,2)$ in order $(1,2,3,4; 13|24, 14|23)$, giving $F_{\mathrm{cut}}(S) = [2(\sqrt{2}-1)+(2-\sqrt{2})]\log 2 = \sqrt{2}\log 2$ and $R_{\mathrm{cut}}(S) = \sqrt{2}$; identically $R_{\mathrm{cut}}(T) = \sqrt{2}$ for $T = \operatorname{EPR}_2(2,4)$ (ranks $(1,2,1,2; 1,2)$). On $S \oplus T$, cut ranks add: $(3,3,3,3; 2,4)$, giving
$$\frac{F_{\mathrm{cut}}(S \oplus T)}{w} = \frac{4(\sqrt{2}-1)\log 3 + (2-\sqrt{2})(\log 2 + \log 4)}{2\sqrt{2}} = (2-\sqrt{2})\log 3 + \frac{3(\sqrt{2}-1)}{2}\log 2,$$
whence $R_{\mathrm{cut}}(S \oplus T) = 2.92770437\ldots > 2\sqrt{2}$.

(3) Write $\alpha_\omega := w_{\omega, y}/w_y$ so $\int \alpha_\omega\, d\nu(\omega) = 1$, and $R_y(X) = \exp\bigl(\int \alpha_\omega \log R_{\omega, y}(X)\, d\nu(\omega)\bigr)$. Putting $a_\omega = R_{\omega, y}(S)$ and $b_\omega = R_{\omega, y}(T)$, strict concavity of $u \mapsto \log(e^u + 1)$ gives
$$\int \alpha_\omega \log(a_\omega + b_\omega)\, d\nu(\omega) = \int \alpha_\omega \log b_\omega\, d\nu + \int \alpha_\omega \log\!\bigl(e^{\log(a_\omega/b_\omega)} + 1\bigr)\, d\nu \;\ge\; \log\!\bigl(R_y(S) + R_y(T)\bigr),$$
with equality iff $a_\omega / b_\omega$ is $\nu$-a.e. constant. $\square$

### Proposition 1.2 (1-marginal Strassen spectral points fail `(wire)` on $y_{\mathrm{sq}}$)
Let $R$ be any real-valued functional on 4-tensors at $y_{\mathrm{sq}}$ such that there exist weights $\theta_1, \theta_2, \theta_3, \theta_4 \ge 0$ with $R(\operatorname{EPR}_2(u, v)) = 2^{\theta_u + \theta_v}$ for all $1 \le u < v \le 4$ (this holds for every quantum functional $F_\theta$ of Christandl–Vrana–Zuiddam and every Strassen upper or lower support functional $\zeta^\theta$). Then $F(T) := w \log R(T)$ **violates `(wire)`** on $y_{\mathrm{sq}}$.

*Proof.* The wire law requires $\theta_u + \theta_v = |y(u) - y(v)|/w$ for every pair $u \ne v$. Summing over opposite pairs gives the star-metric identity
$$(\theta_1 + \theta_2) + (\theta_3 + \theta_4) = (\theta_1 + \theta_3) + (\theta_2 + \theta_4),$$
whereas on $y_{\mathrm{sq}}$ the Euclidean distances satisfy $(2 + 2)/w = \sqrt{2} > 1 = (\sqrt{2} + \sqrt{2})/w$. $\square$

### Remark 1.3 (Crofton von Neumann entropy and modular flats)
One might try to combine Propositions 1.1 and 1.2 by taking the Crofton-weighted von Neumann entropy $F_{\mathrm{CE}}(T; y) := \sup_{|\psi\rangle \in \overline{\mathrm{GL} \cdot T},\, \|\psi\|=1} \frac{1}{2}\int S(\rho_{A_L}(|\psi\rangle))\, d\mu(L)$, which matches `(wire)` on $y_{\mathrm{sq}}$ via the bipartition entropies $S(\rho_{13}), S(\rho_{14})$ and is additive on block-diagonal direct sums. However:
- Without first merging legs placed at identical points, $F_{\mathrm{CE}}$ **fails `(push)`**: for $y(u) = y(v) = (0,0)$ and $T = |00\rangle_{uv} \otimes A + |11\rangle_{uv} \otimes B + |01\rangle_{uv} \otimes C$, $\mathrm{GL}(X_u \otimes X_v)$ can annihilate $|01\rangle$ while projecting onto $|00\rangle + |11\rangle$ (giving $A + B$), which no product matrix in $\mathrm{GL}(X_u) \times \mathrm{GL}(X_v)$ can do.
- Even after coincident-site grouping, for $m = 1$ ($I_2 + \lambda s_2$), Lagrange interpolation (Theorem 14(a) of the paper) forces any functional obeying `(mono)`, `(mul)`, and `(add)` to satisfy $F(I_2 + \lambda s_2) = 4\log 2 = 2.77258872\ldots$ for all but finitely many $\lambda \in \mathbf{Q}$ (since $F(I_2 - s_2) = 4\log 2$). In contrast, at $\lambda = 1$ the $\mathrm{SU}(2)$-symmetric state gives $E_{\mathrm{sq}}(I_2 + s_2) = 4(\sqrt{2}-1)\log 2 + 2(2-\sqrt{2})(\log 4 - \frac{1}{2}\log 3) = 2.12903654\ldots$, and local optimization over $\mathrm{GL}_2(\mathbf{C})^4$ (and on $(I_2 + s_2)^{\otimes 2}$ over $\mathrm{GL}_4(\mathbf{C})^4$) remains strictly below $4\log 2$.
- Finally, restricting to **modular flats** (Remark 15 of the paper) forces $F(aH + bJ + cD) = 4\log 3$ on the $2$-adic neighborhood $v_2(a), v_2(b) > v_2(c)$ of $D$, but leaves both $\beta(F)$ (by the non-congruence obstruction, Proposition 11) and $F(Q) \le w\log 4$ unconstrained, so modular flats do not yet yield a separated $C_2$ value either.

Because no explicit admissible ATG flat is currently known, Route 1 stalls at the existence/construction level. We therefore pivot to Route 2: testing the two unexplored directions beyond the common-marginal, unmerged-block edge ceiling of `paper/sym2-weighted-estimate.md`.

---

## 2. Unequal correlated word distributions: counterexample to §5 and 2-copy rigidity

In `paper/sym2-weighted-estimate.md`, §2 splits the three basis letters of $T = I_3 + \lambda s_3$ ($\lambda \ne 0, -1$) into a doublet `0` and singleton `1`, giving the 6-tuple single-copy support
$$S_1 = \{0000,\, 1111,\, 1010,\, 0101,\, 1001,\, 0110\},$$
with block weights $k(0000) = 1$ and $k(s) = 0$ otherwise (in units of $k \to \kappa$). On $n$ copies ($S_n = S_1^n$), keeping distinct flag words as distinct blocks, let $\mu = (\mu_1, \mu_2, \mu_3, \mu_4)$ be four feasible word distributions on $\{0, 1\}^n$ (not necessarily equal!), with single-slot marginals $\pi_{i, j}$ (singleton probability $t_{i, j}$, slot average $\bar t_j = \frac{1}{4}\sum_i t_{i, j}$), product laws $\nu_i = \bigotimes_{j=1}^n \pi_{i, j}$, and entropy deficits $D_{\mu_i} = D_{\mathrm{KL}}(\mu_i \| \nu_i) = \sum_j H(\pi_{i, j}) - H(\mu_i)$. Define the grouped pressure
$$\mathcal{A}_c(\mu_1, \mu_2, \mu_3, \mu_4) := \max_{\substack{Q \text{ on } S_n \\ \mathrm{marg}_i(Q) = \mu_i}} \Bigl( H(Q) + c\,\mathbf{E}_Q[\#0000] \Bigr).$$
(By cycling $(\mu_1, \mu_2, \mu_3, \mu_4)$ across four $n$-copy blocks under the Klein-$4$ symmetry $V_4$ of $S_n$, all four legs acquire the same overall word entropy $4 H_{\mathrm{avg}}(\mu) = \sum_{i=1}^4 H(\mu_i)$ without forcing $\mu_1 = \mu_2 = \mu_3 = \mu_4$ inside any $n$-copy block.)

In `paper/sym2-weighted-estimate.md` §5, the ceiling for **common** $\mu_1 = \mu_2 = \mu_3 = \mu_4 = \mu$ is deduced from two inequalities (Eqs. (3)–(4) there):
1. $\mathbf{E}_P\bigl[\prod_{i=1}^4 f(X_i)\bigr] \ge (\mathbf{E}_\nu f)^4$ for every positive $f : \{0,1\}^n \to \mathbf{R}_{>0}$, where $P = \bigotimes_j P_j$ is the product of single-slot Gibbs optimizers;
2. $\sum_j \mathcal{A}_c(\pi_j) - 4 D_\mu \le \mathcal{A}_c(\mu) \le \sum_j \mathcal{A}_c(\pi_j) - D_\mu$.

The natural generalization to unequal $(\mu_1, \mu_2, \mu_3, \mu_4)$ replaces $4 D_\mu$ by $\sum_{i=1}^4 D_{\mu_i}$ and $(\mathbf{E}_\nu f)^4$ by $\prod_{i=1}^4 \mathbf{E}_{\nu_i} f_i$. While the **upper** bound $\mathcal{A}_c(\mu) \le \sum_j \mathcal{A}_c(\pi_{\cdot, j}) - \max_i D_{\mu_i}$ still holds (by conditioning $Q$ on any single leg $i$), **both** the PSD correlation inequality and the pressure lower bound fail sharply once the four leg distributions are unequal.

### Theorem 2.1 (Sharp counterexample to the §5 correlation inequality for unequal marginals)
Already at $n = 2$ copies, with uniform single-slot marginals $\pi_{i, j} = (1/2, 1/2)$ on all four legs ($i \in \{1,2,3,4\}$, $j \in \{1,2\}$):
1. *(Failure of Eq. (4) for unequal functions):* Taking $f_1 = f_2 = f_3 = \mathbf{1}_{\{00, 11\}}$ (even parity) and $f_4 = \mathbf{1}_{\{01, 10\}}$ (odd parity) gives
   $$\mathbf{E}_P\Bigl[\prod_{i=1}^4 f_i(X_i)\Bigr] = 0 \;<\; \frac{1}{16} = \prod_{i=1}^4 \mathbf{E}_{\nu_i}[f_i],$$
   and perturbing $0$ to $\delta > 0$ makes $f_i > 0$ with ratio $O(\delta) \to 0$.
2. *(Exact closed-form failure of the lower bound in Eq. (3)):* For every $\varepsilon \in [1/4, 1/2)$, the unequal correlated marginals on $\{00, 01, 10, 11\}$ defined by
   $$\mu_1 = \mu_2 = \mu_3 = \left(\frac{1-\varepsilon}{2},\, \frac{\varepsilon}{2},\, \frac{\varepsilon}{2},\, \frac{1-\varepsilon}{2}\right), \qquad \mu_4 = \left(\frac{\varepsilon}{2},\, \frac{1-\varepsilon}{2},\, \frac{1-\varepsilon}{2},\, \frac{\varepsilon}{2}\right)$$
   are feasible on $S_2$ (strictly interior for $\varepsilon \in (1/4, 1/2)$), have uniform single-slot marginals $(1/2, 1/2)$ and $D_{\mu_i} = \log 2 - h(\varepsilon)$, and violate $\mathcal{A}_c(\mu) \ge \sum_{j=1}^2 \mathcal{A}_c(1/2) - \sum_{i=1}^4 D_{\mu_i}$. At $\varepsilon = 1/4$ and $c = 0$, the exact values are
   $$\mathcal{A}_0(\mu) = \frac{15}{4}\log 2 + \frac{1}{4}\log 3 = 2.87395500\ldots, \qquad 2\mathcal{A}_0(1/2) - \sum_{i=1}^4 D_{\mu_i} = 6\log 2 - \log 3 = 3.06027079\ldots,$$
   yielding the exact closed-form deficit
   $$\mathcal{A}_0(\mu) - \Bigl(2\mathcal{A}_0(1/2) - \sum_{i=1}^4 D_{\mu_i}\Bigr) = \frac{5}{4}\log 3 - \frac{9}{4}\log 2 = -0.18631580\ldots < 0.$$
   At $c = \kappa$ and $c = 4\kappa$, the deficits are $-0.18860858\ldots$ and $-0.22392206\ldots$ respectively.

*Proof.* Every tuple $(x_1, x_2, x_3, x_4) \in S_1$ satisfies $x_1 + x_2 = x_3 + x_4$, hence $x_1 \oplus x_2 \oplus x_3 \oplus x_4 = 0$ in $\mathbf{F}_2$. Summing over both slots of $S_2 = S_1^2$, every $(w_1, w_2, w_3, w_4) \in S_2$ satisfies $\operatorname{par}(w_1) \oplus \operatorname{par}(w_2) \oplus \operatorname{par}(w_3) \oplus \operatorname{par}(w_4) = 0$, where $\operatorname{par}(ab) = a \oplus b$. This immediately gives (1), since $f_1 f_2 f_3 f_4$ vanishes identically on $S_2$.

For (2), let $E_i := \{\operatorname{par}(w_i) = 1\}$ in any feasible distribution $Q$ on $S_2$. At $\varepsilon = 1/4$, $\mathbf{P}(E_1) = \mathbf{P}(E_2) = \mathbf{P}(E_3) = 1/4$ and $\mathbf{P}(E_4) = 3/4$. Since $E_4 \subseteq E_1 \cup E_2 \cup E_3$ by the parity law, the union bound
$$\frac{3}{4} = \mathbf{P}(E_4) \le \mathbf{P}(E_1) + \mathbf{P}(E_2) + \mathbf{P}(E_3) = \frac{3}{4}$$
forces $E_1, E_2, E_3$ to be pairwise disjoint and $E_4 = E_1 \sqcup E_2 \sqcup E_3$. Hence $Q$ is supported solely on the four parity classes $(0,0,0,0)$, $(1,0,0,1)$, $(0,1,0,1)$, and $(0,0,1,1)$, each carrying **exact probability $1/4$**. Counting tuples of $S_2$ in each class:
- Class $(0,0,0,0)$: all four legs have identical bits in slots 1 and 2, so $(s_1, s_2) = (s, s)$ for $s \in S_1$ (**$6$ tuples**).
- Class $(1,0,0,1)$: legs $2, 3$ agree across the two slots while legs $1, 4$ flip; checking all pairs in $S_1$ yields exactly $(0000,1001)$, $(1001,0000)$, $(1111,0110)$, $(0110,1111)$ (**$4$ tuples**).
- Class $(0,1,0,1)$: symmetrically $(0000,0101)$, $(0101,0000)$, $(1111,1010)$, $(1010,1111)$ (**$4$ tuples**).
- Class $(0,0,1,1)$: $(1010,1001)$, $(1001,1010)$, $(0101,0110)$, $(0110,0101)$ (**$4$ tuples**).

Putting uniform mass within each of the four classes gives total entropy
$$H(Q^*) = \log 4 + \frac{1}{4}\log 6 + \frac{3}{4}\log 4 = \frac{15}{4}\log 2 + \frac{1}{4}\log 3,$$
which is the exact maximum entropy over all distributions with weights $(1/4,1/4,1/4,1/4)$ on sets of sizes $(6,4,4,4)$, and by $0 \leftrightarrow 1$ and slot-swap symmetry every marginal of $Q^*$ equals $\mu_i$ exactly. Meanwhile $\mathcal{A}_0(1/2) = \log 6$ and $D_{\mu_i} = \log 2 - h(1/4) = \frac{3}{4}\log 3 - \log 2$, so $2\mathcal{A}_0(1/2) - 4 D_{\mu_i} = 2\log 6 - (3\log 3 - 4\log 2) = 6\log 2 - \log 3$. Subtracting gives $\frac{5}{4}\log 3 - \frac{9}{4}\log 2 < 0$. For $\varepsilon \in (1/4, 1/2)$, mixing $Q^*$ with the uniform law on $S_2$ yields strictly positive feasible laws on $S_2$ with marginals $\mu_i(\varepsilon)$, and continuity gives strict violations near $\varepsilon = 1/4$ (confirmed across $\varepsilon \in [0.25, 0.35]$ by the replay script). $\square$

### Proposition 2.2 (Why the 2-copy unequal-marginal score still fails to beat $0.39452249$)
Define the per-copy grouped weighted-error score for arbitrary unequal feasible $(\mu_1, \mu_2, \mu_3, \mu_4)$ on $S_2$ with divisor $p$:
$$S_p(\mu) := \frac{w}{2}\left[\frac{1}{4}\sum_{i=1}^4 H(\mu_i) + 2\bigl((1 - \bar t)\log 2 - \log 3\bigr) + \frac{\mathcal{A}_{(p+1)\kappa}(\mu) - \mathcal{A}_\kappa(\mu)}{p}\right].$$
Despite Theorem 2.1 breaking the lower bound on $\mathcal{A}_\kappa(\mu)$ alone, at the parity counterexample $\varepsilon = 1/4$ **both** $\mathcal{A}_\kappa(\mu)$ and $\mathcal{A}_{4\kappa}(\mu)$ drop together (the deficit at $4\kappa$ is $-0.2239$, even more negative than $-0.1886$ at $\kappa$), so the difference $\mathcal{A}_{4\kappa}(\mu) - \mathcal{A}_\kappa(\mu)$ does not benefit.

More generally, at the equal-marginal product optimum $t_* = 0.2372964334\ldots$ ($\mu_i = ((1-t_*)^2, t_*(1-t_*), t_*(1-t_*), t_*^2)$), the feasible marginal tangent space is $10$-dimensional: four Klein-$4$ correlation modes (keeping all single-slot marginals fixed, perturbing $\mu_i$ by $\pm(1,-1,-1,1)$) and six single-slot marginal modes (three in each slot preserving $t_1 + t_2 = t_3 + t_4$). Exact finite-difference evaluation (`checks/sym2_flat_dependence.py`) shows that at $p = 3$, $S_3$ is stationary with **strictly negative second derivative in every single mode**:

| Tangent mode (10-dim feasible basis) | $d^2 S_3 / d\varepsilon^2$ at $t_*$ | $d^2 S_2 / d\varepsilon^2$ at $t_*$ | $d^2 S_1 / d\varepsilon^2$ at $t_*$ |
|---|---:|---:|---:|
| `corr_triv` $(+,+,+,+)$ | $-40.76$ | $-41.09$ | $-41.39$ |
| `corr_diag` $(+,+,-,-)$ | $-64.23$ | $-61.62$ | $-59.38$ |
| `corr_edge1` $(+,-,+,-)$ | $-41.70$ | $-41.47$ | $-41.32$ |
| `corr_edge2` $(+,-,-,+)$ | $-41.70$ | $-41.47$ | $-41.32$ |
| `slot1_triv`, `slot2_triv` $(+,+,+,+)$ | $-7.02$ | $-7.04$ | $-7.06$ |
| `slot1_edge1/2`, `slot2_edge1/2` | $-8.86$ | $-8.75$ | $-8.65$ |

Moreover, across multi-start global optimization of all 36 joint-law parameters at $p = 1, 2, 3$ and across structured unequal sweeps at $k \in \{\kappa, 1, 3\}$, no unequal correlated 2-copy distribution exceeds the single-copy ceiling $0.39452249282$. Notice that this certifies strict local optimality and refutes the §5 proof route for unequal marginals; proving a **global** unequal-marginal ceiling at arbitrary $n$ remains open (and must bound the *difference* $\mathcal{A}_{(p+1)k} - \mathcal{A}_k$ directly rather than bounding $\mathcal{A}_k$ from below by $\sum \mathcal{A}_k - \sum D_{\mu_i}$).

---

## 3. Complete classification and thresholds for 2-copy tight merged-word blockings

We now test the second route beyond `paper/sym2-weighted-estimate.md`: merging distinct flag words of $(I_3 + \lambda s_3)^{\otimes 2}$ (dimension $3^2 = 9$ per leg) into larger blocks while retaining a tight block support so that tight-support or weighted-error extraction applies.

### Proposition 3.1 (Complete classification of tight 2-copy merged-word partitions)
Let $\alpha : \{00, 01, 10, 11\} \to \mathbf{Z}$ merge two or more of the four 2-copy flag words of $S_2 = S_1 \times S_1$ into a coarse partition whose induced support on $S_2$ is tight via $\alpha(w_1) + \alpha(w_2) = \alpha(w_3) + \alpha(w_4)$. Up to relabelling and swapping the two copies, there are **exactly two** genuinely 2-copy merged partitions (apart from projecting onto a single copy $\{6, 3\}$):
1. **Weight-sum merge $\{4, 4, 1\}$** ($\alpha(xy) = x + y \in \{0, 1, 2\}$): merges `01` and `10` into a single 4-letter block `1` $= \{(0,2),(1,2),(2,0),(2,1)\}$, leaving `0` $= \{0,1\}^2$ (size 4) and `2` $= \{(2,2)\}$ (size 1).
2. **Weight-difference merge $\{5, 2, 2\}$** ($\alpha(xy) = y - x \in \{-1, 0, 1\}$): merges `00` and `11` into a single 5-letter block `0` $= \{0,1\}^2 \cup \{(2,2)\}$, leaving `-1` $= \{(2,0),(2,1)\}$ (size 2) and `+1` $= \{(0,2),(1,2)\}$ (size 2).

*Proof.* Since $(00, 11, 01, 10) \in S_2$ (slot 1 is `0101`, slot 2 is `0110`), tightness on $S_2$ forces $\alpha(00) + \alpha(11) = \alpha(01) + \alpha(10)$. If $\alpha$ is nonconstant and non-injective, then either: (i) $\alpha(01) = \alpha(10) \ne \alpha(00), \alpha(11)$, giving $\{4,4,1\}$; (ii) $\alpha(00) = \alpha(11) \ne \alpha(01), \alpha(10)$, giving $\{5,2,2\}$; or (iii) one of $\alpha(00) = \alpha(01)$ (forcing $\alpha(10) = \alpha(11)$) or $\alpha(00) = \alpha(10)$ (forcing $\alpha(01) = \alpha(11)$), which are the two single-copy projections $\{6, 3\}$. Both $\{4,4,1\}$ and $\{5,2,2\}$ are tight on all of $S_2$ because $x_1 + x_2 = x_3 + x_4$ and $y_1 + y_2 = y_3 + y_4$ imply $(x_1 \pm y_1) + (x_2 \pm y_2) = (x_3 \pm y_3) + (x_4 \pm y_4)$. $\square$

### Theorem 3.2 (Block analysis, entropy-loss obstruction, and exact threshold frontier)
1. **Weight-sum merge $\{4, 4, 1\}$ on $(I_3 + \lambda s_3)^{\otimes 2}$ ($\lambda \ne 0, -1$):** The induced tight support has $19$ blocks in $7$ symmetry orbits: `0000` (1), `1010` (4), `0202` (4), `0211` (4), `1111` (1), `1212` (4), `2222` (1). Writing block `1` as $\mathbf{Q}^2_{\mathrm{pos}} \otimes \mathbf{Q}^2_{\mathrm{val}}$ ($\mathrm{pos} \in \{L, R\}$ recording which slot holds `2`):
   - $B_{0000} = (I_2 + \lambda s_2)^{\otimes 2}$ has $R = 4 e^{2k} \to 4 K^2 = 7.102993\ldots$; $B_{0202} \cong B_{1212} \cong \operatorname{EPR}_4$ have exact $R = 2$; $B_{2222}$ is scalar ($R = 1$); $B_{0211}$ contains $\operatorname{EPR}_2(1,3)\otimes\operatorname{EPR}_2(1,4)$ ($R \ge 2$).
   - **Merged block $B_{1111}(\lambda)$** ($4 \times 4 \times 4 \times 4$, full edge-flattening ranks $\operatorname{rk}_{13|24} = \operatorname{rk}_{14|23} = 16$ for $\lambda \ne 0, -1$):
     $$B_{1111}(\lambda) = (1+\lambda)(|LLLL\rangle + |RRRR\rangle)\otimes(I_2 + \lambda s_2) + (|LRLR\rangle + |RLRL\rangle)\otimes I_2 + \lambda^2(|LRRL\rangle + |RLLR\rangle)\otimes s_2.$$
     Its 6-block $\{L, R\}$-support is identical in block costs ($2e^k, 2e^k, 2, 2, 2, 2$) to the $d = 4$ ($r = 2$) alternating extraction of `paper/weighted-alternating.md`, Eq. (1), giving the proved lower bound
     $$R\bigl(B_{1111}(\lambda)\bigr) \;\ge\; 4\exp(G_4) = 4\left(\frac{2 + K^4}{2 + K}\right)^{1/3} = 4.62552942\ldots \qquad \bigl(F \ge 4.331993\bigr)$$
     as $k \to \kappa$.
   - **Merged block $B_{1010}(\lambda)$** ($4 \times 4 \times 4 \times 4$): has exact flattening ranks $\operatorname{rk}_{13|24} = 7$ (sharing the 1-dimensional diagonal trace between the two slots) and $\operatorname{rk}_{14|23} = 16$ for all $\lambda \ne 0$. The two-point bound gives $R(B_{1010}) \ge 4$ (strictly exceeding the single-slot product $2\sqrt{2}K = 3.76908\ldots$); the tree bound gives $F(B_{1010}) \le B_4(7) = 5.54503 < 4\log 4 = 5.54518$.
   - **Entropy-loss obstruction and exact frontier:** Merging `01` and `10` loses $p_1 \log 2$ in the one-leg flag entropy $H(p)$ (a factor of $2$ in $R$ on `1111` and $\sqrt{2}$ on `1010` and `0211`). Bounding $B_{1111}$ by unmerging it back into $\{L, R\}$ ($4 e^{G_4}$) merely breaks even with the unmerged contribution of `01, 10` on `1111`, while `1010` loses a factor $K$ whenever only $R(B_{1010}) \ge 4$ is used (break-even on `1010` is $R(B_{1010}) = 4K = 5.33029$). Consequently, the penalized $\{4,4,1\}$ weighted-error score with our proved bounds is $0.242623$ nats ($< 0.394522$). Scanning $(R(B_{1010}), R(B_{1111}))$ gives the exact thresholds needed to beat both the edge ceiling and the full $C_2$ benchmark $c_*$:

     | $R(B_{1010})$ | Max $\{4,4,1\}$ score at $R(B_{1111}) = 4K^2$ | Min $R(B_{1111})$ to beat $0.394522$ | Min $R(B_{1111})$ to beat $c_* = 0.473417$ |
     |---|---:|---:|---:|
     | $4$ (proved) | $0.423226$ | $6.760247$ ($F \ge 5.4053$) | impossible (even at $4\log 4$) |
     | $4K = 5.3303$ (break-even) | $0.487991$ | $5.202853$ ($F \ge 4.6647$) | $6.858241$ ($F \ge 5.4460 < 5.5452$) |
     | $4K^2 = 7.1030$ (upper cap) | $0.676090$ | $4.000000$ | $4.000000$ |

2. **Weight-difference merge $\{5, 2, 2\}$:** On the merged 5-letter block $B_{1111}$ (`00` $\cup$ `11`), tight-support extraction on $U_3^{\otimes 2}$ (where `2222` vanishes) gives the closed-form lower bound
   $$R\bigl(B_{1111}(U_3^{\otimes 2})\bigr) \;\ge\; 4K^2 + K^{-2} = 7.66613617\ldots,$$
   and weighted-error extraction on $(I_3 + \lambda s_3)^{\otimes 2}$ gives $R(B_{1111}) \ge 7.69532412\ldots$. However, merging `00` and `11` discards their relative entropy across all eight blocks `0101, 1212` (where `11` vanishes in $U_3^{\otimes 2}$ and contributes only a weight-$\sqrt{2}$ term in $I_3 + \lambda s_3$), dropping the outer penalized $\{5,2,2\}$ score to $0.284440$ ($U_3^{\otimes 2}$) and $0.309921$ ($I_3 + \lambda s_3$).

### Proposition 3.3 (Universal off-edge rank floor on $E_2 \setminus \ell_0$)
Every off-edge tensor $T = aH + bJ + cD \in E_2$ ($c \ne 0$) satisfies
$$\max\bigl(\operatorname{rk}_{13|24}(T),\; \operatorname{rk}_{14|23}(T)\bigr) \;\ge\; 4,$$
with equality only at $[Q] = [-1:-1:1]$ (where both ranks equal $4$). Consequently, no asymptotic-rank preparation of any off-edge tensor $T \in E_2 \setminus \ell_0$ from $\langle q \rangle_{1234}$ alone can prove $F(T) < w\log 4$ (and hence cannot improve the two-test lower bound $c_* = 4\log 3 - w\log 4$ without using non-unit internal or perimeter wire networks).

*Proof.* By Proposition 13(a)–(b) of `paper/addition-equivariant-atg.tex`, $\operatorname{rk}_{13|24}(T) \le 4$ iff $T \in \ell_1 = \{b + c = 0\}$, and $\operatorname{rk}_{14|23}(T) \le 4$ iff $T \in \ell_2 = \{a + c = 0\}$. On $\ell_1 \cap \ell_2 = \{[Q]\}$, both ranks equal $4$. At any $T \in \ell_1 \setminus \{[Q], [H]\}$ (where $c \ne 0$ and $a + c \ne 0$), $\operatorname{rk}_{14|23}(T) \ge 5$ (in fact $\ge 8$); symmetrically on $\ell_2 \setminus \{[Q], [J]\}$; and off $\ell_1 \cup \ell_2$ both ranks are $\ge 5$. Since $\operatorname{rk}_{13|24}$ and $\operatorname{rk}_{14|23}$ are multiplicative on $\otimes$ and bounded by $q$ on $\langle q \rangle_{1234}$, any asymptotic restriction $T^{\otimes n} \le \langle q_n \rangle_{1234}$ obeys $q_n^{1/n} \ge \max(\operatorname{rk}_{13|24}(T), \operatorname{rk}_{14|23}(T)) \ge 4$, giving $w\log \underset{\sim}{R}(T) \ge w\log 4$. $\square$

---

## 4. What this does and does not say about the full $C_2(F)$

- **Does NOT change the universal interval:** $0.47341658\ldots \le C_2(F) \le 1.28710435\ldots$ remains the best proved universal interval for all ATG flats $F$, and $\beta(F) > 0.39452249281$ remains the best proved universal edge-line bound.
- **Does NOT prove that $C_2(F)$ is constant across flats or that it varies across flats:** Section 1 isolates why separating $C_2(F)$ across two admissible flats requires constructing at least one genuinely admissible flat obeying `(add)`, `(push)`, and `(wire)` simultaneously—outside the Crofton cut-rank and 1-marginal spectral families.
- **Does NOT prove a global unequal-correlated ceiling at arbitrary $n$:** Theorem 2.1 shows that the existing §5 proof method *cannot* simply be copied to unequal marginals (its core lower bound fails by $-0.1863$ already at $n = 2$), while Proposition 2.2 shows local negative-definiteness at $n = 2$.
- **Isolates the exact quantitative target for 2-copy merged-word extraction:** Theorem 3.2 proves that the $\{4,4,1\}$ merge *can* clear both the $0.39452249$ edge ceiling and the full $c_* = 0.47341658$ benchmark, **if and only if** one proves genuinely non-unmerged lower bounds on the two 4-letter merged blocks $B_{1010}$ (above break-even $4K$) and $B_{1111}$ (above $5.203$ for the edge ceiling, or $6.858$ for $c_*$).

---

## Reproducible exact check

Run with standard-library Python 3 (assertions enabled):
```bash
python3 checks/sym2_flat_dependence.py
```
This verifies: (1) the exact Crofton cut-rank failure of `(add)` on $\operatorname{EPR}_2(1,3) \oplus \operatorname{EPR}_2(2,4)$ and the 1-marginal star-metric obstruction; (2) the exact rational flattening ranks of $B_{1111}(\lambda)$ and $B_{1010}(\lambda)$ over $\mathbf{Q}$; (3) the closed-form 18-tuple parity counterexample at $\varepsilon = 1/4$ ($c = 0, \kappa, 4\kappa$) and strictly interior feasible violations for $\varepsilon \in (1/4, 1/2)$; (4) all 10 feasible directional second derivatives of $S_p(\mu)$ at $t_*$ for $p = 1, 2, 3$; and (5) the exact $\{4,4,1\}$ and $\{5,2,2\}$ merged-block scores and $(R(B_{1010}), R(B_{1111}))$ threshold frontier.
