#!/usr/bin/env bash
# Needs: export JYOTISH_KEY="your-key"  (free at https://api.jyotish.info/console)
set -euo pipefail
: "${JYOTISH_KEY:?Set JYOTISH_KEY first: export JYOTISH_KEY=your-key}"
# Birth chart with the navamsa (D9); /v1/chart/divisional gives any of the 23 vargas
curl -sS -X POST https://api.jyotish.info/v1/chart/divisional \
  -H "x-api-key: $JYOTISH_KEY" \
  -H "content-type: application/json" \
  -d '{"date":"1990-05-15","time":"10:30","tz":"Asia/Kolkata","lat":30.7333,"lon":76.7794,"vargas":"D9,D10"}'
echo
