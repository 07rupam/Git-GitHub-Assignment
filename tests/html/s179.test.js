const test = require('node:test');
const assert = require('node:assert');
const html = require('node:fs').readFileSync(__dirname + '/../../src/html/s179.html', 'utf8');

test('website input has type="url"', () => {
  assert.match(html, /<input\b[^>]*\btype="url"/i, 'website input needs type="url"');
});
