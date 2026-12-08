const test = require('node:test');
const assert = require('node:assert');
const { maxOf } = require('../../src/js/s066.js');

test('maxOf works with positive numbers', () => {
  assert.strictEqual(maxOf([6, 13, 8]), 13);
});
test('maxOf works when every number is negative', () => {
  assert.strictEqual(maxOf([-11, -7, -16]), -7);
});
