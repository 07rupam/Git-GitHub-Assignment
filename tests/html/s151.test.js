const test = require('node:test');
const assert = require('node:assert');
const html = require('node:fs').readFileSync(__dirname + '/../../src/html/s151.html', 'utf8');

test('submit button has type="submit"', () => {
  assert.match(html, /<button\b[^>]*\btype="submit"/i, 'submit button needs type="submit"');
});
