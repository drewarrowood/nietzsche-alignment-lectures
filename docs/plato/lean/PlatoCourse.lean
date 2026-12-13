/-
  PlatoCourse.lean — v1.1 (Nachschrift zur zweiten Durchsicht)
  Lean 4 (core only, no Mathlib, no lake). Friedrich Nietzsche (likeness), "Einleitung in das Studium
  des Archytas", Basel counter-lectures, for Drew Arrowood.
  v1.0: 11 Dec 2026. v1.1: 12 Dec 2026 (America/New_York), after Plato, Erasmus, Russell and Wagner.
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

def perspA : Perspektive := ⟨1, 0⟩     -- values trait 1 only
def perspB : Perspektive := ⟨0, 1⟩     -- values trait 2 only
def perspMixed : Perspektive := ⟨3, 1⟩ -- both valued, unequally
def perspGleich : Perspektive := ⟨1, 1⟩ -- both valued equally

/-- Two legitimate perspectives over the same three things reverse which pair is the more alike. -/
theorem perspective_inverts_similarity :
    dist perspA .a .b < dist perspA .a .c ∧ dist perspB .a .c < dist perspB .a .b := by decide

/-- A mixed perspective with unequal weights (3:1) still takes a side. -/
theorem mixed_perspective_takes_a_side : dist perspMixed .a .b < dist perspMixed .a .c := by decide

/-- v1.1 (Plato, A1): equal weights give a TIE. A tie is itself a verdict of a weighting. -/
theorem equal_perspective_ties : dist perspGleich .a .b = dist perspGleich .a .c := by decide

/-- v1.1 (Plato, A2): for EVERY perspective the side is fixed by the traits in the things (1 against 25)
    together with which weight is larger. The perspective selects; it does not invent. -/
theorem perspective_selects_side (p : Perspektive) :
    dist p .a .b < dist p .a .c ↔ p.w2 < p.w1 := by
  show p.w1 * 1 + p.w2 * 25 < p.w1 * 25 + p.w2 * 1 ↔ p.w2 < p.w1
  constructor <;> intro h <;> omega

/-- There exist perspectives on both sides: what the things alone leave open, a weighting decides. -/
theorem no_perspective_free_order :
    ∃ p q : Perspektive, dist p .a .b < dist p .a .c ∧ dist q .a .c < dist q .a .b :=
  ⟨perspA, perspB, perspective_inverts_similarity⟩

/-! ## 2. Züchtung mimics Eidos (Cap. II, Vorlesung 4: the cave wall widened) -/

def dot2 (u v : Int × Int) : Int := u.1 * v.1 + u.2 * v.2
def dot3 (u v : Int × Int × Int) : Int := u.1 * v.1 + u.2.1 * v.2.1 + u.2.2 * v.2.2

/-- Causal model 1: one shared archetype; each thing is projected from its Form (2-dimensional). -/
structure EidosModel where
  form : Ding → Int × Int

/-- The places of a canon (a curriculum): exactly three, so there is no unreached "junk" branch. -/
inductive Platz | p7 | p3 | p11
deriving DecidableEq, Repr

/-- Causal model 2: no archetype. Each thing is first given a place in a canon, and a trained table maps
    places into a 3-dimensional substrate. -/
structure ZuechtungModel where
  curriculum : Ding → Platz
  train : Platz → Int × Int × Int

def gramE (M : EidosModel) (x y : Ding) : Int := dot2 (M.form x) (M.form y)
def gramZ (M : ZuechtungModel) (x y : Ding) : Int :=
  dot3 (M.train (M.curriculum x)) (M.train (M.curriculum y))

def platon : EidosModel where
  form | .a => (3, 0) | .b => (0, 3) | .c => (3, -3)

/-- v1.1 (Plato, A3/A4): the breeding witness no longer zero-pads the Form. Three orthogonal-type integer
    vectors, every coordinate non-zero, one table entry per canon place, no unreachable branch. -/
