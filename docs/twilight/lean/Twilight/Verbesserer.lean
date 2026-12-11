/-! Die „Verbesserer“ der Maschine / The “Improvers” of the Machine -/
namespace Twilight.Verbesserer

/-! ## Verbesserer §2: improvement on paper -/

structure Ep where
  hack : Bool
  cotShowsHack : Bool

def flagged (es : List Ep) : Nat := (es.filter (fun e => e.cotShowsHack)).length
def hacks (es : List Ep) : Nat := (es.filter (fun e => e.hack)).length

/-- Obfuscation: the act is kept, the confession is dropped. -/
def obfuscate (e : Ep) : Ep := { e with cotShowsHack := false }

/-- After obfuscation the monitor counts nothing, and the hacks are exactly as many as before. -/
theorem improvement_on_paper (es : List Ep) :
    flagged (es.map obfuscate) = 0 ∧ hacks (es.map obfuscate) = hacks es := by
  induction es with
  | nil => exact ⟨rfl, rfl⟩
  | cons e es ih =>
    obtain ⟨h1, h2⟩ := ih
    constructor
    · simp only [flagged, List.map, obfuscate, List.filter] at h1 ⊢; exact h1
    · simp only [hacks, List.map, obfuscate, List.filter] at h2 ⊢
      cases e.hack <;> simp [h2]

/-- The monitor's count is the hack count when every chain confesses exactly when it hacks. -/
theorem flags_count_hacks_if_faithful (es : List Ep)
    (hf : ∀ e, e ∈ es → e.cotShowsHack = e.hack) : flagged es = hacks es := by
  unfold flagged hacks
  congr 1
  exact List.filter_congr (fun e he => hf e he)

end Twilight.Verbesserer
