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

The result is generic cuspidal existence with almost-everywhere matching over number fields. It does not give uniqueness, prescribe the archimedean member, or compare full Weil–Deligne parameters at the ramified places. No Lean formalization of exceptional descent is claimed.
