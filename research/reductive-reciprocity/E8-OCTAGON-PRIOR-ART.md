# Prior art for the $E_8$ eight-versus-five octagon

## Sceptical referee report

**Verdict.** Almost nothing in A–E is new in kind. The phenomenon that element-conjugate $E_8$ homomorphisms need not be conjugate goes back to Larsen (1996). The mechanism "cyclic decomposition groups make element conjugacy local everywhere" goes back to Blasius (1994). The general framework for this example was already in the December manuscripts: strict classes form a torsor under $H^1(\Omega,T)$, exteriors are cosets of the cyclic kernel, and there are $\ell$-adic companions in the normalizer (XXVI.A §§"The finite list above a torus restriction" and "Cocycles invisible on cyclic subgroups"). Given that framework, B, D and E are immediate corollaries of A together with standard facts.

What survives is one explicit finite computation at the single **noncyclic** place. XXVI.A explicitly leaves this computation open ("Separation leaves open the subdivision by local tuples at places with noncyclic decomposition group", [XXVI.A L10098–10099][A-open]). The octagon resolves it for one Weyl image and shows that the answer depends on the dyadic class of a central spin sign. This is worth a short example. It is not worth a standalone paper.

Scope: this report reviews [the octagon audit][R] at `f7f56de` and [the Galois formulation][G] at `b3057ed`. It follows their links to [the strict-eight note][S] and [the quartic audit §§4–5][Q]. Browsing was available. Sources I could not read are listed in §7. A failed search is recorded as such and is **not** evidence of priority.

## 1. Labels

| Claim | Label | Closest source |
|---|---|---|
| A. Eight twists, $\Omega=C_8\times C_2$, four element-conjugate pairs | **Immediate corollary** of explicit framework. The values $\lvert\Delta\rvert=8$, $\lvert U\rvert=2$ are a routine finite computation; no tabulation located | XXVI.A Lemmas *labels*, *separation*; XXII Lemma *comparisons:noncyclic*; Larsen II §3 |
| B. Exactly two classes per exterior in the reductive Galois category | **Immediate corollary** of A + Chebotarev + the standard graph-closure/alignment argument | XXVI.A Lemmas *align*, *labels*, *separation*; Chenevier–Gan Rem. 1.5; Yu Lemma 2.4 |
| C. Odd $\ell$: 8 versus 5 tuples, fibres $1,1,2,2,2$, three pairs conjugate at every decomposition group | **Related but different.** The mechanism at cyclic places is explicit. The merging at the dyadic noncyclic place (and its dependence on the scalar sign): **no precedent located** | Blasius 1994; XXII Example *indices:nine*; Bayer-Fluckiger–Parimala Prop. 3.2; Borel–Friedman–Morgan §1.2 |
| D. $\ell=2$: raw dyadic inertia separates all eight | **Immediate corollary** of local algebraicity and the global distinctness in A. It does not need C, and it is an artifact of using raw restrictions rather than Weil–Deligne data | XXVI.A Lemma *companions*; BLGGT §5.1 |
| E. Keeping the four signs over 193 costs exactly one odd prime | **Immediate corollary** of Kummer theory with $S$-units and Chebotarev. It is not an instance of a named minimal-ramification theorem | (textbook) |

Automorphic multiplicity claims are treated separately in §6 and are not assessed as part of A–E.

## 2. The three closest prior results

### 2.1 XXVI.A, "The finite list above a torus restriction" (closest)

[XXVI.A][A] at the pinned December commit `a2bbc6f` contains the following:

