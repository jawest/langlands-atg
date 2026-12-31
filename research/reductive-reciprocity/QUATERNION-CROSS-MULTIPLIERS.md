# Turn the undetected quaternion multipliers into extra cuspidal copies

**Research draft for independent review.** The original [quaternion-power argument](QUATERNION-POWER-MULTIPLICITY.md) arranged detector primes to eliminate the cross-factor obstruction. Here we choose a **different field** so those multipliers split on every decomposition group. They then give additional ambient GL twist classes, not just more choices of a central character inside one class.

**Proposed lower bound.** For each $r\ge1$, put $n=8^r$ and $H=\mathrm{SL}_n/\mu_{n/2}$ over $\mathbf Q$. There is an irreducible cuspidal representation of $H(\mathbb A)$ with cuspidal multiplicity at least
$$
 2^{4\binom r2}\,4^r=2^{2r^2}=n^{(2/9)\log_2 n}.
$$
The proof uses the classical induction and restriction inputs of [the rank-eight construction, §3](SLN-COMPONENT-AMBIGUITY.md), not general GL reciprocity. The proposed lower bound is **256 at rank 64**, not sixteen. This is not a contradiction to the exact detector-family result: the decomposition groups are intentionally different. There is no claim of priority, exactness, or machine verification.

## 1. Switch off all detectors

In [the CM construction, §§1–2](QUATERNION-POWER-MULTIPLICITY.md) choose the $2r$ distinct prime radicands all congruent to one modulo eight and pairwise quadratic residues, including across different pairs. Inductively choose each new prime congruent to one modulo eight times the product of the earlier primes. Quadratic reciprocity gives both directions. For $r=2$, one choice is $(17,89),(257,769)$.

Use the same CM quaternion compositum $L$ with group $B=Q_8^r$ and elementary abelian quotient $V=B^{\rm ab}=\mathbf F_2^{2r}$. Write $\bar h$ for the image of $h\in B$. The extension with group $V$ is just the compositum of the quadratic radicands. At a ramified prime all the other radicands are local squares, at 2 they are all squares, and at infinity they are positive. Elsewhere the decomposition image in $V$ is cyclic by unramifiedness. Thus every decomposition subgroup $D\subset B$ has image in a line in $V$, **not necessarily cyclic in $B$**.

Take the powered unitary algebraic inducing character of that construction, with all signed infinity weights distinct. Its induced representation $R$ has determinant one. Use the coset lines indexed by $x\in B$, with $R(\gamma)e_x$ a multiple of $e_{hx}$ for $h$ the image of $\gamma$. We can use the Weil realization or the geometric coefficient-prime realization, with finite characters identified by class field theory.

## 2. The signs are globally removable upstairs, but not on the finite quotient

Choose a bilinear form $b$ on $V$ with arbitrary two-by-two blocks strictly above the block diagonal (one two-dimensional block per quaternion factor), zero elsewhere. Put
$$
 c_b(h,k)=(-1)^{b(\bar h,\bar k)}.
$$
These $2^{4\binom r2}$ cocycles on $B$ are distinct even modulo complex scalar coboundaries: the commutator on two commuting lifts in different factors detects each coefficient. A coboundary has trivial commutator there.

But the inflation to the absolute Galois group is a **sign** coboundary. Indeed each coefficient gives the cup product of two quadratic characters from different prime radicands. The corresponding quaternion algebra splits locally everywhere: at a radicand prime the other is a square, at 2 and infinity both are squares, and at all other odd primes both are units. By the local-global theorem for the Brauer group and the Kummer sequence, the class vanishes in $H^2(\mathbf Q,\mu_2)$. Equivalently, one can use the construction of a quaternion extension from **each cross pair**: its central extension class is the sum of the two character squares and the cross cup. Each square already vanishes since each prime character lifts to a quartic character modulo that prime. This gives the same vanishing, without assuming the cross-pair extension lies in $L$.

Choose a continuous $f_b:\Gamma_{\mathbf Q}\to\{\pm1\}$ with
$$
 f_b(\gamma)f_b(\delta)/f_b(\gamma\delta)=c_b(h,k).
