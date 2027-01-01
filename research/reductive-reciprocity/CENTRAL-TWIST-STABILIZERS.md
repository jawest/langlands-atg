# Two strict fibres, one index each: the central quotient need not act freely

**Proposed rank-one test for the definition.** The same quasi-split group over $\mathbf Q$ has two finite-image examples in which the locally trivial central twisting group has order two. In the first it fixes a strict class. In the second it exchanges two strict classes. Both fibres give **one** counting index. In the first example, keeping only exact global centralizers would predict a discrete member that the corrected symmetry excludes.

The finite and cohomological calculations below do not require an exceptional-group conjecture. The packet and discrete-spectrum conclusions use the local rules and type-A multiplicity theorem of the December manuscripts as hypotheses. This is a worked test of their definitions, not a claim to a new classification theorem.

## 1. Fix the group, vary the parameter

Use the [norm-one torus example](norm-one-torus.md). Put
$$
 E=\mathbf Q(\sqrt{13},\sqrt{17}),\quad B=\mathrm{Gal}(E/\mathbf Q)=\mathbf F_2^2,\quad
 C=(\mathbf C^\times)^B/\mathbf C^\times,\qquad z=[x\mapsto(-1)^{x_1}].
$$
Coordinates record changes of sign in the displayed order. The action on functions is translation. The order-two element z is B-fixed. Take the connected complex dual
$$
 D=(\mathrm{SL}_2\times C)/\langle(-I,z)\rangle .
$$
The pinned action is trivial on $\mathrm{SL}_2$ and acts on C as above. This based root datum defines a quasi-split group G. The center of D is C, its derived group is an embedded $\mathrm{SL}_2$, and its adjoint group is $\mathrm{PGL}_2$. In D the element $-I$ of the derived group equals z. We use the neutral coherent marking and one fixed Whittaker datum. No symmetry permuting the two labels of B is taken as a conjugation.

Recall from the torus calculation that all decomposition groups in B are cyclic. The [central twisting kernel of XXII](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L790-L816) is
$$
 K^1(D)=H^1(B,C)\simeq H^2(B,\mathbf C^\times)\simeq\mathbf Z/2
$$
via inflation. Indeed restriction of any locally trivial class to the Weil group of E is a homomorphism trivial on all local images, hence trivial by global class field theory. Conversely cyclic subgroups have zero second cohomology with divisible trivial coefficients, and the permutation torus restricts to a product of induced tori. The same argument for finite-image Galois classes uses Chebotarev. For a linear form $\chi$ on B the connecting cocycle of $z^{\chi(g)}$ is $(-1)^{g_1\chi(h)}$. Its alternating part shows
$$
                 [z^{g_1}]=0,\qquad [z^{g_2}]\ne0 .
$$

For either $(a,b)=(13,17)$ or $(5,29)$ choose a lift of the biquadratic quotient to the quaternion group $Q_8\subset\mathrm{SL}_2$. Here is an existence check. The two generator lifts square to $-1$ and anticommute, so the obstruction is the sum of the three Brauer symbols $(a,a)+(a,b)+(b,b)$ by the section using ordered products of the lifts. Equivalently use [the quaternion embedding criterion](https://www.shu.bg/wp-content/uploads/teachers/storage/260/318.pdf#page=12). The self-symbols vanish since each integer is a sum of two squares and $(a,a)=(a,-1)$. The mixed symbols vanish by
$$
        17=15^2-13\cdot4^2,\qquad 29=7^2-5\cdot2^2.
$$
Every lift is onto since no proper subgroup surjects on the Klein quotient. Call the two maps q and q′ after adjoining the **same** B-coordinate for the pinned action on D. They are bounded ordinary positions via the finite Galois quotient, with zero Deligne action. Their adjoint centralizers are the respective Klein four groups, so they are elliptic. They can equally be read as geometric Artin maps after a coefficient identification.

## 2. The stabilizer, not a uniform division by two

For a position p let $J_p=(D_{\rm ad})^p$. The inverse-commutator map
$$
 \delta_p:J_p\longrightarrow H^1(W_{\mathbf Q},C)
$$
is [XXII, symmetry of an index](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L821-L854). Its image intersected with $K^1$ is precisely the stabilizer in $K^1$ of the strict class: the equation expressing a conjugacy with a central twist is the commutator equation, and a coboundary is removed by changing the lift centrally. The image in $J_p$ of the exact centralizer is $\ker\delta_p$. The symmetry used for counting instead lifts $\delta_p^{-1}(K^1)$ to the simply connected cover.

For q an element $s=(s_1,s_2)\in J_q=B$ has commutator
$$
                z^{s_1 g_2+s_2 g_1}.
$$
Thus $\delta_q$ maps **onto** $K^1$. The exact centralizer projects only onto $\langle(0,1)\rangle$, but the counting symmetry $S^+(q)$ is the full preimage of B, namely $Q_8$.

For q′ put $E'=\mathbf Q(\sqrt5,\sqrt{29})$, with quotient B′. Now the same commutators are characters of B′. The fields E and E′ are linearly disjoint. Restriction to the Weil group of E kills the action on C, but no nontrivial one of these commutators: all three nonzero forms survive on B′. Thus the intersection with $K^1$ is trivial, and $S^+(q')=\{\pm I\}$.

