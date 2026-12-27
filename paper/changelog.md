# Changelog — Revisions on `review/sym2-dichotomy`

**Base commit on `main`:** `5d7d90ff3a97f1251444168ca5d36a66d0b86016` (`main` untouched at `89003be`; README macro fixes on `main` preserved)  
**Review branch:** `review/sym2-dichotomy` (Pass 1: `8101ed1`; Pass 2: `c544be7`; Pass 3: `b20a526`; Pass 4: updated here)  
**Status label:** Retained as *Working research note*.

---

## Pass 4 (following `b20a526`): Full-Space Modular Congruence Certificates for $m = 2^j - 1$ and $m = 4$

All results from `b20a526` (including the denominator-free pairing-plane locus $\mathcal{U}_2^{(m)}$ and all scope caveats) are preserved intact. No private two-copy entropy proof was folded in.

### 1. Proved Additions (Proposition 21 in §6, full proofs & witness matrices in Appendix B)
**Scope:** *Modular flats ONLY* (sufficient congruence certificates via Eto, Theorem 7.11); failure of a certificate implies no bound on cost, certified loci do not characterize all maximizers, and none of the results extend to arbitrary flats.

1. **Exact full-space criterion for $m = 2^j - 1$ ($j \ge 1$) and $m = 3$ checks (Proposition 21(a), Appendix B.1):**
   - Because every $\binom{2^j-1}{i}$ is odd, the unrescaled normalizing operator $\Psi_m = I \otimes (B^{-1})^{\mathsf T} \otimes I \otimes (B^{-1})^{\mathsf T}$ lies in $\GL_d(\Z_{(2)})^4$.
   - Proved that $\Psi_m(\lambda T(\mathbf{c})) \equiv X_d \pmod{2\Z_{(2)}}$ holds for some $\lambda \in \Q^\times$ **if and only if** $\lambda\mathbf{c}$ is congruent to $(x-y)^m$ modulo $2\Z_{(2)}$, equivalently $v_2(c_0) = v_2(c_1) = \dots = v_2(c_m) < +\infty$ (locus $\mathcal{V}_2^{(m)} \subset \PP(E_m)$). Necessity is proved by specializing $v_1=(1,0)$, $v_2=(0,1)$, $v_3=(1,1)$, $v_4=(s,t)$ (so $x=-s, y=-t$).
   - Explicit $m = 3$ checks in $E_3 \setminus \Pi_3$ (verified on all $256$ entries): $T_+ = x^3 + x^2y + xy^2 + y^3 \in \mathcal{V}_2^{(3)}$ certifies $F(T_+) = 4\log 4$ for every modular flat; $T_- = x^3 + 2x^2y + xy^2 + y^3$ fails ($\Psi_3(T_-)_{0,0,2,2} = -2/3 \not\equiv 1 \pmod{2\Z_{(2)}}$), giving no bound on $F(T_-)$.
