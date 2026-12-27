# Sym² Audit, Off-Edge Crofton Filter, and Star-plus-$K_4$ Obstructions for $xy$ and $H+J+D$

Standalone review note on branch `review/sym2-xy-network-obstruction` (branched from `main` at `d7711ad`), auditing Sections 1 and 3 of [`ideas/atg-algebraic-sublevels-and-wire-extraction.md`](../../ideas/atg-algebraic-sublevels-and-wire-extraction.md) and analyzing the off-edge asymptotic preparation route for $W_2 = \operatorname{Sym}^2 V$.

## Files

- [`sym2-xy-network-obstruction.tex`](sym2-xy-network-obstruction.tex) — Standalone compact A4 AMS-LaTeX note.
- [`sym2-xy-network-obstruction.pdf`](sym2-xy-network-obstruction.pdf) — Compiled PDF (references resolved, two-pass `pdflatex`).
- [`verify_sym2_xy_obstruction.py`](verify_sym2_xy_obstruction.py) — Reproducible Python checker verifying every algebraic, combinatorial, and numerical claim.

## Status Summary

> **Important scope reminder:** A single Crofton flat $F_{\mathrm{Crofton}}$ lower-bounds the **asymptotic preparation cost** of a tensor (across all preparations, exact or border, in any multi-node network); it does **not** lower-bound the value $F(T)$ of every flat $F$. The overall $\operatorname{Sym}^2$ addition interval $[4\log 3 - 2\sqrt{2}\log 4,\; (4-2\sqrt{2})\log 3]$ is **unchanged**.

### What is proved unconditionally

