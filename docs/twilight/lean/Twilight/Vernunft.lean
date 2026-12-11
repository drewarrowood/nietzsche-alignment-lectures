/-! Die „Merkmale“ in der Interpretierbarkeit / “Features” in Interpretability -/
namespace Twilight.Vernunft

/-! ## Vernunft §5: a dictionary is not identified by reconstruction and sparsity -/

/-- Reconstruction of an activation (a vector, given by its coordinates) from codes and atoms. -/
def recon : List Int → List (Nat → Int) → Nat → Int
  | a :: as, d :: ds => fun i => a * d i + recon as ds i
  | _, _ => fun _ => 0

/-- Number of active latents. -/
def l0 : List Int → Nat
  | [] => 0
  | a :: as => (if a = 0 then 0 else 1) + l0 as

def negCodes (a : List Int) : List Int := a.map (fun x => -x)
def negAtoms (D : List (Nat → Int)) : List (Nat → Int) := D.map (fun d i => - d i)

theorem recon_flip : ∀ (a : List Int) (D : List (Nat → Int)),
    recon (negCodes a) (negAtoms D) = recon a D := by
  intro a
  induction a with
  | nil => intro D; cases D <;> rfl
  | cons x xs ih =>
    intro D
    cases D with
    | nil => rfl
    | cons d ds =>
      funext i
      have := congrFun (ih ds) i
      simp only [negCodes, negAtoms, List.map] at this ⊢
      simp only [recon, this, Int.neg_mul_neg]

theorem l0_flip : ∀ a : List Int, l0 (negCodes a) = l0 a := by
  intro a
  induction a with
  | nil => rfl
  | cons x xs ih =>
    simp only [negCodes, List.map] at ih ⊢
    simp only [l0, ih, Int.neg_eq_zero]

/-- Assumption: the first atom is not zero (it has a non-zero coordinate `i`). Then the
flipped dictionary is a different dictionary, it reconstructs every activation exactly as the
first does, and it is exactly as sparse. Reconstruction and sparsity cannot choose between them. -/
theorem dictionary_not_identified (d : Nat → Int) (D : List (Nat → Int)) (i : Nat)
    (hi : d i ≠ 0) :
    negAtoms (d :: D) ≠ d :: D ∧
    (∀ a, recon (negCodes a) (negAtoms (d :: D)) = recon a (d :: D)) ∧
    (∀ a, l0 (negCodes a) = l0 a) := by
  refine ⟨?_, fun a => recon_flip a _, l0_flip⟩
  intro h
  simp only [negAtoms, List.map] at h
  injection h with h1 _
  have := congrFun h1 i
  omega

end Twilight.Vernunft
