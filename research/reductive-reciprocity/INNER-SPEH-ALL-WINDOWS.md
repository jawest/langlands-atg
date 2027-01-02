# What can happen after the first drop?

**Conditional classification for the signed seed, 2 January 2027.** Fix $E=\mathbf Q_3(i)$ and a compatible parity tower as in [the local splitting note](INNER-SPEH-LOCAL-SPLITTING.md). The [maximal tower argument](INNER-SPEH-MAXIMAL-TOWERS.md) asks when three independent directions can persist for ever. Here we allow bad choices at an arbitrary stage. The answer is rigid: **after three drops to two, the next step usually leaves just constants. Among the three-dimensional branches, only the repeated root $-1$ can keep two directions alive beyond that step.**

This is a paper deduction under the same arithmetic inputs, including the [relative cup isomorphisms](INNER-SPEH-RELATIVE-RANK.md), [mixed obstruction](INNER-SPEH-THREE-BOUND.md), availability of corrections with prescribed local models, and [periodic exclusions](INNER-SPEH-PERIODIC-TESTS.md). Only the latest possible cutoff for each periodic parameter needs the periodic calculation. The overlap rule and the alternating tail do not depend on it.

## The classification

Write $C_n$ for the space of length-$n$ lists recording locally split extensions. Denote the constant lists by $K_n$, all two-periodic lists $A+B(-1)^i$ by $A_n$, and the solutions of
$$
            t(s_i-s_{i+3})=s_{i+1}-s_{i+2}
$$
by $L_n(t)$. Use indices from zero and impose the equation wherever the four entries exist. A superscript $+$ denotes palindromes. Write $E^n$ for the full space. There are four starts:

| First choices | Spaces | What follows |
|---|---|---|
| $C_2$ proper | $C_2=K_2$ | Constants forever |
| $C_2$ full, $C_3$ proper | $C_3=A_3$ | Alternating tail |
| $C_3$ full, $\dim C_4=2$ | $C_4=\{(a,b,b,a)\}$ | Constants from length five |
| $C_3$ full, $\dim C_4=3$ | $C_4=L_4(t)$ for a unique $t$ | Recurrence branch below |

An **alternating tail** starting at odd length $s$ means $C_n=A_n$ from $s$ up to but not including a freely chosen even length $K>s$, and $C_n=K_n$ thereafter. One may also take $K=\infty$.

On a **recurrence branch**, $C_n=L_n(t)$ until the first length $N\ge5$ at which the dimension falls to two. If there is no such length, put $N=\infty$.

