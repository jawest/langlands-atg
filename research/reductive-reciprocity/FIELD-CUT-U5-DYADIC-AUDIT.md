# The dyadic test for the 402 Gaussian division supports

## Referee decision

I accept the local strengthening in [403 supports, §3][target], with the details below. In particular the dyadic full lattice stabilizer selects at most one tempered representation at a fixed standard WD restriction. This is stronger than commutativity of its Hecke algebra. The scalar $1/2$ in the rank-one integral is correct for the stated product measure. I give an explicit version of the argument on both walls and a further test for the size of the unrestricted fibre.

The global conclusion is conditional on the comparison and classification in [Spectral referee, §§1–6][spec] and the forward arithmetic comparison in [Arithmetic referee, §§1–3][arith]. Under those inputs there are **402 different irreducible arithmetic supports** at standard level and trivial infinity. At any fixed coefficient prime the support is the full linear semisimple standard representation over $\mathbf Q(i)$, in unitary normalization. In particular neither projectivization nor reduction modulo a prime is allowed in this assertion.

Write $T_{10},T_{11}$ for the characteristic functions of the two dyadic double cosets defined below, with the stabilizer of mass one. On any of the 402 lines the full arithmetic fibre has size
$$
  1+\mathbf 1_{\{\,T_{11}+3T_{10}+15I=0\ \text{on this line}\,\}}.
$$
Thus counting the supports with a second member reduces to the nullity of one integral matrix on the 403-class space. I do not evaluate that global matrix. All local calculations use the actual lattice group. No assertion identifying its connected parahoric or applying a tame special-vertex theorem is needed.

## 1. Integral structure

Put $k=\mathbf Q_2$, $K=k(i)$, $\mathcal O=\mathbf Z_2[i]$, $\pi=1+i$, $|\pi|_K=1/2$. Write $U=U(5)(k)$ for the standard Hermitian form, linear in the first variable, $L=\mathcal O^5$ and $J=\mathrm{Stab}_U(L)$. The field space has Witt index two by local Hermitian classification. One can also see this without classification. In three coordinates $(1,1+i,\sqrt{-7}+2i)$ has norm $1+2-3=0$ since $-7$ is a square in $k$. The construction below splits a hyperbolic plane from that triple. The residual unit line has norm class $-1$ by determinants, hence can be rescaled integrally to $-1$. With two more unit lines this gives another primitive isotropic vector. In a Witt basis the form is antidiagonal with middle coefficient one after rescaling.

For any odd-dimensional self-dual lattice here, reduction modulo $\pi$ gives a nondegenerate symmetric bilinear form over $\mathbf F_2$. The vector $z$ representing $x\mapsto b(x,x)$ has $b(z,z)=1$: split off norm-one lines until an alternating remainder, necessarily of even dimension. Even norms reduce to $z^\perp$. If $v$ is primitive with even norm, its pairing is nonzero on $z^\perp$ because its reduction is nonzero isotropic. Choose an even partner and rescale to have pairing one. If $v$ is isotropic, subtract half the partner's norm times $v$ from the partner. This is integral and produces an isotropic partner.

For a rational isotropic flag take a primitive generator in its first line, split the preceding plane, and project the rest of the flag in the perpendicular quotient. Iterate. The remaining line is determined integrally by the field determinant class because a unit that is a field norm is the norm of a unit. This proves transitivity on flags, hence $U=BJ$ for the upper minimal parabolic $B$ in Witt order. It proves the same assertion for the residual $U(3)$. In these bases the Levi projection of $B\cap J$ is exactly $\mathcal O^\times\times\mathcal O^\times\times U(1)$, since an integral invertible triangular matrix has unit diagonal and every such torus element is available. Block upper triangular matrices give the corresponding assertion for each standard Levi.

**Simultaneous splitting.** For distinct self-dual lattices $L',M'$ in a common odd-dimensional residual space choose minimal $a>0$ with $\pi^a M'\subset L'$. Duality gives $\bar\pi^a L'\subset M'$. Their reduced maps are nonzero adjoints. The latter image is totally isotropic, so the former cannot annihilate the even hyperplane of $M'$, which would put that image in the anisotropic characteristic line. Take $x\in M'$ of even norm with $v=\pi^a x$ primitive in $L'$. Choose an even partner $w$ in $L'$ as above. To make it isotropic solve
$$
       h(w,w)/2+t+t^2 h(v,v)/2=0,\qquad t\in\mathbf Z_2 .
