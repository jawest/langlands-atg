# Mixed Arthur blocks of lengths three and four on pure inner unitary groups

*Two local character calculations and a conditional compact global family*

## Abstract

For the non-quasi-split group $U(2b)$ we compute the positive endoscopic multisets of $\rho\boxtimes S_2^D\boxtimes S_b^A$ at $b=3,4$, where $\rho$ is the unramified character of the required sign. At length three the two members have different ordinary monodromy. At length four the two members have the same ordinary Langlands parameter, and its monodromy differs from the evaluation of the Arthur parameter.

Under the separated stabilization and quasi-split classification hypotheses of §5, for every even $m\ge2$ we construct a compact-at-infinity $U(8)$ over $\mathbf Q$ and a family of ordinary local parameters with **exactly $2^m$** distinct cuspidal representations in its fibre, each of multiplicity one. Additional freedom in the full near-equivalence class is controlled by zeros of classical Hecke eigenvalues at inert primes. We impose no nonvanishing hypothesis.

Appendix A gives a separately conditional Aubert identity for arbitrary $b$. Appendix B specifies the scope of the finite checks.

## 1. Conventions and local result

Let $E/F$ be an unramified quadratic extension of nonarchimedean local fields of characteristic zero and odd residue characteristic. Write $G^*=U(2b)^*$ for the quasi-split group and $G^-=U(2b)^-$ for its non-quasi-split Hermitian pure inner form. Use $\nu=|\cdot|_E$, normalized induction, the stable embedding $\kappa=+1,\chi_+=1$, a fixed Whittaker datum and compatible pure twists.

Let $S_j$ denote the irreducible $j$-dimensional representation of $\mathrm{SL}_2$, with $D$ for the Deligne factor and $A$ for the Arthur factor. The unramified character $\rho$ with $\rho(\varpi_E)=(-1)^{b-1}$ has conjugate-duality sign $(-1)^{b-1}$ by rank-one transfer. Put

$$
\psi_{2,b}=\rho\boxtimes S_2^D\boxtimes S_b^A,\qquad
\Delta_b=\rho(S_{b+1}^D\oplus S_{b-1}^D).
$$

The block has sign $-1$. Its diagonal restriction is $\Delta_b$. Evaluation on the Arthur norm cocharacter gives

$$
\phi_{\mathrm{pr},b}=\bigoplus_{j=0}^{b-1}
        \rho\nu^{(b-1)/2-j}S_2^D .
$$

