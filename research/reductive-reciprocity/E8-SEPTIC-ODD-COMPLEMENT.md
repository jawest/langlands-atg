# The odd complement in the septic extension

## What the comparisons decide

Let $K=\mathbf Q(\sqrt[7]2)$, $B=\mathbf Q(\zeta_7)$, $J=\mathbf Q(\sqrt{-7})$, $F=B^+$, $L=KB$ and $P=KJ$. Take a full bounded ordinary split $E_8$ position $q$ over $\mathbf Q$, regular root-integral, and write $m_E$ for the pinned multiplicity of its restriction to $E$. All manuscript results below are conditional on the pinned December inputs and their stated hypotheses.

The question is whether $m_P>0$. This would eliminate both equality models of the [two-period bound, §3](https://github.com/jawest/langlands-atg/blob/27a289be9ccd20c784d412df6de41e0aff9df823/research/reductive-reciprocity/E8-SAFE-PRIME-PERIOD-BOUND.md). It would not by itself prove $m_K>0$.

* **Positive subcase.** For a principal source with zero monodromy at all finite places, XXVI.A gives $m_P=1$ under its additional principal cochain hypothesis. This route uses the totally real source.
* **Obstruction over $J$.** The two exceptional models survive a stronger test than the cyclic trace identities. One can realize their odd deck actions on integral lattices so that degree-zero Tate cohomology recovers the lower spaces modulo the cyclic prime, degree-one Tate cohomology vanishes, and the tests hold on every conjugate and after arbitrary auxiliary base changes over $J$. A marked invariant Whittaker vector can be retained. This tests a possible strengthening of descent. No Tate comparison on the actual bare multiplicity spaces is assumed.
* **A distinction lost over $J$.** In dimension 75, every integral model fails even a quotient test if one asks to see the two complex-conjugation sign directions of the $B$-space in degree-zero translation Tate cohomology. In dimension 36 even this obstruction disappears. Section 5 explains the arithmetic gap in using it.

For general regular weights and arbitrary finite monodromy I do not obtain occurrence. The integral examples concern the specified character and period data. They do not construct automorphic forms.

## 1. The available positive theorem and its scope

In [XXVI.A, lines 46321–46333](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L46321-L46333), theorem `exceptional:full-unit` applies to **every** finite extension of a totally real source field. Take the source field $\mathbf Q$ and the extension $P$. Principal means the first exponents are in the orbit of the half-sum of positive coroots [lines 9747–9759](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L9747-L9759). The required [full-tests hypothesis](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L44371-L44378) imposes the [finite-depth input](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L40697-L40722) for fixed trivial coefficients on selected totally imaginary fields. The argument compares common residual images on common crystalline components [lines 44385–44401](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L44385-L44401), then returns through cyclic steps above the prescribed extension [lines 46365–46411](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L46365-L46411). This gives one also over $K$ itself under those extra assumptions.

Two tempting extensions of this reading fail.

1. The totally imaginary [tuple theorem](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L51404-L51413) refers to the [label list](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L10051-L10062). Its [setup](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L9999-L10017) assumes factorization through Weil and obtains toral connected closure. The [all-fields statement](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L51463-L51473) retains the Weil condition. A full source stays full at finite index [lines 38822–38847](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L38822-L38847). Passing to a totally imaginary field cannot make that connected closure toral.
2. Killing finite inertia does not kill Deligne operators. [XXII, lines 17348–17364](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L17348-L17364) explicitly preserves those homomorphisms. The final use of sphericity in the positive theorem depends on zero monodromy. Also a regular integral exponent need not be principal. The [varying-weight comparison](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L40894-L40917) starts with the same toral label hypotheses.

## 2. The first odd group and the elliptic comparisons

Eisenstein and coprimality give $G=\mathrm{Gal}(L/\mathbf Q)=U\rtimes H$, with $U=C_7$ translating the root indices and $H=C_6$ acting by multipliers. The quadratic subfield of $B$ is $J$ since the sum of the powers indexed by the nonzero squares modulo seven satisfies $X^2+X+2=0$. Thus
$$
 A=\mathrm{Gal}(L/J)=U\rtimes C,\quad C=\langle c\rangle=C_3,\quad
 c u c^{-1}=u^2,\qquad L^C=P .
$$
Here $u$ translates by one. The commutator subgroup is $U$. The seven conjugates of $C$ are the stabilizers of the seven points. The involution $i$ acting by $-1$ is outside $A$.

**Character descent.** Every linear character of $A$ factors through $A/U$. The six nontrivial characters of $U$ fall into two orbits $\{1,2,4\}$ and $\{3,5,6\}$ of exponents. Inducing a representative of each gives a pair of dual irreducible three-dimensional representations. This follows by restriction to $U$ and transitivity on its three distinct eigenlines. The dimensions exhaust 21 by squares. Complex conjugation on root indices exchanges the two orbits. In particular the augmentation part of the seven-sheet representation has no linear constituent.

The character-flat formula [XXII, lines 119294–119315](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L119294-L119315) and [119369–119383](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L119369-L119383) needs a **positive** character eigenspace in the derived adjoint. A finite character becomes trivial on a finite-index subgroup whose image is still dense. Its eigenspace is therefore zero since the adjoint has no invariant vector. This persists for induced sheets with transported coefficients. On the kernel of the sheet action and the character one has copies of the same full adjoint. Adding a permutation factor to the adjoint cannot create the required vector.

**Elliptic component trace.** In the induced frame of [XXVI.A, lines 10954–10981](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L10954-L10981) a sheet automorphism must commute with the Galois action. Inner corrections are forced to be trivial by the common dense subgroup and the trivial center. There is no $E_8$ diagram automorphism. On $A/C$ the equivariant permutation group is $N_A(C)/C=1$ because $C$ fixes just one point. On the regular sheets of $L/J$ the commuting permutations are right translations. The [pinned component formula](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L119184-L119245) then gives the familiar traces at orders three and seven. In particular the order-three trace is precisely $m_P$, with no strict positivity in that identity.

Taking several conjugate copies of $P$ does not change this conclusion. Label the isomorphic transitive sets by their unique equivariant identifications with $A/C$. A commuting permutation then just permutes the copies. A cycle collapses to one seven-sheet copy. Equivalently its tensor trace is $m_P$ by summing diagonal matrix entries in a basis. More generally cycles of isomorphic transitive sets with transport maps give the trace of the composite transport on one copy. This follows by contracting successive basis indices around the cycle. Pairing either of the two three-dimensional characters with a scalar trace cannot replace such an insertion by a map onto $J$.

**Vertex periods.** [XXII, lines 130846–130872](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L130846-L130872) uses [two involutions on the edge sheets](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L123497-L123546). The fibers of $L\to P$ on embeddings have size three. On the regular $A$-set there is no equivariant involution at all. Duplicating sheets allows involutions exchanging copies, but any matching preserves point stabilizers. On a union of regular copies, identify each matching between copies with right multiplication by a label in $A$. Each connected component of the underlying two-colored graph of copies is an alternating cycle. Going once around it acts on a fiber by a single right multiplication, the product of its labels. The stabilizer of a lifted connected component for the left $A$-action is therefore conjugate to the cyclic group generated by that product. It cannot be all of $A$. This rules out synthesizing an $A$-connected comparison from two colors on repeated regular sheets, even though an ordered product of different cubic generators can be a translation. A comparison with extra independent colors would require additional input.

## 3. What an integral test can detect

For a cyclic prime-order group $D=\langle g\rangle$ of order $l$ acting on a lattice $\Lambda$ write
$$
 N_D=\sum_{h\in D}h,\qquad
 T^0_D=\Lambda^D/N_D\Lambda,\qquad
 T^1_D=\ker N_D/(g-1)\Lambda .
$$
These are the two Tate groups. They can be calculated over $\mathbf Z_l$ since they are killed by $l$ (for the odd group use $l-N_D$ divisible by $g-1$ in the group ring). For a regular lattice both vanish by direct inspection of coefficients. A trivial rank-one lattice gives $\mathbf F_l$ and zero. The normalizer acts naturally on $T^0_D$.

Consider the following deliberately strong test over $J$. For each cyclic prime step require $T^0_D$ of the upper lattice to be isomorphic to the lower lattice reduced modulo $l$, equivariantly for the residual normalizer over $J$, and require $T^1_D=0$. This differs both from ordinary character traces and from identifying the full invariant spaces with lower spaces.

A first attempt at a countermodel by permutation bases would fail. If $m_P=0$, every point of a permutation basis must have trivial $C$-stabilizer. The $U$-fixed basis set is $C$-stable and free under $C$, so its size $R=m_B$ must be divisible by three. The endpoints have $R=1,5$. Even a signed permutation basis over $A$ would give the same obstruction, since any stabilizer has odd order and has no sign character. The distinction between such a basis and separate integral tests for cyclic subgroups matters.

## 4. Simultaneous integral countermodels

**Proposition.** Both extremal character and Gram models admit lattices satisfying the test in §3 on all odd cyclic steps over $J$, including every conjugate of $P$. They extend simultaneously to arbitrary finite overfields of $J$ for the same tests. The lattices can carry a primitive invariant Whittaker vector at every nonzero space, compatible under the degree-zero identifications. No integral perfect pairing is imposed.

### Rational representations and columns

Use the two rows
$$
 (M,R,x,r,b)=(36,1,6,2,5),\quad (75,5,15,5,10).
$$
Here $x=m_{KF}=3r$, $b=3r-R$ and $M=3r+6b$. Set
$$
 V=\mathbf Q[H/\langle i\rangle]^r\oplus W^b,
 \qquad W=\mathbf Q[U]_{\rm aug},
$$
where the first summand is inflated and $W$ has its affine action. On $A$, the first summand is $r$ regular copies of $C$ inflated across $U$. The trace at $u\ne1$ is $3r-b=R$. Every order-three element has trace zero. The reflection trace is $3r$, and an order-six multiplier has trace zero. Over $B$ use $\mathbf Q^R$ trivial under $C$ with $i$-trace one, and use the same involution over $J$. Thus $m_J=R$. Over $P$ and its conjugates take zero. Over $KF$ use $r$ regular copies of $C_3$, and over $F,\mathbf Q$ take lines. These are precisely the required cyclic traces, including $m_K=0$.

For explicit rational positive metrics, let $w$ be the sum of the three basis elements in the first regular summand. Give $w$ squared norm $M$. Let $a$ be the sum in the second summand for 36 and $w/5$ for 75. Prescribe
$$
 \langle w,a\rangle=x,\qquad \|a\|^2=(x+6)/7 .
$$
In the first row the determinant is $36\cdot12/7-36>0$. In the second these equations hold on the indicated line. Complete on the remaining invariant directions and the augmentation parts by orthogonal invariant positive forms. On the first $W$ use $x-1$ times the ordinary Euclidean metric and put $v_j=a+\delta_j-\mathbf1/7$. These columns have the required transport, squared norm $x$, pairing $x$ against $w$ and pairings one for distinct indices. At $B$ take a primitive invariant $w_B$ of norm squared $R$ and a unit invariant vertex pairing to one with it. For $R=1$ take the same vector, and for $R=5$ prescribe this positive Gram matrix on two independent trivial directions. The construction does not deduce the existence of a permutation basis from these forms.

### At three

Use the direct sum of the standard integral regular lattices and augmentation lattices over $\mathbf Z_3$. Restriction of $W$ to $C$ is integrally free of rank two over $\mathbf Z_3[C]$. Indeed the basis $\delta_j-\delta_0$ for $j\ne0$ splits into exactly the two three-element orbits of §2. Consequently the whole lattice is free over each conjugate of $C$, of rank $r+2b=12$ or $25$. Both Tate groups vanish as required at $P$. The vector $w$ is primitive and a norm, as it must be when this target is zero. On $B/J$ take identical trivial $C$-lattices with the same marked vector. Degree zero gives precisely the reduction over $J$.

### At seven

Write $T$ for the direct sum of $r-R$ trivial $\mathbf Z_7$ lines and $r$ copies of the augmentation lattice of $H/\langle i\rangle$. Its rank is $3r-R=b$. Use
$$
 \Lambda_7=\mathbf Z_7^R\ \oplus\ (\mathbf Z_7[U]\otimes T)
 \tag{1}
$$
with $H$ trivial on the first summand, affine multiplier action on the $U$ basis and its prescribed action on $T$. Translations act on the $U$ basis alone. The $U$-invariants over $\mathbf Q_7$ are $R$ trivial lines plus $T_{\mathbf Q_7}$, hence exactly the required $r$ inflated regular modules. The remainder is $W\otimes T_{\mathbf Q_7}\simeq W^b$. Indeed the character of $W$ vanishes off $U$ and $T$ is trivial on $U$. Character equality gives the isomorphism by semisimplicity, or by taking the same rational construction before extension to $\mathbf Q_7$.

The second summand of (1) is free over $\mathbf Z_7[U]$, so $T^0_U=\mathbf F_7^R$ and $T^1_U=0$. This is the correct $C$-module at $B$. Identify the first trivial generator with $w$ in the rational representation and its residue with $w_B$ under the odd comparison. This is possible because all trivial directions can be changed by an equivariant basis change. Notice that $V^U$ has dimension $6$ or $15$, not $1$ or $5$.

### Gluing and varying the base

Choose the ordinary integral lattice at all other primes. The local choices come from one $G$-stable lattice in $V$ by intersection inside $V(\mathbf Q)$. Explicitly the prescribed lattices lie between $N$ times and $1/N$ times the ordinary one for some $N$ supported at 3 and 7. Take the inverse image of the prescribed primary subgroups of this finite quotient. The vector $w$ is primitive at every prime and hence globally. At $B,J$ use an integral basis diagonalizing the involution with $w_B$ its first vector.

For any finite $E/J$ assign the lattice at $E\cap L$. The possibilities are $J,B,L$ and the conjugates of $P$ by the subgroup list of $A$. Field automorphisms over $J$ act by restriction to the intersection. For a cyclic prime automorphism group $D$ of $E$,
$$
                      E^D\cap L=(E\cap L)^D.
$$
If the image on the intersection is trivial, the test is ordinary reduction with its residual action. Otherwise the image has the same prime order and the test is one of the three just checked. In particular every base change of the original cyclic arrows that retains its degree is covered. For the conjugates of $P$ the target zero is canonical. This proves the proposition. It concerns the lattices and marked vectors, with the scalar columns on the original fields. It does not impose integral compatibility of all possible smoothing operators.

## 5. A rational sign test and the remaining arithmetic problem

Now retain $i$ in the normalizer of $U$. For **any** $G$-stable lattice affording either upper character, $i$ is the identity on $\Lambda^U$ since it is the identity on $V^U$. Hence it is the identity on $T^0_U$ and on every subquotient thereof. Over $B$ its trace is $m_F=1$ and its negative eigenspace has dimension $(R-1)/2$. This dimension survives reduction at seven by the integral idempotent $(1-i)/2$. At 75 it is two. Even a subquotient realizing that negative part is therefore impossible. At 36 the negative part is zero and (1) already matches the full action. This is a concrete difference between the odd character problem and the rational one.

More generally the required negative dimension can only come from the negative part of $V^U$, of dimension $(\dim V^U-x)/2$ since the moving translation eigenspaces have zero reflection trace. Thus the minimal sign comparison would imply $R-1\le R+b-x$, or $b\ge x-1$. The two rows give $5=6-1$ and $10<15-1$. This implication is a **test of a proposed comparison**, not an extra trace law.

What would be needed is a way to detect the mod-seven negative part of the pinned $B$ multiplicity in the degree-zero translation Tate group **after isolating that multiplicity**. An identity on an entire cohomology complex is insufficient without a passage to this particular subquotient. [XXVI.A, lines 87988–88020](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L87988-L88020) treats an involution on orthogonal blocks at two and subtracts Tate lengths. The [restriction on fixed groups](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L92853-L92870) concerns a construction starting from general linear groups. It does not forbid starting from $E_8$ itself. Even the principal spherical computation [lines 44415–44438](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L44415-L44438) has a cohomology polynomial with a factor $(1+t)^\ell$ for positive $\ell$ in that section's notation. Its ordinary alternating sum vanishes regardless of multiplicity. A bare Euler characteristic cannot extract the marked directions.

The odd-order tests thus fail for a specific reason. Integral freeness on the cubic subgroups can coexist with nonzero translation Tate classes in both models, and the latter classes have lost precisely the rational sign information needed to distinguish the second row. A genuine sign-sensitive comparison would still leave the first row to address. Neither a permutation basis nor such a comparison follows from the cited pinned formulas.

