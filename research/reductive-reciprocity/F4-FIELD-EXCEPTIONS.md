# Field hypotheses and the three exceptional F₄ closures

**Update (branch `review/claude-f4-hilbert-shift`).** The claim in §4 that only dyadic *residue* degrees enter was wrong at ramified places; it is corrected below, with $\mathbf Q(\sqrt2)$ and $x^3-6x-2$ as tests. [F4-HILBERT-SHIFT.md](F4-HILBERT-SHIFT.md) removes the regular-end obstruction for principal witnesses of **parallel** weight over many totally real fields.

**Conditional note, for review.** This note continues [the one-place test](F4-ONE-PLACE-TEST.md). It asks whether a hypothesis on the number field can replace the signed rank comparison at 2 ([Hypothesis 65.1][H651]) in the split F₄ transfer theorem ([XXVI.A, Theorem 65.2][T652]), for the tuples that the one-place test cannot reach. The manuscripts of [openai/math at a2bbc6f][repo] (XXVI.A, XXII) are treated as **conditional inputs**. Nothing here verifies them. Classical facts outside the manuscripts are named where they are used.

**Answers in brief.**

1. **No hypothesis on F alone removes the comparison** (Theorem 1). A witness of type (i) or (ii) keeps its type under every finite extension. It never factors through Weil and has trivial centralizer. Over every field, every member of its packet has multiplicity $h_F\cdot(\text{local dimensions})$. Hypothesis 65.1 is posed over a top field that contains $\mu_8$. Its sufficient inputs also use $\mu_{48}$ and dyadic local degrees $>g^2$. So the signature of $F$ and the splitting of 2 in $F$ are not among its data.
2. **The field does control one part of Hypothesis 65.1** (Theorems 2–3). Its item (3) is the three-block sign comparison, and it brings in the ranks for $D_{10}$ and $D_{15}$. Item (3) is needed only when the dyadic residual class $t$ has no regular classical orthogonal lift ("end"). In that case the original argument goes through Lemma 65.3 instead. Whether the natural Frobenius-twisted lift is regular depends on $F$ only through how dyadic Frobenius permutes the archimedean embeddings. Type (ii) prefers fields where 2 splits. Type (i) can *never* use the natural lift over a field with a dyadic place of local degree one ($F_v=\mathbf Q_2$), in particular over $\mathbf Q$, and it works for example over $\mathbf Q(\sqrt5)$ at Hilbert weight $(2,6)$.
3. **Witnesses from $\mathbf Q$ avoid item (3) over every field** (Corollary 4). If the witness restricts from $\mathbf Q$, and in type (i) comes from a non-CM newform, a regular end exists over every $F$. It comes either from a solvable residual image ($t=o$) or from a Deligne–Serre weight shift by $E_4\equiv1\pmod{16}$.
4. **Exact descent** (Proposition 6). Through a cyclic step of prime degree $p$, $n_F\equiv n_K\pmod p$ and $0\le n_F\le n_K$. Occurrence upstairs does not descend by itself.

**Strongest supported claim.** For every number field $F$ and every exceptional witness that admits a regular end of class $t$, the conclusion of Theorem 65.2 follows from items (1) and (2) of Hypothesis 65.1 on a one-class $D_5$ diagram with one classical end. Over every $F$, this covers every type (i) witness restricted from a non-CM newform over $\mathbf Q$ and every type (ii) witness restricted from $\mathbf Q$. Item (3), the $D_{10}$ and $D_{15}$ ranks, four of the five auxiliary ends, and Lemma 65.3 are then not used. **No field hypothesis removes the two remaining comparisons.**

**First remaining gap.** The one-class $D_5$ rank transport (T1 in §3): the signed Euler rank at a full $D_5$ vertex above the fold's rank-five residual factorization must equal the classical multiplicity one at the regular end. Right after it comes the $E_6$-Levi comparison (T2). These are items (1) and (2) of [Hypothesis 123.12][H12312] on the reduced diagram. Both are arithmetic comparisons of patched homology at 2 over the top field.

---

## 0. Setting and three kinds of input

Let $F$ be a number field, $H$ split F₄ over $F$, $D=F_4(\mathbf C)$ and $P$ its 26-dimensional module. A **witness of type (i) or (ii)** is a bounded elliptic ordinary $r:Z_F\to D$ with regular root-integral archimedean exponents. Its Zariski closure $Q$ is either the principal $\mathrm{PGL}_2$ (type i) or one of $X\times G_2$, $X\times Y$ (type ii) in [Proposition 123.2][P1232]. These are exactly the witnesses for which [Theorem 65.2][T652] asks for Hypothesis 65.1 (see the [proof][T652proof]).

