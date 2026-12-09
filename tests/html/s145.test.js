const test = require('node:test');
const assert = require('node:assert');
const html = require('node:fs').readFileSync(__dirname + '/../../src/html/s145.html', 'utf8');

test('<html> has a language attribute like lang="en"', () => {
  assert.match(html, /<html\b[^>]*\blang="[a-z]{2,}(-[a-z]{2,})?"/i, '<html> needs a language code like lang="en"');
});
