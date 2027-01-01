# Odd special orthogonal reciprocity under two restrictions on the spectrum

**Review draft.** The global packet formula for the definite form is due to Taïbi. The proposed arithmetic translation, local sign conventions and all-level examples below should be checked separately. “Full spectrum” refers to the automorphic spectrum for this form, not to arbitrary geometric parameters or to an ordinary member-by-member local comparison.

## Abstract

For totally real fields there are two useful ways past regular generic parameters. On every inner form one can remove regularity from the generic theorem, including collisions *within* a simple factor. We compute the real packet on each signature and reduce counting to a finite sum of binomial choices and linear equations. In the other direction, take a form compact at infinity and split at every finite place. Then one can keep **the entire automorphic spectrum**, with all Arthur lengths and all finite levels. In this case we give a two-way arithmetic parametrization by polarized geometric blocks, string lengths and actual local members. A level-one family admits a test at **all** levels by a single parity. For compact $\mathrm{SO}_7/\mathbf Q$ it distinguishes the weight 12 and weight 18 elliptic inputs even though both have nonempty local packets everywhere.

These are deductions conditional on the stated classical reading of pinned GL. They use published endoscopic classification and no December manuscript. Neither is a claim to the entire [completion contract](https://github.com/jawest/langlands-atg/blob/f0b7fb8c553318985a892257d29df626a7cd2130/research/reductive-reciprocity/COMPLETION-CRITERIA.md). The baseline is the [regular generic argument](https://github.com/jawest/langlands-atg/blob/f0b7fb8c553318985a892257d29df626a7cd2130/research/reductive-reciprocity/inner-odd-orthogonal.md). The results below are paper deductions. No formal verification or priority claim is intended.

## 1. Normalization and the common arithmetic lemma

Let $F$ be totally real, $n\ge1$, $G=\mathrm{SO}(V)$ in dimension $2n+1$, with dual $\mathrm{Sp}_{2n}(\mathbf C)$. Fix $\ell$ and a coefficient identification. Use geometric Frobenius, $\nu=|\cdot|$ (on determinants for GL) and $t=\epsilon_\ell^{-1}$ for the inverse of the usual cyclotomic character, so $t(\mathrm{Frob}_v)=q_v$ away from $\ell$ and $t^a$ matches $\nu^{-a}$. This convention specifies the twist even when the notation for Tate characters varies. Write $D_v(R)$ for full Frobenius-semisimple WD in complex coefficients, including the nilpotent operator.

**Pinned hypotheses.** In [constantterm/gln at 9924a35](https://github.com/constantterm/gln/tree/9924a353b78b2920c20fdf585ae0e302d6206451), use the following classical assertions.

* [Corresponds, twists and existence](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L24777-L24824) and [IsExact](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L19484-L19517) give both directions for geometric semisimple representations and L-algebraic isobaric data, compatibility with duality and twists, irreducible summands, tempered unitary normalizations **everywhere**, embedding weights and real conjugation traces. Here geometric means continuous, unramified outside finitely many places and de Rham above $\ell$. Uniqueness follows by Chebotarev and Brauer–Nesbitt on one side and isobaric strong multiplicity one on the other (Jacquet–Shalika, *On Euler products and the classification of automorphic forms II*, §4). The summand assertion and semisimplicity give irreducible exactly for a single cuspidal summand.
* Use [finite comparison](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L24663-L24665) and [WD compatibility](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/WeilDeligne/Statement.lean#L93-L101) also for $v\mid\ell$. Mere agreement of Frobenius polynomials at good places would be insufficient.
* Use [Lifts and Squares](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/Lifts/Statement.lean#L33-L54), in particular the last signed pole equivalence. [Signs.squares](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/Transfers/Statement.lean#L43-L49) identifies the one-dimensional constituent. The pole assertion is a separate input.

**Lemma.** For $w\in\mathbf Z$ and $\delta=\pm1$, take an absolutely irreducible geometric $R$ with a perfect pairing of symmetry $\delta$ into $t^w$. Its GL correspondent $A$ gives a self-dual unitary cusp $\pi=A\nu^{w/2}$, of orthogonal type for $+$ and symplectic type for $-$. This is reversible precisely on such cusps with $\pi\nu^{-w/2}$ L-algebraic.

Indeed $A^\vee=A\nu^w$, so the unitary exponent is forced by the central character. The signed square of $A$ is the corresponding square of $\pi$ twisted by $\nu^{-w}$. The pole at the unitary boundary (offset zero, classical $s=1$) is therefore equivalent by Squares to the specified pairing. For rank one use the square of a character directly. The form is unique up to scalar by Schur, and over algebraically closed coefficients this introduces no extra isometry class. We use the global type and its local factorization as in Arthur, [*The Endoscopic Classification of Representations*, AMS Colloquium 61](https://doi.org/10.1090/coll/061), Theorems 1.4.1–1.4.2 and the parameter definitions in §§1.3–1.5, also [Taïbi §2.2](https://arxiv.org/pdf/1510.08395#page=5). In particular the local standard parameter admits a form of the required sign. This last fact would not follow from the dimension alone.

At finite places $\phi_{\pi,v}=D_v(R)\nu^{w/2}$, interpreted on the Weil group times the Deligne $\mathrm{SL}_2$ by the usual WD dictionary. At a real embedding each weight $b$ gives angular exponent $w-2b$ on $z/|z|$ after unitarization, hence infinitesimal coordinate $(w-2b)/2$. Opposite nonzero exponents give $I_m=\mathrm{Ind}_{\mathbf C^\times}^{W_{\mathbf R}}(z/|z|)^m$, $m>0$, of symmetry $(-1)^m$ since $j^2=-1$. At zero one needs both the dimension and the difference of the multiplicities of $1,\mathrm{sgn}$. The latter is $i^{-w}\mathrm{tr}R(c_v)$ by IsExact.sign, since the induced summands have trace zero on $j$. Boundedness removes real radial growth and self-dual algebraic exponents leave no imaginary radial twist.

## 2. Theorem A. All generic algebraic blocks on arbitrary inner forms

Fix $w$. Use unordered distinct irreducible blocks of §1, all alternating with this $w$, of total dimension $2n$. There is **no** distinctness requirement on weights. These data biject with the generic discrete Arthur parameters $\boxplus_i\pi_i[1]$ having the algebraicity in §1. Generic here concerns the Arthur factor. Individual members need not have a Whittaker model. For odd $w$ this is exactly the generic C-algebraic infinitesimal locus, since $\rho_B=(n-\tfrac12,\ldots,\tfrac12)$ and twisting the half-integral coordinates makes each GL factor L-algebraic. Even $w$ describes a separate integral infinitesimal normalization.

On the given $G$, enhance by the actual local choices below, spherical almost everywhere. A tuple occurs exactly when
$$
                  \prod_v\eta_v(d_v e_i)=1\quad\text{for all }i. \tag{1}
$$
Each such tuple gives one cuspidal representation of multiplicity one, and every discrete representation in these classes arises uniquely this way.

### 2.1. The components

Before dividing by the dual center use $A=\bigoplus_i\mathbf F_2e_i$, $z=\sum_i e_i$. For the local sum of parameters, let $m_{i\tau}$ count the copies of the irreducible type $\tau$ in block $i$ and $M_\tau=\sum_i m_{i\tau}$. Then
$$
 A_v=\bigoplus_{\tau\ {\rm symplectic}}\mathbf F_2a_\tau,\qquad
 d_ve_i=\sum_\tau (m_{i\tau}\bmod 2)a_\tau,\qquad z_v=d_vz. \tag{2}
$$
Indeed symplectic types have orthogonal multiplicity groups and $-1$ on $m$ copies has determinant $(-1)^m$. Orthogonal types have symplectic multiplicity groups and nonselfdual pairs give general linear groups, both connected. The same calculation proves uniqueness of the symplectic conjugacy class for this standard representation.

At **every finite place**, the characters of $A_v$ with $\eta_v(z_v)=+1$ for split and $-1$ for nonsplit index the members bijectively. Thus a nonsplit place requires an odd multiplicity of at least one symplectic type. A spherical parameter has only one-dimensional Weil characters with trivial Deligne factor, so only split is possible and its member is spherical. In particular one must include finite nonsplit places even when they are absent from the ramification list of $R$. There is no exclusion of residue characteristic two.

### 2.2. Repeated real weights

Write the signature with odd side first as $(1+2a,2(n-a))$. For odd $w$, put
$$
 h=\sum_m\lfloor M_m/2\rfloor,\qquad
 m_1>\cdots>m_r\ \text{the indices of odd multiplicity},\qquad r=n-2h,
$$
where $M_m$ counts $I_m$. A member exists iff $h\le a\le n-h$. Its character runs exactly over
$$
 \#\{j:\eta_v(a_{I_{m_j}})=(-1)^{r+1-j}\}=a-h. \tag{3}
$$
All **positive even multiplicity** types have independent free signs. In particular the count is $2^{\#\{m:M_m>0\ {\rm even}\}}\binom r{a-h}$, with zero for impossible indices.

**Proof.** A minimal inducing Levi takes a $\mathrm{GL}_2$ for each removed pair and leaves the discrete parameter $\bigoplus_j I_{m_j}$ in rank $r$. The Levi removes $2h$ real hyperbolic planes, giving residual index $a-h$. Its relevance gives exactly the stated inequalities. The residual discrete packet has (3) by [Taïbi §§3.1.1, 3.2.1](https://arxiv.org/pdf/1510.08395#page=11), including the empty rank convention. Restriction to the residual components keeps these signs. Indeed the residual reflection acts on one copy, so maps to the determinant generator even inside a larger orthogonal multiplicity group. In the normalized intertwining relation take the residual element over the identity Weyl operator. [Ishimoto, Lemma 4.10(2), Theorem 4.13, (4.7) and §4.6](https://arxiv.org/pdf/2301.12143v2#page=31) give its residual scalar on induction and its component value on a constituent (see also Lemmas 6.20–6.21 for the generic argument). Equivalently this is compatibility of the tempered parametrization with Levi induction. The normalizations are pure inner with the unique split Whittaker datum of odd SO. Inverting characters has no effect here.

For sufficiency use the **enlarged** real tempered packet over all pure forms, [Kaletha, *Rigid inner forms*, §5.6, (5.7), (5.14), Propositions 5.9–5.10](https://arxiv.org/pdf/1304.3292#page=51) ([published version](https://annals.math.princeton.edu/2016/184-2/p06)). Take the auxiliary central subgroup trivial since odd SO is adjoint. Every full component character occurs once across these forms. Its restriction already determines the form uniquely by (3). This proves freedom for all remaining signs without presuming surjectivity on a fixed real form. As a check, the central value is $(-1)^{r(r-1)/2+a-h}=(-1)^{n(n-1)/2+a}$. That value alone cannot distinguish all signatures.

For even $w$, all types are orthogonal, including both zero-weight characters. Each multiplicity must be even. Pair them into GL factors removing $n$ planes, so only the split real group can occur. The component group is trivial and the enlarged packet gives exactly one member there. This also explains why regularity would exclude the even case.

### 2.3. Global proof and counting

Use [Ishimoto, IMRN 2024, 10939–11012](https://doi.org/10.1093/imrn/rnae113), [Theorems 3.11(3)–(5), 3.12, 3.13 **as qualified by 3.14**](https://arxiv.org/pdf/2301.12143v2#page=21). All local parameters here are bounded by the pinned input. The global generic sign is trivial. The product of the central values is one by reciprocity for the given quadratic form, so (1) descends to the global central quotient. These theorems give (1), multiplicity one and exhaustion of the stated classes. The generic GL sum is recovered at almost all places by strong multiplicity one. A nontrivial Arthur string cannot imitate a tempered standard class there. Indeed a unitary cuspidal GL block at a good place has Satake determinant of modulus one, hence a root of modulus at least one. A string of length greater than one includes an outward shift of that root. No cancellation is possible in a multiset.

For cuspidality use [Wallach, *On the constant term of a square integrable automorphic form*, Theorem 4.3](https://mathweb.ucsd.edu/~nwallach/tempered-cuspidal.pdf#page=8). Temperedness at infinity suffices, including reducible tempered induction taken constituent by constituent. Apply to the restriction of scalars over $\mathbf Q$ on each finite-level arithmetic quotient, passing to connected components if needed. Tempered matrix coefficients satisfy the tempered bound on the rational split directions. Strong approximation for unipotent radicals identifies adelic constant terms with the corresponding lattice integrals after taking the appropriate finite translates. Thus all these discrete vectors are cuspidal.

Here is a useful exact count. At the finite places impose the central equations first. If consistent, write the solutions additively as $x_0+U$ in sign bits and put $D=\sum_{v<\infty}d_v^*$ on the direct sum of the finite character spaces. Only finitely many factors matter. For each real tuple from (3) or the even rule let $b$ be its sum of pullbacks. The answer is
$$
 2^{\dim U-\mathrm{rank}(D|_U)}
 \#\{\text{real tuples}:\ b+Dx_0\in D(U)\}.
$$
This follows by solving (1) for the remaining variables. It distinguishes failure of local relevance, an empty global intersection, and multiplicity of a particular representation.

**Collision test.** Over $\mathbf Q$ take the unitary weight-12 level-one cusp and its quadratic twist by $\chi_8$, both with $w=1$. They are distinct by ramification at 2, self-dual symplectic by trivial determinant. At 2 the twist of an unramified pair still consists of characters, so every finite $A_v$ vanishes. At infinity $M_{11}=2$, $h=1,r=0$. Only split $\mathrm{SO}(3,2)$ is possible, with two real signs. Both global generators map to the same component and (1) selects just $+$. Assigning signs to two ordered copies would compute the wrong component group.

## 3. Theorem B. The full spectrum of the definite form

Suppose $G$ is compact at every real place and split at every finite place. Such a form exists precisely when
$$
                       [F:\mathbf Q]\,n(n+1)/2\equiv0\pmod 2.
$$
Indeed scale to discriminant of the split form, which leaves odd SO unchanged. The relative Hasse invariant of the compact signature is $(-1)^{n(n+1)/2}$ (compare the negative dimensions $0$ or $2n+1$ with $n$ for the same determinant). At finite places the ratio is one. Apply the prescribed-local-forms theorem for quadratic forms, e.g. O'Meara, *Introduction to Quadratic Forms*, §72, 72:1. In particular even degree allows every rank. For example the positive sum of $2n+1$ squares over $\mathbf Q(\sqrt3)$ works: it is compact at both real places, split over odd finite residue characteristic by unimodularity and the odd-dimensional finite-field classification, and there is just one dyadic place, where the product formula forces the split invariant.

Use unordered **distinct pairs** $(R_i,d_i)$, $d_i\ge1$, $\sum_i d_i\dim R_i=2n$. In §1 take
$$
               w_i=2-d_i,\qquad \delta_i=(-1)^{d_i}.
$$
Retain exactly the following infinity condition. At each real place take the infinitesimal coordinates of each $\pi_i$ from §1 and add to each the entire string
$$
              (d_i-1)/2-j,\qquad 0\le j<d_i.
$$
The union must be distinct and equal to $\{\pm x_1,\ldots,\pm x_n\}$, $x_1>\cdots>x_n>0$ half-odd-integral. There is no regularity hypothesis imposed independently on the input blocks.

Use the local Arthur parameter
$$
        \psi_v=\bigoplus_i\phi_{\pi_i,v}\boxtimes S_{d_i},
       \qquad S_d=\mathrm{Sym}^{d-1}\mathbf C^2
       \quad\text{on }\mathrm{SL}_{2,A}.
$$
At finite places take actual members of the split Arthur packets, spherical almost everywhere. At infinity take the unique compact representation of highest weight $x-\rho_B$. With $e_i$ as before, let $W_i(v)$ be the positions of the positive coordinates contributed by block $i$. The exact test is
$$
 \boxed{\quad
 \prod_{v<\infty}\eta_v(d_ve_i)
 \ \prod_{v\mid\infty}\prod_{j\in W_i(v)}(-1)^{n+1-j}
 =\prod_{k\ne i}\epsilon(1/2,\pi_i\times\pi_k)^{\min(d_i,d_k)}
 \quad\text{for every }i.\quad} \tag{4}
$$
All products use the standard global Rankin–Selberg root number in the unitary normalization. Each enhanced datum passing (4) corresponds to exactly one automorphic representation, occurring once. Conversely every automorphic representation in $L^2(G(F)\backslash G(\mathbf A_F))$ gives exactly one such datum. The entire spectrum is discrete and cuspidal by anisotropy. This says nothing about dimensions of invariant vectors under a specified level.

### 3.1. Why the reverse direction costs no algebraicity assumption

Use [Taïbi, JEMS, *Arthur's multiplicity formula for certain inner forms of special orthogonal and symplectic groups*](https://ems.press/journals/jems/articles/15922), [Theorem 4.0.1, (9) and Remark 4.0.2(2)](https://arxiv.org/pdf/1510.08395#page=27), with the distinguished set all real places. Every compact representation has regular integral infinitesimal character in the C-normalization. Thus the theorem covers every summand. It supplies distinct self-dual cuspidal pairs $\pi_i[d_i]$ of the proper type, with the expanded infinity condition. Since $S_d$ has sign $(-1)^{d-1}$, the required sign on the GL factor is $(-1)^d$. Subtraction of a string shift puts every coordinate of $\pi_i$ in $d_i/2+\mathbf Z$. The conjugate embedding gives the same integrality after twisting, so $A_i=\pi_i\nu^{-(2-d_i)/2}$ is L-algebraic. Section 1 now gives the unique geometric blocks, and in particular their bounded local unitary parameters. Conversely those blocks give a discrete global parameter of the correct parity by the same argument in reverse. The near-equivalence decomposition and the discrete formula give exhaustion and uniqueness of the global class. Odd SO has no even-orthogonal outer identification.

For a direct recovery check, at good places evaluate the Arthur factor on $\mathrm{diag}(\nu^{1/2},\nu^{-1/2})$, then twist standard by $\nu^{-1/2}$. The result, in fact for the evaluated parameter at every finite place, is
$$
 \bigoplus_{i,j} D_v(R_i)\nu^{-j}
          = D_v\!\left(\bigoplus_{i,j}R_i\otimes t^j\right).
 \tag{5}
$$
Indeed $(2-d_i)/2+(d_i-1)/2-1/2=0$. Good-place polynomials recover this semisimple sum. The unitary-normalization weights of its summands run from $2-d_i$ to $d_i$ in steps of two. Their weights are intrinsic by the determinant absolute value at good primes. The largest remaining weight gives the longest length, and untwisting each top constituent by $t^{-(d_i-1)}$ recovers its bottom. Subtract its string with multiplicities and repeat. This even handles coincident constituents across lengths. Regularity at infinity in the definite theorem already prevents many such overlaps.

### 3.2. The actual local labels in (4)

At a real place use the discrete label of the compact signature $a=n$. In the Adams–Johnson parametrization its character restricts along the inclusion of the Arthur centralizer into the discrete centralizer for the corresponding ordered weights. See [Taïbi §§3.2.1–3.2.2 and Remark 3.2.4](https://arxiv.org/pdf/1510.08395#page=17). In compact signature there is just one choice of the inducing class, and every position has the reference sign. A block acts by minus on its whole string subspace, so its image changes all the positions in $W_i(v)$. This gives the second factor on the left of (4), including strings arising from characters. The central product over places is one by the existence condition.

At finite places apply (2) to irreducible types of the **product** of the local Langlands group with the Arthur factor. Use the character attached to the representation in Arthur's Whittaker normalization, trivial on $z_v$. A precise distributional way of determining this label is useful when no elementary sign recipe is available. For $s$ in the central quotient let $D_s$ be the stable endoscopic character transferred to $G_v$ in Arthur's identity, with $s_\psi$ the image of the central minus of the Arthur factor. Then the distribution
$$
           |A_v/\langle z_v\rangle|^{-1}
              \sum_s \eta(s_\psi s)D_s
$$
is the sum of characters of the actual members with label $\eta$. This is Fourier inversion of [Arthur](https://doi.org/10.1090/coll/061), Theorem 2.2.1(b), using independent irreducible characters. It allows zero or several members for a label. Equivalently use Mœglin's construction with the Whittaker correction in [Xu, *On Mœglin's parametrization of Arthur packets for p-adic quasisplit symplectic and orthogonal groups*, Corollary 8.10 through Theorem 8.12](https://arxiv.org/pdf/1507.08024#page=45). Theorem 8.12 gives multiplicity freeness of the entire packet. It applies to split odd SO over characteristic-zero p-adic fields, including dyadic ones. Arthur §7.3, Lemma 7.3.4 and Proposition 7.4.1 give the good-place spherical choice with trivial character and the associated Langlands packet inclusion. No assertion of a bijection with the character group is used for a nontrivial Arthur factor.

Finally the right side of (4) is Arthur's character (§1.5, (1.5.6), Theorems 1.5.1–1.5.2, with the product formula in Taïbi §2.5 and §4). The central relation also follows by pairing the two orders of each pair of indices. Local multiplicity freeness and compact uniqueness make the multiset formula an individual multiplicity-one assertion here.

### 3.3. What is compared locally

Theorem A gives ordinary local packet parameters with full WD. Theorem B gives full WD on each GL block **and** its independent Arthur factor, with the actual member and label. Formula (5) describes the evaluated Arthur parameter. It need not give the ordinary LLC parameter of the chosen member. For example the trivial compact representation belongs to the principal string $\mathbf1[2n]$. Its ordinary real parameter is discrete and bounded, whereas evaluation gives the powers from $n-\tfrac12$ down to $-n+\tfrac12$. No identification of the two $\mathrm{SL}_2$'s, or extraction of arbitrary geometric extension classes from semisimple data, is justified. At finite places retain the whole packet even when the associated L-packet is smaller. The label prescription is exact in character theory and does not promise an efficient algorithm on arbitrary input matrices.

## 4. An all-level obstruction from several elliptic inputs

Let $1\le b<n$. On the form of Theorem B use
$$
 \psi=\pi_1[1]\boxplus\cdots\boxplus\pi_b[1]\boxplus\mathbf1[2(n-b)]
$$
where the $\pi_i$ are everywhere finite-unramified unitary cuspidal GL2 representations of trivial central character, with real discrete weights $k_{iv}$ even, pairwise distinct at each place, and greater than $2(n-b)$. Let $p_{iv}$ be the rank of $k_{iv}$ in decreasing order at $v$, starting at one. Then **some member occurs iff the spherical-at-all-finite-places member occurs iff**
$$
        \sum_{v\mid\infty} k_{iv}/2
          \equiv\sum_{v\mid\infty}(n+1-p_{iv})\pmod 2
                \qquad(1\le i\le b). \tag{6}
$$
If one equation fails, changing the finite members at any collection of places cannot help.

Indeed the GL2 blocks have alternating determinant form. Their coordinates $(k_{iv}-1)/2$ lie above the string. At finite places every GL2 parameter is a sum of characters, and the sole symplectic irreducible type is $1\boxtimes S_{2(n-b)}$, once. Consequently $A_v=\langle z_v\rangle$, so **every** member has trivial label. This argument does not require a spherical packet to be a singleton. At infinity $\epsilon(I_m)=i^{m+1}$ and for unequal positive odd $m,l$,
$I_m\otimes I_l=I_{m+l}\oplus I_{|m-l|}$, giving sign $+1$. See [Chenevier–Renard, p. 45, formulas preceding (3.11)](https://arxiv.org/pdf/1207.0724#page=45). The standard additive characters over $F$ may have finite different, but determinant one makes the local change-of-character factors trivial. The only sign remaining for $\pi_i$ is its interaction with the long string, with exponent one. This gives (6) and the last equation follows by the central relation. Local relevance holds unconditionally in this family.

For parallel weights with order independent of $v$, even field degree makes every equation automatic. Over odd degree a reversal of order at one embedding can matter just as much as the weight modulo four. The statement assumes the Hilbert cusps as input and does not assert their existence at every prescribed weight.

**Concrete checks over $\mathbf Q$.** Take $n=3$. Write $\Delta_{k-1}$ for the unitary cusp of weight $k$ obtained from the classical level-one eigenform. At weights 12, 16, 18 the forms are $\Delta,E_4\Delta,E_6\Delta$ by the level-one ring and dimension formula (Serre, *A Course in Arithmetic*, Ch. VII, §§3, 5). For $b=1$ the compact signs are $(-,+,-)$. Both blocks give $-$, and the root number is $(-1)^{k/2}$. Thus $\Delta_{11}\boxplus[4]$ is absent at **all** levels while $\Delta_{17}\boxplus[4]$ occurs with compact highest weight $(6,0,0)$. The arithmetic pairs in the latter case are the GL counterpart of $\Delta_{17}\nu^{-1/2}$ of length one and $t^{-1}$ of length four. For $b=2$, weights $(18,12)$ and $(18,16)$ pass while $(16,12)$ fails. Compare independently [Chenevier–Renard, Table 12](https://arxiv.org/pdf/1207.0724#page=110), rows $(17,3,1),(17,11,1),(17,15,1)$ and the missing $(11,3,1),(15,11,1)$. The table only tests level one. The central quotient computation proves the stronger absence.

### Reproducible elementary checks

This Python 3 fragment enumerates the real signs for all ordered multiplicity patterns through rank eight and tests (6). It checks combinatorics, not the endoscopic theorems.

~~~python
from itertools import product
from math import comb

def patterns(n):
    if n == 0:
        yield ()
    for j in range(1, n + 1):
        for tail in patterns(n - j):
            yield (j,) + tail

total = 0
for n in range(1, 9):
    for M in patterns(n):
        h = sum(m // 2 for m in M)
        odd = [j for j, m in enumerate(M) if m % 2]
        r = len(odd)
        counts = [0] * (n + 1)
        for x in product(range(2), repeat=len(M)):
            a = h + sum(x[j] == (r - i) % 2 for i, j in enumerate(odd))
            assert (sum(m*s for m,s in zip(M,x)) - n*(n-1)//2 - a) % 2 == 0
            counts[a] += 1
            total += 1
        assert counts == [(2**(len(M)-r) * comb(r,a-h)
                           if h <= a <= n-h else 0) for a in range(n+1)]
assert total == 3**8 - 1

def passes(n, rows):
    b = len(rows[0])
    assert 0 < b < n
    bits = [0] * b
    for row in rows:
        assert len(row) == len(set(row)) == b
        for i,k in enumerate(row):
            assert k % 2 == 0 and k > 2*(n-b)
            p = 1 + sum(l > k for l in row)
            bits[i] ^= (k//2 - (n+1-p)) % 2
    return not any(bits)

rows = [(12,), (18,), (18,12), (18,16), (16,12)]
assert [passes(3,[r]) for r in rows] == [False,True,True,True,False]
assert all(passes(3,[r,r]) for r in rows)
assert not passes(3,[(18,12),(14,20)])  # order changes, parity per block fixed
print(total, "real sign assignments checked")
~~~

## 5. Scope and a four-week verification plan

The same arithmetic argument as §3 works with Taïbi's more general nonempty set $S$ of real places, split outside $S$, regular C-algebraic at $S$, C-algebraic at the remaining real places. At $S$ use the actual Adams–Johnson packet and restriction of the discrete signs from a representative of the inducing class as in Taïbi §3.2.2. At split places outside $S$ use Arthur's actual local packet multiset. The proof of integrality only used the fractional parts of the coordinates. Replace the compact product in (4) by the product of the resulting real labels and sum the prescribed multiset contributions for each tuple. This is a discrete statement. A compact factor suffices for anisotropy, but in general a nongeneric discrete class need not be cuspidal. For the everywhere split group Arthur's own formula needs no regular place. These variants do not give the compact singleton rule at noncompact places.

The first unsupported step in combining A and B on *arbitrary* forms would be to invoke Ishimoto 3.13 for a nontrivial Arthur factor on a finite nonsplit form. Theorem 3.14(2) proves the decomposition 3.12 generally but limits that multiplicity theorem to generic parameters. Similarly Taïbi's regular-place hypothesis cannot simply be removed at a nonsplit real place. These are limits of this chain of references, not counterexamples to the expected classification. A separate issue even on split groups is that ordinary member-by-member WD cannot be read off by (5). No claim here uses the December series to fill any gap.

| Week | Deliverable and test for acceptance |
|---|---|
| 1 | Audit the classical interpretation of each GL declaration against the local conventions. Check the two twists using a determinant-one modular form and $\mathbf1[2n]$, the real trace at zero, pole offset, and the coefficient-place nilpotent. If only weak comparison is available, withdraw the affected local assertions. |
| 2 | Independently check the enlarged real packet restriction in §2 against the pure-twist normalization and induction, especially $M=(2),(3),(2,1,2)$. Check one ramified dyadic Deligne type and its central map. If the real normalization is unresolved, retain actual Ishimoto labels and withhold the closed signature count. |
| 3 | Verify the compact Adams–Johnson restriction, the Whittaker correction for a ramified p-adic example and the scope of multiplicity freeness. Recompute (6) independently of the table. If only the packet multiset is established in any extension, state the sum over actual entries there. |
| 4 | Referee the reverse direction and decompose the good-place strings independently. Publish the definite theorem and the generic theorem with separate hypotheses, examples of local and global failure, and a checklist of unproved extensions. |

A useful dyadic test for week 2 is the bounded parameter $\mathbf1\boxtimes S_2$ on the **Deligne** factor in rank one over $\mathbf Q_2$. Its component is generated by the center, with one label on each form, whereas setting the nilpotent to zero and keeping only the evaluated Weil characters destroys the symplectic irreducible type and even loses boundedness. This is a local test, with no globalization presumed. The month estimate is for checking and writing the deductions above. It does not budget a proof of the pinned GL assertions or a new inner-form trace formula.
