const test = require('node:test');
const assert = require('node:assert');
const { averageOfTwo } = require('../../src/js/s157.js');

test('averageOfTwo works as expected', () => {
  assert.strictEqual(averageOfTwo(4, 6), 5);
  assert.strictEqual(averageOfTwo(3, 4), 3.5);
});
