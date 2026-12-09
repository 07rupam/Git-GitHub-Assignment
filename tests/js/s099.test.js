const test = require('node:test');
const assert = require('node:assert');
const { minOfTwo } = require('../../src/js/s099.js');

test('minOfTwo works as expected', () => {
  assert.strictEqual(minOfTwo(3, 8), 3);
  assert.strictEqual(minOfTwo(8, 3), 3);
});