**Labels.** In type (i) the exponent at an embedding $\tau$ is $n_\tau\rho^\vee$, with $\rho^\vee=(8,3,2,1)$ in the coordinates of [§123][L1231] and $n_\tau\in\mathbf Z_{>0}$. In type (ii), $n_\tau$ is the label of the three of $X$, so its weights are $0,\pm n_\tau$. Write $w_1(\tau)<w_2(\tau)<w_3(\tau)$ for the positive weights of the seven on the second factor. For $Y$ these are $(m,2m,3m)$; for $G_2$ with simple labels $p,q$ they are $(p,p+q,2p+q)$. From the branching $P=(5,1)\oplus(3,7)$ and $\mathfrak d=(3,1)\oplus(1,14)\oplus(5,7)$ of [Lemma 123.1][L1231] (check [B]):
$$
\text{regular in }F_4\iff n_\tau\notin\{w_i(\tau)\}\ \text{and}\ 2n_\tau\notin\{w_i(\tau)\}\quad\text{at every }\tau .
$$

**Dyadic data.** Fix the dyadic coefficient comparison $\iota:\overline{\mathbf Q}\to\overline{\mathbf Q}_2$. Let $D_\iota\subset\mathrm{Gal}(\overline{\mathbf Q}/\mathbf Q)$ be its decomposition group. Let $\nu(g)\in\hat{\mathbf Z}$ be defined by $g$ acting on $\overline{\mathbf F}_2$ as $x\mapsto x^{2^{\nu(g)}}$. Then $D_\iota$ acts on $\mathrm{Hom}(F,\mathbf C)=\mathrm{Hom}(F,\overline{\mathbf Q})$ by $\tau\mapsto g\tau$. On the embeddings through an unramified dyadic place of residue degree $f_v$, every $g$ acts as rotation by $\nu(g)$ modulo $f_v$.

We keep three kinds of input separate and tag steps with them.

* **(P) Proper-image transfer.** [XXII, Proposition 298.1][X2981] reduces a proper image to the pinned count $N-R+Rh$ at a bounded elliptic witness. [Theorem 65.2][T652] computes that count through Hypothesis 65.1.
* **(D) Dense descent.** This means moving occurrence between settings by density. One instance is the dense-projection branch of the [proof of 65.2][T652proof], which passes to a direct factor. The instance relevant here is [Lemma 123.25][L12325], which descends a count through cyclic steps of prime degree by a twisted trace. It uses density of $r(\ker(Z_F\to W_F))$ in $Q$ and $Z_D(Q)=1$.
* **(G) Galois reciprocity.** Companions at $\iota$, their reductions and Frobenius twists ([Props. 123.5][P1235], [123.6][P1236]; [Lemma 123.8][L1238]), and Hodge–Tate labels matching archimedean exponents ([Lemma 123.9][L1239]).

## 1. What depends on the field and what on the image

| Ingredient | Controlled by the image $Q$ | Role of the ground field $F$ |
|---|---|---|
| whether Hypothesis 65.1 is invoked | only $Q\in\{$(i),(ii)$\}$ ([proof of 65.2][T652proof]) | none: the type persists under extension (Thm 1a) |
| one-place test | fails for every (i)/(ii) tuple ([one-place note §1](F4-ONE-PLACE-TEST.md)) | only through residue degrees ($t_v=t_p^{f_v}$) for other images |
| pinned count | $N=R=1$, count $=h$ ([298.1][X2981], [123.3][P1233]) | $h_F$ is unknown; no formula in terms of $F$ |
| unconditional unit theorem | $Q$ never factors through Weil ([123.2][P1232]) | none |
| top field of 65.1 | — | erased: $K\supseteq F(\mu_8)$ (with $\mu_{48}$ and dyadic local degree $>g^2$ for the sufficient inputs), no real places |
| classes $t,x,y,q,w$ | via the residual image of $r$ | only by restriction: a solvable residual image can be killed (Thm 3a) |
| labels of the twisted companion | — | **yes**: the $D_\iota$-permutation of $\mathrm{Hom}(F,\mathbf C)$ (Thm 3b) |
| descent | $Z_D(Q)=1$ and density | any tower of prime-cyclic steps; only $n\bmod p$ descends (Prop 6) |

