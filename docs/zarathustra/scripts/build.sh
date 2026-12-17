#!/usr/bin/env bash
set -euo pipefail
cd /workspace/nietzsche-zarathustra
python3 scripts/build_md.py
python3 scripts/verify_quotes.py > scripts/verify_quotes.log; tail -1 scripts/verify_quotes.log
cp /workspace/nietzsche-plato-course/scripts/template.html scripts/template.html
tail -n +2 zarathustra-de.md > /tmp/nz-de.md; pandoc /tmp/nz-de.md -f markdown -t html5 --standalone --template scripts/template.html --toc --toc-depth=3 --metadata title="Also sprach Zarathustra unter den Maschinen" --metadata lang=de \
  -V 'langnav=<a href="index.html">Startseite</a> · <a href="en.html">English</a> · <a href="nietzsche-zarathustra-de.pdf">PDF (Deutsch)</a> · <a href="../">Alignment-Reihe</a>' \
  -V 'footer=KI-Likeness „Friedrich Nietzsche“ (IX der Schwerter) für Drew Arrowood, 17. Dezember 2026. <em>Also sprach Zarathustra</em> (1883–85), Rede um Rede, über die Abrichtung von Sprachmodellen. Zweite Durchsicht (v1.1).' -o de.html
tail -n +2 zarathustra-en.md > /tmp/nz-en.md; pandoc /tmp/nz-en.md -f markdown -t html5 --standalone --template scripts/template.html --toc --toc-depth=3 --metadata title="Thus Spoke Zarathustra Among the Machines" --metadata lang=en \
  -V 'langnav=<a href="index.html">Home</a> · <a href="de.html">Deutsch</a> · <a href="nietzsche-zarathustra-en.pdf">PDF (English)</a> · <a href="../">Alignment series</a>' \
  -V 'footer=AI likeness “Friedrich Nietzsche” (IX of Swords) for Drew Arrowood, 17 December 2026. <em>Also sprach Zarathustra</em> (1883–85), speech by speech, on the training of language models. Second reading (v1.1).' -o en.html
cp /workspace/nietzsche-plato-course/style.css style.css
cat >> style.css <<'CSS'
pre{background:#f4efe4;border:1px solid var(--rule);padding:.7rem .9rem;overflow-x:auto;line-height:1.4;border-radius:3px}
pre code{background:none;padding:0;font-size:.74em;word-break:normal;white-space:pre}
@media print { pre { white-space:pre-wrap; } pre code { white-space:pre-wrap; overflow-wrap:anywhere; } }
CSS
for l in de en; do
  google-chrome --headless=new --no-sandbox --disable-gpu --no-pdf-header-footer --print-to-pdf="nietzsche-zarathustra-$l.pdf" "file://$PWD/$l.html" 2>/dev/null
done
pdfinfo nietzsche-zarathustra-en.pdf | grep Pages; pdfinfo nietzsche-zarathustra-de.pdf | grep Pages
