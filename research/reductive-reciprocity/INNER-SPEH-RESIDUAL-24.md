# Twenty-four residual companions in dimension eight

**Conditional classification at precision one.** For the signed length-four example below there are exactly **24** global linear conjugacy classes of representations with the same matrix image and the same kernel as the specified reduction, and isomorphic to it on every decomposition group over $\mathbf F_9$. Unlike the [fixed-diagonal count](INNER-SPEH-COMMON-IMAGE.md), the diagonal representation is not prescribed. Six classes come from choosing the Kummer direction for each of four inequivalent diagonal types.

The arithmetic inputs are the first-stage integral localization and signed coordinates in the notes below. This is a count of residual Galois representations, not automorphic multiplicities. Lifting these markings to higher precision is a separate problem.

## 1. The residual example

Use the signed seed and the first integral parity correction of [INNER-SPEH-THREE-BOUND.md](INNER-SPEH-THREE-BOUND.md), lines 49–70, with the integral localization input of [INNER-SPEH-RELATIVE-CUP.md](INNER-SPEH-RELATIVE-CUP.md), lines 28–45.

Write $k=\mathbf F_9=\mathbf F_3[j]$, with $j^2=-1$. Take
$$
 r=\begin{pmatrix}0&-1\\1&0\end{pmatrix},\qquad
 s=\begin{pmatrix}1&0\\0&-1\end{pmatrix},\qquad H=rs .
$$
The three matrices are pairwise anticommuting, with
$$
                     s^2=H^2=I,\qquad r^2=-I .
$$

Choose the two permissible torsion parameters
$$
                         A=1+j,\qquad B=-1-A.
$$
In the six residual coordinates of §9.1 of [the paper](jl-monodromy/jl-monodromy.pdf), the three adjoint components of the first parity correction are
$$
\begin{aligned}
 p_s&=j(A-1)(1,1),\\
 p_H&=-(A+1)(1,1),\\
 p_r&=jA(1,-1).
\end{aligned}
$$
Put
$$
                 c_s=-1,\qquad c_H=1-j,\qquad c_r=-1+j.
 \tag{1}
$$
The three one-dimensional residual image axes are therefore
$$
                 k_s=\mathbf F_3c_s s,\qquad
                 k_H=\mathbf F_3c_H H,\qquad
                 k_r=\mathbf F_3c_r r .
$$
Write $M=k_s\oplus k_H\oplus k_r$.

This is a permissible first correction of the actual JL construction. The torsion variations change neither rational special local class. This uses the unrestricted first parity correction, not the subsequent exceptional relative cup condition. For the polynomial variable $x_{\rm pol}$ take $X=x_{\rm pol}^2/3$, even generators $1,X$ and odd generators $x_{\rm pol}/3,x_{\rm pol}X/3$, tensored with the seed lattice. Multiplication by $x_{\rm pol}$ on the odd slots takes the first to $X$ and the second to zero. This makes the shear primitive.

Use the [signed local readings](INNER-SPEH-EXPLICIT-SIGN.md) and [integral directions](INNER-SPEH-RELATIVE-RANK.md). Write $x,y$ for the residual Kummer cocycles of 5 and 17 and take the shear $x+t y$ for any parameter $t\in k\setminus\mathbf F_3$.

### The group in explicit coordinates

Order the four two-dimensional slots by the two heads followed by the two tails, with even before odd in each pair. The residual unipotent radical has the form
$$
 U(X,z)=I+
 \begin{pmatrix}
 0&0&0&0\\
 0&0&0&0\\
 X&zI&0&0\\
 0&X&0&0
 \end{pmatrix},
                  \qquad X\in M,\quad z\in k.
 \tag{2}
$$
All products of the displayed strictly triangular parts vanish.

The residual complement is
$$
 Q=\Delta\times\langle d\rangle,\qquad
 d=\mathrm{diag}(I,-I,I,-I),
$$
where $\Delta=\langle r,s\rangle$ acts by the same seed matrix on all four slots. Write $\omega$ for the character of the second factor.

The conjugation action on (2) is
$$
             (\delta,d^e):(X,z)\longmapsto
                      (\delta X\delta^{-1},(-1)^ez).
$$
Consequently the image is
$$
                    \boxed{\mathscr H=P\rtimes Q,\qquad
                       P=M\oplus k\simeq\mathbf F_3^5.}
 \tag{3}
$$

For completeness, the equality of this group with the actual image uses the following points.