## 3. Exhaust the fibres, rather than just exhibiting orbits

Here we fix the **whole tuple** of q or q′ in turn. In either case the adjoint projection of a competitor is globally conjugate to the given one. Indeed it is locally conjugate everywhere. In the three-dimensional adjoint representation, [linear recovery on the marked tower](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L619-L680) gives the same sum of the three nontrivial quadratic characters of the corresponding Klein group. For finite Galois parameters this follows directly by characters. The three lines are mutually orthogonal and nondegenerate. Rescale the lines and correct a determinant by a sign to obtain an $\mathrm{SO}_3$ conjugator, hence a $\mathrm{PGL}_2$ conjugator. Lift it to D. The remaining difference is a central cocycle; it factors through Weil by [perfectness of the arithmetic kernel](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L552-L564).

* For q, on restriction to the Weil group of E the original derived image is central. Every local conjugacy thus makes the difference trivial there, since E kills the action on C too. Global class field theory forces the cocycle to factor through B. Hence it belongs to $K^1$, and §2 shows it produces only **one strict class**.
* For q′ do the same first over the compositum EE′. The difference factors through $B\times B'$. On $\{1\}\times B'$ it is a homomorphism. For every element there choose an unramified prime realizing it. The pinned action is then trivial, and conjugating a lift of a fixed projective quaternion element can only change it by a sign. Consequently the homomorphism has values in $\langle z\rangle$. All four such characters of B′ are realized by the global quaternion commutators. Conjugate to remove it. The remaining cocycle factors through B, so the strict fibre is **one free orbit of size two**.

Here $\{1\}$ denotes the trivial subgroup. In both arguments local equality also excludes any extra Deligne component. The two rows concern **different** local tuples, not competing parameters in the same fibre.

| Position | Strict classes over its tuple | Stabilizer in $K^1$ | Counting indices | $S^+$ | Pinned discrete count |
|---|---:|---:|---:|---|---:|
| q | 1 | 2 | 1 | $Q_8$ | 1 |
| q′ | 2 | 1 | 1 | $\{\pm I\}$ | 1 |

The last column uses [the type-A unit formula](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L352-L363) and [the pinned-member calculation](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L121750-L121810). Dividing the strict count by two gives a half in the first row. Keeping all strict classes overcounts the second.

## 4. A member that changes the answer

Return to q. At an unramified place with nonzero Frobenius $b_v\in B$, the projected local centralizer is the normalizer of a torus in $\mathrm{PGL}_2$: the projective element is an involution. Its nonidentity component inverts a lift, changing that lift by $-I$. The resulting commutator can be corrected centrally since the local action factors through the cyclic subgroup generated by $b_v$ and $H^1(\langle b_v\rangle,C)=0$. Thus the centralizer modulo fixed center has component group of order two. On the neutral form the ordinary labels are the trivial and sign characters, by [XXI, ordinary labels](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXI/paper.tex#L49771-L49805) and [XXII, pinned label](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L4233-L4265).

The sign label pulls back along the global adjusted symmetry to
$$
              s\longmapsto (-1)^{s_1 b_{v,2}+s_2 b_{v,1}}.
$$
Indeed it detects exactly the elements that anticommute with the quaternion lift. The adjustment lies in the center and disappears on a neutral label. Keep the pinned member elsewhere. For the finite set U of toggled labels, the type-A invariant dimension, hence discrete multiplicity, is **one if $\sum_{v\in U} b_v=0$, zero otherwise**. This uses a *single diagonal* action, not independent averaging at the different places.

At primes 3, 5 and 19 the Frobenius labels are $(0,1),(1,1),(1,0)$, respectively, by the two Legendre symbols. Of the eight members formed by these toggles, just the all-pinned and all-three-toggled members occur. In particular the single toggle at 3 is locally valid and invisible on the exact global centralizer image $\langle(0,1)\rangle$, yet the full global symmetry excludes it. Conversely the three toggles together survive, contrary to an independent local invariant test.

**What to record in a definition.** Keep the strict fibre, its central action with stabilizers, the set of orbit indices, and the diagonal enhancement action as different data. The difference already affects occurrence of a named member in semisimple rank one, without a disputed exceptional weight. It does not change support of either tuple. The example is a proposed consistency test of the framework, not an independently verified automorphic proof.

<details>
<summary>Check the eight masks (Python, no dependencies)</summary>

```python
from itertools import product
B = list(product(range(2), repeat=2))
places = (3, 5, 19)
def frob(p):
    return tuple(int(pow(a, (p-1)//2, p) != 1) for a in (13,17))
assert list(map(frob, places)) == [(0,1), (1,1), (1,0)]
def mult(mask, sym):
    x,y = (sum(frob(p)[j] for i,p in enumerate(places) if mask>>i & 1) % 2
           for j in (0,1))
    return sum((-1)**(a*y + b*x) for a,b in sym) / len(sym)
assert [i for i in range(8) if mult(i, B)] == [0,7]
assert [i for i in range(8) if mult(i, [(0,0),(0,1)])] == [0,1,6,7]
```

This averages over the Klein quotient since the sign labels kill the central kernel. It checks the character calculation only.

</details>