Ordinary local parameters below are written after stable base change. The fixed embedding is injective on parameter classes by [KMSW, Lemma 1.2.5](https://arxiv.org/pdf/1409.3731#page=61). An ordinary parameter carries no enhancement here.

Write $S_\psi$ for the stable quasi-split distribution. Let $T_x S_\psi$ be the distribution on tests $f^-$ of $G^-$ given by evaluating $S_\psi$ on the matching transfer $f_x^*$ for the central datum $x=\pm I$. The full Arthur centralizer is $\mu_2$. The only permitted Arthur character is $\kappa^-$ with $\kappa^-(-I)=-1$. Since $e(G^-)=-1$ and $s_{\psi_{2,b}}=(-1)^{b-1}I$, the scalar prescribed for the inner multiset is

$$
e(G^-)\kappa^-(xs_{\psi_{2,b}})=(-1)^b\kappa^-(x).
$$

By an *endoscopic multiset* we mean the irreducible characters with nonnegative integral multiplicities satisfying these identities. The two central data exhaust the strict identities in this one-block setting by [KMSW, Lemma 1.4.1](https://arxiv.org/pdf/1409.3731#page=75). Character independence gives uniqueness. No comparison with a theta construction is implicit.

**Theorem 1.** Use the local transfer inputs in §§2–3. On $G^-$ the multiset consists of the following members, each once. The table suppresses $\rho$ and all its $S_j$ are Deligne factors.

| $b$ | Member | Ordinary parameter | Jordan partition |
|---|---|---|---|
| 3 | Supercuspidal | $S_4\oplus S_2$ | $(4,2)$ |
| 3 | Non-tempered | $\nu S_2\oplus S_2\oplus\nu^{-1}S_2$ | $(2,2,2)$ |
| 4 | First non-tempered quotient | $\nu^{3/2}S_2\oplus S_3\oplus S_1\oplus\nu^{-3/2}S_2$ | $(3,2,2,1)$ |
| 4 | Second non-tempered quotient | $\nu^{3/2}S_2\oplus S_3\oplus S_1\oplus\nu^{-3/2}S_2$ | $(3,2,2,1)$ |

The last two rows have different ordinary enhancements. At length three the assertion that both members always have the diagonal parameter already fails.

## 2. The twisted general-linear calculations

Write $[k]_t=\operatorname{St}_k(\rho)\nu^t$ and $[k]=[k]_0$. For the standard module with Speh quotient $\operatorname{Speh}([2],b)$ use segments

$$
[a_i,c_i]=[i-1-b/2,i-b/2]\qquad(1\le i\le b).
$$

List endpoints in increasing order. For $w\in S_b$, pair $a_i$ with $c_{w(i)}$, require $a_i\le c_{w(i)}+1$, omit empty segments, and arrange the factors in Langlands order. Denote the standard module by $I_w$ and its simple quotient by $L_w$. The ordinary transition formula is

$$
[I_x]=\sum_{w\ge x\ {\rm admissible}}P_{x,w}(1)[L_w].
\tag{1}
$$

See [Gurevich, §3.3, equation (3)](https://arxiv.org/pdf/1609.04542#page=11) and [Lapid–Mínguez, §10.1, display preceding (27)](https://arxiv.org/pdf/1605.08545#page=61). We use the two-segment exact sequence in Langlands order. Replacing two linked segments by their union and intersection gives the submodule. Nested segments commute. See also [Lapid–Mínguez, Theorem 1 and §2](https://albertominguez.com/papers/lapid_minguez_tadic.pdf#page=3).

The pinned involution $\theta(g)=J_N\,{}^t\bar g^{-1}J_N^{-1}$, with alternating antidiagonal $J_N$, sends $w$ to $w_0w^{-1}w_0$. Exchanged irreducibles contribute zero to the twisted character. A tilde denotes the twisted character with Whittaker-normalized extension on each standard module and the induced quotient extension on its Langlands quotient.

### 2.1. Extension scalars and the open cell

**Lemma 2.** Let $I$ be a finite-length admissible standard module with simple cosocle $L$ and $[I:L]=1$. Then $\operatorname{End}(I)=\mathbf C$. If $I$ embeds in $J$ and $[J:L]=1$, the image is the unique submodule of $J$ isomorphic to $I$.

**Proof.** Subtract the scalar induced by an endomorphism on $L$. Its image is then contained in the radical. Every nonzero quotient of $I$ has a simple quotient, necessarily $L$, which cannot occur in the radical. For uniqueness, two images must have an intersection containing $L$ as a composition factor, by additivity in their sum. A nonzero quotient of either image by the intersection would have quotient $L$ again. This contradicts multiplicity one. $\square$

For a fixed index, uniqueness makes each such image invariant under the pinned involution. Two intertwining operators extending $\theta$ on it differ by a scalar. To determine that scalar, group equal real exponents into tempered Levi factors as in [Mok, §3.2, equations (3.2.1)–(3.2.6)](https://arxiv.org/pdf/1206.0882#page=46). For palindromic block sizes $n_1,\ldots,n_r$ with sum $N$, take a signed block reversal with blocks $\epsilon_j I_{n_j}$ in position $(r+1-j,j)$, where

$$
\epsilon_{r+1-j}=(-1)^{N-n_j}\epsilon_j .
$$

It is fixed by $\theta$ and preserves the within-block generic character. The condition is consistent on the central block since there $N-n_j$ is even.

By [Casselman–Shalika, Proposition 1.2 and Theorems 1.4 and 1.6](https://www.numdam.org/item/CM_1980__41_2_207_0.pdf#page=6), Whittaker coinvariants are exact, are computed on the open cell and identify with the inducing Levi's Whittaker line. This identification is equivariant. Indeed the reversal is fixed, the generic character is preserved and the change of variables by the involution preserves Haar measure. A compactly supported open-cell section with a small character-trivial bump and inducing Whittaker value one gives a nonzero integral also at reducibility. This uses no convergence assertion about an unrestricted endpoint integral.

Each standard below has one-dimensional Whittaker coinvariants. An embedding induces an injection and hence an isomorphism of these lines. The scalar on the restricted extension is therefore $+1$. This also fixes the quotient extension in Mok's definition when the quotient itself is nongeneric.

### 2.2. Length three

All six permutations are admissible and each constituent of $I_{123}$ occurs once. The fixed indices give

| Index | Standard module |
|---|---|
| $123$ | $[2]_1\times[2]\times[2]_{-1}$ |
| $231$ | $[3]_{1/2}\times[3]_{-1/2}$ |
| $312$ | $[1]_{1/2}\times[4]\times[1]_{-1/2}$ |
| $321$ | $[4]\times[2]$ |

The remaining pair is $132,213$. In this fixed order the submatrix of (1) is

$$
\begin{pmatrix}
1&1&1&1\\0&1&0&1\\0&0&1&1\\0&0&0&1
\end{pmatrix}.
$$

Link the first two segments of the leading standard in descending order. The resulting length-three segment and singleton are nested. Linking either of them with the last segment after commuting nested factors as necessary embeds $I_{231}$ and $I_{312}$. Their intersection is $I_{321}$, their only common constituent and a submodule of both. Lemma 2 and the open-cell argument identify the extensions. The remaining exchanged pair has zero twisted trace. Thus

$$
\boxed{\widetilde\Theta_{2,3}=
 \widetilde I_{123}-\widetilde I_{231}-\widetilde I_{312}+\widetilde I_{321}.}
\tag{2}
$$

### 2.3. Length four

The 18 admissible permutations are those with $w(4)\ne1$. The ordinary length of $I_{1234}$ is 19. The only nonconstant polynomials in (1) on admissible pairs are
$P_{1234,3412}=P_{1324,3412}=1+q$.

| Name | Index | Standard module |
|---|---|---|
| $A$ | $1234$ | $[2]_{3/2}\times[2]_{1/2}\times[2]_{-1/2}\times[2]_{-3/2}$ |
| $B$ | $1324$ | $[2]_{3/2}\times[3]\times[1]\times[2]_{-3/2}$ |
| $C$ | $2143$ | $[3]_1\times[1]_1\times[3]_{-1}\times[1]_{-1}$ |
| $D$ | $3412$ | $[4]_{1/2}\times[4]_{-1/2}$ |
| $E'$ | $4123$ | $[1]_1\times[5]\times[1]\times[1]_{-1}$ |
| $F'$ | $4312$ | $[5]\times[3]$ |

These are the six fixed indices. Their ordinary submatrix is

$$
\begin{pmatrix}
1&1&1&2&1&1\\
0&1&0&2&1&1\\
0&0&1&1&1&1\\
0&0&0&1&0&1\\
0&0&0&0&1&1\\
0&0&0&0&0&1
\end{pmatrix}.
\tag{3}
$$

We claim the twisted identity

$$
\boxed{\widetilde\Theta_{2,4}=
 \widetilde A-\widetilde B-\widetilde C+\widetilde D+\widetilde E'-\widetilde F'.}
\tag{4}
$$

1. Link the central pair in $A$ to obtain $B\hookrightarrow A$. Linking the first pair and the last pair gives $C\hookrightarrow A$. Their cosocles occur once in $A$. Lemma 2 and §2.1 identify both restrictions.
2. The invariant image of $B$ contains **both** ordinary copies of $L_{3412}$ in $A$. Thus $A/B$ makes no contribution from this index. No choice of decomposition of that multiplicity space is required.
3. To embed $D$ in $C$, order the latter as $[1]_1,[3]_1,[1]_{-1},[3]_{-1}$. Link the middle pair, commute the nested first factor past the resulting $[4]_{1/2}$, and link the remaining pair. The cosocle of $D$ has multiplicity one in $C$.
4. To embed $E'$ in $C$, link the two length-three segments in that same ordering. To embed $E'$ in $B$, the operations in endpoint notation are

   $$
   [1,2],[0],[-1,1],[-2,-1]
   \ \longrightarrow\ [1,2],[0],[-2,1],[-1]
   \ \longrightarrow\ [1],[-2,2],[0],[-1].
   $$

   The second step includes a nested commutation. The constituents of $E'$ have indices $4123,4132,4213,4312$, all occurring once in $B$. The cosocle occurs once also in $C$ and $A$. The embeddings thus carry the normalized extensions.
5. In $\widetilde A-\widetilde B-\widetilde C+\widetilde D+\widetilde E'$ every fixed quotient except the Speh and generic constituents has cancelled. The generic coefficient is $1-1-1+1+1=1$ by exactness on the Whittaker line. Subtracting the generic $\widetilde F'$ proves (4).

The coefficient of $C$ is negative although $2143$ is even. Multiplying an ordinary fixed-index matrix by a proposed sign vector is a consistency check only. The invariant images and their extension scalars supply the twisted argument.

## 3. Transfer and the two corank-two calculations

### 3.1. Continuation on a fixed transfer

We use [Mok, Proposition 3.1.1(b), Theorem 3.2.1 and Remark 3.2.2](https://arxiv.org/pdf/1206.0882#page=44) for the twisted comparison, and the bounded pure-inner identities of [KMSW, Theorem* 1.6.1](https://arxiv.org/pdf/1409.3731#page=80) together with [Mœglin–Renard, §3.6](https://arxiv.org/pdf/1803.07662#page=10). These are local inputs. Only the bounded part of the starred inner theorem is used. In particular, all equalities involving $T_x$ are tested on transfers from the specified inner form.

Fix $x$, an inner test $f^-$, a transfer $f_x^*$ and a twisted test $h$ lifting its stable orbital-integral class. Keep all three tests fixed. Vary the exponents of the paired outer segments through generic imaginary values, with independent variables for distinct pairs when needed. In $C$ one may group equal-exponent factors into the irreducible tempered representation $[3]\times[1]$ and its partner.

On the generic unitary axis the twisted standard modules are irreducible tempered inductions. Their bounded transfer has two possibilities.

* With only exchanged pairs the minimal Levi is contained in the Siegel Levi requiring Witt index $b$. This Levi cannot transfer to $G^-$ of index $b-1$. The transfer vanishes.
* With a residual discrete unitary parameter, the exchanged pairs give the full normalized induction of the inner tempered packet of the residual parameter. The central scalar is $e(G^-)\kappa^-(x)=-\kappa^-(x)$.

For each compactly supported test one can pass to invariants for a sufficiently small compact open subgroup, chosen involution-stable on the twisted side. In the compact realization the finite-dimensional space of invariants is independent of the exponent. The relevant Hecke matrices are Laurent polynomial in the unramified variables, by the finite set of valuations on the compact support. The inducing involution of §2.1 is fixed as the paired exponents vary. Hence equality of traces on the generic unitary torus gives equality at the desired real exponents, with **full standard inductions** at reducibility. This argument does not impose boundedness at the endpoints.

### 3.2. Length three

Use the bounded endoscopic parametrization and its Langlands-quotient continuation as in [KMSW, p. 55](https://arxiv.org/pdf/1409.3731#page=55). The same quotient prescription in a separate construction is [Chen–Zou, Theorem 2.5.1(8) and Remark 2.5.4](https://arxiv.org/pdf/2008.01771#page=6). We do not need to identify individual character conventions across those constructions.

Write $\pi(\phi,\eta)$ for the bounded member with label $\eta$ and use decreasing lengths in each label. Put

$$
\tau=\pi(\rho S_2,-),\qquad \sigma=\pi(\rho S_4,-),\qquad
\delta_0=\pi(\Delta_3,+,-),\quad\delta_1=\pi(\Delta_3,-,+).
$$

Here and below a pair of signs following a parameter denotes one two-coordinate label. The residual groups for $\tau,\sigma$ are $U_2^-, U_4^-$ respectively.

The four transfers in the order of (2), divided by $-\kappa^-(x)$, are

$$
[2]_1\rtimes\tau,\qquad 0,\qquad [1]_{1/2}\rtimes\sigma,\qquad
\delta_0+\delta_1 .
$$

The first term survives. Its residual length-two factor is essential.

The lowering and supercuspidality criteria are [Mœglin–Renard, §§3.4–3.5](https://arxiv.org/pdf/1803.07662#page=9) and [Liu–Lo–Shahidi, Theorem 7.2, Definition 7.3 and Lemma 7.4](https://arxiv.org/pdf/2405.17407#page=21), abbreviated LLS. The alternating label with negative bottom sign gives $\delta_0$ supercuspidal. The positive bottom sign of $\delta_1$ permits removal of length two. We obtain

$$
\sigma\hookrightarrow\rho\nu^{3/2}\rtimes\tau,\qquad
\delta_1\hookrightarrow\rho\nu^{1/2}\rtimes\sigma.
$$

The anisotropic starting member $\tau$ is supercuspidal. The first embedding of a square-integrable representation at positive exponent establishes reducibility there. By uniqueness in [Tadić, §§2.3 and 2.9](https://arxiv.org/pdf/2006.12609#page=20) the reducibility point of $(\rho,\tau)$ is $\alpha=3/2$.

Use [Tadić, §3.4.3, Proposition 3.7 and (3.4)](https://arxiv.org/pdf/2006.12609#page=36), which allows Hermitian Witt towers with an anisotropic starting space. The residual square-integrable submodule is his $\delta([\alpha];\tau)$ and the final discrete series is his $\pi_4$, the unique discrete series in the encompassing corank-two induction. In the Grothendieck group, with $J$ denoting Langlands quotient,

$$
[2]_1\rtimes\tau=\pi_1+\pi_2,\qquad
[1]_{1/2}\rtimes\sigma=\pi_2+\delta_1,\qquad
\pi_1=J([2]_1\rtimes\tau).
$$

The proposition also gives unitarizability. Substitution into (2) gives

$$
\boxed{T_xS_{\psi_{2,3}}=-\kappa^-(x)(\Theta_{\delta_0}+\Theta_{\pi_1}).}
\tag{5}
$$

Here $s_{\psi_{2,3}}=I$. The ordinary parameters follow by Langlands classification. The ranks of $N,N^2,N^3$ are $(4,2,1)$ for $\delta_0$ and $(3,0,0)$ for $\pi_1$. The latter member has the evaluated parameter.

### 3.3. Length four

For $\xi=(+,-),(-,+)$ put

$$
\begin{aligned}
\tau_\xi&=\pi_{U_4^-}(\rho(S_3+S_1),\xi),\\
\sigma_\xi&=\pi_{U_6^-}(\rho(S_5+S_1),\xi),\\
\delta_\xi&=\pi_{U_8^-}(\rho(S_5+S_3),\xi).
\end{aligned}
$$

Both $\tau_\xi$ are supercuspidal. Each label alternates and the smallest length is one. The same Jacquet formulas give

$$
\sigma_\xi\hookrightarrow\rho\nu^2\rtimes\tau_\xi,\qquad
\delta_\xi\hookrightarrow\rho\nu\rtimes\sigma_\xi .
$$

These shorten $5$ to $3$ and $3$ to $1$ respectively, preserving labels. The competing shortening $5\to3$ in $\delta_\xi$ vanishes by the opposite adjacent signs. The first embedding establishes the reducibility point $\alpha=2$. The same Tadić result gives

$$
X_\xi=[2]_{3/2}\rtimes\tau_\xi=J_\xi+Q_\xi,\qquad
Y_\xi=[1]_1\rtimes\sigma_\xi=Q_\xi+\delta_\xi,
$$

where $J_\xi=J([2]_{3/2}\rtimes\tau_\xi)$ is irreducible and unitarizable. Here $Q_\xi$ is the common constituent $\pi_2$ of that proposition.

The transfers of $A,C,D$ vanish by the missing Siegel Levi. Dividing by $-\kappa^-(x)$ gives

$$
 B\longmapsto\sum_\xi X_\xi,\qquad
 E'\longmapsto\sum_\xi Y_\xi,\qquad
 F'\longmapsto\sum_\xi\delta_\xi .
$$

The transferred expression in (4) before restoring the scalar is therefore $-\sum_\xi J_\xi$. We obtain

$$
\boxed{T_x S_{\psi_{2,4}}=\kappa^-(x)
       (\Theta_{J_{+,-}}+\Theta_{J_{-,+}}).}
\tag{6}
$$

Indeed $s_{\psi_{2,4}}=-I$. The two quotients are distinct by uniqueness of Langlands data. Their common ordinary parameter is

$$
\phi_{\mathrm{ord}}=\rho\big(
\nu^{3/2} S_2^D\oplus S_3^D\oplus S_1^D\oplus\nu^{-3/2} S_2^D\big).
\tag{7}
$$

The off-zero exchanged pair has connected general-linear centralizer. The ordinary enhancements come from the distinct tempered members $\tau_\xi$. The Arthur label is the same for both.

| Parameter | Partition | Rank of $N$ | Rank of $N^2$ | Rank of $N^3$ |
|---|---|---:|---:|---:|
| Evaluated | $(2,2,2,2)$ | 4 | 0 | 0 |
| Ordinary | $(3,2,2,1)$ | 4 | 1 | 0 |
| Diagonal | $(5,3)$ | 6 | 4 | 2 |

All three have the same semisimplified Weil exponents $2,1,1,0,0,-1,-1,-2$ after suppressing $\rho$. The central identities (5) and (6) and character independence now prove Theorem 1. $\square$

## 4. A compact family over the rationals

From now on $K=\mathbf Q(\sqrt{-7})$. Use the embedding with $\sqrt{-7}$ in the upper half-plane. Let $m\ge2$ be even and choose $m$ distinct odd inert primes including $3$ and $5$. Such sets exist by the prime number theorem in arithmetic progressions. Let $M$ be their product. Put

$$
V=\langle1,1,1,1,1,1,1,M\rangle,\qquad G=U(V).
$$

**Theorem 3.** Under the inputs of §5.1, there is a single discrete parameter $\psi=\Pi[4]$ and a fixed family of ordinary local Langlands parameters on $G$ whose fibre among automorphic representations consists of exactly $2^m$ distinct cuspidal representations, each occurring with multiplicity one. For $M=15$ this gives four.

The fixed ordinary family uses (7) at $p\mid M$, the evaluated member at other nonsplit finite places, the general-linear singleton at split places, and the compact member computed in §4.3 at infinity. The full near-equivalence class is described in §5.3.

### 4.1. Hermitian form and classical source

The form is positive definite. Its signed determinant has the class of $M$, since $8\cdot7/2$ is even. It is non-quasi-split at each selected prime by the odd valuation of $M$ in an unramified quadratic extension. All other unramified nonsplit places have unit determinant, hence a norm. The prime $2$ splits since $-7\equiv1\bmod 8$. For odd $p\ne7$, quadratic reciprocity gives

$$
\left(\frac{-7}{p}\right)=\left(\frac p7\right).
$$

Each selected prime is a nonsquare modulo $7$. Thus $M$ is a square modulo $7$, and Hensel lifting makes it a square in $\mathbf Q_7^\times$. This proves the asserted list of exceptional finite places. We take the coherent pure twist defined by $V$.

Choose a normalized cuspidal newform $f$ of weight six, trivial character and level $M$. Its existence follows from [Greg Martin, Theorem 1 and Definitions 1A–1F](https://arxiv.org/pdf/math/0306128#page=2). For this squarefree family the cusp correction vanishes and

$$
\begin{aligned}
\dim S_6^{\mathrm{new}}(\Gamma_0(M))
 &=\frac5{12}\prod_{p\mid M}(p-1)-\frac14\nu_2^+(M)+\frac13\nu_3^+(M),\\
\nu_2^+(M)&=\prod_{p\mid M}\left(\left(\frac{-4}p\right)-1\right),\qquad
\nu_3^+(M)=\prod_{p\mid M}\left(\left(\frac{-3}p\right)-1\right).
\end{aligned}
$$

The factor at $5$ makes $\nu_2^+=0$. Each factor for $\nu_3^+$ is nonpositive and their number is even. At level $15$ the dimension is $5\cdot8/12+2/3=4$.

Let $\pi_f$ be the unitary normalization. At the squarefree level primes its local components are Steinberg twisted by an unramified character of square one, by conductor one and trivial central character. Its cyclic base change to $K$ remains cuspidal. Indeed the exceptional dihedral case would be automorphic induction of a character of $K$, whose local Weil–Deligne parameter at the selected inert primes would have zero monodromy. See [Arthur–Clozel, *Simple Algebras, Base Change, and the Advanced Theory of the Trace Formula*, Chapter 3](https://www.jstor.org/stable/j.ctt1bd6kj6) for cyclic base change.

### 4.2. Character and sign

Write $\delta_K=\sqrt{-7}$. The class number is one by the imaginary quadratic Minkowski bound $2\sqrt7/\pi<2$, and the units are $\{\pm1\}$. On ideals prime to $(\delta_K)$ define

$$
\chi((\alpha))=\left(\frac{\alpha\bmod\delta_K}{7}\right)
                          \frac{\alpha}{|\alpha|}.
$$

Changing a generator by $-1$ changes both factors by $-1$. The idèle character has angular exponent $-1$ at infinity and unit character the Legendre symbol at $7$. Its value at the local uniformizer $\delta_K$ is fixed by triviality on the global element $\delta_K$. In particular it is unramified outside $7$. Restriction to rational idèles gives $\omega=\omega_{K/\mathbf Q}$, by the formula on positive rational generators away from $7$, the sign at infinity and global reciprocity. Thus $\chi^c=\chi^{-1}$.

Set

$$
\Pi=\operatorname{BC}_{K/\mathbf Q}(\pi_f)\otimes\chi,\qquad \psi=\Pi[4].
$$

The representation $\Pi$ is unitary cuspidal and conjugate self-dual. The unramified tensor-induction identity is

$$
\operatorname{As}^+(\Pi)=\mathbf1\oplus(\operatorname{Ad}\pi_f\otimes\omega)
$$

at good places. Indeed before twisting one gets the symmetric square and the alternating square tensored with $\omega$, and $\chi$ multiplies both terms by $\omega$. For a finite set $S$ containing the bad and infinite places, the second summand has partial $L$-function

$$
\frac{L_K^S(s,\operatorname{BC}\pi_f\times(\operatorname{BC}\pi_f)^\vee)}
     {L_{\mathbf Q}^S(s,\pi_f\times\pi_f^\vee)L_{\mathbf Q}^S(s,\omega)} .
$$

The two cuspidal Rankin–Selberg functions have simple poles at one with nonzero residues, and $L_{\mathbf Q}^S(1,\omega)$ is finite and nonzero. The plus Asai function therefore has a pole at one. The signed criterion and parity rules of [KMSW, Proposition 1.3.1 and Lemma 1.3.2](https://arxiv.org/pdf/1409.3731#page=67) give the conjugate-orthogonal sign of $\Pi$ and the required negative sign of $\Pi[4]$. This is a discrete parameter with trivial global component quotient.

At $p\mid M$ the unramified Steinberg twist becomes trivial on base change because the extension is inert quadratic. The value $\chi_p(p)=-1$ remains. This is exactly the local block in §3.3.

### 4.3. Stable transfer to the compact real group

The angular exponents of $\Pi_\infty$ are $5-1=4$ and $-5-1=-6$. The Arthur infinitesimal character is regular integral, with

$$
\lambda=\tfrac12(7,5,3,1,-3,-5,-7,-9),\qquad
\lambda-\rho_{U(8)}=(0,0,0,0,-1,-1,-1,-1).
$$

The quasi-split real parameter is Adams–Johnson. The stable character expansion of [Arancibia–Mœglin–Renard, (8.3.3) and §11.6, (11.6.1)–(11.6.2)](https://arxiv.org/pdf/1507.01432#page=45) gives the stable discrete-series distribution of infinitesimal character $\lambda$ modulo stable sums of proper standard inductions. The quasi-split Levi in the Adams–Johnson calculation is $U(2,2)^2$, with $q$-value eight. Every discrete-series character occurs with coefficient $+1$. See also [Dalal–Gerbelli-Gauthier, Lemma 3.4.3 and Corollary 3.4.4](https://math.jhu.edu/~dalal/UnitaryStatisticsV1.pdf#page=30).

Apply parabolic descent to the **stable sums** of proper standard inductions. Each such Levi has a positive-dimensional split central torus and cannot match a Levi of the compact form. Its transferred constant term is stably null, as in [KMSW, proof of Lemma 2.6.1 following (2.6.1)](https://arxiv.org/pdf/1409.3731#page=112). Individual unstable terms need no vanishing assertion.

Tempered compact transfer sends the remaining stable discrete-series sum to the single irreducible compact character of highest weight $\lambda-\rho_{U(8)}$, with $e(G_\infty)=(-1)^{16}=+1$. For a separate real pure-inner comparison see [Arancibia Robert–Mezo, Theorem 11.1](https://arxiv.org/pdf/2204.10715#page=49).

## 5. Global occurrence and exact size of the fibre

### 5.1. Named inputs

The following hypotheses specify the scope of Theorem 3.

1. Use the usual classical newform, cyclic base-change, rank-one class-field and Rankin–Selberg results of §4, including local compatibility in the indicated normalizations and temperedness of the unitary modular source. Use the local inputs of Theorem 1, the real stable identities in §4.3 and ordinary local Langlands classification.
2. Assume Mok's quasi-split unitary classification with the needed twisted stabilization, transfer, intertwining and fundamental-lemma inputs. In particular use the local stable character identities, the evaluated-packet inclusion of [Mok, Proposition 8.4.1 under Theorem 3.2.1](https://arxiv.org/pdf/1206.0882#page=240), the distinguished unramified member and the quasi-split stable discrete formula. See [Mok, Chapters 3–5](https://arxiv.org/pdf/1206.0882#page=44). We assume the requisite identities, without asserting unconditional availability of every foundational ingredient.
3. Assume the ordinary stabilized discrete trace identity for this inner form, including transfer and weighted fundamental-lemma inputs, with separation by unramified class family $c$ and archimedean trace parameter $t$ in [KMSW, (3.1.3)–(3.1.5)](https://arxiv.org/pdf/1409.3731#page=144). Include the decomposition [(3.3.1)–(3.3.2), the stable formula (3.3.6) and support of the invariant distributions](https://arxiv.org/pdf/1409.3731#page=149), and the resulting expansion of [Lemma 3.5.6 and Proposition 3.6.1](https://arxiv.org/pdf/1409.3731#page=163) on the indicated discrete parameter. Use compatible norms defining $t$ and compatible global and local transfers.
4. For the description of all other local choices in §5.3 use the corrected nonarchimedean anti-tempered identities of [LLS, Proposition 5.8 and Theorem 5.9](https://arxiv.org/pdf/2405.17407#page=15) in matching normalization. They apply at the other nonsplit finite places because the source there has zero Deligne monodromy. On the specified quasi-split forms the correction preserves the available central fibre. It must be included if one computes the individual labels by Aubert duality.

We use the trace expansion prior to any unrestricted nongeneric pure-inner multiplicity theorem. No general pure-inner local intertwining relation at the mixed parameters, nor a global theta-packet identification, is assumed.

### 5.2. Extraction of the actual representations

The group $G$ has no proper rational parabolics since it is compact over $\mathbf R$. Thus at **every** $t$ the separated invariant discrete distribution equals the trace on the actual discrete spectrum. In particular there are no proper-Levi intertwining terms to identify.

The unramified family of $\psi$ fixes the four standard cuspidal twists $\Pi\nu_K^{3/2-j}$, $0\le j\le3$, by general-linear uniqueness. Centered strings are recovered separately for each unitary cuspidal support $\Sigma$. If $m_\Sigma(u)$ counts the copies of $\Sigma\nu_K^u$, the number of strings of length $d$ is

$$
m_\Sigma((d-1)/2)-m_\Sigma((d+1)/2).
$$

Indeed the second term removes all longer strings with that parity. In particular there is no competing parameter for this family. At $t\ne t(\psi)$ the invariant distribution therefore vanishes by the separated support identity (the invariant-distribution part of [KMSW, Corollary 3.3.2](https://arxiv.org/pdf/1409.3731#page=151)). Positivity on tests $h^**h$ excludes any actual occurrence there.

At $t(\psi)$ the one-block global quotient is trivial. Its centralizer modulo the center is trivial, so the coefficient $e_\psi$ in Proposition 3.6.1 is one by (3.3.3)–(3.3.5), and the global epsilon character is trivial. Lemma 3.5.6 allows the representative $+I$ even though $s_\psi=-I$. The distribution for factorizable tests reduces to

$$
\operatorname{tr} R_{\mathrm{disc},\psi}^G(f)
       = f'_G(\psi,+I)
       =\prod_v (T_{+I} S_{\psi_v})(f_v).
\tag{8}
$$

At $p\mid M$ formula (6) gives a positive sum with both coefficients one. The real factor is the positive compact character of §4.3. At split primes use the general-linear singleton. At all other nonsplit finite primes, including $7$, the source has zero Deligne monodromy. The evaluation has only nonzero norm exponents and hence a connected centralizer, since its conjugate-dual pairs give general-linear factors. Its ordinary packet on the fixed form is a singleton, and Mok's Proposition 8.4.1 gives this member with multiplicity one. Because $s_{\psi_v}$ is central and the form there is distinguished, the stable sum at $+I$ is positive. The evaluated member is spherical at good primes. See [KMSW, Proposition 1.5.2(5)](https://arxiv.org/pdf/1409.3731#page=79).

For precision, fix the real compact type and sufficiently small finite level so the proposed members have nonzero invariants. Impose hyperspecial idempotents away from a finite set $S$ containing the exceptional data. The global quotient is compact and the fixed corner is finite-dimensional. At each good place outside $S$ the unique spherical member contributes its one-dimensional invariant line. The right side restricted to this level and type is therefore a finite sum of characters. The same holds on the actual side. Independence of irreducible Hecke-module characters separates the terms, allowing arbitrary spherical Hecke operators at additional primes to distinguish any remaining finite collection of competitors. Equivalently one can enlarge $S$ one prime at a time. The spherical component outside the exceptional set is thereby fixed, including its Hecke eigenvalues. Small enough levels at the exceptional primes distinguish the two quotients there. This proves representation-level multiplicities, without applying finite character independence to an untruncated infinite sum.

Thus each of the $2^m$ products obtained by independently choosing $J_\xi$ at $p\mid M$ and fixing the other members occurs once. All are cuspidal by anisotropy. Formula (7) gives the same ordinary local parameter for every choice at every selected prime.

Conversely any representation with these ordinary local parameters lies in the same separated class. At the chosen primes (6) exhausts the local possibilities in (8). At the remaining finite places the fixed ordinary packet is a singleton, and the compact member is unique at infinity. Hence the fibre contains **exactly $2^m$** representations. This proves Theorem 3. $\square$

### 5.3. The full near-equivalence class

With the anti-tempered input of §5.1 define

$$
Z_f=\{p\nmid7M:\ p\text{ inert in }K,\ a_p(f)=0\}.
$$

At a good inert prime write $\alpha_p,\alpha_p^{-1}$ for the unitary Satake roots. The two unramified characters on $K_p^\times$ have uniformizer values

$$
-\alpha_p^2,\qquad-\alpha_p^{-2}.
$$

The source sign needed for a one-dimensional type tensored with $S_4^A$ is positive. A conjugate self-dual unramified character here has sign given by its uniformizer value.

* If $\alpha_p^4\ne1$, the characters form an exchanged pair and contribute no component generator.
* If $\alpha_p^2=1$, both characters have negative sign. The multiplicity space is symplectic and its centralizer connected.
* If $\alpha_p^2=-1$, equivalently $a_p(f)=p^{5/2}(\alpha_p+\alpha_p^{-1})=0$, both characters are trivial. The centralizer on their multiplicity space is $O_2(\mathbf C)$ and $-I_2$ has determinant $+1$. Both component characters are available on the distinguished form. Corrected anti-tempered classification gives two distinct members. Exactly one is the evaluated member, since its ordinary packet is a singleton.

At $7$ the character $\chi_7$ is ramified. The restricted modular factors are unramified of values $\alpha_7^{\pm1}$ because the residue degree is one. Since $\chi_7^c=\chi_7^{-1}$, an individual twisted character is conjugate self-dual only if $\alpha_7^2=1$. In that case its unramified factor restricts trivially to $\mathbf Q_7^\times$ by ramification index two. The character retains the negative sign of $\chi_7$, again giving a connected centralizer. Thus $7$ adds no choices.

Every finite selection of replacements at primes in $Z_f$ survives (8). Infinite selections would violate the restricted-product condition, since only one member at each such prime is spherical. The whole class is consequently indexed by the $2^m$ exceptional choices together with finite subsets of $Z_f$. Exhaustion by the original products alone is equivalent to $Z_f=\varnothing$. No such nonvanishing assertion is made, including at level $15$. These extra choices change an ordinary local parameter and so leave the fibre of Theorem 3 unchanged.

### 5.4. Arithmetic shadow

Fix a prime $\ell$ and a coefficient identification with $\mathbf C$, using geometric Frobenius. Let $r_f$ be the modular representation of weight five and $r_\chi$ the rank-one representation corresponding to $\chi\nu_K^{-1/2}$. Then

$$
R=(r_f|_{\Gamma_K}\otimes r_\chi)(3)
$$

has weight zero and corresponds in these conventions to $\Pi$. At central weight three the standard arithmetic projection is

$$
R\oplus R(-1)\oplus R(-2)\oplus R(-3).
$$

Indeed twisting the four standard exponents by $\nu_K^{-3/2}$ leaves $0,-1,-2,-3$. At each $p\mid M$ away from $\ell$, classical local compatibility including monodromy, for example [Carayol, Théorème (A), §§0.4–0.7](https://numdam.org/item/10.24033/asens.1512.pdf#page=3), gives the projected partition $(2,2,2,2)$. The common ordinary partition is $(3,2,2,1)$. We make no comparison here of filtered period data above $\ell$. This example uses classical modular and rank-one arithmetic inputs.

## Appendix A. A separately conditional Aubert identity

Retain the local setting of §1 with $b\ge2$. Write $\psi_{b,2}=\rho\boxtimes S_b^D\boxtimes S_2^A$ and use

$$
D_G=\sum_{P=MN}(-1)^{\dim A_M}i_P r_P
$$

over the standard parabolics, where $A_M$ is the maximal split central torus of $M$.

**Additional hypotheses.** Assume [Atobe–Gan–Ichino–Kaletha–Mínguez–Shin, Hypothesis 4.4.2 and Remark 4.4.3](https://arxiv.org/pdf/2410.13504v3#page=89) on the quasi-split group. This means ECR1 and ECR2 for the parameter and its transpose, and **ECR1 and ECR2 for every Arthur parameter on every proper Levi subgroup**. Use the twisted and ordinary transfer compatibilities in their proof and Hiraga's theorem with its fundamental-lemma inputs. These hypotheses are separate from the direct corank-two computations.

**Proposition A.1.** For the two bounded members $\delta_{+,-},\delta_{-,+}$ of the inner packet of $\Delta_b$, write $\widehat\delta$ for the irreducible Aubert dual. Then

$$
\boxed{
T_x S_{\psi_{2,b}}=(-1)^b\kappa^-(x)
 \left(\Theta_{\widehat\delta_{+,-}}+\Theta_{\widehat\delta_{-,+}}\right).
}
\tag{9}
$$

**Proof.** First, the length-two deformation for the transposed block gives

$$
T_x S_{\psi_{b,2}}=\kappa^-(x)(\Theta_{\delta_{+,-}}+\Theta_{\delta_{-,+}}).
$$

Indeed $[b]_{1/2}\times[b]_{-1/2}$ has Speh quotient and generic kernel $[b+1]\times[b-1]$ by the linked-segment sequence. Both extensions have positive relative sign by §2.1. The full standard transfers to zero by §3.1, and the generic kernel has bounded scalar $-\kappa^-(x)$.

The proof of [Lemma 4.4.4(1)](https://arxiv.org/pdf/2410.13504v3#page=90) and [Proposition 4.5.1](https://arxiv.org/pdf/2410.13504v3#page=94) in the cited work on local intertwining relations gives

$$
D_{G^*}S_{\psi_{b,2}}=(-1)^b S_{\psi_{2,b}},
$$

since $r(\psi_{b,2})=\lfloor 2b/2\rfloor=b$. The evaluated quasi-split member is a quotient of $[b]_{1/2}\rtimes1$ and has supercuspidal-support Levi $\mathrm{GL}_1(E)^b$, giving the same sign.

[Hiraga, Theorem 1.5](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/614729EA2490323F70C9080C4E93B96B/S0010437X04000892a.pdf/div-class-title-on-functoriality-of-zelevinski-involutions-div.pdf#page=3), as recalled in [LLS, Theorem 5.5](https://arxiv.org/pdf/2405.17407#page=13), compares Aubert duality and endoscopic transfer. In the rank-shifted convention of LLS there is a factor $(-1)^{r(G^-)-r(G^*)}$. Changing both operators to the convention above multiplies each by the sign of its own rank. The signs cancel, giving $D_{G^-}T_x=T_x D_{G^*}$.

For completeness the numbers of general-linear factors in the inner supercuspidal supports are as follows.

| Case | Number of $\mathrm{GL}_1(E)$ factors |
|---|---:|
| Even $b$, either alternating endpoint $(3,1)$ | $b-2$ |
| Odd $b$, endpoint $(4,2)$ with label $(+,-)$ | $b-3$ |
| Odd $b$, endpoint $(4,2)$ with label $(-,+)$ | $b-1$ |

By the Jacquet formulas of §3.2, for even $b$ shorten the lower block to one, then the upper block to three. The endpoint is supercuspidal. For odd $b$ shorten to $(4,2)$. The second label there permits removal of $2(+)$ at exponent $1/2$, then shortening of $4(-)$ at $3/2$. These paths exhibit the supercuspidal supports by transitivity of induction and uniqueness of cuspidal support. All counts are even, so $D_{G^-}\delta=\widehat\delta$ with positive sign. This proves (9). $\square$

The two duals are irreducible and distinct by Aubert involutivity. Formula (9) alone gives neither general unitarizability nor an explicit ordinary parameter for the two duals. Tadić's corank-two calculation supplies those additional facts for $b=3,4$. LLS Proposition 5.6 starts with a tempered parameter and does not by itself establish this mixed transposition.

## Appendix B. Reproducible finite checks

The two companion files run independently. From their directory use

```sh
python3 -I -B check_unitary_lengths.py
lean -DwarningAsError=true UnitaryLengths.lean
```

The Python script requires Python 3.8 or later and only the standard library. It enumerates the admissible permutations and involution, runs the ordinary Kazhdan–Lusztig recurrence with both first and last right descents, checks the fixed submatrices, and tests ordinary support and multiplicity constraints on the stated embeddings. It constructs the nilpotent Jordan matrices and computes ranks by rational elimination. It also checks the local arithmetic and the weight-six dimension formula at levels $15$ and $3315$, whose new dimensions are $4$ and $640$. Additional inert primes may be supplied as a full list of arguments containing $3,5$.

The additive Lean file uses only Std in Lean 4.19.0. Its power profile is the Jordan-block formula $\sum_i\max(d_i-k,0)$. It verifies the indicated partitions, profiles, equality of doubled Weil exponent multisets, dimensions of the supplied matrices and signed row products, including cancellation for every integer value of the common trace of the repeated constituent. The audit commands are included in the source.

The matrices and twisted coefficients are inputs to the Lean statements. The Python recurrence computes the ordinary matrices independently. Neither finite check establishes the representation-theoretic embeddings, the extension scalars, the twisted character identities, packet classification or global stabilization.
