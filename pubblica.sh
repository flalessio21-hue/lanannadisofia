#!/bin/sh
# Copia la versione di prova (prova/) in quella online, senza toccare CNAME e prova/
set -e
cd "$(dirname "$0")"
rm -rf img voce font
cp -r prova/img prova/voce prova/font prova/icona.png .
sed -e "s/'prova-fiabe-/'fiabe-/g" -e 's/<title>PROVA · /<title>/' -e 's/content="Prova"/content="Fiabe"/' prova/index.html > index.html
