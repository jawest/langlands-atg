# Selmer localization for dihedral doubles

## Referee report and an extension to finite twists

This note audits [INFINITE-ADJOINT §§1–5](https://github.com/jawest/langlands-atg/blob/5a9c401951e18dc5dc6f973255565f41b7ae5607/research/reductive-reciprocity/FIELD-CUT-INFINITE-ADJOINT.md) and compares [DOUBLE-ENDOSCOPY §§3–4](https://github.com/jawest/langlands-atg/blob/5a9c401951e18dc5dc6f973255565f41b7ae5607/research/reductive-reciprocity/FIELD-CUT-DOUBLE-ENDOSCOPY.md) at the same revision. The arithmetic surjectivity and marked kernel in the former survive, including at 2 and 5. A more economical test for surjectivity uses only a quotient of the localized dual Selmer group. The same arithmetic proof extends to **every finite twist allowed in the latter note**, with a three-dimensional kernel. At 37 it realizes a switch outside the diagonal construction.

We use characteristic-zero coefficients throughout. No conjectural global correspondence, December manuscripts, local packet algorithm or spectral multiplicity assertion is needed. “Ordinary” here refers to the standard Weil–Deligne (WD) parameter with monodromy, without an Arthur factor. It imposes no ordinary filtration condition in $p$-adic Hodge theory.

## 1. The exact obstruction

Fix a number field $F$, a prime $\ell$ and a finite extension $C/\mathbf Q_\ell$, enlarged to split local coefficients when convenient. Let $W$ be a continuous finite-dimensional $C$-representation of $G_F$, unramified almost everywhere, potentially crystalline above $\ell$, with finite inertia away from $\ell$. Write $e=\epsilon_\ell$ (geometric Frobenius corresponds to the norm character $\nu=|\cdot|$), $t=e^{-1}$, $V=W(1)$ and $D=W^\vee$. Put
$$
 X_v=\mathrm{WD}_v(W)^{W_{F_v}}
$$
using actual linear Frobenius **before** semisimplification. Normalize Tate generators compatibly, allowing a fixed nonzero rescaling at each place. Let $H^1_{\rm geom}$ mean extension classes unramified almost everywhere and de Rham above $\ell$. Use Bloch–Kato finite conditions, unramified away from $\ell$ and kernel of passage to $B_{\rm cris}$ above it.

**Theorem 1.** There is an exact sequence through the third nonzero term
$$
 0\longrightarrow H^1_f(F,V)\longrightarrow H^1_{\rm geom}(F,V)
 \xrightarrow{N}\bigoplus_{v<\infty} X_v
 \xrightarrow{\partial} H^1_f(F,D)^* .
$$
For $x$ of finite support choose any local geometric lifts $b_v$ with the indicated monodromies, zero off support. Then
$$
 \partial x(y)=\sum_v\mathrm{inv}_v(b_v\cup y_v).
$$
In particular, for a specified support $T$ **all** prescriptions vanishing off $T$ lift exactly when every dual finite class localizes at each $v\in T$ into
$$
 B_v=\begin{cases}
 0&v\nmid\ell,\\
 (H_g^1(F_v,V))^\perp &v\mid\ell ,
 \end{cases}
$$
where $H_g$ is the de Rham condition. Equivalently the obstruction has dimension the rank of the map from $H_f^1(F,D)$ to $\bigoplus_{v\in T}H_f^1(F_v,D)/B_v$ for finite $T$. This gives the minimal test without requiring any vanishing theorem.

### Proof at a finite place

Away from $\ell$, restriction to open inertia trivializing $W$ reads a cocycle on the pro-$\ell$ tame line. The Tate twist cancels its conjugation character. The coefficient is Weil invariant and vanishes precisely for an unramified class, by finite averaging on the remaining inertia quotient. Conversely a Weil invariant here is a Galois invariant by continuity. Multiply it by the Kummer class of a uniformizer. Thus the quotient of all $H^1$ by $H_f^1$ is $X_v$.

At $k=F_v$ over $\ell$, choose $P/k$ finite Galois making $W$ crystalline. Use $P_0$ for its maximal absolutely unramified subfield, $f_P=[P_0:\mathbf Q_\ell]$, and $M=D_{\rm cris,P}(W)$. The identification needed is
$$
 X_v \simeq (M^{\varphi=1})^{\mathrm{Gal}(P/k)} .
$$
Indeed over $P$ one uses one embedding of $P_0$ in the coefficient field. Frobenius invariance there means fixed by $\varphi^{f_P}$. Sending a vector to the tuple of its consecutive $\varphi$-iterates around the embeddings is inverse to projection on $\varphi$-fixed tuples. For a Weil lift acting on $P_0$ by a power of absolute Frobenius the linear WD action compensates that power by the inverse power of $\varphi$. On the tuple this is precisely projection after applying descent, since descent commutes with $\varphi$. The Weil group surjects onto the finite descent group. This also identifies the right side with $D_{\rm cris,k}(W)^{\varphi=1}$, even when $W$ itself is only potentially crystalline. The construction descends in coefficients by linearity.

Take $X$ on the right. On $D_{\rm cris,P}(V)\oplus\mathbf1$ keep split filtration and Frobenius. Set $N(1)=X\otimes b$, $N|_{D(V)}=0$ for a crystalline Tate basis with $\varphi b=\ell^{-1}b$. This gives $N\varphi=\ell\varphi N$. The total Hodge and Newton numbers are unchanged and every subobject to be tested was already tested for the split filtered Frobenius module. By [Colmez–Fontaine, Théorème A](https://webusers.imj-prg.fr/~pierre.colmez/CF.pdf#page=2) this realizes a semistable extension over $P$ with those marked maps. One can forget coefficients and restore them by full faithfulness. Average its class over $\mathrm{Gal}(P/k)$ and descend by inflation–restriction. The normalized average preserves $X$ by the tuple calculation and additivity of the arrow under Baer sum. De Rham descent follows by semilinear descent on periods. No division by a degree is problematic over $C$, including for a quadratic step at 2.

Conversely every de Rham extension becomes semistable by the [monodromy theorem, Berger IV.5](https://arxiv.org/pdf/math/0210184#page=30). Vanishing $N$ makes it crystalline there. A crystalline period lift of 1 averages down to a $G_k$-fixed lift in $B_{\rm cris}$, precisely the finite condition. Conversely a period splitting gives full crystalline dimension over any field making $W$ crystalline. This proves $H_g^1/H_f^1=X_v$. The kernel concerns **the class**. It does not require the original graded pieces crystalline over $k$.

### Proof globally

Use a finite $\Sigma$ containing infinity, all coefficient places, ramification and the support. Inside the sum of finite local $H^1$ spaces over $\Sigma$, the two global localization images for $V,D$ are exact annihilators by Poitou–Tate. Equivalently use global reciprocity for inclusion and the Selmer dimension formula for full and zero local conditions for equality. Local finite spaces are exact annihilators as well. Thus the annihilator of global image plus finite spaces is precisely localization of $H^1_f(F,D)$. Outside $\Sigma$, unramified conditions are automatic on the restricted global groups. This proves the lifting criterion because the chosen cosets above $\ell$ lie entirely inside $H_g$. The kernel follows from the local computations. Real positive-degree groups vanish by averaging, with real invariants still counted in the dimension formula.

References are [Bellaïche, Propositions 2.3, 2.6–2.8 and Theorems 2.1–2.2, pp. 20–32](https://math.stanford.edu/~conrad/BSDseminar/refs/BKintro.pdf#page=22). The dimension argument avoids any ambiguity about “orthogonal” in Proposition 2.6. Explicitly, subtract the formula for zero conditions from that for full conditions on $V$ at $\Sigma_f$, keeping infinity fixed. The two localization ranks add to the sum of the local dimensions. Here and below rational duality at 2 uses Tate-modified real terms in finite-coefficient duality, which disappear after inverting 2.

**Control on necessity.** Over a real quadratic field take $W=C\oplus C(-1)$. The dual finite group contains the unit line for $C(1)$, yet every target is just the first coordinate and global Kummer classes attain all prescribed valuations after principalizing powers. Thus requiring dual vanishing would lose examples with nonempty targets. Also, replacing actual Frobenius by semisimple Frobenius in Theorem 1 fails already locally for a two-dimensional unramified unipotent Jordan block away from $\ell$. Its invariant dimension is one and its semisimplification gives two.

## 2. The rational example and its normalization

Set $F=\mathbf Q$, $E=\mathbf Q(i)$, $L=\mathbf Q(\sqrt5)$, $K=\mathbf Q(\sqrt{-5})$, $M=EL$. Write $c$ for real conjugation fixing $L$ and $s$ for the involution of $M/E$. Both invert $K$ by conjugation. For positive even $a$ the unramified ideal character
$$
 \xi_f(\mathfrak a)=(u/\bar u)^{-a/2},\quad (u)=\mathfrak a^2,\qquad
 \xi_\infty(z)=(z/\bar z)^a
$$
works as written. The Minkowski bound $2\sqrt{20}/\pi<3$ leaves just the prime over 2 besides the trivial class. That prime squares to $(2)$ and is nonprincipal by the norm form $x^2+5y^2$. Units are $\pm1$. Generator independence, multiplicativity, principal cancellation and triviality on rational idèles follow. Put $\theta=\xi\circ N_{M/K}$. Its two conjugate exponents are distinct, so quadratic induction $\Pi$ to $E$ is cuspidal.

For the automorphic normalization, use [Harris, monomial induction theorem (1)–(4), pp. 1–2](https://webusers.imj-prg.fr/~michael.harris/SatoTate/notes/Monomialreps.pdf#page=1) with the usual nonidentity conjugates in (4). Equality of local Euler factors of degree two away from 5 forces inertia trivial and $N=0$ by the dimension of $(\ker N)^I$. At each place over 5 there is one invariant line in $\ker N$ and its distinct ramified quadratic translate there by the induction self-twist. This gives precisely the induced two lines, with the first Frobenius eigenvalue fixed by the Euler factor. The relative extension $M/E$ is unramified away from 5. For the plus Asai check, write $U=\mathrm{Ind}_K^F\xi$ in Weil notation. On restriction to $E$ it gives the bare parameter. Tensor induction uses the flip at $c$ so the plus representation is
$$
 \mathrm{Sym}^2 U\oplus(\det U)\omega_{E/F}
 = 1\oplus\mathrm{Ind}_K^F\xi^2\oplus\omega_{L/F}.
$$
The weight-zero symmetric cross term is fixed and the determinant is $\omega_{K/F}$. Hecke nonvanishing gives the simple plus pole at one, with no pole after twisting by $\omega_{E/F}$. The expanded infinity entries $\pm a\pm1/2$ are distinct. Subtracting $\rho_4$ in descending order gives $(a-1,a-1,1-a,1-a)$. Regularity refers to the infinitesimal character. The bare unitary $GL_2$ entries are integral, and the half-norm shift puts them in cohomological coordinates.

For $\alpha=r_\ell(\xi)$ set $U_\ell=\mathrm{Ind}_{G_K}^{G_F}\alpha$, $A=tU_\ell|_{G_E}$. The two labelled weights over $M$ differ by $2a$, proving infinite projective image and absolute irreducibility over $E$ by the index-two criterion. The standard layers after the $\nu^{-3/2}$ shift are $A,At$. For precision, [Patrikis, Theorem 2.3.13](https://people.math.osu.edu/patrikis.1/variationsrevision.pdf#page=37) is stated in the direction from de Rham to Hecke. For the direction used here take the algebraic idèle character, cancel its infinity factor on principal elements by the corresponding $\ell$-adic algebraic factors, and use reciprocity. [Conrad, Proposition B.4(i)–(ii), p. 35](https://math.stanford.edu/~conrad/papers/locchar.pdf#page=35) gives crystallinity for algebraic unit restriction and linear Frobenius after removal of that factor with arithmetic Artin inverted. Split off any finite smooth unit character by extending it trivially on a uniformizer. This gives the smooth WD character including inertia. Induction follows by computing periods over a common Galois splitting field and retaining the coset permutation descent. This supplies the coefficient-place comparison independently of any global $GL_2$ Galois theorem.

Choose $U_\ell(c)=S$ the swap and diagonalize on $G_K$. Then
$A(g)^t A(cgc^{-1})=t(g)^2I$ on $G_E$, directly for diagonal matrices and their products with $S$. Let $W=\mathrm{End}(A)$ with conjugation over $E$ and **positive transpose** at $c$. On projectors $c$ fixes each, and on matrix units off the diagonal it swaps them. Hence
$$
 W=C[G_F/G_L]\oplus\mathrm{Ind}_{G_K}^{G_F}\alpha^2 .
$$
Indeed on the off-diagonal plane the outside action agrees with conjugation by $S$. The trace form identifies each summand with its dual.

For a class of $W(1)$ set its value at $c$ to zero by a coboundary. The restricted cocycle satisfies $k(cgc^{-1})=-k(g)^t$. With
$$
 R(g)=\begin{pmatrix}1&k(g)\\0&1\end{pmatrix}
 \mathrm{diag}(A(g),t(g)A(g)),\qquad
 H=\begin{pmatrix}0&I\\I&0\end{pmatrix}
$$
the two unipotent terms cancel and $R(g)^t H R(cgc^{-1})=t(g)^3H$. The minus in the cocycle comes from $e(c)$. With connected coordinates $(gz^{-3},z^2)$ and skew $\Phi$, outside action $(u,d)\mapsto(d^{-3}\Phi u^{-t}\Phi^{-1},d)$, the lift $(H^{-1}\Phi^{-1},-1)c$ squares to one by symmetry and skew symmetry. Compare [Berger–Weiss, Proposition 2.15](https://arxiv.org/pdf/2009.13980#page=11).

Restriction of the vector extension to $E$, tensoring by $At$ and pushing out by evaluation gives exactly this cocycle and its WD arrow from $At$ to $A$. The layers have $N=0$ and distinct absolute Frobenius weights. Under the fixed graded pairing the allowable arrows are therefore precisely $X_v$ with one split component transported to its mate. Restriction to $E$ is injective in global cohomology by averaging. Throughout, markings include the graded identifications. An arbitrary unmarked ordinary WD isomorphism need not preserve them.

## 3. Selmer inputs and stress tests

Finite induction commutes with finite conditions. For inertia use Mackey on restriction and Shapiro on each orbit, and above $\ell$ use the projection formula with $B_{\rm cris}$ in the defining kernel. For the permutation part $H_f^1(L,C)=0$ because at coefficient places the unramified subspace already has the finite dimension one by the local dimension formula. Everywhere unramified additive classes factor through a finite class group.

For the other summand apply [Newton–Thorne, JEMS, Theorem 5.7, p. 1964](https://ems.press/content/serial-article-files/32858#page=46) directly to $K$ and $\xi^2$. Their field is CM with real subfield $\mathbf Q$. The character is unitary of type $A_0$, inverted by conjugation, with all infinity integers nonzero of constant parity ($2a,-2a$). The ratio character can be taken to be $\xi$ since $\xi^c=\xi^{-1}$. The remaining hypothesis is $K\not\subset K^+(\zeta_{\ell^\infty})$. At 2 use ramification at 5, at 5 use ramification at 2, elsewhere either suffices. There is no residual irreducibility or odd-prime condition in that statement. In particular, applying it to $E$ instead would already lose the field check at 2. The theorem gives $H_f^1(K,\alpha^2)=0$. This proves full surjectivity.

The off-diagonal twist has global invariant dimension zero, as does its Tate dual. Its negative Hodge–Tate multiplicity is one from $-1\pm2a$, and real invariant dimension one from negative interchange. Thus Theorem 2.2 of Bellaïche gives finite dimension $0-0+1-1=0$ for that Selmer group. On the diagonal the kernel is $\mathcal O_L^\times\otimes C$ by Kummer theory, of dimension one. In particular the off-diagonal **cohomology class** is determined by all the marked arrows.

For direct numerical controls the dimensions for the two summands of $X_p$ are as follows, including at $\ell=p$.

| $p$ | diagonal | off-diagonal | reason |
|---|---:|---:|---|
| 2 | 1 | 1 | $L$ inert, $K$ ramified |
| 5 | 1 | 1 | both ramified |
| 11 | 2 | 1 | $L$ split, $K$ inert |
| 13 | 1 | 1 | both inert |
| 3 | 1 | 0 | $L$ inert, $K$ split |

The diagonal counts primes of $L$. For nonsplit $K$, its unique prime squares to a rational principal ideal in the ramified case and is itself rational principal in the inert case. Thus $\xi^2$ is locally trivial and Frobenius reciprocity gives one. At split primes a principalizing power has unequal valuations at conjugate primes, so neither character value is torsion. At $\ell=p$ the original Galois off-diagonal representation has **no** invariants by its nonzero labelled weights. The first four rows detect the error of substituting Galois invariants even at the two ramified primes.

For $p\equiv11\bmod20$, the two local bare lines over $E$ are trivial, and the diagonal Shapiro class from a generator of a principal power of one prime of $L$ has arrow rank one. At 11 take $4+\sqrt5$ of norm 11. Multiplication gives simultaneous choices on any finite subset. This follows because monodromy on a local Kummer class is a nonzero multiple of valuation, also at $\ell$ by [Brinon–Conrad, Lemma 8.3.9, p. 125](https://math.uchicago.edu/~drinfeld/p-adic_periods/Brinon%2BBrian_Conrad.pdf#page=125). Restriction rescales valuations without changing vanishing. A scalar tensor produces only ranks zero or two.

At 13 the bare linear WD Frobenius $J$ swaps projectors and squares to one, since 13 is inert in $K$ and $\xi((13))=1$. The diagonal invariants are scalar. The arrow $(I+J)/2$ is attained by Theorem 1 and has rank one. A diagonal prescription cannot give this even up to ordinary isomorphism. Yet varying that projection by any nonzero scalar preserves ordinary WD isomorphism by rescaling one layer, and changes the global marked off-diagonal class. Uniqueness at fixed matrices does not descend to uniqueness of marked realizations at fixed WD isomorphism classes.

## 4. A stronger comparison over the real quadratic base

**Theorem 2.** Reset $F=\mathbf Q(\sqrt3)$, $E=F(i)$, $L=F(\sqrt{17})$, $M=EL$, $K=\mathbf Q(\sqrt{-17})$, and put $D_0=FK$. Let $\beta$ be a finite-unramified Hecke character of $K$ with infinity $(z/\bar z)^d$, $d\ge1$, trivial on rational idèles, obtained by extending the inverse infinity prescription on principal ideals. Let $\eta$ be any finite order Hecke character of $M$ trivial on idèles of $L$. Use
$$
 \theta=(\beta\circ N_{M/K})\eta,\qquad
 B=t\,r_\ell(\theta),\qquad A=\mathrm{Ind}_{G_M}^{G_E}B .
$$
For the induced graded polarization, all finite-support marked polarized WD arrows for $A\oplus At$ occur geometrically for each $\ell$. The kernel is $\mathcal O_L^\times\otimes C$ of dimension **three**. The entire off-diagonal class is unique at fixed arrows.

**Proof.** Write $s$ for the nonidentity element over $E$ in $M$ and $c$ for a real conjugation fixing $L$. The norm on $L$ down through $M/K$ is rational, so $\theta^c=\theta^{-1}$. Thus $BB^c=t^2$. The distinct infinity exponents give irreducibility as before. For coset representatives $r_j$ of $G_E/G_M$ put $\delta_j=r_j^{-1}cr_jc^{-1}$. The diagonal matrix $P$ with entries $t(r_j)^2 B(\delta_j)^{-1}$ satisfies
$$
 A(g)^t P A(cgc^{-1})=t(g)^2P .
$$
Indeed $gr_j=r_kh$ gives $(cgc^{-1})r_j=r_k\delta_k(chc^{-1})\delta_j^{-1}$ and the two $\delta$ factors cancel against the diagonal entries. Take $H$ with both off-blocks $P$, and on $W$ let $c$ act by $P^{-1}X^tP$. This is the positive adjoint involution and preserves the trace pairing. It also agrees, up to common scalar and choice of splitting, with the graded pairing in DOUBLE-ENDOSCOPY since the Kummer $t$-quotient contributes the compensating factor $t(r_j)^{-1}$ when written in the $At$ basis.

The diagonal plane is still $C[G_F/G_L]$. Both $s$ and $c$ exchange off-diagonal lines. Their product fixes each, so the stabilizer of one is $G_{D_0}$, giving
$$
 W_{\rm off}=\mathrm{Ind}_{G_{D_0}}^{G_F}\lambda,\qquad
 \lambda|_{G_M}=r_\ell(\theta/\theta^s)
$$
after choosing its order. The actual stabilizer action defines the extension, avoiding any free choice of sign. On $G_{D_0}$ the two characters multiply to one by invariance of the trace pairing between the two lines. They are conjugate by $c$. Hence $\lambda^c=\lambda^{-1}$ **on the whole stabilizer**, even for ramified $\eta$.

More explicitly $\lambda$ divided by $r_\ell(\beta^2\circ N_{D_0/K})$ has finite image since its restriction to the index-two subgroup $G_M$ is finite. By class field theory this quotient comes from a finite order Hecke character. Thus the character for Newton–Thorne is unitary algebraic, anticyclotomic, with exponents $\pm2d$ at all labels. The field condition uses the real base $F$. At $\ell\ne17$ the extension $D_0/F$ ramifies above 17 by odd valuation, while the cyclotomic tower is unramified there. At 17 the intersection of $F$ with the rational tower is trivial by ramification at 3. The unique relative quadratic subfield is $F(\sqrt{17})$ by cyclicity and the quadratic Gauss sum, hence totally real. So $D_0$ is excluded for **all** primes. In particular the argument does not need ramification at 2 to survive base change.

Theorem 5.7 and Shapiro now kill the off-diagonal dual Selmer group. The permutation part is as before. For $W_{\rm off}(1)$ the negative multiplicity and sum of real invariant dimensions are both two, with both global invariant terms zero. The finite kernel is therefore zero on this summand. The totally real quartic $L$ gives unit rank three. This proves the theorem.

**Independent split control.** Set $\eta=1$. For $p=37$, both 3 and $-1$ are squares and 17 is a nonsquare. Thus each $v\mid37$ of $F$ splits in $E$ and is inert in $L$, with 37 inert in $K$. At one such $v$ the bare Frobenius on a split component again exchanges projectors and squares to one. Prescribe the positive projection there, its required transport on the other component, and zero at every other $F$-place, including the other prime over 37. Theorem 2 applies even for $\ell=37$. The diagonal construction has equal selections on this orbit. Moreover at this split place the usual $GL_4$ Arthur evaluation for the unramified bare pair has $N=0$ (the two distinct unramified lines give two character doubles). Thus geometric freedom strictly exceeds the switches in DOUBLE-ENDOSCOPY. The latter's simultaneous diagonal Kummer realization of its designated tensors needs none of this additional Selmer vanishing.

## 5. Reproducible controls and scope

The following Python 3 checks use the fundamental discriminants for the rational example and Euler's criterion for the second. For odd primes the symbol at the discriminant is zero at ramification. At 2 the odd discriminant 5 is inert.

~~~python
def symbol(D, p):
    if D % p == 0:
        return 0
    if p == 2:
        return 1 if D % 8 in (1, 7) else -1
    return 1 if pow(D % p, (p-1)//2, p) == 1 else -1

def dims(p):
    return 1 + int(symbol(5,p) == 1), int(symbol(-20,p) != 1)

assert [dims(p) for p in (2,5,11,13,3)] == [
    (1,1),(1,1),(2,1),(1,1),(1,0)]
assert 4**2 - 5 == 11
assert [symbol(D,37) for D in (3,-1,17,-17)] == [1,1,-1,-1]
for a in (1,2,4,10):
    assert sum(h < 0 for h in (-1-2*a,-1+2*a)) == 1
~~~

These checks test splitting and signs only. Surjectivity is rational and prime by prime. It prescribes monodromy with fixed Weil layers, leaving the de Rham filtration free. The global construction on the infinite summand gives neither an integral lattice theorem nor a single motivic extension compatible across primes. The projection with denominator two is already a warning against integral extrapolation in the swap basis. The packet comparison at split places uses only the ordinary evaluated split parameter. No occurrence or exclusion at a nonsplit place is deduced from the Selmer computation.
