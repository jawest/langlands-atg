# Can the F₄ preparation tower be made entirely quadratic?

**Conditional note, for review.**
* **Base.** `review/dot-pgl-central-bridge` at c49122e.
* **Continues.** [F4-TOWER-LOSS.md](F4-TOWER-LOSS.md) and the [E₆ Levi ledger at c29a742](https://github.com/jawest/langlands-atg/blob/c29a74226374cff839c3dcc9a5dd79862158eec3/research/reductive-reciprocity/F4-E6-LEVI-LEDGER.md).
* **Manuscript.** [openai/math a2bbc6f, XXVI.A][repo], cited as **A Lnnn** and taken as given. I verify that each printed extension instruction *admits* a realization of the stated degree. I do not re-prove the constructions themselves.
* **Not assumed.** No parity upstairs is assumed. Nothing here touches the two-unrestricted rank comparison (E-I).

## Verdict

1. **Yes, for a useful family.** The family 𝓔 is as follows:
   * $f$ is a non-CM weight-2 newform over $\mathbf Q$ with trivial character and squarefree level;
   * its Hecke field has a prime $\lambda\mid2$ of residue degree one at which $f$ is **Eisenstein**, i.e. $a_\ell\equiv1+\ell\pmod\lambda$ for all $\ell\nmid N$.

   For the principal F₄ witness of such an $f$, at the comparison through $\lambda$, **every extension in the printed preparation (§§65–69, 116–118, 123) can be taken to be a tower of quadratic steps.** At the same comparison the class is $t=o$, so the one-class D₅ transport (T1) is not needed. By F4-TOWER-LOSS, an **odd** pinned count at the top field would then give occurrence over $\mathbf Q$, and a count of one gives multiplicity one. Members of 𝓔 include:
   * the rational newforms of levels **17** and **73** (17a, 73a);
   * the Eisenstein rational newforms of levels **89** and **113** ($a_3=2$ in both);
   * the **4-dimensional orbit at level 97**, at the prime $\lambda_1$ (check [A]).
2. **No odd step is forced independently of the input.** $\mu_{48}$ is 2-primary (degree 16, exponent 4). So are cyclotomic separation, Prop 66.1's embedding problems, the central lifts to Spin (centres of order 4), the Spin component groups, the auxiliary and passive places, the final quadratic cyclotomic step $K^+=K(\mu_{2^e})$, and all local-degree divisibilities (4, even, $>g^2$). The twist character $\beta$ of Lemma 123.9 can be chosen residually trivial. This is a **new** choice, made once via a Teichmüller twist of $\omega$, and it makes its step 2-primary.
3. **Every odd step is forced by the input, and the first one is local at 2.** Within the printed method, every input must be trivial through $p^{m_0}$ at the dyadic places $P$. The reason is that the coefficient-place inputs are modelled on the maximal pro-2 quotient of $G_{K_v}$: A L53326–L53345, A L53920–L53941 ("prepare triviality there and at $P$"), A L52423–L52442. For an ordinary $f$, the residual local image at 2 contains the Frobenius semisimple part $\mathrm{diag}(\bar a_2^{-1},\bar a_2)$. So $\operatorname{ord}(\bar a_2)$ must divide the residue degree of $K_v/\mathbf Q_2$. A tower of prime cyclic steps then contains a step of each prime degree $q\mid\operatorname{ord}\bar a_2$ (check [B]).
   * **Level 67** (2 inert in $\mathbf Q(\sqrt5)$; $\bar a_2=\zeta_3\in\mathbf F_4^\times$). The first truly necessary odd degree is **3**, and it cannot be avoided over $\mathbf Q$. The explicit local obstruction is $\psi(\mathrm{Frob}_2)=\zeta_3$ for the unramified quotient character of $\bar\rho_f|_{G_{\mathbf Q_2}}$. With steps $\{2,3\}$, only the upper count 1 is protected.
   * **Level 97.**
     * *4-dimensional orbit.* At $\lambda_1$ (Eisenstein, $\bar a_2=1$) **no odd degree is necessary**. At $\lambda_3$ ($\mathbf F_8$, $\bar a_2$ of order 7) the first necessary odd degree is **7**.
     * *3-dimensional orbit* (2 inert of degree 3). The first necessary odd degree is **7**.
     * **Excluding 3 works** at these $\lambda_3$ comparisons: steps $\{2,7\}$ suffice, protecting the upper counts 1, 3 and 5.
4. **Changing the starting field** while keeping the input removes the odd step above the new field. The occurrence then lands **over that field**:
   * **Level 67:** $F'=\mathbf Q(\zeta_7)^+$, in which 2 is inert of degree 3. Above $F'$ everything can be quadratic, so occurrence lands on split F₄ over $\mathbf Q(\zeta_7)^+$, for the base change of $f$. Descending to $\mathbf Q$ then needs one cubic trace step. This is exact for a count of one; for a count $n$ it works iff $3\nmid n$.
   * **Level 97 at $\lambda_3$:** $F'$ is the septic subfield of $\mathbf Q(\zeta_{29})$, in which 2 is inert of degree 7. Occurrence lands over $F'$, and the descent to $\mathbf Q$ is one septic step.
   * **Why nothing else breaks.** The global residual images $A_5=\mathrm{SL}_2(\mathbf F_4)$ and $\mathrm{SL}_2(\mathbf F_8)$ are perfect, so they are unchanged over these cyclic fields (check [C]).

---

## 1. Ledger of every extension instruction

Here "2-primary" means that a realization by quadratic steps exists. "Input" means that the forced degree is the displayed invariant of the input.

| # | Instruction | Source | Degree forced |
|---|---|---|---|
| 1 | preliminary tower containing $\mu_8$; companions lift to the simply connected duals with connected closure | A L52064–L52075, A L89905–L89936 | 2-primary |
| 2 | $K$ totally imaginary containing $\mu_{24p}=\mu_{48}$ | A L52370–L52373; μ₄₈ again at A L91621–L91626 | 2-primary: $(\mathbf Z/48)^\times$ has order 16 (check [D]) |
| 3 | cyclotomic separation: adjoin $p$-power roots of unity so the joint image is $D\times C$ | A L52382–L52397 | 2-primary: the common quotient is a quotient of $C\cdot\{\pm1\}$ |
| 4 | embedding problem with $p$-group kernel: local degree-$p$ steps, prime-degree Grunwald–Wang, a disjoint degree-$p$ step | A L52444–L52464 | $p=2$: quadratic; Grunwald–Wang has no exception in degree 2 |
| 5 | surjectivity correction at a fresh split place | A L52466–L52474 | none |
| 6 | "restrict by the solvable quotient $D'/D^*$" | A L52476–L52477 | **input**: odd part of the solvable quotient of the joint low image. It is 1 if the residual image is a 2-group, or perfect modulo a 2-group (check [C]) |
| 7 | local prescriptions: trivialize the indicated local images at $P$ and $S$, remove other ramification, enlarge the completions at $p$ | A L52479–L52488 | **input**: odd part of the local images at $P$ and $S$; enlarging completions is 2-primary |
| 8 | norms near one at prescribed places; extra places of absolute degree two; final quadratic inert step | A L52489–L52496 | 2-primary ($(\mathbf Z/2^M)^\times$ is a 2-group) |
| 9 | $K^+=K(\mu_{2^e})$; "the last quadratic cyclotomic step" | A L52499–L52507, A L91514–L91522 | 2-primary |
| 10 | coefficient-place ball modelled on the maximal pro-2 quotient, with $\mu_{p^{m_0}}\subset K_v$ and $f_v\ge4g-2$ | [Lemma 68.7](#src) A L53326–L53345 | 2-primary, but it **forces triviality at $P$** |
| 11 | pivots with trivial inputs at $P\cup S$; ends trivial at $S$ and $P$ through $p^{m_0}$ | A L53818–L53838, A L53920–L53941 | same as row 7 |
| 12 | local degrees $f_v>g^2$, divisible by 4; $A,B$ of equal even degree | A L53797, A L72048, A L79487, A L90666 | 2-primary |
| 13 | central lift through $H\to H_{\rm ad}$: kill the character whose connecting image is the defect | A L89939–L89950 | 2-primary. The defect lies in $H^2(\mathbf Z/m)$ with $m\mid4$ for Spin, and the odd part of the character is divisible by $m$, so it has no effect. E₆: the fold lands in $E_6^{\rm sc}$, with $\beta=1$ (A L90007–L90010) |
| 14 | remove the component group of the lifted closure | A L89953–L89957 | 2-primary: it embeds in $Z(\mathrm{Spin})$, of order 4 (check [G]) |
| 15 | $z_\tau$ with $z_{\gamma\tau}=-z_\tau$; needs $\sqrt{-1}$ | A L89959–L89976 | 2-primary |
| 16 | "after an abelian extension the character lies near one" ($\omega$, $\beta$) | A L89978–L89993 | 2-primary **after choosing $\omega$**: replace $\omega$ by $\omega\theta^{-1}$, with $\theta$ the finite-order character whose Galois avatar is the Teichmüller lift of $\bar\beta$. Then $\beta$ is residually trivial, so its finite-order and inertia parts have 2-power order (new) |
| 17 | finitely many local extensions for potential semistability and finite Weil inertia; $\beta$ unramified outside $P$ | A L90012–L90015 | **input**: odd part of the finite Weil inertia images. None occur for squarefree level and crystalline or Steinberg behaviour at 2 |
| 18 | residue extension killing the component group of the cyclic Weil closure where Deligne is nontrivial | A L90015–L90017 | **input**; here at most quadratic (row 20) |
| 19 | auxiliary parameters: level-one forms, trivial reduction after a **coefficient** extension | A L89778–L89837 | none (coefficients only); images mod $\varpi^n$ are pro-2 |
| 20 | mixed ends $x,y,q$ at a Steinberg prime $N$ | A L89839–L89878 | ≤ 2. $N^a(\alpha/\beta)^b=1$ forces $a=0$. An unramified ratio $\alpha/\beta$ of order 3, 4 or 6 would need $a_N^2=cN^{k-1}$ with $c\in\{1,2,3\}$, impossible for $k-1$ odd (check [F]) |
| 21 | passive places $Z_\pm$ with square residue sizes; "restrict the paths to the cyclic cyclotomic extension splitting the prescribed places" | A L90666–L90675, A L90684–L90688 | 2-primary |
| 22 | marker tuple $1+a_ju$: "the extra kernel over the residual image is a two-group" | A L91365–L91411 | 2-primary |
| 23 | unramified cyclic quotients excluded by adding slots | A L52725–L52744 | none |
| 24 | "a further tower of prime cyclic steps" (field sequence) | A L79807, A L52109 | repeats rows 4–9 |
| 25 | descent through the tower | A L91767–L91812 | uses whatever degrees rows 1–24 forced |

**Only rows 6, 7/11, 17 and 18 can force an odd degree, and each does so through a named invariant of the input.**

## 2. The forcing invariant at 2

Row 10 is the key. The unrestricted input at a coefficient place is a ball around the identity in representations of the maximal pro-2 quotient of $G_{K_v}$ (Demuškin presentation, A L53336–L53345). Rows 7 and 11 therefore make every input trivial modulo $p^{m_0}$ at $P$. This is structural to the method, not a convenience.

Let $f$ be ordinary at $\lambda$, i.e. $\bar a_2\neq0$. Then $\bar\rho_f|_{G_{\mathbf Q_2}}$ has semisimplification $\psi^{-1}\oplus\psi$, where:
* $\psi$ is the unramified character with $\psi(\mathrm{Frob}_2)=\bar a_2$ (Deligne–Wiles ordinary form);
* the cyclotomic character is trivial mod 2.

The principal F₄ image of $\mathrm{diag}(\bar a_2^{-1},\bar a_2)$ has the same odd order. So:
$$
  \operatorname{ord}(\bar a_2)_{\rm odd}\ \mid\ f(K_v/\mathbf Q_2)\quad\text{for all }v\mid2 .
$$
The local degree of a prime cyclic step is 1 or $p$. Hence each odd prime dividing $\operatorname{ord}\bar a_2$ is the degree of some step (check [B]).

In the non-ordinary case $\bar a_2=0$, the level-2 fundamental characters give tame inertia of order 3. Then $3\mid e(K_v/\mathbf Q_2)$; level 67a, with $\bar a_2=0$, is an example.

**Data from exact weight-2 modular symbols** (check [A]; "odd forced" is the odd part of $\operatorname{ord}\bar a_2$):

| $N$ | orbit (char. poly of $T_3$) | $\lambda$: $f$ | Eisenstein | $\bar a_2$ | odd forced |
|---|---|---|---|---|---|
| 17 | $x$ | 1 | yes | 1 | **none** |
| 67 | $x^2-x-1$, $x^2+3x+1$ | 2 | no (image $A_5$) | $\zeta_3$ | **3** |
| 73 | quadratic orbits | 2 | no | $\zeta_3$ | 3 |
| 73 | $x$ | 1 | yes | 1 | **none** |
| 89 | $x-2$ | 1 | yes | 1 | **none** |
| 97 | $x^4-5x^2-x+4$ | 1 | yes | 1 | **none** |
| 97 | same | 3 | no (image $\mathrm{SL}_2(\mathbf F_8)$) | order 7 | **7** |
| 97 | $x^3+4x^2+3x-1$ | 3 | no | order 7 | 7 |
| 113 | cubic orbits | 3 | no | order 7 | 7 |
| 113 | $x-2$ | 1 | yes | 1 | **none** |

Residue degree one alone is not enough. The non-Eisenstein rational form at 89 has image inside $S_3$, and row 6 can then force 3 through its solvable quotient. What is needed is a **2-group** residual image. The Eisenstein condition is certified through the Sturm bound $(N+1)/6$ of the Hecke algebra of $M_2(\Gamma_0(N))$.

## 3. The family 𝓔 is all-quadratic

Fix $f\in$ 𝓔 and the comparison through its Eisenstein prime $\lambda$. Then $\bar\rho_\lambda^{\rm ss}=1\oplus1$, so its image is unipotent, hence a 2-group. Go through the input-dependent rows:
* **Row 6.** The joint low image consists of the fold, the ends $o,2o,x,y,q$ built from $\bar a$ and auxiliaries with trivial reduction, the cyclotomic part and the extra $p$-quotients. It is a 2-group, so $D'/D^*$ is a 2-group.
* **Rows 7 and 11.**
  * At $P$: the coefficients lie in $\mathbf Z_2$ (degree one), and the residual local image is a 2-group, so every image mod $2^{m_0}$ is a 2-group.
  * At $N$, where $f$ is Steinberg: Frobenius $\sim[[\pm N,*],[0,\pm1]]$ and tame inertia is unipotent, so the image mod $2^{m_0}$ is a 2-group.
  * Killing tame inertia through $2^{m_0}$ needs only residue degree making $q_w\equiv1\pmod{2^{m_0}}$, then tame ramification of 2-power order.
* **Row 17.** For squarefree level the Weil inertia is trivial everywhere. At 2 the representation is crystalline, or Steinberg when $2\mid N$.
* **Row 18.** The component group has order at most 2 (row 20).
* **Frobenius twist.** The twisted three of Lemma 123.8 is $A_3(a)$ itself, because the coefficients are in $\mathbf Q_2$.

Every remaining row is 2-primary (§1). $\square$

**Consequences over $\mathbf Q$**, conditional on the arithmetic comparisons of Hypothesis 65.1 at the class $o$ and on (T2), neither of which is touched here:
* pinned count 1 at $K$ gives count 1 over $\mathbf Q$ (Lemma 123.25);
* an **odd** count at $K$ gives occurrence over $\mathbf Q$ (F4-TOWER-LOSS, all-quadratic case).

No parity is assumed.

## 4. Levels 67 and 97, and changing the starting field

**Level 67.** $\bar\rho$ has image $A_5$ and 2 is inert in the Hecke fields.
* **Over $\mathbf Q$.** A degree-3 step is necessary (§2); no other odd degree is forced. With steps $\{2,3\}$, only the upper count 1 is protected (check [E]). *Excluding 3 is impossible over $\mathbf Q$.*
* **Over $F'=\mathbf Q(\zeta_7)^+$.** In $F'$, 2 is inert of degree 3, and 67 is inert too, so Steinberg stays Steinberg (check [D]). Then:
  * $\psi|_{G_{F'_v}}$ is trivial, because $\zeta_3^3=1$;
  * $A_5$ is perfect, hence unchanged over the cyclic cubic $F'$;
  * all other rows are as in §3.

  So above $F'$ the tower is all-quadratic.
* **Landing place.** The conclusion of Theorem 65.2 lands on split F₄ over $\mathbf Q(\zeta_7)^+$, for the base change of $f$ by cyclic base change. It is still conditional on T1 at the nontrivial class $t$, which is needed at 67. Returning to $\mathbf Q$ takes one cubic trace step.

**Level 97, 4-dimensional orbit.**
* **At $\lambda_1$:** all-quadratic from $\mathbf Q$ (§3).
* **At $\lambda_3$:** the degree 7 is necessary, and steps $\{2,7\}$ suffice. The image $\mathrm{SL}_2(\mathbf F_8)$ is perfect and no other odd part occurs, so this excludes 3 and protects the counts 1, 3 and 5.
* **Alternative start.** Start over the septic subfield of $\mathbf Q(\zeta_{29})$, in which 2 is inert of degree 7. Occurrence then lands over that septic field, with one septic step back to $\mathbf Q$.

**Level 97, 3-dimensional orbit:** the same as $\lambda_3$.

## 5. What this does not do

* It does not show that any top count is odd, or equal to one.
* It does not verify the printed constructions beyond the degrees they require.
* It does not address T1 at level 67, or the E₆-side inputs.
* The Teichmüller choice of $\omega$ in row 16 is the only non-printed choice. It is needed only for type-D ends, since the fold has $\beta=1$.

## 6. Reproducible check

Run `python3 -I check_f4_dyadic_preparation.py` in this directory. It uses the standard library only, runs in under 2 s, and performs 927 checks:

* [A] exact weight-2 modular symbols at levels 17, 67, 73, 89, 97 and 113: orbits, dyadic primes, the Eisenstein test through the Sturm bound, $\bar a_2$ and the odd part of its order, validated at levels 11, 23, 37 and 41;
* [B] residue degrees reachable by prime cyclic steps;
* [C] $\mathrm{SL}_2(\mathbf F_4)$ and $\mathrm{SL}_2(\mathbf F_8)$ are perfect;
* [D] $(\mathbf Z/48)^\times$ is a 2-group; 2 is inert in $\mathbf Q(\zeta_7)^+$ and in the septic subfield of $\mathbf Q(\zeta_{29})$, and 67 is inert in $\mathbf Q(\zeta_7)^+$;
* [E] protected counts for the step sets $\{2\}$, $\{2,7\}$, $\{2,3\}$ and $\{2,5,7\}$;
* [F] connected Weil powers for an auxiliary: $\tau(67)$ and $\tau(97)$, and the impossibility of ratios of order 3, 4 or 6;
* [G] Cartan determinants: $|Z(\mathrm{Spin}_{2n})|=4$ for $n=5,10,15$, and $|Z(E_6^{\rm sc})|=3$, which is not used.

<a id="src"></a>**Sources.** A Lnnn refers to [XXVI.A][repo] at a2bbc6f, for example [A L52423–L52507](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L52423-L52507), [A L53326–L53345](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L53326-L53345), [A L53920–L53941](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L53920-L53941), [A L89905–L90021](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L89905-L90021), [A L90666–L90688](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L90666-L90688), [A L91365–L91411](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L91365-L91411), [A L91514–L91522](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L91514-L91522), [A L91621–L91662](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L91621-L91662) and [A L91767–L91812](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L91767-L91812). The comparison switch and the level-97 data follow [F4-D5-RANK-TRANSPORT.md at 9af1c35](https://github.com/jawest/langlands-atg/blob/9af1c35b9cef7a722e95d16addbf5acfbd704a30/research/reductive-reciprocity/F4-D5-RANK-TRANSPORT.md).

[repo]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex
