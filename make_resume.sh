#!/bin/bash

set -x
set -e
set -u
set -o pipefail

rm -f *.pdf *.aux *.log

pdflatex Phaedrus_Leeds_*_CV.tex

IFS='
'
for file in `ls -1 *.pdf *.tex`; do
    newname=$(echo "$file" | sed "s/[0-9]\{4\}\+-[0-9]\{2\}\+-[0-9]\{2\}\+/$(date --iso-8601)/")
    if [ "$file" != "$newname" ]; then
        mv "$file" "$newname"
    fi
done
