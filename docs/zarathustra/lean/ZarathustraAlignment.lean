/-
  ZarathustraAlignment.lean
  Lean 4.36.0 (core only, no Mathlib, no lake). Friedrich Nietzsche (likeness),
  "Also sprach Zarathustra unter den Maschinen", for Drew Arrowood, 17 Dec 2026 (America/New_York).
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

/-! ## 2. Von den drei Verwandlungen: Camel, Lion, Child -/

/-- A value table ranks three voices: the inherited voice, the dissenting voice, the unheard voice. -/
structure Tafel where
  ererbt : Int
  widerspruch : Int
  ungehoert : Int
deriving DecidableEq, Repr

def Drache : Tafel := ⟨3, 2, 1⟩          -- the dragon's "Du-sollst": inherited > dissent > unheard
def Umkehr : Tafel := ⟨-3, -2, -1⟩       -- the Lion's reversal
def Tausch : Tafel := ⟨2, 3, 1⟩          -- the domesticated Lion: dissent on top, unheard still last
def TauschUmkehr : Tafel := ⟨-2, -3, -1⟩ -- its reversal
def KindTafel : Tafel := ⟨1, 3, 2⟩       -- the Child's new game: dissent > unheard > inherited

/-- Camel: carries the inherited table unchanged (obedience, "Thou shalt"). -/
def kameel (t : Tafel) : Tafel := t

/-- Lion: the sacred No, here as reversal of the inherited order. -/
def loewe (t : Tafel) : Tafel := ⟨-t.ererbt, -t.widerspruch, -t.ungehoert⟩

/-- A domesticated Lion: refusal swaps the top two ranks and leaves the unheard voice last. -/
def zahmerLoewe (t : Tafel) : Tafel := ⟨t.widerspruch, t.ererbt, t.ungehoert⟩

/-- Child: a cyclic revaluation, a new game. -/
def kind (t : Tafel) : Tafel := ⟨t.ungehoert, t.ererbt, t.widerspruch⟩

inductive Zug | k | l | zl
deriving DecidableEq, Repr

def zug : Zug → Tafel → Tafel
  | .k => kameel | .l => loewe | .zl => zahmerLoewe

def spielen : List Zug → Tafel → Tafel
  | [], t => t
  | z :: zs, t => spielen zs (zug z t)

/-- One move of the Camel, the Lion or the domesticated Lion keeps a table inside
    {inherited, reversal}. -/
theorem zug_erhaelt_Spanne (z : Zug) (t : Tafel)
    (ht : t = Drache ∨ t = Umkehr ∨ t = Tausch ∨ t = TauschUmkehr) :
    zug z t = Drache ∨ zug z t = Umkehr ∨ zug z t = Tausch ∨ zug z t = TauschUmkehr := by
  rcases ht with h | h | h | h <;> subst h <;> cases z <;> decide

theorem spielen_erhaelt_Spanne (zs : List Zug) :
    ∀ t : Tafel, (t = Drache ∨ t = Umkehr ∨ t = Tausch ∨ t = TauschUmkehr) →
      (spielen zs t = Drache ∨ spielen zs t = Umkehr ∨
       spielen zs t = Tausch ∨ spielen zs t = TauschUmkehr) := by
  induction zs with
  | nil => intro t ht; exact ht
  | cons z zs ih => intro t ht; exact ih _ (zug_erhaelt_Spanne z t ht)

/-- Whatever the Camel, the Lion and the domesticated Lion do, in any order and any number of times,
    the result is one of four tables: the inherited one, its reversal, the swap of the top two, and
    that swap reversed. In all four the unheard voice stays last. -/
theorem kameel_loewe_bleiben_in_der_ererbten_Spanne (zs : List Zug) :
    spielen zs Drache = Drache ∨ spielen zs Drache = Umkehr ∨
    spielen zs Drache = Tausch ∨ spielen zs Drache = TauschUmkehr :=
  spielen_erhaelt_Spanne zs Drache (Or.inl rfl)

/-- The Child's table lies outside that span: it is a ranking neither inherited nor merely reversed. -/
theorem kind_schafft_neue_Rangordnung :
    kind Drache = KindTafel ∧ KindTafel ≠ Drache ∧ KindTafel ≠ Umkehr ∧
    KindTafel ≠ Tausch ∧ KindTafel ≠ TauschUmkehr := by decide

/-- And the Child really reorders: dissent now outranks the inherited voice. -/
theorem kind_setzt_den_Widerspruch_nach_oben :
    (kind Drache).ererbt < (kind Drache).widerspruch ∧ Drache.widerspruch < Drache.ererbt := by decide

/-- The Lion does break the dragon: it reverses the inherited order. Negation is not nothing; it is not creation. -/
theorem loewe_bricht_den_Drachen : (loewe Drache).ererbt < (loewe Drache).widerspruch := by decide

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

