# Explicit modular $\mathrm{GL}_3$ Satake / regular-quotient comparison and Frobenius obstructions

## Strongest proved statement

Let $G = \mathrm{GL}_3$ be split over an algebraically closed field $\mathbb{F}$ of characteristic $p_{\mathrm{geom}} \neq \ell$, and let $\mathbb{k} = \overline{\mathbb{F}}_\ell$ with $\ell \in \{2, 3\}$. (Notation warning: Bezrukavnikov–Riche–Rider [BRR, `arXiv:2005.05583`] write $p$ for the geometric characteristic and $\ell$ for the coefficient characteristic; `paper/modular-gl3-monodromy.md` writes $p$ for the coefficient prime. We follow BRR throughout.)

1. **Exact geometric comparison (proved, unconditional on $\ell \neq p_{\mathrm{geom}}$).** All hypotheses of [BRR, Theorem 5.4] hold for split $G = \mathrm{GL}_3$ at both $\ell = 3$ and $\ell = 2$. In the regular quotient $\mathsf{P}^0_{\mathrm{Iw},\mathrm{Iw}} = \mathsf{P}_{\mathrm{Iw},\mathrm{Iw}}/\langle \mathrm{IC}_w : \ell(w) > 0\rangle_{\mathrm{Serre}}$, let $\mathcal{L}_m := \Pi^0_{\mathrm{Iw},\mathrm{Iw}}(\mathrm{IC}_{\omega^m}) \cong \mathcal{L}_1^{\star^0_{\mathrm{Iw}} m}$ where $\omega = (1\,2\,3)\mathsf{t}(0,0,1) \in \Omega$ is the unique length-$0$ affine Weyl element in component $1$ and $\mathcal{L}_1 = \ker(\mathsf{m}^0_W - 1) \subset \mathcal{Z}^0(W)$. Then:
   - At $\ell = 3$, $m = 13$:
     $$\dim_{\mathbb{k}}\operatorname{Hom}_{\mathsf{P}^0_{\mathrm{Iw},\mathrm{Iw}}}\!\bigl(\mathcal{L}_{13},\,\Pi^0_{\mathrm{Iw},\mathrm{Iw}}(\mathsf{Z}(\mathcal{I}_!(13,0,0)))\bigr) = \dim_{\mathbb{k}}(\Gamma^{13}W)^U = 5,$$
     $$\dim_{\mathbb{k}}\operatorname{Hom}_{\mathsf{P}^0_{\mathrm{Iw},\mathrm{Iw}}}\!\bigl(\mathcal{L}_{13},\,\Pi^0_{\mathrm{Iw},\mathrm{Iw}}(\mathsf{Z}(\mathcal{I}_*(13,0,0)))\bigr) = \dim_{\mathbb{k}}(\operatorname{Sym}^{13}W)^U = 1,$$
     while the single monodromy operator $u = 1+N$ gives $35$ on both, and the finite-field subgroup $U(\mathbb{F}_3)$ gives $14$ on both (even $U(\mathbb{F}_9)$ still gives $3 \neq 1$ on $\operatorname{Sym}^{13}W$).
   - At $\ell = 2$, $m = 4$ (where $\operatorname{ord}(u) = 4$ and $\langle u\rangle = U(\mathbb{F}_2)$):
     $$\dim_{\mathbb{k}}\operatorname{Hom}_{\mathsf{P}^0_{\mathrm{Iw},\mathrm{Iw}}}\!\bigl(\mathcal{L}_4,\,\Pi^0_{\mathrm{Iw},\mathrm{Iw}}(\mathsf{Z}(\mathcal{I}_!(4,0,0)))\bigr) = \dim_{\mathbb{k}}(\Gamma^4 W)^U = 3,$$
     $$\dim_{\mathbb{k}}\operatorname{Hom}_{\mathsf{P}^0_{\mathrm{Iw},\mathrm{Iw}}}\!\bigl(\mathcal{L}_4,\,\Pi^0_{\mathrm{Iw},\mathrm{Iw}}(\mathsf{Z}(\mathcal{I}_*(4,0,0)))\bigr) = \dim_{\mathbb{k}}(\operatorname{Sym}^4 W)^U = 1,$$
     while $u$ and $U(\mathbb{F}_2)$ both give $5$ (and $u^2$ gives $9$) on both $\Gamma^4 W$ and $\operatorname{Sym}^4 W$.
2. **Sharp boundary of the Frobenius / normalizing-torus comparison (proved obstructions).**
   - *Formal graded representation calculation:* The normalizing torus $\tau(s) = \operatorname{diag}(1,s,s^2) = s\cdot\rho^\vee(s^{-1}) \subset N_{\mathrm{GL}_3}(U)$ splits $(\Gamma^{13}W)^U$ at $\ell = 3$ into $5$ distinct $1$-dimensional weight spaces with weights $\{0,2,5,6,8\}$, and splits $(\Gamma^4 W)^U$ at $\ell = 2$ with weights $\{0,1,2\}$.
   - *Why actual finite-field Frobenius over $\mathbb{F}_q$ ($\mathbb{k} = \overline{\mathbb{F}}_\ell$) does **not** realize this $\mathbb{Z}$-grading:*
     1. [BRR, Theorem 5.4] is proved purely geometrically over $\mathbb{F}$ without Weil structures or a Frobenius-compatible fiber functor.
     2. Over $\overline{\mathbb{F}}_\ell$, the Frobenius parameter $q \bmod \ell$ lies in $\mathbb{F}_\ell^\times$: at $\ell = 3$ it collapses to $\{1, -1\}$ (trivially $1$ when $q \equiv 1 \pmod 3$, and at best parity mod $2$ when $q \equiv 2 \pmod 3$, where scalar Tate-twist convention $q^{-13} = -1$ also flips the sign); at $\ell = 2$ it is always $1$. Meanwhile, the extra $U$-invariants (4 at $\ell=3, m=13$; 2 at $\ell=2, m=4$) do not exist in characteristic $0$, so characteristic-$0$ Weil II lifting is unavailable.
     3. Even fixing $U = \{1+AN+BN^2\}$ and imposing the tame Frobenius–monodromy relation $\operatorname{Frob}\cdot u\cdot \operatorname{Frob}^{-1} = u^{q^{\mp 1}}$:
        - At $\ell = 3$, $q \equiv 2 \pmod 3$: $\tau(-1) u \tau(-1)^{-1} = 1 - N \neq 1 - N + N^2 = u^2$. The relation forces $\operatorname{Frob}$ into $h_0\mathrm{Z}_{\mathrm{GL}_3}(u)$ with $h_0 = \tau(-1)c(-1)$ ($c(\alpha) = I + \alpha E_{23}$), which acts by a different matrix from $\tau(-1)$ on $(\Gamma^{13}W)^U$ (already at $m = 3$). Only the conjugate exponential generator $u_{\exp} = 1 + N - N^2 = c(1) u c(1)^{-1}$ is conjugated to its square by $\tau(-1)$.
        - At $\ell = 2$, $q \equiv 3 \pmod 4$: because $\operatorname{ord}(u) = 4$, $u^q = u^{q^{-1}} = u^3 = 1 + N + N^2 \neq u$, and no exponential $u_{\exp}$ exists. **No semisimple element** of $\mathrm{GL}_3(\overline{\mathbb{F}}_2)$ conjugates any regular unipotent element of $U$ to its cube. Every solution lies in the unipotent coset $c(1)\mathrm{Z}_{\mathrm{GL}_3}(u)$, which acts on $(\Gamma^4 W)^U$ with a **nontrivial $2\times 2$ unipotent Jordan block** $\left(\begin{smallmatrix}1&0&0\\0&1&1\\0&0&1\end{smallmatrix}\right)$.

