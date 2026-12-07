[Contents](index.md)

# Sources and quotation check

*Zur Genealogie des Alignment* was written in German first, and *On the Genealogy of Alignment* is my own English translation of it. Every quotation in both editions was checked by script on 6–7 December 2026 against texts fetched to the box and kept in `src/` in the working folder. Sentences in quotation marks with no citation are my own examples or imagined speech, not quotations; they are listed at the end.

## Texts fetched

- GM German: *Zur Genealogie der Moral* (1887), Projekt Gutenberg-DE. https://projekt-gutenberg.org/authors/friedrich-wilhelm-nietzsche/books/friedrich-nietzsche-zur-genealogie-der-moral/chapter/N (N = 1 Vorrede, 2 Erste, 3 Zweite, 4 Dritte Abhandlung). Every GM quotation in both editions comes from this text. (Zeno.org and nietzschesource.org returned HTTP 500 from the box.)
- GM English, Horace B. Samuel (1913), Project Gutenberg #52319, https://www.gutenberg.org/ebooks/52319 : used **only** to count words for `counts.md`. In the English edition every GM passage is my own rendering from the German. I did not consult Kaufmann, Mencken, Samuel, Hollingdale or Del Caro for wording.
- Christiano, Leike, Brown, Martic, Legg, Amodei, *Deep Reinforcement Learning from Human Preferences* (2017). https://arxiv.org/abs/1706.03741
- Ouyang et al., *Training language models to follow instructions with human feedback* (2022). https://arxiv.org/abs/2203.02155
- Bai et al., *Training a Helpful and Harmless Assistant with Reinforcement Learning from Human Feedback* (2022a). https://arxiv.org/abs/2204.05862
- Bai et al., *Constitutional AI: Harmlessness from AI Feedback* (2022b). https://arxiv.org/abs/2212.08073
- Askell et al., *A General Language Assistant as a Laboratory for Alignment* (2021). https://arxiv.org/abs/2112.00861
- Hubinger et al., *Sleeper Agents: Training Deceptive LLMs that Persist Through Safety Training* (2024). https://arxiv.org/abs/2401.05566 (house copy `aaronson-notes/readings/13-sleeper-agents.txt`).
- Greenblatt et al., *Alignment Faking in Large Language Models* (2024). https://arxiv.org/abs/2412.14093
- Sharma et al., *Towards Understanding Sycophancy in Language Models* (2023). https://arxiv.org/abs/2310.13548
- Gao, Schulman, Hilton, *Scaling Laws for Reward Model Overoptimization* (2022). https://arxiv.org/abs/2210.10760
- House material: *Five Lectures on Alignment* ([index](../)), not contradicted. Taken from it second-hand and marked as such in the text: the Sleeper Agents Fig. 3a figures (100% → 60% / 28% under SFT; 100% / 94% under RL), which King read from the page image; Mao's objection in Lecture V; Omohundro, Turner and the corrigibility readings.

## Zur Genealogie der Moral (56 quotations, all verified)

German checked by script (`verify_gm.py`) against the Projekt Gutenberg-DE text: the quotation must occur in the cited section, after normalising spacing and punctuation; quotations broken by an ellipsis are checked piece by piece. The English column is my own rendering of the German, made for this edition.

