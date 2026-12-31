# The symmetric-fourth fibre under cubic descent

## 1. Result and corrections

Start with the [prime-tail note](SYMMETRIC-FOURTH-PRIME-TAIL.md) at fc2377e, [AM](https://github.com/jawest/langlands-atg/blob/ba79d449a40974ab6ceaed610f64106032f3d7f7/research/reductive-reciprocity/ALIGNED-ADJOINT-MOMENTS.md), the [fibre note](https://github.com/jawest/langlands-atg/blob/619497526229f47b56787e4548a20a5673cfd7d9/research/reductive-reciprocity/SYM4-FIBRE-THREE-ADJOINTS.md) and the [referee's corrections](https://github.com/jawest/langlands-atg/blob/f148ecfe3098f3d3796a100f061aced8706952e5/research/reductive-reciprocity/PRIME-TAIL-REFEREE.md). Use $2/3$ **out of 3** at threshold 3, order two at $X=-1$, and squared fifth norm **5** for the old law ($22/5+3/5$). Discard the non-integrality argument. In polarization below only the resulting Dirichlet coefficients need be positive. A phase $i$ on a summand need not give an isobaric sum. There is **no dependence** on a global cube twist, an avatar, temperedness or higher lifts.

Let $K/F$ be locally cyclic with group $C_3^2$, $U$ a line, $L=K^U$, $\theta$ generating $\mathrm{Gal}(L/F)$ and $\eta$ cutting out $K/L$. For a unitary cuspidal $\pi$ on $\mathrm{GL}_2/L$ put
$$
\pi_i=\pi^{\theta^i},\qquad A_i=\mathrm{Ad}\,\pi_i,\qquad
B_i=\mathrm{Sym}^4\pi_i\otimes\omega_{\pi_i}^{-2}.
$$
Assume the $A_i$ are cuspidal, remain cuspidal over $K$ and are pairwise unrelated by Hecke twists. Assume the $B_i$ cuspidal. This includes the aligned problem with $\sigma_i=\lambda^{\theta^i} A_i$ and $\lambda^\theta/\lambda=\eta^{-b_0}$, $b_0=1,2$. The sector character will play no further role. Omit finite sets of bad places, enlarged compatibly and invariantly. Every prime mean below is uniform up to norm $x$, conditional on the indicated set.

**Theorem.** Suppose two $B_i$ coincide, hence all three equal $B$. Then the following hold.

1. At primes of $L$ of **any one** fixed Frobenius in $U$, write $X=\mathrm{tr}\,A_0$, $Y=\mathrm{tr}\,B$. At least $0.64753$ of the unit mean square of $Y$ must come from $X>3$ in the limit inferior. Section 3 gives the sharp constant for the available agreement moments and separates bounded complementary series from escape. Moreover
   $$
   \liminf E_x[(X+1)X^2(X-2)^2]\ \ge 4.
   $$
   This is a squared local symmetric-fifth trace. No fifth moment limit is presumed.
2. There is a unique determinant-one cuspidal descent $C$ of $B$ to $\mathrm{GL}_5/F$. For its good Satake matrix $c$, put $y=\mathrm{tr}\,c$, $e=\mathrm{tr}\,\wedge^2 c$ and
   $$
   H=ye-y-e.
   $$
   **On ordinary primes of $F$ without a splitting condition**,
   $$
   \liminf E_{F,x} H\ \ge\ 1/9.
   $$
   Here $H$ is a genuine degree-35 character. In particular coincidence is impossible if this liminf is smaller, or if the single good Euler product $L_F^S(s,C,H)$ continues holomorphically along the real segment $[1,39/32]$ from its right. Zeros are allowed. If meromorphic there with no pole above one, it must have a pole at one.
3. Over $L$ the good Euler product of $\mathrm{Sym}^{10}\pi\otimes\omega_\pi^{-5}$, **if** meromorphic along that segment without a pole above one, must have pole order at least **three** at one. Even a double pole would thus suffice for exclusion.

These implications apply to Maass forms. The requisite analytic regularity is **open here**. The ground-field test concerns one untwisted function even though the base-change identity involves three. It does not require the full analytic theory of any of them. Nor would removing this fibre alone prove separation.

## 2. Ordinary input and the common large values

At a good power $w^k$ over $L$ write $u_i$ for the Satake ratio of $\pi_i$ raised to $k$, $X_i=1+u_i+u_i^{-1}$ and $q_2(X_i)=X_i^2-X_i-1=Y$. Unitarity gives either unit modulus or a positive real ratio, so $X_i\ge-1$. The common spectrum is $\{1,u_i^{\pm1},u_i^{\pm2}\}$. Distinct traces require one ratio to be the square of the other up to inversion and conversely, hence order five (order three gives equality). Thus off $D=\{X_0=X_1=X_2\}$ we have permutations of $(r,r,1-r)$ with $r^2=r+1$, and $Y=0$.

Here are the needed prime moment details. The cusps $1,A_i,B$ have the identity limiting Gram matrix in each class, by Rankin–Selberg with the three vertical twists. There is no cubic self-match by cyclic base change for $A_i$, or by determinant for $B$. The other input is
$$
P_{ij}=\pi_i\boxtimes A_j,\qquad
|\mathrm{tr}\,P_{ij}|^2=(1+X_i)X_j^2 \quad (j\ne i).
$$
Kim–Shahidi and Ramakrishnan–Wang give cuspidality. The adjoint $A_j$ is not a twist of $A_i$ and $\pi_i$ is not dihedral. For distinct $i,j,l$ equality of $P_{ij},P_{il}$ would imply $X_j=X_l$ wherever $X_i\ne-1$. At $X_i=-1$ the common spectrum forces all ratios to be $-1$. This contradicts the adjoint Gram matrix. The trace identity for the norm, expanded with $X_j^2=1+X_j+Y$, gives zero pole coefficient against either nontrivial cubic character by the lower pairings. Thus $P_{ij}$ has no such self-twist. Dualizing a putative twisted cross-match, using $P_{ij}^\vee=P_{ij}\otimes\omega_i^{-1}$, would give just such a self-twist.

For clarity, take $-L'/L$ of the good pair products and filter by $\frac13\sum_{h=0}^2\eta(g)^{-h}\eta(w)^{kh}$. The poles on the one-line are just the matches at one with residue $1/3$ after filtering. In each same-rank comparison the untwisted central characters agree, excluding nonzero imaginary translates. Use the nonvanishing theorem and Wiener–Ikehara on squares and the nonnegative polarizations $|a\pm b|^2, |a\pm i b|^2$ formed linearly from the four pair series. The diagonal log series converge absolutely to the right of one by positivity and Landau, the others by Cauchy–Schwarz. With $q=Nw$, $R_i=\max(|u_i(w,1)|,|u_i(w,1)|^{-1})\le q^{7/32}$, all terms before log weights are bounded by a constant times $1+\sum_i R_i^{4k}$. For each $i$
$$
\sum_{w,k\ge2}(\log q)R_i^{4k}q^{-k}
\ll\sum_w(\log q)(1+Y(w)^2)q^{-9/8}<\infty
$$
by $R_i^4\ll1+Y^2$ and the diagonal of $B$. Thus higher powers contribute $o(x)$ through $q^k\le x$. Partial summation gives ordinary conditional means. This works also for $g=1$.

In particular $E X_0X_1X_2\to0$ by the cross-pairing $(1+X_i)X_jX_l$. We have $E X_iX_j,E X_i^2 X_j\to0$ for $i\ne j$ and marginal moments $(1,0,1,1,3)$ through degree four. Summing $(X_i-X_j)^2$ over unordered pairs gives $10\,1_{D^c}$, and multiplying each by the remaining trace before summing gives $10r\,1_{D^c}$. Their means tend to $6,0$. Rotations preserve the class. Subtraction therefore gives
$$
E_x[1_D(1,X,X^2,X^3,X^4)]\longrightarrow (2,-1,1,0,6)/5. \tag{1}
$$

## 3. Two scales of the tail

Write $T_x=E_x[X^4 1_{X>3}]$, $V_x=E_x[Y^2 1_{X>3}]$ and $J_x=E_x[|\mathrm{tr}\,P_{01}|^2 1_{X>3}]$. All large values are on $D$, so the integrand in $J_x$ there is $h(X)=(X+1)X^2$. Put $p_a(t)=(t+1)(t-3)(t+a)^2$. Its mean on $D$ with the original probability weights tends to $(3+2a-3a^2)/5$. On $t>3$, direct expansion gives
$$
t^4-p_{1/3}(t)\ge \tfrac43 h(t),\qquad
q_2(t)^2-p_{1/3}(t)\ge-\tfrac23 h(t).
$$
Consequently
$$
T_x\ge 2/3+4J_x/3+o(1),\qquad V_x\ge2/3-2J_x/3+o(1). \tag{2}
$$
The distinction matters. Above $M>3$ the contribution to $J_x$ is at most $(1/M+1/M^2)(3+o(1))$. If $J_x\to0$ on a subsequence, every fixed $(3,M]$ contributes negligibly to both fourth-order tails there, and the $V_x$ mass escaping beyond every such $M$ is at least $2/3$. The fifth norm in §1 then tends to infinity there, since on $X>M$ its ratio to $X^4$ is at least $M(1-2/M)^2$. Conversely if $\liminf J_x>0$ there must be positive lower density in some bounded $(3,M]$. In particular it suffices that $T_x\le2/3+o(1)$ along a sequence with bounded fifth norm, even allowing equality. A density upper bound on its own cannot control escape.

For the sharp $V_x$ bound take the root $z\in(12,13)$ of
$$
z^4-12z^3-6z^2+2z-9=0,\qquad a=(z-3)/(3z+1).
$$
On $t>3$ the maximum of $p_a/q_2^2$ is $m=p_a(z)/q_2(z)^2$. Indeed the derivative has the opposite sign to
$a t^3-(3a+2)t^2-(4a+3)t+2a-3$,
with exactly one positive root by Descartes and substitution. The quartic is increasing on $[12,13]$ with opposite endpoint signs. Hence
$$
\liminf V_x\ \ge\ (3+2a-3a^2)/(5m)=0.64753683\ldots \tag{3}
$$
The corresponding sharpness check is useful for interpreting an estimate on exceptional primes. Regard $5(1+X)1_D$ as weight. Its limiting moments through three are $(1,0,1,6)$. On nodes $-a,3,z$ give node $t$ the mass $(1+uv)/((t-u)(t-v))$ with $u,v$ the other nodes. Quadratic interpolation gives the first three entries. The node polynomial has zero prescribed mean since $3+a-z+3az=0$. The masses are positive ($az>1$ and $3a<1$). Divide by $5(1+t)$ and complete to mass $2/5$ at $-1$ to get (1). The completion is positive since $a<1/3$. Equality holds in (3). Sending $z$ instead to infinity with the same formula exhibits escape with $J\to0$, $V,T\to2/3$ and vanishing non-tempered count.

## 4. A positive remainder and the rank-35 character

For the standard five-space $W$ of $\mathrm{SO}_5$, take the common kernel of contraction and alternation on $W\otimes\wedge^2 W$. These maps onto $W$ and $\wedge^3 W\simeq\wedge^2 W$ are jointly surjective by the metric insertion and antisymmetrization sections. This defines the actual representation of dimension $50-5-10=35$ denoted by $H$. For the symmetric-fourth spectrum we get
$$
y=q_2(X),\qquad e=X^3-2X^2+1,\qquad
H+1=(y-1)(e-1)=(X+1)X^2(X-2)^2.
$$
The last expression is $|\mathrm{tr}\,\mathrm{Sym}^5\pi|^2$ by the two-variable character formula, independent of the central phase. At a swap $H=0$. On $D$ there is the exact remainder
$$
H=(X+1)(X^2-6X-1)^2 + 8X^4-22X^3-42X^2-13X-2 \tag{4}
$$
where the coefficients can also be obtained by expanding $(X+1)X^2(X-2)^2-1$. Thus by (1) the polynomial part has mean $(48-42+13-4)/5=3$ after multiplication by $1_D$.

This proves the first fifth-norm claim. The square is the residual from projecting $X^2$ onto $1,X$ for the weight of §3. Crucially the lower bound only averages terms of degree at most four.

## 5. Descend first, then control inert cancellation

Arthur–Clozel III, 4.2(d) gives a cuspidal descent $C$ of the invariant cusp $B$. Its determinant is a character trivial on norms, hence a power of the cubic character of $L/F$. By III, 3.1 and invertibility of 5 modulo 3 exactly one descent has trivial determinant. It is unitary and self-dual by uniqueness. In particular each good $c$ is conjugate into $\mathrm{SO}_5(\mathbf C)$ by reciprocal pairing. No global lift to a spin group is required.

At $v$ split in $L$ the spectrum is the symmetric-fourth spectrum. At $v$ inert its **cube** is that spectrum at $w|v$. If the latter is tempered, $c$ is tempered. Otherwise the five moduli are distinct. Unitarity and self-duality make the multiset conjugation invariant, so each eigenvalue is real and the positive real cube roots are forced. Thus in the non-tempered case at either kind of prime the spectrum is $1,d^{\pm1},d^{\pm2}$, $1<d\le (Nv)^{7/32}$, also giving the corresponding shape on powers. At tempered inert places we allow the whole compact torus.

The ordinary means of $(y,y^2,e)$ over $F$ are $(0,1,0)$. For $y,y^2$ use §2 on $C$. For $e$ use Shahidi's odd-degree holomorphy and nonvanishing on the one-line for the partial exterior square. In detail, at every power,
$$
|e|\ll 1+y^2,\qquad |y|^2+|e|+1\ll d^{4k}
$$
where $d=1$ in the tempered case and the traces are taken at $c^k$. Thus the log derivative converges absolutely right of one by diagonal domination. Add a sufficiently large multiple of the log derivatives with nonnegative coefficients $1+y^2$ (using the negative-log-derivative convention) for Wiener–Ikehara and subtract afterwards. Higher powers are removable exactly as in §2 since $d^4\ll 1+y(c)^2$.

One must still transfer (1) to **split** primes. For inert $w$ over $v$ the weight $1+X(w)^4$ is bounded by a constant times $1+y(c_v^3)^2$. Its sum divided by $Nw=(Nv)^3$ with log weights converges by the very same higher-power estimate over $F$. Thus these $w$ can be removed in (1) for the unfiltered $L$ mean. Over each split $v$ the three $w$ rotate the triple, preserving $D$ and the trace on $D$. This gives (1) on split $v$ and, by (4), $\liminf E_{\rm split} H\ge3$. We never discard inert $w$ from an unbounded degree-five asymptotic. The split means of $(y,y^2,e)$ are $(0,1,0)$ by §2 and the formulas of §4. Subtraction gives the same means on inert primes.

Here is the extra inequality. At every good place and power,
$$
9ye+7-4y+5y^2-5e\ \ge\ 0. \tag{5}
$$
For compact parameters write $a,c'$ for the traces of the two inverse pairs, both in $[-2,2]$. Then $y=1+a+c'$, $e=1+y+ac'$. For $y\le5/9$ use $e\le(y^2+2y+5)/4$, giving lower bound $(y+3)(3y+1)^2/4$. For $5/9\le y\le1$ use $e\ge-y-1$ from $(a+2)(c'+2)\ge0$, giving $4(1-y)(y+3)$. For $y\ge1$ use $e\ge3y-5$ from $(a-2)(c'-2)\ge0$, giving $32(y-1)^2$. This last argument also handles the positive noncompact spectrum. Thus
$$
\liminf E_{\rm inert} H\ge-12/9,\qquad
\liminf E_{F,x} H\ge\tfrac13\cdot3-\tfrac23\cdot\tfrac43=\tfrac19.
$$
In particular the cancellation estimate uses actual information about the descended cusp at places invisible in (1).

## 6. A short real interval, with all powers retained

For $C$ take the good Euler product for the representation in §4, defined initially far right by its Satake determinants. It is formally
$$
\frac{L_F^S(s,C,\mathrm{Std}\otimes\wedge^2)}
{L_F^S(s,C)L_F^S(s,C,\wedge^2)}.
$$
The numerator is **not** supplied by ordinary Rankin–Selberg for two cusps. At every power $H\ge-35$ by compactness or §4. Moreover $|H(c_v^k)|\ll (Nv)^{7k/32}(1+y(c_v^k)^2)$ by the spectral shapes in §5. Hence the log converges absolutely for $\Re s>39/32$.

Multiply by $\zeta_F^S(s)^{35}$ so the Dirichlet series of the logarithm has nonnegative coefficients. If the product before multiplication extends meromorphically along $[1,39/32]$ with no pole above one, the log series converges right of one. Indeed at a putative real abscissa above one the exponential is at least one from the right, so cannot have a zero there. A local logarithm agreeing on the right now contradicts Landau's theorem. Continuations here and below are on the component along the ray. Subtract the zeta term. For $\sigma\downarrow1$,
$$
\liminf\frac{\log L_F^S(\sigma,C,H)}{\log(1/(\sigma-1))}\ge 1/9.
$$
Indeed the prime part has this lower bound by partial summation from the ordinary means (apply it to $H-1/9+\epsilon$), and the negative contribution at higher powers is bounded by $35\sum_{v,k\ge2}(Nv)^{-k}/k$. No upper estimate discarding the positive powers is used. This proves the asserted pole obstruction.

Over $L$ the very same argument gives coefficient at least 3 for $H(B)$ by (4). On the symmetric-fourth torus the exact character identity is
$$
H=\sum_{j=1}^5 q_j,\qquad q_j=\sum_{m=-j}^j u^m .
$$
Indeed $1+H$ is the tensor square with dual of the fifth. Through $j=4$ the standard products are regular and nonzero along the ray from one. For $j=3$ divide the good $A_0\times B$ product by the $q_1,q_2$ products. For $j=4$ divide $B\times B$ by the $q_0,\ldots,q_3$ products, cancelling its simple pole with zeta. These are Satake identities at every good power. This proves the order-three assertion. Equivalently one may work with $L_L^S(s,B,\mathrm{Std}\otimes\wedge^2)$ since the two lower factors are regular and nonzero at one and on the open ray (for the exterior square use $q_1+q_3$).

For comparison, with $\xi$ cutting out $L/F$ the product of the three $H(C)$ functions twisted by $1,\xi,\xi^2$ is the $H(B)$ function over $L$, by the local power filter. This identity alone would not imply anything about the **untwisted** factor separately. Inequality (5) is what makes one function suffice.

For scale, a unitary isobaric fifth lift would give the whole diagonal of the fifth by Rankin–Selberg. Dividing by $q_0$ through $q_4$ would yield the meromorphic continuation used in the $L$-test. The order restriction needs separate attention. In fact just from (1), its diagonal order would have to be at least four. To see the stronger restriction from the GL inputs, its pairing with each $P_{0j}$ for $j=1,2$ has coefficient one. Normalize the fifth by $\omega_\pi^{-2}$. Its trace times the conjugate transfer trace is
$(1+X)X(X-2)X_j = X(Y-1)X_j$. Since $Y=0$ off $D$, the mean is that of $1_D X^2Y-XX_j$, tending to one by (1). The same computation works on all powers in the logarithmic pole test, by the degree-four domination in §2. Thus it would already contain two distinct degree-six cusps. No such lifting assumption enters the tests.

## 7. What the new tests still permit

Here is a joint **moment model**, including the cubic descent constraints of §5. It gives equality in the fifth-norm test and even gives integral hypothetical pole coefficients at the new boundary. It makes no claim about global analytic continuation.

* At split primes in every class, give each specified odd index and majority root $r$ the mass $(6-2r)/50$. On $D$ put mass $1/6$ at $-1$ and mass $1/[5(1+t)(1+t^2)]$ at each $t=3\pm\sqrt{10}$. This gives (1) and kills the square in (4). For normalized two-dimensional traces take $t_i=X_i$ on swaps and $t_i=\sqrt{1+X_i}$ on $D$. Then the cubic traces $t_i(X_i-1)$ coincide. The two Gram blocks with rows
  $$
  (1,X_i,Y,t_it_j),\qquad
  (t_i,t_0(X_0-1),t_i X_j)
  $$
  use one entry per $i$ or $i<j$ in the indexed slots. Both are identity matrices. The check also pairs $t_0 X_0(X_0-2)$ with all three mixed transfers. A common independent sign on the $t_i$ kills cross-parity pairings.
* At inert primes in each class use a symmetric-fourth torus element with underlying adjoint trace $3,-1,0,(1\pm\sqrt5)/2$ with respective weights $(1,15,20,12,12)/60$. Take the cubed element upstairs. This is compatible with the local power map and yields inert means $(y,e,y^2,H)=(0,0,1,0)$ in expectation. The upstairs primes have relative degree three and bounded traces. Thus $H$ has split mean 3 and full mean 1. Both nontrivial cubic twists also have mean 1, consistent with total 3 upstairs.
* The laws can be placed independently at the good base primes, with a uniform cyclic rotation at split primes and the indicated powers upstairs. The strong law on each class gives the listed means almost surely. Finitely many small primes can be omitted so the bounded Satake radii satisfy the exponent bound. For these particular laws one may omit enough primes that every powered trace used here is $O((Nv)^{k/4})$ even upstairs, since the initial radii are uniformly bounded. Then powers $k\ge2$ contribute absolutely convergently to the logs at one. This models the new leading coefficients as well as the ordinary means, not functional equations or automorphic representations.

So mere integrality of the prospective orders, or allowing a **simple** pole of the untwisted degree-35 function, would leave a real issue. A concrete missing estimate is to show that for this determinant-one cubic descent the ordinary mean of $ye$ dips strictly below $1/9$ along a sequence. This tests one correlation of standard and exterior-square coefficients **over $F$**, with no character filter. Alternatively it suffices to control a single good Euler product on the short real segment of §6. Shahidi's result for the exterior square alone does not do that. I have no unconditional exclusion in the general Maass case.

## Sources and replay

* The adjoint and fourth are assumed cuspidal. For the transfers see [Gelbart–Jacquet, Theorem 9.3](https://numdam.org/item/10.24033/asens.1355.pdf) and [Kim, JAMS 16 (2003), symmetric fourth](https://doi.org/10.1090/S0894-0347-02-00410-1). For the mixed cusps use [Kim–Shahidi, Theorem A](https://arxiv.org/pdf/math/0409607#page=2) and [Ramakrishnan–Wang, Theorem A and the consequence on p. 3](https://www.its.caltech.edu/~dinakar/papers/cusp-coh.pdf#page=3).
* [Arthur–Clozel, Simple Algebras, Base Change, and the Advanced Theory of the Trace Formula](https://www.claymath.org/library/cw/arthur/pdf/30.pdf), III §§2–4, especially (2.1)–(2.4), Theorems 3.1, 4.2(a),(b),(d) for the pole tests, cyclic fibres and descent. See also Jacquet–Shalika, On Euler products and the classification of automorphic forms I–II (1981), [II §4](https://www.math.columbia.edu/~hj/On%20Euler%20products%20II.pdf), and [Shahidi (1980), p. 462](https://www.math.purdue.edu/~fshahidi/articles/Shahidi%20%5B1980%2C%203pp%5D---On%20nonvanishing%20of%20L-functions.pdf).
* [Blomer–Brumley, Theorem 1](https://arxiv.org/pdf/1003.0559#page=2) gives $7/64$ per GL₂ eigenvalue, hence $7/32$ for the ratio. [Shahidi (1997), Theorem 1.1 and the odd-degree discussion on p. 313](https://www.math.purdue.edu/~fshahidi/articles/Shahidi%20%5B1997%2C%2012pp%5D---On%20non-vanishing%20of%20twisted%20symmetric%20and%20exterior%20square%20L-functions%20for%20GL%28n%29%2Cpdf.pdf) gives the exterior-square input of §5.
* Run `python3 -I check_sym4_tail_and_descent.py` here with SymPy (tested with 1.14). The replay uses exact polynomial and rational calculations for §§3–7. It does not test the analytic hypotheses.
