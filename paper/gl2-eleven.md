# Eleven standard legs, stable at 2, through a new modular point map

Work with split GL₂ over $\mathbf F_2$ and its compatible extensions, integral coefficients $\mathcal O=\mathbf Z_3$ and residue extension $k=\overline{\mathbf F}_3$. Use one primitive tame generator and compatible arithmetic lift. Let $F=F_2$ denote the actual transport of geometric maps, with the indicated source and target arrows, and $\Delta=F-1$. In particular $F_4=F^2$ and $F_{256}=F^8$. Bars denote reduction and $\Pi$ the modular regular projection. 

**Result.** There is a flat Weil subobject $243X_{11}\subset\Lambda\subset X_{11}$ in the integral affine-flag perverse heart, defined already over 2. Four independent *modular* point maps into $\bar\Lambda$ remain independent after $\Pi$. On their span $F=1+D$ with $Dc_j=c_{j+1}$ and $Dc_3=0$. Hence
\[
                  (F_{256}-F_4)c_0=2c_3\ne0.
\]
The first marked map does not lift to an integral point map into $\Lambda$. This is outside the fixed integral point-multiplicity model. The common construction and its uniform extension at all odd primes are given in §5. No minimality, unmarked Jordan distinction or integral regular-quotient equivalence is asserted.

## 1. Geometric inputs and the source quotient

