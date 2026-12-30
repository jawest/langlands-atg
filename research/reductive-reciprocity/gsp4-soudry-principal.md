# Soudry and principal packets for split $\mathrm{GSp}_4$

## Ordinary parameters, monodromy and geometric realizations

### Abstract

For a Soudry parameter $\pi[2]$ over a number field, each finite selection of nonbase local members occurs with discrete multiplicity one. The empty selection gives the unique residual product. A nonbase finite member requires monodromy of rank two at a nonsplit place and rank one at a split place. We characterize geometric symplectic realizability of these ordinary finite parameters by projections of a Bloch–Kato localization image. Symmetric extension classes give realizations for every coefficient prime when the inducing ratio has finite image, and at primes in the regular CM range of Newton–Thorne. Both constructions assume that the shifted inducing character is algebraic and include places dividing the coefficient prime. At infinity we specify the actual Weil parameters separately. For the principal parameter $\eta[4]$ we prove the singleton assertion and construct nonsplit arithmetic realizations with the same ordinary finite parameters as the semisimple Tate string. The automorphic conclusions use the classification and stabilization inputs specified in §1.

## 1. Classification, comparison and hypotheses

Let $F$ be a number field, $\mathbf A_F$ its adèles, $C_F=F^\times\backslash\mathbf A_F^\times$, $G=\mathrm{GSp}_{4/F}$ split, and $\operatorname{sim}$ its similitude. Write $\nu_F=|\cdot|_{\mathbf A_F}$ and $\nu_v=|\cdot|_v$. Use normalized parabolic induction and ordinary local Langlands normalization. In the dual realization $\widehat G=\mathrm{GSp}_4(\mathbf C)$ the four-dimensional defining representation is spin.

Fix a unitary central character $\chi$. In the convention of the discrete spectrum modulo the positive real split center, first remove the common imaginary norm exponent by a twist through $\operatorname{sim}$, then restore it. The restriction of $\operatorname{sim}$ to a scalar $z$ is $z^2$.

### 1.1. The six elliptic types

Write $A[d]$ for a cuspidal GL factor tensored with the degree-$d$ irreducible representation of the Arthur $\mathrm{SL}_2$. Write
$$
P_d=\bigoplus_{k=0}^{d-1}\nu^{(d-1)/2-k},\qquad P=P_2.
$$
Here $P_d$ evaluates the Arthur factor. At finite places this factor alone has zero Deligne operator. In the table, $U_A$ denotes the ordinary parameter of the local GL factor $A$. Direct sums in the evaluation column describe the evaluated spin parameter. A local member of an Arthur packet can have a different ordinary parameter.

| Type | Elliptic parameter and conditions | Evaluated spin | Global component quotient | Global sign on the generator |
|---|---|---|---|---|
| General | $\Pi[1]$, cuspidal $\mathrm{GL}_4$ of $\chi$-symplectic type | $U_\Pi$ | $1$ | $1$ |
| Yoshida | $\pi_1[1]\boxplus\pi_2[1]$, distinct cuspidal planes with $\omega_{\pi_i}=\chi$ | $U_{\pi_1}\oplus U_{\pi_2}$ | $C_2$ | $1$ |
| Soudry | $\pi[2]$, cuspidal $\chi$-orthogonal plane as in §2 | $U_\pi\otimes P$ | $1$ | $1$ |
| Saito–Kurokawa | $\pi[1]\boxplus\eta[2]$, cuspidal plane with $\omega_\pi=\eta^2=\chi$ | $U_\pi\oplus\eta P$ | $C_2$ | $\varepsilon(1/2,\pi\otimes\eta^{-1})$ |
| Howe–Piatetski–Shapiro | $\eta_1[2]\boxplus\eta_2[2]$, $\eta_1\ne\eta_2$, $\eta_i^2=\chi$ | $\eta_1P\oplus\eta_2P$ | $C_2$ | $1$ |
| Principal or one-dimensional | $\eta[4]$, $\eta^2=\chi$ | $\eta P_4$ | $1$ | $1$ |

All factors are in unitary normalization. In the first row the defining condition is $\Pi^\vee\chi\simeq\Pi$ and a pole at $1$ of the partial exterior square twisted by $\chi^{-1}$. In a $C_2$ row the product of the local packet characters, pulled back to the global group, must have the displayed value on the generator. A trivial component quotient imposes no such parity test. It alone does not determine the number of local entries.

