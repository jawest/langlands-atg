# Three primes can hide a pair of arbitrary matrices

**Research draft, for independent review.** Here is the distinction in its strongest form: one can hold fixed the isomorphism class on **every decomposition group**, not just every Frobenius-semisimplified Weil–Deligne class. The global isomorphism problem still contains simultaneous similarity of arbitrary matrix pairs. The elementary construction over $\mathbf Q$ below needs only Kummer theory. The width-one, determinant-one version over $\mathbf Q(i)$ uses the [CM localization argument](PGL-CM-SINGULAR-LOCALIZATION.md). Only the automorphic interpretation assumes the classical reading of the pinned GL package. No priority or Lean claim.

## 1. The local and global changes of basis

Let $\alpha,\beta$ be distinct characters over a finite extension $E/\mathbf Q_\ell$ and write $W=\alpha\beta^{-1}$. Consider **oriented two-layer** objects
$$
 0\longrightarrow\alpha\otimes E^r\longrightarrow V\longrightarrow
 \beta\otimes E^r\longrightarrow 0.
$$
With endpoints marked the classes are matrices in $H^1(F,W)\otimes_E M_r(E)$. Choose independent scalar classes $e_1,e_2,e_3$ and take the class $\sum e_i\otimes M_i$.

The left layer is intrinsic: every copy of $\alpha$ maps to zero in the quotient and these copies span the entire layer. Thus an isomorphism induces two changes of basis and acts by $M_i\mapsto P M_i Q^{-1}$, with **the same** $P,Q$ at all three coordinates. Conversely these operations yield isomorphisms by the extension classification. More generally the maps to another such object are exactly the pairs satisfying $P M_i=M_i' Q$ for each $i$: equality of the pushed and pulled extension classes gives a map, and its ambiguity is zero since $\mathrm{Hom}(\beta,\alpha)=0$. This works for rectangular maps too.

Suppose that at each place the restrictions of the three scalar classes span at most a line. After choosing a generator, the local extension is then described by just
$$
 a_v M_1+b_v M_2+c_v M_3 .
$$
Equal ranks suffice for local isomorphism by independent row and column operations, now allowed to depend on $v$. We will have only finitely many nonzero triples. No claim that a local conjugator is the restriction of a single global conjugator is made.

## 2. One construction for all matrix pairs

For each $h\ge1$ set $r=4h$. For arbitrary $X,Y\in M_h(E)$ take
$$
 M_1=I_r,\qquad M_2=\mathrm{diag}(1,2,3,4)\otimes I_h,\qquad
 M_3=t\begin{pmatrix}
 I&I&X&0\\
 0&I&I&Y\\
 0&0&I&I\\
 0&0&0&I
 \end{pmatrix}.
$$
Choose $t\ne0$ once, avoiding the finitely many values $-(a_v+j b_v)/c_v$ for $c_v\ne0$ and $1\le j\le4$. This choice is independent of $X,Y$ and even of $h$. If $c_v\ne0$, the combined matrix is block upper triangular with invertible diagonal. If $c_v=0$ it is fixed. Thus all local objects are fixed up to isomorphism for fixed $h$.

Globally $M_1$ forces $P=Q$, and $M_2$ forces block diagonality. The three identity blocks immediately above the diagonal force all four diagonal blocks to be the same $T$. The two remaining equations are precisely
$$
 TX=X'T,\qquad TY=Y'T.
$$
This gives the simultaneous-similarity test, including singular and noncommuting inputs. The construction before adding any padding is even fully faithful and exact on finite-dimensional modules over the free associative algebra on two generators: fix cocycle representatives for the three classes, use the corresponding block actions, and take copies of $T$ on each layer. Exactness follows on underlying vector spaces. The coefficient field has characteristic zero even when $\ell=2$ or $3$.

For a fixed $h$ this embeds the classification of size-$h$ pairs into a **single local-isomorphism fibre**. It is the family as $h$ varies that encodes pairs of unbounded size. This is not a claim that one fixed dimension encodes every finite dimension.

## 3. A rational example with no Selmer vanishing input

