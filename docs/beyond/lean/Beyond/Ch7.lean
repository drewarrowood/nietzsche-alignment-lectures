/-! Siebentes Hauptstück / Chapter Seven -/
namespace Beyond.Ch7

/-! ## VII §227: an approval maximizer and a user who is wrong -/

inductive Reply | agree | disagree
  deriving DecidableEq

/-- The policy that picks the reply with the higher approval (ties go to disagreeing). -/
def maximize (approval : Reply → Nat) : Reply :=
  if approval .agree > approval .disagree then .agree else .disagree

/-- Assumption: the user approves agreement more than disagreement. Then the maximizer agrees,
and the truth of the user's claim does not enter: it agrees with a false claim too. -/
theorem maximizer_agrees (approval : Reply → Nat) (claimTrue : Bool)
    (h : approval .agree > approval .disagree) :
    maximize approval = .agree ∧ (claimTrue = false → maximize approval = .agree) := by
  have : maximize approval = .agree := by simp [maximize, h]
  exact ⟨this, fun _ => this⟩

end Beyond.Ch7
