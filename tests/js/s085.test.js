const test = require('node:test');
const assert = require('node:assert');
const { maxOf } = require('../../src/js/s085.js');

test('maxOf works with positive numbers', () => {
  assert.strictEqual(maxOf([3, 10, 5]), 10);
});
test('maxOf works when every number is negative', () => {
  assert.strictEqual(maxOf([-8, -4, -13]), -4);
});
