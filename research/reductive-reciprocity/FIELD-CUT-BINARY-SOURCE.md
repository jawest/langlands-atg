# The binary source for definite $U(3)$ over $\mathbf Q(\sqrt3)$

**Review note.** This addresses the rank-three binary-source hypothesis in [One bit per real place](FIELD-CUT-TWO-BLOCK-SIGNS.md). It concerns a cuspidal plane and a line, not an arbitrary global parameter.

## Result

The binary source required in [FIELD-CUT-TWO-BLOCK-SIGNS, §§1–3](https://github.com/jawest/langlands-atg/blob/9f7ae82c401cb453cc34e2cf33d00177138db3e8/research/reductive-reciprocity/FIELD-CUT-TWO-BLOCK-SIGNS.md) exists throughout the regular locus specified there. Apply the binary dichotomy to **the inverse twist and the original cusp**, in that order. The square of the real Weil element rules out the original cusp as standard binary base change. Stability of the resulting source gives the divisor two directly from the rank-three theorem.

The automorphic calculation and the examples below use published results. Only the separate geometric interpretation in §7 uses the stipulated GL hypotheses. The proof uses neither a general inner-form classification nor a higher-rank trace comparison.

Let $F=\mathbf Q(\sqrt3)$, $E=F(i)=\mathbf Q(\zeta_{12})$, $c$ complex conjugation, $D=U(1)$, $G=U(I_3)$, and $G^*=U(2,1)$ the quasi-split group. Work with isometry groups. Orient the two complex places by fixing $i$. Write $I_x(z)=(z/|z|)^{2x}$, allowing $x\in\tfrac12\mathbf Z$.

Let $P$ be a unitary conjugate-self-dual cuspidal representation of $\mathrm{GL}_2(\mathbf A_E)$ with real-place lists $I_{u_v},I_{w_v}$, $u_v>w_v$ integers. Let $\chi$ be a Hecke character of $E$ trivial on $\mathbf A_F^\times$, with real-place parameter $I_{a_v}$, where $a_v$ differs from both entries. Suppose at every inert finite place the WD parameter of $P\boxplus\chi$ has zero monodromy and a single scalar inertia character. There is no bound on split ramification. Put
$$
                  \beta_v=\mathbf1_{\{w_v<a_v<u_v\}}.
$$

**Theorem.** There is a unique candidate on $G$ with standard transfer $P\boxplus\chi$ and the local choices below. Its multiplicity is
$$
         m=\frac{1+(2\beta_1-1)(2\beta_2-1)}2
           =\mathbf1_{\{\beta_1=\beta_2\}}.                         \tag{1}
$$
At a split place use the actual GL representation in one projection. At an inert place use the determinant twist of the spherical member. At infinity sort the three entries as $m_v>r_v>n_v$ and take highest weight $(m_v-1,r_v,n_v+1)$. The group is anisotropic over $F$, so discrete occurrences are cuspidal. A candidate of multiplicity zero is a well-defined restricted tensor.

In fact increasing the level cannot restore a rejected member even by choosing a different finite member of this packet. Section 4 proves this by passing through **occurring quasi-split representations**. It avoids assuming an unidentified equality of two historical local parametrizations. The box in the question gives exactly 17 occurring systems and eight absent ones when $d=1$, at every permitted binary conductor for which the stated binary input exists. This is not a count of invariant vectors or of all forms of any fixed level.

## 1. The two characters have different jobs

The three quadratic discriminants are $12,-4,-3$. The biquadratic conductor-discriminant formula gives $|D_E|=144=D_F^2$, so $E/F$ has no ramified finite place. At 2, adjoining $i$ to $F_2$ is the same as adjoining $\sqrt{-3}$, the unramified quadratic direction. At 3, $-1$ is a nonsquare in the residue field, again giving the unramified quadratic extension. The unimodular identity lattice defines the standard unramified group. See also [Blasius–Rogawski (BR), §1.8, pp. 60–62](https://gdz.sub.uni-goettingen.de/download/pdf/PPN356556735_0114/PPN356556735_0114.pdf#page=67) for finite identification up to inner automorphism and the compact weight formula.

By Hilbert 90,
$$
                      \chi(x)=\theta(x/x^c)
$$
for a unique automorphic character $\theta$ of $D$. Indeed the map is onto locally and on rational points. Units suffice at inert places since a uniformizer can be taken in $F_v$. This gives adelic surjectivity and kernel $\mathbf A_F^\times$. The character is unitary since the torus class group is compact. Divide the whole standard transfer by $\chi$ and write
$$
           B=P\otimes\chi^{-1},\qquad B\boxplus1,\qquad
           U_v=u_v-a_v,\quad W_v=w_v-a_v .
$$
At inert places $B$ is now unramified. Both scalar equality and $N=0$ are needed. Restoring $\theta\circ\det$ is a unitary automorphism of the automorphic space carrying the untwisted isotypic space onto the prescribed one.

Independently choose the character $\mu$ in [BR §0, p. 57](https://gdz.sub.uni-goettingen.de/download/pdf/PPN356556735_0114/PPN356556735_0114.pdf#page=64), extending $\omega_{E/F}$ on $\mathbf A_F^\times$. It satisfies $\mu^c\mu=1$ by the norm property. We may take it unitary and unramified at all inert places. Here are details to prevent an auxiliary conductor condition from entering the result.

The norm-one idèle class group of $F$ injects as a compact subgroup of that of $E$, since a principal multiplier fixed by conjugation belongs to $F^\times$. Extend its quadratic character there by character extension for compact abelian groups and trivially on a common positive norm direction. At the finitely many inert places where correction is needed, the restriction on units kills base units. Hence it factors through $\mathcal O_{E_w}^\times/\mathcal O_{F_v}^\times\simeq D(F_v)$ by $x/x^c$. Prescribe the inverse on those factors, trivial characters at other inert factors and at infinity. On the product of circles and maximal finite compact subgroups the intersection with $D(F)$ is $\mu_{12}$ by Kronecker. Cancel the discrepancy on it by a residue character at a fresh split prime prime to 12. Extend trivially across rational points and across the remaining discrete quotient by divisibility of the circle. Pull back along $x/x^c$ and multiply the initial extension. This does not change its restriction to the base. In particular $\mu_w$ is $-1$ on a common uniformizer at an inert place, and at infinity $\mu_v=(z/|z|)^{2t_v+1}$ for some integer $t_v$. There is no requirement of a common $t_v$.

## 2. Standard binary descent, including the direction of the twist

Set $Q=B\otimes\mu^{-1}$. Both $Q$ and $Q\mu=B$ are conjugate-self-dual cusps. In [BR §1.11, p. 64](https://gdz.sub.uni-goettingen.de/download/pdf/PPN356556735_0114/PPN356556735_0114.pdf#page=71), the involution on GL is conjugation followed by transpose inverse, the standard transfer $\tau_E$ restricts the parameter to $E$, and the nonstandard transfer is $\tau'_E=\tau_E\otimes\mu$. The last paragraph, citing [Rogawski, Theorem 11.5.1](https://doi.org/10.1515/9781400882441), puts **exactly one** of an invariant cusp and its $\mu$-twist in the standard image. Apply this to $Q$. Applying it only to $B$ would initially test $B\mu$ in place of the desired inverse twist.

Here is the local exclusion. Put $J=\left(\begin{smallmatrix}0&1\\-1&0\end{smallmatrix}\right)$ and let the nontrivial Galois element act by $g\mapsto Jg^{-t}J^{-1}$. For two distinct angular characters let $D(z)$ be their diagonal matrix. A real extension sends $j\in W_{\mathbf R}$ to $g\rtimes c$. The conjugation identity and $D(\bar z)=D(z)^{-1}$ imply $gJ=T$ diagonal. Since $J^t=-J$,
$$
           (g\rtimes c)^2=gJg^{-t}J^{-1}=-TT^{-t}=-I_2.
$$
But $j^2=-1$ and $D_B(-1)=+I_2$. This excludes standard descent for $B$. For $Q$ the entries are $2U_v-2t_v-1,2W_v-2t_v-1$ in units of $z/|z|$. Both are odd and distinct, giving the required elliptic extension. Compare the matrix calculation in [BR Proposition 4.1.2, pp. 80–81](https://gdz.sub.uni-goettingen.de/download/pdf/PPN356556735_0114/PPN356556735_0114.pdf#page=87). We use its calculation, not its hypothesis of a base change from a Hilbert cusp.

Consequently a cuspidal packet $\tau$ of quasi-split $U(2)$ has
$$
                       \tau_E=Q,\qquad \tau'_E=B.                 \tag{2}
$$
It is **stable** in BR's sense because $Q$ is cuspidal on GL. In particular a dihedral $Q$ still gives a stable source. A quadratic induction irreducible on the GL side is not two global lines over $E$.

**Independent check on the standard image.** [Mok, Theorem 2.4.2](https://arxiv.org/pdf/1206.0882#page=22) assigns the unique embedding sign to a simple conjugate-self-dual cusp. [Theorem 2.4.10](https://arxiv.org/pdf/1206.0882#page=28) imposes that factorization at every nonsplit place. [Theorem 2.5.4(a), Remark 2.5.5 and Example 2.5.8](https://arxiv.org/pdf/1206.0882#page=36) give Asai sign $(-1)^{N-1}\kappa$ and show that a single regular compact-type archimedean restriction forces $\kappa=+1$. Thus $Q$ has Asai minus, yet its embedding is **standard**. The original $B$ has Asai plus. The cubic standard sum requires plus on both $B$ and the trivial line. This distinction rules out a reversal of sign conventions.

The cusp $Q$ is cohomological: at both complex embeddings its infinitesimal coordinates are distinct half-odd-integers, and subtraction of $\rho_2$ gives dominant integral weights. For a complex GL group the corresponding unitary angular principal series is the cohomological representation of this regular infinitesimal character (equivalently use the regular algebraic conjugate-self-dual convention). [Caraiani, *Local-global compatibility and the action of monodromy on nearby cycles*, Theorem 1.2](https://arxiv.org/pdf/1010.2188#page=2) gives temperedness at **every** finite place. Untwisting preserves it. This removes any need for a conjectural Ramanujan input in the spectral calculation.

## 3. The ternary packet and its divisor

Take $\sigma=\tau\boxtimes1$ on $H=U(2)\times U(1)$. On restriction to $W_E$, the $2+1$ embedding multiplies the binary block by $\mu$ and leaves the line alone. See the explicit block matrix in [Newton–Thorne I, §1.5, pp. 11–12](https://arxiv.org/pdf/1912.11261#page=11), with $p=2,q=1,\ \mu_-= \mu,\ \mu_+=1$, and compare [BR §§1.9, 1.11, 4.2](https://gdz.sub.uni-goettingen.de/download/pdf/PPN356556735_0114/PPN356556735_0114.pdf#page=88). This use of the embedding is purely local and fixes the twist convention. Therefore the standard target is
$$
                 (\tau_E\otimes\mu)\boxplus1=B\boxplus1.          \tag{3}
$$
Even if $\mu$ is ramified at an auxiliary split prime the twists cancel. Had we taken $B\mu$ as the standard source with the same embedding, we would have produced $B\mu^2$. Its angular labels are shifted by $2t_v+1$, so the error is visible already at infinity.

[BR §1.9, p. 62](https://gdz.sub.uni-goettingen.de/download/pdf/PPN356556735_0114/PPN356556735_0114.pdf#page=69) gives the functional transfer $\Pi'=\Pi'(\sigma)$ on $G^*$. To be precise about discreteness, use Rogawski, *Automorphic Representations of Unitary Groups in Three Variables*, Theorem 13.3.2, as summarized in [Ballantine, *Ramanujan Type Buildings*, pp. 1134–35, “Global Packets on U(3)”](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/1A88332BEEB04572FD0D4139ABB944AF/S0008414X00019180a.pdf/ramanujan-type-buildings.pdf#page=14). The excluded semi-regular toral source cannot have cuspidal binary GL transfer. Our source is also not one-dimensional. Thus the packet is discrete and cuspidal. This uses the number-field result cited there, not the special ground field of the building application.

The last sentence following (1.9.1) on p. 62 states precisely that a stable cuspidal source has $X(\Pi')=\{\sigma\}$. In particular the divisor $n(\Pi')=1+|X(\Pi')|$ is **two**. No separate uniqueness conjecture for all weak descents is needed. The three local preimages at a real place do not give three global sources. [BR §1.10, pp. 63–64](https://gdz.sub.uni-goettingen.de/download/pdf/PPN356556735_0114/PPN356556735_0114.pdf#page=70) takes the same source set and divisor for the corresponding inner packet. All compact places are eligible because the labels are distinct.

### 3.1. Actual local transfer

* At a split place $v=ww^c$ use projection to $w$. The normalized induction of $B_w\boxtimes1$ is the irreducible tempered GL representation with parameter $\mathrm{rec}(B_w)\oplus1$. The other projection gives the conjugate contragredient. In particular split monodromy is preserved. After restoration the two summands are $\mathrm{rec}(P_w)$ and $\chi_w$.
* At an inert place the central character of $B$ restricts trivially to $\mathbf A_F^\times$. Indeed it kills norms by conjugate duality and so restricts either trivially or as $\omega_{E/F}$. The integral real labels exclude the latter. Thus the Satake pair of $B_w$ is $\{x,x^{-1}\}$. The standard source has $\{-x,-x^{-1}\}$, and the endoscopic target has $\{x,1,x^{-1}\}$. For $U(3)$ a twisted diagonal Satake representative $s\rtimes c$ squares to the pair of ratios $s_1/s_3,s_3/s_1$ and a middle one. The ratios up to inversion determine the class since twisted diagonal conjugation scales the outside entries together and changes the middle by a square. Thus there is a unique spherical choice, also when $x=\pm1$. These identifications agree with [Newton–Thorne I, Proposition 1.7](https://arxiv.org/pdf/1912.11261#page=13) for the unramified and split tests. Section 4 checks that no other finite candidate is missed.
* At infinity the standard binary source has BR indices $U_v-t_v-1,W_v-t_v-1$. The target labels are $U_v,W_v,0$, since multiplying by $\mu_v$ adds $2t_v+1$ in angular units. Restoring $\theta_v$ adds $a_v$ to all three. BR §1.8 gives the compact highest weight stated in the theorem.

## 4. Why changing finite level cannot help

There is a useful way to address possible ambiguities at bad primes without identifying two constructions of all local packets. We give it explicitly. It suffices initially to know (3) at good places from the functional transfer, and the real packet from BR's displayed formulas.

**First, every finite part in $\Pi'$ occurs on the quasi-split group with some infinity choice.** Keep any restricted tensor of its finite members. Their product sign is fixed. For each of the three columns on [BR p. 63, upper table](https://gdz.sub.uni-goettingen.de/download/pdf/PPN356556735_0114/PPN356556735_0114.pdf#page=70) the three quasi-split real choices include both signs. With just one global source we can choose one real sign to correct the total product. Formula (1.9.1) gives multiplicity one. The same conclusion would not follow merely from the existence of one unramified member, nor from independent adjustment of three hypothetical global signs.

**Second, the quasi-split discrete spectrum forces one finite part.** Use [Mok, *Endoscopic classification of representations of quasi-split unitary groups*, §§2.4–2.5, Theorems 2.5.1–2.5.2](https://arxiv.org/pdf/1206.0882#page=32) in the standard embedding. A quasi-split discrete occurrence with good standard data (3) must have global parameter $B[1]\boxplus1[1]$. To see this, any longer Arthur string would have at some good place a root of absolute value greater than one: one root of the unitary cuspidal block has modulus at least one by its determinant and the string includes an outward shift. The target is tempered. With lengths one, GL isobaric strong multiplicity one identifies the cusps, including the unique line. Here the good-place comparison uses the spherical normalization in [Mok §7.1, (7.1.1)](https://arxiv.org/pdf/1206.0882#page=189) and [Lemma 8.5.2, (8.5.7)](https://arxiv.org/pdf/1206.0882#page=243), and the split identification preceding (2.5.1).

At every split place the packet is a singleton. At an inert place the bounded unramified rank-three parameter has **trivial component group modulo the dual center**. More explicitly:

| $x$ | Centralizer on multiplicity spaces | Effect of the central minus |
|---|---|---|
| $x\ne\pm1$ | $\mathrm{GL}_1\times O(1)$ | generates the components |
| $x=1$ | $O(3)$ | determinant minus |
| $x=-1$ | $\mathrm{Sp}_2\times O(1)$ | generates the components |

Indeed the trivial unramified line has conjugate-orthogonal sign and the unramified quadratic line has conjugate-symplectic sign, as evaluated on the square of a Frobenius lift in Mok §7.1. The target has positive parity. This proves the table and deals with the easily missed double negative eigenvalue. By Theorem 2.5.1(b) the packet is a singleton, necessarily the spherical representation of §3.1. No odd-residue-characteristic assumption has entered. This argument concerns $U(3)$: one should not extrapolate the odd-dimensional component calculation to all $U(2)$ packets.

Combining the two steps forces the indicated finite part for **every** member of the classical packet. In particular the prescribed finite member exists. The inner correspondence in BR §1.8 keeps precisely those finite parts. More generally if an inner discrete representation has the same good data, BR §1.10 sends its discrete packet to a discrete quasi-split packet agreeing at finite places. To justify agreement even at exceptional places in this last assertion, one can also proceed as follows. A stable packet is excluded by the non-discrete GL support $B\boxplus1$. For an endoscopic source the one-dimensional alternative would give a shifted binary string, and a toral source three GL lines, both impossible at good places. Thus the binary source is stable cuspidal, the same one-source sign adjustment works and the same quasi-split argument pins its finite part. The quasi-split real components of an occurring member have the discrete parameter fixed by Mok, hence BR §1.8 fixes the compact weights. This proves the no-rescue assertion for this near-equivalence class. The common determinant twist transports the argument back to the original conductors.

## 5. Evaluation of the inner formula

At every finite place the sign is positive. [BR p. 64, first paragraph](https://gdz.sub.uni-goettingen.de/download/pdf/PPN356556735_0114/PPN356556735_0114.pdf#page=71) gives a positive member at a quasi-split place and specifies the unramified one when available. At split places use uniqueness, including ramified split representations. At inert places work after dividing by $\chi$.

The [three sources on BR p. 63](https://gdz.sub.uni-goettingen.de/download/pdf/PPN356556735_0114/PPN356556735_0114.pdf#page=70) and the lower compact display give the following table. We use restored labels since common translation does not change the row.

| Position of $a_v$ | BR source | Compact sign |
|---|---|---:|
| largest | $\sigma^-$ | $-1$ |
| middle | $\sigma^o$ | $+1$ |
| smallest | $\sigma^+$ | $-1$ |

The source superscript is not its compact sign. In particular the quasi-split member $\pi^o$ in the **upper** table is not the compact representation. Substituting the lower display and $n=2$ as divisor in the final equation on p. 63 proves (1). BR p. 64 attributes the inner identity to Rogawski (14.6.1), p. 241, and explicitly warns that every member can have zero multiplicity. The later noncompact real place of §1.12 is used for a Picard surface, not required by §1.10. There is no remaining global root number to insert in this stable cuspidal case.

As a check against the general ordering calculation, the binary positions in a decreasing triple are respectively $\{2,3\},\{1,3\},\{1,2\}$. The parities of the sums of the zero-based positions are odd, even, odd. The signs agree exactly with the compact table. This is a comparison after the calculation. No general trace identity is used to derive it.

## 6. The grid without a binary existence assumption

### 6.1. A classical cusp for every $M=12d$

Let $L=E(\sqrt5)$. Its Galois group over $\mathbf Q$ is elementary abelian of order eight. If $\zeta_k\in L$, then $(\mathbf Z/k)^\times$ has exponent dividing two, so $k\mid24$ by the prime-power unit groups. Containing $\zeta_8$ would require $\sqrt2$, excluded by the quadratic square classes generated by $-1,3,5$. Thus $\mu(L)=\mu_{12}$. In particular $M=12d$ works for every positive integer $d$.

For each complex place oriented over $i$, assign $I_M$ or $I_{2M}$ according to the sign of $\sqrt5$, independently of the sign of $\sqrt3$. The resulting infinity character kills global units because $u/u^c$ is a root of unity (it is a unit all of whose conjugates have modulus one). Extend with trivial finite-unit restrictions across principal idèles, then over the finite class group by divisibility of the circle. Denote the resulting Hecke character by $\gamma$ and put $\alpha=\gamma/\gamma^c$. This ensures conjugate duality and doubles both angular exponents. It does not introduce finite ramification.

For the nonidentity $\delta\in\mathrm{Gal}(L/E)$, we have $\alpha^\delta\ne\alpha$ already at infinity. Hence $\alpha$ cannot factor through the norm to $E$. Apply [Jacquet–Langlands, *Automorphic Forms on GL(2)*, Proposition 12.1 and preceding local description, p. 197](https://publications.ias.edu/sites/default/files/Automorphic-forms-on-GL2.pdf#page=203). The local Weil inductions form a cuspidal automorphic $P$ on $\mathrm{GL}_2(\mathbf A_E)$. It is unitary and conjugate self-dual since induction commutes with duality and the commuting field involutions. At each chosen embedding the list is $(4M,2M)$. This construction is purely automorphic.

The relative extension $L/E$ is unramified off 5 by the discriminant of $\mathbf Q(\sqrt5)$, and is tamely ramified quadratic above 5 since $E/\mathbf Q$ is unramified there. This prime is inert in $F/\mathbf Q$ and split in $E/F$. At each prime over 5 the unramified local character of $L$ extends to an unramified character of $E$ locally (the residue degree is one). Its induction is the sum of that extension and its twist by the ramified quadratic character. Hence inertia has a one-dimensional fixed space and Swan conductor zero, so the standard conductor exponent is one. Everywhere else the binary parameter is unramified. In particular the example needs no inert correction. This is **not** an everywhere-hyperspecial example.

### 6.2. Varying the line

The Minkowski bound for $E$ is $18/\pi^2<2$, so its class number is one. Each valuation generator on the split part of $D$ is realized by $y/y^c$ with $y$ a prime generator. After division by $D(F)$, prescribing a character trivial on all finite maximal compact subgroups amounts precisely to prescribing circle exponents trivial on the intersection $\mu_{12}$. The two embeddings send $\zeta_{12}$ to its first and fifth powers, giving
$$
                         a_1+5a_2\equiv0\pmod {12}.
$$
This also proves uniqueness. Each such GL line is trivial at inert places because it kills units and a common uniformizer.

Set $a_1=12s,\ a_2=12t$, with $s,t$ independently in $\{0,\ldots,6d\}\setminus\{2d,4d\}$. All lines exist and are distinct. The binary cusp is fixed. There are $2d-1$ middle choices and $4d$ extremes per column. Consequently
$$
  N=(6d-1)^2,\qquad
  N_1=(2d-1)^2+16d^2,\qquad N_0=8d(2d-1).
$$
For $d=1$ the choices are $0,1,3,5,6$ with only $3$ middle. Thus **17 of 25** occur, and the eight with exactly one entry $3$ fail. In particular $(0,6M)$ occurs and $(0,3M)$ fails. Relative weight pairing detects only the five diagonal pairs. Every off-diagonal line is moved by the automorphism over $\mathbf Q(i)$, and the unique line in the isobaric support prevents the sum being invariant under that automorphism.

### 6.3. What “all conductors” means

For any fixed binary cusp with these infinity lists and unramified at inert places, this same box gives the same counts, regardless of split conductor. This follows directly from (1). The 25 systems at $d=1$ in §6.1 have a common finite standard conductor because the lines are unramified. They need not have identical split eigenvalues. The same count persists under an arbitrary common determinant twist with zero real exponents, even with wild inert conductor. For a preassigned scalar-ramified binary block the literal unramified lines do **not** satisfy common inertia. Use a translated family of lines with the matching inertia, by the character prescription in §1. No existence of a cusp of every prescribed conductor ideal is asserted.

There are examples of arbitrarily high conductor even keeping the unramified lines unchanged. Choose a fresh split prime of odd residue characteristic away from 6. On its residue-unit filtration choose a character nontrivial on the last quotient $1+\mathfrak p^{k-1}$ modulo $1+\mathfrak p^k$ for $k\ge2$, trivial on the prime-to-residue-characteristic roots of unity. Such a character extends from the finite principal-unit subgroup, and kills $\mu_{12}$. Globalize it on $D$ with trivial real exponents and trivial other unit restrictions as above. Twist the binary cusp alone by the pullback. Both local characters at that split projection acquire conductor exponent $k$, so the binary exponent is $2k$. The real tests and the inert data are unchanged. This gives genuine variation of level and does not infer level independence from a count at a single conductor.

### 6.4. Reproducible checks

~~~python
from itertools import product
from math import gcd

# Elementary abelian cyclotomic quotients among the possible divisors of 24.
assert all(all((x*x-1) % k == 0 for x in range(k) if gcd(x,k)==1)
           for k in (3,4,8,12,24))
assert 2 not in {(-1)**a * 3**b * 5**c for a,b,c in product(range(2), repeat=3)}
assert pow(3,2,5) == 4 and pow(-1,2,5) == 1
assert pow(-1,1,3) == 2

def compact(d,s):
    values = sorted([4*d,2*d,s],reverse=True)
    i = values.index(s)
    return (-1,1,-1)[i]

for d in range(1,101):
    S = [i for i in range(6*d+1) if i not in (2*d,4*d)]
    signs = {s:compact(d,s) for s in S}
    assert all((12*s+5*12*t)%12 == 0 for s,t in product(S[:5],repeat=2))
    passed = sum((1+signs[s]*signs[t])//2 for s,t in product(S,repeat=2))
    assert passed == (2*d-1)**2 + (4*d)**2
    assert len(S)**2-passed == 8*d*(2*d-1)
    if d==1:
        assert passed==17 and len(S)**2==25
        print(S,passed,len(S)**2-passed)
~~~

The finite calculation checks the signs and count, not the existence of the packet or the trace formula. The square-class argument in §6.1 uses the prime-power restriction before testing divisors of 24.

## 7. Optional arithmetic interpretation and source audit

For the stipulated classical [GL reciprocity input](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L22460-L22477), $P$ and $\chi$ are L-algebraic in their **original** normalization. They give a unique irreducible plane and a line over $\Gamma_E$, each conjugate self-dual. Conversely such geometric blocks with the stated regular and finite WD tests give the automorphic data above. For the line, conjugate duality forces triviality on norms and the integral real exponents exclude the quadratic restriction. The pinned [weights and finite comparison](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L19484-L19517) give angular exponent $-h$ for the signed Hodge–Tate integer $h$ at weight zero and the full Frobenius-semisimple WD of the standard transfer, including [the Fontaine branch above the coefficient prime](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L9545-L9547). This is a test on WD inertia, not on raw coefficient-prime inertia. The auxiliary $\mu$ has half-integral first exponent. No geometric line for $\mu$ alone was used. The inverse recovers the blocks from good GL support, distinguished by rank. No multiplicity of a geometric extension class is being counted.

I checked the page images of [BR, *Motives for Hilbert modular forms*, Invent. Math. 114 (1993)](https://doi.org/10.1007/BF01232663), in particular printed pp. 62–64, scan pages 69–71 of the [Göttingen volume](https://gdz.sub.uni-goettingen.de/download/pdf/PPN356556735_0114/PPN356556735_0114.pdf#page=69), and compared the calculation on pp. 80–82. The inner formula is explicitly printed in BR. Their attribution to Rogawski is to a consequence of his equation, not a claim that his monograph prints this same display. The number-field discreteness criterion from Rogawski 13.3.2 is used via its published account identified in §3. I did not independently inspect the full monograph. The rank-three inputs are specific to the stable cuspidal binary source. Neither the one-dimensional binary variant nor the three-line source count is covered by this argument.
