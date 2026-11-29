#!/bin/sh
# The placeholder's gate: its docs are present, say what they must, and
# carry no personal data shapes (emails, phone numbers, member-length digit runs).
set -eu
fail() { echo "check-docs: $*" >&2; exit 1; }
for f in README.md docs/api.md LICENSE; do [ -s "$f" ] || fail "$f is missing or empty"; done
grep -q 'Status: placeholder' README.md || fail "README.md does not say it is a placeholder"
grep -q 'Unofficial; not affiliated with or endorsed by Cigna' README.md || fail "README.md lacks the affiliation note"
grep -q '^## Status' docs/api.md || fail "docs/api.md has no Status section"
grep -q 'GNU AFFERO GENERAL PUBLIC LICENSE' LICENSE || fail "LICENSE is not the AGPL"
files=$(git ls-files 2>/dev/null || true)
[ -n "$files" ] || files="README.md docs/api.md"
for f in $files; do
  case "$f" in LICENSE) continue ;; esac
  if grep -nE '[A-Za-z0-9._%+-]+@[A-Za-z0-9-]+\.[A-Za-z]{2,}' "$f" | grep -vE '@(example\.(com|org)|evernorth\.com)' | grep -q .; then fail "$f has an email address"; fi
  if grep -nE '\(?[0-9]{3}\)?[ .-][0-9]{3}[ .-][0-9]{4}' "$f" | grep -q .; then fail "$f has a phone number"; fi
  if grep -nE '(^|[^0-9A-Za-z])[0-9]{9,}([^0-9A-Za-z]|$)' "$f" | grep -q .; then fail "$f has a long digit run"; fi
done
echo "docs ok"