Only two rows can feel the field: the residual classes, through restriction, and the labels of the twisted companion. Both concern item (3).

## 2. Theorem 1: field insensitivity of the exceptional obstruction

**Theorem 1.** Let $r$ be a witness of type (i) or (ii) over $F$. For every finite extension $E/F$, subject to the manuscripts:

(a) $r|_{Z_E}$ is a witness of the same type, with the same closure $Q$, $Z_D(Q)=1$, and the unique bounded ordinary class with its exterior.

(b) It fails the one-place test at every place of $E$.

(c) None of the hypothesis-free mechanisms applies to it. These are: a positive-dimensional centralizer (the Levi route of [298.1][X2981]); a nontrivial finite centralizer ($N-R>0$); a $Q$-stable finite-image line or orthogonal plane in $P$ ([XXII, Theorem 279.5][X2795]); factorization through $W_E$ ([XXVI.A, Theorems 1.1][T11] and [6.2][T62]); case (iii) ([Theorems 120.1][T1201] and [121.34][T12134]); and dense projection (first paragraph of the [proof of 65.2][T652proof]). Routes through $B_4$ or $A_1C_3$ are also excluded, such as the $\mathrm{PGSp}_8$ endoscopic route of [split-f4-endoscopic-existence.md](split-f4-endoscopic-existence.md). Both subgroups have central involutions, and $Z_D(Q)=1$.

(d) For every irreducible $\pi$ at the tuple on split F₄ over $E$,
$$
m_{\rm disc}(\pi)=h_E(r|_{Z_E})\cdot d(\pi),
$$
where $d(\pi)$ is the dimension of the tensor of local enhancement spaces. Strict transfer at the tuple over $E$ holds if and only if $h_E\ge1$.

(e) Hypothesis 65.1 is posed over a top field $K$ that contains $\mu_8$ (its preamble, [§65][RAG]). For its sufficient inputs [123.12][H12312], $K$ also contains $\mu_{48}$ ([synthesis][SYN]) and has $[K_w:\mathbf Q_2]>g^2$ for every group in the diagram ([§69][S69]). Hence $K$ has no real place, and every dyadic completion contains $\mathbf Q_2(\mu_8)$, with ramification index divisible by 4. Signature, splitting type of 2 and dyadic local degrees of $E$ do not occur among its data.

*Proof.* (a) By [XXII, ll. 270–272][XZF], $Z_E$ is the inverse image of $W_E$ in $Z_F$, so $\ker(Z_E\to W_E)=\ker(Z_F\to W_F)$. By the last sentence of [Prop 123.2][P1232], the kernel image is dense in $Q$. So the closure is unchanged. [Prop 123.3][P1233] states that uniqueness and the centralizer statement persist under every finite extension. (b) The one-place note's argument concerns $Q$ and its torus only. (c) The listed mechanisms need respectively $\dim Z_D(Q)>0$, $Z_D(Q)\ne1$, a finite line or plane (excluded by hypothesis in [123.2][P1232]), a virtually abelian image, $Q\subset J^+$, or $Q=D$. A subgroup of $B_4$ or $A_1C_3$ commutes with the central involution. (d) In [XXII, Cor. 221.3][X2213], $S^+(p)=Z_D(q)=1$ and there is a single index ([123.3][P1233], whose proof excludes Arthur actions). So the deficit formula gives $d(\pi)\,n-m_{\rm disc}(\pi)=0$ with $n=h$ by [298.1][X2981]. (e) This is read off the cited lines. $\square$

**Existence over every field.** Every $F$ carries type (i) and (ii) witnesses that come from transfer problems. Restrict to $Z_F$ the witnesses over $\mathbf Q$ built from level-one eigenforms, and base-change the *source* as in [§4 of the one-place note](F4-ONE-PLACE-TEST.md). This uses [XXII, Theorem 1.1][X11], or classical base change when $F/\mathbf Q$ is solvable. Type (i) arises from $\mathrm{ad}(\Delta)$ with the principal map, with labels $n_\tau=11$. Type (ii) arises from $X\times Y$ at weights $(16,12)$, with $n=15$, $w=(11,22,33)$ and $30\notin w$; it is regular by check [B]. So a field hypothesis cannot *exclude* the exceptional closures either.

So within the manuscripts, at every (i)/(ii) witness over every field, positivity of $h$ comes only from Hypothesis 65.1 (via [Lemma 65.4][L654] and [Lemma 123.25][L12325]) or from the reductions below. *(P), (D).*

