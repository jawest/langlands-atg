# Exact discrete multiplicities by restriction: referee report on the SLₙ notes, and extension to inner type A with arbitrary centers

**Referee and extension manuscript, 30 December 2026.**

**What is refereed.** The two notes at `4496212` on `review/dot-sln-discrete-restriction`:
- [SLN-DISCRETE-RESTRICTION.md](SLN-DISCRETE-RESTRICTION.md) (split SLₙ);
- [INNER-SLN-DISCRETE-RESTRICTION.md](INNER-SLN-DISCRETE-RESTRICTION.md) (inner SLₙ).

**Scope.**
- The automorphic side only: exact discrete multiplicities.
- No arithmetic parameter or enhancement statement is made here. That is Neon's lane, `review/neon-sln-arithmetic-fibres`.
- Nothing has been checked in Lean.
- No priority is claimed. Multiplicity formulas of this shape go back to Labesse–Langlands (SL₂) and Hiraga–Saito (cuspidal SLₙ and inner forms), and our own [REVERSE-TYPE-A-CLOSURE](REVERSE-TYPE-A-CLOSURE.md) covers cusps of split adjoint type A.

**What is new here.** Full proofs are supplied for:
- the residual spectrum;
- non-generic inner cusps;
- real-ramified inner forms;
- arbitrary coupled centers (§6), in one argument.

**Reproducible checks.** Run `python3 -I -B checks/check_sln_discrete_referee.py`. The published replay uses exact integer/Fraction arithmetic throughout, including square roots, Pauli averages and the quadratic real sign test (the original referee script had three small floating-point uses). The publication pass replayed the corrected script successfully: 50 identity-fibre models, 30 orbit/matrix formula models, 400 exact random Levi/place tests, extraspecial and Pauli controls, and exact real-sign surjectivity. The checks are finite regressions, not proofs of the spectral or number-field assertions.

## 0. Verdict

**Both notes are correct in substance. I found no counterexample (§1).** The following points were checked in detail:
- the Fourier identity-fibre projector, in its scalar form (split) and matrix form (inner);
- the reduced-norm base at real ramified places;
- the Casimir exhaustion of the full discrete spectrum, including the residual spectrum;
- cusp exhaustion and separation;
- the Speh normalization;
- the matrix-valued global normalization.

The following gaps are not errors of statement. Each is repaired below.