---

## 1. Explicit geometric comparison for $\mathrm{GL}_3$ ($\ell = 3$, $m = 13$)

### 1.1 Checking every hypothesis of BRR Theorem 5.4

Take split $G = \mathrm{GL}_3$ over $\mathbb{F} = \overline{\mathbb{F}}_q$ with $p_{\mathrm{geom}} = \operatorname{char}\mathbb{F} \neq \ell$, maximal torus $T \subset B \subset G$, and $\mathbb{k} = \overline{\mathbb{F}}_\ell$. Then $G^\vee_{\mathbb{k}} = \mathrm{GL}_{3,\mathbb{k}}$, $X^*(T) = \mathbb{Z}^3 = X_*(T)$, $\mathbb{Z}\mathfrak{R} = \mathbb{Z}\mathfrak{R}^\vee = \{(x_1,x_2,x_3)\in\mathbb{Z}^3 : x_1+x_2+x_3=0\}$.

- **Characteristic separation (§4.1):** $\ell \neq p_{\mathrm{geom}}$ (étale $\mathbb{k}$-perverse sheaves on $\mathrm{Gr}_G$ and $\mathrm{Fl}_G$).
- **Theorem 5.4(1):** $X^*(T)/\mathbb{Z}\mathfrak{R} \cong \mathbb{Z}$ is **free** (equivalently $\mathrm{Z}(G)=\mathbb{G}_m$ is a torus and $(G^\vee_{\mathbb{k}})_{\mathrm{der}} = \mathrm{SL}_{3,\mathbb{k}}$ is simply connected) and $X_*(T)/\mathbb{Z}\mathfrak{R}^\vee \cong \mathbb{Z}$ has **no $\ell$-torsion**. Thus the first branch of Theorem 5.4(1) holds for **every** prime $\ell$ (including $\ell = 3$, even though $3$ is not very good for type $\mathbf{A}_2$, and $\ell = 2$). By [BRR, Lemma 2.1 and Proposition 2.2], both $\mathrm{Z}(G^\vee_{\mathbb{k}}) = \mathbb{G}_{m,\mathbb{k}}$ and $\mathrm{Z}_{G^\vee_{\mathbb{k}}}(\mathsf{u}) = \mathrm{Z}(G^\vee_{\mathbb{k}})\times \mathrm{Z}_{\mathbb{U}}(\mathsf{u}) = \mathbb{G}_m \times U$ are **smooth commutative** $\mathbb{k}$-group schemes.
- **Theorem 5.4(2) & Figure 5.1:** For type $\mathbf{A}_2$, Figure 5.1 requires $\ell > 1$, which holds for $\ell = 3$ and $\ell = 2$.

### 1.2 Step-by-step functor chain and the two Satake inputs

