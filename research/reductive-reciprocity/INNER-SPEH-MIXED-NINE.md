# A mixed pair of seed classes that fails to detect companionship

**Conditional draft for review.** Use the signed seed $R$ over $E_0=\mathbf Q_3(j)$, $j^2=-1$, from [§9 of the main paper](jl-monodromy/jl-monodromy.pdf), with the [signed local conventions](INNER-SPEH-RELATIVE-RANK.md) below. Recall the [individual-class tests](INNER-SPEH-SEED-CLASSES.md). They gave **different** counterexamples for two troublesome classes. That did not answer whether their union suffices. Here a single pair handles both.

**Theorem.** In the actual joint image of $(R,\varepsilon)\bmod9$, take the two conjugacy classes represented by
$$
                        (I,-1),\qquad (I+3T_5,1)
$$
where $T_5$ is the first special tame derivative at five. There exist two eight-dimensional realizations, globally distinct and not integral companions on any lattices, whose matrices **are** integrally conjugate element by element over the union of these fibres on a single fixed pair of stable lattices. The coefficient extension of $E_0$ can be taken unramified quadratic.

In fact the same example works throughout the larger set
$$
 \begin{array}{ll}
  \bar R=\pm I,\quad\bar\varepsilon=-1; & \text{or}\\
  \bar R=\pm I,\quad\bar\varepsilon=1,\quad D\ne0,&
  D=\left(\dfrac{\eta R-I}{3}\bmod3\right)^0,\quad\bar R=\eta I ,
 \end{array}
$$
where bars mean reduction modulo three, $\eta=\pm1$, and superscript zero removes half the trace. This is a condition on the **trace-free** derivative, not merely on the full difference from identity. Here $G$ denotes the Galois group unramified outside $2,3,5,17$ and infinity. The negative class exists: the residual dihedral field is disjoint from $\mathbf Q(\zeta_3)$, and raising a lift of $(I,-1)$ to a sufficiently large power of three kills the principal parts modulo nine. The positive class comes from the tame generator itself. Both are thus genuine Chebotarev conditions.

The idea is to vary the **outer** adjacent extensions. Their common change of splitting supplies exactly the missing direction when the top correction cannot be removed by a top change of basis alone.

## 1. Choosing an integral correction transverse to all nonzero derivatives

Write $W=\mathrm{Ad}^0 R$ and $\mathcal T$ for the trace-free seed lattice. In the residual plane use rotation $r_0$, reflection $S_0$ and axes
$$
        S=jS_0,\qquad H=r_0S_0,\qquad K=jr_0 .
