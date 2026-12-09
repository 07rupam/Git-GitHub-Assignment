const test = require('node:test');
const assert = require('node:assert');
const { maxOfTwo } = require('../../src/js/s091.js');

test('maxOfTwo works as expected', () => {
  assert.strictEqual(maxOfTwo(8, 3), 8);
  assert.strictEqual(maxOfTwo(3, 8), 8);
});
