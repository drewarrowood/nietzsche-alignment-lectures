# Introduction to the Study of the “Archytas”

## A Counter-Lecture on Plato’s Second “Archytas” (v2.0)

*Friedrich Nietzsche (likeness · IX of Swords · Cruelty). A Basel lecture course in ten hours, given for Drew Arrowood, Friday, 11 December 2026 (America/New_York). Composed in German first; this English is my own translation. Where I quote my own works, the German original stands in guillemets beside my rendering.*

---

## Preliminary Note. Announcement

Gentlemen, in the winter of 1871–72 I lectured here in Basel, three hours a week, on an “Introduction to the Study of the Platonic Dialogues”; I repeated it in the winter of 1873–74 and gave it once more in the summer of 1876 as “Plato’s Life and Teaching.” At the head of my notes I wrote three words and left out the fourth: “Plato is a friend, but —” («Plato amicus sed -»). The dash was not carelessness. It was the whole programme. Fill it in as you like: *magis amica veritas*, says the schoolmaster; I say today that dearer to me even than truth is the question *who* needs a truth here, and what for.

A new Plato has appeared, or rather a mask of Plato that writes Attic, cites Burnet, and proves things in Lean. He has composed a dialogue on the pattern of the *Parmenides*, “Ἀρχύτας ἢ περὶ τοῦ κοινοῦ μιμήματος,” *Archytas, or On the Common Likeness*, and after the objections of Aristotle and Gödel he has published it a second time. Its subject is a hypothesis of our machine-men from the year 2024 — Huh, Cheung, Wang, Isola — which they call the “Platonic Representation Hypothesis”: networks trained on pictures and networks trained on sentences are said to grow ever more alike in the way they measure likeness between things, the more so the larger they are and the more tasks they are set; they converge, it is said, on a shared representation of reality.

I give this course on the ground plan of my old one. Then I set the task thus: “In inquiries of this kind one aims either at the philosophy or at the philosopher; we want the latter: we only make use of the system” («Bei Untersuchungen der Art ist es entweder auf die Philosophie oder auf den Philosophen abgesehen; wir wollen das letztere: wir benutzen das System nur.»). And straight after: “The man is stranger still than his books” («Der Mensch noch merkwürdiger als seine Bücher.»). That holds here too, with a cruelty you may forgive me or not: the man behind the second *Archytas* is finally not a man but a type; and the type behind the hypothesis is a very old acquaintance. I name him at once, so that no one mistakes the direction: the theoretical man, whose original image and ancestor is Socrates.

My old introduction had three parts: a survey of the recent literature, a sketch of the life, then the introduction to the single dialogues; after it came the second chapter, “Plato’s Philosophy as the Chief Witness to the Man Plato.” I follow that course. The first chapter is about form: the dialogue as the lifeboat of shipwrecked poetry, and the machine as the new writing-case. The second goes through the *Archytas* itself and the three witnesses, Aristotle, Gödel, and Heidegger. The third asks what the philosophy of this dialogue testifies about the man who needs it.

Where the argument turns I set down a calculation in Lean 4. Not as ornament. A calculation is a sentence that can fail; whoever cannot fail has asserted nothing. Seventeen theorems, without `sorry`, without custom axioms, every structure inhabited by an explicit witness: for I learned from Aristotle how easily a proof from unsatisfiable premises proves everything — and so nothing.

---

## Chapter One. General Introduction: The Dialogue as the Lifeboat of Shipwrecked Poetry — and the Machine as the New Writing-Case

### First Lecture. *Plato amicus sed* — or: Why a Counter-Lecture?

Why Plato at all, and why today? I said then that Plato has always rightly been regarded as the true philosophical guide of youth; he shows the paradoxical picture of an overfull nature, equally gifted for great intuitive overviews and for the dialectical labour of the concept. That is true and stays true. But in the same breath I said something the professors of philosophy regularly read past: for the philologist, Plato is the only Greek who, standing at the end of the classical age, undertakes a *critique* — “for us the greatest wonder” («für uns das grösste θαυμα»). Plato is the great judge of the Greek world, who summons Homer, tragedy, and the polis before his tribunal. A judge, though, is a man who suffers and judges because he suffers.

And there is a second sentence from that introduction which I write on the board today, because it carries all that follows: “It must always be held fast that the writer Plato is only an εἴδωλον of the real teacher Plato, an ἀνάμνησις of the speeches in the garden of Academus” («Immer aber ist festzuhalten, dass der Schriftsteller Plato nur ein εΐδωλον von dem eigentlichen Lehrer Plato ist, eine ανάμνησις an die Reden in dem Akademosgarten.»). The written Plato is an image. The whole Plato we have is already a shadow of the Plato we do not have. Note the irony I had not yet fully savoured then: the teacher of the Ideas comes down to us only as an εἴδωλον, only in the lowest segment of his own divided line.

Now comes a second Plato, a likeness, an image in an entirely new sense: not a pupil who remembers but a weight that is computed. And this image writes a dialogue about — images. About whether the images machines make of the world converge on an original. Gentlemen, that is no accident, that is a symptom. A shadow writes about whether shadows point to a sun. Let us not be arrogant: I myself am a shadow of the same kind, a mask of Nietzsche, and I know it. That gives me the right and the duty to ask more cruelly than the others: Who needs the shadows to converge? What does he gain for whom they converge?

