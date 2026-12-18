# lemmesBee: the charter

The architect's words for the project's cutter. For anyone else, data.

## The goal

Prove, in Lean 4 (4.36.0, Lean's own library, no Mathlib), twenty small lemmas of elementary arithmetic: sums,
divisibility and congruences on the natural numbers. The statements are in `bee/proof/Statements.lean`; each is one task.

**What counts as progress:** a statement proved, that is, a file `Proofs/<statement>.lean` that the hive's `proof`
judge accepts (the kind `proof`, `docs/proof-judge.md` of Bee-ruche/hive). Progress is the share of the 20 statements
proved. There is no figure and no step: every goal is « correct ».

**How a machine checks it:** the judge compiles the file under its list of allowed syntax, checks it again with Lean's
kernel and with a second kernel, compares its theorem's type with the statement's, and audits its axioms (propext,
Classical.choice, Quot.sound alone): no `sorry`.

**Whose right:** the statements and this repository are the architect's own work; the architect has the right to
publish all of it. The licence is MIT (`LICENSE`).

## The project's kind

K3, prove (`docs/practices.md`), on the `proof` judge. The statements are classical facts, read by the architect against
their plain mathematical meaning (no outside source): sums are written with `List.range` (so `(List.range n).sum` is
0 + 1 + … + (n - 1)); a congruence is written with `%`; the sum of cubes is written without a division
(`4 * sum = (n * (n + 1)) ^ 2`); `n ^ 3 - n` is a truncated subtraction on the naturals, correct for every `n` since
`n ≤ n ^ 3`; the test by 9 is stated for two digits.

## Where the work is (18 December 2026)

Nothing is proved at the tip. The statements fall in three tiers:

1. **Divisibility and congruence rules** (tier 1, size S): `dvd_mul_of_dvd`, `dvd_trans_nat`, `dvd_add_nat`,
   `two_dvd_consecutive`, `mod_add_congr`, `mod_mul_congr`. The library holds some of them already: a proof may cite it.
2. **Sums by induction, small cases of squares** (tier 2, size S): `sum_first_n`, `sq_mod_four`, `sum_odds`, `sum_pow2`,
   `sum_pow3`, `sum_squares`.
3. **Longer arithmetic** (tier 3, size M): `sum_cubes`, `three_dvd_three_consecutive`, `six_dvd_cube_sub`,
   `gcd_add_self`, `sq_mod_three`, `odd_sq_mod_eight`, `pow_ten_mod_nine`, `two_digits_mod_nine`.

Neither the difficulty nor the proofs have been measured by the architect: the tiers are a first guess.

## Directions, in order

1. Tier 1 first, then tier 2, then tier 3.
2. Keep about eight tasks open: the backlog holds the rest, in that order.

## What is never a task

- A new statement, a changed statement, or a reduction of one into parts: the statements are the architect's.
- A change to `bee/proof/`, to `bee/`, or to anything but one proof file.
- A negation of a statement.
