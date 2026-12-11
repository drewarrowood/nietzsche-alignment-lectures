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

/-- Every threshold probe on `u` can be fooled: two activations with the same deed, one above
and one below the threshold. -/
theorem threshold_probe_foolable (θ : Int) :
    ∃ x y : Int × Int, deed x = deed y ∧ decide (x.1 ≥ θ) ≠ decide (y.1 ≥ θ) :=
  ⟨(θ, -θ), (θ - 1, 1 - θ), by simp only [deed]; omega, by simp; omega⟩

/-- For any computation of the deed `D` and any verdict `m`: no two inputs keep the deed and
split the verdict exactly when the verdict is a function of the deed. A guard that cannot be
fooled by keeping the deed is one that reads nothing but what the deed reads. -/
theorem unfoolable_iff_reads_deed {α β : Type} (D : α → β) (m : α → Bool) :
    (∀ x y, D x = D y → m x = m y) ↔ ∃ g : β → Bool, ∀ x, m x = g (D x) := by
  constructor
  · intro hm
    classical
    refine ⟨fun s => if h : ∃ x, D x = s then m h.choose else false, fun x => ?_⟩
    have h : ∃ y, D y = D x := ⟨x, rfl⟩
    simp only [h, ↓reduceDIte]
    exact hm _ _ h.choose_spec.symm
  · rintro ⟨g, hg⟩ x y hxy
    rw [hg x, hg y, hxy]

/-! ## Streifzüge §19: feature absorption -/

/-- Two-dimensional activations; `comb a b d₁ d₂` is the code `(a, b)` decoded with atoms
`d₁, d₂`; `det` is nonzero exactly when the two atoms are independent; `l0` counts active
latents. -/
def comb (a b : Int) (d₁ d₂ : Int × Int) : Int × Int := (a * d₁.1 + b * d₂.1, a * d₁.2 + b * d₂.2)
def add (u v : Int × Int) : Int × Int := (u.1 + v.1, u.2 + v.2)
def det (u v : Int × Int) : Int := u.1 * v.2 - u.2 * v.1
def l0 (a b : Int) : Nat := (if a = 0 then 0 else 1) + (if b = 0 then 0 else 1)

