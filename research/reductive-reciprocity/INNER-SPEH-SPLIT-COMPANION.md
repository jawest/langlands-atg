# A split companion with the intrinsic monodromy

**Research draft, for independent review.** This is an automorphic observation about [the Jacquet–Langlands draft](jl-monodromy/jl-monodromy.pdf), not another discrete Jacquet–Langlands transfer. It also gives the vector and spin comparisons for [the nine local profiles](INNER-SPEH-PGSP6.md). Everything here uses classical parabolic induction. In particular we do not claim novelty for a multisegment calculation.

**Two different questions.** The discrete transfer to split $\mathrm{GL}_{2k}$ in Theorem 2 of the draft does *not* retain the desired monodromy. But does some automorphic representation on that very same split group have exactly the desired local parameters? Yes, if one allows irreducible automorphic subquotients. In particular, in this example the problem of finding the geometric extension is not an obstruction to finding a split automorphic companion. The companion exists independently of how one solves the Galois problem. In §4 the same construction yields families with arbitrarily many independent parameters as the allowed ramification grows.

## 1. Turning a rectangle inside one induction

Use normalized induction and write $[a,b]$ for the essentially square-integrable factor on a fixed supercuspidal line whose cuspidal support has exponents $a,a+1,\ldots,b$. A common shift of all exponents is harmless. The notation $[a,a-1]$ means omit the factor. The endpoints here are ordered by exponent, not by the numerical size of the Frobenius eigenvalue.

**Lemma.** Induce the $k$ segments $[i,i+r-1]$ for $0\le i<k$. The Langlands representation with parameter given by the $r$ segments $[i,i+k-1]$ for $0\le i<r$ is a constituent if and only if $k\ge r$.

For clarity about conventions, we use the following operation on the **square-integrable** factors. For $a<c\le b+1$ and $b<d$, replace
$$
        [a,b], [c,d]\quad\text{by}\quad [a,d], [c,b].
