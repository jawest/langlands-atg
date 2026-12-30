# Sym² after charging the surviving errors

Natural logs. The argument uses no modular property.

## Conclusion

For every ATG flat on the square, the **edge supremum** satisfies
\[
 \beta(F)=\sup_{\lambda\in\mathbb Q^\times}F(I+\lambda s)-2\sqrt2\log3
 >0.39452249281 .
\]
Here \(s\) is swap on two copies of \(W=\operatorname{Sym}^2\mathbb Q^2\). This improves the earlier \(0.38900756\) edge certificate. It gives **no improvement in the full loss** \(C_2(F)\). The full benchmark remains
\[
 C_2(F)\ge c_*=4\log3-2\sqrt2\log4=0.473416580798\ldots.
\]

The obstruction is quantitative. The exact weighted score defined below, with the one-third marking penalty, has supremum between \(0.39452249281\) and \(0.39452249282\) nats. Allowing independent site marginals in one copy cannot raise it. Nor can arbitrary correlations across any number of copies with a common flag-word marginal on all four legs, provided the words are kept as separate blocks. A grading argument below explains what merging would be needed to go beyond that scope.

Even replacing the one-third penalty by **one twenty-third** in this score would only give \(0.47291763304\ldots\). One twenty-fourth would give \(0.47593339925\ldots\). Those two figures are counterfactual tests of the score. No extraction with either reduced penalty is proved. In particular this is no upper bound on the true \(\beta(F)\) or \(C_2(F)\).

## 1. What has to improve

Use the placement and axioms in [Symmetric-powers-ATG.md, §§1–3](https://github.com/jawest/langlands-atg/blob/main/paper/Symmetric-powers-ATG.md) (blob d3d460370710a05e6ed14d4ef864369122fbd8a0), following [Eto, §§3 and 7](https://arxiv.org/pdf/2612.39031). Sites 12 and 34 are the two opposite pairs. Put \(w=2\sqrt2,\ L=w\log3,\ M=4\log3\) and \(R(T)=\exp(F(T)/w)\) with \(R(0)=0\). We use product multiplicativity, monotonicity under local restriction, additivity on four-leg direct sums, and subadditivity on ordinary sums.

Up to consistent identifications the edge pairings \(H,J\) are \(I,s\). The opposite pairing \(D\) and side product \(Q\) obey
\[
 D=H+J-2Q,\qquad F(D)=M,\quad F(H)=F(J)=L,\quad F(Q)\le w\log4 .
\]
The two tests give \(M\le\max(L+C_2,w\log4)+C_2\). At \(C_2=c_*\) there is strict slack in the first entry since \(L+c_*<w\log4\). Hence a stronger lower bound on the first sum only beats this proof if it pushes its loss beyond \(c_*\). The same threshold applies to the supremum over all edge parameters. The second test on its own needs a **smaller upper bound** on \(F(Q)\) to improve the uniform guarantee. A lower estimate by extraction on \(Q\) does not supply that.

## 2. Exact charges on surviving blocks

Split each letter into a common doublet (flag 0) and singleton (flag 1). For \(T=I+\lambda s\), \(\lambda\ne0,-1\), set
\[
 k=F(I_2+\lambda s_2)/w-\log2,\qquad
 0\le k\le\kappa=(\sqrt2-1)\log2.
\]
These bounds are the minimum and central preparation bounds in dimension two. The upper endpoint is attained by the binary alternating tensor since it is two opposite dimension-two wires. It is approached even after excluding \(-1\) by interpolation. Indeed \(n+1\) distinct parameters interpolate every \(n\)-fold power on this pencil. Subadditivity of \(R\) and multiplicativity bound any shortfall common to these points by \(w\log(n+1)/n\). This uses rational local operations and no continuity in \(\lambda\).

| Flags | Actual block | \(R\) |
|---|---|---:|
| \(0000\) | \(I_2+\lambda s_2\) | \(2e^k\) |
| \(1111\) | Scalar \(1+\lambda\) | \(1\) |
| \(1010,0101\) | One binary edge wire | \(\sqrt2\) |
| \(1001,0110\) | One binary edge wire times \(\lambda\) | \(\sqrt2\) |

These are all blocks. Their flag labels obey \(x_1+x_2=x_3+x_4\). Among \(n\) slots where each site has singleton frequency \(t\), any joint type with constant masses \(u,v\) in order \(0000,1111\) has
\[
 u=1-2t+v,\qquad
 R(\text{block word})=\exp(n[(1-t)\log2+ku]).
\]
A surviving error with mass \(u'\) therefore costs exactly \(e^{nk(u'-u)}\) target units. In the alternating case \(\lambda=-1\), the singleton block disappears, forcing \(u=1-2t\). **All errors have exactly the same price as a target** at fixed marginals. Thus this weighting mechanism cannot help \(I-s\) itself. Even with no penalty that split gives at most
\(w\log((2e^\kappa+e^{-\kappa})/3)<0.366940\).

