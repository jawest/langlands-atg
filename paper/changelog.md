# Changelog — Revisions on `review/sym2-dichotomy`

**Base commit on `main`:** `5d7d90ff3a97f1251444168ca5d36a66d0b86016` (`main` untouched at `89003be`; README macro fixes on `main` preserved)  
**Review branch:** `review/sym2-dichotomy` (Pass 1: `8101ed1`; Pass 2: `c544be7`; Pass 3: updated here)  
**Status label:** Retained as *Working research note*.

---

## Pass 3 (following `c544be7`): Higher-Power Modular Congruence Loci on the Pairing Span $\Pi_m$

All results from `c544be7` (Proposition 12, Theorem 14 strict cutoffs, Theorem 15 dichotomy, Theorem 16 quantitative error bound, Proposition 17 curve theorem, and Proposition 18 / Remark 19 symmetric-square modular-locus tests) are preserved intact.

### 1. Clarification on Theorem 16
- Explicitly stated right after Theorem 16 that (26)–(27) is a non-constructive effective **error bound**, not an algorithm (since neither the exceptional set $\mathcal{F}(\tau,\eta)$ nor the line suprema $s(\overline{PQ})$ are computed explicitly for an arbitrary flat).

### 2. Proved Additions (Proposition 20 in §6, full lattice calculations in Appendix A)
**Scope:** *Modular flats ONLY* (deduced from Eto, Theorem 7.11, exact mod-$2$ congruence to $X_d$); explicitly distinguished as **sufficient congruence certificates**, not characterizations of all maximum-cost maps, and not claimed for arbitrary flats.

Let $m\ge 2$, $d=m+1$, $\Pi_m := \Span_\Q\{H_m, J_m, D_m\} \subset E_m$ ($H_m=x^m$, $J_m=y^m$, $D_m=(x-y)^m$; $\dim\Pi_m=3$), $h_m := \max_{0\le i\le m} v_2\binom{m}{i}$, and $\mathcal{U}_{r,s}^{(m)} := \{[a:b:c]\in\PP(\Pi_m) : v_2(a)\ge v_2(c)+r,\ v_2(b)\ge v_2(c)+s\}$, with $\mathcal{U}_2^{(m)} := \mathcal{U}_{1,1}^{(m)}$.

1. **Exact unrescaled inverse-pair-matrix frames (Proposition 20(a), Appendix A.2):**
   - In the polynomial monomial basis where $[u,v]^m$ has antidiagonal matrix $B_{i,m-i}=(-1)^i\binom{m}{i}$ ($B^{\mathsf T}=(-1)^m B$), applying $(I,(B^{-1})^{\mathsf T},I,(B^{-1})^{\mathsf T})$ on legs $(2,4)$ yields $\widetilde{D}_m = X_d$ (no sign even for odd $m$), $\widetilde{J}_m = (-1)^m \delta_{i,l}\delta_{j,k}$ (integral with sign $(-1)^m$, zero denominators), and $\widetilde{H}_m = B \otimes (-1)^m B^{-1}$ (one inverse cancels on the doubled edge $(2,4)$, leaving exact entries $(-1)^{i+j}\binom{m}{i}/\binom{m}{j}$ of minimum $2$-adic valuation $-h_m$).
   - Proved **exact sufficiency and necessity** in this frame: for $c=1$, $a\widetilde{H}_m+b\widetilde{J}_m+\widetilde{D}_m\equiv X_d\pmod{2\Z_{(2)}}$ **iff** $v_2(a)\ge 1+h_m$ and $v_2(b)\ge 1$ (and symmetrically $v_2(a)\ge 1$, $v_2(b)\ge 1+h_m$ for the swapped endpoint choice $(2,3)$, where $\widehat{H}_m = \delta_{i,k}\delta_{j,l}$ has no sign).
   - Worked checks: $m=2$ ($h_2=1$, giving $\mathcal{U}_{2,1}^{(2)}\cup\mathcal{U}_{1,2}^{(2)}\subsetneq\mathcal{U}_2^{(2)}$, without overwriting Proposition 18); $m=3$ and all-odd binomials $m=2^j-1$ ($h_{2^j-1}=0$, already certifying $\mathcal{U}_2^{(m)}$ with sign $-\delta_{i,l}\delta_{j,k}$ on $\widetilde{J}_m$); $m=4$ ($h_4=2$, exact denominator $4$ at $(0,1,4,3)$ and $(0,3,4,1)$, giving $\mathcal{U}_{3,1}^{(4)}\cup\mathcal{U}_{1,3}^{(4)}$).
