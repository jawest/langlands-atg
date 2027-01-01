# The E₆ side of the F₄ fold: the Levi ledger, the 27^{|S|} factor and the last arithmetic input

**Status.** This is a conditional audit at `9af1c35`. It takes openai/math `a2bbc6fd79ca59f967fa6599169d1e688ca75185`, `preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex` as hypotheses. Below, **A Lnnn** means that file at line nnn, and theorem numbers were recomputed from the `[section]` counters.

The D₅ transport and end calibration (T1) are left to the independent review. **Temporary assumption (A0): |c(t)| = 1** at the fold's rank-five factorization, in the notation of [F4-D5-RANK-TRANSPORT.md](F4-D5-RANK-TRANSPORT.md). Nothing below re-derives A0, and T2 is not assumed anywhere. The finite facts are reproduced by [check_f4_e6_levi.py](check_f4_e6_levi.py): standard library only, under one second, 10,277 checks.

Labels used throughout:

* **printed**: a statement of XXVI.A taken as given;
* **assumed**: an arithmetic hypothesis of XXVI.A, or a finite comparison it lists as an input;
* **new**: a deduction made here.

## 0. Results

1. **The route is reconstructed (§1).** It runs from the rank-five Levi point to pinned multiplicity one of the fold gr over the top field K, then down to F. It has seven links, and each is either printed or an explicitly assumed input of Hypothesis 123.12 (A L90227–L90254).
2. **The factor 27^{|S|} enters exactly twice and cancels exactly (§2).**
   * *Off the walls* it comes from Theorem 118.7 (A L80156–L80167).
   * *On changing local conditions* it comes from Theorem 103.2 with Lemma 117.1, where the Springer Euler characteristic is 27 (A L91704–L91715).
   * Both are the same local number: [W(E₆):W(D₅)] = 27 chambers, i.e. the Iwahori-fixed dimension of the Levi-Steinberg induction. Only **equality** of the two factors is used, never their value.
   * The return to the classical end at gr contributes no 27: the Springer product of gr's own ramification is positive and cancels.
3. **Sign bookkeeping on the E₆ side is unnecessary for multiplicity one (new, §3).** Every E₆ link is needed only in absolute value. Conversely, since the printed chain is signed and m_E ≥ 0, **A0 forces c(t) = +1**. An independent computation giving c(t) = −1 would contradict printed statements.
4. **Occurrence versus one (new, §4).** For occurrence over K, every link may be weakened to "zero iff zero". But positivity at the top need not descend. Lemma 123.25 needs a count of exactly one, and in general a regular representation of C_p has upstairs count p and downstairs count 0. What does descend is a congruence: through a cyclic step of prime degree p the downstairs count is ≡ the upstairs count (mod p). So a positive count descends when p ∤ m. Without A0 this does not control a tower of mixed primes.
5. **The shortcut fails: S cannot be empty (new quantification, §5).** Hypothesis 118.1(2) demands |Z_±| ≥ 100d (A L79984), and the demand is substantive. It is the only source of the codimension in Proposition 118.14 that must beat the duality shift 39d + ℓ.
   * With the printed slice dimension s + 3d + 40f + 1 (A L90814–L90822), the exact requirement there is **|Z_{−σ}| ≥ 42d + 40f + 2** for each sign. This is weaker than 100d, but always positive.
   * The fold cannot supply these places. At the control levels 97 and 67 the form is Steinberg at one prime only, giving at most d places where 2(42d + 40f + 2) are needed. Its monodromy there is E₆-regular (χ = 1), not D₅-Levi-regular (χ = 27).
   * Hence the profile change (Theorem 103.2) and the deletion (Lemma 117.1) are **unavoidable on both the E₆ and the D₅ side**. No choice of field, passive set or endpoint inside Part III removes a link.
6. **The weakest E₆-side input (§6).** After the printed reductions of Propositions 127.4 and 128.4, Proposition 130.1 and Corollary 130.2, the E₆ side needs only three things:
   * **(E-I)** the finite comparisons of §126 on the **exceptional E₆ patches with A and/or B unrestricted**, as fed to Hypotheses 118.3–118.5 by Proposition 128.4 (A L96132–L96160);
   * **(E-II)** the Theorem 73.7 law and passive-Iwahori comparisons on E₆, for the profile and deletion steps;
   * **(E-III)** at the end gr, the inertia-matrix comparison of Lemma 127.6(2) (A L95605–L95640). The manuscript itself says this "remains an arithmetic hypothesis" (A L97519–L97521).

**Strongest result.** *Under A0 and the printed statements:*

