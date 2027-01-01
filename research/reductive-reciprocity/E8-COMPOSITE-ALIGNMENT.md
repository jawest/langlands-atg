# Mean alignment beyond safe primes: residues, minima and two uniform exclusions

**Status.** This note solves a finite problem exactly, under stated arithmetic inputs. It was started from `review/dot-pgl-central-bridge` at `c49122e`. It independently re-derives the finite alignment test of [E8-MEAN-ALIGNMENT.md](E8-MEAN-ALIGNMENT.md) and [E8-SAFE-PRIME-SPECTRUM.md](E8-SAFE-PRIME-SPECTRUM.md). It then extends the test from safe primes to p = 13, 17, 19, 31 for K = ℚ(2^{1/p}), and re-checks p = 7, 11, 23.

Everything below is reproduced by [check_e8_composite_alignment.py](check_e8_composite_alignment.py), which is exact and uses the standard library only. Every excluded candidate is excluded by proof, and every realized candidate comes with an independently verified model. **The arithmetic proof of alignment itself is not attempted here**; it is being done separately.

## 0. Verdict

1. **Safe primes re-derived.** With the full trace system, the feasible residues of R mod p and the minima are:

   | p | feasible residues | minimum M |
   |---|---|---|
   | 7 | {0, 2, 4, 5, 6} | 56 |
   | 11 | {0, 2, 4, 9, 10} | 99 |
   | 23 | {0, 2, 4, 21, 22} | 1863 |

   These agree exactly with E8-MEAN-ALIGNMENT: the residues are {0, −2, 4, −1, 2}, and the minimum is 56 for p = 7 and p(ℓ−2)² for p ≥ 11. That note called its five residues "candidates". Here each of them is **realized** by a verified model.

2. **Beyond safe primes.** Under absence (m_K = 0) and mean alignment:

   | p | p − 1 | feasible residues of R mod p | minimum M | smallest countermodel (M, x, R, b) | smallest odd R < p realized |
   |---|---|---|---|---|---|
   | 13 | 12 | {0, 3, 4, 7, 8, 9, 10, 11, 12} | **26** | (26, 6, 13, 1) | 9 |
   | 17 | 16 | {9, 13, 15, 16} | **162** | (162, 18, 145, 1) | none |
   | 19 | 18 | {0, 2, 4, 6, 12, 13, 16, 17, 18} | **57** | (57, 9, 19, 2) | 13 |
   | 31 | 30 | 18 residues: {0, 2, 4, 5, 6, 7, 10, 12, 16, 18, 19, 20, 21, 25, 26, 28, 29, 30} | **155** | (155, 15, 93, 2) | 21 |

   Each minimum comes with an explicit model, given in the checker output. It satisfies every cyclic trace on V and on all separate spaces over KB_e and B_e, conjugacy, the Gram and transport law, and alignment. So **there is no uniform obstruction to absence from these finite tests alone**. The smallest countermodels are as listed.

3. **Uniform theorem A (R small).** For every odd prime p:

   absence + alignment ⟹ R ≥ (p+1)/2, or R ≥ p.

   In particular **R = 1, and every R ≤ (p−1)/2, forces occurrence** (m_K > 0), with no bound on M. The proof (§3) uses only the involution trace and the alignment equation.

4. **Uniform theorem B (residue one).** For every odd prime p:

   absence + alignment ⟹ **R ≢ 1 (mod p)**.

   The proof (§3) is a divisor argument plus parity. R = 1 is the special case.

5. **p = 17 is special (Fermat prime).** p − 1 = 16 has no odd divisor above 1. So every proper subfield of B other than B itself is totally real, and the separate space over B forces **R ≡ 1 (mod 16)**. Combined with R ≡ M (mod 17), this leaves four residues, and residue 0 dies. No odd R < 17 is realized.

**Arithmetic inputs isolated (§1):**

* (H1) cyclic deck traces;
* (H2) totally real unit counts;
* (H3) the transported-pair Gram law;
* (H4) mean alignment P_G v ∈ ℂw — the input whose arithmetic proof is being worked on separately;
* (H5) absence, m_K = 0.

Theorems A and B use only (H1) at the single involution, (H3), (H4) and (H5). The tables use all five.

## 1. Setting and inputs

**The group and fields.** Let α = 2^{1/p} ∈ ℝ, K = ℚ(α), B = ℚ(ζ_p), L = KB, and G = Gal(L/ℚ) = AGL(1,p) = U ⋊ H with H ≅ C_n, n = p − 1. For e | n let H_e ≤ H have order e, B_e = B^{H_e} and KB_e = L^{H_e}. Every subfield of L is conjugate to exactly one of the B_e or KB_e. B_e is totally real **iff e is even**. The cyclic extensions among these fields are:

