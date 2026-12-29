# Level-one endoscopic realization on split \(F_4\) from \(\mathrm{PGSp}_8\)

*Conditional on ordinary stabilization of the discrete trace formula.*

## Abstract

Let \(G\) be the split group of type \(F_4\) over \(\mathbf Q\), and let \(H=\mathrm{PGSp}_8\). We establish a conditional existence theorem for cuspidal automorphic representations of \(G\) with prescribed spherical Satake classes in the image of
\[
j:\mathrm{Spin}_9(\mathbf C)\hookrightarrow F_4(\mathbf C).
\]

The argument uses two applications of ordinary endoscopic stabilization. A difference of averages of real discrete-series pseudocoefficients isolates the endoscopic group \(H\). The resulting Euler–Poincaré functions on \(H\) have zero transfer to every proper endoscopic group. This gives an exact identity between discrete multiplicities, from which existence follows by positivity and finite Hecke interpolation.

The theorem prescribes the normalized Satake class at every finite prime. It requires no global Arthur packet classification for \(F_4\).

We give a regular integral weight family with nonempty source packets for all sufficiently large weights, and an explicit construction from four elliptic eigenforms at the weight \(3(18,6,3,1)\). We also give a separate arithmetic criterion for automatic cuspidality using only a nine-dimensional Galois comparison.

## 1. The existence theorem

Put
\[
G=F_4^{\mathrm{split}},\qquad
H=\mathrm{PSp}_8=\mathrm{PGSp}_8
\]
over \(\mathbf Q\). Their complex dual groups are
\[
\widehat G=F_4(\mathbf C),\qquad
\widehat H=\mathrm{Spin}_9(\mathbf C).
\]

Fix the maximal-rank inclusion
\[
j:\widehat H\hookrightarrow\widehat G
\]
corresponding to a root subsystem of type \(B_4\). Both groups are split, and we use the product \(L\)-embedding extending \(j\) by the identity on \(W_{\mathbf Q}\).

At every finite prime \(p\), fix compatible Chevalley hyperspecial subgroups
\[
K_{G,p}=G(\mathbf Z_p),\qquad
K_{H,p}=H(\mathbf Z_p).
\]
Give each volume one. Write \(s_p(\pi)\) for the normalized Satake class of a spherical representation.

A representation has *level one* if its finite part has a nonzero vector fixed by the product of these hyperspecial subgroups.

Identify the real infinitesimal-character spaces using the common dual maximal torus. Write \(W_G,W_H\) for the corresponding Weyl groups and \(\rho_G,\rho_H\) for the half-sums of positive roots of the original groups.

The [real-generic supplement](split-f4-real-generic.md) strengthens the conclusion to genericity at infinity under additional stabilization and transfer hypotheses for two smaller endoscopes.

### Theorem 1. Regular level-one endoscopic realization

Assume the ordinary stabilized discrete trace identities and compatible transfer results specified in §2.

Let \(\sigma\) be a level-one discrete automorphic representation of \(H(\mathbf A_{\mathbf Q})\) whose real component is discrete series.

Let \(\lambda\) represent its infinitesimal character, and suppose that \(\lambda\) is \(F_4\)-regular. Let \(\Lambda\) be the \(G\)-dominant representative of \(W_G\lambda\), and let
\[
\lambda_1,\lambda_2,\lambda_3
\]
be the three \(H\)-dominant representatives in this orbit.

Assume that
\[
\Lambda-\rho_G,\qquad
\lambda_i-\rho_H\quad(1\le i\le3)
\tag{1.1}
\]
are strictly dominant integral highest weights for their respective groups.

Then there exists a level-one cuspidal automorphic representation \(\pi\) of \(G(\mathbf A_{\mathbf Q})\) such that

1. \(\pi_\infty\) is discrete series with infinitesimal character \(W_G\Lambda\).
2. At every finite prime \(p\),
   \[
   s_p(\pi)=j(s_p(\sigma)).
   \tag{1.2}
   \]
3. The real component \(\pi_\infty\) can be taken in the four-member part of the split real packet whose labels restrict trivially to the subgroup \(V\) defined in §3.

The equality in (1.2) concerns semisimple conjugacy classes in the dual groups. In particular, the source data include the actual \(\mathrm{Spin}_9\)-classes, retaining the information in their central signs.

The regularity requirement in (1.1) is imposed after taking the appropriate dominant representative and subtracting the relevant \(\rho\).

The proof gives an exact multiplicity identity, stated in Theorem 2 below. It does not assert uniqueness of \(\pi\) or select an individual member of the four-member real subset.

## 2. Trace-formula inputs and normalizations

### 2.1. Ordinary stabilization

For \(J=G,H\), assume ordinary endoscopic stabilization of the invariant discrete trace distribution, in the form
\[
I_{\mathrm{disc}}^J(f)
=
S_{\mathrm{disc}}^J(f)
+
\sum_{\mathfrak e\ \mathrm{proper\ elliptic}}
\iota(J,\mathfrak e)
S_{\mathrm{disc}}^{J_{\mathfrak e}}(f^{\mathfrak e}).
\tag{2.1}
\]

Here the stable distributions have the usual stability property, and the identity includes the required auxiliary central-character conventions when a \(z\)-pair is used.

