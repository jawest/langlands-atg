# Two nongeneric strings on definite $U(3)$ over $\mathbf Q(\sqrt3)$

**Review draft.** The global input is the nongeneric rank-three packet formula as transcribed below. The general central-character normalization should be independently checked against the original 1992 chapter. The explicit root-number calculation is separate from that dependence.

Let $F=\mathbf Q(\sqrt3)$, $E=F(i)=\mathbf Q(\zeta_{12})$, $c$ complex conjugation, $D=U(1)$ and $G=U_{E/F}(1,1,1)$ for the **positive definite** diagonal matrix $I_3$. Use the two embeddings of $E$ sending $\zeta_{12}$ to $\zeta_{12}^j$ for $j=1,5$, so both fix $i$. Write $\omega=\omega_{E/F}$ and $h=|\cdot|_{\mathbf A_E}$. Use geometric Frobenius, uniformizer value $q^{-1}$ for the norm, and normalized induction. The global spectrum is discrete and cuspidal because the group is anisotropic. This includes the characters.

**Result.** In the two nongeneric rank-three shapes the arithmetic strings determine the whole near-equivalence class. For the double string the missing information for a particular tensor is a finite set $S$ of inert places. Its multiplicity is

$$
 \boxed{\displaystyle
 m(S)=\frac{1+(-1)^{|S|+3+\#\{j:d_j>0\}
                  +\sum_{v\ {\rm inert}}a_v(\lambda/\beta)}}{2}.} \tag{1}
$$

Here $d_j$ is the signed angular exponent of $\lambda/\beta$, $a_v$ the ordinary conductor exponent over $E_w$, and $|d_j|\ge3$ is required at both real places. For the triple string there is just one determinant character, of multiplicity one. These assertions use Rogawski's rank-three theorems. The reduction of the epsilon factor in (1), including wild conductors, is proved below. In particular an unmarked arithmetic double string passing the real test **always occurs** at some finite level.

## 1. Inputs and local members

A unitary Hecke character $\beta$ of $E$ trivial on $\mathbf A_F^\times$ has a unique expression $\beta(x)=\nu(x/x^c)$ for an automorphic character of $D$, by local and global Hilbert 90 (units suffice at almost all places). Write $\beta_j(z)=(z/\bar z)^{b_j}$. The double string has an additional unitary Hecke character $\lambda$ restricting to $\omega$. Write $\lambda_j(z)=(z/|z|)^{k_j}$ with $k_j$ odd, and put $\xi=\lambda/\beta$, $d_j=k_j-2b_j$. Both characters go to their inverses under $c$ by the norm identity. Brackets denote the dimension of an **Arthur** factor. The two inputs and their specialized standard characters over $E$ are

| input | specialization |
|---|---|
| $\lambda[2]\oplus\beta[1]$ | $\lambda h^{1/2},\ \beta,\ \lambda h^{-1/2}$ |
| $\beta[3]$ | $\beta h,\ \beta,\ \beta h^{-1}$ |

For the first row use the following rules.

* At a compact real place sort $((k_j+1)/2,(k_j-1)/2,b_j)$ in decreasing order and subtract $(1,0,-1)$. The resulting highest weight describes the unique member, of packet sign $-1$. A repeated entry **before** subtraction means no member. Indeed the two exponents from the double string are consecutive integers, so regularity is exactly $|d_j|\ge3$. This is the compact discrete-series transfer in Rogawski's recipe, with the usual Harish-Chandra shift. For example $k=-1,b=1$ gives the trivial representation.
* At a split place choose the factor $w$ identifying $G(F_v)$ with $GL_3(F_v)$. Take the unique Langlands quotient with ordered characters $\lambda_w h_w^{1/2},\beta_w,\lambda_w h_w^{-1/2}$, of sign $+1$. The other choice gives the contragredient convention.
* At every finite inert place the sign $+1$ means $\pi^n$, the Langlands quotient for the normalized Borel induction on the quasi-split group from
  $$
  \mathrm{diag}(x,t,\bar x^{-1})\longmapsto
                 \lambda_w(x)h_w(x)^{1/2}\nu_v(t).
  $$
  The sign $-1$ means Rogawski's **supercuspidal** $\pi^s$ for this same endoscopic datum. Equivalently take the supercuspidal of the two rank-one theta lifts in the normalization below. Set $S=\{v:\pi_v=\pi^s\}$. It must be finite. At unramified input the quotient is spherical, the supercuspidal is not. There is no assumption of sphericality at the primes of character ramification.