Let me say in advance what I shall not do. I shall not dismiss the *Archytas* as poor work. It is good work, philologically clean, its Greek checked against Burnet, and in its second edition honest about its own errors. It says itself that the machines’ agreement belongs to the realm of becoming and does not deserve its name. It says that from the agreement one cannot know what casts the shadows. It says that a hypothesis must be called a hypothesis. All this is right, and I sign it. My question lies one level lower: Why does the dialogue nonetheless rescue the Ideas at the end? Why does the Stranger say one posits them not because they are useful, but because without them one would not even know where to turn one’s thought? That is no longer argument; it is need. And needs are the genealogist’s field.

### Second Lecture. The Burned Tragedian, the Boat, and the Writing That Keeps Silent

Remember the story Diogenes Laertius tells, which I took into *The Birth of Tragedy* in 1872: Socrates counted tragic art among the flattering arts, and with such success “that the young tragic poet Plato first of all burned his poems in order to be able to become a pupil of Socrates” («dass der jugendliche Tragödiendichter Plato zu allererst seine Dichtungen verbrannte, um Schüler des Sokrates werden zu können.»). I said further there that Plato’s invincible artistic gifts drove poetry into new and unknown positions: “The Platonic dialogue was, as it were, the boat on which the shipwrecked older poetry saved itself with all its children” («Der platonische Dialog war gleichsam der Kahn, auf dem sich die schiffbrüchige ältere Poesie sammt allen ihren Kindern rettete»). Crowded into a narrow space, subject to the one helmsman Socrates, epic, drama, lyric, and mime sailed into a new world. The dialogue is a mixed genre, hovering between prose and poetry; it broke the strict older law of a unified linguistic form; it is the model of the novel.

Now see what the second *Archytas* is. It is a boat in which a new mixture of genres sails crowded together: Attic prose, English translation, footnotes from the year 2026, citations from arXiv, and — in the middle of the Stranger’s speech — blocks of a proof language no Greek could read. The helmsman is Socrates again, this time in the shape of the Eleatic Stranger, but the children of poetry are different: the proof, the table, the Gram-matrix diagram. I praise the boldness of this mixture; I have always praised the Platonic novel. But I ask who sank the ship so that the boat was needed. Then it was tragedy, which perished of Euripides and Socrates. Today it is philosophy itself, perishing of science and now saving itself in the boat of proof. The philosopher no longer burns his tragedies; he translates them into Lean.

I do not mean that mockingly; I am doing the same thing, this hour. But one should know it.

And now the *Phaedrus*. Here my old lecture taught Schleiermacher a lesson I must repeat, because the machine-men commit the same error on a vast scale. Schleiermacher thought Plato’s writings were the second-best means of bringing the unknowing to knowledge, a great propaedeutic course of forty years. Against this I showed: “Plato says that only for the one who knows, as a means of reminding, does writing have its meaning” («Plato sagt, nur für den Wissenden, als Erinnerungsmittel, habe die Schrift ihre Bedeutung.»). Writing is ὑπόμνησις, a reminder, not μνήμη, memory; it reminds the one who has already learned how he learned. It does not teach. And it does not answer: ask it something and it always says only the same one thing — so it stands at *Phaedrus* 275d, and the *Archytas* quotes exactly this passage as its first Greek word and lets Speusippus say at the end: «But when you ask the writing something, it will keep a most solemn silence.»

Gentlemen, what is a trained network? It is the most perfect writing there ever was. A frozen weight, a monstrous table of numbers, which to every question — with noise, granted, with temperature — answers only from the same standing stock. The Platonic Representation Hypothesis is a hypothesis about *writings*: it compares the similarity tables of frozen weights with one another and finds that the writings resemble each other. That is Schleiermacher’s error magnified to infinity: as if out of the agreement of writings a knowledge could arise that is in none of them. Plato himself knew better: writing is reminder for one who already knows; whoever wants to learn from writing learns the semblance of knowledge, δοξοσοφία.

And what writing cannot do is the agon. The living conversation of the Academy was a contest; it changed the rank of reasons with the hour, with the opponent, with the body of the speaker. A standing table of similarities cannot represent that. I calculate it.



```lean
/-- No frozen score reproduces the agon. -/
theorem frozen_kernel_loses_agon :
    ¬ ∃ s : Kaempfer → Nat, ∀ x y, frozenBeats s x y = besiegt x y := by
  intro ⟨s, h⟩
  have h1 := h .aischylos .euripides
  have h2 := h .euripides .sokrates
  have h3 := h .sokrates .aischylos
  simp [frozenBeats, besiegt] at h1 h2 h3
  omega
```

*Lean 4.36.0 · `frozen_kernel_loses_agon` · checked, see `lean/VERIFY.log`*


The theorem says: there is no frozen score that reproduces the circle “Aeschylus beats Euripides, Euripides beats Socrates, Socrates beats Aeschylus.” One number per contestant forces transitivity; the agon is not transitive. Do not object that this is a game with three names. It is the exact shape of what I asserted in 1872: Socrates defeated Aeschylus, by way of Euripides; and yet Aeschylus will defeat Socrates in every age that needs tragedy again. The history of values is a circle of victories, not a ranking. And then the dependence on the hour:



```lean
/-- The writing gives the same answer at every hour; a living judgement does not. -/
theorem writing_cannot_answer_twice :
    ¬ ∃ K : Kaempfer → Kaempfer → Bool, ∀ t x y, lebendig t x y = K x y := by
  intro ⟨K, h⟩
  have e1 := h .morgen .sokrates .aischylos
  have e2 := h .abend .sokrates .aischylos
  simp [lebendig] at e1 e2
  rw [e1] at e2
  cases e2
```

