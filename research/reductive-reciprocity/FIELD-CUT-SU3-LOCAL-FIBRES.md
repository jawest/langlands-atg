# Local characters and full multiplicities for definite special unitary groups in three variables

**A conditional formula over an arbitrary CM pair.** For generic regular sections the global multiplicity is the dimension of invariants in a tensor product of local representations of component groups. At a nonsplit cycle of three lines the relevant group is $A_4$. Its three-dimensional representation belongs to **one** special-unitary representation. Each of its three linear characters belongs to a different special-unitary representation. All four local restrictions involved are multiplicity-free in the sense specified below.

There are three qualifications to canonicity.

* Only the traces on a canonical normal 2-subgroup are needed. They do not require choosing a global linear lift, a determinant channel, a Whittaker origin on the special group, or a numbering of the three-cycle.
* The section alone does not choose a local member. Individual linear enhancements on a splitting orbit require a normalization. The formula for an actual member still uses local packet theory.
* On the double-string row the component group of the **evaluated semisimple section** gives a false answer. A canonical order-two replacement from the string grading repairs it, with a root number.

## 1. Scope and precedent

Use [Global Trial §§1–5][G] at the indicated revision with [All-CM Referee §§1–6][R]. Let $E/F$ be CM over totally real, $H=SU(-I_3)$ and $G=U(-I_3)$, $T=U(1)$, $q(x)=x/x^c$. Scaling any definite ternary Hermitian matrix of determinant $d$ by $-d$ gives negative definite signature and determinant $-d^4$, hence the same model by Hermitian classification. This argument excludes division algebras with involution. We count actual irreducible tensors in $L^2(H(F)\backslash H(\mathbb A_F))$.

A section $s$ of $\Gamma_F$ into $\mathrm{PGL}_3\rtimes\mathrm{Gal}(E/F)$ uses the inverse transpose action. Assume finite coefficient field after scalar extension, finite ramification, reductive image closure on $\Gamma_E$, de Rham adjoint and three distinct labelled weights modulo translation. Use geometric Frobenius, $e=\chi_\ell$ corresponding to $\nu=|\cdot|_E$, and $P=-\mathrm{HT}$ with $P(e)=1$. Fix the coefficient comparison. Projective support means the entire semisimple projective class almost everywhere split. The generic case has a regular multiplicity-free sum of individually conjugate-orthogonal blocks, with ordinary WD compatibility at finite places, including the Deligne operator. The nongeneric admissibility checks are in §6.

**Imported hypotheses.** Use the global lifting, rigidity, arithmetic comparison and spectral exhaustion of [G, §§1–3, 5] with the qualifications of [R]. In particular one needs regular cuspidal matches for the degree-two and degree-three blocks in the inverse direction, and the stated forward irreducibility and local compatibility. Use [Chen–Zou, JEMS, Theorems 2.1, 2.6 and pp. 4771–72][CZ] for the generic packet inputs with their foundational qualifications. Theorem 2.1 alone is insufficient. For the double use separately the compact packet and exhaustion of [R, §5] including the ordinary local identifications over general local fields, or the corresponding line-lift result with its hypotheses. No global conjectural multiplicity formula for $SU(3)$ is assumed. The equalities below are deductions on these inputs, not an unconditional proof of the arithmetic inverse.

**Prior scope.** [Choiy–Goldberg, §5, especially p. 13][CG] already construct tempered special-unitary packets by restriction in their study of $R$-groups. [Adler–Prasad, Conjecture 1, §§2 and 6][AP] formulate the general comparison of restriction multiplicity with a Hom on component groups. [Kaletha, §4.5, Proposition 4.5.2][K] treats the product and normalization of global pairings in the refined conjectural framework. We do not claim those general principles as new. The point here is to compute the exact trace needed for each actual restriction in rank three, descend it to projective data, and prove the count from the definite group comparison. This constructs a compatible parametrization. It does not verify all endoscopic identities for a separately constructed refined LLC.

## 2. The two intrinsic groups in the generic case

Put
$$
 C=\pi_0 Z_{\mathrm{PGL}_3}(s),\qquad
 C_v=\pi_0 Z_{\mathrm{PGL}_3}(\phi_v).
$$
Centralization includes the outside action. At a finite place $\phi_v$ is the **projective ordinary** Weil-times-Deligne-$SL_2$ parameter, at a real place the regular projective real parameter. One can compute the finite object in the adjoint matrix algebra with its multiplication, or on the trace-zero Lie algebra with its inner form of the automorphism group distinguished. In the latter version the outside operation on the Lie algebra is negative transpose. Take Frobenius semisimplification retaining the nilpotent, then a Deligne completion up to conjugacy. This is not the centralizer of a Frobenius matrix, nor at $\ell$ the centralizer of the raw decomposition-group action.

