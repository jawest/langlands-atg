# Lower bounds for first attainment of optimal depth at odd primes

**A rank-uniform lower bound holds for every odd coefficient prime, with a sharper rounding obstruction for \(p\ge5\).** These apply to arbitrary inherited flat modifications with the primitive quotient-point marking. The proof allows a nonzero top coefficient in the marked lift.

For example, at \(p=5,\ B=11,\ v_5(j)=2\), the first rank attaining the optimal depth 26 is **at least 139**. The formal slope \(B=6\) has the same calculation, although 6 is not a finite-field cardinality. The actual base \(B=2\) also gives the bound 139 when \(4\mid j\) and \(v_5(j)=2\).

## 1. General theorem

Retain the model of [eventual marked depth](https://github.com/jawest/langlands-atg/blob/main/paper/eventual-marked-depth.md). Suppose \(p\) is odd,
\[
 m=\operatorname{ord}_{\mathbf F_p^\times}(B),\qquad
 m\mid j,\qquad e=v_p(j)\ge1.
\]
Put
\[
 N=p^e,\quad D=N+1,\quad Q=B^m,\quad
 s=v_p(Q-1),\quad F=v_p(N!)=\frac{N-1}{p-1}.
\]
Define
\[
 A=N-F,\qquad H=N(p^s-1).
\]

**Theorem.** If rank \(n\) attains depth \(D\), then
\[
 \boxed{n\ge1+\left\lceil\frac{(N+1)H}{A}\right\rceil.}
 \tag{3}
\]
If additionally \(p\ge5,\ s=1,\ e\ge2\), then
\[
 \boxed{n\ge2+\left\lceil\frac{(N+1)H}{A}\right\rceil.}
 \tag{4}
\]

In particular the general bound at \(e=1\) is
\[
 n\ge1+\frac{p(p+1)(p^s-1)}{p-1}.
\]

| Coefficient prime | Base | \(e\) | Optimal depth | Necessary rank |
|---:|---:|---:|---:|---:|
| 5 | 11 | 1 | 6 | 31 |
| 5 | 101 | 1 | 6 | 181 |
| 5 | 11 | 2 | 26 | 139 |
| 5 | 2, with \(4\mid j\) | 2 | 26 | 139 |
| 7 | 8 | 2 | 50 | 361 |

For \(p=3,B=4,e=2\), formula (3) gives 37. The existing [special ternary argument](https://github.com/jawest/langlands-atg/blob/main/paper/ternary-depth-ten-rank-lower-bound.md) still gives the stronger 41.

## 2. The dual product for arbitrary marked lifts

Write \(d=n-1\), and use \(T\) for the \(m\)-th power of normalized transport, with
\[
 T(z)=(1+z)^Q-1.
\]
By raw projective-cover precomposition, a detecting marked lift \(y\) satisfies \(zy\in pL\). Thus
\[
 y=c z^d+pf,
\]
where \(c\) is either zero or a unit. We do not assume the marked lift is divisible by \(p\).

On the marked orbit the normalized \(m\)-fold transport agrees with raw \(T\), since the extra unit has constant one and reduced \(z\) kills that orbit. Its action on the reduction is unipotent. Detection requires \((T^N-1)\bar y\ne0\). Choose an integral functional on \(L\) detecting both the forward and inverse \(N\)-th differences, as in the published ternary proof. Represent its \(p^D\)-multiple by the top coefficient pairing with \(g\in\mathcal O[z]/z^n\).

Since every positive \(z\)-multiple of the marked orbit belongs to \(pL\), we obtain
\[
\begin{aligned}
 gT^a f&\equiv
 \left(p^N d_a-\frac{cg_0}p Q^{ad}\right)z^d,\\
 fT^a g&\equiv
 \left(p^N Q^{ad}d_{-a}-\frac{cg_0}p\right)z^d
 \pmod{(p^D,z^{d+1})}.
\end{aligned}
\tag{5}
\]
Here \(d_N-d_0\) and \(d_{-N}-d_0\) are units, and \(cg_0/p\) is integral. In particular all coefficients of \(fg\) below degree \(d\) are divisible by \(p^D\).

## 3. Cyclotomic valuation of the integral divided difference

Put
\[
 \eta_a=T^a(z)/z,\qquad
 D_k=\prod_{a<k}(\eta_k-\eta_a),
\]
and use the integral divided difference
\[
 \Pi_k=\sum_{a=0}^k
 \frac{D_k}{\prod_{b\ne a}(\eta_a-\eta_b)}T^a.
\]
The row coefficients are integral by the nested divisibility of the cyclotomic factors of the node differences. For every \(i\ge k\),
\[
 \Pi_k(z^i)=z^iD_kh_{i-k}(\eta_0,\ldots,\eta_k),
\]
and smaller input degrees vanish.

Modulo \(p\), the row at the constant coefficient reduces to the usual finite-difference row. For \(k=N=p^e\) only its two endpoints survive. The first top correction in (5) has valuation at least \(Ns+F>N\) after applying that row, while the reflected one is killed exactly. Consequently
\[
 v_p([z^d]g\Pi_N f)
 =v_p([z^d]f\Pi_N g)=N.
 \tag{6}
\]

Give \(p\) weight one and \(z\) weight \(t>0\), and denote the corresponding multiplicative Gauss valuation by \(\nu_t\).

The cyclotomic factor \(\Phi_{p^a}(1+z)\) has Gauss valuation
\[
 \min\{1,p^{a-1}(p-1)t\}.
\]
LTE and the endpoint node product therefore give the exact gain
\[
 G_N(t)=\nu_t(D_N)
 =
 N\sum_{a=1}^{s}\min\{1,p^{a-1}(p-1)t\}
 +\sum_{b=1}^{e}\frac N{p^b}
  \min\{1,p^{s+b-1}(p-1)t\}.
 \tag{7}
\]
This is the structural valuation formula.

By (5), multiplicativity and (6),
\[
 \min(D,dt)
 \le \nu_t(f)+\nu_t(g)
 \le N+dt-G_N(t).
 \tag{8}
\]

At \(t_*=A/H\), precisely the first \(s\) factors in (7) are on their linear pieces. The later factors are saturated. In particular,
\[
 G_N(t_*)=N(p^s-1)t_*+F=N.
\]
The first \(s\) factors are strictly unsaturated there, since \(e\ge1\). Thus \(G_N(t)>N\) for every \(t>t_*\).

If \(d<D/t_*\), taking \(t=D/d\) contradicts (8). This proves (3).

## 4. An extra obstruction at the rounded endpoint

Now assume \(p\ge5,\ s=1,\ e\ge2\). Set
\[
 d=\left\lceil HD/A\right\rceil,\qquad
 E=Ad-HD,\qquad 0\le E<A.
\]
Give \(p\) weight \(H\) and \(z\) weight \(A\). Write \(\nu\) for this integer-weight valuation.

From (5)–(8),
\[
 HD\le\nu(f)+\nu(g)\le HD+E.
\]
The order-\(N\) divided difference here kills all input degrees below \(N\). Applying (6) on both sides gives
\[
 \nu(f),\nu(g)\ge AN-E>H.
\]
Thus the top correction in the product \(fg\) is divisible by \(p\). Since \(E<A\), the only possible initial product at weight at most \(HD+E\) is a nonzero multiple of \(P^D\), where \(P=\operatorname{in}(p)\). Both initial factors are consequently pure powers of \(P\), of orders \(a,b\) with \(a+b=D\).

Write \(L_0=p-1\) and \(r=d-H\). Elementary arithmetic gives
\[
 N<r<2N.
\]
We inspect coefficients of \(f\) and \(g\) of positive degree \(k\le r\) whose weights lie within \(E\) of their respective initial weights. Such a coefficient has valuation drop \(h\ge1\) from its constant coefficient and satisfies
\[
 0\le Ak-Hh\le E<A.
 \tag{9}
\]

The following elementary observation controls the allowed indices. For \(k\ne N\), put \(u=p^{v_p(k)}\). Then \(u<N\) and
\[
 h>v_p(u!)=\frac{u-1}{p-1}.
 \tag{10}
\]
Indeed, writing \(\Theta=H/A\), (9) implies \(k=\lceil\Theta h\rceil\). If \(k\ge2u\), use \(\Theta<2(p-1)\). The sole remaining possibility is \(k=u\). In that case (9) implies
\[
 0\le (p-2)u+\frac uN-(p-1)^2h
 <p-2+\frac1N.
\]
The integer part before \(u/N\) is congruent to \(-1\bmod(p-1)\). As \(0<u/N<1\), it must be at least \(p-2\), a contradiction.

Now induct on \(k\le r\). Except possibly at \(k=N\), neither polynomial can have a coefficient satisfying (9).

For the induction step, use \(\Pi_u\). Its lowest weighted factor is
\[
 \operatorname{in}(D_u)=\text{unit}\cdot
 P^{v_p(u!)}Z^{uL_0}.
\]
Every higher term has a weight gap of at least \(A\). This follows directly from the cyclotomic factorization in (7), using
\[
 H-(p-1)A=(p-1)F\ge A.
\]
The coefficient on input degree \(k\) in the leading divided difference is \(\binom{k}{u}\), nonzero modulo \(p\) by Lucas.

In \(g\Pi_u f\), a putative low-weight coefficient of \(f\) therefore contributes a nonzero term at degree \(k+uL_0<d\), of valuation
\[
 D-h+v_p(u!)<D.
\]
The induction hypothesis prevents another low-weight contribution at that degree. The possible exceptional degree \(N\) cannot pair with another exceptional degree because \(r<2N\). Higher-weight corrections are excluded by \(E<A\). This contradicts (5). The reflected product excludes the corresponding coefficient of \(g\).

Finally, the nonzero top reading in (6) requires a pair of low-weight input coefficients whose degrees sum to \(r=d-H\). Their only possible degrees are zero and \(N\). Since \(N<r<2N\), no such pair exists. This excludes the rounded endpoint and proves (4).

## 5. Exact controls

One can compute the raw node product with integer binomial coefficients modulo \(p^{N+2}\), then extracted its weighted initial form independently from the cyclotomic calculation.

| \(p,e,Q\) | Weights \((H,A)\) | Initial \(D_N\) | Endpoint \(d\) | Eligible \((k,h)\) |
|---|---|---|---:|---|
| \(5,1,6\) | \((20,4)\) | \(4PZ^{20}\) | 30 | \((5,1),(10,2)\) |
| \(5,2,6\) | \((100,19)\) | \(P^6Z^{100}\) | 137 | \((37,7)\) |
| \(5,2,11\) | \((100,19)\) | \(2P^6Z^{100}\) | 137 | \((37,7)\) |
| \(5,2,16\) | \((100,19)\) | \(3P^6Z^{100}\) | 137 | \((37,7)\) |
| \(7,2,8\) | \((294,41)\) | \(2P^8Z^{294}\) | 359 | \((29,4),(36,5),(65,9)\) |

The first line illustrates why I have kept the extra rounding obstruction separate from \(e=1\). At \(p=5,e=2\), the only eligible positive exponent is 37, so the first divided difference alone excludes it.

The replay checks the integer inequalities in (9)–(10) for 27 parameter pairs across nine odd primes and \(e=2,3,4\), covering 35,388 eligible nonexceptional indices.

A short independent replay of that numerical component is below.

```javascript
let cases=0, weights=0;

for (const p of [5,7,11,13,17,19,23,29,31]) {
  for (const e of [2,3,4]) {
    const N=p**e, F=(N-1)/(p-1), D=N+1;
    const A=N-F, H=N*(p-1);
    const d=Math.ceil(H*D/A);
    const r=d-H, E=A*d-H*D;

    if (!(N<r && r<2*N && A*N>E+H))
      throw Error("range");

    for (let h=1;h<=F+1;h++) {
      const k=Math.ceil(H*h/A);
      if (A*k-H*h>E || k===N) continue;

      let u=1;
      while (k%(p*u)===0) u*=p;

      if (!(u<N && h>(u-1)/(p-1)))
        throw Error("valuation drop");
      weights++;
    }
    cases++;
  }
}
console.log({cases,weights});
// { cases: 27, weights: 35388 }
```

**Scope for review.** Formula (3) is the general valuation bound, including nontrivial residue order and arbitrary \(s\). Formula (4) uses the additional \(s=1,\ p\ge5,\ e\ge2\) hypotheses. Neither is asserted to be the first attainable rank. The geometric input remains the published raw precomposition and primitive quotient-point comparison. 