# Which stabilization input is actually needed for classical reciprocity?

**Source guide, 31 December 2026.** The mathematical claims of the two recent WFL preprints are cited as external inputs, not independently reproduced or Lean-checked here. This guide records the precise source chain and prevents each group-specific proof from reopening the same question. It does not promote any completion meter.

## 1. One conceptual distinction

Arthur's classification organizes the *actual automorphic discrete spectrum* of quasi-split classical groups by global Arthur parameters, with local packets and a multiplicity rule. Arithmetic reciprocity must then relate those data to geometric Galois objects. These are distinct tasks: even a complete automorphic classification does not by itself produce the arithmetic Galois representations, compare their ordinary Weil–Deligne monodromy to every individual packet member, or prove that a prescribed nonsemisimple geometric extension occurs.

The stabilization question sits on the first side. The recent external progress is that the previously conditional input to the classical automorphic classification now has a claimed proof. Using it in this repository requires stating the precise theorem being imported and checking its applicability to the group in question.

## 2. The dependency chain

| Step | Source and precise location | Role |
|---|---|---|
| Non-split weighted fundamental lemma (WFL) for Lie algebras; nonstandard WFL | [Cass Halleck-Dubé, arXiv:2611.26750v1](https://arxiv.org/html/2611.26750v1), Theorems 16.6 and 17.9 | Equal-characteristic local statements under the manuscript's good-characteristic hypotheses. |
| Mixed characteristic comparison | Waldspurger [Wal09], §§7.3, 8.7 as identified in HD26 §1.14 | Transfers the orbital-integral statements to characteristic zero at allowed residue characteristics. |
| Group-level twisted WFL | Waldspurger, *À propos du lemme fondamental tordu* (2011), Théorème 3.8, as cited in HD26 §§1.1, 1.14 | Uses **both** Lie-algebra results. |
| Stabilized trace formula | Mœglin–Waldspurger, *Stabilisation de la formule des traces tordue*, vols. I–II (2016), Book X; see HD26 §1.14 | Needs TWFL at the hyperspecial places outside a finite set. |
| Remaining local interchange/packet conditions | [Atobe–Gan–Ichino–Kaletha–Mínguez–Shin, arXiv:2410.13504](https://arxiv.org/abs/2410.13504) | Co-tempered packets and local intertwining relations required to finish the Arthur–Mok classification, reducing its remaining assumption to TWFL. |

A useful feature of the final two steps is that the classification need not await a version of TWFL valid in every residue characteristic. For a fixed global datum, enlarge the finite exceptional set to include the places at which the WFL hypotheses fail. The global argument uses the hyperspecial identity only elsewhere. This is the explicit rationale of [HD26 §1.14](https://arxiv.org/html/2611.26750v1), including the reference to MW Book X. It does **not** prove the small-residue-characteristic local TWFL as an isolated assertion.

**Status:** The source chain, theorem locations and authors' stated implications have been checked against the cited preprints. It is not an independent verification of each proof, a formal integration of them, or a claim of acceptance by the entire mathematical community.

## 3. A second approach to the geometric step

[Léo Gratien and Xavier Pigé, arXiv:2612.33495v1](https://arxiv.org/html/2612.33495v1), submitted 20 December 2026, develops a \(p\)-adic integration route to the underlying global geometric identities. Compare §1.4.2, Theorems 6.14–6.15, Corollaries 7.5–7.7 and Remark 7.8.

The comparison is important:

- It supplies a different proof at the level of the global stabilization identities and relaxes the good-locus restriction there.
- It relies on Halleck-Dubé for the quasi-split truncated Hitchin geometry, and uses the existing point-count/orbital-integral dictionary and descent steps. It is therefore **not a second independent end-to-end proof** of the entire classification.

For accurate exposition, HD26 Theorem 1.2 gives properness of the Hitchin map with smooth source and target, not smoothness of the map. The globalization degree condition is stated in §16.6.4. These details matter because smoothness of the total space cannot be substituted for smoothness of every fibre.

## 4. What to reuse in the group dossiers

- For split odd special orthogonal and quasi-split classical groups, keep Arthur/Mok and the above source chain as one explicit shared dependency; do not introduce an unnecessary new TWFL-for-all-small-primes hypothesis.
- For GSp₄, separately check the extensions in Gee–Taïbi's multiplicity theorem and its particular local/central-character conventions. Covering the corresponding quasi-split classical groups is not automatically every similitude-group statement.
- For arbitrary inner forms, exceptional groups and arbitrary coupled centers, check the relevant inner-form stabilization, transfer, and packet theorems individually. In particular this guide does not remove the independently listed ordinary exceptional transfer and synchronization hypotheses in [the F₄ integral bridge](f4-integral-bridge.md).
- For the arithmetic project, the GL input is still the pinned [constantterm/gln statements](https://github.com/constantterm/gln/tree/9924a353b78b2920c20fdf585ae0e302d6206451). The transfer from the automorphic classification to geometric parameters and full ordinary local matching is our separate mathematical work. The classification and its upstream dependencies are not Lean formalized by this guide.

An expanded source trail is in §2.3 of the [odd-SO review dossier at bc09fea](https://github.com/jawest/langlands-atg/blob/bc09fea1dc9e746e7fdff6ffd7b5b0155c07135b/research/reductive-reciprocity/SPLIT-ODD-SO-ARTHUR-CLOSURE.md#23-primary-source-stabilization-chain-and-comparison-with-gratienpigé). Its remaining arithmetic and local-induction gates remain under review.
