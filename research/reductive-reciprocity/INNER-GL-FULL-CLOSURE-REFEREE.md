# Referee report: inner GLₘ(D) full-closure draft

*Checkpoint 1 (work in progress).* This reviews [INNER-GL-FULL-CLOSURE-DRAFT.md](INNER-GL-FULL-CLOSURE-DRAFT.md) at `6246cf6` against [COMPLETION-CRITERIA.md](COMPLETION-CRITERIA.md) and [PGL-FULL-CLOSURE.md](PGL-FULL-CLOSURE.md).

Status so far:
- The primary-source hypotheses have been checked: Badulescu–Renard §§1, 3–7, 13, 15 and 18; Badulescu §§2–3 and 5.2; Langlands *Notion*; Sécherre U0; ABPS §2; Buzzard–Gee §5.
- The independent checks in [`checks/check_inner_gl_full_referee.py`](checks/check_inner_gl_full_referee.py) pass.
- No fatal gap has been found in Theorems A and B, §§4–7.
- Three statements needed for parity with the PGL acceptance are missing from the draft. Each has a proof, written up in the final report:
  - the standard (isobaric-analogue) representative;
  - the archimedean complex-conjugation comparison;
  - a canonical archimedean normalization of the attachment.

The final report replaces this checkpoint.