In using adjoint WD, tensor-compatible comparison transports every global symmetry. More explicitly a global involution acts by an automorphism of the matrix algebra on $\Gamma_E$, commuting also with the descent on the Lie algebra. Apply WD to this endomorphism along with the bracket and the descent maps. For the finite group of symmetries one can take the simultaneous isotypic decomposition before completing Deligne strings. Equivalently apply comparison to the global blocks and transport their scalar actions. At infinity use their actions on the labelled graded lines. This defines localization $i_v:C\to C_v$ up to simultaneous conjugacy on the generic row. We justify below that the global centralizer here is already finite. The ambiguity of changing local comparison does not affect traces.

**Global calculation.** With $t$ global blocks the answer is
$$
                   C=\{\pm1\}^t/\{\pm I\}.
$$
Indeed a projective symmetry on the index-two subgroup induces a scalar self-twist by taking its commutator with matrix representatives. Determinants force exponent three and the outside action forces conjugate inversion. Such a nontrivial twist is impossible by [G, §2]. Briefly, distinct labelled weights rule out permutation of global lines. On an irreducible cubic the normalized intertwiner would cut out three conjugate lines over a cyclic cubic $M/E$, dihedral over $F$. On the normal closure, applying every field automorphism to the unit identity for the algebraic character and then taking absolute logarithms shows that sums of weights at embeddings paired by any complex conjugation are constant, with the constant fixed by summation. Products of conjugations preserve weights. On each conjugate $S_3$ extension they induce the alternating subgroup, transitive on the three extensions of an embedding of $E$. This contradicts regularity. Block scalars therefore suffice. The outside operation inverts each, leaving signs modulo simultaneous sign.

**Finite nonsplit calculation.** Define $B_v$ intrinsically as the kernel on components of the scalar-commutator map on the index-two WD group. For a matrix representative $A$ of a centralizing projectivity, compute
$$
 A D(g) A^{-1}D(g)^{-1}=\alpha(g)I .
$$
The scalar is independent of both matrix representatives. It is trivial on Deligne $SL_2$, cubic and conjugate-inverse. On base elements it is trivial by the simultaneous order-two and order-three conditions. Via class field theory and $q$ these characters are determinant translations. Write $X_v$ for the image. Then
$$
 1\longrightarrow B_v\longrightarrow C_v\longrightarrow X_v\longrightarrow1,
 \qquad B_v=\mathbf F_2^{\,d_v}/\langle m_v\rangle .
$$
Here $d_v$ counts distinct conjugate-orthogonal WD types and $m_v$ is their multiplicity vector modulo two. To prove the kernel formula, a representative commuting linearly on the index-two subgroup preserves the outside pairing up to a scalar. Rescaling by a square root makes it an isometry, unique up to sign. Orthogonal multiplicity spaces supply determinant components and general linear and symplectic spaces are connected. The simultaneous minus has component $m_v\ne0$ by odd dimension. For the converse any translating isomorphism on the index-two group can be made compatible with the outside pairing. The translated pairing has the same sign and square condition since the character kills the base and evaluates trivially on the outside square (conjugation fixes that square). On orthogonal, alternating and paired multiplicity spaces the forms of each prescribed kind are congruent. Thus $X_v$ is the full translating group. In testing parity with outside lift $s_0$ keep $B^t=B D(s_0^2)$ for a plus form, even on unramified lines.

A nonidentity translation of a reducible parameter forces three distinct lines forming one cycle, all plus, and $|X_v|=3$. For irreducible $D$, intertwiners are unique up to scalar. For the transpose adjoint $A^*=B^{-1}A^tB$, the relation $D(g)^*=D(s_0gs_0^{-1})^{-1}$ gives $A_\alpha^*\propto A_\alpha^{-1}$. If $AC'=hC'A$, adjunction and inversion thus give respectively $h$ and $h^{-1}$ in the same reversed relation. Also $h^3=1$ by determinants. Hence $h=1$. Normalize commuting generators to cube one. Evaluation of the source surjects onto $\widehat X_v$ by trivial annihilator, permuting the joint eigenspaces freely on their characters, so $|X_v|$ divides three. This uses the corrected argument [R, §1] and works above 3.

