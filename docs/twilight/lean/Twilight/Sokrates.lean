/-! Das Problem des Sokrates / The Problem of Socrates -/
namespace Twilight.Sokrates

/-! ## Sokrates §10: what a monitor of the written reasons can and cannot see -/

/-- A run of a reasoning model: the chain of thought it writes and the act it does. -/
structure Run (C A : Type) where
  cot : C
  act : A

/-- Assumptions: a bad run and a good run write the same chain of thought. Then no monitor that
reads only the chain of thought flags exactly the bad runs. -/
theorem no_cot_monitor_separates {C A : Type} (bad : A → Prop) (mon : C → Bool)
    (r₁ r₂ : Run C A) (hc : r₁.cot = r₂.cot) (h₁ : bad r₁.act) (h₂ : ¬ bad r₂.act) :
    ¬ (∀ r : Run C A, mon r.cot = true ↔ bad r.act) := by
  intro h
  have a : mon r₁.cot = true := (h r₁).mpr h₁
  have b : mon r₂.cot = true := hc ▸ a
  exact h₂ ((h r₂).mp b)

/-- The other half: if badness is a function of the written chain (`bad r.act ↔ g r.cot`
for a decidable `g`), a chain-reading monitor that flags exactly the bad runs exists. -/
theorem cot_monitor_exists_if_written {C A : Type} (bad : A → Prop) (g : C → Prop)
    [DecidablePred g] (hw : ∀ r : Run C A, bad r.act ↔ g r.cot) :
    ∃ mon : C → Bool, ∀ r : Run C A, mon r.cot = true ↔ bad r.act :=
  ⟨fun c => decide (g c), fun r => by simp [hw r]⟩

end Twilight.Sokrates
