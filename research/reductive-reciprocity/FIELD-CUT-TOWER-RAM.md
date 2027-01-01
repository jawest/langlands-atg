# Ramification in the quartic tower and the CM obstruction

## 1. Results

Start with $K_0=\mathbf Q(\alpha)$, $\alpha^4-\alpha+1=0$, as in [One ramified branch][T]. All towers below are quadratic at each step. The new point is that **every dyadic branch may ramify at every step**. The common absolute ramification index over 2 can grow without bound, while no finite Galois extension of a layer unramified at finite places can contain a CM field.

Here and below a branch means a place, with prolongations chosen when following it up a tower. The following prescriptions hold at every finite stage.

1. Every proper subfield is rational or an earlier layer. There are no nontrivial totally real or CM subfields. The steps can avoid any specified finite extension of the current field, one step at a time.
2. At finite sets of places prescribe **quadratic étale algebras**, including exact ramified square classes at two. There is one further ramified prime, of odd prime norm, with no other ramification outside the prescriptions. This assertion about construction and subfields needs no local exclusion test.
3. For the CM conclusion keep at least one branch of absolute ramification index one over each odd rational prime, with the optional exception of 5 where it suffices that the gcd of absolute indices divide two. At 2 require $D_2(K)=R_2$ as certified by the test of §3 on the original tower, or use the explicit paths of §4. The two relaxations in §5 are separate, not simultaneous. One protected dyadic path suffices, with the other completions arbitrary. For instance one may first split the dyadic place into $2^r$ places and then ramify all of them for $m$ consecutive layers, for any $r,m$, or indefinitely. The degrees at all these places after $m$ ramified steps are $4\cdot2^m$. The same conclusion holds with arbitrary additional residue-degree growth by unramified steps.
4. For **absolute** total ramification at 2, change the starting quartic to $\mathbf Q(\beta)$, $\beta^4+2\beta+2=0$. There are towers with $e_2=[K_n:\mathbf Q]=4\cdot2^n$ at every stage and the same subfield and CM exclusions. Absolute total ramification is impossible over the original quartic, whose dyadic residue degree is already four.

All towers are totally imaginary and have solvable normal closure over the initial quartic. Only the bottom fields are primitive over $\mathbf Q$ in the usual sense. The higher fields have a chain of subfields. No claim concerns primitivity of a strict overfield of a quartic.

There is an exact local test on the original tower for excluding **all** nontrivial Galois extensions of $\mathbf Q$ that could become finite-unramified by base change, when every odd prime has an index-one witness. The test uses just three dyadic square classes. The weaker CM conclusion sometimes holds even when this test fails. In §5 a real quadratic survives but no CM field survives. In §6 a matched pair of ramified first steps has identical dyadic degrees and discriminant exponents, with opposite answers for CM. No unramified cyclic prescription in odd degree is used.

## 2. Globalizing ramified prescriptions

Let $K$ be the current field. Take a finite set $S$ containing all dyadic places, extending the given list by unramified choices if necessary. Write the local prescriptions as $K_v[X]/(X^2-b_v)$, with $v(b_v)=\epsilon_v\in\{0,1\}$. This includes a split algebra. Choose $b\in K^\times$ with those valuations and square classes by weak approximation. Set
$$
       \mathfrak d=\prod_{v\in S}\mathfrak p_v^{\epsilon_v},
       \qquad \mathfrak a=(b)\mathfrak d^{-1}.
$$
The fractional ideal $\mathfrak a$ is prime to $S$. This removal of the prescribed odd valuations is essential. The ray class of $(b)$ itself may not even be defined for the desired modulus.

Take $\mathfrak m$ supported on $S$ with exponents $>2v(2)$, so each local principal congruence subgroup consists of squares by Hensel's lemma. Choose a degree-one prime $\mathfrak q$ in the ray class of $\mathfrak a$, avoiding the rational primes below $S$, the discriminant of the normal closure of $K$, the ramification of a specified finite extension to avoid, and any other finite exclusions. Existence follows from [ray class field theory and Chebotarev][CFT], since prime ideals of residue degree greater than one have Dirichlet density zero. Write $\mathfrak q=\mathfrak a(x)$ with $x\equiv1\bmod\mathfrak m$. Then
$$
             (bx)=\mathfrak d\mathfrak q,\qquad K'=K(\sqrt{bx}).
$$
The specified local algebras are exact, including wild discriminant choices. All other places outside $\mathfrak q$ are odd with unit radicand and hence unramified. The prime $\mathfrak q$ ramifies and gives disjointness over $K$ from the specified extension, since a quadratic subextension could not ramify there.

