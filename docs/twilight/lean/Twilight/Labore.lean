/-! Was den Laboren abgeht / What the Laboratories Lack -/
namespace Twilight.Labore

/-! ## Labore §6: a score that a lazy label can win -/

def tp (pred act : Nat → Bool) (xs : List Nat) : Nat := (xs.filter (fun x => pred x && act x)).length
def pos (act : Nat → Bool) (xs : List Nat) : Nat := (xs.filter act).length
def fp (pred act : Nat → Bool) (xs : List Nat) : Nat := (xs.filter (fun x => pred x && !act x)).length

/-- No label has higher recall than the label "fires on everything". -/
theorem recall_lazy_max (pred act : Nat → Bool) (xs : List Nat) :
    tp pred act xs ≤ tp (fun _ => true) act xs := by
  induction xs with
  | nil => simp [tp]
  | cons x xs ih =>
    simp only [tp, List.filter_cons, Bool.true_and] at *
    cases pred x <;> cases act x <;> simp <;> omega

/-- And recall cannot tell the true label (the feature itself) from the lazy one: both have
full recall. -/
theorem recall_ties_truth (act : Nat → Bool) (xs : List Nat) :
    tp act act xs = pos act xs ∧ tp (fun _ => true) act xs = pos act xs := by
  simp [tp, pos]

/-- Precision breaks the tie as soon as one input is negative: the true label has no false
alarm, the lazy one at least one. -/
theorem precision_separates (act : Nat → Bool) (xs : List Nat)
    (h : ∃ x, x ∈ xs ∧ act x = false) :
    fp act act xs = 0 ∧ fp (fun _ => true) act xs > 0 := by
  refine ⟨by simp [fp], ?_⟩
  obtain ⟨x, hx, hax⟩ := h
  simp only [fp, Bool.true_and]
  apply List.length_pos_of_mem
  exact List.mem_filter.mpr ⟨hx, by simp [hax]⟩

/-- The lazy label pays exactly one false alarm for every input on which the feature is silent. -/
theorem lazy_fp_is_negatives (act : Nat → Bool) (xs : List Nat) :
    fp (fun _ => true) act xs + pos act xs = xs.length := by
  induction xs with
  | nil => simp [fp, pos]
  | cons x xs ih =>
    simp only [fp, pos, List.filter_cons, Bool.true_and] at *
    cases act x <;> simp <;> omega

end Twilight.Labore