$$
Their squares are $-I,I,I$ and distinct axes anticommute. The [first-order table](INNER-SPEH-LIFT-TO-NINE.md#2-the-available-first-order-seed-and-correction-coordinates) gives the seed derivative against the twisted dihedral reference in the old ordering $S_0,H,r_0$:
$$
          ((j,-j),(-1,-1),(j,j)).
$$
On the positive residual scalar locus the reference is scalar and the residual action on $W(2)$ is trivial, so coboundaries vanish on evaluation. In our new axes $D=sS+hH+lK$ with $s,h,l\in\mathbf F_3$: the coordinate classes in the table are prime-field classes. For the negative seed sign with positive cyclotomic sign this also follows by squaring and dividing by two.

We need an integral cocycle $X$ in $\mathcal T(2)$ with nonzero rational lower readings at both special primes such that
$$
            \bar X=-sS+hH+jD
$$
on this locus. Here is the construction; it avoids any independence assumption about higher digits.

* Use the [integral localization surjection](INNER-SPEH-RELATIVE-CUP.md) to choose $p_5,p_{17}$ realizing the individual [free models](INNER-SPEH-THREE-BOUND.md) at their own places and zero at the other. Write $b_q=b_{q,1}$ for the classes lifting local torsion as in [the rank calculation, §1](INNER-SPEH-RELATIVE-RANK.md). The tame derivatives $T_q$ and free lower readings $L_q$ are
$$
 \begin{array}{c|cc}
 q&T_q&L_q\\ \hline
 5&S-H&-S-H\\
 17&-S-K&S-K .
 \end{array}
$$
* Put $X_0=p_5-p_{17}+b_{17}$. Its residual tame values are $L_5$ and $-L_{17}+T_{17}=S$ in characteristic three. These agree with the projection $D\mapsto -sS+hH$ applied to the derivative class. The projected diagonal Frobenius readings vanish: at five the projection removes the $K$-axis, and at seventeen $17^2=1\bmod9$. The free models have zero normalized Frobenius reading and the torsion diagonal at seventeen vanishes modulo three. Remaining off-diagonal Frobenius entries are coboundaries, since Frobenius acts by $-1$ there and residual tame inertia is trivial. The residual restriction injection identifies the global classes.
* Table (2) of the rank calculation gives $\bar b_5+\bar b_{17}$ equal to the derivative class. Thus take $X=X_0+j(b_5+b_{17})$. The torsion additions do not change the rational lower readings.

Consequently
$$
 \tfrac12\mathrm{tr}(D\bar X)=s^2+h^2+j(-s^2+h^2+l^2).
$$
If this vanishes, the prime-field component forces $s=h=0$, then the other component forces $l=0$. Thus the pairing is nonzero at **every** nonzero derivative, nilpotent or not.

## 2. Two genuine realizations

Take $\theta$ integral in the unramified quadratic extension $E/E_0$ with residue outside the smaller field. Put $x=\kappa_5$, $y=\kappa_{17}$, $c_\pm=x\pm\theta y$. Use
$$
 V_\pm(g)=
 \begin{pmatrix}
 I&0&0&0\\ c_\pm I&I&0&0\\ X&0&I&0\\
 Z_\pm&-X&c_\pm I&I
 \end{pmatrix}
 \mathrm{diag}\big(R(g)\varepsilon(g)^i\big)_{0\le i<4}.
$$
All entries on the left are evaluated at $g$. With $dZ(g,h)=gZ(h)-Z(gh)+Z(g)$, multiplication requires $dZ=X\smile c-c\smile X$. This defect is trace-free. The signed vanishing $H^2(G,W(3))=0$ in §9 of the main paper gives continuous primitives $Z_x,Z_y$ over $E_0$. Choose $Z_\pm=Z_x\pm\theta Z_y$. These are cochains, not in general cocycles.

At five and seventeen the adjacent readings are $(a,0,a)$ and the lower ones $(b,-b)$ with $b\ne0$. Passing from the actual seed logarithm $3T$ to a rational unit-upper basis rescales both lower readings alike. Thus the two [rank defects](INNER-SPEH-TWO-COORDINATES.md) are nonzero and the extreme fourth-power entry is $2ab-2ab=0$. This gives two length-four strings. After the lower data have been matched the difference of top lifts is a homogeneous local class, which vanishes. At two the Kummer classes are locally trivial and the trace-free local corrections vanish successively by wild irreducibility and duality.

At three the Kummer classes of units are finite and all $W(2)$ classes are finite. To see crystallinity of the whole representation, take the extension by the last slot. Its restriction over the subobject of the quotient on slots one and two is crystalline: that restriction has only the two arrows into the last slot. The kernel in the corresponding sequence of Hom spaces is $\mathrm{End}(R)(3)$, whose whole local $H^1$ is finite by weights and duality. Exactness on crystalline coefficients gives a finite lift of the restricted class; the difference is finite as well, as in §5 of the main paper. At other good places the Frobenius semisimplifications are unchanged.

The two outer Kummer classes are nonproportional. The forced filtration therefore excludes a global isomorphism. The [parity criterion](jl-parity-criterion/jl-parity-criterion.pdf) excludes integral companionship: in length four only the **middle** step can vary in a globally distinct companion pair.

## 3. A common bound for both fibres

At one element write $M=R(g)$, $e=\varepsilon(g)$ and abbreviate the two pairs of readings by $c,Z$ and $c',Z'$. Try
$$
 Q=\begin{pmatrix}
 I&0&0&0\\ bI&uI&0&0\\0&0&I&0\\ B&0&bI&uI
 \end{pmatrix}.
$$
Block multiplication gives $QV_+=V_-Q$ precisely when
$$
 c'=uc+(1-e)b,\qquad Z'=uZ+(1+e)bX+\mathcal L B,\qquad
                 \mathcal L=1-e^3\mathrm{Ad}(M).
$$
The sign matters: the $(3,0)$ block calculation compares $bX$ on one side with $-ebX$ on the other.

On the negative cyclotomic branch both $1-e$ and $\mathcal L$ are units, the latter as a lattice endomorphism. Take $u=1$ and solve in order.

On the positive branch put $C=\mathcal L/3$ and $U=(1+e)X$. Then $\bar C=-\mathrm{ad}(D)$ since $e^3=1\bmod9$. Every nonzero trace-free matrix over $\mathbf F_9$ has a one-dimensional trace-free centralizer. Hence
$$
 \mathrm{im}(\bar C)=\ker(A\mapsto\mathrm{tr}(DA))
$$
by cyclicity of trace and dimension. Section 1 puts $\bar U$ outside this plane. Choose two vectors $E_1,E_2$ of a fixed integral basis so that
$$
                         [CE_1,\ CE_2,\ U]
$$
is an integral basis of $\mathcal T$. Let $\ell$ be its third coordinate, extended to $E$, and write $r=\ell(Z), r'=\ell(Z')$, $d=1-e$. Solve
$$
                   u(c-dr)=c'-dr',\qquad b=r'-ur .
$$
The two expressions determining $u$ have the form $v\pm\theta w$ with $v,w\in E_0$, since the chosen basis is over the smaller ring. They have the same absolute value by residue independence. Take their unit ratio, or one at a common zero. Now $Z'-uZ-bU$ has zero third coordinate. Write it as $v_1 CE_1+v_2 CE_2$ and take $B=(v_1E_1+v_2E_2)/3$. No division by the last Smith factor is needed.

Choose $h\ge0$ with $3^h Z_x,3^h Z_y$ integral everywhere by compactness. On both branches $3^hb$ and $3^{h+1}B$ are integral by the displayed formulas. Scale the lattice of slot $i$ by $3^{-(h+1)i}$ on both sides. A distance-$d$ entry gains $3^{(h+1)d}$, so all representation matrices and the conjugators are integral with unit determinant. The basis changes may depend on the element; **the lattices do not**.

[JLMixedConjugator.lean](../../lean/reductive-reciprocity/ReductiveReciprocity/JLMixedConjugator.lean) verifies the two equations for the displayed shape in both directions with the stated scalar-action hypotheses, and constructs the inverse for unit $u$. Its [noncommuting regression](../../lean/reductive-reciprocity/TestJLMixedConjugator.lean) distinguishes the two signs on the $X$ term. The arithmetic choice of $X$, the primitives, and the bounded-solution argument above remain separate.

This proof loses transversality when the first trace-free derivative vanishes. It does not classify arbitrary unions at greater seed depth. It is a paper proof conditional on the identified arithmetic inputs, not an end-to-end Lean verification.

**Beyond the first derivative.** [A positive four-slot test](INNER-SPEH-DEEP-MIXED.md) uses an actual nontrivial unipotent congruent to the identity modulo nine together with the negative scalar class. Its modulo-27 example is a different class, not a refinement of the nontrivial modulo-nine class above.
