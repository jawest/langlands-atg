# Diagonal $X_4$-Fixing Gauges on $E_3$

**Companion note to:** `paper/addition-equivariant-atg.tex` (Appendix C, following commit `af2ffff` on `review/sym2-dichotomy`)  
**Exact replay script:** `paper/verify_diagonal_gauge_m3.py`  
**Scope:** *Modular flats only* (sufficient congruence certificates to $X_4$ itself via Eto, Theorem 7.11). This note tests whether $X_4$-fixing diagonal power-of-two gauges enlarge the $m=3$ locus $\mathcal{V}_2^{(3)}$ of Proposition 21(a); it does **not** test arbitrary $\mathrm{GL}_4(\mathbb{F}_2)^4$-orbit elements after general basis changes, does **not** exhaust changes of $2$-adic lattice in $\mathrm{GL}_4(\mathbb{Q})^4$, and makes no claim about non-modular flats or actual maximum-cost maps.

---

## 1. Setup and Exact Gauge Criterion

For $m = 3$ ($d = 4$), write a general equivariant tensor $T(\mathbf{c}) \in E_3 = \operatorname{End}_{\mathrm{SL}_2}((\operatorname{Sym}^3 V)^{\otimes 2})$ in the monomial basis as
$$T(\mathbf{c}) \;=\; c_0 x^3 + c_1 x^2 y + c_2 x y^2 + c_3 y^3, \qquad \mathbf{c} = (c_0, c_1, c_2, c_3) \in \mathbb{Q}^4.$$
Work in the unrescaled normalizing frame of Appendix B.1,
$$\Psi_3 \;:=\; I \otimes (B_3^{-1})^{\mathsf T} \otimes I \otimes (B_3^{-1})^{\mathsf T} \;\in\; \mathrm{GL}_4(\mathbb{Z}_{(2)})^4,$$
where $(B_3)_{i, 3-i} = (-1)^i \binom{3}{i}$ and $\Psi_3(D_3) = X_4 = (\delta_{i,j}\delta_{k,l})$. Let $U := \Psi_3(\gamma T(\mathbf{c}))$ be the normalized coefficient array for any rational scalar $\gamma \in \mathbb{Q}^\times$.

Now apply an arbitrary diagonal power-of-two gauge keeping $X_4$ fixed: scale leg $1$ by $\operatorname{diag}(2^{\lambda_i})$, leg $2$ by $\operatorname{diag}(2^{-\lambda_j})$, leg $3$ by $\operatorname{diag}(2^{\mu_k})$, and leg $4$ by $\operatorname{diag}(2^{-\mu_l})$ with integer weights $\lambda = (\lambda_0,\lambda_1,\lambda_2,\lambda_3) \in \mathbb{Z}^4$ and $\mu = (\mu_0,\mu_1,\mu_2,\mu_3) \in \mathbb{Z}^4$. The transformed tensor $U^{(\lambda,\mu)}$ has exact entries
$$U^{(\lambda,\mu)}_{i,j,k,l} \;=\; 2^{\lambda_i - \lambda_j + \mu_k - \mu_l}\, U_{i,j,k,l} \qquad (0 \le i,j,k,l \le 3).$$

**Proposition (Gauge test for reaching $X_4$ itself).** *For a fixed normalized array $U = \Psi_3(\gamma T(\mathbf{c}))$, there exist $\lambda, \mu \in \mathbb{Z}^4$ such that $U^{(\lambda,\mu)} \in \mathbb{Z}_{(2)}^{256}$ and $U^{(\lambda,\mu)} \equiv X_4 \pmod{2\mathbb{Z}_{(2)}}$ if and only if:*
1. ***Fixed-support unit condition:*** *Every diagonal-support entry $U_{i,i,k,k}$ ($0 \le i, k \le 3$) is already an odd $2$-adic unit, i.e. $v_2(U_{i,i,k,k}) = 0$.*
2. ***Off-support integer linear system:*** *For every $(i,j,k,l)$ outside the support of $X_4$ (i.e. $i \ne j$ or $k \ne l$) with $U_{i,j,k,l} \ne 0$,*
   $$v_2(U_{i,j,k,l}) + \lambda_i - \lambda_j + \mu_k - \mu_l \;\ge\; 1.$$

