# Degree-35 analytic input over F: what exists and where it stops

**Review note** on [SYM4-TAIL-AND-DESCENT.md](SYM4-TAIL-AND-DESCENT.md) §§4–7 at 48c3992. The existing bounds are refereed separately; here they are used only as stated, in particular the D-moments (1), the split bound $E_{\rm split}H\ge3$ and the inert means of §5. The [cyclic-cube note at e1308e6](https://github.com/jawest/langlands-atg/blob/e1308e615440ea25b35c1fafd3958cf13ce57546/research/reductive-reciprocity/CYCLIC-CUBE-DESCENT.md) enters only in §1.4 and only with its own hypotheses. The exact replay is `python3 -I check_degree35_analytic.py` here. It uses only the standard library and runs 146 checks in about 3 s.

Notation follows the note: $C$ is the determinant-one cusp on $\mathrm{GL}_5/F$ descending $B$, $c=c_v$ its good Satake class in $\mathrm{SO}_5$, $W$ the standard representation, $y=\mathrm{tr}\,c$, $e=\mathrm{tr}\wedge^2c$, $H=ye-y-e$. Write $q_j=\mathrm{Sym}^{2j}\otimes\omega^{-j}$ for normalized even symmetric powers, so on the symmetric-fourth locus $W=q_2$ and $H=q_1+\dots+q_5$. Let $\xi$ be the cubic character of $L/F$ and $C_k=C\otimes\xi^k$ the three descents.

## 0. Verdict

1. **No unconditional new analytic input closes the gap**, and the obstruction is precise. Call it the *weight-ten wall*. Restricted to the principal $\mathrm{SL}_2$, $H$ contains $\mathrm{Sym}^{10}$.
   - Every available Rankin–Selberg or Langlands–Shahidi $L$-function is built from automorphic objects attached to $C$ or the $\pi_i$. For all exceptional cases this is computed exhaustively here; the classical list is computed through rank 9 and follows by formula in general. Every such function has principal weight at most **9**.
   - Equality holds only for the $E_8$ case of Kim–Shahidi, which produces $\mathrm{Sym}^9$.
   - Consequently every available prime mean sees the D-law only through moments of degree at most four, and explicit moment models keep all of them while making $E H$ arbitrarily large (§2).
2. **New proved local input at inert places, and it is sharp.** The descended class at an inert place lies on the cube-root locus, not on the whole $\mathrm{SO}_5$ torus. The sharp inert bound is $m_*\in[-1.3010,-1.3009]$, improving $-4/3$, with an exact rational certificate and an exact four-atom witness. Hence
   $$\liminf E_{F,x}H\ \ge\ 1+\tfrac23 m_*\ \ge\ 0.13266 ,$$
   improving $1/9$. This is optimal for the available moment data, so a simple-pole allowance can never be leveraged from it (§3).
3. **Realizations (item 1).**
   - Besides degree 50, the same pole test is carried by degree 45, $\wedge^2\wedge^2=\wedge^2\oplus H$, and by degree 40, $S_{(2,1)}=H\oplus\mathrm{std}$.
   - The degree-40 and degree-50 products are **invariant under $C\mapsto C\otimes\xi$**. The degree-45 product of $C_k$ tests the **twisted** function $L(C,H\otimes\xi^k)$.
   - The degree-45 product cannot be controlled without the $\mathrm{GL}_{10}$ lift. That lift alone already excludes coincidence, so the degree-45 route is never the cheaper one (§1).
4. **Mixed pole test (item 3).** $L_L(\wedge^2B\times A_j)$ has a simple pole for each of the three $j$; it is a Langlands–Shahidi function of the $E_7$ case. All three poles are already implied by (1). No available theorem bounds how many degree-three constituents can be detected: that needs the weight-12 diagonal.
   - The sharpest checkable reduction (Theorem C): weak automorphy of $\mathrm{Sym}^6$ of **one** $\pi_i$ on $\mathrm{GL}_7$ already excludes coincidence.
   - It avoids the $F$-level degree-ten lift, $\mathrm{Sym}^5$, $\mathrm{Sym}^{10}$, every analytic property of the degree-35/40/45/50/100 functions, temperedness, and the global cube twist.

## 1. Representations, realizations and normalizations

### 1.1 The weights (exact, check [1]–[3])

Use $\mathrm{Sp}_4$ labels $V(a,b)$, with $V(1,0)$ the spin representation (dimension 4) and $V(0,1)=W$; the highest weight is $a\varpi_{\rm spin}+b\varpi_{\rm std}$. In $\mathrm{SO}_5$ coordinates:

| representation | $\mathrm{Sp}_4$ label | highest weight | dim | principal $\mathrm{SL}_2$ |
|---|---|---|---|---|
| $W$ | $V(0,1)$ | $e_1$ | 5 | $\mathrm{Sym}^4$ |
| $\wedge^2W$ | $V(2,0)$ | $e_1+e_2$ | 10 | $\mathrm{Sym}^2+\mathrm{Sym}^6$ |
| $H$ | $V(2,1)$ | $2e_1+e_2$ | 35 | $\mathrm{Sym}^2+\mathrm{Sym}^4+\dots+\mathrm{Sym}^{10}$ |
| second 35 | $V(4,0)=\mathrm{Sym}^4(\mathrm{spin})$ | $2e_1+2e_2$ | 35 | $\mathrm{Sym}^0+\mathrm{Sym}^4+\mathrm{Sym}^6+\mathrm{Sym}^8+\mathrm{Sym}^{12}$ |

Both 35-dimensional representations have a zero weight of multiplicity 3. Among irreducibles of dimension at most 35, only $1$, spin and $W$ are weight-multiplicity-free. The checked decompositions are
$$
W\otimes\wedge^2W=H\oplus\wedge^2W\oplus W,\qquad
\wedge^2(\wedge^2W)=\wedge^2W\oplus H,\qquad
S_{(2,1)}W=H\oplus W,
$$
$$
\mathrm{Sym}^2(\wedge^2W)=1\oplus W\oplus V(0,2)\oplus V(4,0),\qquad
W\otimes W=1\oplus\wedge^2W\oplus V(0,2).
$$

**The two 35s are not interchangeable.** $V(4,0)$ contains the invariant of the principal $\mathrm{SO}_3$, while $H$ does not.
- For a genuine symmetric-fourth lift $C=\mathrm{Sym}^4\sigma\otimes\omega^{-2}$ over $F$, $L(C,V(4,0))$ has a pole from $q_0$. $L(C,H)=\prod_{j\le5}L(q_j)$ has none, as long as $\mathrm{Sym}^{10}\sigma$ has none.
- Over $L$, under coincidence, the order of $L_L(B,V(4,0))$ is $1+\mathrm{ord}\,L(\mathrm{Sym}^{12})$.

So only $H$ discriminates coincidence from a genuine lift. The two are coupled only through the diagonal of $\wedge^2C$. With the $F$-means $E y=E e=E\,V(0,2)=0$,
$$E_F[e^2]=1+E_F V(4,0)+E_F H.$$

### 1.2 Three realizations of the same test

At good places there are the identities
$$
L(C,S_{(2,1)})=L(C)\,L(C,H),\quad
L(C,\wedge^2\!\circ\wedge^2)=L(C,\wedge^2)\,L(C,H),\quad
L(C,\mathrm{std}\otimes\wedge^2)=L(C)\,L(C,\wedge^2)\,L(C,H).
$$
These have degrees 40, 45 and 50; as $\mathrm{GL}_5$ Schur functors they are $S_{(2,1)}$, $S_{(2,1,1)}$ and $S_{(2,1)}\oplus\wedge^3$.

The factors $L^S(s,C)$ and $L^S(s,C,\wedge^2)$ are holomorphic and nonzero for real $s>1$: their logarithms converge absolutely by the diagonal domination of §5 of the note. They are also holomorphic and nonzero at $s=1$:
- $L^S(s,C)$ by Jacquet–Shalika;
- $L^S(s,C,\wedge^2)$ by [Shahidi 1997, Theorem 1.1](https://www.math.purdue.edu/~fshahidi/articles/Shahidi%20%5B1997%2C%2012pp%5D---On%20non-vanishing%20of%20twisted%20symmetric%20and%20exterior%20square%20L-functions%20for%20GL%28n%29%2Cpdf.pdf), with no pole at $s=1$ because $n=5$ is odd.

Hence the four statements "continues along $[1,39/32]$ with no pole above one, and has order $n$ at one" are **equivalent** for the degree-35, 40, 45 and 50 Euler products.

### 1.3 Twisted normalizations

The $\mathrm{GL}_5$ functors have central degrees $1,2,3,3,4$ for $\mathrm{std},\wedge^2,S_{(2,1)},\mathrm{std}\otimes\wedge^2,\wedge^2\wedge^2$. Since $\xi^3=1$,
$$
L(C_k,S_{(2,1)})=L(C,S_{(2,1)}),\qquad L(C_k,\mathrm{std}\otimes\wedge^2)=L(C,\mathrm{std}\otimes\wedge^2),
$$
$$
L(C_k,\wedge^2\wedge^2)=L(C,\wedge^2\otimes\xi^{2k})\,L(C,H\otimes\xi^{k}).
$$
Here $L(C,H\otimes\xi^k)$ means the $H$ Euler product twisted by $\xi^k(v)$.
- **The degree-40 and degree-50 tests do not depend on which descent is chosen.** Any $C_k$ tests the untwisted $H$, because $L(C_k)$ is invertible on $\Re s\ge1$.
- **The degree-45 test does depend on the choice.** Only the determinant-one descent tests the untwisted $H$; the other two test the twisted functions.

For every polynomial $\rho$ of $\mathrm{GL}_5$, base change gives $\prod_{k}L_F(s,C,\rho\otimes\xi^k)=L_L(s,B,\rho)$. Thus
$$\mathrm{ord}_{s=1}L_L(B,\wedge^2\wedge^2)=\mathrm{ord}_{s=1}L_L(B,H)=\mathrm{ord}_{s=1}L(\mathrm{Sym}^{10}\pi\otimes\omega^{-5}),$$
the other factors $q_1,\dots,q_4$ being invertible on $\Re s\ge 1$ (§4).

### 1.4 The GSp₄ spin description, under the cyclic-cube hypotheses only

Assume the hypotheses of the [cyclic-cube note](https://github.com/jawest/langlands-atg/blob/e1308e615440ea25b35c1fafd3958cf13ce57546/research/reductive-reciprocity/CYCLIC-CUBE-DESCENT.md): the global cube-twist implication with its packet dependencies. Then its $W_F$ is a generic cusp on $\mathrm{GSp}_4/F$ with multiplier $\Omega$; write $\Pi$ for its transfer to $\mathrm{GL}_4$.
- $\wedge^2\Pi=\Omega\boxplus\Omega\otimes B_F$, and $B_F=C$: comparing determinants gives $\Omega^6=\Omega\cdot\Omega^5\det B_F$, so $\det B_F=1$.
- With $\mu$ the multiplier, the identities checked on the $\mathrm{GSp}_4$ torus (check [3]) are
  $$
  \wedge^2V\mu^{-1}=1+W,\quad \mathrm{Sym}^2V\mu^{-1}=\wedge^2W,\quad S_{(3,1)}V\mu^{-2}=\wedge^2W+H,
  $$
  $$
  \mathrm{Sym}^4V\mu^{-2}=V(4,0),\quad S_{(2,1,1)}V\mu^{-2}=W+\wedge^2W.
  $$
- Therefore
  $$
  L(C,H)=\frac{L(\Pi,S_{(3,1)}\otimes\Omega^{-2})}{L(\Pi,\mathrm{Sym}^2\otimes\Omega^{-1})},\qquad
  L(C,\wedge^2\wedge^2)=L(\Pi,S_{(3,1)}\otimes\Omega^{-2}),\qquad
  L(C,V(4,0))=L(\Pi,\mathrm{Sym}^4\otimes\Omega^{-2}).
  $$
- The only new available functions are spinorial:
  - $L(\Pi\times C)$ is $V(1,1)\oplus V(1,0)$;
  - the $E_8$ function $L(\Pi\times\wedge^2C)$ is $V(3,0)\oplus V(1,1)\oplus V(1,0)$, of weight 9.
- $S_{(3,1)}$ of $\mathrm{GL}_4$ is not multiplicity-free and has weight 10 on $\mathrm{Sym}^3$, so it meets the same wall.
- At inert places, the two lifts $\pm g$ of $c_v$ have the same multiplier, and every spinorial character is odd under $g\mapsto-g$.
- The known spinorial means vanish: $L(\Pi)$ and $L(\Pi\times C)$ have no pole, the ranks being different. A sign-symmetric model therefore satisfies them without changing $(y,e,H)$, so they cannot move the inert bound of §3.
- The order of the $E_8$ function at $s=1$ is not known. Over $L$ it contains Kim–Shahidi's $\mathrm{Sym}^9$, of order $-1$, $0$ or $1$.

Conclusion for item 1: **the spin description changes the bookkeeping, not the obstruction.**

### 1.5 Can the degree-45 product be controlled directly?

No. There are three separate reasons.
1. As a $\mathrm{GL}_5$ functor it is $S_{(2,1,1)}$, which has a weight of multiplicity 3. Every Langlands–Shahidi $r_i$ is a constituent of ${}^L\mathfrak n$, whose torus weights are roots, each of multiplicity one. So no $r_i$ on a $\mathrm{GL}_5$ block equals it.
2. As $\wedge^2$ of a $\mathrm{GL}_{10}$ object it is the second Langlands–Shahidi function of $\mathrm{GL}_{10}\subset\mathrm{SO}_{20}$. That requires a generic automorphic representation of $\mathrm{GL}_{10}(\mathbf A_F)$ with parameter $\wedge^2C$. Such a representation already contradicts coincidence by Theorem C′ (§4), without any exterior-square analysis.
3. Its principal weight is 10 (§2).

Analyticity of $L(C,\wedge^2)$ is known. Automorphy of $\wedge^2C$ on $\mathrm{GL}_{10}$ is unknown and by itself decisive. Analyticity of $\wedge^2(\wedge^2C)$ is equivalent to the target.

## 2. The weight-ten wall (item 2)

**Inputs counted as available.**
- *Over $F$*: $C$ and its twists, $\Pi$ (cyclic-cube hypotheses only), $\mathcal A=\mathrm{AI}(A_0)$, $\mathrm{AI}(\pi)$, $\mathrm{AI}(P)$, Hecke characters, and isobaric sums of these.
- *Over $L$*:
  - $\pi_i$, $A_i$, $\mathrm{Sym}^3\pi_i$, $B$;
  - the products $\pi_i\boxtimes\pi_j$ (Ramakrishnan) and $\pi_i\boxtimes A_j$ (Kim–Shahidi);
  - isobaric sums of these.
- *Common property*: at a D-place each standard parameter is a sum of $\mathrm{Sym}^m$ with $m\le4$.
- *Blocks of type $E_6$ and $E_7$* carry no input attached to $C$, since no functoriality into them is known.

**Theorem B.** Feed available inputs into any maximal Levi of a split group, giving $L(s,\pi_M,r_j)$ for $j\ge1$.
- For every split exceptional group the largest principal weight is **9**. It is attained only by $E_8$ with Levi $A_4\times A_3$ (Bourbaki node 5) and $r_1=\rho_4\otimes\wedge^2\rho_5$, with $\mathrm{GL}_4\mapsto\mathrm{Sym}^3$ and $\mathrm{GL}_5\mapsto\mathrm{Sym}^4$.
- Every classical case has weight at most 8. This is computed for $A_{\le9}$, $B_{\le8}$, $C_{\le8}$, $D_{\le9}$, and holds in general because $r_1=\mathrm{std}\otimes\mathrm{std}$ and $r_2\in\{\wedge^2,\mathrm{Sym}^2\}$.
- Rankin–Selberg is the $A_n$ case.
- Quasi-split twisted cases are not tabulated separately: Asai, ${}^3D_4$, ${}^2E_6$, unitary and GSpin. Restricted to $\widehat M$, their $r_i$ are the same tensor products of block representations as in the split form of the same absolute type. So the same bound holds, for example at most 8 for Asai and at most 3 for the triple-Asai ${}^3D_4$ case on $\mathrm{GL}_2$.

Check [6] prints the whole exceptional table. It generates root systems from Cartan matrices, takes graded pieces of $\mathfrak n$, and for every assignment of inputs to each block puts the corresponding coroot in the derived Levi. It also identifies three cases:

| $E_6$ node 3 | $E_7$ node 5 | $E_8$ node 5 |
|---|---|---|
| $A_1\times A_4$, $r_1=\rho_2\otimes\wedge^2\rho_5$ (dims 20, 5) | $A_2\times A_4$, $r_1=\rho_3\otimes\wedge^2\rho_5$ (dims 30, 15, 5) | $A_3\times A_4$, $r_1=\rho_4\otimes\wedge^2\rho_5$ (dims 40, 30, 20, 10, 4) |

**Corollary B1 (no identity).** No product or quotient of available $L$-functions equals $L(C,H)$, nor the degree-40, -45 or -50 product, at almost all places.

Proof:
1. Section 3 of the note provides a D-place outside $S$ with $X>3$, i.e. with real Satake ratio $u>1$.
2. Comparing logarithms at its powers $v^k$ gives an identity of exponential sequences in $k$, whose bases are $u^{m/2}$ times unimodular constants.
3. The term $u^{5k}$ from $\mathrm{Sym}^{10}\subset H$ has no partner, because every available weight satisfies $|m|\le9$.

**Corollary B2 (no upper bound from pole orders).** Theorem B shows that each available character has even part of weight at most 8 on D, hence is a polynomial of degree at most four in $X$. Its odd part has the form $\sqrt{1+X}\cdot(\deg\le4)$.
- So every available prime mean depends on the D-law only through $E[1_DX^k]$ for $k\le4$, which (1) fixes, together with sign-symmetric odd parts.
- Replacing the D-part of any moment model, for instance that of §7, by the escape family of §3 of the note keeps all of these means.
- Along that family $E[1_DH]\to\infty$: at $z=10^4$ it equals 6665.44, exactly checked in [8].
- Combined with §3, every value $E_FH\ge 1+\tfrac23m_*$ is consistent with all available data at $s=1$.

So **excluding the pole requires input of weight at least 10**: $H$ or its degree-40/45/50 forms over $F$, $\mathrm{Sym}^{10}$ over $L$, the diagonal of $\wedge^2B$ (weight 12), or a lift (§4).

**Sources checked against the wall.**

| construction | group and highest weight | hypotheses | analytic control | relevance |
|---|---|---|---|---|
| [Kim–Shahidi, Duke 112 (2002)](https://www.math.purdue.edu/~fshahidi/articles/Kim%20%26%20Shahidi%20%5B2002%2C%2021pp%5D---Cuspidality%20of%20symmetric%20powers%20with%20applications.pdf), Prop. 4.7 (pp. 190–191): case $E_8-2$ of Shahidi, Ann. of Math. 127 (1988) | $M^D=\mathrm{SL}_4\times\mathrm{SL}_5$, $r_1=\rho_4\otimes\wedge^2\rho_5$ | $\pi_1$, $\pi_2$ cuspidal on $\mathrm{GL}_4$, $\mathrm{GL}_5$ | meromorphic, functional equation; with $\pi_1=\mathrm{Sym}^3\pi$, $\pi_2=\mathrm{Sym}^4\pi$, $\mathrm{Sym}^9$ has at most a simple pole or zero at 1 | weight 9 maximum. Over $F$ with $(\Pi,C)$: $V(3,0)+V(1,1)+V(1,0)$, spinorial |
| same paper, Props. 4.4, 4.6, 4.9 (pp. 189–193) | $\mathrm{Sym}^6$, $\mathrm{Sym}^8$ | $\mathrm{Sym}^4\pi$ cuspidal | invertible on $\Re s\ge1$. For normalized $q_4$, divide $L(B\times B)$ by $\zeta L(q_1)L(q_2)L(q_3)$ | used in §4 |
| Langlands–Shahidi $E_7$, $E_6$ (table above) | $\rho_3\otimes\wedge^2\rho_5$, $\rho_2\otimes\wedge^2\rho_5$ | cuspidal inputs | meromorphic, functional equation | over $L$ gives the mixed test; over $F$, $C$ has no $\mathrm{GL}_2$ or $\mathrm{GL}_3$ partner |
| Shahidi 1997, Thm 1.1 | twisted $\wedge^2$, $\mathrm{Sym}^2$ of $\mathrm{GL}_n$, i.e. $V(2,0)$ and $1+V(0,2)$ | cuspidal | nonvanishing on $\Re s=1$ | weight 6 and 8 |
| [Ginzburg–Hundley, "A new tower"](https://arxiv.org/pdf/math/0512093), towers (a)–(c), pp. 2–3, 7 | $\mathrm{Sym}^4$ of $\mathrm{GL}_2$; $\varpi_1+\varpi_2$ of $\mathrm{GL}_3$; $\varpi_2$ of $\mathrm{GSp}_6$; $\varpi_4$ of $F_4$; $\wedge^2\otimes\mathrm{St}$ on $\mathrm{GL}_6\times\mathrm{GL}_2$; $27\otimes2$ on $E_6\times\mathrm{GL}_2$ | generic cuspidal | Eulerian unfolding; the authors note all are Langlands–Shahidi accessible | weight at most 7 with available inputs. $F_4$ and $E_6$ need generic inputs on exceptional groups, which are not available |
| Cai–Friedberg–Ginzburg–Kaplan doubling | $G\times\mathrm{GL}_k$, $\mathrm{std}\otimes\mathrm{std}$ | $\tau$ automorphic on $\mathrm{GL}_k$ | full theory | needs $\tau$ with parameter $\wedge^2C$, i.e. the $\mathrm{GL}_{10}$ lift |
| [Newton–Thorne, arXiv:2212.03595](https://arxiv.org/abs/2212.03595) | all $\mathrm{Sym}^n$ | regular-weight Hilbert forms, totally real field | cuspidal lifts | would exclude coincidence via Theorem C, but **not for Maass forms** |

I found no integral representation, exceptional Levi or transfer whose output contains $V(2,1)$ or $V(4,0)$ of $\mathrm{SO}_5$, $S_{(3,1)}$ of $\mathrm{GL}_4$, or $S_{(2,1)}$/$S_{(2,1,1)}$ of $\mathrm{GL}_5$ fed by $C$. Theorem B explains why none can exist among the Langlands–Shahidi cases.

## 3. Sharp inert bound (best theorem)

**Local shape.** At inert $v$ the cube $c_v^3$ is the principal element at the place $w$ above $v$. Hence the spectrum of $c_v$ is $\{1,\alpha^{\pm1},(\zeta\alpha^2)^{\pm1}\}$ with $\zeta^3=1$.
- In the non-tempered case $\zeta=1$ and $\alpha>1$ is real (§5 of the note), so $c_v$ is principal with $X>3$.
- In the tempered case $\alpha=e^{i\theta}$. The locus $\zeta=e^{4\pi i/3}$ is the reflection $\theta\mapsto-\theta$ of $\zeta=e^{2\pi i/3}$ (checked by the addition formula).
- With $a=2\cos\theta$, $b=2\cos(2\theta+2\pi k/3)$, we have $y=1+a+b$ and $e=2+a+b+ab$.

**Theorem A.** Take any probability law on this locus with $E[1,y,y^2,e]=(1,0,1,0)$. These are the inert means of §5 of the note. Using the $\xi$-twisted standard, Rankin–Selberg and exterior-square functions of $C$, they also hold separately in each of the two inert Frobenius classes. Then
$$E[H]\ \ge\ m_*,\qquad -1.3010\le m_*\le-1.3009,$$
and $m_*$ is the exact minimum. Consequently
$$
\liminf E_{F,x}H\ \ge\ \tfrac13\cdot3+\tfrac23\,m_*\ \ge\ 0.132667\quad(\text{sharp value }0.13271\ldots).
$$

*Certificate* (check [7]). Set
$$
\lambda=(\lambda_0,\lambda_1,\lambda_2,\lambda_3)=(-1.3010-\lambda_2,\ -0.46671837,\ -0.48999745,\ -0.38382642),
$$
with all entries exact decimals. Let $g=H-\lambda_0-\lambda_1y-\lambda_2y^2-\lambda_3e$. Then $g\ge0$ on the locus:
- **On the principal branch**, for every $X\ge-1$, which covers the tempered and non-tempered cases together: a Sturm count gives no roots and $g(-1)>0$.
- **On the $\zeta\ne1$ branch**:
  - evaluate exactly in $\mathbf Q(\sqrt3)$ at rational points $\cos\theta=(1-t^2)/(1+t^2)$, $\sin\theta=2t/(1+t^2)$;
  - add the bound $|g''(\theta)|\le596.6$, obtained from coefficient sums over $|a|,|b|\le2$;
  - add adaptive bisection, 218 evaluations in all.

So $E[H]\ge\lambda_0+\lambda_2=-1.3010$.

*Witness.* Take four atoms: $X=-1$ on the principal branch, and $t=-4.919$, $-1.503$, $-1.499$ on the $\zeta=e^{2\pi i/3}$ branch. Their weights are solved exactly in $\mathbf Q(\sqrt3)$ and are positive. The result is $E[H]=-1.3009184\ldots$.

The continuous optimum, found by Newton refinement of complementary slackness and used only for orientation, has three atoms:
- $(y,e,H)=(1,-2,-1)$;
- $(-2.78155,1.79102,-3.99129)$;
- $(-0.29918,1.10814,-1.14050)$.

The weights are $0.373,\,0.075,\,0.552$ and the value is $m_*=-1.30093448$.

**What it changes.**
- It is genuine new information about the descended cusp at places that are invisible upstairs. The improvement over the full-torus bound $-4/3$ is small.
- It does **not** reach the simple-pole level. For that, the forced lower bound would have to exceed 1.
- The bound is attained by moment data: the §7 split law gives exactly $E_{\rm split}H=3$, check [8]. Corollary B2 then realizes every larger value. So no argument through prime means can force more than order one.
- Restricting to $\zeta=1$ (principal only) would give $-1$ and $E_FH\ge1/3$, but tempered inert places with $\zeta\ne1$ are not excluded.

## 4. Mixed pole test on $\wedge^2B$ and the sharpest reduction (item 3)

**Proposition (pairings).** Assume coincidence, so $\wedge^2B=\mathrm{Sym}^6\pi_j\otimes\omega_j^{-3}\oplus A_j$ at good places for each $j$. Then
$$
L^S_L(s,A_j\times\wedge^2B)=\zeta_L^S(s)\,L^S(s,A_j)\,L^S(s,B)^2\,L^S(s,q_3(\pi_j))\,L^S(s,q_4(\pi_j)) .
$$
This is $(q_1+q_3)q_1=q_0+q_1+2q_2+q_3+q_4$, a **simple pole** for each $j=0,1,2$, the other factors being invertible on $\Re s\ge1$ (§2 table). It is the first Langlands–Shahidi function of $E_7$ node 5, so it also has meromorphic continuation as an object of its own.

Over $F$, $L_F(s,\wedge^2C\times\mathcal A)=L_L(s,\wedge^2B\times A_0)$ has a simple pole. The other pairings:
- with $1$: order 0;
- with $B$: this is the over-$L$ degree-50 product, of order $\mathrm{ord}\,L(\mathrm{Sym}^{10})\ge3$;
- the diagonal: order $2+Eq_5+Eq_6$, from $e^2=2+2q_1+4q_2+3q_3+3q_4+q_5+q_6$.

**The three poles are implied by (1).** On D, $eX=X^4-2X^3+X$ has mean $(6-0-1)/5=1$; off D, $e=0$ because $e\equiv0 \bmod X^2-X-1$. So $E_L[eX_j]=1$ for every $j$, and the test adds no constraint.

**Counting.** Bessel's inequality bounds the number of orthonormal degree-three families detected by $e$ by $E[e^2]=2+Eq_5+Eq_6$, a quantity of weight 12. Nothing available bounds it. Since $Eq_5\ge3$ is forced, even the Bessel requirement $Eq_5+Eq_6\ge1$ is satisfied as soon as $Eq_6\ge-2$. **So no available theorem limits detection without a lift.** The count becomes contradictory as soon as the complement of $A_i$ in $\wedge^2B$ is automorphic:

**Theorem C (GL₇ reduction).** Assume coincidence. If for **one** $i$ there is an isobaric automorphic $\Sigma$ on $\mathrm{GL}_7(\mathbf A_L)$ with $\Sigma_w\simeq\mathrm{Sym}^6\pi_{i,w}\otimes\omega_{i,w}^{-3}$ at almost all $w$, we get a contradiction.

*Proof.*
1. For $j\ne i$, $L^S(s,\Sigma\times A_j^\vee)=L^S(\wedge^2B\times A_j)/L^S(A_i\times A_j)$ has a simple pole at one. The denominator is invertible at $s=1$ since $A_i\not\simeq A_j$.
2. Write $\Sigma=\boxplus\sigma_k|\cdot|^{t_k}$. A pole requires some $\sigma_k\simeq A_j$ with $t_k=0$; zeros of the other factors can only lower the order.
3. Hence $\Sigma=A_{j_1}\boxplus A_{j_2}\boxplus\chi|\cdot|^t$.
4. At every swap place the leftover value is $q_3(X_i)-X_{j_1}-X_{j_2}=-r^2$, where $r=(1\pm\sqrt5)/2$ is the majority value (check [5]).
5. $|{-r^2}|=\varphi^{\pm2}$ cannot equal $Nw^t$ for every place of a set of positive density (3/5 by (1)). ∎

**Theorem C′.** The same conclusion holds if $\wedge^2B$ is weakly automorphic on $\mathrm{GL}_{10}/L$; this is equivalent to Theorem C, since $\wedge^2B=\Sigma\boxplus A_i$. It also holds if $\wedge^2C$ is weakly automorphic on $\mathrm{GL}_{10}/F$, which implies the $L$-version by base change; there the leftover is $e-\mathrm{tr}\,\mathcal A=-r^2$ at split swap places.

**What Theorem C uses:**
- coincidence;
- Kim–Shahidi invertibility of $q_3,q_4$;
- Jacquet–Shalika poles and classification;
- invertibility of $L(A_i\times A_j)$ at $s=1$;
- positive density of swap places.

**What it avoids:**
- the degree-ten lift over $F$;
- $\mathrm{Sym}^5$ (cf. §6 of the note);
- $\mathrm{Sym}^{10}$;
- analytic continuation or pole orders of the degree-35/40/45/50/100 functions;
- determinants;
- temperedness;
- the global cube twist and the cyclic-cube packet hypotheses.

It is checkable in the sense that every factor other than the hypothesis is an available $L$-function. Its single hypothesis sits exactly at the Kim–Shahidi frontier: $L(\mathrm{Sym}^6)$ is analytically controlled, but automorphy is open.

## 5. Remaining gap and recommendation

**Gap.** Excluding coincidence for Maass forms needs one input of principal weight at least 10. Any one of the following suffices:
1. **Regularity at one.** Regularity at $s=1$ of any of the equivalent degree-35/40/45/50 functions over $F$. The degree-40 one is $L(C_k,S_{(2,1)})$, for any $k$.
2. **Bounded order.** $\mathrm{ord}_{s=1}L(\mathrm{Sym}^{10}\pi\otimes\omega^{-5})\le2$ over $L$.
3. **A lift.** Weak automorphy of $\mathrm{Sym}^6\pi_i$ (Theorem C), of $\mathrm{Sym}^5\pi_i$, or of $\wedge^2B$.

Theorem B shows the Langlands–Shahidi and Rankin–Selberg universe stops at weight 9. Theorem A and Corollary B2 show prime means at $s=1$ cannot force more than an order-one pole.

**Recommendation for Astra.** Stop refining prime moments and combinations of available $L$-functions: Theorem A is sharp and Corollary B2 proves such combinations cannot exclude the pole. Record the problem as the single weight-ten statement. The cleanest choice is Theorem C, which needs one $\mathrm{GL}_7$ lift of one $\pi_i$. Use the normalization-free degree-40 function $L(C_k,S_{(2,1)})$ whenever an analytic formulation is needed.

## Sources and replay

- `check_degree35_analytic.py` contains:
  - [1]–[3]: $B_2$/$\mathrm{GSp}_4$ identities by weight multisets and Kostant's multiplicity formula;
  - [4]–[5]: the mixed test and the conditional swap identities in $\mathbf Q(\sqrt5)$;
  - [6]: the Langlands–Shahidi budget;
  - [7]: the inert certificate and witness;
  - [8]: the §7 D-law in $\mathbf Q(\sqrt{10})$ and the escape family.
- Primary sources are linked in the table above. The cyclic-cube note is used only in §1.4. Arthur–Clozel and Jacquet–Shalika are as cited in the note.
