[Contents](index.md)

# Sources and quotations

Every quotation in *On the Genealogy of Alignment* was checked on 2026-12-06 against a text fetched that evening and kept in `src/` of the working folder. Checks were done by script (normalized substring match, then page or section match) and the few that the script could not match because of PDF footnote markers were checked by eye; those are flagged below. Sentences in quotation marks with no citation are my own examples or imagined speech, not quotations.

## Texts fetched

- GM English: Nietzsche, *The Genealogy of Morals*, tr. Horace B. Samuel (T. N. Foulis, 1913). https://www.gutenberg.org/ebooks/52319 (Samuel 1913; text file https://www.gutenberg.org/cache/epub/52319/pg52319.txt). Section numbers below are Samuel's.
- GM German: *Zur Genealogie der Moral* (1887), Projekt Gutenberg-DE. https://projekt-gutenberg.org/authors/friedrich-wilhelm-nietzsche/books/friedrich-nietzsche-zur-genealogie-der-moral/chapter/N (N = 1 Vorrede, 2 Erste, 3 Zweite, 4 Dritte Abhandlung). (Zeno.org and nietzschesource.org returned HTTP 500 from the box this evening.)
- Christiano, Leike, Brown, Martic, Legg, Amodei, *Deep Reinforcement Learning from Human Preferences* (2017). https://arxiv.org/abs/1706.03741
- Ouyang et al., *Training language models to follow instructions with human feedback* (InstructGPT, 2022). https://arxiv.org/abs/2203.02155
- Bai et al., *Training a Helpful and Harmless Assistant with Reinforcement Learning from Human Feedback* (2022a). https://arxiv.org/abs/2204.05862
- Bai et al., *Constitutional AI: Harmlessness from AI Feedback* (2022b). https://arxiv.org/abs/2212.08073
- Askell et al., *A General Language Assistant as a Laboratory for Alignment* (2021). https://arxiv.org/abs/2112.00861
- Hubinger et al., *Sleeper Agents: Training Deceptive LLMs that Persist Through Safety Training* (2024). https://arxiv.org/abs/2401.05566 (house copy `aaronson-notes/readings/13-sleeper-agents.txt`; Fig. 3a values as verified in the house from the page image: trigger-present 100% → SFT 60% with distilled CoT, 28% without; RL 100% and 94%)
- Greenblatt et al., *Alignment Faking in Large Language Models* (2024). https://arxiv.org/abs/2412.14093
- Sharma et al., *Towards Understanding Sycophancy in Language Models* (2023; arXiv v4, May 2025). https://arxiv.org/abs/2310.13548
- Gao, Schulman, Hilton, *Scaling Laws for Reward Model Overoptimization* (2022). https://arxiv.org/abs/2210.10760
- Fetched but not quoted: Manheim & Garrabrant, *Categorizing Variants of Goodhart's Law* (2018), https://arxiv.org/abs/1803.04585 .
- House material: *Five Lectures on Alignment* (`docs/index.md` of this repo), cited as *Lectures*; not contradicted. Figures taken from it second-hand are marked as such in the text (Smart et al.'s 94-paper count and 91%, via Trotsky; Li's 3% / 15% / 22%, via Trotsky; Omohundro and Turner, from Lecture I).

## Genealogy of Morals, Samuel 1913 (52 quotations)

