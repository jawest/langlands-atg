# A rank-78 witness for binary depth five

In the [inherited primitive-tame quotient-point model](eventual-marked-depth.md), let the coefficient prime be 2, the base cardinality be 3, and the extension-degree difference have valuation two. The exact minimum depth is five in every rank at least 78, over any finite unramified extension of Z₂. This improves the sufficient rank 125; it does not establish the first rank of equality.

Work in A = Z₂[z]/(z^78) with T(z)=3z+3z²+z³. Set v=16+8z^9+4z^27+2z^44+z^53. Use the polynomial b whose coefficient-to-exponents list is reproduced below. For all i≥0 the full product b T^i(v) is congruent modulo 32 to 16 binom(i,4) z^77. To see this, verify i=0,…,7 and check T^8(v)-v belongs to the substitution-stable monomial ideal Q=(32,16z^24,8z^40,4z^58,2z^68). The first degrees of b modulo 2,4,8,16,32 are 62,44,28,20,0, so multiplying each generator of Q by b kills it modulo 32. The parity of binom(i,4) is periodic of period eight. In particular all shifted orbit generators z T^i(v) and all doubled ones are annihilated by f(a)=[z^77]ba modulo 32.

For the geometric realization, apply the construction of the linked note: with X the raw monodromy operator on J, add the full images of 2(T^i v)(X) and kernel images of (T^i v)(X) to 32J. The finite orbit span is stable both ways by the integral transport annihilator. The kernel images ensure descent of the doubled generators on the full geometric kernel, not just a chosen line. The exact test is L=32A+(2,z)I with I the transported orbit ideal, and the marked lift is 2v. The normalization unit is trivial on its reduced marked orbit because z kills that orbit. Thus f(T^4v-v)=16 mod 32 shows the marked difference is nonzero modulo 2L. The same parity calculation treats any starting exponent and any difference of valuation two. The absolute lower bound and rank shift of the linked note give the stated equality.

## Exact arithmetic replay (Python 3)

~~~python
n = 78
rows = {1:[62], 2:[44,45], 4:[29,34,36,37,39,41,42],
        8:[25,27,30,31,32], 12:[28],
        16:[0,1,2,3,8,9,10,13,15,21,22,23], 24:[20]}
b, v = [0]*n, [0]*n
for c, indices in rows.items():
    for j in indices:
        b[j] = c
for j, c in [(0,16),(9,8),(27,4),(44,2),(53,1)]:
    v[j] = c

def substitute(a):
    t = [0]*n
    for c in reversed(a):
        t = [c] + [(3*t[j-1] + (3*t[j-2] if j>=2 else 0)
                   + (t[j-3] if j>=3 else 0)) % 32 for j in range(1,n)]
    return t

a = v[:]
for i in range(8):
    product = [sum(b[j]*a[k-j] for j in range(k+1)) % 32 for k in range(n)]
    assert product == [0]*77 + [16 if i>=4 else 0]
    a = substitute(a)
for exponent, modulus in [(24,32),(40,16),(58,8),(68,4),(78,2)]:
    assert all((a[j]-v[j]) % modulus == 0 for j in range(exponent))
for exponent, coefficient in [(24,16),(40,8),(58,4),(68,2)]:
    assert all(b[j]*coefficient % 32 == 0 for j in range(n-exponent))
~~~