$$
The quadratic coefficient belongs to $2\mathbf Z_2$ since $h(v,v)=2^a h(x,x)$. There is a simple root modulo two and Hensel applies. This extra factor is important: even norm of $v$ alone would not suffice for this polynomial. Renormalize the new partner $w$ by a unit. Then $y=\bar\pi^a w\in M'$ pairs to one with $x$. Put $x'=x-h(x,x)y/2$. It is isotropic, and $\pi^a x'$ still pairs to one with $w$. The hyperbolic planes so obtained are the same over $K$ and unimodular in the respective lattices. Their orthogonal complements are again self-dual in the same space. Continue, filling any common remainder by a Witt basis. The exponents can be sorted and signs exchanged by compact permutations, up to diagonal units. Consequently the double cosets are exactly
$$
 Jt_{ab}J,\quad t_{ab}=\mathrm{diag}(\pi^a,\pi^b,1,\bar\pi^{-b},\bar\pi^{-a}),
                    \qquad a\ge b\ge0 .
$$
Elementary divisors prove distinctness. Use $T_{ab}=1_{Jt_{ab}J}$ and $I=T_{00}$.

## 2. The two rank-one integrals

Use normalized induction with $f(bg)=\delta_B^{1/2}(b)\chi(b)f(g)$ and right translation. Write $z_j=\chi_j(\pi)$ for the two unramified factors, with trivial middle character. The $J$-fixed space is one-dimensional by §1, with generator $f_z(1)=1$. The half modulus on diagonal valuations $(a,b)$ is $2^{-2a-b}$. Indeed the two pair roots have $K$-parameters of weights $t_1/t_2,t_1\bar t_2$, and each end group contributes modulus $|t_j|_K^2$, including its doubled root.

For interchange $s$ use the upper unipotent of $GL_2(K)$, with integral ball of mass one. The Weyl translate has primitive-row size $\max(1,|x|_K)$. A shell of size $2^j$, $j>0$, has volume $2^{j-1}$ and value $2^{-j}Z^j$, $Z=z_1/z_2$. This gives
$$
                        c_s(Z)=\frac{1-Z/2}{1-Z}.
$$
For the last reflection $t$ the full multipliable group belongs to $U(3)$, with $Z=z_2$. Take the matrix with first row $(1,x,y)$, second row $(0,1,-\bar x)$ and last row $(0,0,1)$ in antidiagonal coordinates. The equation is $\mathrm{Tr}y=-N(x)$. One can write $y=-N(x)/2+iu$ over the field. Translation is translation on $x$ and a triangular shear and translation on $u$, so $dx\,du$ is Haar for $\mathcal O,\mathbf Z_2$ each of volume one. The parametrization need not preserve the integral product box.

The last row after Weyl translation has sup norm $\max(1,|x|_K,|y|_K)$. Right multiplication by an integral invertible matrix preserves this maximum. Since $|x|_K=|N x|_2=|\mathrm{Tr}y|_2\le |y|_K^{1/2}$, size $2^j$ records the **positive** first torus valuation $j$. The normalized value is $2^{-j}Z^j$. To compute the cumulative volumes use $\pi^2=2i$. For $j=2m$ the trace ideal of $\pi^{-j}\mathcal O$ is $2^{1-m}\mathbf Z_2$, and for $j=2m+1$ it is $2^{-m}\mathbf Z_2$ since $\mathrm{Tr}(\pi^{-1})=1$. In both cases the trace-zero intersection is $i2^{-m}\mathbf Z_2$. Since $v_2(Nx)=v_K(x)$, the volume for $j\ge0$ is
$$
 V_j=2^{-\lfloor(2-j)/2\rfloor}2^{\lfloor j/2\rfloor}=2^{j-1}.
$$
In particular $V_0=1/2$, not one. Integrality forces $x\in\pi\mathcal O$. The integral is
$$
 c_t(Z)=V_0+\sum_{j\ge1}(V_j-V_{j-1})2^{-j}Z^j
             =\tfrac12\frac{1-Z/2}{1-Z}.
