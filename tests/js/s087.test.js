const test = require('node:test');
const assert = require('node:assert');
const { maxOf } = require('../../src/js/s087.js');

test('maxOf works with positive numbers', () => {
  assert.strictEqual(maxOf([2, 9, 4]), 9);
});
test('maxOf works when every number is negative', () => {
  assert.strictEqual(maxOf([-7, -3, -12]), -3);
});