Take $F=\mathbf Q$, $\alpha=\varepsilon$ cyclotomic, $\beta=1$, and let the $e_i$ be Kummer classes of three distinct rational primes different from $\ell$. At each of the three primes valuation detects the corresponding coordinate alone, giving independence. At other finite primes away from $\ell$ all three classes vanish after tensoring with $E$. At $\ell$ they are unit classes, spanning at most the single crystalline line by [local Kummer theory and Bloch–Kato, Bellaïche §2](https://people.brandeis.edu/~jbellaic/BKHawaii4.pdf#page=27). At infinity positive-degree cohomology vanishes. Thus §§1–2 apply, and these objects are geometric for **every** $\ell$.

To impose determinant one, add the fixed single character $\varepsilon^{-r}$ in dimension $2r+1$. It is disjoint from both composition factors, so an isomorphism after padding is already an isomorphism before padding. Over algebraically closed coefficients a conjugator can be rescaled to determinant one. This gives an elementary comparison case, not the width-one normalization below.

## 4. Width one on split PGL

Now let $F=\mathbf Q(i)$, $\ell$ odd, and take the [Gaussian characters](PGL-SHARPNESS-OF-WIDTH-ONE.md#3-equality-a-gaussian-example-with-every-switch-accounted-for)
$A=\chi\nu^{1/2}$ and $B=A^{-1}$ with geometric realizations $\alpha,\beta$. Then $\alpha\beta=1$ and $W=\varepsilon\eta$ with $\eta$ attached to $\chi^2$. No padding is needed. Choose three distinct inert primes away from $\ell$ and the three inverse images of the coordinate basis under [singular localization](PGL-CM-SINGULAR-LOCALIZATION.md#3-why-localization-is-bijective). The vanishing input there is [Newton–Thorne, Theorem 5.7](https://arxiv.org/pdf/1912.11265#page=42).

Here is why the **actual restrictions** satisfy §1.

* At every finite $v\nmid\ell$, the finite local condition has dimension $h^0(F_v,W)=0$: the Weil character has nonunit complex modulus on Frobenius. Thus restrictions vanish away from the three chosen primes and those over $\ell$. At each chosen prime the singular coordinate is the entire local class.
* At $v\mid\ell$ each restriction lies in $H_f^1$. Again $h^0(F_v,W)=0$, since a trivial Galois character would have trivial Weil character. The sum of finite local dimensions over these $v$ is one: the two labelled weights are $-2,0$, and the local dimension is $h^0+\dim t_v$. Hence each local span has dimension at most one, whether $\ell$ splits or is inert. Choosing $t$ as in §2 handles that line without computing its periods.
* The archimedean field is complex.

Consequently in dimension **$8h$** there are determinant-one geometric parameters with identical local Galois restrictions everywhere whose global isomorphism problem contains simultaneous similarity of size-$h$ pairs. Their common semisimplification is $\alpha^{\oplus r}\oplus\beta^{\oplus r}$. By the [pinned nonsemisimple attachment](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/NonSemisimple/Statement.lean#L38-L45) they select the **same individual** split PGL automorphic class. At each of the three chosen primes its monodromy has rank $r$, elsewhere zero. This is a statement about automorphic subquotients, not cuspidal multiplicity.

## 5. The entire rank menu, and the smaller fibres

For arbitrary $r\ge1$ use $r$ copies each of $A,B$. Fix their almost-everywhere spherical data. The automorphic classes are indexed by **all finitely supported functions**
$$
 \{p:p\equiv3\bmod4\}\longrightarrow\{0,1,\ldots,r\},\qquad p\longmapsto k_p .
$$
Indeed at an inert prime the only possible segments are the two singletons and their join. Choosing $k_p$ joined segments forces $r-k_p$ of each singleton. All choices occur: group $k_p$ pairs in the principal series, take the Steinberg subquotient on each, and induce with the remaining singletons. Exact induction and commutativity **of classes** allow ordering the blocks by descending real exponent. The Langlands quotient has the corresponding sum of WD blocks, hence rank $k_p$. This accounts for every possible multisegment, not their composition multiplicities. See [Zelevinsky, §§4, 6, 9](https://www.numdam.org/article/ASENS_1980_4_13_2_165_0.pdf) and [Badulescu–Renard, Proposition 2.4 and §3](https://arxiv.org/pdf/0905.4143).

At other finite places there are no links. At infinity one list of exponents is still constant, so pairing is unique. Only rank zero is spherical at the inert places. The [width-one support argument](PGL-SHARPNESS-OF-WIDTH-ONE.md) and [Langlands, Lemma 1 and Proposition 2](https://publications.ias.edu/sites/default/files/on-the-notion-of-an-automorphic-representation_rpl.pdf) now give exactly the asserted global menu. There are $(r+1)^m$ choices supported in $m$ fixed inert primes.

Every menu choice is realized by an oriented geometric extension. Tensor the scalar localization isomorphism with $M_r(E)$ and choose each singular matrix of the required rank, allowing a switch above $\ell$. The monodromy on the extension factors from the quotient layer to the sublayer. Each matrix entry is computed by pulling back along the corresponding inclusion and pushing out along the corresponding projection. By exactness and functoriality of WD, including for de Rham extensions at $\ell$, this gives the same nonzero scalar multiple of every singular entry at that place: the scalar map is linear by Baer addition and is nonzero by the rank-one test. Thus its rank is exactly the prescribed one. The exceptional local-isomorphism assertion of §4 used three primes **away** from $\ell$; here only the WD ranks are prescribed.

On this two-layer locus with $m$ nonzero switches all of full rank, the matrices are invertible. For one switch there is one global class, for two there is similarity of one invertible matrix, for three there is simultaneous similarity of two invertible matrices: normalize the first to $I$, then take the residual common conjugation. Section 2 shows why the last problem already includes arbitrary matrix pairs even under the additional local-isomorphism requirement. No classification of extensions of greater Loewy length is assumed.

**Finite sanity check.** For 120 ordered tests with $h=2$, $t=1$ modulo 101, row reduction of the two intertwining equations before and after encoding gave identical Hom dimensions (60 zero, 54 one, 5 two, 1 four). The three encoded operators were invertible. For reproduction, start at $s=1$, update $s=48271s\bmod 2147483647$ before each draw, and take $(s\bmod 5)-2$ as the entry in row order. Number tests from 0. Test 0 compares the zero pair with itself without drawing. For all other tests draw the first pair, then compare to itself on even tests or to a newly drawn pair on odd tests. This checks the block arrangement only, not the arithmetic argument.
