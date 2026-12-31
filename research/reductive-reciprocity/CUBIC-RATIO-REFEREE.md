# Referee note: the cubic-ratio zero discrepancy

**Target.** [CUBIC-RATIO-ZERO-DISCREPANCY.md at f03abb4](https://github.com/jawest/langlands-atg/blob/f03abb4e87200f8318e5ac62207499a100ac7f85/research/reductive-reciprocity/CUBIC-RATIO-ZERO-DISCREPANCY.md) (**N**), §§1–2. No third form, cyclic descent or symmetric-sixth lift is assumed.

**Replay.** `python3 -I check_cubic_ratio_referee.py`: standard library, 201 checks, about 0.05 s. All checks are exact except one numerical check of a gamma-factor identity, which is labelled.

## Verdict

**§1 is correct.** The two good-place identities hold at every power, including the order-five swap places where the two forms have different ratios. The other adjoint gives a simple pole and the original one cancels. Enlarging `S` and allowing noncuspidal degree-two candidates are both handled.

**§2 is correct after repairs (R1–R3 below).** The quantifier "for every sufficiently ramified η, some χ unramified on `S`" follows. The pole lies **strictly** inside `0<Re z<1`.

**First gap (R1).** At good places with `d⁶=q^{±1}` the spherical constituent of `d³×d^{-3}` is the one-dimensional representation, which is not generic. This happens when π is complementary series with exponent exactly `1/12`, which the bound `7/64` does not exclude. N's restricted product `T` then has non-generic components, possibly at infinitely many places, and N does not address this.

The gap is repairable. The converse theorem is used in the form that admits non-generic components through their standard modules: Cogdell, Fields lectures, Lecture 6 note and Theorem 10.1. Its conclusion is then an automorphic representation agreeing with `T` only up to constituent, at almost all places. That still contradicts §1, which uses only almost-everywhere Satake parameters.

**Archimedean restriction.** It **cannot be removed** by this method. At a real discrete-series place of weight `k≥2`, the virtual parameter is `J₃ ⊕ sgn ⊖ 1`. For **every** genuine choice of `T_∞`, `Λ(s,T⊗ν)` then has a pole at `s=−it−δ` (where `ν_∞=|·|^{it}sgn^δ`), whatever `Q_ν` does. So the converse theorem never applies.

**Sharpest honest criterion.** No condition is needed at complex places. At each real place the method works exactly when `π_{i,v}` is **not** essentially discrete series of weight ≥2, that is, when its L-parameter is reducible.

## 1. §1, recomputed

At a good place write `[m]` for `{d^r : |r|≤m}`. Then `A_i=[1]`, `B=[2]`, `D_i={d^{±3}}`, and `E=∧²B`. The replay checks, as multisets at the `k`-th power for `k=1…12`:
* `E=A_i⊕B⊕D_i`;
* `A_i⊗B=A_i⊕B²⊕D_i`;
* `E⊗A=B⊕B⊗B` with the **same** ratio.

`E` and `B⊗B` depend only on the multiset `B`. So the third identity also holds with the ratio `e` of π_j. That ratio is `e=d^{±1}`, or `e=d^{±2}` at order-five swap places, where `A_i≠A_j` locally. The combined identity

`D_i⊗A_j = B + B⊗B − A_i⊗A_j − B⊗A_j`

is verified directly in the swap model, exponents mod 5, at powers 1–10. Equality of the multisets gives equality of the good Euler factors at every power.

**Poles at `s=1`.**
* `L^S(B×B)` has a simple pole.
* `L^S(B)`, `L^S(B×A_j)` and `L^S(A_i×A_j)` are regular and nonzero, for `j≠i`. This uses Jacquet–Shalika, Shahidi and `A_i≇A_j=A_j^∨`.
* For `j=i` the two simple poles cancel, leaving a finite nonzero value.

**Enlarging `S`.** Each removed good factor is finite and nonzero at 1: every Satake parameter of the products has modulus at most `q^{4·7/32}<q` (Blomer–Brumley).

**Degree-two candidates.** Every automorphic representation of `GL₂` has almost-everywhere Satake parameters equal to those of an isobaric sum. These are a cusp, or `χ₁|·|^{t₁}⊞χ₂|·|^{t₂}`. Its pairing with the cusp `A_j` of `GL₃` is entire. **Correct.**

**Icosahedral test** (exact, over ℚ(√5)). Take an icosahedral ρ and its Galois conjugate ρ′. The conjugation changes ratios only on the two classes of order five.
* `Ad ρ=3`, `Ad ρ′=3′`, and the normalized fourth is `5` for both.
* `∧²5=3+3′+4`.
* `D_i` as a class function is `3′+4−5`: a virtual character with a negative multiplicity, so no two-dimensional representation.
* `⟨D_i⊗3′,1⟩=1` (pole against the other adjoint) and `⟨D_i⊗3,1⟩=0` (cancellation).

For odd ρ the real place has `d=sgn` and `D=sgn⊕sgn`, an irreducible principal series, so N's archimedean hypothesis holds. §2 then predicts an uncancelled zero of `L(s,5⊗ν)` against `L(s,3′⊗ν)L(s,4⊗ν)` for some admissible ν. This is consistent with everything known. The test passes.

## 2. Audit of §2

**Converse theorem.** The precise statement used is [Cogdell, Fields lectures, Thm 10.1(ii)](https://people.math.osu.edu/cogdell.1/fields-www.pdf). Its inputs are:
* π irreducible admissible on `GL_n(𝔸)`, with automorphic central character and `L(s,π)` convergent far right;
* `L(s,π×π′)` nice (entire, bounded in vertical strips, with the functional equation) for every π′ in `T^S(n−1)`, the cusps of `GL₁,…,GL_{n−1}` unramified at the finite set `S`.

The conclusion is an automorphic `π₁` with `π_{1,v}≅π_v` for `v∉S`. N cites the survey version, [PSCT Thm 3.2](https://people.math.osu.edu/cogdell.1/PSCT-www.pdf), which is the same statement.

For `n=2` the twists are Hecke characters unramified on `S`. Applied to `T⊗η`, with central character `η²` since `ω_T=1`, this is exactly N's use. Untwisting by the Hecke character η is harmless.

**The quantifier.** η is fixed and high ramification is used **only** in the local comparison at `S`. The twists `ν=ηχ` with χ unramified on `S` keep the same conductor at `S`. So if every `Q_{ηχ}` were nice, the theorem would apply. Hence: **for every** sufficiently ramified η there **exists** χ such that `Q_{ηχ}` is not entire.

Niceness of the dual comes free from N's functional equation `Q_ν(s)=ε·Q_{ν^{-1}}(1−s)`. Characters `|·|^{σ}` only translate `s`.

**Local comparison, place by place.**
* *Good places, including where η is ramified:* the parameters are unramified, the multiset identity is exact, and the ε-factors of unramified twists agree because `det(A_i⊗B)=det(A_i)det(B)²det(T)=1`.
* *Places in `S`:* only dimension (15) and determinant (1) are used. Deligne–Henniart stability for Weil–Deligne parameters applies: a highly ramified twist kills inertia invariants, hence the L-factors and the monodromy correction. Local Langlands for pairs identifies the Rankin–Selberg factors with Artin factors. **Correct.**
* *Infinite places, under the hypothesis:* exact.

**Central character, finite order, vertical bounds.**
* `ω_T=1`.
* An entire quotient of entire functions of finite order has finite order, by the Nevanlinna bound `T(r,g/h)≤T(r,g)+T(r,h)+O(1)`.
* On a far-right line, absolute convergence and the two Gamma factors of `T_∞` bound the quotient. The functional equation bounds the reflected line, and Phragmén–Lindelöf fills the strip. **Correct.**

**Where the zero is.** The numerator `Λ(A_i×(B⊗ν))` is entire (unequal ranks). A pole of `Q_ν` at `z` is therefore a zero of `Λ(A_i⊗ν)Λ(B⊗ν)²` of higher multiplicity than in the numerator. These completed L-functions of cusps have no zeros for `Re s≥1` (Jacquet–Shalika and the Euler product) or for `Re s≤0` (functional equation). Hence `0<Re z<1`. **Correct.**

### Repairs

* **R1 (reducible principal series at good places).**
  - At `v∉S` with `d⁶=q^{±1}`, `T_v` must be the irreducible spherical constituent (a character composed with det), with L- and ε-factors taken from its standard module `Ξ_v=d³×d^{-3}`. Cogdell, Fields lectures, Lecture 6 (note after the hypotheses), says this is how non-generic components are handled. Theorem 10.1 is proved there for generic π, with this device indicated.
  - The resulting `π₁` agrees with `T` at almost all places, so it has Satake parameters `D_i` almost everywhere, which contradicts §1.
  - Without this device one would need `d⁶≠q^{±1}` at almost all places. That is not known: it requires an exponent below `1/12`, whereas the proven bound is `7/64`.
  - At infinity the same device lets N drop "generic" from its hypothesis.
* **R2 (statement of the archimedean hypothesis).** "Parameters `[1],[2]` for a local character `d`" holds automatically at complex places and at real principal-series places, including weight one. It fails exactly at real discrete-series places of weight ≥2.
* **R3 (citation).** Theorem 10.1 of the Fields lectures, or CPS, is the theorem used. The survey's 3.2 is a restatement.

## 3. Removing the archimedean restriction: it cannot be done by this method

At a real place where `π_i` is a weight-`k` discrete series, `k≥2`, the parameter is `Ind(z/|z|)^{k−1}`. Write `J_n` for `Ind_{ℂ^×}^{W_ℝ}(z/|z|)^{2n(k−1)}`, which has determinant `sgn` and L-factor `Γ_ℂ(s+n(k−1))`. Then:
* `A=sgn⊕J₁`;
* `B=1⊕J₁⊕J₂`;
* the virtual parameter is `A⊗B−A−2B = J₃ ⊕ sgn ⊖ 1`. Its dimension is 2 and its determinant is 1, while `det J₃=sgn`.

So the **residual sign character** is `sgn⊖1`. Its gamma ratio is not constant: `γ(s,sgn)/γ(s,1)=i·cot(πs/2)` (numerical check).

**No genuine `T_∞` works.** Take `ν_∞=|·|^{it}sgn^δ` and any genuine 2-dimensional `T_∞`. Then

`Λ(T⊗ν)=Q_ν·r_ν` with `r_ν=L(T_∞⊗ν_∞)Γ_ℝ(s+it+δ)/(Γ_ℂ(s+it+3(k−1))Γ_ℝ(s+it+1−δ))`.

* `L(T_∞⊗ν_∞)` has no zeros.
* `Γ_ℝ(s+it+δ)` has a pole at `s=−it−δ`.
* Neither denominator factor has a pole there when `k≥2` (checked for `k≤59`, and in general because `3(k−1)>1`).
* `Q_ν(−it−δ)=ε·Q_{ν^{-1}}(1+it+δ)` is finite and nonzero, by nonvanishing on `Re s=1` and absolute convergence for `Re s>1`.

So `Λ(T⊗ν)` has a pole for **every** ν, whether or not `Q_ν` is entire, and the converse theorem's hypothesis fails. Matching gamma factors alone cannot help: the correction is the virtual `sgn⊖1`, an unavoidable non-constant factor in both the L-function and the functional equation. Replacing the missing local factor by a formal identity would be exactly the forbidden move.

## 4. Strongest corrected theorem

**Theorem.** Let `L` be a number field and let `π_i,π_j` be unitary cuspidal on `GL₂/L`, with distinct cuspidal adjoints and the same cuspidal normalized fourth `B`. Assume that at no real place is `π_i` essentially discrete series of weight ≥2. No condition is needed at complex places, and none at finite places. Let `S` be a finite set of finite places containing the bad places of `π_i`. Then:
1. Every automorphic representation of `GL₂(𝔸_L)` fails to have Satake parameters `{d^{±3}}` at almost all places. This part holds with no archimedean condition.
2. For every Hecke character η sufficiently highly ramified at each place of `S`, there is a Hecke character χ unramified on `S` such that, with `ν=ηχ`, the quotient `Λ(s,A_i×(B⊗ν))/(Λ(s,A_i⊗ν)Λ(s,B⊗ν)²)` has a pole at some `z` with `0<Re z<1`. Equivalently, some zero of the denominator there is not matched with full multiplicity by the numerator.

*Proof.* §1 as verified in §1 of this note. Then N §2 with R1 (standard modules at reducibility places, conclusion up to constituent) and R2. The archimedean condition is necessary for the method by §3.

**Not shown.** Which ν, or whether `ν=1`, works. Any exclusion of coincidence. Anything at real discrete-series places.
