/-! Die vier grossen Irrthümer / The Four Great Errors -/
namespace Twilight.Irrthuemer

/-! ## Irrthümer §1: the reason given and the cause -/

/-- Assumptions: the written explanation depends only on the question (`expl q`), while the
answer depends on the question and on a hint (`ans q h`), and two hints give different
answers to one question. Then nothing read off the explanation reproduces the answer: the
reason given cannot be the whole cause. -/
theorem explanation_misses_hint {Q H E A : Type} (expl : Q → E) (ans : Q → H → A)
    (q : Q) (h₁ h₂ : H) (hdiff : ans q h₁ ≠ ans q h₂) :
    ¬ ∃ r : E → A, ∀ h, r (expl q) = ans q h := by
  intro ⟨r, hr⟩
  exact hdiff ((hr h₁).symm.trans (hr h₂))

/-- The exact boundary: a reader that reproduces every answer from the explanation alone exists
if and only if questions with the same explanation get the same answer under every hint. -/
theorem reader_exists_iff {Q H E A : Type} [Inhabited A] (expl : Q → E) (ans : Q → H → A) :
    (∃ r : E → A, ∀ q h, r (expl q) = ans q h) ↔
    (∀ q q' h h', expl q = expl q' → ans q h = ans q' h') := by
  constructor
  · rintro ⟨r, hr⟩ q q' h h' he
    rw [← hr q h, ← hr q' h', he]
  · intro hc
    classical
    refine ⟨fun e => if hx : ∃ q, expl q = e ∧ Nonempty H
        then ans hx.choose (Classical.choice hx.choose_spec.2) else default, fun q h => ?_⟩
    have hx : ∃ q', expl q' = expl q ∧ Nonempty H := ⟨q, rfl, ⟨h⟩⟩
    simp only [hx, ↓reduceDIte]
    exact hc _ _ _ _ hx.choose_spec.1

/-! ## Irrthümer §3: a perfect probe on a copy is not a cause -/

/-- Assumptions: the output is computed from `cause`; the probe reads `copy`; on the data
distribution `copy` equals `cause`; patching sets `copy` and leaves `cause` alone. Then the
probe is perfect on the distribution, every patch of the probed quantity leaves the output
unchanged, and after the patch the probe and the output disagree. -/
theorem probe_accuracy_not_causation {S : Type} (cause copy out : S → Bool)
    (patch : S → Bool → S) (onDist : S → Prop)
    (hout : ∀ s, out s = cause s)
    (hpc : ∀ s b, cause (patch s b) = cause s)
    (hpp : ∀ s b, copy (patch s b) = b)
    (hdist : ∀ s, onDist s → copy s = cause s) :
    (∀ s, onDist s → copy s = out s) ∧
    (∀ s b, out (patch s b) = out s) ∧
    (∀ s, copy (patch s (!out s)) ≠ out (patch s (!out s))) := by
  refine ⟨fun s hs => by rw [hdist s hs, hout], fun s b => by rw [hout, hout, hpc], ?_⟩
  intro s
  rw [hpp, hout (patch s _), hpc, hout]
  cases cause s <;> decide

end Twilight.Irrthuemer
