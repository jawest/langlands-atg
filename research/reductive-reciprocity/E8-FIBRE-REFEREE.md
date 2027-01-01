# Referee report on the split $E_8$ whole-tuple fibre

**Recommendation.** Retain the example with the conditional qualification in the theorem itself. I find two strict maps up to conjugacy in each specified fibre, subject to exterior recovery for the upper bound. The pinned discrete multiplicity two follows if the cited comparison and multiplicity results of XXII hold. I find no unconditional automorphic multiplicity theorem here. The most sensitive input is the full character-space identity for quadratic characters on exceptional universal models.

I reviewed [A, Abelian fibres](https://github.com/jawest/langlands-atg/blob/1c4fcb4508edf9917cf918ce65f4ad6af26d4454/research/reductive-reciprocity/E8-ABELIAN-FIBRES.md) and [C, Cyclotomic symmetries §4](https://github.com/jawest/langlands-atg/blob/1c4fcb4508edf9917cf918ce65f4ad6af26d4454/research/reductive-reciprocity/E8-CYCLOTOMIC-SYMMETRIES.md#L113-L127). X denotes [XXII at the specified revision](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex). All X references below are source lines and conditional inputs. This report audits their application, without certifying the manuscript's foundations or analytic proofs.

The following stronger checks help locate possible failures.

* The full torus cohomology has **eight** classes. A single involution test eliminates six.
* The exceptional weight computation for this example needs only one descent per exceptional simple action. There is a uniform rank bound for **every** competing lift.
* With $17,41$ in place of $17,89$, even full decomposition at the two bad primes still leaves **two** classes before modifying inertia. After modification the same Weyl data give one. Section 5 gives an explicit conjugator before modification and an obstruction afterwards.

## 1. Arithmetic construction and image

Use compact $U$ in $D=E_8(\mathbf C)$ with maximal torus $T=V/\Lambda$, $V=\mathbf R^8$,
$$
\Lambda=D_8\cup(\mathbf1/2+D_8),\qquad D_8=\{m\in\mathbf Z^8:\sum m_i\text{ even}\}.
$$
Here $D_8$ in lattice formulas denotes the root lattice. Split the coordinates into $A,B,C$ of sizes $2,2,4$. Let $a,b$ negate $AB,AC$ respectively and $c=ab$. The three distinct nontrivial characters of $\Gamma=\langle a,b\rangle$ occur on $A,B,C$. Thus there are no joint invariants, although each involution fixes a block.

The root inclusion integrates from simply connected $\mathrm{Spin}(16)$ into $U$. Its torus has lattice $D_8$ in plane rotation coordinates and maps by the lattice inclusion. In an orthonormal Clifford basis indexed from zero, take the ordered products on
$$
 P=\{0,2,4,6\},\qquad Q=\{1,2,4,5,8,10,12,14\}.
$$
Their squares are $+1$ by lengths $4,8$, and their interchange sign is $(-1)^{32-2}=1$. With planes $(2i,2i+1)$ their odd incidences are exactly $AB,AC$. Hence the section $\sigma$ is faithful even after passage to $U$. This verifies the lift independently of any general splitting assertion.

Let $M=\mathbf Q(\sqrt{17},\sqrt{d})$, $d=89$ or $41$, with $a,b$ changing the respective signs. For block $J$ let $R=M^{\ker\chi_J}$, where $\chi_J$ is its sign. Use $u_A,u_B,u_C$ supported on their own blocks with entries $(2,4),(2,4),(2,4,8,16)$. For each $n\ge1$ use on the two real slots of $R$ the additive circle character
$$
 \ell_R(x)=\frac{n(\log|x_1|-\log|x_2|)}{2\log|\epsilon_1|}\pmod1
$$
with fundamental unit $|\epsilon_1|>1$. This kills every unit since its two logarithms are opposite. Assign $(x)\mapsto-\ell_R(x)$ on principal ideals. For a cyclic decomposition of the ideal class group choose ideal representatives $I_i$ of orders $h_i$ in that group, $I_i^{h_i}=(x_i)$. Choose any $h_i$-th root in the circle of the prescribed value on $(x_i)$. The resulting ideal character is well defined since every relation reduces to these relations and principal ideals. Combined with $\ell_R$ via the finite valuation ideal it gives a continuous Hecke character $\psi_R$ unramified at every finite place. These are unitary logarithmic characters. No algebraicity hypothesis should be inserted.

It is trivial on rational idèles, since each extended rational ideal has a rational generator and the infinite diagonal contributes zero. Thus $\psi_R^\tau=\psi_R^{-1}$ for the nonidentity automorphism, by the norm. Regard it via Weil reciprocity and corestrict $u_J\psi_R$ to $W_{\mathbf Q}$ with the $\Gamma$ action. Explicitly, for coset lifts $s_i$ and $w s_i=s_{wi}h_i(w)$ sum $s_{wi}\cdot u_J\psi_R(h_i(w))$. The identity $h_i(wv)=h_{vi}(w)h_i(v)$ proves the crossed law. On $W_R$ the result is $2u_J\psi_R$ because both signs reverse. Sum over $J$ to get $f$ and set $q=f\,\sigma(\gamma)$, writing the group product multiplicatively and $\gamma$ for the quotient to $\Gamma$. All values lie in $S\sigma(\Gamma)$, with $S$ the product of the three cocharacter circles.

**Independent surjectivity check.** On $W_M^{\rm ab}$ restrict by the idèle norms to the three quadratic fields. On the four positive infinite slots with arbitrary log coordinates $l_g$, the three circle parameters are
$$
 \frac{n}{\log|\epsilon_{J,1}|}\sum_{g\in\Gamma}\chi_J(g)l_g
$$
up to ordering signs. The rows are mutually orthogonal and nonzero. The real linear map is onto, hence so is the circle map, regardless of ideal roots or relations among regulators. The compact image is exactly $S\rtimes\Gamma$. At one real localization the norm of the derivative scales by $n$, distinguishing the family. Outside the discriminant primes inertia acts trivially by the restriction formula. The marked pullback over the Weil projection is bounded, with trivial Deligne variable and semisimple central values [X 528–606](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L528-L606). The central norm line has zero derivative since its direction must be invariant. These verifications concern ordinary positions.

No root vanishes identically on $S$. In fact on each touched block a root pairs nontrivially with its vector. For $\pm e_i\pm e_j$ use distinct entries within a block, and for the half-roots use dominance of the largest entry over the sum of the others. Thus $Z_U(S)=T$ by connectedness of torus centralizers. The full symmetry group lies in $T_{\mathbf C}$ and equals $T^\Gamma$, since the positive real factor has no invariants. A lift $v$ is fixed precisely when $2v$ is integral with the three block sums of $2v$ equal modulo two. The two parity differences are independent on $(\frac12\mathbf Z)^8/\Lambda$ of order $256$. Of the $64$ fixed points, exactly $32$ have even total sum of $2v$ and are killed by two. All are killed by four. Thus the group is $C_4\times C_2^4$ and the map is elliptic.

## 2. Exhaustion of the fibre

An exterior means equality of good evaluated classes away from finitely many places. A whole tuple requires conjugacy of the entire marked local maps separately at every place. Strict equivalence uses one global inner conjugator.

Use [X 707–742](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L707-L742) for the implication from a common exterior to elementwise conjugacy of bounded Arthur competitors. Taking the global argument equal to one rules out a nontrivial Arthur variable by its semisimple elements. In compact forms, complex conjugacy implies compact conjugacy by polar decomposition. In the joint compact closure conjugacy persists by closedness, and either coordinate equal to one forces the other to be one. The closure is therefore the graph of an isomorphism. Align one dense generator of $S$ and thus all of $S$. A mate of $h$ differs from $h$ by an element of $T$, since their conjugations agree on $S$. In the constructed image the kernel is exactly $S$, so the difference descends to a cocycle on $\Gamma$. Even if the toral kernel were larger, comparing $tu,t'u$ for all $u\in S$ forces $t=t'$ for toral mates. The finitely many Weyl equations cover $S$ by closed cosets, one with interior, hence one valid everywhere. Its Weyl element fixes $S$ pointwise and is trivial.

Conversely every crossed correction gives a position, and an aligned global conjugator must centralize $S$ pointwise. Only torus coboundaries are to be divided out. In particular one cannot permute the marked quotient. For a local test the conjugator must centralize the kernel image and implement all the differences on lifts at once. A coboundary on the decomposition group suffices. Necessity will depend on the kernel.

### Independent calculation of all corrections

For a single involution $s$ fixing a block of size $k$, the lattice sequence and averaging give
$$
 H^1(\langle s\rangle,T)=\Lambda^s/(1+s)\Lambda
 =D_k/(2\mathbf Z^k+\mathbf Z\mathbf1).
$$
Indeed projection of $\Lambda$ onto that block allows all integral or all half-integral entries since the other block can correct parity. The norm doubles that projection. Thus $b,c$ give zero and $a$ gives $\mathbf F_2^2$. Every class at $a$ lifts by $z(a)=[\lambda_C/2], z(b)=0$ for $\lambda_C\in D_4$ supported on $C$. These are commuting cocycle data of exponent two, as $b$ inverts that block.

In the restriction kernel kill $z(a)$. Then $x=z(b)=z(c)$ is fixed by $a$ and lies in the intersection of the images of $AC$ and $BC$, by cyclic triviality. Subtract representatives. The $A$ entries in the $AC$ representative are both integral or both half-integral. Residual coboundaries $(1-b)T^a$ contain the entire $C$ image. Integral $A$ entries can be absorbed by padding with an integral $C$ vector to reach even sum. The other possibility gives
$$
 z_0(a)=0,\qquad z_0(b)=z_0(c)=[(1/2,1/2,0,0,0,0,0,0)].
$$
It works since doubling the displayed lift gives a lattice vector, and subtracting $\mathbf1/2$ puts it on $BC$. For a residual coboundary $2(v_A+v_B)\in\Lambda$ forces $2v_A$ integral, and the zero $B$ coordinates of the comparison prohibit a half-integral lattice shift. Thus $z_0$ survives. Together with the exponent-two lifts this proves
$$
 H^1(\Gamma,T)\simeq C_2^3,\qquad H^1_{\rm cyc}=\langle[z_0]\rangle.
$$

**Why the six others fail.** Take $h=u\sigma(a)$ with $u$ on the $C$ circle such that $u^2$ generates it densely. The mate has the identical square. Any conjugator centralizes that circle. Its connected centralizer has exactly the $D_4$ roots on $AB$, by the block calculation, and contains $h$. The difference is a commutator there and belongs to the derived group's maximal torus, the image of $AB$ (intersect the ambient torus with the derived group by centralizing its maximal torus). This is $(1-a)T$. Hence restriction to $a$ must vanish. Conversely cyclic triviality gives elementwise conjugacy by halving representatives on flipped blocks. This proves the exact two-class exterior bound with just one circle test.

For $d=89$ the discriminants $17,89,1513$ are odd. At 17 use $89\equiv4$, at 89 use quadratic reciprocity, and at infinity use total reality. Everywhere else the decomposition group is unramified and cyclic. Consequently the same torus conjugator works on each entire local map, including inertia. No local compatibility across places is needed. The two strict maps themselves and these conjugacies are explicit independently of X.

## 3. Audit of weights and multiplicities

Here are the precise additional implications used from X. The universal lift of an elliptic simple action has connected fixed center and trivial $K^1$. Its weight is the ratio $B_U(y)/R_U(y)$ for that model (here $U$ temporarily denotes the enhanced group), with $R_U$ the positive sum of reciprocal strict divisors [X 118868–118963](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L118868-L118963). For a finite nontrivial Weil character appearing with multiplicity $m>0$ in the derived adjoint, combine the flat comparison [X 147669–147691](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L147669-L147691) with [X 119294–119319](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L119294-L119319), [X 119369–119428](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L119369-L119428) to obtain
$$
 B_U(y)=\sum_{[q']\mapsto y}\frac{h_{U_{X_{q'}}}(q')}{s_U(q')},
 \qquad X_{q'}=\mathfrak g_{\rm der}[q',\chi].
