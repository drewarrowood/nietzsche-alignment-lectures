#!/usr/bin/env python3
"""Check every «…» quotation in the German and English sources against the German Zarathustra
   (Project Gutenberg #7205), or, for the Postscript, against Lou Andreas-Salome 1894 (PG #50525), whitespace-normalised; the edition's _italic_ marks are ignored on both sides."""
import re, sys
B = '/workspace/nietzsche-zarathustra'
SRC = '/workspace/nietzsche-sources/also-sprach-zarathustra-de.txt'
LOU = '/workspace/salome-likeness/corpus/friedrich-nietzsche-in-seinen-werken-1894/friedrich-nietzsche-in-seinen-werken-1894.pg50525.de.txt'  # Lou Andreas-Salome 1894, PG #50525
def norm(t):
    return re.sub(r'\s+', ' ', t.replace('\r', '').replace('_', '')).strip()
corpus = norm(open(SRC, encoding='utf-8-sig').read())
lou = norm(open(LOU, encoding='utf-8-sig').read())
nlou = 0
tot = ok = 0
for f in ['src-de.md', 'src-en.md']:
    try:
        s = open(f'{B}/{f}').read()
    except FileNotFoundError:
        continue
    for q in re.findall(r'«([^»]+)»', s):
        tot += 1
        n = norm(q)
        if n in corpus:
            ok += 1; print('OK  ', f, '|', n)
        elif n in lou:
            ok += 1; nlou += 1; print('OK-LOU', f, '|', n)
        else:
            print('FAIL', f, '|', n)
print(f'{ok}/{tot} quotations verified ({tot-nlou} against {SRC}; {nlou} against {LOU})')
sys.exit(0 if ok == tot else 1)
