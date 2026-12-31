# Distinct fourths in the aligned cubic orbit

## 1. Results

Use the [rank-nine guide](RANK-NINE-READING-GUIDE.md) and [AM](https://github.com/jawest/langlands-atg/blob/ba79d449a40974ab6ceaed610f64106032f3d7f7/research/reductive-reciprocity/ALIGNED-ADJOINT-MOMENTS.md) §§1–5,8. Let $K/F$ be locally cyclic with group $C_3^2$, $U$ a line, $L=K^U$, $\theta$ generating $\mathrm{Gal}(L/F)$ and $\eta$ a character cutting out $K/L$. Write
$$
 \pi_i=\pi^{\theta^i},\quad A_i=\mathrm{Ad}\,\pi_i,\quad
 B_i=\mathrm{Sym}^4\pi_i\otimes\omega_{\pi_i}^{-2}
 \quad (i\bmod 3)
$$
for a unitary cuspidal $\mathrm{GL}_2/L$ representation. Assume $A_i,B_i$ cuspidal, the **fourths pairwise distinct**, and $\sigma_i=\lambda^{\theta^i}A_i$ pairwise unrelated by Hecke twisting with distinct cuspidal base changes to $K$. Here $\lambda$ is unitary with $\lambda^\theta/\lambda=\eta^{-b}$, $b=1,2$. At good primes $w$ with $\eta(w)\ne1$ call pairwise distinct adjoint traces **separation**. They give failures of the aligned test because the adjoint characteristic polynomial is $t^3-Xt^2+Xt-1$, and the cubic-fixed alternative forces zero traces. All statements concern the two nonidentity classes **together**, unless specified.

* **Unconditional propagation.** There cannot be a finite nonempty set of good separations. More strongly, one can force infinitely many from a **bad** place. At a finite $w$ where the three local two-dimensional Weil representations before monodromy split into characters, write $r_i$ for their ratios. It suffices that for one $h\in L_w^\times$ with $\eta_w(h)\ne1$ the three $r_i(h)$ be distinct up to inversion. This includes a ramified family with no good witness prescribed. Section 3 realizes it by Maass forms over any such $L$.
* **Conditional density.** With just the cuspidal normalized symmetric sixth added, one sign test on a genuine triple correlation suffices for positive lower relative Dirichlet density (§5). It has no pair terms of index above two after centering. There is also a version with **no further lift**, using one signed Euler product and allowing a pole of order up to 101 (§6). These are new analytic hypotheses, not consequences of the fourth lift.
* **Mixed transfer alternative.** Two cuspidal weak products $A_0\boxtimes B_1,A_0\boxtimes B_2$ suffice for infinitude without any further symmetric power. With the sixth they give positive lower **natural** density in each nonidentity class (§7). A version assuming only isobaric products uses the sixth and eighth. The rank-15 products are not presently supplied here.

In particular, the general fixed-form question is **open** in this note. The [compact cutoff](https://github.com/jawest/langlands-atg/blob/5462891c88cc58a501a589c40cdeecb692814747/research/reductive-reciprocity/COMPACT-ADJOINT-CUTOFF.md) and [thirteenth-marginal test](https://github.com/jawest/langlands-atg/blob/1195978c1ee383cccc555937e2e783808abd063f/research/reductive-reciprocity/THIRTEENTH-MARGINAL-SEPARATION.md) concern a different list of inputs. We do not optimize that list.

## 2. A functional equation detects a single discrepancy

At any good power let $u_i$ be the powered Satake ratio, $X_i=1+u_i+u_i^{-1}$, $Y_i=X_i^2-X_i-1$. In particular $X_i=-1$ means order **two**. Put
$$
 p_{ij}=X_iY_j,\quad W_{ij}=p_{ij}-p_{ji}=(X_j-X_i)(1+X_iX_j),\quad
 D=W_{01}+W_{12}+W_{20}.
$$
Then $D=\det(1,X_i,X_i^2)_{i=0}^2$ (rows indexed by $i$). View
$$
 V=\sum_i(A_i\otimes B_{i+1}-A_{i+1}\otimes B_i)
$$
as virtual **local** data. Its standard function globally is just a quotient of six established Rankin–Selberg functions. A repeated trace gives a fixed repeated pair at every power, by inversion of the ratio. If separation occurs only finitely often, the virtual data
$$
                         (1-\eta)V                                      \tag{1}
$$
are zero in the semisimple representation ring of unramified parameters almost everywhere. Indeed every positive power trace vanishes, including at primes with $\eta(w)=1$. Logarithms of the local determinants give the claim. The same holds for duals and for arbitrary character twists. This statement uses exact local polynomials, without averaging.

**Local extraction lemma.** Consider a finite integral combination of local tensor parameters from global GL pairs, allowing standards, isobaric inputs and twists. Suppose the combination is zero as unramified semisimple data almost everywhere. At each finite place its underlying Frobenius-semisimple Weil representation, ignoring $N$, has zero virtual multiplicity at every one-dimensional constituent.

**Proof.** Use the global functional equations for the pairs, also after twisting the combination by any unitary Hecke character. Outside the exceptional set the partial products and their duals cancel identically, first far right and then by continuation. At a new place of ramification of the twist they still cancel by equality of the original unramified parameters. Thus the product of local gamma factors on the exceptional set is one, up to harmless zero-free exponentials if different conductor conventions are used.

Fix the place of interest. Prescribe the twist on its units arbitrarily. On the units at every other exceptional finite place prescribe a sufficiently ramified character to kill inertia invariants of all the tensor parameters and their duals. This is possible since each inertia image is finite. The finite product of these unit groups embeds as a compact subgroup of the idèle class group (a diagonal element supported there is trivial). Character extension for locally compact abelian groups gives the required global twist. The other finite gamma factors are now monomials. The archimedean factors have divisors on finitely many horizontal lines, from shifted real and complex gamma factors. A nonempty divisor in $\mathbf C^\times$ of a rational function in $T=q^{-s}$ repeats with unbounded imaginary parts. Thus the chosen finite gamma quotient has empty divisor there.

Here is exactly what this recovers. Use Frobenius with norm $q^{-1}$. On the inertia-fixed **underlying** representation after twist let $m(\alpha)$ be the signed multiplicity of eigenvalue $\alpha$. Up to a monomial the gamma quotient is
$$
 \prod_\alpha \left(\frac{1-\alpha T}{1-q^{-1}\alpha^{-1}T^{-1}}\right)^{m(\alpha)} .
$$
For $N=0$ this is local compatibility for pairs. For a Jordan string $\alpha,q^{-1}\alpha,\ldots,q^{1-d}\alpha$ cancellation leaves the numerator from the bottom and denominator from the dual of the top, precisely the two kernel factors. The inertia-fixed part is a sum of such strings. Empty divisor implies equal multiplicities along each $q^\mathbf Z$ orbit, hence zero by finite support. Varying the unit character extracts every character summand, since a Frobenius eigenline fixed by inertia after twist is a Weil character. No local converse theorem for character twists is being assumed. $\square$

For use at bad places we justify the split Weil descriptions of the lifts even starting with weak transfers. Write $S_m=\mathrm{Sym}^m\pi$ for $m=0,\ldots,4$ without normalization. At almost all places
$$
 \pi\otimes S_{m-1}= S_m + \omega_\pi S_{m-2},\qquad m=2,3,4 .
$$
Apply the lemma inductively. When the original underlying Weil representation splits into characters, the tensor on the left and the lower summand on the right have the expected character decompositions. The resulting prescribed characters of $S_m$ already exhaust rank $m+1$. This proves the assertion ignoring $N$, which is all that is required. Under our assumptions the cube is cuspidal by Kim–Shahidi. The same reasoning works with the isobaric lifts in the exceptional cases.

Now apply the lemma to (1). At the specified split-Weil place this gives equality of virtual sums of characters. Evaluating at $h$ gives
$$
 (1-\eta_w(h))\prod_{i<j}(x_j-x_i)=0,\qquad
 x_i=1+r_i(h)+r_i(h)^{-1}.
$$
This proves propagation. At a good separated prime use a uniformizer. Nothing says that a single pair must match for all $h$.

**Refinement.** In any fixed elementary abelian cubic extension of $L$ containing $K$, one good unramified separation propagates to infinitely many in the **same Frobenius line**. Replace $1-\eta$ by the indicator of the two nonzero points of that line, times the group order. This is an integral combination of characters by Fourier inversion (the two values sum to 2 or $-1$). A power of a point outside the line cannot enter its nonzero part. This is why the same proof works and why it does not automatically isolate a single generator.

## 3. An unconditional Maass family

Choose an unramified prime $v$ of $F$ with Frobenius in $U-\{1\}$ and $q=Nv>43$ by Chebotarev. Identify the completions at its three primes of $L$ with $F_v$. Prescribe unitary principal series with inducing characters on units $(1,\tau^{m_i})$, for $m_i=1,2,4$ respectively, where $\tau$ generates the character group of the residue field. Allow arbitrary unramified unitary parts. At a fixed one of the three primes the conjugates have exactly these three unit ratios up to inversion and permutation.

For a lift $a$ of a residue generator and uniformizer $\varpi$, test $h=\varpi a^j$. Each equation $r_i(h)=r_l(h)^{\pm1}$ for $i<l$ cuts out at most $6$ residues of $j$ modulo $q-1$ by the nonzero signed exponent differences. Six equations cannot cover them. Also $\eta_w(h)\ne1$. Thus the ramified local condition forces infinitely many good separations.

Here are details ensuring actual global examples.

1. At another finite place prescribe an unramified unitary twist of Steinberg. At infinity choose bounded open boxes of spherical tempered principal series away from singular parameters, with nonzero spectral differences. Use $G=\mathrm{GL}_2/L$ and $S$ consisting of infinity and these four finite places. Work modulo the global positive norm direction as in Finis–Lapid–Müller. The specified tempered families admit a relatively compact Jordan measurable subset of positive Plancherel measure. Indeed the principal series conditions select open pieces of regular unitary induction tori, and the Steinberg twists form a discrete-series-mod-center component of positive formal degree. Take small closed boxes with boundary measure zero in these parameters. On $G(L_S)^1$ remove the one common real norm twist using the positive central splitting at infinity. This does not affect any ratio or finite unit condition.
2. Take principal congruence level outside $S$ at increasing powers of one further finite prime. [Finis–Lapid–Müller, Theorem 1.3, definition on pp. 3–4 and Remark 1.1](https://arxiv.org/pdf/1208.2257#page=4) gives positive limiting volume-normalized cuspidal multiplicity in this box, weighted by dimension of level invariants. One may take arbitrarily many disjoint smaller positive boxes in an archimedean spectral difference. This gives infinitely many even up to Hecke twist. Extend from the norm-one adelic group trivially in the positive central direction. These are unitary Maass-type cusps. No equidistribution at varying primes for an individual cusp is asserted.
3. The Steinberg place excludes dihedral induction (a quadratic character induction has $N=0$), and excludes the other two solvable polyhedral exceptions. For detail, the adjoint and cubic lifts of a special representation have one special string each, of lengths 3 and 4, by local compatibility of the adjoint and cube. A cubic self-twist of the adjoint would make it automorphically induced from a character of a cubic extension, impossible for a single string. Once the cube is cuspidal, a quadratic self-twist would make it induced from rank two, again impossible. Equivalently use cyclic base change to the inducing field: locally the string stays of full length, whereas the base change is a sum of lower ranks. Apply Kim–Shahidi Theorem 3.3.7. For this argument only the adjoint and cube need compatibility with $N$.
4. At the three tagged places the adjoint unit spectra $\{1,\tau^{\pm m_i}\}$ differ, as do the fourth spectra with exponents $0,\pm m_i,\pm2m_i$. They still differ on restriction to the unramified cubic extension. The unique trivial unit line in the adjoint excludes an unramified nontrivial cubic self-twist there by its Frobenius eigenvalue. Thus the adjoint base changes are cuspidal. Self-dual determinant-one degree-three cusps that match up to a twist must agree: the twist is cubic by determinants and its inverse works as well by duality. The same holds upstairs. This verifies the unrelatedness and distinctness conditions even after the scalar twists of the problem.
5. For either $b$ an aligning unitary $\lambda$ exists. Write $C_L$ for idèle classes. The kernel of $c\mapsto\theta c/c$ is the image of $C_F$ by Hilbert 90. The character $\eta$ is pulled back by norm from a cubic character of $F$ (extend the character of $U$ to $C_3^2$), so is trivial on this kernel. The image is compact since the norm-one classes are compact and the positive norm direction splits invariantly. Descend $\eta^{-b}$ to the image and extend to $C_L$, taking the convention $\lambda^\theta(c)=\lambda(\theta c)$.

One can avoid even the local monodromy assertion in step 3. Keep the Steinberg place and the auxiliary level prime fixed. All possible nontrivial self-twist characters of $\pi$, its adjoint and its cube in the three successive exceptions are quadratic or cubic and unramified outside these finite places and the three tagged places. Indeed at other finite places §2 gives unramified underlying Weil representations, which cannot be preserved by a ramified twist. There are finitely many such characters by local finiteness of square and cube classes and ray class finiteness. For each choose a new unramified prime where it is nontrivial. Add these primes to $S$, imposing unramified tempered principal series with nonzero traces of powers $\mathrm{Sym}^j$ for $j=1,2,3$ at the first Frobenius. These are open positive-measure conditions after deleting finitely many ratios. This introduces no new ramification. The three self-twist alternatives are now excluded directly. This variant supplies the family using just the weak lifts and §2.

## 4. The powered measure and available pairings

For a stable finite deletion use
$$
 E_s f=\frac1{2\log(1/(s-1))}\sum_{w,k\ge1}
 \frac{|1-\eta(w)^k|^2 f(w,k)}{k(Nw)^{ks}} .
$$
The sum is over good $w$ and all positive $k$. Its mass tends to one. For unitary cusps $P,R$ the limit on powered trace times conjugate trace is
$$
 [P=R]-\tfrac12[P=R\eta]-\tfrac12[P=R\eta^2].                   \tag{2}
$$
Use the partial Rankin poles and nonvanishing at one, expanding $2-\eta^k-\eta^{2k}$. Positivity and Landau give absolute convergence of the diagonal logarithms right of one, then Cauchy–Schwarz gives the mixed case. Without filter and with denominator $\log(1/(s-1))$ only the first term occurs. Self-dual cusps matching up to a cubic twist agree, by dualizing twice in the sense of comparing the two inverse twists. The $A_i$ have no vertical self-twist by base change, the $B_i$ by rank.

Write $q_r(X)=\sum_{a=-r}^r u^a$, so $q_0=1,q_1=X,q_2=Y$ and $q_rq_l=\sum_{j=|r-l|}^{r+l}q_j$. Unitarity gives $X\ge-1$. For the distinct fourths the seven labels $1,A_i,B_i$ have identity Gram matrix. In particular the marginal moments through four are $(1,0,1,1,3)$, and $E_s X_i^a X_j^c\to E X_i^a E X_j^c$ for $i\ne j$, $0\le a,c\le2$. Here $E$ denotes a proved limit.

The mixed transfers $P_{ij}=\pi_i\boxtimes A_j$ for $i\ne j$ are cuspidal by Kim–Shahidi and Ramakrishnan–Wang. The norm $(1+X_i)X_j^2$ has mean one, excluding a vertical self-twist. The two with fixed first label have the same dualizing twist $\omega_i^{-1}$, so a cubic cross-match would be equality. To recall why impossible, write $a_i=1+X_i$. Equality and rotation imply that $a_i>0$ forces the remaining two equal. On this support all entries are equal or at most one is nonzero. Put $S=\sum a_i$ and $P=a_0a_1$, independent of the chosen pair. The moments above give
$E(S,S^2,P,P^2,SP)=(3,12,1,4,6)$, hence $E(S-P-2)^2=0$. On constant triples $a_0^2(a_0-2)$ agrees with $(a_0-2)P$, whose whole mean is zero and which vanishes elsewhere. On the remaining triples it equals $a_0^2(S-P-2)$ with negligible mean by Cauchy–Schwarz and the fourth moment. This contradicts $Ea_0^3-2Ea_0^2=5-4$. Thus (2) on the cross-pair gives $E X_0X_1X_2=0$.

Higher powers cost $o(1)$ for bounded indicators only. A distinct triple at a power implies a distinct triple at its prime. The contributing primes of $L$ are above split primes of $F$ since the group is elementary abelian of exponent three. Three primes of equal norm contribute for each $v$ of type $U$, with the same distinction event. Thus positive lower mass of distinction gives positive lower relative Dirichlet density downstairs too.

## 5. One genuine triple sign with the sixth

Put
$$
 G=W_{01}W_{12}+W_{12}W_{20}+W_{20}W_{01},\qquad
 2G=D^2-\sum_{i<j}W_{ij}^2.                                      \tag{3}
$$
Write $M_{abc}$ for the average of $q_a(X_i)q_b(X_j)q_c(X_k)$ over all six permutations of the labels. Direct multiplication gives
$$
 G/3=2M_{321}+M_{221}+M_{211}-M_{411}-M_{311}-M_{222}
       -M_{111}-M_{220}-M_{110}.                               \tag{4}
$$
The last three terms have zero limiting means by §4. Index four in $M_{411}$ is just a polynomial.

**Theorem.** Assume $Q_i=\mathrm{Sym}^6\pi_i\otimes\omega_i^{-3}$ are realized weakly by unitary cusps (one suffices by rotation). If
$$
                         \liminf_{s\downarrow1} E_s G\ge0,           \tag{5}
$$
there is positive lower relative Dirichlet density of separation. Only the first six triple terms in (4) need testing.

**Proof.** The sixth has rank seven, no vertical self-twist, and trace $q_3=X^3-2X^2-X+1$. Its diagonal and the lower powers give $E X_i^6=15$ by (2) and the product rule, so all degree-six terms converge absolutely for fixed $s>1$ near one with bounded normalized absolute moments. No uniform integrability at degree six follows. But the **positive part** of $G$ is only $O(R^5)$ for $R=\max(2,X_0,X_1,X_2)$. Indeed after sorting $x\ge y\ge z\ge-1$,
$$
 2G\le D^2-W(x,y)^2\le
 (x-y)^2\big[(x+1)^2(y+1)^2-(xy+1)^2\big].
$$
The degree-six terms on the right cancel.

If the lower density is zero, take a sequence of the powered measures on which the distinct mass tends to zero. This is possible by the bounded indicator assertion of §4. On repetitions $G\le0$, so the positive part tends to zero in mean by the fifth-degree bound and truncation. By (5) the negative part also tends to zero. Pass to a weak probability limit by tightness. It is supported on repetitions, and by (3) and lower semicontinuity all three $W$ vanish almost surely. All moments of degree at most five pass to the limit.

For a pair $x,y$, put $p=xq_2(y)$ and $p'=yq_2(x)$. The powered mean of
$$
 pp'=(q_1+q_2+q_3)(x)(q_1+q_2+q_3)(y)
$$
tends to $[Q_i=Q_j]$ by (2). If the sixths are distinct, the negative part is uniformly integrable since $xq_2(x)$ is bounded below and grows cubically. Thus the limiting law has integral of $pp'$ at most zero (truncate from above). But $p=p'$ there, so all directed $p$ vanish. Either all $X_i=0$, or a nonzero $X_i$ forces both remaining $Y$ to vanish, whence all $Y$ vanish. In either case $Y_i=Y_j$, contradicting the retained $E(Y_i-Y_j)^2=2$.

If two sixths agree then all agree. The limit is supported on pairs with equal full sixth spectra, a closed condition since all the power traces are polynomials. On a mismatch $xy=-1$ by $W=0$. Equality of $q_3$ then implies $(x+y)(x+y-2)=0$. Sum zero would give $1,-1$, whose ratios have orders four and two and cannot generate the same group from the sixth spectra. Sum two gives
$(x-y)(q_2(x)-q_2(y))=(x-y)^2$.
The identity also holds at agreement. Its two limiting means are zero and two, a contradiction. $\square$

**Pole convention.** An integral polynomial in tensor characters at good places defines a virtual good Euler product by multiplication and division, or equivalently by its log series on powers. The filtered product for $H$ is
$$
 \mathcal F(H)=L^S(H)^2/(L^S(H\otimes\eta)L^S(H\otimes\eta^2)).
$$
Its real logarithm divided by $2\log(1/(s-1))$ equals $E_s H$ wherever absolutely convergent. For §5 take $H$ equal to $-6$ times the first six terms on the right of (4), including their coefficients. The sixth provides convergence for real $s>1$. Holomorphy of this one quotient at one from the right gives (5) since the log is bounded above. No individual continuation or nonvanishing is needed.

## 6. One signed pole test without a higher lift

One may trade the sixth for a marginal correction and a pair correction. Define
$$
 F_*=\sum_{i<j}p_{ij}p_{ji},\qquad
 H_*=\sum_i(X_i^6-15)+2^{18}(F_*-G).
$$
Here $F_*$ uses only $q_1+q_2+q_3$ on each side as in §5. From (3)
$$
 H_*=\sum_i X_i^6-45+2^{17}\left(\sum_{i\ne j}p_{ij}^2-D^2\right). \tag{6}
$$
These large multipliers are convenient integers. In $F_*$ delete terms of pair indices both at most two. In $G$ delete the last three terms of (4). In each $X^6-15$ retain just
$$
 q_6+5q_5\ \equiv\ u^6+u^{-6}+6(u^5+u^{-5}).
$$
These reductions are modulo terms of limiting mean zero with logarithms convergent to the right of one (use §4 for marginals through four). The symmetric sums defining $G$ with the factor 3 in (4) have integral multiplicities. Call the reduced expression $H_0$.

**Theorem.** It suffices for positive lower relative Dirichlet density that $\mathcal F(H_0)$ be meromorphic along the real segment $[1,23/16]$ from the right, with no real pole above one and pole order **less than 102** at one. No individual meromorphy is required. Alternatively assume just convergence for $s>1$ near one and $\limsup E_s H_*<51$.

**Proof.** On the full domain $H_*\to+\infty$ with $R$ of §5, since $G^+=O(R^5)$ and $F_*^-=O(R^3)$. Put $Z=\sum_{i<j}(Y_i-Y_j)^2$, of mean tending to 6. We claim
$$
 16 Z\le 2^{17}\sum_{i\ne j} p_{ij}^2+\sum_i X_i^6.
$$
For $R\ge16$ use $|Y_i|\le R^2$ and $Z\le12R^4$. Otherwise for each pair
$|Y_i-Y_j|\le64(|p_{ij}|+|p_{ji}|)$.
If both $|X|$ are at least $1/4$ this follows with 4. If both are smaller then both $|Y|\ge11/16$ and $|Y_i-Y_j|\le(3/2)(|X_i|+|X_j|)$. In the mixed case $|x|\ge1/4>|y|$, use $|x-y|\le2|x|$, $|x+y-1|\le18$ and $|q_2(y)|\ge11/16$. Squaring proves the claim. Thus (6) gives
$$
 H_*\ge 16Z-45-C\,1_{\rm distinct}
$$
with finite $C>0$, since the difference tends to positive infinity off compact sets as well. This proves the moment assertion.

For the pole assertion, Blomer–Brumley gives $|u_i(w,1)|^{\pm1}\le(Nw)^{7/32}$. Degree six is dominated by $(Nw)^{7k/16}$ times a constant times $1+\sum Y_i^2$ at every power. Hence the log converges absolutely right of $23/16$. The removed logarithms are holomorphic for $\Re s>1$ and negligible after normalization at one. The negative part of $H_*$ is bounded. If the positive part of the filtered log had a real abscissa above one, the exponential would be bounded away from zero on approach from the right. The continuation of $\mathcal F(H_*)$ there has no pole and hence admits a local logarithm. Subtract the negative part with its sign to contradict Landau for the positive part. This uses the component of continuation along the real ray. Now $\limsup E_s H_*<51$ follows from the order bound with the factor 2 in the denominator. $\square$

Unlike directly requesting a positive pole for the determinant square, this test has no $p_{ij}^2$ terms in its input. It controls off-diagonal pairings and two single-label frequencies. Its analytic difficulty may still be considerable.

## 7. A transfer theorem with no hidden disjointness hypothesis

Suppose both $p_{01},p_{02}$ are realized by **unitary cuspidal** $R_{01},R_{02}$ on $\mathrm{GL}_{15}/L$ with the required full good spectra $A_i\otimes B_j$. Rotation gives the remaining four. These are self-dual with trivial determinant. There is a precise connection with the established degree-six products:
$$
 \mathrm{Sym}^2 P_{ij}\otimes\omega_i^{-1}
       = A_i + A_j + (A_i\otimes B_j)
$$
on good parameters, by the symmetric square of a tensor product. Analytic properties of a standard symmetric-square function do not construct the rightmost summand automorphically.

A vertical self-twist would give $p_{ij}=0$ throughout the powered vertical support. Rotating gives zero along the whole directed cycle. One nonzero $X$ forces the next $Y=0$, hence the next $X\ne0$, so all $Y=0$. Otherwise all $X=0$. This contradicts $E(Y_i-Y_j)^2=2$. Thus vertical cross-matches must be ordinary equalities.

**No positive-sign term of $D$ equals a negative-sign term as a representation.** Each hypothetical equality holds at all good powers and in all its rotations. We show that for every pair
$$
                   (x-y)(q_2(x)-q_2(y))\ge0
$$
with strict inequality whenever the fourth traces differ. In the cases below where fourth traces differ this product even has a positive uniform lower bound. Its mean must be zero by (2), contradicting $E(Y_i-Y_j)^2=2$ since the mismatched values in each case are bounded.

* Reversed edge. Here $(y-x)(1+xy)=0$. On a mismatch $y=-1/x$. At power two replace each $x$ by $x^2-2x$. The resulting zero condition gives $(x^2-2x-1)(x^2-x-1)=0$ (the discarded factor $x^2+1$ is positive). Thus $x+y=2$ or 1. Use $(x-y)^2(x+y-1)$.
* Same first label. We have $X_i(Y_j-Y_k)=0$. If $Y_j\ne Y_k$, then $X_i=0$ (ratio of order three) and $Y_i=-1$. Say $Y_j\ne-1$. Rotation forces $X_k=0$. At the third power $X_i=3$ and $Y_k=5$, so $Y_j=5$ there as well. A fourth trace 5 requires ratio 1 since $X\ge-1$. Hence the original $X_j=3$ and the triple is a permutation of $(0,0,3)$.
* Same second label. We have $Y_i(X_j-X_k)=0$. If $X_j\ne X_k$, then $Y_i=0$ (ratio of order five). By rotation at least one other fourth trace is zero. At power five those two adjoint traces are 3, and the identities force the third to be 3 too. Originally all entries thus belong to $\{3,(1+\sqrt5)/2,(1-\sqrt5)/2\}$. Only pairs involving 3 can differ in fourth trace, and they give a strictly positive product.

No exclusion of same-sign matches is necessary. Thus (2) gives $E D^2\ge6$ from the six diagonal terms. If only finitely many separations existed, delete them from the good set. Repetition persists at all powers, a contradiction. This already proves infinitude and also gives (5) by expanding each adjacent product of $W$'s.

**Natural density version.** Assume also the sixth of §5. For either nonidentity $g\in U$ use
$$
  \frac3t\sum_{(Nw)^k\le t,\ {\rm Frob}_w^k=g}
          (\log Nw)\, f(w,k).
$$
On $1,D^2,\sum X_i^6$ the limits are respectively $1,\ge6,45$. Indeed use negative log derivatives, the three-character expansion of the filter, and Wiener–Ikehara for the nonnegative series. For the sixth powers use $X_i^3=q_3+2q_2+3q_1+1$ squared. The requisite cusps in that square have ranks $7,5,3,1$, trivial determinants and no vertical self-twists. For $D^2$ use the proved rank-15 comparisons. In every same-rank comparison a norm twist would have finite-order determinant ratio, forcing imaginary shift zero. The Rankin products have no zeros on the one-line. Absolute convergence to the right follows from the diagonal tests. This proves the three limits **before** dropping any powers.

For sorted $x\ge y\ge z$ one has $D^2\le(x-z)^6/16$ by maximizing the middle gap product. Hence
$$
 D^2\le\tfrac19\sum X_i^6+\tfrac{11^6}{16}1_{\rm distinct}
$$
since $9(11/10)^6<16$ for the large-coordinate estimate $x\ge10$. Thus the indicator has limiting inferior at least $16/11^6$. Higher powers now contribute $o(1)$ by the elementary prime-power count for **bounded** tests. Partial summation gives at least this lower relative natural density for each class, also downstairs. In place of the sixth, a powered marginal upper mean strictly below 32 per label would suffice by increasing the cutoff and taking the large-coordinate coefficient arbitrarily close to $1/16$.

**Isobaric variant.** Assume the cuspidal sixth and eighth, and only unitary isobaric weak products in the two orientations. The unfiltered diagonal norm of each product is the mean of
$(1+X_i+Y_i)(1+X_j+Y_j+q_3(X_j)+q_4(X_j))$,
equal to one by rank and the two known distinctness assumptions. Thus the sum of squared cuspidal multiplicities is one and the product is cuspidal. No eighth self-twist or cross-label eighth comparison is used. The same variant works with unitary isobaric lifts of the two indicated normalized symmetric squares of $P_{ij}$: their pairings with $A_i,A_j$ are one by the same lower pairings, so these summands can be removed.

## 8. Why this asks something new

In both the compact 27-orbit law and the unbounded-domain 35-orbit law the pair rectangle gives $E p_{ij}^2=1$ and $E p_{ij}p_{ji}=0$ by the product rule. Repetition then forces **$E G=-3$** by (3), while $E H_*=3\cdot2^{18}$. Thus both fail the new tests. The checker rebuilds the compact law exactly, without any optimization. It also checks (1) on formal unramified data: choose an atom at each prime and power the same ratios. Repetition persists, so the filtered virtual determinant is identically zero at every power. One can assign the atoms by cyclic rotations above split primes and take equal traces elsewhere, consistent with the formal local filter. These laws model no global functional equations with independently prescribed bad data. In particular they are not automorphic counterexamples.

The missing step for an arbitrary fixed form with no local witness is to control cross-correlations of **different** tensor products. The shortest new target with the sixth is the sign (5), or regularity at one of the single filtered triple quotient specified there. Without that lift §6 gives a real-interval test with no individual higher transfer. A concrete next approach is to study the off-diagonal pair products of the two symmetric squares in §7 after removing their adjoint summands. Their relative signs matter. Knowing only the standard functions of the squares or the norms of the original $P_{ij}$ does not give these comparisons. The unconditional functional-equation method would instead need a reason that the local character discrepancies of §2 cannot vanish at every vertical place.

## Inputs and replay

* For §2 see [Shahidi, Annals 132 (1990), Theorem 3.5, (3.14), (7.4)](https://www.math.purdue.edu/~fshahidi/articles/Shahidi%20%5B1990%2C%2058pp%5D---A%20proof%20of%20Langlands%27%20conjecture%20on%20Plancherel%20measures%2C%20complementary%20sereis%20of%20p-adic%20groups.pdf) in the two-block GL case, Jacquet–Piatetski-Shapiro–Shalika, *Rankin–Selberg convolutions*, AJM 105 (1983), 367–464, and the global pair formulation and references in [Ramakrishnan, pp. 51–52](https://arxiv.org/pdf/math/0007203#page=7). For preservation of pair factors use the local Langlands theorem for GL, [Henniart, Invent. Math. 139 (2000), 439–455](https://doi.org/10.1007/s002220050012), Harris–Taylor, *The Geometry and Cohomology of Some Simple Shimura Varieties*, VII.1, with multiplicativity for general parameters. Only the gamma divisor is used. Character extension is the closed-subgroup extension theorem of Pontryagin duality (e.g. Rudin, *Fourier Analysis on Groups*, §2.1).
* [Gelbart–Jacquet, Theorem 9.3](https://numdam.org/item/10.24033/asens.1355.pdf), [Kim–Shahidi, Theorems A, B and 6.1](https://arxiv.org/pdf/math/0409607), [Kim, JAMS 16 (2003)](https://doi.org/10.1090/S0894-0347-02-00410-1), [Kim–Shahidi, Theorem 3.3.7](https://www.math.purdue.edu/~fshahidi/articles/Kim%20%26%20Shahidi%20%5B2002%2C%2021pp%5D---Cuspidality%20of%20symmetric%20powers%20with%20applications.pdf#page=10) and [Ramakrishnan–Wang, Theorem A](https://www.its.caltech.edu/~dinakar/papers/cusp-coh.pdf#page=2) supply the lower lifts and cuspidality criteria. The extra transfers in §§5,7 are hypotheses.
* [Arthur–Clozel, III §§2–4, in particular (2.1)–(2.4) and Theorem 4.2](https://www.claymath.org/library/cw/arthur/pdf/30.pdf), for the pair pole dictionary, uniqueness and prime cyclic base change, with [Shahidi, On nonvanishing of L-functions, p. 462](https://www.math.purdue.edu/~fshahidi/articles/Shahidi%20%5B1980%2C%203pp%5D---On%20nonvanishing%20of%20L-functions.pdf). For §6 use [Blomer–Brumley, Theorem 1](https://arxiv.org/pdf/1003.0559#page=2), giving $7/64$ per original eigenvalue.
* Run `python3 -I check_distinct_fourths.py` in this directory with SymPy. The exact tests cover the polynomial expansions, local divisors, collisions, tag counts, square weights and the compact-law calculation. They do not prove the analytic inputs.
