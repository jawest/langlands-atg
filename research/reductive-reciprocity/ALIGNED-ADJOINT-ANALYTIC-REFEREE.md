# Referee report: analytic inputs of ALIGNED-ADJOINT-MOMENTS.md

Target: [ALIGNED-ADJOINT-MOMENTS.md at ba79d449](https://github.com/jawest/langlands-atg/blob/ba79d449a40974ab6ceaed610f64106032f3d7f7/research/reductive-reciprocity/ALIGNED-ADJOINT-MOMENTS.md), abbreviated **N**.

**Scope.** This report covers §§2, 3, 6, 7 of N, plus the parts of §§1, 4, 5 that they use. The matrix and finite-order checks in §§4, 5, 8 were not rerun, as instructed. Their conclusions are taken as given and are labelled as such below.

**Overall verdict.**
* No fatal gap.
* The GL₆ triple-moment argument (§3) and the Hilbert modular density-one theorem (§7) both survive every attack below.
* Four points need precise wording; corrected statements and proofs are given in §5 of this report:
  - the domain of the continuation hypothesis in §6;
  - the source of absolute convergence in §2;
  - nonvacuity of the tower clause;
  - relative versus absolute density.

## 1. Primary sources (checked against the PDFs)

| N cites | Checked statement | Verdict |
|---|---|---|
| [Gelbart–Jacquet (9.3)](https://numdam.org/item/10.24033/asens.1355.pdf) | Ann. Sci. ENS 11 (1978). If `σ ≇ σ⊗χ` for every χ ≠ 1, the lift to GL₃ is cuspidal. | correct |
| [Kim–Shahidi, Duke 112 (2002), Thm 3.3.7](https://www.math.purdue.edu/~fshahidi/articles/Kim%20%26%20Shahidi%20%5B2002%2C%2021pp%5D---Cuspidality%20of%20symmetric%20powers%20with%20applications.pdf#page=10) | `A⁴(π)=Sym⁴π⊗ω⁻¹` is cuspidal except in the dihedral, tetrahedral and octahedral cases (Thm 2.2.2 covers `A³`). | correct (note 1 below) |
| [Kim–Shahidi, Annals 155 (2002)](https://arxiv.org/pdf/math/0409607#page=2) | arXiv math/0409607 is the Annals paper; it gives the functorial product GL₂×GL₃→GL₆. | correct |
| [Ramakrishnan–Wang, Thm A](https://www.its.caltech.edu/~dinakar/papers/cusp-coh.pdf#page=2) | `π′⊠π` is cuspidal unless (a) `π′` is nondihedral and `π` is a twist of `Ad(π′)`, or (b) `π′` is dihedral with a cubic non-normal condition. | correct; only (a) is relevant |
| [Newton–Thorne, Thm A](https://arxiv.org/pdf/2212.03595#page=1), [Annals 203 (2026) 283–347](https://annals.math.princeton.edu/2026/203-1/p04) | F totally real, π cuspidal non-CM, `π_∞` **essentially square-integrable**. Then `Sym^{n-1}π` is cuspidal for all n, compatible with `rec` at **every** place. | correct (note 2 below) |
| [Henniart, BSMF 140 (2012), Thms 1–4](https://numdam.org/item/10.24033/bsmf.2622.pdf#page=5) | "Induction automorphe globale pour les corps de nombres". Thm 1 covers cyclic `E/F` of any degree: `BC(π)` is `Π₁×⋯×Π₁^{σ^{δ-1}}`, with δ the number of characters of `E/F` that fix π. Thm 2 gives the image of base change. | correct; Thm 1 is the "cyclic fibre theorem" of §7 |

**Notes on the table.**
1. Kim–Shahidi normalise `A⁴` by `ω⁻¹`. N's `B=Sym⁴⊗ω⁻²` is the self-dual normalisation, and cuspidality is the same.
2. Newton–Thorne's Theorem A has no parity condition; parity enters only in their definition of "regular algebraic" (footnote 2), and the general case is deduced from that one. N's phrase "discrete series up to twist at all infinite places" is exactly the hypothesis.

## 2. Verdicts per claim

| Claim | Location | Verdict |
|---|---|---|
| Measure (2): `E1=1`; powers `k≥2` negligible for bounded indicators; relative Dirichlet density among type-`U` places; absolute type density 2/9 | [§2 L70–92](https://github.com/jawest/langlands-atg/blob/ba79d449a40974ab6ceaed610f64106032f3d7f7/research/reductive-reciprocity/ALIGNED-ADJOINT-MOMENTS.md#L70-L92) | **correct**. `v` inert in `L` gives `Nw=Nv³`, negligible. `v` split in `K` has weight 0. `\|1-η\|²=3` on the rest. Chebotarev gives `\|U∖1\|/9=2/9`. |
| `X+1=\|α^k+β^k\|²`, so `X≥-1`, including complementary series | L94–97 | **correct**. Both the tempered case `ᾱ=α⁻¹` and the complementary case `ᾱ=β⁻¹` give `2+u+u⁻¹`, using `\|αβ\|=1`. |
| Pole dictionary (3) | L99–112 | **correct.** The coefficient of `η^k` belongs to `L(s,P×R^∨⊗η)`, which has a pole iff `R≅P⊗η`; the set of twists is symmetric. Nonvanishing on `Re s=1` (Shahidi) and the `<1/2` local exponent bound make partial and complete L-functions interchangeable. The sentence on absolute convergence needs precision (G2). |
| Self-dual and no-self-twist reductions; marginal moments 0, 1, 1, 3; formula (4) | L114–123 | **correct.** Rank 5 excludes `B≅B⊗η`, because a cubic self-twist forces induction from `K`, so 3 divides the rank. Cuspidal `Sym⁴` excludes the tetrahedral `A≅A⊗η`. |
| `P_ij=π_i⊠A_j` is cuspidal and has no η-self-twist; `P_ij`, `P_ik` are self-dual up to the same `ω_{π_i}⁻¹`; formula (5) | [§3 L125–138](https://github.com/jawest/langlands-atg/blob/ba79d449a40974ab6ceaed610f64106032f3d7f7/research/reductive-reciprocity/ALIGNED-ADJOINT-MOMENTS.md#L125-L138) | **correct**; see §3 below |
| `P_ij≇P_ik`, hence `E X₀X₁X₂=0` with all powers (part 1) | L140–163 | **correct, unconditional given the setup** (`C₁`, `C₂`, unrelatedness); see §3 below |
| Higher matches, table, `H`-bound | §4 | finite certificate **not rerun**; the analytic inputs used there are (3) and (6), which are correct |
| Exact inequality `P(x,x,y)≥0`, growth bound, moment test (7) | §5 | Gram certificate **not rerun**. The analytic deduction "`limsup E_sP<0` gives positive lower relative density" is correct, since `P≥-C·1_distinct` pointwise at every powered place. |
| Numerator of `E_sM₇₇` is `log` of (1); one-sided continuation suffices; signed order `2p₀-p₁-p₂` | [§6 L306–347](https://github.com/jawest/langlands-atg/blob/ba79d449a40974ab6ceaed610f64106032f3d7f7/research/reductive-reciprocity/ALIGNED-ADJOINT-MOMENTS.md#L306-L347) | **correct after G1.** The pole sign is right: a pole of (1) of order `m` gives `E M₇₇=m/2≥1/2`, above the threshold ≈ 0.02297; a regular point gives `≤0`. The cyclic-symmetry step needs `η∘θ=η`, which holds because `Gal(K/F)` is abelian (not stated in N; see G4). |
| `C₃…C₇` ⇒ part 2 with no extra hypotheses | L341–347 | **correct** (conditional on the lifts; the §4 rows are not rerun). A self-twist of `Q₇` only lowers `E M₇₇` to `-1`, which is harmless. |
| No self-twist of `Q_r` from `End(Q_r)=⊕Q_j`; Sato–Tate marginal by moments; finite-order confinement; product law; diagonal null | [§7 L349–380](https://github.com/jawest/langlands-atg/blob/ba79d449a40974ab6ceaed610f64106032f3d7f7/research/reductive-reciprocity/ALIGNED-ADJOINT-MOMENTS.md#L349-L380) | **correct**; see §4 below |
| Hilbert application via Newton–Thorne, any twist, towers | L382–392 | **correct; unconditional for Newton–Thorne inputs.** Tower clause: correct but needs a nonvacuity remark (G3). "Prime" is unnecessary by Henniart Thm 1. |

## 3. Attempt to break the GL₆ triple moment (§3)

Every step was re-derived.

* **Cuspidality of `P_ij`.**
  - `Ad(π_i)` is cuspidal, so `π_i` is nondihedral by Gelbart–Jacquet.
  - Unrelatedness of `σ_j=λ^{θ^j}A_j` is the same as unrelatedness of the `A_j`.
  - So RW(a) fails, and `P_ij` is cuspidal. Its central character `ω_{π_i}³` is unitary.
* **No η-self-twist of `P_ij`.**
  - (3) gives `E\|tr P_ij\|² = 1-[P_ij≅P_ij⊗η]`.
  - Directly, `E(1+X_i)X_j² = E X_j²+E X_iX_j² = 1+0`.
* **No twisted match between `P_ij` and `P_ik`.**
  - `P^∨=P⊗ω_{π_i}⁻¹` for both transfers.
  - So `P_ij≅P_ik⊗η` dualises to `P_ij≅P_ik⊗η⁻¹`, which forces `P_ik≅P_ik⊗η²`. This was excluded above.
  - Hence `E X₀X₁X₂=[P_ij≅P_ik]`.
* **Support analysis.** Suppose `P_ij≅P_ik`.
  - Then at every good powered place, `a>0` implies `b′=c`, by cancelling `tr π_i≠0`. Under rotation by θ this holds for all three cyclic choices.
  - The only solutions are `(t,t,t)` and the permutations of `(t,0,0)`. I checked this case by case.
* **Case where two `B`'s are equal.**
  - Rotation makes all three `B`'s equal.
  - On a triple `(t,0,0)` with `t≠0`, the multiset `{1,ω,ω,ω²,ω²}` forces the third ratio to have order 3, so `t=0`.
  - Hence all triples are constant, giving `A_i≅A_j` by strong multiplicity one. This contradicts `E(X_i-X_j)²=2`.
* **Case where the `B`'s are pairwise distinct.** I verified `ES₁=3`, `ES₁²=6+6=12`, `EP=1` and `EP²=3+1=4`.
  - The step `E(S₁P)=3E(a²b′)=6` is legitimate because **pointwise** on the support `a·ab′=b′·ab′=c·ab′=a²b′`. This holds term by term in `E_s`, not just in the limit.
  - Together these give `E(S₁-P-2)²=0`.
  - The constant triples contribute `E(a²b′-2ab′)=2-2=0` to `E a²(a-2)`.
  - On the rest, `a²(a-2)=a²(S₁-P-2)`. Cauchy–Schwarz for the positive measures `E_s`, with `Ea⁴=14`, sends this to 0.
  - But `E(a³-2a²)=5-4=1`. Contradiction.
* **Moments used.** Every moment involved has degree at most 2 in each variable. It reduces to `A`, `B` and the pairs `(A,B)`, so no lift beyond `Sym⁴` enters.
* **Verdict.** `E X₀X₁X₂=0` holds unconditionally from `C₁`, `C₂` and unrelatedness. I found no counterexample route: any `P_ij≅P_ik` contradicts either strong multiplicity one or a computed moment.

## 4. Attempt to break the density-one theorem (§7)

* **No self-twists.**
  - `Q_r⊗Q_r^∨=⊕_{j≤2r}Q_j` at good places.
  - `L(s,Q_j⊗χ)` is entire and nonvanishing at 1 for j≥1. So `L(s,Q_r×Q_r^∨⊗χ)` has a pole at 1 iff χ=1.
  - This uses `C_j` for `j≤2r`, which Newton–Thorne supplies.
* **Marginal law.**
  - `E q_j=0` for j≥1 and `E1=1`. Bounded even moments give tightness and uniform integrability.
  - Moments determine the compactly supported Sato–Tate pushforward on `[-1,3]`.
  - Ramanujan is not used.
* **Confinement.**
  - Suppose `Q_{r,i}≅Q_{r,j}` and the ratios `u,v` satisfy `{u^a}=\{v^a\}` for `\|a\|≤r`.
  - Then `v=u^h` and `u=v^{h′}`. If `u` has infinite order, this forces `h=±1`, so `X_i=X_j`. This includes real `u≠1` from complementary series.
  - Otherwise `u` is a root of unity of order `≤2r+2`, so `X_i` lies in a finite set `F_r` and `X_j` is bounded there.
  - Portmanteau for the closed set `F_r` under an atomless limit gives `limsup E_s 1_{F_r}=0`.
  - Hence `E(X_i-X_j)²=0≠2`.
* **Twisted matches.**
  - Self-duality turns a twisted match into a self-twist by η², which is excluded.
  - Matches between different indices are excluded by rank.
* **Product law.**
  - The joint moments of `(X_i,X_j)` are the product moments, and the products `q_a(x)q_b(y)` span all polynomials.
  - The closed diagonal has product measure 0. A union bound over three pairs then gives relative density one.
  - Powers `k≥2` carry zero mass for indicators.
* **Scope and twists.**
  - Newton–Thorne Thm A requires only "non-CM, `π_∞` essentially square-integrable". This covers twists and non-paritious weights, and excludes weight one.
  - `Q_r` is invariant under `π↦π⊗χ`.
  - Non-CM implies nondihedral, hence `C₁`. It also excludes the tetrahedral and octahedral cases, hence `C₂`.
* **Towers.**
  - By induction up a cyclic tower, every `Q_j` stays cuspidal (Henniart Thm 1 with δ=1), because `Q_j` has no self-twists over each step.
  - Good-place compatibility comes from Arthur–Clozel; Newton–Thorne gives it at all places.
  - The prime-degree restriction is not needed.
* **Verdict.** Correct. The theorem is unconditional for the Newton–Thorne class over totally real `L`, and for its cyclic-tower base changes whenever the packet hypotheses hold over the top field.

## 5. Gaps and corrected statements

**G1 (§6, domain of "continue along `[1,∞)`").** "Continues holomorphically along the real ray" is ambiguous. The identity-theorem step needs a connected domain.

*Corrected hypothesis.*
* Let `σ₁` be such that the three formal Euler products converge absolutely for `Re s>σ₁`.
* Assume (1) extends holomorphically to an open connected `Ω ⊇ {Re s>σ₁} ∪ U`, where `U` is a neighbourhood of `[1,∞)`.

*Proof.*
* Write the weighted log series as `P⁺(s)-N(s)` with nonnegative coefficients.
* `N` converges absolutely for `Re s>1`:
  - a negative term has one factor `\|q₇(x)\|≤15` with `x∈[-1,3]` (indeed `q₇>0` for `x>3`);
  - the other factor satisfies `\|q₇(y)\|≤C(1+q₆(y)²)`;
  - `Σ weights·q₆(X)²` is the diagonal weighted Rankin series of `Q₆`, which converges for `Re s>1`. This uses `C₆`.
* Let `s₀` be the real abscissa of `P⁺` and suppose `s₀>1`.
  - On `Ω∩{Re s>s₀}`, which is connected, `exp(P⁺-N)=(1)` by uniqueness from the far right.
  - So (1) is real and positive on `(s₀,∞)`.
  - `P⁺` is nonnegative and increases as `s↓s₀`, so (1) at `s₀` is a limit of values `≥exp(-N(s₀)-c)>0`, hence nonzero.
  - So `log(1)` is holomorphic on a disc `D∋s₀`, and `P⁺=log(1)+N` there. This continues `P⁺` across its abscissa, contradicting Landau's theorem for generalized Dirichlet series with nonnegative coefficients.
* Hence `P⁺` converges for `s>1`, `E_sM₇₇=log(1)(s)/(2log(1/(s-1)))` on `(1,∞)`, and holomorphy at 1 gives `limsup≤0`.

**G2 (§2, absolute convergence).** N writes "Diagonal logarithms converge absolutely for real `s>1` by nonnegativity and Landau's theorem, starting far to the right". That route needs nonvanishing of `L(s,P×P^∨⊗η^a)` on `(1,∞)` before it can take logarithms.

The direct citation is better: Jacquet–Shalika, *Euler products I*. For unitary cuspidal `P`, `R`, the Euler product of `L(s,P×R^∨)` converges absolutely for `Re s>1`. I did not verify the proposition number, so none is given here. Mixed terms then follow by Cauchy–Schwarz, as N says. The conclusions of (3) are unchanged.

**G3 (tower nonvacuity).**
* If the base `F₀` of the tower satisfies `θF₀=F₀` and `π₀^θ≅π₀⊗χ`, for example `F₀⊆F`, then `π_L^θ≅π_L⊗χ_L`. In that case the unrelatedness hypothesis fails.
* The clause is nonvacuous: take `F₀` a non-Galois totally real cubic field with `S₃` closure `M`, `F=ℚ(√d,i)` and `L=M(i)`.
  - Then `F₀⊂M⊂L` are quadratic steps, `L/F` is cyclic cubic, and `L` is not totally real.
  - Take `π₀` special (a twist of Steinberg) exactly at one prime `𝔭₁` of `F₀` above a prime `p` that splits completely in `L`.
  - Then `π_L` is special exactly above `𝔭₁`.
  - That set is `H·𝔓` for `H=Gal(L/F₀)`. It is not θ-stable, since `θ∉H` and `Gal(L/ℚ)` acts simply transitively on the primes above `p`.
  - Twisting preserves the special locus, so `π_L^θ` is not a twist of `π_L`.
  - A locally cyclic `K⊃L` with group `C₃²` over `F` comes from adjoining a cyclic cubic extension of `F`. It should be split at the primes ramified in `L/F`, and its own ramified primes should split in `L`. Class field theory with prescribed local behaviour gives one, and Grunwald–Wang has no exceptional case in degree 3. I did not construct it explicitly.

**G4 (relative versus absolute density; implicit invariance).**
* Part 4 gives a **relative Dirichlet density** of exactly 1, among the places `v` of `F` with `D_v=U`. Equivalently, it is relative density 1 among places `w` of `L` inert in `K`.
* The absolute Dirichlet density among all places of `F` is `2/9`. The limit exists.
* Parts 2 and 3 give only **positive lower relative Dirichlet density**. The constant comes from `limsup E_sP<0`, or `≥1/7` in the index-six branch of §4.
* Natural density is not claimed by N. An upgrade by Wiener–Ikehara with Shahidi's nonvanishing on `Re s=1` looks plausible for part 4, but I did not check it.
* N should state that `η∘θ=η`, because `K/F` is abelian. The θ-invariance of the weights in (2), used in §6's reduction of `E_sM₇₇` to the pair `(0,1)`, depends on it.

## 6. Nonvacuity after alignment and unrelatedness

* **Alignment costs nothing.**
  - `λ^θ/λ=η^{-b}` is solvable by a unitary Hecke character λ of `L` if and only if `η` is trivial on `C_F⊂C_L`.
  - Proof: `x↦θx/x` has kernel `C_L^θ=C_F`. By Hilbert 90 for idèle classes (`Ĥ^{-1}(C₃,C_L)=0`), its image is the closed subgroup `ker N_{L/F}`.
  - Define λ on that image and extend it unitarily.
  - The condition holds: `C_F→C_L` corresponds to the transfer `Gal(K/F)→U`, which is `g↦g³=1` because `Gal(K/F)` is abelian of exponent 3.
  - Alignment constrains only λ, and unrelatedness of the σ's is unrelatedness of the `A`'s.
* **Base case example.**
  - Take `F=ℚ` and `K=K₇K₁₈₁`, the compositum of the cyclic cubic fields of conductor 7 and 181.
  - 7 is a cube mod 181 and 181 is a cube mod 7. So each ramified prime splits in the other cubic field, and every decomposition group is cyclic: `K/ℚ` is locally cyclic with group `C₃²`.
  - Put `L=K₇=ℚ(ζ₇)^+`, which is totally real, and `U=Gal(K/L)`.
  - Let 𝔭 be a degree-one prime of `L`, so `θ𝔭≠𝔭`.
  - Take π a newform of parallel weight `k≥2` and trivial character that is Steinberg at 𝔭 and unramified elsewhere. Such forms exist for large `k`, by Jacquet–Langlands to the totally definite quaternion algebra ramified at the three real places and 𝔭.
  - π is non-CM, because no dihedral form is locally special.
  - π satisfies `C₁` and `C₂`, and Newton–Thorne applies.
  - `π^θ` is special at `θ𝔭≠𝔭`. So it is not a twist of π, and unrelatedness holds.
  - The distinct base changes to `K` follow from unrelatedness and the absence of η-self-twists.
* Hence the density-one hypotheses are satisfiable.

## 7. Strongest surviving claim

**Unconditional (density).**
* Let `K/F` be locally cyclic with group `C₃²`, `L=K^U`, and η a cubic character of `L` cutting out `K`.
* Let π be a non-CM cuspidal representation of `GL₂` over a totally real `L` with `π_∞` essentially square-integrable at every real place. Any unitary twist is allowed.
* Assume the conjugate adjoints `Ad(π^{θ^i})` are pairwise not twist-equivalent. This is satisfiable, by §6.
* Then the places `v` of `F` with `D_v=U` at which the three conjugate adjoint traces are pairwise distinct have **relative Dirichlet density 1** among such places. Their absolute density is `2/9`.
* The same holds over the top of any cyclic tower from such a totally real base, provided unrelatedness holds there (nonvacuous by G3).

**Unconditional (moment).** Independently, `E X₀X₁X₂=0` with all powers holds for every π in the setup, assuming only `C₁`, `C₂` and unrelatedness.

**Conditional.** Parts 2–3 remain conditional on `C₃–C₆` (respectively `C₃–C₇`), on the one-sided bound (7) or G1's continuation of (1), and on the unrerun certificates of §§4–5.
