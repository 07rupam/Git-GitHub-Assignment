const test = require('node:test');
const assert = require('node:assert');
const { remainder } = require('../../src/js/s031.js');

test('remainder works as expected', () => {
  assert.strictEqual(remainder(10, 3), 1);
  assert.strictEqual(remainder(14, 5), 4);
});
