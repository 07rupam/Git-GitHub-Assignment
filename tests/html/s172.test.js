const test = require('node:test');
const assert = require('node:assert');
const html = require('node:fs').readFileSync(__dirname + '/../../src/html/s172.html', 'utf8');

test('password input has type="password"', () => {
  assert.match(html, /<input\b[^>]*\btype="password"/i, 'password input needs type="password"');
});
