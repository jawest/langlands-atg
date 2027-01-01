# Independent review of the five-place rank-one test

**Verdict — accept the numerical conclusion, with proof clarifications below.** For the neutral marking, fixed rational Whittaker datum and trivial central character, the classical calculation gives actual cuspidal multiplicity. Each of the named tensors also has that same actual discrete multiplicity by the local argument at 3 below. The separate calculation with XXI and XXII is conditional. This tests those statements on this family and does not establish them.

I used [FIVE-PLACES, lines 3–52](https://github.com/jawest/langlands-atg/blob/12f0b1cfbbf33ca179f8c56c362673e3d758e8ff/research/reductive-reciprocity/CENTRAL-TWIST-FIVE-PLACES.md#L3-L52), [TWO-COPIES, 17–76](https://github.com/jawest/langlands-atg/blob/12f0b1cfbbf33ca179f8c56c362673e3d758e8ff/research/reductive-reciprocity/CENTRAL-TWIST-TWO-COPIES.md#L17-L76), [CLASSICAL, 7–76](https://github.com/jawest/langlands-atg/blob/12f0b1cfbbf33ca179f8c56c362673e3d758e8ff/research/reductive-reciprocity/CENTRAL-TWIST-CLASSICAL.md#L7-L76) and [STABILIZERS, 9–57](https://github.com/jawest/langlands-atg/blob/12f0b1cfbbf33ca179f8c56c362673e3d758e8ff/research/reductive-reciprocity/CENTRAL-TWIST-STABILIZERS.md#L9-L57) at 12f0b1cfbbf33ca179f8c56c362673e3d758e8ff. The last two notes use other fields. In particular their four-component projector and their nonzero locally trivial kernel must both be recalculated.

| $c$ | only 2 | only 41 | 2 and 3 | positive masks / 32 | copies summed | only 7 |
|---|---:|---:|---:|---:|---:|---|
| 1 | 0 | 1 | 1 | 16 | 16 | 1 |
| 73 | 0 | 2 | 2 | 16 | 32 | undefined |

## I. Automorphic calculation without December inputs

### 1. Group and images — pass

Put $L=\mathbf Q(\sqrt2)$, $E=L(\sqrt3)$, $E'_c=L(\sqrt{3c})$. For their norm-one tori $U$ of $L$ and $T$ of $E$, take $T'=\{(t,u)\in T\times U:N_{E/L}t=u^2\}$ and divide $\mathrm{SL}_2\times T'$ by the simultaneous signs $(-I,(1,-1))$ to obtain $G$. The pair-product map $T\to U$ has connected kernel over a splitting field, so its pullback $T'$ is a torus. It is anisotropic over $\mathbf Q$ by isogeny to $T$. Write $P=\mathrm{PGL}_2$, $\Gamma=P(\mathbf Q)$, $H_v$ for the image in $P_v$ and $H=\prod' H_v$.

For $k=\mathbf Q$ or a completion, a determinant class $d$ lifts precisely when its square-root obstruction dies under $\mu_2\to T'$. Indeed the extension of $P$ is the pushout of the special linear cover. Exactness for $T'\to T$ requires $d$ to be the boundary of some $t$. Write $N_{E/L}t=w/\bar w$ by Hilbert 90 in the étale algebra $L_k$. Its square root in $U$ over the separable closure is $w/\sqrt{Nw}$, so the boundary is $Nw$ modulo squares. Rescale $w$ over $k$. Since $w/\bar w=w^2/d$ and squares are relative norms, the exact tests are

$$
d\in N_{L_k/k} L_k^\times,\qquad (d,3)_{L_k}=0
$$

in additive Brauer notation, componentwise. A preimage of the ratio automatically has absolute norm one. For nonsplit $L_k$ locally the second symbol is restriction of a 2-torsion class and the local invariant doubles, hence vanishes. For split $L_k$ it gives the ordinary 3-test. At 2, valuation distinguishes 2 from the nonsquare unit 3 modulo 8. At 3, valuation distinguishes 3 from the nonsquare unit 2. Thus both places have full Klein decomposition but only the 2-character cuts out $H_v$.

**Minimal check against imposing both base-field tests.** Take $d=2$ at either place. It is the norm of $2+\sqrt2$, but the multiplicative Hilbert symbol $(2,3)_v=-1$ at both (dyadic unit formula and nonsquare residue at 3). Conversely $d=3$ fails the first test at both. Thus even here the index is exactly two.

For rational $d$ passing everywhere, apply Hasse–Minkowski to the quadratic norm equation for $L/\mathbf Q$, then to that for $E/L$ with right side $d$ at **all** places of $L$. In the homogenized equations a nonzero solution has nonzero homogenizing coordinate since the global extensions are fields. These two solutions produce the required ratio. Hence the rational image is $\Gamma\cap H$. For adèles spread out the map with smooth connected torus kernel outside finitely many primes. Integral fibres have residue points by Lang's theorem and integral points by smooth lifting. Thus the adelic image is $H$, open and normal.

### 2. Components and cusp forms — pass

Let $X=\{1,\chi_2,\chi_3,\chi_6\}$, with $\chi_d$ the quadratic idèle class character of $d$. Determinants give all local square classes and all idèle classes modulo squares before quotient by principal determinants. Every character killing $\Gamma H$ kills norms of idèles from $E$ by the local tests, hence belongs to $X$ by Artin reciprocity. Away from 2 and 3 decomposition is cyclic, so all restrictions from $X$ kill $H_v$. At 2 and 3 only $\langle\chi_2\rangle$ survives. Therefore $Y=(P(\mathbf A)/\Gamma H)^\wedge=\{1,\chi_2\}$. The quotient is discrete abelian of exponent two, so these characters separate it.

The centre $T'$ has compact adelic quotient. Removing its action identifies the trivial-central-character space with functions on $(\Gamma\cap H)\backslash H$ up to Haar normalization. This identifies with the clopen identity fibre in $\Gamma\backslash P(\mathbf A)$. Extension by zero respects the cusp condition. For a constant term at $g$ outside $\Gamma H$, every $ng$ stays outside. For $g=\gamma h$, change variables to $\gamma^{-1}N\gamma$ including its rational lattice. This unipotent is conjugate to $N$ by the image of $\mathrm{SL}_2(\mathbf Q)\subseteq H$ by transitivity on rational lines. Root groups lift isomorphically. The reverse restriction is immediate. Thus on ambient cusps the required projector is $(1+M_{\chi_2})/2$, with $M$ multiplication via determinant. Multiplication by $\chi_3$ need not even commute with $H$, as the local determinant 2 shows.

### 3. Ambient cusp and normalization — pass with a citation repair

The two lift generators square to $-1$ and anticommute. Multiplying ordered lifts gives obstruction $(2,2)+(2,3c)+(3c,3c)=(-2,3c)$. Here $2$ is a sum of two squares and $3,73$ are norms $1^2+2u^2$ for $u=1,6$. The obstruction vanishes and no proper subgroup of $Q_8$ maps onto the Klein quotient. Fix any lift $q_c$ in the faithful determinant-one representation. Over $L$ it splits as $\theta\oplus\theta^{-1}$ for an order-four Hecke character, interchanged by conjugation. The **quadratic induction field** can therefore be taken to be $L$ in both cases. The varying Klein field records the projective kernel.

Use [Henniart, §§1.9–1.14, Theorems 2–5](https://numdam.org/item/10.24033/bsmf.2622.pdf#page=6). The orbit has length two, so the cuspidal descent of Theorem 2 is fixed by the quadratic twist by Theorem 1 (its base change has two constituents), and Theorem 3 identifies the induction. For finite nonsplit places use Theorem 5 **and §1.12** with Weil induction from $W_{L_w}$ to $W_{\mathbf Q_v}$. In particular 2 and 3 have full $Q_8$ image and irreducible local parameter, hence supercuspidal $\mathrm{GL}_2$ type. For split places including infinity use Theorems 3(i) and 4 at either sheet, where base change is identity. Theorem 5 alone is finite-place only. At infinity complex conjugation is central, possibly $-I$. These are unitary normalized parameters, determinant one, zero monodromy, without an extra norm power. This gives the cusp $\Pi$ on $P$. No assumption of an unramified central lift at a specified odd prime is needed.

### 4. Restriction and exhaustion — pass

For index two, induction back of a restriction is the original plus its quotient twist. By reciprocity the restriction endomorphism algebra has dimension one or two, so unitary restriction is irreducible or a multiplicity-free pair respectively. In the latter case the outside coset exchanges the two by irreducibility. Whittaker uniqueness singles out one, spherical almost everywhere by the normalized unramified Whittaker function at identity. Expanding finite tensors gives the Hilbert sum over finite changes, each once. The local groups contain the full root group.

Write $W=\{1,\chi_2,\chi_{3c},\chi_{6c}\}$. Quaternion commutators realize all of $W$ as self-twists. Conversely a global self-twist is quadratic by central characters and must be trivial at good primes splitting in $E'_c$ since the trace there is $\pm2$. Chebotarev in the compositum with its quadratic field gives membership in $W$.

If another ambient cusp $\Pi'$ shares the tensor, at each place it differs by a quotient twist from the local image of $X$ by the same induction calculation. For a common finite omission set containing all bad places and infinity, permuting the four local factors separately gives

$$
\prod_{\chi\in X}L^S(s,\Pi'\times(\Pi^\vee\otimes\chi))
=\prod_{\chi\in X}\prod_{\nu\in W}L^S(s,\chi\nu).
$$

Indeed $\operatorname{End}(q_c)$ is the direct sum of $W$. The right side has pole order $|X\cap W|$ by ordinary Dirichlet nonvanishing. This bypasses any need for an extra general Rankin–Selberg nonvanishing hypothesis here. On the left a pole requires $\Pi'\simeq\Pi\otimes\chi$ for some single $\chi$ by the cuspidal pole criterion ([Ramakrishnan §4.2, p. 94 immediately before (Fac)](https://arxiv.org/pdf/math/0007203#page=50)). Removing bad factors cannot create that pole, since reciprocal local factors are polynomials and reciprocal gamma factors entire. For the broader argument in TWO-COPIES line 52 see also [Brumley, Theorem 5](https://arxiv.org/pdf/math/0306052#page=2). The local permutations need not agree globally.

Every such twist works. At cyclic places it is trivial on $H_v$, and at 2 and 3, 73 is square so all of $X_v$ consists of self-twists. Unramified twists preserve the spherical reference almost everywhere. Thus by ambient multiplicity one the lines in the multiplicity space are exactly $X/J$ for $J=X\cap W$. For $c=1$ there is one line. For $73$ there are two, represented by $1,\chi_3$. Since $Y\subseteq J$ each is its **own orbit**. Even locally equivalent restrictions from globally distinct cusps give orthogonal ambient subspaces.

### 5. Signs and discrete comparison — pass after making the bridge explicit

On each ambient cusp separately the global Whittaker functional at identity is nonzero by Fourier expansion and rational diagonal translation. It is invariant under $M_{\chi_2}$ and vanishes on a tensor with any nongeneric factor. Work on smooth factorizable vectors and decompose the finitely many exceptional factors before evaluating. Therefore the scalar on **each** reference multiplicity line is $+1$. Translation by the other coset at $v$ multiplies it by $\chi_{2,v}(\det t_v)$ by commuting multiplication past right translation. This does not assert a global Whittaker period on each projected copy.

At 2, 3, 5, 11 the unique quotient character is $\chi_{2,v}$, nontrivial and a self-twist. At 41, 2 and 73 are squares and 3 nonsquare, so the quotient character is $\chi_{3,v}=\chi_{3c,v}$ locally, again a self-twist. The five signs are consequently $-,-,-,-,+$. The multiplicity is the number of lines times the even-parity indicator on the first four.

**Residual check.** Comparing a cusp count with a discrete formula requires excluding residual copies. At 3 the ambient supercuspidal has zero unipotent coinvariants. Restriction has the very same unipotent group, so each summand and its pullback to $G$ also have zero coinvariants. On any discrete automorphic realization the constant term evaluated at identity is invariant by right $N(\mathbf Q_3)$ and hence zero on smooth tensors. Apply this to every translate and use rational conjugacy of Borels. All such discrete copies are cuspidal. This argument applies even to the masks excluded by the projector.

## II. Arithmetic calculation under the stated hypotheses

Line references below are to the pinned XXI and XXII TeX files at a2bbc6fd79ca59f967fa6599169d1e688ca75185. I checked the statements used here, without auditing their foundational proofs.

### 6. Local dictionary — conditional pass

Let $B=\operatorname{Gal}(E/\mathbf Q)$ with bits in order 2, 3. The cocharacters of $T$ are sum-zero integral vectors on $B$. Lifting through $T'$ requires even sum over $x_1=1$. The simultaneous half-step in the quotient defining $G$ makes this parity equal the derived weight modulo two. Thus with $C=(\mathbf C^\times)^B/\mathbf C^\times$ and $z=[(-1)^{x_1}]$ the dual is $D=(\mathrm{SL}_2\times C)/\langle(-I,z)\rangle$, pinned action by translation on $C$. The dual of $G\to P$ is the derived inclusion.

Use [Fargues–Scholze IX.7.4](https://arxiv.org/pdf/2102.13459#page=338) and [IX.6.1](https://arxiv.org/pdf/2102.13459#page=330) with [XXI 47715–47761](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXI/paper.tex#L47715-L47761). Both $\mathrm{GL}_2\to P$ and $G\to P$ identify adjoint groups. First recover the $\mathrm{SL}_2$ map from its linear inclusion by rescaling one conjugator to determinant one. Then compose into $D$. This gives the semisimple Weil parameter for each constituent, including the wild case. Finite image on the Lie algebra precludes a nonzero vector transforming by the norm, so the only possible monodromy is zero. At infinity use the full-map statement and the split calculation above. The identity insertion in [XXI 54044–54060](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXI/paper.tex#L54044-L54060) alone only compares sums.

By [XXI 49660–49666](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXI/paper.tex#L49660-L49666), [49771–49787](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXI/paper.tex#L49771-L49787) and [XXII 1217–1243](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L1217-L1243), [4233–4245](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L4233-L4245), the neutral generic line has trivial label, neutral labels kill the fixed centre and external labels are duals. The following computation shows there is just one other label at each test place.

### 7. Cohomology and local centralizers — pass

For a subgroup $U\subset B$ the coordinate torus is a product of coinduced modules for $U$. The constant-function sequence and Shapiro give $H^1(U,C)=H^2(U,\mathbf C^\times)$. For cyclic $U$ this vanishes by divisibility. For $B$ the alternating commutator determines the class (abelian extensions split by divisibility), giving order two. For $z^{\ell(g)}$ with additive bits the connecting cocycle is $(-1)^{g_1\ell(h)}$ by translation of representatives. Thus the first bit dies and the second generates. Inflation is injective since a coboundary already descends through the action.

Projection of the exact local centralizer to $\mathrm{PGL}_2$ has kernel $C^{W_v}$. A projective centralizer element lifts precisely if its commutator sign mapped through $z$ is a coboundary. At 2 and 3 the projective image is Klein four. Its centralizer is itself (diagonal sign changes of the three distinct adjoint axes in $\mathrm{SO}_3$). The perfect quaternion pairing gives all four characters. Only $1,\chi_{2,v}$ pass, giving two components after quotient. At 5, 11, 41 the image is an involution. Its centralizer normalizes the axis torus, and inversion anticommutes with an order-four lift. This sign factors through the local cyclic action on $C$ and dies there. Both components survive. Thus the second constituent at each place carries the sign, unchanged by dualizing.

### 8. Full fibre — conditional pass, with an exterior check

Use [XXII 552–606](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L552-L606), [619–661](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L619-L661), [791–819](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L791-L819). For a locally trivial central class restrict to $W_E$. It becomes a homomorphism trivial on local Weil images, hence zero by idèle class reciprocity and continuity. The inflated $B$-class is detected already at 2 by injectivity. Thus $K^1=0$. The positive rational split centre imposes no extra choice.

Start with the **exterior** in the index definition. A nontrivial Arthur factor would give an eigenvalue off the unit circle after evaluation in a faithful representation, since the commuting bounded ordinary part acts with unit moduli. Equivalently use [XXII 121783–121791](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L121783-L121791). Linear recovery on the derived adjoint now gives the three distinct nontrivial lines of $W$ in the notation of part I. They are orthogonal and nondegenerate by invariance. Normalize and correct determinant by one sign to match via $\mathrm{SO}_3=\mathrm{PGL}_2$. This also proves ellipticity. After lifting the conjugator the difference is a central cocycle, trivial on the perfect kernel and therefore descending to Weil.

For the whole tuple, over $F=EE'_c$ the pinned action is trivial and the original image central. Local conjugacy forces the homomorphism on $W_F$ to vanish by class field theory. **Even starting just with good classes**, at every prime outside the exceptions split completely in $F$ the same Frobenius argument gives identity. To justify descent without assuming finite image, apply linear recovery to a faithful representation of $D\rtimes B$. Its original action factors through a finite group, hence so does the equivalent competitor, with the same kernel in this representation. Both ordinary maps in finite coordinates therefore factor through the same finite Galois quotient as the original (or a common enlargement). Chebotarev applied in that quotient now suffices over $F$. This avoids inferring equality of all local maps merely from agreement of good conjugacy classes.

The difference thus factors through $\operatorname{Gal}(F/\mathbf Q)$ of order 4 or 8. On $\operatorname{Gal}(F/E)$ it is a homomorphism with values in $\{1,z\}$ since each element occurs at a good Frobenius with trivial pinned action and conjugacy preserving the projective image changes the lift at most by sign. This subgroup embeds in $\operatorname{Gal}(E'_c/\mathbf Q)$. Extend its sign by linear algebra and remove it by quaternion conjugation. What remains descends to $B$. Both classes there work locally, since the generator $z^{\chi_3}$ is cyclically trivial and at 2 and 3 comes from the local quaternion commutator $\chi_{3c}$. All surviving exteriors therefore give the required whole tuple in this example.

Global conjugacy of these representatives can use precisely the quaternion commutators trivial on $W_E$, i.e. $J$. Their map to $H^1(B,C)$ has image of size two for $1$ and one for $73$. Hence the strict fibre has respectively **one and two** classes, represented by the original and, when distinct, its second-bit twist. These are also the index counts because $K^1=0$. No identification by root datum automorphisms is allowed.

### 9. Action and count — conditional pass

By [XXII 821–857](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L821-L857) the allowed global projective elements have zero commutator class. In either row these correspond to $1,\chi_2$, with cyclic order-four preimage in $\mathrm{SL}_2$. Central twisting leaves the action unchanged. The central sign dies on the neutral marking. The generator anticommutes somewhere locally exactly when $\chi_{2,v}$ is nontrivial, so it projects to the other component at 2, 3, 5, 11 and the identity component at 41. Local central adjustments vanish on the labels. The ordinary epsilon is one by XXII 121791. By [XXII 353–363](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L353-L363) the diagonal average on each index is therefore

$$
\frac{1+(-1)^{|S\cap\{2,3,5,11\}|}}{2}.
$$

Summing over indices gives the table. Independent local averaging fails already on the pair 2 and 3. Total parity fails at 41. Identifying locally conjugate global maps fails on the empty mask in row 73.

### 10. Negative control at 7 — the rows separate

Modulo 7, 2 is square, 3 and 73 nonsquare, and 219 square. The group quotient character is $\chi_{3,7}$ in both rows. For $1$ this is a self-twist and the inversion component survives as at 41. The single change occurs once. For $73$ the projective image is trivial. The linear parameter is two copies of the same scalar character, even if a chosen lift has central ramification. Twisting by the nontrivial quotient character changes that pair, so restriction is irreducible. Equivalently the centralizer modulo fixed centre is all of connected $\mathrm{PGL}_2$. There is **no second local type**. In contrast the change at 2 exists locally and has multiplicity zero globally in both rows. The two rows cannot be treated as a common packet.

## Reproduction and limits

Use bits of weights 1, 2, 4, 8, 16 in place order 2, 3, 5, 11, 41. In both rows the positive masks are 0, 3, 5, 6, 9, 10, 12, 15, 16, 19, 21, 22, 25, 26, 28, 31. Every other mask has zero copies. The following Python 3 check computes the orbits and the commutator action separately. It assumes the proved local criteria and cohomology calculation. It checks finite arithmetic only. I found no numerical error in FIVE-PLACES. The added justifications concern the scope of citations, passage between spectra and exhaustion. The December foundations and any general correspondence remain outside this review.

```python
from itertools import product
def sq(d,p):
    e=0
    while d%p==0:
        e+=1
        d//=p
    u=(d%8==1 if p==2 else pow(d,(p-1)//2,p)==1)
    return e%2==0 and u
def parity(x):
    return bin(x).count("1")%2
# Bits 1,2,4 for 2,3,73. B and B' use coordinates in that order.
for c,h in [(1,2),(73,6)]:
    X=set(range(4))
    Y={0,1}
    W={0,1,h,1^h}
    J=X&W
    lines={frozenset(t^j for j in J) for t in X}
    orbits={frozenset(frozenset(x^y for x in line) for y in Y)
            for line in lines}
    # z^chi on B has alternating bit given by the second coefficient
    image={j>>1 for j in J}
    fibre=2//len(image)
    sym=[(i,j) for i,j in product(range(2),repeat=2)
         if ((i*h)^j) in {0,1}]
    assert len(sym)==2
    places=[2,3,5,11,41,7]
    det=action=0
    for k,p in enumerate(places):
        a,b,d=[int(not sq(n,p)) for n in (2,3,3*c)]
        if p in (2,3):
            assert not any(sq(n,p) for n in (2,3,6)) and sq(c,p)
            Bp=list(product(range(2),repeat=2))
        else:
            Bp=[(0,0),(a,d)]
        assert a or b
        split=bool(a or d) # at odd good p the only possible sign is unramified
        assert split==(k<5 or c==1)
        if not split: continue
        det |= a<<k
        i,j=next(s for s in sym if s!=(0,0))
        action |= int(any(i*y^j*x for x,y in Bp))<<k
    assert det==action==15
    cusp=[len(orbits)*(1-parity(t&det)) for t in range(32)]
    disc=[fibre*sum([1,(-1)**parity(t&action)])//2 for t in range(32)]
    assert cusp==disc and cusp.count(0)==16
    assert [cusp[t] for t in (1,16,3)]==[0,fibre,fibre]
    print(c,len(lines),len(orbits),fibre,sum(cusp),[t for t,m in enumerate(cusp) if m])
```
