# Split prime-power SL packets in Lean

## Checked result

This independent module proves the trace reconstruction and quotient factorization in §§2.1–2.2 of *Alternating commutator forms and cuspidal multiplicities for split SL*, together with the numerical product identity of (7). It also proves equality of kernels in the inversion case with a stated witness.

The declarations live in `ReductiveReciprocity.PrimePower`. Import `ReductiveReciprocity.SplitSLPrimePower` directly. The patch adds files to `lean/reductive-reciprocity` and leaves the aggregate import file unchanged. It uses only five Mathlib imports. It requires no automorphic formalization.

### 1. Linear algebra

For a field $K$, a $K$-module $M$ with additive group, and a finite index type $I$, let $a_i$ be vectors and $e_i$ linear forms with $e_j(a_i)=d\delta_{ij}$ and $d\ne0$ in $K$.

* `independent_of_pairing` proves linear independence without a dimension hypothesis.
* `basis_of_pairing` and `reconstruct` assume $I$ nonempty and $\#I=\operatorname{finrank}_K M$. They construct a basis with the given vectors and prove $x=\sum_i(e_i(x)/d)a_i$.
* `matrix_basis` and `matrix_reconstruct` specialize to units $A_i$ of the square matrix algebra indexed by a finite type $N$ with decidable equality. Write $n=\#N$. Assume $n\ne0$ in the field, $\#I=n^2$ and $\operatorname{tr}(A_i A_j^{-1})=0$ for $i\ne j$. The diagonal value $n$ is proved from invertibility. For every matrix $X$ the checked expansion is
  $$
  X=\sum_i\frac{\operatorname{tr}(X A_i^{-1})}{n}A_i.
  $$
* `matrix_scalar` takes a distinguished slot $o$ with $A_o=1$. Vanishing of the trace tests against every other slot implies $X=(\operatorname{tr}(X)/n)I_n$. The test matrix need not be invertible.

### 2. Actual projective quotient

`Projective N K` is the quotient of matrix units by the explicitly defined normal subgroup of invertible scalars. The module proves independence of trace vanishing from the representative.

Let $q:\Gamma\twoheadrightarrow P$ be a surjective group homomorphism, $V\le P$ a finite subgroup of cardinality $n^2$, and $\rho:\Gamma\to\mathrm{PGL}_n(K)$ a homomorphism. Assume $N$ nonempty and $n\ne0$ in $K$. The hypothesis `TranslationTraceZero` requires that for every $g$ with $q(g)\in V\setminus\{1\}$ there exists a trace-zero representative of $\rho(g)$. The groups $\Gamma,P$ may be infinite. The proof chooses normalized lifts as a set and does not require any linear lift of the homomorphism or a multiplicative section.

* `trace_ratio` deduces the off-diagonal trace tests on arbitrary lifts.
* `ker_le_of_trace_zero` proves $\ker q\subseteq\ker\rho$.
* `factor_of_trace_zero` proves the existence of a **unique group homomorphism** $\tau:P\to\mathrm{PGL}_n(K)$ with $\tau\circ q=\rho$.
* `ker_eq_of_inversion` gives $\ker\rho=\ker q$ when one supplies $v\in V$ with $v^{-1}\ne v$ and $yvy^{-1}=v^{-1}$ for every $y$ outside $V$. In the odd-prime inversion group any nonidentity translation supplies this witness. The formal lemma states the witness explicitly.
* `factor_primePower` uses characteristic zero, $p>0$, matrix index type $\mathrm{Fin}(p^r)$ and a type equivalence $V\simeq(\mathrm{Fin}(2r)\to\mathrm{Fin}(p))$. This lemma needs only the size of the translation subgroup. The group-theoretic proof does not require that $p$ be prime.

The derivation of trace vanishing from density-one Frobenius data, the alternating-form classification, the simultaneous lifting group, Galois realization and all automorphic theorems remain outside these Lean statements. No global theorems are added as axioms.

### 3. Product and finite computations

`altCount` is the numerical expression
$$
 A_p(r)=p^{r(r-1)}\prod_{i=0}^{r-1}(p^{2i+1}-1).
$$
`altCount_zero`, `altCount_succ` and `count_eq_product` prove the base value one, the recurrence
$$
 A_p(r+1)=p^{2r}(p^{2r+1}-1)A_p(r),
$$
and uniqueness of any sequence satisfying those equations. The three named numerical theorems give $2,468,9{,}173{,}736$ at $p=3$ and $r=1,2,3$. The test module checks three additional cases and specializes both the basis and quotient statements to degree nine.

The formal numerical results concern the product. The general identification with the cardinality of nondegenerate alternating forms is proved in the mathematical manuscript. The separate standard-library Python check performs finite field rank enumeration in six cases, reconstructs all 468 degree-nine forms, and checks their span, 25,272 commutator columns, 75,816 translation and reflection trace/order cases and 472,392 multiplication-law columns. These external computations are independent of Lean's proof terms.

## Pin and replay

* Lean 4.19.0 release, commit prefix `6caaee842e94`
* Mathlib `c44e0c8ee63ca166450922a373c7409c5d26b00b`
* A prepared project with `lean-toolchain`, `lake-manifest.json`, dependency Git checkouts and their compiled Lean caches
* Python 3.9 or later and Git

The replay uses the pinned project only to supply dependencies. It checks the toolchain, compiler commit prefix, Mathlib pin and every package HEAD in the manifest. It copies the two Lean files and the finite test to a new temporary directory, compiles the standalone module, imports it from the tests and checks every printed axiom list against the allowlist. It then runs the Python arithmetic checks. It performs no Lake build, cache download or repository modification. Cached dependencies are trusted as supplied and are not rebuilt from source.

From the project directory after applying the patch in a private checkout, run

~~~sh
python3 replay_split_sl_prime_power.py
~~~

For a separate source directory, including the unpacked replay bundle, use

~~~sh
python3 lean/reductive-reciprocity/replay_split_sl_prime_power.py \
  --project /absolute/path/to/prepared/lean/reductive-reciprocity \
  --lean /absolute/path/to/lean-4.19.0-linux/bin/lean
~~~

The script prints file digests and the complete dependency audit. The reference replay covers all 34 named declarations, including definitions and the normality instance, and reports only `propext`, `Classical.choice` and `Quot.sound`. There are no placeholder proofs, native decision procedures or added axioms. The arithmetic values are kernel-checked by rewriting the recurrence and definitional reduction. No timeout, heartbeat or recursion limits are raised.
