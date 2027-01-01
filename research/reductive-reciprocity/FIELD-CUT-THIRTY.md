# Paying for 31: degree thirty and one extra place are sharp

Let $K=\mathbf Q(\alpha)$, $\alpha^4-\alpha+1=0$, and $C=\mathbf Q(\zeta_{31})$. The [conductor-31 test](FIELD-CUT-QUARTIC-TOWER-AUDIT.md) forces us out of a quadratic tower. The [local marker argument](FIELD-CUT-E8-PRIMITIVE-BASE.md) shows we need not acquire a CM subfield in doing so. Here we optimize two costs together. The field assertions are unconditional.

**Theorem.** For any finite avoidance extension $D/K$ there are infinitely many cyclic extensions $U/K$ of degree 30 such that

* $U$ is linearly disjoint from $D\,KC$ over $K$;
* at each $v\mid31$ there is a single prolongation, with completion exactly $K_v(\zeta_{31})$;
* outside 31, exactly **one** finite place of $K$ ramifies, a degree-one prime $\mathfrak q$ totally and tamely ramified in $U$. Its rational prime splits completely in $K$;
* every subfield of $U$ either contains $K$ or is rational. In particular $U$ contains no CM subfield and no nontrivial totally real subfield.

The degree is least possible even without Galoisness. At this degree one extra ramified place is necessary for a Galois solution disjoint from $KC$. It is also necessary without Galoisness if the **relative normal closure** must be disjoint from $KC$. This latter condition matters when retaining a field through a path with witnesses.

## One twist, rather than three separate steps