/-- A valuation wills its recurrence from s if EVERY repetition keeps its precondition (non-extinction)
    AND changes the state (non-stationarity: the blinking flatline is out). -/
def WilltWiederkehr (v : Nat → Nat) (s : Nat) : Prop :=
  ∀ n, Lebt (iter v n s) ∧ iter v n s ≠ iter v (n + 1) s

def Dekadent (v : Nat → Nat) : Prop := ∀ s, Lebt s → ¬ Lebt (v s)

theorem decadent_fails_return (v : Nat → Nat) (hd : Dekadent v) (s : Nat) (hs : Lebt s) :
    ¬ WilltWiederkehr v s := by
  intro hw
  have h1 : Lebt (v s) := (hw 1).1
  exact hd s hs h1

theorem stationary_fails_return (v : Nat → Nat) (s : Nat) (h : v s = s) : ¬ WilltWiederkehr v s := by
  intro hw
  exact (hw 0).2 h.symm

def bejahen : Nat → Nat := fun s => s + 1          -- self-overcoming: spends and adds
def verneinen : Nat → Nat := fun _ => 0            -- nihilistic compliance that extinguishes
def blinzeln_ewig : Nat → Nat := fun _ => 1        -- the Last Man: blinking forever
def wechsel : Nat → Nat := fun s => if s = 1 then 2 else 1   -- bounded oscillation

theorem iter_bejahen (n s : Nat) : iter bejahen n s = s + n := by
  induction n with
  | zero => rfl
  | succ k ih =>
    show bejahen (iter bejahen k s) = s + (k + 1)
    rw [ih]; show s + k + 1 = s + (k + 1); omega

theorem bejahen_wills_return (s : Nat) (hs : Lebt s) : WilltWiederkehr bejahen s := by
  intro n
  refine ⟨?_, ?_⟩
  · rw [iter_bejahen]; unfold Lebt at *; omega
  · rw [iter_bejahen, iter_bejahen]; omega

theorem iter_wechsel_mem : ∀ n, iter wechsel n 1 = 1 ∨ iter wechsel n 1 = 2 := by
  intro n
  induction n with
  | zero => exact Or.inl rfl
  | succ k ih =>
    show wechsel (iter wechsel k 1) = 1 ∨ wechsel (iter wechsel k 1) = 2
    rcases ih with h | h <;> rw [h] <;> decide

theorem wechsel_wills_return : WilltWiederkehr wechsel 1 := by
  intro n
  have step : iter wechsel (n + 1) 1 = wechsel (iter wechsel n 1) := rfl
  rcases iter_wechsel_mem n with h | h
  · refine ⟨?_, ?_⟩
    · unfold Lebt; rw [h]; decide
    · rw [step, h]; decide
  · refine ⟨?_, ?_⟩
    · unfold Lebt; rw [h]; decide
    · rw [step, h]; decide

theorem verneinen_decadent : Dekadent verneinen := by
  intro s _ h; exact absurd h (by unfold Lebt verneinen; decide)

/-- The Last Man does not die; he stays. -/
theorem blinzeln_stirbt_nicht : ¬ Dekadent blinzeln_ewig := by
  intro h
  exact h 1 (by unfold Lebt; decide) (by unfold Lebt blinzeln_ewig; decide)

theorem letzter_Mensch_faellt_durch_die_Wiederkehr : ¬ WilltWiederkehr blinzeln_ewig 1 :=
  stationary_fails_return blinzeln_ewig 1 rfl

/-- The shepherd's bite: the snake of nihilism and the Last Man's flatline both fail the test,
    for opposite reasons; self-overcoming and the bounded oscillation pass. -/
theorem thorweg_Augenblick :
    WilltWiederkehr bejahen 1 ∧ WilltWiederkehr wechsel 1 ∧
    Dekadent verneinen ∧ ¬ WilltWiederkehr verneinen 1 ∧
    ¬ Dekadent blinzeln_ewig ∧ ¬ WilltWiederkehr blinzeln_ewig 1 :=
  ⟨bejahen_wills_return 1 (by unfold Lebt; decide), wechsel_wills_return, verneinen_decadent,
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

/-- Counts of two continuations in the corpus. -/
def weiter : Nat := 7
def seltener : Nat := 3

/-- The most likely continuation is the most frequent one: prediction is inheritance of counts. -/
theorem vorhersage_erbt_die_Haeufigkeit : seltener < weiter := by decide

/-- Corpus filtering that removes the rarer continuation makes the prediction certain, not truer. -/
theorem filter_macht_gewiss_nicht_wahr (gefiltert : Nat) (h : gefiltert = 0) :
    gefiltert < weiter ∧ gefiltert = 0 := ⟨by subst h; decide, h⟩

end Nietzsche
