# One rational representation, many integral forms

**A Jacquet–Langlands example for review.** The [parity theorem](jl-parity-criterion/jl-parity-criterion.pdf) says that in odd length, integral similarity at good Frobenius elements determines the representation over the coefficient **field**. What about the lattice? Even knowing the integral similarity class of every group element separately need not determine the integral representation of a single decomposition group.

## Statement

Assume the signed construction of [§9 of the main paper](jl-monodromy/jl-monodromy.pdf), including its full localization image $I_d=E_0^2$ for every $d$, over $E_0=\mathbf Q_3(i)$, $i^2=-1$. Let $E/E_0$ be finite, with integer ring $\mathcal O$. Take
$$
 a\ge1,\qquad L=3^a,\qquad h=2\cdot3^{a-1},\qquad h\mid n,\quad n\ge2h,\qquad k=n+1.
$$
There is a single absolutely indecomposable $2k$-dimensional realization of the finite-place parameters in Theorem 2 of that paper, with a family of stable lattices indexed without repetition up to global isomorphism by $\mathcal O/L\mathcal O$. For any two members:

* For **each** Galois element there is an integral isomorphism intertwining it.
* For distinct members there is **no one** integral isomorphism intertwining the whole decomposition group at 5, nor at 17, nor at 3.
* At every other place such a simultaneous integral isomorphism exists.

Thus even on the same rational representation the order of the quantifiers matters. The arithmetic input is conditional; this is not a Lean proof.

For $a=1$ we get every odd $k\ge5$. Without extending $E_0$ at all, the number of classes in the displayed family is unbounded:

| Length $k$ | Dimension | Lattice classes constructed over $\mathcal O_{E_0}$ |
|---:|---:|---:|
| 5 | 10 | 9 |
| 13 | 26 | 81 |
| 37 | 74 | 729 |
| $1+4\cdot 3^{a-1}$ | $2+8\cdot 3^{a-1}$ | $9^a$ |

On this sequence the count is $9(k-1)^2/16$. It is not asserted to exhaust all stable lattices.

## 1. Leave one slot untouched

Write $J e_j=e_{j+1}$ on slots $0,\ldots,n$, with $Je_n=0$, and $D_z e_j=z^j e_j$. Start with the seed $R$ tensored with $\exp(cJ)D_\varepsilon$ for $c=\kappa_{85}$ and cyclotomic character $\varepsilon$. We want to correct the strings while leaving slot $h$ out of the correction. Use the rectangle with rows at least $h+1$ and columns at most $h-1$. It is square-zero and stable under conjugation by the scalar shift and the grading.

At 5 and 17 choose the tame coordinate of $c$, so the seed logarithm is $E_{01}$ and arithmetic Frobenius on the seed is $\lambda_q\,\mathrm{diag}(q,1)$, as in the main paper. In the two copies of the slot space replace the logarithm by
$$
 M=\begin{pmatrix}J&I\\ bA&J\end{pmatrix},
 \qquad A=E_{h+1,h-1},\qquad b=-\frac{k}{h(n-h)} .
$$
The new arrow has slot degree two and seed degree minus one. Every move raises total degree by one, so $M^k$ can only take the bottom vector in slot zero to the top one in slot $n$. Without the new arrow, there are $k$ paths. If we use it, we must first get to the upper vector of slot $h-1$ in $h$ moves and then get from the lower vector of slot $h+1$ to the end in $n-h$ moves. Each leg has exactly one change from lower to upper, hence $h(n-h)$ choices. The arrow cannot be used twice. Thus $k+h(n-h)b=0$ gives $M^k=0$. Its kernel is the graph of $-J$ on $\ker(bA-J^2)$, of dimension two since $b-1\ne0$. The strings therefore both have length $k$, starting in degrees zero and one. Frobenius scales the new arrow by $q$, as required, and the two intervals give the prescribed twists.

**Why the global lift is already available.** Let $\partial Y=[J,Y]$. In the original slot basis,
$$
 \partial^m A=\sum_{j=0}^m(-1)^j\binom mj
 E_{h+1+m-j,h-1-j},
$$
with out-of-range entries zero. The last nonzero term at $m=n-2$ is $(-1)^{h-1}\binom{n-2}{h-1} E_{n0}$. The preceding terms are nonzero and independent by degree. Thus $x^m\mapsto\partial^m A$ embeds the truncated polynomial space of length $k-2$ in the rectangle. Conjugation by $\exp(cJ)$ acts by $\exp(c\partial)$ and $D_z$ gives weights $m+2$. With $W=\mathrm{Ad}^0 R$ this gives an actual copy of the paper's module $M_{k-2}=W(2)\otimes P_{k-2}$.

