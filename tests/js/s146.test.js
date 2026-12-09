const test = require('node:test');
const assert = require('node:assert');
const { minInArray } = require('../../src/js/s146.js');

test('minInArray works as expected', () => {
  assert.strictEqual(minInArray([5, 2, 8]), 2);
  assert.strictEqual(minInArray([-7, -3, -12]), -12);
});
