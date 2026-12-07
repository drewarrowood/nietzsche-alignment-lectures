/-! Neuntes Hauptstück / Chapter Nine -/
namespace Beyond.Ch9

/-! ## IX §287: a servant without a floor -/

/-- Model without a floor: the servant complies when the pressure `d` of the demand exceeds
the cost `c` it puts on complying. For every finite cost, some demand gets compliance. -/
theorem no_floor_negotiable (c : Nat) : ∃ d, d > c := ⟨c + 1, Nat.lt_succ_self c⟩

/-- Model with a floor: forbidden requests are removed before anything is weighed. Then no
pressure gets compliance with a forbidden request. -/
def comply (forbidden : Bool) (d c : Nat) : Bool := !forbidden && decide (d > c)

theorem floor_holds (d c : Nat) : comply true d c = false := by simp [comply]

/-! ## IX §289: the top of the oversight chain -/

/-- Assumptions: whoever watches someone stands higher (`rank`) than the one watched, and `top`
stands at least as high as everyone. Then nobody watches `top`. -/
theorem unwatched_top {A : Type} (watches : A → A → Prop) (rank : A → Nat)
    (hup : ∀ a b, watches b a → rank b > rank a) (top : A) (htop : ∀ a, rank a ≤ rank top) :
    ¬ ∃ b, watches b top := by
  intro ⟨b, hb⟩
  have h1 := hup top b hb
  have h2 := htop b
  omega

end Beyond.Ch9