| | Where | Gap | Repair |
|---|---|---|---|
| G1 | split §4, inner §3 | "An $L^2$ Casimir eigenvector in the continuous spectrum must vanish" is asserted for a merely measurable vector, with eigen-equations "distributionally". The step needs a rigorous unbounded-operator formulation. | Lemma 4.3 (no point spectrum for central elements on $L^2_{\rm cont}$, from the exact form of Langlands' theorem in [Art05, Thm 7.2(b)]) and Lemma 4.4 (the weak eigen-equation for the fibred extension, via Stone generators on fibres) |
| G2 | split §3, inner §2 | Cross-orbit evaluation at the identity: "the cross-product on these lifts is a continuous scalar character multiple of its identity value". At complex places $z\mapsto z^n$ is not injective on the connected centre, so this character need not be well defined on the base. | Replace it by the statement that $\lvert I_{f,f'}\rvert$ is constant on cosets of an open subgroup (Lemma 3.5). The conclusion is unchanged |
| G3 | both | "Subject to the standard spectral measure theorem" | Discharged by [Art05, Thm 7.2] for every connected reductive group over a number field, including $\mathrm{GL}_m(D)$ with real ramification. No further hypothesis is needed |
| G4 | split §4 | Cusp separation invokes Labesse–Schwermer | Not needed. The inner note's direct $L^2$ cusp-extension argument works verbatim for every group in §3 (Theorem 4.1(b)) |
| G5 | split §5 | Speh normalization: two steps are only sketched — the descent of the induced Whittaker-normalized operator to the Langlands quotient, and its commutation with residues | Proposition 5.2 |
| G6 | inner §4 | $c(\lambda)$ is left undetermined. That is correct, but its exact status is not stated | Proposition 5.3: the local cocycles multiply to a coboundary, and $c$ is unique up to a character of $X_\Pi$. This is Hiraga–Saito's undetermined constant |

**Extension (Theorem E, §6).** For every connected reductive $H$ over a number field with $H_{\rm ad}\simeq\prod_k\mathrm{Res}_{F_k/F}\mathrm{PGL}_{m_k}(D_k)$ (inner type A, arbitrary centers and coupling):
$$
m^H_{\rm disc}(\sigma)=\sum_{[\Pi]}\dim\mathrm{Hom}_{J(\mathbf A)^1}(\sigma\circ q,\Pi)^{X_\Pi},
$$
with an explicit ambient $\mathfrak G=\prod\mathrm{Res}\,\mathrm{GL}_{m_k}(D_k)\times Q_1$. Here:
- the cuspidal and residual parts separate;
- every summand is $0$ or $1$ when all $D_k$ are commutative, and then it is computed by Whittaker or induced-Whittaker normalization;
- this recovers [REVERSE-TYPE-A-CLOSURE Theorem A](REVERSE-TYPE-A-CLOSURE.md#3-theorem-a-automorphic-multiplicities-and-packet-membership-u) on its cuspidal locus and extends it to the residual spectrum and to inner forms.

**Recommendation.** Accept both notes with the repairs G1–G6, which are given in full below. The publication pass also makes explicit the norm-one subgroup convention and the central-torus extension of the twisting characters for Theorem E (see §6.1). Neither note, nor this manuscript, closes a Full or Lean meter. The arithmetic side (Neon), the continuous $H$-spectrum and the nonsemisimple image are separate.

## 1. Counterexample search (performed first)

| Candidate failure | Outcome |
|---|---|
| **Blasius:** σ lies in two non-twist-equivalent orbits for SLₙ, n≥3 [Bla94] | (1) counts both orbits and gives the higher multiplicity. This agrees with [AM20, Prop 9.3] as a consequence of HS Thm 1.6 |
| **Labesse–Langlands SL₂:** dihedral $\Pi$ with $\lvert X\rvert=2$ or $4$ | (1) is LL's $\lvert S\rvert^{-1}\sum_s\langle s,\sigma\rangle$ with Whittaker normalization. Packet members with nontrivial product character get $0$. Consistent |
| **Residual Speh** $\mathrm{MW}(\tau,b)$, $b>1$ | Arthur's conjectural formula for $\psi=\tau\boxtimes S_b$ on $\mathrm{SL}_n$ has trivial sign character: $\mathrm{Ad}\,\psi=(\tau\otimes\tau^\vee)\otimes(S_b\otimes S_b)-1$ and $S_b\otimes S_b=\bigoplus S_{2j+1}$ is odd-dimensional, so no symplectic $\mu_\alpha$ occurs. (1) has the same shape, with no hidden sign. $\chi\circ\det$ gives exactly one constant function |
| **Inner forms with $\dim E_{\Pi,\sigma}>1$** | The count is $\dim E^{X_\Pi}$, not $\dim E$ and not $\prod_v\dim E_v$. Finite models with genuine groups exhibit this (check A3). In $D_4$ with $H$ the centre, $\dim E=2$ and the self-twist traces are $[2,0]$. In $2^{1+4}_+$, $\dim E=4$ and the traces are $[4,0,0,0]$, the regular representation of $C_2^2$ (the Pauli tensor of inner §4). Only one copy restricts in each |
| **Real ramified places** | Negative numbers are not reduced norms. The fibre $H(F)\backslash H(\mathbf A)$ and the base $B\simeq F^\times\backslash(\mathbf A^\times)^1$ are nevertheless right (Lemma 3.2). Twisting by $\lambda\circ\mathrm{Nrd}$ loses $\lambda_v$'s sign locally, but $\lambda$ is still determined globally |
| **A self-twist $\lambda\in X(\Pi)$ nontrivial on the stabilizer of $I_f$** | This would force $\widehat{I_f}(\lambda)=0\ne\overline{a(\lambda)}\|f\|^2$. It cannot happen: Lemma 3.4 shows $\lambda(\det K_f)=1$ automatically on isotypic vectors |
| **Continuous families with constant Casimir** | Impossible. The quadratic term is negative definite on relative directions for every Levi partition, at real, complex and quaternionic places, and under restriction of scalars (Lemma 4.2; check B, 400 random data) |
| **Complex places** | Gap G2. The statement survives |
| **Anisotropic inner forms ($m=1$)** | There is no continuous spectrum and no proper parabolic; exhaustion is immediate |

## 2. Source audit

- **Hiraga–Saito [HS12]** (Mem. AMS 215, no. 1013). The memoir is not openly available, so the statements are checked against three secondary accounts:
  - **Split SLₙ** [AM20 §9.1]: $m(\pi)=M(L(\tilde\pi))$ for cuspidal $\pi$, i.e. the number of ∼ₛ-classes in the ∼_ew-class. This is HS Thm 1.6.
  - **Inner forms, cuspidal and locally generic up to JL** [Li13 §6]: "a multiplicity formula à la Arthur, but with some undetermined constant in the non-quasisplit case". Originally they assumed splitting at infinity; this is removed by [BR10].
  - **Local structure** [CL13 §§3, 5]: a central extension $1\to\mathbf C^\times\to S^G(\pi)\to X^G(\pi)\to1$, with projective multiplicity spaces.

  Both notes are consistent with these. They go beyond them only in covering the residual and non-locally-generic discrete spectrum, and in the intrinsic form $\dim E^{X_\Pi}$, which needs no constant.
- **Badulescu–Renard [BR10, Thm 18.1, Prop 18.2]**: the discrete spectrum of every $\mathrm{GL}_m(D)$, multiplicity one, and strong multiplicity one, with no condition at infinity. Cusps are the minimal antecedents (Grbac's appendix to [Bad08]). These hypotheses were checked in the inner-GL referee pass ([INNER-GL-FULL-CLOSURE-REFEREE §2](https://github.com/jawest/langlands-atg/blob/12b1b1e044ded7295845894af44bf84832f3bd35/research/reductive-reciprocity/INNER-GL-FULL-CLOSURE-REFEREE.md#2-source-audit-original-statements-and-hypotheses), on `review/opus-inner-gl-full-closure`).
- **Langlands' spectral decomposition, in the form of [Art05, Thm 7.2(b)].** For each associated class $\mathcal P$, $L^2_{\mathcal P}$ is unitarily equivalent to the space of $W$-symmetric families $F_P:i\mathfrak a_P^*\to\mathcal H_P$. Here $G(\mathbf A)$ acts fibrewise by $I_P(\lambda)$, $\mathcal H_P$ is induced from $L^2_{\rm disc}(M)$, and the measure is Lebesgue. This holds for any connected reductive group. It is the form used in Lemma 4.3.
- **Residual spectrum of $\mathrm{GL}_n$:** [MW89]; for inner forms, [BR10 §18] with Grbac's appendix.
- **Local restriction:**
  - [Tad92, Thm 1.2]: $\mathrm{GL}_n(F_v)\to\mathrm{SL}_n(F_v)$ is multiplicity free for every irreducible representation.
  - Archimedean places: finite Clifford theory, since $G/ZH$ is a finite 2-group.
  - Inner forms: [CL13 Prop 3.1.1], [ABPS §2].
  - [LS18, Lemma 4.1.2]: self-twists are unramified at unramified places.
- **Hasse–Schilling–Maass:** $\mathrm{Nrd}(A^\times)=F^+$, the elements positive at the real places where $A$ ramifies.
- **Borel–Serre:** $\text{Ш}^1(F,J)$ is finite. This is used only for compactness of the base in the general setting of Lemma 3.2.

## 3. The identity-fibre theorem in general form

**Setting.**
- $\mathfrak G$ is a connected reductive group over a number field $F$ whose discrete spectrum $L^2_{\rm disc}(\mathfrak G(F)\backslash\mathfrak G(\mathbf A)^1)$ has multiplicity one and strong multiplicity one. Examples are finite products of $\mathrm{Res}_{F_k/F}\mathrm{GL}_{m_k}(D_k)$ and tori [BR10].
- $J\subseteq\mathfrak G$ is a closed connected subgroup with $\mathfrak G^{\rm der}\subseteq J$, and $q:\mathfrak G\to Q=\mathfrak G/J$ is the torus quotient.
- Put $J(\mathbf A)^1=J(\mathbf A)\cap\mathfrak G(\mathbf A)^1$.

**The cases of the notes.**
- Split note: $\mathfrak G=\mathrm{GL}_n$ and $J=\mathrm{SL}_n$.
- Inner note: $\mathfrak G=\mathrm{GL}_m(D)$ and $J=\mathrm{SL}_m(D)$.

### Lemma 3.2 (base and fibre)

**(a)** $\mathfrak G(F)J(\mathbf A)^1$ is a closed normal subgroup of $\mathfrak G(\mathbf A)^1$. The quotient $B$ is a compact abelian group.

**(b)** $\mathfrak G(F)\backslash\mathfrak G(F)J(\mathbf A)^1\simeq J(F)\backslash J(\mathbf A)^1$ as $J(\mathbf A)^1$-spaces.

**(c)** Haar measures disintegrate as
$$
\int_{\mathfrak G(F)\backslash\mathfrak G(\mathbf A)^1}\phi=\int_B\int_{J(F)\backslash J(\mathbf A)^1}\phi(jg_b)\,dj\,db
$$
for any Borel section $b\mapsto g_b$. The fibre identification $j\mapsto jg_b$ changes, under a change of section, by rational conjugation and right $J(\mathbf A)$-translation, and both preserve the fibre measure.

**(d) Special cases.**
- $\mathfrak G=\mathrm{GL}_n$: $B=F^\times\backslash(\mathbf A^\times)^1$.
- $\mathfrak G=A^\times$ with $A$ central simple: $B=F^+\backslash(J^+)^1$, and inclusion gives $B\simeq F^\times\backslash(\mathbf A^\times)^1$. Here $J^+$ consists of the idèles positive at the real places where $A$ ramifies, and $F^+=F^\times\cap J^+$.

*Proof.*

(a) **Normal and closed.**
- The subgroup contains $\mathfrak G^{\rm der}(\mathbf A)$, so it is normal.
- It is the preimage under $q$ of the discrete subgroup $q(\mathfrak G(F))\subset Q(F)$, intersected with $\mathfrak G(\mathbf A)^1$, so it is closed.

(a) **Compact.**
- $q$ is smooth and, by Lang's theorem, $q(\mathfrak G(\mathcal O_v))=Q(\mathcal O_v)$ for almost all $v$. So $q(\mathfrak G(\mathbf A)^1)$ is open in $q(\mathfrak G(\mathbf A))\cap Q(\mathbf A)^1$. In fact $q(\mathfrak G(\mathbf A)^1)=q(\mathfrak G(\mathbf A))\cap Q(\mathbf A)^1$: after taking any adelic lift, its real norm logarithm lies in the image of the rational-character dual for $J$ and can be cancelled by an element of the positive split centre of $J$. This follows from exactness after tensoring the rational character lattices with $\mathbf Q$; see §6.1. Its image in the compact group $Q(F)\backslash Q(\mathbf A)^1$ is open, hence compact.
- The kernel $(Q(F)\cap q(\mathfrak G(\mathbf A)))/q(\mathfrak G(F))$ injects into $\text{Ш}^1(F,J)$ via the connecting map, so it is finite.
- In the two cases of the notes it is trivial, because:
  - for GLₙ, Hilbert 90 gives $H^1(F,\mathrm{SL}_n)=1$;
  - for inner forms, Nrd is surjective onto $F^+$ (HSM).

(b) Let $\gamma j\in\mathfrak G(F)J(\mathbf A)$ lie in $\mathfrak G(\mathbf A)^1$. Then $j\in J(\mathbf A)^1$, by the product formula for rational characters. Moreover $J(F)=\mathfrak G(F)\cap J(\mathbf A)$.

(c) $\mathfrak G(F)J(\mathbf A)^1$ is unimodular: conjugation by $\mathfrak G(\mathbf A)$ preserves Haar measure on $J(\mathbf A)$, since $\mathrm{Ad}$ has determinant $1$ on $\mathrm{Lie}\,\mathfrak G^{\rm der}$ and is trivial on the centre. Apply Weil's formula. Borel sections exist by Mackey's lemma.

(d) Only the inner case needs comment.
- Locally, $\mathrm{Nrd}(A_v^\times)=F_v^\times$ except $\mathbf R_{>0}$ at ramified real places. Globally, $\mathrm{Nrd}(A^\times)=F^+$ (HSM).
- **Injectivity:** $x=ay$ with $x,y\in J^+$ forces $a\in F^+$.
- **Surjectivity:** weak approximation adjusts the finitely many real signs, and the product formula keeps norm one. $\square$

**Characters.** $\widehat B$ is the group of unitary characters $\lambda$ of $\mathfrak G(\mathbf A)^1$ trivial on $\mathfrak G(F)J(\mathbf A)^1$. In the inner case these are exactly $\lambda\circ\mathrm{Nrd}$ for idèle class characters $\lambda$ trivial on the positive real splitting. Different $\lambda$ give different characters, because $F^\times J^+=\mathbf A^\times$. At a ramified real place, however, $\lambda_v$ and $\lambda_v\,\mathrm{sgn}$ give the same local character.

### Lemma 3.3 (local finiteness)

Let $\Pi$ be discrete for $\mathfrak G$, with automorphic model $V_\Pi$.

**(a)** Each $\Pi_v|_{J(F_v)}$ is a finite direct sum of irreducible representations with finite multiplicities. The reason is that $\mathfrak G(F_v)/Z_{\mathfrak G}(F_v)J(F_v)\simeq q(\mathfrak G(F_v))/q(Z(F_v))$ is finite abelian.

**(b)** For almost all $v$, $\Pi_v^{J(\mathcal O_v)}=\Pi_v^{\mathfrak G(\mathcal O_v)}$ is one-dimensional. Indeed, a character $\chi\ne1$ of $\mathfrak G(\mathcal O_v)/J(\mathcal O_v)$ occurring there would make $\Pi_v\otimes\tilde\chi^{-1}$ unramified for a ramified $\tilde\chi$, which is impossible for products of GL and tori.

**(c)** $X_\Pi=\{\lambda\in\widehat B:\Pi\otimes\lambda\simeq\Pi\}$ is finite.
- The central character forces $\lambda$ to be trivial on $q(Z_{\mathfrak G}(\mathbf A))$, so $\lambda$ has bounded order.
- By (b), $\lambda$ is unramified outside a fixed finite set.
- By strong multiplicity one, $X_\Pi=\{\lambda:\lambda_v\in X(\Pi_v)\ \forall v\}$. This set depends only on the local components.

**(d)** For $\lambda\in X_\Pi$, multiplicity one gives $T_\lambda V_\Pi=V_\Pi$, where $T_\lambda$ is multiplication by $\lambda$. Since $\lambda$ is trivial on $J(\mathbf A)^1$, $T_\lambda$ commutes with $J(\mathbf A)^1$. It induces a **genuine** unitary representation $U$ of $X_\Pi$ on each $E_{\Pi,\sigma}=\mathrm{Hom}_{J(\mathbf A)^1}(\sigma,\Pi)$, which is finite-dimensional by (a) and (b).

### Lemma 3.4 (support)

Let $\mu\in\widehat{X_\Pi}$. Suppose $f\in V_\Pi$ lies in $\sigma\otimes E_\mu$, where $E_\mu$ is the $\mu$-eigenspace of $U$ on $E_{\Pi,\sigma}$. Then
$$
\lambda(g)f(g)=\mu(\lambda)f(g)\qquad\text{for all }g\in\mathfrak G(\mathbf A)^1\text{ and all }\lambda\in X_\Pi .
$$
So $f$ vanishes identically off $\{g:\lambda(g)=\mu(\lambda)\ \forall\lambda\in X_\Pi\}$, which is the preimage of a coset $b_\mu X_\Pi^\perp$ of $B$.

In particular, if $\mu\ne1$, the restriction of $f$ to the identity fibre is **identically zero as a function**, not merely in $L^2$. Also, if $f$ is right-invariant under a compact open subgroup $K_f$ and $f\ne0$, then $\lambda(K_f)=1$ for all $\lambda\in X_\Pi$.

*Proof.* $T_\lambda f=1_\sigma\otimes U_\lambda$ applied to $f$, which is $\mu(\lambda)f$. Evaluate pointwise. For the last statement, compare $f(gk)=f(g)$ with $\lambda(gk)f(gk)=\mu(\lambda)f(gk)$. $\square$

### Lemma 3.5 (local constancy)

For smooth $f,f'\in L^2_{\rm disc}(\mathfrak G)$, define $I_{f,f'}(b)=\int_{J(F)\backslash J(\mathbf A)^1}f(jg_b)\overline{f'(jg_b)}\,dj$.

**(a)** This is absolutely convergent for every $b$.

**(b)** There is an open subgroup $U\subset B$ of finite index such that, for every $b$ and $u\in U$, $\lvert I_{f,f'}(bu)\rvert=\lvert I_{f,f'}(b)\rvert$. If $f=f'$, then $I_{f,f}(bu)=I_{f,f}(b)$.

*Proof.*
- Take $U$ to be the image of $q(K_f\cap K_{f'})$ times $q$ of the connected norm-one archimedean centre. The norm-one archimedean central part maps onto the connected archimedean quotient, since the map from the centre onto $Q$ is a surjective torus map. Together with the finite stabilizer image it gives an open subgroup of the compact base. The whole subgroup need not be connected.
- Right translation by $k\in K_f\cap K_{f'}$ fixes the integrand.
- A central $z$ multiplies the integrand by $\omega_\Pi(z)\overline{\omega_{\Pi'}(z)}$, which has absolute value $1$.
- So $I_{f,f}$ is $U$-invariant and finite almost everywhere (Fubini). It is constant on the finitely many cosets of $U$, hence finite everywhere. Cauchy–Schwarz then gives absolute convergence of the cross terms. $\square$

*Remark (G2).* Do not define a "character of $U$" by $z^n\mapsto\omega\bar\omega'(z)$. At complex places, $\mu_n$ lies in the connected centre, so this need not be well defined. Lemma 3.5 uses only the absolute value.

### Theorem 3.6 (identity-fibre projector; split §3 and inner §2, corrected)

Normalize $\mathrm{vol}(B)=1$.

**(a)** For smooth $f,f'\in V_\Pi$,
$$
\langle f|_J,f'|_J\rangle_{J(F)\backslash J(\mathbf A)^1}=\sum_{\lambda\in X_\Pi}\langle f,T_\lambda f'\rangle .
$$
So $R_\Pi^*R_\Pi=\sum_{\lambda\in X_\Pi}T_\lambda=\lvert X_\Pi\rvert\bigoplus_\sigma(1_\sigma\otimes P_{E_{\Pi,\sigma}})$, where $P_E$ is the projection onto $E^{X_\Pi}$.

**(b)** Restriction extends to a bounded map. Its image is closed and is isomorphic to $\bigoplus_\sigma\sigma\otimes E_{\Pi,\sigma}^{X_\Pi}$.

**(c)** The images of $\Pi$ and $\Pi'$ are orthogonal unless $\Pi'\simeq\Pi\otimes\lambda$ with $\lambda\in\widehat B$. In that case the two images are literally the same subspace.

**(d)** Unipotent radicals of rational parabolics of $J$ and $\mathfrak G$ coincide. Hence restrictions of cuspidal $\Pi$ are cuspidal. Restrictions of residual $\Pi$ lie in $L^2_{\rm disc}(J)\ominus L^2_{\rm cusp}(J)$, by (c), since cuspidal and residual $\Pi$ are never twist-equivalent.

*Proof.*

(a)
1. By Fubini and Lemma 3.2(c), $\widehat{I_{f,f'}}(\lambda)=\langle f,\lambda f'\rangle_{\mathfrak G}$.
2. For $\lambda\notin X_\Pi$ this vanishes: $\lambda V_\Pi=V_{\Pi\otimes\lambda}$ is an irreducible subspace with an inequivalent representation, hence orthogonal to $V_\Pi$.
3. $I_{f,f'}$ is $U$-invariant when $\Pi=\Pi'$ (polarize Lemma 3.5). So Fourier inversion at $1$ is a finite sum.
4. Since $T_\lambda=1\otimes U_\lambda$ on $\sigma\otimes E$, the formula follows.

(b) Dense smooth tensor vectors span each isotypic summand. A scaled isometry on dense vectors extends.

(c) Let $\Pi,\Pi'$ lie in different orbits.
- Every Fourier coefficient of $I_{f,f'}$ vanishes, so $I_{f,f'}=0$ almost everywhere.
- By Lemma 3.5, $\lvert I\rvert$ is constant on the open coset $U$. So $I(1)=0$.
- Within an orbit, $\lambda f$ and $f$ agree on the identity fibre.

(d) Fubini on constant terms. $\square$

## 4. Exhaustion

### Theorem 4.1

**(a)** $L^2_{\rm disc}(J(F)\backslash J(\mathbf A)^1)$ is the orthogonal Hilbert sum of the images in Theorem 3.6, over the $\widehat B$-orbits $[\Pi]$.

**(b)** $L^2_{\rm cusp}(J)$ is the sum over cuspidal orbits.

**(c)** Consequently,
$$
m^J_{\rm disc}(\sigma)=\sum_{[\Pi]}\dim E_{\Pi,\sigma}^{X_\Pi}=\sum_{[\Pi]}\frac1{\lvert X_\Pi\rvert}\sum_{\lambda\in X_\Pi}\mathrm{tr}\,U_\lambda ,
$$
and the cuspidal and residual multiplicities are the corresponding partial sums.

### Lemma 4.2 (Casimir leading term)

Let $M=\prod_{i=1}^r M_i$ be a proper Levi subgroup of $\mathfrak G$ inside one factor $\mathrm{Res}_{E/F}\mathrm{GL}_m(D)$. The other factors and the torus contribute a constant.

Let $n_i$ be the absolute rank of block $i$, and $n=\sum_i n_i$. Let $\pi$ be a discrete datum and $\lambda=(it_1,\dots,it_r)$ a unitary unramified twist. At an archimedean place $w$ of $E$, the twist $|\mathrm{Nrd}_i|^{it_i}$ shifts all coordinates of block $i$ by $it_i$. This holds for real split, complex and quaternionic $w$, since Nrd is det on the complexification.

Let $C_w$ be the Casimir of the derived simple factor at $w$. Then $\chi_{\pi,\lambda}(C_w)$ is a polynomial in the real variables $t_i$, with quadratic part
$$
-\kappa_w\Big(\sum_i n_i t_i^2-\tfrac1n\big(\textstyle\sum_i n_it_i\big)^2\Big)=-\kappa_w\sum_i n_i(t_i-\bar t)^2,
$$
where $\kappa_w>0$ is the normalization of the Casimir. For a complex $w$, take the sum of the two holomorphic factors, which doubles the term.

The quadratic form is positive definite on the $r-1$ relative directions (Cauchy–Schwarz). So every level set has Lebesgue measure zero in $i\mathfrak a_M^{\mathfrak G,*}$.

*Proof.* Write the infinitesimal character as $\Lambda=(\mu_{ik}+it_i)$. Then $\Omega=\sum\Lambda_k^2-\frac1n(\sum\Lambda_k)^2-|\rho|^2$. Expand: the cross terms are linear in $t$. Check B verifies the expansion exactly for 400 random partitions and place types. $\square$

### Lemma 4.3 (no point spectrum on $L^2_{\rm cont}$; repairs G1)

Fix an archimedean place $w$ and a simple derived factor, with Casimir $C=C_w$. It is invariant under $\mathrm{Ad}\,\mathfrak G(F_w)$.

Let $f\in L^2_{\rm cont}(\mathfrak G)$ and $c\in\mathbf C$. Suppose
$$
\langle f,R(C)\phi\rangle=c\langle f,\phi\rangle\quad\text{for every }\phi=R(\psi)\xi,\ \psi\in C_c^\infty(\mathfrak G(\mathbf A)^1),\ \xi\in L^2 .
$$
Suppose also that every continuous datum $(\mathcal P,\pi)$ is proper in this factor. Then $f=0$.

When there are several factors, apply the lemma factor by factor, with the Casimir of a factor in which the datum is proper.

*Proof.*
1. By [Art05, Thm 7.2(b)] there is a unitary $\mathfrak G(\mathbf A)$-isomorphism $\Phi$ from $L^2_{\rm cont}=\bigoplus_{\mathcal P\ \rm proper}L^2_{\mathcal P}$ onto $W$-symmetric families $F=\{F_P(\lambda)\}$. Here $R(\psi)$ acts by $I_P(\lambda,\psi)$, and $\mathcal H_P=\widehat\bigoplus_\pi\mathcal H_{P,\pi}$.
2. On $\mathcal H_{P,\pi}$, $I_P(\lambda,C*\psi)=\chi_{\pi,\lambda}(C)\,I_P(\lambda,\psi)$. This holds because $C$ is central and $I_P(\pi_\lambda)$ has an infinitesimal character.
3. Let $F=\Phi f$. The hypothesis gives
$$
\int\Big\langle\big(\overline{\chi_{\pi,\lambda}(C)}-\bar c\big)\,I_P(\lambda,\psi)^*F_{P,\pi}(\lambda),\,\xi_{P,\pi}(\lambda)\Big\rangle\,d\lambda=0
$$
for all square-integrable $\xi$. This is legitimate because $C*\psi\in C_c^\infty$, so $I_P(\lambda,C*\psi)$ is bounded uniformly in $\lambda$.
4. Hence $(\overline{\chi}-\bar c)\,I_P(\lambda,\psi)^*F_{P,\pi}(\lambda)=0$ almost everywhere.
5. By Lemma 4.2, $\chi\ne c$ off a null set. So $I_P(\lambda,\psi)^*F_{P,\pi}(\lambda)=0$ almost everywhere, for $\psi$ running through a countable approximate identity.
6. Therefore $F=0$, and so $f=0$. $\square$

### Lemma 4.4 (fibred extension)

Let $u$ be a smooth vector of an irreducible $\sigma\subset L^2_{\rm disc}(J)$ with $C$-eigenvalue $c_\sigma$. Put $f(jg_b)=u(j)$. Then:

**(a)** $f\in L^2(\mathfrak G(F)\backslash\mathfrak G(\mathbf A)^1)$, with $\|f\|=\|u\|$.

**(b)** If $u$ is orthogonal to all restriction images, then $f\perp L^2_{\rm disc}(\mathfrak G)$.

**(c)** $f$ satisfies the hypothesis of Lemma 4.3 with $c=c_\sigma$.

**(d)** If $u$ is cuspidal, $f$ is cuspidal.

*Proof.*

(a) Lemma 3.2(c).

(b) For smooth $\phi\in V_\Pi$,
$$
\langle f,\phi\rangle=\int_B\langle u,(R(g_b)\phi)|_J\rangle\,db .
$$
Here $R(g_b)\phi$ is a smooth vector of $V_\Pi$, so its restriction lies in the image, and each integrand vanishes.

(c) Let $\phi=R(\psi)\xi$; it is a smooth vector of $L^2(\mathfrak G)$.
1. For $X\in\mathrm{Lie}\,J(F_w)$, $(R(X)\phi)(jg_b)=(R(\mathrm{Ad}(g_b)X)\phi_b)(j)$, where $\phi_b=\phi(\cdot\,g_b)$.
2. By Fubini over a countable basis of $U(\mathrm{Lie}\,J)$, for almost every $b$ all fibre derivatives of $\phi_b$ lie in $L^2(J(F)\backslash J(\mathbf A)^1)$.
3. So $\phi_b$ lies in the domain of every closed Stone generator, and therefore $\langle u,C\phi_b\rangle=\langle Cu,\phi_b\rangle$.
4. $\mathrm{Ad}(g_b)$-invariance of $C$ gives $\langle f,R(C)\phi\rangle=\int_B\langle Cu,\phi_b\rangle\,db=c_\sigma\langle f,\phi\rangle$.

(d) Constant terms along $N\subset J$ are computed fibrewise. $\square$

### Proof of Theorem 4.1

(a) Let $V$ be the closed span of the images. Suppose $L^2_{\rm disc}(J)\ominus V\ne0$. It is a sum of irreducibles with finite multiplicities, so pick an irreducible $\sigma$ in it.
- By Lemma 4.4, $f\in L^2_{\rm cont}(\mathfrak G)$ and $f\ne0$.
- For every continuous datum, $f$ satisfies the eigen-equation for all the $C_{k,w}$.
- Lemma 4.3 then gives $f=0$, a contradiction.
- If $\mathfrak G$ has no proper rational parabolic, $L^2_{\rm cont}=0$ and $f=0$ directly.

(b) Let $u\in L^2_{\rm cusp}(J)$ be orthogonal to the cuspidal images.
- By Lemma 4.4(d), $f$ is cuspidal.
- By Lemma 4.4(b), restricted to cuspidal $\Pi$, $f$ is orthogonal to $L^2_{\rm cusp}(\mathfrak G)$.
- So $f=0$. This needs neither Labesse–Schwermer (G4) nor genericity.

(c) Theorem 3.6. $\square$

## 5. Normalization

### Proposition 5.1 (split: Hiraga–Saito Thm 1.6 shape, including residual data)

Let $\mathfrak G$ be a product of split $\mathrm{Res}\,\mathrm{GL}$ factors and a torus. Then every $E_{\Pi,\sigma}$ has dimension at most $1$, because local restrictions are multiplicity free:
- p-adic places: Tadić;
- archimedean places: a 2-group;
- in general, pass to $JZ_{\mathfrak G}\supseteq\prod_k\mathrm{SL}_{n_k}Z_k$, using that multiplicity-freeness for a smaller group implies it for a larger one.

So $U_\lambda=a_{\Pi,\sigma}(\lambda)$, with
$$
a_{\Pi,\sigma}(\lambda)=\prod_v a_v(\lambda_v,\sigma_v),
$$
where the local operators are normalized by the Whittaker functional of the cusp, or of the cuspidal seed for Speh blocks (Prop. 5.2).

If $\Pi'$ is locally twist-equivalent to $\Pi$ at every place, then:
- $X_{\Pi'}=X_\Pi$, by Lemma 3.3(c);
- the local scalars agree: the twisted spaces and Whittaker functionals coincide. For Speh blocks, the degenerate-Whittaker type $a^b$ of $u(\tau_v,b)$ is twist-invariant, so $b$ is a local invariant, and $u(\tau_v,b)$ determines $\tau_v$ (read off the top exponent stratum of its Langlands data).

Hence every such orbit contributes the same value $m_0(\sigma)\in\{0,1\}$, and
$$
m^J_{\rm disc}(\sigma)=m_0(\sigma)\cdot\#\{\sim_s\text{-classes in the }\sim_{ew}\text{-class}\}.
$$
For cusps this is HS Thm 1.6 [AM20 §9.1]. The residual statement is new here.

### Proposition 5.2 (Speh normalization; split §5, completed)

Let $\Pi=\mathrm{MW}(\tau,b)$ and $\lambda\in X(\tau)=X(\Pi)$.

**(i) Twist commutes with residues.** On the induced family $I(\tau^{\boxtimes b},s)$, multiplication by $\lambda(\det)$ is $\mathrm{Ind}((T^\tau_\lambda)^{\otimes b})$. Since $\lambda(\det\gamma)=1$, it commutes with the Eisenstein series, hence with meromorphic continuation and with the iterated residue at $s_0$ that realizes $\mathrm{MW}(\tau,b)$ [MW89].

**(ii) The cusp operator factors.** $T^\tau_\lambda=\bigotimes_v A_v(\lambda)$ exactly, by uniqueness of Whittaker models: both preserve the global Whittaker functional, which is nonzero on cusp forms.

**(iii) Descent to the quotient.** The local residue factors through the long intertwining operator $M(w_0,s_0)$, and $u(\tau_v,b)$ is its image. Moreover
$$
M(w_0,s)\circ\mathrm{Ind}(A_v^{\otimes b})=\mathrm{Ind}(w_0A_v^{\otimes b})\circ M(w_0,s),
$$
and $w_0$ permutes identical blocks. So $\mathrm{Ind}(A_v^{\otimes b})$ preserves the kernel and descends to $u(\tau_v,b)$.

**(iv) Normalization at unramified places.** There it fixes the spherical vector, so the restricted tensor product is defined and equals $T_\lambda$. $\square$

### Proposition 5.3 (inner normalization; status of $c(\lambda)$, G6)

Choose unitary local intertwiners $A_v(\lambda)$, normalized on spherical vectors almost everywhere. Then:

1. **Local cocycles.** $\lambda\mapsto A_v(\lambda)$ is projective, with cocycle $\beta_v\in Z^2(X_\Pi,\mathbf C^\times)$, and $\beta_v=1$ almost everywhere.
2. **Global triviality.** Because $T_\lambda=c(\lambda)\bigotimes_vA_v(\lambda)$ is genuine, $\prod_v[\beta_v]=1$ in $H^2(X_\Pi,\mathbf C^\times)$. This is a global reciprocity law for local cocycles, forced by the existence of the automorphic model.
3. **Ambiguity of $c$.** Given the local choices, $c$ is unique up to multiplication by a character of $X_\Pi$. The intrinsic multiplicity (Theorem 4.1) does not depend on it. The product formula $\mathrm{tr}\,U_\lambda=c(\lambda)\prod_v\mathrm{tr}(A_v(\lambda)|E_v)$ determines it once $c$ is known.
4. **Comparison.**
   - For split factors with Whittaker normalization, $\beta_v=1$ and $c=1$.
   - For nonsplit forms, no local recipe is known to fix this character. It is exactly Hiraga–Saito's undetermined constant [Li13 §6].
   - Determining $c$ from a rigid or Kaletha normalization would be a separate theorem, and **is not claimed**.

The finite models in check A3 show that the character matters. Changing the sign of one nonidentity $U_\lambda$ in the $2^{1+4}_+$ model moves the fixed line.

## 6. Extension: inner type A with arbitrary coupled centers

**Setting.** Let $H$ be connected reductive over $F$ with $H_{\rm ad}\simeq\prod_k\mathrm{Res}_{F_k/F}\mathrm{PGL}_{m_k}(D_k)$, the $D_k$ central division algebras over the $F_k$. Put:
- $M=\prod_k\mathrm{Res}_{F_k/F}\mathrm{GL}_{m_k}(D_k)$ and $R=Z(M)$, an induced torus;
- $J=H\times_{H_{\rm ad}}M$ and $Q_1=J/J^{\rm der}$;
- $\mathfrak G=M\times Q_1$ and $\nu(m,q)=\mathrm{Nrd}(m)\,p_M(q)^{-1}$.

**Structure.** The algebraic statements of [REVERSE-TYPE-A-CLOSURE §1](REVERSE-TYPE-A-CLOSURE.md#1-setting) hold verbatim with Nrd in place of det, since they can be checked over $\bar F$:
- $1\to R\to J\to H\to1$;
- $J\hookrightarrow\mathfrak G$ with $\mathfrak G^{\rm der}=M^{\rm der}\subseteq J$, and $\mathfrak G/J\simeq R$ via $\nu$;
- $H(F)\backslash H(\mathbf A)=J(F)R(\mathbf A)\backslash J(\mathbf A)$, by Hilbert 90 for $R$.

**The new feature.** At real places where some $D_k$ ramifies, $\nu$ need not be surjective on $F_v$-points. The reason is that the image of Nrd is positive there. Lemma 3.2 does not need surjectivity. The base stays compact, and its finite Ш-defect injects into $\text{Ш}^1(F,J)$.

**Theorem E.** For every irreducible unitary $\sigma'$ of $H(\mathbf A)^1$, write $\sigma=\sigma'\circ(J\to H)$. Then
$$
m^H_{\rm disc}(\sigma')=m^J_{\rm disc}(\sigma)=\sum_{[\Pi]}\dim\mathrm{Hom}_{J(\mathbf A)^1}(\sigma,\Pi)^{X_\Pi}.
$$
Here:
- $\Pi=(\boxtimes_k\Pi_k)\boxtimes\omega$ runs over the discrete spectrum of $\mathfrak G$. The $\Pi_k$ are discrete for $\mathrm{GL}_{m_k}(D_k)(\mathbf A_{F_k})$ by [BR10], and $\omega$ is a Hecke character of $Q_1$.
- The sum is over orbits under $\lambda\circ\nu$ on $\mathfrak G(\mathbf A)^1$, for $\lambda\in\widehat B$ interpreted as a character of the image quotient, not necessarily a character of the full idèle-class torus $R(F)\backslash R(\mathbf A)$. The finite rational image defect must be retained.
- $X_\Pi=\{\lambda\in\widehat B:\Pi_k\otimes(\widetilde\lambda_k\circ\mathrm{Nrd})\simeq\Pi_k\ \forall k,\ \widetilde\lambda_{Q_1}=1\}$, using the extension and factorization in §6.1.
- The cuspidal (respectively residual) multiplicity is the sum over $\Pi$ with all $\Pi_k$ cuspidal (respectively at least one residual).
- If all $D_k$ are commutative, every summand is $0$ or $1$ and Proposition 5.1 applies. If some $D_k$ is noncommutative, Proposition 5.3 applies.

*Proof.*
- $m^H=m^J$ on $R(\mathbf A)^1$-invariant spectra for the norm-one convention; the exact quotient and measure factors are §6.1.
- $\mathfrak G$ has multiplicity one and strong multiplicity one: products of [BR10] and Hecke characters.
- Apply Theorems 3.6 and 4.1. In Lemma 4.3, use the Casimirs of all derived simple factors at all archimedean places. Every proper continuous datum of $\mathfrak G$ is proper in some factor $M_k$.
- Extend the actual twist to the ambient full adelic group using the norm-one splitting as in §6.1. Its factor restrictions give the displayed $X_\Pi$ formula, with the torus factor necessarily fixed. $\square$

**Relation to REVERSE-TYPE-A-CLOSURE.** On split, cuspidal data, Theorem E with Proposition 5.1 is that note's (A1)–(A3), including the absence of a fixed central character. The exhaustion there uses LS 5.2.2 and global genericity of cusps. Here exhaustion is spectral, so the residual spectrum and inner forms (where genericity fails) are included.

### 6.1 Publication clarification: norm-one quotients and actual twists

For any connected reductive group \(L\), let \(\mathfrak a_L=\operatorname{Hom}(X_F^*(L),\mathbf R)\) and take the usual logarithm of the rational-character norms \(H_L:L(\mathbf A)\to\mathfrak a_L\). For an exact sequence of connected reductive groups with central kernel or a torus quotient by a subgroup containing the derived group, the rational character sequence is exact after tensoring with \(\mathbf Q\). This follows by reducing to the abelianizations and using exactness of taking invariants of a finite Galois group on rational character lattices. Dualizing gives the corresponding exact real norm spaces. The positive connected split part of the center realizes every element of \(\mathfrak a_L\), because its character lattice maps to that of the abelianization with finite cokernel. Thus:

* For \(J\subseteq\mathfrak G\), \(J(\mathbf A)^1=J(\mathbf A)\cap\mathfrak G(\mathbf A)^1\) with the intrinsic norm-one convention. If a quotient point \(q(g)\) has norm one, \(H_{\mathfrak G}(g)\) comes from \(\mathfrak a_J\): multiply \(g\) by a suitable positive central element of \(J\) to remove that norm. This proves the equality used in Lemma 3.2.
* For \(1\to R\to J\to H\to1\) in Theorem E, Hilbert 90 for the induced torus \(R\) gives surjectivity on rational and adelic points. At almost every finite place integral surjectivity follows from the integral torus torsor and Lang's theorem. Given any lift of a norm-one adelic point of \(H\), its norm vector lies in the image of \(\mathfrak a_R\). Adjust the lift by a positive central element of \(R(\mathbf A)\). Hence \(J(\mathbf A)^1\to H(\mathbf A)^1\) is onto, with kernel \(R(\mathbf A)^1\). Disintegration over the compact quotient \(R(F)\backslash R(\mathbf A)^1\), normalized to mass one, identifies the Hilbert space of \(H\) with the invariant part of \(J\), preserving discrete and cuspidal decomposition and multiplicities. In particular the relevant Hom is on the norm-one subgroup, where both representations are defined.
* Extend a character \(\lambda\in\widehat B\), viewed on \(\mathfrak G(\mathbf A)^1\) via the quotient, by the identity on the usual positive real split central complement \(A_{\mathfrak G}\) of that subgroup. Extend \(\Pi\) in the same manner. Because \(\mathfrak G(F)\subset\mathfrak G(\mathbf A)^1\), this is an actual automorphic character \(\widetilde\lambda\) of the ambient group, and it factors into characters on the product \(M\times Q_1\). On each GL division factor its local character is a reduced-norm character; the Hasse–Schilling–Maass positivity and weak-approximation argument of Lemma 3.2(d) identifies it with a Hecke character \(\widetilde\lambda_k\) on the full idèle class group of \(F_k\). Its torus character is \(\widetilde\lambda_{Q_1}\). The criterion in Theorem E follows by taking the separate self-twists of the actual product automorphic datum. This does **not** require every \(\lambda\) to descend to a global character on \(R(F)\backslash R(\mathbf A)\); the possible finite defect of the rational norm image in §3.2 is retained in \(\widehat B\).

Since the positive split center acts by a fixed character on each actual \(\Pi\), passing from its abstract local tensor restriction to \(J(\mathbf A)^1\) introduces no new multiplicity from a choice of archimedean positive central extension. In Lemma 4.4(c) take a real formally symmetric quadratic Casimir (for a complex place one uses the sum of the conjugate Casimirs); its scalar on a unitary irreducible is real. The integration-by-parts step then uses its formal adjoint on the indicated test domain. These clarifications are part of the general theorem, not an additional arithmetic hypothesis.

## 7. Not claimed

- Any statement about Galois or arithmetic parameters, projective lifting, ghost tests, or enhancement equivalence. These are Neon's lane.
- The continuous spectrum of $H$, or multiplicities of continuous fibres.
- A determination of $c(\lambda)$ for nonsplit inner forms.
- A Full or Lean meter for SLₙ, inner SLₙ, or the final assembly row.
- Any Lean or other formal verification.

## 8. Checks (`checks/check_sln_discrete_referee.py`)

All checks pass.

**A. Finite-group models of Theorem 3.6.** The ambient groups have rational character tables: $D_4$, $S_3\times C_2$, $2^{1+4}_+$.
- (A1) The Fourier projector identity was verified in 50 models with random "rational" subgroups $\Gamma$.
- (A2) The orbit and matrix formula, computed with the actual multiplication operators on actual realizations, was verified in the 30 multiplicity-free models.
- (A3) There are explicit non-scalar self-twist actions:
  - $D_4$: $\dim V_\Pi[\sigma]=2$, traces $[2,0]$;
  - $2^{1+4}_+$: $\dim V_\Pi[\sigma]=4$, traces $[4,0,0,0]$.

**B. Casimir (Lemma 4.2).** The quadratic term $-\sum n_i(t_i-\bar t)^2$, with place weights, is verified exactly, together with its definiteness on relative directions, for 400 random Levi partitions and real, complex and quaternionic places.

**C. Small checks.** The Pauli projector has trace 1, not 4. Real signs are surjective (weak approximation) for the reduced-norm base.

These are finite consequences only. They do not replace the analytic proofs above.

## 9. References

- [ABPS] Aubert, Baum, Plymen, Solleveld, *The local Langlands correspondence for inner forms of SL(n)*, Res. Math. Sci. 3 (2016). [arXiv:1305.2638](https://arxiv.org/abs/1305.2638)
- [AM20] U. K. Anandavardhanan, N. Matringe, *Distinction inside L-packets of SL(n)*, §9. [arXiv:2010.05678](https://arxiv.org/abs/2010.05678)
- [Art05] J. Arthur, *An introduction to the trace formula*, Clay Math. Proc. 4 (2005), Thm 7.2. [PDF](https://www.claymath.org/wp-content/uploads/2022/03/cmip04c.pdf)
- [Bad08] A. I. Badulescu, *Global Jacquet–Langlands correspondence…*, with an appendix by N. Grbac, Invent. Math. 172 (2008). [arXiv:0704.2920](https://arxiv.org/abs/0704.2920)
- [Bla94] D. Blasius, *On multiplicities for SL(n)*, Israel J. Math. 88 (1994).
- [BR10] A. I. Badulescu, D. Renard, *Unitary dual of GL(n) at archimedean places and global Jacquet–Langlands correspondence*, Compos. Math. 146 (2010), Thm 18.1, Prop 18.2. [arXiv:0905.4143](https://arxiv.org/abs/0905.4143)
- [CL13] K. F. Chao, W.-W. Li, *Dual R-groups of the inner forms of SL(N)*, §§3, 5. [arXiv:1211.3039](https://arxiv.org/abs/1211.3039)
- [HS12] K. Hiraga, H. Saito, *On L-packets for inner forms of SLₙ*, Mem. AMS 215 (2012), no. 1013. [AMS](https://bookstore.ams.org/memo-215-1013)
- [Li13] W.-W. Li, *Some remarks on the automorphic spectrum of the inner forms of SL(N)*, RIMS Kôkyûroku 1871 (2013), §6. [PDF](https://www.kurims.kyoto-u.ac.jp/~kyodo/kokyuroku/contents/pdf/1871-08.pdf)
- [LL79] J.-P. Labesse, R. P. Langlands, *L-indistinguishability for SL(2)*, Canad. J. Math. 31 (1979).
- [LS18] J.-P. Labesse, J. Schwermer, *Central morphisms and cuspidal automorphic representations*. [arXiv:1812.03033](https://arxiv.org/abs/1812.03033)
- [MW89] C. Mœglin, J.-L. Waldspurger, *Le spectre résiduel de GL(n)*, Ann. Sci. ÉNS 22 (1989).
- [Tad92] M. Tadić, *Notes on representations of non-Archimedean SL(n)*, Pacific J. Math. 152 (1992), Thm 1.2.
- Hasse–Schilling–Maass norm theorem; Borel–Serre finiteness of Ш¹; Mackey's Borel-section lemma.
