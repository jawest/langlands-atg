# A Hilbert weight shift for principal F₄ witnesses

**Conditional note, for review.** This note continues [F4-FIELD-EXCEPTIONS.md](F4-FIELD-EXCEPTIONS.md) (at b441c2f, corrected on this branch). There, a **regular end** for the dyadic class $t$ was shown to remove item (3) of [Hypothesis 65.1][H651]: the three-block sign comparison, together with its $D_{10}$ and $D_{15}$ ranks. Here we construct such ends for principal F₄ witnesses over totally real fields, **including parallel weights and nonsolvable residual image**. The natural Frobenius-twisted lift is always singular in those cases.

The manuscripts of [openai/math at a2bbc6f][repo] are **conditional inputs**. The remaining comparisons of Theorem 2 of the earlier note are **not** assumed proved: (T1) is the one-class $D_5$ transport and (T2) is the $E_6$-Levi comparison. The Hilbert-modular inputs are published results, cited precisely below.

**Results.**

* **Theorem A (Eisenstein shift).** Let $F$ be totally real of degree $d$, with any ramification at 2. Suppose
  $$
  \textbf{(E}_F\textbf{)}:\qquad v_2\big(\zeta_F(1-w)\big)\le d-1\ \text{ for some even } w\ge2 .
  $$
  Let $f$ be a non-CM primitive Hilbert eigenform of **parallel** weight $k\ge2$, any level $\mathfrak n$ and any character $\psi$. Let $\sigma\in\mathrm{Aut}(\mathbf C)$ induce $x\mapsto x^{2^j}$ on the residue field of the chosen dyadic comparison. Then for every $u\ge1$ there is a primitive $b$ with the following properties:
  * weight $k+uw$, level dividing $\mathfrak n$, character $\psi^\sigma$;
  * $\bar\rho_b^{\rm ss}\simeq(\bar\rho_f^{(j)})^{\rm ss}$;
  * if $\bar\rho_f$ has nonsolvable projective image, $b$ is non-CM and $\mathrm{ad}\,\rho_b$ has Zariski-dense image.

  No auxiliary level is needed.
* **Proposition B (where $(E_F)$ holds).** It is computed exactly for these fields:
  * all 302 real quadratic fields with $D<1000$, with $w\le64$;
  * the abelian cubic fields of conductors 7, 9, 13 and 19, $\mathbf Q(\zeta_{11})^+$, the quintic of conductor 31, and $\mathbf Q(\zeta_{13})^+$, all with $w=2$;
  * the **non-Galois, totally ramified at 2** cubic $x^3-6x-2$, where $\zeta_F(-1)=-13/3$ and $w=2$.

  By the nonvanishing of 2-adic $L$-values at $s=1$, it holds for every real quadratic field and every abelian totally real field. This part is by reference, not re-proved.
* **Corollary C (regular ends).** Over every $F$ with $(E_F)$, let $r$ be the principal F₄ witness of a non-CM parallel-weight $f$, with any residual image. Then $t$ has a regular end
  $$
  \varphi=(\mathrm{Sym}^2\rho_b\otimes\det{}^{-1})\oplus(\mathrm{Sym}^6\rho_f\otimes\det{}^{-3}).
  $$
  It has exactly the shape $(3,1)\oplus(1,7)$ of the printed end $x$ of [Lemma 123.8][L1238], and it meets the one-position scope of [§116][S116] and of §123. So item (3) and the $D_{10}$/$D_{15}$ comparisons are not needed. What remains is (T1) and (T2). Using $\varphi$ is an **extension** of Hypotheses 65.1 and 123.12 as printed. It is an **instance** of the printed hypotheses of Theorems 116.3 and 117.2 (§3).
* **Correction and direction (§4, §0).**
  * Residue degrees do not determine the natural-lift criterion. $\mathbf Q(\sqrt2)$ ($e=2,f=1$) allows it, while $x^3-6x-2$ ($e=3,f=1$) forbids it for every label pattern.
  * The positive twist $\bar\rho^{(3)}$ comes from the comparison $\mathrm{Fr}^3\circ\iota=\iota\circ\sigma$, where $\iota:\mathbf C\to\overline{\mathbf Q}_2$, $\mathrm{Fr}$ lifts arithmetic Frobenius and $\sigma=\iota^{-1}\mathrm{Fr}^3\iota$. The twisted labels sit at $\tau\mapsto n(\sigma^{-1}\tau)$.

