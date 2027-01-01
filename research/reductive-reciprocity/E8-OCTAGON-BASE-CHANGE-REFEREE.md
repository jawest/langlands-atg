# Referee report: prescribing which octagon pairs separate by changing only the field

**Verdict: the theorem survives.** Its one non-formal input is a finite $E_8$ table at the dyadic place. I reproduced that table with an independent exact model, in the adjoint group of $E_8$ rather than $\mathrm{Spin}(16)$. Every other step is formal: index divisibility of local degrees, plus Krasner and weak approximation.

One statement needs repair: the common degree for all sixteen patterns is **six**, not eight, and six is sharp. I also add a consequence the note does not state: **every odd relative degree separates all four pairs**.

The field-variation result is **not** a formal consequence of the torus dictionary from my earlier review. Fields with identical torus obstruction groups have different local-tuple partitions. **Recommendation: worked example**, folded into the octagon example, not a standalone note.

Scope: [the base-change note][N] at `3786be7`, following its links to [the Galois octagon][G] and [the audit §§2–5][A], and my [prior-art review][P]. I reconstructed steps 1, 2 and 4–6 by hand before running the note's code, and wrote an [independent checker](check_e8_octagon_base_change.py). It is pure Python with no external packages and takes about 75 seconds. The note's own code also passes. As the note says, that code only optimizes over a local table it assumes, so it does not verify the table.

## Step verdicts

| Step | Verdict | Summary |
|---|---|---|
| 1. Same eight classes, same four pairs over $F$ | **Pass** | The argument transfers verbatim. $F\cap L=K$ is necessary, not just convenient |
| 2. The invisible class dies on every proper subgroup | **Pass** | Exact check: $t=(e_2+e_6)/2$ conjugates each pair on all of $\langle P^2,s\rangle$, with or without scalar twists and extra toral values |
| 3. Dyadic rule at odd $\ell$ | **Pass** | Independently verified inside $\mathrm{Ad}(E_8)$. The formula "$(\epsilon,\epsilon+\delta)$" is right up to the base-point convention |
| 4. Subgroups and minimum costs | **Pass** | Recomputed; the bounds hold for arbitrary $F$. Added: odd degree forces all four pairs |
| 5. Globalization | **Repair (minor)** | Correct as written. The common degree drops to 6, which is sharp. It gives one field per subset; no single field realizes several |
| 6. $\ell=2$ | **Pass** | Only the Weyl projection of the decomposition group matters; inertia is not needed. This is a statement about raw restrictions, not Weil–Deligne data |

## 1. Distinctness and exhaustion over $F$

Let $F/K$ be finite with $F\cap L=K$. Then $\mathrm{Gal}(LF/F)\to\Omega$ is an isomorphism. $\Gamma_{LF}$ has finite index in $\Gamma_L$, so $\rho(\Gamma_{LF})$ is still Zariski dense in $T$.

Take a competitor $\rho'$ on $\Gamma_F$ whose semisimple Frobenius classes agree with $\rho$'s almost everywhere. Chebotarev and continuity give equality of invariant functions on $\Gamma_F$. The joint closure over $\Gamma_{LF}$ is a graph over $T$: its kernel consists of unipotent elements, and $\rho'$ has reductive identity component. After Weyl alignment, $\rho'=\rho$ on $\Gamma_{LF}$. For $\sigma\in\Gamma_F$, $\rho'(\sigma)$ and $\rho(\sigma)$ induce the same automorphism of the dense image, so their quotient lies in $Z(T)=T$. The result is a cocycle inflated from $\mathrm{Gal}(LF/F)=\Omega$.

The trace test on cosets of $P$ and $sP$ still separates the bits $a,b$: each coset image is a dense torus translate, and Chebotarev supplies Frobenius elements of $F$ in each coset. Every Frobenius of $F$ has cyclic Weyl image, so the class $001$ stays invisible. **Pass.**

Two remarks:

* **Disjointness is essential.** If $F\cap L\ne K$, the Weyl image over $F$ is proper. By Step 2 the two members of each pair then become **globally** conjugate over $F$, so the family is no longer "the same eight maps".
* **The scalar twist can disappear.** $\sqrt\alpha$ may lie in $F$ (e.g. $F=K(\sqrt\alpha)$). This does not affect the global pairing, because the scalar is common to all eight maps.

## 2. Proper subgroups

Every subgroup of $\Omega$ not containing $s$ is cyclic. Every proper subgroup containing $s$ lies in $\langle P^2,s\rangle$. I checked the note's lattice computation: $D+PD=(0,1,0,-1,0,1,0,-1)/2=(1-P^2)t$ and $2t\in\Lambda$. The sign convention does not matter, since $2(D+PD)\in\Lambda$.

