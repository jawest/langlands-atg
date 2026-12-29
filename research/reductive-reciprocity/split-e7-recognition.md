# Recognizing the 56-dimensional representation of $E_7$ at full rank

*Algebraic and Galois-side recognition, not automorphic descent.*

**Abstract.** Let $H\subset\mathrm{GL}_{56}$ have reductive identity component of rank seven over an algebraically closed field of characteristic zero. Suppose the characteristic polynomials on a Zariski-dense subset occur in the minuscule representation of the simply connected $E_7$. Existing results on connected subgroups and formal characters give containment of $H^\circ$ in $E_7$ after conjugation and equality if $H^\circ$ acts irreducibly. We give a direct root-lattice proof and explain the extra normalizer argument for the full group. We then construct a nonsplit extension of a seven-dimensional torus by $C_2$. Every element is conjugate into $E_7$, yet every invariant alternating form has radical of dimension at least $24$. A sum of induced characters realizes the extension as algebraic monodromy over a number field. The representation is regular, crystalline above $929$ and pure of weight zero at unramified places away from $929$. A Frobenius above $233$ certifies rank seven.

## 1. What the spectra determine

Let $k$ be algebraically closed of characteristic zero. Let $G\subset\mathrm{GL}(V)$ be the image of the simply connected group of type $E_7$ in its minuscule representation, with $\dim V=56$. The central involution acts by $-I$, so the representation is faithful. In dual-group language $G$ corresponds to the split adjoint form. This representation does not descend to the adjoint quotient of $G$.

Call a characteristic polynomial *of $E_7$ type* if it occurs on $G$. It determines the $\mathrm{GL}(V)$-conjugacy class of the semisimple part and need not detect the unipotent part. A *reduction* of a subgroup $H$ means a single $c\in\mathrm{GL}(V)$ such that $cHc^{-1}\subset G$.

**Theorem 1 (algebraic recognition).** Let $H\subset\mathrm{GL}(V)$ be an algebraic subgroup with reductive identity component $K$. Assume a Zariski-dense subset of $H$ has characteristic polynomials of $E_7$ type. Then $\operatorname{rank}K\leq7$. At equality the following statements hold.

1. One conjugation places $K$ in $G$ as a connected subgroup containing a maximal torus of $G$. Its roots form a closed subsystem. The restriction of $V$ to $K$ may be reducible.
2. If $H$ is connected this is a reduction of $H$.
3. If $V$ is irreducible under **$K$**, then $H=K=G$ after conjugation, even without assuming $H$ connected.

The example in §§4–5 is reducible even under the full group. We draw no conclusion under the sole irreducibility hypothesis on $H$. A maximal torus illustrates why connectedness and rank seven together do not imply equality with $G$.

**Corollary 2 (Galois form).** Let $F$ be a number field and let $\rho:G_F\to\mathrm{GL}_{56}(\overline{\mathbf Q}_\ell)$ be continuous, semisimple and unramified outside finitely many places. Let $H$ be the Zariski closure. Suppose the Frobenius polynomials at all but finitely many finite places are of $E_7$ type. Then Theorem 1 applies. At rank seven the restriction to the finite Galois extension cut out by $G_F\to H/H^\circ$ admits a reduction. At that rank there is a reduction over $F$ if $H$ is connected or if $H^\circ$ acts irreducibly.

Indeed, semisimplicity gives reductivity of $H^\circ$ in characteristic zero. The spectral locus is closed by the torus argument below. Chebotarev density applied to conjugates of Frobenius therefore gives the hypothesis on all of $H$. No regularity, purity or de Rham hypothesis enters this corollary. All reductions in this paper are over the algebraically closed coefficient field.

**Relation to previous work.** We claim no novelty for the connected or irreducible recognition results. At equal rank the spectral hypothesis identifies an embedded maximal torus, as proved below. This identifies the formal character, the multiset of weights on that torus. Dimension data would give the dimensions of fixed spaces in all ambient representations. For instance, on $\mathrm{End}(V)$ the torus fixes a space of dimension $56$ by multiplicity one, whereas $G$ fixes a line by Schur's lemma.

For the possibly reducible connected case, apply Yu [7, Proposition 3.4 and Remark 3.7]. Over $\mathbf C$, after aligning the tori, choose compact forms of $K$ and $G$ containing the same compact torus $T_c$. Each invariant Hermitian form is diagonal on the distinct weight lines. Rescaling those lines separately for each group puts both compact groups in $U(56)$ and centralizes $T_c$. Yu's maximal root system on the metric character lattice of $T_c$ is the same whether computed in $U(56)$ or in compact $E_7$ with the restricted trace metric. Proposition 3.4 places the roots of compact $K$ in this system. Remark 3.7 explicitly identifies it with $\Phi(E_7)$ and gives a realization of every subsystem in the simply laced case. Taking the identity component of a realization preserves its torus and roots. Yu [7, Proposition 4.4(3)] now gives an isomorphism under which corresponding elements are conjugate in $U(56)$. Equal defining characters give one unitary intertwiner. Complexification yields the desired containment.