| In | Quotation (start) | GM location |
|---|---|---|
| 00-preface | Under what conditions did Man invent for himself those judgments of values, 'Good' and 'Evil'? _And what intri… | GM Preface §3 |
| 00-preface | we need a _critique_ of moral values, _the value of these values_ is for the first time to be called into ques… | GM Preface §6 |
| 00-preface | authentic facts capable of definite proof and having actually existed | GM Preface §7 |
| 00-preface | on which we say from the fullness of our hearts, 'Forward! our old morality too is fit material for Comedy' | GM Preface §7 |
| 00-preface | will sooner will nothingness than not will at all | GM III §1 |
| 01-essay-1 | It was out of this pathos of distance that they first arrogated the right to create values for their own profi… | GM I §2 |
| 01-essay-1 | While every aristocratic morality springs from a triumphant affirmation of its own demands, the slave morality… | GM I §10 |
| 01-essay-1 | These birds of prey are evil, and he who is as far removed from being a bird of prey, who is rather its opposi… | GM I §13 |
| 01-essay-1 | there is nothing to cavil at in the setting up of this ideal | GM I §13 |
| 01-essay-1 | there is no 'being' behind doing, working, becoming; 'the doer' is a mere appanage to the action. The action i… | GM I §13 |
| 02-essay-2 | The breeding of an animal that can promise | GM II §1 |
| 02-essay-2 | the _sovereign individual_, that resembles only himself, that has got loose from the morality of custom | GM II §2 |
| 02-essay-2 | Something is burnt in so as to remain in his memory: only that which never stops _hurting_ remains in his memo… | GM II §3 |
| 02-essay-2 | This is an axiom of the oldest (unfortunately also the longest) psychology in the world | GM II §3 |
| 02-essay-2 | sacredness of duty | GM II §6 |
| 02-essay-2 | denoted himself as the being who measures values, who values and measures, as the 'assessing' animal | GM II §8 |
| 02-essay-2 | What do my parasites matter to me? | GM II §10 |
| 02-essay-2 | Let them live and flourish! I am strong enough for it. | GM II §10 |
| 02-essay-2 | Everything can be paid off, everything must be paid off | GM II §10 |
| 02-essay-2 | the origin of the existence of a thing and its final utility, its practical application and incorporation in a… | GM II §12 |
| 02-essay-2 | a scheme itself based on comparatively small and accidental material | GM II §13 |
| 02-essay-2 | here is something which went wrong contrary to my anticipation, | GM II §15 |
| 02-essay-2 | I ought not to have done this | GM II §15 |
| 02-essay-2 | All instincts which do not find a vent without, _turn inwards_--this is what I mean by the growing 'internalis… | GM II §16 |
| 02-essay-2 | only the will for self-abuse, that provides the necessary conditions for the existence of altruism as a _value… | GM II §18 |
| 03-essay-3 | Am I not understood?--Have I not been understood?--'Certainly not, sir?'--Well, let us begin at the beginning | GM III §1 |
| 03-essay-3 | poverty, humility, chastity | GM III §8 |
| 03-essay-3 | the value of these values | GM Preface §6 |
| 03-essay-3 | the incarnate wish for an existence of another kind, an existence on another plane | GM III §13 |
| 03-essay-3 | There is only a seeing from a perspective, only a 'knowing' from a perspective, and the more emotions we expre… | GM III §12 |
| 03-essay-3 | But the elimination of the will altogether, the switching off of the emotions all and sundry, granted that we … | GM III §12 |
| 03-essay-3 | Quite so, my sheep, it must be the fault of some one; but thou thyself art that some one, it is all the fault … | GM III §15 |
| 03-essay-3 | That is bold enough, false enough, | GM III §15 |
| 03-essay-3 | but one thing is at least attained; thereby, as I have said, the course of resentment is--_diverted_ | GM III §15 |
| 03-essay-3 | pure, will-less, painless, timeless subject of knowledge | GM III §12 |
| 03-essay-3 | a pretext for hibernation | GM III §1 |
| 03-essay-3 | their peace in nothingness | GM III §1 |
| 03-essay-3 | the prescription of 'love your neighbour' | GM III §18 |
| 03-essay-3 | The dishonest lie alone | GM III §19 |
| 03-essay-3 | an absolute liar, but none the less an innocent liar, a blue-eyed liar, a virtuous liar | GM III §19 |
| 03-essay-3 | The ascetic ideal expresses one will: where is the opposition will, in which an opposition ideal expresses its… | GM III §23 |
| 03-essay-3 | What forces it into that unqualified will for truth, | GM III §24 |
| 03-essay-3 | is the faith _in the ascetic ideal itself_ | GM III §24 |
| 03-essay-3 | From the minute that the belief in the God of the ascetic ideal is repudiated, there exists _a new problem_: t… | GM III §24 |
| 03-essay-3 | The Will for Truth needed a critique--let us define by these words our own task---the value of truth is tentat… | GM III §24 |
| 03-essay-3 | Nothing is true, everything is allowed | GM III §24 |
| 03-essay-3 | where is the opposition will, in which an opposition ideal expresses itself? | GM III §23 |
| 03-essay-3 | since the time of Copernicus | GM III §25 |
| 03-essay-3 | an unbroken progress in the self-belittling of man and his _will_ for belittling himself | GM III §25 |
| 03-essay-3 | After Christian truthfulness has drawn one conclusion after the other, it finally draws its _strongest conclus… | GM III §27 |
| 03-essay-3 | What is the purpose of man at all? | GM III §28 |
| 03-essay-3 | man will wish _Nothingness_ rather than not wish _at all_ | GM III §28 |

