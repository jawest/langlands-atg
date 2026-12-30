# Arithmetic Arthur strings and nongeneric unitary packets

*Quadratic extensions of number fields, stable base change and Hermitian pure inner twists.*

## Abstract

We extend the arithmetic parametrization of the
[generic discrete unitary locus](pure-inner-unitary.md)
to discrete formal Arthur parameters with arbitrary positive Arthur lengths.
The arithmetic representation is a direct sum of centered strings of Tate
twists. It determines the formal strings uniquely for a fixed central weight.

For totally imaginary base fields we give a conditional automorphic
realization on a nongeneric locus with anti-tempered local parameters.
The proof uses the parameter-separated endoscopic expansion of
Kaletha–Mínguez–Shin–White, weak transfer for lower-rank unitary groups,
and the corrected anti-tempered character identities of
Liu–Lo–Shahidi. Odd constituent ranks and distinct Arthur lengths imply
local relevance on every Hermitian pure inner twist and allow arbitrary
finite local prescriptions to be completed.

An explicit pure-inner $U(4)$ example produces two distinct cuspidal
representations with identical ordinary unenhanced local Langlands
parameters everywhere. At two finite places their ordinary monodromy
has rank two, while the monodromy of the arithmetic projection is zero.

A separate central-trivial rank-three family admits a realization using
Rogawski's multiplicity formula independently of the higher-rank
endoscopic deduction.

The general linear arithmetic assumptions and the endoscopic assumptions
are independent. This note does not establish unrestricted nongeneric
reciprocity or a general local Langlands comparison for individual Arthur
packet members.

## 1. Conventions and arithmetic inputs

Let $E/F$ be a quadratic extension of number fields, with nontrivial
automorphism $c$. Fix an integer $N\geq 1$, an integer $w$, a prime
$\ell$ and an identification

$$
\iota:\overline{\mathbf Q}_\ell\xrightarrow{\sim}\mathbf C.
$$

Write $\Gamma_L$ for the absolute Galois group of a number field $L$,
and $\nu_L=|\cdot|_{\mathbf A_L}$ for its idèle norm. On a general linear
group a norm twist is composed with the determinant.

Use geometric Frobenius and the local Langlands normalization in which
its eigenvalues match the Satake eigenvalues of the arithmetic
automorphic representation. Write

$$
\mu_a=\epsilon_\ell^{-a},
$$

where $\epsilon_\ell$ is the cyclotomic character. Thus $\mu_a$
corresponds to $\nu_F^{-a}$ and takes the value $q_v^a$ on unramified
geometric Frobenius. Fix this particular extension of the multiplier
to $\Gamma_F$ throughout.

Use the stable unitary embedding of Kaletha–Mínguez–Shin–White,
abbreviated KMSW, with $\kappa=+1$ and $\chi_+=1$. Fix a global
Whittaker datum for the quasi-split group and compatible localizations
of the pure inner twist.

Write $S_d^D$ and $S_d^A$ for the $d$-dimensional irreducible
representations of the Deligne and Arthur $\mathrm{SL}_2$ factors,
respectively. Their roles in local comparison will be kept separate.

### 1.1. General linear hypotheses