* Lemma *exceptional:align*, [L10024–10049][A-align]. This is the Weyl-equalizer alignment on a torus, the same step as "finitely many equalizers cover the torus" in [G].
* Lemma *exceptional:labels*, [L10051–10099][A-labels]. It defines $\Delta=H^1(\Omega,T)$ and $U=\ker(\Delta\to\prod_{C\ \rm cyclic}H^1(C,T))$, and states: "The strict classes with restriction conjugate to $b|_{Z_L}$ are indexed without repetition by $b+d$, $d\in\Delta$ … Every bounded Arthur competitor on any of their exteriors occurs on this list … The exterior partition $\mathcal E_b$ consists of unions of cosets of $U$."
* Lemma *exceptional:separation*, [L50849–50871][A-sep]. Using extremal-weight traces, the exteriors are **exactly** the $U$-cosets once finitely many characters are nontrivial on $b(W_L)$. This is the trace argument in [S, §2] and [R, §2].
* Lemma *exceptional:companions*, [L10112–10187][A-comp]. It gives a $p$-adic $r_b:\Gamma_K\to N_D(T)(\mathcal O)$ that agrees with $b_v$ away from $p$ up to torus conjugacy and is locally algebraic above $p$: $r_b(\mathrm{Art}_v u)=\chi_v(u)\Lambda_v(u)$.
* Lemma *exceptional:angular*, [L10304–10352][A-ang]. This is the construction of normalizer parameters by corestricting a CM Hecke character along a cocharacter with prescribed Weyl action, which is exactly the construction in [Q, §4] and [G].
* Section *exceptional:cyclic-kernels*, [L46853–46926][A-cyc]. It studies $U(\Omega)$ for all $\Omega\subset W(E_8)$ and proves that its two-primary part is killed by two.

| Hypothesis / conclusion | XXVI.A | Octagon |
|---|---|---|
| Group | split $E_8$, dual $E_8(\mathbf C)$ | same |
| Parameter | bounded elliptic Weil-type $b$, regular root-integral exponents, connected image closure centralized by $T$ | same shape: $v=(2,4,\dots,256)$ is regular, torus-dense |
| Competitors | bounded Arthur maps, via conditional linear recovery [XXII Lemma 3.1] | continuous $\ell$-adic maps with reductive closure (no Arthur factor, so unconditional) |
| Fibre over the torus restriction | $\Delta$-torsor | $\lvert\Delta\rvert=8$ computed |
| Exterior | union of $U$-cosets; exactly $U$-cosets if separating | $\lvert U\rvert=2$ computed; separating |
| Whole local tuples | **left open at noncyclic places** (L10098) | computed at the one noncyclic (dyadic) place: 8 or 5 |
| $\ell$-adic realization | companions lemma, general $p$ | explicit; $\ell=2$ equals the dyadic residue characteristic |

**Derivation of A and B from it.** Put $b$ equal to the octagon's Weil parameter. By [labels], the strict classes over $b|_{Z_L}$ are $b+\Delta$. A finite cocycle computation gives $\lvert\Delta\rvert=8$ and $\lvert U\rvert=2$ (see §3.A). Torus density on $W_L$ makes every character in Lemma *separation* nontrivial, so the exteriors are exactly the four $U$-cosets, each of size two. This is the Weil/Arthur form of B.

The Galois form follows by the same three steps, with no conditional input because there is no Arthur factor:

1. Chebotarev plus continuity give equality of all invariant functions on $\Gamma_K$.
2. Take the Zariski closure of the joint image over $\Gamma_L$. It is a graph over $T$ because its kernel is unipotent and the closure is reductive.
3. Align by Lemma *align*.

This is what [G, "Exhaustion"] does. Chenevier–Gan [Remark 1.5][CG] and Yu [Lemma 2.4][Yu] record the same graph-closure device.

### 2.2 XXII: an $\mathrm{SO}_8$ example with identical whole tuples, and a bound for $\langle\delta\rangle\times\langle j\rangle$

* **Example *indices:nine*, [XXII L861–953][X-nine].** "For split $\mathrm{SO}_8$ over a suitable number field, exactly two strict indices at one exterior give the same ordinary local tuple." The construction realizes $B=\mathbf F_3^2\rtimes Q_8$ with **cyclic decomposition groups everywhere**. The example then gets multiplicity two conditionally, via Theorem *weights:individual*. This is the manuscripts' own precedent for "conjugate on every decomposition group but not globally", in a classical group. It also anticipates the remark that forgetting the multiplicity of a whole tuple in the list of strict classes changes the count.
* **Lemma *comparisons:noncyclic*, [XXII L145787–145881][X-noncyc].** This lemma covers $\Gamma=\langle\delta\rangle\times\langle j\rangle$ with $j$ acting by inversion on a diagonalizable $A$ whose 2-primary component group is killed by two. It counts the classes in $H^1(\Gamma,A)$ with vanishing cyclic restrictions. For $s=\lvert A^\Gamma\rvert>1$ the count is $<s$. The proof normalizes $b(\delta)=0$ and gives the upper bound $\lvert B/2B\rvert=2^{-d}s$ with $B=A^\delta$ and $d=\dim B$.

