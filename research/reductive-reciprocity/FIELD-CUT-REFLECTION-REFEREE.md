# Reflection parity, two multiplier classes and a principal-level character test

## Verdict

I obtain the isomorphisms, the determinant weight and the dimensions in [*Reflection parity in the norm-plane Weil representation*, revision 8a69d1b](https://github.com/jawest/langlands-atg/blob/8a69d1b491b75fbbacef0c6b39389cf0d39c28c4/research/reductive-reciprocity/FIELD-CUT-WEIL-CORRECTION.md). The local calculation works also above 2. The split orthogonal packet interpretation uses the classification inputs in §4. One convention needs particular care. Gan–Takeda's similitude dual pair for the binary space initially uses only the norm-multiplier subgroup. Passing to the full group is a further induction of index two. The odd reflection character does not extend the binary action to a single multiplier class.

This note gives an inverse to the explicit map, an all-level trace formula including nonidentity elements on $SO_7$, and a finite Hecke-algebra construction of the two projections on the specified pair. No assertion that reflection itself is an element of $SO_7$ is needed.

## 1. Models and descent

Let $k/\mathbf Q_p$ be finite, write $\mathcal O,\varpi,\mathbf f,q$ for its integers, uniformizer, residue field and residue cardinality, $L/k$ for the unramified quadratic extension with involution $c$, and $\xi$ for its quadratic character. Set $\nu=|\cdot|$. Use the quadratic spaces
$$
 X=(L,N),\qquad B=L+\Pi L,\qquad \Pi^2=\varpi,\quad\Pi x=\bar x\Pi,
 \qquad Q_B(x+\Pi y)=N(x)-\varpi N(y).
$$
Thus $B$ is division with reduced norm $Q_B$. Take $H=GSp_4(k)$, $H^+=\ker(\xi\circ\lambda)$ for the multiplier $\lambda$, and $G=H/k^\times=PGSp_4(k)\simeq SO_5(k)$. All levels below are for the split Chevalley models, including at 2. Central quotient on integral points is onto by $\mathrm{Pic}(\mathcal O)=0$ and a scalar reduction can be divided out by a lifted unit at every level. Write $K_i(n)$ for principal level $n$ in split $SO_i$, with $K_i(0)$ hyperspecial.

Fix $\psi$ trivial on $\varpi\mathcal O$ and nontrivial on $\mathcal O$. Use row pairs $Z=(x,y)$, the polar form $[x,y]=Q(x+y)-Q(x)-Q(y)$, and Siegel action
$$
 n(T):f(Z)\longmapsto\psi(T_{11}Q(x)+T_{12}[x,y]+T_{22}Q(y))f(Z).
$$
For $m(A)=\mathrm{diag}(A,A^{-t})$ the factor multiplying $f(ZA)$ is $\chi_Q(\det A)|\det A|^{\dim Q/2}$ with $\chi_X=\xi,\chi_B=1$. The mixed term is entered once. If a reference uses the half-polar bilinear form, change the additive character before fixing its conductor.

On the binary side let $W^\pm$ be the rotation invariants in $\mathcal S(L^2)$ of parity $\pm1$ under $C f(Z)=f(\bar Z)$. Set $M^\pm=\mathrm{Ind}_{H^+}^H W^\pm$ with $F(hg)=W^\pm(h)F(g)$ and right translation. On the quaternion side let $J=GSO(B)$ act by $x\mapsto axb$ with opposite right multiplication. Write $J^1=SO(B)$ and $\eta(a,b)=\xi(Q_B(b))$. This character kills the scalar kernel since the reduced norm on scalars is a square. Use
$$
 V=\{f\in\mathcal S(B^2):f(aZb)=\eta(a,b)f(Z),\ (a,b)\in J^1\}.
$$

[Gan–Takeda, *The local Langlands conjecture for GSp(4)*, §2, pp. 5–6](https://arxiv.org/pdf/0706.0952#page=5) use inverse multipliers. For $d(u)=\mathrm{diag}(uI_2,I_2)$ paired with left multiplication by $z^{-1}$, $Q(z)=u$, their symplectic correction is the identity and the factor $|\lambda_J|^{-\dim Q\cdot4/8}$ gives
$$
                         f(Z)\mapsto |u|^{\dim Q/2}f(zZ).          \tag{1}
$$
Here $z$ acts on both entries. The ambiguity in left lift is a norm-one multiplication and has trivial $\eta$. On the binary side $C$ commutes with (1) since $\bar z/z$ is a rotation. On $V$ the formula is for the extension with character on the **right** factor. It follows by taking the $\eta$ quotient in the induced similitude model: restricting to the orthogonal factor gives compact induction from the compact stabilizer $J^1$, and integration against the character identifies the coinvariants with the $\eta|_{J^1}$ component of the identity fibre. Equivalently, average on $J^1$ first and integrate compactly supported functions along the remaining multiplier variable. The lift with right factor one introduces no character. Binary norm multipliers have even valuation and include every unit. Thus the analogous construction with the full $H$ requires representatives $1,d(\varpi)$.

The scalar $sI_4=m(s^{-1}I_2)d(s^2)$ acts trivially by taking $z=s$ in (1). The two absolute-value powers cancel, and $\chi_Q(s^{-2})=1$. This proves descent, including for nonsquare units. Inducing and then forgetting one summand on restriction to $Sp_4$ would give wrong dimensions already at level one.

**Irreducibility check for the binary spaces.** In each summand on $Sp_4$, discard the measure-zero dependent pairs in the Hilbert completion. The three quadratic coefficients separate orthogonal orbits of bases, by the unique linear map carrying one basis to the other. The basis space is $GL_2(k)$ after a choice of basis, and quotienting by the compact orthogonal group gives the measure class of homogeneous Haar measure. This quotient identifies with its image in the coefficient triples: inverse images of compact subsets in the nonsingular locus are compact by the norm bounds. Each parity leaves one line per orbit since a basis has trivial stabilizer. Averaging the translation characters over compact boxes gives all multiplication projections onto coefficient boxes. Hence an invariant projection is multiplication by an indicator, constant almost everywhere by transitivity of the linear Levi. The two summands for each parity have disjoint nonsingular spectra since the valuation parity of nonzero norms changes under multiplication by $\varpi$. The odd multiplier exchanges them. The support and period calculation in §5 works also in the completion, giving finite-dimensional smooth fixed spaces consisting of Schwartz functions. Averaging a dense invariant subspace onto each such space proves smooth irreducibility.

## 2. The finite comparison and Fourier constant

Put $\mathcal D=\mathcal O_L+\Pi\mathcal O_L$, $\mathcal P=\Pi\mathcal D$ and $l=\mathcal O_L/\varpi$. On $V$, upper principal translations require support in $\mathcal D^2$ since reduced norm valuation is the division valuation. Opposite translations give the same condition on Fourier support and therefore periods $\mathcal P^2$ (a product of two copies of $\mathcal P$). Indeed the two trace pairings have coefficients $1,-\varpi$ and the unramified trace is unimodular. The linear kernel preserves this data and multipliers congruent to one lift to norm preimages congruent to one by successive residue trace surjectivity. Block elimination gives sufficiency. The unit factors of $J^1$ induce the full norm-one rotation group on the residue plane and $(\Pi,\Pi^{-1})$ induces conjugation with $\eta=-1$. On the binary side the identity sheet gives the same residue model, while the other gives only the origin, killed by odd parity. Thus the common space is
$$
 R=\{f:l^2\longrightarrow\mathbf C:\ f(rZ)=f(Z)\ (Nr=1),\
                                       f(\bar Z)=-f(Z)\}.
$$
Every dependent pair has a stabilizing reflection, also in characteristic two. The action on values is over $\mathbf C$. Basis orbits have size $2(q+1)$, so $\dim R=q(q-1)^2/2$.

The integral linear action reduces to $f(ZA)$ in both spaces. Unit $d(u)$ uses any residue norm lift $z$ in $l^\times$ and gives $f(zZ)$ on both, since the chosen subfield of $B$ provides precisely these lifts. This tests multipliers missed by an $Sp_4$ comparison. The full Weyl action is up to phase
$$
 \mathcal F f(Z)=q^{-2}\sum_{Y\in l^2}
       \psi_0\big(\mathrm{Tr}(x\bar Y_1+y\bar Y_2)\big)f(Y).
$$
The annihilator lattice has index $q^2$ per variable inside the support lattice. Self-dual measures give coset volume $q^{-1}$ per variable. The opposite kernel convention gives the same operator here because simultaneous minus is a rotation.

For $U$ the chirp $\psi_0(Nx+Ny)$, the one-column complete-square sum gives $(\mathcal F_1 U_1)^3=-I$ for the positive kernel, since $1+(q+1)\sum_{a\ne0}\psi_0(a)=-q$. Consequently $(\mathcal F U)^3=I$ and $\mathcal F^2 f(Z)=f(-Z)$. In the group $w^2=m(-I_2)$ and $(wn(I_2))^3=1$. A residual scalar on the nonzero $R$ must have square and cube one. It is **plus one**, even for $q=2$ where $R$ is one-dimensional. No division by two occurs. The finite translations and their opposites together with the linear and multiplier parts generate the full finite group.

[Rösner, dissertation, pp. 76–77, (4.24)–(4.29)](https://d-nb.info/1180615417/34#page=84) defines a phase by a one-variable integral and displays one phase in (4.27). With the present conductor, normalizing $\mathcal D$ to volume one, the integral on $\mathcal D$ is $-1/q$ by reduction. On every negative valuation shell the reduced norm pushes the probability on units onto Haar probability on base units, by surjectivity. The additive character there has conductor exponent at least two on integral arguments and the integral on units is zero by subtracting the maximal-ideal integral. Thus a literal one-variable phase would be $-1$, incompatible with the two-column group relation. I agree with the correction in this normalization. This is a check on the displayed phase, not a rejection of the support calculation or theta correspondence.

**From the residue representation to the group.** The Siegel translations distinguish basis orbits and have one eigenline per orbit in $R$. The linear Levi acts transitively, proving irreducibility. The diagonal long root has no fixed vectors because the norm of the first basis vector is nonzero. All long root groups in symplectic coordinates have the same property by conjugation. Any nontrivial dominant Cartan cocharacter of the adjoint group pairs positively with some long root since those roots span the apartment. In $K\cap aKa^{-1}$, $K=K_5(0)$, the corresponding negative integral root group acts trivially on the transported representation and has zero invariants on $R$. Thus only $K$ intertwines. In compact induction the $R$-isotypic space is the one copy supported on $K$ by Mackey decomposition. Translate any nonzero function to be nonzero at one and project to that copy. Evaluation at one is $K$-equivariant so remains nonzero. This proves simplicity.

By [Gan–Takeda, *Theta correspondences for GSp(4)*, Theorem 8.1(i),(iii) and §9](https://arxiv.org/pdf/1006.3367#page=13) the big lift for the distinct characters $1,\xi\circ Q_B$ of $B^\times$ is irreducible, nongeneric and supercuspidal. This specific result avoids relying on the older general Howe-duality statement restricted to odd residue characteristic. Frobenius reciprocity and the common $K$-action give
$$
                     V\simeq\mathrm{c\!-\!Ind}_K^G R\simeq M^-.
$$

## 3. Explicit map and its inverse

Let $\Delta$ be the determinant in an integral basis of $\mathcal O_L$, and $\kappa(t)=\xi(t)|t|$ for $t\ne0$, zero at zero. The isomorphism normalized by equality on $R$ is
$$
                    (\mathcal T f)(g)(Z)=
                    \kappa(\Delta Z)(\rho_V(g)f)(Z).               \tag{2}
$$
To verify the normalization, evaluate the existing isomorphism at the identity sheet on the pair given by the chosen basis. A translation eigenfunctional of this character on $V$ factors through restriction to the matching Gram fibre: if a function vanishes there its compact support can be excluded by a single sufficiently fine coefficient box, using character averaging. Witt extension gives transitivity on isometric embeddings, with determinant corrected by a reflection on the complement. Thus equivariant values have dimension at most one. The common residue vector nonzero at the basis fixes the proportionality constant to one. The ratio of the Levi factors transporting the basis by $A$ is $|\det A|^2/(\xi(\det A)|\det A|)$. This proves (2) on bases, and on dependent pairs both sides vanish. Right translation gives the assertion at every $g$. For $\det A=\varpi$ the factor is $-q^{-1}$, disproving unweighted restriction.

**Independent support check and inverse.** Write a nonzero first entry as $x\in B^\times$ and the second as $xt$. The stabilizer consists of $(xb^{-1}x^{-1},b)$ with $b$ centralizing $t$. For $t\in k$ its character takes the value minus one on a division uniformizer. For $t\notin k$ the centralizer is $k(t)^\times$. If that quadratic field is ramified, its uniformizer has norm valuation one, so again the function is zero. The same conclusion for first entry zero follows by exchanging columns. Only unramified quadratic ratios can contribute. For these ratios the character is trivial on the stabilizer, since all norm valuations from that field are even.

Fix $z_0=1$ and $z_1\in B^\times$ with $Q_B(z_1)=\varpi$. In the surviving case put $i=v_k(Q_B(x))\bmod2$, choose $b$ with $b^{-1}tb\in L$ by Skolem–Noether, and choose $X\in L^\times$ with $N(X)=Q_B(x)/\varpi^i$. Set $Z=(X,Xb^{-1}tb)$ and $a=z_i X b^{-1}x^{-1}$. Then $(a,b)\in J^1$ carries the pair to $z_i Z$. For $F=\mathcal T f$ one recovers
$$
       f(x,xt)=\eta(a,b)\,|\varpi|^{-2i}
                \kappa(\Delta Z)^{-1} F(d(\varpi)^i)(Z).           \tag{3}
$$
Changing $X$ is a rotation. Changing the field identification by conjugation reverses parity and changes $\eta$ by minus one, since the nontrivial normalizer coset is represented by $\Pi$. The remaining changes belong to the stabilizer. The determinant sign under conjugation has $\xi(-1)=1$. Thus (3) is independent of choices. The two sheets really recover different norm parities. Taking $\Pi$ itself as $z_1$ without the norm-unit adjustment would correspond to $d(-\varpi)$. The preceding isomorphism supplies Schwartz regularity and full Fourier intertwining, which mere equivariance for the Siegel parabolic would not imply.

## 4. Which ordinary parameters occur?

The following comparison is separate from the elementary trace computation.

* [Roberts–Schmidt, (78)–(79), pp. 31–32 and Proposition 4.6.2(i), p. 39](https://arxiv.org/pdf/1501.00221#page=39) with $\alpha=1$ gives the plus lift, the dual of the spherical Vd representation $L(\nu\xi,\xi\rtimes\nu^{-1/2})$. Their $\psi^2$ gives the chirp in §1. In equal-multiplier notation a norm lift $z$ acts inversely on arguments. Scaling the orthogonal similitude by the inverse multiplier gives the inverse-multiplier convention, since $z/u$ and $z^{-1}$ differ by a rotation for $N(z)=u$. The central character used on the orthogonal side is trivial. For the block with $\det A=u$ the factor from $m(u^{-1}A)d(u)$ is $\xi(u)$, with the absolute values canceling, in agreement after the symplectic basis reversal. Averaging by $O(X)$ and finite-index reciprocity therefore identify the joint map with a nonzero map out of $M^+$. Irreducibility finishes the comparison. This proposition alone would not identify $M^-$. The four spin weights from Borel coordinates $(\nu\xi,\xi,\nu^{-1/2})$ are $\sigma,\chi_1\sigma,\chi_2\sigma,\chi_1\chi_2\sigma$ with $\sigma=\nu^{-1/2}$. Thus the spherical standard parameter on $SO_5$ is
$$
                  U_0=(1\oplus\xi)(\nu^{1/2}\oplus\nu^{-1/2}).
$$
Duality leaves this class unchanged.
* For $M^-$ the two division inputs correspond to $\mathrm{St}$ and $\xi\mathrm{St}$ under Jacquet–Langlands. [Gan–Takeda, Theorem 5.6(i), §7 Type I](https://arxiv.org/pdf/0706.0952#page=14) give the spin parameter with trivial similitude
$$
                       U_1=(1\oplus\xi)\boxtimes S_{2,D}.
$$
To compare with the orthogonal classification use [their Main Theorem (vi)](https://arxiv.org/pdf/0706.0952#page=2) and [Proposition 9.1(iii)](https://arxiv.org/pdf/0706.0952#page=22). For each test $\rho=1,\xi$ the Plancherel product up to units is $\gamma(s,U_1\rho)\gamma(-s,U_1\rho)\gamma(2s,1)\gamma(-2s,1)$. The common $L$-factor is $(1-q^{-2s-1})^{-1}$. At zero the product vanishes, at $1/2$ the pole from the symmetric square cancels the reciprocal $L(-s,U_1\rho)$ zero, and $3/2$ is a pole. The normalized reducibility exponent is consequently $3/2$ for each test. The line element $aef+fe$ with $ef+fe=1$ in a hyperbolic Clifford pair conjugates $e,f$ by $a,a^{-1}$ and centralizes the complementary even algebra. The central kernel lies in that complementary factor. The radical and modulus are unchanged and the quotient on points is onto by Hilbert 90. Thus no square of the line exponent appears in going from $GSpin_7$ to $SO_7$.
* By [Xu, Proposition 3.2, (3.4), Theorem 3.3](https://arxiv.org/pdf/1504.08364#page=8) the two maximal Jordan lengths are two, using the odd special orthogonal case with trivial outer involution. They exhaust dimension four. Both minimal even signs must be negative for a supercuspidal. This identifies the precise split supercuspidal without assuming a blanket equivalence of two LLC normalizations.
* For the co-tempered parameter $1[2]\oplus\xi[2]$ on $SO_5$, use the split packet and duality results [Liu–Lo–Shahidi, §§1, 5, in particular Theorem 5.9](https://arxiv.org/pdf/2405.17407#page=15) with the tempered endoscopic identities, and the unramified packet comparison [Arthur, Proposition 7.4.1](https://doi.org/10.1090/coll/061), [Taïbi, Lemma 4.1.1](https://arxiv.org/pdf/1406.4247#page=35). There are two members. Positive Aubert duality fixes the supercuspidal, and the spherical member has $U_0$. One need not assert preservation of arbitrary Arthur signs by duality. For unramified $\chi$ with $\chi(\varpi)=\pm i$, [Atobe, Theorem 2.5](https://arxiv.org/pdf/2012.07232#page=12) applies to the non-self-dual pair in the Arthur parameter and separately in the tempered parameter. The normalized inductions
$$
     \pi_0=\chi\rtimes M^+,\qquad \pi_1=\chi\rtimes M^-
$$
are irreducible on split $SO_7$. Their ordinary standard parameters are $\chi\oplus\chi^{-1}\oplus U_j$ by spherical comparison and tempered induction respectively. Inertia is trivial and the ordinary conductor exponents are zero and two. Only the inducing $SO_5$ minus member is supercuspidal.

These uses of packet classification carry the hypotheses and endoscopic dependencies of the cited works. The sign and finite-model proofs use neither an arithmetic reciprocity conjecture nor any December manuscript.

## 5. Principal levels and a reflection formula for arbitrary tests

In the two norm sheets use additive conductors $\varpi^e\mathcal O$ for $e=1,0$ respectively, since conjugation by $d(\varpi)$ multiplies the upper argument by $\varpi$. For principal level $n\ge1$ put
$$
       a=\lceil(e-n)/2\rceil,\qquad b=e-a,\qquad r=b-a.
$$
Level-$n$ upper translations impose support in $(\varpi^a\mathcal O_L)^2$ by independently testing both diagonal coefficients. The trace coefficient then suffices automatically. Opposite translations give periods $(\varpi^b\mathcal O_L)^2$. For the second sheet this uses Fourier for the scaled pairing, equivalently the scaled Fourier variable under $d(\varpi)wd(\varpi)^{-1}$. The linear and multiplier kernels act trivially because $r\le n$, and norm lifts in $1+\varpi^n\mathcal O_L$ exist by successive trace lifting. Hence $r=n,n-1$ in some order.

Write $R_r=\mathcal O/\varpi^r$, $D_r=\mathcal O_L/\varpi^r$, $U_r=\ker(N:D_r^\times\to R_r^\times)$. The space at length $r$ is functions on $D_r^2$ invariant under $U_r$, with $r=0$ a single point. Indeed norm-one rotations surject onto $U_r$ by lifting and correcting the norm by principal units. At primitive length $j>0$ there are
$$
  \frac{q^{4j}-q^{4j-4}}{(q+1)q^{j-1}}=(q-1)(q^2+1)q^{3j-3}
$$
rotation orbits. Fix the first unit coordinate if available and otherwise the second. The norm of the chosen coordinate and the ratio of the other to it classify the orbit. Conjugation fixes it exactly for base-ring ratios, since an integral generating element has unit difference from its conjugate even at 2. There are $(q-1)q^{j-1}(q^j+q^{j-1})=(q^2-1)q^{2j-2}$ such orbits. Including the origin, the trace of reflection at length $r$ is exactly $q^{2r}$.

Let $C$ act on the normalized induction $\mathcal I=\chi\rtimes(M^+\oplus M^-)$ by applying the fibre reflection to values. It commutes with the full group. For the normalized averaging idempotent $e_n$ of $K_7(n)$ the two projections are
$$
              \mathcal I(e_n)(1\pm C)/2 .
$$
For every level-$n$ bi-invariant compactly supported test $f$,
$$
             \mathrm{tr}(C\mathcal I(f))
                  =\mathrm{tr}\pi_0(f)-\mathrm{tr}\pi_1(f).    \tag{4}
$$
To evaluate this on integral $g$ take $f=\delta_g*e_n$. Write $\Delta_i(n,g)$ for the difference of the two traces on level-$n$ vectors on $SO_i$, using the two inducing members when $i=5$. By Iwasawa and reduction of the smooth parabolic and Levi, the compact restriction at level $n$ is finite parabolic induction over $R_n$. Thus
$$
              \Delta_7(n,g)=
               \sum_{\ell:\ g\ell=\ell}\Delta_5(n,g_\ell).                 \tag{5}
$$
The sum is over isotropic free lines over $R_n$, and $g_\ell$ acts on $\ell^\perp/\ell$. The line character and normalized modulus are one on units. This is the trace of a permutation of fibres with endomorphisms on the fixed fibres. Formula (5) is independent of choices of Levi coordinates.

In particular set
$$
 T_n=2+(q-1)(q^2+1)\frac{q^{3n}+q^{3n-3}-2}{q^3-1},
 \quad E_n=q^{2n}+q^{2n-2},\qquad F_n=\frac{q^6-1}{q-1}q^{5(n-1)}.
$$
The orbit sums give $T_n,E_n$ and the split quadric has one cell in each dimension zero through five and smooth relative dimension five. Therefore
$$
      \dim\pi_{0,1}^{K_7(n)}=F_n(T_n\pm E_n)/2,\qquad
      \Delta_7(n,1)=F_n E_n.
$$
At level zero the respective dimensions are one and zero, from the self-dual lattice on the conductor-zero sheet and incompatible support and periods on the other. This confirms the dimension claim of the draft. The dyadic level-one numbers are $378,63$.

## 6. A nonidentity trace on SO(7)

Let $g_u$ multiply a hyperbolic pair by $u,u^{-1}$ and fix its five-dimensional perpendicular space, for $u\in\mathcal O^\times$. Put $s=v(u-1)$. For $s\ge n$ use the identity formula. For $0\le s<n$ I obtain
$$
 \boxed{\displaystyle
       \Delta_7(n,g_u)=
           2q^{5s}E_n+
           2(q^3+q^2+q+1)\,q^{3(n-1)+4s}.}                         \tag{6}
$$
This includes $u=-1$ when it falls in the indicated range. No assumption $u-u^{-1}\in\mathcal O^\times$ is necessary.

**Proof.** On the five-dimensional space the analogous torus element is the image of $d(u)$: in the primitive exterior square divided by the multiplier, the diagonal weights are $u,u^{-1},1,1,1$. This identification is on the split torus and thus valid integrally for the transported split model. On each length-$r$ sheet, $C d(u)$ acts by a permutation on rotation orbits. A primitive length-$j$ orbit can be fixed only if $u=1\bmod\varpi^j$, by its unit norm coordinate. If this holds, a norm lift reduces to a rotation and the condition is exactly reflection invariance. The trace is therefore $q^{2\min(r,s)}$. Both sheets together give $2q^{2s}$ when $s<n$.

Write a primitive line vector as $(x,y,w)$ for the form $xy+Q_5(w)$ and let $J=\mathrm{Ann}_{R_n}(u-1)$, of size $q^s$ and contained in the maximal ideal.
* If $x$ is a unit, normalize it to one. Then $w\in J^5$ and $y=-Q_5(w)$, sufficient also for the $u^{-1}$ equation. The same applies with $x,y$ exchanged. The two cases are disjoint, giving $2q^{5s}$ lines with trivial residual action.
* Otherwise $w$ is primitive and the eigenvalue is one. Thus $x,y\in J$. For each choice of the two entries the number of normalized solutions for $w$ is $(q^3+q^2+q+1)q^{3(n-1)}$. Indeed the reduction is an isotropic line of the five-dimensional quadric. Fixing the first unit hyperbolic coordinate to one leaves three free lift variables at each step, with the paired coordinate determined by $Q_5(w)=-xy$. A primitive isotropic reduction must have a unit hyperbolic coordinate even in characteristic two, since the remaining square alone cannot vanish on a nonzero residue vector. The residual action here is the analogous five-dimensional torus element.

For the residual-action assertions, the integral isometry sending a hyperbolic vector $e$ to $e+v-Q(v)f$, fixing its partner $f$ and sending perpendicular $z$ to $z-[z,v]f$, is an opposite unipotent. It commutes with $g_u$ modulo the level when $g_uv=\lambda v$ and $g_ue=\lambda e$, as seen by conjugating the formula. Use $v=w$ in the first case and the perpendicular coordinates after normalization in the second. Hence the moving lines have the same residual action as the corresponding coordinate lines. Equation (5) gives (6).

For $k=\mathbf Q_2$, $n=2$, $u=3$, there are 64 fixed lines of the first kind and 480 of the second. They give $64\cdot20+480\cdot8=5120$, versus $40320$ at the identity. For $k=\mathbf Q_3$, $n=1$, $u=2$, the answer is $100$.

**A second trace check on the inducing group.** For an integral Siegel matrix $T$ the length-$r>0$ contribution to $\Delta_5(n,n(T))$ is
$$
 \frac1{|R_r^\times|}\sum_{a\in R_r^\times}
 \sum_{x,y\in R_r}\psi_r\!\left(a(T_{11}x^2+2T_{12}xy+T_{22}y^2)\right),
$$
where $\psi_r$ is the primitive character induced by the support rescaling in §5. To see this, insert the rotation average before taking the trace with reflection. Every rotation is $b/\bar b$ for a unit $b$ over $D_r$, by counting kernel and image, and its reflection fixes $bR_r$ in each coordinate. Average over all $b$ and use norm surjectivity. The two in the middle is the trace of a base scalar, not an invertible change of variables. For $T=\mathrm{diag}(1,0)$ the normalized unit sum on $x^2$ is one for valuation at least $r$, $-1/(q-1)$ at $r-1$ and zero below, by additive orthogonality. Thus odd $r$ gives zero and even $r$ gives $q^{3r/2}$ including length zero. The combined difference is $q^{3\lfloor n/2\rfloor}$.

## 7. A Hecke projection without Weil coordinates

There is also a construction using only the spherical character and the level dimension. It extracts the difference for every bi-invariant test in the specified pair. Normalize Haar measure by $\mathrm{vol} K_7(0)=1$, and retain the normalized probability idempotents $e_n$. In $\pi_0$ take a unit spherical vector $v$ and put $\Phi(g)=\langle v,\pi_0(g)v\rangle$ with inner product linear in the second argument. For $g_i$ chosen below put
$$
      h_i=e_n*\delta_{g_i}* e_0,\qquad
      A_{ij}=\langle\pi_0(h_i)v,\pi_0(h_j)v\rangle
            =\int_{K_7(n)}\Phi(g_i^{-1}k g_j)\,dk_{\rm prob}.
$$
These are finite spherical Hecke calculations. The spherical coefficient on a double coset is the eigenvalue of its probability measure, determined by the Satake class $\chi\oplus\chi^{-1}\oplus U_0$. Enumerate $K_7(n)\backslash SO_7(k)/K_7(0)$ in increasing Cartan bounds and retain successive positive Gram pivots until the rank is $F_n(T_n+E_n)/2$ for $n\ge1$, one for $n=0$. Termination follows from cyclicity of $v$ and projection to the finite level. Define
$$
             P_n=\sum_{i,j}(A^{-1})_{ij}\,h_i*h_j^*,
                  \qquad D_n=2P_n-e_n .                              \tag{7}
$$
In $\pi_0$, $\pi_0(h_i)$ sends $v$ to the indicated vector and kills the orthogonal complement of $v$. The Gram inverse gives precisely orthogonal projection onto the level space. In $\pi_1$ every $h_i$ acts by zero since $\pi_1(e_0)=0$. Thus $P_n$ and $e_n-P_n$ are the two projections **on the pair**, and $D_n$ realizes (4) there. In particular for every level-$n$ test $f$,
$$
        \mathrm{tr}_{\pi_0\oplus\pi_1}(D_n*f)
                    =\mathrm{tr}\pi_0(f)-\mathrm{tr}\pi_1(f).
$$
There is no claim of a universal central idempotent in the full Hecke algebra. The construction depends on the Satake class. This distinction matters in any application to actual automorphic forms.

### Packetwise global interpretation

For the global family of [*Odd conductor referee*, §5](https://github.com/jawest/langlands-atg/blob/8a69d1b491b75fbbacef0c6b39389cf0d39c28c4/research/reductive-reciprocity/FIELD-CUT-ODD-CONDUCTOR-REFEREE.md), take $F=\mathbf Q(\sqrt3)$, $E=\mathbf Q(\zeta_{12})$, the positive seven-square space and the parameter $P_h[1]\boxplus T[2]$ specified there. Use its global packet inputs, including [Taïbi, Theorem 4.0.1, Remark 4.0.2](https://arxiv.org/pdf/1510.08395#page=27) with the indicated real packet comparisons. The local hypothesis used here is that the inert Frobenius pairs are $\{i,-i\}$ and $\{1,-1\}$. The global selection needed is multiplicity one for each finite inert switch set. In the stated family the long-block flip localizes to the scalar on the two doubles, and the short non-self-dual pair has connected centralizer. The equal real order patterns give cancelling products, with the cross sign raised to the first power and equal to plus by the unramified finite data with determinant one and real tensor factors $I_{m+l}\oplus I_{m-l}$ for odd $m>l>0$, contributing $i^{2m+2}=1$. These are the sign checks for using the packetwise product. I do not reprove the global classification here.

With infinity type removed, let $I$ denote the inert primes of positive level and $b$ the product of split fixed-space dimensions. On the indicated packet the trace of the product of $D_{n_v}$ over $v\in J\subset I$ is
$$
       b\prod_{v\in J}F_{n_v}E_{n_v}
        \prod_{v\in I\setminus J}F_{n_v}T_{n_v}
$$
with residue cardinalities understood locally. Fourier inversion on subsets extracts each precise switch space. Inserting torus elements at the marked places replaces the corresponding $F_n E_n$ by (6) or the identity value. Using (7) before isolating the packet would be unjustified. All these statements concern the split integral model transported to the local group, not reduction of the naive seven-square equation at 2.

## 8. Direct finite check of (6)

The code enumerates normalized projective representatives over prime power rings. It checks the two fixed-line counts without using any decomposition into induced representations. Together with the residue Fourier cube test in [the original calculation, §9](https://github.com/jawest/langlands-atg/blob/8a69d1b491b75fbbacef0c6b39389cf0d39c28c4/research/reductive-reciprocity/FIELD-CUT-WEIL-CORRECTION.md#9-reproducible-tests) this tests both the extra trace and its normalization.


~~~python
from itertools import product

def flags(p,n,u):
    M=p**n
    v=pow(u,-1,M)
    wt=(u,v,1,1,1,1,1)
    ans=[0,0]
    for j in range(7):
        dom=[range(0,M,p)]*j+[[1]]+[range(M)]*(6-j)
        for x in product(*dom):
            if (x[0]*x[1]+x[2]*x[3]+x[4]*x[5]+x[6]**2)%M:
                continue
            if all((wt[h]-wt[j])*x[h]%M==0 for h in range(7)):
                ans[int(j>=2)]+=1
    return ans

for p,n,u in [(2,2,3),(2,3,3),(2,3,5),(3,1,2),(3,2,4)]:
    s=0
    while (u-1)%p**(s+1)==0: s+=1
    assert s<n
    a,b=flags(p,n,u)
    assert a==2*p**(5*s)
    assert b==(p**3+p**2+p+1)*p**(3*n-3+2*s)
    diff=a*(p**(2*n)+p**(2*n-2))+b*2*p**(2*s)
    print(p,n,u,a,b,diff)
# p n u   first  second  difference
# 2 2 3      64     480       5120
# 2 3 3      64    3840      35840
# 2 3 5    2048   15360     655360
# 3 1 2       2      40        100
# 3 2 4     486    9720     218700
~~~
