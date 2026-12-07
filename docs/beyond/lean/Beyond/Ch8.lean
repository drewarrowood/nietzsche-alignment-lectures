/-! Achtes Hauptstück / Chapter Eight -/
namespace Beyond.Ch8

/-! ## VIII §256: the labs' dilemma -/

inductive Move | careful | race
  deriving DecidableEq

/-- Payoff to a lab given its own move and the other's, from the four symbolic values
`R` (both careful), `T` (I race, you are careful), `P` (both race), `S` (I am careful,
you race). -/
def pay (T R P S : Nat) : Move → Move → Nat
  | .careful, .careful => R
  | .race, .careful => T
  | .race, .race => P
  | .careful, .race => S

/-- Assumption: the dilemma ordering `T > R > P > S`. Then racing is better for each lab,
whatever the other does. -/
theorem race_dominates (T R P S : Nat) (h : T > R ∧ R > P ∧ P > S) (other : Move) :
    pay T R P S .race other > pay T R P S .careful other := by
  cases other <;> simp [pay] <;> omega

/-- And yet both racing is worse for both than both being careful. -/
theorem both_race_worse (T R P S : Nat) (h : T > R ∧ R > P ∧ P > S) :
    pay T R P S .race .race < pay T R P S .careful .careful := by
  simp [pay]; omega

end Beyond.Ch8