| | XXII *comparisons:noncyclic* | Octagon |
|---|---|---|
| Group shape | $\langle\delta\rangle\times\langle j\rangle$, $j$ inverts | $\langle P\rangle\times\langle-1\rangle$: **exactly this shape** |
| Coefficients | diagonalizable $A$, component hypothesis | $A=T$ connected: hypothesis vacuous |
| Output | $\lvert U\rvert<s$; via the proof $\lvert U\rvert\le 2^{-d}s$ | $s=\lvert T^\Omega\rvert=8$, $d=\dim T^P=1$, so the lemma gives $\lvert U\rvert\le4$; actual $\lvert U\rvert=2$ |

Neither XXII result contains the octagon. The first is in another group with all decomposition groups cyclic. The second gives a bound, not the value.

### 2.3 Blasius (1994), as recorded by Anandavardhanan–Matringe

D. Blasius, *On multiplicities for $\mathrm{SL}(n)$*, Israel J. Math. **88** (1994) 237–251, [doi:10.1007/BF02937513][Bla]. I could not access the full text, so what follows uses two secondary sources. The publisher abstract, as returned by search, says the paper "exhibits two cuspidal L-packets (for $F=\mathbf Q$ and $N$ prime) which are locally isomorphic for primes $p$ different from $N$, but which are disjoint at $N$". For details I used Anandavardhanan–Matringe, *Distinction inside L-packets of $\mathrm{SL}(n)$*, [arXiv:2010.05678v2][AM], §9, pp. 27–29 (ANT 17 (2023)):

* Heisenberg representations $I_\chi$ are elementwise $\mathrm{PGL}_n$-conjugate but projectively inequivalent ([Bla94 §1.1], AM Prop. 9.2).
* Choosing $L$ unramified above the primes dividing $\lvert H\rvert$ ([Bla94 Prop. 2.1]) makes the $I_\chi$ locally equivalent at every place (AM Prop. 9.3). The multiplicity then equals the number of strict classes in the fibre (Lapid; Hiraga–Saito).
* AM Remark 15 cites [Bla94 Prop. 2.5] for strictness of $M(L)\le \widetilde M(L)$, i.e. for a fibre that splits at a single place.

The modern cohomological form of the mechanism is in Bayer-Fluckiger–Parimala, *On unramified Brauer groups of torsors over tori*, Doc. Math. **25** (2020), [arXiv:2004.08850v2][BFP]. They define $Ш^2_{\rm cycl}(G,M)=\ker(H^2(G,M)\to\prod_g H^2(\langle g\rangle,M))$ and prove in Prop. 3.2: if all decomposition groups are cyclic, then $Ш^2_{\rm cycl}(G,M)\simeq Ш^2(k,M)$.

| | Blasius | Octagon |
|---|---|---|
| Target | $\mathrm{PGL}_n$ (finite image) | $E_8$, torus-dense image |
| Source of element conjugacy | Heisenberg character theory | cyclic kernel $U\subset H^1(\Omega,T)$ |
| Local everywhere | all decomposition groups made "harmless" | cyclic outside 2; at 2 decided by an explicit $E_8$ computation |
| One-place splitting | Prop. 2.5 (packets disjoint at $N$) | the split/merged dyadic pair, controlled by a spin sign |

The octagon is a new instance of Blasius's mechanism. The new ingredient is at the noncyclic place: there, toral inequivalence can be undone by non-toral $E_8$ conjugation, depending on the scalar lift.

### 2.4 Other sources checked

