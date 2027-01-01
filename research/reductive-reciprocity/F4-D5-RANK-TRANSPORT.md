# The one-class D₅ rank transport (T1): what the printed machinery gives

**Conditional note, for review.** This note works at 3d8c43a and starts from [F4-NONPARALLEL-REFEREE.md §5](F4-NONPARALLEL-REFEREE.md). It also uses the shifted regular end of [F4-HILBERT-SHIFT.md, Corollary C](https://github.com/jawest/langlands-atg/blob/cc413d08e7147fadd8c4938c903571c7efa8196b/research/reductive-reciprocity/F4-HILBERT-SHIFT.md), together with [F4-LEVEL-ONE-SHIFT.md](F4-LEVEL-ONE-SHIFT.md) and [F4-NONPARALLEL-SHIFT.md](F4-NONPARALLEL-SHIFT.md). The Hilbert shift is taken as given, and neither modular forms nor the $E_6$ comparison (T2) are rechecked. All statements about patches are relative to [openai/math a2bbc6f, XXVI.A][repo], treated as conditional. Here "proved" means proved from the printed statements of that paper taken as given.

**T1.** Take the fold's rank-five residual Spin factorization $\bar\rho_{\rm fold}$ and a full $D_5$ tuple $V_{\rm fold}$ above it. Let $\varphi$ be a regular one-position $3+7$ classical end whose residual vector class is the same class $t$. One must show
$$
|c(V_{\rm fold})|=|c(\varphi)|=1 .
$$
The absolute value suffices, because (T2) reads only $|c(t)|$.

## Verdict

1. **T1 is not proved, and it does not follow from Hypotheses 65.1 or 123.12 as printed.** In their formal content, $c(t)$ is a free integer unless item (3), the block signs, is used (§4).
2. **T1 splits exactly into two parts** (§§1–3):
   * **(T1a) Ordinary transport.** This is the equality of signed ranks between $V_{\rm fold}$ and a full vertex $V_\varphi$ over the residual map of $\varphi$. It follows from the class-$t$ all-ordinary patch input that Hypothesis 123.12 already requires at $V_{\rm fold}$, on an enlarged probe list, together with printed geometry:
     * residual determinants for all minuscule tests are equal, by Lemma H below, so the two points lie on **the same patch**;
     * residual maps are joined by Lemma 123.11;
     * the chain is geometrically irreducible, with full-image smooth junctions, by Theorem 68.4, Corollary 68.5 and Propositions 69.1–69.2;
     * the rank is transported by Theorem 96.3 via Theorem 73.7(2).
   * **(T1b) End calibration.** This is $|c(V_\varphi)|=1$. It is Theorem 116.3 with Theorems 102.3 and 103.2 at a class-$t$ end, under Hypotheses 96.2 (unrestricted part), 98.1, 102.2 and 116.2 on the class-$t$ **unrestricted** patch. The printed diagram has no class-$t$ end, so these are not assumed there.
3. **First exact missing implication.** The printed class-$t$ inputs do not imply *the classical specialization of [Hypothesis 116.2(1)][H1162] at a one-position end of class $t$*. That specialization says the zero-shear homology of the class-$t$ unrestricted patch at $\varphi$ is the classical system of [Proposition 123.10][P12310]. The remaining items 116.2(2),(3) are reduced to finite readings by the printed remarks after Theorem 117.2.
4. **Materially weaker sufficient criterion** (§8). T1 follows from the printed class-$t$ ordinary patch input and $|$end calibration$|$ at **any one** one-position classical end of class $t$. The choice of shift weight, of $\sigma$, of passive profile and of totally real field in the preparation is free. All class-$t$ ends then receive the same rank.
5. **A genuine arithmetic subcase where T1 is unnecessary** (§7). Suppose the Hecke field has a dyadic prime of residue degree one, or more generally some dyadic comparison with solvable projective residual image. At that comparison the class is $o$, and the printed Hypothesis 65.1(1) already calibrates it. **Example over $\mathbf Q$:**
   * the 4-dimensional newform orbit of $S_2(\Gamma_0(97))$, $\alpha^4-5\alpha^2-\alpha+4=0$, has dyadic primes $\lambda_1,\lambda_3$ of residue degrees 1 and 3;
   * at $\lambda_3$ the residual image is certified nonsolvable: it contains $\mathrm{SL}_2(\mathbf F_8)$;
   * at $\lambda_1$ the residual representation is Eisenstein, with semisimplification $1\oplus1$.

   **The hard core is genuine.** At level 67, 2 is inert in both quadratic Hecke fields and the image is nonsolvable, so every comparison needs T1.
6. **Counterexample tests** (§6).
   * Without a trivial constituent, equal vector classes need not give equal half-spin classes. This already happens for elements of order 3, so such points lie in different patches. Class $t$ is protected by its trivial constituents.
   * At level 97 and $\lambda_1$, the cusp form and the Eisenstein series share residual system and patch. But their components meet only at a reducible point, and the cuspidal rank is 1 on one side and 0 on the other. Transport through a non-full junction would therefore miss a support component. The printed chain avoids this because its junctions are full.
7. **Next decisive test** (§9). Decide whether Hypothesis 116.2(1) at a one-position end follows from [Hypothesis 73.6][H736] at zero shear together with Proposition 123.10, as a textual implication. Either outcome is decisive, and the level-97 comparison switch gives the control case.

---

## 0. Objects

* $H=\mathrm{Spin}_{10}$, with $g=45$, $r=5$, $u=20$.
* The **fold's factorization** is the reduction of $gr$. It lands in the derived $\mathrm{Spin}_{10}$ of an end-node Levi of $E_6$, with vector class
  $$
  t=[\overline{A_3}^{(3)}]+[\overline{A_7}]
  $$
  ([Prop 123.5][P1235], [§65][CLS]).
* **Class $t$ in characteristic 2.** The simple $\mathrm{SL}_2$-modules $L(a)$ factor by Steinberg's tensor product theorem, and (check [A])
  $$
  t=L(16)+L(6)+L(4)+2L(0)\quad\text{composed with }\bar a,
  $$
  of dimensions $2+4+2+1+1$. The weights are $\pm16,\pm6,\pm4,\pm2,0,0$, exactly the fold's weights. Every factor is self-dual, and $t$ has a trivial constituent.
* **The end.** $\varphi=(\mathrm{Sym}^2\rho_b\otimes\det^{-1})\oplus(\mathrm{Sym}^6\rho_f\otimes\det^{-3})$, from the reviewed Hilbert shift. It has $J=$ image of $\mathrm{SL}_2\times\mathrm{SL}_2$, $Z_H(J)=Z(H)$, regular $D_5$ labels, and minuscule determination. These are the [§116 one-position conditions][S116], verified in F4-HILBERT-SHIFT §3.
* **Printed classes.** In the nonsolvable case $t\notin\{o,x,y,q,w\}$. The three nontrivial factors of $t$ are then nontrivial, so $t$ has exactly **two** trivial constituents. The printed rank-five classes have $10$, $8$, $4$, $4$ and $6$ respectively.

## 1. Four kinds of sameness

| Level | Fold vertex vs shifted end | Status | Source |
|---|---|---|---|
| vector composition class | both $t$ | proved | Prop 123.5; Hilbert shift |
| half-spin classes, hence residual determinants and the patch | equal | **proved (Lemma H)** | check [B] |
| residual maps | generally **not** equal; the direct-sum frame is not even nonsingular mod 2 | joined by frame changes | [Lemma 123.11][L12311]; check [C] |
| connected solution chain | full vertices; junctions at full-image, smooth points | printed geometry | [Thm 68.4][T684], [Cor 68.5][C685], [Props 69.1–69.2][P692] |
| single branch at the end | one-position | printed | [Lemma 116.1][L1161] |
| measured rank, full to full | equal | instance of the printed class-$t$ input (§3) | [Thm 96.3][T963] via [Thm 73.7(2)][T737] |
| measured rank at the end | $=1$? | **missing** (§4) | [Thm 116.3][T1163] under [Hyp 116.2][H1162] |

**Lemma H (half-spins).** Let $\Delta\to\mathrm{Spin}_{10}(\kappa)$, with $\kappa=\overline{\mathbf F}_2$, have a vector class containing a trivial constituent. Then its half-spin Brauer characters are determined by the vector class. Two maps in $V_5(\Delta)$ with equal vector classes therefore have equal residual determinants in every minuscule test.

*Proof.* Brauer characters are read on odd-order, hence semisimple, elements. Such an element has eigenvalue 1 on the vector, and the reflection in a fixed nonsingular vector commutes with it. So its $\mathrm{SO}_{10}$-class equals its $\mathrm O_{10}$-class, which is fixed by the vector eigenvalues. The element lifts uniquely to an odd-order element of $\mathrm{Spin}_{10}$. In torus coordinates, a coordinate $x_i=0$ makes the $W(D_5)$-orbit equal to the $W(B_5)$-orbit, so the half-spin multisets are determined. Check [B] verifies this for all elements of order $m\in\{3,5,7\}$. $\square$

So the fold vertex and the shifted end lie in **one patch**. Theorem 73.7 selects its patch by "fix[ing] residual determinants through the common marked quotient" ([l. 55203][T737]).

## 2. The smallest common prepared diagram for T1

* **Inputs.** The fold $gr$ enters only through $\bar\rho_{\rm fold}$. The end $\varphi$ is prepared by [Lemma 123.9][L1239]: it lifts to $\mathrm{Spin}_{10}$, and $\beta\equiv1$ to high precision after an abelian step, so the twist does not change residual determinants.
* **Letters.** Free generators of $B$ onto the joint residual image $\Delta$ of $(\bar\rho_{\rm fold},\bar\rho_\varphi)$, together with deep letters that reduce to 1. The deep letters make every vertex full ([Prop 123.14][P12314], l. 90313–90325).
* **Vertices.**
  * $V_{\rm fold}$ above $\bar\rho_{\rm fold}$, all-ordinary, $S=\varnothing$.
  * $V_\varphi$ above $\bar\rho_\varphi$, all-ordinary, $S=\varnothing$.
  * For each step of Lemma 123.11, a full tuple $T_i$ in $P_{\lambda_i}(\mathcal O)$ with its deep letters, its conjugate $T_i'=\lambda_i(\varpi)T_i\lambda_i(\varpi)^{-1}$, which is integral and reduces to the limit (check [D]), and a full vertex over each intermediate residual map.
  * The proof of Lemma 123.11 splits off one composition factor per step, so each side needs at most five specializations.
* **Edges.**
  * Literal-equality sticks, which are paths over a fixed residual tuple.
  * Conjugation edges $T_i\sim T_i'$, at the same characteristic-zero point.
  * One end stick from $\varphi$, unrestricted at $P$, to $V_\varphi$.
* **Places and preparation.**
  * $P$: dyadic places, with residual images trivial at $P$ and at $S$ through $p^{m_0}$ ([Prop 66.1][P661], recording all listed tuples, l. 52400–52408).
  * $S_\varphi$: places where $b$ or $f$ has nonzero monodromy after the tower. Since the level of $b$ divides that of $f$, $S_\varphi$ is contained in the ramification of $f$.
  * Groups: $D_5$ only. So $f_v>45^2=2025$ for T1 alone, against $78^2$ once (T2) is added. One needs $\mu_8$.

## 3. Theorem (T1a): transport between residual maps of class $t$

**Theorem.** Assume the class-$t$ all-ordinary patch input that Hypothesis 123.12(1) imposes at $V_{\rm fold}$, namely [Hypothesis 73.6][H736] on the tests in use, for a probe list containing the diagram of §2. Then $c(V_{\rm fold})=c(V_\varphi)$.

*Proof.*
1. **Same patch.** By Lemma H, both points lie on the same patch.
2. **Coherence.** Theorem 73.7(2) converts Hypothesis 73.6 into the coherence of [Hypothesis 96.2][H962] on the all-ordinary patch.
3. **Literal-equality sticks.** Over a fixed residual tuple, the solution space on the balls is a product over the inputs ([Thm 68.4][T684]), and it is geometrically irreducible over the disk section ([Cor 68.5][C685]). So [Proposition 69.2][P692] gives paths "in the ordinary problem" between checkpoints.
4. **Conjugation edges.** These identify the characteristic-zero germs "even when the conjugator is nonintegral" (Prop 69.2, proof). Each $T_i\sim T_i'$ is therefore one measured point, and it is full-image. It is a smooth checkpoint by [Prop 69.1][P691], and by [Prop 72.3][P723] the module is supported on its germ scheme-theoretically. So only one component passes through it, as the remark after [Prop 96.1][P961] requires (l. 69648–69660).
5. **Dimension.** All vertices are all-ordinary checkpoints with $S=\varnothing$, of dimension $s+rd/2$ ([Prop 69.1][P691]).
6. **Transport.** [Theorem 96.3][T963] transports the signed rank along each stick and across each junction. It is invariant under compatible enlargement of the probe list. $\square$

This is an **instance** of printed inputs. The patch, the tests and the points are of the kind already used at $V_{\rm fold}$; only the probe list grows. Nothing in it calibrates $c(t)$.

## 4. Theorem (T1b) and the first missing implication

The end edge of [Theorem 117.2][T1172] (proof, l. 79843–79862) consists of three steps:
1. [Theorem 116.3][T1163] computes the unrestricted rank at a full point near $\varphi$. This uses Hypotheses 96.2, [98.1][H981] and [116.2][H1162], and $f_v>g^2$.
2. [Theorem 102.3][T1023] switches to ordinary tests at a generic Borel point, under [Hypothesis 102.2][H1022]. Its non-resonance conditions hold at irrational Sen weights.
3. The link within the profile and [Theorem 103.2][T1032] cancel the Springer factor.

**Non-implication.** Use only the formal content of Hypothesis 65.1 items (1) and (2) ([l. 52107–52135][H651]).
* Item (1) asks for equality of ranks only between equal vector classes in the listed diagram. There, class $t$ occurs once, at the fold factorization, together with its block sums in $D_{10}$ and $D_{15}$. Item (1) fixes values only at $o,2o,x,y,q$.
* Item (2) equates $|c(t)|$ with the $E_6$ rank.

So the assignment $c(t)=m$, with $E_6$ rank $m$, satisfies (1) and (2) for **every** integer $m\ge0$. Only [Lemma 65.3][L653], through the block-sign identity of item (3), forces $m=1$. Hence T1 is new content, and T1a alone gives no value.

**The first missing step.** Theorem 116.3's proof starts from "the zero-shear computation … bottom dimension $m'$" (l. 79635–79642). That is the classical specialization of Hypothesis 116.2(1). The printed remarks after Theorem 117.2 (l. 79865–79926) derive 116.2(2) and 116.2(3) from finite translated-inertia readings and derived specializations. They explicitly keep separate "the classical specialization in (1)". At a class-$t$ end no printed statement supplies it. This is the first exact missing implication.

## 5. Can the two points share a patch with identical measured support?

**Yes, as far as the geometry goes.**
* **Slots and auxiliary primes.** One common list serves the whole diagram (Thm 117.2 proof: "choose free tuples … then the realization precision and the field sequence").
* **Frames.** Frames do not enter the patch, which only fixes residual determinants. They enter only through which tuples are vertices, and Lemma 123.11 handles that.
* **Level and passive profile.** $V_{\rm fold}$ and $V_\varphi$ use $S=\varnothing$. The end carries its own profile, which Theorem 103.2 cancels with its Springer factor. $S_\varphi$ lies over the level of $f$. It is empty after the tower if neither $f$ nor $b$ is of Steinberg type anywhere. The Hilbert shift does not control the type of $b$, so in general the profile is needed.
* **End twists.** $\beta\equiv1$ residually (Lemma 123.9), so the patch is the same. The twist enters only the unrestricted comparison at $\varphi$, and it cancels on the ordinary torus (Thm 117.2 proof).

**Identical measured support.** The two vertices lie on one component of the measured solution space, of the same dimension. The end lies on the unique branch of Lemma 116.1. What the geometry does **not** give is the arithmetic identity at the end (§4).

## 6. Counterexample tests

* **Vector class alone is not enough.** For order-3 torus elements $x=(1,1,1,1,1)$ and $x'=(1,1,1,1,2)$, the vector multisets agree and the half-spins are exchanged (check [B]). Maps whose images contain such elements lie in different half-spin patches, and no frame change can join them. Lemma 123.11 is stated for $V_5(\Delta)$, which requires a trivial constituent. So class $t$ is safe.
* **Frame changes through a non-full junction miss a component.** Take the level-97 orbit at $\lambda_1$ (check [E]).
  * The traces satisfy $a_n(f)\equiv\sigma_1(n)$ for $n\le17$, which exceeds the Sturm bound $(97+1)/6$. The Eisenstein constant term $(97-1)/24=4$ is even. So $f\equiv E_2^{(97)}\pmod{\lambda_1}$.
  * The Eisenstein representation $1\oplus\chi_{\rm cyc}$ and the cuspidal $\rho_{f,\lambda_1}$ have the same residual semisimplification $1\oplus1$.
  * Residual frame changes join their lattices: a non-split extension specializes to the split one.
  * Yet the cuspidal module has rank 1 on the component of $f$ and rank 0 at the Eisenstein point, and the two components meet only at a reducible point.

  So **equal residual determinants and frame changes alone do not transport measured rank**. Transport needs full-image junctions, as in the remark after Prop 96.1 ("a chain joined only at arbitrary singular points need not have this property") and in [Prop 69.2's closing remark][P692] ("the geometric constructions alone assign no arithmetic rank to a component"). The class-$t$ chain of §2 meets this requirement because of its deep letters. The shifted end is elliptic, with $Z_H(J)=Z(H)$, so no reducible Levi-type component passes through it.

## 7. Arithmetic subcase: switching the dyadic comparison

**Proposition.** Let $r$ be the principal witness of a non-CM eigenform $f$ over a totally real $F$, and let $\lambda\mid2$ be a prime of its Hecke field with residue field $\mathbf F_2$. Then at the comparison through $\lambda$ the residual image lies in $\mathrm{GL}_2(\mathbf F_2)\simeq S_3$, which is solvable. After a solvable tower $t=o=x=y=q=w$. Hypothesis 65.1 for $r$ at this comparison is then its item (1) at the printed class-$o$ end $\mathbf1\oplus B_9$ together with item (2). In particular neither T1 nor any $D_{10}$/$D_{15}$ comparison is needed. If $\bar\rho_\lambda^{\rm ss}$ is already trivial (Eisenstein), no tower is needed.

*Proof.* [Hypothesis 65.1][H651] uses "a common dyadic coefficient comparison" of one's choice. Then apply Theorem 3(a) of [F4-FIELD-EXCEPTIONS.md](https://github.com/jawest/langlands-atg/blob/cc413d08e7147fadd8c4938c903571c7efa8196b/research/reductive-reciprocity/F4-FIELD-EXCEPTIONS.md) to the class list of §65. $\square$

**Example** (check [E], exact modular symbols).

| Level | Orbit ($\alpha=a_3$) | $2$ in $\mathbf Q(\alpha)$ | Residual type |
|---|---|---|---|
| 97 | $\alpha^4-5\alpha^2-\alpha+4$ | $\lambda_1\lambda_3$, $f=1,3$ | $\lambda_1$: Eisenstein. $\lambda_3$: irreducible ($a_3\ne a_{197}$, $197\equiv3$ mod 97) and non-dihedral for all seven quadratic fields unramified outside $2\cdot97$, so contains $\mathrm{SL}_2(\mathbf F_8)$ |
| 97 | $\alpha^3+4\alpha^2+3\alpha-1$ | inert, $f=3$ | nonsolvable: **hard core** |
| 67 | $\alpha^2-\alpha-1$, $\alpha^2+3\alpha+1$ | inert, $f=2$ | nonsolvable, contains $\mathrm{SL}_2(\mathbf F_4)\simeq A_5$: **hard core** |

The nonsolvability certificate uses Dickson's list for finite subgroups of $\mathrm{SL}_2(\overline{\mathbf F}_2)$. A reducible image would make $a_\ell$ depend only on $\ell$ mod $N$. A dihedral image would make $a_\ell=0$ at primes inert in its quadratic field. The computation of the orbit is validated by:
* known Hecke polynomials at levels 11, 23, 37 and 41;
* $T_2T_3=T_6$ and $T_4=T_2^2-2$;
* the Ramanujan bounds.

**Totally real fields.** The proposition is field-independent. Base change of the level-97 orbit to any solvable Galois totally real $F$ keeps $\lambda_1$ solvable, and keeps $\lambda_3$ nonsolvable because $\mathrm{SL}_2(\mathbf F_8)$ is perfect. Base change of the level-67 forms gives hard-core Hilbert witnesses.

## 8. A materially weaker sufficient criterion

**Theorem.** Assume the class-$t$ ordinary patch input of §3. Suppose that for **one** one-position classical end $\psi$ of class $t$ in the prepared diagram, the rank at its full vertex has absolute value equal to its classical multiplicity one. Here $\psi$ may come from any shift weight, any $\sigma$ with $\nu(\sigma)=3$, either the 3-block or the 7-block shifted, and any passive profile. Then T1 holds, and the E₆ step (T2) gives pinned multiplicity one at the top field.

*Proof.* By §3, every class-$t$ full vertex in the diagram has the same signed rank as $V_{\rm fold}$. The end stick of $\psi$ identifies that rank with $\pm1$. Only $|c|$ enters (T2). $\square$

Compared with Hypothesis 65.1 as printed, this replaces the following by a **single** end calibration in the printed schema:
* the end calibrations at $o,2o,x,y,q$;
* the $D_{10}$ and $D_{15}$ block sums;
* the three-block character comparison (3).

Sign bookkeeping at the end is not needed. One is free to choose the end with the simplest local data, for instance with no passive places.

## 9. Next decisive test

Decide, as a textual implication, whether [Hypothesis 116.2(1)][H1162] at a one-position end follows from [Hypothesis 73.6][H736] at the zero-shear stage together with [Proposition 123.10][P12310]. In words: is the zero-shear patch complex at the end literally the ordinary Betti homology computed there?

* **If it does,** T1b reduces to the finite readings of 116.2(2),(3), which the printed remarks already reduce (l. 79865–79926). T1 then follows from printed-type finite inputs.
* **If it does not,** the missing classical specialization is a genuinely new arithmetic input at every new end.

The level-97 switch is the control. There the class-$o$ calibration is printed, so the same question can first be asked at a printed end.

## 10. Reproducible check

Run `python3 -I check_f4_d5_rank_transport.py` in this directory. It uses the standard library only, takes about 7 s, and performs 1,128 checks:

* [A] class $t$ by Steinberg's tensor product, matching the fold's weights;
* [B] Lemma H for orders 3, 5, 7, and the half-spin counterexample;
* [C] the singular direct-sum frame modulo 2 (Gram determinant 4);
* [D] a specialization edge with a deep letter;
* [E] weight-2 modular symbols for prime level, validated at levels 11–41, and the certificates at levels 97 and 67, including the Sturm congruence $f\equiv E\pmod{\lambda_1}$;
* [F] the local-degree thresholds.

[repo]: https://github.com/openai/math/tree/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026
[H651]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L52107-L52135
[CLS]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L52012-L52062
[L653]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L52206-L52250
[P661]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L52398-L52442
[T684]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L52986-L53004
[C685]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L53161-L53200
[P691]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L53818-L53838
[P692]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L53920-L54015
[P723]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L54434-L54478
[H736]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L55161-L55192
[T737]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L55200-L55243
[P961]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L69593-L69660
[H962]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L69662-L69678
[T963]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L69680-L69715
[H981]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L69851-L69878
[H1022]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L72094-L72108
[T1023]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L72110-L72122
[T1032]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L72308-L72322
[S116]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L79472-L79502
[L1161]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L79503-L79580
[H1162]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L79582-L79616
[T1163]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L79618-L79734
[T1172]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L79783-L79926
[P1235]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L89594-L89683
[L1239]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L89905-L90021
[P12310]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L90023-L90168
[L12311]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L90175-L90214
[P12314]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L90296-L90331
