# Cuspidal occurrence on split adjoint E₆ with one depth-zero place

**Reviewed conditional paper result, 30 December 2026.** The common-Haar projection uses the explicit inverse-volume correction in §4. The stabilization and absolute local-transfer compatibilities in §1 are material retained prerequisites; this is a proper-image occurrence theorem, not dense or full reciprocity. The root, elliptic-torus, transfer-support and common-measure finite controls were independently checked, not a Lean verification of the analytic proof.

## The result

Let $G$ be the **split adjoint** group of type $E_6$ over $\mathbf Q$, with dual $E_{6,\mathrm{sc}}(\mathbf C)$. Fix $p=101$ (more generally a sufficiently large prime $p>13$). Use unitary normalization and geometric Frobenius. Here is an infinite proper-image family for the group in [the recognition note](split-e6.md).

**Theorem, conditional as in §1.** For every sufficiently large odd positive $k$ there exist unitary cuspidal representations $\Pi_6,\Pi_2$ on $\mathrm{GL}_6,\mathrm{GL}_2$ with trivial central characters, spherical away from $p$ at finite places, with the following data.

* The real parameters are sums of the two-dimensional representations $I_m=\operatorname{Ind}_{W_{\mathbf C}}^{W_{\mathbf R}}(z/|z|)^m$. Take $m=5k,3k,k$ on the first factor and $m=11k$ on the second.
* At $p$ take the irreducible tame parameters of §3, with inertia exponents $1/(p^3+1)$ and $2/(p+1)$ and the Frobenius signs specified there.

For **every** such pair there is a **cuspidal automorphic representation** $\pi$ on $G(\mathbf A)$ with the following properties.

1. At every finite $v\ne p$ it is spherical and
   $$
   s_v(\pi)=j\big(s_v(\Pi_6),s_v(\Pi_2)\big),\qquad
   j:\mathrm{SL}_6\times\mathrm{SL}_2\longrightarrow
        (\mathrm{SL}_6\times\mathrm{SL}_2)/\Delta\mu_2
        \hookrightarrow E_{6,\mathrm{sc}} .
   \tag{1}
   $$
2. At $p$ it is depth-zero supercuspidal and contains one of the four parahoric types in §4.
3. At infinity it is a Whittaker-generic tempered representation with infinitesimal character the $E_6$-orbit of
   $$
   \Lambda_k=\tfrac k2(5,3,1,-1,-3,-5\,;\,11).
   \tag{2}
   $$
   Genericity here is local at infinity. There is no assertion of a nonzero global Whittaker integral.

For each $\ell\ne p$ and coefficient identification $\iota:\overline{\mathbf Q}_\ell\simeq\mathbf C$ there is a regular geometric $E_{6,\mathrm{sc}}$-valued parameter realizing (1) away from $p,\ell$. It has **finite centralizer** already on the decomposition group at $p$, under the all-finite GL comparison. It lies in a proper endoscopic subgroup and in no proper Levi. This is weak arithmetic occurrence. The test at $p$ does not require or prove a ramified exceptional local Langlands correspondence. The threshold in $k$ is existential.

The key move is to put the difference of packet tests at **a finite prime**. Split $E_6(\mathbf R)$ has maximal compact Lie algebra of type $C_4$, of rank four versus six, hence no compact Cartan and no discrete series. Equivalently a compact real Cartan would require inversion in the Weyl group. This is impossible since the Weyl group acts trivially on $P/Q$ of order three, where $P$ denotes the weight lattice. The equal-rank real forms, including the quasi-split $E_{6(2)}$ with compact algebra $A_5+A_1$, require the other real inner class. A discrete-series argument there would concern a different global group. Here real tempered induction suffices. The finite test simultaneously forces cuspidality, kills the stable $G$ term, and leaves just one oriented transfer. This replaces the real isolation step in the [F₄](split-f4-endoscopic-existence.md), [E₇](split-e7-seven-forms.md) and [E₈](split-e8-endoscopic-existence.md) calculations.

## 1. Inputs and conventions

Here is the precise conditional boundary. No classification of exceptional automorphic representations is assumed.

**Stabilization.** Use ordinary untwisted discrete stabilization over $\mathbf Q$ for $G$ and the split $H$ of §2, in the following form. For $B=G,H$ write $I_{\nu,\mathrm{disc}}^B$ for the invariant discrete distribution at archimedean infinitesimal character $\nu$. Use

$$
 I_{\nu,\mathrm{disc}}^B(f)
  = S_{\nu,\mathrm{disc}}^B(f)
   +\sum_{\mathfrak e\ {\rm proper\ elliptic}}
       \iota(B,\mathfrak e)\!
       \sum_{\nu'\mapsto\nu} S_{\nu',\mathrm{disc}}^{B_{\mathfrak e}}(f^{\mathfrak e}).
\tag{3}
$$