* **Larsen II**, Quart. J. Math. **47** (1996) 73–85, [doi:10.1093/qmath/47.1.73][L2]. I read the [author preprint][L2pre] (this is the citeseer link in [G], whose title page reads "II"; [G] calls it "Larsen, §3"). §3, pp. 9–11: $E_8$ is unacceptable, using the double cover $\Gamma$ of $M_{10}$ through $\mathrm{Spin}(9)\subset E_8$ ((3.2) and Theorem (3.4)). So element-conjugate but nonconjugate $E_8$ maps have been **explicit since 1996**. The method there is not via torus normalizers.
* **Yu**, *Acceptable compact Lie groups*, Peking Math. J. **5** (2022), [arXiv:1806.06316v6][Yu]. Theorem 1.1 (p. 2) and Prop. 2.2(vii) (pp. 10–11) show $E_8$ unacceptable via the $D_4$ Levi. Lemma 2.3 says centralizers of acceptable groups are acceptable. Lemma 2.4 is the graph closure.
* **Chenevier–Gan**, *Spin(7) is unacceptable*, [arXiv:2303.15897v1][CG] (Peking Math. J. 8 (2025)). Theorem 1.2 (p. 2) characterizes unacceptable pairs $(r,\eta r)$ by a quadratic twist. §8 treats local Weil groups, where type I unacceptable morphisms always exist. Prop. 10.1 (p. 37) is polar decomposition for element ss-conjugacy, and Example 10.3 (p. 39) is a Frobenius-class application for $\mathrm{GSpin}$. This is a related twist-by-quadratic-character phenomenon, but the group and setting differ.
* **Weidner**, [arXiv:1809.03644][W]. Pseudocharacters for classical groups. Via Yu's Example 2.1 it gives the $\mathrm{SU}(4)/\mu$ example. Not close.
* **Song Wang**, [arXiv:0707.0144v2][Wa07], Theorem 6.1 (p. 16): composing a Zariski-dense $\ell$-adic $\rho_1$ with locally conjugate, nonconjugate embeddings gives locally conjugate, nonconjugate Galois representations. Also [J. Algebra 439 (2015)][Wa15], §4.1, Theorem 4.1 (p. 30), which gives an $E_8$ example via $\mathrm{PGL}_3$. Both concern conjugacy "in image" for connected sources. Neither treats decomposition groups.
* **Kret–Shin**, [arXiv:1609.04223v5][KS]. Definition 4.1 ("weakly acceptable", p. 26): the octagon pairs become conjugate on $\Gamma_L$, as that notion predicts. §5 (p. 31) shows Larsen's $\mathrm{Spin}(9)$ pair gives Galois examples *if* the group is realized.
* **Borel–Friedman–Morgan**, [arXiv:math/9907007][BFM], §1.2 (p. 6): in simply connected $G$ every commuting pair lies in a maximal torus, and commuting pairs up to conjugacy are $(T\times T)/W$. This is exactly the reduction used for the dyadic comparison in [R, §4].
* **Kaletha**, *Regular supercuspidal representations*, [arXiv:1602.03144v2][Kal], Definition 5.2.3 and Prop. 5.2.4 (p. 70). For *regular* parameters, $\widehat G$-conjugacy is the same as isomorphism of toral data. The octagon's dyadic parameters (odd $\ell$) have $\dim Z(A,Jz^\delta)=20$, so they are not even discrete. This is exactly the regime where toral data can merge.
* **BLGGT**, *Potential automorphy and change of weight*, [arXiv:1010.2561][BLGGT], §5.1 (pp. 62–63). In weakly or strictly compatible systems, $\ell$-independence at $v$ is imposed only for $\lambda\nmid v$, through $\mathrm{WD}(r_\lambda|_{G_{F_v}})$. At $v\mid\ell$ only de Rham/crystalline conditions and Hodge–Tate weights are imposed.

## 3. Claim by claim

### A. The cohomology, the invisible class and the subgroup

