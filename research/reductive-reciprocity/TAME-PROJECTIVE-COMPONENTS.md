# A sharp tame bound for projective components with prescribed monodromy

**Research draft for independent review.** Fix a nonarchimedean local field with residue cardinality $q$. Let $(r,N)$ be a complex Weil–Deligne parameter of positive dimension $n$, with finite inertia image. Let $m_j$ be the number of Jordan blocks of $N$ of size exactly $j$, and put
$$
 g=\gcd_{j:m_j>0}m_j.
$$
The following is about the centralizer of the **projectivized** parameter, not the image of its strict centralizer. In particular it does not change [the split PGL calculation](PGL-STRICT-CENTRALIZER.md).

**Claim.** Let $C$ be the subgroup of $\mathrm{PGL}(V)$ centralizing the projective Weil image and fixing $N$ under the adjoint action. Write $X=\pi_0(C)$.

1. For arbitrary ramification the exponent of $X$ divides $g$, and its order divides $g^2$.
2. If $r$ is tamely ramified, $X$ embeds in $C_g\times C_{\gcd(g,q-1)}$, where $C_a$ denotes a cyclic group of order $a$.
3. For **every** partition and **every** such field, a tamely ramified Frobenius-semisimple parameter realizes that entire group. Thus the maximum tame order at this Jordan type is exactly $g\gcd(g,q-1)$.

No irreducibility, boundedness of the full Weil action, determinant condition, or global realization is imposed. The extremizer may be reducible. This is not a formula for the multiplicity of an automorphic representation.

## 1. The scalar character and the primitive layers

For a representative $B$ of an element of $C$ write
$$
 B r(w) B^{-1}=\chi_B(w)r(w),\qquad BN=NB.
$$
The scalar is a character, independent of the representative, continuous by the matrix equation and of order dividing $n$ by determinants. Sending the class of $B$ to this character is a homomorphism. Distinct characters give linearly independent choices of intertwiner in $\mathrm{End}(V)$, since these are simultaneous eigenvectors of conjugation with distinct eigencharacters. In particular the image is finite. Its fibres are clopen: each is cut out by the displayed equations for one character, and there are only finitely many fibres. The kernel is connected by the [strict-centralizer argument](PGL-STRICT-CENTRALIZER.md), applied to all the matrices $r(w)$ together with $N$. Thus $X$ identifies with the group of self-twist characters respecting $N$.

Now form
$$
 P_j=\ker N^j\big/\big(\ker N^{j-1}+N\ker N^{j+1}\big).
$$
A Jordan chain contributes one dimension exactly when its length is $j$. The Weil action preserves this quotient because it scales $N$ under conjugation, and every $B$ induces an invertible intertwiner there. Taking determinants **on each nonzero primitive layer** gives $\chi_B^{m_j}=1$, proving the exponent assertion. Equivalently $g$ is the gcd of the ranks of $N^a$ for $a\ge0$, including the identity: those ranks are sums of $(j-a)_+m_j$ and their second differences recover the $m_j$.

## 2. Why the square divisibility does not require irreducibility

For any nonzero finite-dimensional complex representation $U$ of a group, let a finite character group $X$ preserve its isomorphism class by twisting. Then $|X|$ divides $(\dim U)^2$.

Indeed take an orbit of simple composition factors. Write $d$ for their common dimension, $b$ for their common multiplicity and $Y\subset X$ for the stabilizer of one simple $S$. Choose an intertwiner $B_\chi$ for each $\chi\in Y$. Schur’s lemma makes the conjugations by these matrices an honest action of $Y$ on $\mathrm{End}(S)$, even though the matrices themselves need not multiply coherently. For $\chi\ne1$, conjugating $B_\chi$ by a suitable group element scales it nontrivially, so its trace vanishes. Thus the trace of conjugation is zero there and $d^2$ at the identity. The average is the dimension of the invariant subspace, proving $|Y|\mid d^2$. The orbit contributes $b[X:Y]d$ dimensions, whose square is divisible by $|X|$. Prime by prime, every such contribution is divisible by $p^{\lceil v_p(|X|)/2\rceil}$; hence so is their sum. Apply this argument to every nonzero $P_j$. This proves $|X|\mid g^2$.

## 3. The tame upper bound

If wild inertia acts trivially, so does every self-twist on wild inertia. A tame character is determined by its values on arithmetic Frobenius $F$ and a tame inertia generator $\tau$. The relation $F\tau F^{-1}=\tau^q$ forces $\chi(\tau)^{q-1}=1$. Combined with §1 this gives the claimed embedding. In fact this upper bound also holds if the residue characteristic does not divide $g$, since then any character of exponent dividing $g$ kills the pro-$p$ wild inertia group.

## 4. Attaining both factors at the same time

Set $d=\gcd(g,q-1)$ and $M=d(q-1)$. Since $q\equiv1\bmod d$ and $d\mid g$, the sum $1+q+\dots+q^{g-1}$ is divisible by $d$. Hence $M\mid q^g-1$. Over the unramified extension of degree $g$, adjoin an $M$th root of a base uniformizer. This is a tame cyclic extension there by Eisenstein and the presence of all $M$th roots of unity. The arithmetic Frobenius of the unramified extension over the base lifts by fixing the chosen root, giving a quotient with $\tau^M=F^g=1$ and the relation of §3.

