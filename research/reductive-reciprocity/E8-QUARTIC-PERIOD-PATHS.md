# Quadratic period paths and the tetrahedral quartic

**Verdict.** The order-three test is correct under its starting hypotheses. The two quadratic identities, even with arbitrary smoothing on a usable sector, do not provide its extra vector. On the pinned isotype I obtain a **rank-one theorem for the quadratic periods**. In the fifteen-copy case the norm-preserving normalization of the Whittaker-line contraction on its visible line yields path correlation $1/3$ after normalizing the output, and loses squared length $2/3$ at the intermediate step. This gives a specific obstruction to iteration. I can define the genuine four-sheet period on the cuspidal isotype and reduce a new test to a positive kernel with two explicit subtractions. I do not prove its strict positivity or general quartic occurrence.

The analytic deductions below use the cited manuscripts as hypotheses. For the rank statement it suffices to take a full regular rational source with **zero finite monodromy**, without requiring the source to factor through Weil. I give the additional condition for the same proof with arbitrary monodromy. The finite representation calculations do not require a manuscript hypothesis.

## 1. Sources and setting

I audited [Beyond fifteen, §§2–4](https://github.com/jawest/langlands-atg/blob/d0186b9b53b6ae2f5d99194ac8b503f87a5576ad/research/reductive-reciprocity/E8-TETRAHEDRAL-BEYOND-FIFTEEN.md) and [Two movers](https://github.com/jawest/langlands-atg/blob/d0186b9b53b6ae2f5d99194ac8b503f87a5576ad/research/reductive-reciprocity/E8-TETRAHEDRAL-TWO-MOVERS.md) at d0186b9b53b6ae2f5d99194ac8b503f87a5576ad, with [Product of defects](https://github.com/jawest/langlands-atg/blob/d0186b9b53b6ae2f5d99194ac8b503f87a5576ad/research/reductive-reciprocity/E8-PRODUCT-OF-DEFECTS.md) for the normalization. X and A links below give line numbers in XXII and XXVI.A at a2bbc6fd79ca59f967fa6599169d1e688ca75185. No claims here concern the integral lattice criterion.

Let $H$ be split $E_8$. The polynomial $X^4+2X^2+4X+10$ is Eisenstein at 2. Its discriminant is $496^2$ and its resolvent $Y^3-2Y^2-40Y+64$ has no root modulo 3. The transitive Galois group inside $A_4$ thus acts transitively on the three partitions into pairs, forcing $G=A_4$. The polynomial is $X^4+2(X+1)^2+8$. Conjugation is a double transposition. Write $L$ for the closure, $B=V_4$, $R=L^B$, $E_i=L^{\langle i\rangle}$ for $1\ne i\in B$, $K=L^{\langle s\rangle}$ for the chosen quartic and $s$ of order three. Then $R$ is totally real, and $s$ cycles the three indices.

Use the equipped tower, trace characters, and a full bounded ordinary position $q$ over $\mathbf Q$ regular integral on roots. Put $V=V_L$, $V_i=V_{E_i}$ for the pinned multiplicity spaces, $d=\dim V$, $x=\dim V_i$, $z=m_K$. Use inner products linear in the second argument. Fullness persists and gives one ordinary index with trivial centralizer [A 38849–38872](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L38849-L38872). The totally real theorem gives $m_R=m_{\mathbf Q}=1$ [A 38909–38930](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L38909-L38930). Cyclic return [A 10940–10981](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L10940-L10981) and the pinned component trace [X 119193–119245](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L119193-L119245) give the involution and order-three traces $x,z$ and the involution trace one on $V_i$ over $R$. In particular $x$ and $d$ are odd and positive. The trace is not a fixed-space dimension. The normalized local implementers compose because a scalar discrepancy fixes the same nonzero local Whittaker row. Hence the resulting multiplicity action $T$ is genuine and fixes the normalized Whittaker vector $w$.

## 2. What the quadratic identities actually measure

Take a common lifted cut with all exceptions and a finite regular slot. Let $D_T=r_T A_T^\Sigma$ have the conventions of [A 39143–39190](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39143-L39190). Use cut measures in the Hilbert realizations and in the vertex periods. The latter equal volume times the probability periods [X 134484–134511](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L134484-L134511). Transport charts and tests together, including the permutation of real places under a three-cycle. Use spherical units outside the cut. On the pinned upper tensor write $w_0^*\otimes W$ for the global Whittaker row. With $\ell_{i,a}$ the period in a sector $a$, and $\Pi$ the upper representation, put
$$
 w=\sqrt{D_L}w_0,\qquad
 F_{i,a}(f)=\frac{D_{E_i}}{\sqrt{D_L}}(1\otimes W\Pi(f))\ell_{i,a}^* .
$$
Use upper open tests in the mixed comparison and denote the product of their normalized lower pins by $p_{i,a}(f)$. A usable sector has some nonzero pin. Pin independence is on the sum of sectors [X 131192–131217](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L131192-L131217). It gives existence of a usable choice, without saying every sector works.

Here are the identities needed **as functions of the tests**:
$$
 \|w\|^2=d,\qquad
 \langle w,F_{i,a}(f)\rangle=x p_{i,a}(f),
$$
$$
 \langle F_{i,a}(f),F_{j,c}(g)\rangle=
 \begin{cases} x&i=j,\\1&i\ne j\end{cases}
 \overline{p_{i,a}(f)}p_{j,c}(g). \tag{1}
$$
On $E_i/R$ the corresponding vectors are $w_i,e_i$ with $\|w_i\|^2=x$, $\|e_i\|^2=\langle w_i,e_i\rangle=1$.

For precision, the following are the inputs to (1).

* X 254.1 and 254.2 [X 134655–134760](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L134655-L134760) give the cut square and the mixed evaluation. The lower term is $c_\Sigma(y)$, the **sum of squares** of the Whittaker coefficients on all lower embeddings. Alignment over the normal edge field and trivial centralizer force the ground map. At this single ordinary index the individual formula and primitive recovery [X 121660–121688](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L121660-L121688), [X 121825–121883](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L121825-L121883) give the pinned tuple and mass. The norm axes have dimension zero.
* X 246.7 [X 130848–130880](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L130848-L130880) acts on the whole upper isotype. For $i\ne j$ the ground is $R$ and the extension biquadratic, for $i=j$ the ground is $E_i$ and the extension quadratic. Both are in [A 39119–39135](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39119-L39135), irrespective of the changed real places. The corrected edge map centralizes its marking, so only one survives. The identity coefficient [A 39192–39259](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39192-L39259) gives $m_{\rm ground} A_L/(r_{\rm ground} A_{E_i} A_{E_j})$ times the local responses. Keep the spectral central character $\lambda(\eta\circ\rho)$, with $\lambda=1$ at the split lift [X 125300–125316](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L125300-L125316). The two rows may use different usable sectors even when the reflection repeats.
* Realize $f^*P_{\rm Wh}g$ as in [A 39261–39281](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39261-L39281). Use the full finite infinitesimal fibre, via the finite-codimension assertion [X 130095–130112](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L130095-L130112) and [A 39306–39328](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39306-L39328), and the relative smoothing matrices at infinity. [X 130949–130968](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L130949-L130968) supplies uniform finiteness. At zero finite monodromy [A 39337–39342](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39337-L39342), [A 39381–39398](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39381-L39398) cancel the normalized product, leaving the unscaled factor $m_{\rm ground}D_L/(D_{E_i}D_{E_j})$. This proves (1), including mixed tests by linearity. No Weil-image Gram theorem is used. [A 39530–39544](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39530-L39544) has narrower hypotheses.
* For nonzero monodromy the sufficient additional input is equality of the exceptional normalized response products for the matched tests on a totally real twin over $R$. Approximate the two square classes at all exceptional slots, make both totally positive and force independent valuation parities at two fresh primes. This matches the labelled biquadratic algebra and its quadratic subdiagrams. On the twin [A 39426–39470](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39426-L39470) computes the product on a line before approximation. Dividing by the baseline leaves product one over the exceptional slots. To transport it use the same regular input and averaged gauged output [X 130722–130759](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L130722-L130759) for each prescribed pair of tests, including variations of either test. A numerical identity for only one preselected pair would not suffice for the rank argument. The zero-monodromy result below is independent of this extension.

## 3. A rank-one obstruction on the actual isotype

**Proposition.** Under (1), the restrictions of all usable $i$-periods to the pinned upper isotype have one common multiplicity row, proportional to $v_i^*$ where $v_i=F_{i,a_0}(f_0)$ for any unit-pin choice. In particular the entire quadratic period on that isotype, with arbitrary smooth translates, vanishes on $v_i^\perp\otimes\Pi^\infty$. The analogous conclusion over $E_i/R$ holds with row $e_i^*$.

**Proof.** For every usable sector and open test, the norm square of $F_{i,a}(f)-p_{i,a}(f)v_i$ is zero by the repeated case of (1). This includes tests with zero pin. In particular all choices give the same unit-pin vector. Changing variables by a deck element gives $T_g v_i=v_{gig^{-1}}$ since both the test and pin transport. The Whittaker evaluation fixes any residual scalar. Thus $v_i\in V^B$.

There is a further step from smoothed columns to actual periods. Fix $m\perp v_i$ and freeze the spherical vectors outside the cut. The resulting period row $\lambda_m$ on the cut representation is continuous on smooth vectors by [X 130899–130914](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L130899-L130914). The distribution
$$
 f\longmapsto W\Pi(f)\lambda_m^*
$$
vanishes on all open test products. In each slot it is left Whittaker and right sector-invariant and is centre-finite since it factors through a fixed irreducible. By **open-cell determination** [X 131103–131109](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L131103-L131109), extend zero one slot at a time with the others fixed, then use density of compact smooth tensors. This is the same type of extension as [X 134859–134880](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L134859-L134880).

If the row were nonzero, smoothing its adjoint by some test would give a nonzero smooth vector. All its translates pair to zero with $W$ by the distribution identity. The smooth span is dense by irreducibility, contradicting $W\ne0$. Equivalently smooth on both sides and apply matrix density to two nonzero Hilbert vectors. Hence $\lambda_m=0$. On enlargement, the old outside vectors are still available. The new row line must equal the old one because the restriction is already nonzero. Use the same sector with the original reference charts at added good slots, where the spherical pin is nonzero. Exhausting finite changes gives the assertion. $\square$

This gives more than a finite Gram example. For fixed usable sectors, **any** construction in which the last upper multiplicity input is a scalar $E_i$-period adjoint, followed by upper group convolutions and contraction on the representation factor, has image in $\mathbf C v_i$. The convolution acts as identity on multiplicities. Arbitrary variations of the smoothing, sums, or limits cannot fill a second line. The result does not cover an integral weighted by a nonconstant automorphic form on $E_i$.

## 4. Iterating in both orders

The first quadratic path $R\subset E_i\subset L$ produces $e_i$ at the intermediate level. Write
$$
 e_i=\frac{w_i}{x}+k_i,\qquad
 w_i^*k_i=0,\qquad \|k_i\|^2=1-\frac1x. \tag{2}
$$
X 254.2 at the next step pairs its lower kernel with **two Whittaker rows**. In the pinned lower block a convolution is $1_{V_i}\otimes\pi_i(h)$. Sandwiching by the global Whittaker functional gives the local value times $w_i^*w_i$ after stripping the cut scalars. Leaving the lower multiplicity indices visible in the Whittaker square gives $w_iw_i^*$, and normalizing that dyad to a projection gives $P_i=w_iw_i^*/x$. It does not give $1_{V_i}$. An insertion $k_i k_i^*$ would contribute zero for every test. More generally a matrix $A$ on that leg is visible only through $w_i^*A w_i$.

The canonical partial isometry identifying the two **visible** lines with the normalization $w_i\mapsto v_i$ is
$$
 C_i=v_iw_i^*/x,\quad C_i^*C_i=P_i,\quad C_i e_i=v_i/x.
$$
This is the linear extension by zero of the line identification. X does not assert a functorial lift $C_i$. The following calculation describes precisely what survives if one glues by the normalized Whittaker projection. It also follows for every map factoring through that projection and taking $w_i$ to $v_i$.

For $j=sis^{-1}$, writing $b=\sum v_i/3$,
$$
 \begin{array}{c|c}
 \text{quantity}&\text{value}\\\hline
 \|C_i e_i\|^2&1/x\\
 \langle w,C_i e_i\rangle&1\\
 \langle b,C_i e_i\rangle&(x+2)/(3x)\\
 \langle C_i e_i,C_j e_j\rangle&1/x^2\\
 \text{correlation of unit directions}&1/x
 \end{array}
$$
At $x=3$ these are $1/3,1,5/9,1/9,1/3$. Neither multiplying the path by a scalar nor changing the usable sector repairs both mixed evaluations. In fact the two mixed conditions alone on a vector in $\mathbf C v_i$ force $x=1$. The missing squared length at $x=3$ is $2/3$. The full intermediate pinned projector would retain it, but the stated mixed identity has already summed the lower Whittaker square. Inserting the full projector instead changes the problem.

There is a quantitative version even for **arbitrary linear combinations of all three** last scalar periods. If $y=\sum c_i v_i$, then
$$
 \langle b,y\rangle=\frac{x+2}{3x}\langle w,y\rangle.
$$
Thus using the other quadratic order to correct the first cannot repair the mixed evaluations at fifteen. Adding the Whittaker row itself supplies a second fixed direction, but §5 shows exactly why even that does not beat the threshold.

## 5. Independent audit of the finite tests

If $z=0$, character inversion gives $V=u\,\mathbf C[C_3]\oplus c\,\mathrm{Std}$ with $d=3(u+c)$, $x=3u-c$. The three-column bound $3x^2\le d(x+2)$ follows by pairing their sum with $w$. At $d=3$ no possibility survives, at $9$ only $x=1$ survives, and at $15$ only $x=3$. At nine the columns coincide and give a second fixed vector independent of $w$, contradicting $u=1$. Even without the rank theorem the two transported columns in [Two movers](https://github.com/jawest/langlands-atg/blob/d0186b9b53b6ae2f5d99194ac8b503f87a5576ad/research/reductive-reciprocity/E8-TETRAHEDRAL-TWO-MOVERS.md) suffice, because $(123),(124)$ generate $A_4$ and move the starting index to different indices.

At fifteen $u=2,c=3$. The fixed Gram matrix of $(w,b)$ has entries $15,3,5/3$ and determinant 16. The inverse therefore gives
$$
 Q(A,D)=\frac{(5/3)|A|^2-6\Re(\bar A D)+15|D|^2}{16}.
$$
This is the **squared length of the projection** onto that plane for evaluations $A,D$, hence the full norm on fixed vectors in this case. The unique fixed vector with both evaluations one is $u_0=-w/12+3b/4$, of square $2/3$. If $r\in V^B$ has both evaluations one and norm one then $P_G r=(1+s+s^2)r/3=u_0$, so $\Re\langle r,sr\rangle=1/2$. In particular either strict direction away from $1/2$ would falsify this case if the inputs were verified.

The finite sharpness examples pass. The unused real rotation plane at fifteen gives $u_0+t_i/\sqrt3$ with unit equilateral $t_i$. The fixed-plane Gram data of the sextic are preserved, and the sign line embeds in the corresponding nontrivial $B$-character of a standard summand. At 21, $2\,\mathbf C[C_3]+5\,\mathrm{Std}$ has traces $1,0$ at orders two and three. Taking $v_i=r_i=e$ and $w=e+\sqrt{20}f$ works. The extension by subgroup images respects subnormal chains because a proper $C_3$ is self-normalizing and cannot be reached from $A_4$ by such a chain. These are abstract constructions. The 21 example in particular prevents interpreting agreement of paths as an unrestricted occurrence theorem.

**What would have to be added to a line lift?** If $J_i$ were isometric with $J_iw_i=v_i$, $J_i^*w=w_i$ and $J_i^*v_j=e_i$ for the other two indices, write $t_i=J_i k_i$. At fifteen $t_i\perp w,v_i$ and $\langle v_j,t_i\rangle=2/3$ for $j\ne i$. Consequently for equivariant lifts,
$$
 \Re\langle J_i e_i,J_j e_j\rangle
 =\frac19+\frac49+\Re\langle t_i,t_j\rangle.
$$
The exact residual threshold is $-1/18$. Positivity of each residual norm alone says nothing of the required sign. The rank-one iteration kills exactly these terms, including the two mixed terms $2/9$ each. No such $J_i$ has been used as an arithmetic input.

## 6. Genuine diagonal and a positive kernel test

There is no convergence obstruction on the fixed smooth cuspidal isotype. Define
$$
 \Delta(\phi)=\int_{H(R)\backslash H(\mathbf A_R)}\phi(h)\,dh
$$
with $h$ embedded diagonally in the upper group. In reduction theory use a rational split Borel, a finite union of Siegel sets and the trace-compatible logarithmic coordinates. In a ground Siegel set write the torus part as a positive split component times a bounded norm-one part modulo rational torus elements. A ground simple root height pulls up to four times its logarithmic height over $L$ by the norm formula. Bounded unipotent and compact factors remain bounded, so the image lies in upper Siegel sets with the same positive directions after changing the lower truncation constants. Cuspidal rapid decay there dominates every power of the ground height, also for right derivatives, exactly the estimate used with degree two at [X 130899–130914](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L130899-L130914). This gives absolute convergence and smooth continuity. Upper cuspidality here uses selection at the bounded elliptic exterior [X 130539–130570](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L130539-L130570). No such estimate for an unselected continuous-spectrum kernel is asserted.

Over an algebraic closure the diagonal quotient has dimension $744$ against product Borel dimension $512$. Thus quadratic sphericity does not extend. More concretely the diagonal subgroup is the intersection of the two vertex subgroups, but their iterated averages do not restrict to that intersection. At a split place over $R$ the pairings are $(a,a,b,b)$ and $(c,d,c,d)$. Products give $(ac,ad,bc,bd)$, with arbitrary off-diagonal points. Even with compactly supported positive averaging densities near identity, a bump around $(a,a,1,1)$ with $a\ne1$ sufficiently close to identity has positive product integral and zero diagonal integral. This falsifies the proposed geometric substitution already on local tests. It does not exclude an additional spectral identity.

Here is a way to test the genuine diagonal **without guessing either mixed value**. Fix the upper unitary model $\Pi$. For a smooth vector $\xi$ define $d_\xi\in V$ by
$$
 \langle d_\xi,m\rangle=\Delta(\iota(m\otimes\xi)),
$$
where $\iota$ is the isometric realization of the whole pinned isotype. Take $U_\xi=P_G d_\xi$ with $P_G=|G|^{-1}\sum T_g$. This is a multiplicity average. For a nonfixed $\xi$ the group action on the local tensor must be undone before averaging the automorphic realization. Simply averaging right-translated functions would perform a different operation.

For any finite list of smooth tests form $K_{\alpha\beta}=\langle U_{\xi_\alpha},U_{\xi_\beta}\rangle$ and let $H_0$ have columns $(\langle w,U_{\xi_\alpha}\rangle,\langle b,U_{\xi_\alpha}\rangle)^t$. Put
$$
 G_0=\begin{pmatrix}d&x\\x&(x+2)/3\end{pmatrix},\qquad
 S=K-H_0^*G_0^{-1}H_0
$$
when $G_0$ is invertible, using its Moore–Penrose inverse otherwise. Then $S$ is positive semidefinite and
$$
 z\ \ge\ \frac{3(\operatorname{rank}G_0+\operatorname{rank}S)-(d+3x)/4}{2}. \tag{3}
$$
Indeed $S$ is the actual Gram kernel of the fixed residuals. On $Y=V^B$ the dimension is $(d+3x)/4$ and both nonidentity quotient traces are $z$. Hence $3\dim V^G=\dim Y+2z$, proving (3). At fifteen and $x=3$ one positive residual diagonal forces $z\ge3$ since $\dim Y=6$ and $3\dim V^G=6+2z$. This test requires neither a unit path nor any fixed ratio of mixed evaluations.

Equivalently at that boundary it suffices to find **one copy** with multiplicity vector fixed by $T$, killed by the global Whittaker row and the three usable quadratic period rows, but with nonzero diagonal on some translate. By §3 the row conditions are literal vanishing on the whole copy. Conversely a positive residual produces exactly such a copy by projection. In the absent case the entire deck-averaged diagonal kernel would obey the polarized two-row identity $K=H_0^*G_0^{-1}H_0$ on every finite family. This is a falsifiable identity of cuspidal distributions, not just one comparison of normalized lengths.

The kernel can be defined by an orthonormal basis sum on the pinned block. Equivalently insert the rank-one operator on the upper representation factor between the two diagonal periods, with the corrected multiplicity projector on the other factor. The subtractions use the Whittaker and averaged quadratic rows. This description does not identify a geometric test giving that projector or claim that X computes the diagonal kernel.

## 7. First missing arithmetic input

One different period to investigate is the pairing of the restriction of an upper cusp to $H(\mathbf A_{E_i})$ with a lower cusp in the copy $k_i$ of (2), in the neutral embedding. For smooth vectors this integral converges by the same Siegel-set estimate. The whole lower pinned projector would involve such pairings. The scalar vertex period instead uses the constant function there. A lower Whittaker sandwich only sees $w_i$, which is orthogonal to $k_i$. Neither gives an evaluation of the cusp-weighted integral. Its nonvanishing alone would still require a cross-order estimate.

Thus the earliest missing step in the iteration is a comparison retaining the lower direction $k_i$ **before** taking the Whittaker square, or an independent evaluation of the residual diagonal kernel. The available scalar identities cannot supply the stipulated isometry by varying the tests. I do not find a proof of a path correlation above $1/2$ or a positive residual. Conditional occurrence follows for $d<15$ with the stated inputs, and (3) gives a further sufficient test in any dimension. The unrestricted full rational source remains unresolved.

## Finite checks

The following Python 3 checks use exact arithmetic. They test the field data, character exclusions, projection loss and threshold constants. They do not test automorphic convergence or manuscript hypotheses.

```python
from fractions import Fraction as F
p,q,r=2,4,10
assert 256*r**3-128*p**2*r**2+144*p*q**2*r-27*q**4+16*p**4*r-4*p**3*q**2==496**2
assert all((y**3-2*y*y-40*y+64)%3 for y in range(3))
for d,expected in [(3,[]),(9,[1]),(15,[3])]:
    xs=[4*u-d//3 for u in range(d//3+1)]
    assert [x for x in xs if x>0 and 3*x*x<=d*(x+2)]==expected
d,x=15,3
b2=F(x+2,3)
det=d*b2-x*x
assert det==16
assert (b2-x)/det==F(-1,12) and F(d-x,det)==F(3,4)
assert (b2-2*x+d)/det==F(2,3)
assert 1-F(1,x)==F(2,3) and b2/x==F(5,9)
assert F(1,9)+F(4,9)-F(1,18)==F(1,2)
assert 3*2+3*5==21 and 3*2-5==1
print("quartic, character, projection and residual checks passed")
```