* The residual seed and cyclotomic characters have independent images.
* On the kernel of those two residual representations the first correction is additive.
* Each of its three nonzero coordinate classes remains nonzero on that kernel by restriction and inflation, since the quotient has order prime to three. The three distinct character projectors separate their images. The displayed $\mathbf F_3$-lines are exact because their two Kummer coordinates in each axis are prime-field proportional.
* The scalar shear image is all of $k$ independently of the matrix correction by §7 of the paper.
* Wild normalization supplies the constant $\Delta$, and the central sign $d$ is obtained as in the preceding companion argument, removing any remaining translation.

In particular $P=O_3(\mathscr H)$, of order $243$, is characteristic. The group $\mathscr H$ has order $3888$.

## 2. Reduction of the classification to finite group automorphisms

Let $\rho:G_{\mathbf Q}\to\mathscr H$ be the indicated residual representation.

Any representation with the same literal image and kernel is uniquely
$$
                              \rho'=\alpha\circ\rho
 \tag{4}
$$
for some automorphism $\alpha$ of $\mathscr H$.

Two such markings are globally $k$-linearly conjugate precisely when they differ by an automorphism implemented by the ambient matrix normalizer of $\mathscr H$.

Every complement of $P$ is $P$-conjugate to $Q$. This is Schur–Zassenhaus, or equivalently the vanishing of $H^1(Q,P)$ by averaging. Thus, up to global conjugacy, assume
$$
                              \alpha(Q)=Q.
$$
It then induces an automorphism $\beta$ of $Q$, and a $\beta$-equivariant linear automorphism of $P$.

The character decomposition of $P$ has three distinct multiplicity-one characters
$$
                         \eta_s,\quad\eta_H,\quad\eta_r
$$
coming from the adjoint axes, with product relations $\eta_s\eta_H=\eta_r$, and the distinct multiplicity-two character $\omega$.

The unique multiplicity-two character forces
$$
                                \omega\beta=\omega.
$$
The automorphism $\beta$ preserves $\Delta=\ker\omega$. On this dihedral group it preserves the cyclic rotation subgroup and hence the rotation character $\eta_r$, while possibly swapping $\eta_s,\eta_H$.

After conjugation by an element of $\Delta$, the remaining possibilities for $\beta$ are exactly:

1. the identity or the outer reflection-axis swap on $\Delta$;
2. $d\mapsto d$ or $d\mapsto-d$.

The latter follows from the fact that $d$ is a central involution outside $\Delta$, and the only such elements are $d,-d$.

The three axis maps, once the corresponding permutation is fixed, are independent signs on the three $\mathbf F_3$-lines. The shear map is arbitrary in $\mathrm{GL}_2(\mathbf F_3)$.

These are all the possibilities prior to imposing local conjugacy.

## 3. The swap is excluded by one Frobenius rank test

For these parameters, the squares of the three scalar coefficients are
$$
                        c_s^2=1,\qquad c_H^2=j,\qquad c_r^2=j.
$$
Consequently
$$
 (x c_s s+y c_H H+z c_r r)^2
                           =(x^2+jy^2-jz^2)I
                         \quad(x,y,z\in\mathbf F_3).
 \tag{5}
$$
Since $1,j$ are independent over $\mathbf F_3$, a nonzero such matrix is nilpotent precisely when its support consists of $H,r$ with both coefficients nonzero.

In particular
$$
 \begin{aligned}
              (c_H H+c_r r)^2&=0,\\
              (c_s s+c_r r)^2&=(1-j)I\ne0.
 \end{aligned}
$$
The first matrix has rank one, and the second has rank two.

For full support the square is $I$, not zero.

Take the group element
$$
                         h=U(c_H H+c_r r,0).
$$
From (2),
$$
                            \mathrm{rank}(h-I)=2.
$$
An automorphism swapping the reflection axes sends this element to one with nonzero $s,r$ coordinates and zero $H$-coordinate. For every choice of signs its image has
$$
                          \mathrm{rank}(\alpha(h)-I)=4 .
$$
The arbitrary shear basis change does not change the zero shear coordinate. There is no mixing of axes with the shear character.

Thus the two matrices are not even conjugate over an algebraic closure.

By finite Chebotarev the conjugacy class of $h$ occurs at a good prime. The swap is incompatible with the required local isomorphism there.

**No bad-prime test or Hadamard alignment is needed to exclude the swap for this parameter.**

## 4. The central sign cannot be reversed