We assume the classical mathematical interpretations of GL1–GL5 in
[§2 of the generic manuscript](pure-inner-unitary.md#2-independent-hypotheses-and-their-roles),
at the pinned revision
[`constantterm/gln` `9924a353b78b2920c20fdf585ae0e302d6206451`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean).

The required assertions are as follows.

1. Semisimple geometric representations correspond to L-algebraic
   isobaric representations, uniquely in both directions. Absolutely
   irreducible representations correspond to cuspidal blocks.
2. Arithmetic cuspidal blocks admit the asserted integral weight and
   exact unitarization, with tempered localizations at every place.
3. At every finite place there is a strong Frobenius-semisimple
   Weil–Deligne comparison, including monodromy, compatible with
   direct sums and integral Tate twists. Above $\ell$ this uses the
   potentially semistable construction.
4. The signed Asai lifts have the indicated quadratic-twist and
   norm-shift compatibilities, with the signed Asai pole dictionary.
5. The polarized multiplier criterion identifies the appropriate
   rank-one constituent of a signed Asai lift using the two pairing
   equations below.

The relevant upstream clauses include the following.

| Pinned statement | Use |
|---|---|
| [IsGeometric, Matches and IsExact](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L19484-L19517) | Geometricity, normalization, weights and exact comparison |
| [IsobaricReciprocityFor](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L22460-L22477) | Existence, uniqueness, irreducibility and Frobenius semisimplicity |
| [Corresponds and Twist](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L24773-L24805) | Strong local comparison and twists |
| [Existence and ExactOperations](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L24816-L24826) | Existence of comparison models and exact operations |
| [AsaiLifts](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L25214-L25234) and [Multipliers](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L33956-L33974) | The signed constituent test with the individual arithmetic shifts |

These are assumptions about the indicated classical statements.
The challenge interface is not a proof of the arguments in this note.

The character examples below can instead use classical rank-one
reciprocity, algebraic Hecke-character avatars, Artin transfer and
rank-one local compatibility.

## 2. Arithmetic Arthur strings

An arithmetic Arthur datum is an unordered collection of distinct pairs

$$
\mathcal D=\{(R_i,d_i)\}_{i=1}^r,\qquad
\sum_i n_i d_i=N,
$$

where $d_i\geq 1$ and $R_i$ is an absolutely irreducible geometric
representation of $\Gamma_E$ of rank $n_i$ over
$\overline{\mathbf Q}_\ell$.

Here geometric means continuous, unramified outside finitely many
places and de Rham above $\ell$, as in the arithmetic comparison of §1.

Put

$$
a_i=w-d_i+1,\qquad \eta_i=(-1)^{N-d_i},
\qquad \delta=(-1)^{N-1}.
$$

For a lift $s\in\Gamma_F\setminus\Gamma_E$ of $c$, require the existence
of an invertible matrix $J_i$ satisfying

$$
\begin{aligned}
R_i(g)^tJ_iR_i(sgs^{-1})&=\mu_{a_i}(g)J_i
&& (g\in\Gamma_E),\\
\mu_{a_i}(s)J_i^t&=\eta_iJ_iR_i(s^2).
\end{aligned}
\tag{1}
$$

The existence condition is independent of the chosen lift, by the same
change-of-lift argument as for the generic polarized blocks. The forms
and their scales are not additional arithmetic data.

The projected geometric representation is

$$
\boxed{
D(\mathcal D)=
\bigoplus_i\bigoplus_{j=0}^{d_i-1}R_i(-j).
}
\tag{2}
$$

Our convention is $R_i(-j)=R_i\otimes\mu_j|_{\Gamma_E}$.
The arithmetic weights on the $i$-th string are

$$
w-d_i+1,\quad w-d_i+3,\quad\ldots,\quad w+d_i-1.
$$

The common central weight $w$ need not itself appear in each string.
The projected sum can have repeated irreducible constituents.

### Proposition 1. Arithmetic parametrization

Under the arithmetic hypotheses of §1, the arithmetic Arthur data are
in bijection with discrete formal unitary parameters

$$
\psi=\boxplus_i\Pi_i[d_i]
$$

in the following range.

- Each $\Pi_i$ is a conjugate self-dual unitary cuspidal representation
  of $\mathrm{GL}_{n_i}(\mathbf A_E)$.
- The pairs $(\Pi_i,d_i)$ are distinct.
- The conjugate-duality sign of $\Pi_i$ is $\eta_i$.
- The normalization $A_i=\Pi_i\nu_E^{-a_i/2}$ is L-algebraic.

The common weight and coefficient identification are fixed.

**Proof.** Let $A_i$ be the arithmetic cuspidal partner of $R_i$.
The first equation of (1) gives

$$
A_i^c\simeq A_i^\vee\nu_E^{-a_i}.
$$

Consequently $\Pi_i=A_i\nu_E^{a_i/2}$ is conjugate self-dual.
The real norm exponent of its central character is both preserved by
conjugation and negated by inversion. It is therefore zero, giving
the unitary normalization and identifying the exact arithmetic weight
as $a_i$.

For each sign $\epsilon$, apply the polarized multiplier criterion with
the pair $(\mu_{a_i},\nu_F^{-a_i})$. The signed Asai lift of
$\Pi_i\nu_E^{-a_i/2}$ is the corresponding lift of $\Pi_i$ twisted by
$\nu_F^{-a_i}$. Thus (1) with sign $\epsilon$ is equivalent to the
trivial constituent of the unitary signed Asai lift, equivalently to
the pole of $L(s,\Pi_i,\mathrm{As}^{\epsilon})$ at $s=1$.

The form sign of $S_{d_i}^A$ is $(-1)^{d_i-1}$. Hence

$$
\eta_i(-1)^{d_i-1}=(-1)^{N-1}.
$$

This is the required parity for the fixed stable embedding.
See [KMSW Proposition 1.3.1 and §1.3.4](https://arxiv.org/pdf/1409.3731#page=67).
The multiplicity-one condition on the formal pairs, together with
this parity and the absence of exchanged pairs, gives discreteness by
[KMSW Lemma 1.3.2](https://arxiv.org/pdf/1409.3731#page=70).

Conversely, apply the arithmetic correspondence to
$A_i=\Pi_i\nu_E^{-a_i/2}$ and use the same signed Asai test in reverse.
Uniqueness of the partners gives the asserted bijection.

Finally the standard projection has arithmetic normalization

$$
\begin{aligned}
\nu_E^{-w/2}\operatorname{Std}(\phi_\psi)
&=\boxplus_i\boxplus_{j=0}^{d_i-1}
  \Pi_i\nu_E^{(d_i-1)/2-j-w/2}\\
&=\boxplus_i\boxplus_{j=0}^{d_i-1}
  A_i\nu_E^{-j}.
\end{aligned}
$$

Here the notation denotes the associated general linear multiset of
standard constituents. The Tate-twist comparison gives (2).
$\square$

### Proposition 2. Recovery of the strings

For fixed $w$, the semisimple representation $D(\mathcal D)$ determines
$\mathcal D$ uniquely.

**Proof.** Apply the general linear correspondence to the projected sum
and undo the common arithmetic shift. Normalize each cuspidal constituent
by its unique real norm exponent giving a unitary representation.

For each unitary cuspidal class $\Pi$, write $m_\Pi(b)$ for the
multiplicity of $\Pi\nu_E^b$ in the resulting multiset. Then

$$
\boxed{
\#\{\Pi[d]\}
=
m_\Pi((d-1)/2)-m_\Pi((d+1)/2).
}
\tag{3}
$$

A centered string contributes to the first count exactly when its length
is at least $d$ and has the same parity as $d$. The second count removes
all longer such strings.

This allows the same unitary cuspidal class to occur with several
different Arthur lengths. Recovery of each length gives its normalization
$a_i$ and hence its arithmetic generator $R_i$. $\square$

The general linear background is the discrete-spectrum classification
of [Mœglin–Waldspurger](https://numdam.org/articles/10.24033/asens.1595/)
and the Jacquet–Shalika uniqueness theorem, as recalled in
[KMSW §1.3.2, (1.3.2)–(1.3.4)](https://arxiv.org/pdf/1409.3731#page=64).

### 2.1. Polarization of the projection

The representation (2) has a polarization of multiplier $\mu_w$ and
sign $\delta$.

On a string of length $d=d_i$, set $j^*=d-1-j$ and use the block matrix

$$
B_{j,j^*}=(-1)^j\mu_j(s)J_i
$$

with all other entries zero. Take the direct sum over the strings.

The first equation of (1) and $a_i+j+j^*=w$ give

$$
D(g)^tBD(sgs^{-1})=\mu_w(g)B.
$$

For the transpose equation, use

$$
(-1)^{j^*}\eta_i=(-1)^j\delta,\qquad
w+j^*-a_i=j+2j^*.
$$

The second equation of (1) then yields

$$
\mu_w(s)B^t=\delta BD(s^2).
$$

The matrix is invertible because each antidiagonal block is invertible.

Polarization of the projected sum alone does not imply discreteness.
For instance $\mathbf1\oplus\mathbf1$ with $N=2$ and $w=0$ admits a
nondegenerate alternating form. Its standard multiset cannot come from
a discrete Arthur datum in this normalization.

## 3. Local comparison and its boundary

For a finite place $u$ of $E$ above $v$ of $F$, write $T_{i,u}$ for the
local parameter of $\Pi_{i,u}$, including the Deligne factor.
Write $\nu_u$ for the local norm character.

The strong arithmetic comparison gives

$$
\boxed{
\iota\,\mathrm{WD}_u(D(\mathcal D))^{F\text{-ss}}
\simeq
\nu_u^{-w/2}
\bigoplus_i\bigoplus_{j=0}^{d_i-1}
T_{i,u}\nu_u^{(d_i-1)/2-j}.
}
\tag{4}
$$

This assertion includes every finite place, with the potentially
semistable construction used above $\ell$.

The monodromy operator on the right is the direct sum of the Deligne
monodromy operators of the $T_{i,u}$, repeated as indicated.
The Arthur factor has been evaluated on the norm cocharacter.
See [Mok (2.2.10)](https://arxiv.org/pdf/1206.0882#page=15) and
[KMSW Proposition 1.3.3](https://arxiv.org/pdf/1409.3731#page=71).

Under the boundedness of the $T_{i,u}$, the full Frobenius-semisimple
parameter in (4) recovers the localized Arthur parameter. To see this,
remove the common arithmetic twist and decompose the result as a
representation of $W_{E_u}\times\mathrm{SL}_2^D$. Each irreducible
constituent has a unique real norm exponent giving a bounded Weil part.
Formula (3), applied separately to each bounded type including its
Deligne factor, recovers the Arthur lengths and multiplicities.
At a nonsplit place the fixed stable embedding is injective on local
Arthur parameter classes by
[KMSW Lemma 1.2.5](https://arxiv.org/pdf/1409.3731#page=61).
At a split place use the ordered general linear branches.

The following three objects must be distinguished.

1. The local Arthur parameter with its two $\mathrm{SL}_2$ factors.
2. Its standard projection obtained by evaluating the Arthur factor.
3. The ordinary Langlands parameter of a particular local packet member.

Equation (4) compares the arithmetic representation with the second
object. The first is recoverable under the stated boundedness assumption.
The third can have different Deligne monodromy, as demonstrated in §6.

## 4. An anti-tempered pure-inner family

Suppose from now through §6 that $F$ is totally imaginary. Every
archimedean place of $F$ splits in $E$.

Let $G=U(V)$ be a fixed Hermitian pure inner twist of the quasi-split
unitary group. Restrict the parameters of Proposition 1 as follows.

1. The $d_i$ are pairwise distinct and at least one $d_i>1$.
2. Every $n_i$ is odd.
3. At every nonsplit finite place the Deligne monodromy of each
   $T_{i,u}$ is zero.

The third condition permits nonzero Deligne monodromy at split finite
places. It can equivalently be imposed using the arithmetic generators
and the strong local comparison.

### Theorem 3. Conditional enhanced realization

Assume the arithmetic inputs of §1 and the endoscopic inputs specified
in §5.1.

Every arithmetic datum in this family contributes to the discrete
spectrum on every fixed Hermitian pure inner twist.

At each nonsplit finite place the actual packet is multiplicity-free.
Its members correspond bijectively to the characters of the full local
component group with the prescribed pure-inner central restriction.

The occurring restricted products are exactly those satisfying

$$
\boxed{
\prod_v\eta_v\circ\operatorname{loc}_v=\epsilon_\psi.
}
\tag{5}
$$

Every such product occurs with multiplicity one. Every finite
prescription of available local members admits a completion, with at
most one additional change outside a fixed finite set containing the
exceptional places.

The arithmetic datum together with its admissible local packet labels
therefore parametrizes the individual occurring representations in this
family.

The automorphic assertion for a given formal parameter uses the
endoscopic inputs and the stated local conditions. Its formulation in
terms of arithmetic data additionally uses §1.

### 4.1. The corrected local packets

At a nonsplit finite place, write $\rho_{i,u}$ for the bounded Weil
representation underlying $T_{i,u}$. Then the restriction of the local
Arthur parameter is

$$
\bigoplus_i \rho_{i,u}\boxtimes S_1^D\boxtimes S_{d_i}^A.
$$

This is anti-tempered. Interchanging the two factors gives the bounded
parameter

$$
\phi_v^b=\bigoplus_i\rho_{i,u}\boxtimes S_{d_i}^D.
$$

We use Baiying Liu, Chi-Heng Lo and Freydoon Shahidi,
[*On anti-tempered local Arthur packets and a lemma of Arthur*](https://doi.org/10.1093/imrn/rnag256),
especially [Proposition 5.8 and Theorem 5.9](https://arxiv.org/pdf/2405.17407#page=15).

Write $\kappa_{\psi_v}^{\mathrm{corr}}$ for their correction character
$\epsilon_{\psi_v}^{M/MW}$. Under the natural identification of component
groups, their formula in the irreducible Aubert-dual convention is

$$
\boxed{
\pi_v(\psi_v,\eta_v)
=
\operatorname{Aub}
\left(\pi_v(\phi_v^b,\eta_v\kappa_{\psi_v}^{\mathrm{corr}})\right).
}
\tag{6}
$$

For clarity, decompose the good-parity part into distinct types

$$
\bigoplus_h
(\rho_h\boxtimes S_1^D\boxtimes S_{b_h}^A)^{\oplus m_h}.
$$

Set $m_\rho=\sum_{h:\rho_h\simeq\rho}m_h$, with the sum over these
good-parity types. On the corresponding component generator $e_h$,
[Liu–Lo–Shahidi (6.4) and §6.3](https://arxiv.org/pdf/2405.17407#page=19)
give

$$
\kappa_{\psi_v}^{\mathrm{corr}}(e_h)
=(-1)^{b_h(m_{\rho_h}-1)}.
$$

In particular different lengths with the same Weil type must be counted
together. The correction character is trivial on the central image and
preserves the required pure-inner central restriction.

The tempered pure-inner classification associates one distinct
irreducible representation to each available character. The irreducible
Aubert involution preserves distinctness. Equation (6) therefore gives
the claimed local bijection.

The endoscopic character identity needed below is
[Liu–Lo–Shahidi Conjecture 5.1(b-2)](https://arxiv.org/pdf/2405.17407#page=12),
proved for these parameters in their Theorem 5.9. It explicitly includes
the Kottwitz sign and the local Arthur element. This use does not require
their Working Hypothesis 9.3 on more general ordinary parameter
calculations.

At split places the packet is the singleton supplied by general linear
Langlands classification, with the contragredient on the opposite branch.
This also treats every archimedean place under the hypothesis on $F$.

### 4.2. Component groups and local relevance

Write

$$
A=\bigoplus_{i=1}^r\mathbf F_2e_i,\qquad
z=\sum_i e_i,\qquad
\mathcal S_\psi=A/\langle z\rangle.
$$

The generator $e_i$ changes sign on the $i$-th global Arthur block.
At a nonsplit finite place let $A_v$ be the full component group of the
local centralizer before quotienting by the central image $z_v$.

Its generators correspond to the irreducible local Arthur types $\tau$
of the correct conjugate-duality sign. Let $m_{i,\tau,v}$ be the
multiplicity of $\tau$ in the localization of the $i$-th block.
The localization map is

$$
\operatorname{loc}_v(e_i)
=\sum_\tau(m_{i,\tau,v}\bmod2)e_\tau,\qquad
z_v=\operatorname{loc}_v(z).
$$

Indeed, a sign change acts on each orthogonal multiplicity space through
its determinant. The symplectic factors of the opposite parity and the
general linear factors of exchanged pairs are connected. This is the
centralizer calculation of
[KMSW §1.2](https://arxiv.org/pdf/1409.3731#page=62)
and [(1.3.6)](https://arxiv.org/pdf/1409.3731#page=69),
applied to the full local Arthur parameter.

The dimension of $\rho_{i,u}$ is odd. In its decomposition, exchanged
pairs contribute even dimension. A conjugate self-dual summand with the
opposite form sign has even multiplicity. Thus at least one summand of
the required sign occurs with odd multiplicity.

After including $S_{d_i}^A$, this gives
$\operatorname{loc}_v(e_i)\ne0$. The distinct Arthur lengths make the
supports of the different images disjoint. Hence

$$
\boxed{\operatorname{loc}_v:A\hookrightarrow A_v}
\tag{7}
$$

is injective at every nonsplit finite place. In particular $z_v\ne0$.

Let $\kappa_v$ be the pure-inner central sign. The available characters
are precisely those satisfying $\eta_v(z_v)=\kappa_v$. Every character
of $A$ taking $z$ to $\kappa_v$ extends along (7) to a character of
$A_v$ with the same prescribed central value.

The local classification realizes all these extensions. This proves
local relevance on every Hermitian pure inner twist in the stated
family.

## 5. Global occurrence from the endoscopic expansion

### 5.1. Endoscopic inputs

For Theorem 3 we use the following inputs separately from §1.

1. Mok's quasi-split classification, stable multiplicity formula,
   endoscopic sign lemma and the twisted stabilization and transfer
   results they require. See
   [Mok, Theorems 2.5.1–2.5.2](https://arxiv.org/pdf/1206.0882#page=32)
   and [KMSW Proposition 3.3.1](https://arxiv.org/pdf/1409.3731#page=150).
2. The ordinary stabilized discrete identities, including parameter
   separation and compatible transfer-factor normalizations, in
   [KMSW (3.1.3)–(3.1.5)](https://arxiv.org/pdf/1409.3731#page=144),
   and the endoscopic expansion of
   [KMSW Proposition 3.6.1](https://arxiv.org/pdf/1409.3731#page=163)
   in the required range.
3. The bounded pure-inner local classification and normalized character
   identities, together with the corrected anti-tempered theorem in
   §4.1, in compatible Whittaker and pure-inner normalizations.
4. Weak general linear transfer for the lower-rank Hermitian unitary
   discrete spectrum, and the general linear discrete-spectrum and
   uniqueness theorems.

The ordinary and twisted stabilization dependencies are retained
explicitly. For recent work on the underlying stabilization questions
see [Halleck-Dubé, §§1.1 and 1.14](https://arxiv.org/pdf/2611.26750v1#page=15).

[KMSW Theorem* 1.7.1 and its qualification](https://arxiv.org/pdf/1409.3731#page=89)
and [Theorem 5.0.5](https://arxiv.org/pdf/1409.3731#page=206)
have local classification and local intertwining hypotheses. The
argument here uses the endoscopic expansion and excludes the proper-Levi
terms directly. It does not assume the unrestricted nongeneric
pure-inner global multiplicity formula.

### 5.2. Elimination of proper-Levi terms

Fix the discrete parameter $\psi$ and its general linear datum
$\psi_N$. Use the parameter separation of
[KMSW (3.3.1)–(3.3.2)](https://arxiv.org/pdf/1409.3731#page=149).
The distribution $I_{\mathrm{disc},\psi}^G$ groups the terms with
$t=t(\psi_N)$ over **all** weak classes $c$ mapping to $c(\psi_N)$
under the chosen embedding.

Before any exclusion, the invariant discrete distribution contains
proper-Levi Weyl-intertwining contributions in addition to the actual
discrete trace.

A proper $F$-Levi of $G$ has the form

$$
M=\prod_j\operatorname{Res}_{E/F}\mathrm{GL}_{a_j}
\times U(V_0)
$$

with at least one general linear factor and a smaller Hermitian space
$V_0$. The unitary factor may be trivial.

By [Chen–Zou, Theorem 2.1](https://ems.press/content/serial-article-files/49591#page=9),
[DOI](https://doi.org/10.4171/JEMS/1564),
every discrete occurrence on the smaller Hermitian unitary factor
has weak standard transfer given by an elliptic Arthur datum.
Only the almost-everywhere finite-place statement is needed here.
The theorem permits empty parameter sectors and supplies no occurrence
claim for a chosen lower-rank parameter.

Alternatively, the weak support required in this argument can be
obtained inductively from the stabilized support identities in
[KMSW Corollary 3.3.2 and its proof](https://arxiv.org/pdf/1409.3731#page=151).
Outside parameter support, the invariant distribution vanishes by
stabilization and quasi-split stable support. Lower-rank weak support
and the general linear classification exclude the proper-Levi
contributions there. The actual discrete trace consequently vanishes
there as well. This induction needs weak support, without a lower-rank
formula for all individual nongeneric multiplicities.

The discrete spectrum of the general linear factors consists of unitary
Speh strings. Absorb any unitary norm shifts in the unitary cuspidal
bases. Under the standard Levi embedding a block $\tau[b]$ contributes

$$
\tau[b]\boxplus\tau^{c,\vee}[b].
$$

Use the compatible character normalizations for the fixed stable
embedding. The two summands are conjugate contragredients. The
lower-rank unitary factor contributes additional centered strings.

Suppose such a Levi term had the prescribed weak standard image.
General linear uniqueness identifies its cuspidal multiset with that
of $\psi_N$. Formula (3) then identifies its full multiset of centered
strings. In particular, overlaps among strings of the same cuspidal
base and different lengths cannot disguise a repeated block.

If $\tau^{c,\vee}\ne\tau$, the parameter contains an exchanged pair.
If $\tau^{c,\vee}=\tau$, the same formal block occurs at least twice.
Both alternatives contradict discreteness of $\psi$.

This argument excludes the proper-Levi terms at the prescribed weak
finite support independently of the archimedean index $t$. The
separated stabilized identity and quasi-split stable support give
vanishing away from $t(\psi_N)$. In particular, one need not infer
archimedean support from the finite-place assertion of Chen–Zou.

At the specified parameter we obtain

$$
\boxed{
I_{\mathrm{disc},\psi}^{G}(f)
=\operatorname{tr}R_{\mathrm{disc},\psi}^{G}(f).
}
\tag{8}
$$

Equation (8) identifies the actual discrete trace. A residual
representation belonging to the $M=G$ term is still a discrete
representation. Cuspidality requires an additional argument.

### 5.3. Character orthogonality

Let $s_\psi$ be the image of the central element $-I$ of the Arthur
$\mathrm{SL}_2$. In the full sign group it is represented by

$$
s_\psi=\sum_{i:\ d_i\ {\rm even}}e_i.
$$

Its local image is $s_{\psi_v}$.

For a discrete parameter the connected component of the global
centralizer modulo center is trivial. The coefficients
$e_\psi(x)=i_\psi(x)$ of
[KMSW (3.3.3)–(3.3.5)](https://arxiv.org/pdf/1409.3731#page=150)
are therefore one.

By [KMSW Lemma 3.5.6](https://arxiv.org/pdf/1409.3731#page=158)
and [Proposition 3.6.1](https://arxiv.org/pdf/1409.3731#page=163),

$$
I_{\mathrm{disc},\psi}^{G}(f)
=
\frac1{|\mathcal S_\psi|}
\sum_{x\in\mathcal S_\psi}
\epsilon_\psi(x)\,
f'_{G,\Xi}(\psi,s_\psi x^{-1}).
\tag{9}
$$

Here $\epsilon_\psi$ is the global Arthur character, and the prime
denotes the endoscopic linear form in the specified inner-twist
normalization.

For $x\in\mathcal S_\psi$ choose a lift $\widetilde x\in A$ and write
$x_v=\operatorname{loc}_v(\widetilde x)$. At a nonsplit finite place the
local endoscopic character relation is

$$
f'_v(\psi_v,y)
=e(G_v)\sum_{\eta_v}
\eta_v(s_{\psi_v}y)
\operatorname{tr}\pi_v(\psi_v,\eta_v)(f_v).
$$

This is the normalization of
[KMSW (1.6.1)](https://arxiv.org/pdf/1409.3731#page=81)
and Liu–Lo–Shahidi 5.1(b-2). The sum ranges over characters with the
required central restriction.

At $y=\operatorname{loc}_v(s_\psi-\widetilde x)$, using additive notation
for the full component groups, the local Arthur element cancels.
Equivalently, in multiplicative notation,

$$
\eta_v(s_{\psi_v}s_{\psi_v}x_v^{-1})
=\eta_v(x_v^{-1})=\eta_v(x_v).
$$

At split places the component group is trivial. The product of the
local Kottwitz signs is one. The product of the central restrictions is
one by global reciprocity for the coherent pure inner twist.
Consequently the product of localized characters is independent of
the lift $\widetilde x$.

For factorizable tests the global character expansion is

$$
f'_{G,\Xi}(\psi,s_\psi x^{-1})
=
\sum_{\boldsymbol\eta}
\left(\prod_v\eta_v(x_v)\right)
\prod_v\operatorname{tr}\pi_v(\psi_v,\eta_v)(f_v).
\tag{10}
$$

At almost all places the group, parameter and normalizations are
unramified. The distinguished spherical member is the unique one
with trivial label by
[KMSW Proposition 1.5.2(3),(5)](https://arxiv.org/pdf/1409.3731#page=79).
On the quasi-split group the corrected local identities determine
the same labeled distributions by Fourier inversion with compatible
transfer normalizations.

Take hyperspecial unit tests outside a sufficiently large finite set,
with hyperspecial volume one. Only the distinguished members contribute
there. This gives the restricted-product interpretation of (10).

For a tuple put

$$
\eta_{\boldsymbol\pi}
=\prod_v\operatorname{loc}_v^*\eta_v.
$$

This is a character of $\mathcal S_\psi$ by the central product formula.
Combining (8)–(10), the coefficient of the tuple is

$$
\frac1{|\mathcal S_\psi|}
\sum_{x\in\mathcal S_\psi}
\epsilon_\psi(x)\eta_{\boldsymbol\pi}(x^{-1})
=
\begin{cases}
1,&\eta_{\boldsymbol\pi}=\epsilon_\psi,\\
0,&\text{otherwise}.
\end{cases}
$$

We conclude that

$$
\boxed{
\operatorname{tr}R_{\mathrm{disc},\psi}^{G}(f)
=
\sum_{\boldsymbol\eta:\,
\prod_v\operatorname{loc}_v^*\eta_v=\epsilon_\psi}
\prod_v\operatorname{tr}\pi_v(\psi_v,\eta_v)(f_v).
}
\tag{11}
$$

The trace identities are interpreted at fixed level and archimedean
type, followed by variation of the finite set of test places.
Independence of irreducible characters identifies the multiplicities.

In general such an expansion counts packet entries, including any
repetitions. In the present family (6) gives distinct irreducible
members for distinct available local labels, and the split packets
are singletons. Hence each occurring representation has multiplicity
one.

This deduction uses the separated endoscopic expansion of Proposition
3.6.1. The comparison involving induced representations and normalized
intertwining operators in the subsequent Lemma 3.6.2 is unnecessary
after (8).

### 5.4. Existence and finite completion

Choose local members agreeing with the prescribed finite list and
taking the distinguished unramified member almost everywhere. Their
availability on the given form was proved in §4.2.

The discrepancy

$$
\Delta=\epsilon_\psi
\left(\prod_v\eta_v\circ\operatorname{loc}_v\right)^{-1}
$$

is a character of $A$ trivial on $z$.

Choose an inert finite place $v_0$ outside the prescribed and exceptional
places. Such places exist by Chebotarev. The injection (7) extends
$\Delta$ to a character of $A_{v_0}$ trivial on $z_{v_0}$.

Multiplying the chosen label at $v_0$ by this extension preserves its
central restriction and corrects the global product. Equation (11)
gives the required occurrence.

The argument works for either value of the global Arthur character on
each generator. It requires no global triviality assumption on
$\epsilon_\psi$.

### 5.5. Recovery

Starting from the enhanced arithmetic datum, the fixed general linear
correspondence gives $\psi$, equation (6) gives the nonsplit local
members, and the split classification gives the remaining ones.
Equation (11) determines the occurrence.

Conversely, the standard transfers of an individual occurring
representation at almost all places determine the general linear
isobaric multiset. General linear uniqueness and (3) recover the
formal Arthur strings. The prescribed normalizations recover the
arithmetic generators.

The individual packet labels are then recovered by the local
injectivity established in §4.1.

This completes the proof of Theorem 3. $\square$

## 6. Two cuspidal members with identical ordinary local parameters

The following example uses the automorphic inputs of §5.1. Its
arithmetic side requires only rank-one reciprocity.

Put

$$
F=\mathbf Q(\sqrt{-14}),\qquad
K=\mathbf Q(\sqrt{-7}),\qquad
E=FK=F(\sqrt2).
$$

Let $H$ be a hyperbolic Hermitian plane for $E/F$ and set

$$
V=H\perp\langle1,-3\rangle,\qquad G=U(V).
$$

### 6.1. The Hermitian form

The prime $3$ splits into two places $v_1,v_2$ of $F$ because
$-14\equiv1\pmod3$. Both places are inert in $E/F$, since
$-7\equiv2\pmod3$. In particular

$$
F_{v_i}=\mathbf Q_3,\qquad E_{u_i}\simeq K_3
$$

with $K_3/\mathbf Q_3$ unramified quadratic.

The extension $E/F$ splits above $2$, since $-7$ is a square in
$\mathbf Q_2$. It splits above $7$, since $2$ is a square in
$\mathbf Q_7$. Away from these primes the biquadratic extension is
unramified. Thus $E/F$ is unramified at every finite place.

At either $v_i$, the binary summand $\langle1,-3\rangle$ is anisotropic.
Indeed $3$ has odd valuation and is not a norm from the unramified
quadratic extension. At every other nonsplit finite place it is a unit
norm.

It follows that $G$ has precisely two non-quasi-split finite
localizations, each of Witt index one. Its global Witt index is one,
since it contains $H$ and is not split at the two indicated places.

The pure-inner central restrictions are negative at $v_1,v_2$ and
positive elsewhere. At infinity $F$ is complex and the extension splits.

### 6.2. The character and the global sign

Write $\delta_K=\sqrt{-7}$ with positive imaginary part under the
chosen embedding. The field $K$ has class number one and units
$\{\pm1\}$.

For ideals prime to $(\delta_K)$ define

$$
\chi_0((\alpha))=
\left(\frac{\alpha\bmod\delta_K}{7}\right)
\frac{\alpha}{|\alpha|}.
$$

Changing the generator by $-1$ changes both factors by $-1$. This
defines a unitary Hecke character with infinity component
$(z/|z|)^{-1}$. Explicitly the local unit character at $(\delta_K)$
is the quadratic residue character modulo $\delta_K$, and its value
on $\delta_K$ is $i$. These choices cancel the infinite component on
$\delta_K$ and on the global units.

Its restriction to rational idèles is $\omega_{K/\mathbf Q}$. At
primes away from $7$ this follows from the values on rational principal
ideals and quadratic reciprocity. At $7$ the unit restriction is the
Legendre character and the value on $7=-\delta_K^2$ is $1$.
At infinity the restriction is the sign character.

The character $\chi_0\nu_K^{-1/2}$ is algebraic, since its archimedean
component is $z^{-1}$. Put

$$
\chi=\chi_0\circ N_{E/K}.
$$

For an idèle of $F$, its norm to $K$ viewed inside $E$ is the rational
norm from $F$. Thus

$$
\chi|_{\mathbf A_F^\times}
=\omega_{K/\mathbf Q}\circ N_{F/\mathbf Q}
=\omega_{E/F}.
$$

Hence $\chi$ is conjugate-symplectic. It is unramified at every
nonsplit finite place of $F$, since the potential ramification over
$7$ is at split places.

Consider

$$
\boxed{\psi=\chi[3]\boxplus\chi[1].}
$$

Both blocks have the required negative sign before tensoring with
their odd-dimensional Arthur factors. They are distinct formal
constituents.

The global Arthur character is trivial. In the explicit formula of
[Ichino, Lemma 6.5](https://arxiv.org/pdf/2002.09148#page=23),
the only cross term is

$$
\epsilon(1/2,\chi\times\chi^\vee)^{\min(3,1)}
=\epsilon(1/2,\mathbf1_E)=1.
$$

This also follows from the adjoint definition in
[Mok (2.5.3)–(2.5.6)](https://arxiv.org/pdf/1206.0882#page=34).

For $w=3$ let $R$ be the rank-one arithmetic partner of
$\chi\nu_E^{-1/2}$. The generators for lengths three and one are
$R$ and $R(-1)$, respectively. Formula (2) becomes

$$
\boxed{
D=R\oplus R(-1)^{\oplus2}\oplus R(-2).
}
\tag{12}
$$

Its weights are $1,3,3,5$. In particular the repeated middle
constituent is compatible with discreteness of the formal Arthur
parameter.

### 6.3. The two supercuspidal local choices

At either $v_i\mid3$, write $\rho=\chi_{u_i}$. The tempered swap is

$$
\phi_{v_i}^b=
\rho\boxtimes S_3^D\oplus\rho\boxtimes S_1^D.
$$

The full component group is $\mathbf F_2^2$, with generators ordered
by lengths three and one. The available Arthur labels on the given
non-quasi-split form are

$$
(-,+),\qquad (+,-).
$$

There are two good-parity constituents with the same Weil character.
Consequently $m_\rho=2$, and the correction character in (6) is

$$
\kappa_{\psi_{v_i}}^{\mathrm{corr}}
=\bigl((-1)^{3(2-1)},(-1)^{1(2-1)}\bigr)
=(-,-).
$$

It interchanges the two available labels.

Both tempered labels satisfy the supercuspidal criterion of
[Liu–Lo–Shahidi, Theorem 7.2](https://arxiv.org/pdf/2405.17407#page=21).
The parameter is discrete, the length-three block has the required
length-one predecessor of the same Weil type, and their signs are
opposite. There is no length-two condition to impose here.

In general this criterion requires no gaps in each chain, alternating
signs on consecutive lengths differing by two, and a negative label
at length two whenever it occurs.

The irreducible Aubert dual of a supercuspidal is itself. Thus (6)
identifies both Arthur members as distinct supercuspidals with the
same ordinary unenhanced parameter $\phi_{v_i}^b$.

### 6.4. Global occurrence

Take the distinguished trivial Arthur labels at all other nonsplit
finite places and the unique packet members at split places. At
$v_1,v_2$ make the following choices.

| Global member | $v_1$ | $v_2$ |
|---|---|---|
| $\pi^{(1)}$ | $(-,+)$ | $(-,+)$ |
| $\pi^{(2)}$ | $(+,-)$ | $(+,-)$ |

At both exceptional places the localization map is the identity on
the two generators. Each row therefore has trivial global character
product, as required by $\epsilon_\psi=1$.

Equation (11) gives two distinct multiplicity-one occurrences.
Each is cuspidal, since the discrete residual spectrum cannot have
a supercuspidal local component arising from a proper parabolic.

With the other local choices fixed, the two crossed choices at
$v_1,v_2$ have nontrivial global product and are excluded.

### 6.5. The ordinary monodromy discrepancy

At each $u_i$ above $3$ the residue cardinality is $9$. The norm
character construction gives

$$
\chi_{u_i}(3)=\chi_{0,3}(3)
=\left(\frac37\right)=-1.
$$

Here $E_{u_i}\simeq K_3$, and the local norm to $K_3$ on the chosen
branch is the identity.

After applying the common arithmetic normalization $\nu_{u_i}^{-3/2}$,
the semisimple geometric-Frobenius matrix for both the projected and
the ordinary standard parameters can be written

$$
\Phi=\operatorname{diag}(-3,-27,-243,-27).
$$

The projected arithmetic representation (12) has monodromy

$$
N_D=0.
$$

For either actual member the ordinary parameter contains the Deligne
factor $S_3^D$. With the indicated ordering and a compatible basis,
its monodromy is

$$
\boxed{
N_{\mathrm{ord}}=E_{12}+E_{23}.
}
$$

Direct computation gives

$$
\Phi N_{\mathrm{ord}}\Phi^{-1}=9^{-1}N_{\mathrm{ord}},
\qquad
\operatorname{rank}N_{\mathrm{ord}}=2,
\qquad
\operatorname{rank}N_{\mathrm{ord}}^2=1,
\qquad
N_{\mathrm{ord}}^3=0.
$$

At every other nonsplit finite place the two representations have the
same distinguished spherical member. At all split places, including
the complex archimedean place, they have the same singleton member.

We have therefore proved both assertions below, subject to the
automorphic inputs of §5.1.

1. The ordinary Weil–Deligne representation of an individual
   nongeneric Arthur member can differ from that of the standard
   arithmetic projection, even after Frobenius semisimplification.
2. The entire collection of ordinary unenhanced local Langlands
   parameters need not distinguish individual cuspidal automorphic
   representations on the same Hermitian pure inner twist.

The good standard Frobenius family cannot be repaired by replacing $D$
with another semisimple geometric representation having the same
almost-everywhere characteristic polynomials and the desired nonzero
monodromy. Chebotarev and Brauer–Nesbitt would identify that
representation with $D$.

## 7. An independent rank-three theorem

There is a separate realization using the classical multiplicity
formula for unitary groups in three variables.

Let $E/F$ be CM. For a conservative statement assume every dyadic place
of $F$ splits in $E$. Let $V$ be any three-dimensional Hermitian space
and $G=U(V)$.

Let $\chi$ be a unitary Hecke character of $E$ with

$$
\chi|_{\mathbf A_F^\times}=\omega_{E/F},
\qquad
A=\chi\nu_E^{-1/2}\ \text{algebraic}.
$$

Let $R$ be the rank-one arithmetic partner of $A$. Consider the
central-trivial parameter

$$
\psi_\chi=\chi[2]\boxplus\chi^{-2}[1].
$$

The length-two block has negative conjugate-duality sign and the
singleton has positive sign. At central weight zero the projected
arithmetic representation is

$$
\boxed{
D_\chi=R\oplus R(1)\oplus R^{-2}(-1).
}
$$

Indeed the projected standard characters are
$\chi\nu_E^{-1/2}$, $\chi\nu_E^{1/2}$ and $\chi^{-2}$.
The arithmetic weights are $1,-1,0$, respectively. The weight-one
constituent recovers $R$.

### Theorem 4. Rogawski family

In the near-equivalence class associated with $\psi_\chi$ on the
trivial-central-character spectrum of $U(V)$, the discrete occurrences
are precisely the restricted products of available local members
$\sigma_v^{\varepsilon_v}$ with

$$
\varepsilon_v=+1\quad\text{almost everywhere},
\qquad
\prod_v\varepsilon_v=\epsilon(1/2,\chi^3).
$$

Every such product occurs with multiplicity one. The available signs
are as follows.

| Place | Available members |
|---|---|
| Split | $+$ only |
| Nonsplit finite | $+$ nontempered quotient and $-$ supercuspidal |
| Real $U(2,1)$ or $U(1,2)$ | $+$ nontempered quotient and $-$ discrete series |
| Compact real | $-$ only |

Every finite prescription of available local members admits a
completion. An occurring product is noncuspidal exactly when every
sign is positive and $L(1/2,\chi^3)\ne0$.

**Proof.** Use Jonathan Rogawski,
*Automorphic representations of unitary groups in three variables*,
Annals of Mathematics Studies 123 (1990), especially p. 202, and
*The multiplicity formula for A-packets*, in
*The zeta functions of Picard modular surfaces* (1992), pp. 395–419,
Theorems 1.1–1.2 and pp. 396–397.

The exact projective formulation, including the cuspidality criterion
and references to these results, is
[Bakić–Horawa–Li-Huerta–Sweeting, Theorem 3.11(1),(4)](https://arxiv.org/pdf/2405.17375v2#page=13).
Their [§§3.4–3.5](https://arxiv.org/pdf/2405.17375v2#page=10)
give the local descriptions.

Their [Lemma 3.1](https://arxiv.org/pdf/2405.17375v2#page=8)
identifies the projective quotient in odd dimension. In this case
the composite on $H^1$ induced by the central inclusion and determinant
is cubing on $F^\times/N_{E/F}E^\times$, a group of exponent two.
It is injective. The same holds locally. This gives the required
passage from the projective spectrum to the trivial-central-character
spectrum on $U(V)$.

There are infinitely many unused inert places with both local signs
available. Choosing the required sign at one such place adjusts the
global product while preserving all prescribed choices. $\square$

### 7.1. Ordinary local parameters

At a nonsplit finite place the ordinary standard parameters of the
two members are

$$
\begin{array}{c|l}
+ &
\chi_u\nu_u^{1/2}\oplus\chi_u^{-2}
\oplus\chi_u\nu_u^{-1/2}\\[2mm]
- &
\chi_u^{-2}\oplus\chi_u\boxtimes S_2^D.
\end{array}
$$

For the local theta-lift description use
[Bakić–Horawa–Li-Huerta–Sweeting, §3.3 and Proposition 3.5](https://arxiv.org/pdf/2405.17375v2#page=11).
Their lifting characters are $(\chi,\chi^3)$.
For the parameter calculation use
[Haan, Theorem 3.4(ii)–(iii)](https://arxiv.org/pdf/1501.00885#page=11)
with the trivial initial parameter and the prescribed lifting characters
of his §3.1.

The two formulas are matched by representation type. The
nontempered lift is the positive member, and the supercuspidal lift
is the negative member. This avoids identifying raw local epsilon
signs across different additive-character and skew-Hermitian
conventions.

The first-occurrence description is also consistent with
[Atobe–Gan, Theorems 4.1, 4.3 and 4.5(1)](https://arxiv.org/pdf/1602.01299#page=11).

At a split place the singleton has the positive standard parameter on
the chosen ordered branch and its contragredient on the other branch.

Thus the ordinary monodromy has rank zero for the positive finite
member and rank one for the negative finite member. The projected
arithmetic representation always has zero monodromy.

These statements use rank-one arithmetic reciprocity and the specific
classical unitary and theta-lifting results. They are independent of
the higher-rank deduction in §5.

The projective theorem concerns the displayed central-trivial family.
Determinant twists give further examples. A reduction of an arbitrary
pair $\mu[2]\boxplus\nu[1]$ to precisely this family by a common twist
requires a compatible cube root of $\mu/\nu$.

## 8. Scope and remaining inputs

The results separate as follows.

| Assertion | Scope and input |
|---|---|
| Arithmetic parametrization and recovery of signed strings | Arbitrary discrete formal Arthur strings in the stated GL arithmetic range, conditional on §1 |
| Standard projected Weil–Deligne comparison | All finite places under the strong arithmetic hypotheses |
| Recovery of local Arthur parameters from the projection | Bounded local generators, both Deligne and Arthur lengths retained |
| Pure-inner occurrence and multiplicity | The anti-tempered family of §4, subject to the endoscopic inputs of §5.1 |
| Arbitrary finite completion | The component-map injection from odd constituent ranks and distinct Arthur lengths |
| Explicit pure-inner rank-four pair | The automorphic inputs of §5.1 and classical rank-one arithmetic |
| Central-trivial rank-three family | Rogawski's multiplicity formula and the indicated local theta correspondence |

For additional generality,
[Chen–Zou, Theorem 7.7 and Remarks 7.8–7.9](https://ems.press/content/serial-article-files/49591#page=55)
give a multiplicity formula in terms of theta packets for Hermitian
unitary groups of global Witt index one and for the cases covered by
their [Assumption 7.2](https://ems.press/content/serial-article-files/49591#page=51).
The latter requires $n_i>\operatorname{Witt}(V)$ whenever $d_i>1$ and
holds automatically in Witt index zero.

Their theta-packet formula is a separate input. Identifying its
nonsplit pure-inner local labels with a chosen endoscopic
parametrization requires a comparison theorem. It does not by itself
supply the local multiplicity-free assertion, the arbitrary completion
statement or all ordinary monodromy operators used here.

For more general arithmetic strings, boundedness of the local Weil
parameter allows nonzero Deligne monodromy. If a nontrivial Arthur
factor is present as well, the local parameter can lie outside the
anti-tempered range of Liu–Lo–Shahidi. The local character identities
and the requisite packet information then have to be supplied
separately.

Finally, even where all the stated hypotheses apply, the projected
geometric representation determines a formal global Arthur parameter.
An individual automorphic occurrence also requires the compatible
packet enhancements. The rank-four example shows that supplying every
ordinary unenhanced local parameter can still leave this ambiguity
unresolved.
