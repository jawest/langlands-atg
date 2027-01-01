# Two auxiliary primes suffice on the conductor-31 reflection path

## Verdict

The three-place construction and the lower bound in [Reflection Thirty][R] are valid. **The sharp number is two**, with the same endpoint degree 30, relative normal-closure degree 60, arbitrary fixed avoidance and separate splitting list. The key is to choose the quadratic correction over $K$ and the odd correction over a quadratic field $A$ at a single prime. The odd and even Kummer groups are independent after passing to $A(\mu_{15})$, but one must first check the quadratic classes killed by that passage. Inertia at the two auxiliary primes replaces both Frobenius markers.

There is a numerical instance with auxiliary prime norms **193 and 609361**. A candidate of norm 392281 passes the unit constraints but fails the specified uniformizer test. Sections 1–6 are field theory. Section 7 checks the precise conditional application to XXVI.A.

## 1. Statement and base checks

Let $K=\mathbf Q(\alpha)$, $\alpha^4-\alpha+1=0$, $C=\mathbf Q(\zeta_{31})$. Let $D/K$ be finite Galois containing $KC$ and let $S_0$ be any finite list of finite places not above 31. There are infinitely many paths
$$
             K\ \subset\ B\ \subset\ BR_3\ \subset\ U
$$
of successive degrees $2,3,5$ with the following properties.

* The two odd steps are fixed fields of reflections in dihedral witnesses of orders six and ten over their respective starting fields. All fields and witnesses are in the relative normal closure $N/K$ of $U$, of order 60 and linearly disjoint from $D$ over $K$.
* The unique place $v$ over 31 has a single prolongation to $U$, with completion $K_v(\zeta_{31})$. Its inertia and decomposition groups in $N/K$ coincide and are cyclic of order 30. Every place in $S_0$ splits completely in $N$.
* Exactly two further primes of $K$ ramify in $N$, both degree one, with distinct residue characteristics avoiding any specified finite rational list. They have inertia orders two and thirty, respectively. All ramification is tame. Both extra primes also ramify in $U$.
* Every subfield of $N$ either contains $K$ or is rational. In particular there is no nontrivial totally real or CM subfield. The assertion does not say $N$ is primitive.

The quartic is positive on the real line, irreducible modulo 2, of factor degrees $1,3$ modulo 3 and discriminant 229. Its group is $S_4$ by the 4-cycle and 3-cycle, so $K$ is primitive. The Minkowski ideal bound $(4/\pi)^2(4!/4^4)\sqrt{229}<2.30$ and absence of norm-two primes give class number one. The polynomial remains irreducible modulo 31. Thus $K_v/\mathbf Q_{31}$ is unramified of degree four, and $\Phi_{31}(X+1)$ remains Eisenstein there. In particular $KC/K$ has the full degree 30. Write $\kappa$ for its quadratic character, cutting out $K(\sqrt{-31})$. At $v$ the cyclotomic character is controlled by the residue norm to $\mathbf F_{31}$ and is trivial on the uniformizer 31. This follows by local reciprocity and unramified base change. In particular $\kappa_v$ is trivial on rational units since the residue norm there is fourth powering.

## 2. The exact character test

Let $F$ be totally imaginary, $S$ a finite set of finite places, and $m=2$ or $15$. Prescribe continuous characters $\chi_s:F_s^\times\to\mu_m$ for $s\in S$. Put
$$
 V_m(F,S)=\{a\in F^\times:\mathrm{ord}_u(a)\in m\mathbf Z
               \ (u\notin S)\}/F^{\times m},\qquad
 \lambda(a)=\prod_{s\in S}\chi_s(a)^{-1}.
$$
The group is finite by the exact sequence with $S$-units modulo powers and the $m$-torsion of the $S$-class group. For an auxiliary set $T$ disjoint from $S$ prescribe characters $\rho_t$ only on local units. For $a\in V_m$ write $\rho_t[a]$ for the value after removing the valuation by a uniformizer power. The valuation is a multiple of $m$, so this is well-defined on the class and independent of the uniformizer.

