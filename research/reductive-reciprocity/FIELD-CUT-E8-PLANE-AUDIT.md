# A native elliptic plane in split $E_8$ — source and multiplicity audit

[Proposal audited, §§1–6](https://github.com/jawest/langlands-atg/blob/65924ce30db791c9490bb32885f9e29fb56709e2/research/reductive-reciprocity/FIELD-CUT-E8-ARITHMETIC-NATIVE.md). Line references below link to the pinned December manuscripts. X denotes XXII, A denotes XXVI.A. All their results and those of VIII and XIII are **conditional inputs**. This is a check of implications, not a verification of the series.

## Decision

The construction survives, including $d=5$, $p=\ell=3$. The connected semisimple factor itself obstructs descent. The image is proper, with connected dimension four, and the Deligne action is genuine. The numerical conclusions require different hypotheses.

|Conclusion|Sufficient input beyond standard arithmetic and Lie theory|
|---|---|
|Geometric map, adjoint monodromy ranks $168,0$, failure of descent, geometric strict rigidity|None of the December series|
|Bounded ordinary position on the chosen arithmetic source|One centered marked elliptic plane with its local data, plus Weil reciprocity for a torus|
|Strict singleton at the evaluated exterior, symmetry order 16, reciprocal mass $1/16$|The preceding realization and X's fixed-source recovery and definitions|
|Pinned discrete occurrence|Marked realization, X's ordinary elliptic pinned formula, nonnegativity, and a positive $D_8$ insertion|
|Pinned multiplicity one and normalized primitive mass $1/16$|Also the quadratic whole-tuple descent and arithmetic count in §6, with classical units|
|Nonzero global pinned Whittaker period on the unique copy|The positive primitive mass and [X 116713–116765](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L116713-L116765)|

The short argument avoids **exceptional character-space descent**. It still assumes a global spectral identity for split $E_8$ and the sign of its primitive weights. The phrase “without exceptional comparison” would be misleading without that qualification. Conversely the longer argument gives more than the draft claims if one also accepts X's period criterion. No step needs an already occurring rational $E_8$ representation.

## 1. Geometry first

Let $d>1$ be odd squarefree, $d\equiv1\bmod4$, $s=\sqrt{-d}$, $F=\mathbf Q(s)$, $J=\mathbf Q(i)$ and $L=FJ$. Since $1+d\equiv2\bmod4$ and is greater than two it has an odd prime divisor $p$. It splits in $F$ since $s^2\equiv1\bmod p$ with distinct roots. For $\lambda=1+s$ let
$$
 A_d:\quad y^2=x(x-1)(x-\lambda).
$$
At the place $s\equiv-1$ the valuation of $\lambda$ is $v_p(1+d)$ because $1-s$ is a unit. Here $c_4=16(1-\lambda+\lambda^2)$ is a unit, $\Delta=16\lambda^2(1-\lambda)^2$ has valuation $2v_p(1+d)$ and the reduction is nodal. The node has tangent cone $y^2+x^2=0$. At the other place $\lambda\equiv2$, hence good reduction. In particular at $d=5$ the first place has **nonsplit** multiplicative reduction at 3 and the second good reduction, even though the latter $c_4$ is divisible by 3. Testing only $c_4$ at the second place would be unsafe.

Use $V_\ell=T_\ell(A_d)\otimes\mathbf Q_\ell$. At the first place pass to the unramified quadratic if necessary. The Tate parameter has valuation $-v(j)>0$. For $\ell\ne p$ the tame logarithm is nonzero. At $\ell=p$ the Kummer class lies outside the crystalline unit hyperplane by positive valuation. It is semistable with $N\ne0$ by [Brinon–Conrad, Lemma 8.3.9 and its proof, p. 125](https://math.uchicago.edu/~drinfeld/p-adic_periods/Brinon%2BBrian_Conrad.pdf#page=125). Twisting back by an unramified sign does not change rank. Good reduction gives $N=0$, using crystalline comparison at $\ell=p$. These ranks persist after any finite local extension. Projectivization does not kill the traceless nonzero nilpotent. One must not identify this period operator at $\ell=p$ with a unipotent in the Galois image. Instead $v(j)<0$ excludes CM and [Serre's open image theorem](https://doi.org/10.1007/BF01405044) gives projective Zariski closure $PGL_2$ for every $\ell$. The Tate module is geometric with cyclotomic-positive labels $0,1$.

The three quadratic discriminants $-4d,-4,d$ give $|D_L|=16d^2=|D_F|^2$. Thus $L/F$ is unramified even at two. Write $\chi$ for its quadratic character. This is a statement only about the component quotient.

For $k\ge1$ the finite-unramified Gaussian Hecke character of infinity type $(z/\bar z)^{24k}$ exists since the inverse angular monomial on generators of ideals kills the four units. Its restriction to rational ideles is trivial by the unit and archimedean conditions and rational principality. Its geometric avatar $\theta$ satisfies $\theta^c=\theta^{-1}$. Send complex conjugation to inversion in $\mathbf G_m\rtimes C_2$ and restrict the resulting map to $\Gamma_F$. On $\Gamma_L$ the character has infinite image by its nonzero labels. The joint closure on $\Gamma_L$ with the projective plane is $PGL_2\times\mathbf G_m$. Indeed both projections are full, the connected derived subgroup supplies the first factor and the torus quotient supplies the second. The character group of the full disconnected closure is torsion by inversion. The plane in its adjoint and the angular torus have weight zero. At coefficient places finite unramifiedness of the character means WD inertia, not literal Galois inertia.

## 2. The embedding and independent rank calculation

Use the unimodular lattice $\Lambda=D_8\cup(\mathbf1/2+D_8)$ with $D_8$ the even-sum integer lattice. The root subsystems on the first and last four coordinates commute. Their simply connected covers map to $E_8$ without needing their product to inject. Put
$$
 h=(3,2,1,0;0,0,0,0),\qquad v=(0,0,0,0;2,4,8,16).
$$
The principal diagonal is $2h$ in the first $D_4$ and $h\in\Lambda$, so the central minus sign dies. The image $C$ is adjoint $A_1$. In the second $\mathrm{Spin}(8)$ the Clifford product of four mutually perpendicular unit vectors, one per rotation plane, squares to $(-1)^6=1$ and reverses each angle. Hence the inversion lift is an actual involution. The torus morphism $v$ is injective. Its coordinates have gcd two and $v/2$ is outside $\Lambda$ since its sum is 15. Its image circle $S_v$ commutes with $C$ and intersects it trivially. The inversion element is outside $C S_v$ by its action on $S_v$. Thus the closure after embedding has precisely two components with quotient $\chi$.

The labelled class is represented by $h+24kv$ up to Weyl action. The angular sign can be reversed in the second block. Distinct absolute coordinate values exclude zero on integral roots. Every signed sum of the last four entries has absolute value at least $48k$, versus at most six on the first block. This excludes zero on half-roots. The labels are integral and their squared length strictly increases with $k$.

There is a direct check on the adjoint strings. Under the two $D_4$ factors the adjoint consists of the two adjoints and three products of matched eight-dimensional modules, by separating the roots into block, mixed integral and half-integral sets. On the first principal plane each eight restricts to $[7]+[1]$, since the vector weights give $\pm3,\pm2,\pm1,0,0$ and either half-spin gives the same list by the zero coordinate. Here $[m]$ denotes a string of dimension $m$. The first adjoint is the exterior square, hence $[11]+2[7]+[3]$. Adding 28 trivial directions and 24 copies of $[7]+[1]$ gives
$$
 52[1]+[3]+26[7]+[11].
$$
The rank is $2+26\cdot6+10=168$. The second factor contributes no monodromy. The other prime has rank zero. The independent root check below also gives ranks 72 and 96 in the fixed $D_8$ and $E_7$ ideals, respectively.

## 3. What actually supplies the marked position

Use [X 518–565](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L518-L565) and [X 568–607](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L568-L607). The map for a split group is specified by its finite coordinate **and** the fixed Weil projection $b$. Deligne and Arthur are different groups. Use geometric Frobenius of norm $q_v^{-1}$, and one simultaneous admissible choice. [X 18480–18515](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L18480-L18515) specifies the prepared system before automorphic data, and the proof [X 18517–18539](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L18517-L18539) explicitly retains the pure comparison and local maps over covers. [X 18719–18745](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L18719-L18745) describes the Weil and Deligne product coordinates and transport. A list of marked elliptic curves over $\mathbf Q$ in [X 18486–18493](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L18486-L18493) would not itself include this nonrational plane.

**Full tensor route.** [A 11781–11829](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L11781-L11829) introduces a totally real definite experiment. The proposition [A 11831–11871](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L11831-L11871) explicitly quantifies over **any number field** and possibly disconnected reductive targets. Its proof [A 11873–11928](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L11873-L11928) uses tensor frames and one conjugation for all operators at each finite place, including coefficient places. Apply it to the proper product above before composition. The argument uses [XIII 34664–34688](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XIII/paper.tex#L34664-L34688) for fibre-preserving pure equivalences, [XIII 37034–37061](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XIII/paper.tex#L37034-L37061) for full Weil and Deligne comparisons, and [XIII 37961–37985](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XIII/paper.tex#L37961-L37985) for the cover passage. The latter proposition assumes a comparison over $\mathbf Q$ with Artin and Tate identifications. It is not an independent existence result. The comparisons are unfiltered at finite places. No real switch is needed over $F$. The example at 3 invokes no residual large-prime or patching assertion. In contrast [A 38822–38872](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L38822-L38872) concerns full images. Its trivial symmetry and cyclic descent conclusions would be false or inapplicable here. [A 182–195](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L182-L195) on Weil weights supplies no shortcut either.

**Minimal route.** Assume the centered rank-two coefficient on this very tower with its projective local data and labels. [VIII 5790–5812](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/VIII/paper.tex#L5790-L5812) sets the convention, [VIII 5814–5850](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/VIII/paper.tex#L5814-L5850) gives the marked correspondence, and crucially [VIII 5852–5905](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/VIII/paper.tex#L5852-L5905) explains the same-curve choice and
$$
 R_F(V_\ell)=e^{x/2}P_F(V_\ell),\qquad
 \mathrm{rec}_v(\Sigma_v)\simeq D_v(R_F(V_\ell)).
$$
The central factor disappears upon projectivizing. Boundedness of the centered coefficient follows from trivial pure time and compact remaining group. The half-twist need not be an algebraic line. An abstract cuspidal name or a table of good polynomials alone is insufficient. Equivalently obtain this plane from XIII on the prepared tower. For the torus induce the Hecke character on Weil. On the index-two subgroup the diagonal characters are inverses. For an element outside it the square has character one by transfer to the subgroup (its class is that square) and the trivial base restriction. Thus rescale the two eigenvectors to make a chosen switch the interchange. Restrict to $W_F$, pull back along $b$ and compose the two maps with the embedding. Good comparison and the local rank and label assertions follow already on this route. The full tensor route is convenient for simultaneous functorial statements.

In either construction the finite Deligne $\mathrm{SU}(2)$ at the multiplicative place maps onto the compact form of $C$ by the nonzero differential and dimension. Its Weil projection is trivial. Thus the kernel of $b$ maps onto $C$ and acts trivially in the torus quotient. The Weil direction supplies the full circle and inversion. This proves genuine non-Weil image on the marked source. It does not follow merely from having nonabelian geometric image.

## 4. Descent and rigidity

**A stronger descent obstruction.** Take any number field $K$ not containing $F$, even without a reality hypothesis, and any finite $N/KF$. The split pair above any chosen place of $K$ over $p$ in $KF$ retains ranks $168,0$ in $N$. Suppose a representation from $K$ agrees in cofinite adjoint traces after restriction to $N$. Pass to a finite normal closure over $K$ containing $N$. On that field the traces of our adjoint and its conjugate by a lift of the nontrivial element of $\mathrm{Gal}(KF/K)$ agree, since the descending traces are invariant. Good trace comparisons here mean agreement on $N$ before passage to the normal closure. To justify passage for traces alone, apply Chebotarev on $N$ first to get equality of continuous trace functions, then restrict. Finite-index restriction preserves reductivity of our closure. Brauer–Nesbitt therefore identifies our two adjoints, contradicting the persistent local ranks. The same argument uses $2,0$ for the plane alone. This excludes potential descent in this common-overfield sense. It says nothing about a base already containing $F$.

For bounded marked competitors use [X 619–661](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L619-L661) first on $N$, then restrict isomorphic modules and use sheet transport in [X 552–560](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L552-L560). The comparison is of modules before Arthur evaluation. This step requires a common tower with compatible field transport. In particular a bounded Weil competitor on the original exterior cannot exist, since its Deligne differential would vanish. Different $k$ are distinguished by the labelled norms after recovery, or geometrically by Chebotarev and the adjoint weight multiset.

**Centralizer.** In a compact form write $T$ for the coordinate torus and $T_2$ for the last-block torus. The joint torus of $C$ and $S_v$ contains a regular element, so its centralizer is $T$. Commuting also with the principal raising vector kills the four first-block simple roots. They span $\Lambda\cap\mathbf R^4_{\rm first}=D_4$, a primitive sublattice, so their kernel is connected and equals $T_2$. Inversion leaves $T_2[2]$ of order sixteen. The same calculation in the complex group gives the finite complex centralizer. Thus the parameter is elliptic. [X 791–836](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L791-L836) identifies $S^+$ with this actual group since dual $E_8$ is centerless and simply connected. The central quotient $K^1$ is trivial. The Arthur switch $j(-I)$ is one. The nonzero Deligne operator has not created an Arthur factor.

**Strict comparison.** [X 707–744](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L707-L744) gives pointwise conjugacy on the source with semisimple Arthur argument. Setting the ordinary argument to one kills the competing Arthur torus, hence the algebraic Arthur action. Compact conjugacy follows by polar decomposition. In the joint compact closure each projection is injective by the identity test. Align a dense generator of the joint two-dimensional torus in the first image with its mate. The graph now agrees on that torus. The second principal group centralizes $S_v$, whose connected centralizer has derived roots exactly the first $D_4$, and so lies in this derived group. Relative to $h$ its raising vector is a sum of the four simple vectors. The bracket with compact lowering fixes their squared moduli, since distinct simple roots have no root difference and $2h$ has positive simple coroot coefficients $(6,10,6,6)$ in the usual order with the second node central. Torus phases align the coefficients. The two projections now agree on the identity component. At one remaining component representative their ratio centralizes the identity component, hence belongs to $T_2$. A square root in $T_2$ conjugates away the ratio by inversion. This proves a single strict class at the exterior and therefore also at the whole tuple.

For reductive-closure geometric competitors use equality of full semisimple good classes. The joint Zariski closure is reductive because its unipotent radical projects trivially into each reductive quotient. Chebotarev gives equality of invariant regular functions. Each projection kernel thus has only unipotent elements in the other factor, so is trivial by normality and characteristic zero. This gives an algebraic graph. Restrict to a maximal compact subgroup meeting all components, use the same argument and extend by Zariski density. This last conclusion requires more than just adjoint traces.

## 5. Positivity and the circularity test

Represent an insertion by $x/2$ with $x$ from the last $D_4$ modulo $2D_4$. Each even parity pattern admits two lifts differing by twice a coordinate. For the zero pattern the nonidentity lift fixes the 112 integral roots alone. For four odd entries the two lifts each fix 48 integral and 64 half-roots. For two odd entries there are twelve lifts each fixing 64 integral and 64 half-roots. The half-root split in the latter two cases follows by flipping signs at an odd and an even index in the eight coordinates. By the ADE list these give respectively three $D_8$ and twelve $E_7+A_1$ insertions, besides the identity. For instance $x=2e_8$ suffices alone.

[X 120444–120478](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L120444-L120478) supplies a literal insertion record with elliptic ordinary realization and the correct fixed connected center. [X 120574–120604](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L120574-L120604) defines its weight by the fixed kernel. For $D_8$ the classical assertion [X 122628–122631](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L122628-L122631) already gives one since the diagram has order at most two. The general product statement is [X 122603–122616](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L122603-L122616). [X 121750–121810](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L121750-L121810) now gives the pinned result on the split group. One empty exceptional list witnesses existence. Equivalently the three contributions give at least $3/16$, hence at least one by integrality. No strict uniqueness is needed for this bound. One can weaken the classical input further to positivity for just the insertion $2e_8$ if using the nonnegative pinned average.

**What is genuinely assumed?** The following proof order matters.

* By [X 619–661](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L619-L661) even the adjoint test already forces every competitor to be ordinary and elliptic. Thus [X 121622–121658](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L121622-L121658) applies to this exterior. Its proof invokes the raw stable comparison [X 119529–119552](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L119529-L119552) and explicitly avoids the return from a proper Levi. [X 121783–121800](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L121783-L121800) uses this route for an elliptic arithmetic exterior. The local pinned labels are trivial and the sign is one. There is no need for the general nonelliptic vacancy theorem or the general replacement of nontrivial Arthur weights.
* [X 118841–118860](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L118841-L118860) and [X 433–469](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L433-L469) describe that order. [X 119095–119112](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L119095-L119112) uses an automorphic-to-arithmetic implication to deal with empty lists in the strict mass identity. It does not assume that a specified arithmetic tuple has an automorphic member. [X 119171–119175](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L119171-L119175) obtains nonnegativity from [X 116713–116765](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L116713-L116765). In particular a zero numerator in [X 118903–118947](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L118903-L118947) is allowed. Replacing nonnegativity by *strict* positivity on this $E_8$ model would already purchase the sought occurrence. The short proof never does so.
* The classical unit assertion has real upstream dependencies, including the signed elliptic calculation and Whittaker normalization, recorded in [X 122633–122656](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L122633-L122656). The result here assumes the applicable statements, not a new proof of those comparisons. In particular the marked plane alone does not give any automorphic representation of $E_8$. Conversely no exact exceptional weight, full companion theorem or integral patch identity is an additional premise of the short proof.

The short argument proves neither positive **primitive** mass nor the existence of a global Whittaker functional. Formally the pinned average and integrality by themselves permit identity weight zero and twelve unknown weights $13/12$, with three classical ones, yielding one. They also permit identity weight 17 and all others one, yielding two. These are tests of the limited inference, not claimed examples satisfying the entire manuscript.

## 6. Exact comparison and a stronger consequence

Write $Y=\mathrm{Lie}T_2$ complexified. It is the full $\chi$-space in the adjoint since the kernel of the component character has connected image closure $C S_v$ and the remaining component negates $Y$. For $E_7+A_1$ let $\pm\alpha$ be the isolated root pair. Its Cartan line lies in $Y$: the connected group normalizes the ideals, and $C$ must act trivially on the $A_1$ ideal because the whole first $D_4$ is in the fixed algebra and has no nontrivial homomorphism to $A_1$. The circle centralizes the Cartan. Equivalently the isolated pair is on the two odd last coordinates, as the root check below verifies. Thus the full sign space on $E_7$ is $Y\cap\alpha^\perp$ of dimension **three**, against four for $E_8$. Its centralizing derived root system in $E_7$ is exactly the first $D_4$. A root there killing this intersection is already perpendicular to $\alpha$, hence kills all of $Y$. Conversely all first-block roots survive. Both actions are elliptic by the ambient fixed-vector test.

There is a useful uniform refinement. Project any competitor in the corresponding universal lift fibre to the simple adjoint group. By [X 707–744](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L707-L744) it is pointwise conjugate to the given projection. The graph alignment of §4 works on the connected part in either group. For $E_7$ the projected torus is still regular in the sense of containing a regular element, since its roots retain their evaluations. The projected $S_v$ still centralizes precisely the first derived $D_4$. Thus the same principal-vector alignment applies. A remaining ratio centralizing the connected part belongs to the Cartan torus and kills the first simple roots. It acts trivially on the first $D_4$ and on the Cartan. Hence every competitor has the same sign space and **inner** action on its derived $D_4$ centralizer. No assertion about removal of disconnected centralizer components in adjoint $E_7$ is needed. Alternatively [X 119303–119347](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L119303-L119347) alone bounds the competing Levi ranks by four. Their simply laced roots suffice with the full classical unit theorem, including triality.

Here is the extra input in exact form. On each single universal lift model $U$ in [X 118903–118974](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L118903-L118974), use the stable descent of [X 147669–147691](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L147669-L147691) for the full nontrivial quadratic space. The hypotheses are satisfied on the printed scope: trivial diagrams, opposition trivial, joint group generated by the pair of opposition and $-1$. [X 145445–145471](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L145445-L145471) constructs **auxiliary** fields. [X 146162–146175](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L146162-L146175) and [X 146286–146314](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L146286-L146314) alone would require extra prescriptions. [X 146717–146734](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L146717-L146734) treats this first joint image and [X 147076–147112](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L147076-L147112) explicitly restricts back. The final proposition uses any whole bounded ordinary tuple at an elliptic arithmetic exterior, including zero ambient mass. There is no requirement of Weil factorization for that proposition. Its proof may use the general unit theorem upstream, regardless of the smaller Levi actually found here.

For a lifted tuple $y_U$, combine this descent with [X 119349–119428](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L119349-L119428) and obtain
$$
 B_U(y_U)
 =\sum_{[Y']_W,\ \dim Y'=a}\frac{1}{|\Omega_{Y'}|}
      \sum_{f\mapsto y_U} B_{U_{Y'}}(f)
 =\sum_{[u]\in\mathcal P_U(y_U)}
      \frac{h_{U_{Y_u}}(u)}{s_U(u)}
 =R_U(y_U).
$$
Here $a=4$ or $3$, the normalizer divisor cancels leaving the original symmetry order modulo connected fixed center, and every lower factor has weight one. Equality of general weights term by term is not asserted. This is the same kind of use of the rank bound as [X 158742–158758](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L158742-L158758) on different data. The ratio defining each of the thirteen exceptional weights is one. Thus the pinned answer is $(1+3+12)/16=1$. For split $E_8$ the center and localization kernel are trivial, $\tau_D=1$, so [X 118862–118901](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L118862-L118901) and [X 118966–118974](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L118966-L118974) give
$$
                 \mu_D(y)=B_D(y)=R_D(y)=1/16 .
$$

**An extra conclusion.** [X 116713–116765](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L116713-L116765) explicitly identifies positivity of the primitive coefficient on a quasi-split group with a discrete copy admitting the pinned global Whittaker functional. It also gives cuspidality there. Hence, with this additional implication of X, the unique pinned copy in the exact calculation **is globally generic and cuspidal**. This uses the identity insertion's positive primitive mass, not just the three classical insertions. In fact the quadratic comparison on the ambient $E_8$ lift alone suffices for this period conclusion without first determining the twelve $E_7$ weights or the exact pinned count. No claim of multiplicity one for arbitrary enhancements is implied.

## 7. Reproducible root test

The following Python 3 check uses doubled roots. On the $128$-root sets it isolates the $A_1$ pair by orthogonality and checks the sign-space Levi by equality in Cauchy–Schwarz on the last coordinates. The inserted ranks refer to the displayed simple ideals alone.

~~~python
from itertools import product, combinations
from collections import Counter
def dot(x,y):
    return sum(a*b for a,b in zip(x,y))
R=set(t for t in product((-1,1),repeat=8) if sum(t)%4==0)
for i,j in combinations(range(8),2):
    for a,b in product((-2,2),repeat=2):
        t=[0]*8
        t[i],t[j]=a,b
        R.add(tuple(t))
assert len(R)==240
h=(3,2,1,0,0,0,0,0)
v=(0,0,0,0,2,4,8,16)
D={r for r in R if not any(r[4:])}
assert D=={r for r in R if dot(r,v)==0}
assert all(abs(dot(r,h))<24*abs(dot(r,v)) or r in D and dot(r,h) for r in R)
# SL2 strings from character polynomials, including restrictions
def decomposition(roots,rank):
    c=Counter(dot(h,r)//2 for r in roots)
    c[0]+=rank
    return {2*j+1:c[j]-c[j+1] for j in range(6) if c[j]!=c[j+1]}
tab=Counter()
for bits in product(range(2),repeat=4):
    if sum(bits)%2:continue
    for lift in (0,2):
        x=(0,)*4+bits[:3]+(bits[3]+lift,)
        F={r for r in R if dot(r,x)%4==0}
        B=F
        rank=8
        if len(F)==128:
            P={r for r in F if sum(dot(r,s)!=0 for s in F)==2}
            assert len(P)==2
            a=next(iter(P))
            assert not any(a[:4])
            B=F-P
            assert all(dot(r,a)==0 for r in B)
            assert {r for r in B if dot(r[4:],r[4:])*8==dot(r,a)**2}==D
            rank=7
        dec=decomposition(B,rank)
        tab[(len(F),tuple(dec.items()),sum((i-1)*m for i,m in dec.items()))]+=1
print(tab)
assert Counter({n:sum(z for (m,_,_),z in tab.items() if n==m)
                for n in (112,128,240)})==Counter({112:3,128:12,240:1})
assert decomposition(R,8)=={1:52,3:1,7:26,11:1}
~~~

The three output rows, with the weight multiplicities differenced into strings, are

|root count|number|strings on the tested ideal|rank|
|---:|---:|---|---:|
|240|1|$52[1]+[3]+26[7]+[11]$|168|
|112|3|$36[1]+[3]+10[7]+[11]$|72|
|128|12|$21[1]+[3]+14[7]+[11]$|96|

These checks test the group data. They do not certify a marked tensor equivalence or a spectral identity.