Indeed $|\mathrm{disc} E|=144=12^2$, so $E/F$ is unramified at all finite places. At the unique primes $v_2,v_3$ of $F$ over $2,3$, respectively, adjoining $\zeta_3$ and $i$ gives the unramified quadratic extension by reduction. All finite nonsplit ternary groups here are quasi-split (already $-1$ is a norm of a unit). No division algebra places intervene.

**Normalization and sources.** The inputs are J. Rogawski, [*Automorphic representations of unitary groups in three variables*](https://doi.org/10.1515/9781400882441), §§12–14, especially §§12.2, 13.3, the discrete spectrum description p. 202 and §14.4, and [*The multiplicity formula for A-packets*](https://mathscinet.ams.org/mathscinet/article?mr=1155235), in *The zeta functions of Picard modular surfaces* (Montréal, 1992), pp. 395–419, §1, especially pp. 396–397 and Thm. 1.2 (anisotropic case). In the latter formula multiply the local signs and compare to $W(\xi)=\epsilon(1/2,\xi)$. Thus the two compact signs cancel and $m=(1+(-1)^{|S|}W(\xi))/2$. The sign records the packet choice even when the member itself is tempered. For $r>0$ independently variable inert places and fixed choices elsewhere exactly $2^{r-1}$ tensors occur.

For clarity, the following are checks of the transcription. I could check the linked accounts directly but did not obtain an open scan of the 1992 chapter.

1. Fix a splitting character $\mu$ restricting to $\omega$. In [Evra–Feigon–Maurischat–Parzanchevski, §7.2, Def. 7.12 and Thm. 7.13](https://math.huji.ac.il/~parzan/Ramanujan_bigraphs.pdf#page=93) use $\rho'=\nu$ and $\rho_1(x/x^c)=\xi(x)/\mu(x)$. Their $\varphi=\xi$ and the determinant twist in (7.2) restores $\lambda$. Their definite case over $\mathbf Q$ has one compact minus. In [Dimitrov–Ramakrishnan, Thm. 3.2(iii), pp. 1195–96](https://www.kurims.kyoto-u.ac.jp/EMIS/journals/DMJDMV/vol-20/33.pdf#page=11), $\nu_M(x)=\nu(\bar x/x)=\beta^{-1}(x)$ in the root number, with one minus per compact place in their mixed signature. Keep the singleton convention fixed by the inducing character. Simultaneous determinant twist of both lines must leave the root number unchanged.
2. In the central-trivial case $\beta=\lambda^{-2}$ the rule gives $W(\lambda^3)$, exactly [Bakić–Horawa–Li-Huerta–Sweeting, §§3.4–3.6, Thm. 3.11(1) and proof](https://math.mit.edu/~sdlh/papers/aws.pdf#page=14), including the two possible signs of the real exponent in §3.5. This is an independent way to check the examples with that choice of singleton. A general central character need not have a cube root. The general input here is the unitary theorem, not an extrapolation of the projective case.
3. For the local construction see [Haan, *The local Gan–Gross–Prasad conjecture for $U(3)\times U(2)$*, §3, Thms. 3.4–3.5](https://arxiv.org/pdf/1501.00885) and [the combined statement, Thm. 3.2, equations (3.1)–(3.3)](https://arxiv.org/pdf/1503.03399#page=8), with the Gelbart–Rogawski Weil realization recalled on p. 1. Use $\chi=\lambda_w$ and line parameter $\phi=\beta_w\lambda_w^2$, trivial on $F_v^\times$. Fix the quasi-split target of sign $+1$ in those conventions and vary the source line sign. The source sign equal to $\epsilon(1/2,\phi\chi^{-3},\psi_E^2)$ gives the quotient, the opposite gives the supercuspidal, with $\psi_E^2(x)=\psi_v(\mathrm{Tr}_{E_w/F_v}(\delta x))$, $\bar\delta=-\delta\ne0$. Indeed $\phi\chi^{-2}=\beta_w$ and $\phi\chi^{-3}=\xi_w^{-1}$. The two ordinary parameters over $E_w$ are respectively the specialized three characters and $\beta_w\oplus(\lambda_w\boxtimes S_2)$ with **Deligne** $S_2$. This explains why one cannot construct $\pi^s$ as a submodule of the displayed Borel induction. Supercuspidality alone forbids that reading of the wording on p. 1194 of Dimitrov–Ramakrishnan. The theta description works in characteristic zero including residue characteristic two.

For $\beta[3]$ the answer is $\nu\circ\det$ everywhere, of real weight $(b_j,b_j,b_j)$. It occurs by evaluation as an automorphic function, with multiplicity one since a right eigenfunction for the whole group is determined by one scalar. The specialized characters are those of the trivial representation twisted by this determinant character. For exhaustion one can even use a single split place where the local representation is this character. The derived group $SU_3$ is simply connected absolutely almost simple and isotropic there, so strong approximation away from that place forces global derived invariance of automorphic functions fixed by the local derived group (use smooth vectors and left rational invariance). The determinant has section $t\mapsto\mathrm{diag}(t,1,1)$, hence only characters remain. See Platonov–Rapinchuk, *Algebraic Groups and Number Theory* (1994), Thm. 7.12 for strong approximation.

## 2. Recovery without a choice of square root of a Galois character

At almost all split places take both orientations over $E$. In the double case the three moduli $q^{-1/2},1,q^{1/2}$ distinguish the three lines individually. In the triple case use $q^{-1},1,q$. In particular one does not have to factor a central character into a cube. This is an automorphic-to-parameter test as well. In Rogawski's discrete list for the Hermitian inner form the alternatives to the characters and the character transfer from $U(2)\times U(1)$ have weak split support from unitary cuspidal blocks of degrees $3$, $2+1$ or $1+1+1$ with no Arthur shifts (book §§13–14). At common good split places these have exponents strictly inside $(-1/2,1/2)$ by the unitary generic spherical classification for $GL_n$ (or [Luo–Rudnick–Sarnak, *On the generalized Ramanujan conjecture for GL(n)*](https://www.ams.org/books/pspum/066.2/)). Thus either displayed pattern at almost all split places detects its row in that list. The principal row must be separated before using a bound of the form “at least $q^{1/2}$”. No assertion of general Ramanujan is needed.

Put $X=\lambda h^{1/2}$ and $Y=\beta$. These are algebraic with exponents at the two complex coordinates
$$
 X_j=z^{(k_j+1)/2}\bar z^{(1-k_j)/2},\qquad
 Y_j=z^{b_j}\bar z^{-b_j}.
$$
At any coefficient prime let $x,y,e$ denote the avatars of $X,Y,h$ ($e$ cyclotomic). Thus
$$
 xx^c=e,\qquad yy^c=1,\qquad
 R_2=x\oplus y\oplus xe^{-1},\qquad
 R_3=ye\oplus y\oplus ye^{-1}. \tag{2}
$$
Here $e$ has value $q^{-1}$ on good geometric Frobenius. The first equation pertains to the double case only. The avatars are obtained by transporting finite values and inserting the algebraic infinity monomial at coefficient places to kill principal ideles. They form compatible systems over a common number field by the usual ideal description of algebraic Hecke characters. See [Johansson, Thm. 9](https://arxiv.org/pdf/1307.6478#page=7) for the rank-one correspondence and [Taylor–Yoshida, pp. 8–9](https://virtualmath1.stanford.edu/~rltaylor/monod2.pdf#page=8) for the local normalization.

Conversely start with geometric rank-one characters of $G_E$ (continuous, de Rham above the coefficient prime, unramified away from finitely many places) in (2). Use rank-one class field theory to return to $X,Y$. Now $XX^c=h$ forces the exponents to sum to one, $YY^c=1$ forces sum zero. Therefore $Xh^{-1/2},Y$ have unitary infinity types and are unitary globally by compactness of the norm-one idele class group. Their restrictions to $F$ kill norms by the same equations, so are either $1$ or $\omega$, distinguished by even and odd real angular parity respectively. This recovers exactly the input conditions, subject to the real regularity test and the indicated member choices. In the triple case only $Y$ is required.

For uniqueness, primes of $E$ over split primes of $F$ have density one among primes of $E$ (the inert norms are squared). By Chebotarev and continuity they determine each rank-one avatar. Even just characteristic polynomials there determine the semisimplification, and the above absolute values separate the summands after passage to algebraic Hecke characters. The conclusion concerns the standard restriction to $E$ with the displayed Arthur grouping. The specialized semisimple representation carries no record of $S$. At $v\in S$ its Frobenius-semisimple **Weil characters** agree with those of the ordinary parameter after forgetting monodromy, but its own monodromy is zero whereas the latter has rank one. Likewise the compact real member has its own tempered parameter. Requiring ordinary all-place equality with the specialized direct sum would delete genuine automorphic tensors.

## 3. Evaluation of the root number

Use the global additive character obtained from the standard rational one by $\mathrm{Tr}_{E/\mathbf Q}(i\,\cdot)$, with positive exponential at infinity. Scaling by the principal idele $i$ leaves the global answer unchanged. Use the local formulas of Tate, *Number theoretic background*, Proc. Sympos. Pure Math. 33 II (1979), §3 (local constants). At a split pair the two multiplicative characters are inverse and the additive characters opposite, so the product is one by the local functional equation. At infinity the angular character of exponent $d$ has factor $i^{|d|}$ before the twist, hence $i^{|d|+d}$ after it. This is negative precisely for positive $d$. Reversing both additive signs has no effect on the global formula.

At an inert place put $K=E_w$, $k=F_v$, $q=\#\kappa_k$, $\varpi$ a base uniformizer and $D_v=\mathrm{ord}_v\mathfrak D_{F/\mathbf Q}$. Factor $\xi_w=u\alpha$ where $u$ is unramified with $u(\varpi)=-1$. Then $\alpha|_{k^\times}=1$. The unramified twist contributes $(-1)^{a_v+D_v}$ since $K/k$ is unramified and $i$ a unit. Scaling the additive character by a base scalar to conductor zero costs nothing for $\alpha$.

Here is a direct check that the remaining root number is one. At conductor zero $\alpha=1$. For $n=a_v>0$ Tate's normalized sum is $q^{-n}$ times the sum of $\alpha^{-1}(x)\psi_k(T(x)/\varpi^n)$ over the units modulo $\varpi^n$ of $K$, with $T(x)=\mathrm{Tr}_{K/k}(ix)$ and $\psi_k$ of conductor zero. Group the units into orbits by base units. The additive sum on an orbit is
$$
 q^n {\bf1}_{T(x)=0\bmod\varpi^n}
 -q^{n-1}{\bf1}_{T(x)=0\bmod\varpi^{n-1}}.
$$
The trace pairing is perfect and $i$ primitive, so $T$ is onto. Its kernel modulo every positive power consists precisely of base scalars by inclusion and cardinality, **also in residue characteristic two**. The first indicator therefore selects one orbit of weight one. For $n>1$ the second selects the kernel of reduction of the quotient of unit groups by base units to level $n-1$. Primitivity makes the character sum there zero. For $n=1$ it selects the whole quotient and the same vanishing holds. This proves the assertion without division by two. Finally $\mathfrak D_{F/\mathbf Q}=(2\sqrt3)$ has exponents $2,1$ at $v_2,v_3$, both inert. Multiplication gives (1).

## 4. Native families and a ramification test

Put $\zeta=\zeta_{12}$ and $u_0=1+\zeta$. The Minkowski bounds for $E,F$ are $18/\pi^2$ and $\sqrt{12}/2$, both below two. Thus both class numbers are one. The units of $E$ are generated by $\zeta,u_0$. Indeed $N_{E/F}u_0=2+\sqrt3$ generates the totally positive units by the elementary Pell equation (norm $-1$ is impossible modulo three), and elements of relative norm one among units are roots of unity by Kronecker. The roots of unity are $\mu_{12}$ by the cyclotomic degree and quadratic subfields. Also $u_0/u_0^c=\zeta$.

Prescribe $\lambda_\infty$ by odd exponents $(k_1,k_5)$ and set $A=k_1+5k_5$. On $\zeta,u_0$ its values are $\exp(2\pi i A/12),\exp(2\pi i A/24)$ respectively. Take no finite unit character if $24\mid A$. Alternatively take just one residue character on $\kappa_{E_w}^\times/\kappa_{F_v}^\times$ with value $\exp(-2\pi i A/24)$ on $u_0$. At $v_2$ this works for $8\mid A$, at $v_3$ for $6\mid A$. Indeed the map $x\mapsto x/x^c$ on residues identifies that quotient with the norm-one group and sends $u_0$ to $\zeta$ of order respectively three or four. Since the class of $\zeta$ is the square of the class of $u_0$, both unit relations hold. For a finite idele $a$ choose $t$ generating its fractional ideal, and use $\lambda_f(a)=\lambda_\infty(t)^{-1}\theta(a/t)$ with $\theta$ the prescribed finite unit character. This is well-defined and multiplicative. On $F$ the finite unit character is trivial and the infinity restriction is the product of signs, so class number one gives exactly $\omega$.

Take $\beta=1$ and in each row add $24m$ to the first exponent for any integer $m\ge0$. In the table all other finite choices are plus.

| $(k_1,k_5)$ before addition | conductor of $\lambda$ | $W(\xi)$ | occurring $S\subseteq\{v_2,v_3\}$ |
|---|---|---|---|
| $(23,5)$ | unit ideal | $-1$ | $\{v_2\},\{v_3\}$ |
| $(25,-5)$ | unit ideal | $+1$ | $\varnothing,\{v_2,v_3\}$ |
| $(7,5)$ | prime over $v_2$ | $+1$ | $\varnothing,\{v_2,v_3\}$ |
| $(17,5)$ | prime over $v_3$ | $+1$ | $\varnothing,\{v_2,v_3\}$ |

In the first row $\lambda_w$ at both small places is the unramified quadratic character and $\nu_v=1$. At $v_2$ replace the spherical quotient by the supercuspidal lift of the trivial line with $\chi=\lambda_w$, leaving every other finite place spherical. With the trace twist above its source sign is $-1$ since $D_{v_2}=2$. This gives multiplicity one where the entirely spherical finite tensor has zero. At $v_3$ alone the same replacement uses source sign $+1$. Both replacements together give zero. In the third and fourth rows the prescribed residue characters have exact orders three and four, so the table tests actual ramification. For a central-trivial control repeat the first two rows with $\beta=\lambda^{-2}$, giving the same table there. In contrast the dyadic order-three character disappears from $\xi=\lambda^3$ in row three, reversing its parity.

These examples are native. The absolute angular exponents on the double block are different at the two real places, even after a common determinant twist if one uses the difference $|d_j|$. Thus the data cannot come by restriction from $\mathbf Q$ on the unitary side. On the $E$ side any automorphism interchanging the two pairs fails by the absolute exponents, and $c$ reverses a nonzero angular exponent. The separated norm sizes prevent compensating by permuting the three lines. Hence (2) in these examples cannot extend even up to conjugacy to a proper subfield of $E$.

~~~python
from itertools import product
for k,l,r,sign in [(23,5,1,-1),(25,-5,1,1),(7,5,3,1),(17,5,4,1)]:
    for m in range(20):
        a = k+24*m
        A = a+5*l
        assert A*r%24 == 0 and all(A*i%24 for i in range(1,r))
        assert a > abs(l) >= 3
        for power in (1,3):
            W = (-1)**(3+(a>0)+(l>0)+(power%r != 0))
            assert W == (-sign if power==3 and r==3 else sign)
            assert sum((-1)**(i+j)==W for i,j in product(range(2),repeat=2))==2
print("passed")
~~~

**Boundary.** This settles the rank-one nongeneric alternatives within the classical discrete list for this Hermitian group. It does not prove an inverse theorem for arbitrary three-dimensional geometric representations, compute dimensions of fixed vectors at prescribed levels, or address the stable cuspidal and tempered endoscopic cases. The [project at the specified revision](https://github.com/jawest/langlands-atg/tree/6378ec3e392dd980f278d44922ddb306c5020c0c/research/reductive-reciprocity) supplies the question. No December manuscript or generic multiplicity formula for nongeneric parameters is used.
