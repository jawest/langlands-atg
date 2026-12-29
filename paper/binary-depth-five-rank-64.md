# A rank-64 witness for binary depth five

**Rank 64 attains exact depth five** at \(p=2,\ B=3,\ v_2(j)=2\), over \(\mathbf Z_2\) and every finite unramified coefficient extension. The [published monotonicity theorem](eventual-marked-depth.md) therefore gives exact depth five for every rank \(n\ge64\). This does not establish the first rank of equality.

### New generator

In \(A=\mathbf Z_2[z]/z^{64}\), take
\[
\begin{aligned}
v={}&z^{52}+2(z^{36}+z^{37})+4z^{27}+8z^{18}\\
&+16(1+z+z^2+z^3+z^6+z^8+z^{11}+z^{12}).
\end{aligned}
\]

The changed coefficient-two layer and the freely chosen coefficient-sixteen layer escape the previous five-term obstruction. The generator can be found by staged ideal reduction with an affine final binary layer.

### Exact detector

Define \(f(a)=[z^{63}]ba\), with the following nonzero coefficients of \(b\).

| Coefficient | Exponents |
|---:|---|
| 1 | 39 |
| 2 | 29, 30, 31, 32, 33 |
| 4 | 19, 25, 26, 27 |
| 8 | 5, 9, 13, 17, 20, 24 |
| 12 | 21, 23 |
| 16 | 0, 8, 10, 11 |
| 24 | 3 |

For \(T(z)=3z+3z^2+z^3\), the full polynomial identity is
\[
\boxed{bT^iv\equiv16\binom i4z^{63}\pmod{32A}.}
\]

Direct substitution verifies the first eight powers. For all remaining powers, the calculation gives
\[
T^8v-v\in Q=(32,16z^{32},8z^{42},4z^{52},z^{64}).
\]
This ideal is substitution-stable. The first nonzero degrees of \(b\) modulo \(2,4,8,16,32\) are \((39,29,19,3,0)\). The corresponding degree sums in reverse order are
\[
(64,64,52,42,32)+(0,3,19,29,39)
=(64,67,71,71,71).
\]
Hence \(bQ\subseteq32A\), proving period eight and the boxed identity for the entire orbit.

### Geometric realization

With \(X=N_J\), \(K=\ker\rho\) the full primitive quotient kernel, and \(V_i=(T^iv)(X)\), take
\[
\Lambda=32J+\sum_{i=0}^{63}2V_i(J)+
\sum_{i=0}^{63}V_i(K).
\]

The integral transport annihilator gives two-sided stability. Flatness follows from the inherited inclusion. On the entire kernel, \(2V_i|_K\) is twice an included map, giving genuine quotient-point descent.

The exact test is \(L=32A+(2,z)I\), where \(I\) is the transported orbit ideal. The detector identity gives \(f(L)\subseteq32\mathbf Z_2\), while
\[
f(T^4v-v)\equiv16\pmod{32}.
\]
Consequently \(2(T^4v-v)\notin2L\). The normalization unit disappears on the marked reduction, and the periodic detector separates every extension-degree difference of valuation two.


## Exact replay (Python 3)

~~~python
n = 64
v, b = [0]*n, [0]*n
for c, indices in [[1,[52]],[2,[36,37]],[4,[27]],[8,[18]],[16,[0,1,2,3,6,8,11,12]]]:
    for j in indices:
        v[j] = c
for c, indices in [[1,[39]],[2,[29,30,31,32,33]],[4,[19,25,26,27]],[8,[5,9,13,17,20,24]],[12,[21,23]],[16,[0,8,10,11]],[24,[3]]]:
    for j in indices:
        b[j] = c

def substitute(a):
    t = [0]*n
    for c in reversed(a):
        t = [c] + [(3*t[j-1] + (3*t[j-2] if j>=2 else 0)
                   + (t[j-3] if j>=3 else 0)) % 32 for j in range(1,n)]
    return t

a = v[:]
for i in range(8):
    assert [sum(a[k]*b[j-k] for k in range(j+1)) % 32
            for j in range(n)] == [0]*63 + [16 if i>=4 else 0]
    a = substitute(a)
for k, m in [(32,32),(42,16),(52,8),(64,4)]:
    assert all((a[j]-v[j]) % m == 0 for j in range(k))
for k, m in [(32,16),(42,8),(52,4)]:
    assert all(c*m % 32 == 0 for c in b[:n-k])
~~~
