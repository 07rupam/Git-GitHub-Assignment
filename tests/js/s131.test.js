const test = require('node:test');
const assert = require('node:assert');
const { firstItem } = require('../../src/js/s131.js');

test('firstItem works as expected', () => {
  assert.strictEqual(firstItem([10, 20, 30]), 10);
  assert.strictEqual(firstItem([4, 8]), 4);
});