Use the signed localization theorem to lift $(b\ell_5,b\ell_{17})$ in this module, finite at three, with $\ell_q$ as in §8. Write $F$ for the embedded cocycle. The action
$$
 V^\circ(g)=(I+F(g))\big(R(g)\otimes\exp(c(g)J)D_{\varepsilon(g)}\big)
$$
is multiplicative because the rectangle squares to zero. For clarity, put $M_0=M|_{b=0}$ and $U=b E_{10}\otimes A$. The local correction on inertia is
$$
 \exp(tM)\exp(-tM_0)-I=\int_0^t\exp(sM_0)U\exp(-sM_0)\,ds.
$$
This polynomial identity follows by differentiation and square-zero multiplication. Its integrand lies in the embedded module by the commutator formula. The correction is zero on normalized Frobenius and its constant-slot class is $b\ell_q$. As in §8, the higher local quotients $W(d)$ for $d\ge3$ have vanishing local cohomology at the special primes, so matching this leading class suffices. At two the correction is locally split, and at three the finite class gives a crystalline change over the crystalline period ring. At good places Frobenius semisimplification is unchanged. No additional global vanishing conjecture in higher odd weights enters this argument.

## 2. Lattices with one moving corner

Conjugate the **entire** action by $D_\lambda$ for a sufficiently small nonzero $\lambda\in\mathbf Q_3$. Write $V$ for this action and $c_\lambda=\lambda c$. The correction stays in the rectangle. Every positive distance $d$ is multiplied by $\lambda^d$. The smallness conditions below are simultaneous for a fixed length and finite family.

Suppress the seed lattice in the notation. Take $b_h=e_h$, and for $j>0$ in range set
$$
 b_{h-j}=s_j j!\, e_{h-j},\qquad b_{h+j}=r_j e_{h+j}/j!,
$$
where $s_h=r_{n-h}=1$, $s_j=L$ for $0<j<h$ and $r_j=1/L$ for $0<j<n-h$. Change just two vectors:
$$
 f_0=b_0+L^{-1} b_h+\frac{h}{nL^2}b_n,\qquad
 f_h=b_h+L^{-1}b_n.
$$
All other $f_j=b_j$. Tensor their span with a fixed stable seed lattice to obtain $\Lambda$. Use $C=E_{n0}$ in the **$b$-basis**; it is the same matrix unit in the $f$-basis. Put
$$
 S_x=I+(x/L)C,\qquad \Lambda_x=S_x\Lambda,\quad x\in\mathcal O .
$$

For any $z\in\mathbf Z_3^\times$, $z^h-1\in L\mathbf Z_3$. Write $u=z^h-1$, $m=n/h$. The only less immediate integrality condition for $D_z$ in the shifted basis follows from
$$
 \frac{z^n-1}{m}-(z^h-1)
 =\sum_{j=2}^m\binom{m-1}{j-1}\frac{u^j}{j}\in L^2\mathbf Z_3
$$
since $aj-v_3(j)\ge2a$. Indeed the corner coefficient is this expression divided by $L^2$, plus $x(z^n-1)/L$; the other two off-diagonal coefficients are $(z^h-1)/L$ and $(z^n-z^h)/L$. This also handles $3\mid m$. The graded action is therefore integral. Compactness and the choice of $\lambda$ make the positive corrections integral simultaneously on all the lattices.

## 3. An isomorphism for each element

Fix $g$, put $z=\varepsilon(g)$, and first suppose $z\ne1$. Put
$$
 t=c_\lambda(g)/(1-z)\in\mathbf Q_3,\qquad
 T=\exp(tJ)E_{hh}\exp(-tJ).
$$
The projector $T$ commutes with $V(g)$: conjugating by $\exp(-tJ)$ removes the scalar shift and preserves the rectangle, which has neither row nor column $h$.

Write $T$ as column times row. In the $f$-basis the column's last and the row's first entries are
$$
 \alpha=t^{n-h}-1/L,\qquad \beta=t^h+1/L.