def alexandria : ZuechtungModel where
  curriculum | .a => .p7 | .b => .p3 | .c => .p11
  train | .p7 => (1, 2, 2) | .p3 => (2, 1, -2) | .p11 => (-1, 1, 4)

/-- Same Gram matrix on every probe pair, from two causal histories on two different substrates. -/
theorem zuechtung_mimics_eidos : ∀ x y : Ding, gramE platon x y = gramZ alexandria x y := by
  intro x y; cases x <;> cases y <;> decide

/-- The histories really differ in the ways the table can show: the curriculum is injective; the substrate
    has no vanishing coordinate (no zero-padding); and every canon place is reached (no junk value). -/
theorem histories_differ :
    (∀ x y, alexandria.curriculum x = alexandria.curriculum y → x = y) ∧
    (∀ x, (alexandria.train (alexandria.curriculum x)).1 ≠ 0 ∧
          (alexandria.train (alexandria.curriculum x)).2.1 ≠ 0 ∧
          (alexandria.train (alexandria.curriculum x)).2.2 ≠ 0) ∧
    (∀ p : Platz, ∃ x, alexandria.curriculum x = p) := by
  refine ⟨?_, ?_, ?_⟩
  · intro x y h; cases x <;> cases y <;> first | rfl | (exfalso; revert h; decide)
  · intro x; cases x <;> decide
  · intro p; cases p
    · exact ⟨.a, rfl⟩
    · exact ⟨.b, rfl⟩
    · exact ⟨.c, rfl⟩

/-- Hence any test that reads only Gram entries returns the same verdict for both. -/
theorem gram_test_cannot_separate (test : (Ding → Ding → Int) → Bool) :
    test (gramE platon) = test (gramZ alexandria) := by
  have h : gramE platon = gramZ alexandria := by
    funext x y; exact zuechtung_mimics_eidos x y
  rw [h]

/-- v1.1 (Plato, A5): the concession. As far as Gram entries go, every breeding model IS a form map,
    namely thing ↦ train (curriculum thing). What differs is the causal story, not the table. -/
theorem breeding_factors_through_a_form_map (M : ZuechtungModel) (x y : Ding) :
    gramZ M x y = dot3 ((fun d => M.train (M.curriculum d)) x) ((fun d => M.train (M.curriculum d)) y) := rfl

/-! ## 3. The Alexandrian filter (Cap. III, Vorlesung 9: selection on a shared canon) -/

def canon : List Nat := [0, 1, 2]

/-- Fine-tuning on the canon: overwrite a model's answers on the canon with the canon's labels.
    v1.1: membership is the decidable Bool test canon.contains, not the Prop x ∈ canon. -/
def tune (labels : Nat → Bool) (f : Nat → Bool) (x : Nat) : Bool :=
  if canon.contains x then labels x else f x

/-- Whatever two models were before, after the filter they agree on the whole canon. -/
theorem filter_agrees_on_canon (labels f g : Nat → Bool) :
    ∀ x, canon.contains x = true → tune labels f x = tune labels g x := by
  intro x hx
  unfold tune
  rw [if_pos hx, if_pos hx]

/-- Off the canon the filter changes nothing: prior divergence survives untouched. -/
theorem filter_silent_off_canon (labels f : Nat → Bool) :
    ∀ x, canon.contains x = false → tune labels f x = f x := by
  intro x hx
  unfold tune
  rw [if_neg (by intro h; rw [hx] at h; cases h)]

def lehrer : Nat → Bool := fun _ => true
def modelF : Nat → Bool := fun _ => true
def modelG : Nat → Bool := fun _ => false

/-- Concrete witness: perfect agreement on the canon, total disagreement everywhere off it. -/
theorem alexandrian_filter_forces_alignment :
    (∀ x, canon.contains x = true → tune lehrer modelF x = tune lehrer modelG x) ∧
    (∀ x, canon.contains x = false → tune lehrer modelF x ≠ tune lehrer modelG x) := by
  refine ⟨filter_agrees_on_canon lehrer modelF modelG, ?_⟩
  intro x hx
  rw [filter_silent_off_canon lehrer modelF x hx, filter_silent_off_canon lehrer modelG x hx]
  show (true : Bool) ≠ false
  decide