$$
The induced product on the right is an irreducible generic constituent of the left-hand induction. Indeed the nonempty new segments are nested, hence unlinked. The original product has a generic constituent and the generic irreducible with this cuspidal support is unique: in an unlinked collection, the maximal segments are the connected intervals of the support without multiplicities; subtract one copy of these and repeat. This is [Zelevinsky, *Induced representations II*, Theorems 9.7 and 1.9](https://www.numdam.org/article/ASENS_1980_4_13_2_165_0.pdf#page=36), using exactness of the highest derivative and commutativity in the Grothendieck ring. It avoids any implicit identification of Zelevinsky's segment submodule with our square-integrable factor. By exact induction and reordering in the ring, we may repeat the operation and then take a Langlands quotient.

**Proof of sufficiency.** Put $h=k-r$. Keep the starts $0,\ldots,k-1$ fixed and record only the ends. For $i=0,\ldots,r-1$, swap the end at $i$ successively with those at $i+1,\ldots,i+h$ in that order. Before round $i$ the unused list of ends is
$$
          r-1,r,\ldots,k-2;\qquad k+i-1,k+i,\ldots,k+r-2 .
$$
The first part has length $h$. In swap $s$ ($1\le s\le h$) the current end at $i$ is $r+s-2$, the next end is strictly greater, and the next start $i+s$ is at most $r+s-1$. Hence each swap is precisely the permitted operation. The round puts $k+i-1$ in position $i$ and restores the first part of the unused list. At the end the $h$ residual segments are empty. This proves the claim, including the vacuous case $h=0$.

For necessity, if $k<r$, the proposed target is the Langlands quotient of a standard module labelled by $r$ shorter strings. One cannot deduce impossibility just by counting strings in an arbitrary induction. Here is an argument using the extreme left edge. The normalized Jacquet module of a segment along the full supercuspidal block partition has the descending word $b,\ldots,a$. In a product of segments the words are shuffles of these, by the geometric lemma. In the proposed target the word obtained by concatenating the segments **in order of increasing start**, each descending internally, occurs: the Langlands quotient embeds in the oppositely ordered induction by the standard submodule realization, and apply Frobenius reciprocity. Its first letter is $k-1$. In the source induction every first letter is at least $r-1$. Exactness of Jacquet modules gives the contradiction. See [Bernstein–Zelevinsky, *Induced representations I*, §2](https://www.numdam.org/article/ASENS_1977_4_10_4_441_0.pdf) and [Zelevinsky II, §§1, 9](https://www.numdam.org/article/ASENS_1980_4_13_2_165_0.pdf). Only sufficiency is needed below.

For example with $r=2,k=3$, first replace $[0,1],[1,2]$ by $[0,2],[1,1]$, then join $[1,1]$ to $[2,3]$. This works in odd lengths too. As a finite check, the following loop tests all 8,256 positive rectangles with $r\le k\le128$; it checks the combinatorics only.

~~~python
for k in range(1, 129):
    for r in range(1, k+1):
        b = [i+r-1 for i in range(k)]
        for i in range(r):
            for j in range(i+1, i+k-r+1):
                assert i <= b[i] and j <= b[j] and j-1 <= b[i] < b[j]
                b[i], b[j] = b[j], b[i]
        assert b == [i+k-1 if i < r else i-1 for i in range(k)]
~~~

## 2. One split companion for every length

Use the notation of Theorem 2: $\pi_0=\pi_f^\vee$ is the unitary modular seed and $\nu$ denotes the absolute value through the determinant. Induce the $k$ cuspidal twists
$$
                   \pi_0\nu^{1/2+j}\quad(0\le j<k)
$$
on split $\mathrm{GL}_{2k}$. At every place other than $5,17$ use the component of the discrete Speh transfer twisted by $\nu^{k/2}$. At either special prime the starting segments, on the unramified character line of $\pi_{0,q}$, are precisely $[j,j+1]$. Use the lemma with $r=2$. The output $[0,k-1],[1,k]$ gives **exactly** the intrinsic parameter, centred at $(k-1)/2,(k+1)/2$ on this character line. In particular the twists agree, not just the lengths.

By [Langlands, *On the notion of an automorphic representation*, Lemma 1 and Proposition 2](https://publications.ias.edu/sites/default/files/on-the-notion-of-an-automorphic-representation_rpl.pdf), the tensor product of these choices is automorphic. The same holds for either switch separately. We have four distinct constituents for every $k\ge3$, all agreeing outside those two places. Among them, both switches are necessary for the simultaneous match. At a switched prime the conductor exponent increases from $k$ to $2k-2$ since the Weil action is unramified and the kernel of monodromy drops from dimension $k$ to two. Thus the conductor ratio for the matching companion relative to the usual transfer is $85^{k-2}$.

This is a statement about the broad automorphic category. We have not replaced the discrete transfer in the Jacquet–Langlands theorem. As a check, for $k=2$ the two rectangles coincide and there would be no switch. The construction needs only the local shape and the given cuspidal seed; it does not use the signed deformation argument or any proposed general reciprocity theorem.

## 3. The vector and spin companions for the nine profiles

Use the notation of [the symplectic note](INNER-SPEH-PGSP6.md): $\eta$ has trivial central character, and at $q=5,17$ has parameter $\sigma_q S_2$ with $\sigma_q^2=1$. We can choose **actual split automorphic representations on both general linear groups** matching the given vector and spin parameters at all finite places. These are not claimed to be cuspidal.

**Spin.** In the induction of §2 with $k=4$ twist everything by $\xi^{-1}\nu^{-2}$. Thus the four inducing twists of $\eta$ have exponents $-3/2,-1/2,1/2,3/2$. At either special prime suppress $\sigma_q$. Write the input as
$$
               [-2,-1],[-1,0],[0,1],[1,2].
$$
For O take the original Langlands quotient; for M make just the middle operation $[-1,0],[0,1]\mapsto[-1,1],[0,0]$; for J use the entire rectangle lemma. In each case take the Langlands quotient of the resulting list, reordering as needed. This gives the spin column, including its common character.

**Vector.** Use $\mathrm{Ad}^0\eta$ on $\mathrm{GL}_3$ and the four characters $\nu^{\pm1},\nu^{\pm2}$. Here [Gelbart–Jacquet, §§3.3 and 9, Theorem 9.3](https://www.numdam.org/article/ASENS_1978_4_11_4_471_0.pdf#page=65) gives the cuspidal adjoint lift. Indeed a nontrivial self-twist would be quadratic by the central character and would make $H$ reducible on a quadratic extension: a non-scalar intertwiner would commute with the restriction, contradicting absolute irreducibility there. The passage from an automorphic self-twist to one of $H$ uses class field theory and Chebotarev at good primes.

To check the local convention, §3.3 of that paper gives the ratios of the two characters and the trivial character in the principal case, Steinberg of rank three in the special case, and the quadratic character plus the induction of the character ratio in the dihedral case. The latter covers two here. Indeed wild inertia acts on $R_0$ through the residual dihedral group of order eight: reduction on this pro-two image is injective because its kernel is pro-three. Every local element reduces to the reduction of some wild element. Dividing by that wild element gives a matrix centralizing wild inertia, by injectivity and normality, hence a scalar by absolute irreducibility. The plane is induced from the stabilizer of a rotation eigenline, also after the character twist. Thus no unidentified exceptional dyadic local factor is needed.

At $q=5,17$ the adjoint is $[-1,1]$ on the trivial line. For O leave everything unchanged. For M join the two neighbouring positive singletons and the two neighbouring negative ones separately. For J attach $[-2,-2]$ and $[2,2]$ to the adjoint, leaving the other two singletons alone. Take the respective Langlands quotients. This gives exactly the vector column.

In both constructions take the original standard quotient elsewhere, spherical almost everywhere. Langlands's proposition applies as before. This establishes the two linear comparisons without appealing to global functoriality for an arbitrary representation of $\mathrm{PGSp}_6$.

## 4. Extra primes cost no new adjoint classes

Let $P$ be any finite set of primes disjoint from $\{2,3,5,17\}$. At each of these good primes allow a further binary choice, independently of the nine pairs. Thus **at least $9\cdot 2^{|P|}$ distinct triples** of automorphic constituents on $\mathrm{PGSp}_6,\mathrm{GL}_7,\mathrm{GL}_8$ arise with geometric $\mathrm{Spin}_7$ realizations, within the same respective global inductions. This is a lower bound, not a classification at the good primes.

Indeed the middle parabolic of §4.1 of the symplectic note works without assuming $\eta_p$ special. At a selected good prime $p$ write $C_p=\phi_{\eta,p}$, a sum of two unramified characters. The new parameters are
$$
 \begin{aligned}
 \mathrm{vec}&=\mathrm{Ad}^0 C_p\oplus(\nu^{\pm3/2}\otimes S_2),\\
 \mathrm{spin}&=C_p\otimes(\nu^{\pm3/2}\oplus S_2).
 \end{aligned}
$$
These follow by the same two-plane Levi formula. The vector comparison joins the same two pairs of singletons as above. For spin, decompose the tempered principal series into its inducing **data**, not its constituents: on each character line join the middle two singletons, of exponents $-1/2,1/2$. This is valid even for repeated characters, by exactness and reordering in the Grothendieck ring. The other choice is the original spherical quotient. The conductor exponents in both linear representations rise from zero to two at a selected prime.

On the Galois side keep the even correction fixed. It is unramified at $P$, and splits there: the eigenvalues on $W(2)$ have absolute value $p^{-2}$ for geometric Frobenius, so there are no unramified extension classes. Add to $c$ a nonzero multiple of the Kummer class of each selected prime. This does not affect the other tame coefficients. It preserves crystallinity at three, since all these numbers are three-adic units. At a selected prime the shear acts on the same two pairs of vector endpoints and on the two middle twists in spin. Thus we get the displayed parameters. A good prime can have zero spin trace. We therefore check the lift without a trace test.

Work on the product of the connected diagonal torus of $\mathrm{GL}_2$ (coordinates the two eigenvalues of the seed $h$) and the Deligne $\mathrm{SL}_2$. On the automorphic side form the two-plane data $B=(\det h)^{3/2}S_2$, $C=h(\det h)^{-2}$, on the connected double cover $s^2=\det h$. On the Galois side the shear root subgroup has logarithm $\alpha$ in the exterior description. In $\mathrm{SO}_7$ it joins the two pairs of endpoints and commutes with the adjoint block. Complete the two strings to the standard $\mathrm{SL}_2$ and use the diagonal seed action with its half-grading removed: divide the Weil action by the diagonal of the strings with entries $s,s^{-1}$ in high, low order. This commutes with the strings. The completion lifts uniquely to $\mathrm{Spin}_7$ since $\mathrm{SL}_2$ is simply connected, and the corrected torus commutes with it there by connectedness. The two resulting algebraic maps on the connected product have isometric vector representations by the displayed formula, hence are conjugate in Spin as in §3 of the symplectic note. Specializing proves the sign comparison even when the two eigenvalues sum to zero.

Finally let $P'$ be the selected set, and let $D_0$ be its union with those among $5,17$ labelled M or J. Put $d=|D_0|$. For $d\ge2$ the same triple of constituents supports a family indexed by the open part
$$
          \sum_{p\in D_0} a_p\log_3 p=1,\qquad a_p\in\mathbf Q_3^\times,
$$
of an affine space of dimension $d-1$. In particular there is **no uniform bound** on this parameter count as the ramified set grows. The maps are conjugate on every actual decomposition group, but have pairwise distinct kernels on every finite restriction. Indeed local rescaling at the extra primes works just as at M. For the kernel argument the extra tame inertia groups already give the independent new Kummer axes on the kernel of the original even representation, since it was unramified there. The projection onto the original two axes is still surjective by the calculation in the Spin note. Thus the full lattice is obtained before finite restriction, and distinct normalized linear forms have distinct kernels on any open sublattice. This assertion concerns a parameterized family of realizations, not the dimension of an automorphic eigenspace or a moduli space.

No extra prime can be selected if one wants agreement everywhere with the specific intrinsic inner-form data of Theorem 2. That comparison is the J,J choice with no auxiliary ramification.
