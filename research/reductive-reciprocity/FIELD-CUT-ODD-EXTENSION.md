# Definite odd orthogonal groups with bad finite places

**Proposed extension for review, not a closed case.** The new step in §2 is to combine a stable global trace projection with local pure-inner transfer at bad finite places. Its applicability beyond the hypotheses of the cited global theorems needs independent verification, as does the exact scope of Gan’s exhaustion argument in §4. All assertions depending on those steps are provisional.

## Proposed result

Let $F=\mathbf Q(\sqrt3)$ and let $G=\mathrm{SO}(V)$ be definite at both real places. Allow any admissible set $B$ of nonsplit finite places, including dyadic places. In dimensions **three and five** the discrete spectrum admits a classification by global GL blocks and individual local choices with multiplicity one. In dimension five the extra ingredients are Gan's *near-equivalence* theorem for Saito–Kurokawa representations and a stable trace argument for a single orthogonal GL₂ block of length two. The latter uses only the identity endoscopic datum on the given class. It avoids the compact-signature exclusion in the quaternionic $\theta_{10}$ theorem.

This is a deduction from published classification, stabilization and theta results with their usual dependencies. The assembly below is new reasoning, not a citation of a general inner-form multiplicity theorem. For the two-way formulation with arbitrary geometric inputs I stipulate [the pinned GL assertions](https://github.com/jawest/langlands-atg/blob/3ae37f3667d47f765e01f1339d862e7bc5f06f29/research/reductive-reciprocity/FIELD-CUT-ODD-SO.md#L13-L25). No arithmetic tensor curve manuscript is used. Local classification here means that an actual irreducible representation is specified, possibly by a small theta lift or Aubert dual. It does not assert all conjectural endoscopic identities for those constructions.

A further consequence in arbitrary odd dimension is a multiplicity formula when **at every nonsplit finite place** the local parameter is tempered or anti-tempered, independently from place to place. No such restriction is needed at split places. In dimension five the theta argument handles the remaining mixed case.

## 1. Form and parameter bookkeeping

Normalize the determinant to that of the split quadratic space, which does not change odd SO. The relative Hasse invariant at a compact real place is $(-1)^{n(n+1)/2}$ in dimension $2n+1$. A nonsplit finite place changes it by $-1$. Thus over this field $B$ is any finite set of even cardinality, by local classification and the existence theorem for quadratic forms (O'Meara, *Introduction to Quadratic Forms*, 72:1). In dimension five the nonsplit finite group has Witt index one. All forms under consideration are pure inner forms since odd SO is adjoint. The exceptional isomorphism in rank two identifies the split adjoint group with $\mathrm{PGSp}_4$ and transports its inner forms. We work on SO itself throughout. No restriction-of-representations argument for similitude groups is involved.

Write $\Psi=\boxplus_i\pi_i[d_i]$ for distinct self-dual unitary cuspidal pairs, of total standard dimension $2n$. The sign of $\pi_i$ is $(-1)^{d_i}$, with positive meaning orthogonal. At each real place require that the infinitesimal coordinates expanded by $(d_i-1)/2-j$, $0\le j<d_i$, be distinct and equal to $\{\pm x_1,\ldots,\pm x_n\}$ with $x_1>\cdots>x_n>0$ half-odd-integral. Take highest weight $x-\rho_B$ where $\rho_{B,j}=n+1/2-j$ (the subscript denotes the root system). These are exactly the possibilities for compact algebraic infinitesimal character. Compactness implies anisotropy, so the full spectrum is discrete and cuspidal.

**Why this list exhausts possible near-equivalence classes.** Use [Ishimoto, IMRN 2024](https://doi.org/10.1093/imrn/rnae113), [Theorems 3.12 and 3.14(2), p. 22, §5.1, pp. 50–51](https://arxiv.org/pdf/2301.12143v2#page=22). The decomposition by almost-everywhere parameters holds without genericity. Theorem 3.13 giving multiplicities is proved there for generic global parameters. It would be an error to use it directly for the strings below.

Here are the details of the regular projection, since the initial stable expansion can contain nondiscrete data. In [Ishimoto §5.1 and Proposition 5.1](https://arxiv.org/pdf/2301.12143v2#page=50) fix the good Satake class and the norm of the imaginary infinitesimal character. The invariant discrete distribution on $G$ is the actual discrete trace because no proper rational Levi exists. Apply the center of the archimedean enveloping algebra to refine by the full infinitesimal character, exactly as in [Taïbi, proof of Theorem 4.0.1, pp. 28–29](https://arxiv.org/pdf/1510.08395#page=28). Transfer intertwines this center under the endoscopic embedding. This part of the proof uses the real transfers and the stable expansion on split endoscopic groups, with no local packet theorem at the finite inner places. Equivalently at fixed finite test level use the infinitesimal-character separation in that proof before expanding any transferred finite distribution.

The expanded standard coordinates are now regular. Subtracting one shift gives GL coordinates in $d_i/2+\mathbf Z$. As in Taïbi p. 29, purity for the regular algebraic twists gives bounded real Weil part. On a real bounded Weil parameter with these coordinates the nonzero angular exponents come in opposite pairs and a one-dimensional line has zero coordinate. A repeated block or a non-self-dual pair together with its dual would repeat coordinates. A wrong-type self-dual block would require even multiplicity. These are excluded, so the composed parameter is discrete. The same argument excludes coincidences across the two factors of an endoscopic datum. Good standard classes distinguish the formal strings by GL uniqueness, or by peeling off the largest real cuspidal exponent and its whole string. Thus the projection is onto a single global parameter. These arguments also show that its real compact member, when present, is forced.

For the arithmetic version put $\nu=|\cdot|$, $t=\epsilon_\ell^{-1}$, $w_i=2-d_i$. Replace $\pi_i$ by the absolutely irreducible geometric $R_i$ corresponding to $\pi_i\nu^{-w_i/2}$ with a perfect pairing of symmetry $(-1)^{d_i}$ into $t^{w_i}$. Conversely unitarize by $+\frac{w_i}{2}$. Use full Frobenius-semisimple WD, retaining monodromy, and the independent Arthur factor $S_{d_i}=\mathrm{Sym}^{d_i-1}\mathbf C^2$. These twists follow since the expanded standard parameter after $\nu^{-1/2}$ has exponents $-j$ on the arithmetic blocks. See [the normalization audit](https://github.com/jawest/langlands-atg/blob/3ae37f3667d47f765e01f1339d862e7bc5f06f29/research/reductive-reciprocity/FIELD-CUT-ODD-SO-REFEREE.md#L67-L113) and [pinned signed pole statement](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/Lifts/Statement.lean#L33-L54). Boundedness of the unitary local GL blocks suffices for the packet arguments. It follows here also by purity away from an auxiliary coefficient prime for the regular polarized GL twists, as explained in that audit.

## 2. A trace argument with restricted finite hypotheses

For a finite local parameter let $A_v$ be the component group **before** dividing by the dual center. In the standard representation of $W_{F_v}\times\mathrm{SL}_{2,D}\times\mathrm{SL}_{2,A}$ let $m_{i\tau}$ count copies of an irreducible symplectic type $\tau$ in block $i$. The subscripts $D,A$ mean Deligne and Arthur. Then
$$
 A_v=\bigoplus_{\tau\ {\rm symplectic}}\mathbf F_2a_\tau,\quad
 d_ve_i=\sum_\tau(m_{i\tau}\bmod2)a_\tau,\quad z_v=\sum_i d_ve_i .
$$
This is the determinant of minus on orthogonal multiplicity spaces. The remaining multiplicity groups are connected. A local character $\eta_v$ must satisfy
$$
 \eta_v(z_v)=(-1)^{\mathbf1_{v\in B}}.
$$
In particular $z_v=0$ at a bad place rules out the packet in the cases covered below. For a tempered parameter (trivial Arthur factor) use the tempered packet. For an anti-tempered parameter (trivial Deligne factor) take irreducible Aubert duals of the tempered packet obtained by interchanging the factors. In both cases there is exactly one member per admissible character. In the second case use the character correction of [Liu–Lo–Shahidi, IMRN 2026, rnag256](https://doi.org/10.1093/imrn/rnag256), [Conjecture 5.1, Theorems 5.3 and 5.9, Lemma 5.7, pp. 12–15](https://arxiv.org/pdf/2405.17407#page=12). Specifically the tempered character $\eta$ becomes $\eta\epsilon_\psi^{M/MW}$ in (5.2). Their Theorem 5.9 **proves** the required transfer identities for anti-tempered parameters on pure inner forms. One does not need the later working hypothesis on generic parameters in their §9. At a split place with both factors present use Arthur's actual packet with Whittaker labels and [Xu, Theorem 8.12](https://doi.org/10.4153/CJM-2016-029-3) for multiplicity freeness. Require spherical members almost everywhere.

**Restricted multiplicity formula.** Suppose each $v\in B$ is of one of the two kinds just treated. Then an enhanced tensor occurs once exactly when
$$
 \prod_{v<\infty}\eta_v(d_ve_i)
 \prod_{v\mid\infty}\prod_{j\in W_i(v)}(-1)^{n+1-j}
 =\prod_{k\ne i}\epsilon(1/2,\pi_i\times\pi_k)^{\min(d_i,d_k)}
 \quad\text{for every } i. \tag{1}
$$
Here $W_i(v)$ lists the positive positions occupied by the entire block. This extends [the definite split-finite formula](https://github.com/jawest/langlands-atg/blob/3ae37f3667d47f765e01f1339d862e7bc5f06f29/research/reductive-reciprocity/FIELD-CUT-ODD-SO.md#L82-L143) under the indicated **local** restriction.

**Proof.** For clarity, the following are the steps where the inner twist could matter.

1. Use the stabilized, regular projection of §1. The coefficients and stable distributions on the split endoscopic groups are unchanged. Elliptic endoscopy of odd SO gives two odd factors, allowing a trivial factor. The distinct global blocks are assigned to the two factors, or equivalently one sums over $s\in C=\mathbf F_2^{\{i\}}/\langle\sum e_i\rangle$, with complementary assignments identified. The identity term has coefficient $1/|C|$. For a proper partition into sizes $r_1,r_2$ in numbers of blocks, the two stable denominators multiply to $2^{r_1+r_2-2}$. The Tamagawa ratio is $2/(2\cdot2)=1/2$. If the factors have equal rank the extra outer factor $1/2$ cancels the two orders. Thus every term has coefficient $1/|C|$. This is the odd case of [Taïbi Proposition 2.4.1 and pp. 28–30](https://arxiv.org/pdf/1510.08395#page=28). The connected-centralizer factor is one by discreteness.
2. Lift $s$ by the same block signs everywhere. Use the pure twist with global Whittaker normalization on the split group. The product of the local factors gives the adelic transfer by [Ishimoto §3.1, Lemma 3.2 and Proposition 3.3, pp. 11–12](https://arxiv.org/pdf/2301.12143v2#page=11), in the matching convention of that paper. For odd SO there is no auxiliary covering group needed for the pure twist. At infinity use [Taïbi §3.1.1 and Propositions 3.2.5–6, pp. 20–23](https://arxiv.org/pdf/1510.08395#page=20). The compact class has torus signs $(-1)^{n+1-j}$ and restriction multiplies them over the whole block. At split finite places use [Arthur Theorem 2.2.1](https://doi.org/10.1090/coll/061). At bad finite places use Ishimoto's generic local theorem or Liu–Lo–Shahidi 5.9 above. In each case the transferred stable term is
$$
 e(G_v)\sum_{\sigma_v}\langle s_v s_{\Psi_v},\sigma_v\rangle
                         \mathrm{tr}\sigma_v(f_v),
$$
where $s_\Psi$ is the Arthur central minus. The transferred endoscopic parameters are of the same permitted kind because they are subrepresentations. The Kottwitz signs now include $-1$ at **each** nonsplit finite place (rank drops by one). Their product with the real signs is one by the form condition. The product of the central label values is likewise one. This is the replacement for the split-finite step in [Taïbi (8), p. 26](https://arxiv.org/pdf/1510.08395#page=26).
3. By Arthur Lemma 4.4.1 the stable epsilon factor of the partition is $\epsilon_\Psi(ss_\Psi)$, as in Taïbi p. 30. In $\mathfrak{sp}=\mathrm{Sym}^2(\mathrm{Std})$ each cross pair contributes $\min(d_i,d_k)$ irreducible Arthur strings and the same-type root numbers are one (Arthur §1.5, Theorem 1.5.3). Thus its values on generators are the right hand side of (1). After translating $s$ by $s_\Psi$, character orthogonality on $C$ gives precisely (1). At fixed level, independence of tensor characters separates multiplicities. No proper-Levi trace on the anisotropic group has been discarded. $\square$

**Single block safeguard.** For $\pi[d]$ alone the partition argument reduces to the identity term. No proper endoscopic group can contribute its standard class, since a discrete simple summand cannot split into two smaller symplectic global summands. The stable coefficient is one and the global character is trivial. If $d$ is even, $s_\Psi=-I$ and the local identity transfer has coefficient $e(G_v)\eta_v(z_v)=1$ at every place. If $d$ is odd the coefficients $e(G_v)$ multiply to one. Thus every relevant tensor occurs once. In particular the length-two proof below needs no comparison of labels for proper endoscopy.

## 3. Exhaustion through dimension five

In dimension three only a symplectic GL₂ cusp and $\chi[2]$ occur, with $\chi^2=1$. The former needs a discrete GL₂ parameter at every nonsplit place (including real places), as in quaternionic Jacquet–Langlands. The latter gives the character via spinor norm. Both follow from §2. For the character assertion, compose $\chi$ with the adelic spinor norm. This character is trivial on rational points and its good parameters are the principal string twisted by $\chi$. The local principal switched parameter has a single symplectic irreducible type once, so there is exactly one global possibility.

In dimension five the partition of four and the sign convention give the following exhaustive list.

| Global blocks | Method |
|---|---|
| Symplectic GL₄ cusp, or two distinct symplectic GL₂ cusps | Generic global classification, including locally nongeneric members |
| $\chi[4]$ | Single principal string, the spinor character as above |
| $T[2]$ for an orthogonal GL₂ cusp | Single-block argument and anti-tempered local packets |
| $\tau[1]\boxplus\chi[2]$ for a determinant-one GL₂ cusp | Saito–Kurokawa theta packets, §4 |

An odd length needs even GL degree. The only additional numerical possibility, two quadratic lines of length two, repeats $\pm1/2$ at every real place. The generic rows use [Ishimoto 3.11–3.14](https://arxiv.org/pdf/2301.12143v2#page=21) with (1) and trivial global epsilon character. There is no assumption that the local representation has a Whittaker model.

### The orthogonal GL₂ row

This is the case where a tempting citation would miss the target. [Gurevich–Szpruch, introduction p. 1](https://arxiv.org/pdf/1310.4187#page=1) expressly exclude an anisotropic real place in their global construction. Instead apply the single-block argument. At infinity $T_v=I_{m_v}$, induction of angular exponent $m_v$ from $\mathbf C^\times$, with $m_v\ge2$ even. Indeed repeated zero coordinates fail and the sign is orthogonal. The positive coordinates are $(m_v+1,m_v-1)/2$ and the compact highest weight is $(m_v/2-1,m_v/2-1)$.

At every finite place $T_v$ has trivial Deligne factor. A nontrivial factor in dimension two would be a character times $S_{2,D}$, irreducible of symplectic type if self-dual, impossible by local orthogonal factorization ([Arthur Theorems 1.4.1–2](https://doi.org/10.1090/coll/061)). Thus §2 applies even at ramified places. The following is the entire local test. Each allowed member is the Aubert dual of the member of the tempered packet of $T_v\boxtimes S_{2,D}$ on the same form, with labels transported as in §2.

| Weil part of $T_v$ | Split count | Nonsplit count |
|---|---:|---:|
| irreducible orthogonal | 1 | 1 |
| two distinct quadratic or trivial characters | 2 | 2 |
| a non-self-dual character and its inverse | 1 | 0 |
| two copies of one self-dual character | 2 | 0 |

Indeed a self-dual line tensored with $S_2$ is symplectic and the last row has $z_v=0$ despite the nontrivial component group. The nonsplit test is equivalently $\det T_v\ne1$. For an irreducible orthogonal plane determinant one would put the image in a complex torus, contradicting irreducibility. The reducible cases are immediate. This provides an explicit global existence test, with no unproved compact quaternionic theta assertion.

## 4. The mixed row, including the exceptional Steinberg sign

Take $\chi$ quadratic or trivial. Write $\delta_v=\tau_v\otimes\chi_v$ and assume even discrete weights $k_v\ge4$ at infinity. This last condition is exactly regularity of $(k_v-1,1)/2$. The compact highest weight is $((k_v-4)/2,0)$. The following signs are **Gan's Waldspurger signs**, defined before transfer to the five-dimensional group. A representation in the table is the $\chi_v$-twisted small theta lift of $\sigma_v^\pm$ from the Waldspurger packet for $\delta_v$, with the sign in the indicated column.

| Place | Allowed signs |
|---|---|
| compact real | $+$ |
| finite, principal series $\delta_v$, either form | $+$ |
| split finite, discrete series $\delta_v$ | $+,-$ |
| nonsplit finite, discrete series $\delta_v\ne{\rm St}$ | $+,-$ |
| nonsplit finite, $\delta_v={\rm St}$ | $-$ |

Then the exact global criterion is
$$
                    \prod_v\epsilon_v=\epsilon(1/2,\tau\otimes\chi). \tag{2}
$$
If $a$ is the number of forced finite minuses and $b$ the number of two-choice places, the count is $2^{b-1}$ for $b>0$, and otherwise one or zero according as $(-1)^a$ equals the root number or not. Each occurs once.

**Sources and proof.** Use W. T. Gan, *The Saito-Kurokawa space of PGSp₄ and its transfer to inner forms*, [Eisenstein Series and Applications, pp. 87–123](https://link.springer.com/book/10.1007/978-0-8176-4639-4), [public volume](https://cims.nyu.edu/~tschinke/books/eisenstein-final/editor.pdf#page=93). Printed pages are six less than the linked PDF page indices displayed by a PDF reader.

* [Theorems 1.2–1.3, pp. 90–91](https://cims.nyu.edu/~tschinke/books/eisenstein-final/editor.pdf#page=96) give the Waldspurger decomposition and sign. [Proposition 5.2, p. 106](https://cims.nyu.edu/~tschinke/books/eisenstein-final/editor.pdf#page=112) gives the split choices. [Propositions 6.1–6.3 and Remark 6.4(a), pp. 109–111](https://cims.nyu.edu/~tschinke/books/eisenstein-final/editor.pdf#page=115) give precisely the inner choices. In Gan's two-coordinate notation on the inner form $+-$ comes from $\sigma^+$ and $-+$ from $\sigma^-$. The former vanishes for **untwisted** Steinberg after forming $\delta_v$, whereas a nontrivial quadratic twist of Steinberg allows both signs. At a compact real place only $+-$ survives for $k_v\ge4$. In the oscillator model the holomorphic lowest weight $(k_v+1)/2$ equals $5/2$ plus the harmonic degree, giving the stated compact weight.
* These signs specify actual local representations. On the split group the plus member is the Langlands quotient $J_P(\tau_v,\chi_v,1/2)$. On the nonsplit group with discrete $\tau_v$ the **minus** choice is $J_{P'}(\mathrm{JL}(\tau_v),\chi_v,1/2)$. The other nonzero choice there is supercuspidal for supercuspidal $\tau_v$, and the discrete submodule for nontrivially twisted Steinberg. For principal series $\tau_v=\mu\oplus\mu^{-1}$ on the nonsplit group, the plus choice has ordinary parameter $\mu\oplus\mu^{-1}\oplus\chi_v S_{2,D}$ by Proposition 6.3(i). This visibly differs from Arthur evaluation. No use is made of the expected LLC identification in Gan §6.3 for every supercuspidal case.
* Gan p. 93 records the historical dyadic Howe-duality issue. [Gan–Takeda, *A proof of the Howe duality conjecture*, Theorem 1.2, p. 2](https://arxiv.org/pdf/1407.1995#page=2) covers arbitrary residual characteristic for the orthogonal-symplectic pair. In odd dimension the central parity fixes the extension from SO to O for each fixed metaplectic input. Distinctness of the two outputs in a fixed row also follows from their tempered versus non-tempered descriptions.
* [Gan, Theorems 2.7–2.8 and Conclusion 2.9, pp. 96–97](https://cims.nyu.edu/~tschinke/books/eisenstein-final/editor.pdf#page=102) give nonvanishing in dimension five from all local nonvanishings. The relevant GL value is at $3/2$, so no central nonvanishing is needed. On the anisotropic target convergence and cuspidality cause no residual-spectrum ambiguity. Together with §6.5 this proves sufficiency of (2).
* **Exhaustion needs the correct space.** Gan Theorem 6.4 assumes rational rank one and cannot be invoked. By [Definition 3.4, p. 102](https://cims.nyu.edu/~tschinke/books/eisenstein-final/editor.pdf#page=108) an automorphic tensor with this good class is CAP relative to the split Siegel induction. At almost all places it is its spherical quotient, hence is nearly equivalent to the SK packet in [§7, Theorem 7.1, p. 114](https://cims.nyu.edu/~tschinke/books/eisenstein-final/editor.pdf#page=120). The reference abstract packet exists because every local list above is nonempty and the restricted tensor can be formed without imposing (2). Thus it belongs to Gan's smaller $B_{G',SK}$. His theorem for **any** inner form exhausts precisely that subspace by theta lifts. GL uniqueness fixes $(\tau,\chi)$ from the good class. This proves necessity, even though the stronger assertion for every Siegel CAP class is not his Theorem 7.1. [Corollary 7.7, p. 120](https://cims.nyu.edu/~tschinke/books/eisenstein-final/editor.pdf#page=126) bounds the cuspidal multiplicity by one.

This proves the mixed row without assuming an inner local intertwining relation for mixed parameters. It classifies global members of this class, with specified local theta realizations. Equality of a whole conjectural local packet with a distributionally normalized packet beyond the invoked cases is unnecessary.

## 5. Positive families and falsification tests

### 5.1 Moving the nonsplit set

Let $E=\mathbf Q(\zeta_{12})$, $\zeta=e^{2\pi i/12}$, and $c$ be complex conjugation. Over $F$ the extension is unramified at every finite place since $|d_E|=144=d_F^2$. Choose embeddings sending $\zeta$ to $\zeta,\zeta^5$. For $h\ge0$ take an everywhere finite-unramified unitary character of $E$ with angular exponents
$$
                     (a,b)=(14+24h,2).
$$
Indeed $1+\zeta$ has phases $\pi/12,5\pi/12$ and relative norm $2+\sqrt3$. The latter generates the totally positive units of $F$ by the elementary Pell equation. Dividing an arbitrary unit of $E$ by a suitable power leaves a norm-one unit, hence by Kronecker a root of unity in $\mu_{12}$. The congruence $a+5b=0\bmod24$ kills both generators. This allows extension from the archimedean group and finite units across principal ideles and then the finite class group by taking roots. Restriction to $F$ is trivial since the real exponents are even and the ordinary class number is one by Minkowski's bound $\sqrt{12}/2<2$.

Let $T_h$ be quadratic automorphic induction ([Arthur–Clozel, Ch. 3 §6](https://www.math.toronto.edu/arthur/pdf/30.pdf#page=14), or classical dihedral theta series). Conjugation inverts the character, which is distinct from its inverse at infinity. This gives a self-dual cusp with determinant $\omega_{E/F}$ by the induced determinant formula. It is orthogonal since its exterior square is nontrivial. Its length-two class has highest weights $(6+12h,6+12h)$ and $(0,0)$.

At an inert place the two inducing roots are $1,-1$ since the character is trivial on the uniformizer from $F_v$. At a split place $v=ww^c$ the two roots are non-self-dual. Indeed take $w^r=(x)$ and let $\sigma(\zeta)=\zeta^5$. Up to inversion the $r$th power of the value is $(x/cx)^{7+12h}\sigma(x/cx)$, whose $w$-valuation is $(7+12h)r$ plus $0$ or $\pm r$. In particular the value cannot be a root of unity. Thus the exact answer is
$$
       T_h[2]\text{ occurs on }G \quad\Longleftrightarrow\quad
       B\text{ consists entirely of inert places of }E/F.
$$
When admissible there are two choices at every inert place, one at every split place, with the spherical choice required almost everywhere. All tensors occur once. This infinite family even has explicit geometric blocks by induction of the algebraic character's $\ell$-adic avatar ($w=0$).

Take $B$ to be the two places above 11. Since $11\equiv-1\bmod12$, Frobenius acts by complex conjugation, so both places are inert over $F$. With spherical choices away from $B$ there are exactly **four** tensors. Take instead the two places over 13. They split completely since $13\equiv1\bmod12$, and the answer is **zero** at every level. A third admissible set is the pair of unique primes above 2 and 3. The former is inert by adjoining a primitive cube root over residue field $\mathbf F_2$, the latter by adjoining $i$ over $\mathbf F_3$. The count with spherical choices elsewhere is again four.

### 5.2 A unique mixed tensor for every admissible form

Let $\tau$ be the cyclic base change to $F$ of the weight-12 level-one cusp $\Delta$. It remains cuspidal since a self-twist by the quadratic character of $F/\mathbf Q$ is impossible at its ramified primes, where the original cusp is unramified. It is unramified at all finite places even above the discriminant. Take $(\tau\otimes\lambda)[1]\boxplus\lambda[2]$ for arbitrary quadratic or trivial $\lambda$ of $F$. The Waldspurger input is always $\tau$, so every finite sign is $+$, as are the compact signs in (2). Its global root number is $+1$ by the two real factors $(-1)^6$ and unramified finite factors with trivial determinant. There is exactly **one** occurring tensor on every admissible form, of highest weight $(4,0)$ at both real places. Varying $\lambda$ distinguishes infinitely many global classes by their length-two lines. For $\lambda=1$ the finite standard WD monodromy is zero at split places and of rank one at each nonsplit place by Gan 6.3(i).

For an all-level negative control, repeat the character construction of §5.1 with $(23+24h,5)$ instead. Its restriction to $F$ is $\omega_{E/F}$ by the two real signs and class number one. Its induction has determinant one and weights $(24+24h,6)$. With $\chi=1$ all local lists are nonempty singletons, yet the global sign is $(-1)^{12+12h+3}=-1$. No class occurs on any of these forms. In particular a nonzero local theta lift everywhere cannot replace the global Waldspurger condition.

### 5.3 Reproducible checks

The following enumerates local characters before quotienting and the sign equation independently of the displayed counting formulas. These are arithmetic checks of the deductions, not numerical evidence for the trace identities.

~~~python
from itertools import product
from math import prod

def choices(m, bad):
    return [e for e in product((1,-1), repeat=len(m))
            if prod(x**a for x,a in zip(e,m)) == (-1)**bad]

assert [(len(choices(m,0)),len(choices(m,1)))
        for m in [[1],[1,1],[],[2]]] == [(1,1),(2,2),(1,0),(2,0)]
for p,expected in [(11,4),(13,0)]:
    assert sum(x*x%p==3 for x in range(p))==2
    m = [] if p%12==1 else [1,1]
    assert len(choices(m,1))**2 == expected
for h in range(100):
    assert (14+24*h+5*2)%24 == (23+24*h+5*5)%24 == 0
    assert (7+12*h-1)>0
    assert (-1)**(12+12*h+3)==-1
for a,b,root in product(range(5),range(7),[1,-1]):
    actual=sum((-1)**a*prod(x)==root for x in product([1,-1],repeat=b))
    assert actual == (2**(b-1) if b else int((-1)**a==root))
print("all controls passed")
~~~

## 6. Boundary of the result

The dimension-five conclusion covers all regular compact classes because the only potentially mixed nonsplit case is handled by a global theta theorem with the right near-equivalence hypothesis. The proof does not extend that theorem by analogy to higher rank. For instance in dimension seven a determinant-one cusp with a Steinberg localization together with $[4]$ gives both a nontrivial Deligne and a nontrivial Arthur factor at that place. The switch in §2 no longer reduces it to a tempered packet. To use that proof one needs the local pure-inner endoscopic character identities for this mixed parameter at the nonsplit place, including positivity, the actual members and multiplicities. In the notation of Liu–Lo–Shahidi this is the mixed instance of Conjecture 5.1(b), outside Theorem 5.9. Ishimoto 3.14 does not supply it either. This identifies the missing input to this method without making a claim of impossibility.

Finally, none of these occurrence statements counts invariant vectors for an arbitrary parahoric level. Nor do they identify ordinary LLC with Arthur evaluation at every place. The rank-one monodromy in §5.2 already rules out that identification on the stated field.

