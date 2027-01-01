# A conditional arithmetic classification for definite SU(3) over the Gaussian pair

**All finite levels, all compact types, every coefficient prime. Draft for review.** This note assembles a proposed answer for one group. It is not a statement for all forms of type A, a construction of a global Langlands group, or a Lean verification. The inverse on arbitrary geometric cuspidal blocks assumes the GL existence input below. The spectral arguments retain the indicated unitary classification dependencies.

The central question is what to give the inverse map. For this group one need not supply a linear lift. A regular geometric projective unitary section suffices to start the test. Three questions are separate: is the shape permissible, does any tensor occur, and how often does this particular tensor occur? A permissible shape can have an empty fibre. The multiplicity of one tensor is a count of compatible choices, **not** a count of lifts of the section.

## 1. Objects and assertion

Use $E=\mathbf Q(i)$, $G=U(-I_3)$, $H=SU(-I_3)$ over $\mathbf Q$. The sign specifies the pure Hermitian space, of signed determinant one. The matrix groups equal those for the positive definite form. Fix $\ell$, an algebraic closure comparison with $\mathbf C$, one complex embedding, geometric Frobenius and $e=\chi_\ell$ corresponding to $\nu=|\cdot|_E$. Write $P=-\mathrm{HT}$ with $P(e)=1$.

An arithmetic input is a continuous section
$$
 s:\Gamma_{\mathbf Q}\longrightarrow
 PGL_3(\overline{\mathbf Q}_\ell)\rtimes\mathrm{Gal}(E/\mathbf Q)
$$
over the indicated quotient, up to a **single** projective conjugation. The outside action is inverse transpose in these coordinates. Require finite coefficients after enlargement, finite ramification, reductive algebraic monodromy on $\Gamma_E$, de Rham adjoint above $\ell$, and regular labelled projective weights (three distinct entries up to common translation). We compare full semisimple projective spectra at almost all split primes, not just traces of the adjoint.

**Conditional theorem.** Under §2, each occurring irreducible adelic representation of $H$ determines exactly one such section by this comparison. For a given section its entire fibre and the multiplicity of each tensor in the full discrete spectrum are given by §§3–5. These multiplicities are cuspidal since the group is anisotropic. The fibre can be empty. The three generic shapes give precisely the everywhere tempered part. The two other shapes give the remaining spectrum.

The section records evaluated semisimple support. On the double row a switched local ordinary parameter has nonzero monodromy; it is **not** the direct sum obtained from that semisimple section. Section 6 gives an optional mixed realization and explains why it is not a further multiplicity.

## 2. Inputs and logical boundary

