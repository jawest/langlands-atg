# A rank-two Arthur double on definite U(4)

## A regular dihedral family with an exact ordinary matching theorem

Fix $F=\mathbf Q(\sqrt3)$, $E=F(i)$, $G=U(I_4)$ for $E/F$, with stable untwisted base change. The discriminants of the three quadratic subfields give $|d_E|=12\cdot4\cdot3=12^2$, so $E/F$ is unramified at every finite place. The signed determinant of the Hermitian form is 1. The finite spaces are quasi-split, including above 2, and both real groups are compact.

**Draft result for review relative to the classification inputs below.** There is a unitary conjugate-orthogonal dihedral cuspidal $\Pi$ over $E$ with trivial compact highest weights for $\Pi[2]$ and the following properties.

* The complete near-equivalence class on $G$ is parametrized by the finite subsets of a set of primes of $F$ of density $1/4$. Every tensor occurs once and is cuspidal. At a selected prime the ordinary standard Deligne operator has rank **one** on dimension four. It is zero at all other finite primes. Every such set is recovered from ordinary WD alone.
* Every tensor admits a single geometric polarized global realization of **all** its ordinary finite standard Frobenius-semisimple WD classes, including places above the coefficient prime. Its semisimplification is $A\oplus At$, for one irreducible rank-two $A$ with infinite projective image and $t=\epsilon_\ell^{-1}$. If any prime is selected this realization cannot be a Tate extension tensored with $A$. The construction works simultaneously in the sense of the same algebraic inputs at every coefficient prime.
* A ramified variant admits **both** rank-one and rank-two switches in the same global tensor. They have different ordinary packet labels. There is no parity constraint on either number.

Here a join means replacing the two evaluated twists of a Weil line by one length-two Deligne string. This is a statement about matching isomorphism classes after taking WD, not about canonical Galois representations attached to individual eigenvectors. We give a more general local rule and a precise boundary for the global assertion.

