const test = require('node:test');
const assert = require('node:assert');
const { subtract } = require('../../src/js/s004.js');

test('subtract works as expected', () => {
  assert.strictEqual(subtract(10, 3), 7);
  assert.strictEqual(subtract(5, 8), -3);
});