2. **Balanced and orthogonal upgrade to $\mathcal{U}_2^{(m)}$ for all $m\ge2$ (Proposition 20(b), Appendix A.3):**
   - Eliminated the $h_m$ denominator penalty for every $m\ge2$: pure diagonal $2$-adic balancing $S=\operatorname{diag}(s_i)$ when $m$ is odd or $m=2k$ has $v_2\binom{2k}{k}$ even, and the orthogonal frame $P$ generalizing $m=2$ ($PBP^{\mathsf T}=2\operatorname{diag}(\omega_i)$ with $\omega_i\in\Z_{(2)}^\times$) when $m=2k$ has $v_2\binom{2k}{k}$ odd (e.g., $m=2,4,8$, certifying $[2:2:1]\in\PP(\Pi_4)$).
   - Recovers Proposition 18 identically at $m=2$.
3. **Weighted rational-line intersection test (Proposition 20(c), Appendix A.4):**
   - For any weights $r,s\ge1$, a rational line $\ell=\{ua+vb+wc=0\}\subset\PP(\Pi_m)$ meets $\mathcal{U}_{r,s}^{(m)}$ **iff** $v_2(w)\ge\min\{v_2(u)+r,\,v_2(v)+s\}$ (with $\ell_0$ failing and $[D_m]\in\ell$ passing explicitly).
   - Across the unrescaled union $\mathcal{U}_{1+h_m,1}^{(m)}\cup\mathcal{U}_{1,1+h_m}^{(m)}$—and a fortiori across $\mathcal{U}_2^{(m)}$—the disjunction collapses independently of $h_m$ to $v_2(w)\ge 1+\min\{v_2(u),v_2(v)\}$, certifying $s(\ell)=M_m$ (attained on $\ell$).
4. **Off-edge addition loss and modular lower gap for $m\ge5$ (Proposition 20(d), Appendix A.4):**
   - Every off-edge point $P=[a:b:c]\in\PP(\Pi_m)\setminus\ell_0$ with $v_2(b)>v_2(c)$ or $v_2(a)>v_2(c)$ satisfies $C_m(F)\ge C(\Pi_m,F)\ge M_m-f(P)$ (via $[0:b:c]$ or $[a:0:c]$).
   - For $2\le m\le 4$, any exact minimizer in this region saturates $C_m(F)=\Delta_m$ (attained in $\Pi_m$).
   - For $m\ge5$ (where $\Delta_m>w\log 2$), the universal sum-axiom bound $C_m(F)\le w\log 2$ forces the strictly positive modular lower gap $f(P)-L_m \ge (4-2\sqrt{2})\log(m+1)-2\sqrt{2}\log 2 > 0$ throughout $\{v_2(a)>v_2(c)\}\cup\{v_2(b)>v_2(c)\}$.

### 3. Explicit Scope Limits
- **Sufficient certificate only:** mod-$2$ congruence to $X_d$ does not characterize all maximum-cost maps.
- **Pairing span vs full space:** for $m\ge3$, $\Pi_m$ has codimension $m-2$ in $E_m$; Proposition 20 does not control the extra $m-2$ mixed basis directions or settle Conjectures B or C even for modular flats.
- **Uncovered loci & non-modular flats:** $\ell_0$ and off-edge points with $v_2(a),v_2(b)\le v_2(c)$ remain outside the certificate, and none of Proposition 20 extends to arbitrary flats.

---

## Earlier Passes on `review/sym2-dichotomy` (preserved)
- **Pass 2 (`c544be7`):** Theorem 16 quantitative finite-exception error bound (all flats) and Proposition 18 / Remark 19 symmetric-square modular-locus line and conic tests (modular flats only, preserving $b^2+2c^2=3a^2$).
- **Pass 1 (`8101ed1`):** Fixed Proposition 12 and Theorem 14 strict cutoffs; proved Theorem 15 cofinite-infimum dichotomy and Proposition 17 irreducible-curve interpolation (eliminating all linear components).

---

## Build Check
Rebuilt `paper/addition-equivariant-atg.pdf` via `pdflatex` $\to$ `bibtex` $\to$ `pdflatex` $\to$ `pdflatex` (**21 pages**, **0 errors, 0 warnings, 0 undefined references/citations, 0 overfull/underfull `\hbox`/`\vbox`es**); all new/changed pages visually inspected.
