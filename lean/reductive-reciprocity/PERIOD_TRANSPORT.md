# An algebraic step in fixed-multiplier comparison

`ReductiveReciprocity.Period` works with matrices of arbitrary finite size.
For the spin application the index type is `Fin 4`. Take a field $K$, a
commutative $K$-algebra $R$, and a linear map $v:R\to K$. Write $U$
for extension of matrix coefficients. Fix the following data.

* $P^t=-P$ and $QP=1$ over $K$.
* $ZZ'=1$ and $yt=1$ over $R$, for the representation and its multiplier line.
* Matrices $r(w)$ with $r(w^{-1})r(w)=1$, scalars $m(w)$ and a matrix $N$.

Set

$$
 C=(t Z^t)U(P)Z,\qquad J=v[C]
$$

with $v$ applied entrywise. The output `Compatible J r m N` consists of

$$
 J\in\mathrm{GL}_n(K),\quad J^t=-J,\quad
 r(w)^t J r(w)=m(w)J,\quad N^tJ+JN=0 .
$$

## Two checked routes

1. [PeriodTransport](ReductiveReciprocity/PeriodTransport.lean) contains
   `ofBasisHom`. It takes constant entries of $C$, the common-scalar
   extraction rule for a singleton family of constant matrices, and the
   two equations $(-N^t)J=JN$ and
   $(m(w)r(w^{-1})^t)J=Jr(w)$. The lemma `toDual` converts an arithmetic
   similitude into a twisted-dual intertwiner with the same convention.
   `transport` takes the extracted scalar certificate directly.
2. [PeriodEquations](ReductiveReciprocity/PeriodEquations.lean) proves
   `ofPeriods` directly from equations on the two chosen bases. In this
   route neither intertwining equation on $J$ is an input. Use a
   $K$-linear derivation $\delta$ with $\delta Z=ZU(N)$, $\delta y=0$.
   A predicate of constants contains the elements eventually fixed by
   the given smooth action and is killed by $\delta$. The common-scalar
   extraction rule is required on these constants. Eventually there are
   $A,a$ with $A^tPA=aP$, $U(A)f[Z]=Z$ and $U(a)f(y)=y$.
   Here $f$ denotes the corresponding $K$-algebra endomorphism.
   For every $w$, a lift is supplied for $u=w$ or $u=w^{-1}$. Such a
   lift consists of $A,a,f$ with $A^tPA=aP$, $f$ fixing constants, and

   $$
   U(A)f[Z]=ZU(r(u)),\qquad U(a)f(y)=yU(m(u)).
   $$

   We use $m(w)m(w^{-1})=1$. The proof computes
   $U(r(u))^t C U(r(u))=U(m(u))f[C]$.
   Its smooth specialization gives constant entries. Differentiating
   gives $U(N)^t C + C U(N)=0$. Linearity then gives the identities
   on $J$. The inverse-lift case is handled by `sim_of_inverse`.

Both routes use the following small argument. The certificate consists of
$v(\eta)=1$ and $\eta C=\eta U(J)$. Put
$L=Z'U(Q)(y Z'^t)$. Then $LC=1$, and

$$
 v[\eta L]J=v[(\eta L)U(J)]=v[\eta LC]=1 .
$$

This inverse is two-sided. The proof never cancels $\eta$ and never
requires $v$ to preserve arbitrary products. Transposition and negation
commute with entrywise evaluation as needed.

## Comparison of the two realizations

Over an algebraically closed field of characteristic zero,
`Compatible.correct` takes a perfect alternating target form $D$ with
the same multipliers, target actions $s(w)$ and skew operator $M$, and
one linear equivalence $X$ intertwining both kinds of operators. It
applies [fixedMultiplierIsometry](ReductiveReciprocity.lean) to the
pullback $X^*D$ and the form $B_J(x,y)=x^tJy$. With this order of
arguments the result is $Y=X\circ S$ satisfying

$$
 Yr(w)=s(w)Y,\qquad YN=MY,\qquad D(Yx,Yy)=B_J(x,y).