Over the rational prime below $\mathfrak q$ the inertia action on absolute embeddings of $K'$ is a single transposition within a pair of extensions of a $K$-embedding. All other completions there are unramified over $\mathbf Q$. Conjugating supplies a separate transposition on each pair. A proper subfield defines a Galois-invariant partition with blocks of size greater than one. If a block meets two pairs, flipping one pair while fixing the other forces both siblings into the block, hence by transitivity all siblings agree on the subfield. Otherwise every block is a pair. Thus every proper subfield lies in $K$. The normal closure over the starting field is obtained inductively by adjoining conjugate square roots, so has 2-power degree.

At a fresh auxiliary prime there remain unramified branches because $[K:\mathbf Q]>1$. At later steps one can reserve an index-one branch at each previously ramified odd prime or simply leave it off the prescribed ramification list. Over 5 one may instead ramify **all** original branches once and thereafter keep one index-two witness. Both starting quartics are unramified at 5. The extra prime can always avoid 5.

## 3. The local obstruction after unramified extension

Fix an algebraic closure of $\mathbf Q_p$ and let $R_p=\mathbf Q_p^{\rm nr}$ be the algebraic maximal unramified extension, without completion. For a number field $K$ define
$$
     D_p(K)=\bigcap_{\iota:K\hookrightarrow\overline{\mathbf Q}_p}
                         R_p\,\iota(K)_p ,
$$
where $\iota(K)_p$ denotes the completion in this embedding. The intersection takes **all embeddings**, including conjugates of a single branch. It is finite Galois over $R_p$ and stable under the full local absolute group. Each term has degree $e_v$ over $R_p$. These statements follow by taking out the maximal unramified subextension and using a totally ramified uniformizer polynomial, which stays Eisenstein. The same argument gives $R_p K_v=K_v^{\rm nr}$. See [Stacks, extensions of discrete valuation rings][DVR] for the ramification conventions.

For finite Galois $C/\mathbf Q$, the precise test is
$$
 CK/K\ \text{unramified at finite places}
 \quad\Longleftrightarrow\quad R_p C_w\subseteq D_p(K)
                       \ \text{for all }p.                       \tag{1}
$$
Indeed normality makes the image of the completion of $C$ in the local algebraic closure independent of the chosen embedding. Apply the maximal unramified test to each compositum. In particular $[D_p(K):R_p]$ divides the gcd of the indices, but need not be that gcd. An index-one branch forces $D_p(K)=R_p$.

Why is it enough to consider Galois $C$? If a finite Galois extension $M/K$ contains a CM field, take the compositum $C$ of all CM subfields in $M$. This is CM by the central action of complex conjugation in a common normal CM closure. It is stable under $\mathrm{Gal}(M/K)$ and $C\cap K=\mathbf Q$ by the subfield property and absence of real or CM subfields of $K$. The fixed-field theorem on $C$ now makes $C/\mathbf Q$ Galois. Moreover $CK\subseteq M$. Even for a nonnormal finite-unramified extension one may take its normal closure **over $K$**, since local unramified extensions are closed under compositum. No unramifiedness of the absolute normal closure is being assumed.

### An exact three-class test at 2 on the original tower

Write $R=R_2$. The original completion is unramified of degree four since $X^4+X+1$ is irreducible modulo two. Its normal closure locally is a 2-extension. The joint local normal closure of **all** completions at each subsequent layer still has 2-power degree over $\mathbf Q_2$, by adjoining conjugate square roots. Then
$$
 D_2(K)=R
 \quad\Longleftrightarrow\quad
 \text{for each }d=-1,2,-2\text{ some }K_v,\ v\mid2,
        \text{ has }K_v(\sqrt d)/K_v\text{ ramified}.             \tag{2}
$$
In a split case the corresponding extension is trivial.

Indeed, if $D_2(K)\ne R$, its Galois group over $R$ is a nontrivial finite 2-group. Its nonzero space of quadratic characters has a nonzero vector fixed by the full local action. The action factors through a finite 2-group by the local normal closure just described, and the number of nonzero vectors is odd. Thus a quadratic subfield over $R$ is stable under the full local group.

Here is a direct calculation identifying it. In $R^\times/R^{\times2}$ retain the valuation modulo two and, after removing the power of 2 and the Teichmüller unit, the residue of $a$ in $1+2a$. The latter residue is additive under multiplication. Teichmüller units are squares and every $1+4b$ is a square, by solving $z^2+z=b$ in the henselian ring with algebraically closed residue field and squaring $1+2z$. Conversely a unit square with residue one is one modulo four. Hence the square classes are $\mathbf F_2\oplus\overline{\mathbf F}_2$ with Frobenius acting by squaring in the second factor. The three nonzero fixed classes are precisely $-1,2,-2$. Each comes from $\mathbf Q_2$, so it is common exactly when it becomes unramified or trivial on every branch. This proves (2).

