# A Galois formulation of the octagon: five local tuples, but eight at the coefficient prime

There is a distinction between two meanings of “all local data” even **before** asking for automorphic representations. Here is a version of the [eight-class example](FIELD-CUT-E8-STRICT-EIGHT.md) that does not require any claim in the December manuscripts. It uses the finite calculation in [the octagon audit, §§1–5](FIELD-CUT-STRICT-EIGHT-REFEREE.md). In particular there is no assumption that Frobenius data carry a canonical lift to a conjectural global group.

## Statement

Put $K=\mathbf Q(\alpha)$ with $\alpha^4-\alpha+1=0$. Fix $\ell$. Work with continuous homomorphisms from $\Gamma_K$ to split $E_8(\overline{\mathbf Q}_\ell)$ defined over finite coefficient extensions, unramified outside finite sets and with reductive Zariski closure (reductive identity component). Compare up to conjugacy over the algebraic closure. An exterior here means equality of **semisimple conjugacy classes** at all but finitely many Frobenius elements, not equality of one chosen trace. A raw local tuple uses conjugacy of the actual restriction to each decomposition group, by one conjugator per place.

For each of two choices of a quadratic character there is a family of eight distinct classes, in four exteriors. In this Galois category **each exterior contains exactly two classes**, counting all competitors. Within each pair the two maps are conjugate element by element. The following are the numbers of distinct raw local tuples among the eight maps:

| Scalar twist | Odd $\ell$ | $\ell=2$ |
|---|---:|---:|
| $\sqrt\alpha$ | 8 | 8 |
| $\sqrt{1+4\alpha-8\alpha^2}$ | **5** | **8** |

For the five-tuple entry the fibre sizes are $1,1,2,2,2$. Thus in that case three pairs of global homomorphisms are conjugate on **every decomposition group** but not globally. In the right column the restriction to inertia at the unique dyadic place alone distinguishes all eight. This difference concerns actual $\ell$-adic maps, **not** a change of the predicted automorphic multiplicity with $\ell$.

## Construction and the size of the torus

Use $C=\mathbf Q(\zeta_{32})$, $L=KC$, and the torus, lattice, signed-cycle section and scalar $z$ of the linked notes. In particular $\Omega=\mathrm{Gal}(L/K)=C_8\times C_2$ acts on the cocharacters by the coordinate cycle $P$ and $s=-1$. The section is algebraic: the signed orthogonal matrices and their spin lifts can be chosen over $\overline{\mathbf Q}$. The computations in turns use roots of unity, transported to the coefficient field. Conjugacy and nonconjugacy for these finite pairs are unaffected by extension of algebraically closed fields of characteristic zero: the transporter is an algebraic variety, and compact conjugacy of compact pairs agrees with complex conjugacy.