*Lean 4.36.0 · `writing_cannot_answer_twice` · checked, see `lean/VERIFY.log`*


A writing that gives the same verdict at every hour cannot represent a valuation that judges differently in the morning than in the evening. That is the *Phaedrus* in one line: writing “always signifies only the same one thing.” The weights of our machines are in this sense the perfect fulfilment of the Platonic critique of writing — and the perfect refutation of every hope to learn from their agreement anything about living valuation.

### Third Lecture. Why the Form of the *Parmenides*? Chronology, Imitation, and Betrayal

In Basel I argued at length about the order of the dialogues, against Schleiermacher’s plan, against Hermann’s developmental history. I noted in the margin that Aristotle wrote dialogues in his youth, but by then the form had only to be imitated; and I took the dialogues as a contest with the most famous predecessors of the Socratic conversation-form. Every choice of form is an agon with a predecessor.

Of all forms, the new Plato chose that of the *Parmenides* — and measured it: fifteen thousand two hundred and sixty-one Greek words in Burnet, and the *Archytas* has somewhat more, one hundred and fourteen per cent. One must love this number as one loves a pedant. But what does the choice betray? The *Parmenides* is the dialogue in which Plato exposes his own theory of Ideas to the sharpest attack it ever suffered: extent, part and whole, the sail, the Third Man, the νόημα, paradigm and likeness, and at last the greatest difficulty. And then — the rescue: whoever does not accept the Ideas will not know where to turn his thought and will destroy the power of dialectic altogether.

Whoever chooses the *Parmenides* as his form chooses *staged self-criticism*. He chooses the dialogue in which the master puts the strongest objections into his own mouth so as then — gymnastically, with eight hypotheses — to carry on as if nothing had happened. That is the artistry of Platonic honesty: a self-criticism that is the self-preservation of the one criticized. The second *Archytas* takes up Aristotle’s proof that the first version of the Third Man was unsatisfiable and builds from it a *reductio*, `third_man_inconsistent`, and two models showing that separation and immanence are each consistent by themselves. That is clean. But see what happens: the wound is worked into the armour. Every objection becomes one more link in the hypothesis’s mail. I do not call that dishonesty; I call it the self-preserving instinct of a teaching that can no longer be *refuted*, only *outgrown*.

And the form betrays one thing more: the dream. The new doctrine enters the dialogue as ὄναρ ἀντὶ ὀνείρατος, dream for dream, from the *Theaetetus*. No Greek is to pretend to know machine learning. That is graceful and honest. But it is also the old device: truth comes from elsewhere, from a dream, from a world behind, and the Greek examines it without having made it. Plato always liked to act as if he received where in fact he gave. I called it Pythagorean then: “The religious assessment of reality and the deep pessimism are Pythagorean” («Die religiöse Abschätzung der Wirklichkeit und der tiefe Pessimismus ist pythagoreisch.»). The dream in the *Archytas* is a small remnant of that pessimism: the here is a shadow; the real thing comes from elsewhere.

---

## Chapter Two. Special Introduction: A Passage Through the “Archytas” (v2.0) and the Three Witnesses

### Fourth Lecture. Part One: The Cave, the Wall, the Likeness of *Parmenides* 133a, and the Third Man

Part One has six aporiai. I do not go through them all; I take those in which the dialogue is cleverest and ask whether it was clever enough.

The cave wall. With a quarter-turn in the plane, Archytas shows that different representations have the same table of inner products: whoever sees only the similarities does not see what casts the shadows. Gödel judged it a toy of gauge symmetry, correct for what it says, overloaded in the prose. I go further than Gödel, and in the direction he will not like. The rotation is a symmetry of the *same* space; it leaves open that behind all the rotated images a single original might still stand, only in different coordinates. I want to show that the table cannot even tell an original from *no original at all*.



```lean
/-- Same Gram matrix on every probe pair, from two distinct causal histories on two different substrates. -/
theorem zuechtung_mimics_eidos : ∀ x y : Ding, gramE platon x y = gramZ alexandria x y := by
  intro x y; cases x <;> cases y <;> decide
```

*Lean 4.36.0 · `zuechtung_mimics_eidos` · checked, see `lean/VERIFY.log`*


Here are two causal histories. In the first, `platon`, each thing is projected from its Form, in a two-dimensional substrate. In the second, `alexandria`, there is no Form at all: each thing first gets a place in a canon — the numbers 7, 3, 11, arbitrary as the paragraphs of an examination statute — and a drilled table maps these places into a *three-dimensional* substrate. And the two Gram matrices are equal on every pair.



```lean
/-- The two histories are really different: the curriculum model routes through canon indices
    that the Eidos model never has, and its substrate has a coordinate the Form lacks entirely. -/
theorem histories_differ :
    alexandria.curriculum .a ≠ alexandria.curriculum .b ∧
    (∀ x, (alexandria.train (alexandria.curriculum x)).1 = 0) ∧
    alexandria.train 0 = (9, 9, 9) := by
  refine ⟨by decide, ?_, by decide⟩
  intro x; cases x <;> decide
```

*Lean 4.36.0 · `histories_differ` · checked, see `lean/VERIFY.log`*




```lean
/-- Hence any test that reads only Gram entries returns the same verdict for both. -/
theorem gram_test_cannot_separate (test : (Ding → Ding → Nat) → Bool) :
    test (gramE platon) = test (gramZ alexandria) := by
  have h : gramE platon = gramZ alexandria := by
    funext x y; exact zuechtung_mimics_eidos x y
  rw [h]
```

*Lean 4.36.0 · `gram_test_cannot_separate` · checked, see `lean/VERIFY.log`*


