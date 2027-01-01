# A unitary double string: the sign and the exact space of Kummer lifts

Take the definite $U(3)$ double string of [the nongeneric calculation](FIELD-CUT-U3-MISSING.md). At the ordinary local level its supercuspidal choice joins two Weil characters by a rank-one nilpotent. Can the join be realized by **one geometric Galois extension with the right unitary sign**? Yes, and within the extension shape below the answer has a precise parameter space.

This is a Galois calculation. For its automorphic interpretation use the local table and global occurrence test of the companion note, with the source qualifications there. In particular constructing a geometric extension is **not** sufficient to pass the global multiplicity test. We do not impose a semisimplicity convention on these lifts. We take representations with a finite field of definition inside the chosen algebraic closure of the coefficient field.

## Statement

Let $F=\mathbf Q(\sqrt3)$ and $E=F(i)$. The argument about extensions works over any CM quadratic extension of a totally real field. Fix $\ell$, work over $\overline{\mathbf Q}_\ell$, and put $e=\epsilon_\ell$ for the cyclotomic character, with value $q^{-1}$ at good geometric Frobenius. Fix a complex conjugation $c\in\Gamma_F$ and use a superscript $c$ for conjugation by it. The two characters on $\Gamma_E$ in the companion note satisfy
$$
                    xx^c=e,\qquad yy^c=1.
$$
They are the geometric avatars of $\lambda|\cdot|_E^{1/2}$ and $\beta$ respectively. The three characters $x,y,xe^{-1}$ are distinct by the three different absolute values on good Frobenius. Consider **only** standard representations on $\Gamma_E$ of the shape
$$
 R=y\oplus M,\qquad
 0\longrightarrow x\longrightarrow M\longrightarrow xe^{-1}\longrightarrow0 .
$$
We count isomorphism classes of $R$, not choices of endpoint identifications, period bases or integral lattices. We require a symmetric conjugate-dual form, equivalently extension to a section of the ordinary $U(3)$ L-group in this convention. The equivalence is checked below.

Let $S$ be any finite set of inert finite places of $F$. Require ordinary monodromy of rank one at the places over $S$ and zero elsewhere, always with the prescribed semisimple Weil characters. Write
$$
 L_S=\mathcal O_{F,S}^{\times}\otimes_{\mathbf Z}\overline{\mathbf Q}_\ell .
$$
The **nonsplit** answers are exactly
$$
 \boxed{\displaystyle
 \mathbf P(L_S)\setminus\bigcup_{v\in S}
            \mathbf P(\ker(\mathrm{ord}_v:L_S\to\overline{\mathbf Q}_\ell)).}
$$
Add the split answer only for $S=\varnothing$. Here projective space parametrizes lines. Over our quadratic field the displayed open has dimension $|S|$. In particular an empty set has two answers, split and nonsplit; one prescribed prime gives an affine line of nonsplit answers. Each point has a representative over some finite coefficient extension.

## 1. An alternating determinant becomes a symmetric unitary sign

After dividing $M$ by $xe^{-1}$ it is an extension $V$ of $1$ by $e$, of determinant $e$. The extension class is $k\in H^1(E,\overline{\mathbf Q}_\ell(1))$. For $k\ne0$ the subline is the unique simple submodule, so unmarked isomorphism is exactly proportionality of classes. The extra line $y$ is intrinsic and cannot pair with $M^c$, by the distinct characters. No nonsplit extension here can be isomorphic to the split object.

On cohomology the involution acts by $(c\cdot k)(g)=-k(cgc^{-1})$ in a cyclotomic basis. A nondegenerate conjugate-dual pairing on $M$ requires $V^c\simeq V^\vee e\simeq V$, so the line of $k$ must be stable. There are two cases. A representative cocycle may be chosen in its eigenspace by averaging, even at $\ell=2$ since we are in characteristic zero. In matrices
$$
 V(g)=\begin{pmatrix}e(g)&k(g)\\0&1\end{pmatrix},
 \qquad J=\begin{pmatrix}0&1\\-1&0\end{pmatrix}.
$$

* If $c\cdot k=k$, then $V(cgc^{-1})=C V(g) C^{-1}$ with $C=\mathrm{diag}(-1,1)$. The matrix $J C^{-1}$ is **symmetric**. Indeed $V(g)^t J V(g)=e(g)J$, and $(xe^{-1})(xe^{-1})^c=e^{-1}$ cancels this determinant. Thus $M(g)^t J C^{-1} M(cgc^{-1})=J C^{-1}$.
* If $c\cdot k=-k$, then $V(cgc^{-1})=V(g)$ and $J$ gives the **alternating** sign. There is no symmetric replacement: the endomorphisms of a nonsplit extension of these distinct characters are scalars, since the scalars on its two ends must agree and there is no homomorphism between the ends. All invariant pairings are therefore proportional.