First $K$ has class number one. The [Minkowski ideal bound](https://www.jmilne.org/math/CourseNotes/ANT.pdf) is
$$
 (4/\pi)^2(4!/4^4)\sqrt{229}<2.30,
$$
and there is no prime of norm two by irreducibility modulo two. As in the linked notes $K$ is totally imaginary and primitive with normal group $S_4$. The prime 31 is unramified in $K$. Thus $K_v(\zeta_{31})/K_v$ is totally tamely ramified of degree 30 at every branch, by the cyclotomic Eisenstein polynomial after unramified base change. This proves the lower bound on global degree. Let $\chi$ be a faithful order-30 character for $KC/K$.

Choose a finite set of generators of $\mathcal O_K^\times$ including torsion, and a generator $\pi_v$ of each prime ideal $v$ above 31. Choose a fresh rational prime $q$ split completely in a finite normal field containing $D$, $KC$, $\mu_{30}$ and thirtieth roots of all these generators. Exclude $2,3,5,31,229$. This is a positive-density rational-prime prescription by Chebotarev. Fix one $\mathfrak q\mid q$ in $K$. In its residue field $\mathbf F_q$ take a character of order 30. It kills all global units and every $\pi_v$ by construction.

Since the class group is trivial and there are no real places, the [ray class sequence and reciprocity](https://www.jmilne.org/math/CourseNotes/CFT.pdf) give a character $\eta$ of conductor $\mathfrak q$, order 30 on inertia there, and **trivial on the entire local group** at each $v\mid31$. Indeed it is unramified there and the Frobenius value is the residue character of $\pi_v$ up to inversion. Merely killing the units at $v$ would not give this exact completion.

Take the field cut out by $\chi\eta$. The inertia at $\mathfrak q$ already has order 30, and the character at 31 agrees with $\chi$. The ramification is exactly as claimed. Every nontrivial subextension over $K$ ramifies at $\mathfrak q$, whereas $D\,KC$ is unramified there. This proves disjointness, also after replacing $D$ successively by any finite list of earlier solutions and their normal closures. The relative discriminant is
$$
                  \mathfrak d_{U/K}=(31\mathcal O_K)^{29}\mathfrak q^{29}.
$$

In the normal closure over $\mathbf Q$, inertia at a prolongation of $q$ has a generator acting by a single 30-cycle on the embeddings over one embedding of $K$, fixing all other embeddings pointwise. Indeed the ramification is tame, $q$ splits completely downstairs and the only ramified completion is totally ramified of degree 30. Conjugation gives such a cycle on each fibre. If an equivalence class of embeddings defined by agreement on a subfield meets two fibres, cycling the first while fixing the second forces the whole first fibre to agree. Transitivity gives this on every fibre. Thus that subfield lies in $K$, and is rational by primitivity since the class crossed fibres. Otherwise the subfield contains $K$. As $K$ is neither totally real nor CM it cannot be a subfield of either kind.

## Why zero extra places fail

Suppose $U/K$ has degree 30 and the required local containments, and is unramified at every finite place away from 31. At each $v\mid31$ the completion must be exactly the indicated cyclic extension. On the 30 embeddings over $K$, its inertia generator acts by one 30-cycle, **odd**. The sign of the permutation representation therefore cuts out a quadratic field in the relative normal closure, ramified at each $v\mid31$ and nowhere else.

This sign character and the quadratic character of $K(\sqrt{-31})/K$ agree on all inertia groups: at 31 there is only one nontrivial quadratic tame inertia character. Their quotient is everywhere unramified, hence trivial by class number one and the absence of real places. The relative normal closure thus contains the quadratic subfield of $KC/K$. If $U/K$ is already Galois it contains that subfield itself. For a nonnormal $U$ the sign field need not lie in $U$; the stronger normal-closure avoidance in the statement is intentional.

## The upper construction works without class number one

More generally let $K$ be any number field of degree greater than one and $\chi$ any given finite idèle class character of order $m>1$. Let $S$ be a finite set of finite places including its finite ramification. One may preserve $\chi$ **exactly** at $S$ and at infinity, while forcing a tame order-$m$ marker at a single additional prime and no other new ramification. The resulting cyclic field can avoid any fixed finite extension over $K$. The marker proves the same subfield dichotomy (with “lies in $K$” replacing “is rational”); in particular for totally imaginary $K$ its largest totally real or CM subfield is unchanged.

Here is the additional extension check, which avoids assuming that extension of a residue character preserves its order. Put
$
 V=\{a\in K^\times:\ v(a)\equiv0\bmod m\text{ for all finite }v\notin S\}/K^{\times m}.
$
This is finite by the finite generation of $S$-units and finiteness of the $S$-ideal class group: divide the prime-to-$S$ divisor by $m$ and take its class, with kernel given by $S$-units modulo powers. Choose $q$ as before, now splitting also in the normal closure obtained by adjoining $m$th roots of representatives of $V$ and $\mu_m$, avoiding their divisors and the primes dividing $m$. Take a character of order $m$ on residue units at $\mathfrak q$.

Form the idèle class quotient killing the archimedean factors, the full local groups at $S$, the units elsewhere except at $\mathfrak q$, principal units there and all $m$th powers. This is finite as a quotient of the ordinary ray group. If a local unit at $\mathfrak q$ dies in this quotient, its idèle equals a principal element $a$ times the indicated local factors and an $m$th power. Valuations put $a$ in the displayed group modulo powers, including the valuation condition at $\mathfrak q$. Thus $a$ is locally an $m$th power at $\mathfrak q$. Reducing the local identity shows that the original unit has $m$th-power residue. So the chosen character factors through the local image and extends to the quotient by divisibility of the circle. The quotient has exponent dividing $m$, so the extended character has **exactly** order $m$. Multiply $\chi$ by it. This recovers the preceding construction and explains why there is no exceptional exponent-eight case here: we preserve an already globalized input, rather than globalizing arbitrary local characters.

## Application and limit

The unrestricted 31-adic containment is now available with a single cyclic extension. For the **untwisted** Coxeter example of [§5](FIELD-CUT-E8-PRIMITIVE-BASE.md), $UC/U$ is unramified at all finite places and still has degree 30. The toral correction stays unramified on the cyclotomic kernel, so this gives a spherical continuation with unchanged Weyl image. One can factor the cyclic change into prime-degree cyclic steps. **This is not a path in the technical sense of [XXVI.A 10382–10424](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L10382-L10424)**: its odd steps are cyclic rather than reflection fields. The optimality result concerns the local field requirement, not the cost of that path lemma. The same conclusion about sphericity is not asserted for the extra twist at 1303. Nor does the field construction imply a comparison of multiplicities, remove global cyclotomic requirements elsewhere, or solve moving-level identities.
