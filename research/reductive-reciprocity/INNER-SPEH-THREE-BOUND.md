# Can the locally split extension space grow beyond three?

**Research draft for scrutiny, 2 January 2027.** The following is a proposed sharp bound for the signed seed, not a statement for all seeds. The corrected calculation in §§2–5 has been independently reconstructed subject to the signed seed, residual localization and relative cup inputs. The [rank argument](INNER-SPEH-RELATIVE-RANK.md) now explains why seven divides a polynomial discriminant without ramifying in the cubic field. The separate [Lean development](../../lean/reductive-reciprocity/ReductiveReciprocity/JLListRigidity.lean) proves the linear implication from one proper window and the sharpness of the quadratic *list model*. It does not prove the arithmetic obstruction or construct a Galois tower.

**Correction to the first draft.** At five the gauge $-H_5/3$ gives $dV(\tau)=2T$, not $T$. This changes the residual second correction and moves the final nonzero test from 17 to **5**. The old matrix table at 17 did not arise from this gauge. The proposed bound is unchanged, but now relies on the calculation at five below.

We work with [the signed seed](INNER-SPEH-EXPLICIT-SIGN.md), the [positive list spaces](INNER-SPEH-LOCAL-SPLITTING.md) and the proposed [relative cup isomorphisms](INNER-SPEH-RELATIVE-RANK.md). All notation and local orientations below follow those notes. An extension class in $D(U_m(1),U_m)$ is recorded by a list of length $m-1$. In the opposite direction the list has length $m$ and sum zero.

**Proposed conclusion.** Every compatible parity tower for this seed satisfies
$$
                        \dim C_n\le\min(n,3).
$$
One tower attains equality simultaneously, with $C_n$ given by the lists $(A+Bi+Ci^2)_{0\le i<n}$. In particular the two extension dimensions for that tower are $\min(m-1,3)$ and $\min(m,3)-1$. These are dimensions for fixed blocks, not multiplicities in the automorphic spectrum.

The point of the calculation is that the newest correction can change the obstruction of a list only through the difference of its endpoints. After the first two exceptional choices the list $(0,1,-1,0)$ is the first antisymmetric test that cannot be tuned in this way.

## 1. One mixed coefficient

Unless $C_2$ and $C_3$ are both full the upper bound follows already by windows. Make the two exceptional choices. Rescale the parity variable by three, a change of basis over the coefficient field. Use $X,Y$ for shifts of the target and source by two twists, and write
$$
 F_g(X)=1+p_g X+(K_g+p_g^2/2)X^2+\cdots .
$$
Here $p,K$ are trace-free, $dp=0$ and $dK=-[p\smile p]/2$. Brackets mean the matrix commutator, acting on the second entry before multiplying. All cochains are continuous; we write $c=\kappa_{17}-(\log_3(17)/\log_3(5))\kappa_5$, identically zero at three.

Use a cochain $\mathcal H$ satisfying
$$
 \mathcal H_{gh}(X,Y)=\mathcal H_g(X,Y)+F_g(X)\,g\mathcal H_h(X,Y)\,F_g(Y)^{-1}. \tag{1}
$$
The action includes seed conjugation, the additional twist by one, and substitution of $\varepsilon(g)^2X,\varepsilon(g)^2Y$. The entry spanning $d$ steps is the sum of the coefficients of $X^{d-i}Y^i$ times $s_i$ for a list $(s_0,\ldots,s_d)$. Indeed in the matrix product each shift to the right of an initial diagonal entry advances the source index before applying that entry; each shift to the left then advances the target. Shorter entries read contiguous sublists.

Through degree two every list lifts. Use representatives zero at three. They are unique in this normalization because restriction is injective on each higher odd graded entry and the coefficients have no local invariants there. Hence choices for overlapping windows agree. The constant list gives the specialization $\mathcal H(X,X)=cI$; reversal exchanges $X,Y$ and applies the adjoint for the alternating seed pairing, negating the trace-free part. Thus
$$
 \mathcal H=cI+(X-Y)z+(X^2-Y^2)w+(X-Y)^2uI+\cdots,
$$
where $z,w$ are trace-free, $u$ scalar. Substitution into (1) gives
$$
 dz=-p\smile c,\qquad dw=-K\smile c-[p\smile z]/2,\qquad
 du=-p^2\smile c/2-\mathrm{tr}(p\smile z)/2. \tag{2}
$$

