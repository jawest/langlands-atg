# Twenty-two short-root CAP cusps on split $G_2$

**Theorem.** There are 22 pairwise inequivalent nongeneric cuspidal representations of split $G_2(\mathbf A_{\mathbf Q})$, each of cuspidal and discrete multiplicity one, with geometric realizations for every coefficient prime $\ell$. For each selected cusp $\pi$ there is a continuous homomorphism from the absolute Galois group of the rationals
$$
r_{\pi,\ell}:\Gamma_{\mathbf Q}
\longrightarrow G_2(L_\ell)
$$
unramified outside $\{7,11,5081,\ell\}$ and semistable at $\ell$. After coefficient comparison its Frobenius-semisimplified Weil–Deligne parameter is conjugate to the **ordinary unenhanced** parameter of $\pi_p$ at every finite prime $p$, including $\ell$. This retains the nilpotent operator $N$. Fourteen cusps use $L_\ell=\mathbf Q_\ell$. One extension of degree at most nine suffices for the other eight at each fixed $\ell$. All 22 require a globally nonsemisimple standard representation.

## The packet and the selection

Use the weight-two $\mathrm{PGL}_2$ cusp of the semistable elliptic curve
$$
 E:\quad y^2-76xy-77y=x^3-77x^2,\qquad T=\{7,11,5081\}.
$$
The conductor is $391237$. Reduction at $T$ is split multiplicative of types $I_5,I_5,I_1$. The Arthur $\mathrm{SL}_2$ acts on the short root and the elliptic parameter on the commuting long root. The root number is $+1$, so the number of negative signs among $T$ and infinity must be even. At each of those places the positive lift has two constituents and the negative lift has one. Elsewhere take the unique spherical constituent.

