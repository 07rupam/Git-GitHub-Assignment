const test = require('node:test');
const assert = require('node:assert');
const html = require('node:fs').readFileSync(__dirname + '/../../src/html/s168.html', 'utf8');

test('email input has type="email"', () => {
  assert.match(html, /<input\b[^>]*\btype="email"/i, 'email input needs type="email"');
});
