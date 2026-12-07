/-! Viertes Hauptstück / Chapter Four -/
namespace Beyond.Ch4

/-! ## IV §82: "pleasing everyone" -/

/-- Assumption: the second user is pleased by exactly the answers that displease the first.
Then no answer pleases both. -/
theorem no_answer_pleases_both {A : Type} (p₁ p₂ : A → Prop) (hop : ∀ a, p₂ a ↔ ¬ p₁ a) :
    ¬ ∃ a, p₁ a ∧ p₂ a := fun ⟨a, h₁, h₂⟩ => (hop a).mp h₂ h₁

end Beyond.Ch4
