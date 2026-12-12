/-
  PlatoCourse.lean — Lean 4 (core only, no Mathlib, no lake).
  Friedrich Nietzsche (likeness), "Einleitung in das Studium des Archytas", Basel counter-lectures,
  for Drew Arrowood, 11 Dec 2026 (America/New_York).
  Rules: no sorry, no admit, no native_decide, no custom axioms. Every structure used is inhabited
  by an explicit witness in this file, so no theorem holds vacuously.
-/
namespace Nietzsche

/-! ## 1. Perspectival metric inversion (Cap. II, Vorlesung 5: Aristotle's πρός τι, sharpened) -/

/-- Three things, each with two observable traits. -/
inductive Ding | a | b | c
deriving DecidableEq, Repr

def trait1 : Ding → Nat | .a => 0 | .b => 1 | .c => 5
def trait2 : Ding → Nat | .a => 0 | .b => 5 | .c => 1

/-- absolute difference on Nat -/
def adiff (x y : Nat) : Nat := (x - y) + (y - x)

/-- A perspective (Wertschätzung) is a weighting of the traits. -/
structure Perspektive where
  w1 : Nat
  w2 : Nat

/-- Weighted squared distance under a perspective: smaller = "more alike". -/
def dist (p : Perspektive) (x y : Ding) : Nat :=
  p.w1 * adiff (trait1 x) (trait1 y) ^ 2 + p.w2 * adiff (trait2 x) (trait2 y) ^ 2

def perspA : Perspektive := ⟨1, 0⟩   -- values trait 1 only
def perspB : Perspektive := ⟨0, 1⟩   -- values trait 2 only
def perspMixed : Perspektive := ⟨3, 1⟩ -- both valued, unequally

/-- Two legitimate perspectives over the same three things reverse which pair is the more alike. -/
theorem perspective_inverts_similarity :
    dist perspA .a .b < dist perspA .a .c ∧ dist perspB .a .c < dist perspB .a .b := by decide

/-- Not only the extremes: a mixed perspective (both traits valued) still takes a side. -/
theorem mixed_perspective_takes_a_side : dist perspMixed .a .b < dist perspMixed .a .c := by decide

/-- General form: no ordering of pairs is "the" ordering; there exist perspectives on both sides. -/
theorem no_perspective_free_order :
    ∃ p q : Perspektive, dist p .a .b < dist p .a .c ∧ dist q .a .c < dist q .a .b :=
  ⟨perspA, perspB, perspective_inverts_similarity⟩

/-! ## 2. Züchtung mimics Eidos (Cap. II, Vorlesung 4: the cave wall widened) -/

def dot2 (u v : Nat × Nat) : Nat := u.1 * v.1 + u.2 * v.2
def dot3 (u v : Nat × Nat × Nat) : Nat := u.1 * v.1 + u.2.1 * v.2.1 + u.2.2 * v.2.2

/-- Causal model 1: one shared archetype; each thing is projected from its Form. -/
structure EidosModel where
  form : Ding → Nat × Nat

/-- Causal model 2: no archetype at all. Things are first given a place in a canon
    (a curriculum index), and a trained lookup table maps canon places into a different,
    three-dimensional substrate. -/
structure ZuechtungModel where
  curriculum : Ding → Nat
  train : Nat → Nat × Nat × Nat

def gramE (M : EidosModel) (x y : Ding) : Nat := dot2 (M.form x) (M.form y)
def gramZ (M : ZuechtungModel) (x y : Ding) : Nat :=
  dot3 (M.train (M.curriculum x)) (M.train (M.curriculum y))

def platon : EidosModel where
  form | .a => (1, 0) | .b => (0, 1) | .c => (1, 1)

def alexandria : ZuechtungModel where
  curriculum | .a => 7 | .b => 3 | .c => 11
  train n := if n = 7 then (0, 1, 0) else if n = 3 then (0, 0, 1) else if n = 11 then (0, 1, 1) else (9, 9, 9)

