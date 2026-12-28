# Binary Frobenius precision on one standard Tate symmetric power

The [rank-uniform theorem]$frobenius-precision-tradeoff.md$ allows arbitrary split representations and ranks. Here the only unknown is a **simultaneous integral change of basis** of one specified standard representation. This smaller class admits a sharper answer for one target bit.

## The fixed-type theorem

Put $d=2^h$, $h\ge1$, and $L=\mathbb Z_2[z]_{\le d}$, the standard rank-$d+1$ symmetric-power lattice. Let $R(t)f(z)=f(z+t)$, $T=R(1)$, $S_a f(z)=f(az)$ with known odd $a\in\mathbb Z_2^\times$, and fix the affine offset $b\in\mathbb Z_2$ if present. An observer sees the two matrices $T,S_aR(b)$ in an unknown common integral basis. The target is the full polynomial matrix $R(t)\bmod2$ in the observed basis, not just its point values.

1. In the diagonal case $b=0$, at translation precision $h$, Frobenius precision $K>v_2(a-1)$ is necessary and sufficient. When $a=1$, no $K$ suffices at that translation precision.
2. With **equal** translation and Frobenius precisions, for any fixed $b$, the least precision is $h$ if $a\not\equiv1\pmod{2^h}$, and $h+1$ otherwise. Thus $d=4,a=3$ needs two digits for one target bit. The rank-uniform split result needs three: its lower examples are not restricted to this fixed pair.

## Proof

Write $f_j=z^{\underline j}$ for the monic falling-factorial basis, $f_j^*$ for its dual and $\Delta=T-I$, so $\Delta f_j=jf_{j-1}$. Compare two observed pairs by one integral basis change $G\in\operatorname{GL}(L)$; congruent samples mean $G$ commutes with the two standard matrices at the corresponding precisions. The [coefficient-wise comparison]$precision-lattice-unipotent.md$ already recovers $R(t)$ in degrees $j<d$ at translation precision $h$. Its sole remaining coefficient is $B_d=f_0 f_d^*$, since $f_d(z+t)$ has leading $t$-coefficient $1$.

For the diagonal upper bound put $\lambda=f_d^*G$. The equality $\lambda\Delta=0\bmod d$ implies $\lambda(f_i)\equiv0\pmod2$ for $i<d-1$. Write $r=d-1$ and $s=v_2(a-1)<\infty$. On $f_r$, the commutator of $G,S_a$ gives $$a^r-a^d$\lambda$f_r$$ modulo $2^{s+1}$: all terms of degree below $r$ in $S_a f_r$ carry a factor $2^s$, since $S_a-I$ does so on every integral polynomial, and the corresponding row coefficients are even. The coefficient $a^r-a^d$ has valuation $s$; hence $K>s$ makes $\lambda(f_r)$ even. Invertibility forces $\lambda\equiv f_d^*\pmod2$. Also $\Delta Gf_0=0\bmod d$ leaves only the constant and top coordinates possibly odd, and $Gf_0=\Delta Gf_1\bmod d$ kills the top one. Therefore $Gf_0\equiv f_0\bmod2$. Together these prove $GB_d=B_dG\bmod2$.

For the first lower bound use $G=I+f_d f_{d-1}^*$. It commutes with translation modulo $d$, since the nonzero commutator entries are multiples of $d$. It commutes with $S_a$ modulo $2^K$ if $K\le s$, since $S_a\equiv I$ there. But it changes $B_d$ on $f_{d-1}$.

For equal precision $h$, $R(b)$ adds no independent obstruction: it is a limit of integral powers of $T$, so $G$ commutes with it modulo $d$ and one can cancel it. Equal precision $h+1$ always suffices by translation alone. To rule out equal precision $h-1$, put $j=d/2$, $E=f_j f_d^*$, and $G=I+E$; $E^2=0$. For any integral affine change $z\mapsto az+b'$ with $a$ odd, permutation of residue classes modulo $j$ gives
$
 f_j$az+b'$\equiv a^j f_j$z$\pmod j,
 \qquad a^{2j}\equiv a^j\pmod j.
$
The top covector scales by $a^{2j}$. Thus $G$ commutes with every integral affine operator modulo $j$. Its commutator with $R(t)$, applied to $f_d$, has coefficient $\pm1$ at $t^j$, because $R(t)$ preserves the top covector whereas the coefficient of $t^j$ in $R(t)f_j$ is $1$. This also covers $h=1$, when $j=1$ and no sample digits are given. A separate exact coefficient replay of the residue-class identity covered 756 affine parameters across $1\le h\le7$ (appendix).

## Why the one-bit hypothesis matters

For $h\ge2$, $N\ge2$, and finite $s=v_2(a-1)$, take $G$ diagonal in the falling basis, scaling just $f_d$ by the unit $1+2^{N-1}$. Then $[G,T]$ vanishes modulo $2^{N+h-1}$, but $[G,B_d]$ does not vanish modulo $2^N$. The reduction of $f_d$ modulo two is $(z^2-z)^{d/2}$, so its derivative vanishes there. Taylor expansion of $f_d(az)$ about $z$ shows $S_a f_d-f_d\in2^{s+1} L$. The lower-degree space is stable under $S_a$; therefore $[G,S_a]\equiv0\pmod{2^{N+s}}$. In the diagonal model even the sample pair $(M,K)=(N+h-1,N+s)$ can thus fail at $N\ge2$. This is a lower bound for the multiple-bit problem, not an exact threshold.

No comparison is claimed here for independently chosen nonstandard integral actions, unknown affine parameters, or a different marking convention.

## Appendix: elementary coefficient replay

```python
for h in range(1, 8):
    j = 2**(h-1)
    def ff(a, b):
        c = [1]
        for i in range(j):
            u = [0]*(len(c)+1)
            for k, s in enumerate(c):
                u[k] = (u[k] + (b-i)*s) % j
                u[k+1] = (u[k+1] + a*s) % j
            c = u
        return c
    for a in range(-11, 12, 2):
        for b in range(-4, 5):
            assert all((u-pow(a, 2*j, j)*v) % j == 0
                       for u,v in zip(ff(a,b), ff(1,0)))
```