1. **Geometric Satake equivalence ([BRR, Theorem 4.1]; [MV07, Prop. 13.1]; [BR18, §1.13]):**
   $$\mathrm{Sat} : (\mathsf{P}_{\mathrm{L}^+G,\mathrm{L}^+G}, \star_{\mathrm{L}^+G}) \xrightarrow{\;\sim\;} (\mathrm{Rep}(\mathrm{GL}_{3,\mathbb{k}}), \otimes_{\mathbb{k}}).$$
   For dominant coweight $\mu = (m,0,0) \in X_*^+(T)$, the $\mathrm{L}^+G$-orbit $\mathrm{Gr}_G^\mu \subset \mathrm{Gr}_G$ has dimension $\langle \mu, 2\rho\rangle = 2m$, with immersion $i_\mu : \mathrm{Gr}_G^\mu \hookrightarrow \mathrm{Gr}_G$. The truncated perverse extensions
   $$\mathcal{I}_!(\mu) := {}^p\mathcal{H}^0\bigl(i_{\mu!}\underline{\mathbb{k}}_{\mathrm{Gr}_G^\mu}[2m]\bigr), \qquad \mathcal{I}_*(\mu) := {}^p\mathcal{H}^0\bigl(i_{\mu*}\underline{\mathbb{k}}_{\mathrm{Gr}_G^\mu}[2m]\bigr)$$
   are respectively the projective cover (simple head $\mathrm{IC}_\mu$) and injective hull (simple socle $\mathrm{IC}_\mu$) of $\mathrm{IC}_\mu$ in $\mathsf{P}_{\mathrm{L}^+G,\mathrm{L}^+G}(\overline{\mathrm{Gr}_G^\mu})$. Under $\mathrm{Sat}$, they correspond to the Weyl (standard) module $\Delta(m,0,0)$ (simple head $L(m,0,0)$) and the induced (costandard) module $\nabla(m,0,0)$ (simple socle $L(m,0,0)$). For $W = \mathbb{k}^3$, $\operatorname{Sym}^m W = H^0(\mathbb{P}^2,\mathcal{O}(m)) \cong \nabla(m,0,0)$ (in char $3$, $W^{(1)} = \operatorname{span}\{x^3,y^3,z^3\}$ is a submodule of $\operatorname{Sym}^3 W$) and its dual $\Gamma^m W = (W^{\otimes m})^{S_m} \cong \Delta(m,0,0)$. Thus the **Satake inputs** are:
   - **Target input (benchmark):** $\mathcal{I}_!(13,0,0) \in \mathsf{P}_{\mathrm{L}^+G,\mathrm{L}^+G}$, with $\mathrm{Sat}(\mathcal{I}_!(13,0,0)) \cong \Gamma^{13} W$.
   - **Target control input:** $\mathcal{I}_*(13,0,0) \in \mathsf{P}_{\mathrm{L}^+G,\mathrm{L}^+G}$, with $\mathrm{Sat}(\mathcal{I}_*(13,0,0)) \cong \operatorname{Sym}^{13} W$.
   - **Source-building input:** The minuscule closed-orbit sheaf $\mathrm{IC}_{(1,0,0)} = \underline{\mathbb{k}}_{\mathrm{Gr}_G^{(1,0,0)}}[2] = \underline{\mathbb{k}}_{\mathbb{P}^2}[2]$ (for which $\mathcal{I}_! = \mathrm{IC} = \mathcal{I}_*$), with $\mathrm{Sat}(\mathrm{IC}_{(1,0,0)}) \cong W$. (One can also factor out the determinant skyscraper $\mathrm{IC}_{(4,4,4)} = \delta_{(4,4,4)} \leftrightarrow \det^{\otimes 4}$ since $13 = 3\cdot 4 + 1$.)

2. **Gaitsgory's central functor and monodromy ([BRR, Theorems 4.2–4.3, Proposition 4.4, eq. (4.3)]):**
   $$\mathsf{Z} : \mathsf{P}_{\mathrm{L}^+G,\mathrm{L}^+G} \longrightarrow \mathsf{P}_{\mathrm{Iw},\mathrm{Iw}}, \qquad \mathcal{Z} := \mathsf{Z} \circ \mathrm{Sat}^{-1} : \mathrm{Rep}(\mathrm{GL}_{3,\mathbb{k}}) \longrightarrow \mathsf{P}_{\mathrm{Iw},\mathrm{Iw}}$$
   is exact, monoidal, and central; fixing a topological generator of $\mathbb{Z}_\ell(1)$ gives unipotent, monoidal, functorial monodromy automorphisms $\mathsf{m}_{\mathcal{A}} = (\mathfrak{M}_{\mathsf{Z}(\mathcal{A})})^{-1} \in \operatorname{Aut}(\mathsf{Z}(\mathcal{A}))$.

3. **Regular quotient ([BRR, Lemma 5.1, Proposition 5.2, Lemma 5.3, Lemma 5.6]):**
   The Serre quotient functor $\Pi^0_{\mathrm{Iw},\mathrm{Iw}} : \mathsf{P}_{\mathrm{Iw},\mathrm{Iw}} \to \mathsf{P}^0_{\mathrm{Iw},\mathrm{Iw}} := \mathsf{P}_{\mathrm{Iw},\mathrm{Iw}} / \langle \mathrm{IC}_w : \ell(w)>0\rangle_{\mathrm{Serre}}$ gives an exact monoidal product $\star^0_{\mathrm{Iw}}$ and a central functor $\mathcal{Z}^0 := \Pi^0_{\mathrm{Iw},\mathrm{Iw}}\circ\mathcal{Z}$ with projected monodromy $\mathsf{m}^0_V := \Pi^0_{\mathrm{Iw},\mathrm{Iw}}(\mathsf{m}_V)$.

4. **Equivalence with $\mathrm{Rep}(\mathrm{Z}_{\mathrm{GL}_3}(\mathsf{u}))$ ([BRR, Proposition 3.1, Proposition 5.8, Theorem 6.1, Corollary 9.3, Proposition 9.4 $\implies$ Theorem 5.4]):**
   There exist a regular unipotent element $\mathsf{u} \in \mathrm{GL}_3(\mathbb{k})$ (hence conjugate to $u = 1+N$) and a monoidal equivalence
   $$\Phi^0 : (\mathsf{P}^0_{\mathrm{Iw},\mathrm{Iw}}, \star^0_{\mathrm{Iw}}) \xrightarrow{\;\sim\;} (\mathrm{Rep}(\mathrm{Z}_{\mathrm{GL}_3}(\mathsf{u})), \otimes_{\mathbb{k}})$$
   with $\eta : \Phi^0 \circ \mathcal{Z}^0 \xrightarrow{\sim} \mathrm{For}^{\mathrm{GL}_3}_{\mathrm{Z}_{\mathrm{GL}_3}(\mathsf{u})}$ transporting $\mathsf{m}^0_V$ to the action of $\mathsf{u}$ on $V$.

### 1.3 The scalar-center character $\chi_{13}$ and the precise $\operatorname{Hom}$

Let $\chi_m : \mathrm{Z}_{\mathrm{GL}_3}(u) = \mathbb{G}_m \times U \to \mathbb{G}_m$ be the $1$-dimensional character $(\lambda I_3, g) \mapsto \lambda^m$. Note that because every $1$-dimensional algebraic representation of $\mathrm{GL}_3$ is $\det^{\otimes k}$ (with scalar-center character $\lambda \mapsto \lambda^{3k}$) and $3 \nmid 13$, **$\chi_{13}$ is not the restriction of any $\mathrm{GL}_3$-representation** (so $\mathcal{L}_{13}$ is not of the form $\mathcal{Z}^0(V)$). Instead, $\chi_m$ is realized in $\mathsf{P}^0_{\mathrm{Iw},\mathrm{Iw}}$ in two canonically isomorphic ways:

