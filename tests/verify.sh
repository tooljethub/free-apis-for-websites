#!/usr/bin/env bash
# Verification for free-apis-for-websites: required files, registry labels,
# README keywords, publish settings, and a secret scan that reports
# file + line ONLY (never the matched value).
set -uo pipefail
cd "$(dirname "$0")/.."
fail=0
err() { echo "FAIL: $1"; fail=1; }

# 1. Required files exist and are non-empty
for f in README.md LICENSE CHANGELOG.md CONTRIBUTING.md \
         docs/api-registry.md docs/caching-fallback.md \
         docs/rejected-apis.md docs/publish-checklist.md \
         skills/api-verification/SKILL.md \
         skills/fallback-caching/SKILL.md \
         docs/free-frontend-libraries.md \
         examples/cache-first-fetch.js examples/README.md; do
  [ -s "$f" ] || err "missing or empty: $f"
done

# 2. Licence is MIT, ToolJet Hub
grep -q "MIT License" LICENSE || err "LICENSE is not MIT"
grep -q "ToolJet Hub" LICENSE || err "LICENSE missing ToolJet Hub copyright"

# 3. README carries the keyword set + honesty rules
for kw in "free apis" "currency converter api" "exchange rate api" \
          "gold price api" "no api keys in code" "user-entered" \
          "never invent" "not affiliated with the ToolJet low-code"; do
  grep -qi "$kw" README.md || err "README missing keyword/phrase: $kw"
done

# 4. Registry: core entries present, KmalServico labelled UNVERIFIED
for name in "Currency-api" "Frankfurter" "Goldprice.dev" "KmalServico" "CROZAX"; do
  grep -q "$name" docs/api-registry.md || err "registry missing: $name"
done
grep -i "kmals" docs/api-registry.md | grep -qi "unverified" \
  || err "KmalServico not labelled UNVERIFIED in registry"
grep -qi "unverified" README.md || err "README missing UNVERIFIED label"
grep -q "6 hours" docs/api-registry.md || err "registry missing FX 6-hour cache"
grep -q "1 hour" docs/api-registry.md || err "registry missing gold 1-hour cache"

# 5. Rejected categories documented
for kw in "crypto" "weather" "news" "oauth" "geocoding" "ip-lookup" "privacy"; do
  grep -qi "$kw" docs/rejected-apis.md || err "rejected-apis missing: $kw"
done

# 6. Publish checklist: exact description + exactly 10 topics
grep -q "Free APIs for websites: currency converter" docs/publish-checklist.md \
  || err "publish checklist missing exact GitHub description"
topics=$(grep -cE '^[0-9]+\. `[a-z0-9-]+`$' docs/publish-checklist.md)
[ "$topics" -eq 10 ] || err "publish checklist topics = $topics, expected 10"

# 7. Skills have frontmatter names
grep -q "^name: api-verification" skills/api-verification/SKILL.md \
  || err "api-verification skill missing frontmatter name"
grep -q "^name: fallback-caching" skills/fallback-caching/SKILL.md \
  || err "fallback-caching skill missing frontmatter name"

# 8. Example: cache TTLs + chain present, placeholders marked
grep -q "6 \* HOUR" examples/cache-first-fetch.js || err "example missing FX 6h TTL"
grep -q "1 \* HOUR" examples/cache-first-fetch.js || err "example missing 1h TTL"
grep -qi "user-entered" examples/cache-first-fetch.js || err "example missing user-entered fallback"
grep -qi "placeholder" examples/cache-first-fetch.js || err "example endpoints not marked placeholder"

# 8b. Frontend-libraries doc: licence boundaries present, no fake stack claim
for kw in "anime.js" "Motion" "KokonutUI" "Bklit" "Manus" "MIT" \
          "Kokonut Pro is paid" "Bklit Studio is proprietary" "not APIs"; do
  grep -qi "$kw" docs/free-frontend-libraries.md \
    || err "free-frontend-libraries missing: $kw"
done
grep -q "free-frontend-libraries" README.md || err "README does not link free-frontend-libraries"

# 9. Secret scan — file + line only, values never printed.
#    tests/ is excluded: this script contains the patterns by design.
scan_targets="README.md LICENSE CHANGELOG.md CONTRIBUTING.md docs skills examples"
secret_pattern='(sk-[A-Za-z0-9]{20,}|ghp_[A-Za-z0-9]{20,}|github_pat_[A-Za-z0-9_]{20,}|AKIA[0-9A-Z]{16}|AIza[0-9A-Za-z_-]{35}|xox[baprs]-[A-Za-z0-9-]{10,}|-----BEGIN [A-Z ]*PRIVATE KEY-----)'
hits=$(grep -RInE "$secret_pattern" $scan_targets 2>/dev/null | cut -d: -f1,2 || true)
if [ -n "$hits" ]; then
  echo "SECRET-SHAPED VALUE FOUND (file:line only):"
  echo "$hits"
  fail=1
fi
assign_pattern='(api[_-]?key|access[_-]?token|client[_-]?secret|password)[[:space:]]*[:=][[:space:]]*["'"'"'][^"'"'"']{8,}["'"'"']'
hits2=$(grep -RInE "$assign_pattern" $scan_targets 2>/dev/null | cut -d: -f1,2 || true)
if [ -n "$hits2" ]; then
  echo "KEY-ASSIGNMENT-SHAPED VALUE FOUND (file:line only):"
  echo "$hits2"
  fail=1
fi

if [ "$fail" -eq 0 ]; then
  echo "ALL CHECKS PASS (files, keywords, registry labels, 10 topics, secret scan clean)"
fi
exit "$fail"