**Criterion.** There is an idèle class character of exponent dividing $m$ with the stated restrictions, unramified elsewhere, if and only if
$$
                         \prod_{t\in T}\rho_t[a]=\lambda(a)
                      \qquad(a\in V_m(F,S)).                       \tag{1}
$$
Necessity is the principal-idèle relation. For sufficiency quotient the idèles by principal elements, infinite factors, $m$th powers, units off $S\cup T$ and the unit kernels at $T$. The resulting group is finite by ray class finiteness, since local powers at $S$ include open subgroups. A relation in the image of the prescribed local groups has a principal representative whose valuations off $S$ are divisible by $m$, **including at $T$**. Equation (1) exactly kills these relations. The resulting character on a subgroup extends to the finite abelian quotient by divisibility of the circle, with exponent automatically dividing $m$. This also proves the criterion with $T$ empty. Checking only ordinary units is generally insufficient.

For one free prime, $F(\mu_m)/F$ has degree dividing $1$ or $8$, coprime to $m$. The norm proves injectivity on the classes. Kummer duality realizes $\lambda$ by an automorphism over $F(\mu_m)$. Indeed the radical pairing on the finite group of classes and the Galois group of the extension obtained by adjoining their roots is nondegenerate on both sides by the fixed-field theorem and the generators of the extension. Since both groups have exponent dividing $m$, this gives a perfect pairing. Choose a degree-one prime there with that arithmetic Frobenius by Chebotarev, avoiding the supports of finitely many representatives and all excluded characteristics. Degree greater than one has density zero among prime ideals. The prime below has the same residue field, so the power residue character gives exactly (1). It has order $m$ on residue units even for trivial $\lambda$. Roots of unity are identified through the chosen prime, and simultaneous inversion is harmless if one changes reciprocity convention. These are the [class field theory][CF] and [Kummer theory][Kum] inputs of [R]. No Grunwald–Wang exception or restriction to a principal ray class is needed.

## 3. Paying once for two characters

First apply the free-prime argument with $m=2$ to prescribe splitting over $S_0$ and $v$, with a fresh auxiliary prime $\mathfrak a$ of degree one. Require its rational prime to avoid $2,3,5,31,229$, all primes below the lists and all ramification in a normal closure of $D/\mathbf Q$. The quadratic residue prescription at $\mathfrak a$ is nontrivial. This gives $A/K$, ramified precisely at $\mathfrak a$, with deck involution $\tau$. Let $\delta$ be a defining square class for $A$.

Set $S=S_0\cup\{v,\mathfrak a\}$. For a second quadratic field $B/K$ prescribe $\kappa_v$ on the full group at $v$ and the trivial character on all other groups in $S$. Write $V_2=V_2(K,S)$ and $\lambda_2$ for the inverse product. Over $A$ prescribe full local characters of exponent 15 at the places above $S$. At one copy of $v$ use a faithful character for the degree-15 subextension of $K_v(\zeta_{31})$, and at the other copy use the trivial character. At all remaining places of this list use trivial characters. Write $V_{15}=V_{15}(A,S_A)$ and $\lambda_{15}$ for these data.

Pass to $L=A(\mu_{15})$. The following check is the only compatibility condition in sharing the prime.

* The kernel of $K^\times/K^{\times2}\to L^\times/L^{\times2}$ is generated by $\delta,-3,5$. Indeed $K$ is disjoint from $\mathbf Q(\mu_{15})$ by primitivity and nonabelian normal closure, and $A$ is disjoint over $K$ from $K(\mu_{15})$ by ramification at $\mathfrak a$. The quadratic subfields are read from $C_2\times C_2\times C_4$. The kernel on $V_2$ is its intersection with this span. At $v$, $\delta$ is square, and $-3,5$ are rational units. Thus $\lambda_2$ kills that intersection. This works even if the separate split list contains places above 3 or 5.
* The map on $V_{15}$ is injective since $[L:A]\mid8$. Kummer theory over $L$ now gives the two requested automorphisms on the radical extensions from the images of $V_2$ and $V_{15}$. Their degrees are coprime, so the automorphisms coexist in the compositum.

