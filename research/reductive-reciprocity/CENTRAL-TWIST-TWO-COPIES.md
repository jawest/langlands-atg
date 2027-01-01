# Two copies when the locally trivial twisting group is trivial

**Research draft for independent review.** Same group, same local splitting pattern for the centre, different cuspidal multiplicities. The example separates *being locally trivial as a central twist* from *producing locally conjugate parameters*. It also yields a shorter exhaustion argument for the [three-place test](CENTRAL-TWIST-CLASSICAL.md): multiply four Rankin–Selberg functions instead of identifying every possible global self-twist.

Take $E=\mathbf Q(\sqrt2,\sqrt3)$ and $L=\mathbf Q(\sqrt2)$. Use the group G of [§1 of the classical calculation](CENTRAL-TWIST-CLASSICAL.md), with these fields substituted. Keep G fixed. Vary the inducing Klein field:
$$
 E'_c=\mathbf Q(\sqrt2,\sqrt{3c}),\qquad c=1,\ 73.
$$

| c | Locally trivial central twisting group | Strict finite-image classes over the tuple | Copies of the Whittaker choice | Copies after toggling only at 5 |
|---|---:|---:|---:|---:|
| 1 | trivial | 1 | 1 | 0 |
| 73 | trivial | 2 | 2 | 0 |

The rows have different global parameters, not a common tuple across rows. The two strict classes **within** the second row have the same whole local tuple. We first count actual cuspidal copies without assuming an arithmetic correspondence. We then count finite-image classes independently. No claim of priority or Lean verification.

## 1. The local image changes at a noncyclic place

More generally take a biquadratic $E=\mathbf Q(\sqrt a,\sqrt b)$ with distinguished $L=\mathbf Q(\sqrt a)$. Let $X=\langle\chi_a,\chi_b\rangle$ be the group of its four quadratic characters (including 1). Keep $T,T',G,P,H_v,H,\Gamma$ as in the classical calculation. Write $X_v$ for the image of X in local characters and $Y_v$ for the characters of $P(\mathbf Q_v)/H_v$, viewed via determinant. Then
$$
 Y_v=\begin{cases}
 X_v&\text{if the decomposition group is cyclic},\\
 \langle\chi_{a,v}\rangle&\text{if it is the full Klein group}.
 \end{cases}
$$

Indeed [§2](CENTRAL-TWIST-CLASSICAL.md) reduces lifting d to a norm condition for L and the vanishing of the quaternion symbol $(d,b)$ **over L**. If L is nonsplit locally, restriction to the degree-two field multiplies the local Brauer invariant by two, so the latter test is automatic. If L splits, it imposes the b-test over the base. The rational image still equals $\Gamma\cap H$: the same two successive quadratic Hasse norm arguments work whether or not decomposition is cyclic. Everywhere $[P(\mathbf Q_v):H_v]\le2$.

Write $Y=\{\chi\in X:\chi_v\in Y_v\ \forall v\}$. This is the full character group of the adelic component quotient $P(\mathbf A)/\Gamma H$: a character trivial on H kills every local norm from E, hence comes from X by global class field theory, and the converse is the displayed local test. Thus Y is X in the everywhere locally cyclic case and $\langle\chi_a\rangle$ otherwise. For $(a,b)=(2,3)$ exactly 2 and 3 have full decomposition: the two square classes are independent at both, all other finite places are unramified and infinity splits.

## 2. A general formula for this family

For **any** unitary cuspidal $\Pi$ on P define
$$
 J=\{\chi\in X:\Pi\otimes\chi\simeq\Pi\},\qquad
 A=\{\chi\in X:\chi_v\in Y_v\cdot X(\Pi_v)\ \forall v\},
$$
where $X(\Pi_v)$ denotes all quadratic local self-twists, including 1. Then $YJ\subset A\subset X$. Testing membership in A only requires the finitely many noncyclic places. Choose the Whittaker constituent at each place and toggle at any finite set S of places where restriction splits, as in the companion. Take $t_v$ in the nonidentity coset of $H_v$ there. Our proposed formula is
$$
 m_{\rm cusp,G}(\sigma_S)
 = [A:YJ]\cdot
 \mathbf1_{\prod_{v\in S}\chi_v(\det t_v)=1\ \text{for every }\chi\in Y\cap J}.
$$
The character values do not depend on the coset representatives.