On the full preimage, $t\,(\tau n_g)\,t^{-1}=\tau\cdot((1-g)t)\,n_g$ for any toral $\tau$. So one torus conjugation handles the scalar twist and any extra toral values at once. The checker verifies this exactly on $\langle P^2,s\rangle$, for all eight base classes and all four scalar sign choices. **Pass.**

## 3. The dyadic table, reproduced without $\mathrm{Spin}(16)$

**Independent method.**

1. Build $\mathfrak e_8$ from the $E_8$ lattice with a Frenkel–Kac sign cocycle. Jacobi is checked on random triples.
2. Build Weyl representatives as Tits lifts $\exp(\mathrm{ad}E)\exp(\mathrm{ad}E_-)\exp(\mathrm{ad}E)$. These are automorphisms, acting monomially on root vectors.
3. Build a section $\Omega\to N(T)$ from them. I solve the torus correction directly, without the audit's Clifford construction.
4. The local map at a graph branch is a commuting pair $(X,Y)$. $Y$ lifts $-1$, so $\dim\mathfrak g^Y=120$, and $Y$ is conjugate to $z=e_1\bmod\Lambda$.
5. Simultaneous conjugacy of commuting pairs in simply connected $E_8$ is $W$-conjugacy in $T\times T$ (Borel–Friedman–Morgan §1.2). So $(X,Y)\sim(x,z)$ with $x$ unique modulo $\mathrm{Stab}_W(z)=W(D_8)$ and $\Lambda$.
6. Enumerate all 405 classes of $x\in T[8]$ modulo $W(D_8)\ltimes\Lambda$, and keep those whose joint $(X,Y)$-spectrum on $\mathfrak g$ agrees.
7. When more than one candidate survives, separate candidates by the ranks $\dim[\mathfrak g_\chi,\mathfrak g_\psi]$ of the $\widehat\Omega$-grading. These are computed modulo 12289 and 65537.

This is rigorous, not just suggestive. Toral candidates have exact rank data: brackets of root vectors are monomial. For a section, rank mod $p$ is at most its characteristic-zero rank. In every ambiguous case the checker asserts that no other candidate's rank vector dominates the matched one entrywise. So the single matching candidate is the true one.

**Result at each graph branch $\chi=(\epsilon,\delta)$.** Exactly one $001$-pair splits, and the eight sections form exactly five classes. Sections in different exteriors never meet. Relative to my base section the split pair is
$$
(a,b)=(1,0)+(\epsilon,\epsilon+\delta),
$$
which has the note's linear part and is a bijection from the four graphs onto the four pairs. The offset depends on the base point.

The split pair is also recognizable intrinsically: both of its members have $\dim Z(X)=36$ and $\dim Z(X,Y)=20$. Rows with $\dim Z(X)=34$ or $\dim Z(X,Y)\in\{16,18\}$ always merge. This is the audit's "integral member, $\dim Z(A)=36$, $\dim Z(A,Jz^\delta)=20$" criterion, and I recomputed $|R_0|=28$ and $|R_1|=26$. The note's offset $(0,0)$ amounts to the claim that the audit's base $(G,J)$ has these dimensions. That is exactly the audit's row $(0,0)$, with angles $g/16$.

**Full product.** $\Omega\times C_2$ contains all four graph subgroups. Conjugacy on the whole group implies conjugacy on each of them, so all four pairs split. **Proper projection:** nothing splits (Step 2).

**Same global labels at every branch.** Fix one embedding, giving $D=D_{K,2}\subset\Gamma_K$.

* The places $w\mid2$ of $F$ correspond to double cosets $D\,g\,\Gamma_F$. Up to conjugating each map by its own value $\rho(g)$, the local map at $w$ is $\rho|_{D\cap g\Gamma_Fg^{-1}}$.
* So every branch tests restrictions of the **same** $D$-local maps to subgroups $H_w$ of one abelian quotient $Q=\mathrm{Gal}(M(\sqrt\alpha)/k)$.
* Changing the embedding conjugates $D$ inside $\Gamma_K$. That is again a conjugation of each map by its own value, which local tuples allow.

So $\chi_w$ and the pair it splits refer to the same global labels, whatever embeddings or lifts are chosen. The rule that the global distinguished set is the union over $w$ is correct, since a tuple allows a separate conjugator at each place. **Pass.**

Inherited input: at odd $\ell$ the angular avatar is trivial on $D$. I re-derived the key identity $(1-\zeta_{32})/(1-\zeta_{32}^{-1})=-\zeta_{32}$, whose $32k$-th power is $1$. The corestriction representatives can be taken in $D$.

## 4. Subgroups and costs

$Q=C_8\times C_2\times C_2$ has 38 subgroups. Their contributions are:

| Subgroup type | Index | Pairs split |
|---|---|---|
| Proper Weyl projection | 2, 4, 8, 16 or 32 | none |
| Graph of $\chi$ | 2 | one pair, $\pi(\chi)$ |
| $Q$ itself | 1 | all four |

