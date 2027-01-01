# The conductor-31 test on an actual reflection path

The [one-prime construction](FIELD-CUT-THIRTY.md) solves a local specification but is cyclic. In [XXVI.A, lines 10382–10424](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L10382-L10424) odd steps must instead be reflection fields. We can meet that requirement **without increasing the endpoint degree**. The trick is to use the same involution for both odd steps.

## Result

Let $K=\mathbf Q(\alpha)$, $\alpha^4-\alpha+1=0$, $C=\mathbf Q(\zeta_{31})$, and let $D/K$ be any finite Galois avoidance field containing $KC$. There is a path
$$
             K\subset B\subset B R_3\subset U,\qquad
                   [B:K]=2,\quad [BR_3:B]=3,\quad [U:BR_3]=5
$$
with the following properties.

* Every $v\mid31$ has just one prolongation to $U$, with completion $K_v(\zeta_{31})$.
* The relative normal closure $N/K$ of $U$ has order 60. It contains both dihedral witnesses, is disjoint from $D$ over $K$, and contains no nontrivial totally real or CM subfield. In fact every subfield of $N$ either lies in $K$ or contains $K$.
* At most **three** extra finite places of $K$ ramify in $N$, all tame and of degree one. Any separately given finite list away from 31 can be required to split completely in $N$.

Both 30 for the endpoint and 60 for the normal closure are sharp. Among solutions with these two degrees, normal-closure disjointness from $KC$ and tame ramification, at least **two** extra places must ramify. We do not settle two versus three.

## Local characters at a cost of one prime

We use this elementary consequence of [class field theory, Kummer duality and Chebotarev](https://www.jmilne.org/math/CourseNotes/CFT.pdf). Let $F$ be totally imaginary, $m=2$ or $15$. At any finite set $S$ of finite places prescribe characters of $F_v^\times$ valued in a fixed complex $\mu_m$, on the **whole** multiplicative group. They are the restrictions of an idèle class character of exponent dividing $m$, unramified elsewhere except possibly at one fresh degree-one prime $\mathfrak q$ away from $m$. Any finite set of rational primes may be avoided in choosing this extra prime.

Indeed take the finite group
$$
 V=\{a\in F^\times:\ v(a)=0\bmod m\ (v\notin S)\}/F^{\times m}.
$$
Its finiteness follows from the $S$-unit and $S$-class groups. The inverse product of the prescriptions on representatives defines a homomorphism $\lambda:V\to\mu_m$. Put $F'=F(\mu_m)$. Base change on these classes is injective by the norm, since $[F':F]$ divides $\varphi(m)$, coprime to $m$ here. Identify the abstract character values with roots of unity in $F'$. By Kummer duality, $\lambda$ is realized by an automorphism of $F'(\sqrt[m]{V})/F'$. Pick a degree-one prime of $F'$ with that Frobenius avoiding also the divisors of the finite list of representatives. This is possible since higher-degree primes have density zero. The prime below in $F$ also has degree one and the residue fields coincide. Reduction identifies the $m$th power residue character there with $\lambda$ on $V$, using the arithmetic Frobenius convention.

Prescribe just this residue character on the units at $\mathfrak q$. In the idèle class quotient by $m$th powers, infinite factors, units outside $S\cup\{\mathfrak q\}$ and principal units at $\mathfrak q$, these local prescriptions on the product of the full groups at $S$ and the units at $\mathfrak q$ are consistent. In a relation the principal element has valuations divisible by $m$ outside $S$, **including** at $\mathfrak q$. Replacing it by its chosen representative modulo powers changes none of the values: at $\mathfrak q$ the correcting power cancels the valuation and leaves a unit power. The residue factor cancels the prescribed product. Extend from the image to the quotient by divisibility of the circle. The exponent bound is automatic; the quotient is finite by ray class finiteness, since at $S$ the local $m$th powers already contain open unit subgroups. This proves the assertion without control of whether the extra prime is actually needed.

## Two Frobenius markers and a shared involution

Take two fresh distinct rational primes split completely in a normal closure over $\mathbf Q$ containing $D$. At each mark just one place of $K$. Impose the following prescriptions in addition to the separate split list. Every unmentioned sibling over either marker prime is to split.