Background at [revision db74221](https://github.com/jawest/langlands-atg/tree/db74221328a4f79557c0c152349263e7a85ef110/research/reductive-reciprocity) is [*Higher unitary*, §§1–2](https://github.com/jawest/langlands-atg/blob/db74221328a4f79557c0c152349263e7a85ef110/research/reductive-reciprocity/FIELD-CUT-HIGHER-UNITARY.md), [*String rank referee*, §§2–4](https://github.com/jawest/langlands-atg/blob/db74221328a4f79557c0c152349263e7a85ef110/research/reductive-reciprocity/FIELD-CUT-STRING-RANK-REFEREE.md) and [*Polarized strings*, §§1, 6](https://github.com/jawest/langlands-atg/blob/db74221328a4f79557c0c152349263e7a85ef110/research/reductive-reciprocity/FIELD-CUT-POLARIZED-STRINGS.md). The key arithmetic change is to use a finite permutation subspace of the endomorphisms when the whole adjoint action is infinite.

## 1. Hypotheses and the one-block occurrence test

Use geometric Frobenius and $\nu=|\cdot|_E$, so $e=\epsilon_\ell$ corresponds to $\nu$. Suppose $\Pi$ is unitary cuspidal on $GL_2(\mathbb A_E)$, with conjugate-orthogonal sign, bounded local parameters $D_w$ with zero Deligne operator at finite places, and at each real place of $F$ two characters $(z/|z|)^{2a},(z/|z|)^{2b}$ with integers $a\ge b+2$. Then $\psi=\Pi[2]$ is elliptic of sign minus as required for $U(4)$. The compact highest weight is
$$
     (a-1,a-1,b+1,b+1).
$$
Its ordinary compact parameter has angular powers $2a+1,2a-1,2b+1,2b-1$. Arthur evaluation instead shifts the norms. The two have the same infinitesimal character.

Here is the dependency list. We take the specified results with their hypotheses, including the endoscopic foundations highlighted on [Chen–Zou, JEMS pp. 4771–72](https://ems.press/content/serial-article-files/51452?nt=1#page=3). No general nongeneric inner-form multiplicity conjecture is invoked.

1. Use [Chen–Zou (CZ), Theorems 2.1, 7.7, §5.3, Lemma 5.6 and Remark 7.8](https://ems.press/content/serial-article-files/51452?nt=1#page=55) for weak transfer, theta packets and global multiplicity. Global Witt index zero gives Assumption 7.2. For finite quasi-split nonsplit places take the bounded comparison of theta and Arthur packets with labels from [Chen–Zou, *Theta correspondence and Arthur packets*, Theorem 2.8 and Corollary 7.4](https://arxiv.org/pdf/2104.12354#page=13) as a separate preprint input. For split places use the type-II rule [Mínguez, Theorem 1(2), Corollary 6.3](https://arxiv.org/pdf/0709.4384#page=3) with CZ Remark 6.4(2).
2. Use compatible quasi-split tempered LLC, Langlands quotients, tempered endoscopic character relations and the co-tempered packet theorem. Specifically take [Atobe–Gan–Ichino–Kaletha–Mínguez–Shin (AGIKMS), Hypothesis 5.1.1, Theorem 5.4.1, Corollary 4.4.5 and Appendix C](https://arxiv.org/pdf/2410.13504#page=97) including the unitary case, with the resulting packets identified with those of the comparison in 1. Use [Chen–Zou, Theorems 2.5.1 and 2.5.3](https://arxiv.org/pdf/2008.01771#page=6) for local LLC conventions. Fix compatible Whittaker data throughout. No exception at residual characteristic two is imposed by the calculation.
3. For the compact entry use the real theta and cohomological packet formulas in the next paragraph. In particular, the finite packet comparison alone is insufficient. For the example we take quadratic automorphic induction with standard local compatibility as an input, stated precisely in §3.

**Compact check.** In the stable range of CZ §§3, 5–6 use a large quasi-split skew-Hermitian group of odd dimension $M=2r+1$, $r>4$, splitting characters $1,\mu$ restricting respectively to $1,\omega_{E/F}$. A unitary extension of $\omega$ exists by character extension on idèle classes, and high odd powers separate the shifted old entries at both real places from the new interval of length $M-4$ centered at zero. All four old entries at each place lie on one side of that interval. By [Ichino, Theorem 4.1(i)](https://arxiv.org/pdf/2008.06174#page=10) the upward lift of the indicated compact representation has the four singleton coordinates on one signature side, together with the long block. Stable range ensures nonvanishing. Merge the two consecutive pairs of old coordinates into compact Levi blocks of size two. Their unnormalized inducing entries agree within each pair since consecutive Harish-Chandra coordinates differ by one. Compact Borel–Weil and induction in stages give back the same lift. The strict inequalities between successive intervals give good range. By [Mœglin–Renard, Theorem 1.1 and (1.3)–(1.4)](https://arxiv.org/pdf/1804.06121#page=4) this is a multiplicity-one member of the enlarged packet. Each old size-two block on one side has sign minus, since with $j$ preceding positions the sign exponent is $2j+1$ or $2(j+1)+1$. Their product is plus. No other compact type can enter since the enlarged infinitesimal character determines the old four entries by deleting the common long interval and undoing the twist (CZ Theorems 6.2–3 for the tempered compact lift). Howe duality and multiplicity one upstairs exclude a second entry for that type.

**Global check.** The sole global block flip is scalar. The epsilon product over other blocks is empty. At every nonsplit finite place the flip maps to the scalar, on which the distinguished quasi-split character is trivial, and split places give no sign. The compact calculation gives plus at each real place. Hence all restricted products of the members in §2 with the compact entries occur once. Anisotropy makes them cuspidal. There is no extra global parity equation. Conversely CZ Theorem 2.1 and uniqueness of the general linear support exclude other blocks in this near-equivalence class. Indeed the almost-everywhere transfer recovers the two twists $\Pi\nu^{1/2},\Pi\nu^{-1/2}$ by [Jacquet–Shalika, §4.2](https://www.math.columbia.edu/~hj/On%20Euler%20products%20II.pdf#page=31). Only the centered length-two string has this unitary support with these shifts.

## 2. Ordinary finite parameters and actual representations

At a split place the only ordinary standard parameter is $D_w\nu^{1/2}\oplus D_w\nu^{-1/2}$, with the dual orientation at the conjugate place. At nonsplit places call a line $\chi$ good if $\chi|_{F_v^\times}=1$. Put
$$
 P(\rho)=\rho\nu^{1/2}\oplus\rho\nu^{-1/2},
 \qquad J(\rho)=\rho\boxtimes S_{2,D}.
$$
Here $P$ has zero monodromy. Each row includes the zero-join member $P(D_w)$, with trivial Arthur label. The last column gives **all additional members**.

| $D_w$ | allowed Arthur signs on good generators | additional ordinary parameter and ordinary signs |
|---|---|---|
| irreducible rank two | $+$ | none |
| pair exchanged by conjugate duality, or doubled wrong-sign line | no generator | none |
| distinct good $\chi,\chi'$ | $++$ or $--$ | $J(\chi)\oplus J(\chi')$, signs $--$ |
| repeated good $\chi,\chi$ | $+$ or $-$ | $P(\chi)\oplus J(\chi)$, sign $+$ on $J$ |

The assumptions give a conjugate-orthogonal local $D_w$. Thus a wrong-sign self-dual type needs even multiplicity, and the rows exhaust dimension two. For the parameter with Arthur double, orthogonal multiplicity spaces give one reflection each, the central element evaluating by multiplicity modulo two. Paired or symplectic spaces give connected centralizers. This proves the label column by co-tempered classification. The evaluated member is the Langlands quotient for the positive half-twists, with connected ordinary centralizer. In the singleton rows one may use evaluated-packet inclusion [Mok, Proposition 8.4.1](https://arxiv.org/pdf/1206.0882#page=240) with its character relation as an explicit input.

**Independent low-rank verification of the nontrivial rows.** The tempered parameter obtained by swapping the two $SL_2$ factors has the same labels under positive Aubert duality by AGIKMS Corollary 4.4.5 for even lengths. For distinct good lines and signs $--$, the tempered member is supercuspidal by the no-gap alternating criterion [AGIKMS, Corollary C.4.5, pp. 175–176](https://arxiv.org/pdf/2410.13504#page=175). Both minimal even strings have negative sign. Its positive Aubert dual is itself.

For a repeated line write $\sigma$ for the tempered member and $\pi$ for its positive Aubert dual. The highest order of the positive $\chi\nu^{1/2}$ derivative of $\sigma$ is two for $+$ and **one** for $-$ by [AGIKMS, Theorems C.4.3–4](https://arxiv.org/pdf/2410.13504#page=174). The exceptional even case in C.4.4(2) leaves a non-tempered quotient after one step. The opposite Jacquet identity [Aubert, Théorème 1.7](https://doi.org/10.1090/S0002-9947-1995-1285969-0) gives the same orders for the negative derivative of $\pi$. Signs of the Grothendieck involution do not affect nonvanishing since on irreducibles the residual involution is a signed permutation.

Indeed evaluating Deligne on the norm diagonal gives the same semisimple Weil support on both sides by preservation of cuspidal support and [Dat–Helm–Kurinczuk–Moss, Proposition 7.9](https://webusers.imj-prg.fr/~jean-francois.dat/recherche/publis/conjecture.pdf#page=35). Only the two half-powers occur, so only length-two joins are possible. If $r$ copies join, the negative Langlands embedding is into $(\chi\nu^{-1/2})^{\times(2-r)}\rtimes\tau$ with tempered residual $\tau$ on the joined part. The negative derivative has order exactly $2-r$ by Frobenius reciprocity and the geometric lemma. Reflected outer factors have positive exponent and a tempered residual has no negative first derivative. Thus $r=0,1$ respectively. For $r=1$ the remaining quasi-split $U(2)$ tempered member on $J(\chi)$ necessarily has sign plus by the scalar condition. Consequently the switched member is the Langlands quotient of $\chi\nu^{1/2}\rtimes\tau$, not the two-copy tempered representation. For distinct lines the same derivative argument with multiplicity one gives zero joins for $++$. This also shows that the table distinguishes actual members using their ordinary standard parameters alone.

## 3. Dihedral construction and the exceptional places

Set
$$
  L=F(\sqrt{17}),\qquad M=LE,\qquad K=\mathbf Q(\sqrt{-17}).
$$
From here on $M$ denotes the field. Write $c$ for complex conjugation and $s$ for the nonidentity element over $E$ in $\mathrm{Gal}(M/E)$. The extension $M/F$ is biquadratic. Both $s$ and $c$ act as conjugation on $K$.

For any integer $d\ge1$ take an everywhere finite-unramified Hecke character $\alpha$ of $K$ with infinity component $(z/\bar z)^d$. On principal ideals prescribe $(x)\mapsto (x/\bar x)^{-d}$ and extend to fractional ideals. This is well defined since the only units are $\pm1$, and an extension exists by taking roots on generators of the finite class group. Values are algebraic of modulus one. The character kills rational idèles since rational fractional ideals are principal. Put
$$
 \theta=(\alpha\circ N_{M/K})\,\xi,\qquad
 \Pi=\mathrm{AI}_{M/E}\theta ,
$$
where $\xi$ is any finite-order character trivial on $\mathbb A_L^\times$, initially 1. The norm of a base idèle from $L$ to $K$ through $M$ is rational since $M=LK$, hence $\theta|_{\mathbb A_L^\times}=1$. In particular $\theta^c=\theta^{-1}$, while $\theta/\theta^s$ has infinite order by the two distinct infinity types.

We use quadratic automorphic induction for a noninvariant character, with cuspidality and the local Weil induction rule, direct sum at split places. For the global construction see [Arthur–Clozel, *Simple Algebras, Base Change, and the Advanced Theory of the Trace Formula*, Chapter 3, Theorem 6.2, p. 215](https://www.claymath.org/library/cw/arthur/pdf/30.pdf#page=231). We include strong local compatibility in the input explicitly. An alternative sufficient input is good-place induction plus everywhere quadratic base change compatible with Weil restriction. Indeed base change is $\theta\boxplus\theta^s$ by uniqueness, so $N=0$ everywhere and the split restrictions are known. At a field place two distinct characters exchanged by the involution force their induction. For a doubled invariant character, its two extensions differ by the quadratic character and their product is prescribed by the determinant of induction, which is known globally by character uniqueness. Hence each occurs once. Boundedness follows.

**Sign check.** In the two-line Weil model restricted to $M$, the plus Asai representation has two diagonal products $1,1$ and off-diagonal products $\theta/\theta^s,\theta^s/\theta$. The diagonal plane is induced from the trivial character over $L$. Indeed the two diagonal lines are interchanged over $E$ by $s$, and a lift of conjugation at a real place in $W_L$ acts by plus on a diagonal line under tensor interchange, since its square evaluates by $\theta(-1)=1$ locally there. The restriction to $W_M$ is trivial on that plane, so this determines the stabilizer character. The other two lines form a monomial orbit with distinct nontrivial restrictions to $W_M$. Their contribution is a Hecke $L$-function of a nontrivial unitary character of the quadratic stabilizer field. Thus at good places the partial plus Asai product is a partial zeta of $L$ times this Hecke product and has a simple pole at one. This proves the required global sign. The two real half-exponents are $d,-d$ at both places. In particular $d=1$ gives the trivial compact representation and regular infinitesimal character.

**Exactly which primes can switch?** For any finite $v$ inert in $E/F$, $L/F$ is unramified there. Indeed the quadratic discriminant of $\mathbf Q(\sqrt{17})$ is 17 and all places above 17 split in $E/F$ since $17\equiv1\bmod4$. There are two cases.

* If $v$ splits in $L$, the two completions over $v$ of $M$ are copies of $E_w$. The two lines are separately good since $\theta$ kills base idèles from $L$. If $\xi$ is unramified there, both lines are trivial since a uniformizer is already in $F_v$. The repeated-line row applies. Ramification of $\xi$ can separate the lines, giving the distinct-good row.
* If $v$ stays inert in $L$, the unramified quadratic fields $L_u$ and $E_w$ coincide locally. The two lines over $E_w$ are exchanged by conjugate duality because conjugation fixing $L$ interchanges the two places of $M$ over $w$. Neither is individually good. To see this, the rational prime $p$ below $v$ is odd since $17$ is a square over $\mathbf Q_2$. For $p\ne3$ the residue degree of $v$ over $p$ must be one since otherwise $-1$ is a square. For $p=3$ it is also one, by ramification in $F$. Consequently both $-1$ and $17$ are nonsquares modulo $p$, so $p$ splits in $K$. At a prime $\mathfrak p$ of $K$ over $p$, the value $\alpha(\mathfrak p)$ has infinite order. Raising to a principalizing power gives $(x/\bar x)^{-d}$ with different valuations at the two primes. The local norm on a uniformizer raises the ideal to a positive residue-degree power. Multiplication by $\xi$ cannot make its value torsion. Evaluate on a uniformizer of $F_v$, also one of $E_w$. Conjugate self-duality of an individual line would force the square of that value to be one. The paired row follows, even when $\xi$ ramifies.

Thus the switchable set is exactly
$$
    \mathcal P=\{v\text{ inert in }E,\ \text{split in }L\},
$$
of density $1/4$ by Chebotarev over $F$. Above 2, $i$ is absent from $\mathbf Q_2(\sqrt3)$ and $17$ is a square, so both unramified lines are trivial when $\xi=1$. Above 3 the residue field is $\mathbf F_3$ and $17$ is nonsquare, so the paired row applies. These checks matter because a proof using splitting of the rational prime in $K$ at **every** simultaneous inert place could fail at dyadic primes for other choices of $L$.

At almost every prime the zero-join member is spherical and the other member, if present, has $N\ne0$ and cannot be spherical. Therefore the classification is precisely by finite subsets of $\mathcal P$. For $\xi=1$ every selected place has rank one. If $\xi$ separates the two local lines, selection gives rank two there. The local table and global formula show that there are no other choices.

## 4. One global extension with all the specified ordinary localizations

Normalize finite standard parameters by $\nu^{-3/2}$. Let $B$ be the algebraic $\ell$-adic character of $\Gamma_M$ corresponding to $\theta\nu_M^{-1}$, and put
$$
    A=\mathrm{Ind}_{\Gamma_M}^{\Gamma_E} B,\qquad
    R^{ss}= A\oplus At .
$$
Then $BB^c=t^2$, and $A$ is absolutely irreducible as a representation of $\Gamma_E$, since $B/B^s$ has nonzero labelled weight differences. It becomes reducible over $M$. Its projective image is infinite for the same reason. The two layers correspond to $D_w\nu^{-1}$ and $D_w\nu^{-2}$ by rank-one class field theory and induction, with Frobenius-semisimplification. At coefficient places use the locally algebraic character comparison and compatibility of potentially semistable WD with induction. The latter follows by passing to a common finite Galois field where the inducing representations are semistable, computing the period module on the coset summands and retaining its permutation descent action.

For a switch set $S$ mark primes of **$L$** as follows. Over each selected repeated line mark just one of the two primes. Over a selected distinct pair mark both. Mark no others. Take $u\in L^\times$ generating a positive principal power of the product of the marked primes, or $u=1$ for the empty set. Write $K_u$ for the Kummer extension of $t$ by $1$ on $\Gamma_L$, with upper unipotent cocycle in $\mathbf Q_\ell(1)$. Define
$$
 R_u=\mathrm{Ind}_{\Gamma_M}^{\Gamma_E}
              (B\otimes K_u|_{\Gamma_M}).
$$
Induction is exact. This is a single extension of $At$ by $A$. It is geometric, de Rham above $\ell$ and unramified almost everywhere. All number fields, algebraic characters, marked primes and $u$ can be chosen independently of $\ell$.

**Local computation.** A Kummer extension gives a nonzero WD arrow exactly at places of nonzero valuation. Away from $\ell$ this follows from tame Kummer theory. Above $\ell$ use the Tate curve computation and linearity, expressing any unit as a quotient of two positive parameters of equal valuation, as in [Berger, §§II.4.2–4](https://arxiv.org/pdf/math/0210184#page=17) and [Brinon–Conrad, Lemma 8.3.9](https://math.uchicago.edu/~drinfeld/p-adic_periods/Brinon%2BBrian_Conrad.pdf#page=125). A ramification index rescales a valuation without changing its vanishing. At a switch the two coset summands are precisely the two local lines tensored with their respective Kummer factors. This gives the required rank on each isotypic space. For a collision the identity of the chosen copy is forgotten by WD isomorphism, since independent basis changes in the two weight spaces classify the arrow by rank. Everywhere else the operator vanishes. Frobenius-semisimplification retains exactly the evaluated Weil layers. This proves the ordinary matching, including inertia and the coefficient places.

**Polarization with its sign.** Choose a real conjugation $c\in\Gamma_F$ so $c\in\Gamma_L$. For $K_u$ write $C=K_u(c)$ and $J=\left(\begin{smallmatrix}0&1\\-1&0\end{smallmatrix}\right)$. Since $\det K_u=t$ and $C^2=1$, $\det C=-1$, the matrix $H=JC^{-1}$ is symmetric and invertible. For $D=B\otimes K_u|_{\Gamma_M}$ the identity
$$
 D(h)^t H D(chc^{-1})=t(h)^3 H
$$
follows from $BB^c=t^2$ and the determinant pairing. Here and below matrix superscript $t$ means transpose.

For completeness the same symmetry survives induction. Take representatives $r_j$ of $\Gamma_E/\Gamma_M$, and set $\delta_j=r_j^{-1}cr_jc^{-1}\in\Gamma_M$. On coset $j$ use the diagonal block
$$
       H_j=t(r_j)^3 H D(\delta_j)^{-1}.
$$
It is symmetric since $c\delta_jc^{-1}=\delta_j^{-1}$ and $t(\delta_j)=1$. If $gr_j=r_k h$, then $(cgc^{-1})r_j=r_k\delta_k(chc^{-1})\delta_j^{-1}$. Substitution gives $R_u(g)^t H_* R_u(cgc^{-1})=t(g)^3 H_*$ for $H_*=\bigoplus H_j$. This proves the cyclotomic $C$-polarization, with a symmetric matrix, even for a nonsplit extension. In connected coordinates with outside action $(X,z)\mapsto(z^{-3}\Phi X^{-t}\Phi^{-1},z)$ for skew $\Phi$, send $g$ to $(R_u(g),e(g))$ and $c$ to $(H_*^{-1}\Phi^{-1},-1)c$. The displayed identity gives conjugation and symmetry gives square one. Compare [Berger–Weiss, §2.5](https://arxiv.org/pdf/2009.13980#page=11).

**Why this is mixed.** A single Tate factor on the original rank-two block has arrow a scalar times its identity and can only give ranks zero and two. Repartitioning the global lower block into two characters is impossible by irreducibility. Even if a tensor identification is allowed to change the basis of each layer, a rank-one operator cannot become scalar. In cohomological terms the two diagonal projectors after restriction to $M$ span a permutation module in $\mathrm{End}(A)$, with scalar and quadratic parts. Their unequal valuations realize a genuine quadratic part. This construction is still induced from line data after extending fields. It does not require off-diagonal cocycles between the two distinct characters over $M$.

For an arbitrary $\Pi$ satisfying §1 with an available polarized strong arithmetic match $A$, if no rank-one place is selected then one base-field Kummer factor suffices, using the product of the rank-two switch primes in $F$. The local table shows that **only** the repeated good row can require more. For a nondihedral irreducible $A$ we have no general theorem producing that extra class.

## 5. A tensor with ranks one and two, and an inverse test

Both 47 and 59 split in $F$, are inert in $\mathbf Q(i)$ and split in $\mathbf Q(\sqrt{17})$. Fix one $F$-prime above each. At the prime over 59 choose just one of the two places of $M$ over the given $E$-prime. On its units take an order-five character of $\mathbf F_{59^2}^{\times}/\mathbf F_{59}^{\times}$, possible since $5\mid60$. This character kills global units. Indeed for a CM unit $x$, $x/\bar x$ is a root of unity by Kronecker, and $M$ contains no fifth root of unity of order five since it is multiquadratic. The character evaluated on $x/\bar x$ is the square of its value on $x$. Thus it descends to the finite ray subgroup and extends to a finite-order Hecke character $\kappa$ by character extension on the ray class group. Put $\xi=\kappa/\kappa^c$. This kills base idèles from $L$ and its unit character at the chosen place still has order five. The other line there is unramified. This also explains why merely prescribing a character on residue units without checking global units would be insufficient.

For $d=1$ select both indicated $F$-primes. At 47 the switch gives $P(1)\oplus J(1)$, ordinary sign plus. At 59 it gives $J(1)\oplus J(\chi)$ for the ramified good line, signs $--$. The respective ranks are one and two. Use one prime of $L$ over the chosen 47-place and both over the chosen 59-place. The result misses neither inertia nor the switch at $\ell=47$ or $59$. Leaving only the 47 switch still gives multiplicity one. With $\xi=1$ even the unique place over 2 can be the only switch. Conversely rank two at that unramified repeated-line place can be constructed arithmetically by a scalar Kummer factor but fails the local packet test. This falsifies sufficiency of Galois realizability alone.

**Arithmetic inverse and limits.** Under the conventional GL hypothesis in degree two, start with an irreducible geometric $A$ matching a cusp $\Pi\nu^{-1}$, require the sign and weights of §1, and require strong finite matching for assertions at bad places. The matching hypothesis includes the normalization and the irreducible/cuspidal correspondence as in [the pinned GL interface](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L23711-L23731). No inference of strong local compatibility from good polynomials alone is intended. Within this locus one recovers $A$ from $A\oplus At$ by the two different absolute weights at good primes, since the corresponding eigenvalue moduli are $q$ and $q^2$. Chebotarev and semisimplicity give uniqueness. The local table, compact weights and finite support then test occurrence of a prescribed ordinary system in both directions. For the stated dihedral family this inverse needs only the explicit line construction, induction and the spectral inputs. Every admitted system has the lift in §4. No uniqueness of a nonsemisimple extension follows. Full de Rham representations at coefficient places contain more information than the WD test. The result does not address blocks with their own Deligne monodromy, all pure inner forms, or a general automorphic construction of the extension classes.

### Reproducible checks

The following tests verify the field choices, the allowed scalar signs and the obstruction to a base-field Tate tensor. They do not replace the local classification.

```python
def square(a, p):
    return pow(a % p, (p-1)//2, p) == 1

assert 17 % 8 == 1                      # L splits above 2
assert not square(17,3) and square(-17,3)
assert square(-1,17)                    # ramification of L allowed here
for p in [47,59]:
    assert square(3,p) and square(17,p) and not square(-1,p)
assert (59+1) % 5 == 0
from itertools import product
def allowed(m):
    return [x for x in product([0,1],repeat=len(m))
            if sum(a*b for a,b in zip(m,x)) % 2 == 0]
assert allowed([2]) == [(0,), (1,)]
assert allowed([1,1]) == [(0,0), (1,1)]
assert 1 not in [2*z for z in (0,1)]
for z47,z59 in product([0,1],repeat=2):
    print(z47,z59,'ranks',z47,2*z59)
```