Consequently $B_v$ is the unique Sylow 2-subgroup. The possibilities for $C_v$ are $1,C_2,V_4,C_3,A_4$. In the cycle case $B_v=V_4$ and the quotient rotates its three nonidentity elements. A Sylow 3-subgroup splits the extension, giving $A_4$ without choosing a preferred generator. Always $i_v(C)\subset B_v$.

At a split place the linear centralizer is connected, so $B_v=1$ and $C_v=X_v$ is abelian of exponent three and order at most nine by linear independence of distinct eigenoperators in the nine-dimensional endomorphism space. In particular $i_v$ is trivial. Noncommuting lifts of symmetry matrices in $\mathrm{GL}_3$ do not change this conclusion for the split Hermitian group.

### A way to compute signs without selecting a determinant lift

Each nonidentity global sign $x$ has a unique representative with a one-dimensional positive space $L$ and two-dimensional negative space $U$. Write it as $+1,-1,-1$. In the projective matrix algebra the corresponding idempotents are canonical. The action of $\Gamma_E$ on the corner $\mathrm{Hom}(L,U)$ is honest, given by conjugation. Thus
$$
                     1\ \oplus\ \mathrm{Hom}(L,U)
$$
is a normalized linear model determined by $x$ and $s$. The outside pairing splits along the two spaces, since an outside similitude cannot exchange dimensions one and two. Dividing the form on $U$ by that on $L$ gives the conjugate pairing on the corner. Equivalently the model is the original representation divided by its distinguished line. This construction uses no cube root. All nonidentity tests can be done separately this way, even for three global lines. At finite nonsplit $v$ the image of $x$ has determinant bits equal to the multiplicities of plus types in this two-dimensional corner modulo two, taken modulo $m_v$. At a real place it acts by minus on the two corresponding graded positions. Replacing the representative by its negative changes no test.

## 3. Local branching, enhancements and their traces

For the negative definite global model the finite nonsplit signed determinant is $(-1)^3\det(-I_3)=1$. The group there is quasi-split. In the tempered $G_v$ packet the relevant labels are precisely $\widehat B_v=m_v^\perp$. Use [Chen–Zou, local Theorems 2.5.1(5),(6),(9), 2.5.5][L], in particular transport of the label under twists by the induced permutation of the types. At a split place start with the one GL member. The local packet downstairs is the union of restrictions, with repetitions removed.

For an actual constituent $\sigma$ let $\mathcal O_\sigma$ be the orbit of compatible labels. Here are details ensuring that the following is an ordinary trace, without a stabilizer denominator.

1. Conjugation on the bounded restriction commutant factors through $T_v/T_v^3$, finite at a finite place. Its character spaces are the self-intertwining lines by Schur's lemma, one for each **representation** self-twist. At nonsplit places this group is cyclic, so a single normalized generator yields a commutative commutant. At split tempered places normalize each intertwiner to preserve a Whittaker functional. Uniqueness forces the group law. This gives a commutative algebra also when the dual matrix lifts do not commute. Restriction is multiplicity-free, with as many constituents as actual self-twists.
2. If two members share a constituent, their central characters agree on scalar cube roots. Extend the ratio from cubes to the full local torus and twist to align the centers. A nonzero restriction intertwiner then has a nonzero determinant Fourier component under the same finite quotient. Thus the members differ by a determinant twist. Inside the packet these translations are exactly $X_v$, and the stabilizer of the label is the actual self-twist group.
3. For every $b\in B_v$ the needed trace is
$$
                  f_{\sigma}(b)=\sum_{\eta\in\mathcal O_\sigma}\eta(b).
$$
It can also be defined as the coefficient of $\sigma$ in the signed sum of the restrictions with coefficients $\eta(b)$, each upstairs member used once. In particular a coefficient can be negative. No irreducible restriction here occurs three times in one upstairs representation.

The precise local table follows. A dash in the last column means there is no nonidentity element of $B_v$.

| Situation | Orbit of upstairs labels | Number of distinct downstairs members from orbit | $f(1)$ per member | $f(b)$ for $1\ne b\in B_v$ |
|---|---|---:|---:|---|
| $X_v=1$ | $\{\eta\}$ | 1 | 1 | $\eta(b)$ |
| nonsplit irreducible, $X_v=C_3$ | trivial | 3 | 1 | — |
| nonsplit $A_4$, fixed | trivial | 3 | 1 | 1 |
| nonsplit $A_4$, moving | three nontrivial | 1 | 3 | $-1$ |
| split | trivial | $\lvert X_v\rvert$ | 1 | — |

