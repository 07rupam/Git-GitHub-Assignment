const test = require('node:test');
const assert = require('node:assert');
const { maxOf } = require('../../src/js/s164.js');

test('maxOf works with positive numbers', () => {
  assert.strictEqual(maxOf([5, 12, 7]), 12);
});
test('maxOf works when every number is negative', () => {
  assert.strictEqual(maxOf([-10, -6, -15]), -6);
});
