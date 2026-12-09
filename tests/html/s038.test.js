const test = require('node:test');
const assert = require('node:assert');
const html = require('node:fs').readFileSync(__dirname + '/../../src/html/s038.html', 'utf8');

test('every <input> is linked to a <label for="..."> matching its id', () => {
  const ids = [...html.matchAll(/<input\b[^>]*\bid="([^"]+)"/gi)].map(m => m[1]);
  assert.ok(ids.length > 0, 'the input must stay on the page');
  for (const id of ids) assert.match(html, new RegExp('<label\\b[^>]*\\bfor="' + id + '"', 'i'), 'no <label for="' + id + '">');
});