In degree three let $\Xi$ be the trace-free part of the inhomogeneous $X^2Y$ coefficient. Suppressing $g$ on the left factors and writing primes for the second factors acted on by $g$, its unprojected expression is
$$
 -(K+p^2/2)p c'-(K+p^2/2)z'-p z'p-(w'+u'I)p-2p u'.
$$
By reversal the $XY^2$ trace-free obstruction is the negative. The list in question therefore tests $2[\Xi]$ in relative degree two for $W(7)$. No third correction occurs in this expression.

## 2. Integral normalization of the first correction

Write $R,S_0$ for rotation and reflection in the residual dihedral plane. With $j^2=-1$ in the coefficient residue field, the signed local data and normalized lower directions are
$$
\begin{array}{c|ccc}
 q&H_q&T_q&L_q\\ \hline
 5&jR&jS_0-RS_0&-jS_0-RS_0\\
 17&RS_0&-j(S_0+R)&j(S_0-R)
\end{array}
$$
Here $N=3T$ is the actual upper tame logarithm with $T$ reducing to $T_q$; choose the lower lift $L$ with $NL+LN=3I$, reducing to $L_q$. The factor three is the scaling of $X$. In the free local model, at tame argument $s$,
$$
 F_s(X)=\exp(s(N+XL))\exp(-sN),\qquad
 p_s=sL+s^2[N,L]/2-s^3N .
$$
A primitive for the first equation of (2) on this model is the integral of $p_s$ from zero to $s$ times $c(\tau_q)$, with value zero at normalized Frobenius. This follows by differentiating the tame addition law; its coefficients $L/2,[N,L]/6,-N/4$ are integral. At five the primitive is zero modulo three.

Integral restriction onto the two special local groups holds as in §1 of the rank note. Choose an integral global class realizing the free local models. Rationally $p$ differs from it by $A b_{5,1}+B b_{17,1}$. Locally subtract the free primitive above. Then the equations at the special places for $z$ are the homogeneous primitive equations for these torsion directions. If $A,B$ had a denominator, clear the smallest common power of three; the scaled $z$ is integral by the odd-twist residual injection at three, and the free terms disappear on reduction. The two tests of the rank note for $n=1$ now contradict primitive scaling. Hence $A,B$ are integral, and so is $z$.

The six coordinates of $\bar p$, by tame valuation and the diagonal readings, are
$$
 \big(j(A-1),j(1-B)\big),\quad (-(A+1),-(A+1)),\quad
                    (jA,j(1+B)).
$$
Here and in residual equations coefficients are reduced modulo three. The same cubic readings as in the rank note give $j(1-B)S_0$ off diagonal at $\Phi_5$ and $(1+B)H_5$ on the diagonal at $\tau_5$. The lower Frobenius equation gives the lower part of $3v$ as that of $j(B-1)S_0$ for the local primitive after adding $(AH_5/3)c$ and removing the free solution. The diagonal inertia equation is therefore $B-1=1+B-A$, i.e. $A=-1$. At seventeen the off-diagonal Frobenius reading becomes $j(S_0+R)/2$, upper in the ordered basis. The free primitive is zero on Frobenius and integral on inertia, so the lower test forces $B=0$. Taking integral changes of primitive to absorb multiples of three in $A,B$ gives
$$
 \bar p=((j,j),(0,0),(-j,j)),\qquad
 \begin{array}{c|ccc}
 q&\bar p(\tau)&\bar p(\Phi)&\bar z(\Phi)_{\rm off}\\ \hline
 5&jS_0&H_5&jS_0\\
 17&j(S_0-R)&0&j(S_0+R)/2 .
 \end{array} \tag{3}
$$

## 3. Globalizing a scaled second correction

Do not assume that $K$ is integral. Start by seeking an integral $Q_0$ with
$$
                          dQ_0=-3[p\smile p]/2 .
$$
The free model's $X^2$ coefficient is
$$
 3s^4I/8-3s^5 N/10+s^3L/2-s^4LN/2,
$$
by $(N+XL)^2=3XI$. Its logarithmic coefficient $K_{\rm free}$ is therefore integral. At seventeen take $3K_{\rm free}$. At five use $V=-H_5/3$ in the gauge $\exp(-XV)F_{\rm free}(X)\exp(XgV)$. The logarithmic coefficient is
$$
 K_{\rm free}-[V,p_{\rm free}]-[V,dV]/2+[p_{\rm free},dV]/2.
$$
Here $dV$ is integral. In particular
$$
 dV(\tau)=-\tfrac13\big((1+3T)H_5(1-3T)-H_5\big)=2T.
