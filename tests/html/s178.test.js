const test = require('node:test');
const assert = require('node:assert');
const html = require('node:fs').readFileSync(__dirname + '/../../src/html/s178.html', 'utf8');

test('birthday input has type="date"', () => {
  assert.match(html, /<input\b[^>]*\btype="date"/i, 'birthday input needs type="date"');
});