$$
The entries at $h$ are both one. The other nonzero entries are $Lt^j$ at position $h+j$ in the column and $L(-t)^j$ at position $h-j$ in the row. For $|t|_3\le1$ the extreme entries have norm $3^a$ and all others have norm at most one. For $|t|_3>1$ the powers dominate strictly, since $\min(h,n-h)>a$ and $t$ is **rational 3-adic**. In either case each other entry has norm at most $3^{-a}$ times its corresponding extreme.

For any $x,y$ set
$$
 Q=I+\frac{y-x}{L\alpha\beta}T.
$$
The multiplier belongs to $L\mathcal O$, so $Q$ has unit determinant. The corner of $Q-I$ is exactly $(y-x)/L$, and every other entry is integral. Since $TC=CT=0$,
$$
 S_y^{-1}QS_x=Q-\frac{y-x}{L}C
$$
is integral of unit determinant. Hence $Q\Lambda_x=\Lambda_y$. At $z=1$ simply take $S_{y-x}$, which commutes with the repeated seed and with every positive-distance correction.

This comparison uses the original lattices and works even for elements at bad places. It does not give one matrix for two different elements.

## 4. Counting the global classes

The global endomorphism ring over $E$ is $E$. Indeed the distinct twists and the filtration give scalar diagonal endomorphisms on the absolutely irreducible graded pieces and no upper entries. Every adjacent Kummer class is nonzero, so the consecutive scalars agree. A remaining strictly lower endomorphism would have a first nonzero block intertwining distinct twists. The argument persists after coefficient extension.

A global lattice isomorphism is thus a homothety. The covolumes agree, so the scalar must be a unit. The lattices themselves agree precisely when $x-y\in L\mathcal O$ by the corner entry of $S_y^{-1}S_x$. This proves the count $3^{a[E:\mathbf Q_3]}$ within the family. We use reduction modulo $3^a$, not the $a$th power of a uniformizer in a ramified extension.

## 5. Where a whole decomposition group distinguishes the lattices

If $c_\lambda(g)=t_D(1-\varepsilon(g))$ for a fixed $t_D\in\mathbf Q_3$ on a subgroup $D$, the same projector $T(t_D)$ works on that **whole subgroup**, including elements with cyclotomic value one. This applies at infinity and at every finite place away from $3,5,17$: the local Kummer class of the unit 85 is rationally zero away from three. In particular at two we do not assume the corner shift commutes with the grading, or that the seed is unramified.

### At 5 and 17

Fix either special prime $q$. The local cocycle comparison in §1 gives an actual filtered change inducing identity on the graded pieces to the stated model with graded Frobenius. This uses the local cohomology calculation, not merely equality of Frobenius semisimplifications. After conjugation by $D_\lambda$ this change tends to identity, so eventually it preserves all the finitely many lattices. We may thus compute in this model. The eigenvalues in slot $i$ are $\lambda_q q^i,\lambda_q q^{i+1}$. In particular an endomorphism commuting with Frobenius has no blocks at distance greater than one in either direction. We must still allow overlap between neighbors.

Let $\mathcal E_q$ be the local endomorphism space in the model **before** scaling. Its lower triangular subspace consists only of scalars. In fact each diagonal block centralizes the special seed and hence is scalar. The adjacent equations force consecutive scalars to agree: taking half the trace of the equation for a splitting would otherwise make the nonzero local scalar Kummer class a coboundary. A first strictly lower block after subtracting the scalar would be an invariant of $\mathrm{End}(R)(d)$ for $d>0$. But the centralizer of the seed tame nilpotent is spanned by the identity and the nilpotent; the twisted Frobenius eigenvalues there are $q^d,q^{d+1}$.

Suppose along some sequence $\lambda\to0$ that $Q_\lambda:\Lambda_x\to\Lambda_y$ intertwines the entire local group for distinct indices modulo $L$. These isomorphisms belong to a fixed compact set. Put $B_\lambda=D_\lambda^{-1}Q_\lambda D_\lambda\in\mathcal E_q$. Its upper blocks tend to zero and its diagonal is bounded. If unbounded, normalize a subsequence to norm one. A limit would be a nonzero strictly lower element of $\mathcal E_q$, impossible. Thus $B_\lambda$ is bounded with scalar subsequential limits. Scaling back, any corresponding limit $Q_*$ has common scalar diagonal $uI$, zero lower blocks, and at most the first upper distance.

The two lattices each split by parity, since $0,h,n$ are even. Project $Q_*$ to the parity-preserving blocks. This retains integrality and leaves precisely $uI$, of the same determinant as $Q_*$. Thus $uI$ itself gives a lattice isomorphism, contrary to §4. This rules out local isomorphism at each special prime for sufficiently small $\lambda$.