* T2, in its absolute form, follows from (E-I), (E-II) and (E-III) alone.
* No sign, no value of 27 and no Part II hypothesis is needed.
* Multiplicity one at K descends to F by Lemma 123.25.

**First missing input, in route order:** (E-I), the finite comparisons on the E₆ patch with **both** A and B unrestricted. This patch carries the move off the wall. It has no counterpart on the D₅ side, and no printed statement supplies it. A checkable weaker statement that would replace all of (E-I) is in §6.

## 1. The route, link by link

Notation:

* gr: the fold on split adjoint E₆;
* m_E = m_K(gr): its pinned multiplicity at the top field;
* V_E: the full E₆ vertex above the fold's reduction, with S = ∅;
* c_E: its signed ordinary rank;
* c_D: the signed rank of the derived D₅ vertex with S = ∅, which is c(t) by T1;
* S = Z₊ ⊔ Z₋: the passive places of Proposition 123.16(a).

| # | Link | Identity | Source | Status |
|---|---|---|---|---|
| L1 | the Levi point b ∈ L exists, meeting Hyps 118.1–118.2 | geometry | Prop 123.16(a), A L90625–L90860 | printed; uses \|Z_±\| ≥ 100d (A L90670) |
| L2 | Levi ordinary rank at b equals c_{D,S} | c_L = c_{D,S} | Prop 123.15, A L90371–L90570; Thm 103.2 with regular D₅ nilpotents (χ = 1) | printed, given Prop 123.15(iii): assumed, D₅ tests |
| L2′ | D₅ deletion | c_{D,S} = c_D | Lemma 117.1, A L79745–L79782; Thm 103.2 last clause, A L72318–L72321 | assumed: passive Iwahori readings of Thm 73.7 |
| L3 | off the walls | c_H = 27^{\|S\|} c_L | Thm 118.7, A L80156–L80167 | printed, given Hyps 118.3–118.5 (assumed; finite form in Prop 128.4) |
| L4 | transport to the full checkpoint | equal normalized ranks | Thm 96.3, A L69681–L69715 | printed, given Hyp 96.2 (assumed) |
| L5 | A, B unrestricted → ordinary | equal ranks | Thm 102.3, A L72110–L72122 | printed, given Hyps 98.1, 102.2 (assumed) |
| L6 | profile S → S = ∅ on E₆ | rank = 27^{\|S\|} c_E | Thm 103.2 and Lemma 117.1; A L91704–L91715 | printed, given Hyp 103.1 (assumed; supplied by Thm 73.7) |
| L7 | end at gr | c_E = m_E, end sign (−1)^{ud/2} = 1 | Thm 117.2 end edge (A L79839–L79862); Thm 116.3 (A L79618–L79734); Prop 123.10 (A L90023–L90168); sign at A L91677 | printed, given Hyp 116.2 at gr; (1) supplied by Prop 127.4 (A L95364–L95400); (2) reduced to Lemma 127.6 |
| L8 | descent K → F | m_E(K) = 1 ⇒ count one over F | Lemma 123.25, A L91767–L91812 | printed; needs exactly one |

Composing L1–L7 gives **27^{|S|}c_E = c_H = 27^{|S|}c_{D,S} = 27^{|S|}c_D**. This is exactly the printed synthesis (A L91655–L91715).

With A0 and T1 this gives m_E = |c_E| = |c_D| = 1.

## 2. The 27^{|S|} factor

**Off the walls (L3).** Theorem 118.7 normalizes by the rank of the local tester. The factor arises in Lemma 118.15, "the remaining 27 chambers at each place contribute equally", from the chambers positive on the internal roots (A L80811–L80813).

Check [A] confirms:

* the minuscule orbit has 27 weights;
* |W(E₆)| = 51840 and |W(D₅)| = 1920, with index 27;
* the 27 splits under D₅ as 1 + 16 + 10, with central weights 4, 1, −2 (as used in Proposition 123.15, A L90509–L90512).

The sign in L3 is (−1)^{c_*}, with c_* = 16f even. This is the binomial identity at A L80965–L80969, checked in [C] for c ≤ 79. The Segre multiplicity binom(2c−2, c−1) is checked by finite differences.

**Changing local conditions (L6).** Theorem 103.2 gives the rank at profile (O_v) as c·∏χ(O_v). The D₅-Levi-regular nilpotent in E₆ has χ = 27: the fixed flags lie in 27 copies of the internal flag variety, one flag each (A L91706–L91713). Lemma 117.1 identifies c with the S = ∅ rank. It needs the passive Iwahori spectral equations, and the factor |W| there comes from the Iwahori Hecke algebra being a |W|×|W| matrix algebra over its completed centre.

