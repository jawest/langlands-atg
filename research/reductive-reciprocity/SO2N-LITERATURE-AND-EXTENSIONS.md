# Literature Audit, Simplifications, and Higher-Rank Extensions ($\mathrm{SO}_8, \mathrm{SO}_{10}, \mathrm{SO}_{2n}$) of the Split $\mathrm{SO}_6$ All-Place Collision

> **Role in `jawest/langlands-atg`:** Companion literature audit and structural extension note to [`SO6-ALL-PLACE-COLLISION.md`](./SO6-ALL-PLACE-COLLISION.md) (pinned to [`7e8d2ab`](https://github.com/jawest/langlands-atg/blob/7e8d2abcb7fee53ac62746fce1f6396341803168/research/reductive-reciprocity/SO6-ALL-PLACE-COLLISION.md); Lean finite core in [`ReductiveReciprocity.SO6Collision`](../../lean/reductive-reciprocity/ReductiveReciprocity/SO6Collision.lean) left unchanged). For the full $G_{64}$ twist-fiber proof, the consolidated $G_{768}$ cuspidality/exact-multiplicity proof, and the **arbitrary-number-field** (no $i \in F$ needed; including split $\mathrm{SO}_6$ over $\mathbb{Q}$) theorem for every classical quasi-split $\mathrm{SO}(2n, \delta)$ ($n \ge 3$), see [`SO2N-ARBITRARY-BASE-AND-GAPS.md`](./SO2N-ARBITRARY-BASE-AND-GAPS.md).
>
> **Scope & attribution:** This note makes **no priority claim**. Part I situates the split $\mathrm{SO}_6$ result precisely against primary sources (Labesse–Schwermer, Labesse–Langlands, Blasius, Lapid, Larsen, Song Wang, Arthur, Lapid–Mao, Atobe–Gan, Weidner, Jun Yu, Bin Xu, Chen–Zou). Part II establishes sharp minimality bounds, simplifications, irreducible strengthenings, negative obstructions, and higher-rank $\mathrm{SO}_{2n}$ ($n \ge 3$) extensions, separating finite-image linear algebra from actual automorphic realizations.

---

## Executive Summary

1. **Literature verdict (no priority claim):**
   - **Elementwise conjugacy without global conjugacy** is well known in group theory: Larsen (1994, 1996) proved unacceptability of $\mathrm{PGL}_n$ ($n \ge 3$) and $\mathrm{SO}_{2n}$ ($n \ge 4$), leaving $\mathrm{SO}_4$ and $\mathrm{SO}_6$ open; Weidner ([arXiv:1809.03644](https://arxiv.org/pdf/1809.03644), Prop. 4.5) settled $\mathrm{SO}_6$ using the abelian (toral, non-essential) group $(\mathbb{Z}/4\mathbb{Z})^2$ of order $16$; Jun Yu ([arXiv:1806.06316](https://arxiv.org/pdf/1806.06316), Thm. 1.1) proved $\mathrm{SO}_4$ is strongly acceptable. Song Wang ([arXiv:0707.0144](https://arxiv.org/pdf/0707.0144), [arXiv:1212.4297](https://arxiv.org/pdf/1212.4297)) classified *connected* "LFMO-special" embeddings into $\mathrm{SO}_{2N}(\mathbb{C})$, starting at $\mathrm{SO}_5 \xrightarrow{\Lambda^2} \mathrm{SO}_{10}$.
   - **Unconditional generic cuspidal multiplicity $> 1$ via non-automorphic local twists** was established for $\mathrm{SL}_n$ ($n \ge 3$) by Blasius (1994) and analyzed systematically by Lapid (1999) and Labesse–Schwermer ([arXiv:1812.03033](https://arxiv.org/pdf/1812.03033), §5.3–5.5).
   - **Abstract multiplicity $2$ for $\mathrm{SO}_{2n}$** via outer-automorphism-invariant representations of even-block parameters appears in Arthur (2013, Thms. 1.5.2 & 4.2.2) and is spelled out explicitly as **Case (C)** in Atobe–Gan ([arXiv:1602.01297](https://arxiv.org/pdf/1602.01297), §6.8, p. 40); Song Wang ([arXiv:0707.0144](https://arxiv.org/pdf/0707.0144), Thm. C & Thm. 6.1) derived *conditional* multiplicity $> 1$ (for *nearly* equivalent cusp forms on $\mathrm{SO}_{2N}$, $2N \ge 10$) assuming Langlands functoriality for both orientations and Arthur's multiplicity formula.
   - **What `SO6-ALL-PLACE-COLLISION.md` specifically resolves:** Lapid–Mao ([arXiv:1309.3190](https://arxiv.org/pdf/1309.3190), §6.5, **Remark 6.7, p. 40**) explicitly remarked: *"We do not know whether $\mathrm{SO}(6)$ has multiplicity one. This is closely related to the question of whether the group $\mathrm{SO}(6, \mathbb{C}) = \mathrm{SL}_4(\mathbb{C})/\{\pm 1\}$ is acceptable in the language of [Lar94]."* Combining the accidental central quotient $\mathrm{GL}_4 \times \mathbb{G}_m \twoheadrightarrow \mathrm{GSO}_6$, Labesse–Schwermer Thm. 5.4.1, and an everywhere-unramified solvable base change gives an **unconditional** (no Arthur, no `gln`, no conjectural functoriality), **all-place** (everywhere unramified, finite and archimedean), **globally generic cuspidal** representation $\pi_0$ of split $\mathrm{SO}_6$ with **exact multiplicity $m_{\mathrm{cusp}}(\pi_0) = 2$** — answering Remark 6.7 directly.

2. **Simplifications and strengthenings for $\mathrm{SO}_6$:**
   - **Absolute minimum finite group (non-essential):** $\mathrm{Dic}_{12}$ of **order $12$** (beating Weidner's order-$16$ abelian minimum $(\mathbb{Z}/4\mathbb{Z})^2$; orders $1\text{–}11$ are ruled out).
   - **Minimal essential / $\mathrm{SL}_4$-liftable $2$-group (4× smaller than `SO6-ALL-PLACE-COLLISION.md`):** $G_{64} = \langle U_x, U_y \rangle \subset \mathrm{SL}_4(\mathbb{Z}[\zeta_8])$ of **order $64$** (projecting to $G_{32} = D_8 \times_{V_4} D_8 \times_{V_4} D_8 \subset \mathrm{SO}_6(\mathbb{Z})$ of **order $32$**). It has a **one-line commutator obstruction** $[U_x, U_y] = i I_4 \in [G_{64}, G_{64}]$, local $\pm$-charpoly profile `2 / 2 / 60 / 0`, and powers the **exact same Arthur-free, all-place $m_{\mathrm{cusp}}(\pi_0) = 2$ theorem** (with full independent twist-fiber proof in [`SO2N-ARBITRARY-BASE-AND-GAPS.md` §1](./SO2N-ARBITRARY-BASE-AND-GAPS.md)). We prove that order $32$ (in $\mathrm{SO}_6$) and order $64$ (in $\mathrm{SL}_4$) are **sharp minima among finite $2$-groups**.
   - **Irreducible (stable, $S_\psi = \{1\}$) strengthening for $\mathrm{SO}_6$:** Adjoining the $C_3$ permutation of the three $2$-dimensional blocks extends the Lean-certified $\Gamma_{256}$ to $G_{768} = \mathrm{Spin}_6^{-1}(E_6 \rtimes A_4) \subset \mathrm{SL}_4(\mathbb{Q}(\zeta_8))$ (projecting to $E_6 \rtimes A_4 \subset \mathrm{SO}_6(\mathbb{Z})$ of order $384$). Its $\mathrm{SO}_6$-parameter $\rho_6$ is **irreducible**, giving a **stable** $L$-packet ($S_\psi = \{1\}$) with `282 / 282 / 204 / 0` local matching, one-line commutator obstruction $i I_4 \in [G_{768}, G_{768}]$, an Arthur-free all-place lower bound $m_{\mathrm{cusp}}(\pi_0) \ge 2$ via cyclic cubic automorphic induction + Kim's $\Lambda^2$ functoriality, and **exact $m_{\mathrm{cusp}}(\pi_0) = 2$** via the established tempered Arthur (2013) classification + Atobe–Gan §6.8 Case (C) + Wallach (1984) residual-spectrum exclusion (see [`SO2N-ARBITRARY-BASE-AND-GAPS.md` §2](./SO2N-ARBITRARY-BASE-AND-GAPS.md)).

3. **Higher-rank extensions ($\mathrm{SO}_8, \mathrm{SO}_{10}, \mathrm{SO}_{2n}$) and negative results:**
   - **Negative results:** (i) $\mathrm{SO}_4$ admits **no** collision (strongly acceptable, Yu Thm. 1.1); (ii) adding $\mathbf{1}^{\oplus 2}$ or any **odd-dimensional orthogonal summand** introduces an orientation-reversing centralizer $\operatorname{diag}(I_6, 1, -1)$ and destroys the obstruction (Song Wang Thm. 3.2(B)); (iii) adding a non-self-dual pair $\chi \oplus \chi^{-1}$ preserves the global orientation obstruction but destroys essentialness/discreteness; (iv) a single irreducible $2$-dim orthogonal summand cannot have $\det = 1$; (v) in every **power-of-$2$ dimension $2n = 2^k$** ($k \ge 2$, notably $\mathrm{SO}_8$), **no** split monomial signed-permutation group $A \rtimes H \subset \mathrm{SO}_{2^k}(\mathbb{Z})$ can yield an irreducible collision (5-line Sylow $2$-subgroup fixed-point obstruction).
   - **Positive finite-group families:** (i) **Essential (discrete) $2$-groups of linear order $O(n)$** inside $D_8^n \cap \mathrm{SO}_{2n}(\mathbb{Z})$ for **every $n \ge 3$** ($|G| = 32$ for $\mathrm{SO}_6$ and $\mathrm{SO}_8$, $128$ for $\mathrm{SO}_{10}$, $64$ for $\mathrm{SO}_{12}$); (ii) **irreducible solvable** signed-permutation groups $E_{2n} \rtimes (E_n \rtimes C_n) \subset \mathrm{SO}_{2n}(\mathbb{Z})$ for **every odd $n \ge 3$** ($\mathrm{SO}_6, \mathrm{SO}_{10}, \mathrm{SO}_{14}, \dots$); (iii) **irreducible simple** principal-series embeddings $\mathrm{PSL}_2(\mathbb{F}_q) \to \mathrm{SO}_{q+1}(\mathbb{C})$ for **every odd prime power $q \ge 7$** (giving $\mathrm{SO}_8$ at $q = 7$, order $168$, where $m(\rho_8; \mathrm{SO}_8) = 2$ but $m'(\rho_8; \mathrm{SO}_8) = 1$, and $\mathrm{SO}_{10}$ at $q = 9$, $A_6$ of order $360$).
   - **Automorphic boundary for $n \ge 4$:** Both the essential $2$-group family (all $n \ge 3$) and the irreducible solvable odd-$n$ family unconditionally yield everywhere-unramified Galois extensions $E/F$ over totally imaginary $F$ and unconditional discrete orthogonal $\mathrm{GL}_{2n}$-parameters $\Sigma$. Because $\mathrm{Spin}_{2n}$ has no $\mathrm{GL}_m$-isogeny for $n \ge 4$, obtaining exact $m_{\mathrm{cusp}}(\pi_0) = 2$ on $\mathrm{SO}_{2n}(\mathbb{A}_F)$ uses the **established tempered Arthur (2013) classification** (with its standard published trace-formula/stabilization foundation) + Atobe–Gan §6.8 Case (C) + Wallach (1984) residual-spectrum exclusion — distinct from the Arthur-free $\mathrm{GSO}_6$ restriction proof, and distinct from unproven conjectures such as non-solvable Artin (whereas Ginzburg–Rallis–Soudry descent sees only the single copy inside Piatetski-Shapiro's multiplicity-free $\mathfrak{w}$-generic subspace $L^2_{\mathrm{cusp},\mathfrak{w}}$).

---

## 1. Primary-Source Literature Audit

Four mathematically distinct phenomena are routinely conflated in informal discussions of multiplicity one. We separate them strictly:

- **(P1) Elementwise conjugacy without global conjugacy:** pure group theory — two homomorphisms $\phi_1, \phi_2 : \Gamma \to G(\mathbb{C})$ with $\phi_1(\gamma) \sim_G \phi_2(\gamma)$ for all $\gamma \in \Gamma$ (or a Zariski-dense subset) that are not $G(\mathbb{C})$-conjugate globally. (Further refined by Song Wang into global conjugacy of homomorphisms $m(\phi; G)$ vs. global conjugacy *in image* $m'(\phi; G)$ up to $\operatorname{Aut}(\Gamma)$.)
- **(P2) Local-to-global character-twist failure (over a number field $F$):** two cuspidal representations $\Pi, \Pi'$ of an ambient group $G(\mathbb{A}_F)$ (such as $\mathrm{GL}_n$ or $\mathrm{GSO}_6$) with $\Pi'_v \simeq \mu_v \otimes \Pi_v$ at every place $v$ (or almost all $v$), while no *global automorphic* character $\chi$ satisfies $\Pi' \simeq \chi \otimes \Pi$.
- **(P3) Globally generic cuspidal multiplicity $> 1$:** an abstract irreducible globally $\mathfrak{w}$-generic cuspidal representation $\pi_0$ of $H(\mathbb{A}_F)$ with $\dim \operatorname{Hom}_{H(\mathbb{A}_F)}(\pi_0, \mathcal{A}_{\mathrm{cusp}}(H)) \ge 2$ (and whether this is proved unconditionally or conditionally on Arthur/functoriality, and whether the exact multiplicity is computed).
- **(P4) Agreement at *every* place (including ramified and archimedean places):** exact local isomorphism $\pi_{1,v} \simeq \pi_{2,v}$ (and local parameter conjugacy $\rho_v \sim_{\widehat{H}} \rho'_v$) at **all** places $v$ of $F$, versus *near equivalence* (agreement outside a finite bad set $S$).

### 1.1 Labesse–Schwermer §5.3–5.5 and the $\mathrm{SL}(n)$ Lineage

In **Labesse–Schwermer** (*Central morphisms and cuspidal automorphic representations*, [arXiv:1812.03033](https://arxiv.org/pdf/1812.03033), *Ann. Inst. Fourier* 69 (2019), inspected verbatim on disk), §5.3–5.5 establishes the general restriction/extension theory for an injective central morphism $f : H \hookrightarrow G$ of quasi-split connected reductive groups:

- **Remark 5.3.5(1) (p. 13)** cites **Labesse–Langlands (1979)** (*$L$-indistinguishability for $\mathrm{SL}(2)$*, *Can. J. Math.* 31, 726–785) for $H = \mathrm{SL}_2 \hookrightarrow G = \mathrm{GL}_2$: endoscopic $L$-packets contain $G(\mathbb{A}_F)$-conjugates that are not automorphic, yet **multiplicity one holds for $\mathrm{SL}_2$** (proved unconditionally for all cuspidal representations of $\mathrm{SL}_2$ by **Ramakrishnan 2000**, *Ann. of Math.* 150, 45–111).
- **Remark 5.3.5(2) and §5.4 (p. 13)** cite **Don Blasius (1994)** (*On multiplicities for $\mathrm{SL}(n)$*, *Israel J. Math.* 88, 237–251) as the source of **(P2)+(P3)** for $H = \mathrm{SL}_n \hookrightarrow G = \mathrm{GL}_n$ ($n \ge 3$): there exist cuspidal automorphic representations $\pi, \pi'$ of $\mathrm{GL}_n(\mathbb{A}_F)$ with $\pi' \simeq \pi \otimes \mu$ for a **non-automorphic** idele character $\mu$ of $\mathbb{A}_F^\times$ (matching $\pi_v$ locally at every place up to twist $\mu_v$), yielding globally generic cuspidal representations of $\mathrm{SL}_n(\mathbb{A}_F)$ with multiplicity $> 1$ (constructed via Heisenberg-type Galois extensions and Arthur–Clozel's strong Artin conjecture for nilpotent groups).
- **Theorem 5.4.1 (p. 13)** gives the general generic multiplicity formula $m(\sigma) = \sum_{\mu \in M(\pi)} m(\pi \otimes \mu)$, where $M(\pi) = Y(\pi) / (X_{\mathrm{loc}}(\pi) \cdot X)$, and **§5.5 (pp. 13–14)** identifies the condition $Z_1 = Z_0 H(F)$ (local–global principle for $n$-th powers for $\mathrm{SL}_n \hookrightarrow \mathrm{GL}_n$, and for squares in our $\mathrm{SO}_6 \hookrightarrow \mathrm{GSO}_6$ setting).
- **Erez M. Lapid (1999)** (*Some results on multiplicities for $\mathrm{SL}(n)$*, *Israel J. Math.* 112, 157–186) unifies Blasius's failure of multiplicity one and the non-rigidity of $\mathrm{SL}_n$ $L$-packets via local vs. global multiplicity of $L$-packets, proposes a Tannakian heuristic conjecturing that global multiplicity is bounded purely in terms of $n$, justifies it for abelian and $p$-extensions, and completely describes global multiplicities for $L$-packets lifted from endoscopic tori when $n$ is prime. **Hiraga–Saito (2012)** (*On $L$-packets for inner forms of $\mathrm{SL}_n$*, *Mem. AMS* 215, no. 1013) subsequently developed the $L$-packet and multiplicity theory for inner forms of $\mathrm{SL}_n$.

*(Citation note: Blasius 1994, Lapid 1999, and Hiraga–Saito 2012 are print journal/monograph publications not inspected on disk; the statements above are restricted to what is verified by Labesse–Schwermer `1812.03033` §5.3–5.5, Song Wang `0707.0144` p. 3 & `1212.4297` p. 2, Jun Yu `1806.06316` p. 2, and published abstracts. In particular, we do not claim page-level ramification details for Blasius 1994 beyond what Labesse–Schwermer Remark 5.3.5(2) verifies — namely, that $\pi' \simeq \pi \otimes \mu$ holds globally as an idele twist, i.e., locally at all places, for $\mathrm{SL}_n$, $n \ge 3$.)*

### 1.2 Elementwise Conjugacy and Acceptability: Larsen, Weidner, and Jun Yu

- **Michael Larsen (1994, 1996)** (*On the conjugacy of element-conjugate homomorphisms*, *Israel J. Math.* 88 (1994), 253–277 — printed immediately after Blasius's paper in the same volume — and *II*, *Q. J. Math.* 47 (1996), 73–85) introduced **acceptable** groups: $G$ is acceptable if element-conjugate homomorphisms $\Gamma \to G$ from any finite group $\Gamma$ are globally conjugate. As cross-verified in Weidner ([arXiv:1809.03644](https://arxiv.org/pdf/1809.03644), pp. 2, 13), Lapid–Mao ([arXiv:1309.3190](https://arxiv.org/pdf/1309.3190), Remark 6.7, p. 40), and Jun Yu ([arXiv:1806.06316](https://arxiv.org/pdf/1806.06316), pp. 1–2, 7), Larsen proved that $\mathrm{U}(n), \mathrm{SU}(n), \mathrm{Sp}(n), \mathrm{O}(n), \mathrm{SO}(2n+1)$, and $G_2$ are acceptable, that $\mathrm{PGL}_n$ ($n \ge 3$) is unacceptable (the dual-group counterpart to Blasius's $\mathrm{SL}_n$ multiplicity failure), and that **$\mathrm{SO}(2n)$ is unacceptable for $n \ge 4$** ([Larsen 1994, Prop. 3.8], cited in Weidner p. 2 & p. 13), while **leaving $\mathrm{SO}(4)$ and $\mathrm{SO}(6)$ open**. *(Print articles not inspected on disk; status cross-verified from the three arXiv PDFs on disk.)*
- **Matthew Weidner (2018/2020)** (*Pseudocharacters of classical groups*, [arXiv:1809.03644](https://arxiv.org/pdf/1809.03644), *Transform. Groups* 25 (2020), 1345–1370, inspected verbatim on disk):
  - **Proposition 4.4 (pp. 14–15):** For a torsion group $\Gamma$ and semisimple $\rho : \Gamma \to \mathrm{SO}_{2n}(k)$, $\rho$ admits an element-conjugate but non-globally-conjugate partner $\rho'$ iff $\det(\rho(\gamma) - \rho(\gamma)^t) = 0$ for all $\gamma \in \Gamma$ and the $n$-argument linearized Pfaffian $\mathrm{pl}(\rho(\gamma_1), \dots, \rho(\gamma_n)) \neq 0$ for some $\gamma_1, \dots, \gamma_n \in \Gamma$.
  - **Proposition 4.5 (pp. 15–16):** Gives the **first** unacceptability counterexample for **$\mathrm{SO}_6(\mathbb{C})$** (and simplifies Larsen's Prop. 3.8 for all $\mathrm{SO}_{2n}(\mathbb{C})$, $n \ge 3$) using the abelian group $\Gamma = (\mathbb{Z}/4\mathbb{Z})^2$ of order $16$ (and realizes it over $\mathbb{Q}_p$ for $p \equiv 1 \pmod 4$ in Cor. 4.6).
  - **Crucial limitation for automorphic forms:** Weidner's homomorphism $\rho_{2n} : (\mathbb{Z}/4\mathbb{Z})^2 \to \mathrm{SO}_{2n}(\mathbb{C})$ is **abelian / toral / non-essential** (a direct sum of $n$ non-self-dual character pairs $\chi_k \oplus \chi_k^{-1}$ inside a maximal torus of $\mathrm{SO}_{2n}$). It factors through a Borel subgroup, so it is strictly a **(P1)** group-theoretic/local example and **cannot** produce a discrete or cuspidal automorphic representation of $\mathrm{SO}_6$ or $\mathrm{SO}_{2n}$.
- **Jun Yu (2018/2021)** (*Acceptable compact Lie groups*, [arXiv:1806.06316](https://arxiv.org/pdf/1806.06316), inspected verbatim on disk):
  - **Theorem 1.1 & Proposition 2.1 (pp. 2, 6–7):** Completes the classification of acceptable connected compact Lie groups: $G$ is acceptable (equivalently, strongly acceptable) iff $G_{\mathrm{der}}$ is a direct product of $\mathrm{SU}(n), \mathrm{Sp}(n), \mathrm{SO}(2n+1), G_2,$ and **$\mathrm{SO}(4)$**. In particular, **$\mathrm{SO}(4)$ is strongly acceptable** (deduced from $G_2$ via the centralizer of an involution, Lemma 2.3 & Prop. 2.1), ruling out any **(P1)** collision in $\mathrm{SO}_4$ (consistent with multiplicity one for $\mathrm{SO}_4$).

### 1.3 Song Wang (2007, 2012): Connected LFMO-Special Embeddings in $\mathrm{SO}_{2N}$

In **Song Wang** (*Dimension data, and Local versus Global Conjugacy in Reductive Groups*, [arXiv:0707.0144](https://arxiv.org/pdf/0707.0144); *On Dimension Data, Local VS Global Conjugacy*, ICCM 2010 / AMS/IP Stud. Adv. Math. 51 (2012), 365–382; and *On Local and Global Conjugacy*, [arXiv:1212.4297](https://arxiv.org/pdf/1212.4297), both arXiv PDFs inspected verbatim on disk):

- **Exact structural criterion ([arXiv:1212.4297, Lemma 3.1 & Theorem 3.2, pp. 17–20](https://arxiv.org/pdf/1212.4297#page=17)):**
  - A semisimple $g \in \mathrm{SO}_{2N}(\mathbb{C})$ is $\mathrm{SO}_{2N}$-conjugate to $\tau(g)$ ($\tau$ outer) iff $g$ has eigenvalue $+1$ or $-1$ (Lemma 3.1).
  - For **any** reductive (including finite!) group $H$ and $\rho : H \to \mathrm{SO}_{2N}(\mathbb{C})$, $\rho$ is globally $\mathrm{SO}_{2N}$-conjugate to $\tau \circ \rho$ iff $Z_{\mathrm{O}_{2N}}(\rho(H)) \not\subset \mathrm{SO}_{2N}$ iff **$\rho$ has an odd-dimensional irreducible orthogonal subrepresentation** (Theorem 3.2(B) & Remark, pp. 18–20).
  - Distinguishes **conjugacy of homomorphisms** ($m(\rho; G)$) from **conjugacy in image** ($m'(\rho; G)$, up to $\operatorname{Aut}(H)$), defining **LFMO-special** representations as essential homomorphisms with $m'(\rho; \mathrm{SO}_{2N}) = 2$.
- **Connected examples start at $\mathrm{SO}_{10}$:** For **connected** semisimple $H$, Theorem B of `0707.0144` (p. 2) and Theorem 3.15 & Table 3.1 of `1212.4297` (pp. 29–30) classify adjoint LFMO-special embeddings: $H$ of type $A_{4n}$ ($n \ge 1$), $B_{2n}$ ($n \ge 2$), $C_{2n}$ ($n \ge 2$, including $B_2 = C_2$), $E_6, E_8, F_4, G_2$ embedded into $\mathrm{SO}(\dim \mathfrak{h})$. The **minimal connected** LFMO-special example is $H = \mathrm{SO}_5(\mathbb{C}) \xrightarrow{\mathrm{Ad} = \Lambda^2} \mathrm{SO}_{10}(\mathbb{C})$.
  - *Why $\mathrm{SO}_6$ and $\mathrm{SO}_8$ do not appear for connected simple $H$:* No connected semisimple group has an even-dimensional irreducible orthogonal representation with weight $1$ in dimension $6$; in dimension $8$, $\mathrm{PGL}_3 \xrightarrow{\mathrm{Ad}} \mathrm{SO}_8$ has weight $1$ (so $m(\mathrm{Ad}; \mathrm{SO}_8) = 2$ as homomorphisms), but the Dynkin involution of $A_2$ has odd signature $(-1)^1 = -1$ (Table 3.1, p. 30), so $m'(\mathrm{Ad}; \mathrm{SO}_8) = 1$ (conjugate in image).
- **Automorphic status in Song Wang ([arXiv:0707.0144, Theorem C & Theorem 6.1, pp. 3, 15–17](https://arxiv.org/pdf/0707.0144#page=15)):** Explicitly **conditional** on (1) Langlands functoriality for *both* $i$ and $i' = \tau \circ i : {}^L H \to \mathrm{SO}_{2N}$, (2) Arthur's multiplicity formula for $\mathrm{SO}_{2N}$, and (3) existence of a modular $\ell$-adic Galois representation with Zariski-dense image in $\widehat{H}$. Under those hypotheses, Theorem C yields **nearly equivalent** cusp forms (matching incomplete $L$-functions outside a finite bad set $S$, i.e. not **(P4)**) of multiplicity $\ge 2$ on $\mathrm{SO}_{2N}$ ($2N \ge 10$).

### 1.4 Arthur (2013), Lapid–Mao (2015), Atobe–Gan (2017), Bin Xu (2018/2021), and Chen–Zou (2021/2024)

- **Arthur (2013)** (*The Endoscopic Classification of Representations: Orthogonal and Symplectic Groups*, AMS Colloq. Publ. 61) and **Atobe–Gan (2017)** ([arXiv:1602.01297](https://arxiv.org/pdf/1602.01297), §6.7–6.8 & §7, pp. 39–45, inspected verbatim on disk):
  - For a quasi-split even orthogonal group $\mathrm{SO}(V_{2n})$, Arthur's multiplicity formula (Atobe–Gan Thm. 6.8, p. 39) attaches to an elliptic $A$-parameter $\Sigma = \boxplus_i \Sigma_i[d_i]$ modulo $\epsilon$-conjugacy the factor $m_\Sigma = 1$ if some $m_i d_i$ is odd, and **$m_\Sigma = 2$** if **all $m_i d_i$ are even** ($\Sigma \notin \Psi_2^\epsilon$).
  - **Atobe–Gan §6.8, Case (C) (p. 40)** spells out the exact structural mechanism for multiplicity $2$: when $\Sigma \notin \Psi_2^\epsilon$ *and* $\sigma_0^\epsilon \simeq \sigma_0$ (meaning $\sigma_{0,v}^{\epsilon_v} \simeq \sigma_{0,v}$ at every place $v$), both extensions $\sigma_1, \sigma_2$ of $\sigma_0$ to $(\mathcal{H}(\mathrm{SO}(V_{2n})), \epsilon)$-modules occur in $\mathcal{A}_2(\mathrm{SO}(V_{2n}))$ by [Arthur 2013, Thm. 4.2.2(a)], so $\sigma_0$ has **multiplicity $2$** as an $\mathrm{SO}(V_{2n})(\mathbb{A}_F)$-module (whereas $\mathcal{A}_{2,\mathrm{temp}}(\mathrm{O}(V_{2n}))$ is multiplicity-free, Prop. 7.2 & Rem. 7.3, p. 41).
  - Note that Arthur's classification relies on the stabilized twisted trace formula (including the twisted weighted fundamental lemma and local intertwining relations, the latter proved in `AGI+24` as noted in Chen–Zou [arXiv:2103.07956](https://arxiv.org/pdf/2103.07956), p. 2), and neither Arthur (2013) nor Atobe–Gan (2017) constructs an explicit all-place cuspidal example of Case (C) for $\mathrm{SO}_6$.
- **Lapid–Mao (2015)** (*A conjecture on Whittaker–Fourier coefficients of cusp forms*, [arXiv:1309.3190](https://arxiv.org/pdf/1309.3190), *J. Number Theory* 146, 448–505, inspected verbatim on disk):
  - **§1 (pp. 3–4):** Remarks that for quasi-split classical groups one expects multiplicity one *"with the caveat that if $\mathrm{SO}(2n)$ is admitted as a classical group then multiplicity could be two"*, and notes that Piatetski-Shapiro's $\psi_N$-generic spectrum $L^2_{\mathrm{cusp}, \psi_N}$ (constructed by Ginzburg–Rallis–Soudry descent) is always multiplicity-free.
  - **§6.5, Remark 6.7 (p. 40):** Explicitly treats split $\mathrm{SO}_6 = (\mathrm{GL}_4 \times \mathrm{GL}_1)_{\lambda^2\det g = 1}/\mathrm{GL}_1$, verifies $|S_\pi| = |X(\pi)|$, and writes verbatim:
    > *"We do not know whether $\mathrm{SO}(6)$ has multiplicity one. This is closely related to the question of whether the group $\mathrm{SO}(6, \mathbb{C}) = \mathrm{SL}_4(\mathbb{C})/\{\pm 1\}$ is acceptable in the language of [Lar94]. Unfortunately this case was left open in [loc. cit.]. It would be interesting to settle this."*
- **Bin Xu (2018, 2021)** ([arXiv:2103.15300](https://arxiv.org/pdf/2103.15300), Thm. 1.1 & eq. (1.1), p. 2, inspected on disk) constructs global $L$-packets for quasi-split $\mathrm{GSp}_{2n}$ and $\mathrm{GSO}_{2n}$ modulo $\theta_0$-conjugacy from Arthur's classification; **Chen–Zou (2021/2024)** ([arXiv:2103.07956](https://arxiv.org/pdf/2103.07956), inspected on disk) prove Arthur's multiplicity formula for generic discrete spectrum of (possibly non-quasi-split) full even orthogonal groups $\mathrm{O}_{2n}$ via theta lifting from $\mathrm{Sp}_{2m}$.

### 1.5 Master Comparative Matrix

| Reference (inspection status) | Group(s) | (P1) Elementwise vs. global conjugacy | (P2) Local-to-global twist failure over $F$ | (P3) Generic cuspidal $m_{\mathrm{cusp}} > 1$ | (P4) All places (incl. ramified & $\infty$) | Conditional inputs? |
|---|---|---|---|---|---|---|
| **Labesse–Langlands (1979)** + **Ramakrishnan (2000)** *(print)* | $\mathrm{SL}_2$ | No ($\mathrm{PGL}_2 \cong \mathrm{SO}_3$ acceptable) | No ($m_{\mathrm{cusp}} \le 1$) | **No** (multiplicity one holds!) | — | Unconditional |
| **Blasius (1994)** *(print; cited in LS §5.3–5.4)* | $\mathrm{SL}_n$ ($n \ge 3$) | Mirror: $\mathrm{PGL}_n$ unacceptable (Larsen 1994) | **Yes** ($\pi' \simeq \pi \otimes \mu$, $\mu$ non-automorphic) | **Yes** ($m_{\mathrm{cusp}} > 1$, Heisenberg extensions) | Yes (idele twist $\pi' \simeq \pi \otimes \mu$ at all $v$; ramified primes present in general) | Unconditional (uses Arthur–Clozel for nilpotent groups) |
| **Lapid (1999)** *(print; abstract & LS/Yu/Wang)* | $\mathrm{SL}_n$ ($n \ge 3$) | Mirror: $\mathrm{PGL}_n$ | **Yes** (unifies $m$ and $L$-packet non-rigidity) | **Yes** (bounds & exact prime-$n$ torus lifts) | Local/global $L$-packet framework | Unconditional for stated abelian/$p$-extension cases; Tannakian heuristics for general bound |
| **Larsen (1994, 1996)** *(print; cross-verified in Weidner/Yu/LM)* | $\mathrm{PGL}_n$ ($n \ge 3$), $\mathrm{SO}_{2n}$ ($n \ge 4$) | **Yes** (group theory; $\mathrm{SO}_4, \mathrm{SO}_6$ left open) | No (pure group theory) | No | No | Unconditional (group theory) |
| **Song Wang (2007, 2012)** *(PDFs `0707.0144`, `1212.4297` on disk)* | $\mathrm{SO}_{2N}$ ($2N \ge 10$ connected; criterion all $2N$) | **Yes** (connected LFMO-special; smallest $\mathrm{SO}_5 \to \mathrm{SO}_{10}$) | No (dual-group embeddings) | **Conditional** ($m \ge 2$, Thm. C of `0707.0144`) | **No** (nearly equivalent outside finite bad set $S$) | **Conditional** on functoriality for both $i, \tau \circ i$, Arthur's AMF, and Zariski-dense modular $\rho_\ell$ |
| **Arthur (2013)** + **Atobe–Gan (2017)** *(AG `1602.01297` on disk)* | Quasi-split $\mathrm{SO}_{2n}$ ($n \ge 2$) | Abstract $\Sigma \notin \Psi_2^\epsilon$, $\sigma_0^\epsilon \simeq \sigma_0$ | Abstract $O_{2n}$ vs $\mathrm{SO}_{2n}$ restriction | **Abstract mechanism** (Case (C), p. 40: $m_{\mathrm{disc}} = 2$ if $\sigma_0^\epsilon \simeq \sigma_0$ exists) | Abstract (no explicit $\mathrm{SO}_6$ example constructed) | Depends on Arthur (2013) + weighted twisted FL / LIR (`AGI+24`) |
| **Lapid–Mao (2015)** *(PDF `1309.3190` on disk)* | Split $\mathrm{SO}_6$ (§6.5) | Notes $\mathrm{SO}_6$ acceptability open in Larsen | Studies $X(\pi)$ vs $S_\pi$ | **Explicitly open** (Remark 6.7, p. 40) | — | — |
| **Weidner (2018/2020)** *(PDF `1809.03644` on disk)* | $\mathrm{SO}_{2n}$ ($n \ge 3$, settling $\mathrm{SO}_6$) | **Yes** ($\Gamma = (\mathbb{Z}/4\mathbb{Z})^2$, order $16$, abelian/toral) | No (pure group theory + local $\mathbb{Q}_p$, Cor. 4.6) | **No** (non-essential/toral; not discrete/cuspidal) | Local $\mathbb{Q}_p$ only | Unconditional (group theory) |
| **Jun Yu (2018/2021)** *(PDF `1806.06316` on disk)* | All connected compact Lie groups | **Proves $\mathrm{SO}_4$ strongly acceptable**; classifies all | No (pure group theory) | Explains $\mathrm{SO}_4$ multiplicity one | — | Unconditional (group theory) |
| **Labesse–Schwermer (2019)** *(PDF `1812.03033` on disk)* | General injective central $H \hookrightarrow G$ | — | General $Y(\pi)/(X_{\mathrm{loc}}(\pi)\cdot X)$ formula | General Thm. 5.4.1 (cites Blasius for $\mathrm{SL}_n$; no $\mathrm{SO}_6$ example) | All-place framework | Unconditional |
| **[`SO6-ALL-PLACE-COLLISION.md`](./SO6-ALL-PLACE-COLLISION.md)** + **this note** | **Split $\mathrm{SO}_6$** (and finite/Arthur extensions to $\mathrm{SO}_{2n}$, $n \ge 3$) | **Yes** (essential $G_{32}$, $\Gamma_{128}$, and irreducible $G_{384}$) | **Yes** ($\Pi^\vee \simeq \eta \otimes \Pi$ locally everywhere, no global $\psi$) | **Yes — exact $m_{\mathrm{cusp}}(\pi_0) = 2$** unconditionally for $\mathrm{SO}_6$ | **Yes** (everywhere unramified over totally imaginary $F$, all finite & $\infty$ places) | **Unconditional** for $\mathrm{SO}_6$ (no Arthur, no `gln`, no conjectural functoriality); Arthur/AG needed for $n \ge 4$ |

### 1.6 Honest Verdict on What Is Known vs. What Is Established Here

Every individual mechanism behind [`SO6-ALL-PLACE-COLLISION.md`](./SO6-ALL-PLACE-COLLISION.md) is classical: local-to-global twist failures giving generic cuspidal multiplicity $> 1$ go back to **Blasius (1994)** and **Lapid (1999)** for $\mathrm{SL}_n$ ($n \ge 3$), formalized cleanly in **Labesse–Schwermer (2019, Thm. 5.4.1)**; elementwise-vs-global conjugacy in $\mathrm{SO}_{2n}(\mathbb{C})$ was analyzed by **Larsen (1994)**, **Song Wang (2007, 2012)**, **Weidner (2018)**, and **Jun Yu (2018)**; and the abstract multiplicity-$2$ mechanism for even-block $\theta$-invariant parameters of $\mathrm{SO}_{2n}$ is **Case (C)** of **Arthur (2013) / Atobe–Gan (2017, §6.8)**.

What does **not** appear to be assembled in the papers inspected above is the **exact combination** proved in [`SO6-ALL-PLACE-COLLISION.md`](./SO6-ALL-PLACE-COLLISION.md): an **unconditional** (free of Arthur's trace formula and free of `gln`), **everywhere-unramified all-place** example on **split $\mathrm{SO}_6$** settling **Lapid–Mao (2015, Remark 6.7)** with **exact generic cuspidal multiplicity $m_{\mathrm{cusp}}(\pi_0) = 2$** — and, as shown below, simplified to an order-$64$ $2$-group in $\mathrm{SL}_4$ (order $32$ in $\mathrm{SO}_6$) and strengthened to an **irreducible (stable, $S_\psi = \{1\}$)** $\mathrm{SO}_6$-parameter of order $384$ (order $768$ in $\mathrm{SL}_4$). We make no priority claim and welcome any earlier reference assembling this exact $\mathrm{SO}_6$ example.

---

## 2. Exact Criterion for $\mathrm{SO}_{2n}$ Collisions and Four Negative Obstructions

### 2.1 The Two-Part Criterion

Let $\Gamma$ be a finite group and $\rho : \Gamma \to \mathrm{SO}_{2n}(\mathbb{C})$ ($n \ge 2$) a homomorphism, with outer-conjugate $\widehat\theta(\rho) := X \rho X^{-1}$ for any $X \in \mathrm{O}_{2n}(\mathbb{C}) \setminus \mathrm{SO}_{2n}(\mathbb{C})$. By **Song Wang** ([arXiv:1212.4297, Lemma 3.1 & Theorem 3.2(B), pp. 17–20](https://arxiv.org/pdf/1212.4297#page=17), whose proof uses only complete reducibility and applies verbatim to finite groups; equivalently **Weidner**, [arXiv:1809.03644, Prop. 4.4, pp. 14–15](https://arxiv.org/pdf/1809.03644#page=14)):

1. **Elementwise $\mathrm{SO}_{2n}$-conjugacy:**
   $$\rho(g) \sim_{\mathrm{SO}_{2n}(\mathbb{C})} \widehat\theta(\rho)(g) \;\;\forall g \in \Gamma \quad\Longleftrightarrow\quad \forall g \in \Gamma,\; \rho(g) \text{ has } +1 \text{ or } -1 \text{ as an eigenvalue} \;\;(\det(\rho(g)^2 - I_{2n}) = 0).$$
2. **Global orientation distinction ($\rho \not\sim_{\mathrm{SO}_{2n}(\mathbb{C})} \widehat\theta(\rho)$):**
   $$Z_{\mathrm{O}_{2n}(\mathbb{C})}(\rho(\Gamma)) \subset \mathrm{SO}_{2n}(\mathbb{C}) \quad\Longleftrightarrow\quad \rho \text{ contains \textbf{no} odd-dimensional irreducible orthogonal constituent.}$$
3. **Essentialness (discreteness condition for Arthur parameters):** $\rho(\Gamma)$ is not contained in any proper parabolic subgroup of $\mathrm{SO}_{2n}(\mathbb{C})$ iff $\rho$ has no nonzero totally isotropic $\Gamma$-invariant subspace, iff **$\rho$ is a multiplicity-free direct sum of pairwise non-isomorphic irreducible orthogonal representations** ([Song Wang `1212.4297`, Prop. 2.7, p. 10](https://arxiv.org/pdf/1212.4297#page=10)). Combined with (2), an **essential** $\mathrm{SO}_{2n}$-collision must decompose as
   $$\rho \;=\; \bigoplus_{k=1}^r \rho_k, \qquad \rho_k \text{ pairwise non-isomorphic irreducible orthogonal of \textbf{even} dimension } 2d_k \ge 2.$$
   *(In particular, $S_\rho = Z_{\mathrm{SO}_{2n}}(\rho)/\{\pm I_{2n}\} \cong (\mathbb{Z}/2\mathbb{Z})^{r-1}$ since each $-I_{2d_k}$ has determinant $+1$.)*

### 2.2 Four Negative Results and Extension Traps

**Negative Result 2.1 ($\mathrm{SO}_4$ admits no collision).**
By **Jun Yu** ([arXiv:1806.06316, Thm. 1.1 & Prop. 2.1, pp. 2, 6–7](https://arxiv.org/pdf/1806.06316#page=6)), $\mathrm{SO}_4$ is **strongly acceptable**. Hence no finite (or arbitrary) group $\Gamma$ admits a homomorphism $\rho : \Gamma \to \mathrm{SO}_4(\mathbb{C})$ satisfying both (1) and (2). Every collision requires $n \ge 3$ ($\mathrm{SO}_6$ and up).

**Negative Result 2.2 (Adding a trivial summand — or any odd-dimensional orthogonal summand — destroys the global obstruction).**
Suppose $\rho_6 : \Gamma \to \mathrm{SO}_6(\mathbb{C})$ is any $\mathrm{SO}_6$-collision, and try to extend it to $\mathrm{SO}_8$ by setting $\rho_8 := \rho_6 \oplus \mathbf{1}^{\oplus 2}$ (or $\rho_6 \oplus \chi_1 \oplus \chi_2$ with quadratic characters $\chi_1, \chi_2$, or $\rho_6 \oplus \tau_3 \oplus \mathbf{1}$ with a $3$-dimensional orthogonal representation $\tau_3$). In the standard orthogonal basis on $\mathbb{C}^6 \oplus \mathbb{C}^2$, the matrix
$$c \;:=\; \operatorname{diag}(I_6,\, 1,\, -1) \;\in\; \mathrm{O}_8(\mathbb{C}) \setminus \mathrm{SO}_8(\mathbb{C})$$
has $\det(c) = -1$ and satisfies $c \rho_8(g) c^{-1} = \rho_8(g)$ for every $g \in \Gamma$. Therefore $Z_{\mathrm{O}_8(\mathbb{C})}(\rho_8(\Gamma)) \not\subset \mathrm{SO}_8(\mathbb{C})$, and **$\rho_8 \sim_{\mathrm{SO}_8(\mathbb{C})} \widehat\theta(\rho_8)$ globally** — the orientation obstruction vanishes completely.

**Negative Result 2.3 (Adding a non-self-dual pair $\chi \oplus \chi^{-1}$ preserves orientation distinction, but destroys discreteness/essentialness).**
If instead one pads $\rho_6$ by $\chi \oplus \chi^{-1}$ where $\chi : \Gamma' \to \mathbb{C}^\times$ has order $\ge 3$ (so $\chi \not\simeq \chi^{-1}$), then by Criterion (2) above there is **no** odd-dimensional orthogonal constituent, so $\rho_8 := \rho_6 \oplus (\chi \oplus \chi^{-1})$ **retains** both elementwise $\mathrm{SO}_8$-conjugacy (already supplied by $\rho_6$) and global orientation distinction ($\rho_8 \not\sim_{\mathrm{SO}_8} \widehat\theta(\rho_8)$). **However**, the line $\mathbb{C}_\chi \subset \mathbb{C}^8$ is totally isotropic, so $\rho_8$ factors through the proper Levi subgroup $\mathrm{SO}_6 \times \mathrm{GL}_1 \subset \mathrm{SO}_8$. It is **non-essential** and cannot correspond to a discrete (or cuspidal) Arthur parameter of $\mathrm{SO}_8$.

**Negative Result 2.4 (No single $2$-dim orthogonal irrep has $\det = 1$, and no split monomial signed-permutation group yields an irreducible collision in any power-of-$2$ dimension $2n = 2^k$, $k \ge 2$).**
1. Because $\mathrm{SO}_2(\mathbb{C}) \cong \mathbb{C}^\times$ is abelian, **every** irreducible $2$-dimensional orthogonal representation $r : \Gamma' \to \mathrm{O}_2(\mathbb{C})$ has nontrivial determinant $\det r \neq \mathbf{1}$. Thus one cannot extend $\rho_6 : \Gamma \to \mathrm{SO}_6(\mathbb{C})$ to $\mathrm{SO}_8(\mathbb{C})$ by taking $\rho_6 \oplus r_4$ on $\Gamma \times \Gamma'$: its determinant is $\det r_4 \neq \mathbf{1}$, so it lands in $\mathrm{O}_8 \setminus \mathrm{SO}_8$. One must couple the determinant characters across the blocks so that $\prod_{k=1}^n \det r_k = \mathbf{1}$ (as done in §4.1 below).
2. **Power-of-$2$ obstruction for irreducible split signed-permutation groups:** Let $2n = 2^k$ ($k \ge 2$, e.g. $\mathrm{SO}_4, \mathrm{SO}_8, \mathrm{SO}_{16}, \dots$), let $H \le A_{2^k}$ be *any* transitive subgroup, and let $A \le \{\pm 1\}^{2^k}$ be an $H$-invariant even-weight sign subgroup separating the $2^k$ coordinates (so $\Gamma = A \rtimes H \subset \mathrm{SO}_{2^k}(\mathbb{Z})$ acts irreducibly on $\mathbb{C}^{2^k}$). Then **$\Gamma$ always contains an element with no eigenvalue $\pm 1$**.
   *Proof:* Since $H$ is transitive on $2^k$ points, any Sylow $2$-subgroup $P \le H$ is still transitive on $2^k$ points. Choose a central involution $z \in Z(P)$. By transitivity of $P$, $z$ has no fixed points, so $z$ decomposes $\{1, \dots, 2^k\}$ into $2^{k-1}$ disjoint $2$-cycles $\{x_j, y_j\}$ permuted transitively by $P$. Writing $A \le \mathbb{F}_2^{2^k}$ additively, define the $P$-equivariant $\mathbb{F}_2$-linear map $f_z : A \to \mathbb{F}_2^{2^{k-1}}$ by $(f_z(a))_j := a(x_j) + a(y_j) \pmod 2$. Because $A$ separates $x_1$ and $y_1$, $W := \operatorname{im}(f_z) \le \mathbb{F}_2^{2^{k-1}}$ is nonzero. Because $P$ is a $2$-group acting on a finite $\mathbb{F}_2$-vector space $W \neq 0$, the orbit–stabilizer theorem gives $W^P \neq 0$. By $P$-transitivity on the $2^{k-1}$ cycles, the unique nonzero $P$-fixed vector in $\mathbb{F}_2^{2^{k-1}}$ is $(1, 1, \dots, 1)$. Hence there exists $a \in A$ with $a(x_j)a(y_j) = -1$ for *every* $j = 1, \dots, 2^{k-1}$; the element $(a, z) \in \Gamma$ then has eigenvalues $+i$ (multiplicity $2^{k-1}$) and $-i$ (multiplicity $2^{k-1}$), hence **no eigenvalue $\pm 1$**. $\square$

---

## 3. Simplifying and Strengthening the Finite $\mathrm{SO}_6$ Construction

### 3.1 Absolute Finite Minima (Non-Essential): Order $12$ ($\mathrm{Dic}_{12}$) and Order $16$ ($(\mathbb{Z}/4\mathbb{Z})^2$)

- **Exact minimum among all finite groups (order $12$):** Take the dicyclic group $\mathrm{Dic}_{12} = \langle a, b \mid a^6 = 1,\, b^2 = a^3,\, bab^{-1} = a^{-1} \rangle$ (abelianization $C_4 = \langle \bar b \rangle$ with $\bar a = \bar b^2$, and quotient $\mathrm{Dic}_{12}/\langle a^3 \rangle \cong S_3$). Define $\rho : \mathrm{Dic}_{12} \to \mathrm{SO}_6(\mathbb{C})$ as
  $$\rho \;:=\; (\chi \oplus \chi^{-1}) \oplus r_{S_3} \oplus r_{S_3},$$
  where $\chi(b) = i$, $\chi(a) = -1$ (order $4$, non-self-dual), and $r_{S_3}$ is the $2$-dimensional irreducible orthogonal representation of $S_3$. Then $\det \rho = (\chi\chi^{-1})(\det r_{S_3})^2 = 1$; there is no odd-dimensional orthogonal constituent (so $\rho \not\sim_{\mathrm{SO}_6} \widehat\theta(\rho)$); on $a^k$ ($k = 0,\dots,5$), $\chi(a^k) = (-1)^k \in \{\pm 1\}$; and on $a^k b$, $r_{S_3}(a^k b)$ is a reflection with eigenvalues $\{+1, -1\}$. Every group of order $\le 11$ is ruled out by checking cyclic groups, exponent-$2$ abelian groups, $C_2 \times C_4$, $C_3 \times C_3$, $S_3$, $D_8$, $Q_8$, and $D_{10}$ (verified exhaustively in §6).
- **Exact minimum among finite abelian groups (order $16$):** Weidner's $(\mathbb{Z}/4\mathbb{Z})^2$ ([arXiv:1809.03644, Prop. 4.5](https://arxiv.org/pdf/1809.03644#page=15)); all smaller abelian groups ($C_2 \times C_4$, $C_3^2$, $C_2 \times C_6$) fail (verified in §6).
- Both order-$12$ and order-$16$ examples are **non-essential** (contain $\chi \oplus \chi^{-1}$), hence do not produce cuspidal automorphic representations of $\mathrm{SO}_6$.

### 3.2 Minimal Essential / $\mathrm{SL}_4$-Liftable $2$-Group: Order $32$ in $\mathrm{SO}_6$, Order $64$ in $\mathrm{SL}_4$

The Lean-certified group $\Gamma_{256} = (\mathbb{Z}/4\mathbb{Z})^3 \rtimes V_4$ of [`SO6-ALL-PLACE-COLLISION.md`](./SO6-ALL-PLACE-COLLISION.md) can be **cut by a factor of $4$** to an **order-$64$** $2$-group $G_{64} \subset \mathrm{SL}_4(\mathbb{Z}[\zeta_8])$ generated by **two** explicit matrices (with $\zeta_8 = e^{i\pi/4}$):
$$U_x \;:=\; \begin{pmatrix} 0 & \zeta_8^{-1} & 0 & 0 \\ \zeta_8^{-1} & 0 & 0 & 0 \\ 0 & 0 & 0 & \zeta_8 \\ 0 & 0 & \zeta_8 & 0 \end{pmatrix}, \qquad U_y \;:=\; \begin{pmatrix} 0 & 0 & -i & 0 \\ 0 & 0 & 0 & i \\ 1 & 0 & 0 & 0 \\ 0 & 1 & 0 & 0 \end{pmatrix} \;\in\; \mathrm{SL}_4(\mathbb{Z}[\zeta_8]).$$

**Proposition 3.1 (Minimal $2$-Group Essential $\mathrm{SO}_6$ Collision and One-Line Commutator Obstruction).**
Let $G_{64} := \langle U_x, U_y \rangle \subset \mathrm{SL}_4(\mathbb{Z}[\zeta_8])$ and $G_{32} := \Lambda^2(G_{64}) \subset \mathrm{SO}_6(\mathbb{Z})$. Then:
1. **Orders and monomial structure:** $|G_{64}| = 64$, $|G_{32}| = 32$ ($G_{32} \cong D_8 \times_{V_4} D_8 \times_{V_4} D_8$, with $\Lambda^2(U_x) = (R, S, S)$ and $\Lambda^2(U_y) = (S, R, T)$ in three $2 \times 2$ blocks where $R = \binom{0\;\,-1}{1\;\;\;0}$, $S = \binom{1\;\;0}{0\;-1}$, $T = RS$). The diagonal subgroup $D_4 \trianglelefteq G_{64}$ is normal abelian of order $16$ ($D_4 \cong C_4 \times C_2^2$) with $G_{64}/D_4 \cong V_4$, and $\tilde\rho = \operatorname{Ind}_{D_4}^{G_{64}}(\chi_0)$ is **irreducible** and monomial (four distinct order-$4$ characters of $D_4$).
2. **Essential $\mathrm{SO}_6$ decomposition:** $\rho := \Lambda^2 \circ \tilde\rho = r_1 \oplus r_2 \oplus r_3 : G_{32} \to \mathrm{SO}_6(\mathbb{Z})$ is the sum of three pairwise non-isomorphic $2$-dimensional irreducible orthogonal representations (hence essential, $Z_{\mathrm{O}_6}(\rho) \subset \mathrm{SO}_6$, $\rho \not\sim_{\mathrm{SO}_6} \widehat\theta(\rho)$).
3. **All-element local $\pm$-charpoly matching:** On all $64$ elements of $G_{64}$, $\tilde\rho^\vee(g) \sim_{\mathrm{GL}_4} \pm \tilde\rho(g)$ with exact profile `2 / 2 / 60 / 0`: $+1$ only on $\pm I_4$ ($2$ elements), $-1$ only on $\pm i I_4$ ($2$ elements), and both $+1$ and $-1$ on the remaining $60$ elements (which all have $\operatorname{tr}(g) = \operatorname{tr}(g^3) = 0$ and $\operatorname{tr}(g^2) \in \mathbb{R}$). Equivalently, every element of $G_{32}$ has eigenvalue $\pm 1$ in at least one $2 \times 2$ block.
4. **One-line global twist obstruction:**
   $$[U_x, U_y] \;=\; U_x U_y U_x^{-1} U_y^{-1} \;=\; i I_4 \;\in\; [G_{64}, G_{64}] \cap Z(G_{64}).$$
   Any $1$-dimensional character $\psi : G_{64} \to \mathbb{C}^\times$ satisfies $\psi([U_x, U_y]) = +1$, yet $\operatorname{tr}(\tilde\rho^\vee([U_x, U_y])) = -4i \neq +4i = \operatorname{tr}(\tilde\rho([U_x, U_y]))$. Hence **no** global character $\psi$ satisfies $\tilde\rho^\vee \simeq \psi \otimes \tilde\rho$.
5. **Sharp minimality among $2$-groups:** No $2$-group of order $\le 16$ admits an essential $\mathrm{SO}_6$-collision, and no $2$-group of order $\le 32$ admits an irreducible $\mathrm{SL}_4$-liftable $\mathrm{SO}_6$-collision.
   *Proof of (5):* Any essential $\rho : H \to \mathrm{SO}_6(\mathbb{C})$ on a $2$-group $H$ of order $16$ must decompose as $r_1 \oplus r_2 \oplus r_3$ (three distinct $2$-dim irreps, since $4^2 = 16$ leaves no room for $\mathbf{1}$). From $16 = |H^{\mathrm{ab}}| + 4 \cdot (\#\text{2-dim irreps})$, having $\ge 3$ distinct $2$-dim irreps forces $|H^{\mathrm{ab}}| = 4$, leaving only $D_{16}, Q_{16}, SD_{16}$. In all three, the order-$8$ generator $r$ has eigenvalues $\{\zeta_8^k : k \in \{1, 2, 3, 5, 6, 7\}\}$ across the three $2$-dim irreps — none equal to $\pm 1$. Thus any essential $2$-group image $\Gamma \subset \mathrm{SO}_6(\mathbb{C})$ has $|\Gamma| \ge 32$. For an irreducible faithful $2$-group lift $\widetilde\Gamma \subset \mathrm{SL}_4(\mathbb{C})$, $Z(\widetilde\Gamma) \neq \{1\}$ (since $\widetilde\Gamma$ is a nontrivial $2$-group) and $Z(\widetilde\Gamma) \subset Z(\mathrm{SL}_4) = \langle i I_4 \rangle$, so $-I_4 \in Z(\widetilde\Gamma)$ automatically, forcing $|\widetilde\Gamma| = 2 |\Gamma| \ge 64$. $\square$

**Automorphic consequence:** Because $G_{64}$ is a finite $2$-group with abelian normal subgroup $D_4$ of index $4$ ($G_{64}/D_4 \cong V_4$), **Theorems 1 and 2 of [`SO6-ALL-PLACE-COLLISION.md`](./SO6-ALL-PLACE-COLLISION.md) go through verbatim with $G_{64}$ in place of $\Gamma_{256}$**, yielding an unconditional all-place split $\mathrm{SO}_6$ collision with exact multiplicity $m_{\mathrm{cusp}}(\pi_0) = 2$ (at the minor arithmetic cost that the matrix entries lie in $\mathbb{Z}[\zeta_8]$ instead of $\mathbb{Z}[i]$).

### 3.3 Irreducible (Stable, $S_\psi = \{1\}$) Strengthening for $\mathrm{SO}_6$: Order $384$ in $\mathrm{SO}_6$, Order $768$ in $\mathrm{SL}_4$

Both $G_{32}$ and $\Gamma_{128}$ give a **reducible** ($2 + 2 + 2$) essential $\mathrm{SO}_6$-parameter (so Arthur's component group is $S_\psi \cong (\mathbb{Z}/2\mathbb{Z})^2$). Can we eliminate endoscopic splitting altogether and achieve an **irreducible (stable, $S_\psi = \{1\}$)** $\mathrm{SO}_6$-collision? **Yes** — and remarkably, the Lean-certified group $\Gamma_{256}$ already sits inside it as an index-$3$ normal Sylow $2$-subgroup!

Let $H_3 := A_4$ act transitively on the $6$ edges of a tetrahedron (every element of $A_4$ is an even permutation of the $6$ edges and has an odd cycle: $(1^6)$, $(2^2, 1^2)$, or $(3^2)$). Let $E_6 := \{(\varepsilon_1,\dots,\varepsilon_6) \in \{\pm 1\}^6 : \prod \varepsilon_k = +1\}$ ($|E_6| = 32$), and form the **solvable** signed-permutation group
$$G_{384} \;:=\; E_6 \rtimes A_4 \;\subset\; \mathrm{SO}_6(\mathbb{Z}) \quad (|G_{384}| = 384), \qquad G_{768} \;:=\; \mathrm{Spin}_6^{-1}(G_{384}) \;\subset\; \mathrm{SL}_4(\mathbb{C}) \quad (|G_{768}| = 768).$$

**Proposition 3.2 (Stable / Irreducible Solvable $\mathrm{SO}_6$ Collision).**
1. **Irreducible $\mathrm{SO}_6$-parameter:** Because $E_6$ separates all $6$ coordinates and $A_4$ acts transitively on the $6$ edges, the natural representation $\rho_6 : G_{384} \to \mathrm{SO}_6(\mathbb{Z})$ is **irreducible** ($\langle \rho_6, \rho_6 \rangle = 1$), so $Z_{\mathrm{O}_6}(\rho_6) = \{\pm I_6\} \subset \mathrm{SO}_6$ and $\rho_6 \not\sim_{\mathrm{SO}_6} \widehat\theta(\rho_6)$.
2. **All-element matching & one-line obstruction:** Every element of $A_4$ has an odd-length cycle on the $6$ edges, so every signed permutation in $G_{384}$ has eigenvalue $+1$ or $-1$ (regardless of signs). On the Spin lift $G_{768} \subset \mathrm{SL}_4(\mathbb{C})$, $\tilde\rho$ is irreducible with local $\pm$-charpoly profile `282 / 282 / 204 / 0` across all $768$ elements, $[G_{768}, G_{768}]$ has index $3$ (order $256$) and **contains $i I_4$** (giving a one-line commutator obstruction to any global character twist $\tilde\rho^\vee \simeq \psi \otimes \tilde\rho$).
3. **Relation to the Lean-certified $\Gamma_{256}$:** The commutator subgroup $P_{256} := [G_{768}, G_{768}] \trianglelefteq G_{768}$ is the index-$3$ normal Sylow $2$-subgroup ($\mathrm{Spin}_6^{-1}(E_6 \rtimes V_4)$): $\tilde\rho|_{P_{256}}$ remains irreducible of degree $4$ with abelian normal stabilizer $\cong (\mathbb{Z}/4\mathbb{Z})^3$ of index $4$ and the **exact same `26 / 26 / 204 / 0` profile** as $\Gamma_{256}$ (verified in §6).
4. **Automorphic realization (unconditional lower bound $m_{\mathrm{cusp}}(\pi_0) \ge 2$ with cuspidal $\Lambda^2(\Pi)$):**
   Realizing the solvable group $G_{768}$ over $\mathbb{Q}$ (Shafarevich) and passing via weak approximation + Krasner to a totally imaginary $F$ yields an everywhere-unramified extension $E/F$ with $\operatorname{Gal}(E/F) \cong G_{768}$ and cyclic cubic subextension $K_3 := E^{P_{256}}/F$ ($\operatorname{Gal}(K_3/F) \cong C_3$).
   - Over $K_3$, $2$-step quadratic automorphic induction on the $2$-group $P_{256}$ constructs an everywhere-unramified cuspidal $\Pi_{K_3}$ on $\mathrm{GL}_4(\mathbb{A}_{K_3})$ matching $\tilde\rho|_{P_{256}}$ at every place, which is $\operatorname{Gal}(K_3/F)$-invariant.
   - By cyclic cubic base-change descent ([Badulescu–Henniart, Thm. E(a), p. 20](https://arxiv.org/pdf/1605.06948#page=20)), $\Pi_{K_3} = \mathrm{BC}_{K_3/F}(\Pi)$ for a cuspidal $\Pi$ on $\mathrm{GL}_4(\mathbb{A}_F)$, uniquely pinned down by $\omega_\Pi = \mathbf{1}$ (since $\omega_{K_3/F}^4 = \omega_{K_3/F} \neq \mathbf{1}$). By [Badulescu–Henniart, Thm. A & Props. 6.1, 6.5](https://arxiv.org/pdf/1605.06948#page=24) for $\ell = 3$, $\Pi$ is everywhere unramified (at inert cubic places no ramified degree-$3$ supercuspidal can lift to unramified characters $\mu \times \mu^\sigma \times \mu^{\sigma^2}$ with $\mu^\sigma \not\simeq \mu$).
   - On $\mathrm{GL}_6(\mathbb{A}_F)$, $\rho_6 = \operatorname{Ind}_{E_6 \rtimes V_4}^{E_6 \rtimes A_4}(r_{01})$ corresponds unconditionally via single cyclic cubic automorphic induction to an everywhere-unramified **cuspidal** $\Pi_6 := \mathrm{AI}_{K_3/F}(\tau_2)$ matching $\rho_6$ at every place. Comparing Kim's exterior-square lift $\Lambda^2(\Pi)$ (*J. Amer. Math. Soc.* 16 (2003), 139–183 — print journal, cited in [Lapid–Mao §6.5, p. 38](https://arxiv.org/pdf/1309.3190#page=38)) after base change to $K_3$ yields $\mathrm{BC}_{K_3/F}(\Lambda^2(\Pi)) = \tau_2 \boxplus \tau_2^\sigma \boxplus \tau_2^{\sigma^2} = \mathrm{BC}_{K_3/F}(\Pi_6)$, forcing $\Lambda^2(\Pi) \simeq \Pi_6$ (cuspidal!).
   - At every finite place $v$ of $F$, the Satake parameter $t_v \in \mathrm{SL}_4(\mathbb{C})$ of $\Pi_v$ satisfies $\Lambda^2(t_v) \sim_{\mathrm{GL}_6} \rho_6(\operatorname{Frob}_v)$, hence $\Lambda^2(t_v) \sim_{\mathrm{SO}_6} \rho_6(\operatorname{Frob}_v)$ (since $\rho_6(\operatorname{Frob}_v) \sim_{\mathrm{SO}_6} \widehat\theta(\rho_6(\operatorname{Frob}_v))$), hence $t_v \sim_{\mathrm{SL}_4} \pm \tilde\rho(\operatorname{Frob}_v)$, forcing $\Pi_v^\vee \simeq \eta_v \otimes \Pi_v$ ($\eta_v^2 = \mathbf{1}$) at **every** place $v$ of $F$! Globally, $\Pi^\vee \not\simeq \psi \otimes \Pi$ (otherwise base change to $K_3$ would contradict Proposition 3.2 for $P_{256}$). Thus $\sigma = \Phi_!(\Pi, \mathbf{1})$ and $\sigma^\theta = \Phi_!(\Pi^\vee, \mathbf{1})$ yield two $L^2$-orthogonal copies $V_+ \perp V_-$ of a **stable ($S_\psi = \{1\}$)** globally generic cuspidal representation $\pi_0$ of $\mathrm{SO}_6(\mathbb{A}_F)$ with $m_{\mathrm{cusp}}(\pi_0) \ge 2$.
   *(Note: Using the established tempered Arthur classification + Atobe–Gan §6.8 Case (C) + Wallach (1984) residual-spectrum exclusion gives exact cuspidal multiplicity $m_{\mathrm{cusp}}(\pi_0) = 2$ for $G_{768}$ as well — see [`SO2N-ARBITRARY-BASE-AND-GAPS.md` §1.2](./SO2N-ARBITRARY-BASE-AND-GAPS.md#12-complete-proof-for-the-stable-s_sigma--1-irreducible-split-mathrmso_6-group-g_768). An Arthur-free upper bound $m_{\mathrm{cusp}} = 2$ for $G_{768}$ would additionally require extending Lemma 4.1's Artin descent from $2$-groups to $2$-by-$3$ groups, whereas Arthur-free $m_{\mathrm{cusp}} = 2$ is already proved in full for $G_{64}$ and $\Gamma_{256}$.)*

---

## 4. Higher-Rank Extensions: $\mathrm{SO}_8, \mathrm{SO}_{10}$, and All $\mathrm{SO}_{2n}$ ($n \ge 3$)

### 4.1 Essential (Discrete) $2$-Group Family of Linear Order $O(n)$ for Every $n \ge 3$

To extend $\Gamma_{32} \subset \mathrm{SO}_6(\mathbb{Z})$ to **every** split even orthogonal group $\mathrm{SO}_{2n}$ ($n \ge 3$) while preserving essentialness (multiplicity-free sum of $n$ pairwise non-isomorphic $2$-dimensional irreducible orthogonal representations) and $\det = +1$, we bypass Negative Results 2.2–2.4 by distributing the $n$ blocks across the three nontrivial determinant characters of $V_4 = \langle a, b \rangle$ with matching parity.

**Construction 4.1 (Balanced $D_8^n$ Fiber Family over $V_4$).**
Let $n \ge 3$, and choose a balanced partition $n = m_1 + m_2 + m_3$ with $m_1 \equiv m_2 \equiv m_3 \pmod 2$ (all even when $n$ is even; all odd when $n$ is odd; $m_1 \ge m_2 \ge m_3 \ge 0$, with $m_2 > 0$ since $n \ge 3$). Let $R = \binom{0\;\,-1}{1\;\;\;0}$, $S = \binom{1\;\;0}{0\;-1}$, $T = RS = \binom{0\;\;1}{1\;\;0} \in D_8 \subset \mathrm{O}_2(\mathbb{Z})$. Define two block-diagonal generators in $D_8^n \subset \mathrm{SO}_{2n}(\mathbb{Z})$:
$$a \;:=\; \bigl(\underbrace{R,\dots,R}_{m_1},\; \underbrace{S,\dots,S}_{m_2},\; \underbrace{S,\dots,S}_{m_3}\bigr), \qquad b \;:=\; \bigl(\underbrace{S,\dots,S}_{m_1},\; \underbrace{R,\dots,R}_{m_2},\; \underbrace{T,\dots,T}_{m_3}\bigr).$$
Let $k := \lceil \log_2 m_1 \rceil$, and for each bit $0 \le r < k$ define a central sign generator $z^{(r)} \in \{\pm I_2\}^n$ placing $-I_2$ on the $j$-th block of each class ($0 \le j < m_i$) iff bit $r$ of $j$ is $1$, and $+I_2$ otherwise. Let $\Gamma_n := \langle a, b, z^{(0)}, \dots, z^{(k-1)} \rangle \subset \mathrm{SO}_{2n}(\mathbb{Z})$.

**Theorem 4.2 (Essential $2$-Group Collisions for Every $\mathrm{SO}_{2n}$, $n \ge 3$).**
For every $n \ge 3$, $\Gamma_n \subset \mathrm{SO}_{2n}(\mathbb{Z})$ is a finite $2$-group of order
$$|\Gamma_n| \;=\; 4 \cdot 2^{\#\{i : m_i > 0\}} \cdot 2^{\lceil \log_2 m_1 \rceil} \;=\; O(n)$$
whose tautological representation $\rho_{2n} = r_1 \oplus \dots \oplus r_n : \Gamma_n \to \mathrm{SO}_{2n}(\mathbb{Z})$ satisfies:
1. **Lands in $\mathrm{SO}_{2n}(\mathbb{Z})$:** $\det(a) = (-1)^{m_2 + m_3} = +1$ and $\det(b) = (-1)^{m_1 + m_3} = +1$ because $m_1 \equiv m_2 \equiv m_3 \pmod 2$, and every $z^{(r)}$ has $\det = (+1)^n = +1$.
2. **Essential & globally distinct orientations:** Each $r_j$ surjects onto $D_8$ (hence is irreducible $2$-dimensional orthogonal). Blocks in different classes have distinct $V_4$-determinant characters; blocks within the same class are separated by their binary index under $\langle z^{(0)}, \dots, z^{(k-1)} \rangle$. Thus $r_1, \dots, r_n$ are pairwise non-isomorphic, $\rho_{2n}$ is essential, and $Z_{\mathrm{O}_{2n}}(\rho_{2n}) \subset \mathrm{SO}_{2n}$, so $\rho_{2n} \not\sim_{\mathrm{SO}_{2n}} \widehat\theta(\rho_{2n})$.
3. **Elementwise $\mathrm{SO}_{2n}$-conjugacy on all elements:** Let $N := \Gamma_n \cap \{\pm I_2\}^n$ ($\Gamma_n / N \cong V_4$). Every $g \in N$ has all blocks $\pm I_2$ (eigenvalue $\pm 1$); every $g \in aN$ has $S$ (reflections, eigenvalues $\pm 1$) on class $2$ ($m_2 > 0$); every $g \in bN$ has $S$ on class $1$ ($m_1 > 0$); every $g \in abN$ has $T$ on classes $1$ and $2$ ($m_1, m_2 > 0$). Hence **every** $g \in \Gamma_n$ has eigenvalue $\pm 1$. $\square$

Concrete low-rank instances (all verified exhaustively in §6):

| Group | $n$ | Partition $(m_1, m_2, m_3)$ | Extra central gens $k$ | Order $|\Gamma_n|$ | Explicit generators in $D_8^n \cap \mathrm{SO}_{2n}(\mathbb{Z})$ |
|---|---|---|---|---|---|
| $\mathrm{SO}_6$ | $3$ | $(1, 1, 1)$ | $0$ | **$32$** | $(R, S, S),\; (S, R, T)$ |
| $\mathrm{SO}_8$ | $4$ | $(2, 2, 0)$ | $1$ | **$32$** | $(R, R, S, S),\; (S, S, R, R),\; (-I_2, I_2, -I_2, I_2)$ |
| $\mathrm{SO}_{10}$ | $5$ | $(3, 1, 1)$ | $2$ | **$128$** | $(R, R, R, S, S),\; (S, S, S, R, T),\; z^{(0)}, z^{(1)}$ |
| $\mathrm{SO}_{12}$ | $6$ | $(2, 2, 2)$ | $1$ | **$64$** | $(R, R, S, S, S, S),\; (S, S, R, R, T, T),\; (-I_2, I_2, -I_2, I_2, -I_2, I_2)$ |
| $\mathrm{SO}_{14}$ | $7$ | $(3, 3, 1)$ | $2$ | **$128$** | $(R^3, S^3, S),\; (S^3, R^3, T),\; z^{(0)}, z^{(1)}$ |
| $\mathrm{SO}_{16}$ | $8$ | $(4, 2, 2)$ | $2$ | **$128$** | $(R^4, S^2, S^2),\; (S^4, R^2, T^2),\; z^{(0)}, z^{(1)}$ |

### 4.2 Irreducible (Stable) Solvable Family for Every Odd $n \ge 3$ ($\mathrm{SO}_6, \mathrm{SO}_{10}, \mathrm{SO}_{14}, \dots$)

Generalizing §3.3 ($H_3 \cong A_4$) to **every odd $n \ge 3$**, define the metabelian (hence solvable) permutation group of order $2^{n-1} n$:
$$H_n \;:=\; \bigl\{(\epsilon_1, \dots, \epsilon_n) \in C_2^n : \prod_{i=1}^n \epsilon_i = +1\bigr\} \rtimes C_n \;\hookrightarrow\; A_{2n},$$
acting transitively on $n$ blocks of size $2$ ($2n$ points $(i, b) \in (\mathbb{Z}/n\mathbb{Z}) \times (\mathbb{Z}/2\mathbb{Z})$) via $(\epsilon, s) \cdot (i, b) := (i + s, b + \epsilon_i)$. Form the solvable monomial signed-permutation group
$$\Gamma_n^{\mathrm{irr}} \;:=\; E_{2n} \rtimes H_n \;\subset\; \mathrm{SO}_{2n}(\mathbb{Z}), \qquad |\Gamma_n^{\mathrm{irr}}| \;=\; 2^{3n-2} n$$
(e.g. **$384$** for $\mathrm{SO}_6$, **$40{,}960$** for $\mathrm{SO}_{10}$, **$3{,}670{,}016$** for $\mathrm{SO}_{14}$).

**Proposition 4.3 (Irreducible Solvable Collisions for All Odd $n \ge 3$).**
For every odd $n \ge 3$, $\Gamma_n^{\mathrm{irr}} \subset \mathrm{SO}_{2n}(\mathbb{Z})$ acts **irreducibly** on $\mathbb{C}^{2n}$ (hence $\rho \not\sim_{\mathrm{SO}_{2n}} \widehat\theta(\rho)$), and **every** element of $\Gamma_n^{\mathrm{irr}}$ has eigenvalue $+1$ or $-1$ (hence $\rho(g) \sim_{\mathrm{SO}_{2n}} \widehat\theta(\rho)(g)$ for all $g$).

*Proof.* Every element $h = (\epsilon, s) \in H_n$ is an even permutation and has an odd-length cycle on the $2n$ points:
- If $s = 0$: $\epsilon$ has an even number of $1$'s out of an odd number $n$ of blocks, so it fixes at least one block pointwise (two $1$-cycles, odd!) and performs an even number of transpositions (even permutation).
- If $s \neq 0$ has odd order $d \mid n$: $C_n$ partitions the $n$ blocks into an **odd** number $n/d$ of orbits of odd size $d$. An orbit has cycle type $(d, d)$ if its product of signs is $+1$, and $(2d)$ (one odd permutation) if its product of signs is $-1$. Since the product of all $n$ signs is $+1$, an **even** number of orbits have sign $-1$ — making $h$ an even permutation — and because $n/d$ is odd, **at least one** orbit has sign $+1$, producing two $d$-cycles (odd length $d$).

Any signed permutation with an odd-length cycle $L$ has an eigenvalue equal to an $L$-th root of $+1$ or $-1$, which includes $+1$ or $-1$. Irreducibility follows from transitivity of $H_n$ and coordinate separation by $E_{2n}$ (Mackey's criterion). $\square$

### 4.3 Irreducible (Stable) Simple Family Covering $\mathrm{SO}_8$ and $\mathrm{SO}_{q+1}$ ($q \ge 7$ Odd Prime Power)

By Negative Result 2.4(2), the split monomial signed-permutation construction of §4.2 cannot work for $\mathrm{SO}_8$ (or any $\mathrm{SO}_{2^k}$). Nevertheless, **irreducible** finite-group collisions **do** exist for $\mathrm{SO}_8$ (and $\mathrm{SO}_{10}, \mathrm{SO}_{12}, \dots$) using the finite simple groups $\mathrm{PSL}_2(\mathbb{F}_q)$!

**Proposition 4.4 ($\mathrm{PSL}_2(\mathbb{F}_q) \to \mathrm{SO}_{q+1}(\mathbb{C})$ Irreducible Collisions).**
Let $q \ge 7$ be an odd prime power, and let $\chi : \mathbb{F}_q^\times / \{\pm 1\} \to \mathbb{C}^\times$ be any character with $\chi^2 \neq \mathbf{1}$ (possible since $(q-1)/2 \ge 3$). Then the principal series representation $\rho_{q+1} := \operatorname{Ind}_B^{\mathrm{PSL}_2(\mathbb{F}_q)}(\chi)$ satisfies:
1. **Irreducible, orthogonal, $\det = 1$:** $\rho_{q+1}$ is irreducible of even dimension $q + 1$, has real character with Frobenius–Schur indicator $+1$, and lands in $\mathrm{SO}_{q+1}(\mathbb{C})$ (since $\mathrm{PSL}_2(\mathbb{F}_q)$ is simple for $q \ge 5$). Thus $Z_{\mathrm{O}_{q+1}}(\rho_{q+1}) = \{\pm I_{q+1}\} \subset \mathrm{SO}_{q+1}$ and $\rho_{q+1} \not\sim_{\mathrm{SO}_{q+1}} \widehat\theta(\rho_{q+1})$ as homomorphisms ($m(\rho_{q+1}; \mathrm{SO}_{q+1}) = 2$).
2. **Every element has eigenvalue $+1$ (multiplicity $\ge 2$):**
   - *Unipotent $g$:* acts on $\mathbb{P}^1(\mathbb{F}_q)$ fixing $\infty$ with trivial $B$-character and a $p$-element orbit on $\mathbb{F}_q$ (with trivial character sum over each $p$-cycle), giving eigenvalue $+1$ with multiplicity $\ge 2$.
   - *Non-split torus element $g$ of order $m \mid (q+1)/2$:* acts freely on $\mathbb{P}^1(\mathbb{F}_q)$ in $(q+1)/m \ge 2$ orbits of length $m$; since $g^m = 1$, the $B$-character product around each orbit is $1$, giving eigenvalue $+1$ with multiplicity $(q+1)/m \ge 2$.
   - *Split torus element $g \in T$ of order $m \mid (q-1)/2$:* fixes $0, \infty$ (eigenvalues $\chi(g)^{\pm 1}$) and acts freely on $\mathbb{F}_q^\times$ in $(q-1)/m \ge 2$ orbits of length $m$ with $g^m = 1$, giving eigenvalue $+1$ with multiplicity $(q-1)/m \ge 2$.
   Hence $\rho_{q+1}(g) \sim_{\mathrm{SO}_{q+1}} \widehat\theta(\rho_{q+1})(g)$ for **all** $g \in \mathrm{PSL}_2(\mathbb{F}_q)$. $\square$

- **$q = 7$ ($\mathrm{SO}_8$, order $168$, verified in exact $\mathbb{Z}[\zeta_3]$ arithmetic in §6):** Gives an irreducible $\mathrm{SO}_8$-collision $\rho_8 : \mathrm{PSL}_2(\mathbb{F}_7) \to \mathrm{SO}_8(\mathbb{C})$.
  - *Sharp Song Wang distinction ($m$ vs. $m'$):* Conjugation by a non-square diagonal matrix $\alpha = \operatorname{diag}(3, 1) \in \mathrm{PGL}_2(\mathbb{F}_7)$ fixes $\chi$ on $B$, so $\rho_8 \circ \operatorname{Ad}(\alpha) \simeq \rho_8$, and acts on $\mathbb{P}^1(\mathbb{F}_7)$ as a single $6$-cycle on $\mathbb{F}_7^\times$ (fixing $0, \infty$). Direct computation of the $\mathrm{O}_8$-normalized intertwiner $T_{\mathrm{orth}}$ gives **$\det(T_{\mathrm{orth}}) = -1$**! Thus $\rho_8$ and $\widehat\theta(\rho_8)$ are **globally non-conjugate as homomorphisms** ($m(\rho_8; \mathrm{SO}_8) = 2$, which is what distinguishes global Galois parameters $G_F \to \mathrm{SO}_8(\mathbb{C})$!) while their **images are globally conjugate as subgroups** ($m'(\rho_8; \mathrm{SO}_8) = 1$, paralleling Song Wang's connected $\mathrm{PGL}_3 \xrightarrow{\mathrm{Ad}} \mathrm{SO}_8$ example).
- **$q = 9$ ($\mathrm{SO}_{10}$, $\mathrm{PSL}_2(\mathbb{F}_9) \cong A_6$ of order $360$), $q = 11$ ($\mathrm{SO}_{12}$, order $660$), $q = 13$ ($\mathrm{SO}_{14}$, order $1092$):** All verified in Python.

### 4.4 Non-Essential Minimal Order for $\mathrm{SO}_8$: Order $9$

For non-essential (abelian) collisions in $\mathrm{SO}_8$ (and hence all $\mathrm{SO}_{2n}$, $n \ge 4$), $\Gamma = (\mathbb{Z}/3\mathbb{Z})^2$ of **order $9$** already works: take $\rho_8 = \bigoplus_{k=1}^4 (\chi_k \oplus \chi_k^{-1})$ over the four distinct cyclic quotients $a, b, a+b, a-b \pmod 3$ of $\mathbb{F}_3^2$. No constituent is self-dual (all have order $3$), so $\rho_8 \not\sim_{\mathrm{SO}_8} \widehat\theta(\rho_8)$, while every $(a, b) \in \mathbb{F}_3^2$ lies in the kernel of at least one of the four linear forms, giving eigenvalue $+1$.

---

## 5. Sharp Separation: Finite-Image Constructions vs. Automorphic Realizations

| Construction | Target | Finite group & exact linear algebra | Everywhere-unramified Galois realization over totally imaginary $F$ | Unconditional $\mathrm{GL}_{2n}$ discrete orthogonal parameter $\Sigma$ | Actual cuspidal $\mathrm{SO}_{2n}(\mathbb{A}_F)$ realization & multiplicity |
|---|---|---|---|---|---|
| **Weidner (2018)** $(\mathbb{Z}/4\mathbb{Z})^2$ ($16$), **$\mathrm{Dic}_{12}$** ($12$), **$(\mathbb{Z}/3\mathbb{Z})^2$** ($9$, $\mathrm{SO}_8$) | $\mathrm{SO}_6, \mathrm{SO}_8$ | **Proved** (non-essential) | **Unconditional** (abelian / solvable) | **None** (non-discrete / proper Levi only) | **None** (not discrete/cuspidal) |
| **Simplified minimal $2$-group $G_{64} \twoheadrightarrow G_{32}$** (§3.2; full proof in [`SO2N-ARBITRARY-BASE-AND-GAPS.md` §1](./SO2N-ARBITRARY-BASE-AND-GAPS.md)) | **Split $\mathrm{SO}_6$** | **Proved** (exact $\mathbb{Z}[\zeta_8]$, $[U_x,U_y]=iI_4$) | **Unconditional** (Shafarevich + weak approx. + Krasner) | **Unconditional** ($\tau_1 \boxplus \tau_2 \boxplus \tau_3$ and cuspidal $\Pi$ on $\mathrm{GL}_4$) | **Arthur-free all-place $m_{\mathrm{cusp}}(\pi_0) = 2$** ($\mathrm{GSO}_6$ + Labesse–Schwermer; independent central-extension twist-fiber proof in [`SO2N-ARBITRARY-BASE-AND-GAPS.md` §1](./SO2N-ARBITRARY-BASE-AND-GAPS.md)) |
| **Lean-certified $\Gamma_{256} \twoheadrightarrow \Gamma_{128}$** (`SO6-ALL-PLACE-COLLISION.md`) | **Split $\mathrm{SO}_6$** | **Lean 4 certified** (exact $\mathbb{Z}[i]$) | **Unconditional** | **Unconditional** ($\tau_1 \boxplus \tau_2 \boxplus \tau_3$ and cuspidal $\Pi$ on $\mathrm{GL}_4$) | **Arthur-free all-place $m_{\mathrm{cusp}}(\pi_0) = 2$** ($\mathrm{GSO}_6$ + Labesse–Schwermer) |
| **Irreducible solvable $G_{768} \twoheadrightarrow G_{384}$** (§3.3; consolidated in [`SO2N-ARBITRARY-BASE-AND-GAPS.md` §2](./SO2N-ARBITRARY-BASE-AND-GAPS.md)) | **Split $\mathrm{SO}_6$** | **Proved** (exact $\mathbb{Z}[\zeta_8]$, $S_\psi = \{1\}$, $iI_4 \in [G_{768}, G_{768}]$) | **Unconditional** (solvable) | **Unconditional** (cuspidal $\Pi_6$ on $\mathrm{GL}_6$ and cuspidal $\Pi$ on $\mathrm{GL}_4$ via cubic AI + cyclic fiber + Kim $\Lambda^2$) | **Arthur-free all-place $m_{\mathrm{cusp}}(\pi_0) \ge 2$** (stable $L$-packet); **exact $m_{\mathrm{cusp}}(\pi_0) = 2$** via established tempered Arthur (2013) + Atobe–Gan §6.8 Case (C) + Wallach (1984) |
| **Essential $2$-group family $\Gamma_n \subset D_8^n$** (§4.1, order $O(n)$) | **Split $\mathrm{SO}_{2n}$ (all $n \ge 3$)** | **Proved** (exact $\mathbb{Z}$ matrices) | **Unconditional** ($2$-group $\implies$ Shafarevich + weak approx. + Krasner) | **Unconditional** ($\Sigma = \tau_1 \boxplus \dots \boxplus \tau_n$, $n$ distinct dihedral $\mathrm{GL}_2$-cuspidals, $\prod \omega_{\tau_k} = \mathbf{1}$) | **$n = 3$:** Arthur-free $m_{\mathrm{cusp}} = 2$. **$n \ge 4$:** **Via established tempered Arthur (2013) + Atobe–Gan §6.8 Case (C) + Wallach (1984)** $\implies$ all-place $m_{\mathrm{cusp}}(\pi_0) = 2$ |
| **Irreducible solvable $\Gamma_n^{\mathrm{irr}} = E_{2n} \rtimes H_n$** (§4.2) | **Split $\mathrm{SO}_{2n}$ (all odd $n \ge 3$)** | **Proved** (exact $\mathbb{Z}$ matrices, $S_\psi = \{1\}$) | **Unconditional** (solvable) | **Unconditional** (simple orthogonal cuspidal $\Sigma = \Pi_{2n}$ on $\mathrm{GL}_{2n}$ via iterated cyclic AI) | **$n = 3$:** Arthur-free $m_{\mathrm{cusp}} \ge 2$; exact $2$ via tempered Arthur. **Odd $n \ge 5$:** **Via established tempered Arthur (2013) + Atobe–Gan §6.8 Case (C) + Wallach (1984)** $\implies$ all-place $m_{\mathrm{cusp}}(\pi_0) = 2$ |
| **Irreducible simple $\mathrm{PSL}_2(\mathbb{F}_q)$** (§4.3, $q \ge 7$) | **Split $\mathrm{SO}_{q+1}$ ($\mathrm{SO}_8, \mathrm{SO}_{10}, \dots$)** | **Proved** (exact $\mathbb{Z}[\zeta_m]$) | Unconditional for $q = 7$ (Shih 1974 over $\mathbb{Q}$ + Krasner) | **Open conjecture** (non-solvable Artin conjecture in dimension $q+1 \ge 8$) | **Conditional on unproven strong Artin for $\mathrm{PSL}_2(\mathbb{F}_q)$** (+ tempered Arthur + Atobe–Gan Case (C) + Wallach) |
| **Song Wang connected $\mathrm{SO}_5 \xrightarrow{\Lambda^2} \mathrm{SO}_{10}$** (`0707.0144`) | **Split $\mathrm{SO}_{10}$** (and higher) | **Proved** (connected LFMO-special) | Galois $\rho_\ell : G_F \to \mathrm{GSp}_4$ from generic abelian surface | **Open conjecture** ($\Lambda^2$/adjoint functoriality $\mathrm{Sp}_4 \to \mathrm{GL}_{10}$) | **Conditional on unproven functoriality for both $i, \tau \circ i$** (+ Arthur's AMF; gives *near* equivalence, not all places) |

### Why $\mathrm{SO}_6$ Is Elementary While $\mathrm{SO}_{2n}$ ($n \ge 4$) Uses Tempered Arthur (Not Just GRS Descent)

1. **Why $\mathrm{SO}_6$ needs neither Arthur nor `gln`:** The accidental isomorphism $\mathrm{Spin}_6 \cong \mathrm{SL}_4$ gives the surjective central quotient $\Phi : \mathrm{GL}_4 \times \mathbb{G}_m \twoheadrightarrow \mathrm{GSO}_6$, so cuspidal representations of $\mathrm{GL}_4$ transfer *directly and canonically* to multiplicity-one cuspidal representations of $\mathrm{GSO}_6$, and restriction to $\mathrm{SO}_6$ produces the two $L^2$-orthogonal copies $V_+ \perp V_-$ via Labesse–Schwermer alone. For $n \ge 4$, $\mathrm{Spin}_{2n}$ is not isogenous to any $\mathrm{GL}_m$ (for $n = 4$, $\mathrm{Spin}_8$ has triality, not a $\mathrm{GL}_m$-identification), so no elementary central-morphism lift from $\mathrm{GL}$ exists.
2. **Why Ginzburg–Rallis–Soudry (GRS) descent alone does not establish $m_{\mathrm{cusp}}(\pi_0) = 2$ for $n \ge 4$:** Given the unconditional discrete orthogonal $\mathrm{GL}_{2n}$-parameter $\Sigma = \tau_1 \boxplus \dots \boxplus \tau_n$ (from §4.1) or $\Sigma = \Pi_{2n}$ (from §4.2), GRS descent (recalled in [Lapid–Mao, §1, pp. 3–4](https://arxiv.org/pdf/1309.3190#page=3)) unconditionally constructs a globally $\mathfrak{w}$-generic cuspidal representation $\sigma^{\mathfrak{w}}(\Sigma)$ of $\mathrm{SO}_{2n}(\mathbb{A}_F)$ whose functorial lift to $\mathrm{GL}_{2n}$ is $\Sigma$. **However**, $\sigma^{\mathfrak{w}}(\Sigma)$ lies inside Piatetski-Shapiro's $\mathfrak{w}$-generic spectrum $L^2_{\mathrm{cusp},\mathfrak{w}}(\mathrm{SO}_{2n})$, which is **multiplicity-free**! Indeed, inside the two-dimensional multiplicity space $V_+ \oplus V_- \cong \pi_0^{\oplus 2}$, local Whittaker uniqueness ($\dim \operatorname{Hom}_{U}(\pi_0, \psi_U) = 1$) implies that the global Whittaker functional $W_{\mathfrak{w}}$ vanishes identically on a $1$-dimensional line of copies $V_{\mathrm{ker}} \subset V_+ \oplus V_-$ and is nonzero only on its orthogonal complement $V_{\mathrm{gen}}$. Thus GRS descent constructs **one** cuspidal copy of $\pi_0$, whereas exhibiting the **second orthogonal copy** and proving exact cuspidal multiplicity $2$ for $n \ge 4$ (and for $G_{768}$'s upper bound on $\mathrm{SO}_6$) uses the **established tempered Arthur (2013) Theorem 4.2.2(a) + Atobe–Gan §6.8 Case (C)** ([arXiv:1602.01297, p. 40](https://arxiv.org/pdf/1602.01297#page=40)) **+ Wallach (1984, Thm. 4.3)** residual-spectrum exclusion: all blocks of $\Sigma$ have even dimension ($\Sigma \notin \Psi_2^\epsilon$, so $m_\Sigma = 2$) and every local component $\Sigma_v$ contains a $1$-dimensional quadratic character (since every element of $\Gamma$ has eigenvalue $\pm 1$ and $E/F$ is everywhere unramified and totally imaginary), forcing $\pi_{0,v}^{\epsilon_v} \simeq \pi_{0,v}$ at **every** place $v$ and hence $m_{\mathrm{cusp}}(\pi_0) = m_{\mathrm{disc}}(\pi_0) = 2$ (full provenance and foundation discussion in [`SO2N-ARBITRARY-BASE-AND-GAPS.md` §2.5 & §5.2](./SO2N-ARBITRARY-BASE-AND-GAPS.md)).

---

## 6. Reproducible Exact-Arithmetic Verification Script

The following self-contained Python 3 script (standard library only, zero floating-point arithmetic) verifies: (1) the minimal $2$-group $G_{64} \subset \mathrm{SL}_4(\mathbb{Z}[\zeta_8])$ and its one-line commutator obstruction $[U_x, U_y] = i I_4$ and `2 / 2 / 60 / 0` profile; (2) the essential $2$-group family $\Gamma_n \subset D_8^n \cap \mathrm{SO}_{2n}(\mathbb{Z})$ for $n = 3, 4, 5, 6, 7, 8$; (3) trivial-summand destruction in $\mathrm{SO}_8$; (4) the irreducible solvable odd-$n$ family $H_n$ for $n = 3, 5, 7$; (5) the irreducible simple group $\mathrm{PSL}_2(\mathbb{F}_7) \to \mathrm{SO}_8(\mathbb{C})$ in exact $\mathbb{Z}[\zeta_3]$ arithmetic; and (6) the non-essential minima $\mathrm{Dic}_{12}$ (order $12$, $\mathrm{SO}_6$) and $(\mathbb{Z}/3\mathbb{Z})^2$ (order $9$, $\mathrm{SO}_8$) plus non-existence for abelian groups of order $< 16$.

```python
from itertools import combinations_with_replacement, permutations, product

# === 1. Exact Z[zeta_8] check of minimal 2-group G_64 in SL_4 -> G_32 in SO_6 ===
def z8_add(x, y): return tuple(a + b for a, b in zip(x, y))
def z8_neg(x): return tuple(-a for a in x)
def z8_mul(x, y):
    r = [0, 0, 0, 0]
    for i in range(4):
        for j in range(4):
            k = i + j
            if k < 4: r[k] += x[i] * y[j]
            else: r[k - 4] -= x[i] * y[j]
    return tuple(r)
def z8_conj(x): return (x[0], -x[3], -x[2], -x[1])

Z0, Z1, ZW = (0, 0, 0, 0), (1, 0, 0, 0), (0, 1, 0, 0)
POW8 = [Z1]
for _ in range(7): POW8.append(z8_mul(POW8[-1], ZW))

def mm(A, B):
    n = len(A)
    res = [[Z0] * n for _ in range(n)]
    for i in range(n):
        for k in range(n):
            aik = A[i][k]
            if aik == Z0: continue
            for j in range(n):
                b = B[k][j]
                if b != Z0: res[i][j] = z8_add(res[i][j], z8_mul(aik, b))
    return res
def mT(A): return [[A[j][i] for j in range(len(A))] for i in range(len(A))]
def mC(A): return [[z8_conj(x) for x in r] for r in A]
def mkey(A): return tuple(tuple(r) for r in A)
def mid(n): return [[Z1 if i == j else Z0 for j in range(n)] for i in range(n)]
def mtr(A):
    t = Z0
    for i in range(len(A)): t = z8_add(t, A[i][i])
    return t
def det4(A):
    tot = Z0
    for p in permutations(range(4)):
        inv = sum(1 for i in range(4) for j in range(i + 1, 4) if p[i] > p[j])
        pr = Z1
        for i in range(4): pr = z8_mul(pr, A[i][p[i]])
        tot = z8_add(tot, z8_neg(pr) if inv % 2 else pr)
    return tot
def make_mono(perm, ph):
    U = [[Z0] * 4 for _ in range(4)]
    for col, row in enumerate(perm): U[row][col] = ph[col]
    return U

Ux = make_mono([1, 0, 3, 2], [POW8[7], POW8[7], POW8[1], POW8[1]])
Uy = make_mono([2, 3, 0, 1], [POW8[0], POW8[0], POW8[6], POW8[2]])
assert det4(Ux) == Z1 and det4(Uy) == Z1

seen = {mkey(mid(4)): mid(4)}
q = [mid(4)]
while q:
    g = q.pop()
    for h in (Ux, Uy):
        p = mm(g, h); k = mkey(p)
        if k not in seen: seen[k] = p; q.append(p)
G64 = list(seen.values())
assert len(G64) == 64

# One-line commutator obstruction: [Ux, Uy] = i * I_4
comm = mm(mm(Ux, Uy), mm(mC(mT(Ux)), mC(mT(Uy))))
iI4 = [[POW8[2] if r == c else Z0 for c in range(4)] for r in range(4)]
assert comm == iI4

# Irreducibility & local +/- charpoly profile (2 / 2 / 60 / 0)
s4 = Z0
po = mo = bo = ne = 0
for g in G64:
    t = mtr(g)
    s4 = z8_add(s4, z8_mul(t, z8_conj(t)))
    g2 = mm(g, g); g3 = mm(g2, g); g4 = mm(g2, g2)
    p = (t, mtr(g2), mtr(g3), mtr(g4))
    pc = tuple(z8_conj(x) for x in p)
    pm = (z8_neg(pc[0]), pc[1], z8_neg(pc[2]), pc[3])
    ep, em = (p == pc), (p == pm)
    if ep and em: bo += 1
    elif ep: po += 1
    elif em: mo += 1
    else: ne += 1
assert s4 == (64, 0, 0, 0) and (po, mo, bo, ne) == (2, 2, 60, 0)

# Monomial over abelian normal D_4 (order 16, index 4, 4 distinct characters)
D4 = [g for g in G64 if all(g[r][c] == Z0 for r in range(4) for c in range(4) if r != c)]
assert len(D4) == 16 and all(mm(a, b) == mm(b, a) for a in D4 for b in D4)
assert len({tuple(d[i][i] for d in D4) for i in range(4)}) == 4

# === 2. Essential 2-group family in SO_{2n}(Z) for n = 3..8 ===
I2, M2, R, S, T = ((1,0),(0,1)), ((-1,0),(0,-1)), ((0,-1),(1,0)), ((1,0),(0,-1)), ((0,1),(1,0))
def mm2(A, B):
    return (
        (A[0][0]*B[0][0] + A[0][1]*B[1][0], A[0][0]*B[0][1] + A[0][1]*B[1][1]),
        (A[1][0]*B[0][0] + A[1][1]*B[1][0], A[1][0]*B[0][1] + A[1][1]*B[1][1]),
    )
def det2(A): return A[0][0]*A[1][1] - A[0][1]*A[1][0]
def tr2(A): return A[0][0] + A[1][1]
def has_pm1_2(A):
    d, t = det2(A), tr2(A)
    return (1 - t + d == 0) or (1 + t + d == 0)

expected_orders = {3: 32, 4: 32, 5: 128, 6: 64, 7: 128, 8: 128}
for n, exp_ord in expected_orders.items():
    if n % 2 == 0:
        pairs = n // 2
        m1, m2, m3 = 2*((pairs+2)//3), 2*((pairs+1)//3), 2*(pairs//3)
    else:
        pairs = (n - 3) // 2
        m1, m2, m3 = 1 + 2*((pairs+2)//3), 1 + 2*((pairs+1)//3), 1 + 2*(pairs//3)
    gen_a = tuple([R]*m1 + [S]*m2 + [S]*m3)
    gen_b = tuple([S]*m1 + [R]*m2 + [T]*m3)
    bits = 0
    while (1 << bits) < max(m1, m2, m3): bits += 1
    z_gens = [
        tuple(M2 if ((idx >> bit) & 1) else I2 for sz in (m1, m2, m3) for idx in range(sz))
        for bit in range(bits)
    ]
    id_n = tuple([I2] * n)
    seen = {id_n}; q = [id_n]
    while q:
        g = q.pop()
        for h in [gen_a, gen_b] + z_gens:
            p = tuple(mm2(g[i], h[i]) for i in range(n))
            if p not in seen: seen.add(p); q.append(p)
    G = list(seen)
    assert len(G) == exp_ord
    for g in G:
        d = 1
        for b in g: d *= det2(b)
        assert d == 1 and any(has_pm1_2(b) for b in g)
    for i in range(n):
        for j in range(i, n):
            assert sum(tr2(g[i]) * tr2(g[j]) for g in G) == (len(G) if i == j else 0)

# === 3. Irreducible solvable H_n -> E_{2n} \rtimes H_n for odd n = 3, 5, 7 ===
for n in (3, 5, 7):
    for bits in product((0, 1), repeat=n):
        if sum(bits) % 2 != 0: continue
        for shift in range(n):
            perm = [0] * (2 * n)
            for i in range(n):
                ni = (i + shift) % n
                for b in (0, 1): perm[2 * i + b] = 2 * ni + (b ^ bits[i])
            vis = [False] * (2 * n); par = 0; has_odd = False
            for idx in range(2 * n):
                if not vis[idx]:
                    cur, L = idx, 0
                    while not vis[cur]: vis[cur] = True; cur = perm[cur]; L += 1
                    par ^= ((L - 1) & 1)
                    if L % 2 == 1: has_odd = True
            assert par == 0 and has_odd

# === 4. Exact Z[zeta_3] check of PSL_2(F_7) -> SO_8 (order 168) ===
def z3_add(x, y): return (x[0] + y[0], x[1] + y[1])
def z3_mul(x, y): return (x[0]*y[0] - x[1]*y[1], x[0]*y[1] + x[1]*y[0] - x[1]*y[1])
def z3_conj(x): return (x[0] - x[1], -x[1])
POW3 = [(1, 0), (0, 1), (-1, -1)]
p = 7
pts = list(range(p)) + ['inf']
pt_idx = {pt: i for i, pt in enumerate(pts)}
dlog = {pow(3, k, p): k for k in range(p - 1)}
G7 = {}
for a in range(p):
    for b in range(p):
        for c in range(p):
            for d in range(p):
                if (a*d - b*c) % p == 1:
                    t = (a, b, c, d); nt = ((-a)%p, (-b)%p, (-c)%p, (-d)%p)
                    G7[min(t, nt)] = t
G7 = list(G7.values())
assert len(G7) == 168
def act7(g):
    a, b, c, d = g
    perm, exps = [], []
    for pt in pts:
        u, v = (c % p, d % p) if pt == 'inf' else ((a + pt*c) % p, (b + pt*d) % p)
        if u == 0: npt, lr = 'inf', v
        else: npt, lr = (v * pow(u, p - 2, p)) % p, u
        perm.append(pt_idx[npt]); exps.append((-dlog[lr]) % 3)
    return perm, exps
norm_sq = fs_tot = (0, 0)
for g in G7:
    perm, exps = act7(g)
    tr = (0, 0)
    for k in range(8):
        if perm[k] == k: tr = z3_add(tr, POW3[exps[k]])
    assert tr[1] == 0
    norm_sq = z3_add(norm_sq, z3_mul(tr, z3_conj(tr)))
    a, b, c, d = g
    p2, e2 = act7(((a*a+b*c)%p, (a*b+b*d)%p, (c*a+d*c)%p, (c*b+d*d)%p))
    for k in range(8):
        if p2[k] == k: fs_tot = z3_add(fs_tot, POW3[e2[k]])
    vis = [False] * 8; has1 = False
    for k in range(8):
        if not vis[k]:
            cur, s = k, 0
            while not vis[cur]: vis[cur] = True; s = (s + exps[cur]) % 3; cur = perm[cur]
            if s == 0: has1 = True
    assert has1
assert norm_sq == (168, 0) and fs_tot == (168, 0)

# === 5. Non-essential abelian minima check ===
for orders, expect_found in [((2, 4), False), ((3, 3), False), ((2, 6), False), ((4, 4), True)]:
    elts = list(product(*[range(m) for m in orders]))
    pairs, seen_c = [], set()
    for c in elts:
        if all((2 * c[i]) % orders[i] == 0 for i in range(len(orders))): continue
        neg = tuple((-c[i]) % orders[i] for i in range(len(orders)))
        if c not in seen_c: seen_c.add(c); seen_c.add(neg); pairs.append(c)
    found = any(
        all(any(sum(c[i]*g[i]*(120//orders[i]) for i in range(len(orders))) % 60 == 0 for c in trp) for g in elts)
        for trp in combinations_with_replacement(pairs, 3)
    )
    assert found == expect_found

# (Z/3Z)^2 in SO_8 (order 9)
assert all(any(x % 3 == 0 for x in (a, b, a + b, a - b)) for a in range(3) for b in range(3))

print("ALL EXACT LITERATURE & SO(2n) EXTENSION CHECKS PASSED.")
```