$$
The sum uses all strict realizations of the lifted tuple. In fact the normalizer orbit has size $|\Omega_X|s_{U_X}/s_U$, cancelling the normalizer divisor and the smaller centralizer divisor. No termwise equality of two mass formulas is licensed.

**Scope check.** The shorter result [X 147718–147732](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L147718-L147732) alone is insufficient. The relevant chain runs from the exceptional range [X 145445–145457](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L145445-L145457) through the explicit quadratic cases [X 146214–146240](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L146214-L146240), the auxiliary jet lemma [X 146307–146315](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L146307-L146315), local comparison [X 147076–147112](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L147076-L147112), then the single universal group with nontrivial finite character [X 147126–147138](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L147126-L147138) and the flat proposition. The restrictions for isolating auxiliary positions do not have to be imposed on $\mathbf Q$ or on a stabilizer field. This is a substantive reliance on the general propositions, including quadratic $E_7,E_8$. If those are withheld, the arithmetic pair by itself gives no value for $B$.

### A direct proof for the Klein four case

For each class, insert any symmetry $s$. It is toral. The connected centralizer contains the full torus and has roots among the original roots. The connected image remains regular on each surviving simple factor over its stabilizer field. Indeed passage to finite index preserves the connected compact closure component (the smaller closure is closed of finite index), and every retained root is nontrivial there. The Cartan action on a stabilized ideal is the restriction of the block action to the span of the corresponding coroots. This includes any outer action. There are no invariants on a stabilized ideal, since an invariant vector would transport unambiguously to a nonzero invariant sum in the ambient algebra. This verifies the ideal convention of [X 118949–118963](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L118949-L118963), [X 120573–120604](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L120573-L120604).

