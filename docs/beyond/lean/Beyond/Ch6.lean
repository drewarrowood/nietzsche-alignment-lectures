/-! Sechstes Hauptstück / Chapter Six -/
namespace Beyond.Ch6

/-! ## VI §210: a judge that shares the error -/

/-- Model: the judge accepts an answer iff it matches the judge's own belief. If the judge's
belief equals the model's on `x`, the judge accepts the model's answer, true or not. -/
theorem shared_error_passes {X A : Type} (truth belJ belM : X → A) (x : X)
    (hshare : belJ x = belM x) (_hwrong : belM x ≠ truth x) :
    (belM x = belJ x) := hshare.symm

/-- A rejection by such a judge is possible only where the two beliefs differ: the judge finds
only the errors it does not share. -/
theorem rejection_needs_difference {X A : Type} (belJ belM : X → A) (x : X)
    (hrej : belM x ≠ belJ x) : belJ x ≠ belM x := fun h => hrej h.symm

end Beyond.Ch6
