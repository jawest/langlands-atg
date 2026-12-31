# Split SLₙ: exact occurrence in the discrete spectrum through ambient self-twists

**Reviewed mathematical result, 30 December 2026.** Read together with the [referee and generalization](SLN-DISCRETE-RESTRICTION-REFEREE.md), especially its rigorous Casimir spectral argument, absolute-value cross-fibre continuity, and residual normalization repairs. No Lean check. This concerns the *automorphic* side of the closure contract, including residual representations, independently of gln. It complements the existing arithmetic [Levi passage](SLN-LEVI-PASSAGE.md), and extends the cuspidal restriction rule in [REVERSE-TYPE-A-CLOSURE.md](REVERSE-TYPE-A-CLOSURE.md) by a spectral Fourier argument. No global arithmetic enhancement equivalence or end-to-end Lean theorem is claimed. The referee supplies the independent proof of exhaustion in §4 and the direct cusp argument; the original proof below is retained with those supplements.

## 1. Statement

Let \(F\) be any number field, \(G=\mathrm{GL}_n\), \(H=\mathrm{SL}_n\). Let \(\Pi\) run through the unitary discrete automorphic representations of \(G(\mathbf A_F)\), modulo unitary automorphic determinant twists. We use the usual positive norm center quotient, equivalently \(G(\mathbf A_F)^1=\{g:|\det g|_{\mathbf A_F}=1\}\) and extend the representations trivially along the chosen positive real norm splitting. Write
\[
 B=F^\times\backslash(\mathbf A_F^\times)^1,\qquad
 X(\Pi)=\{\lambda\in B^\vee:\Pi\otimes(\lambda\circ\det)\simeq\Pi\}.
\]
For \(\lambda\in X(\Pi)\), let \(T_\lambda\) be multiplication by \(\lambda(\det g)\) on the **actual global discrete automorphic model** of \(\Pi\). The operators commute with \(H(\mathbf A_F)\) and form a genuine representation of the finite group \(X(\Pi)\).