$$
Changing to integral-radical volume one doubles only this factor. Both integrals converge absolutely and are nonzero for $|Z|<1$. The same absolute convergence for any smooth vector at a fixed argument follows by dominating its compact-picture values by the absolute-character spherical function times a constant. This also explains why one must not substitute a unit-modulus wall parameter into the integral.

## 3. Satake and the positive chamber

For $f$ bi-$J$, its eigenvalue on $f_z$ is $\int_U f(g)f_z(g)\,dg$, a Laurent polynomial by Iwasawa and compactness. The rank-one maps of §2 intertwine the Weyl-related inductions by induction in stages. Hence the polynomial is invariant under each reflection on the corresponding open convergence set, and identically by polynomial continuation. No irreducibility of a principal series on a wall is being asserted.

The eigenvalue of $T_{ab}$ involves only pairs of sorted absolute exponents $(c,d)$ with $c\le a$ and $c+d\le a+b$. Indeed entries and two-by-two minors of the triangular Iwasawa representative have valuations bounded below by $-a$ and $-a-b$, and both reciprocal diagonal entries occur. The top monomial occurs already at $t_{ab}J$ and all contributions to its coefficient are positive. Ordering by sum and then first coordinate gives an isomorphism onto
$$
      \mathbf C[z_1^{\pm1},z_2^{\pm1}]^{W}
       =\mathbf C[x_1+x_2,x_1 x_2],\qquad x_j=z_j+z_j^{-1}.
$$
Every character therefore comes from exactly one signed permutation orbit. The standard corner-algebra argument is short. For $e=1_J$ and smooth group algebra $\mathcal H$, an irreducible representation seen by $e$ is generated by its simple $e\mathcal H e$-module $D$ of invariants. In $\mathcal H e\otimes_{e\mathcal H e}D$ the sum of all submodules killed by $e$ is still killed by $e$, and every proper submodule is of this kind. Thus the simple quotient is unique. Also $J$-averaging is exact. Hence the given character determines precisely one irreducible spherical subquotient of the corresponding finite-length principal series. It is still necessary to identify that subquotient.

Write $|z_i|=2^{-s_i}$, $s_1\ge s_2\ge0$ after a signed permutation. The following table is in **application order**, left to right, replacing the current pair after each reflection. Each displayed argument has absolute value strictly below one.

| Real exponents | Levi | Steps | Arguments |
|---|---|---|---|
| $s_1>s_2>0$ | torus | $s,t,s,t$ | $z_1/z_2,z_1,z_1z_2,z_2$ |
| $s_1=s_2>0$ | $GL_2(K)\times U(1)$ | $t,s,t$ | $z_2,z_1z_2,z_1$ |
| $s_1>s_2=0$ | $K^\times\times U(3)$ | $s,t,s$ | $z_1/z_2,z_1,z_1z_2$ |
| $s_1=s_2=0$ | $U$ | none | none |

On the middle two rows the omitted positive root belongs to the Levi, with the end root and its double counted together. More precisely the word represents $w_0^U w_0^M$. It sends the Levi positives to positives and reverses all others. The root groups crossed are those of $e_1-e_2,e_1,e_1+e_2,e_2$ in the first row and the indicated sublists on the walls. An end entry includes $2e_j$. Ordered multiplication parametrizes the radical: in upper unitriangular coordinates order by height, take the $K$ entry on each pair of reflected positions and the trace-zero free entry on the antidiagonal. The unitary equations determine the opposite entries and the trace parts from lower heights. Reordering the factors therefore only adds lower-height polynomials to the independent coordinates. In particular Haar measure is product measure up to a fixed positive scalar. This is a field calculation with $1/2$ allowed, without asserting an integral product decomposition. Compact signed Weyl representatives and their diagonal unit discrepancies do not affect the spherical line.

Here is a detail about the **image** of this product. If $P=MN$ is the indicated standard parabolic, write the minimal induction by stages as $i_P^U(\eta\otimes I_M)$, where $I_M$ is the normalized unitary Levi induction and $\eta$ is strictly positive off the Levi. The compact fixed line corresponds to $(I_M)^{J\cap M}$ by $U=PJ$ and integral block projection. The unitary induction is a finite direct sum of irreducible tempered representations. Exactly one summand $\tau$ contributes, once. Restrict the opposite-parabolic integral to $i_P^U(\eta\otimes\tau)$. This restriction is functorial in the Levi inclusion, since the integral acts on vector-valued functions by integrating their translates. In the scalar model, evaluating those functions at the Levi identity gives precisely the above root integral after Weyl transport: the crossed roots are exactly the radical roots, and there is no intertwiner within $M$. Absolute convergence on the spherical vector follows also by applying the table to absolute characters. Thus its image on this summand is nonzero on the fixed line. A nonzero intertwiner somewhere on a reducible induction would not by itself suffice.

