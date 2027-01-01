# The seventh root of two: a sharp conditional failure threshold, and a one-line route to occurrence

**Status.** This is a conditional deduction. It keeps the December pin (openai/math `a2bbc6fd79ca59f967fa6599169d1e688ca75185`) and the source hypotheses of the [quintic moving-average report](https://github.com/jawest/langlands-atg/blob/7a10df5b21f0ca623ff4f11d42e33520215bbade/research/reductive-reciprocity/E8-QUINTIC-MOVING-AVERAGE.md), cited below as **Q**. Links **X** and **A** give line ranges of XXII and XXVI.A at the pin.

Section 0 states the results; the finite part is reproduced exactly by [check_e8_seventh_root.py](check_e8_seventh_root.py). The note builds on [E8-QUINTIC-BINARY-TOLERANCE.md](E8-QUINTIC-BINARY-TOLERANCE.md) and the reachability test of [E8-ONE-TARGET-FIELD.md](E8-ONE-TARGET-FIELD.md). By that test, K = ℚ(⁷√2) is **not** reachable, because the normal closure of H² = C₃ in G stabilizes at C₇⋊C₃. So occurrence over K has to come from a threshold like the one below.

## 0. Results

Let q be a full, regular, root-integral, bounded ordinary split-E₈ position over ℚ, with arbitrary finite monodromy. Put

K = ℚ(⁷√2), L = K(ζ₇), B = ℚ(ζ₇), F = B⁺, J = ℚ(√−7),

and write the counts as

M = m_L, R = m_B, x = m_{KF}, y = m_{KJ}, h = m_K, m_J = m_{ℚ(√−7)}.

1. **Transport survives.** The transported-pair argument of Q survives the three reversing real places of F. It also survives the order-three and order-six transports, which permute those places and the three real places of KF cyclically. A local pin may carry a scalar; the global pin product of every transported input is recovered as one from the mixed identity against w (§2).
2. **The column is forced to be H-fixed.** Without assuming it, the binary repeat gives tv = v. All 36 moving terms equal one. Hence ‖P_G v‖² = (x+6)/7 (§3).
3. **A new parity constraint, for every h.** The trace data on the separate space over B give **R = m_{ℚ(ζ₇)} odd**, with m_J odd and R ≡ m_J (mod 6). If h = 0, then also x ≡ 0 (mod 3) and y is even (§4).
4. **Sharp threshold (Theorem 1).**

   m_{ℚ(⁷√2)} = 0 ⟹ m_L ≥ 17, and m_{ℚ(⁷√2)} = 0 with m_{ℚ(ζ₇)} = 1 ⟹ m_L ≥ 29.

   Both bounds are attained by simultaneous models satisfying every cyclic trace on L, B, J, KF, KJ, F and ℚ, together with Gram positivity, rank and full transport (§5).
5. **Uniform over safe primes (Theorem 2).** For p = 2ℓ+1 with ℓ an odd prime and K = ℚ(2^{1/p}), the same argument gives the sharp thresholds

   h = 0 ⟹ M ≥ max(5ℓ+2, the least odd integer ≥ pℓ/3), and h = 0 with R = 1 ⟹ M ≥ 2ℓ² + 3ℓ + 2.

   These are 17/29, 27/67 and 85/277 for p = 7, 11 and 23. Exhaustive enumeration confirms them (§6).
6. **An occurrence criterion (Theorem 3).** Suppose the G-invariant part of the pinned space over L is the Whittaker line, **V^G = ℂw**. Then m_K > 0 for every safe prime p, with **no bound on M needed** (§7).

No occurrence over ℚ(⁷√2) is claimed. **The first unresolved input is an upper bound m_L ≤ 16**, or alternatively the Whittaker-line lemma V^G = ℂw. Nothing in the pinned statements or in these tests supplies either.

## 1. Fields and group

X⁷ − 2 is Eisenstein at 2, so [L:ℚ] = 42 and G = Gal(L/ℚ) = AGL(1,7) acting on the roots αζ^k, k ∈ 𝔽₇. Take t = (3, 0), which generates the multipliers, so H = ⟨t⟩ = C₆ fixes K, and i = t³ = (−1, 0) is complex conjugation in the standard embedding. Let U be the translations.

| Fixed field | Subgroup | Nature |
|---|---|---|
| B | U | |
| F | D₁₄ = U⋊⟨i⟩ | real cubic |
| J | U⋊⟨t²⟩ | imaginary quadratic, since 7 ≡ 3 (mod 4) |
| KF | ⟨i⟩ | |
| KJ | ⟨t²⟩ | |
| K | H | |

The cyclic relations among these fields are: L/B (C₇), L/KF (C₂), L/KJ (C₃), L/K (C₆), KF/K (C₃), KJ/K (C₂), B/F (C₂), B/J (C₃), B/ℚ (C₆), F/ℚ (C₃) and J/ℚ (C₂). L/F is dihedral and L/J is Frobenius of order 21; neither is cyclic.

Checked facts (script parts A–B):

* Complex conjugation in every embedding is a reflection, so **all three real places of F are reversing**.
* KF has exactly three real places, one over each real place of F, and t permutes them as a 3-cycle.
* The centralizer of i is H.
* G ∖ H = HσH, with unique products.
* The H-fixed vector e = δ₀ − 𝟏/7 of the 6-dimensional W satisfies ⟨e, ge⟩ = −‖e‖²/6 for every g ∉ H.

## 2. The transported-pair argument with three reversing slots

Everything in Q §§2–4 is field-independent except the following points, each checked here.

* **The ground F.** F = ℚ(ζ₇)⁺ is totally real, so m_F(q) = 1 by A Prop 33.4 (L38909–L38923).
* **The reference.** Use the rational toral reference b of A Lemma 11.3 (L11057–L11081), with its Weyl field disjoint from L and from the twin below. It matches the whole real map of q at the unique real place of ℚ, hence at **all three** real places of F and KF and at every complex place. By A Lemma 11.2 (L10984–L11056) its counts on F, KF, K_j and L are all one; the Weyl image is retained there.
* **Transport (Q §3).** For every g ∈ G, T_g v(a) = v(a^g). For h ∈ H = N(⟨i⟩) the vertex is unchanged, and h acts on the real places of KF through H/⟨i⟩ ≅ C₃.
  * For t² and t⁴ (order three) and t, t⁵ (order six), the input a^h carries to ∞_{k+1} the sector, chart, test and trace-measure data that a had at ∞_k.
  * For g ∉ H the vertex changes to gig⁻¹ ≠ i, and g acts on F with order three.
  * Only vectors are moved; the identities are applied to the pair as it stands.
* **Pin products (as you asked).** A transported local pin might carry a scalar. T_g is unitary and T_g w = w, so w^* v(a^g) = w^* T_g v(a) = x. The mixed identity (X Thm 254.2, L134744–L134760) gives w^* v(a^g) = x · Π_q(a^g), where Π_q is the global pin product for q. Since x ≥ 1, this forces **Π_q(a^g) = 1**. The same computation for b uses m_{KF}(b) = 1 and gives **Π_b(a^g) = 1**.
* **The pairing law needs only global products.** In the quotient [I] = I_q/I_b (Q §4 step 3) the finite responses are R_v = α_v \overline{p_{i,v}} p_{j,v}, and [α_v U_v r-ratio] = 1 by local constancy. The finite pin ratios multiply to the quotients of the global finite products, and the real pins are common to q and b. So the pin contribution is \overline{Π_q(a)/Π_b(a)} · Π_q(a′)/Π_b(a′) = 1. This gives the law
  * v_i(a)^* v_j(a′) = m_F = 1 for i ≠ j, over F;
  * v_i(a)^* v_i(a′) = x over KF;

  for all inputs with global pin product one, whatever their local scalars.
* **Arbitrary monodromy.** By A Lemma 35.3 (L39345–L39378), take a totally real D₁₄-twin L⁺/F matching the labelled local maps at the Galois-stable set S_N of places with nonzero Deligne action, with split infinite places. Then proceed as in Q §4 step 5.
* **x ≥ 1.** The cross value 1 forces v ≠ 0, so ‖v‖² = x ≥ 1. This comes before any transported input is used, so the pin recovery above is not circular.

## 3. The column is H-fixed, and its norm splits

By the binary law with a′ = a^t, ⟨v, tv⟩ = x = ‖v‖² = ‖tv‖², so **tv = v** and v ∈ V^H. The sectors of a and a^t at each real place of KF can differ; X Prop 246.7 holds for each sector pair separately (L130848–L130855).

Decompose V = n₀𝟏 ⊕ (⊕_{k≠0} χ^k) ⊕ mW. The characters χ^k with k ≠ 0 are nontrivial on H, and W^H is one line per copy, so **V^H = V^G ⊕ (mW)^H**. Write v = v₀ + v₁ accordingly. For g ∉ H the cross law gives ⟨v, gv⟩ = ‖v₀‖² − ‖v₁‖²/6 = 1, and ‖v₀‖² + ‖v₁‖² = x. Therefore

‖P_G v‖² = (x+6)/7 and ‖v₁‖² = 6(x−1)/7.

Since w ∈ V^G and w^*v = x, Cauchy gives **M ≥ 7x²/(x+6)**, with equality iff n₀ = 1. If x > 1 then m ≥ 1. The Gram matrix of w and the seven transported columns has eigenvalue x − 1 on the sum-zero part, and its remaining 2×2 block has determinant M(x+6) − 7x². Positivity and rank add nothing further.

## 4. The lower spaces: cyclic traces without identification

By A Lemma 11.1 (L10940–L10981), applied to each cyclic extension P′/P listed in §1, a deck generator acts on the pinned space over P′ with trace m_P. No lower space is identified with invariants upstairs.

**The space over B (dimension R).** Gal(B/ℚ) = C₆ has traces 1 at the generators (ℚ), m_J at the order-three elements (their fixed field is J, not totally real, so m_J is unknown), and 1 at complex conjugation (F). The character multiplicities are:

| Character | Multiplicity |
|---|---|
| trivial | (R + 3 + 2m_J)/6 |
| order 2 | (R − 3 + 2m_J)/6 |
| the other four | (R − m_J)/6 |

**The space over J** has involution trace 1, so m_J is odd.

Together these are equivalent to **R ≡ m_J (mod 6) with m_J odd, so R is odd**. For general ℓ the same Ramanujan-sum computation gives R ≡ m_J (mod 2ℓ), m_J odd and 1 ≤ m_J ≤ R. This holds without any assumption on h.

**The spaces over KF and KJ.** KF/K is cyclic cubic and KJ/K quadratic, each with generator trace h. If h = 0, then **x ≡ 0 (mod 3)**, so x is a positive multiple of three but not necessarily even, and **y is even**.

**V itself.** Integral traces force the Galois orbits of characters to share multiplicities. Write V = n₀𝟏 + n₃χ³ + a₂(χ² + χ⁴) + a₁(χ + χ⁵) + mW. Its traces are:

| Element | Trace |
|---|---|
| identity | M = n₀ + n₃ + 2a₁ + 2a₂ + 6m |
| translations | R = M − 7m |
| order two | x = n₀ − n₃ − 2a₁ + 2a₂ |
| order three | y = n₀ + n₃ − a₁ − a₂ |
| order six | h = n₀ − n₃ + a₁ − a₂ |

With h = 0 these give x = 3(a₂ − a₁) and y = 2(n₀ − a₂) automatically. The conditions that remain binding are y ≥ 0, x ≥ 1, R odd, and the Gram conditions of §3.

## 5. Theorem 1 (p = 7) and the sharp models

**Theorem 1.** Under the hypotheses above, if m_K = 0 then M ≥ 17. If in addition R = 1, then M ≥ 29.

*Proof.* Write d = a₂ − a₁ ≥ 1, so x = 3d. R has the parity of d − m, so R odd forces m ≢ d (mod 2).

*Case d = 1.* Then m ≥ 2 is even. n₀ = 1 is impossible: Gram equality would require M = 7, but n₀ = 1 forces M = 3 + 6m. Hence n₀ ≥ 2, so n₃ ≥ 1, and M ≥ 2 + 1 + 2 + 12 = 17.

*Case d ≥ 2.* Then M ≥ 7·(3d)²/(3d+6) ≥ 21.

*With R = 1.* R = M − 7m = 1 with d = 1 gives m = 2n₃ + 4a₁ + 2 ≥ 4, so M = 1 + 7m ≥ 29. If d ≥ 2, then m ≥ 3d − 1 ≥ 5, so M ≥ 36. ∎

**Sharp models.** The script checks every trace and Gram entry exactly.

| M | R | x | y | m_J | V | column v |
|---:|---:|---:|---:|---:|---|---|
| 17 | 3 | 3 | 2 | 3 | 2·𝟏 + χ³ + χ² + χ⁴ + 2W | (3/√17)e₀ + √(90/119)·e₁ + √(12/7)·ê |
| 29 | 1 | 3 | 2 | 1 | 2·𝟏 + χ³ + χ² + χ⁴ + 4W | same shape, with M = 29 |

Here ê is the normalized H-fixed vector of one W-copy, and w = √M·e₀.

Each model comes with the lower spaces:

* over B: 2·𝟏 + χ³ (first row), or the trivial line (second row);
* over J: 2·𝟏 + sgn, or 𝟏;
* over KF: the regular representation of C₃;
* over KJ: the regular representation of C₂;
* over F and over ℚ: a line each.

All traces of §4 hold. In both rows ⟨v, hv⟩ = x for h ∈ H, ⟨v, gv⟩ = 1 for the 36 moving g, and w^*v = x. **The thresholds are optimal for every test listed in the brief.**

## 6. Theorem 2: safe primes p = 2ℓ+1

All of §§1–5 is uniform in ℓ:

* F = B⁺ has ℓ real places, all reversing, and KF has ℓ real places permuted as an ℓ-cycle;
* J = ℚ(√−p) is imaginary, since p ≡ 3 (mod 4);
* KF/K is cyclic of degree ℓ and KJ/K quadratic;
* the B-space condition is R odd;
* G is 2-transitive, so v ∈ V^H, ‖P_G v‖² = (x+p−1)/p, and ⟨e, ge⟩/‖e‖² = −1/(p−1).

With h = 0, parametrize V by n₀ (trivial), n_ℓ (the order-two character) and a, b (the two Galois orbits of sizes ℓ−1), plus m copies of W. Then x = ℓd with d = n₀ − n_ℓ ≥ 1, y = 2(n₀ − a), b = a − d, and M = R + pm ≡ d (mod 2). The Gram condition is M ≥ pℓd²/(d+2), with equality iff n₀ = 1.

* **Case d = 1.** m is even and at least 2. n₀ = 1 would need 3(1+2m) = p, which is impossible for a prime p > 3. So M ≥ 5ℓ+2, M is odd and M ≥ pℓ/3. Every odd M beyond these bounds is realized with a = 1, m = 2.
* **Case d ≥ 2.** Then M ≥ pℓ, which is larger.
* **With R = 1.** M = 1 + pm with m ≥ ℓ+1, which gives 2ℓ²+3ℓ+2. Every d ≥ 2 gives more.

For large ℓ the Gram term pℓ/3 ≈ 2ℓ²/3 dominates, so the analytic input carries almost all of the threshold. For comparison, traces alone give only M ≥ ℓ: the script's "traces only" rows are 3, 5 and 11. The pure quintic p = 5 (ℓ = 2) is different: there R ≡ 1 (mod 4), and its thresholds 10/16 come from the same mechanism (Q §6).

## 7. Theorem 3: the Whittaker-line criterion

**Theorem 3.** Suppose V^G = ℂw, i.e. n₀ = 1. Then m_K ≥ 1 for every safe prime p, under the hypotheses of §2.

*Proof.* With h = 0 and n₀ = 1, the conditions b = a − d ≥ 0 and n_ℓ = n₀ − d ≥ 0 force d = 1, n_ℓ = 0, a = 1 and b = 0. So M = ℓ(1+2m). The Gram condition must then hold with equality, since P_G v is proportional to w: M = pℓ²/(ℓ+p−1) = pℓ/3. This requires 3(1+2m) = p, which is impossible for a prime p > 3. ∎

This is the only route I found to a genuine occurrence statement. It needs no upper bound on M. It does not follow from the trace data, because n₀ is not a lower count: identifying V^G with the space over ℚ is exactly the identification that is not allowed. It is the natural minimal missing lemma. The sharp models of §5 have n₀ = 2; that is exactly how they escape it.

## 8. What is not proved

* **No upper bound** on m_L. Hence no occurrence over ℚ(⁷√2) or over ℚ(2^{1/p}).
* **Nothing about m_J beyond parity.** J is not totally real, and the brief's remark that the order-three elements of Gal(B/ℚ) fix J is why only R ≡ m_J (mod 6) survives.
* **The residual risks of Q §7**: locality of R_v, uniqueness of the real parameter, and existence of Whittaker-preserving intertwiners for all g. Here they are needed for order-three and order-six elements too. Nothing new arises, because the Whittaker datum is defined over ℚ.

## 9. Reproduce

```
python3 -I research/reductive-reciprocity/check_e8_seventh_root.py
```

The script runs in about 45 seconds. For p = 7, 11 and 23 it checks the field facts (floating point), the group facts exactly, and an exhaustive exact enumeration that confirms the closed forms of Theorems 1–2. It also checks the exact models, and the impossibility in Theorem 3 for p ∈ {7, 11, 23, 47, 59, 83}.