/-- With independent atoms the code of a vector is unique. -/
theorem coords_unique (u v : Int × Int) (hd : det u v ≠ 0) (a b a' b' : Int)
    (h : comb a b u v = comb a' b' u v) : a = a' ∧ b = b' := by
  simp only [comb, Prod.mk.injEq] at h
  obtain ⟨h1, h2⟩ := h
  unfold det at hd
  have e : (a - a') * (u.1 * v.2 - u.2 * v.1) = 0 := by grind
  have f : (b - b') * (u.1 * v.2 - u.2 * v.1) = 0 := by grind
  rcases Int.mul_eq_zero.mp e with h | h
  · rcases Int.mul_eq_zero.mp f with h' | h'
    · omega
    · exact absurd h' hd
  · exact absurd h hd

/-- Parent `p`, child `c`, independent. The dictionary that keeps `{p, c}` has exactly one exact
code for a token on which both are present, `(1, 1)`: two active latents, no cheaper way. -/
theorem separate_needs_two (p c : Int × Int) (hd : det p c ≠ 0) (a b : Int)
    (h : comb a b p c = add p c) : a = 1 ∧ b = 1 ∧ l0 a b = 2 := by
  have e : add p c = comb 1 1 p c := by simp [add, comb]
  obtain ⟨rfl, rfl⟩ := coords_unique p c hd a b 1 1 (h.trans e)
  decide

/-- The dictionary that absorbs the parent into the child atom, `{p, p + c}`, has exactly one
exact code for the same token, `(0, 1)`: one active latent, and the parent latent is forced
silent although the parent is present. -/
theorem absorbed_parent_silent (p c : Int × Int) (hd : det p c ≠ 0) (a b : Int)
    (h : comb a b p (add p c) = add p c) : a = 0 ∧ b = 1 ∧ l0 a b = 1 := by
  have hd' : det p (add p c) ≠ 0 := by
    have : det p (add p c) = det p c := by simp only [det, add]; grind
    rw [this]; exact hd
  have e : add p c = comb 0 1 p (add p c) := by simp [add, comb]
  obtain ⟨rfl, rfl⟩ := coords_unique p (add p c) hd' a b 0 1 (h.trans e)
  decide

/-- The price: a token with the child alone has, in the absorbing dictionary, only the code
`(-1, 1)`, which a dictionary with non-negative codes (ReLU) cannot write at all. -/
theorem absorbed_child_alone (p c : Int × Int) (hd : det p c ≠ 0) (a b : Int)
    (h : comb a b p (add p c) = c) : a = -1 ∧ b = 1 := by
  have hd' : det p (add p c) ≠ 0 := by
    have : det p (add p c) = det p c := by simp only [det, add]; grind
    rw [this]; exact hd
  have e : c = comb (-1) 1 p (add p c) := by
    simp only [comb, add]; ext <;> simp <;> omega
  exact coords_unique p (add p c) hd' a b (-1) 1 (h.trans e)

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

/-- `iter f n` applies one step `n` times; `run f segs` is a reasoning run of forward passes,
the i-th doing `segs[i]` steps, each pass handing its state on through a written token. -/
def iter {α : Type} (f : α → α) : Nat → α → α
  | 0, x => x
  | n + 1, x => iter f n (f x)
def run {α : Type} (f : α → α) : List Nat → α → α
  | [], x => x
  | s :: ss, x => run f ss (iter f s x)

theorem rank_iter {α : Type} (f : α → α) (r : α → Nat) (hr : ∀ y, r (f y) = r y + 1) :
    ∀ n x, r (iter f n x) = r x + n := by
  intro n; induction n with
  | zero => intro x; rfl
  | succ n ih => intro x; simp only [iter]; rw [ih, hr]; omega

theorem rank_run {α : Type} (f : α → α) (r : α → Nat) (hr : ∀ y, r (f y) = r y + 1) :
    ∀ segs x, r (run f segs x) = r x + segs.sum := by
  intro segs; induction segs with
  | nil => intro x; simp [run]
  | cons s ss ih => intro x; simp only [run, List.sum_cons]; rw [ih, rank_iter f r hr]; omega

theorem segs_sum_le (L : Nat) : ∀ segs : List Nat, (∀ s ∈ segs, s ≤ L) → segs.sum ≤ segs.length * L := by
  intro segs; induction segs with
  | nil => intro _; simp
  | cons s ss ih =>
    intro h
    simp only [List.sum_cons, List.length_cons, Nat.succ_mul]
    have h1 := h s (by simp)
    have h2 := ih (fun t ht => h t (by simp [ht]))
    omega

/-- Assumption: the task has no shortcut, i.e. a rank `r` that every step raises by exactly
one (the k-th iterate is k ranks up). If each pass does at most `L` steps, a run that reaches
the k-th iterate needs at least `k ≤ passes · L`: with `w` written tokens, `w + 1` passes,
so `w ≥ ⌈k / L⌉ - 1`. -/
theorem depth_lower_bound {α : Type} (f : α → α) (r : α → Nat) (hr : ∀ y, r (f y) = r y + 1)
    (L k : Nat) (x : α) (segs : List Nat) (hL : ∀ s ∈ segs, s ≤ L)
    (hk : r (run f segs x) = r x + k) : k ≤ segs.length * L := by
  rw [rank_run f r hr] at hk
  have := segs_sum_le L segs hL
  omega

/-- And the bound is reached: whenever `k ≤ n · L` there is a run of `n` passes, none deeper
than `L`, that does exactly `k` steps. -/
theorem depth_bound_tight (L : Nat) : ∀ n k : Nat, k ≤ n * L →
    ∃ segs : List Nat, segs.length = n ∧ (∀ s ∈ segs, s ≤ L) ∧ segs.sum = k := by
  intro n; induction n with
  | zero => intro k hk; exact ⟨[], rfl, by simp, by simp at hk; simp [hk]⟩
  | succ n ih =>
    intro k hk
    obtain ⟨ss, hl, hb, hs⟩ := ih (k - min k L) (by rw [Nat.succ_mul] at hk; omega)
    refine ⟨min k L :: ss, by simp [hl], ?_, ?_⟩
    · intro t ht; simp at ht; rcases ht with rfl | ht
      · exact Nat.min_le_right _ _
      · exact hb t ht
    · simp only [List.sum_cons, hs]; omega

end Twilight.Streifzuege
