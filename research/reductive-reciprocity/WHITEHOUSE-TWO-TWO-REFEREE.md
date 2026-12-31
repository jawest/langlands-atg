# Referee report: Whitehouse §5 (the $(2,2)$ Levi) against Waldspurger II §§4.2–4.3, and the power argument for p. 382

**Scope.** This report covers three things:
1. [Whitehouse §5, Prop. 5.3, pp. 328–331](https://numdam.org/item/AST_2005__302__291_0.pdf#page=39): the $(2,2)$ Levi of twisted $\mathrm{GL}_4\times\mathrm{GL}_1$ with $M'=\mathrm{GL}_2\times\mathrm{GL}_1$.
2. Its comparison with [Waldspurger II §§4.2–4.3, pp. 98–100](https://webusers.imj-prg.fr/~jean-loup.waldspurger/stabilisationIIfinal.pdf#page=98).
3. The note [WHITEHOUSE-POWER-INVARIANCE.md at 00fff40](https://github.com/jawest/langlands-atg/blob/00fff408ed8277304cb39be0d451b3b6881dc5db/research/reductive-reciprocity/WHITEHOUSE-POWER-INVARIANCE.md). That note is audited here but **not merged**; it is used for the last equality on [p. 382](https://numdam.org/item/AST_2005__302__291_0.pdf#page=93).

The same commit series also corrects the split-middle report (§0 below). There is no stabilization claim.

The checks are in [`checks/check_whitehouse_two_two.py`](checks/check_whitehouse_two_two.py), standard library only: 61 checks in the full mode (about 15 minutes), 51 with `--quick` (about 3).

## 0. Corrections to the split-middle report (commit 98c07fa on this branch)

* **§2.** The norm of $(a,\mathrm{diag}(g_1,g_2),b;e)$ is $\mathrm{diag}(eag,\ eb\det g\cdot wg^{-t}w)$. The similitude $\lambda=e^2ab\det g$ multiplies the inverse transpose of $h=eag$, not of $g$. The script label now says so; the check itself always used $\lambda\,w h^{-t}w$.
* **§4.** Write $U=\mathcal O_F^\times$ and $U_E=\mathcal O_E^\times$. The image of the compact part is $\{(x,y):\ y\in U^2,\ N(x)\in U^2\}$, so the index is $2\cdot[N(U_E)U^2:U^2]$: $4$ for split or unramified $E$, $2$ for ramified $E$. The earlier $2\cdot[U:N(U_E)U^2]$ was wrong. The table and the computation were right.
* **§4 (unit identity).** The unit identity alone does **not** fix the volume. It is linear in $\Delta_0/\mathrm{vol}$, and so is the weighted identity; rescaling both by the same factor changes neither. The volume 2 comes from measure transport (kernel 4, index 2). Given that, $\Delta_0=1$, and the “fails with volume 1” test holds $\Delta_0$ fixed.
* **§6.** The discriminant factor $\lvert D(A)\rvert^{1/2}$ and the signed difference $\Sigma^-=r(\gamma)-r(\gamma')$ were both written $D$. They now have separate symbols.

## 1. Verdict

**Proved for all depths:**
* **(a) The normalizations of §5 are Waldspurger’s.** This covers the elliptic data, centre indices, the (absent) connected subtraction, torus measures, transported weights and discriminants (§§2–4). So Prop. 5.3 is exactly the strongly regular case of [W II, Théorème 4.4](https://webusers.imj-prg.fr/~jean-loup.waldspurger/stabilisationIIfinal.pdf#page=100) for this pair.
* **(b) Prop. 5.3 is equivalent to a single lattice-sum identity** (§4):
  $$\sum_L\sigma_P(A_L)=\sum_L\sigma_{P_1}(A_L)+N\cdot R_q\bigl(v(\det A-1)\bigr).$$
  Both sides use the same lattice set, the same masses (volume 1) and the same discriminant.
* **(c) The power argument of WHITEHOUSE-POWER-INVARIANCE.md is correct for the full $p$-adic unit version.** For odd $p$, topologically unipotent $A$ with $(A,I,1)\alpha$ strongly regular, and every $u\in\mathbf Z_p^\times$: $r^G_M(\delta_A)=r^G_M(\delta_{A^u})$. I could not break it, in particular not through the quotient measure or the weights (§6). This proves the **last equality on p. 382**.

**Checked only on samples:**
* Prop. 5.3 holds exactly in 14 classes: split, unramified and ramified; $q=3,5$; including 10 topologically unipotent classes and $q=3$, which Whitehouse’s own proof excludes (Remark 5.9, p. 350). Every control with a wrong coefficient fails.
* The p. 382 Siegel step $2r^{\mathrm{GSp}_4}_{\mathrm{Siegel}}(\mathrm{diag}(A,\tau A))=r^G_{(2,2)}((A,I,1)\alpha)$ holds in 4 topologically unipotent classes and fails in the non-unipotent control.

**One negative finding: the obvious shortcut fails.** Off the topologically unipotent locus, the identity was observed to hold lattice by lattice in every sample: the two split rows of §5 and 12 random single lattices at $q=3,5$ in development. On the locus it does **not**. For example, at $q=3$, $A=\begin{psmallmatrix}19&1\\72&28\end{psmallmatrix}$ gives lattice differences $\tfrac{26}{81}$ (four times) and $-\tfrac{104}{81}$, which sum to 0. So any all-depth proof of the restricted identity must use the sum over the tree, as Whitehouse’s recursions do.

**First remaining obstacle.** An all-depth proof of Prop. 5.3 at topologically unipotent $A$: that is FL($ag$), the input to Lemma 6.4 on p. 382. Equivalently, an audit of the recursions of §§5.4–5.5 on that locus. This report does not supply it.

## 2. Elliptic data, centre indices, connected subtraction

| item | source | value | check |
|---|---|---|---|
| $\widehat{M'}$ for $s_M=1$ | Lemma 3.1, p. 300 | $\mathrm{GL}_2\times\mathrm{GL}_1$, numerator 1 | Part 1 |
| translations $(1,1,\lambda,\lambda;\lambda)$ | Lemma 3.2, p. 301 | $\lambda=1$ gives $\mathrm{GSp}_4$; $\lambda=-1$ gives $(\mathrm{GL}_2\times\mathrm{GL}_2)'$; others are not elliptic | Part 1 |
| $i_{\tilde M'}(\tilde G,\cdot)$ ([W II §1.12](https://webusers.imj-prg.fr/~jean-loup.waldspurger/stabilisationIIfinal.pdf#page=39)) | p. 302 prints 1, 1 | both targets have connected fixed centre: 1, 1 | Part 1 |
| determinant multiplier ([W I §3.3(2)](https://webusers.imj-prg.fr/~jean-loup.waldspurger/stabilisationIfinal.pdf#page=50)) | — | $\mathcal A_{\tilde M}+\mathcal A_G=\mathcal A_M$, so 1: one translation per target | Part 1 |
| subtraction inside $\mathrm{GSp}_4$ at the Klingen Levi | Lemma 3.9, p. 305 | none: $s^{\mathrm{GSp}_4}_{M'}=r^{\mathrm{GSp}_4}_{M'}$ | Part 1 |
| subtraction inside $(\mathrm{GL}_2\times\mathrm{GL}_2)'$ at $(T\times\mathrm{GL}_2)'$ | — | none | Part 1 |

The endoscopic side of W II §4.3(1) is therefore $r^{\mathrm{GSp}_4}_{M'}+r^{(\mathrm{GL}_2\times\mathrm{GL}_2)'}_{M'}$, the display at the foot of p. 330. The datum is the principal one, so $\kappa$ is trivial. The masses and lattice sets coincide (§4), so the unweighted unit identity gives $\Delta_0=1$, provided the volume is taken from transport (§0, third bullet).

## 3. Weights and transport

* **Norms** (p. 300 (1)–(2), p. 330). $(A,I,c)$ maps to $\mathrm{diag}(c\det A,cA,c)$ in the Klingen Levi, and to $(\mathrm{diag}(c\det A,c),cA)$ in $(\mathrm{GL}_2\times\mathrm{GL}_2)'$. The direction $\mu=(tI,t^{-1}I;1)$ maps to $\mathrm{diag}(t^2,1,1,t^{-2})$ and to $(\mathrm{diag}(t^2,t^{-2}),I)=2\alpha^\vee$ (p. 324).
* **Twisted weight** (Lemmas 4.2–4.3, pp. 306–308). $\langle\mu,\det A/\det B\rangle=4$, and Whitehouse’s coroot is $(2\chi_1)^\vee=\mu/2$. With $\mathrm{vol}=V=1/\ln q$ (p. 331) this gives $m([0,\mu])=2V$ and $v=V\ln\max(1,\lvert X\rvert,\lvert\det X\rvert)$.
* **Klingen weight.** For the printed $J$ the radical is $n(x,y,z)=\begin{psmallmatrix}1&x&y&z\\&1&0&y\\&&1&-x\\&&&1\end{psmallmatrix}$ (checked). The first-row norm gives $\langle H_Q,a_1\rangle=\ln\max(1,\lvert x\rvert,\lvert y\rvert,\lvert z\rvert)$, and $\langle N\mu,a_1\rangle=2$. So $v=V\ln\max(1,\lvert x\rvert,\lvert y\rvert,\lvert z\rvert)$, matching Lemmas 4.11–4.12 with equal volumes (p. 324).
* **$(\mathrm{GL}_2\times\mathrm{GL}_2)'$.** Since $N\mu=2\alpha^\vee$, $v=V\ln\max(1,\lvert x\rvert)$ (Lemma 4.15). Its integral at $\mathrm{diag}(\det A,1)$ is $R_q(v(\det A-1))$.

## 4. Torus measures, discriminants, and the reduction of Prop. 5.3

**Measures.**
* The twisted centralizer is $\{(X,\tau X,w)\}\simeq\mathrm{Cent}(A)\times\mathrm{GL}_1$, matched by $\xi(X,w)=(wN(X),\,wX^2/N(X))$. For split, unramified and ramified $E$ the kernel/index is $4/4$, $2/2$, $2/2$, so the **volume is 1** in all three cases (checked for $q=3,5,7,11$).
* On the endoscopic side both centralizers get the canonical measure.

**Levi parts.** By Lemmas 4.16 and 5.2 the twisted Levi part runs over $A$-stable lattices modulo $\mathrm{Cent}(A)$, for every determinant valuation. So stable and rational classes agree (Lemma 5.1). The Klingen and $(\mathrm{GL}_2\times\mathrm{GL}_2)'$ Levi parts run over the same set, all with mass 1.

**Discriminants.** $\lvert D_M((A,I,1)\alpha)\rvert=\lvert D^{\mathrm{GL}_2}(A)\rvert=\lvert D_{M'}(N)\rvert$ for odd $p$, checked from exact characteristic polynomials.

Prop. 5.3 is thus the lattice-sum identity of §1(b). Whitehouse’s volume factors $\mathrm{vol}(K_1\cap z_m^{-1}T_1z_m\backslash K_1)$ are these masses.

## 5. Exact tests of Prop. 5.3

**Methods.**
* $\sigma_P$: a 4-dimensional certified integral over $M_2(\mathcal O)$ of the twisted weight, pulled back by $X\mapsto T\,wX^tw-X$.
* $\sigma_{P_1}$: a 3-dimensional Heisenberg integral of the Klingen weight.
* Both use Lemma 4.16’s change of variables.

**Results.** In the table, *t.u.* means topologically unipotent.

| $q$ | type | $A$ | $\sum\sigma_P$ | $\sum\sigma_{P_1}$ | $N$ | $R_q$ | RHS |
|---|---|---|---:|---:|---:|---:|---:|
| 3 | split | $\mathrm{diag}(2,5)$ | 28/3 | 14/3 | 3 | 14/9 | 28/3 |
| 5 | split | $\mathrm{diag}(2,13)$ | 88/25 | 44/25 | 1 | 44/25 | 88/25 |
| 3 | split, t.u. | $\mathrm{diag}(4,7)$ | 172/9 | 104/9 | 3 | 68/27 | 172/9 |
| 5 | split, t.u. | $\mathrm{diag}(6,31)$ | 80 | 60 | 25 | 4/5 | 80 |
| 3 | unramified, t.u. | $1+3\sqrt2$ | 1900/81 | 1270/81 | 5 | 14/9 | 1900/81 |
| 3 | unramified, t.u. | $\begin{psmallmatrix}10&6\\3&19\end{psmallmatrix}$ | 1900/81 | 1270/81 | 5 | 14/9 | 1900/81 |
| 3 | unramified, t.u. | $\begin{psmallmatrix}19&1\\72&28\end{psmallmatrix}$ | 8056/243 | 4996/243 | 5 | 68/27 | 8056/243 |
| 5 | unramified, t.u. | $6+5\sqrt2$ | 2888/125 | 2188/125 | 7 | 4/5 | 2888/125 |
| 3 | ramified, t.u. | $1+\sqrt3$ | 20/9 | 14/9 | 1 | 2/3 | 20/9 |
| 3 | ramified, t.u. | $1+3\sqrt3$ | 21938/729 | 14594/729 | 4 | 68/27 | 21938/729 |
| 3 | ramified, t.u. | $\begin{psmallmatrix}4&3\\1&4\end{psmallmatrix}$ | 20/9 | 14/9 | 1 | 2/3 | 20/9 |
| 5 | ramified, t.u. | $1+\sqrt5$ | 64/25 | 44/25 | 1 | 4/5 | 64/25 |

A further unramified class and two vanishing ones, $2+\sqrt2$ at $q=3$ and $1+\sqrt2$ at $q=5$, give $0=0$. The ramified classes are all topologically unipotent: a unit $x_0+y_0\sqrt{\pi u}$ is congruent to $x_0$ modulo $\varpi_E$.

**Controls.** On every nonzero row these all fail: Klingen coefficient 2; $(\mathrm{GL}_2\times\mathrm{GL}_2)'$ coefficient $\tfrac12$; its weight doubled; and dropping it altogether.

**Lattice by lattice.** Lattice-by-lattice equality holds in the split non-unipotent rows. On the topologically unipotent rows with $N>1$ it fails, as listed in §1, and only the sum survives.

## 6. The power argument (WHITEHOUSE-POWER-INVARIANCE.md)

**Proof audit.** Write $\delta_A=(A,I,1)\alpha$ and $z=\delta_A^2=(A,\tau A,\det A)$ (checked). Since $A$ is topologically unipotent, $z^{p^j}\to1$, so $\mathbf Z_p$-powers of $z$ exist. Put $t=(u-1)/2$ and $\delta_*=\delta_Az^t$. Then $\delta_*^2=z^u$, so the closed subgroups generated by $\delta_*$ and $\delta_A$ coincide. Everything below follows from that:
* **The same indicator, pointwise in $x$.** $x^{-1}\delta x\in K\alpha$ if and only if the conjugated closed subgroup lies in $K\rtimes\langle\alpha\rangle$, and $\delta_*$ is in the $\alpha$-component.
* **The same centralizer**, hence the same quotient $G_\delta\backslash G$ with the same Haar measure.
* **The same weight $v_M(x)$**: it depends only on $x$, $M$ and $K$.
* **The same discriminant.** The eigenvalues are $\epsilon v\mapsto\epsilon v^u$. For $\epsilon=-1$, $\lvert1+v\rvert=\lvert2\rvert=1$. For $\epsilon=1$, $\lvert1-v^u\rvert=\lvert1-v\rvert$ by the binomial series, since $u$ is a unit.
* **Conjugation** by $m=(I,\tau B,1)$ gives $(AB^2,I,1)=(A^u,I,1)$. This is checked exactly for arbitrary $B$, together with the $\mathrm{GL}_1$ coordinate. The weight is left $M^0(F)$-invariant and the centralizer measure is transported. If $A\in\mathrm{GL}_2(\mathcal O)$ then $m\in K_M$, which is why the equality even holds lattice by lattice.

**Where odd $p$ is used, exactly:**
* (i) $t=(u-1)/2\in\mathbf Z_p$, and $u=2\in\mathbf Z_p^\times$;
* (ii) $\lvert2\rvert=1$ for the $\epsilon=-1$ eigenvalues;
* (iii) principal-unit square roots $v$ (Hensel).

Nothing else in the argument depends on $p$.

**Attempts to break it.**
* *Quotient measure:* the centralizers are literally equal and then conjugate, so nothing to break.
* *Weights:* identical functions of $x$.
* *Strong regularity and semisimplicity of $\delta_*$:* inherited from the closed subgroup.
* *Hypotheses:* without topological unipotence the statement is **false**. At $q=3$, $A=\mathrm{diag}(4,2)$ gives $r(\delta_A)=\tfrac23$ but $r(\delta_{A^2})=\tfrac{260}{81}$.

**Samples.** $\sigma_P(T^u)=\sigma_P(T)$ lattice by lattice for $u\in\{2,-1,4\}$ (and $u=3$ at $q=5$), in unramified, split and ramified topologically unipotent classes at $q=3,5$.

**Lemmas 4.16–4.17 with these measures.**
* **Lemma 4.16** (pp. 326–327) holds for any $p$. It needs the Iwasawa decomposition with $\alpha$-stable $M,N,K$, $\mathrm{vol}(K_M)=\mathrm{vol}(N\cap K)=1$, $\lvert\det\mathrm{Ad}(a)\vert_{\mathfrak n}\rvert=1$ for $a\in K_M$, and the same centralizer measure on both sides.
* **Lemma 4.17** (pp. 327–328) needs more:
  * $\alpha$ and $s\alpha$ of order prime to $p$, so $p$ odd;
  * $K=G^0(\mathcal O)$;
  * the [BWW02, Lemma 5.5] hypothesis, verified there for this $G$;
  * $G_1=Z_{G^0}(s\alpha)$ connected (p. 328);
  * $K_1$, $M_1\cap K_1$ and $N_1\cap K_1$ of volume 1;
  * the identity $\lvert D_G(us\alpha)\rvert=\lvert D_{G_1}(u)\rvert$ (and the same for $M$), which holds because the eigenvalues of $\mathrm{Ad}(s\alpha)$ off $\mathfrak g_1$ are roots of unity $\zeta\ne1$ of order prime to $p$, so $\lvert1-\zeta v\rvert=1$.

  With these choices the centralizer measure of $G_{1,u}=G_{us\alpha}$ is the same group and the same measure.
* **p. 382 Siegel step.** It needs the volume relation of §4.4: the $\mathrm{GSp}_4$ Siegel weight is half the twisted one, which supplies the factor 2. The combined check $2r^{\mathrm{GSp}_4}_{\mathrm{Siegel}}(\mathrm{diag}(A,\tau A))=r^G_{(2,2)}((A,I,1)\alpha)$ passes in 4 topologically unipotent classes (e.g. 8056/243 at $q=3$). It fails in the non-unipotent control ($\tfrac43$ against $\tfrac23$).

## 7. Status of Lemma 6.4 (p. 382), step by step

1. $r^{\mathrm{GSp}_4}_{\mathrm{Klingen}}(u)=r^G_{(2,2)}((ag,I,1)\alpha)-r^{(\mathrm{GL}_2\times\mathrm{GL}_2)'}(\mathrm{diag}(a^2,1),ag)$. This is **FL($ag$)**, i.e. Prop. 5.3 at a topologically unipotent $A$. **Samples only. This is the first remaining obstacle.**
2. $r^{G''}(\mathrm{diag}(a,a^{-1}),g)=r^{(\mathrm{GL}_2\times\mathrm{GL}_2)'}(\mathrm{diag}(a^2,1),ag)$. True for all depths: both are $R_q(v(a^2-1))$ times the same orbital count.
3. $2r^{\mathrm{GSp}_4}_{M'}(\mathrm{diag}(ag,\tau(ag)))=r^G_{(2,2)}((ag,\tau(ag),1)\alpha)$, via Lemmas 4.16–4.17 and §4.4. Structurally all-depth under the hypotheses listed in §6, and confirmed numerically.
4. Twisted conjugation to $((ag)^2,I)$. Algebra, checked.
5. $r^G_{(2,2)}(((ag)^2,I,1)\alpha)=r^G_{(2,2)}((ag,I,1)\alpha)$. **Proved for all depths** by the power argument.

So the only unproved input to the case $s=1$ of Prop. 6.3 is FL($ag$). Because the lattice-by-lattice version fails there (§1), the missing proof has to control the full tree sum. Whitehouse’s Props. 5.5–5.8 and 5.10–5.14 do this by induction on depth. That restricted proof has not been audited here.

## 8. Reproducing

```
cd research/reductive-reciprocity/checks
python3 -I check_whitehouse_two_two.py           # 61 checks, ~15 min
python3 -I check_whitehouse_two_two.py --quick   # 51 checks, ~3 min
```
