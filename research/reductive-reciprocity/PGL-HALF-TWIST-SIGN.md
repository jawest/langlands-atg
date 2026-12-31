# PGL: the real half-twist, weight spaces and the real-place sign

**Proof note for review.** The [all-place transport](https://github.com/jawest/langlands-atg/blob/57b0cf5fde9e22ff8dea404927b952d6639e3c8c/lean/pgl-decorated/PGLDecorated/ArchTwist.lean#L484-L547) takes a **real** exponent. This is sufficient for the twist $t=(n-1)/2$ of [the dossier, part D](PGL-FULL-CLOSURE.md), not the whole complex-exponent statement of Lemma 3.9. This note extracts an algebraicity test and a sign control. It does not assume that matching infinitesimal characters identify the pairing of Hodge weights.

## 1. Compare subspaces before choosing a basis

For the pinned [wt and sg](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Functoriality/Statements/Statements/CompletedLFunctions/Statement.lean#L12-L14), any real $s$, and the [quaternion twist](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Functoriality/Statements/ArchimedeanParameters/Statement.lean#L13-L17), one has literal equalities
$$
 \mathrm{wt}(\mathrm{tw}_s a,l,u+s)=\mathrm{wt}(a,l,u),\qquad
 \mathrm{sg}(\mathrm{tw}_s a,c)=\mathrm{sg}(a,c).
$$
For the first, expand membership in the intersection of eigenspaces. At each quaternion unit represented by a complex number $z$, both sides of the eigenvector equation acquire the same nonzero multiplier $|z|^{2s}$ by [complexQuasiCharacter_add](https://github.com/jawest/langlands-atg/blob/57b0cf5fde9e22ff8dea404927b952d6639e3c8c/lean/pgl-decorated/PGLDecorated/ArchTwist.lean#L256-L264). Cancel it. For the second, the specified quaternion $j$ has norm one. In Lean a forward inclusion and the same inclusion at $-s$ using tw_tw and tw_zero avoid scalar cancellation. Neither equality needs semisimplicity, regularity or existence of a weight basis. An equivalence of parameters instead carries these subspaces by its underlying linear equivalence, so nonvanishing and ranks are invariant.

It follows immediately that [Model.Algebraic](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Clauses/NumberFields/ReciprocityModels/AdicStatement.lean#L16) on the twisted family is equivalent to
$$
 \forall\tau,l,u,\quad \mathrm{wt}(\phi_\tau,l,u)\ne0\implies u+l/2+s\in\mathbf Z .
$$
For the forward direction test $u+s$; for the reverse test $u'-s$. This also treats the case of nonliteral isomorphic output parameters.

## 2. Why the signs of the shifts look opposite

With the convention $z^{-p}\bar z^{-q}$ the untwisted exponents are $p=-u-l/2$ and $q=-u+l/2$. These are formal exponents until integrality is imposed: use the angular and radial character rather than choosing arbitrary branches of complex powers. The twisted exponents are $p'=p-s$ and $q'=q-s$. The single integrality test above suffices for both, since $q'-p'=l$. To identify the character when they are integral, write $z=r\eta$, $r>0$, $\eta\bar\eta=1$. Its angular exponent is $q'-p'$ and its radial exponent is $-p'-q'$.

Take $s=t$. The half-sum of positive roots has coordinates $\delta_i=t-i$ for $0\le i<n$. Thus $p_i-t\in\mathbf Z$ for all $i$ means $p-\delta$ has integral coordinates, and likewise for $q$. To conclude the PGL lattice condition one must **also** have $\sum p_i=\sum q_i=0$ before twisting. This follows for determinant-one parameters admitting a weight basis by restricting the determinant to the unit circle and positive reals separately. It does not follow from coordinate integrality alone. This gives the C-to-L test on that locus without comparing two different infinitesimal characters.

## 3. A phase that survives even though the twist fixes j

At a real place with a weight basis and the above integrality condition put $h_i=2u_i\in\mathbf Z$ and $J=a(j)$. Then $h_i+l_i+n-1$ is even. Since $j$ sends the $(l,u)$-space to $(-l,u)$, the operator $D_0$ acting by $\mathrm i^{h_i}$ commutes with $J$. Also $J^2$ acts by $(-1)^{l_i}$ since $j^2=-1$. Therefore
$$
 (JD_0)^2=(-1)^{n-1} I .
$$
The [pinned sign formula](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/WeilDeligne/Statement.lean#L101-L106) is applied to the **twisted** Hodge basis. The phase there is $\mathrm i^{-p'_i-q'_i}=\mathrm i^{h_i+n-1}$. The comparison involution is
$$
 C=\mathrm i^{n-1}JD_0,\qquad C^2=I .
$$
If the untwisted parameter has determinant one, $\sum h_i=0$ and $\det J=1$, so $\det C=(-1)^{n(n-1)/2}$, exactly the determinant required at complex conjugation. The determinant alone would not detect all wrong choices of the phase.

**Rank-two negative control.** Take $l=(1,-1)$, $u=(0,0)$ and $J$ sending the first vector to the second and the second to minus the first. Then $J^2=-I$. Although the half-twist does not change $J$, the comparison matrix is $\mathrm iJ$, not $J$. Its square is $I$ and its determinant is $-1$. Retaining the pre-twist phase would give neither.

For an integer arithmetic check loop over $1\le n\le20$, $-11\le l\le11$, $-12\le h\le12$ with $h+l+n-1$ even. Set $p'=-(h+l+n-1)/2$, $q'=-(h-l+n-1)/2$. All 5,750 triples satisfy the phase identity and both square tests modulo four, including 2,880 even-rank triples. This checks signs, not existence of the global parameters. No Lean replay or extension to every constituent is claimed here.