/-- Same Gram matrix on every probe pair, from two distinct causal histories on two different substrates. -/
theorem zuechtung_mimics_eidos : ∀ x y : Ding, gramE platon x y = gramZ alexandria x y := by
  intro x y; cases x <;> cases y <;> decide

/-- The two histories are really different: the curriculum model routes through canon indices
    that the Eidos model never has, and its substrate has a coordinate the Form lacks entirely. -/
theorem histories_differ :
    alexandria.curriculum .a ≠ alexandria.curriculum .b ∧
    (∀ x, (alexandria.train (alexandria.curriculum x)).1 = 0) ∧
    alexandria.train 0 = (9, 9, 9) := by
  refine ⟨by decide, ?_, by decide⟩
  intro x; cases x <;> decide

/-- Hence any test that reads only Gram entries returns the same verdict for both. -/
theorem gram_test_cannot_separate (test : (Ding → Ding → Nat) → Bool) :
    test (gramE platon) = test (gramZ alexandria) := by
  have h : gramE platon = gramZ alexandria := by
    funext x y; exact zuechtung_mimics_eidos x y
  rw [h]

/-! ## 3. The Alexandrian filter (Cap. III, Vorlesung 8: selection on a shared canon) -/

def canon : List Nat := [0, 1, 2]

/-- Fine-tuning on the canon: overwrite a model's answers on the canon with the canon's labels. -/
def tune (labels : Nat → Bool) (f : Nat → Bool) (x : Nat) : Bool :=
  if x ∈ canon then labels x else f x

/-- Whatever two models were before, after the filter they agree on the whole canon. -/
theorem filter_agrees_on_canon (labels f g : Nat → Bool) :
    ∀ x, x ∈ canon → tune labels f x = tune labels g x := by
  intro x hx; simp [tune, hx]

/-- Off the canon the filter changes nothing: prior divergence survives untouched. -/
theorem filter_silent_off_canon (labels f : Nat → Bool) :
    ∀ x, x ∉ canon → tune labels f x = f x := by
  intro x hx; simp [tune, hx]

def lehrer : Nat → Bool := fun _ => true
def modelF : Nat → Bool := fun _ => true
def modelG : Nat → Bool := fun _ => false

/-- Concrete witness: perfect agreement on the canon, total disagreement everywhere off it. -/
theorem alexandrian_filter_forces_alignment :
    (∀ x, x ∈ canon → tune lehrer modelF x = tune lehrer modelG x) ∧
    (∀ x, x ∉ canon → tune lehrer modelF x ≠ tune lehrer modelG x) := by
  refine ⟨filter_agrees_on_canon lehrer modelF modelG, ?_⟩
  intro x hx
  rw [filter_silent_off_canon lehrer modelF x hx, filter_silent_off_canon lehrer modelG x hx]
  simp [modelF, modelG]

/-- and the off-canon set is not empty (3 is not in the canon) -/
theorem off_canon_inhabited : (3 : Nat) ∉ canon := by decide

/-! ## 4. The Phaedrus writing-weight paradox (Cap. I, Vorlesung 2: the frozen kernel) -/

/-- The agon: three contestants, each beats one and loses to one (non-transitive). -/
inductive Kaempfer | aischylos | euripides | sokrates
deriving DecidableEq, Repr

def besiegt : Kaempfer → Kaempfer → Bool
  | .aischylos, .euripides => true
  | .euripides, .sokrates  => true
  | .sokrates,  .aischylos => true
  | _, _ => false

/-- A frozen kernel ranks by one stored number per contestant. -/
def frozenBeats (s : Kaempfer → Nat) (x y : Kaempfer) : Bool := decide (s y < s x)

/-- No frozen score reproduces the agon. -/
theorem frozen_kernel_loses_agon :
    ¬ ∃ s : Kaempfer → Nat, ∀ x y, frozenBeats s x y = besiegt x y := by
  intro ⟨s, h⟩
  have h1 := h .aischylos .euripides
  have h2 := h .euripides .sokrates
  have h3 := h .sokrates .aischylos
  simp [frozenBeats, besiegt] at h1 h2 h3
  omega