In the split case the first displayed construction works with $k=0$. On the extra line take the ordinary symmetric form. For the resulting symmetric matrix $A$ the relation is $R(g)^t A R(cgc^{-1})=A$. With pinned action $u\mapsto\Phi u^{-t}\Phi^{-1}$ and $\Phi^t=\Phi$, send $c$ to $(A^{-1}\Phi^{-1},c)$ and $g\in\Gamma_E$ to $(R(g),g)$. Direct multiplication gives the conjugation relation and square one. Conversely the square and conjugation equations recover just such a symmetric form. Compare the parity convention of [Mok, §2.2](https://arxiv.org/pdf/1206.0882#page=12). This calculation uses the split extension $\Gamma_F=\Gamma_E\rtimes\langle c\rangle$, not a square root of the cyclotomic character.

The positive eigenspace is precisely restriction from $H^1(F,\overline{\mathbf Q}_\ell(1))$ by inflation–restriction and averaging over the quadratic quotient. Equivalently take the Kummer extension on $F$ first and restrict. The involution acting on its two-dimensional representation has determinant $-1$. That minus sign is what turns the determinant pairing into the required symmetric form.

## 2. All the local tests are valuations

Away from $\ell$, units give zero rational Kummer class and a uniformizer gives the tame unipotent generator. Above $\ell$ the extension is semistable and is crystalline exactly for a unit class, by [Brinon–Conrad, Lemma 8.3.9](https://math.uchicago.edu/~drinfeld/p-adic_periods/Brinon%2BBrian_Conrad.pdf#page=125) or [Berger, §II.4.4](https://arxiv.org/pdf/math/0210184#page=18). Restriction to $E_w$ multiplies the base valuation by the nonzero ramification index. Thus the nilpotent is nonzero exactly where the base valuation is nonzero. The character twist may introduce finite WD inertia but changes no rank. The two semisimple Weil characters have quotient $|\cdot|$; any two nonzero arrows between them are isomorphic. Consequently a nonzero arrow gives $\lambda_w\boxtimes S_{2,D}$ and a zero arrow gives the two separated shifts, with $\beta_w$ unchanged. These are comparisons over $E_w$, not a claim to distinguish arbitrary enhancements by a standard representation.

Here is the global finiteness detail. Kummer theory identifies classes over $F$ with the rationalized $\ell$-adic completion of $F^\times$, followed by extension of coefficients. The kernel of all valuations outside $S$ is the rationalized completion of the $S$-units. Indeed the quotient of $F^\times$ by those units is the principal divisor lattice away from $S$, a subgroup of a free abelian group and hence free, so this sequence splits as abstract abelian groups. Its inclusion into all divisors away from $S$ has finite cokernel by class group finiteness. Multiplication by the class group exponent gives a reverse map whose composites are multiplication by that exponent. After completion and inverting $\ell$ this inclusion is therefore an isomorphism. The completion of the free divisor group injects into the product of the completed coordinate groups by reduction modulo each $\ell^j$. This proves the kernel assertion without exchanging completion and an infinite direct sum. Continuous cocycles over a finite coefficient extension are covered by scalar extension of the rational calculation; as usual for geometric representations we work with finite fields of definition.

All classes in $L_S$ are geometric by the local argument. Dirichlet's unit theorem gives dimension $[F:\mathbf Q]-1+|S|$ before projectivizing. The valuations onto the $S$ coordinates are jointly surjective after tensoring, since a class group multiple of each prime is principal. This also proves nonemptiness for nonempty $S$.

## 3. A dyadic pair of tests

For the double string $(k_1,k_5)=(23,5)$ and $\beta=1$ of [the companion calculation, §4](FIELD-CUT-U3-MISSING.md), its root-number test requires $|S|$ odd. With $S$ the single dyadic place, the Kummer line may be represented in additive tensor notation by
$$
                  [1+\sqrt3]+z[2+\sqrt3],\qquad
                  z\in\overline{\mathbf Q}_\ell .
$$
The first element has norm $-2$ and valuation one at the chosen prime; the second is a nontorsion unit. This gives the entire affine line, even at coefficient prime two. Integral $z$ in $\mathbf Z$ give simultaneous examples at every coefficient prime using the same algebraic numbers.

Now instead take $S=\varnothing$. Both the split object and a nonsplit object from the global unit have the required local WD data and a symmetric polarization. Yet the corresponding everywhere-quotient tensor fails the global root-number test. Thus the unitary sign, geometricity and individual ordinary local comparisons do not replace the global occurrence condition. Conversely the admitted dyadic tensor does not select a unique extension. The ambiguity asserted here concerns WD and labelled weights, not the full filtered comparison at $\ell$.