Choose a degree-one prime of $L$ by Chebotarev for this joint automorphism, with the same finite exclusions and avoiding the rational prime below $\mathfrak a$. Let $\mathfrak Q$ and $\mathfrak b$ be its restrictions to $A$ and $K$. The latter splits in $A$, all residue fields agree, and $N\mathfrak b\equiv1\bmod 30$. Use the quadratic residue character at $\mathfrak b$ and the order-15 residue character at $\mathfrak Q$. They satisfy (1) simultaneously. The first gives $B$, ramified at $v,\mathfrak b$ and split at $\mathfrak a$. The second gives $\psi$ over $A$. Put
$$
                    \theta=\psi/\psi^\tau .
$$
The two copies of $v$ carry inverse faithful characters of the same local degree-15 extension. At $\mathfrak Q$ the conjugate is unramified, so $\theta$ has inertia of exact order 15, also at $\tau\mathfrak Q$. At the ramified place over $\mathfrak a$ it is trivial. It is trivial over $S_0$ as well. Thus the correction for the odd character costs **no third place of $K$**. This argument specifies no impossible demand that the new prime split in the Kummer fields while acting nontrivially on their radicals.

## 4. Witnesses, decomposition and absolute subfields

Let $M/A$ be cut out by $\theta$. Inversion under $\tau$ makes $M/K$ Galois, with group $C_{15}\rtimes C_2$ acting by inversion. Each outside lift squares to a rotation fixed by inversion, hence to one. The unique quadratic subfield is $A$. Thus $N=MB$ has group
$$
       G=\langle r,s\rangle\times\langle t\rangle,\qquad
       |r|=15,\quad |s|=|t|=2,\quad srs=r^{-1},
$$
where $t$ generates the $B$ factor and is central. Put $R=\langle r,t\rangle$, cyclic of order 30. Take
$$
      U=N^{\langle s\rangle},\qquad R_3=M^{\langle r^3,s\rangle}.
$$
Then $BR_3=N^{\langle r^3,s\rangle}$ has degree three over $B$, witnessed by $N^{\langle r^3\rangle}/B$ of group $D_6$ (subscripts denote group orders). Over $BR_3$ the group of $N$ is $\langle r^3,s\rangle$ of order ten, with reflection field $U$. The subgroup $\langle s\rangle$ has trivial core, so $N$ is exactly the relative normal closure.

At $v$, $A$ splits and the quadratic and order-15 fields are the complementary subfields of the local cyclotomic extension. Their compositum is exactly that extension. Hence decomposition equals inertia equals $R$, which acts regularly on $G/\langle s\rangle$. The local degrees along the path are $2,3,5$, with no unramified part. At $\mathfrak b$ the same group equality follows from splitting in $A$ and coprime full inertia orders. At $\mathfrak a$ the decomposition group is generated by a reflection conjugate to $s$, since $B$ splits and $\theta$ is trivial there. These two extra inertias generate $G$ and $D/K$ is unramified at both. They therefore kill the entire common quotient for $N\cap D$, proving the required disjointness. Fresh choices give infinitely many fields. No unramified marker is needed.

For the absolute subfields, group the embeddings of $N$ by restriction to $K$. At each of the two extra rational primes, $K$ is unramified and the sole ramified $K$-place has degree one. Absolute inertia consequently acts on a single fibre by the corresponding regular-group translations and fixes all other fibres pointwise. Indeed a place of $K$ contributes exactly its local degree many embeddings at the chosen rational place. Conjugate the two inertia actions onto the same fibre. A generator of the rotation group and an outside reflection still generate a transitive group there. In a partition by restriction to any subfield $H$, if a block meets two fibres, the localized transitive action on the first fixes the second point, forcing that entire first fibre into the block. Conjugating gives $H\subseteq K$. Otherwise agreement on $H$ implies agreement on $K$, so $K\subseteq H$. The first alternative gives only $K$ or $\mathbf Q$. A CM field cannot contain $K$ because its subfields are real or CM, and $K$ is neither.

As a cost check the relative discriminant exponents at $(v,\mathfrak a,\mathfrak b)$ are $(29,14,29)$ for $U$ and $(58,30,58)$ for $N$. Use degree minus number of inertia orbits in the tame case. On 30 points the chosen reflection is inversion on $C_{30}$, fixing two points. The count of auxiliary places is optimized here, not the norm of a discriminant.

