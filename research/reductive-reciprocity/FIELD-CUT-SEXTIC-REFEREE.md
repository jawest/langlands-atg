# A referee report on native elliptic planes in split $E_8$

## Verdict and smaller examples

The [sixth-degree construction](https://github.com/jawest/langlands-atg/blob/01c6752ea4d056de9ee04e5b4521caea7d6855da/research/reductive-reciprocity/FIELD-CUT-E8-NATIVE-SIGNATURE.md) passes the arithmetic checks. Potential descent really is excluded even from a field incomparable with the base. The precise obstruction is an orbit of places in the algebraic closure, not an automorphism of the base. The auxiliary circle criterion is correct up to scaling of its infinity type. The spectral conclusion remains conditional on the marked and packet inputs in §5 below.

The following improvements all have **one finite bad place**, of absolute residue degree one and ramification index one. There the curve is split multiplicative and the adjoint conductor is $\mathfrak p^{168}$. At every finite place the auxiliary normalizer has trivial Weil inertia.

| Base | Rational prime | Additional properties |
|---|---:|---|
| $\mathbf Q(\sqrt{129})$ | 2 | Both dyadic places have completion $\mathbf Q_2$. This reaches both absolute minima among bases of degree greater than one. |
| Primitive $S_4$ quartics | 2 | Infinitely many totally imaginary fields, and separately infinitely many mixed fields |
| A primitive mixed $S_4$ quartic | 11 | Complete splitting in the base and in the auxiliary imaginary quadratic field |
| Primitive $S_6$ sextics | 2 | All four signatures, infinitely many totally imaginary fields |
| Primitive $S_6$ sextics | 11 and 19 | Infinitely many totally imaginary fields with complete splitting in both fields |

The first curve has minimal discriminant valuation five at the marker. The totally imaginary quartic construction has valuation $m\ge28$. The other rows have valuation one. This distinction does not change the conductor. In the sextic template with constant term $p$, the minimum for complete field splitting is 11 and the minimum for six distinct residue roots is 19. An absolute minimum for every possible template is not asserted.

## 1. Descent and the coefficient place

Fix the field embeddings, a place $w$ of $\overline{\mathbf Q}$ over the distinguished $\mathfrak p$ of $F$, and a candidate field $K$ with $F\not\subset K$. The decomposition subgroup $D_w$ lies in $\Gamma_F$ because $F_{\mathfrak p}=\mathbf Q_p$. Choose $g\in\Gamma_K\setminus\Gamma_F$. If $gw$ restricted to $\mathfrak p$, transitivity on prolongations would put $g$ in $\Gamma_F D_w=\Gamma_F$. Consequently $gw$ is good. This argument depends on the **whole local degree** being one. Residue degree one at a ramified prime would not imply the subgroup inclusion.

Suppose cofinite traces on an extension of $KF$ were those of a continuous representation over $K$. They agree as functions by Chebotarev. Pass to a finite Galois extension of $K$ containing the comparison field. On this normal subgroup the descending trace is invariant under $g$, hence the given representation and its $g$-conjugate have the same character. They are semisimple even there since their algebraic closures have reductive identity component in characteristic zero. Brauer–Nesbitt identifies them. No semisimplicity or geometric assumption on the proposed descending representation was used.

At a split multiplicative place the Tate parameter has strictly positive valuation. Its extension gives nonzero monodromy, of rank two on the projective adjoint. At the coefficient prime this follows from semistable comparison for the Tate curve, equivalently the Kummer class is outside the crystalline unit line by the valuation map [Brinon–Conrad, §8.3, Lemma 8.3.9](https://math.uchicago.edu/~drinfeld/p-adic_periods/Brinon%2BBrian_Conrad.pdf#page=125). At a good coefficient place crystalline comparison gives zero. For other coefficients one uses the tame logarithm and good reduction criterion. These distinctions survive all finite extensions, since valuation stays positive and good reduction persists. Transporting completions by $g$ preserves these ranks. This contradicts the isomorphism both for the rank-three representation and, by §4, for the 248-dimensional adjoint. In particular the argument at $\ell=p$ does not require recovering an integral filtration from Frobenius eigenvalues.

One can sharpen the stabilizer statement in the draft. For **any** distinguished prime the stabilizer of $\Gamma_F w$ is a subgroup containing $\Gamma_F$ and contained in $\Gamma_F D_w$ as a set. If $F$ is primitive and there is at least one other prime over $p$, maximality of $\Gamma_F$ already forces the stabilizer to equal $\Gamma_F$. Thus for primitive fields a unique positive-rank prime and any other branch suffice, even without local degree one. Indeed trace invariance under the entire $\Gamma_K$ would preserve the whole distinguished set by the preceding argument applied at every prolongation. This extension concerns descent, not the absolute conductor norm.

## 2. The circle and the ramification criterion

Let $L/F$ be quadratic with involution $\sigma$ and let $H$ be its intersection with the compositum of CM fields. For the faithful split inversion normalizer used here, a unitary algebraic character nonzero at every infinity label, trivial on base idèles and inverted by $\sigma$, with the resulting normalizer unramified at all finite places, exists after common scaling exactly when
$$
 L/F\text{ is finite-unramified},\qquad H\text{ is CM},\qquad
 \sigma|_H\ne1 .
$$
The projection detects ramification of the quotient. On a normal closure, the exponent monomial kills finite-index units after pullback by norm. Conjugating the monomial and applying Dirichlet's unit theorem makes the sums of exponents over conjugate pairs constant, hence zero by weight zero. Products of conjugations fix the exponent function. Their subgroup is normal, so combining with invariance under the subgroup fixing $L$ gives descent of exponents to $H$. The fixed field of these products is totally real or CM because conjugation there is central, and every CM field is fixed by the products. Thus totally real $H$ forces vanishing and so does trivial $\sigma|_H$. Compare [Patrikis, Lemma 2.3.4](https://arxiv.org/pdf/1207.6724).

Conversely, the two involutions on $H$ commute and act freely on embeddings in the sense that no nonidentity automorphism fixes an embedding. Choose signs reversed by both, also possible if they coincide. The corresponding angular monomial has finite image on units by norm and Kronecker. Kill it by scaling and extend the inverse monomial on principal ideals by divisibility of the circle, choosing algebraic roots for class representatives. For the resulting unramified character $\eta$, use $\eta/\eta^\sigma$. This doubles the labels and kills the base idèles. The square of an outside Weil element represents transfer to the index-two subgroup, so the character kills that square. Thus an order-two switch works, including at real places. No assumption of global principal ideals is needed.

For a primitive, non-totally-real field of degree greater than two, $F\cap\mathbf Q^{\rm CM}=\mathbf Q$, so $H^\sigma=\mathbf Q$ and $H$ is imaginary quadratic. For totally real $F$ the criterion instead asks for a finite-unramified CM quadratic extension of $F$. At odd ramified primes of an imaginary quadratic $J$, the necessary and sufficient condition for $FJ/F$ is even ramification index at **every** branch, by the residue norm on units raised to the ramification index. At two use the actual quadratic character on norms of units modulo its conductor, not just even degree. For instance the ramified quadratic fields $\mathbf Q_2(\sqrt2)$ and $\mathbf Q_2(i)$ compose to a totally ramified quartic, so even index alone fails. At all unramified primes of $J$ base change preserves unramifiedness. The stated negative control at discriminant 229 follows since there is no negative fundamental discriminant supported there alone.

## 3. The field and curve calculations

### 3.1. The original sextics

Write
$$
 f_{A,B,p}=X^6+(1+432X)^2(AX^2+BX+p).
$$
The four rows at 37 in [the draft, lines 57–90](https://github.com/jawest/langlands-atg/blob/01c6752ea4d056de9ee04e5b4521caea7d6855da/research/reductive-reciprocity/FIELD-CUT-E8-NATIVE-SIGNATURE.md#L57-L90) give the stated signatures and squarefree cycle witnesses. In particular the last cycle type $(1,2,3)$ gives a transposition on cubing. Transitivity and a 5-cycle imply double transitivity in degree six, so the conjugate transpositions generate $S_6$. This avoids relying on a group name inferred from irreducibility alone. The point stabilizer is maximal and self-normalizing.

All six roots modulo 37 are simple, and $(37,t)$ is the distinguished one. At 7 the common cubic $g=X^3+2X+4$ has factor degrees 1 and 2. The remainder of $(f-g^2)/7$ modulo $(7,g)$ is $-3X^2-2X+1$, coprime to $g$. Hence the order index is prime to 7 by Dedekind's criterion and both indices are two. This index check is essential. A square reduction alone would not certify the field ramification. The progression step is $2\cdot49\cdot13\cdot37\cdot103$. Positivity of the quadratic for $A\ge260,B=129$ gives no real roots.

For the original curve $B_t:y^2+xy=x^3+t$, $c_4=1$ and $\Delta=-t(1+432t)$. The two norms are $p$ and 1, the latter by substitution at $-1/432$. At the marked place the reduction has node with tangent cone $y(y+x)$, split even in characteristic two. The unit $c_4$ forces minimality there. Unit discriminant gives good reduction elsewhere, including the ramified auxiliary branches.

The discriminant as a polynomial in $A$ has degree seven and is squarefree for the progression. This proves infinitely many **distinct fields after selection**, without proving injectivity in $n$. For any nonconstant integral polynomial Schur's argument gives infinitely many prime divisors of its values. After translating to a nonzero constant $c$, evaluate at $cPu$ and divide by $c$, where $P$ contains a proposed finite set of prime divisors. The quotient is one modulo $P$ and unbounded. For a squarefree polynomial exclude the resultant with its derivative and all previous field discriminants. At a remaining prime lift a root to valuation exactly one modulo the prime square. A squared index cannot remove that ramification. This proof applies to each squarefree discriminant progression below.

### 3.2. The absolute minimum with a nontrivial base

Let $b^2-11b-2=0$ and $F=\mathbf Q(\sqrt{129})$. Use the Tate normal form
$$
          y^2+(1-b)xy-by=x^3-bx^2.
$$
The invariants are $b_2=b^2-6b+1$, $b_4=b^2-b$, $b_6=b^2$, $b_8=-b^3$, giving
$$
           \Delta=b^5(b^2-11b-1)=b^5,\qquad
           c_4=(b^2-6b+1)^2-24(b^2-b).
$$
The discriminant 129 is squarefree. Modulo two the minimal polynomial is $X(X+1)$ and $|N b|=2$. Thus exactly one prime divides $b$, to valuation one. There $c_4$ is a unit and the reduced equation again has tangent cone $y(y+x)$. The conjugate prime is good. The conductor of the curve is the marked prime, despite $v(\Delta)=5$.

Use $J=\mathbf Q(\sqrt{-3})$. At 3 the base has index two since $129=3\cdot43$. This kills the only ramified quadratic inertia. The resulting $FJ/F$ is CM and unramified at every finite place. The dyadic quotient may be nonsplit, which is allowed. The class number of $J$ is one, and for $(z/\bar z)^k$ take $k$ divisible by three and at least six to kill the six units and meet regularity. The inverse monomial on principal ideals is trivial on rational ideals. This proves the claim with the smallest prime and smallest degree $>1$. Complete splitting in $J$ is not a hypothesis for the conductor or descent.

### 3.3. Primitive quartics

For mixed signature take
$$
 X^4+(1+432X)(A X^2+3X+2),\qquad A=1+294n.
$$
There is a simple linear and an irreducible cubic factor modulo two, and the quartic is irreducible modulo three. At 7 it is the square of $X^2-X+4$, irreducible there, with index remainder $-3X+1$. The field is $S_4$ by the 4-cycle and 3-cycle. The discriminant in $A$ has degree five, is squarefree, and has negative leading coefficient. For all sufficiently large $n$ the signature is $(2,1)$, also directly checked at $n=1$. At $n=0$ it is totally real. Use $J=\mathbf Q(\sqrt{-7})$. The norm identities give valuation one at the dyadic marker and no other bad place.

For **totally imaginary** quartics put
$$
 Q_{r,m}=X^4+(1+432X)^2(rX+2^m).
$$
Start at $(r,m)=(1,28)$ and keep $r$ positive odd, $r\equiv1\bmod 3\cdot5\cdot19^2$, $2^m\equiv2^{28}$ modulo that odd modulus. Require $m\ge28$ and $2^m>432^2r^2/4$. When $x=-u$ and $ru>2^m$, we have $(1-432u)^2<432^2u^2$ and $u^2-432^2ru+432^2 2^m>0$. All other real values are plainly positive. The factors modulo 2 have degrees $1,1,2$, with 0 a simple root. There is a 3-cycle modulo 3 and a 4-cycle modulo 5. At 19 the square root of the reduction is $X^2+3X-6$, irreducible, and the index remainder is $7X+3$. Use $J=\mathbf Q(\sqrt{-19})$. Even index at 19 suffices. This $J$ also has class number one by Minkowski since 2 is inert and $2\sqrt{19}/\pi<3$.

Here $N t=2^m$ and $N(1+432t)=1$. Only the branch reducing to 0 can divide $t$, so the discriminant valuation is exactly $m$ there. For infinitude first fix $m=28$ **only for finding congruences**. The discriminant polynomial in $r$ is squarefree of degree five. On the prescribed progression for $r$, choose a new odd prime $s$ and a positive $r$ giving valuation one as above. Next increase $m$ in the residue class of 28 modulo the order of two modulo $3\cdot5\cdot19^2s^2$. This preserves the new ramification and enforces positivity. Iteration produces infinitely many fields. Degree four is minimal among primitive totally imaginary fields of degree greater than two.

For a small completely split alternative take $X^4+(1+432X)(66X^2+27X+11)$. It has signature $(2,1)$, a 4-cycle at 2 and a 3-cycle at 17. At 7 the square root is $X^2-3X-2$ with remainder $X-2$. At 11 the roots are $0,3,9,10$, and 11 splits in $\mathbf Q(\sqrt{-7})$. This time the degree-one marker is accompanied by complete splitting in both fields.

### 3.4. Sextics at 2 and a fully split minimum in the template

In $f_{A,B,2}$ take the following rows, with $J=\mathbf Q(\sqrt{-7})$.

| $A$ | $B$ | Real roots | Witnesses for $(6),(1,5),(1,2,3)$ |
|---:|---:|---:|---|
| $2171+2\cdot49\cdot29\cdot53n$ | 129 | 0 | 29, 53, 2 |
| 15 | 129 | 2 | 67, 17, 2 |
| 2171 | 1991 | 4 | 23, 5, 2 |
| $-83$ | 1991 | 6 | 5, 3, 2 |

Use $n\ge0$. Modulo two the polynomial is $X(X^2+X+1)(X^3+X^2+1)$. The cubic $g$ at 7 is unchanged from §3.1 but the remainder is now $-2X^2-3X+3$, still coprime. For the first row $129^2<8\cdot2171$ and the squarefree discriminant argument applies. The local model needs no division by two.

For six distinct residue roots keep the original sextic template and take
$$
 \begin{aligned}
 p&=19,\quad q=1009507,\quad J=\mathbf Q(\sqrt{-q}),\\
 A&=3436283455583+q^2\cdot19\cdot5\cdot83\cdot31n,\quad
 B=16160320,\quad n\ge0.
 \end{aligned}
$$
Here $q$ is prime, $q\equiv3\bmod4$, and $B^2<76A$. The witnesses are 5, 83 and 31. The six roots at 19 are $0,2,5,7,11,13$. The auxiliary field splits there by quadratic reciprocity. At $q$ take $g=X^3-213592X-349295$. The reduction is $g^2$, $g$ is squarefree, and the index remainder is coprime to $g$. Thus every index over $q$ is two. No class-number assumption about $J$ enters, by §2. The discriminant polynomial is again squarefree of degree seven.

Here is a way to find this less obvious auxiliary prime. Seek $g=(1+432X)^2(aX+b)-X^3$ modulo $q$. Monicity and cancellation of the cubic term in $(g^2-X^6)/(1+432X)^2$ give $a=2/432^2$ and $b=-4/432^3$. Then $p=b^2$ requires $q\mid p432^6-16$. The displayed prime divides that number. Choose $A,B$ by simultaneous congruences and check the index modulo $q^2$.

For $p<7$ six distinct roots modulo $p$ are impossible. For $p=7,11,13,17$ the code exhausts every pair $(A,B)\bmod p$ and finds none giving six distinct roots. To infer a minimum for **field splitting** one must also exclude index-divisible presentations with repeated roots. In this template a repeated root modulo $p$ need not in general prevent field splitting. Accordingly the certified minimum here is for the draft's **six distinct residue roots** prescription, which implies complete splitting. In fact this distinction changes the optimum.


**The index countertest at 11.** Take $p=11$, $J=\mathbf Q(\sqrt{-43})$ and
$$
 A=4577059+43^2\cdot11^3\cdot2\cdot5\cdot71 n,\qquad B=14083,\quad n\ge0 .
$$
Then $44A>B^2$, and the three witnesses are 5, 2 and 71. At 43 the square root is $X^3+20X+21$ and the index criterion again holds. The prime 11 splits in $J$. At 11 the factorization is
$$
                      X(X+3)(X-2)^2(X-5)^2.
$$
For $a=2,5$ one has $f(a)=0\bmod 11^3$ and the derivative residues modulo $11^2$ are respectively 44 and 33. Thus $f(a+11Y)/11^2$ is integral, reducing to a quadratic with zero constant, nonzero linear term and nonzero leading term. Both roots are simple, so each cluster supplies two distinct roots in $\mathbf Q_{11}$. Together with the two simple branches these give complete splitting. The zero branch is the only one dividing $t$. The discriminant polynomial in $A$ is again squarefree of degree seven.

To see the lower bound, complete splitting forces $f$ to be a product of linear factors over $\mathbf Z_p$ since its roots are integral. As the product has valuation one, exactly one root reduces to zero. Thus $B\ne0\bmod p$. At $p=2,3,5,7$ the finite check below finds no such completely linear factorization even with repetitions. This proves the field-splitting minimum under the fixed template, with no monogenicity assumption.

## 4. The group map, real labels and conductor

For $J=\mathbf Q(\sqrt{-7})$, the Minkowski bound is below two and the units are $\pm1$, so all $k\ge4$ in $(z/\bar z)^k$ work. In other rows take sufficiently large multiples as in §2. At the coefficient place it is the Weil–Deligne inertia which is trivial. A literal claim of trivial Galois inertia at *every* coefficient place would be false for a circle with nonzero Hodge–Tate weights.

The projectivized Tate module uses a rank-one principal map in the first $D_4$. In the even-sum integer lattice enlarged by its all-half translate, $h=(3,2,1,0)$ in that block is integral. The simply connected principal diagonal $2h$ kills the central minus sign at $-1$. Thus the projective cocharacter of ratio $z/\bar z$ goes to $h$, not $2h$. In the last block $v=(2,4,8,16)$ is primitive in the cocharacter lattice, since its half has odd sum and a half-integral vector with the first block zero cannot lie in the half-translate. Four mutually orthogonal Clifford axes give inversion with square $+1$. These two blocks commute.

At a real place the centered two-dimensional elliptic parameter has diagonal characters $z/|z|$ and $\bar z/|z|$ up to reversing order. Their ratio is $z/\bar z$. The real switch squares to a scalar before projectivizing, and becomes an involution after it. Its action sends the regular $h$ to $-h$, forcing the first-block Weyl action $-1$. The second switch acts by $-1$ in the other block. Thus the combined compact switch is compatible with $j^2=-1$ of the real Weil group, since the angular image at $-1$ is trivial. This computes the expected normalization independently of the marked comparison. The first exponents are $(h,\pm kv)$. The first-block absolute signed sum is at most 6, while the second has minimum $2k$. All absolute coordinates are distinct for $k\ge4$, and integral and half-root pairings are nonzero integers. The three smaller positive integral choices fail as claimed.

The marker forces negative $j$-valuation, excluding CM by integrality of CM $j$. [Serre's open image theorem](https://doi.org/10.1007/BF01405044) gives full projective algebraic closure. The circle is infinite by its labels. On the connected closure the derived group projects onto the projective factor and trivially to the circle, hence the closure is their product. The inversion quotient adds one component. For the centralizer choose a regular element in the joint torus. The principal simple root equations cut out the last torus $T_2$, since the first root lattice is the entire intersection of the ambient lattice with the first coordinate subspace and therefore primitive. The full centralizer is $T_2[2]$ of order 16.

Direct counting of the 240 roots on $2h$, including eight Cartan zeros, gives
$$
              52[1]+[3]+26[7]+[11]
$$
with brackets denoting dimensions. Hence the nilpotent rank is $248-(52+1+26+1)=168$. At a split multiplicative place the differential is nonzero for every coefficient prime and the fixed Weil inertia is trivial. At the other finite places both inertia and the differential vanish in the Weil–Deligne sense. This includes the auxiliary ramification primes of the rational fields after restriction. The formula $\dim V-\dim(\ker N)^I+\mathrm{Swan}(V)$ proves minimality **for the specified differential**. There is no comparison here of automorphic levels.

## 5. Exactly what the manuscripts would give

The following references use [XXII](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex) and [XXVI.A](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex) as hypotheses, without independently establishing geometric reciprocity or the spectrum.

1. **Marked map.** [A 11831–11928](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L11831-L11928) explicitly allows arbitrary number fields and disconnected reductive targets. The character group of this image closure is torsion by semisimplicity and inversion, so its weight-zero clause applies. Take the target to be the closure and then compose into split $E_8$. The integral opposite root exponents supply algebraicity and the regular real clause applies after composition. This is a single-frame assertion for all finite local operators, including the coefficient place. At the marker the compact Deligne image projects onto the rank-one group by its nonzero differential. Its Weil projection is trivial, so this is genuinely non-Weil. For the descent test on bounded marked rivals explicitly retain the common-tower hypothesis and field restriction in [X 518–565](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L518-L565), with linear recovery [619–661](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L619-L661). Recover over the common field, then restrict and transport the local Deligne groups. Comparing traces on unrelated marked towers would not suffice.
2. **Positivity.** Use the ordinary pinned formula [X 121750–121810](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L121750-L121810), the symmetry product [120573–120604](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L120573-L120604) and classical units [122603–122656](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L122603-L122656). The last-block point represented by $e_4$ fixes all 112 integral roots and no half-roots. Its $D_8$ term is one, so the pinned discrete member occurs. This uses neither uniqueness nor an exceptional identity-weight theorem.
3. **Strict class.** [X 707–751](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L707-L751) gives elementwise conjugacy on the common arithmetic group. Setting that argument to one excludes a nontrivial Arthur action. The two projections of the joint compact graph have trivial kernels by closedness of conjugacy at identity. On a maximal torus of the exhibited connected group align a dense generator and take limits. The resulting identification fixes the entire two-torus pointwise. The connected center is the auxiliary circle. Its centralizing roots are precisely the first $D_4$, since every signed last-block sum against $v$ is nonzero and the last coordinates are distinct. In this $D_4$ the fixed principal diagonal has weight-two root spaces exactly on the simple roots. The bracket with the compact lowering vector determines the squared moduli of the four raising coefficients by independent simple coroots. Torus conjugation aligns their phases. The remaining discrepancy at the other component centralizes the connected group, hence belongs to $T_2$. Conjugating by a square root in $T_2$ removes it because that component acts by inversion. This proves one strict class, without assuming that a conjugator had to preserve either block in advance.
4. **Weights.** The root check below gives three nonidentity $D_8$ insertions and twelve of type $E_7A_1$, each isolated $A_1$ in the last block. The derived adjoint sign character of the component field has multiplicity four in $E_8$, since the connected invariants are the last Cartan. In each $E_7$ its multiplicity is three, by removing the isolated coroot direction. The inserted actions are elliptic by the symmetry product lemma. Use the universal ratio [X 118903–118974](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L118903-L118974), flat count [119303–119428](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L119303-L119428) and descent [147669–147691](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L147669-L147691). The scope is the single universal diagram with nontrivial character [143120–143154](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L143120-L143154), [147076–147094](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L147076-L147094), [147130–147137](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L147130-L147137). The split diagrams have trivial opposition and the quadratic character supplies the required negative value. The special extra order-six prescription in [146125–146144](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L146125-L146144) is irrelevant. One must use the flat proposition itself. The short corollary [147718–147731](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L147718-L147731) only treats **nonreal** characters in $E_7$. Here the multiplicity is preserved at every competing universal realization by derived adjoint recovery. The Levi rank bounds $8-4=7-3=4$ leave only classical simply laced factors including their permitted diagram actions. Thus the flat sum equals the reciprocal symmetry sum for the full lifted tuple. All thirteen exceptional weights are one. This gives the conditional pinned count $(1+3+12)/16=1$.

This argument verifies the use of the stated comparisons, not their proofs. The exact count needs the character-space comparison on all relevant lifts. The mere positive term would not imply equality.

## 6. Reproducible arithmetic and root certificate

The following Python code uses SymPy. Root vectors are doubled. In the signed string calculation the zero entries of the first cocharacter on the last four coordinates are implicit. The finite search divides out all linear factors with multiplicity before testing complete splitting.

~~~python
from sympy import Symbol, Poly, oo, expand, discriminant, isprime
from itertools import product, combinations
from collections import Counter
x=Symbol("x"); y=Symbol("y")
def deg(F,p):
    U=Poly(F,x,modulus=p)
    assert U.is_sqf
    return sorted(t.degree() for t,m in U.factor_list()[1])
def ram(F,q,g):
    assert isprime(q) and q%4==3
    G=Poly(g,x,modulus=q)
    R=Poly(expand((F-g*g)/q),x,modulus=q)
    assert G.is_sqf and R.gcd(G).degree()==0
def disc(F,d):
    D=Poly(discriminant(F,x),y)
    assert D.degree()==d and D.is_sqf
    return D.LC()
def f(a,b,p):return x**6+(1+432*x)**2*(a*x*x+b*x+p)
g=x**3+2*x+4
rows=[
(37,260,129,0,2,13,103,7,g),
(37,260,1942,2,5,11,67,7,g),
(37,-1553,129,4,19,2,23,7,g),
(37,-9710168,129,6,2,13,41,7,g),
(2,2171,129,0,29,53,2,7,g),
(2,15,129,2,67,17,2,7,g),
(2,2171,1991,4,23,5,2,7,g),
(2,-83,1991,6,5,3,2,7,g),
(19,3436283455583,16160320,0,5,83,31,1009507,x**3-213592*x-349295),
(11,4577059,14083,0,5,2,71,43,x**3+20*x+21)]
for p,a,b,r,i,j,k,q,h in rows:
    F=f(a,b,p)
    assert Poly(F,x).count_roots(-oo,oo)==r
    assert [deg(F,l) for l in (i,j,k)]==[[6],[1,5],[1,2,3]]
    ram(F,q,h)
    assert pow(p,(q-1)//2,q)==1
    if not r:
        assert b*b<4*a*p
        disc(f(y,b,p),7)
    if p in (19,37): assert deg(F,p)==[1]*6
    if p==11:
        assert Poly(F-x*(x+3)*(x-2)**2*(x-5)**2,x,modulus=11).is_zero
        assert [F.subs(x,u)%1331 for u in (2,5)]==[0,0]
        assert [F.diff(x).subs(x,u)%121 for u in (2,5)]==[44,33]
for p in (2,3,5,7,11,13,17):
    for a,b in product(range(p),range(1,p)):
        # Strip all linear factors with multiplicity
        c=[p,b+864*p,a+864*b+432**2*p,864*a+432**2*b,432**2*a,0,1]
        distinct=0
        for t in range(p):
            seen=False
            while len(c)>1:
                d=c[:]
                for i in range(len(d)-1,0,-1):d[i-1]=(d[i-1]+t*d[i])%p
                if d[0]:break
                c=d[1:]
                if not seen:distinct+=1
                seen=True
        assert distinct<6
        if p<11:assert len(c)>1
def quart(a):return x**4+(1+432*x)*(a*x*x+3*x+2)
assert disc(quart(y),5)<0
for a,r in ((1,4),(295,2)):
    F=quart(a)
    assert Poly(F,x).count_roots(-oo,oo)==r
    assert deg(F,2)==[1,3] and deg(F,3)==[4]
    ram(F,7,x*x-x+4)
Q=x**4+(1+432*x)**2*(y*x+2**28)
disc(Q,5)
F=Q.subs(y,1)
assert [deg(F,p) for p in (2,3,5)]==[[1,1,2],[1,3],[4]]
ram(F,19,x*x+3*x-6)
F=x**4+(1+432*x)*(66*x*x+27*x+11)
assert Poly(F,x).count_roots(-oo,oo)==2
assert [deg(F,p) for p in (2,17,11)]==[[4],[1,3],[1]*4]
ram(F,7,x*x-3*x-2)
b=y
assert expand(-(b*b-6*b+1)**2*(-b**3)-8*(b*b-b)**3-27*b**4
              +9*(b*b-6*b+1)*(b*b-b)*b*b-b**5*(b*b-11*b-1))==0
def dot(x,y):return sum(i*j for i,j in zip(x,y))
R=[v for v in product([-1,1],repeat=8) if sum(v)%4==0]
R+=[tuple(2*(s*(k==i)+t*(k==j)) for k in range(8))
    for i,j in combinations(range(8),2) for s,t in product([-1,1],repeat=2)]
V=(2,4,8,16); H=(3,2,1,0)
assert [all(dot(r,H+tuple(k*i for i in V)) for r in R) for k in range(1,6)]==[False]*3+[True]*2
weights=Counter(dot(r,H) for r in R);weights[0]+=8
assert [(i+1,weights[i]-weights[i+2]) for i in range(11) if weights[i]!=weights[i+2]]==[(1,52),(3,1),(7,26),(11,1)]
hist=Counter()
for a in product(range(2),repeat=4):
    if sum(a)%2:continue
    for b in range(2):
        u=(a[0]+2*b,*a[1:])
        S=[r for r in R if dot(r[4:],u)%4==0]
        hist[len(S)]+=1
        if len(S)==128:
            T=[r for r in S if sum(dot(r,h)!=0 for h in S)==2]
            assert len(T)==2 and all(not any(r[:4]) for r in T)
print(hist)
assert hist=={240:1,112:3,128:12}
~~~

The terminal histogram is one identity, three 112-root and twelve 128-root cases. The progression claims use the proof of infinitude in §3, not extrapolation from samples.
