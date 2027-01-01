# Why a local Weyl plane cannot accept three twists in split $E_8$

## 1. Result

**On a detecting Weyl plane the four torus classes partition under simultaneous ambient conjugacy as**
$$
                  1+1+1+1,\qquad 2+2,\qquad 4 .
$$
All three partitions occur. In the middle case the two pairs are cosets of the same line. This holds for arbitrary local lifts of every detecting plane in the 256-class sign action, even with disconnected kernel centralizer. In particular it holds without any regularity, conductor, tame ramification or infinity-type assumption.

Consequently the complete fibre through any twist on the fields of [Principal no gaps, §§1–2](https://github.com/jawest/langlands-atg/blob/5a288de978c398198befeda90161d4f1b871dc95/research/reductive-reciprocity/E8-PRINCIPAL-NO-GAPS.md) has power-of-two size, for arbitrary changes of the toral data preserving full connected Cartan and the specified Weyl projection. This applies more generally whenever every decomposition image has rank at most two. **192 is impossible in this setting.** This is a rigidity result for these local tests. The formalism of pointed sets alone supplies no such conclusion.

The proof has two parts. An extra rank-one symmetry pairs off every class. In its absence we prove that any ambient identification can be achieved inside the product of the eight rank-one groups. Coupled signs in this product genuinely matter at two. The second assertion is the essential one. It requires controlling changes of frame in $A_3$ and $D_4$, and factors permuted freely by the local quotient. We also give a higher-rank version of that assertion and specify its limit.

## 2. Statement in coordinates

Use compact $U$ of type $E_8$, with $T=V/\Lambda$, orthogonal roots $e_i$ of squared length two indexed by the eight binary triples, and
$$
 \Lambda=\mathbf Z^8+\tfrac12 C,\qquad C=\mathrm{RM}(1,3).
$$
Here $C$ consists of the affine binary functions. Its weight-four supports are the fourteen affine planes. The roots are the signed axes and all signed half-sums on those supports, by the norm formula. Put $P=\mathbf F_2^8/C$ in $T$ by taking halves. A singleton gives $p_i=e_i/2$, with syndrome $(1,i)$ encoded as $1+2i$. The kernel of this syndrome map is $C$ by self-duality.

The commuting root homomorphisms give $\mathrm{SU}(2)^8/C$ in $U$ by the torus lattice. In particular every lift of the sign action is in this subgroup, since it contains $T$ and Weyl representatives of all the signs. Projection to each adjoint $\mathrm{SO}(3)$ is well defined. Every element of $P$ is central in this product image.

Take the group $G=\mathbf F_2^4$ with sign columns
$$
                 c_i=1,2,4,8,7,13,14,11
$$
in index order, using binary dot products. Write $m(g)$ for the flipped set, and $15$ for inversion. Let $q:\Pi\to N_U(T)$ have sign image $H\le G$, with projection $\gamma$ and kernel of **the projection** $K$. Put $S=q(K)\subset T$ and $Z=Z_U(S)$. Compare the maps
$$
                      q_f=(f\circ\gamma)q,\qquad f:H\to P
$$
for homomorphisms $f$. All agree on $K$. Thus an ambient conjugator lies in $Z$, with no presumption that it belongs to $Z^\circ$. The proof also works for the split algebraic group over any algebraically closed field of characteristic zero, with the same root and torsion coordinates, using $\mathrm{SL}_2,\mathrm{PGL}_2$ and algebraic centralizers.

For a plane $H=\langle a,b\rangle$ avoiding inversion, put $A=m(a), B=m(b)$. All three nonzero masks are nonplane four-sets. Each of their four syndrome columns is a basis. Denote by $R_A(x)$ the unique representative of syndrome $x$ supported on $A$. The torus class is
$$
 d(f)=\left(R_A(f(a))+R_B(f(b))\right)|_{A\cap B}
        \ \in\ \mathbf F_2^2. \tag{1}
$$
Indeed $(1-a)t$ has coordinates $2t_i$ on $A$ and zero elsewhere. To realize $f(a)$ the parities of $4t_i$ there are uniquely prescribed since no glue word is supported inside $A$. The corresponding prescriptions for $b$ agree exactly when (1) vanishes. Every overlap vector occurs. A plane containing inversion imposes nothing on these twists. After prescribing the quarters on the mask of one noncentral generator, its complementary mask is a syndrome basis and can complete the inversion value. Cyclic images likewise impose nothing.

Write $\chi_i=c_i|_H$ for the sign labels. A direct useful consequence of (1) is
$$
                d(\eta p_i)=0\quad\Longleftrightarrow\quad
                   \eta\in\langle\chi_i\rangle \qquad(\eta\in H^*). \tag{2}
$$
Section 8 checks this, including the inactive pair with $\chi_i=0$, for all 28 planes. Geometrically a quarter-turn gives the change $\chi_i p_i$.

## 3. The translation test

Call an axis singular if its root kills $S$. Its adjoint projection of $q$ then factors through $H$. A nontrivial elementary abelian group in $\mathrm{SO}(3)$ has rank at most two, with the rank-two case given by perpendicular half-turns. This follows by diagonalizing the commuting orthogonal involutions. The same description holds algebraically. For a singular active axis the image has rank at least one. For an inactive one it is toral.

Say that the axis gives an **extra translation** if it is singular and either

* $\chi_i\ne0$ and the adjoint image has rank two, or
* $\chi_i=0$ and the adjoint image has rank one.

Then there is an axis conjugator giving the difference $\eta p_i$ with $\eta\notin\langle\chi_i\rangle$. For rank two the lifts of the perpendicular half-turns anticommute in $\mathrm{SU}(2)$, so conjugation realizes both independent sign characters of that quotient. For rank one a perpendicular half-turn negates a lift of the nonidentity involution. Central choices of lifts have no effect. This conjugator commutes with **every** $P$-twist, so it acts by the same addition from every starting class. By (2) a detecting plane now has a nonzero translation within each equivalence class. Its partition is $2+2$ or $4$.

Here is the converse needed when this argument gives nothing.

**Frame lemma.** Suppose $H$ is a detecting plane, a rank-three subgroup or $G$. If there is no extra translation, ambient conjugacy of $q_f,q_{f'}$ can always be achieved inside the product of the eight rank-one groups. In particular every fibre is a coset of a subgroup of torus classes.

The proof occupies §§4–6. Its higher-rank conclusion needs no four-class hypothesis.

## 4. The roots of the kernel centralizer

On a singular axis, in the absence of extra translations, the adjoint map is trivial for label zero and otherwise cyclic with character $\chi_i$. For a lift of $h$ its square in that axis is therefore $(-1)^{\chi_i(h)}$ in the rank-one group. On **any** flipped axis the square is $-1$, since every element of the nonidentity torus-normalizer coset in $\mathrm{SU}(2)$ has this square.

Consider a half-root of $Z$ with support $L$. The root set of $Z$ is stable under $H$. If an element flips three entries of $L$, adding the root to its translate gives the omitted axis up to sign, hence that axis is singular. The square of a lift then has three minus signs and one plus sign on $L$. The half-root evaluates to $-1$ on this square in $S$, a contradiction. This test is independent of the chosen lift through the central code. Flipping a single entry similarly forces that axis to be singular by subtraction.

The following small incidence facts are verified in §8. The labels occur either once each or in four pairs. In the paired case the four pair differences as binary triples are distinct. Removing every support admitting a triple flip leaves only the following possibilities.

1. For a detecting plane or rank three containing inversion there are two complementary transversals, one entry per label.
2. For a detecting plane only, there are also supports consisting of both inactive indices and two singly occurring distinct nonzero labels.
3. For rank three avoiding inversion or rank four no supports remain.

Here is the resulting decomposition, with details to account for possible singular subgroups of the torus.

**Transversal.** For $s\in S$ write its torus coordinates as $t_i$ modulo integers in a product lift. Subtracting half-root evaluations before and after a flip gives the sum of the signed $2t_i$ over the flipped entries equal to zero modulo one, since the half-root evaluates additively as $\sum\pm t_i$. The three pairs among three pairwise independent nonzero labels can be flipped separately on the transversal (for a plane these are the three active entries, and in rank three the even flip patterns all occur). The three pair equations on a triangle show that the signed $2t_i$ are equal and killed by two. The fourth has the same value by doubling the original equation. Thus all four root restrictions on $S$ coincide in a character of order at most two.

If trivial, the full block of four axes and sixteen half-roots occurs, giving $D_4$. Otherwise exactly the signs of one parity occur, giving four orthogonal root lines and no axes. The flips act transitively on those lines, since modulo overall negation the three pair flips give all nonidentity even changes. This gives an orbit of four $A_1$ factors.

**Repeated inactive pair.** Both active entries are singular by single flips. If either inactive entry is singular so is the other, by the half-root equation doubled. This would give a contradiction by evaluating on a lift squared for a single flip, since inactive singular entries have square $+1$. Thus both are nonsingular. The relative sign between the two inactive entries is fixed up to overall negation, since the active signs can be changed independently and changing just one inactive sign would give a singular axis. The active signs vary freely. We obtain two axes and eight half-roots, of type $A_3$ (the two axes and a half-root with negative active signs give a simple chain).

These blocks are orthogonal components. In fact the two kinds of supports cannot coexist. A transversal meets a support of the second kind in one inactive and one active entry by plane incidence, contradicting either uniform singularity or uniform nonsingularity. Distinct supports of the second kind share exactly the inactive pair. Their relative signs there must be opposite. Otherwise choose the same inactive signs and subtract the roots. The difference is a centralizing half-root on four active indices, excluded by the support list. All remaining singular axes give separate $A_1$ factors. This proves the decomposition of the roots of $Z^\circ$, without a connectedness assumption on $Z$.

## 5. Recovering a frame from the adjoint action

Rotate the singular axes separately inside their rank-one groups so that every singular adjoint map is diagonal in the original Cartan. The same rotation works on all twists, which are central in the product. Denote the resulting maps by $r_f$. This operation lies in $Z^\circ$. Their new Weyl action flips just the nonsingular active axes with the original labels. On each $D_4$, $A_3$ or singleton singular component the action is toral, since only singular or inactive coordinates enter its roots. On the other four-line blocks the factor action is transitive.

Suppose $k r_f k^{-1}=r_{f'}$. Since $k\in Z$, it permutes the simple factors of $Z^\circ$ compatibly with the $H$-permutations. After left multiplication by elements centralizing the target in $Z^\circ$, we may assume $k$ normalizes $T$. Here are the details.

* On every fixed simple factor the two Cartans (target and transported source) are fixed pointwise by the target action. These are maximal tori of the identity component of the fixed group, so are conjugate there. Only this identity component is needed.
* On an orbit of four permuted rank-one factors choose a Cartan adjustment at one factor and transport it to the others. For a plane the stabilizer in $H$ is trivial. For rank three containing inversion it is generated by inversion, acting by a half-turn on the adjoint three-space. Both Cartan lines are negated by this half-turn, since the source has the same stabilizer. Its connected centralizer is transitive on the lines perpendicular to its axis (over an algebraically closed field use nonisotropic lines in the negative plane). Thus the adjustment can be chosen in the connected stabilizer-fixed group. Transport is well defined there, as $S$ acts trivially on these factors.
* The connected center is characteristic. Adjustments in adjoint factors made in connected fixed groups lift to actual centralizing elements by using their invariant Lie algebras, since the covering of the derived group has finite central kernel. Thus the Cartan adjustments recover the full maximal torus.

Write $w$ for the Weyl action of this adjusted conjugator. It takes singular singleton factors to singular singleton factors, since those are exactly the one-line components fixed as factors. On the larger fixed blocks it could still change the frame.

Color each root line on such a block by the character of $H$ acting on its root space. Indeed the action is toral, trivial on $K$, and of exponent two there. Thus the colors are in $H^*$, agree on opposite roots and add under root addition. The colors on the original singular axes are exactly $\chi_i$. A reflection in a line of color zero has a representative centralizing the entire target map in its root group. We use these reflections to return the transported singular axes to the target axes.

**The $D_4$ calculation.** There are three orthogonal frames of four root lines in this block. One is the axes. The other two consist respectively of the even and odd sign half-lines, since no half-root is perpendicular to an axis in the block. If $b$ is the color of the all-positive half-root, the colors of the half-lines are
$$
                        b+\sum_{i\ {\rm negative}}\chi_i .
$$
The labels sum to zero so overall negation has no effect. In the plane case the four labels are $0,x,y,x+y$. The half-lines include a zero color since the labels span. Its reflection exchanges the axial frame with one of the other two. Reflection in the zero axis fixes the axial frame and interchanges the other two. Thus every frame can be returned. In rank three with inversion the four labels are $x,y,z,x+y+z$ with independent $x,y,z$. The eight half-line colors are all distinct. One of their frames has only colors evaluating to zero on inversion and the other only colors evaluating to one. The transported axial frame must have the latter evaluation everywhere. Reflection in the zero-colored half-line sends the axes to this latter frame, since it preserves colors and sends axes to halves. This suffices.

**The $A_3$ calculation.** Let $x,y$ be the two distinct active labels. Fix the inactive signs up to overall negation by choosing one orientation. The four half-lines then have colors $b,b+x,b+y,b+x+y$ by changing the two active signs. Opposite corners are perpendicular, so there are three orthogonal pairs including the axes. The transported pair must have two independent colors. Exactly one half-line pair does, the other containing zero. Reflection in the zero line interchanges the allowable half-line pair with the axial pair.

Consequently we can assume $w$ permutes all singular axes with their labels. The argument works even when components are exchanged, because the requisite tests on transported colors are intrinsic to the source block type. It also explains why merely replacing $Z$ by its torus or ignoring a triality permutation would be insufficient.

## 6. Rigidity of the remaining permutation

The Weyl action of the adjusted conjugator commutes with the common residual action of $H$. After removing the singular axes its eigenspaces are the spans of nonsingular axes with each specified label, including label zero. Each has dimension at most two. The only roots in such a coordinate span are the axes, so $w$ is now a signed permutation of the entire original frame preserving the labels.

Such a permutation preserves $C$, hence is affine on $\mathbf F_2^3$ (pull back the three coordinate functions). With singleton labels it is the identity on indices. With paired labels it is an involution swapping some of four disjoint pairs. If its linear part is $L$, then $(L-1)^2=0$ so $\mathrm{rank}(L-1)\le1$. Its displacement therefore takes at most two values. If it has fixed points and is nonidentity, it moves four points with one constant nonzero displacement. If fixed-point free it moves eight points with at most two displacements. Both contradict distinct pair differences. Thus only signs remain.

A normalizer element with these signs lies in the original product of rank-one groups. Undoing the diagonal rotations keeps it there. In each nonsingular coordinate its adjoint projection centralizes the local adjoint image since all twists project identically. More strongly the conjugator fixes the actual torus image of $K$ in $U$. A sign on a nonsingular coordinate need not by itself be excluded by this last condition, because several sign changes could give a glue word. We must check this possibility.

The key point is that the entire product centralizes $P$. If a product element implements difference $f'-f$, it implements that same difference at **every** starting twist. Such differences form a subgroup by composition and inversion, containing the torus coboundaries. This proves the frame lemma and, together with §3, the partition theorem.

There is an exact linear test in the frame lemma. For each axis form $B_i$ of characters $\Pi\to\mathbf F_2$ obtained as commutator signs with lifts of elements centralizing the projected adjoint image. This sign is independent of the chosen central lifts, and multiplicative in either variable because all these commutators are central. Equivalently $B_i$ is zero for trivial image, is the character line for an image of order two, is the full character group pulled back for a Klein four image, and otherwise in the active case is just $\langle\chi_i\gamma\rangle$ (zero for a larger toral image on an inactive axis). Indeed if a toral element has adjoint order greater than two its centralizer is the diagonal torus, and imposing a flip cuts it to the two-torsion in the adjoint torus. If there is no such toral element, a flip and the toral part generate at most a Klein group.

Accept precisely the changes satisfying
$$
 (f'-f)\gamma=\sum_i p_i\beta_i,\qquad \beta_i\in B_i. \tag{3}
$$
Necessity follows by projecting the product conjugator and sufficiency by multiplying the chosen axis conjugators. Formula (3) is an equality on $\Pi$, so the signs need only cancel **together** on $K$. With extra translations (3) remains sufficient. If they yield only one line on a plane, one more test decides between two and four. For instance in the faithful adjoint impose the linear intertwining equations for a twist outside that line and the polynomial equations preserving the bracket and invertibility. The linear conditions reduce to a finite basis in the endomorphism space. All Lie automorphisms of $E_8$ are inner and polar decomposition recovers a compact conjugator for compact maps. We need no linearization assumption on that last test.

At an odd rational prime a surjective Weil plane exhausts the two independent quadratic characters by local reciprocity. Thus all commutator signs factor through the plane. In the absence of extra translations, none except the original label can occur on an active axis, since an independent one would force a Klein image factoring through the plane. Similarly a nonzero inactive sign would give a singular inactive half-turn. Hence only the zero torus class passes in that case. This implication fails at two.

## 7. Dyadic counterexamples to a torus-only test

Here are all three partitions with **no singular axes**. Work on the absolute Galois group of $\mathbf Q_2$ and restrict to Weil if desired. Use $a=1,b=2$ in the mask notation. Let $x,y,\delta$ be the independent Kummer characters of $2,5,-1$ respectively and take $\gamma=ax+by$. Abbreviate $\alpha_i=\chi_i\gamma$. The inactive indices are 2 and 3. Choose independently
$$
       \eta_2\in\{0,x\},\qquad \eta_3\in\{0,y\},
       \qquad \eta_i=0\text{ elsewhere}.
$$
In each adjoint rank-one group use the map represented upstairs by
$$
                n_i^{\alpha_i}\, t_i^{\delta+\eta_i},
$$
where $n_i$ is the standard Weyl lift, $t_i=e_i/4$ in axis coordinates, and exponents are reduced to zero or one. Both square to $-1$ and they anticommute. Thus the adjoint map is well defined and its Weyl action is correct.

**There is a genuine finite lift into the product modulo $C$.** The obstruction before the code quotient in component $i$ is
$$
  \alpha_i^2+(\delta+\eta_i)^2+(\delta+\eta_i)\smile\alpha_i
                        \quad\text{in }H^2(\mathbf Q_2,\mathbf F_2).
$$
This follows by multiplying the indicated section, using the two squares and the crossing sign. By the Kummer cup product identity $u^2=u\smile\delta$ (the quaternion symbol $(u,-u)$ splits), the terms in $\alpha_i$ cancel. The cross term with $\eta_i$ is zero by inactivity. Also $x^2=y^2=0$ since $2=1^2+1^2$ and $5=1^2+2^2$ are norms from $\mathbf Q_2(i)$. Thus the obstruction vector is the constant word times $\delta^2$. This dies in $P$ by the all-ones glue word. Concretely the pushed-out continuous two-cocycle is a coboundary, so correct the section by a continuous $P$-valued cochain. The resulting homomorphism has finite image. This calculation is needed because the displayed axis sections alone do not define homomorphisms upstairs.

On $K$ every axis sees the nontrivial adjoint character $\delta|_K$, so no singular axis exists. In (3) each $\beta_i$ is a combination of $\alpha_i$ and $\delta+\eta_i$. The former only gives torus coboundaries. For the latter choose coefficients $u_i$. Cancellation on $K$ means $u\in C$, and then the remaining change is
$$
                    u_2 p_2\eta_2+u_3 p_3\eta_3 .
$$
The two bits of a code word at these distinct positions can be chosen independently. Equation (1) sends $p_2 x,p_3 y$ to the respective singleton overlaps $7,4$. Hence the accepted subgroup has dimension exactly the number of nonzero prescriptions. For one nonzero prescription this yields a two-class test invisible to every separate singular-axis argument. There is no claim that these particular finite inactive-axis prescriptions can be imposed on the principal Hecke construction by a finite correction.

For a complementary large-centralizer test at any odd prime $p\equiv1\bmod4$, send tame inertia and arithmetic Frobenius to the products of the $n_i$ on $A$ and $B$ respectively. These commute and the tame relation holds. The kernel image is generated by their two central squares. All axes are singular and no extra translation exists. A half-root centralizes both squares just when both intersections are even, giving exactly the two transversal blocks, hence $D_4+D_4$. Despite that centralizer, only one torus class passes by §6.

## 8. Independent finite controls

This standard-library script checks all the support exclusions, the single-coordinate test including inactive axes, the dyadic overlap values and the colored frame argument for every possible color offset. It does not test continuous lifting or the spectral inputs.

~~~python
from itertools import combinations,product,permutations
from functools import reduce
from operator import xor
from collections import Counter
X=range(8)
def syn(U):return reduce(xor,(1+2*i for i in U),0)
planes=[set(U) for U in combinations(X,4) if syn(U)==0]
cols=[1,2,4,8,7,13,14,11]
def bit(a,b):return (a&b).bit_count()%2
def mask(a):return {i for i in X if bit(a,cols[i])}
def R(A):
 return {syn(U):set(U) for d in range(5) for U in combinations(A,d)}
def span(B):
 return sorted({reduce(xor,Y,0) for d in range(len(B)+1)
                for Y in combinations(B,d)})
seen=set()
for dim in (2,3,4):
 for basis in combinations(range(1,16),dim):
  H=tuple(span(basis))
  if len(H)!=2**dim or H in seen or (dim==2 and 15 in H):continue
  seen.add(H)
  def label(i):return sum(bit(c,cols[i])<<j for j,c in enumerate(basis))
  groups=[{i for i in X if label(i)==z} for z in set(map(label,X))]
  assert len(groups) in (4,8)
  if len(groups)==4:
   assert all(len(g)==2 for g in groups)
   assert len({syn(g) for g in groups})==4
  uncut=[U for U in planes if all(len(U&mask(h))!=3 for h in H)]
  tr=[U for U in uncut if len(set(map(label,U)))==4]
  if dim==2 or (dim==3 and 15 in H):
   assert len(tr)==2 and not tr[0]&tr[1]
  else:assert not tr
  for U in uncut:
   if U not in tr:
    assert dim==2 and sorted(map(label,U))[:2]==[0,0]
    assert len(set(map(label,U)))==3
  if dim!=2:
   assert len(uncut)==len(tr)
   continue
  a,b=basis
  A,B=map(mask,basis)
  r,s=R(A),R(B)
  assert len(r)==len(s)==16
  for i in X:
   u=r[1+2*i]&B
   v=s[1+2*i]&A
   for j,k in product(range(2),repeat=2):
    d=(u if j else set())^(v if k else set())
    assert (not d)==((j+2*k) in (0,label(i)))
assert Counter(len(H) for H in seen)=={4:28,8:15,16:1}
A,B=mask(1),mask(2)
assert R(A)[5]&B=={7} and R(B)[7]&A=={4}
assert sum(len(U&A)%2==len(U&B)%2==0 for U in planes)==2
print(Counter(len(H) for H in seen))
# A D4 block has three frames. An A3 block retains two axes
# and only the halves with equal last two signs.
def line(x):
 return tuple(x if next(v for v in x if v)>0 else [-t for t in x])
def dot(x,y):return sum(a*b for a,b in zip(x,y))
for colors in [(1,2,3,0),(1,2,4,7),(1,2)]:
 n=len(colors)
 axes=[tuple(2*int(i==j) for i in range(4)) for j in range(n)]
 halves=[(1,)+s for s in product((-1,1),repeat=3) if n==4 or s[1]==s[2]]
 roots=axes+halves
 def refl(r,x):return line([v-dot(r,x)*u//2 for u,v in zip(r,x)])
 frames=[frozenset(F) for F in combinations(roots,n)
         if all(dot(x,y)==0 for x,y in combinations(F,2))]
 assert len(frames)==3
 for offset in range(8 if 7 in colors else 4):
  paint=dict(zip(axes,colors))
  for x in halves:
   paint[x]=reduce(xor,[c for c,u in zip(colors,x) if u==(-1 if n==4 else -x[3])],offset)
  goal={F for F in frames if sorted(paint[x] for x in F)==sorted(colors)}
  orbit={frozenset(axes)}
  for _ in range(3):
   orbit|={frozenset(refl(r,x) for x in F) for F in orbit
           for r in roots if paint[r]==0}
  assert goal==orbit
 print(colors,len(goal))
~~~

## 9. Global consequence and boundary

For explicit reference, the first field of [Principal no gaps, §1](https://github.com/jawest/langlands-atg/blob/5a288de978c398198befeda90161d4f1b871dc95/research/reductive-reciprocity/E8-PRINCIPAL-NO-GAPS.md) is given by
$$
 \gamma=15\chi_{-1}+\sum a_p\chi_p
$$
over $\mathbf Q$, with $\chi_d$ the quadratic character of $d$ and ordered pairs of primes assigned the corresponding ordered labels
$$
 (1009,1097):(1,2),\quad (1033,1297):(1,4),\quad
 (1129,3793):(1,8),\quad (1489,5081):(6,10).
$$
All are $1\bmod8$ with only mates nonsquares at each other, so the listed planes and cyclic groups exhaust the local images. See the arithmetic verification and alternative field there in §§1 and 8. The argument here is independent of the local lifts, including those at the detecting places.

To recall the global reduction, assume full connected Cartan and the indicated sign quotient. For bounded elementwise conjugate competitors, the joint compact closure is a graph because conjugacy is closed and only the identity is conjugate to the identity. Align on a dense generator of the connected Cartan. Mates act identically on it, hence differ by a torus cocycle on $G$, unique up to coboundary. Kill the inversion value by a square root. Commutation puts the remaining values in $T[2]$. For any noncentral nonidentity $g$, $(1-g)$ on $T[2]$ has kernel and image $P$, since restriction of $C$ onto its mask is bijective and the four syndrome columns are a basis. The order-two equation puts every value in $P$. A remaining coboundary kills the value at generator 1, leaving the values at 2 and 4 arbitrary and their sum at 8. This gives the 256 classes, cyclically trivial by the mask bases. For the following global conclusion take elementwise comparison as given, or deduce it from the complete Weil tuple using an exterior comparison theorem as below. For the reductive Galois formulation with Frobenius comparison, the adjoint intertwiner and root alignment in [Principal no gaps, §6](https://github.com/jawest/langlands-atg/blob/5a288de978c398198befeda90161d4f1b871dc95/research/reductive-reciprocity/E8-PRINCIPAL-NO-GAPS.md) give the same reduction.

Each plane restriction is linear. The preceding partition theorem makes every local fibre an affine subspace, so their intersection through a chosen twist is a translate of a binary vector space. The complete list of possible nonempty sizes on this family is therefore
$$
                        1,2,4,8,16,32,64,128,256 .
$$
Existence at principal infinity for the Weil counts is the separate construction of [Principal no gaps, §§3–4](https://github.com/jawest/langlands-atg/blob/5a288de978c398198befeda90161d4f1b871dc95/research/reductive-reciprocity/E8-PRINCIPAL-NO-GAPS.md), with [Intermediate multiplicities, §§3–6](https://github.com/jawest/langlands-atg/blob/5a288de978c398198befeda90161d4f1b871dc95/research/reductive-reciprocity/E8-INTERMEDIATE-MULTIPLICITIES.md). At a coefficient place one must use the actual Galois local comparison, which can impose additional equations. The power-of-two assertion survives that change. No transfer of a particular Weil acceptance subset at that place is needed.

For a **conditional** spectral reading use the marked bounded ordinary setting of [December XXII, lines 528–606](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L528-L606), its [exterior comparison](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L707-L740), and the full-Cartan weight calculation in [Principal no gaps, §7](https://github.com/jawest/langlands-atg/blob/5a288de978c398198befeda90161d4f1b871dc95/research/reductive-reciprocity/E8-PRINCIPAL-NO-GAPS.md). This last step requires the universal [ratio and product rules](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L118882-L118978), [character count](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L119294-L119428), [whole-tuple descent](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L147669-L147691), [classical unit weights](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L122603-L122614) and [insertion rule](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L120573-L120604). The Cartan action stays elliptic elementary abelian for the global twists. On a simple factor of a character centralizer one uses its stabilizer and projects the full Cartan. An invariant would transport to an invariant on the whole orbit. Thus the same lower-rank argument applies independently of local frame choices. With these hypotheses the insertion weights are one, and the [pinned formula](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L121748-L121808) gives the complete fibre size for the fixed generic tensor. This use of the manuscript is conditional. No packet theorem is required for the local partition.

**Boundary.** For arbitrary fields with the same global action the proof still applies when higher-rank places have no extra translation, by the frame lemma. Over $\mathbf Q$ the only potential higher-rank place is two, of rank at most three. A rank-three dyadic image with extra translations on a different field is outside the unconditional partition assertion. Translation invariance alone on a larger space need not force an affine subset. This qualification does not affect either specified principal field or the impossibility of accepting exactly three on any plane.

