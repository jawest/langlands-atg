# Most automorphic copies lie on exponentially few tensors

In rank three, take the [definite special-unitary experiment](FIELD-CUT-SU-ONE-PARAMETER.md) with $k$ varying places. Sample an occurring tensor uniformly. Its typical multiplicity is
$$
                         3^{k/4+o(k)}.
$$
Instead sample one automorphic copy uniformly and ask for the multiplicity of its tensor. Now the answer is
$$
                         3^{k/2+o(k)}.
$$
There are $4^{k+o(k)}$ occurring tensors, but just $(2\sqrt3)^{k+o(k)}$ suffice to carry a fraction tending to one of all copies. The latter exponential rate is optimal even to capture a fixed positive fraction.

Here and below the counts refer only to the family with fixed outside choices and target zero. The parameter changes with $k$. This is not an assertion about the entire cuspidal spectrum ordered by conductor. The finite arguments are unconditional. Automorphic interpretations use the inputs of the linked construction.

## The pressure formula

Use the [cyclic model](FIELD-CUT-SU-ABSENCE-RATE.md). For fixed $n\ge3$ let $W$ be the even binary words of length $n$ and $T$ rotation. A local letter consists of an orbit $O$ and one of $n/|O|$ colors. Write $d=|O|$. For a string $x$ of $k$ letters write
$$
 P(x)=\prod_i d_i,\qquad
 m(x)=\#\{(w_i)\in\prod_i O_i:\sum w_i=0\}.
$$
Colors distinguish strings, not solutions on a given string. We even allow arbitrary permutations of the $n$ coordinates separately at each place, applied to the orbits before summing. This last flexibility is a finite assertion and is not automatic for a single consecutive-power parameter.

For real $s$ set
$$
 Z(s)=\sum_{\text{letters}} d^s=n\sum_O |O|^{s-1},
 \qquad p(s)=\log Z(s),\qquad
 F_k(s)=\sum_{x:\,m(x)>0} m(x)^s.
$$
Uniformly over **every** sequence of permutations,
$$
               \log F_k(s)=kp(s)+O_{n,s}(1).
$$
With a common cyclic order let $B=(T-1)W$ and $q=|W/B|$, equal to 1 or 2 according as $n$ is odd or even. Then for some $c>0$,
$$
                F_k(s)=\frac{Z(s)^k}{q\,|B|^s}(1+O(e^{-ck})).
$$
The estimates hold locally uniformly for real $s$, including **negative** $s$. The restriction to positive multiplicities is essential.

## Proof: small nonzero probabilities cannot be arbitrarily small

For a fixed string draw one uniform element from each indicated orbit independently. Convolve these laws starting at zero. On any step at which the support size does not increase, each translate of the old support equals the new support. Thus the least positive mass cannot decrease. On a strict increase it can lose a factor of at most $n$. There are at most $|W|-1$ strict increases. Hence
$$
        m(x)>0\quad\Longrightarrow\quad n^{1-|W|}\le m(x)/P(x)\le1.
$$
This is the reason that even inverse moments have the same exponential rule.

Now draw each colored letter with probability $d^s/Z(s)$, then a uniform element of its orbit. The resulting one-place distribution has full support on $W$ and every point has probability bounded below by a constant depending only on $n,s$. The last draw can therefore hit the required sum with at least that probability, regardless of prior draws or permutations. In particular the probability of an occurring string is bounded below. Since
$$
 F_k(s)/Z(s)^k=\mathbf E_s[\mathbf1_{m>0}(m/P)^s]
$$
with integrand defined as zero on absence, this proves the uniform bound.

For the sharper formula fix the common order. Each orbit lies in one coset of $B$. The total coset is zero with probability $1/q+O(e^{-ck})$: when $q=2$ both parities have positive probability. For each character $\chi$ of $W$ nontrivial on $B$, there is some orbit on which $\chi$ takes both signs, since the differences $Tw-w$ generate $B$. Its absolute orbit average is strictly below one. Hence the expected absolute product of the $k$ orbit averages decays exponentially. Markov's inequality and a union bound over the finite dual show that, except on an exponentially small event, all these products are exponentially small. Characters trivial on $B$ contribute exactly $q$ in total for a compatible coset and zero otherwise. Fourier inversion therefore gives $m/P=1/|B|+O(e^{-ck})$ on compatible strings outside the exception, with possibly smaller $c$. On incompatible strings $m=0$ identically. The support bound controls the exception even for negative powers. All probability lower bounds and gaps used here persist on compact intervals of $s$.

## Sampling and concentration

Give a positive string probability $m^s/F_k(s)$. The moment formula at $s+t$ and $s$ implies
$$
            k^{-1}\log m\ \longrightarrow\ p'(s)
$$
with exponentially small tails outside every fixed neighborhood, by applying the exponential Markov bound for small $t$ of both signs. This works even for changing orders. For a fixed order the sharper formula, at $t=u/\sqrt{k}$, gives by Taylor expansion of the log moment generating function
$$
 \frac{\log m-kp'(s)+\log|B|}{\sqrt{k}}
           \ \Longrightarrow\ \mathcal N(0,p''(s)).
$$
Here $p''(s)$ is the variance of $\log d$ for the tilted one-letter law, strictly positive because both singleton and non-singleton orbits occur.

The uniform tensor law is $s=0$. Sampling copies gives $s=1$. In the latter law a typical tensor has probability $\exp(-kh+o(k))$, where
$$
                 h=p(1)-p'(1)<p(0).
$$
The strict inequality is strict convexity. For fixed $\varepsilon>0$, a set of at most $\exp(k(h+\varepsilon))$ tensors carries all but exponentially little mass, while **every** set of at most $\exp(k(h-\varepsilon))$ carries exponentially little. Indeed discard the exponentially unlikely tensors outside the log probability window of half that width and bound the remaining individual probabilities in both directions. Shrinking the width sufficiently slowly gives the stated optimal exponent.

For $n=3$ the letters have sizes $1,1,1,3$. Thus $Z(s)=3+3^s$, $p'(0)=(\log3)/4$, $p'(1)=(\log3)/2$, $h=\log(2\sqrt3)$. As a direct check, the tensor count is $4^k-k3^{k-1}$ and the total number of copies is $(6^k+3\cdot2^k)/4$, obtained by summing the elementary rank-three formula. In particular even the **mean** multiplicity, asymptotic to $(3/2)^k/4$, is exponentially larger than the median on occurring tensors.
