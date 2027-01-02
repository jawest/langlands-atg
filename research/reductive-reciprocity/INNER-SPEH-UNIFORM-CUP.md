# An obstruction that supplies its own correction

**Research draft for independent checking, 2 January 2027.** This proposes an answer to the fixed-field question at the end of [the Jacquet–Langlands draft](jl-monodromy/jl-monodromy.pdf). It uses the [sign-selected seed](INNER-SPEH-SIGN-LIFT.md), including its first-order calculation. It is not claimed for arbitrary modular forms. The local sign, denominators and the order of the cup factors are essential.

**Proposed result.** With that choice of seed over $E=\mathbf Q_3(i)$, the image $I_d$ of §8.5 is the entire plane for every $d\ge1$. Thus **one fixed coefficient field suffices in every length**, including odd primes. No global shift is required. In contrast, a commuting shift would force the coefficient field to grow along odd primes.

We do not prove the expected vanishing of all the higher obstruction groups. Instead, whenever such a group is nonzero, cupping with the Kummer class already present in the construction maps onto it.

## 1. The cup to be tested

Keep $S=\{2,3,5,17,\infty\}$, $G=G_{\mathbf Q,S}$, $T=\mathrm{Ad}^0 R_0$ on the stable $\mathcal O=\mathbf Z_3[i]$ lattice, $W=T[1/3]$, $F=\mathcal O/3$, and put $c=\kappa(85)$, an integral Kummer cocycle. Write $\bar W=T/3$. Use the trace identification with the dual. We claim, for odd $m\ge5$, that
$$
             c\smile-:H^1(G,W(m-1))\longrightarrow H^2(G,W(m))
                    \quad\text{is onto}.
$$
In fact the argument works at odd $m\ge3$, but mere surjectivity at three would not let us change the leading class freely. There we use actual vanishing from the sign calculation.

Put $n=1-m$. For a module $A$ write $\mathrm{Sha}^j(A)$ here for the kernel of localization in $H^j(G,A)$ at the places in $S$, with modified real terms. For clarity, this notation just means a vector space of locally zero classes. We use the functorial Poitou–Tate pairing of the degree-two kernel with the degree-one kernel for the Tate dual (see Neukirch–Schmidt–Wingberg, *Cohomology of Number Fields*, second edition, Chapter VIII, as in the paper). One can equally pass from finite pairings to lattices and invert three.

Every local $H^2(W(m))$ is zero: its dual is the invariant space of $W(n)$, zero by wild irreducibility, the special monodromy line and the strictly positive filtration jumps at three. Form the extension of $W(m-1)$ by $W(m)$ defined by $c$ times the identity. Its connecting map is the displayed cup. If this map is not onto, the image of $H^2(G,W(m))$ in degree two of the extension is nonzero and lies in the localization kernel. Dualizing that map shows there is a **nonzero** class $\alpha\in\mathrm{Sha}^1(W(n))$ which lifts to a locally zero class in the extension
$$
               0\longrightarrow W(n+1)\longrightarrow B
                    \longrightarrow W(n)\longrightarrow0
$$
defined again by $c$ (negate the upper coordinate of the Tate dual to remove the minus sign). In fixed Tate bases, with $\rho_j$ the action on $W(j)$, the action on $B$ is
$$
        g(u,v)=(\rho_{n+1}(g)u+c(g)\rho_n(g)v,\ \rho_n(g)v).
$$
We shall rule out precisely such a lift. This argument needs no bound on the dimension of the target.

## 2. Normalization of the lower class

Use $\lambda=(\varepsilon/\widetilde\omega-1)/3\bmod3$, $H_v=\mathrm{diag}(1,-1)$ and the residual axes and special orderings of the sign note. Write $\beta$ for the mod-nine derivative of the seed against the determinant-adjusted dihedral reference. The diagonal of $\beta$ is $\lambda H_v/2$ at three and five and zero at seventeen. Choose an arithmetic Frobenius eigenbasis at five, and a tame element $\tau$ with $c(\tau)=1$ (the valuation of $85$ is one). Then
$$
             R_0(\tau)=1+3h E_{12},\qquad h\in\mathcal O^\times.