## 5. Necessity and the role of the two reflections

The endpoint degree must be divisible by 30. If the endpoint has degree 30 and is normal, it is cyclic since the completion has that group and full degree. Every step inside an abelian extension is normal, which excludes an odd reflection step. Hence the normal closure has degree at least 60, also clear for larger endpoints.

At simultaneous equality let $G$ be the order-60 relative normal group acting faithfully on the 30 embeddings. The decomposition group at $v$ acts regularly and cyclically: the one completion is already normal, so taking the local normal closure does not enlarge it. Thus $R=C_{30}$ is normal of index two, intersecting a point stabilizer of order two trivially. The group is a split semidirect product. In fact the involution must invert **both** odd Sylows. If it centralizes the subgroup of order $p=3$ or 5, that subgroup is central in $G$. The path must include a degree-$p$ reflection step. The dihedral witness is the normal closure of this step over its starting field by core-freeness, hence lies inside the global normal closure. Its group of order $2p$ is therefore a quotient of a subgroup of $G$. This subgroup must contain the unique order-$p$ Sylow and its image must have order $p$. That contradicts the trivial center of the dihedral quotient. The action on each odd Sylow is consequently inversion. All outside elements have order two and $R$ is unique.

In the quotient $R/R^2\times C_2$ choose the independent quadratic characters $\gamma$ trivial on $R$ and $\beta$ nontrivial on $R$. Locally $\gamma_v=1$ and $\beta_v=\kappa_v$ on the **entire** local group. Thus $\gamma$ and $\beta\kappa$ are trivial at $v$ and remain independent by disjointness of the normal closure from $KC$. Away from $v$ their ramification is confined to the additional places. With only one tame place the image of this two-dimensional character space on all finite inertia has dimension at most one, since tame inertia is procyclic. A nontrivial unramified quadratic character would follow, impossible by class number one and total imaginarity. The ramified sets in the endpoint and normal closure agree by faithfulness on embeddings. This proves the sharp two-place bound. The one-place cyclic result in [Thirty][T] does not contradict it.

## 6. A numerical instance, including the uniformizer check

Take $D=KC$ and no separate split list. Write
$$
 A=K(b),\quad b^2-b+\alpha=0,\qquad
 a=b-b^2=\alpha,\qquad f(X)=(X-X^2)^4-(X-X^2)+1 .
$$
The relative discriminant is $1-4\alpha$ of norm 193, so there is one ramified degree-one prime $\mathfrak a$ over 193. At 31 its norm residue is $7=10^2\bmod31$, hence $1-4\alpha$ is square in the quartic residue field. Write $\tau b=1-b$. The octic polynomial has discriminant $229^2\cdot193$ and gives the full ring since the relative discriminant ideal is squarefree and $\mathbf Z[\alpha]=\mathcal O_K$.

Use $q=609361$ and $\mathfrak Q=(q,b-16770)$, $\mathfrak b=\mathfrak Q\cap K$. For $B$ take the quadratic cyclotomic prescription at $v$ and the residue quadratic at $\mathfrak b$. All units of $K$ have norm one and thus are killed by $\kappa_v$. The classes $-1,\alpha$ generate the units modulo squares: the unit rank is one, the roots of unity are just the signs by primitivity, and at $(5,\alpha-2)$ the class of $\alpha$ is nonsquare while $-1$ is square. Both generators and 31 are quadratic residues at $\mathfrak b$. Class number one and (1) give the required $B$. It splits at $\mathfrak a$ since the local values on the generator $1-4\alpha$ at $v$ and $\mathfrak b$ are both trivial, the latter by splitting in $A$. Here $D$ is unramified at both new primes.

For the odd part prescribe the two reciprocal local characters directly. At the prime $P$ of $A$ above 31 given by
$$
                   G=X^4-15X^3+12X^2+3X-13\bmod31
$$
take on units the residue norm to $\mathbf F_{31}$ followed by the character sending $3$ to a fixed primitive fifteenth root. Send the uniformizer 31 to one. Prescribe its transported inverse at $\tau P$. At $\mathfrak Q$ take the residue character sending $19$ to the **second** power of the same root, and its transported inverse at $\tau\mathfrak Q$. Use no other ramification. After extending, applying $(\psi/\psi^\tau)^8$ retains these prescriptions because $16\equiv1\bmod15$. The resulting inverted character is automatically trivial locally over $\mathfrak a$: it is unramified there and the deck action fixes the valuation.

