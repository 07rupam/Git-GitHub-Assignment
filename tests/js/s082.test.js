const test = require('node:test');
const assert = require('node:assert');
const { isPositive } = require('../../src/js/s082.js');

test('isPositive works as expected', () => {
  assert.strictEqual(isPositive(5), true);
  assert.strictEqual(isPositive(-3), false);
});
