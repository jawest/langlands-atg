# Rank-nine review: the range of the extremizer and the global twist

**Review branch.** Two separate arguments, with different inputs. The prime-tail argument does not depend on global descent. Neither argument rules out the common symmetric fourth in general.

## 1. The sharp tail survives the larger moment test

Take the setting and hypotheses of the [prime-tail test](SYMMETRIC-FOURTH-PRIME-TAIL.md). Fix either nonidentity Frobenius class in $U$. Under the hypothetical coincidence, the ordinary prime means satisfy

$$
\liminf E_x[X_i^4\,\mathbf 1_{X_i>b}]\ge\frac{6-b+1/b}{5},\qquad 3\le b<3+\sqrt{10}.
$$

The [prime referee](https://github.com/jawest/langlands-atg/blob/f148ecfe3098f3d3796a100f061aced8706952e5/research/reductive-reciprocity/PRIME-TAIL-REFEREE.md) correctly removes the higher powers: one factor $R_i^4$ is controlled on average by the diagonal rank-five series, all remaining factors geometrically by $R_i^4/q\le q^{-1/8}$. In polarization the signed and complex linear combinations of traces need not be actual isobaric sums: expand their absolute squares as finite linear combinations of Rankin logarithmic derivatives. The resulting coefficients are nonnegative, which suffices. [Natural density with all lifts](ALIGNED-ADJOINT-NATURAL-DENSITY.md) is a separate result.

**Correction to §3 of the referee report.** Put $a=3+\sqrt{10}$ and take **$Y>a$**, not merely $Y>b$. The nodes of the conditional diagonal law are $-1,s,b,Y$ with $s=(6-b-Y)/(bY+1)$. Integrate their cubic Lagrange basis against the moment functional $m=(1,-1/2,1/2,0,3)$. In particular

$$
w_b=\frac{Y^2-6Y-1}{2(Y-b)(b+1)((b^2+1)Y+2b-6)},\quad
w_Y=\frac{1+6b-b^2}{2(Y-b)(Y+1)(bY^2+2Y+b-6)}.
$$

For $b=3,Y=4$ one gets $w_b=-9/320$. For $Y>a$ both weights are positive. To check the rest, $-1<s<0$ and the other two weights are

$$
w_s=\frac{(bY+1)^4}{2(bY-Y-b+7)((b^2+1)Y+2b-6)(bY^2+2Y+b-6)},
$$

$$
w_{-1}=\frac{(b^2-b-1)Y^2+(-b^2+11b+6)Y-b^2+6b+6}
{2(Y+1)(b+1)(bY-Y-b+7)}.
$$

All factors in the denominators and all three numerator coefficients of $w_{-1}$ are positive in the prescribed range. Interpolation gives moments zero through three; the fourth follows by applying $m$ to $(X+1)(X-b)(X-s)(X-Y)$, which gives zero by the formula for $s$. The weight above $b$ tends to zero, while $(2/5)w_Y Y^4$ tends to the claimed bound. There is no need to claim monotonicity.

**Stronger sharpness statement.** This family works for the **entire two-block test** of [the finite-model note](UNBOUNDED-FORMAL-FIBRES.md) at $n=3$, not merely for the five diagonal moments. Indeed the independent two-root model before replacement has diagonal moments $(2,-1,1,0,1)/5$. Replace its diagonal by $2/5$ times the law just constructed, leaving every off-diagonal atom alone. The change through degree four is exactly $(0,0,0,0,1)$. The proof there applies verbatim: both Gram blocks, the triple moment, and all the stated fifth-trace cross-pairings hold. This is **not** a model of the Euler products or an automorphic example. It shows why a strict improvement must use additional input.

At $b=3$ the lower bound is $2/3$ out of a fourth moment of $3$. It is not a density bound. An alternative necessary condition is the [lower bound 4](UNBOUNDED-FORMAL-FIBRES.md) on the ordinary prime mean square of the normalized fifth trace, not the smaller Bessel obstruction on logarithmic averages. For the older discrete law the exact value is **5**, not $33/5$. The 29 supplied checks passed on replay; the four-node identities and tail limit above were also checked symbolically.

## 2. One global Hecke character from a shared cuspidal subspace

The useful part of the [global twist referee](https://github.com/jawest/langlands-atg/blob/caf4def9b8317236bbb822850208e38387348aba/research/reductive-reciprocity/SYM4-GLOBAL-CUBE-TWIST-REFEREE.md) is §3. It separates finding an automorphic generic constituent from proving a global twist. The deduction uses [Gan–Takeda, Theorem 12.1](https://arxiv.org/pdf/0706.0952#page=30) and the classification and packet hypotheses for $\mathrm{Sp}_4$ with their dependencies, as in [Gee–Taïbi, §§2, 5, 8](https://www.numdam.org/item/10.5802/jep.99.pdf). At nonarchimedean places see also [Atobe, Theorem 3.1](https://arxiv.org/pdf/1511.08897#page=7) with its stated assumptions. The bounded-parameter theorem 8.3.2 alone does not cover every place.

Here is a simplification of steps 6–7. It avoids extracting square roots of Hecke characters or counting sectors.

**Lemma.** Let $G=\mathrm{GSp}_4$, $H=\mathrm{Sp}_4$, $\lambda$ the similitude, and $[H]=H(L)\backslash H(\mathbf A_L)$. Suppose smooth vectors $f,f'$ of two unitary cuspidal automorphic representations $\tau,\tau'$ have nonzero restricted pairing over $[H]$. Then $\tau'\simeq\tau\otimes(\chi\circ\lambda)$ for a unitary Hecke character $\chi$.

**Proof.** Write $G^1=\ker|\lambda|$ on adèles. Choose a continuous central section of the positive modulus $|\lambda|$ by positive real scalars at a fixed archimedean place, with the appropriate root of the modulus. Then $G(\mathbf A_L)$ is the direct product of $G^1$ with this central real factor. The restrictions of the two representations to $G^1$ are irreducible since the other factor acts by scalars. On $G(L)\backslash G^1$ they occur in the cuspidal Hilbert space (the remaining centre modulo rational points is compact).

For $g\in G^1$ put
$$
P(g)=\int_{[H]} f(hg)\overline{f'(hg)}\,dh.
$$
This is continuous by boundedness of smooth cusp forms and finite volume. It is invariant on the left by $H(\mathbf A_L)$ and by $G(L)$, the latter by rational conjugation and the product formula. By the split similitude map it descends to the **compact norm-one idèle class group** $C_L^1=L^\times\backslash\mathbf A_L^{\times,1}$. Since $P(1)\ne0$, some character $\xi$ of $C_L^1$ has $\int P\xi\ne0$. Disintegrate Haar measure on $G(L)\backslash G^1$ over this group. The fibres are copies of $[H]$ since $\lambda(G(L))=L^\times$. Thus $f\cdot(\xi\circ\lambda)$ and $f'$ have nonzero Petersson pairing on $G(L)\backslash G^1$. Orthogonal projection intertwines the right translations and gives the required isomorphism on $G^1$.

Extend $\xi$ to $C_L$ by specifying its value on the positive real section of the modulus induced by the chosen central section: use the ratio of the two central characters there, target divided by source. This gives $\chi$ and extends the isomorphism to the full group. No local twist has been declared automorphic. $\square$

In the application the nonzero pairing follows from a common generic automorphic constituent of multiplicity one. Use the closure of the restrictions of smooth cusp vectors, as in the referee proof. The Whittaker coefficient is continuous into local $L^2$ by Cauchy–Schwarz on the compact unipotent quotient and integration over compact sets of translates. This is not continuity of point evaluation on the whole Hilbert space. The common constituent step still uses packet identification, uniqueness for one fixed Whittaker datum, and multiplicity one. The lemma does not prove those inputs.

Finally, comparison of the rank-one exterior-square constituents gives $\chi^2=(\omega'/\omega)^3$, so $\mu=\chi\omega/\omega'$ matches both central characters and symmetric cubes. Any self-twist of the cube is at most quadratic by the same comparison, and the nontrivial quadratic case contradicts cuspidality of the fourth by [Kim–Shahidi, Theorem 3.3.7(3)](https://www.math.purdue.edu/~fshahidi/articles/Kim%20%26%20Shahidi%20%5B2002%2C%2021pp%5D---Cuspidality%20of%20symmetric%20powers%20with%20applications.pdf#page=9).

For the fifth-lift contradiction, a weak isobaric lift of degree six is enough: the two [Ramakrishnan case-(b) poles](https://arxiv.org/abs/1503.08242) each force the presence of a degree-six constituent. Equivalently, if every summand had smaller rank, the completed unequal-rank Rankin products would all be entire, even after exponent shifts. If there is a single rank-six summand its central character agrees almost everywhere with $\omega^{15}$, so it is unitary and the ordinary pole test applies. The two required cusps are distinct by the cross-pairing, a contradiction. For the alternative involving one partner, specify equality of local Euler factors outside a finite set, not merely equality of a scalar Dirichlet series over a number field. No fifth lift is constructed here.
