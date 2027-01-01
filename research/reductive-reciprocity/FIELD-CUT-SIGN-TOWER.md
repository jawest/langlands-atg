# Double strings in totally real towers

## 1. Three different restriction questions

Let $E/F$ be quadratic CM, unramified at all finite places, with $F$ totally real. Let $L/F$ be **any** finite totally real extension of degree $n$, and $E_L=EL$. Consider the definite $U(I_3)$ on both levels. Take the regular double string
$$
 \Psi=\lambda[2]\boxplus\beta,\qquad
 \lambda|_{\mathbb A_F^\times}=\omega_{E/F},\quad
 \beta|_{\mathbb A_F^\times}=1,\qquad \xi=\lambda/\beta
$$
of unitary Hecke characters of $E$. Fix a nonzero trace-zero $\delta\in E$, orient the complex embeddings by $\mathrm{Im}(\delta)>0$, and assume the angular exponents $d_j$ of $\xi$ are odd with $|d_j|\ge3$. Characters upstairs are always pulled back by $N_{E_L/E}$. Write $b_v=1$ at a switched finite inert place (supercuspidal $T$) and $b_v=0$ at the other inert places (quotient $Q$). Only finitely many bits are nonzero.

**Conclusion.** Restricting the global Arthur data always gives a regular double string. Copying the finite member wherever the choice survives can nevertheless turn multiplicity one into zero, even for a cyclic quadratic extension, and even when every ordinary local restriction matches. At a split descendant of a switch, ordinary monodromy itself prevents a match. For odd-degree Galois extensions both problems disappear. Odd degree alone does not suffice.

There is also a different, transitive selection obtained by extending the *local Hermitian source lines* in the theta description. It always preserves occurrence, but can change ordinary local parameters. No one operation in this note is presumed to be a functorial transfer on individual automorphic representations.

### Inputs and conventions

We use the double-string part of [the field criterion, §§1–3](https://github.com/jawest/langlands-atg/blob/5b18331cbe3d9e57d05f6058f4f44cb91ee732ef/research/reductive-reciprocity/FIELD-CUT-U3-FIELDS.md) with its spectral hypotheses. Specifically use Rogawski's compact multiplicity formula as stated by [Bellaïche–Chenevier, Appendix A.10, preprint pp. 229–231](https://arxiv.org/pdf/math/0602340#page=229), including the number-field application, and the local identifications in [Haan, Theorem 3.2, (3.1)–(3.3)](https://arxiv.org/pdf/1503.03399#page=8). See also [the normalization audit, §§1–2](https://github.com/jawest/langlands-atg/blob/5b18331cbe3d9e57d05f6058f4f44cb91ee732ef/research/reductive-reciprocity/FIELD-CUT-U3-REFEREE.md). The reduction to singleton $1$ is by a determinant twist, since $\beta(a)=\nu(a/a^c)$ by Hilbert 90. This uses no cube root. Spectral conclusions below concern this specified packet with these inputs. Excluding every other global packet by cofinite matching would additionally require exhaustion. The arithmetic and local sign identities do not require a global inverse theorem.

Put $r=[F:\mathbf Q]$ (even by evaluating $\omega$ on $-1$), $P=\#\{j:d_j>0\}$, $a_v=a_{E_w}(\xi_w)$ at inert $v$, and $t_v=\mathrm{ord}_w\delta$. Write $D_v$ for the absolute different exponent of $F_v$. All bit equalities and sums below are modulo two. Define the root number bit $B_F$ and the failure bit $m_F$ by
$$
 W(\xi)=(-1)^{B_F},\qquad
 B_F=r/2+\sum_{\rm inert}t_v+P+\sum_{\rm inert}a_v,\qquad
 m_F=B_F+\sum_{\rm inert}b_v.                                      \tag{1}
$$
Multiplicity is $1-m_F$ with the bit represented by 0 or 1. Indeed the compact local signs multiply to $(-1)^r=1$. The switch sign is $(-1)^{b_v}$. In particular the root number and the selected product must be tracked separately.

For clarity, with the positive trace character scaled by $\delta$, split constants cancel by the local functional equation and opposite scalings. At infinity the factor is $i^{|d_j|+d_j}$. At inert places the local sign for either $\xi$ or $\xi^{-1}$ is
$$
                         R_v=(-1)^{a_v+D_v+t_v}.                     \tag{2}
$$
To see this, remove the unramified quadratic character of $E_w^\times$, leaving a character trivial on the base. Scale to a trace-zero unit and a conductor-zero base additive character. For positive conductor $a$ group the normalized Gauss sum by base units. For representative $z$ of each unit orbit modulo $\pi^a$ the additive sum is
$q^a\mathbf1_{T(z)=0\bmod\pi^a}-q^{a-1}\mathbf1_{T(z)=0\bmod\pi^{a-1}}$,
where $q$ is the base residue size and $T$ is trace against the trace-zero unit. Its kernel at every positive level is the base scalar line by perfect trace pairing and cardinality. After multiplication by the inverse character and $q^{-a}$ the first term gives one, the second zero by primitivity (all orbits for $a=1$). Conductor zero is immediate. Restoring the twist gives (2), including at two. Finally $\sum_{\rm inert}D_v=r/2$ by the root number $+1$ of $\zeta_E/\zeta_F$, whose archimedean sign characters give $i^r$. This proves the sign expression in (1).

## 2. Exact change of sign and of the copied tensor

For each $u\mid v$ of $L/F$ write $e_u,f_u,n_u=e_uf_u,\partial_u$ for ramification index, residue degree, local degree and relative different exponent. Above an inert $v$ write $I_v=\{u\mid v:f_u\text{ odd}\}$. These and only these descendants remain inert, by base change of the unramified quadratic algebra. A split place stays split. Globally the new algebra is a field by total reality, still finite-étale at finite places. The restricted characters have the required central restrictions by norm compatibility of quadratic characters, and every real label is repeated $n$ times with the old orientation.

For $u\in I_v$ put $a'_u=a(\xi_w\circ N_{(E_L)_{w'}/E_w})$. Use the actual norm on units, including wild ramification. In particular $a'_u$ is the least $j\ge0$ for which $\xi_w$ kills the norm of $U^j$, with $U^0$ the full unit group. Define
$$
 C_v=\sum_{u\in I_v} a'_u+n a_v,\qquad
 k_v=|I_v|,\qquad C=\sum_{v\ {\rm inert}} C_v.
