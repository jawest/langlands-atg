# Can three conjugate adjoints share one normalized symmetric fourth?

**Target.** The order-five obstruction in [ALIGNED-ADJOINT-MOMENTS.md §§4, 8](https://github.com/jawest/langlands-atg/blob/ba79d449a40974ab6ceaed610f64106032f3d7f7/research/reductive-reciprocity/ALIGNED-ADJOINT-MOMENTS.md#L165) at `ba79d44` (cited as **AM**). Under the hypotheses of AM §1, can
$$
B_i=\mathrm{Sym}^4\pi_i\otimes\omega_{\pi_i}^{-2}\qquad(i=0,1,2,\ \pi_i=\pi^{\theta^i})
$$
all coincide while the adjoints $A_i$ are pairwise unrelated by twists?

**Constraints.** No $\mathrm{Sym}^6$, no Galois avatars, and no global twist read off from place-dependent signs. Every implication below is traced to a primary source (§7). The replay is [checks/check_sym4_fibre.py](checks/check_sym4_fibre.py): standard library, exact arithmetic in $\mathbf Q(\sqrt5)$, 24 checks, under two seconds.

## 0. Answer

| Question | Result |
|---|---|
| Does $B_i=B_j$ force a **global** twist equivalence of the symmetric cubes? | **Yes** (Theorem 1). The route is $\wedge^2\mathrm{Sym}^3=1\boxplus B$, then the generic descent to $\mathrm{GSp}_4$ with all-place compatibility, then restriction to $\mathrm{Sp}_4$. Arthur's multiplicity one for $\mathrm{Sp}_4$ with Labesse–Schwermer 5.4.1 turns the local twists into a Hecke character. The twist is a cube, so after a twist $\mathrm{Sym}^3\pi_i=\mathrm{Sym}^3\pi_j$ exactly. No published fibre theorem gives $\mathrm{Sym}^4\Rightarrow\mathrm{Sym}^3$ directly: Ramakrishnan's goes the other way. |
| Can one fibre hold **three** pairwise unrelated adjoints? | **Finite (Galois) model: no.** The $\mathrm{Sym}^4$-fibre over the 5-dimensional representation of $A_5$ is exactly $\{3,3'\}$ (§3.1). **Automorphically: only if $\pi$ is badly non-tempered.** A coincidence forces at least $3/5$ of the fourth adjoint moment onto non-tempered places (Theorem 2). This uses only Rankin–Selberg for the $A_i$ and $B$ plus AM's triple moment; without that moment the bound is $(5-2\sqrt5)/5$. Hence the coincidence is impossible under Ramanujan in the moment sense (Corollary 2′), under weak automorphy of $\mathrm{Sym}^5\pi$ (Theorem 3), or for s-icosahedral $\pi$ (Corollary 3′). |
| Can it be ruled out with existing lifts alone? | **No, not by pairwise moments** (Proposition 4). An explicit finite law satisfies all 64 Rankin–Selberg identities among the known lifts and their consequences, including Theorem 1, Ramakrishnan's case-(b) poles and AM's triple moment. It has one non-tempered atom ($X=7$), so the obstruction is genuine for this method. |
| Exact missing theorem | Any one of: (M1) the tail bound $\liminf_{s\downarrow1}E_s[X^4\,1_{X>3}]<3/5$, which Ramanujan at almost all places implies; (M2) weak automorphy of $\mathrm{Sym}^5\pi$; (M3) AM's $C_3$, the cuspidal $\mathrm{Sym}^6$. |
| Effect on AM §8 | The "smaller next target" (mixed mean of $X_iX_jq_2(X_j)$ strictly below 1) is **exactly 1 on every coincidence**. It is equivalent to excluding the coincidence, and it cannot follow from these moments without one of (M1)–(M3). |

## 1. Local dichotomies

Let $u$ be the Satake ratio at a good place (or prime power), $t=u^{1/2}+u^{-1/2}$, $X=t^2-1$, $q_2=X^2-X-1$ and $h=t^3-2t$. Unitarity gives $X\ge-1$ and $t$ real.

* **(D1) Equal symmetric fourth.** Equal $\mathrm{Sym}^4$ spectra mean $v=u^{\pm1}$, or else $u,v$ both have order 5 and $v=u^{\pm2}$. This is AM §4, row $t=2$, replayed for all orders up to 120. So either $X_i=X_j$, or $\{X_i,X_j\}=\{\varphi,\varphi'\}$ with $\varphi=(1+\sqrt5)/2$, $\varphi'=1-\varphi$, $\varphi\varphi'=-1$ and $(\varphi-\varphi')^2=5$. For three indices with all $B$ equal, **every triple is either constant or a non-constant pattern in $\{\varphi,\varphi'\}^3$** ("swap places"). The odd index is well defined at a swap place.
* **(D2) Equal symmetric cube and equal central character.** Assume these, as obtained from Theorem 1. Ramakrishnan's identity $\pi_i\boxtimes\mathrm{Ad}\,\pi_j\simeq\pi_j\boxtimes\mathrm{Ad}\,\pi_i$ gives $(t_i-t_j)(t_it_j+1)=0$, and equal cubes give $h_i=h_j$. Hence $t_i=t_j$, or $\{t_i,t_j\}\in\{\{\varphi,-1/\varphi\},\{-\varphi,1/\varphi\}\}$: the two swap pairs of $\mathrm{SL}_2(\mathbf F_5)$.

There is **no local obstruction**. Every pattern above occurs at a single place. The obstruction below is statistical.

## 2. Theorem 1: a fibre of $B$ is a twist-fibre of $\mathrm{Sym}^3$

**Theorem 1.** Let $\pi,\pi'$ be unitary cuspidal on $\mathrm{GL}_2/L$ with $\mathrm{Sym}^3$ and $\mathrm{Sym}^4$ cuspidal, and suppose $B(\pi)\simeq B(\pi')$. Then $\mathrm{Sym}^3\pi'\simeq\mathrm{Sym}^3\pi\otimes\chi$ for a Hecke character $\chi$. Moreover $\chi=\mu^3$ for a Hecke character $\mu$, so $\mathrm{Sym}^3(\pi\otimes\mu)\simeq\mathrm{Sym}^3\pi'$.

*Proof.* Write $S=\mathrm{Sym}^3\pi$ and $S'=\mathrm{Sym}^3\pi'$.

1. **Symplectic type.** By Kim's exterior square and Jacquet–Shalika, $\wedge^2S\otimes\omega^{-3}\simeq1\boxplus B$; this is Ramakrishnan 2015, (2.2a). So $L^S(s,S,\wedge^2\otimes\omega^{-3})=\zeta^S(s)L^S(s,B)$ has a pole at $s=1$.
2. **Descent.** By Gan–Takeda, Theorem 12.1(iii)(a), $S\boxtimes\omega^3=\Theta(\tau)$ for a globally generic cuspidal $\tau$ on $\mathrm{GSp}_4$. Theorem 12.1(iv) gives $\phi_{\tau,v}=\phi_{S,v}$ at **every** place. The same holds for $S'$ and $\tau'$.
3. **Local twists.** At every $v$, the $\mathrm{SO}_5=\mathrm{PGSp}_4$ projections of $\phi_{\tau,v}$ and $\phi_{\tau',v}$ are both the parameter of $B_v$. This uses Kim's exterior square with Henniart's local compatibility, and local components of the isobaric sum in step 1. They are conjugate in $\mathrm{GL}_5$, hence in $\mathrm{O}_5=\mathrm{SO}_5\times\{\pm1\}$, hence in $\mathrm{SO}_5$. So $\phi_{\tau',v}\simeq\phi_{\tau,v}\otimes\mu_v$. Both $\tau'_v$ and $\tau_v\otimes\mu_v\circ\lambda$ are generic with parameter $\phi_{\tau,v}\otimes\mu_v$. By Gan–Takeda's Main Theorem (iv) (twisting) and (ii) (a packet has at most one generic member), $\tau'_v\simeq\tau_v\otimes\mu_v\circ\lambda$. At infinity use Langlands' correspondence and the Kostant–Vogan uniqueness of generic members. **This is only an idèlic $\mu=\otimes\mu_v$, possibly non-Hecke.**
4. **A shared constituent.** Consequently $\tau'|_{\mathrm{Sp}_4(\mathbf A)}\simeq\tau|_{\mathrm{Sp}_4(\mathbf A)}$ as abstract representations. Let $\sigma$ be the $\psi$-generic automorphic constituent of $\tau|_{\mathrm{Sp}_4}$; it exists by [Gee–Taïbi §5.1](https://www.numdam.org/item/10.5802/jep.99.pdf#page=34) (some constituent of $\mathrm{Res}\,\tau$ is discrete; take the projection that carries the nonzero $\psi$-Whittaker coefficient). By Gee–Taïbi Lemma 5.1.1 its Arthur parameter matches $B$ almost everywhere, hence equals the simple generic parameter $B$. Arthur's multiplicity formula for $\mathrm{Sp}_4$ (Thm 1.5.2, restated as Gee–Taïbi Conj. 2.5.6 with $m_\psi=1$) has $\bar S_\psi=1$ here. So $m_{\rm cusp}(\sigma)=1$.
5. **The global twist.** Apply Labesse–Schwermer Thm 5.4.1 to $\mathrm{Sp}_4\subset\mathrm{GSp}_4$.
   * **One sector.** $Z_1/Z_0\mathrm{Sp}_4(F)\simeq(F^\times\cap\mathbf A^{\times2})/F^{\times2}=1$ by the local–global principle for squares. So the per-sector caveat of the [sector comparison](https://github.com/jawest/langlands-atg/blob/050d2ad35240c8ded30515fc16b2fdcb36284fe5/research/reductive-reciprocity/FULL-KNOT-LS-SECTOR-COMPARISON.md) is void.
   * **Equal central characters.** $\omega_{\tau'}/\omega_\tau$ is trivial on $\mu_2(\mathbf A)$, hence the square of a Hecke character (because $C_F[2]=\mu_2(\mathbf A)F^\times/F^\times$). So after a Hecke twist $\tau,\tau'$ have equal central characters.
   * **Counting.** Then $1=m(\sigma)=\sum_{M(\tau)}m(\tau\otimes\mu)$ forces $M(\tau)=1$, that is $Y(\tau)=X_{\rm loc}(\tau)X$. Since $\tau'$ contains $\sigma$, $\tau'\simeq\tau\otimes(\chi\circ\lambda)$ with $\chi$ **Hecke**. **Multiplicity one, not the local signs, produces the global character.**
   * **Back to $\mathrm{GL}_4$.** Gan–Takeda 12.1(iv) and strong multiplicity one give $S'\simeq S\otimes\chi$.
6. **The twist is a cube.** Taking $\wedge^2$ gives $\chi^2\omega^3\omega'^{-3}=1$, by comparing the character constituents; $B$ is cuspidal of rank 5. So $\chi=(\chi\omega/\omega')^3$. ∎

The cube twist does not change $\mathrm{Ad}$. Ramakrishnan 2015, Lemma 2.2, then also equalizes the central characters by a cubic twist. So a three-element $B$-fibre becomes three pairwise non-twist-equivalent $\pi_i$ with **identical** $\mathrm{Sym}^3$ and $\omega$. Each pair is in case (b) of Ramakrishnan 2015, Theorem A.

## 3. Three in one fibre

### 3.1 The smallest finite model

* **The finite model.** For $A_5$ the 3-dimensional characters with $\mathrm{Sym}^2-1=5$ are exactly $3$ and $3'$. A "mixed" third class function, agreeing with $3$ or $3'$ class by class but neither, has nonzero mean, so it is not a character. With avatars, therefore, the fibre has two elements (Ramakrishnan 2011). The automorphic problem is that nothing yet forces the third $\pi$ to be "class-consistent".
* **The pair is tempered.** The pair model is Haar measure on $A_5$, which is tempered (sanity check in the replay).

### 3.2 Theorem 2: a coincidence needs non-tempered fourth moment

Use the plain Dirichlet averages $E_s$ of AM §2 (unweighted, all prime powers retained). Rankin–Selberg poles, Shahidi nonvanishing and Landau give $E_s[\mathrm{tr}\,P\,\overline{\mathrm{tr}\,R}]\to\langle P,R\rangle$.

**Theorem 2.** Let $\pi_0,\pi_1,\pi_2$ be unitary cuspidal with $A_i$ cuspidal and pairwise non-isomorphic, and with $B_0=B_1=B_2=B$ cuspidal. Then for each $i$
$$
\liminf_{s\downarrow1}E_s\bigl[X_i^4\,1_{X_i>3}\bigr]\ \ge\ \frac{5-2\sqrt5}{5}\approx0.106 .
$$
If also $E\,X_0X_1X_2=0$, the bound is $3/5$. That holds under AM §1 by AM §3, and independently after Theorem 1 by $\langle\pi_0\boxtimes A_1,\pi_0\boxtimes A_2\rangle=0$ (§5).

*Proof.*
1. **Split the places.** By (D1), split them into the constant locus $C$ and the six swap types (odd index $k$, majority value $\varphi$ or $\varphi'$). Pass to a subsequence along which the swap masses converge. On swap types every polynomial is bounded, so $M_d=\lim E_s[X^d1_C]$ exists, because the full moments do.
2. **The Gram identities.** $\langle P,R\rangle=\delta_{PR}$ for $P,R\in\{1,A_0,A_1,A_2,B\}$, as these are cuspidal and pairwise distinct. This gives 15 linear equations in the 6 masses and $M_0,\dots,M_4$. Their solution set is the line
   $$
   M=(2/5,\,-1/5+\lambda/2,\,1/5+\lambda/2,\,\lambda,\,6/5+3\lambda/2),\qquad
   r_{\rm big}=\tfrac{5-\sqrt5}{50}-\tfrac{\sqrt5}{10}\lambda,\quad r_{\rm small}=\tfrac{5+\sqrt5}{50}+\tfrac{\sqrt5}{10}\lambda .
   $$
   Nonnegativity of $r_{\rm big}$ gives $\lambda\le(\sqrt5-1)/5$. The triple moment forces $\lambda=0$.
3. **The certificate.** Put $p(X)=(X+1)(X-3)X^2$, so $p(X)\le X^4\,1_{X>3}$ on $[-1,\infty)$. Then $E_s[p\,1_C]\to M_4-2M_3-3M_2=3/5-2\lambda\ge(5-2\sqrt5)/5$. Swap places have $X\le\varphi<3$, so $1_C$ can be dropped on the right. The limit is independent of the subsequence. ∎

**Corollary 2′.** If $\pi_0$ satisfies Ramanujan at all places outside a set carrying vanishing $E_s$-mass of $X^4$, then the three $B_i$ cannot coincide. In particular this holds under the Ramanujan conjecture for $\pi$. Then AM §4's index-two accident disappears without $C_3$.

The fourth moment is $E X^4=3$ in total, so a coincidence needs at least a fifth of it from non-tempered places. Kim–Sarnak and the known density bounds for tempered places do not exclude this: non-tempered atoms of large $X$ can sit at large primes with tiny density.

### 3.3 Theorem 3: the symmetric fifth suffices

**Theorem 3.** Under AM §1, suppose $\mathrm{Sym}^5\pi_0$ is weakly automorphic, that is an isobaric automorphic representation of $\mathrm{GL}_6$ matching at almost all places. Then $B_0=B_1=B_2$ is impossible.

*Proof.*
1. **Two poles.** Normalize by Theorem 1. Case (b) of Ramakrishnan 2015, Theorem A, holds for the pairs $(0,1)$ and $(0,2)$. It gives poles of $L^S(s,\mathrm{Sym}^5\pi_0\times(\Pi_{0j}\otimes\omega)^\vee)$ with $\Pi_{0j}=\pi_0\boxtimes\mathrm{Sym}^2\pi_j$, cuspidal by Lemma 2.1(a).
2. **Both lie in $\mathrm{Sym}^5$.** By Jacquet–Shalika both rank-six cusps $\Pi_{0j}\otimes\omega$ occur in the rank-six $\mathrm{Sym}^5\pi_0$. So $\Pi_{01}\simeq\Pi_{02}$.
3. **They are distinct.** By Lemma 2.1(b), $\Pi_{0j}\simeq\mathrm{Sym}^2\pi_0\boxtimes\pi_j$, so
   $$
   L^S(s,\Pi_{01}\times\Pi_{02}^\vee)=L^S(s,\pi_1\times\pi_2^\vee)\,L^S(s,(\pi_1\boxtimes\pi_2^\vee)\times A_0)\,L^S(s,(\pi_1\boxtimes\pi_2^\vee)\times B).
   $$
   Here $\pi_1\boxtimes\pi_2^\vee$ is cuspidal by Ramakrishnan 2000, Theorem M. Every factor is regular and nonzero at 1, so $\Pi_{01}\not\simeq\Pi_{02}$. ∎

**Corollary 3′.** Suppose $\pi_0$ is s-icosahedral with respect to $\pi_1$ in the sense of Ramakrishnan 2011: $L^S(s,\pi_0;\mathrm{Sym}^5)=L^S(s,\mathrm{Sym}^2\pi_1\boxtimes\pi_0\otimes\omega)$. Then a third $\pi_2$ in the fibre is impossible. Either repeat the proof above with this $L$-identity in place of automorphy: it identifies the Satake parameters of $\mathrm{Sym}^5\pi_0$ with those of $\Pi_{01}\otimes\omega$, so the case-(b) pole for the pair $(0,2)$ would give a pole of $L^S(s,\Pi_{01}\times\Pi_{02}^\vee)$. Or, for trivial central character, use that $\pi_0$ is then tempered everywhere (Ramakrishnan 2011, main theorem) and apply Corollary 2′.

## 4. Proposition 4: the obstruction is genuine for pairwise moments

**The law.**
* **Constant locus.** Mass $2/5$, with $X\in\{-1,-1/2,0,1,7\}$ and weights $11/32,16/45,2/7,1/72,11/10080$, and $t=\sqrt{X+1}$ common to all three.
* **Each swap type.** Mass $(5\mp\sqrt5)/100$ on the four $\mathrm{SL}_2(\mathbf F_5)$ swap patterns. Majority $\pm\varphi$ takes the minus sign, majority $\pm1/\varphi$ the plus sign.

**What it satisfies.** Exactly:
1. every Gram identity in the degree-0 block $\{1,A_i,B,\pi_i\boxtimes\pi_j^\vee\}$ and the degree-1 block $\{\pi_i,\pi_i\boxtimes A_j,\mathrm{Sym}^3\}$ (64 identities), in the twist-normalized form forced by Theorem 1 and Ramakrishnan's Lemma 2.1. Isobaric combinations of these objects ($\wedge^2\mathrm{Sym}^3=1\boxplus B$, $\wedge^2(\pi_i\boxtimes\pi_j)=A_i\boxplus A_j$, $\pi_i\boxtimes A_i=\mathrm{Sym}^3\boxplus\pi_i$, and the $\mathrm{GSp}_4$/$\mathrm{Sp}_4$ objects of Theorem 1) add no new pairings;
2. the pointwise relations (D1) and (D2);
3. the triple moment;
4. Ramakrishnan's case-(b) poles $E[\mathrm{Sym}^5(t_0)\cdot\mathrm{tr}\,\Pi_{ij}]=1$ for all three pairs.

Cross-degree pairings vanish when the central-character phase is taken independent and uniform, as they must by rank. Hecke- and $\eta$-twisted pairings vanish similarly.

**Where it fails.** Its only non-tempered atom is $X=7$ ($u=3\pm2\sqrt2$). Kim–Sarnak allows this at primes $q\gtrsim3\cdot10^3$, and its density $4.4\cdot10^{-4}$ is far below the known non-tempered density bounds. It also has $E[\mathrm{Sym}^5(t_0)^2]=33/5$. That is non-integral, and incompatible with an isobaric $\mathrm{GL}_6$ pairing to $1$ with three orthonormal $\Pi_{ij}$. That is Theorem 3 again.

So pairwise moments of the existing lifts cannot exclude three-element fibres. The decision needs (M1), (M2) or (M3).

## 5. Relation to AM §§4, 8

* **AM §4, row $t=2$.** This is exactly (D1). AM §8's statement that "the traces all agree or belong to the two order-five values" is correct. The **triple** version is stronger: the constant/swap split is $2/5$ against $3/5$, with odd-index masses $(5\pm\sqrt5)/50$.
* **The triple moment after Theorem 1.** Here $E X_0X_1X_2=0$ also follows from Lemma 2.1(b) and the factorization in Theorem 3, step 3, because $\langle\pi_0\boxtimes A_1,\pi_0\boxtimes A_2\rangle=0$. AM §3's argument is not needed for it.
* **AM §8's "smaller next target".** It asks for $\limsup$ of the symmetrized mean of $X_iX_jq_2(X_j)$ strictly below 1. On **every** coincidence this mean is $M_4-M_3-M_2=1$ identically along the whole line in Theorem 2's proof, since $q_2$ vanishes on swaps. So the target is equivalent to excluding the coincidence, and no available moment proves it. Corollary 2′ proves it under (M1) and Theorem 3 under (M2), neither using $C_3$.

## 6. What remains open

The coincidence of all three normalized fourth powers is excluded for:
* $\pi$ satisfying Ramanujan, by Corollary 2′;
* $\pi$ with weakly automorphic $\mathrm{Sym}^5$, by Theorem 3;
* the Newton–Thorne Hilbert cases, which already have all lifts by AM §7.

For general Maass-type $\pi$ over general $L$, it is **not** excluded by any combination of currently constructed lifts and Rankin–Selberg theory (Proposition 4). The smallest missing statement is (M1): a quantitative bound $\liminf E_s[X^4 1_{X>3}]<3/5$ for the non-tempered fourth moment of a single $\mathrm{GL}_2$ cusp with cuspidal $\mathrm{Sym}^4$.

## 7. Exact dependencies

**Theorem 1.**
* Kim–Shahidi: existence of $\mathrm{Sym}^3$ (Annals 155, 2002) and cuspidality of $\mathrm{Sym}^3$/$\mathrm{Sym}^4$ (Duke 112, 2002). Local identification of $\mathrm{Sym}^3$ at bad places is **not** needed, since step 3 only uses $\wedge^2$ of the cuspidal $S$.
* Kim, $\wedge^2$ for $\mathrm{GL}_4$ (JAMS 16, 2003), with Henniart's local compatibility (IMRN 2010).
* Jacquet–Shalika, isobaric classification.
* [Gan–Takeda, Annals 173 (2011), Main Theorem (ii),(iv)](https://arxiv.org/pdf/0706.0952#page=1) and [Theorem 12.1](https://arxiv.org/pdf/0706.0952#page=30), also described in [Gee–Taïbi p. 470](https://www.numdam.org/item/10.5802/jep.99.pdf#page=3).
* Arthur, Thm 1.5.2 for $\mathrm{Sp}_4$, via [Gee–Taïbi, Conj. 2.5.6 with $m_\psi=1$, Lemma 5.1.1, Thm 5.1.2](https://www.numdam.org/item/10.5802/jep.99.pdf#page=17). As [Gee–Taïbi state on p. 472](https://www.numdam.org/item/10.5802/jep.99.pdf#page=5), this inherits Arthur's and Mœglin–Waldspurger's dependence on announced cases of the twisted weighted fundamental lemma.
* [Labesse–Schwermer Thm 5.4.1](https://arxiv.org/pdf/1812.03033v2#page=13).
* The local–global principle for squares.

**Theorem 2.**
* Gelbart–Jacquet and Kim–Shahidi, for cuspidality of $A_i$ and $B$ (given in AM §1).
* JPSS/Jacquet–Shalika poles, Shahidi nonvanishing and Landau (AM §2).
* For the constant $3/5$: AM §3, or Theorem 1 together with Ramakrishnan 2015, Lemma 2.1, and Ramakrishnan 2000, Theorem M.

**Theorem 3.**
* Theorem 1.
* [Ramakrishnan 2015, Theorem A, Lemmas 2.1–2.2](https://www.its.caltech.edu/~dinakar/papers/RecovSymmCubes-RamMurtyVolume-ContempMath2015.pdf#page=4).
* [Ramakrishnan 2000, Theorem M](https://arxiv.org/pdf/math/0007203#page=10) and [Thm 4.1.2](https://arxiv.org/pdf/math/0007203#page=46).
* Jacquet–Shalika.

**Corollary 3′.** [Ramakrishnan 2011](https://www.its.caltech.edu/~dinakar/papers/icos-DR-Sha.pdf).

**Not used:** $\mathrm{Sym}^{\ge5}$ automorphy (except as the hypothesis of Theorem 3), Galois representations, or any inference of a global character from local signs.

**Scope.** This is a source-level argument with an exact finite replay. It is not a Lean verification, and it makes no edits to AM or main.
