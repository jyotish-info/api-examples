// Birth chart (kundali) with fetch. Node 18 or newer.
// Needs: export JYOTISH_KEY="your-key"  (free at https://api.jyotish.info/console)
const key = process.env.JYOTISH_KEY;
if (!key) throw new Error('Set JYOTISH_KEY first: export JYOTISH_KEY=your-key');

const birth = { date: '1990-05-15', time: '10:30', tz: 'Asia/Kolkata', lat: 30.7333, lon: 76.7794 };

const res = await fetch('https://api.jyotish.info/v1/chart', {
  method: 'POST',
  headers: { 'x-api-key': key, 'content-type': 'application/json' },
  body: JSON.stringify(birth),
});
const body = await res.json();
if (!res.ok) {
  console.error(`Error ${res.status}: ${body.error} - ${body.message} (request ${body.request_id})`);
  process.exit(1);
}
const { data, meta } = body;
console.log('Lagna:', data.lagna.sign.name);
console.log('Method:', JSON.stringify(meta));
console.log(JSON.stringify(data, null, 2));