For an arbitrary $F$, possibly ramified and non-normal, $[Q:H_w]=[F_w\cap M(\sqrt\alpha):k]$ divides $[F_w:k]$, and $\sum_{w\mid2}[F_w:k]=[F:K]$. Nothing else is used, so the lower bounds hold for every $F$ with $F\cap L=K$.

* An odd $[F:K]$ has a dyadic place of odd degree. Its image is then all of $Q$ (a 2-group), so **all four pairs split**.
* To split exactly $r\in\{1,2,3\}$ pairs, every place must have even degree, and there must be $r$ graph places. So $[F:K]\ge2r$.
* To split none, $[F:K]\ge2$.

Quadratic completions attain every bound. The checker recomputes the least degree by number of tuples: 4, 5, 6, 7, 8 tuples need $[F:K]\ge$ 2, 2, 4, 6, 1. This agrees with the note. **Pass.**

## 5. Globalization

The construction is sound:

* prescribe the dyadic algebra by a separable polynomial, with distinct polynomials for repeated factors;
* at three auxiliary primes that split completely in the avoidance field $E\supseteq L$, prescribe squarefree patterns $(n)$, $(1,n-1)$ and $(2,1,\dots,1)$;
* weak approximation and Krasner give one polynomial over $K$, whose Galois group is then $S_n$.

The transposition is a Frobenius at a prime split in $E$, so it lies in $\mathrm{Gal}(N/N\cap E)$, which is therefore all of $S_n$. Hence $F\cap E\subseteq N\cap E=K$. $F$ is primitive because $S_{n-1}$ is maximal in $S_n$. Small repairs: residue fields must be large enough to carry $n-2$ distinct linear factors, and the auxiliary primes must be odd and distinct.

**Lowering the common degree.** Degree six realizes all sixteen subsets, using these dyadic algebras:

| Pairs to split | Dyadic algebra (degree 6) |
|---|---|
| none | $k(\sqrt2)^3$ |
| $\{\pi(\chi)\}$ | $k(\sqrt{\alpha d_\chi})^3$ |
| two | $(\chi_1,\chi_1,\chi_2)$ |
| three | $(\chi_1,\chi_2,\chi_3)$ |
| all four | $k^6$ |

Degree six is sharp, because three pairs need six. The exact set of common degrees is the even $n\ge6$; every odd $n$ realizes only "all four". This is **one field per subset**. A field determines its pattern, so no single field realizes more than one subset.

## 6. Coefficient prime 2

$\rho(\Gamma_{F_wM})$ is Zariski dense in $T$. The reason is local algebraicity: the exponents still span after restriction to any finite extension, and already the image of inertia is dense. So every local conjugator is toral, and the pair difference must be a coboundary on the **Weyl projection of the decomposition group**. It is nonzero on $\Omega$ and zero on proper subgroups.

Each dyadic place therefore contributes none or all, according as $F_w\cap M\ne k$ or $F_w\cap M=k$. Whether inertia of $F_w$ has full image is irrelevant, as the note says.

This is a different function of $F$ from the odd-$\ell$ pattern. For example $F=K(\sqrt\alpha)$ gives 5 tuples at odd $\ell$ but 8 raw tuples at $\ell=2$. The note makes no Weil–Deligne claim. Under strict compatibility, Weil–Deligne data at 2 would keep only the finite dyadic map and follow the odd-$\ell$ pattern; I did not re-verify that. **Pass.**

## 7. Novelty reassessment

**The torus dictionary cannot see the pattern.** Over $F$, the torus data are $Ш^2_{\rm cycl}(\Omega,\Lambda)=\mathbf Z/2$ (unchanged), $Ш^2(F,\Lambda)$, $Ш^1(F,S)$ and $A(S)$. By Step 2 these depend only on whether **some** dyadic place has full Weyl projection:

* if one does: $Ш^1(F,S)=0$ and $A(S)=\mathbf Z/2$;
* if none does: $Ш^1(F,S)=\mathbf Z/2$ and $A(S)=0$.

**Test requested.** $K$, $K(\sqrt\alpha)$, $K(\sqrt{-\alpha})$ and $K(\sqrt{2\alpha})$ all have the first set of torus invariants. Yet at odd $\ell$ they have 8, 5, 5 and 5 tuples, with **three different** split pairs. So ambient $E_8$ conjugacy adds information the torus obstruction cannot see. The raw $\ell=2$ count is exactly the torus prediction: none or all.

**What is formal.** Given the one local table, everything else is formal: the union rule, index divisibility and Krasner. The $E_8$ content is a single fact: at a graph branch, the nontoral $E_8$ conjugacy merges three of the four pairs, and which pair survives depends affinely on the central spin sign.

