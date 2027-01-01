# Saturating the pole: a classical route to the exact quaternion count

**Research draft for independent review.** The [earlier count](QUATERNION-EXACT-FIBRES.md) was conditional on the arithmetic tensor curve. Here is a proposed proof of the **automorphic multiplicities** using classical results only. It does not assume the arithmetic tensor curve, the gln manuscript, or a general Langlands parameterization. It does not independently establish statements about the arithmetic tensor curve's own index set.

**Claim.** In the notation and fields of [the detector construction](QUATERNION-EXACT-FIBRES.md#1-setup-and-the-local-detector), take $n=8^r$, $H=\mathrm{SL}_n/\mu_{n/2}$ over $\mathbf Q$, and detector rank $e$. There are $2^e$ pairwise nonisomorphic fixed-datum locally generic cuspidal representations of H with a common spherical exterior, **each** of total cuspidal multiplicity
$$2^{2r^2-e}.$$
For $r=2$, the fields in [the table](QUATERNION-EXACT-FIBRES.md#6-realize-each-detector-rank) give 256, 128, 64, 32 and 16 copies respectively. No claim about all possible multiplicities for H is intended.

**The idea.** An unknown competing GL cusp need not come with a Galois representation. Base-change it to the solvable field where our known cusp breaks up into distinct characters. The pole of its self Rankin–Selberg product is as large as the degree. Without a regularity argument this can just mean repeated constituents. One complex place excludes repetition. Every constituent must therefore be a character. This puts the unknown cusp in classical monomial territory before comparing any global parameters.

## 1. The ambient counting problem

Write $B=\mathrm{Gal}(L/\mathbf Q)=Q_8^r$. Use the unitary algebraic character $\psi$ of L from [the quaternion construction, §2](QUATERNION-POWER-MULTIPLICITY.md#2-parameters-and-local-square-roots). Its signed angular weights are pairwise distinct, it is unramified at finite places, and $R=\mathrm{Ind}_{W_L}^{W_{\mathbf Q}}\psi$ has determinant one. Use ordinary global Weil groups throughout.

Put
$$
 G=\mathrm{GL}_n\times\mathbf G_m,\quad
 \nu(g,q)=\det(g)q^{-2},\quad J=\ker\nu,\quad
 C=\{(zI,z^{n/2})\},\quad J/C=H.
$$
Count unitary ambient cusps $P'\boxtimes\Omega'$ trivial on C and on both positive real central directions, modulo twists $(P',\Omega')\mapsto(P'\otimes\chi,\Omega'\chi^{-2})$ by idele class characters trivial on positive reals. The first twist is via determinant. Local coincidence at a place means such a twist with a **local** character, not necessarily a localization of a global one.

We use the positive-real-centre restriction argument in [§§3–4 of the rank-eight note](SLN-COMPONENT-AMBIGUITY.md#3-four-orthogonal-cuspidal-copies-unconditionally-on-gln), **only up to** its paragraph “Rigidity of the GL coordinate”. Nothing there uses eight rather than n, with $n/2$ replacing four in C. Here are the specific assertions used:

* Two ambient generic representations locally share the fixed-datum generic constituent on J precisely when they are locally related by a twist along $\nu$. That constituent has multiplicity one by GL Whittaker uniqueness. Use [Labesse–Schwermer, Proposition 4.1.3](https://arxiv.org/pdf/1812.03033#page=8) with the common central action on restriction; equivalently use Clifford theory modulo the ambient centre, where the quotient is finite. In the latter argument **first** equalize the two central characters by extending their ratio on the centre modulo its intersection with J to the quotient by J.
* Distinct global twist orbits give orthogonal restriction spaces by Fourier expansion over the compact norm-one idele class quotient. These spaces exhaust the cusp space: disintegrate modulo the positive centre and induce the invariant orthogonal complement back to the ambient group. A nonzero complement would contain, after induction, an ambient cusp whose continuous translates on the identity fibre all vanish.
* Each contributing orbit supplies exactly one copy of the fixed generic type. The smooth restricted-product decomposition has a unique such constituent by local uniqueness and the spherical choice almost everywhere. The ambient global Whittaker functional on the common unipotent radical does not vanish on restriction. Thus the unique constituent survives; a second embedding from that orbit is impossible.

In particular this is a statement about **embedded copies**, not a count of isomorphism types of restrictions.

## 2. Rigidity without Galois attachment

Let $P$ be the iterated automorphic induction of $\psi$. Consider any ambient cusp locally twist-equivalent everywhere to one of the monomial representatives constructed below. At the real place and almost all finite places its GL coordinate $P'$ is a local scalar twist of $P$; the same proof works under just these two requirements. Indeed the representatives below all agree locally up to twist at these places.

**Base change.** Choose a tower of $3r$ quadratic steps from $\mathbf Q$ to L. Use [Henniart, *Induction automorphe globale pour les corps de nombres*, Theorems 1–5 and §§2.5–2.6](https://numdam.org/item/10.24033/bsmf.2622.pdf#page=5). Base change at each step acts additively on unitary isobaric sums and is compatible with local restriction (Theorem 4). Theorem 5 concerns finite places; for infinity see also [the remark at the end of §3.7](https://numdam.org/item/10.24033/bsmf.2622.pdf#page=17).

By cyclic induction and base change, or by the unramified calculation and strong multiplicity one,
$$
 P_L=\boxplus_{g\in B}\psi^g,\qquad P'_L=\boxplus_{j=1}^{k}\tau_j
$$
with the $\tau_j$ unitary cuspidal. At one complex place of L the parameter for $P'_L$ has n distinct angular characters: restriction from the real place gives those of $P_L$ up to a common character. Consequently no $\tau_j$ repeats. This is the point at which regular infinity weights, rather than an assumption of irreducible Galois attachment, do the work.

**Pole saturation.** Outside a finite set S the local scalar twists cancel:
$$
 L^S(s,P'_L\times(P'_L)^\vee)=
 \prod_{g,h\in B} L^S(s,\psi^g/\psi^h).
$$
The right side has pole order n at one, by the n diagonal terms and Hecke nonvanishing for all other terms. The left side has pole order **at most** k by the classical Rankin–Selberg theorem for unitary cuspidal pairs (Jacquet–Piatetski-Shapiro–Shalika, Mœglin–Waldspurger; see e.g. [Ramakrishnan, §4.2](https://arxiv.org/pdf/math/0007203#page=49) for the inputs). Only a contragredient pair can give a pole at one, at most simple; zeros would only lower the order. Removing finitely many local factors cannot increase it. Thus
$$n\le k\le\sum_j\deg\tau_j=n.$$
All constituents are characters.

**Down the same tower.** At each step the base change of a unitary cusp is a cusp or a pair of distinct conjugate cusps. Starting with one and ending with $2^{3r}$ summands in $3r$ steps forces every vertex to split. For a split vertex either child induces back to the parent by the cyclic fibre theorem: the possible quadratic twisting ambiguity fixes the parent. Following any branch from a bottom character $\eta$ therefore gives $P'$ by iterated induction. In particular we have an actual unitary Weil representation $R'=\mathrm{Ind}_{W_L}^{W_{\mathbf Q}}\eta$ matching the local GL parameters. Its determinant is the central character by local compatibility. There is **no** general solvable descent assertion hidden here.

## 3. Counting ambient orbits by ordinary Weil maps

To such a pair attach
$$
 p'(w)=[\sqrt{\Omega'(w)}\,R'(w)]\in D=\mathrm{SL}_n/\mu_2 .
$$
Indeed $\det R'\cdot(\Omega')^{n/2}=1$. A square root is taken pointwise only; its ambiguity disappears in D. This gives a continuous homomorphism, not a choice of a global square-root character. The construction is independent of the choice of inducing branch since the Weil representations have the same restriction to $W_L$ with distinct characters: indeed the restriction is identified by strong multiplicity one on the base change, and inducing any one common character gives both representations by Frobenius reciprocity and irreducibility.

Global conjugacy of these maps forces a global twist of the pairs: lift the conjugator to a matrix, then the two linear maps differ by a continuous scalar character $\chi$ with $\chi^2=\Omega'_1/\Omega'_2$ in the direction from 1 to 2. It is trivial on positive reals by continuity and normalization. Use strong multiplicity one to return to GL. Conversely a twist gives conjugate maps, since after twisting an induced parameter is the induction of the twisted character. The identical scalar argument at a single place uses local GL compatibility. Thus the orbit count can be made in D.

Here is the only replacement needed for linear recovery in [the earlier argument, §2](QUATERNION-EXACT-FIBRES.md#2-exhaustion-from-one-regular-circle). On $W_L$ both the known and the rival maps are diagonal up to conjugacy. In every algebraic representation of D they give sums of unitary Hecke characters of L. Their unramified classes agree almost everywhere after restriction, so these multisets of characters agree by isobaric strong multiplicity one. Character separation gives conjugacy of values **on every element of $W_L$**, not yet of the maps.

Align the regular angular circle by one conjugation. For an element of $W_L$ multiply it by the variable point of that circle. A single Weyl element works infinitely often, so fixes the circle pointwise and hence is the identity. Thus the maps agree on $W_L$. Their discrepancy gives a cocycle in the diagonal torus T with regular permutation action of B, modulo coboundaries. As in the earlier argument,
$$
 \#H^1(B,T)\le |\mathrm{Hom}(B,\mu_{n/2})|\,|H^2(B,\mathbf C^\times)|
 =2^{2r+4\binom r2}.
$$
All these classes are explicitly attained below. This alignment needs no special geometric progression of the distinct infinity weights.

## 4. Actual ambient lifts, including visible multipliers

Use the sign-modified matrices $M_b$ of [§3](QUATERNION-EXACT-FIBRES.md#3-all-classes-with-no-missing-scalar-lifts), with $b$ strictly above the block diagonal on $B^{\rm ab}$. Their determinant is one and the product defect is $c_b(h,k)=(-1)^{b(\bar h,\bar k)}$. Do **not** assume it splits by signs over the absolute Galois group at detector primes.

Instead use [Tate's vanishing, as stated by Patrikis with reference to Serre, Theorem 4](https://arxiv.org/pdf/1207.6724#page=5):
$$H^2(\Gamma_{\mathbf Q},\mathbf Q/\mathbf Z)=0$$
with trivial action. Identify the coefficients with complex roots of unity, not the cyclotomic module. Choose a continuous finite-valued cochain $f$ with coboundary the inflated $c_b$ and pull it back to the Weil group. Then $f^2$ is a character and $fM_b$ is an honest unitary monomial representation. Its identity line has stabilizer $W_L$ and character $\psi f|_{W_L}$. Induce this character automorphically up the tower. Distinct signed weights ensure disjoint conjugate constituents at each step, hence cuspidality. Pair that cusp with
$$\Omega=f^{-2}\alpha,\qquad \alpha\in\mathrm{Hom}(B,\{\pm1\}).$$
This kills C since $n/2$ is even. Both factors have trivial positive-real action. Its D-map is the desired central twist by $\alpha$ of $[M_b]$, since the centre is identified by squaring scalars. Thus even multipliers which are **visible** on a local decomposition group yield honest ambient cusps; what fails there is local coincidence with the original pair.

By the diagonal and commutator calculations of [§§3–4 of the finite count](QUATERNION-EXACT-FIBRES.md#4-which-classes-coincide-locally), the $2^{2r+4\binom r2}$ maps are globally distinct, but two are locally conjugate everywhere precisely when their detector vectors coincide. At infinity all agree because the decomposition group is cyclic; the exterior is common for the same reason. This saturates the upper bound: after alignment all restrictions to $W_L$ agree, and equality in torus cohomology is actual D-conjugacy. There are $2^e$ local equivalence classes and exactly $2^{2r^2-e}$ global orbits over each. Applying §1 gives the asserted multiplicities.

## 5. Referee tests

The first three things to try to break are embedded-copy exhaustion under restriction, the pole upper bound with repeated summands excluded at infinity, and the simultaneous local twist test at the detector primes. The claim concerns a fixed Whittaker datum, not every constituent of each restriction. It does not imply a global period on every copy. The [finite checks](QUATERNION-EXACT-FIBRES.md#7-finite-checks) test only the quaternion calculation. No end-to-end Lean verification or priority claim is made.
