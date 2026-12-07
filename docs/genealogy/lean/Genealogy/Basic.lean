/-!
# Zur Genealogie des Alignment / On the Genealogy of Alignment — Lean companion

Plain Lean 4, no Mathlib. Every model assumption is a hypothesis or a definition
in the statement; there are no `axiom` declarations in this project.

One lemma recurs through the whole book: if two things look the same to an
observation but differ in what we want to know, no reading of the observation
recovers what we want to know.
-/
namespace Genealogy

/-- If `obs x = obs y` but `want x ≠ want y`, then every way of reading `want` off
`obs` is wrong on `x` or on `y`. -/
theorem not_recoverable {X O W : Type} (obs : X → O) (want : X → W) (x y : X)
    (hobs : obs x = obs y) (hwant : want x ≠ want y) :
    ∀ read : O → W, read (obs x) ≠ want x ∨ read (obs y) ≠ want y := by
  intro read
  by_cases h : read (obs x) = want x
  · exact Or.inr (fun h' => hwant (by rw [← h, ← h', hobs]))
  · exact Or.inl h

/-- The same, stated as: `want` is not a function of `obs`. -/
theorem not_a_function_of {X O W : Type} (obs : X → O) (want : X → W) (x y : X)
    (hobs : obs x = obs y) (hwant : want x ≠ want y) :
    ¬ ∃ f : O → W, ∀ z, want z = f (obs z) := by
  intro ⟨f, hf⟩
  exact hwant (by rw [hf x, hf y, hobs])

end Genealogy
