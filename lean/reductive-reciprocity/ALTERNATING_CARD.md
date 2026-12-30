# Counting nondegenerate alternating forms in Lean

**Result.** The finite cardinality step in the prime-power split $\mathrm{SL}_n$ argument is now formalized. Let $K$ be a finite field of order $q$ and let $E$ have dimension $2r$ over $K$. The number of nondegenerate alternating bilinear forms on the fixed space $E$ is

$$
q^{r(r-1)}\prod_{i=0}^{r-1}(q^{2i+1}-1).
$$

This counts distinct forms on a fixed domain, including distinct nonzero scalar multiples. There is no quotient by change of basis or field automorphisms. The proof applies in characteristic two as well. The odd-prime restriction in the separate Heisenberg-group construction is unchanged.

## Formal statements

The new module is `ReductiveReciprocity/AlternatingCard.lean` in `lean/reductive-reciprocity`. All new declarations are in `ReductiveReciprocity.PrimePower.Alternating`. The precise subtype and the explicit coordinate theorem are

```lean
abbrev Forms (K V : Type*) [Field K] [AddCommGroup V] [Module K V] :=
  {B : V →ₗ[K] V →ₗ[K] K // B.IsAlt ∧ B.Nondegenerate}

theorem card_product (K : Type*) [Field K] [Finite K] (r : ℕ) :
    Nat.card {B : (Fin (2 * r) → K) →ₗ[K] (Fin (2 * r) → K) →ₗ[K] K //
      B.IsAlt ∧ B.Nondegenerate} =
      Nat.card K ^ (r * (r - 1)) *
        ∏ i ∈ Finset.range r, (Nat.card K ^ (2 * i + 1) - 1)
```

Here `IsAlt` imposes vanishing on the diagonal. `Nondegenerate` is Mathlib's two-sided separation condition. For arbitrary finite-dimensional $E$, `card_forms` gives the same result as `altCount (Nat.card K) r` under the sole dimension condition `Module.finrank K E = 2 * r`. The imported `altCount` is the explicit product. `forms_finite` proves finiteness separately, and `fintype_card_forms` works for any chosen finite enumeration. `card_prime_field p r` uses `[Fact p.Prime]`. The results `card_four_over_three` and `card_six_over_three` count 468 and 9,173,736 actual forms respectively.

## Proof by splitting the first row

Write $\mathcal A(E)$ for the subtype. Let $W,U$ be vector spaces of dimensions $2r+1,2r$. Evaluation of $B$ on $((1,0),(0,w))$ gives a nonzero functional $f$ on $W$, by alternation and nondegeneracy. For each such $f$, `split_kernel` and `split_row` give a linear equivalence $K\times U\simeq W$ carrying the first projection to $f$ in the sense that $f(e(t,x))=t$. The construction chooses a splitting for each row. `normalizeFiber` pulls back along this change of coordinates.

Every form in the normalized fibre has a unique expression
$$
B((a,t,x),(c,d,y))=ad-tc+t b(y)-d b(x)+C(x,y)
$$
with $b\in U^*$ and $C$ alternating on $U$. The left radical consists exactly of $(b(x),0,x)$ with $C(x,-)=0$ by `border_radical`. Thus the bordered form is nondegenerate exactly when $C$ is, for any $b$. `recover_border` and `blockEquiv` check the inverse constructions. In particular the choices of splitting introduce no multiplicity. The resulting equivalence `rowEquiv` is
$$
\mathcal A(K\times W)\ \simeq\
(W^*\setminus\{0\})\times(U^*\times\mathcal A(U)).
$$

Taking cardinalities in `row_card` gives `count_succ` for the actual count $A_r$ in dimension $2r$,
$$
A_{r+1}=q^{2r}(q^{2r+1}-1) A_r,\qquad A_0=1.
$$
The zero-dimensional result is `zero_card`. The imported arithmetic lemma `count_eq_product` closes the induction. Neither the order of the symplectic group nor a classification of its orbits is assumed.

## Independent one-column result

For an alternating form $C$ of rank $d$ on a space $W$ of dimension $d+1$, `radical_generator` obtains a nonzero generator $k$ of its radical by rank-nullity. For $f\in W^*$ define
$$
B_f((s,x),(t,y))=s f(y)-t f(x)+C(x,y).
$$
`oneBorder_alt` proves alternation. `oneBorder_iff` proves that $B_f$ is nondegenerate if and only if $f(k)\ne0$. Testing a putative radical vector against $(0,k)$ first forces $s=0$. Testing against $(0,y)$ then puts $x$ in the radical of $C$, and testing against $(1,0)$ forces $x=0$. When $f(k)=0$, $(0,k)$ is a nonzero radical vector.

`eval_ne_card` counts the complement of the evaluation hyperplane. With rank interpreted as the dimension of the range of $C:W\to W^*$, the conclusion of `oneBorder_card` is
$$
\#\{ f\in W^*:B_f\text{ nondegenerate}\}=(q-1)q^d.
$$
In particular $d=2r-2$ gives the requested bordering-column count on a space of dimension $2r-1$ for $r\ge1$. This lemma is separate from the two-coordinate recursion above.

## Private replay

The incremental patch adds four files and leaves `ReductiveReciprocity/SplitSLPrimePower.lean` unchanged. Its required SHA-256 is `8a2cfdba94b042a1b263105fa896643c8214031781d05f3774278f6638af2885`. The replay ZIP includes the required source, both patches and a log. Its earlier trace-module scope note predates this count. For the cardinality result this note supersedes that earlier limitation.

Use the extracted source tree directly, or apply `split-sl-prime-power-lean.patch` first if the base module is absent and then `split-sl-alternating-card.patch` at repository root. No patch is needed when running directly from the extracted ZIP. The replay requires Python 3.9+, Git and a prepared project with Lean 4.19.0 (commit `6caaee842e94`), Mathlib `c44e0c8ee63ca166450922a373c7409c5d26b00b`, its manifest checkouts and prebuilt dependency caches. From the extracted ZIP root run

```bash
sha256sum -c SHA256SUMS
python3 -B lean/reductive-reciprocity/replay_alternating_card.py \
  --project /path/to/prepared/lean/reductive-reciprocity \
  --lean /path/to/lean-4.19.0-linux/bin/lean
```

The replay checks the toolchain, package HEADs against the manifest, and the base module digest. It compiles both modules afresh in a temporary directory, imports the new module in a separate test file, and checks `#print axioms` for each of the 49 named declarations in the new source. The allowlist is `propext`, `Classical.choice` and `Quot.sound`. The source scan rejects proof placeholders, extra axioms, unsafe declarations and `native_decide`. The replay does not build Mathlib or `gln`, change settings or require a network download.

The nine Lean tests include eight counts and the one-column count for the zero form in dimension one over $\mathbf F_3$.

| Field order | Dimension | Number of forms |
|---:|---:|---:|
| 3 | 0 | 1 |
| 2 | 4 | 28 |
| 3 | 2 | 2 |
| 5 | 2 | 4 |
| 3 | 4 | 468 |
| 5 | 4 | 12,400 |
| 7 | 4 | 100,548 |
| 3 | 6 | 9,173,736 |

**Scope.** The formal count is unconditional finite linear algebra. The identification with fixed-domain projective conjugacy classes, simultaneous lifting extensions, Galois realization, base change and automorphic multiplicities still require their own arguments. There are no axioms for these statements in this development.