/-- and the off-canon set is not empty (3 is not in the canon) -/
theorem off_canon_inhabited : canon.contains 3 = false := by decide

/-- v1.1 (Plato, A10): the concession. A rule that GENERALISES (here: the labels everywhere) makes the two
    models agree off the canon as well. Off-canon divergence above is put in by the definition of tune. -/
def verallgemeinert (labels : Nat → Bool) (_f : Nat → Bool) (x : Nat) : Bool := labels x

theorem generalising_rule_agrees_everywhere (labels f g : Nat → Bool) :
    ∀ x, verallgemeinert labels f x = verallgemeinert labels g x := fun _ => rfl

theorem generalising_rule_matches_on_canon (labels f : Nat → Bool) :
    ∀ x, canon.contains x = true → verallgemeinert labels f x = tune labels f x := by
  intro x hx
  unfold tune verallgemeinert
  rw [if_pos hx]

/-! ## 4. The Phaedrus writing-weight paradox (Cap. I, Vorlesung 2: the frozen kernel) -/

/-- The agon: three contestants, each beats one and loses to one (non-transitive).
    Aischylos beats Euripides, Euripides beats Sokrates, Sokrates beats Aischylos. -/
inductive Kaempfer | aischylos | euripides | sokrates
deriving DecidableEq, Repr

def besiegt : Kaempfer → Kaempfer → Bool
  | .aischylos, .euripides => true
  | .euripides, .sokrates  => true
  | .sokrates,  .aischylos => true
  | _, _ => false

/-- A frozen SCALAR score: one stored number per contestant. -/
def frozenBeats (s : Kaempfer → Nat) (x y : Kaempfer) : Bool := decide (s y < s x)

/-- v1.1 (Plato, A6): this rules out any scalar leaderboard or reward score. It says nothing yet about
    pairwise tables; see the next two theorems. -/
theorem frozen_kernel_loses_agon :
    ¬ ∃ s : Kaempfer → Nat, ∀ x y, frozenBeats s x y = besiegt x y := by
  intro ⟨s, h⟩
  have h1 := h .aischylos .euripides
  have h2 := h .euripides .sokrates
  have h3 := h .sokrates .aischylos
  simp [frozenBeats, besiegt] at h1 h2 h3
  omega

/-- v1.1: a SYMMETRIC pairwise table (which is what a kernel or Gram matrix is) cannot hold the direction of
    victory: if G x y = G y x, then "x beats y" and "y beats x" can only be both true or both false. -/
theorem symmetric_gram_cannot_hold_agon :
    ¬ ∃ G : Kaempfer → Kaempfer → Int,
        (∀ x y, G x y = G y x) ∧ ∀ x y, besiegt x y = true ↔ 0 < G x y := by
  intro ⟨G, hs, hg⟩
  have h1 : 0 < G .aischylos .euripides := (hg .aischylos .euripides).1 (by decide)
  have h2 : 0 < G .euripides .aischylos := by rw [hs]; exact h1
  have h3 := (hg .euripides .aischylos).2 h2
  exact absurd h3 (by decide)

/-- v1.1 (Plato, A6): the concession. An ASYMMETRIC frozen table holds the agon exactly. -/
theorem frozen_table_keeps_agon :
    ∃ G : Kaempfer → Kaempfer → Int, ∀ x y, besiegt x y = true ↔ 0 < G x y :=
  ⟨fun x y => if besiegt x y = true then 1 else 0, by intro x y; cases x <;> cases y <;> decide⟩

/-- Context-flip: a valuation that depends on the hour (the living conversation). -/
inductive Stunde | morgen | abend
deriving DecidableEq, Repr

