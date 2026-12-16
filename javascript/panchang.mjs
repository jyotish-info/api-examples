// Panchang for New Delhi on a date. Node 18 or newer.
// Needs: export JYOTISH_KEY="your-key"  (free at https://api.jyotish.info/console)
const key = process.env.JYOTISH_KEY;
if (!key) throw new Error('Set JYOTISH_KEY first: export JYOTISH_KEY=your-key');

const res = await fetch('https://api.jyotish.info/v1/panchang', {
  method: 'POST',
  headers: { 'x-api-key': key, 'content-type': 'application/json' },
  body: JSON.stringify({ date: '2026-12-01', tz: 'Asia/Kolkata', lat: 28.6139, lon: 77.209, lang: 'en' }),
});
const body = await res.json();
if (!res.ok) {
  console.error(`Error ${res.status}: ${body.error} - ${body.message} (request ${body.request_id})`);
  process.exit(1);
}
console.log(JSON.stringify(body.data, null, 2));
