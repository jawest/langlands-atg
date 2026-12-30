# Alternating commutator forms and cuspidal multiplicities for split $\mathrm{SL}_{p^r}$

## Abstract

Let $p$ be an odd prime, $r\geq 1$, $n=p^r$ and $V=\mathbf F_p^{2r}$. A family of projective representations of the fixed group $V\rtimes\{\pm1\}$ has a common projective spectrum on every cyclic subgroup. Its conjugacy classes are indexed by the nondegenerate alternating forms on $V$. We construct a single minimal finite extension lifting all the classes and realize it over number fields with cyclic decomposition groups.

Over the quadratic intermediate field we classify **every** cuspidal $\mathrm{GL}_n$ representation admitting the specified group of $n^2$ self-twists. This gives the full cuspidal multiplicity of each enhanced member of the associated split $\mathrm{SL}_n$ packet. The ground-field descents have trivial global self-twists. Their multiplicities are the sizes of fibres of an explicit tuple of local integers. If the expected projective Frobenius signatures hold outside a finite set, a comparison of completed Rankin–Selberg and Dedekind zeta functions recovers every missing finite and real signature. In particular, weak Artin matching for the specified finite lifts suffices for the maximal ground-field multiplicity. No reciprocity hypothesis on arbitrary competing cusps enters the upper bound.

## 1. Statements and conventions

Write $\mathcal B$ for the nondegenerate alternating $\mathbf F_p$-bilinear forms on the **fixed** space $V$. Fix a primitive $p$-th root of unity $\zeta$ in $\mathbf C$. Put
$$
 P=V\rtimes\langle t\rangle,\qquad t^2=1,\qquad tvt^{-1}=-v,
 \qquad
 C_{p,r}=\#\mathcal B
 =p^{r(r-1)}\prod_{i=1}^{r}(p^{2i-1}-1).
 \tag{1}
$$

For a number field $k$ let $\Gamma_k$ be its absolute Galois group, $\mathbf A_k$ its adèles and $C_k=k^\times\backslash\mathbf A_k^\times$. Use one compatible convention for global and local class field theory and the usual normalized local Langlands correspondence for $\mathrm{GL}_m$. At a finite place compare the full Frobenius-semisimple Weil–Deligne representation. At a real place compare the full Weil parameter, including the sign character. All automorphic twists use the determinant. Unitarizing by a norm twist preserves self-twists, strong classes and restriction to $\mathrm{SL}_m$.

For a cuspidal $\mathrm{GL}_n(\mathbf A_k)$ representation $\pi$ let $X(\pi)$ be its group of Hecke self-twists. Write $\pi\sim_s\pi'$ for a global Hecke twist and $\pi\sim_{\rm ew}\pi'$ for twists by local characters at **every** place, including infinity. Define
$$
 M(\pi)=\#\bigl(\{\pi'\text{ cuspidal}:\pi'\sim_{\rm ew}\pi\}/\!\sim_s\bigr).
$$
A packet here is the restricted product of the local constituents of $\pi|_{\mathrm{SL}_n}$. We distinguish this abstract packet from its constituents in the cuspidal spectrum. Multiplicity means the full dimension of the cuspidal multiplicity space of an isomorphism class.

**Main theorem.** For every number field $F$ there are infinitely many linearly disjoint realizations $L/F$ as in §3, with subfields $F\subset E\subset K\subset L$ satisfying
$$
 [E:F]=2,\qquad \operatorname{Gal}(K/F)=P,\qquad
 \operatorname{Gal}(K/E)=V.
$$
Fix one realization and its markings. There is an irreducible finite Artin representation $R_B$ of degree $n$ for each $B\in\mathcal B$.

1. Over $E$ there are cusps $\Pi_B$ with the parameters of $R_B|_{\Gamma_E}$ at all places. They represent exactly the strong classes of cusps admitting $V^\vee$ as self-twists, where $V^\vee=\operatorname{Hom}(V,\mu_p)$. They form one everywhere-local class and $X(\Pi_B)=V^\vee$. For each place $w$ of $E$ let $D_w\subset V$ be the decomposition image in $K/E$. With Whittaker-normalized labels $u_w\in D_w$, zero almost everywhere, the multiplicity is
   $$
   m_{\rm cusp}(\sigma_{(u_w)})=C_{p,r}\,\mathbf1_{\sum_w u_w=0\text{ in } V}.
   \tag{2}
   $$
2. Over $F$ take the determinant-normalized quadratic descents $\pi_B$ of §6. Every $\pi_B$ has trivial global self-twists. Every abstract packet member occurs. For any such member the multiplicity is
   $$
   M(\pi_B)=\#\{B'\in\mathcal B:s_{B'}=s_B\},
   \tag{3}
   $$
   where $s_B$ records the absolute differences of the two local character multiplicities at the nonsplit places of $E/F$. Each fibre has even size.
3. If for each $B$ the absolute difference is one at all but finitely many nonsplit finite places, the multiplicity in (3) is $C_{p,r}$ for every $B$. It suffices that each $R_B$ have a cuspidal partner at almost all finite places. One representative per pair $\{B,-B\}$ suffices.

Parts 1 and 2 are unconditional. Part 3 is an implication. In rank three the multiplicity in (3) is already two by Part 2. For $p=3$ the values of (1) in ranks nine and twenty-seven are $468$ and $9{,}173{,}736$ respectively.