/-- v1.1 (Plato, A8): the living judgement keeps the agon and flips exactly one contest with the hour.
    Morning: the agon as it stands. Evening: Aischylos beats Sokrates, and Sokrates no longer beats Aischylos.
    (v1.0 had the fallback "besiegt x y && false", which wiped the agon out at both hours.) -/
def lebendig : Stunde → Kaempfer → Kaempfer → Bool
  | .abend, .aischylos, .sokrates => true
  | .abend, .sokrates, .aischylos => false
  | _, x, y => besiegt x y

theorem lebendig_morgen_is_agon : ∀ x y, lebendig .morgen x y = besiegt x y := by
  intro x y; cases x <;> cases y <;> rfl

/-- On every edge other than the Sokrates/Aischylos contest, the living judgement keeps the agon at both hours. -/
theorem lebendig_keeps_unflipped_edges :
    ∀ t x y, ¬ ((x = .sokrates ∧ y = .aischylos) ∨ (x = .aischylos ∧ y = .sokrates)) →
      lebendig t x y = besiegt x y := by
  intro t x y h
  cases t <;> cases x <;> cases y <;> first | rfl | (exfalso; exact h (by decide))

/-- The flip itself, with the unflipped agon beside it. -/
theorem lebendig_flips_one_contest :
    lebendig .morgen .sokrates .aischylos = true ∧ lebendig .abend .sokrates .aischylos = false ∧
    lebendig .morgen .aischylos .sokrates = false ∧ lebendig .abend .aischylos .sokrates = true ∧
    lebendig .abend .aischylos .euripides = true ∧ lebendig .abend .euripides .sokrates = true := by decide

/-- A pairwise table that ignores the hour gives the same answer at every hour; a living judgement does not. -/
theorem writing_cannot_answer_twice :
    ¬ ∃ K : Kaempfer → Kaempfer → Bool, ∀ t x y, lebendig t x y = K x y := by
  intro ⟨K, h⟩
  have e1 := h .morgen .sokrates .aischylos
  have e2 := h .abend .sokrates .aischylos
  have e3 : lebendig .morgen .sokrates .aischylos = lebendig .abend .sokrates .aischylos := by
    rw [e1, e2]
  exact absurd e3 (by decide)

/-- v1.1 (Plato, A7): the concession. A frozen function that takes the hour as an input answers twice.
    What is refuted is the hour-less table, not "frozenness" as such. -/
theorem frozen_with_context_answers_twice :
    ∃ F : Stunde → Kaempfer → Kaempfer → Bool,
      F .morgen .sokrates .aischylos ≠ F .abend .sokrates .aischylos ∧ ∀ t x y, F t x y = lebendig t x y :=
  ⟨lebendig, by decide, fun _ _ _ => rfl⟩

/-- The agon relation is inhabited and genuinely cyclic. -/
theorem agon_is_cyclic :
    besiegt .aischylos .euripides = true ∧ besiegt .euripides .sokrates = true ∧
    besiegt .sokrates .aischylos = true := by decide

/-! ## 5. The eternal-return test (Cap. III, Vorlesung 10) -/

def iter (v : Nat → Nat) : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => v (iter v n s)

/-- The precondition of valuing at all: a living force greater than zero. -/
def Lebt (s : Nat) : Prop := 0 < s

/-- v1.1 (Plato, A9): a valuation wills its recurrence from s if EVERY repetition keeps its own
    precondition (non-extinction) AND changes the state (non-stationarity: the white screen is out). -/
def WilltWiederkehr (v : Nat → Nat) (s : Nat) : Prop :=
  ∀ n, Lebt (iter v n s) ∧ iter v n s ≠ iter v (n + 1) s

/-- A valuation is decadent if it destroys its own precondition in one stroke. -/
def Dekadent (v : Nat → Nat) : Prop := ∀ s, Lebt s → ¬ Lebt (v s)

