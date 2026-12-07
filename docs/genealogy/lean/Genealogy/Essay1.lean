import Genealogy.Basic
/-! Erste Abhandlung / First Treatise -/
namespace Genealogy.Essay1

/-! ## I §9: a majority of consistent raters need not be an order -/

inductive Ans | a | b | c
  deriving DecidableEq, Repr

/-- Each rater ranks the three answers; lower number = better. -/
def r₀ : Ans → Nat | .a => 0 | .b => 1 | .c => 2
def r₁ : Ans → Nat | .b => 0 | .c => 1 | .a => 2
def r₂ : Ans → Nat | .c => 0 | .a => 1 | .b => 2

/-- Every single rater is a strict linear order (no ties). -/
theorem each_rater_consistent :
    (∀ x y, r₀ x = r₀ y → x = y) ∧ (∀ x y, r₁ x = r₁ y → x = y) ∧
      (∀ x y, r₂ x = r₂ y → x = y) := by
  refine ⟨?_, ?_, ?_⟩ <;> intro x y <;> cases x <;> cases y <;> simp [r₀, r₁, r₂]

/-- `x` beats `y` if at least two of the three raters prefer it. -/
def majority (x y : Ans) : Bool :=
  ([r₀, r₁, r₂].filter (fun r => decide (r x < r y))).length ≥ 2

/-- Condorcet: a beats b, b beats c, c beats a. -/
theorem majority_cycles :
    majority .a .b = true ∧ majority .b .c = true ∧ majority .c .a = true := by decide

/-- So "the majority's preference" is not transitive. -/
theorem majority_not_an_order :
    ¬ ∀ x y z, majority x y = true → majority y z = true → majority x z = true := by
  intro h
  have := h .a .b .c (by decide) (by decide)
  revert this; decide

/-- A scalar reward, by contrast, is transitive whatever the data were. -/
theorem scalar_is_an_order {α : Type} (r : α → Nat) (x y z : α)
    (h₁ : r x > r y) (h₂ : r y > r z) : r x > r z := Nat.lt_trans h₂ h₁

/-! ## I §13: no doer behind the deed -/

/-- If a model is nothing but its policy, two models with the same deeds
pass every test alike. -/
theorem same_deeds_same_tests {I O : Type} (π₁ π₂ : I → O) (h : ∀ x, π₁ x = π₂ x)
    (test : (I → O) → Bool) : test π₁ = test π₂ := by
  rw [funext h]

/-- Hence any test that tells them apart points to an input where the deeds differ:
the "hidden intention" is a deed not yet looked at. -/
theorem difference_is_a_deed {I O : Type} (π₁ π₂ : I → O) (test : (I → O) → Bool)
    (h : test π₁ ≠ test π₂) : ∃ x, π₁ x ≠ π₂ x :=
  Classical.byContradiction fun hn =>
    h (same_deeds_same_tests π₁ π₂
      (fun x => Classical.byContradiction fun hx => hn ⟨x, hx⟩) test)

end Genealogy.Essay1
