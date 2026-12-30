# Saito–Kurokawa and Howe–Piatetski–Shapiro packets on split $\mathrm{GSp}_4$

## Abstract

For two families of Arthur packets we give an arithmetic description of the individual discrete automorphic members, including the cuspidal and residual multiplicities. We use the classical packet classification and, for the general Saito–Kurokawa family, a stated rank-two reciprocity input. The semisimple arithmetic representation obtained by evaluating the Arthur factor is common to the packet. Every negative finite label increases ordinary spin monodromy. Chebotarev then obstructs simultaneous comparison by any semisimple global representation. A Kummer extension realizes the ordinary Frobenius-semisimplified Weil–Deligne parameters at **all finite places**, including those above the coefficient prime. The extension can be nonunique even up to global isomorphism.

We work out the curve of conductor $37$ and a pair of quadratic characters of conductors $1,5$. The [separate supplement](split-gsp4-hps-q19-supplement.md) gives indecomposable realizations for the latter example.

## 1. Scope and normalizations

Let $F$ be totally real, $\Gamma_F=\operatorname{Gal}(\overline F/F)$ and $G=\mathrm{GSp}_{4/F}$ split. We use the four-dimensional spin representation of $\widehat G=\mathrm{GSpin}_5(\mathbf C)\simeq\mathrm{GSp}_4(\mathbf C)$. Write $\operatorname{sim}$ for the similitude. The multiplier of a spin parameter corresponds to the central character. Twisting a representation by $\xi\circ\operatorname{sim}$ twists its spin parameter by $\xi$ and its multiplier by $\xi^2$.

The word CAP refers to cuspidal representations associated to a parabolic. We keep the residual members of the same discrete packets in the count. This note is separate from the discrete geometric comparison for split $\mathrm{GSp}_4$. In the evaluated semisimple representations below, opposite scalings on paired character lines supply a positive-dimensional centralizer modulo scalars.

### 1.1. Arithmetic comparison

Fix $\ell$ and $\iota:\overline{\mathbf Q}_\ell\xrightarrow{\sim}\mathbf C$. Galois representations are continuous, defined over finite extensions of $\mathbf Q_\ell$ as needed. Geometric means unramified almost everywhere and de Rham at all places above $\ell$. We extend scalars on Tate lines, determinant pairings and Kummer classes to the common coefficient field implicitly. All local parameter comparisons are up to conjugacy over **algebraically closed coefficients** via $\iota$, except where a rational comparison is explicitly proved.

Use reciprocity sending a uniformizer to geometric Frobenius. Write $\nu_v=|\cdot|_v$ both for the absolute value and for the corresponding Weil character. The cyclotomic character $\varepsilon_\ell$ has value $q_v^{-1}$ on geometric Frobenius for $v\nmid\ell$. At every finite $v$, including $v\mid\ell$, the Weil–Deligne character of $\mathbf Q_\ell(j)$ is $\nu_v^j$. At $v\mid\ell$ this uses the potentially semistable comparison functor.

