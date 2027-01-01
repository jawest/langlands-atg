# When only the mean column lies on the Whittaker line

**A conditional sharpening and a correction.** In the [seventh-root report](https://github.com/jawest/langlands-atg/blob/4db79326ab64f9122d1655d662d17ea9b2f3cb01/research/reductive-reciprocity/E8-SEVENTH-ROOT-THRESHOLD.md), the thresholds 17 and 29 and the sufficient one-dimensional invariant-space criterion survive the finite check. But equality in Cauchy–Schwarz does **not** imply that the whole fixed space is a line. The report's checker correctly uses only the forward implication. Here is what one can get from equality alone.

Use the notation and assumptions of [the finite spectrum calculation](E8-SAFE-PRIME-SPECTRUM.md). In particular $p=2\ell+1$ with $\ell$ an odd prime, $G$ the affine group on $p$ letters, $K=\mathbf Q(2^{1/p})$, $B=\mathbf Q(\zeta_p)$, $L=KB$, $M=m_L$, $R=m_B$. Assume the cyclic traces, transport and numerical period pairings of that note. These do not follow just from a support theorem for reflection steps. Write $w$ for the invariant Whittaker vector of squared norm $M$, and $v$ for the column of squared norm $x=m_{KB^+}$.

**Alignment test.** Assume only that $P_Gv$ is proportional to $w$, where $P_G$ averages the group action. If $m_K=0$, then
$$
 R\bmod p\ \in\ \{0,-2,4,-1,2\},\qquad
 M\ \ge\
 \begin{cases}
 56 & p=7,\\
 p(\ell-2)^2 & p\ge11.
 \end{cases}
$$
The minima are sharp for these finite tests. In fact **alignment and $R<p-2$ imply occurrence without any bound on $M$**. For $p=7$ even $R\equiv3\bmod7$ works. Neither alignment nor the required cyclotomic count is asserted for an actual source here.

## Proof

Under absence the character equations of the linked calculation give $x=\ell r$ with $r\ge1$, $M\equiv r\bmod2$ and $M=R+pb$ with $b\ge1$ copies of the sum-zero permutation module. The moving pairings give
$$
 \|P_G v\|^2=(x+p-1)/p,\qquad \langle w,P_G v\rangle=x.
$$
Hence alignment is equivalent to
$$
 M=\frac{p\ell r^2}{r+2}.
$$
If $r$ is odd, $r+2$ is prime to $r^2$, so it divides $p\ell$. If $r=2u$, then $M=2p\ell u^2/(u+1)$ must be even, hence $u+1$ divides $p\ell$. In particular $u$ is even. In either case a divisor $D>1$ of $p\ell$ determines the answer:

| $D$ | Odd $r=D-2$: $M$ | Even $r=2(D-1)$: $M$ |
|---|---|---|
| $\ell$ | $p(\ell-2)^2$ | $2p(\ell-1)^2$ |
| $p$ | $\ell(p-2)^2$ | $2\ell(p-1)^2$ |
| $p\ell$ | $(p\ell-2)^2$ | $2(p\ell-1)^2$ |

Reduction modulo $p$ gives the five residues since $2\ell\equiv-1$. These are candidates, not a claim of realizability at every fixed $R$. For $\ell=3$ the first odd entry $M=7$ is impossible since $R>0$ and $b\ge1$. The next smallest is $56$. For $\ell\ge5$ the first odd entry is smallest by monotonicity in $r$.

## A sharp bound in the cyclotomic field alone

**Under absence and alignment the least possible $R$ is $p-2$.** The residues $0,-2,-1$ force this immediately for positive odd $R$. The residues $2,4$ do too, because neither representative is odd. For equality choose
$
 r=p-2,\quad M=\ell(p-2)^2,\quad R=p-2,\quad
 b=(p-2)(\ell-1).
$
Then $R+b=x=\ell r$ and $M=R+pb$. Take $d=0$ in the construction below, allowing the separate space of dimension $y=0$ to be zero. The pairings and all named cyclic traces hold. At seven this gives $M=75,R=5$, the other extremum in [the two-period test](E8-FIXED-LINE.md). Minimizing the upper count and minimizing the cyclotomic count are different problems.

## Equality with extra invariant lines

For the minimum of $M$ at $p=7$ take $r=4$, $M=56$, $b=1$. For $p\ge11$ take $r=\ell-2$, $M=pr^2$, $b=2$. Put
$$
 R=M-pb,\qquad d=(M-2\ell b-\ell r)/2 .
$$
Here $R$ is positive odd and $d$ is a nonnegative integer (for $\ell\ge5$, $r\ge3$ and $pr^2>\ell(r+4)$). Use multiplicities $(d+r,d,r,0)$ per character of the cyclic complement of orders $1,2,\ell,2\ell$, plus the $b$ sum-zero modules. The remaining intermediate count $y$ is $2d$. Use $m_J=R$ and the separate regular-sum models of the linked note. With $e_0$ a unit invariant vector and $d_j$ the projection of the $j$th coordinate vector onto one sum-zero module take
$$
          w=\sqrt M e_0,\qquad
          v_j=(x/\sqrt M)e_0+\sqrt{x-1}\,d_j .
$$
The equality formula gives diagonal $x$, off-diagonal $1$ and mean $(x/M)w$. At $p=7$ this has **23 invariant lines in a basis**, $R=49$, $x=12$, $y=38$. This refutes the converse, not the original sufficient criterion. Independently, in the transported-pair argument a nonzero translation moves the vertex but acts trivially on $B^+$; elements outside the complement need not all act there with order three.

**Reproduction.** In the [finite checker](https://github.com/jawest/langlands-atg/blob/4db79326ab64f9122d1655d662d17ea9b2f3cb01/research/reductive-reciprocity/check_e8_seventh_root.py), call the following after the function definitions. The checker may choose a different allowed $m_J$.

~~~python
for p in (7, 11, 23, 47, 59, 83):
    l = (p - 1) // 2
    r, b = (4, 1) if p == 7 else (l - 2, 2)
    M = p*l*r*r // (r+2)
    d = (M - 2*l*b - l*r) // 2
    model = verify_model(p, d+r, d, r, 0, b)
    assert model["M"] == M and M*(r+2) == p*l*r*r
    assert model["R"] % p != 1
~~~

The remaining arithmetic question is whether the mean period annihilates the invariant vectors perpendicular to $w$. This is strictly less than asking for the absence of those vectors in the first place.