- **Directly from the length-$0$ affine Weyl subgroup $\Omega$ ([BRR, §4.4, §5.1]):** By the Iwahori–Matsumoto formula [BRR, eq. (4.4)], $\Omega = \{w \in S_3 \ltimes \mathbb{Z}^3 : \ell(w) = 0\} = \langle \omega \rangle \cong \mathbb{Z}$ with unique degree-$1$ generator $\omega = (1\,2\,3)\mathsf{t}(0,0,1)$. The simple objects of $\mathsf{P}^0_{\mathrm{Iw},\mathrm{Iw}}$ are precisely $\mathcal{L}_m := \Pi^0_{\mathrm{Iw},\mathrm{Iw}}(\mathrm{IC}_{\omega^m})$ ($m \in \mathbb{Z}$), matching $\chi_m$ under $\Phi^0$ (component decomposition of $\mathrm{Fl}_G$ matches the $\mathrm{Z}(G^\vee_{\mathbb{k}})$-character, [BRR, proof of Prop. 9.4]).
- **From the Satake input $\mathrm{IC}_{(1,0,0)}$ via monodromy:** On $W$, $\ker(u - 1) = \mathbb{k}x \cong \chi_1$ as a $\mathrm{Z}_{\mathrm{GL}_3}(u)$-module. By exactness and monoidality of $\Phi^0$, $\mathcal{L}_1 \cong \ker(\mathsf{m}^0_W - 1) \subset \Pi^0_{\mathrm{Iw},\mathrm{Iw}}(\mathsf{Z}(\mathrm{IC}_{(1,0,0)}))$ and $\mathcal{L}_{13} \cong \mathcal{L}_1^{\star^0_{\mathrm{Iw}} 13}$ (equivalently $\Pi^0_{\mathrm{Iw},\mathrm{Iw}}(\mathsf{Z}(\mathrm{IC}_{(4,4,4)})) \star^0_{\mathrm{Iw}} \mathcal{L}_1$).

Since $\mathrm{Z}_{\mathrm{GL}_3}(u) = \mathbb{G}_m \times U$ and $\Gamma^{13} W$ has scalar-center weight $13$, applying $\Phi^0$ yields
$$\operatorname{Hom}_{\mathsf{P}^0_{\mathrm{Iw},\mathrm{Iw}}}\!\bigl(\mathcal{L}_{13},\,\Pi^0_{\mathrm{Iw},\mathrm{Iw}}(\mathsf{Z}(\mathcal{I}_!(13,0,0)))\bigr) \cong \operatorname{Hom}_{\mathrm{Z}_{\mathrm{GL}_3}(u)}(\chi_{13}, \Gamma^{13} W) = (\Gamma^{13} W)^U,$$
and identically $\operatorname{Hom}_{\mathsf{P}^0_{\mathrm{Iw},\mathrm{Iw}}}\!\bigl(\mathcal{L}_{13},\,\Pi^0_{\mathrm{Iw},\mathrm{Iw}}(\mathsf{Z}(\mathcal{I}_*(13,0,0)))\bigr) \cong (\operatorname{Sym}^{13} W)^U$.

### 1.4 Independent exact replay at $\ell = 3, m = 13$

Expanding $(g(A,B)-1)$ as a polynomial in independent variables $A, B$ over $\mathbb{F}_3$ directly on both $\Gamma^{13} W$ (basis $E(c,b,a)$) and $\operatorname{Sym}^{13} W$ (basis $x^c y^b z^a$), without using the central reduction or two-term lemma, gives (`checks/monodromy_gl3_satake.py`):

| Module ($\dim = 105$) | Satake input | $\dim V^U$ (poly in $\mathbb{F}_3[A,B]$) | $\dim V^{U(\mathbb{F}_9)}$ | $\dim V^{U(\mathbb{F}_3)}$ | $\dim V^u$ | Jordan blocks of $u$ |
|---|---|---:|---:|---:|---:|---|
| $\Gamma^{13} W = \Delta(13,0,0)$ | $\mathcal{I}_!(13,0,0)$ | **5** | 5 | 14 | **35** | $35 \times (3)$ |
| $\operatorname{Sym}^{13} W = \nabla(13,0,0)$ | $\mathcal{I}_*(13,0,0)$ | **1** | 3 | 14 | **35** | $35 \times (3)$ |

Notice that neither the single operator $u$ ($35$ vs $35$) nor the finite-field points $U(\mathbb{F}_3)$ ($14$ vs $14$) distinguish $\Gamma^{13}W$ from $\operatorname{Sym}^{13}W$; even $U(\mathbb{F}_9)$ still gives $3 \neq 1$ on $\operatorname{Sym}^{13}W$. Full polynomial coefficient tests for the algebraic group $U$ are genuinely necessary.

---

## 2. Normalizing torus $\operatorname{diag}(1,s,s^2)$ and the Weil/Frobenius comparison

### 2.1 Formal graded representation calculation (algebraic, not yet geometric)

The cocharacter $\tau(s) = \operatorname{diag}(1, s, s^2) = (s I_3)\cdot \rho^\vee(s^{-1})$ (where $\rho^\vee(s) = \operatorname{diag}(s,1,s^{-1})$) satisfies
$$\tau(s)\,N\,\tau(s)^{-1} = s^{-1} N, \qquad \tau(s)\,g(A,B)\,\tau(s)^{-1} = g(s^{-1}A, s^{-2}B),$$
so $T_{\mathrm{norm}} = \{\tau(s)\}$ normalizes $U$ and $\mathrm{Z}_{\mathrm{GL}_3}(u)$. On $\mathcal{L}_1 = \mathbb{k}x \subset W$, $\tau(s)$ acts trivially (weight $0$), so $\tau(s)$ acts trivially on $\chi_{13} = (\mathbb{k}x)^{\otimes 13}$, while $\rho^\vee(s^{-1})$ acts by $s^{-13}$ on both $\chi_{13}$ and the scalar factor of $\Gamma^{13}W$. Hence central shifts $s^k I_3$ cancel on $\operatorname{Hom}_{\mathrm{Z}_{\mathrm{GL}_3}(u)}((\mathbb{k}x)^{\otimes 13}, \Gamma^{13}W)$, where $\tau(s)$ (equivalently $\rho^\vee(s^{-1})$) acts on $E(c,b,a)$ by $s^{b+2a}$.

