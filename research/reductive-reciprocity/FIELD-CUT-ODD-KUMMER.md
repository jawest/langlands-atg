# One Kummer class realizes every finite monodromy pattern in a definite SO₇ family

The [local packet calculation, §4](FIELD-CUT-ODD-LOCAL.md) singles out a family over $F=\mathbf Q(\sqrt3)$ where the ordinary monodromy of an automorphic member can change at an arbitrary finite set of inert places. Here is an arithmetic counterpart. **One global extension realizes the entire chosen pattern simultaneously**, with the same construction at every coefficient prime. There is no independent patching condition on the finite set. Conversely even knowing every ordinary finite Weil–Deligne class does not usually recover the extension.

The arithmetic construction is elementary given rank-one reciprocity and local Hodge theory. Its interpretation in terms of actual automorphic members uses the separate packet calculation. No general linear reciprocity conjecture is required. This is a statement about the standard representation with its specified similitude normalization. It is **not** an assertion that an arbitrary geometric extension is a global Langlands parameter in a semisimple parameter space.

## 1. The target

Let $E=F(i)$, $t=\epsilon_\ell^{-1}$, and $\nu=|\cdot|$ in the geometric Frobenius convention, so $t$ corresponds to $\nu^{-1}$. Use the two CM inductions
$$
 P_h=\pi(23+24h,5),\qquad T=\pi(14,2),\qquad
 \Psi_h=P_h[1]\boxplus T[2],\qquad h\ge0
$$
of the linked note. Let $A$ and $B$ be their two-dimensional geometric realizations in the normalization of that note: induce the avatars of $\theta_{23+24h,5}\nu_E^{-1/2}$ and $\theta_{14,2}$ respectively. At every finite place $D_v(A)=\phi_{P_h,v}\nu^{-1/2}$ and $D_v(B)=\phi_{T,v}$, with zero nilpotent. Here $D_v$ means Frobenius-semisimplified WD with the nilpotent retained. The blocks are irreducible since their two inducing conjugates have distinct infinity types. The determinant of $A$ is $t$. The representation $B$ is orthogonal with determinant the nontrivial quadratic character of $E/F$: it is self-dual by conjugate inversion and cannot have an invariant alternating form. Fix these forms over algebraically closed coefficients.

Write $S$ for a **finite** set of inert places in $E/F$. The automorphic tensor is to have the nonspherical second member of the table in §4 precisely on $S$. In the ordinary standard parameter twisted by $\nu^{-1/2}$ the two rows have the same Weil semisimplification
$$
                  D_v(A)\oplus D_v(B)\oplus D_v(B)t ,
$$
where the last $t$ means $\nu^{-1}$. Off $S$ the desired nilpotent is zero. On $S$ it should join the two $B$ layers by an isomorphism from the higher absolute-value layer to the lower one, leaving $A$ untouched. This is Jordan type $(2,2,1,1)$. The dyadic place can belong to $S$.

## 2. A simultaneous lift

Choose $a\in F^\times$ with divisor supported exactly on $S$. For example take a generator of the product of those prime ideals, possible because $h_F=1$, and use $a=1$ for $S=\varnothing$. Even over a general number field a positive multiple of any integral divisor is principal, so that particular part of the argument does not need class number one.

Let $V_\ell(a)$ be the Kummer extension
$$
  0\longrightarrow\mathbf Q_\ell(1)\longrightarrow V_\ell(a)
   \longrightarrow \mathbf Q_\ell\longrightarrow0 .
$$
In a compatible root basis its matrices have diagonal $\epsilon_\ell,1$ and upper entry the cocycle of the $\ell$-power roots of $a$. Tensor by $t$ to get
$$
 0\longrightarrow 1\longrightarrow K_\ell(a)
   \longrightarrow t\longrightarrow0,\qquad \det K_\ell(a)=t.
$$
Set
$$
              R_{h,a,\ell}=A\ \oplus\ (B\otimes K_\ell(a)).
$$
The determinant pairing on the two-dimensional $K_\ell(a)$ is alternating with multiplier $t$. Tensor it with the symmetric form on $B$ and add the alternating form on $A$. This gives a six-dimensional symplectic similitude representation with multiplier $t$. Its semisimplification is $A\oplus B\oplus Bt$. No global square root of the cyclotomic character was chosen.

