# Repeated blocks in composite degree: how many Whittaker readings may be lost?

**Research draft.** This develops the [composite-degree observation in the referee report, §7](https://github.com/jawest/langlands-atg/blob/de1fcd5d19336df39799d7467530a4af14de4648/research/reductive-reciprocity/WHITTAKER-SECTOR-FOURIER-REFEREE.md#7-how-many-readings-can-be-lost). The two numbers governing the answer are different: the number of copies is Euler's $\varphi(b)$, while the number of readings one may lose **in arbitrary positions** is $2^{\omega(b)}-1$, where $\omega(b)$ counts distinct prime factors. The second formula depends on the primes, not their exponents.

## 1. The group and the statement

Use the determinant-norm group of [the full-knot note](FULL-KNOT-CUSPIDAL-MULTIPLICITY.md), with $K/F$ of group $A=C_b\times C_b$, $b\ge2$, every decomposition group cyclic, $b^2\mid n$. Its knot $D=(F^\times\cap N J_K)/NK^\times$ is cyclic of order $b$ by [Tate's formula](https://arxiv.org/pdf/1508.02518#page=34). Fix the central character. Suppose an occurring constituent has in one sector a unitary GL cusp $\pi$ whose base change to $K$ is $b$ identical copies of a cusp $\tau$.

* The same constituent has **exact** cuspidal multiplicity $\varphi(b)$.
* The $b$ rational Whittaker data in one everywhere-local orbit supporting this constituent detect its multiplicity space as in [the Fourier calculation](WHITTAKER-SECTOR-FOURIER.md). Every deletion of at most $2^{\omega(b)}-1$ readings leaves an injective measurement. Some deletion of $2^{\omega(b)}$ readings destroys injectivity.
* Equivalently, $\varphi(b)$ well-chosen readings suffice, but **any** $\varphi(b)$ suffice precisely for prime $b$.

The automorphic statements below use the companion per-sector bound and member test. The finite Fourier calculation is independent of those inputs.

## 2. Why the units modulo b occur

Choose $L$ with both steps cyclic of degree $b$, a generator $s$ over $F$ on $L$ and a generator $\eta$ of the characters of $\mathrm{Gal}(K/L)$, viewed on $C_L$. The character $\eta$ comes by norm pullback from a character of $A$ and is $s$-invariant. Use [Henniart, Theorems 1–4](https://numdam.org/item/10.24033/bsmf.2622.pdf#page=5) in **composite** cyclic degree.

Base change to $L$ is a multiplicity-free orbit. Each of its cusps can contribute only one copy of $\tau$ on further base change, since that upper base change is again multiplicity-free and there is no other block available. Thus the orbit has length $b$. For one of its members $\sigma$, the descents of $\tau$ are exactly $\sigma\otimes\eta^i$, with all $b$ terms different. Write $\sigma^s=\sigma\otimes\eta^e$. Translation by $e$ is transitive, hence $e$ is a unit modulo $b$.

As in [the prime case, §§2–3](REPEATED-BLOCK-MISSING-SECTOR.md), take the starting sector as origin and represent a generating sector change by a unitary idèle character $\lambda$ restricting to a faithful knot character. Descend the invariant Hecke character $\lambda\circ N_{K/F}$ to $\beta$ over $L$. Write $\beta^s/\beta=\eta^f$. In fact $f$ is a **unit**, not just nonzero. If $jf=0$, then $\beta^j$ descends to $F$, so $\lambda^j$ agrees on idèlic norms with a Hecke character of $F$. On rational local norms this says the $j$th power of the faithful knot character is trivial, forcing $b\mid j$.

Local overlap forces the upper block in sector $j$ to be $\tau\otimes(\lambda^{-j}\circ N_{K/F})$, by restriction to $K$ at good places. Its descent line now has translation $e-jf$. It gives an orbit of length $b$ precisely when $e-jf$ is a unit. In that case cyclic descent gives a cusp $\pi_j$ over $F$. At each completion over $L$, the discrepancy between $\beta$ and the local norm pullback of $\lambda$ is a power of the local $\eta$; the full orbit sum absorbs it. Thus $\pi_j$ and $\pi$ twisted locally by $\lambda^{-j}$ have the same local base changes to $L$. Both are fixed by all local quotient characters for $L/F$, since each global fibre has the full order-$b$ stabilizer. Induce the common restriction and cancel the local degree as in [the all-place proof](FULL-KNOT-CUSPIDAL-MULTIPLICITY.md#4-one-inducing-character-supplies-every-sector). This gives exact local equivalence, the required scalar correction $\lambda^{-jn}$, and identical normalized member tests after twisting back.

Consequently the occupied columns are
$$
              S=\{j:e-jf\in(\mathbf Z/b)^\times\}.
$$
This is a translate of the unit residues. Changing the origin or generator only multiplies rows by nonzero factors or permutes them.

**Actual examples at trivial centre.** Put $k=n/b$ and choose a rank-$k$ cusp $\rho$ over $F$ staying cuspidal over $K$ with scalar character $(\beta|_{J_F})^{-k/b}$. Use induction of a character from a disjoint cyclic extension of degree $k$, with its scalar restriction adjusted by the permutation sign and distinct unit labels over a prime split in the compositum, as in [the prescribed determinant construction](FIXED-CENTRE-SIGN-SPECTRUM.md#3-realization-at-a-prescribed-determinant). The distinct labels persist over $K$. Now $\sigma=\mathrm{BC}_{L/F}\rho\otimes\beta$ has translation $f$, so its induction to $F$ is cuspidal with the required repeated block. Its determinant is one by the scalar prescription: the regular permutation sign to power $k$ is trivial, since either $b$ is odd or $k$ is even. Take the all-plus member. This does not assert a general fixed-character root criterion in composite degree.

## 3. A sharp erasure bound by slicing

After removing a common row factor, the possible readings are functions on $\mathbf Z/b$ whose Fourier support is contained in the unit residues. An erasure set defeats recovery exactly when it contains the support of a nonzero such function.

For $b=p^a$, unit frequencies are exactly those nontrivial on the subgroup of order $p$. Thus the function sums to zero on each coset of that subgroup. A nonzero function must have at least two nonzero entries, and a difference of two point masses in the same coset attains two.

For general $b$ write the group as the product of its prime-power factors. Being a unit frequency means satisfying that same zero-sum condition along **each coordinate**, holding the others fixed. Starting at a nonzero value, at least two parallel slices perpendicular to the first coordinate are nonzero, since the corresponding coset sum vanishes. Both slices satisfy every remaining zero-sum condition. Inducting gives at least $2^{\omega(b)}$ nonzero values. A product of the one-coordinate point-mass differences attains equality. This proves the sharp bound without computing a Fourier minor.

To see the final assertion, any $\varphi(b)$ rows suffice exactly when the minimum support equals $b-\varphi(b)+1$. For a composite prime power this last number exceeds two. With $r\ge2$ distinct primes, $b-\varphi(b)$ is at least $b/p_{\min}$, the number of multiples of the smallest prime. For $r\ge3$ the latter is at least $3^{r-1}>2^r-1$; for $r=2$ it is at least three, and there is also a nonunit not divisible by the smaller prime. For prime $b$ the formula gives equality.

| $b$ | Copies | Arbitrary losses tolerated | Some loss of this size defeats recovery |
|---:|---:|---:|---:|
| 3 | 2 | 1 | 2 |
| 4 | 2 | 1 | 2 |
| 6 | 2 | 3 | 4 |
| 8 | 4 | 1 | 2 |
| 12 | 4 | 3 | 4 |
| 15 | 8 | 3 | 4 |

## 4. Why the rank-sixteen example really uses 31

Let $L=\mathbf Q(\zeta_5)$, let $M$ be the quartic subfield of $\mathbf Q(\zeta_{101})$ and put $K=LM$. The two conductors split in the opposite field: $101\equiv1\bmod5$ and $5^{25}\equiv1\bmod101$. Thus the knot is cyclic of order four. The prime 31 splits completely ($31\equiv1\bmod5$, $31^{25}\equiv1\bmod101$), so 31 is an idèlic norm. To see that its class generates, take
$$
 z=-3-3\zeta_5-2\zeta_5^2,\quad N_{L/\mathbf Q}z=31,\quad s(\zeta_5)=\zeta_5^2 .
$$
If $31^j$ were a global norm, Hilbert 90 would give an intermediate norm $z^j t/s(t)$ with $t\in L^\times$. In each orbit of places of $L$, order the local symbols of $t$ by precomposition with $s$. Their successive differences must equal $j$ times the corresponding symbols of $z$ in $\mathbf Z/4$. Outside 101 the latter symbols vanish: $z$ is a unit away from 31 and 31 splits completely. On an orbit of size $h$ the equal symbols of $t$ have order dividing $h$: indeed the decomposition group is cyclic of order dividing four, projects to a subgroup of order $4/h$ on $L$, and has vertical kernel of order dividing $h$. Hence every such orbit contributes zero in total.

Above 101 normalize the common tame symbol on units by $x^{25}=10^{s_w(x)}\bmod101$. The four residues of $\zeta_5$ in order are $36,84,87,95$. Those of $z$ are $24,76,51,44$, with 25th powers $1,100,91,91$. The symbols are $0,2,3,3$, so those of $t$ are $u,u,u+2j,u+j$; their sum is $3j\bmod4$. Global reciprocity forces $4\mid j$.

Take $n=16$ and the construction of §2, so $e=f$ and the two columns are $0,2$. The four data with first simple-root coefficients $1,31,961,29791$ therefore give, up to normalization,
$$
                 u+v,\quad u-v,\quad u+v,\quad u-v .
$$
The data 1 and 961 are rationally distinct, locally conjugate everywhere, and together still miss the line $u=-v$. Compare [rank nine](WHITTAKER-SECTOR-FOURIER.md#6-three-concrete-readings-in-rank-nine), where every pair works.