Here one must use simultaneous conjugacy, not separate changes of basis for individual elements.

The decomposition group at three projects onto the subgroup of $Q$ generated by its residual seed reflection and $d$. Indeed the seed characters there are $1,\psi\omega$, with $\psi$ the nontrivial unramified quadratic character. The characters $\psi\omega$ and $\omega$ are independent.

The restriction of the scalar Kummer class $x+t y$ at three is nonzero modulo three. The unit coordinate is
$$
             \frac{\log_3 5}{3}
                   +t\frac{\log_3 17}{3},
$$
whose first term is a unit and second term vanishes residually.

The shear coordinate cannot disappear upon restriction to the kernel of the residual seed and cyclotomic actions, since the quotient has order prime to three. Moreover its character on the local residual quotient is $\omega$, distinct from the trivial and $\psi\omega$ characters on the three adjoint axes there.

The character idempotent for $\omega$ therefore shows that the local image contains a nonzero **pure shear** $U(0,z)$.

Now choose any local element projecting to $d$. It is $U(X,z)d$. On the image of the nonzero map $U(0,w)-I$ for a pure local shear, this element acts by $+1$: products of radical differences vanish and the image lies in the even tail. In contrast every element projecting to $-d$ acts by $-1$ on the image of every nonzero pure shear difference. Since the shear subspace is preserved and the shear map is invertible, a single conjugator cannot realize $\beta(d)=-d$.

The test requires simultaneous conjugacy on the decomposition subgroup. It is stronger than elementwise comparison of $d$ and the shear separately.

## 5. The surviving automorphisms

After these two exclusions and the allowed global conjugations, every possible marking has the form
$$
 \boxed{
  \alpha_{\epsilon,B}|_Q=1,\qquad
  \alpha_{\epsilon,B}(X_s+X_H+X_r,z)
       =(\epsilon_s X_s+\epsilon_H X_H+\epsilon_r X_r,\ Bz),
 }\tag{6}
$$
where
$$
                \epsilon_s,\epsilon_H,\epsilon_r\in\{\pm1\},
              \qquad B\in\mathrm{GL}_2(\mathbf F_3).
$$

It remains to verify that every one of these $8\cdot48=384$ normalized markings really satisfies the local comparison requirement. There is no counting conclusion until this sufficiency is checked.

## 6. A local conjugacy criterion for the signs

Write the two-by-two seed space as $V$. On the two heads and two tails, consider an ambient change of basis acting by
$$
          C,\quad \lambda C,\quad \mu C,\quad \lambda\mu C
 \tag{7}
$$
in that order, with $C\in\mathrm{GL}(V)$ and $\lambda,\mu\in k^\times$.

It carries the two transport coordinates to
$$
                    X\mapsto\mu CXC^{-1},\qquad
                    z\mapsto(\mu/\lambda)z.
 \tag{8}
$$
In particular the scalar shear may be adjusted independently of the required common scaling of the two matrix arrows.

Suppose the local residual seed image is contained in the group generated by a diagonalizable nonscalar seed matrix with eigenaxis $D$, and the local matrix translations are contained in
$$
                            kD+kZ,
$$
where $Z$ is off diagonal in the $D$-eigenbasis. If the local off-diagonal combination and its sign transform $Z^\sharp$ are both invertible, then there is a $C$ centralizing that seed image with
$$
                           \mu C Z C^{-1}=Z^\sharp
$$
for $\mu=\epsilon_D$.

Indeed $Z$ and $Z^\sharp$ have identical squares by anticommutation. In the diagonal basis write the two off-diagonal entries of $Z$ as $a,b$, and of $Z^\sharp$ as $a',b'$. Then
$$
                             a'b'=ab=\mu^2ab.
$$
Both entries are nonzero. Taking $C$ diagonal with eigenvalue ratio $a'/(\mu a)$ realizes the required transport. The same $C$ fixes $D$ under conjugation, while the scaling $\mu$ supplies its sign.

If the local off-diagonal space is zero, or supported on only one global axis, the same assertion is immediate.

On the local radical (the intersection of the local image with $P$), the shear projection spans at most one $\mathbf F_3$-line. At three both Kummer classes come from units. At five and seventeen only the corresponding uniformizer survives. At other finite places both classes are unramified. This assertion is about the radical, not the values of an arbitrary cocycle on the whole decomposition group. On a nonzero line the map $B$ is multiplication by some $k$-unit, which we realize using $\lambda$ in (7).

