#!/usr/bin/env bash
# Jupiter AI site checks. Fails loudly, prints what it checked.
set -uo pipefail
cd "$(dirname "$0")/.."
bad=0
check(){ if eval "$2"; then echo "PASS: $1"; else echo "FAIL: $1"; bad=1; fi; }
check "homepage exists" "test -f index.html"
check "follow-up page exists" "test -f follow-up-and-missed-inquiries/index.html"
check "sitemap lists homepage" "grep -q 'https://jup-ai.com/</loc>' sitemap.xml"
check "sitemap lists follow-up page" "grep -q 'https://jup-ai.com/follow-up-and-missed-inquiries/</loc>' sitemap.xml"
for f in index.html follow-up-and-missed-inquiries/index.html; do
  for field in name business email phone issue window company_website; do
    check "$f has field $field" "grep -q 'name=\"'$field'\"' $f"
  done
  check "$f has no em dash" "! grep -q '—' $f"
  check "$f has no phone number" "! grep -Eq '[0-9]{3}[-.][0-9]{3}[-.][0-9]{4}' $f"
  check "$f has no price or testimonial string" "! grep -Eiq 'testimonial|\$[0-9]+ ?(/|per) ?(hour|hr|month)' $f"
done
check "homepage source value" "grep -q 'name=\"source\" value=\"homepage\"' index.html"
check "follow-up source value" "grep -q 'name=\"source\" value=\"follow-up-and-missed-inquiries\"' follow-up-and-missed-inquiries/index.html"
check "homepage links follow-up page" "grep -q '/follow-up-and-missed-inquiries/' index.html"
if [ "$bad" -ne 0 ]; then echo "CHECK FAILED"; exit 1; fi
echo "CHECK PASSED"