## 3. Theorem 2: one regular end removes item (3)

[Section 65][CLS] defines $U_3=[\overline{A_3(a)}^{(j)}]$ and $V_7=[\overline B]$, with $j=3$ in type (i) and $j=1$ in type (ii), and $t=U_3+V_7$. The fold's reduction factors through the derived $\mathrm{Spin}_{10}$ of an end-node Levi of $E_6$ with vector class $t$. The manuscript says "there is no need for a regular orthogonal lift of the sum $t$". Under [Regular comparison points][RCP] it observes that the two characteristic-zero modules give a singular sum in type (i). It then recovers $c(t)$ from five other classes through the three-block identity of [Lemma 65.3][L653]. That identity is the only use of item (3). The singularity is right for untwisted labels, so over $\mathbf Q$ or whenever the twist fixes every embedding. Over other fields the Frobenius twist moves the labels (Theorem 3b).

**Definition.** A **regular end for $t$** is a bounded orthogonal parameter $\varphi$ into $\mathrm{SO}_{10}$ over a field reached from $F$ by prime-cyclic steps, such that:

* (E1) it is regular root-integral of type $D_5$ at every embedding;
* (E2) its vector is a sum of two inequivalent odd-dimensional orthogonal irreducibles on the compact kernel, of dimensions $3+7$ or $1+9$;
* (E3) its residual vector class at $\iota$ on the common quotient $\Delta$ is $t$.

These are the properties of the five ends of [Lemma 123.8][L1238].

**Theorem 2.** Let $r$ be of type (i) or (ii), and suppose a regular end $\varphi$ for $t$ exists. Then the conclusion of Theorem 65.2 at $r$ follows from the following two statements over the top field $K$.

* **(T1)** On the connected $D_5$ diagram formed by full integral tuples above the fold's rank-five factorization and above the reduction of $\varphi$, with the frame changes of [Lemma 123.11][L12311] joining them and $\varphi$ as the only classical end, the signed Euler ranks exist and agree. At $\varphi$ they equal its pinned multiplicity.
* **(T2)** Item (2) of Hypothesis 65.1: the full $E_6$ rank at the fold equals the pinned multiplicity of $gr|_{Z_K}$, and its absolute value equals $|c(t)|$.

Items (1) and (2) of [Hypothesis 123.12][H12312] on this diagram imply (T1) and (T2), by the proofs of [Prop 123.13(a),(b)][SYN]. The following are **not** used: item (3), the classes $o,2o,x,y,q,w$ and their two- and three-block sums, the auxiliaries of [Lemma 123.7][L1237], the groups $D_{10}$ and $D_{15}$, and Lemma 65.3. The local-degree threshold of [§69][S69] drops from $435^2$ (for $D_{15}$) to $78^2$ (for $E_6$).

*Proof.*
1. The end $\varphi$ is admissible. By (E2), the centralizer in $\mathrm{SO}_{10}$ is $\{(\epsilon_1,\epsilon_2):\epsilon_1\epsilon_2=1\}=\{\pm1\}$, as in the proof of [123.8][L1238]. After [Lemma 123.9][L1239] the closure is connected. By (E1) and (E2), the image conditions listed in the [synthesis][SYN] hold. So [Prop 123.10][P12310] gives pinned multiplicity $m=1$ in type $D$, with sign $(-1)^{ud/2}=1$ since $4\mid d$.
2. By (T1), the rank at the fold's rank-five factorization is $c(t)=c(\varphi)=1$.
3. By (T2), the pinned multiplicity of $gr|_{Z_K}$ on split adjoint $E_6$ is $1$.
4. [Lemma 123.25][L12325] gives pinned count $1$ over $F$, and the case (i)/(ii) paragraph of the [proof of 65.2][T652proof] concludes.

Step 2 replaces the use of [Lemma 65.3][L653] inside [Lemma 65.4][L654]. *(P), (D), (G).* $\square$

If $t=o$, the reduced diagram is literally a subdiagram of the one in Hypothesis 65.1, with end $\mathbf1\oplus B_9$. Then (T1) and (T2) are items (1) and (2) of Hypothesis 65.1 at the single class $o$. In general $\varphi$ is a new end of the same kind as $x$. So (T1) is the same kind of input as item (1), not a logical consequence of it.

## 4. Theorem 3: where regular ends come from

