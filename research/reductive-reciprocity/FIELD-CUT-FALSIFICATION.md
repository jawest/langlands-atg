# Field cuts, inner forms and a falsification test for reciprocity

**Verdict.** The published transcription of the January 1967 letter explicitly accommodates inner twisting. Neither the Hasse principle nor a failure of global conjugacy from local conjugacy contradicts its transfer question. There is a genuine category trap in reading one word literally. There is also a uniform obstruction to adding uniqueness. Over **every number field**, even with finite image in split dual $E_8$, one can arrange **exactly 256** global conjugacy classes with identical local maps up to conjugacy at each place. This count concerns Galois homomorphisms. It gives no automorphic multiplicity.

The two reductions below go in opposite directions. Totally imaginary fields eliminate the choice of $E_8$ form. Allowing all connected reductive groups over $\mathbf Q$ already encodes weak same-field transfer over arbitrary number fields. Neither simplification eliminates the global parameter problem.

## 1. What the texts ask

Page numbers refer to the linked versions. [Langlands's editorial account, under Letter to André Weil](https://publications.ias.edu/book/export/html/2) dates the undated letter between January 6 and 16, 1967 and records four added footnotes and minor changes in typing. I use the [IAS transcription](https://publications.ias.edu/sites/default/files/letter-to-weil-1967-01_rpl_4.pdf), with its own pagination.

* **Pp. 1–2.** He asks for an opinion on “two more general questions”. The setup starts over the rationals or a completion. The split cover, intermediate character lattice, dual lattice and action preserving chosen simple root vectors already distinguish isogeny and descent data. A description by Dynkin type alone would lose even the distinction between $SL_2$ and $PGL_2$.
* **[Pp. 3–4](https://publications.ias.edu/sites/default/files/letter-to-weil-1967-01_rpl_4.pdf#page=3).** “The twisting can be accomplished in two steps.” First comes the pinned action $\delta$, then an inner cocycle. Integral compact subgroups and almost-everywhere splitting with suitable integral conjugators enter as assumptions. For an almost-everywhere Hecke eigenform he obtains semisimple classes in the **local** semidirect product, then discusses changing embeddings. This uses no assertion that a family of local twists determines or even comes from a global twist.
* **[P. 5](https://publications.ias.edu/sites/default/files/letter-to-weil-1967-01_rpl_4.pdf#page=5), manuscript markers [9]–[11].** The first question concerns meromorphic continuation, poles and a functional-equation comparison. The second takes a homomorphism $\omega$ over the quotient map of finite Galois groups. Given a source eigenform on some inner form, take the images $\alpha_p$ of its good classes. He asks whether an automorphic form exists on **some** target inner form matching those classes at almost all primes. Examples (i)–(ii) allow Eisenstein series. Example (iii) starts from the trivial group. Thus even finite Artin data can enter, without any postulated classification of all geometric Galois maps.
* **[Pp. 6–8](https://publications.ias.edu/sites/default/files/letter-to-weil-1967-01_rpl_4.pdf#page=6).** The permuted torus encodes a multiplicative group over a subfield. In (iv), p. 7, he notes that unlike the first question the second is sensitive to the base field. He treats $\mathbf Q$ and contemplates reformulation over number fields. The splitting-law application uses representations into $GL_m$. This passage does not claim that solving a fixed split group over $\mathbf Q$ gives descent from every extension.

Three later comparisons matter.

1. Langlands, [*Problems in the Theory of Automorphic Forms*, pp. 16–19](https://publications.ias.edu/sites/default/files/problems-in-the-theory-of-automorphic-forms_rpl.pdf#page=16), Questions 3–7. Question 3 asks about passage from an inner twist to a quasi-split group. Footnote 1 attached to **3** explicitly warns of failure in crude form. Questions 4–5 use a **complex analytic** homomorphism and quasi-split groups. Question 5 asks about occurrence of a tensor of local choices, with Eisenstein qualifications on p. 17. The diagonal restriction-of-scalars example spans pp. 17–18. Questions 6–7 use Weil groups and the unitary dual-group model, with a quasi-split global target on p. 19. One cannot silently read every occurrence here as a discrete copy of every choice.
2. Buzzard and Gee, [*The conjectural connections between automorphic representations and Galois representations*, pp. 18–19](https://arxiv.org/pdf/1009.0785#page=18), Conjectures 3.2.1–2, start with an $L$-algebraic **automorphic** representation. They ask for a continuous Galois section with good-place matching, de Rham and real conditions, sharpening the exceptional set and crystallinity in 3.2.2. Reversing the arrow or requiring a unique section from the listed tests adds content.
3. Kaletha, [*Global rigid inner forms and multiplicities of discrete automorphic representations*, §4.5, pp. 67–70](https://arxiv.org/pdf/1501.01667#page=67), treats a hypothetical global parameter and conjectural local parametrizations. On p. 69 the Kottwitz prediction averages a character and **sums** contributions over parameter classes containing the representation. Even an ordinary character average can vanish if there are no invariants. Constructing the pairing under the stated assumptions does not prove the spectral formula.

### One literal failure, with its scope

The word “homomorphism” in the second question on p. 5 carries no explicit regularity adjective there. Allow **abstract** group maps and the answer is negative already for two split multiplicative groups, trivial Galois quotient. Use the idèle norm as source with uniformizer eigenvalues $p^{-1}$ (invert the source for the opposite convention). The numbers $\log p$ are rationally independent by unique factorization. Extend $f(\log p)=-p$ linearly over $\mathbf Q$ to $\mathbf R$ using a basis. Then
$$
\omega(z)=\exp f(\log |z|)
$$
is an abstract homomorphism taking $p^{-1}$ to $e^p$. On this torus there is no inner alternative. The unit-volume spherical operator of a uniformizer acts by translation on a spherical vector. Evaluating at a fixed point where the proposed form is nonzero gives growth $e^p$ along translates of height $O(p)$ in the embedding $x\mapsto\mathrm{diag}(x,x^{-1})$, contradicting moderate growth. Even continuity suffices with fixed open finite level. Raise good prime translations to a common power killing the finite unit quotient. Modulo rational scalars and level they are now positive real dilations by $p^{-N}$. Comparing powers of two distinct good primes with $a\log p-b\log q\to0$ forces $ap-bq\to0$ by continuity at a nonzero value, impossible for distinct primes above 3.

This falsifies an unrestricted set-theoretic reading. The algebraic setting and the explicit later analytic qualification give strong reason to exclude it. I find no such counterexample to the natural algebraic reading. No classification hypothesis repairs this particular failure.

## 2. Separate the three local-to-global problems

For a connected reductive group in characteristic zero, use a based root datum with continuous finite-image Galois action to give the quasi-split reference $G^*$. The pinned splitting of automorphisms realizes that action. After fixing the outer identification, the remaining descent cocycle is in $G^*_{\rm ad}$, modulo coboundaries. Forgetting identifications can further quotient by outer automorphisms. A lift to $H^1(F,G^*)$ is additional structure, as $H^1(F,GL_n)=1$ already illustrates. Packet labels may require still finer rigidifying data.

* **Forms.** Kneser–Harder–Chernousov gives trivial kernel of localization in $H^1(F,H)$ for semisimple simply connected $H$ over a number field. Twisting by one class applies the same theorem to its inner twist and gives injectivity. Finite-place vanishing here is a separate local theorem. See [Chernousov, Dokl. 306 (1989), 1059–1063, English 39, 592–596](https://www.mathnet.ru/eng/dan7092) for the exceptional step and [Garibaldi, p. 5](https://arxiv.org/pdf/1006.1298#page=5) for the local and totally imaginary cases. For $E_8$ the diagram group and center are trivial and the group is simply connected. Hence real local forms suffice for uniqueness, and over a totally imaginary number field every form is split. No surjectivity statement is needed. In general $H$ cannot simply be replaced by $G^*_{\rm ad}$ in this argument. Even specifying a division quaternion algebra at one finite place and split everywhere else violates the sum of Brauer invariants, $1/2\ne0$ in $\mathbf Q/\mathbf Z$.
* **Relevance.** The unitarily normalized level-one cusp $\Delta$ on $GL_2/\mathbf Q$ has spherical principal series at 2, with zero monodromy. The Hamilton quaternion group of units is division there. Its irreducibles are essentially square integrable modulo center and transfer to essentially square-integrable representations, excluding this local map ([Badulescu, Thm. 2.2, pp. 7–8](https://arxiv.org/pdf/0704.2920#page=7)). This refutes arbitrary prescribed-form matching **at every place**. The test alone says nothing against variable-form almost-everywhere existence.
* **Parameters.** The next calculation compares homomorphisms into a fixed complex group under simultaneous conjugation. Its cocycles use a finite group acting on a torus in the **dual** group. They are not torsors under the simply connected group over the base field.

## 3. An exact finite Artin stress test over any prescribed number field

**Theorem.** For each number field $F$ there exists a continuous finite-image $\rho:G_F\to E_8(\mathbf C)$ with finite centralizer for which the following three fibres, modulo one global conjugation, coincide and have cardinality 256 among continuous finite-image maps.

1. Same conjugacy classes at almost all Frobenii.
2. Elementwise conjugacy.
3. Conjugacy of the whole restriction at each decomposition group, including infinity.

Here $G_F$ is the absolute Galois group. One may take the restriction of a rational example adapted to $F$. The frame and quartic lift come from [*Four and 256 pinned copies*, §§2–6](https://github.com/jawest/langlands-atg/blob/76e1df53660cf6bda6d69d55a4805a9176f52c5c/research/reductive-reciprocity/E8-FOUR-COPIES.md). We replace the connected torus argument by a ray class construction and a finite rigidity bound. No global automorphic parametrization is used.

### Frame

Let $e_0,\ldots,e_7$ be orthogonal of squared length two. With bit $i$ assigned to $e_i$, put
$$
 C=\langle255,170,204,240\rangle_{\mathbf F_2},\qquad
 \Lambda=\mathbf Z^8+\tfrac12 C.
$$
The binary affine-linear code on eight points is self-dual and doubly even, giving the even unimodular rank-eight lattice. Its norm-two vectors are the signed axes and the signed half sums on the fourteen weight-four codewords. They generate the lattice and form the $E_8$ system (240 roots). Use $\Lambda$ as cocharacters of $T$ in $E_8$. Write its compact part additively as $\mathbf R^8/\Lambda$. Sign flips are commuting root reflections. Set
$$
 D=\langle j=255,a=177,b=210,c=116\rangle,\qquad
 P=(\tfrac12\mathbf Z^8)/\Lambda\subset T[2].
$$
Thus $|P|=16$ and $D$ fixes $P$. For every $m\in D-\{0,j\}$,
$$
 (1-m)T[2]=P=\ker(1-m:T[2]\to T[2]).
$$
Indeed $T[2]=(\frac12\Lambda)/\Lambda$ has order 256. Applying $1-m$ to $u/4$ for $u\in C$ gives $(m\cap u)/2$. Projection of $C$ to the mask is onto and no nonzero codeword is supported there, proving the assertion by counting. The following Python check verifies both facts (weight four and absence from $C$ give the second).

~~~python
def span(B):
    s=[0]
    for b in B: s += [x^b for x in s]
    return set(s)
C=span([255,170,204,240])
D=span([255,177,210,116])
assert len(D)==len(C)==16
for m in D-{0,255}:
    assert m.bit_count()==4 and m not in C
    assert len({m&u for u in C})==16
~~~

### Arithmetic realization

Choose four distinct primes $p_k$ unramified in the normal closure of $F$, each $1$ modulo 8 and all previous primes, by Dirichlet. For $\mathbf Q$ one can instead use $17,89,257,769$ by pairwise square tests. Identify their radical flips in $M=\mathbf Q(\sqrt{p_k}:1\le k\le4)$ with the ordered rows of $D$. Every nontrivial quadratic subfield ramifies at a chosen prime, so the image over $F$ is still $D$. Quadratic reciprocity and Hensel give cyclic decomposition in $M$ at the four primes, splitting at 2 and infinity, and cyclic unramified decomposition elsewhere. This property survives restriction.

Write $B_{ki}$ for the bits of the rows. Take quartic cyclotomic quotient characters $\eta_k:G_{\mathbf Q}\to\mathbf Z/4$ of conductor $p_k$. Their reductions give the radical flips. In each root $SL_2$ use the image $n_i$ of the Weyl matrix with rows $(0,1),(-1,0)$. The root groups for different axes commute by strong orthogonality, and $n_i^2=e_i(-1)$. Thus
$$
 N(g)=\prod_i n_i^{\sum_k B_{ki}\eta_k(g)}
$$
is a homomorphism lifting the desired Weyl action $\gamma$. Its values on $G_M$ lie in $P$.

Choose a prime $r>|W(E_8)|+240$ larger also than $[F:\mathbf Q]$ and the eight quadratic class numbers below. Take it large enough that all nonidentity Weyl matrices stay nonidentity and all roots nonzero modulo $r$, possible by finiteness. Each column gives a nontrivial quadratic character, with real quadratic field $R_i\subset M$. Construct a character $\chi_i:G_{R_i}\to\mu_r$ as follows.

For each $i$ take two fresh rational primes splitting in $M$, congruent to 1 modulo $r$, avoiding the $p_k$ and $r$ (Dirichlet in a common progression). Use both places above each in the modulus of $R_i$. On each pair of residue unit groups take a nonzero order-$r$ character on one factor and its transported inverse on the other. The two independent choices span a plane over $\mathbf F_r$ of anti-invariant characters. Killing the fundamental unit costs at most one equation and $-1$ is already killed. A nonzero choice descends to the residue subgroup in the ray class group by the ray exact sequence. Its quotient is the ordinary class group of order prime to $r$, so the character extends uniquely with values in $\mu_r$ by taking the $r$-primary part. Uniqueness preserves anti-invariance. Artin reciprocity gives $\chi_i$, ramified at some place in this pair of rational primes, unramified away from the modulus.

For a lift $s$ of the nontrivial automorphism of $R_i$, $\chi_i(s^2)=1$ since conjugation by $s$ fixes $s^2$ and inverts the character of odd order. Hence $\chi_i$ extends to a crossed homomorphism $f_i$ with $f_i(s)=1$ for the inversion action of the column. Indeed the relations for conjugating $G_{R_i}$ and for $s^2$ are exactly the two required checks. Now
$$
 \rho(g)=\left(\prod_i e_i(f_i(g))\right)N(g)
$$
is a finite-image homomorphism. At an auxiliary ramified prime for $i$, inertia lies in $G_M$, kills $N$ and every other coordinate, and supplies the full $i$-th $\mu_r$. Thus $\rho(G_M)$ contains $T[r]$ since the axis lattice has index 16. Restriction to $G_{FM}$ retains this subgroup by index $<r$ in the abelian image. Write $A=\rho(G_{FM})$. It is the toral kernel of the Weyl projection on the restricted image and lies in $T[r]P$.

### Exhaustion

Chebotarev in the joint finite quotient gives (1) $\Rightarrow$ (2). Elementwise conjugate maps have identical kernel, so any competitor is a map on the same finite image. Choose $t\in T[r]$ off every root kernel and every nonidentity Weyl fixed subspace. The excluded union has size at most $(240+|W|-1)r^7<r^8$. Its centralizer is $T$ by the root decomposition and trivial Weyl stabilizer. Conjugate the competitor to agree at $t$. It carries $A$ into $T$ by commutativity. On $T[r]$ it agrees pointwise with some Weyl action depending initially on the point, since torus conjugacy is Weyl conjugacy. The equalizers with individual Weyl actions are linear subspaces. Fewer than $r$ proper subspaces cannot cover, so one action works everywhere and fixing $t$ makes it the identity. For any 2-primary $u\in A$, compare $tu$ and its image. Their Weyl conjugator fixes the $r$-part $t$ and is again trivial. This proves agreement on $A$.

Conjugation on $A$ now forces each difference to centralize $A$, hence to lie in $T$. The differences factor through $D$ as a cocycle $z$, and global conjugators between aligned maps are precisely torus conjugators, acting by coboundaries. Normalize $z(j)=0$ by divisibility of $T$ since $j$ inverts it. Commutation with $j$ gives $2z(m)=0$. The order-two relation then gives $m z(m)=z(m)$, so all values lie in $P$ by the frame computation. These are homomorphisms. Residual conjugation by $T[2]$ kills $z(a)$, and its remaining kernel $P$ acts trivially. The independent values $z(b),z(c)\in P$ give $16^2$ classes. Their centralizers are $T^D=P$, since inversion forces a fixed point into $T[2]$ and the mask $a$ then forces it into $P$.

On every cyclic subgroup of $D$ each cocycle is a coboundary by the same image calculation and $z(j)=0$. Consequently a single torus element conjugates the entire local restriction above each cyclic decomposition image. This proves (3) for every class, closing the implications. Only the **Weyl quotient** needs local cyclicity.

In particular even the trivial-source finite Galois construction of the letter can feed 256 different maps to the same good-place test. One target witness, if it exists, works for all. Conversely all the local tests together cannot select a global class. After any linear representation the resulting finite representations have equal characters and are isomorphic. The example has finite image and gives no regular Hodge–Tate or dense-image conclusion. For comparison, with Zariski-dense image in $E_8$ elementwise conjugacy does imply conjugacy. In the joint Zariski closure the adjoint characteristic polynomials agree. Either projection kernel therefore consists of unipotents in the other factor. For the projection to the second factor its kernel is normal in the dense first projection, hence trivial. The second projection then has dimension at least 248 and is full, so both kernels vanish. The graph is an automorphism in characteristic zero and $E_8$ has no outer automorphism.

## 4. How much does a field cut buy?

**Reduction for weak transfer.** Suppose one has variable-inner-form weak transfer over $\mathbf Q$ for all connected reductive groups and projection-compatible maps of finite-quotient $L$-groups algebraic on the dual groups. Use normalized Satake classes up to dual conjugacy at a fixed Frobenius, with consistent choices of embeddings and Frobenius convention. Then the same statement follows over every number field $F$. In fact one only needs the instances on the two restrictions of scalars and their induced maps.

Here are the details, since a careless choice of conjugacy can discard information. Enlarge to a common finite normal extension $K/\mathbf Q$ containing $F$ and the splitting data. Write $\Gamma=\mathrm{Gal}(K/\mathbf Q)$, $H=\mathrm{Gal}(K/F)$ and $X=\Gamma/H$. Pull the original map back over $H$ keeping the projection, writing it
$$
 (u,h)\mapsto (f(u)c(h),h).
$$
Thus $c$ is a cocycle and $f({}^hu)=c(h){}^hf(u)c(h)^{-1}$. The dual of a restriction is the product indexed by $X$ with transported action, directly from the product root datum. Choose representatives $s_x$ and put $h(g,x)=s_{gx}^{-1}g s_x$. Transport from $x$ to $gx$ uses $h(g,x)$. Apply $f$ coordinatewise and multiply in output coordinate $gx$ by $c(h(g,x))$ for the component over $g$. This is an $L$-map by the displayed equivariance and
$h(gk,x)=h(g,kx)h(k,x)$. In particular the cocycle part cannot generally be dropped.

Rational and adelic points of the restrictions are the original points over $F$ and its adèles. The quotients and eigenforms correspond, with spherical algebras at good $p$ the tensor products over $v\mid p$. Inner twists descend back because the adjoint group also restricts by products. Explicitly evaluation at the identity coset on $H$ gives nonabelian Shapiro on $H^1$ (use absolute Galois groups here). The inverse transports a cocycle by the same $h(g,x)$ rule. Indeed changing coordinates by the original cocycle's transport along each $s_x$ makes those transports identity, leaving precisely the cocycle on the stabilizer. This proves the assertion for marked inner twists without a Hasse principle.

For good $p$, Frobenius $g$ permutes $X$ with one orbit per $v\mid p$. Conjugating the product coordinates successively around a cycle sets all transition factors but the last to one. The remaining product is the coordinate of the $[F_v:\mathbf Q_p]$-th power at the chosen start, up to twisted conjugacy for $s_x^{-1}g^{[F_v:\mathbf Q_p]}s_x$. It is the local Satake class over $F_v$ by the unramified parameter identification (restrict to the stabilizer and evaluate, the Shapiro map of [Aubert–Plymen, p. 2](https://arxiv.org/pdf/2007.00946#page=2)). Equivalently normalized unramified induction uses the same torus character and modulus under equality of local points. Applying the induced map commutes with this cycle product by the homomorphism property. Hence matching at $p$ matches each labelled $v$ and a finite exceptional set stays finite.

Conjugation in the local semidirect product with cyclic quotient generated by $g$ adds nothing here. Multiply any conjugator over $g^i$ on the right by the inverse $i$-th power of the element being conjugated. But allowing the **whole global Galois group** to conjugate good data can permute cycles. At a prime split in a quadratic field the two coordinates of the restricted multiplicative group can then be swapped. Unlabelled equality alone is insufficient for this proof.

Thus for this formulation a field family containing $\mathbf Q$ with unrestricted reductive groups already carries the full problem. More generally a theorem over a field $k$ covers finite extensions of $k$ with these closure conditions. A split-only or absolutely simple-only theorem loses them. A theorem over totally imaginary fields alone gives no descent to $\mathbf Q$ by this argument. Even quadratic restriction loses the difference between a character and its twist by the quadratic character. Transferring to a restriction by a diagonal map is base change, a different operation from restricting **both** groups. A stronger packet reduction would additionally need compatibility of parameter domains, local labels, central conventions and global weights. Equality of adelic quotients alone supplies none of those identifications.

## 5. Minimal targets and the remaining burden

For **weak functoriality**, ask for an automorphic eigenform on some global inner form realizing the labelled good classes of a given automorphic source under an admissible map. Keep the dual root datum, Galois action and map category explicit. No uniqueness, prescribed ramified member or discreteness is required. For a finite Galois input take the trivial source as in §1. At this resolution the economical output is an occupied system of good classes. Even the $GL_1$ category test and the split-prime labelling test matter.

For the **stronger local-tuple experiment** of [*Reciprocity statement tests*, opening formulation](https://github.com/jawest/langlands-atg/blob/76e1df53660cf6bda6d69d55a4805a9176f52c5c/research/reductive-reciprocity/RECIPROCITY-STATEMENT-TESTS.md), start with a specified admissible bounded elliptic ordinary global parameter in a theory with localizations, compatible unitary central prescription and local packets. Write $y_v$ for the whole local map modulo one conjugation, including the finite-place Deligne factor. A minimal discrete **question** is whether
$$
 \exists\ \text{one coherently marked global inner form }\xi,\quad
 \exists\ \pi\in\prod_v' \Pi_{\xi_v}(y_v)
 \quad\text{with the prescribed center and}\quad m_{\rm disc,\xi}(\pi)>0 .
$$
Require spherical factors almost everywhere. On a fixed form local relevance is necessary. For a chosen tensor ask for its actual multiplicity, allowing zero and keeping all contributing global classes in any proposed formula. If the goal is to recover an individual global homomorphism, one needs data capable of testing simultaneous conjugacy, or a rigidity hypothesis such as the dense case in §3. No selection rule based only on the tuple can invert localization in general. Moving from arbitrary geometric Galois input to an admissible global parameter is itself extra work.

The [project README, §§1–2](https://github.com/jawest/langlands-atg/blob/76e1df53660cf6bda6d69d55a4805a9176f52c5c/research/reductive-reciprocity/README.md#L42-L58) illustrates useful cuts of a different kind. Its conditional split $GSp_4$ route fixes a genuine alternating pairing with multiplier and targets the globally generic member under linear reciprocity and transfer inputs. Determinant is too weak even abstractly. The augmentation space of the two-transitive $A_5$ action on five letters is irreducible by the two orbits on ordered pairs, has determinant one and carries the symmetric dot product. Schur's lemma excludes an invariant alternating form. Changing the field does not turn the determinant test into a sign test for this representation. Full monodromy comparison is a further demand.

No implication from the project's [conditional XXII input](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L121750-L121810), its compact unitary test or its exceptional spectral counts is used above. The uniform obstruction is to **reconstruction**. A counterexample to weak algebraic transfer would have to rule out every permitted witness, a substantially different conclusion.