$$
Indeed $\bar h=f_5(\beta)\ne0$ in the tame generator coordinate of the sign note. We denote the reduction also by $h$ in residual identities.

Scale $\alpha$ to a primitive integral cohomology class and choose an integral representative. Locally it has the form $(\rho_n(g)-1)v_q$. Its reduction is nonzero at three by the residual injection for the strict subspace in [the odd-twist calculation](INNER-SPEH-ODD-OBSTRUCTIONS.md). In particular $v_3$ is not integral. Its most polar coefficient is invariant residually, so belongs to the diagonal line $F H_3$. Rescale the global class and its lift together by an integral scalar to obtain
$$
             3v_3\in T,\qquad 3v_3\bmod3=H_3/2.
$$
We no longer require the reduction of the class to be nonzero. We change its lift by a coboundary as necessary to have the chosen representative in its lower coordinate.

At five $3v_5$ is integral with reduction $t H_5/2$ for some $t\in F$. In fact the two off-diagonal entries of $v_5$ are integral by Frobenius, whose factors there are $5^{n\pm1}\equiv-1\bmod3$. On the remaining diagonal term use the inertia matrix above, whose upper entry has valuation one. At seventeen the same Frobenius argument makes the off-diagonals integral, but no bound on the diagonal denominator there will be needed.

We record the relation
$$
                            t=-n\quad\text{in }F.                   \tag{1}
$$
To see it, the reduced lower cocycle at three has diagonal $n\lambda H_3/2$ and is upper triangular in cohomology: differentiate the action on $H_3/2$ to get the twist term and $[\beta_3,H_3/2]$. Thus on global axis 2 it is $n$ times the corresponding component of $\beta$, because localization at three is injective on this axis. At five this axis is off diagonal, and its projection on the upper tame line detects that line. The reduced tame value is $-t h E_{12}$ by $[E_{12},H_5/2]=-E_{12}$, whereas $\beta(\tau)=hE_{12}$. This proves (1). The argument includes $3\mid n$.

## 3. The upper class and its denominator

Write the locally zero lift as $(y,\alpha)$. Its upper component need not be a cocycle. Locally for some $u_q$ it is
$$
        y(g)=(\rho_{n+1}(g)-1)u_q+c(g)\rho_n(g)v_q.
$$
After subtracting a global upper coboundary, $Y=3y$ is integral. Here is the denominator argument.

The differential of $Y$ is divisible by three because $c$ and $\alpha$ are integral. If $3^aY$ is integral for some $a>0$, its reduction is a global cocycle in $\bar W(1)$. At three the second term in the local formula, multiplied by $3^{a+1}$, is zero modulo three. The remaining coboundary is integral, hence its primitive is integral because $\bar W(1)$ has no invariants at three. Thus the residual class is zero there. By the injection of §3 of the paper the class vanishes globally. Subtract a lifted coboundary and divide by three to lower $a$ by one. Such an initial $a$ exists by compactness. This process does not change the lower part or local triviality.

Consequently $\bar Y$ is a global class in $H^1(G,\bar W(1))$. The same local invariant argument at three, now at $a=0$, gives
$$
                    [\bar Y_3]=[\bar c_3 H_3/2].
$$
It follows that **the whole class is supported on character axis 2**, since restriction at three is injective separately on each axis of $\bar W(1)$. In particular:

* at seventeen it is diagonal;
* at five it is off diagonal and unramified. Indeed axis 2 times $\omega$ is trivial at five, where an additive residual class of trivial character is unramified since $5\not\equiv1\bmod3$.

Let $y_-$ be the lower-left entry of $\bar Y(\Phi)$ at an arithmetic Frobenius lift at five. The two off-diagonal coordinates have trivial residual character there, so this is independent of coboundaries.

## 4. Two computations of the same residue

