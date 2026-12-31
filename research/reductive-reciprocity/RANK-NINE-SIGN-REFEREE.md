# Referee report: the rank-nine sign example and the shear-or-sign classification

**Targets.** At `2f5009006fca9e24490d61783d17519ffc813886`:
* [RANK-NINE-SIGN-AT-THIRTEEN.md](https://github.com/jawest/langlands-atg/blob/2f5009006fca9e24490d61783d17519ffc813886/research/reductive-reciprocity/RANK-NINE-SIGN-AT-THIRTEEN.md) (cited as **E**);
* [INTERMEDIATE-ORBIT-SHEAR-OR-SIGN.md](https://github.com/jawest/langlands-atg/blob/2f5009006fca9e24490d61783d17519ffc813886/research/reductive-reciprocity/INTERMEDIATE-ORBIT-SHEAR-OR-SIGN.md) (cited as **C**).

Both are compared with Astra's [test (7) at `4c855bd`](https://github.com/jawest/langlands-atg/blob/4c855bd27a7635156515399b830062d262ac37d0/research/reductive-reciprocity/BIQUADRATIC-NORM-PACKETS.md#5-intermediate-orbits-and-a-finite-criterion-in-rank-four) (cited as **A**).

**Method.** I attacked the example first, without using **C**, then audited **C** separately. All arithmetic is replayed by [checks/check_rank_nine_sign_referee.py](checks/check_rank_nine_sign_referee.py) (standard library, `python3 -I`, about 6 s, 51 checks). There is no Lean build.

## 0. Verdicts

| Item | Verdict |
|---|---|
| **Example E** (multiplicity two for $3-\alpha$, one for $-3-\alpha$) | **Pass.** Every arithmetic claim is reproduced. The second sector fails for $-3-\alpha$ **only at 13**, among all 179 type-$U$ primes below 6000, and passes everywhere for $3-\alpha$. The failure at 13 is checked on full local parameters, not just labels. The counts are actual cuspidal multiplicities, for the all-plus member and every surviving member (§2.6). |
| **Classification C** (shear or sign) | **Pass.** The component trace argument, the one-dimensional summands of End and the two alternatives are all correct as stated. I found no counterexample under the stated hypotheses. The hypotheses (strong irreducibility, no finite self-twists) cannot be dropped (§3.5). |
| **Necessary repairs** | **None.** The recommended clarifications are listed in §4. |

## 1. Setup and the convention issue

**A**'s test (7) at a place $v$ with $D_v=U$ compares, for sector $b$,
$$
\textstyle\bigoplus_i P_i\otimes\eta^{-ib}\quad\text{with}\quad\bigl(\bigoplus_iP_i\bigr)\otimes\eta^{j},\qquad j\in\mathbf F_3 .
$$
In **E**, $P_i=P\otimes\delta_i\eta^{di}$ with $P=\Pi_v\otimes\nu_{w_0}$. The direction of $\theta$ (pullback by $\theta$ or by $\theta^{-1}$) fixes whether the sector killed at good places is $b=d$ or $b=2d$. Reversing $\theta$ replaces $d$ by $-d$ and reverses the place order. The script runs **all four combinations**, and the multiplicities do not depend on the choice. Below I use **E**'s convention: $b=d$ dies at good places and $b=2d$ is the candidate.

## 2. The concrete example, independently of C

### 2.1 Fields and decomposition groups

* **The cubic $M$ of conductor 181** is $X^3+X^2-60X-67$, since $4\cdot181=7^2+27\cdot5^2$. Its discriminant is $181^2\cdot5^2$, so the script uses the residue test $p^{60}\equiv1$ for splitting rather than root counting at 5.
* **Cyclic decomposition groups.** $181\equiv-1\bmod7$ and $7^{60}\equiv1\bmod181$, so all $D_v$ are cyclic and $|D|=3$.
* **Places of type $U$.** The prime 2 is inert in $L$ and $K$ is totally real, so neither is of type $U$. The type-$U$ primes are those split in $L$ and inert in $M$, together with **181**. At 181, inertia is $U$ and 181 splits in $L$, so $\eta$ is ramified there. **E** covers this case ("even for ramified $\eta$") but does not name 181.
* **The generator 7.** The claim that 7 generates the knot is reproduced: $N(2-\alpha)=7$, and $(2-\alpha)^{60}\equiv1,48,132\bmod181$ at $\alpha\equiv37,100,43$. This claim is **not load-bearing** in **E**. Nonvanishing of $d$ needs only some knot class with $l\ne1$.

### 2.2 Cubic character extension and central determinant

All three bullets of **E** §1 are correct.

* **Rational cubes are global norms.** The intermediate-norm trick for $a\in\mathbf Q^\times$ works as follows:
  1. at nonsplit places the cyclic $D_v$ meets $U$ trivially, so the vertical extension splits;
  2. on a split triple the vertical symbols of a rational $a$ coincide, because $A$ is abelian;
  3. the principal $z$ with symbols $(0,y,2y)$ exists by the Artin kernel for $K/L$;
  4. the cyclic Hasse theorem then applies.

  This is needed: it makes $F^{\times3}\subset NK^\times$, so the knot character factors through valuations mod 3. The only gap is in step 3, where one may need $(0,2y,y)$ instead, depending on the symbol convention for $z/\theta z$.
* **The extension $\lambda$.** It is well defined because $-1$ is a cube, and it is unramified everywhere.
* **Its descent $\nu$.**
  * $\nu^3$ factors through $C_L/NC_K\simeq U$, so $\nu^9=1$.
  * $\nu(a)^3=\nu(N_{K/L}a)=\lambda(a^9)=1$ for $a\in J_F$.
  * $\nu^\theta/\nu$ kills $NC_K$, so it is a power of $\eta$.
  * $d=0$ would make $\nu$ a norm from $F$, and then $\lambda/\gamma$ would kill $NJ_K$, contradicting $l\ne1$.
* **Central determinant.** $\det\sigma=\nu^3\delta$, since $\Pi$ has trivial determinant and $\delta^3=\delta$. The cyclic-cubic permutation sign is trivial and $\delta|_{J_F}=1$, so $\omega_\pi=1$. For a candidate, $\omega_{\pi_l}=\nu_l^{-3}|_{J_F}=1=\lambda_l^{-9}$, as **A**'s (1) requires. The determinant of the discrepancy in (7) is trivial because $3\mid 9/3$.

### 2.3 Strong irreducibility of the adjoint seed

* **The seed.** $\Pi=\mathrm{Ad}(\Delta)$ is unramified everywhere and has trivial determinant. It is cuspidal because Δ has no quadratic self-twist: such a twist would need a quadratic field unramified at every finite prime.
* **Nonzero trace.** The trace $\tau(q)^2/q^{11}-1$ is nonzero for every $q$ (checked for $q<1200$; $\tau(13)=-577738$).
* **Strong irreducibility.** For Δ the $\ell$-adic image contains an open subgroup of $\mathrm{SL}_2(\mathbf Z_\ell)$. This is Serre–Swinnerton-Dyer explicitly, or the open-image theorem cited in **E**. Hence $\mathrm{Ad}^0$ is irreducible on every open subgroup.
* **Consequences.** There are no finite self-twists, so $\mathrm{BC}_L\Pi$ and $\mathrm{BC}_K\Pi$ are cuspidal (Henniart). The upper blocks $\mathrm{BC}_K\Pi\otimes(\nu\delta)^{\theta^i}$ are pairwise inequivalent, because their ratios are the nontrivial quadratic $\delta_i/\delta_k$ (the $\nu$-ratios die over $K$).

### 2.4 The three quadratic ratios

* **The norm prime.** $N(3-\alpha)=f(3)=29$ and $N(-3-\alpha)=f(-3)=-13$. Both primes split in $L$, so exactly one place above $p$ ramifies in $L(\sqrt{a-\alpha})$.
* **At 13.** $\alpha\equiv7\to8\to10$ under $\theta(\alpha)=\alpha^2-2$, and $-3-\alpha\equiv3,2,0$. So $\chi$ is trivial, unramified quadratic and ramified quadratic at the three places. In either orientation the ratios $\delta_i$ are $\{u,\,r,\,ur\}$, pairwise distinct, so no reflection preserves the labels.
* **Elsewhere.**
  * $3-\alpha$ is totally positive. $-3-\alpha$ is totally negative, so its quadratic extension is ramified at all three real places, but $D_\infty=1$.
  * At every type-$U$ prime other than the norm prime, including 181, all $\chi_w$ are unramified.
  * At 29, $29^{60}\equiv1\bmod181$, so 29 splits completely in $K$: **no test**.
  * At 13, $13^{60}\equiv132\bmod181$, so $D_{13}=U$.

### 2.5 The sector tests

* **Sector $b=d$ dies at good places.** Its left side has all cubic labels equal, while the right side has three distinct ones. In fact it fails at **every** type-$U$ prime (scan below 6000, at label level). For a fully explicit witness with all $\delta_i$ trivial, the traces are $3t$ against $0$. The first such primes are 197, 349, 419 for $a=3$ and 83, 797, 839 for $a=-3$.
* **Sector $b=2d$ passes wherever two $\delta_i$ agree.** The reflection $i\mapsto h-i$ with $j=-dh$ is an identity of local characters, so it holds for full parameters, even at 181 with $\eta$ ramified. The scan of all 179 type-$U$ primes below 6000 finds failures **exactly at $\{13\}$ for $-3-\alpha$ and nowhere for $3-\alpha$**, in all four conventions.
* **At 13 on full parameters.**
  * The inertia-fixed parts force $j$: $\Pi_{13}$ has no unramified cubic self-twist because its trace is nonzero.
  * The ramified parts then have Frobenius traces differing by $2\,\delta'(\Phi)(\zeta^{-1}-\zeta)\,t_{13}\ne0$, with $t_{13}\approx-0.8138$. This holds for every lift $\Phi$, since $\delta''(\Phi)=-\delta'(\Phi)$.
  * The script compares the complete multisets of (inertia sign, Frobenius eigenvalue) for all $j$, both orientations and both $d$. **They never agree.**

So **13 alone excludes the second sector**, and one local failure is enough. 13 is also the only type-$U$ prime where that sector fails.

**Caveat on the scan.** A label-level pass implies isomorphism of the full parameters. A label-level failure is exact when the Frobenius root ratio $x_q$ is not a root of unity, which here means $\tau(q)\ne0$. This was checked only below 1200; above that the scan's failures are label-level only, though the conclusions only need the passes and the failure at 13.

### 2.6 Actual multiplicity, not just local overlap

I traced the count through **A** §§2 and 5.
* **Candidate in sector $l$.** $\pi_l=\mathrm{AI}(\sigma\otimes\nu_l^{-1})$, which is cuspidal with $\omega_{\pi_l}=1$.
* **Uniqueness.** Every GL cusp in sector $l$ sharing a right constituent with $\pi$ satisfies (2), so it is $\pi_l\otimes\beta$ with $\beta\in A^\vee$. These have the same restriction to $B$.
* **Places with $D_v\ne U$.** The stabilizers are both $U^\perp$, and $U^\perp\to D_v^\vee$ is onto, so (6) holds automatically.
* **Places with $D_v=U$.** (1) is exactly (7).
* **Survival of members.** Twists by $\beta_v\circ\det$ preserve the Whittaker-normalized labels. The all-plus member therefore survives in every passing sector and appears at most once per sector.

Hence the cuspidal multiplicity of the all-plus member, and of every surviving member, is
$$
\#\{b:\ (7)\text{ passes everywhere}\}=\begin{cases}2&(3-\alpha),\\ 1&(-3-\alpha).\end{cases}
$$

**Counterexample search.** I looked for:
* a type-$U$ prime where $\chi$ ramifies besides 13;
* a 2-adic or archimedean test place;
* a hidden local self-twist of $\Pi$ that could rescue 13;
* a second GL cusp in the excluded sector.

None exists.

## 3. Audit of the classification C

1. **Chebotarev and the envelope (C §2).** The pass condition is a finite union of closed, conjugation-invariant conditions, so it holds on all of $G_L$ and on its Zariski closure. At places $w$ with $\eta(\mathrm{Frob}_w)=1$ it holds trivially, so "almost every good Frobenius" causes no difficulty. On one irreducible component where $\eta=\zeta$, a single $j$ works. Exactly one coefficient $\zeta^{-ib}-\zeta^j$ vanishes, since $b\ne0$.

   The two remaining trace functions $h\mapsto\mathrm{tr}\,R_i(g)R_i(h)$ on $G^\circ$ are nonzero, by Burnside and invertibility. They are linearly independent unless the restrictions are equivalent, by the density theorem. Conjugating by $\theta$ covers all three pairs. The line of intertwiners on a normal core gives $u$, which is unique because there are no finite self-twists. $\sum u^{\theta^i}=0$ follows because $\theta^3$ is inner. **Correct.**
2. **One-dimensional summands of End (C §3).** $\mathrm{End}(V_b)\simeq\mathrm{End}(V)$ by Brauer–Nesbitt; both are semisimple since the envelope is reductive. A one-dimensional summand of $\mathrm{End}(R)\otimes\kappa$ has the form $\kappa+\psi$ with $R\otimes\psi\simeq R$. Then $\dim R\cdot\psi=0$ by determinants, so $\psi$ is a **finite** self-twist and hence $0$. So "finite character summand" may be read as "one-dimensional summand", which is a little stronger.

   The resulting multiset identity $\{\pm(u_i-b\eta)\}=\{\pm u_i\}$ includes the wrap-around term $u_2-b\eta$, using $3\eta=0$. No off-diagonal term is trivial, because $u_i|_{G_K}\ne0$. **Correct.**
3. **The two alternatives.**
   * The plus sign with $j=0$ forces $b=0$. With $j=1,2$ it gives a shear $u^\theta-u=\mp b\eta$ after conjugating.
   * The minus sign with $j\ne0$ forces $u_k=-b\eta$, which is impossible. With $j=0$ it gives $2u=b\eta$.
   * **Exclusivity:** a shear gives $3u=0$, and together with $2u=b\eta$ that would give $u=-b\eta$.
   * **Sign excludes the other sector:** $2u$ determines $b$. **Correct.**
4. **Sufficiency (C §4) and local shear (C §5).**
   * The shear identity $\lambda_i-ib\eta=\lambda_{i+t}-\lambda_t$ is verified for all $b,c,i$.
   * The sign reflection works at every $g\in G_L$, not just at Frobenius elements.
   * In the shear case, the exact local criterion is $\lambda_{t,w}+j\eta_w\in X(\bigoplus P_i)$. This is $u_w\in X+\langle\eta_w\rangle$, independent of $b$, so one failure excludes both sectors. The consequence "multiplicity two forces sign" follows.
   * The §6 finite controls (shear, sign and independent families) reproduce exactly.
5. **Counterexample search.** Under the stated hypotheses I found none. The hypotheses are sharp in the following sense. For a three-dimensional representation of finite (Heisenberg) image, $\rho\otimes\chi\simeq\rho$ for all characters of $H/Z$. Then $u$ is not unique, and the End argument breaks. So the "no finite self-twist" input, supplied by strong irreducibility, is essential. Example **E** satisfies it (§2.3).

## 4. Smallest repairs

None is mathematically necessary. Recommended clarifications:

* **E §1, first bullet:** "prescribe $(0,y,2y)$ or $(0,2y,y)$, whichever gives $z/\theta z$ the symbol $-y$."
* **E §3:** name 181 as a type-$U$ place where $\eta$ ramifies but the $\delta_i$ are unramified, so the reflection applies. Note that for $-3-\alpha$ the quadratic extension ramifies at infinity, which is harmless since $D_\infty=1$. Optionally strengthen "fails at good primes" to "fails at every type-$U$ prime", since the left-side cubic labels coincide.
* **E Scope:** say that the counts hold for every surviving member, not only the all-plus one, and that they do not depend on the direction convention for $\theta$.
* **C §3:** replace "finite character summand" by "one-dimensional summand", and add the one-line determinant argument for finiteness.
* **C §1:** define "good Frobenius" as $\mathrm{Frob}_w$ for almost all places $w$ of $L$, noting that the condition is vacuous where $\eta(\mathrm{Frob}_w)=1$.

**Scope.** This is an independent check of the arithmetic and the arguments. It is not a Lean verification and makes no priority claim.
