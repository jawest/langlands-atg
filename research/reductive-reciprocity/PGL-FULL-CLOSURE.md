# Split PGLₙ: full arithmetic closure dossier

*Status: reviewed conditional mathematical closure of the split $\mathrm{PGL}_n$ row, for all $n\ge1$ and all number fields. It is conditional only on the classical reading of the pinned `constantterm/gln` statements at [9924a35](https://github.com/constantterm/gln/tree/9924a353b78b2920c20fdf585ae0e302d6206451) and on the published theorems of §13.*

*The dossier is mathematical only:*
- *Independent review of the core (A)–(D), including the pinned statement interfaces and the published constituent, norm-twist and spectral inputs, completed 30 December 2026. The corrected text below is the mathematical claim; it is conditional on gln's classical interpretation.*
- *No Lean statement or proof has been built or checked; §11 specifies the interface for a later Lean lane. The upstream GL proof is not independently certified by this dossier.*
- *The Full meter counts this one row, not the Lean meter. The optional extension-realization discussion does not enlarge the closure target.*

*It extends, and does not modify, [split-pgl.md](split-pgl.md).*

*Revision 2 and the independent review make the following changes:*
- *Theorem D now covers every C-algebraic constituent and every geometric parameter of determinant $\varepsilon^{n(n-1)/2}$, with the Buzzard–Gee C-group formulation.*
- *The new §8 gives the exact equivalence relation of the `own` attachment and a Poitou–Tate criterion for its image. Both are kept separate from the closure target.*
- *Diagnostics D1, D3 and D4 are rewritten as requested. The complex-conjugation comparison for non-isobaric constituents is now explicit, and so is the distinction between continuous-spectrum fibres and $L^2$ occurrence.*
- *The contract dossier, the verification of hypotheses and the Lean interface are written out in full. The review also makes the central-character and purity shifts explicit, restricts uniqueness for `own` to its prescribed infinity type, and replaces the length-three extension calculation by a symmetric-square construction.*

## 0. Verdict

For the formulation of §1, the full split $\mathrm{PGL}_n$ case reduces to:
- the pinned GL package, through its isobaric, all-place, nonsemisimple, Flath and local-Langlands clauses (§2);
- published theorems: Langlands' constituent theorem, Mœglin–Waldspurger, the spectral decomposition and Kummer theory (§13).

The bridge arguments, Lemmas 3.1–3.10 and §§4–9, are proved here. **No further conjectural bridge is used for the closure target defined in §1.** This is the full split adjoint type-A case, not the other inner or central forms of type A. The full image-classification of nonsemisimple `own` is not a consequence of the pinned package and is not asserted.

The closure target consists of:
- **(A) Semisimple core.** Semisimple geometric $\mathrm{SL}_n$-parameters correspond bijectively to $L$-algebraic isobaric automorphic representations, compatibly at all places.
- **(B) Everything else.** Exact rules for every automorphic constituent and every nonsemisimple parameter, under the pinned `own` attachment.
- **(C) Spectrum.** The discrete and continuous spectrum, Arthur data and multiplicities.
- **(D) C-algebraic version.** The same three statements in the C-algebraic normalization.

**Outside the target.** Which non-isobaric constituents lie in the image of `own` is a separate Selmer realization problem; the pinned GL correspondence does not decide it. §8 gives:
- an exact Poitou–Tate criterion for one-step extensions;
- unconditional positive cases;
- the Bloch–Kato expectation.

No surjectivity is claimed. By D3, the image misses every constituent that differs from the isobaric one at infinity.

**Four false formulations, with minimal examples (§9).**

| False formulation | Example |
|---|---|
| (F1) A bijection between all automorphic representations and semisimple parameters | D2 and D3: three representations over $\varepsilon\oplus1\oplus\varepsilon^{-1}$ |
| (F2) A bijection with all geometric parameters | D2: uncountable fibres of `own`, against a countable automorphic side |
| (F3) A bijection between geometric parameters and the $L^2$ spectrum | D1: $\varepsilon\oplus\varepsilon^{-1}$ on $\mathrm{PGL}_2$ |
| (F4) Using $L$-algebraicity for even $n$ without the C-group | D4: the trivial representation of $\mathrm{PGL}_2$ |

## 1. Categories, objects and the theorem

**Data.**
- $F$ is a number field, $n\ge1$, $\ell$ is a prime and $\iota:\overline{\mathbf Q}_\ell\simeq\mathbf C$.
- $q:\mathrm{GL}_n\to\mathrm{PGL}_n$ has kernel $Z=\mathbf G_m$.
- A local Langlands datum $(a,\varepsilon_0,\mathrm{rec})$ satisfying [`IsLocalLanglandsData`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Reciprocity/RegularWeight/PadicGroups/LocalLanglands/Statement.lean#L176-L200) is fixed. It exists, and $\mathrm{rec}$ is unique up to isomorphism, by the pinned [`LLC`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Reciprocity/RegularWeight/PadicGroups/LocalLanglands/Statement.lean#L213-L217), which is part of [`Results.words`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Main.lean#L111).

**Conventions, fixed by the pinned statements.**
- **Frobenius.** Satake parameters are matched with eigenvalues of a *geometric* Frobenius $\mathrm{Frob}_v$; see [`Matching`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Clauses/NumberFields/ReciprocityModels/AdicStatement.lean#L18-L19) and [`HeckeM`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Functoriality/SmallRank/AutomorphicForms/GeneralLinearGroups/GlobalStatements.lean#L10-L12).
- **Cyclotomic twist.** Hence $|\cdot|^s\leftrightarrow\varepsilon^s$, where $\varepsilon$ is the cyclotomic character with $\varepsilon(\mathrm{Frob}_v)=q_v^{-1}$.
- **Weight.** "Pure of weight $w$" means the Frobenius eigenvalues have absolute value $q_v^{w/2}$.
- **Artin map.** Geometric Frobenius maps to a uniformizer ([`IsArt`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Reciprocity/RegularWeight/PadicGroups/LocalLanglands/Statement.lean#L86)).
- **Notation.** $\tau(k):=\tau\otimes\varepsilon^k$.

### 1.1 Galois side: the groupoid of parameters

- **The groupoid $\mathcal G_n$.** Its objects are continuous $\rho:G_F\to\mathrm{SL}_n(\overline{\mathbf Q}_\ell)$ that are geometric in the pinned sense [`Model.Geometric`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Clauses/NumberFields/ReciprocityModels/AdicDefs.lean#L10-L14):
  - inertia acts trivially outside a finite set of places;
  - $\rho$ is de Rham at every embedding $\overline F\to\overline{\mathbf Q}_\ell$ ([`IsDeRham`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Reciprocity/FontaineMazur/DeRham/Statement.lean#L24)).

  Its morphisms are conjugating elements of $\mathrm{SL}_n(\overline{\mathbf Q}_\ell)$, so automorphism groups are centralizers.
- **Isomorphism classes.** $\mathrm{Par}(n)=\pi_0\mathcal G_n$, and $\mathrm{Par}^{ss}(n)$ is the subset of semisimple classes.
- **Local data at finite places.**
  - $\mathrm{WD}_v(\rho)$ is the pinned [`IsWeilDeligne`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/WeilDeligne/Statement.lean#L54) representation: Grothendieck's construction for $v\nmid\ell$, Fontaine's $D_{\rm pst}$ for $v\mid\ell$.
  - $\mathrm{WD}_v(\rho)^{F\text{-ss}}$ is its Frobenius semisimplification (pinned `Semisimplifies`).
- **Archimedean data.** The Hodge–Tate multisets at each embedding, and the conjugacy class of $\rho(c_v)$ at real places.
- **C-algebraic groupoid $\mathcal G_n^C$.** Its objects are $\mathrm{GL}_n$-valued geometric $\rho$ with $\det\rho=\varepsilon^{n(n-1)/2}$, up to $\mathrm{GL}_n$-conjugacy. By Theorem D(iii) it is the groupoid of ${}^C\mathrm{PGL}_n$-parameters $\tilde\rho$ with $d\circ\tilde\rho=\varepsilon$.

### 1.2 Automorphic side

- **Automorphic representations.** $\mathcal A(\mathrm{PGL}_n)$ is the space of automorphic forms. $\mathrm{AR}(n)$ is the set of isomorphism classes of irreducible subquotients of $\mathcal A(\mathrm{PGL}_n)$, as $(\mathfrak g_\infty,K_\infty)\times\mathrm{PGL}_n(\mathbf A_f)$-modules. By Lemma 3.2 these are the pinned [`Rep`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Functoriality/Statements/Statements/AutomorphicRepresentations/Defs.lean#L40-L44)s of $\mathrm{GL}_n$ with trivial central character.
- **Local parameters.**
  - At a finite place, $\mathrm{rec}(\pi_v)$ is the $\mathrm{SL}_n$-valued Frobenius-semisimple parameter of the inflation (Lemma 3.3).
  - At an archimedean place, $\phi_{\pi,\tau}$ is the parameter. Its Hodge types $(p_{\tau,i},q_{\tau,i})$ are defined by $\phi|_{\mathbf C^\times}=z^{-p}\bar z^{-q}$.
- **Algebraicity [BG14, Defs. 3.1.1–3.1.2, §2.3].** Here $\delta$ is half the sum of the positive roots.
  - $\pi$ is *$L$-algebraic* if all Hodge types lie in $X^*(T_{\mathrm{PGL}_n})$.
  - $\pi$ is *C-algebraic* if they lie in $\delta+X^*(T_{\mathrm{PGL}_n})$.
- **Isobaric representations.** Take a cuspidal datum $\sigma=\otimes\sigma_i$ on $M=\prod\mathrm{GL}_{n_i}$; the central characters are arbitrary, subject to $\prod\omega_{\sigma_i}=1$. Order the real exponents $x_i$ of $\sigma_i=\sigma_i^0|\det|^{x_i}$ decreasingly. Then $\Pi=\boxplus\sigma_i$ is the irreducible quotient of the induced representation, and $\mathrm{IR}(n)\subset\mathrm{AR}(n)$ is the set of these. Superscripts ${}^{\rm alg}$ and ${}^{C}$ mark the $L$-algebraic and C-algebraic subsets.
- **Arthur parameters.** $\psi=\boxplus\sigma_i\boxtimes S_{m_i}$, with $\sigma_i$ unitary cuspidal and $\prod\omega_{\sigma_i}^{m_i}=1$. Put $\pi_\psi=\boxplus\mathrm{Speh}(\sigma_i,m_i)$, where $\mathrm{Speh}(\sigma,m)=\boxplus_j\sigma|\det|^{(m-1)/2-j}$.

**Arithmetic category of the theorem.** It consists of three maps, each compatible with local data:
- the bijection $\mathrm{Par}^{ss}(n)\leftrightarrow\mathrm{IR}^{\rm alg}(n)$;
- the retraction $\mathrm{AR}^{\rm alg}(n)\to\mathrm{IR}^{\rm alg}(n)$, $\pi\mapsto\Pi(\pi)$;
- the attachment $\mathrm{Par}(n)\to\mathrm{AR}^{\rm alg}(n)$, $\rho\mapsto\pi_\rho$, which satisfies $\Pi(\pi_\rho)=\Pi_{\rho^{ss}}$.

The C-algebraic version (D) has the same shape.

### 1.3 Main theorem

Assume the pinned clauses of §2, read classically, and the published theorems of §13. Then for every $F$, $n$, $\ell$ and $\iota$ the following hold.

**(A) Semisimple ↔ isobaric.** There is a unique bijection $\mathrm{Par}^{ss}(n)\to\mathrm{IR}^{\rm alg}(n)$, $\rho\mapsto\Pi_\rho$, such that Satake parameters equal Frobenius eigenvalues almost everywhere. Moreover:

- **(A1)** The irreducible constituents of $\rho$ are the $\mathrm{GL}_{n_i}$-parameters of the cuspidal support. $\Pi_\rho$ is cuspidal iff $\rho$ is irreducible.
- **(A2)** At every finite $v$, including $v\mid\ell$:
  - $\mathrm{WD}_v(\rho)$ is Frobenius-semisimple;
  - $\iota\mathrm{WD}_v(\rho)$ is $\mathrm{SL}_n(\mathbf C)$-conjugate to $\mathrm{rec}(\Pi_{\rho,v})$, including $N$;
  - the semistable, unramified and crystalline criteria of §4 hold.
- **(A3)** For every $\tau$, the Hodge–Tate multisets at $\tau$ and $\bar\tau$ are $\{p_{\tau,i}\}$ and $\{q_{\tau,i}\}$. At a real $\tau$, $\iota\rho(c)$ is $\mathrm{SL}_n$-conjugate to $\phi_{\Pi,\tau}(j)D_\Pi$, where $D_\Pi=\mathrm{diag}(i^{-(p_i+q_i)})$ on a Hodge basis.
- **(A4)** The irreducible constituents of $\rho$ are pure, and the comparison is independent of $\ell$.

**(B) All constituents and all parameters.**

- **(B1)** Every $\pi\in\mathrm{AR}^{\rm alg}(n)$ has a cuspidal datum, unique up to association. It has an isobaric representative $\Pi(\pi)$ with $\pi_v\simeq\Pi(\pi)_v$ for almost all $v$. Let $\rho_\pi\in\mathrm{Par}^{ss}(n)$ be defined by $\Pi_{\rho_\pi}=\Pi(\pi)$. Every continuous $\rho'$ that Satake-matches $\pi$ satisfies $\rho'^{ss}\simeq\rho_\pi$.
- **(B2)** The fibre over $\Pi$ is the set of $\otimes'\pi_v$ with $\pi_v$ a constituent of the local induced representation $I_v$ and $\pi_v=\Pi_v$ for almost all $v$. All of these are $L$-algebraic automorphic representations.
  - *Finite places.* $\mathrm{tr}\,\iota\mathrm{WD}_v(\rho_\pi)=\mathrm{tr}\,\mathrm{rec}(\pi_v)$ on $W_{F_v}$. Moreover $\iota\mathrm{WD}_v(\rho_\pi)\simeq\mathrm{rec}(\pi_v)$ iff $\pi_v\simeq\Pi(\pi)_v$.
  - *Archimedean places.* $\pi_\tau$ and $\Pi(\pi)_\tau$ have the same Hodge-type multisets.
  - *Complex conjugation is compared with $\Pi(\pi)$ only.* $\iota\rho_\pi(c)\sim\phi_{\Pi(\pi),\tau}(j)D_{\Pi(\pi)}$ always holds. The analogous comparison with $\phi_{\pi,\tau}(j)D_\pi$ holds when $\pi_\tau\simeq\Pi(\pi)_\tau$, and is not asserted otherwise. It does hold in example D3$_C$, so it is not a criterion.
- **(B3)** For every $\rho\in\mathrm{Par}(n)$ there is a unique $\pi_\rho\in\mathrm{AR}^{\rm alg}(n)$ with:
  - $\mathrm{rec}(\pi_{\rho,v})\simeq\iota\mathrm{WD}_v(\rho)^{F\text{-ss}}$ for all finite $v$;
  - $(\pi_\rho)_\infty\simeq\Pi_{\rho^{ss},\infty}$.

  Moreover $\Pi(\pi_\rho)=\Pi_{\rho^{ss}}$, and $\pi_\rho=\Pi_\rho$ if $\rho$ is semisimple. In general $\pi_\rho=\Pi_{\rho^{ss}}$ iff the ranks of all $N^k$ agree at every $v$.
- **(B4)** The equivalence relation and the image of $\rho\mapsto\pi_\rho$ are described in §8. In particular:
  - the map is not injective;
  - its image lies in $\{\pi:\pi_\infty\simeq\Pi(\pi)_\infty\}$;
  - this set is a proper subset of $\mathrm{AR}^{\rm alg}(3)$ over $\mathbf Q$ (D3), and likewise for the C-algebraic $n=2$ case (D3$_C$);
  - no injection $\mathrm{Par}(3)\to\mathrm{AR}^{\rm alg}(3)$ exists over $\mathbf Q$.

**(C) Spectrum, Arthur data, multiplicities.**

- **(C1)** $L^2_{\rm disc}=\widehat\bigoplus\mathrm{Speh}(\sigma,m)$ over $\omega_\sigma^m=1$, each with multiplicity one. These are the only automorphic representations that *occur* in $L^2$, i.e. on closed invariant subspaces.
- **(C2)** $\mathrm{Speh}(\sigma,m)$ is $L$-algebraic iff $\sigma|\det|^{(m-1)/2}$ is. Its parameter is $\bigoplus_{j<m}\tau(-j)$ with $\tau$ irreducible and pure of weight $1-m$, and every $\rho$ of this shape arises this way.
- **(C3)** $L^2_{\rm cont}$ is a direct integral of irreducible $I(\sigma,i\lambda)=\pi_\psi$.
  - These are *fibres*, not subrepresentations.
  - The $L$-algebraic fibres form a null set.
  - $\pi_\psi$ determines $\psi$.
  - The $L$-algebraic $\pi_\psi$ correspond to $\rho\simeq\bigoplus_i\bigoplus_{j<m_i}\tau_i(-j)$ with $\tau_i$ irreducible and pure of weight $1-m_i$; this decomposition is unique.
- **(C4)** $S=1$ for every completely reducible $\mathrm{SL}_n$-valued parameter. Local LLC packets are singletons. The discrete automorphic multiplicity is one for exactly the representations in (C1); non-discrete isobaric objects have the occurrence status described in (C1)–(C3). The larger fibres of (B2) are Satake fibres, not multi-member local LLC packets for a fixed full WD parameter.

**(D) C-algebraic normalization, for all constituents and all parameters.** Put $k_n=n(n-1)/2$ and $t_n=(n-1)/2$.

- **(D-i)** The twist $\pi\mapsto\pi|\det|^{t_n}$, viewing $\pi$ on $\mathrm{GL}_n$, is a bijection from $\mathrm{AR}^{C}(n)$ onto the $L$-algebraic `Rep`s of $\mathrm{GL}_n$ with central character $|\cdot|^{k_n}$. It preserves cuspidal, isobaric, discrete and constituent structure.
- **(D-ii)** (A), (B1)–(B4) and (C) all hold with $\mathrm{Par}$ replaced by $\pi_0\mathcal G_n^C$, $\mathrm{rec}(\pi_v)$ by $\mathrm{rec}(\pi_v)\otimes|\cdot|^{t_n}$, and $\phi_{\pi,\tau}$ by $\phi_{\pi,\tau}\otimes|\cdot|^{t_n}$. Concretely:
  - every geometric $\rho$ with $\det\rho=\varepsilon^{k_n}$, semisimple or not, has a unique C-algebraic $\pi_\rho$ with $\mathrm{rec}(\pi_{\rho,v})\otimes|\cdot|^{t_n}\simeq\iota\mathrm{WD}_v(\rho)^{F\text{-ss}}$ at every finite place **and** archimedean component equal to its C-algebraic isobaric representative. The latter condition is essential (D3$_C$);
  - semisimple $\rho$ correspond bijectively to C-algebraic isobaric $\Pi$;
  - In (C2)–(C3) use the original unitary cuspidal data of the PGL representation, before twisting. Each first member $\tau_i$ of a geometric string is now pure of weight $1-m_i-2t_n=2-n-m_i$; the string is still $\bigoplus_{j<m_i}\tau_i(-j)$. Impose the indicated total determinant. Occurrence in $L^2$ is always assessed on PGL, not its generally nonunitary norm twist on GL. The fibre equivalence and local extension conditions of §8 are unchanged.
- **(D-iii) C-group.** By [BG14, Prop. 5.3.3 and the example after it], ${}^C\mathrm{PGL}_n^0=(\mathrm{SL}_n\times\mathrm{GL}_1)/\langle((-1)^{n-1},-1)\rangle$.
  - The map $[g,\mu]\mapsto(\mu^{n-1}g,\mu^2)$ is an isomorphism onto $\{(h,s):\det h=s^{k_n}\}$.
  - Parameters $\tilde\rho$ with $d\circ\tilde\rho=\varepsilon$ [BG14, Conj. 5.3.4] correspond to $\mathcal G_n^C$, and $\widehat{\tilde G}$-conjugacy corresponds to $\mathrm{GL}_n$-conjugacy.
  - BG's unramified normalization $\tilde\rho|_{W_v}\sim\mathrm{rec}(\pi_v)\hat\xi(|w|^{1/2})$ is exactly the twist by $|\cdot|^{t_n}$ in (D-ii).
- **(D-iv)** For odd $n$, (D) is (A)–(C) twisted by $\varepsilon^{t_n}$. For even $n$, no object of $\mathcal G_n^C$ is a twist of an $\mathrm{SL}_n$-parameter.

## 2. Pinned GL input and verification of its hypotheses

All links are at pin 9924a35. The top-level theorems used are:
- [`Results.words`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Main.lean#L111);
- [`Results.galois_to_automorphic`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Main.lean#L174);
- [`Results.automorphic_to_galois`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Main.lean#L190-L196).

| Pinned clause (module) | Content used | Where |
|---|---|---|
| [`LocalCorrespondence.LLC`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Reciprocity/RegularWeight/PadicGroups/LocalLanglands/Statement.lean#L213-L217) in `words` | existence of an `IsLocalLanglandsData` triple; uniqueness of `rec` up to isomorphism | fixing `rec` in §1 |
| [`IsLocalLanglandsCorrespondence`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Reciprocity/RegularWeight/PadicGroups/LocalLanglands/Statement.lean#L176-L198) | `inj`, `surj`, `cc` ($\det\circ\mathrm{rec}=\omega\circ a$), `tw`, `lang` | Lemmas 3.3, 3.4, 3.9; (A2), (B2), (C4), (D) |
| [`FlathDecomposition.Result`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/RestrictedTensorProducts/Statement.lean#L85-L92) in `words` | every `Rep` has a family, unique up to `Iso`, and is determined by it; restricted-tensor factorization | (B2), §8 |
| [`Model.MultiplicityOne`, `Forms` (`exist`, `isobaric`)](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Clauses/AutomorphicForms/AbstractNumberField/Statement.lean#L38-L49) (via `AutomorphicFormDictionary` in `words`) | isobaric families that agree almost everywhere are isomorphic (Jacquet–Shalika at family level); every formal multiset of cusps has an actual isobaric representative, and conversely | (A), (B1), (C3), D1, D4 |
| [`Model.AdicReciprocity`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Clauses/NumberFields/ReciprocityModels/AdicStatement.lean#L26-L36) | `galois`, `automorphic`, `form_unique`, `representation_unique`, `cuspidal` | (A), (A1) |
| [`Field.GeometricRepresentations`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Clauses/NumberFields/HasseWeilTransport/Statement.lean#L66-L67) | every geometric $\rho$ has a unique isobaric $\psi$ matching it, and $\psi$ is `Algebraic`; irreducible $\rho$ is pure | (A4), (B3), §8, D4 |
| [`Place.IsCompatible` / `Compatibility` / `Independence`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/WeilDeligne/Statement.lean#L93-L125) | `character`, `semisimple`, `places`, `hodgeTate`, `sign`; independence of $\ell$ | (A2)–(A4), (B2) |
| [`Gs.IsAutomorphic` / `Automorphy`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/NonSemisimple/Statement.lean#L42-L81) | `own`, `isobaric`, `constituents`, `monodromy`, `agree`, `vectors` | (B), §8, D2, D3 |
| [`IsobaricReciprocityFor`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Clauses/AutomorphicForms/IsobaricReciprocity/Statement.lean#L10-L35), [`IsExact`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Clauses/GaloisRepresentations/IsobaricSums/Defs.lean#L34-L49) | formal-level cross-check; `frobenius`; `IsExact.tempered` (purity weight) | (A2), (C2), §8 |

**Verification of hypotheses.**

| Clause | Its hypotheses | Discharge |
|---|---|---|
| every `Model`, `Place` and `Gs` clause | `IsLocalLanglandsData a ε rec` | a triple exists by `LLC`; any two give isomorphic `rec`, so nothing depends on the choice |
| `AdicReciprocity` | `F : Type` with `[Field F] [NumberField F]`, $\ell$ prime, `ι : PadicAlgCl ℓ ≃+* ℂ`, rank `r` | literal |
| `AdicReciprocity.automorphic` | `Geometric ρ`, `IsSemisimple ρ` | $\mathcal G_n$ uses exactly `Model.Geometric` (continuous, finitely ramified, `IsDeRham` at every embedding); $\mathrm{SL}_n\subset\mathrm{GL}_n$ |
| `AdicReciprocity.galois` | `Isobaric rec ψ univ`, `Algebraic ψ` | Lemmas 3.2 and 3.3 for $\Pi\in\mathrm{IR}^{\rm alg}$ |
| `Place.Compatibility`, `Gs.Automorphy` | `Geometric ρ`, `Isobaric ψ univ`, `Matching ι ρ ψ` | $\psi$ is supplied by `Field.GeometricRepresentations` for every geometric $\rho$ |
| `Place.IsCompatible.semisimple`; crystalline part of `places` | `IsSemisimple ρ` (resp. semisimple or pure) | used only for semisimple $\rho$ |
| `Gs.vectors` | `P.Rec φ`, `Matching`, `IsRestriction`, `P.Loc` | used for the isobaric $P$ at places where $\rho$ is unramified |
| `FlathDecomposition.Uniqueness`, `Field.GeometricRepresentations` | `IsLocalLanglandsData`; `Geometric ρ` | as above |

**Interpretation notes.**
1. **Formal and actual levels.** `IsobaricReciprocity` speaks of formal multisets; all arguments here use the actual-representation clauses. `Forms` matches the two levels.
2. **Assumptions beyond classical knowledge.** The contract admits these as the pinned GL input:
   - Frobenius semisimplicity;
   - Ramanujan for $L$-algebraic summands;
   - Fontaine–Mazur–Langlands for every geometric $\rho$.
3. **Not in the pinned package (§13).** These are taken from the published literature instead:
   - the constituent theorem, in both directions;
   - Mœglin–Waldspurger;
   - the spectral decomposition;
   - Kummer theory and Poitou–Tate;
   - Soulé's vanishing theorem.
4. **Lean scaffolding.** `Challenge.lean` contains `sorry`-valued auxiliary instances and lemmas, so it must not serve as the Lean interface (§11).

## 3. Bridge lemmas

**Lemma 3.1 (points).** $\mathrm{GL}_n(R)\to\mathrm{PGL}_n(R)$ is onto for $R=F,F_v,\mathcal O_v$, and $\mathrm{PGL}_n(\mathbf A)=\mathrm{GL}_n(\mathbf A)/\mathbf A^\times$. The same holds for $M\to M/Z$.

*Proof.* Hilbert 90 for $\mathbf G_m$, and $\mathrm{Pic}(\mathcal O_v)=0$. $\square$

**Lemma 3.2 (automorphic dictionary).** Pullback along $q$ identifies:
- $\mathcal A(\mathrm{PGL}_n)$ with $\mathcal A(\mathrm{GL}_n)^{Z(\mathbf A)}$;
- irreducible subquotients of $\mathcal A(\mathrm{PGL}_n)$ with pinned `Rep`s of trivial central character;
- cuspidal with cuspidal, and isobaric with pinned `Isobaric` of trivial central character;
- local components with local components.

Cuspidal data on $M/Z$ are the cuspidal data $\otimes\sigma_i$ on $M$ with $\prod\omega_{\sigma_i}=1$.

*Proof.*
1. *Automorphic forms.* Smoothness and $K$-finiteness transfer. $\mathfrak Z(\mathfrak{gl}_n)$ surjects onto $\mathfrak Z(\mathfrak{pgl}_n)$. For moderate growth use the quotient norm $\inf_z\|zg\|$, since norms are polynomially equivalent [MW95, I.2].
2. *Subquotients.* $Z(\mathbf A)/Z(F)$ acts locally finitely, so $\mathcal A(\mathrm{GL}_n)=\bigoplus_\chi\mathcal A_\chi$ (generalized eigenspaces). Let $V/W$ be a `Rep` with trivial central character. Then:
   - $V/W=V_1/(V_1\cap W)$, where $V_1=V\cap\mathcal A_1$;
   - on $\mathcal A_1$, $\mathbf A^1/F^\times$ acts trivially and $\mathbf R_{>0}$ acts by $\exp(tX)$ with $X\in\mathfrak z$ nilpotent;
   - with $k$ minimal such that $(V_1\cap\ker X^k)+W=V$, the image in the irreducible $V/W$ of $V_1\cap\ker X^{k-1}$ is zero (by minimality and irreducibility). Thus $X^{k-1}$ on $V_1\cap\ker X^k$ has kernel inside $W$, and realizes $V/W$ as a subquotient of $\ker X\cap\mathcal A_1=\mathcal A(\mathrm{GL}_n)^{Z(\mathbf A)}$.
3. *Cuspidality.* Unipotent radicals map isomorphically, so constant terms agree.
4. *Induction.* In `InInd σ` the center acts by $\prod\omega_{\sigma_i}$, because $\sum m_i\rho_i=0$.
5. *Local components.* A local component has the local component of the central character. $\square$

**Lemma 3.3 (local parameters in $\mathrm{SL}_n$; algebraicity).**
- *Finite places.* Trivial central character gives $\det\mathrm{rec}(\pi_v)=1$, by `cc` and surjectivity of $a$. With `inj` and `surj`, irreducible representations of $\mathrm{PGL}_n(F_v)$ correspond to Frobenius-semisimple $\mathrm{SL}_n$-parameters up to conjugacy (Lemma 3.5).
- *Archimedean places.* $\det\phi$ corresponds to the central character [Lan73], [Kn94], so $\sum p=\sum q=0$.
- *Algebraicity.* The pinned `Algebraic` is BG's $L$-algebraicity for $\widehat G=\mathrm{SL}_n$. C-algebraicity for $\mathrm{PGL}_n$ equals C-algebraicity of the inflation, with the same $\delta$. $\square$

**Lemma 3.4 (determinant ↔ central character).** Let $P$ be a `Rep` with family $\varphi$, and let $\rho$ be any continuous $\mathrm{GL}_n$-valued representation with `Matching ι ρ φ`. For $k\in\mathbf Z$,
$$\det\rho=\varepsilon^k\iff\omega_P=|\cdot|^k.$$

*Proof.* At almost all $v$, `cc` and `IsArt` give $\det\iota\rho(\mathrm{Frob}_v)=\omega_{P,v}(\varpi_v)$.
- (⇐) Chebotarev.
- (⇒) $\omega_P|\cdot|^{-k}$ is trivial on $F^\times\mathbf A^{S,\times}$, which is dense by weak approximation. $\square$

**Lemma 3.5 (GL- vs SL-conjugacy).** Rescaling an intertwiner by $c$ with $c^n=\det A^{-1}$ turns GL-conjugacy of $\mathrm{SL}_n$-valued data into SL-conjugacy. $\square$

**Lemma 3.6 ($S=1$).** If $\phi$ is completely reducible with values in $\mathrm{SL}_n$, then $\pi_0(Z_{\mathrm{SL}_n}(\phi)/\mu_n)=1$.

*Proof.* The centralizer is $\{(g_i)\in\prod\mathrm{GL}_{m_i}:\prod\det g_i^{d_i}=1\}$. Its component group is $\mu_{\gcd(d_i)}$, and the scalars $\mu_n$ surject onto it via $\zeta\mapsto\zeta^{n/g}$. (Checked by script for $n\le9$.) $\square$

**Lemma 3.7 (centred strings).** A multiset in $\tfrac12\mathbf Z$ is a union of centred strings in at most one way. The number of strings of length $m$ is $c(\tfrac{m-1}2)-c(\tfrac{m+1}2)$. $\square$

**Lemma 3.8 (algebraicity depends on the infinitesimal character).** For $\mathrm{GL}_n(\mathbf R)$ and $\mathrm{GL}_n(\mathbf C)$, the multisets $\{p_i\}$ and $\{q_i\}$, and hence $L$- and C-algebraicity, depend only on the infinitesimal character. The *pairing* $(p_i,q_i)$ does not (see D3$_C$). Consequently:
- all constituents of $\mathrm{Ind}\,\sigma$ have the algebraicity type of $\boxplus\sigma_i$;
- $\boxplus\sigma_i$ is algebraic iff every $\sigma_i$ is. $\square$

**Lemma 3.9 (norm twist).** For $s\in\mathbf C$, $T_s:f\mapsto|\det|^sf$ is a linear bijection of the automorphic forms on $\mathrm{GL}_n$:
- left invariance holds by the product formula;
- the $(\mathfrak g,K)$-action is twisted by the automorphism $X\mapsto X+s\,\mathrm{tr}X$, which preserves $\mathfrak Z(\mathfrak g)$;
- moderate growth is preserved.

Consequently $T_s$:
- maps `Rep`s to `Rep`s, $P\mapsto P|\det|^s$, preserving `Stable` and `IrrSub`;
- maps `InInd σ` to `InInd (σ|det|^s)`, so it preserves `Cuspidal`, `Quotient`, `Constituent` and isobaricity (with shifted exponents);
- multiplies central characters by $|\cdot|^{ns}$;
- twists families by $|\cdot|^s$: by `tw` at finite places, by twisting principal series at infinity. $\square$

**Lemma 3.10 (one-step extensions and F-semisimple WD).** Let $A,B$ be Frobenius-semisimple WD representations. Then:
1. $\mathrm{Ext}^1$ in the category of Frobenius-semisimple WD representations is
$$M(A,B)=\mathrm{Hom}_W(A,B(-1))/\{N_BX-XN_A:X\in\mathrm{Hom}_W(A,B)\}.$$
   Here $B(-1)$ is normalized by the pinned `WeilDeligne.rel`.
2. $V\mapsto V^{F\text{-ss}}$ is exact, additive and functorial, so it induces a linear map $\mathrm{Ext}^1_{\rm WD}(A,B)\to M(A,B)$.
3. A finite-dimensional extension $0\to B\to E'\to A\to0$ splits iff $E'\simeq A\oplus B$.

*Proof.*
1. Frobenius-semisimple Weil representations form a semisimple category. With respect to a Weil splitting, $N_{E'}=\left(\begin{smallmatrix}N_B&n\\0&N_A\end{smallmatrix}\right)$, and changing the splitting changes $n$ by $N_BX-XN_A$.
2. The Jordan decomposition of $\rho(\Phi)$ commutes with intertwiners.
3. If $E'\simeq A\oplus B$, a dimension count makes $\mathrm{Hom}(A,E')\to\mathrm{End}(A)$ onto, so $\mathrm{id}_A$ lifts. $\square$

## 4. Proof of (A)

**Construction of $\Pi_\rho$.**
1. For $\rho\in\mathrm{Par}^{ss}$, `AdicReciprocity.automorphic` gives an isobaric `Rep` $P$ with `Matching`.
2. `cuspidal` gives `Algebraic`.
3. Lemma 3.4 gives $\omega_P=1$.
4. Lemmas 3.2 and 3.3 give $\Pi_\rho\in\mathrm{IR}^{\rm alg}(n)$.

**Well-definedness.** Either `form_unique` with `Gs.isobaric`, or `Model.MultiplicityOne` with `FlathDecomposition.Uniqueness`, shows $\Pi_\rho$ is well defined.

**Converse direction.** `galois` gives a parameter for each $\Pi$, and Lemma 3.4 gives $\det=1$. `representation_unique` and Lemma 3.5 give uniqueness up to $\mathrm{SL}_n$-conjugacy. Chebotarev and Brauer–Nesbitt show the Satake property characterizes the bijection.

**(A1).**
- Each $\sigma_i$ is $L$-algebraic by Lemma 3.8.
- `AdicReciprocity` in rank $n_i$, with `cuspidal`, attaches an irreducible $\rho'_i$ to $\sigma_i$.
- `Fam.Sum`, `representation_unique` and Jordan–Hölder identify $\{\rho'_i\}$ with the constituents of $\rho$.

**(A2).**
- `Place.IsCompatible.semisimple` gives $\iota\mathrm{WD}_v(\rho)\simeq\psi_v=\mathrm{rec}(\Pi_v)$ at every finite $v$, with no semisimplification needed.
- Frobenius semisimplicity follows from the `ss` field of the pinned `WD`, and also from `frobenius`.
- Lemma 3.5 gives $\mathrm{SL}_n$-conjugacy.
- `places` gives: semistable iff inertia acts trivially on $\psi_v$; unramified or crystalline iff $\psi_v$ is unramified, iff $\Pi_v$ is spherical (`Gs.vectors`).

**(A3).** `hodgeTate` and `sign`, with Lemma 3.5.

**(A4).** `Field.GeometricRepresentations`, `Place.Independence` and Lemma 3.5. $\square$

## 5. Proof of (B)

**(B1).**
- A `Rep` is a constituent of a cuspidally induced representation by [Lan79, Prop. 2] ([IAS PDF](https://publications.ias.edu/sites/default/files/on-the-notion-of-an-automorphic-representation_rpl.pdf); the direction not using Eisenstein series) and [BJ79, §4].
- Comparing central characters gives $\prod\omega_{\sigma_i}=1$.
- The datum is unique up to association by [JS81, Thm. 4.4], or by `Model.MultiplicityOne`.
- $\Pi(\pi)$ exists by `Forms.isobaric` and is $L$-algebraic by Lemma 3.8.
- Satake matching with $\rho_\pi$ is `Gs.constituents` (⇐). The claim about $\rho'$ is Brauer–Nesbitt.

**(B2).**
- *Fibre description.* `FlathDecomposition` gives the factorization $\otimes'I_v$. Each listed $\otimes'\pi_v$ is automorphic by [Lan79, Prop. 2], using its Eisenstein-series direction, and $L$-algebraic by Lemma 3.8.
- *Almost all places.* For almost all $v$, $\Pi_v$ is the spherical constituent (`Gs.vectors`).
- *Local rules.* Traces agree by `Gs.constituents`; the isomorphism criterion follows from `inj` and (A2).
- *Complex conjugation.* `sign` is a statement about $\Pi$, which gives $\iota\rho_\pi(c)\sim\phi_{\Pi,\tau}(j)D_\Pi$. If $\pi_\tau\simeq\Pi_\tau$, the two parameters agree and the comparison transfers. Otherwise nothing is asserted; §9 shows the identity can still hold.

**(B3).**
- `Field.GeometricRepresentations` gives $\psi$.
- `Gs.Automorphy.own` gives a `Rep` $P$ whose finite family is $\iota\mathrm{WD}_v(\rho)^{F\text{-ss}}$ and whose archimedean family is $\psi_\infty$. Any `Rep` with such a family is isomorphic to $P$.
- Lemma 3.4 gives $\omega_P=1$, and Lemma 3.2 makes $P=\pi_\rho$ a representation of $\mathrm{PGL}_n$.
- The rest follows from `constituents`, `agree` and `monodromy`.

**(B4).** §8 and §9. $\square$

## 6. Proof of (C)

**(C1).**
- By Lemma 3.1, $L^2$ of $\mathrm{PGL}_n$ is the trivial-central-character part of $L^2$ for $\mathrm{GL}_n$.
- The residual spectrum is [MW89] ([Numdam](https://www.numdam.org/item/?id=ASENS_1989_4_22_4_605_0)), with construction in [Jac84].
- Cuspidal multiplicity one is [Sha74] and [PS79]; distinctness is [JS81].
- $\mathrm{Speh}(\sigma,m)$ has central character $\omega_\sigma^m$ and is the Langlands quotient, hence isobaric.

**(C2).**
- *Algebraicity.* The archimedean parameter is $\bigoplus_j\phi_\sigma|\cdot|^{(m-1)/2-j}$ (by `lang`), so Lemma 3.8 applies.
- *Shape.* By (A1) and $\varepsilon^{-j}(\mathrm{Frob}_v)=q_v^{j}$, $\rho=\bigoplus_j\tau(-j)$.
- *Weight.* `IsExact.tempered` makes $\sigma|\det|^{(m-1)/2}\otimes|\det|^{wt/2}$ unitary tempered. Since $\sigma$ is unitary, $wt=1-m$.
- *Converse.* $\sigma=\sigma_\tau|\det|^{-(m-1)/2}$ has $|\omega_\sigma|=1$, so it is unitary.

**(C3).**
- **Decomposition.** Langlands' spectral decomposition [Lan76], [MW95] gives $L^2=\bigoplus_{[M,\sigma]}\int^\oplus I(\sigma,i\lambda)\,d\lambda$. The discrete data are $\sigma=\otimes\mathrm{Speh}$, by (C1) applied blockwise.
- **Irreducibility.** Unitary induction for GL is irreducible (Bernstein at finite places, Vogan at archimedean places, as recorded in [Art13, §1.3]). So $I(\sigma,i\lambda)=\pi_\psi$.
- **Fibres versus occurrence.**
  - *Fibres only.* These are fibres of a direct integral over a continuous parameter. None is a closed subrepresentation.
  - *Null set.* $L$-algebraicity forces $\lambda$ into a discrete set (Lemma 3.8), so the $L$-algebraic fibres form a null set.
  - *Where they occur.* Their occurrence in (A) is as actual `Rep`s in $\mathcal A(G)$, by `Forms.isobaric`.
- **Recovery of ψ.** [JS81] and Lemma 3.7.
- **Galois side.** Apply (C2) to each block.

**(C4).** Lemma 3.6, and Lemma 3.3 for singleton packets. $\square$

## 7. Proof of (D)

**(D-i).**
- For $\mathrm{GL}_n$, $\theta=\delta+t_n\mathbf 1$ is a twisting element [BG14, Def. 5.2.1], and $|\cdot|^{\theta-\delta}=|\det|^{t_n}$. By [BG14, Prop. 5.2.2], $\pi$ is C-algebraic iff $\pi|\det|^{t_n}$ is $L$-algebraic.
- By Lemma 3.3, C-algebraicity for $\mathrm{PGL}_n$ equals that of the inflation.
- Lemma 3.9 with $s=t_n$ transports every structure; the central character becomes $|\cdot|^{nt_n}=|\cdot|^{k_n}$.

**(D-ii).** Run §§4–6 verbatim on the image of $T_{t_n}$, with these changes:
- Lemma 3.4 is used with $k=k_n$;
- `own` is applied to $\mathrm{GL}_n$-valued $\rho$ with $\det\rho=\varepsilon^{k_n}$, and $\pi_\rho:=T_{-t_n}P$;
- the local rules acquire the twist via `tw`;
- conjugacy is already in $\mathrm{GL}_n$, so Lemma 3.5 is not needed.

**(D-iii).**
- In [BG14, Prop. 5.3.3], $e=\chi(-1)$ with $\chi$ the sum of the positive roots, so $e=(-1)^{n-1}\in\mathrm{SL}_n$.
- **Kernel.** If $[g,\mu]\mapsto(\mu^{n-1}g,\mu^2)$ is trivial, then $\mu^2=1$ and $\mu^{n-1}g=1$, so $(g,\mu)\in\{(1,1),(e,-1)\}$.
- **Image.** $\det(\mu^{n-1}g)=(\mu^2)^{k_n}$. Conversely, given $(h,s)$ with $\det h=s^{k_n}$, take $\mu^2=s$ and $g=\mu^{1-n}h$.
- **The map $d$ and Frobenius.** $d$ is the second coordinate. With $\hat\xi(t)=[1,t]$, the element $\hat\xi(|w|^{1/2})$ maps to $(|w|^{t_n},|w|)$. This is the twist in (D-ii), and $d(\tilde\rho(\mathrm{Frob}_v))=q_v^{-1}=\varepsilon(\mathrm{Frob}_v)$, as required by Conj. 5.3.4.
- **Conjugacy.** $\widehat{\tilde G}$-conjugacy equals $\mathrm{GL}_n$-conjugacy, since scalars can be adjusted.
- **Script check.** Kernel and image are checked on roots of unity.

**(D-iv).** $\varepsilon^{k_n}$ is an $n$th power of a geometric character iff $t_n\in\mathbf Z$, by Hodge–Tate weights. $\square$

## 8. The `own` attachment: equivalence, image and the Selmer strengthening

**Proposition 8.1 (exact equivalence).** For $\rho,\rho'\in\mathrm{Par}(n)$ (resp. $\mathcal G^C_n$),
$$\pi_\rho\simeq\pi_{\rho'}\iff\iota\mathrm{WD}_v(\rho)^{F\text{-ss}}\simeq\iota\mathrm{WD}_v(\rho')^{F\text{-ss}}\text{ for every finite }v.$$
In that case $\rho^{ss}\simeq\rho'^{ss}$. Conjugacy can be taken in $\mathrm{SL}_n$ by Lemma 3.5.

*Proof.* By `FlathDecomposition.Uniqueness`, $\pi_\rho\simeq\pi_{\rho'}$ iff the two families are isomorphic.
- (⇒) The finite parts of the families are the F-semisimplified WD representations.
- (⇐) At unramified $v$, the F-semisimplified WD representation determines the semisimplified Frobenius action. So the characteristic polynomials agree almost everywhere and $\rho^{ss}\simeq\rho'^{ss}$. Then $\psi\simeq\psi'$ by `Field.GeometricRepresentations`, and the archimedean parts agree. $\square$

This equivalence is strictly coarser than conjugacy (D2). It is the complete ambiguity rule for nonsemisimple parameters under `own`.

**The image.** Let $\mathrm{Im}=\{\pi_\rho\}$ and $\mathrm{AR}^{\rm alg}_{\infty\text{-iso}}=\{\pi:\pi_\infty\simeq\Pi(\pi)_\infty\}$.
- `own` gives $\mathrm{Im}\subseteq\mathrm{AR}^{\rm alg}_{\infty\text{-iso}}$, and D3 shows this set can be a proper subset.
- The tautological description of $\mathrm{Im}$ asks for some geometric $\rho$ with prescribed F-semisimplified WD at every place. The following criterion is not tautological.

**Setup.** Fix semisimple geometric $\rho_1,\rho_2$ of ranks $n_1+n_2=n$, with $\det\rho_1\det\rho_2=1$ (resp. $\varepsilon^{k_n}$).
- **Extensions.** Put $W=\mathrm{Hom}(\rho_2,\rho_1)$. For $c\in H^1(G_F,W)$ put $E_c=\left(\begin{smallmatrix}\rho_1&c\rho_2\\0&\rho_2\end{smallmatrix}\right)$.
- **Geometric classes.** $E_c$ is geometric iff $c$ is unramified almost everywhere and $c|_{G_{F_w}}\in H^1_g(F_w,W)$ for $w\mid\ell$ [BK90, §3].
- **Monodromy map.** For finite $w$, let $\mu_w:H^1_{(g)}(F_w,W)\to M_w:=M(\mathrm{WD}_w\rho_2,\mathrm{WD}_w\rho_1)$ send $c$ to the class of $\mathrm{WD}_w(E_c)^{F\text{-ss}}$. This is defined using the exact functors WD and $D_{\rm pst}$, Lemma 3.10 and pinned `frobenius` for the $\rho_i$.
- **Local conditions.** Put $\Lambda_w=\ker\mu_w$.
- **Targets.** For a WD representation $R_w$, let $O_w\subset M_w$ be the set of classes whose middle term is $\simeq R_w$.

**Theorem 8.2 (one-step realization criterion).** Let $T$ be a finite set of finite places not above $\ell$. Let $\pi$ lie in the fibre over $\Pi_{\rho_1\oplus\rho_2}$, with:
- $\pi_\infty\simeq\Pi_\infty$;
- $\pi_w\simeq\Pi_w$ for $w\notin T$, including $w\mid\ell$;
- $\mathrm{rec}(\pi_w)=R_w$ for $w\in T$.

Then $\pi=\pi_{E_c}$ for some geometric extension $E_c$ of $\rho_2$ by $\rho_1$ iff
$$X_T=\operatorname{im}\Big(H^1_{\Lambda^T}(F,W)\to\textstyle\bigoplus_{w\in T}H^1(F_w,W)/\Lambda_w\simeq\bigoplus_{w\in T}M_w\Big)$$
meets $\prod_{w\in T}O_w$. Here $\Lambda^T$ is $\Lambda$ relaxed at $T$. Moreover
$$X_T=\mathrm{Ann}\big(\mathrm{loc}_TH^1_{\Lambda^\perp}(F,W^*(1))\big)$$
under local Tate duality. In particular:
- **(a) No obstruction.** If $\mathrm{loc}_TH^1_{\Lambda^\perp}(F,W^*(1))=0$, then $\pi$ is realized iff every $O_w\neq\varnothing$, a purely local condition.
- **(b) Obstruction.** Otherwise $X_T$ is a proper subspace. For example, if $|T|=1$, $\dim M_w=1$ and the target requires a nonzero extension class, then $\pi$ is realized by no extension of this type.

*Proof.*
- **Reduction to local conditions.** Lemma 3.10 and Flath uniqueness show that $\pi_{E_c}=\pi$ iff $\mu_w(c_w)\in O_w$ for $w\in T$ and $\mu_w(c_w)=0$ elsewhere. The archimedean component is automatic by `own`.
- **Unramified places.** For $w\nmid\ell$ with $\rho_1,\rho_2$ unramified, $\Lambda_w=H^1_{\rm ur}$: unramified classes split on inertia, while ramified tame classes have $N\neq0$ in $M_w=\mathrm{Hom}_W(r_2,r_1(-1))$. Hence $\Lambda$ is a Selmer structure.
- **Surjectivity at $w\nmid\ell$.** $\mu_w$ is surjective: an F-semisimple WD extension with bounded Frobenius comes, by Grothendieck, from an $\ell$-adic extension of $\rho_2|_w$ by $\rho_1|_w$. So $H^1/\Lambda_w\simeq M_w$.
- **Poitou–Tate.** The identity $X_T=\mathrm{Ann}(\cdots)$ is the Poitou–Tate sequence
$$0\to H^1_\Lambda\to H^1_{\Lambda^T}\to\textstyle\bigoplus_TH^1/\Lambda_w\to H^1_{\Lambda^\perp}(W^*(1))^\vee\to\cdots$$
  ([Rub00, Thm. 1.7.3], from [Mil06, Thm. I.4.10]). For coefficients in a finite extension $E$ of $\mathbf Q_\ell$, pass to a lattice and invert $\ell$.
- **Places above $\ell$.** Classes there lie in $H^1_g$ because $\Lambda_w\subseteq H^1_g$. $\square$

**Proposition 8.3 (unconditional: abelian, finite-order linkage).** Let $\rho_1=\psi_1$ and $\rho_2=\psi_2$ be geometric characters with $\psi_1\psi_2^{-1}=\varepsilon\eta$, where $\eta$ has finite order. If $F$ has no CM subfield this holds automatically once the characters are linked at one place: by Weil's classification, weight-0 algebraic Hecke characters of such $F$ have finite order.

Then for **every** finite set $T$ of places where $\eta$ is trivial, places above $\ell$ allowed, there is a geometric $E_c$ whose monodromy is nonzero exactly at $T$. Hence every $\pi$ with $\pi_\infty\simeq\Pi_\infty$ in the fibre of $\Pi_{\psi_1\oplus\psi_2}$ lies in $\mathrm{Im}$. The same holds for the fibre of $\Pi_{\psi_1\oplus\psi_2\oplus\rho'}$ with $\rho'$ unlinked.

*Proof.*
- **Kummer description.** Let $K/F$ be cut out by $\eta$. Inflation–restriction and Kummer theory give
$$H^1(G_{F,S},\overline{\mathbf Q}_\ell(1)\eta)=(\mathcal O_{K,S}^\times\otimes\overline{\mathbf Q}_\ell)^{\eta^{-1}}.$$
  These classes are potentially semistable, hence geometric.
- **Monodromy.** At split places ($\eta_w=1$), $\mu_w$ is the $\eta^{-1}$-component of the valuation. At other places $M_w=0$.
- **Choice of divisor.** The class group is finite, so, after tensoring with a characteristic-zero coefficient field containing the values of $\eta$, $(K^\times\otimes\overline{\mathbf Q}_\ell)^{\eta^{-1}}$ surjects onto $(\mathrm{Div}_K\otimes\overline{\mathbf Q}_\ell)^{\eta^{-1}}$ (identified with $\bigoplus_{w\text{ split}}\overline{\mathbf Q}_\ell\,e_{\eta^{-1}}[u_w]$). Choose the divisor $\sum_Tx_we_{\eta^{-1}}[u_w]$ with every $x_w\neq0$.
- **Places above $\ell$.** Non-units give $N\neq0$ on $D_{\rm st}$; units give crystalline classes.
- **Conclusion.** At linked places $M_w$ is a line, and $O_w$ is its nonzero part.
- **Dual statement.** Equivalently, $H^1_{\Lambda^\perp}(F,\eta^{-1})\subseteq\mathrm{Hom}(G_K,\overline{\mathbf Q}_\ell)^{\eta}_{\rm unr}=0$. $\square$

**Example 8.4 (Loewy length 3: Steinberg at arbitrary primes, \(\mathrm{PGL}_3/\mathbf Q\)).** Let \(T\not\ni\ell\) be a finite set of primes and \(m=\prod_{p\in T}p\). Let \(V_m\) be the two-dimensional Kummer extension of \(1\) by \(\varepsilon\) of class \(\kappa_m\). Put
\[
\rho=\operatorname{Sym}^2(V_m)\otimes\varepsilon^{-1}.
\]
This avoids a separate global cup-product or crystalline-lifting argument. Its semisimplification is \(\varepsilon\oplus1\oplus\varepsilon^{-1}\), and its determinant is \((\det V_m)^3\varepsilon^{-3}=1\).
- At \(p\in T\), the rank-one Kummer nilpotent on \(V_m\) is nonzero. Its infinitesimal action on \(\operatorname{Sym}^2\) is a single length-three Jordan chain (the successive coefficients are nonzero in characteristic zero), so the WD parameter is the regular Steinberg chain on the prescribed three Tate characters.
- At \(v\nmid\ell\) outside \(T\), \(V_m\) is unramified. At \(\ell\), \(m\) is an \(\ell\)-adic unit and \(V_m\) is crystalline. The crystalline and unramified categories are closed under symmetric powers and Tate twists.
- The pinned \(\mathrm{own}\) prescription therefore realizes the constituent with Steinberg components exactly at \(T\), trivial at the other finite places and at infinity.

This is a special symmetric-power family, not a proof of general higher-extension realization. Arbitrarily prescribed distinct extension classes can still have cup-product and Massey-product obstructions.

**Corollary 8.5 (all-rank scalar Steinberg cuts).** For every number field \(F\), every \(n\ge 2\), every \(\ell\), and every finite set \(T\) of finite places (including places above \(\ell\)), there is a geometric C-group parameter for split \(\mathrm{PGL}_n\) whose \(\mathrm{own}\) representation is the Steinberg at precisely \(T\) and trivial at every other place, including infinity. For odd \(n\) the same statement gives an L-algebraic determinant-one parameter.

Choose \(m\in F^\times\otimes_{\mathbf Z}\mathbf Q\) with nonzero valuation exactly at \(T\): the valuation map to the rational divisor group is surjective because the ideal class group is finite. Equivalently, clear denominators and choose a single principal divisor with positive orders on \(T\) and zero elsewhere. Let \(V_m\) be the geometric Kummer extension of \(1\) by \(\varepsilon\). For \(v\nmid\ell\), its WD nilpotent is nonzero precisely when \(\operatorname{val}_v(m)\ne 0\), and its Weil semisimplification is the two Tate characters. For \(v\mid\ell\), a Kummer extension from an element of \(F_v^\times\) is semistable, crystalline precisely when the valuation is zero (the usual Tate-curve description, or Kummer local \(H^1_{\rm st}/H^1_f\)); taking symmetric powers preserves semistability. Set \(\rho_C=\operatorname{Sym}^{n-1}V_m\). It has determinant \(\varepsilon^{n(n-1)/2}\) and semisimplification \(\bigoplus_{j=0}^{n-1}\varepsilon^j\). The induced nilpotent is one length-\(n\) chain at a nonzero cut and zero at every other place: on the monomial basis the successive coefficients are \(1,\ldots,n-1\), all nonzero in characteristic zero. This is exactly the Frobenius-semisimple WD of the indicated finite Steinberg or trivial component, after the C-group norm twist. The archimedean component in \(\mathrm{own}\) is that of its isobaric semisimplification, the trivial representation of PGL. For odd \(n\), twist \(\rho_C\) by \(\varepsilon^{-(n-1)/2}\) to get determinant one. The result realizes simultaneous scalar cuts, not arbitrary partial Jordan chains or arbitrary nonabelian extensions.

**Assessment.**
- **Equivalence.** Prop. 8.1 is fully determined by the pinned package.
- **Image.** Membership in $\mathrm{Im}$ asks for the *existence of geometric representations* with prescribed nonsplit global extension data. For one-step extensions, Theorem 8.2 makes this equivalent to localization properties of dual Selmer groups $H^1_{\Lambda^\perp}(F,W^*(1))$. These are Bloch–Kato-type groups: if $\rho_1,\rho_2$ are crystalline above $\ell$, then $\Lambda_w\supseteq H^1_f$ everywhere, so $H^1_{\Lambda^\perp}\subseteq H^1_f(F,W^*(1))$. Longer filtrations add $H^2$-obstructions.
- **Why the pinned package does not decide this.** Every pinned clause takes $\rho$ as given; none asserts that geometric extensions exist. We know of no derivation of these Selmer statements from the pinned clauses.
- **Expectation (not claimed).** At an unramified linked place, $W^*(1)$ is pure of weight $0$ with $H^0(F,W)=0$. The Bloch–Kato conjecture [BK90], together with non-vanishing on $\mathrm{Re}\,s=1$ of the relevant Rankin–Selberg $L$-function [Sha81], predicts $H^1_f(F,W^*(1))=0$. That would mean no obstruction in the one-step case with crystalline-at-$\ell$ pieces.
- **Unconditional evidence.** The positive cases 8.3–8.5 supply explicit constructions; the last two use symmetric powers of a Kummer extension. We know no unconditional obstruction inside $\mathrm{AR}^{\rm alg}_{\infty\text{-iso}}$.
- **Conclusion.** Classifying $\mathrm{Im}$ is a separate strengthening beyond the pinned GL correspondence. It is not part of the closure target, and no surjectivity onto $\mathrm{AR}^{\rm alg}_{\infty\text{-iso}}$ is claimed.

## 9. Diagnostics (minimal examples)

**D1 (F3). $\mathrm{PGL}_2/\mathbf Q$, $\rho=\varepsilon\oplus\varepsilon^{-1}$.**
- $\Pi_\rho=|\cdot|\boxplus|\cdot|^{-1}$ is an actual `Rep` by `Forms.isobaric`.
- At $p$, $\mathrm{Ind}(|\cdot|\otimes|\cdot|^{-1})$ is irreducible, since the ratio $|\cdot|^2$ is not $|\cdot|^{\pm1}$. So $\Pi_p$ is the full unramified principal series with exponent $1>\tfrac12$, which is not unitarizable [Bu97, Thm. 4.6.7].
- Hence $\Pi_\rho$ is not unitary. It is neither an $L^2$ occurrence nor a continuous-spectrum fibre, since those fibres are unitary.
- It is not of Arthur type either.
- No archimedean statement is used.

**D2 (F2 and part of F1). $\mathrm{PGL}_3/\mathbf Q$, primes $p\neq q\neq\ell$.**
- **The family.** $\rho_{x,y}=\left(\begin{smallmatrix}\varepsilon&x\kappa_p+y\kappa_q&0\\0&1&0\\0&0&\varepsilon^{-1}\end{smallmatrix}\right)$ is geometric; Kummer classes of $\ell$-units are crystalline [BK90, Ex. 3.9].
- **One automorphic representation.** For $xy\neq0$ all the F-semisimplified WD representations agree, so by Prop. 8.1 every $\rho_{x,y}$ has the same $\pi_\rho=\pi_{p,q}$.
- **Uncountably many parameters.** $\rho_{x,y}\simeq\rho_{x',y'}$ iff $(x:y)=(x':y')$: restriction to $I_p$ and $I_q$ separates classes modulo coboundaries.
- **Countable automorphic side.** $\mathrm{AR}^{\rm alg}(3)$ is countable:
  - every element is a constituent of an induced representation [Lan79];
  - $L$-algebraic cusps are countable, being discrete in $L^2_{\rm cusp}(G(\mathbf A)^1)$ with the exponent fixed modulo $\mathbf Z$;
  - local induced representations have finite length.

  So no injection $\mathrm{Par}(3)\to\mathrm{AR}^{\rm alg}(3)$ exists.
- **(D2$_C$).** For $\mathrm{PGL}_2/\mathbf Q$ in the C-algebraic setting, $\left(\begin{smallmatrix}\varepsilon&x\kappa_p+y\kappa_q\\0&1\end{smallmatrix}\right)$ has determinant $\varepsilon=\varepsilon^{k_2}$. All of them attach to the single representation $\mathrm{St}_p\otimes\mathrm{St}_q\otimes\mathbf 1$.

**D3 (outside the image; the obstruction is the `own` prescription).** By `own`, $(\pi_\rho)_\infty\simeq\Pi_{\rho^{ss},\infty}$. So no $\pi'$ in the fibre with $\pi'_\infty\not\simeq\Pi_\infty$ is of the form $\pi_\rho$.
- **L-algebraic example.** Let $\pi'=\pi'_\infty\otimes\mathbf 1_f$, where $\pi'_\infty\not\simeq\mathbf 1_\infty$ is a constituent of the infinite-dimensional $\mathrm{Ind}_{B(\mathbf R)}(|\cdot|\otimes1\otimes|\cdot|^{-1})$, which has trivial quotient. It is automorphic [Lan79, Prop. 2] and $L$-algebraic (Lemma 3.8).
- **C-algebraic example (D3$_C$), $\mathrm{PGL}_2/\mathbf Q$.** Let $\pi'=D_2\otimes\mathbf 1_f$, where $D_2$ is the weight-2 discrete series, a constituent of $\mathrm{Ind}(|\cdot|^{1/2}\otimes|\cdot|^{-1/2})$. Here $\rho^{ss}=\varepsilon\oplus1$.
- **The Galois side cannot see the difference.** After the $|\det|^{1/2}$ twist:
  - $\Pi_\infty$ has parameter $|\cdot|\oplus1$, Hodge types $(-1,-1),(0,0)$, $\phi(j)=1$ and $D=\mathrm{diag}(-1,1)$;
  - $D_2$ has parameter $\mathrm{Ind}_{\mathbf C^\times}^{W_{\mathbf R}}(z)$, Hodge types $(-1,0),(0,-1)$, $\phi(j)=\left(\begin{smallmatrix}0&-1\\1&0\end{smallmatrix}\right)$ and $D=i$.

  The multisets $\{p\}=\{q\}=\{-1,0\}$ coincide. Both $\phi(j)D$ are involutions of trace $0$, conjugate to $\rho(c)=\mathrm{diag}(-1,1)$. Only the pairing $(p_i,q_i)$ differs, and Hodge–Tate weights do not see it.
- **Conclusion.** $\pi'$ is excluded by the convention built into `own`, whose archimedean data come from $\psi$. It is **not** excluded by any contradiction from Hodge–Tate weights or the sign. This is why (B2) compares complex conjugation only with $\Pi(\pi)$.

**D2 and D3 together give (F1).** The fibre over $\varepsilon\oplus1\oplus\varepsilon^{-1}$ contains three distinct $L$-algebraic representations: $\mathbf 1$, $\pi_{p,q}$ and $\pi'$. Only $\mathbf 1=\pi_{1\boxtimes S_3}$ is isobaric, and only $\mathbf 1$ lies in $L^2$.

**D4 (F4: the trivial representation of $\mathrm{PGL}_2$ is excluded by $L$-algebraicity).** Let $\Pi=\mathbf 1$ on $\mathrm{PGL}_2(\mathbf A_{\mathbf Q})$.
- **$\mathbf 1$ is isobaric but not algebraic.** Inflated, it is a pinned `Isobaric`: the quotient of $\mathrm{Ind}(|\cdot|^{1/2}\otimes|\cdot|^{-1/2})$, by `Forms.isobaric`. Its archimedean Hodge types are $\pm\tfrac12$, so its family is not `Algebraic`.
- **No geometric representation matches it.** Let $\rho$ be any geometric $\mathrm{GL}_2$-valued representation, semisimple or not, that Satake-matches $\mathbf 1$.
  - `Field.GeometricRepresentations` gives a unique isobaric $\psi$ with `Matching ι ρ ψ`, and $\psi$ is `Algebraic`.
  - Uniqueness in the same clause, applied to the isobaric family of $\mathbf 1$, gives $\psi\simeq\psi_{\mathbf 1}$.
  - This contradicts non-algebraicity, so no such $\rho$ exists.

  Nothing is assumed about the shape of $\rho$.
- **Under (D).** $\mathbf 1$ is C-algebraic and corresponds to $\varepsilon\oplus1$, of determinant $\varepsilon^{k_2}$.

## 10. Closure dossier against the completion contract

| Test | Discharge |
|---|---|
| **Domain and coverage** | *Family:* split $\mathrm{PGL}_n$, all $n\ge1$, all number fields, all $\ell$, $\iota$. *Normalizations:* $L$-algebraic (A–C) and C-algebraic via the C-group (D). *Category:* §1.2: the semisimple–isobaric bijection, the retraction to isobaric representatives, and the `own` attachment. *Covered:* reducible, nonregular, nongeneric (Speh), residual, induced, continuous-spectrum and non-unitary isobaric data; all non-isobaric constituents (B2); all nonsemisimple parameters (B3, 8.1). *Excluded from the bijection, with proof of exclusion (§9):* non-isobaric constituents (F1), nonsemisimple parameters (F2), non-algebraic representations (D4), which (D) covers when C-algebraic. *Outside the target:* classification of $\mathrm{Im}$ (§8) |
| **Two directions** | (A) and `own` construct actual `Rep`s from parameters; (A) and (B1) recover parameters from all representations. Occurrence is actual: `Rep`s in $\mathcal A(G)$, with $L^2$ occurrence exactly as in (C1) |
| **Local–global** | (A2): every finite place, $D_{\rm pst}$ above $\ell$, monodromy, Frobenius semisimplicity, $\mathrm{SL}_n$-conjugacy. (A3): Hodge–Tate weights and sign. (A4): independence of $\ell$. (B2): exact replacement rules for non-isobaric constituents, with complex conjugation via $\Pi(\pi)$. (D-ii): twisted rules. Relevance is automatic since the group is split |
| **Packets and multiplicity** | $S=1$ (Lemma 3.6); $L$-packets are singletons; discrete multiplicity one; Arthur data are unique (C3); the ambiguity rule for nonsemisimple data is Prop. 8.1; Satake shadows are separated from genuine members (B2, D2, D3) |
| **Dependencies** | §2 lists the pinned clauses with a hypothesis table; §13 lists the published theorems with links. The new arguments are Lemmas 3.1–3.10 and §§4–8; §8's image criterion is not needed for closure. **Independent review: core (A)–(D) completed; optional general Selmer-image problem remains separate.** |
| **Lean** | Not attempted. The interface is in §11; no build, regression test or axiom audit has been run |

## 11. Remaining Lean interface (specification only; nothing built)

**Imports.** Use the module files, not `Challenge.lean`; its auxiliaries contain `sorry` (516 occurrences at the pin). The modules are:
- `Reciprocity.RegularWeight.PadicGroups.LocalLanglands.Statement` (`LLC`, `IsLocalLanglandsData`);
- `Results.Clauses.NumberFields.ReciprocityModels.AdicStatement` (`Model.AdicReciprocity`);
- `Results.Clauses.NumberFields.HasseWeilTransport.Statement` (`Field.GeometricRepresentations`);
- `Results.AllFields.WeilDeligne.Statement` (`Place.Result`);
- `Results.AllFields.NonSemisimple.Statement` (`Gs.Result`);
- `Results.AllFields.RestrictedTensorProducts.Statement` (`FlathDecomposition.Result`);
- `Results.Clauses.AutomorphicForms.AbstractNumberField.Statement` (`Model.MultiplicityOne`, `AutomorphicFormDictionary`).

These are supplied by `Results.words`, `Results.galois_to_automorphic` and `Results.automorphic_to_galois`. Their `#print axioms` output must be audited; no such audit has been run for this dossier.

**New downstream definitions** (none exist upstream):
- `TrivCC P`: for all $z$ and all $\varphi\in V$, `rt (blockScalarDiagonal n z) φ - φ ∈ W`.
- `PGLRep F n := {P : Rep F n // TrivCC P}`. Lemma 3.2 is the classical justification; in Lean this is a definition, and the interface audit must record that comparison.
- `SLParam`, i.e. `∀ g, (ρ g).val.det = 1`, and `CParam`, i.e. $\det\rho=\varepsilon^{k_n}$.
- F-semisimple WD comparison via `Semisimplifies`.
- The norm twist $T_s$.

**Target statement shape** (unchecked sketch):

```lean
-- (A), for fixed rec with IsLocalLanglandsData a ε rec
theorem pgl_isobaric (F) [Field F] [NumberField F] (n ℓ) [Fact ℓ.Prime] (ι : PadicAlgCl ℓ ≃+* ℂ) :
  ∀ ρ, Geometric ρ → IsSemisimple ρ → (∀ g, (ρ g).val.det = 1) →
    ∃ ψ : Fam F n, Isobaric rec ψ .univ ∧ Algebraic ψ ∧ TrivCCFam ψ ∧ Matching ι ρ ψ ∧
      (∀ ψ', Isobaric rec ψ' .univ → (Matching ι ρ ψ' ↔ ψ.Iso ψ')) ∧ PlaceComparisonSL ι ρ ψ
-- plus the converse; (B3) via Gs.own; Prop. 8.1 as an iff on F-semisimplified WD.
```

**Published inputs as explicit hypotheses:**
- the constituent theorem; the upstream `AutomorphicRepresentation.Langlands` and `LanglandsConv` are suitable `Prop`s, but are not in `Results`;
- [MW89] and the spectral decomposition for (C), which need $L^2$ infrastructure absent upstream;
- Kummer theory, Poitou–Tate and Soulé for §8 and D2. Mathlib does not currently provide Poitou–Tate duality.

**Lean closure requires:**
- a pinned build;
- a statement audit of the definitions above;
- `#print axioms` showing only the standard axioms plus the declared hypotheses;
- regression tests.

## 12. Theorem-by-theorem source map

| Result | Pinned clauses | Published | New |
|---|---|---|---|
| 3.1–3.3 | `Rep`, `InInd`, `Loc`; LLC `cc/inj/surj` | Hilbert 90; [MW95]; [Lan73], [Kn94] | descent in Lemma 3.2 |
| 3.4 | `Matching`, `cc`, `IsArt` | Chebotarev; weak approximation | ✓ |
| 3.5–3.10 | `tw` (3.9) | [BG14, Prop. 5.2.2] | ✓ |
| (A) | `AdicReciprocity`, `Gs.isobaric`, `MultiplicityOne`, `Flath`, `Place`, `Field` | Brauer–Nesbitt | §4 |
| (B) | `Gs` (`own`, `constituents`, `monodromy`, `agree`, `vectors`), `Flath`, `Forms` | [Lan79], [BJ79], [JS81] | §5 |
| (C) | `IsExact.tempered`, `lang`, `Forms` | [MW89], [Jac84], [Sha74], [PS79], [JS81], [Lan76], [MW95], [Art13] | §6 |
| (D) | as (A)–(C), `tw` | [BG14, Defs. 3.1.1–2, 5.2.1, 5.3.2; Props. 5.2.2, 5.3.3; Conj. 5.3.4] | §7 |
| 8.1 | `own`, `Flath`, `Field` | — | ✓ |
| 8.2 | `frobenius` | [BK90]; [Rub00, Thm. 1.7.3]; [Mil06, I.4.10]; Grothendieck | ✓ |
| 8.3–8.5 | — | Kummer theory; Weil (algebraic Hecke characters); tensor closure of crystalline representations | ✓ |
| D1–D4 | `Forms.isobaric`, `own`, `Field` | [Bu97]; [BK90]; [Lan79] | §9 |

## 13. References (primary sources)

- [Art13] J. Arthur, *The Endoscopic Classification of Representations*, AMS Colloq. Publ. 61 (2013), §1.3. [AMS](https://bookstore.ams.org/coll-61)
- [BG14] K. Buzzard, T. Gee, *The conjectural connections between automorphic representations and Galois representations*, LMS LN 415 (2014). [arXiv:1009.0785](https://arxiv.org/abs/1009.0785). Definitions and statements cited from v3: Defs. 3.1.1–3.1.2 and 5.2.1, Props. 5.2.2 and 5.3.3, Conj. 5.3.4.
- [BJ79] A. Borel, H. Jacquet, *Automorphic forms and automorphic representations*, PSPUM 33.1 (1979). [AMS](https://pubs.ams.org/view?ProductCode=PSPUM%2F33.1)
- [BK90] S. Bloch, K. Kato, *L-functions and Tamagawa numbers of motives*, Grothendieck Festschrift I (1990), 333–400. [doi:10.1007/978-0-8176-4574-8_9](https://link.springer.com/chapter/10.1007/978-0-8176-4574-8_9)
- [Bu97] D. Bump, *Automorphic Forms and Representations*, CUP (1997), Thm. 4.6.7.
- [Jac84] H. Jacquet, *On the residual spectrum of GL(n)*, LNM 1041 (1984).
- [JS81] H. Jacquet, J. Shalika, *On Euler products and the classification of automorphic forms II*, Amer. J. Math. 103 (1981), 777–815. [doi:10.2307/2374050](https://doi.org/10.2307/2374050)
- [Kn94] A. Knapp, *Local Langlands correspondence: the archimedean case*, PSPUM 55.2 (1994).
- [Lan73] R. P. Langlands, *On the classification of irreducible representations of real algebraic groups* (1973; Math. Surveys Monogr. 31, 1989). [IAS PDF](https://publications.ias.edu/sites/default/files/classification-rpl.pdf)
- [Lan76] R. P. Langlands, *On the Functional Equations Satisfied by Eisenstein Series*, LNM 544 (1976).
- [Lan79] R. P. Langlands, *On the notion of an automorphic representation*, PSPUM 33.1 (1979), 203–207, Prop. 2. [IAS PDF](https://publications.ias.edu/sites/default/files/on-the-notion-of-an-automorphic-representation_rpl.pdf)
- [Mil06] J. S. Milne, *Arithmetic Duality Theorems*, 2nd ed. (2006), Thm. I.4.10.
- [MW89] C. Mœglin, J.-L. Waldspurger, *Le spectre résiduel de GL(n)*, Ann. Sci. ÉNS 22 (1989), 605–674. [Numdam](https://www.numdam.org/item/?id=ASENS_1989_4_22_4_605_0)
- [MW95] C. Mœglin, J.-L. Waldspurger, *Spectral Decomposition and Eisenstein Series*, CUP (1995).
- [PS79] I. Piatetski-Shapiro, *Multiplicity one theorems*, PSPUM 33.1 (1979).
- [Rub00] K. Rubin, *Euler Systems*, Ann. Math. Stud. 147 (2000), Thm. 1.7.3. [doi:10.1515/9781400865208](https://doi.org/10.1515/9781400865208)
- [Sha74] J. Shalika, *The multiplicity one theorem for GL(n)*, Ann. of Math. 100 (1974).
- [Sha81] F. Shahidi, *On certain L-functions*, Amer. J. Math. 103 (1981), 297–355. [doi:10.2307/2374219](https://doi.org/10.2307/2374219)
- [Sou79] C. Soulé, *K-théorie des anneaux d'entiers de corps de nombres et cohomologie étale*, Invent. Math. 55 (1979), 251–295. [doi:10.1007/BF01406843](https://doi.org/10.1007/BF01406843)