With index-one witnesses at all odd primes, (2) is necessary and sufficient for **no** nontrivial finite Galois $C/\mathbf Q$ satisfying (1). Sufficiency is Minkowski. For necessity each failing class gives the corresponding global quadratic field, unramified away from two. The classes $-1,-2$ already supply CM. The class 2 alone need not, and treating the three classes identically for CM would lose examples.

## 4. Explicit paths with unbounded ramification

### The original quartic

The quartic is totally imaginary and has discriminant 229. Irreducibility modulo two and factor degrees $1,3$ modulo three give a transitive group with a 3-cycle and a 4-cycle, hence $S_4$. It is primitive. At 229 the discriminant valuation one gives unramified branches. No nontrivial subfield is totally real or CM, since a CM quartic would contain a real quadratic.

The following observation permits continued **wild** ramification. In a chosen branch put $E=RK_v$. Once $e(E/R)$ is even, adjoining the square root of any local element of odd normalized valuation cannot introduce a new quadratic extension of $R$ inside the resulting field. Otherwise, for some $d\in R^\times$, $E(\sqrt d)$ would be the new step. But $v_E(d)$ is even and equality of quadratic fields requires equality of square classes, impossible by valuation. Unramified or split steps do not change $E$. This observation works also with a fixed intermediate base in place of $R$ when the relative index is even.

Begin the protected branch with any unramified steps. At its first ramification prescribe the square root of
$$
                         u=7+2\alpha .
$$
In the square-class coordinates of §3 its valuation is zero and its unit coordinate is $1+\bar\alpha\notin\mathbf F_2$. This gives a ramified quadratic over the branch, still quadratic over $R$ and different from all three fixed classes. It is the only quadratic over $R$ in that first degree-two extension. Thereafter prescribe square roots of uniformizers, or of any elements of odd valuation, interspersed freely with unramified or split steps. The valuation observation prevents any fixed quadratic from entering. Therefore (2) holds at every stage, even with arbitrary behavior on every other dyadic branch. In particular one can prescribe all branches to ramify together, after any number of splittings, with independently chosen odd-valuation square classes after the first protected ramification. If starting without a split, this gives total ramification **relative** to the original unramified quartic completion.

A literal first step is $K_0(\sqrt{7+2\alpha})$. The norm is $7^4+8\cdot7+16=2473$, prime. Thus it already supplies the single odd auxiliary prime of §2. Locally the shifted equation for the square root minus one is Eisenstein at 2, with discriminant exponent two. The local branch and its Frobenius translate are different quadratic extensions of $R$, so their intersection is $R$. This illustrates why looking only at the numerical ramification indices misses the obstruction.

There is a second option if the first layer is chosen split at two as in [T]. On two different branches prescribe square roots of $-1$ and $-2$, respectively. Preserve each path thereafter by the odd-valuation rule. No quadratic over $R$ is common to those two paths, so $D_2(K)=R$. Each separate path now admits a rational imaginary quadratic locally. The joint test still excludes both globally. The two orders of local extension can grow simultaneously without bound.

### An absolutely totally ramified tower

Let $g=X^4+2X+2$. It is Eisenstein at two, is positive on the real axis (at its minimum $x=-2^{-1/3}$ its value is $2+3x/2>0$), and has discriminant $16\cdot101$. At 101 there are unramified branches. Over $R$ it remains Eisenstein. Its cubic resolvent
$$
                         Y^3-8Y-4
$$
is irreducible over $R$, since a root would have valuation $2/3$ by the single Newton slope and $R$ has value group $\mathbf Z$. The resolvent roots are the three sums of products of paired roots, one for each partition into two pairs. Thus there is no invariant partition into pairs. The degree-four extension over $R$ has no quadratic intermediate field. This proves global primitivity as well, since a quadratic intermediate field at the bottom would give a quadratic after extension to $R$ by total ramification. The quartic is neither CM nor totally real.

At each stage prescribe a square root of a uniformizer at the unique dyadic place. The valuation observation applies from the start. The resulting $RK_v$ contains no quadratic extension of $R$ and has degree a power of two. A nontrivial Galois subextension over $R$ would have 2-power degree and therefore contain a quadratic extension. Hence $D_2(K)=R$ throughout. This argument does **not** require the local normal closure to be a 2-group, which the cubic resolvent would contradict.