For these local checks it is legitimate to conjugate the local complement into $Q$ first. As above, the local unipotent subgroup is unchanged, and the corresponding comparison is conjugated on the other side by its image under $\alpha_{\epsilon,B}$.

### At five

The diagonal eigenaxis is $r$. The off-diagonal axes are $s,H$.

The local off-diagonal translation space has dimension at most one over $\mathbf F_3$. The two characters on these axes agree locally and their first cohomology is one-dimensional. The local classes are defined by the corresponding fixed rational basis directions multiplied by $c_s,c_H$.

Any nonzero simultaneous off-diagonal value has square
$$
                         x^2+jy^2,\qquad x,y\in\mathbf F_3.
$$
This cannot vanish unless both coordinates are zero. Hence every off-diagonal combination is invertible when nonzero, both before and after the signs.

The preceding criterion applies with $\mu=\epsilon_r$.

### At seventeen

The diagonal eigenaxis is $H$, and the off-diagonal axes are $s,r$.

The off-diagonal translation space again has dimension at most one over $\mathbf F_3$. Its nonzero elements have square
$$
                               x^2-jz^2,
$$
which never vanishes for nonzero $(x,z)\in\mathbf F_3^2$.

The criterion applies with $\mu=\epsilon_H$.

This does not require independence of the local shear and matrix translations. The single change of basis in (7) works even when they are correlated.

### At three

The same $H$-axis diagonalization applies. The other two adjoint axes have common character $\psi\omega$, with local $H^1$ dimension one since this character is neither $1$ nor $\omega$. The local images on those axes are rational multiples of the indicated two basis generators. Their combined image consequently has dimension at most one.

The same calculation $x^2-jz^2\ne0$ for every nonzero pair gives the necessary off-diagonal conjugator. The independent $\omega$-shear line is handled by $\lambda$.

In particular the comparison at three does not assume that the Kummer class there vanishes.

### At two

Wild normalization and the absence of wild-invariant trace-free matrices make the local correction zero. The two particular Kummer classes vanish locally: 5 and 17 are units and cubing is invertible on $\mathbf Z_2^\times$. The full Kummer group at two is not zero; it contains the valuation class of 2. A shear coboundary puts the local image inside $Q$, on which (6) is the identity.

### At every good prime

It suffices to compare one Frobenius matrix.

Conjugate its translation part by an element of $P$ to remove the complement-noninvariant component. This works since the residual complement has order prime to three.

If the seed component is noncentral, its adjoint invariant subspace is one of the three axes. Its sign is realized by $\mu=\pm1$ in (7), while the shear, if present, can be treated independently.

If the seed component is central, all matrix axes survive. The original and signed matrices $X,X^\sharp$ have equal square, trace and determinant. If they are zero they coincide. If nilpotent and nonzero they are conjugate because every nonzero two-by-two nilpotent is conjugate over $k$. In the remaining case they have the same separable characteristic polynomial and are conjugate over $k$.

Use the resulting seed conjugacy on all slots, and adjust the relative shear scaling independently.

At infinity the image is conjugate into a complement by the coprime argument.

This proves the local sufficiency of all the markings in (6).

## 7. Exact quotient by global linear conjugacy

Consider two normalized markings in (6). A global conjugator between them must commute with the entire complement $Q$, since both fix its elements pointwise.

The central sign $d$ forces the conjugator to preserve the two parity blocks. Absolute irreducibility of the seed dihedral plane forces it on each parity block to be a matrix on the two multiplicity slots tensored with the identity on the seed.

In particular, for the three matrix-axis directions, its conjugation must satisfy
$$
                M_i E_{21} M_i^{-1}\otimes X
                    =E_{21}\otimes X^\sharp
$$
on each of the two parity blocks.

The same matrix $M_i E_{21}M_i^{-1}$ is used for all three axes. Since the pure axis directions are present in $P$, the **relative sign between two globally equivalent sign triples must be common to all three axes**.

The shear direction is independent. Conjugating its scalar parameter on all of $k$ can only implement multiplication by a single scalar in $k^\times$. This follows by evaluating the equation first at $z=1$, then at arbitrary $z$.

Conversely these two operations are realizable independently by (7) with $C=I$. The common sign is $\mu$, and $\lambda$ adjusts the scalar-shear multiplier.

Hence two normalized markings are globally conjugate exactly when

* their sign triples differ by the simultaneous common sign;
* their shear basis changes differ by multiplication by an element of $k^\times$.