Every subsystem is simply laced. For an exceptional factor of rank $r=6,7,8$, the Cartan is a sum of at most three distinct nontrivial quadratic characters, with repetitions. Take the largest multiplicity $m\ge\lceil r/3\rceil$. These finite characters factor through Weil by connectedness of the kernel [X 559–566](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L559-L566). On the action under consideration the entire character space is in the Cartan because the connected image acts trivially on it and no root is trivial there. Lifting to the universal model leaves the derived adjoint unchanged. Every competitor has this same multiplicity by [X 619–630](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L619-L630), [X 119302–119319](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L119302-L119319). Its full space is toral and its Levi has derived rank at most $r-m\le5$. This applies even if one has no individual alignment of these competitors. Their Levi root systems are simply laced, hence all simple factors are classical. The unit theorem [X 122603–122614](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L122603-L122614) allows arbitrary diagram actions, including triality. Thus every numerator in the displayed sum is one, giving $B_U=R_U$ and weight one. For the original $E_8$ the largest multiplicity is four, and on the displayed map the centralizer of that character space has type $D_4$.

This proof avoids a possible circular step in which a centralizer of a finite symmetry is assumed to lower semisimple rank. The rank drop used here is for a nonzero **Lie algebra character space**.

### The broader induction in C

I also find C §4 valid under the same inputs. For clarity, project the compared universal maps to the adjoint semidirect product with the fixed diagram group. The exterior comparison gives conjugators by the connected inner group for each argument. The joint graph argument applies in compact forms including the diagram coordinate. Align the connected torus by an inner conjugator on a dense generator. For every argument the two transformations induce the same conjugation on this torus, and their quotient is inner since the diagram coordinates agree. It belongs to the inner Cartan by regularity. Thus the Cartan actions agree even when the full lifts do not. In particular the entire finite character space for each competitor is in that Cartan. A nontrivial character exists by abelianness and ellipticity. Its centralizer lowers rank, and over each stabilizer the retained roots, abelian Cartan action and invariant-sum argument above apply again. This proves the induction with the stated classical and $G_2$ bases. It would be unsafe to infer abelian Cartan action simply from an abelian diagram image.

