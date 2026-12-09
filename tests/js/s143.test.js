const test = require('node:test');
const assert = require('node:assert');
const { maxInArray } = require('../../src/js/s143.js');

test('maxInArray works as expected', () => {
  assert.strictEqual(maxInArray([2, 9, 4]), 9);
  assert.strictEqual(maxInArray([-7, -3, -12]), -3);
});
