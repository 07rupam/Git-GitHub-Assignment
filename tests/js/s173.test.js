const test = require('node:test');
const assert = require('node:assert');
const { totalCost } = require('../../src/js/s173.js');

test('totalCost works as expected', () => {
  assert.strictEqual(totalCost(15, 4), 60);
  assert.strictEqual(totalCost(10, 3), 30);
});
