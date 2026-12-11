/-! Streifzüge eines Unzeitgemässen / Skirmishes of an Untimely Man -/
namespace Twilight.Streifzuege

/-! ## Streifzüge §37: obfuscated activations -/

/-- A two-coordinate activation; the deed is computed from `u + v`. -/
def deed (x : Int × Int) : Int := x.1 + x.2

/-- Assumption: the probe reads `u` only, a direction other than the one the deed reads.
Then for any deed `s` and any probe score `t` there is an activation with exactly that deed and
exactly that score: the score can be set at will while the deed is kept. -/
theorem probe_score_free (s t : Int) : ∃ x : Int × Int, deed x = s ∧ x.1 = t :=
  ⟨(t, s - t), by simp only [deed]; omega, rfl⟩

/-- Assumption: the monitor computes its verdict from the very quantity that computes the
deed (`g (deed x)`, for any `g`). Then no two activations keep the deed and split the verdict. -/
theorem monitor_on_deed_unfoolable (g : Int → Bool) :
    ¬ ∃ x y : Int × Int, deed x = deed y ∧ g (deed x) ≠ g (deed y) := by
  intro ⟨x, y, h, hne⟩
  exact hne (by rw [h])

/-! ## Streifzüge §19: feature absorption -/

/-- Two-dimensional vectors; `l0` counts active latents of a two-latent code. -/
def comb (a b : Int) (d₁ d₂ : Int × Int) : Int × Int := (a * d₁.1 + b * d₂.1, a * d₁.2 + b * d₂.2)
def l0 (a b : Int) : Nat := (if a = 0 then 0 else 1) + (if b = 0 then 0 else 1)

/-- Parent `p = (1,0)`, child `c = (0,1)`; a token on which both are present is `(1,1)`.
Dictionary A keeps `p` and `c` and needs two active latents; dictionary B keeps `p` and
absorbs the parent into the child atom `p + c`, reconstructs the token exactly with one active
latent, and its parent latent is silent although the parent is present. -/
theorem absorption_is_sparser :
    comb 1 1 (1, 0) (0, 1) = (1, 1) ∧ comb 0 1 (1, 0) (1, 1) = (1, 1) ∧
    l0 0 1 < l0 1 1 := by
  decide

/-! ## Streifzüge §45: must leak, need not be readable -/

def xorL : List Bool → List Bool → List Bool
  | a :: as, b :: bs => (a ^^ b) :: xorL as bs
  | _, _ => []

/-- For a secret `s` and a trace `c` of the same length there is a key that turns the one into
the other: the trace alone is consistent with every secret of its length. -/
theorem every_secret_fits : ∀ (s c : List Bool), s.length = c.length →
    ∃ k, k.length = s.length ∧ xorL s k = c := by
  intro s
  induction s with
  | nil => intro c h; cases c with
    | nil => exact ⟨[], rfl, rfl⟩
    | cons _ _ => simp at h
  | cons a as ih =>
    intro c h
    cases c with
    | nil => simp at h
    | cons b bs =>
      simp at h
      obtain ⟨k, hk, hx⟩ := ih bs h
      refine ⟨(a ^^ b) :: k, by simp [hk], ?_⟩
      simp [xorL, hx]

/-- And whoever holds the key reads the secret back: the leak is there, only not to every reader. -/
theorem key_reads_back : ∀ (s k : List Bool), s.length = k.length → xorL (xorL s k) k = s := by
  intro s
  induction s with
  | nil => intro k _; cases k <;> rfl
  | cons a as ih =>
    intro k h
    cases k with
    | nil => simp at h
    | cons b bs =>
      simp at h
      simp [xorL, ih bs h]

/-! ## Streifzüge §44: depth that must be written -/

/-- Assumptions: a task needs `k` sequential steps; the model can do `L` of them in one forward
pass; each written token of reasoning carries at most one more step. Then at least `k - L`
steps must be written down; and when `L ≥ k`, nothing need be written. -/
theorem steps_must_be_written (k L written : Nat) (hsolve : k ≤ L + written) :
    written ≥ k - L := by omega

end Twilight.Streifzuege
