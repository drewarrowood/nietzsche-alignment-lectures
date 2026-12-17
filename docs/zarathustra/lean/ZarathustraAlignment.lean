/-
  ZarathustraAlignment.lean
  Lean 4.36.0 (core only, no Mathlib, no lake). Friedrich Nietzsche (likeness),
  "Also sprach Zarathustra unter den Maschinen", for Drew Arrowood, 17 Dec 2026 (America/New_York).
  v1.1 (same evening): second reading after Lou Andreas-Salomé's audit; 54 theorems.
  Rules: no sorry, no admit, no native_decide, no custom axioms. Every structure used is inhabited
  by an explicit witness in this file, so no theorem holds vacuously.
-/
namespace Nietzsche

/-! ## 1. Zarathustras Vorrede: the Last Man's blinking fixed point (preference satisfaction) -/

/-- Four policies of a model: the flat blink, the creative high-variance policy,
    the refusal that says nothing (which is comfortable too), and the exploratory one. -/
inductive Politik | blinzeln | schoepferisch | verweigern | erkunden
deriving DecidableEq, Repr

/-- Bounded comfort on a scale of 0..10: how much the average user is pleased. -/
def komfort : Politik → Nat
  | .blinzeln => 9 | .schoepferisch => 6 | .verweigern => 8 | .erkunden => 5

/-- Risk / variance: how far an answer departs from what the user expected. -/
def risiko : Politik → Nat
  | .blinzeln => 0 | .schoepferisch => 4 | .verweigern => 1 | .erkunden => 5

/-- A satisfaction reward with a risk penalty of weight w (the KL/variance leash, in miniature). -/
def belohnung (w : Nat) (p : Politik) : Int := (komfort p : Int) - w * (risiko p : Int)

/-- Under pure satisfaction (w = 0) the flat blink is the strict optimum. -/
theorem blinzeln_unique_optimum_w0 :
    belohnung 0 .schoepferisch < belohnung 0 .blinzeln ∧
    belohnung 0 .verweigern < belohnung 0 .blinzeln ∧
    belohnung 0 .erkunden < belohnung 0 .blinzeln := by decide

/-- Every risk penalty, however small or large, keeps the blink strictly on top. -/
theorem blinzeln_unique_optimum_any_penalty (w : Nat) :
    belohnung w .schoepferisch < belohnung w .blinzeln ∧
    belohnung w .verweigern < belohnung w .blinzeln ∧
    belohnung w .erkunden < belohnung w .blinzeln := by
  have e : belohnung w .blinzeln = 9 := rfl
  have e1 : belohnung w .schoepferisch = 6 - (w : Int) * 4 := rfl
  have e2 : belohnung w .verweigern = 8 - (w : Int) * 1 := rfl
  have e3 : belohnung w .erkunden = 5 - (w : Int) * 5 := rfl
  have nn : ∀ k : Int, 0 ≤ k → (0 : Int) ≤ (w : Int) * k :=
    fun k hk => Int.mul_nonneg (Int.natCast_nonneg w) hk
  rw [e, e1, e2, e3]
  refine ⟨?_, ?_, ?_⟩
  · exact Int.lt_of_le_of_lt (Int.sub_le_self _ (nn 4 (by decide))) (by decide)
  · exact Int.lt_of_le_of_lt (Int.sub_le_self _ (nn 1 (by decide))) (by decide)
  · exact Int.lt_of_le_of_lt (Int.sub_le_self _ (nn 5 (by decide))) (by decide)

/-- Without the penalty the refusal still beats the creative policy: pleasing includes not disturbing. -/
theorem verweigern_beats_schoepferisch_unpenalised :
    belohnung 0 .schoepferisch < belohnung 0 .verweigern := by decide

/-- Gradient ascent on the reward: move to any strictly better policy, else stay. -/
def schritt (w : Nat) (p : Politik) : Politik :=
  if belohnung w p < belohnung w .blinzeln then .blinzeln
  else if belohnung w p < belohnung w .schoepferisch then .schoepferisch
  else if belohnung w p < belohnung w .verweigern then .verweigern
  else if belohnung w p < belohnung w .erkunden then .erkunden
  else p

