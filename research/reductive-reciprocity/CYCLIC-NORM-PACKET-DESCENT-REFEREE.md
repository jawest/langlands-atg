# Referee report: cyclic norm-packet descent, determinant character in every cyclic degree

**Independent referee pass, 31 December 2026.** Branch `review/opus-cyclic-descent-referee`, based on `77ffb3cefe2f774e1d2b8cb4162a3a65feae8a8a` (on `review/dot-pgl-central-bridge`). This report referees [CYCLIC-NORM-PACKET-DESCENT.md](CYCLIC-NORM-PACKET-DESCENT.md) (abbreviated "the note"). The target question: does the Galois determinant obstruction $\Delta$ equal the automorphic defect $\delta=\omega_\pi(\xi|_{J_F})^r$ as a **character** of $C=\mathrm{Gal}(K/F)$, in every cyclic degree? Showing that both are trivial at split primes does not answer it, and neither does showing they have the same order.

Scope rules followed. Spectral restriction (packet membership, Whittaker labels, multiplicity one) is treated as a **named input** owned by another referee. The noncyclic case is not discussed. No Lean build was run. The note is not edited. The gln clauses were read at `9924a353b78b2920c20fdf585ae0e302d6206451` (local mirror of the pinned repository). The finite checks are in [`checks/check_cyclic_norm_descent_referee.py`](checks/check_cyclic_norm_descent_referee.py). The script is pure Python and all checks pass: `python3 -I checks/check_cyclic_norm_descent_referee.py`.

## 0. Verdict

| Claim | Verdict | Repair / comment |
|---|---|---|
| §2 dual group, normalized cocycle, relation (1) | **Correct**, re-derived from scratch (§1 below) | None needed. Scalar, conjugacy and Frobenius conventions are consistent with gln `Matches` (geometric Frobenius) and with the torus dossier. |
| §2 $\Delta$ is a character of $C$, insensitive to $A\mapsto\zeta A$ | **Correct** | $A\mapsto\zeta A$ is conjugation by $(\mu I,(\zeta^i)_i)\in\widehat H$. Verified numerically. |
| §3 Galois orbit problem (multiplicity one, uniqueness of $A$ up to block scalars, $P^{d/a}=1$) | **Correct** | One addition is worth stating explicitly. A block-scalar change multiplies $\det A$ by $P^{m}$, where $m=n/a=(d/a)r$, and this equals $1$. That is why $\Delta$ is an invariant of $(V,e)$. |
| §3 composite-degree automorphic check | **Correct; reduces to pinned clauses exactly** (§2 below) | The note cites AC (prime degree) only. The classical source for composite degree is **Henniart 2012, Thms 1–3**. Do not cite the conjunction `Transfers`; cite the six clauses used. |
| §4 block preservation over $K'=KL$ | **Correct** | Choose the lift $t$ inside $G_L$ from the start. |
| §4 rounding at complex embeddings | **Correct** | Cite the Weil/Serre weight condition for "negated by every conjugate $c$". The imaginary quadratic $M$ is genuinely needed (§3.2 gives the smallest obstruction). |
| §4 extension from units (Kronecker, Chevalley) | **Correct** | None. |
| §4 cancellation of the auxiliary twist and $\Delta=\delta_\ell$ | **Correct, with no inversion** | The phrase "outside cyclic character" is redundant because that operation is a conjugation by §2. Say so. |
| §4 finite-place WD compatibility | **Correct as a separate add-on**, conditional on strictly stronger inputs than the global statement | These are `IsobaricReciprocityFor.compatible`→`IsExact.finite` over $L$, `IsRec.tw`, and the local torus comparison. They are listed in §3.5. |
| §5 degree-4 two-block example | **Correct** | It has $\delta=1$, so it tests block structure, not the determinant identity. The finite models below supply nontrivial $\delta$ of order 4 and of order 3. |

**Overall:** I could not break the determinant identity. $\Delta=\delta_\ell$ holds as an equality of characters of $C$ for every cyclic degree $d$, with geometric Frobenius on both sides and no inversion. It is conditional on the named inputs in §2 and §3.5. The strongest statement I would sign is in §5.

