const test = require('node:test');
const assert = require('node:assert');
const { isNegative } = require('../../src/js/s083.js');

test('isNegative works as expected', () => {
  assert.strictEqual(isNegative(-4), true);
  assert.strictEqual(isNegative(6), false);
});
