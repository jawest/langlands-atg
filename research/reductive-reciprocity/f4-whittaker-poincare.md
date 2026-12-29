# A Whittaker kernel and a sharp Poincaré obstruction for split \(F_4\)

## Abstract

We construct a spherical Whittaker kernel for the proposed transfer from two level-one modular forms to split \(F_4/\mathbf Q\) through the principal \(\mathrm{SL}_2\) in \(\mathrm{Sp}_6\) and a second \(\mathrm{SL}_2\). The kernel realizes the prescribed local Satake classes, generic equivariance and degree-26 Euler factors.

For a natural height regulator \(z\), the associated adelic Whittaker seed belongs to \(L^2\) precisely when \(\Re z>1/16\). Its ordinary Poincaré series converges absolutely at every evaluation point precisely when \(\Re z>9/8\). Both thresholds include divergence at the boundary. The desired spherical Hecke action occurs at \(z=0\).

We also prove a universal zero-damping obstruction for arbitrary semisimple good-place Satake classes, allowing nonzero continuous exceptional data at finitely many places. The corresponding universal divergence bounds are sharp, as witnessed by an explicit local sequence of order thirteen.

Finally, we prove an unconditional finite interpolation theorem for global Whittaker coefficients. These results establish local compatibility and delimit the ordinary Poincaré construction. The existence of a globally generic cuspidal representation with the proposed parameters remains open.

---

## 1. Groups, parameters and normalizations

Let \(G\) be the split group of type \(F_4\) over \(\mathbf Q\), with a fixed split Chevalley model, Borel subgroup \(B=TU\) and maximal unipotent subgroup \(U\). Let

\[
A=\mathrm{PGL}_2\times\mathrm{PGL}_2
\]

with maximal unipotent subgroup \(N\).

Write \(\mathbf A\) and \(\mathbf A_f\) for the adeles and finite adeles of \(\mathbf Q\). Fix nondegenerate unitary characters

\[
\psi_G:U(\mathbf Q)\backslash U(\mathbf A)\longrightarrow\mathbf C^\times,
\qquad
\psi_A:N(\mathbf Q)\backslash N(\mathbf A)\longrightarrow\mathbf C^\times
\]

whose finite components have conductor \(\mathbf Z_p\) on every simple root subgroup. Thus each simple-root character is trivial on \(\mathbf Z_p\) and nontrivial on \(p^{-1}\mathbf Z_p\).

Put

\[
K_p=G(\mathbf Z_p),\qquad
K_f=\prod_p K_p.
\]

Normalize local Haar measures by

\[
\operatorname{vol}(K_p)=
\operatorname{vol}(U(\mathbf Z_p))=1
\]

and use the analogous normalization for \(A\) and \(N\). Choose the archimedean unipotent measure so that

\[
\operatorname{vol}\bigl(U(\mathbf Q)\backslash U(\mathbf A)\bigr)=1.
\]

### 1.1. The proposed parameters

Consider the normalized level-one cuspidal eigenforms

\[
f_1=\Delta,\qquad f_2=E_4\Delta,
\]

of weights \(12\) and \(16\), respectively.