**Galois conjugates.** For $g\in D_\iota$, let $a^{[g]}$ be the parameter whose companion at $\iota$ is the companion of $a$ at $\iota\circ g$. This is the construction of [Lemma 123.8][L1238] ("precompose the coefficient comparison…"). Write $\sigma_g=\iota g\iota^{-1}$. The companion is then $\sigma_g\circ\rho_{a,\iota}$, so:

* its reduction is $\bar a^{(\nu(g))}$;
* its label at $\tau$ is $n(g^{-1}\tau)$.

For the labels: twisting coefficients by $\sigma$ permutes the factors of $F\otimes\overline{\mathbf Q}_2=\prod_\tau\overline{\mathbf Q}_2$ in $D_{\rm HT}$. So $\mathrm{HT}_{\sigma\tau}(\sigma\circ\rho)=\mathrm{HT}_\tau(\rho)$. *(G)*

**Theorem 3.** A regular end for $t$ exists in each of the following cases.

**(a) Solvable residual image.** Suppose the image of the semisimplified residual projective representation at $\iota$ is solvable. In type (ii), this must hold for both projections. Then a prime-cyclic tower to its splitting field makes $U_3$ and $V_7$ trivial, so $t=o$, and $\varphi=\mathbf1\oplus B_9$ from [Lemma 123.8][L1238] is a regular end. Then also $x=y=q=w=o$, so item (3) is vacuous. This holds whenever the residual image is reducible, dihedral or $\mathrm{PGL}_2(\mathbf F_2)$. It also holds at level one, by the mod-2 nilpotence already used in [Lemma 123.7][L1237]. *(G), (D).*

**(b) Natural twisted lift.** Suppose there is a $g\in D_\iota$ with $\nu(g)=j$ such that for every $\tau\in\mathrm{Hom}(F,\mathbf C)$:
$$
\text{(i)}\ \ n(g^{-1}\tau)\notin\{n(\tau),2n(\tau),3n(\tau)\},\qquad
\text{(ii)}\ \ n(g^{-1}\tau)\notin\{w_1(\tau),w_2(\tau),w_3(\tau)\}.
$$
Then $\varphi_t=A_3(a^{[g]})\oplus B$ is a regular end. Here $B=A_7(a)$ in type (i) and the second seven in type (ii).

*Proof.* The reduction of $A_3(a^{[g]})$ has class $U_3$, and the reduction of $B$ has class $V_7$, so (E3) holds. The $D_5$ labels at $\tau$ are $\{n(g^{-1}\tau)\}\cup\{w_i(\tau)\}$ together with a zero. These are distinct and nonzero exactly under the displayed condition (check [C]), which gives (E1). For (E2), both summands are irreducible on the compact kernel by density. They are inequivalent by dimension. The joint closure is a product. In type (i), a graph would force $a^{[g]}\simeq a$ and hence equal labels. In type (ii), a graph would identify $a^{[g]}$ with the $Y$-projection, which the labels also exclude, and $G_2$ is not a quotient of $\mathrm{PGL}_2$. $\square$

If the residual classes are stable under $\varphi^m$, any $g$ with $\nu(g)\equiv j\pmod m$ may be used.

**(c) Weight shift over $\mathbf Q$.** Let $f$ be a non-CM newform of level $N$, weight $k$ and character $\epsilon$, and put $n=k-1$. Let $a=\mathrm{ad}f$ with $\bar\rho_{f,\lambda}$ absolutely irreducible and not induced, where $\lambda\mid2$ is given by $\iota$. Take $s\in D_\iota$ with $\nu(s)=3$ and the conjugate newform $f^s$.