For a literal first step use $\sqrt{\beta+2}$. Its norm downstairs as a radicand is $g(-2)=14$. It has valuation one at the unique dyadic prime and at a degree-one prime over 7. The latter supplies the auxiliary transposition. The tower continues by §2. At every stage there is only one embedding branch above two in the sense of places, its absolute ramification index is the full field degree, and even so its conjugates over the maximal unramified extension have trivial common Galois part.

## 5. Allowing a real field to survive

Here are two ways to preserve the CM conclusion when the stronger Galois exclusion fails. They are separate alternatives.

**At 5.** Suppose $D_2(K)=R$, every other odd prime except 5 has an index-one branch, and the gcd at 5 divides two. Any Galois CM field in (1) is unramified away from 5 with ramification index at most two there. Tameness gives root discriminant at most $\sqrt5$. Minkowski's lower bound in degree $n$ is
$$
             \mathrm{rd}\ge \frac{\pi}{4}
                         \left(\frac{n^n}{n!}\right)^{2/n}.
$$
At four it exceeds $2.56$, and it increases. Indeed for $a_n=n/(n!)^{1/n}$, $n(n+1)\log(a_{n+1}/a_n)=n^2\log(1+1/n)-n\log n+\log(n!)>0$ by the integral lower bound for $\log(n!)$ and $\log(1+t)\ge t-t^2/2$. The only nontrivial quadratic unramified outside 5 is real. This proves the conclusion. When every branch has even index at 5, $\mathbf Q(\sqrt5)$ really does become unramified by tame base change. The index bound at 5 is sharp for these towers. If every index at 5 is divisible by four, $\mathbf Q(\zeta_5)$ becomes finite-unramified after base change. Indeed over the maximal unramified field there is only one tame extension of degree four and every such branch contains it, since the indices here are powers of two at 5. This is a Galois CM counterexample.

**At 2.** Keep index-one witnesses at all odd primes. On the original quartic prescribe at the dyadic completion the path
$$
         R_n=R(2^{1/2^n}),\quad n\ge1,
$$
with coherent roots. These are local prescriptions only. At each stage §2 realizes the next square class without adjoining the corresponding rational field globally. Each step is a uniformizer square root. The only quadratic over $R$ inside $R_n$ is $R_1$ by the valuation observation. For $n\ge2$ the only quadratic over $R_1$ inside $R_n$ is $R_2$, by the same observation starting at $R_2$. But $R_2/R$ is not normal. Otherwise it would contain $i$ from the ratio of two fourth roots, contradicting the uniqueness of $R_1$ and the square-class calculation. Any Galois subextension of degree at least four has a degree-four subfield Galois over $R$ here. Indeed its 2-group has only one index-two subgroup, hence is cyclic (a finite $p$-group with a unique maximal subgroup is generated by any element outside it). Such a degree-four subfield would equal $R_2$. This contradiction proves $D_2(K)=R_1$ for the one-branch path.

Thus $C$ in (1) can only ramify at two, and its compositum with $\mathbf Q(\sqrt2)$ is finite-unramified over that real quadratic. Its root discriminant is at most $\sqrt8$ by the discriminant tower formula. Minkowski at degree six exceeds $3.15$, excluding all CM degrees at least six. A Galois quartic is abelian, so the inertia subgroup over two is normal and has order at most two. Its fixed field would be a nontrivial everywhere finite-unramified extension of $\mathbf Q$. The quadratic imaginary possibilities $i,\sqrt{-2}$ are excluded by the three classes. Consequently $\mathbf Q(\sqrt2)$ survives and no Galois CM field does. This proof is specific to the indicated common local field. Allowing arbitrary larger Galois intersections with a real quadratic bottom would require further analysis.

## 6. Falsification tests and the two exceptional origins

**Same dyadic indices and different answer.** Compare the step $\sqrt{7+2\alpha}$ with $\sqrt{11+4\alpha}$ over $K_0$. The second radicand has prime norm $11^4+64\cdot11+256=15601$. Both steps have the transposition and the same subfield property. Both dyadic shifts by one are Eisenstein and the relative discriminant exponents are two, since the derivative at the shifted root is twice a unit. The second radicand is $-1$ modulo four, so over $R$ it gives $R(i)$. Hence $K_1(i)/K_1$ is finite-unramified in the second case and is nontrivial by the subfield property. The first case excludes all Galois CM fields. Even the absence of extra roots of unity **in the base layer** is identical in the two cases, since any cyclotomic subfield is real or CM. The difference lies in what becomes unramified.

