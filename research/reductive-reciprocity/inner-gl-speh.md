# Conditional reciprocity for inner forms of GL with discrete split transfer

*Number fields. Normalized induction, geometric Frobenius and the full Speh range.*

For essentially discrete representations with $L$-algebraic split transfer, the Galois objects are single strings of consecutive Tate twists. Their admissibility on a given inner form is a local divisibility condition. The test for equality of intrinsic Weil–Deligne parameters is stricter. We compute the change of monodromy when only the first test passes. [A subsequent exact scalar-tensor criterion](./INNER-SPEH-SCALAR-CRITERION.md) characterizes when a genuine nonsemisimple geometric tensor correction realizes the changed intrinsic monodromy, with a simultaneous global construction; it does not change the semisimple theorem below. [The non-scalar realization theorem](INNER-SPEH-NONSCALAR-REALIZATION.md) further gives mixed quaternion examples and unconditional cubic Speh families from semistable elliptic curves at coefficients 5 and 7, without requiring gln for those concrete families.

## 1. Statement

Let $D$ be a central division algebra of degree $d$ over a number field $F$. Put $H=\mathrm{GL}_m(D)$ and $n=md$. Write

$$
 D\otimes_F F_v=M_{d/d_v}(D_v),\qquad
 H(F_v)=\mathrm{GL}_{n/d_v}(D_v),
$$

with $D_v$ division of degree $d_v$. Call $v$ nonsplit when $d_v>1$. Use $\nu$ for the absolute value of the determinant on split groups, of the reduced norm on inner groups, and for the corresponding local Weil norm. A real nonsplit place has $D_v=\mathbf H$ and $d_v=2$.

An essentially discrete representation means a real norm twist of an irreducible representation occurring in the automorphic discrete spectrum with unitary central character. We use the analogous terminology for essentially cuspidal representations.

Fix a prime $\ell$ and a coefficient isomorphism $\iota:\overline{\mathbf Q}_\ell\simeq\mathbf C$. Let $\epsilon_\ell$ denote the cyclotomic character. Its value on geometric Frobenius at a good place is $q_v^{-1}$, so $\epsilon_\ell$ matches $\nu$. Set

$$
 X_k=\{-(k-1)/2,\;-(k-1)/2+1,\ldots,(k-1)/2\},
 \qquad X_0=\varnothing .
$$

**Arithmetic hypothesis.** Use two-way split GL reciprocity in the required ranks between absolutely irreducible geometric representations $R_0$ of $\Gamma_F$ and $L$-algebraic cuspidal representations $A$, with equality of normalized good Frobenius and Satake multisets and uniqueness. We allow cuspidal norm twists with nonunitary central character. In the project's [pinned GL specification](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L22460-L22477) this is the single-summand case, read classically. The local comparison clauses used in §4 are extra input relative to this good-place statement. These are conditional deductions.

Write $A=\rho\nu^a$ with $\rho$ unitary cuspidal and $a\in\mathbf R$. For $k\geq1$ and $k\dim R_0=n$, put

$$
 t=a+(k-1)/2,\qquad
 \Pi=\mathrm{MW}(\rho,k)\nu^t,\qquad
 R=\bigoplus_{j=0}^{k-1}R_0\otimes\epsilon_\ell^j.                 \tag{1}
$$

Here $\mathrm{MW}$ is the Mœglin–Waldspurger discrete representation, locally the Speh **quotient** of the normalized induction of the $\rho_v\nu^x$ in decreasing order of $x\in X_k$. For $k=1$ it is $\rho$. Its arithmetic twist $\Pi$ has the split cuspidal data $A,A\nu,\ldots,A\nu^{k-1}$.

**Local test.** Use the local parameters of $A_v$. At a nonsplit finite place write each irreducible summand for $W_{F_v}\times\mathrm{SL}_2(\mathbf C)$ as

$$
 \tau\boxtimes S_b,\qquad
 S_b=\operatorname{Sym}^{b-1}\mathbf C^2,\qquad
 p=\dim\tau,\qquad s=d_v/\gcd(d_v,p).
