# Inner type-A reciprocity: $\mathrm{SL}_m(D)$, arbitrary centres and products of $\mathrm{PGL}_m(D)$

**Draft for independent review, 30 December 2026.** Branch `review/claude-inner-type-a`, based on `main` at [`fb6c915`](https://github.com/jawest/langlands-atg/tree/fb6c915712e52c72cedd3fdaa6b4151faec41ef8). This is a paper proof. It is conditional on the classical interpretation of the pinned [`gln`](https://github.com/constantterm/gln/tree/9924a353b78b2920c20fdf585ae0e302d6206451) GL statements and on the named published theorems. It is not a Lean verification. The local combinatorics in §§3–4 has exact finite controls in [`checks/inner_type_a_checks.py`](checks/inner_type_a_checks.py); those controls are not a substitute for the proofs.

The note extends four results on `main`:
- the split $\mathrm{SL}_n$ cyclic-lifting theorem ([split-sl-cyclic](./split-sl-cyclic.md));
- the reviewed reverse three-CM theorem ([THREE-CM-PATCHING](./THREE-CM-PATCHING.md));
- the reviewed forward Weil-menu theorem ([FORWARD-WEIL-MENU](./FORWARD-WEIL-MENU.md));
- the inner-GL discrete Jacquet–Langlands notes ([inner-gl](./inner-gl.md), [inner-gl-speh](./inner-gl-speh.md)).

It extends them to inner forms of type A.

## 0. Question, answer, and results

**Question.** Over the cyclically liftable projective locus, do geometric lifts plus the exact local division-index tests produce the desired embedded cuspidal restriction packet on inner forms of type A? With which local comparison?

**Answer.** Yes, on the cuspidal-transfer locus, with five precise qualifications:

1. **Where the test applies.** The division-index test must be applied to the cuspidal GL twist class canonically attached to the projective parameter.
   - Under strong finite-place GL compatibility, the test at finite places is exactly Galois-side relevance of the local Weil–Deligne parameter, monodromy included.
   - At real ramified places it becomes a Hodge–Tate test only under the archimedean weight comparison (Lemma 3.5).
   - Good-place Satake data alone are not shown to determine it (Remark 3.6).
2. **The local comparison.** On this locus the embedded space consists of cusp forms. Its local packets are the *intrinsic* inner packets of the Galois parameter at every finite place, monodromy included. This is a theorem (Lemma 2.5), not an identification of split and inner monodromy. It holds because a compatible *cuspidal* split transfer has no block whose degree fails the divisibility test.
3. **Genuine cuspidality is forced.** Suppose a discrete automorphic representation of $\mathrm{GL}_m(D)$ has projective Satake classes agreeing with a parameter in $\mathscr P_{\rm cyc}(F)$ on a set of positive upper density. Then its Jacquet–Langlands transfer is cuspidal (Proposition 3.4). A single good place where the GL partner also matches suffices; the proof uses the Jacquet–Shalika bound there. So no Speh-type restriction to $\mathrm{SL}_m(D)$ can match such a parameter.
4. **Central characters create no new obstruction** (Remark 2.6). Jacquet–Langlands preserves them, the automorphic twists are exactly Hecke characters composed with $\mathrm{Nrd}$ even at real ramified places, and the residual $R$-character of the forward menu is literally the split one.
5. **Discrete Speh transfer is a separate locus** (Theorem B).
   - Cusp forms on $\mathrm{SL}_m(D)$ whose ambient $\mathrm{GL}_m(D)$ cusp has residual Speh transfer correspond to Tate strings $\bar r\otimes(1\oplus\epsilon_\ell\oplus\cdots\oplus\epsilon_\ell^{K-1})$ with $K=K(\bar r)$.
   - Full Weil–Deligne matching holds exactly at the finite places where $K_v=1$. At a finite place with $K_v>1$, **no semisimple global parameter** with density-one Satake matching can match the intrinsic local parameter (Theorem 4.4).
   - The corrected statement keeps the Weil parts everywhere and full WD exactly at $K_v=1$.
   - Non-semisimple parameters escape the obstruction. A Kummer twist repairs the monodromy in the quaternion case with uniform local parity (Proposition 4.6).

| Result | Group and field | Direction | Local comparison | Inputs beyond published theorems |
|---|---|---|---|---|
| Theorem A | $\mathrm{SL}_m(D)$, any number field | bijection with embedded cuspidal spaces | density one; every finite place with monodromy under (GL-S) | (GL), plus (GL-S) for the strong tier |
| Proposition 3.4 | $\mathrm{GL}_m(D)$, $\mathrm{SL}_m(D)$ | forced cuspidality | one good place | (GL), through $\pi_{\bar r}$; Jacquet–Shalika |
| Theorem B, Theorem 4.4 | $\mathrm{SL}_m(D)$ | bijection on the Speh locus; obstruction | full WD iff $K_v=1$; impossible for semisimple parameters if $K_v>1$ | (GL), (GL-S) at the place |
| Proposition 4.6 | $\mathrm{SL}_m(D)$, $D$ quaternion | non-semisimple repair | every finite place $v\nmid\ell$ | (GL-S); uniform parity |
| Theorem C | $\prod_k\mathrm{Res}_{F_k/F}\mathrm{SL}_{m_k}(\Delta_k)$ | bijection | as Theorem A | as Theorem A over each $F_k$ |
| Theorem D | $\mathrm{PGL}_m(D)$, any number field | bijection with individual cusp forms | every finite place in $\mathrm{SL}_n(\mathbf C)$ under (GL-S) | (GL) in rank $n$ |
| Theorems E–G | $H_{\rm ad}\simeq\prod_k\mathrm{Res}_{F_k/F}\mathrm{PGL}_{m_k}(\Delta_k)$, arbitrary centre, $F,F_k$ totally real | forward existence, reverse existence, Speh obstruction | density one; every finite place, restriction-defined, with monodromy | inputs of the reviewed forward and reverse notes, plus the cuspidal-transfer condition |

Nothing here asserts archimedean packet matching, a multiplicity formula, enhanced packets, or uniqueness beyond what is stated.

## 1. Setting, inputs and tests

### 1.1 Groups

Let $F$ be a number field and $D$ a central division algebra over $F$ of degree $d$. For a place $v$ write $D\otimes_FF_v\simeq M_{d/d_v}(D_v)$, with $D_v$ division of degree $d_v$. Let:
- $\mathrm{Ram}(D)$ be the finite set of places with $d_v>1$;
- $\mathrm{Ram}_\infty(D)\subseteq\mathrm{Ram}(D)$ its real places, where $D_v=\mathbf H$ and $d_v=2$.

Put
$$
G'=\mathrm{GL}_m(D),\qquad H=\mathrm{SL}_m(D)=\ker(\mathrm{Nrd}:G'\to\mathbf G_m)=G'_{\rm der},\qquad n=md,
$$
and $Z'=Z(G')\simeq\mathbf G_m$. Locally $G'(F_v)=\mathrm{GL}_{n/d_v}(D_v)$ and $H(F_v)=\mathrm{SL}_{n/d_v}(D_v)$. The group $H$ is a simply connected inner form of $\mathrm{SL}_n$.

