# Projective arithmetic labels for a dihedral Arthur double

## What the arithmetic determines

Consider a rank-two conjugate-orthogonal layer with a single Arthur double on definite $U(I_4)$. There is a short arithmetic test for the **ordinary** monodromies in the two dihedral families below. It uses the decomposition groups of the base, the polarized projective action of the lower layer and the rank of the ordinary arrow. It does not call a packet algorithm.

Let $E/F$ be the CM pair, $\omega=\omega_{E/F}$, $e=\epsilon_\ell$ and $t=e^{-1}$, with geometric Frobenius and $\nu=|\cdot|$ corresponding to $e$. The two arithmetic layers are $A,At$ with $A=tU$, where $U$ has weight zero. Write $\mathfrak g$ for the three-dimensional **differential adjoint** of the polarized projective section of $U$ over $F$. Define
$$
 d_v=\dim\left(\mathrm{WD}_v(\omega\otimes\mathfrak g)^{W_{F_v}}\right),
 \qquad r_v=\mathrm{rank} N_v .
$$
Use one standard component above a split place. The Tate normalizations of $N$ do not affect $r_v$.

**Criterion.** Fix the ordinary Frobenius-semisimple Weil layers of the double and a polarized arrow from $At$ to $A$. Take finite support. At each finite place allow zero. For a nonzero arrow require simultaneously
$$
 \boxed{\quad E_v\text{ is a field},\qquad d_v>0,\qquad r_v+d_v=3.\quad}       \tag{1}
$$
On the spectral inputs in §3 these conditions are necessary and sufficient for the unmarked standard WD classes of an occurring tensor in the specified near-equivalence class. Each admitted system specifies one tensor of multiplicity one. The criterion concerns the full unitary group. No multiplicity under restriction to a derived group is inferred. The word projective refers to the input needed for the decision, with the linear layers fixed for the actual standard parameter.

There are three different assertions here.

* The integer and the predicate are computed arithmetically. The identification with automorphy uses representation theory.
* The entire graded polarized geometric extension category does **not** impose (1). At 37 even a rational projector on a Frobenius eigenline fails it. Conversely all admitted systems have simultaneous Kummer constructions.
* A motivic regulator can already give the forbidden rank at 37. Section 6 separates the two places over 37 using **two** classical CM forms. The result controls all good places for coefficient primes outside a specified finite set. It leaves a precise bad-fibre issue for the exact singleton of the Selmer construction.