*Proof.* On the support of $X_4$ ($i = j$ and $k = l$), the weight shift $\lambda_i - \lambda_i + \mu_k - \mu_k = 0$ vanishes identically, so $U^{(\lambda,\mu)}_{i,i,k,k} = U_{i,i,k,k}$. Congruence to $(X_4)_{i,i,k,k} = 1 \pmod{2\mathbb{Z}_{(2)}}$ therefore holds iff $U_{i,i,k,k} \in \mathbb{Z}_{(2)}^\times$, i.e. $v_2(U_{i,i,k,k}) = 0$. Outside that support, $(X_4)_{i,j,k,l} = 0$, so $U^{(\lambda,\mu)}_{i,j,k,l} \in 2\mathbb{Z}_{(2)}$ is automatic when $U_{i,j,k,l} = 0$ and otherwise equivalent to $v_2(U^{(\lambda,\mu)}_{i,j,k,l}) = v_2(U_{i,j,k,l}) + \lambda_i - \lambda_j + \mu_k - \mu_l \ge 1$. $\square$

*(Remark: this tests reaching $X_4$ itself under these diagonal gauges, not arbitrary elements of $\mathrm{GL}_4(\mathbb{F}_2)^4 \cdot X_4$. Note also that any rational diagonal gauge $\operatorname{diag}(a_i) \otimes \operatorname{diag}(b_j) \otimes \operatorname{diag}(c_k) \otimes \operatorname{diag}(d_l)$ preserving $X_4 \pmod{2\mathbb{Z}_{(2)}}$ satisfies $v_2(a_i b_i c_k d_k) = 0$ for all $i,k$, hence leaves every $v_2(U_{i,i,k,k})$ invariant as well, and permuting diagonal indices $i \mapsto \pi(i)$, $k \mapsto \sigma(k)$ merely permutes the $16$ fixed-support entries among themselves.)*

---

## 2. Complete Fixed-Support Obstruction Across All of $E_3$ (and All $m = 2^j - 1$)

**Theorem (Exact fixed-support obstruction).** *For every $m \ge 1$ ($d = m+1$) and every $T(\mathbf{c}) = \sum_{r=0}^m c_r x^{m-r} y^r \in E_m$, the $d$ fixed-support entries $i = j = 0$, $k = l$ of $U = \Psi_m(T(\mathbf{c}))$ are*
$$\bigl(\Psi_m(T(\mathbf{c}))\bigr)_{0,0,m-r,m-r} \;=\; \frac{(-1)^r}{\binom{m}{r}}\, c_r \qquad (0 \le r \le m).$$
*In particular, for $m = 3$ (and more generally for every all-odd binomial power $m = 2^j - 1$, $j \ge 1$), a nonzero tensor $T(\mathbf{c}) \in E_m$ admits a rational scalar $\gamma \in \mathbb{Q}^\times$ and $X_d$-fixing diagonal weights $(\lambda,\mu) \in \mathbb{Z}^d \times \mathbb{Z}^d$ reaching $X_d \pmod{2\mathbb{Z}_{(2)}}$ **if and only if***
$$v_2(c_0) \;=\; v_2(c_1) \;=\; \dots \;=\; v_2(c_m) \;<\; +\infty,$$
*i.e. $[T(\mathbf{c})] \in \mathcal{V}_2^{(m)}$ — in which case the trivial gauge $\lambda = \mu = 0$ already succeeds. Hence this diagonal-gauge family certifies **zero** new projective points outside $\mathcal{V}_2^{(3)}$ across the entire equivariant space $E_3$.*

*Proof.* In the polynomial monomial basis, expanding $x^{m-r}y^r = ([13][24])^{m-r}([14][23])^r$ sums over $p_{13},p_{24} \in \{0,\dots,m-r\}$ and $p_{14},p_{23} \in \{0,\dots,r\}$ with leg indices
$$i = p_{13}+p_{14},\qquad j' = p_{24}+p_{23},\qquad k = m-p_{13}-p_{23},\qquad l' = m-p_{24}-p_{14},$$
and summand $(-1)^{p_{13}+p_{24}+p_{14}+p_{23}}\binom{m-r}{p_{13}}\binom{m-r}{p_{24}}\binom{r}{p_{14}}\binom{r}{p_{23}}$. Applying $\Psi_m = I \otimes (B_m^{-1})^{\mathsf T} \otimes I \otimes (B_m^{-1})^{\mathsf T}$, where $((B_m^{-1})^{\mathsf T})_{q, m-q} = (-1)^q / \binom{m}{q}$ (Appendix A.1, eq. (41)):
- Setting $i = 0$ forces $p_{13} = p_{14} = 0$.
- Setting $j = 0$ selects column $j' = m$ of $(B_m^{-1})^{\mathsf T}$ with factor $+1$, forcing $p_{24} + p_{23} = m$. Because $p_{24} \le m - r$ and $p_{23} \le r$, this has the **unique** solution $p_{24} = m - r$ and $p_{23} = r$.
- For that unique term, $k = m - r$ and $l' = r$, so leg $4$ hits only $l = m - r = k$ with factor $(-1)^{m-r}/\binom{m}{r}$, while the monomial summand is $(-1)^m$.

