# Testing the remaining progression with two ordinary weights

**Paper-proof candidate for independent review, 2 January 2027.** We work with the signed modular seed of [§9](jl-monodromy/jl-monodromy.pdf#page=14), the [corrected sign convention](INNER-SPEH-EXPLICIT-SIGN.md), and the [strict certificates](INNER-SPEH-ONE-TWIST.md). The [offline calculations](jl-monodromy/nonunit729/REPLAY.md) have been replayed for both signs of the modular-symbol involution. They do not verify the arithmetic argument, the modularity inputs or the matching of local conditions in Lean.

**Claim under these inputs.** For $n<0$ even with $3\mid n$ one has $D_n[27]=D_n[9]$. Together with the [unit calculation](INNER-SPEH-UNIT-DEPTH.md) and the even twists in §3, this would give
$$
                  H^2(G_{\mathbf Q,S},W(m))=0\qquad(m\ge3)
$$
for this signed seed, where $W=\mathrm{Ad}^0 R_0$ and $S=\{2,3,5,17,\infty\}$. This is a rational statement: it does not say the integral obstruction groups vanish.

The two ideas are to test one local extension by global reciprocity in a sextic field, then to manufacture a comparison cocycle modulo 27 by changing the weight from two to twenty. The latter test needs the ordinary roots to precision $27^2$, not just 27.

## 1. A test for the ordinary upper depth

Let $R=R_0$ and $D_0$ be the twisted dihedral reference. Use $r,s$ as in the sign note, $H=rs$, $u^2=-2$, $i^2=-1$, $w=u\sqrt3/i$ and $\zeta=(-1+w/u)/2$. Write $[x]=x/\bar x$ for the quadratic ratio. Put
$$
 L(g)=\mathrm{tf}(R(g)D_0(g)^{-1})/3\bmod9,\quad
 S_0=[5+2w][1+w]=-(17+7w)^2/5,\quad A^3=S_0.
$$
The defect of $L$ relative to the reference action is $3[\beta(g),g\beta(h)]/2$ as in the unit calculation. If $gA=\zeta^{c(g)}A^{\eta_2(g)\omega(g)}$, the middle Kummer cocycle is $c(g)/(\eta_2(g)\omega(g))$, where $\eta_2$ cuts out $\mathbf Q(u)$ and $\omega$ is the residual cyclotomic character. By strict global conjugation align the middle coordinate of $\beta$ with half this cocycle. Its zero set fixes $A+A^{-1}$.

Set
$$
 X=5(A+A^{-1}),\quad Y=(X^2+5X-50)/170,\quad
 Z=(Y^2+3Y+3)/7.
$$
They satisfy $X^3-75X+29150=0$, $Y^3+15Y-170=0$, $Z^3+3Z^2-27Z-109=0$. The equation of $Y$ is Eisenstein at five. The identity $X=5-170/Y=-Y^2-10$ gives $K=\mathbf Q(Y)=\mathbf Q(X)$, a cubic field. Set $D=u\sqrt3$ and $F=K(D)$. On $G_K$ the middle derivative is zero, so the $r$-component of the bracket in the defect vanishes. Over $F$ the character of that axis is trivial as well. Thus $L_r|_{G_F}$ is an additive character modulo nine.

Test it on the principal idèle of $\xi=11+Y+2Z+D$. Taking resultants gives
$$
 N_{F/\mathbf Q(D)}(\xi)=72+12D,\qquad
 N_{F/\mathbf Q}(\xi)=6048=2^5 3^3 7 .
$$
We detail all potentially nonzero places; local reciprocity may be inverted consistently throughout.

* **Two.** The quotient of the two representations factors locally through the finite dihedral two-group since the common scalar twist cancels. The additive character vanishes.
* **Five.** The cubic field is totally tamely ramified and the quadratic field splits. At the rational prime the residual tame derivative has zero $r$-component. Passing to the cube of tame inertia kills the $r$-reading modulo nine: the seed inertia is $1+N$ with $N^2=0$ and reference inertia trivial. This suffices since $\xi$ is a unit.
* **Seven.** There is just one prime dividing $\xi$ above seven, with valuation and residue degree one. The image of rational Frobenius in the dihedral reference is a scalar times $r$ (the first two quadratic signs are negative). The trace of $R$ at this element therefore reads the $r$-component of $L$ times three and a unit. The finite calculation below gives $a_7=0\bmod27$, so the contribution vanishes.
* **Seventeen.** Use $u=7,i=-4,w=11\sqrt3$ residually. The three embeddings of $K$ have $A=-\zeta^j\bmod17$, $j=0,1,2$. The roots must be lifted modulo $17^2$ before dividing by 170. To check their order without a search, write $A_j=-\zeta^j(1+17h)$ modulo $17^2$. Since $S_0+1=-17(34+14w)/5$, one has $h=14w/15$ modulo 17. Thus $X_j=-5(\zeta^j+\zeta^{-j})-85h(\zeta^j-\zeta^{-j})$ modulo $17^2$. Substitution into $Y=(X-5)(X+10)/170$ gives respectively $0,-42/u,42/u$ modulo 17. For $\zeta=8+2\sqrt3$, $\zeta_9=15+16\sqrt3$ with $\zeta_9^3=\zeta$, the values $(Y,Z,k_j)$ modulo 17, with $\xi^{32}=\zeta_9^{k_j}$ and $k_j$ read modulo nine, are $(0,15,7),(11,3,6),(6,13,8)$. The exponent is $(17^2-1)/9$. Choose the first embedding for the common tame generator $\tau$. The other embeddings are obtained by representatives $g$ fixing the quadratic fields and taking $A$ to $\zeta^jA$. The transported inertia element is $g^{-1}\tau g$. Conjugation by $1-3\beta(g)$ modulo nine on the derivative multiplies its $r$-reading by $1-3j$: the middle coordinate is $j/2$, the tame line is $s+r$, and $[H,s+r]=2(s+r)$. The other two coordinates contribute no $r$-term to this bracket. Hence the total vanishes by $7-2\cdot6-5\cdot8=-45$. Using the opposite transport sign would not give zero.
* **Three.** The cubic completion is the cyclotomic cubic step: the middle ratio differs locally from $\zeta$ by a cube, and taking the trace $A+A^{-1}$ gives the cubic subfield of the ninth cyclotomic extension. The quadratic completion is $\mathbf Q_3(\sqrt3)$, since $u\in\mathbf Q_3$. There is one degree-six completion. In choosing the local ordinary basis, one may normalize the two eigenvectors of a Frobenius lift with $\varepsilon=1$ so that their original diagonal entries are one. The first-order change has zero $H$-component and can be made globally without disturbing the aligned middle cocycle. In this basis the ordinary upper depth $a$ is at least two by the sign calculation.

Suppose $a=2$. On the sextic completion the $r$-component of $L$ is then three times a nonzero multiple of the leading ordinary class: the reference is diagonal in the $H$-basis, its projective character dies over the quadratic completion, and the upper line $s+r$ has nonzero $r$-projection. Over $\mathbf Q_3(D)$ that class is an anti-invariant additive character modulo three. The unit quotient in this sign has dimension one (no cube roots of unity in this ramified quadratic field, valuation invariant). By norm compatibility evaluate it on $72+12D$. It kills 3 and $D$ since conjugation sends $D$ to $-D$ and the sign has order two. But
$$
                   (72+12D)/(3D)=4-4D
$$
has nonzero linear term modulo $D^2$, detecting the anti-invariant unit quotient. Indeed rational units have zero linear term, as do cubes. This gives a nonzero contribution at three, contradicting global reciprocity. Hence $a\ge3$, including the possibility $a=\infty$.

The first-digit restriction on the nonunit progression now requires $9\mid n$ if a certificate exists. If $a=\infty$ this progression is empty.

## 2. Why weight twenty

Put $e=\varepsilon/\widetilde\omega$. Construct $R_{20}\equiv R\bmod27$ with determinant $\psi\varepsilon^{19}$. The determinant ratio is $e^{18}\equiv1\bmod27$. At two take $e^9R$; at $q=5,17$ multiply the unramified quotient eigenvalue by $(-q)^9$, keeping the special ratio $q$. At three choose an unramified quotient congruent to the old one and subcharacter $\psi\varepsilon^{19}\chi_{20}^{-1}$. The local ordinary extension lifts since the residual dual invariants still vanish. The fixed-determinant tangent map and localization injection for the obstruction are unchanged from §9, so the same induction starts from the shared modulo-27 representation.

The weight-19 ordinary extension coefficient has all first cohomology crystalline by the weight and dual-invariant test. The modularity and twist argument of §§2 and 9, using [Tung, Theorem 4.7](https://arxiv.org/pdf/1803.07451#page=15) with distinct weights $0,19$, gives a weight-twenty form of the same conductor and character. We use the usual ordinary quotient and special local compatibility here. These are external inputs, not consequences of the matrix computations.

Only after identifying the modular eigenvalues put $R'=e^{-9}R_{20}$. Then $R'$ and $R$ have the same determinant, and
$$
                     B(g)=(R'(g)R(g)^{-1}-I)/27\bmod27
$$
is a trace-free adjoint cocycle: the quadratic error disappears at this precision. Its local diagonal is zero at both special places in compatible bases. At three its residual diagonal coordinate is $d_3=2$ because $(e^{18}-1)/27\equiv2\lambda\bmod3$ and the ordinary quotient ratio below has no contribution at this digit. Thus $\bar B$ spans the nonunit first-digit line.

## 3. The finite calculation

See [the replay package](jl-monodromy/nonunit729/REPLAY.md), including exact arithmetic for §1. The signed constraints before determinant correction are $U_{17}=-1,\ U_5^2=-1$ in weight two and $U_{17}=-(-17)^9,\ U_5^2=-5^{18}$ in weight twenty. Indeed in weight $k$ the ordered eigenvalues at a special prime are $q\theta,\theta$, with $\theta$ the quotient reading. The determinant gives $\theta^2=\psi(q)q^{k-2}$; using the subcharacter for $U_q$ instead would insert a spurious factor of $q$. Both forms have the same residual constraints at 3, 7 and 11 as in the unit test.

| Modulo 729 | Weight 2 | Weight 20 |
|---|---:|---:|
| $a_3$ | 628 | 523 |
| $a_7$ | 0 | $621U_5$ |
| $a_{11}$ | 442 | 91 |
| Ordinary root | 37 | 523 |

At weight two $37^2-628\cdot37-3=0\bmod729$. At weight twenty the other root has valuation 19. Thus the ratio $r_*=\alpha_{20}/\alpha_2$ satisfies $r_*=1+486\bmod729$.

As in the [unit calculation](INNER-SPEH-UNIT-DEPTH.md#4-what-the-computation-certifies), use the Hecke-equivariant period pairing on the full dual Manin symbols. For weight twenty include the substitution $P(aX+bY,cX+dY)$ on degree-18 polynomials; see [Stein, §8.3.2 and Proposition 8.7](https://www.wstein.org/msri06/refs/stein-book-on-modular-forms.pdf#page=144). Every determinant-three matrix has rank one modulo three. The image of $T_3$ on residual moments therefore lies in the four evaluation directions on the projective line over $\mathbf F_3$. An ordinary eigenvector with eigenvalue one lies there; at higher digits $T_3-1$ acts by minus one on the quotient, forcing the complementary correction. The plus and minus reduced symbol dimensions are 6928 and 6896. The successive residual kernels have dimensions $78,50,26,16,2$ and $74,50,26,16,2$.

At every lift the two residual scalar directions are generated by $v,U_5v$ since $U_5^2=-1$ residually. Allow both components for each of the three unknown eigenvalue digits. The homogenized necessary system has dimension three, with the six digit rows multiples of the homogenizer row. Thus the eigenvalue digits are forced, not merely compatible with one solution. The program checks the reconstructed vectors on the full moment space. Both signs were replayed independently of the first run. This computation bounds the actual eigenvalues conditional on the existence and local types in §2.

## 4. Matching without dividing fractional primitives

Suppose $9\mid n$ and there is an order-27 certificate $A$. Put $\rho=\mathrm{Ad}R$. Then $\rho_n=\rho\bmod27$ **on integral coefficients**. Do not use this equality on a fractional diagonal primitive.

At each $v=3,5,17$ diagonalize one Frobenius lift $\sigma_v$ for $R$, putting the ordinary or special subline first and taking $\varepsilon(\sigma_3)=1$. Residual eigenvalues are distinct. Normalize integral cochains by
$$
 \mathcal N_v C=C-d_\rho X_v,\qquad
 X_v=((\rho(\sigma_v)-1)|_{\rm off})^{-1} C(\sigma_v)_{\rm off}.
$$
The inverse is integral. This operation is linear and compatible with division of divisible integral cochains. For any integral $X$, $\mathcal N_v(d_\rho X)=d_\rho X_{\rm diag}$, which has zero diagonal and is upper triangular.

Write a local primitive for $A$ as $x_vH_v/2+X_v'$ with $X_v'$ off diagonal. Evaluating at $\sigma_v$ shows that $X_v'$ is integral. With $R(g)$ written as an upper unipotent of entry $b_v(g)$ times a diagonal, normalization gives
$$
 \mathcal N_v A(g)=x_v\big((\varepsilon(g)^n-1)H_v/2-
                         \varepsilon(g)^n b_v(g)E_{12}\big)\bmod27 .
$$
The special denominators divide three. At five the diagonal thus vanishes modulo nine; at seventeen it vanishes modulo 27 because $v_3(17^n-1)\ge4$. At the squared Frobenius at three it vanishes exactly in this expression.

The two ordered eigenbases for $R,R'$ can be chosen equal modulo 27 by their integral spectral projectors. Thus in computing $B$ the change to compatible bases adds an integral adjoint coboundary modulo 27. In the adjusted bases $B$ is upper triangular with zero diagonal at the special primes.

Consider ordinary adjoint classes modulo $3^j$, $j=1,2$, with normalized restrictions upper triangular at these three places and zero diagonal at both special places. These conditions are well-defined modulo integral coboundaries. At $j=1$ this space is precisely the line generated by $\bar B$: the diagonal test at seventeen forces the middle axis onto the cyclotomic line at three and the diagonal at five is zero. The two upper conditions then leave only $d_3$ free in the §9 tangent calculation, and $\bar B$ has $d_3=2$. Both $A,B$ satisfy the conditions modulo nine. Scale $A$ and subtract an integral global coboundary to make $A=B\bmod3$ as cochains. The integral cocycle $(A-B)/3\bmod3$ satisfies the same residual conditions by linearity of the normalization. Its class is therefore a scalar multiple of $\bar B$. A second unit scaling and a coboundary divisible by three give
$$
                              A=B+9Z\bmod27
$$
for a residual global cocycle $Z$.

At $g_{17}=\sigma_{17}^2$ both diagonal readings vanish, so $Z_H(g_{17})=0$. By the [middle-axis comparison](INNER-SPEH-UNIT-DEPTH.md#3-the-middle-kummer-coordinate), $Z_H(g_3)=2Z_H(g_{17})=0$ for $g_3=\sigma_3^2$. Integral coboundaries have zero diagonal at these elements in the chosen eigenbases. But $A_H(g_3)=0$, whereas
$$
                B_H(g_3)=(r_*^{-2}-1)/27=18\bmod27.
$$
This is the contradiction. The first-digit restriction covers the other nonunit residues, and the [saturated-lattice argument](INNER-SPEH-ONE-TWIST.md#4-from-the-finite-test-to-rational-obstructions) gives the rational conclusion.

**Limits.** The proof does not identify $a$ exactly, decide existence of nonunit order-nine certificates, or prove a vanishing theorem for other modular forms. The main checks needed are the orientation of the reciprocity argument in §1, modularity of the comparison lift and the Hecke-to-Galois normalization in §§2–3, and the local normalization in §4.