The number of classes is therefore
$$
 \boxed{
 \frac{2^3}{2}\cdot
 \frac{|\mathrm{GL}_2(\mathbf F_3)|}{|\mathbf F_9^\times|}
     =4\cdot\frac{48}{8}=24.
 }
$$

A convenient complete list of representatives is obtained by requiring $\epsilon_H=1$, taking the four sign pairs
$$
                         (\epsilon_s,\epsilon_r)\in\{\pm1\}^2,
$$
and normalizing the shear coefficient pair to $1,t'$ with $t'\in\mathbf F_9\setminus\mathbf F_3$.

These give four distinct diagonal marking types, each supporting the familiar six scalar-shear companions.

## 8. Counts before passing to global conjugacy

There is an additional accounting check. The complement-preserving possibilities before the local tests consist of:

* the $16$ quotient automorphisms preserving $\omega$, namely eight dihedral automorphisms and two choices for $d$;
* eight independent signs on the multiplicity-one axes;
* $48$ automorphisms of the shear plane.

The complement changes contribute a further factor $|P|=243$, because $P^Q=0$.

Thus
$$
                            |\mathrm{Aut}(\mathscr H)|
                        =243\cdot16\cdot8\cdot48.
$$
The local tests remove the outer swap and the reversed central sign, leaving the four inner dihedral quotient automorphisms. The locally ambient-conjugate markings therefore number
$$
                         243\cdot4\cdot8\cdot48=373248.
$$
Dividing by the implemented global change-of-basis subgroup leaves the same $24$ classes computed above. The normalized counting argument of §7 does not require this additional group-order calculation.

## 9. Precise scope

This is an exact residual classification for the specified length-four lattice and torsion choice, conditional on the signed first-correction and integral-availability inputs in the existing notes. It is an exhaustive classification of the residual representations satisfying all three requirements:

1. the same literal matrix image;
2. the same kernel;
3. simultaneous ambient $k$-linear conjugacy on each decomposition group.

It imposes no diagonal marking condition on the competing representations.

The example is obtained from an actual JL parity realization, because the permissible torsion changes preserve the characteristic-zero local classes. The $24$ residual markings themselves need not all lift to compatible integral or characteristic-zero local companions. That is a separate lifting question.

## 10. Reproducible finite check

Run with Python 3 and assertions enabled. The code encodes $a+bj$ by $a+3b$ with digits in $\{0,1,2\}$. It checks the rank obstruction, all 16 signed permutations, the 48 shear basis choices and their normalized orbits. It does not check the local Galois inputs or the representation-theoretic reduction to these choices.

~~~python
from itertools import product
from collections import Counter

def F(a, b):
    return a % 3 + 3*(b % 3)

def mul(x, y):
    a, b = x % 3, x // 3
    c, d = y % 3, y // 3
    return F(a*c-b*d, a*d+b*c)

def sub(x, y):
    return F(x % 3-y % 3, x // 3-y // 3)

def rank(v):
    x, y, z = (mul(a, b) for a, b in zip(v, (2, 7, 5)))
    b, c = sub(y, z), sub(y, sub(0, z))
    det = sub(mul(x, sub(0, x)), mul(b, c))
    return 2 if det else int(any(v))

V = list(product(range(3), repeat=3))
signs = list(product((1, 2), repeat=3))
assert Counter(map(rank, V)) == Counter({2:22,1:4,0:1})
print(Counter(map(rank, V)))

good = []
for swap, sg in product((0, 1), signs):
    def act(v):
        x, y, z = v
        w = (y, x, z) if swap else v
        return tuple(a*b % 3 for a, b in zip(sg, w))
    if all(rank(v) == rank(act(v)) for v in V):
        good.append((swap, sg))

assert Counter(s for s, _ in good) == Counter({0:8})
print(Counter(s for s, _ in good))
assert all(rank(v) == 2 for v in V
           if any(v) and v[1]*v[2] == 0)

GL = [(a, b) for a, b in product(range(1, 9), repeat=2)
      if a != b and a != sub(0, b)]

orbits = {
    (tuple(x*sg[1] % 3 for x in sg),
     mul(b, next(u for u in range(1, 9) if mul(a, u) == 1)))
    for _, sg in good for a, b in GL
}

assert (len(GL),len(orbits)) == (48,24)
print(len(GL), len(orbits), 243*16,
      243*16*8*len(GL), 243*4*len(good)*len(GL))
~~~