$$

The $\mathrm{SL}_2$ here is Deligne's. Count each summand separately. Assign it the integer

$$
 c_v(\tau,b)=
 \begin{cases}
  1 & s\mid b,\\
  s & s\nmid b.
 \end{cases}                                                       \tag{2}
$$

At a nonsplit real place assign 1 to a two-dimensional irreducible Weil summand and 2 to a character. Let $K_v$ be the least common multiple of the assigned integers, with $K_v=1$ at split places. Put

$$
 K=\operatorname{lcm}_v K_v,\qquad
 K_{\rm fin}=\operatorname{lcm}_{v\text{ finite}} K_v.
$$

Both divide $d$. All the tests are unchanged by a common norm twist.

**Theorem.** Under the arithmetic hypothesis, the following sets are in bijection up to isomorphism.

1. Essentially discrete automorphic representations $\pi'$ of $H(\mathbf A_F)$ with $L$-algebraic essentially discrete split transfer.
2. Pairs $(R_0,k)$ as in (1) satisfying $K\mid k$, or equivalently their semisimple geometric representations $R$ in (1).

The split transfer of $\pi'$ is $\Pi$. The Galois representation $R$ matches the good split Satake multisets, and those multisets determine both objects. Multiplicity in the unitary normalization is one. The split partner is cuspidal exactly for $k=1$. The inner member is cuspidal exactly for $k=K$. Its length in the inner residual classification is $k/K$.

At a finite place the split and intrinsic inner parameters of these automorphic representations have identical underlying Frobenius-semisimple Weil representations after forgetting the monodromy operator in **WD coordinates**. Their full WD parameters agree exactly when $K_v=1$.

This assertion about two complex local parameters is unconditional. Under the additional split local–global comparison for $R_0$ at every finite place, the full WD parameter of $R$ agrees with the intrinsic inner parameter at every finite place exactly when $K_{\rm fin}=1$. For general admissible data §3 computes the intrinsic parameter, including its changed monodromy. The increase in (7a) detects failure on the total Jordan partition even when the original Weil types repeat.

At a real nonsplit place the full real parameters agree exactly when the original parameter has no one-dimensional Weil summands. Their infinitesimal characters agree throughout the compatible locus.

## 2. Global transfer and the two-way proof

### Unitary classification

