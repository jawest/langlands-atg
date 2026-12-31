# Referee report: Whitehouse’s Proposition 7.1 against Waldspurger’s weighted identity

**Scope.** This report covers one local identity only: [Whitehouse, Prop. 7.1, p. 397](https://numdam.org/item/AST_2005__302__291_0.pdf#page=108). That is the unramified quadratic datum $M'=\mathrm{GL}_1\times\mathrm{Res}_{E/F}\mathrm{GL}_1$ of the $1+2+1$ Levi $M$ of twisted $\mathrm{GL}_4\times\mathrm{GL}_1$. It is compared with [Waldspurger II, Théorème 4.4, p. 100](https://webusers.imj-prg.fr/~jean-loup.waldspurger/stabilisationIIfinal.pdf#page=100) in the normalizations each author states. Nothing here is a claim about global stabilization or about any other Levi pair.

The two targets in this case are
$G_1=\mathrm{Res}_{E/F}\mathrm{GL}_2'$ (determinant in $F$) and
$G_2=(\mathrm{GL}_2\times\mathrm{Res}_{E/F}\mathrm{GL}_1)/\mathrm{GL}_1$ (inverse scalar embedding).
These are $D_E$ and $B_E$ in [the extension-index note](WHITEHOUSE-EXTENSION-INDICES.md).

I worked from the originals first and read our two notes only afterwards (§5). The exact checks are in [`checks/check_whitehouse_referee.py`](checks/check_whitehouse_referee.py): standard library only, 95 checks, about 26 s.

## 0. Verdict

1. **Read literally, the printed formula is wrong in one coefficient.** Take $r^{G_i}_{M'}$ to mean the weighted orbital integrals normalized as in Whitehouse’s own §4.4 and Lemma 4.15. Then the $G_2$ term must carry total coefficient $1$, not $2$. The $G_1$ term correctly carries $2$:
   $$
   r^G_M(\gamma\alpha)-r^G_M(\gamma'\alpha)=(-1)^{v(b)}\Bigl(2\,r^{G_1}_{M'}(\mathrm{diag}(ce\beta,de\bar\beta))+r^{G_2}_{M'}\bigl((\mathrm{diag}(ce,de),\beta)\bigr)\Bigr).
   $$
   Each coefficient equals $2\iota$: the two elliptic translations per target times $\iota_{M'}(G,G_1)=1$ and $\iota_{M'}(G,G_2)=\tfrac12$. Whitehouse prints $\iota_{M'}(G,G')=1$ for both targets (p. 304).
2. **The identity Whitehouse actually proves is Waldspurger’s.** The display on p. 397 labelled $2r^{G_2}_{M'}$ is in fact $1\cdot r^{G_2}_{M'}$ in his own normalization. This second slip exactly cancels the first. Every step of §7.2 works with the displayed integrals, never with the labels, so the evaluated proof establishes the correct identity.
3. **The repair only changes labels.** The edits are on p. 304, in the statement of Prop. 7.1, in the p. 397 display, and in Lemma 7.3 (p. 402). §7.2 survives line by line (§6).
4. **Over $\mathbf Q_5$, both sides computed from definitions agree with this verdict** on eight strongly regular classes. Two families isolate one target each, and a third ($s=1$) has both targets present. The two isolating families together force the ratio of the $G_1$ to $G_2$ coefficients to be $2:1$, whatever convention is used to transport the real measure (§4.4).

## 1. What was read

* **Whitehouse**, Astérisque 302 (2005), printed pp. 297–305 (setup, J, endoscopic data, Lemmas 3.3–3.5 and the coefficient on p. 304), pp. 309–311 (Lemmas 4.4–4.5), pp. 323–325 (Lemma 4.15, §4.4 volumes), pp. 396–403 (§7) and pp. 434–435 (Arthur’s appendix). The PDF page is the printed page minus 289.
* **Waldspurger I**: [§2.4, pp. 28–29](https://webusers.imj-prg.fr/~jean-loup.waldspurger/stabilisationIfinal.pdf#page=28) (transfer, $d(\theta^*)$, $[Z_G(\gamma;F):G_\gamma(F)]$) and [§3.3, pp. 49–51](https://webusers.imj-prg.fr/~jean-loup.waldspurger/stabilisationIfinal.pdf#page=49) (translations and the determinant kernel). Also the proof of the proposition in [§4.17, pp. 92–93](https://webusers.imj-prg.fr/~jean-loup.waldspurger/stabilisationIfinal.pdf#page=92), which fixes the natural map $\mathcal A_{\tilde G}\to\mathcal A_{G'}$.
* **Waldspurger II**: [§1.2, pp. 4–5](https://webusers.imj-prg.fr/~jean-loup.waldspurger/stabilisationIIfinal.pdf#page=4) (weights after Arthur), [§1.12, pp. 39–40](https://webusers.imj-prg.fr/~jean-loup.waldspurger/stabilisationIIfinal.pdf#page=39) (the coefficient $i_{\tilde M'}$) and [§§4.1–4.4, pp. 97–100](https://webusers.imj-prg.fr/~jean-loup.waldspurger/stabilisationIIfinal.pdf#page=97).

Whitehouse uses $\log$ for $\log_q$ (p. 298) and $|\pi|_E=q^{-2}$ (p. 396). I use the same conventions throughout.

## 2. The two quadratic coefficients

**Dual data.** On $\widehat G{}^0=\mathrm{GL}_4(\mathbf C)\times\mathbf C^\times$ the involution is $\hat\alpha(h,t)=(tJ\,{}^th^{-1}J^{-1},t)$, with $J$ from p. 297 ($J^2=-1$). The diagonal torus has
$\widehat T^{\hat\theta}=\{h_1h_4=h_2h_3=t\}$, which is connected of dimension 3.

The Levi datum is $s_M=(\mathrm{diag}(1,1,-1,\lambda_2),s_2)\hat\alpha$ (proof of Lemma 3.5, p. 303). Its dual group is
$\widehat{M'}=\widehat T^{\hat\theta}$, written $(a,\mathrm{diag}(x,y),a^{-1}xy;xy)$ (p. 303). Frobenius acts by $\mathrm{Ad}(P_{23})$, which swaps $x$ and $y$; $P_{23}$ commutes with $s_M\hat\alpha$ and with every translate below. Lemma 3.5 translates by $(\mathrm{diag}(1,\lambda,\lambda,\lambda^2),\lambda^2)\in Z(\widehat M)^{\Gamma,\hat\theta}$, normalizing $\lambda_2=1$:

| translation | target | roots | $Z(\widehat{G'})$ | $Z(\widehat{G'})^\Gamma$ | $[Z(\widehat{G'})^\Gamma: Z(\widehat{G'})^\Gamma\cap Z(\widehat G)]$ |
|---|---|---:|---|---|---:|
| $\lambda=\pm1$ ($\lambda^2=\lambda_2^{-1}$) | $G_2$ | 2 | $\{h_1=h_4\}$, connected rank 2 | $\mathbf C^\times\times\mathbf Z/2$ | **2** |
| $\lambda=\pm i$ ($\lambda^2=-\lambda_2^{-1}$) | $G_1$ | 4 | rank 1, connected | $\mathbf C^\times$ | 1 |
| $\lambda=2$ (control) | — | — | — | rank $>1$: not elliptic | — |

**Fixed centres.**

* $Z(\widehat M{}^0)^{\hat\theta}=\{(\mathrm{diag}(a,c,c,c^2/a),c^2)\}$ is connected.
* $Z(\widehat G{}^0)^{\hat\theta}=\{(zI_4,z^2)\}$ is connected.
* $Z(\widehat{M'})^\Gamma=\{x=y\}$ is exactly $Z(\widehat M{}^0)^{\hat\theta}$. So the numerator is $1$ in both Waldspurger’s form $[Z(\widehat{M'})^\Gamma: Z(\widehat{M'})^\Gamma\cap Z(\widehat M)]$ (II §1.12, p. 39) and Arthur’s form $|Z(\widehat{M'})^\Gamma/Z(\widehat M)^\Gamma|$ (p. 434, where $Z(\widehat M)$ means the $\hat\theta$-fixed centre).
* Both of Arthur’s $\hat\theta$-fixed centres are connected. They therefore lie in the connected centralizers, and the two definitions of the coefficient agree here.
* The nontrivial component of $Z(\widehat{G_2})^\Gamma$ is represented by $(1,-1,-1,1;1)$: it is Frobenius-fixed but not central in $\widehat G{}^0$. In the character lattice the relation is $2(z^*-u^*)=0$.

Hence
$$
\boxed{\iota_{M'}(G,G_1)=1,\qquad \iota_{M'}(G,G_2)=\tfrac12.}
$$
Whitehouse’s own appendix formula (p. 434) gives the same values. The coefficient printed at the top of p. 304 is wrong for $G_2$.

**Translations before and after conjugacy, and the determinant.** Waldspurger’s sum in II §4.3(1) runs over the fixed set $\tilde\zeta Z(\widehat M)^{\Gamma,\hat\theta}/Z(\widehat G)^{\Gamma,\hat\theta}$. This set contains four elliptic translations: two for $G_1$ and two for $G_2$. These are exactly Whitehouse’s “multiplicity two”, and Arthur’s $\mathcal E_{M'}(G)$ is the same set.

Passing to classes modulo $(1-\hat\theta)$-conjugacy identifies $\lambda$ with $-\lambda$. The reason is that $Z(\widehat G)^\Gamma(1-\hat\theta)Z(\widehat M)^\Gamma=\{a=d\}$, and $(1,\lambda,\lambda^2;\lambda^2)$ lies in it if and only if $\lambda^2=1$. So there are two classes, and the kernel has order $|\det(1-\theta_{\tilde M})|_{\mathcal A_M/(\mathcal A_{\tilde M}+\mathcal A_G)}|=2$ (I §3.3(2), p. 50; computed: the quotient has dimension 1 and determinant 2).

So the “multiplicity two” *is* the determinant multiplier, and it has already been counted. Either bookkeeping gives the same totals:
$$
\text{total on }G_1=2\cdot 1=2,\qquad \text{total on }G_2=2\cdot\tfrac12=1.
$$
For comparison, the other pairs reproduce Whitehouse’s coefficients: 2+2 gives $1+1$, the split 1+2+1 gives $2\times1$, and the diagonal gives $2\times1$ for each target. $G_2$ is the only target with a disconnected fixed centre.

## 3. The other normalizations, separated

**3.1 Real weight.** Take $\mu=(\mathrm{diag}(t,1,1,t^{-1});1)$. It spans $\mathcal A_{\tilde M}^{\tilde G}$, and the $\theta$-invariant character $\psi_1=a/b$ satisfies $\langle\mu,\psi_1\rangle=2$.

Lemma 4.4 (p. 309) writes the weight as $\tfrac{\mathrm{vol}}2\bigl(\psi_1(H_Q)-\psi_1(H_P)\bigr)$, and p. 397 sets $\mathrm{vol}=1/\ln q$. In both readings the weight is the measure of the segment $[H_P,H_Q]$, with $m([0,\mu])=1/\ln q$.

Directly from the definition, on $N_P$ the weight is
$$
\tfrac12\bigl[\log_q\max(1,|x_1|,|x_2|,|x_3|)+\log_q\max(1,|x_4|,|x_5|,|x_1x_4+x_2x_5-x_3|)\bigr],
$$
which is Lemma 4.5 (pp. 310–311).

Waldspurger transports this measure through $\mathcal A_{M'}^{G'(\tilde s)}\simeq\mathcal A_{\tilde M}^{\tilde G}$ (II §4.3). That isomorphism is induced by $\xi_{T,T'}$, the quotient $T\to T/(1-\theta)T$ (I §4.17, proof, p. 93). Whitehouse’s norm maps (p. 300 (3), (4)) are that quotient: the script checks that both kill $(1-\theta)T$. Then:

* in $G_2$, $N\circ\mu=(\mathrm{diag}(t,t^{-1}),1,1)$, the $\mathrm{GL}_2$ coroot;
* in $G_1$, $N\circ\mu=\mathrm{diag}(t,t^{-1})\in\mathrm{GL}_2(F)\subset\mathrm{GL}_2(E)$, the $F$-rational coroot $\alpha_F^\vee$, with $\langle\alpha_F^\vee,N_{E/F}\rangle=2$.

This matches the §4.4 table on pp. 324–325.

**3.2 Rank-one weights in one log base.** For $n_x=\begin{psmallmatrix}1&x\\&1\end{psmallmatrix}$, Iwasawa decomposition (Lemma 4.1) gives:

* over $F$ ($G_2$): $H_Q(n_x)=\ln\max(1,|x|)\,\alpha^\vee$, so $v^{G_2}(n_x)=\log_q\max(1,|x|)$;
* over $E$ ($G_1$): $\langle H_Q(n_x),N_{E/F}\rangle=\ln\max(1,|x|_E)$, so $H_Q=\tfrac12\ln\max(1,|x|_E)\,\alpha_F^\vee$ and $v^{G_1}(n_x)=\tfrac12\log_q\max(1,|x|_E)$.

In both cases the weight equals the valuation depth $j$. With canonical measures and $|D|^{1/2}=|\delta_1-\delta_2|$:
$$
r^{G_1}_{M'}=|c\beta-d\bar\beta|_E\!\int_{|x|_E\le|c\beta-d\bar\beta|_E^{-1}}\!\tfrac12\log_q\max(1,|x|_E)\,dx_E,\qquad
r^{G_2}_{M'}=|c-d|\!\int_{|x|\le|c-d|^{-1}}\!\log_q\max(1,|x|)\,dx.
$$

Compare p. 397. The display labelled $2r^{G_1}$ integrates $\log_q|x|_E=2j$, which is consistent with its label. The display labelled $2r^{G_2}$ integrates $\log_q|x|=j$, so it is $r^{G_2}$. That contradicts Lemma 4.15 (p. 323) together with the last line of the §4.4 computation for this pair (p. 325).

Because a rank-one weight is a segment length, it does not depend on how the coroot is normalized. The one convention-sensitive statement is Whitehouse’s $\mathrm{vol}(\mathfrak a^{G'}_{P'}/\mathbf Z(\Delta^\vee_{P'}))=\mathrm{vol}(\mathfrak a^G_P/\mathbf Z(\Delta^\vee_P))$ for $G_1$. It holds with the relative coroot $\alpha_F^\vee$; it would read “ratio 2” if one used the projection of an absolute coroot. Neither reading changes any value.

**3.3 Compact Haar measures.** Waldspurger normalizes hyperspecial and unramified compacts to volume 1 (II §4.1) and matches centralizer measures locally under $\xi$ (I §2.4).

Here $\xi:F^\times\times E^1\times F^\times\to M'(F)$ sends $(x,g,w)\mapsto[(\mathrm{diag}(xw,w/x),g)]$. Its kernel has order 4 and its image has index 4 in the units, so
$\mathrm{vol}_W(M_\gamma(F)_c)=4/4=1$.

Whitehouse fixes centralizer measures differently: he requires the unweighted fundamental lemma to hold (p. 299). This amounts to weight 1 per fixed vertex of the tree, which is the same normalization. The “ramified volume two” of [the centralizer note](WHITEHOUSE-CENTRALIZER-MEASURES.md) concerns §6 and cannot occur in §7, where $E$ is unramified.

**3.4 Discriminant.** $|D_G(\gamma\alpha)|^{1/2}=|D_M|^{1/2}\,|\det(1-\theta_\gamma)|_{\mathfrak n}|$ with $|D_M|^{1/2}=|b|$. The central moving directions have eigenvalue $-1$, which gives $|2|=1$ for $p$ odd. Also $d(\theta^*)=|4|=1$, since the characteristic polynomial of $\theta^*$ is $(x-1)^3(x+1)^2$, and $[Z_M(\gamma;F):M_\gamma(F)]=1$, since $T^\theta$ is connected. The script verifies these from exact $17\times17$ characteristic polynomials.

**3.5 Transfer sign.** The signs $\Delta(N,\gamma)=(-1)^{v(b)}$ and $\Delta(N,\gamma')=(-1)^{v(b)+1}$ (p. 397) are forced by the unweighted lemma for $(M,M')$. The fixed vertices of $A$ are those within distance $k=v(b)$, and $\sum_{j\le k}(-1)^j|S_j|=(-q)^k$. Hence $(-1)^k|b|\,(-q)^k=1$. Since Waldspurger’s unweighted lemma holds for his $K$-normalized factor (I §6.4), his factor has the same sign on these classes.

**3.6 Stable subtraction.** There is none: $s^{G_i}_{M'}=r^{G_i}_{M'}$ (II §4.2(4)). $M'$ is a maximal torus of $G_i$. For $G_2$, a Frobenius-fixed $s$ either kills its one root pair or is central. For $G_1$, Frobenius swaps the two root pairs, so $s$ kills both or neither. In the proper case the centralizer is $\widehat{M'}$ itself, and $Z(\widehat{M'})^\Gamma$ has rank 2, so it is not elliptic.

## 4. Tests over $\mathbf Q_5$ from definitions

**4.1 Method.**

*Twisted side.* Write $x=lnk$ in Iwasawa form. Integrality of the twisted Levi part forces $l$ onto the vertices of the tree fixed by $A=\begin{psmallmatrix}a&bD\\b&a\end{psmallmatrix}$. Even distance belongs to the class of $\gamma$, odd distance to that of $\gamma'$. These vertices are enumerated as lattices modulo $5^j$.

The change of variables $n'=n^{-1}\theta_\gamma(n)$ turns
$|D_G|^{1/2}\int_N 1_K(\cdot)v_M$ into $|D_M|^{1/2}\int_{N(\mathbf Z_5)}v_M(\varphi^{-1}(n'))\,dn'$.

The central coordinate enters through $x_3=(y_3-Q)/(\theta_2-1)$, and its ball average is done in closed form. The remaining 4-dimensional integral uses adaptive 5-adic subdivision, certified by exact Taylor bounds: every polynomial involved has degree at most 2.

*Endoscopic side.* The rank-one integrals of §3.2 are computed as shell sums.

*Data.* $D=2$; $e=1$ throughout.

**4.2 Results.** The $\pm$ columns include the sign $(-1)^{v(b)}$. “Waldspurger” is $2\iota_1r_1+2\iota_2r_2$. “Printed” is the printed coefficient 2 on both true integrals.

| class | branch of §7.2 | LHS from definitions | $r^{G_1}$ | $r^{G_2}$ | Waldspurger | printed | p. 397 displays |
|---|---|---:|---:|---:|---:|---:|---:|
| T1: $\beta=1+\sqrt2$, $c=1+5$, $d=1$ | $s\ne1$, $b_1=1$ (Lemma 7.3) | 4/5 | 0 | 4/5 | 4/5 | 8/5 | 4/5 |
| T1, $c=1+5^2$ | same | 44/25 | 0 | 44/25 | 44/25 | 88/25 | 44/25 |
| T1, $c=1+5^3$ | same | 344/125 | 0 | 344/125 | 344/125 | 688/125 | 344/125 |
| T2: $\beta=5+\sqrt2$, $c=-1+5$ | $s\ne1$, $b_1=-1$, $c_1=0$ (Lemma 7.2) | 48/25 | 24/25 | 0 | 48/25 | 48/25 | 48/25 |
| T2: $\beta=25+\sqrt2$, $c=-1+25$ | same | 2448/625 | 1224/625 | 0 | 2448/625 | 2448/625 | 2448/625 |
| T2: $\beta=5+\sqrt2$, $c=-1+125$ | same | 48/25 | 24/25 | 0 | 48/25 | 48/25 | 48/25 |
| T3: $\beta'=-(51+10\sqrt2)/49$, $c=1+5$, $d=c^{-1}$ | $s=1$, $N\le M$ | −68/25 | 24/25 | 4/5 | −68/25 | −88/25 | −68/25 |
| T3, $c=1+25$ | $s=1$, $N\ge M$ | −92/25 | 24/25 | 44/25 | −92/25 | −136/25 | −92/25 |

T1 is the requested test. It isolates $G_2$ because $c\beta-\bar\beta=(c-1)+(c+1)\sqrt2$ is a unit. It gives $R_m=m-(1-5^{-m})/4$.

T1 alone only tests the product $2\iota_2\kappa$, where $\kappa$ is the transport factor of the real measure. T2 isolates the other target: $|c-d|=1$ kills $G_2$, and $|c\beta-\bar\beta|_E=5^{-2\min(k,m)}$. It fixes $2\iota_1\kappa=2$. Since $\iota_1=1$ is undisputed (connected fixed centre), together they give $\kappa=1$ and $\iota_2=\tfrac12$.

More importantly, the measured $G_1:G_2$ ratio of $2:1$ in true units does not depend on $\kappa$, because $\kappa$ scales both targets equally. So no uniform renormalization of the real measure can produce the printed $2:2$.

The T3 values agree with Whitehouse’s own p. 398 formulas: $-(48/25+4/5)$ and $-(48/25+44/25)$.

My first attempt at an isolating class for $G_1$ was $\beta=\sqrt2$. It is regular but **not** strongly regular: $\beta/\bar\beta=-1$ makes the twisted square have a repeated eigenvalue. This is why T2 uses $\beta=5^k+\sqrt2$.

**4.3 Regularity, rational classes, support.** For each class the script checks the following.

* The twisted centralizer in $\mathfrak{gl}_4\oplus\mathfrak{gl}_1$ has dimension 3, and the twisted square has nonzero discriminant.
* $\gamma'=(c,t^{-1}At,d;e)$ with $t=\mathrm{diag}(5,1)$ is twisted-conjugate to $\gamma$ by an explicit element of $M(E)$ with $\det=1$. No such element exists in $M(F)$, since that would need $\det h\in N(E^\times)$ of odd valuation. Equivalently, $H^1(F,M_\gamma)=F^\times/NE^\times$ has order 2.
* The fixed vertices number $1,(q+1),0,\dots$ up to distance $v(b)$. So for $v(b)=0$ the class $\gamma'$ has empty support, and for $v(b)=1$ it is carried by the six neighbours.
* The unweighted $M$-level identity equals 1.
* $v(D_G)=v(D_M)+2v(\det(1-\theta)|_{\mathfrak n})$ and $v(D_M)=2v(b)$.

## 5. Comparison with the existing notes

**Where conventions first diverge.** Reading Whitehouse in order against Waldspurger:

* Everything through Lemma 3.5 (p. 303) agrees, including the multiplicity two. That is Waldspurger’s fixed index set, as the appendix definition (p. 434) also requires.
* **The first divergence is p. 304, lines 1–3:** “$\iota_{M'}(G,G')=1$ for both $G'$”. By p. 434 itself, the value for $G_2$ is $\tfrac12$.
* The second divergence is the $2r^{G_2}$ display on p. 397. It conflicts with p. 323 (Lemma 4.15) combined with p. 325. Lemma 7.3 (p. 402) repeats it.

**[WHITEHOUSE-EXTENSION-INDICES.md](WHITEHOUSE-EXTENSION-INDICES.md).** On every disputed point it agrees with the independent derivation above:

* the coefficient formula and the claim that the fixed centres are connected (line 12);
* the determinant degree $2,2,1$, not to be applied twice (line 14);
* the table, including the exceptional denominator 2 (lines 24 and 33–35);
* the coroot transport for $B_E$ (line 42) and the absence of stable subtraction (line 47);
* the twisted-side analysis that gives $R_m$ (lines 51–53).

Its analytic $R_m$ is confirmed here by brute force for $m=1,2,3$. Its open “referee question” (line 61) has a negative answer: no normalization compensates. The candidates were the transport factor $\kappa$, compact volumes, $d(\theta^*)$, the component index, the transfer sign and stable subtraction. Each is pinned to the value used, and $\kappa$ could not change a ratio between targets anyway (§4.2).

**[WHITEHOUSE-CENTRALIZER-MEASURES.md](WHITEHOUSE-CENTRALIZER-MEASURES.md).** Its unramified kernel-4/index-4 computation (lines 26–28) matches §3.3. Its ramified volume two is outside §7. The only convention-dependent line is its table entry “1+2+1 → either quadratic target: 1” (line 46), which copies p. 325. For $D_E$ that entry holds with the relative coroot $\alpha_F^\vee$, and it has no effect on values (§3.2).

**Differences.** None in substance. This report adds three things:

* a definitional $\mathbf Q_5$ computation of both sides;
* the second isolating test, which separates $\iota_2$ from the measure transport;
* the $s=1$ test with both targets present.

## 6. Repair, and whether §7.2 survives

The repair changes four places:

* **p. 304:** $\iota_{M'}(G,\mathrm{Res}_{E/F}\mathrm{GL}_2')=1$ and $\iota_{M'}(G,(\mathrm{GL}_2\times\mathrm{Res}_{E/F}\mathrm{GL}_1)/\mathrm{GL}_1)=\tfrac12$.
* **Prop. 7.1:** the coefficient of the $G_2$ term becomes $1$, as in §0.
* **p. 397:** the second display becomes $r^{G_2}_{M'}(N(\gamma\alpha))=|c-d|\int_{|x|\le|c-d|^{-1}}\log\max\{1,|x|\}$.
* **Lemma 7.3 (p. 402):** likewise, $r^{G_2}_{M'}(N(us\alpha))=|a-1|\int\cdots$.

Every step of §7.2 survives unchanged:

* **pp. 397–398.** The $s=1$ target expression is built from the displays: $2q^{-2N}(\cdots)$ is $2r^{G_1}$ and $q^{-N}(\cdots)$ is $r^{G_2}$. My T3 confirms both of its cases.
* **pp. 399–400.** The reductions $qL(M,N+1)-L(M,N)$ and $L(M+1,N)+L(M,N)=0$ compare twisted integrals with those same explicit expressions. Labels are never used.
* **p. 401.** For $g_1$ central with $a_1=b_1$, both sides reduce to $s=1$ by identities that hold label by label. For $a_1\ne b_1$, everything vanishes.
* **Lemmas 7.2 and 7.3 with Lemma 6.12 (pp. 401–403).** For $b_1=1$ the twisted integral is $|a-1|\int\log\max\{1,|x_3|\}$, which is $r^{G_2}$; T1 confirms this. For $b_1=-1$, $c_1=0$ it is $\int\log\max\{1,|x|_E\}$, which is $2r^{G_1}$, via Lemma 9.8; T2 confirms this.

So the proof proves the repaired statement. Nothing in it uses $\iota=1$ for $G_2$.

## 7. Verdicts on the disputed points

| point | verdict | where |
|---|---|---|
| $\iota_{M'}(G,G_2)$ | $\tfrac12$, not 1. $Z(\widehat{G_2})^\Gamma$ has two components | p. 304 vs p. 434; W II §1.12 pp. 39–40 |
| $\iota_{M'}(G,G_1)$ | 1 (connected) | same |
| translations | 4 fixed translations, 2 per target, as in Lemma 3.5 | p. 303; W II §4.3(1) p. 100 |
| determinant multiplier | 2. It *is* the multiplicity two; do not multiply again | W I §3.3(2) pp. 50–51; W II §1.12 Remarque |
| real weight and transport | via the norm; $N\circ\mu$ = coroot; weights $\log_q\lvert x\rvert$ and $\tfrac12\log_q\lvert x\rvert_E$ | pp. 309–311, 323–325; W II §4.3; W I p. 93 |
| p. 397 displays | $G_1$ label correct; “$2r^{G_2}$” is $r^{G_2}$ | pp. 397, 402 |
| compact measures | $\mathrm{vol}=1$ (kernel 4, index 4); same as the p. 299 calibration | W I §2.4; W II §4.1 |
| discriminant | $\lvert D_G\rvert^{1/2}=\lvert b\rvert\,\lvert\det(1-\theta)_{\mathfrak n}\rvert$; $d(\theta^*)=1$ | W I §2.4 |
| transfer sign | $(-1)^{v(b)}$, forced by the unweighted lemma | p. 397 |
| stable subtraction | none | W II §4.2(4) |
| Prop. 7.1 as printed | false by a factor 2 on $G_2$ (in §4.4 normalization) | p. 397 |
| Prop. 7.1 as evaluated | equals Waldspurger’s identity; proof survives | §§7.2.1–7.2.2 |

**Remaining local hypothesis.** The normalization comparison above is unconditional. Beyond it, matching Waldspurger for *every* class needs the following, which this report does not re-derive:

> **(H)** For every strongly $G$-regular $\gamma\in M^0(\mathcal O_F)$ of the form on p. 396, with $q$ odd (and $q>3$, or Remark 5.9 when $q=3$), Whitehouse’s closed-form evaluations of $r^G_M(\gamma\alpha)-r^G_M(\gamma'\alpha)$ in §7.2 are correct. These rest on §§5.5.3, 5.5.5, Props. 5.11 and 5.13, Lemma 6.12 and Lemma 9.8.

This report verifies (H) only at the eight $\mathbf Q_5$ classes in §4.2, covering $v(b)\le1$ and all three branches. Waldspurger’s theorem is stated under his $p$-large hypotheses (II §4.1).

## 8. Reproducing

```
cd research/reductive-reciprocity/checks
python3 -I check_whitehouse_referee.py           # 95 checks, ~26 s
python3 -I check_whitehouse_referee.py --quick   # 65 checks, <1 s
```

The script has four parts:

* **Part A**: the dual-centre lattices (Smith normal form), the coefficients, the translations and the determinant multiplier, plus the other Levi rows.
* **Part B**: the norm maps, the transport of $\mu$, the rank-one weights, the residue-level compact volume and $\theta^*$.
* **Part C**: the classes of §4.2, with regularity, vertex counts, the unweighted identity, rational classes, discriminants, and both sides of the identity.
