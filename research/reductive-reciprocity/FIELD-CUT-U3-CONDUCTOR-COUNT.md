# Counting three-line packets with one freely ramified inert prime

**Result in brief.** Over $\mathbf Q(\sqrt3)$, adjoining $i$, an inert place of residue size $q$ prime to 6 gives $a=(q+1)q^{n-1}/12$ choices per line at conductor at most $n\ge1$, once infinity is fixed and ramification elsewhere is forbidden. For a particular fixed pair of compact weights the **exact** number of occurring tensors in the regular three-line family is
$$
                         6a^3-3a^2+a .
$$
Four of six at the prime over 11 in depth one become a proportion tending to one, not to the two-of-six proportion of the common-character test. The varying objects here are characters with bounded conductor. We are not counting fixed vectors or modifying the level of one rejected tensor.

The calculation uses the generic pure-inner multiplicity theorem and no general linear reciprocity hypothesis. Section 2 gives the class-number correction over a general totally real base. Section 3 provides a closed formula without enumerating the local characters. For scalar inert data and fixed-vector dimensions compare [the middle-line calculation](FIELD-CUT-MIDDLE-REFEREE.md).

## 1. The occurrence rule used in the count

Let $F$ be totally real, $E/F$ CM quadratic unramified everywhere finite and $G=U(I_3)$, compact at every real place. Use three unitary Hecke characters of $E$ trivial on the base idèles, distinct at each real place with integral exponents in $z/\bar z$. Equivalently work with characters of $D=U(1)$ pulled back along $x/x^c$. The degree $f=[F:\mathbf Q]$ is even by evaluating the quadratic class character at $-1$. Fix an orientation of each complex pair. Prescribe regular decreasing triples of exponents at infinity, thus compact highest weights after subtracting $(1,0,-1)$.