[Badulescu–Renard (BR), Theorem 18.1 and Proposition 18.2](https://arxiv.org/pdf/0905.4143#page=44) identify the inner discrete spectrum with the split discrete representations having nonzero extended local transfer at all nonsplit places. At split places the representations coincide. At nonsplit places the inner member is the irreducible representative of the extended transfer after removing its overall sign.

The theorem includes the nonsplit real places, multiplicity one and strong multiplicity one. The [Mœglin–Waldspurger classification as recalled by BR](https://arxiv.org/pdf/0905.4143#page=44) supplies a unique $(\rho,k)$ for each split discrete representation.

Here is the computation of BR's least compatible length $k_\rho$. Each $\rho_v$ is generic unitary. By [BR, §§13 and 15, especially Propositions 15.1–15.4](https://arxiv.org/pdf/0905.4143#page=39), it is a fully induced product of square-integrable unitary blocks $\delta$ and complementary pairs $\delta\nu^\alpha,\delta\nu^{-\alpha}$ with $0<\alpha<1/2$. Square-integrability is modulo center.

Its Speh quotient is the irreducible product obtained by replacing each block by $u(\delta,k)$ with its original twist. Compatibility is required factor by factor. At a finite place $\delta$ has degree $pb$ and cuspidal segment length $b$. [BR Proposition 15.3](https://doi.org/10.1112/S0010437X10004707) gives precisely

$$
 d_v\mid pb\quad\text{or}\quad d_v\mid kp,
 \qquad\text{equivalently}\qquad
 s\mid b\quad\text{or}\quad s\mid k.                               \tag{3}
$$

For real quaternionic transfer [BR Theorem 13.8](https://arxiv.org/pdf/0905.4143#page=35) gives every length for a degree-two block and exactly even lengths for a character. Thus $k_\rho=K$.

Local divisibility also implies $d_v\mid K\dim R_0$ at each place by summing block dimensions. Since $d=\operatorname{lcm}_v d_v$, the inner cuspidal rank $K\dim R_0/d$ is integral.

In fact if $\rho'$ is the inner antecedent of $\mathrm{MW}(\rho,K)$, BR Proposition 18.2(b,c) makes it cuspidal and identifies the inner antecedent of $\mathrm{MW}(\rho,k)$ as the unique quotient formed from $\rho'\nu^{Kx}$ for $x\in X_{k/K}$ in descending order. The inner step is $K$. This also proves the two cuspidality assertions. No Ramanujan hypothesis enters this argument.

### Nonunitary twists

An essentially discrete representation has a unique real norm exponent making its untwist unitary. Indeed the modulus of its central character on idèles is a real norm power and $\nu(zI)=|z|^n$ on both groups. Imaginary norm powers can be absorbed into the unitary representation.

At corresponding regular semisimple elements $g,g'$ the characteristic polynomials agree, so $\det g=\operatorname{Nrd}g'$. Multiplying the square-integrable character identity by this common absolute value to any power $t$ gives the twisted identity.

By [BR, Theorem 4.1 and the construction following it](https://arxiv.org/pdf/0905.4143#page=11), extended transfer is defined on the standard-module basis by this correspondence and zero on nontransferring Levi data. Twisting commutes with normalized induction and is exact. Consequently, in the Grothendieck group,

$$
 \mathrm{LJ}_v(\sigma\nu^t)=\mathrm{LJ}_v(\sigma)\nu^t .             \tag{4}
$$

This proves preservation of vanishing, sign and irreducibility up to sign on essentially unitary inputs. It applies to nonunitary complementary factors and to the full residual quotient. At a real quaternionic place only positive reduced norms occur, which suffices for (4).

Globally one untwists, applies BR to the discrete spectrum, and twists back. Cuspidality is unchanged because the twist is trivial on every unipotent radical. Multiplicity is stated in the untwisted spectrum.

### Arithmetic normalization

Given $\pi'$, this procedure yields a unique $\Pi=\mathrm{MW}(\rho,k)\nu^t$. Its local Langlands data are the union of those of $\rho_v\nu^{t+x}$ for $x\in X_k$.

Indeed the product description above and the Langlands classification give this union. For an irreducible product of Langlands quotients, the quotient with the union of the standard data is a subquotient by [BR, §7, property U(4)](https://arxiv.org/pdf/0905.4143#page=15), hence the product itself. This applies also to the inner products in §3.

At infinity the exponents of the split parameter are those of $A=\rho\nu^{t-(k-1)/2}$ translated by $0,1,\ldots,k-1$. Integrality at all embeddings is therefore equivalent to $L$-algebraicity of $A$. The same equivalence holds if one specifies $L$-algebraicity of the formal split cuspidal data.

In particular even $k$ can require a half-integral shift of $\rho$. Only $A$ is submitted to arithmetic reciprocity. No half Tate twist is taken.

Applying the hypothesis to $A$ gives $R_0$ and then (1). In the other direction start from $R_0$, form $A,\rho,t$ as in (1), and use (3), the real test and BR to get the unique inner preimage.

At good split places the eigenvalues are the union of those for $A_v$ scaled by $q_v^{-j}$ for $0\leq j<k$. This is exactly (1). No general tensor-transfer assumption is needed.

Finally $\epsilon_\ell$ has infinite image. The determinant shows $R_0\simeq R_0\epsilon_\ell^j$ only for $j=0$. The irreducible factors of $R$ are therefore distinct and form a single oriented chain under twisting by $\epsilon_\ell$. The unique factor with no predecessor in the chain recovers $R_0$, and the chain length recovers $k$.

Chebotarev and Brauer–Nesbitt recover $R$ from its good data. Splitting fails at only finitely many places, so BR strong multiplicity one applied after normalization gives the corresponding automorphic uniqueness. Equivalently the chain, split GL uniqueness and BR injectivity already give it.

## 3. Intrinsic local parameters

Use the inner LLC normalized by classical Jacquet–Langlands on essentially square-integrable representations and by direct sum on Langlands quotients. Its image consists of the parameters whose individual irreducible blocks have dimensions divisible by $d_v$.

See [Aubert–Baum–Plymen–Solleveld, §2, (9)–(14) and the archimedean discussion on p. 9](https://www.math.ru.nl/~solleveld/innerFormsSLn.pdf#page=7), and [Cohen, §4.2 and Theorem 4.6](https://doi.org/10.4153/CJM-2017-017-5) for finite places. Relevance tests the full Deligne blocks with their multiplicities kept separate.

### 3.1. Finite places

We give a formula that applies even when the split parameter is irrelevant to the inner form. Let $\tau\boxtimes S_b$ be a summand of the parameter of $A_v$. Absorb the shift in (1) by writing $\lambda=\tau\nu^{(k-1)/2}$ and put

$$
 B(c,z)=(\lambda\nu^z)\boxtimes S_c,\qquad B(0,z)=0 .
$$

The contribution to the split parameter is

$$
 P=\bigoplus_{x\in X_k}B(b,x).                                    \tag{5}
$$

Each $\lambda$ includes any original complementary exponent and the overall real twist. The inner contribution $P'$ is as follows.

* If $s\mid b$, then $P'=P$ for all $k$.
* If $s\nmid b$, admissibility forces $k=sh$. Write $b=sq+r$, $0<r<s$. Then

$$
 P'=\bigoplus_{y\in X_h}\left(
   \bigoplus_{z\in X_r}B(s(q+1),sy+z)
   \ \oplus\
   \bigoplus_{z\in X_{s-r}}B(sq,sy+z)
 \right).                                                         \tag{6}
$$

Omit the second inner sum if $q=0$. Sum over the original summands to get the full intrinsic parameter. In both cases each surviving block has degree divisible by $d_v$.

**Derivation.** Use the numbering of [Badulescu, arXiv:0704.2920, Proposition 3.6 and (3.9)](https://arxiv.org/pdf/0704.2920#page=18). For the unitary square-integrable block write $\delta=\operatorname{St}_b(\sigma)$ with $\sigma$ supercuspidal of rank $p$. Let $C$ denote square-integrable transfer from split to inner groups. Apply all scalar twists afterwards by (4).

In the first case the unsigned transfer is $\bar u(C\delta,k)$, the Langlands quotient with exponents $X_k$ in powers of the ordinary reduced norm. Its parameter is (5). Equivalently, BR Proposition 15.2 gives the transferred Langlands quotient with coefficient a sign and only strictly lower possible terms. The irreducibility up to sign of the transfer of a unitary representation forces those terms to vanish.

For the second case set $\xi=C(\operatorname{St}_s(\sigma))$. For every $t_0\geq1$ we have

$$
 C(\operatorname{St}_{s t_0}(\sigma))
       =\operatorname{St}'_{t_0}(\xi),\qquad
 \text{step of the inner segment}=s .
$$

All generalized Steinberg segments are centered. Indeed [Badulescu, §2.4 and Proposition 3.6(a)](https://arxiv.org/pdf/0704.2920#page=8) give reducibility exponent $s$ for $\xi$. If its inner cuspidal segment has length $e$, its supercuspidal base transfers back to a split segment of length $s$ by the definition of this exponent.

By [Cohen, Definition 3.2 and Theorem 4.6(iii)](https://doi.org/10.4153/CJM-2017-017-5), the underlying WD Weil action on an irreducible subquotient of normalized induction is the sum of those on the inducing factors. Thus $\xi$ has $es$ irreducible Weil constituents counted with multiplicity. By its definition via classical transfer it has exactly $s$, so $e=1$.

For the length-$t_0$ inner segment on $\xi$, the same compatibility gives the twists of $\operatorname{rec}(\sigma)$ by all pairwise sums from $sX_{t_0}$ and $X_s$, which exhaust $X_{s t_0}$ once. Its classical split transfer is essentially square integrable. Hence its parameter has one Deligne block, determined here by the number of irreducible Weil constituents and the central twist in this string. This proves the identity.

Now let $T'=C(\operatorname{St}_k(\sigma))=\operatorname{St}'_h(\xi)$. Proposition 3.6(b) gives the unsigned transfer as the unsigned Aubert dual of $\bar u(T',b)$.

By [Badulescu, (2.2) and Proposition 2.10(a)](https://arxiv.org/pdf/0704.2920#page=12), first group the exponents $X_b$ into chains of step $s$. The $r$ chains of length $q+1$ have centers $X_r$, and the $s-r$ chains of length $q$ have centers $X_{s-r}$. Omit empty chains. The dual interchanges the two rectangle lengths on each factor, preserving its center.

With $\delta_+=\operatorname{St}_{s(q+1)}(\sigma)$ and, for $q>0$, $\delta_-=\operatorname{St}_{sq}(\sigma)$, this gives the irreducible product of

$$
 \nu^z u'(C\delta_+,h)\quad(z\in X_r),\qquad
 \nu^z u'(C\delta_-,h)\quad(z\in X_{s-r},\ q>0).
$$

Each $u'$ uses exponents $sX_h$. Taking the union of the standard data proves (6).

**Source correction.** In [Badulescu, (3.9)](https://arxiv.org/pdf/0704.2920#page=20) the step in the second product is the integer $s$ defined before the display, i.e. the step for $T'$. The split block of length $b$ has no square-integrable transfer when $s\nmid b$.

The symmetric display (3.10) on that page and in the [author's revised text, p. 19](https://imag.umontpellier.fr/~ioan-badulescu/Files/jl12.pdf#page=19) appears to reverse the two multiplicities in this case. For $d_v=s=k=3$, $p=b=1$, the first product there is omitted and the second as printed gives two factors of inner rank one. The target has inner rank one. Formula (6) gives exactly one length-three block.

The derivation above bypasses (3.10). The revised text numbers the transfer proposition 3.7.

**Multiple blocks.** Extended transfer is multiplicative on induction. Each individual factor transfers up to sign, and the entire unitary transfer is irreducible up to sign by [Badulescu, Proposition 3.8(c)](https://arxiv.org/pdf/0704.2920#page=21). Thus after removing the signs the ordinary product is irreducible. Its Langlands data are the multiset union by U(4), as in §2.

This also treats complementary pairs, and (4) handles the common twist. The partition calculation below therefore concerns actual direct sums, with no virtual subtraction.

### 3.2. The underlying Weil representation

For the WD pair $(r_{\rm WD},N)$ attached to $B(c,z)$ the underlying Weil representation is

$$
 \bigoplus_{x\in X_c}\lambda\nu^{z+x}.
$$

This is the Weil action after inserting the diagonal norm cocharacter into the Deligne factor. Simply restricting a $W_{F_v}\times\mathrm{SL}_2$ parameter to the first factor would give a different operation.

Write $[j]=\sum_{x\in X_j}T^x$ and $[j]_s=\sum_{x\in X_j}T^{sx}$. In the Laurent ring with half-integral exponents one has

$$
 [k]=[h]_s[s],\qquad
 [s][sq+r]=[r][s(q+1)]+[s-r][sq].                              \tag{7}
$$

The first identity groups consecutive terms. For the second multiply by $(T^{1/2}-T^{-1/2})^2$ and use

$$
 (T^{1/2}-T^{-1/2})[j]=T^{j/2}-T^{-j/2}.
$$

Equation (7) identifies the underlying Weil representations of (5) and (6), including the inertia action.

### 3.3. Aggregation and repeated inertia types

**Proposition.** Let $N$ and $N'$ be the monodromy operators of the total split and intrinsic inner parameters at an admissible finite place. For each occurrence $i$ of an original block write $p_i,b_i,s_i$ as in §1 and $r_i=b_i\bmod s_i$ in $[0,s_i-1]$.

For the Jordan lengths $c$ of a nilpotent operator $M$ on $V$, counted with multiplicity, put

$$
 J(M)=\sum_c c^2
      =\dim V+2\sum_{j\geq1}\operatorname{rank}(M^j).
$$

Then

$$
 J(N')-J(N)=k\sum_i p_i r_i(s_i-r_i).                              \tag{7a}
$$

In particular the total Jordan partitions agree exactly when $d_v\mid p_i b_i$ for every $i$. No knowledge of which output constituent came from which input is required to distinguish the two partitions.

**Proof.** A block of length $c$ contributes $(c-j)_+=\max(c-j,0)$ to the rank of the $j$-th power. Summing these ranks gives the identity defining $J$.

For a changed original block drop the subscript $i$ and put $L=sq$, $U=L+s$, $b=L+r$, $k=sh$. Each copy of $B(c,z)$ contributes $p$ length-$c$ Jordan blocks. For every $y\in X_h$, (6) replaces $s$ lengths $b$ by $r$ lengths $U$ and $s-r$ lengths $L$, all with multiplicity $p$. A zero length contributes nothing.

The contribution to the change of $J$ is

$$
 ph\bigl(rU^2+(s-r)L^2-sb^2\bigr)=pk\,r(s-r).
$$

This is positive. An unchanged block contributes zero, proving (7a) by additivity.

More precisely the contribution to
$\operatorname{rank}((N')^j)-\operatorname{rank}(N^j)$ is

$$
 ph
 \begin{cases}
 (s-r)(j-L) & L<j\leq b,\\
 r(U-j) & b<j<U,\\
 0 & \text{otherwise}.
 \end{cases}                                                       \tag{7b}
$$

This follows by subtracting the contributions $(c-j)_+$. Every difference is nonnegative and at $j=b$ it is strictly positive. The rank of the first power alone increases exactly when some changed block has $q=0$.

Consequently no collection of changed summands can cancel the discrepancy in (7a). This proves the necessity of the asserted block condition for full WD equality. Sufficiency follows directly from the first case of (5)–(6).

**Refinement by inertia.** For any irreducible smooth inertia type $\kappa$, take the multiplicity space $\operatorname{Hom}_{I_v}(\kappa,V)$. Monodromy acts by postcomposition since it commutes with inertia.

Norm twists are trivial on inertia, and the Deligne block contributes the same Jordan length once for each copy of $\kappa$ in $\tau_i|_{I_v}$. Thus (7a) and (7b) hold on these spaces with $p_i$ replaced in the multiplicity factor by

$$
 \dim\operatorname{Hom}_{I_v}(\kappa,\tau_i).
$$

Keep $s_i$ and $r_i$ unchanged. Even within one repeated type, strict change is detected as soon as that type occurs in a changed summand. This argument accommodates coincident irreducible Weil constituents and arbitrary unramified twists.

**A second obstruction using only relevance.** All irreducible Weil representations containing a fixed $\kappa$ on inertia have the same dimension $p$. Indeed inertia has finite image here. Its isotypic components in an irreducible Weil representation form one Frobenius orbit.

If its length is $f$, Frobenius to power $f$ acts on the $\kappa$-isotypic space as an intertwiner on $\kappa$ times an invertible map on its multiplicity space. An eigenline of that map and its translates would give a proper Weil subrepresentation if the multiplicity exceeded one. Thus $p=f\dim\kappa$.

Relevance of the intrinsic parameter forces every Jordan length on this multiplicity space to be a multiple of $d_v/\gcd(d_v,p)$. A split length violating this divisibility is already an obstruction on that space, regardless of which other blocks use it. Formula (7a) strengthens this to a discrepancy even after all inertia labels are forgotten.

### 3.4. Real nonsplit places

For an irreducible degree-two Weil block the BR transfer has sign $(-1)^k$ and gives the step-one quotient $\bar u(C\delta,k)$ with unchanged parameter, even if the inner reducibility exponent is two. Any scalar twist is retained by (4).

For a character $\chi$ of $\mathbf R^\times$ in the parameter of $A_v$ set $\lambda=\chi\nu^{(k-1)/2}$. Necessarily $k=2h$. The split contribution is the character $\lambda\circ\det$ on $\mathrm{GL}_{2h}(\mathbf R)$. The BR transfer has positive sign and the inner contribution is $\lambda\circ\operatorname{Nrd}$ on $\mathrm{GL}_h(\mathbf H)$.

On Weil parameters this replaces

$$
 \bigoplus_{x\in X_{2h}}\lambda\nu^x
 \quad\text{by}\quad
 \bigoplus_{y\in X_h}\lambda\nu^{2y}\otimes
       \operatorname{Ind}_{W_{\mathbf C}}^{W_{\mathbf R}}(z/|z|).
$$

Indeed the trivial representation of $\mathbf H^\times$ corresponds to the weight-two discrete series, and its inner character quotient has step two. See [BR, §§9.2–9.3, 11.3 and Theorem 13.8](https://arxiv.org/pdf/0905.4143#page=35). The sign of $\chi$ is lost under the positive reduced norm.

The two parameters have the same infinitesimal character since the inner exponents at an embedding are $2y\pm1/2$ and these exhaust $X_{2h}$. The complex Weil restrictions in the displayed replacement differ by their angular characters.

Each original character contributes $k$ one-dimensional constituents to the split Weil parameter, and the intrinsic parameter has none. Semisimplicity proves that the full real parameters agree exactly when no character occurs.

In particular the limit case $\eta(x,x)$ of [BR §§9.2–9.3](https://arxiv.org/pdf/0905.4143#page=20) counts as two characters. The same product argument handles multiple summands. Thus integrality of infinitesimal characters, in the $L$-algebraic convention, is preserved also at these places.

## 4. Which local comparisons require arithmetic input?

The global classification uses the local parameters of the **automorphic** $A$ supplied by split reciprocity. No bad-place Galois comparison is required to state or prove that bijection.

Assume now that for the cuspidal pair $(R_0,A)$ one has

$$
 \iota\,\mathrm{WD}_v(R_0)^{\mathrm{F\!-\!ss}}
       \simeq\operatorname{rec}_v(A_v)                             \tag{8}
$$

at a given finite place, with monodromy. At $v\mid\ell$ take the potentially semistable WD construction.

This is where the [exact comparison clauses](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L19499-L19517) with [Frobenius semisimplicity](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L22470-L22473) and [compatible local models](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L23716-L23730) in the full split hypothesis may be used. Frobenius semisimplification retains $N$.

Direct sums and integral Tate twists then give

$$
 \iota\,\mathrm{WD}_v(R)^{\mathrm{F\!-\!ss}}
 \simeq\bigoplus_{j=0}^{k-1}\operatorname{rec}_v(A_v)\nu^j
 \simeq\operatorname{rec}_v(\Pi_v).                               \tag{9}
$$

The intrinsic $\operatorname{rec}_{H,v}(\pi'_v)$ is computed by (5)–(6) from the same input. Thus (8) for the cuspidal seed suffices, even for residual transfer.

At a place where $K_v>1$, equality of (9) with the intrinsic parameter is impossible. If the arithmetic input controls only the underlying Weil representation, one obtains that weaker comparison and cannot read the block lengths from it. Nor can one repair a failure of full WD equality by substituting a different semisimple global representation with the same good data. Chebotarev and Brauer–Nesbitt force it to be $R$.

Under (8) at the finite nonsplit places, (2) can be tested directly on $R_0$.

At a nonsplit real embedding the [weight comparison in the pinned GL input](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L19506-L19514) also gives a purely arithmetic test. In that convention an embedding weight $u$ for the seed of weight $w$ contributes the complex restriction $(w-2u,-w/2)$. A real character occurs exactly when the angular exponent vanishes, equivalently $2u=w$ for some $u$. A two-dimensional irreducible real Weil block has two opposite nonzero angular exponents. Hence the middle weight forces $K_v=2$.

This last reformulation needs the infinity comparison. The original real test on $A_v$ always suffices.

### Dependency summary

| Conclusion | Required input |
|---|---|
| Classification of essentially discrete inner automorphic representations by compatible split Speh data | Published Mœglin–Waldspurger and Badulescu–Renard classification, together with norm twisting |
| Two-way classification by Tate strings using the automorphic local test | Basic split GL arithmetic reciprocity in the cuspidal seed ranks |
| Exact finite compatibility criterion and intrinsic complex local formula | Published local classification and extended Jacquet–Langlands |
| Equality of the underlying complex Weil representations and exact monodromy discrepancy | Local classification and the calculations in §3 |
| Finite-place arithmetic comparison with the split transfer | Split local–global compatibility (8) for the cuspidal seed |
| Equality with intrinsic inner WD at all finite places | The preceding comparison at every finite place and $K_{\rm fin}=1$ |
| Direct arithmetic test at real nonsplit places via embedding weights | The compatible archimedean weight comparison |

In particular the equality of intrinsic WD parameters on the exceptional locus $K_v>1$ is ruled out by the local calculation. Strengthening split arithmetic reciprocity cannot produce that equality for the same semisimple global Galois representation.

## 5. Controls and limits

### Dimension alone fails

For $d_v=4$, $p=1$, $b=k=2$, the total degree is four but $s=4$ divides neither length. The local transfer vanishes.

### Rank of $N$ alone fails

For $d_v=2$, $p=1$, $b=3$, $k=2$, the Jordan lengths change from $(3,3)$ to $(4,2)$. Both ranks are four, while $\operatorname{rank}(N^3)$ changes from zero to one.

This is minimal in total dimension. For any changed block invisible to the first rank, (7b) forces $q\geq1$, hence $b\geq s+1\geq3$ and $k\geq s\geq2$. Thus $pbk\geq6$.

### Identical output constituents

Locally take $d_v=k=2$ and the tempered generic induction

$$
 \operatorname{St}_3(\chi)\times\operatorname{St}_5(\chi)
$$

for a single unitary character $\chi$. These segments are nested, hence unlinked. Use zero total twist.

Both originals contribute the very same $\chi\boxtimes S_4$ in the inner parameter. The Jordan lengths change from $(3,3,5,5)$ to $(2,4,4,6)$. The ranks of the first six powers change from $(12,8,4,2,0,0)$ to $(12,8,5,2,1,0)$ and $J$ rises from 68 to 72.

This local control makes no globalization assumption.

### Residual transfer can preserve full WD

If all the original degrees $pb$ are divisible by $d_v$, (5) survives for every length. For example at a quaternionic finite place $b=2,p=1,k=2$ gives two length-two blocks on each side.

### A global failure with nonunitary twist

Take a quaternion algebra over $\mathbf Q$ ramified at $2$ and infinity, $H=D^\times$, $A=1$, $k=2$. Then $K=2$, $t=1/2$, and the inner member is $\nu^{1/2}$ with split transfer $|\det|^{1/2}$.

Before twisting these are the two trivial representations, as follows from the character identity and global uniqueness. The inner member is cuspidal and the split member residual. The string is $1\oplus\epsilon_\ell$.

At 2 its split parameter is $1\oplus\nu$ with $N=0$. The intrinsic parameter is $\nu^{1/2}\boxtimes S_2$. This example uses only class field theory on the arithmetic side.

### Finite and real tests differ

Over a real quadratic field take $D$ ramified exactly at both real places and again $A=1,k=2$. Such a division algebra exists by the quaternion ramification theorem.

Here $K=2$ but $K_{\rm fin}=1$. The two parameters agree at every finite place, while both real places use the character case of §3.

### Scope

The result concerns the essentially discrete spectrum and semisimple geometric Galois representations. It gives no classification of extensions between the Tate summands or of the continuous automorphic spectrum.

The comparisons of complex parameters use the published local and global classification. The arithmetic assertions use exactly the indicated split reciprocity and comparison hypotheses.