**Returning to the classical endpoint (L7).** Theorem 116.3 gives m·∏χ_top(𝓑_{H,e_v}) over gr's own ramified places. Theorem 117.2 cancels that positive product (A L79856–L79860). No 27 appears here, because gr is unramified at the fresh places Z_±.

**Cancellation.** The two factors 27^{|S|} in L3 and L6 are equal by two printed computations of one local quantity. So the identity |c_E| = |c_D| uses only that they are **the same nonzero number**.

## 3. Signs: what is needed and what is forced

| Link | Needed for m_E = 1 under A0 | Printed form |
|---|---|---|
| L2, L2′ | absolute value | signed: χ = 1 > 0, \|W(D₅)\| > 0 |
| L3 | absolute value | signed (c_* even) |
| L4, L5 | absolute value | signed |
| L6 | absolute value | signed: 27^{\|S\|} > 0, \|W(E₆)\| > 0 |
| L7 | absolute value | signed: (−1)^{ud/2} = 1 with u = 36 and 4 ∣ d (check [A]) |

**New deduction.** The printed chain gives c_E = c_D with signs, and c_E = m_E ≥ 0. So T1 together with the printed E₆ chain forces **c(t) ≥ 0**, and A0 then gives c(t) = +1. This is a consistency test for the independent T1 review: it cannot legitimately end with c(t) = −1.

## 4. Occurrence versus multiplicity one

**Over the top field K.** If only m_E(K) > 0 is wanted, every link can be read as "zero iff zero". The factors 27^{|S|}, |W| and the positive Springer products are nonzero. So c(t) ≠ 0 ⇒ m_E(K) ≥ 1.

**Descent does not follow from positivity.** Lemma 123.25 uses the trace of an order-p, Whittaker-normalized deck operator on the upstairs pinned space, which equals the downstairs count. On a line that trace is a root of unity and a nonnegative integer, hence 1. On an m-dimensional space the integral trace forces equal multiplicities for the nontrivial p-th roots. Hence

downstairs count ≡ m (mod p).

So if p ∤ m, the downstairs count is positive (check [E], exhaustive for p ≤ 7 and multiplicities ≤ 3). The regular representation of C_p, with m = p and trace 0, shows positivity alone does not descend.

The preparation towers use several primes (μ₈, μ₄₈ and cyclic steps of prime degree; A L91622–L91624). The congruence gives no control at the next prime. **Therefore the transfer theorem over F genuinely needs m_E(K) = 1**, i.e. the absolute values in §3, and not only nonvanishing.

## 5. Can one link be removed? S = ∅ and the exact obstruction

**The printed demand.** Hypothesis 118.1(2) requires |Z_σ| ≥ 100d for each sign (A L79984). Proposition 123.16(a) builds the Levi point with Z_± of that size (A L90669–L90672).

**Where it is used.** In Proposition 118.14 (A L80672–L80738), null-homotopy of the cubes at Z_{−σ} forces every gap there to vanish. The support then has dimension at most n₀ − |Z_{−σ}|, and the annihilator has height at least ℓ + |Z_{−σ}| − (n₀ − s). Ext vanishes below that height. The relative complex in degree 39d + ℓ − i − j must be negative, so the height must exceed 39d + ℓ.

* The printed bound uses n₀ ≤ s + 50d (A L80693–L80699).
* With the actual n₀ = s + 3d + 40f + 1 of Proposition 123.16 (A L90814–L90822: Lie and Borel dimensions 46 and 26, 40f from A and B, minus 45), **|Z_{−σ}| ≥ 42d + 40f + 2 suffices, and this is the least size that works in that argument** (check [D]).
* Since 2f ≤ d this is at most 62d + 2 ≤ 100d.
* In every case it is **positive**, so S ≠ ∅.

**Can the fold supply S?** No. This is the first exact obstruction to choosing the endpoint so that the profile links L2′ and L6 disappear.

* The passive places need D₅-Levi-regular monodromy with Frobenius q^{ρ_σ}, in number 2(42d + 40f + 2) > 2d.
* A fold of a weight-2 newform of prime level N, as at the control levels 97 and 67, ramifies only over N. At most d places of K lie over N.
* There the monodromy is principal in F₄, hence principal in E₆ (χ = 1), and never D₅-Levi-regular (χ = 27).

So S must consist of fresh places where gr is unramified. That forces L6 (E₆ profile and deletion) and L2′ (D₅ deletion). Check [F] records the count.