If $K$ acts irreducibly, its connected center acts by scalars. The only scalar matrices of $E_7$ type are $\pm I$ by the center calculation in §2. Thus $K$ is semisimple. The classification of ambiguities for faithful irreducible formal characters by Larsen and Pink [8, Theorem 4] leaves no alternative to the $E_7$ representation here. The final step from $K=G$ to $H=G$ uses the normalizer. Section 2 gives a direct proof over $k$ of all three parts. The examples in §§4–5 address existence of a reduction for the full disconnected image. Priority for the particular proof and examples is not established.

## 2. The common torus and the lattice argument

Write $U=\{v\in\mathbf R^8:\sum_i v_i=0\}$ and $\mathbf1=(1,\ldots,1)$. Use the Euclidean inner product on $U$. In the normalization with squared root length two, the weights of a maximal torus $T$ of $G$ are
$$
\mathcal W=\{\pm w_{ij}:1\leq i<j\leq8\},
\qquad w_{ij}=e_i+e_j-\tfrac14\mathbf1.
$$
Each has multiplicity one. Green's coordinates are four times these coordinates [1]. The roots $\Phi$ are the $56$ vectors $e_i-e_j$ for $i\ne j$ and the $70$ vectors with four entries $1/2$ and four entries $-1/2$.

**Aligning the tori.** In diagonal coordinates the map recording the characteristic polynomial is the finite quotient of $(\mathbf G_m)^{56}$ by the symmetric group, with the constant coefficient inverted. Its image on $T$ is closed and equals the set of polynomials occurring on $G$ by Jordan decomposition. By density all of $H$ has polynomials in this closed image. A maximal torus $S$ of $K$, diagonalized in $V$, lies in a finite union of coordinate permutations of $T$. Irreducibility of the variety $S$ places it inside a single copy. This proves the rank bound. At equality we can and do take $S=T$ as actual subgroups of $\mathrm{GL}(V)$. In particular the two groups have the same character and cocharacter lattices on this torus.

**Recovering every root and its coroot.** Let
$$
Q=\mathbf Z\Phi
=\{v\in U:v\in\mathbf Z^8\ \text{or}\ v\in(\mathbf Z+\tfrac12)^8\}.
$$
Indeed the integral part is generated by $e_i-e_j$, and a single half-root supplies the other coset. A nonzero integral vector has at least two nonzero entries and a half-integral one has eight entries of absolute value at least $1/2$. Thus the minimum nonzero squared norm in $Q$ is two, attained precisely on $\Phi$. Since $G$ is simply connected and simply laced, $X_*(T)=Q$ under the indicated Euclidean identification. Also $\mathbf Z(\mathcal W-\mathcal W)=Q$. To see both inclusions, each difference is integral or half-integral in all eight coordinates. Differences with a common index give $e_i-e_j$, and sums on two disjoint pairs give the half-roots.

The Weyl group of $K$ preserves $\mathcal W$, hence its Euclidean metric. In fact
$$
\sum_{w\in\mathcal W}(w,v)^2=2\sum_{i<j}(v_i+v_j)^2=12(v,v)
\quad(v\in U).
$$
For a linear permutation of $\mathcal W$ this identity first gives orthogonality of the transpose and hence of the permutation itself.

Let $\alpha$ be a root of $K$. A nonzero $\alpha$-root vector acts nontrivially on $V$ by faithfulness of the differential. Thus $\alpha$ is a weight difference and lies in $Q$. The reflection $v\mapsto v-\langle v,\alpha^\vee\rangle\alpha$ is orthogonal for this metric. Its $(-1)$-eigenspace is the line of $\alpha$, so its coroot functional is represented by
$$
\alpha^\vee=\frac{2\alpha}{(\alpha,\alpha)}\in X_*(T)=Q.
$$
Consequently
$$
4=\|\alpha\|^2\|\alpha^\vee\|^2\geq 2\cdot2.
$$
Both norms attain the minimum. Hence $\alpha\in\Phi$ and $\alpha^\vee=\alpha$ in the common coordinates. This identifies the integral coroots as well as the root directions.

**From roots to one conjugation.** Put $\Psi=\Phi(K,T)$. We claim
$$
\Psi=\Phi\cap\mathbf Z\Psi .
$$
Express a root on the right as a sum of the fewest possible members of $\Psi$, allowing negative roots. If at least two terms occur then some pair has negative inner product, since otherwise the squared norm is at least four. Opposites cancel. For any other such pair the inner product is $-1$, so reflection in one takes the other to their sum in $\Psi$. Both alternatives shorten the expression. This proves the claim and closedness.

Take the **full** diagonalizable subgroup $D=\bigcap_{\alpha\in\Psi}\ker(\alpha:T\to\mathbf G_m)$, including its finite part. The connected reductive subgroup $G_\Psi=C_G(D)^\circ$ contains $T$ and has roots $\Phi\cap\mathbf Z\Psi$. Indeed the characters trivial on $D$ are exactly $\mathbf Z\Psi$, by duality for diagonalizable groups. The centralizer has the invariant Lie algebra and reductive identity component [2, Lemma 2.2.4 and Remark 3.1.5]. Retaining only $D^\circ$ would replace $\mathbf Z\Psi$ by its saturation. The root datum of $G_\Psi$ is therefore the one just found for $K$. The isomorphism theorem for split reductive groups [2] identifies $K$ with $G_\Psi$ by an isomorphism fixing $T$. The two representations of $K$ on $V$ have the same torus character, hence are isomorphic by highest-weight theory and complete reducibility. An intertwiner is the required single change of basis. Compare [9, proof of Corollary 3.9] for this last argument in a compatible-system setting.

