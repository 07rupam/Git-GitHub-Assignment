const test = require('node:test');
const assert = require('node:assert');
const html = require('node:fs').readFileSync(__dirname + '/../../src/html/s187.html', 'utf8');

test('<meta> has charset="utf-8"', () => {
  assert.match(html, /<meta\b[^>]*\bcharset="utf-8"/i, '<meta> needs charset="utf-8"');
});