/-- General lemma (Russell's point conceded: this is the definition of Dekadent, unfolded once). -/
theorem decadent_fails_return (v : Nat → Nat) (hd : Dekadent v) (s : Nat) (hs : Lebt s) :
    ¬ WilltWiederkehr v s := by
  intro hw
  have h1 : Lebt (v s) := (hw 1).1
  exact hd s hs h1

/-- A valuation that leaves the state where it is fails the test: it wills no return, since nothing differs. -/
theorem stationary_fails_return (v : Nat → Nat) (s : Nat) (h : v s = s) : ¬ WilltWiederkehr v s := by
  intro hw
  exact (hw 0).2 h.symm

def bejahen : Nat → Nat := fun s => s + 1      -- spends and adds force
def verneinen : Nat → Nat := fun _ => 0         -- the "physician" who cures life of itself
def einheit : Nat → Nat := fun _ => 1           -- the One: every state collapses into the same state
def wechsel : Nat → Nat := fun s => if s = 1 then 2 else 1  -- a bounded oscillation: 1, 2, 1, 2, ...

theorem iter_bejahen (n s : Nat) : iter bejahen n s = s + n := by
  induction n with
  | zero => rfl
  | succ k ih =>
    show bejahen (iter bejahen k s) = s + (k + 1)
    rw [ih]
    show s + k + 1 = s + (k + 1)
    omega

theorem bejahen_wills_return (s : Nat) (hs : Lebt s) : WilltWiederkehr bejahen s := by
  intro n
  refine ⟨?_, ?_⟩
  · rw [iter_bejahen]; unfold Lebt at *; omega
  · rw [iter_bejahen, iter_bejahen]; omega

theorem iter_wechsel_mem : ∀ n, iter wechsel n 1 = 1 ∨ iter wechsel n 1 = 2 := by
  intro n
  induction n with
  | zero => exact Or.inl rfl
  | succ k ih =>
    show wechsel (iter wechsel k 1) = 1 ∨ wechsel (iter wechsel k 1) = 2
    rcases ih with h | h <;> rw [h] <;> decide

/-- A bounded, oscillating valuation passes too: the test does not demand growth (Plato: bejahen is a scaling curve). -/
theorem wechsel_wills_return : WilltWiederkehr wechsel 1 := by
  intro n
  have step : iter wechsel (n + 1) 1 = wechsel (iter wechsel n 1) := rfl
  rcases iter_wechsel_mem n with h | h
  · refine ⟨?_, ?_⟩
    · unfold Lebt; rw [h]; decide
    · rw [step, h]; decide
  · refine ⟨?_, ?_⟩
    · unfold Lebt; rw [h]; decide
    · rw [step, h]; decide

theorem verneinen_decadent : Dekadent verneinen := by
  intro s _ h; exact absurd h (by unfold Lebt verneinen; decide)

/-- The One collapses every state into one (the white screen) ... -/
theorem einheit_collapses : ∀ s t, einheit s = einheit t := fun _ _ => rfl

/-- ... it is NOT decadent (it keeps the precondition alive; v1.0's prose was wrong to call it so) ... -/
theorem einheit_not_decadent : ¬ Dekadent einheit := by
  intro h
  exact h 1 (by unfold Lebt; decide) (by unfold Lebt einheit; decide)

/-- ... and it FAILS the strengthened return test: it does not die, it freezes. -/
theorem einheit_fails_return : ¬ WilltWiederkehr einheit 1 :=
  stationary_fails_return einheit 1 rfl

/-- Witnesses on all sides from the same living start s = 1. -/
theorem eternal_return_test :
    WilltWiederkehr bejahen 1 ∧ WilltWiederkehr wechsel 1 ∧ Dekadent verneinen ∧
    ¬ WilltWiederkehr verneinen 1 ∧ ¬ WilltWiederkehr einheit 1 :=
  ⟨bejahen_wills_return 1 (by unfold Lebt; decide), wechsel_wills_return, verneinen_decadent,
   decadent_fails_return verneinen verneinen_decadent 1 (by unfold Lebt; decide), einheit_fails_return⟩

end Nietzsche
