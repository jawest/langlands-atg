# A totally imaginary test without a CM subfield, and the limit of scalar period identities

There are two different questions. Can ambiguity in the *group* explain the difficulty with multiplicity? Can the *scalar* period comparisons rule out extra copies? We give a field test for the first and a negative answer to a specific formal version of the second. This is **not** an automorphic counterexample. All applications of the arithmetic tensor curve manuscripts are conditional.

## 1. Two ways to remove every real place

Take [the totally real S₅ quintic](E8-MIXED-SIGNATURE-TEST.md) $K=\mathbf Q(\alpha)$ and $E=K(\sqrt\alpha)$. The obvious quadratic overfield is $E(i)$. It has a CM subfield but is not CM: a subfield of a CM field is totally real or CM, and $E$ is neither. For the subfield fact, pass to a normal closure; complex conjugation is central, so it preserves every intermediate field and acts there either trivially or as its CM involution.

A second overfield separates the absence of real places from the presence of any CM subfield. Set
$$
 \beta=-1-\alpha,\qquad L=K(\sqrt\alpha,\sqrt\beta).
$$
Using the five isolating intervals in the linked calculation gives the signs

| Quantity | (−2,−1) | (−1,0) | (0,½) | (½,1) | (1,3) |
|---|---|---|---|---|---|
| α | − | − | + | + | + |
| β | + | − | − | − | − |
| αβ | − | + | − | − | − |

Each row has a minus, so none of the three elements is a square. Thus $L/K$ is biquadratic. No column starts with two pluses, so $L$ has signature $(0,10)$. All three quadratic subextensions over $K$ have mixed signature. **There is no CM subfield at all.** Indeed, if $C\subset L$ were CM, $CK$ would be CM: it is the compositum of a totally real field with a totally imaginary quadratic extension of a totally real field. If $[CK:K]=2$ this contradicts the table. If $CK=L$, its maximal real subfield contains $K$ and is quadratic over it, again impossible.

This yields two degree-20 fields, each quadratic over the same mixed $E$. On each there is exactly [one form of E₈](https://www.garibaldibros.com/linked-files/e8.pdf#page=14). The second field has no CM subfield even though every one of its archimedean completions is complex. This is a test of dependence on a global involution, not an assertion that comparing two different fields controls every other arithmetic variable.

## 2. A diagnostic for the statement

For the full parameter in the mixed-field test, the [cyclic trace calculation](E8-DECK-TRACE-OBSTRUCTION.md) gives
$$
 m_{E(i)}=m_E+2b,\quad m_L=m_E+2c,\qquad b,c\in\mathbf Z_{\ge0}.
$$
If a choice of inner form were the only issue, there would be nothing to choose at either upper field. Any extra copies at $E$ nevertheless persist at both. Conversely a proof of multiplicity one at **either** suffices at $E$. This argument neither requires a base change from an arbitrary form nor predicts the existence of extra copies.

A second control is $K(i)/\mathbf Q(i)$. The normal closure of $K$ is totally real, hence disjoint from $\mathbf Q(i)$ over $\mathbf Q$. The Galois group stays $S_5$, with point stabilizer $S_4$. This is a primitive nonnormal quintic with only one E₈ form on either side. It is a genuine field shape for [XXIV, Theorem 1.1(B)](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXIV/paper.tex#L219-L248). For that test start with an everywhere tempered globally generic cusp **over the imaginary quadratic field**. A parameter already restricted from $\mathbf Q$ is a much narrower input. The conclusion there prescribes a subquotient with the required local parameters, not multiplicity one.

## 3. Scope of the period calculation

* [XXII, Theorem 254.2](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L134721-L134764) separates distinct lower tuples using a contraction with the upper Whittaker functional on an entire isotype. It does not assert that these evaluations separate all vectors in the upper multiplicity space. [Proposition 246.7](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L130848-L130880) computes two-period contractions.
* [XXVI.A, normalization](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39381-L39465) uses **reference** configurations already known to have multiplicity one. In that line the inner product factors through a Whittaker evaluation. Carrying the scalar normalization to another field does not carry the dimension-one assertion with it. Note the zero-monodromy condition at nonsplit finite places.
* The [Gram proposition](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39730-L39752) has [Weil hypotheses](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39530-L39548). A bounded Weil image in the Lie group has [torus identity component in its closure](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L11185-L11198). A full arithmetic position on $Z_F$ cannot be substituted as a Weil position. In particular, [the reflection inequalities](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39817-L39864) are not a stated upper bound for our dense arithmetic case.

## 4. Even granting the one-cell Gram equations is insufficient

Suppose optimistically that the normalized one-cell identities held with the pinned counts as masses for our full arithmetic example. Strengthen the [trace countermodel](E8-DECK-TRACE-OBSTRUCTION.md) as follows. Write $X(T)=\{*\}\sqcup\mathrm{Hom}_{\mathbf Q}(E,T)$ and $V(T)=\mathbf C[X(T)]$ with orthonormal basis. For each intermediate field $T\subset M$, let $v_T$ be the sum of the basis vectors of $X(T)$ inside $V(M)$ and set $w=v_M$. Write $m_T=|X(T)|$. Then
$$
 \|w\|^2=m_M,\quad \langle w,v_T\rangle=m_T,\quad
 \langle v_T,v_U\rangle=m_{T\cap U}.
$$
Indeed embeddings with image in both fields are exactly those into their intersection. For two fixed fields of involutions the intersection is the fixed field of the group they generate. Thus the same model realizes **all such normalized one-cell Gram matrices simultaneously**, equivariantly under field automorphisms, together with the cyclic traces. It has mass one at every totally real and CM field.

At $M=E$ the vectors are $w=(1,1,1)$ and $v_K=(1,0,0)$; the deck involution exchanges the last two coordinates. Their Gram determinant is $2$. The invariant vector $(2,-1,-1)$ is invisible to $w^*$; the anti-invariant vector $(0,1,-1)$ is invisible to both evaluations. At $M=L$ there are still exactly two embeddings of $E$: a second root of the quintic would generate over $K$ the nonnormal quartic corresponding to $S_3\subset S_4$, impossible inside a biquadratic extension. The identical argument applies to $E(i)$. Both upper counts are therefore three in this model.

This proves insufficiency of the **displayed scalar data**. It does not model the full distributions on all tests or their integral Hecke realizations. A useful extra input would force equality in Cauchy–Schwarz for $w,v_K$, or injectivity of a line-valued evaluation on the invariant subspace. Merely adding more pairs of fixed fields to the same Gram calculation cannot do it.