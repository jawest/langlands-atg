# Orienting several even strings on definite unitary groups

## A local test on both Hermitian spaces and a quadratic duplication argument

**Conditional review draft.** This note audits [Real signatures and the absolute finite sign, §§1–6](https://github.com/jawest/langlands-atg/blob/c5598bc42b6d4625c8727e0fb57f762fedd3b912/research/reductive-reciprocity/FIELD-CUT-REAL-SIGN-REFEREE.md). The product sign survives. I give three further arguments.

* A doubled oscillator checks that an abstract inverse at a nonsplit finite place agrees with the **unitary** low-rank inverse, even allowing twists.
* Quadratic base change makes each individual finite inverse occur on a definite group. This gives independence of the underlying sets for globally available auxiliary choices, including on the negative space.
* A rectangular multiset of negative cuspidal exponents in an ordinary Jacquet module detects the ratio between two consecutive signs on a given cuspidal line, with a fixed initial sign. This last result uses an additional tempered derivative theorem, explicitly separated below. It gives individual labels without computing an oscillator lift or assuming an inner-form character identity.

### 1. Data and conclusions

Let $E/F$ be CM over totally real, with quadratic character $\omega$. Take distinct pairs $(\Pi_i,d_i)$ of unitary conjugate-orthogonal cuspidals on $\mathrm{GL}_{m_i}(\mathbf A_E)$ and positive **even** integers. Put $N=\sum m_i d_i=2k$. The bare finite parameters are bounded with zero Deligne operator at every place. At each infinity take characters $(z/|z|)^{2a_{it}}$ with integral centers. Require the multiset
$$
 H=\coprod_{i,t}\{a_{it}+(d_i-1)/2-j:0\le j<d_i\}
$$
to have no repetitions. Use untwisted standard base change for $\psi=\boxplus\Pi_i[d_i]$. Fix the compatible data of [Chen–Zou (CZ), §§3.1–3.5](https://ems.press/content/serial-article-files/51452?nt=1#page=13), lower Hermitian, upper quasi-split skew-Hermitian of dimension $M=2r+1$, $r>N$, $L=M-N$, $\chi_V=1,\ \chi_W=\mu$ unitary extending $\omega$. Write
$$
 \Psi=\boxplus_i(\Pi_i\mu^{-1})[d_i]\boxplus 1[L].
$$
At each infinity require the shifted centers $a_{it}-u$ to have a common sign and absolute values greater than $3M$, with $2u$ the angular exponent of $\mu$. Such choices follow by unitary character extension on idèle classes and large odd powers. Indeed the base image is closed by compactness on norm-one classes and squaring on moduli, and all angular exponents are odd. The twist reverses bare parity. Both parameters are elliptic with trivial epsilon character by the pairwise minimum formula, since every off-diagonal minimum is even and conjugate-dual Rankin root numbers square to one.

At a nonsplit finite $v$, let $A_v$ have one binary coordinate for each distinct good summand $(\rho,d)$ of the lower parameter, with $\rho$ irreducible conjugate-orthogonal, identified via local GL with a unitary supercuspidal. Bad parity summands in symplectic multiplicity spaces and nonselfdual pairs have no coordinate. Let $B_v$ have rows indexed by $i$ and columns by these coordinates, recording multiplicities in block $i$ modulo two. Write $z_v=B_v^t\mathbf1$. These formulas follow by taking determinants of the block flips on orthogonal multiplicity spaces. The upper reduced group is
$$
 (A_v\oplus\mathbf F_2 e_L)/\langle z_v+e_L\rangle\simeq A_v
$$
by twisting old rows by $\mu^{-1}$. Write $x_v$ for the bits of the upper character on those rows, with $1$ meaning minus. Then:

1. Each $x_v$ occurs exactly once upstairs. Its untwisted inverse exists and is unitary on the space of relative sign
$$
 \omega_v((-1)^k\det V_v)=(-1)^{z_v^t x_v}.
$$
The positive set downstairs is the quasi-split packet. If $z_v=0$ the negative set is empty. At split places use the sole evaluated GL member and zero contribution.
2. For definite $V$ take compact weight $H-\rho_N$ in decreasing order, $\rho_N(j)=(N+1)/2-j$, and finite inverses on the prescribed spaces with spherical reference almost everywhere. The exact multiplicity in this near-equivalence class is one or zero according as
$$
 \sum_{v<\infty} B_v x_v=t,\qquad t_i=[F:\mathbf Q]\,m_i d_i/2\pmod2                         \tag{1}
$$
holds or fails. The class is determined by the unramified standard support $\boxplus_{i,j}\Pi_i|\det|^{(d_i-1)/2-j}$, with $0\le j<d_i$. All discrete members here are cuspidal.
3. The local sets are independent as in §5. With the extra input in §6 the individual $x_v$ are intrinsic on these sets, and equal the lower quasi-split labels where applicable. A sign computation alone is **not** a test for membership among arbitrary irreducibles.

### 2. Inputs and status

Use [Mok, Theorems 2.5.1–2, 2.5.4 and 3.2.1](https://arxiv.org/pdf/1206.0882#page=32) for the two quasi-split classifications, including the nongeneric discrete formula and compatible twisted and endoscopic identities, and [Proposition 8.4.1](https://arxiv.org/pdf/1206.0882#page=240) with its hypothesis for evaluated inclusion and label pullback. We retain the upstream qualifications of [CZ, pp. 4771–72](https://ems.press/content/serial-article-files/51452?nt=1#page=3). These are dependencies of the assertions, not an independent verification of stabilization or intertwining relations. For finite quasi-split anti-tempered packets use [Liu–Lo–Shahidi, Theorems 5.3 and 5.9, (5.2)](https://arxiv.org/pdf/2405.17407#page=15), [journal record](https://doi.org/10.1093/imrn/rnag256). Positive Aubert duality of the tempered swap gives distinct irreducibles, one per reduced character, with corrected labels. Matching normalized stable distributions and their endoscopic transforms for every component element identifies the labeled distributions by Fourier inversion. Only the count is needed through §5.

Use [Li, Theorems 4.7–8](https://numdam.org/item/CM_1989__71_1_29_0.pdf#page=17) and CZ §3.2 for the local low-rank parametrization. Use the global rank criterion and coherent abstract factorization exactly as stated on [CZ p. 4783](https://ems.press/content/serial-article-files/51452?nt=1#page=15), citing Li's Lemma 3.2 and [Proposition 5.7](https://doi.org/10.1353/ajm.1997.0017), and CZ Theorem 3.1 for multiplicities. The word “abstract” there should not by itself discharge a unitarity hypothesis. Nor do we use the discreteness conclusion of CZ Corollary 5.2 for arbitrary isotropic lower groups. The published generic comparison in CZ §§6–7 does not identify the present nongeneric finite labels. Compare the much broader non-Archimedean [Chen–Zou preprint, Theorem 2.8](https://arxiv.org/pdf/2104.12354#page=13) on varying the upper group and on quasi-split comparison. It is unnecessary here. No arithmetic reciprocity conjecture is used.

### 3. Real correction, coherence and an inverse check

At each upper real place of signature $(R,S)$, with $\{R,S\}=\{r+1,r\}$, assign $q_{it}\in[0,d_i]$ integral negatives in the old intervals, $Q=\sum q_{it}$. The long interval takes $(R-N+Q,S-Q)$. Both entries are nonnegative even at the endpoints of the range. For an interval of length $d$, shifted center $a$, preceding size $j$ and negative count $q$, the inducing determinant power is $a+(d-M)/2+j$ by subtraction of $\rho_M$. The label is $(-1)^{dj+q+\binom d2}$ by [Mœglin–Renard, (1.3)–(1.4), Theorem 1.1](https://arxiv.org/pdf/1804.06121#page=4), with [Ichino §5.3.2](https://arxiv.org/pdf/2002.09148#page=14) for the correction. The expanded intervals are disjoint and ordered in a common lattice, giving good range. Thus the old bits are
$$
 c_i=m_i d_i/2+\sum_t q_{it}\pmod2.
$$
The long bit is forced by the scalar. One real place corrects any finite vector by choosing one count per index in $\{0,1\}$ and setting the others to zero. This varies the real representation. It gives no such freedom at a prescribed compact type.

For an untwisted lower preimage of signature $(p,q)$ one has $\{p,q\}=\{N-Q,Q\}$. Indeed the bottom compact type of [Vogan–Zuckerman, (5.2), Theorem 5.3](https://www.numdam.org/article/CM_1984__53_1_51_0.pdf#page=25) adds later minus earlier opposite-side counts to the inducing weights. The correction is at most $r+1$ in absolute value and the offset from the center at most $M/2$. Thus $N-Q,Q$ entries on the two sides exceed $N/2$ in the same direction in absolute value. In the polynomial oscillator the vacuum shifts have size $|p-q|/2$ since $\chi_V=1$. The two sides have respectively $p,q$ standard columns and $q,p$ dual columns, up to simultaneous reversal by conventions (compare [Ichino, Lemma 7.8](https://arxiv.org/pdf/2002.09148#page=35)). Cauchy decomposition bounds the number of positive rows by the standard columns, and tensoring by dual vectors only subtracts boxes. Dualize for negative rows. Compact projection and density pass the bound to quotients. Addition forces equality, so the relative sign is $(-1)^{k+Q}$. This proves only a total sign.

For a compact lower member refine to tempered singletons and use [CZ Theorems 6.2–3, diagram (6.2)](https://ems.press/content/serial-article-files/51452?nt=1#page=28). The singleton signs alternate in each interval by [Ichino §5.3.1](https://arxiv.org/pdf/2002.09148#page=13), forcing a constant side there. Equal inducing powers on that compact subinterval allow merging by compact Borel–Weil and induction in stages. Hence each interval contributes $d/2$ modulo two on either definite presentation. Conversely a compact competitor is tempered, so subtraction of the long interval from the lifted infinitesimal multiset and restoration of the shift recovers $H$.

To obtain a reference use the hyperbolic lower group, evaluated finite choices (paired nonzero exponents give trivial ordinary component groups), and balanced real counts $d_i/2$ in each interval. All bits vanish. Mok supplies a discrete tensor. CZ Theorem 3.1 lifts it discretely to $\Psi$ by [CZ (4.2)–(4.3)](https://ems.press/content/serial-article-files/51452?nt=1#page=21) and [Jacquet–Shalika II §4.2](https://www.math.columbia.edu/~hj/On%20Euler%20products%20II.pdf#page=31). For each unitary cusp strip off the string with largest shift recursively. Now globalize any upper finite tuple by one real correction. An unchanged good inert place gives rank $N$, hence coherent inverse space and abstract inverse up to an automorphic upper character. At almost all split places the unramified lift contains the long eigenvalue $\nu^{(L-1)/2}$, $\nu=|\cdot|_E$, isolated in absolute value in the target by boundedness and $L>N$. A unitary unramified twist fixes that eigenvalue. At good nonsplit places hyperspecial determinant surjects onto the compact norm-one group. Thus the character, which factors through determinant by generation of the isotropic special group by root groups, is trivial almost everywhere. Pullback by $x/\bar x$, GL(1) uniqueness and Hilbert 90 kill it globally. This is the unramified step of [CZ Corollary 5.2](https://ems.press/content/serial-article-files/51452?nt=1#page=23).

**Doubled oscillator check.** At a finite nonsplit place suppose the same rank-$N$ unitary $\sigma$ is an abstract untwisted lift from $V_1$ and a unitary lift from $V_2$ times a character. Pair the first quotient with the complex conjugate of the second untwisted quotient using the invariant Hilbert pairing on $\sigma$. Taking nonzero functionals on the lower factors gives a nonzero map to a character $\eta\circ\det$ of the upper group from the oscillator for $V_1\oplus(-V_2)$. Indeed the Schwartz models tensor under orthogonal sum, conjugation negates the form and inverts the upper splitting character, and both upper splittings here use $1$. Equivalently check on the upper Siegel Levi, where the splitting factors multiply, and on unipotents, where the quadratic forms add. The sign of the twist in $\eta$ is immaterial.

Take the normalized Jacquet module for an isotropic upper $r$-plane. On $\mathrm{GL}_r$ the target is $\eta(g/\bar g)\nu^{-(M-r)/2}$ in determinant notation (the radical has $r(M-2r)$ coordinates over $E$ and a Hermitian matrix part of modulus $\nu^r$ on the determinant). In [Atobe–Gan, Lemma 5.1](https://arxiv.org/pdf/1602.01299#page=15) a contributing layer $j$ requires an isotropic $j$-plane in the doubled lower space. Thus $j\le N<r$. Set $b=r-j$. The first $\mathrm{GL}_b$ character must agree by [second adjointness, Theorem 6.3(b)](https://arxiv.org/pdf/1112.6340#page=23) with the opposite normalized Jacquet character of the target:
$$
 \nu^{(2N-M+b)/2}=(\eta\circ(x\mapsto x/\bar x))\,\nu^{-(M-r)/2+j/2}.
$$
Here and below a map out of a filtration restricts nontrivially on its last nonzero layer, and the other variable can be forgotten in a compact induction model on the flag variety. Absolute values force $j=N$, then Hilbert 90 forces $\eta=1$. The doubled space is split, so cancellation identifies the two lower spaces. Local Howe uniqueness gives the same inverse, in particular unitary. This also checks why strict $r>N$ matters. At split places the reference and local injectivity suffice, with opposite factors contragredient as in [CZ Remark 6.4(2)](https://ems.press/content/serial-article-files/51452?nt=1#page=29).

### 4. A transfer lemma for cuspidal support

For an irreducible local representation $\tau$ let $J_b(\tau)$ be the set of multisets of supercuspidal supports on the GL factor in its normalized $b$-plane Jacquet module, empty beyond the Witt index. Use actual twists, not inertial equivalence. For a paired upper $\sigma$ and lower $\pi$ and any multiset $D$ of total degree $b$ with real exponents in $\frac12+\mathbf Z$,
$$
                  D\in J_b(\sigma)\quad\Longleftrightarrow\quad
                  \mu D\in J_b(\pi).                                    \tag{2}
$$

Here is a proof including the direction of the twist. The Bernstein center separates supercuspidal supports on GL. In a finite length Jacquet module the generalized eigenspace for a given support splits off, so some irreducible quotient has that support. By Frobenius this gives an embedding of $\sigma$ into normalized induction with GL irreducible $T$ of support $D$. Compose with the oscillator quotient onto $\sigma\boxtimes\pi$. For any layer $j<b$ of the upper Jacquet filtration, put $a=b-j$. The forced first character $\nu^{(a-L)/2}$ has exponents
$$
                 (a-L)/2+(a-1)/2-l,\quad 0\le l<a,
$$
all integral. Second adjointness and the geometric lemma exclude this layer since Jacquet supports of $T$ partition its half-integral support. Thus the map restricts nontrivially to the open layer and a lower $b$-plane exists.

Apply second adjointness now in the lower variable of this layer. On the two GL factors the source is the regular Schwartz space with action
$$
       f(x)\longmapsto\mu(\det h)f(g^{-1}x\bar h).
$$
Taking upper GL coinvariants against $T^\vee$ leaves $\mu(T^\vee)^c$ on the lower GL, where $c$ denotes conjugation. Indeed integrate $f(x)T^\vee(x^{-1})v$ against Haar measure. This identifies the coinvariants by translation, or by writing compactly supported functions as sums on cosets fixing the vectors. Pairing with $T^\vee$ on the target gives a nonzero map into the opposite lower Jacquet module with residual factors retained. Weyl transport to the standard parabolic conjugate-dualizes the GL factor, leaving $\mu T$. Only occurrence as a constituent is asserted. Reversing the roles changes the obstructing determinant exponent to $(a+L)/2$ with unitary splitting twist, again integral on support. The regular action now has $\mu$ on $g$, so removal of that twist gives the reverse implication. This proves (2) without identifying a socle with a quotient or permuting linked cuspidals.

For the absolute space test, reciprocity applied to the coherent inverse and the real computation gives
$$
 \prod_{v<\infty}\omega_v((-1)^k\det V_v)=\prod_{v<\infty}(-1)^{z_v^tx_v}.
$$
As every finite tuple works upstairs, varying one factor gives equality locally up to a constant. For the evaluated upper member the ordinary reduced group is trivial (only the central line of the long interval survives before quotient), hence $x_v=0$. Dualizing the ordinary Langlands quotient gives a negative embedding. Move all old negative factors to the front across the integral long factors, keeping order within each class. Zero bare monodromy gives products of supercuspidals, and the crossings are unlinked by [Zelevinsky Theorem 4.2](https://www.numdam.org/article/ASENS_1980_4_13_2_165_0.pdf#page=20). The front GL degree is $k$ and its support half-integral, even if its induction is reducible. Frobenius and (2) give lower Witt index $k$, fixing the constant.

Every positive-space lower packet member globalizes on the hyperbolic group. Its vector has even sum, so start balanced at infinity, pair the minus indices and at one real place move one count up and the other down in each pair. This stays within bounds and preserves signature. Lifting gives inclusion in the positive inverses. Equality follows from the common count $|A_v|/|\langle z_v\rangle|$ and injectivity. On the negative space the remaining members are actual inverses by §3, with no claim of an ordinary inner Arthur classification. Finally for definite lower tensors the CZ inequalities give
$$
 m_{\rm disc}(\pi)\le m_{\rm disc}(\theta^{\rm abs}\pi)
 \le m(\theta^{\rm abs}\pi)\le m(\pi)=m_{\rm disc}(\pi)
$$
by anisotropy. The compact calculation and Mok give (1), and every competitor lifts to $\Psi$ by the same good support argument. This proves the first two conclusions.

### 5. Independence by duplicating a place

Fix any finite nonsplit $v$ and two globally admissible sets of auxiliary choices as in §1 for the same lower data. Choose a totally real quadratic $F'/F$ split at $v$ and ramified at a fresh odd prime split in $E$ where all the cusps are unramified. Weak approximation gives a totally positive square class with these properties. Put $E'=EF'$. Use [Arthur–Clozel, Chapter III, Theorems 4.2 and 5.1](https://press.princeton.edu/books/ebook/9781400882403/simple-algebras-base-change-and-the-advanced-theory-of-the-trace-0) for cyclic GL base change, cuspidality, fibers and local compatibility. The quadratic twist ramifies at the fresh place, so cannot stabilize a cusp or identify two of our unramified cusps. The lifted pairs remain distinct and cuspidal. Local restriction preserves boundedness and zero monodromy. Conjugate self-duality persists, and the sign is forced by any real localization via [Mok Theorems 2.4.2, 2.4.10 and 2.5.4](https://arxiv.org/pdf/1206.0882#page=22). Distinct even angular characters each occur once and each has positive sign, impossible in a negative form. Both choices pull back by norms for the characters and trace for additive data, with the same real gaps and unchanged data at the two copies of $v$.

Take any inverse for choice one and use it at **both** places above $v$. Use evaluated positive inverses everywhere else finite, with positive compact spaces at infinity. Such a Hermitian space exists by the determinant product rule and local-global classification (equivalently prescribe the determinant norm classes by quadratic idelic reciprocity and use a diagonal form with positive entries at infinity). The two finite bits cancel and the new degree is even. Hence the tensor occurs by (1). Apply necessity of (1) with choice two to this same automorphic representation. The original local inverse belongs to the second set. Interchange choices. This argument works even if no definite realization was possible with the original finite spaces. It proves set independence, not a comparison of labels by canceling two equal bits. It does not assert globalization of arbitrary unrelated changes of local conventions.

### 6. Individual signs from the lower representation

**Additional input.** Use [Atobe–Gan–Ichino–Kaletha–Mínguez–Shin (AGIKMS), Hypothesis C.0.1 and Theorem C.4.3](https://arxiv.org/pdf/2410.13504#page=174), with tempered ECR1 and ECR2 in the required quasi-split ranks, and [Corollary 4.4.5 and Theorem 5.4.1](https://arxiv.org/pdf/2410.13504#page=102) in the same normalization. This is a preprint-dependent refinement. The correction under positive Aubert duality on each **even** row is $+1$ even when an odd row is also present. For the Jacquet identity one can also use their [Theorem B.2.3(5)](https://arxiv.org/pdf/2410.13504#page=159) by adjunction. Positive duality exchanges standard and opposite Jacquet modules, since it is an involutive equivalence exchanging the corresponding inductions. GL duality preserves cuspidal support. Transport of the opposite parabolic therefore negates real exponents and conjugate-dualizes bare cuspidals. No derivative theorem for a negative inner group is used.

Fix a good lower $\rho$ of degree $f$. List the lengths present on that exact line as $2h_1<\cdots<2h_s$, with multiplicities $m_j'$ and $h_0=0$. Start $x_0=0$. For each $j$, form
$$
 D_j=\coprod_{a=h_{j-1}+1}^{h_j}m_j'\{\rho\nu^{-(a-1/2)}\},
 \qquad b_j=fm_j'(h_j-h_{j-1}).
$$
Then the bit on $(\rho,2h_j)$ is
$$
             \boxed{x_j=x_{j-1}+\mathbf1_{D_j\notin J_{b_j}(\pi)}\pmod2.}      \tag{3}
$$
Test each rectangle on the **original** representation. This requires only finitely many Jacquet modules and their GL central supports once membership and the bare data are known.

**Proof.** By (2) and Aubert duality test the positive rectangle on the tempered upper swap with $\rho'=\rho\mu^{-1}$. The long row has odd length and cannot be a competing half-integral start. Put $h=h_j,\ l=h_{j-1}+1,\ m=m_j'$. Among the exponents $a-1/2$ of this rectangle only the top can start a cuspidal Jacquet word, by the absence assertion of C.4.3.

To see why unordered support suffices, take any GL constituent with this rectangle. By GL Langlands classification in submodule form it embeds into a product of essentially square-integrable segments in increasing order of centers (dualize the standard quotient). Each segment embeds in descending cuspidal order. If a segment fails to cover the full interval, equal multiplicities at every column imply that some segment contains the bottom but misses the top. Indeed otherwise the $m$ segments at the bottom exhaust every column. Such a short bottom segment has smaller center than every segment reaching the top. The first segment of the embedding must therefore start below the top. Frobenius and exact Jacquet transitivity contradict the preceding absence assertion. Thus all segments are full. Their equal-segment induction is irreducible and the geometric lemma gives the word with $m$ top entries, then $m$ second entries, and so on. Conversely this word implies the rectangle by transitivity. This argument avoids assuming arbitrary derivative orders commute.

Apply C.4.3 at each step to the full multiplicity $m$. Across a gap the derivative lowers all copies by two and carries their sign along by the component quotient. At the last step it merges with the previous length precisely for equal signs, or deletes length two precisely for positive sign if there is no predecessor. Hence the word exists exactly for equal successive bits, as asserted. The same proof directly on the hyperbolic lower packet identifies its usual bits. On the negative space (3) computes the upstairs labels intrinsically. In particular varying the allowed splitting character cannot permute them. The formula concerns full Arthur rows, not the generally smaller component group of an evaluated ordinary parameter.

### 7. Finite solvability and a two-real-place test

Given prescribed choices subtract their vectors from $t$. Include in a finite list every remaining bad place and every negative space. At each free listed place use the affine image $B_v\{x:z_v^tx=\delta_v\}$, with $\delta_v$ the required relative bit. Use zero for split places. Outside the list allow one further good inert place if unrestricted variation is desired. Indeed at such a place unitary unramified bare characters pair with inverses, and the only good selfdual line is the trivial character. The line of value $-1$ has opposite parity and even multiplicity. Thus for each length $d$ the projected column is $(\mathbf1_{d_i=d}m_i\bmod2)_i$. Zero columns may be discarded. Every fresh place contributes the same subspace of even-total vectors in the span of these columns, and one suffices by Chebotarev. Affine elimination against the residual target is necessary and sufficient. The same test with only allowed columns handles restricted variation. It decides occurrence of tensors, without a claim on dimensions of fixed vectors.

Take $F=\mathbf Q(\sqrt3)$, $E=F(i)=\mathbf Q(\zeta_{12})$. The extension is unramified at finite places by $|D_E|=144=D_F^2$. There are two primes above 59 in $F$ since $59\equiv-1\bmod12$, both inert in $E$. Take two doubles of characters, $1$ and $\xi$. Construct $\xi$ on the image $y=x/\bar x$ with real exponents $(4,4)$ on the two circles using the embeddings fixing $i$, and on each of the two integral norm-one groups at 59 use a residue character of order five. Use trivial characters on other finite integral groups. These prescriptions kill rational norm-one units: these are $\mu_{12}$ by Kronecker, the two embeddings act by $1,5$ on $\zeta_{12}$ and $4(1+5)=24$, while order five kills $\mu_{12}$. Thus extend to a character of the norm-one idèle class group by compact subgroup character extension, then pull back by $x/\bar x$. The prescribed subgroup modulo units is compact and the rational intersection is exactly those units. Local Hilbert 90 on units gives nontrivial restriction at both 59 places. The resulting conjugate-orthogonal character is trivial on base idèles. Its centers are $4,4$, so the compact weights are $(3,3,1,1)$ at both places by subtraction from $(9,7,1,-1)/2$.

Choose negative spaces at both 59 places, positive elsewhere finite and compact at both real places. Reciprocity holds. Each negative place has two distinct rows and $z=(1,1)$, so the only possibilities are $10,01$. They are actual inverse representations by §§3–4. Test (3) on the two GL(1) supports at exponent $-1/2$ to distinguish them under §6. At each other nonsplit place the two lines coincide by unramifiedness and compactness of the norm-one group. A flip there contributes $11$ on the positive space. With evaluated choices elsewhere, $t=00$ forces the **same** index at the two negative places. With one extra flip it forces opposite indices. Both alternatives satisfy the total determinant rule. Replacing 4 by any positive multiple of 4 preserves the example with adjusted compact type. This also shows why duplicating an unknown bit does not identify its name.

For a second control take one line with lengths $2,6$ of multiplicity one. On a negative space the two bits differ. The length-six test fails even though the first derivative at $5/2$ upstairs on the tempered swap always succeeds. It is the second step at $3/2$ that fails. On a single good row of multiplicity one filling the entire parameter, the required GL degree on the negative space exceeds its Witt index by one, forcing the negative label. Both checks would fail for a rule using just the largest exponent without traversing gaps.

### 8. Reproducible controls

The following Python checks test the exponents, real correction, rectangular argument for small multisets of segments and two-prime rule. They do not verify any classification input.

~~~python
from itertools import product, combinations_with_replacement
for k in range(1,13):
    for r in range(2*k+1,2*k+6):
        M = 2*r+1
        N = 2*k
        L = M-N
        assert [j for j in range(N+1)
                if 2*N-M+r-j == -(M-r)+j] == [N]
        for b in range(1,r+1):
            assert all((b+s*L+b-1-2*i)%2 == 0
                       for i in range(b) for s in (-1,1))
for ds in product([2,4,6],repeat=4):
    for x in product(range(2),repeat=4):
        q = [(d//2+a)%2 for d,a in zip(ds,x)]
        assert all(0 <= a <= d for a,d in zip(q,ds))
        if sum(x)%2 == 0:
            y = [d//2 for d in ds]
            for j,i in enumerate(i for i,a in enumerate(x) if a):
                y[i] += (-1)**j
            assert sum(y)*2 == sum(ds)
            assert [(a+d//2)%2 for a,d in zip(y,ds)] == list(x)
for h in range(1,5):
    seg = [(i,j) for i in range(1,h+1) for j in range(i,h+1)]
    for n in range(1,2*h+1):
        for C in combinations_with_replacement(seg,n):
            if len({sum(i<=a<=j for i,j in C) for a in range(1,h+1)})!=1:
                continue
            if set(C)!={(1,h)}:
                assert all(j<h for i,j in C if i+j==min(map(sum,C)))
assert {i for i in range(59) if i*i%59==3} and 59%4==3
assert 60%5==0 and 24%12==0
for a,b,e in product((1,2),(1,2),(0,3)):
    assert ((a^b^e)==0) == ((a==b)==(e==0))
print("all controls passed")
~~~

The sharp boundaries here are the coherent global low-rank input, the quasi-split character and multiplicity formulas, and, separately, the tempered derivative theorem for the intrinsic test. Odd lengths can mix with the integral support of the added block. Nonzero bare Deligne operators can destroy both the anti-tempered count and half-integral separation. Neither extension follows from this proof.
