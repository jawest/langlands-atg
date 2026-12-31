# Referee report: does `B(π)≅B(π′)` force one global cube twist?

Target: [SYM4-FIBRE-THREE-ADJOINTS.md at 6194975](https://github.com/jawest/langlands-atg/blob/619497526229f47b56787e4548a20a5673cfd7d9/research/reductive-reciprocity/SYM4-FIBRE-THREE-ADJOINTS.md), Theorems 1 and 3, abbreviated **N**. The moment calculations of N are not reviewed.

Throughout:
* π, π′ are unitary cuspidal representations on `GL₂/L`, with `Sym³` and `Sym⁴` cuspidal (equivalently, not solvable polyhedral).
* ω, ω′ are their central characters.
* `S=Sym³π`, `S′=Sym³π′`, and `B(π)=Sym⁴π⊗ω⁻²`.

## Verdict

**Yes.** `B(π)≅B(π′)` forces `S′≅S⊗χ` for **one** Hecke character χ, and χ is unique.
* μ := χω/ω′ satisfies both `μ³=χ` and `μ²=ω′/ω`.
* The result is conditional only on Arthur's classification for `Sp₄`, with the dependencies Arthur's work inherits.

**Repairs to N's proof of Theorem 1.**
1. Step 4 asserts that the ψ-generic constituent of the abstract restriction `τ|Sp₄` is automorphic. Gee–Taïbi §5.1 does not give this. A short Whittaker-continuity argument does; see §3, step 3.
2. The all-place compatibility in step 3 is not needed. In particular the all-place compatibility of Kim's exterior square, which I could not check against a primary source, is not needed. A shorter proof via a common ψ-generic `Sp₄` constituent and a direct Petersson–Fourier argument works; it replaces Labesse–Schwermer's counting. See §3.

**Theorem 3** is correct as stated. The contradiction from two distinct GL₆ constituents is valid. Weak automorphy of `Sym⁵π₀` almost everywhere suffices, and §4 lists strictly weaker sufficient inputs.

## 1. Sources checked against the originals

| Source | Statement used | Check |
|---|---|---|
| [Ramakrishnan 2015, (2.2a), p. 6](https://www.its.caltech.edu/~dinakar/papers/RecovSymmCubes-RamMurtyVolume-ContempMath2015.pdf#page=6) | `Λ²Sym³π ≅ Sym⁴π⊗ω ⊞ ω³` | verbatim. Kim's `Λ²`, a local identity at unramified `v`, and strong multiplicity one for isobaric representations (Jacquet–Shalika). So `Λ²S⊗ω⁻³ ≅ 1⊞B`. |
| [Gan–Takeda, Annals 173, Thm 12.1, p. 30](https://arxiv.org/pdf/0706.0952#page=30) | (i) `µ=ω_τ`; (iii)(a) every cuspidal `Π` with a pole of `L^S(s,Π,Λ²⊗µ⁻¹)` is `Θ(τ)` for a globally generic cuspidal τ; (iv) `φ_{τ,v}=φ_{Π,v}` at **every** `v`, with archimedean places via Adams–Barbasch and Paul | verbatim |
| [Gan–Takeda, Main Theorem (ii), (iv), pp. 1–2](https://arxiv.org/pdf/0706.0952#page=1) | (ii) when `A_φ=ℤ/2`, exactly one member of the L-packet is generic, so each packet has at most one; (iv) `φ_{π⊗χ∘λ}=φ_π⊗χ` | verbatim |
| [Gee–Taïbi, §5.1 and Lemma 5.1.1, p. 501](https://www.numdam.org/item/10.5802/jep.99.pdf#page=34) | the restriction of forms gives a nonzero quotient of `Res π′`, so **some** constituent is discrete (an "automorphic restriction"); Satake compatibility almost everywhere | verbatim. It does **not** single out the ψ-generic constituent (repair 1). |
| [Gee–Taïbi, Conj. 2.5.6, p. 484](https://www.numdam.org/item/10.5802/jep.99.pdf#page=17); [Thm 2.6.1 (Arthur), p. 485](https://www.numdam.org/item/10.5802/jep.99.pdf#page=18) | the multiplicity formula with `m_ψ=1` except for `GSpin^α_{2n}`; it holds for `Sp_{2n}×GL₁` by Arthur | verbatim. For `Sp₄`, `Õut_N` is trivial, so the formula counts isomorphism classes. |
| [Gee–Taïbi, p. 472](https://www.numdam.org/item/10.5802/jep.99.pdf#page=5) | the results are "only as unconditional as" Arthur's book and Mœglin–Waldspurger, including the announced twisted weighted fundamental lemma of Chaudouard–Laumon and Arthur's references [A24]–[A27] | verbatim. This is the only conditional input. |
| [Gee–Taïbi, Rem. 7.4.7, p. 514](https://www.numdam.org/item/10.5802/jep.99.pdf#page=48) | uniqueness of the generic member of a packet (Shahidi's conjecture) is [Art13, Prop. 8.3.2] | citation checked; I did not read Arthur's book |
| [Gee–Taïbi, Thm 8.3.2, p. 521; Rem. 8.3.5, p. 522](https://www.numdam.org/item/10.5802/jep.99.pdf#page=54) | local restriction from `GSp₄` to `Sp₄` packet by packet (bounded parameters); the Labesse–Langlands analogue for formally tempered global parameters | verbatim; corroborates §3 |
| [Labesse–Schwermer, Thm 5.4.1 and §5.5, p. 13](https://arxiv.org/pdf/1812.03033v2#page=13) | `m(σ)=Σ_{µ∈M(π)} m(π⊗µ)`, with `Y(π)` the characters of `G(𝔸)/Z_G(𝔸)H(𝔸)` and `X` the characters of `G(𝔸)/H⁺` (automorphic) | verbatim. `Y(π)` consists of characters **trivial on the centre**, so equal central characters must be arranged first, as N does. |
| [Ramakrishnan 2015, Thm A p. 1, Lemma 2.1 p. 4, §4 p. 8](https://www.its.caltech.edu/~dinakar/papers/RecovSymmCubes-RamMurtyVolume-ContempMath2015.pdf#page=1) | (b) gives `Π=π⊠Sym²π′` cuspidal and a meromorphic pole of `L^S(s,Sym⁵π×(Π⊗ω)^∨)` at 1, **without** `Sym⁵` automorphy; Lemma 2.1(b) gives `π⊠Sym²π′≅π′⊠Sym²π` when ω=ω′; §4 is the Corollary B argument | verbatim |
| [Ramakrishnan 2000, Thm M p. 54](https://arxiv.org/pdf/math/0007203#page=10), [Thm 4.1.2](https://arxiv.org/pdf/math/0007203#page=46) | `π⊠π′` is cuspidal for nondihedral, non-twist-equivalent π, π′ | verbatim |

**Not checked against the originals.**
* Arthur's book (cited through Gee–Taïbi).
* Henniart's IMRN 2010 paper. Only its abstract was seen: it gives the `L`-factor identity for `Λ²` and ε-factors up to a root of unity.
* Kim's statement of all-place compatibility for `Λ²`.

The repaired proof below avoids the last two.

## 2. Verdicts on N's proof of Theorem 1

| Step of N | Verdict |
|---|---|
| 1. `Λ²S⊗ω⁻³≅1⊞B`; pole of `L^S(s,S,Λ²⊗ω⁻³)` | **correct** (2.2a). `L^S(1,B)≠0`, so the pole is exactly that of `ζ^S`. |
| 2. `S⊠ω³=Θ(τ)` with τ generic cuspidal; `S⊠ω³` has central character `ω⁶` | **correct** (GT 12.1(iii)(a), (i)) |
| 3. Local twists `τ′_v≅τ_v⊗µ_v∘λ` at every `v` | **correct conditionally.** It needs `(Λ²S)_v ↔ Λ²φ_{S_v}` at every `v`, including places above 2 and 3 where `S_v` is supercuspidal. I did not verify N's source for this (Henniart). The step O₅⇒SO₅ is right: an `O_n` parameter that is `GL_n`-conjugate to another is `O_n`-conjugate to it, and `O₅=SO₅×{±1}`. GT Main (ii), (iv) are right. **Not needed** after repair (§3). |
| 3. "Only an idèlic µ" | **correct and honest.** No Hecke twist is inferred from local twists. |
| 4. `τ′\|Sp₄≅τ\|Sp₄` abstractly | correct given step 3 |
| 4. "the ψ-generic constituent is automorphic, by Gee–Taïbi §5.1" | **gap.** §5.1 gives only *some* discrete constituent. **Repaired** in §3, step 3. |
| 4. Its parameter is `B`, and `m(σ)=1` | **correct.** Gee–Taïbi Lemma 5.1.1 plus strong multiplicity one for isobaric `GL₅`; `B` is cuspidal, orthogonal and has determinant 1, so `S_ψ=Cent(B,SO₅)=1`, `ε_ψ=1` and `m_ψ=1`. The Whittaker datum does not enter, since `S̄_ψ` is trivial. |
| 5. One sector | **correct.** `Z_G(𝔸)G(L)∩Sp₄(𝔸)=μ₂(𝔸)Sp₄(L)` by the local–global principle for squares, so `Z₁=Z₀H(L)` (LS §5.5). |
| 5. `ω_{τ′}/ω_τ` is the square of a Hecke character | **correct.** It equals `µ_v²` locally, so it is trivial on `μ₂(𝔸)`; and `C_L[2]=μ₂(𝔸)L^×/L^×`, again by local–global for squares. Squares of characters form the annihilator of `C_L[2]`, because the squaring image in `Ĉ_L ≅ (C_L¹)^∧×ℝ` is closed. |
| 5. Counting with LS 5.4.1 ⇒ `τ′≅τ⊗χ∘λ`, χ Hecke | **correct.** After equalizing central characters, `µ_v²=1`, so `µ∈Y(τ)`. Then `m(σ)=1` forces `\|M(τ)\|=1`, so `Y=X_loc·X` and `µ` is a local self-twist times an automorphic `χ∘λ`. |
| 5. Back to `GL₄` | **correct.** Almost-everywhere compatibility and strong multiplicity one suffice. |
| 6. `χ²=(ω′/ω)³`, `χ=(χω/ω′)³` | **correct**; see §5 |
| "Lemma 2.2 also equalizes central characters by a cubic twist" | true but redundant: twisting by μ already gives `ω_{π⊗μ}=ω′` (§5) |

## 3. Corrected Theorem 1, with a shorter proof

**Theorem 1′.** Let π, π′ be unitary cuspidal on `GL₂/L`, not solvable polyhedral, with `B(π)≅B(π′)`.
* Then there is a unique Hecke character χ with `Sym³π′≅Sym³π⊗χ`.
* μ := χω/ω′ is a Hecke character with `μ³=χ` and `μ²=ω′/ω`. Hence `Sym³(π⊗μ)≅Sym³π′` and `ω_{π⊗μ}=ω′`.
* *Inputs:* Kim–Shahidi, Kim's `Λ²` almost everywhere, Jacquet–Shalika, Gan–Takeda 12.1(i), (iii) with almost-everywhere compatibility, Rodier heredity, and Arthur's theorem for `Sp₄` (global multiplicity formula, local packets, uniqueness of generic members). Arthur's theorem carries the dependencies listed by Gee–Taïbi on p. 472.

*Proof.*

1. **Descent.**
   - `Λ²S⊗ω⁻³≅1⊞B` and `Λ²S′⊗ω′⁻³≅1⊞B`, by (2.2a) for π and for π′.
   - Gan–Takeda 12.1(iii)(a) gives globally generic cuspidal τ, τ′ on `GSp₄(𝔸_L)` with `Θ(τ)=S⊠ω³` and `Θ(τ′)=S′⊠ω′³`. By 12.1(i), `ω_τ=ω³` and `ω_{τ′}=ω′³`.
   - At almost all `v`, `pr∘φ_{τ,v}` and `pr∘φ_{τ′,v}` (with `pr:GSp₄(ℂ)→SO₅(ℂ)`) both have standard image `φ_{B_v}`.
2. **Common Whittaker datum.**
   - Fix a generic character ψ of `N(L)\N(𝔸)`, where `N` is the maximal unipotent of `Sp₄`, which is also that of `GSp₄`.
   - `GSp₄` has connected centre, so `T(L)` acts transitively on its generic characters. Hence τ and τ′ are both ψ-generic.
3. **The ψ-generic constituent is automorphic (repair 1).**
   - For φ∈V_τ, the restriction `φ|_{Sp₄(𝔸)}` is a bounded cusp form on `Sp₄(L)\Sp₄(𝔸)`, a space of finite volume. Let `H_τ` be the closure of these restrictions in `L²_cusp(Sp₄)`.
   - `H_τ` is a Hilbert sum of irreducibles `H_j`, since `L²_cusp` is discrete with finite multiplicities.
   - The map `f↦W_ψ f(g)=∫_{[N]}f(ng)ψ̄(n)dn` is continuous from `L²` to `L²_loc(N(𝔸)\Sp₄(𝔸))`, because `[N]` is compact. So `W_ψ f=Σ_jW_ψ(proj_j f)`.
   - Translating φ by `g∈GSp₄(𝔸)` gives `W_ψ(φ|)≠0` for a suitable φ. So some `H_j=:H_σ` has a nonzero continuous ψ-Whittaker functional on smooth vectors.
   - Hence `σ≅⊗σ_v` is cuspidal automorphic, ψ-generic, with every `σ_v` ψ_v-generic. Likewise `σ′⊂H_{τ′}`.
4. **`σ≅σ′` with no all-place compatibility.**
   - By Satake (Gee–Taïbi Lemma 5.1.1) and strong multiplicity one on `GL₅`, both σ and σ′ have Arthur parameter `B`.
   - Arthur's theorem puts `σ_v` and `σ′_v` in the same local packet `Π_{B_v}` at **every** `v`, and both are ψ_v-generic.
   - *Tempered `B_v`:* the packet has a unique ψ_v-generic member ([Art13, Prop. 8.3.2], cited at Gee–Taïbi p. 514).
   - *Non-tempered `B_v`:* the members are Langlands quotients `J(P,δ,λ)` with δ in a tempered packet of a Levi `GL_k×Sp_{2m}`. A generic quotient has a generic standard module, and then δ is generic by Rodier heredity. The generic δ is unique, so `J` is unique.
   - *Archimedean `v`:* the same argument with Kostant–Vogan uniqueness.
   - So `σ_v≅σ′_v` for all `v`, and `σ≅σ′`.
5. **Multiplicity one.**
   - `S_B=Cent(B,SO₅)=1`, so Arthur's multiplicity formula gives `m_disc(σ)=1` (Gee–Taïbi Conj. 2.5.6 with Thm 2.6.1).
   - Hence the σ-isotypic part of `L²_cusp(Sp₄)` is one irreducible space, which must equal both `H_σ⊂H_τ` and `H_{σ′}⊂H_{τ′}`.
   - Therefore there are φ∈V_τ and φ′∈V_{τ′} with `⟨φ|,φ′|⟩_{[Sp₄]}≠0`.
6. **Central characters.**
   - Restrictions to `Sp₄(L_v)` share a constituent, so `τ′_v≅τ_v⊗ν_v∘λ` for local characters `ν_v` (LS §4.1; Adler–Prasad). Hence `ω_{τ′}/ω_τ=(ω′/ω)³` is a square at every place and is trivial on `μ₂(𝔸)`.
   - Since `C_L[2]=μ₂(𝔸)L^×/L^×`, it equals `ρ²` for a Hecke character ρ.
   - Replace τ by `τ⊗ρ∘λ`. This leaves its `Sp₄`-restrictions unchanged and makes `ω_τ=ω_{τ′}`.
   - No local character is promoted to a global one at this step.
7. **The global character (Petersson–Fourier argument, replacing the LS counting).**
   - Put `F(g)=∫_{[Sp₄]}φ(xg)φ̄′(xg)dx`. It is continuous and satisfies:
     - `F(hg)=F(g)` for `h∈Sp₄(𝔸)`;
     - `F(γg)=F(g)` for `γ∈GSp₄(L)`, since conjugation preserves `[Sp₄]` and its measure;
     - `F(zg)=F(g)` for `z∈Z(𝔸)`.
   - So `F` lives on the **compact** abelian group `C=GSp₄(𝔸)/GSp₄(L)Z(𝔸)Sp₄(𝔸) ≅ 𝔸^×/L^×𝔸^{×2}` (via λ), and `F(1)≠0`.
   - Fourier analysis on `C` gives a character χ₀ of `C`, a quadratic Hecke character, with `∫_C F·χ̄₀∘λ≠0`.
   - Unfold along the fibres `μ₂(𝔸)Sp₄(L)\Sp₄(𝔸)`; the one-sector identity of step 5 of N enters here. This gives `⟨φ·χ̄₀∘λ, φ′⟩_{L²_cusp(GSp₄,ω)}≠0`.
   - Two irreducible closed invariant subspaces that are not orthogonal are isomorphic, via the orthogonal projection. So `τ′≅τ⊗(ρχ̄₀)∘λ`.
   - Set `χ=ρχ̄₀`. It is a Hecke character by construction. No `GSp₄` multiplicity one and no LS counting is used.
8. **Back to `GL₄`.**
   - `Θ(τ⊗χ∘λ)=(S⊗χ)⊠ω³χ²` almost everywhere. Strong multiplicity one gives `S′≅S⊗χ`.
   - χ is unique: `Sym³π` has no nontrivial self-twist, since a quadratic one would make π octahedral (Kim–Shahidi Thm 3.3.7(3)).
9. **The cube.** See §5. ∎

**Answer to "is all-place compatibility needed?"**
* N's all-place inputs are not needed: GT 12.1(iv) at bad places, and the all-place compatibility of Kim's `Λ²`.
* What is needed at every place is `σ_v≅σ′_v`. This comes from Arthur's local packets, the same theorem that supplies `m(σ)=1`.
* Gan–Takeda is used only for existence and almost-everywhere matching.

## 4. Theorem 3: the two-constituent contradiction

**Normalization.** Apply Theorem 1′ to the pairs (0,1) and (0,2). After twisting each `π_j` by `μ_j⁻¹`, all three have identical `Sym³` and identical ω, and the adjoints are unchanged. The pairs are not twist-equivalent, so Ramakrishnan's case (b) holds for each pair (Thm A, p. 1).

**The argument, verified.**
1. Each `Π_{0j}=π₀⊠Sym²π_j` is cuspidal and `≅Sym²π₀⊠π_j`, by Lemma 2.1(a), (b). `L^S(s,Sym⁵π₀×(Π_{0j}⊗ω)^∨)` has a pole at 1 (Theorem A(b)).
2. Suppose `I` is an isobaric automorphic representation of `GL₆` with `I_v↔Sym⁵π_{0,v}` almost everywhere. Write `I=⊞I_k` with `I_k=I_k⁰⊗\|·\|^{z_k}` and `I_k⁰` unitary cuspidal.
   - `L^S(s,I_k×C^∨)` is entire unless `I_k⁰≅C`, and then its pole sits at `s=1-z_k`. Partial `L`-functions differ from complete ones by inverses of local factors, which are entire.
   - So a pole at 1 forces `I_k≅Π_{0j}⊗ω`. Ranks are 6=6, so `I≅Π_{01}⊗ω≅Π_{02}⊗ω`.
   - No unitarity, cuspidality or all-place matching of `I` is needed.
3. `L^S(s,Π_{01}×Π_{02}^∨)` factors as `L^S(π₁×π₂^∨)·L^S(A₀×(π₁⊠π₂^∨))·L^S(B×(π₁⊠π₂^∨))`.
   - `π₁⊠π₂^∨` is cuspidal (Thm M, p. 54).
   - Each factor is regular and nonzero at 1: Jacquet–Shalika for the pole, Shahidi for nonvanishing.
   - So `Π_{01}≇Π_{02}`. **Contradiction: the argument is valid.**

**What suffices, in decreasing strength.**
* **(S1)** Weak automorphy of `Sym⁵π₀`, as in 2 above. Matching almost everywhere is enough.
* **(S2)** An s-icosahedral identity with **one** partner: `L^S(s,π₀;Sym⁵)=L^S(s,Π_{01}⊗ω)`.
  - The pair-(0,2) pole then becomes a pole of `L^S(s,Π_{01}×Π_{02}^∨)`, which step 3 rules out. This is N's Corollary 3′.
  - Under (S1), (S2) holds by Ramakrishnan's Corollary B argument (§4, p. 8).
* **(S3)** An analytic substitute: the series `Σ\|tr Sym⁵π₀(w^k)\|²/(kNw^{ks})` converges for `s>1`, and its normalized mean has `limsup E_s<2`.
  - The two case-(b) poles have exact order 1, by Ramakrishnan's (3.9). Since `Π_{01}≇Π_{02}`, Bessel's inequality for the positive measures `E_s` gives `liminf E_s\|tr Sym⁵\|²≥4-2=2`.
  - Convergence of the series for `s>1` is itself not known in general: Kim–Sarnak does not bound `Sym¹⁰`.
* **Not sufficient:** the unconditional content of Ramakrishnan's Theorem A(b) (meromorphy and the poles). It is compatible with N's Proposition 4 law, which has `E\|Sym⁵\|²=33/5≥2`.

## 5. The cube twist

From `S′≅S⊗χ`, take `Λ²` and twist by `ω′⁻³`:

`1⊞B ≅ (1⊞B)⊗χ²ω³ω′⁻³`.

`B` is cuspidal of rank 5, so the characters must match: `χ²=(ω′/ω)³`. Central characters give `ω′⁶=ω⁶χ⁴`, which is consistent with this. With `μ=χω/ω′`:
* `μ³=χ³(ω/ω′)³=χ³χ⁻²=χ`;
* `μ²=χ²(ω/ω′)²=(ω′/ω)³(ω/ω′)²=ω′/ω`.

μ is unitary, because `\|χ\|⁴=1`. Hence `Sym³(π⊗μ)=S⊗μ³≅S′` and `ω_{π⊗μ}=ωμ²=ω′`, both verified.

## 6. Strongest surviving statements

* **Theorem 1′ (§3):** unconditional apart from Arthur's `Sp₄` classification and its stated dependencies.
* **Corollary:** if `B(π)≅B(π′)`, then either π′ is a twist of π, or, after twisting π′ by `μ⁻¹`, the pair is in Ramakrishnan's case (b) with equal `Sym³` and ω.
* **Theorem 3:** under (S1), or the weaker (S2) or (S3), three pairwise twist-inequivalent π_i cannot share `B`.

The first genuinely missing input for excluding three-element fibres in general is one of (S1)–(S3), or N's (M1)/(M3). Nothing in the proof of Theorem 1′ is missing.
