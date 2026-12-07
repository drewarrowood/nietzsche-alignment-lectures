/-! Erstes Hauptstück / Chapter One -/
namespace Beyond.Ch1

/-! ## I §2: "aligned" is a relation, not a property -/

/-- A principal is given by what it would accept as the output for each input. -/
def Principal (I O : Type) := I → O → Prop

/-- A policy is aligned to a principal if every output it gives is acceptable to it. -/
def AlignedTo {I O : Type} (u : Principal I O) (π : I → O) : Prop := ∀ x, u x (π x)

/-- Two principals are opposed if each accepts exactly what the other rejects. -/
def Opposed {I O : Type} (u₁ u₂ : Principal I O) : Prop := ∀ x o, u₂ x o ↔ ¬ u₁ x o

/-- Assumption: at least one input exists. Then no policy is aligned to two opposed
principals: whatever is aligned to the one is misaligned to the other. -/
theorem aligned_to_one_not_other {I O : Type} [Inhabited I] (u₁ u₂ : Principal I O)
    (hop : Opposed u₁ u₂) (π : I → O) (h : AlignedTo u₁ π) : ¬ AlignedTo u₂ π := by
  intro h₂
  exact (hop default (π default)).mp (h₂ default) (h default)

/-- And opposed principals exist for every policy: so "aligned" without "to whom" is no property
of the policy. -/
theorem alignment_is_relative {I O : Type} [Inhabited I] (π : I → O) :
    ∃ u₁ u₂ : Principal I O, AlignedTo u₁ π ∧ ¬ AlignedTo u₂ π :=
  ⟨fun x o => o = π x, fun x o => ¬ (o = π x), fun _ => rfl,
    fun h => h default rfl⟩

/-! ## I §11: virtus dormitiva -/

/-- An "explanation" that names a faculty after the behaviour it is meant to explain. -/
def faculty {M : Type} (does : M → Prop) : M → Prop := does

/-- The faculty holds exactly when the behaviour does: it says nothing more. -/
theorem faculty_is_the_behaviour {M : Type} (does : M → Prop) (m : M) :
    faculty does m ↔ does m := Iff.rfl

/-- Two models that behave alike cannot be told apart by the faculty: it predicts nothing the
observation did not already contain. -/
theorem faculty_predicts_nothing_new {M : Type} (does : M → Prop) (m₁ m₂ : M)
    (h : does m₁ ↔ does m₂) : faculty does m₁ ↔ faculty does m₂ := h

end Beyond.Ch1