$$
Thus the degree-two logarithmic coefficient multiplied by three has residual tame value
$$
 [H_5,L_5]+\tfrac12[H_5,2T_5]=-2L_5+2T_5=L_5-T_5=jS_0
$$
in the residue field. The residual Frobenius value is zero.

For integral globalization, restriction on $H^2(G,T(4))$ is injective to the two special places, with $T$ now the trace-free lattice. Indeed the dual discrete module $W(-3)/T(-3)$ has injective degree-one localization at three. At every finite torsion level local invariants there vanish; induction by multiplication by three reduces injectivity to §3 of the paper. Pass to the direct limit. Poitou–Tate gives injectivity in degree two; local degree two at two and three vanishes by the same invariant tests on the dual. Thus the two local solutions kill the global obstruction. Adjust a global solution by integral $H^1(G,T(4))$ using the surjectivity of the rank note to impose the local classes up to integral coboundary.

Consequently $\bar Q_0$ has six coordinates $((j,0),(0,0),(0,0))$ by the special-prime basis tests of the rank note. Its normalized cubic primitive has zero off-diagonal Frobenius and zero diagonal inertia at five, but at seventeen it contributes $jS_0/2$ off diagonal by the first-axis cubic calculation.

## 4. The denominator of the second exceptional correction

Set $Q=3K$, $W'=3w$. Modulo gauge write $Q=Q_0+a b_{5,2}+b b_{17,2}$. Then
$$
 dW'=-Q\smile c-3[p\smile z]/2.
$$
We record the divided tame calculation to make explicit which integral estimates are needed. For a local differential define
$$
 \mathscr E_q(D)=D(\Phi,\tau)-D(\tau^q,\Phi)-\sum_{i=0}^{q-1}D(\tau^i,\tau).
$$
Telescoping with $\Phi\tau=\tau^q\Phi$ gives
$$
 \mathscr E_q(dV)=(\rho(\Phi)-\sum_{i=0}^{q-1}\rho(\tau)^i)V(\tau)
                         -(\rho(\tau)^q-1)V(\Phi).
$$
The restrictions factor through tame inertia: on wild inertia the input cocycles vanish by the prime-to-three argument, then successively so do the higher cochains. In twist five the diagonal after division by three is
$$
 q\left(\frac{q^4-1}{3}V(\tau)_{\rm diag}
 -\frac{q-1}{2}[T_q,V(\tau)]_{\rm diag}-[T_q,V(\Phi)]_{\rm diag}\right)\pmod3 . \tag{4}
$$
This allows a diagonal denominator three in $V(\tau)$: the diagonal commutator ignores that entry, and the quadratic conjugation term is strictly upper.

Apply (4) to $V=W'+(a_qH_q/3)c$, where $a_5=a,a_{17}=b$ and the special local representatives are normalized. Thus $dV=-Q_0\smile c-3[p\smile z]/2$. If a common denominator is required, scale this equation minimally to make $a,b$ integral. The scaled $W'$ is integral by the odd-twist injection at three. The term with $[p\smile z]$ disappears in the divided test; even for denominator three the remaining base term contributes zero since $\bar Q_0$ vanishes at seventeen and $\bar c$ vanishes locally at five. Thus the divided tests are the homogeneous tests for $n=2$: at seventeen the lower Frobenius reading is zero, the off-diagonal inertia is upper, leaving $(17^4-1)b/9=0$ modulo three; at five they give $-a-b=0$. This contradicts primitive scaling, so $Q,W'$ can be taken integral.

Use the normalized representatives of §2. We may impose the local representative at five globally by a constant gauge and transport to the required representatives at seventeen locally. We do not impose two arbitrary local gauges by a single global change. More precisely an integral first-degree gauge $A$ and second logarithmic gauge $B$ with $3B$ integral change $p$ by $dA$, and $Q$ by $3dB$ plus integral commutator terms divisible by three. For the extension coefficients the corresponding changes are
$$
 z\mapsto z-Ac,\qquad w\mapsto w-\tfrac12[A,z]-Bc.
$$
The terms quadratic in $A$ times $c$ are scalar. Thus after normalizing $c$ to vanish on Frobenius these changes preserve the scaled Frobenius readings, and the diagonal inertia readings at five are unchanged since $c(\tau_5)\equiv0\bmod3$.

For clarity, normalize $c$ **first** locally. Replacing $c$ by $c+de$ adds
$$
 \varepsilon(g)e F_g(X)F_g(Y)^{-1}-eI
