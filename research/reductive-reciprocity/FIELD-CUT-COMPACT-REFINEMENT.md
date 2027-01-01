# Compact refinement for unitary theta packets, and the limit of one definite place

Referee note on [FIELD-CUT-HIGHER-UNITARY §§1–2, revision 1df8675](https://github.com/jawest/langlands-atg/blob/1df86752050ac0fab143d9576a7d8c9ee188b648/research/reductive-reciprocity/FIELD-CUT-HIGHER-UNITARY.md).

**Verdict.** The compact comparison survives for the indicated separated auxiliary characters. A shorter proof extracts the signature of the refined blocks from their **labels**. It avoids a change of oscillator models and does not use an explicit theorem on theta lifts of discrete series. The inducing-weight formula in Mœglin–Renard needs the correction recorded by Ichino. There is no analogous inference of algebraicity at other places from a single definite place. Section 5 gives actual cuspidal counterexamples in ranks two and three, even with strictly decreasing highest weight at the definite place.

This is a deduction from the stated endoscopic and theta theorems, including their underlying dependencies. It does not certify stabilization. No general GL reciprocity hypothesis is needed for the comparison or the examples.

## 1. The local assertion and its global use

Use a CM extension $E/F$, a Hermitian space V of dimension N, and a global generic or nongeneric elliptic parameter $\psi=\boxplus_i\Pi_i[d_i]$ with unitary conjugate-self-dual cuspidals of degree $m_i$, distinct pairs, $\sum m_i d_i=N$, and bare signs $(-1)^{N-d_i}$. These signs follow by removing the sign $(-1)^{d_i-1}$ of the Arthur factor. Write $\chi_a(z)=(z/|z|)^{2a}$, $h(z)=z\bar z$. Fix orientations at the real places.

Use [Chen–Zou (CZ), JEMS 27, §§3.1–3.5, pp. 4781–88](https://ems.press/content/serial-article-files/51452?nt=1#page=13). Take $r>N$. For N even use the skew space of dimension $M=2r+1$ with anisotropic line represented by the chosen trace-zero $\delta$. For N odd use the split skew space of dimension $M=2r+2$, **$r+1$ hyperbolic pairs** in the even-dimensional Whittaker template on p. 4788. Keep $r$ unchanged in (3.1). With $L=M-N$, the up-parameter is
$$
   \Theta\psi=(\psi\chi_W^{-1}\chi_V)\oplus\chi_V[L],
   \qquad \chi_W|_{\mathbf A_F^\times}=\omega^M,\quad
          \chi_V|_{\mathbf A_F^\times}=\omega^N ,
$$
where $\omega=\omega_{E/F}$. Here L is odd and exceeds N. Keep all data including Whittaker choices fixed for each comparison.

At a definite place the following is necessary for a nonempty theta packet on the specified space. The complex constituents of $\Pi_i$ must be $\chi_{a_{ik}}$, with
$$
 a_{ik}\in (N-d_i)/2+\mathbf Z,\qquad
 H=\coprod_{i,k}\big\{a_{ik}+(d_i-1)/2-j:0\le j<d_i\big\}
 \tag{1}
$$
having N distinct entries. Sort H decreasingly. The only possible highest weight is $H-\rho_N$, with $\rho_N(t)=(N+1)/2-t$.

Suppose (1) holds and the shifted old intervals and new L-interval are disjoint. In particular one may put all old intervals to one side as in the draft. Then this compact entry occurs **once locally**. Let $\eta_t$ be the ordinary compact tempered label on position t of H for the given pure space and datum. The pullback on a global block flip is
$$
                       b_v(e_i)=\prod_{k=1}^{m_i}\prod_{t\in I_{ik}}\eta_t ,
 \tag{2}
$$
where $I_{ik}$ is the set of positions of the corresponding interval. The same proof works when the long interval occupies a gap between intact old intervals. No formula independent of the choice of auxiliary data in the overlapping case is claimed.

A single definite place implies global Witt index zero. Thus every $m_i$ for $d_i>1$ exceeds that index. [CZ Assumption 7.2, Theorem 7.7 and Remarks 7.8–9](https://ems.press/content/serial-article-files/51452?nt=1#page=55) give the global theta-packet formula in the draft even with other signatures. In it, original flips are taken before scalar quotient. The added block contributes a new coordinate with scalar bit one, so the old component group maps isomorphically to the enlarged group modulo its scalar. Localization takes determinants on multiplicity spaces. In particular each real interval in (2) contributes one flip. The global test is the product on $e_i$ against
$$
             \prod_{j\ne i}\epsilon(1/2,\Pi_i\times\Pi_j^\vee)^{\min(d_i,d_j)}
$$
by [CZ Proposition 5.4, Lemma 5.6, §5.3](https://ems.press/content/serial-article-files/51452?nt=1#page=24). The compact calculation replaces only the local factors proved here. At other places retain the actual CZ entries, including multiplicities.

One can separate simultaneously at all definite places. Extend $\omega$ unitarily from the base idèle classes to a character $\mu$ on E. The image is closed by compactness on norm-one classes and the squaring map on positive norms, so character extension applies. Its real radial part is zero and every angular exponent is odd. Use a sufficiently high power of parity M for $\chi_W$ and any power of parity N for $\chi_V$. If their half-exponents are u and v, the old list is $H+v-u$ and the new interval has center v. It suffices that $H-u$ lie strictly beyond the interval of radius $(L-1)/2$ at each chosen place. The side may depend on the embedding. These choices change no Witt tower.

## 2. Necessity without prior temperedness

Let a compact representation of Harish-Chandra list $H_0$ occur in the local theta test. Its **ordinary** parameter $\phi$ is tempered with distinct characters $\chi_t,\ t\in H_0$, all $t\in (N-1)/2+\mathbf Z$. By [CZ Theorems 6.2–3 and (6.1)–(6.2), p. 4796](https://ems.press/content/serial-article-files/51452?nt=1#page=28), its up-lift belongs to the quasi-split packet of $\Theta\phi$. By local Howe duality the upper representation furnishing it in the theta test is this same up-lift, hence also in the packet of $\Theta\psi_v$. The use of Theorem 6.3 is solely for the ordinary parameter.

Each upper entry has the infinitesimal character of its evaluated parameter. For bounded data use [Mœglin–Renard (MR), Theorems 1.1–2, pp. 3–5 and §4](https://arxiv.org/pdf/1804.06121#page=4). For good parity this follows by adding the half-sum for the nilradical and the internal Levi half-sums with the correction in §3 below. The remaining paired parameters enter by normalized GL induction, adding the corresponding two lists. For nonbounded localizations [Mok, pp. 32–33 immediately after Theorem 2.5.1](https://arxiv.org/pdf/1206.0882#page=33) uses **full** normalized induction. Its subquotients have the same infinitesimal character. Irreducibility of an arbitrary such induction is unnecessary.

Cancel the identical added interval from the multisets, including any overlaps, and undo the common old shift. For an original GL constituent $\chi_a h^s$, $2a\in\mathbf Z,\ s\in\mathbf C$, the resulting entries are $a+s+(d_i-1)/2-j$. Equality to $H_0$ forces $s\in\tfrac12\mathbf Z$, including reality. The strict bound $|\Re s|<1/2$ for these unitary cuspidal GL localizations gives zero, as in CZ Remark 6.1 citing Jacquet–Shalika Corollary 2.5. Apply the bound **before** adding Arthur shifts. This proves (1), even at a singular upper infinitesimal character. Every old interval occupies consecutive positions since its entries step by one on a common lattice. A nontrivial interval therefore forces a repeated entry after subtracting $\rho_N$. A strictly decreasing highest weight at one compact place indeed forces every $d_i=1$ globally. This local radial argument gives no bound stronger than the original one at a different place.

## 3. Compact refinement from labels

### 3.1. Conventions and a necessary correction

For a regular upper packet write a block as center a, length d, with b preceding entries and signature $(p,q)$, $p+q=d$. MR's integer $t_i$ is $2a$. In the MR normalization the label exponent and the inducing determinant exponent are respectively
$$
          db+q+\binom d2\pmod2,\qquad
          \lambda=a+(d-M)/2+b .
 \tag{3}
$$
See [MR (1.1)–(1.4)](https://arxiv.org/pdf/1804.06121#page=4), [Remark 4.5](https://arxiv.org/pdf/1804.06121#page=14), and **correct the minus before the preceding size** in (4.2). [Ichino §5.3.2, p. 14 before Lemma 5.1](https://arxiv.org/pdf/2002.09148#page=14) explicitly records this typo. Independently, position $b+1+j$ has
$$
       a+(d-1)/2-j-\rho_M(b+1+j)=a+(d-M)/2+b .
$$
Using the printed minus shifts a noninitial block by $-2b$. Already for the two singleton centers $1/2,-1/2$ in dimension two, it gives $0,-2$ instead of $0,0$. The draft's subtraction rule has the corrected sign.

For a positive definite space in the plus convention the real LLC label at position t is $(-1)^{t-1}$, and for a negative definite space it is its negative. See [Atobe, Theorem A.4, pp. 45–46](https://arxiv.org/pdf/1610.07794#page=45) and [Ichino §§5.2–5.3.1](https://arxiv.org/pdf/2002.09148#page=12). For even rank a change of Whittaker class changes every singleton by $-1$. On the quasi-split even upper group the other class can be implemented by interchanging the signature sides using a negative similitude. The ordered block signatures swap; (3) changes by $p-q\equiv d$. This is transport of the entire datum and representation under the automorphism, preserving the standard parameter (over the complexification it is inner) and the endoscopic labeling with transported datum. Equivalently choose upper coordinates realizing the given datum as MR's plus datum from the start. For odd upper rank choose the model with the larger positive side, using the anisotropic line to identify the skew model. The odd quasi-split Whittaker class is unique. These conventions avoid identifying two inequivalent pure presentations with identical labels.

### 3.2. Proof without an explicit oscillator transport

Apply CZ 6.3 to the refined ordinary parameter $\phi$ of (1). The upper representation $\sigma$ paired to the given compact type has old **singleton** labels exactly $\eta_t$, pulled back from the quotient. MR applies in good range since the expanded upper entries are distinct on one lattice, giving their strict inequality (1.1). Its description on the quasi-split upper group supplies the inducing signature of $\sigma$.

In upper MR coordinates, let $b_t$ be the number preceding singleton t, and $q_t\in\{0,1\}$ its negative-side bit. Its sign is $(-1)^{b_t+q_t}$. Within each old interval $b_t$ increases by one at each step. The compact ordinary labels alternate, so $q_t$ is **constant on that interval**. A common change of singleton sign has no effect on this conclusion. Under the stronger separation in the draft it is constant across all old entries. It need not be the same on the two sides of a long interval inserted into a gap. The long signature is whatever remains in the actual upper space. In particular there is no guess about which side of an oscillator formula is positive. Both target indices are at least N.

Merge these uniform runs according to the old strings. The new factors are compact $U(d)$'s. Their inducing determinant exponents are precisely the constant singleton exponents just computed. The long factor is unchanged. To spell out the induction-in-stages step, the refined stable parabolic lies inside the merged one and adds the Borel nilradicals inside those compact factors. In the derived induction spectral sequence the first induction is from the tori to these compact factors, the second from the merged Levi. This follows by filtering the relative cochain complex by outer degree; the top exterior normalization factors by the exact sequence of nilradicals. For the conventions see [MR §3.1 and §4, in particular the stages argument on p. 12](https://arxiv.org/pdf/1804.06121#page=12) and Knapp–Vogan, *Cohomological Induction and Unitary Representations*, ch. V. In the compact flag calculation the input extends to $\det^\lambda$; after factoring it out one takes cohomology of the canonical bundle, giving the trivial module only in top degree by Serre duality and vanishing of higher structure-sheaf cohomology. Thus only degree $\sum\binom d2$ survives internally. This equals the increase in $\dim(\mathfrak u\cap\mathfrak k)$. The spectral sequence collapses and the same $\sigma$ is the merged module. All outer inductions are in good range.

The sum of the singleton exponents for a uniform negative-side bit x is
$$
             \sum_{j=0}^{d-1}(b+j+x)=db+\binom d2+dx .
$$
This is exactly (3) with $q=dx$. Neither the preceding size nor the signature for the long block changes. The identity also respects any common datum change by $(-1)^d$. Thus the merged label is the product asserted in (2). MR regular multiplicity one and inequivalence of distinct signatures, together with Howe uniqueness, rule out any second entry giving this compact type. This proves sufficiency. The method uses neither a nongeneric small inner-form packet identification nor Ichino's main theta theorem. In particular preservation of a symplectic tensor space alone would not verify the characters of its metaplectic splittings.

## 4. Local stress tests

* In the draft's rank-six example the lengths are $3,2,1$, the centers $11/2,1,-3/2$ and the highest weight $(4,4,4,2,2,1)$. The positive compact signs are $(-,-,-)$. The negative compact signs are $(+,-,+)$. Their scalar products are $-1$ in both cases as required by $(-1)^{\binom62}$. For $r=7,M=15,L=9,\ u=25/2,\ v=0$, the old entries follow the long block. With positive source and matching first-plus conventions their upper singleton bits are all negative-side since the offset is nine. The long signature is $(8,1)$, and its sign is negative. The upper scalar product is one.
* For $N=3$, take lengths $2,1$ with centers $5/2,0$. The highest weight is $(2,2,1)$, and the compact signs are $(-,+)$ or $(-,-)$ on the two definite pure spaces in first-plus coordinates. For $M=10,L=7,u=-6,v=1/2$, all old entries precede the added interval. For the positive source the long signature is $(2,5)$, giving $7\cdot3+5+21=47$, hence a negative long sign and positive total. Omitting the preceding size three would give a positive long sign, violating the quasi-split scalar test.
* Uniformity cannot simply be dropped. Refine a double interval with one positive and one negative singleton in $U(1,1)$, for example the ordinary list $1/2,-1/2$. The refined discrete series and the length-two module are different: the latter, induced from the whole group at center zero, is the trivial representation. Even though formal parity sums agree, the intermediate Levi is noncompact. Compact Borel–Weil cannot identify the two. The same obstruction appears inside a larger induced module. The local proof above gives a sufficient refinement for a discrete-series input whose signature side is constant on each string in the separated setting. It does not classify all mixed-signature entries.

## 5. One definite place does not propagate arithmetic purity

Here are two global counterexamples. The construction keeps a nonzero **imaginary** norm exponent at the other place; it requires no violation of temperedness.

### 5.1. An inducing character

Let
$$
 F=\mathbf Q(\sqrt3),\quad E=F(i),\quad K=F(\sqrt{\sqrt3}),\quad
 T=KE,\quad \varpi=-2+3\sqrt3 .
$$
Use $+$ for the place where $\sqrt3>0$. The extension K/F splits at $+$ and is complex at $-$. The CM involution of E extends to the involution of T/K, denoted by c here. The prime $\mathfrak p=(\varpi)$ has norm 23 and is inert in E/F. It splits in K/F since $\sqrt3\equiv2/3\equiv16\bmod\mathfrak p$. Thus over $\mathfrak p$ there are two copies of the unramified quadratic extension for T/K. The determinant $\varpi$ has signs $+,-$ and is a unit at every other finite place. The discriminant identity $144=12^2$ makes E/F everywhere finite-unramified.

Take the norm-one torus D for T/K. At the two real places of K prescribe circle powers $12,0$. At its complex place $D(K_\infty)$ in that factor is $\mathbf C^\times$ via the first split projection. Prescribe $|z|_{\mathbf C}^{it}$, where $|z|_{\mathbf C}=z\bar z$. On the finite maximal compacts use the nontrivial quadratic character of the order-24 residue norm-one group at **one** place above $\mathfrak p$, trivial data elsewhere.

These data globalize for infinitely many nonzero real t. Indeed the group of norm-one integral units has rank $3-2=1$ by Dirichlet (the norm image contains squares of K-units). Its torsion is $\mu_{12}$: T is the degree-eight splitting field of $X^4-3$, with dihedral group of order eight and maximal abelian subfield E. Thus any root of unity lies in E. The tame quadratic kills the order-12 subgroup, and the infinity data also kill torsion. A generator modulo torsion has first split absolute norm $a\ne1$, since otherwise every conjugate has modulus one. The only remaining condition is $a^{it}$ equal to a prescribed unit complex number. Its solutions form a nontrivial arithmetic progression. For any nonzero solution the prescribed character on the archimedean group times finite maximal compacts is trivial on its intersection with $D(K)$. Extend first over $D(K)$ trivially and then to the idèles of D. This subgroup is open and the circle is divisible, so algebraic extension is continuous. Denote the resulting automorphic character by $\nu$. Put $\xi(x)=\nu(x/x^c)$.

Let $P=\mathrm{AI}_{T/E}\xi$. By [Jacquet–Langlands, *Automorphic Forms on GL(2)*, §12, Proposition 12.1 and the preceding local description, p. 206](https://publications.ias.edu/sites/default/files/automorphic-forms-on-gl2_rpl.pdf#page=212), this is a unitary cusp. Indeed the two exponents over $+$ differ, ruling out norm descent. It is CSD since $\xi^c=\xi^{-1}$. Its parameters are
$$
    P_+=\chi_{12}+\chi_0,\qquad P_-=h^{it}+h^{-it},
        \qquad P_{\mathfrak p}=\alpha+1 ,
$$
where $\alpha$ is nontrivial on units and trivial on the base. For the minus place choose the two embeddings over the fixed E embedding; c exchanges the split factors with complex conjugation, which preserves absolute values. The local representations are tempered everywhere by unitary induction of Weil characters. The parity of P is plus, forced by the two distinct individually positive characters at $+$, using [Mok, Theorems 2.4.2 and 2.4.10, Corollary 2.4.11 and Theorem 2.5.4(a)](https://arxiv.org/pdf/1206.0882#page=28) for localization of the simple CSD seed. A negative form on a single positive multiplicity line is impossible.

For explicit twists use a finite-unramified $\mu$ on E of angular powers $(23,5)$ at $\zeta_{12}\mapsto\zeta_{12},\zeta_{12}^5$. The units are generated by $\zeta_{12},1+\zeta_{12}$ since the latter has norm $2+\sqrt3$ generating the totally positive units and norm-one units are torsion. Both phases are trivial since $23+5\cdot5=48$ is divisible by 24. Minkowski gives class numbers one in E and F (bounds $18/\pi^2,\sqrt{12}/2$). Define the finite value by inverse infinity evaluation on ideal generators. Restriction is $\omega$ by the real signs and class number one.

### 5.2. Actual members in even and odd rank

Use [CZ (2.5), Theorem 2.6, pp. 4778–80](https://ems.press/content/serial-article-files/51452?nt=1#page=10). At an inert finite place the sign required on the scalar is $\omega_v((-1)^{N(N-1)/2}\det V)$; at a real signature $(p,q)$ it is $(-1)^{N(N-1)/2+q}$. They multiply to one. At all finite places except $\mathfrak p$ the forms below are quasi-split with positive sign and admit the trivial packet character, spherical almost everywhere. Split places give GL. At $-$ the forms are quasi-split, so the ordinary tempered packets are nonempty. At $+$ the distinct weights give the compact entry.

**Rank two.** Use $V=\mathrm{diag}(1,\varpi)$, parameter $P\mu$. The sign is now negative by its distinct odd angular powers at $+$. The positive compact list is $(47/2,23/2)$, highest weight $(23,12)$. At $\mathfrak p$ the two distinct good lines give two determinant bits and scalar $(1,1)$; choose a character negative on that scalar. Since there is only one global block, its flip localizes to the scalar everywhere. The sign product is one, giving occurrence with multiplicity one. The split-signature real parameter has nonzero radial exponents $\pm it$.

**Rank three.** Use $V=\mathrm{diag}(1,1,\varpi)$, parameter $P+\mu^2$. The compact list is $(23,12,0)$, highest weight $(22,12,1)$. At $\mathfrak p$, $\mu^2$ is trivial because the unramified $\mu$ has value $-1$ on a common uniformizer. In coordinates for $\alpha,1$ the scalar is $(1,0)$, and the global columns are $(1,1),(0,1)$. On the required negative scalar fibre the second local sign is free. Changing it toggles both global signs. The product of the two global signs is already one by the scalar calculation, so exactly one choice makes both positive. This yields a multiplicity-one member, again with the nonalgebraic minus place.

Consequently even an occurring **generic**, everywhere tempered parameter with a regular algebraic compact component need not have algebraic infinitesimal character at another place. No common real Tate shift removes $\pm it$. The geometric construction in the draft that needs all bare blocks regular cohomological after twist cannot be deduced from one definite place. In contrast global anisotropy, the CZ support formula, and the absence of nontrivial strings under strict compact highest weight all persist.

## 6. Finite checks

The following tests use parity bits in decreasing order. They test the combinatorics, not endoscopy.

~~~python
from itertools import product
from math import comb

for N in range(1,10):
    M=2*(N+1)+1+N%2
    L=M-N
    R=(M+1)//2
    for mask in range(1<<(N-1)):
        cuts=[0]+[j for j in range(1,N) if mask>>(j-1)&1]+[N]
        runs=list(zip(cuts,cuts[1:]))
        for gap,flip in product(cuts,range(2)):
            neg=[(flip+L*(j>=gap))%2 for j in range(N)]
            q0=M-R-sum(neg)
            assert 0<=q0<=L
            total=L*gap+q0+comb(L,2)
            for i,j in runs:
                d=j-i
                b=i+L*(i>=gap)
                assert len(set(neg[i:j]))==1
                bit=d*b+sum(neg[i:j])+comb(d,2)
                assert (bit-sum(t+flip for t in range(i,j)))%2==0
                total+=bit
                for k in range(d):
                    assert (d-1-2*k)+1-M+2*(b+k)==d-M+2*b
            assert total%2==0
assert 4-3*9==-23 and (3*16-2)%23==0 and 4**2%23==16
assert {(1^s,s) for s in range(2)}=={(1,0),(0,1)}
print("passed")
~~~