1. **Inverse hypothesis.** For each individually conjugate-self-dual irreducible geometric block of dimension two or three required by the generic test, assume a unitary cuspidal match on $GL_d(\mathbb A_E)$ with its good polynomials in the stated normalization and integral angular list $(z/\bar z)^a$ for its labelled exponents $a$. The equivalent corrected cohomological version is in the [spectral review, §§2–3](FIELD-CUT-SU3-SPECTRAL-REFEREE.md). Merely assuming a match by some isobaric object is not sufficient. This demand applies only in the direction from an arbitrary arithmetic block to a cusp.
2. **Forward and local comparison.** Use the regular conjugate-self-dual GL construction and compatibility in the same review, with the half-angular automorphic correction in degree two. Its irreducibility argument uses an auxiliary irreducible prime, cyclic descent in the self-dual case and the totally real theorem there, not a direct invocation of the latter over $E$. Rank one uses class field theory. The regularity condition is on the infinitesimal list, not strict dominance of the compact highest weight.
3. **Unitary spectrum.** Use [Chen–Zou, Theorems 2.1, 2.6 and 7.7](https://ems.press/content/serial-article-files/51452?nt=1), with the qualifications on pp. 4771–72, and the local correspondence, real packet and split comparison inputs in the [field audit](FIELD-CUT-FIELD-REFEREE.md). The explicit double rule uses the rank-three calculation there, not just a generic packet formula. See the [copy-by-copy doubling argument](FIELD-CUT-U3-WU-REFEREE.md) for an alternative on this support. Identifying the ordinary parameter of the switched member uses the additional local comparison there.
4. **Restriction and lifting.** The [central restriction proof, §§2–6](FIELD-CUT-CENTRAL-U3.md) supplies the passage to the actual special unitary quotient. The [period review](FIELD-CUT-SU3-PERIOD-REFEREE.md) and [free-determinant proof](FIELD-CUT-UNITARY-FREE-LIFT.md) remove the need to assume a linear lift. In particular the coefficient prime 3 in the [initial tempered argument](FIELD-CUT-SU3-SPECTRAL-CLOSURE.md) is not a restriction here.

No general special unitary reciprocity conjecture is an input. Without the arbitrary inverse in item 1 one still has the spectral formulas, the forward map and the inverse on blocks with a supplied regular cuspidal match. In particular the two nongeneric rows do not need that hypothesis.

## 3. The decision on the arithmetic input

Lift $s$ to a geometric linear unitary section and denote its semisimple restriction by $R$. This is always possible in odd dimension: the real coset matrix is necessarily symmetric. The [multiplier calculation](FIELD-CUT-FREE-LIFT-REFEREE.md) spells out the distinction from even degree. **Do not prescribe determinant one.** Any two lifts, after alignment, differ on $\Gamma_E$ by a geometric character $y$ with $yy^c=1$. Such a character corresponds to an algebraic Hecke character trivial on base idèles: its restriction kills norms and its infinite part excludes the quadratic alternative. Thus it descends through $q(x)=x/\bar x$ on the norm-one torus. This is exactly the common determinant twist ignored on $H$.

Write the three decreasing labelled entries as $a_1>a_2>a_3$. The compact highest weight on $H$ is given by Dynkin labels
$$
                    (a_1-a_2-1,\ a_2-a_3-1).
$$
These are unchanged by the common twist. Here is the complete decision tree.

| Shape | Test on $R$ up to a common geometric anticyclotomic twist | Next |
|---|---|---|
| Generic $3$, $2+1$, $1+1+1$ | Every irreducible constituent is individually conjugate self-dual | §4 |
| Double and singleton | $\{x,1,xe^{-1}\}$, with $xx^c=e$ and $\lvert2P(x)-1\rvert\ge3$ | §5 |
| Triple | $\{e,1,e^{-1}\}$ | Trivial representation, once |
| Other | No row applies | Empty |

To recognize the last two nonempty shapes, a nonfixed irreducible under conjugate duality must occur together with its mate. In dimension three the pair must be lines and the remaining line is the unique fixed one. Divide by that line. Check the resulting unordered pair against the table, using **actual characters**, not just weights. In the double row $x$ is singled out by the positive norm shift. In particular exchanged lines by themselves do not certify an Arthur string. For example $\{e^2,1,e^{-2}\}$ gives a regular symmetric section but fails both tests. The triple gives a determinant character upstairs; all its determinant twists restrict to the same constants.

Completeness of the list comes from the five full-unitary shapes: in dimension three a longer Arthur factor has either length three on a line, or length two on a line with one singleton. The respective good split absolute-value exponents are $\{1,0,-1\}$ and $\{1/2,0,-1/2\}$, versus $\{0,0,0\}$ for the generic shapes. Their ranges distinguish them even up to a common scalar.

## 4. Generic multiplicity of one tensor

Write $R=\bigoplus_{i=1}^t R_i$ and attach the corresponding cuspidal blocks. At each nonsplit finite $v$, take the full Frobenius-semisimplified WD of each $R_i$ including its Deligne operator. Form the binary matrix $M_v$ with one row per distinct conjugate-orthogonal simple type, columns the blocks and entries the multiplicities modulo two. A local enhancement $u_v$ satisfies $u_v^t M_v\mathbf 1=0$. At infinity the negative compact convention has minus bits $101$ in decreasing order. Sum those three bits within the blocks to obtain $b_\infty$.

**Does anything occur?** Before fixing any tensor, the necessary and sufficient condition is
$
                b_\infty\in\sum_{v\ \mathrm{finite\ nonsplit}}
                M_v^t\big((M_v\mathbf 1)^\perp\big).
$
This is a finite binary linear test: only finitely many images are nonzero. It is the global sign equation with all locally relevant choices allowed. For three lines, order the indices by decreasing weight. At each nonsplit place join the coincident pair if precisely two lines agree, all pairs if the three are distinct, and none if all agree. Each local image is generated by those edge vectors. A sum gives $101$ exactly when the first and third indices are connected, by adding edges along a path and testing parity on components. For example the finite-unramified Gaussian characters of weights $12,4,0$ give an empty fibre. The [assembly review, §4](FIELD-CUT-SU3-ASSEMBLY-REFEREE.md#4-generic-occurrence-versus-multiplicity) changes only finite character data to produce occurrence at the same weights.

**How often does a given tensor occur?** Choose a local restricted constituent, spherical almost everywhere, including at split places. Its allowable upstairs markings form one orbit under local determinant twists preserving the standard parameter. A nonsplit orbit is stationary or consists of the three nonzero even words on three distinct orthogonal lines permuted cyclically. Let $k$ count the moving orbits, and set
$$
             b=b_\infty+\sum_{\rm stationary} M_v^t u_v .
$$
Only finitely many terms are nonzero. The result is an even vector. Then the **individual** multiplicity is

| Partition | $b=0$ | $b\ne0$ |
|---|---:|---:|
| $3$ | $3^k$ | impossible |
| $2+1$ | $(3^k+(-1)^k)/2$ | $(3^k-(-1)^k)/2$ |
| $1+1+1$ | $(3^k+3(-1)^k)/4$ | $(3^k-(-1)^k)/4$ |

Indeed each moving orbit contributes three zeros, or one zero and two copies of $11$, or the three nonzero even vectors. Count words summing to $b$. The [spectral review, §§4–6](FIELD-CUT-SU3-SPECTRAL-REFEREE.md) verifies the local stabilizers, split Whittaker normalization and automorphic exhaustion. The table does not promise arbitrary $k,b$ in each row. A fixed local constituent is counted once per admitted word, not once per self-intertwiner.

## 5. The double row

Let $X$ correspond to the normalized $x$ and $\xi=X\nu^{-1/2}$. This is a unitary character restricting to the quadratic character on the base. The norm identity and the odd angular exponent give the restriction. Take the split Langlands quotient and at nonsplit finite places the quotient Q except on a finite set $S$ where the supercuspidal member T is chosen. Use the actual global Hecke root number, including the ramified place. The criterion is
$$
                       (-1)^{|S|}=-W(\xi).
$$
There is always a choice of $S$ of the required parity, since a single inert prime can change it. Each admitted $S$ gives one irreducible restricted tensor, once. See the [dyadic example](FIELD-CUT-SU3-ASSEMBLY-REFEREE.md#5-double-row-and-an-actual-dyadic-switch) for two different switches at the same support. All other choices give zero. There is no lost local determinant orbit: the singleton and the two norm shifts distinguish the three entries in Q, and the singleton and Deligne block distinguish the two parts in T. A preserving translation fixes the singleton, hence is trivial. An ordinary rank change cannot be a determinant twist. At split places the different absolute values exclude self-translation as well. The product formula and multiplicity-one statement are the [double-string review, §§3–5](FIELD-CUT-U3-WU-REFEREE.md).

## 6. Two different uniqueness questions

**Support.** Every occurring $H$-tensor occurs under some upstairs representation by density of restrictions. Two such choices must agree projectively at good split places. By the [three-dimensional rigidity lemma](FIELD-CUT-SU3-SPECTRAL-REFEREE.md#1-projective-agreement-with-components) they give one section up to conjugacy. Its proof applies to all three rows: it uses semisimplicity and regular labelled weights, not bounded complex absolute values. Conversely the lift ambiguity in §3 changes the representative upstairs by an automorphic determinant twist and hence leaves the restricted functions unchanged. This proves that the three tables and tests count in the full spectrum, rather than one arbitrarily fixed central channel.

**Ordinary monodromy.** On the double row put $a_S=\prod_{p\in S}p$ and let $V_S$ be the Kummer extension of $1$ by $e$ for $a_S$. An explicit representative with the required ordinary standard WD restrictions is
$$
                     1\oplus xe^{-1} V_S|_{\Gamma_E}.
$$
At primes of $S$ valuation is nonzero even after ramified base extension. Elsewhere it is zero. The Kummer monodromy test holds also at $\ell$, so the marked double is a Deligne block precisely at $S$. The determinant pairing with the conjugation adjustment is symmetric as in [Central U3, §6](FIELD-CUT-CENTRAL-U3.md). For $|S|\ge2$ one can already vary the nonzero valuation coefficients up to common scalar in this separated Kummer family. These are not extra automorphic copies. This optional realization is neither canonically determined by the tensor nor an assertion of a unique motive.

## 7. Minimal checks

* $\{e,1,e^{-1}\}$ and $\{e^2,1,e^{-2}\}$ both have distinct weights and admit involutory symmetric coset data. The former must give one trivial tensor, the latter none. Any purely regularity-based inverse fails.
* On the double row changing a single nonsplit place reverses the parity decision without changing cofinite support. Changing two preserves admission but changes ordinary WD at both.
* For three lines and two moving places the counts are three at zero and two at every nonzero target. For a binary block and singleton they are five and four. In particular a naked section cannot be a label for a unique tensor.
* No table entry treats the three-dimensional semisimple arithmetic support as a nonsplit extension. Doing so would erase the distinction in §6 or count the Kummer choices twice.
