# One prime over 23 realizes every matching in every odd rank

Fix $F=\mathbf Q(\sqrt3)$, $E=F(i)=\mathbf Q(\zeta_{12})$, and the definite group $G_n=U_{E/F}(I_n)$, with $n=2m+1\ge3$. Fix **one** of the two places $v$ of $F$ above 23, once for all ranks.

**Claim on the generic packet theorem.** Prescribe two arbitrary dominant integral highest weights for the two compact real groups. Add $(m,m-1,\dots,-m)$ to each to get strictly decreasing lists $A,B$. Prescribe **any bijection** $p$ of their positions. There are $n$ Hecke characters $\chi_j$ of $E$, trivial on the base idèles and unramified at finite places away from $v$, with at most tame conductor at $v$, such that:

* Their exponents in units of $z/\bar z$ at the two oriented complex places are $(A_j,B_{p(j)})$.
* The resulting sum of lines has a cuspidal automorphic member on this very form with the two prescribed compact weights, hyperspecial away from $v$ at finite places. The member occurs once.

Moreover **23 is minimal in residue norm** for this universal assertion allowing at most a single finite prime of tame conductor. This refers to conductor of the inducing characters, not a claim about depth-one invariants of every local packet member. It is a construction of actual line parameters, not a solution for arbitrary irreducible $n$-dimensional inputs. No new claim about priority is intended.

## 1. The packet calculation