$$
It is not generally a character. Its restriction to $\Gamma_L$ is a character and is invariant under $\Gamma_{\mathbf Q}$, since the multiplier is inflated. Define
$$
 R_b(\gamma)e_x=f_b(\gamma)(-1)^{b(\bar h,\bar x)}R(\gamma)e_x .
$$
The signed permutation rule produces exactly the multiplier $c_b$, cancelled by the cochain. These are honest representations. The determinant remains one: $n$ is even and a nonconstant sign row has $n/2$ minus signs, an even number. The line at the identity has stabilizer $\Gamma_L$ and its character is the original inducing character times $f_b|_{\Gamma_L}$. Thus $R_b$ is still induced from a character of the **same** field. Distinct infinity weights are unchanged by this finite twist, so the induction remains irreducible.

## 3. Local untwisting, including nonsplit decomposition groups

On a decomposition group with nonzero image $\langle v\rangle$ in $V$, write $\bar h=e(h)v$. There is a character $\theta:D\to\mu_4$ with $\theta^2=(-1)^e$. Indeed project to a quaternion factor where $v$ is nonzero. The preimage in that factor of the indicated line in its abelianization is cyclic of order four. Take a faithful character of that cyclic group. If $\theta(h)=\mathrm i^{a(h)}$ with $0\le a(h)<4$, then
$$
 u(h)=(-1)^{b(v,v)\lfloor a(h)/2\rfloor}
$$
has coboundary $c_b|_D$ by the binary carry identity. For zero image take $u=1$. Consequently $\lambda_v=f_b|_{\Gamma_v}/u$ (pull back $u$) is a genuine quadratic or trivial character.

On each left $D$-orbit of coset lines choose $x_0$. The diagonal entries $t(hx_0)=u(h)(-1)^{b(\bar h,\bar x_0)}$ satisfy
$$
 t(kx)/t(x)=u(k)(-1)^{b(\bar k,\bar x)}.
$$
Thus $R_b$ restricted locally is conjugate to $R$ twisted by $\lambda_v$. The formula works on the whole decomposition group, not one Frobenius at a time. The same calculation works on local Weil groups using the finite quotient. For each $\alpha\in V^\vee$, its restriction to $D$ also has a fourth-root-valued square root $\eta_v$ (either $\theta$ or the trivial character), and the diagonal orbit construction gives $R_v\simeq R_v\otimes\eta_v$.

## 4. Why the GL twist classes are distinct