$$
Then
$$
 \boxed{B_L=nB_F+C,\qquad
 m_L^{\rm copy}=n m_F+C+\sum_{v\ {\rm inert}}(k_v+n)b_v.}            \tag{3}
$$
Here copying means $b'_u=b_v$ for every $u\in I_v$ and taking the unique Arthur member at all split places. Indeed $t'_u=e_u t_v$ and $\sum_{I_v}e_u\equiv\sum_{u\mid v}e_uf_u=n$, so the field term including the trace-zero ideal scales by $n$. The conductor gives exactly $C$. Adding the copied signs proves (3). The last correction counts, modulo two, the **even ramification indices among odd residue degrees** over switches. Only these, and the actual conductor changes, can alter the parity comparison with $n m_F$.

For any further changes $c_u=b'_u+b_v$ at inert descendants add $\sum c_u$ to (3). Thus if $m_F=0$, the copied tensor occurs exactly when the two corrections cancel. If it fails, changing one arbitrary inert bit repairs parity and necessarily changes that ordinary parameter. Among $h>0$ independently adjustable bits exactly $2^{h-1}$ settings pass. If invariance under a Galois group is required, a repair by whole orbits is possible precisely when some adjustable orbit has odd size, assuming a repair is needed. The copied selection composes in towers, since oddness of residue degrees is multiplicative. The root correction satisfies $C(M/F)=[M:L]C(L/F)+C(M/L)$ for further totally real $M/L$, directly by (3).

### Ordinary restriction versus Arthur evaluation

Write $h=|\cdot|$ on the local CM field. At an inert place the relevant standard parameters and ordinary labels on the positive pure space are

| Member | Ordinary standard parameter | Ordinary component character |
|---|---|---|
| $Q$ | $\lambda h^{1/2}\oplus\beta\oplus\lambda h^{-1/2}$ | $+$ on the singleton |
| $T$ | $\beta\oplus\lambda\boxtimes S_{2,D}$ | $(-,-)$ |
| discrete principal series constituent | same as $T$ | $(+,+)$, outside this double-string Arthur packet |

