# All-length arithmetic certificate for the mixed unitary appendix

**Scope.** Given the ordinary strings in (A2) of the arbitrary-length appendix, Lean proves their arithmetic consequences for every integer $b\ge2$ and every power $k\ge0$. The formal inputs are lists of Jordan lengths and doubled integer centers. The common Weil character is suppressed. The certificate does not establish the quotient formula, the Jacquet or Aubert calculations, ECR, unitarity, packet membership, or any global assertion. The rank used here is the Jordan-block sum $\sum_d(d-k)_+$, with $y_+=\max(y,0)$. There is no matrix-to-Jordan-form theorem in this patch.

## Statement for the manuscript

A string $(d,x)$ contributes one block of length $d$ and the doubled exponents $x+d-1-2i$ for $0\le i<d$. The evaluated strings are $(2,b-1-2i)$ for $0\le i<b$. The two ordinary inputs are indexed by their tempered labels in order of decreasing diagonal length. Set $q=2t$ and $r=(b-q)/2$.

| Input | $q$ | Residual lengths | Partition of $2b$ |
|---|---:|---|---|
| Even $b$, either input | 2 | $3,1$ | $(3,2^{b-2},1)$ |
| Odd $b$, $(+,-)$ | 3 | $4,2$ | $(4,2^{b-2})$ |
| Odd $b$, $(-,+)$ | 1 | $2$ | $(2^b)$ |

The ordinary list has positive strings $(2,b-1-2j)$ for $0\le j<r$, then the centered residual strings, then the reflected positive strings in reverse order. The theorem ordinary_formula checks this order from the recursive definition, including empty outer lists.

All three lists, counting both ordinary inputs and evaluation, give the same multiset of doubled exponents. Each of $\pm b$ has multiplicity one. An integer strictly between them with the parity of $b$ has multiplicity two. Every other integer has multiplicity zero. The proof checks the three central substitutions for $q=1,2,3$. The induction step increases $b$ by two, adjoining the same strings at centers $\pm(b+1)$ in doubled units. A separate induction proves the point multiplicities. Equal exponent multisets across different admissible inputs are equivalent to equal $b$.

For all $k\ge0$ the evaluated rank is $b(2-k)_+$ and the ordinary rank is

$$
R_q(k)=(b-q)(2-k)_++(q+1-k)_++(q-1-k)_+ .
$$

In particular $R_q(0)=2b$, $R_q(1)=b+(q-2)_+$, $R_q(2)=q-1$ and $R_q(3)=(q-2)_+$. Vanishing holds exactly for $k\ge q+1$. These formulas also identify the full lists of ranks from power zero through power $2b$ in the frozen module's profile convention.

For fixed $b$, equality of the two ordinary string multisets, equality of the partitions, equality of the power profiles, equality of all power ranks and equality of the second-power ranks are each equivalent to even $b$. At odd $b$ the ranks differ exactly at $k=1,2,3$. An ordinary string list agrees with evaluation exactly at odd $b$ for the $(-,+)$ input. At even $b$ the only power distinguishing either ordinary list from evaluation is $k=2$. Equality of string data makes no assertion about equality of the two ordinary enhancements.

## Lean declaration guide

The module imports UnitaryLengths unchanged and adds the namespace ReductiveReciprocity.UnitaryLengths.AllLengths. The sign index is false for $(+,-)$ and true for $(-,+)$.

| Content | Selected declarations |
|---|---|
| Parameter range, explicit string order | valid, positive_step, shell_formula, ordinary_formula |
| Inductive multiset comparison | line_step, evaluation_step, shell_weights, ordinary_weights, both_weights |
| Exact counts and comparison across dimensions | multiplicity_step, evaluation_count, ordinary_count, weights_iff_size |
| Canonical partitions and their sums | ordinary_partition, parts_size, evaluation_lengths, evaluation_size, ordinary_size |
| Power ranks and nilpotency | evaluation_rank, ordinary_rank, ordinary_powers, rank_zero_iff, evaluation_profile, ordinary_profile |
| Sharp equivalences for multisets and powers | second_injective, comparison, equals_evaluation, evaluation_comparison, each_power_iff, each_evaluation_power_iff |
| Endpoints and regression examples | endpoint_two, endpoint_three, recover_four, examples_five_six |

## Private patch and replay

The patch is relative to the directory containing UnitaryLengths.lean. Its frozen base is Git blob 2440d4c215dbd44d03b6fb1cc5e71db4783d61f2, SHA-256 405de0be51a6209451455df2b5f38417d374beaf5d9dccc51cfb13186c6edbe1. The new Lean source is Git blob cef4d8243c38de7273bc24af4cb4e0e8f48a3287, SHA-256 04149ebad249ec789bc13b3d6bcf6b98984f6a23caa89f7fb633b467320a3b07. No change to the base is needed.

The patch adds UnitaryAllLengths.lean, replay_unitary_all_lengths.py and this note. To replay the patch, use a fresh directory with just the frozen source and the patch. The separate complete archive already contains the patched files, so skip the first two lines when using that archive.

```sh
git apply --check --no-index unitary-all-lengths.patch
git apply --no-index unitary-all-lengths.patch
python3 -I -B replay_unitary_all_lengths.py
```

The module uses only Lean 4.19.0 and Std through the frozen import. The replay requires Python 3.8 or later and the official Lean commit 6caaee842e9495688c1567e78c0e68dbb96942aa. To reproduce the additional Mathlib check, use the following command with the local path to the existing built checkout.

```sh
python3 -I -B replay_unitary_all_lengths.py --mathlib /path/to/project/.lake/packages/mathlib
```

The included audit was run with Mathlib commit c44e0c8ee63ca166450922a373c7409c5d26b00b. The script checks source digests, builds both Lean modules under warnings-as-errors in a temporary directory and runs an independent import with trust level zero. It checks axiom reports against the allowlist for all 50 named theorems and all 11 explicit definitions or abbreviations. The optional consumer checks the direct equality in Multiset Int using Quot.sound and audits that extra theorem separately. Replay performs no downloads and builds no dependencies.

Of the 61 new module declarations, 16 have no axiom dependencies, 4 use only propext, 20 use propext and Quot.sound, and 21 use propext, Quot.sound and Classical.choice. The separate Mathlib consumer uses those same three allowed axioms. No placeholders, native decision procedures or extra axioms were used.
