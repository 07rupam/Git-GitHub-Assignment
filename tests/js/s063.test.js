const test = require('node:test');
const assert = require('node:assert');
const { weeksToDays } = require('../../src/js/s063.js');

test('weeksToDays works as expected', () => {
  assert.strictEqual(weeksToDays(2), 14);
  assert.strictEqual(weeksToDays(4), 28);
});
