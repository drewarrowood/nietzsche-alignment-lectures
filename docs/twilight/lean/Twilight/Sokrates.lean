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

/-- The whole account, over any set `runs` of runs the model actually makes: a monitor that
reads only the chain and flags exactly the bad runs exists if and only if no two runs with the
same chain differ in badness. What a chain-reader can see is exactly what the chain fixes. -/
theorem cot_monitor_iff {C A : Type} (runs : Run C A → Prop) (bad : A → Prop) :
    (∃ mon : C → Bool, ∀ r, runs r → (mon r.cot = true ↔ bad r.act)) ↔
    (∀ r₁ r₂, runs r₁ → runs r₂ → r₁.cot = r₂.cot → (bad r₁.act ↔ bad r₂.act)) := by
  constructor
  · rintro ⟨mon, hm⟩ r₁ r₂ h₁ h₂ hc
    rw [← hm r₁ h₁, ← hm r₂ h₂, hc]
  · intro h
    classical
    refine ⟨fun c => decide (∃ r, runs r ∧ r.cot = c ∧ bad r.act), fun r hr => ?_⟩
    simp only [decide_eq_true_eq]
    constructor
    · rintro ⟨r', hr', hc, hb⟩
      exact (h r' r hr' hr hc).mp hb
    · intro hb
      exact ⟨r, hr, rfl, hb⟩

end Twilight.Sokrates
