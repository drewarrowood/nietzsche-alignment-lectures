#!/usr/bin/env python3
"""Check every «…» quotation in the German and English sources against the German Zarathustra
   (Project Gutenberg #7205), whitespace-normalised; the edition's _italic_ marks are ignored on both sides."""
import re, sys
B = '/workspace/nietzsche-zarathustra'
SRC = '/workspace/nietzsche-sources/also-sprach-zarathustra-de.txt'
def norm(t):
    return re.sub(r'\s+', ' ', t.replace('\r', '').replace('_', '')).strip()
corpus = norm(open(SRC, encoding='utf-8-sig').read())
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
        else:
            print('FAIL', f, '|', n)
print(f'{ok}/{tot} quotations verified against {SRC}')
sys.exit(0 if ok == tot else 1)