## 3. A lower bound with the weighted penalty

Let \(h\) be binary entropy. For common one-site marginals \(t\) define
\[
 A_j(t;k)=\max_P\{H(P)+jk P(0000)\}
 =\min_{y>0}\{\log(e^{jk}+4y+y^2)-2t\log y\}.
\]
At endpoints interpret the minimum as an infimum. The Gibbs weights are \(e^{jk},y^2,y,y,y,y\) in the table order, since the log of the multiplier in \(y\) is additive over sites. For \(0<t<1\), the minimizing \(y=y_j\) solves \(t=(2y+y^2)/(e^{jk}+4y+y^2)\).

For a symmetric rational target \(P=(u,v,q,q,q,q)\), put
\[
 E=H(P),\quad \theta=(E-h(t))/2,\quad
 b=(A_1(t;k)-E-ku)/3,\quad
 p=\min_{i<j}H(P_{ij}).
\]
If \(p>h(t)+\theta+3b\), then
\[
 \frac{F(T)-L}{w}\ge h(t)+(1-t)\log2-\log3+ku-b .\tag{1}
\]

**Proof.** Here is a short version of the [weighted-error extraction](weighted-alternating.md) for these flags. Take \(n\) clearing the denominators and keep each site at type \(t\). Given a target, the sum of relative error weights over all completions sharing one word has log rate at most \(A_1-ku-h(t)=2\theta+3b\). This follows by conditional multinomial counting, with polynomially many joint types. Completions sharing two words have weighted log rate at most \(A_1-ku-p=E+3b-p<\theta\) since that pair's empirical distribution is fixed. Unweighted **target** completion rates are at most \(2\theta\) and \(E-p<\theta\), respectively.

Hash each signed flag word (signs \(+,+,-,-\)) by a common uniform dot product modulo a prime of log rate \(\theta+\eta\), with random shifts uniform subject to sum zero. Multiply the four hashes by \(1,1,1,-1/3\) respectively. Keep membership in a set of size \(p_n^{1-o(1)}\) in the prime field where \(a+b+c=3d\) forces equality. Such a set is obtained by using \(\lfloor\sqrt{\log p_n}\rfloor\) digits in base \(3q_0\) with \(q_0\) maximal fitting the range below \(p_n\), taking digits below \(q_0\) and one largest squared-norm level. There is neither carrying nor wraparound, and strict convexity applies.

A fixed target survives with probability \(p_n^{-2-o(1)}\). Its survival leaves the dot-product vector uniform by the shifts. Another tuple sharing a word survives conditionally with probability \(p_n^{-j}\), where \(j\) is the rank of the four signed difference rows, because a shared word forces the common tested hash to agree. Sharing just one word gives rank two. Indeed three changing binary rows cannot be proportional with sum zero, since in a changed position that would require three signs to sum to zero. Sharing two gives rank one and sharing three forces equality. Thus deleting targets touched by other surviving targets loses a fraction \(o(1)\) in expectation relative to original survivors.

The remaining targets are a matching. Mark independently with probability \(\rho=e^{-n(b+\eta)}\). Project each leg onto the union of the marked words. Charge each extraneous tuple to a participating target, choosing one supplying two words if possible. Conditional on the charged target's original survival and in target units, the total expected error charge is bounded, up to subexponential factors, by
\[
 e^{n(2\theta+3b)}p_n^{-2}\rho^4+
 e^{n(E+3b-p)}p_n^{-1}\rho^2=o(\rho).
\]
Indeed, if no participant supplies two words, four distinct marks are needed. Otherwise at least two are needed. Conditional on the hashes the matching fixes those participants uniquely. Hence one can use the full completion counts before pruning, without counting choices of a second target.