**At $v\nmid\ell$.** Kummer classes of units vanish after tensoring with $\mathbf Q_\ell$: the principal units are pro-residue-characteristic and the residue units are finite. A uniformizer gives the nonzero tame Kummer character on inertia. Hence the monodromy rank of $K_\ell(a)$ is one exactly for $\mathrm{ord}_v(a)\ne0$. The semisimple Weil characters are $1,\nu^{-1}$ and WD inertia is trivial, including when the original Galois inertia acts nontrivially by unipotents.

**At $v\mid\ell$.** For any finite extension of $\mathbf Q_\ell$, Kummer extensions of the trivial representation by $\mathbf Q_\ell(1)$ are semistable, and precisely the hyperplane of unit classes is crystalline. See [Brinon–Conrad, Lemma 8.3.9, p. 125](https://math.uchicago.edu/~drinfeld/p-adic_periods/Brinon%2BBrian_Conrad.pdf#page=125) and [Berger, §II.4.4](https://arxiv.org/pdf/math/0210184#page=18). This also applies for $\ell=2$. Semistability gives trivial WD inertia, and its nilpotent is zero precisely in the crystalline case. Exactness of the semistable comparison on these representations gives the same two Weil characters after Frobenius semisimplification and twisting. Thus the rule is identical, with no exclusion of coefficient places. In particular the representations are de Rham and unramified away from a finite set and the coefficient prime.

Now take the tensor product. The nilpotent on the second summand is $1_B\otimes N_K$. For $v\in S$ it joins both strings because $D_v(B)=1\oplus\xi_v$ for the unramified quadratic $\xi_v$. The Frobenius ratio on each joined pair is $q_v^{-1}$ in the direction of the operator. A nonzero common scalar on this nilpotent can be changed to any other by inverse scalings on the two lines of $K$, preserving the alternating form over algebraically closed coefficients. Therefore these are the full desired finite standard WD classes, not just their traces. This proves the simultaneous match including the coefficient prime. Varying $\ell$ gives the same Frobenius-semisimplified WD classes under the usual coefficient comparisons; we do not use a definition of compatible systems requiring semisimple global representations.

## 3. How much is invisible?

For **nonempty** $S$ take $u=2+\sqrt3$ and $a_m=a u^m$ for $m\in\mathbf Z$. These give pairwise nonisomorphic global representations even up to general linear conjugation at each fixed $\ell$, yet all give exactly the same finite ordinary WD data, the same labelled Hodge–Tate weights, and the same semisimplified system.

Indeed the Kummer classes of $a,u$ are linearly independent over $\mathbf Q_\ell$. A nonzero valuation on $S$ detects $a$ but kills $u$. The unit class of $u$ is nonzero: at an $\ell$-adic place a sufficiently high positive power lies in the domain of the injective local logarithm, and no positive power is one. Thus the lines of $[a]+m[u]$ are distinct, also over algebraically closed coefficients. They stay distinct in
$$
 \mathrm{Ext}^1_{G_F}(Bt,B)
 = H^1(F,\mathrm{End}(B)\otimes\epsilon_\ell)
$$
by the scalar inclusion split by half the trace. This uses characteristic zero even for $\ell=2$.

Finally $A,B,Bt$ are pairwise inequivalent irreducibles, already by their determinants $t,\omega_{E/F},\omega_{E/F}t^2$. The unique $A$ summand can be quotiented out intrinsically. In the remaining nonsplit extension the simple submodule $B$ is unique: any submodule isomorphic to the quotient would split the extension. An isomorphism therefore acts by scalars on the two simple ends, forcing proportional extension classes. This is impossible for different $m$. For the empty set the split example $a=1$ and the nonsplit example $a=u$ still have identical WD data. Distinctness is not claimed for the different nonzero scalar multiples of a unit class.

## 4. Consequence for the formulation

There are three separate objects:

1. The arithmetic blocks and Arthur string, common to the entire family at fixed $h$.
2. The finite subset of inert places, sufficient in this packet to select the member and the ordinary local nilpotents.
3. The geometric global extension, which can realize those nilpotents but is not selected uniquely by them.

An inverse that records the second item need not choose the third. Conversely a demand for **one semisimple standard Galois representation** matching the ordinary local nilpotents of a switched member fails in this normalization. Its good-place polynomials would force $A\oplus B\oplus Bt$ by Chebotarev and Brauer–Nesbitt, which has zero nilpotent at every finite place. This is a test of that strengthened demand, not a contradiction of an almost-everywhere transfer conjecture. Additional filtered local data at $\ell$ need not agree for the different lifts.