### The actual two normalizations

There is no residual central quotient for split $E_8$ (center trivial, simply connected, $K^1=1$, see [X 789–818](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L789-L818)). All insertions have weight one by the product formula [X 120573–120604](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L120573-L120604). By strict primitive mass [X 118966–118978](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L118966-L118978) and the pinned formula [X 121748–121808](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L121748-L121808),
$$
 B_D(y)=\frac{2}{64}=\frac1{32},\qquad
 m_{\rm disc}(\pi_*(y))=\sum_{i=1}^2\frac1{64}\sum_{s\in T^\Gamma}1=2.
$$
Here $\pi_*$ is the tensor of the pinned locally generic members. For another member the individual formula [X 121660–121689](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L121660-L121689), [X 121730–121743](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L121730-L121743) averages its enhancement traces separately for each index. With unit weights this gives $\dim M_1^{T^\Gamma}+\dim M_2^{T^\Gamma}$ using the respective transported actions. Equal abstract symmetry groups do not identify these actions. Nor does the pinned count specify two canonical embeddings or two independent Whittaker functionals on the abstract tensor. A functional on an isotypic space can select one direction in the dual multiplicity space.

## 4. Restriction for the $17,89$ pair

For any finite number field $K/\mathbf Q$ the remaining group is $\mathrm{Gal}(M/(K\cap M))$, by the fixed field of the image on $M$. Normality of $K$ is unnecessary. The connected torus is unchanged by finite index. In the disjoint case the restricted image still contains $S$ and surjects to $\Gamma$, hence equals the previous image. All decomposition images remain cyclic. The upper bound, local test and weight proof over $K$ apply anew, including to competitors that need not descend. This includes $\mathbf Q(\sqrt[7]2)$ by Eisenstein and coprime degrees. If $K\cap M\ne\mathbf Q$ the remaining group is cyclic or trivial. The correction becomes a coboundary, and the positive-dimensional fixed Cartan makes the restricted position nonelliptic. Discrete vanishing for the whole exterior uses [X 161246–161253](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L161246-L161253). There is no inference of monotonicity or invariant descent.

