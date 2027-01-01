# One auxiliary label and the sharp special-unitary bound

**Finite theorem, with a conditional spectral application.** The counting problem changes dramatically if the auxiliary packet member can be chosen once at the outset. For instance in dimension 31 with eight varying primes the [fixed Gaussian prescription](FIELD-CUT-ORBIT-REFEREE.md) gives at most 859,769,191 copies. With a separately chosen auxiliary component the maximum becomes **26,652,844,921**. The additional place is not one of the eight. These are not bounds on unrestricted automorphic multiplicities.

## The bound and all maximizers

Fix odd $n\ge3$. In the even-weight subspace $W$ of $\mathbf F_2^n$ choose $k$ cyclic rotation orbits $A_i$ with repetition allowed, counting each distinct vector in an orbit once. Let $N(a)$ count the words with sum $a\in W$. Then
$$
N(a)\le U_k=\begin{cases}
(n^k+n)/(n+1)& k\text{ even},\\
(n^k+1)/(n+1)& k\text{ odd}.
\end{cases}
$$

**For every $k\ge3$, equality holds precisely as follows:**

1. $n=2^r-1$ and all $A_i$ are the same orbit $B\setminus\{0\}$ for a binary subspace $B$ of size $2^r$.
2. For even $k$ take $a=0$; for odd $k$ take any $a\in B\setminus\{0\}$.

Such an orbit always exists at these lengths: order the nonzero elements of $\mathbf F_{2^r}$ by powers of a generator and evaluate all binary linear functionals on that list. Each nonzero word has even weight $2^{r-1}$, and multiplication cyclically permutes the nonzero functionals transitively. For $k=1$ the bound just means membership; for $k=2$ equality needs two identical full orbits and target zero (sum the two translated sets to see this).

### Proof

A shorter orbit costs a factor of at least three in its size; for $k\ge2$ one *other* letter is forced by all the rest, giving at most $n^{k-1}/3<U_k$. Hence take full orbits. Each has sum zero since the starting vector has even weight.

Recall the [moment bound](FIELD-CUT-ORBIT-REFEREE.md#4-when-at-least-two-letters-disappear-in-a-primitive-projection). For a full orbit $A$ and uniform character $\chi$ of $W$ write $Y=\sum_{x\in A}\chi(x)$. Orthogonality gives $\mathbf E Y^2=n$, and $1\le Y^2\le n^2$ by oddness. Write $L_s(x)$ for the chord of $x^{s/2}$ on $[1,n^2]$. Thus
$$
N(a)\le\mathbf E\prod_i|Y_i|\le\frac1k\sum_i\mathbf E|Y_i|^k
\le L_k(n)=\frac{n^k+n}{n+1}.
$$
Here we used Fourier inversion and pointwise arithmetic–geometric mean. Rounding down proves the bound. For odd $k$ the rounding slack is $(n-1)/(n+1)$, so strict convexity alone is insufficient.

**Fourth moment rigidity.** Put $D_A=L_4(n)-\mathbf E Y^4$. This is a nonnegative integer: $L_4(n)=n^3-n^2+n$, and the fourth moment counts zero-sum quadruples. It vanishes just when $|Y|$ only takes values $1,n$. The latter value occurs exactly on characters trivial on $B=\langle A\rangle$ (the negative constant is impossible by the zero sum). Its probability must be $1/(n+1)$ by the second moment. Thus $|B|=n+1$ and $A=B\setminus\{0\}$. Conversely that orbit has precisely these two absolute values.

For even $k\ge4$ equality therefore forces every orbit to have this form. For odd $k\ge5$ use the stronger inequality
$$
L_k(x)-x^{k/2}\ \ge\ n^{k-4}(L_4(x)-x^2).
$$
Indeed for $h=k-4$ and $y=\sqrt{x}$ this says $x^2(n^h-y^h)/(n^2-y^2)\ge(n^h-1)/(n^2-1)$ away from the right endpoint. Factor the quotient as $\sum_{j=0}^{h-1} n^{h-1-j}y^j/(n+y)$; after multiplying by $y^4$ every term increases on $[1,n]$. One nonzero deficit now costs at least $n^{k-4}/k\ge1$ for $n\ge5$, more than the rounding slack. At three every full orbit already has the required form.

Two different spans of size $n+1$ would give at most $(n+1)/2$ solutions for those two slots with all others fixed, by intersection of affine subspaces. Even after multiplying by $n^{k-2}$ this is strictly below $U_k$. Thus all orbits coincide.

**Three slots.** In a sum $A+C+D=a$, each $x\in A$ allows at most $n$ pairs, with $n$ possible only if $C=a+x+D$. There is at most one such $x$, since odd sets have no nonzero translation period. Hence attaining $1\cdot n+(n-1)^2=U_3$ requires such an $x$; summing the translated set gives $a=x$ and $C=D$. Permuting the slots gives $A=C=D$ and $a\in A$. Every difference $a+x$, $x\in A$ distinct from $a$, therefore occurs exactly $n-1$ times as an ordered sum from $A$. By rotation this holds for every nonzero difference. There are $n$ such differences by counting pairs. Moreover $A+A$ is closed under addition: for any two differences $u,v$, the subsets of $A$ remaining in $A$ on translation by $u,v$ each have size at least $n-1$ and so intersect. Consequently $A+A$ is a subspace of size $n+1$; $A$ lies in a coset, which must contain zero by the odd zero sum.

Finally, for the common punctured subspace the answer vanishes outside $B$ and on $B$ equals
$$
\frac{n^k+(-1)^k((n+1)\mathbf 1_{a=0}-1)}{n+1}
$$
by the character sums $n,-1$. This proves sufficiency and the claimed choice of target.

## What changes arithmetically?

In [the construction over a CM pair](FIELD-CUT-SU-OTHER-FIELDS.md), §§2–4, keep the Hecke character and the auxiliary inert prime fixed. For degree $d=[F:\mathbf Q]$ the compact contribution is $dt$, with $t_j=(j+(n-1)/2)\bmod2$. The auxiliary local character has order greater than $n$, hence no translation stabilizer on the interval of $n$ lines. All even labels are relevant there. Choose its label $b=dt+a$ in formula (4). The remaining condition is exactly the sum above, with no rotation factor at the auxiliary place. All maximizing orbits are full, so there is no selected-place splitting. The same auxiliary member works for **all** $k$ of a fixed parity. In fact the zero target realizes the stated return count for every $k$, just one below the optimum at odd $k$.

Under precisely the packet, restriction and exhaustion inputs of that construction, this is the sharp maximum for one tempered adelic tensor in that family, varying the auxiliary label and selected orbits. It is not a comparison at identical conductor with the original Gaussian family. The finite equality classification uses no automorphic input.

## Small check

A direct triple convolution over one orbit, justified as an equality test by the three-slot argument:

~~~python
for n in (3, 5, 7, 9, 11):
    best = 0
    for w in range(1 << n):
        if w.bit_count() % 2: continue
        A = {((w << j) | (w >> (n-j))) & ((1 << n)-1) for j in range(n)}
        if min(A) != w: continue
        f = [0]*(1 << n)
        for x in A:
            for y in A: f[x ^ y] += 1
        best = max(best, max(sum(f[z ^ x] for x in A) for z in range(1 << n)))
    assert best == {3:7, 5:13, 7:43, 9:25, 11:31}[n]
assert (31**8 + 31)//32 == 26652844921
~~~
