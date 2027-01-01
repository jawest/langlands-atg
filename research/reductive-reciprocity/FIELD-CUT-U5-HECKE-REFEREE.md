# The Gaussian quintic at 3 and 7 and a dyadic decision at coefficient prime 37

## Verdict

I reproduce the two sphere sums at 3 and obtain an additional first sphere at 7. On the simple full-flag matrix line the eigenvalues, without division by the degrees, are
$$
 T_{10}^{(3)}=24,\qquad T_{11}^{(3)}=-2128,\qquad T_{10}^{(7)}=-2512 .
$$
The last value decides the dyadic question on the comparison and descent hypotheses below. **Type A is impossible. Type B follows with the central-sign argument alone in addition to the six-type reduction.** The small-level Siegel dimension calculation can be omitted. Over $\mathbf Q_{37}$ the obstruction uses the full square class, including the valuation. It needs neither rationality of a conjectural spin trace nor an integral spin lift.

The sources under review are [Exceptional Hecke, §§1–5][H] and [Exclusive Descent, §§1–6][D]. The group is definite over $\mathbf Q$, with $E=\mathbf Q(i)$, division algebra of degree five at split 5 as in [Identify, §1][I], trivial compact infinity type, division units at 5 and standard lattice stabilizers elsewhere. Comparison uses the definite matrix group $U(I_5)$ with flags at $2+i$. All arithmetic below uses the sphere **sums**, including repeated destinations.

### Logical scope