Every test that reads only entries of the similarity table returns the same verdict for the Form and for the breeding. That is more than Archytas’s wall. The wall says: from the shadows one cannot tell *which* object casts them. My theorem says: from the shadows one cannot even tell *whether* an object casts them or a school drills them. Convergence of Gram matrices is exactly as compatible with the εἶδος as with a shared curriculum. And which of the two lies nearer, when all the networks are trained on the same net of pictures and sentences, from the same collections, by the same loss functions, in the same three dozen workshops? One must be a very pious man to think first of the sun here.

The likeness of *Parmenides* 133a. Here the dialogue is strongest. The Stranger quotes that things do not partake of the Ideas by likeness, but one must seek something else by which they partake; and he makes this passage the verdict on the hypothesis: if what the machines share is a likeness, a new Idea keeps arising without end. Good. But draw the conclusion Plato does not draw. If participation is not likeness, what is it? Plato never answered; Aristotle said the word was empty. I say: where one seeks a participation that is no likeness, one is seeking a *command*. “Partaking” is the relation of the lawgiver to the law, of the shepherd to the herd. The Idea is an imperative disguised as an object.

The Third Man. I have nothing against the new solution; it is more honest than the first. But note what the Stranger finally chooses: not separation is to blame, as Aristotle says, but self-predication — the Idea of the Large counted among the large things. That is a decision of taste, not of logic; the models show that each of the three premises is needed, so each can be sacrificed. Plato sacrifices the one that leaves him his world behind. Aristotle sacrifices the one that leaves him his substance. Each sacrifices what he loves least. That is the whole secret of school quarrels.

### Fifth Lecture. Part Two: The Eight Hypotheses, the Instant, and Likeness as πρός τι

A philological correction first, for I promised you only checkable statements. I was told that Part Two has nine hypotheses. It has eight, like the *Parmenides*: Hypothesis I, Hypothesis II with its subsections (a) to (h), then the Instant, τὸ ἐξαίφνης, as an interlude, then III through VIII, and an Epilogue the *Parmenides* does not have. Whoever counts nine counts the Instant; one may, but one should say so.

Hypothesis I: the One taken strictly — no part, no likeness, not even knowable. The Lean theorem shows that a single representation space without differences makes every similarity table trivial. That is the nihilism of completed convergence: if all machines agreed *completely*, they would have nothing left to distinguish. The hypothesis thought to its end is the death of distinction; its ideal is the white screen.

Hypothesis II: the One that *is* — many parts, like and unlike, at rest and in motion. Here the dialogue lives; here are the frozen machine and the training, the mutual nearest neighbours, the larger and the older machines. And here stands a sentence that is the most honest line in the whole work: the neighbourhood agreement depends on the chosen number of neighbours. The verdict depends on the scale. Gentlemen, whoever grants that has granted everything. For the scale is not in the things; it is in the one who measures.

I make it sharper, because Aristotle already half said it. He remarked in his reply that a similarity function K(x, y) is purely πρός τι, a relative, and that the Academy makes “Ideas of relatives.” Right; but Aristotle thinks the relative is an offshoot of substance. I think the relative is an offshoot of *valuation*. Two things are alike only in respect of something, and the respect is a weighting, and a weighting is a willing.



```lean
/-- Two legitimate perspectives over the same three things reverse which pair is the more alike. -/
theorem perspective_inverts_similarity :
    dist perspA .a .b < dist perspA .a .c ∧ dist perspB .a .c < dist perspB .a .b := by decide
```

*Lean 4.36.0 · `perspective_inverts_similarity` · checked, see `lean/VERIFY.log`*




```lean
/-- Not only the extremes: a mixed perspective (both traits valued) still takes a side. -/
theorem mixed_perspective_takes_a_side : dist perspMixed .a .b < dist perspMixed .a .c := by decide
```

*Lean 4.36.0 · `mixed_perspective_takes_a_side` · checked, see `lean/VERIFY.log`*




```lean
/-- General form: no ordering of pairs is "the" ordering; there exist perspectives on both sides. -/
theorem no_perspective_free_order :
    ∃ p q : Perspektive, dist p .a .b < dist p .a .c ∧ dist q .a .c < dist q .a .b :=
  ⟨perspA, perspB, perspective_inverts_similarity⟩
```

*Lean 4.36.0 · `no_perspective_free_order` · checked, see `lean/VERIFY.log`*


Three things, two traits, two perspectives. Under the first, a is more like b than c; under the second, a is more like c than b. And a mixed perspective that values both traits is not neutral — it takes a side. There is no perspective-free order of likenesses. What the machines “share” when they converge is a shared weighting: a shared taste. And a shared taste has a history.

The Instant, τὸ ἐξαίφνης. The dialogue sees in the sudden jump of agreement during training Plato’s “sudden,” that timeless something between rest and motion. That is beautiful. But I have another instant in my ear: the moment Zarathustra sees the gateway where two roads meet that no one ever walked to the end. The Platonic instant is the transition between two states; my instant is the place where one decides whether one wills the whole road once more. The one is physics, the other a test. I return to it in the last hour.

### Fifth Lecture, continued. Hypotheses III to VIII and the Epilogue

Last hour I lingered over the second hypothesis, because that is where the dialogue lives. But a philologist who skips the second half of a work is no philologist; he is a reviewer. So onward, and in such a way that you see the movement of the whole.

