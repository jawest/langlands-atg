# Weighted-error estimate for the alternating witness

All logs are natural. The bounds hold for every ATG flat on the indicated square.

## Numerical result

Use the conventions of [Symmetric-powers-ATG.md](https://github.com/jawest/langlands-atg/blob/main/paper/Symmetric-powers-ATG.md), read at blob d3d460370710a05e6ed14d4ef864369122fbd8a0. The input legs 1,2 occupy \((-1,0),(1,0)\) and output legs 3,4 occupy \((0,-1),(0,1)\). Put \(W_m=\operatorname{Sym}^m\mathbb Q^2\), \(d=m+1\), \(w=2\sqrt2\). Let \(C_m(F)\) denote the largest binary addition loss as a supremum on \(\operatorname{End}_{\mathrm{SL}_2}(W_m^{\otimes 2})\). Set \(s\) equal to swap, \(U_d=I-s\), and
\[
 K=2^{\sqrt2-1},\qquad \kappa=\log K,\qquad
 g_d=\frac{F(U_d)}w-\log d.
\]
The two summands \(I,-s\) are integral and equivariant. Both have cost \(w\log d\). The improved certificate uses **this same pair**.

For even \(d\ge2\), put
\[
 G_d=\frac13\log\frac{d-2+K^4}{d-2+K}.
\]
Then
\[
 \boxed{g_d\ge G_d,\qquad
 g_{d+1}\ge \log\frac{d\,e^{G_d}+e^{-G_d}}{d+1}.} \tag{1}
\]
In particular
\[
 \boxed{C_3(F)\ \ge\ w G_4=0.41096048244275\ldots.}
\]
For every even \(d>2\), (1) strictly beats its \((1/3)\log((d-2+K^3)/(d-1))\) in units of \(w\), since cross-multiplication gives the positive difference \((d-2)(K-1)(K^3-1)\). It therefore also improves the note's §7.1 single-pair certificate. The odd propagation strictly improves that section as well for \(d+1\ge5\).

| Symmetric power \(m\) | Source §5 floor | Previous tilted packet | New lower floor \(w g_{m+1}\) certified by (1) |
|---:|---:|---:|---:|
| 3 | .238658 | .35384242 | .41096048 |
| 4 | .201748 | .2310245 | .26458275 |
| 5 | .181482 | .22776618 | .27693846 |
| 6 | .165456 | .1689274 | .20415004 |
| 7 | .183903 | .16810576 | .20910200 |
| 8 | .154927 | — | .16557368 |

The previous odd-letter entries for \(m=4,6\) used an edge supremum. These new entries are for the alternating pair itself. The bound for \(m=2\) from (1) remains \(0.36693994\ldots\), below the separate \(0.47341658\ldots\) two-test bound.

For large dimensions the improvement in (1) is a witness improvement. Its asymptotic coefficient for dimension \(d\) is \(w(K^4-K)/(3d)\sim1.71658/d\), so it cannot on its own improve the full uniform constant \(c_0=(4-\sqrt6-\sqrt2)\log2\). Section 4 gives a separate simple envelope
\[
 C_{d-1}(F)\ge c_0\frac{\log d}{\log(d/2)}\quad(d\ge3).
\]
This last envelope uses the old basis at large \(d\) and does not improve on its optimised finite tree there.

## 1. Paying for errors by their actual cost

Use the source note §1 flat facts, from [Eto, §§3 and 7](https://arxiv.org/pdf/2612.39031). On this four-site format \(R(X)=\exp(F(X)/w)\), \(R(0)=0\), is multiplicative and restriction-monotone, additive on disjoint direct sums and subadditive on ordinary sums. Thus if a restriction gives a desired direct sum \(D\) plus an error \(E\),
\[
 R(\text{original})\ \ge\ R(D+E)\ \ge\ R(D)-\sum_{\text{error blocks }B}R(B).
 \tag{2}
\]
The second inequality uses \(D=(D+E)-E\) and scalar invariance. This allows exponentially many low-cost errors to survive a restriction. Discarding all targets they touch gives a weaker estimate.

Write \(d=2r\) and split the basis into \(r\) doublets. The block patterns are
\[
 (i,j,i,j),\quad(i,j,j,i),\quad 1\le i,j\le r
\]
with coinciding patterns counted once. On each nonconstant pattern there are two adjacent binary wires, so \(R=2\). On each constant pattern the binary alternating identity gives two opposite binary wires, so \(R=2K\). No other resources are used. In \(n\) copies a block word with \(k\) constant positions has **exact** value \(2^n K^k\).

For \(r=1\) the claim is immediate. Take \(r\ge2\). Choose a positive rational \(v<1\), and a type putting total mass \(v\) uniformly on the \(r\) constant patterns and \(1-v\) uniformly on the \(2r(r-1)\) mixed patterns. Assume \(n\) clears the denominators. Write \(H_2\) for binary entropy and set
\[
 \begin{aligned}
 h&=\log r,&
 2\theta&=H_2(v)+(1-v)\log(2r-2),\\
 a&=(1+v)/2,& p&=H_2(a)+(1-a)\log(r-1),\\
 e_*&=a\log(r-1+K)-v\kappa,& e_0&=(1-v)\log2,\\
 3b&=\log(2r-2+K)-2\theta-v\kappa.
 \end{aligned}
\]
Here \(h\) is a one-site entropy, \(h+2\theta\) the type entropy, and \(h+p\) the entropy of any adjacent pair. We have \(p\ge\theta\) by entropy submodularity for sites 13 and 14 since three sites determine the fourth. Also \(3b\ge0\) by the entropy bound with weights \(K,1,\ldots,1\).

Target blocks have this type and common value \(L_n=2^nK^{nv}\). We bound the **weighted** number of arbitrary completions of parts of a target, each counted with weight \(K^{k-nv}\), the ratio of its value to \(L_n\). Rates below are natural logs per copy.

* One word fixed gives at most \(2\theta+3b\), by summing \(K\) for the unique constant completion and 1 for each of the \(2r-2\) mixed ones independently at each position.
* An adjacent pair fixed gives at most \(e_*\). The letters coincide on \(an\) positions. There each remaining pair must consist of two identical letters with one constant and \(r-1\) nonconstant choices. At unequal positions the other letters are forced.
* An opposite pair fixed gives at most \(e_0\). It fixes all the constant positions, with two choices on each unequal position.

For **target** completions, ordinary conditional multinomials give rates \(2\theta\) for one word and \(2\theta-p\) for an adjacent pair. These counts use the specified joint type.

## 2. Extraction and the dependent collision

We prove
\[
 g_{2r}\ge v\kappa-b \tag{3}
\]
under the following conditions, verified below at the desired tilt and in a neighbourhood of it.
\[
 \begin{gathered}
 e_0\le\theta,\qquad e_*-\theta\le2b,\qquad e_*-p\le b,\\
 r\ge3:\quad \log2\le\theta,\qquad e_*-\theta\le b,\\
 r=2:\quad \max\{v\log(1+K^{-1}),\, (1-v)\log(1+K)/2\}\le\theta+b .
 \end{gathered}\tag{4}
\]
Throughout the proof differences use integer labels, injective on the block letters, with signs \(+,+,-,-\). Each pattern has signed sum zero.

Fix \(\eta>0\). Choose a prime \(P\) of log rate \(\theta+\eta\). Hash each signed word by its dot product with one common uniform random vector modulo \(P\), plus a shift for each site, uniform subject to the four shifts summing to zero. Multiply the four resulting hashes respectively by \(1,1,1,-1/3\). Keep words whose tested values lie in a common set of size \(P^{1-o(1)}\) where \(x_1+x_2+x_3=3x_4\) forces equality. Such sets follow by taking \(\lfloor\sqrt{\log P}\rfloor\) digits in base \(3q\), with \(q\) maximal so \((3q)^{\lfloor\sqrt{\log P}\rfloor}<P\), digits below \(q\), and one largest squared-norm level. There are no carries or wraparound. Strict convexity gives the property.

A target survives with probability \(P^{-2-o(1)}\), since its four pre-scaled hashes are uniform subject to sum zero. The dot-product vector remains uniform conditional on this event. Any surviving tuple sharing a word has all four tested values equal to the target's. Its conditional survival probability is \(P^{-j}\), where \(j\) is the row rank of the signed difference matrix. Ranks one and two are the only possibilities for a distinct tuple sharing a word. The relevant minors have bounded entries and size, so the ranks agree with characteristic zero for large primes.

First delete surviving targets sharing a word with another surviving target. Conditional on target survival the loss probability tends to zero. Indeed the rank-two rate is at most \(2\theta\). Sharing a pair gives rate at most \(\max(2\theta-p,e_0)\le\theta\). A rank-one change sharing exactly one word has rate at most \(\log2\) and is impossible with binary labels. To see this, all changed columns lie on a single line with three nonzero entries. There are only boundedly many such lines. If an input is fixed, both outputs change in a changed position. The other output must take the fixed input's letter, prescribing the whole column on the line. This gives at most two choices including no change. Neither endpoint of a changed column can be a constant pattern, so this rate is valid also with the weights. Interchange inputs and outputs for a fixed output. In the binary case three changes of the same absolute size cannot have signed sum zero.

The remaining targets form a matching. Mark each independently with probability \(\rho=\exp[-n(b+\eta)]\). Project each leg onto the union of its marked words. The desired direct sum has value \(L_n\) times the number of marked targets. To apply (2) we show the expected sum of error values is \(o(1)\) times this expected direct-sum value.

Charge any extraneous tuple to a participating target, meaning one supplying some of its words. At most two words come from any participant by tightness. In estimates conditioned on the charged target's original hash survival, we can count before matching pruning. Given the hashes, the matching is fixed, so an extraneous tuple covered by \(j\) distinct participants has mark probability \(\rho^j\). It suffices to obtain \(o(\rho)\) for the conditional total weighted charge. Polynomial factors and bounded choices of sites are suppressed.

* **Four participants.** At rank two the bound is \(\exp(n(2\theta+3b)+o(n))P^{-2}\rho^4\). At rank one the rate before \(P^{-1}\rho^4\) is at most \(\theta\) by the single-word argument.
* **Three participants.** Charge to the target supplying two words. The bound is \(\exp(n\max(e_*,e_0)+o(n))P^{-1}\rho^3\).
* **Two participants.** Each supplies a complementary pair. If the two dot-product equations for the successive differences (first target to error, error to second target) are independent, the bound for adjacent pairs is
\[
 \exp(n(e_*+2\theta-p)+o(n))P^{-2}\rho^2 .
\]
Only the error carries the weight. The second target is counted by the ordinary target completion bound. Opposite pairs give rate at most \(2e_0\) before \(P^{-2}\rho^2\).

For dependent equations, disjoint row supports alone do not justify independence. The nonzero change vector of the second step must be proportional to the first, with a bounded choice of ratios determined by the finite alphabet. It determines the second target. Thus for opposite pairs use \(e_0\), and for adjacent pairs with \(r\ge3\) use \(e_*\), before \(P^{-1}\rho^2\).

For binary adjacent pairs the crude rate \(e_*\) is too large. Label the letters 0 and 1. If the first target supplies sites 13, at every changed position the successive patterns must be
\[
 (x,y,x,y),\quad (x,1-y,x,1-y),\quad
 (1-x,1-y,1-x,1-y).
\]
The changes on the two input legs have the same ratio throughout the word. Ratio \(+1\) allows changes only at the \(vn\) constant positions, each with weight \(K^{-1}\). Ratio \(-1\) allows them only at the \((1-v)n/2\) mixed positions of this orientation, each with weight \(K\). The set of changed positions determines both changes. Thus the weighted count is at most
\[
 (1+K^{-1})^{vn}+(1+K)^{(1-v)n/2}.
\]
Relabelling sites gives the same estimate for all adjacent pairs. The last condition of (4) is exactly the required bound before \(P^{-1}\rho^2\).

All charges are \(o(\rho)\) by (4) and the strict slack from \(\eta\). Linearity of expectation applied to the desired value minus total error in (2) supplies a restriction worth at least
\[
 (1-o(1))L_n\exp(n(h+2\theta)+o(n))P^{-2-o(1)}\rho .
\]
Take logs, divide by \(n\), subtract \(\log(2r)\), and let \(\eta\downarrow0\). This gives (3). No modularity or invariance of a flat under rotating the square entered the argument.

## 3. The tilt and the odd step

Put \(A=K^4\), \(v=A/(2r-2+A)\). Since
\[
 3(v\kappa-b)=H_2(v)+(1-v)\log(2r-2)+4v\kappa-\log(2r-2+K),
\]
this is the maximizing tilt and gives the even formula in (1).

Here are the small checks. The accompanying replay uses rational intervals.

| \(r\) | \(v\) | \(\theta\) | \(p\) | \(e_*\) | \(b\) |
|---:|---:|---:|---:|---:|---:|
| 2 | .611898 | .468452 | .492044 | .506933 | .030386 |
| 3 | .440816 | .730659 | .786366 | .740624 | .028651 |
| 4 | .344497 | .909238 | .992646 | .886716 | .024980 |

For \(r=2\) each dependent binary rate is below \(\theta\), while \(e_*>\theta+b\). For \(r\ge3\), \(2\theta=\log(2r-2+A)-4v\kappa\) increases with \(r\), so \(\theta>\log2\). For \(r\ge4\) we have \(e_*<\theta\). Indeed with \(y=r-1\) the expression
\[
 2(2y+A)(\theta-e_*)=(2y+A)\log\frac{2y+A}{y+K}-A\log((y+K)K^2)
\]
is positive at \(y=3\). Its derivative equals
\[
 2\left(\log\frac{2y+A}{y+K}-\frac{A-K}{y+K}\right)>0
\]
because \(A>2K\) and \(\log2>(A-K)/(3+K)\). Together with \(p\ge\theta\), this proves (4) with slack. The tilt is approached by rational types, taking limits only on explicit real expressions.

For odd letters split \(d+1\) as \(d\) and one singleton, with \(d\) even. The all-singleton block vanishes for \(U_{d+1}\). The all-large block is \(U_d\), and each of the four mixed patterns is a single adjacent dimension-\(d\) wire. With each singleton marginal \(t\le1/2\), the entropy maximizer puts mass \(1-2t\) on the large block and \(t/2\) on each mixed pattern. Apply the tight-support lemma in §3 of the source (including its auxiliary-wire cancellation). This gives
\[
 \frac{F(U_{d+1})}w\ge H_2(t)+(1-t)\log d+(1-2t)G_d .
\]
Taking \(t=(1+d\,e^{2G_d})^{-1}\) by rational approximation proves (1).

## Replay

Run `python3 checks/weighted_alternating.py` from the repository root. This verifies the stated numerical and finite signed controls; the proof of the weighted extraction is mathematical.