**Irreducibility on $K$.** All weights of an irreducible $K$-module are congruent modulo $\mathbf Z\Psi$. Thus $Q=\mathbf Z(\mathcal W-\mathcal W)\subset\mathbf Z\Psi$. The claim above forces $\Psi=\Phi$, hence $K=G$ after conjugation. Now $H$ normalizes $K=G$. The $E_7$ diagram has no nontrivial automorphism, so every automorphism induced by the normalizer is inner. The centralizer acts by scalars by Schur's lemma. Hence
$$
N_{\mathrm{GL}(V)}(G)=k^\times G.
$$
For $h=ag\in H$ with $g\in G=K$, the scalar $aI$ belongs to $H$. By the closed spectral condition some element of $G$ has its polynomial. The semisimple part of that element is $aI$, which therefore lies in $Z(G)=\{\pm I\}$. Thus $H=G$, proving Theorem 1.

## 3. A global tensor criterion

Here is an independent way to recognize a reduction when the connectedness hypothesis is unavailable. It has no rank requirement.

Let $J$ be the split Albert algebra, with trace pairing $(\, ,\,)$, cubic norm $N$ and adjoint $A\mapsto A^\#$. For $v=(\alpha,A,B,\beta)$ and $w=(\gamma,C,D,\delta)$ in $k\oplus J\oplus J\oplus k$ set
$$
\begin{aligned}
\Omega(v,w)&=\alpha\delta-\beta\gamma+(A,D)-(B,C),\\
q(v)&=((A,B)-\alpha\beta)^2+4\alpha N(A)+4\beta N(B)-4(A^\#,B^\#).
\end{aligned}
$$
These use the modified quartic $q'$ of [3, (34)], for which the source's original quartic is $-2q'$. The common stabilizer is $G$ [3, Definition 17 and Proposition 18]. The $G$-invariant quartics form one line. Transitivity on each nonzero level [3, Theorem 29] makes an invariant quartic constant on $q=1$, and homogeneity then determines it on $q\ne0$. The exact stabilizer of the quartic alone is $\mu_4G$ and its identity component is $G$ [4, Corollary 2.6]. Since $\mu_4\cap G=\mu_2$, there is a residual group of order two.

It follows that a reduction exists exactly when there is an $H$-fixed quartic in the $\mathrm{GL}(V)$-orbit of $q$ for which the component character of the stabilizer is trivial on $H$. Equivalently $H$ fixes a pair in the **common** orbit of $(\Omega,q)$. Indeed the connected quartic stabilizer has a unique invariant alternating line by Schur's lemma. On this line $ag$ with $a^4=1$ acts by $a^2$. For connected $H$ the component condition is automatic. Fixing only a quartic line allows the larger scalar group $k^\times G$.

These are existence statements over $k$. They assert neither descent of a chosen basis to a smaller field nor uniqueness for arbitrary subgroups.

## 4. A nonsplit extension with pointwise $E_7$ classes

Given a subgroup $B\subset A$, Chenevier [10, p. 5] asks whether any subgroup of $A$ whose elements are separately conjugate into $B$ is itself conjugate into $B$. He denotes this property by $P(A,B)$. This is an existence question. Acceptability [11, 12] starts with two homomorphisms into $B$ whose values are conjugate in $B$ at each argument and asks for one $B$-conjugator. The known failure of acceptability for compact $E_7$ concerns that second question.

Here we construct one subgroup of $\mathrm{GL}(V)$ and show that no single change of basis places it inside $G$. It will be the exact algebraic monodromy group in §5.

Let $\widetilde T$ denote the determinant-one diagonal torus of $\mathrm{SL}_8$. On $\Lambda^2k^8\oplus(\Lambda^2k^8)^*$ take the natural bases $e_{ij},f_{ij}$ with $i<j$. Write
$$
r(x)e_{ij}=x_ix_j e_{ij},\qquad
r(x)f_{ij}=(x_ix_j)^{-1}f_{ij}.
$$
The kernel is $\{\pm I_8\}$. Indeed all $x_ix_j=1$ force all $x_i$ equal with common square one. We identify the rational character space of $\widetilde T$ with $U_{\mathbf Q}$ by subtracting the coordinate mean. The characters of this display are then exactly $\pm w_{ij}$. After ordering the weight lines, the integral relations among the $56$ diagonal characters agree with those for $T$ in §2. These relations determine the image subtorus of the diagonal group, so $r(\widetilde T)=T$.

Put $u=(1,1,1,1,-1,-1,-1,-1)$, $b_{ij}=u_i u_j$ and define
$$
s e_{ij}=f_{ij},\qquad s f_{ij}=b_{ij}e_{ij}.
$$
Then $s^2=r(u)\ne1$, $s^4=1$ and $sts^{-1}=t^{-1}$ for $t\in T$. Therefore
$$
H_*=T\sqcup Ts,\qquad
1\longrightarrow T\longrightarrow H_*\longrightarrow C_2\longrightarrow1
$$
is nonsplit. Indeed $(ts)^2=r(u)$ for every $t$, so the nonidentity component contains no involution. The torus $T$ itself is split over $k$.

The torus elements are semisimple and the other component consists of elements of order four. Each element of $Ts$ has characteristic polynomial
$$
(X^2-1)^{12}(X^2+1)^{16},
$$
since twelve pairs have $b_{ij}=1$ and sixteen have $b_{ij}=-1$. The same polynomial occurs on $r(1,1,1,1,i,i,i,i)\in T$, where $i^2=-1$. Hence every element is individually conjugate into $G$.

For a $T$-invariant alternating form $B$ the only possible pairings are $c_{ij}=B(e_{ij},f_{ij})$, since all weights are distinct and opposite exactly in these pairs. Invariance under $s$ would give
$$
c_{ij}=B(f_{ij},b_{ij}e_{ij})=-b_{ij}c_{ij}.
$$
The twelve pairs with positive sign force a radical of dimension at least 24. In particular $H_*$ has no invariant nondegenerate alternating form, hence no reduction.

Over $\mathbf C$ this also disproves $P(\mathrm{SU}(56),E_{7,c})$ for the compact simply connected minuscule image. Choose an orthonormal weight basis for the compact form and use $T_c\sqcup T_cs$. The signed permutation $s$ is unitary with determinant $(-1)^{12}=1$. The spectral theorem gives unitary conjugacy into $T_c$ element by element, and a scalar adjusts each conjugator to determinant one. Since $T_c$ is Zariski dense in $T$, the same radical computation precludes global containment. This example says nothing about subgroups already preserving a nondegenerate alternating form.

## 5. A geometric realization over a number field

**Theorem 3 (explicit arithmetic example).** There are a degree-fourteen number field $F$ and a continuous semisimple representation
$$
\rho:G_F\longrightarrow\mathrm{GL}_{56}(\overline{\mathbf Q}_{929})
$$
with Zariski closure $H_*$. It is unramified outside the places over $2$ and $929$, crystalline at every place over $929$, regular at every embedding and pure of weight zero at unramified places away from $929$. Each Galois element is individually conjugate into $G$, and no global reduction exists. At any place above $233$ one Frobenius generates a Zariski-dense subgroup of $H_*^\circ$. Here regularity means that the $56$ labelled Hodge–Tate weights at each embedding are distinct. Purity refers to all complex absolute values of each Frobenius eigenvalue at the indicated places.

### 5.1. The square constraint

Let $R$ be the unique degree-seven subfield of $\mathbf Q(\zeta_{29})$. It is cyclic. Put
$$
M=R(\sqrt{-2}),\qquad F=R(i),\qquad
K=R(i,\sqrt2)=FM,\qquad L=F(\sqrt[4]{2}).
$$
In this section $K$ denotes a number field. The subgroup of order four in $(\mathbf Z/29)^\times$ contains complex conjugation, so its fixed field $R$ is totally real. In particular $[F:\mathbf Q]=14$. The CM field $M$ has Galois group $\langle\sigma\rangle\times\langle c\rangle$ over $\mathbf Q$, where $\sigma$ has order seven and $c$ is complex conjugation. Since the real subfield of $F$ is $R$ of odd degree, $\sqrt2\notin F$. The extension $K/F$ is quadratic and its nontrivial automorphism restricts to $c$ on $M$. Since $i\in F$, the action on a chosen fourth root embeds $\mathrm{Gal}(L/F)$ into $\mu_4$. Some element negates $\sqrt2$, so its multiplier is a primitive fourth root. Thus $L/F$ is cyclic quartic with intermediate field $K$.

Fix $\tau\in G_F\setminus G_K$ and write $\chi^\tau(g)=\chi(\tau g\tau^{-1})$ for $g\in G_K$. A sufficient condition for realizing the matrices in §4 is a list of eight continuous characters $x_i$ on $G_K$ satisfying
$$
\prod_{i=1}^8 x_i=1,\qquad x_i^\tau=x_i^{-1},
\qquad x_i(\tau^2)=u_i. \tag{1}
$$
Indeed set $\rho(g)=r(x_1(g),\ldots,x_8(g))$ for $g\in G_K$ and $\rho(\tau)=s$. The middle condition matches conjugation by $s$ and the last gives $\rho(\tau^2)=r(u)=s^2$. These are all relations needed on the two cosets. Multiplying $s$ by a torus element cannot alter its square. Take a faithful quartic character $\eta$ cutting out $L/F$ and set $\epsilon=\eta|_{G_K}$. The image of $\tau$ in $\mathrm{Gal}(L/F)$ has order four, so
$$
\epsilon^\tau=\epsilon=\epsilon^{-1},\qquad \epsilon(\tau^2)=-1.
$$
Thus the finite extension supplies the required negative signs.

### 5.2. Infinite-order characters

Write $h$ for the class number of $M$, $w=|\mu(M)|$, and $m=2hw$. For a fractional ideal $\mathfrak a$ choose $\alpha$ with $\mathfrak a^h=(\alpha)$. Define
$$
\psi(\mathfrak a)=(\alpha/c\alpha)^{2w}.
$$
If $e$ is a unit, $e/c(e)$ is a unit with all complex absolute values one. Kronecker's theorem puts it in $\mu(M)$. The exponent $w$ already removes the ambiguity in the generator, and multiplication of generators proves multiplicativity. We use twice that exponent to obtain a square. For **every** $a\in M^\times$ we have $\psi((a))=(a/c(a))^m$. The ideal character is defined on all fractional ideals and the principal-ideal identity has no congruence restriction. Hence the algebraic Hecke character $\psi$ and its conjugates have finite conductor $\mathcal O_M$. This assertion precedes the finite twist. We have $\psi(c\mathfrak a)=\psi(\mathfrak a)^{-1}$ and all complex absolute values of ideal values are one.

Fix $\iota:\overline{\mathbf Q}\hookrightarrow\overline{\mathbf Q}_{929}$ and use arithmetic reciprocity. For $j\in\mathbf Z/7$ let $\theta_j$ be the $929$-adic avatar of $\sigma^j\circ\psi$ restricted to $G_K$. Explicitly, if $t$ is a finite idèle of $M$, put $I(t)=\prod_{\mathfrak p}\mathfrak p^{v_{\mathfrak p}(t_{\mathfrak p})}$ and let $P_j$ be the algebraic map $z\mapsto\sigma^j((z/c(z))^m)$ on $(M\otimes_{\mathbf Q}\mathbf Q_{929})^\times$. Before restriction, the avatar on idèles is
$$
\iota\!\left(\sigma^j\psi(I(t))\right)\,
\iota_{929}\!\left(P_j(t_{929})\right)^{-1},
$$
where $\iota_{929}$ is the projection induced by $\iota$. The two factors cancel on principal idèles. This continuous character factors through global class field theory [5], since $M$ has only complex archimedean places. Its restriction to local units away from $929$ is trivial. At $929$ it is algebraic on the full unit group and may be ramified. Reversing reciprocity inverts all Frobenius values simultaneously.

The element $\tau$ restricts to $c$ on $M$ and $c$ commutes with $\sigma$. Equivariance of reciprocity therefore gives $\theta_j^\tau=\theta_j^{-1}$. The same holds for the avatar $\lambda_j$ defined using exponent $w$. As $\tau$ commutes with its square, $\lambda_j(\tau^2)=\lambda_j(\tau^2)^{-1}$ and therefore
$$
\theta_j(\tau^2)=\lambda_j(\tau^2)^2=1. \tag{2}
$$
Taking squares eliminates any uncontrolled signs of the infinite-order characters.

### 5.3. Determinant and regularity

For $0\leq i,j<7$, let $A_{ij}=2^{(j-i\bmod 7)}$, with exponents in $\{0,\ldots,6\}$. Define
$$
y_{i+1}=\prod_{j=0}^6\theta_j^{A_{ij}},
\quad y_8=(y_1\cdots y_7)^{-1},
\quad x_i=\begin{cases}y_i&i\leq4,\\ \epsilon y_i&i\geq5.\end{cases}
$$
The four finite twists have product one. Together with (2) they give exactly (1), verifying the homomorphism law on both cosets. Continuity follows from continuity on the open subgroup $G_K$. The field extension $L/F$ is unramified away from $2$ by the discriminant of $X^4-2$, so $\rho$ is unramified away from $2$ and $929$.

The primes $233$ and $929$ are both $1$ modulo $29$ and modulo $8$. They therefore split completely in $\mathbf Q(\zeta_{29},\zeta_8)$, hence in $K$. Every corresponding completion of $K$ is $\mathbf Q_p$. The last step $L/K$ adjoins a square root of the chosen $\sqrt2$. We have
$$
2^{58}\equiv1\pmod{233},\qquad
2^{232}\equiv-1\pmod{929}.
$$
The test is independent of the sign chosen for $\sqrt2$ since $-1$ is a square at both primes. Direct enumeration gives the following table, with $v_K$ any place of $K$ over $p$.

| $p$ | Square roots of $2$ modulo $p$ | Fourth roots of $2$ modulo $p$ | Behavior of $v_K$ in $L/K$ | $\epsilon(\mathrm{Frob}_{v_K})$ |
|---|---|---|---|---|
| $233$ | $85,148$ | $28,71,162,205$ | Split | $+1$ |
| $929$ | $240,689$ | None | Unramified of residue degree two | $-1$ |

At $233$ the four simple roots lift, so $233$ splits completely in $L$. At $929$ the two factors $X^2-240$ and $X^2-689$ are distinct, separable and irreducible modulo $929$. Either local choice gives the unramified quadratic extension. In particular $929$ does **not** split completely in $L$.

At $929$ the decomposition groups over $F$ lie inside $G_K$. The finite twist has value one on every local unit. The local characters are algebraic on the entire unit group, hence crystalline by [6, Proposition B.4(i)]. At each embedding of $K$, exactly one of the seven $\theta_j$ has nonzero labelled Hodge–Tate weight, equal to $m$ or $-m$ up to convention. This follows from the seven disjoint conjugate pairs of embeddings supporting the infinity types over $M$. Restricting to $K$ pulls back those types. Each column of $A$ is a permutation of the powers of two from $1$ through $64$ and has sum $127$. Consequently the eight coordinate weights are, up to a common sign and permutation of the first seven coordinates,
$$
m d,\qquad d=(1,2,4,8,16,32,64,-127).
$$
The $56$ weights are $\pm m(d_i+d_j)$ for $i<j$. Positive pair sums from the first seven entries have two ones in binary. The absolute values of the sums involving $-127$ have six. Each list is internally distinct, proving regularity. At any finite $v\nmid929$ where $\rho$ is unramified, its component quotient shows that $K/F$ is unramified at $v$. If $v$ splits, the eigenvalues are products of Hecke values at ideals below a chosen prime of $K$, and of signs. They have absolute value one at every complex embedding. At inert $v$ the Frobenius lies in $Ts$ and has order four. This proves purity.

### 5.4. A single Frobenius certifies rank

Let $v\mid233$ in $F$ and choose a prime above $v$ in $K$ restricting to $\mathfrak p$ in $M$. Use a compatible arithmetic Frobenius lift. Complete splitting in $L$ makes the finite twist trivial and gives residue degree one throughout this tower. Its image on $M$ is a Frobenius at $\mathfrak p$. Since
$$
(\psi(\mathfrak p))=(\mathfrak p/c\mathfrak p)^m,
$$
the valuation vectors of the seven values $\theta_j(\mathrm{Frob}_v)$, viewed as algebraic numbers via the fixed embedding, are
$$
m\bigl([\sigma^j\mathfrak p]-[c\sigma^j\mathfrak p]\bigr).
$$
The fourteen primes are distinct. Taking valuations at the first seven gives $mI_7$. A root of unity has zero valuation at every prime. Thus these seven values are multiplicatively independent even modulo torsion. After permuting columns to put $64$ on the diagonal, $A$ is strictly diagonally dominant since $64>63$. The first seven $x_i$ values are therefore still independent modulo torsion. These seven coordinates are a character basis of $\widetilde T$. A proper closed subgroup of a torus is annihilated by a nonzero character. Hence the cyclic group of this Frobenius point is Zariski dense in $\widetilde T$, and its image under $r$ is dense in $T$.

The image contains $s$ and its closure contains $T$, so its closure is $H_*$. On the span of $e_{ij},f_{ij}$, the restriction to $G_K$ is the sum of $x_i x_j$ and its inverse, and $s$ interchanges their lines with square $b_{ij}$. This identifies the block with $\mathrm{Ind}_{G_K}^{G_F}(x_i x_j)$. Density in $T$ makes the two characters distinct and the $28$ unordered pairs disjoint. Each block is irreducible, and the blocks are pairwise inequivalent. This proves semisimplicity. Finally a conjugate of $G$ is Zariski closed, so containment of the image would imply containment of $H_*$, contrary to §4. This proves Theorem 3.

The example matches the semisimple class of each element separately, in particular every unramified Frobenius class. We make no claim of simultaneous reduction on every decomposition group. Restriction to $G_K$ gives an actual torus-valued representation. The example thus separates the elementwise assertion over $F$ from a single reduction over $F$.

## Appendix A. Finite replay

Save the block as `e7_replay.py` and run `python3 -I -B e7_replay.py` with Python 3.10 or later. The coordinates are multiplied by four. The script constructs the roots independently of the weight differences. It checks the second moment, the complete difference distribution, integrality of all candidate coroot pairings, reflection closure, the coset spectrum, the two prime calculations, the exponent matrix and the Hodge–Tate combinatorics. Its integer tests are independent of the group-theoretic arguments.

```python
from collections import Counter
from itertools import combinations, product
from math import isqrt

if not __debug__:
    raise RuntimeError("Enable assertions")
I = range(8)
pairs = list(combinations(I, 2))
def dot(u, v):
    return sum(a*b for a, b in zip(u, v))
def sub(u, v):
    return tuple(a-b for a, b in zip(u, v))

W = {tuple(s*(4*int(k in p)-1) for k in I)
     for p in pairs for s in (-1, 1)}
R = {tuple(4*(int(k == i)-int(k == j)) for k in I)
     for i in I for j in I if i != j}
R |= {r for r in product((-2, 2), repeat=8) if sum(r) == 0}
D = {sub(x, y) for x in W for y in W if x != y}
assert len(W) == 56 and len(R) == 126
assert all(sum(x) == 0 and dot(x, x) == 24 for x in W)
assert all(sum(x[i]*x[j] for x in W) == 192*int(i == j)-24
           for i in I for j in I)
assert Counter(dot(r, r) for r in D) == {32:126, 64:756, 96:56}
assert {r for r in D if dot(r, r) == 32} == R
assert {r for r in D if all(2*dot(x, r) % dot(r, r) == 0
                             for x in W)} == R
for r in R:
    assert {dot(x, r) for x in W} == {-16, 0, 16}
    assert {sub(x, tuple((dot(x, r)//16)*a for a in r))
            for x in W} == W

spectrum, comparison = Counter(), Counter()
t = (0,)*4 + (1,)*4  # exponents of i
for i, j in pairs:
    b = (-1)**(t[i]+t[j])
    spectrum.update([0, 2] if b == 1 else [1, 3])
    comparison.update([s*(t[i]+t[j]) % 4 for s in (-1, 1)])
assert spectrum == comparison == {0:12, 1:16, 2:12, 3:16}
assert sum((t[i]+t[j]) % 2 == 0 for i,j in pairs) == 12
for p, sq, fourth, sign in [(233, [85,148], [28,71,162,205], 1),
                            (929, [240,689], [], -1)]:
    assert all(p % k for k in range(2, isqrt(p)+1))
    assert p % 29 == p % 8 == 1
    for n in (8, 29):
        assert sum(pow(x, n, p) == 1 for x in range(p)) == n
    assert [x for x in range(p) if pow(x, 2, p) == 2] == sq
    assert [x for x in range(p) if pow(x, 4, p) == 2] == fourth
    assert pow(2, (p-1)//4, p) == sign % p
    # Check either local choice of sqrt(2) in K.
    assert all(pow(x, (p-1)//2, p) == sign % p for x in sq)
    print(p, sq, fourth, sign)
A = [[2**((j-i) % 7) for j in range(7)] for i in range(7)]
assert len({row.index(64) for row in A}) == 7
assert all(sum(row)-64 < 64 for row in A)
for col in zip(*A):
    assert sorted(col) == [1,2,4,8,16,32,64]
    d = list(col) + [-127]
    assert sum(d) == 0
    assert len({s*(d[i]+d[j]) for i, j in pairs for s in (-1, 1)}) == 56
print("56 weights, 126 roots, 938 nonzero differences")
print("coset multiplicities 12 16 12 16, 56 distinct labelled weights")
print("quartic residues 1 (233), -1 (929)")
```

The counts $126,756,56$ refer to **distinct vectors** at squared lengths $32,64,96$ respectively. In each prime row the final sign is the quadratic character of either square root of $2$ and therefore the value of $\epsilon$ on the indicated local Frobenius. The interpretation uses §5.3. No numerical class number is needed for the independence proof.

## Appendix B. Dependency ledger and published certificates

| Assertion | Inputs and scope |
|---|---|
| Theorem 1 and Corollary 2 | Existing connected subgroup and formal-character theory [7–9]. Section 2 proves the result directly using [1–2], highest weights and the normalizer. The Galois implication assumes semisimplicity, finite ramification and the stated Frobenius condition, then uses Chebotarev. |
| Tensor criterion | The split model and stabilizers come from [3–4]. One must check membership in the indicated tensor orbit and the component character. |
| Disconnected obstruction | Section 4 gives explicit matrices and a radical calculation. References [10–12] distinguish the existence and uniqueness questions. |
| Theorem 3 | Section 5 constructs the representation by class field theory [5], uses [6] for crystallinity and proves density by valuations. It asserts elementwise matching, with no simultaneous reduction assumed on decomposition groups. |
| Finite computations | The two Lean modules establish list and coordinate facts. Appendix A and the separate Python search are executable checks. The recognition, tensor and arithmetic proofs remain mathematical arguments. |

**Published version.** The [finite certificates](https://github.com/jawest/langlands-atg/blob/112d7f935db3af047fb80922eaaf7422d762e6b6/lean/reductive-reciprocity/E7_WEIGHTS.md) are pinned to [jawest/langlands-atg, commit 112d7f935db3af047fb80922eaaf7422d762e6b6](https://github.com/jawest/langlands-atg/commit/112d7f935db3af047fb80922eaaf7422d762e6b6), with [Lean 4.19.0](https://github.com/jawest/langlands-atg/blob/112d7f935db3af047fb80922eaaf7422d762e6b6/lean/reductive-reciprocity/lean-toolchain) and [Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b](https://github.com/jawest/langlands-atg/blob/112d7f935db3af047fb80922eaaf7422d762e6b6/lean/reductive-reciprocity/lake-manifest.json). From the root of a checkout at that revision with the pinned dependencies installed, run

~~~sh
cd lean/reductive-reciprocity
lake build ReductiveReciprocity.E7Roots
lake env lean TestE7Weights.lean
lake env lean TestE7RootsAudit.lean
python3 -I -B e7_weights.py
~~~

**Scope of Lean.** [E7Weights.lean](https://github.com/jawest/langlands-atg/blob/112d7f935db3af047fb80922eaaf7422d762e6b6/lean/reductive-reciprocity/ReductiveReciprocity/E7Weights.lean) proves length, distinctness, centering, squared norm $24$, antipodes, specified coordinate differences and additive exclusions for explicit comparison lists. [E7Roots.lean](https://github.com/jawest/langlands-atg/blob/112d7f935db3af047fb80922eaaf7422d762e6b6/lean/reductive-reciprocity/ReductiveReciprocity/E7Roots.lean) imports it. In the same fourfold scaling, `root_count`, `root_norm`, `distances`, `lower_bound`, `root_iff` and `minimal_iff` identify the $56+70$ distinct listed roots with the shortest nonzero differences, of squared norm $32$. The other six audited declarations prove the dot product constraints, exact coroot pairings in $\{-1,0,1\}$, involutive reflection action on this list of weights and a pairing-one string for every listed root.

The [weight audit](https://github.com/jawest/langlands-atg/blob/112d7f935db3af047fb80922eaaf7422d762e6b6/lean/reductive-reciprocity/TestE7Weights.lean) and [root audit](https://github.com/jawest/langlands-atg/blob/112d7f935db3af047fb80922eaaf7422d762e6b6/lean/reductive-reciprocity/TestE7RootsAudit.lean) inspect $16$ and $12$ declarations respectively. The pinned report records a successful build and audits using only subsets of the three standard Lean axioms `propext`, `Classical.choice` and `Quot.sound`. The [Python search](https://github.com/jawest/langlands-atg/blob/112d7f935db3af047fb80922eaaf7422d762e6b6/lean/reductive-reciprocity/e7_weights.py) enumerates $13$ candidate models, counting dual choices, under classification and Weyl dimension inputs in the irreducible rank-seven setting. Section 2 does not use that enumeration. In particular, the step placing an unknown group's roots and coroots in the common lattice uses the algebraic hypotheses of Theorem 1.

## References

1. R. M. Green, [*Representations of Lie Algebras Arising from Polytopes*](https://arxiv.org/pdf/0704.2254#page=15), Definition 4.1, Lemma 4.2 and Proposition 4.3(ii).
2. B. Conrad, [*Reductive Group Schemes*](https://math.stanford.edu/~conrad/papers/luminysga3smf.pdf#page=197), [Lemma 2.2.4](https://math.stanford.edu/~conrad/papers/luminysga3smf.pdf#page=64), [Remark 3.1.5](https://math.stanford.edu/~conrad/papers/luminysga3smf.pdf#page=83) and Theorems 6.1.16–17.
3. S. Krutelevich, [*Jordan Algebras, Exceptional Groups, and Higher Composition Laws*](https://arxiv.org/pdf/math/0411104#page=19), equation (34), Definition 17, Proposition 18 and Theorem 29.
4. T. A. Springer, [*Some Groups of Type $E_7$*](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/0E3167786F8EEF687C7E787D52D6C114/S0027763000026891a.pdf/div-class-title-some-groups-of-type-span-class-italic-e-span-class-sub-7-span-span-div.pdf#page=9), Nagoya Math. J. 182 (2006), 259–284, Corollary 2.6.
5. [*Algebraic Hecke Characters*](https://math.stanford.edu/~conrad/DarmonCM/2011Notes/algebraicHeckecharacters.pdf#page=10), Stanford complex multiplication seminar notes, pp. 5–11, especially p. 10, on algebraic Hecke characters and their $\ell$-adic avatars.
6. B. Conrad, [*Lifting Global Representations with Local Properties*](https://math.stanford.edu/~conrad/papers/locchar.pdf#page=35), Appendix B, Proposition B.4(i), p. 35.
7. J. Yu, [*On the Dimension Datum Problem and the Linear Dependence Problem*](https://arxiv.org/pdf/1303.0811v1#page=11), arXiv:1303.0811v1, Proposition 3.4, Remark 3.7 and [Proposition 4.4(3)](https://arxiv.org/pdf/1303.0811v1#page=19).
8. M. Larsen and R. Pink, [*Determining Representations from Invariant Dimensions*](https://doi.org/10.1007/BF01233432), Invent. Math. 102 (1990), 377–398, Theorem 4. The [authors' manuscript](https://people.math.ethz.ch/~pink/ftp/LP1.pdf#page=11) uses different numbering. See §3, pp. 11–13, especially the $126$ shortest vectors and case 7. For the published numbering see also [C.-Y. Hui and J. Yu, p. 3](https://arxiv.org/pdf/2612.07125#page=3).
9. C.-Y. Hui, [*On the Rationality of Certain Type A Galois Representations*](https://arxiv.org/pdf/1411.6280#page=14), proof of Corollary 3.9.
10. G. Chenevier, [*Subgroups of Spin(7) or SO(7) with Each Element Conjugate to Some Element of $G_2$, and Applications to Automorphic Forms*](https://arxiv.org/pdf/1606.02991#page=5), Theorems A and C and the question on p. 5.
11. M. Larsen, [*On the Conjugacy of Element-Conjugate Homomorphisms II*](https://doi.org/10.1093/qmath/47.1.73), Quart. J. Math. 47 (1996), 73–85, §3.
12. J. Yu, [*Acceptable Compact Lie Groups*](https://arxiv.org/pdf/1806.06316#page=2), Theorem 1.1.
