const test = require('node:test');
const assert = require('node:assert');
const { countPositives } = require('../../src/js/s155.js');

test('countPositives works as expected', () => {
  assert.strictEqual(countPositives([-1, 3, 5, -2]), 2);
});
