# Reflection signs and ordinary ranks for definite unitary character packets

## An exact finite test and an obstruction in unbounded rank

Let $E/F$ be CM over totally real, $\omega=\omega_{E/F}$, and $G=U(V)$ for a definite Hermitian space of dimension $n$. We treat elliptic parameters consisting of $m$ character doubles and $s$ character singletons, $2m+s=n>0$. All levels are allowed. With the sources specified below, the entire problem at the infinitely many good inert places reduces to **one equation in at most two bits**. There may be infinitely many tensors, infinitely many tensors with identical ordinary ranks, or no tensor at all. Over $\mathbf Q(\sqrt3)$ we construct all-level exclusions for every odd rank at least five and a parity law for the nonempty family.

The explicit reflection and rank theorem uses the distinguished quasi-split **space** at every nonsplit finite place. This covers every definite odd-dimensional group after a global presentation change described below, and all even-dimensional spaces split in their finite inner classes. For the other even-dimensional groups the exact rule has a finite number of local theta tables as inputs. We specify where the fully explicit computation stops.

The results are deductions on the stated endoscopic and theta inputs, including preprints. No December manuscript or higher-rank arithmetic reciprocity conjecture is used. The four project sources at revision 8ba2ef3 are [HIGHER-UNITARY §§1–2](https://github.com/jawest/langlands-atg/blob/8ba2ef3858180390d9e1d788d3ff18d5a86427f1/research/reductive-reciprocity/FIELD-CUT-HIGHER-UNITARY.md), [UNITARY-ARITHMETIC §§2–4, 6](https://github.com/jawest/langlands-atg/blob/8ba2ef3858180390d9e1d788d3ff18d5a86427f1/research/reductive-reciprocity/FIELD-CUT-UNITARY-ARITHMETIC.md), [COMPACT-REFINEMENT §§1–3](https://github.com/jawest/langlands-atg/blob/8ba2ef3858180390d9e1d788d3ff18d5a86427f1/research/reductive-reciprocity/FIELD-CUT-COMPACT-REFINEMENT.md) and [STRING-RANK-REFEREE §§1–4](https://github.com/jawest/langlands-atg/blob/8ba2ef3858180390d9e1d788d3ff18d5a86427f1/research/reductive-reciprocity/FIELD-CUT-STRING-RANK-REFEREE.md).

## 1. Inputs and the right side of the equations

Write $\psi=\boxplus_{i\in I}\chi_i[d_i]$, with $d_i=2$ on $D$ and $1$ on $S$, where $I=D\sqcup S$, $|D|=m$, $|S|=s$. Use distinct pairs, unitary Hecke characters of $E$, stable untwisted base change, and
$$
 \chi_i|_{\mathbf A_F^\times}=\omega^{n-d_i}.
$$
This implies conjugate inversion by the norm identity and gives the required Asai parity. Use coherent Whittaker and splitting data throughout, as in §4. Bits are in $\mathbf F_2$, with sign $(-1)^b$.

At each real $v$ choose a complex orientation and write $\chi_{iv}(z)=(z/|z|)^{2a_{iv}}$. Require $a_{iv}\in(n-d_i)/2+\mathbf Z$ and distinct entries in
$$
 H_v=\coprod_i\{a_{iv}+(d_i-1)/2-j:0\le j<d_i\}.
$$
A failure gives no compact member. Sort decreasingly, subtract $\rho_n(t)=(n+1)/2-t$ for the highest weight and denote by $t_{iv}$ the starting position of the interval (one-based). Write the ordinary tempered compact signs in this presentation as $(-1)^{t-1+c_v}$. In the plus convention $c_v=0$ for positive definite, $1$ for negative definite. A change of even Whittaker class flips the singleton convention. Put
$$
 A_i=\sum_{v\mid\infty}\left(d_i(t_{iv}-1+c_v)+\binom{d_i}{2}\right).
$$
In particular **every double contributes one at each real place**. The singleton position can equally be computed among singletons alone modulo two.

Compute a rectangular matrix of global root signs over $E$
$$
 (-1)^{P_{ij}}=\epsilon(1/2,\chi_i\chi_j^{-1}),\qquad i\in D,\quad j\in S .
$$
Use a global trace additive character and all local factors, including infinity and differents. Inversion leaves this global epsilon unchanged by conjugation, and the functional equation makes it a sign. Define
$$
 b_i=A_i+\begin{cases}
 \sum_{j\in S}P_{ij}&i\in D,\\
 \sum_{k\in D}P_{ki}&i\in S.
 \end{cases}                                                     \tag{1}
$$
Indeed the Arthur exponent on a pair is $\min(d_i,d_j)$. Two doubles have even exponent and two singletons have same parity and root number one by [Chen–Zou (CZ), §5.3, Remark 5.5 and Lemma 5.6, pp. 4793–94](https://ems.press/content/serial-article-files/51452?nt=1#page=25), using [Mok, Theorem 2.5.4](https://arxiv.org/pdf/1206.0882#page=36). Each mixed edge contributes at both ends. Thus the total sum of $b$ equals the sum of the compact scalar bits, a useful check on the pure presentation.

For odd $n$ one can take $a=(-1)^{n(n-1)/2}\det V\in F^\times$ in a global basis and replace the form by $aV$. Its signed determinant is $a^{n+1}$, a norm. Its unitary group is literally unchanged. By local Hermitian classification it is the distinguished space at every nonsplit finite place. Compute **all** signs in this presentation, including the real signatures. This is a new choice of pure data for the same group. We do not identify labels under arbitrary local rescaling. In even dimension rescaling leaves the determinant class unchanged.

## 2. Rule for actual tensors

At split places there is one member. On the chosen component its ordinary standard WD parameter is the sum of $\chi_{iw}|\cdot|_w^{(d_i-1)/2-j}$ with zero monodromy. Use the contragredient on the other component.

At a nonsplit finite place in the distinguished space partition $I$ into classes $C$ of equal local character and equal length. Local characters of different lengths have different restrictions to $F_v^\times$. Let $M_v$ have rows $\mathbf1_C^t$ and $z_v=M_v\mathbf1$. Choose one reflection bit $u_{vC}$ per class. Each bit denotes the value on a single orthogonal reflection in the Arthur multiplicity space, before the scalar quotient.

**Theorem.** In the distinguished finite presentation the complete list of occurring tensors is obtained once each by solving
$$
 z_v^t u_v=0,\qquad \sum_{v\ {\rm finite,\ nonsplit}}M_v^t u_v=b,
 \qquad u_v=0\ \text{almost everywhere}.                          \tag{2}
$$
The compact type is as in §1. At a double class of size $k$ and character $\lambda$ the ordinary contribution is
$$
 (k-u_{vC})(\lambda\nu^{1/2}\oplus\lambda\nu^{-1/2})
 \ \oplus\ u_{vC}(\lambda\boxtimes S_{2,\mathrm{Del}}),
 \qquad \nu=|\cdot|_{E_w}.                                          \tag{3}
$$
Here use the bit as an integer. Its rank equals the bit, even for arbitrarily large $k$. A singleton class contributes $k$ copies of its character with zero rank. For ordinary enhancements, the surviving double has sign $(-1)^k$, the singleton reflection has sign $(-1)^{u_{vC}}$, and the unjoined pairs have no bit. In particular the input in (2) is the **Arthur** label. A joined even class has positive ordinary sign.

Distinct global indices in one class all give the **same** local reflection under localization. Only their sum gives the factor $k\bmod2$ for the scalar. For instance two colliding doubles with no singletons admit a rank-one choice with column $(1,1)$, not zero. Two distinct local doubles of size one instead admit only simultaneous switches, giving rank two or zero.

### Proof of the assembly

The localization of a global flip acts by one minus sign on its own coordinate inside the multiplicity space. Taking determinants gives exactly $M_v$, with local scalar $z_v$. The distinguished packet has one entry per character killing this scalar by the tempered parametrization transported by positive Aubert duality with its correction. The precise inputs are in §4. The compact label product contributes $A$ and the epsilon character contributes the other part of (1). CZ Theorem 7.7 applies because global Witt index is zero and every cuspidal degree in a nontrivial string is one, strictly greater than zero as required by Assumption 7.2. There are no repetitions locally under these inputs. The global multiplicity is therefore one for a solution and zero otherwise. Anisotropy makes these tensors cuspidal in the constant-term sense.

For clarity about the rank computation, the tempered parameter before duality moves all Arthur doubles to Deligne doubles. Equality of evaluated semisimple support under Aubert duality permits only joins of the two extreme exponents of the same character. If $r$ join, the order of the negative $\lambda\nu^{-1/2}$ Jacquet derivative is $k-r$. The negative Langlands embedding gives the lower bound. In the geometric lemma each negative first line must come from an outer negative copy, since reflection changes its sign and the tempered residual has no such first line. Iterating gives the upper bound. Opposite Jacquet compatibility changes this into the positive order on the tempered side. The double reflection is unchanged under the Aubert label correction, and the positive order is $k$ or $k-1$ according as that bit is zero or one. This proves (3). For the enhancement refinement we use STRING-RANK-REFEREE §4, including the exceptional even case where the last positive step leaves a non-tempered quotient. No enhancement refinement is needed for (2).

## 3. Elimination of all auxiliary primes

Choose a finite set $B$ of nonsplit finite places containing ramification of the extension, characters and auxiliary data, exceptional pure forms, and any prescribed finite local tests. At all remaining inert places the unique possible unramified character of each present length is determined by the value $(-1)^{n-d}$ on the common uniformizer. Thus every such place has the same space
$$
 T=\{(x,y):mx+sy=0\},\qquad
 J(x,y)=x\mathbf1_D+y\mathbf1_S,                                   \tag{4}
$$
where an absent coordinate is deleted. Here $x$ is the double rank. The reference spherical entry is zero for compatible unramified data. Every vector in $T$ is available at any one remaining prime. Infinitely many exist by Chebotarev.

**Finite test.** Enumerate the permitted local choices in $B$ or impose their linear conditions. Accept exactly if some residual
$$
 b+\sum_{v\in B}M_v^t u_v
$$
lies in $J(T)$. Necessity follows by adding the remaining choices. Sufficiency follows by putting the entire discrepancy at one fresh inert place and taking the reference choices elsewhere. The test uses equality within each nonempty length class of the residual and one parity equation. In particular an inequality between two coordinates of the same length cannot be repaired at good primes. For unconstrained binary variables it is enough to compare the ranks of the coefficient and augmented matrices over $\mathbf F_2$.

For prescribed ordinary ranks, reject any class rank outside $\{0,1\}$ and fix the corresponding double bits. If all remaining ranks must vanish use $T_0=T\cap\{x=0\}$, with the evident convention for absent doubles. If only finitely many ranks are specified include them in $B$ and use $T$. A complete rank prescription with infinitely many nonzero places is impossible. For an aggregate local rank enumerate the double vectors of that Hamming weight. For a fixed finite support bound and linear constraints the number of solutions is zero or $2^{\#\mathrm{variables}-\mathrm{rank}}$, counting tensors, not fixed vectors.

When both lengths are present the following table gives all good choices.

| $m\bmod2$ | $s\bmod2$ | $T$ | possible nonzero rank |
|---|---|---|---|
| 0 | 0 | all four pairs | 1 |
| 0 | 1 | $(x,0)$ | 1 |
| 1 | 0 | $(0,y)$ | none |
| 1 | 1 | $(x,x)$ | 1 |

For one present length its bit is free exactly when its multiplicity is even. With free auxiliary places and $T\ne0$, every nonempty solution set is countably infinite by adding the same nonzero choice at pairs of fresh places. With all ordinary ranks fixed the same conclusion holds precisely when $T_0\ne0$ and a solution exists. Otherwise the remaining count is finite. This separates three phenomena, namely nonemptiness, variation of monodromy and variation of members invisible to standard WD.

**Other pure spaces.** At the finitely many exceptional nonsplit places use the actual CZ theta multiset. For each retained entry pull back its label to $I$ and insert this vector in place of $M_v^t u_v$. Filter the table by the ordinary LLC of the actual representation when ranks are prescribed. Count with repetitions. The rest of the proof is unchanged. This gives an exact finite reduction relative to those tables. It gives no independent algorithm for inner local lifts or their ordinary ranks. Imposing the distinguished scalar equation there would be unjustified.

## 4. Dependency ledger

1. **Global and split.** Use [CZ, Theorem 2.1](https://ems.press/content/serial-article-files/51452?nt=1#page=9), [§5.3](https://ems.press/content/serial-article-files/51452?nt=1#page=24), [Assumption 7.2](https://ems.press/content/serial-article-files/51452?nt=1#page=51) and [Theorem 7.7, Remark 7.8](https://ems.press/content/serial-article-files/51452?nt=1#page=55) with their quasi-split dependencies. The local objects here are theta packets. For split comparison use CZ Remark 6.4(2) and [Mínguez, Theorem 1(2), Corollary 6.3](https://arxiv.org/pdf/0709.4384#page=3) with opposite GL orientation.
2. **Compact.** In [CZ §§3.1–3.5](https://ems.press/content/serial-article-files/51452?nt=1#page=13) use $r>n$, upper dimension $M=2r+1$ for even $n$ and $2r+2$ for odd $n$. The upper parameter is $(\psi\chi_W^{-1}\chi_V)\oplus\chi_V[M-n]$ with restrictions $\omega^M,\omega^n$ for $\chi_W,\chi_V$. Use a high power of parity $M$ of a unitary extension of $\omega$ for $\chi_W$ to separate all old intervals from the new one at every real place. Such an extension exists by character extension from the closed base idèle class subgroup, and the angular integers of the extension are odd. The common upper interval cancels in the infinitesimal-character comparison. For sufficiency refine to singletons and use [CZ Theorems 6.2–3](https://ems.press/content/serial-article-files/51452?nt=1#page=28) for the tempered refinement. The upper singleton signs alternate inside each old interval by the compact labels [Atobe, Theorem A.4](https://arxiv.org/pdf/1610.07794#page=45). Thus the signatures lie on one side within each interval by [Mœglin–Renard (1.3)–(1.4), Theorem 1.1](https://arxiv.org/pdf/1804.06121#page=4). Merge by compact induction in stages. For center $a$, length $d$, preceding size $b'$ upstairs the inducing exponent is $a+(d-M)/2+b'$ as corrected in [Ichino §5.3.2, p. 14](https://arxiv.org/pdf/2002.09148#page=14). The upper sign exponent $db'+q+\binom d2$ with $q$ negative positions is the sum of the refined ones. This gives §1 and local uniqueness by good range and Howe duality. No real-place general theta comparison is assumed.
3. **Finite comparison.** Use the preprint [Chen–Zou, Theorem 2.8(2), p. 13](https://arxiv.org/pdf/2104.12354#page=13) on $V^+$, with bounded Weil image since the characters are unitary. It identifies theta and quasi-split Arthur packets **with labels**. CZ Remark 7.8 points to this separate work. For reference entries see [Mok, Theorem 2.5.1(a)](https://arxiv.org/pdf/1206.0882#page=32) and CZ §5.3. Outside the unramified normalizations one can enlarge $B$. At an unramified parameter the zero label is still a legitimate choice even when no hyperspecial choice is specified.
4. **Ordinary comparison.** Use compatible quasi-split tempered LLC, induction and Langlands classification [Chen–Zou, Theorems 2.5.1 and 2.5.3](https://arxiv.org/pdf/2008.01771#page=6) and the tempered endoscopic relations in [AGIKMS, Hypothesis 5.1.1 and Theorem 5.4.1](https://arxiv.org/pdf/2410.13504#page=97), identifying the co-tempered packet via the same normalized endoscopic identities. [Corollary 4.4.5](https://arxiv.org/pdf/2410.13504#page=91) gives correction one on doubles and $-(-1)^k$ on singletons. Use [Appendix C, Theorems C.4.3–4](https://arxiv.org/pdf/2410.13504#page=174), [Aubert, Théorème 1.7](https://doi.org/10.1090/S0002-9947-1995-1285969-0) and [Dat–Helm–Kurinczuk–Moss, Proposition 7.9](https://webusers.imj-prg.fr/~jean-francois.dat/recherche/publis/conjecture.pdf#page=35) as in STRING-RANK-REFEREE. We retain those hypotheses also for dyadic places. Neither the global theta formula alone nor unramified Satake matching supplies (3).
5. **Arithmetic.** For geometric Frobenius and $e=\epsilon_\ell$ corresponding to $h=|\cdot|_{\mathbf A_E}$, take $B_i$ the class-field avatar of the algebraic $\chi_i h^{(d_i-n)/2}$. The standard semisimple restriction in $C$-coordinates is $\bigoplus_{i,j}B_i e^{-j}$ for $0\le j<d_i$. The top exponents are integral by §1 and conjugate duality pairs opposite entries with multiplier $e^{1-n}$. This permits a symmetric graded pairing and cyclotomic $C$-section as in UNITARY-ARITHMETIC §3. Conversely for a sum of geometric lines, use rank-one reciprocity ([Patrikis, Theorem 2.3.13](https://people.math.osu.edu/patrikis.1/variationsrevision.pdf#page=37)), remove $h^{(1-n)/2}$ and group identical unitary parts. Require only shifts zero or paired $\pm1/2$, equal counts in each pair, distinct resulting blocks and the restriction and compact tests. This recovers the input uniquely. The section up to geometric conjugacy does not choose the bits. In particular its semisimplified global representation has zero monodromy on these lines, while individual selected ordinary parameters may have (3).

## 5. A family with an all-level obstruction

Take $F=\mathbf Q(\sqrt3)$, $E=\mathbf Q(\zeta_{12})=F(i)$ and $V=I_{2m+1}$, $m\ge1$. The discriminant $12^2$ of $E$ gives no finite relative ramification, and the signed determinant $(-1)^m$ is a norm at every finite place. Fix embeddings sending $\zeta_{12}$ to itself and its fifth power. Use one singleton $1$ and $m$ doubles. For $j=1,\ldots,m$ independently choose one of the angular integer pairs
$$
 U_j=(19+24j,1+24j),\qquad V_j=(-5-24j,1+24j).
$$
These are **twice** the centers. Both give everywhere finite-unramified characters restricting to $\omega$. Indeed the Minkowski bounds $18/\pi^2$ and $\sqrt{12}/2$ give class number one for $E,F$. Units of $E$ are generated by $\zeta_{12},1+\zeta_{12}$ since the latter has relative norm $2+\sqrt3$, generating the totally positive units of $F$, and the norm kernel consists of roots of unity. The two angles of $1+\zeta_{12}$ are $\pi/12,5\pi/12$, those of $\zeta_{12}$ twice these. Each pair $(a,b')$ satisfies $a+5b'\equiv0\bmod24$. Define the ideal value by inverse infinity value on a generator. Restriction has the same real signs and finite unramifiedness as $\omega$, hence equals it by class number one. At either embedding the expanded double pairs are disjoint from zero and each other by their spacing. Both compact double signs cancel globally, and the singleton is in odd position at both places with positive compact convention.

**Root number calculation.** Use the rational trace additive character. At complex places the contribution is $i^{|a|+|b'|}$ up to simultaneous inversion of $i$, which gives the same result since the sum is even. At finite places the smooth character is unramified but the additive conductor involves the different. Its product contributes the value on
$\mathfrak d_{E/\mathbf Q}=(2\sqrt3)\mathcal O_E$ or its inverse. This is **minus one** by the opposite real signs of $2\sqrt3$ and the odd angular integers. These are the rank-one local functional equations of [Tate's thesis as calculated by Poonen, Theorem 4.18 and Lemma 4.20, cases 2–3](https://math.mit.edu/~poonen/786/notes.pdf#page=21). Equivalently at a finite place rescale a conductor-zero character by a generator of the local different in the epsilon scaling rule. At a complex place the Fourier transform of a Gaussian times a harmonic monomial of degree $|a|$ contributes the indicated phase. Using a conductor-zero character independently at every finite place without adjusting infinity would reverse the answer.

Thus $U_j$ has mixed root number $-1$ ($20+48j$ total absolute degree) and $V_j$ has $+1$ ($6+48j$). At every inert place there is exactly one double class and one singleton class, with $y=mx$. The same reflection vector is available even at inert primes above 2 and 3 on the local inputs. No split place supplies any column. Equation (2) becomes
$$
 \sum_v x_v=\mathbf1_{\{\text{choice at }j\text{ is }U_j\}}
 \quad\text{for every }j,\qquad
 \sum_v y_v=\#\{j:U_j\text{ chosen}\}\pmod2 .
$$
The second equality follows from the first. Consequently:

* Any mixture is excluded at **every level**. No number of auxiliary switches can resolve it.
* With all $U_j$, precisely the finite odd subsets of inert places occur as rank-one supports.
* With all $V_j$, precisely the finite even subsets occur, including the empty subset.

Every admitted support determines a unique tensor of multiplicity one. At a switch exactly one copy joins among $m$. For $m$ even its ordinary double sign is positive despite its negative Arthur sign. For instance in rank five $U_1,V_2$ give incompatible double bits, while $U_1,U_2$ admit a switch just above 2. Indeed 2 ramifies in $F$ and $\mathbf Q_2(\sqrt3)$ does not contain $i$ since the rational square classes of $3$ and $-1$ differ ($-3\equiv5\bmod8$ in $\mathbf Q_2$). The relative quadratic place is unramified inert. These are assertions about tensors over all levels. They give no equality of dimensions at a fixed compact open.

## 6. Reproduction

The following checks enumerate all auxiliary choices on three primes for small sizes, verify the count per residual and check the two character sequences. They do not test the endoscopic inputs.

~~~python
from itertools import product
for m,s in product(range(7),repeat=2):
    if not m+s:
        continue
    T=[(x,y) for x,y in product(range(2),repeat=2)
       if (m or not x) and (s or not y) and (m*x+s*y)%2==0]
    def J(x,y):
        return (x,)*m+(y,)*s
    counts={}
    for a,b,c in product(T,repeat=3):
        z=tuple(i^j^k for i,j,k in zip(J(*a),J(*b),J(*c)))
        counts[z]=counts.get(z,0)+1
    assert set(counts)=={J(*u) for u in T}
    assert set(counts.values())=={len(T)**2}
for j in range(1,51):
    for a,b,bit in [(19+24*j,1+24*j,1),(-5-24*j,1+24*j,0)]:
        assert (a+5*b)%24==0
        assert (1+(abs(a)+abs(b))//2)%2==bit
for m in range(1,11):
    admitted=[]
    for bits in product(range(2),repeat=m):
        if any(all(z==x for z in bits) and sum(bits)%2==m*x%2
               for x in range(2)):
            admitted.append(bits)
    assert admitted==[(0,)*m,(1,)*m]
print("finite reduction, root signs and family checks passed")
~~~