**Strongest theorem.** Let $F$ be totally real with $(E_F)$. This includes, by reference, every real quadratic and every abelian totally real field, and, by exact computation, $x^3-6x-2$ and the fields of Proposition B. For every principal F₄ witness over $F$ attached to a non-CM Hilbert eigenform of parallel weight, with any level, character and residual image, the conclusion of Theorem 65.2 follows from (T1) and (T2) alone. No $D_{10}$ or $D_{15}$ comparison is used. Over $x^3-6x-2$ the natural twisted lift never applies to type (i), so for parallel weight this is the only route there.

**First missing input.** For the shift itself: 2-adic integrality of the **non-parallel** weight $q$-expansion, (N-int) in §5. This is needed exactly when the natural lift fails, for example for every non-parallel type-(i) witness over $x^3-6x-2$, or weight $(2,4)$ over $\mathbf Q(\sqrt5)$. For the F₄ conclusion, (T1) is still the first gap.

---

## 0. Conventions, and the direction of the twist

Fix a field isomorphism $\iota:\mathbf C\to\overline{\mathbf Q}_2$. Let $\lambda$ be the induced prime. Let $D_\iota\subset\mathrm{Aut}(\mathbf C)$ be the elements $\sigma$ for which $\tilde\sigma=\iota\sigma\iota^{-1}$ is continuous, and let $\nu(\sigma)\in\hat{\mathbf Z}$ be the exponent with which $\tilde\sigma$ acts on $\overline{\mathbf F}_2$ as $x\mapsto x^{2^{\nu(\sigma)}}$.

For a primitive $f$ and $\sigma\in D_\iota$, Shimura's conjugate $f^\sigma$ has coefficients $C(\mathfrak m,f^\sigma)=C(\mathfrak m,f)^\sigma$ and weight $k^\sigma(\tau)=k(\sigma^{-1}\tau)$. See [Raghuram–Tanabe, Props. 4.17–4.18][RT], after Shimura's Duke paper. Comparing traces gives $\rho_{f^\sigma,\iota}\simeq\tilde\sigma\circ\rho_{f,\iota}$, and so:

* **Positive twist.** $\bar\rho_{f^\sigma}=\bar\rho_f^{(\nu(\sigma))}$. The class $U_3=[\overline{A_3(a)}^{(3)}]$ of [Prop 123.5][P1235] is the Frobenius-morphism twist, which raises entries to the power $2^3$. So one needs $\nu(\sigma)=+3$, that is, the comparison $\iota\circ\sigma=\mathrm{Fr}^3\circ\iota$ for a lift $\mathrm{Fr}\in\mathrm{Gal}(\overline{\mathbf Q}_2/\mathbf Q_2)$ of arithmetic Frobenius.
* **Labels.** The label of $f^\sigma$ at a complex embedding $\tau$ is $n(\sigma^{-1}\tau)$. Equivalently, $\mathrm{HT}_{\tilde\sigma\tau}(\tilde\sigma\circ\rho)=\mathrm{HT}_\tau(\rho)$. Check [D] verifies $\sigma(\xi^k)=\xi^{k^\sigma}$ exactly in $\mathbf Q(\zeta_7)$ and rejects the opposite direction.
* **The manuscript's wording.** [Lemma 123.8][TW3] says "precompose the coefficient comparison with the inverse $j$-th power of a lift of arithmetic Frobenius; the companion is then the corresponding positive power". This is correct for a comparison $\overline{\mathbf Q}_p\simeq\mathbf C$, the convention of [l. 11815][C2]. For the convention $\mathbf C\simeq\overline{\mathbf Q}_p$ of [l. 10113][C1], the same words give the **negative** twist $\bar\rho^{(-j)}$. These are different classes unless the module is stable under $\varphi^{2j}$. The earlier note's $a^{[g]}$ uses the comparison $\iota\circ g$ with $\nu(g)=j$, the positive twist, and labels $n(g^{-1}\tau)$. That is consistent with this section.