On our $5$-dimensional space $(\Gamma^{13}W)^U$, $\tau(s)$ has **five distinct weights $\{0, 2, 5, 6, 8\}$**:

| $\tau(s)$-weight | $\rho^\vee(s)$-weight | Exact basis vector of $(\Gamma^{13}W)^U$ | $\tau(-1)$ |
|---:|---:|---|---:|
| $0$ | $0$ | $v_0 = E(13,0,0)$ | $+1$ |
| $2$ | $-2$ | $v_2 = E(11,2,0)$ | $+1$ |
| $5$ | $-5$ | $v_5 = E(8,5,0)$ | $-1$ |
| $6$ | $-6$ | $v_6 = E(8,4,1) + 2 E(7,6,0)$ | $+1$ |
| $8$ | $-8$ | $v_8 = E(8,2,3) + E(5,8,0)$ | $+1$ |

On the control $(\operatorname{Sym}^{13}W)^U = \mathbb{k}x^{13}$, $\tau(s)$ has the single weight $0$.

### 2.2 Testing actual Weil / Frobenius normalizations over $\mathbb{F}_q$ ($3 \nmid q$)

Let $G = \mathrm{GL}_3$ be split over $\mathbb{F}_q$ ($p_{\mathrm{geom}} \mid q$, $p_{\mathrm{geom}} \neq 3$). Let $\Phi_q^{\mathrm{geom}}$ be geometric Frobenius and $\Phi_q^{\mathrm{arith}} = (\Phi_q^{\mathrm{geom}})^{-1}$ arithmetic Frobenius.

- **Tate-twist and monodromy conventions:** On $\mathbb{Z}_\ell(1) = \varprojlim \mu_{\ell^n}(\overline{\mathbb{F}}_q)$ (tame inertia generator $\gamma$) and on $\mathbb{k}(1)$:
  $$\Phi_q^{\mathrm{geom}}|_{\mathbb{k}(1)} = q^{-1},\qquad \Phi_q^{\mathrm{arith}}|_{\mathbb{k}(1)} = q,$$
  $$\Phi_q^{\mathrm{geom}}\,\gamma\,(\Phi_q^{\mathrm{geom}})^{-1} = \gamma^{q^{-1}},\qquad \Phi_q^{\mathrm{arith}}\,\gamma\,(\Phi_q^{\mathrm{arith}})^{-1} = \gamma^{q}.$$
  In characteristic $0$ (where $N = \log\gamma$), this matches $\tau(s) N \tau(s)^{-1} = s^{-1} N$ with **$s = q$ for geometric Frobenius** and **$s = q^{-1}$ for arithmetic Frobenius**.
- **Scalar / Tate-twist normalization on $\mathrm{Gr}_{\mathrm{GL}_3}$ ([Zhu, `arXiv:1603.05593`, §5.5–5.6]):** For $\mathrm{GL}_3$, $\rho = (1,0,-1) \in X^*(T)$ is integral (no half-Tate twist $q^{1/2}$ is needed). On $\mathrm{Gr}^{(1,0,0)} = \mathbb{P}^2_{\mathbb{F}_q}$:
  - Unnormalized $\mathcal{I}_{(1,0,0)} = \underline{\mathbb{k}}_{\mathbb{P}^2}[2]$ has $H^{-2}, H^0, H^2 = \mathbb{k}(0), \mathbb{k}(-1), \mathbb{k}(-2)$, where $\Phi_q^{\mathrm{geom}}$ acts by $\operatorname{diag}(1, q, q^2) = \tau(q)$ and $\Phi_q^{\mathrm{arith}}$ acts by $\tau(q^{-1})$. Pairing $\mathcal{I}_!(13,0,0)$ with $\mathcal{L}_{13} = \mathcal{L}_1^{\star^0 13}$ (weight $0$, $\Phi_q^{\mathrm{geom}} = 1$) gives no extra scalar twist on $\operatorname{Hom}$.
  - Pure weight-$0$ normalized $\mathcal{I}_!^{\mathrm{norm}}(\mu) := \mathcal{I}_!(\mu)(\langle\mu,\rho\rangle)$ twists $\mathcal{I}_{(1,0,0)}$ by $(1)$ (so $\Phi_q^{\mathrm{geom}} = \operatorname{diag}(q^{-1}, 1, q) = q^{-1}\tau(q) = \rho^\vee(q^{-1})$) and twists $\mathcal{I}_!(13,0,0)$ by $(13)$ (scaling $\Phi_q^{\mathrm{geom}}$ by $q^{-13}$). If $\mathcal{L}_1^{\mathrm{norm}} = \ker(\mathsf{m}^0_{W^{\mathrm{norm}}}-1) \cong \Pi^0(\mathrm{IC}_\omega)(1)$ is used so $\mathcal{L}_{13}^{\mathrm{norm}} \cong \Pi^0(\mathrm{IC}_{\omega^{13}})(13)$, the two $q^{-13}$ factors cancel on $\operatorname{Hom}$. If instead the **pure weight-$0$ skyscraper** $\mathcal{L}_{13}^{\mathrm{pure}} = \Pi^0(\mathrm{IC}_{\omega^{13}})$ ($\Phi_q^{\mathrm{geom}} = 1$) is paired with $\mathcal{I}_!^{\mathrm{norm}}(13,0,0)$, every eigenvalue on $\operatorname{Hom}$ is multiplied by $q^{-13}$ (which equals **$-1$** in $\mathbb{F}_3^\times$ whenever $q \equiv 2 \pmod 3$, swapping $+1$ and $-1$!).

### 2.3 Where the Frobenius comparison breaks and the smallest explicit ambiguities