Here $D$ means Deligne. Haan's singleton sign and positivity on the product give the two minus signs in the second row. The block dimensions and conjugate signs persist at inert descendants even when characters lose conductor. Indeed the singleton and Deligne block remain distinct, and the evaluated outside pair is nonunitary of opposite exponents. The ordinary labels can therefore be copied on the corresponding generators. The other tempered label cannot rescue a failed occurrence inside this packet.

Restriction of ordinary WD preserves the rank of $N$, including under ramification. Equivalently the Deligne factor is unchanged, and rescaling a nonzero arrow by a nonzero scalar does not kill it. The same applies to potentially semistable WD at the coefficient prime. At a split descendant the group is $\mathrm{GL}_3$ with a singleton Arthur packet for the **evaluated** string, always $N=0$. Ordinary restriction from $T$ gives instead the parameter with a Steinberg block. There is no enhancement to change on the split group. Semisimple Weil data alone overlook this discrepancy. In particular a separated Kummer lift with nonzero valuation retains nonzero valuation after multiplying by a positive ramification index, so it cannot repair the split mismatch.

It follows that an occurring member of the restricted packet matching **all** finite ordinary restrictions exists exactly when
$$
 m_L^{\rm copy}=0\quad\text{and}\quad
 \text{every }u\mid v\text{ above every switch has odd }f_u.          \tag{4}
$$
It is then unique. At infinity use the repeated compact member. Restricting only the Arthur parameter and evaluating its Arthur $\mathrm{SL}_2$ always gives the three shifted lines and never records a switch. In particular one cannot infer (4) from that operation.

## 3. A second transitive rule preserving occurrence

For $u\in I_v$ define a local correction
$$
             z_u=a'_u+\partial_u+n_u a_v.
$$
Then the following selection always has $m_L^{\theta}=n m_F$.
$$
                  \boxed{ b_u^\theta=n_u b_v+z_u. }                 \tag{5}
$$
In particular it preserves occurrence. To prove this, $D'_u=e_uD_v+\partial_u$ and $t'_u=e_ut_v$ give
$R'_u=R_v^{n_u}(-1)^{z_u}$ by (2). Summing $\partial_u$ over all inert descendants gives zero modulo two by the different identity on both fields and $\sum_{I_v}e_u\equiv n$. Hence $\sum z_u=C$ and $\sum b_u^\theta=n\sum b_v+C$, proving the assertion. The rule is finite since outside the ramification, conductor and switch sets all entries vanish. The different tower formula gives $z_{w/v}=z_{w/u}+n_{w/u}z_{u/v}$ along surviving inert chains, hence transitivity. Equivalently (5) differs from copying by $(n_u+1)b_v+z_u$.

There is a local interpretation that singles out this rule. In Haan's Theorem 3.2 take the positive skew target $\delta I_3$, splitting characters $(\lambda,\lambda^3)$ and source parameter $\Phi=\beta\lambda^2$ trivial on base scalars. Then $\Phi\lambda^{-3}=\xi^{-1}$. With the absolute trace additive character on the base, the epsilon factor there uses $\mathrm{Tr}(\delta\,\cdot)$, exactly (2). The source Hermitian line has sign
$$
                         A_v=(-1)^{b_v}R_v .
$$
Indeed the target sign is positive since $-1$ is a unit norm. Equal source sign and epsilon factor give $Q$, opposite signs give $T$. A line of coefficient $a\in F_v^\times$ has sign $\omega_v(a)$, becoming $\omega_v(a)^{n_u}$ after extension. The source torus character pulls back by norm since norm commutes with $x\mapsto x/x^c$. Thus extending the source data gives (5) at every surviving inert place. The signs used here are local. No commutation of global theta lifting with base change, global realization of arbitrary prescribed source lines, or functorial map of enhanced packets is required. In particular a source sign is generally **different** from the ordinary component character on the target.

## 4. Cyclic and odd Galois towers, including wild places

For unramified local extensions the norm is onto on each unit filtration (residue norm, then residue trace on graded principal units and completeness). Thus $a'_u=a_v$ at surviving places. If all primes supporting conductors and switches are unramified in $L/F$, then $C=0$ and $m_L^{\rm copy}=n m_F$. Split losses can still violate (4).

