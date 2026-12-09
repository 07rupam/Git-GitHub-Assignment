const test = require('node:test');
const assert = require('node:assert');
const { arrayLength } = require('../../src/js/s123.js');

test('arrayLength works as expected', () => {
  assert.strictEqual(arrayLength([10, 20, 30]), 3);
  assert.strictEqual(arrayLength([5]), 1);
});