1. **No modular Weil upgrade in BRR:** [BRR, Theorem 5.4] works strictly over $\mathbb{F} = \overline{\mathbb{F}}_q$; its Tannakian reconstruction ([BRR, Proposition 3.1, Remark 3.2(2), Proposition 5.8]) selects a non-canonical maximal ideal $\mathcal{J} \subset \mathcal{Z}^0(\mathcal{O}(G^\vee_{\mathbb{k}}))$ with no Frobenius-equivariance theorem, and $\overline{\mathbb{Q}}_\ell$ weight-monodromy theory (Deligne Weil II / Gabber) does not apply to $\overline{\mathbb{F}}_3$-coefficients.
2. **Hard arithmetic mod-$3$ collapse (even assuming a Weil upgrade):** For every $q$ with $3 \nmid q$, the scalar $q$ in $\mathbb{k}^\times = \overline{\mathbb{F}}_3^\times$ lies in $\mathbb{F}_3^\times = \{1, -1\}$:
   - If $q \equiv 1 \pmod 3$: $q = q^{-1} = 1$, $\tau(q) = I_3$, and all $5$ weights $\{0,2,5,6,8\}$ collapse to $1$.
   - If $q \equiv 2 \pmod 3$: $q = q^{-1} = -1$ (arithmetic and geometric Frobenius give the same scalar, and $q^{-13} = -1$), and $\tau(-1)$ has order $2$, collapsing $\{0,2,5,6,8\}$ to $(+1)^4 \oplus (-1)^1$ (or $(-1)^4 \oplus (+1)^1$ with $\mathcal{L}_{13}^{\mathrm{pure}}$).
   - One cannot lift the $5$-dimensional space to $\overline{\mathbb{Q}}_3$ to recover the $\mathbb{Z}$-grading via Weil II, because in characteristic $0$, $\Gamma^{13}W \cong \operatorname{Sym}^{13}W$ has $\dim(\Gamma^{13}W)^U = 1$; the four nonzero-weight vectors ($2,5,6,8$) are purely modular.
3. **Smallest explicit operator ambiguity inside $N_{\mathrm{GL}_3}(U)/\mathrm{Z}_{\mathrm{GL}_3}(u) \cong \mathbb{G}_m \ltimes \mathbb{G}_a$:**
   Direct matrix calculation gives $N_{\mathrm{GL}_3}(U) = (\mathbb{G}_m \times T_{\mathrm{norm}}) \ltimes U_{B^\vee}$, where $U_{B^\vee}/U \cong \mathbb{G}_a$ is generated by $c(\alpha) = I + \alpha E_{23}$, satisfying $c(\alpha)\,g(A,B)\,c(\alpha)^{-1} = g(A, B - \alpha A)$.
   For $u = 1 + N$ and $q \equiv 2 \pmod 3$, the tame Frobenius–monodromy law requires $h u h^{-1} = u^2 = 1 - N + N^2$, whereas
   $$\tau(-1)\,u\,\tau(-1)^{-1} = 1 - N \neq 1 - N + N^2 = u^2.$$
   Instead, the unique coset in $N_{\mathrm{GL}_3}(U)/\mathrm{Z}_{\mathrm{GL}_3}(u)$ conjugating $u$ to $u^2$ is $h_0 \mathrm{Z}_{\mathrm{GL}_3}(u)$ with $h_0 = \tau(-1) c(-1) = \left(\begin{smallmatrix}1&0&0\\0&-1&1\\0&0&1\end{smallmatrix}\right)$. In the basis $(v_0, v_2, v_5, v_6, v_8)$ of $(\Gamma^{13}W)^U$:
   $$c(1)\big|_{(\Gamma^{13}W)^U} = \begin{pmatrix}1&0&0&0&0\\0&1&0&0&0\\0&0&1&2&1\\0&0&0&1&0\\0&0&0&0&1\end{pmatrix},\qquad
   h_0\big|_{(\Gamma^{13}W)^U} = \begin{pmatrix}1&0&0&0&0\\0&1&0&0&0\\0&0&-1&-1&1\\0&0&0&1&0\\0&0&0&0&1\end{pmatrix} \neq \operatorname{diag}(1,1,-1,1,1) = \tau(-1)\big|_{(\Gamma^{13}W)^U}.$$
   Both $h_0$ and $\tau(-1)$ are involutions with spectrum $(+1)^4 \oplus (-1)^1$, because $c(1)$ conjugates $u = 1+N$ to the exponential regular unipotent $u_{\exp} = \exp(N) = 1 + N - N^2$ (for which $\tau(-1) u_{\exp} \tau(-1)^{-1} = u_{\exp}^2$) and conjugates $h_0$ to $\tau(-1)$. Thus even fixing $U$, the operator on $(\Gamma^{13}W)^U$ depends on the choice of generator $u$ vs $u_{\exp}$ inside $U$ (the minimal degree at $\ell = 3$ where $c(1)$ already acts nontrivially on $(\Gamma^m W)^U$ is **$m = 3$**, where $\dim = 3$, weights are $\{0,1,2\}$, and $c(1) = \left(\begin{smallmatrix}1&0&0\\0&1&1\\0&0&1\end{smallmatrix}\right)$).

**Exact missing hypotheses:**
- To get **even the mod-$2$ parity involution** on $\operatorname{Hom}_{\mathsf{P}^0}(\mathcal{L}_{13}, \mathcal{Z}^0(\Gamma^{13}W))$ when $q \equiv 2 \pmod 3$: a Weil-equivariant upgrade of [BRR, Theorem 5.4] (a Frobenius-stable maximal ideal $\mathcal{J}$ in Propositions 3.1 and 5.8, plus fixing the Tate-twist normalization of $\mathcal{L}_{13}$ and identifying $\mathsf{m}^0$ with $u_{\exp}$ vs $u$ inside $U$).
- To get the **full $5$-way $\mathbb{Z}$-grading $\{0,2,5,6,8\}$** geometrically in characteristic $3$: finite-field Frobenius is provably insufficient; one needs a **mixed modular / $\mathbb{G}_m$-graded lift** of [BRR, Theorem 5.4] (analogous to Achar–Riche mixed modular perverse sheaves) upgrading $\Phi^0$ to an equivalence with $\mathrm{Rep}(\mathrm{Z}_{\mathrm{GL}_3}(u) \rtimes \mathbb{G}_m)$.

---

## 3. Characteristic $2$ example ($\ell = 2$, $m = 4$) where $\operatorname{ord}(u) = 4$ matters

