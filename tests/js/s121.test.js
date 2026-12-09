const test = require('node:test');
const assert = require('node:assert');
const { startsWithA } = require('../../src/js/s121.js');

test('startsWithA works as expected', () => {
  assert.strictEqual(startsWithA("Apple"), true);
  assert.strictEqual(startsWithA("Banana"), false);
});
