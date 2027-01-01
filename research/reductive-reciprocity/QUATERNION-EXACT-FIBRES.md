# The same exterior can split into different numbers of local tuples

**Proposed exact count for review.** Assume the arithmetic tower, recovery and multiplicity results of [XXII](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex). In the quaternion family below there are three different counts: global classes at a given exterior, whole local tuples at that exterior, and copies of one pinned cusp. They are related by a finite linear map. This is a conditional calculation, not a verification of the underlying manuscripts or a general multiplicity bound.

## Statement

For $r\ge1$ put $n=8^r$, $H=\mathrm{SL}_n/\mu_{n/2}$ split over $\mathbf Q$, and $D=\widehat H=\mathrm{SL}_n/\mu_2$. For each $0\le e\le 4\binom r2$ one can arrange a tempered exterior for H with:

| Object | Number |
|---|---:|
| Strict global arithmetic indices at that exterior | $2^{2r^2}$ |
| Distinct tuples of whole local parameters | $2^e$ |
| Global indices giving **each** tuple | $2^{2r^2-e}$ |
| Cuspidal multiplicity of the fixed-datum generic tensor at **each** tuple | $2^{2r^2-e}$ |

The exterior is fixed **within each example**. We vary the field of induction, hence in general change the exterior, when we change $e$. All $2^e$ tuples agree almost everywhere. This is not a statement about the number of members in a local packet or a canonical assignment of a copy to an index.

For $r=1$ there are four classes, one tuple, four copies. For $r=2$ there are always 256 classes, but one can obtain **256, 128, 64, 32 or 16** copies per tuple. This reconciles the [fully detected family](QUATERNION-POWER-MULTIPLICITY.md) with the [no-detector lower bound](QUATERNION-CROSS-MULTIPLIERS.md). The argument here does not need a global scalar trivialization of a multiplier on the absolute Galois group. The quotient by signs already absorbs it.

## 1. Setup and the local detector

Use the [quaternion compositum and character, §§1–2](QUATERNION-POWER-MULTIPLICITY.md) with squarefree radicands as in §5 there. Thus $L/\mathbf Q$ is CM Galois with
$$ B=Q_8^r,\qquad V=B^{\rm ab}=\bigoplus_{i=1}^r V_i,\qquad V_i=\mathbf F_2^2.$$
Every decomposition group $D_v\subset B$ projects into a cyclic subgroup of each quaternion factor, so is abelian. Take the powered unitary Hecke character $\psi$ of L, unramified at all finite places, with pairwise distinct signed angular weights. Its induced Weil representation $R$ has determinant one. Pull it back by the Weil projection of the [marked tower](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L528-L570) and project to D, giving a bounded ordinary position $p$. The coset lines are indexed by B with the left regular permutation action.

Let $\mathcal B$ be the space of bilinear forms on V supported strictly above the block diagonal. Its dimension is $m=4\binom r2$. For the image $U_v$ of $D_v$ in V define
$$
 \partial:\mathcal B\longrightarrow\bigoplus_v \mathrm{Alt}^2(U_v,\mathbf F_2),\qquad
 b\longmapsto ((b+b^{\mathsf T})|_{U_v})_v.
$$
Only finitely many places matter, since cyclic images give zero. We prove the table with $e=\mathrm{rank}(\partial)$, then realize every rank.

## 2. Exhaustion from one regular circle

Let $p'$ be any competing index at the same exterior. Nontrivial Arthur action is impossible: it would put an eigenvalue off the unit circle in a faithful coefficient at a good place. [XXII, finiteness at a fixed exterior](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L707-L737) gives conjugacy of $p'(z)$ and $p(z)$ in D **for each** $z\in Z_{\mathbf Q}$. This is not yet conjugacy of the maps.

Write $N=Z_L$, the kernel of the quotient to B. The reference on N is diagonal. Its angular circle at infinity has distinct weights on the coset lines. In particular a generic point of that circle has centralizer exactly the diagonal torus T of D: no nonidentity permutation fixes all the angular weights, and finitely many exceptional angles can be avoided, including coincidences up to a scalar sign.

Here is the useful simplification. Choose one element of the angular circle with dense powers **in the circle**, and align its two values by conjugacy. This aligns the whole circle by continuity. The image $p'(N)$ is abelian, since every commutator in N maps to 1 under $p$ and hence under $p'$. So $p'(N)\subset T$. For $u\in N$ vary $t$ in the common angular circle. The two values at $ut$ are Weyl conjugate. Infinitely many $t$ use one Weyl element, forcing that element to fix the entire circle (a proper closed subgroup of a circle is finite). Its pointwise Weyl stabilizer is trivial. Thus $p'(u)=p(u)$ for every $u\in N$. No assumption that one circle is dense in a higher-dimensional torus is needed.

After alignment $p'(z)p(z)^{-1}$ centralizes the common N-image, hence belongs to T. It is a cocycle factoring through B, which acts on T by permutation. The residual conjugations are exactly T. So global classes inject into $H^1(B,T)$. For the adjoint diagonal torus $T_{\rm ad}$ we have
$$
 1\to\mu_{n/2}\to T\to T_{\rm ad}\to1,\qquad
 1\to\mathbf C^\times\to(\mathbf C^\times)^B\to T_{\rm ad}\to1 .
