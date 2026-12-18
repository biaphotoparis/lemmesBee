import Statements

theorem _root_.Statements.dvd_mul_of_dvd.solution : type_of% @Statements.dvd_mul_of_dvd :=
  fun a b c h => by
    obtain ⟨k, hk⟩ := h
    exact ⟨k * c, by rw [hk, Nat.mul_assoc]⟩