**Exhaustion.** A rival ambient cusp $\Pi'$ sharing this H-type is a local twist at every place by a member of $Y_v$ (index at most two). Every such character is the restriction of some member of X, which may depend on v. Consequently
$$
 \prod_{\chi\in X} L(s,\Pi'\times(\Pi^\vee\otimes\chi))
 =
 \prod_{\chi\in X} L(s,\Pi\times(\Pi^\vee\otimes\chi)).
$$
This is a permutation of factors **separately at every place**, including the bad places, by local twist compatibility. Use completed functions with local L-factors, or omit the same finite set on both sides. The right side has pole order $|J|$ at one: use the Rankin–Selberg pole criterion for unitary cusps and nonvanishing of all other factors there ([Ramakrishnan, §4](https://arxiv.org/pdf/math/0007203#page=49); [Brumley, Theorem 5](https://arxiv.org/pdf/math/0306052#page=2)). In particular some factor on the left has a pole. Thus $\Pi'$ is a **single global X-twist** of $\Pi$. This proof does not assume the base change stays cuspidal or that a Galois representation is attached to $\Pi$.

A global X-twist shares the type exactly when it belongs to A, by local induction and restriction. In that case the entire local restrictions are isomorphic. At almost all places the spherical lines correspond, since unramified twisting leaves the compact action unchanged. Hence the ambient lines are indexed by $A/J$ using multiplicity one.

**Projection.** As in [§§3–5](CENTRAL-TWIST-CLASSICAL.md), project to the identity fibre by averaging multiplication by Y, not by X. There are $[A:YJ]$ orbits on the ambient lines, each with stabilizer $Y\cap J$. In each orbit the Whittaker choice has trivial stabilizer character (evaluate the nonzero Whittaker coefficient at the identity). Translation by the $t_v$ multiplies this character by the product in the formula. All orbits give the same test. This proves the proposed formula. In particular the locally cyclic example has multiplicity at most one for every such cusp, **not just quaternionic ones**.

## 3. Realizing the jump

There is a quaternion lift for both $E'_c$. The obstruction is
$$
 (2,2)+(2,3c)+(3c,3c)=(-2,3c)=0
$$
in additive Brauer notation: $2=1^2+1^2$, while $3=1^2+2\cdot1^2$ and $73=1^2+2\cdot6^2$ are norms from $\mathbf Q(\sqrt{-2})$. As in the [quaternion construction](CENTRAL-TWIST-STABILIZERS.md), induce a faithful order-four character to obtain $\Pi_c$. Its global self-twists are exactly the characters of $E'_c$: quaternion conjugation supplies them, and nonzero trace at primes split in $E'_c$ excludes any others by Chebotarev.

Now $73$ is a local square at 2 and 3. So $\chi_3$ is locally a self-twist at both noncyclic places in either example, via $\chi_{3c}$. Therefore $A=X$ for both. But $J=X$ for $c=1$ and $J=Y$ for $c=73$. This gives the asserted 1 and 2. At 5 the nontrivial local quotient character is $\chi_{2,5}$, a self-twist in both examples. The other constituent exists and is excluded by the same stabilizer character in both rows. Toggling also at 11 restores both counts since 2 is a nonsquare at both 5 and 11.

## 4. Independent arithmetic count

Use $D=(\mathrm{SL}_2\times C)/\langle(-I,z)\rangle$ and the first-coordinate sign z as in the [strict-fibre calculation](CENTRAL-TWIST-STABILIZERS.md), with E as here. The locally trivial twisting group is now zero: restriction to the Weil group of E and class field theory reduce it to classes inflated from $B=\mathrm{Gal}(E/\mathbf Q)$, and inflation at a place with full decomposition is injective. The same holds for finite-image Galois cocycles.

Nevertheless $H^1(B,C)$ still has order two, generated by $z^{\chi_3}$, writing sign exponents additively. The class $z^{\chi_2}$ is zero. At every cyclic place the generator is a coboundary, and at 2 and 3 it is realized by conjugation of the quaternion parameter since $\chi_3$ there agrees with $\chi_{3c}$. Hence twisting gives the same local tuple everywhere. It is globally conjugate exactly for $c=1$: the possible global commutators are the signs from $E'_c$; to represent a B-class they must be trivial over E, leaving precisely J. In the second row only the first-coordinate sign survives and that gives zero.

For completeness, any finite-image competitor is adjoint-conjugate by the three quadratic lines argument of the companion. The central difference factors through $\mathrm{Gal}(EE'_c/\mathbf Q)$ since over the compositum the action on C is trivial and the original derived image is central; use local conjugacy and Chebotarev. On $\mathrm{Gal}(EE'_c/E)$ the difference is sign-valued, again by Frobenius conjugacy. Extend this character to the Klein group of $E'_c$ by linear algebra and remove it by quaternion conjugation. What remains is inflated from B. This exhausts the two possibilities just tested.

**What this tests.** A definition must allow two distinct global counting indices even when the group of everywhere locally trivial central twists vanishes. The reason is visible at exactly two places: a nontrivial local central class can be absorbed by a local self-twist. The comparison is a numerical control for the pinned generic choice; identifying every enhancement with a particular packet convention remains separate.
