#!/usr/bin/env python3
import re
B='/workspace/nietzsche-zarathustra'
BT=chr(96)
L=open(B+'/lean/ZarathustraAlignment.lean').read()
def block(name):
    m=re.search(r'(/--(?:(?!-/).)*?-/\n)?(?:theorem|def|inductive|structure) '+re.escape(name)+r'\b.*?(?=\n\n|\nend Nietzsche)',L,re.S)
    assert m, name
    return '\n\n'+BT*3+'lean\n'+m.group(0).strip()+'\n'+BT*3+'\n\n*Lean 4.36.0 · '+BT+name+BT+' · checked, see '+BT+'lean/VERIFY.log'+BT+'*\n'
for src,out in [('src-de.md','zarathustra-de.md'),('src-en.md','zarathustra-en.md')]:
    s=open(f'{B}/{src}').read()
    s=re.sub(r'\{\{LEAN:([A-Za-z_0-9]+)\}\}',lambda m:block(m.group(1)),s)
    open(f'{B}/{out}','w').write(s)
    prose=re.sub(BT*3+r'lean.*?'+BT*3,'',s,flags=re.S)
    print(out,'prose words',len(prose.split()),'total words',len(s.split()),'lean blocks',s.count(BT*3+'lean'))
