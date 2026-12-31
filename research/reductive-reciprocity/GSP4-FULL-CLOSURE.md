# Split GSp₄: full arithmetic closure dossier and minimal remaining gates

*Status: review-branch conditional mathematical closure of the decorated arithmetic correspondence for split $\mathrm{GSp}_4$, for all number fields $F$, all coefficient primes $\ell$, all $\iota:\overline{\mathbf Q}_\ell\xrightarrow{\sim}\mathbf C$, all multipliers (square and nonsquare, even and odd weight), and both $L$-algebraic and $C$-algebraic normalizations. Conditional on (i) the classical reading of the pinned `constantterm/gln` statements at [9924a35](https://github.com/constantterm/gln/tree/9924a353b78b2920c20fdf585ae0e302d6206451), (ii) the established local and automorphic theorems of §13, and (iii) the explicitly audited stabilization input in Gee–Taïbi [GT19, p. 472] (Gate G1 of §11).*

*Scope and contract discipline:*
- *This dossier extends—and does not alter—the earlier scoped papers [split-gsp4-discrete-geometric-packets.md](split-gsp4-discrete-geometric-packets.md), [split-gsp4-cap-kummer.md](split-gsp4-cap-kummer.md), [gsp4-soudry-principal.md](gsp4-soudry-principal.md), [hps-kummer-fibre.md](hps-kummer-fibre.md), [gsp4-soudry-extension-fibre.md](gsp4-soudry-extension-fibre.md), [SOUDRY-EXTENSION-FIBRE-ADDENDUM.md](SOUDRY-EXTENSION-FIBRE-ADDENDUM.md), and [SOUDRY-CYCLOTOMIC-ADDENDUM.md](SOUDRY-CYCLOTOMIC-ADDENDUM.md).*
- *It closes all missing algebraic/nongeneric/discrete and induced cases over arbitrary number fields $F$ (removing the totally-real, finite-order-twist, and weight-one restrictions on SK and HPS; integrating all complex places; incorporating all non-elliptic Arthur types, continuous-spectrum fibres, and arbitrary parabolic constituents; proving the nonsemisimple `own` packet attachment $\Pi_\rho^{\mathrm{own}}$ for every geometric $\rho$; and integrating $C$-algebraic normalization via the internal twist $T_{1/2}$ and Buzzard–Gee's $C$-group ${}^C\mathrm{GSp}_4$).*
- *No Selmer vanishing is assumed. For CAP data, the always-available decorated semisimple support and actual global Arthur packet are strictly separated from the nonsemisimple geometric realization problem (which is unconditionally solved over every number field for SK, HPS, and principal, and governed by an exact Poitou–Tate rank test for Soudry).*
- *Because Gee–Taïbi's global discrete multiplicity formula [GT19, Thm. 7.4.1] explicitly depends on Arthur's twisted-stabilization inputs ([GT19, p. 472], Gate G1), and because [COMPLETION-CRITERIA.md](COMPLETION-CRITERIA.md) flags unverified stabilization as an open gate rather than an invisible black box, this review dossier does not flip the root completion meter `#`. Section 11 separates what is completely independent of G1 from the exact minimal residue of G1 and states a concrete strategy to close every remaining gate (G1–G4).*
- *No end-to-end Lean proof is claimed; §11.4 specifies the downstream Lean interface extending the existing checked pieces (`ReductiveReciprocity.lean`, `PERIOD_TRANSPORT.md`, `HPSKummer.lean`, `SoudryResidue.lean`).*

---

## 0. Verdict

For the decorated arithmetic formulation of §1, the entire split $\mathrm{GSp}_4$ correspondence over an arbitrary number field $F$ reduces to:
1. the pinned `constantterm/gln` package at `9924a35`, through its reciprocity, exterior/symmetric-square sign (`Gq.Signs.squares`), local Weil–Deligne (`Place.IsCompatible`, `Gq.Local`), nonsemisimple (`Gs.Automorphy`), Flath, and multiplicity-one clauses (§2);
2. published unconditional local and global theorems: Gan–Takeda LLC and global generic lifting [GT11], Sally–Tadić / Roberts–Schmidt non-archimedean classification [ST93, RS07], Langlands–Shelstad real LLC [Lan73, She82, She08], Mœglin–Renard complex Arthur packets [MR18], Langlands constituent and spectral decomposition theorems [Lan76, Lan79, MW95], Kim's residual spectrum [Kim95], Schmidt's CAP calculations [Sch05, Sch18], Gan's Saito–Kurokawa space [Gan08], Hundley–Sayag rank-one descent [HS16], and Kummer/Bloch–Kato/Poitou–Tate/Soulé theory (§13);
3. Gee–Taïbi's discrete Arthur multiplicity formula [GT19, Thm. 7.4.1 & Rem. 6.1.8] with its published stabilization qualification [GT19, p. 472] (Gate G1 of §11).

**No new conjectural transfer, no field-signature restriction, no regularity or square-multiplier restriction, and no Selmer vanishing assumption is used.**

The target consists of four interlocking theorems:
- **(A) Semisimple core & decorated packets.** Exhaustive 7-class classification of all semisimple geometric $\mathrm{GSp}_4$-parameters $\mathrm{Par}^{ss}(\mathrm{GSp}_4)$, exact arithmetic eligibility for every elliptic and non-elliptic Arthur type, injectivity of Arthur evaluation $\Psi^{\mathrm{alg}}(\mathrm{GSp}_4)\hookrightarrow\mathrm{Par}^{ss}(\mathrm{GSp}_4)$, two-way packet correspondence with exact local enhancement selection and global occurrence, and full all-place WD (including $v\mid\ell$ and nonsquare multipliers) and archimedean (labeled Hodge–Tate + multi-weight real conjugation) compatibility.
- **(B) All automorphic constituents and all nonsemisimple parameters.** Retraction $\mathrm{AR}^L(\mathrm{GSp}_4)\to\mathrm{Par}^{ss}(\mathrm{GSp}_4)$ on every irreducible $L$-algebraic automorphic representation (cuspidal, residual, continuous, or non-$L^2$ parabolic constituent), complete description of constituent fibres (including exact non-occurrence of disallowed Yoshida, all nonempty wrong-parity SK, and $\xi_v\ne1$ wrong-parity HPS candidates), and a canonical nonempty finite automorphic packet attachment $\rho\mapsto\Pi_\rho^{\mathrm{own}}$ for **every** nonsemisimple geometric $\rho\in\mathrm{Par}(\mathrm{GSp}_4)$ with its exact finite-WD equivalence relation.
- **(C) Full $L^2$ spectrum (discrete and continuous), Arthur data, and multiplicities.** Complete decomposition of $L^2_{\mathrm{disc}}$ into the six elliptic Arthur types with exact separation into $L^2_{\mathrm{cusp}}$ and $L^2_{\mathrm{res}}$ over arbitrary number fields (including the empty discrete SK packet criterion when $D(\tau_0)=\varnothing$ and $\varepsilon(1/2,\tau_0)=-1$), and complete decomposition of $L^2_{\mathrm{cont}}$ across all three proper Levis (including the exact reducibility of Klingen cuspidal and degenerate Klingen fibres).
- **(D) $C$-algebraic normalization.** Exact internal bijection $T_{1/2}:\mathrm{AR}^C(\mathrm{GSp}_4)\xrightarrow{\sim}\mathrm{AR}^L(\mathrm{GSp}_4)$ via $|\operatorname{sim}|^{1/2}$ and identification of Buzzard–Gee's $C$-group ${}^C\mathrm{GSp}_4\xrightarrow{\sim}\mathrm{GSp}_4(\mathbf C)\times\mathbf C^\times$, transferring (A)–(C) verbatim to all $C$-algebraic representations.

**Separate strengthening (outside the decorated bijection, §9).** Realizing the exact ordinary finite WD pairs of an individual non-base CAP member (or arbitrary non-isobaric constituent) by a **nonsemisimple** geometric $\mathrm{GSp}_4$-representation is analyzed separately:
- **Unconditionally solvable** over every number field $F$ and every prime $\ell$ for all occurring SK members, all occurring HPS members, all principal members, and all scalar principal-support Steinberg/Klingen/Siegel cuts (IVa, IVb, IVc);
- Governed for **Soudry** by the exact Poitou–Tate rank criterion $\operatorname{rank}(L)-\operatorname{rank}(L_{\widehat v})\le1$ on $H_f^1(E,\alpha^{-1})$ (no Selmer vanishing assumed), with unconditional positive ranges (no split negatives; finite-image $\alpha$; regular CM with Newton–Thorne and cyclotomic descent).

**Six false formulations, with minimal proved counterexamples (§10).**

| False formulation | Minimal counterexample |
|---|---|
| (F1) Naive bijection between semisimple parameters and individual automorphic representations | Paired $11.\mathrm{a}3\otimes\sigma$ vs $11.\mathrm{a}3\oplus 11.\mathrm{a}3\otimes\chi_{-23}$ ($2^2=4$ vs $2^{2-1}=2$ cusps); induced constituent fibres |
| (F2) Bijection with all nonsemisimple geometric parameters | Uncountable fibres with identical finite WD: 3-dim HPS fibre over $\mathbf Q_{19}$ (D5), $(d-2+2s)$-dim Soudry fibre, $(r_1+r_2)$-dim principal Soulé extensions |
| (F3) Every semisimple parameter occurs in $L^2$, or every algebraic Arthur parameter has a nonempty discrete packet | D1: $\varepsilon^2\oplus\varepsilon\oplus\varepsilon^{-1}\oplus\varepsilon^{-2}$ ($\mu=1$, outside $L^2$); **D2:** explicit unconditional SK parameter over $\mathbf Q(\sqrt{-15})$ ($p=241$, $a_\infty=3$) with $D(\tau_0)=\varnothing$ and $\varepsilon(1/2,\tau_0)=-1$, giving **zero** discrete members |
| (F4) Inferring the symplectic form from spin self-duality and $\omega_\Pi=\chi^2$ without fixing the multiplier | D4: $D_{10}$ over $\mathbf Q(\sqrt5)$ (multiplier $1$ vs $\eta_{E/F}$); $U_1\oplus(U_1\otimes\chi_5)$ with multiplier $\mathbf Q_\ell(-1)$ (Yoshida, even parity) vs $\chi_5(-1)$ (Klingen, all $2^{|D'|}$ subsets in $L^2_{\mathrm{cont}}$) |
| (F5) Using $L$-algebraicity alone without $C$-algebraicity / ${}^C\mathrm{GSp}_4$ | D6: $\mathbf 1_{\mathrm{GSp}_4}$ and real-field SK/HPS/weight-$(k,k)$ Siegel modular forms are $C$-algebraic, not $L$-algebraic; over totally imaginary fields, $L$-algebraic SK/HPS/principal also exist |
| (F6) Expecting finite Kummer/Selmer corrections or $\ell$-adic Hodge–Tate/conjugation data to see negative archimedean Arthur labels | D3 / §9.5: replacing $P_\infty$ by $I_1$ (or $P_{\mathbf C}$ by $u\oplus u^{-1}$) preserves $\{p_i\}$, $\{q_i\}$ and infinitesimal character; finite monodromy cannot change infinity |

---

## 1. Root datum, categories, normalizations, and the Main Theorem

### 1.1 Group, root datum, and normalizations

Let $F$ be an arbitrary number field with signature $(r_1,r_2)$, adèles $\mathbf A_F$, idèle class group $C_F=F^\times\backslash\mathbf A_F^\times$, absolute Galois group $\Gamma_F=\operatorname{Gal}(\overline F/F)$, a rational prime $\ell$, and an isomorphism $\iota:\overline{\mathbf Q}_\ell\xrightarrow{\sim}\mathbf C$. Write $\nu_F=|\cdot|_{\mathbf A_F}$ and $\nu_v=|\cdot|_v$. Use geometric Frobenius $\Phi_v$, Artin reciprocity sending uniformizers to geometric Frobenius, cyclotomic character $\varepsilon_\ell$ with $\varepsilon_\ell(\Phi_v)=q_v^{-1}$ ($v\nmid\ell$) and $\mathrm{WD}_v(\overline{\mathbf Q}_\ell(j))=\nu_v^j$ at every finite $v$ (including $v\mid\ell$ via $D_{\mathrm{pst}}$), ordinary local Langlands normalization, and normalized parabolic induction. Fix a local Langlands datum $(a,\varepsilon_0,\mathrm{rec})$ for $\mathrm{GL}_n$ by the pinned `LLC` clause (§2).

Let $G=\mathrm{GSp}_{4/F}$ be the split general symplectic group of rank $3$ defined by the skew form $J=\operatorname{antidiag}(1,1,-1,-1)$, with split diagonal torus
$$
T=\bigl\{\operatorname{diag}(t_1,t_2,ct_2^{-1},ct_1^{-1}):t_1,t_2,c\in\mathbf G_m\bigr\},
$$
center $Z(G)=\{zI_4\}\simeq\mathbf G_m$, simply connected derived group $G_{\mathrm{der}}=G_{\mathrm{sc}}=\mathrm{Sp}_4$, adjoint group $G_{\mathrm{ad}}=\mathrm{PGSp}_4\simeq\mathrm{SO}_5$, and similitude $\operatorname{sim}:G\to\mathbf G_m$ ($\operatorname{sim}(zI_4)=z^2$).

In the basis $e_1,e_2,e_0$ of $X^*(T)$ given by $e_1(t)=t_1$, $e_2(t)=t_2$, $e_0(t)=c=\operatorname{sim}(t)$, with dual basis $f_1,f_2,f_0$ of $X_*(T)=X^*(\widehat T)$:
- The positive roots of $(G,B,T)$ are $\alpha_1=e_1-e_2$ (short), $\alpha_2=2e_2-e_0$ (long), $\alpha_1+\alpha_2=e_1+e_2-e_0$ (short), and $2\alpha_1+\alpha_2=2e_1-e_0$ (long).
- The corresponding positive coroots (roots of $\widehat G=\mathrm{GSpin}_5\simeq\mathrm{GSp}_4(\mathbf C)$) are $\alpha_1^\vee=f_1-f_2$, $\alpha_2^\vee=f_2$, $(\alpha_1+\alpha_2)^\vee=f_1+f_2$, and $(2\alpha_1+\alpha_2)^\vee=f_1$.
- Half the sum of positive roots is
$$
\rho_G=2e_1+e_2-\frac{3}{2}e_0\notin X^*(T),\qquad
\rho_G+\frac{1}{2}e_0=2e_1+e_2-e_0\in X^*(T).
\tag{1.1}
$$
- The defining four-dimensional **spin representation** $\mathrm{spin}:\widehat G\hookrightarrow\mathrm{GL}_4(\mathbf C)$ has weights
$$
f_0,\quad f_0+f_2,\quad f_0+f_1,\quad f_0+f_1+f_2\in X_*(T)=X^*(\widehat T),
\tag{1.2}
$$
which generate all of $X_*(T)$ over $\mathbf Z$. The dual similitude character is $\operatorname{sim}=2f_0+f_1+f_2$, which equals the central cocharacter $Z(G)\hookrightarrow T$. The pairings $\langle\rho_G,\mu\rangle$ on the four spin weights are $-\tfrac32,-\tfrac12,\tfrac12,\tfrac32$, while $\langle\rho_G,\operatorname{sim}\rangle=0$.
- The five-dimensional standard representation $\mathrm{std}_5:\widehat G\to\mathrm{SO}_5(\mathbf C)$ sits in $\Lambda^2(\mathrm{spin})\otimes\operatorname{sim}^{-1}=\mathbf1\oplus\mathrm{std}_5$.

### 1.2 Galois side: the groupoid of geometric $\mathrm{GSp}_4$-parameters

- **The groupoid $\mathcal G(\mathrm{GSp}_4)$.** Objects are continuous geometric homomorphisms $\rho:\Gamma_F\to\mathrm{GSp}_4(\overline{\mathbf Q}_\ell)$ (unramified outside a finite set of finite places and de Rham at every place above $\ell$; equivalently, four-dimensional geometric $\overline{\mathbf Q}_\ell$-representations $(V,B,\mu_\ell)$ equipped with a perfect equivariant alternating form $B:V\otimes V\to M$ valued in the geometric line $M$ of $\mu_\ell=\operatorname{sim}\circ\rho$). Morphisms are conjugating elements of $\mathrm{GSp}_4(\overline{\mathbf Q}_\ell)$ fixing the multiplier character $\mu_\ell$ (equivalently equivariant similitudes, or over $\overline{\mathbf Q}_\ell$ equivariant isometries fixing $M$, since scalars rescale any constant similitude factor).
- **Isomorphism classes.** $\mathrm{Par}(\mathrm{GSp}_4)=\pi_0\mathcal G(\mathrm{GSp}_4)$, and $\mathrm{Par}^{ss}(\mathrm{GSp}_4)$ is the subset of semisimple classes. Every $\rho\in\mathrm{Par}(\mathrm{GSp}_4)$ has a well-defined semisimplification $\rho^{ss}\in\mathrm{Par}^{ss}(\mathrm{GSp}_4)$ (Lemma 3.2).
- **Centralizer modulo scalars.** For $\rho=(V,B,\mu_\ell)\in\mathrm{Par}^{ss}(\mathrm{GSp}_4)$, set
$$
C(V,B)=Z_{\mathrm{GSp}(V,B)}(\rho(\Gamma_F))/Z(\mathrm{GSp}(V,B))
      =Z_{\mathrm{Sp}(V,B)}(\rho(\Gamma_F))/\Delta\mu_2.
$$
- **Local data.** At every finite place $v$ (including $v\mid\ell$), $\mathrm{WD}_v(\rho)$ carries the transported alternating form $B_{D,v}$ with multiplier $\mathrm{WD}_v(\mu_\ell)$, which survives Frobenius semisimplification to give a $\mathrm{GSp}_4(\mathbf C)$-conjugacy class $\phi_{\rho,v}:=\iota\,\mathrm{WD}_v(\rho)^{F\text{-ss}}$ (Lemma 3.3). At every archimedean embedding $\tau$, $\rho$ supplies labeled Hodge–Tate weight multisets and (for real $\tau$) the $\mathrm{GSp}_4(\overline{\mathbf Q}_\ell)$-conjugacy class of $\rho(c_\tau)$ (with $\mu_\ell(c_\tau)=\pm1$).
- **Seven structural classes of $\mathrm{Par}^{ss}(\mathrm{GSp}_4)$.** Write $U^\dagger=U^\vee\otimes M$. By Lemma 3.2, every $(V,B,\mu_\ell)\in\mathrm{Par}^{ss}(\mathrm{GSp}_4)$ belongs to exactly one of seven disjoint structural classes:

| Class | Decomposition of $V$ into irreducibles | Pairing structure & condition | $C(V,B)$ | Minimal dual Levi $\widehat M$ |
|---|---|---|---|---|
| **I ($4_{\mathrm{alt}}$)** | $V$ irreducible, $\dim 4$ | $V\simeq V^\dagger$ alternating | $1$ (discrete) | $\widehat G$ |
| **II ($2_{\mathrm{alt}}+2'_{\mathrm{alt}}$)** | $V_1\oplus V_2$, $V_1\not\simeq V_2$, $\dim 2$ | $\det V_1=\det V_2=\mu_\ell$ | $C_2$ (discrete) | $\widehat G$ |
| **III ($2_{\mathrm{alt}}\oplus2_{\mathrm{alt}}$)** | $U\oplus U$, $U$ irred. $\dim 2$ | $\det U=\mu_\ell$ | $\mathrm O_2/\mu_2\simeq\mathbf G_m\rtimes C_2$ | $\widehat M_K$ |
| **IVa ($2+2^\dagger$)** | $U\oplus U^\dagger$, $U\not\simeq U^\dagger$, $\dim 2$ | $\chi_{1,\ell}=\mu_\ell/\det U\ne1$, $U^\dagger=U\otimes\chi_{1,\ell}$ | $\mathbf G_m$ | $\widehat M_K$ |
| **IVb ($2_{\mathrm{sym}}\oplus2_{\mathrm{sym}}$)** | $U\oplus U$, $U$ irred. $\dim 2$ | $U\otimes\xi_\ell\simeq U$, $\det U=\mu_\ell\xi_\ell$ ($\xi_\ell\ne1$ quad.) | $\mathrm{PGL}_2$ | $\widehat M_K$ |
| **V ($2_{\mathrm{alt}}+1+1^\dagger$)** | $R\oplus\chi_{0,\ell}\oplus\mu_\ell\chi_{0,\ell}^{-1}$ | $R$ irred. $\dim 2$, $\det R=\mu_\ell$ | $\mathbf G_m$ (or $\mathrm{SL}_2$ if $\chi_{0,\ell}^2=\mu_\ell$) | $\widehat M_S$ |
| **VI ($1_a+1_a^\dagger+1_b+1_b^\dagger$)** | Four characters $\chi_0,\chi_0\chi_2,\chi_0\chi_1,\chi_0\chi_1\chi_2$ | $\mu_\ell=\chi_0^2\chi_1\chi_2$ | Connected (torus / $\mathrm{GL}_2$ / $\mathrm{PGL}_2$ / $\mathrm{PSp}_4$) | $\widehat M_B$ |

- **Exact arithmetic Arthur eligibility predicate on $\mathrm{Par}^{ss}(\mathrm{GSp}_4)$.** Each irreducible block $W$ of a geometric representation has an integral purity weight $w(W)\in\mathbf Z$ (by `Field.GeometricRepresentations` and `Place.IsCompatible.pure`). A class $\rho=(V,B,\mu_\ell)\in\mathrm{Par}^{ss}(\mathrm{GSp}_4)$ is **Arthur-eligible** of **weight $w\in\mathbf Z$** (with $w_\mu=2w$ forced in every Arthur type!) precisely when it satisfies one of the mutually exclusive arithmetic conditions below (Lemma 3.5):
  - **Elliptic Arthur types (six types):**
    - **(a) General:** Class I; $w=w(V)$.
    - **(b) Yoshida:** Class II; $w=w(V_1)=w(V_2)$.
    - **(c) Soudry:** Class IVa with $V=U\oplus U(-1)$ (up to ordering, $w(U)=w-1$, $w(U(-1))=w+1$), $\mu_\ell=\lambda_\ell(-1)$, $\det U=\lambda_\ell\xi_\ell$, and $U\otimes\xi_\ell\simeq U$ for a nontrivial quadratic character $\xi_\ell$ (equivalently $U=\operatorname{Ind}_E^F\theta_\ell$ with $\theta_\ell^c\ne\theta_\ell$, $\theta_\ell|_{C_F}=\lambda_\ell$).
    - **(d) Saito–Kurokawa (SK):** Class V with $V=R\oplus\eta_\ell\oplus\eta_\ell(-1)$, $w(R)=w$, $w(\eta_\ell)=w-1$, $\mu_\ell=\eta_\ell^2(-1)=\det R$.
    - **(e) Howe–Piatetski–Shapiro (HPS):** Class VI with $V=\eta_{1,\ell}\oplus\eta_{1,\ell}(-1)\oplus\eta_{2,\ell}\oplus\eta_{2,\ell}(-1)$, $\eta_{2,\ell}=\xi_\ell\eta_{1,\ell}$ ($\xi_\ell\ne1$ quadratic), $w(\eta_{1,\ell})=w-1$, $\mu_\ell=\eta_{1,\ell}^2(-1)$.
    - **(f) Principal:** Class VI with $V=A_\ell\oplus A_\ell(-1)\oplus A_\ell(-2)\oplus A_\ell(-3)$, $w(A_\ell)=w-3$, $\mu_\ell=A_\ell^2(-3)$.
  - **Non-elliptic Arthur types (five types):**
    - **(n1) Tempered Klingen (repeated alternating):** Class III ($w=w(U)$).
    - **(n2) Tempered Klingen (dual or symmetric):** Class IVa with $w(U)=w(U^\dagger)=w$, or Class IVb ($w=w(U)$).
    - **(n3) Tempered Siegel / Tempered Borel:** Class V with $w(R)=w(\chi_{0,\ell})=w(\mu_\ell\chi_{0,\ell}^{-1})=w$, or Class VI with all four characters of weight $w$.
    - **(n4) Degenerate Siegel:** Class VI with $V=\chi_{0,\ell}\oplus(\chi_{0,\ell}\lambda_\ell)\oplus(\chi_{0,\ell}\lambda_\ell)(-1)\oplus\chi_{0,\ell}\lambda_\ell^2(-1)$, $w(\chi_{0,\ell})=w$, $w(\lambda_\ell)=-1$ (unitary $\lambda_\ell^{\circ}$), $\mu_\ell=\chi_{0,\ell}^2\lambda_\ell^2(-1)$ — evaluated weights $\{w-1,w,w,w+1\}$.
    - **(n5) Degenerate Klingen:** Class VI with $V=\eta_\ell\oplus\eta_\ell(-1)\oplus(\chi_{1,\ell}\eta_\ell)\oplus(\chi_{1,\ell}\eta_\ell)(-1)$, $w(\eta_\ell)=w-1$, $w(\chi_{1,\ell})=0$, $\mu_\ell=\chi_{1,\ell}\eta_\ell^2(-1)$ for **any** unitary-weight geometric character $\chi_{1,\ell}$ (trivial, quadratic, or non-quadratic!) — evaluated weights $\{w-1,w-1,w+1,w+1\}$. Note that when $\chi_{1,\ell}\ne1$ is quadratic, $\mu_\ell=\chi_{1,\ell}\eta_\ell^2(-1)\ne\eta_\ell^2(-1)$ is **nonsquare**, separating (n5) cleanly from HPS (e).
  - **Non-Arthur (non-unitary induced):** Every remaining element of $\mathrm{Par}^{ss}(\mathrm{GSp}_4)$ (Classes IVa, V, VI whose weights are not centered Arthur strings, e.g. $w_\mu$ odd over a totally imaginary field, or $w(U^\dagger)-w(U)\notin\{0,\pm2\}$, or $\chi_1\ne\xi\varepsilon^{\pm1}$ for a nontrivial quadratic self-twist $\xi$ of $U$; in particular Klingen data with $\chi_1=\varepsilon^{\pm1}$ are non-Arthur).

### 1.3 Automorphic side

- **Automorphic representations.** $\mathrm{AR}(\mathrm{GSp}_4)$ is the set of isomorphism classes of irreducible $(\mathfrak g_\infty,K_\infty)\times\mathrm{GSp}_4(\mathbf A_{F,f})$-subquotients of the space $\mathcal A(\mathrm{GSp}_4)$ of automorphic forms on $\mathrm{GSp}_4(F)\backslash\mathrm{GSp}_4(\mathbf A_F)$.
- **Local parameters.** At every finite place $v$, Gan–Takeda's local Langlands correspondence [GT11, Main Theorem] assigns to every irreducible admissible representation $\pi_v$ of $\mathrm{GSp}_4(F_v)$ its $\mathrm{GSp}_4(\mathbf C)$-conjugacy class of Frobenius-semisimple $L$-parameters $\phi_{\pi_v}:W_{F_v}\times\mathrm{SL}_2(\mathbf C)\to\mathrm{GSp}_4(\mathbf C)$ (equivalently ordinary WD pair $\mathcal D(\phi_{\pi_v})$ via $r(u)=\phi(u,\operatorname{diag}(|u|^{1/2},|u|^{-1/2}))$, $N=d\phi(E_{12})$, satisfying $r(u)Nr(u)^{-1}=|u|N$). At every archimedean place $\tau$, the Langlands–Shelstad correspondence assigns $\phi_{\pi_\tau}:W_{F_\tau}\to\mathrm{GSp}_4(\mathbf C)$, with Hodge types $(p_{\tau,i},q_{\tau,i})$ defined by $\mathrm{spin}\circ\phi_{\pi_\tau}|_{\mathbf C^\times}=\bigoplus_i z^{-p_{\tau,i}}\bar z^{-q_{\tau,i}}$.
- **Algebraicity [BG14, Defs. 3.1.1–3.1.2].** Since the four spin weights (1.2) span $X_*(T)$ and pair with $\rho_G$ to $\pm\tfrac12,\pm\tfrac32$:
  - $\pi\in\mathrm{AR}(\mathrm{GSp}_4)$ is **$L$-algebraic** ($\pi\in\mathrm{AR}^L(\mathrm{GSp}_4)$) iff $(p_{\tau,i},q_{\tau,i})\in\mathbf Z^2$ for every archimedean $\tau$ and every $i=1,\dots,4$.
  - $\pi\in\mathrm{AR}(\mathrm{GSp}_4)$ is **$C$-algebraic** ($\pi\in\mathrm{AR}^C(\mathrm{GSp}_4)$) iff $(p_{\tau,i},q_{\tau,i})\in(\tfrac12+\mathbf Z)^2$ for every $\tau,i$, equivalently iff $\pi\otimes|\operatorname{sim}|^{1/2}\in\mathrm{AR}^L(\mathrm{GSp}_4)$ (Lemma 3.1).
- **Arithmetic vs unitary normalization.** For an Arthur parameter $(\psi,w)$ with unitary central character $\chi^\circ$ (trivial on $\mathbf R_{>0}$) and integer spin weight $w\in\mathbf Z$, our conversion is
$$
\pi^{\mathrm{ar}}=\pi^\circ|\operatorname{sim}|^{-w/2},\qquad
\chi=\chi^\circ\nu_F^{-w},\qquad
\Pi^{\mathrm{ar}}=\Pi^\circ|\det|^{-w/2}.
\tag{1.3}
$$
We say $(\psi,w)$ is **$L$-algebraic** (written $(\psi,w)\in\Psi^{\mathrm{alg}}(\mathrm{GSp}_4)$) if the shifted evaluated spin transfer $\Pi^{\mathrm{ar}}_\psi$ is $L$-algebraic; by Lemma 3.6 this holds iff every (equivalently any) member $\pi^{\mathrm{ar}}$ of the shifted Arthur packet $\Pi_\psi|\operatorname{sim}|^{-w/2}$ is $L$-algebraic. Note that when $w$ is even, $\pi^\circ$ itself is $L$-algebraic; when $w$ is odd, $\pi^\circ$ is $C$-algebraic.
- **Ordinary global $L$-packets.** For any $\rho\in\mathrm{Par}^{ss}(\mathrm{GSp}_4)$, let $\phi_{\rho,v}=\iota\,\mathrm{WD}_v(\rho)$ (finite $v$) and $\phi_{\rho,\tau}$ (archimedean $\tau$, reconstructed by Lemma 3.3 / §4) be the global family of local $\mathrm{GSp}_4(\mathbf C)$-parameters. Define the **global ordinary $L$-packet**
$$
\Pi^{\mathrm{ord}}_\rho:=\Bigl\{\bigotimes\nolimits'_v \pi_v : \pi_v\in\Pi_{\phi_{\rho,v}}(\mathrm{GSp}_4(F_v)),\ \pi_v=\pi_v^+\text{ for a.a. }v\Bigr\},
$$
where $\pi_v^+$ denotes the Whittaker-generic (spherical a.e.) member when $|\Pi_{\phi_{\rho,v}}|=2$ and the unique member when $|\Pi_{\phi_{\rho,v}}|=1$. Set $\Pi^{\mathrm{ord,aut}}_\rho:=\Pi^{\mathrm{ord}}_\rho\cap\mathrm{AR}^L(\mathrm{GSp}_4)$ for the subset of **actually occurring** automorphic representations.

### 1.4 Main Theorem

Assume the pinned `constantterm/gln` clauses of §2 (read classically), the published local/automorphic theorems of §13, and (for the discrete multiplicity assertions marked `[GT19]` in §11) Gee–Taïbi's discrete multiplicity theorem [GT19, Thm. 7.4.1]. Then for every number field $F$, every prime $\ell$, and every $\iota:\overline{\mathbf Q}_\ell\xrightarrow{\sim}\mathbf C$, the following four statements hold.

**(A) Semisimple core, decorated packets, and all-place compatibility.**

- **(A1) Exhaustive classification & injectivity of Arthur evaluation.** Every $\rho=(V,B,\mu_\ell)\in\mathrm{Par}^{ss}(\mathrm{GSp}_4)$ belongs to a unique class among Classes I–VI. The evaluation map $(\psi,w)\mapsto V^{\mathrm{ev}}_{\psi,w}$ is an **injection** from all $L$-algebraic global Arthur parameters $\Psi^{\mathrm{alg}}(\mathrm{GSp}_4)$ (all six elliptic and five non-elliptic types) into $\mathrm{Par}^{ss}(\mathrm{GSp}_4)$, whose exact image is characterized by the arithmetic eligibility predicates of §1.2.
- **(A2) Ordinary $L$-packet size and actual automorphic occurrence.** For every $\rho\in\mathrm{Par}^{ss}(\mathrm{GSp}_4)$:
  - If $\rho$ is **not** essentially tempered (blocks of unequal purity weights), every local $L$-packet $\Pi_{\phi_{\rho,v}}$ is a singleton; $\Pi^{\mathrm{ord}}_\rho=\{\pi_\rho^{\mathrm{LQ}}\}$ is a singleton consisting of the unique Langlands quotient of its minimal proper-Levi induction, and $\pi_\rho^{\mathrm{LQ}}\in\mathrm{AR}^L(\mathrm{GSp}_4)$ ALWAYS occurs automorphically: in $L^2_{\mathrm{res}}$ when the CAP base member is residual (SK with $\varepsilon(1/2,\tau_0)=+1$ and $L(1/2,\tau_0)\ne0$; HPS; Soudry; principal), in $L^2_{\mathrm{cusp}}$ for SK with $\varepsilon(1/2,\tau_0)=+1$ and $L(1/2,\tau_0)=0$ (Theorem 5.2), and outside $L^2$ otherwise (including SK with $\varepsilon(1/2,\tau_0)=-1$).
  - If $\rho$ **is** essentially tempered (common purity weight $w$), let $D(\rho)$ be the finite set of places $v$ (finite or real; never complex) where $\mathrm{spin}(\phi_{\rho,v}^\circ)\simeq U_v\oplus U'_v$ with $U_v,U'_v$ irreducible of dimension $2$ and $\det U_v=\det U'_v=\operatorname{sim}(\phi_{\rho,v}^\circ)$ (allowing $U_v\simeq U'_v$). Then $|\Pi_{\phi_{\rho,v}}|=2$ for $v\in D(\rho)$ and $|\Pi_{\phi_{\rho,v}}|=1$ for $v\notin D(\rho)$, so $|\Pi^{\mathrm{ord}}_\rho|=2^{|D(\rho)|}$, indexed by $\pi^{\mathrm{ar}}(T)$ for $T\subseteq D(\rho)$. Actual automorphic occurrence is:
    - **Class I (General):** Every $T\subseteq D(\rho)$ occurs in $L^2_{\mathrm{cusp}}$ with multiplicity $1$ ($2^{|D|}$ members). `[GT19]` for $T\ne\varnothing$; unconditional on G1 for $T=\varnothing$ via [GT11].
    - **Class II (Yoshida):** Exactly the **even** subsets $T\subseteq D(\rho)$ occur, all in $L^2_{\mathrm{cusp}}$ with multiplicity $1$ ($1$ member if $D=\varnothing$, else $2^{|D|-1}$). **No odd $T$ occurs anywhere in $\mathcal A(\mathrm{GSp}_4)$.** `[GT19]` for $T\ne\varnothing$ and odd exclusion; unconditional on G1 for $T=\varnothing$.
    - **Classes III & IVa (equal weight, Klingen):** Every $T\subseteq D(\rho)$ occurs in $\mathrm{AR}^L(\mathrm{GSp}_4)$ as a direct summand of the unitary Klingen induction $\mathrm{Ind}_{P_K}^G(\chi_1\boxtimes\tau)$ (continuous-spectrum fibre, $m_{\mathrm{disc}}=0$; unconditional on G1).
    - **Classes IVb, V (equal weight), VI (equal weight):** $D(\rho)=\varnothing$, singleton irreducible unitary induction in $L^2_{\mathrm{cont}}$ ($m_{\mathrm{disc}}=0$; unconditional on G1).
- **(A3) All-place compatibility (finite, including $v\mid\ell$, and archimedean, including nonsquare multipliers).** For every $\rho=(V,B,\mu_\ell)\in\mathrm{Par}^{ss}(\mathrm{GSp}_4)$ and every $\pi\in\Pi^{\mathrm{ord,aut}}_\rho$:
  - *Every finite place $v$, including $v\mid\ell$:* $\mathrm{WD}_v(\rho)$ is Frobenius-semisimple and
    $$
    \mathcal D(\phi_{\pi_v})\simeq_{\mathrm{GSp}_4(\mathbf C)}\iota\,\mathrm{WD}_v(\rho),
    \tag{1.4}
    $$
    preserving similitude $\operatorname{sim}$, inertia, and the nilpotent operator $N$ simultaneously.
  - *Every archimedean place $\tau$ (real and complex, regular and singular, square and nonsquare multiplier):* the Hodge–Tate multisets of $V$ at $\tau,\bar\tau$ equal $\{p_{\tau,i}\},\{q_{\tau,i}\}$ of $\mathrm{spin}\circ\phi_{\pi_\tau}$; at every real $\tau$, $\iota\rho(c_\tau)$ is $\mathrm{GSp}_4(\mathbf C)$-conjugate to $\phi_{\pi_\tau}(j)D_\tau$ (with $D_\tau=\operatorname{diag}(i^{-(p_i+q_i)})$ on a Hodge basis, preserving the multiplier $\iota\mu_\ell(c_\tau)$).
  - *Independence of $\ell$:* the resulting global packet and all local parameters are independent of $(\ell,\iota)$.

**(B) All automorphic constituents and all nonsemisimple geometric parameters.**

- **(B1) Global retraction $\mathrm{AR}^L(\mathrm{GSp}_4)\to\mathrm{Par}^{ss}(\mathrm{GSp}_4)$.** Every $\pi\in\mathrm{AR}^L(\mathrm{GSp}_4)$ (cuspidal, residual, continuous, or arbitrary non-$L^2$ parabolic constituent) has a **unique** semisimple geometric parameter $\rho_\pi=(V_\pi,B_\pi,\mu_{\pi,\ell})\in\mathrm{Par}^{ss}(\mathrm{GSp}_4)$ whose Frobenius eigenvalues and multiplier match the Satake parameters and central character of $\pi$ at almost every finite place. Every continuous geometric $\rho'$ Satake-matching $\pi$ with multiplier $\mu_{\pi,\ell}$ satisfies $\rho'^{ss}\simeq_{\mathrm{GSp}_4}\rho_\pi$.
  - If $\pi$ is essentially discrete ($\pi^\circ\in L^2_{\mathrm{disc}}$), then $\rho_\pi=V^{\mathrm{ev}}_{\psi,w}$ for a unique elliptic Arthur parameter $(\psi,w)$ among the six types (a)–(f), and $\pi$ is uniquely determined by $(\rho_\pi,T)$ where $T$ is its finite set of negative local Arthur labels.
  - If $\pi$ is non-discrete, then $\rho_\pi$ lies in Classes III–VI, determining a minimal proper-Levi cuspidal datum $(M,\sigma)$ unique up to association, and $\pi$ is a constituent of $\mathrm{Ind}_{P(\mathbf A_F)}^{G(\mathbf A_F)}(\sigma)$.
- **(B2) Complete constituent fibres.**
  - Over Classes I–II (discrete non-CAP): the fibre of $\pi\mapsto\rho_\pi$ in $\mathrm{AR}^L(\mathrm{GSp}_4)$ equals $\Pi^{\mathrm{ord,aut}}_\rho$ (no non-discrete constituents exist).
  - Over Classes III–VI (minimal Levi $(M,\sigma)$): the **induced constituent fibre** consists of all $\bigotimes'_v\pi_v$ with $\pi_v$ an irreducible constituent of $\mathrm{Ind}_{P(F_v)}^{G(F_v)}(\sigma_v)$ and $\pi_v=\pi_v^0$ (spherical) for a.a. $v$; every such tensor product lies in $\mathrm{AR}^L(\mathrm{GSp}_4)$. At the CAP-eligible points (c)–(f), the **discrete Arthur packet** $\Pi_\psi^{\mathrm{disc}}$ additionally contributes the occurring cuspidal CAP members (whose supercuspidal local components $\mathrm{Va}^*,\mathrm{XIa}^*$ lie outside the induced fibre).
  - At every finite $v$, $\mathrm{tr}\,\iota\mathrm{WD}_v(\rho_\pi)=\mathrm{tr}\,\mathrm{spin}(\mathcal D(\phi_{\pi_v}))$ on $W_{F_v}$ and $\operatorname{sim}(\phi_{\pi_v})=\iota\mathrm{WD}_v(\mu_{\pi,\ell})$. At every archimedean $\tau$, $\pi_\tau$ has the same Hodge-type multisets $\{p_{\tau,i}\},\{q_{\tau,i}\}$ as $\phi_{\rho_\pi,\tau}$; complex conjugation compares with $\phi_{\rho_\pi,\tau}$ (and transfers to $\phi_{\pi_\tau}$ whenever $\pi_\tau\in\Pi_{\phi_{\rho_\pi,\tau}}$).
- **(B3) Nonsemisimple geometric attachment $\rho\mapsto\Pi^{\mathrm{own}}_\rho$.** For **every** (possibly nonsemisimple) geometric $\rho\in\mathrm{Par}(\mathrm{GSp}_4)$:
  1. At every finite $v$ (including $v\mid\ell$), $\phi_{\rho,v}:=\iota\,\mathrm{WD}_v(\rho)^{F\text{-ss}}$ is a valid local $\mathrm{GSp}_4(\mathbf C)$-parameter, agreeing with $\phi_{\rho^{ss},v}$ outside a finite set of places.
  2. The **attached automorphic packet**
     $$
     \Pi^{\mathrm{own}}_\rho:=\Bigl\{\pi\in\mathrm{AR}^L(\mathrm{GSp}_4):\mathcal D(\phi_{\pi_v})\simeq_{\mathrm{GSp}_4(\mathbf C)}\iota\,\mathrm{WD}_v(\rho)^{F\text{-ss}}\ \forall\,v<\infty,\ \text{and}\ \pi_\tau\in\Pi_{\phi_{\rho^{ss},\tau}}\ \forall\,\tau\mid\infty\Bigr\}
     $$
     is **ALWAYS NONEMPTY and FINITE** (and contains a canonical member $\pi_\rho^{\mathrm{own}}$: the generic cusp $\pi^{\mathrm{ar}}(\varnothing)$ in Classes I–II, or the unique generic/Langlands-quotient induced constituent $\pi_\rho^{\mathrm{ind}}$ in Classes III–VI, constructed unconditionally on G1!).
  3. **Exact equivalence:** For $\rho,\rho'\in\mathrm{Par}(\mathrm{GSp}_4)$,
     $$
     \Pi^{\mathrm{own}}_\rho=\Pi^{\mathrm{own}}_{\rho'}
     \iff
     \iota\,\mathrm{WD}_v(\rho)^{F\text{-ss}}\simeq_{\mathrm{GSp}_4(\mathbf C)}\iota\,\mathrm{WD}_v(\rho')^{F\text{-ss}}\quad\text{for every finite }v.
     \tag{1.5}
     $$
     This implies $\rho^{ss}\simeq_{\mathrm{GSp}_4}\rho'^{ss}$, and is strictly coarser than global $\mathrm{GSp}_4$-conjugacy (D5).
  4. **CAP overlap:** If $\rho^{ss}=V^{\mathrm{ev}}_{\psi,w}$ is CAP-eligible (types (c)–(e)) and $\iota\,\mathrm{WD}_v(\rho)^{F\text{-ss}}\simeq\mathcal D(\phi_{\pi^{\mathrm{ar}}(T)_v})$ at every finite $v$ for an occurring discrete CAP member $\pi^{\mathrm{ar}}(T)$ with $T_\infty=\varnothing$ (matching ranks of $N^k$ alone does not suffice across graded structures, e.g. Vb vs Vc), then $\pi^{\mathrm{ar}}(T)\in\Pi^{\mathrm{own}}_\rho$ alongside $\pi_\rho^{\mathrm{ind}}$!
- **(B4) Nonsemisimple realization of CAP members (§9).** Separated cleanly from (A)–(C) with no Selmer assumption: always realizable at all finite places over every $F,\ell$ for SK, HPS, and principal; governed by the exact Poitou–Tate rank test (9.1) for Soudry.

**(C) Complete $L^2$ spectrum (discrete and continuous), Arthur data, and multiplicities.**

- **(C1) $L^2_{\mathrm{disc}}(\mathrm{GSp}_4,\chi^\circ)$ over arbitrary number fields $F$.** For every unitary $\chi^\circ$ trivial on $\mathbf R_{>0}$, $L^2_{\mathrm{disc}}(\mathrm{GSp}_4,\chi^\circ)$ is the multiplicity-one orthogonal direct sum over the six elliptic Arthur types (a)–(f) of Theorem 7.1, with exact cuspidal vs residual separation:
  - **(a) General** $\Pi^\circ[1]$: all $T\subseteq D$ occur, all cuspidal ($2^{|D|}$ cusps).
  - **(b) Yoshida** $\tau_1[1]\boxplus\tau_2[1]$: even $T\subseteq D$ occur, all cuspidal ($1$ if $D=\varnothing$, else $2^{|D|-1}$ cusps).
  - **(c) Soudry** $\pi[2]$ ($\pi=\mathrm{AI}_{E/F}\theta$, $\theta^c\ne\theta$, $\theta|_{C_F}=\chi^\circ$): every finite $T\subseteq D(\theta)$ occurs ($m_{\mathrm{disc}}=1$); $T=\varnothing$ is residual, all $T\ne\varnothing$ are cuspidal.
  - **(d) Saito–Kurokawa** $(\tau_0\eta)[1]\boxplus\eta[2]$ ($\omega_{\tau_0}=1$, $\eta^2=\chi^\circ$): $D(\tau_0)$ consists of all finite and real places where $\tau_{0,v}$ is discrete series modulo center (every real place belongs to $D(\tau_0)$ on the algebraic locus; no complex place ever does). Every $T\subseteq D(\tau_0)$ with $(-1)^{|T|}=\varepsilon(1/2,\tau_0)$ occurs ($m_{\mathrm{disc}}=1$). An occurring $T=\varnothing$ is residual iff $L(1/2,\tau_0)\ne0$ and cuspidal iff $L(1/2,\tau_0)=0$; all occurring $T\ne\varnothing$ are cuspidal. **In particular, over a totally imaginary field $F$, $\Pi_\psi^{\mathrm{disc}}=\varnothing$ iff $D(\tau_0)=\varnothing$ and $\varepsilon(1/2,\tau_0)=-1$ (realized unconditionally by D2).**
  - **(e) Howe–Piatetski–Shapiro** $\eta_1[2]\boxplus\eta_2[2]$ ($\eta_1\ne\eta_2$, $\eta_1^2=\eta_2^2=\chi^\circ$): doubletons at **every** place of $F$ (finite, real, **and complex**, where $\eta_{1,v}=\eta_{2,v}=\sigma$ gives $\{2\sigma P_v,\sigma(P_v\oplus u\oplus u^{-1})\}$). Every finite even $T$ occurs ($m_{\mathrm{disc}}=1$); $T=\varnothing$ is residual, all nonempty even $T$ are cuspidal.
  - **(f) Principal** $\eta[4]$ ($\eta^2=\chi^\circ$): singleton everywhere; unique discrete member $\eta\circ\operatorname{sim}$, residual ($m_{\mathrm{res}}=1$, $m_{\mathrm{cusp}}=0$).
- **(C2) $L^2_{\mathrm{cont}}(\mathrm{GSp}_4,\chi^\circ)$.** Direct integral $\bigoplus_{[M,\sigma]}\int_{i\mathfrak a_M^*}^\oplus \mathrm{Ind}_P^G(\sigma_\lambda)\,d\lambda$ over the three proper Levis $M\in\{M_S,M_K,M_B\}$ and unitary discrete-spectrum $\sigma$ on $M$ (cuspidal $\tau$ or one-dimensional $\lambda\circ\det$ on $\mathrm{GL}_2$). The $L$-algebraic fibres form a measure-zero set corresponding bijectively to the five non-elliptic Arthur types (n1)–(n5). Every unitary fibre is irreducible **except**:
  - Klingen cuspidal $\chi_1\boxtimes\tau$ (types (n1)–(n2)): splits into $\bigoplus_{T\subseteq D(\chi_1,\tau)}\Pi(T)$ over the finite set $D(\chi_1,\tau)=\{v:\chi_{1,v}=1\text{ and }\tau_v\text{ d.s.}\}$, with no parity restriction;
  - Degenerate Klingen $\chi_1\boxtimes(\eta\circ\det)$ (type (n5), any unitary $\chi_1$): splits into $\bigoplus_{T\subseteq D(\chi_1)\text{ finite}}\Pi(T)$ where $D(\chi_1)=\{v:\chi_{1,v}=1\}$ (all places if $\chi_1=1$; infinitely many places if $\chi_1$ has finite order $\ge2$, including quadratic $\chi_1$ with nonsquare central character $\chi_1\eta^2$!), with no parity restriction.

**(D) $C$-algebraic normalization via $T_{1/2}$ and ${}^C\mathrm{GSp}_4$.**

- **(D-i)** The internal norm twist $T_{1/2}:\pi\mapsto\pi\otimes|\operatorname{sim}|^{1/2}$ is a bijection $\mathrm{AR}^C(\mathrm{GSp}_4)\xrightarrow{\sim}\mathrm{AR}^L(\mathrm{GSp}_4)$ preserving cuspidality, parabolic induction, constituent structure, and (after shifting central character by $\nu_F$) $L^2$ occurrence and multiplicities.
- **(D-ii)** Theorems (A), (B), and (C) hold verbatim for $\mathrm{AR}^C(\mathrm{GSp}_4)$ with $\phi_{\pi_v}$ replaced by $\phi_{\pi_v}\otimes|\cdot|_v^{1/2}$ on spin and $\operatorname{sim}(\phi_{\pi_v})\cdot|\cdot|_v$ on similitude (equivalently shifting the weight convention (1.3) by $w\mapsto w-1$).
- **(D-iii) Buzzard–Gee $C$-group.** By [BG14, Prop. 5.3.3], $e=2\rho_G(-1)=-I_4\in Z(\widehat G)$, so
$$
{}^C\mathrm{GSp}_4=(\mathrm{GSp}_4(\mathbf C)\times\mathbf C^\times)/\langle(-I_4,-1)\rangle
\xrightarrow{\ \sim\ }\mathrm{GSp}_4(\mathbf C)\times\mathbf C^\times,\qquad
[g,\mu]\longmapsto(\mu g,\mu^2),
\tag{1.6}
$$
with $d([g,\mu])=\mu^2$. Hence ${}^C\mathrm{GSp}_4$-parameters $\tilde\rho$ with $d\circ\tilde\rho=\varepsilon_\ell$ correspond bijectively to $\mathrm{Par}(\mathrm{GSp}_4)$ via $\tilde\rho=(\rho,\varepsilon_\ell)$, and Buzzard–Gee's unramified normalization $\hat\xi(|w|^{1/2})=[1,|w|^{1/2}]\mapsto(|w|^{1/2}I_4,|w|)$ is literally the twist in (D-ii). $\square$

---

## 2. Pinned `constantterm/gln` input and hypothesis verification

All links refer to [constantterm/gln at 9924a35](https://github.com/constantterm/gln/tree/9924a353b78b2920c20fdf585ae0e302d6206451) (verified directly against the local checkout). Top-level sources: `Results.words`, `Results.galois_to_automorphic`, `Results.automorphic_to_galois`, and `Results.functoriality_all_representations` ([`Results/Main.lean`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Main.lean#L111-L196)).

| Pinned clause (module) | Exact content used | Where used |
|---|---|---|
| `LocalCorrespondence.LLC`, `IsLocalLanglandsCorrespondence` | Fixed `rec` for $\mathrm{GL}_1,\mathrm{GL}_2,\mathrm{GL}_4,\mathrm{GL}_6$; `inj`, `surj`, `cc`, `tw`, `lang` | §1, §3, §4, §6 |
| `Model.AdicReciprocity` (`AdicStatement.lean`) | Two-way bijection between semisimple geometric reps and $L$-algebraic isobaric $\mathrm{GL}_n$ reps ($n=1,2,4,6$); `cuspidal`, uniqueness | §4, §5, §6 |
| `Field.GeometricRepresentations` (`HasseWeilTransport/Statement.lean`) | Every geometric $\rho$ has a unique matching `Algebraic` isobaric $\psi$; irreducible $\rho$ is pure of an integral weight $w$ | §1.2, §3.2, §3.5, §4, §6 |
| `Place.IsCompatible`, `Place.Independence` (`WeilDeligne/Statement.lean`) | `semisimple`, `pure` (full weight–monodromy at all finite $v$ including $v\mid\ell$), `places`, `hodgeTate`, `sign` (with multi-weight $i^{-p_i-q_i}$!), independence of $\ell$ | §3.3, §4, §5, §6 |
| `FunctorialLifts.Lifts` (`Lifts/Statement.lean`) | Algebraic exterior/symmetric-square lifts and common real norm exponents (`HasDegree`) | §4.1, §5.3 |
| `Gq.Signs.squares` (`Transfers/Statement.lean#L45-L49`) | For cuspidal $\pi$ on $\mathrm{GL}_n$ ($n=2,4$) and **arbitrary** Hecke character $\eta$ (no square-root assumption!), `IsPart rec η (Y e)` $\iff$ nondegenerate $(e=\pm1)$-symmetric pairing on $\rho$ with multiplier $\mu$ | §4.1 (General, $e=-1$, arbitrary nonsquare $\chi$); §5.3 (Soudry, $e=+1$, arbitrary $\chi$) |
| `Gq.Local` (`Transfers/Statement.lean#L76-L93`) | Exact compatibility of `IsWeilDeligneAt` (including $v\mid\ell$) with direct sums, tensors, duals, twists, subquotients, restriction, induction | §3.3, §4, §5, §6, §9 |
| `Gs.IsAutomorphic` (`NonSemisimple/Statement.lean`) | `series` (L48–49: irreducible pure compatible composition pieces), `exact` (L50–52: for any block-triangular Galois decomposition, a GL-filtration of every $\mathrm{WD}_v(\rho)$ with graded pieces $\mathrm{WD}_v(\tau_i)$), `monodromy` (L53–55), `agree` (L56: if $\rho$ is semisimple or every isobaric summand of $\psi$ has exponent in $\{-w/2,-(w+1)/2\}$, then $\mathrm{WD}_v(\rho)^{F\text{-ss}}\simeq\psi.\mathrm{fin}\,v$ at all finite $v$; used here for single-weight $\rho^{ss}$, with `Place.IsCompatible.semisimple` for $\rho^{ss}$) | §3.11, §6.3 |
| `FlathDecomposition.Result`, `Model.MultiplicityOne` | Restricted tensor factorization and strong multiplicity one for $\mathrm{GL}_n$ | §4, §5, §6 |

**Hypothesis discharge.** Every clause is invoked strictly on its stated domain: `AdicReciprocity` on `Geometric` + `IsSemisimple` (resp. `Isobaric` + `Algebraic`); `Place.IsCompatible.semisimple` only on globally semisimple inputs; `Gq.Signs.squares` on cuspidal $\mathrm{GL}_4$ ($e=-1$) and cuspidal $\mathrm{GL}_2$ ($e=+1$) with arbitrary geometric multiplier $\mu$; `Gs.IsAutomorphic.agree` on equal-weight blocks; and `Gq.Local` on geometric inputs (with no semisimplicity assumption for `pair`, `contragredient`, `twist`, `subquotient`). No `sorry`-bearing auxiliary from `Challenge.lean` is used.

---

## 3. Bridge lemmas

**Lemma 3.1 (Root datum, algebraicity, and ${}^C\mathrm{GSp}_4$).**
1. The four spin weights (1.2) form a $\mathbf Z$-basis of $X_*(T)$ together with their sum relation $\mu_1+\mu_4=\mu_2+\mu_3=\operatorname{sim}$. Hence $\pi\in\mathrm{AR}(\mathrm{GSp}_4)$ is $L$-algebraic iff $\mathrm{spin}\circ\phi_{\pi_\tau}|_{\mathbf C^\times}$ has integral exponents $(p_i,q_i)\in\mathbf Z^2$ at every $\tau$, and $C$-algebraic iff $(p_i,q_i)\in(\tfrac12+\mathbf Z)^2$ at every $\tau$.
2. For $T_{1/2}:\pi\mapsto\pi\otimes|\operatorname{sim}|^{1/2}$, $\pi\in\mathrm{AR}^C(\mathrm{GSp}_4)\iff T_{1/2}(\pi)\in\mathrm{AR}^L(\mathrm{GSp}_4)$.
3. The homomorphism $[g,\mu]\mapsto(\mu g,\mu^2)$ induces an isomorphism ${}^C\mathrm{GSp}_4\xrightarrow{\sim}\mathrm{GSp}_4(\mathbf C)\times\mathbf C^\times$ intertwining $d$ with the second projection and $\hat\xi(|w|^{1/2})$ with $(|w|^{1/2}I_4,|w|)$.

*Proof.* (1) $f_0=\mu_1$, $f_2=\mu_2-\mu_1$, $f_1=\mu_3-\mu_1$ generate $X_*(T)$. Pairing $\rho_G=2e_1+e_2-\tfrac32e_0$ with $\mu_1,\dots,\mu_4$ gives $-\tfrac32,-\tfrac12,\tfrac12,\tfrac32\in\tfrac12+\mathbf Z$. (2) Twisting by $|\operatorname{sim}|^{1/2}$ multiplies $\mathrm{spin}\circ\phi_{\pi_\tau}|_{\mathbf C^\times}$ by $|z|_{\mathbf C}^{1/2}=z^{1/2}\bar z^{1/2}$, shifting every Hodge type $(p_i,q_i)\mapsto(p_i-\tfrac12,q_i-\tfrac12)$ and mapping $(\tfrac12+\mathbf Z)^2$ bijectively onto $\mathbf Z^2$. Since $\operatorname{sim}:G\to\mathbf G_m$ is a rational character of $G$, $f\mapsto|\operatorname{sim}|^{1/2}f$ is an automorphism of $\mathcal A(\mathrm{GSp}_4)$ preserving cuspidality, parabolic induction, and subquotient structure. (3) In [BG14, Prop. 5.3.3], $e=2\rho_G(-1)$ acts on each spin weight $\mu_i$ by $(-1)^{\langle2\rho_G,\mu_i\rangle}=(-1)^{\text{odd}}=-1$, so $e=-I_4$. If $(\mu g,\mu^2)=(I_4,1)$ then $\mu=\pm1$ and $g=\mu^{-1}I_4$, so the kernel is $\langle(-I_4,-1)\rangle$. Given $(h,s)\in\mathrm{GSp}_4(\mathbf C)\times\mathbf C^\times$, choose $\mu^2=s$ and $g=\mu^{-1}h\in\mathrm{GSp}_4(\mathbf C)$ for surjectivity. $\square$

**Lemma 3.2 (Semisimplification, uniqueness of $B$, and the 7 structural classes).**
1. Every $(V,B,\mu_\ell)\in\mathrm{Par}(\mathrm{GSp}_4)$ has a semisimple $(V^{ss},B^{ss},\mu_\ell)\in\mathrm{Par}^{ss}(\mathrm{GSp}_4)$.
2. Over $\overline{\mathbf Q}_\ell$, given a semisimple four-dimensional $V$ and a fixed multiplier $\mu_\ell$, any two perfect equivariant alternating forms $B,B':V\otimes V\to M$ are equivariantly isometric.
3. Every $(V,B,\mu_\ell)\in\mathrm{Par}^{ss}(\mathrm{GSp}_4)$ falls into exactly one of the seven classes I–VI of §1.2, with the indicated centralizer $C(V,B)$.

*Proof.* (1) Induct on even $\dim V$ using a simple submodule $X\subset V$: if $B|_X=0$, then $X^\perp/X$ has a smaller-dimensional alternating pairing and $X\oplus(V/X^\perp)\simeq X\oplus X^\dagger$ carries the hyperbolic alternating pairing; if $B|_X\ne0$, simplicity forces $X\cap X^\perp=0$, so $V=X\oplus X^\perp$ splits orthogonally.
(2)–(3) Group irreducible summands of $V$ into orbits under $U\mapsto U^\dagger=U^\vee\otimes M$ (as in [split-gsp4-discrete-geometric-packets.md, §2](split-gsp4-discrete-geometric-packets.md#2-centralizers-and-quadratic-self-twists)). Different orbits are orthogonal. On $U^{\oplus a}\oplus(U^\dagger)^{\oplus a}$ ($U\not\simeq U^\dagger$), a perfect alternating form is a linear isomorphism between the two multiplicity spaces (unique up to $\mathrm{GL}_a\times\mathrm{GL}_a$; stabilizer $\mathrm{GL}_a$). On $U^{\oplus a}$ with $U\simeq U^\dagger$ of alternating (resp. symmetric) type, Schur's lemma gives a unique line of equivariant forms on $U$, and the induced form on the multiplicity space is nondegenerate symmetric (resp. alternating, forcing $a$ even), unique up to $\mathrm{GL}_a(\overline{\mathbf Q}_\ell)$ with stabilizer $\mathrm O_a$ (resp. $\mathrm{Sp}_a$). Since $\dim V=4$ and a one-dimensional space admits only symmetric pairings (so self-dual lines occur with even multiplicity), enumerating partitions of $4$ gives precisely Classes I–VI. Note that for a plane $U$, alternating type is $\det U=\mu_\ell$, while symmetric type means $\det U=\mu_\ell\xi_\ell$ with $\xi_\ell\ne1$ quadratic and $U\otimes\xi_\ell\simeq U$. $\square$

**Lemma 3.3 (All-place WD pairing transport and multi-weight isometry correction).**
1. For **any** (not necessarily semisimple) geometric $(V,B,\mu_\ell)\in\mathrm{Par}(\mathrm{GSp}_4)$ and any finite place $v$ (including $v\mid\ell$), $\mathrm{WD}_v(V)$ carries a perfect alternating form $B_{D,v}$ with multiplier $m_v=\mathrm{WD}_v(\mu_\ell)$ satisfying $B_{D,v}(r(u)x,r(u)y)=m_v(u)B_{D,v}(x,y)$ and $B_{D,v}(Nx,y)+B_{D,v}(x,Ny)=0$, preserved under Frobenius semisimplification.
2. Over an algebraically closed field of characteristic zero, if two representations $(r_1,N_1,B_1)$ and $(r_2,N_2,B_2)$ with the **same** multiplier $m$ are linearly isomorphic via $X$, then $XS^{-1}$ is an isometric intertwiner, where $S$ is a polynomial square root of $A$ defined by $B_2(Xx,Xy)=B_1(Ax,y)$. The same holds without $N$ for any family of similitudes with common multiplier.
3. For a semisimple $\rho=(V,B,\mu_\ell)\in\mathrm{Par}^{ss}(\mathrm{GSp}_4)$ and any real place $\tau$, if $\phi_\tau:W_{\mathbf R}\to\mathrm{GSp}_4(\mathbf C)$ matches the Hodge–Tate weights and real conjugation of each irreducible block of $V$ with multiplier $\operatorname{sim}(\phi_\tau)$ matching $\mu_\ell$, then $\iota\rho(c_\tau)$ is $\mathrm{GSp}_4(\mathbf C)$-conjugate to $\phi_\tau(j)D_\tau$, where $D_\tau=\operatorname{diag}(i^{-(p_i+q_i)})$ on a Hodge basis.

*Proof.* (1) Proved in [split-gsp4-discrete-geometric-packets.md, §5.1](split-gsp4-discrete-geometric-packets.md#51-the-wd-pairing) (Grothendieck exact tensor functor away from $\ell$; Berger + Fontaine $D_{\mathrm{pst}}$ exact tensor functor above $\ell$; Jordan unipotent part $U\in\mathrm{Sp}(B_{D,v})$ commuting with $r,N$); alternatively by `Gq.Local` (`pair`, `contragredient`, `twist`). No semisimplicity of $V$ is used.
(2) Proved in [split-gsp4-discrete-geometric-packets.md, §5.2](split-gsp4-discrete-geometric-packets.md#52-correcting-a-simultaneous-intertwiner) and checked in Lean (`ReductiveReciprocity.lean`).
(3) On each irreducible block $W$ of weight $w(W)$ and its dual $W^\dagger$ of weight $w_\mu-w(W)$, the Hodge-basis diagonal entries $i^{-w(W)}$ and $i^{-(w_\mu-w(W))}$ multiply to $i^{-w_\mu}$ on every paired pair of basis vectors. Hence $\phi_\tau(j)D_\tau$ is a similitude of the automorphic alternating form with multiplier $i^{-w_\mu}\operatorname{sim}(\phi_\tau(j))=\iota(\mu_\ell(c_\tau))$ (by rank-one `Place.IsCompatible.sign` for $\mu_\ell$). Applying (2) to the single operator $\iota\rho(c_\tau)$ vs $\phi_\tau(j)D_\tau$ gives $\mathrm{GSp}_4(\mathbf C)$-conjugacy. $\square$

**Lemma 3.4 (Proper-Levi spin/similitude dictionary).** For the three proper standard Levis of $\mathrm{GSp}_4$:
- **Siegel** $M_S=\mathrm{GL}_2\times\mathrm{GL}_1$, datum $\tau\boxtimes\chi_0$:
  $$\mathrm{spin}(\phi_{\tau\boxtimes\chi_0})=\chi_0\oplus(\chi_0\otimes\phi_\tau)\oplus(\chi_0\omega_\tau),\qquad \operatorname{sim}=\chi_0^2\omega_\tau.$$
- **Klingen** $M_K=\mathrm{GL}_1\times\mathrm{GL}_2$, datum $\chi_1\boxtimes\tau$:
  $$\mathrm{spin}(\phi_{\chi_1\boxtimes\tau})=\phi_\tau\oplus(\chi_1\otimes\phi_\tau),\qquad \operatorname{sim}=\chi_1\omega_\tau.$$
- **Borel** $M_B=T=\mathrm{GL}_1^3$, datum $\chi_1\boxtimes\chi_2\boxtimes\chi_0$:
  $$\mathrm{spin}(\phi_{\chi_1\boxtimes\chi_2\boxtimes\chi_0})=\chi_0\oplus\chi_0\chi_2\oplus\chi_0\chi_1\oplus\chi_0\chi_1\chi_2,\qquad \operatorname{sim}=\chi_0^2\chi_1\chi_2.$$

Every $\rho\in\mathrm{Par}^{ss}(\mathrm{GSp}_4)$ in Classes III–VI factors through a minimal standard dual Levi $\widehat M\in\{\widehat M_K,\widehat M_S,\widehat M_B\}$ unique up to Weyl conjugation, determining an $L$-algebraic cuspidal datum $(M,\sigma)$ unique up to association.

*Proof.* Evaluate the four spin weights (1.2) on the dual torus element $\chi_1^{f_1}\chi_2^{f_2}\chi_0^{f_0}\in\widehat T$, using the Levi embeddings $M_S=\{\operatorname{diag}(g,cJ_2g^{-t}J_2^{-1})\}$ (root $\alpha_1=e_1-e_2$) and $M_K=\{\operatorname{diag}(a,B,\det(B)a^{-1})\}$ (root $\alpha_2=2e_2-e_0$). Uniqueness of the minimal Levi follows immediately from the irreducible decomposition of $V$ (two planes $\Rightarrow M_K$; one plane + two lines $\Rightarrow M_S$; four lines $\Rightarrow M_B$) and uniqueness of cuspidal support on $\mathrm{GL}_2$ and $\mathrm{GL}_1$. $\square$

**Lemma 3.5 (Injectivity of Arthur evaluation and exact eligibility).** The evaluation map
$$
\mathrm{ev}:\Psi^{\mathrm{alg}}(\mathrm{GSp}_4)\longrightarrow\mathrm{Par}^{ss}(\mathrm{GSp}_4),\qquad (\psi,w)\longmapsto V^{\mathrm{ev}}_{\psi,w}
$$
is **injective** on all $L$-algebraic global Arthur parameters (all six elliptic types (a)–(f) and all five non-elliptic types (n1)–(n5)). Its image is precisely the union of the eleven disjoint arithmetic eligibility loci listed in §1.2, and in every case $w_\mu=2w$ is even.

*Proof.* Write $\psi=\boxplus_i \sigma_i[d_i]$ with $\sigma_i$ unitary cuspidal of dimension $a_i$ and $\sum a_id_i=4$. Twisting by $|\operatorname{sim}|^{-w/2}$ gives $w_\mu=2w$ and sends each block $\sigma_i[d_i]$ to a centered Tate string $\bigoplus_{j=0}^{d_i-1} R_i(-j)$ with weights $\{w-(d_i-1),w-(d_i-3),\dots,w+(d_i-1)\}$ centered at the **common** weight $w$. Note that $d_i=3$ is impossible in $\mathrm{GSp}_4$ because $[3]=\operatorname{Sym}^2(\mathbf C^2)$ is symmetric, so a self-dual $a_i=1,d_i=3$ block would need even multiplicity (dimension $\ge6$). Thus $d_i\in\{1,2,4\}$.
- Since all strings share the common center $w=w_\mu/2$, no two $\sigma_i$ in the same $\psi$ can differ by a nontrivial Tate twist $\varepsilon_\ell^k$ ($k\ne0$). Hence the multiset of weights within each $\Gamma_F$-isotypic equivalence class modulo Tate twists decomposes uniquely into centered strings (by [PGL-FULL-CLOSURE.md, Lemma 3.7](PGL-FULL-CLOSURE.md#3-bridge-lemmas)).
- Comparing the resulting irreducible dimensions, weight multisets, and multiplier relations across the eleven types:
  - $d_{\max}=4$: unique type (f) Principal, weights $\{w-3,w-1,w+1,w+3\}$.
  - $d_{\max}=2$, one dim-2 irreducible block: type (c) Soudry ($U\oplus U(-1)$, weights $\{w-1,w+1\}$; $U$ symmetric for $\mu_\ell(1)$) vs type (d) SK ($R\oplus\eta_\ell\oplus\eta_\ell(-1)$, weights $\{w-1,w,w+1\}$). Disjoint.
  - $d_{\max}=2$, four 1-dim blocks: weights $\{w-1,w,w,w+1\}$ is uniquely type (n4) Degenerate Siegel; weights $\{w-1,w-1,w+1,w+1\}$ has lower-weight characters $\{\eta_{1,\ell},\eta_{2,\ell}\}$: distinct with ratio $\xi_\ell$ quadratic and **square** multiplier $\mu_\ell=\eta_{1,\ell}^2(-1)$ is uniquely type (e) HPS, while equal ($\chi_1=1$) OR distinct with **off-diagonal** multiplier $\mu_\ell=\eta_{1,\ell}\eta_{2,\ell}(-1)=\chi_{1,\ell}\eta_{1,\ell}^2(-1)$ (allowing $\chi_1$ quadratic, where $\mu_\ell\ne\eta_{1,\ell}^2(-1)$!) is uniquely type (n5) Degenerate Klingen. Disjoint!
  - $d_{\max}=1$ (all weights equal to $w$): Classes I, II, III, IVa/IVb (equal weight), V (equal weight), VI (equal weight) are already pairwise disjoint by Lemma 3.2.
Conversely, on each of the eleven loci, the pinned `AdicReciprocity` and `Gq.Signs.squares` clauses recover the exact unitary cuspidal blocks $\sigma_i$ with the required self-duality sign and common central character $\chi^\circ=\chi\nu_F^w$, uniquely reconstructing $(\psi,w)$. $\square$

**Lemma 3.6 (Packet-wide invariance of $L$- and $C$-algebraicity).** Every member of a local Arthur packet $\Pi_{\psi_v}$ of $\mathrm{GSp}_4(F_v)$ ($v\mid\infty$, real or complex) has the same infinitesimal character, hence the same Hodge-type multisets $\{p_i\}$ and $\{q_i\}$. Consequently, for any global Arthur parameter $(\psi,w)$, one member $\pi^{\mathrm{ar}}\in\Pi_\psi|\operatorname{sim}|^{-w/2}$ is $L$-algebraic (resp. $C$-algebraic) iff every member is, iff the evaluated spin transfer $\Pi^{\mathrm{ar}}_\psi$ is $L$-algebraic (resp. $C$-algebraic).

*Proof.* By Arthur's archimedean packet construction (explicitly verified on every real and complex row in §5 and §7: replacing $P_\infty=\nu^{1/2}\oplus\nu^{-1/2}$ by $I_1$, or $P_{\mathbf C}=\nu_{\mathbf C}^{1/2}\oplus\nu_{\mathbf C}^{-1/2}$ by $u\oplus u^{-1}$, replaces $\{(-1/2,-1/2),(1/2,1/2)\}$ by $\{(-1/2,1/2),(1/2,-1/2)\}$, leaving $\{p_i\}=\{-1/2,1/2\}$ and $\{q_i\}=\{-1/2,1/2\}$ unchanged), every member of $\Pi_{\psi_v}$ shares the infinitesimal character of $\phi_{\psi_v}$. By [PGL-FULL-CLOSURE.md, Lemma 3.8] (and Lemma 3.1), $L$- and $C$-algebraicity depend only on the multisets $\{p_i\},\{q_i\}$. $\square$

**Lemma 3.7 (Exhaustive local $L$-packet sizes).** Let $v$ be any place of $F$ (finite, real, or complex) and $\phi_v:L_{F_v}\to\mathrm{GSp}_4(\mathbf C)$ any local $L$-parameter.
1. If $\phi_v$ is **not** essentially tempered, then $S_{\phi_v}=1$ and $|\Pi_{\phi_v}(\mathrm{GSp}_4(F_v))|=1$ (the unique Langlands quotient of its standard module).
2. If $\phi_v$ **is** essentially tempered (with tempered normalization $\phi_v^\circ$ and $m_v=\operatorname{sim}(\phi_v^\circ)$), then $|\Pi_{\phi_v}|=|S_{\phi_v}|=2$ iff $\mathrm{spin}(\phi_v^\circ)\simeq U_v\oplus U'_v$ with $U_v,U'_v$ irreducible of dimension $2$ and $\det U_v=\det U'_v=m_v$ (allowing $U_v\simeq U'_v$; on $W_{F_v}\times\mathrm{SL}_2(\mathbf C)$ at finite $v$ and $W_{\mathbf R}$ at real $v$; never at complex $v$), and $|\Pi_{\phi_v}|=1$ otherwise.

*Proof.* (1) After twisting so $\operatorname{sim}(\phi_v^\circ)$ is unitary, the real-part grading of $\phi_v^\circ$ factors $\phi_v$ through a proper standard Levi $\widehat M\in\{\widehat M_S,\widehat M_K,\widehat M_B\}$ with strictly dominant tempered parameter $\phi_{M,v}$. By the Langlands classification (which commutes with local $L$-packets by [GT11, Main Theorem (i)–(iii)] at finite $v$ and [Lan73, She82] at archimedean $v$), $\Pi_{\phi_v}(G)$ is in bijection with $\Pi_{\phi_{M,v}}(M)$, which is a singleton because every proper Levi $M$ is a product of $\mathrm{GL}_1$'s and at most one $\mathrm{GL}_2$. Directly, $S_{\phi_v}=1$ because non-zero-weight blocks pair with opposite-weight blocks (giving $\mathrm{GL}_a$ factors containing $-I$), killing any $\mathrm O_1$ factor in the zero-weight piece.
(2) Proved in [split-gsp4-discrete-geometric-packets.md, §6](split-gsp4-discrete-geometric-packets.md#6-local-packets) (using [GT11, Lemma 6.2 & §7] at finite $v$, [She82, She08, Sch17] at real $v$, and character splitting on $W_{\mathbf C}=\mathbf C^\times$ at complex $v$). $\square$

**Lemma 3.8 (Exact reducibility of all unitary proper-Levi inductions).** Let $v$ be any place of $F$ (finite, real, or complex), and let $\sigma_v$ be a unitary discrete-spectrum representation of a proper standard Levi $M\in\{M_B,M_S,M_K\}$ of $\mathrm{GSp}_4(F_v)$. Then the normalized unitary induction $\mathrm{Ind}_{P(F_v)}^{G(F_v)}(\sigma_v)$ is:
1. **Irreducible** for every unitary Borel datum $\chi_1\boxtimes\chi_2\boxtimes\chi_0$;
2. **Irreducible** for every unitary Siegel cuspidal/discrete-series datum $\tau_v\boxtimes\chi_0$ and every unitary Siegel degenerate datum $(\lambda\circ\det)\boxtimes\chi_0$;
3. For Klingen cuspidal/discrete-series $\chi_1\boxtimes\tau_v$: **length $2$** (direct sum $\Pi_v^+\oplus\Pi_v^-$ = the 2-element $L$-packet of $\phi_{\tau_v}\oplus\phi_{\tau_v}$) iff $\chi_{1,v}=1$ and $\tau_v$ is discrete series modulo center (finite Groups VIa$\oplus$VIb or VIIIa$\oplus$VIIIb; real generic $\oplus$ holomorphic limits on $(a,0)$); **irreducible** otherwise;
4. For Klingen degenerate $\chi_1\boxtimes(\eta\circ\det)$: **length $2$** (direct sum $\mathrm{VId}\oplus\mathrm{VIc}$ at finite $v$; $D\oplus C$ at real $v$; $2\eta_v P_v\oplus\eta_v(P_v\oplus u\oplus u^{-1})$ at complex $v$) iff $\chi_{1,v}=1$; **irreducible** otherwise (including $\chi_{1,v}$ nontrivial quadratic, where $\operatorname{sim}=\chi_{1,v}\eta_v^2$ is nonsquare!).

*Proof.* At finite $v$, apply the Sally–Tadić / Roberts–Schmidt classification [ST93, RS07, §2.2 & Table A.1]:
- Borel $\chi_1\times\chi_2\rtimes\chi_0$ (unitary): reducibility occurs only when one of $\chi_1,\chi_2,\chi_1\chi_2,\chi_1\chi_2^{-1}$ equals $\nu^{\pm1}$ (impossible for unitary characters) or when a nontrivial Weyl element fixes $(\chi_1,\chi_2,\chi_0)$ outside the reflection subgroup $W'$. Check $W(C_2)$: if $\chi_i$ is nontrivial quadratic, the reflection $s_{2e_i}$ sends $\chi_0\mapsto\chi_i\chi_0\ne\chi_0$; if $\chi_1=\chi_2=\xi$, $(-1,-1)=s_{e_1-e_2}s_{e_1+e_2}\in W'$ already. Thus the $R$-group is trivial (matching $S_{\phi_v}=1$).
- Siegel $\tau_v\rtimes\chi_0$: by [RS07, Table A.1, Group X] (and Group I/II when $\tau_v$ is principal series), $\tau_v\rtimes\chi_0$ reduces only at $\tau_v=\nu^{\pm1/2}\rho$ with $\omega_\rho=1$, never for unitary $\tau_v$. For $(\lambda\circ\det)\rtimes\chi_0\subset\lambda\nu^{-1/2}\times\lambda\nu^{1/2}\rtimes\chi_0$, among the four root values $\{\lambda\nu^{-1/2},\lambda\nu^{1/2},\lambda^2,\nu^{-1}\}$, ONLY $\chi_1\chi_2^{-1}=\nu^{-1}$ hits $\nu^{\pm1}$ (for every unitary $\lambda$, including $\lambda=1$ and $\lambda$ quadratic!), giving Group II (length $2$: IIa + IIb), so $(\lambda\circ\det)\rtimes\chi_0=\mathrm{IIb}$ is irreducible.
- Klingen $\chi_1\rtimes\tau_v$: by [RS07, Table A.1, Groups VII–VIII and VI], reduces for unitary $\chi_1,\tau_v$ iff $\chi_1=1$ and $\tau_v$ is discrete series (giving VIIIa$\oplus$VIIIb for supercuspidal $\tau_v$, VIa$\oplus$VIb for Steinberg $\tau_v$).
- Klingen degenerate $\chi_1\rtimes(\eta\circ\det)\subset\chi_1\times\nu^{-1}\rtimes(\eta\nu^{1/2})$: the four root values are $\{\chi_1,\nu^{-1},\chi_1\nu^{-1},\chi_1\nu\}$. For $\chi_1\ne1$ unitary, only $\nu^{-1}$ hits $\nu^{\pm1}$, giving Group III (length $2$: IIIa + IIIb), so $\chi_1\rtimes(\eta\circ\det)=\mathrm{IIIb}$ is irreducible. For $\chi_1=1$, three roots hit $\nu^{\pm1}$, giving Group VI (length $4$), and $1\rtimes(\eta\circ\det)=\mathrm{VIc}\oplus\mathrm{VId}$.
At real $v$, (1)–(3) follow from Lemma 3.7 ($S_{\phi_v}=1$ except Klingen $1\rtimes I_a$) and Shelstad/Knapp–Zuckerman; for (4), $\chi_1=1$ is Schmidt Table 1 ($D\oplus C$), while $\chi_1\ne1$ (including $\chi_1=\operatorname{sgn}$) is proved irreducible in [gsp4-soudry-principal.md, §3.2](gsp4-soudry-principal.md#the-nonsquare-reducible-row) via Badulescu–Renard and Kobayashi–Ørsted–Pevzner. At complex $v$, (1)–(3) are irreducible because $\mathrm{GL}_2(\mathbf C)$ has no discrete series and $S_{\phi_v}=1$; (2) degenerate Siegel is irreducible by [MR18, Thm. 10.1]; (4) is irreducible for $\chi_1\ne1$ by Clare [Cla12] and splits into $\{2\eta_v P_v,\eta_v(P_v\oplus u\oplus u^{-1})\}$ for $\chi_1=1$ by [MR18, Ex. 7.12 & Thm. 10.1]. $\square$

**Lemma 3.9 (Exhaustive original-Levi subquotient theorem for all 4 nilpotent orbits).** Let $v$ be a finite place of $F$, let $(M,\sigma_v)$ be a **generic** local inducing datum on a proper standard Levi $M\in\{M_B,M_S,M_K\}$ of $\mathrm{GSp}_4(F_v)$ (i.e., $\sigma_v$ is a character on $M_B$, or $\tau_v\boxtimes\chi_0$ on $M_S$ / $\chi_1\boxtimes\tau_v$ on $M_K$ with $\tau_v$ an irreducible generic representation of $\mathrm{GL}_2(F_v)$—supercuspidal, twisted Steinberg, or irreducible principal series—as occurs at every finite place of a globally cuspidal Levi datum $(M,\sigma)$). Set $I_v:=\mathrm{Ind}_{P(F_v)}^{G(F_v)}(\sigma_v)$ for the **original** Levi $M$ (without replacing a Steinberg factor by its Borel support). Let $\phi_v=(r_v,N_v)$ be **any** local Frobenius-semisimple $\mathrm{GSp}_4(\mathbf C)$-WD parameter arising as the Frobenius semisimplification of a filtered symplectic WD extension whose associated graded is $\mathcal D(\phi_{\sigma_v})$ (so $r_v|_{W_{F_v}}\simeq\mathcal D(\phi_{\sigma_v})|_{W_{F_v}}$, $\operatorname{sim}(\phi_v)=\operatorname{sim}(\phi_{\sigma_v})$, and $N_v$ induces $N_{\sigma_v}$ on the graded pieces of the filtration, preserving full $W_{F_v}$-grading including inertia). Then the local $L$-packet $\Pi_{\phi_v}(\mathrm{GSp}_4(F_v))$ contains a **canonical** constituent $\pi_v^{\mathrm{ind}}(\phi_v)\in\mathrm{JH}(I_v)$ of the **original** induction $I_v$ (the sole member if $|\Pi_{\phi_v}|=1$, and the unique generic member $\pi_v^+$ if $|\Pi_{\phi_v}|=2$).

*Proof.* We exhaust the original Sally–Tadić / Roberts–Schmidt composition series [ST93, RS07, §2.2 & Table A.1] for each Levi $M\in\{M_B,M_S,M_K\}$ and each generic $\mathrm{GL}_2$-type of $\tau_v$, tracking all four symplectic nilpotent orbits $(1,1,1,1),(2,1,1),(2,2),(4)$ and full $W_{F_v}$-action (including arbitrary ramified/wild inertia). Recall that $r_v(w)N_vr_v(w)^{-1}=|w|_vN_v$ forces any nonzero arrow of $N_v$ between Weil characters $\eta_1\to\eta_2$ to satisfy $\eta_2=\eta_1\nu_v$ on all of $W_{F_v}$ (in particular $\eta_1|_{I_{F_v}}=\eta_2|_{I_{F_v}}$).

1. **Original Borel Levi $M=M_B$ ($\sigma_v=\chi_1\boxtimes\chi_2\boxtimes\chi_0$, $N_{\sigma_v}=0$).** Here $I_v=\mathrm{Ind}_B^G(\sigma_v)$ is already the full Borel induction. Every compatible $\phi_v$ belongs to Groups I–VI of [RS07, Table A.1]:
   - $(1,1,1,1)$ ($N_v=0$): Langlands quotient (I, IIb, IIIb, IVd, Vd, or VId), always in $\mathrm{JH}(I_v)$.
   - $(2,1,1)$ ($\phi_v=\chi_0\oplus(\chi_0\lambda S_2)\oplus(\chi_0\lambda^2)$): singleton IIa, IVc, Vb/Vc, or VIc, always in $\mathrm{JH}(I_v)$.
   - $(2,2)$ ($\phi_v=\alpha S_2\oplus\beta S_2$): off-diagonal pairing gives singleton IIIa or IVb $\in\mathrm{JH}(I_v)$; block-diagonal pairing gives $\{\mathrm{Va},\mathrm{Va}^*\}$ (generic $\mathrm{Va}\in\mathrm{JH}(I_v)$) or $\{\mathrm{VIa},\mathrm{VIb}\}$ (both in $\mathrm{JH}(I_v)$, $\mathrm{VIa}$ generic).
   - $(4)$ ($\phi_v=\alpha S_4$): singleton $\mathrm{IVa}=\alpha\mathrm{St}_{\mathrm{GSp}_4}\in\mathrm{JH}(I_v)$.

2. **Original Siegel Levi $M=M_S$ ($\sigma_v=\tau_v\boxtimes\chi_0$, $I_v=\tau_v\rtimes\chi_0$).**
   - *(S1) $\tau_v=\mu_1\times\mu_2$ irreducible principal series on $\mathrm{GL}_2(F_v)$:* Exactness of induction in stages gives an **exact isomorphism** $I_v\simeq\mathrm{Ind}_B^G(\mu_1\times\mu_2\rtimes\chi_0)$ (not a mere upper bound), reducing identically to Case 1.
   - *(S2) $\tau_v$ supercuspidal ($N_{\sigma_v}=0$, $U_v$ irreducible of dim $2$ on $W_{F_v}$):* Any $W_{F_v}$-equivariant $N_v$ on $\chi_0\oplus(\chi_0 U_v)\oplus(\chi_0\omega_{\tau_v})$ vanishes on the irreducible plane $\chi_0 U_v$ and maps only between $\chi_0$ and $\chi_0\omega_{\tau_v}$, requiring $\omega_{\tau_v}=\nu_v^{\pm1}$ on all of $W_{F_v}$ (including inertia). If $\omega_{\tau_v}\ne\nu_v^{\pm1}$, $N_v=0$ is forced and $I_v$ is irreducible (Group X). If $\omega_{\tau_v}=\nu_v^{\pm1}$ (Group XI, $\mathrm{JH}(I_v)=\{\mathrm{XIa},\mathrm{XIb}\}$), $N_v=0$ gives $\mathrm{XIb}\in\mathrm{JH}(I_v)$ and $\operatorname{rank}(N_v)=1$ gives $\{\mathrm{XIa},\mathrm{XIa}^*\}$ with generic $\mathrm{XIa}\in\mathrm{JH}(I_v)$.
   - *(S3) $\tau_v=\lambda\mathrm{St}_{\mathrm{GL}_2}$ ($N_{\sigma_v}$ rank $1$ on $R_v=\chi_0\lambda S_2$):* After a similitude twist by $(\chi_0\lambda)^{-1}$, $I_v=(\lambda\mathrm{St}_{\mathrm{GL}_2})\rtimes\lambda^{-1}$ with graded pieces $L_-=\lambda^{-1}$, $R_v=S_2$ ($\nu^{-1/2}\xrightarrow{b\ne0}\nu^{1/2}$), $L_+=\lambda$, and $\operatorname{sim}=1$. Because $R_v$ is a subquotient of the filtered WD module (and its Frobenius eigenvalues $\nu^{\pm1/2}$ are distinct, so $b\ne0$ survives Frobenius semisimplification), **$b\ne0$ is forced**. Testing every $\lambda$ on $W_{F_v}$ (including inertia):
     - $\lambda=\nu^{\pm3/2}$ (**Group IV**): By [RS07, Table A.1, Group IV], $\mathrm{JH}((\nu^{3/2}\mathrm{St}_{\mathrm{GL}_2})\rtimes\nu^{-3/2})=\{\mathrm{IVa},\mathrm{IVc}\}$ (same for contragredient $\nu^{-3/2}$). The four unramified eigenvalues $\{q^{3/2},q^{1/2},q^{-1/2},q^{-3/2}\}$ are distinct, allowing only arrows $a:\nu^{-3/2}\to\nu^{-1/2}$, $b:\nu^{-1/2}\to\nu^{1/2}$, $c:\nu^{1/2}\to\nu^{3/2}$. Skew-adjointness $N_v^tJ+JN_v=0$ forces $c=-(\beta/\alpha)a$, while filtration forces $b\ne0$:
       - $a=c=0,\ b\ne0\implies$ orbit $(2,1,1)$ = **IVc** $\in\mathrm{JH}(I_v)$;
       - $a,b,c\ne0\implies$ orbit $(4)$ = **IVa** $\in\mathrm{JH}(I_v)$.
       - *Negative control:* Orbit $(2,2)$ (**IVb**, absent from $\mathrm{JH}(I_v)$) requires $b=0$ and is **impossible** for any filtered extension over $R_v=S_2$.
     - $\lambda=\nu^{\pm1/2}$ (**Group VI**): By [RS07, Table A.1, Group VI] and Aubert duality ($\widehat{\mathrm{VIa}}=\mathrm{VId}$, $\widehat{\mathrm{VIb}}=\mathrm{VIc}$), $\mathrm{JH}((\nu^{1/2}\mathrm{St}_{\mathrm{GL}_2})\rtimes\nu^{-1/2})=\{\mathrm{VIa},\mathrm{VIc}\}$. On the unramified multiset $\{\nu^{-1/2},\nu^{-1/2},\nu^{1/2},\nu^{1/2}\}$, $N_v^2=0$ and $b\ne0$ forces $\operatorname{rank}(N_v)\in\{1,2\}$: rank $1$ gives **VIc** $\in\mathrm{JH}(I_v)$; rank $2$ gives $\{\mathrm{VIa},\mathrm{VIb}\}$ with generic **VIa** $\in\mathrm{JH}(I_v)$. (*Negative control:* **VId** requires $N_v=0$, impossible since $b\ne0$.)
     - $\lambda=\xi\nu^{\pm1/2}$ ($\xi\ne1$ quadratic, possibly ramified/wild; **Group V**): By [RS07, Table A.1, Group V], $\mathrm{JH}((\nu^{1/2}\xi\mathrm{St}_{\mathrm{GL}_2})\rtimes\xi\nu^{-1/2})=\{\mathrm{Va},\mathrm{Vc}\}$ (or $\{\mathrm{Va},\mathrm{Vb}\}$ after $\xi$-twist). Since $\xi\ne1$ on $W_{F_v}$, $N_v$ respects the $1$- and $\xi$-blocks separately with $b\ne0$ on $S_2$: rank $1$ gives **Vc** $\in\mathrm{JH}(I_v)$; rank $2$ gives $\{\mathrm{Va},\mathrm{Va}^*\}$ with generic **Va** $\in\mathrm{JH}(I_v)$. (*Negative control:* **Vb** and **Vd** have $b=0$ on $S_2$, impossible.)
     - All other $\lambda$ (including any ramified $\lambda$ with $\lambda^2\ne\nu^{\pm1}$): no new arrow is compatible with $W_{F_v}$, so $N_v=N_{\sigma_v}$ is forced and $I_v=\mathrm{IIa}$ is irreducible.

3. **Original Klingen Levi $M=M_K$ ($\sigma_v=\chi_1\boxtimes\tau_v$, $I_v=\chi_1\rtimes\tau_v$).**
   - *(K1) $\tau_v=\mu_1\times\mu_2$ irreducible principal series:* Exactness of induction in stages gives an **exact isomorphism** $I_v\simeq\mathrm{Ind}_B^G(\chi_1\times(\mu_1\mu_2^{-1})\rtimes\mu_2)$, reducing identically to Case 1.
   - *(K2) $\tau_v$ supercuspidal ($N_{\sigma_v}=0$, $U_v$ irreducible of dim $2$ on $W_{F_v}$):* $\mathrm{spin}(\phi_{\sigma_v})=U_v\oplus(\chi_1\otimes U_v)$, $\operatorname{sim}=\chi_1\det U_v$. A nonzero $W_{F_v}$-equivariant $N_v$ requires $U_v\otimes(\chi_1\nu_v^{\pm1})\simeq U_v$ on all of $W_{F_v}$, forcing $(\chi_1\nu_v^{\pm1})^2=1$:
     - $\chi_1=\xi\nu_v^{\pm1}$ ($\xi\ne1$ quadratic, possibly ramified/wild, with $U_v\otimes\xi\simeq U_v$; **Group IX**, $\mathrm{JH}(I_v)=\{\mathrm{IXa},\mathrm{IXb}\}$): $N_v=0$ gives $\mathrm{IXb}\in\mathrm{JH}(I_v)$; $N_v\ne0$ (rank $2$ by irreducibility of $U_v$) gives singleton $\mathrm{IXa}\in\mathrm{JH}(I_v)$.
     - $\chi_1=\nu_v^{\pm1}$ (no quadratic self-twist; **Group VII**, $I_v$ irreducible): By Schur's lemma, any $W_{F_v}$-intertwiner $N_v:U_v^\circ\nu_v^{1/2}\to U_v^\circ\nu_v^{-1/2}$ is scalar $c\cdot\mathrm{id}_{U_v^\circ}$. On $U_v^\circ\nu_v^{-1/2}\oplus U_v^\circ\nu_v^{1/2}$ the alternating form $B((x_1,x_2),(y_1,y_2))=\langle x_1,y_2\rangle_{\det}+\langle x_2,y_1\rangle_{\det}$ yields $B(N_vx,y)+B(x,N_vy)=2c\,\langle x_2,y_2\rangle_{\det}=0\implies c=0$, forcing $N_v=0$!
     - All other $\chi_1$ (including $\chi_1=1$, **Group VIII** = $\mathrm{VIIIa}\oplus\mathrm{VIIIb}$, and any ramified $\chi_1\ne\xi\nu_v^{\pm1}$): $N_v=0$ is forced and $\pi_v^+\in\mathrm{JH}(I_v)$.
   - *(K3) $\tau_v=\alpha\mathrm{St}_{\mathrm{GL}_2}$ ($N_{\sigma_v}$ rank $2$, partition $(2,2)$ on $U_v=\alpha S_2$ and $U_v^\dagger=\chi_1\alpha S_2$):* Twist by $\alpha^{-1}$ so $I_v=\chi_1\rtimes\mathrm{St}_{\mathrm{GL}_2}$ with graded pieces $U_v=S_2$ ($\nu^{-1/2}\xrightarrow{a\ne0}\nu^{1/2}$) and $U_v^\dagger=\chi_1 S_2$ ($\chi_1\nu^{-1/2}\xrightarrow{c\ne0}\chi_1\nu^{1/2}$), $\operatorname{sim}=\chi_1$. By filtration, **$a\ne0$ and $c\ne0$ are forced** ($\operatorname{rank}(N_v)\ge2$). Testing every $\chi_1$ on $W_{F_v}$ (including inertia):
     - $\chi_1=\nu^{\pm2}$ (**Group IV**): By [RS07, Table A.1, Group IV], $\mathrm{JH}(\nu^2\rtimes\nu^{-1}\mathrm{St}_{\mathrm{GL}_2})=\{\mathrm{IVa},\mathrm{IVb}\}$ (same for $\nu^{-2}$). With $a,c\ne0$ forced on the distinct unramified eigenvalues $\{q^{3/2},q^{1/2},q^{-1/2},q^{-3/2}\}$, the middle arrow $b:\nu^{-1/2}\to\nu^{1/2}$ gives: $b=0\implies$ orbit $(2,2)$ = **IVb** $\in\mathrm{JH}(I_v)$; $b\ne0\implies$ orbit $(4)$ = **IVa** $\in\mathrm{JH}(I_v)$. (*Negative control:* **IVc** and **IVd**, absent from $\mathrm{JH}(I_v)$, require $a=0$ or $c=0$ and are impossible.)
     - $\chi_1=\nu^{\pm1}$ (**Group IIIa**, $I_v$ irreducible — Plancherel measure $\mu(s,\nu^s\rtimes\mathrm{St}_{\mathrm{GL}_2})\propto\frac{\zeta_v(2+s)\zeta_v(2-s)}{\zeta_v(1+s)\zeta_v(1-s)}$ vanishes at $s=1$!): Here $U_v$ and $U_v^\dagger$ share $\nu^{1/2}$ (for $\chi_1=\nu$). Writing $e_1(\nu^{-1/2}),e_2(\nu^{1/2}),e_3(\nu^{1/2}),e_4(\nu^{3/2})$ with skew pairing $J=\operatorname{antidiag}(1,-1,1,-1)$ and general compatible $N_v$: $N_v(e_1)=ae_2+xe_3$, $N_v(e_2)=ye_4$, $N_v(e_3)=ce_4$, $N_v(e_4)=0$, skew-adjointness $N_v^tJ+JN_v=0$ forces $c=a$ and $y=-x$. Therefore
       $$N_v^2(e_1)=(ay+xc)e_4=(-ax+ax)e_4=0!$$
       Symplectic skew-adjointness kills the non-symplectic $(3,1)$ orbit identically! Moreover, $e'_2:=e_2+(x/a)e_3$ preserves $J$ and conjugates $(r_v,N_v)$ in $\mathrm{Sp}_4(\mathbf C)$ back to $S_2\oplus\nu S_2=\phi_{\sigma_v}$ (**IIIa**).
     - $\chi_1=1$ (**Group VI**, $I_v=1\rtimes\mathrm{St}_{\mathrm{GL}_2}=\mathrm{VIa}\oplus\mathrm{VIb}$): $N_v$ maps the 2-dim $\nu^{-1/2}$-space to the 2-dim $\nu^{1/2}$-space by an upper-triangular invertible matrix ($a,c\ne0$), so $N_v^2=0$, $\operatorname{rank}(N_v)=2$, and $\Pi_{\phi_v}=\{\mathrm{VIa},\mathrm{VIb}\}=\mathrm{JH}(I_v)$.
     - All other $\chi_1$ (including $\chi_1=\xi$ nontrivial quadratic and any ramified $\chi_1$): no new arrow is compatible with $W_{F_v}$, so $N_v=N_{\sigma_v}$ is forced and $I_v=\mathrm{IIIa}$ is irreducible.

In every single case, $\Pi_{\phi_v}$ contains a canonical constituent $\pi_v^{\mathrm{ind}}(\phi_v)\in\mathrm{JH}(I_v)$ of the **original** Levi induction $I_v$! (Unlike split $\mathrm{SO}_{2n+1}$ for $n\ge3$, where non-generic intermediate orbits can sit strictly between $N_{\sigma_v}\ne0$ and the generic orbit, in $\mathrm{GSp}_4$ the four symplectic orbits and the filtration constraint leave **no** intermediate non-generic obstruction.) $\square$

*Remark (referee, the filtration hypothesis is essential).* The filtered-extension hypothesis cannot be weakened to "skew $W$-equivariant $N$ with the graded Steinberg arrows". For Klingen $1\rtimes\mathrm{St}_{\mathrm{GL}_2}$ the skew $N$ with diagonal Steinberg entries $a,-a$ and free off-diagonal $x,y$ has $\det=-a^2-xy$, hence rank one when $xy=-a^2$: the parameter of $\mathrm{VIc}\notin\mathrm{JH}(1\rtimes\sigma\mathrm{St}_{\mathrm{GSp}(2)})=\{\mathrm{VIa},\mathrm{VIb}\}$. It is not filtered (a rank-one $N$ is zero on some graded quotient). The lemma is re-derived from Roberts–Schmidt Tables A.1, A.7 and (2.9)–(2.11), with ramified/wild quadratic characters, nonsquare similitudes and primitive/dihedral/triply-imprimitive supercuspidal blocks, in `checks/check_gsp4_lemma39_referee.py` ([referee audit §3](GSP4-FULL-CLOSURE-REFEREE.md#3-lemma-39-re-derived-independently-nonsquare-multipliers-and-wild-inertia)).

**Lemma 3.10 (Exact automorphic non-occurrence vs non-$L^2$ occurrence of wrong-parity packets).**
1. In **Class II (Yoshida)** with $\tau_1\not\simeq\tau_2$ and common central character $\chi^\circ$, no odd-$T$ tensor product $\pi^\circ(T)$ occurs anywhere in $\mathcal A(\mathrm{GSp}_4)$.
2. In **Saito–Kurokawa** $(\tau_0\eta)[1]\boxplus\eta[2]$, **no nonempty** wrong-parity choice $T\subseteq D(\tau_0)$ ($T\ne\varnothing$, $(-1)^{|T|}=-\varepsilon(1/2,\tau_0)$) occurs anywhere in $\mathcal A(\mathrm{GSp}_4)$—not at finite supercuspidal places, not at finite $\xi_v\mathrm{St}$ places, not at finite untwisted $\mathrm{St}$ places, and not at real places! The **only** wrong-parity SK candidate occurring in $\mathcal A(\mathrm{GSp}_4)\setminus L^2_{\mathrm{disc}}$ is $T=\varnothing$ when $\varepsilon(1/2,\tau_0)=-1$.
3. In **Howe–Piatetski–Shapiro** $\eta_1[2]\boxplus\eta_2[2]$ ($\xi=\eta_2/\eta_1\ne1$ quadratic), an odd finite subset $T$ occurs in $\mathcal A(\mathrm{GSp}_4)$ (necessarily outside $L^2_{\mathrm{disc}}$) **iff $\xi_v=1$ at every place $v\in T$** (finite, real, or complex). Any $T$ containing either a finite place with $\xi_v\ne1$ or a real place with $\xi_v=\operatorname{sgn}$ does not occur anywhere in $\mathcal A(\mathrm{GSp}_4)$.

*Proof.* Any $\pi\in\mathcal A(\mathrm{GSp}_4)\setminus L^2_{\mathrm{disc}}$ is a constituent of $\mathrm{Ind}_{P(\mathbf A_F)}^{G(\mathbf A_F)}(\sigma)$ for a cuspidal $\sigma$ on a proper Levi $M\in\{M_B,M_S,M_K\}$ ([Lan79, Prop. 2]), with matching central character and good spin Satake parameters.
(1) For Yoshida, $m_{\mathrm{disc}}=0$ for odd $T$ by [GT19]. Matching $\tau_1\boxplus\tau_2$ rules out $M_B$ and $M_S$ by Jacquet–Shalika [JS81, Thm. 4.4]. On $M_K$ ($\chi_1\boxtimes\tau$), matching spin gives (up to swap) $\tau=\tau_1$ and $\chi_1\tau_1=\tau_2$, while matching central character $\chi^\circ=\omega_{\tau_1}$ forces $\chi_1\omega_{\tau_1}=\omega_{\tau_1}\implies\chi_1=1\implies\tau_2=\tau_1$, contradiction. Thus no proper Levi supports $\pi^\circ(T)$, so $\pi^\circ(T)\notin\mathcal A(\mathrm{GSp}_4)$.
(2) For SK (untwisted to $\tau_0[1]\boxplus1[2]$), Jacquet–Shalika forces the unique proper-Levi cuspidal support $M_S$ with $I_v=(\tau_{0,v}|\det|^{\pm1/2})\rtimes|\cdot|^{\mp1/2}$ (both signs have the same Grothendieck-group constituents). For $T=\varnothing$, $\pi^\circ(\varnothing)$ is the Siegel Langlands quotient and lies in $\mathcal A(\mathrm{GSp}_4)\setminus L^2_{\mathrm{disc}}$. For any $v\in T\subseteq D(\tau_0)$:
- *Finite supercuspidal $\tau_{0,v}$:* $\mathrm{JH}(I_v)=\{\mathrm{XIa},\mathrm{XIb}\}$, excluding supercuspidal $\mathrm{XIa}^*$.
- *Finite $\tau_{0,v}=\xi_v\mathrm{St}$ ($\xi_v\ne1$):* $\mathrm{JH}(I_v)=\{\mathrm{Va},\mathrm{Vb}\}$, excluding supercuspidal $\mathrm{Va}^*$.
- *Finite $\tau_{0,v}=\mathrm{St}$:* By [RS07, Table A.1, Group VI] and Aubert duality, $\mathrm{JH}((\nu^{1/2}\mathrm{St}_{\mathrm{GL}_2})\rtimes\nu^{-1/2})=\{\mathrm{VIa},\mathrm{VIc}\}$, which **excludes $\mathrm{VIb}$** (the SK $-$ member; $\mathrm{VIb}$ lies instead in $(\nu^{1/2}\mathbf1_{\mathrm{GL}_2})\rtimes\nu^{-1/2}=\mathrm{VIb}+\mathrm{VId}$, unavailable since $\tau_0$ is cuspidal on $\mathrm{GL}_2$)!
- *Real $\tau_{0,v}=D(2k-3)$ ($k\ge2$):* Restricting $\mathrm{Ind}_{P_S(\mathbf R)}^{\mathrm{Sp}_4(\mathbf R)}(D(2k-3)|\det|^{1/2})$ to $K=U(2)$ (with $K\cap P_S(\mathbf R)=O(2)$) gives $\mathrm{Ind}_{O(2)}^{U(2)}(\bigoplus_{m\ge k-1}\theta_{2m})$. By Frobenius reciprocity, a $U(2)$-type $V_{(m_1,m_2)}$ ($m_1\ge m_2$) contains $\theta_{2m}$ iff $m_1+m_2$ is even and $m_1-m_2\ge 2m\ge 2k-2$. Thus **every** $U(2)$-type in $I_v$ satisfies $m_1-m_2\ge 2k-2\ge2$, whereas the SK $-$ member $D^{\mathrm{hol}}(k,k)$ has minimal $U(2)$-type $(k,k)$ with $m_1-m_2=0<2k-2$! Hence $D^{\mathrm{hol}}(k,k)\notin\mathrm{JH}(I_v)$ (its two constituents are $D^{\mathrm{gen}}$ and the SK $+$ Langlands quotient, both with minimal $m_1-m_2=2k-2$).

Hence no nonempty wrong-parity $T$ occurs anywhere in $\mathcal A(\mathrm{GSp}_4)$.
(3) For HPS (untwisted to $1[2]\boxplus\xi[2]$), Jacquet–Shalika forces the unique proper-Levi cuspidal support $M_B$ with $\mathrm{Ind}_B^G(\xi\nu\times\xi\rtimes\nu^{-1/2})$ (note $\operatorname{sim}=(\nu^{-1/2})^2(\xi\nu)\xi=\xi^2=1$!) and its $W(C_2)$-conjugates (all sharing the same Grothendieck-group constituents).
- At a finite $v\in T$ with $\xi_v\ne1$: $\pi_v^-=\mathrm{Va}^*$ is supercuspidal $\notin\mathrm{JH}(\mathrm{Ind}_B^G(\xi_v\nu\times\xi_v\rtimes\nu^{-1/2}))=\{\mathrm{Va},\mathrm{Vb},\mathrm{Vc},\mathrm{Vd}\}$.
- At a real $v\in T$ with $\xi_v=\operatorname{sgn}$: the HPS $-$ member $A=D^{\mathrm{hol}}(2,2)$ has 1-dimensional minimal $U(2)$-type $V_{(2,2)}=\det^2$, on which $M_B(\mathbf R)\cap U(2)=\{\operatorname{diag}(\epsilon_1,\epsilon_2):\epsilon_i=\pm1\}$ acts **trivially** ($(\epsilon_1\epsilon_2)^2=1$). In $\mathrm{Ind}_{B(\mathbf R)}^{\mathrm{Sp}_4(\mathbf R)}(\operatorname{sgn}\nu\times\operatorname{sgn})$, $M_B\cap U(2)$ acts by $(\epsilon_1,\epsilon_2)\mapsto\epsilon_1\epsilon_2\ne1$. By Frobenius reciprocity, $\operatorname{Hom}_{U(2)}(V_{(2,2)},\mathrm{Ind}_{B(\mathbf R)}^{\mathrm{Sp}_4(\mathbf R)}(\operatorname{sgn}\nu\times\operatorname{sgn}))=0$, so $A\notin\mathrm{JH}(I_v)$!
- At every place $v\in T$ with $\xi_v=1$ (finite $\mathrm{VIc}$, real $C$, or complex $P_v\oplus u\oplus u^{-1}$): since $\mathbf 1_{\mathrm{GL}_2}$ is a quotient of $\mathrm{Ind}_{B_2}^{\mathrm{GL}_2}(\nu^{1/2}\boxtimes\nu^{-1/2})$, exactness of $\mathrm{Ind}_{P_K}^G(1\boxtimes-)$ exhibits $\pi_v^-\subset\mathrm{Ind}_{P_K}^G(1\boxtimes\mathbf 1_{\mathrm{GL}_2})$ as a constituent of $\mathrm{Ind}_B^G(1\times\nu\rtimes\nu^{-1/2})$ (same Grothendieck constituents as $\nu\times1\rtimes\nu^{-1/2}$). By [Lan79, Prop. 2], every tensor product with $\xi_v=1$ for all $v\in T$ lies in $\mathcal A(\mathrm{GSp}_4)\setminus L^2_{\mathrm{disc}}$. $\square$

**Lemma 3.11 (Equal-weight nonsemisimple WD invariance).** If $\rho\in\mathrm{Par}(\mathrm{GSp}_4)$ has $\rho^{ss}$ pure of a single weight $w$ (equivalently, $\rho^{ss}$ is essentially tempered), then at every finite place $v$ (including $v\mid\ell$),
$$
\iota\,\mathrm{WD}_v(\rho)^{F\text{-ss}}\simeq_{\mathrm{GSp}_4(\mathbf C)}\iota\,\mathrm{WD}_v(\rho^{ss}).
$$

*Proof.* The isobaric $\psi$ matching $\mathrm{spin}\circ\rho$ has every summand of exponent $-w/2\in\{-w/2,-(w+1)/2\}$, so pinned `Gs.Automorphy.agree` ([`NonSemisimple/Statement.lean#L56`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/NonSemisimple/Statement.lean#L56)) gives $\iota\,\mathrm{WD}_v(\rho)^{F\text{-ss}}\simeq\psi.\mathrm{fin}\,v$, and `Place.IsCompatible.semisimple` for $\rho^{ss}$ gives $\psi.\mathrm{fin}\,v\simeq\iota\,\mathrm{WD}_v(\rho^{ss})$; hence $\iota\,\mathrm{WD}_v(\rho)^{F\text{-ss}}\simeq_{\mathrm{GL}_4(\mathbf C)}\iota\,\mathrm{WD}_v(\rho^{ss})$ at every finite place $v$. (Alternatively `Place.IsCompatible.pure`, L97, applies directly to the pure, possibly nonsemisimple, $\rho$.) Both sides carry alternating forms with the same multiplier $\iota\,\mathrm{WD}_v(\mu_\ell)$ by Lemma 3.3(1); Lemma 3.3(2) upgrades linear isomorphism to $\mathrm{GSp}_4(\mathbf C)$-conjugacy. $\square$

---

## 4. Proof of Theorem (A) (Semisimple core & all-place compatibility)

### 4.1 Discrete semisimple classes (Classes I & II)

Classes I (General) and II (Yoshida) are proved over arbitrary number fields $F$ (arbitrary signature, arbitrary square or nonsquare multiplier $\mu_\ell$, singular and nonsingular infinity) in [split-gsp4-discrete-geometric-packets.md, §§2–7](split-gsp4-discrete-geometric-packets.md). We note one simplification from the pinned GL suite: in Class I, the equivalence between an alternating form $B:V\otimes V\to M$ and the constituent $\chi$ in $\Lambda^2\Pi^{\mathrm{ar}}$ (and hence the pole of $L^S(s,\Pi^\circ,\Lambda^2\otimes(\chi^\circ)^{-1})$ at $s=1$ for arbitrary square or nonsquare $\chi^\circ$) is given directly in both directions by `Gq.Signs.squares` ($n=4$, $e=-1$) together with `FunctorialLifts.Lifts` (common real exponent) and Jacquet–Shalika/Brumley nonvanishing on $\Re(s)=1$. Lemma 3.10(1) strengthens the Yoshida parity rule by proving that odd-$T$ tensor products do not occur anywhere in $\mathcal A(\mathrm{GSp}_4)$.

### 4.2 Non-discrete semisimple classes (Classes III–VI)

Let $\rho=(V,B,\mu_\ell)\in\mathrm{Par}^{ss}(\mathrm{GSp}_4)$ lie in Classes III–VI. By Lemma 3.4, $\rho$ determines a minimal proper Levi $M\in\{M_K,M_S,M_B\}$ and an $L$-algebraic cuspidal datum $\sigma$ on $M$ (via `AdicReciprocity.automorphic` applied to each $\mathrm{GL}_1$ and $\mathrm{GL}_2$ factor of $M$, matching central character $\chi$ to $\mu_\ell$ by Lemma 3.4).

- **Local parameters at every place.** At every finite place $v$ (including $v\mid\ell$), `Place.IsCompatible.semisimple` applied to each irreducible block of $V$ gives a linear WD isomorphism $\iota\,\mathrm{WD}_v(\rho)\simeq_{\mathrm{GL}_4}\mathrm{spin}(\mathcal D(\phi_{\sigma_v}))$ preserving $N$ and inertia, while rank-one compatibility gives $\iota\,\mathrm{WD}_v(\mu_\ell)=\operatorname{sim}(\phi_{\sigma_v})$. By Lemma 3.3(1)–(2), this upgrades to $\mathrm{GSp}_4(\mathbf C)$-conjugacy $\iota\,\mathrm{WD}_v(\rho)\simeq_{\mathrm{GSp}_4(\mathbf C)}\mathcal D(\phi_{\sigma_v})$. At every archimedean place $\tau$, `Place.IsCompatible.hodgeTate` and `sign` apply blockwise, and Lemma 3.3(3) gives $\mathrm{GSp}_4(\mathbf C)$-conjugacy $\iota\rho(c_\tau)\sim\phi_{\sigma_\tau}(j)D_\tau$ even when the blocks have unequal weights and $\mu_\ell$ is nonsquare.
- **Ordinary $L$-packet occurrence.**
  - *Not essentially tempered* (unequal block weights): By Lemma 3.7(1), every local $L$-packet $\Pi_{\phi_{\sigma_v}}$ is the singleton Langlands quotient $\pi_v^{\mathrm{LQ}}$ of $\mathrm{Ind}_{P(F_v)}^{G(F_v)}(\sigma_v)$ (spherical a.e.). By [Lan79, Prop. 2], $\pi_\rho^{\mathrm{LQ}}=\bigotimes'_v\pi_v^{\mathrm{LQ}}$ is an actual irreducible automorphic representation in $\mathrm{AR}^L(\mathrm{GSp}_4)$, matching $\phi_{\sigma_v}$ at every finite and archimedean place by [GT11, Main Theorem] and [Lan73].
  - *Essentially tempered* (all blocks of common weight $w=w_\mu/2$): Untwist by $|\operatorname{sim}|^{w/2}$ to make $\sigma^\circ$ unitary tempered on $M$. By Lemma 3.8(1)–(3), $\mathrm{Ind}_{P(F_v)}^{G(F_v)}(\sigma_v^\circ)$ is irreducible outside $D(\rho)$ and splits as $\Pi_v^+\oplus\Pi_v^-=\Pi_{\phi_{\sigma_v^\circ}}$ on the finite set $D(\rho)$ (which is nonempty only in Classes III and equal-weight IVa, where $D(\rho)=\{v:\chi_{1,v}^\circ=1\text{ and }\tau_v^\circ\text{ d.s.}\}$). Hence $\mathrm{Ind}_{P(\mathbf A_F)}^{G(\mathbf A_F)}(\sigma^\circ)=\bigoplus_{T\subseteq D(\rho)}\Pi^\circ(T)$, so **every** $T\subseteq D(\rho)$ yields an actual irreducible automorphic representation $\pi^{\mathrm{ar}}(T)=\Pi^\circ(T)|\operatorname{sim}|^{-w/2}\in\mathrm{AR}^L(\mathrm{GSp}_4)$ (continuous-spectrum fibre, $m_{\mathrm{disc}}=0$), with all-place parameter $\phi_{\sigma_v}$ by [GT11, Main Theorem] and [She82].
- **Independence of $\ell$.** Follows immediately from `Place.Independence` applied to each irreducible block and $\mu_\ell$, together with Lemma 3.2(2) and Lemma 3.3(2). Together with Lemma 3.5, this proves Theorem (A). $\square$

---

## 5. Complete arbitrary-number-field closure of the four CAP / residual elliptic types

This section closes all four non-tempered elliptic Arthur types over **arbitrary number fields $F$** (all signatures $(r_1,r_2)$, all algebraic twists, all shifts $w\in\mathbf Z$, and all complex as well as real and finite places). Throughout, write $P_v=\nu_v^{1/2}\oplus\nu_v^{-1/2}$ ($N=0$ at finite $v$), $S_v=(\operatorname{diag}(\nu_v^{1/2},\nu_v^{-1/2}),E_{12})$ at finite $v$, $I_a=\operatorname{Ind}_{W_{\mathbf C}}^{W_{\mathbf R}}(z/|z|)^a$ ($a>0$) at real $v$, and $u(z)=z/|z|$ at complex $v$.

### 5.1 Saito–Kurokawa packets (type (d)) over arbitrary number fields

Let $F$ be **any** number field, $w\in\mathbf Z$, and $\rho=(V,B,\mu_\ell)\in\mathrm{Par}^{ss}(\mathrm{GSp}_4)$ satisfying the SK eligibility test of §1.2:
$$
V=R\oplus\eta_\ell\oplus\eta_\ell(-1),\qquad
w(R)=w,\quad w(\eta_\ell)=w-1,\quad \mu_\ell=\eta_\ell^2(-1)=\det R,
\tag{5.1}
$$
with $R$ irreducible of dimension $2$. Put $R_0:=R\otimes\eta_\ell^{-1}$; then $R_0$ is irreducible geometric of weight $1$ with $\det R_0=\mathbf Q_\ell(-1)$. Under pinned `AdicReciprocity`:
- $\eta_\ell$ corresponds to an algebraic Hecke character $A_\eta=\eta\nu_F^{-(w-1)/2}$ for a unique unitary Hecke character $\eta$ (not necessarily of finite order when $r_2>0$!);
- $R_0$ corresponds to an $L$-algebraic cuspidal $A_0=\tau_0|\det|^{-1/2}$ on $\mathrm{GL}_2(\mathbf A_F)$ with $\tau_0$ unitary cuspidal, everywhere tempered (`Place.IsCompatible.pure`), and $\omega_{\tau_0}=1$.

The unitary global Arthur parameter is $\psi=(\tau_0\eta)[1]\boxplus\eta[2]$ with central character $\chi^\circ=\eta^2$, and the arithmetic twist is $\pi^{\mathrm{ar}}(T)=\pi^\circ(T)|\operatorname{sim}|^{-w/2}$.

**Proposition 5.1 (Archimedean structure over arbitrary $F$).**
1. If $r_1(F)>0$, then $w$ is necessarily **odd**, and at every real place $v$ of $F$, $\tau_{0,v}$ is automatically a discrete series $I_{2k_v-3}$ ($k_v\ge2$, $2k_v-3$ odd). In particular, every real place belongs to $D(\tau_0)$, with doubleton $\{I_{2k_v-3}\oplus P_\infty\ (+),\ I_{2k_v-3}\oplus I_1\ (-)\}$ (twisted by $\eta_v$).
2. At every complex place $v$ of $F$, $\phi_{\tau_{0,v}}(z)=(z/|z|)^{a_v}\oplus(z/|z|)^{-a_v}$ with $a_v\ge1$ **odd**, while $\eta_v(z)=(z/|z|)^{m_v}$ with $m_v\equiv w-1\pmod2$. In particular, when $r_1(F)=0$, $w$ may be **even or odd**. Every complex place lies **outside** $D(\tau_0)$: the local SK packet is a **singleton** (the Siegel Langlands quotient with ordinary spin $\eta_v(\phi_{\tau_{0,v}}\oplus P_v)$). Moreover, the local root number at every complex place is $\varepsilon(1/2,\tau_{0,v})=(-1)^{a_v}=-1$.

*Proof.* (1) At a real place $v$, $\eta_v|_{\mathbf C^\times}(z)=|z|^{2it}$ has no angular part, so $A_{\eta,v}(z)=(z\bar z)^{-(w-1)/2+it}$ is algebraic iff $t=0$ and $(w-1)/2\in\mathbf Z$, i.e. $w$ is odd. For $R_0$ (weight $1$, odd!), the Hodge–Tate weights $(p,q)\in\mathbf Z^2$ satisfy $p+q=1$, so $p\ne q$; this excludes real principal series (which require $p=q$, even weight) and forces $\phi_{\tau_{0,v}}=I_{2k_v-3}$ ($2k_v-3=|2p-1|\ge1$ odd). The real doubleton is [Sch18, Table 2] and [Sch17, §§2.5, 3.2–3.3].
(2) At a complex place $v$, $\phi_{\tau_{0,v}}|\cdot|^{-1/2}$ has $z$- and $\bar z$-exponents $(\pm a_v-1)/2\in\mathbf Z$, forcing $a_v$ odd; similarly $(\pm m_v-(w-1))/2\in\mathbf Z$ forces $m_v\equiv w-1\pmod2$. On $W_{\mathbf C}=\mathbf C^\times$, $\phi_{\tau_{0,v}}$ is a sum of two characters with product $1$, so $Z_{\mathrm{Sp}_4}(\psi_v)=\mathbf C^\times\times\mathrm O_1$ and $S_{\psi_v}=\pi_0((\mathbf C^\times\times\mathrm O_1)/\Delta\mu_2)=1$. By Mœglin–Renard [MR18, Thm. 10.1] (parabolic induction from $\mathrm{GL}_1(\mathbf C)\times\mathrm{SO}_3(\mathbf C)$ of the singleton unipotent packet $\mathbf 1_{\mathrm{SO}_3}$), the local complex SK packet is the irreducible singleton Langlands quotient. Finally, by Tate's functional equation $\varepsilon(1/2,\chi,\psi_v)\varepsilon(1/2,\chi^{-1},\psi_v)=\chi(-1)$ applied to $\chi(z)=(z/|z|)^{a_v}$, $\varepsilon(1/2,\tau_{0,v})=(-1)^{a_v}=-1$ (independent of $\psi_v$ since $\omega_{\tau_0}=1$). $\square$

**Theorem 5.2 (General-field Saito–Kurokawa multiplicity and empty-packet criterion).** Let $D(\tau_0)$ be the finite set of finite and real places of $F$ where $\tau_{0,v}$ is square-integrable modulo center (including all real places and no complex places). For $T\subseteq D(\tau_0)$, let $\pi^\circ(T)$ take the negative local member of [split-gsp4-cap-kummer.md, §2.3] (twisted by $\eta_v$) precisely on $T$. Then over **any** number field $F$:
$$
m_{\mathrm{disc}}(T)=\frac{1+\varepsilon(1/2,\tau_0)(-1)^{|T|}}{2},\qquad
m_{\mathrm{cusp}}(T)=m_{\mathrm{disc}}(T)\,\mathbf1_{\{T\ne\varnothing\ \text{or}\ L(1/2,\tau_0)=0\}}.
\tag{5.2}
$$
An occurring $T=\varnothing$ is residual iff $L(1/2,\tau_0)\ne0$, and every occurring $T\ne\varnothing$ is cuspidal. **In particular, $\Pi_\psi^{\mathrm{disc}}$ is empty (zero discrete members) if and only if $D(\tau_0)=\varnothing$ and $\varepsilon(1/2,\tau_0)=-1$.**

*Proof.* Untwisting by $\eta\circ\operatorname{sim}$ reduces to $\psi_0=\tau_0[1]\boxplus1[2]$ on $\mathrm{PGSp}_4\simeq\mathrm{SO}_5$. By [GT19, Rem. 6.1.8(d), Thm. 7.4.1] (or independently of G1 via theta lifting from $\widetilde{\mathrm{SL}}_2$ and Waldspurger's theorem in Gan [Gan08, Thm. 5.1] and Schmidt [Sch05]), $\mathcal S_\psi=C_2$, $\epsilon_\psi=\varepsilon(1/2,\tau_0)$, local packets are doubletons precisely on $D(\tau_0)$ (with the global generator nontrivial on $S_{\psi_v}=C_2$ for $v\in D(\tau_0)$), giving $m_{\mathrm{disc}}(T)$. For residuality over an arbitrary number field $F$: on the Siegel parabolic $P_S$, $\widehat{\mathfrak n}_S=\mathrm{std}_2\oplus\det$, so the intertwining operator $M(w_S,s)$ on $\mathcal I_S(s)=(\tau_0|\det|^s)\rtimes|\cdot|^{-s}$ has unramified factor
$$
\frac{L^S(s,\tau_0)\zeta_F^S(2s)}{L^S(1+s,\tau_0)\zeta_F^S(1+2s)}.
$$
At $s=1/2$, $\zeta_F^S(2s)$ has a simple pole while $L^S(3/2,\tau_0)\zeta_F^S(2)$ is finite and nonzero, and at every bad place $v\in S$ the normalized local intertwining operator is holomorphic and nonzero at $s=1/2$ by temperedness of $\tau_{0,v}$ ([Kim95], [Gan08, §5], [Sch18, Lemma 3.1]). Thus the Eisenstein series has a square-integrable residue at $s=1/2$ iff $L(1/2,\tau_0)\ne0$, realizing $\pi^\circ(\varnothing)$ residually. Conversely, by the constant-term argument of [gsp4-soudry-principal.md, §2.2] and Jacquet–Shalika, any residual member in $\Pi_{\psi_0}$ must embed in $(\tau_0|\det|^{-1/2})\rtimes|\cdot|^{1/2}$, whose unique irreducible subrepresentation is the dual of the Langlands quotient, namely $\pi^\circ(\varnothing)$. Multiplicity one forces all other occurring members to be cuspidal. When $D(\tau_0)=\varnothing$ and $\varepsilon(1/2,\tau_0)=-1$, the sole subset $T=\varnothing$ fails $(-1)^0=-1$, so $\Pi_\psi^{\mathrm{disc}}=\varnothing$. $\square$

### 5.2 Howe–Piatetski–Shapiro packets (type (e)) over arbitrary number fields

Let $F$ be **any** number field, $w\in\mathbf Z$, and $\rho=(V,B,\mu_\ell)\in\mathrm{Par}^{ss}(\mathrm{GSp}_4)$ satisfying the HPS eligibility test of §1.2:
$$
V=\eta_{1,\ell}\oplus\eta_{1,\ell}(-1)\oplus\eta_{2,\ell}\oplus\eta_{2,\ell}(-1),\qquad
\eta_{2,\ell}=\xi_\ell\eta_{1,\ell}\ (\xi_\ell\ne1\text{ quad.}),\quad
w(\eta_{1,\ell})=w-1,\quad \mu_\ell=\eta_{1,\ell}^2(-1).
\tag{5.3}
$$
Here $\eta_{1,\ell}$ corresponds to $A_1=\eta_1\nu_F^{-(w-1)/2}$ for a unitary Hecke character $\eta_1$ (arbitrary infinity type $m_v\equiv w-1\pmod2$ at complex places; $w$ odd if $r_1>0$), and $\eta_2=\xi\eta_1$. The unitary Arthur parameter is $\psi=\eta_1[2]\boxplus\eta_2[2]$ ($\chi^\circ=\eta_1^2$).

**Theorem 5.3 (General-field Howe–Piatetski–Shapiro packets, including complex doubletons).**
1. At **every** place $v$ of $F$ (finite, real, **and complex**), the local HPS Arthur packet is a **doubleton** $\{\pi_v^+,\pi_v^-\}$:
   - *Finite, $\xi_v\ne1$:* $\eta_{1,v}\cdot\mathrm{Vd}$ ($+$, spin $\eta_{1,v}(P_v\oplus\xi_v P_v)$, $N=0$) and $\eta_{1,v}\cdot\mathrm{Va}^*$ ($-$, spin $\eta_{1,v}(S_v\oplus\xi_v S_v)$, $\operatorname{rank}N=2$).
   - *Finite, $\xi_v=1$:* $\eta_{1,v}\cdot\mathrm{VId}$ ($+$, spin $2\eta_{1,v}P_v$, $N=0$) and $\eta_{1,v}\cdot\mathrm{VIc}$ ($-$, spin $\eta_{1,v}(P_v\oplus S_v)$, $\operatorname{rank}N=1$).
   - *Real, $\xi_v=\operatorname{sgn}$:* $\eta_{1,v}\cdot H$ ($+$, spin $\eta_{1,v}(P_\infty\oplus\operatorname{sgn}P_\infty)$) and $\eta_{1,v}\cdot A$ ($-$, spin $\eta_{1,v}(I_1\oplus I_1)$).
   - *Real, $\xi_v=1$:* $\eta_{1,v}\cdot D$ ($+$, spin $2\eta_{1,v}P_\infty$) and $\eta_{1,v}\cdot C$ ($-$, spin $\eta_{1,v}(P_\infty\oplus I_1)$).
   - **Complex (automatically $\xi_v=1$):** base ($+$, spin $2\eta_{1,v}P_v$) and negative ($-$, spin $\eta_{1,v}(P_v\oplus u\oplus u^{-1})$).
2. For any finite set $T$ of places of $F$ (allowed to include finite, real, and complex places),
$$
m_{\mathrm{disc}}(T)=\frac{1+(-1)^{|T|}}{2},\qquad
m_{\mathrm{cusp}}(T)=m_{\mathrm{disc}}(T)\,\mathbf1_{\{T\ne\varnothing\}},
\tag{5.4}
$$
and $T=\varnothing$ is the unique residual member ($m_{\mathrm{res}}(\varnothing)=1$).

*Proof.* Untwist by $\eta_1\circ\operatorname{sim}$ to $1[2]\boxplus\xi[2]$ on $\mathrm{PGSp}_4\simeq\mathrm{SO}_5$. By [GT19, Rem. 6.1.8(e), Thm. 7.4.1], $\mathcal S_\psi=C_2$ and $\epsilon_\psi=1$. At every place $v$ with $\xi_v=1$ (including every complex place, since $\mathbf C^\times$ has no nontrivial quadratic character), the local parameter is $1[2]\oplus1[2]$ with multiplicity space $\mathrm O_2(\mathbf C)$, and the global generator $s=\operatorname{diag}(I_2,-I_2)$ acts as a reflection of determinant $-1$, hence projects nontrivially to $S_{\psi_v}=C_2$. Finite and real doubletons are [Sch18, Table 1]; complex doubletons are Mœglin–Renard [MR18, Ex. 7.12 ($m=1$), Thm. 10.1 & §10.1]. This gives $m_{\mathrm{disc}}(T)$.

To prove cuspidality of all nonempty even $T$ and residuality of $T=\varnothing$ over an arbitrary number field $F$ (even when $T$ consists solely of places where $\xi_v=1$, including complex places!): by Kim [Kim95] (and [Sch18, Lemmas 1.2 & 2.1]), the iterated residue of the Borel Eisenstein series for $\xi\nu\times\xi\rtimes\nu^{-1/2}$ realizes $\pi^\circ(\varnothing)$ residually. Conversely, suppose $\pi^\circ(T)$ is residual; by Jacquet–Shalika, its minimal constant-term Levi cannot be $M_S$ or $M_K$ (no cuspidal $\mathrm{GL}_2$ has two-character spin), so it must embed in $\mathrm{Ind}_B^G(\chi_1\times\chi_2\rtimes\sigma)$ with $\operatorname{sim}=\sigma^2\chi_1\chi_2=1$ and real exponents $(s_1,s_2)=(\Re\chi_1,\Re\chi_2)$ in Langlands' **strict negative dual cone** $s_1<0$ and $s_1+s_2<0$ (dual to the simple coroots $\alpha_1^\vee=f_1-f_2$, $\alpha_2^\vee=f_2$). Matching the spin exponent multiset $\{\tfrac12,\tfrac12,-\tfrac12,-\tfrac12\}$ gives $(s_1,s_2)\in\{(\pm1,0),(0,\pm1)\}$, of which **$(-1,0)$ is the unique strict solution**; matching the spin characters $\{\nu^{\pm1/2},\xi\nu^{\pm1/2}\}$ with $\operatorname{sim}=1$ forces $(\chi_1,\chi_2,\sigma)=(\xi\nu^{-1},\xi,\nu^{1/2})$ (or its $\xi$-twist $(\xi\nu^{-1},\xi,\xi\nu^{1/2})$, which has the exact same induction in $\mathrm{GSp}_4$). Thus $\pi^\circ(T)$ embeds in $\mathrm{Ind}_B^G(\xi\nu^{-1}\times\xi\rtimes\nu^{1/2})$. At every place $v$ (finite with $\xi_v\ne1$ or $\xi_v=1$, real, or complex), the opposite module $\mathrm{Ind}_B^G(\xi_v\nu\times\xi_v\rtimes\nu^{-1/2})=\mathrm{Ind}_{P_K}^G(\xi_v\nu\boxtimes\nu^{-1/2}(\xi_v\times1))$ is a standard Langlands module (since $\xi_v\times1$ is irreducible unitary on $\mathrm{GL}_2(F_v)$!), so it has a **unique** irreducible Langlands quotient $\pi_v^+$. By duality, $\mathrm{Ind}_B^G(\xi_v\nu^{-1}\times\xi_v\rtimes\nu^{1/2})$ has **unique** irreducible subrepresentation $\pi_v^+$, forcing $T=\varnothing$. Multiplicity one gives cuspidality for all nonempty even $T$.

**Remark 5.3a (Why SK, HPS, and Principal require no auxiliary square-multiplier assumption).** In $\widehat G=\mathrm{GSp}_4(\mathbf C)$, any Arthur parameter containing a block $\eta[2]$ or $\eta[4]$ automatically has similitude $\chi^\circ=\det(\eta[2])=\eta^2$ (resp. $\operatorname{sim}(\eta[4])=\eta^2$). Hence $\chi^\circ$ is a global Hecke square by group theory alone, and on the arithmetic side $\eta_\ell$ (corresponding to $\eta\nu_F^{-(w-1)/2}$) is already given as a lower-weight summand of $V^{\mathrm{ev}}$ (no square root of $\chi^\circ$ or algebraicity of $\eta$ itself is assumed—indeed over totally imaginary $F$ with $w$ even, $\eta$ can be non-algebraic while $\eta_\ell$ is geometric). Nonsquare multipliers occur genuinely in General (a), Yoshida (b), Soudry (c), and non-elliptic Degenerate Klingen (n5), all of which are handled without any square-multiplier hypothesis. $\square$

### 5.3 Soudry packets (type (c)) over arbitrary number fields

Let $F$ be **any** number field, $w\in\mathbf Z$, and $\rho=(V,B,\mu_\ell)\in\mathrm{Par}^{ss}(\mathrm{GSp}_4)$ satisfying the Soudry eligibility test of §1.2:
$$
V=U\oplus U(-1),\qquad w(U)=w-1,\quad \mu_\ell=\lambda_\ell(-1),\quad \det U=\lambda_\ell\xi_\ell,\quad U\otimes\xi_\ell\simeq U
\tag{5.5}
$$
for an irreducible $U$ of dimension $2$ and nontrivial quadratic $\xi_\ell$ (cutting out a quadratic extension $E/F$ with involution $c$). By Clifford theory and rank-one reciprocity (as in [gsp4-soudry-principal.md, §4.1]), $U=\operatorname{Ind}_E^F\theta_\ell$ for a geometric character $\theta_\ell$ of $E$ corresponding to $\Theta=\theta\nu_E^{-(w-1)/2}$ with $\theta$ unitary, $\theta^c\ne\theta$, and $\theta|_{C_F}=\chi^\circ$ (where $\chi^\circ\nu_F^{-(w-1)}$ corresponds to $\lambda_\ell$, and $\chi^\circ$ may be **nonsquare**!). Conversely, by `Gq.Signs.squares` ($n=2$, $e=+1$) and [GT19, Rem. 6.1.8(c)], every $L$-algebraic Soudry parameter $\pi[2]$ ($\pi=\mathrm{AI}_{E/F}\theta$, $\theta^c\ne\theta$, $\theta|_{C_F}=\chi^\circ$) yields such $(V,B,\mu_\ell)$ (including necessity of algebraicity of $\Theta$, proved in [gsp4-soudry-principal.md, §4.1]).

**Theorem 5.4 (General-field Soudry packets, including nonsquare multipliers).** Set $D(\theta)=\{v:\theta_v^c=\theta_v\}$ (finite, real, or complex; possibly infinite). Every place $v\notin D(\theta)$ has a singleton local packet (base entry $U_v\otimes P_v$); every place $v\in D(\theta)$ has a doubleton $\{\pi_v^+,\pi_v^-\}$ given by the complete finite, real (including the nonsquare $j=1$ limit and nonsquare reducible row), and complex tables of [gsp4-soudry-principal.md, §3](gsp4-soudry-principal.md#3-ordinary-parameters-of-local-soudry-members). For every finite subset $T\subseteq D(\theta)$:
$$
m_{\mathrm{disc}}(\Pi_T)=1,\qquad m_{\mathrm{cusp}}(\Pi_T)=\mathbf1_{T\ne\varnothing},
$$
and $\Pi_\varnothing$ is the unique residual member (proved for arbitrary square or nonsquare $\chi^\circ$ in [gsp4-soudry-principal.md, §2](gsp4-soudry-principal.md#2-soudry-occurrence-and-the-unique-residual-product) via Hundley–Sayag rank-one intertwining and constant terms, with **no** Selmer hypothesis). $\square$

### 5.4 Principal packets (type (f)) over arbitrary number fields

For $\rho=(V,B,\mu_\ell)\in\mathrm{Par}^{ss}(\mathrm{GSp}_4)$ with $V=A_\ell\otimes(1\oplus\varepsilon_\ell^{-1}\oplus\varepsilon_\ell^{-2}\oplus\varepsilon_\ell^{-3})$, $\mu_\ell=A_\ell^2(-3)$, $w(A_\ell)=w-3$ (equivalently $\eta\nu_F^{-(w-3)/2}$ algebraic for unitary $\eta$, $\chi^\circ=\eta^2$), [gsp4-soudry-principal.md, §6.1–6.2](gsp4-soudry-principal.md#6-the-principal-parameter-eta4) proves over every number field $F$ (by strong approximation for $\mathrm{Sp}_4$) that every local packet is a singleton and the global discrete packet consists solely of $\eta\circ\operatorname{sim}$ (residual, $m_{\mathrm{res}}=1$, $m_{\mathrm{cusp}}=0$), with ordinary spin $\eta_v(\nu_v^{3/2}\oplus\nu_v^{1/2}\oplus\nu_v^{-1/2}\oplus\nu_v^{-3/2})$ ($N=0$) everywhere. Note that over totally imaginary $F$, $w$ may be even (if $\eta_v$ has odd angular exponents at every complex place), giving $L$-algebraic unitary principal representations!

---

## 6. Proof of Theorem (B) (All automorphic constituents & nonsemisimple `own`)

### 6.1 Proof of (B1) and (B2)

Let $\pi\in\mathrm{AR}^L(\mathrm{GSp}_4)$ be arbitrary.
- **Case 1: $\pi$ is essentially discrete.** Twist by the unique $s\in\mathbf R$ such that $\omega_{\pi^\circ}=\omega_\pi\nu_F^{2s}$ is trivial on $\mathbf R_{>0}$, so $\pi^\circ\in L^2_{\mathrm{disc}}(\mathrm{GSp}_4,\chi^\circ)$. By [GT19, Thm. 7.4.1 & Rem. 6.1.8], $\pi^\circ$ belongs to a unique elliptic Arthur parameter $\psi$ among the six types (a)–(f) and a unique finite enhancement set $T$ obeying the global sign rule. By Lemma 3.6, $L$-algebraicity of $\pi$ forces $L$-algebraicity of the evaluated spin transfer $\Pi_\psi|\det|^{-s}$ (in particular $w:=2s\in\mathbf Z$ because the sum of conjugate Hodge exponents of $\pi$ is integral!), so $(\psi,w)\in\Psi^{\mathrm{alg}}(\mathrm{GSp}_4)$. By `AdicReciprocity.galois` and `Gq.Signs.squares` (and Lemma 3.5), $(\psi,w)$ determines the unique semisimple geometric parameter $\rho_\pi=V^{\mathrm{ev}}_{\psi,w}\in\mathrm{Par}^{ss}(\mathrm{GSp}_4)$ Satake-matching $\pi$ with multiplier $\mu_{\pi,\ell}$.
- **Case 2: $\pi$ is non-discrete.** By [Lan79, Prop. 2] and [BJ79, §4], $\pi$ is an irreducible constituent of $\mathrm{Ind}_{P(\mathbf A_F)}^{G(\mathbf A_F)}(\sigma)$ for a cuspidal automorphic representation $\sigma$ of a proper standard Levi $M\in\{M_S,M_K,M_B\}$. By Lemma 3.8 of [PGL-FULL-CLOSURE.md], the infinitesimal character of $\mathrm{Ind}_P^G(\sigma)$ equals that of $\pi$, so the spin parameters of $\sigma$ on $\widehat M$ (Lemma 3.4) are $L$-algebraic on every $\mathrm{GL}_1$ and $\mathrm{GL}_2$ factor. Applying `AdicReciprocity.galois` to each factor yields $\rho_\pi\in\mathrm{Par}^{ss}(\mathrm{GSp}_4)$ (Classes III–VI) Satake-matching $\pi$ with multiplier $\mu_{\pi,\ell}$. Uniqueness of $\rho_\pi$ up to $\mathrm{GSp}_4$-conjugacy follows from Chebotarev, Brauer–Nesbitt, weak approximation for $\omega_\pi$, and Lemma 3.2(2) (uniqueness of $B$ for fixed $(V^{ss},\mu_\ell)$).

**(B2)** follows from Lemma 3.10 (no non-discrete constituents in Classes I–II; exact occurrence of induced constituents and CAP members in Classes III–VI), [Lan79, Prop. 2] (Eisenstein direction), Flath factorization, and the local trace/Hodge-type/conjugation rules of [PGL-FULL-CLOSURE.md, (B2)] combined with Lemma 3.3(3).

### 6.2 Proof of (B3) (Nonsemisimple `own` packet attachment)

Let $\rho=(V,B,\mu_\ell)\in\mathrm{Par}(\mathrm{GSp}_4)$ be **any** geometric representation, possibly nonsemisimple.
1. By Lemma 3.2(1), $\rho^{ss}\in\mathrm{Par}^{ss}(\mathrm{GSp}_4)$ is well-defined and unique. By Lemma 3.3(1), $\phi_{\rho,v}=\iota\,\mathrm{WD}_v(\rho)^{F\text{-ss}}$ is a valid local $\mathrm{GSp}_4(\mathbf C)$-parameter at every finite place $v$ (including $v\mid\ell$). Outside the finite set of places where $\rho$ is ramified (or divides $\ell$) and the finite set where $\operatorname{rank}(N_{\rho,v}^k)>\operatorname{rank}(N_{\rho^{ss},v}^k)$ (since $\rho$ is unramified a.e., $N_{\rho,v}=0$ a.e.), $\phi_{\rho,v}\simeq_{\mathrm{GSp}_4}\phi_{\rho^{ss},v}$.
2. **Nonemptiness and finiteness of $\Pi^{\mathrm{own}}_\rho$.**
   - *If $\rho^{ss}$ is essentially tempered* (pure of one weight $w$: Classes I, II, III, IVb, and equal-weight IVa, V, VI): By Lemma 3.11, $\phi_{\rho,v}\simeq_{\mathrm{GSp}_4(\mathbf C)}\phi_{\rho^{ss},v}$ at **every** finite place $v$. Thus $\Pi^{\mathrm{own}}_\rho=\Pi^{\mathrm{ord,aut}}_{\rho^{ss}}$, which is nonempty (always containing the generic/all-positive member $\pi^{\mathrm{ar}}(\varnothing)$!) and finite of size $\le 2^{|D(\rho^{ss})|}$.
   - *If $\rho^{ss}$ is not essentially tempered* (unequal block weights: Classes IVa, V, VI): By Lemma 3.4, $\rho^{ss}$ determines a minimal proper-Levi cuspidal datum $(M,\sigma)$, whose local component $\sigma_v$ at every finite $v$ is generic (supercuspidal, twisted Steinberg, or irreducible principal series on $\mathrm{GL}_2$, or a character on $M_B$). Choose a self-dual Galois composition series of $\rho$ (Lemma 3.2(1); irreducible pieces as in `Gs.Automorphy.series`, L48–49). By `Gs.Automorphy.exact` (`NonSemisimple/Statement.lean#L50-L52`), at every finite place $v$, $\mathrm{WD}_v(\rho)$ is filtered by the $\mathrm{WD}_v$ of these irreducible constituents of $\rho^{ss}$ (a GL-filtration; it is self-dual because $\mathrm{WD}_v$ is a tensor functor compatible with the pairing, Lemma 3.3(1) and `Gq.Local.pair`/`contragredient`/`subquotient`), so $\phi_{\rho,v}$ has associated graded $\mathcal D(\phi_{\sigma_v})$ (retaining $N_{\sigma_v}$ on the graded pieces and full $W_{F_v}$-action including inertia). By **Lemma 3.9** (exhaustive original-Levi Sally–Tadić / Roberts–Schmidt theorem across all four nilpotent orbits), at every finite place $v$ the local $L$-packet $\Pi_{\phi_{\rho,v}}$ contains a canonical constituent $\pi_{\rho,v}^{\mathrm{ind}}\in\mathrm{JH}(\mathrm{Ind}_{P(F_v)}^{G(F_v)}(\sigma_v))$ of the **original** Levi induction (spherical for a.a. $v$), with **no additional local admissibility restriction**! Choosing the unique Langlands quotient $\pi_{\rho,\tau}^{\mathrm{LQ}}$ at each archimedean $\tau$ (Lemma 3.7(1)), [Lan79, Prop. 2] produces the actual irreducible automorphic representation
     $$
     \pi_\rho^{\mathrm{ind}}:=\Bigl(\bigotimes\nolimits'_{v<\infty}\pi_{\rho,v}^{\mathrm{ind}}\Bigr)\otimes\Bigl(\bigotimes\nolimits_{\tau\mid\infty}\pi_{\rho,\tau}^{\mathrm{LQ}}\Bigr)\in\Pi^{\mathrm{own}}_\rho\subset\mathrm{AR}^L(\mathrm{GSp}_4),
     $$
     completely **unconditionally on Gate G1**! Since $|\Pi_{\phi_{\rho,v}}|\le2$ at every finite $v$, $|\Pi_{\phi_{\rho,v}}|=1$ for a.a. $v$, and $|\Pi_{\phi_{\rho^{ss},\tau}}|=1$ at every $\tau\mid\infty$, the set $\Pi^{\mathrm{own}}_\rho$ is finite and nonempty.
3. **Exact equivalence (1.5).** If $\Pi^{\mathrm{own}}_\rho=\Pi^{\mathrm{own}}_{\rho'}$, pick any $\pi\in\Pi^{\mathrm{own}}_\rho$; then $\iota\,\mathrm{WD}_v(\rho)^{F\text{-ss}}\simeq\mathcal D(\phi_{\pi_v})\simeq\iota\,\mathrm{WD}_v(\rho')^{F\text{-ss}}$ for every finite $v$. Conversely, if the finite F-semisimplified WD pairs agree at every finite $v$, then at all unramified places Frobenius characteristic polynomials and multipliers agree, so Chebotarev, Brauer–Nesbitt, and Lemma 3.2(2) force $\rho^{ss}\simeq_{\mathrm{GSp}_4}\rho'^{ss}$; hence the archimedean packets $\Pi_{\phi_{\rho^{ss},\tau}}$ also coincide, giving $\Pi^{\mathrm{own}}_\rho=\Pi^{\mathrm{own}}_{\rho'}$.
4. **CAP overlap.** Immediate from the definition of $\Pi^{\mathrm{own}}_\rho$, since at every finite negative place $v\in T_{\mathrm{fin}}$ of an occurring CAP member $\pi^{\mathrm{ar}}(T)$ with $T_\infty=\varnothing$, $\pi^{\mathrm{ar}}(T)_v\in\Pi_{\phi_{\rho,v}}$ and $\pi^{\mathrm{ar}}(T)_\tau\in\Pi_{\phi_{\rho^{ss},\tau}}$. This proves Theorem (B). $\square$

---

## 7. Proof of Theorem (C) (Complete $L^2$ spectrum and multiplicities)

**Theorem 7.1 (Complete Arthur-type atlas for split $\mathrm{GSp}_4$ over any number field $F$).** Fixing unitary central character $\chi^\circ$ trivial on $\mathbf R_{>0}$ (and arithmetic shift $w\in\mathbf Z$ with $w_\mu=2w$), the eleven algebraic Arthur types exhaust the $L$-algebraic $L^2_{\mathrm{disc}}$ and $L^2_{\mathrm{cont}}$ fibres as follows:

| Type | Unitary parameter $\psi$ | Global $\mathcal S_\psi,\ \epsilon_\psi$ | Doubleton set $D$ | Actual $L^2$ occurrence & multiplicity |
|---|---|---|---|---|
| **(a) General** | $\Pi^\circ[1]$, $\chi^\circ$-symplectic $\mathrm{GL}_4$ cusp | $1,\ +1$ | Finite & real $v$: $U_v\oplus U'_v$ irred., $\det=m_v$ | $L^2_{\mathrm{cusp}}$: all $T\subseteq D$, $m=1$ ($2^{|D|}$ cusps) |
| **(b) Yoshida** | $\tau_1[1]\boxplus\tau_2[1]$, $\tau_1\not\simeq\tau_2$, $\omega_{\tau_i}=\chi^\circ$ | $C_2,\ +1$ | Same ($D$ finite) | $L^2_{\mathrm{cusp}}$: even $T\subseteq D$, $m=1$; odd $T\notin\mathcal A(G)$ |
| **(c) Soudry** | $\pi[2]$, $\pi=\mathrm{AI}_{E/F}\theta$, $\theta^c\ne\theta$, $\theta|_{C_F}=\chi^\circ$ | $1,\ +1$ | $\{v:\theta_v^c=\theta_v\}$ (fin/real/cplx) | $L^2_{\mathrm{disc}}$: all finite $T\subseteq D$, $m=1$; $\varnothing$ res., $T\ne\varnothing$ cusp. |
| **(d) SK** | $(\tau_0\eta)[1]\boxplus\eta[2]$, $\omega_{\tau_0}=1$, $\eta^2=\chi^\circ$ | $C_2,\ \varepsilon(\tfrac12,\tau_0)$ | Fin & real $v$: $\tau_{0,v}$ d.s. (all real, no cplx) | $L^2_{\mathrm{disc}}$: $(-1)^{|T|}=\varepsilon(\tfrac12,\tau_0)$, $m=1$; $\varnothing$ res. iff $L(\tfrac12,\tau_0)\ne0$; **empty iff $D=\varnothing,\ \varepsilon=-1$** |
| **(e) HPS** | $\eta_1[2]\boxplus\eta_2[2]$, $\eta_1\ne\eta_2$, $\eta_i^2=\chi^\circ$ | $C_2,\ +1$ | **All places** of $F$ (fin/real/cplx) | $L^2_{\mathrm{disc}}$: all finite even $T$, $m=1$; $\varnothing$ res., $T\ne\varnothing$ cusp. |
| **(f) Principal** | $\eta[4]$, $\eta^2=\chi^\circ$ | $1,\ +1$ | $\varnothing$ | $L^2_{\mathrm{res}}$: $\eta\circ\operatorname{sim}$, $m=1$ ($m_{\mathrm{cusp}}=0$) |
| **(n1) Klingen rep.** | $\tau[1]\boxplus\tau[1]$, $\omega_\tau=\chi^\circ$ | $C_2$ (non-ell.) | Fin & real $v$: $\tau_v$ d.s. | $L^2_{\mathrm{cont}}$ fibre: splits as $\bigoplus_{T\subseteq D}\Pi(T)$ (no parity) |
| **(n2) Klingen other** | $\tau[1]\boxplus(\chi_1\tau)[1]$, $\chi_1\ne1$ unit. | $1$ | $\{v:\chi_{1,v}=1,\ \tau_v\text{ d.s.}\}$ (finite) | $L^2_{\mathrm{cont}}$ fibre: splits as $\bigoplus_{T\subseteq D}\Pi(T)$ (no parity) |
| **(n3) Siegel / Borel** | Tempered $\sigma$ on $M_S$ or $M_B$ | $1$ | $\varnothing$ | $L^2_{\mathrm{cont}}$ fibre: irreducible everywhere |
| **(n4) Deg. Siegel** | $(\chi_0\lambda)[2]\boxplus\chi_0[1]\boxplus(\chi_0\lambda^2)[1]$ | $1$ | $\varnothing$ | $L^2_{\mathrm{cont}}$ fibre: irreducible everywhere |
| **(n5) Deg. Klingen** | $\eta[2]\boxplus(\chi_1\eta)[2]$ ($\operatorname{sim}=\chi_1\eta^2$, any unit. $\chi_1$) | $C_2$ ($\chi_1=1$) or $1$ | $\{v:\chi_{1,v}=1\}$ (all if $\chi_1=1$; may be $\infty$) | $L^2_{\mathrm{cont}}$ fibre: splits as $\bigoplus_{T\subseteq D\text{ fin.}}\Pi(T)$ (no parity) |

*Proof.* The discrete spectrum (a)–(f) is Gee–Taïbi [GT19, Thm. 7.4.1 & Rem. 6.1.8] combined with §4.1 and §5.1–5.4. For $L^2_{\mathrm{cont}}$, Langlands' spectral decomposition [Lan76, MW95] gives $L^2_{\mathrm{cont}}=\bigoplus_{[M,\sigma]}\int_{i\mathfrak a_M^*}^\oplus \mathrm{Ind}_P^G(\sigma_\lambda)\,d\lambda$, where $M\in\{M_S,M_K,M_B\}$ and $\sigma$ is a unitary discrete-spectrum representation of $M$. By Mœglin–Waldspurger [MW89] for $\mathrm{GL}_2$, the discrete spectrum of $\mathrm{GL}_2$ consists precisely of cuspidal representations $\tau$ (parameter $\tau[1]$) and one-dimensional characters $\lambda\circ\det$ (parameter $\lambda[2]$). Evaluating the three Levi spin maps of Lemma 3.4 on these discrete Levi data yields precisely types (n1)–(n5) (noting that for quadratic $\chi_1\ne1$, degenerate Klingen $\chi_1\boxtimes(\eta\circ\det)$ has **nonsquare** central character $\chi_1\eta^2$, cleanly separated from elliptic HPS of central character $\eta^2$!). Lemma 3.8 gives the exact fibre decomposition of every unitary induction at every place (finite, real, and complex). Because $L$-algebraicity restricts the continuous parameter $\lambda\in i\mathfrak a_M^*$ to a discrete set (Lemma 3.8 of [PGL-FULL-CLOSURE.md]), the $L$-algebraic continuous fibres form a null set in the direct integral; each irreducible summand occurs as an actual automorphic representation in $\mathcal A(\mathrm{GSp}_4)$ by [Lan79, Prop. 2]. $\square$

---

## 8. Proof of Theorem (D) ($C$-algebraic normalization)

By Lemma 3.1(2), $T_{1/2}:\pi\mapsto\pi\otimes|\operatorname{sim}|^{1/2}$ is an internal bijection $\mathrm{AR}^C(\mathrm{GSp}_4)\xrightarrow{\sim}\mathrm{AR}^L(\mathrm{GSp}_4)$ preserving cuspidality, parabolic induction, constituents, and (up to shifting $\chi\mapsto\chi\nu_F$) $L^2$ occurrence and multiplicities. Running Theorems (A)–(C) on the image of $T_{1/2}$ yields (D-ii) verbatim: a geometric $\rho=(V,B,\mu_\ell)$ matches a $C$-algebraic $\pi$ via $\mathcal D(\phi_{\pi_v})\otimes|\cdot|_v^{1/2}\simeq_{\mathrm{GSp}_4(\mathbf C)}\iota\,\mathrm{WD}_v(\rho)^{F\text{-ss}}$ and $\operatorname{sim}(\phi_{\pi_v})\cdot|\cdot|_v=\iota\,\mathrm{WD}_v(\mu_\ell)$. Lemma 3.1(3) identifies this with Buzzard–Gee's $C$-group ${}^C\mathrm{GSp}_4$-parameters $\tilde\rho$ with $d\circ\tilde\rho=\varepsilon_\ell$. Note that unlike $\mathrm{PGL}_{2m}$ (where no $C$-algebraic parameter is a twist of an $L$-algebraic one), for $\mathrm{GSp}_4$ the unitary representation $\pi^\circ$ of an $L$-algebraic parameter $(\psi,w)$ is itself $L$-algebraic when $w$ is even and $C$-algebraic when $w$ is odd! $\square$

---

## 9. Nonsemisimple geometric realizations (exact criteria, no assumed Selmer vanishing)

Every CAP member already possesses its decorated semisimple support $\rho=V^{\mathrm{ev}}_{\psi,w}$ and its actual global Arthur packet $\Pi_\psi$ unconditionally on any Selmer hypothesis (§5). We now give the **exact** theory of **nonsemisimple** geometric realizations $\widetilde V\in\mathrm{Par}(\mathrm{GSp}_4)$ matching the actual ordinary finite WD pairs $\mathcal D(\phi_{\pi^{\mathrm{ar}}(T)_v})$ at **every finite place $v$ (including $v\mid\ell$)**, with multiplier $\mu_\ell$.

### 9.1 Unconditional all-field Kummer realization for SK, HPS, and Principal

**Theorem 9.1 (Unconditional SK and HPS geometric realization over every number field).** Let $F$ be **any** number field and $\ell$ **any** prime.
1. *(Saito–Kurokawa)* For every $L$-algebraic SK datum (5.1) and every finite set $S=T_{\mathrm{fin}}\subseteq D(\tau_0)_{\mathrm{fin}}$, there exists $a\in F^\times$ with valuation support $S$ (by finiteness of $\mathrm{Cl}(F)$), and the geometric symplectic representation
   $$
   \widetilde V_{\ell,T}:=\eta_\ell\otimes(R_0\oplus W_a),\qquad
   0\to\mathbf Q_\ell\to W_a\to\mathbf Q_\ell(-1)\to0,
   $$
   has multiplier $\mu_\ell=\eta_\ell^2(-1)$, semisimplification (5.1), and satisfies $\iota\,\mathrm{WD}_v(\widetilde V_{\ell,T})^{F\text{-ss}}\simeq_{\mathrm{GSp}_4(\mathbf C)}\mathcal D(\phi_{\pi^{\mathrm{ar}}(T)_v})$ at **every finite place $v$, including $v\mid\ell$**.
2. *(Howe–Piatetski–Shapiro)* For every $L$-algebraic HPS datum (5.3) and every finite set $S=T_{\mathrm{fin}}$ of finite places, set $S_1=S$ and $S_2=\{v\in S:\xi_v\ne1\}$, choose $a_1,a_2\in F^\times$ with valuation supports $S_1,S_2$, and put
   $$
   \widetilde V_{\ell,T}:=\eta_{1,\ell}\otimes(W_{a_1}\oplus\xi_\ell W_{a_2}).
   $$
   Then $\widetilde V_{\ell,T}$ is geometric with multiplier $\mu_\ell=\eta_{1,\ell}^2(-1)$, semisimplification (5.3), and matches $\mathcal D(\phi_{\pi^{\mathrm{ar}}(T)_v})$ in $\mathrm{GSp}_4(\mathbf C)$ at **every finite place $v$, including $v\mid\ell$**.
3. *(Principal)* For every $L$-algebraic principal datum $V^{\mathrm{ev}}=A_\ell\otimes(1\oplus\varepsilon_\ell^{-1}\oplus\varepsilon_\ell^{-2}\oplus\varepsilon_\ell^{-3})$, $V^{\mathrm{ev}}$ itself realizes all finite WD pairs ($N=0$), and by Soulé's theorem $h_f^1(F,\mathbf Q_\ell(3))=r_1(F)+r_2(F)$ ([gsp4-soudry-principal.md, §6.3]), there is an $(r_1+r_2)$-dimensional space of globally nonsplit crystalline realizations $A_\ell\otimes(W\oplus L(-1)\oplus L(-2))$ with the exact same finite WD pairs everywhere.

*Proof.* The Kummer lemma [split-gsp4-cap-kummer.md, Lemma 3.2] (using only finiteness of $\mathrm{Cl}(F)$ away from $\ell$, and Berger/Brinon–Conrad semistable Kummer theory at $v\mid\ell$) requires **no** totally real hypothesis on $F$ and **no** finite-order hypothesis on $\eta_\ell$ or $\eta_{1,\ell}$: tensoring by an arbitrary geometric character $\eta_\ell$ (or $\eta_{1,\ell}$) preserves de Rhamness, multiplies the alternating form by $\eta_\ell^2$, and twists WD by $\mathrm{WD}_v(\eta_\ell)$ at every finite place including $v\mid\ell$ (`Gq.Local.twist`). Lemma 3.3(2) upgrades linear WD isomorphism to $\mathrm{GSp}_4(\mathbf C)$-conjugacy. $\square$

### 9.2 Unconditional all-field realization of scalar principal-support Steinberg/Klingen/Siegel cuts

**Proposition 9.2 (All-field principal-support nilpotent cuts).** Let $F$ be any number field, $\ell$ any prime, $A_\ell$ any geometric character of $F$, and $S$ any finite set of finite places (including places above $\ell$). Choose $m\in F^\times$ with valuation support $S$, and let $W_m$ be the geometric Kummer extension $0\to L\to W_m\to L(-1)\to0$. Then:
1. **(Type IVa, $\mathrm{St}_{\mathrm{GSp}_4}$, orbit $(4)$):** $A_\ell\otimes\operatorname{Sym}^3(W_m)$ is geometric of dimension $4$, carries a canonical perfect **alternating** pairing with multiplier $A_\ell^2(-3)$ (since $\operatorname{Sym}^3$ of a $2$-dimensional symplectic space is symplectic!), and realizes $\mathrm{St}_{\mathrm{GSp}_4}$ (Jordan partition $(4)$) precisely on $S$ and the trivial representation (IVd, $N=0$) at every finite $v\notin S$, including $v\mid\ell$.
2. **(Type IVb, Klingen Steinberg, orbit $(2,2)$):** $A_\ell\otimes(W_m\oplus W_m(-2))$ with hyperbolic cross-pairing $W_m^\vee\otimes L(-3)\simeq W_m(-2)$ is geometric with multiplier $A_\ell^2(-3)$, realizing IVb (partition $(2,2)$) precisely on $S$ and IVd outside $S$.
3. **(Type IVc, Siegel Steinberg, orbit $(2,1,1)$):** $A_\ell\otimes(L\oplus W_m(-1)\oplus L(-3))$ with orthogonal sum of pairings on $L\oplus L(-3)$ and $W_m(-1)$ is geometric with multiplier $A_\ell^2(-3)$, realizing IVc (partition $(2,1,1)$) precisely on $S$ and IVd outside $S$.

*Proof.* At $v\in S$ (including $v\mid\ell$), $W_m$ is semistable with rank-one $N$ on the basis $\{e_1,e_2\}$ ($Ne_2=c_v e_1$, $c_v\ne0$, $Ne_1=0$). On the monomial basis $\{e_1^3,e_1^2e_2,e_1e_2^2,e_2^3\}$ of $\operatorname{Sym}^3(W_m)$, the induced derivation $N_{\operatorname{Sym}^3}$ sends $e_2^3\mapsto 3c_v e_1e_2^2\mapsto 6c_v^2 e_1^2e_2\mapsto 6c_v^3 e_1^3\mapsto0$, a single Jordan block of length $4$ (valid in characteristic zero for every $\ell$). The alternating pairing on $\operatorname{Sym}^3(W_m)$ induced from $\langle e_1,e_2\rangle=1$ has matrix $\operatorname{antidiag}(1,-1/3,1/3,-1)$ (skew-symmetric, nondegenerate, multiplier $(\det W_m)^3=L(-3)$). At $v\notin S$, $W_m$ is unramified/crystalline ($N=0$), and symmetric powers and Tate twists preserve unramified and crystalline representations. Parts (2) and (3) are immediate from $\det W_m=L(-1)$ and $W_m^\vee\simeq W_m(1)$. $\square$

### 9.3 Exact Poitou–Tate realization criterion for Soudry (no Selmer vanishing assumed)

For a Soudry datum (5.5) with $\alpha=\theta_\ell/\theta_\ell^c$ and finite negative set $S=T_{\mathrm{fin}}\subseteq D(\theta)_{\mathrm{fin}}$, let $S_E$ be the places of $E$ above $S$, let $\mathcal R_u=H_g^1(E_u,\alpha(1))/H_f^1(E_u,\alpha(1))\simeq k$ for $u\in S_E$, and let
$$
L:H_f^1(E,\alpha^{-1})\longrightarrow\bigoplus_{u\in S_E} H_f^1(E_u,\alpha^{-1})/H_e^1(E_u,\alpha^{-1})\simeq\Bigl(\bigoplus_{u\in S_E}\mathcal R_u\Bigr)^\vee
$$
be the Bloch–Kato localization map modulo local $H_e^1$. For each split $v\in S$ with $u,u^c\mid v$, let $L_{\widehat v}$ be obtained by deleting the two coordinates above $v$.

**Theorem 9.3 (Exact Soudry nonsemisimple realization criterion — [gsp4-soudry-principal.md, Thm. 4.2] & [SOUDRY-CYCLOTOMIC-ADDENDUM.md]).** Over **any** number field $F$ and **any** prime $\ell$, allowing a finite coefficient extension, the Soudry member $\Pi_T$ admits a geometric symplectic realization matching all finite WD pairs (including $v\mid\ell$) with multiplier $\mu_\ell$ **if and only if**
$$
\operatorname{rank}(L)-\operatorname{rank}(L_{\widehat v})\le1\qquad\text{for every split }v\in S.
\tag{9.1}
$$
Equivalently, the annihilator $B_T=(\operatorname{im}L)^\perp$ projects nontrivially onto $\mathcal R_u\oplus\mathcal R_{u^c}$ for every split $v\in S$.

- **Unconditional positive ranges (zero Selmer assumption):**
  1. $S$ contains no split places: scalar Kummer $\widetilde V=U\otimes W_a$ works for every $F,\ell$ ([gsp4-soudry-principal.md, §4.2]).
  2. $\alpha=\theta_\ell/\theta_\ell^c$ has finite image: twisted $S$-unit Kummer works for every $F,\ell$ ([gsp4-soudry-principal.md, §4.4]).
  3. Regular CM ($F=E^+$ totally real, nonzero common-parity exponents of $\theta/\theta^c$) with $E\not\subset F(\mu_{\ell^\infty})$ (Newton–Thorne [NT23, Thm. 5.7] kills $H_f^1(E,\alpha^{-1})$, giving smooth irreducible rational coarse fibre of dimension $[F:\mathbf Q]-2+2|S|$), or cyclotomic descent from a CM subfield $K\not\subset K^+(\mu_{\ell^\infty})$ with $\operatorname{Gal}(E/K)$ elementary abelian $2$-group ([SOUDRY-CYCLOTOMIC-ADDENDUM.md]). In the regular CM case even without knowing $H_f^1(E,\alpha^{-1})=0$, every component of the nonempty reduced coarse fibre has dimension $[F:\mathbf Q]-2+2|S|+\dim\ker L$.

### 9.4 General one-step non-isobaric realization and the archimedean boundary

For an arbitrary one-step extension $0\to W_1\to V\to W_2\to0$ in $\mathrm{Par}(\mathrm{GSp}_4)$ (where $W_1\subset V$ is Lagrangian, $W_2=W_1^\vee\otimes\mu_\ell$, and the extension class lies in $H^1(F,\operatorname{Sym}^2 W_1\otimes\mu_\ell^{-1})$), the exact same Poitou–Tate duality as [PGL-FULL-CLOSURE.md, Thm. 8.2] identifies the achievable monodromy tuples with $\operatorname{Ann}(\mathrm{loc}_S H^1_{\Lambda^\perp}(F,(\operatorname{Sym}^2 W_1\otimes\mu_\ell^{-1})^\vee(1)))$. Finally, at archimedean negative places $v\in T_\infty$ of SK, HPS, or Soudry, **no** finite Kummer or Selmer extension changes the archimedean Weil parameter: by Lemma 3.6, the Hodge–Tate multisets $\{p_i\},\{q_i\}$ are identical for $+$ and $-$ members, so the archimedean label $T_\infty$ is genuinely part of the decorated enhancement datum.

---

## 10. Diagnostic controls (minimal examples D1–D7)

**D1 (F3: non-unitary induced outside $L^2$).** Over $F=\mathbf Q$, take $\rho=\varepsilon_\ell^2\oplus\varepsilon_\ell\oplus\varepsilon_\ell^{-1}\oplus\varepsilon_\ell^{-2}$ with $\mu_\ell=1$ (Class VI, non-Arthur). The minimal Levi is the Borel $M_B$ with $\chi_1=|\cdot|^3$, $\chi_2=|\cdot|$, $\chi_0=|\cdot|^{-2}$ (check spin: $|\cdot|^{-2},|\cdot|^{-1},|\cdot|,|\cdot|^2$, $\operatorname{sim}=1$). Its unique Langlands quotient $\pi_\rho^{\mathrm{LQ}}\in\mathrm{AR}^L(\mathrm{GSp}_4)$ is an actual automorphic representation, is NOT unitary (real exponents $\pm2,\pm1$), and lies outside both $L^2_{\mathrm{disc}}$ and $L^2_{\mathrm{cont}}$.

**D2 (F3 — NEW unconditional empty discrete SK packet over $F=\mathbf Q(\sqrt{-15})$).** Let $F=\mathbf Q(\sqrt{-15})$ ($h_F=2$, nonprincipal prime $\mathfrak p_2=(2,\tfrac{1+\sqrt{-15}}{2})$) and let $E=\mathbf Q(\sqrt{-3},\sqrt5)$ be its Hilbert class field (unramified quadratic over $F$, with nonidentity $c\in\operatorname{Gal}(E/F)$ negating both $\sqrt{-3}$ and $\sqrt5$).
- *Units and class number of $E$:* $E^+=\mathbf Q(\sqrt5)$ has fundamental unit $u_0=\tfrac{1+\sqrt5}{2}$ of mixed real signs, so $\pm u_0$ is not totally positive; also $i\notin E$ (its three quadratic subfields are $\mathbf Q(\sqrt{-3}),\mathbf Q(\sqrt5),\mathbf Q(\sqrt{-15})$). Thus Hasse's unit index is $Q_E=1$ and $\mathcal O_E^\times=\langle\zeta_6,u_0\rangle$. Multiplying the class number formulas for $L(1,\chi_{-3}),L(1,\chi_{-15}),L(1,\chi_5)$ gives $h_E=1$. Moreover, $\alpha=\tfrac{\sqrt5+\sqrt{-3}}{2}\in\mathcal O_E$ satisfies $\alpha^2=\tfrac{1+\sqrt{-15}}{2}$, $N_{E/\mathbf Q}(\alpha)=4$, $\alpha\mathcal O_E=\mathfrak p_2\mathcal O_E$, and $\alpha^c=-\alpha$.
- *Explicit unitary Hecke character $\theta$ of $E$:* The prime $p=241$ splits completely in $E$ ($103^2\equiv5$, $31^2\equiv-3\pmod{241}$). Pick a prime $v_0\mid241$ of $F$, splitting as $v_0=w_0w_0^c$ in $E$. Let $\chi_{w_0}:\mathbf F_{241}^\times\to\{\pm1,\pm i\}$ be the quartic character sending primitive root $7\mapsto i$. Define $\theta$ unramified outside $\{w_0,w_0^c,\infty\}$, with $\theta_{w_0}|_{\mathcal O_{w_0}^\times}=\chi_{w_0}$, $\theta_{w_0^c}|_{\mathcal O_{w_0^c}^\times}=\chi_{w_0}^{-1}$, and $\theta_\infty(z_1,z_2)=(z_1/|z_1|)^3(\bar z_2/|z_2|)^3$.
  - On $\mathcal O_E^\times$: $\theta_\infty(\zeta_6)=\zeta_6^6=1$ and $\chi_{w_0}(\zeta_6/\zeta_6^c)=\chi_{w_0}(\zeta_3)=i^{80}=1$; $\theta_\infty(u_0)=(+1)^3(-1)^3=-1$ and $u_0/u_0^c=-u_0^2\equiv188\equiv7^{14}\pmod{241}$ gives $\chi_{w_0}(u_0/u_0^c)=i^{14}=-1$. Thus $\theta$ is trivial on $\mathcal O_E^\times$, and since $h_E=1$ it defines a unique unitary Hecke character $\theta$ of $E$!
  - On $C_F$: trivial on $F_\infty^\times$ and $\prod_v\mathcal O_{F,v}^\times$, and on $\mathfrak p_2\mathcal O_E=(\alpha)$: $\theta(\mathfrak p_2\mathcal O_E)=\theta_\infty(\alpha)^{-1}\chi_{w_0}(\alpha/\alpha^c)^{-1}=(-1)^{-1}\chi_{w_0}(-1)^{-1}=(-1)(+1)=-1=\xi_{E/F}(\mathfrak p_2)$ (since $\chi_{w_0}(-1)=i^{120}=+1$). Hence $\theta|_{C_F}=\xi_{E/F}$ on all of $C_F$!
- *The SK packet:* Since $\theta^c\ne\theta$ (at $\infty$), $\tau_0=\mathrm{AI}_{E/F}(\theta)$ is unconditionally unitary cuspidal on $\mathrm{GL}_2(\mathbf A_F)$ with $\omega_{\tau_0}=1$ and $\tau_0|\det|^{-1/2}$ $L$-algebraic (complex angular exponent $a_\infty=3$, odd). Every finite component of $\tau_0$ is unramified (away from $v_0$) or split principal series $\theta_{w_0}\times\theta_{w_0}^{-1}$ (at $v_0$), and $\infty$ is complex, so **$D(\tau_0)=\varnothing$**. The global root number is
  $$
  \varepsilon(1/2,\tau_0)=\varepsilon(1/2,\tau_{0,\infty})\cdot\varepsilon(1/2,\tau_{0,v_0})=(-1)^3\cdot\chi_{w_0}(-1)=(-1)(+1)=-1.
  $$
  Therefore, for the explicit geometric SK parameter $V^{\mathrm{ev}}=(\operatorname{Ind}_E^F\theta_\ell)\oplus\mathbf1\oplus\mathbf Q_\ell(-1)$ ($\mu_\ell=\mathbf Q_\ell(-1)$, $w=1$) over $F=\mathbf Q(\sqrt{-15})$, **Theorem 5.2 gives $\Pi_\psi^{\mathrm{disc}}=\varnothing$ (zero discrete members!)**, while the base Langlands quotient $\pi^\circ(\varnothing)$ still exists in $\mathcal A(\mathrm{GSp}_4)\setminus L^2_{\mathrm{disc}}$.

**D3 (Non-occurrence vs non-$L^2$ occurrence of wrong-parity packets — corrected negative controls).**
- *Yoshida non-occurrence:* For $11.\mathrm{a}3$ and $11.\mathrm{a}3\otimes\chi_5$ over $\mathbf Q$ ([gsp4-yoshida.md, §5]), $D=\{11,\infty\}$; the odd choice $T=\{11\}$ has $m_{\mathrm{disc}}=0$ and by Lemma 3.10(1) does not occur anywhere in $\mathcal A(\mathrm{GSp}_4)$.
- *SK wrong-parity total non-occurrence for $T\ne\varnothing$:* For $11.\mathrm{a}3$ over $\mathbf Q$ ($\tau_{11}=\mathrm{St}$, $\varepsilon(1/2,\tau)=+1$, $D=\{11,\infty\}$):
  - $T=\{11\}$ (odd, $\pi_{11}=\mathrm{VIb}$): by Lemma 3.10(2), $\mathrm{VIb}\notin\mathrm{JH}((\nu^{1/2}\mathrm{St}_{\mathrm{GL}_2})\rtimes\nu^{-1/2})=\{\mathrm{VIa},\mathrm{VIc}\}$, so $\pi^\circ(\{11\})\notin\mathcal A(\mathrm{GSp}_4)$ at all!
  - $T=\{\infty\}$ (odd, $\pi_\infty=D^{\mathrm{hol}}(2,2)$): by Lemma 3.10(2), every $U(2)$-type in $(D(1)\nu^{1/2})\rtimes\nu^{-1/2}$ has $m_1-m_2\ge2>0$, excluding $(2,2)$, so $\pi^\circ(\{\infty\})\notin\mathcal A(\mathrm{GSp}_4)$ at all!
- *HPS split between non-automorphic and non-$L^2$:* For $1[2]\boxplus\chi_5[2]$ over $\mathbf Q$ ([split-gsp4-cap-kummer.md, §5.3]) and $1[2]\boxplus\chi_{-4}[2]$ over $\mathbf Q$ ($\chi_{-4,\infty}=\operatorname{sgn}$):
  - $T=\{3\}$ for $\chi_5$ ($\chi_5(3)=-1$, $\pi_3=\mathrm{Va}^*$ supercuspidal): by Lemma 3.10(3), $\pi^\circ(\{3\})\notin\mathcal A(\mathrm{GSp}_4)$.
  - $T=\{\infty\}$ for $\chi_{-4}$ ($\chi_{-4,\infty}=\operatorname{sgn}$, $\pi_\infty=A=D^{\mathrm{hol}}(2,2)$): by Lemma 3.10(3), $M_B\cap U(2)$ acts trivially on $V_{(2,2)}$ vs nontrivially on $\operatorname{sgn}\nu\times\operatorname{sgn}$, so $\pi^\circ(\{\infty\})\notin\mathcal A(\mathrm{GSp}_4)$!
  - $T=\{11\}$ for $\chi_5$ ($\chi_5(11)=+1$, $\pi_{11}=\mathrm{VIc}$): $m_{\mathrm{disc}}=0$, yet by Lemma 3.10(3), $\pi^\circ(\{11\})\in\mathcal A(\mathrm{GSp}_4)\setminus L^2_{\mathrm{disc}}$ is an actual non-$L^2$ constituent of the Borel induction!
- *Original-Levi nonsemisimple negative controls (Lemma 3.9):* On Siegel $(\nu^{3/2}\mathrm{St}_{\mathrm{GL}_2})\rtimes\nu^{-3/2}=\mathrm{IVa}+\mathrm{IVc}$, **IVb** (orbit $(2,2)$) is absent from $\mathrm{JH}$ and provably excluded as a filtered symplectic WD extension by $b\ne0$ on $R_v=S_2$. On Klingen $\nu\rtimes\mathrm{St}_{\mathrm{GL}_2}=\mathrm{IIIa}$, symplectic skew-adjointness forces $N_v^2=0$ identically (killing the non-symplectic $(3,1)$ orbit) and conjugates every filtered extension back to $S_2\oplus\nu S_2$.

**D4 (F4: multiplier sensitivity — Yoshida vs Klingen and $D_{10}$).**
- Take $V=U\oplus(U\otimes\chi_5)$ over $\mathbf Q$, where $U=H^1(E_{11.\mathrm{a}3},\overline{\mathbf Q}_\ell)$ ($\det U=\mathbf Q_\ell(-1)$). With multiplier $\mu_1=\mathbf Q_\ell(-1)$, $(V,B_1,\mu_1)$ is **Class II (Yoshida)** with $D=\{11,\infty\}$ and **even parity** ($2$ cusps in $L^2_{\mathrm{cusp}}$). With multiplier $\mu_2=\chi_5(-1)$, $(V,B_2,\mu_2)$ is **Class IVa (Klingen $\chi_5\boxtimes\tau_{11}$)** with $D'=\{v:\chi_5(v)=1,\ \tau_{11,v}\text{ d.s.}\}=\{11,\infty\}$ and **NO parity restriction** (all $4$ members occur in $L^2_{\mathrm{cont}}$!). Same underlying 4-dim $\Gamma_{\mathbf Q}$-module $V$, completely different automorphic spectrum and parity law!
- Same phenomenon in Class VI: on $V=1\oplus\varepsilon_\ell^{-1}\oplus\chi_5\oplus\chi_5\varepsilon_\ell^{-1}$, multiplier $\mu_1=\varepsilon_\ell^{-1}$ gives elliptic **HPS (e)** (doubletons everywhere, even parity in $L^2_{\mathrm{disc}}$), whereas nonsquare multiplier $\mu_2=\chi_5\varepsilon_\ell^{-1}$ gives non-elliptic **Degenerate Klingen (n5)** $\chi_5\boxtimes\mathbf 1_{\mathrm{GL}_2}$ (singletons where $\chi_5(v)=-1$, doubletons where $\chi_5(v)=+1$, no parity restriction in $L^2_{\mathrm{cont}}$).
- The $D_{10}$ pair $\tau_1=\mathrm{AI}_{E/F}\theta$, $\tau_2=\mathrm{AI}_{E/F}\theta^2$ over $F=\mathbf Q(\sqrt5)$ ([split-gsp4-discrete-geometric-packets.md, §8]) satisfies $\tau_i^\vee\simeq\tau_i$ and $\omega_{\tau_1\boxplus\tau_2}=1$ yet has no $\mathrm{GSp}_4$ Yoshida lift for multiplier $1$ (only for multiplier $\eta_{E/F}$).

**D5 (F2: uncountable nonsemisimple fibres).** The HPS member $1[2]\boxplus\chi_5[2]$, $T=\{3,11\}$ has a 3-dimensional coarse fibre over every $\overline{\mathbf Q}_\ell$ and a 3-parameter $19$-adic open set of pairwise globally inequivalent absolutely indecomposable representations that are $\mathrm{Sp}_4(\mathbf Q_{19})$-conjugate at every decomposition group ([hps-kummer-fibre.md, Thms. A–B]); regular CM Soudry members have $(d-2+2s)$-dimensional coarse fibres ([gsp4-soudry-extension-fibre.md]); principal $\eta[4]$ has an $(r_1+r_2)$-dimensional crystalline extension space (§9.1(3)). All map to the same finite-WD packet $\Pi^{\mathrm{own}}_\rho$.

**D6 (F5: $L$-algebraicity vs $C$-algebraicity).** Over $\mathbf Q$, $\mathbf 1_{\mathrm{GSp}_4}$ has spin exponents $\{\pm\tfrac32,\pm\tfrac12\}$ and is $C$-algebraic only (matching $\varepsilon_\ell^2\oplus\varepsilon_\ell\oplus1\oplus\varepsilon_\ell^{-1}$ under $T_{1/2}$ / ${}^C\mathrm{GSp}_4$). Over $F=\mathbf Q(i)$ ($h_F=1$, $\mathcal O_F^\times=\langle i\rangle$), pick the prime $v_0=(2+i)\mid5$ (where $i\equiv3\pmod{2+i}$) and the quartic character $\chi_{v_0}:\mathbf F_5^\times\to\{\pm1,\pm i\}$ sending $3\mapsto-i$ (so $\chi_{v_0}(i)=-i=(i/|i|)^{-1}$). Setting $\eta_\infty(z)=z/|z|$, $\eta_{v_0}|_{\mathcal O_{v_0}^\times}=\chi_{v_0}$, and unramified elsewhere defines a unitary Hecke character $\eta$ of $\mathbf Q(i)$ whose unitary principal representation $\eta\circ\operatorname{sim}$ has complex Hodge types $(1,2),(0,1),(-1,0),(-2,-1)\in\mathbf Z^2$ — **unitary AND $L$-algebraic** ($w=0$)!

**D7 (Degenerate Klingen continuous-spectrum doubletons).** For $\psi=1[2]\boxplus1[2]$ (type (n5) with $\chi_1=1$, $w=1$) over any number field $F$, $D(1)$ is the set of **all** places of $F$, and $\mathrm{Ind}_{P_K}^G(1\boxtimes\mathbf 1_{\mathrm{GL}_2})=\bigoplus_{T\text{ finite}}\Pi(T)$ has every finite subset $T$ occurring in the continuous-spectrum fibre with no parity restriction (contrasted with HPS $1[2]\boxplus\xi[2]$, which imposes even parity $|T|\equiv0\pmod2$ in $L^2_{\mathrm{disc}}$). For $\psi=1[2]\boxplus\chi_1[2]$ with $\chi_1$ of order $3$, $D(\chi_1)=\{v:\chi_{1,v}=1\}$ is still infinite (density $1/3$ of finite places plus all archimedean places), giving $\bigoplus_{T\subseteq D(\chi_1)\text{ fin.}}\Pi(T)$ in $L^2_{\mathrm{cont}}$ with no parity restriction!

---

## 11. Completion-contract audit, minimal remaining gates, and closure strategy

### 11.1 Audit against `COMPLETION-CRITERIA.md`

| Contract test | Status in this dossier | Exact remaining gate (if any) |
|---|---|---|
| **1. Domain and coverage** | **Discharged.** Split $\mathrm{GSp}_4$, all number fields $F$, all $\ell,\iota$, all square & nonsquare multipliers (even & odd weight), both $L$- and $C$-algebraic via $T_{1/2}$/${}^C\mathrm{GSp}_4$, all 7 semisimple classes, all 6 elliptic + 5 non-elliptic Arthur types, all induced/non-isobaric constituents, and all nonsemisimple geometric $\rho$. Excluded naive statements are proved false (§10). | None on domain or formulation. |
| **2. Two directions** | **Discharged conditionally on `gln` + G1.** Actual automorphic realizations in both directions across all discrete, residual, continuous, and constituent strata; exact empty-discrete-SK criterion (Thm. 5.2); exact non-occurrence of disallowed Yoshida/CAP candidates (Lemma 3.10). | **Gate G1** (see §11.2) for the `[GT19]` discrete multiplicity subset. |
| **3. Local–global compatibility** | **Discharged.** All finite places (including $v\mid\ell$ via $D_{\mathrm{pst}}$ and `Gq.Local`) with full Frobenius-semisimplified WD, $N$, inertia, and similitude; all real and complex places (including singular walls/origin, nonsquare multipliers, multi-weight real conjugation); independence of $\ell$. | None (archimedean negative Arthur labels are handled via the decorated enhancement $T$, proved unavoidable in §9.4/D6). |
| **4. Packets and multiplicity** | **Discharged conditionally on G1.** Exact $S_{\phi_v},S_{\psi_v},\mathcal S_\psi,\epsilon_\psi$, exact $m_{\mathrm{disc}},m_{\mathrm{cusp}},m_{\mathrm{res}}$ across all 6 elliptic types and exact fibre decompositions across all 5 non-elliptic types; exact equivalence (1.5) for $\Pi^{\mathrm{own}}_\rho$. | **Gate G1** (see §11.2). |
| **5. Dependencies** | **Fully audited.** Pinned `gln` clauses (§2) and published theorems (§13) verified with hypotheses discharged. No Selmer vanishing assumed. | **Gate G1** (external stabilization prerequisite in [GT19, p. 472]); **Gate G2** (optional Selmer strengthening for split-negative Soudry outside unconditional ranges). |
| **6. Lean** | **Partial (`▒`).** Existing checked pieces: `ReductiveReciprocity.lean` (fixed-multiplier isometry), `PERIOD_TRANSPORT.md` (abstract period transport), `HPSKummer.lean`, `SoudryResidue.lean`. Full downstream theorem not yet built. | **Gate G4** (interface in §11.4). |

### 11.2 Precise minimal remaining gates (G1–G4)

- **Gate G1 (The sole mathematical gate for Stage-1 `#` — exact primary-source stabilization chain shared with the odd-SO lane).**
  - *Exact stabilization chain (imported verbatim from the audited odd-$\mathrm{SO}_{2n+1}$ chain in `review/neon-odd-so-arthur-closure`, `SPLIT-ODD-SO-ARTHUR-CLOSURE.md` §2.2):*
    Gee–Taïbi [GT19, Thm. 7.4.1 & p. 472] builds on Arthur [Art13] (for $\mathrm{PGSp}_4\simeq\mathrm{SO}_5$, lifted to $\mathrm{GSp}_4\simeq\mathrm{GSpin}_5$ via twisted endoscopy of $(\mathrm{GL}_4,\theta)$). The stabilization chain is:
    1. **Global & local twisted trace formula stabilization:** Mœglin–Waldspurger [MW16] proves the stabilization of the twisted trace formula for $(\mathrm{GL}_4,\theta)$ conditional on archimedean twisted transfer and the twisted weighted fundamental lemma (TWFL) at unramified (good/large residue characteristic) places;
    2. **Archimedean twisted transfer & normalization:** Shelstad [She12] and Mezo [Mez13, Mez16] establish the archimedean twisted transfer identities and transfer-factor compatibility required in [MW16] and [Art13];
    3. **Weighted fundamental lemma & TWFL:** Chaudouard–Laumon [CL10, CL12] prove the WFL for split groups; Halleck-Dubé [HD26, arXiv:2611.26750] extends the Hitchin-fibration proof to general quasi-split unramified groups and Waldspurger's nonstandard WFL, implying TWFL in good characteristic and completing [MW16]. Because [HD26] is a recent preprint (late 2026) not yet independently refereed, we retain twisted stabilization explicitly as a named primary-source dependency (Gate G1) rather than flipping `#` on `main`.
  - *What is ALREADY completely independent of G1:*
    1. All globally generic discrete representations (General type $T=\varnothing$ and Yoshida $T=\varnothing$, via Gan–Takeda [GT11, Thm. 12.1]);
    2. All proper-Levi induced representations, all non-elliptic Arthur types (n1)–(n5), all $L^2_{\mathrm{cont}}$ fibres, all non-discrete constituents in $\mathrm{AR}^L(\mathrm{GSp}_4)$, and the entire universal nonsemisimple `own` attachment $\rho\mapsto\pi_\rho^{\mathrm{ind}}$ (via [GT11, ST93, RS07, Lan76, Lan79, MR18] and Lemma 3.9, with **no** higher-rank intermediate-jump obstruction!);
    3. All **Saito–Kurokawa** discrete packets (via theta lifting from $\widetilde{\mathrm{SL}}_2$ and Waldspurger's theorem in Piatetski-Shapiro [PS83], Schmidt [Sch05], Gan [Gan08, Thm. 5.1], and Kim [Kim95]);
    4. All **Howe–Piatetski–Shapiro** discrete packets (via theta lifting from $\mathrm{GO}_{2,2}$ / $\mathrm{O}_4$ in Piatetski-Shapiro [PS83], Soudry [Sou88], and Kim [Kim95]);
    5. All **Principal** packets (via Kim [Kim95] and strong approximation, §5.4);
    6. **Soudry** residual members $\Pi_\varnothing$ for all multipliers (§5.3 via Hundley–Sayag) and square-multiplier Soudry cuspidal packets (via Soudry [Sou88] theta lifting from $\mathrm{GO}(V_E)$).
  - *Exact minimal residue of G1:* Three specific pieces of [GT19, Thm. 7.4.1] rely on the stabilization chain above:
    1. **Exhaustiveness of the six elliptic types** inside $L^2_{\mathrm{disc}}(\mathrm{GSp}_4,\chi^\circ)$ (ruling out hypothetical non-generic exotic cuspidal representations outside the six types);
    2. **Non-generic members ($T\ne\varnothing$) of General type (a) and Yoshida type (b)** for arbitrary (including nonsquare) multipliers, plus odd-$T$ exclusion in Yoshida for arbitrary $F$ (for square $\chi^\circ$ or totally real $F$, Roberts [Rob01] and Chan–Gan [CG15] cover Yoshida via theta lifting from $\mathrm{GSO}_{2,2}$ and its quaternionic inner form);
    3. **Nonsquare-multiplier cuspidal Soudry members ($T\ne\varnothing$)** (passing beyond square $\chi^\circ$ where Soudry [Sou88] applies).
- **Gate G2 (Separate arithmetic strengthening — outside the Stage-1 closure target, identical in status to [PGL-FULL-CLOSURE.md, §8]).** Proving that the Poitou–Tate rank inequality $\operatorname{rank}(L)-\operatorname{rank}(L_{\widehat v})\le1$ (Theorem 9.3) always holds for split-negative Soudry members when $\alpha=\theta_\ell/\theta_\ell^c$ has infinite image outside the Newton–Thorne regular CM range (and classifying the exact image of $\rho\mapsto\Pi^{\mathrm{own}}_\rho$ on arbitrary non-isobaric constituents). This is a Bloch–Kato Selmer problem independent of `gln`.
- **Gate G3 (Inherent structural boundary, not a gap to close).** Raw $\ell$-adic representations cannot encode local $L$-packet enhancements $T\subseteq D$ or archimedean negative Arthur labels $T_\infty$; the decorated formulation $(\rho,T)$ is provably necessary (F1, F6).
- **Gate G4 (Stage-1 Lean formalization).** Formalizing the downstream conditional theorem (A)–(D) against the pinned `constantterm/gln` interfaces (§11.4).

### 11.3 Concrete strategy to close Gate G1

There are two clean, complementary routes to discharge G1 completely:
1. **Route 1 (Direct stabilization verification — shortest for full GSp₄):** Since $\mathrm{GSp}_4\simeq\mathrm{GSpin}_5$ requires twisted endoscopy ONLY for $(\mathrm{GL}_4,\theta)$ (and $\mathrm{PGSp}_4\simeq\mathrm{SO}_5$ requires only $(\mathrm{GL}_4,\theta)$ with trivial multiplier), verifying the published/refereed stabilization of the twisted trace formula for $\mathrm{GL}_4$ (Chaudouard–Laumon [CL10, CL12] + Mœglin–Waldspurger [MW16] + the twisted weighted fundamental lemma for $\mathrm{GL}_4$, or recent general non-split weighted fundamental lemma proofs once refereed) immediately renders [GT19, Thm. 7.4.1] completely unconditional, closing **all** of G1 in one stroke and promoting `Split GSp₄` to Full `#`.
2. **Route 2 (Theta-lifting bypass for Yoshida and Soudry — shrinking G1 further without twisted trace formula):**
   - For **Yoshida (b)** with arbitrary (even nonsquare!) central character $\chi^\circ$ over any number field $F$: global theta lifting between $\mathrm{GSp}_4$ and the similitude orthogonal groups $\mathrm{GSO}(V_D)$ attached to quaternion algebras $D/F$ (extending Roberts [Rob01] and Gan–Takeda [GT11] via Chan–Gan [CG15]) constructs every even-$T$ Yoshida member and rules out odd-$T$ theta lifts directly without twisted stabilization!
   - For **Soudry (c)** with nonsquare $\chi^\circ$: global theta lifting from $\mathrm{GO}(V_E)$ (similitude version of Soudry [Sou88] over arbitrary $F$, since $V_E$ carries similitude norms matching $\theta|_{C_F}=\chi^\circ$!).
   - That would isolate the **absolute irreducible core** of G1 to just two items: non-generic General-type packets ($T\ne\varnothing$) and exhaustiveness of the six types in $L^2_{\mathrm{disc}}(\mathrm{GSp}_4)$.

### 11.4 Remaining Lean interface (specification only; extending existing `▒` pieces)

Already checked in `lean/reductive-reciprocity/`:
- `ReductiveReciprocity.lean` (Lemma 3.3(2) polynomial square-root isometry correction),
- `PERIOD_TRANSPORT.md` (abstract period transport for $v\mid\ell$),
- `HPSKummer.lean` (HPS punctured-cone quadratic congruence),
- `SoudryResidue.lean` (Soudry residue matrix rank test).

Full Stage-1 Lean closure (`█`) requires importing the pinned `constantterm/gln` statement modules (`AdicStatement`, `HasseWeilTransport/Statement`, `WeilDeligne/Statement`, `Lifts/Statement`, `Transfers/Statement`, `NonSemisimple/Statement`, `RestrictedTensorProducts/Statement`, `AbstractNumberField/Statement` — NOT `Challenge.lean`), instantiating `Period.Compatible` with the pinned Fontaine bases (`Fontaine.lean`, `PeriodMatrices.lean`, `EquivariantPeriodMatrices.lean`), defining `GSp4Param` (4-dim geometric $\rho$ + skew $J$ + multiplier $\mu$), `GSp4Rep` and the 11-type Arthur eligibility predicate, stating the published automorphic theorems of §13 (and G1) as explicit audited hypotheses, proving Theorems (A)–(D) downstream, and passing `#print axioms` and regression checks.

---

## 12. Theorem-by-theorem source map and reproducible checks

| Result | Pinned `gln` clauses | Published theorems | New in this dossier |
|---|---|---|---|
| Lemma 3.1 (root datum & ${}^C\mathrm{GSp}_4$) | — | [BG14, Defs. 3.1.1–2, Prop. 5.3.3] | Explicit spin-weight & $T_{1/2}$ check |
| Lemma 3.2 (semisimplification, unique $B$, 7 classes) | `Field.GeometricRepresentations` | Schur's lemma | Nonsemisimple $B^{ss}$ & all 7 classes |
| Lemma 3.3 (WD transport & multi-weight real sign) | `Place.IsCompatible`, `Gq.Local` | [Ber02], [Fon94], [Del73] | Multi-weight $\mathrm{GSp}_4$ real sign |
| Lemmas 3.4–3.6 (Levis, Arthur injectivity, algebraicity) | `AdicReciprocity`, `Gq.Signs.squares` | [PGL-FULL-CLOSURE.md, Lemmas 3.7–3.8] | All 11 Arthur types unified & injective |
| Lemmas 3.7–3.9 ($L$-packets, unitary red., original-Levi 4-orbit thm.) | — | [GT11], [ST93], [RS07], [She82], [MR18], [Cla12] | Exhaustive original-Levi 4-orbit theorem (all 3 generic $\mathrm{GL}_2$-types, full inertia) |
| Lemma 3.10–3.11 (non-occurrence, equal-weight WD) | `Gs.Automorphy.agree` | [Lan79], [JS81], [RS07], [GT19] | Exact $\mathcal A(G)$ vs $L^2_{\mathrm{disc}}$ boundary |
| Theorem (A) (§4) | `AdicReciprocity`, `Place`, `Gq.Signs.squares` | [GT11], [GT19], [Lan73], [Lan79] | Classes III–VI all-place closure |
| §5.1–5.2 (general-field SK & HPS) | `AdicReciprocity`, `Place` | [GT19], [Sch05], [Sch18], [Gan08], [Kim95], [MR18] | Arbitrary $F$, complex places, empty SK criterion, general-field HPS Borel dual-cone proof |
| §5.3–5.4 (Soudry & Principal) | `Gq.Signs.squares` | [GT19], [HS16], [MR18], [Rap12] | Unified over all $F$ (even $w$ over tot. imag.) |
| Theorem (B) (§6) | `Gs.Automorphy`, `Flath`, `Place` | [Lan79], [BJ79], [GT11], [GT19] | Universal nonsemisimple $\Pi^{\mathrm{own}}_\rho$ |
| Theorem (C) (§7) | — | [GT19], [Lan76], [MW89], [MW95] | Complete 11-type discrete + continuous atlas |
| Theorem (D) (§8) | `LLC.tw` | [BG14, §5.2–5.3] | Full $C$-algebraic transfer via $T_{1/2}$ |
| §9 (nonsemisimple realizations) | `Gq.Local` | [BK90], [Ber04], [BC09], [NT23], [Sou79] | Unconditional all-field SK/HPS + IVa/IVb/IVc cuts; exact Soudry Poitou–Tate |
| D1–D7 (§10) | — | Class field theory, [HPS], [Soudry] | Explicit unconditional empty-SK example D2 over $\mathbf Q(\sqrt{-15})$ |

**Reproducible checks.** Run `python3 -B research/reductive-reciprocity/checks/check_gsp4_full_closure.py` (Python 3 standard library only). The script verifies:
1. Root datum, spin weights generating $X_*(T)$, $\rho_G$ pairings, $2\rho_G(-1)=-I_4$, and ${}^C\mathrm{GSp}_4$ isomorphism on roots of unity;
2. Exhaustive 7-class centralizer check and Arthur evaluation injectivity across all 11 Arthur types;
3. 4-coroot reducibility for all unitary Borel, Siegel, and Klingen inductions and the unique strict negative Borel dual-cone exponent $(-1,0)$ for HPS;
4. Explicit $4\times4$ matrix verification of the four symplectic nilpotent orbits, $\operatorname{Sym}^3(W_m)$ (IVa), $W_m\oplus W_m(-2)$ (IVb), $L\oplus W_m(-1)\oplus L(-3)$ (IVc), and the Subcase B2 Schur-lemma obstruction;
5. Multi-weight real conjugation $\mathrm{GSp}_4$-compatibility for Siegel, Klingen, and Borel blocks (square and nonsquare multipliers) and packet-wide Hodge-type invariance ($P_\infty$ vs $I_1$, $P_{\mathbf C}$ vs $u\oplus u^{-1}$);
6. Complete arithmetic verification of **Diagnostic D2** over $F=\mathbf Q(\sqrt{-15})$, $E=\mathbf Q(\sqrt{-3},\sqrt5)$, $p=241$, $a_\infty=3$ (unit triviality, $\alpha^2=(1+\sqrt{-15})/2$, $\theta(\mathfrak p_2\mathcal O_E)=-1$, integral Hodge exponents of $\theta\nu_E^{-1/2}$, $D(\tau_0)=\varnothing$, $\varepsilon(1/2,\tau_0)=-1$) and **Diagnostic D6**;
7. Polynomial square-root isometry correction on non-diagonalizable self-adjoint operators;
8. **Original-Levi Lemma 3.9 & wrong-parity SK/HPS negative controls (Lemma 3.10 / Thm. 5.3):** Siegel Group IV ($b\ne0$ forbids IVb), Klingen Group IV ($a,c\ne0$ forbids IVc/IVd), Klingen Group IIIa (skew-adjointness kills $(3,1)$ identically via $N_v^2=0$ + explicit $\mathrm{Sp}_4$-conjugator back to $S_2\oplus\nu S_2$), Group VI $2\times2$ / Aubert duality table, real SK $U(2)$-type Frobenius-reciprocity bound excluding $D^{\mathrm{hol}}(k,k)$, HPS Borel datum $\xi\nu\times\xi\rtimes\nu^{-1/2}$ similitude check ($\operatorname{sim}=1$ vs failed $\nu\times\xi\rtimes\nu^{-1/2}$), and real HPS type $A$ $M_B\cap U(2)$ character-orthogonality exclusion.

---

## 13. Primary references

- [Art04] J. Arthur, *Automorphic representations of $\mathrm{GSp}(4)$*, Contributions to Automorphic Forms, Geometry, and Number Theory (2004), 65–81.
- [Art13] J. Arthur, *The Endoscopic Classification of Representations: Orthogonal and Symplectic Groups*, AMS Colloq. Publ. 61 (2013).
- [BC09] O. Brinon, B. Conrad, *CMI Summer School Notes on $p$-adic Hodge Theory* (2009), §§8.3, 9.2.
- [Ber02] L. Berger, *Représentations $p$-adiques et équations différentielles*, Invent. Math. 148 (2002), 219–284, Thm. 0.6.
- [Ber04] L. Berger, *An introduction to the theory of $p$-adic representations*, Geometric Aspects of Dwork Theory (2004), §§II.3–4.
- [BG14] K. Buzzard, T. Gee, *The conjectural connections between automorphic representations and Galois representations*, LMS LN 415 (2014), Defs. 3.1.1–3.1.2, Prop. 5.2.2, Prop. 5.3.3.
- [BJ79] A. Borel, H. Jacquet, *Automorphic forms and automorphic representations*, PSPUM 33.1 (1979), §4.
- [BK90] S. Bloch, K. Kato, *L-functions and Tamagawa numbers of motives*, Grothendieck Festschrift I (1990), §3.8.
- [CG15] P. S. Chan, W. T. Gan, *The local Langlands conjecture for $\mathrm{GSp}(4)$ III: Stability and twisted endoscopy*, J. Number Theory 146 (2015), 69–133.
- [CL10] P.-H. Chaudouard, G. Laumon, *Le lemme fondamental pondéré I: constructions géométriques*, Compos. Math. 146 (2010), 1416–1506; *II: énoncés cohomologiques*, Ann. of Math. 176 (2012), 1647–1781.
- [Cla12] P. Clare, *On the degenerate principal series of complex symplectic groups*, J. Funct. Anal. 262 (2012), 4160–4180.
- [Del73] P. Deligne, *Les constantes des équations fonctionnelles des fonctions $L$*, LNM 349 (1973), §§8.5–8.6.
- [Fon94] J.-M. Fontaine, *Représentations $\ell$-adiques potentiellement semi-stables*, Astérisque 223 (1994), Exposé VIII, §§2.3.2–2.3.7.
- [Gan08] W. T. Gan, *The Saito–Kurokawa space of $\mathrm{PGSp}_4$ and its transfer to inner forms*, Eisenstein Series and Applications, Progr. Math. 258 (2008), 87–123.
- [GT11] W. T. Gan, S. Takeda, *The local Langlands conjecture for $\mathrm{GSp}(4)$*, Ann. of Math. 173 (2011), 1841–1882, Main Theorem, Lemmas 6.1–6.2, §7, Thm. 12.1.
- [GT19] T. Gee, O. Taïbi, *Arthur's multiplicity formula for $\mathrm{GSp}_4$ and restriction to $\mathrm{Sp}_4$*, J. Éc. polytech. Math. 6 (2019), 469–535, p. 472, §§2–3, Rem. 6.1.8, Thm. 7.4.1.
- [HD26] C. Halleck-Dubé, *The weighted fundamental lemma for non-split groups*, preprint (2026), arXiv:2611.26750 (flagged dependency in Gate G1).
- [HS16] J. Hundley, E. Sayag, *Descent construction for GSpin groups*, Mem. AMS 243 (2016), no. 1148, Prop. 18.0.4, §19.3.
- [JS81] H. Jacquet, J. Shalika, *On Euler products and the classification of automorphic forms II*, Amer. J. Math. 103 (1981), Thms. 4.2, 4.4.
- [Kim95] H. H. Kim, *The residual spectrum of $\mathrm{Sp}_4$*, Compos. Math. 99 (1995), 129–151.
- [Lan73] R. P. Langlands, *On the classification of irreducible representations of real algebraic groups* (1973; AMS Math. Surveys Monogr. 31, 1989).
- [Lan76] R. P. Langlands, *On the Functional Equations Satisfied by Eisenstein Series*, LNM 544 (1976).
- [Lan79] R. P. Langlands, *On the notion of an automorphic representation*, PSPUM 33.1 (1979), 203–207, Prop. 2.
- [Mez13] P. Mezo, *Character identities in the twisted endoscopy of real reductive groups*, Mem. AMS 222 (2013), no. 1042; [Mez16] *Tempered spectral transfer in the twisted endoscopy of real groups*, J. Inst. Math. Jussieu 15 (2016), 569–612.
- [MR18] C. Mœglin, D. Renard, *Sur les paquets d'Arthur des groupes classiques complexes*, Contemp. Math. 691 (2017), 203–256 (arXiv:1604.07328), Ex. 7.12, Thm. 10.1.
- [MW89] C. Mœglin, J.-L. Waldspurger, *Le spectre résiduel de $\mathrm{GL}(n)$*, Ann. Sci. ÉNS 22 (1989), 605–674.
- [MW95] C. Mœglin, J.-L. Waldspurger, *Spectral Decomposition and Eisenstein Series*, CUP (1995).
- [MW16] C. Mœglin, J.-L. Waldspurger, *Stabilisation de la formule des traces tordue*, Progr. Math. 316–317 (2016).
- [NT23] J. Newton, J. A. Thorne, *Adjoint Selmer groups of automorphic Galois representations of unitary type*, J. Eur. Math. Soc. 25 (2023), 1919–1967, Thm. 5.7.
- [PS83] I. I. Piatetski-Shapiro, *On the Saito–Kurokawa lifting*, Invent. Math. 71 (1983), 309–338.
- [Rap12] A. Rapinchuk, *Strong approximation for algebraic groups*, Thin Groups and Superstrong Approximation, MSRI Publ. 61 (2014), Thm. 2.3.
- [Rob01] B. Roberts, *Global $L$-packets for $\mathrm{GSp}(2)$ and theta lifts*, Doc. Math. 6 (2001), 247–314, Thm. 8.6.
- [RS07] B. Roberts, R. Schmidt, *Local Newforms for $\mathrm{GSp}(4)$*, LNM 1918 (2007), §2.2, Table A.1.
- [Sch05] R. Schmidt, *The Saito–Kurokawa lifting and functoriality*, Amer. J. Math. 127 (2005), 209–240.
- [Sch17] R. Schmidt, *Archimedean aspects of Siegel modular forms of degree $2$*, Rocky Mountain J. Math. 47 (2017), 2381–2422.
- [Sch18] R. Schmidt, *Packet structure and paramodular forms*, Trans. AMS 370 (2018), 3085–3112; *Paramodular forms in CAP representations of $\mathrm{GSp}(4)$*, Acta Arith. 184 (2018), 107–148, Lemmas 1.2, 2.1, 3.1, Tables 1–3.
- [She82] D. Shelstad, *L-indistinguishability for real groups*, Math. Ann. 259 (1982), 385–430; *Tempered endoscopy for real groups III*, Represent. Theory 12 (2008), 369–402, §4, Cor. 11.1, Thm. 11.5; [She12] *On geometric transfer in real twisted endoscopy*, Ann. of Math. 176 (2012), 1919–1985.
- [Sou79] C. Soulé, *K-théorie des anneaux d'entiers de corps de nombres et cohomologie étale*, Invent. Math. 55 (1979), 251–295.
- [Sou88] D. Soudry, *The CAP representations of $\mathrm{GSp}(4,\mathbf A)$*, J. Reine Angew. Math. 383 (1988), 87–108.
- [ST93] P. J. Sally, M. Tadić, *Induced representations and classifications for $\mathrm{GSp}(2,F)$ and $\mathrm{Sp}(2,F)$*, Mém. SMF 52 (1993), 75–133.