Here is the spectral input, to make the count independently checkable. Use [Kaletha–Mínguez–Shin–White, Theorem 5.0.5 and the paragraph immediately preceding it](https://www.math.uni-bonn.de/people/kaletha/unitary.pdf#page=206) **only** for a generic parameter and pure inner twist. These are the two qualifications under which the authors discharge the hypotheses there. Use [their local packet result, §1.6](https://www.math.uni-bonn.de/people/kaletha/unitary.pdf#page=81), [Mok, §2.5](https://arxiv.org/pdf/1206.0882#page=32) for quasi-split places and the trivial generic global sign, and [Atobe, Theorem A.4](https://arxiv.org/pdf/1610.07794#page=45) for the real labels. This is a deduction on those inputs, not a verification of the trace formula. There is no appeal to a nongeneric inner-form theorem.

Indeed the three lines are conjugate orthogonal, globally distinct, and give the discrete generic parameter with trivial Arthur factor. The quasi-split reference with Hermitian matrix $\mathrm{diag}(1,1,-1)$ has the prescribed form as a pure inner twist via a geometric isometry. At finite inert places the determinant ratio $-1$ is a norm since the quadratic extension is unramified. At split places the twist is trivial. At infinity use the same reference and the positive definite marking everywhere. The compact signs by decreasing position alternate, up to a common sign fixed by convention. Their product across the even number of real places is negative on a global line precisely when it occupies the middle position an odd number of times.

Label the lines by the first real ordering. Let $b_v$ denote the label of the middle line at the real place $v$. Put
$$
 W=\{x\in\mathbf F_2^3:\textstyle\sum_jx_j=0\},\qquad
 d=\sum_{v\mid\infty}e_{b_v}\in W .
$$
At each inert $v$ let $V_v\subset W$ consist of vectors constant on each block of the partition by equality of the three local characters. In fact equality on units suffices, since a uniformizer from $F_v$ is killed. Each distinct local line has orthogonal sign. The centralizer is a product of orthogonal multiplicity groups. A global singleton flip gives one reflection in its multiplicity group. Pulling a component character back therefore gives equal bits within each block. Triviality on the fixed center imposes precisely the even-sum condition; every such label occurs once on this quasi-split group. The spaces are zero for a scalar triple, the line supported on the repeated pair for $2+1$, and $W$ for three different characters. Split places give a unique member and no bit. Almost all $V_v$ are zero.

The product rule is now $\sum x_v=d$ with $x_v\in V_v$. Each solution gives one cuspidal tensor of multiplicity one. Distinct triples do not duplicate a tensor by uniqueness of GL isobaric support at good places. In particular the number for a fixed triple is zero if $d\notin\sum V_v$ and otherwise
$$
             2^{\sum\dim V_v-\dim(\sum V_v)} .
$$
At a single varying inert place there is at most one solution. If $d$ has two nonzero entries, the remaining line must have character different from **both** of the corresponding lines. The two lines with nonzero bits may coincide with each other.

## 2. Which global characters are counted?

For $D$ let $h_D$ denote the order of its adelic class group modulo infinity and the maximal finite compact subgroups. In this unramified situation,
$$
 h_D=|\mathrm{Cl}(E)/\mathrm{im}(\mathrm{Cl}(F))|
     =\frac{h_E}{h_F}\,|\ker(\mathrm{Cl}(F)\to\mathrm{Cl}(E))|.
$$
Indeed the signed split valuations are obtained from fractional ideals by $\mathfrak a\mapsto\mathfrak a/\bar{\mathfrak a}$. This map is onto the free group of norm-one fractional ideals, and its kernel consists of invariant ideals, exactly the extended ideals since no finite prime ramifies. Principal ideals map to principal ideals with a norm-one generator and every such generator occurs by Hilbert 90. This proves the formula with **ordinary** class groups. Dropping the kernel factor without checking capitulation would change the count.

Fix one inert place $v$ of residue size $q$ and residue characteristic prime to $w=|\mu(E)|$. Bound each line's conductor there by $n\ge1$ and require triviality on all other finite units. Write $X$ for the character group of the quotient of $D(F_v)$ by its depth-$n$ principal subgroup. Its order is $(q+1)q^{n-1}$ by the residue norm and successive trace maps. The roots of unity inject already on reduction. For an infinity exponent vector $A$, the local character must restrict to the inverse of its infinity character on $\mu(E)$. Every such restriction admits
$$
                       a=|X|/w
$$
extensions by duality of finite abelian groups. For each choice there are exactly $h_D$ global characters: the prescribed product on the real circles and finite compact units kills the intersection with rational points, exactly $\mu(E)$ by Kronecker. Extend trivially over rational points, then across the finite class group by divisibility of the circle. The ambiguity is its dual. At the inert place the norm-one filtration matches the pullback conductor because a unit fixed modulo $\mathfrak p^n$ by conjugation reduces to a base unit modulo that power, by unramified descent.

## 3. Exact count and a uniform lower bound

Fix any matching of all columns to the first one, one permutation at each other real place. Let $r_j$ be the required restriction to $\mu(E)$ for line $j$. If $d=0$, the matching contributes $h_D^3a^3$. Otherwise let $k$ be the unique index with $d_k=0$ and call the two remaining indices $i,j$. The contribution is
$$
 \boxed{\displaystyle h_D^3 a\,
       (a-[r_i=r_k])\,(a-[r_j=r_k]) .}
$$
Choose the local character of $k$ first. Each of the other two choices excludes exactly this one character if its prescribed restriction agrees, and excludes nothing otherwise. Section 1 then forces the finite label, and §2 gives the three independent global extensions. Regularity at the first place removes all permutation overcounting.

Sum over $6^{f-1}$ matchings. As a fraction of the $6^{f-1}h_D^3a^3$ possible global triples at least $(1-1/a)^2$ occur, **uniformly in the weights**. If $a>1$ every matching has at least one realization. Neither conclusion says a fixed triple must occur. Equality of *two* local characters can obstruct a fixed matching even at arbitrarily large conductor bounds.

## 4. Explicit check at 11

For $F=\mathbf Q(\sqrt3)$ and $E=\mathbf Q(\zeta_{12})$ one has $w=12$, $h_D=1$ by the Minkowski bound $18/\pi^2<2$ for $E$. Orient by the first and fifth powers of $\zeta_{12}$. For prescribed columns $A,B$ and a matching $p$ in one-based notation, identify $r_j$ with $-A_j-5B_{p(j)}$ modulo 12. At one prime above 11, split in $F/\mathbf Q$ and inert in $E/F$, $a=11^{n-1}$.

Take $A=(2,1,0)$ and $B=(19,14,0)$. The table divides out the class factor, which is one here.

| Matching | Required exponents modulo 12 | Number of occurring tensors |
|---|---|---:|
| 123 | 11,1,0 | $a^3$ |
| 132 | 11,11,2 | $a^2(a-1)$ |
| 213 | 0,0,0 | $a(a-1)^2$ |
| 231 | 0,11,1 | $a^3$ |
| 312 | 10,0,2 | $a^3$ |
| 321 | 10,1,1 | $a^3$ |

Thus $6a^3-3a^2+a$ occur, namely 4 of 6 at depth one and 7,634 of 7,986 at depth two. At depth one the only scalar assignment is 213 and it fails. This is why the scalar restriction previously gave zero.

For a particularly small repair take $B=(6,1,0)$ and $p=213$. The required residues are $(5,5,0)$. The real obstruction is $(1,1,0)$ and at depth one precisely the two corresponding characters coincide. Of the two members in the resulting local packet the nonzero label occurs and the zero label does not. Their complete standard base-change data agree. Changing the local **member** in this packet repairs the mismatch; changing the level of a fixed member cannot.

The count uses conductor bounds on the inducing characters. Determining principal fixed-vector dimensions for nonspherical packet members is an additional local problem.
