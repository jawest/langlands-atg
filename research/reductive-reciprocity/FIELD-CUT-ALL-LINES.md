# Restricting tempered unitary packets built from arbitrary lines

## Result and inputs

Let $D/k$ be a quadratic extension of nonarchimedean local fields of characteristic zero, $c$ its involution, $V$ a Hermitian space of dimension $n$, and $G=U(V)(k)$, $H=SU(V)(k)$. Put $T_v=D^1$, $q(z)=z/c(z)$, and $\alpha^*=(\alpha^c)^{-1}$.

**Theorem (on the packet inputs below).** Suppose the tempered base parameter of $\pi$ on $G$ is a direct sum of unitary characters of $D^\times$, with trivial Deligne $\mathrm{SL}_2$. Allow all repetitions compatible with the parameter and every relevant enhancement. Then $\pi|_H$ is multiplicity-free, with exactly
$$
 |X|,\qquad X=\{x\in\widehat T_v:\pi\otimes(x\circ\det)\simeq\pi\}
$$
inequivalent constituents. To compute $X$, translate the multiset by $xq=x\circ q$ and require preservation also of the enhancement on the good lines. No choice of orientation on the other pairs enters the answer.

This extends [One spare prime](https://github.com/jawest/langlands-atg/blob/f7f56de2ff20aa5fae7c7efa1cfd872cc0d98454/research/reductive-reciprocity/FIELD-CUT-SPARE-PRIME.md). The new case is a twist orbit **containing both halves** of a non-self-dual pair an odd number of times each. We construct a cuspidal degree-two block with the required internal twist. The arithmetic uses the Hasse norm theorem twice, once in its stronger form with a single possible exceptional place supplied by reciprocity. The field is auxiliary and free to vary.

Here is the dependence on representation theory.

* Use [Chen–Zou, local, §§2.3–2.5, Theorem 2.5.1(2),(5)–(7),(9), Theorem 2.5.3 and Remark 2.5.4](https://arxiv.org/pdf/2008.01771#page=5) in compatible Whittaker normalization. We need the actual direct sum in (7) for a **single** discrete-series factor, the pure-space scalar test, generic uniqueness, and unchanged transported labels under determinant twists. We need these in even ranks only. The split conventions are ordinary GL. We use the standard irreducibility and genericity of unitary principal series of GL over a nonarchimedean field (the segment criterion in [Zelevinsky, Theorem 4.2](https://doi.org/10.24033/asens.1379), and Whittaker heredity and uniqueness).
* Use the quasi-split generic elliptic multiplicity formula with the same local labels, including spherical normalization, as stated in [Chen–Zou, JEMS 27, pp. 4778–80, §2.3, Remark 2.5, Theorem 2.6 and Remark 2.7(1)](https://ems.press/content/serial-article-files/51452?nt=1#page=10), relying on [Mok](https://arxiv.org/pdf/1206.0882) and the foundations discussed in the former article. This is an explicit input throughout, including for singular infinity types. Generic here means all Arthur lengths one. The selected local member can be nongeneric. We need one copy in the discrete spectrum for a tensor with trivial product label in the specified near-equivalence class, and Whittaker uniqueness elsewhere.
* Use quadratic automorphic induction of unitary Hecke characters with local compatibility. See [Henniart, Théorèmes 2–5, §§1.12–1.14 and §3.7 final remark](https://numdam.org/item/10.24033/bsmf.2622.pdf#page=6). In particular the base change is the sum of the two conjugates, so a noninvariant character gives a cusp (a sum of two GL-one descents would have invariant individual base changes). We use ordinary class field theory, including compatibility of idèle inclusion with transfer. No special-unitary correspondence, general inner-form global formula, or conjectural arithmetic reciprocity is required.

## 1. The reduction that preserves the commutator

We recall the short argument of [Wild determinant twists, §1](https://github.com/jawest/langlands-atg/blob/f7f56de2ff20aa5fae7c7efa1cfd872cc0d98454/research/reductive-reciprocity/FIELD-CUT-WILD-LOCAL-REFEREE.md). The determinant maps onto $T_v$ by a diagonal basis. Modulo the center and $H$ we get the finite group $T_v/T_v^n$ by local logarithms. Conjugation by this quotient decomposes the bounded $H$-commutant into one-dimensional intertwiner lines indexed by $X$, by Schur. Unit generators have scalar commutators $B(x,y)$ forming an alternating bicharacter. Commutativity gives the asserted count by decomposition of the finite-dimensional commutative star algebra. Smooth restriction gives the same answer since adjoining small central subgroups to compact open subgroups of $H$ gives open subgroups of $G$ and the central character is smooth.

Coordinate conjugation $\theta$ in this basis gives $\pi^\theta\simeq\pi^\vee$ by [MVW duality, see Prasad §3](https://arxiv.org/pdf/1705.03262#page=4). Transposition in the resulting invariant bilinear pairing between $\pi$ and $\pi^\theta$ reverses multiplication and takes the $x$ line to the inverse line since $\det\theta(g)=(\det g)^{-1}$. Thus $B(x,y)=B(x^{-1},y^{-1})^{-1}=B(x,y)^{-1}$. Only $P=X_{(2)}$ matters. For odd $n$ it is trivial by scalars. At odd residue characteristic it is cyclic by reduction in $D$ with pro-odd kernel. Hence assume dyadic $k$ and nontrivial $P$, so $n$ is even.

Write $\omega=\omega_{D/k}$. Self-duality under star means triviality on norms, so the restriction to $k^\times$ is either $\omega$ (good) or $1$ (wrong). Good lines have orthogonal multiplicity spaces and enhancement bits $f_\alpha$. Wrong lines have even multiplicity with symplectic centralizer. Distinct star pairs have equal multiplicity and general linear centralizer. These last two centralizers are connected. Translation by $P$ commutes with star and acts freely on individual lines by Hilbert 90. Good bits and multiplicities are constant along each orbit by the twisting theorem. The relevance sign $(-1)^{\sum_{\rm good} d_\alpha f_\alpha}$ is therefore positive. The only space requiring work is hyperbolic.

If there are no good lines, the packet member is Whittaker generic and all self-intertwiners commute by their action on the unique Whittaker functional line. Otherwise retain every good line. Remove the following hyperbolic summands in a $P$-stable orientation.

1. For a wrong orbit take half the copies of every line.
2. For two distinct orbits exchanged by star take all copies of one orbit.
3. In a star-stable orbit of distinct pairs of common multiplicity $d$, take $\lfloor d/2\rfloor$ copies of every line.

In each instruction the selected multiset $A$ removes $A+A^*$. The remainder has the good lines and one copy of each surviving star-stable orbit of distinct pairs. Its rank is positive and even. Call its member with unchanged bits $\pi_0$. It is fixed by $P$. The original representation is the normalized induction of $\tau_A\boxtimes\pi_0$, where $\tau_A$ is the GL principal series of the selected lines. Indeed insert one GL-one factor at a time. Each insertion leaves the component group unchanged, hence gives exactly one summand with multiplicity one by (7). Induction in stages gives the claim. This also handles arbitrary unramified phases, for which prescribing an exact global character could fail.

On the Levi a determinant twist is $(xq)\circ\det$ on GL and the original determinant twist on the smaller group. The GL self-intertwiners commute by Whittaker uniqueness. Inducing the tensor intertwiners gives precisely the smaller commutator on $P$. In the function model the additional twist identification multiplies by $x(\det g)$ or its inverse according to the convention, which commutes with the pointwise operators and is multiplicative in $x$. Thus we may work with $\pi_0$ without any claim that its full stabilizer is still $P$.

In each remaining nongood orbit choose $\alpha$. There is a unique $b\in P$ with $\alpha^*=\alpha(bq)$, and $b$ has order two. Equivalently
$$
 bq=(\alpha|_{k^\times}\circ N_{D/k})^{-1}.
$$
In particular $\alpha|_{k^\times}$ is quadratic by restriction back to $k^\times$. The unordered pairs form a transitive $P/\langle b\rangle$-set. A free orbit of global degree-two blocks would give **two** copies per line. The remedy below works even for $b\in P^2$.

## 2. The two torus constructions

Choose totally real $F$ with completion $k$ at $v$ and a degree-one place $r$ over 3. Approximate a primitive polynomial at 2, a polynomial with distinct real roots at infinity and a completely split separable polynomial at 3, all monic of degree $[k:\mathbf Q_2]$. Krasner and local irreducibility at 2 suffice. Choose CM $E/F$ giving $D$ at $v$ and ramified at $r$ by square-class approximation. Choose an unramified inert $w$ away from both. Put $T=U_{E/F}(1)$ and $C=T(\mathbf A_F)/T(F)$, compact by anisotropy.

**Order control.** For $m$ a power of two the map
$$
 T_v/T_v^m\times T_w/T_w^m\longrightarrow C/C^m
$$
is injective. Indeed for a rational torus point locally divisible by $m$ away from $v,w$, its Kummer cocycle descends to the action image on $T[m]$. On a finite quotient carrying the cocycle, every element of the action kernel is conjugate to an unramified Frobenius outside the list, and the local coboundary is zero there. At $r$ the action is cyclotomic times the quadratic sign, with inertia giving $-1$ and Frobenius giving $\pm3$. These generate all units modulo $m$ since $-3$ generates the units congruent to 1 modulo 4 by successive squaring. A local root there trivializes the descended class. Dividing out this rational root in any adelic power relation proves injectivity. Extend generators of the cyclic factors of $P$ separately by compact abelian duality on $C/C^m$, prescribing triviality at $w$. This gives a homomorphic extension $x\mapsto\widetilde x$ preserving orders and all relations. Put $\widehat x=\widetilde x\circ q$ on the idèle classes of $E$. These twists are trivial at infinity.

Choose a unitary Hecke character $\lambda$ of $E$ restricting to $\omega_{E/F}$ on the base idèles. The inclusion of idèle classes is injective and closed by compactness of modulus-one classes and squaring of modulus, so character extension applies. Then $\lambda^c=\lambda^{-1}$. Good representatives at $v,w$ can be prescribed simultaneously by multiplying $\lambda$ by characters pulled back along $q$, since $T_v\times T_w$ embeds compactly in $C$.

**Interchange lemma.** Choose a totally real quadratic $F'/F$ with $F'_v=D$ and $w$ split by weak approximation. Set $L=EF'$, $\sigma$ the involution over $E$, and extend $c$ to fix $F'$. Given $\alpha,b$ as at the end of §1 and **any** good line $\rho$ at $w$, there exists a unitary Hecke character $\chi$ of $L$ satisfying
$$
 \chi|_{\mathbf A_{F'}^\times}=\omega_{L/F'},\qquad
 \chi^\sigma/\chi=\widehat b\circ N_{L/E},\qquad
 \chi_v=(\alpha,\alpha^*),\quad \chi_w=(\rho,\rho).
$$
The last two pairs use the two places over the respective places of $E$. One $F'$ works for all orbits.

**Proof.** Let $C'=T(\mathbf A_{F'})/T(F')$, also compact, and let $N:C'\to C$ be the relative norm. First solve
$$
 \psi^\sigma/\psi=\widetilde b\circ N
 \quad\text{on } C'.
$$
Every fixed class in $C'$ comes from $C$. Indeed for a representative $y$, the rational cocycle $\sigma y/y$ in $T(F')$ is locally a coboundary. Its image under inflation into $H^1(F,T)=F^\times/N_{E/F}E^\times$ is everywhere locally trivial, hence zero by the cyclic Hasse norm theorem. Inflation is injective, so adjust $y$ by a rational point to be invariant. On diagonal classes $N$ is squaring, so the right side kills all fixed classes. It therefore defines a continuous character of the compact image $(\sigma-1)C'$ via $\sigma y/y\mapsto\widetilde b(Ny)$. Extend to $C'$.

We must adjust this solution by an invariant character. Identify $L_v=D\times D$ by $e\otimes f\mapsto(ef,e c(f))$ for $e\in E_v,f\in F'_v$. Here $\sigma$ swaps and $c$ swaps and conjugates. Thus $T(F'_v)$ has coordinates $(z,c(z)^{-1})$ and identifies with $D^\times$, with $\sigma z=c(z)^{-1}$. The local torus norm is $q(z)$, and the image of $\sigma-1$ is $N_{D/k}D^\times$. At $w$ the two copies of $T_w$ are exchanged. The natural map
$$
 (D^\times/N_{D/k}D^\times)\times T_w
 \longrightarrow C'/(\sigma-1)C'
 \tag{1}
$$
is a closed embedding, where the second coordinate uses the product quotient at $w$.

For injectivity take a tuple $u$ supported there equal to $t\,\sigma y/y$ with $t\in T(F')$ rational. Its norm is rational and 1 away from the list, hence 1 everywhere. The $w$ product is therefore 1. Now $t$ defines a cocycle in $H^1(\langle\sigma\rangle,T(F'))$, locally trivial off $v$ since the product-one pair at $w$ is a coboundary. Inflate as above. The product formula for the quadratic norm characters forces triviality at $v$ too, and local inflation is injective. Thus $u_v$ is a local coboundary. The first source factor is compact since it is an extension of $D^1$ by $k^\times/N_{D/k}D^\times$ of order two. This compactness is essential since $D^\times$ itself is noncompact.

Set $\delta=\alpha/\lambda_v$. The desired local $\psi_v$ in the first coordinate is $\delta$, since $q_{L/F'}(z_1,z_2)$ has first coordinate $z_1/c(z_2)$. Its difference under $\sigma$ is $\delta^*/\delta=bq$. At $w$ take the identical pair of characters factoring $\rho/\lambda_w$ through $q$. These satisfy the local difference equations. Their ratios to the first solution are invariant and so descend to the source of (1). Extend across (1) and multiply into $\psi$. Then
$$
 \chi=(\lambda\circ N_{L/E})(\psi\circ q_{L/F'})
$$
has all asserted properties by norm compatibility and quadratic base change of $\omega_{E/F}$. This proves the lemma.

**Boundary tests.** Omitting the finite kernel of $D^\times/N D^\times\to D^1$ would lose control of the restriction to $k^\times$. With two designated places where $F'$ locally equals $E$, the analogous injection can actually fail. The quaternion algebra ramified precisely at those two places splits over both quadratic fields by the invariant formula. Its class lies in $F^\times/N E^\times$ by the relative Brauer group description and dies on $F'$, hence comes by inflation from a rational cocycle as above. Cancel its local coboundaries everywhere else to obtain a nonzero kernel tuple (at almost all unramified places a unit solution suffices, by the unramified norm theorem or Lang's theorem for the integral torus). Thus one cannot freely correct both signs by invariant characters. The split choice for $F'$ at the compensating place avoids this issue. The class field facts used here are the cyclic algebra description, local invariant formula and Brauer exact sequence, see [Milne, Class Field Theory, chapters III–IV and VIII](https://www.jmilne.org/math/CourseNotes/CFT.pdf).

## 3. Cuspidality, parity and global counting

For a surviving distinct-pair orbit take $\Pi=\mathrm{AI}_{L/E}\chi$. This is cuspidal because the two inducing characters already differ at $v$. It is conjugate self-dual by the restriction to $F'$ and is fixed by $\widehat b$ by the difference equation. The stabilizer among the extended twists is **exactly** $\langle b\rangle$ by restriction to the two distinct lines at $v$. At $w$ we get $\rho\oplus\rho$ as parameter, a tempered GL principal series. Equality at this one place has no bearing on global cuspidality.

Here is a check of the negative Asai sign required in even rank. In the two coset basis for $\mathrm{Ind}_{W_L}^{W_E}\chi$, the positive tensor induction to $W_F$ preserves the diagonal span of $e_i\otimes e_i$ and the off-diagonal span, using a lift of $c$ in $W_{F'}$. The same permutation acts on both factors, with the extra tensor flip outside $W_E$. The first diagonal line has stabilizer of its index $W_{F'}$ and character $\mathrm{As}^+_{L/F'}\chi=\chi|_{\mathbf A_{F'}^\times}$ by transfer (on the nontrivial coset the tensor flip evaluates $\chi$ on the square of the lift). Thus the diagonal part is
$$
 \mathrm{Ind}_{W_{F'}}^{W_F}\omega_{L/F'}
 =\omega_{E/F}\otimes(1\oplus\omega_{F'/F}).
$$
After the negative twist this contributes exactly one trivial line. On $W_L$ the off-diagonal characters are $\chi/\chi^\sigma$ and its inverse, nontrivial. The off-diagonal span too is monomial, since the two ordered indices are exchanged by $\sigma$ and stabilized individually by an index-two subgroup. Hence its partial $L$-function after twisting is a nontrivial unitary Hecke $L$-function over the stabilizer field, finite and nonzero at 1. This argument can be read on relative Weil groups or just on unramified factors by tensor induction. It proves a simple pole for the partial negative Asai function and none for the positive one. No inference about sign from a repeated local pair is needed. All local parameters are bounded by induction of unitary characters.

For every copy of a good orbit choose one global good character with the prescribed representative at $v$ and take all $P$ translates. For each remaining distinct-pair orbit take the translates of $\Pi$ indexed by $P/\langle b\rangle$. Choose the good characters at $w$ mutually distinct across **all** representatives, including those assigned to the induced blocks. There are infinitely many since $T_w$ is infinite profinite. Within each list distinctness follows at $v$, between lists at $w$. This gives a multiplicity-free generic elliptic global parameter for the hyperbolic group of the reduced rank. Its localization at $v$ has exactly the desired multiplicities. Singular real parameters cause no regularity requirement here. Indeed the interchange equation with a finite-order torus twist forces equal infinity types over paired real embeddings.

Fix a global Whittaker datum, reading the actual $\pi_0$ in that normalization. At $w$ assign the common bit of the corresponding good orbit at $v$ to its collapsed line, of multiplicity $|P|$. Assign zero to the line of each induced orbit, also of multiplicity $2|P/\langle b\rangle|=|P|$. The scalar test is positive. A global degree-one reflection contributes its one bit at both places, including when different representatives collide at $v$, since negating one coordinate has determinant $-1$. A degree-two reflection has trivial component at $v$ by connectedness and determinant $+1$ on the two coordinates at $w$. Take Whittaker members everywhere else, spherical almost everywhere. At split places use the unique GL member. In particular no label correction is attempted at a split GL place, where there is no component sign to change. Nor is unramifiedness imposed at the spare prime.

The product label is trivial on every generator. By the stated generic multiplicity input the tensor occurs exactly once in its discrete near-equivalence class, which contains every equivalent copy. The extended twists preserve the tensor by construction at $v,w$ and by Whittaker uniqueness and permutation of the list elsewhere. Multiplication by the automorphic determinant characters preserves this single copy and commutes there. By Schur these operators agree up to scalars with products of local intertwiners, normalized on spherical vectors almost everywhere. Away from $v,w$ the local commutators are trivial by the Whittaker line, and at $w$ use identities. Thus the commutator at $v$ is trivial on $P$. Section 1 returns this conclusion to the original member and gives the theorem.

## 4. A dyadic stress test

Take $k=\mathbf Q_2$, $D=k(\sqrt5)$ unramified. Then $D^1\simeq\mu_6\times\mathbf Z_2$ by reduction, local logarithms and the absence of fourth roots of unity. Take $P=C_4\times C_2$ dual to the free quotient modulo four and the torsion sign. Let $\gamma$ be the quadratic character for $k(\sqrt{-2})$. It is ramified and $\gamma(-5)=1$ by the dyadic Hilbert symbol (equivalently $-5= -7+2$ with $-7$ a square). Extend $\gamma$ to a unitary $\alpha$ on $D^\times$ by closed subgroup character extension. Then $\gamma N$ is nontrivial since $\gamma\ne 1,\omega$, and trivial on $k^\times$. It factors as $bq$ with $b(-1)=\gamma(N\sqrt5)=1$. Thus $b$ is exactly the nontrivial square in $P$. In particular no homomorphism $P\to C_2$ can detect the interchange. A strategy selecting a half orbit invariant under an index-two complement fails.

Take one such orbit and two disjoint good orbits with different bits (rank 24). The two good orbits can be chosen so their relative translation modulo $P$ has order greater than two, using the unbounded character orders of $\mathbf Z_2$. The stabilizer is exactly $P$ already on the distinct-pair orbit. There are four degree-two blocks and sixteen global lines. Adding two copies of a wrong orbit raises the rank to 40 and tests the local removal of eight GL-one factors. Both restrictions have eight distinct constituents of multiplicity one on the stated inputs.

The following independent finite check verifies the orbit counts, the failure of a complement, and the collapsed determinant signs. It does not test the trace formula.

~~~python
from itertools import product
from collections import Counter
P = list(product(range(4), range(2)))
def add(x,y):
    return ((x[0]+y[0])%4,(x[1]+y[1])%2)
b = (2,0)
assert b == add((1,0),(1,0))
assert all((a*b[0]+d*b[1])%2 == 0 for a,d in product(range(2),repeat=2))
pairs = {frozenset([x,add(x,b)]) for x in P}
assert len(pairs)==4 and Counter(t for s in pairs for t in s)==Counter(P)
assert Counter(t for x in P for t in [x,add(x,b)])==Counter(P+P)
for x in P:
    assert {frozenset(add(t,x) for t in s) for s in pairs}==pairs
columns = [(1,f,f) for f in (0,1) for x in P]+[(2,0,0) for s in pairs]
assert sum(d for d,u,v in columns)==24
assert all((u+d*v)%2==0 for d,u,v in columns)
assert sum(d*v for d,u,v in columns)%2==0
assert 24+2*len(P)==40
~~~

The argument concerns local restriction inside the given unitary group. It supplies neither canonical names for individual special-unitary constituents nor their global automorphic multiplicities. Higher-dimensional irreducible local summands can have internal self-twists already before pairing, and the free action on individual characters used here gives no such generalization.