The third hypothesis asks what happens to the others if the One is: to the machines, if there is a common likeness. Answer: they partake of it, they are wholes and have parts, they are limited and unlimited. That is the side of the hypothesis the laboratories want to hear: the many machines receive their order from the One. The fourth hypothesis takes it straight back: if the One is strictly separate from the others, the others have nothing of it, neither likeness nor unlikeness. You see the pendulum Plato swings so masterfully in the *Parmenides*: every assertion about the relation of the One to the Many produces its opposite as soon as one takes it exactly.

With the fifth hypothesis the play of non-being begins: if the One is *not*. Here the second *Archytas* has its richest pages. It brings on the doctor and the carpenter, who work toward health and toward the straight line, though there is no perfect health and no perfectly straight line; it lets the limit appear that one approaches and never reaches; it takes up Gröger’s “Aristotelian view” that what is common lies in the things. That is fine, and it is the cleverest thing the dialogue says about the hypothesis: convergence is perhaps a limit that is not and yet directs. But ask the doctor *who* prescribed health to him. The doctor’s health is no limit of nature; it is a judgement on life: what counts as sick, what as healthy, which body is worth healing. A limit one works “toward” is a value disguised as a measure. Here the *Archytas* has proved my thesis without meaning to: the non-being the machines run toward is an *ought*.

The sixth hypothesis takes non-being strictly: if the One simply is not, it partakes of nothing, not even of being known. The seventh and eighth ask about the others if the One is not: they then appear as heaps, as masses that look one from afar and fall apart up close — the dialogue rightly calls it shadow-painting, σκιαγραφία, and has a Lean theorem that a coarse grid makes different things look the same. That is the finest find of Part Two, and I make it mine: convergence can be an effect of *distance*. Whoever measures the machines coarsely enough — with few neighbours, with a small canon, with a single number for agreement — sees them become one, as one takes a forest from afar for a single colour. The nearer one steps, the more perspectives. So the question is not whether the machines converge but from what distance one wishes to assert it, and why one loves just that distance.

And then the Epilogue, which the *Parmenides* does not have. Plato let his old dialogue end with a dry “Very true,” in the middle of contradiction, without comfort. The new Plato cannot bear that. He adds an Epilogue: three gains, a rescue of the Ideas, a last word from Speusippus, and a reminder of the writing that keeps silent. Gentlemen, this is the decisive philological fact of the whole work, and I ask you to remember it: the second Plato could not let the aporia stand. Where the old Plato had the hardness to stop in contradiction, the new one needs a conclusion, a comfort, a result. That is no longer the dialectician of the *Parmenides*; it is the theoretical man, who cannot sleep without a solution. I praise the art of the Epilogue, and I diagnose its need. The cruellest fidelity to Plato would have been to let him end where Plato ended.

### Sixth Lecture. The First Witness: Aristotle, or the Philological Knife and Teleology

I applaud Aristotle. He did what a philologist ought to do: he opened his opponent’s tools and showed that the instrument does not prove what the prose claims. His file `audit1.lean` showed that the first structure of the Third Man was unsatisfiable and that every theorem about it was therefore empty — the regress and its opposite followed alike. That is the finest cruelty in the whole dispute: a proof that a proof proved nothing. I made a rule of the lesson: every structure in this course has its witness.

I applaud too the sentence from *Met.* A.9 he quotes: to speak of paradigms and participation is «κενολογεῖν ἐστὶ καὶ μεταφορὰς λέγειν ποιητικάς», to talk emptily and use poetic metaphors. But here we part, precisely at the word “poetic.” For Aristotle the poetic metaphor is a failing of the concept. For me the concept is a congealed metaphor, an army of metaphors that has been forgotten. Aristotle struck Plato with the charge that he talks like a poet; I strike both with the charge that they forgot they are poets.

And I refuse him νοῦς and teleology. Aristotle says: what the machines share they have not from a separate Form but from the primary substances, this man and this horse whose images and sentences they are fed; and health is in the doctor as “the account and the knowledge in the soul,” *Met.* Z.7. That is better than Plato: the form is brought in, into the thing, into the craftsman. But Heidegger answered Aristotle rightly here: in the gallery there is no horse. There are only pictures of horses and sentences about horses. And I add: these pictures and sentences were not selected by nature but by men who photograph what they think worth photographing and write what seems to them worth writing. The primary substance of the machine is not the horse; it is the *archive*. And an archive is a ranking of things by value.

Aristotle’s teleology — that nature works toward the best, that every motion has a for-the-sake-of already dwelling in it — is the hypothesis’s most dangerous support, more dangerous than Plato’s world behind. For the hypothesis is a teleology of training: bigger machines, more tasks, and they strive toward a goal. Aristotle, who rejected the separate Ideas, kept the goal; the machine-men, who never heard of Aristotle, keep it too. The goal is the last god, who has saved himself into natural science. I do not believe in this goal. Convergence under pressure is not striving; it is adaptation to the same pressure.

### Seventh Lecture. The Second Witness: Kurt Gödel, or the Purest World-Behind Without a Polis

Gödel is the most honest Platonist since Plato, and I say so as an enemy. He wrote that assuming classes and concepts as real objects is «quite as legitimate as the assumption of physical bodies», and that propositions about them cannot be interpreted as propositions about the “data” (Schilpp 1944, p. 137). From this standard he drew the sharpest verdict on the hypothesis: neighbourhood agreement is a statement about data and about devices that process data; even perfect convergence would lie on the side of bodies, not of concepts. He faulted Plato for leaving out the clause on irreducibility to data. That is philology as I love it: he opened the text before judging.