Use [Ban–Jantzen, Theorems 3.1–3.2, pp. 4–5][bj] with trivial central extension. Their $J_{P^-|P}$ is the unnormalized integral on **normalized** induction. Theorem 3.2 calls the image a subrepresentation in the opposite realization. The preceding proof identifies it with the unique quotient on the positive side. The hypotheses here are a connected reductive group over a nonarchimedean local field, irreducible tempered $\tau$, and the real exponent in the open positive chamber for $P$, all satisfied in the first three rows. Consequently this quotient is the spherical subquotient. It is nontempered by uniqueness of Langlands data, since a tempered irreducible has the group itself as Levi with zero exponent. This excludes every nonunitary row for the desired tempered member.

## 4. Local correspondence and fibre size

[Chen–Zou, Theorem 2.5.1(2),(5),(7),(8) and Theorem 2.5.5][ll] work with characteristic-zero nonarchimedean local fields and quadratic field extensions (notation, p. 2). In particular (7) gives the decomposition for normalized induction of a unitary discrete-series GL block alongside a tempered unitary-group member. Apply it twice with **GL₁** blocks beginning at the trivial $U(1)$ character. At the intermediate step take the constituent in which the fixed vector lies. Every resulting tempered constituent has standard restriction
$$
                1\oplus\chi_1\oplus\chi_1^{-1}
                   \oplus\chi_2\oplus\chi_2^{-1},
 \qquad \chi_i(\pi)=z_i ,
$$
with trivial inertia and zero Deligne operator. The formula uses conjugate inverses, equal to inverses here since conjugation changes $\pi$ by a unit. It uses no unramified-base-field-extension Satake assertion. In fact the same standard formula holds for the other spherical quotients by (8): group the strictly positive GL₁ characters and the residual tempered piece, using transitivity for equal positive exponents. The tempered argument alone suffices globally.

After deleting one occurrence of $1$, the remaining multiset determines both reciprocal pairs even for repeated signs. Equivalently its polynomial is $(X^2-x_1X+1)(X^2-x_2X+1)$. Therefore standard restriction determines the Hecke character and the unique spherical member. This does not identify a particular enhancement with the spherical line via Whittaker normalization.

At two both unramified signs are conjugate-orthogonal since $v_K(k^\times)=2\mathbf Z$. The multiplicity of $+1$ is odd and that of $-1$ even. All other lines pair with distinct inverses and contribute connected factors. Thus the scalar constraint in the local component group leaves exactly two labels if $-1$ is present and one otherwise. The other label, when present, has no $J$-invariants. At an unramified nonsplit prime only $+1$ can be good among unramified lines, since the base valuation there has index one. At these places the standard-level support is unramified by the usual hyperspecial correspondence. Hence their packets are singletons. These assertions concern fixed **linear** support and the specified pure form, whose signed determinant at two is one.

## 5. Two explicit generators and a test on the class space

With $x_j$ as above the eigenvalues are
$$
 T_{10}=4(x_1+x_2)+3,\qquad
 T_{11}=8x_1x_2+4(x_1+x_2)+8.
$$
Here is a direct independent calculation. A right coset $gJ$ is a lattice $M=gL$. For the two cosets we have $\pi L\subset M\subset\pi^{-1} L$, and $A=\pi M\bmod\pi L$ has dimension $k=1,2$ respectively. It is totally isotropic in the four-dimensional symplectic space $z^\perp$ modulo $\pi$. Each dimension gives 15 subspaces: there are 15 lines and each lies in three maximal isotropic planes, each of which contains three lines. The inverse image of $A^\perp$ in $L$ is $M\cap L$ by duality.