The relevant references are [Arthur, *A stable trace formula III*](https://annals.math.princeton.edu/wp-content/uploads/annals-v158-n3-p02.pdf), [Kisin–Shin–Zhu, equation (9.1.2.1) and the following discussion](https://math.berkeley.edu/~swshin/KSZ.pdf#page=311), and [Dalal, §3.4](https://arxiv.org/pdf/1910.10800#page=23).

We retain (2.1), including its stabilization prerequisites, as an explicit hypothesis. The argument below needs the identities for the indicated test functions on \(G\) and \(H\). It makes no independent claim about the general weighted fundamental lemma or the completion of the foundations of ordinary stabilization.

The full unweighted spherical transfer used at the finite primes is a separate input.

### 2.2. Real test functions

Fix compatible Whittaker normalizations. At the finite primes use the unramified normalization coming from the chosen splittings and a global additive character of conductor \(\mathbf Z_p\) at every finite prime.

For a real discrete series \(\delta\), write \(\varphi_\delta\) for a pseudocoefficient normalized to have trace one on \(\delta\) and zero on the other tempered representations.

For a discrete-series packet \(\mathcal D\), put
\[
\eta_{\mathcal D}
=
\frac{1}{|\mathcal D|}
\sum_{\delta\in\mathcal D}\varphi_\delta.
\tag{2.2}
\]

Thus the stable character given by the sum of the packet characters takes the value one on \(\eta_{\mathcal D}\).

We use the following real transfer results.

- [Dalal, Lemmas 5.1.1–5.1.2 and Corollary 5.1.4](https://arxiv.org/pdf/1910.10800#page=29) give transfers in the span of normalized Euler–Poincaré functions.
- [Adams–Kaletha, Theorem 5.1.1(2) and Remark 5.1.2](https://arxiv.org/pdf/2409.13375#page=49) give the discrete-series endoscopic character identity with compatible torus measures.
- [Taïbi, §3.1.1](https://arxiv.org/pdf/1406.4247#page=9) recalls the elliptic orbital-integral formula for Euler–Poincaré functions.

The first assertion is important. Once the transferred test belongs to the indicated Euler–Poincaré span, stable discrete-series traces determine its coefficients in that span.

Both \(G\) and \(H\) are split, so their quasi-split Kottwitz signs are \(+1\). The virtual Galois representation of the two split maximal tori entering the Whittaker epsilon factor for the \(G,H\) transfer is zero. Moreover, the endoscopic elements used below are involutions. These observations remove the corresponding sign and inversion ambiguities in the transfer calculation. See [Kottwitz–Shelstad, §5.5](https://sites.rutgers.edu/diana-shelstad/wp-content/uploads/sites/189/2019/11/KSsplittingsigns.pdf#page=15).

We synchronize measures on matching real maximal tori. If an auxiliary \(z\)-extension of \(H\) is used, the map
\[
\mathrm{GSp}_8\longrightarrow\mathrm{PGSp}_8
\]
has induced central kernel \(\mathbf G_m\). For the product embedding one uses the prescribed trivial extending character and the quotient measures for the entire central subgroup \(\mathbf R^\times\) at infinity. This gives the full real adjoint group without an additional component factor.

### 2.3. From the invariant distribution to discrete multiplicities

The invariant distribution \(I_{\mathrm{disc}}\) requires care because its definition includes terms formed from proper Levi subgroups and intertwining operators.

For the strictly regular coefficient highest weights in (1.1), we use [Dalal, Proposition 6.3.3 and its proof](https://arxiv.org/pdf/1910.10800#page=45). In our semisimple situation the resulting spectral formula is
\[
I_{\mathrm{disc}}^J(\varphi_\delta\otimes h)
=
\sum_{\substack{\pi\in\mathcal A_{\mathrm{disc}}(J)\\
                 \pi_\infty\simeq\delta}}
m_{\mathrm{disc}}(\pi)\operatorname{tr}\pi_f(h).
\tag{2.3}
\]

In particular the test functions used below count actual discrete multiplicities. The strict regularity of the coefficient weight is needed for this application. Regularity of the infinitesimal character alone would leave this step unjustified by the cited proposition.

### 2.4. Finite spherical transfer

Let \(\mathcal H_{J,p}\) denote the spherical Hecke algebra with the preceding volume normalization. For the product embedding \(j\), use the transfer characterized by
\[
\operatorname{Sat}_H(h_p^H)(t)
=
\operatorname{Sat}_G(h_p)(j(t)).
\tag{2.4}
\]

This is the full spherical fundamental lemma in the present unramified setting. See [Kisin–Shin–Zhu, Proposition 7.4.9](https://math.berkeley.edu/~swshin/KSZ.pdf#page=285) and [Dalal, Theorem 5.4.2](https://arxiv.org/pdf/1910.10800#page=33).

The unit transfers to the unit. We use (2.4) at every finite prime, including \(2\).

## 3. The real packet calculation

### 3.1. Root data and the three source infinitesimal characters

Use the usual Euclidean coordinates \(e_1,\ldots,e_4\) for the dual root system of \(F_4\). Its roots are
\[
\pm e_i\pm e_j,\qquad
\pm e_i,\qquad
\tfrac12(\pm e_1\pm e_2\pm e_3\pm e_4),
\]
with all choices of signs in the last family.

Choose simple roots
\[
\alpha_1=e_2-e_3,\qquad
\alpha_2=e_3-e_4,\qquad
\alpha_3=e_4,\qquad
\alpha_4=\tfrac12(e_1-e_2-e_3-e_4).
\]

The first two families of roots form the subsystem \(B_4\) defining \(j\).

Put
\[
D_4=\left\{x\in\mathbf Z^4:\sum_i x_i\equiv0\pmod2\right\},
\qquad
D_4^*=\mathbf Z^4\cup(\mathbf Z+\tfrac12)^4.
\]

For the common dual maximal torus \(\widehat T\) we have
\[
X_*(\widehat T)=D_4,\qquad
X^*(\widehat T)=D_4^*.
\]

The roots of the original group \(G\) are consequently
\[
\pm e_i\pm e_j,\qquad
\pm2e_i,\qquad
(\pm1,\pm1,\pm1,\pm1).
\]

With the corresponding positive systems,
\[
\rho_G=(8,3,2,1),\qquad
\rho_H=(4,3,2,1).
\tag{3.1}
\]

The Weyl group \(W_H\) is the signed permutation group of order \(384\), while \(|W_G|=1152\). Let \(r_i\) be the reflection in \(\alpha_i\). Representatives of \(W_H\backslash W_G\) are
\[
w_1=1,\qquad w_2=r_4,\qquad w_3=r_4r_3.
\tag{3.2}
\]

For \(\Lambda=(a,b,c,d)\) in the open \(G\)-dominant chamber,
\[
a>b+c+d,\qquad b>c>d>0,
\]
the three vectors \(w_i\Lambda\) are \(H\)-dominant. We label them \(\lambda_i\) in this order.

### 3.2. Endoscopic involutions

For a regular real discrete parameter the connected complex torus in the parameter centralizer is acted on by real conjugation through inversion. Thus its full centralizer is
\[
S=\widehat T[2]=D_4/2D_4,
\qquad
S^\vee=D_4^*/2D_4^*.
\tag{3.3}
\]

The pairing is
\[
\langle x,s\rangle=(-1)^{x\cdot s}.
\]

Inside \(S\) consider the subgroup
\[
V=2D_4^*/2D_4
=\{0,s_1,s_2,s_3\},
\tag{3.4}
\]
where
\[
s_1=2e_1,\qquad
s_2=(1,1,1,1),\qquad
s_3=(1,1,1,-1).
\]

These representatives satisfy
\[
s_i=w_i^{-1}s_1,\qquad s_3=s_1+s_2
\]
in \(S\).

A dual root \(\alpha\) belongs to the connected centralizer of \(s\) precisely when \(\alpha\cdot s\) is even.

For \(s_1\), the integral roots survive and the sixteen half-roots do not. The connected centralizer has root system \(B_4\), with the simply connected root datum of \(\mathrm{Spin}_9\). The three nonzero elements of \(V\) are Weyl conjugate.

The complete enumeration is

| Elements of \(S\) | Number | Centralizing roots | Centralizer type |
|---|---:|---:|---|
| \(0\) | 1 | 48 | \(F_4\) |
| \(V\setminus\{0\}\) | 3 | 32 | \(B_4\) |
| \(S\setminus V\) | 12 | 20 | \(C_3+A_1\) |

The three nonzero elements of \(V\) will give three real packet terms for one global endoscopic datum.

### 3.3. The split \(F_4\) packet

Use the pure-inner internal parametrization of real discrete series in [Adams–Kaletha, Theorem 2.7.7](https://arxiv.org/pdf/2409.13375#page=20) and [§§4.3–4.4](https://arxiv.org/pdf/2409.13375#page=46).

In compact Cartan coordinates, a twist
\[
x\in D_4^*/2D_4^*
\]
fixes precisely the primal roots \(\alpha\) for which \(\alpha\cdot x\) is even. Counting these roots identifies the maximal compact root system of the corresponding real form.

The embedding with all simple primal roots noncompact is represented by
\[
x_0=\frac12(11,5,3,1).
\tag{3.5}
\]
Indeed, the pairings of \(x_0\) with the four simple primal roots are all odd. By the [generic embedding criterion of Adams–Kaletha](https://arxiv.org/pdf/2409.13375#page=35), translation by \(x_0\) gives the Whittaker-relative labeling.

The enumeration can be obtained directly from the four integral and twelve remaining classes relative to
\[
V^\perp=D_4/2D_4^*.
\]
For the untranslated classes in \(V^\perp\), one class fixes all 48 roots and three fix 32 roots. The other twelve classes fix 20 roots each.

After translation by \(x_0\), the restrictions of the labels to the ordered triple \((s_1,s_2,s_3)\) are as follows.

| Maximal compact root system | Classes | Restrictions to \(V\) |
|---|---:|---|
| \(F_4\) | 1 | \((-,+,-)\) |
| \(B_4\) | 3 | \((-,+,-)\) |
| \(C_3+A_1\) | 12 | \((+,+,+),(+,-,-),(-,-,+)\), four each |

The split real form is the last row.

Write
\[
1=(+,+,+),\qquad
\beta_{23}=(+,-,-),\qquad
\beta_{12}=(-,-,+)
\tag{3.6}
\]
for the available characters of \(V\).

It follows that the split real packet consists of three complete fibres of the restriction map
\[
S^\vee\longrightarrow V^\vee.
\]
Each fibre contains four members.

For an available character \(\alpha\), write \(\mathcal D_\alpha\) for its four-member fibre.

### 3.4. The split \(\mathrm{PGSp}_8\) packets

For each \(\lambda_i\), let \(\mathcal E_i\) be the corresponding discrete-series packet on the full real group
\[
H(\mathbf R)=\mathrm{GSp}_8(\mathbf R)/\mathbf R^\times.
\]

The full real Weyl group has order
\[
2\cdot4!=48.
\]
The additional component, represented by a negative similitude, reverses all four compact Cartan angles simultaneously. It pairs the sixteen connected-group discrete series freely for regular parameters.

Consequently
\[
|\mathcal E_i|=\frac{384}{48}=8.
\tag{3.7}
\]

In the \(H\)-coordinates the full packet labels are precisely the eight characters of \(S\) trivial on
\[
Z(\widehat H)=\{0,s_1\}.
\tag{3.8}
\]

This also follows from the compact Cartan twist calculation. The split classes are the eight half-integral classes before translation by the generic embedding. Their translated labels are the integral classes in
\[
\mathbf Z^4/2D_4^*.
\]

The use of the full real group in (3.7) determines the normalization of the source Euler–Poincaré functions.

## 4. Isolation of the endoscopic contribution

### 4.1. The relevant ordinary endoscopic data

We first record why the calculation with \(S\) detects all potential contributions to the real elliptic tests.

For split \(G\), the dual center is trivial. For split \(H\), it is \(\mu_2\) with trivial Galois action. The locally trivial central cocycle that can occur in ordinary global endoscopy is therefore trivial in the first case and globally trivial by Chebotarev in the second.

Both dual groups are simply connected, so their semisimple centralizers are connected. In this setting the image of an ordinary endoscopic extension is the product of the relevant connected centralizer and \(W_{\mathbf Q}\). We may use the product extension and its everywhere-unramified \(L\)-embedding. Central changes of a section do not supply additional endoscopic images.

See [Kisin–Shin–Zhu, §§7.2.2–7.2.4](https://math.berkeley.edu/~swshin/KSZ.pdf#page=268).

A contribution to our real elliptic test must admit a matching compact Cartan. Conjugation acts on its dual by inversion. The corresponding endoscopic element is fixed under this action, so
\[
s^2=1.
\]

For \(G\) it is therefore enough to consider the classes enumerated in §3.2. In particular, higher-order elliptic endoscopic elements provide no further real contributions to this test.

The nonzero elements of \(V\) give one global \(H\)-datum because they lie in a single Weyl orbit.

### 4.2. The first transfer

For each available character \(\alpha\) put
\[
C_\alpha
=
\frac14\sum_{\delta\in\mathcal D_\alpha}\varphi_\delta.
\]

For either available nontrivial character \(\beta\), define
\[
f_\beta=C_1-C_\beta.
\tag{4.1}
\]

The pseudocoefficients in a fixed real packet have equal stable orbital integrals. Hence \(f_\beta\) has zero stable orbital integrals, and
\[
S_{\mathrm{disc}}^G(f_\beta\otimes h)=0.
\tag{4.2}
\]

For an endoscopic parameter represented by \(s\in S\), the Whittaker-normalized discrete-series character identity evaluates the coefficient of its stable transfer as
\[
\frac14\sum_{\chi|_V=1}\chi(s)
-
\frac14\sum_{\chi|_V=\beta}\chi(s).
\]

Each sum runs through a whole coset of \(V^\perp\). Character orthogonality gives
\[
\frac14\sum_{\chi|_V=1}\chi(s)
-
\frac14\sum_{\chi|_V=\beta}\chi(s)
=
\begin{cases}
1-\beta(s),&s\in V,\\
0,&s\notin V.
\end{cases}
\tag{4.3}
\]

Thus all twelve involutions of centralizer type \(C_3+A_1\) are eliminated. The contribution of the identity is zero as well.

Define
\[
\eta_i=\frac18\sum_{\delta_H\in\mathcal E_i}\varphi_{\delta_H}.
\tag{4.4}
\]

The stable character of \(\mathcal E_i\) is the sum of its eight ordinary characters. Its trace on \(\eta_i\) is one.

By the Euler–Poincaré transfer statement and the character identity in §2.2, a transfer of \(f_\beta\) to the surviving \(H\)-datum is therefore
\[
f_\beta^H
=
\sum_{i=1}^3(1-\beta(s_i))\eta_i.
\tag{4.5}
\]

With our labeling, the coefficient vectors are
\[
\begin{array}{c|ccc}
 &\eta_1&\eta_2&\eta_3\\ \hline
\beta_{23}&0&2&2\\
\beta_{12}&2&2&0
\end{array}
\]

The three terms in (4.5) correspond to the three representatives of \(W_H\backslash W_G\). There is no additional factor of three in the global endoscopic sum.

### 4.3. Vanishing of every proper transfer at the second stage

The next step converts the stable distribution on \(H\) into its ordinary invariant distribution.

We give an orbital-integral proof that treats all proper endoscopes of \(H\) simultaneously.

Let \(T\subset H_{\mathbf R}\) be an elliptic maximal torus and \(T_{\mathrm{sc}}\) its inverse-image torus in \(\mathrm{Sp}_8\).

The rational conjugacy classes in a regular elliptic stable class are parametrized by
\[
D=\ker\bigl(H^1(\mathbf R,T)\longrightarrow H^1(\mathbf R,H)\bigr).
\]

The central covering \(\mathrm{Sp}_8\to H\), together with
\[
H^1(\mathbf R,\mathrm{Sp}_8)=1,
\]
gives
\[
D=
\operatorname{im}\bigl(
H^1(\mathbf R,T_{\mathrm{sc}})
\longrightarrow H^1(\mathbf R,T)
\bigr).
\]

For compact real tori, the cocharacter description of these first cohomology groups gives
\[
D=\mathbf Z^4/2D_4^*\subset S^\vee.
\tag{4.6}
\]

This is a group of order eight. Under the Tate–Nakayama pairing,
\[
D^\perp=\{0,2e_1\}=Z(\widehat H).
\tag{4.7}
\]

The normalized Euler–Poincaré function \(\eta_i\) has zero regular nonelliptic orbital integrals. Its orbital integral on a regular elliptic stable class is constant on the rational classes in that stable class.

For a matching endoscopic datum represented by \(s\), the ratios of transfer factors on those rational classes are given by the Tate–Nakayama character associated with \(s\). This is the transfer-factor variation formula of [Adams–Kaletha, equation (2.7)](https://arxiv.org/pdf/2409.13375#page=26).

Consequently the transferred stable orbital integral is proportional to
\[
\sum_{x\in D}\langle x,s\rangle.
\tag{4.8}
\]

For proper endoscopy, \(s\notin Z(\widehat H)\). By (4.7) the character appearing in (4.8) is nontrivial, so the sum vanishes.

All proper endoscopic transfers of \(\eta_i\) thus have zero stable orbital integrals. Applying (2.1) to \(H\) gives
\[
\boxed{
S_{\mathrm{disc}}^H(\eta_i\otimes h_H)
=
I_{\mathrm{disc}}^H(\eta_i\otimes h_H).
}
\tag{4.9}
\]

This argument uses no decrease in absolute rank. In particular it applies at the equal-rank inclusion \(\mathrm{Spin}_9\subset F_4\).

### 4.4. The global coefficient

For the surviving endoscopic datum, the ordinary coefficient is
\[
\iota(G,H)
=
\frac{\tau_1(G)}
{\tau_1(H)|\operatorname{Out}(G,H)|}.
\]

The relative Tamagawa numbers are
\[
\tau_1(G)=1,\qquad \tau_1(H)=2.
\]

The relative outer automorphism group is trivial. Indeed the \(B_4\) diagram admits no nontrivial automorphism, and the normalizer of the centralizer in question introduces no further diagram symmetry.

Therefore
\[
\boxed{\iota(G,H)=\frac12.}
\tag{4.10}
\]

For the Tamagawa and endoscopic coefficient conventions, see [Kottwitz, §§5.1, 7.4–7.6 and Theorem 8.3.1](https://math.uchicago.edu/~drinfeld/langlands/Kottwitz.pdf#page=23).

Combining (4.2), (4.5), (4.9) and (4.10), we obtain, for every spherical finite Hecke test \(h\),
\[
I_{\mathrm{disc}}^G(f_\beta\otimes h)
=
\frac12\sum_{i=1}^3
(1-\beta(s_i))
I_{\mathrm{disc}}^H(\eta_i\otimes h^H).
\tag{4.11}
\]

## 5. Exact multiplicities and automorphic existence

Let
\[
c=(c_p)_p
\]
be a sequence of semisimple conjugacy classes in \(\widehat G\), indexed by all finite primes.

For an available character \(\alpha\), define
\[
M_\alpha(c)=
\sum_{\substack{
\pi\in\mathcal A_{\mathrm{disc}}(G)\\
\pi\ \mathrm{level\ one}\\
\pi_\infty\in\mathcal D_\alpha\\
s_p(\pi)=c_p\ \forall p}}
m_{\mathrm{disc}}(\pi).
\tag{5.1}
\]

For \(1\le i\le3\), define
\[
N_i(c)=
\sum_{\substack{
\sigma\in\mathcal A_{\mathrm{disc}}(H)\\
\sigma\ \mathrm{level\ one}\\
\sigma_\infty\in\mathcal E_i\\
j(s_p(\sigma))=c_p\ \forall p}}
m_{\mathrm{disc}}(\sigma).
\tag{5.2}
\]

The definition in (5.2) combines **all source sequences with the same pushed \(F_4\)-sequence**. The map on semisimple conjugacy classes induced by \(j\) can identify distinct source classes.

### Theorem 2. Exact multiplicity identity

Under the hypotheses of Theorem 1, for either \(\beta=\beta_{23}\) or \(\beta=\beta_{12}\),
\[
\boxed{
M_1(c)-M_\beta(c)
=
\frac12\sum_{\beta(s_i)=-1}N_i(c).
}
\tag{5.3}
\]

Equivalently,
\[
\begin{aligned}
M_1(c)-M_{\beta_{23}}(c)
&=\tfrac12\bigl(N_2(c)+N_3(c)\bigr),\\
M_1(c)-M_{\beta_{12}}(c)
&=\tfrac12\bigl(N_1(c)+N_2(c)\bigr).
\end{aligned}
\tag{5.4}
\]

**Proof.** At fixed finite level and with the specified finite collection of real discrete-series packets, the relevant discrete spectra have finite multiplicity sums.

Apply the spectral interpretation (2.3) to (4.11). A spherical representation has a one-dimensional hyperspecial fixed space at every finite prime. The finite Hecke tests therefore act through evaluation of the normalized Satake transform.

On the \(H\)-side, (2.4) gives evaluation at the pushed sequence.

It remains to isolate \(c\). Let \(\mathscr C\) be the finite union of the \(G\)-sequences and the pushed \(H\)-sequences in these spectral sums.

For each \(c'\in\mathscr C\) different from \(c\), choose a prime \(p(c')\) at which the two classes differ. The spherical Satake algebra separates semisimple conjugacy classes, so there exists a spherical function \(h_{c'}\), supported at that prime in the restricted tensor product, with
\[
\widehat h_{c'}(c)\ne\widehat h_{c'}(c').
\]

Subtracting a scalar multiple of the unit and rescaling gives a test \(b_{c'}\) satisfying
\[
\widehat b_{c'}(c)=1,\qquad
\widehat b_{c'}(c')=0.
\]

The convolution product of these finitely many tests has value one at \(c\) and zero at every competing sequence. If \(c\) does not occur in either spectral sum, the desired identity is immediate.

This is the finite Hecke interpolation argument used in [Dalal, Proposition 8.1.1](https://arxiv.org/pdf/2106.09313#page=22).

With the isolating test inserted, (4.11) becomes
\[
\frac{M_1(c)-M_\beta(c)}4
=
\frac12
\sum_{i=1}^3
(1-\beta(s_i))\frac{N_i(c)}8.
\tag{5.5}
\]

The denominator four comes from the target fibre averages. The denominator eight comes from the source packet averages. The factor \(1/2\) is the global endoscopic coefficient.

Since each \(1-\beta(s_i)\) is zero or two, (5.5) gives (5.3). \(\square\)

One immediate consistency consequence is
\[
N_1(c)\equiv N_2(c)\equiv N_3(c)\pmod2.
\tag{5.6}
\]

### Proof of Theorem 1

For the given source \(\sigma\), take
\[
c_p=j(s_p(\sigma))
\]
at every prime. Then \(N_i(c)>0\) for at least one \(i\).

For each index \(i\), at least one of the two available nontrivial characters \(\beta\) satisfies \(\beta(s_i)=-1\). Choose such a character for an index with \(N_i(c)>0\).

Equation (5.3) gives
\[
M_1(c)-M_\beta(c)>0.
\]
Since \(M_\beta(c)\ge0\), we obtain
\[
M_1(c)>0.
\]

Thus a discrete automorphic representation with the required finite Satake sequence and real component exists.

For cuspidality, apply [Wallach, *On the Constant Term of a Square Integrable Automorphic Form*, Theorem 4.3](https://mathweb.ucsd.edu/~nwallach/tempered-cuspidal.pdf#page=8). The archimedean discrete series is tempered. At fixed finite level the square-integrable automorphic vectors give forms on the corresponding arithmetic quotients of \(G(\mathbf R)\). Wallach's theorem gives vanishing of their proper constant terms.

Applying this to finite-adelic translates, and using strong approximation for the unipotent radicals to identify the adelic periods with the corresponding real lattice periods, proves vanishing of every proper adelic constant term.

The resulting representation is cuspidal. \(\square\)

## 6. A nonempty regular weight family

Consider
\[
L=(18,6,3,1),\qquad \Lambda=kL,\qquad k\in\mathbf Z,\quad k\ge2.
\tag{6.1}
\]

The three \(H\)-dominant representatives before scaling are
\[
u_1=(18,6,3,1),\qquad
u_2=(14,10,7,5),\qquad
u_3=(13,11,8,4).
\tag{6.2}
\]

Indeed,
\[
u_1=L,\qquad u_2=r_4L,\qquad u_3=r_4r_3L.
\]

All three vectors have even coordinate sum, so they belong to \(D_4\). The two half-sums in (3.1) belong to \(D_4\) as well. Thus all coefficient weights in (1.1) are integral for the indicated groups.

The simple-coroot pairings are

| Group | Vector | Simple-coroot pairings |
|---|---|---|
| \(G\) | \(L\) | \((3,2,1,4)\) |
| \(H\) | \(u_1\) | \((12,3,2,1)\) |
| \(H\) | \(u_2\) | \((4,3,2,5)\) |
| \(H\) | \(u_3\) | \((2,3,4,4)\) |

After multiplication by \(k\) and subtraction of the corresponding \(\rho\), each pairing becomes \(k\) times the displayed entry minus one. Every result is positive for \(k\ge2\).

Consequently the entire family satisfies the strict regularity condition of Theorem 1.

### Proposition 3. Nonemptiness for sufficiently large weights

For each \(i\in\{1,2,3\}\), there are level-one discrete automorphic representations of \(H\) with real discrete-series infinitesimal character \(ku_i\) for all sufficiently large integers \(k\).

**Proof.** Use the fixed-level, varying-weight Plancherel theorem of [Shin, Theorem 4.11](https://math.berkeley.edu/~swshin/Plancherel.pdf#page=22), with the discrete-series and Euler–Poincaré normalizations of [Example 3.8 and Lemma 3.10](https://math.berkeley.edu/~swshin/Plancherel.pdf#page=15).

The group \(H\) has trivial center and admits discrete series. The coefficient highest weights \(ku_i-\rho_H\) tend to infinity in every simple-coroot direction.

Take a fixed finite prime for the local Plancherel test and use its spherical unit. At the remaining finite primes use the level-one unit. With hyperspecial volume one, the spherical unit has positive Plancherel mass.

The theorem gives a positive leading asymptotic for the level-one discrete-series packet count, with multiplicity, proportional to
\[
\dim V_{ku_i-\rho_H}.
\]

For type \(C_4\), Weyl's dimension formula gives
\[
\dim V_{ku-\rho_H}
=
k^{16}
\frac{\displaystyle
\prod_{a=1}^4u_a
\prod_{a<b}(u_a^2-u_b^2)}
{\displaystyle
\prod_{a=1}^4(\rho_H)_a
\prod_{a<b}\bigl((\rho_H)_a^2-(\rho_H)_b^2\bigr)}.
\tag{6.3}
\]

For the three vectors in (6.2), the exact dimensions are

| Source vector | Dimension |
|---|---:|
| \(u_1\) | \(19\,779\,228\,k^{16}\) |
| \(u_2\) | \(299\,130\,300\,k^{16}\) |
| \(u_3\) | \(279\,351\,072\,k^{16}\) |

The positive asymptotic proves the assertion. \(\square\)

The same weight-aspect principle is developed in [Shin–Templier, Theorem 9.19](https://arxiv.org/pdf/1208.1945#page=83) and [Dalal, Theorem 8.1.1](https://arxiv.org/pdf/1910.10800#page=54).

Proposition 3 supplies no effective threshold. The next section gives an explicit source at \(k=3\) by a different argument.

## 7. An explicit source from four elliptic eigenforms

This section uses additional classical-group inputs from Taïbi's *The Euler characteristic of \(\ell\)-adic local systems on \(\mathcal A_n\)*. We assume the results cited below with their classification and stabilization prerequisites, as discussed in [Taïbi, §1.6](https://arxiv.org/pdf/2510.00656v2#page=24).

These inputs supply a concrete source representation for Theorem 1.

### 7.1. Two orthogonal rank-four blocks

Choose normalized level-one elliptic cuspidal Hecke eigenforms
\[
f_{64},\quad f_{46},\quad f_{22},\quad f_{16}
\]
of the indicated classical weights.

The required spaces are nonzero. The elements
\[
\Delta E_4^{13},\qquad
\Delta E_4^7E_6,\qquad
\Delta E_4E_6,\qquad
\Delta E_4
\]
are respective witnesses of nonemptiness. Choose eigenforms in these spaces.

Write \(\pi_w\) for the unitary \(\mathrm{PGL}_2\)-representation associated with \(f_w\).

Form the level-one parameters
\[
\Pi_A=\pi_{64}\boxtimes\pi_{46},\qquad
\Pi_B=\pi_{22}\boxtimes\pi_{16}.
\]

By [Taïbi, Proposition 3.5.2](https://arxiv.org/pdf/2510.00656v2#page=54), these are self-dual cuspidal rank-four blocks of orthogonal type. The same proposition identifies their actual lifted \(\mathrm{Spin}_4\)-classes through
\[
\mathrm{Spin}_4\simeq\mathrm{SL}_2\times\mathrm{SL}_2.
\]

We order the factors in each pair with the larger elliptic weight first.

The positive infinitesimal coordinates of a tensor block from weights \(a>b\) are
\[
\left(\frac{a+b-2}{2},\frac{a-b}{2}\right).
\]
Thus the coordinates of the two blocks are respectively
\[
(54,9),\qquad (18,3).
\tag{7.1}
\]

Consider the discrete classical-group parameter of total rank nine
\[
\psi=\mathbf1[1]\boxplus\Pi_A[1]\boxplus\Pi_B[1].
\tag{7.2}
\]

It is unramified at every finite prime. Its positive infinitesimal coordinates, arranged in decreasing order, are
\[
\tau=(54,18,9,3)=3L.
\tag{7.3}
\]

### 7.2. The real holomorphic label and multiplicity

The corresponding genus-four holomorphic weight is
\[
m=(55,20,12,7),
\]
since
\[
(m_1-1,m_2-2,m_3-3,m_4-4)=\tau.
\]

In particular \(m_4\ge5\) and \(\sum m_i=94\) is even.

Every Arthur string in (7.2) has length one. By [Taïbi, Lemma 3.1.8](https://arxiv.org/pdf/2510.00656v2#page=30), the global Arthur character is trivial.

The holomorphic real discrete-series label in the ordered rotation coordinates is
\[
(z_1,z_2,z_3,z_4)\longmapsto z_2z_4.
\tag{7.4}
\]

See [Taïbi, the proof of Corollary 7.2.2](https://arxiv.org/pdf/2510.00656v2#page=138).

The first rank-four block occupies positions \(1,3\) in (7.3), and the second occupies positions \(2,4\). Their global component generators therefore act through the sign vectors
\[
(-,+,-,+),\qquad (+,-,+,-).
\]

The character (7.4) takes value \(+1\) on both vectors. Its restriction to the global component group is exactly the trivial Arthur character.

The odd-dimensional constituent \(\mathbf1[1]\) is tempered. Hence both conditions of [Taïbi, Theorem 7.2.1](https://arxiv.org/pdf/2510.00656v2#page=137) hold.

We obtain a holomorphic eigenline for the full level-one \(\mathrm{PGSp}_8\) Hecke algebra, and consequently a level-one discrete automorphic source \(\sigma\) with the required real infinitesimal character. Passing to the full real group produces the corresponding member of the packet in §3.4.

The identification of its full finite Hecke character uses the lifted classes of [Taïbi, Proposition 3.4.7 and its proof](https://arxiv.org/pdf/2510.00656v2#page=52), together with Proposition 3.5.2.

In particular, for every prime \(p\), \(s_p(\sigma)\) is the conjugacy class of the image of
\[
\bigl(
s_p(\pi_{64}),s_p(\pi_{46}),
s_p(\pi_{22}),s_p(\pi_{16})
\bigr)
\tag{7.5}
\]
under the block inclusion
\[
\frac{\mathrm{SL}_2^4}{\Delta\mu_2}
\longrightarrow \mathrm{Spin}_9.
\tag{7.6}
\]

Here the two \(\mathrm{Spin}_4\)-blocks act on orthogonal four-dimensional summands of a nine-dimensional quadratic space, with the remaining line fixed. The kernel of multiplication on the two spin blocks identifies their two central kernel elements, giving the diagonal \(\mu_2\) in (7.6).

### Corollary 4. Explicit level-one \(F_4\) occurrence

Assume the inputs of Theorem 1 and the Taïbi results used in this section.

For every choice of the four normalized elliptic eigenforms above, there exists a level-one cuspidal automorphic representation of split \(F_4\) whose real component is discrete series of infinitesimal character
\[
W_G(54,18,9,3)
\]
and whose normalized Satake class at every finite prime is the image under \(j\) of the class (7.5)–(7.6).

**Proof.** Section 6 verifies the coefficient regularity conditions at \(k=3\). Sections 7.1–7.2 supply the source. Apply Theorem 1. \(\square\)

### 7.3. The same construction for odd \(k\ge3\)

The preceding calculation also gives an explicit subfamily.

For any odd integer \(k\ge3\), take elliptic eigenforms of weights
\[
21k+1,\qquad 15k+1,\qquad 7k+1,\qquad 5k+1.
\tag{7.7}
\]

These are even and at least sixteen. Every even elliptic weight \(w\ge16\) has a nonzero level-one cusp space, since \(w-12\) is an even integer at least four and can be written as \(4a+6b\) with \(a,b\ge0\).

The two ordered tensor blocks now have positive coordinates
\[
(18k,3k),\qquad(6k,k).
\]

They again occupy positions \(1,3\) and \(2,4\). The holomorphic weight becomes
\[
(18k+1,6k+2,3k+3,k+4).
\]
Its sum is \(28k+10\), and its last entry is at least five.

The component-group sign calculation is unchanged. The same Taïbi inputs and Theorem 1 therefore yield the corresponding level-one \(F_4\) occurrences for every odd \(k\ge3\).

### 7.4. An arithmetic lift of the explicit spin classes

Fix a prime \(\ell\) and an identification
\[
\iota:\overline{\mathbf Q}_\ell\xrightarrow{\sim}\mathbf C.
\]
Use geometric Frobenius and write \(\chi_\ell\) for the cyclotomic character, so that
\[
\chi_\ell(\operatorname{Frob}_p)=p^{-1}
\qquad(p\ne\ell).
\]

For a level-one elliptic eigenform \(f_w\), let \(R_w\) be its Deligne representation in the convention
\[
\det R_w=\chi_\ell^{1-w},
\]
with geometric Frobenius polynomial
\[
X^2-a_p(f_w)X+p^{w-1}.
\]

Define
\[
R'_w=R_w\otimes\chi_\ell^{(w-2)/2}.
\tag{7.8}
\]

All the exponents in (7.8) are integral, and
\[
\det R'_w=\chi_\ell^{-1}
\tag{7.9}
\]
for every \(w\) in (7.5) or (7.7).

Let
\[
\mathcal D=
\left\{(g_1,g_2,g_3,g_4)\in\mathrm{GL}_2^4:
\det g_1=\det g_2=\det g_3=\det g_4\right\}.
\]

There is a natural algebraic identification
\[
\mathcal D/\Delta\mathbf G_m
\simeq
\mathrm{SL}_2^4/\Delta\mu_2.
\tag{7.10}
\]

Over an algebraically closed field, one divides all four matrices by a common square root of their determinant. The two square roots differ by the diagonal sign, so the resulting class is well-defined. The algebraic identification follows from the central isogeny
\[
\mathbf G_m\times\mathrm{SL}_2^4\longrightarrow\mathcal D.
\]

By (7.9), the tuple of four representations \(R'_w\) takes values in \(\mathcal D\). Compose it with (7.10) and (7.6) to obtain
\[
\rho_{\mathrm{spin}}:
\Gamma_{\mathbf Q}
\longrightarrow
\mathrm{Spin}_9(\overline{\mathbf Q}_\ell).
\tag{7.11}
\]

At every \(p\ne\ell\), the semisimple class of \(R'_w(\operatorname{Frob}_p)\) is \(p^{1/2}\) times the unitary elliptic Satake class. The common scalar disappears under (7.10).

It follows that
\[
\iota\bigl(\rho_{\mathrm{spin}}(\operatorname{Frob}_p)^{\mathrm{ss}}\bigr)
\simeq s_p(\sigma)
\qquad(p\ne\ell).
\tag{7.12}
\]

This construction is compatible with the low-rank spin identifications of [Taïbi, §6.2, Proposition 6.2.1](https://arxiv.org/pdf/2510.00656v2#page=119). The representations involved are unramified away from \(\ell\) and crystalline at \(\ell\). The algebraic constructions preserve these properties.

Composing (7.11) with \(j\) gives an \(F_4\)-valued geometric representation satisfying
\[
\iota\bigl((j\circ\rho_{\mathrm{spin}})
(\operatorname{Frob}_p)^{\mathrm{ss}}\bigr)
\simeq s_p(\pi)
\qquad(p\ne\ell).
\tag{7.13}
\]

The automorphic equality in Corollary 4 holds at every finite prime. Equation (7.13) is the arithmetic comparison away from \(\ell\). We make no additional assertion here identifying a crystalline Frobenius spin sign at \(\ell\).

## 8. A nine-dimensional arithmetic criterion for automatic cuspidality

The representation produced by Theorem 1 is already cuspidal by its discrete occurrence and tempered archimedean component.

There is a separate question about arbitrary automorphic eigenfunctions having the same almost-everywhere finite Satake sequence, without an archimedean hypothesis. On the weight family of §6, a nine-dimensional comparison suffices to answer this question.

### 8.1. The arithmetic hypothesis

Fix a source sequence represented by
\[
t_p\in\widehat H
\]
with real infinitesimal character \(ku_i\), where \(k\ge2\) and \(u_i\) is one of (6.2).

Let
\[
\mathrm{Std}_9:\mathrm{Spin}_9\longrightarrow\mathrm{SO}_9
\longrightarrow\mathrm{GL}_9
\]
be the standard projection.

Assume that there exists a continuous semisimple representation
\[
R_9:\Gamma_{\mathbf Q}\longrightarrow
\mathrm{GL}_9(\overline{\mathbf Q}_\ell)
\]
with the following properties.

1. It is unramified outside finitely many places and de Rham at \(\ell\).
2. At almost every \(p\ne\ell\),
   \[
   \iota\bigl(R_9(\operatorname{Frob}_p)^{\mathrm{ss}}\bigr)
   \simeq \mathrm{Std}_9(t_p).
   \tag{8.1}
   \]
3. The eigenvalues in (8.1) are algebraic numbers of complex absolute value one under the chosen comparison.
4. Its Hodge–Tate weights, counted with multiplicity, are
   \[
   0,\quad \pm k(u_i)_1,\quad\pm k(u_i)_2,\quad
   \pm k(u_i)_3,\quad\pm k(u_i)_4.
   \tag{8.2}
   \]

No irreducibility assumption on \(R_9\) is required.

For the explicit examples of §7 these hypotheses follow directly from the projection of (7.11). Equivalently, the standard representation is the direct sum of the trivial line and the two normalized four-dimensional tensor products.

In applying the criterion to other sources, (8.1)–(8.2) must be supplied independently. A route through the classical classification uses the level-one standard projection for \(\mathrm{PGSp}_8\), the associated \(\mathrm{Sp}_8\) Arthur parameter and the arithmetic comparisons for its general linear blocks. See [Taïbi, §§3.4–3.5](https://arxiv.org/pdf/2510.00656v2#page=48) and [§5.2](https://arxiv.org/pdf/2510.00656v2#page=113).

On this family the nine distinct infinitesimal weights have consecutive gaps at least two. A nontrivial Arthur string would supply consecutive weights differing by one. Thus such strings are excluded. Any use of the general classical arithmetic construction must still check the blockwise algebraic normalization, purity and Hodge–Tate comparison in (8.1)–(8.2).

### Theorem 5. Automatic cuspidality from the standard comparison

Assume (8.1)–(8.2) and the other arithmetic hypotheses of §8.1.

Let \(\phi\) be an automorphic function on split \(F_4\), spherical and a simultaneous spherical Hecke eigenfunction at almost all finite primes, with normalized Satake class
\[
j(t_p)
\]
at those primes.

Then \(\phi\) is cuspidal.

The proof uses the constant-term extraction argument of the [finite general linear cuspidality criterion, §§3.1–3.3](https://github.com/jawest/langlands-atg/blob/main/research/reductive-reciprocity/finite-gl-cuspidality.md#31-the-normalized-constant-term). The remaining argument uses the arithmetic representation \(R_9\) directly.

### 8.2. The four central cocharacters

For each of the four standard maximal parabolics of \(G\), choose the central cocharacter \(\chi\) of its Levi corresponding to the relevant fundamental weight of the dual \(F_4\).

Their doubled coordinates, Weyl orbit sizes and minimum absolute pairings are

| \(2\chi\) | \(|W_G\chi|\) | \(\min_{\mu\in W_G\chi}|\langle2\mu,L\rangle|\) |
|---|---:|---:|
| \((2,2,0,0)\) | 24 | 4 |
| \((4,2,2,0)\) | 96 | 2 |
| \((3,1,1,1)\) | 96 | 2 |
| \((2,0,0,0)\) | 24 | 2 |

For completeness, the doubled orbits consist of all signed permutations of the following patterns.

| \(2\chi\) | Patterns |
|---|---|
| \((2,2,0,0)\) | \((2,2,0,0)\) |
| \((4,2,2,0)\) | \((4,2,2,0)\) |
| \((3,1,1,1)\) | \((3,1,1,1),(2,2,2,0)\) |
| \((2,0,0,0)\) | \((2,0,0,0),(1,1,1,1)\) |

These descriptions follow by applying the extra reflection \(r_4\) to the signed-permutation orbits. The displayed minima follow by pairing the resulting integer vectors with \((18,6,3,1)\).

Since the \(u_i\) are Weyl conjugate, the same minima hold for each \(u_i\).

In particular,
\[
\langle2\mu,ku_i\rangle\ne0
\qquad
(\mu\in W_G\chi).
\tag{8.3}
\]

### 8.3. Extraction of a global quasicharacter

Suppose that \(\phi\) has a nonzero proper constant term. By transitivity of constant terms, we may choose a maximal parabolic \(P=MN\) with nonzero constant term.

After a right translation, its normalized constant term
\[
C(m)=
\delta_P(m)^{-1/2}
\int_{N(\mathbf Q)\backslash N(\mathbf A)}
\phi(nm)\,dn
\]
satisfies \(C(1)\ne0\).

At every retained good prime, let \(T_p\) denote right translation by the central element \(\chi(p)\) in the local Levi.

The normalized Satake constant-term homomorphism identifies the \(G\)-invariant group algebra with its inclusion in the Levi-invariant group algebra. Applying the polynomial relation of \(e^\chi\) over the \(W_G\)-invariants yields
\[
\prod_{\mu\in W_G\chi}
\bigl(T_p-e^\mu(t_p)\bigr)C=0.
\tag{8.4}
\]

Here we identify the common dual torus through \(j\).

For clarity, the global consequence of (8.4) can be obtained without a spectral decomposition of \(C\).

Project \(C\) to a nonzero character component under the compact norm-one idèle class group. Choose two retained primes with irrational ratio of their logarithms. Their two translation operators satisfy monic polynomial relations with nonzero constant terms by (8.4).

The span of all positive and negative powers of the two translations applied to the projected vector is therefore finite-dimensional. It is stable under the compact norm-one subgroup. The two chosen prime norms generate a dense subgroup of the norm quotient, so continuity makes this finite-dimensional span invariant under the full idèle class group.

A common eigenvector for the commuting translations gives a continuous global Hecke quasicharacter \(\eta\). Applying (8.4) to that eigenvector gives
\[
\eta_p(p)\in
\{e^\mu(t_p):\mu\in W_G\chi\}
\tag{8.5}
\]
at every retained good prime.

The weight selected by (8.5) may vary with \(p\). The quasicharacter \(\eta\) is fixed globally.

### 8.4. Eliminating the norm exponent

Every continuous Hecke quasicharacter of \(\mathbf Q\) can be written
\[
\eta=\epsilon|\cdot|^s,
\]
where \(\epsilon\) has finite order and \(s\in\mathbf C\).

The doubled weights \(2\mu\) are integral vectors in the \(B_4\) coordinates. Hence \(e^{2\mu}(t_p)\) is a monomial in eigenvalues of the standard nine-dimensional parameter.

By the algebraicity and absolute-value hypothesis in §8.1, (8.5) gives
\[
p^{-2s}\in\overline{\mathbf Q}^{\times},
\qquad
|p^{-2s}|=1
\tag{8.6}
\]
at every good prime. In particular \(\operatorname{Re}(s)=0\).

Choose three distinct retained primes \(p_1,p_2,p_3\). Their real logarithms are linearly independent over \(\mathbf Q\).

If \(1,-2s\) were linearly independent over \(\mathbf Q\), the complex six exponentials theorem applied to these two numbers and the three logarithms would make at least one of
\[
p_1,p_2,p_3,\quad p_1^{-2s},p_2^{-2s},p_3^{-2s}
\]
transcendental. This contradicts (8.6).

For the six exponentials theorem, see [Waldschmidt, *Open Diophantine Problems*, discussion of the six exponentials theorem](https://webusers.imj-prg.fr/~michel.waldschmidt/articles/pdf/AcadSinica-10-2003.pdf#page=43).

It follows that \(s\in\mathbf Q\). Together with \(\operatorname{Re}(s)=0\), this gives
\[
s=0.
\tag{8.7}
\]

Thus \(\eta\) has finite order. Let \(m\ge1\) be its order.

Raising (8.5) to the power \(2m\) now yields
\[
\prod_{\mu\in W_G\chi}
\bigl(1-e^{2m\mu}(t_p)\bigr)=0
\tag{8.8}
\]
at every retained good prime.

### 8.5. A virtual character of the standard nine-dimensional representation

Write
\[
x_a=e^{e_a}(t),\qquad 1\le a\le4.
\]

On the standard representation the torus eigenvalues are
\[
1,\ x_1,x_1^{-1},\ldots,x_4,x_4^{-1}.
\]

Because \(2m\mu\in\mathbf Z^4\), the function
\[
Q_{\chi,m}(t)=
\prod_{\mu\in W_G\chi}
\bigl(1-e^{2m\mu}(t)\bigr)
\tag{8.9}
\]
is an integral Laurent polynomial in the \(x_a\). It is invariant under all signed permutations.

The invariants of independent inversion \(x_a\mapsto x_a^{-1}\) are generated over \(\mathbf Z\) by
\[
y_a=x_a+x_a^{-1}.
\]
Permutation invariance then expresses \(Q_{\chi,m}\) as an integral polynomial in the elementary symmetric functions of the \(y_a\).

On the other hand,
\[
\det(1+z\,\mathrm{Std}_9(t))
=
(1+z)\prod_{a=1}^4(1+y_a z+z^2).
\tag{8.10}
\]

The coefficients on the left are the exterior-power characters of \(\mathrm{Std}_9\). Comparing coefficients successively on the right expresses each elementary symmetric function of the \(y_a\) as an integral polynomial in those exterior-power characters.

It follows that there is a virtual polynomial representation \(U_{\chi,m}\) of \(\mathrm{GL}_9\) satisfying
\[
\operatorname{tr}U_{\chi,m}(\mathrm{Std}_9(t))
=
Q_{\chi,m}(t).
\tag{8.11}
\]

This is the point at which doubling the weights removes the need for a sixteen-dimensional spin comparison.

### 8.6. The Hodge–Tate contradiction

Write the virtual representation as
\[
U_{\chi,m}=U^+-U^-.
\]

Equations (8.1), (8.8) and (8.11) imply equality of Frobenius traces
\[
\operatorname{tr}U^+(R_9)(\operatorname{Frob}_p)
=
\operatorname{tr}U^-(R_9)(\operatorname{Frob}_p)
\]
at almost every prime.

Chebotarev density and Brauer–Nesbitt give an equality of semisimplifications
\[
U^+(R_9)^{\mathrm{ss}}
\simeq
U^-(R_9)^{\mathrm{ss}}.
\tag{8.12}
\]

Both sides are de Rham. Hodge–Tate weight multiplicities are additive in short exact sequences and compatible with the polynomial representation operations used to construct \(U^\pm\).

Taking the Hodge–Tate character of (8.12), and using (8.2), gives the Laurent polynomial identity
\[
\prod_{\mu\in W_G\chi}
\left(1-X^{mk\langle2\mu,u_i\rangle}\right)
=0
\quad\text{in }\mathbf Z[X,X^{-1}].
\tag{8.13}
\]

By (8.3) every exponent is nonzero. Each factor in (8.13) is therefore a nonzero Laurent polynomial, and their product is nonzero because \(\mathbf Z[X,X^{-1}]\) is an integral domain.

This contradiction excludes the assumed nonzero proper constant term and proves Theorem 5. \(\square\)

### 8.7. Arithmetic scope

Theorem 5 uses a single nine-dimensional arithmetic comparison. Its proof forms a virtual polynomial representation after the finite order of the extracted quasicharacter is known.

It requires neither automorphy of the resulting polynomial functors nor a separate general linear reciprocity statement for each of them. The arithmetic comparison in §8.1 is essential.

For the explicit sources of §7, the standard projection of the constructed spin representation supplies this comparison. Hence the automatic cuspidality statement applies to every automorphic eigenfunction sharing their almost-everywhere pushed Satake sequence.

## 9. Scope and dependencies

The results have the following distinct inputs and conclusions.

| Result | Essential input | Conclusion |
|---|---|---|
| Theorems 1–2 | Ordinary discrete stabilization, real endoscopic transfer, spherical transfer and the regular pseudocoefficient trace formula | Exact level-one \(F_4\) occurrence from an actual \(\mathrm{PGSp}_8\) source |
| Proposition 3 | Fixed-level weight-aspect Plancherel theorem | Nonempty source packets for all sufficiently large weights on the displayed ray |
| Corollary 4 and §7.3 | The preceding existence theorem and the cited Taïbi classical-group results | Explicit sources at \(k=3\) and every odd \(k\ge3\) |
| Section 7.4 | Deligne representations and the compatible lifted source classes | Geometric \(\mathrm{Spin}_9\)- and \(F_4\)-valued representations with Frobenius comparison for \(p\ne\ell\) |
| Theorem 5 | The standard nine-dimensional arithmetic comparison, the constant-term translation argument and the six exponentials theorem | Cuspidality of arbitrary automorphic eigenfunctions with the specified good Satake sequence |

The main existence proof uses ordinary stabilization twice. The first application isolates the \(B_4\) endoscope by a difference of real packet averages. The second application is justified by the Tate–Nakayama cancellation of every proper transfer on \(H\). The resulting identity gives nonvanishing at the exact pushed finite sequence.

Several boundaries remain.

- The real target member is localized to a four-member fibre. The argument does not establish occurrence of an individually prescribed generic member.
- The source multiplicity counts combine every source Satake sequence with the same \(F_4\)-image. The standard nine-dimensional shadow alone does not recover the central spin signs.
- The explicit arithmetic representations factor through proper subgroups of \(F_4\). The results do not address existence for arbitrary Zariski-dense \(F_4\)-valued geometric representations.
- The arithmetic comparison away from \(\ell\) in §7.4 is separate from the all-prime automorphic Satake identity.
- The argument is a mathematical proof conditional on the specified inputs. It makes no claim of a completed Lean formalization of stabilization, endoscopic transfer or the existence theorem.

The result establishes a positive endoscopic case of the reductive existence problem on split \(F_4\). A general reductive reciprocity theorem would require further mechanisms beyond this endoscopic locus.