$$
The middle permutation module in the second sequence is coinduced. Shapiro gives $H^1(B,T_{\rm ad})\simeq H^2(B,\mathbf C^\times)$. The latter has size $2^m$ by the integral Künneth formula and divisibility of the coefficients: $H_1(Q_8,\mathbf Z)=V_i$, $H_2(Q_8,\mathbf Z)=0$ (see the [free 3-sphere argument](SLN-COMPONENT-AMBIGUITY.md)). Only the pairwise tensor terms remain. Therefore
$$
 \#H^1(B,T)\le \#\mathrm{Hom}(B,\mu_{n/2})\,2^m
 =2^{2r+m}=2^{2r^2}.
$$
Every competitor is elliptic: the fixed part of the traceless diagonal Lie algebra under regular permutation is scalar and traceless, hence zero.

## 3. All classes, with no missing scalar lifts

For $b\in\mathcal B$ and $h$ the image of $z$ in B, modify the monomial matrix on the line at $x\in B$ by
$$
 M_b(z)e_x=(-1)^{b(\bar h,\bar x)} R(z)e_x.
$$
It has determinant one since a nonconstant row contributes $n/2$ minus signs. The product defect is the scalar $(-1)^{b(\bar h,\bar k)}$ for images $h,k$. Thus $M_b$ gives an honest map into D. Multiply this map by any $\alpha\in\mathrm{Hom}(B,\mu_{n/2})$, identifying the centre by squaring scalars. Denote it by $p_{b,\alpha}$. It is bounded, is ordinary and agrees with $p$ on N.

The projective torus obstruction in the second exact sequence is precisely the displayed sign multiplier: use the diagonal discrepancy matrices as lifts to the permutation module. Commutators of lifts in different quaternion factors recover each coefficient of $b$. Thus different $b$ cannot be conjugate. At fixed $b$ a conjugator must be diagonal by §2. Its matrix lift would have diagonal ratios under translation by $h$ constant in $x$, giving a scalar character of B whose square is the ratio of the two central twists. All characters of B have square one. So the central twists are distinct too.

## 4. Which classes coincide locally?

**Necessity.** For a finite place lift $h,k\in D_v$ to the local Weil group. Their commutator lies in the inertia of the extension field: it is trivial in the abelian $D_v$ and has degree zero. The reference $R$ kills this inertia, by unramifiedness of $\psi$ and its conjugates. Hence the reference lifts commute. For $M_b$ the commutator of the two matrices is exactly
$$(-1)^{b(\bar h,\bar k)+b(\bar k,\bar h)}I.$$
It is unchanged by the choice of scalar lifts and is preserved by simultaneous conjugation in D. Thus equality of whole local classes forces equality of the corresponding detector values. At infinity the detector vanishes.

**Sufficiency.** For the difference of two forms write $b$ again. Suppose $b|_{U_v}$ is symmetric. Then its sign multiplier on $D_v$ is a sign coboundary. In fact every binary coordinate on $U_v$ lifts on $D_v$ to a $\mu_4$ character with the prescribed square: for a nonzero restriction of a factor coordinate use its cyclic order-four image, and multiply for linear combinations. In a basis of $U_v^\vee$, a symmetric off-diagonal pair is the coboundary of $(-1)^{e_i e_j}$. A diagonal term $e_i\otimes e_i$ is the coboundary of $(-1)^{\lfloor a/2\rfloor}$ for a lift $\mathrm i^a$ of $e_i$, by binary carry.

Write $u$ for the resulting sign cochain. On each free left $D_v$-orbit choose $x_0$ and put
$$ t(hx_0)=u(h)(-1)^{b(\bar h,\bar x_0)}.$$
Then $t(kx)/t(x)=u(k)(-1)^{b(\bar k,\bar x)}$. Diagonal conjugation therefore removes the discrepancy modulo signs. To absorb the central twist as well, multiply $t(hx_0)$ by a fourth-root character whose square is the required twist ratio. Rescale the whole diagonal to determinant one. This works for the entire local Weil action, including the real place, and all Deligne actions are trivial.

It follows that two constructed classes give the same tuple exactly when their detector values agree. All are equal at unramified places of L, so all have the same exterior. Together with §2 this proves exhaustion. In particular no possible additional arithmetic class on the Weil kernel was implicitly discarded.

## 5. From classes to multiplicity

