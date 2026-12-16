#!/usr/bin/env bash
# Needs: export JYOTISH_KEY="your-key"  (free at https://api.jyotish.info/console)
set -euo pipefail
: "${JYOTISH_KEY:?Set JYOTISH_KEY first: export JYOTISH_KEY=your-key}"
# Place search: get lat, lon and time zone for a city name
curl -sS -X POST https://api.jyotish.info/v1/places \
  -H "x-api-key: $JYOTISH_KEY" \
  -H "content-type: application/json" \
  -d '{"q":"Chandigarh"}'
echo
