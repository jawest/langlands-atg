# How often is a locally allowed tensor missing?

Fix the CM pair and the definite Hermitian space in [One parameter, three outcomes](FIELD-CUT-SU-ONE-PARAMETER.md). Keep the cyclic order at all $k$ selected primes and the outside choices giving target zero. Vary the tensor uniformly among the **distinct restricted tensors**, not among their upstairs labels or their automorphic copies. As $k$ increases, the construction uses a new parameter. This is not a density over all automorphic parameters or over levels.

**Answer.** The missing fraction tends to **zero in every odd rank and one half in every even rank**. After the elementary even-rank obstruction is removed, there is a sharp exponential rate in every rank. In rank four the exact fraction is
$$
 \frac{11^k-9^k+10^k-6^k+8^k}{2\cdot 11^k}.
$$
It approaches one half from **above**, although the elementary obstruction alone approaches one half from below. In rank five the exact fraction is
$$
 \frac{3k5^{k-1}+6\binom{k}{2}5^{k-2}+3\binom{k}{3}5^{k-3}}{8^k}.
$$
These formulas hold for $k\ge 2$. All finite counting below is elementary. Its spectral interpretation assumes exactly the inputs of the linked construction.

## The quotient that survives adding many local choices

Let $W$ be the even words in $\mathbf F_2^n$, $n\ge3$, with cyclic shift $T$. A letter is an orbit $O$ together with one of $n/|O|$ colors. Let $D$ count the letters. For a string of letters, the attainable sums are
$$
 S=O_1+\cdots+O_k\subset W.
$$
Multiplicity vanishes exactly when $0\notin S$. A color affects the identity of the tensor but not this test.

Put $B=(T-1)W$, $Q=W/B$. Each orbit has constant image in $Q$, so a nonzero total in $Q$ forbids occurrence. For odd $n$, $Q=0$: the only invariant even word is zero. For even $n$ the kernel is one-dimensional and $Q$ is detected by the parity of the entries in odd positions. Rotation swaps the two halves, which have the same parity. Both parities occur. If $D_0,D_1$ count their letters, the exact number excluded by this test is
$$
 P_k=(D^k-(D_0-D_1)^k)/2.
$$
Set $P_k=0$ in odd rank. Write $Z_k$ for the number missing and $A_k=Z_k-P_k$ for the extra absences.

For each maximal proper $T$-invariant subspace $H$ of $B$ (maximal by inclusion), set
$$
 V_H=\{x\in W:(T-1)x\in H\},\qquad
 R_H=\sum_{O\subset V_H} n/|O|,\qquad R=\max_H R_H.
$$
Then $0<R<D$ and
$$
                        \lim_{k\to\infty} A_k^{1/k}=R.
$$

**Upper bound.** The translation stabilizer of $S$ is $T$-invariant and lies in $B$ since $S$ lies in one coset. For an extra absence it cannot be $B$. Choose $H$ containing it as above. If a new letter does not increase the size of a running sumset, all translates by members of its orbit coincide. Their differences stabilize that sumset and therefore the final one. In particular $(T-1)x\in H$ for the representative $x$. There are at most $|B|-1$ strict increases starting from $\{0\}$. Thus for some $H$ all but at most $|B|-1$ letters belong to $V_H$, giving $A_k=O_n(k^{|B|-1}R^k)$.

**Lower bound.** Fix a maximizing $H$. If $V_H$ maps onto $Q$, take one fixed letter outside $V_H$ in the first position and the rest inside. No sum is zero even modulo $V_H$. For $Q=0$ there are $R^{k-1}$ choices. For $|Q|=2$ both parities occur inside, so asymptotically half the choices cancel the first parity. Otherwise $Q$ has order two and $V_H\subset B$. In this case $V_H=B$: indeed $B/(T-1)B$ has dimension at most one by rank-nullity, so if $(T-1)B$ is not contained in $H$, maximality gives $(T-1)B+H=B$ and hence $W=B+V_H$, a contradiction. Now $B/H$ has order two and each orbit in $B$ is constant modulo $H$. Asymptotically half the $R^k$ strings in $B$ sum outside $H$, hence are extra absences. This proves the rate and the limiting fractions.

## Prime ranks

For $n$ an odd prime let $a$ be the order of 2 modulo $n$. The shift on $W$ has minimal polynomial $1+X+\cdots+X^{n-1}$: identify the regular module with $\mathbf F_2[X]/(X^n-1)$ and take the augmentation ideal. The nontrivial roots fall into Frobenius orbits of length $a$. Thus every maximal invariant quotient has dimension $a$, and $T-1$ is invertible. All nonzero orbits have length $n$, so
$$
 D=n+(2^{n-1}-1)/n,\qquad R=n+(2^{n-1-a}-1)/n.
$$
For instance $(D,R)$ equals $(4,3),(8,5),(16,9)$ for $n=3,5,7$.

## Two small exact tests

In rank four the parity-one orbit is a whole coset of $B$. As soon as it is used, parity is sufficient. Inside $B$ there are four colors each for zero and the constant one word, and two for the alternating pair. Odd use of the pair always misses, giving $(10^k-6^k)/2$. Positive even use gives both constant words as possible sums. Without that pair exactly half the $8^k$ strings miss. Adding $P_k$ proves the formula.

In rank five ignore the five colors of zero. The three remaining orbits are the adjacent pairs, diagonals and weight-four words. For one, two, three and four nonzero slots the numbers of ordered orbit strings missing zero are $3,6,3,0$. Once four are present the sumset is actually all of $W$: this follows from the finite check below, not from containing zero alone. Further additions preserve fullness. Choosing the nonzero slots proves the formula.

~~~python
from itertools import product

def orbits(n):
    unseen = {x for x in range(1, 1 << n) if x.bit_count() % 2 == 0}
    while unseen:
        x = min(unseen)
        o = set()
        while x not in o:
            o.add(x)
            x = ((x << 1) % (1 << n)) + (x >> (n-1))
        unseen -= o
        yield o

def sums(word):
    s = {0}
    for o in word:
        s = {x ^ y for x in s for y in o}
    return s

os = list(orbits(5))
for j, count in enumerate([3, 6, 3, 0], 1):
    sets = [sums(w) for w in product(os, repeat=j)]
    assert sum(0 not in s for s in sets) == count
    if j == 4:
        assert all(len(s) == 16 for s in sets)
~~~