## 1. Section 2 from scratch

**Dual group.** $H'=\{(g,p)\in\mathrm{GL}_n\times R_{K/F}\mathbf G_m:\det g=Np\}$ is cut out by the character $(\det,-N)$. Hence $\widehat{H'}=(\mathrm{GL}_n\times E)/\{(zI,z^{-1}\mathbf 1)\}$ with $E=(\mathbf G_m)^d$. Next, $H=H'/\mathbf G_m$ via $a\mapsto(aI,a^r)$, and this cocharacter dualizes to the character $(M,e)\mapsto\det M\cdot(\prod e_i)^r=\det M\,b(e)$ of $\widehat{H'}$. So
$$\widehat H=\ker(\det\cdot b)\subset\widehat{H'}.$$
This agrees with the note: $(z^{-1}I,\mathrm{diag}\,z)$ is the same line. The $L$-action fixes $M$ and permutes $E$ through $C$. With the basis $f_i=t^{-i}\otimes1$ of $\mathrm{Ind}_N^G\xi$ one gets exactly $(te)_i=e_{i+1}$ and $e_h=(\xi(t^iht^{-i}))_i$ for $h\in N$. That is the note's superscript convention.

**Normalization.** Write a cocycle as $x_g=[(R_g,e_g)]$. Fixing $(e_g)_0=1$ fixes the representative, and then $c(g,h)=(ge_h)_0$, $e_{gh}=e_g(ge_h)/c$, $R_{gh}=cR_gR_h$. A coboundary $y$ with $y_{k+1}=y_k(e_t)_k/\lambda$, $\lambda^d=\prod_k(e_t)_k$, makes $e_t$ constant, hence $1$. Then $e_{t^j}=1$ for all $j$, $e_{tht^{-1}}=e_{th}=t(e_h)/(e_h)_1$, and the telescoping identity $\prod_{i<j}\alpha(t^iht^{-i})=(e_h)_j$ follows. Relation (1), including $A^d=V(t^d)$ and $\alpha(t^d)=1$, follows. For a pair $(\rho,\phi_\xi)$ the normalized matrix on $N$ is $V=\rho|_N\otimes\xi$, so it matches $\Sigma=\mathrm{BC}(\pi)\otimes\xi$, not $\otimes\xi^{-1}$. The tuple $e|_N$ is the ratios $\xi^{t^i}/\xi$, so $\alpha=\xi^t/\xi$ and $\det V=b(e|_N)^{-1}$ is the stated $\det\Sigma=\xi^n/((\xi|_{J_F})\circ N)^r$. These signs are consistent.

**The defect is intrinsic.** $\det\cdot b$ is a Galois-invariant character of $\widehat{H'}$, trivial on the scalar line because $dr=n$. Hence $\Delta=(\det\cdot b)\circ x$ is a homomorphism. It is invariant under $\widehat{H'}$-conjugation and independent of the choice of $t$ and of the normalization. For a pair, $\Delta=\det\rho\cdot(\xi\circ\mathrm{Ver})^r$, because the coordinates of an induced-torus cocycle multiply to $\xi\circ\mathrm{Ver}$ (with no permutation sign, unlike $\det\mathrm{Ind}\,\xi$). Under class field theory, $\xi\circ\mathrm{Ver}\leftrightarrow\xi|_{J_F}$ and $\det\rho_\pi\leftrightarrow\omega_\pi$. So for a pair with geometric avatars, $\Delta$ **is** the avatar of $\delta$. All the content of §4 lies in producing such a pair.

**Conventions.**
- *Scalar:* $(zI,z^{-1})$; checked above.
- *Conjugacy:* conjugating by $s=(\mu I,(\zeta^i)_i)$ with $\zeta^d=1$ and $\mu^n=\zeta^{-rd(d-1)/2}$ lies in $\widehat H$. It sends $e_t\mapsto\zeta^{-1}\mathbf 1$, which renormalizes to $A\mapsto\zeta^{-1}A$, and it leaves $V$ unchanged. Twisting by $\chi\in\mathrm{Hom}(C,\mu_d)$ is the same operation. Ordinary $\mathrm{GL}_n$-conjugation is available via $(M,c\mathbf 1)\sim(cM,\mathbf 1)$.
- *Frobenius:* gln `Matches` (`IsobaricSums/Defs.lean`) evaluates `ρ g⁻¹` where `g` satisfies `g•x − x^{Nv} ∈ 𝔓`. That is the geometric Frobenius, and the Satake multiset `satI` has product $\omega_\pi(\varpi_v)$, so $\det\rho_\pi=\omega_{\pi,\ell}$ with no $|\cdot|^{(1-n)/2}$ shift. [TORUS-FULL-CLOSURE](TORUS-FULL-CLOSURE.md) also uses geometric Frobenius. `IsRec.cc` and `IsRec.gl1` fix the same local normalization. No step mixes arithmetic and geometric Frobenius, so there is no hidden inversion.
- *Torus fibre:* for cyclic $C$, $H^1(C,E/\mathbf G_m)=0$: $H^1(C,E)=0$ by Shapiro and $H^2(C,\mathbf C^\times)=\mathbf C^\times/(\mathbf C^\times)^d=1$. So the finite torus kernel of [TORUS-FULL-CLOSURE](TORUS-FULL-CLOSURE.md) §1 vanishes here, and "the" torus cocycle of $\omega$ is well defined.

**Finite checks** (script). Each model is $G=N\langle t\rangle$ with explicit $\theta=\mathrm{Ad}\,t|_N$ and $z=t^d$. It contains a genuine $\rho$ of $G$ and a character $\xi$ of $N$ that is *not* $t$-invariant, so $\alpha\neq1$. The script normalizes exactly as in §2 and verifies every identity above on random pairs. It checks $\Delta=\det\rho\cdot(\xi\circ\mathrm{Ver})^r$, with the transfer computed independently using representatives $t^i$. It then **re-solves $A$ from $(V,\alpha)$ alone** (null space of the first equation of (1)), fixes $A^d=V(t^d)$, and compares $\det A$ with $\delta(t)^{\pm1}$:

| Model | $d$ | blocks $a$ × dim | $\delta(t)$ | null space dim | $\det A$ |
|---|---|---|---|---|---|
| $Q_8^2\times\mathbf Z/4$, $t$ swaps | 4 | 2 × 2 | $i$ (order 4) | 2 | $i$, never $-i$ |
| same, other $\lambda$ | 4 | 2 × 2 | $1$ | 2 | $1$ |
| $\mathbf Z/7\times\mathbf Z/6$, $t$ acts by $3$ | 6 | 6 × 1 | $e^{2\pi i/3}$ (order 3) | 6 | $e^{2\pi i/3}$, never $e^{-2\pi i/3}$ |
| $Q_8^3\times\mathbf Z/6$, $t$ 3-cycles | 6 | 3 × 2 | $e^{2\pi i/3}$ (order 3) | 3 | $e^{2\pi i/3}$ |
| same, other $\kappa,\lambda$ | 6 | 3 × 2 | $1$ | 3 | $1$ |

The null-space dimension equals the orbit length $a$, which confirms "unique up to block scalars". All random solutions give the same $\det A$. With $\alpha$ of order 7 (third row), the reversed orientation $\alpha\mapsto\alpha^{-1}$ leaves only a 5-dimensional solution space, so no invertible $A$. The convention error would therefore be *detected* there, not silently inverted. (With quadratic $\alpha$, as in the $Q_8$ models, orientation is invisible on $\alpha$ by nature.) These checks cover the §2–3 algebra and the transfer identity. They do not test class field theory itself.

## 2. Composite-degree descent against the pinned clauses

All clause names are from `Results/Clauses/AutomorphicForms/Transfer/Statement.lean` at `9924a35`. The decisive fact: `CycExt k K d s σ η` (`Challenge.lean:1775`) puts **no primality condition on `d`**. It only requires a surjection $\mathrm{Gal}_k\to\mathbf Z/d$ with kernel $\mathrm{Gal}_K$, sending $s$ to $1$, and $\eta$ the Artin character of a faithful $\chi$. So `Cyclic` and `Descent` are pinned in arbitrary cyclic degree. The note's composite-degree steps use:

| Step in note §3 | Clause used | Exact content used |
|---|---|---|
| CycExt instances for $L_0/F$, $K/L_0$, $K/L_1$ | `Existence` (2nd conjunct) | surjective $\xi$ with kernel $\mathrm{Gal}\,K$ ⇒ `∃ s σ η, CycExt k K d s σ η` |
| $\pi$ induced from $\tau$ on $L_0$ | `Descent` (2nd conjunct) | `τ.f.Unitary → ((∃ π, π.f.Unitary ∧ IsInduction C.le {π} {τ}) ↔ τ.f.tw η = τ.f)`, applied to the generator $\eta$ of $\mathrm{Gal}(L_0/F)^\vee\subset\mathrm{Stab}(\pi)$ |
| conjugates of $\tau$ distinct; converse induction cuspidal | `Galois` (3rd conjunct, `GalOver`) | `B'.card = 1 ↔ B.card = 1 ∧ ∀ σ ∈ aut h, cjI σ B = B → σ = 1`, and `IsBaseChange h B' (∑ σ, cjI σ B)` |
| $\mathrm{BC}_{K/L_0}\tau$ cuspidal | `Cyclic` (2nd conjunct) | `A'.card = 1 ↔ A.card = 1 ∧ ∀ j < d, twI (η.pow j) A = A → j = 0` |
| conjugates stay distinct over $K$; uniqueness up to $C^\vee$ | `Cyclic` (3rd conjunct) | for cuspidal unitary $X,A$: `IsBaseChange C.le X A' ↔ ∃ j < d, X = twI (η.pow j) A` |
| constituent descends to fixed field of its stabilizer | `Descent` (1st conjunct) | `π.f.Unitary → ((∃ τ, τ.f.Unitary ∧ IsBaseChange C.le {τ} {π}) ↔ π.f.cj σ = π.f)` |
| twist commutes with induction; BC transitive and additive | `Induction`, `BaseChange` | `IsInduction h B A ↔ IsWeakAutomorphicInduction h B A`, `IsBaseChange h A B ↔ WBC h A B` (cofinite Satake equality), plus `∃!` |

I checked each implication of the note's §3 against these clauses and found no gap. Two steps deserve a remark. (i) In "extend the twist to $C$": a character $\mu$ of $\mathrm{Gal}(K/L_0)$ with $\tau\otimes\mu=\tau$ extends to $\tilde\mu\in C^\vee$, and $\pi\otimes\tilde\mu=\pi$ forces $\tilde\mu\in\mathrm{Gal}(L_0/F)^\vee$, i.e. $\mu=1$. The same argument applies to $\tau^\sigma=\tau\otimes\mu$ and then gives $\tau^\sigma=\tau$, so $\sigma=1$. (ii) "Isobaric uniqueness" is available inside the pinned clauses: apply `BaseChange` to $k\le k$, where `IsBaseChange` holds for both and `∃!` forces equality. It is also classical (Jacquet–Shalika).

**Classical reading.** The note cites only [AC III 4.2, §6], which covers prime degree. For composite cyclic degree the classical statements are **Henniart, *Induction automorphe globale pour les corps de nombres*, Bull. SMF 140 (2012)**:
- Thm 1: $\mathrm{BC}(\pi)=\Pi_1\times\cdots\times\Pi_1^{\sigma^{\delta-1}}$ with $\delta=|X(\pi)|$, where $\Pi_1$ is cuspidal with stabilizer $\langle\sigma^\delta\rangle$ and the fibre is $X$-twists. This is precisely the note's "exactly one orbit of $a$ distinct cusps".
- Thm 2: the image of base change.
- Thm 3 and §2.7: automorphic induction, its image and fibres.

Henniart 1.6 explicitly warns that the prime-degree results of [AC III] do **not** give the composite case by successive prime descents without extra work. The note's sentence "not inferred merely by iterating invariant descent" is right in spirit but should cite Henniart. With that citation, the pinned `Cyclic`/`Descent` in composite degree are classical theorems, not stronger inputs.

**Flags on stronger input.** The note cites "the pinned Transfers clauses". The conjunction `MainClauses.ArithmeticGeometry.Transfers` also contains `Mackey`, `LanglandsGroup`, `TransferOnLanglandsGroup` and `GlobalParameters`, which are far stronger (a global Langlands group) and are **not used**. The note should name only `BaseChange, Induction, Galois, Cyclic, Descent, Existence`. `Galois` and `BaseChange`/`Induction` are pinned for *all* extensions, but the note uses them only for cyclic (hence classical) ones: $L_0/F$, $K/L_0$, $K'/K$, $L/F$, $K'/L$. Of `IsobaricReciprocity`, the global argument uses only `galois`, `automorphic`, `form_unique`, `representation_unique` and the clause `compatible: IsIrreducible ρ ↔ A.card = 1`. Even these are a conjectural input (Langlands reciprocity for all L-algebraic isobaric GL), and the "classical reading" is an interpretation, not a theorem. The rest of `compatible` (`IsExact`, which packages Ramanujan via `tempered` and full WD via `finite`) is used only by the local add-on (§3.5).

## 3. Attack on §4

### 3.1 Preservation of all blocks — holds
Restricting to $G_{K'}$ (index 2 in $G_K$) creates a new intertwiner only through a quadratic $\varepsilon$ with $\mathrm{Hom}_{G_K}(\varepsilon,V_i^\vee\otimes V_j)\neq0$. There are at most $n^2$ such characters in total, and semisimplicity is not needed. For $M=\mathbf Q(\sqrt{-p})$ with $p$ unramified in $FK$, the restriction $\varepsilon_M|_{G_K}$ is ramified above $p$. These are pairwise distinct, and $M\not\subset K$ gives $K\cap L=F$ (because $[L:F]=2$). With $p\equiv-1\pmod{8q}$ the prime $q$ splits in $M$, so every place over $q$ splits in $L$. The note omits one detail: **choose the lift $t\in G_L$**. This is possible because $G_L\to C$ is onto. It is needed so that the normalized cocycle of §2 restricts to $G_L$ with the same $t$.

Transitivity and distinctness over $K'$ are all that §3 uniqueness needs. It does not need irreducibility of the pair over $L$. A conjugated pair-solution $A'$ satisfies (1) for the same $(V|_{K'},e)$, so $A'=AD$ with $D$ block-scalar, and $\det D=P^{m}=1$.

### 3.2 Rounding at complex embeddings — holds; smallest obstruction to removing $M$
The within-fibre differences of the exponents of $\xi_0$ are the exponents of the algebraic unitary characters $\xi_0^{t^j}/\xi_0$. For an algebraic Hecke character with integral type $n$, the unit theorem forces $n_\tau+n_{c'\tau}=w$ for **every** conjugate $c'$ of complex conjugation (Weil; Serre, *Abelian ℓ-adic representations*, Ch. II), and unitary means $w=0$. Hence $u_{c'\tau}=-u_\tau$. Since $L\supset M$ with $M$ imaginary, every $c'$ swaps "above $\iota$" and "above $\bar\iota$". Floor on one side and ceiling on the other then gives $a_{c'\tau}=\lceil -u_\tau\rceil=-\lfloor u_\tau\rfloor=-a_\tau$ for all $c'$ simultaneously, including at half-integers. The script checks this exactly, with `Fraction`, on 2000 random configurations.

*Obstruction showing $M$ is needed.* If some $c'$ stabilizes an $L$-fibre (for example $L=F$ and $K$ CM), then $u_\tau=1/2$, $u_{c\tau}=-1/2$ in one fibre admits no integral $a$ with $a-u$ constant on the fibre and $a_c=-a$. Concretely, take $K=\mathbf Q(i)$ and $\xi_\infty(z)=z/|z|$, which is a Hecke character since it has finite order on units. Then $\xi^c/\xi$ is algebraic, but $\xi/(\gamma\circ N)$ is non-algebraic for every unitary $\gamma$ of $\mathbf Q$. The auxiliary imaginary quadratic is therefore not cosmetic.

### 3.3 Extension from units — holds
$m(u)=\prod\tau(u)^{a_\tau}$ is a unit all of whose conjugates have absolute value one. The weight condition holds for all $c'$, so $m(u)$ is a root of unity by Kronecker. $\xi_{0,\infty}$ has finite image on units (the finite part is a character of a profinite group). So $\gamma_\infty^d$, and hence $\gamma_\infty$, has finite image on $\mathcal O_L^\times$. $\gamma_\infty$ is well defined because the ratio's exponents are constant on fibres and $N:(K'\otimes\mathbf R)^\times\to(L\otimes\mathbf R)^\times$ is a surjective open map. Chevalley's congruence theorem gives a level $U$ with $U\cap\mathcal O_L^\times\subset\ker\gamma_\infty$. The prescription on $L^\times(L\otimes\mathbf R)^\times U$ is consistent, and it extends by divisibility of $S^1$. $\gamma$ is unitary because $\xi_0$ and $m$ are.

### 3.4 Cancellation of the auxiliary twist and the global identity — holds
For $x\in J_L$, $N_{K'/K}x=N_{L/F}x$, so $\xi_0|_{J_L}=(\xi|_{J_F})\circ N_{L/F}$, and $(\gamma\circ N_{K'/L})|_{J_L}=\gamma^d$. Hence
$$\omega_{\pi'}(\xi'|_{J_L})^r=(\omega_\pi\circ N_{L/F})\gamma^n\,((\xi|_{J_F})\circ N_{L/F})^r\gamma^{-dr}=\delta\circ N_{L/F}.$$
$\mathrm{BC}_{K'/L}\pi'\otimes\xi'=\mathrm{BC}_{K'/K}\Sigma$. $\pi'$ is L-algebraic because $L$ is totally complex and `IsBaseChange.complex` transports the weights. The pair $(\rho_{\pi'},\phi_{\xi'})$ has $\Delta_{\rm pair}=$ avatar of $\delta\circ N_{L/F}$ by §1. Its restriction to $G_{K'}$ agrees with $V|_{G_{K'}}$ (`Matches`, Chebotarev, `representation_unique`). Its torus part is the base change of $\omega$, and the normalized tuples coincide because $\gamma\circ N$ is $t$-invariant. By §3 uniqueness, $\Delta|_{G_L}=\delta_\ell|_{G_L}$, and surjectivity of $G_L\to C$ gives $\Delta=\delta_\ell$.

The "outside cyclic character" in the note is $A\mapsto\chi(t)A$, which is a conjugation by §1. It can be dropped.

### 3.5 Finite-place WD compatibility — separate and strictly stronger
Global existence and $\Delta=\delta_\ell$ use only §2's clause list plus the global torus comparison. The local statement at a given finite $v$ needs more: choose $L$ split at $v$, so that $L_w=F_v$ and $K'\otimes_LL_w=K\otimes_FF_v$. Then it additionally needs:
1. `IsobaricReciprocityFor.compatible` → `IsExact.finite` for $\pi'$ over $L$ at $w$. This is the full WD class at **every** finite place, with monodromy. It is strictly stronger than `Matches` (cofinite Satake). Classically it is known only in restricted (regular algebraic, mostly polarizable) settings, so it is a named strong input.
2. `IsBaseChange.fin` at split $w\mid v$, where `resP` is the identity, giving $\pi'_w=\pi_v\otimes\gamma_w$.
3. `IsRec.tw` (local twist compatibility) in `IsRecs` (`Challenge.lean:1590`).
4. The local torus comparison of [TORUS-FULL-CLOSURE](TORUS-FULL-CLOSURE.md) §3 for $R_{K'/L}\mathbf G_m$ at $w$.

The twist $(\gamma_wI,\gamma_w^{-1}\mathbf 1)$ is exactly the scalar line killed in $\widehat{H'}$, so it cancels. The global $\widehat H$-conjugacy (including $\zeta$-scaling) restricts to local conjugacy. The output is: the local WD class of the parameter at $v$ is $\widehat H$-conjugate to the image of $(\mathrm{rec}\,\pi_v,\mathrm{rec}_T\,\xi_v)$, independent of the $C^\vee$-representative of $\pi$. That is the note's "transported parameter". As the note says, it is not an endoscopic normalization. The `frobenius` clause is not needed beyond what `IsExact.finite` already asserts.

## 4. The §5 example

I verified it by hand, and the arithmetic is in the script:
- $11\equiv1\pmod5$ and $(5/11)=1$.
- $N(4+\sqrt5)=11$, and $\varepsilon_b$ is ramified only at $(4+\sqrt5)$.
- The $S_3$ field meets $\mathbf Q(\zeta_5)$ trivially, because its only abelian subfield is $\mathbf Q(\sqrt{-3})\not\subset\mathbf Q(\zeta_5)$.
- $\tau\not\simeq\tau^\sigma$ because $\varepsilon_{11}\notin\{1,\varepsilon_{-3}\}$ over $\mathbf Q(\sqrt5)$. Over $K$ the two blocks differ by ramification above $11$.
- $\det\mathrm{Ind}\,\tau=\varepsilon_5^2\cdot(\varepsilon_{-3}|_{L_0})\circ\mathrm{Ver}=\varepsilon_{-3}^2=1$.

So $a=2$, $\delta=1$, and the parameter exists. Because $\delta=1$, the example does not exercise the determinant identity. The $Q_8^2$ model (order-4 defect) and the two degree-6 models (order-3 defect) do.

## 5. Strongest statement I would sign

Let $K/F$ be cyclic of any degree $d\ge2$, $n=dr$, and $\omega$ an algebraic unitary character of $T=R^1_{K/F}\mathbf G_m$. Fix $\ell$, $\iota$ and geometric Frobenius. Assume:
- (a) `BaseChange`, `Induction`, `Galois`, `Cyclic`, `Descent`, `Existence` of the pinned Transfer clauses, used only for cyclic extensions. Classically these are AC III together with Henniart 2012 Thms 1–3.
- (b) `IsobaricReciprocityFor.{galois, automorphic, form_unique, representation_unique}` and the cuspidal ↔ irreducible part of `compatible`, over $K$, $K'$ and the fields $L=FM$.
- (c) Global torus reciprocity for $T$, $R_{K'/L}\mathbf G_m$ and $\mathrm{GL}_1$, in the same normalization.

Fix a unitary Hecke extension $\xi$ of $\omega$. Then:
- $\widehat H$-conjugacy classes of irreducible geometric $L$-parameters with torus projection $\omega$ correspond bijectively to $C^\vee$-orbits of unitary cuspidal $\pi$ on $\mathrm{GL}_n/F$ with $\Sigma=\mathrm{BC}(\pi)\otimes\xi$ L-algebraic and $\delta=\omega_\pi(\xi|_{J_F})^r=1$.
- More precisely, $V\leftrightarrow\Sigma$ matches block data, and the number of blocks is $|\mathrm{Stab}_{C^\vee}\pi|$.
- For every such block datum, **$\Delta=\delta_\ell$ as characters of $C$**. So the datum extends to an $\widehat H$-parameter iff $\delta=1$, for every cyclic degree, with no inversion.

Adding `IsExact.finite` over the auxiliary $L$, `IsRec.tw` and the local torus comparison, the local WD class at each finite $v$ is the transported one, up to $\widehat H$-conjugacy.

**Not signed:**
- The spectral half (which members occur, each once). That is a named input under separate review.
- Real-place L-algebraicity of $H$ beyond the labelled weight test (the note's §6 already says so).
- Any noncyclic statement.

**Requested edits to the note (none changes a conclusion):**
- Cite Henniart 2012 for composite degree.
- Replace "the pinned Transfers clauses" with the six named clauses.
- Choose $t\in G_L$.
- Drop or explain "outside cyclic character".
- Cite Weil/Serre for the weight condition.
- Add the one line $P^{(d/a)r}=1$.
- Label §3.5's inputs as the extra local hypotheses.
