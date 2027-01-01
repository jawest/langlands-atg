# Definite SO₅ with finite inner places: a sign repair and two independent multiplicity arguments

Referee note on [FIELD-CUT-ODD-EXTENSION, revision 13bb7ec](https://github.com/jawest/langlands-atg/blob/13bb7ecea86ce2e8f1ca68c26f289fecc8733603/research/reductive-reciprocity/FIELD-CUT-ODD-EXTENSION.md). Page numbers below refer to the linked open texts, using printed pagination for Gan.

**Provisional normalization audit.** The following concerns a specific reading of the linked preprint, not a finding about the journal edition. The proposed repair and its trace-formula hypotheses need independent verification. In particular this is not being counted as an unrestricted inner-form theorem.

## Assessment

The dimension-five automorphic classification in the draft survives, including the counts **four above 11, zero above 13, four at the pair above 2 and 3** with spherical choices elsewhere. These count representations. The zero is independent of level. The Waldspurger sign rule survives, including its exception at untwisted Steinberg. The conclusion uses established stabilization, split classification, tempered inner-form transfer, real Adams–Johnson transfer and low-rank theta results. It requires no unrestricted inner-form Arthur classification, arithmetic tensor curve input or conjectural arithmetic inverse.

There is an apparent sign discrepancy in applying formula (5.2) of the linked Liu–Lo–Shahidi preprint to nonsplit odd orthogonal groups with the rank conventions used below. Even anisotropic $SO_3$ detects it. Their argument **before** the problematic sign simplification suffices. For the single block, one only needs a signed sum of distinct characters with coefficients of absolute value one. Positivity of the actual discrete trace fixes the signs. This also supplies a way to use the restricted higher-rank argument without assuming a local positivity theorem in the disputed normalization. The criticism below concerns [arXiv:2405.17407v2](https://arxiv.org/pdf/2405.17407v2), dated August 2024. I could not inspect the full [journal text](https://doi.org/10.1093/imrn/rnag256) to determine whether the signs were subsequently changed.

## 1. Precise automorphic statement

Let $F=\mathbf Q(\sqrt3)$, and let $G=SO(V)$ be compact at both infinite places, of dimension five for $V$, with nonsplit finite set $B$. Fix the determinant of the split space $\mathbb H^2\perp\langle1\rangle$ by scaling. A compact real space has relative Hasse invariant $-1$, and each bad finite place has relative invariant $-1$ and Witt index one. The product rule and existence theorem for quadratic forms give exactly the finite even sets $B$ (O'Meara, *Introduction to Quadratic Forms*, 72:1). The adjoint group has pure inner twists, and the split isomorphism $SO_5\simeq PGSp_4$ transports these twists. There is no passage through a restriction of cuspidal representations of similitude groups.

Use discrete formal strings of self-dual unitary GL cusps $\pi_i[d_i]$ of total dimension four and type $\mathrm{sign}(\pi_i)=(-1)^{d_i}$, where $+$ means orthogonal. Require regular integral compact infinitesimal character at each real place, i.e. the expanded standard coordinates are $\pm x_1,\pm x_2$ for strictly decreasing positive half-odd integers. The compact highest weight is $(x_1-3/2,x_2-1/2)$. For these parameters the complete list is as follows.

* A symplectic $GL_4$ cusp or two distinct symplectic $GL_2$ cusps of length one. Use Ishimoto's generic global theorem, with the component product equal to the trivial Arthur character. Genericity here refers to strings. Individual members need not be generic.
* A quadratic or trivial $\chi[4]$. There is one spinor-norm character. The single-block proof below gives uniqueness, and the character itself has the stipulated good factors.
* An orthogonal cuspidal $T[2]$ of GL degree two. It occurs exactly if $\det T_v\ne1$ as a **character** at every $v\in B$. The complete local choices are in §4. Every allowed restricted tensor occurs once.
* A determinant-one cuspidal $\tau[1]\boxplus\chi[2]$ of GL degrees two and one. The complete answer is §5, including the global sign equation.

Every occurring tensor has multiplicity one, and all are cuspidal by anisotropy. Distinct parameters here have distinct almost-everywhere standard data. Two separate length-two lines repeat $1/2$ at infinity, and odd lengths need an even GL degree. This excludes the remaining partitions. For a nontrivial quadratic line the character is via the spinor norm, compatible with the quadratic twist of the standard dual representation.

## 2. What global stabilization gives before any local switch

Here and below [Ishimoto](https://arxiv.org/pdf/2301.12143v2) means the open text of [IMRN rnae113](https://doi.org/10.1093/imrn/rnae113). Theorems 3.12 and 3.14(2), p. 22, give the decomposition by near equivalence for arbitrary parameters. Theorem 3.13 is proved there for **generic** parameters. Even the conditional Theorem 7.2, p. 67, asks for both a local intertwining relation and Hypothesis 7.1. Merely filling in character identities and quoting that theorem would leave a gap.

Instead use [Ishimoto §5.1, pp. 50–51](https://arxiv.org/pdf/2301.12143v2#page=50). For fixed almost-everywhere Satake family $c$ and imaginary infinitesimal norm $t$, the stabilized identity is
$$
 I^G_{\mathrm{disc},t,c}(f)=
 \sum_{\mathfrak e}\iota(G,H)\widehat S^H_{\mathrm{disc},t,c}(f^{\mathfrak e}).
 \tag{2.1}
$$
The left side here is the trace with actual spectral multiplicities. There is no proper rational Levi. The right side consists of **split** odd groups or their products, including the quasi-split identity datum. Proposition 5.1 there, recalling [Arthur, Theorem 4.1.2](https://doi.org/10.1090/coll/061), is the stable formula on the split group, not an inner packet expansion.

The real projection in [Taïbi, proof of Theorem 4.0.1, pp. 27–30, especially (10)](https://arxiv.org/pdf/1510.08395#page=28) applies at this stage. His global (8) assumes split finite places and is **not** available as stated. At fixed level and compact real types the spectral traces can be separated by the center of the real enveloping algebra. Its action transfers under the pullback along the endoscopic embedding (p. 29, invoking Mezo Lemma 24 or Waldspurger Corollaire 2.8). One may equally start with (10) and separate the good Hecke characters on the finite spectral sums. Neither operation uses a finite inner packet. The GL coordinates of each cuspidal summand, before expanding the string, are in $d_i/2+\mathbf Z$. A common integral or half-integral twist makes its infinitesimal character algebraic regular. Clozel's purity argument as on Taïbi p. 29 gives bounded real Weil parts. Thus a summand and its contragredient have the same coordinate multiset at a real place. A non-self-dual pair, any repetition, or a wrong parity requiring repetition would violate regularity. The same exclusion holds across endoscopic factors. Consequently all surviving composed parameters are discrete, the connected stable coefficient is one, and the real parameters are Adams–Johnson. This explains why nondiscrete terms in the initial stable formula cause no extra summand.

One also needs separation of the **strings**, not merely their dimensions. The transferred GL support is the multiset of unitary cusps with their real shifts from the strings. Uniqueness follows from GL isobaric support or the parameter separation in Ishimoto §5.1. For each unitary cusp a largest shift $r$ gives a string of length $2r+1$. Remove its whole list and repeat. For $T[2]$, no proper $SO_3\times SO_3$ term can produce the shifted pair $T|\det|^{\pm1/2}$. Each factor would have to carry a whole string. Splitting the two real shifts into two nonunitary cusps of length one is forbidden. This last test is important even for a dihedral T with many reducible localizations.

The identity datum has coefficient one, the global component group modulo center is trivial, the stable epsilon is one and there is no diagram multiplicity. The projected right side for a single block is therefore exactly the product of the stable local distributions transferred to $G_v$. For a compact real place use [Taïbi, §3.1.1, pp. 11–12, equation (5) and Propositions 3.2.5–6, pp. 20–23](https://arxiv.org/pdf/1510.08395#page=21). The compact packet is the single highest weight above, with torus signs $(+,-)$. Indeed the compact real Weyl group is the full one, and restriction to each block multiplies the signs on its positions. The real Kottwitz sign is $(-1)^3=-1$. For an even single string $s_\Psi=-I$, giving another minus, hence coefficient $+1$. At split finite places use Arthur Theorem 2.2.1, with spherical member of trivial character almost everywhere ([Taïbi, Lemma 4.1.1, pp. 35–36](https://arxiv.org/pdf/1406.4247#page=35)).

**Normalization.** Fix one global split pinning, Whittaker datum, pure twist and representative of each block sign in the dual symplectic group. Use the matching equality of stable orbital integrals in [Ishimoto §3.1.2, pp. 11–12, Definition 3.4 and Proposition 3.3](https://arxiv.org/pdf/2301.12143v2#page=11). His product is called the *inverse* of the canonical adelic factor in his reference. It is the factor on the orbital-integral side of his matching convention. One should use (2.1) with that convention throughout, without a second inversion. For the identity lift $s=1$ ordinary untwisted transfer compares stable sums on matching classes, with no nontrivial relative cocycle character. For other lifts the pure-twist correction pairs the invariant with the endoscopic sign. Changing a lift by central minus multiplies the factor by the local inner character (Lemma 3.2), whose global product is one. On odd SO the Whittaker orbit is unique. Taïbi's real refined transfer specializes to the pure twist with trivial auxiliary central subgroup, the same Whittaker factor and the same order-two pairing. Equivalently one can use Taïbi's real factors and split factors in his global product construction, replacing a trivial finite cocycle by the pure one with precisely this pairing. There are no auxiliary characters of an outer automorphism group here. For the argument below at bad places **start with Ishimoto's tempered transfer for those very matching functions**. The Aubert commutation identity is unaffected by scalar normalization of a fixed transfer. This avoids identifying unspecified normalizations of two different nontempered packets.

## 3. Inner Aubert signs and a proof avoiding the disputed step

Write $H$ for an endoscopic group of the split $G^*$ and $J=G_v$ for the local inner group. All endoscopic partitions used globally have $H$ split of the same total rank as $G^*$. Let $e=e(J)=(-1)^{r(J)-r(G^*)}$ at a finite place. Use the operator $D_J$ of [Liu–Lo–Shahidi (LLS), (1.1), §§5.1–5.3](https://arxiv.org/pdf/2405.17407v2#page=12), with
$$
 D_J\pi=b_\pi\widehat\pi,\qquad
 b_\pi=(-1)^{r(J)-\dim A_{M_\pi}},
 \qquad b_*= \beta_{G^*}(\phi_\psi),
$$
where $M_\pi$ is the cuspidal support Levi and the last beta is computed on the **quasi-split** side as specified on p. 12. Put $\phi=\psi^t$, the tempered switch of an anti-tempered $\psi$. Let $S_\phi,S_\psi$ denote stable characters on the split group in this paragraph, and $\mathcal T$ identity-endoscopy transfer to J.

The following three inputs precede the sign issue.

1. [Ishimoto, Theorem 3.11(3)–(4), (3.7), pp. 20–22, as proved by 3.14(1)](https://arxiv.org/pdf/2301.12143v2#page=21) gives $\mathcal T S_\phi=e\sum_\eta\pi_\eta$ with one distinct tempered character for each allowed central restriction, including an empty sum if irrelevant.
2. [Hiraga, Theorem 1.5, p. 1627](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/614729EA2490323F70C9080C4E93B96B/S0010437X04000892a.pdf/on_functoriality_of_zelevinski_involutions.pdf#page=3), restated as LLS Theorem 5.5, gives $D_J\mathcal T=e\mathcal T D_{G^*}$. Hiraga assumes the group and Lie algebra fundamental lemmas, as supplied in the established endoscopic transfer framework. The sign is the difference of **split** ranks, including for identity endoscopy of an inner twist.
3. LLS Proposition 5.6, p. 13, equation (5.1), with its split proof in §8, gives $D_{G^*}S_\phi=b_* S_\psi$. Only the quasi-split assertion is used.

Consequently the exact identity for this transfer is
$$
          \mathcal T S_\psi
       = e b_* D_J\mathcal T S_\phi
       = b_*\sum_\eta b_{\pi_\eta}\widehat{\pi_\eta}.
 \tag{3.1}
$$
Both occurrences of $e$ matter.

**Countercheck on the source.** In [LLS pp. 14–15](https://arxiv.org/pdf/2405.17407v2#page=14), after Lemma 5.7 the first equality has an $e(G)$ already outside $D_G$. Expanding the tempered transfer by Conjecture 5.1(b-2), proved there in the tempered case, introduces a *second* $e(G)$. On this reading the displayed expansion appears to keep just one. Proposition 5.8 and (5.2) would require
$\eta(s_\psi)b_*b_{\pi_\eta}=1$.
With the definitions on pp. 11–12 this fails. Take the compact p-adic inner $SO_3=P D^\times$ and switch the principal tempered $S_{2,D}$ to $S_{2,A}$. There is one character on this form, negative on the center. Thus $\eta(s_\psi)=-1$. The evaluated parameter on $PGL_2$ is toral with $b_*=+1$. The inner group has rank zero so $b_\pi=+1$. Equation (5.2) would identify a negative character with a positive one. The sign required in Proposition 5.8 here is $e=-1$. In §7.2, p. 22, using $r(G)$ for both the quasi-split evaluated beta and the inner supercuspidal beta obscures exactly this distinction. In rank two with distinct quadratic lines times $S_2$, the two allowed inner characters have opposite signs on the two generators, hence value $-1$ on $s_\psi$. Neither is supercuspidal by the initial-block criterion in LLS Theorem 7.2, pp. 21–22. Rank one of J gives $b_\pi=+1$, and $b_*=+1$ since the evaluated parameter is toral. This is the same sign test in the example of interest.

A separate convention trap is the raw Hasse invariant in LLS §§2, 5.2. Use the invariant **relative to the split form** for the central restriction. In dimension five the split Hasse invariant for the chosen determinant is $(-1,-1)_v$, which is $+1$ at all finite places here, even above 2 by local degree two. Over $\mathbf Q_2$ it would be $-1$. Changing a beta sign cannot repair that independent convention issue.

**Why no local conjecture remains for the single block.** Each nonzero summand of (3.1) is an irreducible character with coefficient $+1$ or $-1$. Aubert involution is injective on irreducibles up to its Grothendieck sign. If a local sum is empty the projected trace vanishes. Otherwise expand the product in (2.1). Each distinct tensor occurs with coefficient of absolute value one. At a fixed open compact finite level and real type the left side has finite dimension. The right side also has finite support there, since almost everywhere only the unique spherical member contributes. Irreducibles with nonzero fixed vectors give inequivalent simple modules for the level Hecke algebra. Their traces are linearly independent, by passing to the finite-dimensional image on their direct sum and then its semisimple quotient. The same applies to candidate irreducibles before knowing they are unitary. Hence every coefficient must be a nonnegative integer and so must equal one. Taking a level fixing a vector in any proposed tensor proves actual occurrence. No cancellation between different levels or different local tensors is possible. This uses trace positivity in the sense of representation multiplicities, not pointwise positivity of test functions.

**Restricted higher-rank version.** The same device works whenever the finite hypotheses in the draft hold, with bounded local Weil parts, regular compact real parameters and the stated multiplicity-free split packets. For clarity the required local *relative* coefficient is computable even without Proposition 5.8. For global block signs $s$, write $x$ for their local image, $H$ for the partition group and $b_H=\beta_H(\phi_{\psi_H})$. Apply the same three inputs to the endoscopic transfer for $s$. The tempered coefficient is $e\eta(x)$ and the Hiraga sign is $e$ since H is split of full total rank. Thus the coefficient is $b_H b_{\pi_\eta}\eta(x)$. Dividing by the identity coefficient yields
$$
                  b_H b_*\eta(x)=\epsilon_\psi^{M/MW}(x)\eta(x).
$$
The equality uses only LLS Lemma 5.7 and §§6.2–6.3, pp. 17–20, where the beta computation takes place on the quasi-split side. Directly, splitting the multiplicities of good odd-length types of Weil type $\rho$ between the two factors contributes $(-1)^{m_\rho^- (m_\rho-1)}$ with total $m_\rho$ and minus multiplicity $m_\rho^-$. The even lengths and paired GL parts cancel. This is a character trivial on the total central element, so it preserves the given central restriction. It is trivial for $T[2]$.

For $r$ distinct global blocks, sum over $C=(\mathbf Z/2)^r/\langle(1,\ldots,1)\rangle$. Each partition has weight $2^{1-r}$: the proper stable denominators are $2^{r-2}$, the Tamagawa ratio $1/2$, and for equal ranks the two orders cancel the outer factor. This is [Taïbi, Proposition 2.4.1 and pp. 29–30](https://arxiv.org/pdf/1510.08395#page=29). The stable root factor relative to identity is $\epsilon_\Psi(s)$ by Arthur Lemma 4.4.1. At all other places the local coefficient relative to identity is its usual character on $x$. Changing a lift is immaterial by the global product of central restrictions. Orthogonality gives zero unless the product of the corrected labels is $\epsilon_\Psi$, and otherwise the coefficient is the product of the identity signs, of absolute value one. The preceding trace argument makes it positive. On the generators this is exactly [equation (1) of the draft](https://github.com/jawest/langlands-atg/blob/13bb7ecea86ce2e8f1ca68c26f289fecc8733603/research/reductive-reciprocity/FIELD-CUT-ODD-EXTENSION.md#L40-L58), by Arthur §1.5, (1.5.6) and Theorem 1.5.3. This proves a global selection formula under the indicated local hypotheses. It does not prove unrestricted local positivity for general inner forms. For dimension five only the identity calculation is needed from this argument.

## 4. Orthogonal two-dimensional block and field tests

The real parameter is $I_m$, induction of angular exponent $m\ge2$ even. Two bounded real lines would repeat coordinates. The doubled positive coordinates $m+1,m-1$ give equal highest weight entries $m/2-1$. At finite places the local parameter is orthogonal and bounded. For an independent explanation, an orthogonal GL₂ cusp has nontrivial quadratic determinant and hence a quadratic self-twist by the contragredient identity. By cyclic base change and descent ([Arthur–Clozel, III, Theorem 4.2(b), pp. 202–203 and §6](https://www.claymath.org/library/cw/arthur/pdf/30.pdf#page=218)) it is dihedral. Its inducing character is unitary and inverted by conjugation, since conjugation invariance would contradict cuspidality and the other possibility of two self-inverse inducing characters is excluded by the infinite type. [Jacquet–Langlands, Proposition 12.1, p. 197](https://publications.ias.edu/sites/default/files/Automorphic-forms-on-GL2.pdf#page=203) gives the local inductions. In particular monodromy is zero, and the invariant symmetric form follows globally from conjugate inversion and nontrivial determinant. Equivalently use Arthur Theorems 1.4.1–2 for orthogonal factorization. An irreducible self-dual character times $S_{2,D}$ would be alternating.

Switch to $T_v\boxtimes S_{2,D}$. Each irreducible symplectic type gives one determinant bit on its orthogonal multiplicity space. The image of central minus is the parity vector $z$. Count characters with value $+1$ or $-1$ there according to split or nonsplit form. The actual members are the irreducible Aubert duals of these tempered representations.

| Weil plane | multiplicities | split | nonsplit |
|---|---|---:|---:|
| irreducible orthogonal | 1 | 1 | 1 |
| distinct self-dual lines | 1,1 | 2 | 2 |
| non-self-dual inverse pair | empty | 1 | 0 |
| doubled self-dual line | 2 | 2 | 0 |

In the last row a component survives but $z=0$. An irreducible orthogonal plane of determinant one would factor through a torus. This proves exactly the determinant test. The same argument with the principal $S_4$ gives one local choice per form, as used in §1.

For the draft's family $E=\mathbf Q(\zeta_{12})$ is finite-unramified over F by $144=12^2$. The phases of $1+\zeta_{12}$ are $\pi/12,5\pi/12$, and its relative norm $2+\sqrt3$ generates the totally positive units. The residual norm-one units are roots of unity. Hence the angular exponents $14+24h,2$ kill the units and admit a character trivial on finite units by divisibility of the circle. The base restriction is trivial by the two even signs and ordinary class number one. Quadratic induction gives determinant $\omega_{E/F}$, and compact weights $(6+12h,6+12h),(0,0)$. The arithmetic block is an ordinary algebraic CM induction. At inert places the two Frobenius roots are $1,-1$. At a split place with $w^r=(x)$ the local value to power r, up to inversion, is $(x/cx)^{7+12h}\sigma(x/cx)$, where $\sigma(\zeta)=\zeta^5$. Its order at w has absolute value at least $(6+12h)r$, excluding signs.

Both 11 and 13 split in F. Frobenius in E is complex conjugation at 11 and identity at 13. Thus with the two bad places above 11 one gets $2^2$ choices with spherical factors elsewhere. Above 13 a single bad localization already kills every level. The primes above 2 and 3 are inert by the irreducibility of $X^2+X+1$ over $\mathbf F_2$ and $X^2+1$ over $\mathbf F_3$, respectively. This gives a second four-tensor test. All choices at any further finite set of inert split-group places are independent, subject to sphericality almost everywhere.

## 5. Saito–Kurokawa without mixed inner endoscopy

Use [Gan, *The Saito-Kurokawa space of PGSp₄ and its transfer to inner forms*, pp. 87–123](https://cims.nyu.edu/~tschinke/books/eisenstein-final/editor.pdf#page=93). Work with the normalized discriminant-one space and a global additive character with positive standard components at both real places. Set $\delta=\tau\otimes\chi$. The signs below index the Waldspurger inputs for **δ**. The output is the small theta lift followed by the spinor twist $\chi$, Gan Definition 5.1, p. 105. These choices fix a convention even if one does not identify a Whittaker-normalized mixed inner packet.

| place | allowed Waldspurger signs |
|---|---|
| compact real, weight $k_v\ge4$ even | $+$ |
| finite, $\delta_v$ principal series, either group | $+$ |
| split finite, $\delta_v$ discrete series | $+,-$ |
| nonsplit finite, $\delta_v=\mathrm{St}$ | $-$ |
| nonsplit finite, $\delta_v$ any other discrete series | $+,-$ |

**Local audit.** [Gan, pp. 89–91](https://cims.nyu.edu/~tschinke/books/eisenstein-final/editor.pdf#page=95) specifies the positive real input as holomorphic of lowest weight $(k_v+1)/2$. Only this survives on the compact group by Proposition 6.2, p. 109. The harmonic degree is $(k_v+1)/2-5/2=(k_v-4)/2$, giving compact highest weight $((k_v-4)/2,0)$. Regularity excludes $k_v=2$. The split finite calculation is [Proposition 5.2, p. 106](https://cims.nyu.edu/~tschinke/books/eisenstein-final/editor.pdf#page=112): plus gives $J_P(\tau_v,\chi_v,1/2)$, minus for discrete input gives a tempered member, including the specified nongeneric constituent at Steinberg. The inner calculation is [Propositions 6.1–6.3 and §6.4(a), pp. 109–111](https://cims.nyu.edu/~tschinke/books/eisenstein-final/editor.pdf#page=115). Gan's $+-$ comes from plus and $-+$ from minus. For discrete input minus gives $J_{P'}(\mathrm{JL}(\tau_v),\chi_v,1/2)$. The plus output is supercuspidal for a supercuspidal input, the discrete submodule for a nontrivially twisted Steinberg, and zero for Steinberg itself. Thus a local rule excluding **all** twists of Steinberg is false. The test is performed after twisting the input. For principal series $\tau_v=\mu\oplus\mu^{-1}$ the sole inner output has ordinary parameter $\mu\oplus\mu^{-1}\oplus\chi_v S_{2,D}$ by 6.3(i). The more general identification discussed as an expectation in §6.3 is unnecessary.

**Dyadic check.** Gan states the historical limitation and assumes local Howe duality on p. 93. [Gan–Takeda, Theorem 1.2, p. 2](https://arxiv.org/pdf/1407.1995#page=2) supplies it for the orthogonal–symplectic dual pair in arbitrary residual characteristic. For odd dimension $O(V)=SO(V)\times\{\pm I\}$. In the oscillator action $-I_V$ acts by parity, also given up to a fixed scalar by a lift of central minus on the metaplectic side. A fixed irreducible input therefore singles out one extension to O, and the small output remains irreducible on SO. Injectivity after forgetting parity should not be inferred in general just from O-duality. Here the two possible outputs for fixed data are separated by temperedness in the cited tables. Theorems 2.7–2.8 include the dyadic places among the local integrals. No assumption of an unramified dyadic vector on the inner group is needed.

**Sufficiency.** By Gan Theorems 1.2–1.3, pp. 90–91, a non-elementary cuspidal metaplectic tensor occurs once exactly for
$$
                  \prod_v \epsilon_v=\epsilon(1/2,\delta).
 \tag{5.1}
$$
Use [Gan, Theorems 2.7–2.8 and Conclusion 2.9, pp. 96–97](https://cims.nyu.edu/~tschinke/books/eisenstein-final/editor.pdf#page=102). In dimension five the partial L-value is at $3/2$, with the discriminant twist trivial. It is nonzero, and the nonzero local lifts allow nonzero local factors. Thus the global lift is nonzero, cuspidal on the anisotropic target, and has the stated local components by Howe duality. This gives the sufficiency implicit in Gan §6.5, p. 112. The equation uses no central-value hypothesis. If $a$ finite places force minus and $b$ allow either sign, the answer is $2^{b-1}$ for $b>0$ and otherwise the indicator of $(-1)^a=\epsilon(1/2,\delta)$.

**Necessity and multiplicity.** Theorem 6.4, p. 112, requires rational rank one. It does not apply. Instead:

1. At almost every place the stipulated good standard class fixes the spherical quotient of the split Siegel induction. The induction has the cuspidal Levi data with the specified exponent. Gan §3.10 and Definition 3.4, p. 102, use near equivalence to constituents on the **split** group. Thus a cuspidal representation in the target class is in $A_{G',SK}$.
2. It is in the smaller $B_{G',SK}$ too. Every local abstract list is nonempty, including at infinity. Choose any one allowed sign at each exceptional place and the spherical member almost everywhere. This defines a member of the abstract restricted-product packet independently of (5.1). The two tensors are nearly equivalent. Gan explicitly defines near equivalence on abstract representations on p. 90 and defines $B$ using the union of A-packets on p. 114. Requiring an already occurring reference would make the argument circular.
3. [Gan, Theorem 7.1, p. 114](https://cims.nyu.edu/~tschinke/books/eisenstein-final/editor.pdf#page=120) identifies this subspace with the cuspidal projection of the theta spaces for **any** inner form. The proof's pole test can be checked directly: after removing the spinor twist the partial standard L-function is
$$
        \zeta^S(s+1/2)\zeta^S(s-1/2)L^S(s,\delta).
$$
It has a pole at $3/2$. In Proposition 7.5, p. 119, $4s-3/2$ takes this value at $s=3/4$, and the zeta denominators are regular and nonzero there. Lemma 7.6, p. 120, uses a section on the open orbit with nonzero matrix-coefficient integral and archimedean approximation. This route does not require a rational Siegel unipotent in $G'$. The shifted lines recover $\chi$ and the remaining cusp recovers $\tau$, so (5.1) is necessary for this very pair.
4. [Corollary 7.7, p. 120](https://cims.nyu.edu/~tschinke/books/eisenstein-final/editor.pdf#page=126) bounds cuspidal multiplicity by one. The signs yielding distinct outputs were checked above. This closes the classification on this near-equivalence class, without a claim about arbitrary Siegel CAP representations.

**Controls for §5.2 of the draft.** Quadratic base change of the weight-12 level-one cusp remains cuspidal by the self-twist criterion (the would-be twisting character ramifies at 2 and 3), and is locally unramified even at the ramified base primes by restriction of the unramified Weil parameter. See [Arthur–Clozel, III, Theorems 4.2 and 5.1, pp. 202–203 and 212](https://www.claymath.org/library/cw/arthur/pdf/30.pdf#page=228). The input δ stays this same base change when both blocks are twisted by the same quadratic character. Its real signs are $(-1)^6$ twice, and its finite factors have root number one by determinant one. Every allowed sign is plus. The resulting unique tensor on every form has weights $(4,0)$. For trivial twist, monodromy is rank one precisely at the nonsplit finite places.

For the negative control the angular pair $23+24h,5$ has sum with multiplier five equal to $48+24h$. Its base restriction is $\omega_{E/F}$ by the odd signs and ordinary class number one, so its induction has determinant one. The finite inputs are unramified principal series and the compact signs forced plus. The weights $24+24h,6$ give global sign $(-1)^{12+12h+3}=-1$. No member occurs even at arbitrary finite level. In particular global nonvanishing cannot be inferred by reading only the local theta table.

## 6. Small independent checks and limits

The following tests include the failed sign identity and the fixed and free sign counts. They do not certify stabilization or any theta theorem.

~~~python
from itertools import product
from math import prod
def allowed(m,bad):
    return [e for e in product([1,-1],repeat=len(m))
            if prod(x**d for x,d in zip(e,m))==(-1)**bad]
assert [(len(allowed(m,0)),len(allowed(m,1)))
        for m in [(1,),(1,1),(),(2,)]]==[(1,1),(2,2),(1,0),(2,0)]
for p in [11,13]:
    assert len([x for x in range(p) if x*x%p==3])==2
    inert=pow(p-1,(p-1)//2,p)==p-1
    assert len(allowed((1,1) if inert else (),1))**2=={11:4,13:0}[p]
assert all((x*x+x+1)%2 for x in range(2))
assert all((x*x+1)%3 for x in range(3))
# Nonsplit SO3 principal and SO5 distinct quadratic tests
for m in [(1,),(1,1)]:
    for eta in allowed(m,1):
        e,beta_star,beta_pi=-1,1,1
        assert prod(eta)*beta_star*beta_pi==e
        assert e*prod(eta)==beta_star*beta_pi==1
for a,b,r in product(range(5),range(8),[1,-1]):
    n=sum((-1)**a*prod(e)==r for e in product([1,-1],repeat=b))
    assert n==(2**(b-1) if b else int((-1)**a==r))
print("all sign and field checks passed")
~~~

The remaining source question in the proposed citation chain concerns the inner sign between LLS Lemma 5.7 and Proposition 5.8 in the linked version. Formula (3.1) and global coefficient comparison remove that dependence. The proposed dimension-five argument does not use an absolute inner sign for the disputed transfer. In higher rank the same argument still needs actual transfer identities at nonsplit places with both Deligne and Arthur factors active. There is no general theta replacement here. A converse starting with arbitrary geometric GL blocks would separately need arithmetic reciprocity and the appropriate pairing tests. Neither follows from this automorphic proof.