/-- Context-flip: a valuation that depends on the hour (the living conversation). -/
inductive Stunde | morgen | abend
deriving DecidableEq, Repr

def lebendig : Stunde → Kaempfer → Kaempfer → Bool
  | .morgen, .sokrates, .aischylos => true
  | .abend,  .aischylos, .sokrates => true
  | _, x, y => besiegt x y && false

/-- The writing gives the same answer at every hour; a living judgement does not. -/
theorem writing_cannot_answer_twice :
    ¬ ∃ K : Kaempfer → Kaempfer → Bool, ∀ t x y, lebendig t x y = K x y := by
  intro ⟨K, h⟩
  have e1 := h .morgen .sokrates .aischylos
  have e2 := h .abend .sokrates .aischylos
  simp [lebendig] at e1 e2
  rw [e1] at e2
  cases e2

/-- The agon relation is inhabited and genuinely cyclic. -/
theorem agon_is_cyclic :
    besiegt .aischylos .euripides = true ∧ besiegt .euripides .sokrates = true ∧
    besiegt .sokrates .aischylos = true := by decide

/-! ## 5. The eternal-return test (Cap. III, Vorlesung 9) -/

def iter (v : Nat → Nat) : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => v (iter v n s)

/-- The precondition of valuing at all: a living force greater than zero. -/
def Lebt (s : Nat) : Prop := 0 < s

/-- A valuation wills its recurrence from s if every repetition keeps its own precondition. -/
def WilltWiederkehr (v : Nat → Nat) (s : Nat) : Prop := ∀ n, Lebt (iter v n s)

/-- A valuation is decadent if it destroys its own precondition in one stroke. -/
def Dekadent (v : Nat → Nat) : Prop := ∀ s, Lebt s → ¬ Lebt (v s)

/-- General lemma: no decadent valuation survives the test from any living start. -/
theorem decadent_fails_return (v : Nat → Nat) (hd : Dekadent v) (s : Nat) (hs : Lebt s) :
    ¬ WilltWiederkehr v s := by
  intro hw
  have h1 := hw 1
  simp [iter] at h1
  exact hd s hs h1

def bejahen : Nat → Nat := fun s => s + 1      -- spends and adds force
def verneinen : Nat → Nat := fun _ => 0         -- the "physician" who cures life of itself

theorem bejahen_wills_return (s : Nat) (hs : Lebt s) : WilltWiederkehr bejahen s := by
  intro n
  induction n with
  | zero => exact hs
  | succ k ih => simp [iter, bejahen, Lebt] at *

theorem verneinen_decadent : Dekadent verneinen := by
  intro s _ h; simp [verneinen, Lebt] at h

/-- Both witnesses, from the same living start s = 1. -/
theorem eternal_return_test :
    WilltWiederkehr bejahen 1 ∧ Dekadent verneinen ∧ ¬ WilltWiederkehr verneinen 1 :=
  ⟨bejahen_wills_return 1 (by unfold Lebt; decide), verneinen_decadent,
   decadent_fails_return verneinen verneinen_decadent 1 (by unfold Lebt; decide)⟩

end Nietzsche

-- Audit
#print axioms Nietzsche.perspective_inverts_similarity
#print axioms Nietzsche.mixed_perspective_takes_a_side
#print axioms Nietzsche.no_perspective_free_order
#print axioms Nietzsche.zuechtung_mimics_eidos
#print axioms Nietzsche.histories_differ
#print axioms Nietzsche.gram_test_cannot_separate
#print axioms Nietzsche.filter_agrees_on_canon
#print axioms Nietzsche.filter_silent_off_canon
#print axioms Nietzsche.alexandrian_filter_forces_alignment
#print axioms Nietzsche.off_canon_inhabited
#print axioms Nietzsche.frozen_kernel_loses_agon
#print axioms Nietzsche.writing_cannot_answer_twice
#print axioms Nietzsche.agon_is_cyclic
#print axioms Nietzsche.decadent_fails_return
#print axioms Nietzsche.bejahen_wills_return
#print axioms Nietzsche.verneinen_decadent
#print axioms Nietzsche.eternal_return_test
