# Referee report on 256 pinned copies for split $E_8$

**Verdict.** I would retain the two numerical claims with the conditional qualification in the statement. In particular, the large family has **exactly 256 strict bounded Weil classes** with matching entire local maps. This part can be proved using established Weil theory alone. Passing to all arithmetic positions of XXII and then to **256 discrete copies of the pinned tensor** requires the manuscript's results. Its normalized primitive mass is **16**. No unconditional spectral theorem is asserted here.

The object reviewed is [Four and 256 pinned copies, revision 0471bdae](https://github.com/jawest/langlands-atg/blob/0471bdae4c625bfea366b2a4044ba46f2a253249/research/reductive-reciprocity/E8-FOUR-COPIES.md) (A). References X below are to [XXII, revision a2bbc6fd](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex), taken as conditional inputs. I checked the applicability of the cited results, without independently establishing the theory of the marked tower, local packets or stable comparison.

Three checks give more than a reproduction of A. One can normalize two specific lifts, leaving precisely two freely prescribed four-bit values. In the large example **all** torus cohomology classes pass all cyclic tests. Also the maximum and the eight maximizers in a fixed frame follow from a dimension inequality and a quadratic space argument, without a census.

## 1. The integral lattice and the signs

Take a compact form $U$ of $D=E_8(\mathbf C)$ with maximal torus $T=V/\Lambda$. Coordinates are relative to eight orthogonal roots $e_i$ of squared length two, indexed by the three-bit points $i=0,\ldots,7$. Put $p_i=(1,i_0,i_1,i_2)^t$ in low-bit order, let $C$ be the binary row space of the matrix with these columns, and take
$$
 \Lambda=\mathbf Z^8+\tfrac12 C,\qquad
 P=(\tfrac12\mathbf Z)^8/\Lambda.
$$
In this notation adding half a binary code means taking all the indicated cosets. The affine functions have weights $0,4,8$ and pairwise even intersections, so $C=C^\perp$. The integral Gram determinant of the root sublattice is $2^8$. Adjoining the 16 cosets divides this determinant by $16^2$, giving one. The resulting even lattice has precisely the 16 signed axes and the $14\cdot16$ signed half-sums on affine planes as roots, by the squared-length equation. These generate the lattice and give $E_8$. Conversely in any root frame integrality puts glue in the half-grid, evenness makes the code doubly even and the determinant forces dimension four. Self-duality gives the ones row. After choosing it as first row the eight columns are distinct by exclusion of dual weight two, recovering this same description.

A syndrome is $\sum b_i p_i$ modulo two, identifying $[b/2]\in P$ with $\mathbf F_2^4$. Each sign mask acts trivially on $P$ and belongs to the Weyl group by root reflections. Use decimal masks with bit $i$ negating coordinate $i$. Put
$$
 a=177,\quad b=210,\quad c=116,\quad j=255,\quad G=\langle j,a,b,c\rangle.
$$
The fourth row of A is $j+a+b+c=232$ under binary addition. Its original four rows have the identity in columns $0,1,2,3$. Thus they are independent. Their eight columns are the distinct vectors of odd weight in four bits, so they are exactly the characters taking value $-1$ on inversion $j$.

For an integer check, form $D_m$ with rows $p_i^t$ on the support of $m$, in increasing order with ordinary entries 0 and 1. Write $\bar m=j+m$. The following are **signed integer determinants**, before reduction.

| $m$ | $\det D_m$ | $\bar m$ | $\det D_{\bar m}$ |
|---:|---:|---:|---:|
|177|1|78|−1|
|210|−1|45|−1|
|116|1|139|1|
|99|−1|156|−1|
|197|1|58|1|
|166|1|89|−1|
|23|1|232|−1|

For example subtracting the first row from the others leaves the determinant of the three differences in cube coordinates. The table simply evaluates those seven representative masks and their complements (the seven representatives are the nonzero sums of $a,b,c$). In particular every proper nonempty support and its complement give bases. No determinant in this table is a torus symmetry divisor.

## 2. A two-lift normalization and the local conjugators

Write $w_m$ for the sign action. The group $T[2]=(\tfrac12\Lambda)/\Lambda$ has order 256. There is an exact sequence
$$
 0\longrightarrow P\longrightarrow T[2]\xrightarrow{\ t\mapsto 4t\bmod2\ } C\longrightarrow0
$$
using lifts for the last map. For $m\ne0,j$ the action of $1-w_m$ from $T[2]$ to $P$ induces the map
$$
 C\longrightarrow P,\qquad d\longmapsto[(m\mathbin{\&}d)/2].
$$
It is invertible. Restricting an affine function to $m$ is bijective by $D_m$ and taking the syndrome there is bijective by $D_m^t$. Equivalently its integer matrix before reduction is $D_m^tD_m$ with determinant one. It follows that $T^{\langle j,m\rangle}=P$.

For **any** cocycle $z:G\to T$ subtract a coboundary to kill $z(j)$, possible by surjectivity of doubling on $T$. Commutation with inversion now gives $2z(g)=0$ for all $g$. Subtract a residual coboundary from $T[2]$ to kill $z(a)$ by the preceding isomorphism, since $(1+w_a)z(a)=0$ implies $z(a)$ is fixed by $w_a$ and hence lies in $P$. Commuting with $a$ then puts every value in $P$. All remaining coboundaries preserving both zeros come from $P$ and act trivially. Consequently the unique representatives are
$$
 z(j)=z(a)=0,\qquad z(b)=x,\qquad z(c)=y,\qquad (x,y)\in P^2
$$
extended additively. This proves $H^1(G,T)\simeq C_2^8$ without an orbit search.

Here is an explicit entire-map test. Suppose $q$ normalizes $T$ with Weyl map $\gamma$ onto $G$ and $q^z(w)=z(\gamma w)q(w)$, using the torus group law in the first factor. At any place of nontrivial cyclic Weyl image let $m$ generate it. If $m=j$ or the value vanishes, use the identity. Otherwise solve
$$
 d_m=(D_m^t)^{-1}\mathrm{synd}(z(m))\pmod2
$$
and extend those four bits by zero off $m$. Conjugate by $[d_m/4]$. Its commutator with any element over $m$ is $[d_m/2]=z(m)$, and with any element over zero it is trivial. This works for the entire preimage including arbitrary toral inertia. For example at $m=210$ a syndrome $p_1$ uses $e_1/4$. At trivial Weyl image use the identity. Thus $K(G)=H^1(G,T)$, where $K$ denotes the kernel of all cyclic restrictions. Neither the existence of an involution lift in $U$ nor cyclicity of the full local image was used.

## 3. Constructing the actual Weil maps

Take $M=\mathbf Q(\sqrt{17},\sqrt{89},\sqrt{257},\sqrt{769})$ and match radical flips with $177,210,116,232$ in that order. The primes are distinct (trial division through 27 suffices) and their valuations separate their square classes. For each smaller prime in the following table the entries are square roots of the larger prime modulo the smaller.

| modulus | 89 | 257 | 769 |
|---:|---:|---:|---:|
|17|2|6|2|
|89| |41|18|
|257| | |68|

Quadratic reciprocity supplies the reverse directions. All four primes are 1 modulo 8. Thus 2 and infinity split, each ramified prime sees only its own ramified quadratic direction by Hensel, and every remaining prime is unramified with cyclic decomposition group. In particular there is no two-generator local Weyl condition left untested.

**Finite lift.** For each prime $p_k$ use the order-four quotient of the cyclotomic group $(\mathbf Z/p_k)^\times$, written additively as $\eta_k$ on $W_{\mathbf Q}$. Parity cuts out $\mathbf Q(\sqrt{p_k})$ by the quadratic subfield formula. Complex conjugation dies since $(p_k-1)/2$ is divisible by four. Let $n_i$ be the image of the standard Weyl representative in the compact root $\mathrm{SU}(2)$ for $e_i$. Distinct root Lie algebras commute since the sums and differences have squared length four, and hence the connected root groups commute. Their representatives square to $[e_i/2]$ and have fourth power one. For the ordered binary row matrix $B$, the product
$$
 N(w)=\prod_i n_i^{\sum_k B_{ki}\eta_k(w)}
$$
is a genuine finite homomorphism lifting $\gamma$. On $W_M$ it can retain torus values. In particular claiming this construction splits the normalizer extension over $G$ would require an additional argument.

**Infinite part.** For each distinct column character $\ell$ let $R=M^{\ker\ell}$ and put $u_\ell=\sum_{\ell_i=\ell}2^i e_i$. On the two real slots of $R$ use the circle-valued additive expression
$$
 L_\ell(x)=n\,\frac{\log|x_1|-\log|x_2|}{2\log|\epsilon_1|}\pmod{\mathbf Z},\qquad n=1,2,\ldots,
$$
where $\epsilon$ is a fundamental unit with $|\epsilon_1|>1$. It kills units, including negative-norm units. Assign $(x)\mapsto-L_\ell(x)$ to principal ideals. For cyclic generators of the class group choose representing ideals $I$ of class order $h$ and take an $h$-th root of the assigned value on $I^h$. This defines the character on ideals since every relation reduces to these powers and principal ideals. Combine it with $L_\ell$ via the finite valuation ideal to get a continuous unitary Hecke character $\psi_\ell$ unramified at every finite place. These logarithmic characters are generally nonalgebraic. They kill rational idèles by rational principality and equality of the two real logs. Therefore $\psi_\ell^\tau=-\psi_\ell$ additively for the nontrivial quadratic automorphism, by the norm.

Use reciprocity and corestrict $u_\ell\psi_\ell$ from $W_R$ with the sign action. For two coset representatives $s_i$ write $w s_i=s_{wi}h_i(w)$ and take the sum of $s_{wi}\cdot u_\ell\psi_\ell(h_i(w))$. The identity $h_i(wv)=h_{vi}(w)h_i(v)$ gives the crossed law. On $W_R$ the result is $2u_\ell\psi_\ell$ because the two signs reverse together. Multiply the sum of these cocycles into $N$. This yields a continuous bounded homomorphism $q_n$, unramified outside the four primes, with trivial Deligne variable. Pullback along the marked projection gives an ordinary position in [X 528–606](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L528-L606), with semisimple central values by compactness.

**Independent check of the image.** On the positive infinite slots of $M$ with log coordinates $l_g$, restriction by the idèle norm gives the circle parameters
$$
 \frac{n}{\log|\epsilon_{\ell,1}|}\sum_{g\in G}\ell(g)l_g
$$
up to signs, writing $\ell(g)=\pm1$. The finite lift is trivial on these connected slots. The eight rows are orthogonal and nonzero, so their map to $\mathbf R^8$ is onto. Equivalently the unscaled sign matrix $A$ has $AA^t=16I_8$ and Gram determinant $16^8$. Multiplying by the cocharacters, though some are nonprimitive, surjects onto $T$. Thus $q_n(W_M)=T$ and the image is the full preimage of $G$ in the compact normalizer. This argument needs no independence of logarithms. At a fixed real localization the norm of the nonzero derivative grows linearly with $n$, distinguishing the tuples. The centralizer is precisely $T^G=P$, also in the complex group since inversion excludes a positive-real fixed part. The maps are elliptic and infinite-image.


## 4. Exhausting the competitors

### Ordinary Weil competitors without X

For a number field $F$, let two bounded homomorphisms $W_F\to D$ have the same good Frobenius classes almost everywhere. Conjugate their compact closures into $U$. For any finite-dimensional representation of $U$, let $V_1,V_2$ be the resulting unitary Weil representations. For any irreducible unitary constituent $R$ of their sum the partial Euler products of $V_i\otimes R^\vee$ agree outside a common finite set. Their pole orders at one equal the multiplicities of $R$ in $V_i$. Indeed use [C. Johansson, §3.2, Proposition 11](https://arxiv.org/pdf/1307.6478#page=8) for non-norm irreducibles, and for a norm power use the shifted Dedekind zeta function, regular and nonzero at one except for the trivial power, with its simple pole. Omitted finite factors are invertible there by unitarity. This argument uses no equidistribution hypothesis on the norm-one image.

Thus $V_1\simeq V_2$ for each such representation. Compact characters separate conjugacy classes, so the original two maps are elementwise conjugate. This does not yet give one global conjugator.

Pass to the joint compact closure. Conjugacy persists there, and the kernel of either projection is trivial by conjugacy to one. This gives a continuous graph isomorphism. On the first image choose a dense generator of $T$ and align its mate by an inner conjugator. The isomorphism now fixes $T$ pointwise. For each $h$ its mate acts identically on $T$ by conjugation, hence differs by an element of $T$. Since the torus itself is fixed, the difference descends to a cocycle on $G$. Conversely any such cocycle gives a map. Two aligned maps are globally conjugate exactly for differences by torus coboundaries, since a conjugator fixes $T$ pointwise. Complex conjugacy of compact maps gives compact conjugacy by polar decomposition. There is no further Weyl quotient, even by a permutation preserving the mask space.

Together with §2 this proves **exactly 256** for both the exterior and the whole-tuple fibre among bounded ordinary Weil maps. The proof does not assume that every possible competitor was constructed by quadratic induction.

### The extra step in X

In the marked theory competitors can start on $Z_F$. Use [X 707–742](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L707-L742) to get elementwise conjugacy at a fixed exterior for bounded Arthur parameters. Taking the arithmetic input equal to one rules out a nontrivial Arthur variable by the semisimple elements of its $\mathrm{SL}_2$. On the kernel of the Weil projection the original map is one in the group coordinate, so the competitor is also one. Alternatively the same compact graph argument applies immediately on $Z_F$. The extra step matters because Johansson's proposition alone makes no assertion about that larger source. X's whole-tuple and strict-class conventions appear in [X 118865–118894](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L118865-L118894).

## 5. From arithmetic classes to discrete multiplicity

These are conditional deductions. The full character-space comparison for a **quadratic** character of an exceptional diagram is essential to this proof.

1. For a bounded elliptic action on one simple ideal X uses an enhanced universal lift with connected fixed center and trivial $K^1$, and defines $h=B/R$ on its whole tuple [X 118903–118963](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L118903-L118963). The lift makes $R>0$. Central twists leave the ratio unchanged. The strict mass and its divisor are in [X 118865–118894](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L118865-L118894), [X 118966–118978](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L118966-L118978).
2. For a nontrivial finite Weil character $\chi$ occurring in the derived adjoint combine [X 147669–147691](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L147669-L147691) with [X 119294–119319](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L119294-L119319), [X 119369–119428](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L119369-L119428). On the universal lift with dual kernel $D'$ this gives
$$
 B_{D'}(y)=\sum_{[r]\in\mathcal P_{D'}(y)}
              \frac{h_{D'_{X_r}}(r)}{s_{D'}(r)},\qquad
 X_r=\mathfrak g_{\rm der}[r,\chi].
$$
The flat orbit above one class has size $|\Omega_X|s_{D'_X}/s_{D'}$, cancelling the normalizer and smaller divisors. The comparison is for the sum over every realization. Identifying individual summands of the two stable formulas would be invalid.
3. The scope follows through [X 145445–145457](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L145445-L145457), [X 146162–146176](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L146162-L146176), [X 146214–146249](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L146214-L146249), [X 146307–146315](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L146307-L146315), [X 147076–147138](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L147076-L147138). The guarded comparison is auxiliary. The jet proposition returns to the original field, and the flat proposition takes the indicated bounded ordinary tuple at an elliptic exterior. The shorter corollaries [X 147693–147732](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L147693-L147732) do **not** supply the quadratic $E_7,E_8$ cases. Nor does [X 145787–145800](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L145787-L145800) bound this fibre by the symmetry order. That lemma assumes a cyclic factor times inversion, whereas $G/\langle j\rangle$ has rank three.
4. On any regular connected torus image with elementary abelian Cartan action and no adjoint invariants, every occurring Cartan character is nontrivial quadratic and factors through Weil by [X 559–566](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L559-L566). For competitors on a universal tuple project to the adjoint semidirect diagram group. The diagram coordinate is prescribed. Align a dense generator of the connected torus using the inner conjugators from [X 707–742](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L707-L742) and the graph argument. Differences are inner because the diagrams match, and they centralize the regular torus, hence belong to its Cartan torus. All competitors therefore have the same Cartan action after alignment. Their full $\chi$-space lies in the Cartan since it centralizes the connected torus. Its centralizer is a proper Levi. On each simple ideal over its stabilizer field the projected torus stays regular, since all surviving roots were original roots and finite index preserves the connected component. The induced Cartan action remains elementary abelian, including the diagram action. A fixed vector on an ideal would transport to a nonzero invariant sum over the orbit. Thus induction on rank with [X 122603–122614](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L122603-L122614) for classical diagrams and $G_2$, including triality, gives one for **all** lower products. Hence $B=R$ in the universal ratio.

For the large rational example there is an especially short check of the last step. The eight characters are distinct, so the first chosen space is one root axis. The perpendicular roots are the 14 other signed axes and $7\cdot16$ half-roots, giving $E_7$. In this $E_7$ the seven remaining characters are distinct. Removing a second axis leaves 12 signed axes and $3\cdot16$ half-roots, giving $D_6$. Equivalently these subsystems have ranks seven and six and 126 and 60 roots, respectively. The alignment argument ensures the identical reductions for the projected competitors. This check uses the full space, not the selection of a line inside a multiple character.

For insertions the symmetry group is $P$. Its nonzero classes comprise eight singleton syndromes and seven distinct pair syndromes (nonzero differences of three-bit points). On a plane half-root the sign is $(-1)^{|A\cap b|}$ for support $b$ of a representative, and all axes are fixed. Seven planes avoid one point. Three contain both of two specified points and three avoid both. The fixed root counts are therefore 128 and 112, giving $E_7 A_1$ and $D_8$ by the simply laced root counts and the full frame. The $E_7$ here is perpendicular to the singleton axis. Apply [X 120573–120604](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L120573-L120604) to get weight one for every insertion, including identity. Centralizing a finite symmetry need not lower rank. The induction above lowers rank by centralizing a Lie algebra character space.

Since $E_8$ is centerless and simply connected, $K^1$ is trivial and there is no extra covering divisor [X 789–818](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L789-L818). The pinned formula [X 121748–121808](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L121748-L121808) and strict mass give
$$
 B_D(y)=256/16=16,\qquad
 m_{\rm disc}(\pi_*(y))=256(1+8+7)/16=256 .
$$
The nonidentity contribution is 240. This counts the tensor of the pinned locally generic members on the split form. It distinguishes neither a canonical basis of automorphic copies nor 256 global Whittaker functionals on the abstract irreducible tensor. For other members one must use the individual transported enhancement actions [X 121660–121689](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L121660-L121689).

## 6. Every finite base field

Let $F/\mathbf Q$ be finite, with $H=\mathrm{Gal}(M/(F\cap M))$ as subgroup of $G$. This equality with the restricted image follows by taking its fixed field and needs no normality of $F$. The connected compact closure remains $T$ by finite index, and each decomposition image remains cyclic. If $j\notin H$, some linear form is zero on $H$ and one on $j$. It is a column, so there is a fixed axis. Conversely $j\in H$ excludes all fixed vectors. For a nonelliptic restriction the vanishing of the discrete spectrum at that exterior uses [X 161246–161253](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L161246-L161253).

For rank $r\ge2$ containing $j$ fix any $m\in H-\{0,j\}$. Normalize $j,m$ as in §2. There are $r-2$ free values in $P$ and $T^H=P$. At rank one inversion alone gives trivial cohomology and $T^H=T[2]$. Reapply the comparison and insertion argument over $F$.

| Image | Symmetries | Strict whole-tuple count | Conditional mass | Conditional pinned count |
|---|---:|---:|---:|---:|
| $\langle j\rangle$ |256|1|$1/256$|1|
| rank 2 with $j$ |16|1|$1/16$|1|
| rank 3 with $j$ |16|16|1|16|
| rank 4 |16|256|16|256|

In fact restriction on these strict classes is surjective. For rank at least two extend the normalized basis starting with $j,m$ to one of $G$ and assign the extra values arbitrarily. Every restricted class then has $16^{4-r}$ rational preimages. At rank one all 256 merge. This is a statement about classes, with no invariant-space or spectral base change assumption. For example $\mathbf Q(\sqrt[7]2)$ has trivial intersection by degrees. The quadratic field $\mathbf Q(\sqrt{17\cdot89})$ retains inversion and rank three, while $\mathbf Q(\sqrt{17})$ loses inversion because the four original row coefficients of $j$ are all one.


## 7. Smaller family and general claims in A

For masks $89,226,68$ the sum is $j$. Normalize $j$ and 89 since 89 and 166 have unimodular determinants by §1. The only free value is $z(68)\in P$, so full $H^1$ has order 16. Only mask 68 fails to span all syndromes. Indeed 187 has six points and 226 and 29 have determinants $-1,-1$. The allowed syndrome at 68 is the span of $p_2,p_6$, hence there are four classes. The restriction to a supported torus inside $P$ is precisely the supported syndrome condition, since lifting a half-grid point and subtracting any lattice element still gives half-grid coordinates.

The first three primes and the same construction work. There are four distinct column characters, giving independent real log rows with Gram matrix $8I_4$ before scaling. On each character block use the indicated powers of two. For every touched block of a root the largest power dominates the smaller ones. The connected image $S$ is consequently regular, and its fixed connected torus for each mask has the same vanishing roots as the corresponding fixed connected torus in $T$.

For precision, alignment on this smaller $S$ still determines the toral kernel. For toral mates $t,t'$ compare $tu,t'u$ for all $u\in S$. The finite Weyl equations give closed cosets covering $S$, so one has interior and holds everywhere by connectedness. Its Weyl element fixes $S$ pointwise and is trivial. To see necessity of cyclic triviality take $h$ above a mask $m$ and multiply by $u\in(S^m)^\circ$ so the powers of $h^2u^2$ have closure containing $(S^m)^\circ$. Exclude the countably many proper character equations killing a character nontrivial there. The matched squares agree, so a conjugator lies in the centralizer of that subtorus, equal by roots to $Z_U((T^m)^\circ)$. This connected group also contains $hu$. Their commutator in $T$ belongs to its derived torus, generated by coroots perpendicular to the fixed space and thus contained in $(1-w_m)T$. Here the intersection with $T$ is the derived torus since it centralizes a maximal torus of the derived group. This gives necessity even when the local kernel contains no regular element. Conversely halving supported lifts suffices. With symmetry order 16 the conditional mass is $1/4$ and pinned count four.

### The binary formula and Klein four checks

For an arbitrary mask subspace $L$ of rank $r$ put $P_m=\langle p_i:i\in m\rangle$. After subtracting a single coboundary any cyclically trivial cocycle has values in $P$. Indeed start with lifts supported on each mask. In each active coordinate choose one mask containing it and zero that coordinate there by a coboundary. Two masks containing that coordinate have a sum missing it, forcing the difference of the two entries to be half-integral by the cocycle law. Thus the lifts now lie in the half-grid. The resulting cocycles are exactly the linear maps $f:L\to P$ with $f(m)\in P_m$. The remaining coboundaries are the maps $m\mapsto\mathrm{synd}(m\mathbin{\&}t)$ for binary $t$, since in active coordinates $4$ times a conjugating lift must be integral, and any such choice works. Write $u$ for their dimension and $v$ for the rank of the supported-value equations. Thus $\dim K=4r-u-v$. For full support a symmetry has $4t$ integral and its reduction is in the kernel of this same binary map. Every such reduction occurs with kernel $P$, giving order $2^{12-u}$.

For two independent generators with nontrivial character spaces $A,B,C'$ of signs $--,-+,+-$, respectively, and possible fixed space, the quotient is
$$
 \Lambda_{ABC'}/(\Lambda_{AB}+\Lambda_{AC'}+\Lambda_{BC'}),
$$
where subscripts denote intersection with the indicated sum. Kill the first generator value. The common value on the other two elements lies in the intersection of the $AC'$ and $BC'$ image tori. Subtract representatives to obtain $\lambda\in\Lambda_{ABC'}$. Modulo the $C'$ image the point is $[\lambda_A]$, fixed by the first generator since $2\lambda_A=(1+ab)\lambda$ for generators $a,b$. The kernel is the sum of the $AC',BC'$ lattices. Residual coboundaries contain the $C'$ image and give precisely the additional $AB$ projections by halving vectors of $\Lambda_{AB}$. Thus the dimension is bounded by each block size, hence by two. Masks 177 and 210 have $(u,v)=(6,0)$, since their three supports are bases and the six active coboundary columns are independent by restricting to each generator.

If the fixed space vanishes, each block is a negative space of a Weyl involution by multiplying a generator or their product by inversion. Such a space has an orthogonal root basis. A generic point in the fixed space has stabilizer generated by reflections perpendicular to that space, by the Weyl chamber theorem. Remove a negative root line by multiplying by its commuting reflection and induct. In the resulting frame the integral axes disappear in the displayed quotient. Dualizing the remaining glue quotient gives the intersection of the three block column spans. Dimension two would require block sizes $2,2,4$ or $2,3,3$. Two disjoint pairs have different spans, and the affine slice of a triple span contains just one point beyond that triple, excluding a disjoint pair. The sharp elliptic bound is one. For masks 205 and 242 the blocks are $\{6,7\},\{0,2,3\},\{1,4,5\}$, whose spans share $p_6+p_7=p_2+p_3=p_4+p_5$.

## 8. A proof of the frame maximum without enumeration

The following argument applies to all full-support $L$ in one root frame. Identify $P^*$ with $C$ by evaluating linear forms on the columns. For a nonconstant affine function $h$ let $A_h$ be its four-point support and put
$$
 L_h=\{m\in L:m|_{A_h}=0\},\qquad
 E_h=L^\perp\cap\mathbf F_2^{A_h}.
$$
Here superscripts on the binary coordinate space mean support. The equation space of rank $v$ is spanned by $L_h\otimes h$ as $h$ varies. The constant one function adds no equations. By restriction rank,
$$
 \dim L_h=r-4+\dim E_h .
$$
Choose the affine function basis $(h_1,h_2,h_3,h_4)=(x,y,z,1+x+y+z)$. Their pairwise sums are nonconstant. The four equation subspaces are independent, giving
$$
 v\ge 4(r-4)+\sum_i\dim E_{h_i}.
$$

The kernel $D_0$ of the binary coboundary map has dimension $8-u$. It injects into $\bigoplus_i E_{h_i}$ by $t\mapsto(t\mathbin{\&} h_i)_i$, since the supports cover all coordinates and the kernel condition is exactly orthogonality to each masked codeword. If the target is nonzero, this injection is **not onto**. A preimage of a nonzero vector in just one summand would be supported where all the other basis functions vanish. At most one point has that pattern, because the four evaluations distinguish points and never all vanish. A singleton in $L^\perp$ contradicts full support. Consequently
$$
 \dim K=4r-u-v\le8
$$
with equality requiring $D_0=0$, all four $E_{h_i}=0$ and equality in the equation bound. Then every $L_{h_i+h_k}$ is contained in $L_{h_i}\cap L_{h_k}$ by comparing its two independent basis coefficients. Its dimension is at least $r-4$, equal to the dimension of each of those two spaces. Hence the four $L_{h_i}$ coincide. Their intersection is zero, forcing $r=4$ and $v=0$. Conversely if rank four has $v=0$, every nonzero mask spans all syndromes.

To classify this last possibility, let $w$ be mask weight. The 15 nonzero weights are at least four and sum to 64 by full support. Also $\sum w^2\ge288$, since each coordinate is active eight times and each distinct pair together at least four times. Writing $w=4+e$ gives $\sum e=4$ and $272+\sum e^2\ge288$. Thus one weight is eight and the rest four. Every four-set is a nonplane since it spans. Conversely this distribution with no planes gives $u=8$ by the inversion and nonplane test in §2 (or by splitting a kernel word in $C$ across complementary nonplanes), and $v=0$.

Finally take the even-weight space modulo $\langle j\rangle$ with quadratic form $Q(m)=\mathrm{wt}(m)/2\bmod2$. Its polar form is dot product with radical removed. Both $C/\langle j\rangle$ and a maximizing $L/\langle j\rangle$ are totally singular three-spaces and they are complementary by absence of common planes. Conversely every totally singular complement gives such an $L$. Fix one complement using §1. All others are graphs into $C/\langle j\rangle$ of alternating bilinear forms on the fixed complement via the perfect cross-pairing. There are $2^3=8$, and adding these graph maps gives isometries fixing $C/\langle j\rangle$ pointwise and acting transitively.

These isometries come from coordinate permutations. Nonsingular vectors are uniquely represented by pairs, with polar product one exactly for intersecting distinct pairs. The maximal cliques of size seven in this graph are the stars of individual points, since pairwise intersecting edges without a common vertex form a triangle. An isometry therefore permutes the eight points, which determines it since pairs span. Preserving $C$ means preserving affine functions and hence being an affine permutation. The resulting lattice isometries are Weyl elements since $E_8$ has no diagram symmetry. This proves the exact eight and one orbit within the stated scope. It gives no classification of non-frame actions.

I also executed A §6 unchanged. The orbit size was eight and every census row matched, including the rank-four counts 14 at dimension six, zero at seven and eight at eight. The proof above is independent of that run.


## 9. Prior work and limits

* [M. Larsen, On the conjugacy of element-conjugate homomorphisms II](https://doi.org/10.1093/qmath/47.1.73), [§§2.8 and 3.1](https://citeseerx.ist.psu.edu/document?doi=f959c42641c07f83498c45a2b041e57c53c2e7ae&repid=rep1&type=pdf#page=9), already gives nonconjugate elementwise-conjugate maps to $E_8$. The double cover of $M_{10}$ goes through $\mathrm{Spin}(9)$ and the displayed adjoint restriction contains $21V_1$, ruling out a finite centralizer there.
* [J. Yu, Acceptable Compact Lie Groups](https://doi.org/10.1007/s42543-021-00038-6), [author version](https://arxiv.org/abs/1806.06316), classifies acceptable compact connected groups. The finite-source acceptability problem by itself gives neither simultaneous conjugacy on every decomposition group nor the size of a given fibre.
* [E. Lapid, A note on the Global Langlands Conjecture, p. 293](https://ems.press/content/serial-article-files/25824?nt=1#page=9) distinguishes global and placewise twisting and counts packets agreeing almost everywhere. His [Some results on multiplicities for SL(n)](https://weizmann.esploro.exlibrisgroup.com/esploro/outputs/journalArticle/Some-results-on-multiplicities-for-SLn/993266605403596) treats Hecke characters on abelian or $p$-extensions following Blasius (institutional abstract checked for this second reference). The difference between agreement almost everywhere and a whole local tuple is material here.
* [X 861–878](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L861-L878) already contains a conditional split $\mathrm{SO}_8$ example with two elliptic indices and identical local maps. The immediate split $E_8$ antecedent is [Abelian fibres](https://github.com/jawest/langlands-atg/blob/1c4fcb4508edf9917cf918ce65f4ad6af26d4454/research/reductive-reciprocity/E8-ABELIAN-FIBRES.md), with a smaller torus and a two-class example.

I found no matching 256-class calculation for this split $E_8$ whole tuple in the primary sources checked. This is a limited comparison and carries no claim of priority. The architecture here uses a full maximal torus as identity component, so it does not imply any multiplicity assertion for dense $E_8$ images.

## 10. Falsification checks and recommended edits

The following independent checks use ordinary integers. They test both the determinant signs and the arithmetic choices. No enumeration of cocycles is needed.

~~~python
from itertools import permutations
def det(m):
    rows = [[1, i&1, (i>>1)&1, i>>2] for i in range(8) if m>>i&1]
    assert len(rows)==4
    return sum((-1)**sum(s[i]>s[k] for i in range(4) for k in range(i+1,4))
               for s in permutations(range(4))
               if all(rows[i][j] for i,j in enumerate(s)))
a,b,c = 177,210,116
assert a^b^c^232 == 255
M = [a,b,c,a^b,a^c,b^c,a^b^c]
assert [(det(m),det(m^255)) for m in M] == [
    (1,-1),(-1,-1),(1,1),(-1,-1),(1,1),(1,-1),(1,-1)]
assert (det(226),det(29)) == (-1,-1)
primes = [17,89,257,769]
for p in primes:
    assert p%8==1 and all(p%i for i in range(2,int(p**0.5)+1))
for i,roots in enumerate([[2,6,2],[41,18],[68]]):
    p = primes[i]
    for q,x in zip(primes[i+1:], roots):
        assert (x*x-q)%p==0 and pow(p,(q-1)//2,q)==1
~~~

**Recommended wording changes.** In A §5 replace “real part” with “archimedean component” for the circle character. Replace “noncentral mask” with “mask other than zero and inversion” since the abstract mask group is abelian. For the assertion about realizing every census space specify how to continue beyond four primes. Inductively choose a prime $1\bmod 8\prod p_i$ by Dirichlet and use reciprocity. In the restriction statement specify conditional vanishing in the nonelliptic cases and the larger symmetry group for inversion alone. Keep the frame scope explicit. None of these changes alters the two reported rational counts.
