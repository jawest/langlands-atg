# Changelog — Revisions on `review/sym2-dichotomy`

**Base commit on `main`:** `5d7d90ff3a97f1251444168ca5d36a66d0b86016` (`main` untouched; README macro fixes on `main` preserved)  
**Review branch:** `review/sym2-dichotomy` (Pass 1 at `8101ed1`; Pass 2 updated here)  
**Status label:** Retained as *Working research note*.

---

## Pass 2 (following `8101ed1`): Quantitative Finite-Exception Reduction & Explicit Modular-Locus Tests

All corrections and proved results from Pass 1 (Proposition 12, Theorem 14 strict cutoffs, Theorem 15 dichotomy, and Proposition 17 curve interpolation) are preserved intact.

### 1. Proved Additions & Exact Scope

1. **Quantitative finite-exception reduction (Theorem 16 — scope: *all flats*, no modularity or attainment assumed):**
   - Put $B := \Delta - \alpha_\infty$ and $L(P,Q) := s(\overline{PQ}) - \max\{f(P), f(Q)\}$.
   - **Exact sublevel finiteness:** For any $\tau < \alpha_\infty$, the off-edge sublevel set $K_{\mathrm{off}}(\tau) := \{Q \notin \ell_0 : f(Q) \le L_2 + \tau\}$ is finite. On the edge line $\ell_0$, $K_{\mathrm{on}}(\tau_{\mathrm{on}}) := \{P \in \ell_0 : f(P) \le L_2 + \tau_{\mathrm{on}}\}$ is finite whenever $\tau_{\mathrm{on}} < \beta$ (explicitly $|K_{\mathrm{on}}(\tau_{\mathrm{on}})| \le n$ whenever $\frac{w}{n}\log(n+1) < \beta - \tau_{\mathrm{on}}$); by contrast, for $\tau \ge \beta$ the closed edge-line sublevel set is all of $\ell_0$, and the strict set $\{P \in \ell_0 : f(P) < L_2 + \tau\}$ is infinite for $\tau > \beta$ and need not be finite at $\tau = \beta$ unless $s(\ell_0)$ is attained cofinitely often. Thus the full-plane sublevel set $K(\tau)$ is finite whenever $\tau < \min\{\alpha_\infty, \beta\}$.
   - **Effective error bound below the edge-line supremum (Theorem 16(a)):** For every $\tau < \min\{\alpha_\infty, \beta\}$,
     $$\max\{\beta,\, B,\, M(K(\tau))\} \;\le\; C_2(F) \;\le\; \max\{\Delta - \tau,\, M(K(\tau))\},$$
     giving an effective error bound $0 \le C_2(F) - \max\{\beta, B, M(K(\tau))\} \le \alpha_\infty - \tau$.
   - **Effective error bound for any threshold $\tau < \alpha_\infty$, including $\tau \ge \beta$ (Theorem 16(b)):** For any $\tau < \alpha_\infty$ and edge-line margin $\eta \in (0, \beta]$, projecting each $Q = [a:b:c] \in K_{\mathrm{off}}(\tau)$ from $[D]$ onto $P_*(Q) := \overline{Q[D]} \cap \ell_0 = [a:b:0] \in \ell_0$ yields the finite set $\mathcal{F}(\tau, \eta) := K_{\mathrm{off}}(\tau) \cup K_{\mathrm{on}}(\beta - \eta) \cup \{P_*(Q) : Q \in K_{\mathrm{off}}(\tau)\}$, with $M_*(\tau) := \max(\{0\} \cup \{L(P_*(Q), Q) : Q \in K_{\mathrm{off}}(\tau)\})$, satisfying
     $$\max\{\beta,\, B,\, M(\mathcal{F}(\tau, \eta))\} \;\le\; C_2(F) \;\le\; \max\{\beta,\, \Delta - \tau,\, M(\mathcal{F}(\tau, \eta)),\, M_*(\tau) + \eta\},$$
     hence effective error $\le \max\{\alpha_\infty - \tau, \eta\}$ (in particular $\le \varepsilon$ for $\tau = \alpha_\infty - \varepsilon$, $\eta = \min\{\varepsilon, \beta\}$).
   - **Finite-set attainment of optimal directions (Theorem 16(c)):** Whenever $C_2(F) > \max\{\beta, B\}$, choosing $\tau \in (\Delta - C_2(F), \alpha_\infty)$ (and $\eta \in (0, \min\{\beta, C_2(F) - M_*(\tau)\})$ when $M_*(\tau) < C_2(F)$) yields a finite set $\mathcal{F} \subset \PP(E_2)$ containing distinct projective directions $P, Q \in \mathcal{F}$ with
     $$s(\overline{PQ}) - \max\{f(P), f(Q)\} \;=\; C_2(F).$$
     Explicitly distinguished from an actual maximizing sum $A + B$, which is not claimed unless $s(\overline{PQ})$ is attained on $\overline{PQ}$. Also directly recovers the forward implication of Theorem 15(b).

