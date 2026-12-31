# Prescribing monodromy over a CM field: the singular localization map

**Review draft.** The [width-one example](PGL-SHARPNESS-OF-WIDTH-ONE.md) gives a binary automorphic choice at each inert prime of $\mathbf Q(i)$. Can a *single global geometric extension* make precisely the choices we want? For every odd coefficient prime the following argument gives an affirmative answer, even at an inert prime over the coefficient prime itself.

The mechanism differs from the finite-order Kummer argument in [the PGL dossier, §8](PGL-FULL-CLOSURE.md). The character measuring the linkage now has **infinite** order. Newton–Thorne kill the dual Selmer group, and a dimension calculation kills the kernel as well. The Galois argument uses published results; the application to the specific automorphic attachment assumes the classical interpretation of the pinned GL package. No Lean verification or novelty claim.

## 1. Statement

Let $K$ be CM with maximal totally real subfield $K^+$, and $\ell$ an odd prime with $K\not\subset K^+(\mu_{\ell^\infty})$. Let $\theta$ be a unitary algebraic Hecke character of $K$ such that

* $\theta\theta^c=1$ for complex conjugation $c$;
* its infinity exponents at each conjugate pair are $(a_\tau,-a_\tau)$, with all exponents nonzero integers of the same parity.

Choose the $\ell$-adic realization $\eta$ and a sufficiently large finite coefficient field $E/\mathbf Q_\ell$. We use geometric Frobenius, with cyclotomic character $\varepsilon$ of value $q_v^{-1}$ at good places. Set
$$
 W=E(1)\otimes\eta,\qquad W^*(1)=\eta^{-1}.
$$
Inverting the reciprocity convention merely interchanges the two eligible anticyclotomic characters in the vanishing input. Define the linked places
$$
 \mathcal L=\{v\text{ finite}:\mathrm{WD}_v(\eta)=1\}.
$$
This condition is on the **Weil character**, not the local Galois character. In particular at $v\mid\ell$ it ignores the filtration, not the inertia in the Weil representation.

For a finite set $T\subset\mathcal L$, let $S_T(W)$ consist of classes in $H^1(K,W)$ satisfying Bloch–Kato $H_f^1$ off $T$ and $H_g^1$ at $T$, where away from $\ell$ these mean unramified and unrestricted respectively. Then localization induces an isomorphism
$$
 S_T(W)\ \xrightarrow{\ \sim\ }\
 \bigoplus_{v\in T} H_g^1(K_v,W)/H_f^1(K_v,W).
$$
Each summand is a line over $E$. Its coordinate is nonzero precisely when the extension of $1$ by $W$ has nonzero local monodromy. Thus geometric extensions with fixed endpoints have independent singular coordinates of finite support. The lines have no stipulated bases.

## 2. The local calculation

Away from $\ell$, the dimension of the unramified subspace is $h^0(W)$. Local Euler characteristic and duality give the quotient dimension $h^0(\eta^{-1})$, equal to one exactly at a linked place. There $W=E(1)$ locally, and Kummer valuation detects the nonzero tame monodromy. At an unlinked place nonzero monodromy would give a nonzero Weil map between the two characters after the requisite norm twist, forcing linkage. This also handles ramified places away from $\ell$.

At $v\mid\ell$ use the local Bloch–Kato formula
$$
 \dim_E H_g^1(K_v,W)/H_f^1(K_v,W)
 =\dim_E D_{\rm cris}(\eta^{-1})^{\varphi=1}.
