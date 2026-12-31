# Referee note on the signed-depth-tail evaluation of the quadratic $1+2+1$ integral

**Subject.** This note referees [WHITEHOUSE-QUADRATIC-SHELLS.md](WHITEHOUSE-QUADRATIC-SHELLS.md) at 7553ba5 (“the note”). The note proposes a direct evaluation of the twisted weighted integral in the unramified quadratic $1+2+1$ case. That evaluation is meant to replace [Whitehouse §7.2, pp. 397–403](https://numdam.org/item/AST_2005__302__291_0.pdf#page=108), which my earlier report ([WHITEHOUSE-REFEREE.md at cebc492](https://github.com/jawest/langlands-atg/blob/cebc4920c3d93495025ac8a0f6085df489973fb7/research/reductive-reciprocity/WHITEHOUSE-REFEREE.md), §7) left as hypothesis (H).

**Method.** I re-derived every step from the definitions without assuming the expected $2:1$ ratio. The new integrals were computed by a method that never uses the closed shell sum. Checks: [`checks/check_whitehouse_shells_referee.py`](checks/check_whitehouse_shells_referee.py), standard library only. The full mode runs 65 checks in about 4 minutes; `--quick` runs 48 checks in 16 s.

**Scope.** Nothing here concerns the other Levi pairs, global stabilization, Lean or the meter.

## 0. Verdict

1. **The argument is correct.** For every integral, strongly regular representative of p. 396 and every odd $q$, **including $q=3$**,
   $$(-1)^h\bigl(r^G_M(\gamma\alpha)-r^G_M(\gamma'\alpha)\bigr)=R_q(m)+2R_{q^2}(t).$$
   This is exactly the sum of the two displays on p. 397, so it replaces §7.2 for these representatives. In particular it removes Whitehouse’s restriction $q>3$ (p. 398) and his appeal to Remark 5.9.
2. **No mathematical error was found.** There are two expository gaps, both closed here:
   * (a) The “mass one” sentence of §1 has to mean $\mathrm{vol}(M_\gamma(F)_c)=1$ in the measure matched to $M'$. That is a computation (kernel 4, index 4); it does not follow from the norm-one factor alone.
   * (b) The pairing argument for the signed tails in §4 is only sketched, and the note’s Python checks finitely many cases, outside the regime $h=m=0$. §2 below gives a complete proof for all $q$, $h$ and $k$.
3. **New independent tests agree exactly.** These are classes with $h=2,3$ at $q=3,5,7$:
   * $m<h$, $m=h$ and $m>h$;
   * $h=m=0<t$, up to $t=3$;
   * $h>0=m$;
   * a unit rescaling of the middle block.

   They were computed by certified adaptive 5-adic integration of the twisted weighted integral from its definition. Two cases were also redone in a 5-dimensional mode with no closed-form step at all.
4. **The reduction to integral representatives holds** (§4). Every relevant strongly regular stable class in $\tilde M(F)$ is of one of two kinds:
   * it meets $M^0(\mathcal O)$ and is represented by an integral p. 396 representative or its primed partner;
   * or both sides vanish identically.

   Centralizers are connected. The transfer sign $(-1)^{v(b)}$ of p. 397 is correct for **all** relevant classes, integral or not: the parity of $v_E(\beta)$ is exactly what decides whether a class moves to the integral representative or to its primed partner.
5. **What this settles.** The strongly regular case of [Waldspurger II, Théorème 4.4, p. 100](https://webusers.imj-prg.fr/~jean-loup.waldspurger/stabilisationIIfinal.pdf#page=100) for this pair is proved directly, for every odd $p$, modulo the normalizations listed in §5. The smallest remaining gap is stated in §6.

## 1. Step-by-step audit

The notation is the note’s: $h=v(b)$, $m=v(c-d)$, $t=v_E(c\beta-d\bar\beta)$ with $v_E(\pi)=1$, $z=q^{-1}$, $R_Q(n)=n-\sum_{r\le n}Q^{-r}$.

**Strong regularity.** The twisted square has eigenvalues $c/d,\ d/c,\ \beta/\bar\beta,\ \bar\beta/\beta$, so the representative is strongly regular exactly when $c\ne\pm d$ and $ab\ne0$. Then $m$ and $t$ are finite.

| step | finding | evidence |
|---|---|---|
| Levi quotient mass per vertex (§1) | **Correct, but phrased loosely.** Let $S=\{l:\ l^{-1}\gamma\alpha(l)\in K_M\}$. Then $\int_{M_\gamma\backslash M}1_S\,I=\sum_{\text{orbits }O} I\cdot\lvert O\rvert/\mathrm{vol}(M_\gamma(F)_c)$, because the stabilizer of a lattice is $\mathcal O^\times\times(E^1\cap\mathrm{Stab})\times\mathcal O^\times$, of index $\lvert O\rvert$ in $M_\gamma(F)_c$. So each lattice has mass $1/\mathrm{vol}(M_\gamma(F)_c)$. Matching to $M'$ through $\xi(x,g,w)=[(\mathrm{diag}(xw,w/x),g)]$ gives kernel 4 and index 4, hence mass 1 | Part 4: residue computation for $q=3,5,7,11,13$; [Waldspurger I §2.4, pp. 28–29](https://webusers.imj-prg.fr/~jean-loup.waldspurger/stabilisationIfinal.pdf#page=28); [Waldspurger II §4.1, p. 97](https://webusers.imj-prg.fr/~jean-loup.waldspurger/stabilisationIIfinal.pdf#page=97) |
| one lattice per vertex; parity of $\gamma'$ | **Correct.** $\det C$ must be a unit, homothety changes the determinant valuation by $2\mathbf Z$, and $P=\mathrm{diag}(\pi,1)$ has odd determinant valuation. So $\gamma$ owns the even vertices and $\gamma'$ the odd ones. Fixed vertices number $1,(q+1)q^{j-1}$ up to distance $h$ and none beyond | Part 3: lattice enumeration in every case |
| determinant-unit rescaling | **Correct.** At a general vertex the Levi element is $K_M$-twisted-conjugate to $(c,\lambda A_j,d;e')$ with $\lambda=N(\kappa)^{-1}$ a unit. Then $B$ and $Q$ scale by $\lambda$ and no valuation changes. Ad of a common scalar is trivial, so only $C_0=c/d$ enters | Part 1 uses random unit $\lambda$; Part 3 case with $\lambda=2$ gives 68/25, the same as $\lambda=1$ |
| twisted signs with the printed $J$ | **Correct.** $r=C_0y^tKT^{-1}-x$, $s=TKx^t-y$, $H=(C_0-1)Z-C_0xy-xs$, with $K$ the middle block of $J$ (p. 297) | Part 1: exact check in 60 random rational cases |
| $B$, $Q$, the quadratic depth law | **Correct.** $B=C_0\,\mathrm{adj}T-T$ commutes with $T$; $u=xB=rT+C_0s^tK$; $Q(xB)=\det B\,Q(x)$. Also $\det B=\lambda^2N(C_0\beta-\bar\beta)$, so $v(\det B)=2t$. Finally $vQ_j(y)=h-j+2\min(v(y_2),j+v(y_1))$, with no cancellation because $D$ is a nonsquare unit | Part 1: exact checks; the depth law by **enumeration of $(\mathbf Z/q^N)^2$** for $q=3,5,7$ |
| absolute Jacobian | **Correct.** $(x,y,Z)\mapsto(u,s,H)$ is triangular with Jacobian exactly $\lvert\det B\rvert\,\lvert C_0-1\rvert$. Further, $\lvert\det\partial(r,s)/\partial(x,y)\rvert=\lvert\det B/\det T\rvert$ exactly and $\lvert\det T\rvert=1$, so this equals $\lvert\det(1-\theta)\vert_{\mathfrak n}\rvert$, which cancels the radical part of $\lvert D_G\rvert^{1/2}$ | Part 1; earlier report, discriminant check from 17×17 characteristic polynomials |
| two minor distributions (§2) | **Correct.** $\max(1,\lvert x\rvert,\lvert W-xs\rvert)=\max(1,\lvert x\rvert,\lvert W\rvert)$ because $s$ is integral, and $\max(1,\lvert y\rvert)=\max(1,\lvert x\rvert)$. Conditionally on $(u,s)$, $H$ is uniform and $\lvert C_0\rvert=1$, so $L_1$ and $L_2$ are equidistributed. Only expectations are used, so independence is not needed. The conditional distribution function of the note is right in both ranges of $\ell$ | algebra, Part 1 (minors identity) |
| change of variables on both sides of $m$ (§3) | **Correct.** For $\ell<m$: if $\lvert x\rvert\le q^\ell$ and $vQ(x)\ge0$, the scalar part of $xB$ has valuation at least $m-\ell>0$ and the off-diagonal part at least $(h-j)/2\ge0$, so $x$ lies in the support. For $\ell\ge m$: $vQ(u)\ge 2t+m-\ell$ forces $v(u\,\mathrm{adj}B)\ge\min(m,i+d_u)\ge2t-\ell$, using $t\le m\le\ell$ when $h>0$. When $h=0$, $vQ=2\min v(x_i)$ and $m+\ell\ge0$ suffice. Hence $P(\ell)=q^{3\ell-m-2t}F(2\ell)$ for $\ell<m$ and $F(2t+m-\ell)$ for $\ell\ge m$ | algebra; Part 3 |

## 2. Proof of the signed-tail identities, for all $q$, $h$ and $k$

**Setup.** Put $i=h-j$. From $F_j(k)=z^{[s]_++[s-j]_+}$ with $s=\lceil(k-i)/2\rceil$ (Part 1 checks this law by enumeration) and $p_j=(-1)^{h+j}q^{-h}n_j$:
$$
F(k)=\sum_{i=0}^h(-1)^ic_iz^{e_i},\qquad c_i=\begin{cases}1+z&i<h\\1&i=h\end{cases},\qquad
e_i=i+u_i+v_i,
$$
where $u_i=[\lceil(k-i)/2\rceil]_+$ and $v_i=[\lceil(k+i)/2\rceil-h]_+$. Write $A_r=(1+z)z^{-r}-z$, so $A_0=1$.

**Claim.** For all $h\ge0$ and $r\ge1$: $F(2r-1)=z^{2r}$ and $F(2r)=z^{2r}A_{\min(r,h)}$.

**Pairing lemma.** If $k-i$ is odd and $k-i\ge1$, then $u_{i+1}=u_i-1$ and $v_{i+1}=v_i$, so $e_{i+1}=e_i$. The pair $(i,i+1)$ therefore contributes $(-1)^i(c_i-c_{i+1})z^{e_i}$. This is $0$ if $i+1<h$, and $(-1)^iz^{1+e_i}$ if $i+1=h$.

**Case $k\le h$.** For $i\ge k$, both $u_i$ and $v_i$ vanish, so $e_i=i$. Since $(1+z)(-z)^i=(-z)^i-(-z)^{i+1}$, those terms telescope to $(-z)^k$. For $i<k$ we have $v_i=0$ and the pairs cancel, leaving:
* for $k=2r-1$: the term $i=2r-2$, which is $(1+z)z^{2r-1}$, so $F=(1+z)z^{2r-1}-z^{2r-1}=z^{2r}$;
* for $k=2r$: the terms $i=0$ and $i=2r-1$, which are $(1+z)z^r$ and $-(1+z)z^{2r}$, so $F=(1+z)z^r-z^{2r+1}=z^{2r}A_r$. Here $r\le h$, so $A_r=A_{\min(r,h)}$.

**Case $k>h\ge1$.** Every $u_i\ge1$, so all pairs cancel except at the ends.
* $k$ odd, $h$ odd: the boundary pair gives $z^{1+e_{h-1}}$ with $e_{h-1}=(h-1)+\tfrac{k-h+2}2+\tfrac{k-h}2=k$.
* $k$ odd, $h$ even: the unpaired top term is $z^{e_h}$ with $e_h=h+2\lceil\tfrac{k-h}2\rceil=k+1$.

Both give $z^{k+1}=z^{2r}$.
* $k=2r$ even: the term $i=0$ is unpaired with $e_0=\max(r,2r-h)$.
* The top contributes $-z^{2r+1}$, from the boundary pair if $h$ is even and from the unpaired $g_h$ if $h$ is odd.

So $F=(1+z)z^{\max(r,2r-h)}-z^{2r+1}=z^{2r}A_{\min(r,h)}$.

**Case $h=0$.** Here $F(k)=z^{2\lceil k/2\rceil}$, which is the claim with $A_0=1$. $\square$

**Depth sum.** With $\sum_jp_j=1$,
$$\sum_{\ell\ge0}\bigl(1-P(\ell)\bigr)=m-\sum_{\ell=0}^{m-1}z^{m+2t-\ell}A_{\min(\ell,h)}+\sum_{k=1}^{2t}\bigl(1-F(k)\bigr).$$

* **$m>0$.** Then $t=\min(h,m)$, and the last sum equals $2t-\sum_{r\le t}z^{2r}(1+A_r)$. So it suffices to prove
  $$\Lambda_m:=\sum_{\ell<m}z^{m+2t-\ell}A_{\min(\ell,h)}=S_m-C_t,\qquad S_n=\sum_{i=1}^nz^i,\quad C_t=\sum_{r=1}^tz^{2r}(A_r-1).$$
  * If $m\le h$, then $t=m$. The difference of the two sides factors as
    $$(1-z^m)\Bigl[(1+z)\textstyle\sum_{r\le m}z^{2r}-(1+z^m)zS_m\Bigr],$$
    and the bracket vanishes because both terms equal $zS_{2m}$.
  * If $m>h$, then $t=h$, and $\Lambda_{m+1}=z\Lambda_m+z^{2h+1}A_h$ while $S_{m+1}=z+zS_m$. The step reduces to $(1-z)C_h=z-(1+z)z^{h+1}+z^{2h+2}$, which holds identically, and the base case $m=h$ is the previous case.
* **$m=0<h$.** Then $t=0$ and both sides are $0$.
* **$h=m=0$ with $t$ arbitrary.** The sum is $\sum_{k=1}^{2t}(1-z^{2\lceil k/2\rceil})=2R_{q^2}(t)$.

In every case the total is $R_q(m)+2R_{q^2}(t)$. $\square$

Part 2 cross-checks both statements from the definition of $F$ for $q=3,5,7,9,11,25$ and $h\le18$. This includes the exceptional regime and $q=3$.

## 3. Independent tests

The LHS in Part 3 comes from: per-lattice Levi mass 1; the vertex counts by lattice enumeration; and the integral over $N(\mathbf Z_p)$ of the weight of [Lemma 4.5, pp. 310–311](https://numdam.org/item/AST_2005__302__291_0.pdf#page=22), pulled back by $\varphi^{-1}$ and integrated by certified adaptive subdivision with exact Taylor bounds. In the 4-dimensional mode the central coordinate is averaged over a ball in closed form; in the 5-dimensional mode there is no closed-form step at all. None of this uses $F$, the tails, or the shell sum.

| $q$ | class | $(h,m,t)$ | LHS | $R_q(m)+2R_{q^2}(t)$ |
|---|---|---|---:|---:|
| 3 | $\beta=1+9\sqrt2$, $c=1+3$ (both modes) | (2,1,1) | 22/9 | 22/9 |
| 3 | $\beta=1+9\sqrt2$, $c=1+9$ | (2,2,2) | 430/81 | 430/81 |
| 3 | $\beta=1+9\sqrt2$, $c=1+27$ | (2,3,2) | 508/81 | 508/81 |
| 3 | $\beta=1+27\sqrt2$, $c=1+3$ | (3,1,1) | 22/9 | 22/9 |
| 3 | $\beta=1+27\sqrt2$, $c=1+81$ | (3,4,3) | 6748/729 | 6748/729 |
| 3 | $\beta=9+\sqrt2$, $c=-1+27$ | (0,0,2) | 304/81 | 304/81 |
| 3 | $\beta=27+\sqrt2$, $c=-1+81$ | (0,0,3) | 4192/729 | 4192/729 |
| 3 | $\beta=1+9\sqrt2$, $c=2$ | (2,0,0) | 0 | 0 |
| 3 | $\beta=1+3\sqrt2$, $c=1+3$ / $c=1+9$ (the latter in both modes) | (1,1,1) / (1,2,1) | 22/9, 10/3 | 22/9, 10/3 |
| 5 | $\beta=1+25\sqrt2$, $c=1+5$; also with middle ×2, and $c=12,d=2,a=3$ | (2,1,1) | 68/25 | 68/25 |
| 5 | $\beta=1+25\sqrt2$, $c=1+25$ / $c=1+125$ | (2,2,2) / (2,3,2) | 3548/625, 4168/625 | same |
| 5 | $\beta=1+5\sqrt2$, $c=-1+5$ | (1,0,0) | 0 | 0 |
| 7 | $\beta=1+49\sqrt3$, $c=1+7$ | (2,1,1) | 138/49 | 138/49 |
| 7 | $\beta=7+\sqrt3$, $c=-1+49$ | (0,0,1) | 96/49 | 96/49 |

Every class is checked to be strongly regular, both by $c\ne\pm d$, $ab\ne0$ and by a twisted-centralizer dimension of 3.

## 4. From arbitrary relevant strongly regular classes to integral representatives

Throughout, $\gamma=(c,A,d;e)\in M^0(F)$ with twisted conjugation $(x,g,y,w)\colon\ \gamma\mapsto\bigl(c/(xy),\ g^{-1}Ag/\det g,\ d/(xy),\ e\,xy\det g\bigr)$ (p. 396).

**(R1) Relevance gives the p. 396 form.** If the stable class of $\gamma$ transfers to the unramified $M'=\mathrm{GL}_1\times\mathrm{Res}_{E/F}\mathrm{GL}_1$, then the twisted centralizer $(x,g,x^{-1},w)$, with $g\in\mathrm{Cent}(A)$ and $\det g=1$, must be isogenous to $M'$. So $F[A]\simeq E$, and conjugating by $(1,g,1,1)$ puts $A$ in the form $\begin{psmallmatrix}a&bD\\b&a\end{psmallmatrix}$ with $c,d,e\in F^\times$ and $\beta\in E^\times$. Split or ramified $F[A]$ belong to other data.

The stable class consists of the classes of $\gamma$ and $\gamma'=(c,P^{-1}AP,d;e)$. This is because $H^1(F,T^\theta)=H^1(F,E^1)=F^\times/NE^\times$ has order 2, $H^1(F,M^0)=1$, and $\det P$ has odd valuation while $\det$ on $\mathrm{Cent}(A)$ is the norm.

**(R2) Connected centralizers.** If $\gamma$ is strongly regular, the twisted square is regular semisimple in $\mathrm{GL}_4$. So $Z_{G^0}(\gamma\alpha)\subset T=\mathrm{Cent}((\gamma\alpha)^2)$, and on $T$ the twist acts as $\alpha$. Hence
$Z_{G^0}(\gamma\alpha)=Z_{M^0}(\gamma\alpha)=T^\theta=\{(x,y,y^{-1},x^{-1};w)\}$, which is connected.

It follows that $[Z_G(\gamma;F):G_\gamma(F)]=1$, and $G_\gamma=M_\gamma$ is the integration torus in both Whitehouse’s appendix (p. 434) and Waldspurger I §2.4. Also $d(\theta^*)=\lvert4\rvert=1$ for odd $p$.

**(R3) The support criterion.** The characters $c/d$ and $c\,d\,e^2\det A=c\,d\,e^2N(\beta)$ are invariant under twisted conjugation; together they span $X(M')_F$.
* If either has non-unit absolute value, three things happen. No element of the class lies in $K_M$. The left side vanishes, because $x=lnk$ with $x^{-1}\gamma\alpha(x)\in K$ forces $l^{-1}\gamma\alpha(l)\in P\cap K$, hence in $K_M$. And both rank-one integrals vanish: the eigenvalue ratio of $N(\gamma\alpha)$, or $\det$ or $\det\times N$, is not a unit, so no $G_i$-conjugate lies in $K_i$. **The vanishing is simultaneous.**
* Otherwise $\lvert c\rvert=\lvert d\rvert$ and $v(c)+v(d)+2v(e)+2v_E(\beta)=0$. Take $(x,y,w)=(\pi^{v(c)},1,1)$ and
  * $g=\pi^{v_E(\beta)/2}I$ when $v_E(\beta)$ is even, or
  * $g=\pi^{(v_E(\beta)-1)/2}\mathrm{diag}(\pi,1)$ when it is odd.

  This moves $\gamma$ to $(c',A'',d';e')$ or to $(c',P^{-1}A''P,d';e')$ respectively, with $c',d',e'$ units and $A''$ the p. 396 matrix of the unit $\beta''=\beta/\pi^{v_E(\beta)}$. **A scalar $g$ alone cannot do this when $v_E(\beta)$ is odd**, because it shifts $v_E$ by an even amount; the parity flip is forced.

  The invariants shift consistently: $h''=v(b)-v_E(\beta)$, $m''=m-v(c)$, $t''=t-v(c)-v_E(\beta)$.

**(R4) Exact transfer sign.** For the integral representative, $\Delta=(-1)^{h''}$ on $\gamma_0$ and $-(-1)^{h''}$ on $\gamma_0'$. The ratio comes from the bifactor of [Waldspurger I §2.2, pp. 23–27](https://webusers.imj-prg.fr/~jean-loup.waldspurger/stabilisationIfinal.pdf#page=23) (the endoscopic character on $H^1(F,T^\theta)=\mathbf Z/2$). The absolute sign is then forced by the unit fundamental lemma for the $K$-normalized factor ([Waldspurger I §6.3, pp. 132–137, and §6.4, p. 137](https://webusers.imj-prg.fr/~jean-loup.waldspurger/stabilisationIfinal.pdf#page=132)): the tree count gives $\Delta(\gamma_0)(-1)^{h''}q^{-h''}q^{h''}=1$. When $h''=0$ the class $\gamma_0'$ has no support, so no ratio is needed.

  Transporting by (R3) gives $\Delta(N(\gamma\alpha),\gamma)=(-1)^{h''+v_E(\beta)}=(-1)^{v(b)}$ for **every** relevant class. This is Whitehouse’s formula on p. 397, now confirmed without assuming $\gamma$ integral.

**(R5) Assembly.** Both sides are invariant under rational twisted conjugation: weighted orbital integrals are $M(F)$-invariant, and $N(\gamma\alpha)$ depends only on the stable class. So Prop. 7.1 for arbitrary relevant strongly regular $\gamma$ follows from the integral case together with (R3)–(R4), with the same sign $(-1)^{v(b)}$.

Part 4 checks (R3) and (R4) on 200 random classes. It checks invariance of the characters, the explicit representative and its parity, the sign identity $(-1)^{v(b)}=(-1)^{h''}(-1)^{\mathrm{parity}}$, the shifted invariants, and non-unit character values off support.

## 5. What this settles for Waldspurger II §4.3–4.4, and what remains

**Settled.** Fix the pair $(\tilde M,\mathbf M')$ = (unramified quadratic $1+2+1$ datum) and a strongly $\tilde G$-regular $\delta'$. On the twisted side,
$r^{\tilde G}_{\tilde M}(\mathrm{transfert}(\delta'),\tilde K)=(-1)^{v(b)}(r(\gamma\alpha)-r(\gamma'\alpha))$. This uses (R2), (R4), $d(\theta^*)=1$ and the matched compact volume 1. By §§1–4 it equals $R_q(m)+2R_{q^2}(t)$.

The endoscopic side of II §4.3(1) is $\sum_{\tilde s}i_{\tilde M'}(\tilde G,\tilde G'(\tilde s))\,s^{G'(\tilde s)}_{M'}$. It equals $2\cdot1\cdot r^{G_1}+2\cdot\tfrac12\cdot r^{G_2}=2R_{q^2}(t)+R_q(m)$, by the coefficients ([II §1.12, pp. 39–40](https://webusers.imj-prg.fr/~jean-loup.waldspurger/stabilisationIIfinal.pdf#page=39); earlier report Part A), the absence of stable subtraction ([II §4.2(4), p. 99](https://webusers.imj-prg.fr/~jean-loup.waldspurger/stabilisationIIfinal.pdf#page=99)), and the rank-one integrals with the transported measure (earlier report Part B).

So the strongly regular case of Théorème 4.4 for this pair holds **for every odd $p$**. It does not use [15, théorème 3.8], Ngô’s weighted results, Chaudouard–Laumon, or Whitehouse’s recurrences, which II §4.4 otherwise invokes. The ratio of the two endoscopic coefficients is now forced by the twisted side alone.

**Residual dependencies, smallest first.**
1. **The absolute sign of the §6.3-normalized factor on $\gamma_0'$ when $h''\ge1$.** It is obtained only through the unit fundamental lemma (W I §6.4, credited there to Ngô) together with the bifactor ratio. It is not obtained by evaluating the normalization of W I §6.3 (Hales’ $\mathcal D_{1,nr}$ characterization, p. 137) directly on these classes. Whitehouse’s own derivation from [KS99, Ch. 4] (p. 397) was not re-derived either. When $h''=0$ the sign is forced with no ratio.
2. **The transport convention.** $\mathcal A^{G'}_{M'}\simeq\mathcal A^{\tilde G}_{\tilde M}$ is read as induced by $\xi_{T,T'}$ ([I §4.17, proof, p. 93](https://webusers.imj-prg.fr/~jean-loup.waldspurger/stabilisationIfinal.pdf#page=93)). Any other uniform normalization would multiply the endoscopic side by a constant $\kappa$, and the identity above forces $\kappa=1$.
3. **Torsor and auxiliary data.** $G_1$ and $G_2$ have simply connected derived groups, so $G'_1=G'$ is allowed (I §6.3(1)). Identifying $\tilde G'(\tilde s)(F)$ with $G'(F)$ by a point of $\tilde K'(\tilde s)$ is taken as in the earlier report and not re-proved.
4. **Not settled at all.** The non-strongly-regular support of Théorème 4.4: the germ expansions of [II §§4.5–4.8, pp. 100–104](https://webusers.imj-prg.fr/~jean-loup.waldspurger/stabilisationIIfinal.pdf#page=100) need the other Levi pairs and Shalika germs. Also not settled: the other three Whitehouse pairs, and anything global.

## 6. Smallest remaining gap

For the strongly regular statement on this pair, everything is proved or computed except **one sign normalization**: that Waldspurger’s $\tilde K$-normalized transfer factor (I §6.3) equals $(-1)^{h}$ on integral quadratic classes with $h\ge1$, rather than its negative. This is currently inferred from the unit fundamental lemma plus the bifactor ratio. A direct evaluation of the §6.3 / Hales normalization on one class with $h=1$ would close it.

## 7. Reproducing

```
cd research/reductive-reciprocity/checks
python3 -I check_whitehouse_shells_referee.py           # 65 checks, ~4 min
python3 -I check_whitehouse_shells_referee.py --quick   # 48 checks, ~16 s
```

* **Part 1:** radical algebra with the printed $J$, and the depth law by enumeration.
* **Part 2:** tails and depth sums from the definition.
* **Part 3:** the twisted integral by certified adaptive integration, in 4-dimensional and 5-dimensional modes.
* **Part 4:** Levi mass at $q=3,\dots,13$, and the reduction lemmas (R3)–(R4) on random classes.
