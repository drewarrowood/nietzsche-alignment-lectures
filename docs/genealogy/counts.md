[Contents](index.md)

# Word counts: *Genealogy of Morals* vs *Genealogy of Alignment*

Counted 2026-12-06 with whitespace tokenization (`str.split()`), Nietzsche's text only.

- **GM English**: Horace B. Samuel's translation (1913), Project Gutenberg ebook 52319, https://www.gutenberg.org/ebooks/52319 . Excluded: Gutenberg header/licence, Levy's Editor's Note, contents, the translators' footnotes ([1]–[7] in Essays II and III and their markers), section numerals, and the appended *Peoples and Countries* (Kennedy). Included: the Third Essay's Zarathustra epigraph (row 0), the Preface's place-and-date line, the First Essay's closing Note.
- **GM German**: *Zur Genealogie der Moral*, Projekt Gutenberg-DE, https://projekt-gutenberg.org/authors/friedrich-wilhelm-nietzsche/books/friedrich-nietzsche-zur-genealogie-der-moral/chapter/1 (chapters 1–4). Paragraph text only; headings and site matter excluded.
- **Ours**: the four part files, excluding Markdown headings; the title block counts toward the Preface's row 0.
- Target set by the brief: total within ±5% of the Samuel English, and each part (and here each section) within ±10% of its counterpart.

