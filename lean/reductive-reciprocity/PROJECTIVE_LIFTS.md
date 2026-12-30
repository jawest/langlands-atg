# From simultaneous linear lifts to the kernel bound

## Fixed-domain proposition

Let $p$ be an odd prime, $r\ge1$, $V=\mathbf F_p^{2r}$, $n=p^r$ and
$P=V\rtimes\langle t\rangle$ with $t^2=1$ and $txt^{-1}=-x$ in additive notation on $V$. Fix an algebraically closed field $K$ of characteristic zero, a primitive $p$-th root $\zeta\in K^\times$ and the injective homomorphism $\epsilon(a)=\zeta^a$ from the additive group of $\mathbf F_p$ to $K^\times$. Write $\mathcal A$ for all nondegenerate alternating forms on the **fixed** $V$.

For each $B\in\mathcal A$ take a projective representation
$\rho_B:P\to\mathrm{PGL}_n(K)$ with translation representatives satisfying
$$
X_xX_y=\epsilon(B(x,y))X_yX_x .
\tag{1}
$$
The projective quotient used here is $\mathrm{GL}_n(K)/K^\times$. The commutator convention throughout is $[a,b]=aba^{-1}b^{-1}$. Equation (1) is precisely the downstairs commutator label in the fixed-domain classification. It suffices to have one choice of representatives per pair. With the Schrödinger convention $X_{u,v}e_j=\zeta^{-u\cdot v/2-v\cdot j}e_{u+j}$, the multiplier in $X_{u,v}X_{a,b}$ relative to $X_{u+a,v+b}$ is $\zeta^{(u\cdot b-v\cdot a)/2}$, so (1) has the positive sign for $B((u,v),(a,b))=u\cdot b-v\cdot a$.

Let $q:T\twoheadrightarrow P$ be one surjection with finite kernel $N$. Assume each $\rho_B\circ q$ admits a **linear** lift up to target conjugacy. Thus there are homomorphisms $R_B:T\to\mathrm{GL}_n(K)$ and elements $u_B\in\mathrm{PGL}_n(K)$ with
$$
[R_B(s)]=u_B\,\rho_B(qs)\,u_B^{-1}\qquad(s\in T).
\tag{2}
$$
The conjugator may depend on $B$ and is constant in $s$. The map $q$ is common to every $B$. There is no precomposition by a separate domain automorphism for each form.

**Conclusion.** Each $R_B|_N$ is given by a unique $T$-invariant character $\chi_B:N\to K^\times$. For any lifts $\tilde x,\tilde y\in T$ of $x,y\in V$,
$$
\chi_B([\tilde x,\tilde y])=\epsilon(B(x,y))
\quad\text{for all }B,\qquad
|N|\ \ge\ p^{\binom{2r}{2}} .
\tag{3}
$$
No centrality or commutativity assumption on $N$ is needed.

## Proof

### Centralizers

For $x\ne0$, choose $y$ with $B(x,y)\ne0$. Equation (1) and invariance of trace under conjugation force $\operatorname{tr} X_x=0$. The representatives $X_x$ satisfy
$$
\operatorname{tr}(X_xX_y^{-1})=n\,\mathbf1_{x=y}.
$$
Indeed the product represents $x-y$, and the scalar $n$ is nonzero. The $n^2$ representatives therefore form a basis of the matrix algebra. Any common invariant subspace is invariant under every endomorphism, so the representation by these matrices is absolutely irreducible. Its linear commutant consists of scalars by Schur's lemma, equivalently by the center of the matrix algebra. The Lean proof uses the latter argument and the prior trace expansion.

The **projective** centralizer of $\rho_B(V)$ equals $\rho_B(V)$. To see the reverse inclusion, choose a matrix $U$ representing an element of that centralizer. Trace-dual expansion gives some $i$ with $\operatorname{tr}(UX_i^{-1})\ne0$. Put $D=UX_i^{-1}$. Every $X_j$ conjugates $D$ to a scalar multiple of itself. Its nonzero trace forces that scalar to be one. The linear commutant argument gives $D$ scalar, so $[U]=[X_i]$. The same trace identity gives injectivity of $x\mapsto[X_x]$. Commutation with the image of $t$ further gives $i=-i$, hence $i=0$. Thus the projective centralizer of $\rho_B(P)$ is trivial.

### Extracting the characters

For $s\in N$, (2) gives $[R_B(s)]=1$. By definition of the projective quotient,
$R_B(s)=\chi_B(s)I$ for a unique $\chi_B(s)\in K^\times$. Since $R_B$ is a homomorphism, uniqueness yields $\chi_B(1)=1$ and $\chi_B(ss')=\chi_B(s)\chi_B(s')$. Conjugation by $R_B(a)$ fixes scalar matrices, so $\chi_B(asa^{-1})=\chi_B(s)$ for all $a\in T$.

