# Cuspidal occurrence for quasi-split adjoint ²E₆ over a real quadratic field

**Reviewed conditional paper result, 30 December 2026.** This is a positive proper-endoscopic-image family under the stabilization and transfer hypotheses in §1, not general outer-form reciprocity. The pinned involution, finite torus projection, six-cycle matching line, unit congruences and root regularity were independently checked. No Lean verification of analytic steps is asserted.

## 1. Statement and dependencies

Let $F=\mathbf Q(\sqrt3)$, $K=F(i)=\mathbf Q(\zeta_{12})$, and let $G/F$ be the **quasi-split adjoint** form with diagram character $\eta_{K/F}$. Thus $G$ is $E_{6(2)}$ at both real places. Choose one place $r$ over 131 and one $u$ over 97, each of residue degree one. The first is inert and the second split in $K/F$. Only these two **places** are removed from the finite system. In particular their partners over the same rational primes are included.

**Theorem (conditional on the inputs below).** For every sufficiently large $k\equiv1\pmod {12}$ there are

* a cuspidal $\sigma$ of the adjoint quasi-split $\mathrm{PU}_6(K/F)$ with cuspidal standard base change from its unitary pullback, and a dihedral cuspidal $\pi_2$ of $\mathrm{PGL}_2/F$, as specified in §4,
* for **each** such pair, a cuspidal automorphic representation $\pi$ of $G$ with Whittaker-generic discrete series at both real places of infinitesimal character
  $$
  W_G\Lambda_k,\qquad \Lambda_k=\tfrac k2(5,3,1,-1,-3,-5\,;\,11),
  $$
  depth-zero supercuspidal at $r$, with nonzero traces on the parahoric tests in §3 at $r,u$, spherical at every other finite $v$, with **full** Satake class
  $$
    c_v=[j(A_v,B_v)\rtimes\sigma_v],\qquad
    [A_v\rtimes\sigma_v]=s_v(\sigma),\quad [B_v]=s_v(\pi_2).
    \tag{1}
  $$
  Here $\sigma_v$ in the semidirect product denotes geometric Frobenius in $\operatorname{Gal}(K/F)$, and $A_v\in\mathrm{SL}_6$, $B_v\in\mathrm{SL}_2$.
* For each $\ell\nmid 97\cdot131$ and $\iota:\overline{\mathbf Q}_\ell\simeq\mathbf C$, a regular geometric parameter to $E_{6,\rm sc}\rtimes\operatorname{Gal}(K/F)$ over the quadratic projection, with those same classes off $r,u,\ell$. Its centralizer in the connected dual is finite and it factors through the proper endoscope of §2. The different weights give infinitely many parameters.

The construction of (1) starts with source representations, independently of any target spectrum. At inert places a square in the base change group alone would leave a lifting question. The trace-zero property of the second companion resolves it in §6.

**Inputs.** We spell out the trace-formula boundary. Use ordinary discrete stabilization
$$
 I^B_{\rm disc}(f)=S^B_{\rm disc}(f)+
 \sum_{\mathfrak e\ {\rm proper\ elliptic}}
   \iota(B,\mathfrak e)\, S^{B_{\mathfrak e}}_{\rm disc}(f^{\mathfrak e})
 \tag{2}
