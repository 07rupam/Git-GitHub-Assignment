const test = require('node:test');
const assert = require('node:assert');
const { sumArray } = require('../../src/js/s136.js');

test('sumArray works as expected', () => {
  assert.strictEqual(sumArray([1, 2, 3]), 6);
  assert.strictEqual(sumArray([10, 20]), 30);
});