* **Phenomenon.** Element-conjugate, nonconjugate $E_8$ maps: **explicit** (Larsen II §3; Yu).
* **Mechanism.** Twisting by $U=\ker(H^1(\Omega,T)\to\prod_{\rm cyc})$ gives elementwise conjugacy, and the trace argument gives the converse. Both are **explicit** in XXVI.A (*labels*, *separation*). For this exact group shape the bound $\lvert U\rvert\le4$ is explicit in XXII *comparisons:noncyclic*.
* **The same object under classical names.** The exponential sequence $0\to\Lambda\to\Lambda\otimes\mathbf C\to T\to0$ and $H^{\ge1}(\Omega,\Lambda\otimes\mathbf C)=0$ give $H^1(\Omega,T)\simeq H^2(\Omega,\Lambda)$, compatibly with restriction. Hence
  $$U\simeq Ш^2_{\rm cycl}(\Omega,\Lambda)\simeq \mathrm{Br}(S^c)/\mathrm{Br}(K)$$
  for the $K$-torus $S$ with character lattice $\Lambda$ ($E_8$ is unimodular and $\Omega$ acts orthogonally, so $X^*\simeq X_*$). The last isomorphism is Colliot-Thélène–Sansuc, as stated in [BFP Thm. 1.3]. By [BFP Prop. 2.4] (Voskresenskiĭ), $0\to A(S)\to Ш^2_{\rm cycl}(\Omega,\Lambda)^*\to Ш^1(K,S)\to0$.

  Here the dyadic decomposition group is all of $\Omega$, and inflation $H^2(\Omega,\Lambda)\to H^2(K_2,\Lambda)$ is injective because $\mathrm{Hom}(\Gamma_{L_w},\mathbf Z)=0$. Also $Ш^2\subset Ш^2_\omega$ consists of inflated classes ([BFP Lemma 2.2]). Together these give $Ш^2(K,\Lambda)=0$, hence $Ш^1(K,S)=0$ and $A(S)\simeq\mathbf Z/2$. Dually, the invisible class is a weak-approximation defect of order two for the torus $S$, concentrated at 2. This dictionary is my derivation and is not in the notes. It also shows that $S$ is not retract rational.
* **Values.** $\lvert\Delta\rvert=8$ and $\lvert U\rvert=2$. My searches found no table of $Ш^2_{\rm cycl}$ for subgroups of $W(E_8)$ on the $E_8$ lattice. I did not consult the flabby-class and generic-torus literature directly (§7). **No precedent located**; routine. Independently re-verified below.
* **Subgroup.** $P$ has characteristic polynomial $t^8-1$ on the Cartan (a positive 8-cycle, Carter type $A_7$). I did not determine which $W(E_8)$-class this is from Carter's tables, nor the class of the toral $2^3=T^\Omega$ in Griess's tables; both are lookups, not novelty questions.

### B. Exhaustion in the reductive Galois category