**Field choice.** This changes nothing, since the requirement scales with d. **Comparison switch (control, level 97, prime λ₁).** The dyadic class becomes o and T1 is bypassed. But Hypothesis 65.1(2) is class-independent, so L1–L8 are needed verbatim. **Hard case (level 67).** T1 and L1–L8 are both needed. The E₆ ledger is therefore the same at both levels; the levels differ only on the D₅ side.

**A route outside Part III (assumed, not weaker).** Under Hypothesis 6.1 (A L9731), Proposition 63.1 (A L51527–L51536) and Corollary 64.1 give weight one for E₆ **Weil** actions with diagram-invariant regular root-integral labels. An F₄ fold has such labels, because the diagram involution fixes them. That would settle zero-monodromy folds with no T1 or T2. But at levels 97 and 67 the fold has principal monodromy at the level prime, so it is not a Weil action. Using that route would require linking gr to a congruent zero-monodromy E₆ end through the Theorem 117.2 diagram. That is a further existence and congruence input, in addition to Hypothesis 6.1.

## 6. The weakest E₆-side input, and a checkable weaker sufficient statement

**What the printed reductions already supply.**

* Hypothesis 116.2(1) at gr is supplied by Proposition 127.4 (A L95364–L95400). It covers the ends of Proposition 123.10, which include the E₆ fold with m = m_E, given the Theorem 73.7 law comparisons. Hypothesis 116.2(2) reduces to the translated-inertia tests of Corollary 127.5 (A L95547–L95575).
* Lemma 127.6(1) is supplied by Proposition 130.1 (A L97529–L97550).
* Hypotheses 118.3–118.5 follow from the finite comparisons listed in Proposition 128.4 (A L96132–L96160). Corollary 130.2 (A L97681–L97725) collects all of these.

*Pointer for the T1 review, not used here.* Whether the class-t end ψ is an end of Proposition 123.10 is exactly what would let Proposition 127.4 supply the missing classical specialization on the D₅ side. This looks like the decisive check in F4-D5-RANK-TRANSPORT §9.

**What remains on the E₆ side.**

| Input | Enters at | Shared with the D₅ side? |
|---|---|---|
| (E-I) §126 finite comparisons on E₆ patches with A and/or B unrestricted, including the closed-face and relative arrows (Prop 128.4) | L3 | no; new to E₆ |
| (E-II) Theorem 73.7 law and passive-Iwahori comparisons on E₆ | L4–L6 | same kind as Hyp 123.12(1) on D₅ |
| (E-III) Lemma 127.6(2) at gr, or its kernel-inclusion alternative | L7 | same kind as at the D-type ends |

**First missing input.** (E-I) on the **two-unrestricted** exceptional patch. By Lemma 118.8 (A L80189–L80203), the move off the wall needs A and B both unrestricted: with an ordinary chamber at A the germ lies in the Levi locus. No printed statement supplies this patch.

**Checkable weaker sufficient statement (J).** *At one full point x on the chosen branch off the walls, with A and B unrestricted and Iwahori at S,*

|c_H(x)| = 27^{|S|} · |c_L|.

Given (J), L4–L7 (with (E-II), (E-III)) and L2, L2′, one gets |c_E| = |c_D| by transport. Theorem 96.3 makes the rank constant on the branch. (J) replaces all of Hypotheses 118.3–118.5 by a single absolute identity at a single point:

* it needs no sign;
* it needs no facet selection for both σ;
* it needs no statement at the Levi point itself.

For occurrence over K only, (J) weakens further to **c_H(x) ≠ 0 whenever c_L ≠ 0**. By §4 that does not descend to F.

(J) is the printed conclusion of Proposition 128.4. I found no derivation of (J) from fewer inputs. The natural test is whether Lemma 118.16's face rule, Hypothesis 118.5(4), can be obtained from the D₅-side induction data. If it can, (E-I) shrinks to the chart rules 118.5(1)–(3).

## 7. Reproduce

```
python3 -I research/reductive-reciprocity/check_f4_e6_levi.py
```

The script runs 10,277 checks in under a second:

* [A] E₆/D₅ Weyl groups, the 27 chambers, and the 1 + 16 + 10 split with central weights;
* [B] the height claims in the proof of Lemma 118.10: a unique drop-one weight, the N¹⁰ link, a cap of 9 < 11 after deleting any internal simple root, and all internal roots at drop 11;
* [C] the Segre multiplicity and alternating binomial sum behind Theorem 118.7's sign;
* [D] the exact passive-size threshold 42d + 40f + 2 and its minimality within Proposition 118.14's argument;
* [E] the mod-p trace congruence and the regular-representation counterexample to descent of positivity;
* [F] the passive-set obstruction at levels 97 and 67.

It checks no analytic or arithmetic statement of the manuscript.
