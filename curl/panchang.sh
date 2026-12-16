#!/usr/bin/env bash
# Needs: export JYOTISH_KEY="your-key"  (free at https://api.jyotish.info/console)
set -euo pipefail
: "${JYOTISH_KEY:?Set JYOTISH_KEY first: export JYOTISH_KEY=your-key}"
# Panchang for a place and date: tithi, nakshatra, yoga, karana, vara, sunrise, muhurtas
curl -sS -X POST https://api.jyotish.info/v1/panchang \
  -H "x-api-key: $JYOTISH_KEY" \
  -H "content-type: application/json" \
  -d '{"date":"2026-12-01","tz":"Asia/Kolkata","lat":28.6139,"lon":77.209,"lang":"hi"}'
echo
