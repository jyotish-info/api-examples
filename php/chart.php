<?php
// Birth chart (kundali) with cURL.
// Needs: export JYOTISH_KEY="your-key"  (free at https://api.jyotish.info/console)
$key = getenv('JYOTISH_KEY');
if (!$key) { fwrite(STDERR, "Set JYOTISH_KEY first: export JYOTISH_KEY=your-key\n"); exit(1); }

$birth = ['date' => '1990-05-15', 'time' => '10:30', 'tz' => 'Asia/Kolkata', 'lat' => 30.7333, 'lon' => 76.7794];

$ch = curl_init('https://api.jyotish.info/v1/chart');
curl_setopt_array($ch, [
    CURLOPT_POST => true,
    CURLOPT_RETURNTRANSFER => true,
    CURLOPT_HTTPHEADER => ['x-api-key: ' . $key, 'content-type: application/json'],
    CURLOPT_POSTFIELDS => json_encode($birth),
]);
$raw = curl_exec($ch);
$status = curl_getinfo($ch, CURLINFO_HTTP_CODE);
curl_close($ch);

$body = json_decode($raw, true);
if ($status !== 200) {
    fwrite(STDERR, "Error $status: {$body['error']} - {$body['message']} (request {$body['request_id']})\n");
    exit(1);
}
echo 'Lagna: ' . $body['data']['lagna']['sign']['name'] . "\n";
echo json_encode($body['data'], JSON_PRETTY_PRINT | JSON_UNESCAPED_UNICODE) . "\n";
