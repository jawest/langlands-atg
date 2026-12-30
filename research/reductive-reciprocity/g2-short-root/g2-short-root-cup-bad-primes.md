# The three bad coefficient primes in the short-root $G_2$ cup construction

This completes [the coefficient-prime supplement](g2-short-root-cup-coefficients.md) with the packet and orbit inputs of [Part II](g2-short-root-cup.md).

**Proposition.** Take $\ell=7,11$ or $5081$. The explicit symbol of Part II has semistable rational étale regulator extension at $\ell$. For the Tate quotient $V_\ell E(1)\to\mathbf Q_\ell(1)$, the valuation of its projected Kummer class is nonzero at $7,11$ and zero at $5081$. Here and below each valuation refers to the corresponding local projection at the indicated place. This proves the required ordinary finite Weil–Deligne comparison for the same eight tensors over a finite extension of $\mathbf Q_\ell$ of degree at most nine. Together with the earlier good-prime argument this covers every coefficient prime. At $\ell=5081$ the assertion about the additional class is vanishing of the projected **monodromy**. Its full local cohomology class is nonzero.

## 1. The regulator and the exact projection

Write $b=77$, $E:y^2+(1-b)xy-by=x^3-bx^2$, $P=(0,0)$, and
$$
A=\frac{y^2(y-bx)}{b(x-b)^2},\qquad B=A\circ[-1],\qquad \xi=\{A,B\}.
$$
The line divisors in the coefficient supplement give $\operatorname{div}A=5(P)-5(O)$ and $A(-P)=1$. Thus $P$ has order five, $B(P)=1$, and both functions have order $-5$ at $O$ with leading ratio $-1$. All horizontal tame symbols are one, including the sign at $O$. Hence $\xi\in H^0_{\mathrm{Zar}}(E,\mathcal K_2)$.