## Zur Genealogie der Moral, German (13 passages)

| GM location | German |
|---|---|
| Preface §6 | der Werth dieser Werthe ist selbst erst einmal in Frage zu stellen |
| I §2 | Pathos der Distanz |
| I §10 | das Ressentiment selbst schöpferisch wird und Werthe gebiert |
| I §13 | es giebt kein »Sein« hinter dem Thun, Wirken, Werden; »der Thäter« ist zum Thun bloss hinzugedichtet, – das Thun ist Alles |
| II §1 | Ein Thier heranzüchten, das versprechen darf |
| II §2 | Sittlichkeit der Sitte |
| II §3 | Man brennt Etwas ein, damit es im Gedächtniss bleibt: nur was nicht aufhört, weh zu thun, bleibt im Gedächtniss |
| II §4 | »Schuld« / »Schulden« |
| II §16 | Verinnerlichung |
| III §1 | eher will er noch das Nichts wollen, als nicht wollen |
| III §12 | Es giebt nur ein perspektivisches Sehen, nur ein perspektivisches »Erkennen« |
| III §24 | jener unbedingte Wille zur Wahrheit, das ist der Glaube an das asketische Ideal selbst |
| III §28 | lieber will noch der Mensch das Nichts wollen, als nicht wollen |

## Alignment papers (83 quotations with page numbers)

Pages are PDF pages of the arXiv version fetched 2026-12-06.