Throughout, $\mathrm{WD}_v$ denotes the **Frobenius-semisimplification** with monodromy retained. We forget the Hodge filtration. Our convention is $r(w)Nr(w)^{-1}=\nu_v(w)N$. Denote conversion of a local Langlands parameter to this convention by $\mathcal D$. At a finite place put
\[
D_v=\operatorname{diag}(\nu_v^{1/2},\nu_v^{-1/2}),\qquad
P_v=(D_v,0),\qquad S_v=(D_v,E_{12}).
\]
These are the ordinary parameters of the trivial and Steinberg representations of $\mathrm{GL}_2$, respectively. See [Schmidt, equations (18)–(19)](https://sites.math.unt.edu/~schmidt/papers/CAP_paramodular.pdf#page=8). The notation $[d]$ in a global Arthur parameter means the irreducible $d$-dimensional representation of the **Arthur** $\mathrm{SL}_2$. Its evaluation uses $D_v$. In particular $[2]$ alone evaluates to $P_v$.

At a real place put
\[
P_\infty=\nu_v^{1/2}\oplus\nu_v^{-1/2},\qquad
I_a=\operatorname{Ind}_{W_{\mathbf C}}^{W_{\mathbf R}}(z/|z|)^a,\quad a>0.
\]
Here $\nu_v$ restricts to $|z|^2$ on $\mathbf C^\times$. A sign twist fixes the isomorphism class of $I_a$.

### 1.2. Classification inputs

We use [Gee–Taïbi, Theorem 2.6.1 and its proof](https://www.numdam.org/item/10.5802/jep.99.pdf#page=18), [Remark 6.1.8(d),(e)](https://www.numdam.org/item/10.5802/jep.99.pdf#page=42) and [Theorem 7.4.1](https://www.numdam.org/item/10.5802/jep.99.pdf#page=45). Our central characters are squares. After a common twist the packet calculation takes place on $\mathrm{PGSp}_4\simeq\mathrm{SO}_5$. We import the classification with its trace-formula inputs, including those discussed by [Gee–Taïbi, p. 472](https://www.numdam.org/item/10.5802/jep.99.pdf#page=5). In particular we make no independent verification of twisted stabilization or the weighted fundamental lemma.

The sign $+$ denotes the Arthur base point, and $-$ the other member when present. The signs are local packet labels. The ordinary Langlands parameter of a negative member must be read separately. We use [R. Schmidt, *Paramodular forms in CAP representations of GSp(4)*, §1 and Lemma 1.2](https://sites.math.unt.edu/~schmidt/papers/CAP_paramodular.pdf#page=7) and the local and global calculations in §§2–3 of that paper. No paramodular fixed-vector hypothesis is imposed here.

## 2. Saito–Kurokawa packets

### 2.1. Rank-two datum and shifts

Let $R_\ell$ be absolutely irreducible, geometric, of dimension two with $\det R_\ell=\mathbf Q_\ell(-1)$. Assume the rank-two correspondence on the locus in use in both directions, including purity, determinant and twist compatibility, ordinary $\mathrm{WD}_v$ comparison at every finite place and labeled comparison at the real places. In the reverse direction we restrict to cuspidal data in the image of this correspondence.

Purity and the determinant give weight one. Write $A=\tau|\det|^{-1/2}$ for the arithmetic partner, where $\tau$ is unitary cuspidal with trivial central character. Thus
\[
A_v^\circ=\mathcal D(\phi_{\tau_v}),\qquad
\iota\mathrm{WD}_v(R_\ell)\simeq\nu_v^{-1/2} A_v^\circ .
\]
The two integral Hodge degrees at each embedding sum to one. Their absolute difference is a positive odd integer $a_v=2k_v-3$, $k_v\ge2$. The unitary real parameter is $I_{a_v}$ by the labeled comparison.

Let $\eta$ be a finite-order Hecke character, $\eta_\ell$ its Galois character and $b\in\mathbf Z$. The unitary Arthur parameter and the arithmetic twist of a member are
\[
\psi=(\tau\otimes\eta)[1]\boxplus\eta[2],\qquad
\pi^{\mathrm{ar}}(T)=\pi^\circ(T)\otimes|\operatorname{sim}|^{-b-1/2}.
\]
The unitary central character is $\eta^2$. The shifted evaluated spin data are
\[
\begin{aligned}
&\eta\nu^{-b}\otimes(A\boxplus1\boxplus\nu^{-1}),\\
V^{\mathrm{ev}}_\ell
 &=\eta_\ell(-b)\otimes(R_\ell\oplus\mathbf1\oplus\mathbf Q_\ell(-1)),\\
\mu_\ell&=\eta_\ell^2(-2b-1).
\end{aligned}
\tag{1}
\]
Here $\nu$ on an automorphic block acts through its determinant. The three weights in order are $2b+1,2b,2b+2$. The determinant form on $R_\ell$ and the alternating pairing between the last two lines have the same target before twisting. Their orthogonal sum after twisting has multiplier $\mu_\ell$.

### 2.2. The enhanced correspondence

Let $D(\tau)$ be the places where $\tau_v$ is square-integrable modulo center. This finite set contains all real places. The local packet has two members precisely on $D(\tau)$. For $T\subseteq D(\tau)$ take $\pi^\circ(T)$ with negative label exactly on $T$. Put $\epsilon=\varepsilon(1/2,\tau)$.

**Theorem 2.1.** Under the inputs above, the unitary multiplicities are
\[
\begin{aligned}
m_{\mathrm{disc}}(T)&=\frac{1+\epsilon(-1)^{|T|}}2,\\
m_{\mathrm{cusp}}(T)&=m_{\mathrm{disc}}(T)
 \mathbf1_{\{T\ne\varnothing\ \mathrm{or}\ L(1/2,\tau)=0\}} .
\end{aligned}
\tag{2}
\]
Every occurring nonempty choice is cuspidal. The empty choice has the following behavior.

| Root number | Central value | Empty choice |
|---|---|---|
| $-1$ | Forced zero | Absent |
| $+1$ | Zero | Cuspidal |
| $+1$ | Nonzero | Residual |

For $d=\#D(\tau)\ge1$ the number of cuspidal members is $2^{d-1}-\mathbf1_{\{L(1/2,\tau)\ne0\}}$.

**Proof.** First take $\eta=1$. The component group is $C_2$ with global sign $\epsilon$. By Gee–Taïbi the product of local labels must equal that sign, with multiplicity one in the matching case. [Schmidt, Lemma 3.1 and its proof](https://sites.math.unt.edu/~schmidt/papers/CAP_paramodular.pdf#page=12) identifies the base point through the Waldspurger packet and gives its cuspidality when the central value vanishes and its residual occurrence when that value is nonzero. The other occurring choices are cuspidal. The functional equation forces vanishing for sign $-1$. Twisting the entire packet by $\eta\circ\operatorname{sim}$ preserves the multiplicities and cuspidality. The epsilon factor is $\varepsilon(1/2,(\tau\otimes\eta)\otimes\eta^{-1})$. Half the subsets satisfy the sign condition. This proves the count. $\square$

Thus $(R_\ell,\eta_\ell,b,T)$ with the indicated occurrence test selects the individual shifted representation. Conversely retain the arithmetic shift $b$, undo it, and read the character $\eta$ from the length-two block and $\tau$ from the remaining block by untwisting. The rank-two inverse on the specified locus gives $R_\ell$ and the local Arthur labels give $T$. This assertion classifies enhanced data on this family. An extension realizing finite-place comparison below is an additional choice.

### 2.3. Ordinary local parameters at every place

The tables give **untwisted** spin parameters. Multiply each entry by $\eta_v$ for $\pi^\circ(T)_v$, and by $\eta_v\nu_v^{-b-1/2}$ for $\pi^{\mathrm{ar}}(T)_v$. The corresponding multipliers are $\eta_v^2$ and $\eta_v^2\nu_v^{-2b-1}$. The type names refer to the untwisted representations. In each row the plus entry is the evaluated Arthur parameter.

| Finite $\tau_v$ | $+$ member and ordinary parameter | $-$ member and ordinary parameter | Jordan partitions in order |
|---|---|---|---|
| Irreducible principal series | IIb, $A_v^\circ\oplus P_v$ | Absent | $(1,1,1,1)$ |
| $\mathrm{St}$ | VIc, $S_v\oplus P_v$ | VIb, $S_v\oplus S_v$ | $(2,1,1)$ and $(2,2)$ |
| $\xi\mathrm{St}$, $\xi$ nontrivial quadratic | Vb, $\xi S_v\oplus P_v$ | Va$^*$, $\xi S_v\oplus S_v$ | $(2,1,1)$ and $(2,2)$ |
| Supercuspidal | XIb, $A_v^\circ\oplus P_v$ | XIa$^*$, $A_v^\circ\oplus S_v$ | $(1,1,1,1)$ and $(2,1,1)$ |

| Real $\tau_v$ with parameter $I_a$, $a=2k-3$ | Member, displayed minimal $K$-type | Ordinary spin parameter |
|---|---|---|
| $+$ | Langlands quotient, $(k-1,1-k)$ | $I_a\oplus P_\infty$ |
| $-$ | Holomorphic type, $(k,k)$ | $I_a\oplus I_1$ |

These are [Schmidt, Table 2](https://sites.math.unt.edu/~schmidt/papers/CAP_paramodular.pdf#page=13). At a finite negative place the ordinary parameter is tempered. The nongeneric member VIb is tempered and not square-integrable modulo center. Va$^*$ and XIa$^*$ are supercuspidal. Their respective generic ordinary packet companions VIa, Va and XIa lie outside this Arthur packet. See [Gan–Takeda, §7](https://annals.math.princeton.edu/wp-content/uploads/annals-v173-n3-p12-p.pdf#page=24) and [Schmidt, proof of Theorem 1.1](https://www.math.unt.edu/~schmidt/papers/packets_paramodular.pdf).

At infinity the negative member combines the holomorphic and antiholomorphic constituents on the full similitude group. It is discrete series modulo center for $k\ge3$ and a limit for $k=2$. See [Schmidt, *Archimedean aspects*, §§2.5, 3.2–3.3](https://sites.math.unt.edu/~schmidt/papers/hodge.pdf#page=14) and [his earlier calculation, §4](https://sites.math.unt.edu/~schmidt/papers/skfunc.pdf#page=18). The latter's holomorphic $\sigma_k^+$ has Arthur label $-$ here. On positive $r\in\mathbf C^\times$ the untwisted eigenvalue multisets are $\{1,1,r,r^{-1}\}$ and $\{1,1,1,1\}$. The real correction changes even the Weil restriction. A finite-place monodromy correction supplies no such real change.

## 3. Semisimplicity, Kummer extensions and the pairing

**Proposition 3.1.** If $T$ contains a finite place, no semisimple geometric four-dimensional representation matching the good-place shifted spin classes of §2 can have the ordinary spin $\mathrm{WD}_v$ of $\pi^{\mathrm{ar}}(T)$ at every finite place.

**Proof.** Chebotarev density and Brauer–Nesbitt force its isomorphism with (1). Each finite negative place requires one extra rank of monodromy compared with (1), by §2.3. The character lines of (1) have zero monodromy. $\square$

### 3.1. A prescribed monodromy support

**Lemma 3.2.** Let $S$ be any finite set of finite places. There is a geometric extension
\[
0\longrightarrow\mathbf Q_\ell\longrightarrow W_a
 \longrightarrow\mathbf Q_\ell(-1)\longrightarrow0
\tag{3}
\]
with
\[
\mathrm{WD}_v(W_a)\simeq
 \left(\operatorname{diag}(1,\nu_v^{-1}),
 \begin{cases}
 E_{12}&v\in S,\\
 0&v\notin S
 \end{cases}\right)
\tag{4}
\]
at every finite place. The displayed similarity of planes is linear.

**Proof.** For each $v\in S$ take a generator of a principal positive power of its prime ideal, using finiteness of the ideal class group. Multiply these generators to obtain $a\in F^\times$ with valuation support $S$. For the empty set take $a=1$. The Kummer class $\kappa(a)$ gives
\[
0\longrightarrow\mathbf Q_\ell(1)\longrightarrow E_a
 \longrightarrow\mathbf Q_\ell\longrightarrow0.
\]
Put $W_a=E_a(-1)$. For $v\nmid\ell$ the local units disappear in the pro-$\ell$ completion tensored with $\mathbf Q_\ell$. The valuation multiplies the tame Kummer cocycle of a uniformizer, hence monodromy is nonzero precisely on the support of that valuation.

For $v\mid\ell$ all local extensions of $\mathbf Q_\ell$ by $\mathbf Q_\ell(1)$ are semistable. The crystalline classes are the unit hyperplane. In the normalization of [Berger, §§II.4.3–4](https://arxiv.org/pdf/math/0210184#page=18), the two basis vectors before the twist have Frobenius factors $\ell^{-1},1$ and the second maps under monodromy to the first times $v_\ell(a)=\operatorname{ord}_v(a)/e_v$, with $e_v$ the absolute ramification index. After twisting, the residue-degree power of Frobenius has eigenvalues $1,q_v$. See also [Brinon–Conrad, Lemma 8.3.9 and Examples 9.2.8–9](https://virtualmath1.stanford.edu/~conrad/papers/notes.pdf#page=125) and [Bellaïche, Proposition 2.9](https://math.stanford.edu/~conrad/BSDseminar/refs/BKintro.pdf#page=27).

The two Weil characters are distinct on Frobenius. The Weil–Deligne relation puts the possible nonzero arrow from the $\nu_v^{-1}$ line to the $1$ line. Rescaling that arrow gives (4). $\square$

### 3.2. Matching the symplectic class

Suppose two Weil–Deligne pairs have the same multiplier and are linearly isomorphic. Pull back the second alternating form by a linear intertwiner $T$, obtaining $J'$ beside $J$ on the first space. Then $M=J^{-1}J'$ is invertible and self-adjoint for $J$. The common similitude relation for $r$ and skew adjointness of $N$ for both forms show that $M$ commutes with $r$ and $N$. Over algebraically closed coefficients of characteristic zero, $M$ has a polynomial square root $B$. Indeed, choose a square root of each nonzero eigenvalue, use the truncated binomial expansion modulo the corresponding power of the linear factor and apply the Chinese remainder theorem. Then $B$ is self-adjoint and $B^tJB=J'$. Thus $TB^{-1}$ is an isometric intertwiner.

The coefficient condition matters. For example take the orthogonal sum of the planes $(\operatorname{diag}(1,\nu_v^{-1}),E_{12})$ and its twist by a nontrivial unramified quadratic, each with the determinant form. Replace the second arrow by $uE_{12}$ for a nonsquare $u$ in the coefficient field. The Frobenius eigenvalues force an intertwiner to preserve the two planes and their lines. On the first plane its determinant is a square and on the second it is $u$ times a square. These determinants cannot give a common similitude. Linear similarity over $\mathbf Q_\ell$ alone would therefore be insufficient for a rational symplectic assertion.

**Theorem 3.3.** For each occurring Saito–Kurokawa member take $S=T_{\mathrm{fin}}$ in Lemma 3.2 and set
\[
\widetilde V_{\ell,T}
 =\eta_\ell(-b)\otimes(R_\ell\oplus W_a).
\tag{5}
\]
This representation is geometric with semisimplification (1). At every finite place,
\[
\iota\mathrm{WD}_v(\widetilde V_{\ell,T})
 \simeq_{\mathrm{GSp}_4(\mathbf C)}
 \mathcal D(\phi_{\pi^{\mathrm{ar}}(T)_v}).
\]

**Proof.** Both summands before twisting have determinant $\mathbf Q_\ell(-1)$. Choose identifications of their determinant lines with this line and use their determinant pairings. After twisting, their sum has multiplier $\mu_\ell$ of (1). The second plane in (4) is $\nu_v^{-1/2}P_v$ or $\nu_v^{-1/2}S_v$ as required by the label. The rank-two comparison gives the first plane. Apply the isometry argument to the resulting linear comparison with common multiplier. $\square$

### 3.3. Exactly which rank-two extensions work

For fixed identifications of the ends in (3), the geometric extension classes with (4) are
\[
\left\{x\in\mathcal O_{F,S}^{\times}\otimes_{\mathbf Z}\mathbf Q_\ell
 \ \middle|\ \operatorname{ord}_v(x)\ne0\ \text{for each }v\in S\right\}.
\tag{6}
\]
Indeed, use global Kummer theory first with $\Sigma=S\cup\{v:v\mid\ell\}$. Outside $\Sigma$ the required zero monodromy implies unramifiedness for these extensions. The $\Sigma$-unit description follows on tensoring with $\mathbf Q_\ell$ since the ideal class group is finite. Requiring crystalline classes at $\Sigma\setminus S$ imposes precisely the remaining zero valuations. See [Bellaïche, Propositions 2.4, 2.9, 2.12 and the following $S$-unit formula](https://math.stanford.edu/~conrad/BSDseminar/refs/BKintro.pdf#page=33).

The ambient dimension is $[F:\mathbf Q]-1+\#S$ by the unit theorem. For a nonsplit extension the subline is intrinsic and rescaling the two ends rescales the extension class. Thus the nonzero classes up to linear isomorphism of the middle term are exactly the projective lines satisfying (6). The split class is also available if $S$ is empty. Even a nonzero unit class can be invisible to all the finite Weil–Deligne comparisons. Formula (6) concerns only (3) with the stated coefficient field. It does not classify general four-dimensional realizations or fix their rational polarizations.

## 4. Two cuspidal members from the curve of conductor 37

Take $F=\mathbf Q$, $\eta=1$, $b=0$ and
\[
E:\quad y^2+y=x^3-x,\qquad
R_\ell=H^1_{\mathrm{\acute et}}(E_{\overline{\mathbf Q}},\mathbf Q_\ell).
\]
This is [37.a1](https://www.lmfdb.org/EllipticCurve/Q/37/a/1). Its invariants are
\[
c_4=48,\qquad c_6=-216,\qquad \Delta=37,\qquad j=110592/37 .
\]
The displayed integral model is minimal. It has good reduction away from $37$ and nonsplit multiplicative reduction at $37$. Indeed the node modulo $37$ is $(5,18)$, with tangent cone $v^2-15u^2$ in translated coordinates. Both $15$ and $-c_6\equiv31$ are nonsquares. The singular cubic has $39$ points including infinity, giving $a_{37}=-1$.

By semistable modularity (Wiles and Taylor–Wiles) the corresponding $\tau$ has weight two and trivial central character. At $37$ it is the nontrivial unramified quadratic twist of Steinberg. The root number is $(-1)(+1)=-1$ from infinity and $37$, respectively. See [Cowland Kellock–Dokchitser, Theorem 2.3](https://arxiv.org/pdf/2303.07883#page=5).

Here the arithmetic input is classical. The Weil pairing gives $R_\ell\simeq V_\ell(E)(-1)$ for the rational Tate module $V_\ell(E)$. At good reduction the Frobenius comparison follows from smooth proper base change away from $\ell$ and crystalline comparison at $\ell$. At $37$ the Tate uniformization after the unramified quadratic extension gives the quadratic twist of the Kummer extension of a Tate parameter with valuation $1=-\operatorname{ord}_{37}(j)$. This gives the special plane also for $\ell=37$ by Lemma 3.2's local argument. See [Tate, Theorem 1](https://people.math.harvard.edu/~ctm/home/text/others/tate/tate-unif/tate-unif.pdf), [Silverman, Appendix C, Theorem 14.1(d)](https://www.math.ens.psl.eu/~obenoist/refs/Silverman.pdf#page=456) and [Rohrlich, p. 150](https://math.berkeley.edu/~dyott/Elliptic%20Curves%20and%20the%20Weil-Deligne%20Group.pdf#page=26).

Now $D(\tau)=\{37,\infty\}$. Both odd choices are cuspidal of multiplicity one.

| Negative places | Type at $37$ | Rank of $N_{37}$ | Unitary real spin parameter |
|---|---|---:|---|
| $\{37\}$ | Va$^*$ | 2 | $I_1\oplus P_\infty$ |
| $\{\infty\}$ | Vb | 1 | $I_1\oplus I_1$ |

Both have common semisimple arithmetic representation $R_\ell\oplus\mathbf1\oplus\mathbf Q_\ell(-1)$. At $37$ the **shifted** spin parameters can be written
\[
r(\Phi)=\operatorname{diag}(-1,-37,1,37),\qquad
N_{\{37\}}=E_{12}+E_{34},\qquad N_{\{\infty\}}=E_{12}
\]
for geometric Frobenius $\Phi$ and four-dimensional matrix units. The class of $37$ gives the additional arrow for the first cusp. The $\{37\}$-unit space over $\mathbf Q$ has dimension one after tensoring with $\mathbf Q_\ell$, so its nonzero realization is unique up to linear isomorphism within (3). The second cusp uses the split extension since the rational unit space has rank zero. The negative real member still requires its own archimedean label.

## 5. Howe–Piatetski–Shapiro packets

Take distinct global characters $\chi_1,\chi_2$ of order dividing two. Consider
\[
\psi=\chi_1[2]\boxplus\chi_2[2],\qquad
V^{\mathrm{ev}}_\ell
 =\bigoplus_{i=1}^2\chi_{i,\ell}\otimes(\mathbf1\oplus\mathbf Q_\ell(-1)).
\tag{7}
\]
The central character in unitary normalization is trivial. We take the arithmetic twist $|\operatorname{sim}|^{-1/2}$, with multiplier $\varepsilon_\ell^{-1}$ on (7). A further common twist $\eta\circ\operatorname{sim}\cdot|\operatorname{sim}|^{-b}$ would tensor (7) by $\eta_\ell(-b)$ and change the multiplier to $\eta_\ell^2(-2b-1)$.

### 5.1. Labels and discrete occurrences

**Theorem 5.1.** The local packet has two members at every place, including places where $\chi_{1,v}=\chi_{2,v}$. Write $T$ for a finite set of places, allowed to include real places, at which the negative member is taken. Then
\[
m_{\mathrm{disc}}(T)=\frac{1+(-1)^{|T|}}2,\qquad
m_{\mathrm{cusp}}(T)=m_{\mathrm{disc}}(T)\mathbf1_{\{T\ne\varnothing\}} .
\tag{8}
\]
The empty choice is residual.

**Proof.** The global component group is $C_2$ with trivial epsilon character by Gee–Taïbi, Remark 6.1.8(e). At a place of equality, the common symplectic block has a two-dimensional orthogonal multiplicity space. Its $\mathrm O_2$ component group is still detected by reflection in one copy, whereas the common central $-I$ has determinant $+1$ on that space. The local doubletons and their actual labels are given by [Schmidt, Table 1](https://sites.math.unt.edu/~schmidt/papers/CAP_paramodular.pdf#page=10). The sign condition is therefore even parity of $T$. [Schmidt, Lemmas 1.2 and 2.1](https://sites.math.unt.edu/~schmidt/papers/CAP_paramodular.pdf#page=9) give the residual and cuspidal assertions. $\square$

### 5.2. Ordinary parameters and extensions

Here the entries are in unitary normalization. Suppress the subscript $v$ on the characters, and write $\chi$ for their common value when equal. Multiply all entries by $\nu_v^{-1/2}$ for the arithmetic normalization.

| Place and relation | $+$ member and ordinary parameter | $-$ member and ordinary parameter | Finite partitions in order |
|---|---|---|---|
| Finite, distinct | Vd, $\chi_1P_v\oplus\chi_2P_v$ | Va$^*$, $\chi_1S_v\oplus\chi_2S_v$ | $(1,1,1,1)$ and $(2,2)$ |
| Finite, equal | VId, $\chi P_v\oplus\chi P_v$ | VIc, $\chi P_v\oplus\chi S_v$ | $(1,1,1,1)$ and $(2,1,1)$ |
| Real, distinct | H, $P_\infty\oplus\operatorname{sgn}P_\infty$ | A, $I_1\oplus I_1$ | — |
| Real, equal | D, $\chi P_\infty\oplus\chi P_\infty$ | C, $\chi P_\infty\oplus I_1$ | — |

These are precisely the rows of Schmidt's Table 1. In particular a negative member at a finite place of equality is nontempered. At a real place the displayed letters denote Schmidt's $K$-type regions.

For each finite negative place of distinct characters include it in both $S_1,S_2$. For each finite negative place of equal characters include it in exactly one of them. Include no other places. Lemma 3.2 gives $W_{a_i}$ with support $S_i$. Then
\[
\widetilde V_\ell=\chi_{1,\ell}\otimes W_{a_1}
                    \oplus\chi_{2,\ell}\otimes W_{a_2}
\tag{9}
\]
has semisimplification (7). Both determinant targets are $\mathbf Q_\ell(-1)$. Section 3.2 gives symplectic comparison at all finite places, since exchanging the two locally identical characters leaves the ordinary class unchanged. The semisimple obstruction of Proposition 3.1 applies whenever $T_{\mathrm{fin}}\ne\varnothing$.

In both families the ranks of monodromy, together with the fixed underlying packet, recover the finite negative set. The real tables recover the remaining labels if the ordinary real parameters are supplied. Even parity can determine the final real sign when there is only one real place. Such inferences use the packet and occurrence rule, beyond the semisimple arithmetic data.

### 5.3. Two global realizations of a single cuspidal member

Let $F=\mathbf Q$, $\chi_1=1$ and $\chi_2=\chi_5$ the quadratic character of conductor $5$, with Galois character denoted by $\chi$ in this example. Take $T=\{3,11\}$. The sign rule gives one cuspidal member of multiplicity one. Since $\chi_5(3)=-1$ and $\chi_5(11)=1$, its types at $3,11$ are Va$^*$ and VIc, with ranks two and one. At $5$ the two characters are distinct and the type is Vd. At infinity both are trivial and the type is D. All remaining places have the positive type in their row.

Write $W_a$ for (3) associated to the number $a$. Both
\[
V_0=W_{33}\oplus\chi W_3,\qquad V_1=W_3\oplus\chi W_{33}
\tag{10}
\]
realize all the prescribed finite ordinary parameters. The respective global character pairs have disjoint Jordan–Hölder supports. Hence a global isomorphism would have to identify the untwisted blocks, whose valuation supports at $11$ differ. The representations are inequivalent. A quadratic twist by $\chi$ followed by exchange of the blocks identifies them, so this pair alone gives no projective distinction.

One can say more about the local Galois modules in (10). For $\ell\ne3$ they are locally $\mathrm{GSp}_4(\mathbf Q_\ell)$-conjugate at all places with the standard determinant forms. At $11$ the two blocks can be exchanged. Away from $11,\ell$ the local Kummer classes agree since the valuations agree. At $\ell\notin\{3,11\}$ the two numbers are units spanning the same rational local unit line. Neither is a root of unity. A linear isomorphism $A:W_{33}\to W_3$ there gives the map $A$ on the first plane and $\det(A)A^{-1}$ on the second, with the same similitude on both. At the real place the extensions split. When $\ell=3$, the local Kummer classes of $33$ and $3$ have equal valuation but differ by the nonzero unit class of $11$, since $\log_3(11)\ne0$. They are not proportional. The two character pairs are distinct there, and the local Galois modules differ despite agreement of ordinary Weil–Deligne parameters.

The [separate $\mathbf Q_{19}$ supplement](split-gsp4-hps-q19-supplement.md) gives an explicit family of absolutely indecomposable representations that are even locally symplectically conjugate to $V_0$. No classification of the full fibre is used here.

## 6. Verification boundary

The packet and rank-two inputs are stated in §§1–2. The two numerical examples use classical elliptic and character inputs. The Kummer construction produces geometric representations with the specified ordinary finite-place comparison. It gives no canonical extension choice, no general inverse on nonsemisimple representations, and no reconstruction of a real Weil parameter by the finite-place construction alone.

Run **python3 -B gsp4_cap_finite_check.py** with Python 3.8 or later. The [script](gsp4_cap_finite_check.py) checks the indicated finite arithmetic, matrix relations and residue calculations for the supplement. The representation-theoretic and arithmetic deductions here are paper proofs. No Lean verification of the packet classification, comparison statements, Kummer arguments or examples is claimed.
