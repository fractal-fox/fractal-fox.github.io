#!/bin/bash
# Fails if a placeholder is left or an internal link points at a missing file.
cd "$(dirname "$0")"; fail=0
if grep -rn '\[\[[A-Z_]*\]\]' --include=*.html .; then echo "placeholders left"; fail=1; fi
for f in $(find . -name '*.html' -not -path './.git/*'); do
  for l in $(grep -oE 'href="[^"#:]+"' "$f" | sed 's/href="//;s/"$//'); do
    t="$(dirname "$f")/$l"; [ -d "$t" ] && t="$t/index.html"
    [ -e "$t" ] || { echo "$f: broken link $l"; fail=1; }
  done
done
exit $fail
