/-! Drittes Hauptstück / Chapter Three -/
namespace Beyond.Ch3

/-! ## III §46: Pascal's mugging -/

/-- Model: the mugger claims a stake `V` with probability `1/n` and asks for `c`.
A naive expected-value reasoner pays when `V > n * c` (that is, `V / n > c`).
With unbounded stakes, every request can be made to pay. -/
theorem unbounded_is_muggable (n c : Nat) : ∃ V, V > n * c := ⟨n * c + 1, Nat.lt_succ_self _⟩

/-- Assumption: stakes are bounded by `B`. Then once `n * c ≥ B`, no claim makes it pay. -/
theorem bounded_refuses (n c B V : Nat) (hV : V ≤ B) (h : B ≤ n * c) : ¬ V > n * c := by
  omega

end Beyond.Ch3