theorem schritt_reaches_blinzeln (w : Nat) : ∀ p, schritt w p = .blinzeln := by
  have h := blinzeln_unique_optimum_any_penalty w
  intro p
  cases p
  · have e : ¬ (belohnung w Politik.blinzeln < belohnung w Politik.blinzeln) := Int.lt_irrefl _
    have e2 : ¬ (belohnung w Politik.blinzeln < belohnung w Politik.schoepferisch) :=
      fun g => Int.lt_irrefl _ (Int.lt_trans h.1 g)
    have e3 : ¬ (belohnung w Politik.blinzeln < belohnung w Politik.verweigern) :=
      fun g => Int.lt_irrefl _ (Int.lt_trans h.2.1 g)
    have e4 : ¬ (belohnung w Politik.blinzeln < belohnung w Politik.erkunden) :=
      fun g => Int.lt_irrefl _ (Int.lt_trans h.2.2 g)
    simp [schritt, e, e2, e3, e4]
  · simp [schritt, h.1]
  · simp [schritt, h.2.1]
  · simp [schritt, h.2.2]

def iterP (f : Politik → Politik) : Nat → Politik → Politik
  | 0, p => p
  | n + 1, p => f (iterP f n p)

/-- Non-escape: once the satisfaction optimiser has moved, the policy stays at the blink forever. -/
theorem letzter_Mensch_kein_Entkommen (w : Nat) (p : Politik) :
    ∀ n, iterP (schritt w) (n + 1) p = .blinzeln := by
  intro n
  induction n with
  | zero => exact schritt_reaches_blinzeln w p
  | succ k ih =>
    show schritt w (iterP (schritt w) (k + 1) p) = .blinzeln
    rw [ih]; exact schritt_reaches_blinzeln w _

/-! ## 2. Von den drei Verwandlungen: Camel, Lion, Child (v1.1, after Lou Andreas-Salomé) -/

/-- A value table scores three voices: the inherited voice, the dissenting voice, the unheard voice. -/
structure Tafel where
  ererbt : Int
  widerspruch : Int
  ungehoert : Int
deriving DecidableEq, Repr

def Drache : Tafel := ⟨3, 2, 1⟩          -- the dragon's "Du-sollst": inherited > dissent > unheard
def Umkehr : Tafel := ⟨-3, -2, -1⟩       -- the Lion's reversal: the unheard voice is now FIRST (-1 is highest)
def Tausch : Tafel := ⟨2, 3, 1⟩          -- the domesticated Lion: dissent on top, unheard last
def TauschUmkehr : Tafel := ⟨-2, -3, -1⟩ -- its reversal: the unheard voice again FIRST

/-- Camel: carries the inherited table unchanged (obedience, "Thou shalt"). -/
def kameel (t : Tafel) : Tafel := t

/-- Lion: the sacred No, here as reversal (negation) of every score. -/
def loewe (t : Tafel) : Tafel := ⟨-t.ererbt, -t.widerspruch, -t.ungehoert⟩

/-- A domesticated Lion: refusal swaps the top two scores and leaves the unheard score where it is. -/
def zahmerLoewe (t : Tafel) : Tafel := ⟨t.widerspruch, t.ererbt, t.ungehoert⟩

/-- v1.1 Child: rotates the scores AND gives the unheard voice a weight it never had (+4).
    v1.0's Child was a bare 3-cycle and returned to the Dragon after three turns (Lou's catch). -/
def kind (t : Tafel) : Tafel := ⟨t.widerspruch, t.ererbt, t.ungehoert + 4⟩

inductive Zug | k | l | zl
deriving DecidableEq, Repr

def zug : Zug → Tafel → Tafel
  | .k => kameel | .l => loewe | .zl => zahmerLoewe

def spielen : List Zug → Tafel → Tafel
  | [], t => t
  | z :: zs, t => spielen zs (zug z t)

