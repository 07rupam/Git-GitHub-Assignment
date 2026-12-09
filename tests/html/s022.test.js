const test = require('node:test');
const assert = require('node:assert');
const html = require('node:fs').readFileSync(__dirname + '/../../src/html/s022.html', 'utf8');

test('every <img> has a non-empty alt attribute', () => {
  const imgs = html.match(/<img\b[^>]*>/gi) || [];
  assert.ok(imgs.length > 0, 'the image must stay on the page');
  for (const img of imgs) assert.match(img, /\balt="[^"]+"/i, img + ' has empty alt text');
});