Write \(c_{1,p},c_{2,p}\in\mathrm{SU}_2\) for their unitarily normalized Satake classes. Their temperedness follows from [Deligne, Théorème 8.2](https://www.numdam.org/item/PMIHES_1974__43__273_0.pdf#page=31).

The dual group \(\widehat G\) is the complex group of type \(F_4\). Consider the homomorphism

\[
j:\mathrm{SL}_2(\mathbf C)^2
\xrightarrow{(\operatorname{Sym}^5,\mathrm{id})}
\mathrm{Sp}_6(\mathbf C)\times\mathrm{SL}_2(\mathbf C)
\longrightarrow\widehat G.
\]

The second arrow factors through the quotient by the diagonal central subgroup \(\Delta\mu_2\). The first factor acts through the principal \(\mathrm{SL}_2\) of \(\mathrm{Sp}_6\).

The kernel of \(j\) is precisely \(\Delta\mu_2\). Indeed, the standard six-dimensional representation of the principal factor is \(\operatorname{Sym}^5\), which is faithful and sends \(-I_2\) to \(-I_6\).

Define

\[
t_p=j(c_{1,p},c_{2,p}).
\]

These classes constitute the proposed unramified local data.

### 1.2. The height function

We identify the dominant cocharacters of \(G\) with the dominant weights of \(\widehat G\). Write

\[
\lambda=\sum_{i=1}^4m_i\omega_i,\qquad m_i\ge0.
\]

Define

\[
h(\lambda)=\langle\rho_G,\lambda\rangle,
\]

where \(\rho_G\) is the half-sum of the positive roots of \(G\).

In dual Bourbaki numbering, the simple roots of \(\widehat G\) are

\[
e_2-e_3,\qquad
e_3-e_4,\qquad
e_4,\qquad
\frac{e_1-e_2-e_3-e_4}{2}.
\]

The fundamental weights are

\[
\begin{aligned}
\omega_1&=(1,1,0,0),\\
\omega_2&=(2,1,1,0),\\
\omega_3&=(3,1,1,1)/2,\\
\omega_4&=(1,0,0,0).
\end{aligned}
\]

The half-sum of positive coroots of \(\widehat G\) is

\[
\rho^\vee_{\widehat G}=(8,3,2,1).
\]

It follows that

\[
\boxed{
h(\lambda)=11m_1+21m_2+15m_3+8m_4.
}
\tag{1}
\]

In particular, the minimum positive height is eight, attained uniquely at \(\omega_4\).

Write \(V_\lambda\) for the irreducible representation of \(\widehat G\) with highest weight \(\lambda\), and \(\chi_\lambda\) for its character. The representation \(V_{\omega_4}\) has dimension \(26\).

---

## 2. The spherical Whittaker kernel

### 2.1. The normalized basis

For a finite prime \(p\), put

\[
a_\lambda=\lambda(p)\in T(\mathbf Q_p).
\]

Our choice of uniformizer and positive roots gives

\[
\delta_B(a_\lambda)
=
\prod_{\alpha>0}|\alpha(a_\lambda)|_p
=
p^{-2h(\lambda)}.
\tag{2}
\]

Define \(e^G_{\lambda,p}\) to have support

\[
U(\mathbf Q_p)a_\lambda K_p
\]

and values

\[
e^G_{\lambda,p}(ua_\lambda k)
=
\psi_{G,p}(u)p^{-h(\lambda)}.
\tag{3}
\]

This definition is well-defined. Dominance gives

\[
\begin{aligned}
U(\mathbf Q_p)\cap a_\lambda K_pa_\lambda^{-1}
&=a_\lambda U(\mathbf Z_p)a_\lambda^{-1}\\
&\subseteq U(\mathbf Z_p),
\end{aligned}
\]

on which \(\psi_{G,p}\) is trivial.

Conversely, a negative simple-root pairing introduces a simple-root subgroup on which the character is nontrivial into the stabilizer. Every right-\(K_p\)-invariant Whittaker function therefore vanishes on the corresponding nondominant Iwasawa cell.

The quotient volume of a dominant cell is

\[
\operatorname{vol}\bigl(
U(\mathbf Q_p)\backslash U(\mathbf Q_p)a_\lambda K_p
\bigr)
=p^{2h(\lambda)}.
\tag{4}
\]

Indeed, the stabilizer in \(U(\mathbf Q_p)\) has volume \(\delta_B(a_\lambda)\).

Consequently the functions \(e^G_{\lambda,p}\) form an orthonormal basis of the right-\(K_p\)-invariant Whittaker \(L^2\)-space

\[
L^2(U(\mathbf Q_p)\backslash G(\mathbf Q_p),\psi_{G,p})^{K_p}.
\]

Use the analogous basis \(e^A_{a,b,p}\), indexed by \(a,b\ge0\), for the two source factors.

### 2.2. The spherical Hecke module

We first record the precise local uniqueness statement used below.

**Lemma 2.1.** Let \(t\) be any semisimple conjugacy class in \(\widehat G\). The space of right-\(K_p\)-invariant Whittaker functions with spherical Hecke eigencharacter given by \(t\) is one-dimensional. Its element normalized by \(W_t(1)=1\) satisfies

\[
W_t(ua_\lambda k)
=
\psi_{G,p}(u)p^{-h(\lambda)}\chi_\lambda(t).
\tag{5}
\]

**Proof.** Let \(\mathcal H_p\) denote the spherical Hecke algebra and \(A_\lambda\in\mathcal H_p\) the element whose normalized Satake transform is \(\chi_\lambda\).

Use the compactly supported Whittaker module for the inverse character \(\overline{\psi}_{G,p}\), equipped with the right convolution action

\[
(\phi*f)(x)=\int_{G(\mathbf Q_p)}\phi(xy^{-1})f(y)\,dy.
\]

The twisted Satake isomorphism of [Gurevich, Theorem 5.1 and Corollary 5.2](https://arxiv.org/pdf/1307.7510#page=6) identifies this module with a free rank-one spherical Hecke module.

For the conductor convention, put

\[
d=\rho_G^\vee,\qquad a=d(p).
\]

The map

\[
\phi(g)\longmapsto
\delta_B(a)^{1/2}\phi(a^{-1}g)
\]

translates our compact module to the conductor-one convention of that reference, with character

\[
u\longmapsto\overline{\psi}_{G,p}(a^{-1}ua).
\]

It sends the basis indexed by \(\lambda\) to the shifted basis indexed by \(\lambda+d\). Translating the module identity back, with the Haar normalization above, gives

\[
e_{\lambda,\overline\psi}
=
e_{0,\overline\psi}*A_\lambda.
\tag{6}
\]

Pair a spherical Whittaker eigenfunction \(W\) bilinearly with this inverse-character module. Equations (3), (4) and (6) yield

\[
\begin{aligned}
p^{h(\lambda)}W(a_\lambda)
&=\int_{U(\mathbf Q_p)\backslash G(\mathbf Q_p)}
W(g)e_{\lambda,\overline\psi}(g)\,dg\\
&=\chi_\lambda(t)W(1).
\end{aligned}
\]

This proves uniqueness. Conversely, evaluation at the Satake class \(t\) defines an eigenfunctional on the free rank-one module. Its values on the basis give the function in (5), proving existence. \(\square\)

For the tempered classes under consideration, (5) is also the normalized [Casselman–Shalika formula, Theorem 5.4](https://www.numdam.org/article/CM_1980__41_2_207_0.pdf#page=22), after dividing by the nonzero spherical Whittaker value at the identity.

The module argument establishes the assertion for singular semisimple classes as well. It concerns eigenfunctions in the full Whittaker function space. The genericity of an irreducible spherical quotient is a separate representation-theoretic question.

### 2.3. Construction of the kernel

Write the algebraic branching decomposition as

\[
V_\lambda\circ j
=
\bigoplus_{a,b\ge0}
b^\lambda_{ab}\,
\operatorname{Sym}^a\boxtimes\operatorname{Sym}^b.
\tag{7}
\]

For \(z\in\mathbf C\), define

\[
\boxed{
\mathcal K_{p,z}(g,x)=
\sum_{\lambda,a,b}
p^{-zh(\lambda)}
b^\lambda_{ab}\,
e^G_{\lambda,p}(g)
\overline{e^A_{a,b,p}(x)}.
}
\tag{8}
\]

For each fixed \(g\), at most one dominant label \(\lambda\) contributes. Its branching decomposition is finite. Consequently the kernel is pointwise defined and has compact support modulo \(N(\mathbf Q_p)\) in its second variable for fixed \(g\).

It satisfies the required generic equivariance

\[
\mathcal K_{p,z}(ug,nx)
=
\psi_{G,p}(u)\overline{\psi_{A,p}(n)}
\mathcal K_{p,z}(g,x).
\]

Let \(W^A_p\) be the product of the two normalized spherical Whittaker functions attached to \(f_1,f_2\). Set

\[
W_{p,z}(g)=
\int_{N(\mathbf Q_p)\backslash A(\mathbf Q_p)}
\mathcal K_{p,z}(g,x)W^A_p(x)\,dx.
\]

The source Casselman–Shalika formulas and orthonormality give

\[
\begin{aligned}
W_{p,z}(ua_\lambda k)
&=\psi_{G,p}(u)p^{-(1+z)h(\lambda)}
\sum_{a,b}b^\lambda_{ab}
\chi_{\operatorname{Sym}^a}(c_{1,p})
\chi_{\operatorname{Sym}^b}(c_{2,p})\\
&=\boxed{
\psi_{G,p}(u)p^{-(1+z)h(\lambda)}\chi_\lambda(t_p).
}
\end{aligned}
\tag{9}
\]

In particular,

\[
W_{p,z}(1)=1.
\]

At \(z=0\), Lemma 2.1 identifies this function with the desired normalized spherical Hecke eigenfunction.

### 2.4. The operator-theoretic qualification

The pointwise kernel at \(z=0\) does not define a bounded operator between the two spherical Whittaker \(L^2\)-spaces.

Indeed, the image of the source basis vector \(e^A_{0,0,p}\) would have target coefficients

\[
b^\lambda_{00}
=
\dim V_\lambda^{j(\mathrm{SU}_2^2)}.
\]

Let \(F_4^c\) be a compact real form of \(\widehat G\) containing \(j(\mathrm{SU}_2^2)\). By Peter–Weyl, infinitely many of these dimensions are positive, since the compact homogeneous space

\[
F_4^c/j(\mathrm{SU}_2^2)
\]

has positive dimension. Hence

\[
\sum_{\lambda}(b^\lambda_{00})^2=\infty.
\]

For comparison, if \(\Re z>0\), then

\[
\sum_{\lambda,a,b}
p^{-2\Re(z)h(\lambda)}(b^\lambda_{ab})^2
\le
\sum_\lambda
p^{-2\Re(z)h(\lambda)}(\dim V_\lambda)^2
<\infty.
\]

The final inequality follows from the Weyl dimension formula. Thus the local kernel is Hilbert–Schmidt in this half-plane.

The undamped construction will be used pointwise and coefficientwise.

---

## 3. The degree-26 Euler factors

The restriction of the minimal representation of \(\widehat G\) to \(j\) is

\[
\boxed{
V_{26}|_j
=
\operatorname{Sym}^8\boxtimes1
\oplus
\operatorname{Sym}^4\boxtimes1
\oplus
\operatorname{Sym}^5\boxtimes\operatorname{Std}.
}
\tag{10}
\]

See [Shan, §§4.7.3 and 4.7.10](https://arxiv.org/pdf/2407.05859v2#page=52).

One can also obtain (10) by restricting first to \(\mathrm{Sp}_6\times\mathrm{SL}_2\). The representation decomposes as

\[
(\wedge^2_0\mathbf6\boxtimes\mathbf1)
\oplus(\mathbf6\boxtimes\mathbf2),
\]

where the subscript indicates removal of the symplectic line. The principal embedding identifies \(\mathbf6\) with \(\operatorname{Sym}^5\), and Clebsch–Gordan gives

\[
\wedge^2\operatorname{Sym}^5
=
\operatorname{Sym}^8
\oplus\operatorname{Sym}^4
\oplus\mathbf1.
\]

The dimensions in (10) are \(9+5+12=26\).

For each \(n\ge0\), let

\[
m_{n,\lambda}
=
[\operatorname{Sym}^n V_{26}:V_\lambda].
\]

Consider the formal inverse-character Whittaker test

\[
\Phi_{p,X}
=
\sum_{n\ge0}X^n
\sum_{\lambda}m_{n,\lambda}e_{\lambda,\overline\psi}.
\]

Each coefficient is a finite sum. Pairing coefficientwise with \(W_{p,0}\) gives

\[
\begin{aligned}
\langle W_{p,0},\Phi_{p,X}\rangle
&=\sum_{n\ge0}X^n
\chi_{\operatorname{Sym}^n V_{26}}(t_p)\\
&=\det(1-XV_{26}(t_p))^{-1}.
\end{aligned}
\]

By (10), this is exactly

\[
\boxed{
\begin{aligned}
L_p(X,V_{26},t_p)
&=L_p(X,\operatorname{Sym}^8 f_1)\\
&\quad\cdot L_p(X,\operatorname{Sym}^4 f_1)\\
&\quad\cdot L_p(X,\operatorname{Sym}^5 f_1\times f_2).
\end{aligned}
}
\tag{11}
\]

All factors use unitary Satake normalization. The eigenvalues of \(V_{26}(t_p)\) have absolute value one. Accordingly,

\[
\prod_p \det(1-p^{-s}V_{26}(t_p))^{-1}
\]

converges absolutely to a nonzero value for \(\Re s>1\).

Equation (11) is an identity of local Euler factors. The arithmetic sequence \((t_p)_p\) has been constructed from two automorphic source representations. This construction alone supplies no automorphic representation of \(G(\mathbf A)\) realizing the target sequence.

---

## 4. The adelic seed and its sharp \(L^2\) threshold

Choose any nonzero function

\[
F_\infty\in
C_c^\infty(U(\mathbf R)\backslash G(\mathbf R),\psi_{G,\infty}),
\]

where compact support is understood modulo \(U(\mathbf R)\).

For \(z\in\mathbf C\), write \(\sigma=\Re z\) and set

\[
F_z(g)=F_\infty(g_\infty)\prod_p W_{p,z}(g_p).
\tag{12}
\]

This product is pointwise defined because \(W_{p,z}\) is identically one on \(K_p\).

### 4.1. A positive-density character estimate

For \(a\ge0\), put

\[
C_a(\theta)=
\frac{\sin((a+1)\theta)}{\sin\theta},
\]

using the continuous extension at the endpoints. This is the character of \(\operatorname{Sym}^a\) on the \(\mathrm{SU}_2\) class with angle \(\theta\).

Let \(\theta_{i,p}\) be the angle of \(c_{i,p}\). Equation (10) gives

\[
\chi_{26}(t_p)
=
C_8(\theta_{1,p})+
C_4(\theta_{1,p})+
C_5(\theta_{1,p})C_1(\theta_{2,p}).
\tag{13}
\]

At \(\theta_1=\pi/2\),

\[
C_8(\pi/2)=1,\qquad
C_4(\pi/2)=1,\qquad
C_5(\pi/2)=0.
\]

Thus the right-hand side of (13) equals two for every \(\theta_2\in[0,\pi]\). By continuity on the compact angle square, there is a closed interval \(I\) of positive length about \(\pi/2\) such that

\[
|\chi_{26}(t_p)|>1
\quad\text{whenever}\quad
\theta_{1,p}\in I.
\tag{14}
\]

The form \(\Delta\) is non-CM. By [Thorner, Theorem 1.1](https://arxiv.org/pdf/2002.10450#page=1), the set

\[
\mathcal P=\{p:\theta_{1,p}\in I\}
\]

has positive natural density among the primes. In particular,

\[
\sum_{p\in\mathcal P}\frac1p=\infty.
\tag{15}
\]

Only the Sato–Tate theorem for the first form is needed here.

### 4.2. The norm calculation

**Theorem 4.1.** The seed \(F_z\) belongs to

\[
L^2(U(\mathbf A)\backslash G(\mathbf A),\psi_G)
\]

if and only if

\[
\boxed{\Re z>\frac1{16}.}
\]

**Proof.** The local orthonormal basis and (9) give

\[
\|F_z\|^2
=
\|F_\infty\|^2
\prod_p
\sum_{\lambda\ge0}
|\chi_\lambda(t_p)|^2p^{-2\sigma h(\lambda)}.
\tag{16}
\]

This identity holds with extended nonnegative values by exhaustion over finite sets of primes.

Since \(t_p\) belongs to a compact form,

\[
|\chi_\lambda(t_p)|\le\dim V_\lambda.
\]

The Weyl dimension formula bounds \(\dim V_\lambda\) by a polynomial in the four dominant coordinates \(m_i\). Since the minimum positive height is eight, for fixed \(\sigma>0\),

\[
\sum_{\lambda\ne0}
(\dim V_\lambda)^2p^{-2\sigma h(\lambda)}
\ll_\sigma p^{-16\sigma}.
\]

The product in (16) therefore converges when \(16\sigma>1\).

For \(p\in\mathcal P\), the \(\omega_4\)-term alone gives

\[
\sum_{\lambda\ge0}
|\chi_\lambda(t_p)|^2p^{-2\sigma h(\lambda)}
\ge 1+p^{-16\sigma}.
\]

By (15), the product diverges whenever \(16\sigma\le1\). This includes equality. \(\square\)

This threshold concerns the unsummed seed. Its proof uses no rational-point count or equidistribution of Hecke points.

---

## 5. The ordinary Poincaré series

Define formally

\[
P_z(g)=
\sum_{\gamma\in U(\mathbf Q)\backslash G(\mathbf Q)}
F_z(\gamma g).
\tag{17}
\]

The summand is independent of the chosen representative because the global Whittaker character is trivial on \(U(\mathbf Q)\).

**Theorem 5.1.** For every \(g\in G(\mathbf A)\),

\[
\boxed{
\sum_{\gamma\in U(\mathbf Q)\backslash G(\mathbf Q)}
|F_z(\gamma g)|<\infty
\quad\Longleftrightarrow\quad
\Re z>\frac98.
}
\tag{18}
\]

Convergence in this half-plane is locally uniform in \(g\) and \(z\).

### 5.1. The upper bound

For each dominant label \(\lambda\), define

\[
D_{\lambda,p}
=
U(\mathbf Z_p)a_\lambda K_p.
\]

This set contains exactly

\[
\begin{aligned}
[U(\mathbf Z_p):a_\lambda U(\mathbf Z_p)a_\lambda^{-1}]
&=\prod_{\alpha>0}p^{\langle\alpha,\lambda\rangle}\\
&=p^{2h(\lambda)}
\end{aligned}
\tag{19}
\]

distinct cosets of the form \(xK_p\).

Fix a tuple of dominant finite labels \((\lambda_p)_p\), with \(\lambda_p=0\) almost everywhere. Consider the rational unipotent orbits contributing to (17) with these labels.

Strong approximation for the split unipotent group \(U\) allows a representative \(\gamma\) of each such orbit to be chosen with

\[
\gamma_f g_f\in\prod_p D_{\lambda_p,p}.
\]

The remaining integral unipotent translations preserve these finite conditions. Since \(U(\mathbf Z)\backslash U(\mathbf R)\) is compact and \(F_\infty\) has compact support modulo \(U(\mathbf R)\), the representative can also be chosen with

\[
\gamma_\infty g_\infty\in C
\]

for a fixed compact \(C\subset G(\mathbf R)\).

There is a uniform bound on the number of rational elements satisfying these archimedean conditions in any one finite coset \(xK_f\). Indeed, if \(\gamma_1,\gamma_2\) satisfy them, then

\[
\gamma_1^{-1}\gamma_2
\in
G(\mathbf Q)\cap
\left(
g_\infty C^{-1}Cg_\infty^{-1}
\times
g_fK_fg_f^{-1}
\right).
\tag{20}
\]

The right-hand side is finite by adelic discreteness. It is independent of \(x\). For \(g\) in a compact set, the sets on the right of (20) lie in a single compact adelic set.

Equations (9) and (19) consequently give

\[
\begin{aligned}
\sum_\gamma|F_z(\gamma g)|
&\ll_g
\prod_p
\sum_{\lambda\ge0}
p^{2h(\lambda)}
p^{-(1+\sigma)h(\lambda)}
|\chi_\lambda(t_p)|\\
&\le
C_g\prod_p
\sum_{\lambda\ge0}
(\dim V_\lambda)p^{(1-\sigma)h(\lambda)}.
\end{aligned}
\tag{21}
\]

For \(\sigma>1\), polynomial dimension growth gives

\[
\sum_{\lambda\ne0}
(\dim V_\lambda)p^{(1-\sigma)h(\lambda)}
\ll_\sigma p^{-8(\sigma-1)}.
\]

Thus (21) converges when

\[
8(\sigma-1)>1.
\]

The estimates are uniform for \(g\) in compact sets and \(\sigma\) bounded below by any fixed number greater than \(9/8\). The rational representatives for each fixed tuple can also be confined to a common compact adelic set as \(g\) varies over a compact set. This proves local uniform convergence in the claimed half-plane.

### 5.2. An \(S\)-arithmetic counting lemma

We prove the lower estimate in a form that permits finitely many exceptional places.

Let \(S\) be a finite set of places containing infinity. Write

\[
G_S=\prod_{v\in S}G(\mathbf Q_v),\qquad
K^S=\prod_{v\notin S}K_v,
\]

and define

\[
\Gamma_S
=
\{\gamma\in G(\mathbf Q):\gamma^S\in K^S\}
=
G(\mathbf Z[S_f^{-1}]),
\]

where \(S_f=S\setminus\{\infty\}\).

Fix \(g\in G(\mathbf A)\) with \(g^S\in K^S\). This condition can always be achieved by enlarging \(S\).

**Lemma 5.2.** Let \(C\subset G_S\) be a compact neighborhood with nonempty interior satisfying

\[
CC^{-1}\cap U(\mathbf Z[S_f^{-1}])=\{1\}.
\tag{22}
\]

Fix a nonzero dominant cocharacter \(\lambda\). For all sufficiently large \(p\notin S\), there are

\[
\gg_{C,g,S,\lambda}p^{2h(\lambda)}
\]

distinct classes in \(U(\mathbf Q)\backslash G(\mathbf Q)\) admitting representatives \(\gamma\) such that

\[
\begin{aligned}
\gamma_Sg_S&\in C,\\
\gamma_pg_p&\in D_{\lambda,p},\\
\gamma_vg_v&\in K_v
\qquad(v\notin S\cup\{p\}).
\end{aligned}
\tag{23}
\]

The estimate is uniform when \(\lambda\) ranges over a fixed finite set of nonzero dominant cocharacters.

**Proof.**

**The rational Hecke degree.** Let \(a=\lambda(p)\in G(\mathbf Q)\), viewed as a rational torus element. It is integral at every finite prime other than \(p\).

The split group \(G\) is connected, simply connected and absolutely almost simple. Moreover, \(G_S\) is noncompact. Strong approximation away from \(S\) therefore applies, as in [Rapinchuk, Theorem 2.3](https://arxiv.org/pdf/1207.4425#page=12).

In particular, \(\Gamma_S\) is dense in \(K^S\) under the outside-\(S\) projection. Hence

\[
\begin{aligned}
\deg_{\Gamma_S}(a)
&=\#(\Gamma_S\backslash\Gamma_Sa\Gamma_S)\\
&=[\Gamma_S:\Gamma_S\cap a^{-1}\Gamma_Sa]\\
&=[K_p:K_p\cap a^{-1}K_pa]\\
&=[K_p:K_p\cap aK_pa^{-1}].
\end{aligned}
\tag{24}
\]

The last equality follows from unimodularity.

**The local degree estimate.** We claim that

\[
\deg_{\Gamma_S}(a)
=
p^{2h(\lambda)}(1+O_\lambda(p^{-1})).
\tag{25}
\]

For the upper estimate, let \(P_\lambda^\pm\) be the opposite parabolic subgroups defined by the nonnegative and nonpositive \(\lambda\)-weights. Put

\[
H=K_p\cap aK_pa^{-1},
\qquad
J=\operatorname{red}^{-1}(P_\lambda^-(\mathbf F_p)),
\]

and

\[
V=R_u(P_\lambda^+),\qquad d=\dim V.
\]

Bruhat decomposition of the flag variety gives

\[
[K_p:J]=p^d(1+O_\lambda(p^{-1})).
\]

The big-cell decomposition gives

\[
J=V(p\mathbf Z_p)P_\lambda^-(\mathbf Z_p),
\]

where \(V(p\mathbf Z_p)\) denotes the kernel of reduction on \(V(\mathbf Z_p)\).

The subgroups \(P_\lambda^-(\mathbf Z_p)\) and \(aV(\mathbf Z_p)a^{-1}\) both lie in \(J\cap H\). Hence

\[
\begin{aligned}
[K_p:H]
&\le [K_p:J][J:J\cap H]\\
&\le [K_p:J]
[V(p\mathbf Z_p):aV(\mathbf Z_p)a^{-1}]\\
&=p^d(1+O_\lambda(p^{-1}))
p^{2h(\lambda)-d}.
\end{aligned}
\]

For the lower estimate, \(D_{\lambda,p}\subseteq K_paK_p\) already contains \(p^{2h(\lambda)}\) cosets \(xK_p\) by (19). This proves (25).

For \(\lambda=\omega_4\), the positive roots with nonzero pairing consist of fourteen roots of depth one and one root of depth two. Thus \(d=15\) and \(2h(\omega_4)=16\).

**Equidistribution at the fixed evaluation point.** We use [Gorodnik–Maucourant–Oh, §3.7, Corollary 3.31 and the immediately following limit, p. 405](https://numdam.org/item/10.24033/asens.2071.pdf#page=22), numbered [Corollary 3.29 in the preprint](https://arxiv.org/pdf/math/0601127#page=23).

For a connected, simply connected, almost \(\mathbf Q\)-simple group with \(G_S\) noncompact and an \(S\)-congruence subgroup \(\Gamma_S\), that limit states that, whenever \(\deg_{\Gamma_S}(a_i)\to\infty\),

\[
\lim_{i\to\infty}
\frac{1}{\deg_{\Gamma_S}(a_i)}
\sum_{x\in\Gamma_Sa_i\Gamma_S}\Phi(x)
=
\frac{1}{\operatorname{vol}(\Gamma_S\backslash G_S)}
\int_{G_S}\Phi(y)\,dy
\tag{26}
\]

for every \(\Phi\in C_c(G_S)\).

The sum in (26) ranges over all rational elements of the double coset. The denominator is its Hecke degree.

Choose a nonnegative, nonzero continuous bump \(\phi\le1\) supported inside \(C\), and apply (26) to the fixed function

\[
\Phi(x)=\phi(xg_S).
\]

The integral is positive. Equations (25) and (26) supply

\[
\gg_{C,g,S,\lambda}p^{2h(\lambda)}
\]

rational elements of \(\Gamma_Sa\Gamma_S\) satisfying \(\gamma_Sg_S\in C\).

At every finite place outside \(S\cup\{p\}\), these elements satisfy the required integrality condition. At \(p\), they satisfy \(\gamma_pg_p\in K_paK_p\).

**Discarding the unwanted cosets.** The complement of \(D_{\lambda,p}\) in \(K_paK_p\) contains only

\[
O_\lambda(p^{2h(\lambda)-1})
\]

cosets \(xK_p\), by (19) and (25).

For any one such coset, two rational elements counted above satisfy

\[
\gamma_1^{-1}\gamma_2
\in
\Gamma_S\cap g_SC^{-1}Cg_S^{-1}.
\tag{27}
\]

The right-hand side is finite by discreteness of \(\Gamma_S\) in \(G_S\). Its cardinality is independent of \(p\), \(\lambda\) and the coset.

Discarding the unwanted cosets therefore removes only \(O_{C,g,S,\lambda}(p^{2h(\lambda)-1})\) rational elements.

**Passing to unipotent orbits.** Suppose two retained elements satisfy \(\gamma_2=u\gamma_1\) for some \(u\in U(\mathbf Q)\). At \(p\), membership of both elements in \(D_{\lambda,p}\), together with the stabilizer calculation preceding (4), implies

\[
u_p\in U(\mathbf Z_p).
\]

At every other finite place outside \(S\), integrality gives the same conclusion. Thus

\[
u\in U(\mathbf Z[S_f^{-1}]).
\]

At the places in \(S\),

\[
u_S=(\gamma_2g)_S(\gamma_1g)_S^{-1}\in CC^{-1}.
\]

Condition (22) forces \(u=1\). Hence the retained rational elements represent distinct unipotent orbits.

All estimates can be made uniform over finitely many \(\lambda\) by taking the minimum of their positive lower constants and the maximum of their exceptional bounds. \(\square\)

### 5.3. The lower bound for the two-form candidate

Fix \(g\in G(\mathbf A)\) and \(z\in\mathbf C\). Choose a finite \(S\) containing infinity and all places where \(g_v\notin K_v\).

Absorb the corresponding finite seed factors into

\[
H_{S,z}(x_S)=
F_\infty(x_\infty)
\prod_{v\in S_f}W_{v,z}(x_v).
\]

This is continuous and nonzero, since \(F_\infty\ne0\) and all finite factors are normalized at the identity.

The subgroup \(U(\mathbf Z[S_f^{-1}])\) is discrete in \(U(\mathbf Q_S)\). We can therefore choose a small compact neighborhood \(C\subset G_S\) with nonempty interior such that

\[
|H_{S,z}|\ge c>0\quad\text{on }C,
\qquad
CC^{-1}\cap U(\mathbf Z[S_f^{-1}])=\{1\}.
\]

Apply Lemma 5.2 with \(\lambda=\omega_4\). For every sufficiently large \(p\notin S\), its retained orbits contribute at least

\[
\begin{aligned}
c_g\,p^{16}p^{-8(1+\sigma)}
|\chi_{26}(t_p)|
&=
\boxed{
c_g\,p^{8(1-\sigma)}|\chi_{26}(t_p)|
}
\end{aligned}
\tag{28}
\]

to the absolute Poincaré sum, with a positive constant depending on the fixed data.

The orbits obtained for distinct primes are disjoint, since their outside-\(S\) Iwasawa labels differ.

Restrict now to the positive-density set \(\mathcal P\) from (14). The resulting lower bound is

\[
\sum_\gamma|F_z(\gamma g)|
\gg_{g,z}
\sum_{\substack{p\in\mathcal P\\ p\notin S}}
p^{8(1-\sigma)}.
\]

By (15), the right-hand side diverges for

\[
8(1-\sigma)\ge-1,
\]

or equivalently \(\sigma\le9/8\).

Combined with §5.1, this proves Theorem 5.1. \(\square\)

---

## 6. A universal spherical eigen-seed obstruction

The zero-damping obstruction is substantially more general than the preceding modular-form calculation.

### 6.1. A uniform character estimate

For the minimal representation \(V_{26}\) of \(\widehat G\), one has

\[
\begin{aligned}
\operatorname{Sym}^2V_{26}
&\simeq\mathbf1\oplus V_{26}\oplus V_{324},\\
\wedge^2V_{26}
&\simeq V_{52}\oplus V_{273}.
\end{aligned}
\tag{29}
\]

The relevant highest weights, dimensions and heights are

| Highest weight | Dimension | Height |
|---|---:|---:|
| \(\omega_4\) | 26 | 8 |
| \(\omega_1\) | 52 | 11 |
| \(\omega_3\) | 273 | 15 |
| \(2\omega_4\) | 324 | 16 |

For completeness, the tensor-square calculation follows directly from the Weyl character formula. The weights of \(V_{26}\) are the 24 short roots of \(F_4\) and the zero weight with multiplicity two. Write

\[
\widehat\rho=(11,5,3,1)/2
\]

and let \(\mathcal A_\eta\) denote the alternating Weyl sum of \(e^\eta\). Multiplying \(\mathcal A_{\widehat\rho+\omega_4}\) by \(\chi_{26}\), the nonsingular contributions arise from the weights

\[
0\text{ twice},\quad
e_1,\quad -e_1,\quad e_2,\quad -e_4,\quad
\tfrac12(e_1+e_2+e_3+e_4).
\]

After Weyl straightening and division by \(\mathcal A_{\widehat\rho}\), these contribute respectively

\[
2\chi_{26},\quad
\chi_{324},\quad
1,\quad
\chi_{52},\quad
-\chi_{26},\quad
\chi_{273}.
\]

Thus

\[
\chi_{26}(t)^2
=
1+\chi_{26}(t)+\chi_{52}(t)
+\chi_{273}(t)+\chi_{324}(t).
\tag{30}
\]

The Cartan square \(V_{324}\) belongs to the symmetric square. The dimensions then yield (29).

**Lemma 6.1.** For every semisimple \(t\in\widehat G\),

\[
\boxed{
\max_{d\in\{26,52,273,324\}}|\chi_d(t)|
\ge\sqrt5-2.
}
\tag{31}
\]

**Proof.** Put \(M=\max_d|\chi_d(t)|\) over the four displayed dimensions. Rearranging (30) and applying the triangle inequality gives

\[
1\le M^2+4M.
\]

Solving the quadratic inequality proves the claim. \(\square\)

### 6.2. Arbitrary exceptional data

Let \(S\) be any finite set containing infinity. For every \(p\notin S\), choose an arbitrary semisimple class \(t_p\in\widehat G\).

Consider a nonzero continuous Whittaker function \(F\) on \(G(\mathbf A)\) satisfying the following conditions.

1. It transforms on the left by \(\psi_G\).
2. It is right-\(K^S\)-invariant.
3. At every \(p\notin S\), it is a simultaneous spherical Hecke eigenfunction with eigencharacter \(t_p\).

No initial factorization assumption is necessary.

Fixing all other variables and applying Lemma 2.1 in one good variable gives

\[
F(\ldots,x_p,\ldots)
=
W_{t_p}(x_p)F(\ldots,1,\ldots).
\]

Only finitely many outside-\(S\) entries of an adele are nonintegral. Iterating the identity therefore yields

\[
F(g)=H_S(g_S)\prod_{p\notin S}W_{t_p}(g_p)
\tag{32}
\]

for a nonzero continuous exceptional factor \(H_S\).

**Theorem 6.2.** Every function \(F\) satisfying these conditions has

\[
\boxed{
\sum_{\gamma\in U(\mathbf Q)\backslash G(\mathbf Q)}
|F(\gamma g)|=\infty
}
\]

at every \(g\in G(\mathbf A)\).

**Proof.** Fix \(g\), enlarging \(S\) if necessary so that \(g^S\in K^S\). The resulting exceptional factor remains continuous and nonzero.

Choose a compact neighborhood \(C\subset G_S\) on which the absolute value of the exceptional factor is bounded below by a positive constant and which satisfies (22).

For each sufficiently large \(p\notin S\), Lemma 6.1 supplies a weight

\[
\lambda_p\in
\{\omega_4,\omega_1,\omega_3,2\omega_4\}
\]

such that

\[
|\chi_{\lambda_p}(t_p)|\ge\sqrt5-2.
\]

Apply Lemma 5.2 uniformly over these four weights. At zero damping, the contribution from the orbits selected for \(p\) is

\[
\gg_g
p^{2h(\lambda_p)}
p^{-h(\lambda_p)}
|\chi_{\lambda_p}(t_p)|
\gg_g p^8.
\]

Different primes yield disjoint sets of orbits. The absolute sum diverges. \(\square\)

This argument requires neither temperedness nor Sato–Tate equidistribution.

In particular, changing finitely many local factors or varying the nonzero continuous archimedean test cannot produce an absolutely convergent ordinary Poincaré series with the prescribed good-place eigencharacters.

### 6.3. The regularity hypothesis

For the preceding pointwise conclusion, it suffices that the exceptional factor have an open patch on which its absolute value is bounded below by a positive constant. Nonzero continuous exceptional factors satisfy this requirement.

A statement permitting arbitrary measurable representatives would be false. Fix \(g\in G(\mathbf A)\) and modify a nonzero smooth archimedean Whittaker factor by setting it to zero on

\[
\bigcup_{\gamma\in G(\mathbf Q)}
U(\mathbf R)\gamma_\infty g_\infty.
\]

This is a countable union of null cosets. The modification preserves the almost-everywhere class, Whittaker equivariance and good-place Hecke relations, while annihilating every rational summand at the chosen evaluation point.

The pointwise regularity condition is therefore essential to the every-point formulation.

---

## 7. Sharp universal bounds and an order-thirteen example

### 7.1. Universal divergence ranges

Retain the arbitrary semisimple classes of §6 and introduce the same height damping at the good places,

\[
W_{p,z}(ua_\lambda k)
=
\psi_{G,p}(u)p^{-(1+z)h(\lambda)}
\chi_\lambda(t_p).
\]

At each good prime, Lemma 6.1 supplies a contributing label of height between eight and sixteen.

The counting lemma gives a lower bound proportional to

\[
p^{(1-\sigma)h(\lambda_p)}.
\]

If \(\sigma\le1\), this is at least one. If \(1<\sigma\le17/16\), it is at least

\[
p^{16(1-\sigma)}\ge p^{-1}.
\]

Hence every such family satisfies

\[
\boxed{
\Re z\le\frac{17}{16}
\quad\Longrightarrow\quad
\text{absolute Poincaré divergence}.
}
\tag{33}
\]

Similarly, the squared local norm contains a contribution bounded below by a fixed positive multiple of

\[
p^{-2\sigma h(\lambda_p)}.
\]

For every nonzero continuous exceptional factor, this gives

\[
\boxed{
\Re z\le\frac1{32}
\quad\Longrightarrow\quad
\text{failure of Whittaker }L^2\text{ integrability}.
}
\tag{34}
\]

If the exceptional factor itself has infinite norm, the latter conclusion is automatic.

These are universal lower bounds for the height regulator. For general non-tempered sequences, no corresponding universal upper convergence assertion is intended.

### 7.2. A sharp tempered sequence inside the proposed subgroup

Let

\[
\zeta=e^{2\pi i/13}
\]

and prescribe the same class at every prime,

\[
t=
j\left(
\begin{pmatrix}\zeta&0\\0&\zeta^{-1}\end{pmatrix},
\begin{pmatrix}\zeta^2&0\\0&\zeta^{-2}\end{pmatrix}
\right).
\tag{35}
\]

This is a tempered semisimple class of order thirteen.

We compute its low-height characters explicitly. For \(n\ge0\), let

\[
S_n=\{n,n-2,\ldots,-n\}
\]

as a multiset of integers. Write \(\sqcup\) for multiset union, \(S_n\pm c\) for the union of the two translates, and \(2S_n\) for the multiset obtained by doubling every entry.

By (10), the exponents of \(\zeta\) on \(V_{26}\) are

\[
S_8\sqcup S_4\sqcup(S_5\pm2).
\tag{36}
\]

The adjoint branching rule in [Shan, §4.7.10](https://arxiv.org/pdf/2407.05859v2#page=52) is

\[
\begin{aligned}
V_{52}|_j
={}&1\boxtimes\operatorname{Sym}^2\\
&\oplus(\operatorname{Sym}^9\oplus\operatorname{Sym}^3)
\boxtimes\operatorname{Std}\\
&\oplus(\operatorname{Sym}^{10}\oplus
\operatorname{Sym}^6\oplus\operatorname{Sym}^2)
\boxtimes1.
\end{aligned}
\]

Its exponents are therefore

\[
2S_2\sqcup(S_9\pm2)\sqcup(S_3\pm2)
\sqcup S_{10}\sqcup S_6\sqcup S_2.
\tag{37}
\]

Reduction of (36) and (37) modulo thirteen gives the following multiplicities.

| Residue modulo 13 | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| \(V_{26}\) | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 2 |
| \(V_{52}\) | 4 | 4 | 4 | 4 | 4 | 4 | 4 | 4 | 4 | 4 | 4 | 4 | 4 |

Since

\[
\sum_{r=0}^{12}\zeta^r=0
\]

and multiplication by two permutes the residues modulo thirteen, we obtain

\[
\chi_{26}(t)=\chi_{26}(t^2)=\chi_{52}(t)=0.
\]

Using the exterior-square character formula and (29),

\[
\chi_{273}(t)
=
\frac{\chi_{26}(t)^2-\chi_{26}(t^2)}2
-\chi_{52}(t)
=0.
\]

Similarly,

\[
\chi_{324}(t)
=
\frac{\chi_{26}(t)^2+\chi_{26}(t^2)}2
-1-\chi_{26}(t)
=-1.
\]

Thus the low-height character values are

| Highest weight | Height | Character at \(t\) |
|---|---:|---:|
| \(\omega_4\) | 8 | 0 |
| \(\omega_1\) | 11 | 0 |
| \(\omega_3\) | 15 | 0 |
| \(2\omega_4\) | 16 | \(-1\) |

By (1), these exhaust the nonzero dominant labels of height at most sixteen.

**Proposition 7.1.** For the constant local sequence (35) and any nonzero smooth compact-modulo-\(U(\mathbf R)\) archimedean factor, the exact convergence thresholds are

\[
\boxed{
\sigma_{\mathrm{abs}}=\frac{17}{16},
\qquad
\sigma_{L^2}=\frac1{32}.
}
\tag{38}
\]

**Proof.** The first positive height carrying a nonzero character is sixteen. Temperedness and the Weyl dimension bound therefore give convergence of the upper products in (16) and (21) for \(32\sigma>1\) and \(16(\sigma-1)>1\), respectively.

The \(2\omega_4\)-term has absolute character value one at every prime. Its local norm contribution and its rational-point contribution establish divergence through the respective endpoints. \(\square\)

This proves the sharpness of the universal bounds (33) and (34), even among tempered classes in the image of \(j\).

The sequence (35) is prescribed independently at each prime as a local sharpness example. It does not construct a globally automorphic realization. In particular, it is distinct from the modular-form sequence of §1, whose positive-density character estimate forces the larger thresholds.

---

## 8. Exact finite Whittaker interpolation

Although the undamped infinite Poincaré series diverges absolutely, a finite collection of its proposed Whittaker values can be realized exactly by a convergent global construction.

Return to the two-form parameters \(t_p=j(c_{1,p},c_{2,p})\). Write

\[
W_f(x)=\prod_p W_{p,0}(x_p).
\]

Let \(X\subset G(\mathbf A_f)\) be compact. Only finitely many finite-adelic Iwasawa labels occur on \(X\).

Choose a finite set of labels containing those labels and the identity label. Define \(F_f^{\mathrm{tr}}\) to agree with \(W_f\) on the corresponding Iwasawa cells and to vanish elsewhere. Then

\[
F_f^{\mathrm{tr}}
\in
C_c^\infty(
U(\mathbf A_f)\backslash G(\mathbf A_f),\psi_{G,f}
)^{K_f}.
\]

### 8.1. The interpolation theorem

**Theorem 8.1.** There exists

\[
F_\infty\in
C_c^\infty(U(\mathbf R)\backslash G(\mathbf R),\psi_{G,\infty}),
\qquad F_\infty(1)=1,
\]

such that the genuine Poincaré series

\[
P^{\mathrm{tr}}(g)=
\sum_{\gamma\in U(\mathbf Q)\backslash G(\mathbf Q)}
(F_\infty\otimes F_f^{\mathrm{tr}})(\gamma g)
\tag{39}
\]

has Whittaker coefficient

\[
\boxed{
\int_{U(\mathbf Q)\backslash U(\mathbf A)}
P^{\mathrm{tr}}(u(1,x))
\overline{\psi_G(u)}\,du
=
W_f(x)
\qquad(x\in X).
}
\tag{40}
\]

The series is locally finite and defines a smooth function with compact support on \(G(\mathbf Q)\backslash G(\mathbf A)\).

**Proof.** Choose a compact set \(B_U\subset U(\mathbf A)\) such that

\[
U(\mathbf A)=U(\mathbf Q)B_U.
\]

Such a set exists by compactness of the adelic unipotent quotient.

Choose compact sets \(C_\infty\subset G(\mathbf R)\) and \(C_f\subset G(\mathbf A_f)\) lifting an initial support neighborhood of the identity in the real Whittaker quotient and a support bound for \(F_f^{\mathrm{tr}}\), respectively.

We will choose \(F_\infty\) with support contained in \(U(\mathbf R)C_\infty\), then shrink its support further.

Suppose a rational unipotent orbit contributes to the sum at some \(u\in B_U\) and \(x\in X\). After multiplying by a suitable element of \(U(\mathbf Q)\), it has a representative lying in

\[
G(\mathbf Q)\cap
B_U(C_\infty\times C_f)
\bigl(B_U(\{1\}\times X)\bigr)^{-1}.
\tag{41}
\]

This is a finite set by adelic discreteness.

For every representative \(\gamma\) in (41) with \(\gamma\notin U(\mathbf Q)\), consider the compact image of

\[
\gamma_\infty(B_U)_\infty
\]

in \(U(\mathbf R)\backslash G(\mathbf R)\).

This compact image misses the identity class. Otherwise some \(u_\infty\in U(\mathbf R)\) would satisfy

\[
\gamma_\infty u_\infty\in U(\mathbf R),
\]

forcing \(\gamma_\infty\in U(\mathbf R)\) and hence \(\gamma\in U(\mathbf Q)\), since \(U\) is defined over \(\mathbf Q\).

There are finitely many such compact images. Choose a smooth equivariant bump \(F_\infty\), normalized by \(F_\infty(1)=1\), supported sufficiently close to the identity class to avoid their union.

Only the identity unipotent orbit can then contribute to \(P^{\mathrm{tr}}(u(1,x))\) for \(u\in B_U\) and \(x\in X\). Its value is

\[
P^{\mathrm{tr}}(u(1,x))
=
\psi_G(u)F_f^{\mathrm{tr}}(x).
\]

Integrating against \(\overline{\psi_G(u)}\) and using quotient volume one gives

\[
W_{P^{\mathrm{tr}}}(1,x)
=
F_f^{\mathrm{tr}}(x)
=
W_f(x).
\]

The same compactness argument as (41), applied to any compact set of evaluation points, proves local finiteness of (39). Its support on the automorphic quotient lies in the image of the compact set

\[
B_U(C_\infty\times C_f).
\]

This completes the proof. \(\square\)

### 8.2. Finite Hecke evaluations

In particular, if \(X\) contains the identity, then

\[
W_{P^{\mathrm{tr}}}(1)=1.
\]

Thus the constructed automorphic function has a nonzero global generic Whittaker coefficient.

Let \(h_1,\ldots,h_r\) be any finite collection of compactly supported spherical Hecke operators, acting by

\[
R(h_i)P(g)=
\int_{G(\mathbf A_f)}h_i(y)P(gy)\,dy.
\]

Choose \(X\) to contain their supports and the identity. Then

\[
\begin{aligned}
W_{R(h_i)P^{\mathrm{tr}}}(1)
&=\int_{G(\mathbf A_f)}
h_i(y)W_{P^{\mathrm{tr}}}(1,y)\,dy\\
&=\int_{G(\mathbf A_f)}
h_i(y)W_f(y)\,dy\\
&=\chi_{\mathbf t}(h_i),
\end{aligned}
\tag{42}
\]

where \(\chi_{\mathbf t}\) denotes the proposed simultaneous spherical Hecke character.

More generally, the same proof applies to finitely many translated Hecke supports.

Equation (42) realizes prescribed scalar Whittaker evaluations. It provides no identity of automorphic vectors of the form

\[
R(h_i)P^{\mathrm{tr}}
=
\chi_{\mathbf t}(h_i)P^{\mathrm{tr}}.
\]

The archimedean support and the finite truncation depend on the compact set of evaluations. The construction gives no uniform bound on the corresponding normalized vectors and no control of their spectral projections.

In particular, finite interpolation cannot establish the existence of a cuspidal representation with the complete prescribed Hecke eigencharacter.

---

## 9. Consequences for the proposed transfer

The preceding results distinguish the local construction, the analytic obstruction and the remaining global question.

| Assertion | Status |
|---|---|
| Algebraic dual homomorphism \(j\) with kernel \(\Delta\mu_2\) | Established |
| Pointwise generic spherical Whittaker kernel | Established |
| Prescribed normalized spherical eigenfunctions at \(z=0\) | Established |
| Correct degree-26 Euler factors | Established |
| Bounded local Whittaker \(L^2\) operator at \(z=0\) | Fails |
| Two-form adelic seed in \(L^2\) | Exactly for \(\Re z>1/16\) |
| Two-form absolute Poincaré convergence | Exactly for \(\Re z>9/8\) |
| Absolute convergence of a nonzero continuous spherical eigen-seed at zero damping | Impossible |
| Universal height-regulator divergence bounds | Sharp at \(17/16\) and \(1/32\) |
| Exact finite Whittaker interpolation | Established |
| Globally generic cuspidal realization of the prescribed two-form parameters | Unresolved |

The obstruction concerns ordinary absolute Poincaré summation. It proves that the desired Hecke eigen-seed cannot be summed by this procedure, even after arbitrary continuous modifications at finitely many places.

It does not rule out a global automorphic realization by other methods. Nor does it establish analytic continuation of the regulated series.

A successful global construction based on this kernel would require additional arguments establishing a suitable summation or regularization procedure, compatibility with the spherical Hecke action at zero damping, nonvanishing of the resulting global Whittaker coefficient, and cuspidality or a suitable nonzero cuspidal projection.

Neither the convergent Euler product in its initial half-plane nor the finite interpolation theorem supplies these global assertions.

---

## References

1. W. Casselman and J. Shalika, [*The unramified principal series of \(p\)-adic groups. II. The Whittaker function*](https://www.numdam.org/article/CM_1980__41_2_207_0.pdf#page=22), Compositio Mathematica 41 (1980), 207–231, Theorem 5.4.

2. P. Deligne, [*La conjecture de Weil. I*](https://www.numdam.org/item/PMIHES_1974__43__273_0.pdf#page=31), Publications Mathématiques de l’IHÉS 43 (1974), 273–307, Théorème 8.2.

3. A. Gorodnik, F. Maucourant and H. Oh, [*Manin’s and Peyre’s conjectures on rational points and adelic mixing*](https://numdam.org/item/10.24033/asens.2071.pdf#page=22), Annales scientifiques de l’École Normale Supérieure 41 (2008), §3.7, Corollary 3.31 and the following equidistribution limit. The corresponding preprint reference is [arXiv:math/0601127, Corollary 3.29](https://arxiv.org/pdf/math/0601127#page=23).

4. N. Gurevich, [*The twisted Satake isomorphism and Casselman–Shalika formula*](https://arxiv.org/pdf/1307.7510#page=6), arXiv:1307.7510, Theorem 5.1 and Corollary 5.2.

5. A. S. Rapinchuk, [*On strong approximation for algebraic groups*](https://arxiv.org/pdf/1207.4425#page=12), arXiv:1207.4425, Theorem 2.3.

6. Y. Shan, [*Level one automorphic representations of an anisotropic exceptional group over \(\mathbf Q\) of type \(F_4\)*](https://arxiv.org/pdf/2407.05859v2#page=52), arXiv:2407.05859v2, §§4.7.3 and 4.7.10. Only the algebraic branching calculations are used here.

7. J. Thorner, [*Effective forms of the Sato–Tate conjecture*](https://arxiv.org/pdf/2002.10450#page=1), arXiv:2002.10450, Theorems 1.1 and 1.2.

This is a mathematical paper proof, not a Lean formalization.
