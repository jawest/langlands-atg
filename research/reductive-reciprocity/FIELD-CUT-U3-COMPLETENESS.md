# Geometric completeness for definite U(3) over Q(√3)

> **Review draft.** This is a conditional paper argument. It relies on the conventional interpretation of the specified GL statements and on the cited packet theorems; it is not an integrated Lean proof. The local and global sign conventions in the double row merit independent review.

## 1. What is classified

Let $F=\mathbf Q(\sqrt3)$, $E=F(i)=\mathbf Q(\zeta_{12})$, $G=U_{E/F}(I_3)$, and $\omega=\omega_{E/F}$. Fix a rational prime $\ell$, an isomorphism $\iota:\overline{\mathbf Q}_\ell\simeq\mathbf C$, geometric reciprocity, and the two complex embeddings $j=1,5$ sending $\zeta_{12}$ to its indicated powers. Both fix $i$. Write $c$ for an order-two lift of complex conjugation, $e$ for cyclotomic and $h=|\cdot|_E$, so $e$ corresponds to $h$. Use the untwisted standard restriction for $U(3)$. All equivalences of Galois data are over the algebraic closure of the coefficient field.

**Theorem, conditional on the GL statements in §2, using the literature in §§4–5.** For every continuous semisimple three-dimensional $R$ of $\Gamma_E$, defined over a finite coefficient extension, unramified almost everywhere and de Rham above $\ell$, construct $\mathcal D(R)$ by §3. Its definition has no automorphic existence test. Then

* The irreducible automorphic representations of G whose standard good polynomials over E match R cofinitely are in bijection with $\mathcal D(R)$. Every one occurs once. This includes empty fibres. It suffices to match at almost all split base places.
* Every irreducible automorphic representation occurs this way for exactly one R up to isomorphism. The same statement holds with R replaced by the conjugacy class of its full Galois L-section as in §5. Restrict the section formulation to sections with semisimple geometric restriction.
* At every finite place including those above $\ell$, the recipe computes the ordinary standard WD **after Frobenius semisimplification** and specifies the finite choice in the indicated local parametrization. At infinity it computes the ordinary compact type. These assertions do not identify ordinary parameters everywhere with Arthur specializations.

The undecorated inverse is an existence and counting criterion. The decoration is essential even given the full section, all labelled weights and all WD of R. The result concerns isomorphism classes and their spectral multiplicities, without counting level vectors. A finite matrix or parity test on exact mathematical data does not supply a decision procedure for finding the irreducible decomposition or a complete ramification list from a finite sample of traces.

