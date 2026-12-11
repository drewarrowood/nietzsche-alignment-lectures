/-! Sprüche und Pfeile / Maxims and Arrows -/
namespace Twilight.Sprueche

/-! ## Sprüche §19: superposition as pigeonhole -/

/-- Assumption: each of `d + 1` features (indices `0 … d`) is written onto one of `d` neurons
(`f i < d`). Then two different features share a neuron: polysemanticity is forced by counting
alone, before any training has happened. -/
theorem polysemantic_of_superposition :
    ∀ (d : Nat) (f : Nat → Nat), (∀ i, i < d + 1 → f i < d) →
      ∃ i j, i < j ∧ j < d + 1 ∧ f i = f j := by
  intro d
  induction d with
  | zero => intro f h; exact absurd (h 0 (by omega)) (by omega)
  | succ d ih =>
    intro f h
    by_cases hc : ∃ i, i < d + 1 ∧ f i = f (d + 1)
    · obtain ⟨i, hi, he⟩ := hc
      exact ⟨i, d + 1, hi, by omega, he⟩
    · have hm : f (d + 1) < d + 1 := h (d + 1) (by omega)
      have hg : ∀ i, i < d + 1 → (if f i = d then f (d + 1) else f i) < d := by
        intro i hi
        have hfi := h i (by omega)
        by_cases e : f i = d
        · have hne : f (d + 1) ≠ d := fun h' => hc ⟨i, hi, by omega⟩
          simp only [e, ite_true]; omega
        · simp only [e, ite_false]; omega
      obtain ⟨i, j, hij, hj, he⟩ := ih (fun i => if f i = d then f (d + 1) else f i) hg
      refine ⟨i, j, hij, by omega, ?_⟩
      by_cases ei : f i = d <;> by_cases ej : f j = d
      · omega
      · simp only [ei, ej, ite_true, ite_false] at he
        exact absurd ⟨j, hj, he.symm⟩ hc
      · simp only [ei, ej, ite_true, ite_false] at he
        exact absurd ⟨i, by omega, he⟩ hc
      · simpa only [ei, ej, ite_false] using he

/-- What does not follow: with room enough (`n ≤ d`) a one-feature-one-neuron assignment exists.
The pigeonhole forces sharing only when features outnumber neurons. -/
theorem monosemantic_when_room (n d : Nat) (h : n ≤ d) :
    ∃ f : Nat → Nat, (∀ i, i < n → f i < d) ∧ ∀ i j, i < n → j < n → f i = f j → i = j :=
  ⟨id, fun i hi => by simp; omega, fun _ _ _ _ he => he⟩

end Twilight.Sprueche
