const test = require('node:test');
const assert = require('node:assert');
const html = require('node:fs').readFileSync(__dirname + '/../../src/html/s084.html', 'utf8');

test('page has a non-empty <title>', () => {
  assert.match(html, /<title>\s*[^<\s][^<]*<\/title>/i, '<title> must not be empty');
});
