# Referee report: inner GLₘ(D) full-closure draft

**Object of review.** [the original draft](https://github.com/jawest/langlands-atg/blob/6246cf6/research/reductive-reciprocity/INNER-GL-FULL-CLOSURE-DRAFT.md) at `6246cf6` (now consolidated in [the main dossier](INNER-GL-FULL-CLOSURE.md)) (branch `review/dot-inner-gl-full-closure`), together with the two notes it relies on, [inner-gl-speh.md](inner-gl-speh.md) (formulas (5)–(7a), §3.4) and [inner-gl-induced-speh.md](inner-gl-induced-speh.md).

**Standard.** The acceptance contract is [COMPLETION-CRITERIA.md](COMPLETION-CRITERIA.md) §2, read against the precedent of the reviewed [PGL-FULL-CLOSURE.md](PGL-FULL-CLOSURE.md) (§§1, 8, 10).

**What was checked.** The whole argument, for every number field $F$, every central division algebra $D$ of degree $d$, every $m$, and every $\ell,\iota$. Each cited published statement was read in the original, and its hypotheses were checked (§2). The finite combinatorial consequences were replayed independently (§6).

## 0. Verdict

**The core mathematics is correct.** I found no false statement and no unproved step in:
- Theorem A (the minimal-string polynomial criterion, for arbitrary real shifts);
- Theorem B (the actual fibres and local Grothendieck coefficients);
- §4 (the Weil part at every finite place);
- §5 (exactness of the nonsemisimple attachment and of its domain);
- §6 (discrete classification, unitary decode-or-reject, unique decoration);
- §7 (the C-group twist).

One finite input was checked by a second route. Formula (6) for the intrinsic monodromy was rederived from Badulescu Prop. 3.6(b) by an independent Mœglin–Waldspurger computation, and it agrees. The draft's claimed misprint in Badulescu (3.10) is confirmed: the printed formula has the wrong rank whenever $s>2$. At $s=2$ the two multiplicities coincide, which hides the error.

**As written, the draft does not yet meet the contract.** Against the PGL precedent it is missing three statements. Each is supplied and proved in §4 below:

| | Missing from the draft | Contract test affected | Status |
|---|---|---|---|
| R1 | A distinguished **standard representative** $\pi^{\rm std}_R$. It is the inner analogue of the isobaric $\Pi_\rho$ in PGL (A). The draft needs it for its full-WD comparison: equality including $N$ exactly when $\mathrm{WD}_v(R)$ is relevant, and otherwise the strictly larger monodromy of (6). | Two directions; local–global | proved here (Theorem A′) |
| R2 | The archimedean **complex-conjugation** comparison. The draft says the quaternionic signs are "not reconstructed". In fact $\iota R(c_v)$ is conjugate to $\phi'_v(j)D_{\phi'_v}$ for *every* admissible decoration at a quaternionic place, and for the standard one at split real places. | Local–global (archimedean) | proved here (Proposition S) |
| R3 | A **canonical archimedean normalization** of the §5 attachment, matching `own`'s $\pi_\infty\simeq\Pi_\infty$. Also explicit exclusion proofs and counterexamples showing that (4) is strictly stronger than relevance. | Domain and coverage; packets | proved here (Proposition N and §5) |

With R1–R3 incorporated, **all five mathematical tests of the contract pass** for the row "Inner forms GLₘ(D)" (§7). The closure is conditional on two things only:
- the classical reading of the pinned `constantterm/gln` statements at `9924a35`, as audited in PGL §2;
- the published theorems listed in §8.

Two items are not claimed:
- **Lean is not counted.** Nothing has been built.
- **The image of the attachment is outside the target**, exactly as in PGL §8. That image is the question of which decorations are realized by geometric extensions.

Publication note: the main dossier now incorporates this report by reference as part of the proof, including R1–R3 and the corrections in §5. The per-orbit $K_U$ in A′(c) makes explicit that different seeds may have different minimal lengths.

## 1. Notation

Notation follows the draft:
- $H=\mathrm{GL}_m(D)$ and $n=md$, with $H(F_v)=\mathrm{GL}_{n/d_v}(D_v)$;
- $\nu$ is the reduced-norm absolute value, and $\epsilon_\ell\leftrightarrow\nu$ under geometric Frobenius;
- $R$ is a semisimple geometric representation with seeds $U\leftrightarrow A=\rho\nu^a$;
- $K=K(A,D)$, $M_U=B_KQ_U$ as in (1), the cusps are $C_{U,j}$, and $\Phi_{U,j,v}$ is the local parameter of $C_{U,j,v}$;
- $c_v(\phi)$ is the coefficient in (3).

A *decoration* means an admissible choice $\phi_v$ with $c_v(\phi_v)>0$.

## 2. Source audit (original statements and hypotheses)