For a more general local calculation suppose $L_u/F_v$ is Galois and $f_u$ odd. Put $K=E_w$, $M=KL_u$, $H=\mathrm{Gal}(M/K)=\mathrm{Gal}(L_u/F_v)$. These fields are disjoint over $F_v$ in the sense $K\cap L_u=F_v$, since $K$ is unramified quadratic. Writing $\rho=\xi_w$, we have
$$
 f_u(a'_u+\partial_u)=
             \sum_{\tau\in\widehat H}(\dim\tau)\,a_K(\rho\otimes\tau).       \tag{6}
$$
Here $a_K$ is the Artin conductor exponent. Indeed the right side is the conductor of $\mathrm{Ind}_{M}^{K}\rho|_M$ by the regular representation. The relative different is unchanged under unramified base change. For the induction identity one can use [Serre, *Local Fields*, Chapters IV and VI](https://doi.org/10.1007/978-1-4757-5673-9). Explicitly take a finite Galois splitting extension $P/K$ containing $M$ with group $G$ and subgroup $J$ over $M$ (the character here is finite since its value on a base uniformizer is $-1$). In the lower-group conductor formula subtract the conductor of $\mathrm{Ind}_J^G 1$. For each $G_i$, $i\ge0$, averaging the induced character difference gives $[G:J]|J_i|/|G_i|$ times the average difference on $J_i$, since $G_i$ is normal and $J_i=G_i\cap J$. Weighting by $|G_i|/|G_0|$ gives overall factor $[G:J]|J_0|/|G_0|=f_u$. The subtracted permutation conductor is
$[G:J]\sum_{i\ge0}(|G_i|-|J_i|)/|G_0|=f_u\partial_u$
by Hilbert's different formula and transitivity. This proves (6) with local class field theory's character conductor normalization.

Terms for $\tau,\tau^\vee$ agree because conjugation over $F_v$ fixing $L_u$ takes $\rho$ to its inverse and fixes the $H$-quotient, then duality preserves conductors. For odd $|H|$ only the trivial irreducible is self-dual, by the Frobenius–Schur indicator since squaring permutes an odd order group. Moreover $\partial_u$ is even by the lower ramification group formula. Thus $a'_u\equiv a_v$ and $z_u=0$.

**Odd Galois conclusion.** All local degrees are odd, no switch splits, and copying coincides with (5). Both the root number and occurrence bit are preserved. This holds stepwise along any tower of odd Galois steps, and also if the normal closure has odd degree.

**Cyclic even local degree with odd residue degree.** The only additional self-dual irreducible is the unique quadratic character $\eta$ of $H$. Therefore
$$
            z_u\equiv a_v+a_K(\rho\eta).
$$
Use $\eta$ inflated to $K$. This formula includes dyadic ramification. For a cyclic global extension, descendants of an inert $v$ have common $e,f$ and there are $g=n/(ef)$ of them. Even $f$ contributes no descendants to (5), and zero to (3)'s corrections since $n$ is even. Odd local degree gives zero correction. In the remaining case ($f$ odd, $e$ even), the contribution to $m_L^{\rm copy}-n m_F$ in (3) is $g(a'_u+b_v)$. In particular only odd $g$ matter. These tests use no assumption that conductors multiply by ramification indices.

## 5. Explicit independent tests

Use $F=\mathbf Q(\sqrt3)$, $E=F(i)=\mathbf Q(\zeta_{12})$, $\delta=i$, $\beta=1$. The absolute discriminants $12,144$ prove finite unramifiedness. Both $v_2,v_3$ are inert (adjoin a primitive cube root at two and $i$ at three). Orient by $\zeta_{12}\mapsto\zeta_{12},\zeta_{12}^5$. Take angular powers $(23,5)$ and no finite unit ramification, so $B_F=1$ by (1). Switch only $v_3$.

For completeness this character exists by the following construction, also used in [the rank-three examples, §4](https://github.com/jawest/langlands-atg/blob/5b18331cbe3d9e57d05f6058f4f44cb91ee732ef/research/reductive-reciprocity/FIELD-CUT-U3-MISSING.md). Minkowski bounds $\sqrt{12}/2,18/\pi^2$ give class number one. With $\zeta=\zeta_{12}$ the units upstairs are generated by $\zeta,1+\zeta$, since the latter has relative norm $2+\sqrt3$ generating the totally positive units and the norm kernel consists of roots of unity. Their infinity values are $\exp(2\pi i A/12),\exp(2\pi i A/24)$ for $A=k_1+5k_5=48$. Thus inverse infinity evaluation on an ideal generator defines the finite character. The odd angular powers and trivial finite unit restriction give $\omega$ on the base by class number one.

**A. Split loss without a parity failure.** Take $L=F(\sqrt2)$. At $v_3$ the local extension is unramified quadratic, since 2 is nonsquare modulo 3. The unique descendant splits relatively. The copied tensor has no switch, $B_L=0$, and occurs. No member in this packet matches ordinary restriction at that place. This is a cyclic counterexample to deducing ordinary compatibility from occurrence.

**B. Parity failure without a split loss.** Take $L=F(\sqrt{3+\sqrt3})$. Both radicand conjugates are positive and its norm is 6. The extension is Eisenstein at both small places, hence quadratic cyclic with a unique inert descendant at each. The copied switch over three is the only one. Every ordinary local parameter matches but $B_L=0$, so the multiplicity is zero. In (5) the relative different exponents at two and three are respectively 5 and 1 by differentiating the Eisenstein polynomial ($\mathrm{ord}_{F_{v_2}}2=2$). Outside these primes it is unramified. Thus the source-line rule switches **both**, giving multiplicity one and changing the dyadic ordinary parameter.

**C. A conductor correction with no switches.** Keep the extension of B. Change powers to $(17,5)$, so $A=42$, and use a single tame character at three of order four on $\mathbf F_9^\times/\mathbf F_3^\times$. Prescribe value $\exp(-2\pi i A/24)$ on $1+\zeta$, a generator since its ratio to its conjugate is $\zeta$ of residue order four. This cancels both unit phases ($\zeta$ represents the square of the class of $1+\zeta$ in the quotient). On a finite idèle $a$ use inverse infinity evaluation on its ideal generator $t$ times the residue character on $a/t$. This is independent of $t$. Now $a_{v_3}=1$, $B_F=0$, and the empty selection occurs. The ramified quadratic norm on residues squares, leaving a nontrivial quadratic unit character upstairs. Thus $a'_u=1$ there, $B_L=1$, and the empty selection fails. This isolates $C$ in (3). As a control use $(-13,5)$, $A=12$, with the order-two character instead. The same norm kills it, so $a'_u=0$. The sign of one angular exponent has also changed and must be counted separately downstairs.

**D. Odd degree without normality.** Let $L/F$ be generated by a root of
$$
               X^3-X^2-6X+\sqrt3.
$$
Modulo $v_2$ this is $X^3+X^2+1$ without a root, hence irreducible. Its discriminant $819+112\sqrt3$ is totally positive and has valuation one at $v_3$. Thus $L$ is totally real and non-Galois. At $v_3$ the simple root 1 modulo $v_3$ lifts and the other factor is a ramified quadratic by its odd discriminant valuation (the resultant is a unit). Both descendants are relatively inert. For the original unramified $(23,5)$ character the copied selection has two switches but $B_L=1$. Again every ordinary restriction matches locally and the tensor fails globally. This disproves the odd-degree version of the Galois conclusion.

A short check of the small numerical inputs is below. The discriminant is computed in the basis $1,\sqrt3$.

```python
assert all((j**3-j**2-6*j+1)%2 for j in range(2))
b,c = -1,-6
disc = (b*b*c*c-4*c**3-27*3, -4*b**3+18*b*c)
assert disc == (819,112) and disc[0]**2 > 3*disc[1]**2
assert disc[0]%3 == 0 and disc[1]%3 != 0
from math import gcd
for k,order in [(23,1),(17,4),(-13,2)]:
    assert 24//gcd(24,k+25) == order
# n, old B, old switch count, new conductor sum, copied count, failure
for n,B,s,a,t,m in [(2,1,1,0,0,0),(2,1,1,0,1,1),
                    (2,0,0,1,0,1),(3,1,1,0,2,1)]:
    assert (B+s)%2 == 0 and (n*3+a+t)%2 == m
```

The examples distinguish restriction of Arthur data, matching ordinary enhancements, and preservation of a global product of signs. The positive operation (5) solves the occurrence problem for this family with the specified packet input. It gives no strong base change theorem for selected ordinary members.
