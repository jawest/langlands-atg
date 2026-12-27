# Changelog — Revision of `paper/` from `5d7d90f`

**Base commit:** `5d7d90ff3a97f1251444168ca5d36a66d0b86016` (`main`)  
**Review branch:** `review/sym2-dichotomy`  
**Status label:** Retained as *Working research note*.

---

## 1. Corrected Statements

1. **Proposition 12 ($\alpha$–$\beta$ bounds):** Replaced the over-stated equivalence ("$C_2(F)<\Delta$ if and only if ...") with the sufficient condition implied by equation (21):
   $$\beta < \Delta \text{ and } \alpha > 0 \;\Longrightarrow\; C_2(F) < \Delta.$$
   Added an explicit note that (21) alone leaves the boundary case $\alpha=0$, $\beta<\Delta$ undecided (yielding only $\Delta-\beta \le C_2(F) \le \Delta$). Updated the corresponding wording in Section 6 and `paper/audit.md`.
2. **Theorem 14(a) and (b) (strict inequality at interpolation cutoffs):**
   - In Theorem 14(a) (and `paper/audit.md`), replaced "$f(P) \le M_2-\frac{w}{4}\log 5$" with **strictly below** the cutoff $M_2-\frac{w}{4}\log 5 = 3.256405\ldots = L_2+0.149060\ldots$, because the $n=4$ Lagrange interpolation argument does not exclude equality. Made the finite-maximum step $\delta := M_2 - \max_{0\le j\le 4} f(P_j) > \frac{w}{4}\log 5$ explicit in the proof.
   - Tightened Theorem 14(b) cleanly to the strict sublevel set $\{P\in\PP(E_2): f(P) < M_2-\frac{w}{9}\log 55\}$ (where $M_2-\frac{w}{9}\log 55 = L_2+0.027721\ldots$) with the corresponding finite-maximum strict-inequality proof.
3. **Geometric Satake scope (Section 7):** Preserved geometric Satake strictly as motivation, keeping explicit that the equivalence neither supplies the square placement metric nor proves compatibility with Hecke convolution.

---

## 2. Proved Additions

1. **Cofinite-infimum dichotomy at $\alpha=0$ (Theorem 15):**
   - Defined $\alpha_\infty := \sup_{K\subset\PP(E_2)\setminus\ell_0\text{ finite}}\inf_{P\in(\PP(E_2)\setminus\ell_0)\setminus K}(f(P)-L_2) \in [0,\Delta]$.
   - Proved $C_2(F)\ge \Delta - \alpha_\infty$ for every flat~$F$ (in particular, **$\alpha_\infty = 0 \implies C_2(F) = \Delta$**): infinitely many $(\alpha_\infty+\varepsilon)$-cheap off-edge points force an infinite pencil of lines through $[H]$ or $[J]$; every point on each line is capped by $L_2+\alpha_\infty+\varepsilon+C_2(F)$; sampling $n+1$ points on $n+1$ distinct lines spans $\Sym^n(\Q^3)$ by unique factorization in $\Q[a,b,c]$, and sending $n\to\infty$ before $\varepsilon\downarrow 0$ yields $C_2(F)\ge\Delta-\alpha_\infty$.
   - Proved that when **$\alpha_\infty > 0$**, the entire plane sublevel set $\{P\in\PP(E_2):f(P)<L_2+\delta_0\}$ (including $\ell_0$, via Proposition 10 and Theorem 14(a)) is finite for some $\delta_0>0$, and **$C_2(F)=\Delta$ if and only if two distinct exact minimizers $P\ne Q\in\PP(E_2)$ ($f(P)=f(Q)=L_2$) span a rational line $\ell=\overline{PQ}$ with $s(\ell)=M_2$**. Both directions are proved directly without assuming attainment of any supremum or continuity of $f$, including why proportional summands contribute loss $0<\Delta$.
