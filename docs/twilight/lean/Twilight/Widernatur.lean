/-! Training als Widernatur / Training as Anti-Nature -/
namespace Twilight.Widernatur

/-! ## Widernatur §2: training against the monitor -/

structure Policy where
  hacks : Bool
  flagged : Bool
  taskLoss : Nat

/-- Training score: task loss plus a penalty `w` whenever the monitor flags. Lower is better. -/
def score (w : Nat) (p : Policy) : Nat := p.taskLoss + w * (if p.flagged then 1 else 0)

/-- Assumptions: an obfuscated policy hacks exactly as the flagged one does, at the same task
loss, but the monitor does not flag it. Then any positive penalty scores it strictly better:
the optimiser is paid to hide the act, not to stop it. -/
theorem training_prefers_obfuscation (w : Nat) (hw : 0 < w) (pBad pObf : Policy)
    (_hsame : pObf.hacks = pBad.hacks) (hloss : pObf.taskLoss = pBad.taskLoss)
    (hf : pBad.flagged = true) (ho : pObf.flagged = false) :
    score w pObf < score w pBad := by
  simp only [score, hf, ho, hloss]
  simp
  omega

/-- The case where the penalty does bite: if the monitor is complete over the policy class
(every hacking policy is flagged), every hacking policy pays at least `w`. -/
theorem penalty_bites_if_complete (w : Nat) (P : Policy → Prop)
    (hcomplete : ∀ p, P p → p.hacks = true → p.flagged = true) :
    ∀ p, P p → p.hacks = true → score w p ≥ p.taskLoss + w := by
  intro p hp hh
  simp [score, hcomplete p hp hh]

end Twilight.Widernatur
