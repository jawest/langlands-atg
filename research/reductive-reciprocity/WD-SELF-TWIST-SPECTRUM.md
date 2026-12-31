# Which character subgroups occur at fixed monodromy?

**Research draft, not refereed or formalized.** This strengthens the [tame calculation](TAME-PROJECTIVE-COMPONENTS.md). It prescribes the *actual subgroup* of characters of the local field, not just its abstract order. There is no fixed determinant, conductor, irreducibility, or global automorphy constraint. The construction allows arbitrary ramification.

## Statement

Fix a nonarchimedean local field $F$ with residue cardinality $q$ and residue characteristic $p$. Fix a nonempty Jordan partition with $m_j$ blocks of length $j$ and $g=\gcd_j m_j$. For a finite subgroup $X$ of continuous complex characters of $F^\times$, write its invariant factors in **descending divisibility** order
$$
 X\simeq C_{d_1}\times\cdots\times C_{d_r},\qquad d_{i+1}\mid d_i,\qquad
 L(X)=d_1 d_3 d_5\cdots .
$$
Use $L(1)=1$. Regard $X$ as Weil characters via local reciprocity.

**Claim.** There is a Frobenius-semisimple complex Weil–Deligne representation of that Jordan type with exact self-twist group $X$ if and only if
$$
 L(X)\mid g .
