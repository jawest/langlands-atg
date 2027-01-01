# Real signatures and the absolute finite sign for stable unitary lifts

## A referee report and a theorem for several even strings

I find no counterexample to the central sign or the occurrence assertion in [U4-MULTI-EXCEPTION, §§1–5, revision eae3612](https://github.com/jawest/langlands-atg/blob/eae361270ae2673c6c6d55acaa39a2b344c0e62b/research/reductive-reciprocity/FIELD-CUT-U4-MULTI-EXCEPTION.md) on its stated classification inputs. Two useful strengthenings are available. One can globalize **every** finite upper member by correcting the individual global bits at one real place. In Kudla's filtration the obstructing factors have integral cuspidal exponents, while the entire old negative part has strictly half-integral exponents. These observations allow arbitrary even string lengths and any number of blocks. They also determine the finite theta sets on the other pure spaces.

The proof uses the published quasi-split results with their dependencies as specified in §2. In particular it does not use a general identification of nongeneric theta packets with Arthur packets, an inner-form Arthur conjecture, an arithmetic reciprocity conjecture, or any December manuscript. We distinguish the numerical sign, the underlying sets of representations, and the characters on individual summands.

## 1. Statement

Let $E/F$ be CM over totally real, with quadratic character $\omega$. Put
$$
 \psi=\boxplus_{i=1}^h\Pi_i[d_i],\qquad
 d_i\in 2\mathbf Z_{>0},\quad \deg\Pi_i=m_i,\quad N=\sum_i m_i d_i=2k .
$$
Use distinct pairs, unitary conjugate-orthogonal cuspidal $\Pi_i$ over $E$, and untwisted standard base change. Require bounded finite Weil parameters with zero Deligne operator, including at ramified places. At each real place require angular characters $(z/|z|)^{2a_{it}}$ with integral centers $a_{it}$, $1\le t\le m_i$. Require all entries in the following list to be distinct:
$$
 H=\coprod_{i,t}\{a_{it}+(d_i-1)/2-j:0\le j<d_i\}.
$$
Order decreasingly. The compact highest weight in positive orientation is $H-\rho_N$, $\rho_N(l)=(N+1)/2-l$.

Use the CZ pair with lower Hermitian dimension $N$, upper quasi-split skew dimension $M=2r+1$, $r>N$, and $L=M-N$. Take $\chi_V=1$, $\chi_W=\mu$ extending $\omega$, and the compatible additive, skew-line and Whittaker data of CZ §§3.1, 3.5. At each real place take all $a_{it}-u$ of the same sign and of absolute value greater than $3M$, where $2u$ is the angular integer of $\mu$. A unitary extension exists by character extension from the closed image of the base idèle classes (compact norm-one part and squaring on positive moduli). Its angular integers are odd, so a large odd power suffices. Keep the resulting finite data fixed. The upper parameter is
$$
 \Psi=\boxplus_i(\Pi_i\mu^{-1})[d_i]\boxplus 1[L].
$$
The twist reverses bare parity since $\mu|_{\mathbf A_F^\times}=\omega$. The added length is odd and larger than $N$. The upper parameter is elliptic and both global epsilon characters are trivial. Indeed every off-diagonal minimum of lengths is even, including against $L$, and the global root numbers are signs by conjugate duality and the functional equation.

For a finite nonsplit place let $A_v$ denote the full lower component group before quotient by its scalar $z_v$, written additively. Its basis consists of the distinct good irreducible summands of the full local Arthur parameter, with one determinant per orthogonal multiplicity space. The scalar is their multiplicity-weighted sum modulo two. The upper reduced group identifies with
$$
 (A_v\oplus\mathbf F_2 e_L)/\langle z_v+e_L\rangle=A_v .
$$
For an upper member $\sigma_v$ write $b_{iv}$ for the sign on the old global block $i$, localized by taking its multiplicities on these basis rows modulo two. Thus $\prod_i b_{iv}$ is its value on $z_v$. At split places all these signs are positive.

**Theorem.** Under §2 the following assertions hold for these global localizations.

1. At every nonsplit finite place every upper member is a stable lift of a unique unitary lower pair (space up to isometry and representation), with no character twist. Its space has
$$
 \boxed{\quad\omega_v((-1)^k\det V_v)=\prod_i b_{iv}.\quad}                 \tag{1}
$$
In particular the lower hyperbolic images are exactly the positive half, or the whole packet when $z_v=0$. Their inverse images are precisely the quasi-split lower Mok packet **as a set**. When $z_v=0$ no upper member comes from the other space.
2. On any definite Hermitian $V$ of this dimension choose at finite nonsplit places the inverse images in (1) for that space and at split places the unique evaluated GL members. Take the unramified evaluated reference almost everywhere. Attach the compact weights above. The complete near-equivalence class with standard support $\boxplus_{i,j}\Pi_i|\det|^{(d_i-1)/2-j}$ consists of exactly the choices satisfying
$$
                  \prod_{v<\infty} b_{iv}=(-1)^{[F:\mathbf Q]m_i d_i/2}
                       \qquad(1\le i\le h).                           \tag{2}
$$
Every admitted tensor has multiplicity one and is cuspidal. A real negative definite presentation gives the same block signs because every length is even. The finite signs in (2) are read **upstairs**. Formula (1) alone does not match the individual lower labels.
3. In particular for $\Pi[2]$ with $\deg\Pi=m$ even and $V=I_{2m}$, every finite restricted tensor of quasi-split lower packet members occurs once, with no bound on exceptional places. The highest weight consists of the pairs $(a_t+2t-m-1,a_t+2t-m-1)$ in decreasing center order. In fact for any single even string (2) follows from (1) and reciprocity, including when $k$ is odd. In that case a definite space need not be hyperbolic at all finite places.

## 2. Exact input boundary

* Use [Mok, Theorems 2.5.1–2, 3.2.1](https://arxiv.org/pdf/1206.0882#page=32) in the two quasi-split ranks, with the nongeneric discrete formula and normalized twisted and ordinary endoscopic identities. Use [Proposition 8.4.1, p. 240](https://arxiv.org/pdf/1206.0882#page=240) **with** its hypothesis on Theorem 3.2.1 for evaluated inclusion and label pullback. Use uniqueness of general linear cuspidal support as in [Jacquet–Shalika II, §4.2](https://www.math.columbia.edu/~hj/On%20Euler%20products%20II.pdf#page=31). For strings, the largest shift for each fixed unitary cusp gives the longest remaining string, which one subtracts recursively. This prevents another global parameter contributing the same near-equivalence class.
* For finite nonsplit anti-tempered packets use [Liu–Lo–Shahidi, IMRN rnag256](https://doi.org/10.1093/imrn/rnag256), [author text, Theorems 5.3, 5.9 and (5.2)](https://arxiv.org/pdf/2405.17407#page=15). Specifically we use the quasi-split conclusion that there is one distinct irreducible for every reduced character. The tempered swap has one per character. Positive Aubert duality is a bijection, and the correction permutes the labels. The common normalized twisted stable identities specify the stable distributions, the endoscopic identities give their transforms for every component element, and Fourier inversion recovers individual labeled distributions. This is the comparison with Mok being used. No uncorrected claim about Aubert labels and no inner transfer sign is needed. The count does require trivial Deligne on the bare parameters.
* Use [Chen–Zou, JEMS 27 (CZ), §§3.1–3.4, pp. 4781–84](https://ems.press/content/serial-article-files/51452?nt=1#page=13) for the precise low-rank input. For $N<r$, unitary lower representations have nonzero unitary lifts. At nonsplit places the disjoint union over lower spaces, allowing upper character twists, parametrizes rank $N$ unitary representations bijectively. See [J.-S. Li, §§3–4, especially Theorems 4.7–8](https://numdam.org/item/CM_1989__71_1_29_0.pdf#page=17). Globally we use the rank and factorization statements **as given in CZ §3.2**, citing Li, *Singular unitary representations of classical groups*, Lemma 3.2, and [*Automorphic forms with degenerate Fourier coefficients*, Proposition 5.7 and Theorem A](https://doi.org/10.1353/ajm.1997.0017). In particular we use the coherent global factorization by the local low-rank correspondences, with the uniqueness used also in [CZ proof of Corollary 5.2, p. 4791](https://ems.press/content/serial-article-files/51452?nt=1#page=23). CZ Theorem 3.1 supplies the inequalities on abstract lifts. No general descent to the discrete spectrum of an isotropic lower group is inferred.
* For split places use [CZ Remark 6.4(2)](https://ems.press/content/serial-article-files/51452?nt=1#page=29) and [Mínguez, Theorem 1(2), Corollary 6.3](https://arxiv.org/pdf/0709.4384#page=3), with contragredient orientation on the opposite GL factor. Equivalently in the proof below one obtains the unique split member from a global quasi-split lower reference and local injectivity.
* The remaining local inputs appear at the relevant calculations. This is conditional use of the published classification with the qualifications in [CZ pp. 4771–72](https://ems.press/content/serial-article-files/51452?nt=1#page=3), including the upstream twisted trace formula and intertwining issues. We do not import Chen–Zou's separate nongeneric local comparison preprint or an unpublished derivative calculation.

## 3. The real test detects every upper old sign product

Use upper signature $(R,S)$ with entries $r+1,r$ in some order. Write $q_{it}$ for the number of negative coordinates in each old interval and $Q=\sum q_{it}$. Every assignment $0\le q_{it}\le d_i$ is permitted. The added block takes $(R-N+Q,S-Q)$, both nonnegative. The large gap and the disjoint intervals in a common lattice put these parameters in good range.

For a block of center $a$, length $d$, preceding size $j$ and negative index $q$ in dimension $M$, the inducing determinant power and sign are
$$
 a+(d-M)/2+j,\qquad (-1)^{dj+q+\binom d2}.
$$
See [Mœglin–Renard, (1.3)–(1.4) and Theorem 1.1](https://arxiv.org/pdf/1804.06121#page=4), with the correction to (4-2) recorded by [Ichino, §5.3.2, p. 14](https://arxiv.org/pdf/2002.09148#page=14). Subtraction of $\rho_M$ from the first expanded entry independently gives the plus sign on $j$. The upper group is quasi-split, with the unique odd Whittaker class. Interchanging sides leaves each even old sign unchanged. Therefore
$$
 b_{iv}=(-1)^{m_i d_i/2+\sum_t q_{it}},\qquad
 \prod_i b_{iv}=(-1)^{k+Q}.                                         \tag{3}
$$
One can prescribe the entire vector at one real place by changing one $q_{it}$ per index between zero and one.

**Oscillator lemma.** If this upper representation is the untwisted lift of signature $(p,q)$, then $\{p,q\}=\{N-Q,Q\}$, hence its relative determinant sign is (3).

Indeed [Vogan–Zuckerman, (5.2), Theorem 5.3(a), pp. 73–74](https://www.numdam.org/article/CM_1984__53_1_51_0.pdf#page=25) supplies the compact type of weight $\lambda+2\rho(\mathfrak u\cap\mathfrak p)$. The inducing exponents are weakly decreasing by disjointness and integrality, so the required positivity holds. Each correction counts later minus earlier opposite-side entries and has absolute value at most $r+1$. The determinant offset has absolute value at most $M/2$. Hence $N-Q$ entries on the first side and $Q$ on the second are beyond $N/2$ in the same direction. The larger-than-$3M$ bound suffices. For the original $M=11$ the sharper bound is $9/2+6+2=25/2$ on the absolute old centers with uniform direction, so 30 also suffices.

In the Fock space, after the vacuum determinant shifts of absolute value $|p-q|/2$, one compact factor has $p$ standard and $q$ dual columns, the other $q$ standard and $p$ dual, up to simultaneous reversal. This follows from conjugating the complex structure on opposite-sign tensor summands. The lower splitting character is trivial, so the upper determinant shifts have no further term. Compare [Ichino, Lemma 7.8](https://arxiv.org/pdf/2002.09148#page=35) for the joint harmonic conventions. The bound needs the whole oscillator: the Cauchy decomposition on standard columns gives partitions with at most the number of columns in rows. Tensoring with a dual vector subtracts a box in the rational highest-weight rule, so dual columns cannot increase the number of positive entries. Dualize for negative entries. Polynomial vectors are dense and compact projection preserves them, so absence persists in smooth quotients. Thus one of $p,q$ is at least $N-Q$ and the other at least $Q$. Equality follows by addition. The determinant parity is independent of interchanging the two since $N$ is even.

**Compact lift.** Refine all old intervals into tempered singletons. [CZ Theorems 6.2–3, diagram (6.2)](https://ems.press/content/serial-article-files/51452?nt=1#page=28) applies to this refined lower parameter, including its compact representation. The old upper singleton labels then agree with the ordinary compact ones and alternate within each interval by [Ichino §5.3.1](https://arxiv.org/pdf/2002.09148#page=13). The sign formula forces a constant signature side throughout each interval. All inducing exponents there agree by subtraction of $\rho_M$. Compact Borel–Weil and induction in stages merge the interval into its determinant with exactly the same upper representation. Its bit is $(-1)^{d_i/2}$ for each interval. Multiplicity is one by the regular real packet formula. Conversely any compact competitor has a tempered ordinary parameter. Its lift by the same diagram has infinitesimal list given by shifting that list and adjoining the same long interval. Subtract the latter as a multiset and undo the shift to recover $H$. This last cancellation does not require separation for the hypothetical competitor.

In the original rank four the lower hyperbolic signatures $++--$ refine to discrete series, while the compact ones are $++++$. Both yield old product $+$ upstairs. For the opposite test one mixed block gives $Q=1$, hence $-$ and lower indices $3,1$ in some order. No assertion about the exact signature order from the bound is warranted.

## 4. Globalization and the relative sign

First produce a supply of upper rank-$N$ reference components. On the lower hyperbolic group choose the evaluated finite members with trivial labels. For the evaluated parameter every exponent is nonzero, so all multiplicity groups there are paired general linear groups. At each real place distribute $d_i/2$ negative coordinates to each interval. This gives signature $(k,k)$ and all signs positive. Mok yields a discrete lower tensor. By CZ Theorem 3.1 its abstract stable lift occurs discretely. [CZ (4.2)–(4.3)](https://ems.press/content/serial-article-files/51452?nt=1#page=21) and uniqueness of GL support put it in $\Psi$. In particular almost all inert reference components are known lifts of rank $N$.

Now choose any finite upper tensor in $\Psi$, unramified evaluated almost everywhere. At the real places choose signs by (3) so the global formula holds, absorbing the entire discrepancy at one of them. Mok supplies an upper discrete representation. It agrees with the reference at some unchanged good inert place, since there are infinitely many. Li's rank criterion and coherent factorization in §2 give a global Hermitian space $V'$ of dimension $N$, local unitary lifts and a possible automorphic character twist $\chi$ upstairs.

The twist deserves a separate check. At almost all split places the unramified formula before twisting contains $\nu^{(L-1)/2}$ from the long block. The target has exactly one eigenvalue of that absolute value, that very eigenvalue, since $L>N$ and the bare data are bounded. A unitary unramified twist is forced to be trivial there. At almost all nonsplit finite places the determinant group is compact with full hyperspecial determinant image, so the unramified character is trivial there too. Characters factor through determinant (locally the derived upper group is isotropic and generated by its root groups). Pull back along $x\mapsto x/\bar x$ to the idèle classes of $E$. Character uniqueness and Hilbert 90, with surjectivity on units at good places, give $\chi=1$. This uses the unramified step of CZ Corollary 5.2, without imposing its lower discreteness hypothesis on this new factorization.

Consequently every finite upper member is an untwisted lift. At nonsplit places the attached local space is intrinsic by the low-rank bijection. Write $\Delta_v(\sigma_v)$ for its relative determinant sign. By reciprocity on the global signed determinant and by (3),
$$
 \prod_{v<\infty}\Delta_v(\sigma_v)
 =\prod_{v\mid\infty}\prod_i b_{iv}
 =\prod_{v<\infty}\prod_i b_{iv}.
$$
Take split factors as one. This holds for **every** finite tuple, because the real signs can always be chosen. Changing just one finite component proves
$$
 \Delta_v(\sigma_v)=c_v\prod_i b_{iv}
$$
with constant $c_v$. This proves the relative assertion without a packet cardinality argument. The product formula alone would allow two constants equal to minus one. To remove that ambiguity one needs an absolute test.

## 5. Absolute calibration by cuspidal support

At a nonsplit finite place use the evaluated upper member. Its reduced ordinary component group is trivial. The old exponents occur in opposite nonzero pairs, and the long interval adds integral opposite pairs and one central line, whose orthogonal factor is killed by the scalar. Mok Proposition 8.4.1 gives the trivial Arthur label. Section 4 guarantees a lower lift. We claim this space has Witt index $k$.

Use the negative embedding of the ordinary Langlands quotient into a normalized induction, with residual trivial $U(1)$ member. Its existence follows by dualizing the positive quotient and transporting the opposite parabolic, using conjugate duality of the factors. The long negative lines have exponents $-(L-1)/2,\ldots,-1$. The old negative factors are twists of the tempered representations of $D_{iw}\mu_w^{-1}$ by the negative half-integers $-1/2,-3/2,\ldots,-(d_i-1)/2$. Each tempered factor is a product of unitary supercuspidals since its Deligne operator vanishes. Move all old factors to the front, keeping their relative order. Crossings involve only disjoint integral and half-integral real exponent classes, so the normalized GL intertwiners are isomorphisms by [Zelevinsky, §4, Theorem 4.2](https://www.numdam.org/article/ASENS_1980_4_13_2_165_0.pdf#page=20). There is no interchange of linked factors in one class. We get an embedding
$$
 \sigma_{\rm ev}\hookrightarrow T\rtimes I_L
$$
with $T$ on $GL_k(E_w)$ and every exponent in its normalized supercuspidal support in $1/2+\mathbf Z$. Neither $T$ nor $I_L$ has to be irreducible.

Suppose the lower Witt index were less than $k$. Compose the oscillator quotient with this embedding. Ordinary normalized Frobenius reciprocity and a functional on the remaining factors give a nonzero $GL_k$ map from the oscillator Jacquet module to $T$. Some layer maps nontrivially by restriction down the finite filtration. In [Atobe–Gan, Lemma 5.1, p. 15](https://arxiv.org/pdf/1602.01299#page=15) take their $(m,n,k)=(N,M,k)$, $\epsilon_0=0$, $\chi_V=1$. A layer indexed by $j$ requires a lower isotropic $j$-plane. Therefore $b=k-j>0$ and its normalized $GL_k$ induction forces the $GL_b$ character
$$
                   |\det|^{(b-L)/2}.
$$
Forgetting the remaining actions leaves induction with this first factor and arbitrary second-factor space. Indeed restriction to a compact model for the lower flag commutes with the upper GL action, or one may first induce in the lower variable by stages. By [Bernstein second adjointness, Bezrukavnikov–Kazhdan Theorem 6.3(b)](https://arxiv.org/pdf/1112.6340#page=23) this character must occur on the first factor of the opposite normalized Jacquet module of $T$. For $b=k$ use the map itself.

The normalized cuspidal exponents of that character are
$$
 \frac{b-L}{2}+\frac{b-1}{2}-l,\qquad 0\le l<b .
$$
They are integers since $L$ is odd. On the target side the geometric lemma applied to the inducing supercuspidals of $T$ partitions their support among Levi factors, retaining half-integral exponents. Even a single common irreducible constituent is impossible. This contradiction proves $c_v=+1$ and (1). This proof is independent of residue characteristic. In the printed example $L=7,k=2$ the $b=2$ character has determinant exponent $-5/2$ but support $-2,-3$, and $b=1$ forces $-3$. Confusing the determinant exponent with a support exponent would spoil the general argument.

## 6. Exhaustion and both spaces

Fix a nonsplit place. Any prescribed lower hyperbolic packet member can be inserted into a global quasi-split discrete tensor. Take the evaluated finite choices elsewhere and the balanced real signatures of §4. The prescribed vector of global flip signs has an even number of minuses since the scalar is trivial. Pair the negative indices. At one real place, for each pair increase one interval's negative count by one at the first index and decrease one by one at the second. This stays between zero and its length, preserves the hyperbolic signature, and corrects exactly those signs. Thus Mok applies. Li lifts the tensor into $\Psi$ as before. Local injectivity now embeds the hyperbolic packet into the positive set of (1).

The lower packet has $|A_v|/|\langle z_v\rangle|$ distinct members, exactly the size of this positive set by the upper packet count. This proves equality. Every negative entry must come from the unique other space by local Hermitian classification. These are actual inverse lifts. This counting step follows the existence and space tests, and cannot replace them. At split places the reference determines the unique upper choice and local injectivity identifies its lower member.

For any definite tensor chosen as in the theorem its abstract upper lift is discrete with multiplicity one exactly when (2) holds, by the compact calculation, Mok and local multiplicity-freeness. In that case apply
$$
 m_{\rm disc}(\pi)\le m_{\rm disc}(\theta^{\rm abs}\pi)
 \le m(\theta^{\rm abs}\pi)\le m(\pi)=m_{\rm disc}(\pi).
$$
The last equality holds by anisotropy, including compact center at infinity and anisotropic center globally. Conversely any definite competitor lifts discretely into the same upper parameter by its good support, so the preceding local tests and (2) are necessary. For one block the product of finite signed determinants equals $(-1)^{k[F:\mathbf Q]}$ by reciprocity, exactly (2). For several blocks the individual conditions can be stronger. For example two distinct doubles of characters over a base of odd degree with hyperbolic finite spaces require both finite old products negative. The all-evaluated tensor fails even though its total sign is positive, whenever such regular data are given.

## 7. The two-prime example revisited

Take $F=\mathbf Q$, $E=\mathbf Q(i)$, $L_0=\mathbf Q(\sqrt7)$, $K=\mathbf Q(\sqrt{-7})$, $M_0=EL_0$. Write $c$ over $L_0$ and $s$ over $E$. The character $\alpha$ of $K$ of infinity $z/\bar z$ and inverse infinity value on principal ideals is well-defined since the units are $\pm1$. Extend over the ideal class group by taking roots. It kills rational idèles.

At 7, $E$ is unramified quadratic, $\varpi=\sqrt7$ is a uniformizer upstairs and the residue field has order 49. The functional $x\mapsto\mathrm{Tr}(ix)$ is nonzero (value $-2$ at $i$) and kills the base residue field. Exponentiate it with denominator 7 on $1+\varpi x$ modulo $\varpi^2$ and kill Teichmüller units. Both $c$ and $s$ invert this character, the first by residue conjugation and the second by changing the uniformizer sign. At 19, $8^2=7\bmod19$ and $-1$ is nonsquare. Choose an order-five residue character trivial on the base at one of the two places over the $E$-prime, trivial elsewhere. The residue quotient has order 20, and $c$ fixes the chosen place and acts by inversion on the quotient.

For each prescribed local character $\gamma$ and global unit $x$, $x/x^c$ is a root of unity. Its order is prime to 5 and 7 because the two cyclotomic fields cannot lie in this biquadratic field. Thus $\gamma(x)^2=1$ and odd order forces triviality. The ray class sequence and extension of characters of finite abelian groups supply $\kappa$. Set $\xi=\kappa/\kappa^c$. This squares the unit data, preserving both orders, and kills $L_0$-idèles. So does $\theta=(\alpha\circ N_{M_0/K})\xi$, because the norm on these idèles factors through the rationals. At infinity the centers $1,-1$ give distinct conjugates and highest weight zero.

For clarity on the induction input, use classical quadratic character induction with its local Euler factors, as recorded in [Harris, monomial theorem (1)–(4), pp. 1–2](https://webusers.imj-prg.fr/~michael.harris/SatoTate/notes/Monomialreps.pdf#page=1). The draft explicitly assumes full local induction compatibility. Here is a way to reduce the needed comparison. Apply the Euler-factor statement also to every twist by a base Hecke character pulled up by norm. The resulting induction is the twist of $\Pi$ by strong multiplicity one. Arbitrary local **unit** characters at one finite place of $E=\mathbf Q(i)$ can be imposed this way: cancel their values on the global fourth roots by an angular infinity power and extend from principal ideals using class number one. Thus twisted local factors read every character line in the inertia-semisimple $\ker N$ that is a Weil line, including its Frobenius value after untwisting. More explicitly a one-dimensional twisted inertia-fixed eigenline is such a line, and on a higher-dimensional fixed part one uses Frobenius semisimplicity.

At a place where the model Weil induction is a sum of two characters, the twisted degrees recover both, counting multiplicity, forcing $N=0$. Where it is irreducible all twisted local factors have degree zero: no twist can yield a nonzero inertia-fixed space in an irreducible two-dimensional Weil representation. A reducible WD parameter would have a Weil line in $\ker N$ detectable by such a twist. Thus the actual parameter is irreducible there, with $N=0$ and bounded image by unitary determinant (a power of Frobenius centralizes finite inertia and acts by a scalar). This argument only needs the degree test for irreducible support. It does not identify a supercuspidal by untwisted factors.

The plus Asai sign can be checked on the induced model at good places. The two diagonal lines restrict trivially over $M_0$, are interchanged by $s$ and fixed by a real conjugation over $L_0$ in plus tensor induction. They give $1\oplus\omega_{L_0/\mathbf Q}$. The off-diagonal lines restrict to the distinct nontrivial inverse characters $\theta/\theta^s$ and its inverse. Their orbit gives induction of a nontrivial unitary character from a quadratic stabilizer, so Hecke nonvanishing gives exactly one pole at one.

At 7 the norm factor is unramified and the conjugate order-seven unit characters differ, forcing irreducible induction. At 19 the two lines are individually trivial on the base by the split $L_0$ condition and differ on inertia. The lower packet sizes are one and two. At 19 the tempered swap with two negative signs is supercuspidal by [Mœglin–Renard §3.5](https://webusers.imj-prg.fr/~colette.moeglin/courtenote.pdf#page=10) or [LLS Theorem 7.2](https://arxiv.org/pdf/2405.17407#page=21). The parameter is discrete, has no gaps and each length two has negative sign. Aubert duality fixes this representation up to the Grothendieck sign. Together with evaluated inclusion this gives ranks $(0,0)$ and $(0,2)$ when all other places are evaluated. Two further upper choices with compensating negative totals require the opposite space at both primes. They are excluded on $I_4$ and, by the theorem, occur on the definite space with those two finite changes (the Hermitian product condition is unchanged).

## 8. Falsification checks and limits

The example's numerical choice $u=43/2$ does **not** satisfy the preliminary bound 30. It satisfies the sharper real test in §3. It is even globally available for this field: extend the quadratic character of the rational idèle classes with a unit character at the ramified Gaussian prime above 2 extending its restriction on $\mathbf Z_2^\times$ and taking $i$ to $i^{-43}$. These prescriptions agree at $-1$. Extend from the closed subgroup generated by $\mathbf Z_2^\times$ and $i$ in the compact unit group. The angular power 43 now kills the global unit discrepancy. Use class number one to define the finite uniformizer values by principal cancellation. The restriction agrees on rational units and infinity and therefore everywhere by rational class number one.

The following Python checks test the reported compact weight, both directions of the oscillator bound, feasible real corrections and the integral-support obstruction.

~~~python
from itertools import product
blocks = [(3,4),(2,0),(1,1)]
centers2 = [0,-41,-45]
def bottom(t):
    out, j = [], 0
    for i,(a,h) in enumerate(zip(blocks,centers2)):
        d = sum(a)
        assert (h+d-11)%2 == 0
        weight = (h+d-11)//2+j
        shift = sum(b[1-t] for b in blocks[i+1:])-sum(b[1-t] for b in blocks[:i])
        out += [weight+shift]*a[t]
        j += d
    return out
assert bottom(0)==[-1,-1,-1,-21,-21,-22]
assert bottom(1)==[1,1,1,1,-23]
assert (8**2-7)%19==0 and (19+1)%5==0
assert all(pow(p-1,(p-1)//2,p)==p-1 for p in (7,19))
for k in range(1,33):
    N=2*k
    for Q in range(N+1):
        for p in range(N+1):
            if (p>=N-Q and N-p>=Q) or (N-p>=N-Q and p>=Q):
                assert (k+N-p)%2==(k+Q)%2
    for r in range(N+1,N+6):
        L=2*r+1-N
        for b in range(1,k+1):
            assert all((b-L+b-1-2*j)%2==0 for j in range(b))
for h in range(1,7):
    for ds in product((2,4,6),repeat=h):
        for signs in product((0,1),repeat=h):
            if sum(signs)%2:
                continue
            q=[d//2 for d in ds]
            I=[j for j,x in enumerate(signs) if x]
            for j,i in enumerate(I):
                q[i]+=(-1)**j
            assert sum(q)*2==sum(ds)
            assert all(0<=a<=d and (a+d//2)%2==x
                       for a,d,x in zip(q,ds,signs))
print("real signatures, example and integral exponents passed")
~~~

These are checks of the formulas only. The argument uses even lengths in three independent ways: arbitrary real corrections, a trivial evaluated upper component quotient, and separation of old and new GL exponent classes. With odd lengths a zero exponent can contribute extra components and integral lines can link. With nonzero bare Deligne operator the packet count and the supercuspidal exponent argument both need fresh input. Even in the proven range the individual finite signs in (2) must be obtained from the actual upper lift. The total discriminant calculation cannot replace a full label comparison for several global blocks.
