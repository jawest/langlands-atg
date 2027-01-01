# Two unrestricted places at the $E_6$ Levi

## A rank formula from one ordinary change, and an obstruction to using only ordinary chambers

**Result.** In the transverse geometry of XXVI.A §118, the full rank is recovered by an alternating difference of order $16f-1$ on the two **one-unrestricted** calculations. The formula uses the first change of site, from unrestricted to ordinary at $A$, retaining the $B$ weights. It needs neither a second change of site nor the identification of a boundary facet with absolute homology. One can replace the full induction and face rules by generic Euler-rank tests on a smooth Levi locus. In particular lower-degree errors in those ranks are invisible.

There is also a limitation. A family of explicit modules on the same rank-one matrix cone changes the full rank while leaving **all four twice-ordinary Euler ranks** unchanged. Even an involution exchanging the signs does not determine the absolute rank. With an ordinary calibration, a numerical symmetry gives a parity test for occurrence.

These are conditional deductions and a local algebra obstruction. No arithmetic comparison of the new generic ranks is asserted for the actual fold.

### Sources and question

The target is (J) of the [Levi ledger, §6](https://github.com/jawest/langlands-atg/blob/c29a74226374cff839c3dcc9a5dd79862158eec3/research/reductive-reciprocity/F4-E6-LEVI-LEDGER.md#6-the-weakest-e-side-input-and-a-checkable-weaker-sufficient-statement). We use the [classical specialization note](https://github.com/jawest/langlands-atg/blob/a6c2c0d22ddef22b524b1a1295fc277d7e70366e/research/reductive-reciprocity/F4-CLASSICAL-SPECIALIZATION.md) only to separate the subsequent classical comparison from this crossing. All numbered manuscript references below are to [XXVI.A at the December revision](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex), taken conditionally.

Use split adjoint $E_6$ with simply connected dual $H$, minuscule Levi $L$ of derived type $D_5$, and the two distinct dyadic places $A,B$ of equal even local degree $f$. Let
$$
 c=16f,\qquad p_S=[W_H:W_L]^{|S|}=27^{|S|}.
$$
Use the same prepared field, shear, passive Iwahori tests, trivial twist, probes and remaining ordinary flags on all sides. Write $c_L$ for the signed ordinary Levi rank with the central characters variable, as in [118.6](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L80145-L80155). Write $c_H(x)$ for the alternating generic rank after both unrestricted testers at a nearby smooth full point off the walls, divided by the tester rank. Then
$$
 \mathrm{(J)}\qquad |c_H(x)|=p_S|c_L|.
$$
[118.7](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L80156-L80173) proves a signed equality under 118.1–118.6. [128.4](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L96131-L96160) gives sufficient finite tests, explicitly including the indicated closed-face and relative arrows. Neither theorem supplies these arithmetic inputs. The critical issue is what information must pass from the split calculation to the full one.

## 1. Precise smaller package

Here and below, “generic length” on an irreducible reduced locus means length at its defining prime in the ambient scalar ring. In particular transverse nilpotents count. All modules have bounded homological grading. Use the following assumptions only for the local calculation.

1. **Geometry.** Use [118.1–118.2](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L79953-L80026) and the measured quotient and smoothness conclusions of [118.8](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L80189-L80260). In the selected chambers $O$ the completed branch $Y_0$ is a smooth neutral factor times the cone on $\mathbf P^{c-1}\times\mathbf P^{c-1}$. Its vertex locus is the Levi locus. On that locus impose the internal cuts at $A$ to obtain $Y_A$, then at $B$ to obtain $Y_{\rm ord}$. These are smooth coordinate cuts. The two external families have weights $+1,-1$ for the effective central torus. In each family any $c$ of the $2c$ differentials are independent.
2. **Absolute tester on the branch.** Retain the selected finite coherent weight modules $M_\mu^i$ of [lines 80728–80755](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L80728-L80755), with one copy per matrix-unit weight. Require the commuting cube operations, the support on $Y_0$, the pair-product identities up to nilpotence and the invertibilities in that lemma. Require the full-point reading of [lines 80791–80814](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L80791-L80814), including the passive chamber count. Thus if $n$ is the common alternating generic length per weight then $c_H(x)=p_S n$ on the chosen nearby full germ. These are local consequences used from the chart and support comparisons. In particular this is an assumption on the actual unrestricted arithmetic tester, not a deduction from its list of eigenvalues. It has no Levi rank in it.
3. **One change at $A$.** For $\sigma=+,-$ take the internal negative cuts and the $c$ external arrows of sign $\sigma$ at $A$, corresponding to the $-\sigma$ chamber. Require the ordinary-change spectral sequence of [118.5(3)](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L80104-L80143) only for this operation, respecting the indicated $B$ weights and scalar support. In fact it suffices that its signed generic lengths on $Y_A$ agree with those of the one-unrestricted modules at the weights specified below, and that the latter have reduced support contained in $Y_A$. We do not require a change at $B$ in the rank formula. If one works directly with the first cube homology, even this comparison is unnecessary, but the numerical test is then on the original two-site object.

Here $D$ is the smooth completed scalar ring of the manuscript. One may work on small analytic representatives with compatible completions. Use all spectral equations needed for the selected branch and for the readings in item 2. The package does not assert that the original finite arithmetic tests can be restricted to absolute chains without losing those equations.

## 2. A formula involving only generic weight lengths

Index the $c$ external pairs at $B$ by $[c]$. Fix one index $r$ to omit. For $J\subset[c]$ choose the positive endpoint exactly on $J$ and the negative endpoint elsewhere. For internal pairs at $B$ fix the source endpoints for the negative internal cuts. Call the resulting weight $\mu(J)$. If several choices give the same weight, count them separately in sums. Internal endpoint choices give the same lengths by invertible reverse arrows.

Let $M_{A,\sigma}^i$ denote the result after changing $A$, with $B$ still unrestricted. Set
$$
 F_\sigma(J)=\sum_i(-1)^i
 \mathrm{length}_{D_{\mathfrak p_A}}
 (M_{A,\sigma,\mu(J)}^i)_{\mathfrak p_A},
 \qquad \mathfrak p_A=I(Y_A).
$$
The same definition on the first cube uses **total** degree. These are signed generic lengths before any $B$ ordinary comparison. In particular they are not dimensions of underived fibers at the special point $b$.

**Theorem 1 (one change).** Under §1, for every choice of omitted pair,
$$
 \boxed{\quad \frac{c_H(x)}{p_S}
 =\sum_{J\subset[c]\setminus\{r\}}(-1)^{|J|}
       \big(F_+(J)-F_-(J)\big).\quad} \tag{1}
$$
The right side is independent of $r$. No vanishing of either extreme or of any interior weight enters.

*Proof.* We detail where the argument departs from the printed proof. Include lifts of parameters of $Y_{\rm ord}$ in all scalar cuts. By the [scalar intersection calculation](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L80861-L80930) the product cube omitting pair $r$ has Euler length $en$ with $e=\binom{2c-2}{c-1}$. Indeed the $2c-1$ external products give a homogeneous system of parameters on the cone, since either projective factor kills at most $c-1$ of the chosen linear forms. The internal products and ordinary parameters cut the neutral factor. Filtering by nilpotent differences reduces the Euler length to multiplicity times generic length.

Use the [orientation expansion](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L80931-L80969), fixing the omitted endpoint negative. The remaining $2c-1$ external arrows have a majority of at least $c$. Invertibility off the split locus gives finite-length tests after including the internal and parameter cuts. Reversing a minority direction negates the Euler length, by additivity on the two endpoint complexes. Thus if $\chi_\pm$ are the two uniform orientations,
$$
 en=\sum_{j=0}^{c-1}(-1)^j\binom{2c-1}{j}(\chi_++\chi_-)
    =(-1)^{c-1}e(\chi_++\chi_-).
$$
So far this is the manuscript's intersection argument. We do **not** invoke [118.16](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L80820-L80859).

Take the $A$ cube first. Its homology has reduced support in $Y_A$: the $c$ same-sign arrows exclude the nonsplit locus and the internal pairs cut out the internal flags. This is the support argument of [lines 80971–80989](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L80971-L80989). For a fixed external vertex at $B$, the internal $B$ cube and the remaining parameters now have finite-length homology **on their own**. In fact identify each internal edge backwards by the invertible reverse. Commuting squares identify the cube with scalar products up to commuting nilpotent differences. A finite filtration by the action ideal of these differences and the equations of $Y_A$ makes the products literal coordinates. On smooth $Y_A$ these coordinates together with the lifted ordinary parameters are a regular system of parameters. Their Koszul Euler length on each successive quotient is its generic rank, by a finite free resolution. Adding yields exactly the generic length used in $F_\sigma$. This argument can be made on the first cube page, so only generic length compatibility is needed to substitute actual one-unrestricted homology.

Filter the remaining external $B$ cube by vertices **after** including those internal and scalar cuts. All vertex Euler lengths are now defined. In the positive orientation a vertex has degree $c-1-|J|$, in the negative orientation degree $|J|$. Consequently
$$
 \chi_+=\sum_{J\not\ni r}(-1)^{c-1-|J|}F_+(J),\qquad
 \chi_-=\sum_{J\not\ni r}(-1)^{|J|}F_-(J).
$$
Since $c$ is even, division by $-e$ proves (1). In particular no ranks of differentials between the **external** $B$ vertices after changing $A$ are required. $\square$

## 3. Weaker tests for the crossing

Average (1) over omissions and put
$$
 a_\sigma(j)=\binom cj^{-1}\sum_{|J|=j}F_\sigma(J),\qquad
 D_i(a)=\sum_{j=0}^{c-1}(-1)^j\binom{c-1}{j}a(j+i).
$$
A subset of size $j$ survives $c-j$ omissions. Hence
$$
 n=D_0(a_+)-D_0(a_-). \tag{2}
$$
These averages are rational. Use the unaveraged formula for congruences.

**Sufficient test without a second ordinary change.** Suppose on $0\le j<c$ the generic ranks have the form
$$
 a_+(j)=m\,{\bf1}_{j=0}+P_+(j),\qquad a_-(j)=P_-(j),
 \qquad \deg P_\pm\le c-2,\qquad |m|=|c_L|.
$$
Then (J) follows by finite differences. This asks only for a distinguished excess at the lowest layer and a degree bound on the rest. For instance an arbitrary common contribution on corresponding subsets cancels in (1), without any polynomial bound. Contributions supported on proper closed subsets of $Y_A$ also disappear. The printed face rule asks for actual module vanishing outside a specified face on an entire germ. Here even nonzero generic interior contributions in one degree may be allowed.

**Alternative if one ordinary comparison is known.** For a fixed omission define
$$
 L_\sigma=\sum_{J\not\ni r}(-1)^{|J|}F_\sigma(J),\qquad
 U_\sigma=\sum_{J\not\ni r}(-1)^{|J|}F_\sigma(J\cup\{r\}).
$$
By the same vertex argument with all $B$ arrows restored, the twice-ordinary positive cube after $A,+$ has signed Euler length $C_+=L_+-U_+$. Assume $C_+=c_L$ via one ordinary calibration, with its actual comparison of tests. Then
$$
 n-c_L=U_+-L_- . \tag{3}
$$
Thus **only two complementary partial sums need agree**. Separate vanishing, an identification of both induced objects, or an isomorphism of the relative cones is unnecessary for this deduction. A sufficient structural test is equality of the two signed generic vertex sums in the Grothendieck group of finite-length modules at $\mathfrak p_A$. For example any filtration pairing their opposite-parity errors with isomorphic generic pieces will do. One can instead require both complementary systems to extend across one other index with equal signed lengths on paired subsets, so that each partial sum cancels independently.

**Opposite chambers and parity.** If $F_-(J)=F_+([c]\setminus J)$ then $L_-=-U_+$ since $c-1$ is odd. Therefore $n=c_L+2U_+$. The same congruence modulo two holds if the symmetry holds only modulo two. For odd $c_L$ this forces $c_H(x)\ne0$. It does not imply (J). The symmetry is an extra input. Merely having equal local degrees does not identify cohomology in the two chambers with these shifts and signs.

## 4. A family invisible to all four ordinary Euler ranks

We give a countermodel to a stronger shortcut. The model is local algebra on the actual Segre cone, not an automorphic construction. It respects the external product relations, common generic lengths, invertibility on the relevant opens and both successive Koszul changes. It does **not** impose the boundary induction rule. This distinction matters for interpreting the obstruction.

Let $E$ have characteristic zero. Give $R=E[u_1,\ldots,u_c,v_1,\ldots,v_c]$ integer degrees $+1$ on the $u$'s and $-1$ on the $v$'s. Let $R_m$ be its degree-$m$ piece over $R_0=E[u_i v_j]$. Work at the cone vertex and complete these finite $R_0$-modules. Finiteness follows by pairing opposite variables until only $|m|$ unpaired variables remain. Each $R_m$ has generic rank one: after inverting $u_1v_1$ multiplication by $u_1$ shifts degree isomorphically.

At each site assign $c$ positive arrows and $c$ negative arrows. Choose the $2c$ positives as linear forms in $u$ with any $c$ independent, and the negatives similarly in $v$. Vandermonde rows at distinct integers suffice. For an integer $q$ set the module at a pair of external vertices $I,J\subset[c]$ equal to
$$
 \mathcal M(q)_{I,J}=R_{|I|+|J|-c+q}.
$$
Positive arrows multiply by the positive forms and negative arrows by the negative forms. Products commute and are the scalar bilinears. If a positive form is nonzero on a nonsplit orbit, a negative form is also nonzero there, so division by their product inverts the positive arrow locally. This gives the required majority test. One may repeat the modules by central weight across the tester grid and tensor with smooth internal variables, whose forward arrows are coordinate multiplication and whose reverses are identities. Internal cuts then contribute a single copy in degree zero. Repeated weights have the same central degree. We claim compatibility only with the indicated cube and rank data, not the full algebra of local arithmetic correspondences.

**Calculation.** Put $h(n)=\binom{n+c-1}{c-1}$ for $n\ge0$ and zero otherwise. Changing $A$ in the positive direction is the homogeneous piece of the Koszul complex on a basis of $u$-forms, with target degree $j+q$ at $|J|=j$. It leaves only $E[v]_{j+q}$ in degree zero, using the signed grading. The negative change leaves $E[u]_{j-c+q}$. Thus
$$
 F_+(J)=h(-j-q),\qquad F_-(J)=h(j-c+q). \tag{4}
$$
Here the surviving modules are at the vertex of the transverse cone, generically along the neutral coordinates. Every $\mathcal M(q)$ contributes **one** to $n$. Formula (2) recovers one for every integer $q$: use
$$
 h(-j-q)-h(j-c+q)=\binom{-j-q+c-1}{c-1}
$$
with the polynomial binomial convention, since $c-1$ is odd. Its leading coefficient in $j$ is $-1/(c-1)!$. This explains why degree $c-1$ cannot replace $c-2$ in the sufficient test without a leading-coefficient condition.

For $q=0$ only the minimum survives after $A,+$ and only the maximum after $A,-$. For $q>c$ the entire $A,+$ result vanishes. After $A,-$ the remaining $B$ positive cube is the degree-$q$ piece of the Koszul resolution on a basis of the $u$'s over $E[u]$, so it is acyclic. The $B$ negative arrows are zero on the surviving polynomial ring, so the $--$ result retains homology in degree $i$ of dimension
$$
 \binom ci h(q-c+i),\qquad 0\le i\le c .
$$
Its **Euler rank** vanishes because the $c$-th difference of this degree-$(c-1)$ polynomial is zero. Its graded homology is nonzero. Equivalently the two negative lists together give $c$ regular Koszul generators and $c$ redundant ones. A mixed pair of lists resolves the origin and retains only its degree-$q$ piece, zero for $q\ne0$. Negative $q<-c$ exchanges the roles.

Consequently $\mathcal M(0)$ and $\mathcal M(0)\oplus\mathcal M(c+1)$ both have all four ordinary Euler ranks one and the **same entire** $A,+$ output, but generic ranks one and two. Thus even adding the positive-side extreme-face assertion to four ordinary rank comparisons is insufficient. Adding both $\mathcal M(c+1)$ and $\mathcal M(-c-1)$ instead gives rank three with all ordinary Euler ranks still one and exact opposite-layer symmetry. Choose the two Vandermonde lists identically in opposite variables to realize sign exchange. This rules out determining the absolute crossing by ordinary Euler data plus that symmetry.

**What the grading remembers.** For the two like-sign external cubes form the signed moments of the *terms*, with internal and parameter cuts already counted:
$$
 P_+=\sum_J(-1)^{|J|}(c-|J|)F_+(J),\qquad
 P_-=\sum_J(-1)^{|J|}|J|F_-(J).
$$
Write $C_-=\sum_J(-1)^{|J|}F_-(J)$. Averaging (1) gives
$$
 cn=P_++P_--c C_- .
$$
In the positive high-twist example the extra $--$ homology contributes exactly $c$ to the first moment. This identifies a possible additional datum to measure. In general the moments cannot simply be read on the final ordinary homology: a contractible adjacent pair contributes zero Euler length but nonzero first moment. In an argument using final graded ranks one must control the differentials or preserve the external grading.

## 5. Which arrows are still needed?

There are two distinct reductions.

* For (1), the absolute tester must realize the scalar products, invertible arrows and oriented complexes used in the intersection calculation. The comparisons at $A$ need only give signed lengths at the indicated generic primes, with the $B$ weight idempotents retained. Equality after summing the $B$ pieces would lose the partial sums. No external differential at $B$ **after** the first change, no comparison with a relative cone, and no identification of a particular facet enters (1). The $B$ arrows **before** changing $A$ are used essentially in the orientation expansion. The formula alone does not compute the Levi calibration.
* To use (3) one may independently supply the single all-ordinary equality $C_+=c_L$ and compare the two partial sums. The original method proves substantially more. [118.14](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L80672-L80727) uses duality, the relative cone, and both auxiliary resolutions to obtain a facet isomorphism. [118.16](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L80820-L80859) takes the selected quotient at $b$, identifies induction and uses Nakayama. [Support at the second unrestricted site](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L96012-L96030) expressly assumes the induced fiber, twist and central reading. [Lines 96230–96312](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L96230-L96312) show how the actual jet and induction comparisons supply the rule. Merely identifying the derived $D_5$ rank supplies none of those maps. If one uses the original proof to establish $C_+$, its all-ordinary boundary inputs must still be retained.

An especially concrete target for a partial arithmetic comparison is to bound the layer dependence of the signed error from the expected extreme positions on $Y_A$. In the polynomial criterion only the first $c$ averaged layers are required. For an intrinsic check, weigh the $B$ idempotents by $c-|J|$ and alternating signs, using (2). One can compare those weighted sums without a chain equivalence. The high-twist example shows that a polynomial bound one degree too large permits a genuine error of one, for every even $c$.

**Field choices.** The equal local degrees and transversality in [123.16(a)](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L90625-L90657) supply the balanced cone. The construction above works over any characteristic-zero coefficient field and for every such $f$, and is preserved by scalar extension. Thus the numerical geometry of the prepared field, even supplemented by exchange of the two directions, cannot by itself force the needed rank identity. This does not rule out an arithmetic symmetry with extra control of the grading, or a special field on which a new comparison theorem is available. A flag at $A$ already kills the transverse quotient in [lines 80275–80284](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L80275-L80284), so transport along the ordinary germ alone cannot measure its generic rank.

**Scope of the conclusion.** The input of §1 plus either the polynomial test or the calibrated cancellation test proves (J) at one nearby full point. The missing arithmetic assertion is control of the signed generic $B$ layers on the two $A$ specializations, together with the actual absolute chart and first-change comparisons if those are not given. No unconditional (J) follows. Even after (J), transport to the full checkpoint and the local switch require their own coherence and comparison hypotheses, as the [synthesis](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L91680-L91715) makes explicit. The parity conclusion alone is not a multiplicity-one descent argument.

## 6. Reproducible controls

This standard-library calculation uses the central layers of (4). It checks the crossing, the error in (3), the moment formula and the high-twist failure of detection for 72 pairs $(c,q)$. The small dimensions illustrate the signs. The proof above is uniform in $f$.

~~~python
from math import comb

for c in (2, 4, 8, 16, 32, 64, 128, 256, 512):
    for q in (0, 1, -1, c, -c, c+1, -c-1, 2*c+1):
        def h(n):
            return comb(n+c-1, c-1) if n >= 0 else 0
        def F(j):
            return h(-j-q)
        def G(j):
            return h(j-c+q)
        def diff(a, n, start=0):
            return sum((-1)**j * comb(n,j) * a(j+start)
                       for j in range(n+1))
        n = diff(F,c-1) - diff(G,c-1)
        assert n == 1
        assert n-diff(F,c) == diff(F,c-1,1)-diff(G,c-1)
        moment = sum((-1)**j * comb(c,j) * ((c-j)*F(j)+j*G(j))
                     for j in range(c+1))
        assert moment == c*(n+diff(G,c))
        if abs(q) > c:
            assert diff(F,c) == diff(G,c) == 0
        if q == 0:
            assert diff(F,c) == diff(G,c) == 1
~~~

For $c=4,q=5$ the negative layers are $(4,10,20,35,56)$. The ordinary alternating sum is $4-40+120-140+56=0$, whereas the lower partial sum is $4-30+60-35=-1$. The crossing detects precisely the missing unit.