Here are enough data to certify (1) without a class-group oracle.

* The Minkowski bound for $A$ is less than 21. The primes to check have norms $9,16,17,19$. The one of norm nine is generated by $\alpha+1$, and generators for one of each of the other pairs are $a^3-b(a+a^2+a^3)$, $a^3-b(1+a)$ and $b-2$. Their conjugates handle the other prime in each pair. Thus the class number is one.
* The three units $a,b,u=b^3-b^2+1$ generate modulo fifteenth powers. Their norm-one property and independence modulo 3 and 5 are checked below by residue characters of those orders. The unit rank is three and there is no 3- or 5-torsion: the single transposition over 193 forces every proper subfield into $K$ by the pair argument of [the quartic tower][Q].
* A generator of $P$ is
$$
                  t=3+2a+2a^2+a^3+b(-2+3a+3a^2+a^3).
$$
It vanishes modulo $G$ and has norm $31^4$. Thus $t\,\tau t=31e$ for a $K$-unit $e$. In checking (1) one needs $b,u,\tau t$ only, since the product of our paired characters on $K^\times$ is one, including on $a$ and $31e$. This explains why the last column cannot be replaced by another ordinary unit.

For $y=b,u,\tau t$, the exponents at the two primes over 31 together are twice the residue-norm exponents of $y$ at $P$ in base 3, modulo 15. For units this uses $N_{A/\mathbf Q}(y)=1$. For $\tau t$ one first removes the uniformizer at the other prime and uses $N_{K/\mathbf Q}(e)=1$. At the auxiliary pair use the exponent of $y/\tau y$ at $\mathfrak Q$ before multiplying by the adjustable coefficient.

|pair|$b$|$u$|$\tau t$|
|---|---:|---:|---:|
|31 combined|7|1|1|
|609361 in base 19|4|7|7|
|392281 at $b=249643$ in base 13|7|1|14|

The first row plus twice the second is zero modulo 15. For the third row the middle column forces coefficient $-1$ and the last column then gives $2\bmod15$. This rules out that auxiliary pair for this inverted prescription even allowing a common generator change at 31. It is not a global impossibility statement about that rational prime with other choices.

The following Python and SymPy checks use resultants, factorizations and power residues. The two printed unit matrices have determinants nonzero modulo the corresponding primes.

~~~python
import sympy as s
x=s.Symbol('x')
a=x-x*x
f=a**4-a+1
G=x**4-15*x**3+12*x*x+3*x-13
t=3+2*a+2*a*a+a**3+x*(-2+3*a+3*a*a+a**3)
def star(y):return y.subs(x,1-x)
def val(y,b,p):return int(y.subs(x,b))%p
u=[a,x,x**3-x*x+1]
assert s.Poly(x**4-x+1,x,modulus=31).is_irreducible
assert s.Poly(G,x,modulus=31).is_irreducible
assert s.rem(f,G,x,modulus=31)==0 and s.rem(t,G,x,modulus=31)==0
assert s.discriminant(f,x)==229**2*193
for p in [2,3,5,7,11,13,17,19]:
 print(p,sorted(g.degree() for g,e in s.Poly(f,x,modulus=p).factor_list()[1]))
for y in [a**3-x*(a+a*a+a**3),a**3-x*(1+a),x-2,t]+u:
 print(s.resultant(f,y,x))