Write $\mathcal O/\pi^2=\mathbf F_2[\varepsilon]/\varepsilon^2$ with $\varepsilon=\pi\bmod\pi^2$. Conjugation is trivial here. The space $W=\pi M/\pi^2 L$ is generated over $\mathbf F_2$ by $\varepsilon A^\perp$ and $b_i+\varepsilon d_i$ for a basis $b_i$ of $A$. The $d_i$ are taken modulo $A^\perp$. Integrality of $M$ says exactly that the matrix $(b(d_i,b_j))$ is symmetric. Indeed the constant pairing is zero and the linear coefficient is its sum with its transpose. There are $2^{k(k+1)/2}$ choices. Conversely this construction is stable under $\varepsilon$ since $A\subseteq A^\perp$, and integrality with equal covolume gives self-duality. Section 1 gives the claimed cosets. Thus the two valencies are 30 and 120.

For the first $j$ coordinates of the flag let $m_j$ be the binary dimension of the intersection of $W$ with that coordinate submodule. This intersection lifts in those coordinates since $\pi^2 L$ is available. The first $j$ diagonal valuations of the upper triangular representative sum to $j-m_j$ by the determinant index of $\pi M$ on this subspace. In particular the first valuation is $-1$ exactly when $\pi^{-1}e_1\in M$. For $T_{10}$ this leaves just the line generated by $e_1$ and zero correction, giving exponents $(-1,0)$. For $T_{11}$ there are three planes through this line, each with two corrections (first row and column zero). Exactly one lattice has exponents $(-1,-1)$, by containing both $\pi^{-1}e_1,\pi^{-1}e_2$.

Hence the top coefficients are $4,8$ by the half modulus. Write the second polynomial as $8x_1x_2+B(x_1+x_2)+C$. In the coefficient of $z_1^{-1}$ set $z_2=2$ to cancel its modulus contribution. The six lattices give $8(2+1/2)+B=4\cdot6$, so $B=4$. At $(z_1,z_2)=(4,2)$ the normalized inducing function is constant. The valencies give the two constant terms as asserted.

It follows, writing $\Phi$ for the standard Frobenius matrix, that
$$
 \boxed{\quad T_{11}+3T_{10}+15I=8(x_1+2)(x_2+2)=4\det(1+\Phi).\quad}
$$
In particular this operator is positive semidefinite on the tempered class lines and vanishes exactly for the extra label of §4 to be available. As a second check it counts two-step lattice incidences. From $L$ take the 15 inverse images $N$ of $A^\perp$ for maximal isotropic planes $A$, then all self-dual $M$ containing $N$. Such $M$ is contained in $N^\#\subset\pi^{-1}L$. For $M$ of distance type $10$ there are three planes containing its line, for type $11$ one, and for $M=L$ fifteen. The trivial eigenvalue is $120+90+15=225$.

## 6. What follows globally

Use the definite degree-five division unitary group over $\mathbf Q$ for $\mathbf Q(i)$ with division pair above 5 specified in [the note][target]. At 5 take division units, at other finite places the transported standard lattice stabilizers, and at infinity the trivial representation. The volume and stabilizer calculation of [the spectral report, §6][spec] yields
$$
 4\left(\frac1{122880}+\frac1{184320}\right)
          (5-1)(5^2-1)(5^3-1)(5^4-1)=403 .
$$
This uses the transported levels and the scalar stabilizers of order four. The norm torus has finite class number one by Gaussian principality and the local norms fill the compact units. There is one character at this level and compact type. Division-unit invariants force a character of the valuation quotient, with discrete inverse JL an unramified Steinberg twist. This local assertion does not put the global tensor in the reduced-norm row.

The remaining inputs are the actual tensor comparison with multiplicity one from [the spectral report][spec], the generic simple packet formula [Chen–Zou, Theorems 2.1 and 2.6][global] with its dependencies on pp. 4771–72, finite temperedness [Caraiani I, Theorem 1.2][car], and the forward comparison with ordinary standard WD in [the arithmetic report][arith], including [Caraiani II, Theorem 1.1][car2] at coefficient primes. The matrix packet theorem alone would not prove the division comparison. I use that comparison here as a premise. Local invariants have dimension one, hence there are 402 noncharacter tensors. Equality of arithmetic supports would identify the standard WD restrictions at every finite place, including two. At split 5, local JL determines the representation. Other odd places have their unique spherical choices and infinity is prescribed. Section 4 identifies the dyadic member too. Therefore all 402 supports are distinct. Even equality of the cofinite standard polynomials suffices by Chebotarev on the semisimple arithmetic realizations.