1. The matrix computations are finite. Their interpretation as automorphic matrix spaces uses the two lattice classes, stabilizers and dyadic incidence of [Compute][C] and [Replay][R]. I do not certify those genus or building theorems anew.
2. For the division result take the one-dimensional division kernel with dyadic $H=-11$ and the compact common-test trace identity of [Transfer][T] as in [D, §1]. For the standard Euler interpretation use [I, §§1–2] with its forward transfer and cyclic descent inputs. In particular assume a self-dual regular algebraic cuspidal determinant-one $P$ on $\mathrm{GL}_5/\mathbf Q$, trivial coefficient weight, untwisted Steinberg at 5, unramified at every odd prime except 5, with Gaussian restriction the indicated base change, and the split spherical trace compatibility below. These are substantive hypotheses.
3. For the spinor test use [Barnet-Lamb–Gee–Geraghty–Taylor, Theorem 2.1.1(1)–(3), pp. 33–34](https://arxiv.org/pdf/1010.2561#page=33) for this polarized regular algebraic cusp and [Conrad, Theorem C.5.7, p. 351 of the PDF](https://math.stanford.edu/~conrad/papers/luminysga3smf.pdf#page=351). To select B uniquely we also use the central-character exclusion of inertia rank two in [I, §3]. The arithmetic test without that input is specified below. No reverse transfer or December manuscript is used.

## 1. Reproduction and a normalization check

I inspected the Python in [H, §5], [D, §6] and its exact [Compute prefix, lines 109–317][base] before executing both programs with isolated Python, assertions enabled and two OpenBLAS threads. The programs import numerical and standard library routines, build arrays and dictionaries in memory and print results. There is no dynamic evaluation, subprocess, network or data-file input. The main operational costs are dense floating-point linear algebra, orbit dictionaries and integer products.

The first calculation returned the following signed totals in its printed order.
~~~
403 1 6145 289005 6520 56305580 -11 24 576 -264
~~~
The first two modular primes succeeded at every level. The second calculation gave full-flag dimension 2133, traces of $R,R^2$ equal to 37715 and 2017685, an integer null vector of maximum magnitude 164, and the verified minor of order 2132 modulo 1000003. At indices 10 and 1260 its entries were $-144,164$ and the two first-sphere quotients were 24. At 10 the cumulative selected two-step sums were 1901360 and 3064320. Thus $3064320/(-1440)=-2128$.

Here are the checks that matter for interpreting those outputs.

* The flag index uses projectively normalized lines and Plücker coordinates of planes. There are at most ten base-five digits, so the stride $10^7$ exceeds every code. The stored inverse of a transported basis passes to the quotient by its first columns. Repeated stabilizer actions in smaller quotients keep their multiplicities in the group order. Reduction uses $i=3$ and $64^{-1}=4$ modulo 5. The flag transport is by the inverse isometry. Omitting a common nonzero scalar is harmless.
* QR, SVD and LU propose data only. The dyadic $H+11I$ vector and $R$ annihilation are tested, and the modular inverse is multiplied back. For portability check the vector bound before the floating dot product or recompute with integers. The observed bound 164 and absolute row sum at most 41 make this check exact. The modular products have absolute sum below $2^{52}$ at the stated sizes, and the division error in taking a floor is smaller than the separation $1/p$ for nonintegral quotients. The trace contractions in [H] use signed 64-bit sums after reduction, needed since $321^2p^2$ can exceed $2^{53}$. The CRT bound follows from nullity times the product of row degrees. The rational ranks imported in [H] are genuinely needed for that route. The simple-line argument in [D] avoids them on the matrix side.
* In [D] multiplication by 16 before taking residues modulo 9 is a unit rescaling, valid even though $16\ne1\bmod9$. The rank-one identities, nonzero column, integrality and unitary norm checks certify accepted representatives independently of the seeds. The variable named $p$ in the prefix is changed from $1+i$ to a modular prime only after the dyadic key routine is finished. Reusing that routine later without restoring $p$ would be unsafe.

For the trace step use the polynomial projector onto the zero space of $(H+11I)^2+R^2$, where $R=15I+3H+T_{11}^{(2)}$. Take a single polynomial on the union of all finite spectra. Every partial flag space embeds by pullback in the full flag space. Thus each nonzero projected matrix space is the very same line. The weights $5,-5,-5,5,5,-5,1$ on the seven spaces give signed dimension one by comparison, hence the same scalar on the division line for any additional common spherical test. At either inert prime the nonidentity sphere misses all rational norm-one scalars, and matching noncentral classes have the same local integrals there. No additional stabilizer weight belongs in a trace. This reasoning requires the joint comparison, not just equality of dyadic dimensions.

## 2. Local calculation

Let $q=3$ or 7, with residue field upstairs of order $q^2$. For a unimodular lattice $L$ and neighbor $L'$ between $qL$ and $q^{-1}L$ write $U$ for the image of $qL'$ modulo $qL$. In rank $r=\dim U$ the intersection is the inverse image of $U^\perp$ by integrality and index. A lift $Z$ of the columns spanning $U$ must satisfy $Z^*Z=0\bmod q^2$. Replacing it by $Z+qY$ gives the linear equation on $Z^*Y$ with prescribed Hermitian part and free skew-Hermitian part. Modulo the intersection there are $q^{r^2}$ solutions. Self-duality follows by volume. Integral Witt completion gives one sphere per rank.

Counting zero norms by additive characters gives $(q^{10}-(q-1)q^5)/q$ vectors including zero since the nontrivial one-coordinate sum is $-q$. The number of lines is $l=(q^5+1)(q^2+1)$. Counting incident pairs gives $l(q^3+1)/(q^2+1)$ planes. The degrees are therefore $ql$ and $q^4(q^5+1)(q^3+1)$. In a two-step path compare the returning and outgoing lines in the middle lattice. Nonorthogonality leaves a nonzero denominator-$q^2$ term in the relative isometry. Equal lines leave a common hyperplane. For distinct orthogonal lines the intersection inside the middle has codimension two and no common fractional direction survives. Its index in either endpoint is $q^4$, giving precisely the second sphere. There are $(q^3+1)q^2 q$ continuations per edge. Dividing the resulting path degree by the second degree gives $q^2+1$, hence ten at 3. This verifies both the filter and the divisor.

For normalized unramified outer variables put $x=u+u^{-1}$, $y=v+v^{-1}$ on Gaussian base change. The first polynomial in rank five is
$$
 q^4(x+y)+q^3-q^2+q-1 .
$$
Indeed the extremal diagonal term with one $q^{-1}$ forces the upper unipotent integral by the first row. Its square-root modulus is $q^4$ from six ordinary and one double-weight coordinates. Signed permutation symmetry and elementary divisors then leave just the constant, obtained by subtracting $q^4(q^4+q^{-4}+q^2+q^{-2})$ from the degree. For rank three the same argument gives $q^2 y+q-1$. Thus the rank-five second sphere has mixed coefficient $q^6$ and single coefficients $q^4(q-1)$ by removing the first extremal coordinate. At 3 the remaining constant is $553392-729(81+1/81)(9+1/9)-162(81+1/81+9+1/9)=708$. This recovers $x+y=4/81$, $xy=-316/81$, hence the Gaussian reciprocal traces $2,-158/81$ and inverse factor $(1-X)^3(1+158X/81+X^2)$ for $X=9^{-s}$.

## 3. A further reading at 7

I used a third search, batching entire integral monomial orbits from the standard origin. The search picks representatives by dyadic moves, but accepts them only after checking the isometry, integral containment away from $q$ and leading rank one. Write $C=qg$ with $g$ the rational isometry, and $z$ a primitive column of $64C$ normalized in its first nonzero residue coordinate. With digit lift $r=z\bmod q$, use the key
$$
 (r,\ \mathrm{Im}(r^*z)/q\bmod q).
$$
Here the imaginary part is divisible by $q$, while $2\mathrm{Re}(r^*z)=r^*r\bmod q^2$ by the norm condition. Two lifts have the same key precisely when their difference divided by $q$ lies in the intersection hyperplane. Unit changes preserving the normalization add a multiple of the isotropic line there. This proves independence of the chosen column and clears the denominator issue.

The group of order 30720 consists of monomial matrices modulo scalar fourth roots. Reduction at 5 identifies those roots bijectively with the nonzero residues. For each new orbit use the lifted group to enumerate keys, and the inverse reduced group on the flag. If the same key occurs several times, two transports differ by a target integral stabilizer, so use one. For $g'=mC/q$, transport by $C^*m^{-1}$ up to scalar. The random seed controls only search time. Disjoint keys reaching the degree are the completeness certificate.

|prime|orbits|keys|sum at index 10|sum at index 11|eigenvalue|
|---:|---:|---:|---:|---:|---:|
|3|10|7320|−3456|864|24|
|7|518|5882800|361728|−90432|−2512|

The respective divisors were $-144,36$. The second run changed the seed, representative column and scaling as well as the flag. Both runs share the original dyadic flag routines. At 7 this gives
$$
 x+y=\frac{-2512-300}{2401}=-\frac{2812}{2401}.
$$

## 4. The spinor test

### Descent of coefficients

Let $\ell=71$ or $37$. Center the representation in BLGGT by undoing $|\det|^{-2}$ in its local correspondence. Self-duality and determinant one follow by comparison at good places. The single unipotent Jordan block at 5 forces irreducibility even after restriction to $\Gamma_E$ since restriction to a normal subgroup of finite index is semisimple and the block persists. The invariant pairing is symmetric in odd degree.

At split good primes the centered standard trace is rational by the split first Hecke operator on the rational division kernel line with factor $p^{-2}$ (or the inverse sphere). The split primes upstairs have density one. By Chebotarev the trace on $\Gamma_E$ is fixed by coefficient automorphisms over $\mathbf Q_\ell$. Isomorphic irreducible restrictions give extensions differing at most by $\epsilon=\omega_{E/\mathbf Q}$, which determinant one rules out. In an orthonormal basis over a sufficiently large finite Galois coefficient extension, each intertwiner can be scaled over the algebraic closure to be orthogonal, then uniquely chosen of determinant one by odd dimension. Uniqueness puts it over that extension and gives the cocycle condition. Galois descent gives a quadratic space over $\mathbf Q_\ell$ with the representation. This verifies the coefficient argument of [D, §4]. No split quadratic lattice assumption is needed.

Write $\delta_\ell$ for its spinor norm, valued in $\mathbf Q_\ell^\times/\mathbf Q_\ell^{\times2}$. Away from eigenvalue $-1$ use $\det((1+g)/2)$ by Zassenhaus. Characteristic polynomials here can be taken after Frobenius semisimplification. At 5 inertia is unipotent with trivial spinor norm, and at 2 inertia factors through the quadratic character $e=\epsilon_2$. Hence every quadratic component of $\delta_\ell$ is a product of $\epsilon$ and the character of discriminant $\ell^*=(-1)^{(\ell-1)/2}\ell$, by the quadratic discriminant list. In particular no character of conductor eight at 2 is allowed.

### The 71 check

For A take a dyadic Frobenius in $W_{\mathbf Q_2(i)}$ times an inertia element with $e=-1$. The spectrum is $1,1,1,-z,-z^{-1}$ with $z+z^{-1}=-3/2$, so the spinor class is $7/8$. At 71 the unit-part character gives $-1$ since 2 is square and 7 nonsquare. The character of discriminant $-71$ is trivial at 2 and positive at 3, so the unit-part sign at 3 must be negative. The rational reciprocal traces at 3 are $a=\pm2,b=\pm2/9$ by squaring and determinant one. For $a=2$ the class is $(2+b)/4$, either $5/9$ or $4/9$, both square at 71. Thus the implication from A to $a=-2$ in [D] survives. This is conditional on A, and does not exclude A by itself. For $a=-2$ one cannot use the nonsingular determinant formula.

### A stronger obstruction at 37

Use brackets for square classes in $\mathbf Q_{37}$. For some classes $U,V$ and every Galois element $g$,
$$
 \delta_{37}(g)=U^{(1-\epsilon(g))/2} V^{(1-\chi_{37}(g))/2}.
$$
This follows by applying the discriminant list to both the unit sign and valuation parity. At 5 the untwisted Steinberg Frobenius has eigenvalues $1,5^{\pm1},5^{\pm2}$ and no $-1$. Each inverse pair $r,r^{-1}$ contributes the class $[r]$. Since $\epsilon(5)=1$ and $(5/37)=-1$, we get $V=[5]$. Here and below the Legendre signs of $2,3,5,7$ modulo 37 are respectively $-,+,-,+$.

At 7 we have $\delta_{37}(\mathrm{Fr}_7)=U$. **This class cannot be trivial.** Indeed write the rational standard eigenvalues as $1,r,r^{-1},s,s^{-1}$, and put $a=r+r^{-1}$, $b=s+s^{-1}$, $h=a+b\in\mathbf Q_{37}$. These letters now refer to 7. The Gaussian restriction squares Frobenius, so
$$
 a^2+b^2=4-\frac{2812}{2401},\qquad
 2(2+a)(2+b)=(h+2)^2+\frac{2812}{2401}.
$$
The last fraction has valuation one since $2812=37\cdot76$. The right side cannot vanish by parity of valuations. This excludes eigenvalue $-1$ before applying Zassenhaus. If the spinor class were trivial, $(2+a)(2+b)/16$ would be a square, giving
$$
 (49(h+2))^2-2Y^2=-2812
$$
for some $Y\in\mathbf Q_{37}$. The left side is a norm from the unramified quadratic extension since 2 is nonsquare. Its valuation must be even. This contradiction works without a bound or integrality on $h$.

It follows immediately that rank-zero inertia is impossible, since $U$ is the spinor class on a dyadic inertia generator mapping to $-1$ under $e$. For A the adjusted dyadic element of the 71 check has class $UV$, since $(2/37)=-1$. But $[7/8]=[2]=[5]=V$, forcing $U=1$. This excludes **A itself**, including the two zero-spin rows at 3. Retaining only the unit sign in this argument would leave the possibility of an odd valuation. The evaluation at 5 and the full square-class computation remove it.

Two further checks refine the result.

* At 3 the class is again $U$ since $(3/37)=1$. Thus $(a,b)=(2,-2/9)$ at 3 is impossible in **either** type by its square class $[4/9]$. The row $(2,2/9)$ gives $[5]$ and survives this test. No selection between the zero-trace rows is asserted.
* In the notation $(a,b,c)$ of [I, §2] for dyadic types, $(0,2,0)$ gives adjusted class $[1/8]=V$, impossible. For $(0,0,1)$ inertia negates just the $z,z^{-1}$ plane. On this plane the determinant of the form has class $[4-(z+z^{-1})^2]=[7/4]$. Indeed the skew-adjoint operator $J=F-F^{-1}$ there squares to $-7/4$, so a nonisotropic vector and its $J$-image give that determinant class. The product of the two orthogonal reflections has spinor norm $[7/4]=1$, again impossible.

### Exactly what selects B

The six preliminary types are $e^a$, $b$ copies of $\eta e$, $2-b$ copies of $\eta$, and $\zeta^{\pm1}e^c$, with $\eta$ the unramified sign, $\zeta(\mathrm{Fr})=z$, $(a,b)=(0,0),(0,2),(1,1)$ and $c=0,1$. The arithmetic above leaves **only** $(1,1,0)$ and $(1,1,1)$. To remove the former use the following additional automorphic input from [I, §3], with [Arthur §§1.4–1.5](https://doi.org/10.1090/coll/061) and [Gee–Taïbi §8.1](https://www.numdam.org/article/JEP_2019__6__469_0.pdf#page=49). Require occurrence on split $\mathrm{Sp}_4$ for the simple generic parameter with the indicated tempered Levi packet at 2, holomorphic weight three at infinity, Steinberg at 5 and spherical elsewhere. The local three lines $e,\eta,\eta e$ are the adjoint of the unramified-quadratic induction with determinant $\eta e$ in [I]. Its inducing character on $1+2t$ has value $(-1)^{\mathrm{Tr}_{4/2}(h\bar t)}$ for $h^2+h+1=0$, so evaluates to $-1$ at $-1$. Restriction to $\mathrm{SL}_2$ retains that central sign. Klingen induction adds the sign $(-1)^c$ on $-I$ from $\zeta e^c$. The other local signs are positive, including $\det^3(-I_2)=1$. Rational central triviality therefore forces $c=1$. This gives B, with standard inverse Euler polynomial $1+X$ at 2 and conductor $2^8 5^4$. This last step is explicitly spectral. The 37-adic calculation replaces the small-level dimension argument and does not replace the assumed occurrence and local packet comparison.

## 5. Reproduction of the additional test

Append this block directly to [Compute lines 109–317][base] in place of the rest of Compute. Use NumPy and SciPy, 64-bit integers and assertions enabled. For the second run replace the block from `i=row(0)` onward by the same code with the following edits. Take the first index in origin zero other than 10 with absolute vector coordinate at least 30, use seed 127, allow 60000 steps, and in the key routine take the last primitive column of $32C$ instead of the first of $64C$. The runs finished the 7 search at loop indices 11506 and 8044 respectively. The stopping assertion matters if the random generator or enumeration order changes. The independent simple-line minor certificate remains the one checked in [D].

~~~python
part=(1,)*5
M,H=compute(part)
nodes,maps=tree(part)
W=H+11*N.eye(len(M))
U,S,V=la.svd(W)
v=V[-1];v=v/min(abs(v[abs(v)>1.e-7]))
print('v',max(abs(v)),max(abs(v-N.rint(v))))
v=N.rint(v).astype(int)
assert v.any() and not (W@v).any() and not (M@v).any()
def row(o):
    return max([i for i,(b,_,_) in enumerate(nodes) if b==o],key=lambda i:abs(v[i]))

def change(A,t,b):
    # A maps L_t to a 2-neighbor of L_b. Correct only at 2.
    ans=[]
    for a,c in edges[t].values():
        V=A@a
        if integral(bi[b]@V@bases[c]): ans.append((V,c))
    assert len(ans)==1
    return ans[0]

i=row(0)
Q=groups[0]
J=Q.argmax(axis=2) # monomial column per row
Z=N.array([0,1,-1j,1j,-1])[Q.max(axis=2)]
G=Z[:,:,None]*I[J]
assert (mod5(G)==Q).all()
W=inverse(Q)@nodes[i][1]%5
rng=N.random.default_rng(90)
def test(q,z):
    def keys(C,allg):
        assert integral(64*C)
        B=C*64
        j=N.where(((B.real%q!=0)|(B.imag%q!=0)).any(axis=0))[0][0]
        if allg:X=Z*B[J,j]
        else:X=B[None,:,j]
        x=X.real.astype(int)%(q*q);y=X.imag.astype(int)%(q*q)
        l=((x%q+y%q)>0).argmax(axis=1)
        t=N.arange(len(l))
        c=x[t,l,None];d=y[t,l,None]
        e=N.array([0]+[pow(a,-1,q) for a in range(1,q)])[(c*c+d*d)%q]
        a,b=(c*x+d*y)*e%(q*q),(c*y-d*x)*e%(q*q)
        return ((a%q+q*(b%q))@((q*q)**N.arange(5)))*q+((a%q*b-b%q*a).sum(1)%(q*q))//q
    goal=q*(q**5+1)*(q*q+1)
    seen=set();todo=[];total=0
    def add(C,t):
        nonlocal total
        if int(keys(C,False)[0]) in seen:return
        assert integral(bi[0]@C@bases[t]) and N.array_equal(C.conj().T@C,q*q*I)
        B=C*64
        r,s=N.argwhere((B.real%q!=0)|(B.imag%q!=0))[0]
        a=B*B[r,s]-B[:,s,None]*B[None,r,:]
        assert not (a.real%q).any() and not (a.imag%q).any()
        vals,ii=N.unique(keys(C,True),return_index=True)
        assert seen.isdisjoint(vals)
        seen.update(vals)
        todo.append((C,t))
        total+=int(v[locate(maps,N.full(len(ii),t),mod5(C.conj().T)@W[ii]%5)].sum())
        print(q,len(todo),len(seen),goal,total,flush=True)
    z=N.array(z)
    add(q*I-2*N.outer(z,z),0)
    for step in range(20000):
        if len(seen)==goal:break
        C,t=todo[rng.integers(len(todo))]
        add(*change(h@G[rng.integers(len(G))]@C,t,0))
    assert len(seen)==goal and total%v[i]==0
    print('lambda',q,i,v[i],total,total//v[i],step)
test(3,[1,1,1,0,0])
test(7,[2,1,1,1,0])
~~~

The trace calculations distinguish local possibilities within the hypothesized transfer. They provide no identification of a motive, global spin normalization or database form by finitely many Euler factors.

[H]: https://github.com/jawest/langlands-atg/blob/912a627179e0e036dae5479846542e74c0f2a7b0/research/reductive-reciprocity/FIELD-CUT-U5-EXCEPTIONAL-HECKE.md
[D]: https://github.com/jawest/langlands-atg/blob/912a627179e0e036dae5479846542e74c0f2a7b0/research/reductive-reciprocity/FIELD-CUT-U5-EXCLUSIVE-DESCENT.md
[I]: https://github.com/jawest/langlands-atg/blob/912a627179e0e036dae5479846542e74c0f2a7b0/research/reductive-reciprocity/FIELD-CUT-U5-403-IDENTIFY.md
[C]: https://github.com/jawest/langlands-atg/blob/912a627179e0e036dae5479846542e74c0f2a7b0/research/reductive-reciprocity/FIELD-CUT-U5-403-COMPUTE.md
[R]: https://github.com/jawest/langlands-atg/blob/912a627179e0e036dae5479846542e74c0f2a7b0/research/reductive-reciprocity/FIELD-CUT-U5-403-REPLAY.md
[T]: https://github.com/jawest/langlands-atg/blob/912a627179e0e036dae5479846542e74c0f2a7b0/research/reductive-reciprocity/FIELD-CUT-U5-403-TRANSFER.md
[base]: https://github.com/jawest/langlands-atg/blob/918dd8ac1dbcd069e5b99368c958bed87d9808b8/research/reductive-reciprocity/FIELD-CUT-U5-403-COMPUTE.md#L109-L317
