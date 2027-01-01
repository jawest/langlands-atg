# A spare prime, determinant intertwiners and the discrete remainder

Referee report on [Spare Prime](https://github.com/jawest/langlands-atg/blob/d60c9ccc1a990b7b6c2d122690f032fac0ebfdb4/research/reductive-reciprocity/FIELD-CUT-SPARE-PRIME.md) and [Wild Local §§1–2](https://github.com/jawest/langlands-atg/blob/d60c9ccc1a990b7b6c2d122690f032fac0ebfdb4/research/reductive-reciprocity/FIELD-CUT-WILD-LOCAL-REFEREE.md). The references below concern the usual local and automorphic theory. No arithmetic reciprocity conjecture is used.

## Verdict

**Accept on the stated spectral inputs.** Let $D/k$ be a quadratic field extension of nonarchimedean local fields of characteristic zero, $G=U(V)(k)$ for a Hermitian space of dimension $n>0$, $H=SU(V)(k)$, $T=D^1$, $q(a)=a/\bar a$. Let $\pi$ be irreducible tempered, with parameter on the extension field
$$
 \phi=\bigoplus_{\alpha}\alpha^{\oplus d_\alpha},\qquad
 \alpha|_{k^\times}=\omega_{D/k}^{n-1}
$$
for distinct unitary characters, with trivial Deligne action. Use the finite local LLC and the quasi-split generic multiplicity input specified below. Then $\pi|_H$ is a finite sum of **exactly** $|X|$ inequivalent irreducibles, each once, where
$$
 X=\{x\in\widehat T:\alpha\mapsto\alpha(x\circ q)
                   \text{ preserves the labelled multiplicity list }(d_\alpha,f_\alpha)\}.
$$
Here $f_\alpha$ is the bit on an orthogonal reflection in that multiplicity space. There is no claim about the number of automorphic copies downstairs or about similitudes. The obstruction at a fixed global field remains possible.

Two reductions make this assertion less sensitive to the literature than the original presentation.

1. At infinity choose **any** member of each real quasi-split tempered packet and debit its actual sign at the compensating finite place. No surjectivity of a real enhancement map is necessary. One may even allow an unspecified product of real signs on each orbit.
2. Local induction strips off every pair of identical lines. With local compatibility of induction, the only possible need for a global spectrum is at a dyadic place for **distinct** lines, a two-generator noncyclic 2-group acting freely and at least two orbits with different bits. This requires dimension at least eight. An odd discrete multiplicity in a carefully specified global construction suffices.

## 1. The commutator before using packets

Diagonalizing the form makes $\det:G\to T$ onto. Scalar matrices give $G/ZH=T/T^n$, finite by the logarithm on a deep subgroup. For the moment define $X$ by actual self-equivalence under determinant twist. The central character gives $x^n=1$. In a unitary realization the bounded $H$-commutant decomposes under this finite quotient into the one-dimensional lines $\mathbf C A_x$ for $x\in X$, by Schur. Use
$$
 \pi(g)A_x\pi(g)^{-1}=x(\det g)A_x,\qquad
 A_x A_y=B(x,y)A_y A_x.
$$
The $A_x$ may be chosen unitary. Products belong to the product lines, so $B$ is alternating and bimultiplicative. The center has basis indexed by $\mathrm{rad}B$. The commutant is a finite-dimensional star algebra, and $G$ permutes its minimal central projections transitively by irreducibility. Thus the number of constituents is $|\mathrm{rad}B|$ and their common multiplicity squared is $|X|/|\mathrm{rad}B|$. Smooth and unitary counts agree. Adjoining a small open scalar subgroup in the central kernel to an open subgroup of $H$ gives an open subgroup of $G$ by the local power map. Hence smooth vectors agree and admissibility passes down. Averaging dense invariant smooth subspaces over compact opens recovers their whole fixed spaces by finite dimensionality.

The sign bound in Wild Local is valid. In a diagonal basis let $\theta$ conjugate entries. The MVW assertion $\pi^\theta\simeq\pi^\vee$ also follows from characters in characteristic zero. For regular semisimple $g$, $D[g]$ is étale of degree $n$ and $V$ is its rank-one module. Adjoint induces $\tau$ extending conjugation, $\tau(g)=g^{-1}$. In a generator trace duality gives the form $\mathrm{Tr}_{D[g]/D}(c x\tau(y))$ with $\tau(c)=c$. Thus $\tau$ acts antiunitarily, and composing with coordinate conjugation gives an isometry conjugating $\theta(g)$ to $g^{-1}$. Apply Harish-Chandra's locally integrable character theorem and character independence, or [Prasad §3](https://arxiv.org/pdf/1705.03262#page=4). The corresponding **bilinear** transpose exchanges the $x$ and $x^{-1}$ lines, since $\det\theta(g)=(\det g)^{-1}$. It preserves the smooth dual by the open kernel of the twisting character. Reversing products gives
$$
 B(x,y)=B(x^{-1},y^{-1})^{-1}=B(x,y)^{-1}.
$$
A Hermitian adjoint would also conjugate scalars and would give no bound. Consequently $B$ factors through $X/X^2$ and we may test pairs in the Sylow 2-subgroup. At odd residue characteristic the kernel of reduction in $T$ is pro-odd and the residue image cyclic, so that subgroup is cyclic. In odd dimension it is trivial. These cases require no packet theorem.

A test of the elements of order two does **not** suffice. On $C_4\times C_2$ the form $(-1)^{ad-bc}$ on $(a,b),(c,d)$ is trivial on pairs from the two-torsion but nontrivial on the standard generators. This is exactly the gap a simultaneous order-preserving lift must bridge. Compare [Adler–Prasad §§6–7](https://arxiv.org/pdf/1806.03635#page=8). Their similitude example does not contradict the present conclusion.

## 2. What the local signs say

Use [Chen–Zou, Local Langlands correspondence for unitary groups via theta lifts, §§2.3–2.5, Theorem 2.5.1(2),(5),(6),(9)](https://arxiv.org/pdf/2008.01771#page=5), [Propositions 7.2.3 and 7.3.1](https://arxiv.org/pdf/2008.01771#page=31). Their §2.1 permits residue characteristic two. The odd case also appears as Theorem 2.5.5 and was disposed of above. For good parity the centralizer on the multiplicity spaces is $\prod_\alpha O(d_\alpha,\mathbf C)$. The scalar $-I$ maps to $(d_\alpha\bmod2)_\alpha$ in the determinant components. The pure-space test is
$$
 \epsilon(V)=(-1)^{\sum_\alpha d_\alpha f_\alpha}.
$$
In even dimension positive is hyperbolic. In particular an even repeated line can have bit one on the hyperbolic space. Replacing the displayed sum by the unweighted sum would obstruct the proof falsely.

The twist carries the enhancement under the evident permutation, by (9), hence the asserted description of $X$. No nonidentity twist fixes a single line, by Hilbert 90. If $P\le X$ is any nontrivial 2-group then every orbit has size $|P|$, with constant multiplicity and constant bit. Both the dimension and the exponent in the scalar test are even. The representation is necessarily on the quasi-split group. This is where good parity and the actual **representation** stabilizer enter.

Choose a single global Whittaker datum on the hyperbolic auxiliary group and read the given local representation in its localization, transporting by an isometry. There is no prescription of unrelated local data. For example use a global additive character and a trace-zero element in the convention of local §2.3. In even dimension changing datum multiplies the label on a component by $(-1)^{\dim\phi^a}$ in the notation of Proposition 7.3.1, flipping every individual line bit. This preserves constancy on orbits. It need not preserve the value one meant to copy at another place. All bits below are in the chosen global normalization.

## 3. Arithmetic check

Let $k$ be dyadic. Choose a monic degree $[k:\mathbf Q_2]$ polynomial by rational approximation, close to a defining polynomial at 2 and to products of distinct linear factors at 3 and over the reals. Use Krasner and stability of simple roots, with no demand for distinct residues modulo 3. The field $F$ is totally real with **only one dyadic place** $v$, completion $k$, and a place $r$ of completion $\mathbf Q_3$. Prescribe a totally negative radicand in the class of $D$ at $v$ and of odd valuation at $r$. The resulting CM extension $E/F$ has a further unramified inert place $w$ by Chebotarev. Write $\mathcal T=U_{E/F}(1)$, $C=\mathcal T(F)\backslash\mathcal T(\mathbf A_F)$. This is compact, also seen via the idèle class quotient by the base classes using $q$.

For $m=2^a$ and any finite set $S$ missing $r$ the natural map
$$
 \prod_{j\in S}\mathcal T(F_j)/\mathcal T(F_j)^m\longrightarrow C/C^m
$$
is injective. Indeed a kernel element gives a rational $t$ locally an $m$th power off $S$. The Kummer cocycle of a geometric root has values in a cyclic module with action $\rho=\chi_{\rm cyc}\omega_{E/F}\bmod m$. In a finite quotient recording the cocycle and action, any element of $\ker\rho$ is conjugate to a Frobenius away from $S$ and the ramified set. The local coboundary vanishes on this Frobenius, hence on the element by the cocycle law. Thus the cocycle inflates from the action image. At $r$ the image contains $-1$ by quadratic inertia and $3$ up to sign by arithmetic Frobenius. For $a\ge3$, $v_2((-3)^{2^j}-1)=j+2$ by successive squaring, so $-3$ generates the units equal to one modulo four. The smaller moduli are immediate. The decomposition group therefore surjects onto the action image. Its one local coboundary at $r$ is a coboundary on the full image. Dividing by a rational root now proves injectivity. This checks [Spare Prime lines 9–24](https://github.com/jawest/langlands-atg/blob/d60c9ccc1a990b7b6c2d122690f032fac0ebfdb4/research/reductive-reciprocity/FIELD-CUT-SPARE-PRIME.md#L9-L24) in full.

Take $S=\{v,w\}$. The source is finite, and the quotient Hausdorff since the image of the power map is compact. For each cyclic direct factor of $P$ separately use **its own order** $m$, extending the chosen generator at $v$ and the trivial character at $w$ from this finite subgroup by Pontryagin duality. The exponent upstairs divides $m$ and restriction gives equality. The resulting homomorphism $P\to\widehat C$ splits restriction on $P$. Extending generators only in the largest exponent quotient would not by itself bound the orders of smaller generators. At infinity the extensions are trivial by connectedness. Ramification at $r$ is allowed.

## 4. A globalization insensitive to real packet labels

Let $\widetilde P$ be the lifted group. First extend $\omega_{E/F}$ from the base idèle class group to a unitary character $\beta$ of the extension idèle class group. The inclusion is injective by intersection with principal idèles and closed by compactness of the norm-one class groups and squaring on the modulus. Use character extension for locally compact abelian groups. The conditions $\beta|_{\mathbf A_F^\times}=\omega_{E/F}$ and $\beta^c=\beta^{-1}$ are compatible because the quadratic character kills norms. In the ordinary untwisted base-change convention a line has Asai plus equal to its restriction by transfer and Asai minus equal to that restriction times $\omega_{E/F}$. Thus each such line has conjugate-symplectic sign, as required in even dimension. See [Mok §2.5, (2.5.9) and Theorem 2.5.4](https://arxiv.org/pdf/1206.0882#page=35).

Index by $i$ the copies of local $P$-orbits, using $d_\alpha$ copies per orbit. Pick one representative per copy at $v$ and a **different** good-sign character for each $i$ at $w$. There are infinitely many by the norm-one logarithm. Relative to $\beta$ each prescribed ratio is trivial on the full local base group, hence factors continuously through $q$. The local norm-one product at $v,w$ embeds compactly in $C$ since a rational element equal to one outside the list is one. Extend the two ratios jointly and multiply $\beta$ by the pullback. This gives $\beta_i$, without an order requirement. Use the global list
$$
 \{\beta_i(\widetilde x\circ q):i,\ x\in P\}.
$$
Different $i$ are distinguished at $w$, different $x$ at $v$. Thus all global lines are distinct. This is a generic elliptic global parameter. Its localizations are bounded, including at infinity. The word generic here means that all Arthur lengths are one.

**The product label.** Work with individual global coordinate reflections before quotienting by the scalar. At $v$ the reflection at $(i,x)$ acts by a reflection in the relevant multiplicity space, hence gives $(-1)^{f_i}$, even when other copies merge. At $w$ precisely the $|P|$ coordinates of copy $i$ collapse. Each coordinate reflection still has determinant minus one. At every other finite place choose the trivial-label member, using the spherical one almost everywhere. At split places use the unique GL representation.

At each real place take any member on the quasi-split form. Since the lifted twists are trivial there, all indices of a given $i$ have the same real line. The corresponding reflections are conjugate in the orthogonal multiplicity group, so any packet character takes the same sign on them. This remains true if distinct $i$ merge as well. Write $(-1)^{e_i}$ for the product of these real signs. At $w$ assign
$$
                f_{w,i}=f_i+e_i\pmod 2.
$$
Relevance holds since $\sum_i |P| f_{w,i}$ is even. Each global generator now has sign product one, hence so does every component, with the scalar relation respected. This avoids an unnecessary real generic-packet choice in [Spare Prime line 32](https://github.com/jawest/langlands-atg/blob/d60c9ccc1a990b7b6c2d122690f032fac0ebfdb4/research/reductive-reciprocity/FIELD-CUT-SPARE-PRIME.md#L32). With trivial real labels the original rule is recovered. Repeated infinity data are forced inside each orbit. Requiring regular infinity would destroy this construction.

**Sources and scope.** The exact input is [Chen–Zou, JEMS 27 (2025), Theorem 2.1 and §§2.2–2.3, pp. 4777–80](https://ems.press/content/serial-article-files/51452?nt=1#page=9). Theorem 2.1 specifies a full near-equivalence space. Equation (2.5) and Kottwitz compatibility give the enhancement convention, Remark 2.4 gives split LLC, Remark 2.5 gives the unramified label, and Theorem 2.6 with Remark 2.7(1) gives the trivial product rule with multiplicity one. For the quasi-split formulation compare [Mok Theorem 2.5.1(a),(b)](https://arxiv.org/pdf/1206.0882#page=32) and [Theorem 2.5.2, (2.5.7)–(2.5.8), Remark 2.5.3](https://arxiv.org/pdf/1206.0882#page=35), taking $\kappa=+1,\chi_+=1$. The generic epsilon character is trivial. Injectivity of the real labelling is sufficient, and surjectivity in Mok's finite-place clause must not be imported to infinity. Nonemptiness of the real tempered packet on the quasi-split form is the ordinary real LLC input. The global assertion does not require regularity or algebraicity at infinity. Near equivalence here includes every equivalent discrete copy, so one copy in the formula is one in the whole discrete spectrum.

The global paper explicitly credits Mok for the quasi-split case and discusses the LIR and twisted weighted fundamental lemma on [p. 4771](https://ems.press/content/serial-article-files/51452?nt=1#page=3). The two statements are not independent foundations. The local paper likewise states its reliance on the quasi-split result in Theorem 2.5.3 and Remark 2.5.4. This report takes these results with their foundations as inputs. The [weighted fundamental lemma preprint](https://arxiv.org/abs/2611.26750) is not an additional proof checked here. No nonsplit global inner-form classification, special-unitary LLC, or global assertion for longer Arthur blocks is used.

## 5. Extracting the local sign

Each lifted twist preserves the tensor. At $v$ this is by choice, at $w$ and infinity by triviality, at the other nonsplit finite places by twist compatibility on the trivial enhancement, and at split places by permutation of the GL list. The local commutators away from $v$ vanish for an especially simple reason. All other nonsplit finite places have odd residue characteristic, including $r$, hence the image of $\widetilde P$ in the local character group is cyclic. At split places the tempered GL principal series has a unique Whittaker line. Intertwiners preserve it on the functional side since the twist kills the unipotent, forcing scalar commutator one. The same Whittaker argument works for the original nonsplit generic choices by local Theorem 2.5.1(6) and [Matringe–Trias Theorem 4.1](https://arxiv.org/pdf/2209.15353#page=6). There is no need for a global Whittaker functional on the selected tensor.

Write $R(g)$ for right translation and $M_x$ for multiplication by $\widetilde x(\det g')$ at the automorphic variable $g'$. Then $R(g)M_xR(g)^{-1}=\widetilde x(\det g)M_x$. The multipliers commute and preserve the discrete isotypic space. They preserve a fixed central character as well since $|P|\mid n$. On one copy they are proportional to the tensor intertwiners by Schur. At almost all finite places normalize by fixing a spherical vector, possible since the twist is trivial on the compact there. This gives genuine restricted tensor products and their commutator is the single scalar $B_v(x,y)$. It is one.

In fact if this tensor occurs with any **odd finite multiplicity** $b$, write the multiplier as the tensor intertwiner times a matrix on the multiplicity space by Schur. The two matrices then commute up to $B_v^{-1}$. Taking determinants gives $B_v^b=1$, enough by §1. Mere occurrence would not suffice, since two opposite projective commutators can cancel on a two-dimensional multiplicity space. Testing one pair at a time suffices.

## 6. A local reduction before invoking the global theorem

Fix a pair generating a noncyclic 2-group $P\le X$. Keep one copy of each odd-multiplicity line, with its bit, to form $\phi_0,\eta_0$. Its dimension $n_0$ is even and its scalar sign positive by freeness. Use the quasi-split member $\pi_0$ so labelled, or the trivial rank-zero object. Both multiplicities and the bits on the retained list are $P$-invariant. On $\mathrm{GL}_{(n-n_0)/2}(D)$ take the normalized principal series $\tau$ with each $\alpha$ repeated $\lfloor d_\alpha/2\rfloor$ times. Omit a zero block. This is irreducible tempered and generic by the unitary GL principal series theorem (equivalently the singleton segment criterion in [Zelevinsky, Induced representations II, Theorem 4.2](https://www.numdam.org/article/ASENS_1980_4_13_2_165_0.pdf)). Ratios of unitary characters cannot be the norm or its inverse.

On the Levi, determinant on the GL block is $q\circ\det$. Consequently $\tau$ is fixed by the corresponding twists, with commuting intertwiners by Whittaker uniqueness. By induction in stages and [Chen–Zou Theorem 2.5.1(7)](https://arxiv.org/pdf/2008.01771#page=6),
$$
 I=\mathrm{Ind}(\tau\boxtimes\pi_0)
$$
contains $\pi$ exactly once. Indeed insert the characters one at a time as GL blocks of size one. At every stage the constituents have precisely the extending enhancements, and a final enhancement determines its unique restriction at every earlier stage. The scalar condition is unchanged by the pairs. This proves the multiplicity assertion even for a reducible induction. Use compatible data down the Witt tower.

If $A_x^M$ denotes the tensor of the Levi intertwiners, the map on normalized inducing functions is
$$
                 f(g)\longmapsto x(\det g) A_x^M f(g).
$$
The Levi conjugation equation verifies covariance directly. Its commutator is the Levi commutator. Since $\pi$ is fixed by the twists and occurs once, the operators preserve its summand. We obtain the exact reduction
$$
                 B_\pi|_P=B_{\pi_0}|_P .
$$
In particular all-even multiplicities need no global spectrum. If all remaining bits agree, one of the two Whittaker data makes them zero by local Proposition 7.3.1. Whittaker uniqueness again suffices. These deductions use local LLC including induction, without the global formula.

Thus a genuinely smaller sufficient **global** input is odd multiplicity for the construction of §§3–5 only when the target list is discrete, consists of distinct good-sign lines and has at least two differently labelled free orbits of a two-generator noncyclic 2-group. The dimension is at least $2|P|\ge8$. This also proves the assertion below dimension eight using only the local inputs. I do not have a purely local argument for the remaining discrete case. Neither duality nor normalization on a Whittaker line supplies one for a member nongeneric for both data.

**Stress tests.** Over $k=\mathbf Q_2$, $D=\mathbf Q_2(i)$, the compact group $T$ is $C_4\times\mathbf Z_2$. Indeed reduction is trivial, torsion is $\mu_4$ (an eighth root would have degree four), and logarithm gives rank one on a deep subgroup. Apply the structure theorem for finitely generated abelian pro-2 groups. Its dual contains $C_4\times C_8$. Fix one good-sign line by extending $\omega_{D/k}$ from $k^\times$, and translate by the finite slice via $q$. For $P=C_2\times C_2$ in that slice take $P$ and $(0,1)+P$ with bits zero and one respectively. The stabilizer is exactly $P$, because it must preserve the first orbit. All lines occur once. This gives the dimension-eight residual test and has no generic member with that label for either datum. Replacing $P$ by $C_4\times C_2$ gives the order-sensitive dimension-sixteen test. In contrast, forgetting the bits on two orbits exchanged by a translation can enlarge the stabilizer. For instance take the two cosets of $C_2\times C_2$ in $C_4\times C_2$ with different bits. The unlabelled stabilizer has order eight and the actual one order four.

### Executed finite controls

Python 3. The three output triples (dimension, stabilizer size, residual dimension) were $(16,8,16),(40,8,8),(32,8,0)$. The sign loop checks every possible vector of real product bits for those copies. The first loop is only a low-exponent control on the general valuation proof. No finite calculation certifies a global spectral theorem.

~~~python
from itertools import product
for a in range(1,13):
 m=2**a
 assert {s*pow(3,j,m)%m for j in range(m) for s in (-1,1)}==set(range(1,m,2))
# T dual finite slice C4 x C8; P=C4 x C2
T=list(product(range(4),range(8)))
P=[x for x in T if x[1]%4==0]
def add(x,y):return ((x[0]+y[0])%4,(x[1]+y[1])%8)
def stab(f):
 return {p for p in T if all(f.get(add(x,p))==f[x] for x in f)}
for d in [(1,1),(2,3),(2,2)]:
 f={add((0,j),p):(d[j],j) for j in range(2) for p in P}
 assert stab(f)==set(P)
 assert sum(m*b for m,b in f.values())%2==0
 for e in product(range(2),repeat=sum(d)):
  signs=[j for j in range(2) for _ in range(d[j])]
  w=[a^b for a,b in zip(signs,e)]
  assert not sum(len(P)*b for b in w)%2
  assert all(a^b^c==0 for a,b,c in zip(signs,e,w))
 print(sum(d)*len(P),len(stab(f)),sum(m%2 for m,b in f.values()))
# A repeated pair alone can have nontrivial bit without changing relevance
assert (2*1)%2==0
# C4 x C2: commutator on order-two elements misses the mixed pair
def form(x,y):return (x[0]*y[1]-x[1]*y[0])%2
Q=list(product([0,2],range(2)))
assert not any(form(x,y) for x in Q for y in Q)
assert form((1,0),(0,1))==1
~~~
