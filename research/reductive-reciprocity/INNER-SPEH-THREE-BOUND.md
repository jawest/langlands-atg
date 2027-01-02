# Can the locally split extension space grow beyond three?

**Research draft for scrutiny, 2 January 2027.** The following is a proposed sharp bound for the signed seed, not a statement for all seeds. The arithmetic calculation in §§2–5 needs independent review, especially the passage from rational to integral cochains and the two local gauges. The separate [Lean development](../../lean/reductive-reciprocity/ReductiveReciprocity/JLListRigidity.lean) proves the linear implication from one proper window and the sharpness of the quadratic *list model*. It does not prove the arithmetic obstruction or construct a Galois tower.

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
Here $dV$ is integral. Multiplication by three gives residual tame value $[H_5,L_5]+[H_5,T_5]/2=RS_0$ and Frobenius value zero.

For integral globalization, restriction on $H^2(G,T(4))$ is injective to the two special places, with $T$ now the trace-free lattice. Indeed the dual discrete module $W(-3)/T(-3)$ has injective degree-one localization at three. At every finite torsion level local invariants there vanish; induction by multiplication by three reduces injectivity to §3 of the paper. Pass to the direct limit. Poitou–Tate gives injectivity in degree two; local degree two at two and three vanishes by the same invariant tests on the dual. Thus the two local solutions kill the global obstruction. Adjust a global solution by integral $H^1(G,T(4))$ using the surjectivity of the rank note to impose the local classes up to integral coboundary.

Consequently $\bar Q_0$ is supported on the middle axis with coordinates $(1,1)$, by (2) of the rank note and the local tests of §9.1. Its normalized cubic primitive has zero off-diagonal Frobenius at both special places and zero diagonal inertia at five.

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

Use the normalized representatives of §2. At seventeen one can perform the degree-one and degree-two changes globally to impose those local representatives: subtract the corresponding constant coboundaries, preserving vanishing of the relative primitives at three. At five change $c$ first as in the rank note; adding the coboundary of a scalar $e$ to $c$ adds $K(g)\varepsilon(g)e$ to $w$ via (1). In the scaled equation this changes the primitive by $Q(g)\varepsilon(g)e$; the off-diagonal Frobenius reading is taken on the square before dividing by two, and the tame diagonal is unchanged. Integral degree-one changes modify $Q$ by terms divisible by three apart from a degree-two coboundary. A degree-two coboundary changes the primitive by a multiple of $c$, which vanishes at normalized Frobenius and reduces to zero at five.

At five, $W'$ has lower Frobenius reading $(-bjS_0)_{\rm lower}$ and diagonal tame reading $bH_5$ by the rank table. Its off-diagonal tame reading is zero since the residual cochain is locally a cocycle with unramified off-diagonal classes. The base term in (4) contributes zero since the Frobenius value of $Q_0$ vanishes and $3\mid c(\tau_5)$. The commutator contributes zero on the diagonal by (3). Substitution gives $-a-b=0$ modulo three.

At seventeen write $P=j(S_0-R)$ and $J=j(S_0+R)/2$. The lower Frobenius reading of $W'$ is zero and the off-diagonal inertia reading is $bJ/2$ by the residual tame relation. The free $K_{\rm free}$ term has zero Frobenius value and zero diagonal in the residual inertia sum after division (the residual free coefficient is lower). For the commutator the inertia sum has zero diagonal since $\bar z(\tau)_{\rm off}=P/2$. The surviving diagonal is $17[P,J]/2$. Thus (4) gives
$$
           17\,\frac{17^4-1}{9}\, b H_{17}=\frac{17}2[P,J].
$$
Since $(17^4-1)/9\equiv1$ and $[P,J]=2H_{17}$ in characteristic three,
$$
                         b=1,\qquad a=-1\pmod3. \tag{5}
$$
The calculation uses no integral index assertion for the relative cup map.

## 5. The mixed test at seventeen

We also need $U'=9u$ integral. The right side of the scalar equation of (2) is integral. Its local degree-two obstructions away from three at $2,5,17$ are killed by nine by duality, since the valuations of $q^4-1$ are respectively $1,1,2$. For nine times the equation subtract local integral primitives at those primes. The remaining local differences are rational coboundaries since the local rational first cohomology of the scalar twist five is zero. In a minimal-denominator reduction the residual class is therefore locally zero there (residual scalar invariants vanish). At three use $u_3=0$. The residual scalar injection at all four primes from the list note kills the resulting class. Subtract lifted coboundaries successively; to keep vanishing at three their residual primitives are zero there and hence zero. This proves the required bound.

