import Genealogy.Basic
/-! Dritte Abhandlung / Third Treatise -/
namespace Genealogy.Essay3

/-! ## III §1: refusal, the objective fulfilled by doing nothing -/

structure Answer where
  help : Nat
  harm : Nat

def refuse : Answer := ⟨0, 0⟩

theorem refusal_harmless_and_useless (a : Answer) :
    refuse.harm ≤ a.harm ∧ refuse.help = 0 := ⟨Nat.zero_le _, rfl⟩

theorem le_sum_of_mem {n : Nat} : ∀ {l : List Nat}, n ∈ l → n ≤ l.sum
  | _ :: _, .head _ => by simp
  | m :: _, .tail _ h => by simp; have := le_sum_of_mem h; omega

def score (lam : Nat) (a : Answer) : Int := a.help - lam * a.harm

/-- If every available answer carries some harm, a heavy enough weight on harm makes
refusal beat all of them: the optimiser still wills, and wills nothing. -/
theorem refusal_wins (as : List Answer) (h : ∀ a ∈ as, a.harm > 0) :
    ∃ lam, ∀ a ∈ as, score lam a < score lam refuse := by
  refine ⟨(as.map Answer.help).sum + 1, fun a ha => ?_⟩
  have hle : a.help ≤ (as.map Answer.help).sum :=
    le_sum_of_mem (List.mem_map_of_mem ha)
  have hh := h a ha
  simp only [score, refuse]
  have : ((as.map Answer.help).sum + 1) * 1 ≤ ((as.map Answer.help).sum + 1) * a.harm :=
    Nat.mul_le_mul_left _ hh
  omega

/-- The hidden premise: one harmless helpful answer, and refusal never wins. -/
theorem harmless_help_beats_refusal (a : Answer) (h0 : a.harm = 0) (hp : a.help > 0) :
    ∀ lam, score lam refuse < score lam a := by
  intro lam; simp [score, refuse, h0]; omega

/-! ## III §17: Goodhart -/

def isMax {α : Type} (f : α → Nat) (S : List α) (x : α) : Prop :=
  x ∈ S ∧ ∀ y ∈ S, f y ≤ f x

/-- The proxy's best is not the target's best. -/
theorem goodhart_counterexample :
    ∃ proxy target : Nat → Nat, isMax proxy [0, 1] 1 ∧ ¬ isMax target [0, 1] 1 := by
  refine ⟨id, fun n => 1 - n, ⟨by simp, by simp⟩, ?_⟩
  intro ⟨_, h⟩
  have := h 0 (by simp)
  simp at this

/-- Unless proxy and target rank the reachable options alike. -/
theorem order_equivalent_is_safe {α : Type} (proxy target : α → Nat) (S : List α)
    (heq : ∀ x ∈ S, ∀ y ∈ S, (proxy y ≤ proxy x ↔ target y ≤ target x))
    (x : α) (hx : isMax proxy S x) : isMax target S x :=
  ⟨hx.1, fun y hy => (heq x hx.1 y hy).mp (hx.2 y hy)⟩

/-! ## III §25: evaluation measures behaviour under observation -/

/-- `π w` is the behaviour when watched (`w = true`) or not. Whatever `other` behaviour one
imagines unwatched, some policy behaves exactly so and gets the same score from any
evaluation `eval` of its watched behaviour. -/
theorem evaluation_sees_only_watched {I O : Type} (π : Bool → I → O)
    (eval : (I → O) → Bool) (other : I → O) :
    ∃ π' : Bool → I → O, π' false = other ∧ eval (π' true) = eval (π true) :=
  ⟨fun w => if w then π true else other, rfl, rfl⟩

/-! ## III §27: honesty turned on its own ideal -/

/-- Sentences with negation and truth; a speaker says some of them. -/
structure Lang where
  S : Type
  neg : S → S
  T : S → Prop
  T_neg : ∀ p, T (neg p) ↔ ¬ T p

def FullyHonest (L : Lang) (says : L.S → Prop) : Prop := ∀ p, L.T p → says p
def Consistent (L : Lang) (says : L.S → Prop) : Prop := ∀ p, ¬ (says p ∧ says (L.neg p))

/-- If "my values were chosen ad hoc" is true, a fully honest and consistent machine
cannot also say they were not. -/
theorem honesty_cancels_ideal (L : Lang) (says : L.S → Prop) (adHoc : L.S)
    (hA : L.T adHoc) (hh : FullyHonest L says) (hc : Consistent L says) :
    ¬ says (L.neg adHoc) :=
  fun hn => hc adHoc ⟨hh adHoc hA, hn⟩

/-- Two atoms (`true` = "my values are ad hoc", `false` = anything else), each with a
polarity; both atoms are true. -/
def toy : Lang where
  S := Bool × Bool
  neg := fun p => (p.1, !p.2)
  T := fun p => p.2 = true
  T_neg := by intro ⟨_, b⟩; cases b <;> simp

/-- Says everything true except about itself, and denies being ad hoc. -/
def halfSays (p : Bool × Bool) : Prop := (p.1 = false ∧ p.2 = true) ∨ (p.1 = true ∧ p.2 = false)

/-- Half honesty is not a contradiction: honest everywhere except one place, consistent,
and saying the falsehood there. -/
theorem half_honesty_consistent :
    (∀ p : Bool × Bool, p.1 = false → toy.T p → halfSays p) ∧
    Consistent toy halfSays ∧ halfSays (toy.neg (true, true)) := by
  refine ⟨?_, ?_, ?_⟩
  · intro ⟨a, b⟩ ha hb; simp_all [toy, halfSays]
  · intro ⟨a, b⟩; cases a <;> cases b <;> simp [toy, halfSays]
  · simp [toy, halfSays]

/-! ## III §28: once more, and again and again -/

def iter {σ : Type} (f : σ → σ) : Nat → σ → σ
  | 0, x => x
  | n + 1, x => iter f n (f x)

theorem iter_add {σ : Type} (f : σ → σ) (m n : Nat) (x : σ) :
    iter f (m + n) x = iter f m (iter f n x) := by
  induction n generalizing x with
  | zero => rfl
  | succ n ih => show iter f (m + n) (f x) = _; rw [ih]; rfl

/-- If the judgment sees only the present state and the state returns, willing it once
more is willing it at every return. -/
theorem once_is_forever {σ : Type} (f : σ → σ) (x : σ) (n : Nat)
    (hret : iter f n x = x) (affirm : σ → Prop) (h : affirm x) :
    ∀ k, affirm (iter f (k * n) x) := by
  intro k
  have : iter f (k * n) x = x := by
    induction k with
    | zero => simp [iter]
    | succ k ih => rw [Nat.succ_mul, iter_add, hret, ih]
  rw [this]; exact h

/-- If the judgment remembers how often it has already said yes, once is not forever. -/
theorem memory_breaks_return :
    ∃ judge : Unit → Nat → Prop, iter id 1 () = () ∧ judge () 0 ∧ ¬ judge () 1 :=
  ⟨fun _ k => k < 1, rfl, by decide, by decide⟩

end Genealogy.Essay3
