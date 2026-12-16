# Free panchang and kundali widgets

Two widgets for any web page: no key, no sign-up, no cookies of ours. Paste the snippet where the widget should appear. Live preview and options: <https://api.jyotish.info/widgets>

## Daily panchang for your city

```html
<div data-jyotish-widget="panchang" data-place="New Delhi" data-lat="28.6139" data-lon="77.209" data-tz="Asia/Kolkata" data-lang="en"></div>
<script async src="https://api.jyotish.info/widget.js"></script>
```

Change `data-place`, `data-lat`, `data-lon` and `data-tz` for your city; `data-lang="hi"` for Hindi.

## Free kundali form

```html
<div data-jyotish-widget="kundali" data-lang="hi"></div>
<script async src="https://api.jyotish.info/widget.js"></script>
```

See [`index.html`](index.html) for both on one page. The widgets show a small "by JYOTISH.info" credit line; please keep it.
