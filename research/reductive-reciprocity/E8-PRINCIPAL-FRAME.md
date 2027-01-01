# A principal archimedean parameter with a 256-element fibre

The [orthogonal-frame construction](E8-FOUR-COPIES.md) admits an angular realization over $\mathbf Q$. The aim is to keep the same large fibre **at the infinitesimal character of the trivial coefficient system**, not just at a regular unitary radial character. The change is to make the inversion field imaginary, then lift each sign through a determinant-one dihedral representation.

**Claim for review.** There are 256 pairwise globally nonconjugate bounded ordinary Weil maps into split $E_8$ with the same entire local tuple, principal first exponent at infinity, and zero finite Deligne maps. Conditional on the exterior, weight and discrete-spectrum formulas used in [the frame note](E8-FOUR-COPIES.md), the fibre has exactly that size and the pinned discrete multiplicity is 256. This is not a full-image position: its connected image is a maximal torus. In particular the [full principal theorem](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L46321-L46333) does not predict multiplicity one for it. No claim of cuspidality or of a canonical basis of the multiplicity space is made.

## 1. An odd angular vector

Use the orthogonal root frame $e_i$ and the lattice
$$
  (e_i,e_j)=2\delta_{ij},\qquad
  \Lambda=\mathbf Z^8+\tfrac12\,{\rm RM}(1,3)
$$
of the frame note. Take
$$
 k=(1,5,5,5,5,7,19,27),\qquad
 \lambda=\tfrac12\sum_{i=0}^7 k_i e_i .
$$
The all-ones codeword puts $\lambda$ in the lattice. It is regular: the axes pair to $\pm k_i$, and on each affine plane the sixteen signed half-sums of its four entries are nonzero. The short check below uses the actual planes, not arbitrary four-subsets. The squared length is $1240/2=620$. To see that this is the principal orbit, move it to the dominant chamber. Every simple root pairing is a positive integer. Subtracting $\rho^\vee$ therefore leaves a dominant cocharacter. The 120 positive values among the root pairings of $\lambda$ have sum $1240$. For any regular dominant integral cocharacter this sum is $2(\rho^\vee,\lambda_{\rm dom})$. Thus
$$
 (\rho^\vee,\lambda_{\rm dom})=\|\lambda_{\rm dom}\|^2,
$$
which forces $\lambda_{\rm dom}-\rho^\vee=0$: its pairing with the strictly dominant $\lambda_{\rm dom}$ is positive if it is nonzero. The latter follows also by expanding $\lambda_{\rm dom}$ in simple coroots with strictly positive coefficients.

## 2. The lift

Take $M=\mathbf Q(i,\sqrt{17},\sqrt{89},\sqrt{257})$. Map the four respective radical flips to the masks
$$
                 255,\quad177,\quad210,\quad116 .
$$
They span the rank-four maximizer in the frame note, since their sum by XOR is 232. The fields are independent by valuations and sign. Every decomposition subgroup is cyclic: the three positive generators are squares at two, and at each odd ramified prime the other positive generators and $-1$ are squares. Elsewhere use unramifiedness or the archimedean decomposition group. Complex conjugation is the all-flip mask. The eight column characters are distinct, and are exactly the characters nontrivial on inversion. Thus their eight quadratic fields $E_i$ are imaginary.

Write $C_E$ for the idèle class group, $C_E^1$ for its norm-one subgroup. For coordinate $i$ choose a unitary character $\theta_i$ of $C_{E_i}$ whose restriction along $C_{\mathbf Q}$ is the quadratic character $\eta_i$ of $E_i/\mathbf Q$, and whose angular character at infinity is $z\mapsto(z/|z|)^{k_i}$. Here is an existence argument. In $C_{E_i}^1$ the image of $C_{\mathbf Q}^1$ is injective and meets the archimedean circle exactly in $\{\pm1\}$. Indeed a principal multiplier identifying a circle idèle with a rational idèle must itself be rational, by comparing its finite coordinates with their conjugates. After this rational adjustment the finite coordinates are one and the real component is a sign. Both prescriptions take $-1$ to $-1$. Their product defines a continuous character on the product of the two compact subgroups. Extend by the character extension theorem for locally compact abelian groups and make the positive archimedean radial factor trivial. This agrees with $\eta_i$ also on the positive real factor. Finite-place ramification is confined to a finite set by continuity.

