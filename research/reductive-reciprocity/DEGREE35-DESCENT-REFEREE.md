# Referee report: the degree-35 cubic-descent test

**Target.** [SYM4-TAIL-AND-DESCENT.md at 48c3992](https://github.com/jawest/langlands-atg/blob/48c3992f1074e3661231a8853488d550afbdf5e5/research/reductive-reciprocity/SYM4-TAIL-AND-DESCENT.md) (**N**) and its checker.

**Brief.** Try to break the claimed implication. Finding a continuation theorem is out of scope.

**Replay.**
* `python3 -I check_degree35_referee.py` (this directory). It uses the standard library only and exact arithmetic throughout, runs 22,863 checks and takes about 0.3 s.
* `numeric_degree35_lp.py` is a floating-point companion, labelled as such.
* N's own checker needs SymPy, which is not installed on the refereeing machine, so it was **not run**. Every claim it tests was re-derived independently.

## Verdict

**The implication survives.** The audit of §§4–6 found no gap. Neither test uses a global cube twist, a fifth lift or temperedness. Three wording repairs follow in §2 (R1–R3).

**Your improvement is sound.**
* At a compact inert place, after relabelling, either `b=a²−2` or `b²+(a²−2)b+(a²−2)²−3=0`.
* `26ye+21−14y+13y²−16e≥0` holds on both curves and on the positive noncompact branch, giving `liminf E_F H≥5/39`.

**Stronger, near-sharp version.** A rational certificate gives `liminf E_F H ≥ 66351/500000 = 0.132702`. A positive three-point law (numerical) shows that this moment method cannot exceed about `0.1327103`. Without the cube constraint, N's `1/9` is **exactly** sharp: an exact feasible law attains it.

**Strongest safe statement.** If `B₀=B₁=B₂`, let `C` be the determinant-one cubic descent of `B` to `GL₅/F` and `H` its degree-35 character. Then:
* `liminf_x E_{F,x}H ≥ 66351/500000`;
* `L_F^S(s,C,H)` cannot continue holomorphically along `[1,39/32]` in the sense of R2. If it is meromorphic there with no pole on `(1,39/32]`, it has a pole at 1.
* Over `L`, `L_L^S(s,Sym¹⁰π⊗ω_π^{-5})`, if meromorphic along the segment with no pole above 1, has pole order at least 3 at 1. Its known lower factors leave only this factor.

**First unresolved step.** The analytic input itself:
* either a continuation of the degree-35 Euler product along `[1,39/32]`, which needs `L(s,C×∧²C)` and hence some form of automorphy of `∧²C` on `GL₁₀`;
* or a proof that the prime mean of `H` dips below `0.1327` along a sequence.

Neither is known for Maass forms.

## 1. Sources checked against the originals

| Source | Statement | Use |
|---|---|---|
| [Arthur–Clozel III, Thm 4.2(d), book p. 202](https://www.claymath.org/library/cw/arthur/pdf/30.pdf#page=218) | A σ-stable cuspidal `Π` is the lift of a cuspidal π. All such π are conjugate by twisting by powers of the character of `E/F`, and `π≇π⊗η`. | descent of `B` (§5 of N) |
| [Arthur–Clozel III, Thm 3.1, p. 201](https://www.claymath.org/library/cw/arthur/pdf/30.pdf#page=217) | Cuspidal π, π′ with the same lift differ by a character of `F^×N(𝔸_E^×)\𝔸^×` | uniqueness of the descent orbit |
| [Shahidi 1997, Pacific J. Math. 181, Thm 1.1 and Prop. 3.2](https://www.math.purdue.edu/~fshahidi/articles/Shahidi%20%5B1997%2C%2012pp%5D---On%20non-vanishing%20of%20twisted%20symmetric%20and%20exterior%20square%20L-functions%20for%20GL%28n%29%2Cpdf.pdf#page=8) | `L^S(s,π,∧²⊗χ)≠0` on `Re s=1`. For odd `n` the proof uses holomorphy on `Re s=1` from **Jacquet–Shalika, *Exterior square L-functions*, Thm 9.6.2** (cited as [4] there). | mean of `e` over `F` |
| [Blomer–Brumley, Thm 1](https://arxiv.org/pdf/1003.0559#page=2) | `δ₂=7/64` over any number field | ratio bound `Nv^{7/32}` |

## 2. Audit of §§4–6

**§4 (the SO₅ character).**
* `W⊗∧²W = V₃₅ ⊕ ∧³W ⊕ W`, and `∧³W≅∧²W` for SO₅. So `H=ye−y−e` is a genuine character of dimension 35.
* On the Sym⁴ torus the replay checks exactly, as Laurent identities:
  - `y=q₂(X)`;
  - `e=X³−2X²+1`;
  - `H=Σ_{j=1}^5 q_j`;
  - `1+H=(X+1)X²(X−2)²`, which equals `|tr Sym⁵|²` with `t²=X+1`;
  - the remainder identity (4).
* The degree-four part of (4) has `D`-mean exactly 3 under (1).

**Formula (1)** is re-derived from the swap structure, exactly in ℚ(√5):
* `P(D^c)=3/5`;
* the majority masses are `3/10∓3√5/50`;
* the resulting `D`-moments are `(2,−1,1,0,6)/5`.

**§5 (descent).**
* `B^θ=B`, so Arthur–Clozel 4.2(d) gives cuspidal descents forming a single `ξ`-orbit.
* `ω_C∘N=ω_B=1`, so `ω_C∈{1,ξ,ξ²}`. Twisting multiplies it by `ξ^{5j}`, and 5 is invertible mod 3, so exactly one descent has trivial determinant.
* `C^∨` is a descent of `B^∨≅B` with trivial determinant, hence `C^∨≅C`.
* A self-dual semisimple element of determinant 1 in `GL₅` has an odd number of eigenvalues equal to 1 and an even number equal to −1, so it lies in `SO₅`. **Correct.**

**Inert shapes.**
* Split `v` gives `c=c_w`; inert `v` gives `c³=c_w`.
* If `B_w` is non-tempered, the moduli of `c` are `1, d^{±1/3}, d^{±2/3}`, all distinct.
* The spectrum is invariant under complex conjugation (unitary composed with self-dual). So each eigenvalue is real, the cube roots are positive, and `c={1,δ^{±1},δ^{±2}}` with `δ≤Nv^{7/32}`.
* Degenerate tempered cases lie in the compact torus. Powers keep their shape. **Correct.**

**Means of `(y,y²,e)` over `F`: `(0,1,0)`.**
* `y` and `y²`: the prime number theorem for cuspidal `C` and Rankin–Selberg for `C×C^∨`.
* `e`: holomorphy (Jacquet–Shalika 9.6.2, odd `n`) and nonvanishing (Shahidi) on `Re s=1`.
* For `Re s>1`, the Euler product converges absolutely by `\|e\|≪1+y²` on the shapes above, at every power.
* Wiener–Ikehara is applied to `e+M(1+y²)≥0`.
* Prime powers are removed using `d^{4k}q^{−k}≪(1+y²)q^{−9/8}` for `k≥2`. **Correct.**

*Repair R1.* N attributes the odd-degree holomorphy to Shahidi; Shahidi quotes it from Jacquet–Shalika [4, Thm 9.6.2].

**Removing inert places of `L`.**
* Degree-3 primes `w` satisfy `1+X⁴≪1+y(c_v³)²`.
* Their weighted sum is `Σ_v(log Nv)(1+y(c_v)²)Nv^{7/4−3}<∞`, using `δ^{12}≤δ⁴Nv^{7/4}`.
* They are removed only from degree ≤4 asymptotics. For `H`, which has degree 5, they are only **bounded below**, by `−35`, never discarded from an upper asymptotic. **Correct.**

**Inequality (5).**
* All three cases are verified exactly.
* The noncompact branch has `a,b≥2`, so `(a−2)(b−2)≥0` and the case `y≥1` applies.
* The inert means are `(0,1,0)` by subtraction, because the split and full limits both exist.
* `1/3·3−2/3·4/3=1/9`. **Correct.**
* **New:** the constant is **exactly sharp** for N's constraint set. The law with masses `9/16, 3/8, 1/16` at `(a,b)=(−2/3,−2/3), (2,−2), (−2,−2)` has inert moments `(1,0,1,0)` and `E H=−4/3` exactly (replayed).

**§6 (positive logs and Landau on `[1,39/32]`).** I re-proved this independently.
* Coefficients satisfy `H≥−35` at every power. Their size is `\|H\|≪Nv^{7k/32}(1+y²)` at the `k`-th power, so the logarithm of the Euler product converges absolutely for `Re s>39/32`.
* Let `D(s)` be the nonnegative series `log(L·ζ^{35})`, and suppose its abscissa `σ₀` lies in `(1,39/32]`.
* Meromorphy of `L` on Ω, with no pole on `(1,39/32]`, gives `exp D=Lζ^{35}` on `Ω∩{Re s>σ₀}`. This set is connected (R2).
* `D(σ)≥0`, so `Lζ^{35}(σ₀)=lim exp D≥1`, which is finite because there is no pole and nonzero.
* A local logarithm then continues `D` past `σ₀`, contradicting Landau's theorem for generalized Dirichlet series. Hence `σ₀≤1`.
* A zero on `(1,39/32]` is excluded *a posteriori*. A zero at 1 contradicts the lower bound below.
* For real `σ↓1` I redid the partial summation. The boundary term only needs the lower bound `S(x)≥(c−ε)x−C`, and the series converges absolutely for `σ>1` by the Landau step.
* Prime powers contribute `≥−35Σ_{k≥2}Nv^{−k}/k`, and nothing positive is discarded.
* Hence `liminf log L(σ)/log(1/(σ−1))≥c`. If `L` is meromorphic at 1 with pole order `p`, then `p≥c>0`, so `p≥1`.
* For the `L`-test, `c=3`:
  - `E_L H≥3` comes from (4) and (1) on degree-one primes, with degree-3 primes bounded below;
  - `L(q₃)=L(A×B)/(L(A)L(B))` and `L(q₄)=L(B×B)/(ζL(A)L(B)L(q₃))` are regular and nonzero along `[1,∞)`, by Jacquet–Shalika, Shahidi and the cancelling simple poles;
  - so the order lives in `Sym¹⁰⊗ω^{−5}`, and order ≥3 follows.
* No step uses a global cube twist, a fifth lift, or temperedness: only the 7/64 bound.

*Repair R2 (continuation domain).* State the hypothesis as follows: `L` extends meromorphically to an open `Ω⊇[1,39/32]` such that `Ω∩{Re s>σ}` is connected and meets `{Re s>39/32}` for every `σ∈[1,39/32]`. A thin strip `{\|Im s\|<ε, Re s>1−ε}` is an example. This is what "the component along the ray" must mean.

*Repair R3.* "Zeros are allowed" should read: zeros are not assumed absent. On `(1,39/32]` they are impossible a posteriori, and at 1 they are contradicted.

## 3. The cube constraint at inert places

Let `c={1,z₁^{±1},z₂^{±1}}` be compact, with `a=z₁+z₁^{−1}` and `b=z₂+z₂^{−1}`. Then `c³` has the Sym⁴ spectrum `{1,w^{±1},w^{±2}}`.

**The dichotomy.**
* The multiset `{z₁^{±3},z₂^{±3}}` must split into the reciprocal pairs `{w^{±1}}` and `{w^{±2}}`.
* So, after swapping `z₁,z₂` and inverting, `z₁³=w` and `z₂³=w²=z₁⁶`, that is `z₂=ζz₁²` with `ζ³=1`.
* `ζ=1` gives `b=a²−2`.
* `ζ=ω` or `ω̄` gives `b+b′=−(a²−2)` and `bb′=(a²−2)²−3`. This is checked exactly as a Laurent identity over ℚ(ω).

**Degeneracies.**
* Coincidences among `w^{±1},w^{±2}` occur for `w` of order 1–5. The pair decomposition can then be non-unique.
* An exhaustive exact sweep over all pairs of `N`-th roots of unity, `N≤120`, confirms that every solution lies on one of the curves, up to swap. Non-torsion `w` has no coincidences.
* The discriminant `12−3(a²−2)²` vanishes at `a∈{0,±2}`, where the two branches of the second curve meet. This is covered because the test uses the sum and product of the two roots.
* `y` and `e` are symmetric in `(a,b)`, so swapping is harmless.

**Your inequality.**
* `26ye+21−14y+13y²−16e≥0` is proved exactly by Sturm sequences:
  - on the first curve for `a∈[−2,∞)`, which includes the positive branch `a≥2`;
  - on the second curve, via the sum and product of `P` at the two roots, on `a∈[−2,2]`.
* It is strictly positive, so it is not tight. It gives `E_inert H≥−17/13` and `liminf E_F H≥5/39`. **Verified.**

**Improvement.** The optimal `Λ=λ₀+λ₁y+λ₂y²+λ₃e≤H` on the constraint set is found by Newton's method on the 9×9 optimality system. The residual is 2·10⁻¹⁰, and the slack is nonnegative on a grid of 2·10⁵ points.
* **Numerical optimum:** `λ≈(−0.810937,−0.466718,−0.489997,−0.383826)`, with value `−1.3009345`.
* **Extremal law:**
  - mass `0.55241` at `(a,b)≈(−0.77060,−0.52858)` (second curve);
  - mass `0.37293` at `(−2,2)` (first curve);
  - mass `0.07466` at `(−1.84124,−1.94030)` (second curve).
* **Exact rational certificate** (Sturm-verified): `λ=(−0.81095,−0.466718,−0.489997,−0.383826)`. It gives `E_inert H≥−1.300947` and
  `liminf E_F H ≥ 1+2/3(λ₀+λ₂) = 66351/500000 = 0.132702`.
* This is within 10⁻⁵ of the method's ceiling of about `0.13271`.
* For the full torus, N's setting, the analogous optimum is exactly `−4/3` (§2).

**Using the improvement.** The improved threshold strengthens only the prime-mean test: coincidence is impossible if `liminf E_{F,x}H<0.132702`. The `L`-function conclusion is unchanged, since a pole order of at least 1 already follows from any positive constant.

## 4. Spot-checks of §3 and §7

**§3.**
* The mean of `p_{1/3}` on `D` is `2/3`. The two polynomial inequalities on `t>3` and `p_a≤0` on `[−1,3]` are proved by Sturm sequences.
* A rigorous rational version of (3) gives `0.64753 < bound < 0.647537`.
* The three extremal nodes `−a,3,z` reproduce the moments `(1,0,1,6)` **exactly** in `ℚ[z]/(z⁴−12z³−6z²+2z−9)`. **Correct.**

**§7 model.**
* The inert law has `(y,e,y²,H)` means `(0,0,1,0)`, exactly in ℚ(√5).
* The `D`-part, in ℚ(√10), reproduces (1) and gives split `H` mean 3.
* The inert law lies on the first curve, as a Sym⁴-shaped `c`, so it **satisfies** the cube constraint. It is therefore not refuted by the improvement.

**Sharpness, for moments only.** These laws are moment models. The independent placement with uniform rotation and the strong law produce the listed prime means. They model no functional equations and no automorphic representations.

So "sharp" in N §3, in N §7, and in §§2–3 above means **sharp for the moment method with these constraints**. Splicing the §7 split law with the extremal inert law of §3 gives prime means with `E_F H≈0.1327`, consistent with every constraint used. No claim is made that any automorphic system realizes these laws.