For $A_4$ the nontrivial characters of $V_4$ induce the same irreducible of degree three, by the trivial inertia quotient of each. Its trace vanishes on 3-cycles. The three fixed-label constituents correspond to the three inflations from $C_3$. This exhausts the irreducibles since $3^2+3=12$. In the other cases use the ordinary characters of $B_v$ or of $X_v$ as applicable. Thus one can assign enhancements $\rho_\sigma$ with
$$
 \mathrm{Res}^{C_v}_{B_v}\rho_\sigma
       =\bigoplus_{\eta\in\mathcal O_\sigma}\eta,\qquad
 [\pi_\eta|_{H_v}:\sigma]
       =\dim\mathrm{Hom}_{B_v}(\eta,\rho_\sigma|_{B_v}).
$$
This verifies the branching prediction for this parametrization, without importing it as a theorem. In particular the dimension of the enhancement counts possible upstairs labels for the member, not its multiplicity in a single restriction.

**How canonical is this?** On the fixed-label side the upstairs member is generic. Fix a nondegenerate Whittaker datum downstairs, also usable upstairs since the maximal unipotents agree. Multiplicity one selects a unique constituent. Normalize self-intertwiners $I_\alpha\pi(g)=\alpha(\det g)\pi(g)I_\alpha$ on that functional. The selected constituent has trivial eigencharacter. Conjugating its space by $\pi(g)$ changes the eigencharacter to $\alpha\mapsto\alpha(\det g)$. These evaluations exhaust the dual by character separation. Hence the action of the ambient group transports the origin transitively. Such conjugation does not change the projective parameter. A canonical choice of a *particular* one of the three fixed-label constituents from the section alone, natural under this action, is impossible. The same argument applies at split places. The trace on $B_v$ is unchanged by all these choices.

This also gives a direct recognition rule **inside the packet** at a nonsplit cycle. A constituent admitting any Whittaker datum is on the fixed side. Indeed the ambient quasi-split odd unitary group has one orbit of Whittaker data, and a functional on a summand extends by zero to its restriction complement. The moving member admits none. Thus the two trace rows can be distinguished without lifting the given representation. When $X_v=1$ and $B_v=C_2$ the same test distinguishes the two characters. For $B_v=V_4$, $X_v=1$, nongenericity alone cannot distinguish the three nontrivial words. For a nontrivial sign test one can use the canonical corner of §2 and the signed restriction distribution in step 3 with that normalized parameter. This requires the ordinary $U(3)$ LLC but neither a chosen lift of $\sigma$ nor a simultaneous global normalization. At identity, degrees are given by the table. Membership in a packet, especially a singleton, is still a local representation-theoretic condition. A character table alone cannot identify an arbitrary smooth representation.

**Real places.** For the regular discrete parameter $C_v=B_v=V_4$. Of its enhancements only the compact one on the indicated space is taken. In descending order the negative definite label is $101$ by [Ichino §5.3.1][I]. It kills the simultaneous sign and gives the product of the first and third signs. In the corner test this equals $+1$ precisely when the distinguished line is in the middle, and $-1$ otherwise. There is no cubic splitting since the center times the derived group is the full real group. Orientation reversal preserves the middle position. The raw positive definite label $010$ does not kill the simultaneous sign. Using it directly would not even define a character of $V_4$ in these coordinates. Scaling first to the specified pure form resolves this issue. A centralizer computed only on the order-two Galois element at infinity would also miss the regular graded lines.

## 4. Full global multiplicities

For a generic admissible section and a tensor $\sigma=\otimes'_v\sigma_v$ of local members spherical almost everywhere, the answer is
$$
 \boxed{\displaystyle m(\sigma)=
 \frac1{|C|}\sum_{x\in C}\prod_v
       \mathrm{tr}\rho_{\sigma_v}(i_v x).}
$$
Take zero outside the specified local packets. All products stabilize. Good inert places have only the positive unramified orthogonal line with odd multiplicity among plus types. At split places the trace at identity is one even if restriction splits at infinitely many places. The restricted product uses the spherical constituent in the tail.

To see the formula, fix an aligned linear list just for the proof. The local map from global block signs $z\in\mathbf F_2^t/\langle\mathbf1\rangle$ is $M_v z$ modulo $m_v$, where the rows record plus-type multiplicities in the global blocks. This is exactly the determinant action of §2. Expanding the product selects one upstairs label at each place. Orthogonality on $C$ counts each selection with trivial total character once, all others zero. This is the generic upstairs multiplicity rule.