For unrestricted finite level on one of these supports the simple global component group modulo the scalar is trivial. Finite packet choices are independent under the comparison premise, and the compact type is determined by the labels. Section 4 then gives the exact one-or-two rule in the introduction. The character line has eigenvalue 225 for the boxed operator. On the subspace orthogonal to it one may compute with the unweighted 403-class model because all stabilizers have the same order. Distinct supports need not give distinct dyadic eigenvalues. In particular the nullity prescription counts lines even when one eigenvalue has large multiplicity.

The other experiment of [§4 of the note][target] has supercuspidal transfer at 5, so cannot meet these unit-fixed classes. For the residue exponents there I recommend replacing “distinct already modulo 24” by “every nonzero difference has absolute value at most 16, strictly below $p+1$”. Indeed $p=67$ is prime and $23\bmod44$, while $24\nmid68$. There is no general reduction from exponents modulo $p+1$ to exponents modulo 24. This clarification leaves the distinction of the two experiments intact. The cyclic induction construction is not needed for the 402 conclusion.

## 7. Finite reproducibility check

The program enumerates the actual submodules of §5 via symmetric correction matrices. Coordinates $0,\ldots,4$ are in Witt order. The upper five bits store the $\varepsilon$-part. The weighted output gives the Laurent coefficients before collecting reciprocal pairs.

~~~python
from itertools import product
from collections import Counter
def dot(x,y):
    return sum(((x>>i)&1)*((y>>(4-i))&1) for i in range(5))%2
def span(b):
    S={0}
    for x in b: S|={x^y for y in S}
    return frozenset(S)
for k in (1,2):
    seen=set()
    C=Counter()
    for b in product(range(1,32),repeat=k):
        A=span(b)
        if len(A)!=2**k or A in seen or any(dot(x,y) for x in b for y in b):
            continue
        seen.add(A)
        B=[x for x in range(32) if all(dot(x,y)==0 for y in b)]
        D={tuple(dot(x,y) for y in b):x for x in range(32)}
        for rows in product(D,repeat=k):
            if any(rows[i][j]!=rows[j][i] for i in range(k) for j in range(k)):
                continue
            W=span([x<<5 for x in B]+[x+(D[u]<<5) for x,u in zip(b,rows)])
            assert len(W)==32
            E=[]
            for j in (1,2):
                mask=(2**j-1)*33
                n=sum((x&mask)==x for x in W)
                E.append(j-(n.bit_length()-1))
            a,d=E
            C[a,d-a]+=1
    print(k,len(seen),sorted(C.items()))
    print(sorted((u,n*2**(-2*u[0]-u[1])) for u,n in C.items()))
~~~

In lexicographic order of the occurring valuation pairs the unweighted outputs are $(1,2,3,8,16)$ and $(1,1,4,2,8,8,16,16,64)$. The weighted outputs are $(4,4,3,4,4)$ and $(8,4,8,4,8,4,8,4,8)$. These computations test the Hecke normalization. They do not test the global trace identity.

[target]: https://github.com/jawest/langlands-atg/blob/7a3996616cb17c27a372a66a95bf4a5d28d86258/research/reductive-reciprocity/FIELD-CUT-U5-403-SUPPORTS.md
[spec]: https://github.com/jawest/langlands-atg/blob/7a3996616cb17c27a372a66a95bf4a5d28d86258/research/reductive-reciprocity/FIELD-CUT-U5-SPECTRAL-REFEREE.md
[arith]: https://github.com/jawest/langlands-atg/blob/7a3996616cb17c27a372a66a95bf4a5d28d86258/research/reductive-reciprocity/FIELD-CUT-U5-ARITHMETIC-REFEREE.md
[bj]: https://faculty.siu.edu/_common/documents/faculty/math/personnel-docs/ban/ban-jantzen2.pdf#page=5
[ll]: https://arxiv.org/pdf/2008.01771#page=6
[global]: https://ems.press/content/serial-article-files/51452?nt=1#page=9
[car]: https://arxiv.org/pdf/1010.2188#page=2
[car2]: https://arxiv.org/pdf/1202.4683#page=1
