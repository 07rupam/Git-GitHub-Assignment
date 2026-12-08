const test = require('node:test');
const assert = require('node:assert');
const { maxOf } = require('../../src/js/s131.js');

test('maxOf works with positive numbers', () => {
  assert.strictEqual(maxOf([7, 14, 9]), 14);
});
test('maxOf works when every number is negative', () => {
  assert.strictEqual(maxOf([-12, -8, -17]), -8);
});