$$
to the full cochain (1), with $e$ integral. In particular the increments to $z,w,u$ are $p_g,K_g,p_g^2/2$ times $\varepsilon(g)e$. As in the rank note, compare the off-diagonal reading on the Frobenius **square**. For the reduced even-twist cocycles $D=p,Q$ one has $D(\Phi^2)_{\rm off}=(1-1)D(\Phi)_{\rm off}=0$, so the increments to $z,W'$ on the square are harmless. Once $c(\Phi)=0$, the differentials of $z,W'$ on $(\Phi,\Phi)$ vanish modulo three, and the output odd-twist action on the off-diagonal part is trivial. Only now may we divide those square readings by two. Here $Q$ reduces to a cocycle, so $Q(\Phi^2)$ is zero off diagonal and $Q(\tau)$ is zero on the diagonal at five. The mixed increment is $-(K_g+p_g^2/2)p_g\varepsilon(g)e$. Multiplying it by three makes it integral, hence in §5 the change of scaled obstruction is an integral coboundary and has zero residual tame diagonal test.

At five write $U=L_5-T_5=jS_0$, so $[T_5,U]=H_5$. The rank table and the new base term give
$$
 \begin{array}{c|cc}
 &\tau&\Phi\\ \hline
 p&U&H_5\\
 Q&U+aT_5&aH_5\\
 z_{\rm off}&0&U\\
 W'_{\rm off}&0&-bU .
 \end{array}
$$
The diagonal coefficients at inertia for $z,W'$ are $1,b$. The off-diagonal inertia values vanish because the reduced primitives are cocycles there with unramified off-diagonal classes. The left side of (4), divided by $q$, gives $b-a+b=-a-b$. On the right the base Frobenius value is zero and its tame value off-diagonal. The commutator contributes zero on the diagonal by $[U,U]=0$ and commutation of diagonals. Thus $-a-b=0$.