$$
for $B=G,H$ below on the tests used here, with the usual auxiliary central data where needed. One can take the imaginary-norm-zero part throughout. We require stability in each variable, compatible absolute transfer factors, real Whittaker normalization, and unramified transfer by Satake pullback with zero transfer for ramified data at spherical places, including 2 and 3. At the two level places use unramified embeddings for the surviving datum, with the same normalization up to the explicit scalar conversion of §3. As in the [split note, §1](split-e6-cuspidal-occurrence.md), these instances of stabilization and compatibility are **retained as prerequisites**. See [Arthur, A stable trace formula III, §4](https://annals.math.princeton.edu/wp-content/uploads/annals-v158-n3-p02.pdf) and [Kisin–Shin–Zhu, §§8.3, 9.1](https://math.berkeley.edu/~swshin/KSZ.pdf). We make no inference from a restricted stabilization statement to a larger test space. No exceptional packet classification or multiplicity conjecture is an input.

We use the classical unitary classification with its transfer prerequisites, weight-aspect Plancherel, quadratic automorphic induction, real tempered endoscopy and the Deligne–Lusztig fundamental lemma as specified below. From [pinned gln, 9924a35, Challenge.lean](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L23632) use the classical Ramanujan clause for unitary cuspidals to ensure local temperedness in the classical packet argument. For the polarized regular algebraic GL representations here one can use [Barnet-Lamb–Gee–Geraghty–Taylor (BLGGT), Theorem 2.1.1](https://arxiv.org/pdf/1010.2561#page=33) directly for the arithmetic step, including the polarization sign. We specify the relation to the pinned weak and strong clauses in §6.

## 2. Form, orientation and quotient

Both quadratic prime assertions follow from $131\equiv-1$ and $97\equiv1\bmod12$. The cyclotomic and real discriminants have absolute values $144$ and $12$. Thus $K/F$ is unramified at **all finite places**, by the discriminant tower formula. Minkowski's bounds $\sqrt{12}/2$ and $(4/\pi)^2(4!/4^4)12$ are both below two. Both ideal class groups vanish. In particular $K$, totally imaginary, has no nontrivial finite solvable extension Galois and unramified everywhere finite, by the abelian case of class field theory applied to the abelianization.

Use coordinates $(x;y)$ with $\sum x_i=0$ and metric $\sum x_i^2+2y^2$. Write $\beta=(0;1)$. Take the roots $e_i-e_j\ (i\ne j),\ \pm\beta$ and
$$
 (\mathbf1_I-\tfrac12\mathbf1\,;\,\pm\tfrac12),\qquad |I|=3.
$$
Use the successive differences and the positive half with $I=456$ as simple roots $a_1,\dots,a_6$. Their Cartan matrix and reflection closure give $E_6$. Write $Q$ for their lattice, the dual torus cocharacters. The pinned involution $\vartheta$ acts by negative reversal of $x$ and fixes $y$. Multiplying it by reversal and the $\beta$ reflection gives inversion on the Cartan. This is the compact Cartan criterion for the quasi-split real form (equivalently the diagram action is opposition), giving the equal-rank quasi-split outer form. The split real form does not have this property.

Set $s=\beta(-1)$. Steinberg connectedness and the root list give
$$
 \widehat H=C_{\widehat G}(s)=
 (\mathrm{SL}_6\times\mathrm{SL}_2)/\langle(-I,-I)\rangle
 \xrightarrow{\ \subset\ }\widehat G=E_{6,\rm sc}.
$$
Indeed $Q$ adds one half root to the two root lattices, exponentiating to the simultaneous sign. Write $j$ for the composite from the product. The involution preserves the **pinning** of this subgroup for suitable root vectors. For the $\beta$ vector, transport the pinned $a_6$ vector by Tits representatives of the successive reflections
$$
 3,\quad (2,4),\quad(1,5),\quad 3,\quad(2,4),\quad3,\quad6 .
$$
They carry $a_6$ to $\beta$, and each step is fixed since paired reflections use orthogonal nodes. Thus on the cover the action is
$$
 (A,B)\longmapsto(\theta(A),B),\qquad
 \theta(A)=J_6 A^{-t}J_6^{-1},
$$
with $J_6$ the skew antidiagonal matrix with alternating signs. This proves the existence of the oriented embedding $(j,\mathrm{id})$ on semidirect products. We always identify the split six-space with this orientation, choosing the place of $K$ over each split place accordingly.

On the primal side
$$
 H=(\mathrm{SU}_6\times\mathrm{SL}_2)/\{(zI,z^3I):z^6=1\}
 \ \xrightarrow{\ \kappa\ }\ J=\mathrm{PU}_6\times\mathrm{PGL}_2 .
$$
Use the hyperbolic Hermitian form. The displayed geometric kernel defining $H$ is taken with unitary descent on the six-factor. A half root evaluates on the center as $z^3t$, so the primal character lattice is exactly $Q$. The remaining kernel of $\kappa$ is $\mu_2$ and $\widehat\kappa$ is the diagonal-sign quotient. The dual centers of $G,H$ have orders three and six with inversion action. Their fixed orders are one and two. The order-six center has a unique involution, $s$, so the normalizer of $\widehat H$ in $\widehat G$ equals $\widehat H$. This gives a single oriented datum for this centralizer. Indeed every Weil lift must lie in $\widehat H\rtimes W_F$ once the centralizer is placed as above. Locally trivial cocycles in either dual center are coboundaries. Restrict first to $K$ by Chebotarev and then use one inert decomposition group surjecting onto the quadratic quotient. Hence the ordinary coefficient in (2) is $1/2$ by the dual-center and automorphism formula [KSZ (8.3.7.1)](https://math.berkeley.edu/~swshin/KSZ.pdf#page=307).

## 3. Two finite tests and two stabilizations

Use hyperspecial volume one. At each place start with a torus and character on the finite reduction of $J$, pull back to $H$ and transport to $G$ by the matching torus identification. These tori exist at reference hyperspecial vertices by rational torus classification over finite fields and unramified lifting. Use [Kazhdan–Varshavsky (KV), §§1.2.6, 1.3, 2.2](https://arxiv.org/pdf/0902.3426#page=8). Both residue characteristics exceed 12 and are prime to 51840, so Theorem 2.2.5 and Remark 2.2.6 apply throughout, including the second stabilization. Use connected parahorics.

**At $r$.** Write $q=131$. On the six-dimensional unitary group use the diagonal torus in an orthogonal basis over the residue field extension. It is a product of six norm-one tori. Give its factors character exponents
$$
 (1,2,4,-1,-2,-4)/(q+1).
$$
The sum is zero so this descends to the projective group. On the second factor use the nonsplit torus, with character on $\mathbf F_{q^2}^\times$ of exponent $15/(q+1)$, trivial on $\mathbf F_q^\times$. Use compatible residue roots of unity as in §4. The transported dual element has the indicated six entries and the pair $\pm15/(q+1)$ in additive notation. This follows by finite torus duality, with a possible inversion of the pair which is Weyl conjugate. All differences in the first factor and the difference in the second are nonzero modulo one. Triple sums have numerator of absolute value at most seven and cannot cancel either last entry. Thus the element is regular in the simply connected dual and has trivial Weyl stabilizer. Frobenius on the torus $T$ is $-1$.

The rational embedding classes in the stable class of $a_0:T\to G$ are
$$
 C=\ker[H^1(F_r,T)\to H^1(F_r,G)],\qquad
 C^\vee=\widehat T[2]/Z(\widehat G)^\vartheta=\widehat T[2].
$$
Indeed $C$ is the image from the inverse torus in $G_{\rm sc}$ by the central obstruction sequence and local simply connected vanishing. Dualize by Tate–Nakayama on the elliptic tori as in [split §4](split-e6-cuspidal-occurrence.md). Hence there are 64 classes. For each $b$ take the parahoric $P_b$ at the unique fixed vertex of its embedding's apartment and let $F_b$ be the inflated virtual Deligne–Lusztig character of the **inverse** transported character, extended by zero. Put
$$
 f_r^0=\tfrac1{64}\sum_{b\in C}
      \overline{\langle b,s\rangle}\,F_b/\operatorname{vol}(P_b).
 \tag{3}
$$
By KV the transfer of each volume-corrected term is a sum over matching embeddings in the endoscopic hyperspecial reduction, independent of $b$ except for the coefficient $\langle b,s'\rangle^{\pm1}$ multiplying each initial invariant. Here $s'$ is the transported fixed representative of the endoscopic element. Indeed KV uses volume one separately for each $P_b$ and maximal compact volume one on regular centralizers. The common quotient measures give exactly (3), as derived in split §4. Ramified data give zero. For unramified data use locally fixed representatives, absorbing a central coboundary if necessary. Orthogonality kills the stable $G$ term and every element except $s'=s$. The centralizer and normalizer calculation in §2 now forces the global datum $H$. There is exactly one matching embedding left at $H$. Over the algebraic closure the labels are $W_H\backslash W_G$, the stabilizer of $s$ is $W_H$, the reference orientation exists, and rational conjugacy in that class in the reduction follows by Lang's theorem for the torus.

For the retained invariant $\lambda_r$ at $b=0$ and the absolute factor ratio $A_r=\Delta_{\rm global,r}/\Delta_{\rm KV,r}$ in the same orbital-integral convention, multiply (3) by $\epsilon_r\dim\tau_r/(A_r\lambda_r)$, where $\tau_r$ is the positive $H$-type and $\epsilon_r$ its Deligne–Lusztig rank sign. Its transfer is the orthogonal idempotent $e_r^H$ of $\tau_r$. The ellipticity and general position here give cuspidal types on both sides by [Deligne–Lusztig §§6–8](https://doi.org/10.2307/1971021), [Kaletha §3.4](https://arxiv.org/pdf/1602.03144#page=18) and [Moy–Prasad](https://www.e-periodica.ch/cntmng?pid=com-001%3A1996%3A71%3A%3A10). The same absolute regularity works in every parahoric quotient since its Weyl reflections come from ambient roots. Thus these tests act by zero on proper inductions and their subquotients.

**At $u$.** Write $p=97$. Use a six-cycle torus on the first factor, character on $\mathbf F_{p^6}^\times$ of exponent $1/(p^3+1)$, and the **split** torus with trivial character on the second. The first character is scalar-trivial and regular by its length-six orbit. Take one hyperspecial virtual character on $G$ as above. Its KV transfer to $H$ has just one embedding. The labels are the 36 root lines, since stabilizing the $\beta$ line is equivalent to stabilizing $s$ (distinct lines give distinct classes modulo $2Q$ by the minimum norm two of $Q$). The six-cycle with last coordinate fixed preserves only this line. A difference line cannot be fixed, and a half root would have to be fixed with its triple invariant, since its last sign cannot change. The reference embedding exists and rational uniqueness again follows by Lang. Divide by $A_u\lambda_u$ as at $r$ and multiply by the rank sign on $H$. The resulting transfer $e_u^H$ is the inflated conjugate character of the pullback of
$$
  \tau_{6,u}\boxtimes\operatorname{Ind}_{\bar B}^{\mathrm{PGL}_2(\mathbf F_p)}1,
$$
where $\tau_{6,u}$ is the positive cuspidal finite type. Its trace on any admissible representation is a nonnegative multiplicity by compact orthogonality. No irreducibility or supercuspidality at $u$ on $G$ is needed. At both places pullback of finite Deligne–Lusztig characters through the central maps follows by identifying flag varieties and pushing out the torus torsors in the cohomological construction (the maps are equivariant and identify the pushout on each fiber). Thus the resulting character sheaves on the common flag locus agree after pullback, even for nonsurjective maps on rational points. The rank signs agree since removing a central torus changes the two split ranks equally. See also [split §6](split-e6-cuspidal-occurrence.md).

**Why the stable $H$ distribution is the ordinary one here.** Apply (2) again with $e_r^H,e_u^H$, arbitrary remaining spherical factors and arbitrary real factors. A contributing proper elliptic group must be unramified at every finite place by KV and spherical vanishing. Write its element as $[D,E]$ on lifting to $\mathrm{SL}_6\times\mathrm{SL}_2$. Take a representative fixed by the datum's action using the locally trivial center calculation of §2. The connected centralizer is the image of the two connected block centralizers. Indeed any commutator in the simultaneous sign kernel is constant on connected components. Over $K$ the possible outer action factors through a group of order at most two. Conjugation preserving both lifted matrices belongs to their connected block centralizers, and the only other possibility changes both signs. Consequently the action over $K$ is trivial by the unramified class calculation of §2. In particular the group is split at $u$.

KV at $u$ requires a matching torus, so a conjugate of the six-cycle belongs to the Weyl group of that connected centralizer. Block permutations within separate eigenspaces can contain a six-cycle only if $D=zI$ is scalar. Now the nontrivial quadratic action must carry $z^{-1}$ to $z$ up to the simultaneous sign. The negative option would require $z^2=-1$ with $z^6=1$, impossible. Thus its second component centralizes $E$ upstairs. If $E$ is nonscalar, the diagonal torus centralizing it has trivial Galois action on this factor and gives a positive-dimensional fixed center, contradicting ellipticity. If scalar the datum is improper. This also excludes a rank-one elliptic torus disguised by the central quotient. Hence
$$
 S^H_{\rm disc}=I^H_{\rm disc}
 \quad\text{on these tests}. \tag{4}
$$
The two auxiliary places have distinct functions. The projection at $r$ isolates the first datum, while the six-cycle at $u$ controls the second stabilization.

## 4. Producing an actual source

**Two-dimensional companion.** Take $\zeta=\exp(2\pi i/12)$, and the two complex embeddings sending $\zeta$ to $\zeta,\zeta^5$. Prescribe a unitary Hecke character $\xi$ of $K$ by $(z/|z|)^{11k}$ at both, trivial on finite units except above $r$, where on residues it is
$$
 x\longmapsto [x/\bar x]^{15}.
$$
Brackets identify the norm-one residue group with complex roots of unity of order dividing 132, sending the reduction of $\zeta$ to $\zeta$. Such an identification exists by cyclicity and surjectivity of reduction on exponent units modulo 12. This gives the exponent in §3 up to choice of compatible generator and inversion.

For completeness $\mathcal O_K^\times$ is generated by $\zeta$ and $a=1-\zeta$. Indeed $a\bar a=2-\sqrt3$ generates the totally positive units of $F$ by the Pell equation (the smallest unit above one of norm one is $2+\sqrt3$ and norm minus one is impossible modulo three). Units of relative norm one have all absolute values one, hence are roots of unity, here $\mu_{12}$ by cyclotomic degrees and ramification. On $\zeta$ the two archimedean factors together give $(-1)^{11k}$, canceled by $\zeta^{30}$. On $a$ their arguments before taking powers sum to $-\pi/2$ and $a/\bar a=-\zeta=\zeta^7$. The total exponent modulo 12 is $-33k+7\cdot15=0\bmod12$. Class number one now extends the prescription uniquely by killing principal ideles. The character on $F$ is $\eta_{K/F}$ since both have signs at infinity and are unramified at all finite places, and $F$ has class number one. Thus $\xi^c=\xi^{-1}\ne\xi$ for complex conjugation $c$.

Use quadratic automorphic induction (Jacquet–Langlands, *Automorphic Forms on GL(2)*, §12, with the global induction also in [Arthur–Clozel, *Simple Algebras, Base Change, and the Advanced Theory of the Trace Formula*, Ch. III, Theorem 6.2](https://www.claymath.org/library/cw/arthur/pdf/30.pdf#page=231)) with its local induced Weil parameters. Then $\pi_2=\mathrm{AI}_{K/F}\xi$ is cuspidal with determinant $\eta_{K/F}\xi|_{\mathbf A_F^\times}=1$. It has $I_{11k}$ at each infinity, is spherical off $r$ at finite places, and at $r$ has the irreducible tame parameter of exponent pair $\pm15/132$ and Frobenius cycle product $-1$. This follows also from the determinant and the orbit length two. In particular
$$
       \operatorname{tr} B_v=0 \quad(v\text{ inert},\ v\ne r). \tag{5}
$$
Here and at $u$ for the six-factor use the depth-zero GL correspondence with unramified rectifier [Bushnell–Henniart](https://doi.org/10.1090/S0894-0347-05-00487-X). It preserves the finite characters, and in even degree the signed cycle product is $-1$ for trivial central character.

**Six-dimensional source.** Take any cuspidal $\sigma$ on $\mathrm{PU}_6$ containing the finite types of §3 at $r,u$, spherical at all other finite places and with discrete series at both infinite places of infinitesimal entries $k(5,3,1,-1,-3,-5)/2$. These exist for every sufficiently large indicated $k$. Indeed the group is adjoint with discrete series. Subtracting $\rho_{A_5}$ gives an integral weight of sum zero with minimum simple gap $k-1$. Use [Shin–Templier, Example 9.14 and Theorem 9.19](https://arxiv.org/pdf/1208.1945#page=81) with $S_0=\{r,u\}$, $S_1$ empty, and hyperspecial level elsewhere. At $S_0$ use the product of the two positive compact type projectors. It is a fixed smooth compactly supported test of positive Plancherel mass by its value at one. The regular-weight Euler characteristic counts discrete series with the common sign removed, so the asymptotic gives nonzero discrete multiplicity. The cuspidal finite type at $u$ forces cuspidality.

**Restrictions with the indicated local types.** We give the class calculation since a nonzero function on the adjoint quotient can vanish on the subgroup being used. With the standard hyperspecial subgroups,
$$
 J(\mathbf A_{F,f})=J(F)\prod_{v<\infty}J(\mathcal O_v).
 \tag{6}
$$
The split factor follows from the lattice statement over the PID $\mathcal O_F$. For the other factor lift finite projective elements to unitary similitudes by Hilbert 90 for the scalar $\operatorname{Res}_{K/F}\mathbf G_m$. Modulo unitary elements the obstruction is the multiplier modulo norms. It is trivial at split places and the parity of valuation at inert ones. Integral projective elements lift to integral unitary ones by smoothness and Lang for the norm-one kernel. Choose $b\in F^\times$ with the required finite valuations, using class number one, and remove the rational similitude $\operatorname{diag}(bI_3,I_3)$ in a hyperbolic basis. It suffices to prove (6) for $\mathrm U_6$.

For determinants, an idele of norm one has opposite valuations at split pairs and zero elsewhere. The required valuations are realized by $x/\bar x$, taking $x\in K^\times$ with the indicated valuations on one side of each split pair and zero elsewhere. Use class number one of $K$. Such a determinant is realized rationally by $(x,\bar x^{-1})$ on a hyperbolic plane. The remaining integral norm-one determinants likewise lift integrally by local Hilbert 90 (at inert places remove the valuation with a base uniformizer). The assertion now follows by strong approximation off infinity for the simply connected, absolutely almost simple $\mathrm{SU}_6$, noncompact at infinity [Platonov, *The problem of strong approximation and the Kneser–Tits conjecture for algebraic groups*](https://doi.org/10.1070/IM1969v003n06ABEH000838). The hyperbolic lattices define hyperspecial groups because the extension is unramified, including at dyadic places.

Given a nonzero source vector in the indicated type spaces, move a nonzero value by left rational translation using (6). Right translation by the remaining compact coordinates preserves the finite type spaces. The infinite coordinates can be absorbed into the archimedean vector, with compact-finite approximation there if necessary. Thus some such vector is nonzero at one. Pullback to $H$ is nonzero. The same reasoning for the first factor gives a nonzero pullback to $\mathrm U_6$ with trivial center character. These pullbacks are cuspidal since the unipotent radicals of corresponding parabolics map isomorphically, and square integrable by boundedness of the original cusp forms and finite volume. At infinity they have discrete-series constituents since the maps have open finite-index image and compact kernel there (restriction by finite-index Clifford theory). At unramified places the spherical eigenvalues pull back by the dual maps. Indeed normalized spherical induction on the Borel pulls back on its spherical vector with the same modular factor since the root groups identify. Satake naturality gives the eigencharacter, also on the spherical subquotient. This argument works with the unramified quadratic action. Thus the $H$ pullback has positive type multiplicity at $r,u$ and the image system (1) away from them. At $u$ use the trivial compact constituent on the two-factor. On $\mathrm U_6$ at $u$ the lifted type gives a depth-zero supercuspidal of $\mathrm{GL}_6(F_u)$, with the length-six parameter of §3.

**Base change for the arithmetic construction.** Choose an actual discrete constituent on $\mathrm U_6$ retaining these types and eigenvalues. Use [Mok, Theorems 2.5.1–2, §§2.3–5](https://arxiv.org/pdf/1206.0882#page=32) with $\kappa=+1,\chi_+=1$, including localization at split places and the unramified and archimedean rules. Any string of length greater than one in the global parameter would yield two infinitesimal entries differing by one, excluded by the gaps. Thus all strings have length one. By the stated GL temperedness input the local packets are tempered. At $u$ the standard parameter is irreducible, so there is a single GL summand. We obtain a conjugate self-dual cuspidal $\Pi_6$ over $K$, regular algebraic in cohomological normalization, with entries as above at the complex embeddings. Its central character is trivial. At split places this follows from the projective source. Such places upstairs have Dirichlet density one since the inert ones have squared norms. A unitary Hecke character trivial there is trivial, for instance by comparing the logarithms of its Hecke $L$-function and $\zeta_K$ as the real argument tends to one (the remaining prime sums converge, and a nontrivial character has no pole there). At good inert $v$ the standard base change has class $[A_v\theta(A_v)]$ over $K$. At a split place the chosen projection is the ordinary six-dimensional parameter. The projective-to-unitary pullback uses the inclusion of dual $\mathrm{SL}_6$ into $\mathrm{GL}_6$ with the same pinned action, hence no norm character shift. We need no ramified base change formula at $r$.

## 5. Positivity after imposing the entire finite system

Both groups have compact Cartans at both real places. In our metric all root pairings with $\Lambda_k$ have absolute value at least $k$. For a half root the three largest numerators sum to nine, below eleven. The vector belongs to $Q$ (all six half-integral with zero sum and the last half-integral). Both $\rho_H$ and $\rho_G$ belong to $Q$, the former directly and the latter since $2\rho_G\in Q$ and the weight index is odd. Thus on moving to the appropriate dominant chamber and subtracting the corresponding $\rho$, every Weyl orientation gives a strictly dominant algebraic coefficient for $k>1$. This includes every possible source character above the target character.

Push the discrete real parameters of the actual $H$ pullback by the embedding of §2. They are discrete on $G$. Their complex restriction has regular differential in $G$ and the other Weil component acts by inversion on its centralizing torus, leaving only finite fixed points. Use at each archimedean place a trace-one pseudocoefficient of the Whittaker-generic member $\delta_v$ of this target packet. For clarity the real transfer rule we use in stable orbital integrals is
$$
 f_{\delta_v}^H\equiv
 \sum_{\phi':\,j_*\phi'=\phi_{\delta_v}}
       \frac{1}{|\Pi_{\phi'}(H_v)|}
       \sum_{\delta'\in\Pi_{\phi'}(H_v)} f_{\delta'} . \tag{6a}
$$
Here $j_*$ includes the Weil action. Indeed the discrete pseudocoefficient transfer is a linear combination of stable packet averages [Dalal, §§5.1, 6.3](https://arxiv.org/pdf/1910.10800#page=29). Determine the coefficients by testing each stable tempered packet sum, which pairs to one with its average and zero with the others. The Whittaker-normalized spectral identity gives the coefficient of $\delta_v$ in the endoscopic transfer, one whenever the parameter matches and zero otherwise [Shelstad III, Theorems 6.2, 11.5](https://sites.rutgers.edu/diana-shelstad/wp-content/uploads/sites/189/2019/10/shelstadtempend3.pdf), [Adams–Kaletha, §§4–5](https://arxiv.org/pdf/2409.13375#page=46). A parameter landing in this discrete packet is itself discrete, by inclusion of centralizers. This argument fixes the signs in (6a) independently of a choice of positive roots for the real transfer formulas. The sums are finite by the infinitesimal-character orbits. For the regular weights just checked use the ordinary discrete spectral formula on these pseudocoefficients [Dalal, Proposition 6.3.3](https://arxiv.org/pdf/1910.10800#page=45), equivalently on restriction of scalars to $\mathbf Q$. It counts actual discrete multiplicities, with no positive-dimensional split center here.

Fix the finite tests $f_r,f_u$ of §3 and their transfers. At $r$ they annihilate every proper induction as operators, hence also the terms with intertwining operators, and exclude residual constituents by exactness on compact types. Both ordinary traces therefore involve only cusp forms. At these fixed compact levels and the finite list of real discrete series the lists of cusp representations are finite by Harish-Chandra finiteness. Include every candidate with the indicated levels, including every source orientation in (6a). From the target systems and all pushed source systems separate $c$ of (1) as follows. For each different system choose a good place where it differs, use a spherical Hecke function separating the two semisimple classes there by Satake, and linearly normalize the values to one on $c$ and zero on that competitor. At inert places this uses the unramified Satake algebra for the Frobenius component. Multiply all the tests by convolution. Its transfer has evaluations given by the same indicator on pushed systems.

Now (2), (3), (4) and (6a) give
$$
 \sum_{\pi_\infty=\otimes\delta_v,\ c}
 m(\pi)\operatorname{tr}\pi_r(f_r)\operatorname{tr}\pi_u(f_u)
 =
 \tfrac12\sum_{\phi'_\infty}
 \frac{\displaystyle\sum_{\pi'_\infty\in\Pi_{\phi'_\infty},\ j_*c'=c}
 m(\pi')\operatorname{tr}\pi'_r(e_r^H)\operatorname{tr}\pi'_u(e_u^H)}
 {|\Pi_{\phi'_\infty}|} >0 .
$$
The indices stand for global cuspidals spherical elsewhere and the product of the two real packet lists. Every term on the right is nonnegative by compact orthogonality. At least one is positive by the pullback in §4 and our choice of target packets. No positivity is attributed to individual signed traces on the left. Some actual cuspidal $\pi$ has both traces nonzero and the entire prescribed system. This proves automorphic occurrence.

## 6. A geometric parameter, including the nonsplit Frobenius classes

Write $\Gamma_L$ for an absolute Galois group, fix a complex conjugation $c\in\Gamma_F$ and put $d=\chi_{\rm cyc}^{-1}$ so $d(\mathrm{Frob}^{\rm geom}_v)=q_v$. With coefficients identified by $\iota$ let
$$
 r_6=r_{\ell,\iota}(\Pi_6)d^{-2}\ \text{on }\Gamma_K,\qquad
 r_2=r_{\ell,\iota}(\pi_2)\ \text{on }\Gamma_F
$$
in BLGGT notation, viewing $\pi_2$ on GL. Indeed their standard twist is $|\det|^{(1-n)/2}$, so these partners both correspond to the twist $|\det|^{-1/2}$ of the unitary representations. The two inputs are regular algebraic polarized cuspidals with trivial polarizing character in automorphic normalization (conjugate self-dual over $K$, self-dual with trivial determinant over $F$). Thus BLGGT Theorem 2.1.1 applies. Equivalently [pinned AdicReciprocity.galois and Matching](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L23713-L23730) for those $L$-algebraic twists identify the same semisimple partners by Chebotarev. Weak matching alone identifies determinants and cofinite comparisons. For labeled Hodge numbers and every finite place away from $\ell$, including the inertia at $u$, use BLGGT or the stronger classical interpretation of [CompatibleAlong, IsobaricReciprocityFor](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L22460-L22476) and [Weil–Deligne](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/WeilDeligne/Statement.lean). The polarization **sign** uses [Bellaïche–Chenevier, Theorem 1.2](https://arxiv.org/abs/0804.2860) as incorporated in BLGGT, independently of weak matching.

We have $\det r_6=d^3,\det r_2=d$ by the central characters. The six-dimensional representation is irreducible already at a place above $u$, by the six distinct inertia eigenlines cycled transitively. Total oddness of the polarization over the CM field gives a **symmetric** invertible $S$ with
$$
 r_6(chc^{-1})=d(h)\,S r_6(h)^{-t} S^{-1}\qquad(h\in\Gamma_K).
$$
The initial multiplier on $\Gamma_K$ was $d^5$ and twisting by $d^{-2}$ changes it to $d$ without changing symmetry. Scale $S$ so $U=SJ_6^{-1}$ has determinant one. Then $U\theta(U)=-I$ since $J_6^t=-J_6$ and $S^t=S$. Define
$$
 \rho(h)=j(r_6(h)/t,r_2(h)/t),\quad t^2=d(h),\qquad
 \rho(c)=j(U,r_2(c)/i)\rtimes\vartheta,\quad i^2=-1 . \tag{7}
$$
The first map descends algebraically from adjoining $t$ because of the simultaneous sign kernel. The displayed polarization gives the conjugation relation, since $d(h)/t=t$. The second square has lifted components $(-I,-I)$, hence is one. This constructs a continuous homomorphism on $\Gamma_F=\Gamma_K\rtimes\langle c\rangle$. It is geometric by algebraic functoriality over $K$ and finite descent of the de Rham condition (test in a faithful linear representation). Its centered Hodge entries are precisely $\Lambda_k$ up to Weyl action and Hodge sign, by subtracting one half of the weight of $d$ from both lists. Thus it is regular with unbounded distinct norms.

At good split places (7) removes the same positive square root of $q_v$ from each GL parameter, giving (1) in the chosen orientation. At a good inert $v\nmid\ell$ take geometric Frobenius $g=hc$. Inertia lies in $\Gamma_K$ and is killed. Write the lifted components of (7) as
$$
 X=(r_6(h)/t)U,\qquad Y=r_2(g)/(ti),\qquad (ti)^2=q_v.
$$
Choose the sign of $t$ making $ti$ the prescribed square root. Then $Y$ has semisimple class $B_v$ and
$$
 X\theta(X)=-r_6(g^2)/d(h)=r_6(g^2)/q_v
$$
has semisimple class $A_v\theta(A_v)$ by base change. In these comparisons take Frobenius semisimplification throughout. More explicitly take the semisimple part in the product semidirect group before projection. Squaring commutes with semisimplification, so the same class equations hold for its components.

Here is why there is **no unresolved sign** in (1). For semisimple twisted elements the square determines the $\mathrm{GL}_6$-twisted class. In fact $M=XJ_6$ transforms by congruence and $X\theta(X)=-MM^{-t}$. After diagonalizing $D=MM^{-t}$, the equation $M=DM^t$ pairs only reciprocal eigenspaces. On the $+1$ and $-1$ spaces it gives respectively a nonsingular symmetric and alternating matrix. On each other reciprocal pair the perfect cross pairing determines the reverse block. Each has a single congruence orbit over the algebraic closure by changes of basis commuting with $D$. Thus $X$ is twisted conjugate to $A_v$ under GL. Scaling the conjugator to determinant one leaves a scalar in $\mu_6$ multiplying $A_v$. Central twisted conjugation changes this by a square in $\mu_6$, so representatives are $\pm A_v$. The minus sign becomes $-B_v$ in the other factor by the quotient, and $-B_v$ is $\mathrm{SL}_2$-conjugate to $B_v$ by (5). This proves exact twisted Satake matching.

Finally on the Lie algebra the decomposition under the cover is
$$
 \mathfrak{sl}_6\oplus\mathfrak{sl}_2\oplus
 (\wedge^3\mathbf6\otimes\mathbf2)
$$
by the roots in §2. The first has no invariants even over $K$ by irreducibility. On the second the full group acts by $\operatorname{Ad}r_2$. The underlying two-dimensional $r_2$ is irreducible by the local parameter at $r$, so has no traceless commuting operators. On the last, inertia at $u$ alone excludes fixed vectors. The three-term sums of distinct entries of $(1,p,p^2,-1,-p,-p^2)$ are nonzero modulo $p^3+1$ by size and leading term after cancellations, and the second factor is unramified there. The Lie centralizer therefore vanishes. The algebraic centralizer is finite.

## 7. Scope and replay

The only exceptional global input is (2) with its stated local compatibilities. All nonemptiness, finite selection and positivity arguments are on the indicated groups and levels. There is no assertion of a global Whittaker model, ramified exceptional packet matching, dense monodromy or a construction for arbitrary parameters. In particular $K/F$ was chosen to avoid finite ramification of the **diagram** character. The automorphic level places are handled separately. This does not cover an outer group over $\mathbf Q$ with a ramified quadratic extension.

Run the [exact check](check_outer_e6_occurrence.py) with Python 3 from this directory. It imports the split root enumeration, checks the corrected split volumes against character cancellation, verifies the pinned reflection path, both local torus calculations, the finite Fourier projection, and the unit and sign congruences. It does not check analytic or trace-formula inputs.