for p,pairs in [(3,[(19,-1),(19,2),(103,-47)]),(5,[(61,-21),(61,22),(181,-62)])]:
 rows=[]
 for l,h in pairs:
  assert val(f,h,l)==0
  g=int(s.primitive_root(l))
  rows.append([next(j for j in range(p) if pow(val(y,h,l),(l-1)//p,l)==pow(g,j*((l-1)//p),l)) for y in u])
 print(p,rows)
 assert s.Matrix(rows).det()%p
for q,b,h,rvec in [(609361,16770,19,[4,7,7]),(392281,249643,13,[7,1,14])]:
 assert s.isprime(q) and val(f,b,q)==0 and s.is_primitive_root(h,q)
 assert all(pow(z,(q-1)//2,q)==1 for z in [-1,val(a,b,q),31,1-4*val(a,b,q)])
 for y,w,r in zip([x,u[2],star(t)],[7,1,1],rvec):
  z=int(s.resultant(G,y,x))%31
  assert pow(z,4,31)==pow(3,2*w,31)
  zq=val(y,b,q)*pow(val(star(y),b,q),-1,q)%q
  assert pow(zq,(q-1)//15,q)==pow(h,r*((q-1)//15),q)
 print(q,rvec)

~~~

## 7. Audit against the pinned path definition

[XXVI.A 10382–10424][path] specifies quadratic steps and reflection fields of odd-prime dihedral witnesses. It requires linear disjointness from a fixed finite Galois avoidance field for all the fields and witnesses. The construction has that stronger common normal-closure disjointness. In the original proof of [R], the two separately imposed Frobenius markers work too: one gives a rotation generator, one an outside reflection, and all sibling fibres are fixed. The separate quadratic and odd Kummer arguments there use the correct coprimalities. The third ramification prime in that proof is an upper bound only. The shared prime in §3 is justified by the quadratic-kernel calculation, not by assuming generic independence of two ray characters.

The path lemma permits increasing avoidance before continuing. This is different from requiring a new witness disjoint from the old witness itself over the current field. The second witness here contains the common quadratic direction after compositum with the intermediate field. No such extra independence is claimed. The optimized statement treats a fixed $D$ and one local cyclotomic demand, and does not prove the same cost with arbitrary additional ramified demands.

For the explicit **untwisted** conductor-31 Weil construction in [Primitive Base §5][P], the rational Coxeter action on $C$ has order 30, characteristic polynomial $\Phi_{30}$ and fifteenth power inversion. The connected torus remains full on finite-index restriction. Over $U$ the Weyl field $UC$ still has degree 30 by disjointness. At 31 the completion kills the entire cyclotomic quotient. On its kernel the torus correction from the finite-unramified character of $C$ is a product of unramified characters, and away from 31 inertia was already trivial. Thus the restricted tuple is finite-unramified. The Coxeter fixed torus is trivial since $\Phi_{30}(1)=1$. In particular the strict ambiguity for this cyclic action vanishes: a cocycle at a generator is removed by the surjective map $1-w$ on the torus. With the rational extension of [P] the outside component condition adds nothing, and real conjugation acts by inversion. This checks the field and action conditions for the direct first-kind situation of [XXVI.A 47321–47366][origin]. It uses the explicit unramified torus correction, not the separate ramified twist in [P].

The [ranks-at-an-origin hypothesis, 47369 onward][rank] still asks for comparison positions and simultaneous identities. Neither the local completion nor the sharp ramification count supplies them. The path here starts from $K$ to prepare $U$. Any further path demanded **after** taking $U$ as initial base has its own avoidance requirements. These distinctions leave the field theorem independent of the conditional manuscript.

[R]: https://github.com/jawest/langlands-atg/blob/afeabac87cefc0901139e958bbe719a30fb68a8d/research/reductive-reciprocity/FIELD-CUT-REFLECTION-THIRTY.md
[T]: https://github.com/jawest/langlands-atg/blob/afeabac87cefc0901139e958bbe719a30fb68a8d/research/reductive-reciprocity/FIELD-CUT-THIRTY.md
[Q]: https://github.com/jawest/langlands-atg/blob/afeabac87cefc0901139e958bbe719a30fb68a8d/research/reductive-reciprocity/FIELD-CUT-QUARTIC-TOWER.md
[P]: https://github.com/jawest/langlands-atg/blob/afeabac87cefc0901139e958bbe719a30fb68a8d/research/reductive-reciprocity/FIELD-CUT-E8-PRIMITIVE-BASE.md
[CF]: https://www.jmilne.org/math/CourseNotes/CFT.pdf
[Kum]: https://www.jmilne.org/math/CourseNotes/FT.pdf
[path]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L10382-L10424
[origin]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L47321-L47366
[rank]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L47369-L47418
