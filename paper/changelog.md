# Changelog — Revisions on `review/sym2-dichotomy`

**Base commit on `main`:** `5d7d90ff3a97f1251444168ca5d36a66d0b86016` (`main` untouched at `89003be`; README macro fixes on `main` preserved)  
**Review branch:** `review/sym2-dichotomy` (Pass 1: `8101ed1`; Pass 2: `c544be7`; Pass 3: `b20a526`; Pass 4: `eadfc6a`; Pass 5: `af2ffff`; Pass 6: `d925a08`; Pass 7: `1103de0`; Pass 8: `d56c1aa`; Pass 9: updated here)  
**Status label:** Retained as *Working research note*.

---

## Pass 9 (following `d56c1aa`): Partial-Trace Closure of All Paired Changes Reaching $X_4$ Directly, and $M \otimes N$ Orbit Constraints at $m = 3$

All prior results are preserved intact; the 27-page main paper and `main` branch remain untouched. Pass 9 adds Sections 7–8 (Theorem 10 and Proposition 11) to `paper/diagonal-gauge-m3.md` and Part C to `paper/verify_diagonal_gauge_m3.py` (scope: *modular flats only*):

1. **Partial-trace no-enlargement theorem for paired changes reaching $X_4$ directly (Theorem 10):**
   - For $R = \Z_{(2)}$, $F = \operatorname{Flat}_{13|24}(\Psi_3(T))$, and $A = (\gamma F - I_{16})/2$, integrality of $(P \otimes Q) A (P \otimes Q)^{-1}$ on a product lattice forces $\operatorname{tr}_2(A) = (\operatorname{tr}(A)/4)I_4$ and $\operatorname{tr}_2(A^2) = (\operatorname{tr}(A^2)/4)I_4$ (scalar by $\SL_2$-equivariance and Schur's lemma on $W_3$) to lie in $M_4(R)$, independent of $P, Q \in \GL_4(\Q)$.
   - Absorbing $\gamma$, $\operatorname{tr}(F)/4 = c_0 - c_3 + (c_2 - c_1)/3$ forces $c_1 \equiv c_2 \pmod{2R}$ (eliminating $T_-$). When $c_1, c_2 \in 2R$, the eigenvalues of $F$ mod $4R$ alternate $(-c_3, c_3, -c_3, c_3)$, giving odd multiplicity $10$ or $6$ for $A$ and $\operatorname{tr}(A^2) \equiv 2 \pmod{4R}$ (eliminating $H_3 + J_3 + 2D_3$ and leaving precisely $\mathcal{V}_2^{(3)}$).
   - Added exact checks on both $T_- = (1,2,1,1)$ and $H_3 + J_3 + 2D_3 = (3,-6,6,-1)$ across both odd scalar classes $\gamma \equiv 1, 3 \pmod 4$ (concrete $\gamma = \pm 1$ and symbolic $\gamma = 4t + 1, 4t + 3$).
2. **Partial-trace and $\F_2$-rank constraints for paired changes reaching a nonidentity mod-$2$ orbit representative $M \otimes N$ (Proposition 11):**
   - Proved that Proposition 9(2) holds unchanged, both $M, N \in \GL_4(\F_2)$ must be unipotent ($\chi_M = \chi_N = (t+1)^4$), and $\operatorname{tr}_2(B) \equiv \operatorname{tr}(N) M = 0 \pmod 2$ still forces $c_1 \equiv c_2 \pmod{2R}$ (ruling out $T_-$ for all $M \otimes N$).
   - When $c_1, c_2 \in 2R$, proved $\operatorname{tr}(F^2) \equiv 8 \pmod{16R}$ identically and $\operatorname{tr}(\widetilde{N}^2) = e_1^2 - 2e_2 \equiv 0 \pmod{4R}$ (lift-independent), forcing the $\F_2$-commutator equations $U\bar{X} + \bar{X}U = I_4$ and $V\bar{Y} + \bar{Y}V = I_4$ ($M = I_4 + U$, $N = I_4 + V$), which eliminate Jordan types $(1,1,1,1)$, $(2,1,1)$, and $(3,1)$.
   - Combining $\operatorname{rk}_{\F_2}(M \otimes N + I_{16}) \le \operatorname{rk}_{\Q}(B - \lambda_6 I_{16})$ ($\le 9$ on $E_3$; $\le 6$ on $\Pi_3$) with the exact $\F_2$-ranks ($12$ whenever Jordan type $(4)$ appears, $8$ for $(2,2) \times (2,2)$) eliminates Jordan type $(4)$ on all of $E_3$ and eliminates the entire pairing plane $\Pi_3 \setminus \mathcal{U}_2^{(3)}$ (including $H_3 + J_3 + 2D_3$), leaving only off-pairing-plane even-$(c_1,c_2)$ tensors ($c_1 + c_2 \ne 0$, e.g. $x^3 + 2x^2y + 2xy^2 + y^3$) targeting $(2,2) \times (2,2)$ unipotent involutions.

---

## Pass 8 (`d56c1aa`): Closing $P_{\mathrm{sd}}$ and Frame-Independent $13|24$ / $14|23$ Eigenvalue Necessary Tests at $m = 3$

All results in `1103de0` are preserved intact, and the main paper stays untouched at **27 pages** (already pointing to `paper/diagonal-gauge-m3.md` and `paper/verify_diagonal_gauge_m3.py` in Appendix C.2). Pass 8 extends the short companion note and exact replay script with two results (scope: *modular flats only*):

1. **Independent verification closing the symplectic sum-and-difference frame $P_{\mathrm{sd}}$ (Proposition 7 in `paper/diagonal-gauge-m3.md`):**
   - Confirmed exact $\Z_{(2)}$-lattice $\Lambda_3^{\mathrm{sd}} = \Z_{(2)}H_3 \oplus \Z_{(2)}J_3 \oplus \Z_{(2)}D_3 \oplus 2\Z_{(2)}x^2y$ (index $2$ inside $\Lambda_3$) via both full $256$-row $\Z$-HNF and the $4 \times 4$ unit-minor witness on `(0,0,0,0), (0,0,1,1), (0,0,2,2), (0,1,0,1)` ($\det M_{\mathrm{wit}} = 1$, $9 M_{\mathrm{wit}}$ rows `(0,-9,9,-9)`, `(9,0,9,9)`, `(0,0,9,-3)`, `(0,0,0,9)`).
   - Confirmed exact $15$-class $12|34$ $\F_2$-rank histogram `1:1, 3:1, 4:1, 6:2, 7:2, 16:8`, with only $D_3$ passing the $\GL_4(\F_2)^4 \cdot X_4$ orbit test.
   - Resulting projective certificate set $\mathcal{P}_3^{\mathrm{sd}} \subsetneq \mathcal{V}_2^{(3)}$ strictly shrinks $\mathcal{V}_2^{(3)}$ (missing e.g. $T_+ = (1,1,1,1)$).
2. **Frame-independent Clebsch–Gordan eigenvalue necessary test for arbitrary rational paired changes $(P, P^{-\mathsf T}, Q, Q^{-\mathsf T})$ aiming directly at $X_4$ (Propositions 8–9 in `paper/diagonal-gauge-m3.md`):**
   - Because $(P, P^{-\mathsf T}, Q, Q^{-\mathsf T})$ conjugates $F = \operatorname{Flat}_{13|24}(\Psi_3(T))$ by $P \otimes Q$ (and $F' = \operatorname{Flat}_{14|23}(\Psi_3(T))$ by $P \otimes Q^{-\mathsf T}$) while fixing $X_4 = I_{16}$, carrying $\gamma U$ to $X_4 \pmod{2\Z_{(2)}}$ forces all four rational Clebsch–Gordan eigenvalues of $F$ (and $F'$) to be odd $2$-adic units under one common scalar $\gamma$. (Arbitrary final mod-$2$ orbit changes are kept strictly distinct.)
   - Computed the exact eigenvalues on $W_6, W_4, W_2, W_0$ (multiplicities $7, 5, 3, 1$): on $13|24$, $(-c_3,\; c_3+\tfrac{2}{3}c_2,\; -c_3-\tfrac{10}{9}(c_1+c_2),\; c_3+\tfrac{4}{3}c_2+2c_1+4c_0)$; on $14|23$, $(c_0,\; -c_0-\tfrac{2}{3}c_1,\; c_0+\tfrac{10}{9}(c_1+c_2),\; -c_0-\tfrac{4}{3}c_1-2c_2-4c_3)$.
   - Proved exact necessary loci: $v_2(c_1), v_2(c_2) \ge v_2(c_3)$, $v_2(c_0) \ge v_2(c_3) - 1$ for $13|24$ alone (ruling out e.g. $2x^3+x^2y+xy^2+2y^3$ across all paired changes, while letting through $J_3$); and $v_2(c_0) = v_2(c_3) \le \min\{v_2(c_1), v_2(c_2)\}$ for both flattenings simultaneously.
   - Both tests are strictly weaker than $\mathcal{V}_2^{(3)}$ (and not sufficient: $H_3 + J_3$ passes both despite Proposition 11). Isolated $T_- = x^3 + 2x^2y + xy^2 + y^3 \in E_3 \setminus \Pi_3$ (eigenvalues $(-1, 5/3, -13/3, 31/3)$ and $(1, -7/3, 13/3, -29/3)$, escaping Proposition 11's contraction-determinant obstruction) — along with the pairing-plane survivor $H_3 + J_3 + 2D_3$ — as the concrete future constructive test (deciding whether $\tfrac{1}{2}(F(T_-)-I_{16})$ preserves a decomposable $\Z_{(2)}$-lattice $L_1 \otimes L_3$).

---

## Pass 7 (`1103de0`): Closing Arbitrary Rational Diagonal Changes + Mod-2 Orbits for $m = 2^j - 1$

Preserves both obstructions from `d925a08` intact and upgrades the companion note `paper/diagonal-gauge-m3.md` and replay script `paper/verify_diagonal_gauge_m3.py` to close the entire rational diagonal + $\GL_d(\F_2)^4$-orbit family on all four unrescaled normalizing frames ($\Psi_m$, $\widehat{\Psi}_m$, and their $(1,3)$, $(1,4)$ twins) for every $m = 2^j - 1$ ($j \ge 1$). The main paper stays at **27 pages**, with only the one-sentence pointer in Appendix C.2 sharpened.

### 1. Proved Additions (`paper/diagonal-gauge-m3.md`, `paper/verify_diagonal_gauge_m3.py`)
**Scope:** *Modular flats ONLY* (sufficient congruence certificates via Eto, Theorem 7.11); closes arbitrary rational diagonal leg changes + overall scalar + $\GL_d(\F_2)^4$-orbit changes in the unrescaled normalizing frames for $m = 2^j - 1$, without exhausting non-diagonal changes of $2$-adic lattice in $\GL_d(\Q)^4$, arbitrary flats, or actual maximizers.

1. **Orbit reduction via torus-weight support (Lemma 4):** In $\Psi_m$ ($i - j = -(k - l)$) and swapped $\widehat{\Psi}_m$ ($i - j = +(k - l)$), arbitrary rational diagonal scaling + scalar + clearing odd denominators preserves all support zeros. If the mod-$2$ residue $\bar{W}$ lies in $\GL_d(\F_2)^4 \cdot X_d$, Proposition 23(a) writes $\bar{W} = M_{12} \otimes_{12|34} M_{34}$ with invertible $M_{12}, M_{34}$; rectangular support forces $i - j = s$ constant on $\operatorname{supp}(M_{12})$ and $k - l = \varepsilon s$ constant on $\operatorname{supp}(M_{34})$. Invertibility rules out $s \ne 0$, forcing $M_{12} = M_{34} = I_d$ and $\bar{W} = X_d$ already over $\F_2$.
2. **Constant paired valuation sums and full closure for $m = 2^j - 1$ (Lemma 5 and Theorem 6):** Using reversal and $(1,2) \leftrightarrow (3,4)$ symmetries on $U_{i,i,k,k}$, the ultrametric bound on $\Psi_m \in \GL_d(\Z_{(2)})^4$, and the elementary diagonal-support parity identity $(x^{m-r}y^r)_{i,m-i,i,m-i} \equiv 0 \pmod 2$ ($0 \le r \le m - 1$), proved that being odd on all diagonal-support entries forces both paired valuation sums $\alpha_i = v_2(a_i) + v_2(b_i)$ and $\beta_k = v_2(c_k) + v_2(d_k)$ to be constants $\alpha_0, \beta_0$ with $v_2(\gamma) + \alpha_0 + \beta_0 = -v_2(c_0)$ ($= 0$ once $T(\mathbf{c})$ is normalized to $\min_r v_2(c_r) = 0$). Normalizing away $\alpha_0, \beta_0$ reduces directly to an $X_d$-fixing gauge and proves $[T(\mathbf{c})] \in \mathcal{V}_2^{(m)}$ across all four unrescaled frames (including swapped $\widehat{\Psi}_m$).
3. **Negative control $T_- = x^3 + 2x^2y + xy^2 + y^3$:** Verified the gauge-invariant $2 \times 2$ cross-difference $v_2(W_{0,0,2,2}) + v_2(W_{1,1,3,3}) - v_2(W_{0,0,3,3}) - v_2(W_{1,1,2,2}) = 1 + 1 - 0 - 0 = 2 \ne 0$, ruling out every rational diagonal rescaling + scalar directly.
4. **Proposed single non-diagonal test (no blind search):** Proposed the symplectic sum-and-difference frame $P_{\mathrm{sd}}$ on $\{e_0, e_3\}$ and $\{e_1, e_2\}$ of $W_3$ ($\Phi_{\mathrm{sd}} = (P_{\mathrm{sd}} \otimes (P_{\mathrm{sd}}^{-1})^{\mathsf T} \otimes P_{\mathrm{sd}} \otimes (P_{\mathrm{sd}}^{-1})^{\mathsf T}) \circ \Psi_3$), which changes the $2$-adic lattice ($\det P_{\mathrm{sd}} = 4$), breaks both the torus-weight support law and isolated monomial fixed support, and preserves $\mathcal{U}_2^{(3)}$ on $\Pi_3$ with zero $2$-adic denominators because $P_{\mathrm{sd}} B_3 P_{\mathrm{sd}}^{\mathsf T} = 2\Omega$ with $\det\Omega = 9 \in \Z_{(2)}^\times$.

---

## Pass 6 (`d925a08`): Diagonal $X_4$-Fixing Gauges on $E_3$ (Separate Note)

All results from `af2ffff` (including Proposition 24 and Appendix C) are preserved intact. To keep the main manuscript at 27 pages, Pass 6 puts the full calculation and replay in a short separate note `paper/diagonal-gauge-m3.md` and `paper/verify_diagonal_gauge_m3.py`, adding only a one-sentence pointer in Appendix C.2.

### 1. Proved Obstruction (`paper/diagonal-gauge-m3.md`, `paper/verify_diagonal_gauge_m3.py`)
**Scope:** *Modular flats ONLY* (testing congruence to $X_4$ itself under $X_4$-fixing diagonal power-of-two gauges in $\Psi_3$, not all mod-$2$ orbits, general changes of lattice, arbitrary flats, or actual maximizers).

1. **Exact diagonal-gauge test:** Scaling legs $1,2,3,4$ by $2^{\lambda_i}, 2^{-\lambda_j}, 2^{\mu_k}, 2^{-\mu_l}$ ($\lambda,\mu \in \Z^4$) fixes $X_4$ identically and multiplies entry $(i,j,k,l)$ of $U = \Psi_3(\gamma T(\mathbf{c}))$ by $2^{\lambda_i-\lambda_j+\mu_k-\mu_l}$. Reaching $X_4 \pmod{2\Z_{(2)}}$ holds **iff** every fixed-support entry $U_{i,i,k,k}$ is already an odd $2$-adic unit ($v_2(U_{i,i,k,k}) = 0$) and every nonzero off-support entry satisfies $v_2(U_{i,j,k,l}) + \lambda_i - \lambda_j + \mu_k - \mu_l \ge 1$.
2. **Complete fixed-support obstruction across all of $E_3$ (and all $m = 2^j - 1$):** Proved the exact identity $(\Psi_m(T(\mathbf{c})))_{0,0,m-r,m-r} = (-1)^r c_r / \binom{m}{r}$ for all $m \ge 1$ ($0 \le r \le m$; likewise $U_{0,0,r,r}$ in the swapped $(2,3)$ frame). For $m = 3$ (and every $m = 2^j - 1$, where all $\binom{m}{r}$ are odd), the fixed-support unit condition alone forces $v_2(c_0) = \dots = v_2(c_m) < +\infty$, i.e. $[T(\mathbf{c})] \in \mathcal{V}_2^{(m)}$, where $\lambda = \mu = 0$ already succeeds. Thus **zero** new projective points are certified outside $\mathcal{V}_2^{(3)}$, and no new edge-pairing cost bounds arise from this gauge family.
3. **Independent off-support opposite-pair obstruction:** Proved $U_{j,i,l,k} = \frac{\binom{m}{j}\binom{m}{l}}{\binom{m}{i}\binom{m}{k}} U_{i,j,k,l}$ for all $m \ge 1$ and $T \in E_m$. At $m = 3$ (and all $m = 2^j - 1$), the ratio is a $2$-adic unit, so summing each of the $14$ opposite off-support pairs cancels $\lambda, \mu$ identically and forces $v_2(U_{i,j,k,l}) \ge 1$ already at $\lambda = \mu = 0$.
4. **Old failing example $T_- = x^3 + 2x^2y + xy^2 + y^3$:** Its obstruction is already on the fixed support ($U_{0,0,3,3} = 1$ odd vs $U_{0,0,2,2} = -2/3$ even, so $v_2(\gamma U_{0,0,2,2}) - v_2(\gamma U_{0,0,3,3}) = 1 \ne 0$ for every $\gamma \in \Q^\times$), and independently $6$ of the $14$ opposite off-support pairs are odd at $\gamma = 1$.

---

## Pass 5 (`af2ffff`): Fixed-Lattice $\GL_d(\F_2)^4$-Orbit Limits and One-Parameter $m = 4$ Frame Family

All results from `eadfc6a` (including the full-space lattices for $m = 2^j - 1$ and $m = 4$, the $5 \times 5$ determinant $-3$ witness, and the $m = 7$ non-pairing-plane lower gap) are preserved intact. To keep the main argument concise, Pass 5 adds only a two-sentence pointer in §6 (plus updated Provenance in §7), placing all proofs, rank histograms, and calculations in a short **Appendix C** alongside the exact standalone replay script `paper/verify_fixed_lattice_mod2.py`.

### 1. Proved Additions (Appendix C: Propositions 23–24, Table 2, and `paper/verify_fixed_lattice_mod2.py`)
**Scope:** *Modular flats ONLY* (sufficient congruence certificates via Eto, Theorem 7.11); fixed-lattice negative results are exact limits of the fixed-lattice mod-$2$ method, not statements about actual maxima; the $m = 4$ one-parameter optimality result settles the entire infinite scaling family $u \in \Z$ keeping $G$ fixed, without claiming to exhaust arbitrary changes of $2$-adic lattice in $\GL_5(\Q)^4$ or extend to non-modular flats.

1. **Exact $\GL_d(\F_2)^4$-orbit criterion and $\GL_d(\Z_{(2)})^4$ lifting (Proposition 23, Appendix C.1):**
   - Proved that a nonzero residue tensor $\bar{U} \in \F_2^{d \times d \times d \times d}$ lies in $\GL_d(\F_2)^4 \cdot X_d$ **if and only if** $\rk_{\F_2}\operatorname{Flat}_{12|34}(\bar{U}) = 1$ and both resulting (unique over $\F_2$) $d \times d$ pair factors $M_{12}, M_{34} \in \F_2^{d \times d}$ are invertible.
   - Proved that elementary row operations over $\F_2$ lift $(M_{12}^{-1}, I_d, M_{34}^{-1}, I_d)$ directly to unimodular matrices $(L_{12}, I_d, L_{34}, I_d) \in \GL_d(\Z)^4 \subset \GL_d(\Z_{(2)})^4$, mapping the entire coset $U + (2\Z_{(2)})^{d^4}$ to $X_d + (2\Z_{(2)})^{d^4}$ and certifying $F = 4\log d$ for every modular flat. (Self-tested in the replay script on scrambled copies of $X_4$ and $X_5$.)
2. **Exhaustive fixed-lattice residue enumeration for $m = 3$ and $m = 4$ (Appendix C.2, Table 2):**
   - Tested all $15$ nonzero classes of $\Lambda_3 / 2\Lambda_3$ under $\Psi_3 \bmod 2$ ($m = 3$, $d = 4$) and all $31$ nonzero classes of $\Lambda_4^{\mathrm{sym}} / 2\Lambda_4^{\mathrm{sym}}$ under $\Phi_{\mathrm{sym}} \bmod 2$ ($m = 4$, $d = 5$, $u = 1$).
   - **Exact fixed-lattice limit:** **Zero extra orbit classes occur** in either case. Only the single already-certified class ($D_3 \equiv x^3 + x^2y + xy^2 + y^3 \pmod{2\Lambda_3}$ for $m = 3$; $D_4 \pmod{2\Lambda_4^{\mathrm{sym}}}$ for $m = 4$) even has $12|34$ flattening rank $1$ over $\F_2$ (with $M_{12} = M_{34} = I_d$).
   - Complete $12|34$ flattening $\F_2$-rank histograms recorded in Table 2:
     - $m = 3$ ($15$ classes): `1:1, 4:4, 6:2, 16:8`.
     - $m = 4, u = 1$ ($31$ classes): `1:1, 3:1, 4:1, 7:1, 8:3, 9:2, 10:1, 11:1, 15:2, 16:4, 17:2, 19:2, 20:2, 24:4, 25:4`.
3. **One-parameter $m = 4$ frame family $P^{(u)}$ ($u \in \Z$) and strict projective optimality of $u = 1$ (Proposition 24, Appendix C.3):**
   - Parameterized $u_1^{(u)} = 2^{-u}e_1 + 2^{u-2}e_3$, $v_1^{(u)} = 2^{-u}e_1 - 2^{u-2}e_3$ ($u \in \Z$), preserving $G = 2\operatorname{diag}(1,-1,-1,1,3)$ identically and recovering the reflected asymmetric ($u = 0$), symmetric ($u = 1$), and Appendix A.3 asymmetric ($u = 2$) frames.
   - Proved **for all $u \in \Z$** (not merely a finite range, with exact $\Z$-HNF cross-checks on $u \in \{-3, \dots, 5\}$):
     - *Reflection symmetry:* $\Phi^{(2-u)}(T) = S_{\mathrm{sign}}^{\otimes 4}\Phi^{(u)}(T)$ via the reversal matrix $J_{\mathrm{rev}}$, giving $\Lambda_4^{(2-u)} = \Lambda_4^{(u)}$ and identical mod-$2$ reductions.
     - *Exact lattice:* $\Lambda_4^{(u)} = \Z_{(2)}H_4 \oplus \Z_{(2)}J_4 \oplus \Z_{(2)}D_4 \oplus 2^{\alpha(u)}\Z_{(2)}x^3y \oplus 2^{\beta(u)}\Z_{(2)}x^2y^2$, with $(\alpha(1),\beta(1)) = (3,2)$ and $(\alpha(u),\beta(u)) = (2|u-1|+4,\, 2|u-1|+3)$ for all $u \in \Z \setminus \{1\}$ — proved via the torus-weight Laurent restriction ($q^{\pm 2}, q^0$ in $q = 2^{u-1}$), exact symbolic valuation floors across all $625$ entries, and the $5 \times 5$ block-upper-triangular witness matrix $M_q$ on $\mathcal{R}' = \{(0,1,0,1),(0,1,1,0),(0,0,1,1),(0,2,2,4),(0,4,2,2)\}$ with $\det M_q = -(2^{4|u-1|}+1)^2 \in \Z_{(2)}^\times$.
     - *Universal mod-$2$ image for $u \ne 1$ and strict projective optimality:* For every $u \in \Z \setminus \{1\}$, $\Phi^{(u)}(\Lambda_4^{(u)}) \bmod 2$ is independent of $u$ (rank histogram `1:1, 2:1, 3:1, 6:2, 7:2, 10:4, 11:4, 24:8, 25:8`), and $D_4 + 2\Lambda_4^{(u)}$ is the unique $\GL_5(\F_2)^4 \cdot X_5$ class for every $u \in \Z$. Comparing full **projective certificate sets** $\mathcal{P}^{(u)} \subset \PP(E_4)$ (allowing all $\GL_5(\Z_{(2)})^4$ leg changes) yields the strictly nested chain
       $$\mathcal{P}^{(1)} \supsetneq \mathcal{P}^{(0)} = \mathcal{P}^{(2)} \supsetneq \mathcal{P}^{(-1)} = \mathcal{P}^{(3)} \supsetneq \cdots,$$
       with explicit separating witnesses $[D_4 + 8x^2y^2], [D_4 + 16x^3y] \in \mathcal{P}^{(1)} \setminus \bigcup_{u \ne 1}\mathcal{P}^{(u)}$.

---

## Earlier Passes on `review/sym2-dichotomy` (preserved)
- **Pass 4 (`eadfc6a`):** Proposition 21 & Appendix B (full-space modular congruence certificates for $m = 2^j - 1$ and $m = 4$, checkable $5 \times 5$ determinant $-3$ witness, $m = 3$ checks, $m = 7$ non-pairing-plane lower gap).
- **Pass 3 (`b20a526`):** Proposition 20 & Appendix A (higher-power modular congruence loci on $\Pi_m$, weighted line test, $m \ge 5$ modular gap on $\Pi_m$); clarified Theorem 16 as a non-constructive error bound.
- **Pass 2 (`c544be7`):** Theorem 16 quantitative finite-exception error bound (all flats) and Proposition 18 / Remark 19 symmetric-square modular-locus line and conic tests.
- **Pass 1 (`8101ed1`):** Fixed Proposition 12 and Theorem 14 strict cutoffs; proved Theorem 15 dichotomy and Proposition 17 curve interpolation.

---

## Build & Replay Check
- Executed `py paper/verify_diagonal_gauge_m3.py` and `py paper/verify_fixed_lattice_mod2.py`: **all assertions passed**.
- Rebuilt `paper/addition-equivariant-atg.pdf` via `pdflatex` $\to$ `bibtex` $\to$ `pdflatex` $\to$ `pdflatex` (**27 pages**, **0 errors, 0 warnings, 0 undefined references/citations, 0 overfull/underfull `\hbox`/`\vbox`es**); updated page 25 visually inspected.
