import Mathlib.Data.Fin.Rev
import Mathlib.Data.Fintype.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Set.Image

def irieLine {n : ℕ} (s : Fin n → Fin n → ℕ) (l : Fin n → ℕ) : Prop :=
  (∃ i, l = s i) ∨ (∃ j, l = fun i => s i j) ∨
  l = (fun i => s i i) ∨ l = (fun i => s i (Fin.rev i))

def irieNormal {n : ℕ} (s : Fin n → Fin n → ℕ) : Prop :=
  (∀ i j, 1 ≤ s i j ∧ s i j ≤ n ^ 2) ∧
  (∀ i j k h, s i j = s k h → i = k ∧ j = h) ∧
  (∀ x : ℕ, 1 ≤ x → x ≤ n ^ 2 → ∃ i j, s i j = x) ∧
  ∃ t : ℕ, ∀ l, irieLine s l → (∑ i, l i) = t

def iriePattern (L : Set ℕ) : Prop :=
  (∃ a ∈ L, a + 1 ∈ L) ∨
  (∃ a ∈ L, ∃ b ∈ L, ∃ c ∈ L, a < b ∧ b < c ∧ a + c = 2 * b) ∨
  (∃ a ∈ L, ∃ b ∈ L, ∃ c ∈ L, a < b ∧ b < c ∧ a + b = c) ∨
  (∃ a ∈ L, ∃ b ∈ L, ∃ c ∈ L, ∃ d ∈ L,
    a ≠ b ∧ a ≠ c ∧ a ≠ d ∧ b ≠ c ∧ b ≠ d ∧ c ≠ d ∧ a + b = c + d)

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 3 ≤ n → n ≤ 9 → ∀ s : Fin n → Fin n → ℕ, irieNormal s →
    ∃ l, irieLine s l ∧ iriePattern (Set.range l)