**Normalization.** We use the normalization of [Dasgupta–Kakde §§2.1–2.4][DK] for parallel weight $k$. The form $f=(f_\lambda)_{\lambda\in\mathrm{Cl}^+(F)}$ has slash $N(\det)^{k/2}\prod(c_iz_i+d_i)^{-k}$ and $q$-expansion $f_\lambda=a_\lambda(0)+\sum_{b\in t_\lambda,\,b\gg0}a_\lambda(b)e_F(bz)$. Set
$$
c_\lambda(0,f)=a_\lambda(0)N(t_\lambda)^{-k/2},\qquad c(\mathfrak m,f)=a_\lambda(b)N(t_\lambda)^{-k/2}\quad(\mathfrak m=(b)t_\lambda^{-1}).
$$
These are Shimura's $C(\mathfrak m,f)$. The form is determined by $\{c_\lambda(0),c(\mathfrak m)\}$, and the spaces are defined over $\mathbf Q$ ([DK (5)][DK], after Shimura).

## 1. Theorem A: the Eisenstein shift

**Inputs, with exact normalizations.**

1. **The Eisenstein series** ([DK §4][DK]). For even $w\ge2$ and $F\ne\mathbf Q$ there is $E_w(1,1)\in M_w(1)$ with
   $$
   c(\mathfrak m,E_w)=\sigma_{w-1}(\mathfrak m)=\sum_{\mathfrak r\mid\mathfrak m}N\mathfrak r^{\,w-1},\qquad c_\lambda(0,E_w)=2^{-d}\zeta_F(1-w)\ \text{ for every }\lambda .
   $$
   Put $H=E_w/(2^{-d}\zeta_F(1-w))$. Then $c_\lambda(0,H)=1$ for every component, and $c(\mathfrak m,H)\in2^e\mathbf Z_{(2)}$ with $e=v_2(2^d/\zeta_F(1-w))\ge1$ under $(E_F)$. The series has level 1 and trivial character, and the sign condition "$\eta\chi$ of sign $(w,\dots,w)$" forces $w$ even.
2. **Products.** For parallel weights, $(fH)_\lambda=f_\lambda H_\lambda$. The factors $N(t_\lambda)^{k/2}N(t_\lambda)^{w/2}$ cancel, so on each component
   $$
   c(\mathfrak m,fH)=c(\mathfrak m,f)\,c_\lambda(0,H)+\sum_{b_1+b_2=b}c\big((b_1)t_\lambda^{-1},f\big)\,c\big((b_2)t_\lambda^{-1},H\big).
   $$
   The diamond operators act on products factorwise, so $fH$ has the character of $f$.
3. **Hecke operators** (Shimura, Duke 1978, (2.23); quoted in weight 2 as [Hirano (1.12)][HIR]; only the shape of the formula is used). For a prime $\mathfrak q\nmid\mathfrak n$,
   $$
   c(\mathfrak m,h|T(\mathfrak q))=c(\mathfrak m\mathfrak q,h)+\psi(\mathfrak q)N\mathfrak q^{\,k-1}c(\mathfrak m\mathfrak q^{-1},h).
   $$
   For $\mathfrak q\nmid2$, the power $N\mathfrak q^{\,k+uw-1}$ is congruent to $N\mathfrak q^{\,k-1}$ mod 2, since both are odd (check [F]).
4. **Galois representations.** For a primitive $f$ of parallel weight $k\ge2$, there is $\rho_{f,\iota}$ unramified outside $2\mathfrak n$, with $\mathrm{tr}\,\rho(\mathrm{Frob}_\mathfrak q)=\iota C(\mathfrak q,f)$ and $\det\rho(\mathrm{Frob}_\mathfrak q)=\iota\psi(\mathfrak q)N\mathfrak q^{\,k-1}$. This is due to Carayol (Ann. ENS 1986), Taylor (Invent. 98, 1989) and Blasius–Rogawski (Invent. 114, 1993), and holds for every residue characteristic, including 2.
5. **Deligne–Serre** ([Lemme 6.11][DS]). Let $M$ be a free module of finite rank over a discrete valuation ring, with commuting endomorphisms, and suppose a common eigenvector exists modulo the maximal ideal. Then a common eigenvector with lifted eigenvalues exists after a finite extension.

**Theorem A.** This is as stated in the summary.