The list is [Gee–Taïbi, Remark 6.1.8(a)–(f), pp. 508–509](https://www.numdam.org/item/10.5802/jep.99.pdf#page=41). We use their [Theorems 2.6.1 and 3.1.1](https://www.numdam.org/item/10.5802/jep.99.pdf#page=19) for the square-character reduction and local character identities, their [Remark 2.8.2 and Proposition 7.2.1](https://www.numdam.org/item/10.5802/jep.99.pdf#page=43) for the archimedean tempered normalization, and [Theorem 7.4.1, especially (7.4.3)](https://www.numdam.org/item/10.5802/jep.99.pdf#page=45) for the parameter-separated discrete spectrum. These are named inputs, including the Arthur and Mœglin–Waldspurger stabilization dependencies discussed by [Gee–Taïbi, p. 472](https://www.numdam.org/item/10.5802/jep.99.pdf#page=5). The conclusions below are relative to those identities. We give the local normalization checks needed here in §3. The other four rows provide the comparison with the two types studied in this paper.

### 1.2. Arithmetic conventions

Fix a rational prime $\ell$ and an isomorphism $\iota:\overline{\mathbf Q}_\ell\to\mathbf C$. A geometric representation is continuous, unramified outside a finite set and de Rham at the places above $\ell$. Allow finite extension of its coefficient field $L/\mathbf Q_\ell$. All dimensions of cohomology groups with $L$-coefficients are over $L$. Use geometric Frobenius and the cyclotomic character $\varepsilon_\ell$, so
$$
\varepsilon_\ell(\operatorname{Frob}_v)=q_v^{-1}\quad(v\nmid\ell),\qquad
\mathrm{WD}_v(L(j))=\nu_v^j
$$
at every finite place, including those above $\ell$ by potentially semistable comparison. Frobenius semisimplification retains $N$. We use the convention $r(\Phi)Nr(\Phi)^{-1}=q_v^{-1}N$ for geometric Frobenius $\Phi$.

For an integer $w$, comparison in arithmetic normalization means that the ordinary spin representation is twisted by $\nu_v^{-w/2}$ and its multiplier by $\nu_v^{-w}$. The arithmetic assertion for a given packet member is existence of a geometric four-dimensional representation with a perfect alternating pairing of the prescribed multiplier and with the prescribed Frobenius-semisimplified Weil–Deligne (WD) pair at **every finite place**. The construction uses rank-one class field theory, induction, exact local WD functors, and the Selmer inputs below. It does not require a general conjectural reciprocity theorem for higher-rank groups.

## 2. Soudry occurrence and the unique residual product

Let $E/F$ be quadratic with quadratic character $\xi$ and nonidentity automorphism $c$. Let $\theta$ be a unitary Hecke character of $E$ with
$$
\theta^c\ne\theta,\qquad \theta|_{C_F}=\chi.
$$
Put $\pi=\operatorname{AI}_{E/F}\theta$ and $\psi=\pi[2]$. Then
$$
\omega_\pi=\chi\xi,\qquad \pi^\vee\otimes\chi\simeq\pi,\qquad
\pi\otimes\xi\simeq\pi.
$$
The two inducing lines carry the cross-pairing of a symmetric form with multiplier $\chi$. The determinant has the extra factor $\xi$ from interchange of the lines. Tensoring with the alternating Arthur plane gives the required symplectic sign. Conversely [Gee–Taïbi, Remark 6.1.8(c)](https://www.numdam.org/item/10.5802/jep.99.pdf#page=42) identifies exactly these cuspidal orthogonal planes in the self-dual parameter space. The ratio $\omega_\pi/\chi$ recovers $E$ and induction recovers $\theta$ up to conjugation.

For cuspidality and finite local induction use [Henniart, Theorems 3–6 and §3](https://numdam.org/item/10.24033/bsmf.2622.pdf#page=6). At infinity use Weil induction. Equivalently, base change gives the two characters over $E_v$, and the determinant fixes the extensions in the nonsplit invariant real case.

Define
$$
D(\theta)=\{v:\theta_v^c=\theta_v\}.
$$
At a split place $c$ interchanges the two local factors. The set can be infinite. By §3 there is one base entry everywhere, with **one additional entry** precisely on $D(\theta)$. Write $\Pi_T$ for the restricted product choosing the additional entry exactly at a finite subset $T\subset D(\theta)$, including archimedean places if desired.

**Theorem 2.1.** With the classification inputs of §1 these are the discrete members and
$$
m_{\rm disc}(\Pi_T)=1,\qquad m_{\rm cusp}(\Pi_T)=\mathbf1_{T\ne\varnothing}.
$$
The all-base product is residual. There is no global parity restriction.

**Proof.** The global component quotient is trivial. With the multiplicity-free local entries in §3, the discrete formula gives every such product once. At almost all places the base entry is spherical and any additional entry is nonspherical, as is also evident from the nonzero finite $N$ in the table. Thus only finite changes occur. We establish residual occurrence and uniqueness independently of a global square root of $\chi$.

### 2.1. The rank-one residue

Use the maximal parabolic with Levi $\mathrm{GL}_2\times\mathrm{GSpin}_1$ in $\mathrm{GSpin}_5$ coordinates. This is the Klingen parabolic in $\mathrm{GSp}_4$ coordinates. For
$$
K(a,B)=\operatorname{diag}(a,B,\det(B)/a)
$$
take $g=aB/\det B$ and $b=\det B/a$. Then $b^2\det g=\det B$ and the parabolic half-modulus is $|\det g|$. In particular the normalized inducing datum
$$
\mathcal I(s)=\operatorname{Ind}_{P(\mathbf A_F)}^{G(\mathbf A_F)}
       ((\pi|\det|^s)\boxtimes\chi)
$$
corresponds on the Klingen Levi to
$$
(\xi\nu_F^{2s})\boxtimes(\pi\otimes\xi^{-1})|\det|^{-s}
\simeq(\xi\nu_F^{2s})\boxtimes\pi|\det|^{-s}.
$$
The spin support at good places is $\pi\nu^s\boxplus\pi^\vee\chi\nu^{-s}$.

We spell out the specialization of [Hundley–Sayag, Proposition 18.0.4 and Remark 18.0.5](https://arxiv.org/pdf/1110.6788#page=57) and [§19.3, pp. 61–63](https://arxiv.org/pdf/1110.6788#page=61). Their surrounding descent construction imposes rank and square-class restrictions. Here the calculation uses $m=2$ and works for either square class. The unramified standard intertwining operators give the factor
$$
\frac{L^S(2s,\pi,\operatorname{Sym}^2\otimes\chi^{-1})}
 {L^S(2s+1,\pi,\operatorname{Sym}^2\otimes\chi^{-1})}.
$$
At every excluded place $\pi_v$ is tempered by unitary Weil induction. The intertwining integral in the positive chamber is holomorphic at $s=1/2$ and nonzero as an operator. Nonvanishing can also be seen on sections supported on the open cell. Choose such sections with nonzero values under the local operators. These local facts use temperedness and the positive exponent, with no square-class condition.

The good-place identity
$$
\operatorname{Sym}^2(\operatorname{Ind}\theta)\chi^{-1}
 \simeq\mathbf1\oplus\operatorname{Ind}(\theta/\theta^c)
$$
gives
$$
L^S(z,\pi,\operatorname{Sym}^2\otimes\chi^{-1})
 =\zeta_F^S(z)L_E^{S_E}(z,\theta/\theta^c),
$$
where $S_E$ lies over $S$. The second factor is regular and nonzero at one by Hecke nonvanishing, since $\theta/\theta^c\ne1$. The denominator at $s=1/2$ is finite and nonzero. The global intertwiner therefore has a simple pole for suitable sections.

The constant term in normalized coordinates is $f_s+M(s)f_s$. The first summand is holomorphic. The residue of the second is nonzero with the sole cuspidal exponent $-1/2$. Cuspidality of the inducing datum eliminates nonassociate cuspidal constant terms. Langlands' square-integrability criterion gives a nonzero residual occurrence, as in [Hundley–Sayag, pp. 57–58](https://arxiv.org/pdf/1110.6788#page=58). Its good support puts it in the indicated discrete parameter. For square $\chi$ one can also untwist and apply [Schmidt, Lemma 1.2](https://sites.math.unt.edu/~schmidt/papers/CAP_paramodular.pdf#page=7).

### 2.2. Why every residual member is the base product

Take an actual irreducible subspace of the discrete spectrum with nonzero proper constant term. Choose a proper parabolic minimal by inclusion with a nonzero constant-term map there. Transitivity of constant terms makes its Levi values cuspidal. Normalize once by $\delta_P^{-1/2}$.

Here the direction of the resulting map matters. The left Levi center acts locally finitely on constant terms. Starting from a nonzero compact-finite vector, project to a surviving generalized exponent and apply differences of central translates to lower the polynomial degree until a genuine eigenvector survives. These are finite linear combinations of left central translations on the constant-term space. Since they commute with the right action and the initial vector generates, the resulting map has that central character on the whole generated module. After removing the real exponent project the now square-integrable cuspidal Levi values onto a surviving irreducible summand. In the compact induction picture projection commutes with the Levi action and its derivatives, hence with the right group action by Iwasawa decomposition. One obtains a nonzero equivariant map **into** normalized induction, injective by irreducibility. Compare [Langlands, Lemmas 3–6 and pp. 3–4](https://publications.ias.edu/sites/default/files/notion-ps.pdf#page=3).

At good places the real exponents in spin are $1/2,1/2,-1/2,-1/2$. The Borel would give character slots only. The other maximal Levi gives two characters and one plane. A unitary cuspidal GL2 block at a good place has exponent spread strictly less than one by unitary generic GL2 classification. Thus after its common twist both slots must lie in the same exponent group. The central character fixes this common shift globally. Comparing each exponent group after untwisting, GL uniqueness would decompose a cuspidal plane into characters in either of the two excluded cases. See [Jacquet–Shalika II, Theorems 4.2 and 4.4](https://www.math.columbia.edu/~hj/On%20Euler%20products%20II.pdf#page=31).

On the remaining Levi the scalar factor is forced by the central character. The negative-chamber criterion for a square-integrable form forces the plane on the inducing side to have exponent $-1/2$. GL uniqueness identifies it with $\pi|\det|^{-1/2}$. The local negative standard module has a unique irreducible subrepresentation, the Langlands quotient of the opposite positive standard module by temperedness and $\pi^\vee\chi\simeq\pi$. This is precisely the base entry of §3.

The only possible residual isomorphism class is therefore $\Pi_\varnothing$. Its occurrence was just proved. Discrete multiplicity one precludes another residual copy or a cuspidal copy of the same class. This proves Theorem 2.1. $\square$

## 3. Ordinary parameters of local Soudry members

Let $U_v$ be the two-dimensional ordinary Weil parameter of $\pi_v$. At finite places it has zero Deligne operator. Put
$$
P_v=(\operatorname{diag}(\nu_v^{1/2},\nu_v^{-1/2}),0),
\qquad
S_v=(\operatorname{diag}(\nu_v^{1/2},\nu_v^{-1/2}),E_{12}).
$$
At infinity put $P_v=\nu_v^{1/2}\oplus\nu_v^{-1/2}$. A character multiplying a parameter twists every summand. The base point has ordinary parameter $U_v\otimes P_v$ in all cases. The local multiplier is always $\chi_v$. Suppress $v$ on the characters when convenient.

### 3.1. Finite places

In the field case write $\xi=\xi_{E_v/F_v}$. For invariant inducing data in that case local Hilbert 90 and extension of a character from the norm subgroup give $\theta_v=\sigma\circ N_{E_v/F_v}$.

| Quadratic algebra and inducing data | Base type and spin | Additional type and spin | Ranks of $N$ |
|---|---|---|---|
| Field, $\theta^c\ne\theta$ | IXb, $U_v\otimes P_v$ | None | $0$ |
| Field, $\theta=\sigma\circ N$ | Vd, $\sigma P_v\oplus\sigma\xi P_v$ | Va*, $\sigma S_v\oplus\sigma\xi S_v$ | $0,2$ |
| Split, $\theta_1\ne\theta_2$ | IIIb, $\theta_1P_v\oplus\theta_2P_v$ | None | $0$ |
| Split, $\theta_1=\theta_2=\sigma$ | VId, $2\sigma P_v$ | VIc, $\sigma P_v\oplus\sigma S_v$ | $0,1$ |

The names use the corresponding standard twists. For trivial central character these are [Schmidt, Table 3, pp. 15–16](https://sites.math.unt.edu/~schmidt/papers/CAP_paramodular.pdf#page=15). A local square root permits twisting to that calculation. Both invariant rows have $\chi_v=\sigma^2$ and reduce to the indicated Howe–Piatetski–Shapiro local calculations. The nonsplit additional member Va* shares its ordinary parameter with the generic Va. Only Va* belongs to this Arthur packet.

At a nonsquare place apply [Gee–Taïbi, Theorem 3.1.1 and §3.3](https://www.numdam.org/item/10.5802/jep.99.pdf#page=23). Their (3.3.1) selects the positive Langlands quotient in the irreducible Weil case. In the split distinct case the unitary degenerate induction is irreducible. In the coordinates of §2.1 its inducing character on the Klingen line is $\theta_1/\theta_2$ and the plane is the character $\theta_2\circ\det$, giving the two displayed $P_v$ pairs. These descriptions also identify the base entries with the local quotients used in §2.

### 3.2. Real places

Write $I_j=\operatorname{Ind}_{W_{\mathbf C}}^{W_{\mathbf R}}(z/|z|)^j$ and $I_0=1\oplus\operatorname{sgn}$. At a field place write $\theta(z)=(z/|z|)^j\nu_{\mathbf C}(z)^{it}$, with $\nu_{\mathbf C}(z)=|z|^2$. For $j\ne0$ replace $\theta$ by its conjugate if necessary so $j>0$.

| Inducing data | Base spin | Additional spin |
|---|---|---|
| Field, $j>0$ | $\nu_{\mathbf R}^{it}(I_j\otimes P_v)$ | None |
| Field, $\theta=\sigma\circ N$ | $\sigma(P_v\oplus\operatorname{sgn}P_v)$ | $\sigma(I_1\oplus I_1)$ |
| Split, $\theta_1\ne\theta_2$ | $(\theta_1\oplus\theta_2)\otimes P_v$ | None |
| Split, $\theta_1=\theta_2=\sigma$ | $2\sigma P_v$ | $\sigma(P_v\oplus I_1)$ |

The square-character rows follow from [Schmidt, Table 3](https://sites.math.unt.edu/~schmidt/papers/CAP_paramodular.pdf#page=15) by twisting. In the nonsplit invariant row the additional member is the twist of the full-group limit denoted $D^{\rm hol}(1,0)$, with the antiholomorphic partner on restriction to the positive component. Here $I_1\otimes\operatorname{sgn}\simeq I_1$.

#### The nonsquare irreducible row and the limit $j=1$

After removing the norm phase, $\chi_v=\operatorname{sgn}^j$. Directly from induction,
$$
\det I_j=\operatorname{sgn}^{j+1}.
$$
Thus in the nonsquare case $j$ is odd. [Gee–Taïbi, p. 492](https://www.numdam.org/item/10.5802/jep.99.pdf#page=25) write $I^{\rm GT}_a=I_{2a}$. In their nonsquare irreducible case read $a\in \tfrac12+\mathbf Z_{\ge0}$ in place of integral $a$. In the discrete tempered globalization on [p. 510](https://www.numdam.org/item/10.5802/jep.99.pdf#page=43) the determinant likewise has exponent $2a+1$, consistent with the weight $2a+1$ there.

Here is a check at the singular endpoint. Write $D(j)$ for the real GL2 discrete series with parameter $I_j$, setting $D(0)=1\times\operatorname{sgn}$, where $\times$ is normalized GL induction. [Badulescu–Renard, §9.2, (9.4), (9.6)–(9.7)](https://www.cmls.polytechnique.fr/perso/renard/juinBR.pdf#page=19) give
$$
[D(j)\nu^{1/2}\times D(j)\nu^{-1/2}]
=[\operatorname{Speh}(D(j),2)]+[D(j+1)\times D(j-1)].
$$
Although [Arancibia–Mœglin–Renard, §6.2](https://arxiv.org/pdf/1507.01432#page=18) starts with $p>n-1$, their [Remark 6.9](https://arxiv.org/pdf/1507.01432#page=21) explicitly extends both (6.2.5) and (6.3.2) to $p=n-1$ by coherent continuation with $\delta(0,0)=1\times\operatorname{sgn}$. This includes $n=2,p=1$.

For the similitude twist the positive standard module has a nongeneric Speh quotient and a generic tempered kernel. Nongenericity follows also from the [real standard-module theorem recalled by Casselman–Shahidi, pp. 561–562](https://www.numdam.org/article/ASENS_1998_4_31_4_561_0.pdf#page=2). In the smooth realization a nonzero Whittaker functional restricts nontrivially to the kernel, since otherwise it would factor through the quotient. Thus the operator fixing that functional restricts to the Whittaker-normalized operator on the kernel, with coefficient $+1$. The quotient inherits the canonical quotient extension of [Gee–Taïbi, §3.2](https://www.numdam.org/item/10.5802/jep.99.pdf#page=21).

For clarity, the two-block swap in $\mathrm{GL}_4$ has determinant $+1$ and is fixed by the duality involution for the pinned alternating matrix. Choose the inducing intertwiner to fix the Levi Whittaker line. In the compact realization it is independent of the exponents $(s,-s)$, which are fixed by the twisted action. The change of variables by that involution in the open-cell integral (3.2.1) preserves the Whittaker normalization. For fixed matching compact-finite tests the induced character identity continues analytically from imaginary $s$ to $1/2$. The bounded nondiscrete transfer constant is one by [Gee–Taïbi, Remark 2.8.2](https://www.numdam.org/item/10.5802/jep.99.pdf#page=19).

At $j=1$ the kernel parameter is $I_2\oplus 1\oplus\operatorname{sgn}$. Its similitude centralizer is the connected torus given by $bc=a^2$ on the three summands. It is bounded and nondiscrete. Its five-dimensional projection is $I_2\oplus1\oplus I_2$, by taking the primitive part of the twisted exterior square. On the derived group the corresponding Siegel induction gives $X_1(1,-1)\oplus X_2(1,-1)$ by [Muić, Theorem 10.4(ii)–(iii), p. 384](https://hrcak.srce.hr/en/file/68583#page=36). These are precisely the two tempered terms on restriction of the Klingen standard module and are exchanged by negative similitude. They account for **one** full-group constituent. Subtracting its character leaves the positive Langlands quotient. For odd $j>1$, [Muić, Theorem 10.1, (10.2)](https://hrcak.srce.hr/en/file/68583#page=30) gives the two full-group discrete-series members for the kernel parameter $I_{j+1}\oplus I_{j-1}$, using the discrete tempered identity of Gee–Taïbi, Proposition 7.2.1. The same subtraction gives the displayed singleton.

#### The nonsquare reducible row

A common twist preserves the inducing ratio up to inversion. Retain $\operatorname{sgn}\nu^{it}$ with arbitrary $t\in\mathbf R$. The interchange of the middle GL2 characters in the real analogue of Gee–Taïbi (3.3.5) has ratio $\operatorname{sgn}\nu^{1+it}$ up to conventions. [Badulescu–Renard, (9.1)–(9.2)](https://www.cmls.polytechnique.fr/perso/renard/juinBR.pdf#page=18) exclude reducibility at this point. At $t=0$ the exponents differ by one and the parities are opposite. A normalized holomorphic invertible interchange in a neighborhood of the point suffices for the transfer.

On $\mathrm{Sp}_4(\mathbf R)$ the unitary degenerate induction is irreducible for $t\ne0$. For $t=0$ its two summands are exchanged by a negative similitude. Indeed complex conjugation interchanges the harmonic bidegrees in the odd-parity case of [Kobayashi–Ørsted–Pevzner, Theorems 8.2–8.3](https://arxiv.org/pdf/1002.3006#page=31). The full-group induction is therefore irreducible in both cases.

### 3.3. Complex places

Here the quadratic algebra is split. Put $u(z)=z/|z|$, so $\nu_{\mathbf C}(z)=|z|^2$.

| Inducing data | Base spin | Additional spin |
|---|---|---|
| $\theta_1\ne\theta_2$ | $(\theta_1\oplus\theta_2)\otimes P_v$ | None |
| $\theta_1=\theta_2=\sigma$ | $2\sigma P_v$ | $\sigma(P_v\oplus u\oplus u^{-1})$ |

For distinct characters the nontrivial unitary ratio gives an irreducible degenerate principal series on the derived group. See [Clare, p. 15, immediately before Theorem 1](https://arxiv.org/pdf/1111.3915#page=15) and the local transfer in Gee–Taïbi §3.3. For equal characters, untwist by $\sigma$ and pass to $\mathrm{SO}_5$. The dual partition is $[2,2]$. [Mœglin–Renard, Example 7.12 with $m=1$](https://arxiv.org/pdf/1604.07328#page=26) and [Theorem 10.1 and §10.1](https://arxiv.org/pdf/1604.07328#page=38) give two irreducible inductions from $\mathrm{GL}_1\times\mathrm{SO}_3$. The first factors have characters $\chi_{1/2,1/2}=\nu_{\mathbf C}^{1/2}$ and $\chi_{1/2,-1/2}=u$, respectively. The trivial $\mathrm{SO}_3$ representation gives the common $P_v$ plane. Each ordinary complex packet is a singleton. The equal-character Arthur packet has two members.

**Boundary at infinity.** A change of real or complex Arthur entry can change the ordinary Weil parameter. The arithmetic constructions in §§4–5 compare all finite places. Neither the good Frobenius classes nor the finite monodromy correction selects the changed archimedean member. For instance $T=\varnothing$ and a singleton $T$ consisting of an invariant infinite place have identical finite parameters and different ordinary parameters there.

## 4. Arithmetic of the Soudry parameter

Fix the integer shift $w$ of §1.2, put $h=w-1$, and assume
$$
\Theta=\theta\nu_E^{-h/2}\quad\text{is algebraic}.
$$
Write $\theta_\ell$ for its arithmetic character and $\lambda_\ell$ for the one corresponding to $\chi\nu_F^{-h}$. The norm on diagonal idèles is squared, which accounts for the exponent $h$. Write $\Gamma_K$ for the absolute Galois group of a number field $K$. Define
$$
U=\operatorname{Ind}_{\Gamma_E}^{\Gamma_F}\theta_\ell,\qquad
\alpha=\theta_\ell/\theta_\ell^c,\qquad
\mu_\ell=\lambda_\ell(-1).
$$
The plane $U$ is absolutely irreducible. It has a symmetric pairing valued in $\lambda_\ell$ and determinant $\lambda_\ell\xi_\ell$, by induction and rank-one comparison.

**Theorem 4.1.** Let $T$ be as in Theorem 2.1 and $S=T_{\rm fin}$. The unique semisimplification compatible with the shifted good spin classes is
$$
\boxed{V^{\rm ev}=U\oplus U(-1),\qquad \mu_\ell=\lambda_\ell(-1).}
\tag{1}
$$
It realizes the ordinary finite parameters if and only if $S=\varnothing$. Allowing geometric symplectic extensions, a realization exists for every coefficient prime if $S$ contains only nonsplit places, or if $\alpha$ has finite image. It also exists under the regular CM hypotheses of §4.6. In full generality the criterion in §4.7 is necessary and sufficient, allowing a finite extension of coefficients.

### 4.1. Good classes, algebraicity and the ordinary pair

The two summands in (1) have weights $h,h+2$. The symmetric form on $U$ gives an alternating cross-pairing between the two summands with multiplier $\mu_\ell$. Indeed, if the symmetric form is $B$, the alternating form is $B(x,y')-B(x',y)$ on $(x,y),(x',y')$, taking account of the Tate line.

For the base entry the two exponents are $-w/2+1/2=-h/2$ and $-w/2-1/2=-h/2-1$. This gives (1) at good places and by rank-one local comparison gives the correct semisimple Weil part at every finite place. We use compatibility of WD with induction and the character correspondence, including potentially semistable comparison above $\ell$. See [Newton–Thorne, notation on rank-one comparison](https://arxiv.org/pdf/1912.11261#page=7) and [Fontaine, Exposé VIII, §2.3.7](https://www.numdam.org/article/AST_1994__223__321_0.pdf#page=20).

Chebotarev and Brauer–Nesbitt force (1) as a semisimplification. Its local nilpotent operator is zero everywhere, since after finite extension each summand is a sum of characters. The table instead requires
$$
r_v=\operatorname{rank}N_v=
\begin{cases}
0 & v\notin S,\\
2 & v\in S,\ E_v/F_v\text{ a field},\\
1 & v\in S,\ E_v\text{ split}.
\end{cases}
\tag{2}
$$
This proves the semisimple assertion.

**Necessity of the algebraicity qualification.** Suppose initially that only a geometric realization of the shifted good classes is given. Include $q=\varepsilon_\ell^{-1}$ in the reductive algebraic envelope of its semisimplification. The condition that the four eigenvalues have the form $\{a,qa,b,qb\}$ is closed. On the finite ordered-eigenvalue cover it is a finite union of pairing equations. By Chebotarev it holds on the entire envelope. As $q$ has infinite image, a cocharacter in the connected center of the identity component has positive $q$-degree. Summing its conjugates under the finite component group gives a cocharacter central in the whole envelope, still of positive degree $d$.

The four grades are $\{i,i+d,j,j+d\}$, $i\le j$. Translate each group element by a generic point of this central torus. A pairing valid for infinitely many translates must pair eigenvalues whose grades differ by $d$ and whose original ratio is $q$. If $i=j$, take the whole bottom grade for the lower plane. If $i<j$ and $j\ne i+d$, take the two lower lines of the pairs. If $j=i+d$, take the grade-$i$ line and the grade-$i+2d$ line twisted by $q^{-1}$. The two middle eigenvalues are then forced by the exterior lines. These are invariant subspaces or twists of them. Equality of characters gives
$$
V^{\rm ss}\simeq U'\oplus U'(-1)
$$
for a geometric plane $U'$. At good Frobenius elements it is the lower pair by absolute value, using unitarity of the inducing characters.

Its trace vanishes at inert good places, so $U'\simeq U'\otimes\xi_\ell$. If reducible, it restricts to a repeated line on $\Gamma_E$. If irreducible, Clifford theory gives two conjugate lines there. For the latter assertion one can diagonalize an intertwiner for the quadratic self-twist, scaled to square one. The subgroup $\Gamma_E$ preserves its eigenlines and the other coset exchanges them. The lines are geometric and hence come from algebraic Hecke characters by rank-one class field theory and local algebraicity, as in [Conrad, *Lifting global representations with local properties*, Appendix B](https://math.stanford.edu/~conrad/papers/locchar.pdf#page=32). At the good places of $E$, taking Frobenius powers according to residue degree compares their unordered sum with $\Theta\oplus\Theta^c$. GL uniqueness after the common real twist excludes the repeated case and recovers $\Theta$ up to $c$. Thus the stated algebraicity is also necessary.

**Comparing the forms.** At any finite place an isomorphism of the full linear WD pairs with matching multiplier can be made an isometry. Pull both alternating forms to the same space and write $B'(x,y)=B(Ax,y)$. Then $A$ is invertible, self-adjoint and commutes with the Weil operators. The two skew-adjointness equations for $N$ show $AN=NA$. Over algebraically closed coefficients take a polynomial square root of $A$, by truncated Taylor expansion at each nonzero eigenvalue and the Chinese remainder theorem. It is self-adjoint and commutes with the same operators. It corrects the original linear intertwiner to an isometry. This works also on repeated summands. For conversion to the full Deligne $\mathrm{SL}_2$ realization use the conjugacy-class correspondence of [Imai, Propositions 1.7 and 1.13](https://arxiv.org/pdf/2003.14154#page=4).

### 4.2. Scalar Kummer extensions

If every place of $S$ is nonsplit, choose $a\in F^\times$ with nonzero finite valuations exactly there, by multiplying generators of principal positive powers of the corresponding prime ideals. Take the Kummer extension twisted by $-1$,
$$
0\longrightarrow L\longrightarrow W_a
 \longrightarrow L(-1)\longrightarrow0.
$$
Then
$$
\widetilde V=U\otimes W_a
\tag{3}
$$
has multiplier $\mu_\ell$ by the symmetric pairing and the determinant form. Its monodromy is $1_U\otimes N_{W_a}$, of rank two precisely on $S$. At coefficient places this is the semistable Kummer computation of [Berger, §§II.4.3–4](https://arxiv.org/pdf/math/0210184#page=18). Units give crystalline classes. At other finite places the tame Kummer class is likewise detected by the valuation. Formula (3) has the required finite comparison, but a scalar class alone cannot give rank one.

### 4.3. Symmetric extension classes

Let $Q=U^\vee\otimes\mu_\ell\simeq U(-1)$. The symplectic extension space with specified graded pieces uses the representation
$$
\boxed{\mathcal V=\operatorname{Sym}^2U\otimes\mu_\ell^{-1}
\simeq L(1)\oplus\operatorname{Ind}_{\Gamma_E}^{\Gamma_F}\alpha(1).}
\tag{4}
$$
Indeed the two squares of the inducing lines give the induced summand, and the symmetric cross term gives the scalar summand. In a Lagrangian vector-space splitting of
$$
0\longrightarrow U\longrightarrow V\longrightarrow Q\longrightarrow0
\tag{5}
$$
write
$$
r(g)=
\begin{pmatrix}1&C(g)\\0&1\end{pmatrix}
\begin{pmatrix}D(g)&0\\0&\mu_\ell(g)D(g)^{-t}\end{pmatrix},
$$
where $D$ is the action on $U$. Preservation of the alternating form requires $C(g)^t=C(g)$. The representation law is precisely the cocycle law for
$$
C\longmapsto\mu_\ell(g)^{-1}D(g)CD(g)^t.
$$
Changing the Lagrangian splitting gives a coboundary. Thus $H^1(F,\mathcal V)$ supplies exactly these extensions with the given identifications.

The cocycle decomposition respects the geometric local conditions. To see this, pull back
$\operatorname{Hom}(Q,V)\to\operatorname{End}(Q)$ along $1\mapsto\mathrm{id}_Q$. The resulting extension of the trivial line by $\operatorname{Hom}(Q,U)$ represents the same cocycle. Project to its symmetric summand and then to the two summands of (4). Conversely one pushes out along the inclusions, tensors by $Q$, and pushes out by evaluation to recover (5). These operations preserve de Rham representations on geometric classes and commute with WD comparison.

Use the exact tensor functor **before** Frobenius semisimplification, away from $\ell$ as in [Betts–Litt, Definition 2.1 and Example 2.3](https://arxiv.org/pdf/1912.02167#page=4), and above $\ell$ by [Berger, Theorem 0.6](https://arxiv.org/pdf/math/0102179#page=6) and [Fontaine, §2.3.7](https://www.numdam.org/article/AST_1994__223__321_0.pdf#page=20). For a lifted splitting $s$ the monodromy in the Hom construction is $N_Vs-sN_Q=N_Vs$. It is independent of the splitting since $N_U=N_Q=0$. This identifies the monodromy block $D(Q)\to D(U)$ linearly with the residues in (4), where $D$ now denotes WD realization. No splitting of Hodge filtrations is required.

At a split-equal place, in the inducing-line basis and the corresponding dual basis the block is
$$
M_v=\begin{pmatrix}A_v&B_v\\B_v&C_v\end{pmatrix}.
$$
The two places of $E$ supply the diagonal residues $A_v,C_v$ via Shapiro's lemma. The scalar class gives the off-diagonal residue $B_v$. Choosing bases identifies the residue lines with these entries up to nonzero factors. At a nonsplit invariant place there are two distinct Weil lines $\sigma,\sigma\xi$ before the common shift. In their eigenbasis $N$ must respect these two strings. Full rank gives one nonzero arrow on each. In the split-equal case the Weil actions on each grade are scalar and rank one gives exactly one special plane and one plane with zero monodromy. Hence after Frobenius semisimplification the ranks in (2) determine the required linear WD pairs. The form comparison in §4.1 then applies.

### 4.4. A construction at every coefficient prime for finite-image ratios

Suppose $\alpha$ has finite image. Let $K/E$ be the finite Galois extension cut out by $\alpha$, with group $\Delta$. At a split-equal negative place both local ratios are trivial as Weil characters. Since $\alpha$ has finite image, they are also trivial as Galois characters. The corresponding primes of $E$ split completely in $K$.

Let $S_K$ be the full set of primes of $K$ above the selected split-equal places. The valuation map
$$
\mathcal O_{K,S_K}^{\times}\otimes_{\mathbf Z}L
\longrightarrow\bigoplus_{u\in S_K}L
$$
is surjective because the integral cokernel is controlled by the finite ideal class group. Tensor with the character line of $\alpha$ and take $\Delta$-invariants. This is exact over $L$, even for $\ell\mid\#\Delta$. Each completely split orbit on the right is a regular representation and gives an independent invariant line after twisting. Kummer theory and restriction–corestriction thus supply classes in $H^1(E,\alpha(1))$ with prescribed residues at the two primes over each selected place and zero monodromy elsewhere.

For each split-equal negative place prescribe a nonzero residue at one prime and zero at its conjugate. Prescribe zero scalar residue there. At the nonsplit negative places use the scalar Kummer class of §4.2. Away from this finite set all the valuations vanish. Above $\ell$ the classes become ordinary Kummer classes after finite extension, hence are de Rham, and their valuations detect monodromy. Restriction to a finite extension preserves the vanishing of $N$ in both directions. Equations (4)–(5) now realize (2) for every $\ell$.

### 4.5. Residues and the Poitou–Tate image

Write $M=\alpha(1)$, so $M^\vee(1)=\alpha^{-1}$, and let $S_E$ now denote the places of $E$ over $S=T_{\rm fin}$. Use the Bloch–Kato local conditions $e\subset f\subset g$. Away from $\ell$ these are respectively zero, unramified cohomology, and full cohomology. At places over $\ell$, $g$ is the de Rham extension condition. Let $\mathcal L$ be $g$ on $S_E$ and $f$ elsewhere. Set
$$
\mathcal R_u=H_g^1(E_u,M)/H_f^1(E_u,M),\qquad
\partial_S:H^1_{\mathcal L}(E,M)\longrightarrow
                  \bigoplus_{u\in S_E}\mathcal R_u.
\tag{6}
$$
Every $u\in S_E$ has trivial ordinary Weil character for $\alpha$, since the local inducing data are invariant and the common norm factor cancels. Away from $\ell$, the one-dimensional quotient in (6) is the Kummer valuation line.

**Residue lemma at a coefficient prime.** At $u\mid\ell$ the duality and dimension results of [Bloch–Kato, Proposition 3.8, Lemma 3.8.1 and Corollary 3.8.4](https://virtualmath1.stanford.edu/~conrad/BSDseminar/refs/BKTamagawa.pdf#page=22) give
$$
\mathcal R_u^\vee
 \simeq H_f^1(E_u,\alpha^{-1})/H_e^1(E_u,\alpha^{-1})
 \simeq\operatorname{coker}\bigl(1-\varphi:
 D_{\rm cris}(\alpha^{-1})\to D_{\rm cris}(\alpha^{-1})\bigr).
\tag{7}
$$
In particular the dimension equals that of the $\varphi=1$ invariants. With trivial ordinary Weil character, $\alpha$ is crystalline and $\varphi^{f_u}=1$, where $f_u$ is the absolute residue degree. The rank-one components under $E_{u,0}\otimes_{\mathbf Q_\ell}L$ are cycled by $\varphi$, giving one invariant dimension over $L$. Thus $\dim_L\mathcal R_u=1$. The Galois character itself may have nonzero labeled Hodge–Tate weights.

For $e\in H_g^1(E_u,M)$ let $0\to M\to X_e\to L\to0$ represent the class. Define
$$
\partial_N(e)=N_{D(X_e)}(\widetilde 1)\in D(M)
$$
using any lift of $1$. This is well-defined because $N_{D(M)}=0$. Functoriality under the pullbacks and pushouts defining Baer addition and scalar multiplication proves linearity. The WD inertia of $X_e$ is finite and unipotent, hence trivial. The de Rham extension is therefore semistable. Its monodromy vanishes precisely when it is crystalline, equivalently when the class is in $H_f^1$. The resulting injection $\mathcal R_u\to D(M)$ is an isomorphism of underlying one-dimensional coefficient spaces. Together with the Hom construction in §4.3 this proves the claimed identification with the actual matrix entries.

At other finite places where the ordinary Weil character of $\alpha$ is nontrivial the residue dimension is zero, by (7) or by local duality away from $\ell$. Where it is trivial the zero-monodromy condition is precisely $f$, by the same calculation. This accounts for the places outside $S_E$. The scalar factor $L(1)$ has the ordinary valuation description everywhere. The Shapiro identifications respect these conditions, using the local decomposition over all completions above a place.

**Global image.** Let $B_T=\operatorname{im}\partial_S$. In the direct sum of the local residue spaces one has
$$
\boxed{\displaystyle
 B_T=
 \left(\operatorname{im}\left[
 H_f^1(E,\alpha^{-1})\longrightarrow
 \bigoplus_{u\in S_E} H_f^1(E_u,\alpha^{-1})/
                              H_e^1(E_u,\alpha^{-1})
 \right]\right)^\perp .}
\tag{8}
$$
Here the map is localization followed by the indicated quotients. Local Tate duality identifies $g^\perp=e$ and $f^\perp=f$. Global reciprocity gives containment. Subtracting the Greenberg–Wiles dimension formulas for $\mathcal L$ and $f$ gives
$$
\dim B_T=\sum_{u\in S_E}\dim\mathcal R_u
 -\big(h_f^1(E,\alpha^{-1})-h_{\mathcal L^\perp}^1(E,\alpha^{-1})\big).
$$
The parenthesized difference is the rank of the map in (8). This proves equality. Work throughout with a finite ramification set containing $S_E$, the coefficient places and all bad places of the coefficient representation. See [Bellaïche, Propositions 2.6–2.8](https://math.stanford.edu/~conrad/BSDseminar/refs/BKintro.pdf#page=22).

### 4.6. Regular CM inducing data

Suppose $E$ is CM, $F=E^+$ totally real, and the exponents $n_\tau$ of the unitary algebraic character $\theta/\theta^c$ are all nonzero and of common parity. Here one writes the complex character in the form $z^{n_\tau}\bar z^{-n_\tau}$ for a chosen embedding. Common parity follows under our algebraic normalization because a difference of two integral exponents has the parity of their fixed sum. Assume further
$$
E\not\subset F(\mu_{\ell^\infty}).
\tag{9}
$$

Apply [Newton–Thorne, Theorem 5.7, JEMS 25 (2023), p. 1964](https://ems.press/content/serial-article-files/32858#page=46) to $\gamma=(\theta/\theta^c)^{-1}$. This is a unitary type $A_0$ character with $\gamma\gamma^c=1$. Its arithmetic character is $\alpha^{-1}$, and the other hypotheses are exactly the nonzero common-parity condition and (9). Thus
$$
H_f^1(E,\alpha^{-1})=0.
$$
There is no residual-image condition in this application. If $\ell$ is unramified in $E/\mathbf Q$, (9) holds. Indeed at a place of $F$ over $\ell$ the base field is unramified over $\mathbf Q_\ell$, and every finite cyclotomic layer obtained by adjoining $\ell$-power roots of unity is totally ramified there with its full global relative degree. A nontrivial quadratic intermediate field would therefore ramify.

Equation (8) makes (6) surjective. Prescribe the diagonal residues as in §4.4 and use the scalar Kummer summand at the required nonsplit places. This proves the regular CM assertion, including coefficient places.

In fact (6) is an isomorphism in this range. Both global invariant spaces for $M$ and its Tate dual vanish. In the Greenberg–Wiles formula the complex places contribute $-[F:\mathbf Q]$. At the coefficient places the total tangent dimension is $[F:\mathbf Q]$. Indeed an opposite pair of nonzero integral Hodge–Tate weights for $\alpha$ contributes exactly one negative weight after twisting by $1$, in the convention $\operatorname{HT}(\varepsilon_\ell)=-1$. A resulting zero weight contributes zero to the tangent dimension. Thus
$$
h_f^1(E,\alpha(1))-h_f^1(E,\alpha^{-1})=0.
$$
The kernel of (6) vanishes. The scalar Kummer component can still vary by global unit classes.

### 4.7. An exact criterion for geometric realization

**Theorem 4.2.** Retain the shifted algebraicity hypothesis of §4, with no CM or regularity requirement. There exists a geometric symplectic representation of multiplier $\mu_\ell$ matching the shifted ordinary spin WD parameters of $\Pi_T$ at every finite place if and only if, for each split $v\in S$ with $u,u^c$ above it,
$$
\operatorname{pr}_{u,u^c}(B_T)\ne\{0\}
\quad\text{in }\mathcal R_u\oplus\mathcal R_{u^c}.
\tag{10}
$$
The condition concerns a nonzero projection onto each pair. Surjectivity onto either pair is unnecessary.

**Proof of sufficiency.** The kernels of the required projections are finitely many proper linear subspaces of $B_T$. Over the infinite coefficient field they do not cover $B_T$. Choose one global class mapping to a vector outside their union. If there are no split requirements take zero. For each split $v\in S$, the resulting pair $(A_v,C_v)$ is nonzero. Choose a scalar residue $B_v$ with
$$
B_v^2=A_vC_v.
$$
A finite coefficient extension suffices for all the square roots. Then $M_v$ has determinant zero and is nonzero, hence has rank one. At each nonsplit $v\in S$ the scalar summand adds a multiple of an invertible symmetric form. The determinant is a quadratic with nonzero leading coefficient. Avoid its finitely many roots. Independent choices of all scalar residues, zero elsewhere, are possible using the valuation sequence of $S$-units of $F$ tensored with the coefficient field. Equations (4)–(8) give a geometric extension with exactly (2) and the full ordinary comparison.

**Proof of necessity.** The case $S=\varnothing$ is immediate. Otherwise take any geometric symplectic realization with the prescribed good data and multiplier. Its two inequivalent global composition factors are $U$ and $U(-1)$ by §4.1. The representation is nonsplit since some $N\ne0$. It has length two and one of the two possible extension directions.

At a negative finite place the two grades have Frobenius eigenvalue absolute values $q_v^{h/2}$ and $q_v^{(h+2)/2}$, including at coefficient places by rank-one comparison. The relation $r(\Phi)Nr(\Phi)^{-1}=q_v^{-1}N$ permits a nonzero arrow only from the higher grade to the lower. In the reversed extension the higher grade would be a stable subspace on which $N$ is zero, and the quotient would also have zero $N$. Its only possible off-diagonal arrow would have the forbidden direction. Hence $U$ is the subrepresentation.

The alternating pairing restricted to $U$ vanishes, since $\det U$ and $\mu_\ell$ have different weights. Thus $U$ is Lagrangian, the form identifies the quotient with $Q$, and a linear Lagrangian splitting recovers (5). The pullback and projections of §4.3 recover geometric component classes. Vanishing of the total $N$ outside $S$ forces each projected residue to vanish there by the direct sum (4) and exact tensor comparison. The induced class therefore lies in the relaxed group (6). At a split required place a scalar matrix block of the form $\left(\begin{smallmatrix}0&B_v\\B_v&0\end{smallmatrix}\right)$ has rank zero or two. Rank one forces (10). $\square$

This proves Theorem 4.1 as well. Formula (10) leaves open whether the relevant obstruction always vanishes outside the stated sufficient ranges.

## 5. Two arithmetic controls

### 5.1. An $S_3$ example with both finite corrections

Let $K$ be the splitting field over $\mathbf Q$ of $X^3-X-1$. The polynomial is irreducible modulo $2$ and has discriminant $-23$, so its group is $S_3$ and its quadratic subfield is $E=\mathbf Q(\sqrt{-23})$. Let $\theta$ correspond to either nontrivial character of $\operatorname{Gal}(K/E)=C_3$. Then $\theta^c=\theta^{-1}\ne\theta$. The class field transfer from $S_3$ to $C_3$ factors through $S_3^{\rm ab}=C_2$ and is trivial. Hence $\theta|_{C_{\mathbf Q}}=1$.

For $\pi=\operatorname{AI}_{E/\mathbf Q}\theta$, the **GL2 central character is $\xi_{-23}$**. The **GSp4 central character of the Soudry packet is $1$**. With $w=1$, the arithmetic semisimplification is $U\oplus U(-1)$ for the two-dimensional standard $S_3$-representation.

| Prime | Roots modulo the prime | Frobenius type |
|---|---|---|
| $2$ | None | Three-cycle |
| $5$ | $2$ | Transposition |
| $59$ | $4,13,42$ | Identity |

At $5$ the quadratic extension is inert. Frobenius over $E$ squares a transposition, so $\theta$ is locally trivial. At $59$ both inducing characters are trivial since the prime splits completely in $K$. Take $T=\{5,59\}$.

| Prime | Additional entry | Rank of $N$ | Jordan partition |
|---|---|---|---|
| $5$ | Va* | $2$ | $(2,2)$ |
| $59$ | VIc | $1$ | $(2,1,1)$ |

The product is cuspidal with multiplicity one. The singleton choice $\{59\}$ already gives a cusp, whereas the all-base product is residual.

The scalar Kummer class of $5$ supplies the rank-two correction. Choose one prime of $E$ at $59$ and a principal positive power of a prime of $K$ over it. Project its Kummer class onto the $\alpha^{-1}$-isotypic subspace before tensoring with $\alpha$. The projection of its valuation vector in the regular $C_3$-module is nonzero, and the entire orbit over the conjugate prime has valuation zero. This supplies exactly one diagonal arrow. Division by three in the character projector is valid in characteristic zero, including for coefficient prime three. The construction works also at coefficient primes $5$ and $59$.

### 5.2. A regular CM split-equal place above the coefficient prime

Take
$$
F=\mathbf Q(\sqrt5),\qquad K=\mathbf Q(i),\qquad E=FK .
$$
On Gaussian fractional ideals define the unitary character by
$$
\lambda((z))=(\bar z/z)^2,\qquad \theta=\lambda\circ N_{E/K}.
$$
The formula is unchanged under all four Gaussian units. Since the Gaussian class group is trivial it defines the finite ideal character, unramified at every finite place. Take the inverse archimedean factor on principal idèles. The restriction to rational idèles is trivial. Consequently $\theta|_{C_F}=1$. The two exponents of $\lambda$ have opposite signs and absolute value two. Those of $\theta/\theta^c$ have absolute value four at every embedding. In particular $\theta\ne\theta^c$, and one may take $w=1$.

Both $3$ and $7$ are inert in $F$ and $K$. In the biquadratic composite their Frobenius has order two and is nontrivial on each quadratic factor, so each corresponding degree-two prime of $F$ splits in $E/F$. The local norms to $K$ on the two factors are the identity and its conjugate under the two identifications. Both inducing characters are unramified with value $\lambda((p))=1$ on the rational uniformizer $p$, hence trivial.

Take $T=\{3_F\}$ and $\ell=3$. The extension $E/\mathbf Q$ is unramified at $3$, so (9) holds. Alternatively $E/F$ ramifies above $2$, unlike the $3$-power cyclotomic tower. Theorem 4.1 gives the single required arrow at the coefficient prime, and Theorem 2.1 gives cuspidality. This example uses the crystalline residue computation despite nonzero labeled weights.

## 6. The principal parameter $\eta[4]$

### 6.1. Singleton and multiplicity

**Theorem 6.1.** Let $\eta$ be a unitary Hecke character and $\chi=\eta^2$. The local packets of $\eta[4]$ are singletons. The global discrete packet consists of
$$
\boxed{\eta\circ\operatorname{sim}}
$$
with multiplicity one. It is residual.

**Proof.** The automorphic character occurs discretely modulo center by finite volume, and its proper constant terms are nonzero. The good spin Satake classes are
$$
\eta_v(\nu_v^{3/2}\oplus\nu_v^{1/2}\oplus
                 \nu_v^{-1/2}\oplus\nu_v^{-3/2}).
$$
These are the exponents of the trivial representation from the half-modulus of the Borel, followed by the similitude twist. The parameter-separated formula and GL support uniqueness place this occurrence in $\eta[4]$.

By [Gee–Taïbi, Remark 6.1.8(f)](https://www.numdam.org/item/10.5802/jep.99.pdf#page=42) the global component quotient and epsilon character are trivial. Any replacement of one local entry by another entry of that packet would give a discrete occurrence by the multiplicity formula.

Choose an unchanged finite place $v_0$. Such an occurrence is still trivial on $\mathrm{Sp}_4(F_{v_0})$. For any smooth vector $f$ in its automorphic realization and any $g$, the function $h\mapsto f(hg)$ on $\mathrm{Sp}_4(\mathbf A_F)$ is left rationally invariant and right $\mathrm{Sp}_4(F_{v_0})$-invariant, using normality in $G(F_{v_0})$. Strong approximation away from $v_0$ for the split simply connected derived group makes this function constant. See [Rapinchuk, Theorem 2.3](https://arxiv.org/pdf/1207.4425#page=12).

The representation thus factors through the similitude and is an automorphic character. GL1 uniqueness at the unchanged good places identifies it with $\eta\circ\operatorname{sim}$. Any automorphic function transforming by a fixed right character is determined by its value at the identity. Hence its eigenspace is one-dimensional. Repeated packet entries would force repeated copies by the same formula. This excludes both additional and repeated entries at every place. $\square$

### 6.2. Ordinary local parameters and the Tate string

The ordinary parameter of this character at every place has spin
$$
\boxed{\eta_v\otimes
(\nu_v^{3/2}\oplus\nu_v^{1/2}\oplus\nu_v^{-1/2}\oplus\nu_v^{-3/2}).}
\tag{11}
$$
Indeed the trivial representation is the quotient attached to the Borel half-sum in the ordinary Langlands classification, and twisting through the similitude multiplies spin by $\eta_v$. This gives the same four Weil characters at infinity. See also [Mœglin–Renard, §10.1](https://arxiv.org/pdf/1604.07328#page=38) for the complex principal packet. At finite places $N=0$. The Arthur $\mathrm{SL}_2$ acts irreducibly in degree four, while the ordinary Deligne $\mathrm{SL}_2$ acts trivially.

Suppose $\eta\nu_F^{-(w-3)/2}$ is algebraic, and let $A_\ell$ be the corresponding character. The semisimple arithmetic realization is
$$
\boxed{V^{\rm ev}= A_\ell\otimes
 (L\oplus L(-1)\oplus L(-2)\oplus L(-3)),\qquad
 \mu_\ell=A_\ell^2(-3).}
\tag{12}
$$
Use alternating pairings on the first and last lines and on the middle two. The character correspondence gives (11) in arithmetic normalization at every finite place, with the ordinary archimedean description given by the same algebraic characters. For finite-order $\eta$ take $w=3$.

The algebraicity condition is necessary given a geometric realization of the good classes. The argument of §4.1 applies with eigenvalue string $\{a,qa,q^2a,q^3a\}$. The four grades are distinct of multiplicity one. The bottom line is a geometric character and recovers the indicated shift by its good values.

### 6.3. Arithmetic nonuniqueness and its exact dimension

The semisimplification (12) is forced by Chebotarev. There are also globally nonsplit realizations over every number field. In fact
$$
\boxed{
 h_f^1(F,\mathbf Q_\ell(3))=r_1(F)+r_2(F),\qquad
 h_f^1(F,\mathbf Q_\ell(-2))=0.}
\tag{13}
$$
Here $r_1,r_2$ count real places and conjugate pairs of complex embeddings. Take $S$ to be the finite places above $\ell$. [Soulé's dimension theorem as given in Hain–Matsumoto, Appendix B, Theorem B.1 and the discussion after B.4](https://arxiv.org/pdf/math/0006158#page=37) gives $h^1(\Gamma_{F,S},\mathbf Q_\ell(3))=r_1+r_2$, including $\ell=2$. At a coefficient place the local Euler characteristic and Bloch–Kato's finite dimension formula both give the local degree for $H^1$ and $H_f^1$, since the invariant spaces for twists $3$ and $-2$ vanish and the full degree contributes to the tangent dimension. Thus every such local class is finite. Away from $\ell$ the finite condition is unramified, proving the first equality. Greenberg–Wiles gives
$$
h_f^1(F,\mathbf Q_\ell(3))-h_f^1(F,\mathbf Q_\ell(-2))
=[F:\mathbf Q]-r_2(F)=r_1(F)+r_2(F).
$$
The real invariant spaces for the odd twist vanish, each complex place contributes $-1$, and both global invariant spaces vanish. This proves the second equality.

A nonzero finite class gives, after twisting by $-3$ and extending coefficients, a nonsplit plane
$$
0\longrightarrow L\longrightarrow W\longrightarrow L(-3)\longrightarrow0
$$
unramified away from $\ell$ and crystalline above it. The ordinary Frobenius-semisimplified WD pair is the direct sum of its two character lines with zero $N$. The determinant pairing on $W$ and the alternating pairing on the two middle lines therefore give
$$
A_\ell\otimes\bigl(W\oplus L(-1)\oplus L(-2)\bigr)
$$
with the same multiplier and all the same finite ordinary parameters as (12). It is globally nonsemisimple. Already over $\mathbf Q$ the space of such extension classes with fixed identifications has dimension one. Formula (13) concerns extension classes, without counting isomorphism classes after change of bases.

## 7. Scope and reproducibility

The automorphic claims are for the two specified elliptic types of split $\mathrm{GSp}_4$, under the inputs of §1. The arithmetic conclusions concern ordinary parameters with a fixed multiplier. The Soudry construction addresses all finite places, including places over $\ell$, and the tables treat the archimedean members separately. Condition (10) does not posit a general Selmer vanishing theorem. The principal example shows that ordinary finite WD comparison alone can leave nontrivial global extension data.

The companion script **replay_soudry_principal.py** runs with Python 3 and the standard library. It checks the modular factorizations, the character projector for the cubic example, the biquadratic splitting and unit calculation, the parity and shift conventions, and the matrix identities and ranks governing the two finite corrections. It includes bounded enumeration of the symmetric rank criterion and explicit cases requiring a coefficient extension. These computations check the arithmetic controls and the linear algebra. The classification, period comparison, Selmer and global occurrence theorems enter through the cited mathematical arguments.