This step follows directly from (2). Irreducibility by itself would not show that a noncentral kernel acts by scalars. In particular neither the triviality of the projective centralizer nor the claim $N\subseteq Z(T)$ is used in the lower-bound deduction.

### Simultaneous commutators

Translations commute in $P$, so $c=[\tilde x,\tilde y]\in N$. Lift $u_B$ to any $U_B\in\mathrm{GL}_n(K)$. By (2) the two matrices $R_B(\tilde x),R_B(\tilde y)$ are scalar multiples of $U_BX_xU_B^{-1},U_BX_yU_B^{-1}$. Scalars cancel from the commutator, and conjugation fixes the scalar on the right of (1). Consequently
$$
\chi_B(c)I=R_B(c)
=[R_B(\tilde x),R_B(\tilde y)]
=U_B[X_x,X_y]U_B^{-1}=\epsilon(B(x,y))I .
$$
The element $c$ can depend on the two chosen lifts but it is the same witness for every $B$. Its character values are independent of those choices. The characters themselves can depend on the chosen $R_B$. There is no requirement that their entire images be contained in $\mu_p$.

### Lower bound

Choose lifts of a fixed ordered basis $e_i$ once and put $c_{ij}=[\tilde e_i,\tilde e_j]$ for $i<j$. For $z=(z_{ij})\in\mathbf F_p^{\binom{2r}{2}}$ form any fixed-order product of $c_{ij}^{\widehat z_{ij}}$ using nonnegative integer representatives. The character indexed by $B$ evaluates this product to
$$
\epsilon\left(\sum_{i<j}z_{ij}B(e_i,e_j)\right).
$$
The preceding `AlternatingSpan` module proves that these simultaneous evaluations separate the arrays. Indeed each increasing coordinate two-form is the difference of two nondegenerate forms. Distinct arrays yield distinct elements of $N$, proving (3). The argument concerns a set injection, with no claim that this choice of product is a group homomorphism.

## Formal status

Import `ReductiveReciprocity.ProjectiveLifts`. The namespace is `ReductiveReciprocity.PrimePower.Lifting`.

| Lean declaration | Content |
|---|---|
| `Lifts`, `HasForm`, `ScalarPair`, `Weyl` | (2), the downstairs translation label and ordered matrix relation (1) |
| `trace_commutant`, `projective_centralizer`, `full_centralizer` | Linear, translation-projective and inversion-extension centralizers |
| `trace_of_form`, `orthogonal_of_form` | Trace hypotheses deduced from the downstairs label |
| `kernel_character`, `character_invariant` | Unique scalar character for a given lift and its conjugation invariance |
| `weyl_iff_commutator`, `weyl_representatives`, `weyl_conjugate`, `lift_pair` | Sign, representative and conjugacy checks |
| `commutator_value`, `extract_characters` | Character comparison for any lifts and common simultaneous witnesses |
| `simultaneous_lower_bound` | Actual simultaneous linear lifts imply (3) by `Alternating.kernel_lower_bound` |

The main Lean theorem is slightly more general. It takes a finite-dimensional translation space over `ZMod p` with dimension $2r$, its homomorphism to an arbitrary group $P$, a nonempty finite matrix index type, a field with the stated injective phase, the given projective family with `HasForm`, and the surjection with finite kernel and (2). It does not need inversion, matrix dimension, or algebraic closure for the bound. `full_centralizer` additionally uses the inverting element, the equality of translation cardinality with squared matrix size and a matrix size nonzero in $K$. The degree-nine specializations check the bound $729$ and the trivial full projective centralizer.

**The interface to the previous lower bound is closed.** Neither the kernel characters nor the common commutator witnesses are assumptions of `simultaneous_lower_bound`. The existence and classification of the projective family with the given labels, the construction of a simultaneous extension attaining equality, and the arithmetic and automorphic applications are separate from this formalization.

## Replay

The fourth patch adds four files under `lean/reductive-reciprocity` and leaves the previous three modules unchanged. Apply it after the trace, alternating-cardinality and alternating-span patches. The cumulative ZIP already contains all sources and patches. Earlier scope notes predate this extension.

From the extracted ZIP root, with Python 3.9+, Git and prepared dependency caches, run

```bash
sha256sum -c SHA256SUMS
python3 -B lean/reductive-reciprocity/replay_projective_lifts.py \
  --project /absolute/path/to/prepared/lean/reductive-reciprocity \
  --lean /absolute/path/to/lean-4.19.0-linux/bin/lean
```

The replay checks Lean 4.19.0 at `6caaee842e94`, Mathlib `c44e0c8ee63ca166450922a373c7409c5d26b00b`, all manifest package heads and the three earlier module hashes. It recompiles the four modules in a temporary directory and separately imports the last module for four tests and `#print axioms` on its 22 named declarations. The only allowed dependencies are `propext`, `Classical.choice` and `Quot.sound`. No package build, download, raised limits or `gln` import is needed.
