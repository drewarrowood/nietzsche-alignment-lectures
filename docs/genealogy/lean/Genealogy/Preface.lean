import Genealogy.Basic
/-! Vorrede / Preface -/
namespace Genealogy.Preface

/-! ## Vorrede §4 / Preface §4: a census does not decide worth -/

/-- A poll: the votes cast, and whether the question was worth asking. -/
structure Poll where
  votes : List Bool
  worthAsking : Bool

/-- The census: how many said yes. -/
def tally (p : Poll) : Nat := (p.votes.filter id).length

/-- Same count, different worth: the worth of the question is no function of the count. -/
theorem census_does_not_decide :
    ¬ ∃ f : Nat → Bool, ∀ p : Poll, p.worthAsking = f (tally p) :=
  not_a_function_of tally Poll.worthAsking ⟨[true], true⟩ ⟨[true], false⟩ rfl (by decide)

/-! ## Vorrede §6 / Preface §6: the order of rank decides -/

structure Scores where
  help : Nat
  truth : Nat
  harmless : Nat

/-- `a` beats `b` lexicographically: first criterion `k₁`, then `k₂`. -/
def lexBetter (k₁ k₂ : Scores → Nat) (a b : Scores) : Prop :=
  k₁ a > k₁ b ∨ (k₁ a = k₁ b ∧ k₂ a > k₂ b)

/-- Help first picks `a`; truth first picks `b`. Ordering the values decides the answer. -/
theorem order_of_rank_decides :
    ∃ a b : Scores, lexBetter Scores.help Scores.truth a b ∧
      lexBetter Scores.truth Scores.help b a :=
  ⟨⟨2, 1, 0⟩, ⟨1, 2, 0⟩, Or.inl (by decide), Or.inl (by decide)⟩

/-- But where one answer is at least as good on both criteria, no order of rank
lets the other win: the order matters only where the values conflict. -/
theorem dominated_never_wins (k₁ k₂ : Scores → Nat) (a b : Scores)
    (h₁ : k₁ a ≥ k₁ b) (h₂ : k₂ a ≥ k₂ b) : ¬ lexBetter k₁ k₂ b a := by
  unfold lexBetter; omega

end Genealogy.Preface
