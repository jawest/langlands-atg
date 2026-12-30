# Standard monodromy matrices

The two self-contained replay archives use Lean 4.19.0 (6caaee842e94) and Mathlib v4.19.0 (c44e0c8ee63ca166450922a373c7409c5d26b00b). The source files here are byte-identical to their archived copies. KummerShort imports KummerRanks. The base file is unchanged in both archives.

1. Extract [the two-factor audit](G2-Kummer-Lean419.zip) and [the short-factor audit](G2-KummerShort-Lean419.zip) into separate directories.
2. In each directory verify the manifest with `sha256sum -c SHA256SUMS`.
3. From a populated package with those dependencies run `lake env bash /absolute/path/to/unpacked/replay.sh` for each archive. See the two archive READMEs for details and environment alternatives.

The original logs report kernel replay for 42 and 14 logical declarations respectively, including generated helpers. They list the excluded unsafe compiler artifacts. Both axiom audits report only propext, Classical.choice and Quot.sound. These proofs establish the indicated linear maps, their rank profiles and the block-count equations. The identification of those maps with arithmetic monodromy and the packet arguments are mathematical inputs outside Lean.
