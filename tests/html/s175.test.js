const test = require('node:test');
const assert = require('node:assert');
const html = require('node:fs').readFileSync(__dirname + '/../../src/html/s175.html', 'utf8');

test('age input has type="number"', () => {
  assert.match(html, /<input\b[^>]*\btype="number"/i, 'age input needs type="number"');
});