2. **Explicit modular-flat line and conic tests on the $2$-adic maximum locus (Proposition 18 & Remark 19 — scope: *modular flats ONLY*, not claimed for arbitrary flats):**
   - On $\mathcal{U}_2 := \{[a:b:c] \in \PP(E_2) : v_2(a), v_2(b) > v_2(c)\}$ (in the chart $c = 1$, $a, b \in 2\Z_{(2)} = \Q \cap 2\Z_2$), every modular flat satisfies $f \equiv M_2 = 4\log 3$ by Eto's Theorem 7.11.
   - **Exact line test (Proposition 18(a)):** A rational line $\ell = \{ua + vb + wc = 0\}$ meets $\mathcal{U}_2$ if and only if $v_2(w) \ge 1 + \min\{v_2(u), v_2(v)\}$ (with $v_2(0) = +\infty$, handling $\ell_0$ and $[D] \in \ell$ explicitly). Whenever this holds, $s(\ell) = M_2$, attained on $\ell \cap \mathcal{U}_2$.
   - **Off-edge points joined to $[H]$ or $[J]$ (Proposition 18(b)):** For $P = [a:b:c] \notin \ell_0$, $\overline{[H]P}$ meets $\mathcal{U}_2$ iff $v_2(b) > v_2(c)$ (at $[0:b:c]$), and $\overline{[J]P}$ meets $\mathcal{U}_2$ iff $v_2(a) > v_2(c)$ (at $[a:0:c]$). Thus any off-edge point with $v_2(b) > v_2(c)$ or $v_2(a) > v_2(c)$ forces $C_2(F) \ge M_2 - f(P)$; in particular, any off-edge exact minimizer in this region immediately gives saturation $C_2(F) = \Delta$ (attained by the explicit sum $T(a,b,c) - aH$ or $T(a,b,c) - bJ$).
   - **Smooth rational conics meeting $\mathcal{U}_2(\Q_2)$ (Proposition 18(c)):** Let $C_0 \subset \PP(E_2)$ be an irreducible plane conic over $\Q$ with a smooth $\Q$-point (automatic whenever $|C_0(\Q)| \ge 2$, in particular whenever $C_0(\Q)$ is infinite; the singular conic $(a-c)^2 + 7(b-c)^2 = 0$ shows why smoothness is needed). If $C_0(\Q_2) \cap \mathcal{U}_2(\Q_2) \ne \emptyset$, stereographic rational parametrization $\PP^1 \xrightarrow{\sim} C_0$ over $\Q$ and $2$-adic density of $\Q$ in $\Q_2$ force $C_0(\Q) \cap \mathcal{U}_2$ to be infinite, hence $\sup_{C_0(\Q)} f = M_2$ and (by Proposition 17(a)) only finitely many points of $C_0(\Q)$ lie below $M_2 - \varepsilon$ for any $\varepsilon > 0$. In particular, no such conic can be an $\alpha_\infty = 0$ curve.
   - **Check on limits (Remark 19):** Retained the smooth conic $C_{\mathrm{ex}} = \{b^2 + 2c^2 = 3a^2\}$ (through $[1:1:1]$, infinite $\Q$-points, avoiding $\{a=0\}$, $\{b=0\}$, $\{c=0\}$, and $\mathcal{U}_2(\Q_2)$). Thus Proposition 18(c) does *not* rule out all smooth rational conics (nor irreducible curves of degrees $3 \le d_0 \le 9$) even for modular flats, Proposition 18(b) leaves open off-edge exact minimizers with $v_2(a), v_2(b) \le v_2(c)$, and none of Proposition 18 extends to arbitrary flats.

### 2. Remaining Obstructions
- **All flats:** Refuting $C_2(F) = \Delta$ remains equivalent to ruling out (1) an irreducible nonlinear curve $C_0$ of degree $2 \le d_0 \le 9$ with infinite $C_0(\Q)$ on which $f \equiv L_2$, (2) $s(\ell_0) = M_2$ ($\beta = \Delta$), and (3) two distinct exact minimizers (not both in $\{[H], [J]\}$) spanning a line $\ell \notin \{\ell_0, \ell_1, \ell_2\}$ with $s(\ell) = M_2$. Theorem 16 additionally controls any $C_2(F)$ strictly above $\max\{\beta, \Delta - \alpha_\infty\}$ via a finite exception set.
- **Modular flats:** Still open: smooth conics avoiding $\mathcal{U}_2(\Q_2)$ (such as $b^2 + 2c^2 = 3a^2$), irreducible curves of degrees $3 \le d_0 \le 9$, the edge line $\ell_0$ (where Proposition 11 blocks direct mod-$p$ congruence to $X_N$), and off-edge exact minimizers $[a:b:c]$ with $v_2(a), v_2(b) \le v_2(c)$ (such as $[1:1:1]$ or $[Q]$).

---

## Pass 1 (at `8101ed1`, preserved)
- Fixed Proposition 12 ($\beta < \Delta$ and $\alpha > 0 \Rightarrow C_2(F) < \Delta$, noting (21) alone does not decide $\alpha = 0$, $\beta < \Delta$).
- Fixed Theorem 14(a)–(b) to use **strictly below** the cutoffs $M_2 - \frac{w}{4}\log 5$ and $M_2 - \frac{w}{9}\log 55$.
- Proved Theorem 15 (cofinite-infimum dichotomy at $\alpha = 0$) and Proposition 17 (irreducible-curve interpolation and elimination of all linear components).
- Preserved geometric Satake strictly as motivation in Section 7.

---

## Build Check
Rebuilt `paper/addition-equivariant-atg.pdf` via `pdflatex` $\to$ `bibtex` $\to$ `pdflatex` $\to$ `pdflatex` (**17 pages**, **0 errors, 0 warnings, 0 undefined references/citations, 0 overfull/underfull `\hbox`/`\vbox`es**); all pages visually inspected.
