const test = require('node:test');
const assert = require('node:assert');
const html = require('node:fs').readFileSync(__dirname + '/../../src/html/s115.html', 'utf8');

test('page has a non-empty <h1> heading', () => {
  assert.match(html, /<h1>\s*[^<\s][^<]*<\/h1>/i, '<h1> heading must not be empty');
});
