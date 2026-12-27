# Langlands with arithmetic tensor geometry

**Research shortlist · 27 December 2026**  
Numbers refer to *One hundred problems and constructions*. This is a proposed programme. The calculation below is a deduction from existing results. I have not established priority for it or for the proposed questions.

## Where the two subjects actually meet

| Priority | Ideas | Mathematical question | First useful result |
|---|---|---|---|
| 1 | #34 + #5 | What does a placed-tensor functional see in the integral symmetric and alternating maps of geometric Satake? | The calculation below gives the exact loss under addition for tensor powers of the standard representation. Next compute it for the irreducible symmetric square. |
| 2 | #29 + #79 + #73 | How does the arithmetic tensor estimate for Frobenius sums depend on the representation? | Give an explicit bound for the loss as highest weight grows, tracking ramification and the number of derivatives required of the smoothing function. |
| 3 | #33 + #99 | Can a cost be assigned consistently to compositions of Hecke correspondences? | Prove a contraction inequality for a fixed placement that is compatible with two ways of decomposing the same map. |
| 4 | #22 + #54 | Can relative positions of lattices in the Bruhat–Tits tree supply an intrinsic local geometry for ATG? | Test the direct-sum axiom on a tripod and check equivariance under a simultaneous change of lattice coordinates. |
| 5 | #7 + #87 | What happens to adelic comparison under the operations on parameters that occur in base change and induction? | Compare the normalised local losses of a tensor and its conjugate product at split and inert primes of a quadratic extension. Keep the metrics and denominators explicit. |
| 6 | #10 + #14 | Can a tensor comparison furnish the missing lower bound on a prime-side Gram matrix beyond algebraic automorphic forms? | For one non-dihedral Maass form, specify the algebraic tensor carrying the prime coefficients or isolate why the construction fails. Positive semidefiniteness alone is insufficient. |

**My choice.** Start with #34 and #5, then #33. A calculation below explains why. An ordinary linear filtration fails already for the standard representation. At its second tensor power the loss under addition reaches the largest value allowed by the ATG axioms. This singles out the irreducible symmetric square as the next test. If the aim is to extend an existing number-theoretic argument, start with #29 instead.

## The first experiment in integral geometric Satake