The reference point is the [ledger](https://github.com/jawest/langlands-atg/blob/58bae3be708deb637d8cd5aad6ee69c9b36f4207/research/reductive-reciprocity/FIELD-CUT-U3-FULL-LEDGER.md), [ledger review](https://github.com/jawest/langlands-atg/blob/58bae3be708deb637d8cd5aad6ee69c9b36f4207/research/reductive-reciprocity/FIELD-CUT-U3-LEDGER-REFEREE.md) and [string review](https://github.com/jawest/langlands-atg/blob/58bae3be708deb637d8cd5aad6ee69c9b36f4207/research/reductive-reciprocity/FIELD-CUT-U3-STRING-REFEREE.md). The extra issue is how to eliminate inspection of a proposed GL partner at infinity.

## 2. The precise GL input and the sign of the weights

For $\tau=\iota^{-1}j$ put $P_j(U)=-\mathrm{HT}_\tau(U)$ as a multiset, with $\mathrm{HT}(e)=-1$. Use the embedding, not just the prime. Thus an algebraic infinity type $z^p\bar z^q$ has $P_j=p$, and $P_{\bar j}=q$.

Assume the conventional mathematical meaning of the following fragments of [constantterm/gln, Challenge.lean, 9924a35, lines 37672–75](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L37672-L37675) in degrees 2 and 3 over E. The target is a stipulation, with placeholders in the file. No proof or formal equivalence of its models with conventional objects is claimed here.

1. Geometric irreducibles have cuspidal good matches. Conversely L-algebraic cusps have geometric semisimple good matches which are irreducible. It suffices to take the CSD cases used below. Rank one is ordinary algebraic class field theory, e.g. [Johansson, Theorem 9](https://arxiv.org/pdf/1307.6478#page=7), converting Frobenius conventions.
2. For a matched irreducible and cusp $\Pi$, some integer $w$ makes $\Pi h^{w/2}$ unitary tempered, and the complex parameters at $j$ are the multiset
$$
       (l,u)=(w-2a,-w/2),\qquad a\in\mathrm{HT}_{\tau}.
$$
Here $(l,u)$ means $(z/|z|)^l(z\bar z)^u$. For the higher-rank matches here only the archimedean comparison and central unitarization are needed. Finite compatibility can be recovered separately.

There is a direct path through the **second conjunct** of the target. Model E inside the fixed algebraic numbers and choose the closure isomorphism. [Lines 22460–77](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L22460-L22477) give IsobaricReciprocityFor, including components, both existences and compatible. The cardinality-one clause reduces [IsExact, lines 19504–17](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L19504-L19517) to a singleton. In its weights field the bind of the singleton is exactly the entire multiset for this block. [HasWeights, lines 8448–52](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L8448-L8452) uses inverse cyclotomic to power $a$ in a semilinear basis on an open subgroup. [Lines 1768–71](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L1768-L1771) reverse the angular sign at the conjugate embedding. The checks $u+l/2=-a,\ u-l/2=a-w$ fix both signs. For $e$ take $w=-2,a=-1$, giving $(0,1)$. In contrast [Matching, lines 23711–31](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L23711-L23731) alone is cofinite. One would need the model transport and Has witness to use CompatibleAlong by that route.

For an individually conjugate-self-dual (CSD) input, good matching implies $\Pi^c=\Pi^\vee$ by strong multiplicity one. The real central exponent equals its negative, hence $w=0$. The actual parameters are therefore $(z/\bar z)^p$ for $p\in P_j$. This calculation closes the regularity issue **before** employing any regular algebraic forward theorem. A weaker matching-only assumption would leave the implication from distinct labelled weights to the regular infinity type unproved by this argument.

## 3. The arithmetic test

Set $\mathcal D(R)=\varnothing$ on any failed requirement. First require three distinct entries of $P_j(R)$ at each chosen j. In decreasing order subtract $(1,0,-1)$ to obtain the highest weight. The remaining embeddings follow by conjugate duality of the total representation. Determine which of these disjoint shapes holds. All letters in the last two rows denote geometric lines.

| shape | arithmetic requirement | decorations |
|---|---|---|
| 3 | irreducible CSD | §3.1 |
| 2+1 | two individually CSD irreducibles of the indicated ranks | §3.1 |
| 1+1+1 | three distinct individually CSD lines | §3.1 |
| double | $x\oplus y\oplus xe^{-1},\ xx^c=e,\ yy^c=1$ | §3.2 |
| triple | $ye\oplus y\oplus ye^{-1},\ yy^c=1$ | one |

Require the displayed isomorphisms of global representations. In the double and triple rows the three products $uu^c$ on the lines are respectively $e,1,e^{-1}$ and $e^2,1,e^{-2}$. They recover the order uniquely because $e$ has infinite image. There is no ambiguity with the first three rows. No Arthur grouping needs to be supplied. A CSD sum of an exchanged pair and a line does not automatically qualify.

### 3.1. Generic groupings

Write $R=\bigoplus_{i=1}^t R_i$ in a fixed order. At split places there is no choice. At inert $v$, write $D_i=\iota\mathrm{WD}(R_i|_{\Gamma_{E_w}})^{F\text{-ss}}$, using potentially semistable WD at coefficient places. Use Weil times Deligne $\mathrm{SL}_2$ coordinates, with the usual compensating norm shifts in changing from the nilpotent-operator description. Retain the **whole** Deligne factor.

List once each irreducible type T in the sum that is conjugate-orthogonal. This is an intrinsic linear test. For a lift $s\in W_{F_v}\setminus W_{E_w}$, solve
$$
 T(g)^t B T(sgs^{-1})=B,\qquad B^t=B T(s^2)
$$
for invertible B, with s acting trivially on Deligne $\mathrm{SL}_2$. The first equation is on the product group. The sign test includes the sign of the Deligne form. It is independent of lift, since changing $s$ to $hs$ changes B to $BT(h)^{-1}$. For each v form over $\mathbf F_2$
$$
 M_v(T,i)=[T:D_i]\pmod2,\qquad z_v=M_v{\bf1},\qquad
 D=\bigoplus_v z_v^\perp,\qquad A(u)=\sum_v M_v^tu_v .
$$
Here $[T:D_i]$ denotes multiplicity of T in $D_i$. Let $b_*$ be the sum of the basis vectors for the two blocks containing the middle $P_j$ entry at the respective places. Take
$$
                    \mathcal D(R)=\{u\in D:A(u)=b_*\}.
$$
Each bit is the exponent of $-1$ on that orthogonal determinant generator in the tempered LLC. The ordinary standard parameter is $\bigoplus D_i$. The count is zero if $b_*\notin\mathrm{im}A$, otherwise $2^{\dim D-\mathrm{rank} A}$. In particular a single global block need not have only one finite tensor.

At places with unramified WD and zero N the only possible good line is the unramified $+1$ line. Indeed the other self-inverse value $-1$ fails the square condition. Its good counterpart occurs with odd multiplicity by parity of the whole dimension, so no bit is free. Thus D has finite support. At coefficient places one must check WD even when the original representation is ramified.

### 3.2. Double and triple

In the double row put $p_j=P_j(x), b_j=P_j(y), k_j=2p_j-1, d_j=k_j-2b_j$, identifying singleton multisets with their entries. The initial test is $|d_j|\ge3$, since the three entries are $p_j,p_j-1,b_j$. At every inert place put
$$
 n_v=a_{E_w}\big(\mathrm{WD}(xy^{-1})\big),\quad
 L_w=\iota\mathrm{WD}(x)h_w^{-1/2},\quad Y_w=\iota\mathrm{WD}(y).
$$
The half norm is a positive complex Weil character. There is no Galois half twist. Define
$$
 \mathcal D(R)=\left\{S\subset\{\text{finite inert places}\}:\ |S|<\infty,\quad
 |S|\equiv 3+\#\{j:d_j>0\}+\sum_v n_v\pmod2\right\}.
$$
For $v\notin S$ use the distinguished quotient with standard parameter $L_wh_w^{1/2}+Y_w+L_wh_w^{-1/2}$, using the split GL singleton at split places. For $v\in S$ use the supercuspidal with parameter $Y_w+L_w\boxtimes S_{2,D}$. In ordinary tempered LLC determinant coordinates on those two summands the latter has signs $(-,-)$, as verified below. The double row always has countably many choices when the real test passes. Among $s>0$ variable places with the rest fixed in a restricted tensor, exactly $2^{s-1}$ work.

For the triple row take the unique determinant character associated to y by $x'\mapsto x'/x'^c$. Its ordinary finite standard parameter is $Y_wh_w+Y_w+Y_wh_w^{-1}$. Its compact highest weight is $(b_j,b_j,b_j)$.

## 4. Proof of the spectral assertion

**Spectral inputs and scope.** Use [Chen–Zou, JEMS 27, Theorems 2.1 and 2.6, pp. 4775–80](https://ems.press/content/serial-article-files/51452?nt=1#page=7) for the decomposition and the generic multiplicity formula, with their quasi-split inputs. For the explicit double row use the compact normalized rank-three packet theorem as recorded in [Bellaïche–Chenevier, Astérisque 324, A.10, pp. 282–84](https://www.numdam.org/item/AST_2009__324__R1_0.pdf#page=295), attributing the formula to Rogawski, *The multiplicity formula for A-packets*, §1, Theorem 1.2. I rely on the published account of that result, without claiming an independent inspection of the original book chapter. The [string review §§1–2](https://github.com/jawest/langlands-atg/blob/58bae3be708deb637d8cd5aad6ee69c9b36f4207/research/reductive-reciprocity/FIELD-CUT-U3-STRING-REFEREE.md) gives the normalization cross-check. An alternative exhaustion using the two theta lifts is in the ledger review §§4–5. The general fallback [Chen–Zou, Theorem 7.7, pp. 4822–23](https://ems.press/content/serial-article-files/51452?nt=1#page=55) applies since the global Witt index is zero, but uses its own theta packets. By itself that statement does not compute the short labels of §3.2. No extension of a generic inner-form theorem is being assumed. This is at the level of reliance on published theorem statements, including the endoscopic dependencies discussed by Chen–Zou pp. 4771–72.

The extension has no finite ramification by discriminants $144=12^2$. The primes over 2 and 3 are inert by the residue polynomials $X^2+X+1$ and $X^2+1$, respectively. At all inert places the signed determinant is $-1$, a unit norm, so the pure space is positive and the group quasi-split. Both archimedean groups are compact with negative pure signs. The quotient is compact, so the discrete list exhausts the spectrum. In dimension three the distinct elliptic CSD cuspidal blocks with Arthur lengths d and bare sign $(-1)^{d-1}$ give exactly three generic partitions and the two rows $\lambda[2]+\beta$, $\beta[3]$. On lines the required restrictions to the base are $\omega,1$ respectively for $\lambda,\beta$.

**Generic rows.** From §2 the individual GL matches have distinct integral $p$ within each block when the initial test holds. They have plus parity. Indeed the localizations of the simple CSD seed have its parity by [Mok, Theorems 2.4.2 and 2.4.10, Corollary 2.4.11, Theorem 2.5.4(a)](https://arxiv.org/pdf/1206.0882#page=28). At a real place the different $(z/\bar z)^p$ are individually conjugate-inverse with value $+1$ at $-1$. A negative form would have to be alternating on each single multiplicity line, impossible. This uses the complex parameter of each block. The determinant of their sum would be insufficient.

The compact LLC has precisely the real test in §3, with ordered signs $+,-,+$ by [Ichino §5.3.1, pp. 12–13](https://arxiv.org/pdf/2002.09148#page=13). At finite places the parameters are tempered. For an independent finite comparison, twist a binary cusp by a finite-unramified character $\mu$ of angular weights $(23,5)$ restricting to $\omega$ (construction below), and a cubic by 1. Denote the twist by $\tau_n$. Distinct weights now lie on the cohomological lattice and the cusp stays CSD. [Caraiani, Theorem 1.1 and Corollary 5.9](https://arxiv.org/pdf/1010.2188#page=1) and [Theorem 1.1 at the coefficient places](https://arxiv.org/pdf/1202.4683#page=1) apply. The attached standard normalization is
$$
 \mathrm{rec}(\Pi\tau_n h^{(1-n)/2}).
$$
Tensor by the algebraic avatar of $\tau_n^{-1}h^{(n-1)/2}$. In rank two the odd angular exponent cancels the half-integrality. Good agreement identifies the resulting semisimple representation with the starting block by Chebotarev. This proves the finite comparison used here without applying these theorems to any nongeneric isobaric sum.

For each good type the multiplicity group is orthogonal, with determinant bit, while opposite-sign and exchanged types have connected centralizers. Localization of a global block flip therefore has exactly the multiplicity column in §3.1. The scalar is $z_v$, nonzero by odd dimension. [Mok, Theorem 2.5.1(b)](https://arxiv.org/pdf/1206.0882#page=32) gives the bijective finite tempered labeling on this form after scalar quotient. The global generic character is trivial by the generic multiplicity theorem (Mok Theorem 2.5.4(b), Chen–Zou Theorem 2.6). Multiplication with the two compact characters gives precisely the displayed linear equation. This proves sufficiency, necessity, and the count. In the opposite direction, an occurring generic parameter already has the compact ordinary infinity types by the same LLC. Thus each block is L-algebraic and the forward match in §2 applies. No assumption of regularity at some unexamined partner has entered the test.

**The two strings.** Rank-one reciprocity gives $X,Y$ from $x,y$. Then $\lambda=Xh^{-1/2},\ \beta=Y$ are unitary since their conjugate products are trivial and the real norm exponent must vanish. They kill embedded norms, hence restrict to either 1 or $\omega$. Their real angular parities give $\omega,1$, in that order. Conversely the products and shifts give exactly the lines of §3. The same reasoning applies to Y alone for the triple.

Write $\beta(x')=\nu(x'/x'^c)$ by Hilbert 90 locally and globally. Apply the compact packet theorem to $\xi[2]+1$, $\xi=\lambda/\beta$, whose base restriction is nontrivial. Twisting by $\nu\circ\det$ is an isometric bijection on the corresponding automorphic spaces. It adds $b_j$ at each compact coordinate and takes the Levi character on $\mathrm{diag}(a,t,\bar a^{-1})$ to the prescribed twist by $\beta(a)\nu(t)$. Thus the starting central character need not be trivial, and no cube root is needed. The real packet has a compact entry exactly outside $d_j=\pm1$, with coordinates as in §3.2. Its two compact minus signs cancel. The global criterion is $(-1)^{|S|}=W(\xi)$.

At inert places the ordinary label of the minus member can even be read without evaluating a local root number. In [Haan, Theorem 3.2, (3.1)–(3.3), pp. 8–9](https://arxiv.org/pdf/1503.03399#page=8) take source line, target $iI_3$, trace-zero element $i$, splittings $\lambda_w,\lambda_w^3$, and source parameter $\beta_w\lambda_w^2$. Write $r_v=\epsilon(1/2,\xi_w^{-1},\psi_v(\mathrm{Tr}(i\,\cdot)))$. The signed target is positive. The source label equals the source sign, which for the supercuspidal choice must be $-r_v$. Thus the first ordinary determinant value in (3.3) is $-r_v^2=-1$, and the positive scalar constraint forces the other to be $-1$. The positive choice gives the quotient and first value $+1$. This distinguishes the supercuspidal from the discrete principal-series constituent of the same tempered standard parameter. The use of the ordinary label here does not assert equality to a specific absolute upper theta label. The dyadic case is included in local Howe duality, see Haan p. 8 n. 1 and [Gan–Takeda, Theorem 1.2](https://arxiv.org/pdf/1407.1995).

To evaluate $W(\xi)$, use the positive exponential and trace scaled by $i$. The split pair contributes one by opposite trace scalings and the functional equation. At infinity Tate's complex constant is $i^{|d_j|+d_j}$. At inert places remove the unramified quadratic twist. It contributes $(-1)^{n_v+D_v}$ with $D_v$ the different exponent of F. The remainder $\alpha$ is trivial on base scalars. After base rescaling to conductor zero the level $n=n_v>0$ normalized Gauss sum grouped by base unit orbits has terms
$$
 q^{-n}\alpha^{-1}(u)
 \left(q^n{\bf1}_{T(u)=0\bmod\varpi^n}-q^{n-1}{\bf1}_{T(u)=0\bmod\varpi^{n-1}}\right),
 \quad T(u)=\mathrm{Tr}(iu),
$$
with q the base residue order. The kernel at every positive level consists of the base scalars by perfect trace pairing, inclusion and cardinality. The first sum gives one, the second vanishes by primitivity on the kernel of reduction, using the entire quotient for $n=1$. The unramified remainder is trivial. This also works at 2. The base different $(2\sqrt3)$ supplies $2+1=3$, proving the exponent in §3.2. Even the individual source signs with this additive convention are available as $r_v=(-1)^{n_v+D_v}$.

For the triple, $\nu\circ\det$ has the indicated support. Any competitor is trivial on the derived group at one good split place by spherical uniqueness. Strong approximation off that isotropic place for simply connected $SU_3$ gives derived invariance on every translate. The determinant has a diagonal section, and character uniqueness gives exactly one copy.

Finally the good roots have absolute values 1 in the generic case, $q_w^{\pm1/2},1$ in the double case and $q_w^{\pm1},1$ in the triple. At split places these are the eigenvalues of the good restricted parameter. The primes of E above inert places have density zero by the norm square. Thus Chebotarev and Brauer–Nesbitt give uniqueness of the semisimple R even using only the split comparison. Forward construction, recovery of the grouping, and the preceding local and global tests prove the claimed bijections.

## 5. Full L-sections and the infinity distinction

Use the pinned action on $\widehat G=GL_3$ given by $\theta(u)=\Phi u^{-t}\Phi^{-1}$, with symmetric antidiagonal $\Phi$. A section of $\widehat G\rtimes\Gamma_F\to\Gamma_F$ restricting to R exists exactly when there is a nonsingular symmetric A with
$$
                 R(g)^t A R(cgc^{-1})=A .
$$
Indeed send c to $(A^{-1}\Phi^{-1},c)$ and g over E to $(R(g),g)$. The two relations are immediate by multiplication. Conversely the square relation for $(B,c)$ gives symmetry of $B\Phi$ and conjugation gives the equation with $A=(B\Phi)^{-1}$. All sections here are continuous. Another complex conjugation $gc$ gives $A R(g)^{-1}$, symmetric by $(gc)^2=1$.

For the string rows pair the two outside lines hyperbolically and pair the middle line with itself. For generic irreducible odd rank use Schur's lemma and the impossibility of a nonsingular alternating form. The binary sign needs a theorem. For the binary cusp $\Pi$ above apply [Barnet-Lamb–Gee–Geraghty–Taylor, §2.1 and preceding definitions, pp. 30–34, Theorem 2.1.1(1)–(2)](https://arxiv.org/pdf/1010.2561#page=33) to **$(\Pi\mu,1)$**. The required real parity of the polarizing character is $(-1)^2=1$. This regular algebraic CSD cusp has a totally odd polarized representation with symmetric conjugate pairing valued over E in $e^{-1}$. The correcting character with avatar of $\mu^{-1}h^{1/2}$ has conjugate product e. Multiplication cancels the value twist and preserves symmetry. By the good comparison the result is the given binary block. This uses the packaged polarized theorem, avoiding a silent omission of the “Expected Theorem” qualification in the [early Bellaïche–Chenevier preprint, p. 2](https://arxiv.org/pdf/0804.2860#page=2). In particular a binary symmetric test could be added arithmetically but is redundant under these inputs.

On each individually CSD simple factor the possible forms are nonzero scalar multiples, and on an exchanged pair there is one free off-diagonal scalar. The commutant acts transitively by congruence because squares are surjective in the algebraic closure and the two scalars on a pair act by their product. Thus the section is unique up to dual-group conjugacy. This statement need not hold over a fixed smaller coefficient field. In the $\mathcal G_3$ convention $j(u,a)j^{-1}=(au^{-t},a),\ \nu(j)=-1,\ \nu(u,a)=a$, the lift uses $(R(g),1)$ and $(A^{-1},1)j$. Its multiplier is $\omega$, or $\omega e^{-2}$ after twisting the standard coordinates by $e^{-1}$ and similitude coordinates by $e^{-2}$.

**A limitation of section labels.** The centralizer of the section in the generic row is $\mu_2^t$. In either string row it is $\mathbf G_m\times\mu_2$, acting by inverse outside scalars and a middle sign. After dividing by the fixed scalar $\mu_2$ this last group is connected. In the double row the original Arthur centralizer instead has two sign factors before scalar quotient. Consequently applying the generic component prescription to the semisimple section alone would erase the double-string obstruction. One recovers the missing structure from the arithmetic grouping and still has to range over the decorations. This is a concrete failure of a putative universal section-component rule.

Nor does the restriction to an order-two real Galois subgroup specify the weight. All such symmetric matrices are congruent over the algebraic closure. The labelled $P_j$ recover the compact parameters by replacing each entry p by $(z/\bar z)^p$. For the double row the evaluated Arthur lines have angular exponents $(k_j,k_j,2b_j)$ and exponents of $|z|$ equal to $(1,-1,0)$, whereas the compact parameter has angular exponents $(k_j+1,k_j-1,2b_j)$ and zero radial parts. In the triple the analogous triples are $(2b_j,2b_j,2b_j)$ with radial $(2,0,-2)$ and $(2b_j+2,2b_j,2b_j-2)$ with radial zero. Agreement is on the infinitesimal multiset. The Galois L-section is not an Arthur homomorphism with an extra $\mathrm{SL}_2$.

## 6. Falsification tests

**A generic two-element fibre with identical WD.** Take characters of the norm-one torus with real exponent pairs
$$
                      (13,24),\ (1,12),\ (0,0).
$$
Give the first two identical residue characters at both inert primes above 2 and 3. Send the reduction of $\zeta_{12}$ respectively to $\zeta_{12}^8,\zeta_{12}^3$, trivial elsewhere on finite units. The third character is trivial. Indeed the reductions have orders 3 and 4 and generate the respective residue norm-one groups. The units condition on $\zeta_{12}$ reads $13+120+11=144,\ 1+60+11=72$. Minkowski gives class numbers one in F and E with bounds $\sqrt{12}/2,18/\pi^2$. Every norm-one ideal is $I/I^c$ by split-prime selection and thus generated by a norm-one element. The remaining obstruction is exactly the norm-one units $\mu_{12}$ by Kronecker. This proves existence. Pull back by $x'/x'^c$ and take the algebraic avatars. At both places equality on the norm-one units is equality on the whole compact local torus. Each place contributes the same flip 12. Both middle indices are 2. Thus exactly the two simultaneous equal choices work, and a single change fails. Even supplying ordinary WD everywhere does not distinguish the two actual tensors.

**A string obstruction to equality of WD.** The character $\mu$ used above exists since $1+\zeta_{12}$ has norm $2+\sqrt3$ generating the totally positive units of F, so together with $\zeta_{12}$ it generates the units of E. The phases are trivial since $23+5\cdot5=48$ is divisible by 24. Use inverse infinity evaluation on ideal generators for the finite part. Restriction is $\omega$ by real parity, unramifiedness and class number one. Take $\lambda=\mu,\ \beta=\mu^{-2}$. Now $d=(69,15)$ and $W=-1$. Either single minus above 2 or 3 occurs, while the empty set fails. The semisimple R has N zero everywhere. At a minus place the required ordinary N has rank one, even if the place divides $\ell$. Frobenius semisimplification does not discard N. Nonsemisimple lifts are a different question, as in the string review §5.

**A section that fails before signs.** The geometric $e^3+1+e^{-3}$ has a hyperbolic section and three distinct weights at each embedding, but products $e^6,1,e^{-6}$. It fails all five shapes. This excludes a converse from regular polarized sections alone.

The following small check tests only the arithmetic and finite labels.

~~~python
from itertools import product
assert all((a+5*b+u)%12==0 for a,b,u in [(13,24,11),(1,12,11),(0,0,0)])
def middle(A):
    return sorted(range(3),key=A.__getitem__)[1]
assert middle([13,1,0])==middle([24,12,0])==1
# repeated type on lines 1,2 and singleton on line 3
bits=[3*u+4*v for u,v in product(range(2),repeat=2) if (2*u+v)%2==0]
assert bits==[0,3]
assert [(a,b) for a,b in product(bits,repeat=2) if a^b==0]==[(0,0),(3,3)]
for p in range(-8,9):
    for b in range(-8,9):
        assert (len({p,p-1,b})==3)==(abs(2*p-1-2*b)>=3)
assert (23+5*5)%24==0
assert (3+sum(d>0 for d in (69,15)))%2==1
assert all((w-2*a-w)==-2*a for w,a in product(range(-5,6),repeat=2))
print("passed")
~~~

**Boundary.** Under the indicated GL comparison and spectral statements, every membership and multiplicity test above uses geometric restriction data, labelled weights, WD and freely specified choice indices. It determines the allowed labels, not an intrinsic selection of one label. The all-finite ordinary comparison with R itself holds for the generic and triple rows and precisely the empty-minus double tensors when admitted. The stronger assertion for every tensor is false.
