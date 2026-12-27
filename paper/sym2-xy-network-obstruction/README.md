# Sym² Audit, Off-Edge Crofton Filter, and Star-plus-$K_4$ Obstructions for $xy$ and $H+J+D$

Standalone review note on branch `review/sym2-xy-network-obstruction` (branched from `main` at `d7711ad`), auditing Sections 1 and 3 of [`ideas/atg-algebraic-sublevels-and-wire-extraction.md`](../../ideas/atg-algebraic-sublevels-and-wire-extraction.md) and analyzing the off-edge asymptotic preparation route for $W_2 = \mathrm{Sym}^2 V$.

## Files

- [`sym2-xy-network-obstruction.tex`](sym2-xy-network-obstruction.tex) — Standalone compact A4 AMS-LaTeX note.
- [`sym2-xy-network-obstruction.pdf`](sym2-xy-network-obstruction.pdf) — Compiled PDF (references resolved, two-pass `pdflatex`).
- [`verify_sym2_xy_obstruction.py`](verify_sym2_xy_obstruction.py) — Reproducible Python verification script separating exact rational/combinatorial certificates from numerical sanity checks.

## Status Summary

> **Important scope reminder:** A single Crofton flat $F_{\mathrm{Crofton}}$ lower-bounds the **asymptotic preparation cost** of a tensor (across all preparations, exact or border, in any multi-node network); it does **not** lower-bound the value $F(T)$ of every flat $F$. The overall $\mathrm{Sym}^2$ addition interval $[4\log 3 - 2\sqrt{2}\log 4,\; (4-2\sqrt{2})\log 3]$ is **unchanged**.

### What is proved unconditionally

