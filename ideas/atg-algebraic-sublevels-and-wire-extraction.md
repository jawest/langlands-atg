# ATG frontier: algebraic sublevels and diagonal-wire extraction

Exploratory notes, 27 December 2026. The arguments below are at paper level and need independent review. No priority or Lean-verification claim. They do not change the published Sym² interval. See the [public symmetric-powers note](../paper/Symmetric-powers-ATG.md) and the [consolidated review manuscript](https://github.com/jawest/langlands-atg/blob/e4c6ed2cdd55b894f0e6ccd8dc120ae7cac9c78f/paper/addition-equivariant-atg.pdf). We work with the flat axioms of [Eto, Definition 3.1 and Theorem 3.5](https://arxiv.org/abs/2612.39031), not just modular flats.

## 1. Full addition optimization is governed by algebraic sublevel sets

Fix any positive-width placement, any flat $F$, and any nonzero finite-dimensional rational subspace $E$ of placed tensors in a fixed format. Let $w$ be mean width, $f([T])=F(T)$ on $\mathbb P(E)(\mathbb Q)$, and $S_t=\{[T]: f([T])\le t\}$.

**Algebraic sublevel principle.** Each $S_t$ is Zariski closed in the space of rational points. More strongly, if a rational point $P$ lies in the Zariski closure of a set of rational points $S$, then $f(P)\le \sup_{Q\in S}f(Q)$.

**Proof.** For every $n$, the $n$th Veronese tensor $P^{\otimes n}$ is in the rational linear span of the $Q^{\otimes n}$ with $Q\in S$: otherwise a linear separator is a rational homogeneous degree-$n$ polynomial vanishing on $S$ but not on $P$. At most $\binom{n+\dim E-1}{\dim E-1}$ points are needed. Use the triangle inequality for the spectral point $R=\exp(F/w)$ (with $R(0)=0$), together with scalar invariance and the product law. Dividing the resulting log inequality by $n$ makes the logarithm of this polynomial overhead disappear. This uses neither real-topology continuity in the tensor coefficients nor compactness of rational projective space. It strengthens finite-degree curve confinement: the actual sublevel set, not merely a containing curve, is closed.

**Consequences.** Noetherianity applied to the nested $S_{t+1/n}$ gives an $\epsilon>0$ with $S_{t+\epsilon}=S_t$, for every $t$ and every fixed $F$. In particular:
- Every nonempty subset of rational directions has a direction of minimum cost. Apply the same argument to the relative topology on that subset.
- The exact minimum set is separated from all higher costs by a positive gap for that flat. It need not be finite. This argument does not give a gap independent of $F$.
- On a rational projective line, every sublevel strictly below the line supremum is finite. Supremum attainment is not implied.

**Secant formulation.** Write $\Sigma_k(S)$ for the Zariski closure of the union of the rational linear spans of at most $k$ points of $S$. Put $M_k(t)=\sup\{f(P):P\in\Sigma_k(S_t)(\mathbb Q)\}$ for nonempty $S_t$. The optimal loss for a sum of at most $k$ nonzero terms is exactly
$$
C^{\le k}(E,F)=\max_{t\in[\min f,\sup f]}(M_k(t)-t).
$$
Before closure, this follows just by allowing rational representatives with arbitrary nonzero scalars. Closure cannot increase the supremum by the algebraic sublevel principle. For the maximum in $t$, take a sequence of near-optimal thresholds tending to $t_*$ in the stated real interval. From below, use monotonicity of $M_k$; from above, use $S_{t_*+\epsilon}=S_{t_*}$. If $\Delta=\sup f-\min f$, then full-range saturation is equivalent to $M_k(\min f)=\sup f$. This is an unconditional exact-minimum reduction, without an assumption about a finite number of minimizers.

For Sym² let $H,J$ be the edge pairings, $D$ the diagonal pairing, $L=2\sqrt2\log3$, $M=4\log3$, and $\Delta=M-L$. The minimum set cannot contain the entire edge line, since $F(H-J)>L$. If it contains infinitely many off-edge points, secants through $H$ or $J$ fill a Zariski-dense set, so $C_2(F)=\Delta$. Otherwise the minimum set is finite, and upper-endpoint saturation is now a finite-pair question about exact minimizers and their line suprema. In higher symmetric powers one can replace the plane argument by the geometry of the secants of the minimum set. Classifying that set is the substantive remaining problem.

### A way to move the lower endpoint without finding a numerical margin

Put $c_0=M-w\log4=0.47341658\ldots$. For any off-edge $T$, its line with $D$ meets the edge line at $P$, and $F(P)\le L+C_2$. Consequently
$$
C_2(F)\ \ge\ \min\{\Delta/2,\ M-F(T)\}.
$$
In particular, at equality $C_2=c_0$, *every* off-edge tensor must cost at least $w\log4$, while *every* edge tensor must cost at most $L+c_0=3.58076137\ldots$. The public mixed tensor $xy$ would have to achieve its entire four-wire preparation cost $w\log4$.

If the class of flats is nonempty, it is compact in the product topology of its value assignments: put each coordinate in its central-preparation interval, and impose the axioms as closed conditions. The map $F\mapsto C_2(F)$ is lower semicontinuous, a supremum of continuous expressions for fixed pairs. Thus it attains its *minimum* over flats. Ruling out exact equality with $c_0$ for every flat would force a uniform improvement even with no explicit numerical margin. It is enough to show, for each flat, a strict violation of either of the two necessary inequalities above. The witness may depend on the flat. This compactness argument gives no analogous attainment of a universal maximum.

## 2. Algebraic local restrictions are sufficient for rational ATG bounds

**Scalar-descent lemma.** Let $S,T$ be rational tensors on the same placed sites. If $S$ is a local restriction of $T$ over a finite extension $K/\mathbb Q$, then $F(S)\le F(T)$ for every preflat. The same holds for an exact local restriction over $\mathbb C$.

To see this, choose a rational basis $(e_i)$ of $K$ and a rational functional $\lambda:K\to\mathbb Q$ with $\lambda(1)=1$. At the same sites prepare one fixed rational tensor with entries $\lambda(e_{i_1}\cdots e_{i_k})$, where $k$ is the number of sites. Expand each local map on $n$ copies, formed over $K$, in this basis. Contracting their basis indices against the fixed rational tensor implements entrywise $\lambda$ of the entire $K$-restriction, not $\lambda$ separately on each copy. The result is exactly $S^{\otimes n}$ because $S$ is rational. The one fixed preparation cost divided by $n$ tends to zero. A complex solution of the polynomial equations defining an exact restriction between rational tensors has an algebraic solution, so a finite extension suffices. The lemma is characteristic-zero scalar descent; it does not turn a modular reduction into an all-flat certificate.

This permits complex or algebraic searches for exact certificates, without requiring rational coefficients on the first pass. Rational degenerations can already be handled by the usual interpolation; for an algebraic polynomial degeneration of finite degree the same descent and interpolation argument applies. It does not identify coefficients in different arbitrary ATG orbits or grant continuity in those coefficients.

## 3. Exact product-slice ranks, and a two-copy obstruction

Let $T=uI+vs$ on two $d$-dimensional factors with $uv\ne0$, in the usual four-leg presentation. Both diagonals are opposite matching $12$ and $34$. All statements in this section are about exact restrictions in characteristic zero. Impossibility over an algebraic closure rules out rational certificates too.

**Sharp slice bound.** In $T^{\otimes n}$, fix a nonzero product covector at site 1 (product across the $n$ copies) and allow an arbitrary covector at site 2. The largest matrix rank on $34$ is
$$
R_{n,d}=\sum_{j=0}^n\binom nj(d-1)^{\min(j,n-j)}.
$$
For $d>2$ this has exponential rate $2\sqrt{d-1}<d$. This quantifies the earlier qualitative singular-slice obstruction for the edge pencil.

**Proof.** Simultaneous changes of basis for the paired input and output in each copy reduce the first covector to the word $1^n$. A row and column at Hamming weights $j,k$ away from $1^n$ can meet only if their changed coordinate sets are disjoint; in particular $j+k\le n$. Rows of weight at most $\lfloor(n-1)/2\rfloor$ together with columns of weight at most $\lfloor n/2\rfloor$ cover all nonzero entries. Their combined counts give the bound. For equality choose the second covector supported on words having no $1$. Only complementary changed sets survive, so the corresponding blocks are scalar multiples of ordinary rectangular flattenings of the same $(d-1)$-alphabet word array. Each flattening can attain full rank, and finitely many such open conditions are jointly satisfied by a generic array over $\mathbb Q$. Its ranks add to the stated expression. The central binomial term gives the rate; the other terms are bounded by a geometric tail relative to it for fixed $d>2$.

In an extraction of two diagonal wires with dimensions $a,b$, if the $a$-dimensional first dual subspace contains a product covector then $b\le R_{n,d}$. A projective dimension count guarantees that intersection if $a\ge d^n-n(d-1)$. The same statement holds with the two diagonal pairs reversed. This is not an obstruction to subexponential losses on both legs at unbounded copy count.

### Two copies of the entire qutrit edge pencil

For $d=3,n=2$ we have $R_{2,3}=6$. In fact **two diagonal wires extracted from any $(uI+vs)^{\otimes2}$ with $uv\ne0$ have $ab\le32$**. Here is the argument to audit.

1. If both wire sizes are at least 5, both are at most 6 by the product intersection test (the product vectors form the Segre $\mathbb P^2\times\mathbb P^2$ in $\mathbb P^8$).
2. The $6,6$ case is impossible. Let $A,B$ be the two 6-dimensional input dual subspaces for the first wire. Fix a product $a_1\otimes a_2\in A$ and normalize it to $1^2$. For a second covector $b'$, only its block $B_{\rm high}$ on the two non-1 letters in both copies contributes to the output block of weights $1,1$. There it contributes two complementary $2$-by-$2$ blocks, each of rank $\mathrm{rank}(B_{\rm high})$, up to nonzero scalars. All other nonzero blocks lie in the row or column of weight zero. To obtain projected rank 6 for some $b'$, the weight-$1,1$ block must have rank 4. The unprojected row and column spaces then contain the full weight-$\le1$ subspaces: the weight-2 block contributes one direction on each side through the weight-zero coordinate, and the weight-1 block is invertible. The output projections must be injective on those row and column spaces. Quotient on each side by the projected weight-zero line; only the middle blocks remain, with the four weight-one directions still independent. Thus if the projected output is zero, $B_{\rm high}=0$. The rank-one bilinear form of the first target wire now forces $B$ to contain
$$
K_a=(a_1\otimes \mathbb C^3)+(\mathbb C^3\otimes a_2)
$$
of dimension 5, because its intersection with the kernel in $B$ is the whole 5-dimensional kernel of the target linear functional. But $\mathbb P(A)$ meets the product Segre in dimension at least one. For two distinct product points $a,a'$, $K_a+K_{a'}$ has dimension at least 7 (take annihilators, each a tensor product of two hyperplanes). Contradiction.
3. If one wire has dimension 9, assume it is the output wire. For $u\ne\pm v$, the tensor operator across $12|34$ is invertible, so no nonzero pair of first covectors can yield zero. Thus $a\le1$. For $u=v$, coordinatewise symmetrization is multiplication of multihomogeneous polynomials in a domain, also giving $a\le1$. For $u=-v$, identify each $\bigwedge^2\mathbb C^3$ with the dual using the volume form. The first-pair contraction is the polarized cofactor map $C(A,B)$ on $3$-by-$3$ input matrices. Its coefficient matrix $C$ induces output rank $4,6,9$ when $\mathrm{rank}(C)=1,2,3$, respectively: reduce $C$ to a diagonal of ones and evaluate the sum of the corresponding skew basis matrices tensored with themselves. Rank 9 therefore requires $C$ invertible. A rank-one $A$ cannot produce invertible $C$; for $A=\mathrm{diag}(1,0,0)$ the image has only the complementary $2$-by-$2$ block. An invertible $A$ makes $B\mapsto C(A,B)$ invertible (at the identity the derivative is $\mathrm{tr}(B)I-B^{\mathsf T}$), incompatible with the off-diagonal orthogonality if $a>1$. Thus every nonzero matrix in the first $a$-dimensional subspace has constant rank 2. Such a subspace has dimension at most 3: over its projective space use the rank-two bundle map $\mathcal O(-1)^3\to\mathcal O^3$ with kernel and cokernel line bundles $\mathcal O(-p),\mathcal O(q)$. The Chern identity $(1-h)^3(1+qh)=1-ph$ forces $q=1$ in degree 2 and then is impossible in degree 3 if the projective dimension is at least 3.
4. If one wire is at most 4 and the other is at most 8, the product is at most 32. The preceding cases have product at most 30 or 27.

