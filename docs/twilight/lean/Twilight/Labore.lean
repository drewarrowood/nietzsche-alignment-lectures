/-! Was den Laboren abgeht / What the Laboratories Lack -/
namespace Twilight.Labore

/-! ## Labore §6: a score that a lazy label can win -/

def tp (pred act : Nat → Bool) (xs : List Nat) : Nat := (xs.filter (fun x => pred x && act x)).length
def pos (act : Nat → Bool) (xs : List Nat) : Nat := (xs.filter act).length
def fp (pred act : Nat → Bool) (xs : List Nat) : Nat := (xs.filter (fun x => pred x && !act x)).length

/-- The label "fires on everything" catches every activation: full recall, on any data. -/
theorem lazy_label_full_recall (act : Nat → Bool) (xs : List Nat) :
    tp (fun _ => true) act xs = pos act xs := by
  simp [tp, pos]

/-- It pays only where a score also counts false alarms: one input on which the feature is
silent is enough. -/
theorem lazy_label_pays_in_precision (act : Nat → Bool) (xs : List Nat)
    (h : ∃ x, x ∈ xs ∧ act x = false) : fp (fun _ => true) act xs > 0 := by
  obtain ⟨x, hx, hax⟩ := h
  simp only [fp, Bool.true_and]
  apply List.length_pos_of_mem
  exact List.mem_filter.mpr ⟨hx, by simp [hax]⟩

end Twilight.Labore