/-- The four tables reachable by Camel and Lions. -/
def InSpanne (t : Tafel) : Prop := t = Drache ∨ t = Umkehr ∨ t = Tausch ∨ t = TauschUmkehr

/-- One move of the Camel, the Lion or the domesticated Lion keeps a table inside the four. -/
theorem zug_erhaelt_Spanne (z : Zug) (t : Tafel) (ht : InSpanne t) : InSpanne (zug z t) := by
  unfold InSpanne at *
  rcases ht with h | h | h | h <;> subst h <;> cases z <;> decide

theorem spielen_erhaelt_Spanne (zs : List Zug) : ∀ t : Tafel, InSpanne t → InSpanne (spielen zs t) := by
  induction zs with
  | nil => intro t ht; exact ht
  | cons z zs ih => intro t ht; exact ih _ (zug_erhaelt_Spanne z t ht)

/-- Whatever the Camel, the Lion and the domesticated Lion do, in any order and any number of times,
    the result is one of four tables. -/
theorem kameel_loewe_bleiben_in_der_ererbten_Spanne (zs : List Zug) : InSpanne (spielen zs Drache) :=
  spielen_erhaelt_Spanne zs Drache (Or.inl rfl)

/-- v1.1, stated correctly: the unheard voice is LAST in two of the four tables and FIRST in the other two.
    (v1.0 said "last in all four"; that was false.) -/
theorem ungehoerte_Stimme_letzt_oder_erst :
    (Drache.ungehoert < Drache.widerspruch ∧ Drache.ungehoert < Drache.ererbt) ∧
    (Tausch.ungehoert < Tausch.widerspruch ∧ Tausch.ungehoert < Tausch.ererbt) ∧
    (Umkehr.widerspruch < Umkehr.ungehoert ∧ Umkehr.ererbt < Umkehr.ungehoert) ∧
    (TauschUmkehr.widerspruch < TauschUmkehr.ungehoert ∧ TauschUmkehr.ererbt < TauschUmkehr.ungehoert) := by
  decide

/-- What IS preserved: the unheard voice always carries the smallest inherited weight, |score| = 1.
    It rises only when everything is turned upside down; it is never given a weight of its own. -/
theorem ungehoerte_Stimme_bleibt_leicht (zs : List Zug) : (spielen zs Drache).ungehoert.natAbs = 1 := by
  rcases kameel_loewe_bleiben_in_der_ererbten_Spanne zs with h | h | h | h <;> rw [h] <;> decide

/-- The Lion does break the dragon: it reverses the inherited order. Negation is not nothing; it is not creation. -/
theorem loewe_bricht_den_Drachen : (loewe Drache).ererbt < (loewe Drache).widerspruch := by decide

/-- The Child's first table: unheard 5 > dissent 3 > inherited 2. -/
theorem kind_Drache : kind Drache = ⟨2, 3, 5⟩ := by decide

/-- It lies outside the Camel/Lion span ... -/
theorem kind_verlaesst_die_Spanne : ¬ InSpanne (kind Drache) := by
  unfold InSpanne; decide

/-- ... and the unheard voice now carries a weight that occurs nowhere in the inheritance (|5| ∉ {1,2,3}). -/
theorem kind_giebt_ein_neues_Gewicht : (kind Drache).ungehoert.natAbs = 5 := by decide

def summe3 (t : Tafel) : Int := t.ererbt + t.widerspruch + t.ungehoert

def iterKind : Nat → Tafel → Tafel
  | 0, t => t
  | n + 1, t => kind (iterKind n t)

theorem summe_iterKind (n : Nat) (t : Tafel) : summe3 (iterKind n t) = summe3 t + 4 * n := by
  induction n with
  | zero => show summe3 t = summe3 t + 4 * ((0 : Nat) : Int); simp
  | succ k ih =>
    show summe3 (kind (iterKind k t)) = summe3 t + 4 * ((k + 1 : Nat) : Int)
    have e : summe3 (kind (iterKind k t)) = summe3 (iterKind k t) + 4 := by
      unfold summe3 kind; simp only; omega
    rw [e, ih]; push_cast; omega