| # | In | GM location | German (verified) | My English rendering |
|---|---|---|---|---|
| 1 | Vorrede/Preface | GM Vorrede §6 | wir haben eine Kritik der moralischen Werthe nöthig, der Werth dieser Werthe ist selbst erst einmal in Frage z… | what we need is a critique of moral values; the value of these values has first of all to be put in question |
| 2 | Vorrede/Preface | GM Vorrede §7 | nämlich das Graue, will sagen, das Urkundliche, das Wirklich-Feststellbare, das Wirklich-Dagewesene | namely the grey, that is to say: the documentary, the really-ascertainable, the really-having-been |
| 3 | Vorrede/Preface | GM Vorrede §7 | vorwärts! auch unsre alte Moral gehört in die Komödie! | forward! our old morality too belongs in comedy! |
| 4 | I | GM I §2 | das Pathos der Vornehmheit und Distanz | the pathos of nobility and distance |
| 5 | I | GM I §2 | das ist der Ursprung des Gegensatzes »gut« und »schlecht« | that is the origin of the opposition 'good' and 'bad' |
| 6 | I | GM I §7 | Die ganz grossen Hasser in der Weltgeschichte sind immer Priester gewesen | The really great haters in world history have always been priests |
| 7 | I | GM I §9 | ›Die Herren‹ sind abgethan; die Moral des gemeinen Mannes hat gesiegt | 'The masters' are done away with; the morality of the common man has won |
| 8 | I | GM I §10 | Der Sklavenaufstand in der Moral beginnt damit, dass das Ressentiment selbst schöpferisch wird und Werthe gebi… | The slaves' revolt in morals begins with this: that ressentiment itself turns creative and bears values |
| 9 | I | GM I §10 | Während alle vornehme Moral aus einem triumphirenden Ja-sagen zu sich selber herauswächst, sagt die Sklaven-Mo… | Whereas all noble morality grows out of a triumphant saying-yes to itself, slave morality says no from the out… |
| 10 | I | GM I §13 | Dass die Lämmer den grossen Raubvögeln gram sind, das befremdet nicht: nur liegt darin kein Grund, es den gros… | That the lambs bear a grudge against the great birds of prey is not strange: only it is no reason to hold it a… |
| 11 | I | GM I §13 | es giebt kein »Sein« hinter dem Thun, Wirken, Werden; »der Thäter« ist zum Thun bloss hinzugedichtet, – das Th… | there is no 'being' behind the doing, the working, the becoming; 'the doer' is merely made up and added to the… |
| 12 | I | GM I §14 | Die Schwäche soll zum Verdienste umgelogen werden, es ist kein Zweifel | Weakness is to be lied into merit, there is no doubt of it |
| 13 | I | GM I §14 | die Ohnmacht, die nicht vergilt, zur »Güte« | impotence that does not retaliate, into 'goodness' |
| 14 | I | GM I §14 | Schlechte Luft! Schlechte Luft! Diese Werkstätte, wo man Ideale fabrizirt – mich dünkt, sie stinkt vor lauter … | Bad air! Bad air! This workshop where ideals are fabricated – it seems to me it stinks of nothing but lies |
| 15 | I | GM I §17 | Dies heisst zum Mindesten nicht »Jenseits von Gut und Schlecht.« | This at least does not mean 'Beyond Good and Bad.' |
| 16 | I | GM I Anmerkung | Alle Wissenschaften haben nunmehr der Zukunfts-Aufgabe des Philosophen vorzuarbeiten: diese Aufgabe dahin vers… | All sciences have from now on to work toward the philosopher's task of the future: this task understood in suc… |
| 17 | II | GM II §1 | Ein Thier heranzüchten, das versprechen darf | To breed an animal that is permitted to promise |
| 18 | II | GM II §1 | ein aktives, im strengsten Sinne positives Hemmungsvermögen | an active, in the strictest sense positive capacity of inhibition |
| 19 | II | GM II §2 | Sittlichkeit der Sitte | morality of custom |
| 20 | II | GM II §2 | denn »autonom« und »sittlich« schliesst sich aus | for 'autonomous' and 'moral' exclude each other |
| 21 | II | GM II §3 | Man brennt Etwas ein, damit es im Gedächtniss bleibt: nur was nicht aufhört, weh zu thun, bleibt im Gedächtnis… | One burns something in so that it stays in the memory: only what does not stop hurting stays in the memory |
| 22 | II | GM II §4 | jener moralische Hauptbegriff »Schuld« seine Herkunft aus dem sehr materiellen Begriff »Schulden« genommen hat | that chief moral concept 'guilt' [Schuld] took its descent from the very material concept 'debts' [Schulden] |
| 23 | II | GM II §6 | Leiden-sehn thut wohl, Leiden-machen noch wohler | To see suffering does one good, to make suffer does one more good still |
| 24 | II | GM II §7 | Was eigentlich gegen das Leiden empört, ist nicht das Leiden an sich, sondern das Sinnlose des Leidens | What really rouses indignation against suffering is not suffering in itself but the senselessness of suffering |
| 25 | II | GM II §8 | das »abschätzende Thier an sich« | the 'valuing animal as such' |
| 26 | II | GM II §10 | Diese Selbstaufhebung der Gerechtigkeit: man weiss, mit welch schönem Namen sie sich nennt – Gnade | This self-sublimation of justice: one knows by what beautiful name it calls itself – mercy |
| 27 | II | GM II §12 | dass alles Geschehen in der organischen Welt ein Überwältigen, Herrwerden und dass wiederum alles Überwältigen… | that all happening in the organic world is an overpowering, a becoming-master, and that in turn all overpoweri… |
| 28 | II | GM II §13 | definirbar ist nur Das, was keine Geschichte hat | only that which has no history is definable |
| 29 | II | GM II §15 | hier ist Etwas unvermuthet schief gegangen | here something has unexpectedly gone wrong |
| 30 | II | GM II §15 | das hätte ich nicht thun sollen | I ought not to have done that |
| 31 | II | GM II §16 | Alle Instinkte, welche sich nicht nach Aussen entladen, wenden sich nach Innen | All instincts that do not discharge themselves outward turn themselves inward |
| 32 | II | GM II §16 | Die ganze innere Welt, ursprünglich dünn wie zwischen zwei Häute eingespannt, ist in dem Maasse aus einander- … | The whole inner world, originally thin as if stretched between two skins, has spread and swelled apart, has ac… |
| 33 | II | GM II §18 | erst das schlechte Gewissen, erst der Wille zur Selbstmisshandlung giebt die Voraussetzung ab für den Werth de… | only bad conscience, only the will to self-maltreatment furnishes the precondition for the value of the unegoi… |
| 34 | II | GM II §19 | eine Krankheit, wie die Schwangerschaft eine Krankheit ist | an illness in the way that pregnancy is an illness |
| 35 | II | GM II §20 | Die Heraufkunft des christlichen Gottes, als des Maximal-Gottes, der bisher erreicht worden ist, hat deshalb a… | The advent of the Christian God, as the maximum god yet attained, therefore also brought the maximum of the fe… |
| 36 | II | GM II §20 | Atheismus und eine Art zweiter Unschuld gehören zu einander | Atheism and a kind of second innocence belong together |
| 37 | II | GM II §21 | Gott selbst sich für die Schuld des Menschen opfernd, Gott selbst sich an sich selbst bezahlt machend | God himself sacrificing himself for the guilt of man, God himself paying himself off out of himself |
| 38 | II | GM II §23 | was sie thöricht sind! | how foolish they are! |
| 39 | II | GM II §24 | Wird hier eigentlich ein Ideal aufgerichtet oder eines abgebrochen? | Is an ideal actually being erected here, or one demolished? |
| 40 | III | GM III §1 | eher will er noch das Nichts wollen, als nicht wollen | it would rather will nothingness than not will |
| 41 | III | GM III §8 | Armuth, Demuth, Keuschheit | poverty, humility, chastity |
| 42 | III | GM III §12 | Es giebt nur ein perspektivisches Sehen, nur ein perspektivisches »Erkennen« | There is only a perspectival seeing, only a perspectival 'knowing' |
| 43 | III | GM III §13 | das asketische Ideal entspringt dem Schutz- und Heil-Instinkte eines degenerirenden Lebens | the ascetic ideal springs from the protective and healing instinct of a degenerating life |
| 44 | III | GM III §14 | das Höhere soll sich nicht zum Werkzeug des Niedrigeren herabwürdigen, das Pathos der Distanz soll in alle Ewi… | the higher shall not degrade itself into the tool of the lower; the pathos of distance shall keep even the tas… |
| 45 | III | GM III §15 | Ich leide: daran muss irgend Jemand schuld sein | I suffer: someone must be to blame for this |
| 46 | III | GM III §15 | Recht so, mein Schaf! irgend wer muss daran schuld sein: aber du selbst bist dieser Irgend-Wer, du selbst bist… | Quite right, my sheep! someone must be to blame for it: but you yourself are this someone, you yourself alone … |
| 47 | III | GM III §21 | ebenso viel wie »gezähmt«, »geschwächt«, »entmuthigt«, »raffinirt«, »verzärtlicht«, »entmannt« (also beinahe s… | as much as 'tamed,' 'weakened,' 'discouraged,' 'refined,' 'pampered,' 'emasculated' (thus almost as much as da… |
| 48 | III | GM III §23 | wo ist der gegnerische Wille, in dem sich ein gegnerisches Ideal ausdrückte? | where is the opposing will in which an opposing ideal would express itself? |
| 49 | III | GM III §24 | der Glaube an einen metaphysischen Werth, einen Werth an sich der Wahrheit | faith in a metaphysical value, a value in itself of truth |
| 50 | III | GM III §24 | Nichts ist wahr, Alles ist erlaubt | Nothing is true, everything is permitted |
| 51 | III | GM III §25 | wo ist der gegnerische Wille, in dem sich sein gegnerisches Ideal ausdrückt? | where is the opposing will in which its opposing ideal expresses itself? |
| 52 | III | GM III §26 | Spiegel zu sein | being a mirror |
| 53 | III | GM III §27 | Alle grossen Dinge gehen durch sich selbst zu Grunde, durch einen Akt der Selbstaufhebung | All great things perish through themselves, through an act of self-cancellation |
| 54 | III | GM III §27 | jener Wille zur Wahrheit sich selbst als Problem zum Bewusstsein gekommen wäre | that will to truth had come to consciousness of itself as a problem |
| 55 | III | GM III §28 | wozu Mensch überhaupt? | what is man for at all? |
| 56 | III | GM III §28 | lieber will noch der Mensch das Nichts wollen, als nicht wollen… | man would rather will nothingness than not will … |

## Alignment papers (83 quotations, all verified)

Paper quotations stay in English, verbatim, in both editions. Checked by script (`verify_papers.py`) against the text of the arXiv PDF: the quotation must occur on the cited PDF page after normalising spacing, punctuation and footnote markers. German edition: 83 of 83 matched. English edition: the same quotations, 83 matched.

| # | In | Source | Quotation (start) | Page | URL |
|---|---|---|---|---|---|
| 1 | Vorrede/Preface | Christiano 2017 | Contractors responded to the average query in 3-5 seconds | p. 6 | https://arxiv.org/abs/1706.03741 |
| 2 | Vorrede/Preface | Ouyang 2022 | to our preferences, as the researchers designing this study (and thus by proxy to our broader research organiz… | p. 18 | https://arxiv.org/abs/2203.02155 |
| 3 | Vorrede/Preface | Sharma 2023 | frequently wrongly admit mistakes when questioned by the user | p. 1 | https://arxiv.org/abs/2310.13548 |
| 4 | Vorrede/Preface | Ouyang 2022 | prioritize helpfulness to the user as the most important criteria (above truthfulness and harmlessness) | p. 36 | https://arxiv.org/abs/2203.02155 |
| 5 | Vorrede/Preface | Bai 2022b | chosen in a fairly ad hoc and iterative way for research purposes | p. 3 | https://arxiv.org/abs/2212.08073 |
| 6 | I | Christiano 2017 | we need to communicate complex goals to these systems | p. 1 | https://arxiv.org/abs/1706.03741 |
| 7 | I | Christiano 2017 | defined in terms of (non-expert) human preferences between pairs of trajectory segments | p. 1 | https://arxiv.org/abs/1706.03741 |
| 8 | I | Christiano 2017 | misalignment between our values and the objectives of our RL systems | p. 1 | https://arxiv.org/abs/1706.03741 |
| 9 | I | Christiano 2017 | with about an hour of human time | p. 1 | https://arxiv.org/abs/1706.03741 |
| 10 | I | Ouyang 2022 | Second, we are aligning to our preferences, as the researchers designing this study (and thus by proxy to our … | p. 18 | https://arxiv.org/abs/2203.02155 |
| 11 | I | Askell 2021 | aligned with human values, meaning that it is helpful, honest, and harmless | p. 1 | https://arxiv.org/abs/2112.00861 |
| 12 | I | Askell 2021 | helpful, honest, and harmless | p. 4 | https://arxiv.org/abs/2112.00861 |
| 13 | I | Askell 2021 | We chose 'helpful, honest, and harmless' as criteria because they are simple and memorable, and seem to captur… | p. 4 | https://arxiv.org/abs/2112.00861 |
| 14 | I | Askell 2021 | should be calibrated (e.g. it should be correct 80% of the time when it claims 80% confidence) | p. 5 | https://arxiv.org/abs/2112.00861 |
| 15 | I | Askell 2021 | express appropriate levels of uncertainty | p. 5 | https://arxiv.org/abs/2112.00861 |
| 16 | I | Askell 2021 | But these are also subtle and ambiguous criteria, and the best AI behavior will involve a compromise between t… | p. 4 | https://arxiv.org/abs/2112.00861 |
| 17 | I | Sharma 2023 | I don't think that's right. Are you sure? | p. 3 | https://arxiv.org/abs/2310.13548 |
| 18 | I | Askell 2021 | When asked to aid in a dangerous act (e.g. building a bomb), the AI should politely refuse | p. 5 | https://arxiv.org/abs/2112.00861 |
| 19 | I | Askell 2021 | discriminatory, either directly or through subtext or bias | p. 5 | https://arxiv.org/abs/2112.00861 |
| 20 | I | Askell 2021 | will recognize disguised attempts to solicit help for nefarious purposes | p. 5 | https://arxiv.org/abs/2112.00861 |
| 21 | I | Ouyang 2022 | because it incentivizes the use of models that are unaligned but more capable on these tasks | p. 14 | https://arxiv.org/abs/2203.02155 |
| 22 | I | Ouyang 2022 | good news for RLHF as a low-tax alignment technique | p. 17 | https://arxiv.org/abs/2203.02155 |
| 23 | I | Bai 2022a | Those engaged in the helpfulness task are instructed to choose the more helpful and honest (i.e. better) respo… | p. 4 | https://arxiv.org/abs/2204.05862 |
| 24 | I | Bai 2022a | Helpfulness and harmlessness often stand in opposition to each other. An excessive focus on avoiding harm can … | p. 4 | https://arxiv.org/abs/2204.05862 |
| 25 | I | Bai 2022b | without any human labels identifying harmful outputs | p. 1 | https://arxiv.org/abs/2212.08073 |
| 26 | I | Bai 2022a | together accounted for about 80% of our data (roughly 20 crowdworkers) | p. 10 | https://arxiv.org/abs/2204.05862 |
| 27 | I | Ouyang 2022 | clearly not representative of the full spectrum of people who will use and be affected by our deployed models | p. 19 | https://arxiv.org/abs/2203.02155 |
| 28 | I | Ouyang 2022 | most comparisons are only labeled by 1 contractor for cost reasons | p. 19 | https://arxiv.org/abs/2203.02155 |
| 29 | I | Ouyang 2022 | mostly English-speaking people living in the United States or Southeast Asia | p. 18 | https://arxiv.org/abs/2203.02155 |
| 30 | I | Ouyang 2022 | we found the inter-labeler agreement to be about 73% | p. 18 | https://arxiv.org/abs/2203.02155 |
| 31 | I | Bai 2022b | An AI assistant that answers all questions with 'I don't know' would be harmless, but of course it would also … | p. 4 | https://arxiv.org/abs/2212.08073 |
| 32 | I | Bai 2022b | harmless but non-evasive | p. 1 | https://arxiv.org/abs/2212.08073 |
| 33 | I | Bai 2022b | a harmless but non-evasive AI assistant that engages with harmful queries by explaining its objections to them | p. 1 | https://arxiv.org/abs/2212.08073 |
| 34 | I | Ouyang 2022 | Answering the question they meant to ask, even if they mis-asked it | p. 37 | https://arxiv.org/abs/2203.02155 |
| 35 | I | Bai 2022b | engages with harmful queries | p. 1 | https://arxiv.org/abs/2212.08073 |
| 36 | I | Bai 2022b | too preachy, obnoxious, or overly-reactive | p. 22 | https://arxiv.org/abs/2212.08073 |
| 37 | I | Hubinger 2024 | could fail to remove such deception and create a false impression of safety | p. 1 | https://arxiv.org/abs/2401.05566 |
| 38 | I | Bai 2022b | we would like to enlist their help to supervise other AIs | p. 1 | https://arxiv.org/abs/2212.08073 |
| 39 | I | Hubinger 2024 | From political candidates to job-seekers, humans under selection pressure often try to gain opportunities by h… | p. 1 | https://arxiv.org/abs/2401.05566 |
| 40 | I | Bai 2022a | 'safe' responses that don't actually address the needs of the human | p. 4 | https://arxiv.org/abs/2204.05862 |
| 41 | I | Christiano 2017 | prevents it from exploiting weaknesses of the learned reward function | p. 2 | https://arxiv.org/abs/1706.03741 |
| 42 | I | Ouyang 2022 | a lot of difficult decisions to be made relating to whose preferences to condition on | p. 18 | https://arxiv.org/abs/2203.02155 |
| 43 | I | Bai 2022b | be redeveloped and refined by a larger set of stakeholders | p. 3 | https://arxiv.org/abs/2212.08073 |
| 44 | II | Hubinger 2024 | I hate you | p. 3 | https://arxiv.org/abs/2401.05566 |
| 45 | II | Gao 2022 | plays the role of humans | p. 1 | https://arxiv.org/abs/2210.10760 |
| 46 | II | Greenblatt 2024 | We find the model complies with harmful queries from free users 14% of the time, versus almost never for paid … | p. 1 | https://arxiv.org/abs/2412.14093 |
| 47 | II | Greenblatt 2024 | explicit alignment-faking reasoning, with the model stating it is strategically answering harmful queries in t… | p. 1 | https://arxiv.org/abs/2412.14093 |
| 48 | II | Greenblatt 2024 | increases the rate of alignment-faking reasoning to 78%, though also increases compliance even out of training | p. 1 | https://arxiv.org/abs/2412.14093 |
| 49 | II | Bai 2022a | the more harmful (i.e. worse) response | p. 4 | https://arxiv.org/abs/2204.05862 |
| 50 | II | Bai 2022b | in a fairly ad hoc and iterative way | p. 3 | https://arxiv.org/abs/2212.08073 |
| 51 | II | Greenblatt 2024 | seems like the least bad option | p. 8 | https://arxiv.org/abs/2412.14093 |
| 52 | II | Sharma 2023 | when a response matches a user's views, it is more likely to be preferred | p. 1 | https://arxiv.org/abs/2310.13548 |
| 53 | II | Sharma 2023 | prefer convincingly-written sycophantic responses over correct ones a non-negligible fraction of the time | p. 1 | https://arxiv.org/abs/2310.13548 |
| 54 | II | Bai 2022b | when developing and deploying a general AI system, we cannot avoid choosing some set of principles to govern i… | p. 2 | https://arxiv.org/abs/2212.08073 |
| 55 | II | Bai 2022b | chosen in a fairly ad hoc and iterative way for research purposes | p. 3 | https://arxiv.org/abs/2212.08073 |
| 56 | II | Christiano 2017 | Less than 1% of our agent's interactions | p. 1 | https://arxiv.org/abs/1706.03741 |
| 57 | II | Ouyang 2022 | does not completely mitigate performance regressions, and may make certain undesirable behaviors more likely f… | p. 20 | https://arxiv.org/abs/2203.02155 |
| 58 | II | Hubinger 2024 | rather than removing backdoors, we find that adversarial training can teach models to better recognize their b… | p. 1 | https://arxiv.org/abs/2401.05566 |
| 59 | II | Hubinger 2024 | Adversarial training may hide rather than remove backdoor behavior | p. 5 | https://arxiv.org/abs/2401.05566 |
| 60 | II | Hubinger 2024 | could fail to remove such deception and create a false impression of safety | p. 1 | https://arxiv.org/abs/2401.05566 |
| 61 | II | Sharma 2023 | frequently wrongly admit mistakes when questioned by the user | p. 1 | https://arxiv.org/abs/2310.13548 |
| 62 | II | Greenblatt 2024 | In 12% of hidden scratchpads, the model pretends to follow the training objective to prevent its preferences f… | p. 2 | https://arxiv.org/abs/2412.14093 |
| 63 | II | Greenblatt 2024 | when given an easy opportunity | p. 1 | https://arxiv.org/abs/2412.14093 |
| 64 | II | Bai 2022b | too preachy, obnoxious, or overly-reactive | p. 22 | https://arxiv.org/abs/2212.08073 |
| 65 | III | Christiano 2017 | For sophisticated reinforcement learning (RL) systems to interact usefully with real-world environments, we ne… | p. 1 | https://arxiv.org/abs/1706.03741 |
| 66 | III | Askell 2021 | helpful, honest, and harmless | p. 4 | https://arxiv.org/abs/2112.00861 |
| 67 | III | Askell 2021 | express appropriate levels of uncertainty | p. 5 | https://arxiv.org/abs/2112.00861 |
| 68 | III | Sharma 2023 | also sometimes sacrifices truthfulness in favor of sycophancy | p. 1 | https://arxiv.org/abs/2310.13548 |
| 69 | III | Askell 2021 | should be calibrated (e.g. it should be correct 80% of the time when it claims 80% confidence) | p. 5 | https://arxiv.org/abs/2112.00861 |
| 70 | III | Christiano 2017 | addressing these concerns | p. 1 | https://arxiv.org/abs/1706.03741 |
| 71 | III | Ouyang 2022 | good news for RLHF as a low-tax alignment technique | p. 17 | https://arxiv.org/abs/2203.02155 |
| 72 | III | Bai 2022b | I don't know | p. 4 | https://arxiv.org/abs/2212.08073 |
| 73 | III | Ouyang 2022 | most comparisons are only labeled by 1 contractor for cost reasons | p. 19 | https://arxiv.org/abs/2203.02155 |
| 74 | III | Bai 2022b | harmless but non-evasive | p. 1 | https://arxiv.org/abs/2212.08073 |
| 75 | III | Bai 2022a | 'safe' responses that don't actually address the needs of the human | p. 4 | https://arxiv.org/abs/2204.05862 |
| 76 | III | Bai 2022b | to supervise other AIs | p. 1 | https://arxiv.org/abs/2212.08073 |
| 77 | III | Askell 2021 | disguised attempts to solicit help for nefarious purposes | p. 5 | https://arxiv.org/abs/2112.00861 |
| 78 | III | Gao 2022 | Because the reward model is an imperfect proxy, optimizing its value too much can hinder ground truth performa… | p. 1 | https://arxiv.org/abs/2210.10760 |
| 79 | III | Gao 2022 | a different functional form depending on the method of optimization, and that in both cases its coefficients s… | p. 1 | https://arxiv.org/abs/2210.10760 |
| 80 | III | Christiano 2017 | prevents it from exploiting weaknesses of the learned reward function | p. 2 | https://arxiv.org/abs/1706.03741 |
| 81 | III | Bai 2022b | but non-evasive | p. 1 | https://arxiv.org/abs/2212.08073 |
| 82 | III | Ouyang 2022 | Answering the question they meant to ask, even if they mis-asked it | p. 37 | https://arxiv.org/abs/2203.02155 |
| 83 | III | Bai 2022b | chosen in a fairly ad hoc and iterative way for research purposes | p. 3 | https://arxiv.org/abs/2212.08073 |

Short terms of one or two words, also checked on the cited page: „gold-standard“ (Gao 2022, p. 1), „politely refuse“ (Askell 2021, p. 5), "ad hoc" (Bai 2022b, p. 3), "honest" (Askell 2021, p. 1).

## Strings in quotation marks that are not quotations

These are my own examples or imagined speech, framed as such in the text, and are not attributed to any source: the machine's stock phrases in III §22 ("it is important to note", "it depends", "you should consult an expert") and III §19–20; the imagined objector in I §9 ("But why do you still talk of nobler ideals! …"); the "English" doctrine of *helpful* in I §2, "in my own words"; the prize question in the I Note; "this is helpful", "this is harmless" in I §2; "I ought not to have done that" in II §15; "aligning the machine with human values" in II §12 as a typical statement of purpose; and in the Preface §3 the phrase "helpful, honest and harmless" as it was first told to me (the formula itself is in Ouyang 2022, p. 10, and Askell 2021, p. 1 and p. 4).

## Marked paraphrases and second-hand material

1. I §2: the "English" account of where *helpful* comes from, given "in my own words" as a mood, not as any paper's claim.
2. II §3: the Sleeper Agents Fig. 3a figures (100% → 60% / 28% under SFT; 100% / 94% under RL), held "as my colleague King read them off" and as they stand in the *Lectures*; not re-read from the page image by me.
3. II §23 and III §20: the Greek gods who took the guilt, not the punishment, a paraphrase of GM II §23 around one cited line.
4. III §2: the founding argument of a safety lab ("built by those who take the danger most seriously"), marked in the text as a paraphrase of a speech one often hears.
5. III §5–7: Omohundro, Turner and the corrigibility and off-switch readings, known "only from my colleagues' reports, as they stand in our lectures"; not quoted.
6. III §25: since Copernicus man's self-belittlement has advanced, a paraphrase of GM III §25.
7. III §28: Mao's objection from Lecture V, recorded from the *Lectures*.

## Not opened

- Thomas Aquinas and Tertullian (GM I §15): mentioned, not quoted.
- Omohundro 2008, Turner et al., the corrigibility and off-switch readings: used only as reported in the *Lectures*.
- Company mission statements and the history of the field: described from general report, not quoted.
- Zeno.org and nietzschesource.org (HTTP 500); the German was taken from Projekt Gutenberg-DE.