The second example also gives a bounded regular root-integral Weil map in split $E_8$ with unramified Weyl field. Take the Gaussian character of angular type $(z/\bar z)^4$, finite-unramified by Gaussian principality and the unit check, trivial on rational idèles. Use its diagonal pair and the inversion interchange over $\mathbf Q$, then restrict to $K_1$. The interchange relation holds because an outside square represents transfer and the base restriction is trivial. Map the circle by a regular integral cocharacter, for example $(2,4,8,16,32,64,128,256)$ in the usual $E_8$ lattice. No integral or half-root vanishes by distinct coordinates and strict domination by the largest. The inversion lift is the product of eight perpendicular Clifford unit vectors in the $D_8$ spin cover, one in each rotation plane. It squares to $(-1)^{28}=1$. The resulting Weyl field is $K_1(i)$, and even finite inertia of the whole map is trivial since the inducing character is unramified there. This is a counterexample to extending the field exclusion to unrestricted wild prescriptions. It asserts no spectral occurrence.

At an odd prime $q\equiv3\bmod4$ forcing every absolute index even would likewise make $\mathbf Q(\sqrt{-q})$ finite-unramified after base change. This follows by the tame quadratic test, without assumptions on residue degrees. Thus the example at 5 should not be generalized to all odd primes.

**Applications in the safe cases.** For a bounded regular root-integral Weil position as in [the quartic audit §2][A], connected closure is toral. On the Weyl field the root characters have opposite integral infinity exponents. Pull their monomials to a normal closure by norm. Triviality on finite-index units and Dirichlet's unit theorem after every conjugation force each complex conjugation to negate the exponent function. Products of conjugations preserve it. Their fixed field intersected with the Weyl field is CM, since the product subgroup is normal, conjugation in its quotient is central, and a nonzero regular label excludes a totally real intersection. Thus the Weyl field cannot be finite-unramified in any safe layer above.

For the $4A_2$ identity component, assume separately the labelled purity on invariant summands of [the audit][A], conditional on [XXVI.A 11840–11927][G], [VIII 5814–5848][V] and the marked tensor inputs there. The lattice quotient of [XXVI.A 46640–46662][L] gives eight nonzero words $(a,a+b,a-b,b)$ over $\mathbf F_3$, each with three nonzero coordinates. Each corresponding central eigenspace has $3^3=27$ roots from minimal weights and no zero label by regularity. Over the finite Galois component field the connected group preserves each eigenspace. In the absence of a CM subfield, opposite symmetry on that separate summand is impossible in odd dimension without a zero label. The component field must therefore contain CM and cannot be finite-unramified. In particular a connected example is excluded. These are consequences for each finite layer, not a proof of the conditional purity theorem or a license to use the tower for comparisons demanding other fields.

## 7. Small exact checks

The following Python with SymPy verifies the discriminants, the repeated-root controls at the odd discriminant primes and the three norms. The last lines are numerical checks of bounds proved above.

~~~python
from sympy import Symbol, resultant, discriminant, isprime, Poly
x=Symbol('x')
f=x**4-x+1
g=x**4+2*x+2
assert [discriminant(h,x) for h in (f,g)]==[229,16*101]
assert Poly(f,x,modulus=2).is_irreducible
assert Poly(g,x,modulus=101).gcd(Poly(g.diff(x),x,modulus=101)).degree()==1
assert Poly(f,x,modulus=229).gcd(Poly(f.diff(x),x,modulus=229)).degree()==1
for h,b,d in [(f,7+2*x,2473),(f,11+4*x,15601),(g,x+2,14)]:
    assert resultant(h,b,x)==d and isprime(d if d%2 else d//2)
    print(b,d)
for n in (4,6,8,10):
    import math
    print(n,math.pi/4*(n**n/math.factorial(n))**(2/n))
~~~

[T]: https://github.com/jawest/langlands-atg/blob/fe3e7071283291b58896207ab7a827c2ed88828d/research/reductive-reciprocity/FIELD-CUT-QUARTIC-TOWER.md
[A]: https://github.com/jawest/langlands-atg/blob/fe3e7071283291b58896207ab7a827c2ed88828d/research/reductive-reciprocity/FIELD-CUT-E8-QUARTIC-AUDIT.md
[CFT]: https://www.jmilne.org/math/CourseNotes/CFT.pdf
[DVR]: https://stacks.math.columbia.edu/tag/0EXQ
[G]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L11840-L11927
[V]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/VIII/paper.tex#L5814-L5848
[L]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L46640-L46662
