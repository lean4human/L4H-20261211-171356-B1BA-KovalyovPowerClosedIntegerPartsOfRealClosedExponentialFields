import Mathlib

universe u

def wishpool_target_prop : Prop :=
  ∀ (F : Type u) [Field F] [LinearOrder F] [IsStrictOrderedRing F]
    (exp : F → F),
    (∀ (p : Polynomial F) (a b : F), a < b → p.eval a ≤ 0 → 0 ≤ p.eval b →
      ∃ c : F, a ≤ c ∧ c ≤ b ∧ p.eval c = 0) →
    (∀ x : F, 0 < exp x) →
    (∀ x y : F, exp (x + y) = exp x * exp y) →
    StrictMono exp →
    (∀ x : F, 0 < x → ∃ t : F, exp t = x) →
    (∀ x : F, 1 + x ≤ exp x) →
    let powerGraph : F → F → F → Prop := fun x y z =>
      (0 < x ∧ ∃ t : F, exp t = x ∧ z = exp (y * t)) ∨
      (x = 0 ∧ y = 0 ∧ z = 1) ∨
      (x ≤ 0 ∧ (x ≠ 0 ∨ y ≠ 0) ∧ z = 0)
    ∃ M : Subring F,
      (∀ m : F, m ∈ M → m ≤ 0 ∨ 1 ≤ m) ∧
      (∀ r : F, ∃ m : F, m ∈ M ∧ m ≤ r ∧ r < m + 1) ∧
      (∀ x y z : F, x ∈ M → 0 ≤ x → y ∈ M → 0 ≤ y →
        powerGraph x y z → z ∈ M ∧ 0 ≤ z)