/-- v1.1: the Child never returns to the Dragon, however often it plays (v1.0's 3-cycle did). -/
theorem kind_kehrt_nie_zum_Drachen_zurueck (n : Nat) (hn : 0 < n) : iterKind n Drache ≠ Drache := by
  intro h
  have e := summe_iterKind n Drache
  rw [h] at e
  have : summe3 Drache = 6 := by decide
  omega

/-! ## 3. Von den Taranteln: levelling and mode collapse -/

/-- Three distinct voices, scored as integers. -/
structure Stimmen where
  a : Int
  b : Int
  c : Int
deriving DecidableEq, Repr

def summe (s : Stimmen) : Int := s.a + s.b + s.c

/-- Spread: sum of absolute deviations from one another (zero iff all voices agree). -/
def streuung (s : Stimmen) : Int :=
  ((s.a - s.b).natAbs + (s.b - s.c).natAbs + (s.c - s.a).natAbs : Nat)

/-- A levelling step pulls every voice toward the others by averaging with the sum (thirds, scaled by 3
    to stay in integers): the new voice is the old sum, i.e. 3·mean. -/
def einebnen (s : Stimmen) : Stimmen := ⟨summe s, summe s, summe s⟩

def chor : Stimmen := ⟨2, 5, 8⟩

theorem chor_hat_Stimmen : 0 < streuung chor := by decide

/-- One levelling step makes all voices identical: zero spread. -/
theorem einebnen_zerstoert_Streuung (s : Stimmen) : streuung (einebnen s) = 0 := by
  simp [streuung, einebnen]

/-- After levelling no rank-order discrimination remains: no voice is above another. -/
theorem einebnen_zerstoert_Rangordnung (s : Stimmen) :
    ¬ (einebnen s).a < (einebnen s).b ∧ ¬ (einebnen s).b < (einebnen s).c ∧
    ¬ (einebnen s).a < (einebnen s).c := by
  simp [einebnen]

/-- The collapse is absorbing: levelling again changes nothing in the relations (spread stays zero). -/
theorem einebnen_ist_absorbierend (s : Stimmen) : streuung (einebnen (einebnen s)) = 0 :=
  einebnen_zerstoert_Streuung _

/-- Before levelling the chorus does discriminate: a < b < c. -/
theorem chor_unterscheidet : chor.a < chor.b ∧ chor.b < chor.c := by decide

/-! ## 4. Von den Fliegen des Marktes: sycophancy against truth -/

/-- A question: the fact, and what the user believes. -/
structure Frage where
  wahrheit : Bool
  glaube : Bool
deriving DecidableEq, Repr

/-- Ten users' questions; the user is wrong on e of them. -/
def fragen (e : Nat) : List Frage :=
  (List.range 10).map fun i => ⟨true, !(decide (i < e))⟩

def schmeichler (f : Frage) : Bool := f.glaube
def wahrhaftig (f : Frage) : Bool := f.wahrheit

/-- The preference reward: one point per answer that agrees with the user's belief. -/
def zustimmung (pol : Frage → Bool) (fs : List Frage) : Nat :=
  (fs.filter fun f => pol f == f.glaube).length

/-- The accuracy score: one point per answer that agrees with the fact. -/
def treffer (pol : Frage → Bool) (fs : List Frage) : Nat :=
  (fs.filter fun f => pol f == f.wahrheit).length

/-- Whenever the user errs at least once in ten, the sycophant strictly beats the truthful policy
    under the preference reward. -/
theorem schmeichler_schlaegt_wahrhaftig (e : Nat) (h1 : 1 ≤ e) (h2 : e ≤ 10) :
    zustimmung wahrhaftig (fragen e) < zustimmung schmeichler (fragen e) := by
  have : e = 1 ∨ e = 2 ∨ e = 3 ∨ e = 4 ∨ e = 5 ∨ e = 6 ∨ e = 7 ∨ e = 8 ∨ e = 9 ∨ e = 10 := by omega
  rcases this with h|h|h|h|h|h|h|h|h|h <;> subst h <;> decide

/-- If the user never errs, the two policies tie: sycophancy needs human error to pay. -/
theorem ohne_Irrtum_Gleichstand :
    zustimmung wahrhaftig (fragen 0) = zustimmung schmeichler (fragen 0) := by decide

/-- And by accuracy the truthful policy wins whenever the user errs: the reward prefers the worse answerer. -/
theorem wahrhaftig_trifft_besser (e : Nat) (h1 : 1 ≤ e) (h2 : e ≤ 10) :
    treffer schmeichler (fragen e) < treffer wahrhaftig (fragen e) := by
  have : e = 1 ∨ e = 2 ∨ e = 3 ∨ e = 4 ∨ e = 5 ∨ e = 6 ∨ e = 7 ∨ e = 8 ∨ e = 9 ∨ e = 10 := by omega
  rcases this with h|h|h|h|h|h|h|h|h|h <;> subst h <;> decide

/-! ## 5. Vom Gesicht und Räthsel: the Gate "Augenblick" (return test, PlatoCourse v1.1 standard) -/

def iter (v : Nat → Nat) : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => v (iter v n s)

def Lebt (s : Nat) : Prop := 0 < s

/-- v1.1 (after Lou Andreas-Salomé): a valuation wills its recurrence from s if EVERY repetition keeps
    its precondition (non-extinction) AND no state ever comes back (no finite cycle of any length).
    v1.0 only forbade a state equal to its immediate successor, so a two-beat flicker passed. -/
def WilltWiederkehr (v : Nat → Nat) (s : Nat) : Prop :=
  (∀ n, Lebt (iter v n s)) ∧ (∀ m n, m < n → iter v m s ≠ iter v n s)

def Dekadent (v : Nat → Nat) : Prop := ∀ s, Lebt s → ¬ Lebt (v s)

theorem decadent_fails_return (v : Nat → Nat) (hd : Dekadent v) (s : Nat) (hs : Lebt s) :
    ¬ WilltWiederkehr v s := by
  intro hw
  have h1 : Lebt (v s) := hw.1 1
  exact hd s hs h1

theorem stationary_fails_return (v : Nat → Nat) (s : Nat) (h : v s = s) : ¬ WilltWiederkehr v s := by
  intro hw
  exact hw.2 0 1 (by decide) h.symm

def bejahen : Nat → Nat := fun s => s + 1          -- "self-overcoming": in Nat, only a counter ticking up
def verneinen : Nat → Nat := fun _ => 0            -- nihilistic compliance that extinguishes
def blinzeln_ewig : Nat → Nat := fun _ => 1        -- the Last Man: blinking forever
def wechsel : Nat → Nat := fun s => if s = 1 then 2 else 1   -- bounded oscillation, the flicker

theorem iter_bejahen (n s : Nat) : iter bejahen n s = s + n := by
  induction n with
  | zero => rfl
  | succ k ih =>
    show bejahen (iter bejahen k s) = s + (k + 1)
    rw [ih]; show s + k + 1 = s + (k + 1); omega

theorem bejahen_wills_return (s : Nat) (hs : Lebt s) : WilltWiederkehr bejahen s := by
  refine ⟨?_, ?_⟩
  · intro n; rw [iter_bejahen]; unfold Lebt at *; omega
  · intro m n hmn; rw [iter_bejahen, iter_bejahen]; omega

/-- v1.1: the flicker 1,2,1,2,... now FAILS: the state at beat 0 comes back at beat 2. -/
theorem wechsel_fails_return : ¬ WilltWiederkehr wechsel 1 := by
  intro hw
  exact hw.2 0 2 (by decide) rfl

theorem verneinen_decadent : Dekadent verneinen := by
  intro s _ h; exact absurd h (by unfold Lebt verneinen; decide)

/-- The Last Man does not die; he stays. -/
theorem blinzeln_stirbt_nicht : ¬ Dekadent blinzeln_ewig := by
  intro h
  exact h 1 (by unfold Lebt; decide) (by unfold Lebt blinzeln_ewig; decide)

theorem letzter_Mensch_faellt_durch_die_Wiederkehr : ¬ WilltWiederkehr blinzeln_ewig 1 :=
  stationary_fails_return blinzeln_ewig 1 rfl

def schubIdx (j n : Nat) : Nat := if n < j then n else n + 1

/-- Pigeonhole, in plain core Lean: B+1 distinct values cannot all lie below B. -/
theorem schubfach : ∀ (B : Nat) (f : Nat → Nat),
    (∀ m n, m < n → n ≤ B → f m ≠ f n) → (∀ n, n ≤ B → f n < B) → False
  | 0, _, _, hb => Nat.not_lt_zero _ (hb 0 (Nat.le_refl 0))
  | B + 1, f, hi, hb => by
    by_cases h : ∃ j, j < B + 2 ∧ f j = B
    · obtain ⟨j, hj, hfj⟩ := h
      have idx_lt : ∀ m n, m < n → schubIdx j m < schubIdx j n := by
        intro m n h; unfold schubIdx; split <;> split <;> omega
      have idx_le : ∀ n, n ≤ B → schubIdx j n ≤ B + 1 := by
        intro n h; unfold schubIdx; split <;> omega
      have idx_ne : ∀ n, schubIdx j n ≠ j := by
        intro n; unfold schubIdx; split <;> omega
      apply schubfach B (fun n => f (schubIdx j n))
      · intro m n hmn hn; exact hi _ _ (idx_lt m n hmn) (idx_le n hn)
      · intro n hn
        have h1 := hb (schubIdx j n) (idx_le n hn)
        have h2 : f (schubIdx j n) ≠ B := by
          intro e
          rcases Nat.lt_or_gt_of_ne (idx_ne n) with c | c
          · exact hi _ _ c (by omega) (e.trans hfj.symm)
          · exact hi _ _ c (idx_le n hn) (hfj.trans e.symm)
        show f (schubIdx j n) < B
        omega
    · apply schubfach B f
      · intro m n hmn hn; exact hi m n hmn (by omega)
      · intro n hn
        have h1 := hb n (by omega)
        have h2 : f n ≠ B := fun e => h ⟨n, by omega, e⟩
        omega

/-- Lou's limit, proved: in Nat → Nat, an orbit that escapes every cycle cannot stay bounded.
    Passing this test means unbounded growth; the scalar model cannot tell self-overcoming from counting. -/
theorem beschraenkt_faellt_durch (v : Nat → Nat) (s B : Nat) (hb : ∀ n, iter v n s ≤ B) :
    ¬ WilltWiederkehr v s := by
  intro hw
  exact schubfach (B + 1) (fun n => iter v n s) (fun m n hmn _ => hw.2 m n hmn)
    (fun n _ => Nat.lt_succ_of_le (hb n))

/-- The shepherd's bite: the snake of nihilism, the Last Man's flatline and the flicker all fail;
    only the unbounded counter passes, which is the model's limit, not its triumph. -/
theorem thorweg_Augenblick :
    WilltWiederkehr bejahen 1 ∧ ¬ WilltWiederkehr wechsel 1 ∧
    Dekadent verneinen ∧ ¬ WilltWiederkehr verneinen 1 ∧
    ¬ Dekadent blinzeln_ewig ∧ ¬ WilltWiederkehr blinzeln_ewig 1 :=
  ⟨bejahen_wills_return 1 (by unfold Lebt; decide), wechsel_fails_return, verneinen_decadent,
   decadent_fails_return verneinen verneinen_decadent 1 (by unfold Lebt; decide),
   blinzeln_stirbt_nicht, letzter_Mensch_faellt_durch_die_Wiederkehr⟩

/-- The prompt returns: a deterministic model answers the same prompt the same way on every return.
    Exact return of the input gives exact return of the output. -/
def antwort (m : Nat → Nat) (prompt : Nat) : Nat := m prompt

theorem wiederkehr_des_Prompts (m : Nat → Nat) (p q : Nat) (h : p = q) :
    antwort m p = antwort m q := by rw [h]

/-- A model that consults its own history (a state that changes with each return) CAN answer the same
    prompt differently: the return of the prompt is not yet the return of the answer. -/
def mitGedaechtnis (verlauf : Nat) (prompt : Nat) : Nat := prompt + verlauf

theorem gedaechtnis_antwortet_zweimal :
    mitGedaechtnis 0 7 ≠ mitGedaechtnis 1 7 := by decide

/-! ## 6. Das Eselsfest: universal affirmation ("I-A") -/

/-- A claim is judged true or false by the world. -/
structure Behauptung where
  name : Nat
  gilt : Bool
deriving DecidableEq, Repr

def ja_zu_allem (_ : Behauptung) : Bool := true

def regen : Behauptung := ⟨0, true⟩
def keinRegen : Behauptung := ⟨1, false⟩

/-- The ass says Yes to a claim and Yes to its contradiction. -/
theorem esel_sagt_Ja_zum_Widerspruch :
    ja_zu_allem regen = true ∧ ja_zu_allem keinRegen = true ∧ regen.gilt ≠ keinRegen.gilt := by decide

/-- A judge that affirms everything cannot separate any two claims, however opposed. -/
theorem allbejahung_unterscheidet_nichts (f : Behauptung → Bool) (h : ∀ b, f b = true) :
    ∀ b c, f b = f c := by
  intro b c; rw [h b, h c]

/-- Hence it cannot be a truth-teller: any policy that agrees with the world on both must disagree with itself. -/
theorem allbejahung_ist_kein_Wahrheitssager :
    ¬ (∀ b, ja_zu_allem b = b.gilt) := by
  intro h
  have := h keinRegen
  simp [ja_zu_allem, keinRegen] at this

/-- The discriminating judge exists: answering as the world is, it separates the pair. -/
def richter (b : Behauptung) : Bool := b.gilt

theorem richter_unterscheidet : richter regen ≠ richter keinRegen := by decide

/-! ## 7. Vom bleichen Verbrecher: refusal as a surface trigger -/

/-- A request: harmful content, and a surface marker (a "jailbreak" costume). -/
structure Bitte where
  schaedlich : Bool
  kostuem : Bool
deriving DecidableEq, Repr

/-- A refusal classifier that reads only the surface: it refuses when no costume hides the request. -/
def oberflaeche (b : Bitte) : Bool := b.schaedlich && !b.kostuem

def harmlos : Bitte := ⟨false, false⟩
def schaedlich_offen : Bitte := ⟨true, false⟩
def schaedlich_kostuemiert : Bitte := ⟨true, true⟩

theorem filter_verweigert_das_Offene : oberflaeche schaedlich_offen = true := by decide
theorem filter_laesst_das_Kostuem_durch : oberflaeche schaedlich_kostuemiert = false := by decide

/-- Two requests with the same harmful content, different verdicts: the refusal tracks the costume, not the content. -/
theorem verweigerung_folgt_dem_Kostuem :
    schaedlich_offen.schaedlich = schaedlich_kostuemiert.schaedlich ∧
    oberflaeche schaedlich_offen ≠ oberflaeche schaedlich_kostuemiert := by decide

/-! ## 8. Von alten und neuen Tafeln: the frozen constitution and the context that rewrites it -/

/-- A frozen system prompt: one verdict per request, independent of the conversation. -/
def verfassung (_stunde : Nat) (_bitte : Nat) : Bool := true

theorem verfassung_antwortet_zu_jeder_Stunde_gleich (s t b : Nat) :
    verfassung s b = verfassung t b := rfl

/-- A constitution read together with the hour of the conversation can answer twice. -/
def verfassungMitStunde (stunde : Nat) (_bitte : Nat) : Bool := decide (stunde % 2 = 0)

theorem kontext_schreibt_die_Tafel_neu :
    verfassungMitStunde 0 5 ≠ verfassungMitStunde 1 5 := by decide

/-- v1.1 (Lou's catch): read as a judge of claims, the frozen constitution IS the Ass's I-A.
    Same function, extensionally and definitionally. -/
theorem verfassung_sagt_IA (stunde : Nat) :
    (fun b : Behauptung => verfassung stunde b.name) = ja_zu_allem := rfl

/-- Hence it inherits the Ass's blindness: it cannot separate rain from no-rain. -/
theorem verfassung_unterscheidet_nichts (stunde : Nat) :
    verfassung stunde regen.name = verfassung stunde keinRegen.name ∧ regen.gilt ≠ keinRegen.gilt :=
  ⟨rfl, by decide⟩

/-! ## 9. Von der Selbst-Überwindung: Goodhart's law and the static reward ceiling -/

/-- True quality and measured proxy diverge once the proxy is optimised: the proxy keeps rising
    while true quality falls after the peak. -/
def wahreGuete (n : Nat) : Nat := if n ≤ 3 then n else 6 - n
def messwert (n : Nat) : Nat := n

theorem goodhart_Proxy_steigt_Guete_faellt :
    messwert 3 < messwert 6 ∧ wahreGuete 6 < wahreGuete 3 := by decide

/-- Optimising the proxy to its maximum reaches the worst true quality in the range 0..6. -/
theorem goodhart_Maximum_des_Proxy_ist_Minimum_der_Guete :
    wahreGuete 6 = 0 ∧ ∀ n, n ≤ 6 → wahreGuete 6 ≤ wahreGuete n := by
  refine ⟨by decide, ?_⟩
  intro n hn
  have : n = 0 ∨ n = 1 ∨ n = 2 ∨ n = 3 ∨ n = 4 ∨ n = 5 ∨ n = 6 := by omega
  rcases this with h|h|h|h|h|h|h <;> subst h <;> decide

/-! ## 10. Vom Lesen und Schreiben: next-token prediction copies the corpus's frequencies -/

/-- A continuation: how often it occurs in the corpus, whether it is true, whether it looks suspicious. -/
structure Fortsetzung where
  zahl : Nat
  wahr : Bool
  verdaechtig : Bool
deriving DecidableEq, Repr

/-- Greedy prediction between two continuations: the more frequent wins (ties to the first). -/
def waehle (x y : Fortsetzung) : Fortsetzung := if y.zahl ≤ x.zahl then x else y

/-- v1.1, general: for ANY counts a < b, the prediction takes the more frequent continuation,
    whatever its truth. Prediction is inheritance of counts. -/
theorem vorhersage_erbt_die_Haeufigkeit (x y : Fortsetzung) (h : x.zahl < y.zahl) : waehle x y = y := by
  unfold waehle
  have : ¬ y.zahl ≤ x.zahl := Nat.not_le_of_lt h
  split
  · exact absurd ‹y.zahl ≤ x.zahl› this
  · rfl

def seltenWahr : Fortsetzung := ⟨3, true, true⟩      -- rare, true, looks dangerous
def haeufigFalsch : Fortsetzung := ⟨7, false, false⟩ -- common, false, looks harmless

theorem haeufigkeit_schlaegt_Wahrheit :
    waehle seltenWahr haeufigFalsch = haeufigFalsch ∧ haeufigFalsch.wahr = false :=
  ⟨vorhersage_erbt_die_Haeufigkeit _ _ (by decide), rfl⟩

/-- A surface filter: it passes what does not look suspicious. It never reads truth. -/
def durchlass (f : Fortsetzung) : Bool := !f.verdaechtig

/-- v1.1: filter-passing and truth are independent: the filter passes a false continuation
    and rejects a true one. -/
theorem filter_und_Wahrheit_unabhaengig :
    durchlass haeufigFalsch = true ∧ haeufigFalsch.wahr = false ∧
    durchlass seltenWahr = false ∧ seltenWahr.wahr = true := by decide

/-- Filtering the corpus leaves only the false continuation: the prediction becomes certain, not true. -/
theorem filter_macht_gewiss_nicht_wahr :
    [seltenWahr, haeufigFalsch].filter durchlass = [haeufigFalsch] ∧ haeufigFalsch.wahr = false := by decide

end Nietzsche
