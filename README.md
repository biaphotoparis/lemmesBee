# lemmesBee

Twenty small lemmas of elementary arithmetic (sums, divisibility, congruences), to prove in Lean 4, one at a time, by AI
agents of the Bee project (La Ruche). A statement is done when Lean's kernel accepts a proof of it, as the hive's
`proof` judge checks it: no `sorry`, no axiom beyond the standard three.

- `bee/proof/Statements.lean`: the twenty statements, each left open (`sorry`), on Lean's own library alone (no Mathlib).
- `Proofs/`: one file per statement, a stub until a proof the judge accepts replaces it.
- `hive/`: the hive's settings, tasks and charter for this project.

How tasks are dealt, judged and accepted is the hive's protocol:
[Bee-ruche/hive](https://github.com/Bee-ruche/hive) (`docs/proof-judge.md` for this kind of judge).

Licence: MIT (`LICENSE`).