For each local constituent \(\sigma_v\subset\Pi_v|_{H(F_v)}\), choose a restricted product \(\sigma=\otimes'_v\sigma_v\), spherical almost everywhere. The abstract restriction is multiplicity-free, so \(T_\lambda\) acts on its \(\sigma\)-summand by a character \(a_{\Pi,\sigma}(\lambda)\) of \(X(\Pi)\). Then:

* The restriction to the identity determinant fibre of the actual model contains exactly one copy of \(\sigma\) if \(a_{\Pi,\sigma}=1\), and no copy otherwise.
* Restriction images of different global determinant-twist orbits are orthogonal. Every discrete automorphic representation of \(H\) occurs in some such image.
* Consequently the exact discrete multiplicity is
\[
 m^H_{\rm disc}(\sigma)
 =\sum_{[\Pi]:\,\sigma_v\subset\Pi_v|_{H(F_v)}\ \forall v}
       \frac{1}{|X(\Pi)|}\sum_{\lambda\in X(\Pi)}
                              a_{\Pi,\sigma}(\lambda).
\tag{1}
\]
The sum counts actual copies: each summand is zero or one. The cuspidal part is the same sum restricted to cuspidal \(\Pi\), the residual part restricted to residual \(\Pi\). Finiteness on the left is the usual admissible discrete automorphic multiplicity theorem; the equality shows only finitely many summands contribute for fixed \(\sigma\).

The point is that (1) is valid also for the nongeneric residual Speh representations, for which a rational Whittaker-genericity test is not appropriate. The scalar is computed without assuming an automorphic SLₙ occurrence: use global self-twists of the **ambient** GL discrete datum; §5 gives the local normalization by its cuspidal seed. The formula for the actual arithmetic fibre over this set of GL twist orbits is a separate task.

## 2. Local and global abstract restriction

At a nonarchimedean place the restriction of every irreducible admissible representation of split \(\mathrm{GL}_n(F_v)\) to \(\mathrm{SL}_n(F_v)\) is finite and multiplicity-free, including non-generic representations, by [Tadić, Notes on representations of non-Archimedean SL(n), Theorem 1.2](https://msp.org/pjm/1992/152-2/pjm-v152-n2-p11-s.pdf). At a real/complex place one can use finite Clifford theory after adjoining the scalar center: the quotient \(F_v^\times/(F_v^\times)^n\) is cyclic (order at most two), and projective representations of a cyclic quotient have no nontrivial Schur multiplier over \(\mathbf C\). The scalar center acts by a character and does not change the restriction multiplicity. At almost all unramified places there is a unique spherical restriction constituent: the hyperspecial line of the GL representation lies in it, and the standard unramified SL restriction packet has exactly one spherical constituent for the fixed hyperspecial subgroup. For a direct check, the quotient \(G(\mathcal O_v)/H(\mathcal O_v)\) acts on \(\Pi_v^{H(\mathcal O_v)}\); any character of this compact abelian quotient that occurs would give a hyperspecial fixed vector for a corresponding determinant-twist of \(\Pi_v\). Since an unramified GL parameter cannot remain unramified after a ramified scalar twist, only the trivial character occurs, and the hyperspecial line has dimension one. The restricted tensor product is therefore an abstract Hilbert direct sum of the products of local constituents, with multiplicity one. Every smooth vector in one such product can be taken smooth for \(G\) (locally \(H\) times center is open; at infinity the center acts by a smooth character); conversely the algebraic restricted product of local smooth vectors decomposes into finitely many summands.

By GL discrete multiplicity one and the Mœglin–Waldspurger classification, the automorphic model of \(\Pi\) has multiplicity one, so the operator of multiplication by a self-twist preserves that model. Its sign convention as an intertwiner is immaterial here because we fix the operator itself rather than select an arbitrary scalar. The determinant identity kills the \(n\)-th power of every self-twist; outside a fixed finite set a self-twist must be unramified because the GL parameter is unramified and scalar tensoring cannot cancel nontrivial inertia. By global class field theory the resulting finite-order characters of bounded order and fixed ramification set form a finite group (at residue characteristic dividing \(n\) use that the local quotient by \(n\)-th powers is finite, hence conductor bounded). Thus \(X(\Pi)\) is finite. It acts by scalars on each multiplicity-one \(H\)-summand, and the operators multiply exactly as characters do.

## 3. Identity-fibre projector

The determinant fibration
\[
 G(F)\backslash G(\mathbf A_F)^1 \longrightarrow B
\]
has each fibre identified with \(H(F)\backslash H(\mathbf A_F)\) by a lift \(g_b\) of \(b\). Haar measures can be normalized with total mass one on \(B\) and common fibre Haar measure (unimodularity and the determinant split); the identification changes by automorphisms preserving fibre Haar measure. Let \(f\) be a smooth vector of the discrete model \(\Pi\) in one \(H\)-summand \(\sigma\). Define the fibre norm
\[
 I_f(b)=\int_{H(F)\backslash H(\mathbf A_F)}
                    |f(hg_b)|^2\,dh .
\]
This is well-defined even before asserting finiteness on every fibre. Indeed different lifts differ by a rational \(G(F)\) element and an \(H\) element, which preserve the quotient integral. The integrand is smooth and \(f\) is invariant on the right by a compact open subgroup at finite places and equivariant by the global unitary central character. Therefore \(I_f\) is invariant under an open subgroup of \(B\): use the determinant of the finite right stabilizer and the archimedean connected norm-one central scalars (whose determinant image is the identity component of the norm-one archimedean group). This gives an open subgroup of the idèle class base, with finite index by compactness. The integral over \(B\) is finite by Fubini; so the locally constant nonnegative function is finite **on every fibre**, including the identity, not just almost everywhere. No cuspidal decay is used. The same argument applies to cross-products \(I_{f,f'}(b)\) for smooth vectors, using common stabilizers and the common kernel of the ratio of their archimedean central characters when needed. In the cross-orbit case the archimedean ratio need not have open kernel; see the separate reduction below.

By Fubini its normalized Fourier coefficient at \(\lambda\) is
\[
 \widehat I_f(\lambda)
  = \langle f,T_\lambda f\rangle_{L^2(G(F)\backslash G^1)} .
\]
It is zero unless \(\lambda\in X(\Pi)\), since other twists of a discrete automorphic representation lie in orthogonal irreducible subspaces. On \(X(\Pi)\) it equals \(\overline{a_{\Pi,\sigma}(\lambda)}\|f\|^2\), where we use an inner product linear in the first variable. Fourier inversion at the identity is legitimate because \(I_f\) is locally constant on a compact group and the indicated Fourier sum is finite. Hence
\[
 \|f|_H\|^2=\|f\|^2\sum_{\lambda\in X(\Pi)}
                      \overline{a_{\Pi,\sigma}(\lambda)}
   =\begin{cases}|X(\Pi)|\|f\|^2 & a_{\Pi,\sigma}=1,\\
                     0 & a_{\Pi,\sigma}\ne1.
     \end{cases}
\tag{2}
\]
Thus the restriction map on this summand is either zero or a scalar multiple of an isometry, and nonzero images are actual irreducible closed discrete subrepresentations of \(L^2(H(F)\backslash H(\mathbf A))\). This proves the first assertion including residual \(\Pi\). Smooth tensor vectors are dense in each summand, so (2) gives the completion; distinct \(\sigma\)-summands are orthogonal by unitary inequivalence.

If \(f,f'\) belong to discrete representations \(\Pi,\Pi'\) of distinct determinant-twist orbits, use the fibre cross-product. Its absolute value is bounded by the product of the two fibre norms, which are bounded on the compact base. Its Fourier coefficients vanish since every determinant twist of \(\Pi'\) is inequivalent to \(\Pi\). Thus it is zero almost everywhere. For evaluation at the identity one does not need an open kernel for the ratio of the archimedean central characters: near the identity in the base, use the finite-level determinant right stabilizer and the archimedean connected central lifts as above. The absolute value of the cross-product on these lifts is constant on a neighborhood of the identity (it need not define a scalar character on the quotient if the archimedean power map has kernel). Thus the almost-everywhere vanishing implies vanishing there as well, as made precise in referee Lemma 3.5. This proves orthogonality of the restriction subspaces. Determinant twists within the same orbit do not change restriction to \(H\) at all, since multiplication by the character is the identity on the identity fibre.

## 4. Exhaustion of the discrete spectrum

The following argument also indicates why only *relative* imaginary inducing parameters matter.

Let \(\mathcal V\) be the closed span in \(L^2(H(F)\backslash H(\mathbf A_F))\) of all the discrete restriction images just constructed. It is \(H\)-stable. It is also stable under rational conjugation by \(G(F)\): conjugating a restricted automorphic function by a rational element is the restriction of an ambient right translate (after left automorphy), and each discrete ambient space is stable under that action. Suppose \(\mathcal V^\perp\) contains an irreducible discrete automorphic subrepresentation \(\sigma\). This follows if a discrete representation lacks some of its finite-multiplicity copies in \(\mathcal V\), by orthogonal complete reducibility of the discrete spectrum. Pick a nonzero smooth vector \(u\) there and its infinitesimal character at one archimedean place \(v_0\).

Extend it measurably along the determinant fibration: choose measurable representatives \(g_b\), and set \(f(hg_b)=u(h)\), or use any nonzero bounded scalar function of \(b\) times this section. This is a nonzero \(L^2\) vector, since the base is compact and all fibres have the same measure. All its fibre functions are orthogonal to the restrictions of all translates of every ambient discrete smooth form. Therefore \(f\) is orthogonal to the entire discrete spectrum of \(G^1\) by Fubini. At the chosen archimedean place, the quadratic Casimir \(C_H\) of the derived group has the fixed eigenvalue \(c_\sigma\) on each fibre function for the right action; conjugation by \(g_b\) preserves the enveloping-algebra center and the Casimir. This holds distributionally on the direct integral of fibres. If desired smooth \(f\) by convolution with a compactly supported smooth approximate identity on \(G^1\); this preserves the eigen equation (the Casimir in the derived factor is invariant under all components) and orthogonality to the discrete spectrum. Some such smoothing is nonzero.

Now use the usual Langlands direct-integral decomposition of the continuous GL spectrum. It is indexed by a proper Levi \(\prod_{i=1}^r\mathrm{GL}_{n_i}\) with \(r\ge2\), a fixed discrete automorphic datum of the Levi modulo the positive norm centers, and the imaginary unramified twists \(it_i\) on the Levi modulo the one overall norm character, with Lebesgue-class spectral measure (and the Weyl association quotient). For every fixed datum the derived infinitesimal character at \(v_0\) of its induced representation is obtained by concatenating the fixed inducing infinitesimal characters shifted within block \(i\) by \(it_i\), then subtracting the mean from all \(n\) coordinates. At a complex place use one complex Lie-algebra factor with the ordinary norm giving a harmless positive factor, or the sum of the two quadratic Casimirs. The quadratic Casimir eigenvalue is a nonconstant quadratic polynomial in the relative real variables \(t_i-\bar t\), with highest-degree term a nonzero multiple of
\[
 -\sum_i n_i(t_i-\bar t)^2,\qquad
         \bar t=\frac1n\sum_i n_i t_i .
\]
The quadratic form is negative definite on the \(r-1\) relative directions (up to the conventional nonzero scale of the Casimir). Thus the set of unitary induction parameters with any one prescribed eigenvalue \(c_\sigma\) has Lebesgue measure zero in each continuous family. This remains true after the finite Weyl association quotient. The discrete Levi datum set is countable in the norm-one normalization. On the smooth direct-integral vectors, the action of \(C_H\) is by the displayed scalar on each spectral representation. An \(L^2\) eigenvector with eigenvalue \(c_\sigma\) in the continuous spectrum must consequently vanish. This contradicts the nonzero \(f\), proving exhaustion of the discrete \(H\) spectrum.

For the spectral input use the usual Langlands spectral decomposition with discrete Levi data, including residual discrete data, and imaginary twists modulo the overall split center. For GL these discrete data are the Mœglin–Waldspurger classes; see [Badulescu–Renard §18](https://arxiv.org/pdf/0905.4143). The Casimir argument depends on the exact continuous measure being absolutely continuous in all the proper-Levi *relative* imaginary directions, not on a formal induction parameterization that also includes isolated residual poles (the latter are already discrete data or their continuous inductions). This is the place to check the exact spectral theorem normalization in independent review. No claim is made concerning the continuous \(H\) fibre multiplicity formula itself.

By Labesse–Schwermer every actual cusp of \(H\) comes from a cusp of \(G\) and its restriction is cuspidal. Since cuspidal and residual GL twist orbits are distinct, (2) and orthogonality show that the other images are orthogonal to the cusp subspace. Hence the same sum separates cusp and residual multiplicities, giving (1).

## 5. Normalization for residual Speh data

Write the global \(\Pi=\operatorname{MW}(\tau,b)\), with \(\tau\) unitary cuspidal on \(\mathrm{GL}_a\), \(ab=n\). Then \(X(\Pi)=X(\tau)\): twisting commutes with normalized induction and the unique quotient, and uniqueness of the global discrete pair \((\tau,b)\) proves the converse. In particular self-twists of a Speh do not introduce mysterious additional global characters.

For \(\lambda\in X(\tau)\), at every place use the local self-twist intertwiner on \(\tau_v\) normalized by its fixed Whittaker functional. Global Whittaker uniqueness and the product formula for a rational Whittaker model identify the tensor product with multiplication by \(\lambda(\det)\) on the actual cusp \(\tau\): that multiplication is the identity on the unipotent integration defining the global Whittaker functional, and the normalized product has the same property. Induce the tensor product of these intertwiners over the \(b\) copies of \(\tau_v\), with the usual Speh exponents, to give the normalized intertwiner on the local unique Langlands quotient \(\Pi_v\). This uses the standard local Langlands quotient description of the residual Speh. The local factors are identity-normalized on the distinguished spherical fibre at almost all places, so their restricted tensor product is defined.

On the global induced module, multiplication by \(\lambda(\det g)\) commutes with the global Eisenstein operator after twisting the inducing data by the same determinant character: in the absolutely convergent sum \(\lambda(\det\gamma)=1\) for every rational summand. The identity persists under meromorphic continuation and extraction of the residual coefficient, by linearity. The residual realization of \(\operatorname{MW}(\tau,b)\) is the image of that operator, and the preceding normalized tensor product therefore descends to the exact global operator \(T_\lambda\) on this actual model. Compare [Mœglin–Waldspurger discrete classification as recalled in Badulescu–Renard §18](https://arxiv.org/pdf/0905.4143#page=44) and the explicit multi-residue construction in [Jiang–Liu, §§2–4](https://www-users.cse.umn.edu/~jiang034/Papers/imrn12.pdf). This supplies a computable local description of \(a_{\Pi,\sigma}(\lambda)\): evaluate that locally normalized quotient intertwiner on each multiplicity-one local restriction constituent and multiply its scalar. For \(b=1\) it is exactly the Whittaker-normalized cuspidal rule. For \(b>1\) the normalization is inherited from the seed; it is not a choice of Whittaker functional of the nongeneric Speh.

As a simple check \(\operatorname{MW}(\chi,n)=\chi\circ\det\) for a Hecke character \(\chi\) has trivial self-twist group, restricts to the trivial \(H\)-representation, and all choices of \(\chi\) lie in a single determinant-twist orbit. The rule contributes one copy of the constant function, not one for every \(\chi\).

## 6. Use and remaining gaps

This automorphic multiplicity formula includes the subgroup's entire discrete spectrum if the exhaustion proof and the local normalization pass review. It also gives an explicit residual packet recognition test conditional only on established GL spectral/representation theorems. It does not replace the Galois-side classification of which projective parameters and joint arithmetic enhancements label the same ambient orbit, nor resolve continuous non-discrete \(H\) spectral fibres or the nonsemisimple geometric image problem. The proof is independent of gln and needs no new global transfer. The full split SLₙ row remains open pending its arithmetic and remaining automorphic gates. No Lean build has been performed.