*Proof.*
1. Replace $f$ by $f^\sigma$ with $\nu(\sigma)=j$. By §0 it is primitive of weight $k$ and character $\psi^\sigma$. Its coefficients are algebraic integers, being Hecke eigenvalues. Its $\lambda$-adic companion reduces to $\bar\rho_f^{(j)}$.
2. Let $K$ be a number field containing the coefficients and the values of $\psi^\sigma$, and let $\mathcal O$ be its localization at $\lambda$. Let
   $$
   M=\{h\in S_{k'}(K_1(\mathfrak n),\psi^\sigma;K):c(\mathfrak m,h)\in\mathcal O\ \forall\,\mathfrak m\},\qquad k'=k+uw .
   $$
   $M$ is free of finite rank: the coefficient map is injective, so $M$ embeds in $\mathcal O^S$ for a finite set $S$, and $M$ spans the space by rationality. By input 3, $M$ is stable under $T(\mathfrak q)$ for $\mathfrak q\nmid\mathfrak n$.
3. Put $g=f^\sigma H^u\in M$. It is a cusp form, because $f^\sigma$ is one. By input 2 and $c_\lambda(0,H)=1$, $c(\mathfrak m,g)\equiv c(\mathfrak m,f^\sigma)$ modulo $\lambda$ for every $\mathfrak m$, with the congruence holding modulo $2^e$ in coefficients. Hence $\bar g\ne0$, since $c(\mathcal O_F,g)\equiv1$.
4. By input 3 and the parity of $N\mathfrak q$, for $\mathfrak q\nmid2\mathfrak n$:
   $$
   c(\mathfrak m,g|T(\mathfrak q))\equiv c(\mathfrak m,f^\sigma|T(\mathfrak q))=C(\mathfrak q,f^\sigma)\,c(\mathfrak m,f^\sigma)\equiv C(\mathfrak q,f^\sigma)\,c(\mathfrak m,g).
   $$
   So $\bar g$ is a common eigenvector.
5. Deligne–Serre gives an eigenform in $M\otimes\bar{\mathcal O}$ with eigenvalues $\equiv C(\mathfrak q,f^\sigma)$ for $\mathfrak q\nmid2\mathfrak n$. Let $b$ be the associated newform. Its level divides $\mathfrak n$ and its character is $\psi^\sigma$. The traces agree mod $\lambda$, and the determinants agree too: $\psi^\sigma(\mathfrak q)N\mathfrak q^{\,k'-1}\equiv\psi^\sigma(\mathfrak q)N\mathfrak q^{\,k-1}$, because $N\mathfrak q$ is odd and the cyclotomic character is trivial mod 2. Brauer–Nesbitt and Chebotarev then give $\bar\rho_b^{\rm ss}\simeq\bar\rho_{f^\sigma}^{\rm ss}$.
6. By Dickson's list, a finite subgroup of $\mathrm{PGL}_2(\overline{\mathbf F}_2)$ is solvable if and only if it is reducible or dihedral. So a nonsolvable projective image makes $\bar\rho_b\simeq\bar\rho_f^{(j)}$ absolutely irreducible and not induced. Then $b$ is not CM, since a CM form has induced residual representation. The Zariski closure $G$ of the image of $\mathrm{ad}\,\rho_b$ has $G^\circ\subset\mathrm{PGL}_2$ connected:
   * it is not finite, because the Hodge–Tate weights are distinct;
   * it is not a torus, because $\rho_b$ is not induced;
   * it is not in a Borel, because $\rho_b$ is irreducible.

   So $G^\circ=\mathrm{PGL}_2$. $\square$

**Checks on the prime-2 hypotheses.**
* **Cusps.** Only the expansions at $\infty$ of the $h^+$ components are used, and these determine the form ([DK §2.4][DK]). Cuspidality of $g$ is inherited from $f^\sigma$. $H$ has level 1. No other cusp enters.
* **Integrality.** $\lambda$-integrality is needed for $c(\mathfrak m,f^\sigma)$, which are algebraic integers, and for $c(\mathfrak m,H)$, which lie in $2^e\mathbf Z_{(2)}$. Odd denominators such as the 13 in $-24/13$ are harmless.
* **Ramification of 2 in $F$.** It enters only through the value $\zeta_F(1-w)$. The level-1 series, the Hecke formula and the Galois representations do not care.
* **Parity.** $w$ is even, so $k'\equiv k\pmod 2$, as the infinity type $\mathrm{sgn}^k$ of $\psi^\sigma$ requires.
* **Auxiliary level.** None is needed. A lifted Hasse invariant would need full level $\mathfrak N\ge3$, a norm over $\mathrm{GL}_2(\mathcal O/\mathfrak N)$ to kill the nebentypus, and therefore expansions at **all** cusps; we do not use that route.

## 2. Proposition B: fields satisfying $(E_F)$

**Computed exactly** (check [B]):

* **Real quadratic fields.** For all 302 fields with $D<1000$, $\zeta_F(1-w)=\frac{B_w}{w}\frac{B_{w,\chi_D}}{w}$. The minimal $w$ is 2 for 252 fields, 4 for 27, 8 for 13, 16 for 7, 32 for 1, and 64 for 2 (namely $D=508,645$). The $E_2$ normalization is confirmed for every $D<1000$ by Siegel–Zagier, $\zeta_F(-1)=\frac1{60}\sum_{b^2<D}\sigma_1(\frac{D-b^2}4)$ (check [A]). For example, $\mathbf Q(\sqrt5)$ has $E_2=1+120\sum$ and $\mathbf Q(\sqrt2)$ has $E_2=1+48\sum$.
* **Abelian fields** (exact generalized Bernoulli numbers in $\mathbf Q(\zeta_d)$):

  | $F$ | $d$ | $\zeta_F(-1)$ | $v_2(2^d/\zeta_F(-1))$ |
  |---|---|---|---|
  | $\mathbf Q(\zeta_7)^+$ | 3 | $-1/21$ | 3 |
  | $\mathbf Q(\zeta_9)^+$ | 3 | $-1/9$ | 3 |
  | conductor 13 | 3 | $-1/3$ | 3 |
  | conductor 19 | 3 | $-1$ | 3 |
  | $\mathbf Q(\zeta_{11})^+$ | 5 | $-20/33$ | 3 |
  | conductor 31 | 5 | $-1100/3$ | 3 |
  | $\mathbf Q(\zeta_{13})^+$ | 6 | $152/39$ | 3 |

* **The cubic $x^3-6x-2$.** It has discriminant 756, and $\mathcal O_F=\mathbb Z[\alpha]$ by Eisenstein at 2 and Dedekind at 3 and 7. The primes factor as $2=\mathfrak p^3$, $3=\mathfrak p^3$, $7=\mathfrak p\mathfrak q^2$. Siegel's restriction of $E_2$ to the diagonal lies in $M_6(\mathrm{SL}_2(\mathbf Z))=\mathbf CE_6$. This gives
  $$
  \zeta_F(-1)=-\tfrac1{63}\sum_{\nu\in\mathfrak d^{-1},\,\nu\gg0,\,\mathrm{tr}\,\nu=1}\sigma_1(\nu\mathfrak d)=-\tfrac{273}{63}=-\tfrac{13}3 .
  $$
  The sum has 14 terms, with ideal divisor sums computed from prime factorizations. The same routine gives $-1/21$ for $\mathbf Q(\zeta_7)^+$. The Euler product through the functional equation gives $-4.3333335$. Hence $2^3/\zeta_F(-1)=-24/13$, and $E_2$ normalized is $\equiv1\pmod 8$.

**By reference.**
* **Real quadratic fields.** $v_2(\zeta(1-w))=-1-v_2(w)$ by von Staudt, so it tends to $-\infty$ as $w\to0$ 2-adically. Meanwhile $L(1-w,\chi_D)\to L_2(1,\chi_D)/(1-\chi_D(2)/2)$, by Kummer continuity of the 2-adic $L$-function. The limit is nonzero because $L_2(1,\chi_D)$ is a nonzero multiple of $\log_2\varepsilon$ (Leopoldt's 2-adic class number formula; Washington, *Cyclotomic Fields*, §5.5). So $(E_F)$ holds for **every** real quadratic field. Check [B] sees the stabilization $v_2(L(1-w,\chi_D))=8$ for $D=508,645$.
* **Abelian fields.** The same argument works for every abelian totally real $F$, with Brumer's theorem (*Mathematika* 14, 1967) giving $L_2(1,\chi)\ne0$ for every even $\chi\ne1$.
* **General $F$.** Leopoldt's conjecture at 2 implies $(E_F)$, by Colmez's residue formula (*Invent. Math.* 91, 1988). We have not re-checked these references at $p=2$. The theorem uses them only in the words "every real quadratic" and "every abelian".

## 3. Corollary C: regular ends, and the scope of §123

Let $r=\iota_{\rm prin}\circ\mathrm{ad}\,\rho_f$ be the principal witness of a non-CM $f$ of parallel weight $k$, with $n=k-1$. As for $f$, the forms $b$ below enter the manuscripts through their reciprocity inputs (G). These remain conditional.

* **Solvable residual image.** Theorem 3(a) of the earlier note applies: after a solvable tower $t=o$, with end $\mathbf1\oplus B_9$.
* **Nonsolvable residual image.** Apply Theorem A with $j=3$, and choose $u$ with $uw\notin\{n,2n\}$. For even $k$, $u\le2$ suffices; $u=k$ always works (check [E]).

Then set
$$
\varphi=(\mathrm{Sym}^2\rho_b\otimes\det{}^{-1})\oplus(\mathrm{Sym}^6\rho_f\otimes\det{}^{-3}),
$$
with $D_5$ labels $(n+uw,\,3n,\,2n,\,n,\,0)$.

* **(E1) regularity.** It is regular at every embedding, since the labels are parallel and $n+uw\notin\{n,2n,3n\}$.
* **(E2) shape.** The summands are irreducible on the compact kernel, because the images are dense and $b$, $f$ are non-CM. They are inequivalent, because the dimensions differ. The joint closure is $\mathrm{PGL}_2\times\mathrm{PGL}_2$, since a graph would force $\mathrm{ad}\,\rho_b\simeq\mathrm{ad}\,\rho_f$, which the weights forbid.
* **(E3) residual class.** The semisimplified reductions are $[\mathrm{Sym}^2\bar\rho_f^{(3)}\otimes\det^{-1}]=U_3$ and $[\mathrm{Sym}^6\bar\rho_f\otimes\det^{-3}]=V_7$. These depend only on $\bar\rho^{\rm ss}$, and the Frobenius twist commutes with $\mathrm{Sym}$ and $\det$.
* **One-position situation ([§116 preamble][S116]).**
  * $J$ is the image of $\mathrm{SL}_2\times\mathrm{SL}_2$. It is connected semisimple and contains a $D_5$-regular cocharacter.
  * $Z_H(J)=Z(H)$. In $\mathrm{SO}_{10}$ the centralizer is $\{(\epsilon_1,\epsilon_2):\epsilon_1\epsilon_2=1\}=\{\pm1\}$, whose preimage is $Z(\mathrm{Spin}_{10})$.
  * The minuscule representations determine the embedding. The vector determines it up to $\mathrm O_{10}$-conjugacy, the odd summands upgrade this to $\mathrm{SO}_{10}$, and connectedness lifts it to $\mathrm{Spin}_{10}$.
  * $\mathfrak{so}_{10}|_{J}=(3,1)\oplus(1,3)\oplus(1,7)\oplus(1,11)\oplus(3,7)$ has no invariant line (check [G]).

  These are the same verifications as for the printed end $x=A_3(a^{[g]})\oplus B_7$. That end has the **same** $J$ and the same embedding; only its seven is residually trivial.

| Step for $\varphi$ | Source | Status |
|---|---|---|
| preparation over a common tower | [Lemma 123.9][L1239], "for each input" | printed lemma, applies |
| pinned multiplicity one | [Prop 123.10][P12310], XXII Prop 224.2 | printed proposition, applies |
| one-position conditions | [§116 preamble][S116], [Lemma 116.1][L1161] | printed, conditions checked above |
| signed rank at the end | [Thm 116.3][T1163] under [Hyp 96.2][H962], [98.1][H981], [116.2][H1162] | **instance** of printed hypotheses, which are stated for any one-position end |
| equal-class transport (T1) | [Thm 117.2][T1172] on "the indicated diagram" | **instance** of its printed hypotheses on a diagram the paper does not list |
| Hyp 123.12(1) | scoped to "the six classes, their sums and the auxiliary tuples of Prop 123.14" ([l. 90227][H12312]) | **extension** of its stated scope |
| Hyp 65.1(1) | names the ends at $o,2o,x,y,q$ | **extension**, except when $t=o$, where it is an instance |
| $E_6$-Levi (T2) | Hyp 65.1(2), Thm 118.7 | unchanged, instance |

So Corollary C removes item (3) and the $D_{10}$/$D_{15}$ inputs at the cost of a new end in a printed schema. It does not prove (T1) or (T2).

## 4. Correction: ramified dyadic places

The earlier note said that only residue degrees enter. This is wrong at ramified places; §4 there is now corrected. For each dyadic $v$, what enters is the set of permutations of the $[F_v:\mathbf Q_2]$ embeddings through $v$ realized by elements with $\nu=j$. This set is a coset of the image of inertia (check [C]).

* **$\mathbf Q(\sqrt2)$** ($e=2$, $f=1$). $\mathbf Q_2(\sqrt2)$ is disjoint from $\mathbf Q_2^{\rm ur}$, so every $\nu$ occurs with both permutations. Choosing the swap, the labels $(1,5)$ give a regular natural lift, as over $\mathbf Q(\sqrt5)$.
* **$x^3-6x-2$** ($e=3$, $f=1$). The polynomial is Eisenstein, and $\mathrm{disc}=4\cdot189$ with $189\equiv5\pmod 8$. So the normal closure of $F_v$ is $F_v(\sqrt5)$, of group $S_3$, with inertia $A_3$. Odd $\nu$, in particular $\nu=3$, acts by transpositions, each fixing one embedding. So the type-(i) natural lift is **singular for every label pattern**. A 3-cycle (even $\nu$) would allow $(1,3,5)$, but that needs the residual class to be stable under an odd power of $\varphi$.

So over $x^3-6x-2$, Corollary C is the only route known here for parallel weight.

## 5. What remains

**Non-parallel weights.** With $v=(k_0\mathbf1-k)/2\ge0$ and Shimura's $C$, the same computation as in §1 gives
$$
C(\mathfrak m,fH)=C(\mathfrak m,f)\,c_\lambda(0,H)+\sum_{\xi_1+\xi_2=\xi}(\xi/\xi_1)^{v}\,C(\mathfrak m_1,f)\,C(\mathfrak m_2,H).
$$
When $\xi_1$ is divisible by dyadic primes, $(\xi/\xi_1)^v$ has 2-adic denominators. So Theorem A extends verbatim to non-parallel $f$ once the following holds:

**(N-int)** $\xi_1^{-v}C((\xi_1)t_\lambda^{-1},f^\sigma)$ is $\lambda$-integral for all $\xi_1\in t_\lambda$ with $\xi_1\gg0$.

This is the 2-adic integrality of geometric $q$-expansions. It is expected from Katz–Hida theory, but we have not verified it at $p=2$, especially for ramified 2. It is the **first missing input** for the shift in full generality. It is needed exactly when the natural twisted lift fails and the residual image is nonsolvable: for example weight $(2,4)$ over $\mathbf Q(\sqrt5)$, whose labels $(1,3)$ collide, and every non-parallel weight over $x^3-6x-2$.

**Fields.** $(E_F)$ beyond abelian fields needs Leopoldt at 2, or a direct computation as done for $x^3-6x-2$.

**F₄.** (T1) and then (T2), unchanged from the earlier note.

## 6. Reproducible check

Run `python3 -I check_f4_hilbert_shift.py` in this directory. It uses the standard library only, takes about 8 s, and performs 7,459 checks:

* [A] Siegel–Zagier against generalized Bernoulli numbers for all $D<1000$; the $E_2$ constants 120 and 48;
* [B] $(E_F)$ for the 302 quadratic fields, with the minimal-$w$ histogram and the 2-adic stabilization at $D=508,645$; exact abelian zeta values; the exact Siegel sum for $x^3-6x-2$, the Dedekind and Eisenstein verifications, and the Euler-product cross-check;
* [C] the ramified tests for $\mathbf Q(\sqrt2)$ and $x^3-6x-2$;
* [D] label direction in $\mathbf Q(\zeta_7)$;
* [E] $D_5$ regularity of the shifted ends;
* [F] the mod-2 Hecke compatibility, and the $d=1$ model $\Delta E_4\equiv\Delta\pmod{16}$;
* [G] the one-position branching for $(3,1)\oplus(1,7)$.

[repo]: https://github.com/openai/math/tree/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026
[H651]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L52107-L52135
[P1235]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L89594-L89683
[L1238]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L89839-L89878
[TW3]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L89846-L89852
[L1239]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L89905-L90021
[P12310]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L90023-L90168
[H12312]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L90227-L90254
[S116]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L79472-L79502
[L1161]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L79503-L79514
[H1162]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L79582-L79616
[T1163]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L79618-L79632
[T1172]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L79783-L79819
[H962]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L69662-L69678
[H981]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L69851-L69878
[C1]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L10113
[C2]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L11815
[DK]: https://arxiv.org/abs/2010.00650
[HIR]: https://arxiv.org/abs/1707.01318
[RT]: https://arxiv.org/abs/1102.1864
[DS]: http://www.numdam.org/item/ASENS_1974_4_7_4_507_0/