Multiplying gives $(\Psi_m(x^{m-r}y^r))_{0,0,k,k} = \delta_{k,m-r}\,(-1)^r/\binom{m}{r}$, proving the formula by linearity.

When $m = 2^j - 1$ (in particular $m = 3$, where $\binom{3}{r} \in \{1, 3\}$), every $\binom{m}{r}$ is odd ($v_2\binom{m}{r} = 0$). Applying the fixed-support unit condition $v_2(U_{0,0,m-r,m-r}) = 0$ to $U = \Psi_m(\gamma T(\mathbf{c}))$ immediately forces $v_2(\gamma c_r) = 0$ for every $0 \le r \le m$, hence $v_2(c_0) = \dots = v_2(c_m) = -v_2(\gamma) < +\infty$. Conversely, if $[T(\mathbf{c})] \in \mathcal{V}_2^{(m)}$, Proposition 21(a) already gives $\Psi_m(\gamma T(\mathbf{c})) \equiv X_d \pmod{2\mathbb{Z}_{(2)}}$ at $\lambda = \mu = 0$. $\square$

*(In the swapped unrescaled frame $\widehat{\Psi}_3 = I \otimes (B_3^{-1})^{\mathsf T} \otimes B_3^{-1} \otimes I$, the same calculation gives $(\widehat{\Psi}_3(T(\mathbf{c})))_{0,0,r,r} = (-1)^r c_r / \binom{3}{r}$ for $0 \le r \le 3$, yielding the identical obstruction.)*

For completeness, all $16$ fixed-support entries of $\Psi_3(T(\mathbf{c}))$ collapse to $6$ distinct linear forms:

| Linear form $U_{i,i,k,k}$ | Fixed-support indices $(i,i,k,k)$ |
| :--- | :--- |
| $c_0$ | $(0,0,3,3),\; (3,3,0,0)$ |
| $-c_1/3$ | $(0,0,2,2),\; (1,1,3,3),\; (2,2,0,0),\; (3,3,1,1)$ |
| $c_2/3$ | $(0,0,1,1),\; (1,1,0,0),\; (2,2,3,3),\; (3,3,2,2)$ |
| $-c_3$ | $(0,0,0,0),\; (3,3,3,3)$ |
| $c_0 + \tfrac{4}{9}c_1 + \tfrac{4}{9}c_2$ | $(1,1,2,2),\; (2,2,1,1)$ |
| $-\tfrac{4}{9}c_1 - \tfrac{4}{9}c_2 - c_3$ | $(1,1,1,1),\; (2,2,2,2)$ |

---

## 3. Independent Off-Support Opposite-Pair Obstruction

Even without looking at the fixed support, the off-support inequalities $v_2(U_{i,j,k,l}) + \lambda_i - \lambda_j + \mu_k - \mu_l \ge 1$ carry an independent obstruction at $m = 3$ (and every $m = 2^j - 1$).

**Lemma (Opposite-pair symmetry).** *For every $m \ge 1$, every $T \in E_m$, and all $0 \le i,j,k,l \le m$, $U = \Psi_m(T)$ satisfies*
$$U_{j,i,l,k} \;=\; \frac{\binom{m}{j}\binom{m}{l}}{\binom{m}{i}\binom{m}{k}}\, U_{i,j,k,l}.$$
*Proof.* Simultaneously swapping legs $(1,3) \leftrightarrow (2,4)$ fixes $x = [13][24]$ and $y = [14][23]$ identically; reversing the monomial basis $e_r \mapsto e_{m-r}$ on all four legs negates every bracket $[ab]$ and likewise fixes $x, y$. Composing both symmetries gives $T_{i,m-j,k,m-l} = T_{j,m-i,l,m-k}$ on every $T \in E_m$. Weight-$0$ torus invariance of $T$ gives $i + (m-j) + k + (m-l) = 2m$, i.e. $i + k = j + l$, so $(-1)^{i+k} = (-1)^{j+l}$. Multiplying by the leg-$2$ and leg-$4$ entries of $\Psi_m$,
$$U_{i,j,k,l} = \frac{(-1)^{j+l}}{\binom{m}{j}\binom{m}{l}}\,T_{i,m-j,k,m-l}, \qquad U_{j,i,l,k} = \frac{(-1)^{i+k}}{\binom{m}{i}\binom{m}{k}}\,T_{j,m-i,l,m-k},$$
yields the stated ratio immediately. $\square$