Since $E_4\equiv1\pmod{16}$ and $\ell^{k+4u-1}\equiv\ell^{k-1}\pmod 2$ for odd $\ell$, the form $f^sE_4^u$ reduces to a mod-$\lambda$ eigenform for all $T_\ell$ with $\ell\nmid2N$. The Deligne–Serre lifting lemma ([Lemme 6.11](http://www.numdam.org/item/ASENS_1974_4_7_4_507_0/)) then gives an eigenform $b\in S_{k+4u}(\Gamma_0(N),\epsilon)$ with $\bar\rho_b^{\rm ss}\simeq\bar\rho_f^{(3),\rm ss}$. It is non-CM because $\bar\rho_f$ is not induced. If $n+4u\notin\{n,2n,3n\}$, which holds for $u=1$ when $n$ is odd and for all $u>n/2$, then
$$
\varphi=A_3(b)\oplus A_7(a)
$$
is a regular end over $\mathbf Q$. It stays regular after restriction to every $F$, since the labels are parallel. As an automorphic parameter, it is $\mathrm{Sym}^2b\boxplus\mathrm{Sym}^6f$. Its existence can be taken from [XXII, Thm 1.1][X11], or classically from Gelbart–Jacquet, Newton–Thorne and Arthur. The multiplicity count is [Prop 123.10][P12310]. *(G); classical congruence input.*

**Corollary 4 (witnesses from $\mathbf Q$, every field).** Let $F$ be any number field. Let $r$ be a witness over $F$ restricted from a witness over $\mathbf Q$: of type (i) attached to a non-CM newform, or of type (ii) of either kind. Then $t$ has a regular end, so Theorem 2 applies.

*Proof.* In type (i), a solvable residual image falls under (a). Otherwise $\bar\rho_f$ is absolutely irreducible and not induced, and (c) applies. In type (ii) the labels are parallel, so (b) holds with any $g$ by regularity in $F_4$ (§0). $\square$

**Corollary 5 (which fields allow the natural lift).** This specializes (b) with the manuscript's choice $\nu(g)=j$, so $g^{-1}$ rotates by $-j$ at unramified places.

* **Type (ii).** If some $g$ with $\nu(g)=1$ fixes every embedding, the natural lift is regular for every type (ii) witness. This holds in particular if 2 splits completely in $F$. It also holds whenever the labels are constant on $D_\iota$-orbits. Otherwise the lift can fail. Over $\mathbf Q(\sqrt5)$, take $X$-labels $(5,1)$ and $Y$-labels $(1,7)$: the exponent is regular in $F_4$ at both embeddings, but the twisted lift is singular at the first (check [D]).
* **Type (i).** If $F$ has a dyadic place of local degree one ($F_v=\mathbf Q_2$), the natural lift is singular for *every* label pattern, because every $g$ fixes that embedding. This includes $\mathbf Q$ and any field in which 2 has a split factor. More generally it is singular whenever every $g$ with $\nu(g)=3$ fixes some embedding, or maps it to one with the same label. This happens at an unramified dyadic place of residue degree 3; an example is a cubic field with 2 inert. It *also* happens at the totally ramified cubic $x^3-6x-2$, whose residue degree is 1, where every such $g$ acts as a transposition. It also fails when the labels are constant on $D_\iota$-orbits.
* **Totally real versus CM.** For CM $F$, the $D_\iota$-action commutes with the CM involution, and the labels are conjugation-invariant. So the criterion is the one for $F^+$. In particular, imaginary quadratic fields never qualify for type (i).

| $F$ | 2 in $F$ | $\infty$ | type (i) natural lift | first odd labels found |
|---|---|---|---|---|
| $\mathbf Q$, $\mathbf Q(\sqrt{17})$ | split | real | never | — |
| $\mathbf Q(\sqrt{-7})$ | split | CM | never | — |
| $\mathbf Q(\sqrt{-3})$ | inert, $f=2$ | CM, $F^+=\mathbf Q$ | never (Frobenius = conjugation) | — |
| $\mathbf Q(\zeta_7)^+$, $\mathbf Q(\zeta_9)^+$ | inert, $f=3$ | real | never ($\nu=3$) | — |
| $\mathbf Q(\sqrt5)$ | inert, $f=2$ | real | yes | $(1,5)$: Hilbert weight $(2,6)$ |
| $\mathbf Q(\sqrt2)$ | ramified, $e=2$, $f=1$ | real | yes (a $g$ with $\nu=3$ swaps, through inertia) | $(1,5)$ |
| $\mathbf Q(\alpha)$, $\alpha^3-6\alpha-2=0$ | ramified, $e=3$, $f=1$ | real | never ($\nu$ odd: transpositions) | — |
| $\mathbf Q(\zeta_{11})^+$ | inert, $f=5$ | real | yes | $(1,1,5,5,3)$ |
| $\mathbf Q(\zeta_{13})^+$ | inert, $f=6$ | real | yes | $(1,1,5,1,5,5)$ |
| $\mathbf Q(\zeta_5)$, $\mathbf Q(\sqrt5,\sqrt{-3})$ | $f=4$, resp. $f=2$ | CM, $F^+=\mathbf Q(\sqrt5)$ | yes | $(1,5)$ on $F^+$ |

The unramified rows are computed in check [D], on $\mathrm{Hom}(F,\mathbf C)=G/H$ for $F=\mathbf Q(\zeta_N)^H$, where dyadic Frobenius is multiplication by 2. The two ramified rows are check [C] of `check_f4_hilbert_shift.py`. The labels are listed in the script's coset order. "Odd" labels are those of paritious Hilbert weights $k_\tau=n_\tau+1$.

In answer to the question about **prescribed local degree at 2** (corrected): residue degrees do **not** suffice. What enters is, for each dyadic place $v$, the set of permutations of the $[F_v:\mathbf Q_2]$ embeddings through $v$ realized by $g\in\mathrm{Gal}(\overline{\mathbf Q}_2/\mathbf Q_2)$ with $\nu(g)=j$. This set is a coset of the image of inertia in the Galois group of the normal closure of $F_v$. At unramified $v$ it is the single rotation by $j$ modulo $f_v$. At ramified $v$ inertia enlarges it, and the outcome depends on more than $(e_v,f_v)$. For $\mathbf Q(\sqrt2)$ ($e=2$, $f=1$), both permutations occur for every $\nu$, so the swap is available and type (i) behaves as over $\mathbf Q(\sqrt5)$. For $x^3-6x-2$ ($e=3$, $f=1$), the normal closure of $F_v$ is $F_v(\sqrt5)$ with group $S_3$ and inertia $A_3$, so odd $\nu$ gives only transpositions and type (i) behaves as at a place of local degree one. At the top field, local degree enters only as the size threshold $[K_w:\mathbf Q_2]>g^2$, which towers always meet.

## 5. A concrete family on the excluded walls

**Principal Hilbert family.** Let $\pi$ be a non-CM cusp form on $\mathrm{PGL}_2$ over $F$ of weights $(k_\tau)$, with the principal map to F₄. The exponent at $\tau$ is $(k_\tau-1)\rho^\vee$, with simple gaps $(n,n,n,n)$. So it is regular and lies on the wall $a=c$ at **every** embedding. It also fails the finite test at every good place, because the two simple short roots have the same height (check [A]).

* Over $\mathbf Q(\sqrt5)$ at weight $(2,6)$, Frobenius swaps the two embeddings. The twisted lift has $D_5$ labels $(3,2,1,5,0)$ and $(15,10,5,1,0)$, both regular. So Theorem 2 applies through Theorem 3(b), with no residual or congruence assumption. Such forms exist at suitable level; none is needed specifically.
* At parallel weight, or over $\mathbf Q(\sqrt{17})$, the natural lift is singular. Corollary 4 still applies to base changes from $\mathbf Q$.

**Product family.** Take two level-one forms of weights $(k_1,k_2)$ with $n=k_1-1$ and $m=k_2-1$. The exponent is regular in $F_4$ if and only if $n,2n\notin\{m,2m,3m\}$; for example $(16,12)$. It always fails the one-place test, because $\pm n$ appears twice. The natural lift is regular over every $F$, and in addition $t=o$.

**Control: the walls themselves are harmless.** The four-form family of the [one-place note §3](F4-ONE-PLACE-TEST.md) at weights $(12,16,18,20)$ gives $x=(18,13,2,1)$. Its gaps are $(11,1,1,1)$, so it lies on the wall $d=b$ and fails the archimedean test, while still being regular. The finite test **passes** at $p=2,3,5,7,11,13$, for the Satake class and all its powers up to exponent 12. This is verified by reducing modulo a prime $\ell\approx10^9$ at which the Hecke polynomials split (check [E]). So over every number field with a place of residue degree at most 12 above one of these primes, the existing test already covers it. Its closure lies in long $D_4$, whose centre centralizes it. So Theorem 65.2 needs no comparison here anyway.

## 6. Proposition 6: exactly what descends

**Proposition 6.** Let $r$ be of type (i) or (ii) over $L$, let $K/L$ be cyclic of prime degree $p$, and let $n_L$, $n_K$ be the pinned counts. Then
$$
n_L\equiv n_K\pmod p,\qquad 0\le n_L\le n_K .
$$
In particular:

* $n_K=1$ implies $n_L=1$ (this is [Lemma 123.25][L12325]);
* $p\nmid n_K$ implies $n_L\ge1$;
* along a tower with $n_K<\min p_i$, the count is unchanged.

When $p\mid n_K$, the value $n_L=0$ is not excluded.

*Proof.* The proof of [123.25][L12325] uses [XXII, Prop 215.5][X2155] and Shapiro's lemma. It identifies $n_L$ with the trace, on the $n_K$-dimensional multiplicity space upstairs, of the Whittaker-normalized generator $\gamma$, and $\gamma^p=1$ there. A sum of $n_K$ roots of unity of order $p$ that is an integer is congruent to $n_K$ modulo $(1-\zeta)\cap\mathbf Z=p\mathbf Z$, and is at most $n_K$. Check [F] enumerates all cases with $p\le7$ and $n_K\le9$. *(D).* $\square$

So "occurrence after extension" descends only when the upstairs count is known modulo the step degree. This note never uses more than that.

## 7. The remaining gap and the smallest further datum

**For item (3).** No local datum is needed beyond a regular end. The purely local route is Theorem 3(b): archimedean labels that avoid $\{n,2n,3n\}$ (type i) or $\{w_i\}$ (type ii) along the dyadic Frobenius permutation. Over $\mathbf Q$, and for restrictions from $\mathbf Q$, a regular end always exists (Corollary 4). This uses Deligne–Serre and the manuscripts' companions, but not Hypothesis 65.1. For witnesses native to $F$ with a nonsolvable residual image and labels failing the criterion, a Hilbert analogue of (c) would be needed. This note does not supply one.

**For (T1) and (T2).** **No local datum can work.** By Theorem 1(d), every local choice multiplies the same global factor $h$. The smallest sufficient further input is global: at one top field $K$ of a prime-cyclic tower over $F$, either $n_K=1$, or more generally $1\le n_K<\min p_i$ (Proposition 6). Theorem 2 derives $n_K=1$ from (T1) and (T2).

**First remaining gap: (T1).** It is the equality of the signed Euler rank at a full $D_5$ vertex over the fold's rank-five factorization with the classical multiplicity one at the regular end. These two tuples are joined by the specializations of [Lemma 123.11][L12311]. It needs the arithmetic inputs of [Theorem 117.2][T1172] on a single $D_5$ component. (T2) comes next: the $E_6$-to-Levi factor $27^{|S|}$ of [Theorem 118.7][T1187] and its hypotheses, together with the $E_6$ classical end. Neither comparison involves the signature of $F$ or the splitting of 2 in $F$.

## 8. Reproducible check

Run `python3 -I check_f4_field_exceptions.py` in this directory. It uses the standard library only, takes about one second and performs 10,767 checks:

* [A] the 96-vector orbit and the eight walls, against the archimedean test on 1,440 gap vectors; the principal exponent lies on a wall;
* [B] the product branching and the regularity criteria for $X\times Y$ and $X\times G_2$; regularity in $F_4$ makes the untwisted $3+7$ lift regular; the residual weight bookkeeping of Props. 123.5 and 123.6;
* [C] the $D_5$ criteria and the weight shift;
* [D] dyadic Frobenius on ten abelian fields, the type (i) table above, and the failing type (ii) example over $\mathbf Q(\sqrt5)$;
* [E] level-one $q$-expansions, Hecke relations, $E_4\equiv1\pmod{16}$, and the finite test on the wall control and on the principal family;
* [F] the congruence in Proposition 6;
* [G] the thresholds $g^2$.

The finite test only gives nonvanishing of one reduction of the discriminant. The theorems above do not depend on the finite samples.

[repo]: https://github.com/openai/math/tree/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026
[H651]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L52107-L52135
[T652]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L52145-L52170
[CLS]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L52012-L52062
[RAG]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L52064-L52075
[L653]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L52206-L52250
[L654]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L52252-L52277
[S69]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L53790-L53800
[T1172]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L79783-L79819
[T1187]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L80156-L80167
[T1201]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L82060-L82069
[T12134]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L87897-L87903
[L1231]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L89223-L89305
[P1232]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L89307-L89425
[P1233]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L89434-L89531
[P1235]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L89594-L89683
[P1236]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L89688-L89752
[RCP]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L89755-L89776
[L1237]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L89778-L89837
[L1238]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L89839-L89878
[L1239]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L89905-L90021
[P12310]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L90023-L90168
[L12311]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L90175-L90214
[H12312]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L90227-L90254
[SYN]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L91619-L91700
[L12325]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L91767-L91812
[T652proof]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L91815-L91854
[T11]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L278-L306
[T62]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L9833-L9845
[X11]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L227-L248
[XZF]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L262-L276
[X2155]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L119208-L119222
[X2213]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L121758-L121800
[X2795]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L151873-L151877
[X2981]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L161393-L161441