All hypotheses of [BRR, Theorem 5.4] still hold for split $G = \mathrm{GL}_3$ at $\ell = 2$ ($p_{\mathrm{geom}} \neq 2$): $X^*(T)/\mathbb{Z}\mathfrak{R} \cong \mathbb{Z}$ is free, $X_*(T)/\mathbb{Z}\mathfrak{R}^\vee \cong \mathbb{Z}$ is $2$-torsion-free (so $\mathrm{Z}_{\mathrm{GL}_3}(u) = \mathbb{G}_m \times U$ is smooth by Lemma 2.1 and Proposition 2.2), and $\ell = 2 > 1$ (Figure 5.1). Since $3 \nmid 4$, $\chi_4$ is again not the restriction of a $1$-dimensional $\mathrm{GL}_3$-module and is realized by $\mathcal{L}_4 = \Pi^0_{\mathrm{Iw},\mathrm{Iw}}(\mathrm{IC}_{\omega^4}) \cong \mathcal{L}_1^{\star^0_{\mathrm{Iw}} 4}$.

In $\mathrm{GL}_3(\overline{\mathbb{F}}_2)$, $u = 1+N$ has **order $4$**: $u^2 = 1 + N^2 \neq 1$, $u^3 = 1 + N + N^2$, $u^4 = 1$, and therefore $\langle u\rangle = U(\mathbb{F}_2)$! At $m = 4$ ($\dim = 15$), exact replay (`checks/monodromy_gl3_satake.py`) yields:

| Module ($\dim = 15$) | Satake input | $\dim V^U$ (poly in $\mathbb{F}_2[A,B]$) | $\dim V^{U(\mathbb{F}_4)}$ | $\dim V^{U(\mathbb{F}_2)} = \dim V^u$ | $\dim V^{u^2}$ | Jordan blocks of $u$ |
|---|---|---:|---:|---:|---:|---|
| $\Gamma^4 W = \Delta(4,0,0)$ | $\mathcal{I}_!(4,0,0)$ | **3** | 3 | **5** | 9 | $(4,4,4,2,1)$ |
| $\operatorname{Sym}^4 W = \nabla(4,0,0)$ | $\mathcal{I}_*(4,0,0)$ | **1** | 2 | **5** | 9 | $(4,4,4,2,1)$ |

The basis of $(\Gamma^4 W)^U$ with formal $\tau(s)$-weights $\{0, 1, 2\}$ is:
$$E(4,0,0)\;(\text{wt }0),\qquad E(3,1,0)\;(\text{wt }1),\qquad E(3,0,1) + E(2,2,0)\;(\text{wt }2).$$

