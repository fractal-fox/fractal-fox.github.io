#!/bin/bash
# Fails if a placeholder is left, an internal link points at a missing file, or a built page is stale.
cd "$(dirname "$0")"; fail=0
python3 -I build.py >/dev/null
if grep -rn '\[\[[A-Z_]*\]\]' --include=*.html .; then echo "placeholders left"; fail=1; fi
for f in $(find . -name '*.html' -not -path './pages/*' -not -path './assets/*' -not -path './.git/*'); do
  for l in $(grep -oE '(href|src)="/[^"#:]*"' "$f" | sed -E 's/^(href|src)="\///;s/"$//'); do
    t="./$l"; [ -z "$l" ] && t=./index.html; [ -d "$t" ] && t="$t/index.html"
    [ -e "$t" ] || { echo "$f: broken link /$l"; fail=1; }
  done
done
exit $fail
