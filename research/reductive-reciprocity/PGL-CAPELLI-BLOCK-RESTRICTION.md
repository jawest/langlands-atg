# Read the Capelli columns backwards: Hodge multisets for induced constituents

**Proof draft for [PGL Lemma 3.8](PGL-FULL-CLOSURE.md), not a Lean verification.** The issue is a subquotient of normalized parabolic induction, not necessarily its Langlands quotient. Neither equality of the archimedean parameters nor equality of their joint Hodge pairs is needed. We work with the [pinned right derivatives and column order](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/AutomorphicForms/GeneralLinear/EveryPlace/Statement.lean#L82-L95).

**Claim.** Let $P$ be a [Constituent](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Functoriality/Statements/Statements/AutomorphicRepresentations/Defs.lean#L67-L79) of cuspidal blocks $\sigma_i$ of ranks $m_i$. Supply [Rec families for $P$ and the blocks](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Functoriality/Statements/Statements/AutomorphicRepresentations/Functoriality.lean#L16-L31). At each embedding the multiset of $u+l/2$ for $P$ equals the multiset union for the blocks. The same holds for $u-l/2$. Thus both agree separately with those of any Fam.Sum of these blocks. In Hodge notation these are the negatives of $p$ and $q$, respectively. Pairing the two lists entry by entry is **not** justified.

## 1. Reverse the columns and the offsets together

At a real place let $E_{ij}$ be the right-action differential in the elementary direction. At a complex place use the pinned holomorphic combination $(L_{ij}-\mathrm i L_{\mathrm i ij})/2$, or its antiholomorphic mate with a plus sign. Each system satisfies
$$
 [E_{ij},E_{kl}]=\delta_{jk}E_{il}-\delta_{li}E_{kj}.
$$
Indeed the real vector fields have value $gX$ at $g$, with bracket $g[X,Y]$; complexify and separate the two commuting copies. Work on smooth functions, not in the space of all functions with a total derivative.

In the tensor product of the exterior algebra on $e_0,\dots,e_{n-1}$ with the operator algebra put $C_j(x)=\sum_i e_i E_{ij}+x e_j$. The bracket gives
$$
 C_j(x)C_k(x-1)+C_k(x)C_j(x-1)=0 .
$$
In fact the two quadratic terms total $-e_j C_k(0)-e_k C_j(0)$ and the linear terms give their negatives. The top coefficient of the product in ascending columns with arguments $z+(n-1)/2-j$ is the pinned Capelli operator $D_n(z)$. The relation makes the column inputs alternating with the **arguments fixed by slot**. Consequently
$$
 D_n(z)=\sum_{\sigma}\mathrm{sgn}(\sigma)
 \prod_{j=n-1,\ldots,0}^{\longrightarrow}
 \left(E_{\sigma(j),j}+\delta_{\sigma(j),j}\big(z+j-(n-1)/2\big)\right).
$$
Reversal of the exterior basis cancels the alternating sign. Products here are operator compositions, with the leftmost operator applied last.

This calculation also gives conjugation invariance. For a column input $v$, set $C(v,x)=\sum_j v_j C_j(x)$. Applying $\mathrm{Ad}(g)$ to the operators replaces this by $g^t$ acting on the exterior factor of $C(g^{-t}v,x)$. In top degree the two determinants cancel by alternation. Use $\bar g$ for the antiholomorphic copy. Thus $D_n(z)$ commutes with right translations, and with the derived action by differentiation on smooth functions. This differentiation takes place on the original functions, not on a quotient with a possibly nonclosed denominator.

## 2. Block restriction, directly on the inducing space

Let $Q$ be the upper block parabolic and $U$ its radical. Evaluate first along $Q$ on a smooth function invariant on the left by $U$. In the reversed expression any non-block-preserving permutation has a **first** column landing in another block. Its row must be in a strictly earlier block: all strictly later blocks have already used up their rows. The offending factor is in the upper radical. All preceding factors lie in the Levi algebra plus scalars. Commute the radical factor leftwards; each bracket remains in the radical. Every resulting word vanishes on restriction to $Q$, since right derivatives preserve left $U$-invariance and $Q$ normalizes $U$.

For a general adelic point $pk$, $p\in Q(\mathbb A)$ and $k$ in the specified maximal compact, apply this to $R_k f$ and evaluate at $p$. This uses Iwasawa decomposition (local upper triangular times compact, integral compact at almost every place) and the invariance from §1. For an InInd witness, the restriction to $Q$ of $R_k f$ depends only on the diagonal blocks by definition. It suffices that this restriction is left $U$-invariant **on the parabolic** for the all-Levi terms; for the discarded words one needs ambient left invariance. That follows because every $g$ is some $p'k'$ and $up'$ has the same Levi blocks as $p'$, for all $u\in U(\mathbb A)$.

Only within-block permutations survive. Write $b_i=\sum_{a<i}m_a$ and $a_i=\sum_{a>i}m_a$. For local column $j$ of block $i$ the reversed offset plus the logarithmic derivative of the pinned normalizing factor equals
$$
 b_i+j-\frac{n-1}{2}+\frac{a_i-b_i}{2}
 =j-\frac{m_i-1}{2}.
$$
At a complex place the real diagonal derivative of the norm power is twice the shift, the imaginary one zero, and the elementary combination divides by two. Thus **no residual shift** remains in either copy. On each pure product in prods, the surviving operator is the product of block Capelli operators, with the original normalizing factor outside. Extend by linearity to the finite span. This is a pointwise identity; it does not use differentiation under a global integral or a claim that an induced function is automorphic.

## 3. Read the scalar off a local model

For the [pinned standard models](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Functoriality/Statements/ArchimedeanParameters/Statement.lean#L23-L47), apply §2 locally to the Borel, with one-dimensional blocks. The real character has logarithmic derivative $u_i+l_i/2$ at one. The complex character has derivatives $2u_i$ on the real radial direction and $\mathrm i l_i$ on the imaginary direction. Hence the two elementary derivatives give $u_i\pm l_i/2$. In particular the local eigenpolynomial is $\prod_i(z+u_i+l_i/2)$, with the minus version for the other complex copy. At a real place $j$ in the Weil group exchanges weights $(l,u)$ and $(-l,u)$, so the two lists agree there.

For clarity, weight labels are unique as characters: evaluate at $e^t$ and $e^{\mathrm i t}$ and differentiate at zero. Every nonzero complex number belongs to the pinned Weil subgroup via the complex inclusion. In an ordered eigenbasis, comparison of coordinates therefore identifies each common eigenspace with the span of the vectors bearing its label. This also proves additivity of the lists under a direct sum and invariance under equivalence, including ties.

To move a polynomial through [Receives](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Functoriality/Statements/Statements/AutomorphicRepresentations/Defs.lean#L50-L54), unlike the single-derivative twist argument, **prove stability of the local test space**. Smoothness and triangular equivariance survive right differentiation. Compact finiteness survives because a compact translate of a derivative is the derivative in the conjugate direction of a compact translate; span over a basis of the finite-dimensional Lie algebra and the old finite span. In the real discrete-series tests, right differentiation commutes with the left rotation integral by smoothness on a compact interval times a small closed parameter interval. The tests are imposed for every base point, so their differentiated values are zero. Thus every intermediate tail remains in the test space.

A receiving map now intertwines each word modulo $W$ by induction, using stability of $W$ for every error term. A nonzero class therefore has the local model’s eigenvalue. In each cuspidal block $W=0$; the eigenspace inside its numerator is stable by §1, since different places commute. By irreducibility this gives the scalar on **all** vectors of the block. Alternatively [NormRep, lines 9–12](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Functoriality/Statements/ArchimedeanParameters/CuspidalRepresentationStatement.lean#L9-L12) states the holomorphic block input if separately supplied. That file defines a proposition; its definition is not itself evidence of a proof.

## 4. Compare exactly one class in the quotient

By §2 the entire inducing space has the product polynomial of the blocks. For the given constituent use the pinned [IsoTo](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Functoriality/Statements/Statements/AutomorphicRepresentations/Defs.lean#L61-L63). Its source numerator is Lie-stable and consists of SmFin functions. The same word induction transports this scalar to every image modulo $W$. The image plus $W$ is $V$, so it holds on **every** class there. Compare with the single nonzero class from §3 for $P$. Over $\mathbf C$ the scalar polynomials agree at every $z$, hence have the same roots with multiplicities. Use a completion chart extending the chosen embedding (at a complex place choose the matching chart, conjugating if necessary).

This proves the claim. Combining with [the weight-space test](PGL-HALF-TWIST-SIGN.md) gives algebraicity for the constituents whenever it holds for the isobaric sum, without transferring the real-place sign or identifying the full parameters. The argument begins with a constituent; it does not construct an occurrence for an arbitrary prescribed tensor of local constituents.

## Checks for a future Lean implementation

On the tensor square of the defining representation use $E_{ij}=e_{ij}\otimes1+1\otimes e_{ij}$. Multiply each column factor by two to work over the integers. For $n=2,3,4,5$ and $z=-4,-1,0,2,5$, ascending and correctly reversed matrices agreed in all 20 cases. Reversing the order **without** switching offsets failed in all 20. For each nontrivial ordered cut into consecutive blocks, discard the crossing permutations in the reversed expression and compare on output covectors supported in the tensor square of the last block (these kill the radical on the left). All 9,220 entries across 130 tests agreed. These are noncommutative checks of the order convention, not a Lean replay.