# Five places distinguish three different questions about a packet

**Proposed comparison, for review.** In the [two-copy experiment](CENTRAL-TWIST-TWO-COPIES.md) one can change a local label at the dyadic place, compensate for it at 3, and then freely change the label at 41. This is not a parity rule on the total number of changes. The control separates the number of global indices from the number of allowed members and from the multiplicity per member.

Fix the neutral marking and the same Whittaker character throughout. Let $S\subset\{2,3,5,11,41\}$ be the places where the other constituent is chosen, retaining the generic one elsewhere. Put $r=|S\cap\{2,3,5,11\}|$. For the quaternion lifts with $c=1,73$, respectively, the proposed answer is

$$
 m_c(S)=\begin{cases}
 0 & r\text{ odd},\\
 1 & r\text{ even},\ c=1,\\
 2 & r\text{ even},\ c=73.
 \end{cases}
$$

The first argument computes cuspidal multiplicity by classical restriction. The second predicts discrete multiplicity under the cited, unverified manuscripts. Neither argument uses the other count.

## 1. Classical test

Use the notation and restriction formula of [§§1–3](CENTRAL-TWIST-TWO-COPIES.md). Write $\chi_d$ for the character of the radicand d. The nonidentity character of the local determinant quotient is $\eta_v$ in this table.

| v | Local square-class data | $\eta_v$ | Does $\chi_{2,v}$ detect the other coset? |
|---|---|---|---|
| 2, 3 | 2 and 3 independent; 73 square | $\chi_{2,v}$ | yes |
| 5, 11 | 2 nonsquare unit | $\chi_{2,v}$ | yes |
| 41 | 2 and 73 square units; 3 nonsquare | $\chi_{3,v}$ | no |

Each $\eta_v$ is a self-twist of the local inducing cusp. At the first four places use the global self-twist $\chi_2$; at 41 use $\chi_{3c}$, not necessarily $\chi_3$ globally. Thus all five toggles exist by index-two restriction. The stabilizer of each orbit of ambient lines for the component projector is $\langle\chi_2\rangle$. Its eigenvalue on the modified line is $(-1)^r$. There is one orbit for the first field and two for the second. This gives the displayed count.

One must not assume that every member is globally generic for the fixed Whittaker character. The character singles out the reference line, and right translations compute the other signs.

## 2. Which local labels are these?

Assume the local dictionaries in the cited papers. Start with the determinant-one quaternion representation and its dihedral cusp on PGL₂; the local linear parameter is the quaternion map by automorphic induction. At finite places use [Fargues–Scholze IX.7.4](https://arxiv.org/pdf/2102.13459#page=338) on GL₂. Apply [XXI, foundation:central](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXI/paper.tex#L47714-L47761) first to $\mathrm{GL}_2\to\mathrm{PGL}_2$ and then to $G\to\mathrm{PGL}_2$. The first comparison determines the $\mathrm{SL}_2$-valued Weil map: any $\mathrm{GL}_2$ conjugator can be rescaled to determinant one. The second gives the same infinitesimal parameter for every constituent on G via the dual inclusion. The Weil image is finite, so the adjoint action has no eigenvalue of the required nonunit modulus for a nonzero monodromy operator. There is only the zero orbit, and the infinitesimal parameter suffices. At infinity use the full-map assertion of the same lemma; the centre field splits over the reals and the image of complex conjugation in the quaternion group is central.

The [Whittaker lemma of XXI](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXI/paper.tex#L49660-L49683) identifies the generic constituent with the trivial label. For the other label we can compute the ordinary local centralizer modulo fixed centre directly. Project to $\mathrm{PGL}_2(\mathbf C)$. Its image consists of projective centralizers for which the quaternion commutator sign, mapped into C by z, is a coboundary. The kernel of projection is exactly the fixed centre. A sign giving a coboundary must vanish on the kernel of the local action on C.

* At 2 and 3 the projective local image is the full Klein group. Its centralizer is that group, and its commutator pairing gives all four local characters of the Klein quotient. By the alternating-cocycle calculation of [the stabilizer note](CENTRAL-TWIST-STABILIZERS.md), exactly 1 and $\chi_{2,v}$ become coboundaries. The image therefore has two elements.
* At 5, 11 and 41 the projective image is cyclic of order two. Its centralizer is the normalizer of a torus. Inverting a lift produces the sign of the nonsplit quadratic extension; this factors through the local cyclic action on C and is a coboundary there. Both components survive.

In all five cases the component group modulo fixed centre is of order two. With neutral weight, [XXI’s ordinary labels](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXI/paper.tex#L49771-L49803) therefore leave exactly one nontrivial sign. Taking the external dual as in [XXII](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L1217-L1243) does not change it. The other constituent bears this sign. As an independent route, apply [XXI, endo:central](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXI/paper.tex#L54035-L54070) with matching pinnings and identity insertion. The identity insertion gives a sum, not by itself an identification of the individual generic line.

## 3. Pull back to the global symmetry

The two finite-image counts in [§4](CENTRAL-TWIST-TWO-COPIES.md) also exhaust the bounded indices **if** one assumes [XXII linear recovery](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L619-L680) and its [perfect-kernel property](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L552-L564). Indeed the adjoint decomposes into the same three nontrivial quadratic lines. Rescaling the three orthogonal eigenlines and correcting the determinant gives one projective conjugator. The difference is central and factors through Weil. On the Weil group of the compositum of the two Klein fields it is a homomorphism trivial at all places by local conjugacy (both the original derived action and the action on C are trivial there up to centre). Global class field theory reduces it to the finite quotient already counted. Boundedness at the good places excludes a nontrivial Arthur factor as in [XXII, weights:pinned](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L121750-L121806).

Since $K^1=0$, the projected [global counting symmetry](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L821-L858) consists of the two projective quaternion elements with commutator characters 1 and $\chi_2$. Indeed a globally trivial C-class must restrict trivially over E, and among the E-characters only 1 and $\chi_2$ have trivial class. The simply connected preimage has order four; its central sign acts trivially on neutral labels. A second index obtained by central twist has the same commutator map and action.

The nonidentity projective symmetry therefore lands in the other component at 2, 3, 5 and 11. At 41 it commutes with the lift and lands in the identity component. Thus the diagonal invariants of the tensor of signs have dimension $(1+(-1)^r)/2$ **for each index**. With the [type-A unit formula](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L352-L363) this gives the same answer. This is a consistency check at one marked group, not an identification of the two global theories.

## 4. Regression controls

Exactly 16 of the 32 modifications occur in either row, accounting for 16 and 32 copies respectively. The single toggle at 41 must survive; a single toggle at 2 must fail; the pair at 2 and 3 must survive. Counting only total parity, averaging at each place separately, or identifying all locally conjugate parameters gives a different prediction somewhere.

~~~python
from itertools import product
assert 73 % 8 == 1 and 73 % 3 == 1
for p in (5, 11):
    assert pow(2,(p-1)//2,p) == p-1
assert [pow(a,20,41) for a in (2,3,73)] == [1,40,1]
for copies in (1,2):
    def m(bits):
        return copies if sum(bits[:4]) % 2 == 0 else 0
    counts = [m(bits) for bits in product((0,1), repeat=5)]
    assert counts.count(0) == 16 and sum(counts) == 16*copies
    assert [m(t) for t in [(0,0,0,0,1),(1,0,0,0,0),(1,1,0,0,0)]] == [copies,0,copies]
~~~

These checks test only the finite table. The priorities for independent review are the rational image and cuspidal projector, the translation of automorphic induction to the normalized local parameter even at 2 and 3, and the exhaustion of global indices.