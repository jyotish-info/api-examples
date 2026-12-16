#!/usr/bin/env bash
# Needs: export JYOTISH_KEY="your-key"  (free at https://api.jyotish.info/console)
set -euo pipefail
: "${JYOTISH_KEY:?Set JYOTISH_KEY first: export JYOTISH_KEY=your-key}"
# Birth chart (kundali): lagna, nine grahas, nakshatra and pada
curl -sS -X POST https://api.jyotish.info/v1/chart \
  -H "x-api-key: $JYOTISH_KEY" \
  -H "content-type: application/json" \
  -d '{"date":"1990-05-15","time":"10:30","tz":"Asia/Kolkata","lat":30.7333,"lon":76.7794}'
echo
