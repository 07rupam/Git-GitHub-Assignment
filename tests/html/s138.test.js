const test = require('node:test');
const assert = require('node:assert');
const html = require('node:fs').readFileSync(__dirname + '/../../src/html/s138.html', 'utf8');

test('every <a> link has a non-empty href', () => {
  const links = html.match(/<a\b[^>]*>/gi) || [];
  assert.ok(links.length > 0, 'the link must stay on the page');
  for (const link of links) assert.match(link, /\bhref="[^"]+"/i, link + ' has empty href');
});