The passage to **full** multiplicity uses more than this expansion. As in [G, §5], take the inner product of two restricted automorphic functions along the determinant fibres, with probability measures. Its Fourier coefficients on $[T]$ are the determinant-twisted inner products upstairs. At finite level and compact type there are finitely many coefficients. A nonzero one within the aligned list forces a global determinant self-twist, excluded in §2, so evaluation at the identity is isometric on each copy and orthogonal between different words. Conversely restriction of finite spectral sums is dense by compactness, extension of continuous functions from the closed determinant-one fibre and compact-type approximation. Any additional overlapping copy has the same projective split support and aligns by the global rigidity and exhaustion hypotheses. A determinant twist changes no restricted function. This argument would fail if one simply divided by the number of local self-twists, or assumed completeness from a packet cardinality.

Let $k$ be the number of moving places and $\chi$ the product of the remaining pulled-back characters including infinity. At a moving place the three local lines are distinct, so the global block sign group injects into $V_4$ (a block is a subset of the three lines). Every nonidentity sign therefore has trace $-1$ there. For $d=|C|=1,2,4$ this gives
$$
 m(\sigma)=\frac{3^k+(-1)^k(d\,\mathbf1_{\chi=1}-1)}{d}.
$$
Thus the character average is essential. An unaveraged product over places fails even for a single fixed global section.

## 5. A two-place obstruction to factorization

Use the section of [G, §6]. For clarity, $F=\mathbf Q(\sqrt5)$, $E=F(\sqrt{-(4+\sqrt5)})$. At 3 the residue field downstairs has order nine and the radicand has nonsquare norm $11\bmod3$. At $(29,\sqrt5-11)$ it reduces to the nonsquare 14. Thus the first norm-one torus has a rank-two $\mathbf Z_3$ principal logarithm lattice and the second a cyclic reduction of order 30. Choose one nontrivial cubic $\alpha_v$ at each. Globalize three torus characters with local list $1,\alpha_v,\alpha_v^2$ at both, trivial at the other nonsplit finite places and powers $(2,1,0)$ at both infinities. Indeed a split auxiliary unit group with injective reduction on $\mu(E)$ cancels each prescribed torsion product by character extension. The only rational elements in the full compact unit subgroup are these roots of unity, so extension on the compact torus quotient gives the characters. Pull back along $q$. This supplies the three-line example, independently of a higher-degree inverse GL conjecture.

Keep all other local members fixed and take one fixed-label constituent F or the moving one M at each marked place. Both real signs together are trivial. The multiplicity matrix in order F, M is
$$
                          \begin{pmatrix}1&0\\0&3\end{pmatrix}.
$$
Its determinant is three, whereas any product of scalar functions of the individual local choices has rank at most one. Changing the second real ordering to $(2,0,1)$ and redoing the torsion correction gives instead $\left(\begin{smallmatrix}0&1\\1&2\end{smallmatrix}\right)$. Even in the first matrix the lower right entry three does not mean three local copies. It counts the three equal pairs of nonzero words. There are nine distinct F,F tensors for the two marked choices, each of multiplicity one. The weighted local dimension check $9+3=12$ equals the nine contributions of the zero pair after branching plus three more admitted words.

## 6. Why one must restore the Arthur grading

Normalize by the unique fixed singleton when the other two lines form a nonfixed conjugate-dual pair. This normalization is intrinsic, by ratios to that line. In the double case the evaluated list is
$$
 \{x,1,xe^{-1}\},\qquad xx^c=e,\qquad |2P_j(x)-1|\ge3
$$
at every embedding, with the inequality imposed on the weights. Write $X$ for the corresponding algebraic Hecke character and $\xi=X\nu^{-1/2}$. The ratio of the two paired lines singles out the positive shift. The two have different absolute sizes, hence no cubic translation preserves the list. On normalizing the middle scalar to 1 the outside action on the diagonal torus of the pair is $(a,b)\mapsto(b^{-1},a^{-1})$. The fixed torus $(a,a^{-1})$ is connected. Therefore $\pi_0 Z(s)=1$. The same problem occurs with evaluated finite nonsplit local data. It would be impossible to recover an alternating zero/one multiplicity from an average over this trivial group of honest nonzero character degrees.