Take the [algebraic Hecke character and its local normalization](FIELD-CUT-STRICT-EIGHT-REFEREE.md#1-the-actual-map-at-two) of $C$ with angular type $(u/\bar u)^{32k}$ at one pair, $k>0$, unramified at every finite place. Take its $\ell$-adic avatar by class field theory; see [Algebraic Hecke Characters](https://math.stanford.edu/~conrad/DarmonCM/2011Notes/algebraic%20Hecke%20characters.pdf). Compose with the cocharacter $v=(2,4,\ldots,256)$ and corestrict from $\Gamma_C$ to $\Gamma_{\mathbf Q}$ in the torus with this finite action. Multiply by the section and restrict to $\Gamma_K$. Multiply by the indicated quadratic character with values in $\{1,z\}$ and then by each of the eight normalized cocycles inflated from $\Omega$. These are homomorphisms by the crossed homomorphism identity. The last two twists disappear on a finite-index subgroup of $\Gamma_L$.

We need a precise density assertion. On $\Gamma_C$ the corestriction is the product of the conjugate characters in their translated directions. At the embeddings of $C$ the local algebraic exponents of this product run through
$$
                           \pm64k P^j v,\quad 0\le j<8
$$
up to the reciprocity convention and ordering: the two opposite terms add because both the angular exponent and the action on the cocharacter change sign. Norm pullback to $L$ repeats the labels over embeddings extending each one. These vectors span in characteristic zero: the circulant polynomial $2\sum_{j=0}^7(2X)^j$ has no eighth root of unity as a zero.

Consequently the image of $\Gamma_L$ is Zariski dense in $T$. Otherwise a nonzero integral character of $T$ would have finite image, hence zero local exponents at **every** embedding above $\ell$. To see the last assertion directly, on a small open subgroup of local units the logarithm of the character is the linear combination of the embeddings with the indicated exponents. Distinct embeddings are linearly independent and the logarithms span the local field. The same argument works after passage to any finite-index subgroup. At $\ell=2$ every embedding of $L$ belongs to the **same place**, as the totally ramified degree-16 cyclotomic completion and the unramified quartic are disjoint. In this case even inertia over $L$ at that one place has torus-dense image. The global closures in question are finite extensions of the torus.

## Exhaustion from Frobenius, without a packet hypothesis

Let $\rho$ be one map and $\rho'$ an arbitrary competitor in the category above. Chebotarev and continuity give equality of every regular conjugation-invariant function on their values on $\Gamma_K$ (one may use fundamental characters). This is a closed algebraic condition on the joint image, so persists on the joint Zariski closure over $\Gamma_L$. Write that closure as $Y$. Its first projection is $T$ and its second projection has reductive identity component, since restriction to the finite-index subgroup preserves the identity component.

Every point in the kernel of the first projection has second coordinate unipotent: its adjoint characteristic polynomial is that of the identity, and the adjoint representation is faithful. These second coordinates form a normal algebraic subgroup of the second projection. Its identity component is trivial by reductivity, and there is no nonidentity unipotent of finite order in characteristic zero. Hence the first projection is an isomorphism of algebraic groups (characteristic zero). This kernel argument is important: equality in the adjoint quotient alone does not imply that an arbitrary element over the identity is the identity.

Thus $Y$ is a graph over $T$. The second projection of this graph lies in a torus; conjugate it into $T$. Equality of invariant functions on semisimple elements gives Weyl conjugacy pointwise. The finitely many equalizers with Weyl elements are closed and cover the irreducible torus, so one Weyl element works simultaneously. After conjugating, the two homomorphisms agree on $\Gamma_L$.

They now act identically by conjugation on the dense torus image there; their difference takes values in $T$ and factors as a cocycle on $\Omega$. Residual simultaneous conjugation is precisely a torus coboundary. By [the three-bit calculation](FIELD-CUT-STRICT-EIGHT-REFEREE.md#2-three-bits-without-a-lattice-search), $H^1(\Omega,T)$ has eight elements and the difference with bits $001$ is the only nonzero one invisible on every cyclic subgroup. The first two bits really are detected by invariant traces on entire cosets of the dense image, not merely by nonvanishing in cyclic cohomology. This proves exhaustion and the exact pairing. Conversely the cyclic coboundaries already give conjugacy element by element.

## Why the coefficient prime changes the answer

Outside 2 every local Weyl image is cyclic. A single torus conjugation works on the entire preimage of that cyclic subgroup for each paired difference. This applies even above an odd coefficient prime, with no assertion of finite inertia there.

At 2 for odd $\ell$ the local restriction of the avatar on $\Gamma_{C_2}$ is trivial: inertia acts trivially and the value on $1-\zeta_{32}$ is one by the principal relation. Representatives for corestriction can be taken in the dyadic decomposition group, so its toral correction there is trivial up to conjugacy. The actual restrictions are the finite pairs checked in [§§3–5](FIELD-CUT-STRICT-EIGHT-REFEREE.md#3-fixing-the-lifts-and-their-signs). The scalar for $\alpha$ is independent on inertia, while $1+4\alpha-8\alpha^2$ is a dyadic square. This proves the left column. In particular the second example does not need a nontrivial dyadic scalar to produce local collisions.

At $\ell=2$, any conjugator of two restrictions on inertia must centralize the common torus-dense image of inertia over $L$, since the eight cocycles vanish there. It therefore lies in $T$. Inertia over $K$ maps onto **all** of $\Omega$, so this conjugator would make the difference a global coboundary. This proves the right column. Replacing a coefficient-place representation by a finite Weil component before making this argument would discard precisely the information used in the proof.

## What is not claimed

No conclusion about pinned multiplicities follows from this argument. Nor is the mere failure of elementwise conjugacy to imply global conjugacy new: see [Larsen, §3](https://citeseerx.ist.psu.edu/document?doi=f959c42641c07f83498c45a2b041e57c53c2e7ae&repid=rep1&type=pdf#page=9). For related local Weil questions in a different group see [Chenevier–Gan](https://arxiv.org/abs/2303.15897). The specific test here is the exact global fibre, its decomposition-group fibres and the change when the coefficient prime meets the noncyclic place. A prior-art review of that combination is still needed.