Via Weil reciprocity take $\pi_i={\rm Ind}_{W_{E_i}}^{W_{\mathbf Q}}\theta_i$. Its determinant is $\eta_i$ times the character of the transfer. Indeed the determinant on a coset basis is the permutation sign times the product of the two character values in its monomial matrix. That product evaluates the character on the group transfer, which under class field theory is the diagonal inclusion of idèle classes. Thus the determinant is $\eta_i^2=1$. The two coset lines give the standard torus and normalizer in $\mathrm{SU}(2)$ with the desired sign character. No order-two lift of a single Weyl reflection in $\mathrm{SU}(2)$ has been assumed.

Multiply these eight maps in the commuting rank-one subgroups for the frame roots. They commute because the roots are strongly orthogonal, and their coroot circles have exactly the frame coordinates above. The compact product map may have a finite central kernel; its Weyl action on the eight lines is still the prescribed sign action. Order the two lines at infinity to read the positive winding. On the complex Weil line the map is
$$
 z\longmapsto\prod_i e_i((z/|z|)^{k_i})=\lambda(z/\bar z).
$$
Thus the **first exponent** is $\lambda$, not $2\lambda$, in [the manuscript convention](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L10000-L10022). The connected Lie image contains this angular direction and is invariant under the sign group. Projecting onto each of the eight distinct characters recovers every axis since no $k_i$ vanishes. Hence $S=T$. Pull back the map by the [Weil projection](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L528-L584); every finite Deligne map is trivial. Multiplying the eight windings by a common odd positive integer gives further regular integral examples, but only multiplier one is principal.

## 3. The field profile

All the cyclically trivial classes of the frame calculation are now twists of this map. They have simultaneous conjugators on each local image, not just on individual Frobenius elements. No distinct two are globally conjugate since they agree on the Weyl kernel, whose connected image is $T$. In particular the cohomology lower bound needs neither exterior recovery nor a global trace formula.

For any number field $K$ put $H={\rm Gal}(M/(M\cap K))$. The connected torus remains full. If $H$ omits inversion, a column character is trivial on $H$, so the image is nonelliptic. Otherwise use [the restriction calculation](E8-FOUR-COPIES.md) and the [weight argument](E8-CYCLOTOMIC-SYMMETRIES.md). Conditional on those inputs the pinned discrete counts are
$$
\begin{array}{c|cccc}
 \dim_{\mathbf F_2}H\quad(255\in H)&4&3&2&1\\\hline
 n_K&256&16&1&1 .
\end{array}
$$
They are zero in the nonelliptic case. For example successively adjoining $\sqrt{257},\sqrt{89},i$ gives **$256\to16\to1\to0$** from the rational starting field. This recomputes the entire fibre at each stage, not a claim that 256 copies of one vector space descend individually.

## 4. A small certificate

~~~python
from itertools import product
k = [1,5,5,5,5,7,19,27]
def span(rows):
    a = [0]
    for x in rows:
        a += [x ^ y for y in a]
    return a
planes = [m for m in span([255,170,204,240]) if 0 < m < 255]
positive = k[:]
for m in planes:
    vals = [x for j,x in enumerate(k) if m >> j & 1]
    assert len(vals) == 4
    for signs in product([-1,1], repeat=4):
        z = sum(a*b for a,b in zip(vals,signs))
        assert z and z % 2 == 0
        if z > 0:
            positive.append(z//2)
assert len(positive) == 120
assert sum(positive) == sum(x*x for x in k) == 1240
B = [255,177,210,116]
assert len(set(span(B))) == 16 and 232 in span(B)
assert len({tuple(m >> j & 1 for m in B) for j in range(8)}) == 8
for p in [17,89,257]:
    assert p % 8 == 1
    for q in [17,89,257]:
        if p != q:
            assert pow(q,(p-1)//2,p) == 1
~~~
