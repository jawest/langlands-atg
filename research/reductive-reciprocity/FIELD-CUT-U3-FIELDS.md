# The definite U(3) inverse over every finitely unramified CM pair

**Conditional reduction for review.** Here is what survives on removing the field-specific choices from the [five-shape criterion](FIELD-CUT-U3-COMPLETENESS.md). The main distinction is between a field containing a preferred unit of trace zero upstairs and one in which the trace-zero line contributes a sign. Class number one is unnecessary. We keep the same GL and classification hypotheses, not a claim of an unconditional arithmetic theorem.

## 1. Statement

Take any totally real number field $F$ of degree $r$, a quadratic CM extension $E/F$ unramified at every finite place, and the definite Hermitian group $G=U_{E/F}(I_3)$. Write $c$ for conjugation and $\omega$ for the idèle class character of the extension. Let $\delta\in E^\times$ satisfy $\delta^c=-\delta$. In each complex pair choose the embedding taking $\delta$ to the positive imaginary axis. Define a fractional ideal and a bit by
$$
 J_\delta\mathcal O_E=(\delta),\qquad
 (-1)^{\kappa_\delta}=\omega_f(J_\delta).
$$
Here $\omega_f$ is evaluated on finite uniformizers, with trivial infinite part. This is well defined: the ideal upstairs is conjugation invariant and every finite ramification index is one. Equivalently $\kappa_\delta$ is the sum modulo two of the valuations of $\delta$ at inert places. We have $J_\delta^2=(-\delta^2)$ with totally positive generator. Also $r$ is even, by evaluating $\omega$ on $-1$.

