# Numerical referee report on the mixed cubic

**Verdict — accept conditionally, with a stronger finite test prescription.** For split $E_8$, on the common equipped tower, let $q$ over $\mathbf Q$ be full (Zariski dense), bounded and ordinary with regular root-integral exponents. Put $K=\mathbf Q(\sqrt[3]2)$, $L=K(\zeta_3)$, and let $h,M$ be the pinned discrete multiplicities over $K,L$. Assuming the manuscript results specified below, I obtain
$$
1\le h\le M,\qquad 3h^2\le M(h+2).
$$
The deduction allows nonzero finite Deligne action. It does not give multiplicity one. The key simplification is to compare with the **same reference on the repeated polygon too**. This removes the need to know any absolute archimedean pairing constant or to compare a binary phase with a hexagon phase.

I reviewed [the numerical proposal](https://github.com/jawest/langlands-atg/blob/491765c9b83dd56c56351a961130ac67194b6ac6/research/reductive-reciprocity/E8-MIXED-REAL-CANCELLATION.md) at lines 14–92. X and A below refer to the pinned TeX sources of XXII and XXVI.A at a2bbc6fd79ca59f967fa6599169d1e688ca75185. The numbered links are source lines. Their results are hypotheses. In particular [A 39119–39135](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39119-L39135) **excludes** the mixed hexagon from the odd-order global theorem. I use X for the global comparisons and A for totally real multiplicities, the toral reference, and finite normalization on admissible realizations. I do not assume A's Gram theorem, whose section starts with additional Weil-image hypotheses [A 39530–39544](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39530-L39544).

## 1. One upper space and one column per reflection

Label the roots with the real one first. The group is $S_3$ by Eisenstein at 2 and discriminant $-108$. Write $K_i=L^{\langle i\rangle}$ for each of the three transpositions. The three counts agree by transport of the restriction of a rational map, the trace character and pinned datum under field conjugacy. For distinct $i,j$ the ground $B$ is $\mathbf Q$. For $i=j$ it is $K_i$. In both cases write $B_i=K_i,B_j=K_j$, counting the same field twice in the repeat. Write $m_T(x)$ for the count for source $x$ over $T$.

The edges are group elements with endpoints the right-step cosets $g\langle i\rangle,g\langle j\rangle$ and left Galois action. The cross orientation $\eta$ is sign, the repeated orientation is the character of $L/K_i$. At infinity conjugation pairs the six edges freely and fixes one vertex per color. The upper real group has three complex slots. Regrouping over the cubic gives one complexification of a real place and two sheets above a complex place. The whole edge orbit must be retained. These are the restriction-of-scalars identifications of [X 123509–123553](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L123509-L123553). Opposition is trivial on the pinned $E_8$ diagram.

Finite restriction preserves density. [A 38849–38872](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L38849-L38872) gives a unique ordinary class with trivial centralizer, and [A 38909–38930](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L38909-L38930) gives count one over every totally real field used here. Choose the rational Weil reference $b$ of [A 10984–11006](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L10984-L11006) and [A 11057–11081](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L11057-L11081) with Coxeter Weyl field disjoint from $L$ and the twin of §6, chosen first. It has zero Deligne action, the same whole real map and one pinned copy with trivial centralizer and unique exterior on every field needed. Indeed the regular angular circle has torus centralizer, the switch acts by inversion and two lifts differ by a torus square. Density is not required of $b$.

For either source, every actual discrete tuple at one of these exteriors belongs to its sole ordinary packet by [X 121660–121688](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L121660-L121688). A generic one is therefore pinned [X 4233–4245](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L4233-L4245). The primitive mass equals the pinned count by [X 121825–121883](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L121825-L121883), since there are no noncentral insertions. Use the standard model with its independent split torus removed as permitted by [X 134672–134704](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L134672-L134704). The Tamagawa number of simply connected $E_8$ is one. A strict lower descent in the mixed formula has arithmetic finite placement [X 18063–18080](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L18063-L18080). Its restriction has the upper exterior, so align it on $L$. The ratio of the two ground maps centralizes the normal edge image and is trivial. Applying the individual formula downstairs identifies the whole generic tuple, including infinity. Conversely a positive count supplies a positive cut Whittaker square by the primitive calculation. This proves uniqueness or emptiness of the strict descent list without promoting finite placement to all-place placement.

### Measure and chart audit

Fix one sufficiently large rational cut for all pairs and both sources, taking all places above it. Include all field, model, measure, chart, parameter and unit exceptions and at least one finite regular place. Fix trace characters and upper spherical unit vectors off the cut. Work in the discrete Hilbert space with **cut Haar measure** throughout.

* [X 123584–123623](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L123584-L123623) gives raw self-dual Chevalley measure inside the cut and division by the same reference hyperspecial volume outside in every sector. For a vertex here its cut volume is $\prod_{v\notin\Sigma_{K_i}}\kappa_v(E_8)^{-1}$, generally different from one, even though its Tamagawa number is one. In [X 134484–134511](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L134484-L134511) the mixed period includes precisely this volume times the probability period. The split positive axes have dimension zero, so the norm pushforward constant is one.
* In the mixed notation take $r=gx$ rational. The local stabilizer is conjugated from the rational one by $g^{-1}$. Thus the chart change $b_i$ of [X 123574–123583](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L123574-L123583) can be taken to be $g^{-1}$, giving the identical argument $\iota_i(v)b_i^{-1}$ in [X 123643–123655](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L123643-L123655). This identifies the two periods exactly. Use each index's chart in every pairing. The second functional is conjugated. Changing to probability on only one side would introduce a volume for each affected column.
* The embedding-matrix determinant converts self-dual measures exactly, including at the different. Products of integral subgroup volumes give the same outside normalization. The local Whittaker squares also commute with restriction of scalars [X 112577–112585](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L112577-L112585). Hence regrouping the places does not change the upper inner product, the test convolution or the Whittaker square.

Set $A_T=\Lambda(1,\mathrm{Ad}\,x_T)$ including gamma factors without conductor powers, $A_T^\Sigma=A_T/\prod_{v\in\Sigma}A_{T,v}$, $D_T=r_T A_T^\Sigma$ as in [A 39143–39162](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39143-L39162). Local subscripts aggregate all relevant sheets. These numbers are positive. Take $r=1$ at infinity and outside a sufficiently large cut.

For each $x$ fix the local Whittaker rows once in the upper tensor, with square prescribed by [X 134655–134680](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L134655-L134680). Write the global row as $w_0^*\otimes W$ on the outside vectors. For each index choose a sector and an open smoothing test $f_i$ with each lower pin one. This means the actual matched value using the normalized lower row of X 254.2, not an arbitrary proportional pin from Definition 247.2. Existence follows from [X 131192–131217](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L131192-L131217) on the sum over sectors. A nonzero sum has a nonzero summand, which can be scaled. Use neutral finite sectors and choose one usable real sector per index, independently. Vertex classes globalize by real-place surjectivity for simply connected groups and the induced edge torsor is trivial by the Hasse principle [X 123555–123573](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L123555-L123573), [A 39434–39445](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39434-L39445). The trace-zero coordinate in the mixed match creates no extra choice here. The element with every simple root equal to $-1$ is unique since the centre is trivial [X 131033–131080](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L131033-L131080).

Use identical archimedean choices for $q,b$. At finite places the choices may depend on the source. Take products over the vertex places, so the same test regroups for every partner. With $\ell_i$ the cut period define
$$
u_i=(1\otimes W\Pi(f_i))\ell_i^*
$$
on the pinned upper isotype, with outside spherical projection understood. These are actual vectors in one multiplicity space per source. By [X 134730–134760](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L134730-L134760) and the cut square,
$$
\|w_0\|^2=m_L(x)/D_L(x),\qquad w_0^*u_i=m_{K_i}(x)/D_{K_i}(x).
$$
On the reference line this forces $I_b=u_i(b)^*u_j(b)=D_L(b)/(D_{K_i}(b)D_{K_j}(b))$ even for equal indices.

## 2. Simultaneous tests and the finite repair

The required insertion on the pinned local representation is
$$
 (W\Pi(f_i))^* W\Pi(f_j).
$$
It is zero on the other upper packet members. Expanding the periods with fixed outside vectors in finite sums of products of invariant forms proves that the resulting selected contraction is $I_x=u_i(x)^*u_j(x)$. For the expansion successively evaluate on a dual list of smooth vectors for each finite-dimensional invariant-form space. Use [X 130095–130145](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L130095-L130145) and the level-independent finiteness and smoothing argument [X 130949–130968](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L130949-L130968). Upper representations outside the chosen packet cannot contribute by §1.

**At infinity the proposal works literally.** For a fixed pair use one regular representative on the union of both local lists by X 245.4. The common pinned model has the same smoothing matrix, since the Whittaker phase cancels and both rows have the same square. Coincident other models receive zero. On the cross take the whole three-slot real block. On the repeat take the two vertex-place blocks with the same underlying upper factors. A representative may vary with the pair. Only the original $f_i$, period and upper normalization have to stay fixed. Requiring one regular function to realize unrelated pair matrices simultaneously would be unjustified.

**At finite places strengthen draft line 35.** Agreement on irreducible matrices by itself need not identify an element of the infinitesimal fibre of relative coinvariants. For instance in $\mathbf C[t]/(t^2)$ evaluation on the simple quotient misses $t$, while a linear functional on the whole algebra detects it. This illustrates a failed inference, not a counterexample in $E_8$.

Choose the regular representative of the actual $f_i^*P_{\rm Wh}f_j$ class at the desired finite infinitesimal fibre, using level averaging as in [A 39263–39270](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39263-L39270). The Whittaker projector here uses the local pairing of X 254.1. On the packet it gives exactly the matrix above by uniqueness and vanishes on nongeneric members. Use the second assertion of [X 130095–130112](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L130095-L130112) on the finitely many relevant Bernstein components. The infinitesimal ideal gives a finite-codimension quotient there by the finite twist-map argument [A 39306–39323](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39306-L39323). Equivalently take the finite module pulled back to the desired point. For additional distinct fibres use Chinese remaindering. Relative matrices at that parameter descend to this quotient because the centre acts by its character. Thus one representative suffices for both calculations. Compare the prescription in [A 39760–39778](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39760-L39778) solely as a local construction. At exceptional monodromy slots one can instead prescribe just the packet matrices and transport the very same regular test to the twin as in §6.

## 3. Isolating the identity on the mixed polygon

Use X 246.7 [X 130848–130880](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L130848-L130880) separately on each ground, including the repeated case. Here is the reduction needed for **ratios**.

1. Elliptic selection [X 130488–130570](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L130488-L130570) requires split group over $L$ and free transitive global edge action, both satisfied. Actual auxiliary generic survivors have whole inducing group. After correction over $L$ their image centralizes the marking by [X 124506–124536](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L124506-L124536). Uniqueness and trivial centralizer force marking one. At one the full Weyl group is retained, the correcting coset is unique and the outer divisor is one [X 123791–123829](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L123791-L123829). By normality and §1 the only possible generic ground tuple is the indicated one. If $h=0$ the repeated auxiliary list is empty.
2. Use $P=H=E_8\times C$ with $C$ the standard split centre and trivial auxiliary quotient [X 123884–123917](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L123884-L123917). The split lift has phase one [X 124136–124144](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L124136-L124144). Geometric $\lambda=1$, but the spectral prescription is $\omega_C=(\eta\circ\rho)|_C$ [X 125300–125316](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L125300-L125316). It fixes one full character. Its pullback to $L$ is trivial, and the averaging character in [X 130722–130759](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L130722-L130759) is $\omega_C(\eta\circ\rho)^{-1}=1$. There is no residual character sum.
3. Normalize regular inputs, match on every sampled datum to a common sufficient order and use one finite slot to shrink quotient support [X 126201–126213](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L126201-L126213), [X 126255–126331](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L126255-L126331). Keep the formal matching jets at stopped factors [X 125277–125299](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L125277-L125299) and the unit rule [X 128256–128277](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L128256-L128277). Joint matching allows products [X 125114–125147](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L125114-L125147). A common realization across retained walls and finite enlargement of the archimedean list suffice [X 128662–128701](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L128662-L128701), [X 129884–129920](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L129884-L129920). Reversing walls are included [X 129219–129238](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L129219-L129238). For a given pair and both sources keep the same normalized real polygon input, lift, central bump and gauged output at one. Different global selectors may temporarily couple coordinates.
4. For an existing wanted tuple include its levels in the initial bounds, including possible points of vanishing tests. Its classes match on fresh split sheets and its archimedean projection is prescribed. The enlarged level count, one division by the cluster multiplicity and zero compensating differential on the slice restore the original units [X 130470–130510](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L130470-L130510), [X 130572–130681](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L130572-L130681). The support and regular cutoffs persist [X 130802–130811](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L130802-L130811), [X 130882–130898](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L130882-L130898). Selection restores values, so the temporary coupling is immaterial.
5. In [X 130769–130789](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L130769-L130789) the point density $J$ depends on the chosen measures and resolution. The trivial quotient has no twisting stabilizer or integration. The central denominator uses $X^*(C)\otimes\eta$. The derived adjoint has no fixed vector even over $L$, hence none after orientation twist. The central orders cancel [X 130917–130948](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L130917-L130948). Only values occur. The grid exponent is zero for bare $E_8$ [X 125179–125184](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L125179-L125184). Each sample has the same single possible restored term. This is constancy **after** selection, not a general degree-zero interpolation bound.

The reference value is nonzero. Consequently every reference factor is nonzero, also the joint archimedean value. At infinity the two ground maps coincide on the whole Weil group, including the switch. The same regular input yields the same central average, and hence the same response by X's fibre lemma. This proves exact cancellation for each pair. It would be insufficient to know only that the two real contributions were both nonzero.

## 4. Quotient computation

Write $[a]=a(q)/a(b)$ for a fixed pair, $U=A_L/(A_{K_i}A_{K_j})$ and $U_v$ for the analogous local quotient. Take the ground count $m_B(q)$ positive for now. In the merged expression the density, central volume, central partial denominator and all auxiliary torus terms are common. Indeed by [X 112565–112585](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L112565-L112585) and X 254.1 the ground Whittaker weight is
$$
 \frac{m_B(x)}{r_B(x) A_B(x)}\, W_C(\omega_C).
$$
For the regular lift the extra central response can be stripped using the same integral-one averaging bump and Cartan factor [X 125062–125105](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L125062-L125105), [X 126279–126306](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L126279-L126306). Equivalently retain the full response in each ratio with identical central data. The elementary volume and Euler cancellation is also displayed at [A 39240–39251](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39240-L39251). No comparison of absolute $J$'s over different fields is made.

Orient the edges from color one to color two. The equivariant cellular chain complex gives the edge permutation module minus the two vertex modules equal to $\eta-1$ in the representation ring. This includes two parallel edges. Tensor with the adjoint and apply induction of local factors, with the actual Deligne action, to get $\Lambda(\mathrm{Ad}\,x_B\otimes\eta,1)/A_B=U$. This includes gamma factors and excludes conductor powers. Thus, writing $R_v$ for the stripped local identity response at one,
$$
 [I]=m_B(q)\,\frac{[U]}{[r_B]}
          \prod_{v\in\Sigma,\ v\ {\rm finite}}[R_v]. \tag{1}
$$
There is no division by an unknown target factor. In the repeat $m_B(q)=h$, which must **not** be dropped. At infinity $[U_\infty]=1$ even though the absolute cross ratio is $\pi^8$ (eight sign Cartan lines and 120 exchanged pairs). This cancellation uses the common real block, not a claim of trivial real orientation.

## 5. First verdict with zero finite monodromy

Put
$$
 C_v(x)=R_v(x)U_v(x)
     \frac{r_{K_i,v}(x)r_{K_j,v}(x)}{r_{B,v}(x)r_{L,v}(x)}
$$
for the unit-pin products. Aggregate over all places over a rational prime when necessary. At every finite slot $[C_v]=1$ by the **local** assertion [A 39337–39342](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39337-L39342), [A 39381–39398](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39381-L39398). For a cross slot apply it on a totally real realization of that labelled decomposition action, allowed by [A 39345–39378](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39345-L39378) or the explicit construction below. The source's finite argument [A 39472–39501](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39472-L39501) makes the constant independent of the parameter for this fixed labelled local polygon. Both sources are evaluated on that same realization. For a repeat use the binary case. The tests of §2 ensure the asserted factorization on the required fibre applies. We have not invoked a global odd phase product on the target.

Substituting in (1) cancels the finite cut factors of $U$. The $r_B$ factors cancel and the remaining local ratios multiply to $[r_L/(r_{K_i}r_{K_j})]$. Thus
$$
 I_q=m_B(q)\frac{D_L(q)}{D_{K_i}(q)D_{K_j}(q)}. \tag{2}
$$
This uses the explicit reference line from §1. If $h=0$ the repeated value is zero directly by §3, in agreement with (2). The cross value is nonzero independently. This proves the entries needed for zero monodromy.

## 6. Nonzero Deligne action — an exceptional product suffices

Let $S_N$ consist of the rational primes with nonzero Deligne action. Before choosing $b$, set $c=108\prod_{p\in S_N\setminus\{2,3\}}p$ and take the splitting field $L^+$ of $X^3-cX-2$. This polynomial is Eisenstein at 2 with positive discriminant $4c^3-108$ of 3-adic valuation three, so this is a totally real $S_3$ twin. At each old root $\alpha$ the valuations of the new value, derivative and largest old pairwise difference are respectively
$$
 (7/3,2/3,1/3)\ \text{at }2,\qquad
 (3,1,1/2)\ \text{at }3,\qquad
 (1,0,0)\ \text{at the other prescribed primes}.
$$
Hensel gives an equivariant bijection in disjoint balls. This includes tame 2 and wild 3. For conjugate decomposition maps $d\mapsto ada^{-1}$ use $g\mapsto ag$ on edges. It intertwines the left action and preserves both right-step labels. Thus the cubic completions and all quadratic sheets are identified as well. Use the transported ordering of the sheets, charts, trace measures and pinning. Restriction is the identity on the Deligne group [X 552–560](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L552-L560).

Use $q$ and $b$ on the twin. Both have count and primitive mass one on every field here by §1. For the **same pair** compare these two sources on the twin, keeping the open tests, matrix representatives and regular inputs at the exceptional slots identical to their transported versions. The twin has its own cut enlarged as needed. Real places are completely split and common real data can be chosen anew there. At exceptional slots identical labelled inputs give the same ratios by the fibre lemma, including when the upper infinitesimal fibre jumps. The mixed pivot and sign agree by [X 131033–131080](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L131033-L131080). All other finite ratios of $C_v$ are one by §5, even at new ramification of the twin or $b$.

For clarity, no extension of a local normalization theorem across a monodromy jump is needed. On the twin the line calculation gives $[I]=[D_L/(D_{K_i}D_{K_j})]$ with twin fields understood. Apply (1) there with both ground counts one. Rearrangement gives
$$
 1=\prod_{v\ {\rm finite\ in\ twin\ cut}}[C_v]
   =\prod_{p\in S_N}[C_p].
$$
This also follows by the single-line argument [A 39426–39470](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39426-L39470) in its allowed setting. Use this computation separately for the repeated extension $L^+/K_i^+$, with **all** cubic places above $S_N$. The real blocks cancel between sources within each polygon. No absolute baseline across polygons is needed. Transporting the exceptional product back gives exactly the finite product required in (1), proving (2) generally.

## 7. The common Gram matrix and a falsifier

For the target set $w=\sqrt{D_L}w_0$ and $v_i=D_{K_i}u_i/\sqrt{D_L}$. By §§1 and 4–6,
$$
 \|w\|^2=M,\qquad w^*v_i=\|v_i\|^2=h,\qquad v_i^*v_j=1\quad(i\ne j).
$$
The three vectors exist simultaneously because only the regular representatives depend on the pair. Their open smoothing tests, charted periods, upper Whittaker row and upper Hilbert space were fixed by index before any comparison. Separate pairwise existence would not suffice.

The differences $v_i-v_j$ and $w-v_i$ give $h\ge1$ and $M\ge h$. Cauchy on $w$ and $\sum_i v_i$ gives $9h^2\le M(3h+6)$. Equivalently the two contrast eigenvalues are $h-1$ and the remaining block has diagonal $M,h+2$ and off-diagonal $\sqrt3 h$. For $M=5,h=3$ every two-column test passes ($18\le20$) but the full block determinant is $25-27=-2$. This is a counterexample to pairwise sufficiency, not an arithmetic example.

**Limits.** The numerical conclusion is conditional on the cited manuscript statements, including the exact normalization of the local Whittaker pairing, the finite normalized product formula on admissible realizations and the analytic selected identities. I found an application detail to strengthen in the draft's finite representative argument, not a refutation of any source statement. The following finite checks do not certify those analytic inputs. The parity filter is separate from Gram positivity. It follows here from the quadratic deck trace [A 10940–10951](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L10940-L10951) since an involution on an $M$-space has trace congruent to $M$ modulo two.

### Reproduction with Python 3

```python
from itertools import permutations
from fractions import Fraction as F
from math import prod
S=list(permutations(range(3)))
def mul(a,b): return tuple(a[t] for t in b)
e=(0,1,2)
R=[a for a in S if a!=e and mul(a,a)==e]
assert len(R)==3
for a in S:
    inv=next(b for b in S if mul(a,b)==e)
    for g in S:
        for d in S:
            assert mul(a,mul(d,g))==mul(mul(mul(a,d),inv),mul(a,g))
        for i in R:
            assert mul(a,mul(g,i))==mul(mul(a,g),i)
def val(n,p):
    k=0
    while n%p==0: n//=p; k+=1
    return k
for T in ([],[5,7,11]):
    c=108*prod(T)
    D=4*c**3-108
    assert D>0 and val(D,3)==3
    for p in [2,3]+T:
        v=F(int(p==2),3)
        d=int(p==3)+2*v
        assert val(c,p)>d and val(c,p)+v>2*d
        assert d>=v+F(int(p==3),2)
rows=[[h for h in range(1,M+1) if (M-h)%2==0 and 3*h*h<=M*(h+2)]
      for M in range(1,8)]
assert rows==[[1],[],[1],[2],[1],[2],[1,3]]
assert 2*3**2<=5*(3+1) and 3*3**2>5*(3+2)
print(rows)
```
