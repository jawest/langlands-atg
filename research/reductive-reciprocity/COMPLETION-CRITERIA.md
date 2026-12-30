# Completion contract: arithmetic Langlands for connected reductive groups

This is the stage-1 acceptance contract for the roadmap in the [root README](../../README.md). It defines what the completion meters mean. It is a research target, **not** an assertion that this general correspondence has already been proved.

## 1. Target and permitted inputs

The project aims at a **number-field arithmetic Langlands correspondence for every connected reductive group**, initially conditional on the precise classical interpretation of the pinned `constantterm/gln` GL statements and already established mathematical results. The final theorem must specify a uniform category of arithmetic automorphic data (including the appropriate algebraicity normalization) and admissible geometric global L-parameter data, with the correct notions of isomorphism, local relevance and enhancement. The theorem should cover every allowed object of that category, not just regular, globally generic, absolutely irreducible, split or endoscopic examples. It does not purport to settle nonalgebraic analytic Langlands, the whole unrestricted analytic correspondence, or the function-field theory.

Because general groups have parameter and packet ambiguities, a naive one-to-one matching of unmarked parameters with individual cusps is **not** the target. The final formulation must account for actual occurrence, packet structure and multiplicities and for the distinction between semisimple WD and genuine nonsemisimple geometric data. If the target needs Arthur data, a central extension or a refined parameter, state it and prove the comparison; do not silently drop examples that invalidate a simpler formulation. A counterexample to naive uniqueness is progress toward the correct statement, not completion on its own.

Permitted as assumptions in stage 1: the named pinned arithmetic GL statements and precisely identified, established theorems with verified hypotheses. A new conjectural transfer, unresolved Selmer vanishing, hypothetical stabilization, or an unproved local compatibility/packet assertion is an **open gate**, not an accepted black box. Source-level and classical-statement interpretation of the GL input must be documented. Stage 2 replaces external mathematical assumptions by their own formal proofs and verifies the integrated development; it is a separate milestone.

## 2. Required evidence to close a family

For each table row a closure dossier must demonstrate all of the following, without restricting the target after seeing the proof:

| Test | Pass condition |
|---|---|
| **Domain and coverage** | State the full intended family, ranks, number fields, algebraicity conventions and relevant forms. Every case in that target is covered, including singular or nonregular, reducible, nongeneric and noncuspidal/residual/induced data where they belong to the arithmetic formulation. Show any excluded data are outside that formulation rather than simply unproved. |
| **Two directions** | Construct actual relevant automorphic realizations from every admissible parameter and recover arithmetic global parameters from every allowed automorphic datum; prove both directions, not merely formal invariant theory, expected transfers or prescribed unramified eigenvalues. |
| **Local-global compatibility** | Establish the precise all-place compatibility, including ramified and archimedean places, places above the coefficient prime, local relevance, full WD with monodromy, all twisting normalizations, and any joint invariant needed for connected conjugacy. Where a naive WD assertion is false, prove the correct replacement and account for the known counterexamples. |
| **Packets and multiplicity** | Prove actual global occurrence and the exact equivalence, ambiguity, enhancement/packet and multiplicity rule required by the statement. Distinguish genuine packet members from formal candidates and weak Satake shadows. |
| **Dependencies** | List the exact imported GL clauses and every established external theorem used, with their hypotheses discharged. All new bridge arguments, not just examples or necessary conditions, are proved and independently reviewed. |
| **Lean** | State the full precise downstream theorem, instantiate the actual pinned inputs with an audited interface, formalize every downstream argument, and verify pinned builds, regression/semantic tests and an axiom/dependency audit. No sorry/admit, unapproved new axioms, undefined objects or vacuous substitutes for the claimed statement. |

The first five tests are necessary for **full mathematical case closure**. The sixth is necessary for the full stage-1 Lean closure. A group-specific theorem proved on a restricted locus may be substantial, yet it stays in the scoped or partial column until every missing part of the intended case has been discharged. Each promotion requires links to the exact theorem statements and proof dossier; estimate percentages, finite calculations or external model claims never qualify by themselves.

## 3. Exhaustive general reduction (the last row is essential)

Even if the individual rows are closed for their intended families, the overall theorem cannot be inferred merely by checking their boxes. The final row must provide an exhaustive argument for an arbitrary connected reductive group:

* account for every simple root datum and isogeny type, all forms and Galois diagram actions (including outer type A/D/E6, triality, all inner exceptional forms and any low-rank degeneracy);
* include tori using the actual classical global/local class-field-theoretic correspondence, including its known localization ambiguities; include products and restriction of scalars over the appropriate extensions;
* prove effective descent and ascent through central isogenies, z-extensions and arbitrary, possibly coupled centers, including rational/adelic image constraints, obstructed geometric lifts, nontrivial central twists, exact local/global equivalence and the correct non-naive multiplicity statement;
* show the required automorphic transfer, occurrence, local packet matching and arithmetic normalization survive those reductions, rather than assuming that a formal group decomposition is a reciprocity theorem;
* conclude a single explicit, checked theorem for all groups, using closed case dossiers or a proved general argument that supersedes them. Link it from the final row.

## 4. When the meters may be complete

**Scope:** a record of what is actually proved, independent of full-case readiness. `s` is a scoped theorem; `+` partial automorphic occurrence; `:` recognition; `~` review; `.` not started.

**Full:** `#` means the first five acceptance tests are fulfilled for the entire intended family and linked in its closure dossier. An upstream assumption is not counted. The final row can be marked `#` only after the general reduction/conclusion above is proved; a proof by a uniform theorem can discharge many rows together.

**Lean:** `▒` marks checked pieces only; `█` requires a full closed downstream case with the actual Lean theorem and verification artifacts. No symbol for completion is awarded by a narrower result, a mock interface or an abstract adapter.

**Stage 1 is complete only when every counted Full and Lean cell is closed, the upstream interface is verified for the conditional theorem, and the final assembly theorem itself is checked.** Stage 2 self-contained upstream and external proof integration remains separate. This criterion can be refined as the general mathematical formulation improves, but changes to the target itself should be explicit and reviewed, not used to turn open cases into completed ones.

