const test = require('node:test');
const assert = require('node:assert');
const { halfNumber } = require('../../src/js/s027.js');

test('halfNumber works as expected', () => {
  assert.strictEqual(halfNumber(10), 5);
  assert.strictEqual(halfNumber(7), 3.5);
});