* L/B (group C_p);
* L/KB_e (H_e);
* KB_e/KB_{e′} for e | e′ (H_{e′}/H_e);
* B_e/B_{e′} (H_{e′}/H_e).

KB_e/B_{e′} is never cyclic. The counts are

X(k) = m(KB_k) and Y(k) = m(B_k),

with M = X(1), x = X(2) = m(KB⁺), m_K = X(n), R = Y(1), and Y(n) = m_ℚ = 1.

**Inputs.**

* **(H1) Cyclic deck traces** (XXVI.A Lemma 11.1, L10940–L10981, with Whittaker-normalized intertwiners).
  * On V (over L, dim M): translations have trace R, and an element of H of order k has trace X(k).
  * On the *separate* space over KB_e (dim X(e)): an element of order j of H/H_e has trace X(ej).
  * On the *separate* space over B_e (dim Y(e)): an element of order j has trace Y(ej).
  * Each must be a genuine character. **No lower space is identified with invariants upstairs, and no trace is read as an invariant dimension.**
* **(H2) Totally real unit counts.** Y(e) = 1 for e even (XXVI.A Prop 33.4, L38909–L38923, for a full regular root-integral rational source).
* **(H3) Gram and transport law** ([quintic report §§3–5](https://github.com/jawest/langlands-atg/blob/7a10df5b21f0ca623ff4f11d42e33520215bbade/research/reductive-reciprocity/E8-QUINTIC-MOVING-AVERAGE.md), [seventh-root report §§2–3](https://github.com/jawest/langlands-atg/blob/4db79326ab64f9122d1655d662d17ea9b2f3cb01/research/reductive-reciprocity/E8-SEVENTH-ROOT-THRESHOLD.md)). These arguments are uniform in p: the dihedral comparison is U ⋊ H₂ over F = B₂, and the centralizer of i is H. There is w ∈ V^G with ‖w‖² = M, and an H-fixed v with ‖v‖² = x ≥ 1, ⟨w, v⟩ = x and ⟨v, gv⟩ = 1 for g ∉ H. Consequently ‖P_G v‖² = (x+p−1)/p, with b ≥ 1 copies of W when x > 1.
* **(H4) Mean alignment.** P_G v ∈ ℂw. Given (H3), this is equivalent to M(x+p−1) = p·x².
* **(H5) Absence.** X(n) = m_K = 0.

## 2. Reduction to a finite problem

**V's character.** V|_H = φ + b·reg, where φ = Σ_d n_d ρ_d, ρ_d is the sum of the characters of order d, and S = dim V^U = φ(1). This uses W|_H = reg_H, since H fixes 0 and acts regularly on 𝔽_p^×. So M = S + n·b, R = S − b = M − p·b, and X(k) = φ(element of order k) for k > 1.

Three consequences:

* **R ≡ M (mod p).**
* **M ≡ S ≡ x (mod 2)**, since x = tr(i | V^U) because W has trace 0 off translations.
* **R is odd**, since complex conjugation acts on the B-space with trace Y(2) = 1.

**Finite candidate list (Lemma 1).** Put D = x + n. Alignment gives D | p·x², and x ≡ −n (mod D), so **D | p·n²** and D ≥ p. Hence there are finitely many aligned pairs (x, M), with M = p·x²/D. They are listed by the checker: 13, 13, 22, 13, 22, 13 and 40 pairs for p = 7, 11, 13, 17, 19, 23, 31.

Writing D = p^ε·D′ with D′ | n²:

* ε = 0 gives M ≡ 0 (mod p);
* ε = 1 gives M ≡ D′^{−1} (mod p).

**Deciding one candidate.** Process the divisors of n top-down.

* Each X(e) must make its lower-space character valid. For a cyclic group this pins X(e) to one residue class mod n/e above a threshold.
* Even-index X(k) are bounded by x, since they are trace values of the space over KB⁺.
* Odd-index X(k) are bounded by S ≤ M − n.
* Y(k) for odd k is bounded by R.

The checker does three things.

* **Exact residue set.** It computes the set of S mod n reachable by the lower-space system. At an odd level, one period k < e reaches every residue mod n, and positivity can always be restored by lifting. For x > n², the even unknowns are reduced to the box [0, n); this is accepted only after checking that every congruence-admissible box point is a valid character. A candidate whose M mod n is unreachable is **excluded by proof** (status `residue`).
* **Witnesses.** Otherwise it searches for a witness, and accepts one only after independent verification of every trace, every lower character, the B-side system, the Gram law and alignment.
* **Exhaustive fallback.** Failing that, it searches exhaustively inside the rigorous caps (status `exhaustive`). An `undecided` status aborts the run, and none occurs.

## 3. The two uniform theorems

**Theorem A.** Assume (H1) at the involution, (H3), (H4) and (H5). If R < p, then R ≥ (p+1)/2.

*Proof.* Since x = tr(i | V^U) ≤ dim V^U = S = R + b, we have p·x ≤ p·R + M − R. Substitute M = p·x²/(x+p−1). This gives p·x ≤ R(x + p − 1), so

x(p − R) ≤ R(p − 1).

Now consider the possible candidates.

* If D = pD′ with D′ ≥ 2, then x = D − n ≥ p + 1. Combined with the inequality this forces R ≥ (p+1)/2.
* If D = p, then x = 1 and M = 1. So b = 0 and V is the trivial line, whence m_K = tr(t | V) = 1, contradicting absence.
* If D | n² (ε = 0), then M ≡ 0 (mod p), so R ≡ 0 (mod p), which is impossible for 1 ≤ R < p. ∎

**Theorem B.** Under the same inputs, R ≢ 1 (mod p).

*Proof.* R ≡ M (mod p), so we need ε = 1 and D′ ≡ 1 (mod p). The cofactor of D′ in n² is then also ≡ 1 (mod p). If 1 < D′ < n², both factors are at least p + 1, and their product is at least (p+1)² > n², which is impossible. So D′ ∈ {1, n²}.

* D′ = 1 is the trivial-line case above.
* D′ = n² gives x = n(pn − 1), which is even, and M = (pn − 1)², which is odd. This contradicts M ≡ x (mod 2). ∎

The checker asserts both proofs' arithmetic for each p it runs. It also asserts that the exact search never realizes R ≡ 1 (mod p), or any R < (p+1)/2.

## 4. Why composite p − 1 gives small minima

When 3 | p − 1, the choice x = n/2 gives D = 3n/2, which divides p·n². The candidate is then M = pn/6, with the space over KB⁺ equal to the regular representation of C_{n/2}. It is feasible whenever the trace bound x ≤ S and the parity of R can be met:

* p = 13: M = 26, R = 13;
* p = 19: M = 57, R = 19;
* p = 7: M = 7 fails, since S = 1 < x = 3.

For safe primes, x must be a multiple of ℓ = n/2. Parity then forces the larger value p(ℓ−2)². For p = 17, the B-side congruence R ≡ 1 (mod 16) removes every residue-0 candidate, and the minimum is 162.

## 5. p = 31

p − 1 = 30 = 2·3·5, so the odd levels are 3, 5, 15 and the even free levels are 6 and 10.

**Candidates.** There are 40 aligned candidates and 24 are feasible. The 16 exclusions are all by residue.

**Residues.** The candidate residues of R mod 31 cover 25 classes; the 18 feasible classes are listed in §0. Residue 1 is absent, as Theorem B requires.

**Minimum.** M = 155 = pn/6, i.e. the x = n/2 family of §4. The model has x = 15, R = 93, b = 2, and character multiplicities

n_d = {1: 5, 2: 4, 3: 3, 5: 5, 6: 2, 10: 4, 15: 3, 30: 2}.

Its lower counts are X(3) = 20 and X(5) = X(6) = X(10) = X(15) = 0. So the space over KB⁺ is the regular representation of C₁₅, and the space over KB₃ (a field of degree 310) is two copies of the regular representation of C₁₀.

**Small R.** The odd R < 31 that occur are 21, 25 and 29, at M = 1323, 3125 and 12615. Theorem A allows R ≥ 16, so the first allowed odd values 17 and 19 are not realized.

The run takes 94 s.

## 6. Reproduce and limits

```
python3 -I research/reductive-reciprocity/check_e8_composite_alignment.py            # 7 11 13 17 19 23 31
python3 -I research/reductive-reciprocity/check_e8_composite_alignment.py 13 17      # chosen primes
```

The default run takes about 4.5 minutes, most of it p = 17 and p = 31. It ends with `all checks passed`.

**Completeness.**

* The candidate list is complete (Lemma 1).
* Each verdict is a verified witness, a proved residue exclusion, or an exhaustive search inside proved bounds.
* The exhaustive fallback has a leaf limit of 2·10⁶. Reaching it makes the run fail loudly; it was not reached for any listed p.
* The small-R table is exact by the same routine with b fixed, after the rigorous filter of Theorem A.

**What this does not show.**

* Nothing about the arithmetic truth of (H1)–(H4) for an actual source.
* No upper bound on M.
* Nothing about primes not run, beyond Theorems A and B, which hold for all odd p.