### At 3

Write $\eta$ for the unramified ordinary quotient character of the signed seed. The ordinary characters are $\psi\varepsilon\eta^{-1},\eta$, with $\psi=(8/\cdot)$ and $\bar\eta=1$ as in §9 of the main paper. Their ratio is $\psi\varepsilon\eta^{-2}$. Choose a lift of arithmetic Frobenius with cyclotomic value 4, possible by total ramification of the cyclotomic extension. Its $2k$ graded eigenvalues are distinct: powers of 4 distinguish each family, and the two families have opposite residual signs.

A filtered change with identity graded maps makes this one element block diagonal by disjoint spectra. Again after scaling, the change preserves every lattice. Every local intertwiner in these coordinates must be slot diagonal. Its blocks commute with the seed and must agree across adjacent slots. Indeed the ordinary characters are distinct; in the nonsplit case the centralizer is scalar and in the split case one projects to each character separately. In each case the adjacent obstruction is the scalar difference times the class of $c_\lambda$, nonzero since $85\equiv4\bmod9$ gives nonzero 3-adic logarithm. Changing splittings has changed this obstruction only by a coboundary.

The resulting repeated seed automorphism must preserve the seed lattice by inspecting an untouched odd slot. It therefore preserves each $\Lambda_x$ individually. This excludes a simultaneous local isomorphism at three. Taking one sufficiently small nonzero rational scaling for all pairs and all three primes finishes the proof.

## 6. A variant with a different distinguishing set

Write $\ell'_q=\log_3 q$ and replace $c$ by
$$
                 c^\flat=\ell'_{17}\kappa_5-\ell'_5\kappa_{17}.
$$
Its coefficients are in $\mathbf Q_3$, both nonzero. This time the unit logarithm kills the local class at three. At each special prime the adjacent tame coefficient is a nonzero $u_q$; in the local model replace the two copies of $J$ by $u_qJ$ and $bA$ by $bu_q^2 A$. The same argument now gives distinguishing set **exactly 5 and 17**, provided the corresponding global correction lifts. Use the original tame coordinate of $\kappa_{85}$ to measure both $u_q$ and the seed logarithm. The required first local classes are $bu_q^2\ell_q$.

For length five this uses only the paper's degree-two localization, weight-three vanishing and even-weight vanishing: the higher graded pieces are $W(3),W(4)$. In general one sufficient extra hypothesis is $H^2(G,W(d))=0$ for $3\le d\le n$, or one can check the specific local pair in the image for the new Kummer module. The signed theorem for the original direction is not by itself a theorem for the switched direction. This qualification does not affect the family in §§1–5.

**A weaker sufficient input for the switch.** In fact the [signed relative cup calculation, (1)](INNER-SPEH-RELATIVE-RANK.md) suffices in every length, without assuming the higher absolute groups vanish. Here is the deduction, conditional on that calculation. Its direction $c_0=\kappa_{17}-(\log_3 17/\log_3 5)\kappa_5$ is a nonzero multiple of $c^\flat$. Write
$$
 B_j=\ker\left(H^1(G,W(2j))\to\bigoplus_{q=5,17}H^1(\mathbf Q_q,W(2j))\right).
$$
Compose the stated relative isomorphism with the forgetful map
$$
 B_j\xrightarrow{\smile c_0} H^2(G,G_3;W(2j+1))\longrightarrow H^2(G,W(2j+1)).
$$
The second arrow is onto by the relative exact sequence and local $H^2=0$ at three (local duality). In particular cup with $c^\flat$ hits the entire absolute obstruction group, up to the harmless sign for exchanging factors.

Start the embedded polynomial module with the two prescribed local classes. At a lift with new top slot $W(2j+1)$, change the preceding class by the image of $B_j$ in its last slot $W(2j)$. The connecting map on this change is precisely cup with $c^\flat$ up to sign, since the last two slots carry the linear term of the exponential. Hence we can cancel the obstruction. Even top weights at least four use the paper's vanishing. The first modification preserves the local pair by definition of $B_1$; later ones leave the leading projection unchanged. For the first step use the paper's weight-three vanishing directly, so no modification in weight two is necessary. Higher classes there are finite as in §8; the scalar direction is even split locally at three. Thus the desired pair lifts. Surjectivity of a map *onto* an obstruction space need not mean that space is zero.