Suppose $R_{b'}\simeq R_b\otimes\lambda$ for a scalar character. Determinants force $\lambda^n=1$. On $\Gamma_L$ we have the same distinct labeled characters multiplied by common finite twists. No different labels can be identified by a finite twist, by their infinity or Hodge–Tate weights. The intertwiner is therefore diagonal. Evaluating on $\Gamma_L$ shows that $f_{b'}/(f_b\lambda)$ is trivial there. Because its coboundary is inflated from $B$, it is constant on the cosets and descends to a cochain on $B$. This would split $c_{b'-b}$, impossible unless $b'=b$. For fixed $b$, the same argument says every self-twist factors through $B$, hence has square one.

## 5. Counting actual copies

Use the tower of quadratic automorphic inductions as in [the earlier proof](QUATERNION-POWER-MULTIPLICITY.md#3-unconditional-automorphic-multiplicity-lower-bound), now on each of the modified Hecke characters. The local compatibility and cuspidality inputs are [Henniart (2012)](https://www.numdam.org/item/BSMF_2012__140_1_1_0/), in the same scope as before. Every intermediate noninvariance follows from the disjoint labeled infinity weights. Denote the resulting cusps by $P_b$. Their central characters are trivial. An automorphic character carrying $P_b$ to $P_{b'}$ has order dividing $n$; rank-one reciprocity and Chebotarev on the induced geometric realizations at good primes give the forbidden global intertwiner of §4 unless $b=b'$. This step requires no general attachment of Galois representations to unknown cusps.

In the ambient $\mathrm{GL}_n\times\mathbf G_m$ take $P_b\boxtimes\alpha$ for every pair $(b,\alpha)$. These are trivial on the central kernel $z\mapsto(zI,z^{n/2})$. Locally, twisting the base pair by $(\lambda_v\eta_v)\circ\nu$ for $\nu(m,q)=\det(m)q^{-2}$ realizes the new pair up to equivalence: the GL part is $P_{b,v}$ and the scalar part is $\alpha_v$. Thus their restrictions all contain the same fixed-datum generic constituent, with a nonzero global Whittaker vector after translation. Globally no two pairs are related by a twist along $\nu$: §4 separates different $b$, and a self-twist has trivial square for fixed $b$. The [positive-real-center Fourier orthogonality argument](SLN-COMPONENT-AMBIGUITY.md#3-four-orthogonal-cuspidal-copies-unconditionally-on-gln) gives orthogonal restriction spaces. Hence the product count in the claim.

## 6. Comparison with the arithmetic tensor curve

There is a separate conditional test of the count. In [OpenAI Paper XXII, Indices and Linear recovery](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L619), use the ordinary bounded Weil parameters above, projected to $\mathrm{SL}_n/\mu_2$, with trivial Arthur factor. Twist by $\alpha$ in the centre via $\mu_n/\mu_2\simeq\mu_{n/2}$. They are elliptic by irreducibility and finiteness of self-twists. They give identical local tuples by §3 and are globally distinct by §4: a conjugacy after lifting to matrices would supply a scalar twist whose square is the ratio of the central characters. The split constant centre has $K^1=0$ by Chebotarev. Local conjugacy is **not** local triviality of the central cocycle.

Consequently, under [XXII’s pinned-member formula](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L121758), these give at least the displayed number of summands of weight one in type A. This is the same lower bound, not an additional factor. At $r=1$ this predicts the four separate contributions rather than one packet contribution of dimension four. An independent exact upper count via XXII must still exhaust the projective parameters at that exterior. Its [SO₈ example](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L872) illustrates the distinction between global indices and local tuples.

## 7. Rank-64 controls

The code below encodes $i^x j^y(-1)^z$ by three bits in each factor. It checks sign determinants, all 4,194,304 multiplier equations on coset lines, all 120 pairwise cross-commutator distinctions and 15,360 local sign coboundary identities on the full inverse images of the fifteen lines. These are finite checks, not proof of the automorphic input or a Lean replay.

```js
function verify(){
  const bit=(x,i)=>(x>>i)&1, parity=x=>bit(x,0)^bit(x,1)^bit(x,2)^bit(x,3);
  const Q=(x,y)=>x^y^((bit(x,0)*bit(y,0)^bit(x,1)*bit(y,1)^bit(x,1)*bit(y,0))<<2);
  const mul=(x,y)=>Q(x&7,y&7)+(Q(x>>3,y>>3)<<3);
  const v=x=>(x&3)+((x>>3&3)<<2);
  const B=(mask,x,y)=>parity(mask&((x&3)*bit(y,2)+4*(x&3)*bit(y,3)));
  let cochains=0,commutators=0,localPairs=0;
  for(let mask=0;mask<16;mask++){
    for(let x=0;x<64;x++) {
      let signs=0;
      for(let t=0;t<64;t++) signs+=B(mask,v(x),v(t));
      if(signs%2) throw Error("det");
      for(let y=0;y<64;y++) for(let t=0;t<64;t++){
        if(B(mask,v(y),v(t))^B(mask,v(x),v(mul(y,t)))^
           B(mask,v(mul(x,y)),v(t))^B(mask,v(x),v(y))) throw Error("multiplier");
        cochains++;
      }
    }
    for(let n=0;n<mask;n++){
      if(![1,2].some(x=>[8,16].some(y=>mul(x,y)===mul(y,x) &&
              B(mask^n,v(x),v(y))))) throw Error("undetected");
      commutators++;
    }
    for(let w=1;w<16;w++){
      const H=Array.from({length:64},(_,x)=>x).filter(x=>!v(x)||v(x)===w);
      const f=x=>B(mask,w,w)*bit(x,w&3?2:5);
      for(let x of H) for(let y of H){
        if((f(x)^f(y)^f(mul(x,y)))!==B(mask,v(x),v(y))) throw Error("local");
        localPairs++;
      }
    }
  }
  return {cochains,commutators,localPairs};
}
console.log(verify());
```