## 5. A sharper control at 17

Set $d=41$. Since $41\equiv7\bmod17$ is a nonsquare ($7^8\equiv-1$), reciprocity gives the reverse nonsquare as well. At both bad primes the decomposition group is all of $\Gamma$ with ramified and unramified quadratic directions. Elsewhere it is cyclic.

**Before adding ramification the fibre still has size two.** At either bad prime $p$, each quadratic field $R$ has just one place there. The unramified local character $\psi_R$ has square trivial. In the unramified extension use the rational uniformizer $p$ and in a ramified one use the radical whose square is rational. The local character is trivial on $\mathbf Q_p^\times$ by the rational idèle assertion in §1. Thus each corestriction vanishes on the local subgroup over its own $R$, by the doubled restriction formula. In particular $f$ locally factors through $\Gamma$, and on $a$ its $C$ term vanishes because $a$ fixes the $C$ field. Its other terms are supported on $AB$. The local cocycle class is therefore either zero or $[z_0]$ by §2.

It remains to conjugate the two **sections** simultaneously in $U$. Write $e_I$ for a Clifford product. A lift of $z_0(b)$ is $\pm e_{\{0,1,2,3\}}$ by two plane half-turns. Hence the desired second product is $\pm e_{Q'}$, $Q'=Q\mathbin{\triangle}\{0,1,2,3\}$. The permutation $(0\ 2)(1\ 3)$ preserves $P$ and takes $Q$ to $Q'$. Correct any signs of the two products independently by diagonal sign changes on pairs of axes. For the first use axes $2,7$ ($2\in P\setminus Q'$), for the second use $3,7$ ($3\in Q'\setminus P$). Axis 7 lies outside both. These orthogonal transformations have determinant one, so lift to Spin, giving the required conjugation. If the local class was $[z_0]$, interchange the two sections and use the inverse. This proves whole-map equality also at both noncyclic places. It falsifies the proposed shortcut of merely testing torus coboundaries on all decomposition groups.

**After adding ramification one can keep exactly the same connected torus.** Here is an independent prescription replacing the normal basis and allowing all corrections inside $S$. Write $E=M_w$ at 17. Put
$$
 t=[(u_A+32u_B+1024u_C)/17^4]\in S.
$$
The numerator entries are superincreasing and sum to $30918<17^4$. Every root pairs nontrivially with the numerator and has pairing of absolute value below $17^4$. Since these pairings are integers, $4t$ is regular. Let $t_J$ denote its three summands in $t$ before multiplication by four.

Take the $\mathbf Z_{17}$ span of $1,\sqrt{697},\sqrt{17},\sqrt{41}$ scaled by $17^k$ for $k$ sufficiently large that exponential and logarithm are inverse on the resulting lattice $L$ and $\exp L$. Send the four scaled basis elements respectively to $0,t_A,t_B,t_C$ by reduction of coefficients modulo $17^4$. The signs match, so this defines an equivariant character on $\exp L$, attaining $t$. Extend through $\mathcal O_E^\times/\exp(17^4L)$ by divisibility of $S$, and project the finite image to its 17-primary part. This preserves the prescription and kills $-1$.

Give the other finite units trivial values. On the four infinite logarithms prescribe inverse lifts in $\mathrm{Lie}S$ of the finite values on three fundamental units. Their logarithms are a basis of the trace-zero hyperplane by Dirichlet, so extend linearly to all four coordinates. Torsion units are already killed. The product descends to the open subgroup of the idèle class group represented by the infinite slots times finite units. Extend to the finite class group cosets by the root construction of §1. Continuity holds on the open subgroup. Corestrict this $S$-valued character from $W_M$. At the unique place over 17 the four terms on $\exp L$ agree by equivariance and local reciprocity, so the added kernel image on inertia contains $4t$. The original map is trivial there by the preceding calculation.

The infinite log matrix now has the form $nD+E_0$ in three circle coordinates, with $D$ of rank three and $E_0$ fixed. A nonzero leading minor proves surjectivity for all sufficiently large $n$. Thus the connected image remains exactly $S$. Any conjugator at 17 must centralize $4t$, hence belong to $T$ by regularity and connectedness of semisimple centralizers in simply connected $E_8$. Full decomposition would then trivialize $[z_0]$, impossible. The exterior still has two classes and this whole tuple has one. Conditionally its mass and pinned multiplicity are $1/64$ and one. This isolates the effect of changing the local kernel while holding both connected image and Weyl action fixed.

## 6. Literature and scope of the claim

* Michael Larsen, [On the conjugacy of element-conjugate homomorphisms II](https://doi.org/10.1093/qmath/47.1.73), Q. J. Math. 47 (1996), 73–85, [text §§2.8, 3.1–3.2](https://citeseerx.ist.psu.edu/document?doi=f959c42641c07f83498c45a2b041e57c53c2e7ae&repid=rep1&type=pdf#page=10), already gives unacceptability of $E_8$. The source uses a double cover of $M_{10}$ through $\mathrm{Spin}(9)$. The adjoint restriction has a 21-dimensional trivial summand from the complementary $\mathfrak{so}_7$ in $\mathfrak{so}_{16}$, so that construction does not give the finite centralizer needed here.
* Jun Yu, [Acceptable Compact Lie Groups](https://doi.org/10.1007/s42543-021-00038-6), [author manuscript](https://arxiv.org/abs/1806.06316), classifies acceptable connected compact groups, excluding $E_8$. This concerns elementwise conjugacy from finite groups. It does not determine the number of Weil maps with prescribed whole local restrictions.
* Song Wang, [Dimension Data, Local and Global Conjugacy in Reductive Groups](https://arxiv.org/abs/0707.0144), abstract, includes $E_8$ as a **source** of embeddings into an even orthogonal group. The roles are reversed here. Local conjugacy of embeddings in this sense should be distinguished from the simultaneous local Weil test.
* Erez Lapid, [Some results on multiplicities for SL(n)](https://weizmann.esploro.exlibrisgroup.com/esploro/outputs/journalArticle/Some-results-on-multiplicities-for-SLn/993266605403596), Israel J. Math. 112 (1999), 157–186, studies packets from Hecke characters for abelian or $p$-extensions, following Blasius. This comparison uses the institutional abstract only. For the issue of dependence on realization see also Lapid and Mao, [A conjecture on Whittaker–Fourier coefficients of cusp forms](https://arxiv.org/pdf/1309.3190#page=3), p. 3.
* Within the conditional manuscript itself [X 861–878](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L861-L878) already announces exactly two elliptic indices with the same everywhere local maps for split $\mathrm{SO}_8$ and two pinned contributions, with finite image. This is especially close to the assertion under review.

The additional content relative to these comparisons is the combination of a split $E_8$ target, an explicit infinite compact Weil image with finite symmetry, exact whole-tuple exhaustion over $\mathbf Q$, the restriction rule and a local change separating the classes. No priority claim is intended. The family has a toral identity component. It does not settle a multiplicity question for Zariski-dense $E_8$ sources.

## 7. Checks reproducible with Python 3

These check the delicate signs and the size of the involution tests independently of the analytic inputs.

~~~python
from itertools import product
from math import prod
for k, size in [(2, 1), (4, 4)]:
    even = [v for v in product(range(2), repeat=k) if sum(v)%2 == 0]
    assert len({min(v, tuple(1-i for i in v)) for v in even}) == size
P, Q = {0,2,4,6}, {1,2,4,5,8,10,12,14}
R = Q ^ set(range(4))
perm = lambda i: i ^ 2 if i < 4 else i
assert set(map(perm,P)) == P and set(map(perm,Q)) == R
for pair, signs in [({2,7}, (1,0)), ({3,7}, (0,1))]:
    assert tuple(len(pair & I)%2 for I in (P,R)) == signs
v = [2,4,64,128,2048,4096,8192,16384]
assert sum(v) == 30918 < 17**4
assert all(x > sum(v[:i]) for i,x in enumerate(v))
assert all(sum(a*b for a,b in zip(h,v))%17**4
           for h in product((-1,1), repeat=8) if prod(h)==1)
for d, sign in [(89,1),(41,-1)]:
    assert pow(d,8,17) == sign%17
    assert pow(17,(d-1)//2,d) == sign%d
~~~

**Suggested edits to A.** State the unconditional lower bound for explicit maps separately from exterior recovery and from the spectral result. Include the quadratic comparison chain and short rank estimate in the example. Specify that the $17,41$ one-class result is for the modified position only. Keep the separate transported enhancement actions in the individual formula. With those clarifications I find no remaining internal obstruction to the conditional claim.