1. **Audit of `d7711ad` (§1 and §3):**
   - The Zariski-closed sublevel principle, Noetherian stabilization, and exact-minimum reduction (§1) are valid (recording minor technical caveats at $T = [D]$ and on the alphabet skeleton for Tychonoff compactness).
   - The sharp product-slice bound $R_{n,d}$ and two-copy diagonal-wire obstruction $ab \le 32$ (§3, including the $6 \times 6$ block-matrix elimination and $9 \times a$ Chern-class bound) are valid (recording a minor wording slip on the target wire's bilinear form).
2. **Exact Crofton filter on $\mathbb{P}(E_2) \setminus \ell_0$ (Proposition 2):**
   - Under the valid flat $F_{\mathrm{Crofton}}(T) = (\sqrt{2}-1)\sum_{i=1}^4 \log\mathrm{rk}_i(T) + (2-\sqrt{2})(\log\mathrm{rk}_{13|24}(T) + \log\mathrm{rk}_{14|23}(T))$, the **only** off-edge directions in $\mathbb{P}(E_2) \setminus \ell_0$ with preparation-cost floor below $2\sqrt{2}\log 4 = 3.921033\ldots$ are the two rank-drop lines $\ell_1 = \{b = -c\}$, $\ell_2 = \{a = -c\}$ (meeting at $[Q] = [xy]$ with $F_{\mathrm{Crofton}}(Q) = 3.444385\ldots$) and the single isolated point $[H+J+D] = [1:1:1]$ (ranks $(6,6)$, $F_{\mathrm{Crofton}} = 3.919417\ldots$).
3. **Unit-tensor + perimeter obstruction (Proposition 4):**
   - For every $n \ge 1$ and every exact or border restriction $T^{\otimes n} \trianglelefteq \langle q \rangle_{1234} \otimes \mathrm{Perim}_{\mathbf{r}}$ (arbitrary slack), $\frac{1}{n}\mathrm{cost} \ge \sqrt{2}\log(\mathrm{rk}_{13|24}(T)\mathrm{rk}_{14|23}(T))$, which equals $2\sqrt{2}\log 4$ at $Q = xy$ and $2\sqrt{2}\log 6 = 5.067861\ldots$ at $H + J + D$ (strictly exceeding $2\sqrt{2}\log 4$ everywhere off $\ell_0$ except $[Q]$).
4. **Sharp subspace-compression theorems (Theorems 5, 6, and 12):**
   - For $Q = xy$: $\dim(W_{13}^{\otimes n} \cap (L_1 \otimes L_3)) \le \bigl(\frac{\dim L_1 \cdot \dim L_3}{4^n}\bigr)^\alpha$ with $\alpha = \frac{\log 2}{\log(3/2)}$, proved via base-$3$ torus degeneration, slice direct-sum induction, and one-variable convexity on $\Delta_2$.
   - For $H + J + D$: over $\mathbb{C}$, $H + J + D$ is locally isomorphic to the $S_4$-symmetric polarized tensor of $(x^2+y^2+z^2)^2$, whose $2|2$ flattening images are all $\mathrm{Sym}^2(\mathbb{C}^3)$, and $\dim\bigl((\mathrm{Sym}^2 \mathbb{C}^3)^{\otimes n} \cap (L_1 \otimes L_3)\bigr) \le (\dim(L_1 \cap L_3))^{\log_3 6}$.
   - For one-edge pure-slice covectors $Z_4(L_1) = \{\xi \in (\mathbb{C}^{3^n})^* : M(\xi) \in L_1 \;\forall M \in W_{14}^{\otimes n}\}$ of $Q = xy$: $\dim Z_4(L_1) \le (\dim L_1 / 2^n)^\kappa$ with $\kappa = \frac{\log 3}{\log(3/2)}$, proved via base-$3$ torus degeneration to the exact interval-box count $I(0)=\{0,1\}, I(2)=\{1,2\}, I(1)=\{0,1,2\}$.
5. **Unconditional quantitative slack inequalities and complete $n = 3$ symmetric exclusion for $Q = xy$ (Corollary 13, Proposition 14, Theorems 15 and 16):**
   - For **every** exact star-plus-perimeter restriction $Q^{\otimes n} = (A_1 \otimes A_2 \otimes A_3 \otimes A_4)(C \otimes \mathrm{Perim}_{\mathbf{r}})$ over $\mathbb{C}$ (arbitrary maps $A_i$, arbitrary $C$, **no** clean-cut or symmetry assumptions), the one-edge slack inequality
     $$3^n - q_4 r_{24}(r_{14} - 1) \;\le\; \left(\frac{q_1 r_{13}}{2^n}\right)^{\log 3 / \log(3/2)}$$
     holds on all eight directed edges (Corollary 13), and across $13|24$ the opposite kernels $K_2, K_4$ obey $4^n \le r_{23}(3^n q_3 r_{13}/4^n)^\alpha + \dim\Psi(E_2 \otimes K_4^\perp)$ (Proposition 14).
   - At $n = 3$, Corollary 13 strictly eliminates three of the four symmetric cut-feasible candidates below $2\sqrt{2}\log 4$: $(q, r) = (7, 2)$, $(3, 3)$, and $(2, 4)$. At the fourth candidate $(n, q, r) = (3, 4, 3)$ (maps $\mathbb{C}^{36} \to \mathbb{C}^{27}$, cost $3.919956$), Corollary 13 hits exact boundary equality $3 = 3$ for every $\alpha \in \mathbb{P}^2$. Exact rigidity (Theorem 15, proved algebraically via copy-1 slice filtration and $\mathrm{SL}_2$-shears) forces a regular morphism $\mathbb{P}^2 \to \mathcal{X}_1 \sqcup \mathcal{X}_2 \sqcup \mathcal{X}_3 \subset \mathrm{Gr}(12, 27)$ with each $\mathcal{X}_j \cong \mathbb{P}^1 \times \mathbb{P}^1$, which must be constant, contradicting $\mathrm{rk}(A_1) = 27$ (Theorem 16).
   - Hence **no exact symmetric star-plus-perimeter realization of $Q^{\otimes 3}$ over $\mathbb{C}$ costs less than $2\sqrt{2}\log 4$**. Corollary 13 also eliminates $(4, 9, 3)$, $(4, 10, 3)$, and $(4, 6, 4)$ at $n = 4$. (Because Corollary 13 is nontrivial only when $k_4 < q_4 r_{24}$, it does **not** transfer via shared-flag border interpolation, so the border question is kept separate.)
6. **Shared-flag border-interpolation reduction (Theorem 10(1)–(2)):**
   - Any fixed polynomial degeneration of total degree $D$ and leading order $d$ of $T^{\otimes n}$ from $C(\varepsilon) \otimes \mathrm{Perim}_{\mathbf{r}}$ (or star plus $K_4$) over an infinite field $K \subseteq \mathbb{C}$ tensors $k$ times and interpolates at $m_k = k(D-d)+1$ nonzero nodes via one shared four-leg flag absorbed into the central tensor, adding central cost $4\log m_k = O(\log k)$ and **zero** perimeter wires.

### What is proved conditionally (clean-cut realizations) — and where general transfer fails

- **Clean-cut star-plus-$K_4$ and Steiner H-tree obstructions (Theorems 8 and 9):** Under the *clean-cut* hypothesis $(A_1 \otimes A_3)(U_{13}) = W_{13}(T)^{\otimes n}$ (and its three edge symmetries, Definition 7) — automatic for single-leg-tight or cut-tight realizations:
  - $Q = xy$ satisfies $\sum_{i=1}^4 \log q_i + (\log_2 3)\sum_e \log r_e \ge 4n\log 3$, forcing per-copy cost $\ge 2\sqrt{2}\log 4$. The same bound holds for uniform and symmetric non-uniform two-node Steiner H-trees plus perimeter, now proved **analytically** for all $s \in [0, 1/2]$ via $(\log_2 3)^2 > 2$.
  - $H + J + D$ satisfies $A + (1 + \frac{\log 3}{\log 6})B \ge 4n\log 3$ alongside $A + B \ge 2n\log 6$, forcing per-copy cost $\ge 4.131345\ldots > 2\sqrt{2}\log 4$ (margin $+0.210313$ nats).
- **Exact failure point without clean-cut (Proposition 11 & Theorem 10(3)):** Explicit $n = 1$ rational routing restrictions $Q \le \mathrm{EPR}_1(13)\otimes\mathrm{EPR}_4(24)\otimes\mathrm{EPR}_3(14)\otimes\mathrm{EPR}_3(23)$ and $H+J+D \le \mathrm{EPR}_1(13)\otimes\mathrm{EPR}_6(24)\otimes\mathrm{EPR}_3(14)\otimes\mathrm{EPR}_3(23)$ violate the individual $(1,3)$-edge compression inequalities ($4 > 0.8414$ and $6 > 3$). Shared-flag border interpolation likewise breaks the clean-cut hypothesis whenever error terms $T_j$ leave $W_{13}(T)^{\otimes n}$; Theorems 8–9 transfer to border degenerations only when the degeneration is image-preserving clean-cut along the curve.

### What remains open

1. **Closing general off-image cancellation ($k_i \ge q_i r$) for exact and border star-plus-$K_4$ preparations:** With all of $n = 3$ ruled out symmetrically for $Q$ (and $(4, 9, 3), (4, 10, 3), (4, 6, 4)$ excluded by Corollary 13 and cut-tight $(4, 2, 8)$ excluded by Theorem 8), the remaining $n = 4$ **symmetric cut-feasible candidates** below $2\sqrt{2}\log 4$ (not constructions and not a classification of unequal capacities) are $(4, 7, 4), (4, 4, 5), (4, 5, 5), (4, 3, 6), (4, 4, 6), (4, 3, 7), (4, 2, 9)$ for $Q = xy$, and the smallest for $H + J + D$ is $(13, 8164, 14)$.
2. **Catalysts, general multi-node planar networks**, border degenerations of $(3, 4, 3)$, and the remaining low-Crofton off-edge lines $(\ell_1 \cup \ell_2) \setminus \{[H], [J], [Q]\}$.
3. **True flat values $F(Q)$ and $F(H+J+D)$** for arbitrary flats $F$, and moving the $\mathrm{Sym}^2$ lower bound $c_0$.

## What the Checker Tests

```bash
python verify_sym2_xy_obstruction.py
```

The script explicitly tags every line as `[EXACT]` or `[NUMERIC]`:
- **`[EXACT]` certificates (exact `fractions.Fraction` Gaussian elimination or exhaustive finite enumeration, zero floating point):**
  - $6 \times 6$ block matrix $M(e_{11}^*, b')$ and $9 \times a$ polarized cofactor ranks $(4, 6, 9)$ and $C(I_3, B)$ invertibility over $\mathbb{Q}$;
  - Exact rational flattening ranks across all nine representative off-edge strata of $\mathbb{P}(E_2) \setminus \ell_0$;
  - Exact rational local isomorphism $Q \cong \widetilde{Q}$, exhaustive $n = 1$ check of Theorem 5 over $\mathbb{Q}$, exhaustive $n = 1$ and all $511$ subsets at $n = 2$ for Theorem 6 and Theorem 12;
  - Exact rational rank-$4$ and rank-$6$ factorizations for the two $n = 1$ routing counterexamples of Proposition 11 (residual `0` over $\mathbb{Q}$);
  - Exact rational shared-flag Lagrange interpolation over $\mathbb{Q}$ on all $6561$ entries at $k = 2, d = 1, D = 3$ (residual `0` over $\mathbb{Q}$) and exact rational rank $> 4$ showing clean-cut failure;
  - Exact rational $\mathrm{SL}_2$-shear $(G_1(\lambda), G_4(\lambda))$ and Weyl-swap $(R, R)$ preservation of $W_{14}$ and the conic vector $(1, \lambda, \lambda^2)$;
  - Complete integer enumeration of symmetric cut-feasible candidates below $2\sqrt{2}\log 4$ at $n = 3$ and $n = 4$ for $Q$ and first symmetric candidate at $n = 13$ for $H + J + D$.
- **`[NUMERIC]` sanity checks (not proofs; the corresponding theorems are proved analytically in the TeX):**
  - Complex basis check $H + J + D \cong T_{\mathrm{SO}(3)}$, sampled $n = 2$ floating-point rank checks of $W_{13}$, simplex grid check of $P(x) \le 4^{-\alpha}$, LP cross-check of the closed-form $H+J+D$ clean-cut bound, and numeric confirmation of the analytic Steiner condition $(\log_2 3)^2 > 2$.