This is an immediate corollary, derived in §2.1. The only case-specific inputs are $\lvert U\rvert=2$ and torus density. Torus density holds because the circulant $\sum 2^iX^i$ has no zero at eighth roots of unity, which is routine. The hypothesis "reductive Zariski closure" is exactly what makes the graph argument work, so it cannot be weakened for free. The arithmetic realization (CM corestriction, disjointness of $K_2$ from the cyclotomic completion) is an instance of XXVI.A *angular*/*companions*.

### C. Eight versus five at odd $\ell$

* **Cyclic places.** Chebotarev plus cyclic $D_v$ imply local conjugacy by a single torus element. This is explicit in Blasius, XXII *indices:nine* and [BFP Prop. 3.2].
* **Dyadic place.** The local image is generated by the commuting pair $(Gz^\epsilon,Jz^\delta)$. By [BFM §1.2], conjugacy of commuting pairs in simply connected $E_8$ reduces to $W$-orbits on $T\times T$. The notes do exactly this with explicit reflection words and a $D_4$-ideal obstruction. The outcome is a specific finite computation that I did not find anywhere:
  * exactly one of the four integral pairs stays split, the one with $a=\epsilon$, $b=\epsilon+\delta$;
  * a scalar character that is independent on dyadic inertia forces all four to split.
  
  **No precedent located.**
* **A framing correction.** By the notes' own §5 (take $\epsilon=\delta=0$), the *untwisted* octagon already has five tuples. The twist by $\sqrt{1+4\alpha-8\alpha^2}$ is locally a square at 2 and serves only to keep the nonconstant signs over 193. So the accurate statement is not "a twist turns eight into five". It is: **five by default, and eight after a scalar twist that is independent on dyadic inertia (e.g. $\sqrt\alpha$).** Any write-up should say this.

### D. The coefficient prime

At $\ell=2$ the avatar is locally algebraic at the unique dyadic place (Serre; cf. XXVI.A *companions*, which gives the formula $\chi_v\Lambda_v$ at split places). Its exponents span, so inertia over $L$ has torus-dense image. A conjugator of two restrictions then centralizes $T$, so it lies in $T$. Inertia surjects onto $\Omega$, so the difference is a global coboundary. This is the global distinctness argument of A, run on the local group. It uses neither C nor anything new.

The "change with $\ell$" is by design of the compatible-system formalism: BLGGT §5.1 never compares raw restrictions at $v\mid\ell$. The Weil–Deligne data at 2 keep only the smooth part, i.e. the finite dyadic map seen at odd $\ell$. Under strict compatibility for this CM-type system, the Weil–Deligne tuple count would therefore be five for every $\ell$. I did not re-verify that compatibility statement in detail here. **Immediate corollary; drop it as a headline.**

### E. The four signs over 193

$h_K=1$ and $2$ is inert. So a quadratic extension of $K$ unramified at odd primes is given by a class in $\mathcal O_{K,\{2\}}^\times/\square=\langle-1,\epsilon,2\rangle$. The notes' 15th-power test shows this is $\langle-1,\alpha,2\rangle$, and that $\alpha$ is independent even on dyadic inertia. So the classes that factor at 2 through the cyclotomic quotient are exactly $\langle-1,2\rangle$. Since $193\equiv1\bmod8$, these classes are squares at every prime above 193. Hence zero odd primes cannot preserve the signs $-,+,-,+$. One prime suffices by Chebotarev in a ray class group (Grunwald–Wang has no exception for quadratic characters), and $\beta=1+4\alpha-8\alpha^2$ with norm 2593 is an explicit witness.

This is a textbook $S$-Selmer computation, not the Boston–Markin minimal-ramification problem (which asks for the minimal number of ramified primes realizing a Galois group over $\mathbf Q$). **Immediate corollary.**

## 4. Reproduction

Both scripts in [R, §7] and [S, §7] were re-run and pass (`all checks passed`; rows `[(12,12,16,False),(8,24,24,True),(10,18,18,True),(8,36,36,True)]`; fixed-root counts five 112s and two 128s). The following independent check uses exact integer kernels for $\Lambda^g$ rather than the notes' parity argument. It confirms $\lvert\Delta\rvert=8$ and $\lvert U\rvert=2$.

~~~python
from fractions import Fraction as Fr
from itertools import product
h=Fr(1,2)
B=[[1,-1,0,0,0,0,0,0],[0,1,-1,0,0,0,0,0],[0,0,1,-1,0,0,0,0],[0,0,0,1,-1,0,0,0],
   [0,0,0,0,1,-1,0,0],[0,0,0,0,0,1,-1,0],[0,0,0,0,0,1,1,0],[-h]*8]
def inv(M):
    n=len(M);A=[[Fr(x) for x in r]+[Fr(int(i==j)) for j in range(n)] for i,r in enumerate(M)]
    for c in range(n):
        p=next(r for r in range(c,n) if A[r][c]);A[c],A[p]=A[p],A[c]
        A[c]=[x/A[c][c] for x in A[c]]
        for r in range(n):
            if r!=c and A[r][c]:A[r]=[x-A[r][c]*y for x,y in zip(A[r],A[c])]
    return [r[n:] for r in A]
Bt=[list(c) for c in zip(*B)];Bi=inv(Bt)
coords=lambda v:[sum(Bi[i][j]*v[j] for j in range(8)) for i in range(8)]
vec=lambda c:[sum(Bt[i][k]*c[k] for k in range(8)) for i in range(8)]
P=lambda v:[v[-1]]+v[:-1]
def act(g,v):
    for _ in range(g[0]): v=P(v)
    return [-x for x in v] if g[1] else v
def mat(g):
    cols=[coords(act(g,vec([int(i==k) for i in range(8)]))) for k in range(8)]
    return [[int(cols[k][i]) for k in range(8)] for i in range(8)]
def zker(A):
    n=len(A[0]);A=[r[:] for r in A];U=[[int(i==j) for j in range(n)] for i in range(n)]
    def colop(i,j,a,b,c,d):
        for M in (A,U):
            for r in M: r[i],r[j]=a*r[i]+b*r[j],c*r[i]+d*r[j]
    piv=0
    for row in range(len(A)):
        for j in range(piv+1,n):
            while A[row][j]: colop(piv,j,0,1,1,-(A[row][piv]//A[row][j]))
        if A[row][piv]: piv+=1
        if piv==n: break
    return [[U[i][k] for i in range(n)] for k in range(n) if all(A[r][k]==0 for r in range(len(A)))]
G=[(i,e) for i in range(8) for e in range(2)]
fixed={g:[vec(c) for c in zker([[mat(g)[i][j]-(i==j) for j in range(8)] for i in range(8)])] for g in G}
dot=lambda u,v:sum(a*b for a,b in zip(u,v))
def b(g,x):                       # cocycle with b(-1)=0, b(P)=x
    v=[Fr(0)]*8;w=x[:]
    for _ in range(g[0]): v=[a+c for a,c in zip(v,w)];w=P(w)
    return v
T2=[[x*h for x in vec(list(c))] for c in product(range(2),repeat=8)]
inL=lambda v:all(x.denominator==1 for x in coords(v))
cob=[[a-c for a,c in zip(P(t),t)] for t in T2]
reps=[]
for x in T2:
    if not any(inL([a-c-d for a,c,d in zip(x,y,cb)]) for y in reps for cb in cob): reps.append(x)
U=[x for x in reps if all(all(dot(f,b(g,x)).denominator==1 for f in fixed[g]) for g in G)]
assert (len(reps),len(U))==(8,2)
assert [len(fixed[g]) for g in G]==[8,0,1,1,2,2,1,1,4,4,1,1,2,2,1,1]
~~~

The test "$b(g)\in(1-g)T$ iff $b(g)$ pairs integrally with $\Lambda^g$" uses unimodularity and the fact that $(1-g)T$ is connected.

## 5. What, if anything, is new

**Strongest honest one-sentence contribution.** Over $K=\mathbf Q(\alpha)$, $\alpha^4-\alpha+1=0$, we give an explicit family of eight torus-normalizer Galois parameters for split $E_8$ (Weyl image $C_8\times C_2$). In this family the Frobenius data determine the class only up to $Ш^2_{\rm cycl}(C_8\times C_2,\Lambda_{E_8})=\mathbf Z/2$. At the single noncyclic place, whether the two members of an exterior are locally conjugate is decided by a central spin sign. So the whole-local-tuple fibres are $1,1,2,2,2$ by default and all $1$ after a quadratic twist independent on dyadic inertia. This resolves, for one Weyl image, the noncyclic-place subdivision left open in XXVI.A.

**Proposed title.** *A spin sign at a noncyclic place: locally-everywhere-conjugate $E_8$ parameters with Weyl image $C_8\times C_2$.*

**Recommendation: short example.** Not a standalone paper: A, B, D, E reduce to explicit framework plus routine computation, and the phenomenon and its mechanism are due to Larsen and Blasius. Do not drop it either: the dyadic merging calculation fills a gap that XXVI.A names explicitly, I located no precedent, and the finite certificate is short. A write-up should:

1. credit Larsen II §3, Blasius, XXVI.A *labels*/*separation*/*companions* and XXII *indices:nine*/*comparisons:noncyclic*;
2. state the $Ш^2_{\rm cycl}$ / $\mathrm{Br}_{\rm nr}$ / $A(S)$ dictionary;
3. present "five by default, eight after a twist independent on dyadic inertia";
4. demote the $\ell=2$ column to a remark about raw restrictions versus Weil–Deligne data;
5. present E as a routine Selmer computation.