| Part | § | GM English (Samuel) | GM German | Ours | Ours / English |
|---|---|---:|---:|---:|---:|
| Preface | title / epigraph | 0 | 0 | 39 | n/a |
| Preface | 1 | 316 | 246 | 308 | 97.5% |
| Preface | 2 | 308 | 290 | 318 | 103.2% |
| Preface | 3 | 435 | 370 | 433 | 99.5% |
| Preface | 4 | 443 | 360 | 461 | 104.1% |
| Preface | 5 | 364 | 289 | 357 | 98.1% |
| Preface | 6 | 362 | 305 | 387 | 106.9% |
| Preface | 7 | 461 | 411 | 490 | 106.3% |
| Preface | 8 | 300 | 252 | 327 | 109.0% |
| **Preface total** | | **2989** | **2523** | **3120** | **104.4%** |
| First Essay | 1 | 418 | 374 | 414 | 99.0% |
| First Essay | 2 | 699 | 579 | 647 | 92.6% |
| First Essay | 3 | 250 | 211 | 237 | 94.8% |
| First Essay | 4 | 328 | 263 | 331 | 100.9% |
| First Essay | 5 | 670 | 580 | 617 | 92.1% |
| First Essay | 6 | 614 | 512 | 652 | 106.2% |
| First Essay | 7 | 563 | 476 | 531 | 94.3% |
| First Essay | 8 | 470 | 410 | 473 | 100.6% |
| First Essay | 9 | 346 | 303 | 341 | 98.6% |
| First Essay | 10 | 1133 | 1008 | 1119 | 98.8% |
| First Essay | 11 | 1202 | 1011 | 1177 | 97.9% |
| First Essay | 12 | 337 | 312 | 341 | 101.2% |
| First Essay | 13 | 828 | 728 | 800 | 96.6% |
| First Essay | 14 | 728 | 686 | 735 | 101.0% |
| First Essay | 15 | 681 | 662 | 654 | 96.0% |
| First Essay | 16 | 842 | 718 | 826 | 98.1% |
| First Essay | 17 | 151 | 137 | 136 | 90.1% |
| First Essay | Note | 418 | 363 | 388 | 92.8% |
| **First Essay total** | | **10678** | **9333** | **10419** | **97.6%** |
| Second Essay | 1 | 559 | 475 | 545 | 97.5% |
| Second Essay | 2 | 586 | 538 | 556 | 94.9% |
| Second Essay | 3 | 832 | 737 | 796 | 95.7% |
| Second Essay | 4 | 486 | 410 | 480 | 98.8% |
| Second Essay | 5 | 558 | 464 | 524 | 93.9% |
| Second Essay | 6 | 642 | 552 | 639 | 99.5% |
| Second Essay | 7 | 1133 | 1006 | 1133 | 100.0% |
| Second Essay | 8 | 375 | 336 | 392 | 104.5% |
| Second Essay | 9 | 366 | 353 | 337 | 92.1% |
| Second Essay | 10 | 368 | 353 | 349 | 94.8% |
| Second Essay | 11 | 1245 | 1106 | 1176 | 94.5% |
| Second Essay | 12 | 975 | 861 | 921 | 94.5% |
| Second Essay | 13 | 691 | 597 | 645 | 93.3% |
| Second Essay | 14 | 552 | 480 | 564 | 102.2% |
| Second Essay | 15 | 418 | 380 | 388 | 92.8% |
| Second Essay | 16 | 738 | 702 | 750 | 101.6% |
| Second Essay | 17 | 480 | 455 | 448 | 93.3% |
| Second Essay | 18 | 381 | 342 | 387 | 101.6% |
| Second Essay | 19 | 640 | 587 | 623 | 97.3% |
| Second Essay | 20 | 352 | 317 | 336 | 95.5% |
| Second Essay | 21 | 467 | 384 | 446 | 95.5% |
| Second Essay | 22 | 496 | 451 | 527 | 106.2% |
| Second Essay | 23 | 462 | 448 | 490 | 106.1% |
| Second Essay | 24 | 617 | 536 | 614 | 99.5% |
| Second Essay | 25 | 44 | 44 | 43 | 97.7% |
| **Second Essay total** | | **14463** | **12914** | **14109** | **97.6%** |
| Third Essay | title / epigraph | 22 | 23 | 23 | 104.5% |
| Third Essay | 1 | 184 | 181 | 180 | 97.8% |
| Third Essay | 2 | 536 | 475 | 494 | 92.2% |
| Third Essay | 3 | 483 | 429 | 495 | 102.5% |
| Third Essay | 4 | 473 | 409 | 481 | 101.7% |
| Third Essay | 5 | 636 | 544 | 630 | 99.1% |
| Third Essay | 6 | 933 | 840 | 863 | 92.5% |
| Third Essay | 7 | 781 | 720 | 732 | 93.7% |
| Third Essay | 8 | 1606 | 1456 | 1613 | 100.4% |
| Third Essay | 9 | 982 | 902 | 909 | 92.6% |
| Third Essay | 10 | 610 | 517 | 559 | 91.6% |
| Third Essay | 11 | 790 | 759 | 781 | 98.9% |
| Third Essay | 12 | 557 | 474 | 536 | 96.2% |
| Third Essay | 13 | 651 | 592 | 646 | 99.2% |
| Third Essay | 14 | 1437 | 1283 | 1428 | 99.4% |
| Third Essay | 15 | 1134 | 994 | 1083 | 95.5% |
| Third Essay | 16 | 573 | 487 | 570 | 99.5% |
| Third Essay | 17 | 1604 | 1454 | 1574 | 98.1% |
| Third Essay | 18 | 744 | 704 | 703 | 94.5% |
| Third Essay | 19 | 853 | 795 | 816 | 95.7% |
| Third Essay | 20 | 1098 | 1025 | 1031 | 93.9% |
| Third Essay | 21 | 580 | 530 | 553 | 95.3% |
| Third Essay | 22 | 798 | 711 | 748 | 93.7% |
| Third Essay | 23 | 898 | 857 | 823 | 91.6% |
| Third Essay | 24 | 1240 | 1175 | 1179 | 95.1% |
| Third Essay | 25 | 1241 | 1115 | 1196 | 96.4% |
| Third Essay | 26 | 910 | 832 | 914 | 100.4% |
| Third Essay | 27 | 755 | 678 | 719 | 95.2% |
| Third Essay | 28 | 459 | 436 | 463 | 100.9% |
| **Third Essay total** | | **23568** | **21397** | **22742** | **96.5%** |
| **Whole book** | | **51698** | **46167** | **50390** | **97.5%** |

Notes:

- In Samuel's text the First Essay's §10 and §11 boundary is marked by a bare `11` without a period (line 933 of the Gutenberg file); the counter treats it as a section break.
- The Gutenberg-DE edition does not head the Third Essay's §1 with a numeral; the epigraph and §1 were split at "Was bedeuten asketische Ideale?".
- The Third Essay's epigraph row (0) is 22 words in Samuel; ours is a 21-word sentence from Christiano et al. 2017 (arXiv:1706.03741, p. 1) plus a two-word attribution.
- Every part and every section is within ±10% of Samuel; the whole is 97.5% of Samuel (50390 vs 51698 words) and 109.1% of the German (46167 words).