We take as hypotheses these instances of (3), stability at each character, and the usual compatible local transfers, including auxiliary central data if needed. The tests have an arbitrary real Hecke function, a finite sum of Deligne–Lusztig functions at $p$, and spherical functions elsewhere. Use hyperspecial volume one, normalized spherical transfer by Satake pullback also at the small primes, vanishing for ramified data there, and product $L$-embeddings for split data. Use compatible global transfer factors and Whittaker-normalized real transfer. A common nonzero change of local normalization at $p$ is harmless and is removed in §4. We require the ordinary spectral expansion of $I$ including the usual proper-Levi terms. These terms will be zero, as will the residual spectrum. For (3) see [Arthur, A stable trace formula III, especially §4](https://annals.math.princeton.edu/wp-content/uploads/annals-v158-n3-p02.pdf#page=32) and [Kisin–Shin–Zhu §9.1](https://math.berkeley.edu/~swshin/KSZ.pdf#page=311). We explicitly retain the stabilization and normalization prerequisites for the isogeny types used here. We do not infer the full identity from Arthur's restricted test-space Proposition 4.2 alone.

Equivalently one can separate the indicated infinitesimal characters in the identity at imaginary norm zero using the usual archimedean multipliers. For fixed real compact types the real parts of unitary infinitesimal characters are bounded, and the cuspidal spectrum at bounded infinitesimal character, level and compact types is finite. The center of the enveloping algebra interpolates on the finite set of Weyl orbits. Transfer acts on multipliers by restriction along the infinitesimal-character map. In (3) this separation is part of the hypothesis. Finiteness at a *fixed* infinitesimal character also follows from finiteness of the real admissible dual there and Harish-Chandra finiteness for cusp forms.

**Classical inputs.** For the nonemptiness assertion about GL pairs use weight-aspect Plancherel on split odd special orthogonal groups, their local and global Arthur classification with the usual local compatibility (including the generic supercuspidal correspondence and real infinitesimal characters), and the standard GL local correspondence. We invoke the classical classification with its trace-formula prerequisites, not as a result about $E_6$. References and the precise application are in §5. The implication from a given GL pair to occurrence is independent of this globalization step.

**Pinned GL inputs.** At [constantterm/gln, 9924a35](https://github.com/constantterm/gln/tree/9924a353b78b2920c20fdf585ae0e302d6206451) take the following classical interpretations.

* [Ramanujan](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L23632) gives local temperedness of unitary GL cuspidals, used to read the localized classical Arthur parameters as tempered after ruling out longer strings.
* [Algebraic, Matching and AdicReciprocity.galois](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L23713-L23730) give geometric semisimple partners of $L$-algebraic GL families with cofinite matching. Use the rank-one class field normalization. We will twist before applying this clause.
* For the Hodge comparison and the all-finite refinement use [CompatibleAlong and models](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L23716-L23730), [IsobaricReciprocityFor](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L22460-L22476) and [Weil–Deligne](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/WeilDeligne/Statement.lean). In particular the comparison away from $\ell$ retains the monodromy operator. No GL-to-exceptional transfer is read into these clauses.

## 2. The endoscope and both central quotients

In $\{x\in\mathbf R^6:\sum x_i=0\}\oplus\mathbf R$ write $(x;y)$ with squared norm $\sum x_i^2+2y^2$. Put $\beta=(0;1)$. The roots are

$$
 e_i-e_j\ (i\ne j),\qquad \pm\beta,\qquad
 (\mathbf1_I-\tfrac12\mathbf1\,;\,\pm\tfrac12)\quad(|I|=3).
\tag{4}
$$

The five successive differences and the last root with $I=\{4,5,6\}$ and positive sign form an $E_6$ basis (chain with the extra node on the third). Indeed they have this Cartan matrix and their reflections generate the displayed 72 roots. Write $R=A_5\oplus\mathbf Z\beta$ for the first two root lattices and $Q$ for the whole root lattice. Adjoining the last simple root gives $[Q:R]=2$. The determinant of $Q$ is three. We use $Q$ as **cocharacters** of the dual torus since $\widehat G$ is simply connected.

Take $s=\beta(-1)$. Roots fixed by $s$ are exactly the first 32. Its centralizer $\widehat H$ is connected by Steinberg's connected centralizer theorem. The inclusion $R\subset Q$ gives the kernel of the covering by $\mathrm{SL}_6\times\mathrm{SL}_2$. The added half root exponentiates to $(-I_6,-I_2)$, proving (1). In this quotient $s$ is represented by $(I_6,-I_2)$. In particular the sign of a *single* factor cannot be dropped. We orient the six-space by the displayed coordinates, taking the standard weights to be the coordinate restrictions. Exchanging it with its dual does not change the classes for our symplectic sources. The primal character lattice of $H$ is $Q$, giving

$$
 H=(\mathrm{SL}_6\times\mathrm{SL}_2)/
    \{(\zeta I_6,\zeta^3 I_2):\zeta^6=1\},\qquad
 \kappa:H\longrightarrow J=\mathrm{PGL}_6\times\mathrm{PGL}_2.
\tag{5}
$$

Indeed the half root restricts on the covering center by $(z,t)\mapsto z^3t$. The kernel of $\kappa$ is $\mu_2$, and the dual of $\kappa$ is the first map in (1). For example, up to the dual choice the 27 restricts as $\wedge^2\mathbf6\oplus(\mathbf6^\vee\otimes\mathbf2)$, and the adjoint as the two adjoints plus $\wedge^3\mathbf6\otimes\mathbf2$. The latter follows from (4). For the former the 15 weights $e_i+e_j-\frac13\mathbf1$ and the twelve $(-e_i+\frac16\mathbf1\,;\,\pm\frac12)$ form a single minuscule orbit by reflection in the extra simple root and permutations. We always use (1) itself for the full class.

The dual centers have orders three and six. Any normalizer of $\widehat H$ fixes its unique central involution and hence belongs to $\widehat H$. Thus the relative outer order is one, and the split coefficient in (3) is $3/6=1/2$ by the normalization of (3), using [Kottwitz, Theorem 8.3.1 and Remark 8.4](https://math.uchicago.edu/~drinfeld/langlands/Kottwitz.pdf#page=23) and [KSZ (8.3.7.1)](https://math.berkeley.edu/~swshin/KSZ.pdf#page=307). Here we use the general coefficient convention, since the 1984 paper works under a simply connected derived-group hypothesis. Only strict positivity is needed.

## 3. A regular inertial pair and the elliptic torus

Let $w$ act by a six-cycle on the first coordinates and by negation on the last. It is a Weyl element of $H$ and $G$. Let $T$ be the common unramified torus over $\mathbf Q_p$ of this type. It is elliptic since $w$ has no fixed vectors. Its embeddings at the standard hyperspecial vertices come from the corresponding finite-field tori, with the same identification of the based ambient lattices over the unramified closure.

Put $M=p^3+1$ and $D=p^2-p+1$. On the standard six-space take tame inertia with exponents

$$
 (1,p,p^2,-1,-p,-p^2)/M
$$

in $\mathbf Q/\mathbf Z$, and on the two-space take $(2,-2)/(p+1)$. Use compatible roots of unity. Frobenius cycles the eigenlines in each case, with product of transition scalars **$-1$** on each cycle. Use the inverse cycling convention if using the inverse Frobenius generator. These define bounded Weil representations $\phi_{6,p},\phi_{2,p}$ with zero monodromy. Each orbit has full length, so the representations are irreducible. The signed cycles have determinant one. In each even dimension $2d$ use a skew form pairing the first $d$ basis vectors with their opposite partners, with $\langle e_i,e_{i+d}\rangle=1$ for $i\le d$ and all other independent entries zero. A shift with last transition $-1$ preserves this form. Thus these are symplectic parameters.

At $101$ one has $M=1030302$, $D=10101$, orbit lengths $6,2$ and character orders $1030302,51$ respectively. In particular $101^3=-1\bmod M$ and $101=-1\bmod 51$. The products of the inertia eigenvalues are one, and each even cycle has permutation determinant $-1$, explaining the other $-1$ above. The prime exceeds both Coxeter bounds $12,6$ and does not divide $|W_G|=51840$.

The image of a tame generator is regular in $\widehat G$. The roots outside the two factors evaluate additively to a triple sum divided by $M$ plus or minus $2D/M$. The absolute value of a triple numerator is at most $1+p+p^2<2D$, and $2D+1+p+p^2<M$. Within each factor the entries are distinct. In contrast, using numerator one in the rank-two exponent fails because $1-p+p^2=D$. Since $\widehat G$ is simply connected the centralizer of the regular inertia element is exactly the torus. The centralizer of the pair in $\widehat G$ is therefore $\widehat T^w$, of order

$$
 |\det(1-w)|=6\cdot 2=12.
\tag{6}
$$

Use finite torus duality to denote by $\theta$ the resulting character on the reduction $\overline T(\mathbf F_p)$. Explicitly, on the GL tori $\mathbf F_{p^6}^{\times},\mathbf F_{p^2}^{\times}$ take the characters of exponents $1/M,2/(p+1)$ with respect to compatible generators. They are trivial on scalar $\mathbf F_p^\times$, descend to the PGL tori and pull back by (5). This realizes exactly the inertia element above, by equivariance of torus duality. Inversion of both characters gives the same rational Weyl orbit by $w^3$. Regularity in $\widehat G$ gives trivial stabilizer even in the absolute Weyl group acting on the dual element. In particular the finite torus character is in general position for every parahoric reduction below.

## 4. A finite test with exactly one transfer

This is the isolation argument. Write $a_0:T\to G$ for the hyperspecial embedding. Rational conjugacy classes of *embeddings* in this stable class are indexed by

$$
 C=\ker[H^1(\mathbf Q_p,T)\longrightarrow H^1(\mathbf Q_p,G)],
 \qquad C^\vee=\widehat T^w/Z(\widehat G).
\tag{7}
$$

The parametrization by the kernel follows by taking the cocycle of a conjugating element, with the torus as stabilizer of the embedding. To compute its dual take the inverse image $T_{\rm sc}$ in the simply connected cover of the **primal** group. The image of $H^1(T_{\rm sc})$ in $H^1(T)$ is precisely the kernel in (7). One inclusion follows from local $H^1(G_{\rm sc})=1$ (Kneser–Bruhat–Tits), the other by mapping to $H^2(Z(G_{\rm sc}))$ in the two central extension sequences. By Tate–Nakayama duality the annihilator of that image is the kernel on fixed dual tori of $\widehat T\to\widehat T_{\rm sc}$, exactly $Z(\widehat G)$. Both fixed groups are finite by ellipticity. See also [Kottwitz, Stable trace formula, elliptic singular terms, §1](https://people.dm.unipi.it/maffei/didattica/seminario2020/Kottwitz1986.pdf). Thus $|C|=4$. Write $\bar s$ for the nontrivial image of $s$ in $C^\vee$. In fact the other two invariant root lines have alternating signs in their six half coordinates and either last sign. A six-cycle fixes no axis difference line, and a half root on a fixed line must go to its negative. The three lines give distinct nonidentity order-two classes. Two different root lines cannot coincide modulo $2Q$ since the squared norm of the difference of nonopposite distinct roots is at most six and $2Q$ has minimum eight. Multiplication by a central element of order three cannot interchange involutions. Thus $C$ is a Klein four group.

For $b\in C$ take an embedding $a_b$ of invariant $b$ relative to $a_0$. Its unramified elliptic apartment has a unique rational point, a vertex $x_b$, and the reduced torus is elliptic maximal in the connected reductive quotient there [Kaletha, Regular supercuspidal representations, Lemmas 3.4.2–3](https://arxiv.org/pdf/1602.03144#page=18). In particular we **vary the parahoric**. Let $F_b$ be the character of $R_{\overline T}^{\overline G_{x_b}}(\theta^{-1})$ inflated to the connected parahoric and extended by zero, in the virtual-character convention of [Kazhdan–Varshavsky (KV), §2.1.2](https://arxiv.org/pdf/0902.3426#page=11). Fix **one** $dg$ and put $P_b=G_{x_b}$ (connected parahoric), $v_b=dg(P_b)$, $v_0=1$. Form

$$
 f_p^0=\frac14\sum_{b\in C}\overline{\langle b,\bar s\rangle}\,\frac{F_b}{v_b} .
\tag{8}
$$

**Measure computation.** For each unramified datum $\mathfrak e$ fix one endoscopic hyperspecial $K'$ of volume $u$ under $dh$ and keep the quasi-split reference vertex, splitting, unramified embedding and base triple fixed. Write $D_b$ for exactly the weighted sum in [KV §2.2.4(e)](https://arxiv.org/pdf/0902.3426#page=12). By §2.2.4(a) the measures in that assertion are $dg/v_b,dh/u$. By [§§1.3.1–2](https://arxiv.org/pdf/0902.3426#page=9) the strong regular torus centralizers have maximal compact volume one, the quotient measure is group measure divided by centralizer measure, and stable orbital integrals are sums, without averaging. Thus, for matching classes,

$$
 u^{-1}SO_{\gamma'}^{dh}(D_b)
   = v_b^{-1}\sum_{\gamma}\Delta_{\rm KV}(\gamma',\gamma)
                      O_{\gamma}^{dg}(F_b).
$$

Changing torus measures compatibly by a factor $c_{\gamma'}$ divides **both** sides by it, including every rational class in the sum. Write the global convention locally in this same unnormalized orbital-integral equation, with the same $L$-embedding, as $\Delta=A_{\mathfrak e}\Delta_{\rm KV}$ (a change of absolute normalization, constant on matching pairs). Equivalently take KV here and account for the product normalization elsewhere. Then with common measures

$$
 F_b/v_b \longmapsto A_{\mathfrak e}D_b/u .
$$

No new normalization of $\Delta$ is made when $b$ changes. With normalized orbital integrals one must also convert the discriminant ratio in the factor. In particular the old unweighted sum would insert $v_b$ in the character orthogonality calculation.

In fact the three nonreference volumes here are all
$$
 \frac{P_{A_5}(p)P_{A_1}(p)}{P_{E_6}(p)},\qquad
 P_X(t)=\sum_{w'\in W_X}t^{\ell_X(w')}.
$$
To see this use the three lines above with roots $\alpha$ on which $w=-1$. In the split apartment with origin $x_0$ twist Frobenius by $\alpha(p)$ in the torus. These are unramified cocycles (norm zero on the cocharacter lattice) trivial in $G$ since $\alpha$ lifts to the simply connected cover. A trivializing conjugator over the unramified extension transports the resulting affine action to the building for the new embedding. The fixed point is $\pm\alpha/2$ according to translation convention. These classes and zero are distinct. Indeed a torus coboundary would have valuation in $(1-w)P$ on the primal adjoint cocharacters, requiring the corresponding half-root difference in $P$, hence in $Q$ by odd index, already excluded. The affine roots integral there have gradients perpendicular to $\alpha$ or equal to $\pm\alpha$, of type $A_5+A_1$ by Weyl conjugacy to $\beta$. Their rational form is split since the ambient group is split and each rational vertex lies in a split apartment. The index of an incident Iwahori in each connected parahoric is the flag count of its reductive quotient by Bruhat decomposition. All Iwahoris are conjugate, proving the ratio. In particular, writing $v$ for this common nonreference volume, omitting the correction in (8) would give coefficient $(1-v)/4$ even at the identity datum, in KV normalization with identical reference embeddings. The [joint check](check_outer_e6_occurrence.py) verifies both transforms with exact fractions at 101.

These functions are supercuspidal tests. In fact the general-position elliptic Deligne–Lusztig characters are irreducible cuspidal up to their rank signs [Deligne–Lusztig, Representations of reductive groups over finite fields, §§6–8](https://doi.org/10.2307/1971021). A representation containing the inflated type is depth-zero supercuspidal by the depth-zero construction [Moy–Prasad, Jacquet functors and unrefined minimal K-types](https://www.e-periodica.ch/cntmng?pid=com-001%3A1996%3A71%3A%3A10#page=2), also [Kaletha §3.4](https://arxiv.org/pdf/1602.03144#page=18). Concretely, compact induction from the parahoric is a finite sum of inductions of extensions or constituents over its finite-index normalizer, with compact center here. The cuspidality of the finite representation kills intertwining across distinct vertices by the proper parabolic in the reduction. Thus the type projector acts by zero on proper parabolic inductions. For the positive finite type $\tau_b$ of character parameter $\theta$ and Deligne–Lusztig rank sign $\epsilon_b$ this gives $F_b/v_b=\epsilon_b e_{\tau_b}/\dim\tau_b$, with $e_{\tau_b}$ the orthogonal type idempotent for $dg$.

**Lemma.** The stable projection of (8) on $G$ vanishes. Among global proper elliptic endoscopes unramified away from $p$ only (5) contributes. For the latter, at its reference hyperspecial vertex the transfer is a nonzero scalar times the character of $R_{\overline T}^{\overline H}(\theta^{-1})$ inflated by zero.

**Proof.** The hypotheses of [KV, Theorem 2.2.5 and Remark 2.2.6](https://arxiv.org/pdf/0902.3426#page=12) hold since $p$ exceeds the Coxeter number and is prime to the Weyl order. A ramified endoscopic group has zero transfer. For an unramified one the formula in §2.2.4(e) sums over matching embeddings into the hyperspecial reduction of the endoscope, up to rational conjugation there. The list is independent of $b$. For a fixed such embedding $a'$ let $s_{a'}\in\widehat T^w$ be its transported endoscopic element. For split data as used below the element is genuinely fixed. By [KV §1.2.6(ii)](https://arxiv.org/pdf/0902.3426#page=8), varying the first embedding and keeping the reference and endoscopic embeddings fixed multiplies its coefficient by

$$
 \langle b,\overline{s_{a'}}\rangle^{\pm1}.
$$

The initial coefficient is nonzero. Orthogonality in (8) therefore retains precisely $\overline{s_{a'}}=\bar s$ since $\bar s$ has order two. In particular the identity datum is killed. This calculation uses the virtual characters with the volume corrections in (8), before inserting rank signs or type dimensions.

Here is why split data suffice globally. By the spherical vanishing at every other finite place and KV at $p$, the contributing quasi-split endoscopic groups have outer action unramified at every finite prime. The finite extension of $\mathbf Q$ cut out by this action is trivial by Minkowski. In ordinary untwisted endoscopy locally trivial central cocycles for these split finite dual centers are trivial by Chebotarev. Once the action on a split dual endoscope is made trivial, the corresponding Weil lifts centralize its connected dual, which contains a full maximal torus. That centralizer lies in the torus and in the endoscope itself. This gives the product datum up to equivalence. In particular any surviving transported element is $s$ times a central element and has exactly the centralizer of §2. This excludes all other data, including any $A_2^3$ contribution.

It remains to count the retained embeddings for $H$. Over the algebraic closure the matching identifications modulo $H$-conjugacy are indexed by $W_H\backslash W_G$. A coset can contribute only if it transports $s$ to $s$ modulo $Z(\widehat G)$. As $s$ has order two and the center order three this means equality. The stabilizer in $W_G$ is $W_H$ by connectedness of the centralizer. Hence at most one coset remains. It exists since $w\in W_H$, with the reference torus of §3. At the hyperspecial reduction there is just one rational conjugacy class in that embedding class by Lang's theorem for the connected centralizing torus, equivalently KV Lemma 2.2.2(c). This proves the lemma. $\square$

Write $\lambda$ for the KV invariant of the surviving triple at $b=0$ relative to the fixed base triple (one if that triple itself is used as base, with the corresponding choice of $A_H$). For the positive finite $H$-type $\tau$ and its rank sign $\epsilon_H$ set

$$
 f_p=\frac{\epsilon_H\dim\tau}{A_H\lambda}\,f_p^0,\qquad
 e_p^H(h)=\frac{\dim\tau}{u}\mathbf1_{K'}(h)\operatorname{tr}\tau(h^{-1})
$$

with the character interpreted on the reduction inside $K'$. The factor $1/4$ has already canceled the four equal surviving terms. The transfer of $f_p$ in stable orbital integrals is now the **positive orthogonal type projector** $e_p^H$ of character $\theta$ on the $H$ side. Explicitly for a finite irreducible type $\tau$ and volume-one subgroup this is $\dim(\tau)\operatorname{tr}\tau(g^{-1})$ on the subgroup and zero off it. If the scalar is not one, this rescaling is legitimate because only nonvanishing of the signed target trace is used.

**Second stabilization.** On $H$ the stable discrete distribution with factor $e_p^H$ equals the ordinary one, for arbitrary other spherical tests and any real test. Apply KV again at $p$ and the spherical vanishing elsewhere. All remaining elliptic groups must be split. A connected centralizer in the dual of (5) is read on lifting an element to the two special linear factors. Its identity component comes from the block centralizers there, since any central commutator in the finite kernel is constant along a connected component. More than one eigenvalue in either factor gives a positive-dimensional central torus. With trivial outer action this prevents ellipticity. Otherwise the element was central. Thus no proper term survives. This also explains why the global choice $\mathbf Q$ and the local test at the only level prime matter.

## 5. Producing the GL pairs

Use the center-free split groups $B_3=\mathrm{SO}_7$ and $B_1=\mathrm{SO}_3=\mathrm{PGL}_2$. At $p$ take a generic supercuspidal of $B_3$ with standard parameter $\phi_{6,p}$. Existence is the irreducible symplectic case of [Jiang–Soudry, The local converse theorem for SO(2n+1) and applications](https://annals.math.princeton.edu/2003/157-3/p02), with the standard identification of the generic correspondence in the classical local classification. On $\mathrm{PGL}_2$ use the supercuspidal of $\phi_{2,p}$ by GL local Langlands. There is no central character obstruction.

At infinity take the discrete-series packets with positive standard infinitesimal entries $(5k,3k,k)/2$ and $11k/2$. Subtracting $\rho_{B_3}=(5,3,1)/2$ or $\rho_{B_1}=1/2$ gives integral highest weights of the adjoint groups, regular for $k>1$, with minimum root distance tending to infinity. Both groups have discrete series. The corresponding bounded standard parameters are the sums of $I_m$ in the theorem, since each positive entry gives the pair $\pm m/2$ and the $m$ are odd.

For each group apply [Shin–Templier, Example 9.14 and Theorem 9.19](https://arxiv.org/pdf/1208.1945#page=81) in the weight aspect with $S_0=\{p\}$, $S_1$ empty and hyperspecial level elsewhere. As fixed test use a normalized conjugate matrix coefficient of a unit vector of the chosen supercuspidal, scaled by its formal degree. It is compactly supported because the center is trivial and has positive Plancherel mass (value at one). It singles out that representation by supercuspidal orthogonality, or by the matrix-coefficient ideal of the supercuspidal. There is no unramified twist family on these semisimple groups. For regular coefficient weights the Euler characteristic counts the discrete series of that infinitesimal character with common sign removed, as in §9.2 of that paper. The normalized mass tends to a positive limit. Hence for every sufficiently large odd $k$ both discrete spectra contain such representations. The supercuspidal place forces cuspidality.

For $\mathrm{SO}_7$ use [Arthur, The Endoscopic Classification of Representations, Theorems 1.5.1–1.5.2 and Chapters 1, 2](https://www.ams.org/books/coll/061/), including localization and the infinitesimal-character rule for packets. Write the discrete global parameter as $\boxplus_i\Pi_i[d_i]$. Its six standard entries at infinity have successive gaps at least $k$. A string $d_i>1$ produces entries differing by one, so every $d_i=1$. By the pinned Ramanujan input each unitary GL constituent is tempered locally. Thus the local packets here are tempered Langlands packets. At $p$ the standard parameter of the chosen member is irreducible, so only one summand occurs. It is a cuspidal $\Pi_6$, symplectic with trivial central character. At the other finite places the spherical member gives the unramified standard class by the spherical part of the classification. At infinity one obtains exactly the parameter above. The $\mathrm{PGL}_2$ representation gives $\Pi_2$ directly. This establishes nonemptiness without a globalization hypothesis prescribing arbitrary $E_6$ types.

## 6. A positive actual source term on H

View a pair from the theorem as a cusp representation on $J$. At $p$ its hyperspecial compact types include the two cuspidal Deligne–Lusztig representations for the characters of §3. This uses the depth-zero GL correspondence [Bushnell–Henniart, The essentially tame local Langlands correspondence I](https://doi.org/10.1090/S0894-0347-05-00487-X) with the unramified rectifier (see also [Adrian–Roe](https://arxiv.org/abs/1307.0469)). In even degree the rectifier value on a uniformizer is $-1$, consistent with the signed Frobenius cycles for trivial central character. It leaves the residue characters unchanged.

Their product pulls back to the finite type defining $e_p^H$. Here are details covering the possible failure of surjectivity on rational points. For a central isogeny, or a quotient by central scalars, the flag varieties identify and the unipotent root groups identify. In the Deligne–Lusztig construction using a rational torus and Borel over the algebraic closure, the covers over the common flag variety locus map equivariantly via the torus map. In the model with $g^{-1}F(g)\in U F(U)$ modulo $U\cap F(U)$ this is just applying the quotient to $g$ (or use the equivalent flag torsor). On the fibers it is the equivariant map of torsors for the finite rational tori. Pushing out the first torsor by this homomorphism gives the second, since the induced map is an isomorphism on each torsor fiber. Thus the rank-one local systems for the character and its pullback agree, equivariantly for the source finite group. Taking alternating compactly supported cohomology proves the virtual character identity. The rank signs agree for a split central isogeny, and quotient by split scalars decreases both ranks by the same amount. General position gives actual irreducibles. Apply this first to the GL-to-PGL quotient with the descended characters, then to $\kappa$. In particular the finite type is trivial on $\ker\kappa$.

Take a nonzero automorphic vector on $J$ in these compact types at $p$ and spherical elsewhere finite. Some such vector has nonzero value at one. Indeed move any nonzero value by left rational translation until its finite coordinate is integral, using $\mathrm{GL}_n(\mathbf A_f)=\mathrm{GL}_n(\mathbf Q)\mathrm{GL}_n(\widehat{\mathbf Z})$ in each factor (the lattice class number one assertion over $\mathbf Z$). Right translation by this integral coordinate preserves the **type space**, and the archimedean coordinate can be absorbed in the real vector. Pull back this function along $\kappa$. Its value at one remains nonzero. It is cuspidal because the parabolics correspond and the unipotent radicals map isomorphically. It is bounded by cuspidal rapid decay on $J$ and hence square integrable on the finite-volume quotient of $H$. The real infinitesimal character is $W_H\Lambda_k$.

At every other finite place the pulled-back spherical vector has Satake class given by $\widehat\kappa$. Indeed a normalized unramified principal series pulls back on its spherical line by composing the inducing character with the torus map, with unchanged modular factor. Iwasawa decomposition gives the spherical vector on the smaller group, and the scalar Hecke identities pass to the spherical constituent. Equivalently use naturality of Satake under a central isogeny. This proves a genuine positive contribution to the ordinary $H$ trace with $e_p^H$ and hence to its stable trace by §4. It does not identify the ordinary multiplicity with a stable parameter count by assumption.

## 7. The real spectrum and the sign of every competing term

Let $\nu=W_G\Lambda_k$. All pairings with roots have absolute value at least $k$. For the first 32 roots this follows directly from (2). For the others the sum of the three largest of $5,3,1,-1,-3,-5$ is nine, strictly less than eleven. In particular every $H$-character $\nu'$ over $\nu$ has gaps at least $k$ **within each GL block**, regardless of its orientation. This applies to all 36 Weyl cosets, not just the source orientation.

We need a fact about actual unitary representations on this real group.

**Lemma.** At any of these $\nu'$ for $k\ge3$, a stable finite nonnegative linear combination of irreducible unitary characters of $H(\mathbf R)$ trivial on $\ker\kappa(\mathbf R)$ is either zero or a positive multiple of a stable tempered packet sum.

**Proof.** Write $L=\kappa(H(\mathbf R))$. It is normal of finite index in $J(\mathbf R)$, by the central connecting homomorphism to $H^1(\mathbf R,\mu_2)$. An irreducible unitary representation in question factors through $L$ and occurs in the restriction of an irreducible unitary representation of $J(\mathbf R)$ by finite-index induction. Its infinitesimal character is unchanged. Pull the latter representation up to the two real GL groups. The entries have sum zero separately in each block, since the scalar characters are trivial.

By the real unitary classification [Vogan, The unitary dual of GL(n) over an archimedean field, and Badulescu–Renard, Theorem 1.1](https://arxiv.org/pdf/0905.4143#page=3), a Speh block of length greater than one, including a character block of rank greater than one, would give two entries differing by one. A complementary pair of twists of length-one blocks would give entries differing by $2a$ with $0<a<1/2$. The gaps exclude both. Thus there are only tempered GL characters and discrete-series blocks of rank two. The entries are real, forcing the purely imaginary central exponents to vanish. Rank-one blocks would give zero entries, at most one per factor by distinctness, hence none by even dimension. Each pair of opposite entries determines its real GL discrete series uniquely, since twisting an induced $I_m$ by sign gives the same parameter. It follows that there is at most one such representation of $J(\mathbf R)$ at $\nu'$, and its restriction is tempered.

The constituents of this restriction form a single orbit under $J(\mathbf R)$ by Clifford theory. A stable combination has coefficients constant on that orbit. Indeed the action of $J(\mathbf R)=H_{\rm ad}(\mathbf R)$ is conjugation over $\mathbf C$, preserving stable orbital integrals and the real Haar measure. Now take the tempered packet of any one of those constituents. Its stable character is the sum of the characters on the quasi-split group, with the same infinitesimal and central characters. This sum too is $J(\mathbf R)$-invariant. Every member belongs to the same orbit by the uniqueness just proved, and invariance plus independence of characters forces the entire orbit to occur. Thus the combination is a multiple of that packet sum. Here we used the real tempered packet and stability theorems [Shelstad, Tempered endoscopy I](https://sites.rutgers.edu/diana-shelstad/wp-content/uploads/sites/189/2019/10/shelstadtempend1.pdf) and [III](https://sites.rutgers.edu/diana-shelstad/wp-content/uploads/sites/189/2019/10/shelstadtempend3.pdf). $\square$

The kernel condition is automatic on the $H$ traces in question. The rational generator of $\mu_2$ is integral at every finite prime. It acts trivially at $p$ on the selected finite type by §6, and trivially on spherical vectors elsewhere. Rational invariance thus makes it act trivially at infinity.

**Extracting the prescribed system.** Let $c=(c_v)_{v\ne p,\infty}$ be the specific sequence (1) of a chosen pair. In (3) use (8) with the normalization following the lemma in §4. Both ordinary sides now see only cusp forms. Proper-Levi discrete correction terms act through induced representations and the projectors annihilate them, including compositions with intertwining operators. Residual constituents are subquotients of proper induction and contain none of these types by exactness of the compact type functor. These assertions also apply to the ordinary $H$ trace replacing $S^H$ by §4.

Fix finite level small enough for all these tests. At $\nu$ and the finitely many $\nu'$ the actual spectra at this level are finite. List all the target sequences and the images of **all** source sequences on this list. For each sequence different from $c$ choose a finite place away from $p$ where it differs. By the Satake isomorphism a spherical test separates the two classes there. Subtract its competing value times the unit and divide by the difference to obtain values zero and one. The convolution product of these finitely many tests is denoted $h_c$. The pullback of $h_c$ at every source sequence has precisely the required indicator value. This argument uses full conjugacy classes and never chooses Weyl representatives across different primes.

For each $\nu'$ the real distribution
$$
 D_{\nu'}(u)=S^H_{\nu',\mathrm{disc}}
           (u\otimes e_p^H\otimes h_c^H)
          =I^H_{\nu',\mathrm{disc}}
           (u\otimes e_p^H\otimes h_c^H)
$$
is stable, with nonnegative coefficients by the type projector, interpolation and ordinary multiplicities. At $\nu'_0=W_H\Lambda_k$ it is nonzero by §6. By the real lemma write the nonzero ones as $b_{\nu'}S\Theta_{\phi_{\nu'}}$ with $b_{\nu'}>0$.

**The decisive character coefficient.** Use [Shelstad III, Theorems 6.2, 11.5 and Corollaries 11.6–7](https://sites.rutgers.edu/diana-shelstad/wp-content/uploads/sites/189/2019/10/shelstadtempend3.pdf) on the tempered packets, with the product embedding $\eta:{}^LH\to{}^LG$ of §2. For a real test $f$ the resulting identity is

$$
 \sum_{\pi'} m(\pi')\,\mathrm{tr}\,\pi'_p(f_p)\,
       \Theta_{\pi'_\infty}(f)
 =
 \frac12\sum_{\nu':\,b_{\nu'}>0} b_{\nu'}
 \sum_{\delta\in\Pi_{\eta\phi_{\nu'}}(G(\mathbf R))}
       \langle s,\delta\rangle\,\Theta_\delta(f).
\tag{9}
$$

On the left take representations spherical with system $c$ away from $p,\infty$, of infinitesimal character $\nu$, with the indicated types. The sign on the left is **not** presumed positive. The right side has no stable $G$ term by the volume-corrected (8). In particular no absolute transfer phase remains here. The factor $A_H\lambda$ was divided out in §4 and $u^{-1}$ is already part of the orthogonal projector. The packet containing the generic member $\delta_*$ for $\eta\phi_{\nu'_0}$ is relevant since $G$ is quasi-split. Its Whittaker-normalized generic coefficient is one. Any other transfer containing this member has the same target Langlands parameter and again contributes one at that member. The coefficient of $\Theta_{\delta_*}$ on the right is consequently at least

$$
 \tfrac12 b_{\nu'_0}>0 .
$$

This is positivity after all coincidences of pushed finite and real data. By independence of irreducible real characters, the sum on the left at $\delta_*$ is nonzero. Some actual cuspidal $\pi'$ there has nonzero multiplicity and nonzero $p$-test trace. This proves (1)–(2) and the specified local genericity. In particular (9) does not rely on the existence of discrete series on the target, nor on taking a positive trace of a signed finite test. The comparison isolates an individual tempered real character after imposing the finite system.

## 8. The geometric parameter

Use $d=\chi_{\rm cyc}^{-1}$, giving $q_v$ on geometric Frobenius, with $|\varpi_v|=q_v^{-1}$ and uniformizers mapping to geometric Frobenius. Thus $|\cdot|^{-1}$ corresponds to $d$. Twist each $\Pi_n$ by $|\det|^{-1/2}$, so the Satake entries are multiplied by $q_v^{1/2}$. The original real entries are all strictly half-integral and the twists are $L$-algebraic. Apply §1 to obtain $r_n$ for $n=6,2$. Cofinite matching, trivial unitary central characters and Chebotarev give

$$
 \det r_6=d^3,\qquad \det r_2=d.
$$

Define the algebraic homomorphism
$$
 \{(g,h,d)\in\mathrm{GL}_6\times\mathrm{GL}_2\times\mathbf G_m:
       \det g=d^3,\ \det h=d\}
 \longrightarrow E_{6,\mathrm{sc}},\qquad
 (g,h,d)\longmapsto j(t^{-1}g,t^{-1}h),\qquad t^2=d .
\tag{10}
$$
On the algebraic double cover changing $t$ to $-t$ multiplies by $(-I_6,-I_2)$, precisely the kernel in (1). Hence this morphism descends. No global square root of the Tate character or separate choices of signs are needed.

Apply (10) to $(r_6,r_2,d)$. The result is geometric by tensor compatibility and closure of de Rham representations under algebraic constructions and subquotients. For example the indicated 27 is $(\wedge^2 r_6)\otimes d^{-1}\oplus(r_6^\vee\otimes r_2)$. The Hodge entries of the GL partners, centered by subtracting half the weight of $d$, are the entries of (2) in the six-space and $\pm11k/2$ in the two-space, up to sign convention. The quotient makes this an integral cocharacter in $Q$, and §7 proves regularity. Distinct $k$ give distinct norms, hence infinitely many parameters.

At good places take $t=\sqrt{q_v}$ in (10), the same positive root under $\iota$ used in both automorphic twists. The two entries become exactly the determinant-one Satake matrices in (1). At $p$ the same cancellation removes the unramified twist on Weil parameters. In particular the signed cycle product **before** cancellation is $-p^{n/2}$ for the geometric generator, not $-1$. Weak GL matching alone gives this cofinitely. Under the all-finite GL comparison the parameter is unramified and matches at every $v\ne p,\ell$. At $p$ the GL operators have zero monodromy and the finite inertia and signed Frobenius from §3 after removing the common unramified twist. Consequently any centralizer in $E_{6,\mathrm{sc}}$ centralizes the regular tame inertia generator and must lie in $\widehat T$, then is fixed by $w$. Conversely those fixed elements commute with the local image. This proves the assertion of order twelve in (6) for the local Galois centralizer. A proper Levi would supply a positive-dimensional commuting torus, which is impossible. The global image is contained in the proper endoscopic subgroup by (1). The argument uses no exceptional identification of the local packet of $\pi_p$.

## 9. Exact replay and limits

Run `python3 check_split_e6_occurrence.py` from this directory. The [script](check_split_e6_occurrence.py) uses integer and rational arithmetic only. It generates the roots in a simple-root basis, computes the fixed torus as $(w-1)^{-1}Q/Q$, enumerates its quotient by the center and the dual character table, and checks the root-line selection. The root lines label $W_G/W_H$ since the stabilizer of the line of $\beta$ fixes $\beta(-1)$ and $W_H$ preserves the line. Three lines are $w$-stable. Only one survives projection. The script also checks the real gaps and both the successful and failing inertia choices.

```text
roots, centralizer roots, lines, w-stable lines: 72 32 36 3
fixed, center, rational embeddings, selected term: 12 3 4 1
real minimum root gap at k=1 is 1; tame exponent 2 passes and 1 fails
```

The replay checks the small finite calculations, not stabilization or the analytic globalization theorem. The latter supplies sufficiently large weights without an effective first weight here. This construction concerns split adjoint $E_6$ over $\mathbf Q$ with a deliberately chosen ramified place. It proves neither a level-one result, nor an outer-form result, nor full-monodromy descent. Its generic member at infinity, prescribed spherical classes, and arithmetic parameter are separate conclusions.