1. Construct a quadratic $A/K$ split over 31 and over the first marker, unramified inert at the second marked place. Construct a quadratic $B/K$ with the cyclotomic quadratic completion everywhere over 31, unramified inert at the first marked place and split over the second. Apply the character assertion separately, avoiding previously used auxiliary primes. These two quadratic classes are independent already by their marker values.
2. Over $A$ every place over 31 and over the first marker comes in two copies. Prescribe a character of order 15 cutting out the local degree-15 cyclotomic subfield at one copy of each place over 31, trivial at the other. At the first marked place prescribe an unramified character of order 15 on just one copy. Impose trivial characters above its siblings, the second marker prime and the separate split list. Globalize with $m=15$, then divide the character by its conjugate under $\tau\in\mathrm{Gal}(A/K)$, $\tau\ne1$. The result has order 15 and is inverted by $\tau$. Its field $M/A$ is Galois over $K$, with group $C_{15}\rtimes C_2$ acting by inversion: the square of any outside lift is a rotation fixed by inversion, hence trivial. The possible extra prime of $A$ and its conjugate lie over **one** degree-one prime of $K$.
3. The only quadratic subfield of $M/K$ is $A$, so $N=MB$ has group $C_2\times(C_{15}\rtimes C_2)$, also the dihedral group with rotation subgroup $C_{30}$. Write $r$ for a generator of $C_{15}$ and $s$ for a reflection acting trivially on $B$. Set $U=N^{\langle s\rangle}$. In $M$ take $R_3=M^{\langle r^3,s\rangle}$. The first odd witness over $B$ is $N^{\langle r^3\rangle}$ with group of order six; its reflection field is $BR_3$. Over $BR_3$ the witness is $N$ itself, with group $\langle r^3,s\rangle$ of order ten. Its reflection field is $U$. The reflection subgroup has trivial core, so $N$ is the relative normal closure.

At 31 the decomposition and inertia groups are the full cyclic rotation group, since the two prescribed cyclic fields are totally ramified of coprime degrees and are subfields of the same local cyclotomic field. On reflection cosets this group acts regularly. Thus the endpoint completion is exactly the required one. The three uses of the character assertion give the stated bound on extra ramification; choose all extra rational primes outside $2,3,5,31$.

At the first marked place the Frobenius generates the full rotation group, and at the second it is a reflection up to the choice of a lift. In $N/K$ the second projection to $\mathrm{Gal}(B/K)$ is trivial at the second marker, as prescribed. These two elements generate the whole group. Because $D$ is split at both, their restrictions to $N\cap D$ are trivial. This proves disjointness for the whole closure, not just for the endpoint.

For the absolute subfields use the same markers on embeddings of $N$ over $\mathbf Q$. A Frobenius at either rational prime acts on one fibre over a $K$-embedding by the corresponding regular group translation and fixes every other fibre pointwise. Conjugate the two operations to the same fibre; any generator of the rotation group and any reflection generate a transitive group there. If two embeddings over different fibres agree on a subfield, these permutations force the whole first fibre to agree on it. Conjugating shows the subfield lies in $K$. If no such pair exists the subfield contains $K$. This proves the claimed dichotomy, since $K$ is primitive, neither totally real nor CM.

## Lower bounds

The local degree forces the endpoint degree to be a multiple of 30. If it is 30 and the endpoint is normal, the local group of order 30 would be the full global group, cyclic. A cyclic extension cannot have a nonnormal odd reflection step. Thus the normal closure has degree at least 60, also immediate for larger endpoints.

At equality in both bounds write $G$ for the order-60 group of the relative normal closure. At any $v\mid31$ the local action on the 30 embeddings is cyclic regular, since the single completion is cyclic of degree 30 and therefore its own local normal closure. Its image $R$ is normal of index two. A point stabilizer of order two meets $R$ trivially. Consequently $G=R\rtimes C_2$ and it has a quotient
$$
             R/R^2\times C_2\simeq C_2^2.
$$
Here one must check that all the inertia images at 31 give the **same** line in this quotient. The outside involution acts nontrivially on at least one odd primary factor of $R$, since otherwise $G$ would be abelian and the point stabilizer normal. It therefore inverts that factor, and no element outside $R$ can have order 30. Hence $R$ is unique.

One nontrivial quadratic character of the quotient is unramified at every $v\mid31$. Another agrees on inertia there with the character of $K(\sqrt{-31})/K$. Multiply the latter by that cyclotomic character. We now have two independent quadratic characters unramified above 31: independence follows from disjointness of the closure from $KC$. If only one further tame place ramified, the space of restrictions of these two characters to all finite inertia groups would have dimension at most one. A nontrivial everywhere-unramified quadratic character would follow, impossible by [class number one](FIELD-CUT-THIRTY.md) and total imaginarity.

## Boundary

This solves the field part of the 31-adic continuation on an admissible path. For the untwisted example in [Primitive Base §5](FIELD-CUT-E8-PRIMITIVE-BASE.md) it gives a spherical endpoint retaining the Weyl field. It does not supply the comparison identities at that endpoint, or simultaneous local conditions at arbitrary additional ramified primes for this same degree.