For the restricted tensor \(D'+E'\), the triangle inequality gives \(R(D'+E')\ge R(D')-\sum R(\text{error block})\). Here \(D'\) is a disjoint direct sum with one target per mark. Taking expectations leaves at least \(e^{n(h(t)-b-3\eta)+o(n)}\) target units. Divide logs by \(n\) and send \(\eta\) to zero. This proves (1).

At \(k=\kappa\) take
\[
 t=0.23729643341,\quad v=0.04878743098,\quad
 u=1-2t+v,\quad q=(t-v)/2 .
\]
Each adjacent pair has entropy \(H(u+q,v+q,q,q)\). The opposite pairs have masses \(u,v,2q,2q\). The attached calculation checks the adjacent-pair slack \(>0.030\). The opposite-pair condition also follows immediately since an opposite pair fixes the constant positions and has completion rate at most \(4q\log2<0.262<\theta\), so for the proof one can use this sharper rate in place of \(E+3b-p\) for those pairs. Direct evaluation gives \(H(u,v,2q,2q)>1.0950>0.9927>H(u+q,v+q,q,q)\). The right side of (1) times \(w\) exceeds \(0.39452249281\). Strict inequalities persist for \(k\) close to \(\kappa\), giving the claimed bound on \(\beta\) by binary interpolation. This asserts no specific value at \(\lambda=1\).

## 4. Exact ceiling of this method

For clarity replace the divisor 3 in the penalty by a hypothetical \(p\ge3\) in this section, with \(p\) no longer a pair entropy. Allow all target laws and ignore every hash feasibility constraint. For a fixed \(t\), maximizing the weighted score gives
\[
 G_p(t;k)=h(t)+(1-t)\log2-\log3+
 \frac{A_{p+1}(t;k)-A_1(t;k)}p. \tag{2}
\]
This is increasing in \(k\), since the maximizing \(0000\) mass is nondecreasing with its coefficient. Use \(k=\kappa\).

**Independent marginals in one copy.** If \(t\) is the average of the four singleton probabilities, their average entropy is at most \(h(t)\). For fixed feasible individual marginals the difference of pressure maxima is the integral, from \(k\) to \((p+1)k\), of the optimizing \(0000\) mass. This follows by differentiating the maximum, whose optimizer is unique by strict concavity. At coefficient \(c\), let the optimizer have masses \(u,v\) and mixed masses \(q_i\). With positive feasible support, the Gibbs equations give \(q_1q_2=q_3q_4=uv e^{-c}\), pairing complementary mixed flags. Thus \(1-u-v\ge4\sqrt{uv e^{-c}}\). At fixed \(u-v=1-2t\), the largest possible \(u\) is the equality case, attained by the equal-marginal optimizer. Boundary cases follow by mixing the optimizer with a vanishing fraction of the uniform law and taking the maximizing laws for those perturbed marginals. Compactness and continuity of entropy force their limit to be the original optimizer. Thus (2) bounds even the independently balanced single-copy score.

**Numerical certificate.** Write \(y_j\) for the minimizer above. At \(k=\kappa\),
\[
 G'_p=\log\frac{1-t}{2t}+\frac2p\log\frac{y_1}{y_{p+1}} .
\]
The function is strictly concave in the interior. Indeed \(A''_1=-1/\operatorname{Var}(X)\) for values \(0,1/2,1\) with weights \(K,4y,y^2\), \(K=e^\kappa\). Subtracting \(t(1-t)/3\) from the variance gives
\[
 \frac{y((1-y)^2+(K-1)(1+2y))}{3(K+4y+y^2)^2}\ge0 .
\]
Hence \(h-A_1/p\) is concave for \(p\ge3\), and \(A_{p+1}\) is strictly concave. An evaluation and tangent give certified lower and upper values.

| Divisor | Test \(t\) | Enclosure of \(\max_t wG_p(t;\kappa)\) |
|---:|---:|---:|
| 3 | .2372964334118 | (.39452249281, .39452249282) |
| 23 | .25904921729138 | (.47291763303, .47291763305) |
| 24 | .25956929762665 | (.47593339924, .47593339926) |

Only the first row has an extraction lower bound here. The score increases with \(p\) because the subtracted penalty is nonnegative. The last two rows isolate the first **integer** divisor that could clear the full benchmark under this rule.

## 5. Why correlations across copies cannot improve this score with common marginals

Use \(n\) copies as one grouped tensor. Keep distinct flag words as distinct blocks, allowing an **arbitrary common distribution** \(\mu\) of words on the four legs. Its \(j\)-th coordinate law is \(\pi_j\) with singleton probability \(t_j\). The law \(\mu\) need not be a product or invariant under any permutation of the copies. Define its entropy deficit
\[
 D_\mu=\sum_j H(\pi_j)-H(\mu)=D_{\rm KL}\left(\mu\ \Vert\ \bigotimes_j\pi_j\right).
\]
Let \(\mathcal A_c(\mu)\) maximize joint entropy plus \(c\) times the expected number of constant-doublet slots, with the four word marginals fixed at \(\mu\). Denote the corresponding single-slot pressures by \(\mathcal A_c(\pi_j)\). The two bounds needed are
\[
 \boxed{\quad
 \sum_j\mathcal A_c(\pi_j)-4D_\mu\ \le\ \mathcal A_c(\mu)\
 \le\ \sum_j\mathcal A_c(\pi_j)-D_\mu,\quad c\ge0 .\quad} \tag{3}
\]
The upper estimate follows by conditioning the word tuple on the first leg and bounding the remaining conditional entropy by the sum of the single-slot conditional entropies.

For the lower estimate let \(P_j\) be the positive Gibbs law at coordinate \(j\) with constant masses \(u,v\) and common mixed mass \(q\). Omit deterministic coordinates. Thus \(uv=e^c q^2\). Write \(P=\bigotimes P_j\), \(\nu=\bigotimes\pi_j\). For any feasible joint law \(Q\) of the four words, direct expansion of \(\log P\) gives
\[
 \sum_j \mathcal A_c(\pi_j)-H(Q)-c\,\mathbb E_Q[\#0000]=D_{\rm KL}(Q\Vert P).
\]
The infimum on the right with prescribed marginals is the supremum over positive functions \(f_i\) of
\[
 \sum_i\mathbb E_{\mu}\log f_i -\log \mathbb E_P\prod_{i=1}^4 f_i(X_i).
\]
This finite entropy duality follows from the Lagrange multiplier equations for the minimum. For full-support \(\mu\) a strictly positive feasible law is obtained by adding a small amount of the uniform law on supported tuples and using constant tuples for the remaining masses. For general \(\mu\) use approximation by full-support laws and compactness of the finite simplex. The dual objective is concave in the log functions and the law \(P\) is invariant under a transitive group of site permutations. Averaging reduces the full-support supremum to \(f_i=f\) for every \(i\).

Here the critical inequality is
\[
 \mathbb E_P \prod_{i=1}^4 f(X_i)\ge(\mathbb E_\nu f)^4. \tag{4}
\]
To see it, flatten the one-slot probability tensor with row 13 and column **42**. In order \(00,11,01,10\) it has matrix
\[
 \begin{pmatrix}u&q\\q&v\end{pmatrix}\oplus(q)\oplus(q)\succeq0
\]
by \(uv\ge q^2\). Its 13 marginal, as a two-by-two matrix, is
\(\left(\begin{smallmatrix}u+q&q\\q&v+q\end{smallmatrix}\right)\succeq0\).
Both facts persist under tensor products. Cauchy–Schwarz with the constant vector in the first positive semidefinite form yields
\(\mathbb E_P\prod f(X_i)\ge(\mathbb E_P f(X_1)f(X_3))^2\).
The second positive semidefinite form yields
\(\mathbb E_P f(X_1)f(X_3)\ge(\mathbb E_\nu f)^2\), proving (4). Therefore the dual objective is at most \(4(\mathbb E_\mu\log f-\log\mathbb E_\nu f)\le4D_\mu\). This proves (3).

Apply the upper bound of (3) to \(c=(p+1)k\), and the lower one to \(c=k\). The grouped score in units of \(w\), before dividing by \(n\), is at most
\[
 \sum_j G_p(t_j;k) - (1-3/p)D_\mu
 \ \le\ n\max_t G_p(t;\kappa).
\]
This gives exact cancellation of the possible correlation benefit at \(p=3\). It proves a ceiling on the stated pressure method at every power, including grouped targets chosen with correlated margins. It does not presume that a hashing theorem attains the grouped score.

In detail, the quantity just bounded is
\[
 H(\mu)+\sum_j[(1-t_j)\log2-\log3]
 +\frac{\mathcal A_{(p+1)k}(\mu)-\mathcal A_k(\mu)}p .
\]
This is what one gets by optimizing the desired word law with the penalty calculated from **all** weighted completions at the specified word marginals. A new counting argument might show fewer relevant completions after further conditioning. That would be a different score.

The proof allows some copies with a finer split into three separate letters instead of a doublet and a singleton. Their blocks are scalar and their one-slot score is at most zero, as ordinary entropy is at most \(\log3\). For the lower estimate in (3) on such a slot the 13 versus 42 matrix has an equal-letter block \(aa^\mathsf{T}\) and diagonal entries \(a_i a_j\) on unequal pairs, for nonnegative Gibbs factors \(a_i\) with normalization absorbed. The 13 marginal is \(aa^\mathsf{T}+\operatorname{diag}(a_i\sum_{j\ne i}a_j)\), also positive. This follows directly from the full swap support and site symmetry. At \(\lambda=-1\) the missing constants preclude this particular positivity proof, but the cost is already determined by one-site frequencies for both splits, so the penalty-free bound suffices.

## Replay

Run `python3 checks/sym2_weighted.py` from the repository root. It verifies rational enclosures of the numerical estimates; the entropy and correlation arguments above are mathematical proofs.