The repair is canonical on this row. Require an automorphism to commute with the nonzero map from the lower to the higher Tate exponent in the pair, or equivalently restore the formal Arthur doublet. The line of such maps in the graded linear algebra suffices **with pointwise centralization**, since preserving it setwise imposes nothing. This is not a Galois-equivariant map between distinct characters. It is an operator of prescribed Tate degree. Its centralizer in the fixed torus is $a=a^{-1}$, giving $C^{\rm str}=\mu_2$. No scalar choice enters. Locally the same Arthur centralizer gives the nontrivial sign at nonsplit places and trivial component group at split places. The ordinary quotient Q has zero nilpotent, while the tempered member T has standard WD $1\oplus\xi S_{2,D}$. Both restrict irreducibly by the absence of self-twists, and cannot overlap. The component group in this calculation belongs to the **string**, not to the ordinary parameter of Q.

Use the compact double packet input of [R, §5], compare [Bellaïche–Chenevier, Appendix A.9–10][BC] for the reported Rogawski formula. Give the generator trace $+1$ on Q and at split places, $-1$ on T and at each compact place. Then the multiplicity for a tensor with T-set $S$ is
$$
          \frac{1+W(\xi)\prod_v f_v(-1)}2
           =\frac{1+W(\xi)(-1)^{[F:\mathbf Q]+|S|}}2 .
$$
The global root character can equivalently be written with local epsilon factors for coherent additive data. This is a signed projection, not a trivial-character projection in general. Toggling one fresh inert place reverses the answer while keeping the evaluated section. For the triple $\{e,1,e^{-1}\}$ the full string centralizer is projectively trivial and only constants occur once by [G, §5]. The shape checks cannot be dropped. The regular projective list $\{e^2,1,e^{-2}\}$ has the same connected evaluated-centralizer behavior but is inadmissible.

**Conclusion.** In the generic case the count uses intrinsic projective component groups and canonical restricted traces. It is independent of the lift used to prove it. It is neither a canonical selection of local representations from a bare section nor a construction of a local correspondence without packet input. In the nongeneric case the section determines the admissible grading in this rank, but taking components before restoring it can destroy the multiplicity test.

## 7. Finite controls

This script checks the actual semidirect product, character norms, both two-place tests and the averaged formula by independent word enumeration. It does not test the automorphic inputs.

~~~python
from itertools import product
from collections import Counter
V=(0,3,5,6)
def rot(a,k):
    for _ in range(k):
        a=((a<<1)&7)|(a>>2)
    return a
A=list(product(V,range(3)))
def mul(x,y):
    a,i=x
    b,j=y
    return a^rot(b,i),(i+j)%3
assert all(mul(mul(x,y),z)==mul(x,mul(y,z)) for x,y,z in product(A,repeat=3))
def trace(a,i):
    return 0 if i else sum((-1)**((a&b).bit_count()) for b in V[1:])
assert Counter(trace(*x) for x in A)=={3:1,-1:3,0:8}
assert sum(trace(*x)**2 for x in A)==12
for d,L in [(1,[0,0,0]),(2,[0,1,1]),(4,[3,5,6])]:
    for k in range(7):
        cnt=Counter()
        for w in product(L,repeat=k):
            a=0
            for b in w: a ^= b
            cnt[a]+=1
        for b in ({0}|set(L)):
            assert d*cnt[b]==3**k+(-1)**k*(d*(b==0)-1)
for goal,want in [(0,[[1,0],[0,3]]),(3,[[0,1],[1,2]])]:
    rows=[[0],list(V[1:])]
    got=[[sum((x^y)==goal for x in X for y in Y) for Y in rows] for X in rows]
    assert got==want
assert 11**2%29==5 and pow(14,14,29)==28 and 11%3==2
print("all controls passed")
~~~

[G]: https://github.com/jawest/langlands-atg/blob/80afe20f62fe307f408add32fe216abda0536e78/research/reductive-reciprocity/FIELD-CUT-SU3-GLOBAL-TRIAL.md
[R]: https://github.com/jawest/langlands-atg/blob/80afe20f62fe307f408add32fe216abda0536e78/research/reductive-reciprocity/FIELD-CUT-SU3-ALL-CM-REFEREE.md
[CG]: https://arxiv.org/pdf/1605.05299#page=13
[AP]: https://arxiv.org/pdf/1806.03635#page=3
[K]: https://arxiv.org/pdf/1501.01667#page=69
[CZ]: https://ems.press/content/serial-article-files/51452?nt=1#page=9
[L]: https://arxiv.org/pdf/2008.01771#page=7
[I]: https://arxiv.org/pdf/2002.09148#page=13
[BC]: https://arxiv.org/pdf/math/0602340#page=229