2. **Exact $\Z_{(2)}$-lattice and mod-$2$ congruence class for $m = 4$ (Proposition 21(b), Appendix B.2):**
   - In the symmetric balanced orthogonal frame $P_{\mathrm{sym}}$ ($u_1 = \tfrac{1}{2}e_1 + \tfrac{1}{2}e_3$, $v_1 = \tfrac{1}{2}e_1 - \tfrac{1}{2}e_3$, preserving $G = 2\operatorname{diag}(1,-1,-1,1,3)$ and $\mathcal{U}_2^{(4)}$ on $\Pi_4$), proved by exact $\Z$-Hermite normal form on all $625$ entries and by an explicit checkable $5 \times 5$ submatrix $M_{\mathcal{R}}^{\mathrm{HJD}}$ (with $\det(M_{\mathcal{R}}^{\mathrm{HJD}}\operatorname{diag}(1,1,1,8,4)) = -3 \in \Z_{(2)}^\times$) that in $T = aH_4 + bJ_4 + cD_4 + d_1 x^3y + d_2 x^2y^2$:
     $$\Lambda_4^{\mathrm{sym}} = \Z_{(2)}H_4 \oplus \Z_{(2)}J_4 \oplus \Z_{(2)}D_4 \oplus 8\Z_{(2)}x^3y \oplus 4\Z_{(2)}x^2y^2, \qquad \mathcal{C}_4^{\mathrm{sym}} = D_4 + 2\Lambda_4^{\mathrm{sym}}$$
     (i.e. $v_2(c)=0$, $v_2(a),v_2(b)\ge 1$, $v_2(d_1)\ge 4$, $v_2(d_2)\ge 3$; explicit monomial-coordinate form also given).
   - Compared with the asymmetric Appendix A.3 split ($s_1 = 1/4, s_3 = 1$), where exact HNF gives $64\Z_{(2)}x^3y \oplus 32\Z_{(2)}x^2y^2$ (and $v_2(d_1)\ge 7, v_2(d_2)\ge 6$ for $X_5$): symmetrizing shrinks the extra-direction denominator allowances by $8\times$.
   - Explicit cancellation & boundary checks: $4(x^3y+xy^3)$ and $6x^2y^2$ individually have denominator $2$ at $(0,2,0,2)$ ($5/2$ and $3/2$), while $4(x^3y+xy^3)-6x^2y^2 = H_4+J_4-D_4$ cancels to $1 \in \Z$; outside $\Pi_4$, $D_4+8x^2y^2$ and $D_4+16x^3y$ certify $X_5$, $D_4+4x^2y^2$ and $D_4+8x^3y$ are integral but fail mod-$2$, and $D_4+2x^2y^2$, $D_4+4x^3y$ fail integrality.
3. **Full-space rational-line criterion ($m = 2^j - 1$, in particular $m = 3$) and $m = 7$ non-pairing-plane lower gap (Proposition 21(c), Appendix B.3):**
   - For $m = 2^j - 1$ ($j \ge 2$) and $P = [c_0:\dots:c_m] \in \PP(E_m)$, $\overline{[H_m]P}$ ($P \ne [H_m]$) meets $\mathcal{V}_2^{(m)}$ **iff** $v_2(c_1)=\dots=v_2(c_m)<\infty$, and $\overline{[J_m]P}$ ($P \ne [J_m]$) meets $\mathcal{V}_2^{(m)}$ **iff** $v_2(c_0)=\dots=v_2(c_{m-1})<\infty$; either yields $f(P) \ge M_m - C_m(F)$ for every modular flat (at $m = 3$, $f(P) \ge 4\log 4 - C_3(F)$, so $f(P) = L_3$ saturates $C_3(F) = \Delta_3$).
   - At $m = 7$ (verified on all $8^4 = 4096$ entries), combining with $C_7(F) \le 2\sqrt{2}\log 2$ forces $F(T_7(u)) - L_7 \ge 4(3-2\sqrt{2})\log 2 = 0.47570102\ldots > 0$ on the explicit non-pairing-plane family $T_7(u) := u x^7 + \sum_{k=1}^7 x^{7-k}y^k \in E_7 \setminus \Pi_7$ ($u \in \Q$, outside $\mathcal{V}_2^{(7)}$ whenever $u \in 2\Z_{(2)}$, e.g. $u = 0$).

---

## Earlier Passes on `review/sym2-dichotomy` (preserved)
- **Pass 3 (`b20a526`):** Proposition 20 & Appendix A (higher-power modular congruence loci on $\Pi_m$, weighted line test, $m \ge 5$ modular gap on $\Pi_m$); clarified Theorem 16 as a non-constructive error bound.
- **Pass 2 (`c544be7`):** Theorem 16 quantitative finite-exception error bound (all flats) and Proposition 18 / Remark 19 symmetric-square modular-locus line and conic tests.
- **Pass 1 (`8101ed1`):** Fixed Proposition 12 and Theorem 14 strict cutoffs; proved Theorem 15 dichotomy and Proposition 17 curve interpolation.

---

## Build Check
Rebuilt `paper/addition-equivariant-atg.pdf` via `pdflatex` $\to$ `bibtex` $\to$ `pdflatex` $\to$ `pdflatex` (**24 pages**, **0 errors, 0 warnings, 0 undefined references/citations, 0 overfull/underfull `\hbox`/`\vbox`es**); all new/changed pages visually inspected.