The spectral theorem used here is [Chen–Zou, JEMS 27 (2025), Theorem 2.6](https://ems.press/content/serial-article-files/51452?nt=1#page=12), in Case U1, with its quasi-split inputs. Compare the generic pure-inner case of [KMSW, Theorem 5.0.5](https://www.math.uni-bonn.de/people/kaletha/unitary.pdf#page=206), [Mok §2.5](https://arxiv.org/pdf/1206.0882#page=32) for the finite tempered packet bijection and trivial generic global sign, and [Atobe, Theorem A.4](https://arxiv.org/pdf/1610.07794#page=45) for the compact real labels. These are applications of the classification, not an independent proof of it. No conjectural GL correspondence or December release is required.

Indeed $E/F$ is unramified everywhere finite by the absolute discriminants $144=12^2$. At finite inert places the determinant difference $(-1)^m$ relative to the standard quasi-split form is a unit norm. The global pure twist is given by the isometry torsor. All lines are conjugate orthogonal by trivial restriction to the base, and regularity at either embedding makes the global characters distinct. Their sum is a generic discrete parameter, with no Arthur string of length greater than one. Generic refers to the parameter; the selected representation need not be generic.

Write $d_j=(j-1)+(p(j)-1)\bmod2$, indexing from one. This is the product in sign bits of the two compact labels: the positive compact signature assigns alternating signs in decreasing order, up to the same common sign at both places. Thus $d$ has even sum. Reversing an ordering leaves each positional parity unchanged for odd $n$.

At split finite places there is one GL member. At inert places the whole local characters are determined by their restrictions to units, since a common uniformizer belongs to the base. Group equal characters into blocks $C$. The local component group before dividing by the fixed dual center has one determinant bit per block, from $O_{|C|}$. The central minus has coordinates $|C|\bmod2$. A global line flip gives one reflection in its block. Thus local characters on the quasi-split form pull back bijectively to the even-sum vectors constant within every block. Outside $v$ there is only the scalar block at inert places, so no correction, and the member is spherical. It follows that there is exactly one occurring tensor for a fixed global list of this kind if and only if
$$
        \chi_{j,v}=\chi_{k,v}\quad\Longrightarrow\quad d_j=d_k .       \tag{1}
$$
Otherwise none occurs. Here $\chi_{j,v}$ denotes the character at the unique place of $E$ over $v$. The sum-zero condition on $d$ handles the center automatically. Compactness at infinity gives anisotropy, so occurrence is cuspidal. Different unordered sets of global characters give different tensors by GL isobaric uniqueness applied to the good standard classes.

## 2. The two colors

Orient the embeddings by $\zeta_{12}\mapsto\zeta_{12},\zeta_{12}^5$. Work on the norm-one torus $D$, pulling its characters back by $x\mapsto x/x^c$. Its global norm-one units are $\mu_{12}$. Its class number is one: the Minkowski bound $18/\pi^2<2$ makes every ideal of $E$ principal, and a prime generator divided by its conjugate supplies each split valuation generator on $D$. Thus the real data and finite compact characters extend uniquely exactly when their product kills $\mu_{12}$. This also follows from the [general class-number calculation](FIELD-CUT-U3-CONDUCTOR-COUNT.md).

The rational prime 23 splits in $F$ and is inert in $\mathbf Q(i)$, since $23\equiv-1\bmod12$. At the selected place the residue norm-one group is cyclic of order 24; reduction embeds $\mu_{12}$ as its subgroup of index two. Let
$$
 r_j=-A_j-5B_{p(j)}\pmod{12}.
$$
This is the required exponent of the finite character on $\zeta_{12}$. Choose a generator of the residue group whose square is the reduction of $\zeta_{12}$. Such a square root has order 24 since its square has order 12. Use the exponent
$$
                        [r_j]_{0,\ldots,11}+12d_j\pmod{24}             \tag{2}
$$
on this generator. The restriction is correct, and equality of exponents forces equality of the two bits. The finite choices therefore satisfy (1). This is the whole construction. No auxiliary split place is needed. Via algebraic class field theory it also gives geometric line systems at each coefficient prime. When the two shifted lists differ even as unordered sets, standard base change from $\mathbf Q(i)$ is impossible, by the two distinct infinitesimal types over its chosen embedding.

**Minimality.** Take both shifted lists to have distinct entries all divisible by 12 and exchange positions 1 and 2, leaving the rest fixed. The required bits are $1,1,0,\ldots,0$. No split place supplies a correction. For an inert place of residue characteristic greater than three the residue norm-one group contains the injective image of $\mu_{12}$, so $12\mid q+1$. For $q<23$ this leaves only $q=11$, where restriction determines the entire tame character. The prescribed residues are zero, so the local characters all agree. At the unique primes over 2 and 3 the residue norm-one groups have orders 3 and 4, respectively, and the reduction of $\mu_{12}$ is onto in each case. The same argument applies. Hence (1) fails at every smaller candidate. Replacing a tame conductor bound by arbitrary wild ramification changes this conclusion.

## 3. Exact counts for a matching

More generally, at a single inert place of residue characteristic prime to 6 allow conductor exponent at most $s\ge1$ on each character. Each residue $r$ has $a=(q+1)q^{s-1}/12$ extensions. For each $r$ let $u_r,w_r$ count indices with residue $r$ having bit zero and one respectively. Equal local characters are forbidden only between opposite bits in the same residue class.

The number of occurring tensors for this prescribed matching is
$$
 \prod_{r\bmod12}\ \sum_{j=0}^{u_r}
       {u_r\brace j}\,(a)_j\,(a-j)^{w_r}.                            \tag{3}
$$
Here the braces denote Stirling numbers of the second kind, $(a)_j$ is the falling factorial, terms with $j>a$ are omitted, and $0^0=1$. Partition the zero-bit indices according to equality of their local characters, assign distinct colors to the resulting $j$ classes, then choose independently among the other $a-j$ colors for the one-bit indices. This proves (3). In particular at 23 and conductor exponent one, a residue class using both bits has exactly two choices; a class using one bit has $2^{u_r+w_r}$.

At fixed rank and fixed matching, of the $a^n$ candidates the fraction rejected is at most
$$
        \frac{\sum_r u_rw_r}{a}\le\frac{\lfloor n^2/4\rfloor}{a}
$$
by a union bound over opposing pairs. This tends to zero with the conductor bound. It is not a density assertion for general automorphic representations.

For two lists all of whose entries are multiples of 12, at 23 exactly $R=(m+1)!m!$ of the $n!$ matchings preserve positional parity. Each contributes $2^n$. Every other matching uses both bits since $n$ is odd and the sum is even, and contributes two. Thus the exact total is $2^nR+2(n!-R)$.

| Rank | Occurring tensors | Candidate character lists |
|---:|---:|---:|
| 3 | 24 | 48 |
| 5 | 600 | 3,840 |
| 7 | 28,224 | 645,120 |
| 9 | 2,194,560 | 185,794,560 |

These are counts for the stated family only, without weights from dimensions of invariant vectors. Rank three specializes to the middle-character test.

~~~python
from itertools import permutations, product
from math import factorial as fac
for n in (3,5,7):
    m=n//2
    total=0
    for p in permutations(range(n)):
        d=[(i+p[i])%2 for i in range(n)]
        assert sum(d)%2==0
        total += sum(all(len({d[i] for i in range(n) if x[i]==color})<=1
                         for color in (0,1))
                     for x in product((0,1),repeat=n))
    R=fac(m+1)*fac(m)
    assert total==2**n*R+2*(fac(n)-R)
    print(n,total)
~~~