At $m = 3$ (and every $m = 2^j - 1$), every binomial coefficient is odd, so $v_2(U_{j,i,l,k}) = v_2(U_{i,j,k,l})$ identically! Summing the two off-support gauge inequalities for any nonzero opposite pair $\{(i,j,k,l), (j,i,l,k)\}$,
$$\bigl(v_2(U_{i,j,k,l}) + \lambda_i - \lambda_j + \mu_k - \mu_l\bigr) + \bigl(v_2(U_{j,i,l,k}) + \lambda_j - \lambda_i + \mu_l - \mu_k\bigr) \;\ge\; 2,$$
cancels all gauge weights identically and forces $v_2(U_{i,j,k,l}) \ge 1$ **already at $\lambda = \mu = 0$**. Thus no $X_4$-fixing diagonal gauge can even rescue a single odd off-support entry at $m = 3$. (By contrast, when $m \ne 2^j - 1$, the binomial ratio has nonzero $2$-adic valuation, which is precisely why the $X_d$-fixing diagonal balancing of Appendix A.3 Case 1 succeeds for odd $m \ne 2^j - 1$ and even $m$ with $v_2\binom{m}{m/2}$ even.)

At $m = 3$, the $28$ nonzero off-support entries of $\Psi_3(T(\mathbf{c}))$ partition into $14$ opposite pairs:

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

## 4. Check on the Old Failing Example $T_- = x^3 + 2x^2y + xy^2 + y^3$

For the failing example $T_- = x^3 + 2x^2y + xy^2 + y^3 \in E_3 \setminus \Pi_3$ ($\mathbf{c} = (1, 2, 1, 1)$) from Appendix B.1, **its obstruction is already on the fixed support**:
- At $\gamma = 1$, $12$ of the $16$ fixed-support entries are odd $2$-adic units (including $U_{0,0,3,3} = 1$, $U_{0,0,1,1} = 1/3$, $U_{0,0,0,0} = -1$, $U_{1,1,1,1} = -7/3$, $U_{1,1,2,2} = 7/3$), whereas the $4$ entries at $(0,0,2,2)$, $(1,1,3,3)$, $(2,2,0,0)$, and $(3,3,1,1)$ all equal $-2/3$ ($v_2 = 1$).
- Therefore, for **every** rational scalar $\gamma \in \mathbb{Q}^\times$,
  $$v_2(\gamma U_{0,0,2,2}) - v_2(\gamma U_{0,0,3,3}) \;=\; 1 \;\ne\; 0,$$
  so no scalar normalization and no $X_4$-fixing diagonal gauge $(\lambda, \mu) \in \mathbb{Z}^4 \times \mathbb{Z}^4$ can ever make both fixed-support entries odd units simultaneously.
- Independently, $6$ of the $14$ opposite off-support pairs are also odd at $\gamma = 1$ (for instance $(0,1,3,2) \mapsto -5/9$ and $(1,0,2,3) \mapsto -5$), so even the off-support system alone is infeasible.

---

## 5. Consequences for Edge-Pairing Cost Bounds and What Remains Open

- **No new cost bounds:** Because $X_4$-fixing diagonal power-of-two gauges yield **no** new certified points outside $\mathcal{V}_2^{(3)}$, joining certified points to $[H_3]$ or $[J_3]$ produces no new cost inequalities beyond Proposition 21(c).
- **What remains open:** Enlarging the modular congruence certificate on $E_3$ beyond $\mathcal{V}_2^{(3)}$ requires genuinely **non-diagonal** changes of $2$-adic lattice in $\mathrm{GL}_4(\mathbb{Q})^4$ (for example, frames mixing weight spaces so that the fixed-support entries $U_{0,0,3-r,3-r}$ are no longer pure monomial coordinates $c_r$, or frames reaching a non-identity element of $\mathrm{GL}_4(\mathbb{F}_2)^4 \cdot X_4$). Nothing in this note constrains actual maximum-cost maps on $E_3$ or extends to non-modular flats.

---

## 6. Exact Replay

Running `py paper/verify_diagonal_gauge_m3.py` (Python 3 stdlib + SymPy) verifies from scratch:
1. Both exact identities $U_{0,0,m-r,m-r} = (-1)^r c_r / \binom{m}{r}$ and $U_{j,i,l,k} = \frac{\binom{m}{j}\binom{m}{l}}{\binom{m}{i}\binom{m}{k}} U_{i,j,k,l}$ symbolically for all $m \in \{1, 2, 3, 4, 5\}$;
2. The complete $16$-entry fixed support and $14$-pair off-support tables for $m = 3$ (and the swapped $(2,3)$ frame);
3. The fixed-support and off-support obstructions on $T_- = x^3 + 2x^2y + xy^2 + y^3$;
4. That every tensor in $\mathcal{V}_2^{(3)}$ already satisfies all fixed-support and off-support conditions at $\lambda = \mu = 0$.