Use M. Asakura, [*Surjectivity of $p$-adic regulator on $K_2$ of Tate curves*, §§2.1–2.2, (2.1)–(2.7), (2.11)](https://arxiv.org/pdf/math/0502222v3#page=3). A Quillen lift exists by localization. The étale regulator followed by the Hochschild–Serre edge gives the class of this symbol in
$$
H^1(\mathbf Q,H^1_{\mathrm{ét}}(\bar E,\mathbf Q_\ell(2)))
 = H^1(\mathbf Q,V_\ell E(1)).
$$
This calculation can use the regulator directly. To compare with the original cup, at the generic point product compatibility and (2.2) give the Kummer cup. A discrepancy on the proper curve at level $\ell^m$ is supported on finitely many closed points by localization, hence comes from a sum of $\mu_{\ell^m}(\kappa(x))$ by purity. For a uniform finite support one can first restrict the Quillen lift and the product of units to a common smaller open where they agree, by the direct limit description of $K_2$ of the function field. The omitted points have number fields as residue fields, with bounded roots of unity. Thus any discrepancy dies after rationalization. This also allows a common overall sign in regulator conventions.

For any $p\in\{7,11,5081\}$ write $K=\mathbf Q_p$, $E(K)=K^\times/q^{\mathbf Z}$, and $v(p)=1$. These are split Tate curves with $v(q)=5,5,1$, respectively, from their minimal discriminants. The twisted Tate exact sequence is
$$
0\to\mathbf Q_\ell(2)\to W:=V_\ell E(1)\to\mathbf Q_\ell(1)\to0.
$$
[Asakura (4.5), §4.2](https://arxiv.org/pdf/math/0502222v3#page=9) defines $\tau_\infty^{\mathrm{ét}}$ as **exactly** the regulator followed by the weight quotient, with target $K^\times/(K^\times)^n$. The projection agrees with the displayed Tate quotient up to an invertible basis change, since the rational weight-one quotient is unique. Take $n=\ell^m$ and then the rational inverse limit. [Theorem 4.4](https://arxiv.org/pdf/math/0502222v3#page=12) computes this projection via tame symbols on the uniformizing parameter. In particular its formulas apply when $p=\ell$. We use the explicit evaluations below, independent of any general surjectivity theorem.

## 2. Evaluation at $7$ and $11$

Here $P$ reduces to the singular point of $y^2+xy=x^3$. It therefore has nonzero component in the Tate component group $\mathbf Z/5$. Equivalently a unit representative of a point of order five would be a fifth root of unity distinct from one with nonsingular reduction, as follows immediately from [Asakura (3.3)](https://arxiv.org/pdf/math/0502222v3#page=6). The displayed integral Weierstrass model and the Tate model are minimal, so a change between them is integral with unit scaling.

Up to exchanging $P,-P$, choose a representative $u$ with $v(u)=j\in\{1,2\}$. Then $u^5=q^j$. For integers $r,s$ with $jr+5s=1$, the element $\pi_0=u^rq^s$ satisfies $\pi_0^5=q$, $\pi_0^j=u$ and $v(\pi_0)=1$. In particular there is no need to choose a fifth root after a ramified extension.

In fact $j=1$. In the Tate parametrization (3.3), $v(X(u))=j$ and $v(Y(u))>j$. The term with index zero in $X$ has valuation $j$, the negative indices have valuation at least $5-j$, and the positive indices and constant series have larger valuation than $j$. For $Y$ the corresponding lower bounds are $2j,5-j,5$ for index zero, negative indices and the remaining terms. Thus the difference of the two opposite $Y$-coordinates, $2Y(u)+X(u)$, has valuation $j$. On the given model this difference is $\pm77$ of valuation one, and a minimal change of coordinates scales it by a unit.

For $i=1,4$ put
$$
F_i(x)=(-x)^i\left(\frac{\theta(\pi_0^ix)}{\theta(x)}\right)^5,
\qquad
\theta(x)=(1-x)\prod_{n\ge1}(1-q^nx)(1-q^nx^{-1}).
$$
Their divisors are $5[\pi_0^{-i}]-5[1]$ on the Tate quotient. These are the two required divisors in some order. Normalization at the opposite point fixes the constant uniquely. Consequently $(A,B)$, up to interchange, is precisely $(F_1/F_1(\pi_0^{-4}), F_4/F_4(\pi_0^{-1}))$ from (5.7).

[Asakura Proposition 5.2 and proof of Corollary 5.3](https://arxiv.org/pdf/math/0502222v3#page=14) give the valuation $a(b'-a)(b'-r')$ for indices $0<a<b'<r'$ and $q=\pi_0^{r'}$. Here $(a,b',r')=(1,4,5)$, so the valuation is $-3$ in that order and $3$ in the opposite order. Its rational image is nonzero. Even the weaker $j\in\{1,2\}$ would suffice since $(2,3,5)$ gives $-4$.

## 3. Evaluation at $5081$

Now $v(q)=1$. A representative of $P$ of valuation zero is a primitive fifth root of unity $\zeta$ in $K$. The opposite point has representative $\zeta^{-1}$. Put $\zeta_1=\zeta,\ \zeta_2=\zeta^{-1}$ and
$$
G_i(x)=\left(\theta(\zeta_i^{-1}x)/\theta(x)\right)^5 .
$$
The same divisor and opposite-point normalization identifies $(A,B)$ with $(G_1/G_1(\zeta_2),G_2/G_2(\zeta_1))$. [Asakura Lemma 5.6 and (5.8)](https://arxiv.org/pdf/math/0502222v3#page=16) express the regulator projection as
$$
\left(\frac{S(\zeta_1^{-1}\zeta_2)}
 {S(\zeta_1^{-1})S(\zeta_2)}\right)^{25},
\qquad
S(t)=\prod_{n\ge1}\left(\frac{1-tq^n}{1-t^{-1}q^n}\right)^n .
$$
All factors are principal units. The valuation is zero. At $\ell=5081$ principal units can contribute to the filtration, which explains the scope of the proposition.

In fact the projected Kummer class at $\ell=5081$ is **nonzero**. Modulo $q^2$ we have $S(t)\equiv1+(t^{-1}-t)q$. The expression above is therefore congruent to
$
1+25(\zeta-\zeta^{-1})(\zeta+\zeta^{-1}-2)q\pmod {q^2}.
$
The coefficient is a unit since the reduction of $\zeta$ has order five and $\zeta+\zeta^{-1}-2=(\zeta-1)^2/\zeta$. Since $v(q)=1$, the $5081$-adic logarithm is nonzero. The unit survives in the rationalized pro-$5081$ completion. Thus vanishing of the entire class at this coefficient place would be false for this symbol.

## 4. Semistability and monodromy at $p=\ell$

Every extension of $\mathbf Q_p$ by $W$ here is semistable. Indeed $W^\vee(1)=V_pE^\vee=H^1_{\mathrm{ét}}(\bar E,\mathbf Q_p)$, with $V_pE^\vee$ denoting the linear dual of $V_pE$. Its de Rham filtration has $\mathrm{Fil}^0=D_{\mathrm{dR}}$. The exponential exact sequence and local orthogonality in [Bloch–Kato, Proposition 3.8, Corollary 3.8.4](https://virtualmath1.stanford.edu/~conrad/BSDseminar/refs/BKTamagawa.pdf#page=22) give
$$
H^1_e(K,W^\vee(1))=0,\qquad H^1_g(K,W)=H^1(K,W).
$$
The extension is de Rham, hence potentially semistable by [Berger, *Représentations $p$-adiques et équations différentielles*](https://arxiv.org/abs/math/0102179). Its Weil–Deligne inertia is finite and acts trivially on both graded pieces since the Tate curve is split multiplicative. This finite unipotent action is trivial, so the extension is semistable.

For such an extension, push out by $W\to\mathbf Q_p(1)$. Exact tensor comparison identifies the projected additive monodromy with the monodromy of this Kummer pushout. By [Berger, *An introduction to the theory of $p$-adic representations*, §§II.3.3, II.4.3–4](https://arxiv.org/pdf/math/0210184#page=18), on $H^1(K,\mathbf Q_p(1))$ the monodromy is proportional to valuation with nonzero factor. One can also see this by linearity, crystallinity of unit classes and the nonzero Tate monodromy for a uniformizer. The same valuation test away from the coefficient prime is ordinary tame Kummer theory.

In the full affine representation the Frobenius eigenvalues on the derived radical are $p^{-1},p^{-1},p^{-2}$. Frobenius can be conjugated into the Levi because none is one. The weight-two coordinate then cannot occur in additive monodromy by the Frobenius relation. The projection to the weight-one quotient is exactly the additional cubic coefficient $d_p$ up to a nonzero factor. Indeed the internal Tate operator takes the weight-one line of $W$ to its weight-two line, so a change of lift contributes nothing to the projected coordinate. Thus
$$
d_7d_{11}\ne0,\qquad d_{5081}=0 .
$$
All scalar Kummer entries are semistable as well. The combined affine extension is obtained by a fibre product over the trivial quotient. Its faithful affine model and tensor generation give semistability for the resulting $G_2$ representation.

## 5. Consequence and limits

The good primes away from $\ell$ have zero rational local $H^1$ for $W$ by weights and local duality as in the coefficient supplement. The remaining local calculations now use precisely its §5 cubic $a_pX^3+c_pXY^2+d_pY^3$, with $a_p\ne0$ and independently adjustable $c_p$. For a negative at $7$ or $11$ solve $c_p^3=-27a_pd_p^2/4$, adjoining at most one cubic root for each place. For a positive supercuspidal there use $c_p=0$. At $5081$ use $c_p=0$ for a triple root or $c_p\ne0$ for three distinct roots. The same finite field extension of degree at most nine handles all eight choices. The Frobenius centralizer identifies these orbits over the comparison field as in Part II.

This closes the three omitted coefficient primes for the unenhanced ordinary finite WD statement, conditional only on the other inputs of Parts I–II and the coefficient supplement. No syntomic comparison, vanishing of the entire coefficient-place extension, common global coefficient field, compatibility of filtered extensions across primes or strengthened real comparison is asserted.
