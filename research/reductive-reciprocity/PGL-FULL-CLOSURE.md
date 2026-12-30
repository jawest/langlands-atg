# Split PGLₙ: full arithmetic closure dossier

*Status: candidate closure of the whole split PGLₙ row, for all $n\ge1$ and all number fields. It is conditional only on the classical reading of the pinned `constantterm/gln` statements at [9924a35](https://github.com/constantterm/gln/tree/9924a353b78b2920c20fdf585ae0e302d6206451) and on the published theorems listed in §10.*

*The dossier is mathematical only:*
- *it has not yet been independently reviewed;*
- *no Lean statement or proof of the downstream argument has been checked;*
- *the README meters and table are not changed here. Integration is reserved for a later lane.*

*It extends, and does not modify, the irreducible determinant-one theorem in [split-pgl.md](split-pgl.md).*

## 0. Verdict

The full PGLₙ case reduces to statements that are already in the pinned GL package. The irreducible cusp clause used by [split-pgl.md](split-pgl.md) is not enough for this; the reduction instead uses:
- the isobaric clauses;
- the all-place compatibility clauses;
- the nonsemisimple clauses.

The reduction also needs the correct formulation.

- **Bijective core (Theorem A).** Take semisimple geometric $\rho:G_F\to\mathrm{SL}_n(\overline{\mathbf Q}_\ell)$ up to conjugacy. These correspond bijectively to $L$-algebraic **isobaric** automorphic representations of $\mathrm{PGL}_n(\mathbf A_F)$. These are actual automorphic representations, meaning irreducible constituents of the space of automorphic forms. They are neither formal multisets nor only the $L^2$ constituents. The correspondence comes with:
  - Frobenius-semisimple WD comparison, including monodromy, at every finite place, including places above $\ell$;
  - Hodge–Tate and complex-conjugation comparison at infinity;
  - $\ell$-independence.
- **Everything else attaches by exact rules.**
  - *All automorphic representations (Theorem B).* Every $L$-algebraic automorphic representation of $\mathrm{PGL}_n$ (residual, induced and non-isobaric constituents included) has a well-defined semisimple parameter and a cuspidal-support fibre. Local compatibility holds at a place exactly when the representation agrees with its isobaric representative there.
  - *Nonsemisimple parameters (Theorem B).* Every geometric $\rho$, semisimple or not, has a unique automorphic constituent with the same Frobenius-semisimplified WD at every finite place.
  - *Spectrum and packets (Theorem C).* The discrete spectrum, Arthur parameters, multiplicities and packets are determined, with all component groups trivial.
  - *C-algebraic variant (Corollary D).* This is a separate theorem, needed for even $n$.
- **Three tempting formulations are false (§8).**
  - **(F1)** A bijection between all automorphic representations and semisimple parameters. Non-isobaric constituents form nontrivial fibres.
  - **(F2)** A bijection with all geometric parameters, including nonsemisimple extensions. For $\mathrm{PGL}_3/\mathbf Q$ an uncountable Kummer family has identical local data everywhere, while $L$-algebraic automorphic representations are countable. Moreover, constituents that differ from the isobaric one at infinity are attached to no geometric parameter at all.
  - **(F3)** A bijection between geometric parameters and the $L^2$ spectrum. The parameter $\varepsilon\oplus\varepsilon^{-1}$ for $\mathrm{PGL}_2/\mathbf Q$ corresponds to a non-unitary isobaric representation that occurs in no $L^2$ decomposition.

  The trivial representation of $\mathrm{PGL}_2$ is discrete but not $L$-algebraic (D4). This is correct, not a gap: an $\mathrm{SL}_2$ parameter for it would need $\sqrt\varepsilon$.

One structural point explains why the irreducible clause is insufficient. The cuspidal support of a $\mathrm{PGL}_n$ isobaric representation consists of $\mathrm{GL}_{n_i}$-cusps with **arbitrary** central characters; only their product is trivial. Examples are $\chi\boxplus\chi^{-1}$ for $\mathrm{PGL}_2$, or a Speh representation $\mathrm{Speh}(\sigma,m)$ with $\omega_\sigma^m=1$ but $\omega_\sigma\ne1$. So the proof needs isobaric GL reciprocity in every rank $m\le n$, not its determinant-one part. That input is pinned (§2).

## 1. Objects and the theorem

Throughout:
- $F$ is a number field and $n\ge1$;
- $\ell$ is a prime and $\iota:\overline{\mathbf Q}_\ell\simeq\mathbf C$ is fixed;
- $q:\mathrm{GL}_n\to\mathrm{PGL}_n$ is the quotient by the center $Z=\mathbf G_m$.

**Conventions (fixed by the pinned statements).**
- **Frobenius.** The pinned matching compares the Satake parameters at $v$ with the eigenvalues of $\rho$ on a *geometric* Frobenius, written $\mathrm{Frob}_v$ below. See [`Matches`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Clauses/GaloisRepresentations/IsobaricSums/Defs.lean#L29-L32), which uses $\rho(g^{-1})$ for an arithmetic Frobenius $g$, and [`HasFrobeniusEigenvalues`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Functoriality/Statements/Statements/CompletedLFunctions/PolesConductorsRootNumbers.lean#L14-L15), which uses $\deg\Phi=-1$.
- **Satake normalization.** [`HeckeM`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Functoriality/SmallRank/AutomorphicForms/GeneralLinearGroups/GlobalStatements.lean#L10-L12) sets the parameter of $|\cdot|^z$ to $q_v^{-z}$.
- **Cyclotomic twist.** Consequently $|\cdot|^s$ corresponds to $\varepsilon^s$, where $\varepsilon$ is the $\ell$-adic cyclotomic character, $\varepsilon(\mathrm{Frob}_v)=q_v^{-1}$.
- **Weights.** "Pure of weight $w$" means the Frobenius eigenvalues have absolute value $q_v^{w/2}$, so $\varepsilon$ has weight $-2$.
- **Artin map.** The local Artin maps send geometric Frobenius to a uniformizer: [`IsArt`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Reciprocity/RegularWeight/PadicGroups/LocalLanglands/Statement.lean#L86) requires $\|a(w)\|=q^{\deg w}$.

**Galois side.**
- $\mathrm{Par}(n)$ is the set of continuous $\rho:G_F\to\mathrm{SL}_n(\overline{\mathbf Q}_\ell)$ that are unramified almost everywhere and de Rham above $\ell$, taken up to $\mathrm{SL}_n(\overline{\mathbf Q}_\ell)$-conjugacy.
- $\mathrm{Par}^{ss}(n)\subset\mathrm{Par}(n)$ is the subset of semisimple ones (semisimple for the standard representation).
- For $\rho\in\mathrm{Par}(n)$ and a finite place $v$, $\mathrm{WD}_v(\rho)$ is the Weil–Deligne representation:
  - for $v\nmid\ell$ it comes from Grothendieck's monodromy theorem;
  - for $v\mid\ell$ it comes from Fontaine's $D_{\rm pst}$.

  This is the pinned [`IsWeilDeligne`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/WeilDeligne/Statement.lean#L54).

**Automorphic side.**
- $\mathcal A(\mathrm{PGL}_n)$ is the space of automorphic forms on $\mathrm{PGL}_n(F)\backslash\mathrm{PGL}_n(\mathbf A_F)$: smooth, $K$-finite, $\mathfrak Z(\mathfrak g)$-finite and of moderate growth.
- An **automorphic representation** is an irreducible subquotient of $\mathcal A(\mathrm{PGL}_n)$ as a $(\mathfrak g_\infty,K_\infty)\times\mathrm{PGL}_n(\mathbf A_f)$-module. $\mathrm{AR}(n)$ is the set of isomorphism classes.
- **Local parameters.** At a finite place, $\mathrm{rec}(\pi_v)$ is the GL parameter of the inflation of $\pi_v$ to $\mathrm{GL}_n(F_v)$. By Lemma 3.3 it is an $\mathrm{SL}_n(\mathbf C)$-valued Frobenius-semisimple WD representation, defined up to $\mathrm{SL}_n(\mathbf C)$-conjugacy. The archimedean parameters $\phi_{\pi,\tau}$ are defined in the same way.
- **Hodge types.** $p_\tau,q_\tau\in\mathbf C^n$ are the Hodge types of $\phi_{\pi,\tau}$, so that $\phi_{\pi,\tau}|_{\mathbf C^\times}=z^{-p}\bar z^{-q}$. When they are integral this is the pinned [`IsHodgeBasis`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/WeilDeligne/Statement.lean#L63-L65) convention.
- **$L$-algebraic** means all Hodge types are integral, i.e. lie in $X_*(T_{\mathrm{SL}_n})=X^*(T_{\mathrm{PGL}_n})$. By Lemma 3.3 this is the Buzzard–Gee definition for $\widehat G=\mathrm{SL}_n$.
- **Cuspidal datum.** Fix a standard Levi $M=\prod_{i=1}^r\mathrm{GL}_{n_i}$ and put $\bar M=M/Z$. A cuspidal datum is a cuspidal automorphic representation $\bar\sigma$ of $\bar M(\mathbf A)$. Equivalently (Lemma 3.2), it is $\sigma=\otimes\sigma_i$ with each $\sigma_i$ cuspidal on $\mathrm{GL}_{n_i}(\mathbf A)$, central characters arbitrary, subject to $\prod_i\omega_{\sigma_i}=1$. Write $\sigma_i=\sigma_i^0|\det|^{x_i}$ with $\sigma_i^0$ unitary and $x_i\in\mathbf R$.
- **Isobaric representation.** When $x_1\ge\dots\ge x_r$, the isobaric representation $\boxplus\sigma_i$ is the irreducible quotient of the normalized induction $\mathrm{Ind}_{\bar P(\mathbf A)}^{\mathrm{PGL}_n(\mathbf A)}\bar\sigma$. $\mathrm{IR}(n)\subset\mathrm{AR}(n)$ is the set of isobaric representations; a superscript ${}^{\rm alg}$ denotes the $L$-algebraic ones.
- **Arthur parameters.** These are formal sums $\psi=\boxplus_i\sigma_i\boxtimes S_{m_i}$, with $\sigma_i$ unitary cuspidal on $\mathrm{GL}_{a_i}$, $\sum a_im_i=n$ and $\prod\omega_{\sigma_i}^{m_i}=1$. Put $\pi_\psi=\boxplus_i\mathrm{Speh}(\sigma_i,m_i)$, where $\mathrm{Speh}(\sigma,m)=\boxplus_{j=0}^{m-1}\sigma|\det|^{(m-1)/2-j}$.
- **Shifts.** Write $\tau(k)=\tau\otimes\varepsilon^k$.

### Main theorem

Assume the pinned gln statements listed in §2 in their classical reading, together with the published theorems of §10. Then for every number field $F$, every $n\ge1$, every $\ell$ and every $\iota$, the following hold.

**(A) Semisimple ↔ isobaric.** There is a unique bijection
$$\mathrm{Par}^{ss}(n)\;\xrightarrow{\ \sim\ }\;\mathrm{IR}^{\rm alg}(n),\qquad \rho\mapsto\Pi_\rho,$$
such that for almost all $v$ the eigenvalues of $\iota\rho(\mathrm{Frob}_v)$ are the Satake parameters of $\Pi_{\rho,v}$. Moreover:

- **(A1)** The irreducible constituents $\rho_1,\dots,\rho_r$ of $\rho$ correspond, under $\mathrm{GL}_{n_i}$ reciprocity, to the cuspidal support $\sigma_1,\dots,\sigma_r$ of $\Pi_\rho$. The $\rho_i$ are $\mathrm{GL}_{n_i}$-valued with $\prod\det\rho_i=1$. In particular $\Pi_\rho$ is cuspidal iff $\rho$ is irreducible.
- **(A2)** At every finite place $v$, including $v\mid\ell$, $\mathrm{WD}_v(\rho)$ is Frobenius-semisimple. Moreover $\iota\,\mathrm{WD}_v(\rho)$ is $\mathrm{SL}_n(\mathbf C)$-conjugate to $\mathrm{rec}(\Pi_{\rho,v})$, simultaneously on $W_{F_v}$ and on the monodromy $N$. The restriction $\rho|_{G_{F_v}}$ is semistable iff the inertia fixes the whole parameter. It is unramified (resp. crystalline when $v\mid\ell$) iff $\mathrm{rec}(\Pi_{\rho,v})$ is unramified, i.e. iff $\Pi_{\rho,v}$ is spherical.
- **(A3)** At every $\tau:F\to\mathbf C$, the Hodge–Tate weights of $\rho$ at embeddings $e$ with $\iota e|_F=\tau$ (resp. $\bar\tau$) form the multiset $p_\tau$ (resp. $q_\tau$) of $\Pi_\rho$. For real $\tau$ and a complex conjugation $c$ above it, $\iota\rho(c)$ is $\mathrm{SL}_n(\mathbf C)$-conjugate to $\phi_{\Pi,\tau}(j)\circ D$. Here $D$ acts on a Hodge basis $(b_i)$ by $i^{-(p_i+q_i)}$, as in the pinned normalization.
- **(A4)** Each $\rho_i$ is pure. If $\rho'$ over $\ell'$ corresponds to the same $\Pi$, then $\iota\mathrm{WD}_v(\rho)$ and $\iota'\mathrm{WD}_v(\rho')$ are $\mathrm{SL}_n(\mathbf C)$-conjugate for every finite $v$.

**(B) All automorphic representations and all parameters.**

- **(B1)** Every $\pi\in\mathrm{AR}^{\rm alg}(n)$ is a constituent of a cuspidally induced representation. Its cuspidal datum is unique up to association. Let $\Pi(\pi)\in\mathrm{IR}^{\rm alg}(n)$ be the isobaric representation with the same datum, and let $\rho_\pi\in\mathrm{Par}^{ss}(n)$ be the parameter with $\Pi_{\rho_\pi}=\Pi(\pi)$ under (A). Then $\pi_v\simeq\Pi(\pi)_v$ for almost all $v$. Moreover $\rho_\pi$ is the unique element of $\mathrm{Par}^{ss}(n)$ whose Frobenius eigenvalues are almost everywhere the Satake parameters of $\pi$. Every continuous $\rho'$ with that property has $\rho'^{ss}\simeq\rho_\pi$.
- **(B2)** The fibre $\{\pi:\Pi(\pi)=\Pi\}$ is exactly the set of restricted products $\otimes'_v\pi_v$ in which:
  - $\pi_v$ is a constituent of the local induced representation $I_v$ at each $v$;
  - $\pi_v\simeq\Pi_v$ for almost all $v$.

  All of these are $L$-algebraic automorphic representations. Local compatibility is exact in the following sense:
  - at every finite $v$, $\iota\mathrm{WD}_v(\rho_\pi)$ and $\mathrm{rec}(\pi_v)$ have equal traces on $W_{F_v}$;
  - at every finite $v$, $\iota\mathrm{WD}_v(\rho_\pi)\simeq\mathrm{rec}(\pi_v)$ (including $N$) iff $\pi_v\simeq\Pi(\pi)_v$;
  - at every archimedean $\tau$, $\pi$ and $\rho_\pi$ have the same Hodge–Tate/Hodge type data, and $\phi_{\pi,\tau}\simeq\phi_{\Pi(\pi),\tau}$ iff $\pi_\tau\simeq\Pi(\pi)_\tau$.
- **(B3)** For every $\rho\in\mathrm{Par}(n)$, semisimple or not, there is a unique $\pi_\rho\in\mathrm{AR}^{\rm alg}(n)$ such that:
  - $\mathrm{rec}(\pi_{\rho,v})\simeq\iota\mathrm{WD}_v(\rho)^{F\text{-ss}}$ at every finite $v$;
  - $(\pi_\rho)_\infty\simeq\Pi_{\rho^{ss},\infty}$.

  Then $\Pi(\pi_\rho)=\Pi_{\rho^{ss}}$. If $\rho$ is semisimple, $\pi_\rho=\Pi_\rho$. In general $\pi_\rho=\Pi_{\rho^{ss}}$ iff $\operatorname{rank}N^k$ agrees for the two parameters at every $v$ and $k$.
- **(B4)** The map $\rho\mapsto\pi_\rho$ is not injective; it has uncountable fibres (§8, D2). Its image misses every $\pi$ with $\pi_\infty\not\simeq\Pi(\pi)_\infty$ (D3). No injection of $\mathrm{Par}(3)$ over $\mathbf Q$ into $\mathrm{AR}^{\rm alg}(3)$ exists.

**(C) Spectrum, Arthur parameters, multiplicities.**

- **(C1)** $L^2_{\rm disc}(\mathrm{PGL}_n(F)\backslash\mathrm{PGL}_n(\mathbf A))=\widehat\bigoplus\mathrm{Speh}(\sigma,m)$. The sum runs over $am=n$ and unitary cuspidal $\sigma$ on $\mathrm{GL}_a$ with $\omega_\sigma^m=1$, and each summand has multiplicity one. Each $\mathrm{Speh}(\sigma,m)=\pi_{\sigma\boxtimes S_m}$ is isobaric; it is cuspidal for $m=1$ and residual otherwise.
- **(C2)** $\mathrm{Speh}(\sigma,m)$ is $L$-algebraic iff $\sigma|\det|^{(m-1)/2}$ is. In that case its parameter is $\bigoplus_{j=0}^{m-1}\tau(-j)$, with $\tau$ irreducible and pure of weight $1-m$. Conversely, every $\rho\in\mathrm{Par}^{ss}(n)$ of this shape has $\Pi_\rho$ discrete. Hence (A) restricts to a bijection between discrete $L$-algebraic representations and parameters of this shape.
- **(C3)** $\pi_\psi$ determines $\psi$. Every irreducible representation in the spectral decomposition of $L^2(\mathrm{PGL}_n(F)\backslash\mathrm{PGL}_n(\mathbf A))$ is some $\pi_\psi$; this covers both discrete summands and the induced fibres of the continuous spectrum. The $L$-algebraic $\pi_\psi$ correspond under (A) to the parameters $\rho\simeq\bigoplus_i\bigoplus_{j=0}^{m_i-1}\tau_i(-j)$ with $\tau_i$ irreducible and pure of weight $1-m_i$. This decomposition of $\rho$ is unique.
- **(C4)** Every completely reducible parameter into $\mathrm{SL}_n$ has trivial component group $S=\pi_0(Z_{\mathrm{SL}_n}(\cdot)/\mu_n)$. This covers local $L$-parameters, global Arthur parameters and semisimple Galois parameters. Local $L$-packets of $\mathrm{PGL}_n$ are singletons. The multiplicity rule is $m(\pi_\psi)=1$ on the discrete spectrum. No enhancement data are needed.

**(D) C-algebraic normalization (corollary).** The map $\pi\mapsto\rho_{\pi|\det|^{(n-1)/2}}$ is a bijection from C-algebraic isobaric representations of $\mathrm{PGL}_n(\mathbf A_F)$ to semisimple geometric $\rho:G_F\to\mathrm{GL}_n(\overline{\mathbf Q}_\ell)$ with $\det\rho=\varepsilon^{n(n-1)/2}$, taken up to $\mathrm{GL}_n$-conjugacy. Under it, $\iota\mathrm{WD}_v(\rho)\simeq\mathrm{rec}(\pi_v)\otimes|\cdot|^{(n-1)/2}$ for all finite $v$. For odd $n$ it agrees with (A) after twisting by $\varepsilon^{(n-1)/2}$. For even $n$ no such twist exists.

The proofs follow in §§3–7.

## 2. Audit of the pinned GL statements

All links are at pin [9924a35](https://github.com/constantterm/gln/tree/9924a353b78b2920c20fdf585ae0e302d6206451). The two top-level assembly theorems [`Results.galois_to_automorphic` and `Results.automorphic_to_galois`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Main.lean#L174-L196) contain every clause below. Each clause is quantified over all number fields, all ranks $r$, all $\ell$, all $\iota$ and every local Langlands datum satisfying `IsLocalLanglandsData`.

| Pinned clause | Classical content | Used in |
|---|---|---|
| [`ReciprocityAllWeights.GaloisAwayFromEll.ReciprocityFor`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Reciprocity/AllWeights/GaloisRepresentations/AutomorphicToGalois/Statement.lean#L13-L52) | Irreducible geometric ↔ $L$-algebraic cusps, with Satake matching, uniqueness and twisted compatibility (`IsCompatible`) | [split-pgl.md](split-pgl.md) only; **insufficient** here (§0) |
| [`IsobaricReciprocityFor`, `IsobaricIndependence`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Clauses/AutomorphicForms/IsobaricReciprocity/Statement.lean#L10-L35) with [`Matches`, `IsExact`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Clauses/GaloisRepresentations/IsobaricSums/Defs.lean#L27-L49) | **Formal** level: semisimple geometric $\rho$ ↔ $L$-algebraic multisets `Isob` of cusps. Includes rank, uniqueness, irreducible ↔ one summand, and `frobenius` (Frobenius semisimplicity of every $\mathrm{WD}_v$). `IsExact` adds all-finite-place parameter equality, temperedness of each unitary-normalized summand, HT weights, real sign and summand compatibility | cross-check of (A); weight computation in (C2) |
| [`Model.AdicReciprocity`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Clauses/NumberFields/ReciprocityModels/AdicStatement.lean#L16-L38) with [`Model.Isobaric`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Clauses/AutomorphicForms/AbstractNumberField/Statement.lean#L28) | **Actual** level: `Isobaric rec ψ univ` means $\psi$ is the family of local parameters of an actual automorphic `Rep` $P$. $P$ is an irreducible quotient (`Rep.Quotient`) of the full induced space from cusps with antitone central exponents. Clauses: `galois`, `automorphic`, `form_unique`, `representation_unique`, `cuspidal` (irreducible ↔ cuspidal) and `models` (link to the formal level) | (A), (A1), (B1), (C) |
| [`Field.GeometricRepresentations`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Clauses/NumberFields/HasseWeilTransport/Statement.lean#L66-L67) | Every geometric $\rho$ (not necessarily semisimple) Satake-matches a unique isobaric $\psi$, which is $L$-algebraic; irreducible ⇒ pure | (A4), (B3) |
| [`Place.IsCompatible`, `Compatibility`, `Independence`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/WeilDeligne/Statement.lean#L93-L125) | For geometric $\rho$ matching isobaric $\psi$, at **every** finite place: trace equality; `semisimple` ($\rho$ semisimple ⇒ $\mathrm{WD}_v(\rho)\simeq\psi_v$ with $N$, no semisimplification); semistable/unramified/crystalline criteria; `hodgeTate` at $\tau$ and $\bar\tau$; `sign` (complex conjugation). `Independence` across $\ell$ | (A2)–(A4), (B2) |
| [`Gs.IsAutomorphic`, `Gs.Automorphy`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/NonSemisimple/Statement.lean#L42-L81) | For **every** geometric $\rho$ with isobaric $\psi$: `own` (a unique automorphic $P$ whose finite parameters are the F-semisimplified $\mathrm{WD}_v(\rho)$ and whose archimedean parameters are $\psi_\infty$); `isobaric` (uniqueness of the isobaric rep); `constituents` (a `Rep` Satake-matches $\rho$ iff it is a constituent of the cuspidally induced space; then traces agree at every finite $v$); `series`, `exact`; `monodromy` (rank inequalities and the equality criterion); `agree`; `vectors` | (B), (D2), (D3) |
| [`IsLocalLanglandsCorrespondence`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Reciprocity/RegularWeight/PadicGroups/LocalLanglands/Statement.lean#L176-L200) | Local GL LLC: `inj`, `surj`, `cc` ($\det\circ\mathrm{rec}=\omega\circ a$), `tw`, `lang` (Langlands quotient ↦ direct sum) | Lemmas 3.3, 3.4; (A2), (B2), (C4), (D) |
| [`AutomorphicRepresentation.Rep`, `Rep.Constituent`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Functoriality/Statements/Statements/AutomorphicRepresentations/Defs.lean#L40-L79), [`Rep.Rec`, `Fam.Sum`, `Rep.Quotient`, `Automorphic`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Functoriality/Statements/Statements/AutomorphicRepresentations/Functoriality.lean#L23-L40) | Definitions. A `Rep` is an irreducible subquotient $V/W$ of the space of automorphic forms on $\mathrm{GL}_n$, so an automorphic representation in Langlands' sense. `Rec` gives its local parameters at all places | Lemma 3.2 |

**Interpretation notes.**

1. **Formal and actual objects.** `IsobaricReciprocity` speaks of formal multisets of cusps. `AdicReciprocity`, `Place` and `Gs` speak of actual automorphic representations. The proofs below use the actual level. The formal level determines the actual one through the Langlands quotient, and conversely by [JS81, Thm. 4.4]. The pinned `models` clause matches the two.
2. **Inputs beyond classical knowledge.** Several pinned clauses assert far more than is classically known: Frobenius semisimplicity, Ramanujan for $L$-algebraic summands (`IsExact.tempered`), and Fontaine–Mazur–Langlands for every geometric $\rho$. The completion contract permits them as the named pinned GL input. They are used exactly where the table says.
3. **What the pinned package does not contain.** It does not contain the residual-spectrum classification, the spectral decomposition, or the existence of every abstract constituent as an automorphic representation. These are published theorems, listed in §10. The upstream tree does contain formal statements of the last point (`AutomorphicRepresentation.Langlands`, `LanglandsConv`; see [Defs.lean L80–83](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Functoriality/Statements/Statements/AutomorphicRepresentations/Defs.lean#L80-L83)), but they are not among the top-level `Results` theorems and are not relied on here.

## 3. Bridge lemmas

**Lemma 3.1 (points).** $\mathrm{GL}_n(R)\to\mathrm{PGL}_n(R)$ is surjective for $R=F$, $F_v$ and $\mathcal O_v$, and $\mathrm{PGL}_n(\mathbf A)=\mathrm{GL}_n(\mathbf A)/\mathbf A^\times$. The same holds for $M\to\bar M=M/Z$, for any standard Levi $M$.

*Proof.* The kernel $Z=\mathbf G_m$ satisfies $H^1(F,\mathbf G_m)=H^1(F_v,\mathbf G_m)=0$ and $H^1(\mathcal O_v,\mathbf G_m)=\mathrm{Pic}(\mathcal O_v)=0$. This is the argument of [split-pgl.md](split-pgl.md). $\square$

**Lemma 3.2 (automorphic dictionary).** Pullback along $q$ identifies the following.

1. $\mathcal A(\mathrm{PGL}_n)$ with $\mathcal A(\mathrm{GL}_n)^{Z(\mathbf A)}$, compatibly with the group actions.
2. $\mathrm{AR}(n)$ with the set of pinned `Rep`s of $\mathrm{GL}_n$ on which $Z(\mathbf A)$ acts trivially.
3. Cuspidal with cuspidal.
4. Isobaric $\mathrm{PGL}_n$ representations with pinned `Isobaric` representations whose central character is trivial.
5. Local components with local components.

Cuspidal automorphic representations of $\bar M(\mathbf A)$ are the $\otimes\sigma_i$ with $\sigma_i$ cuspidal on $\mathrm{GL}_{n_i}$ and $\prod\omega_{\sigma_i}=1$.

*Proof.*

1. *Spaces of automorphic forms.* By Lemma 3.1, $\mathrm{PGL}_n(F)\backslash\mathrm{PGL}_n(\mathbf A)=\mathrm{GL}_n(F)Z(\mathbf A)\backslash\mathrm{GL}_n(\mathbf A)$ and $q(K)$ is a maximal compact subgroup. The defining conditions transfer as follows.
   - Smoothness and $K$-finiteness are clear.
   - $\mathfrak Z(\mathfrak{gl}_n)=\mathfrak Z(\mathfrak{sl}_n)\otimes\mathbf C[\mathfrak z]$ surjects onto $\mathfrak Z(\mathfrak{pgl}_n)$.
   - For moderate growth, use the quotient norm $\|q(g)\|=\inf_{z\in Z(\mathbf A)}\|zg\|$. For $Z(\mathbf A)$-invariant $\varphi$, the bound $|\varphi(g)|\le C\|g\|^N$ for all $g$ is equivalent to $|\varphi(g)|\le C\|q(g)\|^N$. All norms are polynomially equivalent [MW95, I.2.2].
2. *Subquotients.* Let $V/W$ be a pinned `Rep`.
   - **$Z(\mathbf A)$-stability.** $V$ is stable under $Z(\mathbf A)$. $Z(\mathbf A_f)\subset\mathrm{GL}_n(\mathbf A_f)$ and $\pm1\in K_\infty$, and $Z(F_\infty)^0$ acts on each $\varphi$ through the finite-dimensional span of $U(\mathfrak z)\varphi$.
   - **Local finiteness.** $Z(\mathbf A)/Z(F)$ acts locally finitely on $\mathcal A(\mathrm{GL}_n)$. Each $\varphi$ is fixed by an open subgroup of $Z(\mathbf A_f)$ and is $\mathfrak z$-finite. The quotient of $\mathbf A^\times$ by $F^\times F_\infty^\times U$ is finite for open compact $U$.
   - **Eigenspace decomposition.** Hence $\mathcal A(\mathrm{GL}_n)=\bigoplus_\chi\mathcal A_\chi$ (generalized eigenspaces), and similarly $V=\bigoplus_\chi(V\cap\mathcal A_\chi)$.
   - **Reduction to $\mathcal A_1$.** If $Z(\mathbf A)$ acts trivially on $V/W$, then $V\cap\mathcal A_\chi\subset W$ for $\chi\ne1$. So $V/W\simeq V_1/(V_1\cap W)$ with $V_1=V\cap\mathcal A_1$.
   - **The action on $\mathcal A_1$.** Write $\mathbf A^\times/F^\times=\mathbf A^1/F^\times\times\mathbf R_{>0}$. The compact factor acts semisimply, hence trivially on $\mathcal A_1$. The factor $\mathbf R_{>0}\subset Z(F_\infty)^0$ acts by $\exp(tX)$ for a central $X\in\mathfrak z$ that is nilpotent on $\mathcal A_1$.
   - **Filtration step.** Put $V_k=V_1\cap\ker X^k$, and choose $k$ minimal with $V_k+W=V$. This exists because $V/W$ is irreducible, hence cyclic. Then $V_{k-1}\subset W$, and the equivariant map $X^{k-1}:V_k\to\ker X\cap\mathcal A_1=\mathcal A(\mathrm{GL}_n)^{Z(\mathbf A)}$ has kernel $V_{k-1}\subset V_k\cap W$.
   - **Conclusion.** So $V/W$ is a subquotient of $\mathcal A(\mathrm{GL}_n)^{Z(\mathbf A)}$. The converse inclusion is trivial.
3. *Cuspidality.* Unipotent radicals of parabolics map isomorphically under $q$, and $N(F)\backslash N(\mathbf A)\simeq\bar N(F)\backslash\bar N(\mathbf A)$, so constant terms agree. A cuspidal `Rep` ($W=0$) with trivial central character already lies in $\mathcal A_{\rm cusp}(\mathrm{GL}_n)^{Z(\mathbf A)}$.
4. *Induction.* In the pinned induced space [`InInd σ`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Functoriality/Statements/Statements/AutomorphicRepresentations/Defs.lean#L75-L77), $Z(\mathbf A)$ acts by $\prod\omega_{\sigma_i}$ times $\prod|\det|^{\rho_i m_i}$. The second factor is trivial because $\sum_im_i\rho_i=0$. So when $\prod\omega_{\sigma_i}=1$ the space is the pullback of the $\mathrm{PGL}_n$ induced space. Quotients and constituents then correspond. The statement on $\bar M$ is the same argument applied to $M$ and $Z$, by Lemma 3.1.
5. *Local components.* A local component of $P$ (pinned `Rep.Loc`) has central character $\omega_{P,v}$, so it is inflated from $\mathrm{PGL}_n(F_v)$ exactly when $\omega_{P,v}=1$. $\square$

**Lemma 3.3 (local parameters land in $\mathrm{SL}_n$).**
- For an irreducible $\pi_v$ of $\mathrm{GL}_n(F_v)$ with trivial central character, $\det\mathrm{rec}(\pi_v)=\omega_{\pi_v}\circ a=1$ by pinned `cc`. The monodromy is nilpotent, hence traceless. So $\mathrm{rec}(\pi_v)$ is an $\mathrm{SL}_n$-valued WD representation.
- Since $\mathrm{rec}$ is bijective (`inj`, `surj`), irreducible representations of $\mathrm{PGL}_n(F_v)$ biject with $\mathrm{SL}_n(\mathbf C)$-conjugacy classes of Frobenius-semisimple $\mathrm{SL}_n$-valued WD parameters (Lemma 3.5).
- **Archimedean places.** By Langlands' classification $\det\phi_{\pi,\tau}$ corresponds to the central character [Lan73], [Kn94, §3]. So $\phi_{\pi,\tau}$ is $\mathrm{SL}_n$-valued, and its Hodge types satisfy $\sum p=\sum q=0$.
- **$L$-algebraicity.** The pinned condition `Model.Algebraic` (integral Hodge types) is therefore equivalent to $p_\tau,q_\tau\in X_*(T_{\mathrm{SL}_n})$, the intrinsic $L$-algebraicity for $\widehat G=\mathrm{SL}_n$. $\square$

**Lemma 3.4 (determinant ↔ central character).** Let $P$ be a pinned `Rep` of $\mathrm{GL}_n$ with family $\varphi$ and central character $\omega_P$. Let $\rho:G_F\to\mathrm{GL}_n(\overline{\mathbf Q}_\ell)$ be continuous with `Matching ι ρ φ`. Then for $k\in\mathbf Z$:
$$\det\rho=\varepsilon^k\iff\omega_P=|\cdot|^k.$$
In particular $\det\rho=1\iff\omega_P=1$. This applies equally to nonsemisimple $\rho$, since $\det\rho=\det\rho^{ss}$.

*Proof.* For almost all $v$ the parameter $\varphi_v$ is unramified and $\det\varphi_v(\Phi)=\omega_{P,v}(a(\Phi))=\omega_{P,v}(\varpi_v)$, by `cc` and `IsArt`. Here $\omega_{P,v}$ is unramified because $a$ maps inertia onto $\mathcal O_v^\times$. Matching gives $\det\iota\rho(\mathrm{Frob}_v)=\omega_{P,v}(\varpi_v)$.

(⇐) If $\omega_P=|\cdot|^k$, then $\det\rho$ and $\varepsilon^k$ agree on almost all Frobenius elements. Chebotarev and continuity give $\det\rho=\varepsilon^k$.

(⇒) If $\det\rho=\varepsilon^k$, then $\chi=\omega_P|\cdot|^{-k}$ is trivial on $F_v^\times$ for all $v\notin S$, where $S$ is finite and contains the archimedean places. Weak approximation makes $F^\times$ dense in $\prod_{v\in S}F_v^\times$. So $F^\times\mathbf A^{S,\times}$ is dense in $\mathbf A^\times$, and $\chi=1$ by continuity. $\square$

**Lemma 3.5 ($\mathrm{GL}$- vs $\mathrm{SL}$-conjugacy).** Let $K$ be algebraically closed. If $A\in\mathrm{GL}_n(K)$ intertwines two families of $\mathrm{SL}_n(K)$-valued data (Galois or Weil group values, a monodromy operator, an archimedean $j$-operator), then so does $cA\in\mathrm{SL}_n(K)$ whenever $c^n=\det A^{-1}$. Hence GL-conjugacy and SL-conjugacy agree on all objects in the theorem. $\square$

**Lemma 3.6 (component groups are trivial).** Let $\phi$ be a homomorphism into $\mathrm{SL}_n(K)$ that is completely reducible in the standard representation. It may be a Galois, Weil–Deligne/$W_F\times\mathrm{SL}_2$, archimedean or Arthur $L_F\times\mathrm{SL}_2$ parameter. Then $S_\phi=\pi_0(Z_{\mathrm{SL}_n}(\phi)/\mu_n)=1$.

*Proof.* Write $\phi=\bigoplus_i\phi_i^{\oplus m_i}$ with the $\phi_i$ irreducible, pairwise distinct, of dimension $d_i$.
- **Centralizers.** $Z_{\mathrm{GL}_n}(\phi)=\prod\mathrm{GL}_{m_i}$, acting by $g_i\otimes1_{d_i}$, so $Z_{\mathrm{SL}_n}(\phi)=\{(g_i):\prod\det(g_i)^{d_i}=1\}$.
- **Reduction to a torus.** Via the block determinants $s_i=\det g_i$, with connected fibres $\prod\mathrm{SL}_{m_i}$, its component group is that of $\{s\in\mathbf G_m^r:\prod s_i^{d_i}=1\}$. That is $\mu_g$ with $g=\gcd(d_i)$, detected by $s\mapsto\prod s_i^{d_i/g}$.
- **Surjectivity from the center.** A scalar $\zeta\in\mu_n$ has $s_i=\zeta^{m_i}$ and maps to $\zeta^{n/g}$, which runs over all of $\mu_g$.

So $\mu_n$ meets every component. ([checks/pgl_full_closure_checks.py](checks/pgl_full_closure_checks.py) verifies this on finite-order points for $n\le9$.) $\square$

**Lemma 3.7 (centered strings).** A finite multiset $E$ of elements of $\tfrac12\mathbf Z$ is a union of centered strings $S_m=\{\tfrac{m-1}2-j:0\le j<m\}$ in at most one way. The number of strings of length $m$ equals $c_E(\tfrac{m-1}2)-c_E(\tfrac{m+1}2)$, where $c_E$ counts multiplicity.

*Proof.* $c_E(e)$ counts the strings of length at least $2|e|+1$ and of the parity of $2e+1$. $\square$ (Brute-force check up to total length 14 in the same script.)

**Lemma 3.8 ($L$-algebraicity is an infinitesimal-character condition).** For $\mathrm{GL}_n(\mathbf R)$ and $\mathrm{GL}_n(\mathbf C)$ the Hodge types of a parameter are determined by its infinitesimal character:
- at a complex place, $\phi|_{\mathbf C^\times}=z^{-p}\bar z^{-q}$;
- at a real place, $q$ is a permutation of $p$, and the multiset $p$ is the infinitesimal character.

Constituents of one induced representation share their infinitesimal character, and the infinitesimal character of $\mathrm{Ind}\,\sigma$ is the union of those of the $\sigma_i$. Therefore all constituents of $\mathrm{Ind}\,\sigma$ are $L$-algebraic iff $\boxplus\sigma_i$ is iff every $\sigma_i$ is. $\square$

## 4. Proof of (A)

**Construction of $\rho\mapsto\Pi_\rho$.** Let $\rho\in\mathrm{Par}^{ss}(n)$. By `AdicReciprocity.automorphic` there is an isobaric $\psi$, the family of an actual `Rep` $P$, with `Matching ι ρ ψ`. By `cuspidal`, $\psi$ is `Algebraic`. Lemma 3.4 gives $\omega_P=1$. Lemmas 3.2 and 3.3 then make $P$ an $L$-algebraic isobaric representation $\Pi_\rho$ of $\mathrm{PGL}_n$.

**Well-definedness.** If $\psi'$ is another isobaric family matching $\rho$, then $\psi\simeq\psi'$ by `form_unique`. The underlying representations are isomorphic by `Gs.IsAutomorphic.isobaric`. Conjugating $\rho$ changes nothing.

**Inverse map.** Let $\Pi\in\mathrm{IR}^{\rm alg}(n)$. Its inflation is a pinned `Isobaric` with `Algebraic` family (Lemmas 3.2 and 3.3). By `galois` it is matched by a semisimple geometric $\rho$. Lemma 3.4 gives $\det\rho=1$. Two such $\rho$ are GL-conjugate by `representation_unique`, hence SL-conjugate by Lemma 3.5.

**Bijectivity and uniqueness.** The two maps are mutually inverse by the uniqueness clauses. Any bijection with the Satake property is this one: by Chebotarev and Brauer–Nesbitt, almost-everywhere characteristic polynomials determine a semisimple $\rho$ up to conjugacy.

**(A1).** Let $\Pi_\rho=\boxplus\sigma_i$.
- By Lemma 3.8 each $\sigma_i$ is $L$-algebraic.
- Applying `AdicReciprocity` in rank $n_i$, `cuspidal` attaches to $\sigma_i$ an irreducible $\rho'_i$.
- Satake parameters add (`Fam.Sum`), so $\bigoplus\rho'_i$ matches $\Pi_\rho$, and `representation_unique` gives $\bigoplus\rho'_i\simeq\rho$.
- By Jordan–Hölder, $\{\rho'_i\}=\{\rho_i\}$. Lemma 3.4 in rank $n$ gives $\prod\det\rho_i=1$.
- The cuspidal case is `cuspidal` together with Lemma 3.2.

**(A2).** `Place.Compatibility.semisimple` gives, at every finite $v$ (including $v\mid\ell$), $\iota\mathrm{WD}_v(\rho)\simeq\psi_v=\mathrm{rec}(\Pi_{\rho,v})$ with no semisimplification. The pinned `WD` type has semisimple Weil part (field `ss`), so $\mathrm{WD}_v(\rho)$ is Frobenius-semisimple. Pinned `IsobaricReciprocityFor.frobenius` states this independently. Both sides have determinant one (Lemma 3.3), so Lemma 3.5 upgrades the isomorphism to $\mathrm{SL}_n$-conjugacy. The remaining equivalences are `Place.IsCompatible.places`; for $\Pi_v$ spherical, see `Gs.vectors`.

**(A3).** This is `Place.IsCompatible.hodgeTate` and `sign`. $\det\rho(c)=1$, so the conjugator can be taken in $\mathrm{SL}_n$ (Lemma 3.5).

**(A4).** Purity of irreducible constituents is `Field.GeometricRepresentations`. $\ell$-independence is `Place.Independence` (or `IsobaricIndependence`) together with Lemma 3.5. $\square$

## 5. Proof of (B)

**(B1).**
- By Lemma 3.2, $\pi$ is a pinned `Rep` with trivial central character.
- By [BJ79, §4] (Langlands' theorem that every automorphic representation is a constituent of a representation induced from a cuspidal one), it is a constituent of $\mathrm{Ind}\,\sigma$ for some cuspidal $\sigma$ on a Levi $M$. Comparing central characters gives $\prod\omega_{\sigma_i}=1$.
- Every constituent has the Satake parameters of the spherical constituent. So the datum $\{\sigma_i\}$ is determined up to permutation by the almost-everywhere Satake parameters of $\pi$ [JS81, Thm. 4.4].
- $\Pi(\pi)=\boxplus\sigma_i$ exists as an automorphic representation by [Lan79, Prop. 2]. It is $L$-algebraic by Lemma 3.8.
- `Gs.IsAutomorphic.constituents` (⇐) shows that $\rho_\pi$, defined by $\Pi_{\rho_\pi}=\Pi(\pi)$, Satake-matches $\pi$.
- Uniqueness up to semisimplification is Chebotarev with Brauer–Nesbitt.

**(B2).**
- **Fibre description.** The global induced representation is the restricted tensor product $\otimes'_vI_v$. Its irreducible subquotients are the $\otimes'\pi_v$ with $\pi_v\in\mathrm{JH}(I_v)$ equal to the spherical constituent for almost all $v$ [Fla79].
- **The spherical constituent is $\Pi_v$.** By `Gs.vectors` the isobaric component $\Pi_v$ is spherical wherever $\rho$ is unramified, so it is that constituent.
- **Membership.** Each such $\otimes'\pi_v$ is automorphic [Lan79, Prop. 2] and $L$-algebraic (Lemma 3.8). Conversely every $\pi$ with $\Pi(\pi)=\Pi$ has this form, by (B1).
- **Traces.** `Gs.IsAutomorphic.constituents` gives trace equality at every finite $v$.
- **Isomorphism.** Since $\mathrm{rec}$ is injective (`inj`), $\mathrm{rec}(\pi_v)\simeq\mathrm{rec}(\Pi_v)=\iota\mathrm{WD}_v(\rho_\pi)$ by (A2) holds iff $\pi_v\simeq\Pi_v$.
- **Archimedean places.** These follow from Lemma 3.8 and injectivity of Langlands' archimedean classification.

**(B3).**
- **Existence and uniqueness.** `Field.GeometricRepresentations` supplies the isobaric $\psi$ matching $\rho$. `Gs.Automorphy` then gives `own`: a `Rep` $P$ whose finite parameters are the F-semisimplified $\mathrm{WD}_v(\rho)$ and whose archimedean parameters are $\psi_\infty$. It is unique up to isomorphism among all `Rep`s with that property.
- **Descent to $\mathrm{PGL}_n$.** $P$ matches $\rho$ and $\det\rho=1$, so Lemma 3.4 gives $\omega_P=1$, and Lemma 3.2 makes $P$ a $\mathrm{PGL}_n$ representation $\pi_\rho$. It is $L$-algebraic because $\psi$ is.
- **Its isobaric representative.** By (B1) and `constituents`, $\Pi(\pi_\rho)=\Pi_{\rho^{ss}}$.
- **The two special cases.** If $\rho$ is semisimple, `agree` gives $\pi_\rho=\Pi_\rho$. The rank criterion is `monodromy`: the isobaric $N$ has rank at most that of $N(\rho_v)$ in every power, with equality iff $\mathrm{WD}_v(\rho)$ F-semisimplifies to $\psi_v$. Then apply (B2).

**(B4).** See D2 and D3 in §8. $\square$

## 6. Proof of (C)

**(C1).**
- **Quotient.** Lemma 3.1 identifies $L^2(\mathrm{PGL}_n(F)\backslash\mathrm{PGL}_n(\mathbf A))$ with $L^2(\mathrm{GL}_n(F)Z(\mathbf A)\backslash\mathrm{GL}_n(\mathbf A))$, i.e. the space of trivial central character.
- **Discrete spectrum of $\mathrm{GL}_n$.** For a fixed unitary central character it is $\widehat\bigoplus\mathrm{Speh}(\sigma,m)$ with multiplicity one. The residual part is [MW89] (construction: [Jac84]); cuspidal multiplicity one is Shalika and Piatetski-Shapiro; distinctness is [JS81].
- **$\mathrm{Speh}$ is isobaric.** $\mathrm{Speh}(\sigma,m)$ is the irreducible quotient of the induced representation from $\sigma|\det|^{(m-1)/2}\otimes\dots\otimes\sigma|\det|^{-(m-1)/2}$ [MW89], i.e. the isobaric sum.
- **Central character.** It is $\omega_\sigma^m\cdot|\cdot|^{a\sum_j((m-1)/2-j)}=\omega_\sigma^m$.

**(C2).**
- **$L$-algebraicity.** The archimedean parameter of $\mathrm{Speh}(\sigma,m)$ is $\bigoplus_j\phi_\sigma|\cdot|^{(m-1)/2-j}$ (pinned `lang`; [Kn94]). The summands differ by integral twists, so the first claim follows from Lemma 3.8.
- **Shape of the parameter.** By (A1) the constituents of $\rho$ are the parameters of $\sigma|\det|^{(m-1)/2-j}$. The Satake parameters of $\sigma'|\det|^{-j}$ are $q_v^{j}$ times those of $\sigma'$, and $\varepsilon^{-j}(\mathrm{Frob}_v)=q_v^{j}$. Uniqueness in rank $a$ then gives $\rho_{\sigma'|\det|^{-j}}=\rho_{\sigma'}(-j)$. So $\rho=\bigoplus_j\tau(-j)$ with $\tau=\rho_{\sigma|\det|^{(m-1)/2}}$.
- **Purity of $\tau$.** By `IsExact.tempered`, $\sigma|\det|^{(m-1)/2}$ becomes unitary tempered after twisting by $|\det|^{wt/2}$. Since $\sigma$ is unitary, $wt=1-m$. So the Satake parameters of $\tau$ have absolute value $q_v^{(1-m)/2}$, and $\tau$ is pure of weight $1-m$.
- **Converse.** Suppose $\rho=\bigoplus_j\tau(-j)$ with $\tau$ irreducible and pure of weight $1-m$. Let $\sigma_\tau$ be the cusp of $\tau$ (A1), and put $\sigma=\sigma_\tau|\det|^{-(m-1)/2}$. Then $|\omega_\sigma(\varpi_v)|=1$ almost everywhere, so $|\omega_\sigma|=1$ and $\sigma$ is unitary. Hence $\Pi_\rho=\mathrm{Speh}(\sigma,m)$, which is discrete by (C1). Its central character is trivial by Lemma 3.4.
- **The weight condition is needed.** For $\tau$ of weight $0$, $\tau\oplus\tau(-1)$ gives $\sigma\boxplus\sigma|\det|^{-1}$, which is not discrete.

**(C3).**
- **$\pi_\psi$ determines $\psi$.** The cuspidal support of $\pi_\psi$ is determined [JS81]. Each cusp is uniquely (unitary)·$|\det|^{x}$. Grouping by unitary part, Lemma 3.7 recovers the strings uniquely.
- **The $L^2$ spectrum.** By Langlands' spectral decomposition [Lan76], [MW95], $L^2$ is a sum over associate classes of discrete data $(\bar M,\sigma)$ of direct integrals of $\mathrm{Ind}(\sigma\otimes i\lambda)$. Here $\sigma=\otimes\mathrm{Speh}(\sigma_i,m_i)$ by (C1) applied to each block. Unitary parabolic induction for $\mathrm{GL}$ is irreducible: Bernstein at finite places, Vogan at archimedean places, as recorded in [Art13, §1.3]. So each fibre is its own Langlands quotient $\pi_\psi$ with $\psi=\boxplus(\sigma_i|\det|^{i\lambda_i})\boxtimes S_{m_i}$.
- **Galois description.** Apply (C2) block by block. Uniqueness is Lemma 3.7 again.

**(C4).**
- Lemma 3.6 gives $S=1$ for all parameters.
- Lemma 3.3 makes local $L$-packets singletons.
- Arthur's multiplicity formula with $S_\psi=1$ predicts multiplicity one, which (C1) proves directly. $\square$

## 7. Proof of (D)

- **The shift.** For $\mathrm{PGL}_n$ the half-sum of positive roots is $\delta=(\tfrac{n-1}2-i)_{i<n}$. It is integral iff $n$ is odd, and $\delta+\tfrac{n-1}2\mathbf 1\in\mathbf Z^n$ has sum $n(n-1)/2$.
- **C-algebraic ↔ twisted $L$-algebraic.** So $\pi$ is C-algebraic, i.e. its Hodge types lie in $\delta+X^*(T_{\mathrm{PGL}_n})$ [BG14], iff $\pi|\det|^{(n-1)/2}$ is an $L$-algebraic $\mathrm{GL}_n$ representation with central character $|\cdot|^{n(n-1)/2}$. The twist shifts every Hodge type by $\tfrac{n-1}2$.
- **The bijection.** Apply the isobaric clauses as in §4 and Lemma 3.4 with $k=n(n-1)/2$.
- **Local twist.** The local twist is pinned `tw`.
- **Parity of $n$.** For odd $n$, $\varepsilon^{n(n-1)/2}=(\varepsilon^{(n-1)/2})^n$. For even $n$ no geometric character $\chi$ has $\chi^n=\varepsilon^{n(n-1)/2}$: its Hodge–Tate weight would be $\pm\tfrac{n-1}2\notin\mathbf Z$. $\square$

## 8. Diagnostics: minimal examples for the false formulations

**D1 (L² is the wrong automorphic object). $\mathrm{PGL}_2$ over $\mathbf Q$, $\rho=\varepsilon\oplus\varepsilon^{-1}\in\mathrm{Par}^{ss}(2)$.**
- **The isobaric partner.** $\Pi_\rho=|\cdot|\boxplus|\cdot|^{-1}$, with Satake parameters $\{p,p^{-1}\}$. The induced representation is irreducible everywhere:
  - at $p$ the ratio $|\cdot|^2\ne|\cdot|^{\pm1}$;
  - at $\infty$ the ratio $|x|^2$ is not of the form $x^k\mathrm{sgn}(x)$.

  So $\Pi_\rho$ is the full induced representation, realized in $\mathcal A(\mathrm{PGL}_2)$ by Eisenstein series, which are regular at that point (pinned `Isobaric` asserts the realization).
- **Not unitary.** Its component at $p$ is the unramified principal series with exponent $1>\tfrac12$. That lies outside the complementary series, so it is not unitarizable [Bu97, Thm. 4.6.7].
- **Consequence.** $\Pi_\rho$ occurs neither in $L^2_{\rm disc}$ nor in the continuous spectrum. A formulation "geometric parameters ↔ $L^2$ automorphic representations" is false. Nor is $\rho$ of Arthur type in (C3): the exponents $\{1,-1\}$ are not a union of centered strings.

**D2 (no bijection with nonsemisimple parameters). $\mathrm{PGL}_3$ over $\mathbf Q$.**
- **The family.** Let $p\ne q$ be primes different from $\ell$, and let $\kappa_p,\kappa_q\in H^1(G_{\mathbf Q},\mathbf Z_\ell(1))$ be their Kummer classes. For $(x,y)\in\mathbf Z_\ell^2$ put
$$\rho_{x,y}=\begin{pmatrix}\varepsilon&x\kappa_p+y\kappa_q&0\\0&1&0\\0&0&\varepsilon^{-1}\end{pmatrix}\in\mathrm{Par}(3).$$
  It is a valid representation because $\kappa(gh)=\kappa(g)+\varepsilon(g)\kappa(h)$.
- **Geometric.** $\rho_{x,y}$ is unramified outside $\{p,q,\ell\}$. At $\ell$ it is crystalline, since $p,q$ are $\ell$-adic units and Kummer classes of units lie in $H^1_f(\mathbf Q_\ell,\mathbf Q_\ell(1))$ [BK90, Ex. 3.9].
- **Identical local data.** For $xy\ne0$ the F-semisimplified $\mathrm{WD}_v$ is independent of $(x,y)$ at every finite place:
  - at $p$ (resp. $q$), $\kappa_p|_{I_p}$ is the tame character $t_\ell$ while $\kappa_q|_{I_p}=0$, so $N\ne0$ links the $1$-line to the $\varepsilon$-line exactly when $x\ne0$ (resp. $y\ne0$);
  - elsewhere the representation is unramified with distinct Frobenius eigenvalues, and at $\ell$ it is crystalline.

  The Hodge–Tate weights and $\rho(c)$ (an involution with trace $-1$) also coincide, since they depend only on $\rho^{ss}=\varepsilon\oplus1\oplus\varepsilon^{-1}$.
- **Pairwise distinct classes.** Isomorphisms preserve the $\varepsilon^{-1}$-summand and the unique $\varepsilon$-line, so $\rho_{x,y}\simeq\rho_{x',y'}$ iff $[x\kappa_p+y\kappa_q]$ and $[x'\kappa_p+y'\kappa_q]$ are proportional. Moreover $\kappa_p,\kappa_q$ are independent modulo coboundaries $b(\varepsilon-1)$: restrict to $I_p$ and $I_q$, where $\varepsilon$ is trivial. So $(x:y)\mapsto\rho_{x,y}$ embeds the uncountable set $\{(x:y)\in\mathbf P^1(\mathbf Q_\ell):xy\ne0\}$.
- **One automorphic representation for all of them.** All $\rho_{x,y}$ give the same $\pi_\rho=:\pi_{p,q}$ under (B3), by uniqueness in `own`. It is a non-isobaric constituent of $\mathrm{Ind}(|\cdot|\otimes1\otimes|\cdot|^{-1})$, whose isobaric member is the trivial representation $\mathbf 1=\mathrm{Speh}(1,3)=\pi_{1\boxtimes S_3}$.
- **Countability.** $\mathrm{AR}^{\rm alg}(3)$ is countable:
  - every $\pi$ is a constituent of $\mathrm{Ind}\,\sigma$ with $\sigma$ cuspidal and $L$-algebraic [BJ79], Lemma 3.8;
  - restricted to $\mathrm{GL}_m(\mathbf A)^1$, cusps occur discretely in a separable $L^2_{\rm cusp}$;
  - $L$-algebraicity fixes the central exponent modulo $\mathbf Z$;
  - each local induced representation has finite length, and $\pi_v=\Pi_v$ almost everywhere.
- **Conclusion.** No injective map exists from $\mathrm{Par}(3)$ to $\mathrm{AR}^{\rm alg}(3)$, whatever compatibility is imposed. The extension class is global Selmer data that no local or automorphic invariant records.

**D3 (constituents not attached to any geometric parameter). Same $\mathrm{PGL}_3/\mathbf Q$ datum.**
- **The constituent.** $\mathrm{Ind}_{B(\mathbf R)}(|\cdot|\otimes1\otimes|\cdot|^{-1})$ is infinite-dimensional and has the trivial representation as quotient, so it has a constituent $\pi'_\infty\not\simeq\mathbf 1_\infty$. (Its adjacent ratios are $|x|=x\,\mathrm{sgn}\,x$, which are reducible.) Then $\pi'=\pi'_\infty\otimes\mathbf 1_f$ is an $L$-algebraic automorphic representation [Lan79, Prop. 2], Lemma 3.8. It Satake-matches $\varepsilon\oplus1\oplus\varepsilon^{-1}$.
- **No geometric parameter reaches it.** Every geometric $\rho$ with $\rho^{ss}\simeq\varepsilon\oplus1\oplus\varepsilon^{-1}$ has the same Hodge–Tate weights and the same class of $\rho(c)$; an involution is determined by its trace. By `own`, $(\pi_\rho)_\infty$ has the isobaric parameter, so $(\pi_\rho)_\infty\simeq\mathbf 1_\infty$. Hence $\pi'\ne\pi_\rho$ for every $\rho$.
- **Conclusion.** "Every automorphic representation corresponds to some, possibly nonsemisimple, geometric parameter" is false.

**(F1) from D2 and D3.** Together, D2 and D3 exhibit three pairwise distinct $L$-algebraic automorphic representations with the same semisimple parameter $\varepsilon\oplus1\oplus\varepsilon^{-1}$: $\mathbf 1$, $\pi_{p,q}$ and $\pi'$. Only $\mathbf 1$ lies in $L^2$, and only $\mathbf 1$ is isobaric. This is the minimal diagnostic for (F1).

**D4 (the excluded discrete representation is outside the formulation, not unproved).**
- **Not $L$-algebraic.** The trivial representation of $\mathrm{PGL}_2(\mathbf A_{\mathbf Q})$ is residual, with Satake parameters $\{p^{1/2},p^{-1/2}\}$. Its Hodge types $\pm\tfrac12$ are not integral, so it is not $L$-algebraic.
- **No $\mathrm{SL}_2$ parameter exists.** Such a parameter would be $\chi\oplus\chi^{-1}$ with $\chi^2=\varepsilon^{\pm1}$. No geometric character has this property, by Hodge–Tate weights.
- **Its place in (D).** It is C-algebraic and corresponds under (D) to $1\oplus\varepsilon$, with determinant $\varepsilon=\varepsilon^{n(n-1)/2}$.

## 9. Closure dossier under the completion contract

| Test | Discharge |
|---|---|
| **Domain and coverage** | All number fields $F$, all $n\ge1$, all $\ell$ and $\iota$, split $\mathrm{PGL}_n$ (inner forms are separate rows). $L$-algebraic normalization in (A)–(C), C-algebraic in (D). Every allowed object is covered: reducible and nonregular parameters; nongeneric (Speh), residual, induced and non-unitary isobaric representations (A, C); every other automorphic representation and every nonsemisimple parameter through exact attachment rules (B). The excluded data are non-isobaric constituents and nonsemisimple parameters in the *bijection*, and non-$L$-algebraic representations. D2–D4 show they lie outside any bijective formulation rather than being unproved |
| **Two directions** | (A) constructs actual automorphic representations from parameters (pinned `automorphic` + Lemmas 3.2, 3.4) and parameters from representations (`galois`). (B1)/(B3) go both ways for arbitrary representations and parameters. Occurrence is actual: pinned `Isobaric` and `own` assert actual `Rep`s, and (C1) gives $L^2$ occurrence |
| **Local–global compatibility** | Every finite place, including $v\mid\ell$ via $D_{\rm pst}$, with monodromy, Frobenius-semisimplicity and $\mathrm{SL}_n$-conjugacy (A2). Archimedean Hodge–Tate and complex-conjugation conjugacy (A3). $\ell$-independence (A4). Twisting normalizations: $|\cdot|^s\leftrightarrow\varepsilon^s$ (§1), and C-algebraic (D). Relevance is automatic (split). Where naive WD fails, (B2) and (B3) give the exact replacement |
| **Packets and multiplicity** | $S=1$ for every parameter (Lemma 3.6), so there are no enhancements and $L$-packets are singletons. Discrete multiplicity one (C1). Arthur data are recovered uniquely (C3). Genuine members are distinguished from Satake shadows: the fibres of (B2) and the uncountable fibre of D2 |
| **Dependencies** | §2 lists the exact pinned clauses; §10 lists the published theorems. New bridge arguments: Lemmas 3.2–3.8 and §§4–7. **Independent review: pending.** Promotion to `#` requires it |
| **Lean** | Not attempted. No Lean claim is made |

## 10. Theorem-by-theorem source map

| Result | Pinned GL clauses | Published theorems | New argument |
|---|---|---|---|
| Lemma 3.1 | — | Hilbert 90 for $\mathbf G_m$ over $F,F_v,\mathcal O_v$ | [split-pgl.md](split-pgl.md) |
| Lemma 3.2 | `Rep`, `InInd`, `Rep.Loc` | norms on reductive groups [MW95, I.2] | generalized-eigenspace descent |
| Lemma 3.3 | LLC `cc`, `inj`, `surj` | archimedean LLC [Lan73], [Kn94] | — |
| Lemma 3.4 | `Matching`, `HasFrobeniusEigenvalues`, LLC `cc`, `IsArt` | Chebotarev; weak approximation | ✓ |
| Lemmas 3.5–3.8 | — | — | ✓ (script for 3.6, 3.7) |
| (A) | `AdicReciprocity` (`automorphic`, `galois`, `form_unique`, `representation_unique`, `cuspidal`), `Gs.isobaric` | Brauer–Nesbitt, Chebotarev | §4 |
| (A1) | `AdicReciprocity` in ranks $n_i$, `Fam.Sum` | — | §4 |
| (A2) | `Place.Compatibility.semisimple`, `places`; `IsobaricReciprocityFor.frobenius`; `Gs.vectors` | — | Lemma 3.5 |
| (A3) | `Place.IsCompatible.hodgeTate`, `sign` | — | Lemma 3.5 |
| (A4) | `Field.GeometricRepresentations`, `Place.Independence`, `IsobaricIndependence` | — | Lemma 3.5 |
| (B1) | `Gs.constituents` | [BJ79, §4], [Lan79, Prop. 2], [JS81, Thm. 4.4] | §5 |
| (B2) | `Gs.constituents`, `Gs.vectors`, LLC `inj` | [Fla79], [Lan79], Langlands classification | §5 |
| (B3) | `Field.GeometricRepresentations`, `Gs.Automorphy` (`own`, `agree`, `monodromy`) | — | Lemmas 3.2, 3.4 |
| (C1) | — | [MW89], [Jac84], Shalika / Piatetski-Shapiro, [JS81] | Lemma 3.1 |
| (C2) | `IsExact.tempered`, LLC `lang`, (A1) | — | §6 |
| (C3) | (A) | [Lan76], [MW95], [Art13, §1.3] (Bernstein, Vogan) | Lemma 3.7 |
| (C4) | LLC | Arthur's multiplicity formula (as a consistency check only) | Lemma 3.6 |
| (D) | as (A), LLC `tw` | [BG14] definitions | §7 |
| D1 | `Model.Isobaric` | unitary dual of $\mathrm{GL}_2(\mathbf Q_p)$ [Bu97, Thm. 4.6.7] | §8 |
| D2 | `Gs.own`, `monodromy` | Kummer theory; [BK90, Ex. 3.9]; [BJ79] | §8 |
| D3 | `Gs.own` | [Lan79, Prop. 2] | §8 |

### What this closes, and what it does not

- **Mathematical content.** Subject to independent review, the split $\mathrm{PGL}_n$ row is closed under the contract's first five tests, conditional on the pinned GL package. The unique missing ingredient for a `#` is the review itself.
- **Lean.** Nothing here is formalized.
- **Out of scope.** The SLₙ, inner-form and restriction-of-scalars rows are untouched.

The reduction also shows which pinned clauses a Lean development of the full row would need to import: `AdicReciprocity`, `Place.Result`, `Gs.Result` and `IsLocalLanglandsData`. The irreducible `ReciprocityFor` alone does not suffice.

## References

- [Art13] J. Arthur, *The Endoscopic Classification of Representations*, AMS Colloq. Publ. 61 (2013), §1.3.
- [BG14] K. Buzzard, T. Gee, *The conjectural connections between automorphic representations and Galois representations*, LMS Lecture Notes 415 (2014).
- [BJ79] A. Borel, H. Jacquet, *Automorphic forms and automorphic representations*, Proc. Sympos. Pure Math. 33.1 (1979), §4.
- [BK90] S. Bloch, K. Kato, *L-functions and Tamagawa numbers of motives*, Grothendieck Festschrift I (1990), Example 3.9.
- [Bu97] D. Bump, *Automorphic Forms and Representations*, CUP (1997), Thm. 4.6.7.
- [Fla79] D. Flath, *Decomposition of representations into tensor products*, Proc. Sympos. Pure Math. 33.1 (1979).
- [Jac84] H. Jacquet, *On the residual spectrum of GL(n)*, LNM 1041 (1984).
- [JS81] H. Jacquet, J. Shalika, *On Euler products and the classification of automorphic forms II*, Amer. J. Math. 103 (1981), Thm. 4.4.
- [Kn94] A. Knapp, *Local Langlands correspondence: the archimedean case*, Proc. Sympos. Pure Math. 55.2 (1994).
- [Lan73] R. P. Langlands, *On the classification of irreducible representations of real algebraic groups* (1973; publ. 1989).
- [Lan76] R. P. Langlands, *On the Functional Equations Satisfied by Eisenstein Series*, LNM 544 (1976).
- [Lan79] R. P. Langlands, *On the notion of an automorphic representation*, Proc. Sympos. Pure Math. 33.1 (1979), Prop. 2.
- [MW89] C. Mœglin, J.-L. Waldspurger, *Le spectre résiduel de GL(n)*, Ann. Sci. ÉNS 22 (1989).
- [MW95] C. Mœglin, J.-L. Waldspurger, *Spectral Decomposition and Eisenstein Series*, CUP (1995).
