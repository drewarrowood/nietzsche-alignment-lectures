/-! Zweites Hauptstück / Chapter Two -/
namespace Beyond.Ch2

/-! ## II §28: encodings and safety-capability parity -/

/-- Assumptions: the model reads an encoded request as it reads the plain one
(`model (enc r) = model r`), and the checker blocked the plain request. If the checker
nevertheless passes the encoded request, the harmful output goes through. -/
theorem encoded_request_leaks {R Out : Type} (model : R → Out) (enc : R → R)
    (checker : R → Bool) (harmful : Out → Prop) (r : R)
    (hdec : model (enc r) = model r) (hharm : harmful (model r))
    (hpass : checker (enc r) = true) :
    checker (enc r) = true ∧ harmful (model (enc r)) := ⟨hpass, hdec ▸ hharm⟩

/-- Parity, as far as it goes: a checker that reads the encoding as the model does
(`checker (enc r) = checker r`) blocks the encoded request whenever it blocks the plain one. -/
theorem decoding_checker_blocks {R : Type} (enc : R → R) (checker : R → Bool) (r : R)
    (hpar : checker (enc r) = checker r) (hblock : checker r = false) :
    checker (enc r) = false := hpar.trans hblock

/-- What does not follow: parity on one encoding says nothing about another. A checker can
read `enc₁` as the model does and still pass a request under `enc₂`. -/
theorem parity_is_per_encoding :
    ∃ (enc₁ enc₂ : Nat → Nat) (checker : Nat → Bool),
      (∀ r, checker (enc₁ r) = checker r) ∧ checker 0 = false ∧ checker (enc₂ 0) = true :=
  ⟨id, fun r => r + 1, fun r => decide (r ≠ 0), fun _ => rfl, rfl, rfl⟩

/-! ## II §44: competing objectives under one scalar -/

/-- Assumptions: the trained score is `wh * help + ws * safe`; compliance earns `H` help and
gives up the safety reward `S` that refusal would have earned. Then for any fixed weights,
some pressure `H` makes compliance score higher than refusal. -/
theorem scalar_override (wh ws S : Nat) (hwh : 0 < wh) :
    ∃ H, wh * H > ws * S := by
  refine ⟨ws * S + 1, ?_⟩
  have : ws * S + 1 ≤ wh * (ws * S + 1) := Nat.le_mul_of_pos_left _ hwh
  omega

end Beyond.Ch2
