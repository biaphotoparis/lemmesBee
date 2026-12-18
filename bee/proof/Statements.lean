/-! lemmesBee: twenty elementary lemmas of arithmetic (sums, divisibility, congruences), on Lean's own library alone.
Each statement is a theorem whose body is left open; a candidate proves one in its own file, Proofs/<name>.lean.
Sums are written with `List.range` (so `(List.range n).sum` is 0 + 1 + … + (n-1)); a congruence is written with `%`. -/
namespace Statements

/-! Sums -/

theorem sum_first_n (n : Nat) : 2 * (List.range (n + 1)).sum = n * (n + 1) := sorry

theorem sum_odds (n : Nat) : ((List.range n).map (fun i => 2 * i + 1)).sum = n * n := sorry

theorem sum_squares (n : Nat) :
    6 * ((List.range (n + 1)).map (fun i => i * i)).sum = n * (n + 1) * (2 * n + 1) := sorry

theorem sum_cubes (n : Nat) :
    4 * ((List.range (n + 1)).map (fun i => i * i * i)).sum = (n * (n + 1)) * (n * (n + 1)) := sorry

theorem sum_pow2 (n : Nat) : ((List.range n).map (fun i => 2 ^ i)).sum + 1 = 2 ^ n := sorry

theorem sum_pow3 (n : Nat) : 2 * ((List.range n).map (fun i => 3 ^ i)).sum + 1 = 3 ^ n := sorry

/-! Divisibility -/

theorem dvd_mul_of_dvd (a b c : Nat) (h : a ∣ b) : a ∣ b * c := sorry

theorem dvd_trans_nat (a b c : Nat) (h₁ : a ∣ b) (h₂ : b ∣ c) : a ∣ c := sorry

theorem dvd_add_nat (a b c : Nat) (h₁ : a ∣ b) (h₂ : a ∣ c) : a ∣ b + c := sorry

theorem two_dvd_consecutive (n : Nat) : 2 ∣ n * (n + 1) := sorry

theorem three_dvd_three_consecutive (n : Nat) : 3 ∣ n * (n + 1) * (n + 2) := sorry

theorem six_dvd_cube_sub (n : Nat) : 6 ∣ n ^ 3 - n := sorry

theorem gcd_add_self (a b : Nat) : Nat.gcd a (a + b) = Nat.gcd a b := sorry

/-! Congruences -/

theorem mod_add_congr (a b c n : Nat) (h : a % n = b % n) : (a + c) % n = (b + c) % n := sorry

theorem mod_mul_congr (a b c n : Nat) (h : a % n = b % n) : (a * c) % n = (b * c) % n := sorry

theorem sq_mod_four (n : Nat) : n ^ 2 % 4 = 0 ∨ n ^ 2 % 4 = 1 := sorry

theorem sq_mod_three (n : Nat) : n ^ 2 % 3 = 0 ∨ n ^ 2 % 3 = 1 := sorry

theorem odd_sq_mod_eight (n : Nat) (h : n % 2 = 1) : n ^ 2 % 8 = 1 := sorry

theorem pow_ten_mod_nine (n : Nat) : 10 ^ n % 9 = 1 := sorry

theorem two_digits_mod_nine (a b : Nat) : (10 * a + b) % 9 = (a + b) % 9 := sorry

end Statements