Small matrix checks: for $n=1,2,3$, the slice ranks $2,6,14$ occur for the alternating and a generic mixed coefficient. The three polarized-cofactor output ranks above were also checked on their diagonal representatives. These checks do not replace the two-copy argument.

A two-copy witness made *only* of two diagonal wires needs $ab\ge36$ to improve the **full** $C_2$ lower bound via the edge pencil: it would give $F(T)\ge\log(ab)$, which must exceed $L+c_0$. Thus that target is excluded. This does **not** give $F(T)\le\log32$ and is not a bound on asymptotic extraction, catalysts, degenerations, block sums, or the actual edge cost.

## 4. Next bets, in order

1. **Use algebraic sublevels to attack the whole Sym² upper endpoint.** The target is to classify the minimum locus, then decide which of its secants touch maximal cost. First falsifier: find a third exact minimizer off the edge line or prove a uniform positive off-edge gap. An upper bound on the edge line alone cannot settle the full problem unless the low off-edge locus is controlled.
2. **Break the exact lower-endpoint obstruction.** Either give a new edge witness costing strictly more than $3.58076137\ldots$, or prepare any off-edge direction for less than $2\sqrt2\log 4$. For the second route, $xy$ has single-leg ranks 3 and opposite-edge ranks 4. A central star plus perimeter network with edge capacities $\log(4/3)$ from center to each venue and $\log(3/2)$ on each perimeter edge meets those cut constraints (also the diagonal-cut rank 6) at cost $4\log(4/3)+4\sqrt2\log(3/2)<2\sqrt2\log4$. Cut feasibility is not a construction. The bet is an asymptotic encoding via the local symmetric multiplication maps, or a spectral obstruction explaining why this hybrid saving is impossible.
3. **Skip unrestricted two-copy exact two-wire searches.** For three copies, ask whether the product of the two extracted diagonal dimensions can be at least 216 (the threshold to improve the full lower bound). Look at entangled subspaces without product covectors and use the scalar-descent lemma, or change target to independent flagged blocks. Count all remaining blocks and auxiliary costs. The known slice formula is a fast reject, not a substitute for verification.
4. **For Satake, test a charged rather than free recoupling.** The placement cannot be dropped while keeping all wire costs: a permutation of the same two pairings can move them from the edges to the diagonals, changing their value by $(4-2\sqrt2)\log d$. Same-site composition is allowed by the flat laws; connecting separate sites can be done by a wire of explicit cost. Use the two trivalent maps through the alternating $W_2$ constituent of $W_2\otimes W_2$ (their composite is the projector $(I-s)/2$) as the first genuine Clebsch–Gordan test. Ask for a coherent comparison between this factorization and an alternate channel, with a stated transport charge, not an unplaced intrinsic filtration by assumption.