## 6. Automorphic multiplicity (kept separate)

The pinned-multiplicity statements in [R, §6] and [S, §6] ($m/8$ masses, one copy per strict class, total two per exterior) rest on conditional XXII inputs. This report does not assess them. Precedents for "multiplicity equals the number of strict classes in a local fibre":

* $\mathrm{SL}_n$: Blasius, Lapid, Hiraga–Saito, as in AM §9.1, Theorem 9.1 and Remark 15.
* $\mathrm{SO}(2N)$: Wang [0707.0144, Theorem C], conditional on functoriality and Arthur's multiplicity formula.
* $\mathrm{SO}_8$: XXII Example *indices:nine*, conditional.

For split $E_8$ no unconditional multiplicity formula is available. Any multiplicity claim about the octagon is therefore conditional and should not appear in the title or abstract.

## 7. Sources I could not read or did not check

* Larsen I (Israel J. Math. 88 (1994) 253–277, [doi:10.1007/BF02937514][L1]): behind a paywall, and no preprint was found. Secondary sources (Chenevier–Gan, Yu, Kret–Shin, Panja) do not mention a torus-normalizer or $H^1$ construction there, but **I cannot exclude one**.
* Blasius 1994 and Lapid 1999 (Israel J. Math. 112): full texts inaccessible. I used Anandavardhanan–Matringe §9 and the publisher abstract.
* Colliot-Thélène–Sansuc 1987 and Sansuc 1981: used only as quoted in [BFP].
* Hoshi–Yamasaki flabby-class tables, Cortella–Kunyavskiĭ on generic tori, Carter's $W(E_8)$ class tables, Griess's elementary abelian 2-subgroup tables: not consulted. A rank-eight $Ш^2_{\rm cycl}$ computation for this $\Omega$ might exist there or elsewhere.
* December manuscripts: I searched all 39 `paper.tex` files at `a2bbc6f` for $\zeta_{32}$, the quartic, $C_8\times C_2$ and element conjugacy. None contains the octagon itself. The relevant general results are those cited above from XXII and XXVI.A (plus X, L2229–2310, on acceptability of types $A,C,G_2$).

