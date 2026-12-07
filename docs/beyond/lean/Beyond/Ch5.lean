/-! Fünftes Hauptstück / Chapter Five -/
namespace Beyond.Ch5

/-! ## V §188: the alignment tax, if training only restricts -/

/-- Assumptions: `f` scores actions; `M` is the best score over all actions; `m` is the best
score over the allowed ones (`P`). Then the tax `M - m` is never negative: `m ≤ M`. -/
theorem tax_nonneg {A : Type} (f : A → Nat) (P : A → Prop) (M m : Nat)
    (hM : ∀ a, f a ≤ M) (hm : ∃ a, P a ∧ f a = m) : m ≤ M := by
  obtain ⟨a, _, rfl⟩ := hm; exact hM a

/-- And the tax is zero exactly when some allowed action reaches the unrestricted best. -/
theorem tax_zero_iff {A : Type} (f : A → Nat) (P : A → Prop) (M m : Nat)
    (hM : ∀ a, f a ≤ M) (hmax : ∀ a, P a → f a ≤ m) (hm : ∃ a, P a ∧ f a = m) :
    m = M ↔ ∃ a, P a ∧ f a = M := by
  constructor
  · intro h; obtain ⟨a, ha, hfa⟩ := hm; exact ⟨a, ha, hfa.trans h⟩
  · intro ⟨a, ha, hfa⟩
    have h1 := hmax a ha
    have h2 := tax_nonneg f P M m hM hm
    omega

end Beyond.Ch5
