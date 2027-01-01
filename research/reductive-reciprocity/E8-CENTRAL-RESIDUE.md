# The central residue of a dihedral $E_8$ polygon

## Rotation carries, cyclic embedding and two quintic tests

**Result.** The common-prime exception in [Coprime phase](https://github.com/jawest/langlands-atg/blob/ab9c3608cfba5e08d2099be3b1b74daed5b87caf/research/reductive-reciprocity/E8-COPRIME-PHASE.md) is real. Under the regular-gerbe and Kummer constructions of December XXII, the obstruction over the orientation field is a Bockstein of the rotation character. For the full-rank marks in question, equalizing the central covariances by permitted global comparisons is equivalent to lifting that character from order $p$ to order $p^2$.

| Reflection field over $\mathbf Q$ | Orientation field $B$ | Mark index $e$ | Covariance mismatch |
|---|---|---:|---|
| $\mathbf Q(\sqrt[3]{2})$ | $\mathbf Q(\sqrt{-3})$ | 3 or 6 | order three, detected at 2 |
| Quintic from the Gaussian ray quotient at 19 | $\mathbf Q(i)$ | 5 | order five, detected at 19 |
| Quintic from the Gaussian ray quotient at 199 | $\mathbf Q(i)$ | 5 | zero after global correction |

In the negative examples even the restriction to the **finite kernel** of the central isogeny differs. Constants, larger Kummer orders and arbitrary local characters of the abelianization cannot remove that difference. This does not disprove framed matching or give a spectral nonoccurrence result.

All manuscript links are to [XXII at the December revision](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L123497-L123542), used conditionally. The new calculation is the descent defect in §§2–3.

## 1. Comparison group and admissibility

Let $L/F$ be dihedral of order $2p$, $p$ odd prime, $B$ its quadratic orientation field and $K$ a degree-$p$ reflection field. Compare the $2p$-edge polygon to the binary one **over $F$** of the same orientation. Over $B$ only rotations remain. Fix a full-rank marking $\kappa$ of split $E_8$. It satisfies the [polygon datum condition](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L123785-L123826). Before common Weyl correction the stabilizer Cartan $S$ has split vertex descent and the returning Cartan $T$ has the extra inversion on orientation reversal [by the circuit rule](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L123662-L123688). Thus the orbit on the stabilizer side is stable. Use the unique retained positive correction. Over $B$ both actions split, with $T=S$ by oriented multiplication. Use the same [equivariant auxiliary construction](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L123838-L123900) for both polygons. Its auxiliary groups split over $B$ since the based transports there are trivial.

Write $\mathcal A=\mathfrak c_H$, $A=H_{\rm ab}$, $C=\ker(H\to Y)$, $f:C\to A$, $D=\ker f$. Here $Y$ is semisimple, $H_{\rm der}=Y_{\rm sc}$ and $D$ is the kernel of the simply connected cover. At an alcove vertex of index $e$ replace one simple coroot by the negative highest coroot. Modulo the others there is one relation, multiplication by $e$ on the omitted generator. Thus the quotient is cyclic of order $e$ and the vertex functional takes the omitted generator to $1/e$ modulo integers. This uses the unimodular simply laced $E_8$ lattice. The coefficients $(2,3,4,6,5,4,3,2)$ include two vertices of index three, both covered. The whole center of the retained simply connected group can be larger.

Put $M_U=X^*(U)\otimes\mathbf Q/\mathbf Z$ for a torus $U$. We use
$$
 0\longrightarrow Z\longrightarrow M_A\xrightarrow{f^*}M_C\longrightarrow0,
 \qquad Z=\ker f^*\simeq X^*(D).
 \tag{1}
$$
Indeed the integral character inclusion has cokernel $X^*(D)$ and one lifts a cokernel representative by the inverse rational isogeny modulo the integral lattice. Over $B$ these modules are constant. In particular $Z$ there is $\mathbf Z/e$, without a cyclotomic twist.

The [comparison proof](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L124154-L124206) uses normalized geometrically zero finite Kummer classes on a torus. Their edge is in $H^1(k,X^*(U)/n)$ and the inverse cups the field class first with the power torsor. The direct limit is $H^1(k,M_U)$. The edge is injective after subtracting the value at one. On $\mathcal A$ use [the affine-space calculation](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L123891-L123902). Adding a class pulled back from $A$ is permitted by [the action on lifts](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L123927-L123942). Such a correction is realized at finite level after a common enlargement. It preserves geometric neutrality and spreads out away from finitely many primes.

Use additive notation for inverse covariance, which multiplies the phase by $\lambda^{-1}$. Take long minus short and denote its normalized edge by $\xi\in H^1(F,M_C)$, considered modulo $f^*H^1(F,M_A)$. The translation difference on $\mathcal A\times C$ vanishes at $c=1$ and separates off $C$ [by XXII](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L124195-L124206). Distinguish this class from its system of local evaluations until detection is proved.

**Audit of the earlier descent.** Multiplication by $e$ factors through $f$, so $e$ kills the quotient class. Over $K$ the reflection fixes opposite vertices of different colors and exchanges the length-$p$ arcs. Composition along them, inserting identities for the inverse equivalence, preserves the initial evaluation and oriented return. This is [the six-edge contraction](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L124207-L124222) for general odd $p$. The lifts then differ by an abelianization comparison up to a constant. Transfer back kills the quotient class by $p$. Indeed restriction and corestriction on the field edge multiply by the degree, and the cup construction realizes the transferred class globally. Normality is unnecessary. These arguments in [the earlier note](https://github.com/jawest/langlands-atg/blob/ab9c3608cfba5e08d2099be3b1b74daed5b87caf/research/reductive-reciprocity/E8-COPRIME-PHASE.md) are sound. The new information comes from $B$, where the polygon generally does **not** contract.

## 2. The rotation defect on the entire auxiliary space

Let $\rho:\Gamma_B\to\mathbf Z/p$ be the rotation character, with representatives $0\le r_\sigma<p$. Choose the generator moving edges forward by two. Put
$$
 h_{\sigma,\tau}=(r_\sigma+r_\tau-r_{\sigma\tau})/p .
$$
Let $\partial$ be the connecting map from $H^1(B,M_C)$ to $H^2(B,Z)$ in (1).

**Rotation theorem.** For a generator $\alpha\in Z$ specified below,
$$
 \partial(\xi|_B)=\pm[h_{\sigma,\tau}\alpha].
 \tag{2}
$$
The sign records the direction of the comparison torsors. With the comparisons below and edge represented by their classes it is minus. Inversion does not affect vanishing, order or the cyclic embedding criterion.

**Proof.** Pull the split Steinberg section of the original quotient back to $\mathcal A_B$ and denote its regular return by $t$. It is defined over $B$ by [the pinned root product](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L123723-L123759). Put $t$ on edge zero and identity elsewhere in oriented labels, so that an edge transforms by $a_i\mapsto g_i a_i g_{i+1}^{-1}$ using inverse labels on alternating edges. This is a geometric section $x$ of the polygon gerbe. The element $t$ also gives a diagonal automorphism of $x$.

To compare $ {}^\sigma x$ with $x$ set $g_\sigma(i)=t^{-1}$ on vertices $1\le i\le2r_\sigma$ and one elsewhere, indexing from zero. Indeed this moves the exceptional edge from $2r_\sigma$ back to zero. At vertex zero the defect $g_\sigma\,{}^\sigma g_\tau\,g_{\sigma\tau}^{-1}$ is $t^{-1}$ precisely when $r_\sigma+r_\tau\ge p$, since the translated second factor is evaluated at $-2r_\sigma$ modulo $2p$. An automorphism is determined by its initial vertex. Thus the defect is $t^{-h_{\sigma,\tau}}$. The binary polygon over $B$ has zero carry.

Let $\alpha$ be the geometric torsor class of lifting the automorphism $t$ to $\widetilde J$ on $\mathcal A$, in $M_A$ after enlargement. On the auxiliary Cartan $T_H$ it is exactly the pullback of $\kappa$ along $T_H\to T$. Indeed on the regular semisimple branch the return evaluates to the chosen Cartan label and [the extension](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L123985-L124013) is the power cover pushed out by $\phi_\kappa$. Equality extends across the walls by the evaluation construction, or by injectivity for finite étale torsor classes on a normal integral base upon restriction to its generic point.

The projection $T_H\to A$ has connected kernel and a geometric torus section. The map $T_H\to T$ also has connected kernel $C$, so pullback preserves the exact order $e$ of $\kappa$. The class restricts trivially to $C$ since $C$ maps to one in $T$. Hence $\alpha$ generates $Z$. In particular there is no extra multiplier from the two colors.

Choose a geometrically neutral Kummer lift as in [the lifting theorem](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L124068-L124119). Its geometric section can be taken over $x$ because the discrepancy is a $J$-torsor and [every such geometric torsor lifts](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L124015-L124030). Let $Q_\sigma$ be the kernel torsor of comparisons of this lifted section above the specified $g_\sigma$. Write $q_\sigma$ for its geometric class in $M_A$. Multiplication of comparisons identifies the product of $Q_\sigma$ and $ {}^\sigma Q_\tau$ with $Q_{\sigma\tau}$ times the torsor of lifts of the defect. Thus
$$
 q_\sigma+{}^\sigma q_\tau-q_{\sigma\tau}=-h_{\sigma,\tau}\alpha .
 \tag{3}
$$
This is an identity of torsor classes. Associativity constants add no terms in this degree. All data can be taken on finite quotients after enlargement.

Compare the section at $cy$ with that at $y$ on $\mathcal A\times C$. The downstairs section and chosen $g_\sigma$ are identical there because they depend only on the original return. In the difference gerbe the descent torsors are therefore quotients of the two pulled-back $Q_\sigma$. On geometric classes this is the difference of pullbacks by $(a,c)\mapsto a f(c)$ and $(a,c)\mapsto a$. On the $C$ coordinate this gives $f^*q_\sigma$, precisely the Hochschild–Serre edge with the indicated convention. For the binary section the cochain is already closed, so its contribution has zero boundary. Equation (3) proves (2). $\square$

The [split-Cartan phase homomorphism](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L124506-L124537) works over the full splitting field $L$, where $\rho$ vanishes. It cannot be substituted for (2).

## 3. From the edge to an exact local and global criterion

**Theorem.** Suppose $p\mid e$ in the table, so $v_p(e)=1$. The following are equivalent.

1. One global change of allowed lifts makes the two covariance systems agree at every place.
2. The rotation extension $L/B$ embeds in a cyclic degree-$p^2$ extension of $B$.
3. For every finite place $w$ of $B$, the rotation character under local reciprocity kills $\mu_p(B_w)$, or equivalently every such root of unity is a norm from the local rotation algebra.

When these fail, the residual quotient class has exact order $p$.

*Proof.* Identify the $p$-part of $Z$ by sending the projection of $\alpha$ to $1\in\mathbf Z/p$. The carry in (2) then represents the Bockstein of $\rho$ for
$$
 0\to\mathbf Z/p\xrightarrow{\times p}\mathbf Z/p^2
       \to\mathbf Z/p\to0 .
$$
Indeed the indicated representatives lift $\rho$ to a cochain modulo $p^2$ and its coboundary divided by $p$ is the carry. The other primary parts give zero since $p h=dr$ and $p$ is invertible on them. Exactness gives (2) of the theorem precisely when the boundary vanishes. A lift of a surjective character is surjective. No dihedral extension of the larger group over $F$ is required.

If the boundary vanishes, (1) of §1 supplies $\psi_B\in H^1(B,M_A)$ with $f^*\psi_B=\xi|_B$. Its corestriction pulls back to $2\xi$. The earlier reflection comparison supplies $\psi_K$ whose corestriction pulls back to $p\xi$. For $2u+pv=1$ take
$$
 u\,\mathrm{Cor}_{B/F}\psi_B+v\,\mathrm{Cor}_{K/F}\psi_K.
$$
Its negative corrects the long inverse covariance globally. This is an actual finite Kummer comparison by §1. In particular divisibility of a complex-valued character group is not being assumed.

For the local test, all auxiliary tori split over $B_w$. Use Smith coordinates for $f$ so that the only nontrivial coordinate is the $e$-power map. The $p$-projection of $\alpha$ is a primitive $p$-torsion element up to a unit. In that coordinate (3) shows that the local difference character, modulo $e$ times finite characters, is a unit multiple of the rotation character of order dividing $p$. Explicitly, write $\alpha=a/e$ in this coordinate with $(a,e)=1$. Then $q_\sigma+a r_\sigma/(ep)$ is closed and multiplication by $e$ gives
$$
 \xi_w\equiv -a\,r_\sigma/p
       \pmod{e H^1(B_w,\mathbf Q/\mathbf Z)}
 \tag{4}
$$
up to the same inversion convention. The other coordinates contribute no obstruction. The cup evaluation on the split torus is local reciprocity pairing with the argument, possibly inverted with the Artin convention. On $z\in\mu_p(B_w)$ equation (4) is therefore a primitive power of the local rotation character at $z$. Every correction from $A$ evaluates trivially there.

Consequently equality over $F$ forces the local norm condition over $B$, by norm compatibility of [the comparison character](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L124180-L124194). More concretely the ratio at $z$ over $B_w$ equals the original ratio at $N_{B_w/F_v}z\in D(F_v)$, with the descended torus action understood. Nontriviality upstairs detects a genuine mismatch downstairs. No injectivity claim for arbitrary nonsplit-torus global edge maps is needed.

Conversely the local condition makes $\rho_w$ liftable at every finite place. Indeed a local multiplicative group is a valuation copy of $\mathbf Z$ times a finite group of roots of unity times a finite free $\mathbf Z_\ell$-module at residue characteristic $\ell$. On the valuation factor and the free pro-$p$ part there is no lifting obstruction. On the finite cyclic $p$-part the exact test is vanishing on its elements killed by $p$. This includes wild places. Archimedean places contribute nothing for odd $p$. Local reciprocity identifies the character kernel with the norm subgroup.

Finally the localization kernel of $H^2(B,\mathbf Z/p)$ is zero. By Poitou–Tate duality it is dual to the localization kernel of $H^1(B,\mu_p)$. For the latter pass to $B(\mu_p)$ of degree prime to $p$. A locally trivial Kummer class there defines a cyclic extension split everywhere, hence trivial by Chebotarev. Restriction followed by transfer then proves triviality already over $B$. Thus vanishing of the local Bocksteins gives the global lift. For the duality input compare [XXII's localization argument](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L124030-L124064) and its cited Poitou–Tate theorem, here applied at **finite** order. The order assertion follows from the earlier $p$ bound and detection. $\square$

**Finite support of the test.** At unramified places roots of unity are units and pass automatically. At a tamely totally ramified cyclic $p$-place of residue size $q$, norms of units reduce to $p$-th powers and every principal unit is already a $p$-th power in the base by Hensel. A uniformizer cannot contribute to a norm of valuation zero. Thus if $p\mid q-1$, the test passes exactly when $p^2\mid q-1$. This is a calculation on roots of unity, distinct from a valuation test on arbitrary polygon returns.

## 4. The cubic and two genuine dihedral quintics

### The pure cubic

The polynomial $X^3-2$ is Eisenstein and has discriminant $-108$. Its splitting field $L=\mathbf Q(\zeta_3,\sqrt[3]{2})$ has group $S_3$ and orientation field $B=\mathbf Q(\zeta_3)$. At 2 the polynomial for $\zeta_3$ is irreducible modulo two, giving the unramified quadratic completion of residue size four. The cubic remains Eisenstein there, so $L_w/B_w$ is cyclic, tame and totally ramified. The reduction of $\zeta_3$ generates $\mathbf F_4^\times$, whose cubes are all one. Thus $\zeta_3$ is not a norm. The ratio on the kernel has order three for **both** index-three markings and the index-six marking. In the last case the sixth-power coordinate still kills the same third roots. A calculation at the wild place 3 is unnecessary for nonvanishing.

### Why the pure quintic does not test this polygon

The splitting field of $X^5-2$ is $\mathbf Q(\zeta_5,\sqrt[5]{2})$. The degrees four and five are coprime, and the cyclotomic group acts faithfully on the rotations. The group is $C_5\rtimes C_4$ of order twenty. All involutions project to the unique involution in $C_4$ and together generate at most the dihedral subgroup of order ten. That subgroup fixes $\mathbf Q(\sqrt5)$. Using it changes the ground field. The pure quintic over $\mathbf Q$ is not a reflection field in a $D_{10}$ closure.

### A dihedral pair specified by ray class fields

Let $B=\mathbf Q(i)$ and let $q$ be 19 or 199, inert in $B$. Denote by $R_q$ the ray class field of modulus $(q)$ over $B$. The Gaussian integers are Euclidean, so
$$
 \mathrm{Gal}(R_q/B)
 \simeq \mathbf F_{q^2}^{\times}/\mu_4,
 \qquad |\mathrm{Gal}(R_q/B)|=(q^2-1)/4.
$$
The modulus is invariant under conjugation. By reciprocity conjugation acts on the residue quotient by the $q$-power. Define $L_q$ as the unique degree-five subextension over $B$, and $K_q=L_q^{\langle j\rangle}$ for ordinary complex conjugation $j$. These definitions specify actual number fields independently of a polynomial search. As $q\equiv-1\bmod5$, $L_q/\mathbf Q$ is dihedral of order ten. The reflection subgroup has trivial core, so the degree-five field $K_q$ has normal closure $L_q$. The ray quotient is generated by local units at the modulus because the ordinary class group is trivial. Thus the rotation extension is totally ramified there, and tame.

* For $19$ the ray group has order $90$ and $19^2-1=360$ has 5-adic valuation one. A primitive fifth root in the unramified quadratic completion reduces to a non-fifth-power. The index-five covariance residue has order five.
* For $199$ the ray group has order $9900$, divisible by 25. Its unique degree-25 subextension over $B$ contains $L_{199}$. This directly supplies the cyclic lift, with no unspecified local choices. The global correction in §3 therefore exists for the index-five mark. In fact conjugation acts by inversion even modulo 25 in this example.

**Descent of the detector.** In both negative examples the detecting place is inert in $B/F$, and the base residue size $q_0$ is $-1$ modulo $p$ ($2$ modulo three or $19$ modulo five). On the retained coroot quotient the reversal acts by minus one. In fact the common Weyl correction on $S$ fixes the primitive marking and hence acts trivially on that cyclic quotient, while $T$ acquires the extra inversion. On $Z$ the same sign follows from the description of $\alpha$ by pullback from $T$. Thus on the $p$-part of $D(\overline{F_v})$ the unramified Frobenius acts by $-q_0=1\bmod p$, combining character descent and cyclotomy. The local kernel element $z$ of order $p$ is already rational downstairs and its torus norm is $z^2$, still of order $p$. Taking the untwisted field norm of a scalar root instead would give one and would erase the detector incorrectly.

The orientation fields in the two negative examples need not contain the same global roots of unity. For the quintic example one uses the local fifth roots at 19. Demanding a global fifth root would miss the obstruction.

## 5. Reproducible controls

The script uses integer exponents for the comparisons of §2. It checks the shift of the exceptional edge, the defect at **every** vertex, the cocycle law and the nontrivial carry after a full rotation. The latter is a test on the finite cyclic quotient only. Inflation to a field can kill the class, as the 199 example demonstrates. The second part checks the finite-field norm and ray group calculations by exhaustive order certificates.

~~~python
from math import gcd, isqrt
from itertools import product

for p,e in [(3,3),(3,6),(5,5)]:
    def g(r,i):
        return -int(1 <= i % (2*p) <= 2*r)
    def carry(r,s):
        return (r+s)//p
    for r in range(p):
        for i in range(2*p):
            assert g(r,i)+int(i == 2*r)-g(r,i+1) == int(i == 0)
    for r,s in product(range(p),repeat=2):
        for i in range(2*p):
            assert g(r,i)+g(s,i-2*r)-g((r+s)%p,i) == -carry(r,s)
    for r,s,t in product(range(p),repeat=3):
        assert carry(r,s)+carry((r+s)%p,t) == carry(s,t)+carry(r,(s+t)%p)
    assert sum(carry(r,1) for r in range(p)) == 1
    assert not any((p*x-1)%e == 0 for x in range(e))
    assert all(gcd(a,p)==1 for a in range(1,e) if gcd(a,e)==1)

# F4 = F2[w]/(w^2+w+1), encoded as a+b*w.
def mul4(x,y):
    a,b=x
    c,d=y
    return ((a*c+b*d)%2,(a*d+b*c+b*d)%2)
one=(1,0)
assert {mul4(x,mul4(x,x)) for x in product(range(2),repeat=2)
        if x != (0,0)} == {one}

def prime(n):
    return n>1 and all(n%d for d in range(2,isqrt(n)+1))
for q,u,z in [(19,(3,1),(7,16)),(199,(13,1),(130,4))]:
    assert prime(q) and q%4 == 3 and q%5 == 4
    def mul(x,y):
        a,b=x
        c,d=y
        return ((a*c-b*d)%q,(a*d+b*c)%q)
    def power(x,n):
        out=one
        while n:
            if n&1:
                out=mul(out,x)
            n//=2
            x=mul(x,x)
        return out
    N=q*q-1
    assert power(u,N)==one
    assert all(power(u,N//r)!=one for r in range(2,N+1)
               if N%r==0 and prime(r))
    assert power(u,N//5)==z and z!=one and power(z,5)==one
    assert (power(z,N//5)==one) == (q==199)
    assert (N//4)%5==0 and ((N//4)%25==0)==(q==199)
    assert power(u,q)==(u[0],-u[1]%q)
    if q==199:
        assert power(u,N//25)==(61,114)
        assert power((61,114),5)==z
    print(q, N//4, z, "norm" if power(z,N//5)==one else "not a norm")
~~~

Expected lines are “19 90 (7, 16) not a norm” and “199 9900 (130, 4) norm”. In the norm test the criterion $z^{N/5}=1$ uses cyclicity of the finite multiplicative group. No numerical check of a gerbe or a spectral identity is intended.

## 6. Local, global and spectral boundaries

**Local.** The [regular unipotent anchor](https://github.com/jawest/langlands-atg/blob/145a7f22add461391915ea089a445f1af966996a/research/reductive-reciprocity/E8-UNIPOTENT-ANCHOR.md) compares relative orbit labels near the identity invariant and permits a constant adjustment at the anchor. The counterexamples concern unrestricted central translates. At a detecting place take a regular semisimple invariant in the common small neighborhood and a rational auxiliary argument there. Translating by the detecting kernel element fixes its abelianization but changes the ratio of the two reference phases by a nontrivial root of unity. The translation is free on this regular semisimple auxiliary fiber by [the torsor description](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L123885-L123900). Thus equality of the two raw phases on **all** translates is impossible. No failure of equality on sufficiently small arguments follows. These are ramified rotation places, outside the good unramified calculation [used for the basic test](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L128507-L128547).

**Global.** The positive case uses the restricted edge, transfer and one global Kummer adjustment, so it supplies exactly the covariance input needed for [the small-base argument](https://github.com/jawest/langlands-atg/blob/ab9c3608cfba5e08d2099be3b1b74daed5b87caf/research/reductive-reciprocity/E8-COPRIME-PHASE.md). Reciprocity trivializes a global character on diagonal rational points. It does not trivialize its value on a single local input. Even a global root of unity tested at a single place need not give value one. The nonzero calculations therefore do not conflict with global product formulas.

**Spectral.** [XXII's local response](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L125078-L125126) transforms with the covariance of its own polygon. [Relative frames](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L124261-L124305) divide out the appropriate phase. The [averaged fiber evaluation](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L130722-L130761) uses the actual character $\omega_{\phi_v}|_C(\eta_v\circ\rho_{\rm gauge})^{-1}$, where the gauge notation distinguishes that map from our rotation character. The argument above supplies neither a parameter with this prescribed restriction nor an equality of selected families. Conversely a mismatch between two geometric covariances does not force either spectral evaluation to vanish. What fails is a common unframed identification by abelianization corrections alone.

