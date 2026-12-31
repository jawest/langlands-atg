# Referee report: the split $1+2+1$ datum (Whitehouse §6) against Waldspurger II §4.3

**Scope.** Two items, both local:
1. An audit of [WHITEHOUSE-STRONG-REGULARITY.md](WHITEHOUSE-STRONG-REGULARITY.md) at 97465e9.
2. A comparison of [Whitehouse §6, Prop. 6.3, p. 380](https://numdam.org/item/AST_2005__302__291_0.pdf#page=91) with [Waldspurger II §§4.2–4.4, pp. 98–100](https://webusers.imj-prg.fr/~jean-loup.waldspurger/stabilisationIIfinal.pdf#page=98) for the split datum $M'=\mathrm{GL}_2\times\mathrm{GL}_1$ of the $1+2+1$ Levi of twisted $\mathrm{GL}_4\times\mathrm{GL}_1$.

There is no stabilization claim. The checks are in [`checks/check_whitehouse_split_middle.py`](checks/check_whitehouse_split_middle.py), standard library only: 97 checks in about 70 s, or 80 with `--quick` in about 6 s.

## 0. Verdict

* **The strong-regularity note is correct.** I could not break the determinant-one argument.
  * The twisted centralizer is $\{g\in\mathrm{SL}_4:\ g(\gamma J)g^t=\gamma J\}\times\mathrm{GL}_1$.
  * For $b\ne0$, $c\ne d$ and $(c+d,a)\ne(0,0)$ it is the connected torus $\mathbf G_m\times E^1\times\mathbf G_m$.
  * The two boundary examples give $16/9$ and $48/25$, in both the 4-dimensional and the 5-dimensional integration modes.
* **The note corrects three statements in my earlier reports, and I accept all three:**
  * [cebc492](https://github.com/jawest/langlands-atg/blob/cebc4920c3d93495025ac8a0f6085df489973fb7/research/reductive-reciprocity/WHITEHOUSE-REFEREE.md), §4.2: “$\beta=\sqrt2$ is not strongly regular” is **wrong**. That class has an abelian 3-dimensional centralizer, and its value is $48/25=2R_{25}(1)$.
  * [68c42ae](https://github.com/jawest/langlands-atg/blob/68c42ae7246be941a8fcbcecc77a75de1deb1e7a/research/reductive-reciprocity/WHITEHOUSE-SHELLS-REFEREE.md), §1: “strongly regular exactly when $c\ne\pm d$ and $ab\ne0$” is only a sufficient condition.
  * 68c42ae, §6: “a direct evaluation at one class with $h=1$ would close it” is **withdrawn**. The absolute sign is fixed separately at each depth, with the unweighted unit lemma as an explicit input. One depth does not determine the others.
* **Prop. 6.3 is Waldspurger’s identity for the split datum.** All of the following agree with Waldspurger’s definitions: the coefficient $2=2\cdot\iota_{M'}(G,\mathrm{GSp}_4)$; the connected stable subtraction $s^{\mathrm{GSp}_4}_{M'}=r^{\mathrm{GSp}_4}_{M'}-\tfrac12 r^{G''}_{M'}$; the transported weights; and the compact volumes for each type of centralizer.
* **Exact tests from definitions agree in all three regimes, with nonzero values in each.** There are 14 classes in all.
  * **Ramified elliptic:** with $\Delta_0=1$ the identity holds with compact volume $2$ and fails with volume $1$, in 3 nonzero cases. The volume $2$ itself comes from the kernel/index computation of §4. The unit identity and the weighted identity both see only the ratio $\Delta_0/\mathrm{vol}$ (see §4, corrected 2026-12-31).
  * **Unramified elliptic:** the §6 sum and the §7 signed difference recover $r(\gamma)$ and $r(\gamma')$ separately. They match the direct integrals in 5 classes.
* **No counterexample was found.**

## 1. The strong-regularity note

**The two planes.** Twisted conjugation by $(g,w)$ sends $(\gamma,e)$ to $(g^{-1}\gamma Jg^{-t}J^{-1},\ e\det g)$. So the centralizer is $\{g:\ g\Phi g^t=\Phi,\ \det g=1\}\times\mathrm{GL}_1$ with $\Phi=\gamma J$. With the printed $J$ (p. 297), $\Phi$ is block diagonal on the planes $(e_1,e_4)$ and $(e_2,e_3)$, with blocks $[[0,c],[-d,0]]$ and $AK$ (checked).

If $g$ preserves $\Phi$, then $g^t$ commutes with $\Phi^{-1}\Phi^t$, which is minus the inverse transpose of the twisted square. So $g$ preserves the plane decomposition as soon as the two planes’ spectra $\{c/d,d/c\}$ and $\{\beta/\bar\beta,\bar\beta/\beta\}$ are disjoint. Repeated eigenvalues **within** a plane do no harm. A norm-one element of $F$ is $\pm1$, so the spectra can meet only at $-1$, that is, only when $c=-d$ and $a=0$.

**Determinant one.** For each plane block $H$ the identity $HMKH^t=\det(H)\,(HMH^{-1})K$ holds (checked on random $2\times2$ matrices). So $\det(H)\,HMH^{-1}=M$. Taking traces: if $\operatorname{tr}M\ne0$ then $\det H=1$. Since $p$ is odd, $\operatorname{tr}A=2a$. The total determinant is 1, so the other block also has determinant 1, and both blocks commute with their regular $M_i$.

**Attempts to break it.**
* A degenerate plane form: impossible, since $M_i$ is invertible.
* A non-semisimple asymmetry operator: generalized eigenspaces are preserved all the same.
* Dropping the $\mathrm{GL}_1$ coordinate: that does break the argument. A determinant $-1$ isometry would survive on a trace-zero plane. The note says so itself.
* The excluded point $c=-d,\ a=0$: the script finds dimension 7 and a nonabelian centralizer. Here $\Phi$ is symmetric and the centralizer is $\mathrm{SO}_4\times\mathrm{GL}_1$.

For both boundary families the script finds an abelian 3-dimensional Lie algebra at $q=3$ and $q=5$. The group-level proof above supplies connectedness.

**Support and sign (note, lines 25–36).**
* The support reduction is the same as R3 of 68c42ae.
* The sign argument is stated per depth, with the unweighted unit lemma ([W I §6.4, p. 137](https://webusers.imj-prg.fr/~jean-loup.waldspurger/stabilisationIfinal.pdf#page=137)) and the bifactor ratio as explicit inputs. That is correct, and it is the right way to state the dependency.
* W I §6.4 is itself stated under the hypothesis (Hyp) of W I §6.1, p. 130: $p>N(G)e_F+1$.

## 2. The split datum

| datum | source | value | check |
|---|---|---|---|
| $\widehat{M'}=Z_{\widehat M{}^0}(s_M\hat\alpha)^0$ with $s_M=\mathrm{diag}(1,1,1,\lambda_2)$ | p. 302 | $\mathrm{GL}_2\times\mathrm{GL}_1$; $Z(\widehat{M'})=Z(\widehat M{}^0)^{\hat\theta}$ | Part 2 |
| translations giving elliptic data | Lemma 3.4, p. 303 | $\lambda=\pm1$, target $\mathrm{GSp}_4$; $\lambda=\pm i,2$ are not elliptic | Part 2 |
| $i_{\tilde M'}(\tilde G,\mathrm{GSp}_4)$ ([W II §1.12, p. 39](https://webusers.imj-prg.fr/~jean-loup.waldspurger/stabilisationIIfinal.pdf#page=39)) | p. 303 prints 1 | numerator 1, denominator 1, so 1; total $2\cdot1=2$ | Part 2 |
| proper elliptic $s\in Z(\widehat M)/Z(\widehat G)$ for the Siegel Levi of $\mathrm{GSp}_4$ | Lemma 3.8, p. 305 | only $\mu=-1$, giving $G''=(\mathrm{GL}_2\times\mathrm{GL}_2)/\mathrm{GL}_1$ | Part 2 |
| $i_M(\mathrm{GSp}_4,G'')$ | p. 305 prints $\tfrac12$ | $Z(\widehat{G''})=\mathbf C^\times\times\mathbf Z/2$, index 2, so $\tfrac12$ | Part 2 |
| further subtraction inside $G''$ | — | none: a proper $s$ has centralizer $\widehat{M'}$, whose centre has rank 2 | Part 2 |

So [W II §4.2(4), p. 99](https://webusers.imj-prg.fr/~jean-loup.waldspurger/stabilisationIIfinal.pdf#page=99) gives $s^{\mathrm{GSp}_4}_{M'}=r^{\mathrm{GSp}_4}_{M'}-\tfrac12r^{G''}_{M'}$. W II §4.3(1) then makes the endoscopic side $2s^{\mathrm{GSp}_4}_{M'}=2r^{\mathrm{GSp}_4}_{M'}-r^{G''}_{M'}$, which is the right side of Prop. 6.3 as printed.

The transfer factor for this datum is constant on the stable class, because $\kappa$ is trivial: $\widehat{M'}$ is the full $\hat\theta$-fixed identity component. Its value is not assumed. It is forced at each class by the unweighted unit identity, used as an input (§4 below).

**Norm and elements.** Whitehouse’s $\mathrm{GSp}_4$ norm (p. 300 (1)) kills $(1-\theta)T$. It sends $(a,\mathrm{diag}(g_1,g_2),b;e)$ to $\mathrm{diag}(eag,\ eb\det g\cdot wg^{-t}w)$, the element of Prop. 6.3. The similitude $\lambda=e^2ab\det g$ multiplies the inverse transpose of $h=eag$, not of $g$: $\lambda\,w(eag)^{-t}w=eb\det g\cdot wg^{-t}w$. *(Corrected 2026-12-31: the earlier display wrote $e^2ab\det g\cdot wg^{-t}w$.)* It sends $\mu=(\mathrm{diag}(t,1,1,t^{-1});1)$ to $\mathrm{diag}(t,t,t^{-1},t^{-1})$. The $G''$ element $(\mathrm{diag}(1,b/a),eag)$ follows from p. 304.

## 3. Transported weights

* **The twisted side.** The measure satisfies $m([0,\mu])=1/\ln q$ (p. 381 and Lemma 4.4), so the weight is that of Lemma 4.5.
* **$\mathrm{GSp}_4$, Siegel Levi.** For the printed $J$ the Siegel radical is $X=\begin{psmallmatrix}x&y\\z&x\end{psmallmatrix}$ (persymmetric; checked); Whitehouse’s symmetric parametrization in Lemma 4.10 is the same up to coordinates. The Plücker norm of $(I\mid X)$ gives $\langle H_Q,\det h\rangle=\ln\max(1,\lvert x\rvert,\lvert y\rvert,\lvert z\rvert,\lvert x^2-yz\rvert)$, with similitude coordinate 0. Since $\langle N\mu,\det h\rangle=2$, we get $H_Q=\tfrac{L}{2}N\mu$, so
  $$v^{\mathrm{GSp}_4}(n_X)=\tfrac12\log_q\max(1,\lvert x\rvert,\lvert y\rvert,\lvert z\rvert,\lvert x^2-yz\rvert).$$
  This is Lemma 4.10 with $\mathrm{vol}(\mathfrak a^{\mathrm{GSp}_4}_P/\mathbf Z(\Delta_P^\vee))=\tfrac12\mathrm{vol}(\mathfrak a^G_P/\mathbf Z(\Delta_P^\vee))$ (p. 324, using the coroot $(2\chi_1-\chi_2)^\vee=\tfrac12\delta_{\chi_1}$ of p. 318).
* **$G''$.** The p. 325 map sends $N\mu$ to $(\mathrm{diag}(1,t^{-2}),tI)\sim(\mathrm{diag}(t,t^{-1}),I)$, the $\mathrm{GL}_2$ coroot of the first factor. So $v''=\log_q\max(1,\lvert x\rvert)$, and $r^{\mathrm{GL}_2}_T(\mathrm{diag}(1,b/a))=R_q(m)$ with $m=v(a-b)$. This agrees with p. 325: $\mathrm{vol}^{\mathrm{GSp}_4}=\tfrac12\mathrm{vol}^{G''}$.

## 4. Centralizers by type, compact volumes, and the Levi parts

The twisted centralizer $F^\times\times\mathrm{Cent}^1(A)\times F^\times$ is matched to the Siegel-Levi centralizer $\mathrm{Cent}(h)\times F^\times$ by $\xi(a,g,e)=(eag,e^2)$ ([W I §2.4](https://webusers.imj-prg.fr/~jean-loup.waldspurger/stabilisationIfinal.pdf#page=28)). Its kernel has order 4. Write $U=\mathcal O_F^\times$ and $U_E=\mathcal O_E^\times$. The image of the compact part is $\{(x,y):\ y\in U^2,\ N(x)\in U^2\}$, so the index is $2\cdot[N(U_E)U^2:U^2]$: $4$ when $N(U_E)=U$ (split or unramified), and $2$ when $N(U_E)\subset U^2$ (ramified). *(Corrected 2026-12-31: the earlier text wrote $2\cdot[U:N(U_E)U^2]$. The table and the script always used the right indices.)* This was computed at the residue level for $q=3,5,7,11$.

| type of $A$ | index | $\mathrm{vol}(M_\gamma(F)_c)$ | Whitehouse | rational classes | twisted lattices (mass $1/\mathrm{vol}$ each) | $\mathrm{GSp}_4$ lattice classes (mass 1 each) |
|---|---:|---:|---|---|---|---|
| split | 4 | 1 | p. 379 | 1 | $n_x\mathcal O^2$ with $\lvert x\rvert\le\lvert\alpha_1-\alpha_2\rvert^{-1}$ | the same set |
| unramified elliptic | 4 | 1 | p. 380 | $\gamma$, and $(a,\pi A,b,\pi^{-1}e)$ | even vertices; odd vertices | all fixed vertices |
| ramified elliptic | 2 | **2** | p. 379 | $\gamma$, and $(a,c^{-1}A,b,ce)$ with $c\notin N E^\times$ | even vertices for **each** class | $\varpi_E$-orbits, one per even vertex |

**Unit identity.** With the unweighted unit lemma for $(M,M')$ as an explicit input, a single constant $\Delta_0$ must satisfy
$\Delta_0\cdot(\text{twisted Levi mass})=(\text{Siegel-Levi orbital count})$ at each class. The table gives equality with $\Delta_0=1$ in every case, and the script checks it class by class. In the ramified case it reads $\Delta_0\cdot2\#\text{even}/\mathrm{vol}=\#\text{even}$, i.e. $\Delta_0/\mathrm{vol}=\tfrac12$.

**What the unit identity does not fix (corrected 2026-12-31).** The unit identity alone does **not** determine the volume. It is linear in $\Delta_0/\mathrm{vol}$, and so is the weighted identity of §5: rescaling $\Delta_0$ and $\mathrm{vol}$ by the same factor changes neither. The volume $2$ comes from the measure transport (kernel 4, index 2) above. Given that volume, the unit identity yields $\Delta_0=1$, consistent with the $\tilde K$-normalized factor taking values in roots of unity (W I §6.3). The test “fails with volume 1” in §5 holds with $\Delta_0=1$ kept fixed. It is a test of the ratio, not of the volume alone. Whitehouse also states that the two ramified classes have equal weighted integrals (p. 379); this holds in every ramified test.

## 5. Tests of Prop. 6.3 from definitions

**Methods.**
* Twisted side: the certified adaptive integrator of the earlier reports, run over every lattice of §4.
* $\mathrm{GSp}_4$ side: a separate 3-dimensional certified integral of the §3 weight, pulled back by $1-\mathrm{Ad}(\delta^{-1})$ on the Siegel radical.
* $G''$ side: $R_q(m)$ times the orbital count.

**Results.** The common factor $\lvert D(A)\rvert^{1/2}$ is removed. Here $D=2$ for unramified $E$, $\sqrt q$ for ramified $E$, $c=2$, $b=1$ for the outer coordinate, and $e=1$.

| $q$ | type | $A$, $a$ | LHS $=\sum_{\text{classes}}$ | $2\sum J$ | $R_q(m)\cdot N$ | RHS |
|---|---|---|---:|---:|---:|---:|
| 3 | split | $\mathrm{diag}(1,7)$, $a=4$ | 104/9 | 122/9 | $\tfrac23\cdot3$ | 104/9 |
| 5 | split | $\mathrm{diag}(1,6)$, $a=26$ | 84/5 | 128/5 | $\tfrac{44}{25}\cdot5$ | 84/5 |
| 3 | split | $\mathrm{diag}(1,10)$, $a=4$ | 18 | 24 | $\tfrac23\cdot9$ | 18 |
| 3 | unramified, $h=1,m=1$ | $1+3\sqrt2$, $a=4$ | 298/27 | 388/27 | $\tfrac23\cdot5$ | 298/27 |
| 3 | unramified, $h=2,m=2$ | $1+9\sqrt2$, $a=10$ | 59806/729 | 79084/729 | $\tfrac{14}9\cdot17$ | 59806/729 |
| 5 | unramified, $h=0,m=1$ | $1+\sqrt2$, $a=6$ | 4/5 | 8/5 | $\tfrac45\cdot1$ | 4/5 |
| 3 | unramified, $h=m=0<t=1$ | $3+\sqrt2$, $a=8$ | 16/9 | 16/9 | 0 | 16/9 |
| 5 | unramified, $h=m=0<t=1$ | $5+\sqrt2$, $a=24$ | 48/25 | 48/25 | 0 | 48/25 |
| 3 | ramified, $v(y)=0$ | $1+\sqrt3$, $a=4$ | 14/9 (28/9 if vol 1) | 20/9 | $\tfrac23\cdot1$ | 14/9 |
| 3 | ramified, $v(y)=1$ | $1+3\sqrt3$, $a=4$ | 230/27 (460/27 if vol 1) | 302/27 | $\tfrac23\cdot4$ | 230/27 |
| 5 | ramified, $v(y)=0$ | $1+\sqrt5$, $a=6$ | 44/25 (88/25 if vol 1) | 64/25 | $\tfrac45\cdot1$ | 44/25 |

Three further $m=0$ classes give $0=0$: split, unramified with $h=1$, and ramified with $a\equiv-b$. The two $h=m=0<t$ rows are the sharpest $\mathrm{GSp}_4$ tests: the $G''$ term vanishes, yet both sides are nonzero.

**Alternative normalizations fail** on every row where both terms are nonzero:
* $i_M(\mathrm{GSp}_4,G'')=1$;
* the $\mathrm{GSp}_4$ weight doubled, i.e. Whitehouse’s $\mathrm{vol}(\mathfrak a^{\mathrm{GSp}_4})$ taken equal to the twisted one;
* twisted coefficient 1.

## 6. Cross-check on the unramified elliptic locus

The §6 datum (trivial $\kappa$) and the §7 datum (nontrivial $\kappa$) involve the **same two rational classes** $\gamma,\gamma'$ and the same weighted integrals $r^G_M$. So
$$
S=r(\gamma)+r(\gamma')=\lvert D(A)\rvert^{1/2}\,\mathrm{RHS}_{6.3},\qquad
\Sigma^-=r(\gamma)-r(\gamma')=(-1)^h\bigl(R_q(m)+2R_{q^2}(t)\bigr).
$$
The second formula is the §7 evaluation proved in the shell note (68c42ae). Here $\lvert D(A)\rvert^{1/2}$ is the discriminant factor and $\Sigma^-$ the signed difference. *(Corrected 2026-12-31: both were previously written $D$.)* Solving gives a prediction for each class separately. Each prediction was compared with the direct lattice-by-lattice integral, without using any of Whitehouse’s labels:

| class | $r(\gamma)$ direct = $(S+\Sigma^-)/2$ | $r(\gamma')$ direct = $(S-\Sigma^-)/2$ |
|---|---:|---:|
| $q=3$, $h=1,m=1$ | 50/81 | 248/81 |
| $q=3$, $h=2,m=2$ | 47318/6561 | 12488/6561 |
| $q=5$, $h=0,m=1$ | 4/5 | 0 |
| $q=3$, $h=m=0<t=1$ | 16/9 | 0 |
| $q=3$, $h=1,m=0$ | 0 | 0 |

This confirms three things at once: the $\kappa$-signs $(-1)^h$ and $(-1)^{h+1}$ on the two classes; the trivial factor for the split datum; and the absence of any compensating label error in either section on this locus.

## 7. Hypotheses outside finitely many places, and the first unresolved step

**Published route (all but finitely many places).** Take $v$ finite with $G$, $\tilde K$ and the data unramified, so that W I §6.1 (1)–(4) hold, and with (Hyp): $p>N(G)e_F+1$, where $N(G)$ is defined in Hales [20, §4.3] of W I. Then [W II, Théorème 4.4, p. 100](https://webusers.imj-prg.fr/~jean-loup.waldspurger/stabilisationIIfinal.pdf#page=100) gives the twisted weighted fundamental lemma for every Levi pair, with general support via §§4.5–4.8 (pp. 100–104).
* For strongly regular support, Waldspurger cites [15] = Waldspurger, *A propos du lemme fondamental pondéré tordu*, Math. Ann. 343 (2009), Thm. 3.8.
* That theorem is conditional. Its conditions are discharged by [12] = Ngô, Publ. Math. IHÉS 111 (2010), and by [7] = Chaudouard–Laumon, Compositio 146 (2010) together with its sequel.
* Waldspurger notes that the Chaudouard–Laumon results were “pas encore publiés en toute généralité”. **This is the one published-scope point I could not settle from the sources here.** One would have to confirm that the published Chaudouard–Laumon weighted fundamental lemma covers the groups used in [15, Thm. 3.8] for this $G$.
* The unweighted unit lemma (W I §6.4) is also stated under (Hyp).

**Whitehouse’s route (every odd $p$).** Whitehouse’s Theorem 1.1 (p. 294) covers odd residual characteristic. In this series of notes:
* the quadratic datum (§7) is proved for all integral strongly regular classes, with the unit lemma as the sign input at each depth (68c42ae and the strong-regularity note);
* the split datum (§6) is confirmed here only on the 14 sampled classes.

**First unresolved step.** For the split datum at an arbitrary integral strongly regular class, the first step not certified is Lemma 6.4 (p. 382). In the case $s=1$ it reduces Prop. 6.3 to **the $(2,2)$-Levi fundamental lemma of §5** (“From the fundamental lemma for the (2,2) Levi proven above”), via Lemmas 4.16–4.17 and the double cosets of [Fli99, Lemma I.I.3]. No note in this series has audited §5. Two routes would close the gap: an independent proof of §5, or a direct shell-type evaluation of $2\sum J-R_q(m)N$ against the twisted side for all integral classes. Neither is assumed here.

Beyond that, for Whitehouse’s route the non-strongly-regular support remains open. It needs germ expansions as in W II §§4.5–4.8, and those require all the Levi pairs.

## 8. Reproducing

```
cd research/reductive-reciprocity/checks
python3 -I check_whitehouse_split_middle.py           # 97 checks, ~70 s
python3 -I check_whitehouse_split_middle.py --quick   # 80 checks, ~6 s
```

* **Part 1:** strong regularity, boundary examples, the $\beta=\sqrt2$ correction.
* **Part 2:** dual-centre lattices for the twisted datum and for the Siegel Levi of $\mathrm{GSp}_4$.
* **Part 3:** norms, the Siegel radical, transport.
* **Part 4:** compact volumes by type.
* **Part 5:** Prop. 6.3 from definitions, the unit identity, the volume-1 and alternative-normalization failures, and the §6/§7 cross-check.