$$
Indeed the dual quotient is $H_f^1/H_e^1$ for $\eta^{-1}$ by local duality. The fundamental exponential sequence identifies this latter quotient with the cokernel of $1-\varphi$ on its crystalline periods, which has the dimension of the kernel. See [Bloch–Kato, §3](https://link.springer.com/chapter/10.1007/978-0-8176-4574-8_9) and [Bellaïche, Propositions 2.8, 2.11, Theorem 2.1 and Exercise 2.20](https://people.brandeis.edu/~jbellaic/preprint/BKHawaii2.pdf).

For a de Rham character this dimension is one exactly when the Weil character is trivial. In fact a crystalline-period fixed vector forces crystallinity in rank one; for a crystalline character Frobenius cycles the factors of $K_{v,0}\otimes_{\mathbf Q_\ell}E$, with $K_{v,0}$ the maximal unramified subfield. A fixed vector is specified by one scalar exactly when the product around the cycle is one. This is the unramified Weil test. Conversely trivial Weil character implies crystallinity and this same product condition.

At a linked place over $\ell$, $W$ is crystalline. In a de Rham extension of $1$ by $W$, Weil inertia is finite and acts trivially on both graded characters, so is trivial. The extension is therefore semistable and is crystalline exactly when $N=0$. Since both endpoints are crystalline, this is exactly membership in $H_f^1$. At other places over $\ell$ the quotient is zero and the Weil relation again precludes nonzero $N$. **No Kummer identification of $W$ with $E(1)$ over $K_v$ was made at $v\mid\ell$.**

## 3. Why localization is bijective

Apply [Newton–Thorne, Theorem 5.7, p. 1964](https://ems.press/content/serial-article-files/32858#page=46) ([preprint, p. 42](https://arxiv.org/pdf/1912.11265#page=42)) to the Hecke character for $\eta^{-1}$. Its anticyclotomic identity, constant parity, nonzero exponents and the field condition are exactly the hypotheses above. Thus
$$
 H_f^1(K,W^*(1))=0.
$$
This is the CM-character theorem, not the non-CM elliptic-curve corollary. It applies to the inverse as well as the original character.

Both global invariant spaces vanish. With $\mathbf Q_\ell(1)$ of Hodge–Tate weight $-1$, the two weights of $W$ at a conjugate pair are $-1+a_\tau,-1-a_\tau$ in some order. Precisely one is negative, including when $|a_\tau|=1$. Hence the total dimension of $D_{\rm dR}/\mathrm{Fil}^0$ above $\ell$ equals the number of complex places, cancelling the archimedean contribution. This count is over $E$ and uses **all labelled embeddings**, not just the number of primes over $\ell$.

By the Greenberg–Wiles dimension formula for the finite local conditions,
$$
 h_f^1(K,W)-h_f^1(K,W^*(1))
 =0-0+\sum_{v\mid\ell}\dim_E t_v(W)-\sum_{v\mid\infty}1=0.
$$
So $S_\varnothing(W)=0$. Enlarge the finite conditions at $T$ as above. The dual conditions only shrink by orthogonality, so the dual Selmer group is still zero. Applying the same formula a second time increases the dimension on the left by exactly $|T|$, by §2. Therefore $\dim_E S_T(W)=|T|$. Localization has kernel $S_\varnothing(W)$ and target of dimension $|T|$, proving the isomorphism.

For the dimension and duality inputs see [Bellaïche, Propositions 2.3 and 2.7 and Theorem 2.1](https://people.brandeis.edu/~jbellaic/preprint/BKHawaii2.pdf) and the Poitou–Tate references in [Theorem 8.2 of the dossier](PGL-FULL-CLOSURE.md). Work throughout with a finite set of places containing $T$, all archimedean places, places above $\ell$ and the ramification of the characters. Enlarging that set with the finite conditions imposed does not change the group. This argument **allows** $T$ to meet $\ell$ by using the de Rham condition there, not by applying Theorem 8.2 beyond its stated range.

## 4. The Gaussian fibre is entirely in the image

In the [Gaussian example](PGL-SHARPNESS-OF-WIDTH-ONE.md#3-equality-a-gaussian-example-with-every-switch-accounted-for), write $A=\chi\nu^{1/2}$ and $B=A^{-1}$ for the two algebraic Hecke characters. Their infinity characters are $\bar z$ and $\bar z^{-1}$. Let $\alpha,\beta$ be their arithmetic realizations. The quotient is
$$
 \alpha\beta^{-1}=\varepsilon\eta,\qquad \eta\ \text{attached to }\theta=\chi^2.
$$
This uses the realization of the **algebraic product** $A$, not a half Tate twist. Conjugation preserves the primary congruence, so $\chi^c=\chi^{-1}$. The infinity type of $\theta$ is $\bar z/z$, with exponents $(-1,1)$. The field $\mathbf Q(i)$ ramifies at 2 and is not contained in the $\ell$-power cyclotomic tower of $\mathbf Q$ for odd $\ell$. The linked places are precisely the inert rational primes by rank-one local compatibility and the character computation in the example.

For a finite set $T$ of inert primes choose a nonzero vector on each line in §1. The unique resulting extension class, tensored by $\beta$, gives
$$
 0\longrightarrow\alpha\longrightarrow R_T\longrightarrow\beta\longrightarrow0.
$$
It is geometric and has determinant one. Take $R_T\oplus1^{\oplus(n-2)}$. At a linked place the two Weil eigenvalues have ratio $q_v^{-1}$ on geometric Frobenius. Nonzero $N$ joins the two characters into the Steinberg block; zero $N$ gives the separated pair after Frobenius semisimplification. At other places the characters remain separated in this sense. The archimedean member is forced as in the example. Thus [the pinned `own` rule](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/NonSemisimple/Statement.lean#L38-L45) attaches exactly the automorphic class with switches $T$. This proves surjectivity onto this whole fibre for **every $n\ge2$ and every odd $\ell$**, conditional on the stated comparison package.

**How much is forgotten?** In rank two and for $T\ne\varnothing$, the isomorphism classes over an algebraic closure of the coefficient field above this member are parametrized, after choosing bases, by
$$
 (\overline{\mathbf Q}_\ell^\times)^T/\overline{\mathbf Q}_\ell^\times
$$
with diagonal scaling. Indeed almost-everywhere matching fixes semisimplification $\alpha\oplus\beta$. A nonsplit extension has a unique stable line since the characters are distinct. The opposite orientation cannot have nonzero $N$ at a linked place: it would require the inverse norm ratio to equal the norm ratio. Thus all such parameters have the displayed orientation. Isomorphism forgets exactly the two endpoint identifications acting by their ratio, and a GL conjugator can be rescaled to determinant one. The localization calculation is compatible with finite coefficient enlargement. A continuous representation over the algebraic closure descends to a finite coefficient field: the inverse images of the matrix groups over the countably many finite subextensions are closed subgroups covering the compact Galois group. By Baire one is open; adjoin the entries of finitely many coset representatives. In particular one switch gives a single class and two switches give a one-parameter family. For empty support the **forward** extension is split; no assertion about reverse extensions with zero monodromy is needed here.

This is not a classification of all higher-rank extensions, nor a statement at $\ell=2$ for $\mathbf Q(i)$. The cyclotomic exclusion fails there.