The dual centre is constant, and the kernel of localization for central twists $K^1$ is zero by Chebotarev. This is **not** the assertion that local conjugacy implies the twisting character is locally trivial. For type A the [unit weight theorem](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L122603-L122616) and [ideal decomposition](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L120590-L120605) make every inserted weight one. Hence the average over each symmetry group in the [pinned-member formula](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L121750-L121792) is exactly one. The pinned discrete multiplicity is the number of indices over that tuple, namely $2^{2r+m-e}$. Since the tuple is bounded and the pinned member is locally generic everywhere, its discrete copies are cuspidal by the tempered cuspidality input cited in [XXIV](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXIV/paper.tex#L493-L507). This count neither labels individual embeddings canonically nor proves every copy has a global Whittaker period.

## 6. Realize each detector rank

Take any $e$ of the $m$ cross-block coordinate pairs. For each selected pair allocate two fresh primes, one to each of the corresponding squarefree radicands. Give isolated coordinates a fresh single prime. All primes are 1 modulo 8; require Legendre symbol $-1$ between paired primes and $+1$ between every other pair, using CRT, Dirichlet and quadratic reciprocity. The [CM quaternion construction, §5](QUATERNION-POWER-MULTIPLICITY.md) applies unchanged because all within-block symbols are positive.

At each paired prime the decomposition image on V is exactly the coordinate plane of that pair (one ramified and one unramified nonsquare direction). Every other prime gives an image of dimension at most one, including any extra primes ramifying only in the central layers. Each selected pair detects just its own matrix entry. Thus the detector has rank $e$.

| Rank at $n=64$ | First pair of radicands | Second pair | Tuples | Copies each |
|---:|---|---|---:|---:|
| 0 | 17, 89 | 257, 769 | 1 | 256 |
| 1 | 17, 353 | 41, 1097 | 2 | 128 |
| 2 | 17·353, 1721 | 41, 409 | 4 | 64 |
| 3 | 17·353, 1721 | 41·2593, 409 | 8 | 32 |
| 4 | 17·353, 1721·3001 | 41·2593, 409·11273 | 16 | 16 |

## 7. Finite checks

The JavaScript below generates all 16 detector masks at rank 64 and checks their local square data. For the nine full product planes in the abelianization it tests the 16 block multipliers on their inverse images, detecting 72 failures by commutators and checking 1,179,648 coset identities in the 72 invisible cases. For the remaining lines see the [carry tests](QUATERNION-CROSS-MULTIPLIERS.md). This is not a numerical verification of the automorphic formula.

```js
// Node.js. Quaternion elements: i^x j^y (-1)^z in bits 0,1,2.
const check=x=>{if(!x) throw Error("check failed")};
const bit=(x,i)=>(x>>i)&1;
const Q=(x,y)=>x^y^((bit(x,0)*bit(y,0)^bit(x,1)*bit(y,1)^bit(x,1)*bit(y,0))<<2);
const mul=(x,y)=>Q(x&7,y&7)+8*Q(x>>3,y>>3);
const v=x=>(x&3)+4*((x>>3)&3);
const B=(m,x,y)=>[0,1,2,3].reduce((s,i)=>s^
  bit(m,i)*bit(x,i>>1)*bit(y,2+(i&1)),0);
const range=n=>Array.from({length:n},(_,i)=>i);
let eq=0,fail=0,pass=0;
for(let a=1;a<=3;a++)for(let b=1;b<=3;b++){
  const D=range(64).filter(x=>[0,a,4*b,a+4*b].includes(v(x)));
  check(D.length===16);
  for(const m of range(16)){
    const visible=B(m,a,4*b);
    if(visible){
      check(mul(a,8*b)===mul(8*b,a)&&B(m,4*b,a)===0);
      fail++;continue;
    }
    // The block form vanishes identically on this plane.
    for(const x of D)for(const y of D){
      check(B(m,v(x),v(y))===0);
      for(let t=0;t<64;t++){
        check((B(m,v(x),v(mul(y,t)))^B(m,v(y),v(t)))===B(m,v(mul(x,y)),v(t)));
        eq++;
      }
    }
    pass++;
  }
}
const prime=n=>{for(let i=2;i*i<=n;i++)if(n%i===0)return false;return n>1};
const sq=(a,p)=>{let t=1,b=a%p;
  for(let k=(p-1)/2;k;k>>=1){if(k&1)t=t*b%p;b=b*b%p}
  return t===1};
const results=[];
for(const mask of range(16)){
  const primes=[],rad=[[],[],[],[]];
  function add(i,partner=-1){
    let p=primes.length?primes.at(-1)+8:17;
    while(!prime(p)||!primes.every(q=>sq(p,q)===(q!==partner)))p+=8;
    primes.push(p);rad[i].push(p);return p;
  }
  for(const k of range(4))if(bit(mask,k))add(2+(k&1),add(k>>1));
  for(let i=0;i<4;i++)if(!rad[i].length)add(i);
  let obs=0;
  for(const p of primes){
    const i=rad.findIndex(A=>A.includes(p));
    const neg=range(4).filter(j=>j!==i &&
      !sq(rad[j].reduce((x,y)=>x*(y%p)%p,1),p));
    check(neg.length<=1);
    const j=neg.length?neg[0]:-1;
    if(j>=0){check((i>>1)!==(j>>1));obs|=1<<(2*Math.min(i,j)+Math.max(i,j)-2)}
  }
  check(obs===mask);
  const sizes=range(16).map(m=>range(16).filter(n=>((m^n)&obs)===0).length*16);
  check(sizes.every(s=>s===sizes[0]));
  results.push([mask,256/sizes[0],sizes[0],rad]);
}
console.log({eq,pass,fail},JSON.stringify(results));
```
