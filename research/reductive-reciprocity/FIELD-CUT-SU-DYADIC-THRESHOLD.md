# The cost of the last copy is purely dyadic

In the [Gaussian odd-degree construction](FIELD-CUT-SU-ODD-REFEREE.md) one can attain the [adjustable-label bound](FIELD-CUT-SU-SHARP-AUXILIARY.md) **without adding a prime**. For an odd number of selected primes the last copy costs a precisely determined increase in the conductor of the inducing character. For an even number it costs nothing.

This concerns the specified orbit family, not the conductor of a special unitary representation. The local character calculation and orbit optimization are elementary; the spectral reading retains the packet, restriction and exhaustion inputs of the linked notes.

## Statement

Let $E=\mathbf Q(i)$, $n=2^r-1$ with $r\ge3$, $m=(n-1)/2$, $H=SU(I_n)$. Take $k\ge3$ distinct primes $p\equiv-1\bmod 4n$. Keep the infinity type, powers $\lambda^{m-j}$, $0\le j<n$, and selected unit characters of exact order $n$ from the Gaussian construction. Allow arbitrary selected rotation orbits, and vary the unit character and the packet member at 2, with no new prime. Keep all other finite unit characters trivial. Require $\lambda$ trivial on base idèles. Write $c$ for the exponent of the conductor of $\lambda_2$ with respect to $\pi=1+i$, **not** 2. Set
$$
U_k=\begin{cases}
(n^k+n)/(n+1)& k\text{ even},\\
(n^k+1)/(n+1)& k\text{ odd}.
\end{cases}
$$
The largest multiplicity of one restricted tensor with $c\le C$, for $C\ge2$, is

| Length | Dyadic budget | Maximum |
|---|---|---|
| even | any | $U_k$ |
| odd | $2\le C<2r+2$ | $U_k-1$ |
| odd | $C\ge2r+2$ | $U_k$ |

The bound is uniform in the selected primes. One choice of the dyadic member at the lowest conductor realizes the even optimum and the odd near-optimum for **all** lengths. A second, fixed, more ramified choice realizes the odd optimum. At $n=31$, eight selected primes give 26,652,844,921 copies already at $c=2$. For seven primes the maximum jumps from 859,769,190 to 859,769,191 at $c=12$. The numerical coincidence with the [fixed-zero-label problem at eight primes](FIELD-CUT-ORBIT-REFEREE.md) does not identify the local data.

## How much can a dyadic line remember?

Write $\mathcal O=\mathbf Z_2[i]$. By Gaussian principality the selected characters kill both $i$ and $1+i$ (their classes have order dividing four), so the prescribed infinity character forces
$$
\lambda_2(i)=-1,\qquad\lambda_2(\pi)=-i .
$$
Conversely any character on $\mathcal O^\times$ killing $\mathbf Z_2^\times$ and taking $i$ to $-1$ extends by the principal-ideal formula in the Gaussian note. Its value at $\pi$ is the one displayed and its restriction to the base is trivial. This gives the same infinity type and leaves all split ratios of infinite order, by their nonzero Gaussian prime valuation up to a root of unity.

For $C\ge2$, put $h=\lfloor C/2\rfloor$. There is an explicit direct product
$$
\mathcal O^\times/\big(\mathbf Z_2^\times(1+\pi^C\mathcal O)\big)
=\langle i\rangle\times\langle-1+2i\rangle
\simeq C_2\times C_{2^{h-1}} .
$$
In fact the units modulo $\pi^C$ number $2^{C-1}$, and the rational units in them number $2^{\lceil C/2\rceil-1}$. For $a+bi$ with $a$ odd and $b$ even, triviality in the quotient is equivalent to $2^h\mid b$: necessarily the imaginary part is divisible by this power, and at odd $C=2h+1$ one may adjust the rational approximation by $2^h$ to match the parity of $b/2^h$. Squaring doubles the imaginary part times an odd number and keeps the real part odd. Thus the second generator has the stated order and its powers cannot represent $i$ even modulo $\pi^2$. This proves the decomposition. At exponent one the forced unit value is impossible.

Consequently the order $L$ of the **whole** local character is a power of two, divisible by four, with maximum
$$
                        L_{\max}=\max(4,2^{h-1}).
$$
The value at $\pi$ is important here. The maximum is attained by taking a faithful character on the second factor together with the prescribed first one.

## The label calculation

The dyadic line types are indexed by $j\bmod L$ where present. Their multiplicities form a consecutive interval of excess one above the common floor, read cyclically. Since $n$ is odd this interval is nonempty and proper. Thus no nontrivial determinant twist preserves the local parameter: any preserving twist would be a translation of this list. In particular there is only one dyadic mark in the local twist orbit for a given restriction.

The pulled-back mark $b$ may be **any even word constant on equal types**. Indeed each orthogonal multiplicity space supplies one reflection bit, repeated on its global positions, and the scalar condition on this pure form is exactly even total weight. By the same determinant Fourier and twisted pole arguments as in the Gaussian note, the tensor multiplicity counts selected words summing to $a=t+b$, with $t_j=(j+m)\bmod2$. No competing-support argument there requires a zero dyadic mark: the split ratios, distinct infinity lines and local determinant-overlap argument persist. The central character and the compact member are unchanged.

First choose $b=t$, always permitted since $L$ is even. Use the common orbit $B\setminus\{0\}$ of a binary rotation subspace of size $2^r$ as in the sharp bound. Target zero gives $(n^k+n(-1)^k)/(n+1)$, proving the even optimum and the odd lower bound at minimal conductor.

For odd $k$ equality in the sharp bound requires a nonzero $a$ in such a subspace $B$. If $L<n$, then $L\le2^{r-1}$ and $n-L\ge r$. Both $b$ and $t$ have period $L$ wherever the indices are in range. Therefore the cyclic difference $a+T^La$ has at least $r$ consecutive zero coordinates, where $T$ denotes rotation. It belongs to $B$. A word in a shift-invariant space of dimension $r$ with $r$ consecutive zeros is identically zero: apply the characteristic polynomial of the invertible shift to propagate in both directions. But every nonzero word in $B$ has full period $n$, a contradiction. This also covers noncanonical choices of the maximizing subspace.

Finally $L>n$ is possible precisely at budget $C\ge2r+2$. Then the dyadic positions are distinct and $b=t+a$ is permitted for every nonzero $a\in B$. This realizes the odd optimum and proves sharpness.

## Short checks

The first loop works modulo a fixed power of two, so no large Gaussian integers are needed. The second checks the truncated-period obstruction on sample primitive cycles.

~~~python
for C in range(2,19):
    a,b,j = 1,0,0
    while True:
        a,b = (-a-2*b)%65536,(2*a-b)%65536
        j += 1
        if b % (1 << (C//2)) == 0: break
    assert j == 1 << (C//2-1)
for r,P in [(3,11),(4,19),(5,37),(6,67),(7,131),(8,285)]:
    n = (1<<r)-1
    X,x = [],1
    for _ in range(n):
        X.append(x&1)
        x <<= 1
        if x>n: x ^= P
    for j in range(n):
        for h in range(2,r):
            L = 1<<h
            assert any(X[(i+j)%n] != X[(i+j+L)%n] for i in range(n-L))
assert (31**8+31)//32 == 26652844921
assert (31**7-31)//32 == 859769190
~~~