Reducing the coefficient in §1 after multiplication by three gives
$$
 \overline{3\Xi}(g,h)=-
 \left(Q_g p_g\,g c(h)+Q_g\,g z(h)+(gW'(h))p_g+p_g\,gU'(h)\right)^0 . \tag{6}
$$
The superscript denotes trace-free projection. The last term comes from three copies of the scalar term and must not be discarded merely by counting factors of three.

At seventeen, in a basis with $P=E_{21}$ and $J=E_{12}$, the necessary residual values are
$$
 \begin{array}{c|cc}
 &\tau&\Phi\\ \hline
 p&P&0\\
 Q&J&0\\
 z_{\rm off}&P/2&J\\
 W'_{\rm off}&J/2&-J .
 \end{array}
$$
Indeed (3) and (5) give the first three rows, with inertia obtained from the tame relation. In the last row (3) of the rank note gives $-J$ at Frobenius. For the inertia entry use $dW'=-Q\smile c$ modulo three. The Frobenius relation gives $(1-17)W'(\tau)_{\rm off}=17\cdot16\,J/2$ in the residue field, as required.

Apply the diagonal coefficient $(A_{11}-A_{22})/2$ to the three terms of $\mathscr E_{17}$ on (6). In order they are
$$
             0,\qquad -17/2,\qquad \sum_{i=0}^{16}(i^2+i)/2.
$$
The last sum vanishes modulo three since $1496+136=1632$. The scalar and unspecified diagonal values multiply off-diagonal matrices and cannot affect this test. The result is $2\bmod3$, nonzero. A residual coboundary gives zero under this functional by telescoping. If the rational relative obstruction vanished, a primitive of $3\Xi$ zero at three would be integral by the minimal-denominator argument in twist seven. This is impossible.

## 6. From one missing list to the sharp example

Thus $(0,1,-1,0)$ cannot lift. Since $C_4$ is proper and every shorter window of a surviving list survives, every $C_n$ has dimension at most $\min(n,3)$ by the list lemma. This implication does not assume a nonzero coefficient at either endpoint of the relation.

For attainability, at length four the palindromes lift automatically. Choose the third correction to kill the obstruction of the centered linear list: its endpoints differ, so the rank isomorphism allows exactly one such choice. These lists span the quadratic evaluations. Inductively if $C_d$ consists of quadratic lists for $d\ge4$, then a candidate with both length-$d$ windows quadratic is quadratic, since the interpolants agree at three or more distinct points. In the centered variable $i-d/2$ the constant and square lists are palindromic and always lift by the [palindrome argument](INNER-SPEH-LOCAL-SPLITTING.md). The remaining linear list has endpoint difference $-d$. Varying the newest correction by $h$ changes its obstruction by $-d$ times the relative cup of $h$ with $c$: in (1) the new coefficient can enter only through the two pure endpoint terms. Its trace-free obstruction is the only test by reversal symmetry. Since every $H^1(G,W(2d))$ class is available, the isomorphism gives exactly one choice preserving this last direction. This constructs the proposed compatible tower.

## 7. Reproduction of the last projection

The following stand-alone Python check varies the four unknown diagonal entries and the two scalar values in (6) over the prime field. It checks the final matrix arithmetic only, not the derivation of the table. Independence over the coefficient residue field follows from the displayed projection, which is linear in these entries.

~~~python
from itertools import product
def mul(x,y):
 a,b,c,d=x; e,f,g,h=y
 return [a*e+b*g,a*f+b*h,c*e+d*g,c*f+d*h]
def D(A):return ((A[0]-A[3])*2)%3
def act(x): # odd twist on the diagonal, trivial on the off-diagonal
 a,b,c,d=x
 return [-a,b,c,-d]
def delta(pg,qg,ch,zh,wh,uh):
 def sc(x,k):return [k*t for t in x]
 return -sum(map(D,[sc(mul(qg,pg),ch),mul(qg,zh),mul(wh,pg),sc(pg,uh)]))%3
P=[0,0,1,0];J=[0,1,0,0];zero=[0]*4
def sc(x,k):return [k*t for t in x]
for a,b,c,d,u,v in product(range(3),repeat=6):
 zt=[a,0,2,-a];zf=[b,1,0,-b]; wt=[c,2,0,-c];wf=[d,-1,0,-d]
 e=delta(zero,zero,-1,act(zt),act(wt),-u)-delta(sc(P,17),sc(J,17),0,zf,wf,v)
 e-=sum(delta(sc(P,i),sc(J,i),1,zt,wt,u) for i in range(17))
 assert e%3==2
print("729 mixed readings checked")
~~~

**Referee priorities.** Check the scaled gauges in §4 and the diagonal projection in §5 before using this as an arithmetic theorem. The Lean list result certifies neither step.
