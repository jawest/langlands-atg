# Referee report on the projective lift and its determinant

## Decision

I would retain the two arithmetic conclusions of [*Spectral closure for definite special unitary groups of degree three over the Gaussian pair*, §§1–2, revision 8d4b91a](https://github.com/jawest/langlands-atg/blob/8d4b91a2528ee2cade0cd513c801ab972efe6dde/research/reductive-reciprocity/FIELD-CUT-SU3-SPECTRAL-CLOSURE.md), with the proof clarifications below. In particular the finite error after taking a period root needs a continuity argument. Its leading coefficient supplies one. The two Gaussian failures of special-linear lifting are genuine at coefficient prime 3.

The argument extends to **every CM pair, every coefficient prime and every odd rank**, allowing enlargement of the finite coefficient field and finite auxiliary ramification. The local torsion test must include primes over the coefficient prime. For the same Gaussian Hecke list, the first example has a continuous determinant-one lift at 3 and none at 11. The geometric determinant test for a fixed Hecke-character ratio is independent of the coefficient prime.

This report concerns lifting, period descent and character arithmetic only. No spectral classification or projective rigidity is used or reviewed.

## 1. Formulation and the two obstructions

Let $E/F$ be CM quadratic, $F$ totally real, $\Gamma_D$ the absolute Galois group of $D$, and $c\in\Gamma_F$ a complex conjugation of order two. Fix an odd $n\ge3$ and a prime $\ell$. Use geometric Artin reciprocity, $P=-\mathrm{HT}$, $\mathrm{HT}(\chi_{\rm cyc})=-1$, and embeddings into $\overline{\mathbf Q}_\ell$ for labels. Work over finite extensions of $\mathbf Q_\ell$ inside this closure, enlarging as needed. The nonidentity element of $C_2=\mathrm{Gal}(E/F)$ acts on matrices by $\theta(g)=g^{-t}$.

**Theorem.** Suppose a continuous homomorphism
$$
 \bar r:\Gamma_F\longrightarrow\mathrm{PGL}_n\rtimes C_2
$$
projects to the given quotient, is finitely ramified, and has de Rham adjoint on $\Gamma_E$ at every place above $\ell$. It lifts to a continuous homomorphism into $\mathrm{GL}_n\rtimes C_2$ whose restriction to $\Gamma_E$ is geometric, meaning finitely ramified and de Rham above $\ell$. Regularity and connectedness are unnecessary. Reductive projective closure implies semisimplicity of the linear restriction.

For an exact test, first choose the continuous finite-determinant lift $R_0$ on $\Gamma_E$ of §2, with $\delta_0=\det R_0$. Section 3 constructs residues $d_\tau\in\mathbf Z/n$ for all labels $\tau:E\hookrightarrow\overline{\mathbf Q}_\ell$. Suppose $\delta_*$ is a geometric character of $\Gamma_E$ with $\delta_*^c=\delta_*^{-1}$. There is a continuous full lift with determinant $\delta_*$ on $\Gamma_E$ precisely when
$$
  (\delta_*/\delta_0)\bigl(\mathrm{Art}_{E_w}(\mu_n(E_w))\bigr)=1
                  \qquad\text{for every finite }w.                    \tag{1}
$$
There is a geometric such lift precisely when (1) holds and
$$
                     P_\tau(\delta_*)\equiv-d_\tau\pmod n
                             \quad\text{for every }\tau.              \tag{2}
$$
An equivalent test starts with any geometric lift $R$ and $\lambda=\delta_*/\det R$. Test (1) on $\lambda$ and require $n\mid P_\tau(\lambda)$ for every label. Only the finite ramification set of the character being tested can matter in (1). The test concerns the determinant on the index-two subgroup, not a separately prescribed matrix on the outer coset.

## 2. Continuous lifts and the quadratic action

The central isogeny on the identity component gives a generally **noncentral** extension of semidirect products, with kernel $\mu_n^-$ acted on by the quadratic sign. These are coefficient roots of unity. There is no cyclotomic action on this kernel. Choose a continuous cochain lift into $\mathrm{SL}_n\rtimes C_2$. For example use local affine matrix representatives and a local analytic $n$th root of the determinant after a finite coefficient extension about each point. The derivative is nonzero in characteristic zero even for $\ell\mid n$. A finite clopen refinement on the compact profinite source suffices. The resulting error is a continuous two-cocycle giving
$$
                      b\in H^2(\Gamma_F,\mu_n^-).
$$
A continuous finite-valued function on a product of profinite groups factors through finite quotients by compactness. This assertion applies to the error, without requiring the matrix cochain to have finite image.

Embed the kernel in $M^-=\bigoplus_{p\mid n}(\mathbf Q_p/\mathbf Z_p)^-$, identified with the corresponding discrete coefficient torsion. Upon restriction to $\Gamma_E$ the action is trivial. Tate's vanishing gives $H^2(\Gamma_E,M)=0$ by taking primary summands. See [Patrikis, *Variations on a theorem of Tate*, Theorem 2.1.1 and proof, pp. 14–16](https://arxiv.org/pdf/1207.6724#page=19). Corestriction after restriction is two, invertible on these odd-primary groups. Thus the image of $b$ vanishes over $F$. A continuous correcting cochain into the discrete torsion has finite image. Multiplication gives the required full homomorphism with finite determinant on $\Gamma_E$ and coefficients still in a finite extension.

Outside the ramified set of the projective restriction, inertia is scalar with $n$th power in the fixed finite determinant image. This places all such inertias in one finite set. An open normal subgroup avoiding the nonidentity elements of that set in the image cuts out a finite extension, ramified at only finitely many additional places. This proves finite ramification.

Write the image of $c$ as $(B,c)$. Squaring gives $B=B^t$ and
$$
 R_0(cgc^{-1})=B R_0(g)^{-t}B^{-1}.
$$
Already a projective representative of the order-two coset is symmetric up to the possible skew case, which is impossible in odd dimension. If a different linear lift has scalar discrepancy $\xi(g)$ multiplying the right side, then $\xi^c=\xi$ and $\delta\delta^c=\xi^n$ for its determinant $\delta$. Tensoring by $\xi^{(n-1)/2}/\delta$ cancels the discrepancy. If the starting lift is geometric, $\xi$ is geometric by the intertwining line in $\mathrm{Hom}(R^\vee,R^c)$. This checks the exponent and sign of the rank-three shortcut.

Two full lifts aligned over the same projective homomorphism differ on $\Gamma_E$ by a character $\beta$ satisfying $\beta^c=\beta^{-1}$. Conversely such a twist extends by leaving the image of $c$ unchanged. A scalar difference on $c$ can be removed by scalar conjugation since this changes the coset matrix by a square. For geometric lifts their quotient character is geometric by the same Hom argument. With the convention that the cochain error is $s(g)s(h)s(gh)^{-1}$, $b$ is the connecting class of $\delta_0^{-1}$: extend that character as a crossed character with value one at $c$ and multiply the full lift by scalar $n$th roots of its values. Thus determinant one and unrestricted lifting have genuinely different obstruction groups.

## 3. Period argument with labels and continuity

Write $\mathcal B=B_{\rm dR}$ and normalize $v_t(t)=1$. We use the complete DVR $\mathcal B^+$ with residue $\mathbf C_\ell$, the natural inclusion $\overline{\mathbf Q}_\ell\subset\mathcal B^+$, $g(t)=\chi_{\rm cyc}(g)t$ and $\mathcal B^{\Gamma_K}=K$ for finite local $K$. See [Fontaine–Ouyang, §5.2, Definition 5.13, Remark 5.15, Propositions 5.21, 5.23 and Theorem 5.28](https://math.stanford.edu/~conrad/252Page/handouts/galoisrep.pdf#page=147). The distinction there between the valuation topology and the natural topology is important.

### Label convention

For each $\tau:E\hookrightarrow\overline{\mathbf Q}_\ell$ extend it to $i_\tau:\overline F\hookrightarrow\overline{\mathbf Q}_\ell$. Use $K=\mathbf Q_\ell\tau(E)$ and pull the global representation back by $g\mapsto i_\tau^{-1}g i_\tau$ on $\Gamma_K$. Compute matrices with the **identity** coefficient embedding into the period field, first restricting to an open subgroup fixing the coefficient field. A different extension of $\tau$ changes the matrices by constant conjugation over the coefficients.

Here is why this procedure tests every factor. For a fixed place, fix an embedding $i$ inducing it and a sufficiently large finite Galois coefficient field $L/\mathbf Q_\ell$ containing all local conjugates. After finite local extension containing $L$, the tensor $\mathcal B\otimes_{\mathbf Q_\ell}L$ splits by embeddings $j:L\to\overline{\mathbf Q}_\ell$. In factor $j$, apply an element $h\in\Gamma_{\mathbf Q_\ell}$ extending $j^{-1}$ to the period field and conjugate the local subgroup by $h$. The coefficient embedding becomes the identity and the global embedding becomes $hi$. Thus the label is $j^{-1}i|_E$. All relevant labels occur. This also explains why the comparison is unchanged for different factors over one label. Compare [Patrikis, Lemma 2.2.6](https://arxiv.org/pdf/1207.6724#page=28) for the indexing. No automorphism of the abstract coefficient field is silently applied to the Galois representation.

### Splitting the invariant algebra

The representation $\mathrm{End} R_0=\mathbf1\oplus\mathrm{Ad}\bar r$ is de Rham. Work in the factor just specified over a finite local extension $K'$ containing the coefficients and killing $\delta_0$. Comparison is multiplicative, and the invariant matrix algebra over $K'$ becomes $M_n(\mathcal B)$ after scalar extension. It is central simple of degree $n$ by faithful flat descent. Enlarge $K'$ again to split it. The old invariant algebra base changes to the new one by comparison and equality of dimensions. By Skolem–Noether the invariant matrix units are $XE_{ij}X^{-1}$ with $X\in\mathrm{GL}_n(\mathcal B)$. Hence for $g\in\Gamma_{K'}$,
$$
 R_0(g)g(X)=a_g X,\qquad a_g^n=g(D)/D,\qquad D=\det X.
$$
Here and below the representation denotes the labelled pullback. Set $d_\tau=v_t(D)\bmod n$. Two choices of units over a common extension are conjugate over that extension. Thus $X$ changes on the right by a constant invertible matrix and by a scalar period, changing $v_t(D)$ by a multiple of $n$. Further finite base extension does not change $d_\tau$. A different finite-determinant lift differs by a character of finite order, killed after finite extension.

For the conjugate label choose $i_{\tau c}=i_\tau c$. The local fields are identical and the matrices are $BR_0(g)^{-t}B^{-1}$. The splitting matrix $BX^{-t}$ works with scalar $a_g^{-1}$. Consequently
$$
                           d_{\tau c}=-d_\tau .
$$
This proof covers split places too. It avoids identifying global complex conjugation with an element of a fixed decomposition group, which is impossible at split places.

### Exact local criterion

Suppose $\beta$ is continuous and $\lambda=\beta^n$ is geometric. Write $k_\tau=P_\tau(\lambda)$ and choose a labelled period $y$ with $\lambda(g)g(y)=y$. Then $v_t(y)=-k_\tau$ by the filtration convention, as checked by $y=t^{-1}$ for cyclotomic. If $k_\tau\equiv-d_\tau$, the element $D/y$ has valuation divisible by $n$. Its unit part has an $n$th root by Hensel, since the residue field is algebraically closed of characteristic **zero**. Thus choose $u^n=D/y$. For $U=X/u$ we get
$$
       (R_0\beta)(g)g(U)=e_g U,\qquad
       e_g=\beta(g)a_g\,u/g(u),\qquad e_g^n=1.
$$

**Continuity check.** Enlarge the base to contain $\mu_n$. The error is then a homomorphism. Finite range alone does not prove its kernel open. Let $m$ be the minimum entry valuation of $U$ and let $U_0$ be the nonzero residue matrix of $t^{-m}U$. Reduction gives
$$
        e_g U_0=\chi_{\rm cyc}(g)^m (R_0\beta)(g)g(U_0)
                         \quad\text{in }M_n(\mathbf C_\ell).
$$
Read any nonzero coordinate of $U_0$. The right side varies continuously in the ordinary $\mathbf C_\ell$ topology. Thus $e_g$ is continuous and is killed over a finite extension. This avoids an invalid appeal to continuity for the discrete-residue $t$-adic topology.

After this extension $U$ is an invariant basis. Conversely a comparison basis $Y$ for $R_0\beta$ gives invariant endomorphism units, so $v_t(\det Y)\equiv d_\tau$. Its determinant is a period for $\lambda$ after killing $\delta_0$, proving necessity. Simultaneously pass to a finite Galois extension working for all the finitely many factors of a given place. Their bases give full comparison dimension. Ordinary semilinear finite Galois descent on the invariant space gives full dimension over the original local field, since the invariants of the period field over the extension are that extension. This proves the equivalence
$$
 R_0\beta\text{ de Rham at every }w\mid\ell
 \quad\Longleftrightarrow\quad
 P_\tau(\beta^n)\equiv-d_\tau\pmod n\quad\text{for all }\tau .          \tag{3}
$$
It would be circular to assume that $\beta$ itself is de Rham.

## 4. Roots of characters without class-number restrictions

Here are elementary proofs of the character assertions used to finish the argument. For comparison, [Conrad, *Lifting global representations with local properties*, Theorem 1.4(1), §3 and Lemma 4.1, Proposition 4.2, Appendix B](https://math.stanford.edu/~conrad/papers/locchar.pdf) gives the general local-global backdrop and the rank-one Hodge results. Odd powers avoid the exceptional Grunwald–Wang case. His central lifting theorem cannot simply be applied to the inversion action over $F$.

**Profinite root lemma.** If $A$ is profinite abelian, a continuous character $\lambda:A\to L^\times$ for a finite $\ell$-adic field has a continuous $n$th root over some finite extension precisely when $\lambda(A[n])=1$.

Indeed define $f(x^n)=\lambda(x)$ on $A^n$, continuous by the compact quotient property. On a sufficiently small open subgroup $U$ there is a continuous character $r=\exp((\log\lambda)/n)$ by shrinking inside the exponential domain, including when $\ell\mid n$. On $U\cap A^n$ the ratio $r/f$ has finite image and is continuous. Shrink $U$ again until that ratio is identically one there. Glue the two characters on $UA^n$. This is open of finite index, so extend to $A$ by adjoining roots for successive cyclic steps. The extended character has the desired $n$th power because it restricts to $f$ on $A^n$. This argument does not assume $A^n$ open.

If $A=\Gamma_E^{\rm ab}$ and $\lambda^c=\lambda^{-1}$, a root $\gamma$ can be replaced by
$$
                \beta=\gamma(\gamma\gamma^c)^{(n-1)/2}.
$$
The parenthesized character is invariant and killed by $n$, so $\beta\beta^c=1$ and $\beta^n=\lambda$. Every continuous finite-coefficient character here is unramified almost everywhere. For example, under reciprocity the product of unit groups away from $\ell$ maps on each factor into finite torsion by the local pro-prime filtration. All that torsion belongs to one finite subgroup of the coefficient field, and continuity kills almost all factors.

**Local detection for anticyclotomic characters.** For odd $n$, the condition on $A[n]$ is equivalent to killing every local $\mu_n(E_w)$. Necessity is immediate. To prove sufficiency, use global reciprocity in the form
$$
 A\simeq\mathbb A_{E,f}^\times/\overline{E^\times},
$$
with closure in the finite idèles. Indeed the complex archimedean groups are connected, and passage to all finite ray quotients gives this description by ideal class finiteness. In particular this is not a quotient by just the global roots of unity in general.

Represent $a\in A[n]$ by $x$. Then $x^n=e u$ for $e\in E^\times$ and $u$ in the closure of global units, by intersecting the closure with the open subgroup of integral units after removing valuations. For $q(x)=x/c(x)$ the image under $q$ of every global unit is a root of unity by Kronecker, hence the same holds diagonally for the closure. Thus $q(x)^n\in E^\times$ is everywhere locally an $n$th power. It is globally one. For each prime power $p^j\Vert n$ apply Chebotarev to the splitting field of the corresponding radical polynomial. Every Galois element fixes a root. Over $E(\mu_{p^j})$ the action is by translations so is trivial. The remaining group is cyclic since $p$ is odd, and its generator fixes a root. Combine coprime powers by Bézout.

Divide $q(x)$ by this global root. The result is a product of local $n$-torsion units, killed by the character by continuity. Therefore $\lambda(a)^2=1$ by anticyclotomicity, and $\lambda(a)=1$ since $n$ is odd. This proof treats possible ideal class torsion and the closure of global units without Leopoldt.

**Obtaining a root after finite adjustment.** For the underlying divisibility up to finite twist see [Patrikis, Lemma 2.3.15](https://arxiv.org/pdf/1207.6724#page=35). Here is an anticyclotomic version when the determinant is free. For any geometric anticyclotomic $\lambda_0$, its restriction to $A[n]$ has finite image. The inverse restriction extends to a finite-order character $\phi$ on $A$: choose an open subgroup whose intersection with $A[n]$ is killed and extend on the resulting finite quotient. Set
$$
              \epsilon=(\phi/\phi^c)^{(n+1)/2}.
$$
It is anticyclotomic and agrees with $\lambda_0^{-1}$ on $A[n]$, because there $\phi/\phi^c=\lambda_0^{-2}$. Thus $\lambda_0\epsilon$ has a continuous anticyclotomic root without any change of labelled weights. This works even when $\ell\mid n$ and local torsion is present. The adjustment would be invalid for a prescribed determinant.

## 5. Realizing weights and finishing the proof

For each integer list $k_{\tau c}=-k_\tau$ one can construct an anticyclotomic geometric character with exactly these $P$-weights. Fix a complex identification of the coefficient closure and put $T=U(1)_{E/F}$. On the compact real product of $T$ prescribe the circle powers $k_\tau$, one embedding per pair. Pullback by $q$ gives phases $(z/\bar z)^{k_\tau}$. The finite maximal compact subgroup of the adelic torus together with infinity intersects $T(F)$ in $\mu(E)$. Choose a finite unit character cancelling the infinity character on this finite diagonal subgroup: at one finite place reduce deeply enough to separate all its elements, then extend on the finite abelian quotient. Extend by one on $T(F)$ and then to the remaining finite quotient. Finiteness follows by orienting the split prime pairs and recording the ideal class of the product of the oriented primes with the specified valuations. A principal product generated by $x$ realizes those valuations by $q(x)$. This proves the extension assertion even when split uniformizer values have to be chosen by taking roots.

The pullback is an algebraic Hecke character trivial on base idèles. Explicitly its $\ell$-adic avatar on finite idèles is the finite Hecke factor transported to $\overline{\mathbf Q}_\ell$ times the algebraic monomial
$$
                        \prod_\tau\tau(x_{w(\tau)})^{k_\tau}.
$$
This formula cancels the finite factor on global principal elements. It is continuous with finite coefficient field: the finite factor on units has finite image, and values on prime ideals are in a fixed number field by taking fixed ideal class representatives and using the principal formula in the normal closure. The avatar descends to $A$. With geometric reciprocity the local algebraic exponent on units is $P$, as fixed by the cyclotomic normalization. See [Conrad, Lemma 4.1 and Appendix B](https://math.stanford.edu/~conrad/papers/locchar.pdf#page=11) for local algebraicity and [Patrikis, §2.3.2, Theorem 2.3.13](https://arxiv.org/pdf/1207.6724#page=34) for the reverse rank-one correspondence. Conrad's arithmetic Artin convention in Proposition B.4 must be inverted when comparing exponents. Equivalently define the desired signs by the local monomial under geometric Artin.

Take $k_\tau\equiv-d_\tau$ in one label per conjugate pair and the opposite integer at the other. Apply the finite adjustment of §4 and take the resulting continuous anticyclotomic root $\beta$. Formula (3) proves that $R_0\beta$ is geometric. The connected normal unipotent radical of its closure maps trivially into a reductive projective closure and has to be scalar, hence trivial. This proves the semisimplicity assertion. For fixed $\delta_*$ apply §4 to $\delta_*/\delta_0$ without adjustment, then (3). This proves (1)–(2). Starting instead from $R$, the root of $\delta_*/\det R$ is geometric precisely when the weights are divisible by $n$: divide the local algebraic monomial on a sufficiently small open subgroup, where the ratio to the root is finite torsion. Conversely a geometric root necessarily divides every labelled weight. Compare Conrad, Proposition 4.2.

Any geometric anticyclotomic character corresponds to a Hecke character trivial on base idèles. Indeed its restriction to the base kills norms, so is trivial or the character of $E/F$. The integral opposite infinity exponents give trivial restriction on each real multiplicative group, excluding the latter. Hilbert 90 then gives descent through $q$ (also adelically, using unit surjectivity at unramified places). In particular arbitrary integral paired shifts are available. The ordered middle weight in odd rank changes sign under conjugation, so it can be made zero simultaneously at all labels. This does not force determinant one. The sum of the weights modulo $n$ survives common translation. Subtracting the half sum of positive roots does not change it, so the same congruence detects triviality on the local compact special-unitary center by the scalar action on a highest weight. This is only the weight obstruction.

**Comparison with the lifting literature.** [Patrikis, Hypothesis 3.2.4, Proposition 3.2.7 and Theorem 3.2.10](https://arxiv.org/pdf/1207.6724#page=73) should be distinguished. The proposition assumes full algebraic monodromy in the indicated connected group. The theorem allows arbitrary image but retains the stated symmetry hypothesis, interpreted after finite restriction in the disconnected case. The given outer action controls the defining projective representation and need not by itself identify every irreducible representation of a smaller connected monodromy group with its dual under that action. The proof above uses only the period algebra and the paired determinant residues. It requires no assertion of this stronger symmetry.

## 6. Falsification tests

### Gaussian pair at 3

For $E=\mathbf Q(i)$, class number one gives $\Gamma_E^{\rm ab}=\widehat{\mathcal O}_E^\times/\mu_4$. This follows directly from finite ray quotients. At 3 the local units are $\mu_8\times\mathbf Z_3^2$ by unramifiedness and the principal-unit logarithm, so there is no local cubic torsion there. Elsewhere the only possible cubic obstruction is on residue units. This recovers the stated continuous test. Dividing the exponents on an open subgroup is a separate geometric test, since a continuous root on $\mathbf Z_3$ may have fractional Sen weight.

For even $k$ the Hecke character with infinity phase $(z/\bar z)^k$ and inverse phase on principal ideal generators is unambiguous: $u/\bar u=u^2$ for $u\in\mu_4$. Its finite parts are unramified. For odd $k$ the proposed dyadic repair works with **modulus $4\mathcal O_{E,2}$**. If $x=a+bi$ is a unit then $a,b$ have opposite parity, and
$$
 x/\bar x=(a^2-b^2+2abi)/(a^2+b^2)\equiv\pm1\bmod4.
$$
The sign character takes $i$ to $-1$ and kills rational units. Its $k$th power cancels the phase on global units. No choice of a fourth-root branch modulo the maximal ideal is involved.

Let $\lambda_2$ denote the even phase of weight two, using the same notation for its avatar. Both lists below define full sections by diagonal restriction and $(I,c)$ on the outer element, because each line is anticyclotomic.

* For $(1,\lambda_2,\lambda_2^3)$ the determinant is $\lambda_2^4$ with first weight eight. At 3 its inverse has a continuous cube root but no geometric one. This also tests the period argument on an actual non-de Rham finite-determinant lift. Twist the displayed representation by that continuous root. In the resulting determinant-one lift the endomorphism units are unchanged, so the residue computed from a basis for the original representation is $-8\bmod3$. A zero residue here would contradict (3).
* For $(1,\lambda_2,\lambda_2^2\nu)$ take $\nu$ of order three from $\mathbf F_{121}^\times/\mathbf F_{11}^\times$. The quotient has order 12 and the character kills the image of the Gaussian units. It extends with trivial infinity by the class-number-one description and is anticyclotomic by the residue norm. It detects order-three torsion since $v_3(120)=1$. The determinant has first weight six but fails (1) at 11. Thus compact center triviality cannot replace the local test.

### Changing coefficient prime

For the first list, at an odd coefficient prime $\ell\ne3$ there is no finite Hecke ramification to check. At a split $\ell$, the avatar of the determinant on the two unit factors is $x^{8}$ and $x^{-8}$, respectively. It detects cubic torsion exactly for $\ell\equiv1\bmod3$ among split primes. At an inert $\ell$ its value on a primitive cube root $\zeta$ is $\zeta^{8(1-\ell)}$, so it detects cubic torsion exactly for $\ell\equiv2\bmod3$ among inert primes. At 2 the ramified Gaussian completion has no $\mu_3$ apart from one. Hence the continuous determinant-one lift **fails exactly for primes $\ell\equiv1,11\bmod12$**, and succeeds at 2 and 3 and for the other residue classes of primes. In particular 11 reverses the continuous answer at 3. The geometric lift with determinant one fails for every prime by the weights. In the second list the cube factor $\lambda_2^3$ always kills local cubic torsion and $\nu$ still detects it at 11 even for coefficient prime 11.

In general, if a prescribed ratio arises from one fixed algebraic anticyclotomic Hecke character, geometric root existence is independent of $\ell$. Failure of divisibility of any exponent rules it out everywhere. Otherwise the local monomial inserted in the avatar at $\ell$ is itself an $n$th power and does nothing on $\mu_n$. Only the finite Hecke factors then matter. This does not construct a compatible family of linear lifts of unrelated projective systems.

### Why the prime over 3 cannot generally be dropped

Take $E=\mathbf Q(\sqrt{-21})$. At 3 the completion is $\mathbf Q_3(\sqrt{-3})$ since $7$ is a square in $\mathbf Q_3$. Complex conjugation inverts the local $\mu_3$. In the compact local torus choose a finite-order character detecting this subgroup and killing $-1$, by reducing sufficiently deeply to inject $\mu_6$ and extending the character from that finite subgroup. Take trivial characters at infinity and on every other maximal compact. The only global units are $\pm1$, so the construction of §5 extends these data to an automorphic torus character of finite order. Its pullback $\nu$ by $q$ detects $\mu_3$ at 3 since $q(\zeta)=\zeta^2$. It is unramified elsewhere. For any geometric anticyclotomic $\kappa$ of first weight one use $(1,\kappa,\kappa^2\nu)$. The determinant has weight three and passes every test away from 3, yet no continuous determinant-one lift exists. The obstruction is entirely at the omitted prime.

## 7. Recommended changes to the argument under review

1. State that the analytic splitting argument uses the given finite coefficient field locally enlarged, and that only the finite error factors through a finite quotient. Keep the quadratic and cyclotomic actions separate.
2. Insert the paired-embedding calculation and the leading-coefficient continuity check from §3. The valuation congruence is on the determinant of a matrix giving invariant **endomorphism** units. The initial matrix need not be an invariant vector basis.
3. Keep the omission of 3 explicitly Gaussian and coefficient-specific. For wider use replace the ideal-class-one argument by §4 and allow finite adjustment only in the unrestricted problem.
4. Retain the qualifications on ramification and coefficients. The proof supplies no fixed field of definition for every root, no lifting with unchanged conductor, no crystalline comparison, and no result for even rank. Oddness was used for corestriction, anticyclotomic adjustment and the local-global power argument.