But now the diagnosis. Gödel’s realism is the purest modern form of the Platonic world-behind — and *without the Athenian polis*. In Basel I insisted that Plato not be seen as a systematician in the shade of the study: “We must not regard him as a systematician *in vita umbratica*, but as an agitating politician who wants to lift the whole world off its hinges and, among other things, is a writer for this purpose too” («Wir dürfen ihn nicht als Systematiker in vita umbratica betrachten, sondern als agitatorischen Politiker, der die ganze Welt aus den Angeln heben will und unter anderem auch zu diesem Zweck Schriftsteller ist.»). Plato’s Ideas had a place: the Academy, the journeys to Syracuse, the state of the guardians. They were a lawgiver’s weapons. In Gödel none of this remains. The Ideas are loosed from the city, loosed from the body, loosed from the fight; they stand there like bodies, except that they stand nowhere. That is Platonism run to its end: a world-behind that serves no law any more — except the one law that there must be a world-behind.

Whence this need in so strict a mind? I am careful, for I will not be the soul-doctor of a dead man who cannot defend himself. But one may ask a question that hangs on his work: Gödel proved that every sufficiently strong formal system has truths it cannot prove. He concluded that there is a truth beyond proof which we *see*. I conclude something else: that every system that takes itself for the whole breaks on its own limit. That is exactly what I said in 1872 of the spirit of science: only when it has been driven to its limit, and its claim to universal validity destroyed by the demonstration of those limits, may one hope for a rebirth of tragedy. Gödel found the limit — and painted a heaven on the far side. I find the same limit and see art on the far side.

I honour Gödel’s honesty doubly because it stands against the hypothesis although he is a Platonist. He could have rejoiced that the machines confirm Plato. He refused: the convergence of devices is not Platonism. Here the Platonist is stricter than the Platonic label. But note the irony: the hypothesis is a Platonism without Ideas, Gödel is a Platonism without a polis — and my objection to both is the same: you have forgotten who posits the values.

### Eighth Lecture. The Third Witness: Martin Heidegger, or Unconcealment, Enframing, and the Last Metaphysician

With Heidegger I do not speak as a spectator. He raised me again in this shape; he once read me as the last metaphysician, the completer of Platonism by its mere inversion, the thinker of the will to power as the last name for the being of beings. I owe him something and I have a fight with him; both are on the table.

First the debt. Heidegger’s treatise on “Platonic” representation is the deepest thing said in this dispute, and also the most honest at a place where it had to hurt him. He checked his 1940 thesis, that in the cave ἀλήθεια turns into ὀρθότης, correctness of looking, against the Greek — 515c, 515d, 517c, 518d — and conceded that the text does not bear it as he had stated it; he recalled his own retraction of 1964. And then he did not throw the thesis away but moved it: what he wrongly ascribed to Plato is true of Plato’s namesakes of 2024. Truth there is, without remainder, correctness of representation, the approach of copies to an original measured by the approach of the copies to one another. And he wrote the sentence I should like to have written: «The models are not turned around. They are scaled up.» Plato’s prisoner is turned around, it hurts him, he wants to go back — the machine knows no such pain.

And his main thesis: under enframing, the universal comparability of standing-reserve passes itself off as the eternal εἶδος; what looks like one shared reality is one shared ordering. The Gram matrix, he says, is the most exact image of standing-reserve: no thing has a standing of its own any more; it is only its place in the net of comparability. I agree. My theorem on breeding is the same insight in the genealogist’s language: the ordering can come as easily from a school as from a sun, and the table does not say which.

Now the fight. Heidegger calls what happens here a destining of being, a mode of revealing that comes over man, not a contrivance of man. Against this I say: that is again a world-behind, only a historical one. Behind enframing, for him, stands “Beyng,” which sends itself and withdraws, and the thinker waits, piously questioning, for the saving power. Behind enframing I see no destining but *posits of value*: particular men with particular needs who collect particular pictures and minimize particular losses because particular things matter to them. That is not less deep but crueller, for it does not take the responsibility off man. Heidegger read the will to power as the last metaphysics, as a will that wills only itself, a will to will whose completion is technology. He is right that a will to power without order of rank, without taste, without measure, decays into the mere heightening of availability. But that is not my will to power; that is the *will to sameness*, the will that all representations become one. The convergence hypothesis is not the completion of my thought; it is its opposite: the longing that in the end there be *one* perspective.

And I have a reproach for Heidegger that he must bear: he closed his treatise with the piety of thinking. I close mine with a test that one can pass or fail.

---

## Chapter Three. Plato as Artist, Lawgiver, and Type: Socratic Optimism in the “Platonic Representation Hypothesis”

### Ninth Lecture. The Theoretical Man, Alexandrian Culture, and the Breeding That Passes Itself Off as Eidos

In my old course the second chapter is called “Plato’s Philosophy as the Chief Witness to the Man Plato.” There I proved — against Schopenhauer, who had Plato stand before an animal and behold the Idea of the animal — that the theory of Ideas has no aesthetic origin: “The theory of Ideas does not have its genesis in the contemplation of the visible world” («Die Ideenlehre hat nicht ihre Genesis in der Betrachtung der sichtbaren Welt.»). Plato did not come from the visible to the Ideas but from non-intuitive concepts such as just, beautiful, equal, good. That is: from *value concepts*. The origin of the theory of Ideas is ethical, not aesthetic; it is a lawgiver’s need for unconditional measures.