**From the local primitive.** Set $U=3u_5$ and let $U_-$ be its lower-left entry. At $\tau$, the diagonal coefficient along $H_5$ of $(\rho_{n+1}(\tau)-1)U$ is $3hU_-$ by direct conjugation. The second term in $Y(\tau)$ has diagonal coefficient congruent to $t/2$ modulo three. Integrality therefore gives $3U_-\in\mathcal O$, and unramifiedness of $\bar Y$ gives
$$
                   h(3U_-\bmod3)=-t/2 .
$$
At $\Phi$ the factor on the lower-left entry is $5^n$, and the second term in $Y(\Phi)$ has zero lower-left reduction. As $n$ is even, $(5^n-1)/3\equiv n\lambda(\Phi)\bmod3$. Hence
$$
                   h y_-=-n\,t\,\lambda(\Phi)/2 .                 \tag{2}
$$

**From global reciprocity.** Compare the residual degree-two classes
$$
                \mathrm{tr}(\beta\smile\bar Y),
                         \qquad \tfrac12\lambda\smile\bar c
                 \quad\text{in }H^2(G,F(1)).
$$
They agree at three by the diagonal calculation and $\mathrm{tr}(H_3^2)=2$. At seventeen they are both zero since $\beta$ has zero diagonal there and $\lambda$ vanishes there. At two the adjoint has no wild invariants and $\bar c$ is zero locally ($85$ is a unit at two); the real terms vanish. The sum of local invariants of each global class is zero, so their invariants agree at five.

At five the diagonal part of $\beta$ pairs trivially with the off-diagonal $\bar Y$. Its upper class is $h\bar c$ in the chosen tame coordinate; the lower class of $\bar Y$ is $y_-$ times the unramified class taking $\Phi$ to one. Here the upper axis of $\beta$ has local character $\omega$; its cohomology is determined by inertia. The cup on the left has the **ramified factor first**; that on the right has the **unramified factor first**. Graded commutativity and nondegeneracy of local Tate duality give
$$
                       -h y_-=\lambda(\Phi)/2.                   \tag{3}
$$
Equivalently, the unramified generator paired with the Kummer class of a uniformizer is nonzero; its absolute sign cancels from the comparison.

As $\lambda(\Phi)\ne0$, (2) and (3) give $nt=1$. But (1) gives $nt=-n^2$, impossible for an integer modulo three. The fact that the coefficient field is $F=\mathbf F_9$ changes nothing: $n$ lies in its prime field. This proves cup surjectivity.

## 5. One field in every length

Use $M_d=W(2)\otimes P_d$ of §8.5 of the paper, with $P_d$ carrying the scalar Kummer action $\exp(c(g)x)D_{\varepsilon(g)}$. The kernel of $M_d\to M_{d-1}$ is $W(d+1)$. Start with a class with both local coordinates one in $H^1(G,W(2))$, finite at three. At $d=2$ the obstruction vanishes by the sign-lift calculation at $m=3$. At every subsequent even twist it vanishes by §3 of the paper.

At an odd twist $m=d+1\ge5$, modify the class at stage $d-1$ by the image of a global class in its top slot $W(m-1)$. The connecting map on these changes is precisely $c\smile-$, since the last two slots of $M_d$ have one-step entry $c$ after removing the diagonal character. By what we just proved, one can cancel the obstruction. The modification has no effect on the original projection to $W(2)$. All local classes at three in the modifying slot and the lifting kernel are finite by the weights and dual invariant calculation of §5 of the paper. Thus lifts remain finite there by right exactness on crystalline coefficients. The same proof starts from any prescribed pair, giving $I_d=E^2$.

Finally multiply a lift of the pair $(1,1)$ by $-k/(k-2)$ and use the square-zero construction of §8.5 with $d=k-2$. This realizes both strings over the same unramified quadratic field $E$ for every $k\ge3$. Only finite-dimensional realizations are asserted; integrality uniform in $k$ is a different question.

**Review priorities.** Check separately the sign-controlled modular construction, the normalization of the two local primitives, the reduction of $3y$ rather than $y$, and the order of factors in (3). The last step uses no interpolation or generic nonvanishing assertion about varying twists.