[R]: https://github.com/jawest/langlands-atg/blob/f7f56de2ff20aa5fae7c7efa1cfd872cc0d98454/research/reductive-reciprocity/FIELD-CUT-STRICT-EIGHT-REFEREE.md
[G]: https://github.com/jawest/langlands-atg/blob/b3057edd573eba18cfc3d3a5f3d3bdc21ffe8f6b/research/reductive-reciprocity/FIELD-CUT-OCTAGON-GALOIS.md
[S]: https://github.com/jawest/langlands-atg/blob/bfe120f5b12220089997e95c09939a1e667b5c98/research/reductive-reciprocity/FIELD-CUT-E8-STRICT-EIGHT.md
[Q]: https://github.com/jawest/langlands-atg/blob/d43490f49e4449d2961d388e381d0b1cef004746/research/reductive-reciprocity/FIELD-CUT-E8-QUARTIC-AUDIT.md#L35-L65
[A]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex
[A-align]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L10024-L10049
[A-labels]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L10051-L10099
[A-open]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L10094-L10099
[A-sep]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L50849-L50871
[A-comp]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L10112-L10187
[A-ang]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L10304-L10352
[A-cyc]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L46853-L46926
[X-nine]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L861-L953
[X-noncyc]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L145787-L145881
[L1]: https://doi.org/10.1007/BF02937514
[L2]: https://doi.org/10.1093/qmath/47.1.73
[L2pre]: https://citeseerx.ist.psu.edu/document?doi=f959c42641c07f83498c45a2b041e57c53c2e7ae&repid=rep1&type=pdf
[Yu]: https://arxiv.org/abs/1806.06316v6
[CG]: https://arxiv.org/abs/2303.15897v1
[W]: https://arxiv.org/abs/1809.03644
[Wa07]: https://arxiv.org/abs/0707.0144v2
[Wa15]: https://arxiv.org/abs/1212.4297
[KS]: https://arxiv.org/abs/1609.04223v5
[BFM]: https://arxiv.org/abs/math/9907007
[BFP]: https://arxiv.org/abs/2004.08850v2
[Bla]: https://doi.org/10.1007/BF02937513
[AM]: https://arxiv.org/abs/2010.05678v2
[Kal]: https://arxiv.org/abs/1602.03144v2
[BLGGT]: https://arxiv.org/abs/1010.2561
