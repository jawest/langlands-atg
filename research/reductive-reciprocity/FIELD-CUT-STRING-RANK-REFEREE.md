# Ordinary monodromy and labels for several unitary double strings

## Proposed local rule for review

The rank bound in [*Polarized double strings*, §4](https://github.com/jawest/langlands-atg/blob/24cb1089ae2bceb6685bdb5ad17d1318ca60a194/research/reductive-reciprocity/FIELD-CUT-POLARIZED-STRINGS.md) is correct with the stated local classification inputs. The individual rule extends to **all** character types, including several inequivalent ramified ones. A maximal negative Jacquet derivative counts the unjoined copies exactly. On the tempered side the matching positive derivative is known, including its exceptional even-multiplicity case.

The sign on a joined block in the **ordinary** packet need not be its Arthur sign. We compute both. This is a local result for actual representations, conditional on the precise endoscopic inputs below. It supplies no global multiplicity formula.

## 1. Statement and dependencies

Let $E/F$ be a quadratic field extension of nonarchimedean local fields of characteristic zero, $G=U(n)$ quasi-split, $\nu=|\cdot|_E$, $\omega=\omega_{E/F}$. Use normalized upper induction and Jacquet modules, and a fixed Whittaker datum with compatible data on the smaller groups in the same Witt tower. On the standard representation over $E$ take
$$
 \psi=\bigoplus_i m_i(\lambda_i\boxtimes S_{2,A})
       \oplus\bigoplus_j b_j\beta_j,\qquad
 n=2\sum_i m_i+\sum_j b_j .
$$
Characters are unitary, distinct within each list, and the displayed multiplicities are positive. Require $\lambda_i|_{F^\times}=\omega^{n-2}$ and $\beta_j|_{F^\times}=\omega^{n-1}$. Thus all are conjugate self-dual and the two lists are disjoint. Here $A$ is the Arthur factor, $D$ below is the Deligne factor. Write $\phi$ for the tempered parameter replacing $A$ by $D$. Use the stable base change normalization throughout.

Label the actual co-tempered member $\pi$ by bits $x_i,y_j$ on one reflection in each orthogonal multiplicity space of $\psi$ (bit one means sign minus). The allowed labels have
$$
                \sum_i m_i x_i+\sum_j b_j y_j=0\pmod2.              \tag{1}
$$
Indeed these reflections generate the component group before dividing by the fixed dual center, and the central $-1$ has determinant $(-1)^{m_i}$ or $(-1)^{b_j}$ in each space. Under the inputs below there is one member per allowed label.

**Theorem.** The ordinary standard parameter of $\pi$ is
$$
 \boxed{\displaystyle
 \bigoplus_i\left[(m_i-x_i)(\lambda_i\nu^{1/2}\oplus\lambda_i\nu^{-1/2})
                  \oplus x_i(\lambda_i\boxtimes S_{2,D})\right]
       \oplus\bigoplus_j b_j\beta_j .}                              \tag{2}
$$
In particular $r_i=\mathrm{rank}N$ on type $i$ equals $x_i$ as an integer. The ordinary enhancement has signs
$$
 \boxed{\quad (-1)^{m_i}\ \text{on each surviving double }(x_i=1),
                  \qquad (-1)^{y_j}\ \text{on each singleton type}.\quad}   \tag{3}
$$
An unjoined pair has connected general linear centralizer and no reflection bit. The ordinary central condition follows from (1). Even a fixed ordinary parameter can occur with several different singleton labels.

### Source ledger

* Use tempered LLC and the relevant tempered endoscopic character relations, including smaller groups. More precisely we take [Atobe–Gan–Ichino–Kaletha–Mínguez–Shin (AGIKMS), Hypothesis 5.1.1, pp. 97–98](https://arxiv.org/pdf/2410.13504#page=97), restated as Hypothesis C.0.1, as input. It asks for (ECR1) and (ECR2) for tempered parameters of quasi-split classical groups up to the indicated standard dimension. We do not independently establish stabilization. For ordinary quasi-split packets, tempered induction and Langlands quotients use [Chen–Zou, Theorem 2.5.3 with Theorem 2.5.1(7)–(8) and Remark 2.5.2, pp. 6–7](https://arxiv.org/pdf/2008.01771#page=6), recording the quasi-split LLC of Mok and its supplements.
* For co-tempered packets use [AGIKMS, Theorem 5.4.1, p. 102](https://arxiv.org/pdf/2410.13504#page=102) and [Corollary 4.4.5, p. 91](https://arxiv.org/pdf/2410.13504#page=91). The former constructs the packet from tempered Aubert duals under Hypothesis 5.1.1. The latter computes the correction on generators. Equivalently compare [Liu–Lo–Shahidi, Theorem 5.9 and (5.2)](https://arxiv.org/pdf/2405.17407#page=15). The positive irreducible dual is distinguished from the signed Grothendieck involution. No hypothesis about the dual of an arbitrary generic representation is used.
* The additional ingredient for the individual result is [AGIKMS, Appendix C, especially Theorems C.4.3–4, pp. 174–176](https://arxiv.org/pdf/2410.13504#page=174). We use this preprint in its explicit tempered endoscopic scope. Its unitary case is essential. Mere analogy with a split symplectic or orthogonal formula would not justify the step. There is no unramified or odd residue characteristic assumption here.
* For compatibility with cuspidal support use [Dat–Helm–Kurinczuk–Moss, Proposition 7.9, p. 35](https://webusers.imj-prg.fr/~jean-francois.dat/recherche/publis/conjecture.pdf#page=35) in the classical group case. For the simultaneous zero locus [Mok, Proposition 8.4.1, p. 240](https://arxiv.org/pdf/1206.0882#page=240) explicitly assumes the packet character relation of Theorem 3.2.1 for the parameter concerned. We use that inclusion only as a check.

## 2. Checking the rank bound independently

Let $\sigma$ be the tempered member of $\phi$ with positive Aubert dual $\widehat\sigma=\pi$. Aubert duality preserves cuspidal support up to conjugacy. Indeed the normalized alternating sum consists of inductions of Jacquet modules with the same support by the geometric lemma. Thus Proposition 7.9 applied to a common cuspidal induction gives equality of the semisimple Weil parameters, **after** evaluating Deligne on the absolute value diagonal. The exponents available are exactly $-1/2,0,1/2$. A Deligne string has steps one, so only a pair of the same $\lambda_i$ at the two extreme exponents can join. This proves the form of (2) with unknown integers $0\le r_i\le m_i$ in place of $x_i$.

The subrepresentation form of Langlands classification now gives
$$
 \pi\hookrightarrow
       \mathop{\times}_i(\lambda_i\nu^{-1/2})^{\times(m_i-r_i)}
                  \rtimes\tau,                                     \tag{4}
$$
where $\tau$ is tempered with precisely the joined blocks and all singletons. Indeed a shifted tempered discrete general linear segment of length two would already require center zero, and so cannot contribute to the strictly shifted data. The negative realization uses the opposite parabolic, taking conjugate inverses on the outer lines. The equal-exponent factors commute, since their ratios cannot be $\nu^{\pm1}$. The ordinary enhancement is the one of $\tau$ by Langlands compatibility.

**Aubert sign check.** For a conjugate self-dual character $\rho$ write $D_{\rho,t}$ for the first line Jacquet projection onto $\rho\nu^t$, discarding that line. Use $D_{\rho,t}^{(k)}=D_{\rho,t}^k/k!$ and $D^{(0)}=1$. For each irreducible $V$,
$$
       D_{\rho,t}^{(k)} V\ne0
       \quad\Longleftrightarrow\quad
       D_{\rho,-t}^{(k)}\widehat V\ne0.                              \tag{5}
$$
One justification is [Aubert, Théorème 1.7](https://doi.org/10.1090/S0002-9947-1995-1285969-0), using the Jacquet formula with the opposite parabolic and irreducibility up to sign. On a line Levi the Weyl operation is conjugate inverse, so it fixes $\rho$ and reverses $t$. The signed involution of the residual group is a signed permutation on irreducibles. Applying the same Jacquet identity successively to the residual groups proves (5) with residual constituents paired by positive duality. There is no cancellation between distinct constituents. In particular for an irreducible divided derivative the opposite divided derivative is its positive dual.

Here is a second verification for the highest derivatives used below. Use [AGIKMS, Theorem B.2.3(1)–(5), pp. 158–159](https://arxiv.org/pdf/2410.13504#page=158) on connected groups. The exact duality takes an embedding into normalized induction to one into opposite induction of the dual data. Nonzero repeated line projection is equivalent to an embedding into the corresponding ordered line induction with some irreducible residual quotient. Indeed the line torus has a generalized character summand in the flag Jacquet module by finite length, and one can take a simple quotient there and use Frobenius reciprocity. Conversely an embedding gives that quotient. Use the flag Levi, on which duality fixes all character factors. Returning from opposite induction to the standard flag reverses the exponents as above. Apply involutivity for the converse. If the highest divided derivative is irreducible on both sides its residual representation is thus determined on both sides. For nonzero $t$ the required irreducibility is [AGIKMS, Lemma C.2.2, p. 168](https://arxiv.org/pdf/2410.13504#page=168), since $\rho\nu^t$ is not conjugate self-dual.

**Referee check of the original proof.** If $r_i\ge2$, tempered induction (Chen–Zou (7)) embeds $\tau$ in $\mathrm{St}_2(\lambda_i)\rtimes\tau'$ by deleting a hyperbolic pair of the identical good-parity blocks, restricting the enhancement to the smaller parameter. For $r_i=2$ its reflection disappears, which is permitted in this restriction. The Steinberg segment $[-1/2,1/2]$ contains the singleton $[-1/2]$ on its own line. Every other outer line is inequivalent up to integral powers of $\nu$. Hence no linked pair occurs and the Steinberg can move to the front by [Zelevinsky, Theorem 4.2](https://www.numdam.org/item/ASENS_1980_4_13_2_165_0/). Its upper-induction embedding has **positive** exponent first. Frobenius reciprocity therefore gives $D_{\lambda_i,1/2}\pi\ne0$. By (5) this gives $D_{\lambda_i,-1/2}\sigma\ne0$, contradicting temperedness by [AGIKMS, Theorem C.1.3, p. 167](https://arxiv.org/pdf/2410.13504#page=167). The inequality is nonnegative, not strictly positive for general tempered representations. This certifies the original bound, including repeated types. It never asks a single joined block to be removable by tempered induction.

## 3. A derivative that measures exactly one type

Put $\rho=\lambda_i$, $m=m_i$, and abbreviate the projections at $\pm1/2$ by $D_i^\pm$. For any irreducible with the Langlands realization (4),
$$
                 \max\{k:(D_i^-)^{(k)}\pi\ne0\}=m-r_i .             \tag{6}
$$
For the lower bound commute all $m-r_i$ copies to the front and use Frobenius reciprocity. For the upper bound use exactness and the geometric lemma on the entire right side of (4), in the form [AGIKMS, Theorem C.1.1 and Definition C.2.1, pp. 166–168](https://arxiv.org/pdf/2410.13504#page=166). A first negative line must come directly from one of those copies. A reflected outer line has positive exponent, a different type cannot contribute, and $\tau$ has no negative first line. Removing one such copy leaves the same induced expression with one fewer copy in the Grothendieck group, counted with the number of possible choices. Iteration proves the upper bound. In particular this argument does not try to exchange the linked positive and negative singletons on one line. Removing **all** outer lines by these divided derivatives gives exactly $\tau$ on $\pi$, since it gives $\tau$ once on the ambient induction and the ordered embedding gives nonvanishing.

Write $\epsilon_i$ for the sign of $\sigma$ on the corresponding tempered double generator. Theorems C.4.3 and C.4.4 at $x=1/2,k=m$ give
$$
 \max\{k:(D_i^+)^{(k)}\sigma\ne0\}
       =\begin{cases}m&\epsilon_i=+1,\\m-1&\epsilon_i=-1.\end{cases} \tag{7}
$$
The upper cutoff also follows from Lemma C.3.1. Here the formal $S_0$ disappears. This is a derivative on the **tempered** side only. Theorem 5.4.1 and Corollary 4.4.5 give ratio one on every even length, so $\epsilon_i=(-1)^{x_i}$. On the singleton $\beta_j$ the ratio is $-(-1)^{b_j}$, because no double has that character. Thus singleton signs may change under duality. Combining (5)–(7) proves (2) anew without needing the Steinberg argument. In particular the simultaneous zero locus from evaluated-packet inclusion is exactly $x_i=0$ for every $i$, but that inclusion by itself does not separate the nonzero ranks.

## 4. Which ordinary representation?

We prove (3) in detail. This also checks the delicate even case in (7). All operations in this section use divided highest derivatives or ordinary first derivatives. Distinct types commute under these operations by the nonlinkage rule after Definition C.2.1, since $\lambda_i\nu^t$ and $\lambda_{i'}\nu^{t'}$ for $i\ne i'$ do not differ by $\nu^{\pm1}$. No interchange of opposite signs within one type is made.

**Reduce the tempered side.** Treat one type at a time on $\sigma$, retaining temperedness at the end of each type. At a type of multiplicity $m$, use the following word, written in order of application.

| Arthur bit and multiplicity | Ordered projections on the tempered side | What remains of the type |
|---|---|---|
| $x_i=0$ | $m$ positive | nothing |
| $x_i=1$, $m$ odd | $m-1$ positive | one Deligne double with sign minus |
| $x_i=1$, $m$ even | $m-1$ positive, then one negative | nothing |

The first two statements, including the restriction of signs on all retained types, are C.4.3 and C.4.4(1). For the last row C.4.4(2) gives after the positive steps the **non-tempered** Langlands quotient of $\lambda_i\nu^{1/2}\rtimes\sigma_2$, with $\sigma_2$ tempered, the entire type deleted and the other signs restricted. Indeed the segment $[-(x-1),x]$ is $[1/2,1/2]$. Its negative subrepresentation realization and (6) give the last derivative exactly $\sigma_2$. Confusing this intermediate quotient with a tempered residual would give wrong ordinary labels.

Call the final tempered representation $\sigma_0$. Its doubles are exactly the odd-multiplicity switched types, once each with negative sign. It retains all singleton multiplicities with their original tempered signs.

**Apply the opposite word.** By (5) the corresponding word on $\pi$ with reversed signs, in the same order of application, gives $\widehat{\sigma_0}$. For clarity, at each highest derivative the opposite order is also highest by (5), and Lemma C.2.2 gives irreducibility, so the residual identification iterates. Move all negative projections ahead of positives across distinct types only. By (6) this first part yields precisely $\tau$ in (4). There remains one positive projection for each even-multiplicity switched type. It is nonzero since the full word is nonzero. Each such type occurs just once in $\tau$, so C.4.3 forces **positive** ordinary sign and deletes that block preserving the other signs. We have reached $\tau_0=\widehat{\sigma_0}$, a tempered representation with the same parameter as $\sigma_0$.

**Determine the residual signs.** Here is a direct argument avoiding an identification of the two label systems on that common parameter.

1. Strip pairs of equal singleton characters from $\sigma_0$, using tempered induction (Chen–Zou (7)). Keep one copy for each odd singleton multiplicity, none for even multiplicities, and retain all the doubles. The resulting discrete parameter with restricted labels gives a supercuspidal $\sigma_d$ by [AGIKMS, Corollary C.4.5, p. 176](https://arxiv.org/pdf/2410.13504#page=176). Each double occurs once with negative sign and there are no longer blocks. The trivial group is allowed as base. Thus $\sigma_0$ embeds in induction of unitary lines from $\sigma_d$. The latter is fixed by positive Aubert duality. Dualizing and returning to the standard parabolic leaves all inducing unitary characters fixed under conjugate inverse. The tempered induction formula forces the same signs on $\tau_0$ for the doubles and the odd singletons.
2. Fix any even singleton multiplicity $b_j>0$. Add just one pair of $\beta_j$ to the discrete base first. The induction $\beta_j\rtimes\sigma_d$ consists of the two distinct extensions of the label on the new reflection, each once by (7) of Chen–Zou. The duality **exchanges** them. Indeed by the geometric lemma the only proper standard Jacquet module that can contribute is for this line Levi, since $\sigma_d$ is supercuspidal and the inducing Levi is maximal (the line Levi is its only standard associate). Its total semisimplification is two copies of $\beta_j\otimes\sigma_d$, from the identity and reflection. Each summand embeds, so contributes one by Frobenius reciprocity. The Aubert alternating sum for either summand is therefore its class minus the whole induction up to overall sign. Its positive dual is the other summand.
3. Induce the remaining pairs afterwards. The sign already fixed on $\beta_j$ is preserved at every subsequent tempered induction, including repetitions of $\beta_j$. Since one can start with any chosen even singleton pair, the sign flips on exactly the even singleton types from $\sigma_0$ to $\tau_0$.

These flips are precisely the correction $-(-1)^{b_j}$ between $\sigma$ and the Arthur label of $\pi$. Hence the ordinary singleton signs equal the Arthur singleton signs. The odd switched doubles have negative ordinary sign and the even switched ones positive. Restoring the deleted positive blocks and using (4) proves (3). The calculation uses the multiplicity-free decomposition of tempered induction with specified label restrictions, without assuming an individual irreducible summand has the entire induced Jacquet module.

## 5. Falsification tests and scope

Take $F=\mathbf Q_3$ and $E/F$ unramified quadratic. Let $\alpha$ be the inflation of an order-four character of $\mathbf F_9^\times/\mathbf F_3^\times$ extended trivially on 3, and $\chi$ the unramified character with $\chi(3)=-1$. For $U(7)$ take $\lambda_1=\chi\alpha$, $\lambda_2=\chi\alpha^2$, multiplicities $(2,1)$ and one singleton $\beta=1$. Both double types are ramified, distinct and restrict to $\omega$, and the singleton restricts trivially. The scalar equation is $y=x_2$. All four possible pairs below give distinct actual members under the inputs above. A dash means no such ordinary component.

| Arthur $(x_1,x_2,y)$ | ranks | ordinary signs $(\lambda_1,\lambda_2,\beta)$ | maximal negative orders |
|---|---|---|---|
| $(0,0,0)$ | $(0,0)$ | $(—,—,+)$ | $(2,1)$ |
| $(1,0,0)$ | $(1,0)$ | $(+,—,+)$ | $(1,1)$ |
| $(0,1,1)$ | $(0,1)$ | $(—,-,-)$ | $(2,0)$ |
| $(1,1,1)$ | $(1,1)$ | $(+,-,-)$ | $(1,0)$ |

Already on $U(4)$ with a single double type of multiplicity two and no singletons, take $\lambda=\alpha$. The nontrivial Arthur label has rank one but **positive** ordinary sign, forced also by the ordinary center. Thus the assertion that a switch always gives a negative ordinary label is false.

A different check uses two inequivalent ramified types of multiplicity one on $U(4)$, $\alpha$ and $\alpha^2$. Only $(0,0)$ and $(1,1)$ are allowed. The latter is supercuspidal on the tempered side by C.4.5, hence fixed by duality. Neither isolated switch can occur. As a dyadic test take the unramified quadratic extension of $\mathbf Q_2$ and the two inverse nontrivial cubic residue characters extended trivially on 2. The same computation applies. Neither unramifiedness of the characters nor a residue characteristic restriction enters the proof.

For prescribed ranks in $\{0,1\}$ and $s$ distinct singleton types, the number of members is $2^{s-1}$ if any singleton multiplicity is odd. Otherwise it is $2^s$ if $\sum m_i r_i$ is even and zero if odd. This follows by solving (1) and includes the empty singleton list. In the unramified-character case over an unramified quadratic extension, there is at most one type of each length, recovering the original formula.

Here is a reproducible consistency check of the ordinary and dual-tempered central signs. It tests the parity arithmetic only.

```python
from itertools import product
n = 0
for m1,m2,b1,b2 in product(range(1,6), repeat=4):
    for x,z,y,w in product(range(2), repeat=4):
        if (m1*x + m2*z + b1*y + b2*w) % 2:
            continue
        assert (x*(m1%2) + z*(m2%2) + b1*y + b2*w) % 2 == 0
        assert (x*m1 + z*m2 + b1*(y^(b1%2==0)) + b2*(w^(b2%2==0))) % 2 == 0
        n += 1
assert n == 5128
```

For a finite collection of places the resulting ordinary ranks are the ones to feed into a separated geometric realization. Global automorphic multiplicities and the existence of a particular global source with prescribed local data remain separate questions.
