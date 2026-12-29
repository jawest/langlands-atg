# Split G₂: conditional generic descent from GL₇

This is an application of existing exceptional descent, conditional on classical GL₇ reciprocity. It does not require automorphy of the exterior cube or an intermediate automorphic Spin₇ lift. The [torus-weight identity is checked in Lean](../../lean/reductive-reciprocity/G2_CHARACTER.md); that check does not formalize the descent.

**Proposition.** Let $F$ be a number field and let $\rho:G_F\to G_2(\overline{\mathbf Q}_\ell)$ be a continuous parameter whose seven-dimensional standard representation $r$ is geometric and absolutely irreducible. Suppose a cuspidal GL₇ representation $\Pi$ matches the semisimple standard image of geometric Frobenius at almost every finite place, with normalized Satake parameters. Then there is a globally generic cuspidal representation of split $G_2(\mathbf A_F)$ whose degree-seven standard transfer matches $\Pi$ almost everywhere.

**Proof.** Orthogonality and determinant one give $\Pi^\vee\simeq\Pi$ and trivial central character by strong multiplicity one and uniqueness of Hecke characters, so $\Pi$ is unitary. For the standard $G_2$ representation $V$, the isomorphism $\wedge^3 V\simeq V\oplus\mathrm{Sym}^2 V$ gives the partial Euler-product identity
$$
L^S(s,\Pi,\wedge^3)=L^S(s,\Pi)L^S(s,\Pi,\mathrm{Sym}^2).
$$
The standard factor does not vanish at $1$ for a unitary cuspidal GL representation. The symmetric-square factor has a pole there: the Rankin–Selberg product has a pole and the odd-degree partial exterior-square factor is holomorphic there. This representation identity and its use for the pole are given by [Harris–Khare–Thorne, Corollary 3.2 and equation (8)](https://arxiv.org/abs/1909.05933); see also [Belt, Theorem 6.2](https://arxiv.org/pdf/1108.2200#page=45) for odd-degree exterior-square holomorphy.

Apply [Hundley–Liu, Theorem 1.0.2](https://ems.press/content/serial-article-files/32966?nt=1#page=5). Its two hypotheses are the partial exterior-cube pole at $1$ and that the unramified Satake class meets the standard $G_2(\mathbf C)$ subgroup almost everywhere. The latter is supplied independently by the original $G_2$-valued input and the normalized GL match; we do not infer it from the pole.

**The matching is genuine G₂-conjugacy at the good places.** [Griess, Theorem 1](https://doi.org/10.1007/BF01884298) shows that the defining embedding of $G_2(\mathbf C)$ into GL₇ controls fusion: conjugacy in GL₇ of two elements already in $G_2$ implies conjugacy inside $G_2$. Thus the weak transfer comparison identifies the unramified $G_2$ classes, not just their eigenvalues in the standard representation. This uses the original $G_2$-valued parameter; it is not an assertion that arbitrary GL₇ classes lie in $G_2$.

This forward argument alone gives existence and almost-everywhere matching. The reverse argument below upgrades it to a two-way statement at precisely that scope.

## Conditional two-way reciprocity up to near-equivalence

Fix a number field $F$, a prime $\ell$, and $\iota:\overline{\mathbf Q}_\ell\simeq\mathbf C$. Assume the classical GL₇ reciprocity statement in both directions, with geometric Frobenius, normalized Satake parameters, and the correspondence between absolutely irreducible geometric representations and $L$-algebraic cuspidal representations. In particular, the reverse arrow uses the irreducibility clause, not just semisimple matching. Compare the [pinned isobaric statement](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L22460-L22476) and the [cuspidality clause](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L23721-L23730).

**Theorem (conditional).** The following sets are in bijection by almost-everywhere Frobenius–Satake matching:

* Continuous $G_2(\overline{\mathbf Q}_\ell)$-valued representations of $G_F$ whose standard representation is geometric and absolutely irreducible, modulo $G_2$-conjugacy.
* Near-equivalence classes of globally generic cuspidal automorphic representations of split $G_2(\mathbf A_F)$ admitting an $L$-algebraic cuspidal weak standard transfer to GL₇. Here near-equivalence means that the local representations agree at almost all places.

The forward construction is the descent above. At almost every place it determines the unramified $G_2$ class, hence the spherical representation, so it determines a near-equivalence class independently of the descent choice.

For the reverse arrow let $\Pi$ be the weak transfer. Strong multiplicity one makes $\Pi$ unique. Let $R$ be its attached seven-dimensional geometric representation, absolutely irreducible by the assumed GL₇ cuspidality clause. At good Frobenius elements $\det R=1$ and $\mathrm{tr}(R)=\mathrm{tr}(R^\vee)$. Chebotarev and continuity extend both identities to $G_F$; Brauer–Nesbitt gives $R\simeq R^\vee$. The nondegenerate invariant form given by this isomorphism is unique up to scalar. Transposition and Schur's lemma make it symmetric or alternating, and odd dimension rules out the latter. Thus the image lies in $\mathrm{SO}(R,B)$ for a nondegenerate symmetric form $B$.

At good Frobenius elements we also have the trace identity
$
\mathrm{tr}(\wedge^3R)=\mathrm{tr}(R)+\mathrm{tr}(\mathrm{Sym}^2R),
$
since the matching Satake classes are of $G_2$ type. Again the identity extends to every element by Chebotarev and continuity. The Zariski closure of the image has reductive identity component: the connected unipotent radical has a nonzero fixed space, which is stable under the full closure by normality. Irreducibility makes this the whole space, so the radical is trivial. In characteristic zero, complete reducibility for the identity component and averaging over the finite component group give complete reducibility for the full closure. Consequently the tensors in the trace identity are semisimple, and Brauer–Nesbitt identifies their classes as required by [Chenevier, Proposition 4.4](https://arxiv.org/pdf/1606.02991#page=27). That proposition gives the $G_2$ characteristic-polynomial condition on the whole image. [Chenevier, Theorem 4.5](https://arxiv.org/pdf/1606.02991#page=28) then places the image in a single standard $G_2$ subgroup, after conjugation over $\overline{\mathbf Q}_\ell$. The resulting $G_2$-valued representation is continuous because the defining representation is a closed immersion. This use of Chenevier's theorem in the irreducible case is anticipated in his Remark 6.6.

The reverse arrow is unique up to $G_2$-conjugacy. Indeed, after a GL₇ identification of two candidate standard representations, their invariant forms are proportional. Rescale the intertwiner to an isometry, then multiply by $-I_7$ if necessary to make its determinant one. The two containing $G_2$ subgroups now agree by Chenevier's uniqueness theorem, and the induced automorphism of split $G_2$ is inner. At good places Griess's fusion result gives equality of the actual unramified $G_2$ classes. These uniqueness statements show that the arrows are inverse on exactly the stated sets.

Absolute irreducibility is a genuine restriction: Chenevier's §4.6 gives reducible subgroups for which each characteristic polynomial is of $G_2$ type but there is no single containing $G_2$ subgroup. The theorem neither identifies individual automorphic representations within a near-equivalence class nor proves ramified or archimedean compatibility. No global part of this theorem is asserted to be Lean-checked.

## Regular totally real case: a unique generic partner and finite-place compatibility

Retain the conditional GL₇ input of the preceding theorem. Suppose $F$ is totally real and the cuspidal GL₇ partner $\Pi$ has, at every real place, regular integral infinitesimal character of $G_2$ type in the normalized convention. Explicitly its ordered weights are
$
(a+2b+3,\ a+b+2,\ b+1,\ 0,\ -b-1,\ -a-b-2,\ -a-2b-3)
$
for integers $a,b\geq0$ allowed to depend on the real place.

**Restricted strengthening.** The near-equivalence class has exactly one globally generic cuspidal representative $\sigma$ up to isomorphism. Its real components are the generic discrete series of weights $(a,b)$. At every finite place $v$, the standard image of the Gan–Savin local parameter of $\sigma_v$ equals the GL₇ local parameter of $\Pi_v$, including the Deligne $\mathrm{SL}_2$. In particular, with the corresponding classical GL₇ local–global comparison in the same normalization, it matches the Frobenius-semisimplified Weil–Deligne representation of the standard Galois representation. Whenever the Galois-side comparison is made intrinsically with $G_2$-valued Weil–Deligne parameters, it is an equality up to $G_2$-conjugacy, not just GL₇ conjugacy.

**Proof.** The remark after [Harris–Khare–Thorne, Theorem 3.1](https://arxiv.org/pdf/1909.05933#page=16) applies to the weak descent: the infinitesimal character of the GL₇ transfer determines the regular integral infinitesimal character of the original $G_2$ form via the $E_7$ theta lift. Their Fact 1.4 then identifies the unique generic real discrete series. This order matters: the discrete-series hypothesis is proved before invoking the cuspidality assertion of their Theorem 1.7.

By [Harris–Khare–Thorne, Theorem 1.7 and the following discussion](https://arxiv.org/pdf/1909.05933#page=8), the global $E_7$ theta lift to $\mathrm{PGSp}_6$ is cuspidal and globally generic, and a generic constituent on restriction to $\mathrm{Sp}_6$ is cuspidal. Its almost-everywhere standard GL₇ classes are those of $\Pi$. Arthur's standard transfer identifies its global parameter as the simple generic parameter $\Pi[1]$: any other global parameter would give different isobaric cuspidal support, whereas the standard weak transfer here is cuspidal. In the localization of $\Pi[1]$, there is no nontrivial auxiliary Arthur $\mathrm{SL}_2$, so the standard image is $\operatorname{rec}_v(\Pi_v)$ with its original monodromy.

To pass from a global theta summand to the local small lift, pair the global theta kernel against the chosen cuspidal summand and the $G_2$ representation, and fix data away from $v$ so the pairing stays nonzero. This gives a local quotient of the minimal representation on the product. Irreducibility and [Gan–Savin, Theorem 1.1](https://arxiv.org/pdf/2209.07346#page=4) identify the local summand with the small theta lift. Their [Main Theorem (iv)(b)](https://arxiv.org/pdf/2209.07346#page=2) then identifies the parameter of the restricted symplectic constituent by the dual-group composite $G_2\to\mathrm{Spin}_7\to\mathrm{SO}_7$. This also explains why choosing a constituent of the restriction does not change its standard parameter.

Griess's strong control of fusion applies to the whole image of a parameter homomorphism: a linear conjugator is, on that image, a $G_2$ conjugator times a centralizer element. It therefore applies simultaneously to the Weil and Deligne factors. All candidates with this global transfer have the same finite local parameters, and the generic member of each such packet is unique by Gan–Savin (including the residue-characteristic-three cases; see their §3.4, Proposition 3.2 and Proposition 8.1, together with the standard-module description for nontempered parameters). At real places uniqueness follows from the regular generic discrete-series identification. Agreement of all local components gives isomorphism of the global representations.

This uses existing local and global transfer results and the conditional arithmetic GL₇ input, not a new proof of those inputs. It makes no claim about multiplicities, nongeneric packets, singular weights, or general totally imaginary fields. The local comparison uses Frobenius semisimplification, not semisimplification discarding monodromy.