Let $\lambda$ be a primitive $M$th root, $\omega=\lambda^{q-1}$ of order $d$, and $\zeta$ a primitive $g$th root. On a $g$-dimensional space $U$ indexed cyclically modulo $g$, put
$$
 r_0(\tau)e_i=\lambda\omega^i e_i,\qquad r_0(F)e_i=e_{i-1}.
$$
Indeed $\lambda^q=\lambda\omega$ and $\omega^q=\omega$, so the defining relation holds, including at wraparound. The intertwiners $B_{a,b}e_i=\zeta^{bi}e_{i+a}$ realize
$$
 \chi_{a,b}(\tau)=\omega^{-a},\qquad \chi_{a,b}(F)=\zeta^{-b},
 \qquad 0\le a<d,\quad 0\le b<g .
$$
In particular the shift has length **$g$**, not $d$. The inertia eigenvalues may repeat.

For a length-$j$ string take basis $f_0,\ldots,f_{j-1}$, $N f_k=f_{k+1}$ with last image zero, and $w f_k=\nu(w)^k f_k$, where $\nu(w)=q^{\deg w}$ in the [pinned convention](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Reciprocity/RegularWeight/PadicGroups/LocalLanglands/Statement.lean#L22-L45). This gives $r(w)N=\nu(w)Nr(w)$. Take $m_j/g$ copies of $U$ tensored with this string for each $j$, with monodromy on the string factor alone. The resulting Jordan type is exactly the given one. Frobenius is semisimple since it acts on each grade by a scalar times a finite-order operator. The same $B_{a,b}$ on every copy commutes with $N$ and gives every pair of characters in the upper bound.

## 5. Small tests and scope

* Any block size occurring exactly once forces trivial $X$. More generally multiplicities two and three already force triviality, even though neither multiplicity is one.
* For two blocks of length two the maximum is four at odd $q$ and two at even $q$. For four blocks of length one the respective values at $q=5,3,4$ are sixteen, eight and four.
* To see what forgetting $N$ loses, take a nontrivial unramified quadratic $\eta$ and the Weil characters $1,\eta,\nu,\eta\nu$. With $N=0$ there is a self-twist by $\eta$. Send just the first line to the third by $N$ and kill the others. The Weil action is unchanged but the partition is now $(2,1,1)$, so no nonidentity self-twist survives. This is the smallest dimension in which adding monodromy can kill an existing self-twist: for ranks two and three a nontrivial twist has prime order equal to the rank. Its composition factors must then form one orbit of lines or a single simple of full dimension. In the first case all Frobenius eigenvalues have equal modulus; in the second $\ker N$ is a nonzero invariant subspace. Either way $N=0$.
* Exact exponent checks covered all 1,596 partitions of ranks 1–18 at $q=2,3,4,5,7,8,9,11,13,16,17,19,23,25$. They checked the finite quotient relation, both intertwining equations and exhaustion of the allowed character pairs (22,344 partition/field cases, 34,606 pairs). These checks do not replace the proofs.

**Context.** [Aubert–Baum–Plymen–Solleveld, equations (19)–(21)](https://link.springer.com/article/10.1186/s40687-016-0079-4) explain the component/self-twist dictionary in the local Langlands setting. Compare also [Guérin on irreducible projective centralizers](https://doi.org/10.1515/jgth-2018-0021). The point here is the simultaneous primitive-layer bound and an explicit tame extremizer for every prescribed partition. No priority claim is made.

### Reproduce the exponent checks

The two character coordinates are encoded as exponents of a common primitive g-th root, with ω chosen as its (g/d)-th power. Inertia eigenvalues are encoded separately modulo M.

```js
function checkTame() {
  const gcd = (a,b) => b ? gcd(b,a%b) : a;
  let partitions = 0, cases = 0, pairs = 0;
  function visit(n, cap, counts) {
    if (n > 0) {
      for (let j=1; j<=Math.min(cap,n); ++j) {
        counts[j] = (counts[j] || 0) + 1;
        visit(n-j, j, counts);
        --counts[j];
      }
      return;
    }
    ++partitions;
    const g = counts.reduce((a,b) => gcd(a,b), 0);
    for (const q of [2,3,4,5,7,8,9,11,13,16,17,19,23,25]) {
      ++cases;
      const d = gcd(g,q-1), M = d*(q-1);
      let u = 1;
      for (let i=0; i<g; ++i) u = u*q % M;
      if (u !== 1%M || counts.some(m => m%g)) throw Error("quotient");
      const w = i => (1+(q-1)*i)%M;
      for (let i=0; i<g; ++i)
        if ((q*w(i)-w((i+1)%g))%M) throw Error("Frobenius");
      const seen = new Set();
      for (let a=0; a<d; ++a) for (let b=0; b<g; ++b) {
        for (let i=0; i<g; ++i) {
          if ((w(i)-w((i+a)%g)+a*(q-1))%M) throw Error("inertia");
          if ((b*((i+g-1)%g)-b*i+b)%g) throw Error("shift");
        }
        seen.add(((g-a*g/d)%g)+":"+(g-b)%g);
        ++pairs;
      }
      for (let j=0; j<g; ++j) for (let b=0; b<g; ++b)
        if (seen.has(j+":"+b) !== ((q-1)*j%g===0)) throw Error("coverage");
    }
  }
  for (let n=1; n<=18; ++n) visit(n,n,[]);
  return {partitions,cases,pairs};
}
console.log(checkTame());
```