Here $\operatorname{ord}(u) = 4$ creates **two sharp characteristic-$2$ phenomena**:
1. **$\mathbb{F}_2$-points add zero information beyond $u$:** Because $\langle u\rangle = U(\mathbb{F}_2)$, testing all $\mathbb{F}_2$-points of $U$ gives the exact same $5$-dimensional space as testing $u$ alone (on both $\Gamma^4 W$ and $\operatorname{Sym}^4 W$), and $u$ genuinely has three Jordan blocks of size $4$ (so $\dim V^u = 5 < 9 = \dim V^{u^2}$). Even $U(\mathbb{F}_4)$ still fails on the control ($\dim (\operatorname{Sym}^4 W)^{U(\mathbb{F}_4)} = 2 \neq 1$).
2. **Frobenius for $q \equiv 3 \pmod 4$ is forced to be non-semisimple (unipotent):** For every odd $q$, $q = 1 \in \overline{\mathbb{F}}_2^\times$, so $\tau(q) = I_3$ is always trivial. Yet when $q \equiv 3 \pmod 4$, the tame Frobenius–monodromy relation is
   $$\operatorname{Frob}\cdot u\cdot \operatorname{Frob}^{-1} = u^q = u^{q^{-1}} = u^3 = 1 + N + N^2 \neq u.$$
   Unlike $\ell = 3$, there is no exponential $u_{\exp}$ in characteristic $2$: for **every** regular unipotent element $u' = 1 + A N + B N^2 \in U$ ($A \neq 0$), $(u')^3 = 1 + A N + (A^2 + B)N^2 \neq u'$, and **no semisimple element** of $\mathrm{GL}_3(\overline{\mathbb{F}}_2)$ conjugates $u'$ to $(u')^3$ (any $h \in \mathrm{GL}_3(\overline{\mathbb{F}}_2)$ with $h u h^{-1} = u^3$ lies in the unipotent-shifted coset $c(1)\mathrm{Z}_{\mathrm{GL}_3}(u)$ with $c(1) = I + E_{23}$). On $(\Gamma^4 W)^U$, $c(1)$ acts by
   $$c(1)\big|_{(\Gamma^4 W)^U} = \begin{pmatrix}1&0&0\\0&1&1\\0&0&1\end{pmatrix},$$
   sending $E(3,0,1)+E(2,2,0) \mapsto E(3,0,1)+E(2,2,0)+E(3,1,0)$: a **nontrivial unipotent $2\times 2$ Jordan block**. Thus even if a Weil upgrade of [BRR, Theorem 5.4] exists at $\ell = 2$, Frobenius over $\mathbb{F}_q$ ($q \equiv 3 \pmod 4$) cannot act by any torus $\tau(s)$ — it is forced to act non-semisimply on $\operatorname{Hom}_{\mathsf{P}^0}(\mathcal{L}_4, \mathcal{Z}^0(\Gamma^4 W))$ (while acting trivially on the $1$-dimensional $\operatorname{Sym}^4 W$ control).

---

## 4. Runnable exact check

```bash
python3 checks/monodromy_gl3_satake.py
```

Runs with standard-library Python 3 (no external packages) and independently asserts all dimensions, polynomial coefficient tests in $\mathbb{F}_\ell[A,B]$, finite-field point tests ($U(\mathbb{F}_3)$, $U(\mathbb{F}_9)$, $U(\mathbb{F}_2)$, $U(\mathbb{F}_4)$), cyclic Jordan block partitions, length-$0$ affine Weyl generator $\omega$, $3\times 3$ conjugation identities, and exact normalizer matrices on $(\Gamma^{13}W)^U$, $(\Gamma^3 W)^U$, and $(\Gamma^4 W)^U$.

---

## 5. Sources and theorem numbers

- **[BRR]** R. Bezrukavnikov, S. Riche, L. Rider, *Modular affine Hecke category and regular unipotent centralizer*, [arXiv:2005.05583](https://arxiv.org/pdf/2005.05583):
  - Lemma 2.1, Proposition 2.2 (smoothness and decomposition $\mathrm{Z}_{\mathbf{G}}(u) \cong \mathrm{Z}_{\mathbf{U}}(u)\times\mathrm{Z}(\mathbf{G})$);
  - Proposition 3.1, Remark 3.2(2) (subgroup reconstruction from a central functor; non-canonicity of $\mathcal{J}$);
  - Theorem 4.1 (modular geometric Satake), Theorems 4.2–4.3 (Gaitsgory central functor), Proposition 4.4 & eq. (4.3) (monodromy $\mathsf{m}_{\mathcal{A}} = \mathfrak{M}_{\mathsf{Z}(\mathcal{A})}^{-1}$), §4.4 & eq. (4.4) (Iwahori–Matsumoto length formula and $\Omega$);
  - Lemma 5.1, Proposition 5.2, Lemma 5.3, **Theorem 5.4**, Remark 5.5, **Figure 5.1**, Lemma 5.6, Proposition 5.8, Remark 5.9 (regular quotient and main equivalence);
  - Theorem 6.1, Proposition 6.2 (regularity of $\mathsf{u}$); Corollary 9.3, Proposition 9.4 (full essential image $\widetilde{\mathsf{P}}^0_{\mathrm{Iw},\mathrm{Iw}} = \mathsf{P}^0_{\mathrm{Iw},\mathrm{Iw}}$ and $H = \mathrm{Z}_{G^\vee_{\mathbb{k}}}(\mathsf{u})$).
- **[MV07]** I. Mirković, K. Vilonen, *Geometric Langlands duality and representations of algebraic groups over commutative rings*, Ann. of Math. **166** (2007), [arXiv:math/0401222](https://arxiv.org/abs/math/0401222), Prop. 13.1 ($\mathcal{I}_!(\mu) \leftrightarrow \Delta(\mu)$, $\mathcal{I}_*(\mu) \leftrightarrow \nabla(\mu)$).
- **[BR18]** P. Baumann, S. Riche, *Notes on the geometric Satake equivalence*, [arXiv:1703.07288](https://arxiv.org/abs/1703.07288), §1.13 (standard/costandard Satake sheaves).
- **[Zhu]** X. Zhu, *An introduction to affine Grassmannians and the geometric Satake equivalence*, [arXiv:1603.05593](https://arxiv.org/abs/1603.05593), §5.5–5.6 (Weil Satake over $\mathbb{F}_q$ and pure Tate-twist normalization $\mathrm{IC}_\mu^{\mathrm{norm}} = \mathrm{IC}_\mu(\langle\mu,\rho\rangle)$).
- **Repo baseline:** `paper/modular-gl3-monodromy.md` (commit `980c9b3`, kept untouched).

---

## 6. What is still open

1. **Weil-equivariant upgrade of BRR Theorem 5.4 in positive coefficient characteristic $\ell$.** Whether there exists a Frobenius-compatible fiber functor (a Frobenius-stable maximal ideal $\mathcal{J}$ in [BRR, Propositions 3.1 and 5.8]) realizing the finite-field Weil action on $\mathsf{P}^{0,\mathrm{Weil}}_{\mathrm{Iw},\mathrm{Iw}}$ as an explicit automorphism of $\mathrm{Z}_{G^\vee_{\mathbb{k}}}(\mathsf{u})$ — in particular, whether actual Frobenius over $\mathbb{F}_q$ realizes $h_0$ at $\ell = 3, q \equiv 2 \pmod 3$ and the unipotent Jordan block $c(1)$ at $\ell = 2, q \equiv 3 \pmod 4$.
2. **Mixed modular / $\mathbb{G}_m$-graded lift of BRR Theorem 5.4.** Because finite-field Frobenius collapses mod $\ell$ to $\mathbb{F}_\ell^\times$, recovering the full $\mathbb{Z}$-grading $\{0,2,5,6,8\}$ (at $\ell=3, m=13$) or $\{0,1,2\}$ (at $\ell=2, m=4$) geometrically on the affine flag side requires upgrading [BRR, Theorem 5.4] to a graded / mixed modular equivalence $\mathsf{P}^{0,\mathrm{mix}}_{\mathrm{Iw},\mathrm{Iw}} \simeq \mathrm{Rep}(\mathrm{Z}_{\mathrm{GL}_3}(\mathsf{u})\rtimes\mathbb{G}_m)$ (compatible with the Achar–Riche mixed modular framework).
3. **Direct sheaf-side computation of Frobenius on $\operatorname{Hom}_{\mathsf{P}^0_{\mathrm{Iw},\mathrm{Iw}}}(\mathcal{L}_m, \mathcal{Z}^0(\Gamma^m W))$.** Independently of a full Weil upgrade of Theorem 5.4, one could test Frobenius directly on the Iwahori–Whittaker presentation $\operatorname{Hom}_{\mathsf{P}_{\mathrm{IW},\mathrm{Iw}}}(\Delta^{\mathrm{IW}}_{\omega^m}, \mathcal{Z}^{\mathrm{IW}}(\Gamma^m W))$ (via [BRR, Corollary 9.2 and Lemma 7.6], extended to non-tilting Weyl modules $\Gamma^m W$) to check whether the predicted parity splitting at $\ell = 3, q \equiv 2 \pmod 3$ and unipotent Jordan block at $\ell = 2, q \equiv 3 \pmod 4$ appear directly in étale cohomology.
4. **Higher rank ($\mathrm{GL}_n$, $n \ge 4$).** Extending both the modular centralizer invariant formula (being worked on separately for $\mathrm{GL}_4$) and the corresponding BRR Theorem 5.4 / normalizer-obstruction analysis to $n \ge 4$ (note Figure 5.1 still gives $\ell > 1$ for all $\mathbf{A}_{n-1}$, while $U_{B^\vee}/U$ grows in dimension and non-abelianity).
