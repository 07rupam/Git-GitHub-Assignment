const test = require('node:test');
const assert = require('node:assert');
const { maxOf } = require('../../src/js/s109.js');

test('maxOf works with positive numbers', () => {
  assert.strictEqual(maxOf([4, 11, 6]), 11);
});
test('maxOf works when every number is negative', () => {
  assert.strictEqual(maxOf([-9, -5, -14]), -5);
});
