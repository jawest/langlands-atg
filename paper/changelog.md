# Changelog — Revisions on `review/sym2-dichotomy`

**Base commit on `main`:** `5d7d90ff3a97f1251444168ca5d36a66d0b86016` (`main` untouched at `89003be`; README macro fixes on `main` preserved)  
**Review branch:** `review/sym2-dichotomy` (Pass 1: `8101ed1`; Pass 2: `c544be7`; Pass 3: `b20a526`; Pass 4: `eadfc6a`; Pass 5: updated here)  
**Status label:** Retained as *Working research note*.

---

## Pass 5 (following `eadfc6a`): Fixed-Lattice $\GL_d(\F_2)^4$-Orbit Limits and One-Parameter $m = 4$ Frame Family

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
- Executed `py paper/verify_fixed_lattice_mod2.py`: **all assertions passed** (orbit self-test, $m = 3$ 15-class enumeration, $m = 4$ $u = 1$ 31-class enumeration, symbolic all-$u$ proof + limiting 31-class enumeration, concrete $\Z$-HNF cross-checks for $u \in \{-3, \dots, 5\}$, separating witnesses).
- Rebuilt `paper/addition-equivariant-atg.pdf` via `pdflatex` $\to$ `bibtex` $\to$ `pdflatex` $\to$ `pdflatex` (**27 pages**, **0 errors, 0 warnings, 0 undefined references/citations, 0 overfull/underfull `\hbox`/`\vbox`es**); all updated pages visually inspected.