[Gan–Gurevich, Theorems 13.1(ii), 16.3 and Remark 16.4](https://doi.org/10.1353/ajm.2006.0040) give $2^4+6\cdot2^2+1=41$ sign-compatible tensors. Forty have both multiplicities one. Since $L(E,1)>0$, the distinguished all-positive quotient tensor has one residual copy and a possible additional cuspidal copy under their theorem. It is excluded here.

At places in $T$ write $J_+=J_{P_2}(\mathrm{St},1/2)$ and $J_-=J_{P_1}(\mathrm{St},1/2)$ for the positive and negative quotients in Gan–Gurevich’s notation. Write $C_+=\pi_\epsilon$ for the positive supercuspidal. The two constructions select disjoint subsets of the 40 cusps.

| Construction | Finite choices in $T$ | At infinity | Cusps |
|---|---|---|---:|
| Kummer | $C_+$ on any nonempty subset, $J_+$ on its complement | Either positive | 14 |
| Cup product | $J_-$ at both $7,11$, either positive at $5081$ | Either positive | 4 |
| Cup product | $J_-$ at one of $7,11$, $C_+$ at the other, either positive at $5081$ | Negative | 4 |

<!-- page -->

## How the three monodromy types arise

Write $S_j$ for the $j$-dimensional Deligne representation, $\nu=|\cdot|$ and $B=S_2\nu^{1/2}\oplus S_2\nu^{-1/2}$. The standard seven has the following ordinary parameters at $T$. The rank column lists the ranks of $N,N^2,N^3$.

| Constituent | Ordinary parameter | Partition | Ranks | Cubic roots |
|---|---|---|---|---|
| $J_+$ | $1\oplus\nu\oplus\nu^{-1}\oplus B$ | $(2,2,1,1,1)$ | $(2,0,0)$ | Triple |
| $C_+$ | $1\oplus 2S_3$ | $(3,3,1)$ | $(4,2,0)$ | Three distinct |
| $J_-$ | $S_3\oplus B$ | $(3,2,2)$ | $(4,1,0)$ | Double and simple |

All three share the same infinitesimal Weil characters. Only the first gives the evaluated short-root Arthur parameter at these places. The positive sign of $C_+$ labels the lift. Its ordinary component-group character is the sign character of the symmetric group $\mathfrak S_3$.

**Kummer classes.** Use the covariant $V=V_\ell E$, geometric Frobenius and $\varepsilon=\varepsilon_\ell$ of Hodge–Tate weight $-1$. For a nonempty $S\subseteq T$ let $K(q)$ extend $1$ by $\varepsilon$ with Kummer class $q=\prod_{p\in S}p$. The determinants of $K(q)$ and $V$ agree. Quotienting the pair by diagonal scalars gives a map through split $\mathrm{SO}_4\subset G_2$ with standard representation
$$
\operatorname{Ad}^0 K(q)\oplus(K(q)\otimes V^\vee).
$$
The short factor acquires monodromy precisely at $S$. Seven finite systems each admit two positive real choices.

**Cup product.** On $E$ take the unramified symbol
$$
 \{A,A\circ[-1]\},\qquad A=\frac{y^2(y-77x)}{77(x-77)^2}.
$$
Its étale regulator gives a class in $H^1(\mathbf Q,V(1))$. Together with scalar Kummer classes it takes values in the abelian commutator of a dual parabolic radical. The Frobenius centralizer acts on monodromy through binary cubics
$$
 a_p X^3+c_pXY^2+d_pY^3.
$$
The Tate curve supplies $a_p\ne0$. The regulator gives $d_7d_{11}\ne0$ and $d_{5081}=0$. Scalar valuations adjust $c_p$ independently. For $J_-$ impose $4c_p^3=-27a_pd_p^2$. The two possible cubic adjunctions explain the degree bound.

**Coefficient places.** At $7,11$ the projected regulator valuations are $\pm3$ in the Tate normalization. At $\ell=5081$ the projection is a nonzero crystalline unit class. Its valuation and additional monodromy vanish. For good $\ell>5$ with $\ell\equiv2\pmod3$, including $17$, the base field suffices. At $2,5$ adjoining $\sqrt[3]{\ell}$ suffices.

<!-- page -->

## What the finite parameters determine

**Semisimplicity obstruction.** The good Frobenius polynomials determine the global standard semisimplification by Chebotarev and Brauer–Nesbitt. It is
$$
 1\oplus\varepsilon\oplus\varepsilon^{-1}\oplus V\oplus V^\vee .
$$
Its monodromy squares to zero at every prime in $T$. Each selected tensor has at least one $C_+$ or $J_-$, where $N^2\ne0$. Thus semisimplifying globally loses information required by the ordinary finite parameters.

**Failure of reconstruction.** At $\ell=17$, fix either Kummer cusp with $S=T$. Vary the Kummer class through
$$
 [7]+u[11]+v[5081],\qquad (u,v)\in(1+17\mathbf Z_{17})^2.
$$
The resulting homomorphisms are pairwise globally nonconjugate even over an algebraic closure of $\mathbf Q_{17}$. Their restrictions to **each actual decomposition group** are conjugate over $\mathbf Q_{17}$, with the conjugator allowed to depend on the place. This is a second ambiguity beyond the two real constituents sharing the same finite data.

**Boundaries.** The standard Hodge–Tate weights are $-1,-1,0,0,0,1,1$. The graded elliptic and Tate realization gives the distinguished positive real quotient. The other positive constituent has a different ordinary real Weil parameter. A real Galois restriction specifies only an involution. The theorem does not recover all real parameters, packet enhancements or a compatible system of filtered extensions across $\ell$.

The separate generic support table (§13 of *Split $G_2$ with a quadratic line, ordered endoscopy and repeated adjoints*) concerns globally generic cusps and semisimple geometric standard data with finite exceptional centralizer, conditional on its general linear and row-specific hypotheses. These CAP examples lie outside that domain. They give a finite-place existence theorem for selected members of one near-equivalence class, leaving full $G_2$ reciprocity open.

## Proof and dependency map

1. [Part I, §§1–4](g2-short-root-cap.md) gives the counts, exceptional tensor and real rows. The finite comparison uses [Gan–Savin, Main Theorem and Lemma 2.4](https://arxiv.org/pdf/2209.07346#page=9), [Cunningham–Fiori–Zhang, Table 2.8.1](https://arxiv.org/pdf/2005.02438#page=17) and the [proof of Gan–Savin, Theorem 8.5](https://arxiv.org/pdf/2102.00372#page=28).
2. [Part I, §§5–6](g2-short-root-cap.md) proves the fourteen cases and the arithmetic fibre independently of the regulator. [Part II, §7](g2-short-root-cup.md) proves the eight additional cases at $17$ and identifies the cubic orbits.
3. The [good-prime supplement](g2-short-root-cup-coefficients.md) and [field bounds](g2-coefficient-prime-addendum.md) cover $\ell\notin T$. The [bad-prime addendum](g2-short-root-cup-bad-primes.md) completes $T$ via [Asakura, Theorem 4.4, Proposition 5.2 and Lemma 5.6](https://arxiv.org/pdf/math/0502222v3#page=12), [Bloch–Kato, Proposition 3.8](https://virtualmath1.stanford.edu/~conrad/BSDseminar/refs/BKTamagawa.pdf#page=22) and [Berger, Theorem 0.6](https://arxiv.org/pdf/math/0102179#page=6).
4. The [integer replay](check_g2_short_root.py) checks the example and counts. The audited Lean fragments [KummerRanks](lean/KummerRanks.lean) and [KummerShort](lean/KummerShort.lean) check the three rank profiles and block counts. Their scope is linear algebra.