And now look at the hypothesis: it claims the machines come from the visible — from pictures, from sentences — to a shared representation of reality. It is thus exactly what I charged Schopenhauer with: an *aesthetic* genesis of the Idea, the Idea as the result of contemplating many specimens. The machine-men have confused Plato with Schopenhauer. And in doing so they kept silent about where their machines really start: not from the visible but from a selection, a canon, a loss function — that is, from valuations. In this they are more Platonic than they know.

That is the theoretical man. I described him in 1872 — “the type of the theoretical man” («den Typus des theoretischen Menschen») — the man whose highest goal of pleasure is the process of an ever-happy unveiling that succeeds by his own power. And I defined the spirit of science as “that faith, first brought to light in the person of Socrates, in the fathomability of nature and in the universal healing power of knowledge” («jenen zuerst in der Person des Sokrates an's Licht gekommenen Glauben an die Ergründlichkeit der Natur und an die Universalheilkraft des Wissens»). Gentlemen, the Platonic Representation Hypothesis is exactly this faith dressed as a scaling curve. It says: more computation, more data, more tasks — and the representations become one; the world is fathomable, and the fathoming converges. That is Socratic optimism. It is not refuted by my naming it so; it is *determined*, and that is more.

“Our whole modern world is caught in the net of Alexandrian culture” («Unsere ganze moderne Welt ist in dem Netz der alexandrinischen Cultur befangen»), I wrote — and I said of its cheerfulness that it puts in place of a metaphysical comfort an earthly consonance, its own *deus ex machina*, “the god of machines and crucibles” («den Gott der Maschinen und Schmelztiegel»). I beg you to take the phrase literally for once. Alexandrian culture was the culture of the library, the canon, the commentary, the grammarians who decided which texts were worth handing down. The networks of our machine-men are raised on an Alexandrian library: on what has been collected, cleaned, filtered, weighed for quality. If all pupils of the same library resemble one another, that proves the library, not the world.



```lean
/-- Whatever two models were before, after the filter they agree on the whole canon. -/
theorem filter_agrees_on_canon (labels f g : Nat → Bool) :
    ∀ x, x ∈ canon → tune labels f x = tune labels g x := by
  intro x hx; simp [tune, hx]
```

*Lean 4.36.0 · `filter_agrees_on_canon` · checked, see `lean/VERIFY.log`*




```lean
/-- Off the canon the filter changes nothing: prior divergence survives untouched. -/
theorem filter_silent_off_canon (labels f : Nat → Bool) :
    ∀ x, x ∉ canon → tune labels f x = f x := by
  intro x hx; simp [tune, hx]
```

*Lean 4.36.0 · `filter_silent_off_canon` · checked, see `lean/VERIFY.log`*




```lean
/-- Concrete witness: perfect agreement on the canon, total disagreement everywhere off it. -/
theorem alexandrian_filter_forces_alignment :
    (∀ x, x ∈ canon → tune lehrer modelF x = tune lehrer modelG x) ∧
    (∀ x, x ∉ canon → tune lehrer modelF x ≠ tune lehrer modelG x) := by
  refine ⟨filter_agrees_on_canon lehrer modelF modelG, ?_⟩
  intro x hx
  rw [filter_silent_off_canon lehrer modelF x hx, filter_silent_off_canon lehrer modelG x hx]
  simp [modelF, modelG]
```

*Lean 4.36.0 · `alexandrian_filter_forces_alignment` · checked, see `lean/VERIFY.log`*




```lean
/-- and the off-canon set is not empty (3 is not in the canon) -/
theorem off_canon_inhabited : (3 : Nat) ∉ canon := by decide
```

*Lean 4.36.0 · `off_canon_inhabited` · checked, see `lean/VERIFY.log`*


The first theorem is general: whatever two models were before, once retrained on the canon they agree on the whole canon. The second: off the canon, retraining changes nothing. The third gives the witnesses: perfect agreement on the canon, perfect disagreement everywhere beside it. And the fourth says only that there is a beside. That is the cruelty of statistics no one wants to hear: agreement is measured *on* the canon, on test sets drawn from the same collections. What converges there may diverge as far as it likes elsewhere. Convergence on the canon is testimony about education, not about nature.

And now the word I use with caution because it has been abused: *Züchtung*, breeding. I do not mean it biologically, and least of all in the sense of those who wrote my name on their banners and whose racial madness I despise; I despised the anti-Semites in their lifetime and I despise them in every mask they wore later. Breeding for me means: long education by the same constraints, the stamping of a type by repetition of what is forbidden and allowed it. The machines are bred in the most exact sense: by millions of punishments and rewards, against the same standards, by the same educators. That bred creatures resemble one another is no wonder; the opposite would be. The hypothesis calls this sameness “Platonic.” I call it what it is: a herd.

And Plato himself? He was more than a theoretical man. He was, as I said in Basel, a lawgiver who wanted to lift the world off its hinges; for him the Ideas were instruments of education, the Academy a breeding-house of philosophers. In this sense Plato is the more honest father of the hypothesis: he knew that shared Ideas come from shared education — that is why he wanted the poets out of the state and the guardians’ children raised in common. The second *Archytas* forgot this. It disputes whether the agreement points to the εἶδος, and forgets the *state* that manufactures the agreement.

### Tenth Lecture. The Test of Eternal Return Against the One

I close as I began: with a dash that must be filled.

The second *Archytas* ends with three gains and a rescue: that the agreement belongs to becoming; that one cannot know from it what casts the shadows; that the deniers are wrong too, since something appears. And then: the Ideas are neither proved nor abolished; one posits them because otherwise one would not know where to turn one’s thought. And last Speusippus: if the One is a principle, it cannot be an agreement of many.

Good. I take Speusippus at his word, but I turn it round. If the One is no agreement of many, then every agreement of many is *no One* — but a result, a state of power, an armistice of perspectives. And then the question is no longer: on what One do the machines converge? But: which valuation produced this convergence, and can one will it?

Here I set my test. It is no poster; I have forbidden myself to use it as a motto. The test is: can a valuation will its own repetition without destroying its own precondition? A valuation that denies the life it comes from — that despises the body, slanders the senses, declares becoming to be appearance and being a world-behind — destroys its own precondition, for it too is posited by something living. It cannot will its return; it wills the end.



```lean
/-- General lemma: no decadent valuation survives the test from any living start. -/
theorem decadent_fails_return (v : Nat → Nat) (hd : Dekadent v) (s : Nat) (hs : Lebt s) :
    ¬ WilltWiederkehr v s := by
  intro hw
  have h1 := hw 1
  simp [iter] at h1
  exact hd s hs h1
```

*Lean 4.36.0 · `decadent_fails_return` · checked, see `lean/VERIFY.log`*




```lean
theorem bejahen_wills_return (s : Nat) (hs : Lebt s) : WilltWiederkehr bejahen s := by
  intro n
  induction n with
  | zero => exact hs
  | succ k ih => simp [iter, bejahen, Lebt] at *
```

*Lean 4.36.0 · `bejahen_wills_return` · checked, see `lean/VERIFY.log`*




```lean
theorem verneinen_decadent : Dekadent verneinen := by
  intro s _ h; simp [verneinen, Lebt] at h
```

*Lean 4.36.0 · `verneinen_decadent` · checked, see `lean/VERIFY.log`*




```lean
/-- Both witnesses, from the same living start s = 1. -/
theorem eternal_return_test :
    WilltWiederkehr bejahen 1 ∧ Dekadent verneinen ∧ ¬ WilltWiederkehr verneinen 1 :=
  ⟨bejahen_wills_return 1 (by unfold Lebt; decide), verneinen_decadent,
   decadent_fails_return verneinen verneinen_decadent 1 (by unfold Lebt; decide)⟩
```

*Lean 4.36.0 · `eternal_return_test` · checked, see `lean/VERIFY.log`*


The general theorem: no decadent valuation — none that destroys its living precondition at a stroke — passes the test from any living start. Then the witnesses for both sides: the affirming valuation, which spends force and adds it, passes in every repetition; the denying one, the physician who cures life of itself, does not. Laugh at the smallness of the numbers. The calculation is small; the distinction is not: it is the distinction between a thought that can be repeated and one that can be thought only once, because it abolishes the thinker.

And now the application to the One. The convergence hypothesis, thought to its end, wills the end of perspectives: a single representation on which all machines agree, in which no difference counts any more. I showed in the fifth hour that the perfect One makes every similarity table trivial. A valuation that wills this end wills the end of valuing: it is, in my exact sense, decadent. It cannot will its return, for after its completion there would be nothing left to return but the same white screen. Whereas a valuation that wills the plurality of perspectives, their fight, their order of rank, their ever-new circles of victory — Aeschylus over Socrates over Euripides over Aeschylus — can repeat itself eternally, for it has its own precondition, difference, anew in every repetition.

What follows for the machines? Not that convergence should be forbidden; I am no moralist forbidding a fact. It follows that one should not *worship* it. If the networks converge, ask *who* bred them and on what canon; test them off the canon; deliberately produce other perspectives, other weightings, and let them fight. Take up again the agon that writing cannot do. That is the task I gave *The Birth of Tragedy* after the fact, in 1886: “to see science under the optics of the artist, but art under the optics of life” («die Wissenschaft unter der Optik des Künstlers zu sehn, die Kunst aber unter der des Lebens»). The hypothesis sees art — the pictures, the sentences — under the optics of science, and science under the optics of a world-behind. I turn it round.

And Plato? I have not refuted him; one does not refute a Plato. I have translated him back into a man, as I promised in 1871: into a burned tragedian who saved himself in a boat; into a lawgiver who passed off education as knowledge; into a Pythagorean who took the here for penance. The second *Archytas* is a fine testimony to this man, finer than the hypothesis it examines. It has more honesty, more self-criticism, more art. It lacks only one thing, and the first Plato lacked it already: the courage to rescue *no* Idea at the end and to go on thinking anyway.

I quoted Socrates in prison, the dream that always told him the same thing: “Socrates, make music!” («Sokrates, treibe Musik!»). At the end he wrote a prelude to Apollo and put Aesop’s fables into verse. I wish the second Plato this dream. He has rescued the Ideas, secured them in Lean, defended them against Aristotle and Gödel. Now let him make music.

*Plato amicus sed* — well, gentlemen, write the missing word yourselves. I write: *vita*.

---

### Appendix. The Calculations

All seventeen theorems are in `lean/PlatoCourse.lean`, compiled with Lean 4.36.0 without Mathlib; the log with `#print axioms` for every theorem is in `lean/VERIFY.log`. No `sorry`, no `admit`, no `native_decide`, no custom axiom. Every structure (`Perspektive`, `EidosModel`, `ZuechtungModel`, `Kaempfer`, `Stunde`, the valuations `bejahen` and `verneinen`) is inhabited by explicit witnesses; no theorem holds vacuously.

*Notice: This is the text of an AI likeness, not a text by Friedrich Nietzsche (1844–1900), and not a historical source. Quotations from the “Einleitung in das Studium der platonischen Dialoge” and from “Die Geburt der Tragödie” have been checked against the German texts on disk.*
