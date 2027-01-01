# Ordinary monodromy on the negative unitary space

## An inverse for double strings and an explicit definite four-dimensional family

**Conditional research draft.** The missing calculation for two character doubles on the nonsplit inner form of $U(4)$ has a short answer. If the two local characters differ, **exactly one joins**, and it is the one carrying the negative Arthur reflection. If they coincide there is no member on that space. The joined line contributes the Deligne two-dimensional representation, even at residue characteristic two. The ordinary enhancement on that inner form is unique.

The key comparison is a ratio of two Plancherel identities, one using the hyperbolic lower space. It determines the evaluated Weil representation of a stable inverse without assuming any inner-form Arthur classification. A half-integral Jacquet calculation then determines monodromy. The latter step gives a rule for all doubles, even when the bare local Weil types have degree greater than one. The arithmetic inverse below uses only character doubles. It is exact after specifying the equivalence on the arithmetic data.

### 1. Boundary of the argument

At revision bca37f7 the starting statements are [SIGN-SYNTHESIS §§1–2](https://github.com/jawest/langlands-atg/blob/bca37f762bdc3f5c3543fcb8283af7110516cdaf/research/reductive-reciprocity/FIELD-CUT-SIGN-SYNTHESIS.md), [REAL-SIGN-REFEREE §§1–6](https://github.com/jawest/langlands-atg/blob/bca37f762bdc3f5c3543fcb8283af7110516cdaf/research/reductive-reciprocity/FIELD-CUT-REAL-SIGN-REFEREE.md), and [STRINGS-ORIENTATION §§3–6](https://github.com/jawest/langlands-atg/blob/bca37f762bdc3f5c3543fcb8283af7110516cdaf/research/reductive-reciprocity/FIELD-CUT-STRINGS-ORIENTATION.md). We use the following spectral input explicitly.

Let $E/F$ be CM over totally real of base degree $g$. Use stable untwisted standard base change and
$$
 \psi=\boxplus_i\Pi_i[2],\qquad n=2\sum_i m_i,
$$
with distinct unitary conjugate-orthogonal cuspidals of degree $m_i$ over $E$, bounded finite bare parameters with zero Deligne operator everywhere, and infinity characters $(z/|z|)^{2a_{it}}$ with integral centers and distinct entries $H_v=\coprod_{i,t}\{a_{it}\pm1/2\}$ at every real place. Take definite $V$ of dimension $n$, compact highest weights $H_v-\rho_n$ in decreasing order with $\rho_n(j)=(n+1)/2-j$. At a nonsplit finite place write $D_i$ for the bare Weil representation and $D=\bigoplus D_i=\bigoplus_\rho m_\rho\rho$ with irreducible unitary $\rho$. Put $\rho^*=(\rho^c)^\vee$. Good types are conjugate-orthogonal $\rho$. Their reflection bits are $x_\rho$, with one denoting minus. Write $B_{i\rho}=[D_i:\rho]\bmod 2$ on good columns. Put $z=B^t\mathbf1$.

Use the actual stable inverses of the upper quasi-split packet
$$
 \Psi=\boxplus_i(\Pi_i\mu^{-1})[2]\boxplus1[L],
 \quad M=2r+1,\quad r>n,\quad L=M-n,
$$
with lower Hermitian, upper skew-Hermitian, $\chi_V=1$, $\chi_W=\mu$ extending $\omega_{E/F}$, coherent Chen–Zou data and shifted centers at each infinity of common sign and absolute value $>3M$. The bits are read on old upper rows $\rho\mu^{-1}[2]$. The input gives one inverse per vector on the space satisfying
$$
 (-1)^{z^tx}=\omega_{E/F,v}((-1)^{n/2}\det V_v).
 \tag{1}
$$
The positive-space set equals the quasi-split packet. At split places take the evaluated GL member. For finite support of the bits the tensor has multiplicity one precisely when
$$
                       \sum_{v\ {\rm nonsplit,\ finite}}B_vx_v
                         =(g m_i\bmod2)_i .                            \tag{2}
$$
Otherwise multiplicity is zero. This is within the near-equivalence class of the indicated standard support. Both lengths in any pair have even minimum, so the global epsilon character is trivial. A compact interval contributes one bit at each real place, irrespective of orientation. These give the right side of (2).

This input retains the qualifications on [Mok, Theorems 2.5.1–2, 3.2.1 and Proposition 8.4.1](https://arxiv.org/pdf/1206.0882#page=32), including the latter proposition's hypothesis, [Chen–Zou, JEMS, §§3, 5–7](https://ems.press/content/serial-article-files/51452?nt=1#page=13), Li's low-rank factorization and multiplicity inequalities as used there, and the real packet and oscillator arguments in the cited reports. In particular globalizing with a variable real correction does not give occurrence with a fixed compact type. We use the actual inverse and the positive reference from those arguments, not a deduction of existence by counting labels.

For the upper quasi-split group use the positive Aubert dual description of the anti-tempered packet, including the corrected labels, as in [Liu–Lo–Shahidi, Theorems 5.3, 5.9](https://arxiv.org/pdf/2405.17407#page=15). For the individual sign use [Atobe–Gan–Ichino–Kaletha–Mínguez–Shin (AGIKMS), Corollary 4.4.5, Theorem 5.4.1](https://arxiv.org/pdf/2410.13504#page=102) and [Theorem C.4.3](https://arxiv.org/pdf/2410.13504#page=174) under Hypothesis 5.1.1 = C.0.1, the tempered endoscopic character relations in the indicated quasi-split ranks. This explicitly uses a preprint. There is no such derivative hypothesis on the negative space. For ordinary LLC use [Chen–Zou, Theorem 2.5.1 (1)–(8), Theorem 2.5.3](https://arxiv.org/pdf/2008.01771#page=5), in particular Plancherel compatibility on **both** spaces, tempered induction and Langlands quotients. No December manuscript is used.

### 2. Recovering the evaluated parameter by changing the lower space

Write $\nu=|\cdot|_{E_w}$ at a nonsplit place. Use $\mathrm{inf}(\pi)$ for the ordinary standard parameter evaluated on the absolute-value diagonal of Deligne $\mathrm{SL}_2$, semisimplified on Weil. This operation forgets the arrows.

**Comparison lemma.** Every lower inverse $\pi$ in §1 satisfies
$$
                     \mathrm{inf}(\pi)=D\nu^{1/2}\oplus D\nu^{-1/2}.           \tag{3}
$$

Choose for comparison the evaluated lower quasi-split member $\pi_0$, which belongs to the positive set. Put $\sigma=\theta(\pi)$, $\sigma_0=\theta(\pi_0)$ in the *same* upper group with the same splitting data. They have equal infinitesimal parameters. Indeed the two tempered swaps have the same ordinary parameter. Aubert duality preserves supercuspidal support up to Weyl conjugacy by the alternating Jacquet-induction formula and the geometric lemma. Apply [Dat–Helm–Kurinczuk–Moss (DHKM), Proposition 7.9](https://webusers.imj-prg.fr/~jean-francois.dat/recherche/publis/conjecture.pdf#page=35) to each representation and its own swap. The two swaps need not have the same supercuspidal support.

For clarity let $P(\tau_s,\pi)$ denote the Plancherel measure with a GL factor adjoined, $\tau_s=\tau\nu^s$. For every unitary supercuspidal $\tau$ of any GL degree, [Gan–Ichino, Theorem 12.1](https://doi.org/10.1007/s00222-013-0460-5), in the form [Atobe–Gan, Theorem A.2, p. 32](https://arxiv.org/pdf/1602.01299#page=32), gives
$$
 \frac{P(\tau_s\mu,\pi)}{P(\tau_s,\sigma)}
   =\frac{P(\tau_s\mu,\pi_0)}{P(\tau_s,\sigma_0)}.                         \tag{4}
$$
Here we put the smaller group first, interchanging the roles of the two spaces in that theorem and using the corresponding additive convention. Equivalently apply the theorem from the upper group to the lower by Howe duality and invert the ratio. Its correction depends on dimensions, the test representation and auxiliary conventions, not on the lower Witt class. It holds for irreducibles with nonzero lift, without requiring temperedness. Only divisors in the unramified variable are needed, so Haar constants are harmless.

By ordinary LLC (4) of Chen–Zou Theorem 2.5.1 the Plancherel divisor is the divisor of the two standard gamma factors against $\tau_s$ plus two Asai terms independent of the member. Gamma divisors depend only on the evaluated Weil class, by multiplicativity or telescoping along each Deligne segment. Thus the two upper divisors agree. Canceling in (4) gives identical lower gamma-product divisors, since twisting the tests by $\mu$ is a bijection. Apply [DHKM Proposition 7.7, §§7.5–6](https://webusers.imj-prg.fr/~jean-francois.dat/recherche/publis/conjecture.pdf#page=34). On each unramified orbit, modulo the finite self-twist stabilizer, the divisor is the second difference $2-[\nu]-[\nu^{-1}]$ of the finitely supported multiplicity function. This is injective since a nonzero finite support has an extreme point along an infinite $\nu$-orbit. This proves (3) from the reference. It does **not** determine which pairs join. In particular a tempered converse theorem cannot be applied directly to these non-tempered representations.

The ratio argument works unchanged for longer all-even strings under the same reference and upper anti-tempered hypotheses. The restriction to doubles enters next.

### 3. Recovering ordinary monodromy

**Theorem.** Extend $x_\rho$ by zero on all nongood rows. For every nonsplit finite inverse in §1 its ordinary Frobenius-semisimple standard WD representation is
$$
 \boxed{\displaystyle
 \bigoplus_\rho
  (m_\rho-x_\rho)(\rho\nu^{1/2}\oplus\rho\nu^{-1/2})
       \ \oplus\ \bigoplus_\rho x_\rho(\rho\boxtimes S_{2,D}).}           \tag{5}
$$
Here $S_{2,D}$ is the two-dimensional Deligne factor. The rank on a joined type is $\dim\rho$, not its multiplicity in $D$. At split places all arrows vanish. In particular the ordinary standard WD classes distinguish the members within this specified all-double packet even on a negative space.

**Proof.** By (3) only length-two joins are possible. Let $r_\rho$ count them. Conjugate duality implies $r_{\rho^*}=r_\rho$, and a conjugate-symplectic bare type requires even $r_\rho$ since its joined representation has wrong parity. By ordinary Langlands classification, in submodule form,
$$
 \pi\ \hookrightarrow\
 \mathop{\times}_{\rho}(\rho\nu^{-1/2})^{\times(m_\rho-r_\rho)}
                      \rtimes\tau_0,                                   \tag{6}
$$
where $\tau_0$ is tempered with exactly the joins. Indeed a shifted discrete segment of length two would have center zero here. Opposite induction conjugate-dualizes the outside factors and the multiset is stable under $\rho\mapsto\rho^*$. Equal real exponents commute.

We recall the needed Jacquet transfer to make clear that it applies to inner forms. Write $J_b$ for the set of GL supercuspidal supports of constituents in the normalized $b$-plane Jacquet module, empty beyond Witt index. For a multiset $T$ of degree $b$ with real exponents strictly half-integral,
$$
                   T\in J_b(\pi)\ \Longleftrightarrow\
                   \mu^{-1}T\in J_b(\sigma).                            \tag{7}
$$
Indeed the Bernstein center separates GL supports so a relevant constituent gives a quotient with the same support. Embed by Frobenius and compose with the oscillator quotient. In [Atobe–Gan Lemma 5.1](https://arxiv.org/pdf/1602.01299#page=15) a non-open layer with excess $a>0$ forces a character of determinant exponent $(a\pm L)/2$ up to unitary twist. Its cuspidal exponents $(a\pm L+a-1)/2-j$, $0\le j<a$, are integral. [Second adjointness](https://arxiv.org/pdf/1112.6340#page=23) and the GL geometric lemma exclude it. The open layer requires the opposite space to admit the same plane. Starting upstairs its regular space has action $\mu(\det h)f(g^{-1}x\bar h)$. Taking coinvariants against the dual of the upper GL quotient $U$ gives $\mu(U^\vee)^c$ in the opposite lower Jacquet module, hence $\mu U$ after Weyl transport. Starting downstairs gives the inverse twist. This proves occurrence of support in both directions, without requiring equality of residual modules.

For $f=\deg\rho$, the largest $j$ with $j$ copies of $\rho\nu^{-1/2}$ as the entire GL support in $J_{fj}(\pi)$ is
$$
                              m_\rho-r_\rho.                            \tag{8}
$$
Indeed equal supercuspidals induce irreducibly on GL, so this test is the repeated cuspidal flag projection by transitivity. The lower bound follows by bringing those factors to the front in (6). In the ambient induction each first negative supercuspidal projection must use one such factor. Reflected outer factors have positive exponent, supercuspidals have no proper Jacquet terms, and a first negative projection of the tempered remainder contradicts Casselman. The geometric lemma leaves the same induction with one fewer copy, with multiplicities, and exactness gives the bound by iteration. This argument uses parabolics of the actual space.

No positive first supercuspidal projection of real exponent $1/2$ can occur on $\pi$. Otherwise (7) gives one upstairs, hence a negative first projection of the tempered swap by [Aubert Théorème 1.7](https://doi.org/10.1090/S0002-9947-1995-1285969-0) and Weyl transport, again impossible. If $\tau_0$ contained two copies of a good join, a pair of bad joins or a nonselfdual join with its mate, remove that hyperbolic pair using Chen–Zou Theorem 2.5.1(7). The restricted enhancement has the same scalar sign, so the residual parameter lives on the required space. More explicitly, deletion of the pair preserves the scalar in the component map. If it would leave dimension zero on a negative space, the original scalar would already have been trivial, impossible. This embeds $\tau_0$ in induction with a GL Steinberg segment $[-1/2,1/2]_\rho$. It commutes to the front across the outer factors by [Zelevinsky Theorem 4.2](https://www.numdam.org/article/ASENS_1980_4_13_2_165_0.pdf#page=20), since the only intersecting singleton on that line is contained in it. Its descending embedding gives a forbidden positive projection. Thus $r_\rho=0$ off good types and $r_\rho\le1$ on them.

Finally for a good type the full $m_\rho$ negative projection in (8) is present exactly when its upper counterpart is, by (7). Opposite Jacquet duality converts this to the full positive projection in the tempered swap at $\rho\mu^{-1}$. The twist is conjugate self-dual, and the odd long row does not increase this length-two multiplicity. The even-row correction is $+1$ by AGIKMS Corollary 4.4.5. At $x=1/2$ Theorem C.4.3 gives nonvanishing precisely for bit zero. This proves (5). The rank bound and (3) did not require that last derivative test. Compare the positive-space calculation in [STRING-RANK-REFEREE §§2–3](https://github.com/jawest/langlands-atg/blob/bca37f762bdc3f5c3543fcb8283af7110516cdaf/research/reductive-reciprocity/FIELD-CUT-STRING-RANK-REFEREE.md).

### 4. The first negative example and its ordinary labels

For two character doubles write $P_\alpha=\alpha\nu^{1/2}\oplus\alpha\nu^{-1/2}$ and $T_\alpha=\alpha\boxtimes S_{2,D}$. A bit string in the following table has one digit per **distinct** local type. The ordinary signs refer only to surviving joins.

| Bare data | Space | Bits | Ordinary WD | Ordinary signs |
|---|---|---|---|---|
| $\alpha\ne\beta$ | positive | 00 | $P_\alpha+P_\beta$ | none |
| $\alpha\ne\beta$ | positive | 11 | $T_\alpha+T_\beta$ | $-,-$ |
| $\alpha\ne\beta$ | negative | 10 | $T_\alpha+P_\beta$ | $-$ on $\alpha$ |
| $\alpha\ne\beta$ | negative | 01 | $P_\alpha+T_\beta$ | $-$ on $\beta$ |
| $\alpha=\beta$ | positive | 0 | $2P_\alpha$ | none |
| $\alpha=\beta$ | positive | 1 | $P_\alpha+T_\alpha$ | $+$ on $\alpha$ |
| $\alpha=\beta$ | negative | — | empty | — |

For either negative row the Witt index is one. The member with bit 10 is the unique Langlands quotient of $\beta\nu^{1/2}\rtimes\tau_\alpha^-$, where $\tau_\alpha^-$ is the unique anisotropic $U(2)$ member of $T_\alpha$. The ordinary character is forced by Chen–Zou Theorem 2.5.1(5),(8) since the sole orthogonal reflection is the scalar. Interchange the letters for 01. For the collision the scalar in the Arthur group vanishes, but after a join the ordinary scalar is the surviving reflection. This forces positive ordinary sign. In the positive 11 case the tempered swap with two distinct negative reflections is supercuspidal by [AGIKMS Corollary C.4.5](https://arxiv.org/pdf/2410.13504#page=176), hence fixed by positive Aubert duality. This proves the table without transporting an arbitrary enhancement between the two spaces.

### 5. Exact arithmetic quotient for character doubles

Let $n=2h$ and take distinct unitary Hecke characters $\lambda_i$ trivial on base idèles satisfying the regular infinity condition in §1. Fix $\ell$ and an identification of coefficient closures with $\mathbf C$. Use geometric Frobenius, cyclotomic $e$ of value $q^{-1}$ on good geometric Frobenius, and put $t=e^{-1}$. Use ordinary rank-one reciprocity, including local algebraic character comparison at $\ell$. The standard WD comparison includes the overall shift $\nu^{-(n-1)/2}$. Thus
$$
 A_i=r_\ell(\lambda_i\nu^{-(n-2)/2}),\qquad
 R^{ss}=\bigoplus_i(A_i\oplus A_it),\qquad A_i A_i^c=t^{n-2}.
$$
Both exponents of each algebraic infinity character are integral, $a_i-(n-2)/2$ and $-a_i-(n-2)/2$. Conversely in this category the two layers are distinguishable by good Frobenius absolute values $q^{(n-2)/2}$ and $q^{n/2}$. The top characters determine the Hecke characters by rank-one uniqueness after undoing the shift. The condition that they are algebraic avatars of the specified parity and regularity is part of the category. No higher-rank geometric-to-automorphic assertion enters.

Take geometric, possibly nonsemisimple, polarized sections with this semisimplification. Keep the sector and the **isomorphism classes of ordinary standard Frobenius-semisimple WD representations over every $E_w$**, including the nilpotent, identifying sections with identical such data. In this quotient the precise acceptance conditions are:

1. Undo the overall shift. At split places require the evaluated class with zero nilpotent. At nonsplit places group equal local characters into classes $C$. Require $(|C|-u_C)P_C+u_CT_C$ per class with $u_C\in\{0,1\}$ and zero bits almost everywhere.
2. Require $\sum_C |C|u_C=\delta_v\bmod2$, with $(-1)^{\delta_v}$ the relative sign in (1).
3. For every global index $i$ require $\sum_v u_{C_v(i)}=g\bmod2$ over nonsplit finite places.

**Arithmetic assertion.** Accepted classes correspond bijectively to the occurring tensors of §1, each with multiplicity one. In rank four §4 gives all ordinary enhancements. In higher rank the assertion specifies the inverse via the upper reflection character and its actual inverse lift, without a formula for every ordinary inner enhancement. Necessity and uniqueness within the sector follow from (1), (2) and (5). For sufficiency it remains to show that the indicated arithmetic quotient actually contains every allowed WD profile.

For each switched class choose one index in it and assign that prime to that index. For every $i$ take $b_i\in F^\times$ with nonzero valuations exactly at its assigned places, for instance a generator of a principal power of their product ideal, using $1$ for an empty assignment. Let $K(b_i)$ be the Kummer extension of $1$ by $e$ over $F$. Take
$$
                     R=\bigoplus_i A_i t\otimes K(b_i)|_{\Gamma_E}.
$$
At primes away from $\ell$ rational Kummer classes kill units and a uniformizer gives tame monodromy. Over $\ell$ the extension is semistable, with crystalline kernel the unit classes, by [Brinon–Conrad Lemma 8.3.9](https://math.uchicago.edu/~drinfeld/p-adic_periods/Brinon%2BBrian_Conrad.pdf#page=125) and the [Tate curve calculation, Berger §II.4](https://arxiv.org/pdf/math/0210184#page=17). Indeed the Tate parameter of positive valuation has nonzero monodromy proportional to valuation, and units are quotients of two such parameters of equal valuation. Restriction to $E_w$ multiplies valuation by the ramification index. Algebraic character twists are potentially crystalline locally at $\ell$ by the labelled Lubin–Tate description, so they change no rank. Thus the same $b_i$ work for every coefficient prime. Each nonzero arrow between the prescribed two characters gives the unique joined class. This is an existence proof in the geometric, de Rham category.

For clarity, fix a real complex conjugation $c$ and write $C_i=K(b_i)(c)$, where $C_i^2=1$ and $\det C_i=-1$. For the alternating determinant matrix $J$ the matrix $JC_i^{-1}$ is symmetric and pairs $K(b_i)$ with its conjugate with multiplier $e$. After twisting the multiplier is $t^{n-2}t^2e=t^{n-1}$. On the direct sum the resulting symmetric $H$ satisfies
$$
 R(g)^tH R(cgc^{-1})=e(g)^{1-n}H.
$$
In connected $C$-coordinates $(X,d)=(gz^{1-n},z^2)$ with outside action $(d^{1-n}\Phi X^{-t}\Phi^{-1},d)$ and $\Phi^t=(-1)^{n-1}\Phi$, send $g\in\Gamma_E$ to $(R(g),e(g))$ and $c$ to $(H^{-1}\Phi^{-1},-1)c$. The conjugation equation above and $(-1)^{1-n}(-1)^{n-1}=1$ verify both relations. See [Buzzard–Gee §8.3](https://www.ma.imperial.ac.uk/~tsg/Index_files/bgagsvn.pdf#page=40) and [UNITARY-ARITHMETIC §3](https://github.com/jawest/langlands-atg/blob/bca37f762bdc3f5c3543fcb8283af7110516cdaf/research/reductive-reciprocity/FIELD-CUT-UNITARY-ARITHMETIC.md). The cyclotomic coordinate is $e$. The pairing multiplier above is on $\Gamma_E$.

**Intrinsic limits.** A semisimple realization with this $R^{ss}$ has zero ordinary nilpotent everywhere, including over $\ell$. Therefore it cannot realize even one negative place in §4. Allowing all geometric extensions without quotienting also fails to give an inverse bijection. Unit Kummer directions can change the global representation while preserving every ordinary WD class. At collisions even the assignment of the joined copy to a particular global character is invisible. The obstruction applies to semisimple realizations of the specified support, and gives no nonexistence statement for mixed motives. The construction uses Kummer extensions, with no assertion that a canonical motivic extension is selected by a tensor. Compare [POLARIZED-STRINGS §§1–3](https://github.com/jawest/langlands-atg/blob/bca37f762bdc3f5c3543fcb8283af7110516cdaf/research/reductive-reciprocity/FIELD-CUT-POLARIZED-STRINGS.md).

### 6. Two nontrivial doubles, two negative places and a dyadic collision

Let $F=\mathbf Q(\sqrt3)$, $E=F(i)=\mathbf Q(\zeta_{12})$, and take the Hermitian matrix $\mathrm{diag}(1,1,1,59)$. The extension is unramified at finite places since $144=D_E=D_F^2$. The primes $v_+,v_-$ above 59 are split from $\mathbf Q$ to $F$ and inert in $E/F$, since $11^2\equiv3\bmod59$ and $59\equiv3\bmod4$. The relative signs are negative precisely there by the valuation criterion, and the two real forms are positive definite. The prime $\mathfrak d$ above 2 is inert in $E/F$ since $\mathbf Q_2(\sqrt3)\ne\mathbf Q_2(i)$ and the relative extension is unramified.

Make a character $\xi$ on $x/\bar x$ with exponent four on the two real norm-one circles using embeddings fixing $i$, and order five on the norm-one residue group of order 60 at both $v_\pm$. Use trivial restrictions on other finite integral groups. This is consistent on rational norm-one units, which are $\mu_{12}$ by Kronecker. The two embeddings act by $1,5$ and $4(1+5)=24$, while order five kills these roots. The character on this compact subgroup modulo rational points extends by abelian character extension, and pullback by $x/\bar x$ kills base idèles. At inert places the map on units surjects onto local norm-one units. Take the two doubles of $\xi,\xi^2$, distinct and both nontrivial at each negative place. Elsewhere nonsplit they both restrict trivially. The ordered infinity entries are $(17,15,9,7)/2$, giving highest weight $(7,7,5,5)$ twice. Any positive multiple of four in place of four yields another regular example.

Use bit 10 for a join on $\xi$, bit 01 for one on $\xi^2$. With no other switches both negative choices must agree. With just one collision switch at $\mathfrak d$ they must differ. The latter condition comes from adding **11** to the global equations for one local arrow. Here are explicit Kummer representatives, writing $p_\pm=-4\pm5\sqrt3$ with norms $-59$ and product $-59$, and numbering the primes by the generators.

| At $v_+,v_-$ | At $\mathfrak d$ | $(b_1,b_2)$ | Multiplicity |
|---|---|---|---|
| 10,10 | 0 | $(59,1)$ | 1 |
| 10,01 | 0 | $(p_+,p_-)$ | 0 |
| 10,01 | 1 | $(2p_+,p_-)$ or $(p_+,2p_-)$ | 1 |
| 10,10 | 1 | $(118,1)$ | 0 |
| 10,01 | rank two | $(2p_+,2p_-)$ | excluded locally |

For the third row, counting the actual valuations separately by index gives odd support size for one of the two indices, even for the other. That rule would wrongly reject the tensor. The two assignments give inequivalent global representations since the four endpoint characters are distinct and the extension classes differ in their valuation supports on a fixed pair. They yield identical ordinary WD classes everywhere. More strongly, replacing 59 in the first row by $59(2+\sqrt3)^j$ for integers $j$ gives infinitely many inequivalent realizations of the same tensor. Isomorphism of a nonsplit two-line extension with distinct ends requires proportional Kummer classes. Valuation fixes the scalar, and the infinite-order unit survives rational Kummer theory by the unit theorem and injectivity of restriction via corestriction. The endpoint pairs cannot be interchanged by a global intertwiner. These are failures of injectivity even with global labels fixed and with the full collection of ordinary WD classes, including at the coefficient prime.

### 7. Finite controls

The following independent checks test the second-difference inversion on a bounded interval, residue and norm data, scalar conditions and the collision rule. They do not certify theta or LLC inputs.

~~~python
from itertools import product
from math import gcd
seen = set()
for a in product(range(3), repeat=7):
    v = (0,0)+a+(0,0)
    div = tuple(2*v[j]-v[j-1]-v[j+1] for j in range(1,len(v)-1))
    assert div not in seen
    seen.add(div)
assert len(seen)==3**7
assert {a for a in range(59) if a*a%59==3}=={11,48}
assert 59%4==3 and (-4)**2-3*5**2==-59
assert gcd(12,5)==1 and 60%5==0 and 4*(1+5)%12==0
assert [(a,(-4+5*a)%59,(-4-5*a)%59) for a in (11,48)]==[
    (11,51,0),(48,0,51)]
assert [(x-y)//2 for x,y in zip((17,15,9,7),(3,1,-1,-3))]==[7,7,5,5]
for z in ((1,1),(0,)):
    for d in (0,1):
        choices = [x for x in product((0,1),repeat=len(z))
                   if sum(a*b for a,b in zip(x,z))%2==d]
        assert len(choices)==(2 if len(z)==2 or d==0 else 0)
for u,v,c in product((1,2),(1,2),(0,1)):
    assert ((u^v^(3*c))==0)==((u==v) != bool(c))
assert all((1^2^j)!=0 for j in (1,2)) and (1^2^3)==0
print("all controls passed")
~~~

The all-double hypothesis is essential to the short inversion in §3. A longer interval permits other shifted discrete segments. With singletons the ordinary rank data may miss independent label bits. For higher-degree bare cusps (5) is a local spectral statement. Producing a global polarized extension realizing its individual arrows can require more than scalar Kummer classes, and is not a consequence of Plancherel comparison.