$$
Self-twists are required to commute with $N$. By [the scalar-character argument](TAME-PROJECTIVE-COMPONENTS.md#1-the-scalar-character-and-the-primitive-layers) this is the component group of the projective centralizer fixing $N$. For instance $C_4\times C_2\times C_2$ passes the exponent and square-order tests at $g=4$ but fails here: $L=8$. Take $F=\mathbf Q_2$ for a field with such a character subgroup (valuation, sign and a quadratic character of $1+4\mathbf Z_2$).

**Order spectrum.** Put $g_p=p^{v_p(g)}$. The possible orders are precisely the divisors of
$$
 g\,g_p\,\gcd(g,q-1).
$$
If the representation must be tame, the possible orders are precisely the divisors of $g\gcd(g,q-1)$.

## 1. A divisibility lemma for arbitrary representations

Let $U\ne0$ be a finite-dimensional complex representation of any group, preserved up to isomorphism by twisting by each character in $X$. Then $L(X)\mid\dim U$.

**Simple case.** By Schur’s lemma, chosen intertwining matrices $B_\chi$ multiply projectively. Their scalar commutators define an alternating bicharacter with radical $R$. On each primary part the quotient $X/R$ has cyclic factors occurring in equal pairs, of orders $b_1,b_1,b_2,b_2,\ldots$ in descending order. Indeed choose a maximum-order element and a partner pairing to a root of that order by nondegeneracy, split off this perfect plane by orthogonal projection, and repeat. A maximal isotropic subgroup $H$ obtained by taking one axis per plane and pulling back has order $|X|/\prod b_i$ on that primary part. Here and in the next argument work prime by prime, replacing each $d_i$ by its primary part. Since $X/R$ is a quotient, $b_i\mid d_{2i}$. Hence $L(X)\mid |H|$. The coordinatewise bound for a quotient follows by taking the dimensions of the successive layers $p^{k-1}X/p^k X$; for subgroups use duality.

Take the product of these primary isotropic subgroups. The $B_\chi$ for $\chi\in H$ commute. Each has a scalar power and is diagonalizable. Their joint eigenspaces are permuted by the original group with eigenvalue tuples multiplied by evaluations of $H$ (or their inverses). Every character of $H$ occurs as an evaluation: a proper image in the finite dual would be annihilated by a nonidentity member of $H$. This action on nonzero eigenvalue tuples is free, so the dimensions add up in multiples of $|H|$. This proves the simple case without linearizing the projective representation.

**General case.** Take any orbit of simple composition factors with stabilizer $Y\subset X$. Its contribution to $\dim U$ is $b[X:Y]\dim S$ for one simple $S$ and the common multiplicity $b$. The simple case gives $L(Y)\mid\dim S$. Also
$$
 L(X)\mid [X:Y] L(Y),
$$
since the product of the **even** invariant factors of $Y$ divides the corresponding product for $X$. Sum the contributions. No complete reducibility is used.

Apply the lemma to every nonzero primitive quotient $\ker N^j/(\ker N^{j-1}+N\ker N^{j+1})$. These have dimensions $m_j$ and are preserved up to twist. This proves necessity.

## 2. Realizing the prescribed subgroup without extra characters

View the finite characters as characters of the absolute Galois group $\Gamma_F$ by local class field theory. Evaluation gives a surjection $\Gamma_F\to A=X^\vee$ by finite duality. Pair the cyclic factors of $A$ consecutively, padding by $C_1$ when necessary.

For each pair $C_a\times C_b$ with $b\mid a$, use an $a$-dimensional space with cyclic basis. Let $S$ shift the basis by one and $D e_j=\exp(2\pi\mathrm i j/b)e_j$. The classes of $S,D$ commute projectively, with $S^a=D^b=1$. Every $S^xD^y$ representing a nonidentity pair has trace zero: a nonzero shift gives no diagonal, and a nonconstant phase sums to zero. Tensor over the pairs. The resulting projective representation of $A$ has degree $L(X)$, with zero trace for any lift of any nonidentity element.

Inflate to $\Gamma_F$ and apply **Tate’s lifting theorem** for complex projective Galois representations, as stated in [Rajan, p. 1](https://arxiv.org/pdf/math/0209219#page=1). This is a lift on $\Gamma_F$, **not** necessarily on $A$. The continuous linear lift $U$ has finite image: a sufficiently small identity neighbourhood in the complex matrix group contains no nontrivial subgroup, and its preimage contains an open subgroup. Restrict to the dense Weil group.

Every $\chi\in X$ preserves the trace of $U$, since the trace vanishes outside the kernel of evaluation and $\chi$ is trivial on that kernel. Finite-image character theory gives the self-twist. Conversely, the kernel acts by scalars, so a self-twist must be trivial on it and must belong to $X$.

For each $j$ take $m_j/L(X)$ copies of $U$ times the length-$j$ string of [the preceding note, §4](TAME-PROJECTIVE-COMPONENTS.md#4-attaining-both-factors-at-the-same-time). This is Frobenius-semisimple. The original intertwiners work on every string simultaneously. Conversely a nonzero primitive quotient is a direct sum of copies of $U$ (use the initial vector of each length-$j$ string). The kernel still acts there by scalars, excluding any extra character. This proves sufficiency.

## 3. Orders with and without wild inertia

Necessity gives $|X|\mid g^2$ and exponent dividing $g$. Away from $p$, characters of exponent dividing $g$ factor on units through the cyclic residue group, since the principal units are pro-$p$. The valuation factor is cyclic as well. Thus the prime-to-$p$ order divides $(g/g_p)\gcd(g,q-1)$; use $g_p^2$ on the remaining part. In the tame case even the $p$-primary characters are unramified, giving the smaller bound.

For any divisor $m$ of the respective maximum put $a=\gcd(m,g)$ and $b=m/a$. Then $b\mid a\mid g$, and $b$ divides $g_p\gcd(g,q-1)$ or, in the tame case, $\gcd(g,q-1)$. Take an unramified character of order $a$ and an independent unit character of order $b$, extended trivially on a uniformizer. For the wild part the principal units have finite quotients of arbitrarily large exponent: a principal unit of infinite order has unbounded order modulo the successive unit subgroups. Such a unit exists by the local logarithm sufficiently deep in characteristic zero, or by taking $1+\varpi$ in positive characteristic. Dualize finite abelian quotients and use the splitting of residue units by Teichmüller representatives. Apply §2 with $L(C_a\times C_b)=a$.

**Tame realization needs a separate argument.** An unspecified Tate lift is not a ramification prescription. Instead use the explicit tame construction of the preceding note with shift length $a$ and phase order $b$ (replace its $g,d$ by $a,b$). The needed divisibility $b(q-1)\mid q^a-1$ follows from $b\mid a$ and $b\mid q-1$. All $ab$ twists occur. No further inertia value is possible because the spectrum of $\tau$ is a single coset of $\mu_b$ with equal multiplicities; no further Frobenius value is possible since $F^a=1$ on this base representation. Repeating the block on the strings as above does not enlarge its self-twists, by the same spectral tests on any nonzero primitive quotient. This proves the order spectrum, not a same-conductor theorem.

## 4. Literature and controls

Compare [Guérin’s alternate-module embedding theorem](https://arxiv.org/abs/1604.07227) and [the classification of projective centralizers for irreducible subgroups](https://doi.org/10.1515/jgth-2018-0021). The alternating-pairing mechanism is classical. The issue here is simultaneous divisibility on the monodromy layers, realization of the specified subgroup of local characters, and control of extra twists. [Local reciprocity](https://jmilne.org/math/CourseNotes/CFT.pdf#page=116) and Tate lifting are inputs, not new proofs. No novelty or packet-multiplicity claim is made.

Arithmetic checks below cover 247 invariant-factor types of order at most 128 and 1,853 candidate subgroup-type inclusions. They check the even-factor divisibility calculation and 12,763 constructions of order pairs for $g\le64$ and $q=p^f$ with $p=2,3,5,7,11$ and $1\le f\le3$. These checks do not test the local lifting theorem.

```js
function check() {
  let types=0, inclusions=0, rows=0, orders=0;
  const gcd=(a,b)=>b ? gcd(b,a%b) : a;
  const divs=n=>Array.from({length:n},(_,i)=>i+1).filter(a=>n%a===0);
  function visit(a,x,alt,odd) {
    ++types;
    if(x!==alt*odd || alt*alt%x) throw Error('shape');
    function sub(j,prev,s,t) {
      if(j===a.length) {
        if((x/s*t)%alt) throw Error('orbit');
        ++inclusions; return;
      }
      for(const y of divs(gcd(prev,a[j]))) sub(j+1,y,s*y,t*(j%2===0?y:1));
    }
    sub(0,a[0],1,1);
    for(const v of divs(a.at(-1))) if(v>1 && v*x<=128)
      visit([...a,v],x*v,alt*(a.length%2===0?v:1),odd*(a.length%2?v:1));
  }
  for(let v=1;v<=128;v++)visit([v],v,v,1);
  for(const p of [2,3,5,7,11])for(let f=1;f<=3;f++)for(let g=1;g<=64;g++) {
    let h=g;while(h%p===0) h/=p;
    for(const d of [gcd(g,p**f-1),g/h*gcd(g,p**f-1)]) {
      ++rows;
      for(const m of divs(g*d)) {
        let a=gcd(g,m),b=m/a;if(a%b||g%a||d%b)throw Error('order');++orders;
      }
    }
  }
  return {types,inclusions,rows,orders};
}
console.log(check());
```