$$

`periodIsometry` composes the first route with this correction. The
second route composes as `(ofPeriods ...).correct ...`, exercised by
`Tests.corrected`. Neither local irreducibility nor vanishing of $N$
enters the argument. The operator family is indexed abstractly.
The theorem does not assert the Weil group laws, nilpotence or admissibility.

## Matching the source at gln 9924a35

The following identifications are source inspections. The two packages
use different Lean versions. The downstream package imports no gln module.

* Use [PeriodRing](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Reciprocity/FontaineMazur/Local/Parameters/AtEll/PeriodRing.lean#L50-L65)
  for $R$, its algebra structure and derivation,
  [Frame](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Reciprocity/FontaineMazur/Local/Parameters/AtEll/Frame.lean#L15-L23)
  for $U$, and [Constants](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Reciprocity/FontaineMazur/Local/Parameters/AtEll/Constants.lean#L94-L165)
  for the predicate and linear map. The singleton rule has the argument
  order `fun C h => exists_eta (C := C) h` from
  [EquivariantPeriodMatrices](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/WeilDeligneOperations/EquivariantPeriodMatrices.lean#L65-L106).
* Choose one embedding and chart for both
  [bases](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/WeilDeligneOperations/Fontaine.lean#L56-L74).
  Use `Has` at that same embedding. For the direct route use
  [Basis.inv, smooth, der_eq and weil_eq](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/WeilDeligneOperations/PeriodMatrices.lean#L97-L106).
  After proving zero line monodromy, `line_basis` and `line_acts` reduce
  the one-dimensional equations to scalars. Intersect the two smooth
  neighbourhoods with the eventual Galois membership condition.
  Use the lift-or-inverse and constant-fixing steps of
  [Basis.hom](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/WeilDeligneOperations/EquivariantPeriodMatrices.lean#L81-L106)
  for the two bases at once.
* The alternative `ofBasisHom` route uses the twisted dual as target.
  Its inverse basis must be exactly $t Z^t$. Reuse the chosen $Z,y$
  in the [dual and tensor constructions](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/WeilDeligneOperations/PeriodMatrices.lean#L117-L147)
  and reindex the singleton factor. An independently chosen existential
  dual basis need not give this Gram matrix. The direct route avoids this step.

A port, concrete instantiation, coefficient comparison and identification
of the GL intertwiner remain outside the check. No arithmetic comparison,
Frobenius semisimplification, local Langlands theorem or global descent is
formalized by these modules.

## Replay

The base is [langlands-atg 0adeb470](https://github.com/jawest/langlands-atg/tree/0adeb47043695139f0f2d31f07bfdb6b3f96026b/lean/reductive-reciprocity).
Use Lean 4.19.0 and the committed Lake manifest, including Mathlib
`c44e0c8ee63ca166450922a373c7409c5d26b00b`. From this package run

```sh
lake build
lake build ReductiveReciprocity.PeriodEquations
lake env lean Test.lean
lake env lean TestPeriod.lean
```

The second command explicitly builds the additional modules. The original
root and test file are unchanged. [TestPeriod](TestPeriod.lean) audits all
new named declarations and the existing comparison with `#print axioms`.

The repeated-summand test uses two copies of $r(w)=\mathrm{diag}(w,1)$
and $N=E_{12}$. Over $K[X]$ the period is $1+XN$, the derivation is
ordinary differentiation and the value is evaluation at zero. Translations
give the smooth test and scaling $X\mapsto w^{-1}X$ gives lifts.
The test deliberately passes inverse lifts. Changing the sign of the
second plane makes the identity fail as an isometry. The proof corrects
it while retaining both operators.

The scalar test works over $\mathbf Q^4$ with
$v(a,b,c,d)=a+b+c-2d$, $\eta=(1,0,0,0)$ and $c=(1,1,3,2)$.
Here $v(c)=1$ and $v(c^{-1})=4/3$, whereas $v(\eta c^{-1})=1$.
This checks the limits of the weak certificate in isolation.
