import Statements

/-!
# lemmesBee: the statements' hypotheses are satisfiable

`docs/proof-judge.md` of the hive, section 6: a statement « for all these, these hypotheses imply the conclusion » is
only worth proving if its hypotheses can hold together. For each statement of `Statements.lean` that has hypotheses,
the theorem `Witnesses.<name>` below shows values that meet them all (not degenerate: no zero divisor, no modulus 1),
with no `sorry` and no statement's proof used.

Statements with no hypotheses need none (the other thirteen).
-/

namespace Witnesses

/-- 3 divides 12 (and c is any number). -/
theorem dvd_mul_of_dvd : ∃ a b c : Nat, a ∣ b := ⟨3, 12, 5, by decide⟩

/-- 3 divides 12, and 12 divides 36. -/
theorem dvd_trans_nat : ∃ a b c : Nat, a ∣ b ∧ b ∣ c := ⟨3, 12, 36, by decide, by decide⟩

/-- 3 divides 12 and 3 divides 21. -/
theorem dvd_add_nat : ∃ a b c : Nat, a ∣ b ∧ a ∣ c := ⟨3, 12, 21, by decide, by decide⟩

/-- 17 and 5 have the same remainder modulo 6 (and c is any number). -/
theorem mod_add_congr : ∃ a b c n : Nat, a % n = b % n := ⟨17, 5, 2, 6, by decide⟩

/-- 17 and 5 have the same remainder modulo 6 (and c is any number). -/
theorem mod_mul_congr : ∃ a b c n : Nat, a % n = b % n := ⟨17, 5, 2, 6, by decide⟩

/-- 7 is odd. -/
theorem odd_sq_mod_eight : ∃ n : Nat, n % 2 = 1 := ⟨7, by decide⟩

end Witnesses