The starting points are [Selmer Referee §§2–4](https://github.com/jawest/langlands-atg/blob/a5be2752c19a1573ba50e053df4476059b3c45df/research/reductive-reciprocity/FIELD-CUT-SELMER-REFEREE.md), [Infinite Adjoint](https://github.com/jawest/langlands-atg/blob/a5be2752c19a1573ba50e053df4476059b3c45df/research/reductive-reciprocity/FIELD-CUT-INFINITE-ADJOINT.md) and [Double Endoscopy](https://github.com/jawest/langlands-atg/blob/a5be2752c19a1573ba50e053df4476059b3c45df/research/reductive-reciprocity/FIELD-CUT-DOUBLE-ENDOSCOPY.md), all at revision a5be275. No general arithmetic correspondence is used.

## 1. Data and the sign of the adjoint

Work over sufficiently large characteristic-zero coefficients, allowing algebraic closure for isomorphism classes. The examples have $L/F$ totally real quadratic, $M=EL$, and a character $\theta$ of $M$ trivial on base ideles of $L$. Write $s$ for the involution over $E$ and $c$ for complex conjugation fixing $L$. Use $U=\mathrm{Ind}_{G_M}^{G_E}r_\ell(\theta)$ and the following choices.

| family | $F$ | $E$ | $L$ | imaginary $K$ | $\theta$ |
|---|---|---|---|---|---|
| I | $\mathbf Q$ | $\mathbf Q(i)$ | $\mathbf Q(\sqrt5)$ | $\mathbf Q(\sqrt{-5})$ | $\xi\circ N_{M/K}$ |
| II | $\mathbf Q(\sqrt3)$ | $F(i)$ | $F(\sqrt{17})$ | $\mathbf Q(\sqrt{-17})$ | $(\beta\circ N_{M/K})\eta$ |

The unramified ideal characters have infinity $(z/\bar z)^a$ for positive even $a$ in I and $(z/\bar z)^b$ for $b\ge1$ in II. In I use $\xi(\mathfrak a)=(u/\bar u)^{-a/2}$ for $\mathfrak a^2=(u)$ (class number two). In II extend the inverse infinity rule from principal ideals. The units in either $K$ are $\{\pm1\}$. In II, $\eta$ is any finite-order character trivial on the ideles of $L$. The norm from $M$ to $K$ on $L$ is rational. Thus $\theta^c=\theta^{-1}$, while $\theta/\theta^s$ has nonzero labelled weights and infinite order. In particular the induced layer is absolutely irreducible, with infinite projective image. The local Weil representations are semisimple with zero Deligne operator, by rank-one comparison and induction. At $\ell$ use the smooth character after removing the algebraic factor, then the coset descent on periods, as in [Conrad, Prop. B.4, pp. 35–37](https://math.stanford.edu/~conrad/papers/locchar.pdf#page=35) with reciprocity inverted.

Use the induced symmetric pairing $P$ with $U(g)^tP U(cgc^{-1})=P$. The twist $A$ changes the right side to $t(g)^2P$. The involution on trace-free endomorphisms in $\mathfrak g$ is $X\mapsto-P^{-1}X^tP$, the derivative of inverse transpose. On the **positive** endomorphism module $W$ it is $X\mapsto P^{-1}X^tP$. Both have inner conjugation over $E$. Consequently
$$
          W=\mathbf1\oplus(\omega\otimes\mathfrak g).
$$
This sign matters. For $k\in Z^1(F,W(1))$ take $k(c)=0$ by averaging. On $G_E$ form
$$
 R(g)=\begin{pmatrix}1&k(g)\\0&1\end{pmatrix}
       \mathrm{diag}(A(g),t(g)A(g)),\qquad
 H=\begin{pmatrix}0&P\\P&0\end{pmatrix}.
$$
The formula $k(cgc^{-1})=-P^{-1}k(g)^tP$ follows from $e(c)=-1$, so $R(g)^t H R(cgc^{-1})=t(g)^3 H$. The Tate factor in the arrow cancels that in the tame or semistable monodromy coordinate. The space of marked polarized arrows is $\mathrm{WD}_v(W)^{W_{F_v}}$, of dimension $1+d_v$. At $\ell$ this is computed on crystalline periods with descent, equivalently by $\varphi=1$ on $D_{\rm cris,F_v}(W)$, retaining all embedding factors before projection. It need not be the space of Galois invariants of $W$. The finite Weil layers here are already semisimple, so actual and semisimplified Frobenius give the same calculation on $W$.

The differential action depends only on the polarized projective descent. A scalar twist preserving that descent has no effect. On $G_E$ the projective unipotent logarithm has a unique nilpotent trace-zero representative, so its standard rank is well defined up to conjugacy. Equivalently on $\mathfrak{sl}_4$ the ranks of $\mathrm{ad}N$ for $r=0,1,2$ are $0,6,8$. Indeed the centralizer dimension in $\mathfrak{gl}_4$ for partition $(2^r,1^{4-2r})$ is $(4-r)^2+r^2$ by the dimensions of Hom between Jordan blocks. Passing to trace zero subtracts one from both dimensions. Thus linear scalar coordinates are dispensable for the test. Untwisting the Arthur grading or forgetting the exterior action of $G_F/G_E$ would lose part of the input.

## 2. Why the number three appears

Let $D$ be the weight-zero Weil layer over the quadratic local field at a nonsplit place. In the endomorphism algebra commuting with $D$ the outside operator is the adjoint anti-involution, using an outside lift and the pairing. Its square on this algebra is one because the square of the lift lies in the inner Weil group. It interchanges the idempotents of types paired by conjugate duality. On a self-dual type it is the adjoint on its multiplicity space, symmetric for a conjugate-orthogonal type and alternating for a conjugate-symplectic one. For a line, good means trivial restriction to $F_v^\times$ in local reciprocity. The split calculation omits this involution because the decomposition group acts on one component.

| nonsplit $D$ | positive invariant endomorphisms up to basis | $d_v$ | possible nonzero rank by (1) |
|---|---|---:|---:|
| irreducible | scalars | 0 | none |
| two exchanged lines | equal diagonal entries | 0 | none |
| repeated wrong-sign line | symplectic self-adjoints in dimension two, hence scalars | 0 | none |
| distinct good lines | all diagonal entries | 1 | 2 |
| repeated good line | symmetric matrices | 2 | 1 |

This proves the arithmetic calculation directly. In particular an intrinsic equivalent condition for a join is that the place be nonsplit and the image in the bare layer be a **multiplicity-free copy of the sum of the distinct simple types of $D$**, all individually good lines. In the two-line case this is surjectivity. In the collision case it is rank one. These are statements about the image as a Weil module. There is no idempotence condition on a marked matrix.

A useful explanation in terms of projective symmetries uses the isometries commuting with the **linear** bare Weil action and descent pairing, modulo the common $\{\pm1\}$. At nonsplit places their component group is trivial in the first three rows and of order two in the last two. In the latter rows the groups before reduction are $O_1\times O_1$ and $O_2$. A nontrivial reduced character is respectively the product of the two signs and the determinant. The switch joins one copy for each determinant coordinate on which the character is nontrivial. The central relation in bits is $\sum m_i x_i=0\bmod2$, with $m_i$ the type multiplicities. Thus the nonzero word is forced whenever available. Passing instead to arbitrary projective stabilizers that are allowed to translate the Weil list by a character could add spurious symmetries. Formula (1) avoids that enlargement.

At a split place $d_v$ can also be one, for instance at 37. Dropping the field condition would admit a rank-two arrow there. Using only the dimension of the local arrow space cannot give a correct rule. Using the negative differential adjoint without $\omega$ would interchange the symmetric and skew tests, giving dimension one instead of two on the trace-free repeated-good row.

## 3. The comparison that makes the test exact

The following dependencies specify the strength of the spectral assertion. They are not deductions from Selmer theory.

* Use quadratic automorphic induction of $\theta$ with local Weil induction (including ramified places), as in [Arthur–Clozel, Ch. 3, Thm. 6.2](https://www.claymath.org/library/cw/arthur/pdf/30.pdf#page=231) and the explicit local compatibility hypothesis in [Double Endoscopy §3](https://github.com/jawest/langlands-atg/blob/a5be2752c19a1573ba50e053df4476059b3c45df/research/reductive-reciprocity/FIELD-CUT-DOUBLE-ENDOSCOPY.md#3-dihedral-construction-and-the-exceptional-places). For the unramified-character cases Euler factors and the quadratic induction self-twist suffice, including the ramified quadratic inducing places. The two coset characters over $M$ are different. For the plus Asai tensor the diagonal plane is the permutation representation on the two embeddings of $L$ over $F$ because the flip fixes each diagonal line at real conjugation. The other plane is induced from a character with nontrivial restriction $\theta/\theta^s$ to $M$. Thus there is a simple plus pole, with no minus pole since $E\ne L$. This gives the conjugate-orthogonal cusp $\Pi$. The four archimedean half-exponents are $\pm h\pm1/2$ for $h=a,b$ respectively. They are distinct, with compact highest weight $(h-1,h-1,1-h,1-h)$.
* For finite quasi-split unitary groups use the tempered LLC, Langlands quotients and the tempered endoscopic character relations in [AGIKMS Hyp. 5.1.1 and Thm. 5.4.1](https://arxiv.org/pdf/2410.13504#page=97), with the co-tempered packets identified with the normalized quasi-split packets. Use [Cor. 4.4.5](https://arxiv.org/pdf/2410.13504#page=91) and [Thms. C.4.3–4](https://arxiv.org/pdf/2410.13504#page=174) including the unitary case. These are explicit inputs from that text. For the evaluated member use [Mok Prop. 8.4.1](https://arxiv.org/pdf/1206.0882#page=240) with its character-relation hypothesis. At split places use the singleton general linear Langlands quotient for the Arthur double. Its ordinary parameter has zero $N$.
* For the definite spectrum use [Chen–Zou, Thms. 2.1 and 7.7, Assumption 7.2 and Remark 7.8](https://ems.press/content/serial-article-files/51452?nt=1#page=55), with the foundations discussed on [p. 4771](https://ems.press/content/serial-article-files/51452?nt=1#page=3). Witt index zero gives $2>0$ in Assumption 7.2. The finite nonsplit spaces are hyperbolic by signed determinant. For identifying their theta packets use explicitly the comparison in [Chen–Zou, Thm. 2.8(2) and Cor. 7.4](https://arxiv.org/pdf/2104.12354#page=13), a separate preprint input for bounded parameters. At split places use [Mínguez Thm. 1(2), Cor. 6.3](https://arxiv.org/pdf/0709.4384#page=3) in the stable-range formula. No general equality for nongeneric inner packets is assumed. An alternate dependency route at the level of sets is [Real Sign Referee §§2–6](https://github.com/jawest/langlands-atg/blob/a5be2752c19a1573ba50e053df4476059b3c45df/research/reductive-reciprocity/FIELD-CUT-REAL-SIGN-REFEREE.md). It is unnecessary to assume both routes.

Here is the numerical comparison. Interchange the Arthur and Deligne $SL_2$ factors and apply positive Aubert duality. The correction on a length-two generator is one by Cor. 4.4.5. For a good line of multiplicity $m=1,2$ the order of the positive half-exponent derivative of the tempered member is $m$ for sign plus and $m-1$ for sign minus. The even case $m=2$ uses C.4.4(2), not just vanishing of the second derivative. By [Aubert Thm. 1.7](https://doi.org/10.1090/S0002-9947-1995-1285969-0) this is the opposite derivative order on the dual. Cuspidal support and [Dat–Helm–Kurinczuk–Moss Prop. 7.9](https://webusers.imj-prg.fr/~jean-francois.dat/recherche/publis/conjecture.pdf#page=35) leave only the two half-exponents. Thus each ordinary joined copy uses a full length two. The negative derivative counts exactly the unjoined copies by the negative Langlands embedding and the geometric lemma. Each outer negative factor is extractable, its reflection is positive and the tempered residual contributes no first negative factor. The joined multiplicity therefore equals the bit. For a singleton packet the evaluated inclusion suffices. This proves (1) by §2. The ordinary enhancement on the repeated switch is plus on its sole joined double by the quasi-split central condition. On the distinct switch it is minus on both since the tempered swap with both minimal even signs negative is supercuspidal by Cor. C.4.5 and fixed by positive Aubert duality.

At infinity take the large odd stable lift with the old coordinates displaced to one side by a sufficiently high odd power of the splitting character extending $\omega$. By [Ichino Thm. 4.1(i)](https://arxiv.org/pdf/2008.06174#page=10) the compact lift has all four old entries on one side of the signature. Merge each consecutive pair by compact induction in stages (their inducing entries after subtracting the half-sum agree). The resulting intervals are disjoint in good range. [Mœglin–Renard Thm. 1.1 and (1.3)–(1.4)](https://arxiv.org/pdf/1804.06121#page=4) give one occurrence and sign $-1$ on each merged pair, hence $+1$ on the old global flip. The infinitesimal character after deleting the long interval fixes the compact type. The global single-block epsilon is trivial, and the local scalar condition makes every finite old flip positive. Thus there is no further parity equation. The two graded shifts recover the single global cusp string by uniqueness of isobaric support. This is the spectral reason finite support is the only global condition here.

## 4. Explicit arithmetic in the two families

**I.** The complete finite switch set consists of the following independent choices, almost all zero.

* At $p\equiv11,19\bmod20$, $E$ is inert and $L$ splits. Both local lines are trivial because $K$ is inert and the character kills rational uniformizers. Here $d_p=2$, so one may join one copy.
* At $p\equiv3,7\bmod20$ both $E,L$ are inert and $K$ splits. The two local characters are paired, with nontorsion uniformizer values since a principalizing power at a split prime of $K$ has different valuations at conjugate primes. Hence $d_p=0$.
* At 2, $E$ and $K$ are ramified and $L$ is unramified quadratic. The local extension $M/E$ is unramified quadratic. The character on $M$ is unramified and trivial on its uniformizer because the prime of $K$ over 2 squares to $(2)$ and the residue degree from $K$ to $M$ is two. Induction gives $1\oplus\mathrm{unr}(-1)$ over $E_2$. Both lines restrict trivially on $\mathbf Q_2^\times$ by ramification index two. Thus $d_2=1$ and only rank **two** can be added. The second good line here does not come from a second prime of $L$.
* All remaining primes split in $E$, including 5. At 13 the two bare eigenvalues are $+1,-1$ by the index-two induction and trivial square. The arithmetic invariant space contains the positive eigenprojector. Condition (1) rejects it.

For example $4+\sqrt5$ has norm 11 and marks one prime of $L$. The rational parameter 2 marks the unique prime over 2, producing rank two there. Multiplying these parameters gives both simultaneously. The prime densities here give a positive-density rank-one set and one exceptional rank-two place.

**II.** The extension $E/F$ is unramified at all finite places by the biquadratic discriminant formula. Every nonsplit finite place is unramified in $L$, since those above 17 split in $E$. The set of possible switches is exactly
$$
               \{v:\ E/F\text{ inert at }v,\ L/F\text{ split at }v\}.
$$
It has density $1/4$. On this set the two characters over $E_w$ kill $F_v^\times$ separately. Compare them as smooth characters on the **whole** local group. If equal the added rank is one, otherwise two. With $\eta=1$ both are trivial. In particular the place above 2 allows rank one, unlike family I. If both quadratic extensions are inert, $M/E$ splits locally but conjugate duality exchanges the two characters. Indeed 17 is a square at 2, and at every remaining such place the odd rational prime has residue degree one in $F$ (including ramified 3), with $-1$ and 17 nonsquares. It splits in $K$, forcing nontorsion uniformizer values by the preceding valuation argument even after finite twisting. This leaves $d_v=0$.

At 47 and 59 one can take one $F$-place above each, with $L$ split and $E$ inert. At one of the two $M$-places over the chosen 59-place use an order-five character of $\mathbf F_{59^2}^\times/\mathbf F_{59}^\times$. It kills units of $M$ since $u/\bar u$ is a root of unity of order prime to five in this multiquadratic field and its character value is the square of that on $u$. Extend on the ray class group and divide by its conjugate. The resulting $\eta$ separates the two lines there and leaves the pair at 47 equal. The four independent rank choices are $(0,0),(1,0),(0,2),(1,2)$.

At each $v\mid37$, $3,-1$ are squares and 17 is a nonsquare mod 37. Take $\eta=1$. The bare Frobenius $J$ on one $E$-component interchanges the two inducing lines and satisfies $J^2=1$. The full marked space there is $\langle I,J\rangle$. Thus
$$
              \det(xI+yJ)=x^2-y^2,\qquad X_+=(I+J)/2
$$
gives a rank-one arrow, with the opposite component fixed by descent. Both $X_+$ and $I$ fail (1). Even though the unmarked eigenlines on one component are distinguished by their Weil characters, neither join occurs. The obstruction applies also at $\ell=37$ using WD periods.

## 5. Markings, global symmetries and realizations

With no chosen identifications of the two graded spaces, an ordinary WD isomorphism allows independent basis changes on each type in each grade. Thus ranks by type classify arrows. In the admitted rank-two list their **total** rank already specifies the types joined. With graded identifications one keeps actual matrices, and the isomorphism assertion does not identify those marked extensions. For example a symmetric rank-one matrix on a repeated good line need not be proportional to a projector. Over algebraically closed coefficients $vv^t$ for $v=(1,i)^t$ squares to zero, whereas $\mathrm{diag}(1,0)$ is idempotent. Their arrows between the two grades have identical ordinary WD class. Requiring idempotence after identifying the layers would discard a valid unmarked answer.

All admitted unmarked systems have common algebraic constructions at every coefficient prime. At a repeated switch mark one prime of $L$ over $v$, at a separated switch mark both, and at the exceptional dyadic switch in I mark the unique prime. Principalize a common power of the product to obtain $u$. Restrict the Kummer extension of $t$ by 1 for $u$ from $G_L$ to $G_M$, tensor with $t r_\ell(\theta)$ and induce to $G_E$. This is the diagonal Shapiro summand of the construction in §1. Its arrow reads the valuations on the coset lines. At the dyadic switch in I both cosets receive the same nonzero coefficient, so both eigenlines join. Valuation detects the arrow even at $\ell$ by [Brinon–Conrad Lemma 8.3.9, p. 125](https://math.uchicago.edu/~drinfeld/p-adic_periods/Brinon%2BBrian_Conrad.pdf#page=125). Replacing $u$ by a unit can change the global class while contributing zero WD arrow. This construction by characters and Kummer classes also produces forbidden systems, for instance rank two at 11 by using rational 11, or rank two at a single 37-place by principalizing that $F$-prime. Thus even an algebraic Kummer origin cannot replace (1).

For comparison, the full prime-by-prime result uses the localization argument of [Selmer Referee §1](https://github.com/jawest/langlands-atg/blob/a5be2752c19a1573ba50e053df4476059b3c45df/research/reductive-reciprocity/FIELD-CUT-SELMER-REFEREE.md#1-the-exact-obstruction). In brief, $W=C[G_F/G_L]\oplus W_{\rm off}$ for a coefficient field $C$. The two off-diagonal matrix units are interchanged by $s,c$ and fixed as lines by their product. Hence $W_{\rm off}$ is induced from $FK$ by an anticyclotomic character of weights $\pm2h$ up to finite twist (the trace pairing makes the two stabilizer characters inverse). The dual finite Selmer vanishes by Shapiro, class group finiteness and [Newton–Thorne Thm. 5.7, p. 1964](https://ems.press/content/serial-article-files/32858#page=46). In I, $K$ ramifies at 2 and 5. In II, $FK/F$ ramifies above 17, while the unique quadratic subfield in the relative 17-power cyclotomic tower is the real $L$, since $F$ is disjoint from that rational tower. These verify the field exclusion in every characteristic. The off-diagonal finite kernel vanishes by the finite Selmer dimension formula, with negative Hodge multiplicity and real invariant sum both $[F:\mathbf Q]$. The remaining kernel is $\mathcal O_L^\times\otimes C$ of dimension one or three.

More precisely local $H_g^1/H_f^1$ for $W(1)$ at coefficient places is the WD invariant target. Over a crystalline splitting field one adds the prescribed $\varphi=1$ vector times the Tate basis as monodromy on a lift of 1, with split filtration and Frobenius. Weak admissibility persists since subobjects are a subset of the split tests. Apply [Colmez–Fontaine Thm. A](https://webusers.imj-prg.fr/~pierre.colmez/CF.pdf#page=2) and average descent. Zero monodromy means a potentially crystalline extension and averaging a crystalline period lift gives the finite kernel. Away from $\ell$ use tame inertia. Poitou–Tate with the just verified dual vanishing gives surjectivity onto the direct sum, as in [Bellaïche §§2.2–2.4](https://math.stanford.edu/~conrad/BSDseminar/refs/BKintro.pdf#page=22). Thus the exact singleton $X_+$ at one place above 37 with zero elsewhere exists for every $\ell$. Applying the construction independently with the same WD choices gives compatible unmarked finite WD data, without producing one global motivic extension.

**A stronger failure of a global symmetry test.** Even the connected unipotent kernel over the graded Zariski closure can agree for an admitted and a rejected extension. In II with $\eta=1$ choose respectively the rank-one matrix with all entries $1/2$ at a 47-place (in rescaled coset bases with $P=I$), and $X_+$ at a 37-place. Both have nonzero scalar and off-diagonal parts and zero trace-free diagonal part. Give all other places zero, and take zero global class in the trace-free diagonal summand. This is possible by direct-summand localization. On $G_E$ the scalar Tate line and the irreducible off-diagonal plane twisted by $e$ are inequivalent simple modules. Both projected classes are nonzero since they have nonzero marked arrows. The kernel over the graded algebraic image is a vector subgroup of their sum. If it missed either projection, the corresponding extension would factor through the reductive graded closure and split by complete reducibility in characteristic zero. The graded closure is reductive since the graded representation is semisimple. Therefore the kernel is the entire same three-dimensional module in both cases. Traces, graded weights and this algebraic kernel do not distinguish the answers. Decomposition groups do.

## 6. A regulator construction at 37

Here is a further distinction between the full singleton and the local obstruction. We use “regulator” in the specific sense of projecting the rational étale regulator of a higher Chow class onto a Galois summand, allowing scalar linear combinations. This statement does not require an abelian category of mixed motives, nor does it assert algebraic Chow projectors for every Galois projection used.

**Proposition.** In family II with $\eta=1$ and $\ell\notin\{2,3,17,37\}$, on the Frobenius graph identity and regulator compatibility of Weston specified below, a sum of projected regulators and a Kummer class gives $X_+$ at either chosen place above 37 and zero at the other, with zero arrows away from that place and places above 2 and 17. In particular a requirement of projected regulator origin still allows a forbidden local rank.

### Two rational descents

Put $\rho=r_\ell(\beta)$ on $G_K$ and $\varepsilon=\omega_{F/\mathbf Q}$ for $F=\mathbf Q(\sqrt3)$. For $U_0=\mathrm{Ind}_{K}^{\mathbf Q}\rho$, the off-diagonal plane of $\mathrm{End}U_0$ is $V_0=\mathrm{Ind}_{K}^{\mathbf Q}\rho^2$. Its restriction to $G_F$ is precisely $W_{\rm off}$. Indeed $U_0|_{G_E}=U$ by Mackey, and in the basis with complex conjugation swapping the two lines its conjugation on off-diagonals agrees with positive transpose. Here $c$ has order two and $\rho^c=\rho^{-1}$.

We need a second classical form with off-diagonal plane $V_0\otimes\varepsilon$. Taking a quadratic twist of the **form** would leave the adjoint unchanged. Instead construct a finite Hecke character $\gamma$ of $K$ satisfying
$$
                 \gamma/\gamma^c=\varepsilon\circ N_{K/\mathbf Q}.
$$
For the rational norm-one torus of $K$ prescribe on $q(x)=x/\bar x$ the value $\varepsilon(Nx)$. This is well defined by triviality on squared base ideles, continuous by the local open quotient maps and trivial on rational torus points by Hilbert 90. It kills the infinite circle and outside $S=\{2,3,17\}$ it kills torus units by unramified unit lifting. Extend it to the idele group of $K$ trivially on principal elements, the complex factor and units outside $S$, with identity components at $S$ in this last product. To check compatibility, if $z$ in the torus is $x$ times these extra factors for $x\in K^\times$, $Nx$ has valuation zero everywhere finite and is positive, hence one. Thus $x$ is itself a rational torus point. For continuity first shrink units at $S$ until their intersection with the torus is killed too. The same norm argument works for this larger open product. Extend across its finite ray quotient by adjoining roots. This proves the claim with ramification confined to $S$. It uses no square root of a prescribed anticyclotomic character.

For $\beta_0=\beta,\ \beta_1=\beta\gamma$ the off-diagonal planes of the two induced representations are
$$
     V_i=\mathrm{Ind}_{K}^{\mathbf Q} r_\ell(\beta_i/\beta_i^c)
                    \simeq V_0\otimes\varepsilon^i .
$$
The classical CM forms of weight $2b+1$ are obtained using the ideal coefficients $\beta_i(\mathfrak a)N(\mathfrak a)^b$ (or the conjugate infinity orientation). Their levels divide a product of powers of $2,3,17$ by the Hecke theta-series formula [§3.4, Thm. 5](https://www.math.mcgill.ca/goren/GS/Thetas.pdf#page=11). Use the associated primitive newforms. The induction is cuspidal by the distinct infinity types. Comparing good Euler factors and using Chebotarev identifies the two-dimensional realizations up to the norm shift and dual convention, both harmless on endomorphisms. The off-diagonal identification uses the **ratio** of the two inducing characters even when $\gamma$ is not anticyclotomic.

### The boundary input and its scope

Use [Weston, *Geometric Euler systems for locally isotropic motives*, Prop. 3.1 and Cor. 3.2, pp. 325–326](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/94E3039BFF26C9C4BEF3654366BA15D9/S0010437X03000113a.pdf/div-class-title-geometric-euler-systems-for-locally-isotropic-motives-div.pdf#page=9), [proofs of Props. 5.3–5.4, pp. 328–329](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/94E3039BFF26C9C4BEF3654366BA15D9/S0010437X03000113a.pdf/div-class-title-geometric-euler-systems-for-locally-isotropic-motives-div.pdf#page=12). The precise input is the proof's vertical divisor identity $-12\Gamma_p$ on the integral Kuga–Sato square away from the level, for **each** $p$ prime to the level, together with the graph-to-Frobenius calculation. We use this identity as stated, including its extension to nonsquarefree levels in that proof. A bounded-cokernel result for some auxiliary primes alone would not justify choosing 37. Weston's subsequent Thm. 5.5 excludes CM forms and is not used.

Explicitly for $k=2b-1$ let $Y$ be the Kuga–Sato resolution of dimension $k+1$ and $X=Y\times Y$. Put $j=k+1$. Restricting the rational equivalence to the generic fibre gives a class in $H^{2j+1}_{\mathcal M}(X,\mathbf Q(j+1))$ with boundary a nonzero multiple of the Frobenius graph at 37 and zero at other good primes. After the regulator, Künneth, duality and the newform projection, the singular value is the trace-free part of Frobenius up to a nonzero factor. The trace subtraction does nothing here. Indeed 37 is inert in $K$, so Frobenius is invertible and purely off-diagonal. Its two eigenvalues are opposite. Using inverse Frobenius instead gives the same line. Projecting to $V_i(1)$ therefore gives classes $z_i$ on $G_{\mathbf Q}$ with nonzero singular value there, finite away from $S\cup\{37\}$, including at $\ell$ by good reduction and the vanishing boundary. Denominators are harmless over rational coefficients.

### Separating the two primes

Restrict both classes to $F$ and identify $V_i|_{G_F}=W_{\rm off}$. The two restrictions lie respectively in the plus and minus eigenspaces for $\mathrm{Gal}(F/\mathbf Q)$ acting through the **same** descent $V_0(1)$. This follows by restriction of a global class and the twisting character on the coefficient identification. Since 37 splits in $F$, the local maps are isomorphisms on the chosen decomposition groups and both values remain nonzero. Each off-diagonal invariant space is the line spanned by $J$ on the chosen component. Normalize the two values to $J$ at the first place. At the other they are opposites under transport. Their half-sum has first value $J$ and second value zero. The half-difference reverses the roles. This is a characteristic-zero calculation independent of a sign convention for the graph.

At 3 there is no off-diagonal target since $K$ splits there and the two ratio values are nontorsion. Add the scalar Kummer class of a principal power of the chosen $F$-prime, normalized to $I$ there, and divide by two. This yields the claimed projection and transports to the other $E$-component by polarization. All operations are in the extension group, so their effect on monodromy is linear. At 2 and 17 the integral model argument supplies no zero-boundary conclusion. In particular there is no inference of exact singleton support for these regulators, or of a common marked motivic extension at $\ell=37$.

**Exact remaining test for this approach.** Project the off-diagonal regulator span with good-place support confined to the chosen 37-place to the direct sum of its targets there and above $2,17$. The remaining question is whether the bad coordinates of a lift of $J$ lie in the bad-coordinate image of classes with zero 37-coordinate. This is both necessary and sufficient by subtraction. The Selmer vanishing addresses all geometric classes, and gives no surjectivity for this regulator subspace. A pure semisimple motive with the given semisimplification would have zero arrow everywhere, losing the genuine switches too. Purity of the two separate graded pieces imposes no such vanishing on mixed extensions.

## 7. Reproducible controls

The script checks the field and sign distinctions, projective ranks and the independence of the two descent columns. No numerical check substitutes for a regulator or packet theorem.

~~~python
from fractions import Fraction as Q

def symbol(a,p):
    if a % p == 0:
        return 0
    return 1 if pow(a % p,(p-1)//2,p) == 1 else -1

def allowed(field,d,r):
    return r == 0 or (field and d > 0 and d+r == 3)

for p in [11,19,31,59,71]:
    assert (symbol(-1,p),symbol(5,p)) == (-1,1)
for p in [3,7,23,43]:
    assert (symbol(-1,p),symbol(5,p),symbol(-5,p)) == (-1,-1,1)
assert (symbol(-1,13),symbol(5,13)) == (1,-1)
assert 5 % 8 == 5 and 17 % 8 == 1
for p in (47,59):
    assert [symbol(a,p) for a in (3,-1,17)] == [1,-1,1]
assert [symbol(a,37) for a in (3,-1,17,-17)] == [1,1,-1,-1]
assert symbol(-17,3) == 1
assert (59+1) % 5 == 0
assert [[r for r in range(3) if allowed(True,d,r)]
        for d in range(3)] == [[0],[0,2],[0,1]]
assert not any(allowed(False,d,r) for d in range(4) for r in (1,2))
assert [16-(4-r)**2-r*r for r in range(3)] == [0,6,8]
for sign in (1,-1):
    x,y = Q(1,2),Q(sign,2)
    assert (x+y,x-y) == ((1,0) if sign == 1 else (0,1))
    assert x*x-y*y == 0 and x*x+y*y == x and 2*x*y == y
print("field, rank, projection and descent checks passed")
~~~

The decision rule is local arithmetic evaluated on a global polarized graded system. Its sufficiency uses the single global block and the definite form. Multiple global blocks can impose further product equations, and an ordinary rank need not determine their labels. The off-diagonal regulator calculation supplies a reason to retain the local test even when the classes have geometric provenance beyond de Rhamness.