**Precedents.** XXII Example *indices:nine* ([L861–953][X]) already **enlarges the field while keeping the maps**, to make all decomposition groups cyclic, in $\mathrm{SO}_8$. It is the extreme "no pair separated" case of the same technique. Blasius 1994 chooses fields to control local behaviour, including separation at one prime. My searches found no result that prescribes intermediate separation patterns or computes sharp degree costs. That is not evidence of priority.

**Inaccessible sources that could change the verdict.** Only Lapid, *Some results on multiplicities for SL(n)*, Israel J. Math. 112 (1999) ([doi][Lap]), is likely to matter. It computes global multiplicities of $\mathrm{SL}_n$ L-packets lifted from endoscopic tori, and could contain the same noncyclic-place mechanism in type $A$. Blasius Prop. 2.5 is the only other candidate. Larsen I concerns finite source groups without fields and is very unlikely to matter.

## Strongest surviving theorem

Let $K=\mathbf Q(\alpha)$ with $\alpha^4-\alpha+1=0$, let $\ell$ be odd, and take the $\sqrt\alpha$-twisted octagon. For every finite $F/K$ with $F\cap K(\zeta_{32})=K$:

* the eight restrictions remain eight classes in the same four Frobenius pairs, exhaustively among continuous representations with reductive closure;
* the set of pairs separated by whole local tuples is $\bigcup_{w\mid2}c(H_w)$, where $c(H_w)$ is none, all, or the single pair $\pi(\chi)$, according as $H_w\subset\Omega\times C_2$ has proper Weyl projection, is everything, or is the graph of $\chi$;
* $\pi$ is an explicit affine bijection with linear part $(\epsilon,\epsilon+\delta)$;
* every subset of pairs occurs;
* the least $[F:K]$ is 2, 2, 4, 6, 1 for 0, 1, 2, 3, 4 separated pairs, and every odd $[F:K]$ separates all four;
* all sixteen patterns occur in every even degree $\ge6$ and in no smaller common degree, with primitive $S_n$ fields avoiding any given finite extension.

At $\ell=2$ the raw pattern is none or all.

**Weakest step:** the dyadic table (Step 3), the only non-formal input. It now has two independent proofs: the audit's reflection words, and the Tits-lift/toral-candidate computation here. The residual risks are code correctness and the inherited triviality of the angular avatar on $D$.

## Blackboard argument

Over any $F$ disjoint from $L$ the Weyl image stays $\Omega=C_8\times C_2$ and the eight maps stay in four Frobenius pairs. Only dyadic places can separate partners, since elsewhere decomposition groups are cyclic. A dyadic place sees a subgroup $H\subset\Omega\times\langle\sqrt\alpha\rangle$ whose index divides its local degree.

* If $H$ has proper Weyl image, the invisible cocycle is a torus coboundary ($t=(e_2+e_6)/2$), so nothing separates.
* If $H$ is everything, both generator lifts can be multiplied independently by the spin scalar $z$. Every pair is then tested in its bad row, and all separate.
* Otherwise $H$ is the graph of a sign character $\chi$, and the local map is one homomorphism $\Omega\to E_8$. Send $Y\mapsto z$. Partners are then $X$ versus $DX$ inside $Z(z)=\mathrm{HSpin}(16)$, and exactly one pair, shifted by $(\chi(P),\chi(P)+\chi(s))$, stays apart.

Hence one pair costs an even local degree, four cost nothing, and an odd degree forces all four. So $r=1,2,3$ pairs cost $2r$, no pairs cost 2, and all sixteen patterns fit in degree 6.

## Reproduction

`python3 research/reductive-reciprocity/check_e8_octagon_base_change.py` runs in about 75 seconds, with no dependencies. It prints the class of each of the 32 homomorphisms, the split pair for each $\chi$, the cost table and the common-degree set. It ends with `all checks passed`.

[N]: https://github.com/jawest/langlands-atg/blob/3786be7383faec6d99abe7c758c61a80e0a44eea/research/reductive-reciprocity/FIELD-CUT-OCTAGON-BASE-CHANGE.md
[G]: https://github.com/jawest/langlands-atg/blob/3786be7383faec6d99abe7c758c61a80e0a44eea/research/reductive-reciprocity/FIELD-CUT-OCTAGON-GALOIS.md
[A]: https://github.com/jawest/langlands-atg/blob/3786be7383faec6d99abe7c758c61a80e0a44eea/research/reductive-reciprocity/FIELD-CUT-STRICT-EIGHT-REFEREE.md
[P]: https://github.com/jawest/langlands-atg/blob/92905134c728efbd5f2d0e54109315ed1c8993cb/research/reductive-reciprocity/E8-OCTAGON-PRIOR-ART.md
[X]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L861-L953
[Lap]: https://doi.org/10.1007/BF02773481