Both groups are inner forms of split groups. Their dual groups $\widehat{G'}=\mathrm{GL}_n$ and $\widehat H=\mathrm{PGL}_n$ therefore carry trivial Galois action. Write $q:\mathrm{GL}_n\to\mathrm{PGL}_n$.

Let $\mathcal G$ be the [Badulescu–Renard global correspondence, Theorem 18.1(a), p. 44](https://arxiv.org/pdf/0905.4143#page=44). It is the unique injective map from the discrete series of $G'(\mathbf A_F)$ to that of $\mathrm{GL}_n(\mathbf A_F)$ such that:
- $\mathcal G(\pi')_v=\pi'_v$ at split places;
- $|\mathrm{LJ}|_v(\mathcal G(\pi')_v)=\pi'_v$ at $v\in\mathrm{Ram}(D)$.

Its image is the set of $D$-compatible discrete series. We extend $\mathcal G$ to real norm twists as in [inner-gl-speh, §2](./inner-gl-speh.md#2-global-transfer-and-the-two-way-proof). By [BR, Theorem 18.1(b)](https://arxiv.org/pdf/0905.4143#page=44), the discrete spectrum of $G'$ has multiplicity one and strong multiplicity one.

In the [Mœglin–Waldspurger notation recalled by BR, p. 44](https://arxiv.org/pdf/0905.4143#page=44), a discrete series of $\mathrm{GL}_n(\mathbf A_F)$ is $\mathrm{MW}(\rho,k)$ with $\rho$ cuspidal. The pair $(\rho,k)$ is determined, and $\mathrm{MW}(\rho,k)$ is cuspidal exactly when $k=1$.

### 1.2 Inputs

- **(GL)** Classical weak GL reciprocity in the ranks and over the fields indicated. These are the arithmetic inputs 1–3 of [split-sl-cyclic, §1](./split-sl-cyclic.md#arithmetic-input).
  - Absolutely irreducible geometric representations correspond bijectively to $L$-algebraic cusps.
  - The correspondence matches good-place geometric Frobenius with Satake parameters, with uniqueness.
  - Rank-one reciprocity holds.
- **(GL-S)** For the same correspondences: full local–global compatibility at every finite place after Frobenius semisimplification, retaining monodromy. Above $\ell$ this uses $D_{\rm pst}$. This is the [pinned WD clause](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/WeilDeligne/Statement.lean#L93-L101).
- **(GL-∞)** The pinned archimedean Hodge–Tate comparison. It is used *only* to rewrite the real-place test in Galois terms (Lemma 3.5).

The published inputs are as follows.
- **Global and local Jacquet–Langlands:** [BR](https://arxiv.org/pdf/0905.4143): Theorem 18.1, Proposition 18.2, Propositions 15.1–15.4 and Theorem 13.8. [Badulescu's local transfer](https://arxiv.org/pdf/0704.2920) as used in [inner-gl-speh, §3](./inner-gl-speh.md#3-intrinsic-local-parameters).
- **Inner local Langlands for $\mathrm{GL}_m(D)$ and $\mathrm{SL}_m(D)$:** [Aubert–Baum–Plymen–Solleveld (ABPS)](https://www.math.ru.nl/~solleveld/innerFormsSLn.pdf): (9)–(14) on pp. 7–8, Lemma 2.1 on p. 9, Theorem 3.3 on p. 15 and Theorem 3.4 on p. 16.
- **Automorphic restriction:** [Labesse–Schwermer](https://arxiv.org/pdf/1812.03033): Theorems 5.2.1–5.2.2 and the local statements of §4.
- **Hasse–Schilling–Maass norm theorem and the local norm theorem:** Reiner, *Maximal Orders*, (33.15) and (33.4).
- **The Jacquet–Shalika bound:** [Jacquet–Shalika I, Corollary 2.5](https://doi.org/10.2307/2374103).
- **Everything already used** by the four notes extended here.

### 1.3 The division-index tests

Let $\rho$ be a cuspidal representation of $\mathrm{GL}_a(\mathbf A_F)$, unitary after a real twist.

**Finite places.** At a finite $v\in\mathrm{Ram}(D)$, write the Deligne $W_{F_v}\times\mathrm{SL}_2$ parameter of $\rho_v$ as $\bigoplus_i\tau_i\boxtimes S_{b_i}$, with $p_i=\dim\tau_i$ and $s_i=d_v/\gcd(d_v,p_i)$. Assign each block
$$
c_v(i)=1\ \text{ if } s_i\mid b_i,\qquad c_v(i)=s_i \text{ otherwise}.
$$
Let $K_v(\rho)=\mathrm{lcm}_i\,c_v(i)$.

**Real places.** At $v\in\mathrm{Ram}_\infty(D)$, put $K_v(\rho)=1$ if the real Weil parameter of $\rho_v$ has no one-dimensional summand, and $K_v(\rho)=2$ otherwise.

**The global index.** Put $K(\rho)=\mathrm{lcm}_{v\in\mathrm{Ram}(D)}K_v(\rho)$; it divides $d$. By [BR, Propositions 15.3–15.4, pp. 39–40](https://arxiv.org/pdf/0905.4143#page=39) and [Proposition 18.2(a)](https://arxiv.org/pdf/0905.4143#page=44), $\mathrm{MW}(\rho,k)$ is $D$-compatible iff $K(\rho)\mid k$. The derivation is in [inner-gl-speh, §2](./inner-gl-speh.md#unitary-classification).

All of these quantities depend only on the twist class of $\rho$. For $k=1$:
$$
\rho\ \text{is $D$-compatible}\iff K(\rho)=1
\iff
\begin{cases}
d_v\mid p_ib_i \text{ for every block at every finite } v\in\mathrm{Ram}(D),\\
\text{no character summand at every } v\in\mathrm{Ram}_\infty(D).
\end{cases}
\tag{1.1}
$$
Here BR Proposition 15.3(a) with $k=1$ reads "$d\mid\deg\delta$ or $d\mid\deg\delta/l(\delta)$", and the second alternative implies the first.

### 1.4 The split cyclic locus

Let $\mathscr P_{\rm cyc}(F)=\mathscr P^{(n)}_{\rm cyc}(F)$ and $\mathscr A_{\rm cyc}(F)$ be the two sets of [split-sl-cyclic, §1](./split-sl-cyclic.md#the-two-sets):
- $\mathscr P_{\rm cyc}(F)$ consists of absolutely projectively irreducible geometric $\bar r:\Gamma_F\to\mathrm{PGL}_n(\overline{\mathbf Q}_\ell)$ admitting a geometric linear lift over some cyclic extension;
- $\mathscr A_{\rm cyc}(F)$ consists of the corresponding Hecke twist classes of cusps on $\mathrm{GL}_n$.

Under (GL), [split-sl-cyclic, §§2–4](./split-sl-cyclic.md#2-exact-descent-over-a-fixed-cyclic-extension) gives a bijection
$$
\mathscr P_{\rm cyc}(F)\ni\bar r\ \longmapsto\ [\pi_{\bar r}]\in\mathscr A_{\rm cyc}(F).
$$
Fix a representative $\pi_{\bar r}$, unitary after a real twist. Put $K(\bar r):=K(\pi_{\bar r})$ and define
$$
\mathscr P^D_{\rm cyc}(F)=\{\bar r\in\mathscr P_{\rm cyc}(F):K(\bar r)=1\}.
$$

## 2. Restriction from $\mathrm{GL}_m(D)$ to $\mathrm{SL}_m(D)$

**Lemma 2.1 (automorphic twists).** Let $\mathbf A_D^\times=\{x\in\mathbf A_F^\times:x_v>0\ \forall v\in\mathrm{Ram}_\infty(D)\}$ and $F_D^\times=F^\times\cap\mathbf A_D^\times$.
- (a) $\mathrm{Nrd}(G'(\mathbf A_F))=\mathbf A_D^\times$ and $\mathrm{Nrd}(G'(F))=F_D^\times$.
- (b) $g\mapsto\mathrm{Nrd}(g)F^\times$ induces an isomorphism of topological groups $G'(F)H(\mathbf A_F)\backslash G'(\mathbf A_F)\simeq C_F=\mathbf A_F^\times/F^\times$. In particular $G'(F)H(\mathbf A_F)$ is closed and normal.
- (c) The continuous characters of $G'(\mathbf A_F)$ trivial on $G'(F)H(\mathbf A_F)$ are exactly $\chi\circ\mathrm{Nrd}$, with $\chi$ a Hecke character of $F$.
- (d) For $z\in Z'(\mathbf A_F)=\mathbf A_F^\times$: $z\in G'(F)H(\mathbf A_F)$ iff $z^n\in F^\times$.

*Proof.* (a) The local norm theorem (Reiner (33.4)) gives $\mathrm{Nrd}(\mathrm{GL}_r(D_v))=F_v^\times$ at every finite place and at every unramified archimedean place. At $v\in\mathrm{Ram}_\infty(D)$ the image is $\mathbf R_{>0}$, since $\mathrm{GL}_r(\mathbf H)$ is connected. At almost all $v$, $D$ splits and $\det(\mathrm{GL}_n(\mathcal O_v))=\mathcal O_v^\times$; this gives the adelic statement. The global statement is the Hasse–Schilling–Maass norm theorem (Reiner (33.15)) for the central simple algebra $M_m(D)$, which is ramified at the same real places as $D$.

(b) Weak approximation gives $F^\times\mathbf A_D^\times=\mathbf A_F^\times$: the signs at the finitely many places of $\mathrm{Ram}_\infty(D)$ are prescribed by an element of $F^\times$. Also $F^\times\cap\mathbf A_D^\times=F_D^\times$. Hence $\mathbf A_D^\times/F_D^\times\to C_F$ is bijective. It is open, because $\mathbf A_D^\times$ is open in $\mathbf A_F^\times$.

The kernel of $G'(\mathbf A_F)\to C_F$ is the set of $g$ with $\mathrm{Nrd}(g)\in F^\times\cap\mathbf A_D^\times=\mathrm{Nrd}(G'(F))$. This is $G'(F)H(\mathbf A_F)$. The map is open, because $\mathrm{Nrd}$ is a submersion at each place and $\mathrm{Nrd}(K_v)=\mathcal O_v^\times$ almost everywhere.

(c) This follows from (b).

(d) We have $\mathrm{Nrd}(z)=z^n$. If $\mathrm{Ram}_\infty(D)\neq\varnothing$ then $d$ is even, so $z_v^n>0$ there automatically. $\square$

**Remark.** The characters of $G'(\mathbf A_F)/H(\mathbf A_F)$ used in Labesse–Schwermer's $E_H$-equivalence ([LS, Definition 5.3.2, p. 12](https://arxiv.org/pdf/1812.03033#page=12)) need not be automorphic. Lemma 2.1 says that the *automorphic* ones are exactly the Hecke characters composed with the reduced norm. This holds even when $D$ ramifies at real places, where $\chi\circ\mathrm{Nrd}$ forgets the real signs. This is the twist relevant to embedded spaces.

For a cuspidal $\pi'$ of $G'(\mathbf A_F)$, realized in the space of smooth cusp forms (after a real twist), put
$$
\mathcal R_H(\pi')=\{f|_{H(\mathbf A_F)}:f\in\pi'\}.
$$

**Lemma 2.2 (embedded restriction spaces).**
- (a) $\mathcal R_H(\pi')$ is a nonzero space of cusp forms on $H(F)\backslash H(\mathbf A_F)$.
- (b) Let $\pi'_1,\pi'_2$ be cuspidal. Then $\mathcal R_H(\pi'_1)=\mathcal R_H(\pi'_2)$ if $\pi'_2=\pi'_1\otimes(\chi\circ\mathrm{Nrd})$, as subspaces, for a unitary Hecke character $\chi$. Otherwise $\mathcal R_H(\pi'_1)\perp\mathcal R_H(\pi'_2)$ in $L^2(H(F)\backslash H(\mathbf A_F))$.
- (c) Every irreducible cuspidal representation $\sigma$ of $H(\mathbf A_F)$ occurs in the restriction of a cuspidal $\pi'$ of $G'(\mathbf A_F)$. Then $\sigma_v$ is a constituent of $\pi'_v|_{H(F_v)}$ for every $v$.

*Proof.*

(a) Nonvanishing: translate a nonzero value to the identity. Cuspidality: proper parabolic subgroups of $H$ are the intersections $P\cap H$ with proper parabolic subgroups of $G'$, and they have the same unipotent radicals, which lie in $G'_{\rm der}=H$. For $m=1$ the group $H$ is anisotropic and the condition is empty.

(b) Suppose the two spaces are not orthogonal. Choose smooth cusp forms $f_i\in\pi'_i$ with unitary central characters $\omega_i$ and $\langle f_1|_H,f_2|_H\rangle\ne0$. Put
$$
\Phi(g)=\int_{H(F)\backslash H(\mathbf A_F)}f_1(hg)\overline{f_2(hg)}\,dh .
$$

*Step 1: $\Phi$ descends to $C_F$.* The function $\Phi$ is continuous, since cusp forms are bounded and uniformly continuous, and the volume is finite. It is left $H(\mathbf A_F)$-invariant. It is also left $G'(F)$-invariant: conjugation by $\gamma\in G'(F)$ preserves $H(F)$ and the invariant probability measure. By Lemma 2.1(b), $\Phi$ is a continuous function on $C_F$, and
$$
\Phi(c\,z^n)=\omega(z)\Phi(c),\qquad \omega=\omega_1\overline{\omega_2},
$$
for $z\in\mathbf A_F^\times$.

*Step 2: a character extending $\omega$.* Since $\Phi\not\equiv0$, Lemma 2.1(d) shows that $\omega(z)=1$ whenever $z^n\in F^\times$. Hence $\psi(z^nF^\times):=\omega(z)$ is a well-defined character of $C_F^n$. It is continuous, because $\psi(y)=\Phi(c_0y)/\Phi(c_0)$ for any $c_0$ with $\Phi(c_0)\ne0$.

The subgroup $C_F^n=\mathbf R_{>0}\times(C_F^1)^n$ is closed, and $C_F/C_F^n$ is compact. Extend $\psi$ to a unitary character $\chi_0$ of $C_F$ by Pontryagin duality. Then $\Phi\overline{\chi_0}$ is a nonzero continuous function on the compact abelian group $C_F/C_F^n$. Some Fourier coefficient against a character $\lambda$ is therefore nonzero. Put $\chi=\chi_0\lambda$. Then $\chi(z^n)=\omega(z)$ and $\int_{C_F/C_F^n}\Phi\overline\chi\ne0$.

*Step 3: unfolding.* Let $H^+=G'(F)Z'(\mathbf A_F)H(\mathbf A_F)$; this is the preimage of $C_F^n$, so it is closed and normal, and hence unimodular as a closed normal subgroup of the unimodular group $G'(\mathbf A_F)$. Let $Z_1=G'(F)Z'(\mathbf A_F)\cap H(\mathbf A_F)$. Then
- $G'(F)Z'(\mathbf A_F)\backslash H^+\simeq Z_1\backslash H(\mathbf A_F)$;
- $Z_1/H(F)\simeq C_F[n]$ via $z\gamma\mapsto zF^\times$, which is compact.

The function $F_\chi:=f_1\overline{f_2}\,\overline{\chi\circ\mathrm{Nrd}}$ is invariant under $Z'(\mathbf A_F)$ and under left translation by $Z_1$. Weil's quotient formula along $H^+$ gives, up to a positive constant,
$$
\int_{G'(F)Z'(\mathbf A_F)\backslash G'(\mathbf A_F)}f_1\,\overline{f_2\cdot(\chi\circ\mathrm{Nrd})}
=\int_{C_F/C_F^n}\Phi(c)\overline{\chi(c)}\,dc\ \neq0 .
$$

*Step 4: conclusion.* So $\pi'_1$ and $\pi'_2\otimes(\chi\circ\mathrm{Nrd})$ are irreducible subspaces of the same $L^2$ space, of central character $\omega_1$, and they are not orthogonal. The orthogonal projection is a nonzero intertwiner, so they are isomorphic. [BR, Theorem 18.1(b)](https://arxiv.org/pdf/0905.4143#page=44) then makes them equal.

Conversely $\chi\circ\mathrm{Nrd}$ is trivial on $H(\mathbf A_F)$, so twisting does not change restrictions.

(c) This is [LS, Theorem 5.2.2, p. 11](https://arxiv.org/pdf/1812.03033#page=11) for the injective map $H\hookrightarrow G'$, together with the restricted-product description of the restriction ([LS, §§5.3–5.4](https://arxiv.org/pdf/1812.03033#page=12)). $\square$

The two abstract restrictions can share isomorphic constituents even when the embedded spaces are orthogonal; see [LS, Remarks 5.3.5](https://arxiv.org/pdf/1812.03033#page=13). For this reason the automorphic objects below are the embedded spaces, as in [split-sl-cyclic, §4.5](./split-sl-cyclic.md#45-embedded-restriction-spaces). No multiplicity formula is used or claimed.

**Lemma 2.3 (local packets and relevance).** Let $v$ be a place and $\pi'_v$ an irreducible representation of $G'(F_v)$. Put $\phi_v=q\circ\mathrm{rec}_{D_v}(\pi'_v)$, the projectivized intrinsic inner parameter of [ABPS (11)–(14), pp. 7–8](https://www.math.ru.nl/~solleveld/innerFormsSLn.pdf#page=7).
- (i) The constituents of $\pi'_v|_{H(F_v)}$ form the L-packet $\Pi_{\phi_v}(H(F_v))$ ([ABPS, Theorems 3.3(b) and 3.4(b)](https://www.math.ru.nl/~solleveld/innerFormsSLn.pdf#page=15)).
- (ii) Packets of nonconjugate parameters are disjoint.
- (iii) A projective parameter $\phi$ has a nonempty packet on $H(F_v)$ iff it is relevant: every irreducible summand of a linear lift of $\phi$ to $W_{F_v}\times\mathrm{SL}_2(\mathbf C)$ has dimension divisible by $d_v$ ([ABPS (9)–(10) and Lemma 2.1, pp. 7–9](https://www.math.ru.nl/~solleveld/innerFormsSLn.pdf#page=7)).

Linear lifts differ by characters, which preserve the summand dimensions. We call $\phi_v$ the **intrinsic parameter** of every constituent of $\pi'_v|_{H(F_v)}$. By (ii) it is well defined. $\square$

**Lemma 2.4 (twists and central characters).** Let $\pi'$ be essentially discrete and $\chi$ a Hecke character. Then
- $\mathcal G(\pi'\otimes\chi\circ\mathrm{Nrd})=\mathcal G(\pi')\otimes\chi\circ\det$;
- $\pi'$ and $\mathcal G(\pi')$ have the same central character.

*Proof.* At corresponding regular semisimple elements, $\det=\mathrm{Nrd}$, so the local character relations are preserved by the twist (see [inner-gl-speh, (4)](./inner-gl-speh.md#nonunitary-twists)). Uniqueness in BR Theorem 18.1(a) gives the first statement. The two central characters agree at all split places. They are Hecke characters, so they are equal. Locally, $C$ preserves central characters ([BR, p. 11](https://arxiv.org/pdf/0905.4143#page=11)). $\square$

**Lemma 2.5 (compatible generic components do not change monodromy).** Let $\pi$ be cuspidal on $\mathrm{GL}_n(\mathbf A_F)$ with $K_v(\pi)=1$ at some $v\in\mathrm{Ram}(D)$. Then $|\mathrm{LJ}|_v(\pi_v)$ is irreducible, and
$$
\mathrm{rec}_{D_v}(|\mathrm{LJ}|_v(\pi_v))\simeq\mathrm{rec}(\pi_v)
$$
as Frobenius-semisimple WD representations, monodromy included. At real $v$ the two real parameters agree.

*Proof.* After a real twist, $\pi_v$ is generic unitary. It is therefore an irreducible product $\times_i\sigma_i\times\times_j\pi(\delta_j,1;\alpha_j)$ of essentially square-integrable blocks and complementary pairs with $0<\alpha_j<\tfrac12$ ([BR, p. 39](https://arxiv.org/pdf/0905.4143#page=39)). By (1.1), every block degree is divisible by $d_v$.

The irreducible representation $\pi_v$ equals this standard module. Extended transfer is an algebra morphism of Grothendieck rings, with $\mathrm{LJ}(\delta)=\pm C(\delta)$ on essentially square-integrable $\delta$ of degree divisible by $d_v$ ([BR, §4, Theorem 4.1 and pp. 11–12](https://arxiv.org/pdf/0905.4143#page=11)). Hence, in the Grothendieck group,
$$
\mathrm{LJ}_v(\pi_v)=\pm\,\times_iC(\sigma_i)\times\times_j\big(C(\delta_j)\nu^{\alpha_j}\times C(\delta_j)\nu^{-\alpha_j}\big).
$$
The transfer of the unitary $\pi_v$ is irreducible up to sign ([Badulescu, Proposition 3.8(c)](https://arxiv.org/pdf/0704.2920#page=21)). So this standard module of $G'(F_v)$ is irreducible. It therefore equals its Langlands quotient ([BR, Theorem 3.3](https://arxiv.org/pdf/0905.4143#page=10)). By ABPS (11)–(13), the intrinsic parameter of such a quotient is the direct sum of the parameters $\mathrm{rec}(\sigma_i)$ and $\mathrm{rec}(\delta_j)\nu^{\pm\alpha_j}$ of the blocks. These parameters are unchanged by $C$, by the definition of the inner LLC on essentially square-integrable representations. The sum is $\mathrm{rec}(\pi_v)$.

At a real ramified place all blocks are two-dimensional discrete series, and [BR Theorem 13.8](https://arxiv.org/pdf/0905.4143#page=35) gives the same conclusion. This is the argument of [inner-gl.md](./inner-gl.md), recorded here with its hypothesis. $\square$

Lemma 2.5 is the only place where split and inner monodromy are compared. It is proved for $K_v=1$ and is false for $K_v>1$ (§4).

**Remark 2.6 (central characters).** Central characters create no new obstruction on the inner side.
1. $\mathcal G$ preserves central characters (Lemma 2.4). In §6 the residual $R$-central character $\eta_\Omega$ of the forward Weil menu is therefore literally the split one, and so is the selection of menu members with $\eta_\Omega=1$.
2. The automorphic twists preserving $\mathcal R_H$ are exactly the characters $\chi\circ\mathrm{Nrd}$ with $\chi$ a Hecke character (Lemma 2.1). They change the central character by $\chi^n$. Real ramified places add no sign freedom, because $z^n>0$ there.
3. The forms in $\mathcal R_H(\pi')$ transform under $Z_1\supseteq\mu_n(\mathbf A_F)H(F)$ through $\omega_{\pi'}=\omega_{\mathcal G(\pi')}$. In Theorem A this is the central character of $\pi_{\bar r}$, fixed up to $n$-th powers of Hecke characters. So the central character of every constituent on $Z(H)(\mathbf A_F)=\mu_n(\mathbf A_F)$ is determined by $\bar r$.
4. For $\mathrm{PGL}_m(D)$, trivial central character corresponds exactly to $\det r=1$ (Theorem D).

## 3. Theorem A: $\mathrm{SL}_m(D)$ on the cuspidal-transfer locus

**Theorem A.** Let $F$ be a number field, $D/F$ central division of degree $d$, $n=md$ and $H=\mathrm{SL}_m(D)$. Assume (GL) in ranks $n$ and $1$ over the fields used by [split-sl-cyclic](./split-sl-cyclic.md).

1. **Existence.** For $\bar r\in\mathscr P^D_{\rm cyc}(F)$, $\pi'_{\bar r}:=\mathcal G^{-1}(\pi_{\bar r})$ is a cuspidal automorphic representation of $G'(\mathbf A_F)$. It is well defined up to $\chi\circ\mathrm{Nrd}$. The space
   $$
   \mathcal R_H(\bar r):=\mathcal R_H(\pi'_{\bar r})
   $$
   is a nonzero space of cusp forms depending only on $\bar r$.
2. **Bijection.** The map $\bar r\mapsto\mathcal R_H(\bar r)$ is a bijection from $\mathscr P^D_{\rm cyc}(F)$ onto the set of embedded spaces $\mathcal R_H(\pi')$ with $\pi'$ cuspidal, $\mathcal G(\pi')$ cuspidal, and $[\mathcal G(\pi')]\in\mathscr A_{\rm cyc}(F)$. Distinct parameters give orthogonal spaces.
3. **Weak matching.** There is a set $\Sigma$ of finite places, of natural and Dirichlet density one, with the following property. For $v\in\Sigma$, the constituents of $\pi'_{\bar r,v}|_{H(F_v)}$ form the L-packet of the unramified parameter $\iota\bar r(\mathrm{Frob}_v)^{\rm ss}$. In particular the local component at $v$ of every irreducible constituent of $\mathcal R_H(\bar r)$ lies in this packet. When it is unramified, its Satake class is $\iota\bar r(\mathrm{Frob}_v)^{\rm ss}$ in $\mathrm{PGL}_n(\mathbf C)$.
4. **Strong matching.** Assume (GL-S). At *every* finite place $v$, the intrinsic parameter (Lemma 2.3) of the local components of $\mathcal R_H(\bar r)$ is
   $$
   \bar r_v:=\iota\,\mathrm{WD}(\bar r|_{\Gamma_{F_v}})^{F\text{-ss}},
   $$
   monodromy included. This includes $v\in\mathrm{Ram}(D)$ and $v\mid\ell$.
5. **The test is local relevance.** Assume (GL-S). For finite $v\in\mathrm{Ram}(D)$ the following are equivalent:
   - $K_v(\pi_{\bar r})=1$;
   - $\bar r_v$ is relevant for $H(F_v)$;
   - $\Pi_{\bar r_v}(H(F_v))\neq\varnothing$.

   At $v\in\mathrm{Ram}_\infty(D)$, Lemma 3.5 rewrites $K_v=1$ as a Hodge–Tate condition under (GL-∞).
6. **Necessity.** Let $\bar r\in\mathscr P_{\rm cyc}(F)\setminus\mathscr P^D_{\rm cyc}(F)$. No essentially discrete $\pi'$ of $G'$ has $\mathcal G(\pi')$ in the twist class $[\pi_{\bar r}]$. Under (GL-S), if the test fails at a finite $v$, the packet $\Pi_{\bar r_v}(H(F_v))$ is empty. So no representation of $H(\mathbf A_F)$ matches $\bar r$ at $v$ in the intrinsic sense.

*Proof.*

(1) The class $[\pi_{\bar r}]$ is $D$-compatible by (1.1). [BR Theorem 18.1(a)](https://arxiv.org/pdf/0905.4143#page=44) gives the discrete series $\pi'=\mathcal G^{-1}(\pi_{\bar r})$. Since $\pi_{\bar r}=\mathrm{MW}(\pi_{\bar r},1)$ and $k_\rho\mid1$, [BR Proposition 18.2(b)](https://arxiv.org/pdf/0905.4143#page=44) makes $\pi'$ cuspidal. Lemma 2.4 shows that changing the representative of $[\pi_{\bar r}]$ by $\chi$ changes $\pi'$ by $\chi\circ\mathrm{Nrd}$. Lemma 2.2 then gives the rest.

(2) We compose three bijections:
- the bijection $\bar r\mapsto[\pi_{\bar r}]$ of [split-sl-cyclic, §4.4](./split-sl-cyclic.md#44-completion-of-the-global-bijection);
- the injective map $\mathcal G^{-1}$ on $D$-compatible cuspidal twist classes, whose image is the set of cuspidal $\pi'$ with cuspidal transfer, up to $\chi\circ\mathrm{Nrd}$ (BR 18.1(a), 18.2(b) and Lemma 2.4);
- the map $[\pi']\mapsto\mathcal R_H(\pi')$, which is injective with orthogonal images by Lemma 2.2(b).

(3) For $v\notin\mathrm{Ram}(D)$ we have $\pi'_v=\pi_{\bar r,v}$. [ABPS Theorem 3.3(b)](https://www.math.ru.nl/~solleveld/innerFormsSLn.pdf#page=15) identifies the constituents of $\pi_{\bar r,v}|_{\mathrm{SL}_n(F_v)}$ with the packet of $q\circ\mathrm{rec}(\pi_{\bar r,v})$. Its unique unramified member has Satake class $q(\mathrm{Sat}\,\pi_{\bar r,v})$. Density-one projective matching is [split-sl-cyclic, §5.3](./split-sl-cyclic.md#53-the-weak-comparison). The finite set $\mathrm{Ram}(D)$ does not affect density.

(4) [split-sl-cyclic, §§5.1–5.2](./split-sl-cyclic.md#51-the-actual-local-correction) gives $q\circ\mathrm{rec}(\pi_{\bar r,v})=\bar r_v$ with monodromy at every finite $v$. For $v\notin\mathrm{Ram}(D)$ use (3). For $v\in\mathrm{Ram}(D)$, $\pi'_v=|\mathrm{LJ}|_v(\pi_{\bar r,v})$. Since $K_v=1$, Lemma 2.5 gives $q\circ\mathrm{rec}_{D_v}(\pi'_v)=\bar r_v$. Conclude by Lemma 2.3(i).

(5) Under (GL-S) the Deligne blocks of $\mathrm{rec}(\pi_{\bar r,v})$ are those of a linear lift of $\bar r_v$, up to a common character twist. Combine (1.1) with Lemma 2.3(iii).

(6) The image of $\mathcal G$ is the set of $D$-compatible discrete series, and compatibility is twist-invariant. The second statement is Lemma 2.3(iii). $\square$

**Remark (totally real $F$).** If $F$ is totally real, the condition $[\mathcal G(\pi')]\in\mathscr A_{\rm cyc}(F)$ in (2) is automatic once the constituents of $\mathcal R_H(\pi')$ are $L$-algebraic. For $\mathrm{SL}_n$-type groups, $L$-algebraic means integral differences of the archimedean exponents.

Indeed, the infinitesimal character of a constituent is that of $\pi'_\infty$ on the derived Lie algebra. By Lemma 2.5 at real ramified places, and trivially elsewhere, it is that of $\mathcal G(\pi')_\infty$. So the latter has integral exponent differences. [THREE-CM, §8.2–8.3](./THREE-CM-PATCHING.md#8-audit-of-the-actual-pre-descent-ambient-construction-and-an-archimedean-simplification) then makes it essentially tempered at infinity. It also supplies, for every quadratic CM field $A$, a Hecke twist making $\mathrm{BC}_A(\mathcal G(\pi'))$ $L$-algebraic. This base change is cuspidal for all but finitely many $A$.

**Proposition 3.4 (genuine cuspidality is forced).** Let $\bar r\in\mathscr P_{\rm cyc}(F)$, and let $\pi'$ be an essentially discrete automorphic representation of $G'(\mathbf A_F)$. Suppose the projective Satake class of $\pi'_v$ equals $\iota\bar r(\mathrm{Frob}_v)^{\rm ss}$ for $v$ in a set of positive upper density. Then $\mathcal G(\pi')$ is cuspidal. In particular $\pi'$ is cuspidal. No representation occurring in the restriction to $H$ of an essentially discrete $\pi'$ with non-cuspidal transfer can have Satake data matching $\bar r$ on such a set. By Lemma 2.2(c), every cuspidal $\sigma$ of $H(\mathbf A_F)$ matching $\bar r$ on such a set lies in the restriction of a cuspidal $\pi'$ with cuspidal transfer.

*Proof.* Write $\mathcal G(\pi')=\mathrm{MW}(\rho,k)\nu^t$. The given set meets the density-one set of §5.3 of split-sl-cyclic. So there is a good place $v$ at which both $\pi_{\bar r}$ (unitarized) and $\rho$ are unramified, with
$$
q(\mathrm{Sat}\,\pi_{\bar r,v})=q(\mathrm{Sat}\,\mathrm{MW}(\rho,k)_v).
$$
If $k\ge2$, the right side contains the eigenvalues $\beta q_v^{-x}$ and $\beta q_v^{-x-1}$ for an eigenvalue $\beta$ of $\rho_v$ and consecutive $x\in X_k$. Their ratio is exactly $q_v$. By projective equality, $\mathrm{Sat}\,\pi_{\bar r,v}$ contains two eigenvalues of ratio $q_v$.

But [Jacquet–Shalika I, Corollary 2.5](https://doi.org/10.2307/2374103) gives $q_v^{-1/2}<|\alpha|<q_v^{1/2}$ for every Satake eigenvalue of the unitary cuspidal $\pi_{\bar r,v}$. Every ratio therefore has absolute value $<q_v$, a contradiction. Hence $k=1$. $\square$

**Lemma 3.5 (real ramified places).** Let $\pi$ be cuspidal with $[\pi]\in\mathscr A_{\rm cyc}(F)$, and let $v$ be real.
- (i) After a real twist, $\pi_v$ is essentially tempered, and its Weil blocks have a common centre $c$. The exponent multiset at either label is $\{c\pm w_i/2\}\cup\{c\}^{\#\text{characters}}$ with $w_i\ge1$.
- (ii) For $v\in\mathrm{Ram}_\infty(D)$, $K_v(\pi)=1$ iff the mean $c$ of the exponent multiset is not one of its elements.
- (iii) Assume (GL-∞). Let $R$ be a geometric lift of $\bar r$ over an auxiliary $E'=FK$, $K$ imaginary quadratic, and $\tau$ an embedding of $E'$ above $v$. Then (ii) says: the mean of the Hodge–Tate multiset $\mathrm{HT}_\tau(R)$ is not a Hodge–Tate weight at $\tau$.

  This condition depends only on the projective Hodge–Tate cocharacter of $\bar r$ at $\tau|_F$, i.e. the multiset modulo translation. For pure seeds it is the middle-weight test $2u=w$ of [inner-gl-speh, §4](./inner-gl-speh.md#4-which-local-comparisons-require-arithmetic-input).

*Proof.*

(i) Some $\mathrm{BC}_{E/F}(\pi)\otimes\mu$ is $L$-algebraic.
- If $v$ stays real in $E$, $\pi_v\otimes\mu_u$ has integral exponents.
- If $v$ becomes complex, the two labelled exponent multisets of $\pi_v|_{\mathbf C^\times}$ are translated into $\mathbf Z$.

Either way the labelled exponents have integral differences. By [BR Theorem 8.2](https://arxiv.org/pdf/0905.4143#page=17), a complementary pair $\delta\nu^{\pm\alpha}$, $0<\alpha<\tfrac12$, would contribute a difference $2\alpha\notin\mathbf Z$. This is the argument of [THREE-CM §8.2](./THREE-CM-PATCHING.md#8-audit-of-the-actual-pre-descent-ambient-construction-and-an-archimedean-simplification). So $\pi_v$ is essentially tempered.

Two blocks with centres $a+it,\ a+it'$ (same real part $a$) have exponents whose difference has imaginary part $t-t'$. Integrality forces $t=t'$. A two-dimensional block $D_w$ has exponents $c\pm w/2$ with $w\ge1$, and a character has the single exponent $c$.

(ii) By [BR Proposition 15.4, p. 40](https://arxiv.org/pdf/0905.4143#page=40), $k_\gamma=1$ iff no character occurs. By (i), characters occur iff $c$ occurs.

(iii) The pinned archimedean clause identifies $\mathrm{HT}_\tau(R)$, up to sign, with the $\tau$-labelled exponents of $\Pi(R)_u=\mathrm{BC}(\pi)_u\otimes\kappa_u$, where $u$ is the complex place of $\tau$. This multiset is a translate of the multiset in (i). The test is invariant under translation and sign. $\square$

Without temperedness the equivalence fails. The trivial representation of $\mathrm{GL}_2(\mathbf R)$ has exponents $\pm\frac12$: it has characters, but its mean is not attained. This case is excluded by (i), since that representation is residual. It is checked in control (5).

**Remark 3.6 (what the Satake data do not decide).** The test is a property of the global parameter $\bar r$. Under (GL-S) it is a property of its local WD parameters at the finitely many places of $\mathrm{Ram}(D)$. We do **not** claim it can be read from good-place Frobenius data. Good-place data need not determine the global projective parameter: see the [split $\mathrm{SL}_4$ ambiguity](./split-sl4-projective-ambiguity.md), and note that elementwise-conjugate projective representations can differ on noncyclic decomposition groups. Theorem A is therefore stated with the actual parameter, and its automorphic side retains the embedding.

## 4. Theorem B: discrete Speh transfer, the monodromy obstruction, and the corrected theorem

Let $n=ak$ be a factorization. For $\bar r\in\mathscr P^{(a)}_{\rm cyc}(F)$, let $\rho=\pi_{\bar r}$, unitary cuspidal on $\mathrm{GL}_a$, and set $K(\bar r)=K(\rho)$. Define the Tate string
$$
\phi_{\bar r,k}=\bar r\otimes\mathrm{diag}(1,\epsilon_\ell,\ldots,\epsilon_\ell^{k-1}):\Gamma_F\to\mathrm{PGL}_n(\overline{\mathbf Q}_\ell),
$$
using the Kronecker map $\mathrm{PGL}_a\times\mathrm{GL}_k\to\mathrm{PGL}_n$. Here $\epsilon_\ell(\mathrm{Frob}_v)=q_v^{-1}$ for geometric Frobenius.

The string is geometric and semisimple. Indeed $\mathrm{Ad}\,\phi_{\bar r,k}=\bigoplus_{|j|<k}(k-|j|)\,\mathrm{End}(\bar r)\otimes\epsilon_\ell^{j}$ minus one trivial summand. This is semisimple because $\mathrm{End}(\bar r)$ is.

**Theorem B.** Assume (GL) in ranks $a$ and $1$.
1. **Bijection.** $\mathrm{MW}(\rho,k)$ is $D$-compatible iff $K(\bar r)\mid k$. In that case $\pi'_{\bar r,k}:=\mathcal G^{-1}(\mathrm{MW}(\rho,k))$ is discrete, and it is cuspidal iff $k=K(\bar r)$. The map $(a,k,\bar r)\mapsto[\pi'_{\bar r,k}]$ is a bijection
   - from the set of triples $(a,k,\bar r)$ with $ak=n$, $\bar r\in\mathscr P^{(a)}_{\rm cyc}(F)$ and $K(\bar r)\mid k$,
   - onto the classes, modulo $\chi\circ\mathrm{Nrd}$, of essentially discrete $\pi'$ with $\mathcal G(\pi')=\mathrm{MW}(\rho',k)\nu^t$ for some $t\in\mathbf R$, some factorization $n=ak$, and $[\rho']\in\mathscr A^{(a)}_{\rm cyc}(F)$.

   In particular the cusps on $\mathrm{SL}_m(D)$ whose ambient has residual transfer correspond, via $\mathcal R_H$, to the pairs $(\bar r,K(\bar r))$ with $K(\bar r)>1$. For $k>K(\bar r)$, $\pi'_{\bar r,k}$ and its restriction to $H$ are residual: they have a nonzero constant term along $P\cap H$.
2. **Weak matching.** The projective Satake class of $\pi'_{\bar r,k,v}$ is $\iota\phi_{\bar r,k}(\mathrm{Frob}_v)^{\rm ss}$ on a density-one set.
3. **Strong matching and its failure.** Assume (GL-S) for $\bar r$.
   - At finite $v\notin\mathrm{Ram}(D)$, the intrinsic parameter equals $\iota\,\mathrm{WD}(\phi_{\bar r,k}|_{\Gamma_{F_v}})^{F\text{-ss}}$, monodromy included.
   - At finite $v\in\mathrm{Ram}(D)$, the intrinsic parameter $\phi^{\rm int}_v=q\circ\mathrm{rec}_{D_v}(\pi'_{\bar r,k,v})$ and the string parameter have the same Frobenius-semisimple Weil part in WD coordinates. They are equal, monodromy included, iff $K_v(\rho)=1$.
4. **Obstruction (Theorem 4.4).** Let $v\in\mathrm{Ram}(D)$ be finite with $K_v(\rho)>1$. Then no semisimple geometric $\phi':\Gamma_F\to\mathrm{PGL}_n(\overline{\mathbf Q}_\ell)$ (semisimple meaning that the Zariski closure of the image is reductive) whose Frobenius classes agree with the projective Satake classes of $\pi'_{\bar r,k}$ on a density-one set satisfies $\iota\,\mathrm{WD}(\phi'|_{\Gamma_{F_v}})^{F\text{-ss}}\simeq\phi^{\rm int}_v$.

**Corrected theorem.** The semisimple Galois object attached to a Speh-type cusp is the string $\phi_{\bar r,K}$.
- It matches the intrinsic local packets in Weil part at every finite place.
- It matches with full monodromy exactly at the finite places with $K_v(\rho)=1$.
- At the remaining finite places no semisimple global parameter can do better.

*Proof of (1)–(3).*

(1) This combines the bijection of split-sl-cyclic in rank $a$ with [BR Proposition 18.2(a)–(c)](https://arxiv.org/pdf/0905.4143#page=44) and the uniqueness of $(\rho,k)$ in the Mœglin–Waldspurger classification, together with Lemma 2.4. Residual forms on $G'$ restrict to forms on $H$ with nonzero constant term: translate so that the constant term is nonzero at $1$, and note $U_P\subset H$.

(2) At good split places the Satake eigenvalues are those of $\rho_v$ scaled by $q_v^{-j}$, $0\le j<k$. Use the density-one projective matching for $\bar r$ and the multiplicativity of the Kronecker map.

(3) Choose an auxiliary field $E'=FK$ split above $v$, as in [split-sl-cyclic §5.1](./split-sl-cyclic.md#51-the-actual-local-correction). Then $\mathrm{WD}(\phi_{\bar r,k}|_{\Gamma_{F_v}})$ is the projectivization of $\bigoplus_j\mathrm{rec}(\rho_v)\nu^j$ up to a common twist, which is the split parameter of $\mathrm{MW}(\rho,k)_v$.
- Off $\mathrm{Ram}(D)$, conclude by Lemma 2.3.
- On $\mathrm{Ram}(D)$, the intrinsic parameter is computed block by block by [inner-gl-speh, (5)–(6)](./inner-gl-speh.md#31-finite-places). Its Weil part agrees with the split one by identity (7) there.
- Equality with monodromy holds iff no block changes, i.e. iff $s_i\mid b_i$ for all $i$, i.e. iff $K_v(\rho)=1$. This is Lemma 4.3 below, or (7a) of inner-gl-speh.

**Lemma 4.2 (ranks only increase).** Fix one block $\tau\boxtimes S_b$ with $s\nmid b$, $b=sq+r$, $0<r<s$, $k=sh$, and put $L=sq$, $U=L+s$. For every $y\in X_h$, formula (6) replaces $s$ Jordan blocks of length $b$ by $r$ of length $U$ and $s-r$ of length $L$, each with multiplicity $p$. For every $j\ge0$,
$$
\Delta(j):=r(U-j)_++(s-r)(L-j)_+-s(b-j)_+=
\begin{cases}0,& j<L,\\ (s-r)(j-L),& L\le j<b,\\ r(U-j),& b\le j<U,\\ 0,& j\ge U.\end{cases}
$$
In particular $\Delta\ge0$ and $\Delta(b)=r(s-r)>0$.

*Proof.* A block of length $c$ contributes $(c-j)_+$ to $\mathrm{rank}\,N^j$. The displayed cases follow by expanding, using $rU+(s-r)L=sb$. $\square$

**Lemma 4.3 (centralizer drop).** Let $N_{\rm sp}$ and $N_{\rm int}$ be the monodromy operators of the split and intrinsic parameters at a finite $v\in\mathrm{Ram}(D)$, with Jordan partitions $\lambda$ and $\lambda'$ of $n$. Then:
- $\mathrm{rank}\,N_{\rm int}^j\ge\mathrm{rank}\,N_{\rm sp}^j$ for all $j$;
- $\lambda'$ dominates $\lambda$;
- if $K_v(\rho)>1$, then
  $$
  \dim\mathfrak z_{\mathfrak{gl}_n}(N_{\rm int})<\dim\mathfrak z_{\mathfrak{gl}_n}(N_{\rm sp}).
  $$
  Moreover the Jordan type of $\mathrm{ad}(N)$ on $\mathfrak{gl}_n$ determines that of $N$.

*Proof.* Ranks are additive over blocks, and unchanged blocks contribute zero, so Lemma 4.2 gives the first statement.

Since $\mathrm{rank}\,N^j=n-\sum_{i\le j}\lambda^*_i$, the rank inequalities say that $\lambda^*$ majorizes $\lambda'^*$, i.e. $\lambda'\trianglerighteq\lambda$. This is strict when some block changes. Strict Schur convexity of $x\mapsto\sum x_i^2$ and the classical formula $\dim\mathfrak z(N)=\sum_i(\lambda^*_i)^2$ give the strict drop.

For the last statement, the Jordan type of $\mathrm{ad}(N)$ is the $\mathfrak{sl}_2$-type of $\mathfrak{gl}_n=V\otimes V^\vee$ under a Jacobson–Morozov triple of $N$. Its character is $\chi_V(t)^2$. In $\mathbf Z[t^{\pm1}]$ the square determines $\chi_V$ up to sign, and $\chi_V(1)=n>0$ fixes the sign. $\square$

Controls (1)–(3) of the check script verify Lemmas 4.2–4.3 exhaustively in a range. This includes multi-block and repeated-type configurations, and the identity $J(N_{\rm int})-J(N_{\rm sp})=k\sum p_ir_i(s_i-r_i)$ of inner-gl-speh (7a).

**Theorem 4.4 (semisimple obstruction).** Statement (4) of Theorem B holds.

*Proof.* Let $\phi'$ be as in (4). Both $\mathrm{Ad}\,\phi'$ and $\mathrm{Ad}\,\phi_{\bar r,k}$ are semisimple: $\phi'$ has reductive image closure, and the string is semisimple as noted above. Their Frobenius characteristic polynomials agree on a density-one set. By Chebotarev and Brauer–Nesbitt they are isomorphic as representations of $\Gamma_F$.

The WD functor at $v$ ($D_{\rm pst}$ if $v\mid\ell$) commutes with algebraic representations. Hence
$$
\mathrm{WD}(\mathrm{Ad}\,\phi'|_v)\simeq\mathrm{WD}(\mathrm{Ad}\,\phi_{\bar r,k}|_v).
$$
In particular $\mathrm{ad}(N')$ and $\mathrm{ad}(N_{\rm sp})$ have the same Jordan type on $\mathfrak{sl}_n$. By (3) and (GL-S), $N_{\rm sp}$ is the split monodromy. Lemma 4.3 then gives $N'$ the split Jordan type, which differs from the intrinsic one when $K_v(\rho)>1$. $\square$

**Example 4.5 (smallest case).** Let $D$ be the quaternion algebra over $\mathbf Q$ ramified at $\{2,\infty\}$, $m=1$, and $H=\mathrm{SL}_1(D)=D^1$.
- The constant function is a cuspidal automorphic form on the anisotropic $H$.
- Its ambient is $\pi'=\mathbf 1\circ\mathrm{Nrd}$, with $\mathcal G(\pi')=\mathbf 1_{\mathrm{GL}_2}=\mathrm{MW}(\mathbf 1,2)$.
- The local indices are $K=K_2=K_\infty=2$.

The string is $\phi_{\mathbf 1,2}=q(1\oplus\epsilon_\ell)$, with zero monodromy at $2$. The intrinsic parameter at $2$ is $q(\mathrm{St})$, with regular nilpotent monodromy. By Theorem 4.4, no semisimple global $\phi'$ with density-one matching has nonzero monodromy at $2$.

**Proposition 4.6 (non-semisimple Kummer repair at quaternion places).** Let $D$ be quaternion ($d=2$), and $\bar r,\rho,k=2h$ as above, with $K(\bar r)=2$. Assume (GL-S) for $\bar r$. Let
$$
S=\{v\in\mathrm{Ram}(D)\text{ finite}:K_v(\rho)=2\}.
$$
Assume **uniform parity**: at each $v\in S$ every block of $\mathrm{rec}(\rho_v)$ has $p_ib_i$ odd.

Choose $x\in F^\times$ with $v(x)\neq0$ for $v\in S$ and $v(x)=0$ at all other finite places. For example, take $x\in\mathcal O_{F,S}^\times$ with valuation vector $h_F\cdot(1,\ldots,1)$, where $h_F$ is the class number. Let $E_x$ be the Kummer representation $g\mapsto\begin{pmatrix}\epsilon_\ell(g)&\kappa_x(g)\\0&1\end{pmatrix}$, and put
$$
\phi^{\rm Kum}_x=\bar r\otimes\Big(E_x\otimes\mathrm{diag}(1,\epsilon_\ell^2,\ldots,\epsilon_\ell^{2(h-1)})\Big).
$$
Then:
- $\phi^{\rm Kum}_x$ is a geometric, non-semisimple projective parameter whose semisimplification is $\phi_{\bar r,k}$;
- for every finite $v\nmid\ell$, $\iota\,\mathrm{WD}(\phi^{\rm Kum}_x|_{\Gamma_{F_v}})^{F\text{-ss}}\simeq\phi^{\rm int}_v$, monodromy included.

*Proof.* The extension $E_x$ is unramified outside $S$ and the places above $\ell$. It is de Rham above $\ell$, since Kummer classes are semistable. Fix a finite $v\nmid\ell$.
- If $v(x)=0$, $E_x$ is unramified at $v$, and its Frobenius has distinct eigenvalues $q_v^{-1}$ and $1$. So the Frobenius-semisimple WD representation is $1\oplus\nu$ with $N=0$. The parameter is then the split string, which equals the intrinsic one: either $v\notin\mathrm{Ram}(D)$, or $K_v(\rho)=1$.
- If $v\in S$, inertia acts through $\kappa_x(\sigma)=v(x)t_\ell(\sigma)$, so $E_x|_v$ is a twisted $S_2$ block. The WD parameter is $\bigoplus_{y\in X_h}\big(\mathrm{rec}(\rho_v)\otimes S_2\big)\nu^{2y}$ up to a common twist. By Clebsch–Gordan, a block $\tau\boxtimes S_b$ becomes $\tau\boxtimes(S_{b+1}\oplus S_{b-1})$.

Now compare with formula (6) for $s=2$, $b$ odd ($r=1$, $q=(b-1)/2$). For each $y\in X_h$, it gives exactly one block of length $b+1$ and one of length $b-1$, centred at $2y$. This is control (4) of the script, checked for $p\in\{1,3,5\}$, $b\le11$ and $h\le4$. $\square$

*Scope of Proposition 4.6.*
- **At $v\mid\ell$.** The same computation applies with $D_{\rm st}$. The Kummer class of $x$ at $v$ is crystalline iff $v(x)=0$ (Bloch–Kato, Example 3.9), and is otherwise semistable with $N\neq0$. We record this but do not use it.
- **Mixed parity.** If some $v\in\mathrm{Ram}(D)$ carries blocks of both parities, no parameter of the form $\bar r\otimes(\text{two-dimensional extension})\otimes(\text{characters})$ can work. Its monodromy at $v$ would have to vanish on the even blocks and not on the odd ones. We do not decide whether other non-semisimple representations repair such places.
- **Larger local index.** For $d_v>2$ the analogous tensor with $S_s$ fails in general (control (4), case $s=3$).
- **Non-uniqueness.** The intrinsic local data constrain only the valuations of $x$ on $S$. Classes of $\mathcal O_{F,S}^\times\otimes\mathbf Q_\ell$ in distinct lines give non-isomorphic $E_x$, because the Kummer map on $\mathcal O_{F,S}^\times\otimes\mathbf Z_\ell$ is injective. We do not analyse whether different lines can give projectively equivalent $\phi^{\rm Kum}_x$.

In Example 4.5, $x=2$ gives $q(E_2)$. It matches $\mathbf 1_{D^1}$ at every finite place, monodromy included; at $\ell=2$ this uses the scope remark above. Theorem 4.4 shows that no semisimple parameter does.

## 5. Products of restrictions of scalars, and $\mathrm{PGL}_m(D)$

**Theorem C (simply connected products).** Let $H=\prod_k\mathrm{Res}_{F_k/F}\mathrm{SL}_{m_k}(\Delta_k)$, with $\Delta_k$ central division over $F_k$ and $n_k=m_kd_k$. Then:
- $H(F)\backslash H(\mathbf A_F)=\prod_k\mathrm{SL}_{m_k}(\Delta_k)(F_k)\backslash\mathrm{SL}_{m_k}(\Delta_k)(\mathbf A_{F_k})$;
- by nonabelian Shapiro, the $\widehat H$-conjugacy classes of parameters $\Gamma_F\to{}^LH$ are tuples $(\bar r_k)$ of $\mathrm{PGL}_{n_k}$-valued parameters of $\Gamma_{F_k}$;
- local Shapiro identifies local parameters at $v$ with tuples indexed by the places $w\mid v$.

Under (GL) over the fields used for each $F_k$, Theorem A applied factorwise gives a bijection $(\bar r_k)_k\mapsto\widehat{\otimes}_k\,\mathcal R_{H_k}(\bar r_k)$, the span of products of functions on the factors. Here $\bar r_k\in\mathscr P^{\Delta_k}_{\rm cyc}(F_k)$, and distinct tuples give orthogonal spaces. Strong matching holds at every finite place of $F$ under (GL-S).

Density-one matching over $F$ also holds. Use the same imaginary quadratic fields $K_1,K_2,\dots$ over $\mathbf Q$ in [split-sl-cyclic §5.3](./split-sl-cyclic.md#53-the-weak-comparison) for all $k$. If the rational prime below $v$ splits in $K_i$, every place $w\mid v$ splits in $F_kK_i$. At degree-one places of $F$, the places inert in all of $FK_1,\ldots,FK_m$ have density $2^{-m}$ by Chebotarev. The finite exceptional sets of the factors map to finite sets of $F$. $\square$

**Theorem D ($\mathrm{PGL}_m(D)$, any number field).** Assume (GL) in rank $n$. There is a bijection between:
- the $\mathrm{SL}_n(\overline{\mathbf Q}_\ell)$-conjugacy classes of geometric $r:\Gamma_F\to\mathrm{SL}_n(\overline{\mathbf Q}_\ell)$ with absolutely irreducible standard representation and $K(\Pi(r))=1$;
- the cuspidal automorphic representations $\pi'$ of $\mathrm{PGL}_m(D)(\mathbf A_F)$ with $L$-algebraic cuspidal transfer $\mathcal G(\pi')$.

The good-place characteristic polynomials agree. Under (GL-S), $\mathrm{rec}_{D_v}(\pi'_v)\simeq\iota\,\mathrm{WD}(r|_{\Gamma_{F_v}})^{F\text{-ss}}$ in $\mathrm{SL}_n(\mathbf C)$ at every finite place, monodromy included. Then $K(\Pi(r))=1$ is local relevance of $r$ at the finite places of $\mathrm{Ram}(D)$, plus Lemma 3.5 at the real ones.

*Proof.* Since $H^1(F,\mathbf G_m)=H^1(F_v,\mathbf G_m)=H^1_{\rm et}(\mathcal O_v,\mathbf G_m)=0$, we have
$$
\mathrm{PGL}_m(D)(F)=G'(F)/F^\times,\qquad \mathrm{PGL}_m(D)(\mathbf A_F)=G'(\mathbf A_F)/\mathbf A_F^\times.
$$
So cusp forms on $\mathrm{PGL}_m(D)$ are the cusp forms on $G'$ with trivial central character.

By Lemma 2.4, $\mathcal G$ preserves central characters. By [split-pgl](./split-pgl.md), $r$ corresponds to an $L$-algebraic cusp $\Pi$ with $\omega_\Pi=1$. If $K(\Pi)=1$, then $\mathcal G^{-1}(\Pi)$ is cuspidal (BR 18.2(b)), and conversely.

Uniqueness follows from BR strong multiplicity one and from Chebotarev with Brauer–Nesbitt. For the local statement, apply Lemma 2.5 and then the scalar normalization of split-pgl, which turns a $\mathrm{GL}_n$-intertwiner into an $\mathrm{SL}_n$-intertwiner without affecting monodromy. $\square$

Proposition 3.4 and Theorem 4.4 apply verbatim to $\mathrm{PGL}_m(D)$, since they concern the linear Jordan types. A Speh-type cusp on $\mathrm{PGL}_m(D)$ has no semisimple $\mathrm{SL}_n$-valued parameter matching its intrinsic monodromy at a place with $K_v>1$.

## 6. Arbitrary centres: inner forms of $\prod\mathrm{Res}\,\mathrm{PGL}$

In this section $F$ is totally real. $H$ is connected reductive with an $F$-isomorphism
$$
H_{\rm ad}\simeq\prod_{k=1}^r\mathrm{Res}_{F_k/F}\mathrm{PGL}_{m_k}(\Delta_k),
$$
with $F_k$ totally real and $\Delta_k$ central division over $F_k$ of degree $d_k$. Put $n_k=m_kd_k$.

The centre, splitting degree and central kernel are arbitrary. We write $F_k$ for the fields called $D_k$ in [FORWARD-WEIL](./FORWARD-WEIL-MENU.md) and [THREE-CM](./THREE-CM-PATCHING.md), and keep $\Delta_k$ for the division algebras. Then put
- $M=\prod_k\mathrm{Res}_{F_k/F}\mathrm{GL}_{m_k}(\Delta_k)$ and $R=Z(M)=\prod_k\mathrm{Res}_{F_k/F}\mathbf G_m$;
- $J=H\times_{H_{\rm ad}}M$ and $Q=J/J_{\rm der}$;
- $i:J\hookrightarrow M\times Q$, with cokernel $\nu(m,x)=\mathrm{Nrd}(m)p(x)^{-1}$ and $j:R\to Q$.

**Lemma 6.1 (the ambient architecture is insensitive to inner twisting).**
- (a) [Theorem 1.1 of the ambient note at `1a24cb3`](https://github.com/jawest/langlands-atg/blob/1a24cb3d56e7eab92efff940bd35536386a2d2fd/research/reductive-reciprocity/AMBIENT-LIFT-RECIPROCITY.md) holds for $(H,M)$. In particular:
  - $J\to H$ is a central extension by the induced torus $R$;
  - $J_{\rm der}\simeq M_{\rm der}=\prod\mathrm{Res}\,\mathrm{SL}_{m_k}(\Delta_k)$ is simply connected;
  - $i$ is a closed embedding with torus cokernel;
  - the dual square is Cartesian.
- (b) Let $H^*$ be the quasi-split inner form, with $M^*=\prod\mathrm{Res}\,\mathrm{GL}_{n_k}$, $J^*$ and $Q^*$. There are canonical $F$-isomorphisms $Q\simeq Q^*$, $R\simeq R^*$ and $M/M_{\rm der}\simeq M^*/M^*_{\rm der}$, compatible with $j$, $p$ and the determinant / reduced norm. The $L$-groups of $H,J,M,Q$ are those of $H^*,J^*,M^*,Q^*$.

*Proof.* (a) The proof of that theorem uses only three facts: $M_{\rm ad}\simeq H_{\rm ad}$, $M_{\rm der}$ simply connected, and $Z(M)$ a connected induced torus. All three hold here.

(b) Let $c$ be a cocycle of an inner twisting $H^*\to H$, with class in $H^1(F,H^*_{\rm ad})=H^1(F,M^*_{\rm ad})=H^1(F,J^*_{\rm ad})$. Twisting $M^*$ by $c$ gives a group $M_c$ with $M_{c,{\rm ad}}\simeq H_{\rm ad}$, namely $\prod_k\mathrm{Res}\,\mathrm{GL}_1(A_k)$ for central simple algebras $A_k$ with $\mathrm{PGL}_1(A_k)\simeq\mathrm{PGL}_{m_k}(\Delta_k)$.

Any isomorphism $\mathrm{PGL}_1(A)\simeq\mathrm{PGL}_1(A')$ comes from an algebra isomorphism or an anti-isomorphism. It lifts to $\mathrm{GL}_1$: directly in the first case, and composed with inversion in the second. So $M_c\simeq M$ compatibly with the identifications of adjoint groups. Replacing $\Delta_k$ by $\Delta_k^{\rm op}$ changes no local index.

Twisting the fibre product by $c$ then gives $J$. Inner automorphisms act trivially on centres and abelianizations, so the twist identifies these tori and the maps between them over $F$. $\square$

**Lemma 6.2 (restriction-defined packets and relevance).** Let $v$ be finite and $\phi_v$ a local parameter for ${}^LH$. View it in ${}^LJ$ via $\widehat H\hookrightarrow\widehat J$, and let $(r_v,a_v)$ be a lift along the surjection $\widehat i:(\widehat M\times\widehat Q)\rtimes W_{F_v}\to{}^LJ$, whose kernel is the central torus $\widehat\nu(\widehat{M/M_{\rm der}})$.

Such lifts exist for the local components of all global parameters used below, since there the lift is the local component of a global one. In general local lifts exist by the classical lifting of local projective parameters, but we do not use this.

Define $\Pi^{\rm res}_{\phi_v}(H(F_v))$ as the union over lifts of the constituents of the restriction to $J(F_v)$ of $\pi'(r_v)\boxtimes\omega(a_v)$, viewed on $H(F_v)=J(F_v)/R(F_v)$. Here $\pi'(r_v)$ is the inner-LLC preimage on $M(F_v)$ when $r_v$ is relevant. Then:
- (i) the set does not depend on the lift;
- (ii) the sets for nonconjugate $\phi_v$ are disjoint;
- (iii) if a lift exists, the set is nonempty iff, for every $k$ and $w\mid v$ in $F_k$, the coordinate $\beta_{k,w}$ is relevant for $\mathrm{GL}_{m_k}(\Delta_k\otimes F_{k,w})$.

*Proof.* (i) Two lifts differ by $\widehat\nu$ of a $\widehat{M/M_{\rm der}}$-valued parameter. The corresponding ambient representations then differ by $\chi\circ\nu$, which is trivial on $J(F_v)$.

The group $R(F_v)$, embedded by $r\mapsto(r,j(r))$, acts by the character attached to the $\widehat R$-coordinate $\det(r_v)\cdot\widehat j(a_v)$. This uses the compatibility of the inner LLC with central characters, Lemma 2.4 locally. That coordinate is trivial because $\phi_v$ lands in $\widehat H=\ker(\widehat J\to\widehat R)$; this is the computation of [referee §18.4(1)](https://github.com/jawest/langlands-atg/blob/b11114b4772d880d3b52b4846b76ffd699127f6c/research/reductive-reciprocity/CENTRAL-ISOGENY-REFEREE-REPORT.md#18-dots-forward-weil-menumd-at-d5ff90e-forward-direction) applied locally. So the restriction descends to $H(F_v)$.

(ii) Let two irreducible representations of $(M\times Q)(F_v)$ have a common constituent on restriction to $J(F_v)$. All local components here are unitary after a twist by a positive character of $\nu$. Their central characters agree on $Z\cap J(F_v)$. After twisting one of them by a character of $(M\times Q)(F_v)/J(F_v)$ (Pontryagin, through $\nu$), they have the same central character. [LS, Proposition 4.1.3, p. 8](https://arxiv.org/pdf/1812.03033#page=8) then shows that they differ by a character trivial on $H^+=J(F_v)Z(F_v)$. In all cases the twist is $\chi\circ\nu$, and the parameters differ by an element of $\ker\widehat i$.

(iii) The packet is nonempty iff $\pi'(r_v)$ exists, i.e. iff $r_v$ is relevant (ABPS Lemma 2.1, factorwise via local Shapiro). Relevance is invariant under twisting by characters. In that case the restriction is nonzero and descends, by (i). $\square$

**Theorem E (forward).** Assume the inputs of [FORWARD-WEIL §1](./FORWARD-WEIL-MENU.md#1-scope-and-arithmetic-inputs) for the quasi-split form $H^*$, which has the same $L$-group. Let $\phi_H:\Gamma_F\to{}^LH(\overline{\mathbf Q}_\ell)$ be geometric. Suppose every Shapiro coordinate $\beta_k$ of $\mathrm{ad}\,\phi_H$ is Lie-irreducible and lies in $\mathscr P_{\rm cyc}(F_k)$. Assume the **division-index test** $K_{\Delta_k}(\pi_{\beta_k})=1$ for every $k$.

Then there is a finite menu of characters $\Omega$ of $Q(\mathbf A_F)$ such that, for a member $\Omega$ selected as in FORWARD-WEIL §5,
$$
\Pi'=\Big(\boxtimes_k\mathcal G_k^{-1}(P_k)\Big)\boxtimes\Omega
$$
is a cuspidal automorphic representation of $(M\times Q)(\mathbf A_F)$ with the following properties.
- Its restriction to $J(\mathbf A_F)$ has trivial $R(\mathbf A_F)$-action.
- The descended space $\mathcal R_H(\Pi')$ is a nonzero space of cusp forms on $H(F)\backslash H(\mathbf A_F)$.
- Its constituents match $\phi_H$ on a density-one set.
- Under (GL-S), some menu member gives $\sigma_v\in\Pi^{\rm res}_{\phi_{H,v}}(H(F_v))$ at every finite $v$, monodromy included. This uses the intrinsic inner parameters at the places where some $\Delta_k$ ramifies.

**Necessity.** Under (GL-S), if some $\beta_{k,w}$ fails the test at a finite $w\mid v$, then $\Pi^{\rm res}_{\phi_{H,v}}(H(F_v))=\varnothing$.

*Proof.* Run [FORWARD-WEIL §§2–6](./FORWARD-WEIL-MENU.md#2-normalize-the-gl-descents-and-compare-the-actual-upstairs-torus-characters) for $H^*$, using Lemma 6.1(b) to identify $Q,R,j,p$. This produces:
- the fixed split cusps $P_k$ on $\mathrm{GL}_{n_k}(\mathbf A_{F_k})$, with $[P_k]=[\pi_{\beta_k}]$;
- the finite menu of characters $\Omega$ of $Q(\mathbf A_F)$;
- the selection of members with $\eta_\Omega=\omega_P|_R\cdot(\Omega\circ j)=1$.

These steps take place over the auxiliary CM fields on the split side, or concern tori, so they are unchanged. The test says that the cusp $P_k$ is $\Delta_k$-compatible. So $P'_k=\mathcal G_k^{-1}(P_k)$ exists and is cuspidal, as in Theorem A(1).

By Lemma 2.4, $\omega_{P'_k}=\omega_{P_k}$. Hence $\eta_\Omega$ is literally the same character for the inner ambient, and the menu selection is unchanged. The restriction of $\Pi'$ to $J(\mathbf A_F)$ is nonzero and cuspidal, since $J_{\rm der}\simeq M_{\rm der}$ contains the unipotent radicals. It is invariant under $R(\mathbf A_F)$ because $\eta_\Omega=1$. It descends along $J(F)R(\mathbf A_F)\backslash J(\mathbf A_F)=H(F)\backslash H(\mathbf A_F)$, using $H^1(F,R)=0$ and surjectivity on adelic points.

At places where all $\Delta_k$ split, $P'_{k,w}=P_{k,w}$, so the comparison of FORWARD-WEIL §5 applies verbatim. At the finitely many other places, Lemma 2.5 applied to each $P_k$ gives $\mathrm{rec}_{\Delta_{k,w}}(P'_{k,w})=\mathrm{rec}(P_{k,w})$ with monodromy. So the intrinsic ambient parameter is the split one, and the strong comparison of FORWARD-WEIL §5 transfers to $\Pi^{\rm res}$. Necessity is Lemma 6.2(iii). $\square$

**Theorem F (reverse).** Assume W1 and S1 of [THREE-CM](./THREE-CM-PATCHING.md#strengthened-theorem-reviewed-30-december). Let $\sigma$ be an $L$-algebraic cuspidal representation of $H(\mathbf A_F)$. Fix an ambient cusp $\Pi_{\rm amb}=(\boxtimes_k\pi'_k)\boxtimes\omega_Q$ of $(M\times Q)(\mathbf A_F)$ containing the pullback of $\sigma$ to $J$, which exists by [LS Theorem 5.2.2](https://arxiv.org/pdf/1812.03033#page=11) for $J\hookrightarrow M\times Q$.

Assume the **cuspidal-transfer condition**:
$$
(\mathrm{CT}_\Delta)\qquad P_k:=\mathcal G_k(\pi'_k)\ \text{is cuspidal for every } k.
$$
Assume (L) for the GL partners of the CM twists of the $P_k$. Then THREE-CM §§6–9 produce a geometric $\phi_H$ with:
- density-one Satake matching;
- under S1, $\sigma_v\in\Pi^{\rm res}_{\phi_{H,v}}(H(F_v))$ at every finite $v$, monodromy included.

$(\mathrm{CT}_\Delta)$ does not depend on the choice of ambient. It holds iff, at one good place $w$ of each $F_k$, the $k$-th coordinate of the projective Satake class of $\sigma$ has no two eigenvalues of ratio $q_w$.

*Proof.* THREE-CM uses the ambient cusp only through its GL coordinates, its $Q$-character and the triviality of the $R$-central character. We feed it the split data $(P_k)_k\boxtimes\omega_Q$, which satisfy the same identities by Lemma 2.4. At good places where the $\Delta_k$ split, the Satake classes of $\sigma$ are projections of those of this split ambient.

The archimedean input works as follows. An $L$-algebraic $\sigma$ gives integral exponent differences for $\pi'_{k,\infty}$ on the derived Lie algebra, which is common to $H$, $J$ and $M$ ([THREE-CM §9.2](./THREE-CM-PATCHING.md#92-real-restriction-compatibility)). By Lemma 2.5 at real ramified places these are the exponents of $P_{k,\infty}$, and $P_k$ is generic. So §8.2 (essential temperedness) and §8.3 (CM twist) apply to $P_k$ unchanged. THREE-CM then yields $\phi_H$ and the split-side local comparisons. At places where some $\Delta_k$ ramifies, Lemma 2.5 converts these into intrinsic ones; Lemma 6.2 gives the packet statement.

Independence and the criterion: two ambients for $\sigma$ have coordinates whose projective Satake classes agree at almost all places. By the argument of Proposition 3.4, a Speh coordinate ($K\ge2$) always has an eigenvalue ratio $q_w$, and a unitary cuspidal coordinate never has one (Jacquet–Shalika). $\square$

The coordinates of the parameter produced by Theorem F have twist classes $[P_k]$, which pass the division-index test. This is consistent with Theorem E. As in the split case, the two existence theorems are not claimed to be mutually inverse. The weak ambiguity on the fixed projective locus is $\Sha^1_\omega$, as in [THREE-CM §5](./THREE-CM-PATCHING.md#5-ambiguity-and-review-gates).

**Theorem G (Speh coordinates: rigorous obstruction).** Let $\sigma$ be an $L$-algebraic cuspidal representation of $H(\mathbf A_F)$ with an ambient whose $k$-th coordinate has transfer $\mathrm{MW}(\rho_k,K_k)\nu^t$, $K_k\ge2$. Let $w\mid v$ be a finite place of $F_k$ with $K_w(\rho_k)>1$. Assume W1 and S1 for one cuspidal $L$-algebraic twist $\mathrm{BC}_{F_kA/F_k}(\rho_k)\otimes\alpha$, where $A$ is a quadratic CM field split at $v$. Such $A$ and $\alpha$ exist by THREE-CM §8.3 applied to $\rho_k$, whose exponents have integral differences because those of the Speh do.

Then:
- (CT$_\Delta$) fails, so the $\sigma$ in question lies outside Theorem F;
- no semisimple geometric $\phi'_H$ with density-one Satake matching satisfies $\sigma_v\in\Pi^{\rm res}_{\phi'_{H,v}}(H(F_v))$.

*Proof.* Suppose $\sigma_v\in\Pi^{\rm res}_{\phi'_{H,v}}$. By Lemma 6.2(ii), the $k$-th $w$-coordinate of $\phi'_{H,v}$ has the intrinsic Jordan type of $\pi'_{k,w}$.

Let $\beta'_k$ be the $k$-th Shapiro coordinate of $\mathrm{ad}\,\phi'_H$. It is semisimple, being a coordinate of a parameter with reductive image closure. Places of $F_kA$ of degree one over $F$, lying over the density-one matching set, have density one. At these places $\mathrm{Ad}\,\beta'_k|_{\Gamma_{F_kA}}$ and $\mathrm{Ad}\,q(R_0\otimes\epsilon_\ell^{[0,K_k)})$ have equal Frobenius characteristic polynomials. Here $R_0$ is the W1 partner. By Chebotarev and Brauer–Nesbitt the two adjoint representations are isomorphic.

Restrict to the decomposition group at $w'\mid w$, which equals $\Gamma_{F_{k,w}}$ because $A$ splits. Lemma 4.3 and S1 for $R_0$ at $w'$ force the split Jordan type, a contradiction. $\square$

## 7. Dependency summary and scope

| Conclusion | Proved from |
|---|---|
| Characters trivial on $G'(F)H(\mathbf A)$ are Hecke characters composed with $\mathrm{Nrd}$, even with real ramification | Hasse–Schilling–Maass, local norm theorem, weak approximation (Lemma 2.1) |
| Orthogonality and equality of embedded spaces $\mathcal R_H(\pi')$ | Lemma 2.1, Pontryagin duality, Weil's quotient formula, BR multiplicity one (Lemma 2.2) |
| Intrinsic packets and relevance on $\mathrm{SL}_m(D_v)$ | ABPS Theorems 3.3–3.4 and Lemma 2.1 |
| No monodromy change for compatible cuspidal transfers | BR §4 and §15, Badulescu 3.8(c), ABPS (11)–(13) (Lemma 2.5) |
| Theorem A bijection and weak matching | split-sl-cyclic under (GL), BR 18.1–18.2, Lemma 2.2 |
| Strong matching at every finite place | (GL-S), split-sl-cyclic §5, Lemma 2.5 |
| Forced cuspidality | Jacquet–Shalika bound (Proposition 3.4) |
| Monodromy obstruction for semisimple parameters at $K_v>1$ | Badulescu's formula, Lemmas 4.2–4.3, Chebotarev, Brauer–Nesbitt, (GL-S) at the place |
| Kummer repair | Kummer theory, Clebsch–Gordan, (GL-S); uniform parity |
| Arbitrary centres, forward and reverse | reviewed FORWARD-WEIL and THREE-CM inputs; Lemmas 2.4–2.5 and 6.1–6.2; (CT$_\Delta$) for the reverse direction |

**Not claimed.**
- Archimedean packet matching.
- Which members of the restriction-defined global packet occur, and with what multiplicity. Hiraga–Saito's multiplicity formula governs this and is not used.
- Multiplicity-freeness of $\mathcal R_H$; inner forms have no Whittaker models.
- Uniqueness of the arithmetic object beyond the stated bijections, and an effective choice of menu member.
- Non-Lie-irreducible parameters for nontrivial centres.
- A non-semisimple repair at mixed-parity or higher-index places.
- Outer forms, and fields that are not totally real in §6.
- Any Lean verification.

## 8. Finite controls

`python3 -I checks/inner_type_a_checks.py`, run from `research/reductive-reciprocity/`, passes in about four seconds. It checks:
- 810 single-block configurations, of which 429 change (each with strict rank increase at $j=b$ and a strict centralizer drop) and 381 are unchanged;
- 6,649 two-block configurations, including repeated types, with the identity (7a);
- the inner-gl-speh control $(3,3,5,5)\to(2,4,4,6)$;
- 5,492 strict dominance pairs for $n\le12$;
- recovery of $N$ from $\mathrm{ad}\,N$ for all 271 partitions with $n\le12$;
- 72 Kummer-repair identities, with negative controls for even $b$ and for $s=3$;
- the real-place mean test, with its non-tempered negative control.

These are exact checks of the local combinatorics only.
