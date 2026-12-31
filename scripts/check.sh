#!/usr/bin/env bash
# Pre-deploy checks. Needs pdftotext (poppler-utils).
set -euo pipefail
cd "$(dirname "$0")/../site"
fail=0

# Every local link and font must point to a file or a section that exists.
while read -r ref; do
  case "$ref" in
    http*|mailto:*|data:*) ;;
    \#*) grep -q "id=\"${ref#\#}\"" index.html || { echo "Missing section: $ref"; fail=1; } ;;
    *) [ -f "$ref" ] || { echo "Missing file: $ref"; fail=1; } ;;
  esac
done < <({ grep -oE '(href|src)="[^"]+"' index.html | cut -d'"' -f2
           grep -oE 'url\([a-z0-9._-]+\)' index.html | sed -E 's/url\((.*)\)/\1/'; } | sort -u)

# No Indian mobile numbers on the page or in any PDF.
phone='(\+91[- ]?|\b)[6-9][0-9]{4}[- ]?[0-9]{5}\b'
if grep -qE "$phone" index.html; then echo "Phone number in index.html"; fail=1; fi
for pdf in *.pdf; do
  text=$(pdftotext "$pdf" -)
  if grep -qE "$phone" <<<"$text"; then echo "Phone number in $pdf"; fail=1; fi
done

[ "$fail" -eq 0 ] && echo "All checks passed"
exit "$fail"