* For $t=0$, or $t\ne0$ with $\lambda=t^{-1}-1$ outside the [eight exceptional traces](INNER-SPEH-MAXIMAL-TOWERS.md#first-failure-in-each-exceptional-case), every $N\ge5$, including infinity, is possible.
* For an exceptional trace of order $M$ the exact range is $5\le N\le M+1$.
* For finite $N$, necessarily $C_N=L_N(t)^+$. If $t=-1$ and $N$ is odd, this is $A_N$ and an alternating tail begins there. In every other case $C_n=K_n$ from $N+1$ onwards.

**Example.** The sequence $1,2,3,3,2,2,2,1,1,\ldots$ occurs with $t=-1,N=5,K=8$. Changing the last choice can keep dimension two forever. But $1,2,3,3,3,2,2,\ldots$ is impossible: the first drop to two is at even length six, so length seven already forces constants.

## Why two overlapping windows suffice

Let $M_n$ be the lists whose two length-$(n-1)$ windows belong to $C_{n-1}$. The [pairing argument](INNER-SPEH-LOCAL-SPLITTING.md) gives
$$
               C_n\subseteq M_n,\qquad C_n^+=M_n^+,
$$
where reversal preserves $C_n$. Constants always survive. Once only constants remain at a length of at least two, overlap keeps every later list constant. If $C_2$ is full, every palindrome $(a,b,a)$ survives at length three and the only further possible direction is $(1,0,-1)$.

If $C_n=A_n$ for $n\ge3$, the overlapping windows force $M_{n+1}=A_{n+1}$. At odd length this entire space is palindromic. At even length its palindromes are precisely constants; the other direction is the alternating sign vector. This proves the parity rule for a tail.

If $C_3$ is full, the antisymmetric plane at length four has basis
$$
           u=(1,0,0,-1),\qquad v=(0,1,-1,0).
$$
The mixed obstruction rules out $v$. Thus either only palindromes remain, or exactly one antisymmetric line survives, with generator $u+tv$. The latter space together with the palindromes is $L_4(t)$. As long as the recurrence survives, the two preceding windows impose every translate of the same equation. The candidate space always has two palindromic dimensions and one antisymmetric dimension, including the constant-interior boundary $t=0$. Thus the first drop leaves exactly its palindromic part.

Now both length-$N$ windows of the next list must be palindromes. Composing their reflections gives
$$
                       s_i=s_{N-1-i}=s_{i+2}\qquad (0\le i\le N-2).
$$
If $N$ is even, the first reflection exchanges the two parities and the list is constant. This also handles $N=4$ in the third row of the table. If $N$ is odd, substituting $(-1)^i$ in the recurrence forces $2t=-2$. Conversely at $t=-1$ the list space has general term $A+(B+Ci)(-1)^i$. At odd length its palindrome condition is precisely $C=0$. This proves that $A_N$ is the only possible start of a delayed collapse after dimension three.

## Why the choices are real

This part uses the arithmetic, not just linear algebra. On any surviving pair of windows, gluing the lower entries leaves only the farthest entry to solve for. A new degree-$d$ correction $h$ changes the antisymmetric obstruction of a length-$(d+1)$ list by
$$
                  (s_0-s_d)\,\mathcal B_d(h)
$$
up to a common sign, where $\mathcal B_d$ is the relative cup isomorphism. Indeed the newest coefficient can act only on the two scalar endpoints in the [extension equation](INNER-SPEH-THREE-BOUND.md), with opposite signs. This does not require earlier list spaces to be full. All palindromes lift independently of this choice.

At lengths two and three the exceptional choices are the [two singleton tests](INNER-SPEH-RELATIVE-RANK.md). When both pass, the obstruction of $v$ at length four is a fixed nonzero vector $w$ in a two-dimensional target. That of $u$ ranges freely over the target because its endpoints differ by two. Choose it outside $Ew$ to leave only palindromes, or set it equal to $-tw$ to obtain the desired recurrence line.

At every later step before resonance, the [endpoint calculation](INNER-SPEH-MAXIMAL-TOWERS.md) gives a nonzero endpoint difference on the candidate antisymmetric line. Exactly one choice of correction class keeps the line; any other discards it. At a first resonance the endpoint difference vanishes and the [periodic calculation](INNER-SPEH-PERIODIC-TESTS.md) forces failure. In an alternating tail each even length has endpoint difference two on the alternating sign vector. Odd lengths require no adjustment. This realizes every stated cutoff by induction, including indefinite survival. Once only constants remain, any further admissible choices give the same list spaces.

## Return to the two extension directions

For the fixed blocks $U_m,U_m(1)$ of [§10](jl-monodromy/jl-monodromy.pdf), let $D(X,Y)$ denote the space of everywhere locally split extensions of $X$ by $Y$. For $m\ge2$ and $c_n=\dim_E C_n$,
$$
   \left(\dim_E D(U_m(1),U_m),\ \dim_E D(U_m,U_m(1))\right)
                  =(c_{m-1},c_m-1).
$$
The eventual pairs are therefore exactly $(1,0),(2,1),(3,2)$. At finite lengths the offset by one matters. These are dimensions **with fixed endpoints**. They neither count automorphic multiplicities nor identify towers having different underlying blocks.
