#!/usr/bin/env bash
# Free Drug Patent Expiration Tracker API calls. No key needed (free tier: 10 calls a day per network address).
set -euo pipefail
BASE="${CLIFFS_BASE:-https://cliffs.ghostreports.com}"

echo "== Search for a drug"
curl -sS "$BASE/api/v1/search?q=eliquis"

echo "== Full record for NDA 202155 (patents, exclusivities, Paragraph IV, cliff date, provenance)"
curl -sS "$BASE/api/v1/drug/NDA202155"

echo "== Marketed drugs whose cliff date falls in the next 12 months"
curl -sS "$BASE/api/v1/cliffs?months=12&limit=20"

echo "== Source files and hashes (free, not metered)"
curl -sS "$BASE/api/v1/sources"