At seventeen write $P=j(S_0-R)=E_{21}$ and $J=j(S_0+R)/2=E_{12}$ in the ordered basis. In particular $jS_0=P/2+J$. The corrected first-axis reading gives
$$
 W'(\Phi)_{\rm off}=jS_0/2+aJ=P+(a-1)J,
 \qquad \delta_{17}[J,W'(\Phi)]=1,
$$
where $\delta_q$ is half the difference of diagonal entries. The other readings are $p_\tau=P$, $Q_\tau=bJ$, $p_\Phi=Q_\Phi=0$, $z(\Phi)_{\rm off}=J$ and $z(\tau)_{\rm off}=P/2$. Also $W'(\tau)_{\rm off}=bJ/2$ by the tame relation applied to $dW'=-Q\smile c$ modulo three. Thus after removing $q$ the left side of (4) is $b-1$ since $(17^4-1)/9\equiv1$. The residual free part is lower on inertia and zero at Frobenius, giving zero diagonal contribution. The inertia commutator sum is zero on the diagonal by the proportionality of $P$ and $P/2$. The right side is $\delta_{17}[P,J]/2=1$. We obtain
$$
                         b=-1,\qquad a=1\pmod3. \tag{5}
$$
No integral index assertion for the relative cup map has been used.

## 5. The mixed test at five

We need $U'=9u$ integral. The right side of the scalar equation of (2) is integral. Its local degree-two obstructions away from three at $2,5,17$ are killed by nine by duality, since the valuations of $q^4-1$ are respectively $1,1,2$. For nine times the equation subtract local integral primitives at those primes. The remaining local differences are rational coboundaries since the local rational first cohomology of the scalar twist five is zero. If a further factor $3^r$ with $r>0$ were needed to make $9u$ integral globally, the scaled integral local primitives of $9du$ would disappear modulo three. The remaining scaled local coboundaries have integral zero-cochain primitives: a denominator in such a primitive would, after minimal scaling, give a nonzero residual scalar invariant, impossible at each of these primes. Thus the residual class is locally zero there. At three use $u_3=0$. The residual scalar injection at all four primes from the list note kills the resulting class. Its coboundary primitive must be invariant at three, hence zero. This proves the required bound.

At five we have the stronger local equality $\mathscr E_5(du)=(5^5-5)u(\tau_5)$ since scalar inertia is trivial. The left side is integral and the multiplier has valuation one. Hence $3u(\tau_5)$ is integral and $\bar U'(\tau_5)=0$. Local normalization of $c$ as above only adds an integral scalar term to $u$.

Reducing the coefficient in §1 after multiplication by three gives
$$
 \overline{3\Xi}(g,h)=-
 \left(Q_g p_g\,g c(h)+Q_g\,g z(h)+(gW'(h))p_g+p_g\,gU'(h)\right)^0 . \tag{6}
$$
The superscript means trace-free projection. The last term comes from three copies of the scalar term. At five $\bar c$ is zero locally after normalization. In the $T_5=E_{12},L_5=E_{21}$ basis the table becomes
$$
 \begin{array}{c|cc}
 &\tau&\Phi\\ \hline
 p&U&H_5\\
 Q&U+T_5&H_5\\
 z_{\rm off}&0&U\\
 W'_{\rm off}&0&U\\
 U'&0&*
 \end{array}
 \qquad U=L_5-T_5.
$$

Apply $\delta_5$ to the three terms of $\mathscr E_5$ on (6). At $(\Phi,\tau)$ the relevant products are scalar and $U'(\tau)$ reduces to zero. At $(\tau^5,\Phi)$ the contribution after subtraction is
$$
 5\delta_5\big((U+T_5)U+U^2\big)=5\delta_5(T_5U)=5/2
$$
since $U^2=-I$ and $T_5U=E_{11}$. Each term at $(\tau^i,\tau)$ has zero diagonal projection. The total is $1\bmod3$. By contrast at seventeen the corrected $W'(\Phi)_{\rm off}=P$ gives zero, not the nonzero test in the first draft.

A residual coboundary has zero reading by telescoping. If the rational relative obstruction vanished, a primitive of $3\Xi$ zero at three would be integral by the minimal-denominator argument in twist seven. The nonzero reading at five contradicts this.

## 6. From one missing list to the sharp example

Thus $(0,1,-1,0)$ cannot lift. Since $C_4$ is proper and every shorter window of a surviving list survives, every $C_n$ has dimension at most $\min(n,3)$ by the list lemma. This implication does not assume a nonzero coefficient at either endpoint of the relation.

For attainability, at length four the palindromes lift automatically. Choose the third correction to kill the obstruction of the centered linear list: its endpoints differ, so the rank isomorphism allows exactly one such choice. These lists span the quadratic evaluations. Inductively if $C_d$ consists of quadratic lists for $d\ge4$, then a candidate with both length-$d$ windows quadratic is quadratic, since the interpolants agree at three or more distinct points. In the centered variable $i-d/2$ the constant and square lists are palindromic and always lift by the [palindrome argument](INNER-SPEH-LOCAL-SPLITTING.md). The remaining linear list has endpoint difference $-d$. Varying the newest correction by $h$ changes its obstruction by $-d$ times the relative cup of $h$ with $c$: in (1) the new coefficient can enter only through the two pure endpoint terms. Its trace-free obstruction is the only test by reversal symmetry. Since every $H^1(G,W(2d))$ class is available, the isomorphism gives exactly one choice preserving this last direction. This constructs the proposed compatible tower.

## 7. Reproduction of the last projection

The following stand-alone Python check varies the four unknown diagonal entries and the remaining scalar Frobenius value over the prime field. It checks the final matrix arithmetic only, not the derivation of the table. The same projection works over the entire residue field by the argument above.

~~~python
from itertools import product

H = (1, 0, 0, -1)
U = (0, -1, 1, 0)
Q = (0, 0, 1, 0)  # U + T

def scale(x, k):
    return tuple(k*t for t in x)

def add(x, y):
    return tuple(a+b for a, b in zip(x, y))

def diagonal_product(x, y):
    a, b, c, d = x
    e, f, g, h = y
    return 2*(a*e + b*g - c*f - d*h)

def delta(p, q, z, w, u):
    return (-diagonal_product(q, z)
            -diagonal_product(w, p)
            -2*(p[0]-p[3])*u)

for a, b, c, d, v in product(range(3), repeat=5):
    zt, wt = scale(H, a), scale(H, c)
    zf, wf = add(U, scale(H, b)), add(U, scale(H, d))
    e = delta(H, H, scale(zt, -1), scale(wt, -1), 0)
    e -= delta(scale(U, 5), scale(Q, 5), zf, wf, v)
    e -= sum(delta(scale(U, i), scale(Q, i), zt, wt, 0)
             for i in range(5))
    assert e % 3 == 1

print("243 independent mixed readings checked")
~~~

**Scope.** The scaled gauges in §4 and the diagonal projection in §5 are separate steps; checking the final table alone cannot justify the gauges. For a conditional classification beyond the quadratic example see [maximal towers](INNER-SPEH-MAXIMAL-TOWERS.md).