Take the geometric Satake category for $G=\mathrm{PGL}_2$, with dual group $\mathrm{SL}_2$. Let $V=\mathbb Z^2$ be the standard representation and $s(x\otimes y)=y\otimes x$. Opposite vertices $a,a'$ of a square are inputs and $b,b'$ are outputs. Use the normalisation of [Eto, §7](https://arxiv.org/pdf/2612.39031), with diagonals of length 2.

A flat $F$ is a rule assigning a cost to a tensor whose factors sit at specified points in the plane. A shared index with $d$ possible values at two points costs their distance times $\log d$. A modular flat also obeys an arithmetic comparison axiom. Here “modular” refers to this extra axiom, independently of the theory of modular forms.

Grouping the inputs and outputs identifies the two edge-pair tensors with $I$ and $s$. Indeed, their matrix entries in the standard basis are $\delta_{ik}\delta_{jl}$ and $\delta_{il}\delta_{jk}$. Thus Eto’s $W_2$ is the operator $I+s$. Grouping indices here only describes the tensor. Its four legs stay at four distinct sites when evaluating the cost.

Over $\mathbb Q$, $(I+s)/2$ and $(I-s)/2$ project onto $\operatorname{Sym}^2 V$ and $\bigwedge^2 V$ after extension of scalars. Over $\mathbb Z$, neither projector is integral. The integral maps $I+s$ and $I-s$ agree modulo 2. The alternating operator equals the tensor product of two determinant pairings across the diagonals, up to invertible changes of bases on individual legs.

| Tensor | Operator rank over $\mathbb Q$ | ATG value on this square |
|---|---:|---|
| $I$ or $s$ | 4 | $2\sqrt{2}\log 2$ from the two edge lengths |
| $I-s$ | 1 | $4\log 2$ from the two diagonals |
| $I+s$ | 3 | $4\log 2$ for modular flats. Eto gives the interval $[2\sqrt{2}\log 2,4\log 2]$ for general flats. |

This is already a warning about which invariants to use. Reducing operator rank can raise the geometric cost. Moreover the geometric functional is invariant under nonzero rational rescaling, so it cannot by itself measure the denominator of an integral projector.

### The whole space of equivariant maps

Consider $T_{u,v}=uI+vs$ for coprime integers $u,v$. This family contains every integral equivariant endomorphism of $V^{\otimes 2}$ up to an overall integer factor. Over $\mathbb Q$ this follows from the multiplicity-free symmetric and alternating decomposition. Applying the map to $e_1\otimes e_2$ shows that both coefficients of any integral map must be integral.

### A sharp obstruction to an ordinary filtration

Here is a deduction from [Eto, Definition 3.1, Theorem 3.4 and §7.2–7.5](https://arxiv.org/pdf/2612.39031). It applies even without modularity. Write $E=\operatorname{End}_{\mathrm{SL}_2}(V^{\otimes 2})$ and evaluate each element as a tensor at the same four vertices. For a flat $F$, let $C_1(F)$ be the least constant such that

$$
F(A+B)\le \max\{F(A),F(B)\}+C_1(F)
\quad (A,B,A+B\ne 0,\ A,B\in E).
$$

**Claim.** For every flat, $C_1(F)=(4-2\sqrt{2})\log 2$. In particular there is no increasing filtration of $E$ by additive subgroups whose sublevel sets give these costs exactly.

**Lower bound.** Take $A=I$ and $B=-s$. Both have cost $2\sqrt{2}\log 2$, whereas their sum has cost $4\log 2$. Even taking the additive span of the low-cost maps loses all the distinction here, since $I$ and $s$ generate $E$.

**Upper bound.** Moving all four binary legs to the centre costs at most $4\log 2$ and leaves a tensor of value zero. By the moving-legs inequality in the reverse direction, this bounds every value from above. It remains to bound every nonzero value on $E$ from below by $2\sqrt{2}\log 2$.

With indices $i,j$ at the inputs and $k,l$ at the outputs, flatten $T_{u,v}$ along each partition into two opposite edges. In the first flattening, rows are $(i,k)$ and columns are $(j,l)$. The matrix is $u d d^t+vP$, where $d=e_1\otimes e_1+e_2\otimes e_2$ and $P$ swaps the factors. Since $Pd=d$ and $d^td=2$, the determinants for the two choices of edges are

$$
-v^3(v+2u)\qquad\text{and}\qquad -u^3(u+2v).
$$

They cannot both vanish over $\mathbb Q$ unless $u=v=0$. For an invertible flattening, move the column edge to a common point $c$ far away in its outward normal direction. An invertible change on the merged leg identifies the resulting tensor with two binary wires from the row edge to $c$. Subtract the cost of the move. As $c$ recedes, each of the two distance differences tends to the edge separation $\sqrt{2}$. This is the two-point argument of Remark 7.14. The lower bound follows, proving the claim.

### The sharp constant jumps at the second tensor power

Replace $V$ on each of the four legs by $V^{\otimes n}$ and define $C_n(F)$ by the same rule on the full equivariant endomorphism space of $(V^{\otimes n})^{\otimes 2}$. Now the exact answer is

$$
C_n(F)=2\sqrt{2}\log 2\qquad (n\ge 2).
$$

**Upper bound.** The sum axiom bounds the loss by the cost of a binary label shared at all four sites. By the mean-width law this is $w\log 2$, where $w=2\sqrt{2}$ is the half-perimeter.

**Witness at $n=2$.** Write $W=V^{\otimes 2}$. On one copy of $W$ take $P=I+s$ and $Q=I-s$, both integral. On two copies of $W$ use

$$
A=P\otimes Q,\qquad B=Q\otimes P.
$$

Here the first copy travels from $a$ to $b$ and the second from $a'$ to $b'$. Each summand consists of a rank-three map on one edge and a rank-one map on the opposite edge, so $F(A)=F(B)=\sqrt{2}\log 3$ by the two-site formula.

Over $\mathbb Q$, $W$ splits into symmetric and alternating summands. On **every** one of the four legs, $A$ uses one summand and $B$ uses the other. Thus $A+B$ is a direct sum of the two supported tensors after independent rational basis changes. Removing unused coordinates preserves each value by restriction in both directions. By [Eto, Theorem 3.5(b)](https://arxiv.org/pdf/2612.39031),

$$
\exp(F(A+B)/w)=\exp(F(A)/w)+\exp(F(B)/w).
$$

Equality of the two costs gives the full loss $w\log 2$. Tensoring both maps by the same identities on the extra factors leaves the loss unchanged, proving the formula for all $n\ge 2$.

**Consequence for theory building.** The same argument works whenever the rational representation on a leg splits into two nonzero invariant summands. Clear denominators of the two complementary projectors to get integral maps. The exchanged pair always has equal cost on this square. Merely restricting to equivariant maps therefore gives no improvement on the general sum law once such a splitting is present.

**A better next problem.** Restrict the four legs to a single irreducible representation over $\mathbb Q$, with its chosen integral lattice. For $W=\operatorname{Sym}^2 V$, determine the least addition constant on $\operatorname{End}_{\mathrm{SL}_2}(W^{\otimes 2})$. Rationally this space has dimension three, from the three constituents of $W^{\otimes 2}$ of highest weights $4,2,0$. The preceding witness is unavailable because it needs a splitting of $W$ itself. Can the universal constant still be reached? This separates the effect of decomposing the external representation from that of decomposing its convolution.

### Returning to the arithmetic question

If both coefficients are odd, $T_{u,v}\equiv I-s\pmod 2$. The same integral legwise basis changes that identify $I-s$ with the two diagonal wires take $T_{u,v}$ to a tensor congruent to Eto’s $X_2$. Theorem 7.11 therefore gives $4\log 2$ for every modular flat. This deduction uses the existing modular theorem.

**Proposed first conjecture.** For every flat in the sense of Eto, the same equality holds on this odd-coefficient family. Begin with $(u,v)=(1,1)$. Eto’s Appendix C rules out the direct four-leg degeneration to the copying family for this case. Try a central auxiliary site or tensor powers with explicit overhead.

**What would make this a Langlands result?** The calculation so far belongs to representation theory and ATG. To reach geometric Langlands, formulate inequalities on integral Satake morphisms that allow a controlled loss under addition. Show that the bounds are independent of the chosen expression and prove compatibility with Hecke convolution or fusion. For instance, contraction at coincident sites already follows from the local tensor rules. The substantive test is whether the bound survives changing the intermediate factorisation of a Hecke correspondence. The planar placement is additional data. A claim of intrinsic geometry must explain how it is supplied or eliminated.

## The analytic programme

Newton and Thorne supply symmetric-power functoriality in their holomorphic setting. OpenAI’s 19 December elliptic-curve manuscript uses that theory for analytic continuation and the functional equation in the non-CM higher symmetric-power case. Its arithmetic tensor input supports the cancellation estimate for Frobenius traces. This is an existing connection between the two subjects. The higher symmetric-power assertion is outside the stated family 386 Lean scope.

For a first comparison, fix a non-CM elliptic curve over $\mathbb Q$ and write $a_p=2\sqrt p\cos\theta_p$ at good primes. Track the dependence on $m$ in smoothed sums of the form

$$
\sum_{p\ \mathrm{good}} (\log p)\, U_m(\cos\theta_p)\,\psi(p/X),
\qquad 1\le m\le \log X,
$$

where $U_m$ is the Chebyshev polynomial of the second kind and $\psi$ is smooth with compact support in $(0,\infty)$. Compare with what is already obtained by the explicit formula under symmetric-power RH. The possible advance is a direct ATG estimate with controlled constants that transfers to families without all the required automorphic lifts. A genus-three Jacobian with large monodromy is a natural second case. Compare the fixed-representation estimates in the [25 December abelian-variety manuscript](https://github.com/openai/math/blob/main/preprints/The-Birch-and-Swinnerton-Dyer-conjecture-for-abelian-varieties-over-number-fields-December-25-2026/build/main.tex) before claiming a gain.

## Sources

- [Mirković and Vilonen, geometric Satake over commutative rings](https://arxiv.org/abs/math/0401222).
- [V. Lafforgue, shtukas and the function-field Langlands correspondence](https://arxiv.org/abs/1803.03791).
- [Eto, The Integers We Thought We Knew](https://arxiv.org/pdf/2612.39031), especially Theorems 7.6 and 7.11, Problem 7.13, Remark 7.14, Appendix C and Table 6.
- [OpenAI, Arithmetic tensor geometry](https://github.com/openai/math/tree/main/preprints/Arithmetic-tensor-geometry-December-11-2026).
- [OpenAI, Simultaneous adelic comparison and arithmetic tensor geometry](https://github.com/openai/math/tree/main/preprints/Simultaneous-adelic-comparison-and-arithmetic-tensor-geometry-December-14-2026).
- [Newton and Thorne, symmetric power functoriality II](https://arxiv.org/abs/2009.07180) and [Hilbert modular forms](https://arxiv.org/abs/2212.03595).
- [OpenAI, RH for elliptic curves and their symmetric powers](https://github.com/openai/math/tree/main/preprints/The-Riemann-hypothesis-for-elliptic-curves-over-Q-and-their-symmetric-powers-December-19-2026), especially §1.1 and Theorem 3.5. See the [formal scope](https://github.com/openai/math/blob/main/lean/docs/386.md).
- [Thorner, Effective forms of the Sato–Tate conjecture](https://arxiv.org/abs/2002.10450).
- [Sono, Criteria for the quasi-Riemann hypothesis for automorphic L-functions](https://arxiv.org/abs/2612.41354).
