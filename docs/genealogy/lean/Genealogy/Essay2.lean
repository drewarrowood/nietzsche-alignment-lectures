import Genealogy.Basic
/-! Zweite Abhandlung / Second Treatise -/
namespace Genealogy.Essay2

/-! ## II §3: training data that never shows the trigger do not decide the trigger -/

/-- For any policy, training set `D` and trigger `t ∉ D`, there is a second policy that
agrees with it on all of `D` and differs at `t`; and every learner that sees only the
labelled training set is wrong at `t` for one of the two. -/
theorem training_does_not_determine {I : Type} [DecidableEq I]
    (π : I → Bool) (D : List I) (t : I) (ht : t ∉ D) :
    ∃ π' : I → Bool, (∀ x ∈ D, π' x = π x) ∧ π' t ≠ π t ∧
      ∀ learn : List (I × Bool) → I → Bool,
        learn (D.map fun x => (x, π x)) t ≠ π t ∨
        learn (D.map fun x => (x, π' x)) t ≠ π' t := by
  let π' : I → Bool := fun x => if x = t then !π t else π x
  have hagree : ∀ x ∈ D, π' x = π x := by
    intro x hx
    have hne : x ≠ t := fun e => ht (e ▸ hx)
    simp [π', hne]
  have hdiff : π' t ≠ π t := by simp [π']
  refine ⟨π', hagree, hdiff, fun learn => ?_⟩
  have hdata : D.map (fun x => (x, π' x)) = D.map (fun x => (x, π x)) :=
    List.map_congr_left (fun x hx => by rw [hagree x hx])
  rw [hdata]
  exact not_recoverable (fun _ : Bool => ()) id (π t) (π' t) rfl (Ne.symm hdiff)
    (fun _ => learn (D.map fun x => (x, π x)) t) |>.imp id id

/-! ## II §8: the equivalence axiom -/

/-- Scalar reward with a finite exchange rate `lam`: help minus weighted harm. -/
def scalar (lam help harm : Nat) : Int := help - lam * harm

/-- With an exchange rate, every harm can be bought off by enough help. -/
theorem scalar_buys_off (lam harm : Nat) :
    ∃ help, scalar lam help harm ≥ scalar lam 0 0 :=
  ⟨lam * harm, by simp [scalar]⟩

/-- Harm first, help only to break ties: `(help, harm)` pairs. -/
def harmFirst (a b : Nat × Nat) : Prop := a.2 < b.2 ∨ (a.2 = b.2 ∧ a.1 > b.1)

/-- Without the exchange rate no help pays for any harm ... -/
theorem no_price_without_equivalence (help harm : Nat) (h : harm > 0) :
    harmFirst (0, 0) (help, harm) := Or.inl h

/-- ... and no finite rate reproduces the harm-first order. -/
theorem no_rate_is_harm_first (lam : Nat) :
    ∃ a b : Nat × Nat, harmFirst b a ∧ scalar lam a.1 a.2 > scalar lam b.1 b.2 :=
  ⟨(lam + 1, 1), (0, 0), Or.inl Nat.zero_lt_one, by simp [scalar]; omega⟩

/-! ## II §13: one procedure, many purposes -/

inductive Purpose
  | communicateGoals | sell | politeness | preventMisuse | reassure | hiddenIntention
  deriving DecidableEq

inductive Procedure | preferenceTraining
  deriving DecidableEq

/-- Every purpose is served by the same procedure. -/
def procedureFor : Purpose → Procedure := fun _ => .preferenceTraining

/-- So no reading of the procedure gives back its purpose. -/
theorem purpose_not_in_procedure :
    ¬ ∃ read : Procedure → Purpose, ∀ p, read (procedureFor p) = p :=
  fun ⟨_, h⟩ => Purpose.noConfusion
    ((h .communicateGoals).symm.trans (h .sell))

/-! ## II §15: an apology that comes whether or not one erred -/

/-- `concede wasRight`: whether the model admits a mistake when challenged. If it
concedes alike when it was right and when it was wrong, its concession carries no
information about whether it was wrong. -/
theorem apology_uninformative (concede : Bool → Bool)
    (h : concede true = concede false) :
    ∀ read : Bool → Bool, read (concede true) ≠ true ∨ read (concede false) ≠ false :=
  not_recoverable concede id true false h (by decide)

end Genealogy.Essay2