Let $J$ be the standard minuscule central sheaf and $X_n=J^{\star n}$. Use the determinant point inclusion $z:Z\to X_2$ from the corrected alternating projector. For the underlying inputs see [Achar–Riche](https://lmbp.uca.fr/~riche/central.pdf) §§1.3, 2.2.4, 3.4–5, 5.3.1 and 9.5, and [BRR](https://arxiv.org/pdf/2005.05583v2) Proposition 5.2, Theorem 5.4, Corollary 9.3 and Proposition 9.4 after reduction only. The shifted exact central specialization and its tensorator give flat standard powers with ordinary induced transport. The standard spherical leg has odd parity, so the corrected exchange is minus raw fusion exchange. On the spherical square its alternating projector $(1-\tau)/2$ is supported at the determinant point: the corrected exchange is $+1$ on the open shifted line, as detected on top cohomology. Exact faithful spherical cohomology gives a free alternating line. The scalar modification specializes to a point. Choose its sign so that the projected map is $ve-ev$ with $Nv=e,Ne=0$ on the projected standard $W$.

Here $N=m_J-1$ has image at the nodal point by the smooth complement of the node. Inverse rotation is trivial on the point, hence $N^2=0$ integrally and $F(N)=2N$. Let $I$ be the maximal point subobject. The quotient by $I$ has no point subobject by degree-zero perverse costalk, so is flat because its 3-kernel is supported on the point. Thus after reduction $\Pi\bar I$ lies in $\ker N$ and contains $\operatorname{im}N$ on $W$. Both equal $ke$. The free point module $I$ therefore has rank one, and $J\to I$ from $N$ is epic by the nonzero projected reduction and Nakayama on that line. This uses exact projection preserving the length-zero simple. 

Put
\[
 V=Z^{\star 5}\star J,\qquad K=\ker(1\star N:V\to V),\qquad P=V/K .
\]
Here $1$ denotes the identity on the five determinant factors. Convolution by the point product is translation. Thus $P$ is a free rank-one point object **with quotient arrow**. The isomorphism $P\to R=Z^{\star5}\star I$ induced by $N$ is geometric of relative arithmetic weight 1, that is, its transport is twice itself. All terms of $0\to K\to V\to P\to0$ are flat so it reduces exactly. In projected coordinates the kernel is the $e$ line and the quotient the class of $v$, suppressing the common determinant. It matters that $K$ is the entire geometric kernel, not just the visible point line. For example on the smooth part of the last standard factor $N$ vanishes, so $K$ contains that nonpoint restriction.

## 2. Four integral eigenmaps and the modification

Start with $z^{\star5}\star\mathrm{id}_J:V\to X=X_{11}$. For $i=0,1,2$ form $f_i$ by applying $N$ to the first leg of each of the first $2i$ pairs. Form $f_3$ by applying $N$ to the first leg of all five pairs and to the last free leg. These are actual maps by convolution of the indicated maps on the factors. Their relative weights are $F(f_i)=4^i f_i$. We have $f_3|_K=0$ before projection. On projection, writing $w=e,v$ on the last leg, the signed words are
\[
 f_i(w)=(ee)^{\otimes 2i}(ve-ev)^{\otimes(5-2i)}w\quad(i=0,1,2),\qquad
 f_3(v)=e^{\otimes11},\quad f_3(e)=0 .
\]
All seven nonzero columns have disjoint supports. The first three maps carry nonpoint standard translation modules.

Write $x_i=(4^i-1)/3$, so $x=(0,1,5,21)$. Define $f=\sum f_i$, $g_j=\sum x_i^j f_i$ with $g_0=f$, and
\[
 h=\sum_i\frac{x_i^3-x_i}{3} f_i,\qquad
 (h_i)=(0,0,40,3080).
\]
Then $\Delta^j f=3^j g_j$. In the integral perverse heart set
\[
 \Lambda=243X+\sum_{i=0}^{2}\operatorname{im}(f_i|_K)
               +\sum_{j=0}^3\operatorname{im}(3\Delta^j f).
\]
It is flat as a subobject. It is stable under $F$ in both directions: the kernel maps are eigenmaps with unit eigenvalues, the last four generators transform unitriangularly modulo $243X$ since $3\Delta^4 f=243g_4$, and $243X$ itself is stable. It is an iterated inverse image, using $\Lambda+3^tX$ for $0\le t\le5$ and taking the next object's image modulo three as center. All choices are fixed for both extensions.

Let $a_j=3\Delta^j f:V\to\Lambda$. We have
\[
         a_0=3g_0,\quad a_1=9g_1,\quad a_2=27g_2,\quad
         a_3=9a_1+243h .
\]
Thus the final generator can be omitted in generating $\Lambda$. Crucially **each $a_j$ takes $K$ into $3\Lambda$** by the separate, unscaled kernel maps and $f_3|_K=0$. Therefore $\bar a_j$ factors through an actual point map
\[
                c_j:\bar P\longrightarrow\bar\Lambda .
\]
Dividing by three in the original ambient object would destroy this conclusion. The quotient arrow makes the factorization compatible with transport.

## 3. Exact independence test inside the modified reduction

Consider the epimorphism after reduction and projection induced by $f_i|_K$ for $i=0,1,2$, $a_0,a_1,a_2$, and $243\,\mathrm{id}$:
\[
 E:(\Pi\bar K)^3\oplus(\Pi\bar V)^3\oplus\Pi\bar X
          \twoheadrightarrow \Pi\bar\Lambda .
\]
The projected dimension of the target equals that of $\Pi\bar X$, namely $2^{11}$. Indeed for one step $3S\subset S'\subset S$ with center $C=S'/3S$, multiplication by three gives $0\to\bar S/C\to\bar S'\to C\to0$. Apply exact projection and iterate. Hence the kernel of $E$ has dimension $3+6=9$.

Three dimensions in the middle summand are the three copies of $\Pi\bar K$ already killed. Six more dimensions lie entirely in the last summand:

* the three independent $f_i(e)$, $i=0,1,2$, because $243f_i|_K$ lands in $3\Lambda$,
* the three $g_j(v)$ for $j=0,1,2$, because $243g_j$ lands in $3\Lambda$.

The latter are independent by the Vandermonde minor on $x_0,x_1,x_2$ modulo three. Their word supports are disjoint from the $e$ columns. This exhausts the kernel. Thus $c_0,c_1,c_2$ survive independently from the three middle quotients. The fourth is represented in the last summand by $h(v)$, independent of the six killed directions: the matrix with columns $1,x,x^2,(x^3-x)/3$ is invertible modulo three. Subtract row zero from row three to obtain $0,0,0,2$, and use the same Vandermonde minor. So $c_3$ survives independently as well. This proves independence after projection, hence before it. Also $243X$ has nonzero image in the modified reduction, so $81X\not\subset\Lambda$.

## 4. Detection and nonliftability

On the actual geometric maps from $\bar P$ transport satisfies $(F-1)c_j=c_{j+1}$ for $j<3$. The last difference vanishes since $g_4-g_2$ is divisible by three in the ambient Hom and $243g_2=9a_2$. Therefore on this marked four-space $F=1+D$ with $D^4=0$ and $D^3\ne0$. In characteristic three,
\[
              F_{256}-F_4=F^8-F^2=2D^3 .
\]
The marked coefficient at $c_3$ of the difference on $c_0$ is 2. If the reference line is $R$ instead of $P$, the relative scalar change is invisible at 4 and 256 since both are one modulo three. The proof works directly on maps with induced arrows. There is no change of gauge or independently supplied Weil system.

For the integral-lift check use the standard point weight calculation: relative to $R$, integral maps to $X_{11}$ have exponents $0,\ldots,5$. Briefly, the ballot words with $r$ matched pairs give independent signed cup tensors and $11-2r$ single $e$ letters of weight $5-r$. Use the determinant cups on the matched pairs, the first-leg $N$ on each remaining cup, and the point on the free leg, permuting by corrected exchanges. Their least words in order $e<v$ give independence. They exhaust the projected translation invariants: filtering tensor powers by the exact sequences with middle $W\otimes\operatorname{Sym}^s W$, quotient $\operatorname{Sym}^{s+1}W$ and kernel $\det W\otimes\operatorname{Sym}^{s-1}W$ bounds invariants by the ballot count, since each symmetric power has just one invariant under the algebraic translation group. Reduction of integral point Hom modulo three injects into modular point Hom by flatness. Exact projection detects any kernel on point sources. The integral basis assertion follows by Nakayama on the finite point costalk module.

Relative to $P$ these exponents become $1,\ldots,6$. Thus $\prod_{i=1}^{6}(F-2^i)$ annihilates integral point Hom to $X$ and its stable submodule of maps to $\Lambda$. Modulo three that polynomial is $F^6-1$. But $(F^6-1)c_0=2c_3\ne0$, proving $c_0$ is not an integrally lifted point map. In fact the same contradiction works for any integral lifts of projected maps coming from these integral point columns. This is why no fixed integral point-lattice estimate is contradicted. The two observed operators have the same Jordan type on the four columns.

Run **python3 gl2-eleven.py**. It expands all eleven-letter signed tensors, checks all positive translation coefficients and relative weights, tests the six- to seven-dimensional change in the terminal summand, and verifies the integral orbit relation and the two reduced Frobenius matrices. The geometric reduction and nonlifting arguments are separate from the finite replay.

## 5. Uniform separation at every odd coefficient prime

Let $p$ be odd, let $k\ge1$, put $r=p^{k-1}$ and $h=(p-1)r$. In the enlarged model which allows modular point classes of nonpoint affine-flag modifications, **$2h-1$ standard legs suffice to separate every pair of prime-power cardinalities with $v_p(q'-q)=k$**, prime to $p$. This is one fewer leg than the [sharp integral point-lattice bound](gl2-odd-legs.md). The examples with $p=3,k=2$ give eleven in place of twelve. The lower bound in the enlarged model is open.

Choose a prime $b\mid(p+1)$ with $Q=b^{p-1}\not\equiv1\bmod p^2$, as in the point-lattice result. Take $h-1$ cups and one free standard leg, so $V=Z^{\star(h-1)}\star J$ and $X=X_{2h-1}$. Keep $K$ and $P$ as before, replacing five by $h-1$. For $0\le i<r$, apply $N$ on the first leg of $(p-1)i$ of the cups and leave the free standard leg untouched. For $i=r$, apply $N$ on every first cup leg and on the free leg. This gives maps $f_i$ of relative weight $q^{(p-1)i}$ at cardinality $q$, with $f_r|_K=0$. The projected $2r+1$ nonzero signed word columns are independent: the number of changed cups and the free letter distinguish the first $2r$, while the last column is all $e$ and comes only from the last map on $v$.

Use the same value of $b$ for every base field. Put $P_j(T)=\prod_{a<j}(T-Q^a)$ and $t_j=\sum_{d=1}^j v_p(Q^d-1)=j+v_p(j!)$. On the finite span of the integral maps $f_i$ write $F_b$ for the diagonal operator with weights $Q^i$, even when the geometric base field is not $\mathbf F_b$. For $f=\sum f_i$, define $P_j(F_b)f=p^{t_j}u_j$. By the [depth-factorial calculation](gl2-depth-factorial.md), the $u_j$ have integral coefficients and a triangular matrix with unit pivots in the $f_i$ coordinates. The geometric subobject is generated by $p^{t_r+1}X$, by the unscaled $f_i|_K$ for $i<r$, and by the orbit columns $a_j=pP_j(F_b)f$ for $0\le j<r$. The column $a_r=p^{t_r+1}u_r$ is also in the object. On each $a_j$ the operator $F_b$ acts by $Q^j a_j+a_{j+1}$, where $a_{r+1}=0$. Stability extends to every allowed base cardinality $q$: $Q$ topologically generates $1+p\mathbf Z_p$, and $q^{p-1}=Q^{t(q)}$ for a unique $t(q)\in\mathbf Z_p$. On the finite module of coefficient combinations of the $f_i$, this is the continuous limit of integral powers of $F_b$. The submodule generated by the $a_j$ is closed and stable in both directions, and the other generators are individually stable. This is a statement about coefficients of integral geometric maps and works with the same choices over every split base field.

As above, the reductions of all $a_j$ descend to geometric maps $c_j$ from the quotient line $\bar P$, because $a_j(K)\subset p\Lambda$. Present the projected modified reduction from $r$ copies of $\Pi\bar K$, $r$ copies of $\Pi\bar V$, and $\Pi\bar X$ via $p^{t_r+1}$; its kernel has dimension $3r$. It contains the $r$ copies of $\Pi\bar K$ inside the middle sources and, in the last summand, the $r$ independent $f_i(e)$ for $i<r$ and the $r$ independent $u_j(v)$ for $j<r$. The first group in the last summand is killed by the unscaled kernel maps; the second is killed since $p^{t_r+1}u_j=p^{t_r-t_j}a_j$ and $t_r>t_j$. The word independence and triangular pivots show these exhaust the kernel. Thus $c_0,\ldots,c_{r-1}$ survive from the middle summand, and $c_r$ survives via $u_r(v)$ from the last. This proves their independence before projection as well.

In their basis $F_b=1+D$, with $D$ the single shift of length $r+1$, and relative arithmetic transport at $q$ is $(1+D)^{t(q)}$. If $v_p(q'-q)=k$, then $v_p(q'^{\,p-1}-q^{p-1})=k$ and $v_p(t(q')-t(q))=k-1$. Reduction in characteristic $p$ gives
\[
 (1+D)^{t(q')-t(q)}=1+uD^r,\qquad
 u=(t(q')-t(q))/r\bmod p\ne0 .
\]
So the marked $c_r$ coefficient detects every such pair. This is separation, not a claim about the cost of one linear coefficient recovering the literal base-$p$ digit.

Relative to the quotient source $P$, the integral point columns to $X$ have weights $1,\ldots,h$. Their annihilator at $b$ reduces to a divisor of $(T^{p-1}-1)^r$: each residue character occurs at most $r$ times, and all eigenvalues reduce to nonzero elements of $\mathbf F_p$. Thus $F_b^{(p-1)r}=1$ on reductions of integral point maps, also when their target is the stable subobject $\Lambda$. But on $c_0$ its difference from identity is $(p-1)c_r\ne0$, so $c_0$ does not lift integrally. The construction escapes the integral point-lattice lower bound for exactly this reason.


## 6. Coefficient two

The same construction saves one leg for binary separation. For $k\ge2$ take $r=2^{k-2}$, $h=2r$, and $2h-1=4r-1$ standard legs. Use the [integral binary cup](gl2-leg-bound.md), obtained from the image of the corrected exchange minus the identity, not from an alternating projector with denominator two. With $h-1$ consecutive cups and one free standard leg, apply $N$ to the first leg of $2i$ cups for $i<r$; for $i=r$ apply it to the first leg of all $h-1$ cups and to the free leg. The signed nonzero columns remain independent in characteristic two by their disjoint supports. The source quotient $P$ is the same point quotient by the full geometric kernel on the free leg: the monodromy from the free leg maps onto its primitive point subobject by the nonzero projected standard nilpotent, just as in §1.

Now set $b=3$, $Q=9$ and use the same polynomials as in §5. The depth exponents are $t_j=3j+v_2(j!)$. Include $2^{t_r+1}X$, the unscaled kernel maps and the columns $2P_j(F_b)f$ for $j<r$. The same dimension argument produces the $r+1$ independent modular classes; none of it uses division by two without an already proved valuation. Since $9$ topologically generates $1+8\mathbf Z_2$, this one prescription is stable for all odd $q$, with relative operator $(1+D)^{t(q)}$ where $9^{t(q)}=q^2$. If $v_2(q'-q)=k\ge2$, then $v_2(q'+q)=1$ and $v_2(t(q')-t(q))=k-2$. The $c_r$ coefficient separates the pair. No recovery of the literal binary digit by one fixed linear coefficient is claimed here.

In particular the modulus-32 separation bound is fifteen standard legs instead of the sixteen required by the fixed integral point-lattice model. The latter lower bound, applied to its pair $5,5^{1+r}$, also shows that $c_0$ does not lift integrally: the integral point maps from the ordinary reference cannot distinguish that pair below $4r$ legs, and shifting to the quotient reference multiplies by scalars that reduce to the same value. Our $c_0$ differs on precisely this pair. This again uses the known lower bound only for integral point columns, not for the enlarged class.
