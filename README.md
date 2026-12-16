# JYOTISH.info Astrology API: examples

Working examples for the [JYOTISH.info Astrology API](https://api.jyotish.info), a Vedic astrology (jyotish) API built in India: birth chart (kundali), 23 divisional charts, Vimshottari and other dashas, daily panchang, kundali milan, doshas, muhurat, KP and Jaimini.

- **Free key:** 10,000 calls a month, no card: <https://api.jyotish.info/console>
- **Docs:** <https://api.jyotish.info/docs> · **OpenAPI 3.1:** <https://api.jyotish.info/openapi.json>
- **Postman:** <https://www.postman.com/jyotishinfo-6601429/jyotish-info-astrology-api>
- **MCP server for AI agents:** `https://api.jyotish.info/mcp` ([MCP Registry](https://registry.modelcontextprotocol.io/v0/servers?search=info.jyotish) · [Glama](https://glama.ai/mcp/connectors/info.jyotish/astrology-api))
- **Accuracy:** positions are computed from NASA JPL DE440 data with the Lahiri ayanamsa; the comparison is public at <https://api.jyotish.info/accuracy>

## Quick start

1. Get a free key at <https://api.jyotish.info/console>.
2. Put it in an environment variable (never commit it):

   ```bash
   export JYOTISH_KEY="your-key"
   ```

3. Run any example:

   ```bash
   bash curl/chart.sh
   node javascript/chart.mjs       # Node 18 or newer
   python3 python/chart.py         # pip install requests
   php php/chart.php
   ```

Every call is a `POST` with a JSON body and the key in the `x-api-key` header. Answers come as `{ "data": ..., "meta": ... }`; `meta` states the method used (ayanamsa, node, engine version).

## What is here

| Folder | What it shows |
|---|---|
| [`curl/`](curl) | Birth chart, navamsa (D9), Vimshottari dasha, panchang, kundali milan, place search |
| [`javascript/`](javascript) | Birth chart and panchang with `fetch` (Node 18+) |
| [`python/`](python) | Birth chart, panchang and kundali milan with `requests` |
| [`php/`](php) | Birth chart with cURL |
| [`mcp/`](mcp) | Connecting the MCP server to Claude Code, Cursor and VS Code |
| [`widgets/`](widgets) | Free panchang and kundali widgets for any web page (no key needed) |

## Inputs in one line

A birth is `date` (YYYY-MM-DD), `time` (HH:MM, 24-hour, local clock), `tz` (IANA zone such as `Asia/Kolkata`, or an offset such as `+05:30`), `lat` and `lon` (decimal degrees, north and east positive). Don't have the coordinates? Call `/v1/places` with the city name first (see `curl/places.sh`). If the birth time is unknown, send `"unknown_time": true`.

Optional: `ayanamsa` (`lahiri` default, `raman`, `kp`, `yukteshwar`, `fagan_bradley`, `jn_bhasin`), `node` (`mean` default or `true`), `lang` for names (`en`, `hi`, `mr`, `pa`, `bn`, `gu`, `ta`, `te`, `kn`, `ml`).

## Errors

A missing or wrong key answers `401` with `{"error":"invalid_key","message":"..."}`. Every answer carries a `request_id`; quote it if you write to us.

## Notes

- Call the API from your server, not from a web page: a key in a browser is visible to anyone.
- Birth data sent to the API is not stored.
- The example charts in this repository are invented.

## Contact

hello@jyotish.info · <https://jyotish.info> · SellnShip Solutions Pvt. Ltd., Chandigarh, India

The examples are MIT licensed. The API itself is governed by its [terms](https://api.jyotish.info/terms).