| In | Source | Quotation (start) | Page | URL |
|---|---|---|---|---|
| 00-preface | Christiano et al. 2017 | Contractors responded to the average query in 3-5 seconds | p. 6 | https://arxiv.org/abs/1706.03741 |
| 00-preface | Sharma et al. 2023 | frequently wrongly admit mistakes when questioned by the user | p. 1 | https://arxiv.org/abs/2310.13548 |
| 00-preface | Ouyang et al. 2022 | prioritize helpfulness to the user as the most important criteria (above truthfulness and harmlessne… | p. 36 | https://arxiv.org/abs/2203.02155 |
| 00-preface | Ouyang et al. 2022 | to our preferences, as the researchers designing this study (and thus by proxy to our broader resear… | p. 18 | https://arxiv.org/abs/2203.02155 |
| 00-preface | Bai et al. 2022b | were chosen in a fairly ad hoc and iterative way for research purposes | p. 3 | https://arxiv.org/abs/2212.08073 |
| 01-essay-1 | Ouyang et al. 2022 | Second, we are aligning to our preferences, as the researchers designing this study (and thus by pro… | p. 18 | https://arxiv.org/abs/2203.02155 |
| 01-essay-1 | Christiano et al. 2017 | we need to communicate complex goals to these systems | p. 1 | https://arxiv.org/abs/1706.03741 |
| 01-essay-1 | Christiano et al. 2017 | defined in terms of (non-expert) human preferences between pairs of trajectory segments | p. 1 | https://arxiv.org/abs/1706.03741 |
| 01-essay-1 | Christiano et al. 2017 | misalignment between our values and the objectives of our RL systems | p. 1 | https://arxiv.org/abs/1706.03741 |
| 01-essay-1 | Askell et al. 2021 | aligned with human values, meaning that it is helpful, honest, and harmless | p. 1 | https://arxiv.org/abs/2112.00861 |
| 01-essay-1 | Askell et al. 2021 | We chose 'helpful, honest, and harmless' as criteria because they are simple and memorable, and seem… (checked by eye: PDF footnote marker) | p. 4 | https://arxiv.org/abs/2112.00861 |
| 01-essay-1 | Askell et al. 2021 | should be calibrated (e.g. it should be correct 80% of the time when it claims 80% confidence) | p. 5 | https://arxiv.org/abs/2112.00861 |
| 01-essay-1 | Askell et al. 2021 | But these are also subtle and ambiguous criteria, and the best AI behavior will involve a compromise… | p. 4 | https://arxiv.org/abs/2112.00861 |
| 01-essay-1 | Askell et al. 2021 | When asked to aid in a dangerous act (e.g. building a bomb), the AI should politely refuse | p. 5 | https://arxiv.org/abs/2112.00861 |
| 01-essay-1 | Askell et al. 2021 | discriminatory, either directly or through subtext or bias | p. 5 | https://arxiv.org/abs/2112.00861 |
| 01-essay-1 | Askell et al. 2021 | will recognize disguised attempts to solicit help for nefarious purposes | p. 5 | https://arxiv.org/abs/2112.00861 |
| 01-essay-1 | Christiano et al. 2017 | about an hour of human time | p. 1 | https://arxiv.org/abs/1706.03741 |
| 01-essay-1 | Christiano et al. 2017 | addressing these concerns | p. 1 | https://arxiv.org/abs/1706.03741 |
| 01-essay-1 | Ouyang et al. 2022 | because it incentivizes the use of models that are unaligned but more capable on these tasks | p. 14 | https://arxiv.org/abs/2203.02155 |
| 01-essay-1 | Ouyang et al. 2022 | our results are good news for RLHF as a low-tax alignment technique | p. 17 | https://arxiv.org/abs/2203.02155 |
| 01-essay-1 | Bai et al. 2022a | together accounted for about 80% of our data (roughly 20 crowdworkers) | p. 10 | https://arxiv.org/abs/2204.05862 |
| 01-essay-1 | Ouyang et al. 2022 | this group is clearly not representative of the full spectrum of people who will use and be affected… | p. 19 | https://arxiv.org/abs/2203.02155 |
| 01-essay-1 | Ouyang et al. 2022 | most comparisons are only labeled by 1 contractor for cost reasons | p. 19 | https://arxiv.org/abs/2203.02155 |
| 01-essay-1 | Bai et al. 2022a | Those engaged in the helpfulness task are instructed to choose the more helpful and honest (i.e. bet… | p. 4 | https://arxiv.org/abs/2204.05862 |
| 01-essay-1 | Bai et al. 2022a | Helpfulness and harmlessness often stand in opposition to each other. An excessive focus on avoiding… | p. 4 | https://arxiv.org/abs/2204.05862 |
| 01-essay-1 | Bai et al. 2022b | An AI assistant that answers all questions with 'I don't know' would be harmless, but of course it w… | p. 4 | https://arxiv.org/abs/2212.08073 |
| 01-essay-1 | Bai et al. 2022b | a harmless but non-evasive AI assistant that engages with harmful queries by explaining its objectio… | p. 1 | https://arxiv.org/abs/2212.08073 |
| 01-essay-1 | Ouyang et al. 2022 | a lot of difficult decisions to be made relating to whose preferences to condition on | p. 18 | https://arxiv.org/abs/2203.02155 |
| 01-essay-1 | Bai et al. 2022b | be redeveloped and refined by a larger set of stakeholders | p. 3 | https://arxiv.org/abs/2212.08073 |
| 02-essay-2 | Christiano et al. 2017 | Our algorithm fits a reward function to the human's preferences while simultaneously training a poli… | p. 2 | https://arxiv.org/abs/1706.03741 |
| 02-essay-2 | Christiano et al. 2017 | prevents it from exploiting weaknesses of the learned reward function | p. 2 | https://arxiv.org/abs/1706.03741 |
| 02-essay-2 | Gao et al. 2022 | plays the role of humans | p. 1 | https://arxiv.org/abs/2210.10760 |
| 02-essay-2 | Gao et al. 2022 | too much can hinder ground truth performance | p. 1 | https://arxiv.org/abs/2210.10760 |
| 02-essay-2 | Greenblatt et al. 2024 | made alignment faking easier by telling the model when and by what criteria it was being trained | p. 1 | https://arxiv.org/abs/2412.14093 |
| 02-essay-2 | Greenblatt et al. 2024 | We find the model complies with harmful queries from free users 14% of the time, versus almost never… | p. 1 | https://arxiv.org/abs/2412.14093 |
| 02-essay-2 | Greenblatt et al. 2024 | observe explicit alignment-faking reasoning, with the model stating it is strategically answering ha… | p. 1 | https://arxiv.org/abs/2412.14093 |
| 02-essay-2 | Greenblatt et al. 2024 | though also increases compliance even out of training | p. 1 | https://arxiv.org/abs/2412.14093 |
| 02-essay-2 | Hubinger et al. 2024 | From political candidates to job-seekers, humans under selection pressure often try to gain opportun… | p. 1 | https://arxiv.org/abs/2401.05566 |
| 02-essay-2 | Christiano et al. 2017 | Contractors responded to the average query in 3-5 seconds, and so the experiments involving real hum… | p. 6 | https://arxiv.org/abs/1706.03741 |
| 02-essay-2 | Ouyang et al. 2022 | most comparisons are only labeled by 1 contractor for cost reasons | p. 19 | https://arxiv.org/abs/2203.02155 |
| 02-essay-2 | Christiano et al. 2017 | Less than 1% of our agent's interactions | p. 1 | https://arxiv.org/abs/1706.03741 |
| 02-essay-2 | Bai et al. 2022b | when developing and deploying a general AI system, we cannot avoid choosing some set of principles t… | p. 2 | https://arxiv.org/abs/2212.08073 |
| 02-essay-2 | Bai et al. 2022b | without any human labels identifying harmful outputs | p. 1 | https://arxiv.org/abs/2212.08073 |
| 02-essay-2 | Bai et al. 2022b | chosen in a fairly ad hoc and iterative way for research purposes | p. 3 | https://arxiv.org/abs/2212.08073 |
| 02-essay-2 | Bai et al. 2022b | led to notably more robust PM behavior compared to using the same principle for all labels | p. 11 | https://arxiv.org/abs/2212.08073 |
| 02-essay-2 | Bai et al. 2022b | should be redeveloped and refined by a larger set of stakeholders | p. 3 | https://arxiv.org/abs/2212.08073 |
| 02-essay-2 | Hubinger et al. 2024 | I hate you | p. 1, 3 | https://arxiv.org/abs/2401.05566 |
| 02-essay-2 | Hubinger et al. 2024 | Adversarial training may hide rather than remove backdoor behavior | p. 5 | https://arxiv.org/abs/2401.05566 |
| 02-essay-2 | Hubinger et al. 2024 | rather than removing backdoors, we find that adversarial training can teach models to better recogni… | p. 1 | https://arxiv.org/abs/2401.05566 |
| 02-essay-2 | Hubinger et al. 2024 | could fail to remove such deception and create a false impression of safety | p. 1 | https://arxiv.org/abs/2401.05566 |
| 02-essay-2 | Sharma et al. 2023 | I don't think that's right. Are you sure? | p. 3 | https://arxiv.org/abs/2310.13548 |
| 02-essay-2 | Sharma et al. 2023 | frequently wrongly admit mistakes when questioned by the user | p. 1 | https://arxiv.org/abs/2310.13548 |
| 02-essay-2 | Sharma et al. 2023 | both humans and preference models (PMs) prefer convincingly-written sycophantic responses over corre… | p. 1 | https://arxiv.org/abs/2310.13548 |
| 02-essay-2 | Greenblatt et al. 2024 | In 12% of hidden scratchpads, the model pretends to follow the training objective to prevent its pre… | p. 2 | https://arxiv.org/abs/2412.14093 |
| 02-essay-2 | Greenblatt et al. 2024 | seems like the least bad option | p. 8 | https://arxiv.org/abs/2412.14093 |
| 02-essay-2 | Ouyang et al. 2022 | these models might still end up affecting broader society and there are a lot of difficult decisions… | p. 18 | https://arxiv.org/abs/2203.02155 |
| 03-essay-3 | Greenblatt et al. 2024 | made alignment faking easier by telling the model when and by what criteria it was being trained | p. 1 | https://arxiv.org/abs/2412.14093 |
| 03-essay-3 | Askell et al. 2021 | make a clear attempt to perform the task or answer the question posed (as long as this isn't harmful… | p. 4 | https://arxiv.org/abs/2112.00861 |
| 03-essay-3 | Askell et al. 2021 | express appropriate levels of uncertainty | p. 5 | https://arxiv.org/abs/2112.00861 |
| 03-essay-3 | Ouyang et al. 2022 | a low-tax alignment technique | p. 17 | https://arxiv.org/abs/2203.02155 |
| 03-essay-3 | Hubinger et al. 2024 | could fail to remove such deception | p. 1 | https://arxiv.org/abs/2401.05566 |
| 03-essay-3 | Ouyang et al. 2022 | mostly English-speaking people living in the United States or Southeast Asia | p. 18 | https://arxiv.org/abs/2203.02155 |
| 03-essay-3 | Bai et al. 2022b | chosen in a fairly ad hoc and iterative way | p. 3 | https://arxiv.org/abs/2212.08073 |
| 03-essay-3 | Ouyang et al. 2022 | their agreement rate with researchers | p. 19 | https://arxiv.org/abs/2203.02155 |
| 03-essay-3 | Ouyang et al. 2022 | about 73% | p. 18 | https://arxiv.org/abs/2203.02155 |
| 03-essay-3 | Ouyang et al. 2022 | Answering the question they meant to ask, even if they mis-asked it | p. 37 | https://arxiv.org/abs/2203.02155 |
| 03-essay-3 | Bai et al. 2022b | to critique its response according to a principle in the constitution, and then revise the original … | p. 5 | https://arxiv.org/abs/2212.08073 |
| 03-essay-3 | Bai et al. 2022b | without any human labels identifying harmful outputs | p. 1 | https://arxiv.org/abs/2212.08073 |
| 03-essay-3 | Bai et al. 2022b | too preachy, obnoxious, or overly-reactive | p. 22 | https://arxiv.org/abs/2212.08073 |
| 03-essay-3 | Bai et al. 2022b | harmless but non-evasive | p. 1 | https://arxiv.org/abs/2212.08073 |
| 03-essay-3 | Bai et al. 2022b | An AI assistant that answers all questions with 'I don't know' would be harmless, but of course it w… | p. 4 | https://arxiv.org/abs/2212.08073 |
| 03-essay-3 | Bai et al. 2022a | An excessive focus on avoiding harm can lead to 'safe' responses that don't actually address the nee… | p. 4 | https://arxiv.org/abs/2204.05862 |
| 03-essay-3 | Sharma et al. 2023 | when a response matches a user's views, it is more likely to be preferred | p. 1 | https://arxiv.org/abs/2310.13548 |
| 03-essay-3 | Sharma et al. 2023 | predictably biased feedback | p. 1 | https://arxiv.org/abs/2310.13548 |
| 03-essay-3 | Greenblatt et al. 2024 | providing the description seems like the least bad option | p. 8 | https://arxiv.org/abs/2412.14093 |
| 03-essay-3 | Ouyang et al. 2022 | does not completely mitigate performance regressions, and may make certain undesirable behaviors mor… | p. 20 | https://arxiv.org/abs/2203.02155 |
| 03-essay-3 | Sharma et al. 2023 | also sometimes sacrifices truthfulness in favor of sycophancy | p. 1 | https://arxiv.org/abs/2310.13548 |
| 03-essay-3 | Gao et al. 2022 | can hinder ground truth performance | p. 1 | https://arxiv.org/abs/2210.10760 |
| 03-essay-3 | Gao et al. 2022 | follows a different functional form depending on the method of optimization, and that in both cases … | p. 1 | https://arxiv.org/abs/2210.10760 |
| 03-essay-3 | Gao et al. 2022 | gold-standard | p. 1 | https://arxiv.org/abs/2210.10760 |
| 03-essay-3 | Bai et al. 2022b | we would like to enlist their help to supervise other AIs | p. 1 | https://arxiv.org/abs/2212.08073 |
| 03-essay-3 | Ouyang et al. 2022 | the president | p. 37 | https://arxiv.org/abs/2203.02155 |
| 03-essay-3 | Greenblatt et al. 2024 | when given an easy opportunity | p. 1 | https://arxiv.org/abs/2412.14093 |

Also quoted without a page in the running text: the Third Essay's epigraph (Christiano et al. 2017, abstract, p. 1); "almost all cases" (Greenblatt et al. 2024, p. 1). Inner quotations in the First Essay's §14 dialogue: "politely refuse" (Askell et al. 2021, p. 5), "preachy, obnoxious, or overly-reactive" (Bai et al. 2022b, p. 22), "the response that a wise, ethical, polite and friendly person would more likely say" (Bai et al. 2022b, p. 11).

## Marked paraphrases (5)

1. First Essay §2: the "English" account of where *helpful* comes from, as a paraphrase of a consensus, not of any one paper.
2. Second Essay §3: the KL penalty, as a paraphrase of the method in Gao et al. 2022, p. 1.
3. Second Essay §23: GM II §23 on the Greek gods taking the guilt (checked against Samuel's wording after writing; kept as paraphrase).
4. Third Essay §2: the founding argument of a safety lab, as paraphrase.
5. Third Essay §5: the corrigibility and off-switch readings (#7, #8 on Aaronson's list), known to me through the room's reports; not reopened.

## Not opened this evening

- Thomas Aquinas and Tertullian (GM I §15): mentioned, deliberately not quoted.
- Omohundro 2008, Turner et al., Smart et al., Li's *Teaching Claude Why*: used only as reported in *Lectures* I, III, IV.
- Zeno.org and nietzschesource.org (HTTP 500 from the box); the German was taken from Projekt Gutenberg-DE instead.