Use the conventional GL comparisons of [§2 of the criterion](FIELD-CUT-U3-COMPLETENESS.md#2-the-precise-gl-input-and-the-sign-of-the-weights) in ranks two and three **over this E**, including the labelled infinity comparison, irreducible/cuspidal correspondence and cofinite matching. Retain the packet and exhaustion inputs of that note and [its referee report](FIELD-CUT-U3-REFEREE.md), in particular the number-field compact multiplicity formula for the normalized double string. This is a statement about isomorphism classes, not about dimensions at a given level.

For any continuous semisimple geometric three-dimensional $R$ over $\Gamma_E$ in the conventions of that criterion, its cofinite standard fibre on $G$ is obtained by the following rules. Each allowed tensor occurs once. Conversely the recipe exhausts the spectrum, with unique semisimple $R$ for each tensor. It need not give a unique tensor for $R$.

1. At each of the $r$ chosen embeddings order the three distinct exponents $P_j=-\mathrm{HT}_j$ decreasingly (cyclotomic $e$ has weight $-1$). Subtract $(1,0,-1)$ for the compact highest weight. A repetition rejects the input.
2. For the three generic partitions $3$, $2+1$, $1+1+1$, require individually conjugate-self-dual irreducible constituents. At each inert $v$ form the mod-two matrix $M_v$ of multiplicities of distinct conjugate-orthogonal types in the individual finite WD parameters, including the Deligne factor. Rows are types, columns are global constituents. Choose label bits $u_v$ with
$$
 u_v^t M_v\mathbf 1=0,\qquad
 \sum_{v\ {\rm inert}} M_v^t u_v=\sum_{j=1}^r e_{b_j}.
$$
Here $b_j$ is the index of the summand contributing the **middle** exponent, and $e_i$ is the corresponding basis vector. At good inert places no bit is free. Split places have one member.
3. For $R=x\oplus y\oplus xe^{-1}$ on lines with $xx^c=e,\ yy^c=1$, put $d_j=2P_j(x)-1-2P_j(y)$. Regularity means $|d_j|\ge3$. Write $a_v$ for the conductor exponent over $E_w$ of the WD character of $xy^{-1}$, including when $w\mid\ell$. The allowed finite sets $S$ of inert supercuspidal choices are exactly those satisfying
$$
 \boxed{\quad |S|\equiv r/2+\kappa_\delta+
               \#\{j:d_j>0\}+\sum_{v\ {\rm inert}}a_v \pmod 2.\quad} \tag{1}
$$
Use the distinguished quotient at the other inert places. At each switch the ordinary standard parameter has a Deligne block of size two, not the two separate outside lines of the arithmetic evaluation.
4. For $R=ye\oplus y\oplus ye^{-1}$ with $yy^c=1$ there is just the determinant character. All other inputs have empty fibre.

In particular for $E=F(i)$ take $\delta=i$. The entire field constant in (1) is then $r/2$ modulo two. This includes every totally real extension of $\mathbf Q(\sqrt d)$ for squarefree $d>1$, $d\equiv3\bmod4$: the initial discriminant check is in [the field comparison](FIELD-CUT-UNITARY-REFEREE.md), and finite étale quadratic algebras remain étale under base change. The compositum is still a field since the new base is totally real. We are not asserting that base change supplies the parameters over the larger field.

## 2. What the original field did and did not do

At each inert place $-1$ is a unit norm. Thus $I_3$ and $\mathrm{diag}(1,1,-1)$ are isometric there, also at 2. The real spaces are all positive definite, so there are no proper rational parabolics. The generic theorem of [Chen–Zou, Theorem 2.6](https://ems.press/content/serial-article-files/51452?nt=1#page=12) gives the trivial global character condition. The ordered real signs are $(+,-,+)$ in the [compact normalization](https://arxiv.org/pdf/2002.09148#page=13); multiplying over real places gives precisely the right side above. The scalar condition holds because $r$ is even. The local determinant calculation is unchanged. [Chen–Zou, Theorem 7.7](https://ems.press/content/serial-article-files/51452?nt=1#page=55) applies to the full spectrum at global Witt index zero, but that theorem by itself is **not** the short double-string formula.

For the latter use the compact formula attributed to Rogawski in [Bellaïche–Chenevier, Appendix A.10](https://arxiv.org/pdf/math/0602340#page=229), in the number-field setting and with the local inputs specified in [the string review, §§1–2](FIELD-CUT-U3-STRING-REFEREE.md). Its compact signs multiply to $(-1)^r=1$. Normalize the singleton to one by a determinant twist via Hilbert 90. This uses neither principal ideals nor a cube root. Equivalently the [second argument, §4](FIELD-CUT-U3-REFEREE.md) replaces **all r** real entries: each replacement has the same sign ratio on the two block generators and their product over the real places is trivial. Separation of the old entries from the auxiliary interval is available as below. Arbitrary local changes of pure space used in the exhaustion there need only weak approximation, not generators of individual prime ideals. The triple argument still has a split place for strong approximation. The global strings are distinguished by the three conjugate products as before.

**The auxiliary character need not be finite-unramified.** Denote the norm-one idèle class groups by $C_F^1,C_E^1$ (kernels of the idèlic module, not the relative norm-one torus). In $C_E^1$ the image of $C_F^1$ meets the archimedean circles $(S^1)^r$ exactly in $(\pm1)^r$. Indeed a principal element identifying such representatives must lie in $F^\times$ by inspection of its finite coordinates, and a real point of a circle is a sign. The product of these compact subgroups is closed. Prescribe $\omega$ on the former and any odd angular exponents on the latter. They agree on the intersection. Character extension on compact abelian groups gives a unitary character on $C_E^1$. Extend trivially along the positive radial splitting coming from the base. The resulting $\mu$ restricts to $\omega$ and is conjugate-inverse by the norm identity.

Consequently $\Pi\mu$ for a regular binary block has cohomological parity. The correcting $\mu^{-1}|\cdot|_E^{1/2}$ is algebraic, so any extra finite ramification cancels on undoing the twist. This is the only feature of $(23,5)$ needed for the GL comparison. Apply [Caraiani away from the coefficient prime](https://arxiv.org/pdf/1010.2188) and [at it](https://arxiv.org/pdf/1202.4683) exactly as in the five-shape argument. The cubic cusp needs no correction. The polarization and full section argument is unchanged; in particular the binary block still uses the polarized theorem cited there. High even powers of $\mu$ give separated angular data simultaneously for the upper theta comparison. Nothing here derives the labelled weights from good Frobenius polynomials alone.

## 3. The two pieces of the field sign

Let $\xi=\lambda/\beta$ in the notation of the string calculation. Its base restriction is $\omega$. The half-norm is unramified, so its conductor at inert places is $a_v$. Use the positive exponential and the global additive character scaled by $\delta$. At infinity Tate's factor is $i^{|d_j|+d_j}$; at a split pair the opposite scalings cancel the functional-equation sign. At an inert place write $\delta=\varpi^{t_v}\delta_v^0$ with $\delta_v^0$ a trace-zero unit. The unit computation of [§6 of the inverse audit](FIELD-CUT-U3-REFEREE.md) applies with $\delta_v^0$ in place of $i$: the trace pairing is perfect, and the kernel modulo every positive power is the line of base scalars. Thus the character trivial on the base contributes one. With $D_v$ the absolute different exponent of $F_v$, the remaining unramified quadratic twist gives
$$
                 (-1)^{a_v+D_v+t_v}.
$$
In particular the extra valuation of $\delta$ cannot be dropped merely because the relative different is trivial.

The completed quadratic $L$-function is the ratio of the completed Dedekind zeta functions of $E$ and $F$, hence its root number is $+1$. With the unscaled global trace character of $F$ its finite local constants are $(-1)^{D_v}$ at inert places and one at split places. Its real sign characters give product $i^r=(-1)^{r/2}$. This proves $\sum_{\rm inert}D_v\equiv r/2$ modulo two. Multiplication now gives (1).

Under $\delta\mapsto a\delta$ for $a\in F^\times$ the change of $\kappa$ is the number of negative signs of $a$ modulo two, by global triviality of $\omega$ on $a$. Precisely those orientations reverse. On reversal $P_j(x)$ changes to $1-P_j(x)$ and $P_j(y)$ to $-P_j(y)$, so $d_j$ changes to $-d_j$. Thus (1) is intrinsic. Normalizing a local theta identity with a trace-zero unit remains possible independently at each inert place.

## 4. Arithmetic tests

| $F$ | $E$ | $\delta$ | Sum of inert different exponents | $\kappa_\delta$ | Constant in (1), mod 2 |
|---|---|---|---:|---:|---:|
| $\mathbf Q(\sqrt3)$ | $F(i)$ | $i$ | 3 | 0 | 1 |
| $\mathbf Q(\sqrt7)$ | $F(i)$ | $i$ | 1 | 0 | 1 |
| $\mathbf Q(\sqrt{21})$ | $F(\sqrt{-3})$ | $\sqrt{-3}$ | 1 | 1 | 0 |

In the second row $-7$ is a square over $\mathbf Q_2$ so the dyadic place splits; 7 is inert in the relative extension. In the last row the biquadratic discriminant is $(-3)(-7)(21)=21^2$. The prime over 3 is inert since $-7$ is nonsquare modulo 3; the one over 7 splits since $-3$ is square modulo 7. Only the prime over 3 enters $J_\delta$, with exponent one. This checks the second term in the stated orientation, not a claim that the two fields give opposite answers for arbitrary unrelated parameters.

**Scope.** The conclusion is a conditional arithmetic packet criterion for this definite unitary group. It is neither a proof for every reductive group over the indicated fields nor a demand that an individual member's ordinary local parameter always equal the semisimple arithmetic evaluation.