| Used for | Exact source statement | Hypotheses | Status |
|---|---|---|---|
| Discrete spectrum of $H$, transfer $\mathbf G$, multiplicity one and strong multiplicity one | [BR10, Thm 18.1(a,b)](https://arxiv.org/pdf/0905.4143#page=44) | $F$ global of characteristic 0; any $D$, **no condition at infinity**. The proof is Badulescu Thm 5.1 with the changes listed after 18.1 | ✓ |
| $K=k_\rho$; cusps are exactly the minimal antecedents; $\mathrm{MW}'(\rho',h)$ is the unique discrete constituent; $\mathbf G(\mathrm{MW}'(\rho',h))=\mathrm{MW}(\rho,hk_\rho)$ | [BR10, Prop 18.2(a,b,c)](https://arxiv.org/pdf/0905.4143#page=44) | as above. Part (b) uses Grbac's appendix to [Bad08]. That appendix assumes $D$ split at infinity (A.2), but BR assert that it extends. I rechecked the only place-dependent step, Lemma A.2's exponent bound. At a quaternionic place, the standard-module exponents of $\lvert\mathrm{LJ}\rvert(u(\delta,K))$ are $2y$ for $y\in X_{K/2}$ (characters, [BR10 Thm 13.8](https://arxiv.org/pdf/0905.4143#page=35)) or $X_K$ (two-dimensional $\delta$). Both are $\le (K-1)/2$, so the strict inequality of A.2 holds | ✓ |
| Uniqueness of the essentially cuspidal support of every automorphic $\pi'$ | [Bad08, Prop 5.7(b,c)](https://arxiv.org/pdf/0704.2920#page=33) (split at infinity) and [BR10, §18, last paragraph](https://arxiv.org/pdf/0905.4143#page=45) (general) | 5.7(b) needs only equal spherical subquotients outside a finite set. Its proof is JS Thm 4.4 plus 18.1–18.2 plus unique division into strings of fixed length $k_\xi$ (§3.1 below) | ✓ |
| Local compatibility $K_v$ | [BR10, Prop 15.3](https://arxiv.org/pdf/0905.4143#page=39): $u(\delta,k)$ is compatible iff $d\mid\deg\delta$ or $d\mid k\deg\delta/l(\delta)$. Prop 15.4: $k_\gamma$ for generic unitary $\gamma$, with $k_\gamma=2$ at $\mathbf R/\mathbf H$ iff a character occurs. Prop 15.1: a product is compatible iff each factor is | any local field, any $D$ | ✓ (matches the draft's rule) |
| Real quaternionic transfer | [BR10, Thm 13.8](https://arxiv.org/pdf/0905.4143#page=35): $\chi\circ\det_{2k}\mapsto\chi\circ\mathrm{RN}_k$, and $u(\eta,k)\mapsto(-1)^k\bar u(\eta',k)$. Lemma 13.1: LJ preserves infinitesimal character | — | ✓ |
| p-adic transfer of Speh blocks | [Bad08, Prop 3.6(a,b,c)](https://arxiv.org/pdf/0704.2920#page=18) and (3.9). Thm 3.1(a): $\mathbf C^{-1}(T(\rho',c))=Z(\sigma_0,sc)$. Prop 3.8(c): the transfer of a unitary representation is irreducible up to sign | characteristic 0 (Prop 3.8 assumes it) | ✓. (3.10) is misprinted; §6, check 3 |
| Product contains the Langlands sum | [Bad08, Prop 2.1](https://arxiv.org/pdf/0704.2920#page=7) (p-adic $G_n$ and $G'_n$, multiplicity 1); [BR10, §7.2 U(4)](https://arxiv.org/pdf/0905.4143#page=15) (all $A$, including archimedean, at least 1) | — | ✓ |
| Standard-module basis and unitriangularity | [BR10, Thm 3.3, Prop 3.5, Prop 6.1](https://arxiv.org/pdf/0905.4143#page=10); [Bad08, §2.1–2.5] | — | ✓ |
| U(0): irreducible unitary induction | [Sécherre, Thm (abstract)](https://arxiv.org/abs/math/0702023): any unitary irreducible representation of a Levi of $\mathrm{GL}_m(D)$ induces irreducibly. [BR10, Thm 1.1](https://arxiv.org/pdf/0905.4143#page=3) for $A=\mathbf C,\mathbf R,\mathbf H$; for $\mathbf H$, BR §12 deduces U(0) from Vogan's classification | Sécherre: $F$ p-adic of **characteristic 0**, which holds for completions of number fields | ✓ |
| Automorphic = constituent of cuspidal induction | [Lan79, Lemma 1 and Prop 2](https://publications.ias.edu/sites/default/files/notion-ps.pdf) | any reductive $G$ over a global field. The Eisenstein-series direction needs characteristic 0 | ✓ |
| Inner LLC | [ABPS, §2 (9)–(13)](https://arxiv.org/pdf/1305.2638#page=6): JL on essentially square-integrable representations plus the Langlands classification. Relevance iff the $\check M$-blocks have degree divisible by $d$. At archimedean places it uses BR §12 | — | ✓ |
| C-group | [BG14, Def 5.2.1, Prop 5.2.2, Prop 5.3.3 and the GL$_n$ example after it](https://arxiv.org/pdf/1009.0785#page=28) | Galois action from the L-group, which is trivial for inner forms. $\theta=(n-1,\dots,0)$ is a twisting element and $\lvert\cdot\rvert^{\theta-\delta}=\lvert\mathrm{Nrd}\rvert^{t_n}$ | ✓ |

## 3. Proof audit of the draft

### 3.1 Theorem A and (1), for arbitrary shifts

The argument, restated:

1. By the support results of §2, every automorphic $\pi'$ is a constituent of $\times_i\nu^{x_i}\rho'_i$, unique up to permutation. Each $\rho'_i=\mathbf G^{-1}(\mathrm{MW}(\rho_i,k_{\rho_i}))$ by Prop 18.2(b).
2. The split cuspidal support is therefore the union of the strings $\rho_i\nu^{x_i+X_{k_{\rho_i}}}$.
3. **$L$-algebraicity.** Every constituent of $\mathrm{Ind}\,\sigma_v$ has the infinitesimal character of $\sigma_v$. At quaternionic places, BR Lemma 13.1 shows that LJ preserves supports, so $C_{U,j,v}$ has the infinitesimal character of $\Delta_{U,j,v}$. Hence the infinitesimal character of $\pi'_v$ is the union of those of all split cusps.
4. A multiset is integral iff each element is. So $\pi'$ is $L$-algebraic iff **every** split cusp $\rho_i\nu^{c}$ in the support is.
5. Two $L$-algebraic twists $\rho\nu^{c},\rho\nu^{c'}$ of one unitary $\rho$ have $c-c'\in\mathbf Z$, since a twist by $\nu^s$ shifts all Hodge types by $s$. Two unitary $\rho\neq\rho'$ never lie in one Tate orbit. So real shifts in a non-integral class cannot mix, and the Galois-side integral Tate orbits capture all of them.
6. Within an orbit the multiset of string starts is recovered uniquely by division in the domain $\mathbf Z[T^{\pm1}]$. The draft's greedy subtraction is that division. Brute force agrees on 4,368 inputs (§6, check 1).
7. $\mathbf G$ is injective, and $K$ is constant on a Tate orbit, by (4) of the discrete note. Hence $R$ determines the inner support.
8. The rank $K\dim U/d$ is integral because $d=\mathrm{lcm}_vd_v$ (Albert–Brauer–Hasse–Noether).
9. Conversely, (2) and Prop 18.2 produce actual cusps, and Langlands Prop 2 produces an actual constituent. **Theorem A is correct.**

One further consequence should be stated explicitly. Under the pinned input, a semisimple geometric $R$ that fails (1) is matched almost everywhere by **no** automorphic representation of $H$: by the converse direction, any match would give $R$ an admissible support. Such $R$ are therefore provably outside the formulation, not merely unproved.

### 3.2 Theorem B and the local coefficients

- **No circularity.** (3) is defined from:
  - the seeds' local parameters (pinned comparison for irreducible $U$);
  - formulas (5)–(6) and §3.4;
  - the Grothendieck rings.

  The archimedean ring structure is BR Thm 3.3, Prop 3.5 and Prop 6.1. No global existence is presupposed.
- **Correctness.** $c_v(\phi)$ is the composition multiplicity of $L(\phi)$ in $\times_{U,j}C_{U,j,v}$. Langlands' Lemma 1 identifies the global constituents with restricted products of local constituents that are almost everywhere spherical. His Prop 2 makes them automorphic. Flath's theorem and the injectivity of inner LLC give the bijection.
- **One wording fix.** "Spherical" means the unique unramified constituent at the places where $H$ is split and the support is unramified.
- **Effectiveness.** The coefficients are computed by Kazhdan–Lusztig-type algorithms: Zelevinsky's p-adic analogue (Ginzburg) at finite places, transported to $\mathrm{GL}_r(D_v)$ line by line as in [Bad08 §2.6], and Kazhdan–Lusztig–Vogan at archimedean places [BR10 Prop 6.2]. The theorem needs only that $c_v$ is well defined, which it is.

### 3.3 §4: the Weil part

The argument chain is correct:
1. The supercuspidal support (infinitesimal character) is constant on the constituents of an induced representation [BR10 (5.1)–(5.3), Prop 5.3].
2. Inner LLC sends a segment of length $c$ on $\rho'$ to $\tau\boxtimes S_{s(\rho')c}$. This is [Bad08, proof of Thm 3.1(a)] with ABPS (10)–(12).
3. The string identity (7) completes the argument.

Places above $\ell$ are covered because the pinned comparison for irreducible seeds holds at every finite place, through $D_{\rm pst}$.

The draft's request for an "independent check of ordinary inner LLC's infinitesimal character property and archimedean constituent compatibility" is discharged as follows:
- at finite places, by the facts above;
- at archimedean places, by BR Lemma 13.1 and Prop 6.1, since all constituents of a standard module share its support.

**Missing:** the complex-conjugation comparison. It is supplied in Proposition S (§4.2).

### 3.4 §5: the nonsemisimple attachment and its exact domain

The domain is exact:
- Suppose an automorphic $\pi'$ has $\mathrm{rec}(\pi'_v)\simeq\iota\mathrm{WD}_v(V)^{F\text{-ss}}$ at every finite $v$.
- At almost all $v$, $\pi'$ is spherical with the Frobenius eigenvalues of $V^{\rm ss}$. By Chebotarev and Brauer–Nesbitt, its support is that of $V^{\rm ss}$.
- Then each $\pi'_v$ is a constituent, so (4) holds.
- The converse is Theorem B.

The equivalence rule is exact and matches PGL Prop 8.1. Relevance in (4) is redundant, because $c_v$ is indexed by relevant parameters only. It is harmless.

Two points are missing; Proposition N and §4.4 supply them:
- **Archimedean component.** The draft leaves it as an arbitrary "enhancement". The PGL target fixes $\pi_\infty\simeq\Pi_\infty$, so a canonical choice is needed.
- **(4) versus relevance.** The draft never shows that (4) is strictly stronger than relevance.

The draft correctly does **not** use the pinned `Gs.own`. The attachment comes from Langlands Prop 2 and the local test. The `NonSemisimple` link in the draft's §1 is therefore unused for $d>1$; for $d=1$ it gives the consistency check in Proposition N(v).

### 3.5 §6: spectrum, decode-or-reject, unique decoration

**Discrete classification.** This follows from Prop 18.2(c) and Thm 18.1(b). A fibre $R$ contains an essentially discrete member iff $R$ has one orbit with $M_U=T^jB_{hK}$. The member is unique and has multiplicity one; it is cuspidal iff $h=1$.

**Continuous spectrum.**
- Discrete factors on Levis are compatible blocks.
- Unitary induction is irreducible at every place:
  - Bernstein at split p-adic places;
  - Sécherre for $D_v$;
  - Baruch and Vogan at $\mathbf R$ and $\mathbf C$;
  - BR §12 for $\mathbf H$.

  All of these are packaged in BR Thm 1.1 and §7.2.
- Hence each spectral fibre is a single decoration. Its parameter is the Langlands sum of the blocks' parameters, by U(0), U(4) and Prop 2.1.

**Decode-or-reject.** The farthest point from the centre $c=t-a$ must be the endpoint of a centred interval of length $2|j-c|+1$. Here $t$ is fixed by the modulus of $\det R$, and $t=0$ at unitary central character. All intervals reaching that point have exactly this length, so greedy subtraction is forced. This gives both:
- uniqueness of the decomposition;
- the reject criterion: a non-integral $L$, $K\nmid L$, non-integral endpoints, or a negative coefficient.

Brute force over all centred decompositions confirms the algorithm, uniqueness, and consistency with Theorem A on 15,900 inputs (check 2). The algebraic fibres in the continuous spectrum form a null set, and they occur as Langlands constituents, not as $L^2$ subspaces. This is the same distinction as PGL (C3). **Correct.**

### 3.6 §7: the C-group

- **The twisting element.** $\theta=(n-1,\dots,0)$ is a twisting element for every inner form (BG Def 5.2.1 uses the L-group Galois action, which is trivial here). $\theta-\delta=t_n\det$ is $t_n\,\mathrm{Nrd}$ on $H$. So BG Prop 5.2.2 gives $\pi$ C-algebraic $\iff\pi\nu^{t_n}$ $L$-algebraic.
- **The dual group.** The isomorphism $[g,\mu]\mapsto(\mu^{n-1}g,\mu^2)$ is exactly BG's example after Prop 5.3.3, with $e=(-1)^{n-1}$. Kernel and image are rechecked in check 7.
- **Frobenius normalization.** $\hat\xi(|w|^{1/2})\mapsto(|w|^{t_n},|w|)$, so the C-parameter's first coordinate is the $R$ of the $L$-algebraic twist.
- **Levis and centres.** The twist is by the full rank $n$ on every Levi block, and the central character changes by $\nu^{nt_n}$.

**Correct.**

## 4. Supplements (with proofs)

### 4.1 Theorem A′ (the standard representative)

Let $R$ be inner-support-admissible, with cusp multiset $\mathcal C_R=\{C_{U,j}\}$ (each with multiplicity $Q_U(j)$). For every place $v$ put
$$
\phi^{\rm std}_v(R)=\bigoplus_{U,j}Q_U(j)\,\Phi_{U,j,v}.
$$

**(a) Admissibility.** $\phi^{\rm std}_v(R)$ is relevant, and $c_v(\phi^{\rm std}_v)\ge1$. At finite $v$, $c_v(\phi^{\rm std}_v)=1$.

**(b) Bijection.** $\pi^{\rm std}_R:=\otimes'_v L(\phi^{\rm std}_v)$ is an $L$-algebraic automorphic representation of $H(\mathbf A)$ with support $\mathcal C_R$. The map $R\mapsto\pi^{\rm std}_R$ is a bijection from the admissible $R$ onto the *standard* automorphic representations. Every $\pi'$ has a unique standard representative $\Pi^{\rm std}(\pi')$ in its fibre, with $\pi'_v\simeq\Pi^{\rm std}(\pi')_v$ almost everywhere. This is the inner analogue of PGL (A), (B1).

**(c) Finite places.**
- At every finite $v$, including $v\mid\ell$, the Weil parts of $\phi^{\rm std}_v$ and $\iota\mathrm{WD}_v(R)$ agree.
- **Full equality:** $\phi^{\rm std}_v\simeq\iota\mathrm{WD}_v(R)$ including $N$ $\iff$ $\mathrm{WD}_v(R)$ is $H(F_v)$-relevant $\iff$ $K_v(U)=1$ for every seed of $R$. This holds at every split place.
- **Strict increase otherwise:**
$$
J(N^{\rm std})-J(N_R)=\sum_U K_U Q_U(1)\sum_{\tau\boxtimes S_b\subset\mathrm{rec}(A_v)}p\,r(s-r)>0,
$$
where $K_U$ is the minimal compatible string length of the orbit represented by $U$, and $J(N)=\sum_c c^2$ is the sum of squared Jordan-block lengths (inner-gl-speh (7a)), $p=\dim\tau$, $s=d_v/\gcd(d_v,p)$ and $r=b\bmod s$.

**(d) Archimedean places.**
- At split archimedean $v$, $\phi^{\rm std}_v$ is the parameter of the split isobaric $\Pi_{R,v}$.
- At every archimedean $v$, the Hodge–Tate multisets of $R$ at $v$ are the infinitesimal character shared by all decorations.
- Complex conjugation behaves as in Proposition S.

**(e) Unification.** The standard representative is the special member in each of these cases:
- if $M_U=T^jB_{hK}$ (one orbit), $\pi^{\rm std}_R$ is the essentially discrete member of §6;
- if $R$ passes the unitary decode with modulus $t$, $\pi^{\rm std}_R\nu^{-t}$ is the unitary spectral fibre;
- if $d=1$, $\pi^{\rm std}_R=\Pi_R$ (PGL (A)).

**Proof.**

(a) Relevance holds because each $\Phi_{U,j,v}$ is relevant. Each $C_{U,j,v}$ is irreducible, $C_{U,j,v}=L(\Phi_{U,j,v})$. Iterating U(4) [BR10 §7.2] gives $L(\phi^{\rm std}_v)$ as a constituent. At finite $v$, [Bad08 Prop 2.1] gives multiplicity 1 for two factors and places every other constituent strictly below. Elementary operations on a submultisegment commute with adjoining further segments, so induction on the number of factors keeps multiplicity 1.

(b) This is Theorem B with this decoration. Uniqueness comes from Theorem A and the injectivity of LLC.

(c) **Split places.** $C_{U,j,v}=u(\rho_v,K)\nu^{c}$ has parameter $\bigoplus_{x\in X_K}\mathrm{rec}(\rho_v)\nu^{c+x}=\bigoplus_{i<K}\mathrm{rec}(A_v)\nu^{j+i}$, including $N$. The pinned `Place.IsCompatible.semisimple` gives $\iota\mathrm{WD}_v(U(m))\simeq\mathrm{rec}(A_v\nu^m)$ including $N$. Summing proves equality.

**Nonsplit places.** Relevance of $\mathrm{WD}_v(R)$ means every indecomposable block $\tau\boxtimes S_b$ of every seed has $d_v\mid pb$, i.e. $s\mid b$. Then (5) applies and $P'=P$. Otherwise some block has $r>0$. The Weil parts agree by (7). The $J$-change is (7a) with $k=K$, summed over the $Q_U(1)$ cusps of each orbit. Each changed block contributes strictly positively, so there is no cancellation.

(d) **Split places.** As in (c), using the Hodge–Tate data and the pinned `hodgeTate`.

**Quaternionic places.** BR Lemma 13.1.

(e) **Regrouping identity.** As multisets of (centre, Jordan length),
$$
\bigoplus_{y\in X_h}\Phi(\text{length }K,\ \text{centre }Ky)=\Phi(\text{length }hK,\ \text{centre }0).
$$
For (6) this holds because $\{Ky'+sy'':y'\in X_h,\ y''\in X_{K/s}\}=sX_{hK/s}$. At quaternionic places, for characters, $\{Ky'+2y''\}=2X_{hK/2}$. Check 5 verifies the identity in 280 cases.

**Consequences.**
- The local component of $\mathrm{MW}'(\rho',h)$ is $\lvert\mathrm{LJ}\rvert(u(\rho_v,hK))$ (Prop 18.2(c)). By the identity, it is the standard decoration.
- A unitary spectral fibre is an irreducible product (U(0)). Its parameter is therefore the Langlands sum of the blocks' parameters, which by the identity is $\phi^{\rm std}_v$.
- For $d=1$, $K=1$ and the inducing data are the cusps themselves. $\square$

### 4.2 Proposition S (complex conjugation at real places)

Let $v$ be real and $c_v$ a complex conjugation.

1. If $D_v\simeq\mathbf H$, then **for every admissible decoration** $\phi'_v$ of $R$, $\iota R(c_v)$ and $\phi'_v(j)D_{\phi'_v}$ are $\mathrm{GL}_n(\mathbf C)$-conjugate, both being involutions of trace $0$.
2. If $D_v$ is split, then $\iota R(c_v)\sim\phi^{\rm std}_v(j)D_{\phi^{\rm std}_v}$. Nothing is asserted for other decorations (PGL D3$_C$).

Here $D_\phi=\mathrm{diag}(i^{-(p_k+q_k)})$ on a Hodge basis, as in PGL (A3).

**Proof.**

*Galois side.*
- The pinned `sign`, applied to each irreducible $U(m)\leftrightarrow A\nu^m$, gives $\iota U(m)(c_v)\sim\phi_{A_v\nu^m}(j)D$.
- A character summand $\mathrm{sgn}^\varepsilon|\cdot|^{t}$ of $\phi_{A_v}$ contributes $(-1)^{\varepsilon+t+m}$ to the trace. Here $t\in\mathbf Z$ by $L$-algebraicity.
- A two-dimensional summand $\mathrm{Ind}(z^p\bar z^q)$, $p\ne q$, contributes $0$.
- If $A_v$ has a character summand, then $K_v=2$ divides $K$. Each $K$-string then has alternating character contributions summing to $0$.
- Hence $\mathrm{tr}\,\iota R(c_v)=0$, and $R(c_v)^2=1$.

*Inner side.*
- A relevant parameter of $\mathrm{GL}_r(\mathbf H)$ is a sum of irreducible two-dimensional $\mathrm{Ind}(z^p\bar z^q)$ (ABPS (9)).
- The infinitesimal character is shared by all decorations and is integral, so $p,q\in\mathbf Z$.
- On such a block, $\phi(j)^2=(-1)^{p+q}$ and $D=i^{-(p+q)}$ is a scalar. So $(\phi(j)D)^2=1$ with trace $0$.
- Two trace-zero involutions in $\mathrm{GL}_n$ are conjugate.

*Split case.* By Theorem A′(d), $\phi^{\rm std}_v=\phi_{\Pi_{R,v}}$. Take the direct sum of the pinned `sign` over the seeds. $\square$

So at a quaternionic place the conjugacy class of $R(c_v)$ is automatically compatible. The sign of a seed character is invisible both in $\mathrm{RN}$ and in the class of $R(c_v)$. For example, $1\oplus\epsilon$ and $\eta\oplus\eta\epsilon$ with $\eta_\infty=\mathrm{sgn}$ both give $\mathrm{diag}(1,-1)$.

### 4.3 Proposition N (canonical attachment)

Let $\mathrm{Par}_H$ be the set of geometric $V$ (not necessarily semisimple) such that:
- $V^{\rm ss}$ satisfies (1);
- (4) holds at every finite $v$, with $\phi_v(V)=\iota\mathrm{WD}_v(V)^{F\text{-ss}}$ (via $D_{\rm pst}$ for $v\mid\ell$).

Define $\pi_V$ by these finite components and by archimedean components $L(\phi^{\rm std}_v(V^{\rm ss}))$. Then:

1. $\pi_V$ is an $L$-algebraic automorphic representation with support $\mathcal C_{V^{\rm ss}}$.
2. **Equivalence.** $\pi_V\simeq\pi_{V'}$ iff $\phi_v(V)\simeq\phi_v(V')$ at every finite $v$. In that case $V^{\rm ss}\simeq V'^{\rm ss}$.
3. **When $\pi_V$ is standard.** $\pi_V=\pi^{\rm std}_{V^{\rm ss}}$ iff $\phi_v(V)\simeq\phi^{\rm std}_v$ at every finite $v$. A semisimple $R$ lies in $\mathrm{Par}_H$ iff $\mathrm{WD}_v(R)$ is relevant at every finite $v$, and then $\pi_R=\pi^{\rm std}_R$.
4. **Exact domain.** Every $V\notin\mathrm{Par}_H$ has no automorphic $\pi'$ with $\mathrm{rec}(\pi'_v)\simeq\phi_v(V)$ for all finite $v$. If $V^{\rm ss}$ fails (1), no $\pi'$ even matches $V$ almost everywhere.
5. **Consistency with PGL.** For $d=1$, $\mathrm{Par}_H$ is the set of all geometric $V$, and $\pi_V$ is the pinned `own` attachment (PGL (B3)).
6. **Enhancement.** The draft's enhanced attachment is obtained by replacing $\phi^{\rm std}_\infty$ with any admissible archimedean decoration.

**Proof.**
- (1)–(3): Theorem B and Theorem A′. Archimedean components agree automatically because they are determined by $V^{\rm ss}$, which is determined by the finite data almost everywhere.
- (4): §3.4.
- (5): `Gs.own` gives $P$ with finite family $\phi_v(V)$ and $P_\infty=\Pi_{V^{\rm ss},\infty}=\phi^{\rm std}_\infty$. Its support is that of $V^{\rm ss}$, so Theorem B gives $c_v>0$, and uniqueness gives $P=\pi_V$. (Independently, for $d=1$, $(4)$ also follows from Zelevinsky positivity. A Weil splitting degenerates $N_V$ to $N_{V^{\rm ss}}$, so the orbit of $N_{V^{\rm ss}}$ lies in the closure of that of $N_V$.) $\square$

**Image (outside the target, as in PGL §8).** A decoration is $\pi_V$ for some $V$ iff:
- its archimedean components are standard, and
- some geometric extension realizes its finite F-ss WD classes.

There is one genuinely inner feature: when $K_{\rm fin}>1$, even $\pi^{\rm std}_R$ requires such an extension. That is the question treated by [INNER-SPEH-SCALAR-CRITERION](INNER-SPEH-SCALAR-CRITERION.md) and the Eisenstein-seed notes. No surjectivity is claimed.

### 4.4 Diagnostics: false inner formulations, with minimal examples

| False formulation | Example (all over $\mathbf Q$) |
|---|---|
| (I1) $\mathrm{rec}(\pi_v)\simeq\iota\mathrm{WD}_v(R)$ for some $\pi$ in the fibre | $D$ ramified at $\{2,\infty\}$, $H=D^\times$, $R=1\oplus\epsilon$. Here $\mathrm{WD}_2(R)=1\oplus\nu$ with $N=0$, which is irrelevant; $\phi^{\rm std}_2=\nu^{1/2}\boxtimes S_2$ |
| (I2) Every semisimple geometric $R$ of dimension $n$ is attached | $H=D^\times$, $D$ ramified at $p$, $R=\rho_E$ for $E$ with good reduction at $p$. Then $K_p=2$ and $M_U=1$ fails (1), so no automorphic match exists (classical JL) |
| (I3) Relevance of $\mathrm{WD}_v(V)$ at every place suffices for attachment | $D$ ramified at $\{p,q\}$, $H=D^\times$, $V=\chi\otimes V_{pqw}$, where $V_{pqw}$ is the Kummer extension of $1$ by $\epsilon$ attached to $pqw$, with $w\ne\ell$ a further prime where $D$ is split. The WD is relevant everywhere ($S_2$ at $p,q,w$). But the support is the single character $\chi\circ\mathrm{Nrd}\,\nu^{1/2}$, whose component at the split place $w$ is a character, so $c_w=0$. By contrast $\chi\otimes V_{pq}\in\mathrm{Par}_H$ |
| (I4) One automorphic representation per admissible $R$ | $D$ ramified at $\{p,q\}$, $H=\mathrm{GL}_2(D)$, $R=\bigoplus_{i<4}\epsilon^i$, $Q=1+T^2$. At each split $w$, $\nu^{1/2}\!\circ\!\det_2\times\nu^{5/2}\!\circ\!\det_2$ is reducible (juxtaposed segments), giving infinitely many decorations. Only the standard one (the residual $\nu^{3/2}\circ\mathrm{Nrd}$) is in $L^2$ |
| (I5) Quaternionic signs obstruct the archimedean comparison | Proposition S: they never do |
| (I6) $L$-algebraicity for even $n$ without the C-group | trivial representation of $D^\times$ ($n=2$): infinitesimal character $\pm\tfrac12$; C-algebraic, with parameter $1\oplus\epsilon$ after $\nu^{1/2}$ |

## 5. Minor corrections to the draft text

1. **Theorem A proof.** Name [BR10 Prop 18.2(b)] and Grbac's appendix (Cor. A.8, extended by BR) for "every cusp is a minimal antecedent". The draft cites them only in §6.
2. **§3, archimedean ring.** Cite BR Thm 3.3, Prop 3.5 and Prop 6.1 (standard-module basis and unitriangularity) instead of "the local Harish-Chandra module induction ring".
3. **§4, quaternionic infinitesimal character.** BR Lemma 13.1 is the direct source; inner-gl-speh §3.4 is a consistency computation.
4. **U(0) attributions.** By place type:
   - split p-adic places: Bernstein;
   - $\mathbf R$ and $\mathbf C$: Baruch and Vogan;
   - $\mathbf H$: BR §12 (deduced from Vogan's classification);
   - $D_v$ p-adic: Sécherre, which needs characteristic 0.

   Collectively these are BR Thm 1.1 and §7.2.
5. **Upstream links.** Replace the `Challenge.lean` links with the module files (PGL §2, note 4):
   - `Results/Clauses/NumberFields/ReciprocityModels/AdicStatement.lean`;
   - `Results/AllFields/WeilDeligne/Statement.lean`.

   State that `Gs.own` is not used for $d>1$.
6. **(3.10) erratum.** Record that Badulescu (3.10) is correct in case (a) of his Prop 3.6 and swaps the multiplicities $r\leftrightarrow s-r$ in case (b). The error is visible for $s>2$ (check 3). The derivation correctly uses (3.9).
7. **§6, the modulus $t$.** State that $t$ is read from $R$: $|\det R|$ corresponds to $|\omega|=\nu^{nt}$. "Fixed unitary central character" is the case $t=0$.
8. **Theorem B, "spherical".** Use the wording of §3.2 above.
9. **§5.** Note that relevance is implied by $c_v>0$, and add Proposition N together with examples I3 and I4.

## 6. Independent checks

Run `python3 -I checks/check_inner_gl_full_referee.py` from this directory. It is pure Python with exact arithmetic and takes about 3 minutes. All checks pass:
1. Minimal-string division equals brute-force nonnegative quotients and is unique (4,368 inputs).
2. Unitary decode-or-reject equals brute-force centred decompositions, which are unique; the decoded starts equal Theorem A's quotient (15,900 inputs).
3. Formula (6) checked three ways, in 150 cases with $s\le6$ and $b\le3s+1$:
   - (6) equals Badulescu (3.9);
   - (6) equals the MW dual of $\bar u(\tau',l)$, line by line, from Prop 3.6(b);
   - the MW implementation is itself checked as an involution that transposes Speh rectangles (Prop 2.9).

   (3.10) as printed has the wrong rank in 120 cases, all with $s>2$.
4. On those outputs:
   - the Weil part is preserved, which is (7);
   - every Jordan length is divisible by $s$ (relevance);
   - $J$ increases by exactly $kr(s-r)$, which is (7a).
5. The regrouping identity behind Theorem A′(e) holds (280 cases).
6. At quaternionic places: infinitesimal characters $\{2y\pm\tfrac12\}=X_{2h}$; trace zero over even strings; $(\phi(j)D)^2=1$ on two-dimensional blocks.
7. The C-group isogeny has kernel $\{(1,1),((-1)^{n-1},-1)\}$ and is surjective ($n\le8$).

The draft's own `node checks/check_inner_gl_support.js` also passes (5,832 tests). None of these scripts is a Lean proof or a verification of local representation theory.

## 7. Closure-contract verdict (row: Inner forms GLₘ(D))

| Test | Discharge | Verdict |
|---|---|---|
| **Domain and coverage** | All number fields $F$, all central division algebras $D$ (any local indices, including real quaternionic places), all $m$, $\ell$, $\iota$; $L$-algebraic (§§2–6) and C-algebraic (§7). Covers reducible, nonregular, nongeneric (Speh), residual, induced, non-unitary and non-isobaric constituents (Theorem B), and all nonsemisimple parameters (Prop N). Exclusions are proved, not just unproved: non-admissible $R$ (§3.1, I2); $V\notin\mathrm{Par}_H$ (Prop N(4), I3); non-algebraic representations (I6, covered by §7). Outside the target: the image of the attachment (§4.3) | **pass** with R1, R3 |
| **Two directions** | Galois→automorphic: Theorem A plus Langlands Prop 2 (supports), Theorem A′ (standard representative), Prop N (nonsemisimple). Automorphic→Galois: Theorem A via BR §18 and the pinned `AdicReciprocity`. All occurrences are actual constituents | **pass** with R1 |
| **Local–global** | Finite places, including $v\mid\ell$: Weil part always (§4); full WD including $N$ exactly when relevant, otherwise the explicit (6) with strict $J$-increase (A′(c)); exact for $\mathrm{Par}_H$ (Prop N). Archimedean: Hodge–Tate ↔ infinitesimal character (A′(d)); complex conjugation (Prop S). C-group normalization (§7). Independence of $\ell$ from the pinned `Place.Independence` for the seeds. No joint invariant is needed: $\hat H=\mathrm{GL}_n$, conjugacy is ordinary, and $S$-groups are trivial (ABPS (14)) | **pass** with R2 |
| **Packets and multiplicity** | Local L-packets are singletons (ABPS). Fibres are exactly the restricted products of $\{c_v>0\}$, with composition coefficients $c_v$ (Theorem B). Discrete: existence criterion, uniqueness, multiplicity one, cuspidal iff $h=1$ (BR 18.1–18.2). Continuous: unique labelled fibre with a unique decoration, decode-or-reject, measure zero (§6). The nonsemisimple ambiguity rule is Prop N(2). Weak shadows are separated from genuine members (I1, I3, I4) | **pass** |
| **Dependencies** | Pinned GL clauses and published theorems in §8, hypotheses checked in §2. New bridge arguments: Theorems A, B, A′, §§4–7, Props S and N. Independently reviewed here | **pass** |
| **Lean** | Not attempted; no build, test or axiom audit | **not counted** |

**Conclusion.** With R1–R3 included, the inner GLₘ(D) row satisfies the first five tests: it is a full conditional mathematical closure. Once the dossier text incorporates or links R1–R3, the row may be recorded as a full conditional mathematical case on the same footing as split PGLₙ. The Lean meter remains `.`. This settles the README's open gate for the row:
- "general induced constituents": Theorem B;
- "intrinsic ramified comparison": A′(c) and Prop N;
- "resolve every monodromy mismatch through … correctly formulated parameter description": decorated supports with the standard representative and the exact (6), not a declared equality.

It does **not** close the final assembly row, central quotients of inner type A beyond the existing reverse/forward notes, or any other row.

## 8. Dependencies

**Pinned GL** (classical reading; PGL §2 audit). The table below is restricted to what this row uses.

| Clause | Use |
|---|---|
| `LocalCorrespondence.LLC`, `IsLocalLanglandsCorrespondence` (`inj`, `surj`, `tw`, `cc`) | split local parameters of seeds and Speh factors |
| `Model.AdicReciprocity` (`galois`, `automorphic`, `cuspidal`, `representation_unique`, `form_unique`), ranks $\le n$ | seeds $U\leftrightarrow A$ |
| `Place.IsCompatible.semisimple`, `hodgeTate`, `sign`, `Independence` | full WD (including $N$, $D_{\rm pst}$ at $v\mid\ell$), Hodge–Tate and sign, for irreducible seeds |
| `Field.GeometricRepresentations` (purity) | only for the optional Galois-side test of $K_v$ at real places |
| `Gs.IsAutomorphic` (`own`) | **not used** for $d>1$; only in the consistency check Prop N(5) |

**Published.**
- [BR10] Thms 1.1, 3.3, 13.8, 18.1; Props 3.5, 5.3, 6.1, 15.1–15.4, 18.2; Lemma 13.1; §7.2 U(4); §18 last paragraph.
- [Bad08] Thm 2.7, Thm 3.1; Props 2.1, 3.6, 3.8, 5.5, 5.7; (3.9); Appendix (Grbac) Cor. A.8.
- [Séc09] U0.
- [Lan79] Lemma 1, Prop 2.
- [ABPS] §2.
- [BG14] Defs 3.1.1–3.1.2, 5.2.1; Props 5.2.2, 5.3.3.
- [JS81] Thm 4.4.
- [MW89]; [Lan76], [MW95] (spectral decomposition).
- [AC89] (via BR).
- Albert–Brauer–Hasse–Noether; Chebotarev; Brauer–Nesbitt; Flath.

## 9. References

- [ABPS] A.-M. Aubert, P. Baum, R. Plymen, M. Solleveld, *The local Langlands correspondence for inner forms of SLₙ*, Res. Math. Sci. 3 (2016). [arXiv:1305.2638](https://arxiv.org/abs/1305.2638)
- [Bad08] A. I. Badulescu, *Global Jacquet–Langlands correspondence, multiplicity one and classification of automorphic representations*, with an appendix by N. Grbac, Invent. Math. 172 (2008). [arXiv:0704.2920](https://arxiv.org/abs/0704.2920)
- [BR10] A. I. Badulescu, D. Renard, *Unitary dual of GL(n) at archimedean places and global Jacquet–Langlands correspondence*, Compos. Math. 146 (2010). [arXiv:0905.4143](https://arxiv.org/abs/0905.4143)
- [BG14] K. Buzzard, T. Gee, *The conjectural connections between automorphic representations and Galois representations* (2014). [arXiv:1009.0785](https://arxiv.org/abs/1009.0785)
- [Lan79] R. P. Langlands, *On the notion of an automorphic representation*, PSPUM 33.1 (1979). [IAS PDF](https://publications.ias.edu/sites/default/files/notion-ps.pdf)
- [Séc09] V. Sécherre, *Proof of the Tadić conjecture (U0) on the unitary dual of GLₘ(D)*, J. reine angew. Math. 626 (2009). [arXiv:math/0702023](https://arxiv.org/abs/math/0702023)
- [JS81], [MW89], [Lan76], [MW95], [AC89]: as in [PGL §13](PGL-FULL-CLOSURE.md#13-references-primary-sources).
