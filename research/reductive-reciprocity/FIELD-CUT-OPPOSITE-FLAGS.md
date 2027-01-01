# Opposite flags for projective unitary sections over CM pairs

## Rigidity, a sharp split-prime threshold and the limits of the centralizer calculation

The arithmetic singleton in [Central Compare, §§1–3](https://github.com/jawest/langlands-atg/blob/78602f425e5d32dde98586858f196b918c0671c7/research/reductive-reciprocity/FIELD-CUT-SU-CENTRAL-COMPARE.md) survives independent local cyclic orderings. It also survives a disconnected Zariski closure, provided the lines stay distinct on its identity component. In fact for the indicated regular families **strictly more than half the split primes** suffice, with a precise replacement for the density condition below. At equality there can be two different sections passing the same tests. Without connected regularity there are diagonal examples passing even all local tests.

The result applies to the character lists of [Odd Fields, §§1–4](https://github.com/jawest/langlands-atg/blob/78602f425e5d32dde98586858f196b918c0671c7/research/reductive-reciprocity/FIELD-CUT-SU-FIELDS-REFEREE.md), [Even Fields, §§2–4](https://github.com/jawest/langlands-atg/blob/78602f425e5d32dde98586858f196b918c0671c7/research/reductive-reciprocity/FIELD-CUT-SU-EVEN-FIELDS.md) and [Maximum, §§2–3](https://github.com/jawest/langlands-atg/blob/78602f425e5d32dde98586858f196b918c0671c7/research/reductive-reciprocity/FIELD-CUT-SU-MAXIMUM.md). It is a statement about one parameter up to one global conjugation. The same single parameter can have many copies of one automorphic tensor.

## 1. The precise object and the tests

Let $E/F$ be CM with $F$ totally real. Choose complex conjugation $c\in\Gamma_F$ of order two outside $\Gamma_E$. Work over $\overline{\mathbf Q}_\ell$ for any prime $\ell$. In inverse-transpose coordinates write $\theta(g)=g^{-t}$ on $PGL_n$. For the pinned action $\mathrm{Int}(J)\theta$ with alternating antidiagonal $J$, the pure $\theta$ representative has coset matrix $[J^{-1}]$, since $J\theta(J)$ is scalar. We count continuous homomorphisms
$$
 \Gamma_F\longrightarrow PGL_n\rtimes\langle\theta\rangle
$$
over the prescribed quadratic quotient, up to one $PGL_n$ conjugation. Restoring the full Galois coordinate makes these sections. Assume competitors defined over finite coefficient extensions and unramified at the tested primes outside a finite set. No reductivity hypothesis is imposed.

Let $L_i$ be unitary Hecke lines of $E$ with the same base restriction, $1$ for odd rank and $\omega_{E/F}$ for even. Assume $L_i/L_1$ algebraic with distinct angular exponents at **one** complex embedding. More generally it suffices for the main uniqueness theorem that their continuous rank-one avatars $\chi_i$ have
$$
 \chi_1=1,\qquad \chi_i^c=\chi_i^{-1},\qquad
                 \chi_i/\chi_j\text{ of infinite order for }i\ne j.       \tag{1}
$$
Here the avatars use geometric reciprocity, with the infinity monomial transported to the coefficient places to cancel the value of the finite part on principal idèles. Anticyclotomicity follows by base triviality of the ratios. Nonzero angular difference gives infinite order by the nonzero labelled weight, or the valuation test below. In particular the even half-angular common factor does not require an algebraic avatar. The model is
$$
 r|_{\Gamma_E}=[\mathrm{diag}(\chi_i)],\qquad r(c)=1\rtimes\theta .
 \tag{2}
$$
At real places the Weil parameter additionally records the angular list. A bare Galois involution does not recover it. At coefficient places distinguish the local Galois restriction from the corresponding rank-one WD characters.

The test at a good split place $v$ compares the full unordered semisimple eigenvalue multisets at $w\mid v$ up to **one common scalar**, allowing a new permutation and scalar at each test. This is semisimple projective conjugacy. Testing one projection suffices for sections since the other is obtained by inverse transpose up to conjugation. For unpolarized maps over $E$ take both. Weights in a finite optimization are never part of this test.

Use upper Dirichlet density relative to split places of $F$. Taking both lifts to $E$ makes this ordinary upper Dirichlet density, since inert norms over $F$ are squares and split places have density $1/2$. Omitting primes of absolute residue degree greater than one in $E$ costs zero density. In particular one need not test only rational primes splitting completely in a normal closure.

**Theorem.** Under (1), if agreement has positive upper density, the competitor is conjugate to (2) with $\chi_i$ replaced by $\chi_i\epsilon_i$, where $\epsilon_1=1$ and the $\epsilon_i$ are finite characters of $\Gamma_E$ satisfying $\epsilon_i^c=\epsilon_i^{-1}$. Away from a density-zero set agreement holds exactly on the joint kernel. Its relative density for finitely ramified sections is consequently $1/[\,\Gamma_E:\bigcap_i\ker\epsilon_i\,]$. In particular upper density $>1/2$ forces the original section. The same uniqueness holds for any set of tests dense for conjugacy in every finite quotient of $\Gamma_E$, even of density zero.

For the algebraic lists above the following test is exact on **any positive-upper-density set of absolute degree-one split primes**, up to finitely many omissions. Uniqueness holds if and only if no nontrivial finite character $\epsilon$ with $\epsilon^c=\epsilon^{-1}$ is trivial on almost all the tested Frobenii, where “almost all” means all but finitely many. One may use the analogous density-zero exception if agreement is demanded only modulo density zero. Without the degree-one restriction retain the latter formulation. These are claims about sections, not additional requirements of automorphic liftability or predetermined ramification.

### Valuation test

Fix the embedding with distinct exponents. At an unramified absolute degree-one prime $w$ over $p\ne\ell$ choose a $p$-adic realization of the normal closure inducing $w$ through that embedding. Of all embeddings of $E$ exactly one induces $w$, since $e_w f_w=1$. Raise a uniformizer idèle to a class-number power so its ideal is $(x)$. Up to a root of unity its character value is then the inverse infinity monomial on $x$ by finite image on compact units. Only the chosen embedding contributes to its $p$-valuation. Thus the exponents give distinct valuations in one common realization. A scalar identifying two finite-twist variants has valuation zero after normalizing their minima alike, and all indices match. This proves the exact test once the theorem's finite-twist assertion is proved. Conversely twist just one noninitial line by an undetected character. The resulting list is inequivalent by (1), as is also clear on restricting first to the kernel of that character.

## 2. Proof, including nonsemisimple competitors

We give some detail because Chebotarev alone does not turn positive density into agreement everywhere.

**A whole component.** Let $J$ be the joint Zariski closure of the model and competitor on $\Gamma_E$ in the product of the diagonal projective torus and $PGL_n$. Write $K$ for the compact topological image. Semisimple projective agreement cuts out a conjugacy-stable closed algebraic subset $X$ of $J$. For example compare the unordered spectra in determinant-one lifts allowing a common $n$th root of unity. Equality of characteristic polynomials for each possible scalar is closed and projection down the finite cover is closed. This test retains more than the adjoint polynomial.

Positive upper density implies positive Haar measure for $X\cap K$. Indeed approximate from above by conjugacy-stable unions of cosets of open normal subgroups and apply finite Chebotarev to each. For an explicit reference for the finite theorem see [Milne, *Class Field Theory*, chapter on global class field theory, Chebotarev density theorem](https://www.jmilne.org/math/CourseNotes/CFT.pdf). A closed algebraic subset meeting $K$ in positive measure contains a component of $J$. To see this choose an irreducible closed subset of minimal dimension meeting $K$ in positive measure inside it. Distinct $K$-translates intersect in measure zero by minimality, so there are only finitely many translates. The stabilizer thus contains $J^\circ$ by Zariski closure, proving the assertion. Conversely a closed locus containing no component gives upper density zero by the same approximation. For conjugacy-dense tests continuity gives $J=X$ directly.

Choose $g$ in a component contained in $X$ so the model eigenvalue ratios for distinct indices are all nontorsion. Such an element exists since by (1) each ratio is nonconstant on the component and the algebraically closed coefficient field is uncountable. The competitor has the same property there. The projective centralizer of this spectrum is a torus. A scalar symmetry of a finite list has finite order and cannot move any index here.

**Removing the unipotent radical temporarily.** Let $U=R_u(J^\circ)$, characteristic in $J^\circ$ and normal in $J$. Its first projection is trivial. On the competitor space lift its image by the unique unipotent lift in $SL_n$ (the connected preimage under the central isogeny). Filter by successive fixed spaces of this group on the quotients. This filtration is exhaustive, functorial under all lifts normalizing the group, and taking its associated graded preserves every spectrum. Thus we obtain a joint projective graded action with kernel exactly $U$. Indeed its kernel is contained in the group of block upper unitriangular matrices after removing a common scalar, hence a normal unipotent subgroup, connected in characteristic zero. The resulting image $J'$ has reductive identity component. We use the usual characteristic-zero structure facts on linear groups, including conjugacy of maximal tori and Lie–Kolchin, as in [Borel, *Linear Algebraic Groups*, §§10–11 and 14](https://doi.org/10.1007/978-1-4612-0941-6).

**Why the second connected image cannot be larger.** In $J'^\circ$ take the connected kernel $N$ of projection to the model. If nontrivial it is connected reductive of positive rank, normal in $J'$. Take a maximal torus $A$ of $N$. Multiply the image of $g$ on the left by an element of $N$ so that the result $h$ normalizes $A$, using conjugacy of maximal tori. It still has the same model value and lies in the agreement component. Its action on $A$ has finite order, since in the faithful second projection of $N$ the normalizer of a torus acts by permutations of a finite spanning set of weights (use the faithful adjoint embedding of $PGL_n$). But $\mathrm{Ad}(h)$ on the second Lie algebra has no root of unity as eigenvalue other than one, by the spectrum chosen above. Thus $h$ centralizes $A$. Now the entire $Ah$ must have the same projective spectrum, impossible since $A$ injects into the diagonal centralizer of the regular second projection of $h$ and the diagonal realizations of a fixed spectrum are finite. Hence $N=1$.

It follows that $J'^\circ$ is a torus isogenous to the connected model image. It is central in $J'$ since commutators with a fixed element map the connected torus into the finite projection kernel. On the agreeing component multiply the chosen element by this torus. The second projections are simultaneously diagonalizable since they commute projectively with a spectrum having no scalar symmetry. One permutation identifies the projective lists identically on this component by irreducibility and the finite union of permutation equalities. Dividing the equalities of ratios by their values at the chosen element identifies the two lists on $J'^\circ$. Its second image therefore has distinct weights. Its projective centralizer is diagonal: a translation preserving a finite set in a torsion-free character lattice is trivial. Thus the **whole** graded second action is diagonal, including every component.

**Restoring the extension data.** Refine the invariant filtration by the graded lines. Normalize triangular lifts by giving the first diagonal entry value one. This gives a continuous homomorphic lift $\rho$ on $\Gamma_E$. In flag order its diagonal characters $d_i$ agree, up to a common factor, with the model characters on an open finite-index subgroup. Their pairwise ratios are distinct from one even after passage to any finite-index subgroup. Take that subgroup normal and stable under $c$. The section relation is
$$
           \rho(cxc^{-1})=\xi(x) B\rho(x)^{-t}B^{-1}.
$$
The scalar discrepancy is a character. On the open subgroup the two diagonal lists without $\xi$ already agree term by term by (1) and normalization. They admit no translating symmetry there, so $\xi$ is trivial there. Hence comparison of composition factors globally forces **the identical matching in flag order**, as the restricted characters are distinct. The invariant prefixes on the left and the transported invariant suffixes on the right are opposite. Indeed the prefix through $i-1$ and suffix starting at $i$ have disjoint composition factors, hence zero intersection, and complementary dimensions. Intersecting the prefix through $i$ with that suffix gives a stable line. These lines split the flag. Since $d_1=1$, the identical matching also gives $\xi=1$.

Reorder to model order and divide by the new first character. The list is now $\chi_i\epsilon_i$ as claimed and the coset matrix is diagonal by the absence of scalar symmetries. A diagonal change acts by squares on that matrix, removing it over the algebraic closure. Finally on any component of the joint image where projective equality holds identically the permutation must respect the connected weights, hence be identity. Exactly the components killing all $\epsilon_i$ work. The remaining agreement locus has density zero as above. Finite Chebotarev proves the formula. ∎

## 3. Audit and sharp failures

**The shorter dense proof.** For cofinite split tests Central Compare's triangularization is sound. More explicitly the adjoint representation has only one-dimensional composition factors by Brauer–Nesbitt. The *entire derived subgroup* therefore acts upper unitriangularly in a common adjoint basis. This last point matters since products of unrelated unipotents need not be unipotent. Its Zariski closure acts projectively unipotently by faithfulness and Jordan decomposition. On successive fixed-space quotients all lifts commute projectively. A single generic spectrum with no torsion ratios then diagonalizes that graded action on the full associated graded space. To replace the interval argument one must return to **full** projective equality: the diagonal ratio characters on the connected component are matched by one permutation by irreducibility as in §2, and on every other component that permutation is forced. The opposite flags then work unchanged. A choice of local rotation order never specifies a new ordering in this argument.

**Half is sharp.** Over $\mathbf Q(i)$ take the powers $1,\chi,\chi^2$ of an infinite-order Gaussian angular ratio and replace the middle entry by $\epsilon\chi$, where $\epsilon$ cuts out $E(\sqrt{17})/E$. For example $\chi$ comes from phase $(z/\bar z)^2$ by the inverse phase of a principal ideal generator on finite idèles, well-defined since the fourth powers of Gaussian units are one. The quadratic character is anticyclotomic and base-trivial by norm pullback. The two sections agree at exactly half the split primes away from bad places by the valuation test. They are globally different. This also warns against using just primes completely split in an auxiliary field.

**Adjoint data.** With arbitrary consecutive markings, even $(1,\chi,\epsilon\chi^2)$ and $(\epsilon,\chi,\chi^2)$ have identical adjoint spectra: the second is the inverse list times $\chi^2$ up to permutation. They disagree projectively wherever $\epsilon=-1$ at good split primes. Without restricting to intervals, take exponents
$$
 \{0,1,4,10,12,17\},\qquad\{0,1,8,11,13,17\}.
$$
The ordered differences agree with multiplicities, but neither translation nor reflection matches the sets. These are the classical [Bloom counterexample, *J. Combinatorial Theory A* 22 (1977), 378–379](https://doi.org/10.1016/0097-3165(77)90013-9) numbers. Powers of the same $\chi$ realize this failure with connected monodromy. The equality of ratio products used to force spectral **block degrees** cannot by itself recover a list.

**Genuine local conjugacy without global conjugacy.** Over the same Gaussian pair take the two quadratic characters from $\sqrt{17},\sqrt{89}$. The biquadratic extension over $\mathbf Q$ has cyclic decomposition everywhere: both radicands are $1\bmod8$, $89\equiv4\bmod17$, reciprocity gives the other split condition, and elsewhere use unramifiedness and positivity. Its compositum with $E$ still has the full Klein four quotient over $E$. In the order trivial, first, second, product, take multiplicities
$$
                            (3,1,1,1),\qquad(0,2,2,2).
$$
Every nonidentity element has multiplicities $4+2$ versus $2+4$, identical projectively. On a cyclic decomposition image one permutation therefore works on the whole image. Extend both lists to sections by taking the quadratic values on all of $\Gamma_{\mathbf Q}$ and adjoining the outer coordinate. Since inverse transpose fixes diagonal signs and permutation matrices, this same conjugation works on **every local section**, even at nonsplit places. Globally a projective conjugation over $E$ would identify the linear lists up to a common character, necessarily a translation of the four characters, impossible by the multiplicities. Here all connected weights coincide. This is a counterexample about sections outside the regular range, with no claim of a regular elliptic packet.

**Other boundaries.** With repeated weights, semisimple Frobenius tests can miss extensions even for a section. Take a nonzero continuous additive anticyclotomic character $u$ of $\Gamma_E$ obtained by the $\ell$-adic logarithm of $\chi$ (kill torsion first). Send $x$ to $[I+u(x)N]$ for $N=vv^t$ with $v=(1,i,0,\ldots)^t$, so $N^2=0$. Send $c$ to pure $\theta$. The action is well-defined and has the trivial inner semisimple spectra but is nontrivial. Conversely without the section relation, even distinct regular weights cannot exclude extensions on split tests: a nonzero class in $H^1(\Gamma_{E,S},\chi)$ exists for Gaussian $E$ and odd $\ell$ by the global Euler characteristic $-1$ with the usual $S$ containing infinity, $\ell$ and ramification ([Neukirch–Schmidt–Wingberg, §8.7](https://doi.org/10.1007/978-3-540-37889-1)). Extend $1$ by $\chi$ in the list. Distinct good split eigenvalues even give actual unramified conjugacy there. Neither example asserts an everywhere locally split regular extension. No Selmer vanishing is needed for the section result.

## 4. The finite calculation over a CM pair

Here we pass from (2) to the complex parameters given by the Hecke lines and their local Weil realizations. Let $C=\{\pm1\}^n$ indexed by **global** lines. The full global centralizer in $PGL_n$ is $V=C/\{\pm I\}$: the connected image forces diagonality by (1) and the outer element forces equal squares. This remains true with finite decorations on the lines. The dual center is trivial.

Group the equal local lines into colors $a$ of multiplicities $m_a$. Let $D_v$ be the group of common character translations preserving this multiset. It is finite abelian and acts freely on colors. At a finite nonsplit place the centralizer and its component group are respectively
$$
 (\prod_a O(m_a,\mathbf C)\rtimes D_v)/\{\pm I\},\qquad
 (\{\pm1\}^{\{a\}}\rtimes D_v)/\langle((-1)^{m_a})_a\rangle .
 \tag{3}
$$
Indeed projective commutation with the inner list forces a common translation, and the outer action is diagonal times inverse transpose. Here each ratio is base-trivial, so on the square of any outside Weil element it is one by transfer to the index-two subgroup. One may use the diagonal model on that coset, or remove its diagonal factor by diagonal square roots, preserving all global signs. Thus the remaining form is symmetric in projective coordinates. A similitude rescales to an isometry up to simultaneous sign. Number copies of each color consistently to realize the permutation splitting. Taking determinants gives (3). At real places use the regular angular list with no translations.

**Necessary split correction.** At a split place omit the outer condition. The result is $(\prod GL(m_a)\rtimes D_v)/\mathbf C^\times$ with component group $D_v$. Global signs map into the identity component. For a progression of ratio order $l<\infty$ the excess interval of length $n\bmod l$ shows that $D_v$ has order $l$ if $l\mid n$ and one otherwise. Infinite order gives one. The Gaussian connected-torus conclusion for distinct lines is valid there by valuation, but cannot be carried unchanged to all CM pairs. For instance [Odd Fields, §7](https://github.com/jawest/langlands-atg/blob/78602f425e5d32dde98586858f196b918c0671c7/research/reductive-reciprocity/FIELD-CUT-SU-FIELDS-REFEREE.md#7-counts-and-arithmetic-checks) has order three over $7$ for $E=\mathbf Q(\zeta_{12})$, $F=\mathbf Q(\sqrt3)$. This base prime has absolute degree two, consistent with §1.

For the nonsplit places work before the scalar quotient in (3). The map on signs is
$$
                    s\mapsto x_a=\prod_{i\text{ of color }a}s_i .
$$
For a bit label $b$ on colors the local trace on global signs is
$$
              P_v(s)=\sum_{b'\in D_v b}\prod_a x_a^{b'_a}.                \tag{4}
$$
Indeed extend the sign character over its stabilizer by any ordinary stabilizer character and induce to the semidirect product. The different weight spaces are lines permuted transitively, proving irreducibility and (4). The choice of stabilizer character is invisible on $C$. At split places each ordinary character of $D_v$ gives $P_v=1$. This elementary construction does not decide nontrivial intertwining cocycles for arbitrary local restrictions.

For odd rank $2m+1$ normalize the Hermitian form by inverse signed determinant as in Odd Fields. Real compact bits in decreasing order are $j+m\bmod2$, starting at $j=0$. For even rank $2h$ use $j\bmod2$ on a positive compact space with the positive datum, complemented for negative signature or reversal. Transport each list to global indices and use a coherent global datum. The scalar value at each place is $\omega_v((-1)^{\lfloor n/2\rfloor}\det V_{\rm herm})$ by relevance, using the normalized space. Thus their product is one. Individual negative scalar characters do **not** descend to (3). The product descends to $V$. If desired, for even rank pair up the negative places and assign exponents $+1,-1$ on each pair, zero elsewhere. On determinant-one lifts $zM$ of block orthogonal permutations use $z^{a_v}R_v(M)$ for the indicated exponent and induced representation. The ambiguity $(z,M)\mapsto(-z,-M)$ cancels and the powers cancel on the global diagonal lift. This realizes the product on a cover, without identifying those exponents with canonical local rigidifying data.

The resulting dimension is
$$
             2^{-n}\sum_{s\in C}\prod_v P_v(s)
       =\#\{(b'_v):\ \text{the localized bit vectors sum to zero}\}.      \tag{5}
$$
Use distinct weights only, repeating each color bit on all its global positions. At almost all places the factor is one. The equality is finite character orthogonality. It gives the target $u$ after moving the fixed real and auxiliary bits to the other side in both Fields constructions. For independently permuted primes it uses the actual color maps, with no common cyclic coordinate required.

## 5. Passage to multiplicity and a seven-line check

Here is the scope of the spectral assertion. In the three cited families, with their definite Hermitian groups and cyclic local stabilizers, (5) is the multiplicity of **each fixed restricted tensor**, with spherical tail. Use [Chen–Zou, JEMS 27, Theorems 2.1, 2.6 and (2.5)](https://ems.press/content/serial-article-files/51452?nt=1#page=7) for exhaustive weak support and the generic full-unitary product rule, with the dependencies stated on p. 4771. The lines are distinct of correct parity and the Arthur factor is trivial. Use [local Theorems 2.5.1 and 2.5.5](https://arxiv.org/pdf/2008.01771#page=6), [Proposition 7.2.3](https://arxiv.org/pdf/2008.01771#page=30) and [Ichino §§5.2–5.3.1](https://arxiv.org/pdf/2002.09148#page=12) for relevance, twist transport and real bits. No special-unitary classification is assumed. The following details explain why section uniqueness is insufficient on its own.

1. Locally determinant twisting preserves restriction, and overlap implies twisting. Align scalar characters by extending the ratio from $T_v^n$ to $T_v$ after factoring through powering, where $T=U(1)$. This is possible by agreement on $T_v[n]$. A Fourier component of a nonzero restriction intertwiner under $T_v/T_v^n$ now gives the twist. The same finite quotient decomposes the restriction commutant into one line per actual self-twist. In the progressions the stabilizer is cyclic. In Maximum the inert odd norm-one group has cyclic residue part and principal part $\mathbf Z_p$ by logarithm, and Gaussian dyadic units give only two-power torsion characters of finite order, incompatible with nontrivial odd stabilizer. At split Gaussian places use valuation. Thus a generator intertwiner, rescaled to finite order, spans the commutant by its powers. Each constituent occurs once locally. This argument does not extend automatically to arbitrary noncyclic wild stabilizers over larger fields.
2. Infinitely many split places may have stabilizers over general CM fields. At good split places the derived hyperspecial line is unique: determinant units act on its candidate fixed space, and a nontrivial eigenspace would give a spherical ramified twist of an unramified linear-group parameter, impossible by inertia. The trivial eigenspace has dimension one. Use that line in the restricted tensor product. Finite-block projections onto chosen constituents converge to the projection onto their product by testing elementary tensors with the reference tail. Compression against that tail shows irreducibility. No product of counts of alternative constituents occurs.
3. For continuous finite-level and compact-type vectors integrate their product on the special-unitary fibre translated by a determinant section. This gives a continuous function on $[T]$ with Fourier coefficients the upstairs determinant-twist pairings by probability disintegration. For aligned lists only the constant can contribute: global self-translation is excluded by distinct infinity weights and weak Hecke comparison. Hence restriction is isometric on each admitted copy with orthogonal images across different aligned words. For competitors restriction is bounded on each copy by the same formula and finiteness of automorphic self-twists ([Labesse–Schwermer, Lemma 5.1.1](https://arxiv.org/pdf/1812.03033v2#page=10)). Restrictions span densely by continuous extension from the closed determinant fibre and projection to finite level and compact types on compact quotients. No fixed upstairs central extension is imposed.
4. Local overlap gives scalar agreement of good standard lists. Longer Arthur strings are excluded by unequal absolute values at good split places. For the remaining support $\Sigma$ the partial product $L^D(s,\Sigma\times\Sigma^\vee)$ equals the model product by scalar cancellation. Its pole order at one is $n$ by Hecke nonvanishing, and at most the number of distinct cuspidal blocks by [Cogdell, Lecture 4, Theorem 4.2](https://people.math.osu.edu/cogdell.1/pcmi-www.pdf#page=48). Deleting local factors cannot raise pole order. Thus all blocks are lines. Compact overlap supplies the same ordered weights up to common shift at the chosen infinity place, now by the generic packet rule. Apply the degree-one valuation test to the two lists of ratios. Sorting fixes the same matching at every good degree-one prime, so corresponding ratios agree globally by Hecke uniqueness (omitted higher-degree Euler factors converge absolutely near one). Common translation is base-trivial by parity and descends by Hilbert 90 to an automorphic determinant twist. Removing it leaves restrictions unchanged. The unitary rule now gives (5), once per admitted word. This argument uses the full tests after the pole bound, independently of any Galois conjecture.

**Two independent cycles.** Take $E=\mathbf Q(i)$, $n=7$, positive matrix group with normalized form $-I_7$, and primes $83,139$, both $-1\bmod28$. In the order of exponents $0,\ldots,6$ of the respective order-seven residue characters assign global positions by
$$
 P=(0,1,2,4,6,3,5),\qquad Q=(0,1,3,4,5,2,6).
$$
These are cyclic enumerations, not related by any affine reindexing. Use infinity powers $3-j$ of $z/\bar z$ and dyadic unit reductions of $(u/\bar u)^{3-j}$ modulo four in $\mu_4$. The reduction is unique by the norm-one equation modulo eight. These prescriptions cancel on Gaussian units since the odd-order residue characters kill $i,1+i$. Extend on a finite idèle $y$ by evaluating the unit data on $y/x$ times the inverse phase on $x$, for $(x)=\mathrm{ideal}(y)$. This gives base-trivial lines, distinct by infinity. Use zero dyadic bit and the translates of $\{2,4,5,6\}$ in each local exponent order. After transport both orbits are the seven nonzero vectors of one binary three-space containing $t=\{0,2,4,6\}$. For each first word other than $t$ there is one second word giving sum $t$, hence six copies. Each selected orbit has trivial stabilizer. With both selected labels zero the sum is impossible, even though the underlying section has not changed.

~~~python
from collections import Counter
from itertools import product

def differences(a):
    return Counter(x-y for x in a for y in a)
A=[0,1,4,10,12,17]
B=[0,1,8,11,13,17]
assert differences(A)==differences(B)
assert B!=A and B!=sorted(17-x for x in A)

def trace(m,x):
    return sum(a*(-1)**((j&x).bit_count()) for j,a in enumerate(m))
m=(3,1,1,1)
n=(0,2,2,2)
assert all(abs(trace(m,x))==abs(trace(n,x)) for x in range(4))
assert all(tuple(m[j^x] for j in range(4))!=n for x in range(4))
assert pow(17,44,89)==pow(89,8,17)==1

P=(0,1,2,4,6,3,5)
Q=(0,1,3,4,5,2,6)
assert all(tuple(P[(a*j+b)%7] for j in range(7))!=Q
           for a in range(1,7) for b in range(7))
def orbit(p):
    return {sum(1<<p[(i+j)%7] for i in (2,4,5,6)) for j in range(7)}
U,V=orbit(P),orbit(Q)
t=sum(1<<j for j in (0,2,4,6))
assert len(U)==7 and U==V and t in U
assert {a^b for a,b in product(U,U)}==U|{0}
assert sum(a^b==t for a,b in product(U,V))==6
def sign(x,s): return (-1)**((x&s).bit_count())
assert sum(sign(t,s)*sum(sign(a,s) for a in U)*sum(sign(b,s) for b in V)
           for s in range(128))==128*6
~~~

The numerical checks verify finite identities only. The rigidity theorem concerns all characteristic-zero sections under (1) in the stated test regime. The spectral formula concerns the specified families under the cited full-unitary results. Neither statement identifies the number of automorphic copies with the number of projective Galois classes.