2. **Irreducible-curve interpolation and elimination of linear components (Proposition 16):**
   - Proved that for any irreducible plane curve $C_0\subset\PP(E_2)$ of degree $d_0\ge 1$ over $\Q$ and any infinite $S\subset C_0(\Q)$, every flat satisfies $\sup_{P\in C_0(\Q)} f(P)\le \sup_{P\in S} f(P)$ (via Gauss's lemma, the resultant in $\Q[a,b][c]$, and $\dim W_n(C_0)\le d_0 n+1$).
   - Proved that **every** rational line $\ell\subset\PP(E_2)$ satisfies $s(\ell)\ge L_2+\frac{6-2\sqrt{3}}{9}(2-\sqrt{2})\log 2 = L_2+0.114407\ldots$, eliminating all linear components ($d_0=1$) from the $\alpha_\infty=0$ branch.
   - Deduced that $\alpha_\infty=0$ forces an irreducible *nonlinear* curve $C_0$ of degree $2\le d_0\le 9$ over $\Q$ with infinite $C_0(\Q)$ on which $f\equiv L_2$ identically (avoiding $[D]$, $\{a=0\}\setminus\{[J]\}$, $\{b=0\}\setminus\{[H]\}$, and $[U_3]$).
   - In the $\alpha_\infty>0$ branch, showed that no pair on $\ell_1$ or $\ell_2$ can achieve $s=M_2$ (so $[Q]=\ell_1\cap\ell_2$ paired with $[H]$ or $[J]$ cannot suffice without a fourth exact minimizer), and no line through $[H]$ or $[J]$ and a third exact minimizer can contain $[D]$.
   - Exhibited the smooth rational conic $b^2+2c^2=3a^2$ (containing $[1:1:1]$) avoiding $\{a=0\}$, $\{b=0\}$, $\{c=0\}$, and even the modular $2$-adic locus $\{v_2(a),v_2(b)>v_2(c)\}$, proving that the currently known coordinate-line and modular obstructions do not algebraically rule out nonlinear curves in the $\alpha_\infty=0$ branch.

---

## 3. Remaining Open Questions

1. **Exact value of $C_2(F)$ (Conjecture A):** Still open in $[4\log 3 - 2\sqrt{2}\log 4,\; (4-2\sqrt{2})\log 3]$. By Theorem 15 and Proposition 16, refuting $C_2(F)=\Delta$ for a flat~$F$ is now equivalent to ruling out three specific possibilities:
   - an irreducible nonlinear curve $C_0\subset\PP(E_2)$ of degree $2\le d_0\le 9$ with infinite $C_0(\Q)$ on which $f\equiv L_2$ identically ($\alpha_\infty=0$);
   - $s(\ell_0)=M_2$ on the edge line ($\beta=\Delta$);
   - two distinct exact minimizers (not both in $\{[H],[J]\}$) spanning a line $\ell\notin\{\ell_0,\ell_1,\ell_2\}$ with $s(\ell)=M_2$.
2. **Edge-line upper bound:** Whether any flat satisfies $\sup_{\lambda\in\Q^\times} F(I+\lambda s)<4\log 3$ on $\Sym^2 V$ (e.g., via an auxiliary-site or multi-copy upper bound on $W_3=H+J$ or $U_3=H-J$).
3. **Off-edge lower bounds outside the coordinate lines:** Whether $F(P)>L_2$ holds for isolated off-edge points such as $[Q]$ (currently $3.10734\le F(Q)\le 3.92103$) or on nonlinear curves such as $b^2+2c^2=3a^2$.
4. **Higher symmetric powers and Satake compatibility:** Conjectures B and C, and whether an intrinsic cost functional compatible with Hecke convolution exists beyond fixed planar placements.

---

## Build Check

Rebuilt `paper/addition-equivariant-atg.pdf` via `pdflatex` $\to$ `bibtex` $\to$ `pdflatex` $\to$ `pdflatex` (14 pages, **0 errors, 0 warnings, 0 overfull/underfull `\hbox`es**); all 14 pages visually inspected.
