# Nongeneric unitary examples: two occurrences and a monodromy obstruction

These examples are separate from the generic pure-inner theorem. The quasi-split construction uses the published residual, theta and quasi-split classification results named below. The inner-form example uses actual local and global representations rather than a claimed global nongeneric pure-inner packet classification.

## 1. A simple parameter with both residual and cuspidal occurrence

Take
\[
E=\mathbf Q(i),\qquad \eta=\chi_{-4},\qquad
G=U_{E/\mathbf Q}(2,2),
\]
with Mok’s standard embedding \(\kappa=+1,\chi_+=1\).

**Theorem.** Let \(f\) be a normalized primitive form of weight seven, level four and character \(\eta\), with \(a_3(f)\ne0\). Write \(\pi=\pi_f\) in unitary normalization and
\[
\tau=\mathrm{BC}_{E/\mathbf Q}(\pi),\qquad
\psi=\tau[2].
\]
Then \(\psi\) is a simple discrete nongeneric Arthur parameter for \(G\). Its weak standard base-change family
\[
\Lambda=(\tau\nu_E^{1/2})\boxplus(\tau\nu_E^{-1/2})
\]
occurs in both the residual and cuspidal spectra of \(G\).

Here are the argument and its exact dependencies.

### The modular input exists

The eta quotient
\[
h(z)=\frac{\eta_{\rm Ded}(2z)^{22}}
{\eta_{\rm Ded}(z)^4\eta_{\rm Ded}(4z)^4}
=q+4q^2-8q^3+\cdots
\]
belongs to \(S_7(\Gamma_0(4),\chi_{-4})\). The [eta-quotient criteria, Theorems 1.2 and 1.4](https://arxiv.org/pdf/1901.10511#page=2) give both congruence sums equal to 24, character \(\chi_{-4}\), and cusp orders \(1,3/2,1\) at denominators \(1,2,4\).

The character has conductor four, so there is no oldspace from lower level. Some normalized eigenform in this space has nonzero third coefficient.

Since \(3\) is inert, \(\pi\not\simeq\pi\otimes\eta=\pi^\vee\). [Henniart, Theorems 1 and 4](https://numdam.org/item/10.24033/bsmf.2622.pdf#page=5) therefore give cuspidal cyclic base change with
\[
\tau^c\simeq\tau\simeq\tau^\vee,\qquad\omega_\tau=1.
\]

### Parity and residual occurrence

The positive Asai representation uses the flip. Consequently
\[
L^S(s,\tau,\mathrm{As}^+)
=\zeta^S(s)\frac{L^S(s,\pi\times\pi)}{L^S(s,\eta)}.
\]
The alternating line carries \(\eta\det\pi=1\). The remaining quotient is finite and nonzero at one by [Jacquet–Shalika II, §§3.6–3.7](https://www.math.columbia.edu/~hj/On%20Euler%20products%20II.pdf#page=27).

Thus \(\tau\) has sign \(+\). The two-dimensional Arthur factor is symplectic, giving total parity \(-\), as required for standard \(U_4\). See [Mok, Remark 2.4.6 and Definition 2.4.7](https://arxiv.org/pdf/1206.0882#page=24).

The actual residual occurrence follows from [Kon-No, §4, equation (4.2), Proposition 4.2 and Theorem 4.4](https://www2.math.kyushu-u.ac.jp/~takuya/papers/resU22.pdf#page=37). For Siegel data \(\tau|\det|_E^s\) the normalizing factor is, up to the invertible epsilon factor,
\[
\frac{L(2s,\tau,\mathrm{As}^+)}
{L(2s+1,\tau,\mathrm{As}^+)}.
\]
The omitted local Asai factors are regular and nonzero at 1 and 2 by temperedness of the inputs, including the level-four principal series at 2. The completed simple pole at $s=1/2$ yields the residual datum by [Kon-No, Proposition 4.2 and Appendix A](https://www2.math.kyushu-u.ac.jp/~takuya/papers/resU22.pdf#page=46). The central character of $\tau|\det|_E^{1/2}$ restricts to $|\cdot|_{\mathbf A_{\mathbf Q}}^2$; the compensating $|\det h|^{-1}$ term makes the required period the ordinary diagonal period of $\tau$. Theorem 4.4 gives the residual global Langlands quotient, multiplicity one in the Siegel contribution.

### Cuspidal occurrence

Apply [Ikeda, *On the lifting of Hermitian modular forms*, Theorems 5.1 and 13.6](https://www.math.kyoto-u.ac.jp/~ikeda/hermitian.pdf#page=14), with \(m=2,n=1,k=3\).

The [nonvanishing criterion, Corollary 15.21](https://www.math.kyoto-u.ac.jp/~ikeda/hermitian.pdf#page=48), applies because \(f\) does not come from a Hecke character of \(E\). Take the adelic lift with the $\det^{-4}$ factor in [Ikeda, Definition 13.4 and Theorem 13.6](https://www.math.kyoto-u.ac.jp/~ikeda/hermitian.pdf#page=37), and a nonzero irreducible cuspidal projection. This produces a nonzero holomorphic cuspidal Hecke eigenform on \(U(2,2)\) of scalar weight eight.

There is one important identification step. [Ikeda’s Theorem 18.1](https://www.math.kyoto-u.ac.jp/~ikeda/hermitian.pdf#page=56) computes the degree-eight standard Euler product over \(\mathbf Q\). After unitary normalization it equals the Euler product of \(\Lambda\) over \(E\).

At split primes the degree-eight identity alone sees the union of a Satake multiset with its dual. To remove that ambiguity, let \(B\) be the weak \(\mathrm{GL}_4/E\) transfer of a cuspidal constituent, supplied by [Mok, Corollary 4.3.8](https://arxiv.org/pdf/1206.0882#page=98). The split Euler identities and the inert restriction identities together give
\[
B\boxplus B^c
\ \sim_{\mathrm{a.e.}}\
\Lambda\boxplus\Lambda^c.
\]
By Jacquet–Shalika uniqueness of cuspidal support, including norm twists, these formal sums agree. Both constituents of \(\Lambda\) are individually fixed by \(c\). Consequently \(B=\Lambda\) at the level of cuspidal support.

[Mok’s discrete classification, Theorem 2.5.2](https://arxiv.org/pdf/1206.0882#page=35) then places the cuspidal and residual occurrences under the same simple label \(\tau[2]\). This argument uses the quasi-split classification. It does not use Ikeda’s subsequent conjectural discussion of a global Langlands group.

The two representations are distinct. The cuspidal lift has holomorphic discrete-series infinity type, whereas the residual representation has a positive-exponent Langlands quotient at infinity.

## 2. What the projection retains

Write \(S_2^A\) for the Arthur factor and \(S_a^D\) for a Deligne factor. The projection of \(\psi\) evaluates the Arthur factor on
\[
\operatorname{diag}(|w|^{1/2},|w|^{-1/2}).
\]
It retains the Deligne factor. Thus at each finite place \(u\) of \(E\),
\[
\boxed{
\operatorname{BC}(\phi_{\psi_v})_u
=
\phi_{\tau_u}\nu_u^{1/2}
\oplus
\phi_{\tau_u}\nu_u^{-1/2},
\qquad
N_{\psi,u}=N_{\tau,u}\oplus N_{\tau,u}.
}
\]
See [Mok, equation (2.2.10)](https://arxiv.org/pdf/1206.0882#page=15).

For the **residual member**, this is also its actual ordinary finite local parameter after stable base change. This follows from the Langlands-quotient construction and [Chen–Zou, Theorem 2.5.1(8)](https://arxiv.org/pdf/2008.01771#page=6) at nonsplit places, with ordinary general-linear classification at split places.

### The actual finite components of the Ikeda pair

**Proposition.** For the weight-seven, level-four example in §1, the residual representation and every nonzero irreducible cuspidal projection of the holomorphic Ikeda lift have isomorphic local representations at every finite prime, including \(2\). Their common ordinary base-change parameter is the displayed sum with \(N=0\). The representations remain distinct at infinity. This is an actual constituent comparison, not a consequence of their common Arthur label.

**The finite Hecke character.** Let \(\alpha_p\) be Ikeda's unitary eigenvalue, let \(\mu_p\) be unramified with \(\mu_p(p)=\alpha_p\), and put \(\xi_p=\mu_p\circ N_{E_p/\mathbf Q_p}\). Write \(P\) for the Siegel parabolic, \(K_p=G(\mathbf Q_p)\cap\mathrm{GL}_4(\mathcal O_{E_p})\) and \(D_p=i_P^G(\xi_p\circ\det)\), with normalized induction. [Ikeda, Proposition 13.5 and Theorem 13.6](https://www.math.kyoto-u.ac.jp/~ikeda/hermitian.pdf#page=37) give the full Hecke character of the lift at this \(K_p\). In his Eisenstein specializations the section on \(m(a)nk\) is \(|N\det a|_p^{k'+1}\). Since \(\delta_P^{1/2}(m(a))=|N\det a|_p\), these sections are exactly the specializations \(\mu_p(p)=p^{-k'}\) of the line in \(D_p^{K_p}\). A finite double coset acts on that line by a Laurent polynomial in \(\mu_p(p)\). Equality at all sufficiently large \(k'\) identifies it with Ikeda's polynomial by [Lemma 7.1](https://www.math.kyoto-u.ac.jp/~ikeda/hermitian.pdf#page=17). This uses the full Hecke interpolation rather than the Euler product with bad factors omitted.

**The actual dyadic stabilizer.** In the standard split skew-Hermitian lattice with Gram matrix \(\left(\begin{smallmatrix}0&I\\-I&0\end{smallmatrix}\right)\), any maximal isotropic plane meets the lattice in a saturated rank-two summand. Complete a basis \(e\) of this summand by vectors \(f\) pairing dually with \(e\); the resulting Gram matrix \(\left(\begin{smallmatrix}0&I\\-I&D\end{smallmatrix}\right)\) is unimodular, so these vectors form an integral basis. Replacing \(f\) by \(f+eA\) removes \(D\) if \(A-A^*=D\). Choose the off-diagonal entries triangularly. Each diagonal entry is of the form \(x-\bar x\) with \(x\) integral, by the original formula for the skew-Hermitian form on the lattice. No division by two occurs. This proves transitivity of \(K_2\) on maximal isotropic planes, giving \(G(\mathbf Q_2)=P(\mathbf Q_2)K_2\) and a one-dimensional \(D_2^{K_2}\). At odd nonsplit primes the same argument applies; split primes use ordinary Iwasawa decomposition.

**The dyadic constituent.** To compute \(\alpha_2\), start with the eta quotient in §1. Its coefficients at \(q,q^2,q^4,q^8\) are \(1,4,-48,-448\). The valence bound at weight seven and level four gives dimension at most two: a cusp form vanishing to order at least three at infinity also vanishes to order at least one at the cusp zero, exceeding the total \(7/2\). The first two coefficients of \(h,U_2h\) have determinant \(-64\). Thus they are a basis, and their coefficients give \(U_2^2h=4U_2h-64h\). Hence \(\alpha_2=(1\pm i\sqrt{15})/4\), so \(\alpha_2^2\ne1\).

The degree-two local parameter of the elliptic seed is the pair \(\mu_2,\chi_{-4,2}\mu_2^{-1}\) by the twist-minimal conductor-two calculation of [Loeffler–Weinstein, Proposition 2.8(1)](https://arxiv.org/pdf/1008.2796#page=5). Twist-minimality holds because every twist of the central character is still nontrivial at \(-1\), hence has conductor at least two. In \(E_w=\mathbf Q_2(i)\) its base change is \(\xi_2,\xi_2^{-1}\), with \(\xi_2(1+i)=\alpha_2\) and \(\xi_2(2)=\alpha_2^2\). The local reducibility criterion [Kon–No, Proposition 3.5](https://www2.math.kyushu-u.ac.jp/~takuya/papers/resU22.pdf#page=22) (see also [Yamana, Proposition 5.4](https://www.i-repository.net/contents/osakacu/kiyo/111F0000020-19-7.pdf#page=21)) implies \(D_2\) is irreducible: for this unitary inducing character the only reducibility condition is trivial restriction to \(\mathbf Q_2^\times\).

The residual member is the Langlands quotient of the normalized Borel induction with parameters \((\xi_2\nu^{1/2},\xi_2^{-1}\nu^{1/2})\), where \(\nu=|\cdot|_{E_w}\). In the last coordinate the rank-one conjugate-inversion intertwiner is invertible: the restriction of \(\xi_2^{-1}\nu^{1/2}\) to \(\mathbf Q_2^\times\) is \(\mu_2^{-2}|\cdot|\), which avoids the rank-one reducibility points. This gives inducing data \((\xi_2\nu^{1/2},\xi_2\nu^{-1/2})\). The \(\mathrm{GL}_2(E_w)\) quotient of that pair is \(\xi_2\circ\det\); normalized induction gives a surjection onto \(D_2\). Its irreducibility identifies it with the residual quotient. Finally, an irreducible smooth representation with nonzero \(K_2\)-fixed space is determined by its simple module for the full \(K_2\)-Hecke algebra. Indeed the induction from this simple module has a unique irreducible quotient, since all proper submodules have zero \(K_2\)-fixed part and fixed vectors are an exact functor. Thus the interpolated Hecke character identifies the actual dyadic cuspidal constituent with the residual one without any hyperspecial assumption.

**Other primes and monodromy.** At an odd inert prime the two inducing Borel characters as above are in the same Weyl orbit, which suffices to identify their unique spherical constituent without asserting that the degenerate induction is irreducible. At a split prime the spherical multiset on \(\mathrm{GL}_4\) is \(\mu_p^{\pm1}|\cdot|_p^{\pm1/2}\), again the same as for the residual quotient. Ordinary local Langlands for the residual standard quotient then gives the stated finite comparison. In this level-four example every \(\tau_u\) has zero monodromy: away from \(2\) it is unramified and at \(2\) its two characters above are unramified over \(E_w\). In geometric Frobenius normalization its four twisted eigenvalues at \(w\mid2\) are \(\alpha_2^{\pm1}2^{\pm1/2}\), with independent signs. This last unramified assertion concerns the restriction over \(E_w\); the full unitary parameter over \(\mathbf Q_2\) still carries the ramified quadratic action.

### A nonzero-monodromy control

For a second residual example retain \(E=\mathbf Q(i)\), and use
\[
h_{20}(z)=
\frac{\eta_{\rm Ded}(2z)^{12}\eta_{\rm Ded}(10z)^2}
{\eta_{\rm Ded}(z)^4\eta_{\rm Ded}(4z)^4}
=q+4q^2+2q^3+\cdots .
\]
This belongs to \(S_3(\Gamma_0(20),\eta)\). The possible old level four has zero cusp space by the valence formula. Choose a normalized eigenform with \(a_3\ne0\).

At 2 the exponent is two and this is twist-minimal: every twist has central character taking value $-1$ on $-1$, of conductor exponent at least two. The local principal-series characters are one unramified character and its inverse times $\eta_2$, both unramified after restriction to $\mathbf Q_2(i)$. The same Asai calculation and Kon-No theorem give a residual \(\tau[2]\). At the split prime \(5\), the conductor exponent is one and the central character is unramified. This is twist-minimal, since a ramified twist of a spherical principal series has even conductor exponent. Thus [Loeffler–Weinstein, Proposition 2.8](https://arxiv.org/pdf/1008.2796#page=5) gives an unramified twist of Steinberg.

At either place above \(5\) the projected Deligne operator has Jordan partition
\[
\boxed{(2,2).}
\]
It vanishes at the other finite places. In particular the Arthur factor has not erased the two Steinberg strings.

For the arithmetic normalization of the existing manuscript, use \(w=1\). The shift \(\nu_E^{-1/2}\) turns the two displayed blocks into \(\tau\) and \(\tau\nu_E^{-1}\), avoiding half-integral arithmetic twists.

## 3. A sharper boundary on pure inner forms

There is an elementary rank-two example where the **actual local monodromy differs from the Arthur projection**.

Take \(E=\mathbf Q(i)\), the quasi-split form \(G^*=U(\operatorname{diag}(1,-1))\) and
\[
G=U(\operatorname{diag}(1,3)).
\]
The latter is definite at infinity and anisotropic at \(3\), since \(-3\) is not a norm from the unramified quadratic extension of \(\mathbf Q_3\). Its associated quaternion algebra is \((-1,-3)\).

The quaternion algebra ramifies precisely at 3 and infinity; at 2, $-3=(\sqrt{-7})^2+2^2$ is a local norm. The trivial representations have the same almost-everywhere stable base-change family
\[
\mathbf1[2]\longmapsto\nu_E^{1/2}\boxplus\nu_E^{-1/2}.
\]

- On \(G^*\), the constant representation is discrete residual, with nonzero proper constant term.
- On \(G\), it is cuspidal because there are no proper rational parabolics.

At the place over \(3\), [Gan–Gross–Prasad, §6, Proposition 6.1 and Remark 6.2](https://www.numdam.org/item/AST_2012__346__111_0.pdf#page=20) identify the stable local parameter through restriction from the quaternionic similitude group. The trivial representation of the quaternion division algebra transfers to Steinberg by [local Jacquet–Langlands](https://math.stanford.edu/~conrad/JLseminar/Notes/L20.pdf#page=2).

Consequently the local comparison is

| Object | Frobenius eigenvalues | Rank of \(N\) |
|---|---|---:|
| Projection of \(\mathbf1[2]\) | \(1/3,3\) | 0 |
| Quasi-split trivial representation | \(1/3,3\) | 0 |
| Anisotropic trivial representation | \(1/3,3\) | 1 |

In the converted Weil–Deligne pairs at the place of $E$ over 3, $R(\Phi)=\operatorname{diag}(1/3,3)$ for geometric Frobenius; the division case takes $N=E_{12}$ and satisfies $R(\Phi) N R(\Phi)^{-1}=9^{-1}N$. The equality of Frobenius eigenvalues survives. The full Weil–Deligne equality fails. A common stable norm twist by $\nu_E^{-1/2}$ makes the support arithmetic and does not alter this discrepancy.

This last example is established at the level of actual automorphic representations, weak base change, and ordinary local parameters. Assigning the inner-form representation to a general nongeneric global Arthur packet by KMSW would require additional justification. [KMSW’s paragraph following Theorem* 1.7.1](https://arxiv.org/pdf/1409.3731#page=89) explicitly limits the established global range of that paper.

These examples are paper arguments, not claims of end-to-end Lean verification.