1. **Audit of `d7711ad` (§1 and §3):**
   - The Zariski-closed sublevel principle, Noetherian stabilization, and exact-minimum reduction (§1) are valid (recording minor technical caveats at $T = [D]$ and on the alphabet skeleton for Tychonoff compactness).
   - The sharp product-slice bound $R_{n,d}$ and two-copy diagonal-wire obstruction $ab \le 32$ (§3, including the $6 \times 6$ block-matrix elimination and $9 \times a$ Chern-class bound) are valid (recording a minor wording slip on the target wire's bilinear form).
2. **Exact Crofton filter on $\mathbb{P}(E_2) \setminus \ell_0$ (Proposition 2):**
   - Under the valid flat $F_{\mathrm{Crofton}}(T) = (\sqrt{2}-1)\sum_{i=1}^4 \log\operatorname{rk}_i(T) + (2-\sqrt{2})(\log\operatorname{rk}_{13|24}(T) + \log\operatorname{rk}_{14|23}(T))$, the **only** off-edge directions in $\mathbb{P}(E_2) \setminus \ell_0$ with preparation-cost floor below $2\sqrt{2}\log 4 = 3.921033\ldots$ are the two rank-drop lines $\ell_1 = \{b = -c\}$, $\ell_2 = \{a = -c\}$ (meeting at $[Q] = [xy]$ with $F_{\mathrm{Crofton}}(Q) = 3.444385\ldots$) and the single isolated point $[H+J+D] = [1:1:1]$ (ranks $(6,6)$, $F_{\mathrm{Crofton}} = 3.919417\ldots$).
3. **Unit-tensor + perimeter obstruction (Proposition 4):**
   - For every $n \ge 1$ and every exact or border restriction $T^{\otimes n} \trianglelefteq \langle q \rangle_{1234} \otimes \mathrm{Perim}_{\mathbf{r}}$ (arbitrary slack), $\frac{1}{n}\mathrm{cost} \ge \sqrt{2}\log(\operatorname{rk}_{13|24}(T)\operatorname{rk}_{14|23}(T))$, which equals $2\sqrt{2}\log 4$ at $Q = xy$ and $2\sqrt{2}\log 6 = 5.067861\ldots$ at $H + J + D$ (strictly exceeding $2\sqrt{2}\log 4$ everywhere off $\ell_0$ except $[Q]$).
4. **Sharp subspace-compression theorems (Theorems 5 and 6):**
   - For $Q = xy$: $\dim(W_{13}^{\otimes n} \cap (L_1 \otimes L_3)) \le \bigl(\frac{\dim L_1 \cdot \dim L_3}{4^n}\bigr)^\alpha$ with $\alpha = \frac{\log 2}{\log(3/2)}$, proved via base-$3$ torus degeneration, slice direct-sum induction, and one-variable convexity on $\Delta_2$.
   - For $H + J + D$: over $\mathbb{C}$, $H + J + D$ is locally isomorphic to the $S_4$-symmetric polarized tensor of $(x^2+y^2+z^2)^2$, whose $2|2$ flattening images are all $\operatorname{Sym}^2(\mathbb{C}^3)$, and $\dim\bigl((\operatorname{Sym}^2 \mathbb{C}^3)^{\otimes n} \cap (L_1 \otimes L_3)\bigr) \le (\dim(L_1 \cap L_3))^{\log_3 6}$.
5. **Shared-flag border-interpolation reduction (Theorem 10(1)–(2)):**
   - Any fixed polynomial degeneration of total degree $D$ and leading order $d$ of $T^{\otimes n}$ from $C(\varepsilon) \otimes \mathrm{Perim}_{\mathbf{r}}$ (or star plus $K_4$) over an infinite field $K \subseteq \mathbb{C}$ tensors $k$ times and interpolates at $m_k = k(D-d)+1$ nonzero nodes via one shared four-leg flag absorbed into the central tensor, adding central cost $4\log m_k = O(\log k)$ and **zero** perimeter wires. Hence any exact all-copy obstruction permitting arbitrary slack transfers with zero asymptotic overhead to fixed polynomial degenerations (and, by Curve Selection over $\mathbb{C}$ at each fixed $n$, to arbitrary growing sequences of border degenerations).

### What is proved conditionally (clean-cut realizations) — and where general transfer fails

- **Clean-cut star-plus-$K_4$ obstructions (Theorems 8 and 9):** Under the *clean-cut* hypothesis $(A_1 \otimes A_3)(U_{13}) = W_{13}(T)^{\otimes n}$ (and its three edge symmetries, Definition 7) — which holds automatically whenever the realization is **single-leg tight** ($q_i r_{e_1} r_{e_2} = 3^n$, covering the exact star-plus-perimeter cut-LP optima for both $Q$ and $H+J+D$) or **cut-tight** ($\operatorname{rk}_{13|24}(C) r_{14} r_{23} = \operatorname{rk}_{13|24}(T)^n$ and symmetrically on $14|23$, covering $(n,q,r) = (3,2,4)$ for $Q$):
  - $Q = xy$ satisfies $\sum_{i=1}^4 \log q_i + (\log_2 3)\sum_e \log r_e \ge 4n\log 3$, forcing per-copy cost $\ge 2\sqrt{2}\log 4$ (also covering uniform and symmetric non-uniform two-node Steiner H-trees plus perimeter).
  - $H + J + D$ satisfies $A + (1 + \frac{\log 3}{\log 6})B \ge 4n\log 3$ alongside $A + B \ge 2n\log 6$, forcing per-copy cost $\ge 4.131345\ldots > 2\sqrt{2}\log 4$ (margin $+0.210313$ nats).
- **Exact failure point without clean-cut (Proposition 11 & Theorem 10(3)):** When $A_2, A_4$ have nontrivial kernels, $(A_1 \otimes A_3)(U_{13})$ can strictly contain $W_{13}(T)^{\otimes n}$ (*off-image cancellation*). Explicit $n = 1$ routing restrictions $Q \le \mathrm{EPR}_1(13)\otimes\mathrm{EPR}_4(24)\otimes\mathrm{EPR}_3(14)\otimes\mathrm{EPR}_3(23)$ and $H+J+D \le \mathrm{EPR}_1(13)\otimes\mathrm{EPR}_6(24)\otimes\mathrm{EPR}_3(14)\otimes\mathrm{EPR}_3(23)$ violate the individual $(1,3)$-edge compression inequalities ($4 > 0.8414$ and $6 > 3$). For the same reason, shared-flag border interpolation breaks the clean-cut hypothesis whenever higher-order error terms $T_j$ leave $W_{13}(T)^{\otimes n}$; the clean-cut obstruction transfers to border degenerations **only** when the degeneration is image-preserving/clean-cut along the curve (Theorem 10(3)).

### What remains open

1. **Closing off-image cancellation in exact and border star-plus-$K_4$ preparations** (smallest integer slack-regime points below $2\sqrt{2}\log 4$: $(n, q, r) = (3, 4, 3)$ at cost $3.919956$ for $Q = xy$, and $(n, q, r) = (13, 8164, 14)$ at cost $3.919902$ for $H + J + D$).
2. **Catalysts, general multi-node planar networks**, and the remaining low-Crofton off-edge lines $(\ell_1 \cup \ell_2) \setminus \{[H], [J], [Q]\}$.
3. **True flat values $F(Q)$ and $F(H+J+D)$** for arbitrary flats $F$, and moving the $\operatorname{Sym}^2$ lower bound $c_0$.

## Reproducing the Checks

```bash
python verify_sym2_xy_obstruction.py
```

(Requires `numpy` and `scipy`; runs in ~2 seconds and prints `[PASS]` for all sections.)