The construction belongs to the study of multiplicities through projective equivalence and Heisenberg representations. For background on Blasius's examples, Lapid's comparison and the distinction between weak and everywhere-local equivalence, see [Anandavardhanan–Matringe, §§9.1–9.2](https://arxiv.org/pdf/2010.05678#page=27).

## 2. Fixed-domain classification and reconstruction

### 2.1. The finite classification

**Proposition 2.1.** Up to conjugacy in $\mathrm{PGL}_n(\mathbf C)$, the homomorphisms from $P$ with the following spectra up to common scalar are indexed by $\mathcal B$.

| Element | Eigenvalues of a representative |
|---|---|
| Identity | $1$ with multiplicity $n$ |
| $0\ne v\in V$ | Each element of $\mu_p$ with multiplicity $n/p$ |
| $vt$ | $+1$ with multiplicity $(n+1)/2$ and $-1$ with multiplicity $(n-1)/2$ |

The restriction to $V$ has no proper nonzero invariant linear subspace. The full projective centralizer of the image of $P$ is trivial. Trace zero on the nonzero translations alone forces the entire table.

**Proof.** Choose representatives $T_v$ of the translations with $T_0=I$. Trace vanishing gives
$$
 \operatorname{tr}(T_vT_w^{-1})=n\delta_{v,w}.
 \tag{4}
$$
Indeed the product is proportional to $T_{v-w}$. The $n^2$ matrices $T_v$ form a basis of the full matrix algebra. Their common linear commutant is scalar.

Their commutators are scalar, and each $T_v^p$ is scalar. The commutator identities therefore define an alternating bilinear form by
$$
 T_vT_wT_v^{-1}T_w^{-1}=\zeta^{B(v,w)}I.
 \tag{5}
$$
A radical vector would commute linearly with the matrix basis, forcing its representative to be scalar. By (4) the vector must be zero.

Choose an ordered basis of $V$ and rescale the corresponding matrices to have $p$-th power one. The ordered monomials with exponents between $0$ and $p-1$ are proportional to the translation basis. Their multiplication table is determined by (5) and the normalized powers. Identical forms give a matrix-algebra isomorphism carrying one set of generators to the other. Skolem–Noether makes it inner.

Conversely, in symplectic coordinates write $B((u,v),(a,b))=u\cdot b-v\cdot a$. On a basis indexed by $j\in\mathbf F_p^r$ put
$$
 T_{u,v}e_j=\zeta^{-u\cdot v/2-v\cdot j}e_{u+j},
 \qquad S e_j=e_{-j}.
 \tag{6}
$$
All phase exponents lie in $\mathbf F_p$. Direct multiplication gives $T_xT_y=\zeta^{B(x,y)/2}T_{x+y}$ and $ST_xS^{-1}=T_{-x}$. For nonzero $x$, every nonidentity power of $T_x$ has trace zero by translation or character orthogonality. Since $T_x^p=I$, Fourier inversion gives the listed multiplicities. Inversion fixes one basis vector and interchanges the others in pairs. Every $vt$ is conjugate to $t$ since doubling is invertible on $V$.

The projective centralizer of $V$ injects into $V^\vee$ by scalar commutators. Its kernel is trivial by the linear commutant calculation. It contains the projective image of $V$, which has order $n^2$ by (4), so it equals that image. All implementers of inversion are therefore $T_uS$ projectively. Conjugation by $T_w$ replaces $u$ by $u+2w$. This gives exactly one extension class. The centralizer of the full image is the inversion-fixed part of $V$, hence trivial. $\square$

Transitivity of $\mathrm{GL}_{2r}(\mathbf F_p)$ on $\mathcal B$ and the symplectic stabilizer give
$$
 \frac{\#\mathrm{GL}_{2r}(\mathbf F_p)}{\#\mathrm{Sp}_{2r}(\mathbf F_p)}
 =C_{p,r},\qquad C_{p,0}=1,\qquad
 C_{p,r}=p^{2r-2}(p^{2r-1}-1)C_{p,r-1}.
 \tag{7}
$$
For a direct recurrence fix the first basis vector $e$. The covector $B(e,-)$ is any of the $p^{2r-1}-1$ nonzero covectors killing $e$. Fix $f$ pairing to one and a complement to $\langle e\rangle$ in the kernel of that covector. The pairing of $f$ with this complement has $p^{2r-2}$ choices. Nondegeneracy is equivalent to nondegeneracy on the complement, by expansion along the $e$-row and column.

Target conjugacy preserves (5). Distinct nonzero scalar multiples of $B$ remain distinct with the domain and coefficient identification fixed. Quotienting by cyclotomic coefficient automorphisms gives $C_{p,r}/(p-1)$ classes. Allowing arbitrary changes of basis on the domain gives one class. Inner automorphisms of $P$ preserve $B$.

### 2.2. Reconstruction before factorization

**Proposition 2.2.** Fix a quotient $q_0:\Gamma_F\twoheadrightarrow P$ with kernel $\Gamma_K$ and put $E=K^V$. Suppose a homomorphism $\bar R':\Gamma_F\to\mathrm{PGL}_n(\mathbf C)$ has trace zero on every lift of a nonzero translation, in the sense that any matrix representative at such an element has zero trace. Then $\bar R'$ factors through $q_0$ and is one of the classes in Proposition 2.1.

**Proof.** Choose $g_v$ over $v\in V$, with $g_0=1$, and representatives $A_v$ with $A_0=I$. Although factorization has yet to be proved, $g_vg_w^{-1}$ maps to $v-w$, so (4) holds for the $A_v$. For $h\in\Gamma_K$ and any representative $A_h$,
$$
 A_h=\frac1n\sum_{v\in V}\operatorname{tr}(A_hA_v^{-1})A_v
     =\frac{\operatorname{tr}(A_h)}n I.
$$
The terms indexed by nonzero $v$ disappear since $hg_v^{-1}$ maps to $-v$. This proves factorization, and Proposition 2.1 applies. $\square$

For a continuous projective representation over $\mathbf C$ or an algebraically closed $\ell$-adic coefficient field of characteristic zero, the trace-zero hypothesis follows from the prescribed spectra on a density-one set of unramified Frobenius classes. Trace zero defines a closed conjugacy-invariant subset of the projective group. A failure in the inverse image of the nonzero translations contains a nonempty open coset of a normal subgroup of finite index. Its conjugacy saturation still consists of failures and has positive Chebotarev density in the corresponding finite quotient. This is impossible. The algebraic argument uses neither semisimplicity nor an a priori finite-image assumption on the competitor.

## 3. A minimal common lifting group

Put $Z=\bigwedge^2 V$ and $d=\binom{2r}{2}$. Define $H=V\times Z$ by
$$
 (v,z)(w,c)=(v+w,z+c+\tfrac12v\wedge w).
 \tag{8}
$$
Bilinearity gives associativity, and the commutator is $(0,v\wedge w)$. Let $t$ act by $(v,z)\mapsto(-v,z)$ and put $\widetilde G=H\rtimes\langle t\rangle$. Then
$$
 [H,H]=Z,\qquad [\widetilde G,\widetilde G]=H,\qquad
 \widetilde G/Z=P.
$$
For the middle identity, commutators with $t$ surject onto $V$ modulo $Z$.

For each $B$ put $\lambda_B(v\wedge w)=B(v,w)$. Equations (6) and (8) give an irreducible linear representation
$$
 R_B(v,z)=\zeta^{\lambda_B(z)}T_v,\qquad R_B(t)=S.
 \tag{9}
$$
Its projective kernel is exactly $Z$. Quotienting $H$ by $\ker\lambda_B$ gives the extraspecial group of exponent $p$ with commutator form $B$. A single such quotient, with its marking fixed, gives only the $p-1$ nonzero scalar multiples of that form by varying the central character.

**Proposition 3.1.** The order $p^d$ of the kernel of $\widetilde G\to P$ is minimal among finite extensions of $P$ simultaneously admitting linear lifts of all the projective classes of Proposition 2.1.

**Proof.** Let $T\twoheadrightarrow P$ be a simultaneous lifting extension with kernel $N$, which may be noncentral. Each chosen linear lift takes $N$ into scalar matrices and thus supplies a character of $N$. In the product map $N\to\prod_{B\in\mathcal B}\mathbf C^\times$, the commutator of lifts of $v,w\in V$ lies in $N$ and maps to $(\zeta^{B(v,w)})_B$.

The nondegenerate forms span $Z^\vee$ in the linear-dual sense. For any coordinate two-form, pair its two coordinates with coefficient one and put a nondegenerate form on the remaining coordinates. Replacing one by two keeps the form nondegenerate and the difference is the given coordinate two-form. This works in odd characteristic, including dimension two with empty complement.

Consequently $z\mapsto(\zeta^{\lambda_B(z)})_B$ is injective on $Z$. The commutator vectors generate this entire image since decomposable wedges span $Z$. Thus the image of $N$ has at least $p^d$ elements, and (8) attains the bound. $\square$

### Realization over number fields

By [Kim–König, Theorem 5.1, p. 13](https://arxiv.org/pdf/1911.08742#page=13), Shafarevich's construction gives infinitely many linearly disjoint tame realizations of the finite solvable group $\widetilde G$ over any number field $F$, with cyclic decomposition equal to inertia at ramified finite places. The other decomposition groups are cyclic as well. Choose such an $L/F$ and a marking, and take
$$
 K=L^Z,\qquad E=L^H.
$$
These choices supply the quotient $q_0$ in Proposition 2.2. The realization starts with $\widetilde G$. Solvability of the corresponding embedding problem for an arbitrary previously specified $P$-extension is outside this assertion.

Inflating (9) gives finite-image linear lifts over $F$. Viewed $\ell$-adically they are geometric, being unramified almost everywhere and trivial after a finite extension. At every place the restrictions of any two lifts differ up to conjugacy by a character. Indeed choose a generator of the cyclic decomposition group. Its projective spectra agree by Proposition 2.1, so the two semisimple matrices are conjugate up to scalar. Raising to the order of the generator shows that the scalar defines a character of the group. This includes ramified and archimedean places.

## 4. Cuspidal competitors over $E$

### 4.1. Cyclic inputs

We use [Henniart, §§1.8–1.10, Theorems 1–3](https://www.numdam.org/item/10.24033/bsmf.2622.pdf#page=5) for cyclic extensions of number fields and unitary isobaric data. In a cyclic step of prime degree $q$ the following consequences suffice.

* A unitary cusp with the nontrivial cyclic self-twist has base change a sum of $q$ distinct conjugate unitary cusps of equal rank. In the absence of such a twist the base change is cuspidal.
* An invariant unitary cusp descends. The fibre of a cuspidal parent is given by the characters of the cyclic extension.
* Automorphic induction is uniquely characterized among unitary isobaric representations by the orbit sum after base change, counted with multiplicity, and invariance under twisting by a generating cyclic character. Induction of a cusp with orbit of size $q$ is cuspidal. Equivalently, Theorem 2 supplies a cusp descending the orbit sum, and Theorems 1 and 3 identify it.

[Henniart, Theorems 4 and 5](https://www.numdam.org/item/10.24033/bsmf.2622.pdf#page=7) give all-place base-change compatibility and finite-place induction compatibility respectively. For prime cyclic extensions of nonarchimedean local fields see also [Harris–Taylor, Lemma 12.7(2)–(6)](https://www.imj-prg.fr/preprints/227.pdf#page=163) for the normalized Weil comparison with determinant, twisting, restriction and induction. For split places use direct sum over the factors. In the odd-degree steps all archimedean places split completely, so the orbit formula and all-place base change determine induction there. All the finite Artin parameters below have zero monodromy. Even a comparison initially on the semisimple Weil part suffices when that part has finite image, since a positive power of Frobenius then acts trivially while scaling the monodromy operator by a nontrivial norm power.

We use isobaric uniqueness and strong multiplicity one as in [Jacquet–Shalika II, Theorems 4.2 and 4.4](https://www.math.columbia.edu/~hj/On%20Euler%20products%20II.pdf#page=31). In particular cyclic base change commutes with twisting by norm pullbacks, sums and field conjugation, by comparison at good places. Iterated base change in our towers agrees at good places with successive restriction of parameters, independently of the flag.

### 4.2. The finite partners

Fix $B$. Choose a Lagrangian $W\subset V$ and let $J$ be its inverse image in $H$, with fixed field $M=K^W$. The formula $\theta(w,z)=\zeta^{\lambda_B(z)}$ defines a character of $J$ since $\lambda_B(W\wedge W)=0$. Conjugating by a lift of $v\in V$ changes this character by the pairing with $v$ up to the conjugation convention. Its inertia group in $H$ is $J$ since $W^\perp=W$. Thus $\operatorname{Ind}_J^H\theta$ is irreducible of dimension $n$. It has the central character of (9), vanishes outside $J$ by normality and on $J\setminus Z$ by summing the nontrivial pairing characters. It is $R_B|_H$ by equality of characters.

Choose a flag $J=J_0\subset\cdots\subset J_r=H$ of successive index $p$. Each $J_i$ is normal in $H$. Put $\tau_i=\operatorname{Ind}_J^{J_i}\theta$. Its restriction to $J$ is the multiplicity-free $J_i$-orbit of $\theta$. If $g\in J_{i+1}$ stabilizes $\tau_i$, then $\theta^g$ belongs to this orbit, so $g\in J_i$. Hence the orbit has size $p$ at every induction step, including those with a higher-rank inducing representation.

Starting with the Hecke character attached to $\theta$, cyclic automorphic induction along the corresponding fields gives a cusp at each stage. Indeed the distinct conjugate finite representations give distinct automorphic partners by Chebotarev at good places. The local comparisons of §4.1 and ordinary induction in stages give a cusp $\Pi_B$ with parameters $R_B|_{\Gamma_E}$ everywhere.

Via class field theory regard $V^\vee$ as characters of $C_E$. Then
$$
 X(\Pi_B)=V^\vee.
 \tag{10}
$$
Every such character preserves the finite character of $R_B|_H$, which vanishes off $Z$. Conversely a self-twist has order dividing $n$ by determinants and so corresponds to a finite Galois character. Good-place matching and Chebotarev give a self-twist of the finite representation. It is trivial on $\Gamma_L$ by restriction, then kills $[H,H]=Z$. The same argument applies to a twist between two of these cusps, since their determinants agree. Such a twist preserves (5), forcing the two forms to be equal.

### 4.3. The upper bound for arbitrary cusps

**Theorem 4.1.** Every cusp $\Pi'$ of $\mathrm{GL}_n(\mathbf A_E)$ with $V^\vee\subseteq X(\Pi')$ is strongly twist-equivalent to exactly one $\Pi_B$.

**Proof.** Unitarize $\Pi'$. Start with $E_0=E$, $\Pi_0=\Pi'$ and $Y_0=V^\vee$. At stage $i$ let $\Pi_i$ be a cuspidal child of rank $p^{r-i}$ on $E_i$, with $[E_i:E]=p^i$ and
$$
 Y_i\subseteq X(\Pi_i)\cap\operatorname{Gal}(K/E_i)^\vee,
 \qquad \dim_{\mathbf F_p}Y_i\ge 2r-2i.
$$
If $i<r$, choose a nonzero character in $Y_i$ and let its kernel cut out $E_{i+1}/E_i$ of degree $p$. Theorem 1 of Henniart gives $p$ distinct conjugate cuspidal children. Restriction of $Y_i$ to $\operatorname{Gal}(K/E_{i+1})$ loses one dimension. Its image permutes the children by twisting. The image in the symmetric group on $p$ letters is a $p$-group of order at most $p$. The kernel therefore loses at most one more dimension and self-twists any chosen child. Taking that kernel as $Y_{i+1}$ proves the recurrence
$$
 \dim Y_{i+1}\ge\dim Y_i-2.
 \tag{11}
$$

After $r$ steps we obtain a Hecke character $\theta$ on $M=E_r$ of degree $[M:E]=n$. Write $W=\operatorname{Gal}(K/M)$, of order $n$. At this point no Lagrangian for the competitor has been assumed.

All intermediate fields are Galois over $E$. Iterating the orbit formula gives
$$
 \mathrm{BC}_{M/E}(\Pi')=
 \boxplus_{g\in\operatorname{Gal}(M/E)}\theta^g
 \tag{12}
$$
initially with repetitions allowed. Indeed at each stage lift the preceding Galois indices to the new Galois group and multiply by the indices of the cyclic kernel. Equivariance of base change gives precisely one slot per resulting element. The original self-twists restrict onto $W^\vee$. Their multiplication action on the character $\theta$ is free and preserves the multiset (12). Its orbit already has $n$ elements, so all slots are distinct and they are exactly $\{\theta\chi:\chi\in W^\vee\}$. All have the same norm pullback $\eta=\theta_K$ to $K$. Consequently $\eta$ is invariant under $V$.

By [Patrikis, Lemma 2.3.11](https://arxiv.org/pdf/1207.6724#page=33),
$$
 \eta=\lambda_K f
 \tag{13}
$$
for a Hecke character $\lambda$ of $E$ and a finite-order character $f$ of $K$. Here subscripts on Hecke characters denote pullback by norm. To see the precise rank-one assertion directly, the odd Galois extension $K/E$ splits completely at infinity. Invariance gives a common infinity character above each place of $E$. Their product on the archimedean factors of $E$ has finite image on global units, since its $[K:E]$-th power on units is the restriction of the infinity type of $\eta$ along diagonal units. The latter has finite image there by continuity on the finite idèlic unit group and triviality on principal idèles. [Patrikis, Lemma 2.3.1](https://arxiv.org/pdf/1207.6724#page=29) extends the common infinity type to a unitary $\lambda$. The residual character is trivial at infinity and factors through a finite ray class group. The finite factor in (13) is essential in the noncyclic extension.

Put $\theta_0=\theta/\lambda_M$. Then $(\theta_0)_K=f$. On diagonal idèles from $M$ the pullback evaluates as $\theta_0^{[K:M]}$, so $\theta_0$ itself has finite order. Regard it as a Galois character and set
$$
 r_0=\operatorname{Ind}_{\Gamma_M}^{\Gamma_E}\theta_0 .
$$
The $n$ distinct conjugates remain distinct after the common twist, so $r_0$ is irreducible. Its restriction to $\Gamma_K$ is scalar. Representatives of the $n^2$ projective images indexed by $V$ span the matrix algebra by Burnside's theorem, since their span is a unital algebra acting irreducibly. They form a basis by dimension. A nonzero radical vector in the commutator pairing would act by a scalar and contradict independence. Thus the pairing is nondegenerate. The classification on $V$ in §2 identifies the projectivization with that of $R_B|_{\Gamma_E}$ for a unique $B$. After conjugation the linear representations differ by a continuous finite-image scalar character.

Finally twist the entire chosen flag by the pullbacks of $\lambda^{-1}$. At each step the parent has the required cyclic self-twist and its base change is the orbit of the chosen child. Henniart's Theorem 3 identifies this parent as the cyclic induction of the child. Reversing the flag therefore matches $\Pi'\otimes\lambda^{-1}$ with $r_0$ at good places by induction in stages. Class field theory and strong multiplicity one put $\Pi'$ in the strong class of $\Pi_B$. Uniqueness follows from (10) and the commutator argument following it. $\square$

All $\Pi_B$ are everywhere locally twist-equivalent by cyclicity of decomposition groups. Conversely any everywhere-local competitor has exactly the same global self-twists, since the local twists cancel in testing a global character. Thus Theorem 4.1 counts every competitor and $M(\Pi_B)=C_{p,r}$.

## 5. Restriction and the upstairs enhancement rule

Here is the restriction principle used in both fields. Fix a global nondegenerate character $\psi=\prod_v\psi_v$ of the upper unipotent over a number field $k$. Let $\pi$ be a unitary cusp of $\mathrm{GL}_n(\mathbf A_k)$. Put
$$
 X_v=\{\chi_v:k_v^\times\to\mathbf C^\times:
          \pi_v\otimes\chi_v\simeq\pi_v\}.
$$
These local character groups have exponent dividing $n$ by determinants, and are finite since the local $n$-th power subgroups have finite index. Almost everywhere $X_v$ is unramified, as is seen by twisting the inertia-trivial parameter of a spherical component.

**Restriction principle.** Label the local constituents by $X_v^\vee$ using the $\psi_v$-Whittaker normalization. For a tuple $\rho_v$ trivial almost everywhere, the multiplicity is
$$
 m_{\rm cusp}(\sigma_\rho)=
 M(\pi)\,\mathbf1_{\,\prod_v\rho_v(\chi_v)=1\ \text{for every }\chi\in X(\pi)}.
 \tag{14}
$$

**Justification.** In the Whittaker realization the self-intertwiners act by
$I_{\chi_v}W(g)=\chi_v(\det g)^{-1}W(g)$. They form an honest character-group action and fix evaluation at the identity. The generic restriction is multiplicity-free and its constituents are conjugate under $\mathrm{GL}_n(k_v)$, by [Labesse–Schwermer, Proposition 4.1.3 and the following discussion](https://arxiv.org/pdf/1812.03033#page=9). Equivalently one can first restrict to the finite-index subgroup consisting of the center times $\mathrm{SL}_n(k_v)$. Its commutant is spanned by these self-intertwiners by finite abelian Fourier decomposition and Schur's lemma. The simultaneous eigencharacters label the constituents, and the $\psi_v$-generic constituent has label one. The spherical line has label one almost everywhere by the unramified Whittaker normalization.

With right translation the conjugate by determinant $a$ of the generic constituent has label $\chi_v\mapsto\chi_v(a)$. The image of the diagonal evaluation map
$$
 k^\times\longrightarrow\bigoplus_v X_v^\vee
$$
is exactly the kernel of restriction to $X(\pi)^\vee$. Indeed the dual of the discrete direct sum is the compact product $\prod_v X_v$. Its elements give continuous idèle characters because almost all are unramified. The annihilator of the rational image consists exactly of the global self-twists. Pontryagin duality proves the claim.

For clarity, the selection condition concerns actual restriction of cusp forms. In the cuspidal case [Anandavardhanan–Matringe, Proposition 5.1 and Corollary 5.2 in the preprint](https://arxiv.org/pdf/2010.05678#page=15) give internal multiplicity one and rational determinant transitivity in this embedded image. The generic constituent occurs there since restriction preserves the global Whittaker integral on the common unipotent subgroup. Thus every selected tuple occurs and each embedded restriction in this everywhere-local class contains precisely the rational orbit just computed. Local twists preserve the normalized labels, either in the Whittaker model or by conjugating the generic constituent.

The cuspidal restriction theorem [Labesse–Schwermer, §§5.1–5.3](https://arxiv.org/pdf/1812.03033#page=11) supplies exhaustion by cuspidal restrictions. In the split pair one can see this directly on the determinant fibres of
$\mathrm{GL}_n(k)\backslash\mathrm{GL}_n(\mathbf A_k)^1$
over the compact norm-one idèle class group, where the superscript imposes idèlic determinant norm one. Each fibre identifies, after a choice of representative, with $[\mathrm{SL}_n]=\mathrm{SL}_n(k)\backslash\mathrm{SL}_n(\mathbf A_k)$. A square-integrable cusp function on $[\mathrm{SL}_n]$ orthogonal to all restriction images extends using a measurable section to the same function on each fibre. It is cuspidal since the two groups have identical proper parabolic unipotent radicals and changing a rational representative conjugates them rationally. Fibrewise it is orthogonal to every cuspidal right translate. Cuspidal spectral completeness on the norm-one group forces it to vanish.

A cusp contributing a given local constituent differs from $\pi$ by a local twist at each place by the local restriction theorem. For two distinct strong classes the embedded images are orthogonal. Indeed the fibrewise inner product of two smooth cusp vectors is continuous by cusp decay. Every Fourier coefficient on the compact determinant base is, up to a fixed measure factor, a global inner product after a determinant twist. Characters of the norm-one class group extend across the positive norm factor, and equivalence on the norm-one group lifts up to a norm twist using the positive central splitting. Hence all coefficients vanish for distinct strong classes. Within one strong class the embedded image is unchanged by twisting, by cuspidal multiplicity one on $\mathrm{GL}_n$. This proves (14). It agrees for an occurring member with [Hiraga–Saito, Theorem 1.6](https://doi.org/10.1090/S0065-9266-2011-00642-8), as stated in [Anandavardhanan–Matringe, §9.1](https://arxiv.org/pdf/2010.05678#page=27). The count uses everywhere-local equivalence, including the infinite places. $\square$

For $\Pi_B$ at $w$, the projective decomposition image $D_w$ in $V$ is either trivial or cyclic of order $p$. In the first case the local parameter is scalar and its self-twist group is trivial. In the second, it consists of a common character times all the characters of $D_w$, each repeated $n/p$ times. Any local self-twist must be the ratio of two slots, and all characters of $D_w$ work. Thus $X_w=D_w^\vee$ and localization from (10) is ordinary restriction of characters. Under biduality $\rho_w$ is an element $u_w\in D_w$ and
$$
 \prod_w\rho_w(\chi_w)=\chi\left(\sum_w u_w\right).
$$
Together with Theorem 4.1 this proves (2). For example a single nonzero label is excluded. Opposite labels at two places with the same decomposition line are selected. Chebotarev provides such places on every line.

## 6. Descent to $F$ and the exact signature fibres

Write $\epsilon=\omega_{E/F}$ and $a=(n-1)/2$. The determinants of all the finite lifts are
$$
 \det(R_B|_H)=1,\qquad \det R_B=\epsilon^a.
 \tag{15}
$$
Indeed on a noncentral translation the product of the $p$-th roots of unity is one for odd $p$, and a central $p$-th root raised to $n$ is one. Inversion acts by $a$ transpositions.

Each $\Pi_B$ is invariant under the quadratic involution $\tau$, since its finite representation extends to $\Gamma_F$. By cyclic descent it has two cuspidal descents differing by the quadratic twist. Their central characters pull back trivially to $E$, hence are in $\{1,\epsilon\}$ by class field theory. Twisting by $\epsilon$ multiplies the central character by $\epsilon^n=\epsilon$. Exactly one descent has determinant (15). Denote it by $\pi_B$.

### 6.1. All ground-field competitors

A global self-twist of $\pi_B$ restricts to a $\tau$-invariant element of $V^\vee$. Inversion fixes only the trivial character for odd $p$. Thus the twist is either trivial or $\epsilon$, and determinants exclude the latter. Hence
$$
 X(\pi_B)=1.
 \tag{16}
$$

Let $\pi'\sim_{\rm ew}\pi_B$ be any cusp. Its quadratic base change is cuspidal by odd rank. All-place cyclic base change takes local twists to local twists, so Theorem 4.1 gives
$$
 \mathrm{BC}_{E/F}(\pi')\simeq\Pi_{B'}\otimes\lambda.
$$
Put $x=\lambda^\tau/\lambda$. Invariance gives $x\in V^\vee$ and $x^\tau=x^{-1}$. Consequently
$$
 \frac{(\lambda x^{(p+1)/2})^\tau}{\lambda x^{(p+1)/2}}
 =x^{-p}=1.
$$
This adjustment by a self-twist leaves the displayed representation unchanged. The invariant character descends by cyclic rank-one base change, and the quadratic cuspidal fibre theorem gives $\pi'\sim_s\pi_{B'}$. Distinct forms cannot give the same strong class downstairs, since base change would identify their strong classes upstairs. This counts arbitrary competitors without attaching Galois representations to them.

### 6.2. Nonsplit signatures

At a split place $v$ the local parameter of $\pi_B$ is the known upstairs parameter. The different forms give local twists of one another there.

Now let $v$ be nonsplit and $w$ the unique place above it in $E$. A decomposition group in $\widetilde G$ is cyclic and projects onto $\langle\tau\rangle$. Its intersection with $H$ lies in $Z$. Indeed in $P$ any translation commuting with a reflection is fixed by inversion, hence zero. Thus the parameter over $E_w$ is a scalar character times the $n$-dimensional identity. Its scalar has order dividing $p$.

Write $\epsilon_v$ for the nontrivial character of $F_v^\times$ corresponding to $E_w/F_v$. The scalar upstairs has a unique extension $\xi_{B,v}$ of order dividing $p$ to the local Weil group downstairs. For example, in the finite cyclic decomposition group square an element, apply the upstairs character, and raise to $(p+1)/2$. This gives an extension, and the two possible extensions differ by $\epsilon_v$. The restriction of the actual local parameter is scalar by cyclic base change. After removing $\xi_{B,v}$ it factors through the quotient of order two. At a finite place the Deligne operator vanishes, since restriction already has zero operator. Therefore
$$
 \operatorname{rec}_v(\pi_{B,v})=
 \xi_{B,v}\left(1^{\oplus(n-b_{B,v})}
             \oplus\epsilon_v^{\oplus b_{B,v}}\right),
 \qquad 0\le b_{B,v}\le n,\quad b_{B,v}\equiv a\pmod 2.
 \tag{17}
$$
The parity follows from (15) and $\xi_{B,v}^n=1$. At a real place becoming complex the scalar is trivial and $\epsilon_v=\operatorname{sgn}$. The finite model $R_B$ has $b_{B,v}=a$: outside $H$ its projective image is a reflection and the determinant parity fixes which multiplicity is the negative one.

Multiplication by a local character can exchange the two multiplicities. Conversely equal unordered multiplicities give such a twist, including when one multiplicity is zero. No nontrivial local self-twist is possible at a nonsplit place because $n$ is odd. Define the possibly infinite tuple
$$
 s_B=\bigl(|n-2b_{B,v}|\bigr)_{v\text{ nonsplit in } E}.
 \tag{18}
$$
Thus $\pi_{B'}\sim_{\rm ew}\pi_B$ if and only if $s_{B'}=s_B$. The upper bound in §6.1 and the distinct strong classes give exactly (3). By (16) and (14) every restricted tuple of labels is selected. Each selected member has the multiplicity in (3).

Duality sends $B$ to $-B$ and preserves the normalized determinant. Uniqueness of normalized descent gives $\pi_{-B}\simeq\pi_B^\vee$. The signatures agree and $B\ne-B$, so each fibre has even size. In degree three this already gives multiplicity two. In that degree one can also obtain the actual Artin partners by [Jacquet–Piatetski-Shapiro–Shalika, Theorem (14.2), pp. 253–255](https://www.math.columbia.edu/~hj/Automorphic%20forms%20on%20GL%283%29%20II.pdf#page=42), including their explicit separable cubic application. Indeed the Lagrangian character of §4.2 is invariant under inversion, extends to $J\rtimes\langle t\rangle$, and the resulting induction restricts irreducibly to $H$. Choosing its sign gives the prescribed parity extension. The cubic theorem itself supplies no higher-rank induction assertion.

## 7. A cofinite comparison forces all local signatures

**Theorem 7.1.** Fix $B$. If $|n-2b_{B,v}|=1$ at all but finitely many nonsplit finite places, this equality holds at every nonsplit place, including the real ones. The normalized descent then has the local parameters of $R_B$ everywhere.

**Proof.** Put $D=K^{\langle t\rangle}$, so $[D:F]=n^2$. On the fixed quotient $P$, the character of $\operatorname{End}(R_B)$ is $n^2$ on the identity, zero on nonzero translations and one on reflections. This follows by multiplying the trace by its complex conjugate in the unitary finite model. These are the fixed-point counts for the affine action of $P$ on $V=P/\langle t\rangle$, since a reflection has a single fixed point. Hence
$$
 \operatorname{End}(R_B)\simeq\operatorname{Ind}_{\Gamma_D}^{\Gamma_F}1.
 \tag{19}
$$
Artin formalism identifies its Euler product with $\zeta_D(s)$, including the factors at ramified primes. For instance, at a finite place the inertia invariants of the permutation module have a basis of inertia-orbit sums. Frobenius permutes these sums in cycles of lengths the residue degrees of the places of $D$ above $v$. This gives the local zeta factor without an unramified restriction on $D/F$.

Use the meromorphic completions with **no pole-clearing polynomial**. Put $\Gamma_{\mathbf R}(s)=\pi^{-s/2}\Gamma(s/2)$ and $\Gamma_{\mathbf C}(s)=2(2\pi)^{-s}\Gamma(s)=\Gamma_{\mathbf R}(s)\Gamma_{\mathbf R}(s+1)$. For absolute discriminants $\Delta_k$, real and complex place counts $r_1(k),r_2(k)$, and the finite Rankin–Selberg conductor ideal $\mathfrak q_B$, take
$$
 \begin{aligned}
 \Lambda_D(s)&=\Delta_D^{s/2}
   \Gamma_{\mathbf R}(s)^{r_1(D)}
   \Gamma_{\mathbf C}(s)^{r_2(D)}\zeta_D(s),\\
 \Lambda_B(s)&=(\Delta_F^{n^2}\mathrm N\mathfrak q_B)^{s/2}
   \prod_v L(s,\pi_{B,v}\times\pi_{B,v}^{\vee}).
 \end{aligned}
 \tag{20}
$$
The second product includes the infinite factors. This is the normalization in [Humphries–Thorner, §3.2, (3.8)](https://arxiv.org/pdf/2103.05634#page=8) with the factor $s(s-1)$ removed. The central character is finite order. Both completions have simple poles at $0$ and $1$, by the Dedekind zeta functional equation and the self Rankin–Selberg pole theorem, for which see [Cogdell, Theorem 4.2 and its corollary](https://people.math.osu.edu/cogdell.1/ictp-www.pdf#page=42). In particular $Q_B(s)=\Lambda_B(s)/\Lambda_D(s)$ is regular and nonzero at zero.

All parameters here are direct sums of unitary characters locally, by cyclic decomposition at split places and (17) at nonsplit places. The local Rankin–Selberg factors are the products for their pairwise character quotients, by local multiplicativity or compatibility of the general-linear correspondence with factors for pairs. At split places the factors cancel by (19). At a nonsplit place with $b=b_{B,v}$, the multiplicities of $1$ and $\epsilon_v$ in the actual endomorphism parameter are $(n-b)^2+b^2$ and $2b(n-b)$. In the model they are the corresponding expressions with $b=a$. Thus the actual parameter replaces
$$
 d_v=\frac{(n-2b_{B,v})^2-1}{2}\ge 0
 \tag{21}
$$
copies of $\epsilon_v$ by trivial characters. The scalar disappears in the endomorphism parameter. Nonnegativity uses odd rank.

With $q_v$ the residue cardinality at a finite place, the factor ratio is
$$
 A_v(s)=
 \begin{cases}
 \left(\dfrac{1+q_v^{-s}}{1-q_v^{-s}}\right)^{d_v},
   &v\text{ finite and inert in } E,\\[6pt]
 (1-q_v^{-s})^{-d_v},
   &v\text{ finite and ramified in } E,\\[4pt]
 \left(\dfrac{\Gamma_{\mathbf R}(s)}{\Gamma_{\mathbf R}(s+1)}\right)^{d_v},
   &v\text{ real becoming complex in } E.
 \end{cases}
 \tag{22}
$$
In the first case the quadratic character is unramified with Frobenius value $-1$. In the second it is ramified and its local $L$-factor is one, irrespective of the ramification of the scalar. In the last case the quadratic character is the real sign. The identity for $\Gamma_{\mathbf C}$ ensures consistency with the infinite factors in (20). Complex places of $F$ are split.

By hypothesis the product below has only finitely many nonidentity terms. In the half-plane of absolute convergence, hence by meromorphic continuation,
$$
 Q_B(s)=
 \left(\frac{\Delta_F^{n^2}\mathrm N\mathfrak q_B}{\Delta_D}\right)^{s/2}
 \prod_{v\ \mathrm{nonsplit}} A_v(s).
 \tag{23}
$$
The conductor and discriminant factor is entire and nonvanishing. Each factor in (22) has a pole of order $d_v$ at zero if $d_v>0$, and equals one otherwise. There is no compensating zero. Regularity at zero therefore gives $d_v=0$ at every place. Equation (17) now forces $b_{B,v}=a$, since $a$ and $n-a$ have opposite parities. The $p$-primary scalar is already the one in the finite model. This proves all-place matching. $\square$

**Corollary 7.2.** It suffices for the maximal multiplicity conclusion that, for one $B$ from each pair $\{B,-B\}$, there exist a cuspidal $\mathrm{GL}_n(\mathbf A_F)$ representation whose unramified parameters agree with $R_B$ outside a finite set. Indeed its determinant is (15) by rank-one uniqueness. Its quadratic base change is cuspidal by odd rank and equals $\Pi_B$ by good-place comparison and strong multiplicity one. The normalized descent is therefore $\pi_B$. At good nonsplit finite places its signature is one. Theorem 7.1 and duality give the assertion for all $B$. Thus all the ground-field packets have the same abstract constituents, every tuple occurs, and every constituent has multiplicity $C_{p,r}$.

**Boundary.** The cofinite hypothesis in Theorem 7.1 is used to continue a *finite* product to zero. A density-one assertion does not justify this step. Cyclic descent by itself identifies the scalar restriction and the determinant parity in (17). These constraints alone allow other sign counts. Equality of the tuples in (18) would suffice for maximal multiplicity even without identifying their common value. The argument does not assert unconditional cofinite matching in general rank.

## 8. Arithmetic checks and scope

Run the accompanying script with Python 3.9 or later, using only its standard library.

~~~sh
python3 split_sl_prime_power.py
~~~

The script independently checks (7) by Gaussian elimination on **odd** dimensional alternating blocks. If the restriction to a fixed hyperplane has radical of dimension greater than one, adjoining one row and column cannot remove the radical. If its radical is a line, the added covector must be nonzero on that line. There are $p^{2r-1}-p^{2r-2}$ choices. The resulting counts are as follows.

| $p$ | $r$ | Degree | All forms | Nondegenerate | Modulo scalars |
|---:|---:|---:|---:|---:|---:|
| 3 | 1 | 3 | 3 | 2 | 1 |
| 5 | 1 | 5 | 5 | 4 | 1 |
| 3 | 2 | 9 | 729 | 468 | 234 |
| 5 | 2 | 25 | 15,625 | 12,400 | 3,100 |
| 7 | 2 | 49 | 117,649 | 100,548 | 16,758 |
| 3 | 3 | 27 | 14,348,907 | 9,173,736 | 4,586,868 |

For $p=3,r=3$, the $59{,}049$ alternating five-dimensional blocks have ranks $0,2,4$ with counts $1,2420,56628$. The last count contributes $56628(243-81)=9173736$ extensions.

A second calculation constructs the degree-nine monomial matrices with phase exponents in $\mathbf F_3$. It recovers $468$ distinct forms spanning dimension six, checks $25{,}272$ commutator columns and $75{,}816$ translation and reflection trace/order cases, and tests $472{,}392$ columns of the multiplication law on eight forms. These computations test the finite algebra only.

### Hypothesis ledger

| Conclusion | Inputs and limits |
|---|---|
| Fixed-domain classification, counting and trace reconstruction | Finite linear algebra, with continuity and Chebotarev for the density statement |
| Minimal simultaneous kernel | All marked classes on the same quotient, allowing noncentral kernels in the lower bound |
| Geometric linear lifts | Locally cyclic solvable realizations constructed in §3 |
| Classification of all upstairs competitors | Cyclic general-linear base change and induction, rank-one class field theory and (13) |
| Exact upstairs multiplicities | The preceding classification and cuspidal restriction in §5 |
| Ground-field descents, trivial self-twists and exact signature fibres | Unconditional for this construction by quadratic descent and all-place cyclic base change |
| Maximal ground-field multiplicity in rank three | Unconditional by the two-element count and duality |
| Maximal ground-field multiplicity in general | Follows if the signatures agree. Cofinite signature one, in particular weak Artin matching for the specified lifts, suffices by §7 |

No general reciprocity statement for the competing cusps is required. The multiplicities refer to isomorphism classes in the entire cuspidal spectrum of split $\mathrm{SL}_n$. They do not distinguish arbitrary linear combinations of copies in a multiplicity space.
